; display/display_0223BC00.s  0x0223BC00-0x02243328  (display)
; Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. Categories are heuristic.

	.text


Sub_0223BC00::
; Leaf function (calls nothing)
; thumb at 0x0223BC00, 0x10 bytes
; called from 7 known site(s)
	.thumb
	push     {r3, lr}                 ; 0223BC00 08b5
	ldr      r1, [pc, #8]             ; 0223BC02 0249
	ldr      r1, [r1]                 ; 0223BC04 0968
	blx      r1                       ; 0223BC06 8847
	pop      {r3, pc}                 ; 0223BC08 08bd
	.hword   0x46C0              ; 0223BC0A
	.word    0x02262820          ; 0223BC0C


Sub_0223BC10::
; Leaf function (calls nothing)
; thumb at 0x0223BC10, 0x10 bytes
; called from 8 known site(s)
	.thumb
	push     {r3, lr}                 ; 0223BC10 08b5
	ldr      r1, [pc, #8]             ; 0223BC12 0249
	ldr      r1, [r1]                 ; 0223BC14 0968
	blx      r1                       ; 0223BC16 8847
	pop      {r3, pc}                 ; 0223BC18 08bd
	.hword   0x46C0              ; 0223BC1A
	.word    0x0226282C          ; 0223BC1C


Sub_0223BC20::
; General logic (not yet identified)
; thumb at 0x0223BC20, 0xF0 bytes
; calls: Sub_0223C740, Sub_0223BC00, Sub_0223CAE8, Sub_0223BD10, Sub_0223BC10, Thunk_0223DD2C
; called from 1 known site(s)
	.thumb
	push     {r4, lr}                 ; 0223BC20 10b5
	ldr      r2, [pc, #0xd0]          ; 0223BC22 344a
	adds     r4, r0, #0               ; 0223BC24 041c
	ldrsh    r0, [r4, r2]             ; 0223BC26 a05e
	cmp      r0, #0                   ; 0223BC28 0028
	beq      .loc_0223BC70            ; 0223BC2A 21d0
	movs     r1, #0                   ; 0223BC2C 0021
	mvns     r1, r1                   ; 0223BC2E c943
	cmp      r0, r1                   ; 0223BC30 8842
	blt      .loc_0223BC70            ; 0223BC32 1ddb
	adds     r0, r2, #2               ; 0223BC34 901c
	ldrsh    r0, [r4, r0]             ; 0223BC36 205e
	cmp      r0, r1                   ; 0223BC38 8842
	blt      .loc_0223BC70            ; 0223BC3A 19db
	adds     r0, r2, #4               ; 0223BC3C 101d
	ldrsh    r0, [r4, r0]             ; 0223BC3E 205e
	cmp      r0, #0                   ; 0223BC40 0028
	beq      .loc_0223BC70            ; 0223BC42 15d0
	cmp      r0, r1                   ; 0223BC44 8842
	blt      .loc_0223BC70            ; 0223BC46 13db
	adds     r0, r2, #6               ; 0223BC48 901d
	ldrsh    r0, [r4, r0]             ; 0223BC4A 205e
	cmp      r0, r1                   ; 0223BC4C 8842
	blt      .loc_0223BC70            ; 0223BC4E 0fdb
	adds     r0, r2, #0               ; 0223BC50 101c
	adds     r0, #8                   ; 0223BC52 0830
	ldrsh    r0, [r4, r0]             ; 0223BC54 205e
	cmp      r0, r1                   ; 0223BC56 8842
	blt      .loc_0223BC70            ; 0223BC58 0adb
	ldrh     r1, [r4, #4]             ; 0223BC5A a188
	cmp      r1, #0                   ; 0223BC5C 0029
	beq      .loc_0223BC70            ; 0223BC5E 07d0
	subs     r0, r2, #6               ; 0223BC60 901f
	cmp      r1, r0                   ; 0223BC62 8142
	bhi      .loc_0223BC70            ; 0223BC64 04d8
	subs     r0, r1, #1               ; 0223BC66 481e
	adds     r0, r4, r0               ; 0223BC68 2018
	ldrb     r0, [r0, #6]             ; 0223BC6A 8079
	cmp      r0, #0                   ; 0223BC6C 0028
	beq      .loc_0223BC76            ; 0223BC6E 02d0
.loc_0223BC70:
	movs     r1, #0                   ; 0223BC70 0021
	mvns     r1, r1                   ; 0223BC72 c943
	b        .loc_0223BC78            ; 0223BC74 00e0
.loc_0223BC76:
	movs     r1, #0                   ; 0223BC76 0021
.loc_0223BC78:
	ldr      r0, [pc, #0x7c]          ; 0223BC78 1f48
	ldr      r0, [r0]                 ; 0223BC7A 0068
	cmp      r0, #0                   ; 0223BC7C 0028
	beq      .loc_0223BC88            ; 0223BC7E 03d0
	ldr      r0, [pc, #0x78]          ; 0223BC80 1e48
	ldr      r0, [r0]                 ; 0223BC82 0068
	cmp      r0, #0                   ; 0223BC84 0028
	bne      .loc_0223BC8C            ; 0223BC86 01d1
.loc_0223BC88:
	movs     r1, #0                   ; 0223BC88 0021
	mvns     r1, r1                   ; 0223BC8A c943
.loc_0223BC8C:
	movs     r0, #0                   ; 0223BC8C 0020
	mvns     r0, r0                   ; 0223BC8E c043
	cmp      r1, r0                   ; 0223BC90 8142
	bne      .loc_0223BCA4            ; 0223BC92 07d1
	ldr      r0, [pc, #0x68]          ; 0223BC94 1a48
	movs     r1, #0xf                 ; 0223BC96 0f21
	strb     r1, [r4, r0]             ; 0223BC98 2154
	bl       Sub_0223C740             ; 0223BC9A 00f051fd
	movs     r0, #0                   ; 0223BC9E 0020
	mvns     r0, r0                   ; 0223BCA0 c043
	pop      {r4, pc}                 ; 0223BCA2 10bd
.loc_0223BCA4:
	ldr      r0, [pc, #0x5c]          ; 0223BCA4 1748
	bl       Sub_0223BC00             ; 0223BCA6 fff7abff
	ldr      r1, [pc, #0x5c]          ; 0223BCAA 1749
	cmp      r0, #0                   ; 0223BCAC 0028
	str      r0, [r1, #0x14]          ; 0223BCAE 4861
	bne      .loc_0223BCC2            ; 0223BCB0 07d1
	ldr      r0, [pc, #0x4c]          ; 0223BCB2 1348
	movs     r1, #0xf                 ; 0223BCB4 0f21
	strb     r1, [r4, r0]             ; 0223BCB6 2154
	bl       Sub_0223C740             ; 0223BCB8 00f042fd
	movs     r0, #0                   ; 0223BCBC 0020
	mvns     r0, r0                   ; 0223BCBE c043
	pop      {r4, pc}                 ; 0223BCC0 10bd
.loc_0223BCC2:
	movs     r0, #0                   ; 0223BCC2 0020
	mvns     r0, r0                   ; 0223BCC4 c043
	bl       Sub_0223CAE8             ; 0223BCC6 00f00fff
	adds     r0, r4, #0               ; 0223BCCA 201c
	bl       Sub_0223BD10             ; 0223BCCC 00f020f8
	adds     r4, r0, #0               ; 0223BCD0 041c
	ldr      r0, [pc, #0x34]          ; 0223BCD2 0d48
	ldr      r0, [r0, #0x14]          ; 0223BCD4 4069
	bl       Sub_0223BC10             ; 0223BCD6 fff79bff
	bl       Sub_0223C740             ; 0223BCDA 00f031fd
	; ptr 0x022604C4
	ldr      r0, [pc, #0x2c]          ; 0223BCDE 0b48
	movs     r1, #0                   ; 0223BCE0 0021
	ldr      r0, [r0]                 ; 0223BCE2 0068
	mvns     r1, r1                   ; 0223BCE4 c943
	cmp      r0, r1                   ; 0223BCE6 8842
	beq      .loc_0223BCEE            ; 0223BCE8 01d0
	bl       Thunk_0223DD2C           ; 0223BCEA 02f01ff8
.loc_0223BCEE:
	adds     r0, r4, #0               ; 0223BCEE 201c
	pop      {r4, pc}                 ; 0223BCF0 10bd
	.hword   0x46C0              ; 0223BCF2
	.word    0x00000106          ; 0223BCF4
	.word    0x02262820          ; 0223BCF8
	.word    0x0226282C          ; 0223BCFC
	.word    0x00000116          ; 0223BD00
	.word    0x000005F8          ; 0223BD04
	.word    0x02261A40          ; 0223BD08
	.word    0x022604C4          ; 0223BD0C


Sub_0223BD10::
; Uses multiply instructions
; Contains a loop
; thumb at 0x0223BD10, 0xA18 bytes
; calls: Sub_0223DC90, Sub_0223C76C, Thunk_0223C7C4, Sub_0223C740, Sub_0223CAE8, Sub_0223BC10, Sub_0223E0C8, WifiAoss_0223C9F8 ...
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223BD10 f8b5
	sub      sp, #0xc8                ; 0223BD12 b2b0
	; ptr 0x0225D1E0
	ldr      r1, [pc, #0x34c]         ; 0223BD14 d349
	str      r0, [sp, #8]             ; 0223BD16 0290
	ldrh     r2, [r1]                 ; 0223BD18 0a88
	ldrh     r1, [r1, #2]             ; 0223BD1A 4988
	add      r0, sp, #0x2c            ; 0223BD1C 0ba8
	strh     r2, [r0, #0x30]          ; 0223BD1E 0286
	strh     r1, [r0, #0x32]          ; 0223BD20 4186
	movs     r0, #0                   ; 0223BD22 0020
	add      r1, sp, #0x58            ; 0223BD24 16a9
	strh     r0, [r1]                 ; 0223BD26 0880
	str      r0, [sp, #0x24]          ; 0223BD28 0990
	strh     r0, [r1, #2]             ; 0223BD2A 4880
	movs     r0, #1                   ; 0223BD2C 0120
	str      r0, [sp, #0x54]          ; 0223BD2E 1590
	ldr      r0, [sp, #0x24]          ; 0223BD30 0998
	ldr      r1, [sp, #0x24]          ; 0223BD32 0999
	str      r0, [sp, #0x50]          ; 0223BD34 1490
	str      r0, [sp, #0x1c]          ; 0223BD36 0790
	add      r0, sp, #0xb0            ; 0223BD38 2ca8
	movs     r2, #0x18                ; 0223BD3A 1822
	bl       Sub_0223DC90             ; 0223BD3C 01f0a8ff
	ldr      r1, [pc, #0x324]         ; 0223BD40 c949
	ldr      r0, [sp, #8]             ; 0223BD42 0298
	ldrsh    r0, [r0, r1]             ; 0223BD44 405e
	add      r1, sp, #0x2c            ; 0223BD46 0ba9
	strh     r0, [r1, #0x30]          ; 0223BD48 0886
	movs     r0, #0x30                ; 0223BD4A 3020
	ldrsh    r2, [r1, r0]             ; 0223BD4C 0a5e
	subs     r0, #0x31                ; 0223BD4E 3138
	cmp      r2, r0                   ; 0223BD50 8242
	bne      .loc_0223BD58            ; 0223BD52 01d1
	movs     r0, #0xa                 ; 0223BD54 0a20
	strh     r0, [r1, #0x30]          ; 0223BD56 0886
.loc_0223BD58:
	ldr      r1, [pc, #0x310]         ; 0223BD58 c449
	ldr      r0, [sp, #8]             ; 0223BD5A 0298
	ldrsh    r0, [r0, r1]             ; 0223BD5C 405e
	add      r1, sp, #0x2c            ; 0223BD5E 0ba9
	strh     r0, [r1, #0x2c]          ; 0223BD60 8885
	movs     r0, #0x2c                ; 0223BD62 2c20
	ldrsh    r2, [r1, r0]             ; 0223BD64 0a5e
	subs     r0, #0x2d                ; 0223BD66 2d38
	cmp      r2, r0                   ; 0223BD68 8242
	bne      .loc_0223BD70            ; 0223BD6A 01d1
	movs     r0, #0xa                 ; 0223BD6C 0a20
	strh     r0, [r1, #0x2c]          ; 0223BD6E 8885
.loc_0223BD70:
	movs     r1, #0x42                ; 0223BD70 4221
	ldr      r0, [sp, #8]             ; 0223BD72 0298
	lsls     r1, r1, #2               ; 0223BD74 8900
	ldrsh    r0, [r0, r1]             ; 0223BD76 405e
	add      r1, sp, #0x2c            ; 0223BD78 0ba9
	strh     r0, [r1, #0x32]          ; 0223BD7A 4886
	movs     r0, #0x32                ; 0223BD7C 3220
	ldrsh    r2, [r1, r0]             ; 0223BD7E 0a5e
	subs     r0, #0x33                ; 0223BD80 3338
	cmp      r2, r0                   ; 0223BD82 8242
	bne      .loc_0223BD8A            ; 0223BD84 01d1
	movs     r0, #0x64                ; 0223BD86 6420
	strh     r0, [r1, #0x32]          ; 0223BD88 4886
.loc_0223BD8A:
	movs     r1, #0x43                ; 0223BD8A 4321
	ldr      r0, [sp, #8]             ; 0223BD8C 0298
	lsls     r1, r1, #2               ; 0223BD8E 8900
	ldrsh    r0, [r0, r1]             ; 0223BD90 405e
	add      r1, sp, #0x2c            ; 0223BD92 0ba9
	strh     r0, [r1, #0x2e]          ; 0223BD94 c885
	movs     r0, #0x2e                ; 0223BD96 2e20
	ldrsh    r2, [r1, r0]             ; 0223BD98 0a5e
	subs     r0, #0x2f                ; 0223BD9A 2f38
	cmp      r2, r0                   ; 0223BD9C 8242
	bne      .loc_0223BDA4            ; 0223BD9E 01d1
	movs     r0, #0x64                ; 0223BDA0 6420
	strh     r0, [r1, #0x2e]          ; 0223BDA2 c885
.loc_0223BDA4:
	ldr      r1, [pc, #0x2c8]         ; 0223BDA4 b249
	ldr      r0, [sp, #8]             ; 0223BDA6 0298
	ldrsh    r0, [r0, r1]             ; 0223BDA8 405e
	movs     r1, #0                   ; 0223BDAA 0021
	mvns     r1, r1                   ; 0223BDAC c943
	str      r0, [sp, #0xc]           ; 0223BDAE 0390
	cmp      r0, r1                   ; 0223BDB0 8842
	bne      .loc_0223BDBA            ; 0223BDB2 02d1
	movs     r0, #0x7d                ; 0223BDB4 7d20
	lsls     r0, r0, #4               ; 0223BDB6 0001
	str      r0, [sp, #0xc]           ; 0223BDB8 0390
.loc_0223BDBA:
	ldr      r0, [sp, #8]             ; 0223BDBA 0298
	bl       Sub_0223C76C             ; 0223BDBC 00f0d6fc
	ldr      r0, [pc, #0x2b0]         ; 0223BDC0 ac48
	ldr      r1, [r0, #0x2c]          ; 0223BDC2 c16a
	movs     r0, #1                   ; 0223BDC4 0120
	ands     r0, r1                   ; 0223BDC6 0840
	cmp      r0, #1                   ; 0223BDC8 0128
	beq      .loc_0223BDE6            ; 0223BDCA 0cd0
	movs     r0, #0x13                ; 0223BDCC 1320
	bl       Thunk_0223C7C4           ; 0223BDCE 00f0f9fc
	ldr      r1, [pc, #0x2a4]         ; 0223BDD2 a949
	ldr      r0, [sp, #8]             ; 0223BDD4 0298
	movs     r2, #0xf                 ; 0223BDD6 0f22
	strb     r2, [r0, r1]             ; 0223BDD8 4254
	bl       Sub_0223C740             ; 0223BDDA 00f0b1fc
	movs     r0, #0                   ; 0223BDDE 0020
	add      sp, #0xc8                ; 0223BDE0 32b0
	mvns     r0, r0                   ; 0223BDE2 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223BDE4 f8bd
.loc_0223BDE6:
	movs     r4, #0                   ; 0223BDE6 0024
	adds     r0, r4, #0               ; 0223BDE8 201c
	bl       Sub_0223CAE8             ; 0223BDEA 00f07dfe
	add      r1, sp, #0x2c            ; 0223BDEE 0ba9
	movs     r0, #0x32                ; 0223BDF0 3220
	ldrsh    r6, [r1, r0]             ; 0223BDF2 0e5e
	movs     r0, #0x30                ; 0223BDF4 3020
	ldrsh    r7, [r1, r0]             ; 0223BDF6 0f5e
	ldr      r5, [pc, #0x278]         ; 0223BDF8 9e4d
.loc_0223BDFA:
	ldr      r0, [r5, #4]             ; 0223BDFA 6868
	cmp      r0, #0                   ; 0223BDFC 0028
	beq      .loc_0223BE08            ; 0223BDFE 03d0
	bl       Sub_0223BC10             ; 0223BE00 fff706ff
	movs     r0, #0                   ; 0223BE04 0020
	str      r0, [r5, #4]             ; 0223BE06 6860
.loc_0223BE08:
	ldr      r0, [pc, #0x270]         ; 0223BE08 9c48
	bl       Sub_0223E0C8             ; 0223BE0A 02f05df9
	movs     r1, #0                   ; 0223BE0E 0021
	mvns     r1, r1                   ; 0223BE10 c943
	cmp      r0, r1                   ; 0223BE12 8842
	bne      .loc_0223BE2A            ; 0223BE14 09d1
	ldr      r1, [pc, #0x260]         ; 0223BE16 9849
	ldr      r0, [sp, #8]             ; 0223BE18 0298
	movs     r2, #0xf                 ; 0223BE1A 0f22
	strb     r2, [r0, r1]             ; 0223BE1C 4254
	bl       Sub_0223C740             ; 0223BE1E 00f08ffc
	movs     r0, #0                   ; 0223BE22 0020
	add      sp, #0xc8                ; 0223BE24 32b0
	mvns     r0, r0                   ; 0223BE26 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223BE28 f8bd
.loc_0223BE2A:
	ldr      r0, [r5, #4]             ; 0223BE2A 6868
	bl       WifiAoss_0223C9F8        ; 0223BE2C 00f0e4fd
	cmp      r0, #4                   ; 0223BE30 0428
	bne      .loc_0223BE48            ; 0223BE32 09d1
	ldr      r1, [pc, #0x240]         ; 0223BE34 9049
	ldr      r0, [sp, #8]             ; 0223BE36 0298
	movs     r2, #2                   ; 0223BE38 0222
	strb     r2, [r0, r1]             ; 0223BE3A 4254
	bl       Sub_0223C740             ; 0223BE3C 00f080fc
	movs     r0, #0                   ; 0223BE40 0020
	add      sp, #0xc8                ; 0223BE42 32b0
	mvns     r0, r0                   ; 0223BE44 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223BE46 f8bd
.loc_0223BE48:
	cmp      r0, #0                   ; 0223BE48 0028
	beq      .loc_0223BE72            ; 0223BE4A 12d0
	cmp      r4, r7                   ; 0223BE4C bc42
	blt      .loc_0223BE64            ; 0223BE4E 09db
	ldr      r1, [pc, #0x224]         ; 0223BE50 8949
	ldr      r0, [sp, #8]             ; 0223BE52 0298
	movs     r2, #1                   ; 0223BE54 0122
	strb     r2, [r0, r1]             ; 0223BE56 4254
	bl       Sub_0223C740             ; 0223BE58 00f072fc
	movs     r0, #0                   ; 0223BE5C 0020
	add      sp, #0xc8                ; 0223BE5E 32b0
	mvns     r0, r0                   ; 0223BE60 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223BE62 f8bd
.loc_0223BE64:
	adds     r0, r6, #0               ; 0223BE64 301c
	bl       Thunk_0223E410           ; 0223BE66 02f0d3fa
	adds     r0, r4, #1               ; 0223BE6A 601c
	lsls     r0, r0, #0x10            ; 0223BE6C 0004
	asrs     r4, r0, #0x10            ; 0223BE6E 0414
	b        .loc_0223BDFA            ; 0223BE70 c3e7
.loc_0223BE72:
	movs     r0, #1                   ; 0223BE72 0120
	bl       Sub_0223CAE8             ; 0223BE74 00f038fe
	add      r0, sp, #0x74            ; 0223BE78 1da8
	movs     r1, #0                   ; 0223BE7A 0021
	movs     r2, #0x3c                ; 0223BE7C 3c22
	bl       Sub_0223DC90             ; 0223BE7E 01f007ff
	add      r0, sp, #0x74            ; 0223BE82 1da8
	bl       WifiAoss_0223CA74        ; 0223BE84 00f0f6fd
	cmp      r0, #0                   ; 0223BE88 0028
	beq      .loc_0223BEA0            ; 0223BE8A 09d0
	ldr      r1, [pc, #0x1e8]         ; 0223BE8C 7a49
	ldr      r0, [sp, #8]             ; 0223BE8E 0298
	movs     r2, #0xf                 ; 0223BE90 0f22
	strb     r2, [r0, r1]             ; 0223BE92 4254
	bl       Sub_0223C740             ; 0223BE94 00f054fc
	movs     r0, #0                   ; 0223BE98 0020
	add      sp, #0xc8                ; 0223BE9A 32b0
	mvns     r0, r0                   ; 0223BE9C c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223BE9E f8bd
.loc_0223BEA0:
	movs     r0, #0x58                ; 0223BEA0 5820
	bl       Sub_0223BC00             ; 0223BEA2 fff7adfe
	ldr      r1, [pc, #0x1cc]         ; 0223BEA6 7349
	cmp      r0, #0                   ; 0223BEA8 0028
	str      r0, [r1, #0xc]           ; 0223BEAA c860
	bne      .loc_0223BEC2            ; 0223BEAC 09d1
	ldr      r1, [pc, #0x1c8]         ; 0223BEAE 7249
	ldr      r0, [sp, #8]             ; 0223BEB0 0298
	movs     r2, #0xf                 ; 0223BEB2 0f22
	strb     r2, [r0, r1]             ; 0223BEB4 4254
	bl       Sub_0223C740             ; 0223BEB6 00f043fc
	movs     r0, #0                   ; 0223BEBA 0020
	add      sp, #0xc8                ; 0223BEBC 32b0
	mvns     r0, r0                   ; 0223BEBE c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223BEC0 f8bd
.loc_0223BEC2:
	movs     r1, #0                   ; 0223BEC2 0021
	movs     r2, #0x58                ; 0223BEC4 5822
	bl       Sub_0223DC90             ; 0223BEC6 01f0e3fe
	add      r1, sp, #0x2c            ; 0223BECA 0ba9
	movs     r0, #0x30                ; 0223BECC 3020
	ldrsh    r5, [r1, r0]             ; 0223BECE 0d5e
	movs     r4, #0                   ; 0223BED0 0024
	cmp      r5, #0                   ; 0223BED2 002d
	ble      .loc_0223BF1A            ; 0223BED4 21dd
	ldr      r7, [pc, #0x19c]         ; 0223BED6 674f
.loc_0223BED8:
	ldr      r1, [r7, #0xc]           ; 0223BED8 f968
	add      r0, sp, #0x74            ; 0223BEDA 1da8
	bl       Sub_0223E240             ; 0223BEDC 02f0b0f9
	movs     r1, #0                   ; 0223BEE0 0021
	mvns     r1, r1                   ; 0223BEE2 c943
	cmp      r0, r1                   ; 0223BEE4 8842
	bne      .loc_0223BEFC            ; 0223BEE6 09d1
	ldr      r1, [pc, #0x18c]         ; 0223BEE8 6349
	ldr      r0, [sp, #8]             ; 0223BEEA 0298
	movs     r2, #0xf                 ; 0223BEEC 0f22
	strb     r2, [r0, r1]             ; 0223BEEE 4254
	bl       Sub_0223C740             ; 0223BEF0 00f026fc
	movs     r0, #0                   ; 0223BEF4 0020
	add      sp, #0xc8                ; 0223BEF6 32b0
	mvns     r0, r0                   ; 0223BEF8 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223BEFA f8bd
.loc_0223BEFC:
	cmp      r0, #0                   ; 0223BEFC 0028
	bne      .loc_0223BF0A            ; 0223BEFE 04d1
	bne      .loc_0223BF1A            ; 0223BF00 0bd1
	ldr      r0, [r7, #0xc]           ; 0223BF02 f868
	ldr      r0, [r0]                 ; 0223BF04 0068
	cmp      r0, #1                   ; 0223BF06 0128
	beq      .loc_0223BF1A            ; 0223BF08 07d0
.loc_0223BF0A:
	adds     r0, r6, #0               ; 0223BF0A 301c
	bl       Thunk_0223E410           ; 0223BF0C 02f080fa
	adds     r0, r4, #1               ; 0223BF10 601c
	lsls     r0, r0, #0x10            ; 0223BF12 0004
	asrs     r4, r0, #0x10            ; 0223BF14 0414
	cmp      r4, r5                   ; 0223BF16 ac42
	blt      .loc_0223BED8            ; 0223BF18 dedb
.loc_0223BF1A:
	add      r0, sp, #0x2c            ; 0223BF1A 0ba8
	movs     r1, #0x30                ; 0223BF1C 3021
	ldrsh    r0, [r0, r1]             ; 0223BF1E 405e
	cmp      r4, r0                   ; 0223BF20 8442
	bne      .loc_0223BF38            ; 0223BF22 09d1
	ldr      r0, [sp, #8]             ; 0223BF24 0298
	movs     r2, #0xf                 ; 0223BF26 0f22
	adds     r1, #0xe6                ; 0223BF28 e631
	strb     r2, [r0, r1]             ; 0223BF2A 4254
	bl       Sub_0223C740             ; 0223BF2C 00f008fc
	movs     r0, #0                   ; 0223BF30 0020
	add      sp, #0xc8                ; 0223BF32 32b0
	mvns     r0, r0                   ; 0223BF34 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223BF36 f8bd
.loc_0223BF38:
	ldr      r0, [pc, #0x144]         ; 0223BF38 5148
	movs     r1, #0xff                ; 0223BF3A ff21
	mvns     r1, r1                   ; 0223BF3C c943
	adds     r2, r0, #0               ; 0223BF3E 021c
	bl       Sub_0223DBE4             ; 0223BF40 01f050fe
	cmp      r0, #0                   ; 0223BF44 0028
	beq      .loc_0223BF62            ; 0223BF46 0cd0
	movs     r0, #0xc                 ; 0223BF48 0c20
	bl       Thunk_0223C7C4           ; 0223BF4A 00f03bfc
	ldr      r1, [pc, #0x128]         ; 0223BF4E 4a49
	ldr      r0, [sp, #8]             ; 0223BF50 0298
	movs     r2, #0xf                 ; 0223BF52 0f22
	strb     r2, [r0, r1]             ; 0223BF54 4254
	bl       Sub_0223C740             ; 0223BF56 00f0f3fb
	movs     r0, #0                   ; 0223BF5A 0020
	add      sp, #0xc8                ; 0223BF5C 32b0
	mvns     r0, r0                   ; 0223BF5E c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223BF60 f8bd
.loc_0223BF62:
	bl       Sub_0223C740             ; 0223BF62 00f0edfb
	movs     r3, #0x11                ; 0223BF66 1123
	ldr      r2, [sp, #8]             ; 0223BF68 029a
	lsls     r3, r3, #4               ; 0223BF6A 1b01
	movs     r0, #3                   ; 0223BF6C 0320
	add      r1, sp, #0xb0            ; 0223BF6E 2ca9
	adds     r2, r2, r3               ; 0223BF70 d218
	bl       Sub_0223CAB8             ; 0223BF72 00f0a1fd
	movs     r0, #2                   ; 0223BF76 0220
	adds     r1, r0, #0               ; 0223BF78 011c
	movs     r2, #0                   ; 0223BF7A 0022
	bl       Thunk_0223DD18           ; 0223BF7C 01f0ccfe
	; ptr 0x022604C4
	ldr      r1, [pc, #0x100]         ; 0223BF80 4049
	cmp      r0, #0                   ; 0223BF82 0028
	str      r0, [r1]                 ; 0223BF84 0860
	bge      .loc_0223BF9C            ; 0223BF86 09da
	ldr      r1, [pc, #0xec]          ; 0223BF88 3b49
	ldr      r0, [sp, #8]             ; 0223BF8A 0298
	movs     r2, #0xf                 ; 0223BF8C 0f22
	strb     r2, [r0, r1]             ; 0223BF8E 4254
	bl       Sub_0223C740             ; 0223BF90 00f0d6fb
	movs     r0, #0                   ; 0223BF94 0020
	add      sp, #0xc8                ; 0223BF96 32b0
	mvns     r0, r0                   ; 0223BF98 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223BF9A f8bd
.loc_0223BF9C:
	movs     r1, #4                   ; 0223BF9C 0421
	str      r1, [sp]                 ; 0223BF9E 0091
	ldr      r1, [pc, #0xe4]          ; 0223BFA0 3949
	movs     r2, #1                   ; 0223BFA2 0122
	add      r3, sp, #0x54            ; 0223BFA4 15ab
	bl       Thunk_0223DD14           ; 0223BFA6 01f0b5fe
	cmp      r0, #0                   ; 0223BFAA 0028
	bge      .loc_0223BFC8            ; 0223BFAC 0cda
	movs     r0, #0xb                 ; 0223BFAE 0b20
	bl       Thunk_0223C7C4           ; 0223BFB0 00f008fc
	ldr      r1, [pc, #0xc0]          ; 0223BFB4 3049
	ldr      r0, [sp, #8]             ; 0223BFB6 0298
	movs     r2, #0xf                 ; 0223BFB8 0f22
	strb     r2, [r0, r1]             ; 0223BFBA 4254
	bl       Sub_0223C740             ; 0223BFBC 00f0c0fb
	movs     r0, #0                   ; 0223BFC0 0020
	add      sp, #0xc8                ; 0223BFC2 32b0
	mvns     r0, r0                   ; 0223BFC4 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223BFC6 f8bd
.loc_0223BFC8:
	add      r0, sp, #0x2c            ; 0223BFC8 0ba8
	movs     r1, #0                   ; 0223BFCA 0021
	movs     r2, #8                   ; 0223BFCC 0822
	bl       Sub_0223DC90             ; 0223BFCE 01f05ffe
	movs     r1, #2                   ; 0223BFD2 0221
	add      r0, sp, #0x2c            ; 0223BFD4 0ba8
	strb     r1, [r0, #1]             ; 0223BFD6 4170
	ldr      r0, [pc, #0xa4]          ; 0223BFD8 2948
	bl       Sub_0223DD34             ; 0223BFDA 01f0abfe
	str      r0, [sp, #0x30]          ; 0223BFDE 0c90
	ldr      r0, [pc, #0xa8]          ; 0223BFE0 2a48
	bl       Sub_0223DD5C             ; 0223BFE2 01f0bbfe
	add      r1, sp, #0x2c            ; 0223BFE6 0ba9
	strh     r0, [r1, #2]             ; 0223BFE8 4880
	; ptr 0x022604C4
	ldr      r0, [pc, #0x98]          ; 0223BFEA 2648
	add      r1, sp, #0x2c            ; 0223BFEC 0ba9
	ldr      r0, [r0]                 ; 0223BFEE 0068
	movs     r2, #8                   ; 0223BFF0 0822
	bl       Thunk_0223DD20           ; 0223BFF2 01f095fe
	cmp      r0, #0                   ; 0223BFF6 0028
	bge      .loc_0223C00E            ; 0223BFF8 09da
	ldr      r1, [pc, #0x7c]          ; 0223BFFA 1f49
	ldr      r0, [sp, #8]             ; 0223BFFC 0298
	movs     r2, #0xf                 ; 0223BFFE 0f22
	strb     r2, [r0, r1]             ; 0223C000 4254
	bl       Sub_0223C740             ; 0223C002 00f09dfb
	movs     r0, #0                   ; 0223C006 0020
	add      sp, #0xc8                ; 0223C008 32b0
	mvns     r0, r0                   ; 0223C00A c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C00C f8bd
.loc_0223C00E:
	ldr      r0, [pc, #0x64]          ; 0223C00E 1948
	movs     r1, #0                   ; 0223C010 0021
	ldr      r0, [r0, #0x14]          ; 0223C012 4069
	movs     r2, #0x14                ; 0223C014 1422
	str      r0, [sp, #0x18]          ; 0223C016 0690
	add      r0, sp, #0x60            ; 0223C018 18a8
	bl       Sub_0223DC90             ; 0223C01A 01f039fe
	ldr      r0, [pc, #0x60]          ; 0223C01E 1848
	movs     r1, #0xfa                ; 0223C020 fa21
	str      r0, [sp, #0x70]          ; 0223C022 1c90
	subs     r0, #0x64                ; 0223C024 6438
	str      r0, [sp, #0x60]          ; 0223C026 1890
	ldr      r0, [sp, #0xc]           ; 0223C028 0398
	lsls     r1, r1, #2               ; 0223C02A 8900
	blx      MathSdivSoft             ; 0223C02C e7f59cef
	str      r0, [sp, #0x14]          ; 0223C030 0590
	movs     r1, #0xfa                ; 0223C032 fa21
	ldr      r0, [sp, #0xc]           ; 0223C034 0398
	lsls     r1, r1, #2               ; 0223C036 8900
	blx      MathSdivSoft             ; 0223C038 e7f596ef
	movs     r0, #0xfa                ; 0223C03C fa20
	lsls     r0, r0, #2               ; 0223C03E 8000
	muls     r0, r1, r0               ; 0223C040 4843
	str      r0, [sp, #0x10]          ; 0223C042 0490
	movs     r1, #0x30                ; 0223C044 3021
	add      r0, sp, #0x2c            ; 0223C046 0ba8
	ldrsh    r7, [r0, r1]             ; 0223C048 475e
	ldr      r5, [pc, #0x28]          ; 0223C04A 0a4d
.loc_0223C04C:
	ldr      r0, [sp, #0x24]          ; 0223C04C 0998
	cmp      r0, #1                   ; 0223C04E 0128
	bne      .loc_0223C05C            ; 0223C050 04d1
	ldr      r1, [pc, #0x3c]          ; 0223C052 0f49
	movs     r0, #0x1c                ; 0223C054 1c20
	ldrsb    r0, [r1, r0]             ; 0223C056 0856
	cmp      r0, #1                   ; 0223C058 0128
	bne      .loc_0223C05E            ; 0223C05A 00d1
.loc_0223C05C:
	b        .loc_0223C2D8            ; 0223C05C 3ce1
.loc_0223C05E:
	; ptr 0x022604C4
	ldr      r0, [pc, #0x24]          ; 0223C05E 0948
	b        .loc_0223C094            ; 0223C060 18e0
	.hword   0x46C0              ; 0223C062
	.word    0x0225D1E0          ; 0223C064
	.word    0x00000106          ; 0223C068
	.word    0x0000010A          ; 0223C06C
	.word    0x0000010E          ; 0223C070
	.word    0x02261A40          ; 0223C074
	.word    0x00000116          ; 0223C078
	.word    0x02261A44          ; 0223C07C
	.word    0xC0A80B65          ; 0223C080
	.word    0x022604C4          ; 0223C084
	.word    0x0000FFFF          ; 0223C088
	.word    0x00005790          ; 0223C08C
	.word    0x02261A60          ; 0223C090
.loc_0223C094:
	movs     r1, #0                   ; 0223C094 0021
	ldr      r0, [r0]                 ; 0223C096 0068
	mvns     r1, r1                   ; 0223C098 c943
	cmp      r0, r1                   ; 0223C09A 8842
	beq      .loc_0223C0A2            ; 0223C09C 01d0
	bl       Thunk_0223DD2C           ; 0223C09E 01f045fe
.loc_0223C0A2:
	movs     r1, #0                   ; 0223C0A2 0021
	; ptr 0x022604C4
	ldr      r0, [pc, #0x32c]         ; 0223C0A4 cb48
	mvns     r1, r1                   ; 0223C0A6 c943
	str      r1, [r0]                 ; 0223C0A8 0160
	bl       Sub_0223DC3C             ; 0223C0AA 01f0c7fd
	cmp      r0, #0                   ; 0223C0AE 0028
	beq      .loc_0223C0C6            ; 0223C0B0 09d0
	ldr      r1, [pc, #0x324]         ; 0223C0B2 c949
	ldr      r0, [sp, #8]             ; 0223C0B4 0298
	movs     r2, #0xf                 ; 0223C0B6 0f22
	strb     r2, [r0, r1]             ; 0223C0B8 4254
	bl       Sub_0223C740             ; 0223C0BA 00f041fb
	movs     r0, #0                   ; 0223C0BE 0020
	add      sp, #0xc8                ; 0223C0C0 32b0
	mvns     r0, r0                   ; 0223C0C2 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C0C4 f8bd
.loc_0223C0C6:
	movs     r0, #0x58                ; 0223C0C6 5820
	bl       Sub_0223BC00             ; 0223C0C8 fff79afd
	str      r0, [r5, #4]             ; 0223C0CC 6860
	cmp      r0, #0                   ; 0223C0CE 0028
	bne      .loc_0223C0E6            ; 0223C0D0 09d1
	ldr      r1, [pc, #0x304]         ; 0223C0D2 c149
	ldr      r0, [sp, #8]             ; 0223C0D4 0298
	movs     r2, #0xf                 ; 0223C0D6 0f22
	strb     r2, [r0, r1]             ; 0223C0D8 4254
	bl       Sub_0223C740             ; 0223C0DA 00f031fb
	movs     r0, #0                   ; 0223C0DE 0020
	add      sp, #0xc8                ; 0223C0E0 32b0
	mvns     r0, r0                   ; 0223C0E2 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C0E4 f8bd
.loc_0223C0E6:
	ldr      r0, [r5, #4]             ; 0223C0E6 6868
	cmp      r0, #0                   ; 0223C0E8 0028
	beq      .loc_0223C0F4            ; 0223C0EA 03d0
	bl       Sub_0223BC10             ; 0223C0EC fff790fd
	movs     r0, #0                   ; 0223C0F0 0020
	str      r0, [r5, #4]             ; 0223C0F2 6860
.loc_0223C0F4:
	ldr      r0, [pc, #0x2e4]         ; 0223C0F4 b948
	bl       Sub_0223E0C8             ; 0223C0F6 01f0e7ff
	movs     r1, #0                   ; 0223C0FA 0021
	mvns     r1, r1                   ; 0223C0FC c943
	str      r0, [sp, #0x28]          ; 0223C0FE 0a90
	cmp      r0, r1                   ; 0223C100 8842
	bne      .loc_0223C118            ; 0223C102 09d1
	ldr      r1, [pc, #0x2d0]         ; 0223C104 b449
	ldr      r0, [sp, #8]             ; 0223C106 0298
	movs     r2, #0xf                 ; 0223C108 0f22
	strb     r2, [r0, r1]             ; 0223C10A 4254
	bl       Sub_0223C740             ; 0223C10C 00f018fb
	movs     r0, #0                   ; 0223C110 0020
	add      sp, #0xc8                ; 0223C112 32b0
	mvns     r0, r0                   ; 0223C114 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C116 f8bd
.loc_0223C118:
	ldr      r0, [r5, #4]             ; 0223C118 6868
	bl       WifiAoss_0223C9F8        ; 0223C11A 00f06dfc
	cmp      r0, #4                   ; 0223C11E 0428
	bne      .loc_0223C136            ; 0223C120 09d1
	ldr      r1, [pc, #0x2b4]         ; 0223C122 ad49
	ldr      r0, [sp, #8]             ; 0223C124 0298
	movs     r2, #2                   ; 0223C126 0222
	strb     r2, [r0, r1]             ; 0223C128 4254
	bl       Sub_0223C740             ; 0223C12A 00f009fb
	movs     r0, #0                   ; 0223C12E 0020
	add      sp, #0xc8                ; 0223C130 32b0
	mvns     r0, r0                   ; 0223C132 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C134 f8bd
.loc_0223C136:
	cmp      r0, #0                   ; 0223C136 0028
	beq      .loc_0223C160            ; 0223C138 12d0
	cmp      r4, r7                   ; 0223C13A bc42
	blt      .loc_0223C152            ; 0223C13C 09db
	ldr      r1, [pc, #0x298]         ; 0223C13E a649
	ldr      r0, [sp, #8]             ; 0223C140 0298
	movs     r2, #1                   ; 0223C142 0122
	strb     r2, [r0, r1]             ; 0223C144 4254
	bl       Sub_0223C740             ; 0223C146 00f0fbfa
	movs     r0, #0                   ; 0223C14A 0020
	add      sp, #0xc8                ; 0223C14C 32b0
	mvns     r0, r0                   ; 0223C14E c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C150 f8bd
.loc_0223C152:
	adds     r0, r6, #0               ; 0223C152 301c
	bl       Thunk_0223E410           ; 0223C154 02f05cf9
	adds     r0, r4, #1               ; 0223C158 601c
	lsls     r0, r0, #0x10            ; 0223C15A 0004
	asrs     r4, r0, #0x10            ; 0223C15C 0414
	b        .loc_0223C0E6            ; 0223C15E c2e7
.loc_0223C160:
	movs     r0, #0                   ; 0223C160 0020
	ldr      r1, [sp, #0x28]          ; 0223C162 0a99
	mvns     r0, r0                   ; 0223C164 c043
	cmp      r1, r0                   ; 0223C166 8142
	bne      .loc_0223C17E            ; 0223C168 09d1
	ldr      r1, [pc, #0x26c]         ; 0223C16A 9b49
	ldr      r0, [sp, #8]             ; 0223C16C 0298
	movs     r2, #0xf                 ; 0223C16E 0f22
	strb     r2, [r0, r1]             ; 0223C170 4254
	bl       Sub_0223C740             ; 0223C172 00f0e5fa
	movs     r0, #0                   ; 0223C176 0020
	add      sp, #0xc8                ; 0223C178 32b0
	mvns     r0, r0                   ; 0223C17A c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C17C f8bd
.loc_0223C17E:
	movs     r0, #0x58                ; 0223C17E 5820
	bl       Sub_0223BC00             ; 0223C180 fff73efd
	str      r0, [r5, #0xc]           ; 0223C184 e860
	cmp      r0, #0                   ; 0223C186 0028
	bne      .loc_0223C19E            ; 0223C188 09d1
	ldr      r1, [pc, #0x24c]         ; 0223C18A 9349
	ldr      r0, [sp, #8]             ; 0223C18C 0298
	movs     r2, #0xf                 ; 0223C18E 0f22
	strb     r2, [r0, r1]             ; 0223C190 4254
	bl       Sub_0223C740             ; 0223C192 00f0d5fa
	movs     r0, #0                   ; 0223C196 0020
	add      sp, #0xc8                ; 0223C198 32b0
	mvns     r0, r0                   ; 0223C19A c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C19C f8bd
.loc_0223C19E:
	movs     r1, #0                   ; 0223C19E 0021
	movs     r2, #0x58                ; 0223C1A0 5822
	bl       Sub_0223DC90             ; 0223C1A2 01f075fd
	movs     r4, #0                   ; 0223C1A6 0024
	cmp      r7, #0                   ; 0223C1A8 002f
	ble      .loc_0223C1EE            ; 0223C1AA 20dd
.loc_0223C1AC:
	ldr      r1, [r5, #0xc]           ; 0223C1AC e968
	add      r0, sp, #0x74            ; 0223C1AE 1da8
	bl       Sub_0223E240             ; 0223C1B0 02f046f8
	movs     r1, #0                   ; 0223C1B4 0021
	mvns     r1, r1                   ; 0223C1B6 c943
	cmp      r0, r1                   ; 0223C1B8 8842
	bne      .loc_0223C1D0            ; 0223C1BA 09d1
	ldr      r1, [pc, #0x218]         ; 0223C1BC 8649
	ldr      r0, [sp, #8]             ; 0223C1BE 0298
	movs     r2, #0xf                 ; 0223C1C0 0f22
	strb     r2, [r0, r1]             ; 0223C1C2 4254
	bl       Sub_0223C740             ; 0223C1C4 00f0bcfa
	movs     r0, #0                   ; 0223C1C8 0020
	add      sp, #0xc8                ; 0223C1CA 32b0
	mvns     r0, r0                   ; 0223C1CC c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C1CE f8bd
.loc_0223C1D0:
	cmp      r0, #0                   ; 0223C1D0 0028
	bne      .loc_0223C1DE            ; 0223C1D2 04d1
	bne      .loc_0223C1EE            ; 0223C1D4 0bd1
	ldr      r0, [r5, #0xc]           ; 0223C1D6 e868
	ldr      r0, [r0]                 ; 0223C1D8 0068
	cmp      r0, #1                   ; 0223C1DA 0128
	beq      .loc_0223C1EE            ; 0223C1DC 07d0
.loc_0223C1DE:
	adds     r0, r6, #0               ; 0223C1DE 301c
	bl       Thunk_0223E410           ; 0223C1E0 02f016f9
	adds     r0, r4, #1               ; 0223C1E4 601c
	lsls     r0, r0, #0x10            ; 0223C1E6 0004
	asrs     r4, r0, #0x10            ; 0223C1E8 0414
	cmp      r4, r7                   ; 0223C1EA bc42
	blt      .loc_0223C1AC            ; 0223C1EC dedb
.loc_0223C1EE:
	cmp      r4, r7                   ; 0223C1EE bc42
	bne      .loc_0223C206            ; 0223C1F0 09d1
	ldr      r1, [pc, #0x1e4]         ; 0223C1F2 7949
	ldr      r0, [sp, #8]             ; 0223C1F4 0298
	movs     r2, #0xf                 ; 0223C1F6 0f22
	strb     r2, [r0, r1]             ; 0223C1F8 4254
	bl       Sub_0223C740             ; 0223C1FA 00f0a1fa
	movs     r0, #0                   ; 0223C1FE 0020
	add      sp, #0xc8                ; 0223C200 32b0
	mvns     r0, r0                   ; 0223C202 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C204 f8bd
.loc_0223C206:
	ldr      r0, [r5, #0x34]          ; 0223C206 686b
	ldr      r1, [r5, #0x38]          ; 0223C208 a96b
	bl       Sub_0223C728             ; 0223C20A 00f08dfa
	ldr      r1, [r5, #0x38]          ; 0223C20E a96b
	adds     r2, r0, #0               ; 0223C210 021c
	str      r0, [sp, #0x1c]          ; 0223C212 0790
	bl       Sub_0223DBE4             ; 0223C214 01f0e6fc
	cmp      r0, #0                   ; 0223C218 0028
	beq      .loc_0223C236            ; 0223C21A 0cd0
	movs     r0, #0xc                 ; 0223C21C 0c20
	bl       Thunk_0223C7C4           ; 0223C21E 00f0d1fa
	ldr      r1, [pc, #0x1b4]         ; 0223C222 6d49
	ldr      r0, [sp, #8]             ; 0223C224 0298
	movs     r2, #0xf                 ; 0223C226 0f22
	strb     r2, [r0, r1]             ; 0223C228 4254
	bl       Sub_0223C740             ; 0223C22A 00f089fa
	movs     r0, #0                   ; 0223C22E 0020
	add      sp, #0xc8                ; 0223C230 32b0
	mvns     r0, r0                   ; 0223C232 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C234 f8bd
.loc_0223C236:
	ldr      r0, [pc, #0x1a8]         ; 0223C236 6a48
	movs     r1, #1                   ; 0223C238 0121
	strb     r1, [r0, #0x1c]          ; 0223C23A 0177
	bl       Sub_0223C740             ; 0223C23C 00f080fa
	movs     r0, #2                   ; 0223C240 0220
	adds     r1, r0, #0               ; 0223C242 011c
	movs     r2, #0                   ; 0223C244 0022
	bl       Thunk_0223DD18           ; 0223C246 01f067fd
	; ptr 0x022604C4
	ldr      r1, [pc, #0x188]         ; 0223C24A 6249
	cmp      r0, #0                   ; 0223C24C 0028
	str      r0, [r1]                 ; 0223C24E 0860
	bge      .loc_0223C266            ; 0223C250 09da
	ldr      r1, [pc, #0x184]         ; 0223C252 6149
	ldr      r0, [sp, #8]             ; 0223C254 0298
	movs     r2, #0xf                 ; 0223C256 0f22
	strb     r2, [r0, r1]             ; 0223C258 4254
	bl       Sub_0223C740             ; 0223C25A 00f071fa
	movs     r0, #0                   ; 0223C25E 0020
	add      sp, #0xc8                ; 0223C260 32b0
	mvns     r0, r0                   ; 0223C262 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C264 f8bd
.loc_0223C266:
	movs     r1, #4                   ; 0223C266 0421
	str      r1, [sp]                 ; 0223C268 0091
	ldr      r1, [pc, #0x178]         ; 0223C26A 5e49
	movs     r2, #1                   ; 0223C26C 0122
	add      r3, sp, #0x54            ; 0223C26E 15ab
	bl       Thunk_0223DD14           ; 0223C270 01f050fd
	cmp      r0, #0                   ; 0223C274 0028
	bge      .loc_0223C292            ; 0223C276 0cda
	movs     r0, #0xb                 ; 0223C278 0b20
	bl       Thunk_0223C7C4           ; 0223C27A 00f0a3fa
	ldr      r1, [pc, #0x158]         ; 0223C27E 5649
	ldr      r0, [sp, #8]             ; 0223C280 0298
	movs     r2, #0xf                 ; 0223C282 0f22
	strb     r2, [r0, r1]             ; 0223C284 4254
	bl       Sub_0223C740             ; 0223C286 00f05bfa
	movs     r0, #0                   ; 0223C28A 0020
	add      sp, #0xc8                ; 0223C28C 32b0
	mvns     r0, r0                   ; 0223C28E c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C290 f8bd
.loc_0223C292:
	add      r0, sp, #0x2c            ; 0223C292 0ba8
	movs     r1, #0                   ; 0223C294 0021
	movs     r2, #8                   ; 0223C296 0822
	bl       Sub_0223DC90             ; 0223C298 01f0fafc
	movs     r1, #2                   ; 0223C29C 0221
	add      r0, sp, #0x2c            ; 0223C29E 0ba8
	strb     r1, [r0, #1]             ; 0223C2A0 4170
	ldr      r0, [sp, #0x1c]          ; 0223C2A2 0798
	bl       Sub_0223DD34             ; 0223C2A4 01f046fd
	str      r0, [sp, #0x30]          ; 0223C2A8 0c90
	ldr      r0, [pc, #0x13c]         ; 0223C2AA 4f48
	bl       Sub_0223DD5C             ; 0223C2AC 01f056fd
	add      r1, sp, #0x2c            ; 0223C2B0 0ba9
	strh     r0, [r1, #2]             ; 0223C2B2 4880
	; ptr 0x022604C4
	ldr      r0, [pc, #0x11c]         ; 0223C2B4 4748
	add      r1, sp, #0x2c            ; 0223C2B6 0ba9
	ldr      r0, [r0]                 ; 0223C2B8 0068
	movs     r2, #8                   ; 0223C2BA 0822
	bl       Thunk_0223DD20           ; 0223C2BC 01f030fd
	cmp      r0, #0                   ; 0223C2C0 0028
	bge      .loc_0223C2D8            ; 0223C2C2 09da
	ldr      r1, [pc, #0x110]         ; 0223C2C4 4449
	ldr      r0, [sp, #8]             ; 0223C2C6 0298
	movs     r2, #0xf                 ; 0223C2C8 0f22
	strb     r2, [r0, r1]             ; 0223C2CA 4254
	bl       Sub_0223C740             ; 0223C2CC 00f038fa
	movs     r0, #0                   ; 0223C2D0 0020
	add      sp, #0xc8                ; 0223C2D2 32b0
	mvns     r0, r0                   ; 0223C2D4 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C2D6 f8bd
.loc_0223C2D8:
	; ptr 0x022604C4
	ldr      r3, [pc, #0xf8]          ; 0223C2D8 3e4b
	ldr      r0, [sp, #0x24]          ; 0223C2DA 0998
	ldr      r3, [r3]                 ; 0223C2DC 1b68
	add      r1, sp, #0x60            ; 0223C2DE 18a9
	add      r2, sp, #0xb0            ; 0223C2E0 2caa
	bl       Sub_0223D3CC             ; 0223C2E2 01f073f8
	movs     r1, #0                   ; 0223C2E6 0021
	mvns     r1, r1                   ; 0223C2E8 c943
	cmp      r0, r1                   ; 0223C2EA 8842
	bne      .loc_0223C30E            ; 0223C2EC 0fd1
	movs     r1, #1                   ; 0223C2EE 0121
	ldr      r0, [sp, #0x24]          ; 0223C2F0 0998
	lsls     r1, r1, #0xc             ; 0223C2F2 0903
	adds     r0, r0, r1               ; 0223C2F4 4018
	bl       Thunk_0223C7C4           ; 0223C2F6 00f065fa
	ldr      r1, [pc, #0xdc]          ; 0223C2FA 3749
	ldr      r0, [sp, #8]             ; 0223C2FC 0298
	movs     r2, #0xf                 ; 0223C2FE 0f22
	strb     r2, [r0, r1]             ; 0223C300 4254
	bl       Sub_0223C740             ; 0223C302 00f01dfa
	movs     r0, #0                   ; 0223C306 0020
	add      sp, #0xc8                ; 0223C308 32b0
	mvns     r0, r0                   ; 0223C30A c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C30C f8bd
.loc_0223C30E:
	ldr      r0, [sp, #0x18]          ; 0223C30E 0698
	ldr      r2, [pc, #0xd8]          ; 0223C310 364a
	movs     r1, #0                   ; 0223C312 0021
	bl       Sub_0223DC90             ; 0223C314 01f0bcfc
	add      r0, sp, #0x3c            ; 0223C318 0fa8
	bl       Sub_0223DE38             ; 0223C31A 01f08dfd
	; ptr 0x022604C4
	ldr      r0, [pc, #0xb4]          ; 0223C31E 2d48
	add      r1, sp, #0x3c            ; 0223C320 0fa9
	ldr      r0, [r0]                 ; 0223C322 0068
	bl       Sub_0223DE44             ; 0223C324 01f08efd
	ldr      r0, [sp, #0x14]          ; 0223C328 0598
	movs     r2, #0                   ; 0223C32A 0022
	str      r0, [sp, #0x34]          ; 0223C32C 0d90
	ldr      r0, [sp, #0x10]          ; 0223C32E 0498
	add      r1, sp, #0x3c            ; 0223C330 0fa9
	str      r0, [sp, #0x38]          ; 0223C332 0e90
	add      r0, sp, #0x34            ; 0223C334 0da8
	str      r0, [sp]                 ; 0223C336 0090
	; ptr 0x022604C4
	ldr      r0, [pc, #0x98]          ; 0223C338 2648
	adds     r3, r2, #0               ; 0223C33A 131c
	ldr      r0, [r0]                 ; 0223C33C 0068
	adds     r0, r0, #1               ; 0223C33E 401c
	bl       Sub_0223DCB0             ; 0223C340 01f0b6fc
	cmp      r0, #0                   ; 0223C344 0028
	bgt      .loc_0223C388            ; 0223C346 1fdc
	ldr      r0, [sp, #0x50]          ; 0223C348 1498
	add      r1, sp, #0x2c            ; 0223C34A 0ba9
	adds     r2, r0, #1               ; 0223C34C 421c
	str      r2, [sp, #0x50]          ; 0223C34E 1492
	movs     r0, #0x2c                ; 0223C350 2c20
	ldrsh    r0, [r1, r0]             ; 0223C352 085e
	cmp      r2, r0                   ; 0223C354 8242
	ble      .loc_0223C37E            ; 0223C356 12dd
	ldr      r0, [sp, #0x24]          ; 0223C358 0998
	cmp      r0, #0                   ; 0223C35A 0028
	bne      .loc_0223C366            ; 0223C35C 03d1
	movs     r0, #0xf                 ; 0223C35E 0f20
	bl       Thunk_0223C7C4           ; 0223C360 00f030fa
	b        .loc_0223C378            ; 0223C364 08e0
.loc_0223C366:
	cmp      r0, #1                   ; 0223C366 0128
	bne      .loc_0223C372            ; 0223C368 03d1
	movs     r0, #0x10                ; 0223C36A 1020
	bl       Thunk_0223C7C4           ; 0223C36C 00f02afa
	b        .loc_0223C378            ; 0223C370 02e0
.loc_0223C372:
	movs     r0, #0x11                ; 0223C372 1120
	bl       Thunk_0223C7C4           ; 0223C374 00f026fa
.loc_0223C378:
	movs     r5, #0                   ; 0223C378 0025
	mvns     r5, r5                   ; 0223C37A ed43
	b        .loc_0223C666            ; 0223C37C 73e1
.loc_0223C37E:
	movs     r0, #0x2e                ; 0223C37E 2e20
	ldrsh    r0, [r1, r0]             ; 0223C380 085e
	bl       Thunk_0223E410           ; 0223C382 02f045f8
	b        .loc_0223C04C            ; 0223C386 61e6
.loc_0223C388:
	movs     r0, #8                   ; 0223C388 0820
	str      r0, [sp, #0x44]          ; 0223C38A 1190
	add      r0, sp, #0x48            ; 0223C38C 12a8
	str      r0, [sp]                 ; 0223C38E 0090
	add      r0, sp, #0x44            ; 0223C390 11a8
	str      r0, [sp, #4]             ; 0223C392 0190
	; ptr 0x022604C4
	ldr      r0, [pc, #0x3c]          ; 0223C394 0f48
	ldr      r1, [sp, #0x18]          ; 0223C396 0699
	ldr      r0, [r0]                 ; 0223C398 0068
	ldr      r2, [pc, #0x54]          ; 0223C39A 154a
	adds     r1, #0xc                 ; 0223C39C 0c31
	movs     r3, #0                   ; 0223C39E 0023
	bl       Sub_0223DC9C             ; 0223C3A0 01f07cfc
	; ptr 0x022604C4
	ldr      r1, [pc, #0x2c]          ; 0223C3A4 0b49
	lsls     r0, r0, #0x10            ; 0223C3A6 0004
	ldr      r2, [r1]                 ; 0223C3A8 0a68
	ldr      r1, [sp, #0x18]          ; 0223C3AA 0699
	lsrs     r0, r0, #0x10            ; 0223C3AC 000c
	str      r2, [r1]                 ; 0223C3AE 0a60
	bl       Bswap16                  ; 0223C3B0 01f0f4fc
	ldr      r1, [sp, #0x18]          ; 0223C3B4 0699
	add      r2, sp, #0x50            ; 0223C3B6 14aa
	str      r0, [r1, #4]             ; 0223C3B8 4860
	; ptr 0x022604C4
	ldr      r0, [pc, #0x18]          ; 0223C3BA 0648
	add      r3, sp, #0xb0            ; 0223C3BC 2cab
	ldr      r0, [r0]                 ; 0223C3BE 0068
	str      r0, [sp]                 ; 0223C3C0 0090
	ldr      r0, [sp, #0x24]          ; 0223C3C2 0998
	bl       Sub_0223CB14             ; 0223C3C4 00f0a6fb
	str      r0, [sp, #0x20]          ; 0223C3C8 0890
	cmp      r0, #0x64                ; 0223C3CA 6428
	bne      .loc_0223C3F4            ; 0223C3CC 12d1
	movs     r5, #0                   ; 0223C3CE 0025
	b        .loc_0223C666            ; 0223C3D0 49e1
	.hword   0x46C0              ; 0223C3D2
	.word    0x022604C4          ; 0223C3D4
	.word    0x00000116          ; 0223C3D8
	.word    0x02261A44          ; 0223C3DC
	.word    0x02261A60          ; 0223C3E0
	.word    0x0000FFFF          ; 0223C3E4
	.word    0x00005790          ; 0223C3E8
	.word    0x000005F8          ; 0223C3EC
	.word    0x000005DC          ; 0223C3F0
.loc_0223C3F4:
	movs     r5, #0                   ; 0223C3F4 0025
	mvns     r5, r5                   ; 0223C3F6 ed43
	cmp      r0, r5                   ; 0223C3F8 a842
	bne      .loc_0223C3FE            ; 0223C3FA 00d1
	b        .loc_0223C666            ; 0223C3FC 33e1
.loc_0223C3FE:
	ldr      r1, [sp, #0x24]          ; 0223C3FE 0999
	cmp      r1, r0                   ; 0223C400 8142
	bne      .loc_0223C406            ; 0223C402 00d1
	b        .loc_0223C628            ; 0223C404 10e1
.loc_0223C406:
	cmp      r0, #2                   ; 0223C406 0228
	beq      .loc_0223C40C            ; 0223C408 00d0
	b        .loc_0223C622            ; 0223C40A 0ae1
.loc_0223C40C:
	; ptr 0x022604C4
	ldr      r0, [pc, #0x300]         ; 0223C40C c048
	ldr      r0, [r0]                 ; 0223C40E 0068
	cmp      r0, r5                   ; 0223C410 a842
	beq      .loc_0223C418            ; 0223C412 01d0
	bl       Thunk_0223DD2C           ; 0223C414 01f08afc
.loc_0223C418:
	movs     r1, #0                   ; 0223C418 0021
	; ptr 0x022604C4
	ldr      r0, [pc, #0x2f4]         ; 0223C41A bd48
	mvns     r1, r1                   ; 0223C41C c943
	str      r1, [r0]                 ; 0223C41E 0160
	bl       Sub_0223DC3C             ; 0223C420 01f00cfc
	cmp      r0, #0                   ; 0223C424 0028
	beq      .loc_0223C43C            ; 0223C426 09d0
	ldr      r1, [pc, #0x2e8]         ; 0223C428 ba49
	ldr      r0, [sp, #8]             ; 0223C42A 0298
	movs     r2, #0xf                 ; 0223C42C 0f22
	strb     r2, [r0, r1]             ; 0223C42E 4254
	bl       Sub_0223C740             ; 0223C430 00f086f9
	movs     r0, #0                   ; 0223C434 0020
	add      sp, #0xc8                ; 0223C436 32b0
	mvns     r0, r0                   ; 0223C438 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C43A f8bd
.loc_0223C43C:
	movs     r0, #4                   ; 0223C43C 0420
	movs     r4, #0                   ; 0223C43E 0024
	bl       Sub_0223CAE8             ; 0223C440 00f052fb
	add      r1, sp, #0x2c            ; 0223C444 0ba9
	movs     r0, #0x30                ; 0223C446 3020
	ldrsh    r7, [r1, r0]             ; 0223C448 0f5e
	ldr      r5, [pc, #0x2cc]         ; 0223C44A b34d
.loc_0223C44C:
	ldr      r0, [r5, #4]             ; 0223C44C 6868
	cmp      r0, #0                   ; 0223C44E 0028
	beq      .loc_0223C45A            ; 0223C450 03d0
	bl       Sub_0223BC10             ; 0223C452 fff7ddfb
	movs     r0, #0                   ; 0223C456 0020
	str      r0, [r5, #4]             ; 0223C458 6860
.loc_0223C45A:
	ldr      r0, [pc, #0x2c0]         ; 0223C45A b048
	bl       Sub_0223E0C8             ; 0223C45C 01f034fe
	movs     r1, #0                   ; 0223C460 0021
	mvns     r1, r1                   ; 0223C462 c943
	cmp      r0, r1                   ; 0223C464 8842
	bne      .loc_0223C47C            ; 0223C466 09d1
	ldr      r1, [pc, #0x2a8]         ; 0223C468 aa49
	ldr      r0, [sp, #8]             ; 0223C46A 0298
	movs     r2, #0xf                 ; 0223C46C 0f22
	strb     r2, [r0, r1]             ; 0223C46E 4254
	bl       Sub_0223C740             ; 0223C470 00f066f9
	movs     r0, #0                   ; 0223C474 0020
	add      sp, #0xc8                ; 0223C476 32b0
	mvns     r0, r0                   ; 0223C478 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C47A f8bd
.loc_0223C47C:
	ldr      r0, [r5, #4]             ; 0223C47C 6868
	bl       WifiAoss_0223C9F8        ; 0223C47E 00f0bbfa
	cmp      r0, #4                   ; 0223C482 0428
	bne      .loc_0223C49A            ; 0223C484 09d1
	ldr      r1, [pc, #0x28c]         ; 0223C486 a349
	ldr      r0, [sp, #8]             ; 0223C488 0298
	movs     r2, #2                   ; 0223C48A 0222
	strb     r2, [r0, r1]             ; 0223C48C 4254
	bl       Sub_0223C740             ; 0223C48E 00f057f9
	movs     r0, #0                   ; 0223C492 0020
	add      sp, #0xc8                ; 0223C494 32b0
	mvns     r0, r0                   ; 0223C496 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C498 f8bd
.loc_0223C49A:
	cmp      r0, #0                   ; 0223C49A 0028
	beq      .loc_0223C4C4            ; 0223C49C 12d0
	cmp      r4, r7                   ; 0223C49E bc42
	blt      .loc_0223C4B6            ; 0223C4A0 09db
	ldr      r1, [pc, #0x270]         ; 0223C4A2 9c49
	ldr      r0, [sp, #8]             ; 0223C4A4 0298
	movs     r2, #1                   ; 0223C4A6 0122
	strb     r2, [r0, r1]             ; 0223C4A8 4254
	bl       Sub_0223C740             ; 0223C4AA 00f049f9
	movs     r0, #0                   ; 0223C4AE 0020
	add      sp, #0xc8                ; 0223C4B0 32b0
	mvns     r0, r0                   ; 0223C4B2 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C4B4 f8bd
.loc_0223C4B6:
	adds     r0, r6, #0               ; 0223C4B6 301c
	bl       Thunk_0223E410           ; 0223C4B8 01f0aaff
	adds     r0, r4, #1               ; 0223C4BC 601c
	lsls     r0, r0, #0x10            ; 0223C4BE 0004
	asrs     r4, r0, #0x10            ; 0223C4C0 0414
	b        .loc_0223C44C            ; 0223C4C2 c3e7
.loc_0223C4C4:
	movs     r0, #0x58                ; 0223C4C4 5820
	bl       Sub_0223BC00             ; 0223C4C6 fff79bfb
	ldr      r1, [pc, #0x24c]         ; 0223C4CA 9349
	cmp      r0, #0                   ; 0223C4CC 0028
	str      r0, [r1, #0xc]           ; 0223C4CE c860
	bne      .loc_0223C4E6            ; 0223C4D0 09d1
	ldr      r1, [pc, #0x240]         ; 0223C4D2 9049
	ldr      r0, [sp, #8]             ; 0223C4D4 0298
	movs     r2, #0xf                 ; 0223C4D6 0f22
	strb     r2, [r0, r1]             ; 0223C4D8 4254
	bl       Sub_0223C740             ; 0223C4DA 00f031f9
	movs     r0, #0                   ; 0223C4DE 0020
	add      sp, #0xc8                ; 0223C4E0 32b0
	mvns     r0, r0                   ; 0223C4E2 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C4E4 f8bd
.loc_0223C4E6:
	movs     r1, #0                   ; 0223C4E6 0021
	movs     r2, #0x58                ; 0223C4E8 5822
	bl       Sub_0223DC90             ; 0223C4EA 01f0d1fb
	add      r1, sp, #0x2c            ; 0223C4EE 0ba9
	movs     r0, #0x30                ; 0223C4F0 3020
	ldrsh    r5, [r1, r0]             ; 0223C4F2 0d5e
	movs     r4, #0                   ; 0223C4F4 0024
	cmp      r5, #0                   ; 0223C4F6 002d
	ble      .loc_0223C53E            ; 0223C4F8 21dd
	ldr      r7, [pc, #0x21c]         ; 0223C4FA 874f
.loc_0223C4FC:
	ldr      r1, [r7, #0xc]           ; 0223C4FC f968
	add      r0, sp, #0x74            ; 0223C4FE 1da8
	bl       Sub_0223E240             ; 0223C500 01f09efe
	movs     r1, #0                   ; 0223C504 0021
	mvns     r1, r1                   ; 0223C506 c943
	cmp      r0, r1                   ; 0223C508 8842
	bne      .loc_0223C520            ; 0223C50A 09d1
	ldr      r1, [pc, #0x204]         ; 0223C50C 8149
	ldr      r0, [sp, #8]             ; 0223C50E 0298
	movs     r2, #0xf                 ; 0223C510 0f22
	strb     r2, [r0, r1]             ; 0223C512 4254
	bl       Sub_0223C740             ; 0223C514 00f014f9
	movs     r0, #0                   ; 0223C518 0020
	add      sp, #0xc8                ; 0223C51A 32b0
	mvns     r0, r0                   ; 0223C51C c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C51E f8bd
.loc_0223C520:
	cmp      r0, #0                   ; 0223C520 0028
	bne      .loc_0223C52E            ; 0223C522 04d1
	bne      .loc_0223C53E            ; 0223C524 0bd1
	ldr      r0, [r7, #0xc]           ; 0223C526 f868
	ldr      r0, [r0]                 ; 0223C528 0068
	cmp      r0, #1                   ; 0223C52A 0128
	beq      .loc_0223C53E            ; 0223C52C 07d0
.loc_0223C52E:
	adds     r0, r6, #0               ; 0223C52E 301c
	bl       Thunk_0223E410           ; 0223C530 01f06eff
	adds     r0, r4, #1               ; 0223C534 601c
	lsls     r0, r0, #0x10            ; 0223C536 0004
	asrs     r4, r0, #0x10            ; 0223C538 0414
	cmp      r4, r5                   ; 0223C53A ac42
	blt      .loc_0223C4FC            ; 0223C53C dedb
.loc_0223C53E:
	add      r0, sp, #0x2c            ; 0223C53E 0ba8
	movs     r1, #0x30                ; 0223C540 3021
	ldrsh    r0, [r0, r1]             ; 0223C542 405e
	cmp      r4, r0                   ; 0223C544 8442
	bne      .loc_0223C55C            ; 0223C546 09d1
	ldr      r0, [sp, #8]             ; 0223C548 0298
	movs     r2, #0xf                 ; 0223C54A 0f22
	adds     r1, #0xe6                ; 0223C54C e631
	strb     r2, [r0, r1]             ; 0223C54E 4254
	bl       Sub_0223C740             ; 0223C550 00f0f6f8
	movs     r0, #0                   ; 0223C554 0020
	add      sp, #0xc8                ; 0223C556 32b0
	mvns     r0, r0                   ; 0223C558 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C55A f8bd
.loc_0223C55C:
	ldr      r1, [pc, #0x1b8]         ; 0223C55C 6e49
	ldr      r0, [sp, #0x1c]          ; 0223C55E 0798
	ldr      r1, [r1, #0x38]          ; 0223C560 896b
	adds     r2, r0, #0               ; 0223C562 021c
	bl       Sub_0223DBE4             ; 0223C564 01f03efb
	cmp      r0, #0                   ; 0223C568 0028
	beq      .loc_0223C586            ; 0223C56A 0cd0
	movs     r0, #0xc                 ; 0223C56C 0c20
	bl       Thunk_0223C7C4           ; 0223C56E 00f029f9
	ldr      r1, [pc, #0x1a0]         ; 0223C572 6849
	ldr      r0, [sp, #8]             ; 0223C574 0298
	movs     r2, #0xf                 ; 0223C576 0f22
	strb     r2, [r0, r1]             ; 0223C578 4254
	bl       Sub_0223C740             ; 0223C57A 00f0e1f8
	movs     r0, #0                   ; 0223C57E 0020
	add      sp, #0xc8                ; 0223C580 32b0
	mvns     r0, r0                   ; 0223C582 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C584 f8bd
.loc_0223C586:
	bl       Sub_0223C740             ; 0223C586 00f0dbf8
	movs     r0, #2                   ; 0223C58A 0220
	adds     r1, r0, #0               ; 0223C58C 011c
	movs     r2, #0                   ; 0223C58E 0022
	bl       Thunk_0223DD18           ; 0223C590 01f0c2fb
	; ptr 0x022604C4
	ldr      r1, [pc, #0x178]         ; 0223C594 5e49
	cmp      r0, #0                   ; 0223C596 0028
	str      r0, [r1]                 ; 0223C598 0860
	bge      .loc_0223C5B0            ; 0223C59A 09da
	ldr      r1, [pc, #0x174]         ; 0223C59C 5d49
	ldr      r0, [sp, #8]             ; 0223C59E 0298
	movs     r2, #0xf                 ; 0223C5A0 0f22
	strb     r2, [r0, r1]             ; 0223C5A2 4254
	bl       Sub_0223C740             ; 0223C5A4 00f0ccf8
	movs     r0, #0                   ; 0223C5A8 0020
	add      sp, #0xc8                ; 0223C5AA 32b0
	mvns     r0, r0                   ; 0223C5AC c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C5AE f8bd
.loc_0223C5B0:
	movs     r1, #4                   ; 0223C5B0 0421
	str      r1, [sp]                 ; 0223C5B2 0091
	ldr      r1, [pc, #0x168]         ; 0223C5B4 5a49
	movs     r2, #1                   ; 0223C5B6 0122
	add      r3, sp, #0x54            ; 0223C5B8 15ab
	bl       Thunk_0223DD14           ; 0223C5BA 01f0abfb
	cmp      r0, #0                   ; 0223C5BE 0028
	bge      .loc_0223C5DC            ; 0223C5C0 0cda
	movs     r0, #0xb                 ; 0223C5C2 0b20
	bl       Thunk_0223C7C4           ; 0223C5C4 00f0fef8
	ldr      r1, [pc, #0x148]         ; 0223C5C8 5249
	ldr      r0, [sp, #8]             ; 0223C5CA 0298
	movs     r2, #0xf                 ; 0223C5CC 0f22
	strb     r2, [r0, r1]             ; 0223C5CE 4254
	bl       Sub_0223C740             ; 0223C5D0 00f0b6f8
	movs     r0, #0                   ; 0223C5D4 0020
	add      sp, #0xc8                ; 0223C5D6 32b0
	mvns     r0, r0                   ; 0223C5D8 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C5DA f8bd
.loc_0223C5DC:
	add      r0, sp, #0x2c            ; 0223C5DC 0ba8
	movs     r1, #0                   ; 0223C5DE 0021
	movs     r2, #8                   ; 0223C5E0 0822
	bl       Sub_0223DC90             ; 0223C5E2 01f055fb
	movs     r1, #2                   ; 0223C5E6 0221
	add      r0, sp, #0x2c            ; 0223C5E8 0ba8
	strb     r1, [r0, #1]             ; 0223C5EA 4170
	ldr      r0, [sp, #0x1c]          ; 0223C5EC 0798
	bl       Sub_0223DD34             ; 0223C5EE 01f0a1fb
	str      r0, [sp, #0x30]          ; 0223C5F2 0c90
	ldr      r0, [pc, #0x12c]         ; 0223C5F4 4b48
	bl       Sub_0223DD5C             ; 0223C5F6 01f0b1fb
	add      r1, sp, #0x2c            ; 0223C5FA 0ba9
	strh     r0, [r1, #2]             ; 0223C5FC 4880
	; ptr 0x022604C4
	ldr      r0, [pc, #0x110]         ; 0223C5FE 4448
	add      r1, sp, #0x2c            ; 0223C600 0ba9
	ldr      r0, [r0]                 ; 0223C602 0068
	movs     r2, #8                   ; 0223C604 0822
	bl       Thunk_0223DD20           ; 0223C606 01f08bfb
	cmp      r0, #0                   ; 0223C60A 0028
	bge      .loc_0223C622            ; 0223C60C 09da
	ldr      r1, [pc, #0x104]         ; 0223C60E 4149
	ldr      r0, [sp, #8]             ; 0223C610 0298
	movs     r2, #0xf                 ; 0223C612 0f22
	strb     r2, [r0, r1]             ; 0223C614 4254
	bl       Sub_0223C740             ; 0223C616 00f093f8
	movs     r0, #0                   ; 0223C61A 0020
	add      sp, #0xc8                ; 0223C61C 32b0
	mvns     r0, r0                   ; 0223C61E c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C620 f8bd
.loc_0223C622:
	ldr      r0, [sp, #0x20]          ; 0223C622 0898
	str      r0, [sp, #0x24]          ; 0223C624 0990
	b        .loc_0223C00E            ; 0223C626 f2e4
.loc_0223C628:
	str      r0, [sp, #0x24]          ; 0223C628 0990
	add      r1, sp, #0x2c            ; 0223C62A 0ba9
	movs     r0, #0x2c                ; 0223C62C 2c20
	ldrsh    r0, [r1, r0]             ; 0223C62E 085e
	ldr      r2, [sp, #0x50]          ; 0223C630 149a
	cmp      r2, r0                   ; 0223C632 8242
	ble      .loc_0223C65C            ; 0223C634 12dd
	ldr      r0, [sp, #0x20]          ; 0223C636 0898
	cmp      r0, #0                   ; 0223C638 0028
	bne      .loc_0223C644            ; 0223C63A 03d1
	movs     r0, #0xf                 ; 0223C63C 0f20
	bl       Thunk_0223C7C4           ; 0223C63E 00f0c1f8
	b        .loc_0223C656            ; 0223C642 08e0
.loc_0223C644:
	cmp      r0, #1                   ; 0223C644 0128
	bne      .loc_0223C650            ; 0223C646 03d1
	movs     r0, #0x10                ; 0223C648 1020
	bl       Thunk_0223C7C4           ; 0223C64A 00f0bbf8
	b        .loc_0223C656            ; 0223C64E 02e0
.loc_0223C650:
	movs     r0, #0x11                ; 0223C650 1120
	bl       Thunk_0223C7C4           ; 0223C652 00f0b7f8
.loc_0223C656:
	movs     r5, #0                   ; 0223C656 0025
	mvns     r5, r5                   ; 0223C658 ed43
	b        .loc_0223C666            ; 0223C65A 04e0
.loc_0223C65C:
	movs     r0, #0x2e                ; 0223C65C 2e20
	ldrsh    r0, [r1, r0]             ; 0223C65E 085e
	bl       Thunk_0223E410           ; 0223C660 01f0d6fe
	b        .loc_0223C00E            ; 0223C664 d3e4
.loc_0223C666:
	; ptr 0x022604C4
	ldr      r0, [pc, #0xa8]          ; 0223C666 2a48
	movs     r1, #0                   ; 0223C668 0021
	ldr      r0, [r0]                 ; 0223C66A 0068
	mvns     r1, r1                   ; 0223C66C c943
	cmp      r0, r1                   ; 0223C66E 8842
	beq      .loc_0223C676            ; 0223C670 01d0
	bl       Thunk_0223DD2C           ; 0223C672 01f05bfb
.loc_0223C676:
	movs     r1, #0                   ; 0223C676 0021
	; ptr 0x022604C4
	ldr      r0, [pc, #0x94]          ; 0223C678 2548
	mvns     r1, r1                   ; 0223C67A c943
	str      r1, [r0]                 ; 0223C67C 0160
	bl       Sub_0223DC3C             ; 0223C67E 01f0ddfa
	cmp      r0, #0                   ; 0223C682 0028
	beq      .loc_0223C69A            ; 0223C684 09d0
	ldr      r1, [pc, #0x8c]          ; 0223C686 2349
	ldr      r0, [sp, #8]             ; 0223C688 0298
	movs     r2, #0xf                 ; 0223C68A 0f22
	strb     r2, [r0, r1]             ; 0223C68C 4254
	bl       Sub_0223C740             ; 0223C68E 00f057f8
	movs     r0, #0                   ; 0223C692 0020
	add      sp, #0xc8                ; 0223C694 32b0
	mvns     r0, r0                   ; 0223C696 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C698 f8bd
.loc_0223C69A:
	cmp      r5, #0                   ; 0223C69A 002d
	beq      .loc_0223C6EA            ; 0223C69C 25d0
	bl       Thunk_0223C7D0           ; 0223C69E 00f097f8
	subs     r0, #0xf                 ; 0223C6A2 0f38
	cmp      r0, #6                   ; 0223C6A4 0628
	bhi      .loc_0223C6D6            ; 0223C6A6 16d8
	adds     r0, r0, r0               ; 0223C6A8 0018
	add      r0, pc                   ; 0223C6AA 7844
	ldrh     r0, [r0, #6]             ; 0223C6AC c088
	lsls     r0, r0, #0x10            ; 0223C6AE 0004
	asrs     r0, r0, #0x10            ; 0223C6B0 0014
	add      pc, r0                   ; 0223C6B2 8744
	.word    0x0010000C          ; 0223C6B4
	.word    0x00200014          ; 0223C6B8
	.word    0x00180020          ; 0223C6BC
	.hword   0x001C              ; 0223C6C0
.loc_0223C6C2:
	movs     r2, #3                   ; 0223C6C2 0322
	b        .loc_0223C6D8            ; 0223C6C4 08e0
.loc_0223C6C6:
	movs     r2, #4                   ; 0223C6C6 0422
	b        .loc_0223C6D8            ; 0223C6C8 06e0
.loc_0223C6CA:
	movs     r2, #5                   ; 0223C6CA 0522
	b        .loc_0223C6D8            ; 0223C6CC 04e0
.loc_0223C6CE:
	movs     r2, #7                   ; 0223C6CE 0722
	b        .loc_0223C6D8            ; 0223C6D0 02e0
.loc_0223C6D2:
	movs     r2, #8                   ; 0223C6D2 0822
	b        .loc_0223C6D8            ; 0223C6D4 00e0
.loc_0223C6D6:
	movs     r2, #0xf                 ; 0223C6D6 0f22
.loc_0223C6D8:
	ldr      r1, [pc, #0x38]          ; 0223C6D8 0e49
	ldr      r0, [sp, #8]             ; 0223C6DA 0298
	strb     r2, [r0, r1]             ; 0223C6DC 4254
	bl       Sub_0223C740             ; 0223C6DE 00f02ff8
	movs     r0, #0                   ; 0223C6E2 0020
	add      sp, #0xc8                ; 0223C6E4 32b0
	mvns     r0, r0                   ; 0223C6E6 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C6E8 f8bd
.loc_0223C6EA:
	ldr      r0, [sp, #8]             ; 0223C6EA 0298
	bl       Sub_0223C7DC             ; 0223C6EC 00f076f8
	cmp      r0, #0                   ; 0223C6F0 0028
	beq      .loc_0223C708            ; 0223C6F2 09d0
	ldr      r1, [pc, #0x1c]          ; 0223C6F4 0749
	ldr      r0, [sp, #8]             ; 0223C6F6 0298
	movs     r2, #6                   ; 0223C6F8 0622
	strb     r2, [r0, r1]             ; 0223C6FA 4254
	bl       Sub_0223C740             ; 0223C6FC 00f020f8
	movs     r0, #0                   ; 0223C700 0020
	add      sp, #0xc8                ; 0223C702 32b0
	mvns     r0, r0                   ; 0223C704 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C706 f8bd
.loc_0223C708:
	movs     r0, #0                   ; 0223C708 0020
	add      sp, #0xc8                ; 0223C70A 32b0
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C70C f8bd
	.hword   0x46C0              ; 0223C70E
	.word    0x022604C4          ; 0223C710
	.word    0x00000116          ; 0223C714
	.word    0x02261A40          ; 0223C718
	.word    0x02261A44          ; 0223C71C
	.word    0x0000FFFF          ; 0223C720
	.word    0x00005790          ; 0223C724


Sub_0223C728::
; Leaf function (calls nothing)
; thumb at 0x0223C728, 0x18 bytes
; called from 1 known site(s)
	.thumb
	adds     r2, r0, #0               ; 0223C728 021c
	ands     r2, r1                   ; 0223C72A 0a40
	mvns     r1, r1                   ; 0223C72C c943
	ands     r0, r1                   ; 0223C72E 0840
	adds     r0, r0, #1               ; 0223C730 401c
	orrs     r0, r2                   ; 0223C732 1043
	orrs     r1, r2                   ; 0223C734 1143
	cmp      r0, r1                   ; 0223C736 8842
	blo      .loc_0223C73E            ; 0223C738 01d3
	movs     r0, #1                   ; 0223C73A 0120
	orrs     r0, r2                   ; 0223C73C 1043
.loc_0223C73E:
	bx       lr                       ; 0223C73E 7047


Sub_0223C740::
; General logic (not yet identified)
; thumb at 0x0223C740, 0x2C bytes
; calls: Sub_0223BC10
; called from 2 known site(s)
	.thumb
	push     {r3, lr}                 ; 0223C740 08b5
	ldr      r0, [pc, #0x24]          ; 0223C742 0948
	ldr      r0, [r0, #0xc]           ; 0223C744 c068
	cmp      r0, #0                   ; 0223C746 0028
	beq      .loc_0223C754            ; 0223C748 04d0
	bl       Sub_0223BC10             ; 0223C74A fff761fa
	ldr      r0, [pc, #0x18]          ; 0223C74E 0648
	movs     r1, #0                   ; 0223C750 0021
	str      r1, [r0, #0xc]           ; 0223C752 c160
.loc_0223C754:
	ldr      r0, [pc, #0x10]          ; 0223C754 0448
	ldr      r0, [r0, #4]             ; 0223C756 4068
	cmp      r0, #0                   ; 0223C758 0028
	beq      .loc_0223C766            ; 0223C75A 04d0
	bl       Sub_0223BC10             ; 0223C75C fff758fa
	ldr      r0, [pc, #4]             ; 0223C760 0148
	movs     r1, #0                   ; 0223C762 0021
	str      r1, [r0, #4]             ; 0223C764 4160
.loc_0223C766:
	pop      {r3, pc}                 ; 0223C766 08bd
	.word    0x02261A40          ; 0223C768


Sub_0223C76C::
; General logic (not yet identified)
; thumb at 0x0223C76C, 0x58 bytes
; calls: Sub_0223DC90
; called from 1 known site(s)
	.thumb
	push     {r4, lr}                 ; 0223C76C 10b5
	adds     r4, r0, #0               ; 0223C76E 041c
	ldr      r0, [pc, #0x3c]          ; 0223C770 0f48
	movs     r1, #0                   ; 0223C772 0021
	movs     r2, #8                   ; 0223C774 0822
	bl       Sub_0223DC90             ; 0223C776 01f08bfa
	ldr      r0, [pc, #0x38]          ; 0223C77A 0e48
	movs     r1, #1                   ; 0223C77C 0121
	str      r1, [r0, #0x10]          ; 0223C77E 0161
	ldr      r0, [pc, #0x34]          ; 0223C780 0d48
	movs     r1, #0                   ; 0223C782 0021
	movs     r2, #0x1c                ; 0223C784 1c22
	bl       Sub_0223DC90             ; 0223C786 01f083fa
	ldr      r1, [pc, #0x28]          ; 0223C78A 0a49
	adds     r0, r4, #6               ; 0223C78C a01d
	str      r0, [r1, #0x24]          ; 0223C78E 4862
	ldrh     r0, [r4, #4]             ; 0223C790 a088
	movs     r3, #0                   ; 0223C792 0023
	str      r0, [r1, #0x28]          ; 0223C794 8862
	ldrh     r2, [r4]                 ; 0223C796 2288
	movs     r0, #0xf                 ; 0223C798 0f20
	ands     r0, r2                   ; 0223C79A 1040
	str      r0, [r1, #0x2c]          ; 0223C79C c862
	ldrb     r2, [r4, #2]             ; 0223C79E a278
	ldr      r0, [pc, #0x18]          ; 0223C7A0 0648
	strb     r2, [r0, #0x1d]          ; 0223C7A2 4277
	ldr      r2, [pc, #0x18]          ; 0223C7A4 064a
	str      r3, [r1, #0x30]          ; 0223C7A6 0b63
	str      r2, [r1, #0x34]          ; 0223C7A8 4a63
	strb     r3, [r0, #0x1c]          ; 0223C7AA 0377
	pop      {r4, pc}                 ; 0223C7AC 10bd
	.hword   0x46C0              ; 0223C7AE
	.word    0x022627A0          ; 0223C7B0
	.word    0x02261A40          ; 0223C7B4
	.word    0x02261A64          ; 0223C7B8
	.word    0x02261A60          ; 0223C7BC
	.word    0xC0A80B01          ; 0223C7C0


Thunk_0223C7C4::
; Thunk/veneer: forwards control to another routine
; thumb at 0x0223C7C4, 0xC bytes
; called from 8 known site(s)
	.thumb
	ldr      r1, [pc, #4]             ; 0223C7C4 0149
	str      r0, [r1, #0x10]          ; 0223C7C6 0861
	bx       lr                       ; 0223C7C8 7047
	.hword   0x46C0              ; 0223C7CA
	.word    0x02261A40          ; 0223C7CC


Thunk_0223C7D0::
; Thunk/veneer: forwards control to another routine
; thumb at 0x0223C7D0, 0xC bytes
; called from 2 known site(s)
	.thumb
	ldr      r0, [pc, #4]             ; 0223C7D0 0148
	ldr      r0, [r0, #0x10]          ; 0223C7D2 0069
	bx       lr                       ; 0223C7D4 7047
	.hword   0x46C0              ; 0223C7D6
	.word    0x02261A40          ; 0223C7D8


Sub_0223C7DC::
; General logic (not yet identified)
; thumb at 0x0223C7DC, 0x1F8 bytes
; calls: Sub_0223DC90, Sub_0223DC80, Strlen_0223DDB4, Strlen_0223C9D4
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223C7DC f8b5
	sub      sp, #8                   ; 0223C7DE 82b0
	adds     r7, r0, #0               ; 0223C7E0 071c
	ldr      r0, [pc, #0x1d0]         ; 0223C7E2 7448
	ldr      r2, [pc, #0x1d0]         ; 0223C7E4 744a
	str      r0, [sp, #4]             ; 0223C7E6 0190
	ldr      r0, [pc, #0x1d0]         ; 0223C7E8 7448
	adds     r4, r7, r2               ; 0223C7EA bc18
	ldr      r6, [pc, #0x1d0]         ; 0223C7EC 744e
	ldr      r5, [pc, #0x1d4]         ; 0223C7EE 754d
	str      r0, [sp]                 ; 0223C7F0 0090
	bne      .loc_0223C7FC            ; 0223C7F2 03d1
	movs     r0, #0                   ; 0223C7F4 0020
	add      sp, #8                   ; 0223C7F6 02b0
	mvns     r0, r0                   ; 0223C7F8 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C7FA f8bd
.loc_0223C7FC:
	ldr      r1, [pc, #0x1c8]         ; 0223C7FC 7249
	adds     r2, #0x3d                ; 0223C7FE 3d32
	ldr      r0, [r1, #0x2c]          ; 0223C800 c86a
	ldr      r1, [r1, #0x30]          ; 0223C802 096b
	ands     r0, r1                   ; 0223C804 0840
	strh     r0, [r7]                 ; 0223C806 3880
	adds     r0, r4, #0               ; 0223C808 201c
	movs     r1, #0                   ; 0223C80A 0021
	bl       Sub_0223DC90             ; 0223C80C 01f040fa
	ldrh     r1, [r7]                 ; 0223C810 3988
	movs     r0, #1                   ; 0223C812 0120
	tst      r0, r1                   ; 0223C814 0842
	beq      .loc_0223C87A            ; 0223C816 30d0
	adds     r1, r6, #0               ; 0223C818 311c
	ldr      r2, [r6, #4]             ; 0223C81A 7268
	adds     r0, r4, #0               ; 0223C81C 201c
	adds     r1, #0x30                ; 0223C81E 3031
	bl       Sub_0223DC80             ; 0223C820 01f02efa
	adds     r1, r6, #0               ; 0223C824 311c
	ldr      r2, [r6, #4]             ; 0223C826 7268
	adds     r0, r4, #6               ; 0223C828 a01d
	adds     r1, #0x70                ; 0223C82A 7031
	bl       Sub_0223DC80             ; 0223C82C 01f028fa
	adds     r0, r4, #0               ; 0223C830 201c
	adds     r1, r6, #0               ; 0223C832 311c
	ldr      r2, [r6, #4]             ; 0223C834 7268
	adds     r0, #0xc                 ; 0223C836 0c30
	adds     r1, #0xb0                ; 0223C838 b031
	bl       Sub_0223DC80             ; 0223C83A 01f021fa
	adds     r0, r4, #0               ; 0223C83E 201c
	adds     r1, r6, #0               ; 0223C840 311c
	ldr      r2, [r6, #4]             ; 0223C842 7268
	adds     r0, #0x12                ; 0223C844 1230
	adds     r1, #0xf0                ; 0223C846 f031
	bl       Sub_0223DC80             ; 0223C848 01f01afa
	adds     r0, r6, #0               ; 0223C84C 301c
	adds     r0, #8                   ; 0223C84E 0830
	bl       Strlen_0223DDB4          ; 0223C850 01f0b0fa
	adds     r1, r0, #0               ; 0223C854 011c
	adds     r0, r6, #0               ; 0223C856 301c
	adds     r0, #8                   ; 0223C858 0830
	bl       Strlen_0223C9D4          ; 0223C85A 00f0bbf8
	cmp      r0, #0                   ; 0223C85E 0028
	beq      .loc_0223C864            ; 0223C860 00d0
	b        .loc_0223C9A0            ; 0223C862 9de0
.loc_0223C864:
	adds     r0, r6, #0               ; 0223C864 301c
	adds     r0, #8                   ; 0223C866 0830
	bl       Strlen_0223DDB4          ; 0223C868 01f0a4fa
	adds     r2, r0, #0               ; 0223C86C 021c
	adds     r0, r4, #0               ; 0223C86E 201c
	adds     r6, #8                   ; 0223C870 0836
	adds     r0, #0x18                ; 0223C872 1830
	adds     r1, r6, #0               ; 0223C874 311c
	bl       Sub_0223DC80             ; 0223C876 01f003fa
.loc_0223C87A:
	ldrh     r1, [r7]                 ; 0223C87A 3988
	movs     r0, #2                   ; 0223C87C 0220
	tst      r0, r1                   ; 0223C87E 0842
	beq      .loc_0223C8E6            ; 0223C880 31d0
	adds     r0, r4, #0               ; 0223C882 201c
	adds     r1, r5, #0               ; 0223C884 291c
	ldr      r2, [r5, #4]             ; 0223C886 6a68
	adds     r0, #0x39                ; 0223C888 3930
	adds     r1, #0x30                ; 0223C88A 3031
	bl       Sub_0223DC80             ; 0223C88C 01f0f8f9
	adds     r0, r4, #0               ; 0223C890 201c
	adds     r1, r5, #0               ; 0223C892 291c
	ldr      r2, [r5, #4]             ; 0223C894 6a68
	adds     r0, #0x47                ; 0223C896 4730
	adds     r1, #0x70                ; 0223C898 7031
	bl       Sub_0223DC80             ; 0223C89A 01f0f1f9
	adds     r0, r4, #0               ; 0223C89E 201c
	adds     r1, r5, #0               ; 0223C8A0 291c
	ldr      r2, [r5, #4]             ; 0223C8A2 6a68
	adds     r0, #0x55                ; 0223C8A4 5530
	adds     r1, #0xb0                ; 0223C8A6 b031
	bl       Sub_0223DC80             ; 0223C8A8 01f0eaf9
	adds     r0, r4, #0               ; 0223C8AC 201c
	adds     r1, r5, #0               ; 0223C8AE 291c
	ldr      r2, [r5, #4]             ; 0223C8B0 6a68
	adds     r0, #0x63                ; 0223C8B2 6330
	adds     r1, #0xf0                ; 0223C8B4 f031
	bl       Sub_0223DC80             ; 0223C8B6 01f0e3f9
	adds     r0, r5, #0               ; 0223C8BA 281c
	adds     r0, #8                   ; 0223C8BC 0830
	bl       Strlen_0223DDB4          ; 0223C8BE 01f079fa
	adds     r1, r0, #0               ; 0223C8C2 011c
	adds     r0, r5, #0               ; 0223C8C4 281c
	adds     r0, #8                   ; 0223C8C6 0830
	bl       Strlen_0223C9D4          ; 0223C8C8 00f084f8
	cmp      r0, #0                   ; 0223C8CC 0028
	bne      .loc_0223C9A0            ; 0223C8CE 67d1
	adds     r0, r5, #0               ; 0223C8D0 281c
	adds     r0, #8                   ; 0223C8D2 0830
	bl       Strlen_0223DDB4          ; 0223C8D4 01f06efa
	adds     r2, r0, #0               ; 0223C8D8 021c
	adds     r0, r4, #0               ; 0223C8DA 201c
	adds     r5, #8                   ; 0223C8DC 0835
	adds     r0, #0x71                ; 0223C8DE 7130
	adds     r1, r5, #0               ; 0223C8E0 291c
	bl       Sub_0223DC80             ; 0223C8E2 01f0cdf9
.loc_0223C8E6:
	ldrh     r1, [r7]                 ; 0223C8E6 3988
	movs     r0, #4                   ; 0223C8E8 0420
	tst      r0, r1                   ; 0223C8EA 0842
	beq      .loc_0223C93E            ; 0223C8EC 27d0
	ldr      r1, [sp, #4]             ; 0223C8EE 0199
	ldr      r0, [sp, #4]             ; 0223C8F0 0198
	ldr      r1, [r1, #4]             ; 0223C8F2 4968
	adds     r0, #0x30                ; 0223C8F4 3030
	subs     r1, r1, #1               ; 0223C8F6 491e
	bl       Strlen_0223C9D4          ; 0223C8F8 00f06cf8
	cmp      r0, #0                   ; 0223C8FC 0028
	bne      .loc_0223C9A0            ; 0223C8FE 4fd1
	ldr      r2, [sp, #4]             ; 0223C900 019a
	ldr      r1, [sp, #4]             ; 0223C902 0199
	adds     r0, r4, #0               ; 0223C904 201c
	ldr      r2, [r2, #4]             ; 0223C906 5268
	adds     r0, #0x92                ; 0223C908 9230
	adds     r1, #0x30                ; 0223C90A 3031
	bl       Sub_0223DC80             ; 0223C90C 01f0b8f9
	ldr      r0, [sp, #4]             ; 0223C910 0198
	adds     r0, #8                   ; 0223C912 0830
	bl       Strlen_0223DDB4          ; 0223C914 01f04efa
	adds     r1, r0, #0               ; 0223C918 011c
	ldr      r0, [sp, #4]             ; 0223C91A 0198
	adds     r0, #8                   ; 0223C91C 0830
	bl       Strlen_0223C9D4          ; 0223C91E 00f059f8
	cmp      r0, #0                   ; 0223C922 0028
	bne      .loc_0223C9A0            ; 0223C924 3cd1
	ldr      r0, [sp, #4]             ; 0223C926 0198
	adds     r0, #8                   ; 0223C928 0830
	bl       Strlen_0223DDB4          ; 0223C92A 01f043fa
	ldr      r1, [sp, #4]             ; 0223C92E 0199
	adds     r2, r0, #0               ; 0223C930 021c
	adds     r0, r4, #0               ; 0223C932 201c
	adds     r1, #8                   ; 0223C934 0831
	adds     r0, #0xd2                ; 0223C936 d230
	str      r1, [sp, #4]             ; 0223C938 0191
	bl       Sub_0223DC80             ; 0223C93A 01f0a1f9
.loc_0223C93E:
	ldrh     r1, [r7]                 ; 0223C93E 3988
	movs     r0, #8                   ; 0223C940 0820
	tst      r0, r1                   ; 0223C942 0842
	beq      .loc_0223C996            ; 0223C944 27d0
	ldr      r1, [sp]                 ; 0223C946 0099
	ldr      r0, [sp]                 ; 0223C948 0098
	ldr      r1, [r1, #4]             ; 0223C94A 4968
	adds     r0, #0x30                ; 0223C94C 3030
	subs     r1, r1, #1               ; 0223C94E 491e
	bl       Strlen_0223C9D4          ; 0223C950 00f040f8
	cmp      r0, #0                   ; 0223C954 0028
	bne      .loc_0223C9A0            ; 0223C956 23d1
	ldr      r2, [sp]                 ; 0223C958 009a
	ldr      r1, [sp]                 ; 0223C95A 0099
	adds     r0, r4, #0               ; 0223C95C 201c
	ldr      r2, [r2, #4]             ; 0223C95E 5268
	adds     r0, #0xf3                ; 0223C960 f330
	adds     r1, #0x30                ; 0223C962 3031
	bl       Sub_0223DC80             ; 0223C964 01f08cf9
	ldr      r0, [sp]                 ; 0223C968 0098
	adds     r0, #8                   ; 0223C96A 0830
	bl       Strlen_0223DDB4          ; 0223C96C 01f022fa
	adds     r1, r0, #0               ; 0223C970 011c
	ldr      r0, [sp]                 ; 0223C972 0098
	adds     r0, #8                   ; 0223C974 0830
	bl       Strlen_0223C9D4          ; 0223C976 00f02df8
	cmp      r0, #0                   ; 0223C97A 0028
	bne      .loc_0223C9A0            ; 0223C97C 10d1
	ldr      r0, [sp]                 ; 0223C97E 0098
	adds     r0, #8                   ; 0223C980 0830
	bl       Strlen_0223DDB4          ; 0223C982 01f017fa
	adds     r2, r0, #0               ; 0223C986 021c
	ldr      r0, [pc, #0x40]          ; 0223C988 1048
	ldr      r1, [sp]                 ; 0223C98A 0099
	adds     r0, r4, r0               ; 0223C98C 2018
	adds     r1, #8                   ; 0223C98E 0831
	str      r1, [sp]                 ; 0223C990 0091
	bl       Sub_0223DC80             ; 0223C992 01f075f9
.loc_0223C996:
	ldr      r1, [pc, #0x38]          ; 0223C996 0e49
	movs     r0, #0                   ; 0223C998 0020
	add      sp, #8                   ; 0223C99A 02b0
	strb     r0, [r7, r1]             ; 0223C99C 7854
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C99E f8bd
.loc_0223C9A0:
	movs     r2, #0x55                ; 0223C9A0 5522
	adds     r0, r4, #0               ; 0223C9A2 201c
	movs     r1, #0                   ; 0223C9A4 0021
	lsls     r2, r2, #2               ; 0223C9A6 9200
	bl       Sub_0223DC90             ; 0223C9A8 01f072f9
	movs     r0, #0                   ; 0223C9AC 0020
	mvns     r0, r0                   ; 0223C9AE c043
	add      sp, #8                   ; 0223C9B0 02b0
	pop      {r3, r4, r5, r6, r7, pc} ; 0223C9B2 f8bd
	.word    0x02262368          ; 0223C9B4
	.word    0x00000117          ; 0223C9B8
	.word    0x022623D8          ; 0223C9BC
	.word    0x02262108          ; 0223C9C0
	.word    0x02262238          ; 0223C9C4
	.word    0x02261A40          ; 0223C9C8
	.word    0x00000133          ; 0223C9CC
	.word    0x00000116          ; 0223C9D0


Strlen_0223C9D4::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; thumb at 0x0223C9D4, 0x24 bytes, class: strlen
; called from 1 known site(s)
	.thumb
	movs     r3, #0                   ; 0223C9D4 0023
	cmp      r1, #0                   ; 0223C9D6 0029
	ble      .loc_0223C9F2            ; 0223C9D8 0bdd
.loc_0223C9DA:
	ldrb     r2, [r0]                 ; 0223C9DA 0278
	adds     r0, r0, #1               ; 0223C9DC 401c
	cmp      r2, #0x20                ; 0223C9DE 202a
	blo      .loc_0223C9E6            ; 0223C9E0 01d3
	cmp      r2, #0x7f                ; 0223C9E2 7f2a
	bls      .loc_0223C9EC            ; 0223C9E4 02d9
.loc_0223C9E6:
	movs     r0, #0                   ; 0223C9E6 0020
	mvns     r0, r0                   ; 0223C9E8 c043
	bx       lr                       ; 0223C9EA 7047
.loc_0223C9EC:
	adds     r3, r3, #1               ; 0223C9EC 5b1c
	cmp      r3, r1                   ; 0223C9EE 8b42
	blt      .loc_0223C9DA            ; 0223C9F0 f3db
.loc_0223C9F2:
	movs     r0, #0                   ; 0223C9F2 0020
	bx       lr                       ; 0223C9F4 7047
	.hword   0x0000              ; 0223C9F6


WifiAoss_0223C9F8::
; References strings: "ESSID-AOSS"
; Contains a loop
; thumb at 0x0223C9F8, 0x7C bytes
; calls: Strlen_0223DDB4, WifiSub_0223DC60
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223C9F8 f8b5
	sub      sp, #8                   ; 0223C9FA 82b0
	adds     r5, r0, #0               ; 0223C9FC 051c
	ldr      r0, [r5]                 ; 0223C9FE 2868
	movs     r4, #0                   ; 0223CA00 0024
	str      r4, [sp, #4]             ; 0223CA02 0194
	str      r0, [sp]                 ; 0223CA04 0090
	cmp      r0, #0                   ; 0223CA06 0028
	bne      .loc_0223CA10            ; 0223CA08 02d1
	add      sp, #8                   ; 0223CA0A 02b0
	movs     r0, #5                   ; 0223CA0C 0520
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CA0E f8bd
.loc_0223CA10:
	cmp      r0, #0x40                ; 0223CA10 4028
	bls      .loc_0223CA18            ; 0223CA12 01d9
	movs     r0, #0x40                ; 0223CA14 4020
	str      r0, [sp]                 ; 0223CA16 0090
.loc_0223CA18:
	ldr      r0, [sp]                 ; 0223CA18 0098
	movs     r7, #0                   ; 0223CA1A 0027
	cmp      r0, #0                   ; 0223CA1C 0028
	ble      .loc_0223CA5A            ; 0223CA1E 1cdd
	adds     r6, r5, #0               ; 0223CA20 2e1c
	adds     r6, #8                   ; 0223CA22 0836
.loc_0223CA24:
	ldr      r1, [r5, #0x54]          ; 0223CA24 696d
	movs     r0, #1                   ; 0223CA26 0120
	tst      r0, r1                   ; 0223CA28 0842
	beq      .loc_0223CA4E            ; 0223CA2A 10d0
	; string "ESSID-AOSS"
	ldr      r0, [pc, #0x40]          ; 0223CA2C 1048
	bl       Strlen_0223DDB4          ; 0223CA2E 01f0c1f9
	ldr      r1, [r5, #4]             ; 0223CA32 6968
	cmp      r1, r0                   ; 0223CA34 8142
	bne      .loc_0223CA4E            ; 0223CA36 0ad1
	; string "ESSID-AOSS"
	ldr      r0, [pc, #0x34]          ; 0223CA38 0d48
	bl       Strlen_0223DDB4          ; 0223CA3A 01f0bbf9
	adds     r2, r0, #0               ; 0223CA3E 021c
	; string "ESSID-AOSS"
	ldr      r1, [pc, #0x2c]          ; 0223CA40 0b49
	adds     r0, r6, #0               ; 0223CA42 301c
	bl       WifiSub_0223DC60         ; 0223CA44 01f00cf9
	cmp      r0, #0                   ; 0223CA48 0028
	bne      .loc_0223CA4E            ; 0223CA4A 00d1
	adds     r4, r4, #1               ; 0223CA4C 641c
.loc_0223CA4E:
	ldr      r0, [sp]                 ; 0223CA4E 0098
	adds     r7, r7, #1               ; 0223CA50 7f1c
	adds     r5, #0x54                ; 0223CA52 5435
	adds     r6, #0x54                ; 0223CA54 5436
	cmp      r7, r0                   ; 0223CA56 8742
	blt      .loc_0223CA24            ; 0223CA58 e4db
.loc_0223CA5A:
	cmp      r4, #1                   ; 0223CA5A 012c
	ble      .loc_0223CA62            ; 0223CA5C 01dd
	movs     r0, #4                   ; 0223CA5E 0420
	str      r0, [sp, #4]             ; 0223CA60 0190
.loc_0223CA62:
	cmp      r4, #0                   ; 0223CA62 002c
	bne      .loc_0223CA6A            ; 0223CA64 01d1
	movs     r0, #5                   ; 0223CA66 0520
	str      r0, [sp, #4]             ; 0223CA68 0190
.loc_0223CA6A:
	ldr      r0, [sp, #4]             ; 0223CA6A 0198
	add      sp, #8                   ; 0223CA6C 02b0
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CA6E f8bd
	; ptr to string "ESSID-AOSS"
	.word    0x02260524          ; 0223CA70


WifiAoss_0223CA74::
; References strings: "ESSID-AOSS" | "MELCO"
; thumb at 0x0223CA74, 0x44 bytes
; calls: Strlen_0223DDB4, Sub_0223DC80
; called from 1 known site(s)
	.thumb
	push     {r4, lr}                 ; 0223CA74 10b5
	adds     r4, r0, #0               ; 0223CA76 041c
	; string "ESSID-AOSS"
	ldr      r0, [pc, #0x34]          ; 0223CA78 0d48
	bl       Strlen_0223DDB4          ; 0223CA7A 01f09bf9
	str      r0, [r4]                 ; 0223CA7E 2060
	; string "ESSID-AOSS"
	ldr      r1, [pc, #0x2c]          ; 0223CA80 0b49
	ldr      r2, [r4]                 ; 0223CA82 2268
	adds     r0, r4, #4               ; 0223CA84 201d
	bl       Sub_0223DC80             ; 0223CA86 01f0fbf8
	movs     r0, #1                   ; 0223CA8A 0120
	str      r0, [r4, #0x24]          ; 0223CA8C 6062
	; string "MELCO"
	ldr      r0, [pc, #0x24]          ; 0223CA8E 0948
	bl       Strlen_0223DDB4          ; 0223CA90 01f090f9
	adds     r2, r0, #0               ; 0223CA94 021c
	str      r0, [r4, #0x28]          ; 0223CA96 a062
	cmp      r2, #0xd                 ; 0223CA98 0d2a
	bls      .loc_0223CAA2            ; 0223CA9A 02d9
	movs     r0, #0                   ; 0223CA9C 0020
	mvns     r0, r0                   ; 0223CA9E c043
	pop      {r4, pc}                 ; 0223CAA0 10bd
.loc_0223CAA2:
	adds     r4, #0x2c                ; 0223CAA2 2c34
	; string "MELCO"
	ldr      r1, [pc, #0xc]           ; 0223CAA4 0349
	adds     r0, r4, #0               ; 0223CAA6 201c
	bl       Sub_0223DC80             ; 0223CAA8 01f0eaf8
	movs     r0, #0                   ; 0223CAAC 0020
	pop      {r4, pc}                 ; 0223CAAE 10bd
	; ptr to string "ESSID-AOSS"
	.word    0x02260524          ; 0223CAB0
	; ptr to string "MELCO"
	.word    0x02260530          ; 0223CAB4


Sub_0223CAB8::
; Contains a loop
; thumb at 0x0223CAB8, 0x30 bytes
; calls: Sub_0223DC80, Sub_0223DDC8, Sub_0223DD5C
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223CAB8 f8b5
	adds     r6, r0, #0               ; 0223CABA 061c
	adds     r5, r1, #0               ; 0223CABC 0d1c
	adds     r7, r2, #0               ; 0223CABE 171c
	movs     r4, #0                   ; 0223CAC0 0024
	cmp      r6, #0                   ; 0223CAC2 002e
	ble      .loc_0223CAE6            ; 0223CAC4 0fdd
.loc_0223CAC6:
	adds     r0, r5, #0               ; 0223CAC6 281c
	adds     r1, r7, #0               ; 0223CAC8 391c
	movs     r2, #6                   ; 0223CACA 0622
	bl       Sub_0223DC80             ; 0223CACC 01f0d8f8
	bl       Sub_0223DDC8             ; 0223CAD0 01f07af9
	strh     r0, [r5, #6]             ; 0223CAD4 e880
	ldrh     r0, [r5, #6]             ; 0223CAD6 e888
	bl       Sub_0223DD5C             ; 0223CAD8 01f040f9
	strh     r0, [r5, #6]             ; 0223CADC e880
	adds     r4, r4, #1               ; 0223CADE 641c
	adds     r5, #8                   ; 0223CAE0 0835
	cmp      r4, r6                   ; 0223CAE2 b442
	blt      .loc_0223CAC6            ; 0223CAE4 efdb
.loc_0223CAE6:
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CAE6 f8bd


Sub_0223CAE8::
; General logic (not yet identified)
; thumb at 0x0223CAE8, 0x2C bytes
; calls: Sub_0223E418
; called from 3 known site(s)
	.thumb
	push     {r3, lr}                 ; 0223CAE8 08b5
	movs     r1, #0                   ; 0223CAEA 0021
	mvns     r1, r1                   ; 0223CAEC c943
	cmp      r0, r1                   ; 0223CAEE 8842
	bne      .loc_0223CAFA            ; 0223CAF0 03d1
	; ptr 0x022604C4
	ldr      r1, [pc, #0x1c]          ; 0223CAF2 0749
	str      r0, [r1, #4]             ; 0223CAF4 4860
	movs     r0, #0                   ; 0223CAF6 0020
	pop      {r3, pc}                 ; 0223CAF8 08bd
.loc_0223CAFA:
	; ptr 0x022604C4
	ldr      r1, [pc, #0x14]          ; 0223CAFA 0549
	ldr      r2, [r1, #4]             ; 0223CAFC 4a68
	cmp      r2, r0                   ; 0223CAFE 8242
	beq      .loc_0223CB0A            ; 0223CB00 03d0
	str      r0, [r1, #4]             ; 0223CB02 4860
	bl       Sub_0223E418             ; 0223CB04 01f088fc
	pop      {r3, pc}                 ; 0223CB08 08bd
.loc_0223CB0A:
	movs     r0, #0                   ; 0223CB0A 0020
	pop      {r3, pc}                 ; 0223CB0C 08bd
	.hword   0x46C0              ; 0223CB0E
	.word    0x022604C4          ; 0223CB10


Sub_0223CB14::
; General logic (not yet identified)
; thumb at 0x0223CB14, 0xA0 bytes
; calls: Bswap16, WifiAoss_0223CE0C, Sub_0223CBB4, Sub_0223CC90, Sub_0223CD68
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223CB14 f8b5
	adds     r6, r1, #0               ; 0223CB16 0e1c
	adds     r5, r0, #0               ; 0223CB18 051c
	ldrh     r0, [r6, #0xc]           ; 0223CB1A b089
	adds     r7, r6, #0               ; 0223CB1C 371c
	adds     r4, r2, #0               ; 0223CB1E 141c
	str      r3, [sp]                 ; 0223CB20 0093
	adds     r7, #0xc                 ; 0223CB22 0c37
	bl       Bswap16                  ; 0223CB24 01f03af9
	cmp      r0, #1                   ; 0223CB28 0128
	bhs      .loc_0223CB36            ; 0223CB2A 04d2
	ldr      r0, [r4]                 ; 0223CB2C 2068
	adds     r0, r0, #1               ; 0223CB2E 401c
	str      r0, [r4]                 ; 0223CB30 2060
	adds     r0, r5, #0               ; 0223CB32 281c
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CB34 f8bd
.loc_0223CB36:
	ldrb     r0, [r7, #0xf]           ; 0223CB36 f87b
	cmp      r0, #0x11                ; 0223CB38 1128
	beq      .loc_0223CB46            ; 0223CB3A 04d0
	ldr      r0, [r4]                 ; 0223CB3C 2068
	adds     r0, r0, #1               ; 0223CB3E 401c
	str      r0, [r4]                 ; 0223CB40 2060
	adds     r0, r5, #0               ; 0223CB42 281c
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CB44 f8bd
.loc_0223CB46:
	adds     r0, r6, #0               ; 0223CB46 301c
	adds     r0, #0xc                 ; 0223CB48 0c30
	bl       WifiAoss_0223CE0C        ; 0223CB4A 00f05ff9
	cmp      r0, #0                   ; 0223CB4E 0028
	ble      .loc_0223CB5C            ; 0223CB50 04dd
	ldr      r0, [r4]                 ; 0223CB52 2068
	adds     r0, r0, #1               ; 0223CB54 401c
	str      r0, [r4]                 ; 0223CB56 2060
	adds     r0, r5, #0               ; 0223CB58 281c
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CB5A f8bd
.loc_0223CB5C:
	ldrh     r0, [r7, #6]             ; 0223CB5C f888
	bl       Bswap16                  ; 0223CB5E 01f01df9
	ldr      r1, [pc, #0x44]          ; 0223CB62 1149
	cmp      r0, r1                   ; 0223CB64 8842
	beq      .loc_0223CB76            ; 0223CB66 06d0
	ldr      r1, [pc, #0x40]          ; 0223CB68 1049
	cmp      r0, r1                   ; 0223CB6A 8842
	beq      .loc_0223CB86            ; 0223CB6C 0bd0
	ldr      r1, [pc, #0x40]          ; 0223CB6E 1049
	cmp      r0, r1                   ; 0223CB70 8842
	beq      .loc_0223CB96            ; 0223CB72 10d0
	b        .loc_0223CBA4            ; 0223CB74 16e0
.loc_0223CB76:
	ldr      r3, [sp]                 ; 0223CB76 009b
	adds     r0, r5, #0               ; 0223CB78 281c
	adds     r1, r6, #0               ; 0223CB7A 311c
	adds     r2, r4, #0               ; 0223CB7C 221c
	bl       Sub_0223CBB4             ; 0223CB7E 00f019f8
	adds     r5, r0, #0               ; 0223CB82 051c
	b        .loc_0223CBA4            ; 0223CB84 0ee0
.loc_0223CB86:
	ldr      r3, [sp]                 ; 0223CB86 009b
	adds     r0, r5, #0               ; 0223CB88 281c
	adds     r1, r6, #0               ; 0223CB8A 311c
	adds     r2, r4, #0               ; 0223CB8C 221c
	bl       Sub_0223CC90             ; 0223CB8E 00f07ff8
	adds     r5, r0, #0               ; 0223CB92 051c
	b        .loc_0223CBA4            ; 0223CB94 06e0
.loc_0223CB96:
	ldr      r3, [sp]                 ; 0223CB96 009b
	adds     r0, r5, #0               ; 0223CB98 281c
	adds     r1, r6, #0               ; 0223CB9A 311c
	adds     r2, r4, #0               ; 0223CB9C 221c
	bl       Sub_0223CD68             ; 0223CB9E 00f0e3f8
	adds     r5, r0, #0               ; 0223CBA2 051c
.loc_0223CBA4:
	adds     r0, r5, #0               ; 0223CBA4 281c
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CBA6 f8bd
	.word    0x00001010          ; 0223CBA8
	.word    0x00002010          ; 0223CBAC
	.word    0x00003010          ; 0223CBB0


Sub_0223CBB4::
; General logic (not yet identified)
; thumb at 0x0223CBB4, 0xDC bytes
; calls: WifiAoss_0223CF44, Bswap16, Sub_0223DD74, Thunk_0223C7C4, Sub_0223CF90, Sub_0223D3BC
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223CBB4 f8b5
	adds     r6, r0, #0               ; 0223CBB6 061c
	adds     r5, r2, #0               ; 0223CBB8 151c
	cmp      r6, #0                   ; 0223CBBA 002e
	beq      .loc_0223CBC6            ; 0223CBBC 03d0
	ldr      r1, [r5]                 ; 0223CBBE 2968
	adds     r1, r1, #1               ; 0223CBC0 491c
	str      r1, [r5]                 ; 0223CBC2 2960
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CBC4 f8bd
.loc_0223CBC6:
	adds     r7, r1, #0               ; 0223CBC6 0f1c
	adds     r7, #0xc                 ; 0223CBC8 0c37
	adds     r4, r1, #0               ; 0223CBCA 0c1c
	adds     r1, r7, #0               ; 0223CBCC 391c
	adds     r0, r3, #0               ; 0223CBCE 181c
	adds     r1, #0x10                ; 0223CBD0 1031
	adds     r4, #0x24                ; 0223CBD2 2434
	bl       WifiAoss_0223CF44        ; 0223CBD4 00f0b6f9
	cmp      r0, #0                   ; 0223CBD8 0028
	bge      .loc_0223CBE6            ; 0223CBDA 04da
	ldr      r0, [r5]                 ; 0223CBDC 2868
	adds     r0, r0, #1               ; 0223CBDE 401c
	str      r0, [r5]                 ; 0223CBE0 2860
	adds     r0, r6, #0               ; 0223CBE2 301c
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CBE4 f8bd
.loc_0223CBE6:
	ldrh     r0, [r4, #2]             ; 0223CBE6 6088
	bl       Bswap16                  ; 0223CBE8 01f0d8f8
	cmp      r0, #0                   ; 0223CBEC 0028
	bne      .loc_0223CBFA            ; 0223CBEE 04d1
	ldr      r0, [r5]                 ; 0223CBF0 2868
	adds     r0, r0, #1               ; 0223CBF2 401c
	str      r0, [r5]                 ; 0223CBF4 2860
	adds     r0, r6, #0               ; 0223CBF6 301c
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CBF8 f8bd
.loc_0223CBFA:
	ldrb     r0, [r4]                 ; 0223CBFA 2078
	cmp      r0, #7                   ; 0223CBFC 0728
	bne      .loc_0223CC38            ; 0223CBFE 1bd1
	ldr      r0, [r4, #4]             ; 0223CC00 6068
	bl       Sub_0223DD74             ; 0223CC02 01f0b7f8
	movs     r1, #1                   ; 0223CC06 0121
	mvns     r1, r1                   ; 0223CC08 c943
	cmp      r0, r1                   ; 0223CC0A 8842
	bne      .loc_0223CC16            ; 0223CC0C 03d1
	movs     r0, #0x14                ; 0223CC0E 1420
	bl       Thunk_0223C7C4           ; 0223CC10 fff7d8fd
	b        .loc_0223CC32            ; 0223CC14 0de0
.loc_0223CC16:
	ldr      r0, [r4, #4]             ; 0223CC16 6068
	bl       Sub_0223DD74             ; 0223CC18 01f0acf8
	movs     r1, #2                   ; 0223CC1C 0221
	mvns     r1, r1                   ; 0223CC1E c943
	cmp      r0, r1                   ; 0223CC20 8842
	bne      .loc_0223CC2C            ; 0223CC22 03d1
	movs     r0, #0x15                ; 0223CC24 1520
	bl       Thunk_0223C7C4           ; 0223CC26 fff7cdfd
	b        .loc_0223CC32            ; 0223CC2A 02e0
.loc_0223CC2C:
	movs     r0, #0x18                ; 0223CC2C 1820
	bl       Thunk_0223C7C4           ; 0223CC2E fff7c9fd
.loc_0223CC32:
	movs     r0, #0                   ; 0223CC32 0020
	mvns     r0, r0                   ; 0223CC34 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CC36 f8bd
.loc_0223CC38:
	cmp      r0, #1                   ; 0223CC38 0128
	beq      .loc_0223CC46            ; 0223CC3A 04d0
	ldr      r0, [r5]                 ; 0223CC3C 2868
	adds     r0, r0, #1               ; 0223CC3E 401c
	str      r0, [r5]                 ; 0223CC40 2860
	adds     r0, r6, #0               ; 0223CC42 301c
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CC44 f8bd
.loc_0223CC46:
	ldr      r1, [pc, #0x40]          ; 0223CC46 1049
	adds     r0, r4, #4               ; 0223CC48 201d
	bl       Sub_0223CF90             ; 0223CC4A 00f0a1f9
	cmp      r0, #0                   ; 0223CC4E 0028
	bge      .loc_0223CC70            ; 0223CC50 0eda
	movs     r1, #1                   ; 0223CC52 0121
	mvns     r1, r1                   ; 0223CC54 c943
	cmp      r0, r1                   ; 0223CC56 8842
	bne      .loc_0223CC66            ; 0223CC58 05d1
	movs     r0, #0x16                ; 0223CC5A 1620
	bl       Thunk_0223C7C4           ; 0223CC5C fff7b2fd
	movs     r0, #0                   ; 0223CC60 0020
	mvns     r0, r0                   ; 0223CC62 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CC64 f8bd
.loc_0223CC66:
	ldr      r0, [r5]                 ; 0223CC66 2868
	adds     r0, r0, #1               ; 0223CC68 401c
	str      r0, [r5]                 ; 0223CC6A 2860
	adds     r0, r6, #0               ; 0223CC6C 301c
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CC6E f8bd
.loc_0223CC70:
	ldrh     r0, [r7, #0xc]           ; 0223CC70 b889
	bl       Bswap16                  ; 0223CC72 01f093f8
	bl       Sub_0223D3BC             ; 0223CC76 00f0a1fb
	ldr      r1, [pc, #0x10]          ; 0223CC7A 0449
	str      r0, [r1]                 ; 0223CC7C 0860
	movs     r0, #0                   ; 0223CC7E 0020
	str      r0, [r5]                 ; 0223CC80 2860
	movs     r0, #1                   ; 0223CC82 0120
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CC84 f8bd
	.hword   0x46C0              ; 0223CC86
	.word    0x02261A80          ; 0223CC88
	.word    0x02261A40          ; 0223CC8C


Sub_0223CC90::
; General logic (not yet identified)
; thumb at 0x0223CC90, 0xD8 bytes
; calls: WifiAoss_0223CF44, Bswap16, Sub_0223DD74, Thunk_0223C7C4, Sub_0223DC90, Sub_0223D2AC
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223CC90 f8b5
	adds     r6, r0, #0               ; 0223CC92 061c
	adds     r5, r2, #0               ; 0223CC94 151c
	cmp      r6, #1                   ; 0223CC96 012e
	beq      .loc_0223CCA2            ; 0223CC98 03d0
	ldr      r1, [r5]                 ; 0223CC9A 2968
	adds     r1, r1, #1               ; 0223CC9C 491c
	str      r1, [r5]                 ; 0223CC9E 2960
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CCA0 f8bd
.loc_0223CCA2:
	adds     r7, r1, #0               ; 0223CCA2 0f1c
	adds     r7, #0xc                 ; 0223CCA4 0c37
	adds     r4, r1, #0               ; 0223CCA6 0c1c
	adds     r3, #8                   ; 0223CCA8 0833
	adds     r1, r7, #0               ; 0223CCAA 391c
	adds     r0, r3, #0               ; 0223CCAC 181c
	adds     r1, #0x10                ; 0223CCAE 1031
	adds     r4, #0x24                ; 0223CCB0 2434
	bl       WifiAoss_0223CF44        ; 0223CCB2 00f047f9
	cmp      r0, #0                   ; 0223CCB6 0028
	bge      .loc_0223CCC4            ; 0223CCB8 04da
	ldr      r0, [r5]                 ; 0223CCBA 2868
	adds     r0, r0, #1               ; 0223CCBC 401c
	str      r0, [r5]                 ; 0223CCBE 2860
	adds     r0, r6, #0               ; 0223CCC0 301c
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CCC2 f8bd
.loc_0223CCC4:
	ldrh     r0, [r4, #2]             ; 0223CCC4 6088
	bl       Bswap16                  ; 0223CCC6 01f069f8
	cmp      r0, #0                   ; 0223CCCA 0028
	bne      .loc_0223CCD8            ; 0223CCCC 04d1
	ldr      r0, [r5]                 ; 0223CCCE 2868
	adds     r0, r0, #1               ; 0223CCD0 401c
	str      r0, [r5]                 ; 0223CCD2 2860
	adds     r0, r6, #0               ; 0223CCD4 301c
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CCD6 f8bd
.loc_0223CCD8:
	ldrb     r0, [r4]                 ; 0223CCD8 2078
	cmp      r0, #7                   ; 0223CCDA 0728
	bne      .loc_0223CD16            ; 0223CCDC 1bd1
	ldr      r0, [r4, #4]             ; 0223CCDE 6068
	bl       Sub_0223DD74             ; 0223CCE0 01f048f8
	movs     r1, #1                   ; 0223CCE4 0121
	mvns     r1, r1                   ; 0223CCE6 c943
	cmp      r0, r1                   ; 0223CCE8 8842
	bne      .loc_0223CCF4            ; 0223CCEA 03d1
	movs     r0, #0x14                ; 0223CCEC 1420
	bl       Thunk_0223C7C4           ; 0223CCEE fff769fd
	b        .loc_0223CD10            ; 0223CCF2 0de0
.loc_0223CCF4:
	ldr      r0, [r4, #4]             ; 0223CCF4 6068
	bl       Sub_0223DD74             ; 0223CCF6 01f03df8
	movs     r1, #2                   ; 0223CCFA 0221
	mvns     r1, r1                   ; 0223CCFC c943
	cmp      r0, r1                   ; 0223CCFE 8842
	bne      .loc_0223CD0A            ; 0223CD00 03d1
	movs     r0, #0x15                ; 0223CD02 1520
	bl       Thunk_0223C7C4           ; 0223CD04 fff75efd
	b        .loc_0223CD10            ; 0223CD08 02e0
.loc_0223CD0A:
	movs     r0, #0x18                ; 0223CD0A 1820
	bl       Thunk_0223C7C4           ; 0223CD0C fff75afd
.loc_0223CD10:
	movs     r0, #0                   ; 0223CD10 0020
	mvns     r0, r0                   ; 0223CD12 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CD14 f8bd
.loc_0223CD16:
	movs     r2, #0x6a                ; 0223CD16 6a22
	ldr      r0, [pc, #0x40]          ; 0223CD18 1048
	movs     r1, #0                   ; 0223CD1A 0021
	lsls     r2, r2, #4               ; 0223CD1C 1201
	bl       Sub_0223DC90             ; 0223CD1E 00f0b7ff
	ldrh     r0, [r7, #0xa]           ; 0223CD22 7889
	bl       Bswap16                  ; 0223CD24 01f03af8
	adds     r2, r0, #0               ; 0223CD28 021c
	ldr      r0, [pc, #0x34]          ; 0223CD2A 0d48
	ldr      r3, [pc, #0x2c]          ; 0223CD2C 0b4b
	str      r0, [sp]                 ; 0223CD2E 0090
	movs     r0, #0                   ; 0223CD30 0020
	adds     r1, r4, #0               ; 0223CD32 211c
	bl       Sub_0223D2AC             ; 0223CD34 00f0bafa
	cmp      r0, #0                   ; 0223CD38 0028
	bge      .loc_0223CD46            ; 0223CD3A 04da
	ldr      r0, [r5]                 ; 0223CD3C 2868
	adds     r0, r0, #1               ; 0223CD3E 401c
	str      r0, [r5]                 ; 0223CD40 2860
	adds     r0, r6, #0               ; 0223CD42 301c
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CD44 f8bd
.loc_0223CD46:
	ldr      r0, [pc, #0x1c]          ; 0223CD46 0748
	ldr      r1, [r0, #0x30]          ; 0223CD48 016b
	ldr      r0, [r0, #0x2c]          ; 0223CD4A c06a
	tst      r0, r1                   ; 0223CD4C 0842
	bne      .loc_0223CD54            ; 0223CD4E 01d1
	adds     r0, r6, #0               ; 0223CD50 301c
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CD52 f8bd
.loc_0223CD54:
	movs     r0, #0                   ; 0223CD54 0020
	str      r0, [r5]                 ; 0223CD56 2860
	movs     r0, #2                   ; 0223CD58 0220
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CD5A f8bd
	.word    0x02262100          ; 0223CD5C
	.word    0x02261A80          ; 0223CD60
	.word    0x02261A40          ; 0223CD64


Sub_0223CD68::
; General logic (not yet identified)
; thumb at 0x0223CD68, 0xA4 bytes
; calls: WifiAoss_0223CF44, Bswap16, Sub_0223DD74, Thunk_0223C7C4
; called from 1 known site(s)
	.thumb
	push     {r4, r5, r6, lr}         ; 0223CD68 70b5
	adds     r6, r0, #0               ; 0223CD6A 061c
	adds     r5, r2, #0               ; 0223CD6C 151c
	cmp      r6, #2                   ; 0223CD6E 022e
	beq      .loc_0223CD7A            ; 0223CD70 03d0
	ldr      r1, [r5]                 ; 0223CD72 2968
	adds     r1, r1, #1               ; 0223CD74 491c
	str      r1, [r5]                 ; 0223CD76 2960
	pop      {r4, r5, r6, pc}         ; 0223CD78 70bd
.loc_0223CD7A:
	adds     r4, r1, #0               ; 0223CD7A 0c1c
	adds     r3, #0x10                ; 0223CD7C 1033
	adds     r1, #0xc                 ; 0223CD7E 0c31
	adds     r0, r3, #0               ; 0223CD80 181c
	adds     r1, #0x10                ; 0223CD82 1031
	adds     r4, #0x24                ; 0223CD84 2434
	bl       WifiAoss_0223CF44        ; 0223CD86 00f0ddf8
	cmp      r0, #0                   ; 0223CD8A 0028
	bge      .loc_0223CD98            ; 0223CD8C 04da
	ldr      r0, [r5]                 ; 0223CD8E 2868
	adds     r0, r0, #1               ; 0223CD90 401c
	str      r0, [r5]                 ; 0223CD92 2860
	adds     r0, r6, #0               ; 0223CD94 301c
	pop      {r4, r5, r6, pc}         ; 0223CD96 70bd
.loc_0223CD98:
	ldrb     r0, [r4]                 ; 0223CD98 2078
	cmp      r0, #7                   ; 0223CD9A 0728
	beq      .loc_0223CDA8            ; 0223CD9C 04d0
	ldr      r0, [r5]                 ; 0223CD9E 2868
	adds     r0, r0, #1               ; 0223CDA0 401c
	str      r0, [r5]                 ; 0223CDA2 2860
	adds     r0, r6, #0               ; 0223CDA4 301c
	pop      {r4, r5, r6, pc}         ; 0223CDA6 70bd
.loc_0223CDA8:
	ldrh     r0, [r4, #2]             ; 0223CDA8 6088
	bl       Bswap16                  ; 0223CDAA 00f0f7ff
	cmp      r0, #0                   ; 0223CDAE 0028
	bne      .loc_0223CDBC            ; 0223CDB0 04d1
	ldr      r0, [r5]                 ; 0223CDB2 2868
	adds     r0, r0, #1               ; 0223CDB4 401c
	str      r0, [r5]                 ; 0223CDB6 2860
	adds     r0, r6, #0               ; 0223CDB8 301c
	pop      {r4, r5, r6, pc}         ; 0223CDBA 70bd
.loc_0223CDBC:
	ldr      r0, [r4, #4]             ; 0223CDBC 6068
	bl       Sub_0223DD74             ; 0223CDBE 00f0d9ff
	cmp      r0, #0                   ; 0223CDC2 0028
	bne      .loc_0223CDCA            ; 0223CDC4 01d1
	movs     r0, #0x64                ; 0223CDC6 6420
	pop      {r4, r5, r6, pc}         ; 0223CDC8 70bd
.loc_0223CDCA:
	ldr      r0, [r4, #4]             ; 0223CDCA 6068
	bl       Sub_0223DD74             ; 0223CDCC 00f0d2ff
	movs     r1, #1                   ; 0223CDD0 0121
	mvns     r1, r1                   ; 0223CDD2 c943
	cmp      r0, r1                   ; 0223CDD4 8842
	bne      .loc_0223CDE4            ; 0223CDD6 05d1
	movs     r0, #0x14                ; 0223CDD8 1420
	bl       Thunk_0223C7C4           ; 0223CDDA fff7f3fc
	movs     r0, #0                   ; 0223CDDE 0020
	mvns     r0, r0                   ; 0223CDE0 c043
	pop      {r4, r5, r6, pc}         ; 0223CDE2 70bd
.loc_0223CDE4:
	ldr      r0, [r4, #4]             ; 0223CDE4 6068
	bl       Sub_0223DD74             ; 0223CDE6 00f0c5ff
	movs     r1, #2                   ; 0223CDEA 0221
	mvns     r1, r1                   ; 0223CDEC c943
	cmp      r0, r1                   ; 0223CDEE 8842
	bne      .loc_0223CDFE            ; 0223CDF0 05d1
	movs     r0, #0x15                ; 0223CDF2 1520
	bl       Thunk_0223C7C4           ; 0223CDF4 fff7e6fc
	movs     r0, #0                   ; 0223CDF8 0020
	mvns     r0, r0                   ; 0223CDFA c043
	pop      {r4, r5, r6, pc}         ; 0223CDFC 70bd
.loc_0223CDFE:
	movs     r0, #0x18                ; 0223CDFE 1820
	bl       Thunk_0223C7C4           ; 0223CE00 fff7e0fc
	movs     r0, #0                   ; 0223CE04 0020
	mvns     r0, r0                   ; 0223CE06 c043
	pop      {r4, r5, r6, pc}         ; 0223CE08 70bd
	.hword   0x0000              ; 0223CE0A


WifiAoss_0223CE0C::
; References strings: "MELCO"
; thumb at 0x0223CE0C, 0xF4 bytes
; calls: Sub_0223DC80, Strlen_0223DDB4, WifiSub_0223DAB8, Thunk_0223C7C4, Bswap16, WifiSub_0223CF00, Sub_0223BC00, WifiSub_0223D8C8 ...
; called from 1 known site(s)
	.thumb
	push     {r4, r5, r6, r7, lr}     ; 0223CE0C f0b5
	sub      sp, #0x14                ; 0223CE0E 85b0
	adds     r5, r0, #0               ; 0223CE10 051c
	adds     r1, r5, #0               ; 0223CE12 291c
	adds     r4, r5, #0               ; 0223CE14 2c1c
	add      r0, sp, #0xc             ; 0223CE16 03a8
	adds     r1, #0x10                ; 0223CE18 1031
	movs     r2, #8                   ; 0223CE1A 0822
	adds     r4, #0x18                ; 0223CE1C 1834
	bl       Sub_0223DC80             ; 0223CE1E 00f02fff
	; string "MELCO"
	ldr      r0, [pc, #0xd4]          ; 0223CE22 3548
	bl       Strlen_0223DDB4          ; 0223CE24 00f0c6ff
	adds     r3, r0, #0               ; 0223CE28 031c
	; string "MELCO"
	ldr      r2, [pc, #0xcc]          ; 0223CE2A 334a
	add      r0, sp, #0xc             ; 0223CE2C 03a8
	movs     r1, #8                   ; 0223CE2E 0821
	bl       WifiSub_0223DAB8         ; 0223CE30 00f042fe
	movs     r1, #0                   ; 0223CE34 0021
	mvns     r1, r1                   ; 0223CE36 c943
	cmp      r0, r1                   ; 0223CE38 8842
	bne      .loc_0223CE4A            ; 0223CE3A 06d1
	movs     r0, #2                   ; 0223CE3C 0220
	bl       Thunk_0223C7C4           ; 0223CE3E fff7c1fc
	movs     r0, #0x63                ; 0223CE42 6320
	add      sp, #0x14                ; 0223CE44 05b0
	mvns     r0, r0                   ; 0223CE46 c043
	pop      {r4, r5, r6, r7, pc}     ; 0223CE48 f0bd
.loc_0223CE4A:
	ldrh     r0, [r5, #6]             ; 0223CE4A e888
	bl       Bswap16                  ; 0223CE4C 00f0a6ff
	add      r1, sp, #0xc             ; 0223CE50 03a9
	bl       WifiSub_0223CF00         ; 0223CE52 00f055f8
	cmp      r0, #0                   ; 0223CE56 0028
	bne      .loc_0223CEF2            ; 0223CE58 4bd1
	ldrh     r0, [r5, #6]             ; 0223CE5A e888
	bl       Bswap16                  ; 0223CE5C 00f09eff
	movs     r1, #1                   ; 0223CE60 0121
	lsls     r1, r1, #0xc             ; 0223CE62 0903
	cmp      r0, r1                   ; 0223CE64 8842
	bne      .loc_0223CE72            ; 0223CE66 04d1
	ldr      r0, [pc, #0x90]          ; 0223CE68 2448
	add      r1, sp, #0xc             ; 0223CE6A 03a9
	movs     r2, #8                   ; 0223CE6C 0822
	bl       Sub_0223DC80             ; 0223CE6E 00f007ff
.loc_0223CE72:
	ldrh     r0, [r5, #0xc]           ; 0223CE72 a889
	bl       Bswap16                  ; 0223CE74 00f092ff
	movs     r1, #0xf                 ; 0223CE78 0f21
	tst      r0, r1                   ; 0223CE7A 0842
	bne      .loc_0223CE84            ; 0223CE7C 02d1
	add      sp, #0x14                ; 0223CE7E 05b0
	movs     r0, #0                   ; 0223CE80 0020
	pop      {r4, r5, r6, r7, pc}     ; 0223CE82 f0bd
.loc_0223CE84:
	ldrh     r0, [r4]                 ; 0223CE84 2088
	bl       Bswap16                  ; 0223CE86 00f089ff
	adds     r6, r0, #0               ; 0223CE8A 061c
	bl       Sub_0223BC00             ; 0223CE8C fef7b8fe
	adds     r7, r0, #0               ; 0223CE90 071c
	bne      .loc_0223CEA0            ; 0223CE92 05d1
	movs     r0, #2                   ; 0223CE94 0220
	bl       Thunk_0223C7C4           ; 0223CE96 fff795fc
	add      sp, #0x14                ; 0223CE9A 05b0
	movs     r0, #0x64                ; 0223CE9C 6420
	pop      {r4, r5, r6, r7, pc}     ; 0223CE9E f0bd
.loc_0223CEA0:
	adds     r0, r4, #2               ; 0223CEA0 a01c
	str      r0, [sp]                 ; 0223CEA2 0090
	ldr      r0, [pc, #0x54]          ; 0223CEA4 1548
	adds     r1, r7, #0               ; 0223CEA6 391c
	str      r0, [sp, #4]             ; 0223CEA8 0190
	movs     r0, #8                   ; 0223CEAA 0820
	str      r0, [sp, #8]             ; 0223CEAC 0290
	ldrb     r3, [r5, #0xe]           ; 0223CEAE ab7b
	adds     r0, r4, #4               ; 0223CEB0 201d
	adds     r2, r6, #0               ; 0223CEB2 321c
	bl       WifiSub_0223D8C8         ; 0223CEB4 00f008fd
	cmp      r0, #0                   ; 0223CEB8 0028
	bge      .loc_0223CED6            ; 0223CEBA 0cda
	adds     r0, r7, #0               ; 0223CEBC 381c
	bl       Sub_0223BC10             ; 0223CEBE fef7a7fe
	bl       Thunk_0223C7D0           ; 0223CEC2 fff785fc
	cmp      r0, #2                   ; 0223CEC6 0228
	bne      .loc_0223CED0            ; 0223CEC8 02d1
	add      sp, #0x14                ; 0223CECA 05b0
	movs     r0, #0x64                ; 0223CECC 6420
	pop      {r4, r5, r6, r7, pc}     ; 0223CECE f0bd
.loc_0223CED0:
	add      sp, #0x14                ; 0223CED0 05b0
	movs     r0, #0xc8                ; 0223CED2 c820
	pop      {r4, r5, r6, r7, pc}     ; 0223CED4 f0bd
.loc_0223CED6:
	adds     r0, r4, #0               ; 0223CED6 201c
	adds     r1, r7, #0               ; 0223CED8 391c
	adds     r2, r6, #0               ; 0223CEDA 321c
	bl       Sub_0223DC80             ; 0223CEDC 00f0d0fe
	lsls     r0, r6, #0x10            ; 0223CEE0 3004
	lsrs     r0, r0, #0x10            ; 0223CEE2 000c
	bl       Sub_0223DD5C             ; 0223CEE4 00f03aff
	strh     r0, [r5, #0xa]           ; 0223CEE8 6881
	adds     r0, r7, #0               ; 0223CEEA 381c
	bl       Sub_0223BC10             ; 0223CEEC fef790fe
	movs     r0, #0                   ; 0223CEF0 0020
.loc_0223CEF2:
	add      sp, #0x14                ; 0223CEF2 05b0
	pop      {r4, r5, r6, r7, pc}     ; 0223CEF4 f0bd
	.hword   0x46C0              ; 0223CEF6
	; ptr to string "MELCO"
	.word    0x02260530          ; 0223CEF8
	.word    0x022627A0          ; 0223CEFC


WifiSub_0223CF00::
; Contains a loop
; thumb at 0x0223CF00, 0x44 bytes
; calls: WifiSub_0223DC60
; called from 1 known site(s)
	.thumb
	push     {r4, r5, r6, lr}         ; 0223CF00 70b5
	movs     r4, #0                   ; 0223CF02 0024
	ldr      r6, [pc, #0x38]          ; 0223CF04 0e4e
	adds     r5, r4, #0               ; 0223CF06 251c
	adds     r3, r4, #0               ; 0223CF08 231c
.loc_0223CF0A:
	ldrb     r2, [r6]                 ; 0223CF0A 3278
	cmp      r2, #0                   ; 0223CF0C 002a
	beq      .loc_0223CF14            ; 0223CF0E 01d0
	movs     r5, #1                   ; 0223CF10 0125
	b        .loc_0223CF1C            ; 0223CF12 03e0
.loc_0223CF14:
	adds     r3, r3, #1               ; 0223CF14 5b1c
	adds     r6, r6, #1               ; 0223CF16 761c
	cmp      r3, #6                   ; 0223CF18 062b
	blt      .loc_0223CF0A            ; 0223CF1A f6db
.loc_0223CF1C:
	cmp      r5, #0                   ; 0223CF1C 002d
	beq      .loc_0223CF30            ; 0223CF1E 07d0
	ldr      r0, [pc, #0x1c]          ; 0223CF20 0748
	movs     r2, #6                   ; 0223CF22 0622
	bl       WifiSub_0223DC60         ; 0223CF24 00f09cfe
	cmp      r0, #0                   ; 0223CF28 0028
	beq      .loc_0223CF3A            ; 0223CF2A 06d0
	movs     r4, #1                   ; 0223CF2C 0124
	b        .loc_0223CF3A            ; 0223CF2E 04e0
.loc_0223CF30:
	movs     r1, #1                   ; 0223CF30 0121
	lsls     r1, r1, #0xc             ; 0223CF32 0903
	cmp      r0, r1                   ; 0223CF34 8842
	beq      .loc_0223CF3A            ; 0223CF36 00d0
	movs     r4, #2                   ; 0223CF38 0224
.loc_0223CF3A:
	adds     r0, r4, #0               ; 0223CF3A 201c
	pop      {r4, r5, r6, pc}         ; 0223CF3C 70bd
	.hword   0x46C0              ; 0223CF3E
	.word    0x022627A0          ; 0223CF40


WifiAoss_0223CF44::
; References strings: "MELCO"
; thumb at 0x0223CF44, 0x4C bytes
; calls: Strlen_0223DDB4, WifiSub_0223DAB8, WifiSub_0223DC60, Bswap16
; called from 3 known site(s)
	.thumb
	push     {r4, r5, r6, lr}         ; 0223CF44 70b5
	adds     r6, r0, #0               ; 0223CF46 061c
	; string "MELCO"
	ldr      r0, [pc, #0x40]          ; 0223CF48 1048
	adds     r5, r1, #0               ; 0223CF4A 0d1c
	movs     r4, #0                   ; 0223CF4C 0024
	bl       Strlen_0223DDB4          ; 0223CF4E 00f031ff
	adds     r3, r0, #0               ; 0223CF52 031c
	; string "MELCO"
	ldr      r2, [pc, #0x34]          ; 0223CF54 0d4a
	adds     r0, r5, #0               ; 0223CF56 281c
	movs     r1, #8                   ; 0223CF58 0821
	bl       WifiSub_0223DAB8         ; 0223CF5A 00f0adfd
	adds     r0, r6, #0               ; 0223CF5E 301c
	adds     r1, r5, #0               ; 0223CF60 291c
	movs     r2, #6                   ; 0223CF62 0622
	bl       WifiSub_0223DC60         ; 0223CF64 00f07cfe
	cmp      r0, #0                   ; 0223CF68 0028
	beq      .loc_0223CF70            ; 0223CF6A 01d0
	subs     r4, r4, #1               ; 0223CF6C 641e
	b        .loc_0223CF86            ; 0223CF6E 0ae0
.loc_0223CF70:
	ldrh     r0, [r6, #6]             ; 0223CF70 f088
	bl       Bswap16                  ; 0223CF72 00f013ff
	adds     r6, r0, #0               ; 0223CF76 061c
	ldrh     r0, [r5, #6]             ; 0223CF78 e888
	bl       Bswap16                  ; 0223CF7A 00f00fff
	adds     r1, r6, #1               ; 0223CF7E 711c
	cmp      r1, r0                   ; 0223CF80 8142
	beq      .loc_0223CF86            ; 0223CF82 00d0
	subs     r4, r4, #2               ; 0223CF84 a41e
.loc_0223CF86:
	adds     r0, r4, #0               ; 0223CF86 201c
	pop      {r4, r5, r6, pc}         ; 0223CF88 70bd
	.hword   0x46C0              ; 0223CF8A
	; ptr to string "MELCO"
	.word    0x02260530          ; 0223CF8C


Sub_0223CF90::
; Contains a loop
; thumb at 0x0223CF90, 0xBC bytes
; calls: Sub_0223DC90, Bswap16, Sub_0223DC80, Memcpy_0223D04C, Sub_0223DD74
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223CF90 f8b5
	adds     r5, r1, #0               ; 0223CF92 0d1c
	movs     r2, #0x41                ; 0223CF94 4122
	adds     r6, r0, #0               ; 0223CF96 061c
	adds     r0, r5, #0               ; 0223CF98 281c
	movs     r1, #0                   ; 0223CF9A 0021
	lsls     r2, r2, #2               ; 0223CF9C 9200
	bl       Sub_0223DC90             ; 0223CF9E 00f077fe
	adds     r7, r5, #0               ; 0223CFA2 2f1c
	adds     r4, r6, #0               ; 0223CFA4 341c
	adds     r7, #0x80                ; 0223CFA6 8037
.loc_0223CFA8:
	ldrh     r0, [r4, #2]             ; 0223CFA8 6088
	bl       Bswap16                  ; 0223CFAA 00f0f7fe
	adds     r2, r0, #0               ; 0223CFAE 021c
	cmp      r2, #0                   ; 0223CFB0 002a
	bgt      .loc_0223CFBA            ; 0223CFB2 02dc
	movs     r0, #0                   ; 0223CFB4 0020
	mvns     r0, r0                   ; 0223CFB6 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CFB8 f8bd
.loc_0223CFBA:
	ldrb     r0, [r4]                 ; 0223CFBA 2078
	cmp      r0, #6                   ; 0223CFBC 0628
	bhi      .loc_0223D030            ; 0223CFBE 37d8
	adds     r0, r0, r0               ; 0223CFC0 0018
	add      r0, pc                   ; 0223CFC2 7844
	ldrh     r0, [r0, #6]             ; 0223CFC4 c088
	lsls     r0, r0, #0x10            ; 0223CFC6 0004
	asrs     r0, r0, #0x10            ; 0223CFC8 0014
	add      pc, r0                   ; 0223CFCA 8744
	.word    0x0016000C          ; 0223CFCC
	.word    0x002E0020          ; 0223CFD0
	.word    0x003E002E          ; 0223CFD4
	.hword   0x0050              ; 0223CFD8
.loc_0223CFDA:
	adds     r0, r5, #0               ; 0223CFDA 281c
	adds     r1, r4, #6               ; 0223CFDC a11d
	bl       Sub_0223DC80             ; 0223CFDE 00f04ffe
	b        .loc_0223D036            ; 0223CFE2 28e0
.loc_0223CFE4:
	adds     r0, r7, #0               ; 0223CFE4 381c
	adds     r1, r4, #6               ; 0223CFE6 a11d
	bl       Sub_0223DC80             ; 0223CFE8 00f04afe
	b        .loc_0223D036            ; 0223CFEC 23e0
.loc_0223CFEE:
	movs     r0, #1                   ; 0223CFEE 0120
	lsls     r0, r0, #8               ; 0223CFF0 0002
	adds     r0, r5, r0               ; 0223CFF2 2818
	adds     r1, r4, #6               ; 0223CFF4 a11d
	bl       Sub_0223DC80             ; 0223CFF6 00f043fe
	b        .loc_0223D036            ; 0223CFFA 1ce0
.loc_0223CFFC:
	ldrb     r0, [r4, #6]             ; 0223CFFC a079
	bl       Bswap16                  ; 0223CFFE 00f0cdfe
	cmp      r0, #0                   ; 0223D002 0028
	bgt      .loc_0223D036            ; 0223D004 17dc
	movs     r0, #1                   ; 0223D006 0120
	mvns     r0, r0                   ; 0223D008 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223D00A f8bd
.loc_0223D00C:
	adds     r0, r4, #6               ; 0223D00C a01d
	adds     r1, r2, #0               ; 0223D00E 111c
	bl       Memcpy_0223D04C          ; 0223D010 00f01cf8
	bl       Sub_0223DD74             ; 0223D014 00f0aefe
	ldr      r1, [pc, #0x2c]          ; 0223D018 0b49
	str      r0, [r1, #0x34]          ; 0223D01A 4863
	b        .loc_0223D036            ; 0223D01C 0be0
.loc_0223D01E:
	adds     r0, r4, #6               ; 0223D01E a01d
	adds     r1, r2, #0               ; 0223D020 111c
	bl       Memcpy_0223D04C          ; 0223D022 00f013f8
	bl       Sub_0223DD74             ; 0223D026 00f0a5fe
	ldr      r1, [pc, #0x1c]          ; 0223D02A 0749
	str      r0, [r1, #0x38]          ; 0223D02C 8863
	b        .loc_0223D036            ; 0223D02E 02e0
.loc_0223D030:
	movs     r0, #0                   ; 0223D030 0020
	mvns     r0, r0                   ; 0223D032 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223D034 f8bd
.loc_0223D036:
	ldrh     r0, [r4, #4]             ; 0223D036 a088
	cmp      r0, #0                   ; 0223D038 0028
	beq      .loc_0223D044            ; 0223D03A 03d0
	bl       Bswap16                  ; 0223D03C 00f0aefe
	adds     r4, r6, r0               ; 0223D040 3418
	b        .loc_0223CFA8            ; 0223D042 b1e7
.loc_0223D044:
	movs     r0, #0                   ; 0223D044 0020
	pop      {r3, r4, r5, r6, r7, pc} ; 0223D046 f8bd
	.word    0x02261A40          ; 0223D048


Memcpy_0223D04C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; thumb at 0x0223D04C, 0x24 bytes, class: memcpy
; called from 1 known site(s)
	.thumb
	push     {r4, r5}                 ; 0223D04C 30b4
	movs     r3, #0                   ; 0223D04E 0023
	subs     r2, r1, #1               ; 0223D050 4a1e
	adds     r5, r0, r2               ; 0223D052 8518
	adds     r4, r3, #0               ; 0223D054 1c1c
	cmp      r1, #0                   ; 0223D056 0029
	ble      .loc_0223D068            ; 0223D058 06dd
.loc_0223D05A:
	ldrb     r0, [r5]                 ; 0223D05A 2878
	lsls     r2, r3, #8               ; 0223D05C 1a02
	adds     r4, r4, #1               ; 0223D05E 641c
	subs     r5, r5, #1               ; 0223D060 6d1e
	adds     r3, r2, r0               ; 0223D062 1318
	cmp      r4, r1                   ; 0223D064 8c42
	blt      .loc_0223D05A            ; 0223D066 f8db
.loc_0223D068:
	adds     r0, r3, #0               ; 0223D068 181c
	pop      {r4, r5}                 ; 0223D06A 30bc
	bx       lr                       ; 0223D06C 7047
	.hword   0x0000              ; 0223D06E


Sub_0223D070::
; Contains a loop
; thumb at 0x0223D070, 0x154 bytes
; calls: Bswap16, Sub_0223DC80
; called from 1 known site(s)
	.thumb
	push     {r4, r5, r6, r7, lr}     ; 0223D070 f0b5
	sub      sp, #0x14                ; 0223D072 85b0
	adds     r6, r1, #0               ; 0223D074 0e1c
	adds     r5, r0, #6               ; 0223D076 851d
	adds     r0, r6, #0               ; 0223D078 301c
	str      r0, [sp, #0xc]           ; 0223D07A 0390
	adds     r0, #8                   ; 0223D07C 0830
	str      r0, [sp, #0xc]           ; 0223D07E 0390
	adds     r0, r6, #0               ; 0223D080 301c
	str      r0, [sp, #8]             ; 0223D082 0290
	adds     r0, #0xf0                ; 0223D084 f030
	str      r0, [sp, #8]             ; 0223D086 0290
	adds     r0, r6, #0               ; 0223D088 301c
	str      r0, [sp, #4]             ; 0223D08A 0190
	adds     r0, #0xb0                ; 0223D08C b030
	str      r0, [sp, #4]             ; 0223D08E 0190
	adds     r0, r6, #0               ; 0223D090 301c
	str      r0, [sp]                 ; 0223D092 0090
	adds     r0, #0x70                ; 0223D094 7030
	adds     r7, r6, #0               ; 0223D096 371c
	str      r0, [sp]                 ; 0223D098 0090
	adds     r7, #0x30                ; 0223D09A 3037
	str      r5, [sp, #0x10]          ; 0223D09C 0495
.loc_0223D09E:
	ldrh     r0, [r5, #2]             ; 0223D09E 6888
	bl       Bswap16                  ; 0223D0A0 00f07cfe
	adds     r4, r0, #0               ; 0223D0A4 041c
	ldrb     r0, [r5]                 ; 0223D0A6 2878
	cmp      r0, #0x21                ; 0223D0A8 2128
	bgt      .loc_0223D0D6            ; 0223D0AA 14dc
	bge      .loc_0223D0F4            ; 0223D0AC 22da
	cmp      r0, #0x15                ; 0223D0AE 1528
	bgt      .loc_0223D0D0            ; 0223D0B0 0edc
	adds     r1, r0, #0               ; 0223D0B2 011c
	subs     r1, #0x10                ; 0223D0B4 1039
	bmi      .loc_0223D10C            ; 0223D0B6 29d4
	adds     r1, r1, r1               ; 0223D0B8 4918
	add      r1, pc                   ; 0223D0BA 7944
	ldrh     r1, [r1, #6]             ; 0223D0BC c988
	lsls     r1, r1, #0x10            ; 0223D0BE 0904
	asrs     r1, r1, #0x10            ; 0223D0C0 0914
	add      pc, r1                   ; 0223D0C2 8f44
	.word    0x00220022          ; 0223D0C4
	.word    0x00220022          ; 0223D0C8
	.word    0x003A0046          ; 0223D0CC
.loc_0223D0D0:
	cmp      r0, #0x20                ; 0223D0D0 2028
	beq      .loc_0223D0F4            ; 0223D0D2 0fd0
	b        .loc_0223D10C            ; 0223D0D4 1ae0
.loc_0223D0D6:
	cmp      r0, #0x23                ; 0223D0D6 2328
	bgt      .loc_0223D0E2            ; 0223D0D8 03dc
	bge      .loc_0223D0F4            ; 0223D0DA 0bda
	cmp      r0, #0x22                ; 0223D0DC 2228
	beq      .loc_0223D0F4            ; 0223D0DE 09d0
	b        .loc_0223D10C            ; 0223D0E0 14e0
.loc_0223D0E2:
	cmp      r0, #0x25                ; 0223D0E2 2528
	beq      .loc_0223D100            ; 0223D0E4 0cd0
	b        .loc_0223D10C            ; 0223D0E6 11e0
.loc_0223D0E8:
	cmp      r4, #5                   ; 0223D0E8 052c
	bls      .loc_0223D10C            ; 0223D0EA 0fd9
	movs     r0, #0                   ; 0223D0EC 0020
	add      sp, #0x14                ; 0223D0EE 05b0
	mvns     r0, r0                   ; 0223D0F0 c043
	pop      {r4, r5, r6, r7, pc}     ; 0223D0F2 f0bd
.loc_0223D0F4:
	cmp      r4, #0xd                 ; 0223D0F4 0d2c
	bls      .loc_0223D10C            ; 0223D0F6 09d9
	movs     r0, #0                   ; 0223D0F8 0020
	add      sp, #0x14                ; 0223D0FA 05b0
	mvns     r0, r0                   ; 0223D0FC c043
	pop      {r4, r5, r6, r7, pc}     ; 0223D0FE f0bd
.loc_0223D100:
	cmp      r4, #0x21                ; 0223D100 212c
	bls      .loc_0223D10C            ; 0223D102 03d9
	movs     r0, #0                   ; 0223D104 0020
	add      sp, #0x14                ; 0223D106 05b0
	mvns     r0, r0                   ; 0223D108 c043
	pop      {r4, r5, r6, r7, pc}     ; 0223D10A f0bd
.loc_0223D10C:
	cmp      r0, #0x21                ; 0223D10C 2128
	bgt      .loc_0223D13A            ; 0223D10E 14dc
	bge      .loc_0223D15A            ; 0223D110 23da
	cmp      r0, #0x15                ; 0223D112 1528
	bgt      .loc_0223D134            ; 0223D114 0edc
	adds     r1, r0, #0               ; 0223D116 011c
	subs     r1, #0x10                ; 0223D118 1039
	bmi      .loc_0223D1A4            ; 0223D11A 43d4
	adds     r1, r1, r1               ; 0223D11C 4918
	add      r1, pc                   ; 0223D11E 7944
	ldrh     r1, [r1, #6]             ; 0223D120 c988
	lsls     r1, r1, #0x10            ; 0223D122 0904
	asrs     r1, r1, #0x10            ; 0223D124 0914
	add      pc, r1                   ; 0223D126 8f44
	.word    0x00300022          ; 0223D128
	.word    0x004C003E          ; 0223D12C
	.word    0x005A007A          ; 0223D130
.loc_0223D134:
	cmp      r0, #0x20                ; 0223D134 2028
	beq      .loc_0223D14C            ; 0223D136 09d0
	b        .loc_0223D1A4            ; 0223D138 34e0
.loc_0223D13A:
	cmp      r0, #0x23                ; 0223D13A 2328
	bgt      .loc_0223D146            ; 0223D13C 03dc
	bge      .loc_0223D176            ; 0223D13E 1ada
	cmp      r0, #0x22                ; 0223D140 2228
	beq      .loc_0223D168            ; 0223D142 11d0
	b        .loc_0223D1A4            ; 0223D144 2ee0
.loc_0223D146:
	cmp      r0, #0x25                ; 0223D146 2528
	beq      .loc_0223D184            ; 0223D148 1cd0
	b        .loc_0223D1A4            ; 0223D14A 2be0
.loc_0223D14C:
	adds     r0, r7, #0               ; 0223D14C 381c
	adds     r1, r5, #6               ; 0223D14E a91d
	adds     r2, r4, #0               ; 0223D150 221c
	bl       Sub_0223DC80             ; 0223D152 00f095fd
	str      r4, [r6, #4]             ; 0223D156 7460
	b        .loc_0223D1AC            ; 0223D158 28e0
.loc_0223D15A:
	ldr      r0, [sp]                 ; 0223D15A 0098
	adds     r1, r5, #6               ; 0223D15C a91d
	adds     r2, r4, #0               ; 0223D15E 221c
	bl       Sub_0223DC80             ; 0223D160 00f08efd
	str      r4, [r6, #4]             ; 0223D164 7460
	b        .loc_0223D1AC            ; 0223D166 21e0
.loc_0223D168:
	ldr      r0, [sp, #4]             ; 0223D168 0198
	adds     r1, r5, #6               ; 0223D16A a91d
	adds     r2, r4, #0               ; 0223D16C 221c
	bl       Sub_0223DC80             ; 0223D16E 00f087fd
	str      r4, [r6, #4]             ; 0223D172 7460
	b        .loc_0223D1AC            ; 0223D174 1ae0
.loc_0223D176:
	ldr      r0, [sp, #8]             ; 0223D176 0298
	adds     r1, r5, #6               ; 0223D178 a91d
	adds     r2, r4, #0               ; 0223D17A 221c
	bl       Sub_0223DC80             ; 0223D17C 00f080fd
	str      r4, [r6, #4]             ; 0223D180 7460
	b        .loc_0223D1AC            ; 0223D182 13e0
.loc_0223D184:
	cmp      r4, #0                   ; 0223D184 002c
	beq      .loc_0223D198            ; 0223D186 07d0
	adds     r0, r5, r4               ; 0223D188 2819
	ldrb     r0, [r0, #5]             ; 0223D18A 4079
	cmp      r0, #0                   ; 0223D18C 0028
	beq      .loc_0223D198            ; 0223D18E 03d0
	movs     r0, #0                   ; 0223D190 0020
	add      sp, #0x14                ; 0223D192 05b0
	mvns     r0, r0                   ; 0223D194 c043
	pop      {r4, r5, r6, r7, pc}     ; 0223D196 f0bd
.loc_0223D198:
	ldr      r0, [sp, #0xc]           ; 0223D198 0398
	adds     r1, r5, #6               ; 0223D19A a91d
	adds     r2, r4, #0               ; 0223D19C 221c
	bl       Sub_0223DC80             ; 0223D19E 00f06ffd
	b        .loc_0223D1AC            ; 0223D1A2 03e0
.loc_0223D1A4:
	movs     r0, #0                   ; 0223D1A4 0020
	add      sp, #0x14                ; 0223D1A6 05b0
	mvns     r0, r0                   ; 0223D1A8 c043
	pop      {r4, r5, r6, r7, pc}     ; 0223D1AA f0bd
.loc_0223D1AC:
	ldrh     r0, [r5, #4]             ; 0223D1AC a888
	cmp      r0, #0                   ; 0223D1AE 0028
	beq      .loc_0223D1BC            ; 0223D1B0 04d0
	bl       Bswap16                  ; 0223D1B2 00f0f3fd
	ldr      r1, [sp, #0x10]          ; 0223D1B6 0499
	adds     r5, r1, r0               ; 0223D1B8 0d18
	b        .loc_0223D09E            ; 0223D1BA 70e7
.loc_0223D1BC:
	movs     r0, #0                   ; 0223D1BC 0020
	add      sp, #0x14                ; 0223D1BE 05b0
	pop      {r4, r5, r6, r7, pc}     ; 0223D1C0 f0bd
	.hword   0x0000              ; 0223D1C2


Sub_0223D1C4::
; Contains a loop
; thumb at 0x0223D1C4, 0xB8 bytes
; calls: Bswap16, Sub_0223DC80
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223D1C4 f8b5
	sub      sp, #8                   ; 0223D1C6 82b0
	adds     r6, r1, #0               ; 0223D1C8 0e1c
	adds     r4, r0, #6               ; 0223D1CA 841d
	adds     r0, r6, #0               ; 0223D1CC 301c
	str      r0, [sp]                 ; 0223D1CE 0090
	adds     r0, #8                   ; 0223D1D0 0830
	adds     r7, r6, #0               ; 0223D1D2 371c
	str      r0, [sp]                 ; 0223D1D4 0090
	adds     r7, #0x30                ; 0223D1D6 3037
	str      r4, [sp, #4]             ; 0223D1D8 0194
.loc_0223D1DA:
	ldrh     r0, [r4, #2]             ; 0223D1DA 6088
	bl       Bswap16                  ; 0223D1DC 00f0defd
	adds     r5, r0, #0               ; 0223D1E0 051c
	ldrb     r0, [r4]                 ; 0223D1E2 2078
	cmp      r0, #0x35                ; 0223D1E4 3528
	bgt      .loc_0223D1F0            ; 0223D1E6 03dc
	bge      .loc_0223D20A            ; 0223D1E8 0fda
	cmp      r0, #0x30                ; 0223D1EA 3028
	beq      .loc_0223D1FE            ; 0223D1EC 07d0
	b        .loc_0223D216            ; 0223D1EE 12e0
.loc_0223D1F0:
	cmp      r0, #0x40                ; 0223D1F0 4028
	bgt      .loc_0223D1F8            ; 0223D1F2 01dc
	beq      .loc_0223D1FE            ; 0223D1F4 03d0
	b        .loc_0223D216            ; 0223D1F6 0ee0
.loc_0223D1F8:
	cmp      r0, #0x45                ; 0223D1F8 4528
	beq      .loc_0223D20A            ; 0223D1FA 06d0
	b        .loc_0223D216            ; 0223D1FC 0be0
.loc_0223D1FE:
	cmp      r5, #0x40                ; 0223D1FE 402d
	bls      .loc_0223D216            ; 0223D200 09d9
	movs     r0, #0                   ; 0223D202 0020
	add      sp, #8                   ; 0223D204 02b0
	mvns     r0, r0                   ; 0223D206 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223D208 f8bd
.loc_0223D20A:
	cmp      r5, #0x21                ; 0223D20A 212d
	bls      .loc_0223D216            ; 0223D20C 03d9
	movs     r0, #0                   ; 0223D20E 0020
	add      sp, #8                   ; 0223D210 02b0
	mvns     r0, r0                   ; 0223D212 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223D214 f8bd
.loc_0223D216:
	cmp      r0, #0x35                ; 0223D216 3528
	bgt      .loc_0223D222            ; 0223D218 03dc
	bge      .loc_0223D23E            ; 0223D21A 10da
	cmp      r0, #0x30                ; 0223D21C 3028
	beq      .loc_0223D230            ; 0223D21E 07d0
	b        .loc_0223D25E            ; 0223D220 1de0
.loc_0223D222:
	cmp      r0, #0x40                ; 0223D222 4028
	bgt      .loc_0223D22A            ; 0223D224 01dc
	beq      .loc_0223D230            ; 0223D226 03d0
	b        .loc_0223D25E            ; 0223D228 19e0
.loc_0223D22A:
	cmp      r0, #0x45                ; 0223D22A 4528
	beq      .loc_0223D23E            ; 0223D22C 07d0
	b        .loc_0223D25E            ; 0223D22E 16e0
.loc_0223D230:
	adds     r0, r7, #0               ; 0223D230 381c
	adds     r1, r4, #6               ; 0223D232 a11d
	adds     r2, r5, #0               ; 0223D234 2a1c
	bl       Sub_0223DC80             ; 0223D236 00f023fd
	str      r5, [r6, #4]             ; 0223D23A 7560
	b        .loc_0223D266            ; 0223D23C 13e0
.loc_0223D23E:
	cmp      r5, #0                   ; 0223D23E 002d
	beq      .loc_0223D252            ; 0223D240 07d0
	adds     r0, r4, r5               ; 0223D242 6019
	ldrb     r0, [r0, #5]             ; 0223D244 4079
	cmp      r0, #0                   ; 0223D246 0028
	beq      .loc_0223D252            ; 0223D248 03d0
	movs     r0, #0                   ; 0223D24A 0020
	add      sp, #8                   ; 0223D24C 02b0
	mvns     r0, r0                   ; 0223D24E c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223D250 f8bd
.loc_0223D252:
	ldr      r0, [sp]                 ; 0223D252 0098
	adds     r1, r4, #6               ; 0223D254 a11d
	adds     r2, r5, #0               ; 0223D256 2a1c
	bl       Sub_0223DC80             ; 0223D258 00f012fd
	b        .loc_0223D266            ; 0223D25C 03e0
.loc_0223D25E:
	movs     r0, #0                   ; 0223D25E 0020
	add      sp, #8                   ; 0223D260 02b0
	mvns     r0, r0                   ; 0223D262 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223D264 f8bd
.loc_0223D266:
	ldrh     r0, [r4, #4]             ; 0223D266 a088
	cmp      r0, #0                   ; 0223D268 0028
	beq      .loc_0223D276            ; 0223D26A 04d0
	bl       Bswap16                  ; 0223D26C 00f096fd
	ldr      r1, [sp, #4]             ; 0223D270 0199
	adds     r4, r1, r0               ; 0223D272 0c18
	b        .loc_0223D1DA            ; 0223D274 b1e7
.loc_0223D276:
	movs     r0, #0                   ; 0223D276 0020
	add      sp, #8                   ; 0223D278 02b0
	pop      {r3, r4, r5, r6, r7, pc} ; 0223D27A f8bd


Sub_0223D27C::
; General logic (not yet identified)
; thumb at 0x0223D27C, 0x30 bytes
; calls: Bswap16, Sub_0223DC80
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, lr}         ; 0223D27C 38b5
	adds     r4, r0, #6               ; 0223D27E 841d
	ldrh     r0, [r4, #2]             ; 0223D280 6088
	adds     r5, r1, #0               ; 0223D282 0d1c
	bl       Bswap16                  ; 0223D284 00f08afd
	adds     r2, r0, #0               ; 0223D288 021c
	cmp      r2, #0                   ; 0223D28A 002a
	bgt      .loc_0223D294            ; 0223D28C 02dc
	movs     r0, #0                   ; 0223D28E 0020
	mvns     r0, r0                   ; 0223D290 c043
	pop      {r3, r4, r5, pc}         ; 0223D292 38bd
.loc_0223D294:
	ldrb     r0, [r4]                 ; 0223D294 2078
	cmp      r0, #0x70                ; 0223D296 7028
	beq      .loc_0223D2A0            ; 0223D298 02d0
	movs     r0, #0                   ; 0223D29A 0020
	mvns     r0, r0                   ; 0223D29C c043
	pop      {r3, r4, r5, pc}         ; 0223D29E 38bd
.loc_0223D2A0:
	adds     r0, r5, #0               ; 0223D2A0 281c
	adds     r1, r4, #6               ; 0223D2A2 a11d
	bl       Sub_0223DC80             ; 0223D2A4 00f0ecfc
	movs     r0, #0                   ; 0223D2A8 0020
	pop      {r3, r4, r5, pc}         ; 0223D2AA 38bd


Sub_0223D2AC::
; Uses multiply instructions
; Contains a loop
; thumb at 0x0223D2AC, 0x110 bytes
; calls: Bswap16, Sub_0223D070, Sub_0223D1C4, Sub_0223D27C
; called from 1 known site(s)
	.thumb
	push     {r4, r5, r6, r7, lr}     ; 0223D2AC f0b5
	sub      sp, #0x14                ; 0223D2AE 85b0
	adds     r6, r2, #0               ; 0223D2B0 161c
	str      r0, [sp]                 ; 0223D2B2 0090
	adds     r4, r1, #0               ; 0223D2B4 0c1c
	movs     r5, #0                   ; 0223D2B6 0025
	str      r3, [sp, #4]             ; 0223D2B8 0193
	cmp      r6, #0                   ; 0223D2BA 002e
	bgt      .loc_0223D2C4            ; 0223D2BC 02dc
	add      sp, #0x14                ; 0223D2BE 05b0
	subs     r0, r5, #2               ; 0223D2C0 a81e
	pop      {r4, r5, r6, r7, pc}     ; 0223D2C2 f0bd
.loc_0223D2C4:
	; ptr 0x022604C0
	ldr      r7, [pc, #0xec]          ; 0223D2C4 3b4f
.loc_0223D2C6:
	ldr      r2, [sp]                 ; 0223D2C6 009a
	ldrb     r0, [r4]                 ; 0223D2C8 2078
	ldrb     r2, [r7, r2]             ; 0223D2CA ba5c
	adds     r1, r4, #0               ; 0223D2CC 211c
	cmp      r0, r2                   ; 0223D2CE 9042
	beq      .loc_0223D2EA            ; 0223D2D0 0bd0
	ldrh     r0, [r4, #2]             ; 0223D2D2 6088
	bl       Bswap16                  ; 0223D2D4 00f062fd
	adds     r0, r0, #4               ; 0223D2D8 001d
	subs     r6, r6, r0               ; 0223D2DA 361a
	adds     r4, r4, r0               ; 0223D2DC 2418
	cmp      r6, #0                   ; 0223D2DE 002e
	bgt      .loc_0223D2C6            ; 0223D2E0 f1dc
	movs     r0, #3                   ; 0223D2E2 0320
	add      sp, #0x14                ; 0223D2E4 05b0
	mvns     r0, r0                   ; 0223D2E6 c043
	pop      {r4, r5, r6, r7, pc}     ; 0223D2E8 f0bd
.loc_0223D2EA:
	ldrh     r0, [r1, #2]             ; 0223D2EA 4888
	adds     r4, r4, #4               ; 0223D2EC 241d
	bl       Bswap16                  ; 0223D2EE 00f055fd
	adds     r7, r0, #0               ; 0223D2F2 071c
	movs     r1, #0x35                ; 0223D2F4 3521
	ldr      r0, [sp]                 ; 0223D2F6 0098
	lsls     r1, r1, #4               ; 0223D2F8 0901
	muls     r1, r0, r1               ; 0223D2FA 4143
	ldr      r0, [sp, #4]             ; 0223D2FC 0198
	adds     r6, r0, r1               ; 0223D2FE 4618
	ldr      r0, [sp, #0x28]          ; 0223D300 0a98
	str      r0, [sp, #8]             ; 0223D302 0290
	ldr      r0, [sp]                 ; 0223D304 0098
	adds     r0, r0, #3               ; 0223D306 c01c
	lsls     r0, r0, #7               ; 0223D308 c001
	str      r0, [sp, #0xc]           ; 0223D30A 0390
	adds     r0, r6, #0               ; 0223D30C 301c
	str      r0, [sp, #0x10]          ; 0223D30E 0490
	adds     r0, #8                   ; 0223D310 0830
	str      r0, [sp, #0x10]          ; 0223D312 0490
.loc_0223D314:
	ldrb     r0, [r4]                 ; 0223D314 2078
	cmp      r0, #0xa                 ; 0223D316 0a28
	bhi      .loc_0223D38E            ; 0223D318 39d8
	adds     r0, r0, r0               ; 0223D31A 0018
	add      r0, pc                   ; 0223D31C 7844
	ldrh     r0, [r0, #6]             ; 0223D31E c088
	lsls     r0, r0, #0x10            ; 0223D320 0004
	asrs     r0, r0, #0x10            ; 0223D322 0014
	add      pc, r0                   ; 0223D324 8744
	.hword   0x0066              ; 0223D326
	.word    0x00660066          ; 0223D328
	.word    0x00220014          ; 0223D32C
	.word    0x00460034          ; 0223D330
	.word    0x00660066          ; 0223D334
	.word    0x00580066          ; 0223D338
.loc_0223D33C:
	ldr      r1, [sp, #0x10]          ; 0223D33C 0499
	adds     r0, r4, #0               ; 0223D33E 201c
	bl       Sub_0223D070             ; 0223D340 fff796fe
	movs     r1, #1                   ; 0223D344 0121
	orrs     r5, r1                   ; 0223D346 0d43
	b        .loc_0223D392            ; 0223D348 23e0
.loc_0223D34A:
	movs     r1, #0x4e                ; 0223D34A 4e21
	lsls     r1, r1, #2               ; 0223D34C 8900
	adds     r0, r4, #0               ; 0223D34E 201c
	adds     r1, r6, r1               ; 0223D350 7118
	bl       Sub_0223D070             ; 0223D352 fff78dfe
	movs     r1, #2                   ; 0223D356 0221
	orrs     r5, r1                   ; 0223D358 0d43
	b        .loc_0223D392            ; 0223D35A 1ae0
.loc_0223D35C:
	movs     r1, #0x9a                ; 0223D35C 9a21
	lsls     r1, r1, #2               ; 0223D35E 8900
	adds     r0, r4, #0               ; 0223D360 201c
	adds     r1, r6, r1               ; 0223D362 7118
	bl       Sub_0223D1C4             ; 0223D364 fff72eff
	movs     r1, #4                   ; 0223D368 0421
	orrs     r5, r1                   ; 0223D36A 0d43
	b        .loc_0223D392            ; 0223D36C 11e0
.loc_0223D36E:
	movs     r1, #0xb6                ; 0223D36E b621
	lsls     r1, r1, #2               ; 0223D370 8900
	adds     r0, r4, #0               ; 0223D372 201c
	adds     r1, r6, r1               ; 0223D374 7118
	bl       Sub_0223D1C4             ; 0223D376 fff725ff
	movs     r1, #8                   ; 0223D37A 0821
	orrs     r5, r1                   ; 0223D37C 0d43
	b        .loc_0223D392            ; 0223D37E 08e0
.loc_0223D380:
	ldr      r2, [sp, #8]             ; 0223D380 029a
	ldr      r1, [sp, #0xc]           ; 0223D382 0399
	adds     r0, r4, #0               ; 0223D384 201c
	adds     r1, r2, r1               ; 0223D386 5118
	bl       Sub_0223D27C             ; 0223D388 fff778ff
	b        .loc_0223D392            ; 0223D38C 01e0
.loc_0223D38E:
	movs     r0, #2                   ; 0223D38E 0220
	mvns     r0, r0                   ; 0223D390 c043
.loc_0223D392:
	cmp      r0, #0                   ; 0223D392 0028
	bne      .loc_0223D3B0            ; 0223D394 0cd1
	ldrh     r0, [r4, #2]             ; 0223D396 6088
	bl       Bswap16                  ; 0223D398 00f000fd
	adds     r0, r0, #4               ; 0223D39C 001d
	subs     r7, r7, r0               ; 0223D39E 3f1a
	adds     r4, r4, r0               ; 0223D3A0 2418
	cmp      r7, #0                   ; 0223D3A2 002f
	bgt      .loc_0223D314            ; 0223D3A4 b6dc
	ldr      r0, [pc, #0x10]          ; 0223D3A6 0448
	ldr      r1, [r0, #0x30]          ; 0223D3A8 016b
	orrs     r1, r5                   ; 0223D3AA 2943
	str      r1, [r0, #0x30]          ; 0223D3AC 0163
	movs     r0, #0                   ; 0223D3AE 0020
.loc_0223D3B0:
	add      sp, #0x14                ; 0223D3B0 05b0
	pop      {r4, r5, r6, r7, pc}     ; 0223D3B2 f0bd
	.word    0x022604C0          ; 0223D3B4
	.word    0x02261A40          ; 0223D3B8


Sub_0223D3BC::
; Leaf function (calls nothing)
; thumb at 0x0223D3BC, 0x10 bytes
; called from 1 known site(s)
	.thumb
	movs     r1, #0x10                ; 0223D3BC 1021
	movs     r2, #0                   ; 0223D3BE 0022
	tst      r0, r1                   ; 0223D3C0 0842
	beq      .loc_0223D3C6            ; 0223D3C2 00d0
	movs     r2, #1                   ; 0223D3C4 0122
.loc_0223D3C6:
	adds     r0, r2, #0               ; 0223D3C6 101c
	bx       lr                       ; 0223D3C8 7047
	.hword   0x0000              ; 0223D3CA


Sub_0223D3CC::
; General logic (not yet identified)
; thumb at 0x0223D3CC, 0x54 bytes
; calls: Sub_0223CAE8, WifiAoss_0223D420, WifiAoss_0223D564, WifiAoss_0223D640
; called from 1 known site(s)
	.thumb
	push     {r4, r5, r6, lr}         ; 0223D3CC 70b5
	adds     r5, r1, #0               ; 0223D3CE 0d1c
	adds     r4, r2, #0               ; 0223D3D0 141c
	adds     r6, r3, #0               ; 0223D3D2 1e1c
	cmp      r0, #0                   ; 0223D3D4 0028
	beq      .loc_0223D3E2            ; 0223D3D6 04d0
	cmp      r0, #1                   ; 0223D3D8 0128
	beq      .loc_0223D3F4            ; 0223D3DA 0bd0
	cmp      r0, #2                   ; 0223D3DC 0228
	beq      .loc_0223D406            ; 0223D3DE 12d0
	b        .loc_0223D418            ; 0223D3E0 1ae0
.loc_0223D3E2:
	movs     r0, #2                   ; 0223D3E2 0220
	bl       Sub_0223CAE8             ; 0223D3E4 fff780fb
	adds     r0, r5, #0               ; 0223D3E8 281c
	adds     r1, r4, #0               ; 0223D3EA 211c
	adds     r2, r6, #0               ; 0223D3EC 321c
	bl       WifiAoss_0223D420        ; 0223D3EE 00f017f8
	pop      {r4, r5, r6, pc}         ; 0223D3F2 70bd
.loc_0223D3F4:
	movs     r0, #3                   ; 0223D3F4 0320
	bl       Sub_0223CAE8             ; 0223D3F6 fff777fb
	adds     r0, r5, #0               ; 0223D3FA 281c
	adds     r1, r4, #0               ; 0223D3FC 211c
	adds     r2, r6, #0               ; 0223D3FE 321c
	bl       WifiAoss_0223D564        ; 0223D400 00f0b0f8
	pop      {r4, r5, r6, pc}         ; 0223D404 70bd
.loc_0223D406:
	movs     r0, #5                   ; 0223D406 0520
	bl       Sub_0223CAE8             ; 0223D408 fff76efb
	adds     r0, r5, #0               ; 0223D40C 281c
	adds     r1, r4, #0               ; 0223D40E 211c
	adds     r2, r6, #0               ; 0223D410 321c
	bl       WifiAoss_0223D640        ; 0223D412 00f015f9
	pop      {r4, r5, r6, pc}         ; 0223D416 70bd
.loc_0223D418:
	movs     r0, #0                   ; 0223D418 0020
	mvns     r0, r0                   ; 0223D41A c043
	pop      {r4, r5, r6, pc}         ; 0223D41C 70bd
	.hword   0x0000              ; 0223D41E


WifiAoss_0223D420::
; References strings: "MELCO"
; thumb at 0x0223D420, 0x144 bytes
; calls: Sub_0223DC90, Sub_0223BC00, Thunk_0223C7C4, Sub_0223DC80, WifiSub_0223D6AC, Sub_0223BC10, Sub_0223DD5C, WifiSub_0223D738 ...
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223D420 f8b5
	sub      sp, #0x20                ; 0223D422 88b0
	adds     r7, r1, #0               ; 0223D424 0f1c
	movs     r1, #0                   ; 0223D426 0021
	add      r0, sp, #0x10            ; 0223D428 04a8
	strb     r1, [r0]                 ; 0223D42A 0170
	strh     r1, [r0, #4]             ; 0223D42C 8180
	strh     r1, [r0, #2]             ; 0223D42E 4180
	ldr      r0, [pc, #0x120]         ; 0223D430 4848
	str      r2, [sp, #0xc]           ; 0223D432 0392
	ldr      r5, [r0, #0x14]          ; 0223D434 4569
	ldr      r2, [pc, #0x120]         ; 0223D436 484a
	adds     r0, r5, #0               ; 0223D438 281c
	bl       Sub_0223DC90             ; 0223D43A 00f029fc
	movs     r0, #0x21                ; 0223D43E 2120
	lsls     r0, r0, #4               ; 0223D440 0001
	bl       Sub_0223BC00             ; 0223D442 fef7ddfb
	adds     r4, r0, #0               ; 0223D446 041c
	bne      .loc_0223D458            ; 0223D448 06d1
	movs     r0, #2                   ; 0223D44A 0220
	bl       Thunk_0223C7C4           ; 0223D44C fff7baf9
	movs     r0, #0                   ; 0223D450 0020
	add      sp, #0x20                ; 0223D452 08b0
	mvns     r0, r0                   ; 0223D454 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223D456 f8bd
.loc_0223D458:
	movs     r2, #0x21                ; 0223D458 2122
	movs     r1, #0                   ; 0223D45A 0021
	lsls     r2, r2, #4               ; 0223D45C 1201
	bl       Sub_0223DC90             ; 0223D45E 00f017fc
	adds     r6, r5, #0               ; 0223D462 2e1c
	ldr      r0, [pc, #0xf4]          ; 0223D464 3d48
	adds     r1, r7, #0               ; 0223D466 391c
	movs     r2, #8                   ; 0223D468 0822
	adds     r6, #0x18                ; 0223D46A 1836
	bl       Sub_0223DC80             ; 0223D46C 00f008fc
	add      r0, sp, #0x14            ; 0223D470 05a8
	ldr      r1, [pc, #0xe8]          ; 0223D472 3a49
	adds     r0, #2                   ; 0223D474 0230
	movs     r2, #8                   ; 0223D476 0822
	bl       Sub_0223DC80             ; 0223D478 00f002fc
	adds     r0, r4, #4               ; 0223D47C 201d
	bl       WifiSub_0223D6AC         ; 0223D47E 00f015f9
	add      r1, sp, #0x10            ; 0223D482 04a9
	strh     r0, [r1, #4]             ; 0223D484 8880
	movs     r0, #4                   ; 0223D486 0420
	ldrsh    r0, [r1, r0]             ; 0223D488 085e
	cmp      r0, #0                   ; 0223D48A 0028
	bge      .loc_0223D4A6            ; 0223D48C 0bda
	movs     r0, #3                   ; 0223D48E 0320
	bl       Thunk_0223C7C4           ; 0223D490 fff798f9
	cmp      r4, #0                   ; 0223D494 002c
	beq      .loc_0223D49E            ; 0223D496 02d0
	adds     r0, r4, #0               ; 0223D498 201c
	bl       Sub_0223BC10             ; 0223D49A fef7b9fb
.loc_0223D49E:
	movs     r0, #0                   ; 0223D49E 0020
	add      sp, #0x20                ; 0223D4A0 08b0
	mvns     r0, r0                   ; 0223D4A2 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223D4A4 f8bd
.loc_0223D4A6:
	movs     r0, #0                   ; 0223D4A6 0020
	strb     r0, [r4]                 ; 0223D4A8 2070
	ldrh     r0, [r1, #4]             ; 0223D4AA 8888
	bl       Sub_0223DD5C             ; 0223D4AC 00f056fc
	strh     r0, [r4, #2]             ; 0223D4B0 6080
	add      r1, sp, #0x10            ; 0223D4B2 04a9
	movs     r0, #4                   ; 0223D4B4 0420
	ldrsh    r0, [r1, r0]             ; 0223D4B6 085e
	adds     r2, r4, #0               ; 0223D4B8 221c
	add      r3, sp, #0x14            ; 0223D4BA 05ab
	adds     r0, r0, #4               ; 0223D4BC 001d
	strh     r0, [r1, #4]             ; 0223D4BE 8880
	add      r0, sp, #0x10            ; 0223D4C0 04a8
	adds     r0, #2                   ; 0223D4C2 0230
	str      r0, [sp]                 ; 0223D4C4 0090
	add      r0, sp, #0x10            ; 0223D4C6 04a8
	str      r0, [sp, #4]             ; 0223D4C8 0190
	movs     r0, #0                   ; 0223D4CA 0020
	adds     r1, r6, #0               ; 0223D4CC 311c
	bl       WifiSub_0223D738         ; 0223D4CE 00f033f9
	add      r1, sp, #0x10            ; 0223D4D2 04a9
	movs     r0, #2                   ; 0223D4D4 0220
	ldrsh    r2, [r1, r0]             ; 0223D4D6 0a5e
	movs     r0, #0x10                ; 0223D4D8 1020
	movs     r3, #6                   ; 0223D4DA 0623
	orrs     r0, r2                   ; 0223D4DC 1043
	strh     r0, [r1, #2]             ; 0223D4DE 4880
	add      r0, sp, #0x14            ; 0223D4E0 05a8
	; string "MELCO"
	ldr      r2, [pc, #0x7c]          ; 0223D4E2 1f4a
	adds     r0, #2                   ; 0223D4E4 0230
	movs     r1, #8                   ; 0223D4E6 0821
	bl       WifiSub_0223DAB8         ; 0223D4E8 00f0e6fa
	cmp      r0, #0                   ; 0223D4EC 0028
	beq      .loc_0223D508            ; 0223D4EE 0bd0
	movs     r0, #2                   ; 0223D4F0 0220
	bl       Thunk_0223C7C4           ; 0223D4F2 fff767f9
	cmp      r4, #0                   ; 0223D4F6 002c
	beq      .loc_0223D500            ; 0223D4F8 02d0
	adds     r0, r4, #0               ; 0223D4FA 201c
	bl       Sub_0223BC10             ; 0223D4FC fef788fb
.loc_0223D500:
	movs     r0, #0                   ; 0223D500 0020
	add      sp, #0x20                ; 0223D502 08b0
	mvns     r0, r0                   ; 0223D504 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223D506 f8bd
.loc_0223D508:
	add      r3, sp, #0x10            ; 0223D508 04ab
	movs     r0, #0                   ; 0223D50A 0020
	ldrsb    r0, [r3, r0]             ; 0223D50C 1856
	movs     r1, #1                   ; 0223D50E 0121
	movs     r2, #4                   ; 0223D510 0422
	str      r0, [sp]                 ; 0223D512 0090
	movs     r0, #0x11                ; 0223D514 1120
	str      r0, [sp, #4]             ; 0223D516 0190
	add      r0, sp, #0x14            ; 0223D518 05a8
	adds     r0, #2                   ; 0223D51A 0230
	str      r0, [sp, #8]             ; 0223D51C 0290
	movs     r6, #2                   ; 0223D51E 0226
	ldrsh    r2, [r3, r2]             ; 0223D520 9a5e
	ldrsh    r3, [r3, r6]             ; 0223D522 9b5f
	adds     r0, r5, #0               ; 0223D524 281c
	lsls     r1, r1, #0xc             ; 0223D526 0903
	bl       WifiSub_0223D78C         ; 0223D528 00f030f9
	add      r2, sp, #0x10            ; 0223D52C 04aa
	movs     r1, #4                   ; 0223D52E 0421
	ldrsh    r0, [r2, r1]             ; 0223D530 505e
	ldr      r3, [sp, #0xc]           ; 0223D532 039b
	adds     r0, #0x18                ; 0223D534 1830
	strh     r0, [r2, #4]             ; 0223D536 9080
	ldrsh    r1, [r2, r1]             ; 0223D538 515e
	adds     r0, r5, #0               ; 0223D53A 281c
	movs     r2, #0xff                ; 0223D53C ff22
	bl       WifiSub_0223D7E4         ; 0223D53E 00f051f9
	cmp      r4, #0                   ; 0223D542 002c
	beq      .loc_0223D54C            ; 0223D544 02d0
	adds     r0, r4, #0               ; 0223D546 201c
	bl       Sub_0223BC10             ; 0223D548 fef762fb
.loc_0223D54C:
	movs     r0, #0                   ; 0223D54C 0020
	add      sp, #0x20                ; 0223D54E 08b0
	pop      {r3, r4, r5, r6, r7, pc} ; 0223D550 f8bd
	.hword   0x46C0              ; 0223D552
	.word    0x02261A40          ; 0223D554
	.word    0x000005DC          ; 0223D558
	.word    0x022627A0          ; 0223D55C
	; ptr to string "MELCO"
	.word    0x02260530          ; 0223D560


WifiAoss_0223D564::
; References strings: "MELCO"
; thumb at 0x0223D564, 0xDC bytes
; calls: Sub_0223DC90, Sub_0223DD5C, Sub_0223DD34, WifiSub_0223D738, Sub_0223DC80, WifiSub_0223DAB8, Thunk_0223C7C4, WifiSub_0223D78C ...
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, lr}     ; 0223D564 78b5
	sub      sp, #0x24                ; 0223D566 89b0
	adds     r5, r1, #0               ; 0223D568 0d1c
	movs     r1, #0                   ; 0223D56A 0021
	add      r0, sp, #0xc             ; 0223D56C 03a8
	strb     r1, [r0]                 ; 0223D56E 0170
	strh     r1, [r0, #4]             ; 0223D570 8180
	strh     r1, [r0, #2]             ; 0223D572 4180
	ldr      r0, [pc, #0xbc]          ; 0223D574 2f48
	adds     r6, r2, #0               ; 0223D576 161c
	ldr      r4, [r0, #0x14]          ; 0223D578 4469
	add      r0, sp, #0x14            ; 0223D57A 05a8
	movs     r2, #8                   ; 0223D57C 0822
	bl       Sub_0223DC90             ; 0223D57E 00f087fb
	ldr      r2, [pc, #0xb4]          ; 0223D582 2d4a
	adds     r0, r4, #0               ; 0223D584 201c
	movs     r1, #0                   ; 0223D586 0021
	bl       Sub_0223DC90             ; 0223D588 00f082fb
	movs     r1, #2                   ; 0223D58C 0221
	add      r0, sp, #0xc             ; 0223D58E 03a8
	strb     r1, [r0, #8]             ; 0223D590 0172
	movs     r1, #0                   ; 0223D592 0021
	strb     r1, [r0, #9]             ; 0223D594 4172
	movs     r0, #4                   ; 0223D596 0420
	bl       Sub_0223DD5C             ; 0223D598 00f0e0fb
	add      r1, sp, #0xc             ; 0223D59C 03a9
	strh     r0, [r1, #0xa]           ; 0223D59E 4881
	ldr      r0, [pc, #0x90]          ; 0223D5A0 2448
	ldr      r0, [r0, #0x2c]          ; 0223D5A2 c06a
	str      r0, [sp, #0x18]          ; 0223D5A4 0690
	bl       Sub_0223DD34             ; 0223D5A6 00f0c5fb
	str      r0, [sp, #0x18]          ; 0223D5AA 0690
	movs     r1, #8                   ; 0223D5AC 0821
	add      r0, sp, #0xc             ; 0223D5AE 03a8
	strh     r1, [r0, #4]             ; 0223D5B0 8180
	add      r0, sp, #0xc             ; 0223D5B2 03a8
	adds     r0, #2                   ; 0223D5B4 0230
	str      r0, [sp]                 ; 0223D5B6 0090
	add      r0, sp, #0xc             ; 0223D5B8 03a8
	str      r0, [sp, #4]             ; 0223D5BA 0190
	ldr      r0, [pc, #0x74]          ; 0223D5BC 1d48
	adds     r1, r4, #0               ; 0223D5BE 211c
	ldr      r0, [r0]                 ; 0223D5C0 0068
	adds     r1, #0x18                ; 0223D5C2 1831
	add      r2, sp, #0x14            ; 0223D5C4 05aa
	add      r3, sp, #0x10            ; 0223D5C6 04ab
	bl       WifiSub_0223D738         ; 0223D5C8 00f0b6f8
	adds     r5, #8                   ; 0223D5CC 0835
	add      r0, sp, #0x1c            ; 0223D5CE 07a8
	adds     r1, r5, #0               ; 0223D5D0 291c
	movs     r2, #8                   ; 0223D5D2 0822
	bl       Sub_0223DC80             ; 0223D5D4 00f054fb
	; string "MELCO"
	ldr      r2, [pc, #0x60]          ; 0223D5D8 184a
	add      r0, sp, #0x1c            ; 0223D5DA 07a8
	movs     r1, #8                   ; 0223D5DC 0821
	movs     r3, #6                   ; 0223D5DE 0623
	bl       WifiSub_0223DAB8         ; 0223D5E0 00f06afa
	cmp      r0, #0                   ; 0223D5E4 0028
	beq      .loc_0223D5F6            ; 0223D5E6 06d0
	movs     r0, #2                   ; 0223D5E8 0220
	bl       Thunk_0223C7C4           ; 0223D5EA fff7ebf8
	movs     r0, #0                   ; 0223D5EE 0020
	add      sp, #0x24                ; 0223D5F0 09b0
	mvns     r0, r0                   ; 0223D5F2 c043
	pop      {r3, r4, r5, r6, pc}     ; 0223D5F4 78bd
.loc_0223D5F6:
	add      r3, sp, #0xc             ; 0223D5F6 03ab
	movs     r0, #0                   ; 0223D5F8 0020
	ldrsb    r0, [r3, r0]             ; 0223D5FA 1856
	movs     r1, #2                   ; 0223D5FC 0221
	movs     r2, #4                   ; 0223D5FE 0422
	str      r0, [sp]                 ; 0223D600 0090
	movs     r0, #0x11                ; 0223D602 1120
	str      r0, [sp, #4]             ; 0223D604 0190
	add      r0, sp, #0x1c            ; 0223D606 07a8
	str      r0, [sp, #8]             ; 0223D608 0290
	movs     r5, #2                   ; 0223D60A 0225
	ldrsh    r2, [r3, r2]             ; 0223D60C 9a5e
	ldrsh    r3, [r3, r5]             ; 0223D60E 5b5f
	adds     r0, r4, #0               ; 0223D610 201c
	lsls     r1, r1, #0xc             ; 0223D612 0903
	bl       WifiSub_0223D78C         ; 0223D614 00f0baf8
	add      r2, sp, #0xc             ; 0223D618 03aa
	movs     r1, #4                   ; 0223D61A 0421
	ldrsh    r0, [r2, r1]             ; 0223D61C 505e
	adds     r3, r6, #0               ; 0223D61E 331c
	adds     r0, #0x18                ; 0223D620 1830
	strh     r0, [r2, #4]             ; 0223D622 9080
	ldrsh    r1, [r2, r1]             ; 0223D624 515e
	adds     r0, r4, #0               ; 0223D626 201c
	movs     r2, #0                   ; 0223D628 0022
	bl       WifiSub_0223D7E4         ; 0223D62A 00f0dbf8
	movs     r0, #0                   ; 0223D62E 0020
	add      sp, #0x24                ; 0223D630 09b0
	pop      {r3, r4, r5, r6, pc}     ; 0223D632 78bd
	.word    0x02261A40          ; 0223D634
	.word    0x000005DC          ; 0223D638
	; ptr to string "MELCO"
	.word    0x02260530          ; 0223D63C


WifiAoss_0223D640::
; References strings: "MELCO"
; thumb at 0x0223D640, 0x6C bytes
; calls: Sub_0223DC90, Sub_0223DC80, Strlen_0223DDB4, WifiSub_0223DAB8, WifiSub_0223D78C, WifiSub_0223D7E4
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, lr}     ; 0223D640 78b5
	sub      sp, #0x14                ; 0223D642 85b0
	ldr      r0, [pc, #0x58]          ; 0223D644 1648
	adds     r6, r2, #0               ; 0223D646 161c
	ldr      r4, [r0, #0x14]          ; 0223D648 4469
	ldr      r2, [pc, #0x58]          ; 0223D64A 164a
	adds     r5, r1, #0               ; 0223D64C 0d1c
	adds     r0, r4, #0               ; 0223D64E 201c
	movs     r1, #0                   ; 0223D650 0021
	bl       Sub_0223DC90             ; 0223D652 00f01dfb
	adds     r5, #0x10                ; 0223D656 1035
	add      r0, sp, #0xc             ; 0223D658 03a8
	adds     r1, r5, #0               ; 0223D65A 291c
	movs     r2, #8                   ; 0223D65C 0822
	bl       Sub_0223DC80             ; 0223D65E 00f00ffb
	; string "MELCO"
	ldr      r0, [pc, #0x44]          ; 0223D662 1148
	bl       Strlen_0223DDB4          ; 0223D664 00f0a6fb
	adds     r3, r0, #0               ; 0223D668 031c
	; string "MELCO"
	ldr      r2, [pc, #0x3c]          ; 0223D66A 0f4a
	add      r0, sp, #0xc             ; 0223D66C 03a8
	movs     r1, #8                   ; 0223D66E 0821
	bl       WifiSub_0223DAB8         ; 0223D670 00f022fa
	movs     r2, #0                   ; 0223D674 0022
	movs     r1, #3                   ; 0223D676 0321
	str      r2, [sp]                 ; 0223D678 0092
	movs     r0, #0x11                ; 0223D67A 1120
	str      r0, [sp, #4]             ; 0223D67C 0190
	add      r0, sp, #0xc             ; 0223D67E 03a8
	str      r0, [sp, #8]             ; 0223D680 0290
	adds     r0, r4, #0               ; 0223D682 201c
	lsls     r1, r1, #0xc             ; 0223D684 0903
	adds     r3, r2, #0               ; 0223D686 131c
	bl       WifiSub_0223D78C         ; 0223D688 00f080f8
	adds     r0, r4, #0               ; 0223D68C 201c
	movs     r1, #0x18                ; 0223D68E 1821
	movs     r2, #0                   ; 0223D690 0022
	adds     r3, r6, #0               ; 0223D692 331c
	bl       WifiSub_0223D7E4         ; 0223D694 00f0a6f8
	movs     r0, #0                   ; 0223D698 0020
	add      sp, #0x14                ; 0223D69A 05b0
	pop      {r3, r4, r5, r6, pc}     ; 0223D69C 78bd
	.hword   0x46C0              ; 0223D69E
	.word    0x02261A40          ; 0223D6A0
	.word    0x000005DC          ; 0223D6A4
	; ptr to string "MELCO"
	.word    0x02260530          ; 0223D6A8


WifiSub_0223D6AC::
; General logic (not yet identified)
; thumb at 0x0223D6AC, 0x8C bytes
; calls: Sub_0223DC80, Sub_0223DD5C, Sub_0223DD34
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223D6AC f8b5
	ldr      r1, [pc, #0x80]          ; 0223D6AE 2049
	adds     r5, r0, #0               ; 0223D6B0 051c
	movs     r0, #0x1d                ; 0223D6B2 1d20
	ldrsb    r0, [r1, r0]             ; 0223D6B4 0856
	ldr      r1, [pc, #0x7c]          ; 0223D6B6 1f49
	movs     r6, #0                   ; 0223D6B8 0026
	strb     r0, [r5]                 ; 0223D6BA 2870
	movs     r0, #1                   ; 0223D6BC 0120
	strb     r0, [r5, #1]             ; 0223D6BE 6870
	ldr      r0, [r1, #0x28]          ; 0223D6C0 886a
	ldr      r1, [r1, #0x24]          ; 0223D6C2 496a
	lsls     r0, r0, #0x10            ; 0223D6C4 0004
	asrs     r4, r0, #0x10            ; 0223D6C6 0414
	adds     r0, r5, #6               ; 0223D6C8 a81d
	adds     r2, r4, #0               ; 0223D6CA 221c
	bl       Sub_0223DC80             ; 0223D6CC 00f0d8fa
	lsls     r0, r4, #0x10            ; 0223D6D0 2004
	lsrs     r0, r0, #0x10            ; 0223D6D2 000c
	bl       Sub_0223DD5C             ; 0223D6D4 00f042fb
	strh     r0, [r5, #2]             ; 0223D6D8 6880
	adds     r0, r4, #6               ; 0223D6DA a01d
	lsls     r0, r0, #0x10            ; 0223D6DC 0004
	asrs     r0, r0, #0x10            ; 0223D6DE 0014
	adds     r1, r0, #1               ; 0223D6E0 411c
	lsrs     r0, r1, #0x1f            ; 0223D6E2 c80f
	adds     r0, r1, r0               ; 0223D6E4 0818
	asrs     r0, r0, #1               ; 0223D6E6 4010
	lsls     r0, r0, #0x11            ; 0223D6E8 4004
	asrs     r7, r0, #0x10            ; 0223D6EA 0714
	lsls     r0, r7, #0x10            ; 0223D6EC 3804
	lsrs     r0, r0, #0x10            ; 0223D6EE 000c
	bl       Sub_0223DD5C             ; 0223D6F0 00f034fb
	strh     r0, [r5, #4]             ; 0223D6F4 a880
	adds     r0, r6, r7               ; 0223D6F6 f019
	lsls     r0, r0, #0x10            ; 0223D6F8 0004
	asrs     r6, r0, #0x10            ; 0223D6FA 0614
	movs     r0, #0x60                ; 0223D6FC 6020
	strb     r0, [r5, r7]             ; 0223D6FE e855
	adds     r4, r5, r7               ; 0223D700 ec19
	movs     r0, #0                   ; 0223D702 0020
	strb     r0, [r4, #1]             ; 0223D704 6070
	bl       Sub_0223DD5C             ; 0223D706 00f029fb
	strh     r0, [r4, #4]             ; 0223D70A a080
	movs     r0, #0xe                 ; 0223D70C 0e20
	bl       Sub_0223DD34             ; 0223D70E 00f011fb
	str      r0, [sp]                 ; 0223D712 0090
	adds     r0, r4, #6               ; 0223D714 a01d
	add      r1, sp, #0               ; 0223D716 00a9
	movs     r2, #4                   ; 0223D718 0422
	bl       Sub_0223DC80             ; 0223D71A 00f0b1fa
	movs     r0, #4                   ; 0223D71E 0420
	bl       Sub_0223DD5C             ; 0223D720 00f01cfb
	adds     r6, #0xa                 ; 0223D724 0a36
	strh     r0, [r4, #2]             ; 0223D726 6080
	lsls     r0, r6, #0x10            ; 0223D728 3004
	asrs     r0, r0, #0x10            ; 0223D72A 0014
	pop      {r3, r4, r5, r6, r7, pc} ; 0223D72C f8bd
	.hword   0x46C0              ; 0223D72E
	.word    0x02261A60          ; 0223D730
	.word    0x02261A40          ; 0223D734


WifiSub_0223D738::
; General logic (not yet identified)
; thumb at 0x0223D738, 0x54 bytes
; calls: WifiSub_0223D84C, Sub_0223DD5C, Sub_0223DC80
; called from 2 known site(s)
	.thumb
	push     {r4, r5, lr}             ; 0223D738 30b5
	sub      sp, #0xc                 ; 0223D73A 83b0
	adds     r5, r1, #0               ; 0223D73C 0d1c
	adds     r4, r3, #0               ; 0223D73E 1c1c
	cmp      r0, #1                   ; 0223D740 0128
	bne      .loc_0223D778            ; 0223D742 19d1
	ldr      r0, [sp, #0x18]          ; 0223D744 0698
	movs     r1, #1                   ; 0223D746 0121
	strh     r1, [r0]                 ; 0223D748 0180
	adds     r0, r5, #2               ; 0223D74A a81c
	str      r0, [sp]                 ; 0223D74C 0090
	ldr      r0, [pc, #0x38]          ; 0223D74E 0e48
	ldr      r3, [sp, #0x1c]          ; 0223D750 079b
	str      r0, [sp, #4]             ; 0223D752 0190
	movs     r0, #8                   ; 0223D754 0820
	str      r0, [sp, #8]             ; 0223D756 0290
	adds     r0, r2, #0               ; 0223D758 101c
	movs     r2, #0                   ; 0223D75A 0022
	ldrsh    r2, [r4, r2]             ; 0223D75C a25e
	adds     r1, r5, #4               ; 0223D75E 291d
	bl       WifiSub_0223D84C         ; 0223D760 00f074f8
	ldrh     r0, [r4]                 ; 0223D764 2088
	bl       Sub_0223DD5C             ; 0223D766 00f0f9fa
	strh     r0, [r5]                 ; 0223D76A 2880
	movs     r0, #0                   ; 0223D76C 0020
	ldrsh    r0, [r4, r0]             ; 0223D76E 205e
	add      sp, #0xc                 ; 0223D770 03b0
	adds     r0, r0, #4               ; 0223D772 001d
	strh     r0, [r4]                 ; 0223D774 2080
	pop      {r4, r5, pc}             ; 0223D776 30bd
.loc_0223D778:
	adds     r1, r2, #0               ; 0223D778 111c
	movs     r2, #0                   ; 0223D77A 0022
	ldrsh    r2, [r4, r2]             ; 0223D77C a25e
	adds     r0, r5, #0               ; 0223D77E 281c
	bl       Sub_0223DC80             ; 0223D780 00f07efa
	add      sp, #0xc                 ; 0223D784 03b0
	pop      {r4, r5, pc}             ; 0223D786 30bd
	.word    0x022627A0          ; 0223D788


WifiSub_0223D78C::
; General logic (not yet identified)
; thumb at 0x0223D78C, 0x58 bytes
; calls: Sub_0223DD5C, Sub_0223DC80
; called from 3 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223D78C f8b5
	adds     r5, r0, #0               ; 0223D78E 051c
	movs     r0, #1                   ; 0223D790 0120
	adds     r4, r1, #0               ; 0223D792 0c1c
	adds     r6, r2, #0               ; 0223D794 161c
	adds     r7, r3, #0               ; 0223D796 1f1c
	bl       Sub_0223DD5C             ; 0223D798 00f0e0fa
	strh     r0, [r5]                 ; 0223D79C 2880
	movs     r0, #0                   ; 0223D79E 0020
	strh     r0, [r5, #2]             ; 0223D7A0 6880
	strh     r0, [r5, #4]             ; 0223D7A2 a880
	lsls     r0, r4, #0x10            ; 0223D7A4 2004
	lsrs     r0, r0, #0x10            ; 0223D7A6 000c
	bl       Sub_0223DD5C             ; 0223D7A8 00f0d8fa
	strh     r0, [r5, #6]             ; 0223D7AC e880
	movs     r0, #0                   ; 0223D7AE 0020
	strh     r0, [r5, #8]             ; 0223D7B0 2881
	lsls     r0, r6, #0x10            ; 0223D7B2 3004
	lsrs     r0, r0, #0x10            ; 0223D7B4 000c
	bl       Sub_0223DD5C             ; 0223D7B6 00f0d1fa
	strh     r0, [r5, #0xa]           ; 0223D7BA 6881
	lsls     r0, r7, #0x10            ; 0223D7BC 3804
	lsrs     r0, r0, #0x10            ; 0223D7BE 000c
	bl       Sub_0223DD5C             ; 0223D7C0 00f0ccfa
	strh     r0, [r5, #0xc]           ; 0223D7C4 a881
	add      r1, sp, #8               ; 0223D7C6 02a9
	movs     r0, #0x10                ; 0223D7C8 1020
	ldrsb    r0, [r1, r0]             ; 0223D7CA 0856
	movs     r2, #8                   ; 0223D7CC 0822
	strb     r0, [r5, #0xe]           ; 0223D7CE a873
	movs     r0, #0x14                ; 0223D7D0 1420
	ldrsb    r0, [r1, r0]             ; 0223D7D2 0856
	ldr      r1, [sp, #0x20]          ; 0223D7D4 0899
	strb     r0, [r5, #0xf]           ; 0223D7D6 e873
	adds     r5, #0x10                ; 0223D7D8 1035
	adds     r0, r5, #0               ; 0223D7DA 281c
	bl       Sub_0223DC80             ; 0223D7DC 00f050fa
	pop      {r3, r4, r5, r6, r7, pc} ; 0223D7E0 f8bd
	.hword   0x0000              ; 0223D7E2


WifiSub_0223D7E4::
; General logic (not yet identified)
; thumb at 0x0223D7E4, 0x68 bytes
; calls: Sub_0223DC90, Sub_0223DD5C, Sub_0223DD34, WifiSub_0223DD04
; called from 3 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223D7E4 f8b5
	sub      sp, #0x10                ; 0223D7E6 84b0
	adds     r5, r0, #0               ; 0223D7E8 051c
	adds     r6, r1, #0               ; 0223D7EA 0e1c
	adds     r4, r2, #0               ; 0223D7EC 141c
	add      r0, sp, #8               ; 0223D7EE 02a8
	movs     r1, #0                   ; 0223D7F0 0021
	movs     r2, #8                   ; 0223D7F2 0822
	adds     r7, r3, #0               ; 0223D7F4 1f1c
	bl       Sub_0223DC90             ; 0223D7F6 00f04bfa
	movs     r1, #2                   ; 0223D7FA 0221
	add      r0, sp, #8               ; 0223D7FC 02a8
	strb     r1, [r0, #1]             ; 0223D7FE 4170
	ldr      r0, [pc, #0x3c]          ; 0223D800 0f48
	bl       Sub_0223DD5C             ; 0223D802 00f0abfa
	add      r1, sp, #8               ; 0223D806 02a9
	strh     r0, [r1, #2]             ; 0223D808 4880
	ldr      r0, [pc, #0x38]          ; 0223D80A 0e48
	ldr      r0, [r0, #0x34]          ; 0223D80C 406b
	bl       Sub_0223DD34             ; 0223D80E 00f091fa
	str      r0, [sp, #0xc]           ; 0223D812 0390
	cmp      r4, #0xff                ; 0223D814 ff2c
	beq      .loc_0223D822            ; 0223D816 04d0
	ldr      r1, [pc, #0x2c]          ; 0223D818 0b49
	movs     r0, #0x1c                ; 0223D81A 1c20
	ldrsb    r0, [r1, r0]             ; 0223D81C 0856
	cmp      r0, #0                   ; 0223D81E 0028
	bne      .loc_0223D828            ; 0223D820 02d1
.loc_0223D822:
	movs     r0, #0                   ; 0223D822 0020
	mvns     r0, r0                   ; 0223D824 c043
	str      r0, [sp, #0xc]           ; 0223D826 0390
.loc_0223D828:
	add      r0, sp, #8               ; 0223D828 02a8
	str      r0, [sp]                 ; 0223D82A 0090
	movs     r0, #8                   ; 0223D82C 0820
	str      r0, [sp, #4]             ; 0223D82E 0190
	adds     r0, r7, #0               ; 0223D830 381c
	adds     r1, r5, #0               ; 0223D832 291c
	adds     r2, r6, #0               ; 0223D834 321c
	movs     r3, #0                   ; 0223D836 0023
	bl       WifiSub_0223DD04         ; 0223D838 00f064fa
	add      sp, #0x10                ; 0223D83C 04b0
	pop      {r3, r4, r5, r6, r7, pc} ; 0223D83E f8bd
	.word    0x00005790          ; 0223D840
	.word    0x02261A40          ; 0223D844
	.word    0x02261A60          ; 0223D848


WifiSub_0223D84C::
; General logic (not yet identified)
; thumb at 0x0223D84C, 0x7C bytes
; calls: WifiSub_0223DA20, Sub_0223BC00, Sub_0223DDC8, Sub_0223DC80, WifiSub_0223D950, WifiSub_0223D9B4, Sub_0223BC10
; called from 1 known site(s)
	.thumb
	push     {r4, r5, r6, r7, lr}     ; 0223D84C f0b5
	sub      sp, #0x14                ; 0223D84E 85b0
	adds     r5, r2, #0               ; 0223D850 151c
	adds     r7, r1, #0               ; 0223D852 0f1c
	adds     r4, r3, #0               ; 0223D854 1c1c
	adds     r1, r5, #0               ; 0223D856 291c
	adds     r6, r0, #0               ; 0223D858 061c
	bl       WifiSub_0223DA20         ; 0223D85A 00f0e1f8
	strb     r0, [r4]                 ; 0223D85E 2070
	adds     r0, r5, #0               ; 0223D860 281c
	bl       Sub_0223BC00             ; 0223D862 fef7cdf9
	str      r0, [sp, #0xc]           ; 0223D866 0390
	cmp      r0, #0                   ; 0223D868 0028
	bne      .loc_0223D874            ; 0223D86A 03d1
	movs     r0, #0                   ; 0223D86C 0020
	add      sp, #0x14                ; 0223D86E 05b0
	mvns     r0, r0                   ; 0223D870 c043
	pop      {r4, r5, r6, r7, pc}     ; 0223D872 f0bd
.loc_0223D874:
	bl       Sub_0223DDC8             ; 0223D874 00f0a8fa
	add      r1, sp, #0               ; 0223D878 00a9
	strh     r0, [r1]                 ; 0223D87A 0880
	ldr      r0, [sp, #0x28]          ; 0223D87C 0a98
	add      r1, sp, #0               ; 0223D87E 00a9
	movs     r2, #2                   ; 0223D880 0222
	bl       Sub_0223DC80             ; 0223D882 00f0fdf9
	ldr      r0, [pc, #0x38]          ; 0223D886 0e48
	ldr      r1, [sp, #0x28]          ; 0223D888 0a99
	movs     r2, #2                   ; 0223D88A 0222
	bl       Sub_0223DC80             ; 0223D88C 00f0f8f9
	ldr      r0, [pc, #0x30]          ; 0223D890 0c48
	ldr      r1, [sp, #0x2c]          ; 0223D892 0b99
	ldr      r2, [sp, #0x30]          ; 0223D894 0c9a
	bl       Sub_0223DC80             ; 0223D896 00f0f3f9
	ldr      r2, [sp, #0x30]          ; 0223D89A 0c9a
	ldr      r1, [pc, #0x20]          ; 0223D89C 0849
	add      r0, sp, #4               ; 0223D89E 01a8
	adds     r2, r2, #2               ; 0223D8A0 921c
	adds     r3, r5, #0               ; 0223D8A2 2b1c
	bl       WifiSub_0223D950         ; 0223D8A4 00f054f8
	add      r0, sp, #4               ; 0223D8A8 01a8
	adds     r1, r7, #0               ; 0223D8AA 391c
	adds     r2, r6, #0               ; 0223D8AC 321c
	adds     r3, r5, #0               ; 0223D8AE 2b1c
	bl       WifiSub_0223D9B4         ; 0223D8B0 00f080f8
	ldr      r0, [sp, #0xc]           ; 0223D8B4 0398
	bl       Sub_0223BC10             ; 0223D8B6 fef7abf9
	movs     r0, #0                   ; 0223D8BA 0020
	add      sp, #0x14                ; 0223D8BC 05b0
	pop      {r4, r5, r6, r7, pc}     ; 0223D8BE f0bd
	.word    0x022627A8          ; 0223D8C0
	.word    0x022627AA          ; 0223D8C4


WifiSub_0223D8C8::
; General logic (not yet identified)
; thumb at 0x0223D8C8, 0x88 bytes
; calls: Sub_0223BC00, Thunk_0223C7C4, Sub_0223DC80, WifiSub_0223D950, WifiSub_0223D9B4, WifiSub_0223DA20, Sub_0223BC10
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223D8C8 f8b5
	sub      sp, #0x10                ; 0223D8CA 84b0
	adds     r4, r2, #0               ; 0223D8CC 141c
	adds     r7, r0, #0               ; 0223D8CE 071c
	adds     r0, r4, #0               ; 0223D8D0 201c
	adds     r5, r1, #0               ; 0223D8D2 0d1c
	adds     r6, r3, #0               ; 0223D8D4 1e1c
	bl       Sub_0223BC00             ; 0223D8D6 fef793f9
	str      r0, [sp, #8]             ; 0223D8DA 0290
	cmp      r0, #0                   ; 0223D8DC 0028
	bne      .loc_0223D8EE            ; 0223D8DE 06d1
	movs     r0, #2                   ; 0223D8E0 0220
	bl       Thunk_0223C7C4           ; 0223D8E2 fef76fff
	movs     r0, #0                   ; 0223D8E6 0020
	add      sp, #0x10                ; 0223D8E8 04b0
	mvns     r0, r0                   ; 0223D8EA c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223D8EC f8bd
.loc_0223D8EE:
	ldr      r0, [pc, #0x58]          ; 0223D8EE 1648
	ldr      r1, [sp, #0x28]          ; 0223D8F0 0a99
	movs     r2, #2                   ; 0223D8F2 0222
	bl       Sub_0223DC80             ; 0223D8F4 00f0c4f9
	ldr      r0, [pc, #0x50]          ; 0223D8F8 1448
	ldr      r1, [sp, #0x2c]          ; 0223D8FA 0b99
	ldr      r2, [sp, #0x30]          ; 0223D8FC 0c9a
	bl       Sub_0223DC80             ; 0223D8FE 00f0bff9
	ldr      r2, [sp, #0x30]          ; 0223D902 0c9a
	ldr      r1, [pc, #0x40]          ; 0223D904 1049
	add      r0, sp, #0               ; 0223D906 00a8
	adds     r2, r2, #2               ; 0223D908 921c
	adds     r3, r4, #0               ; 0223D90A 231c
	bl       WifiSub_0223D950         ; 0223D90C 00f020f8
	add      r0, sp, #0               ; 0223D910 00a8
	adds     r1, r5, #0               ; 0223D912 291c
	adds     r2, r7, #0               ; 0223D914 3a1c
	adds     r3, r4, #0               ; 0223D916 231c
	bl       WifiSub_0223D9B4         ; 0223D918 00f04cf8
	adds     r0, r5, #0               ; 0223D91C 281c
	adds     r1, r4, #0               ; 0223D91E 211c
	bl       WifiSub_0223DA20         ; 0223D920 00f07ef8
	cmp      r0, r6                   ; 0223D924 b042
	beq      .loc_0223D93C            ; 0223D926 09d0
	movs     r0, #0x12                ; 0223D928 1220
	bl       Thunk_0223C7C4           ; 0223D92A fef74bff
	ldr      r0, [sp, #8]             ; 0223D92E 0298
	bl       Sub_0223BC10             ; 0223D930 fef76ef9
	movs     r0, #0                   ; 0223D934 0020
	add      sp, #0x10                ; 0223D936 04b0
	mvns     r0, r0                   ; 0223D938 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223D93A f8bd
.loc_0223D93C:
	ldr      r0, [sp, #8]             ; 0223D93C 0298
	bl       Sub_0223BC10             ; 0223D93E fef767f9
	movs     r0, #0                   ; 0223D942 0020
	add      sp, #0x10                ; 0223D944 04b0
	pop      {r3, r4, r5, r6, r7, pc} ; 0223D946 f8bd
	.word    0x022627A8          ; 0223D948
	.word    0x022627AA          ; 0223D94C


WifiSub_0223D950::
; Leaf function (calls nothing)
; Contains a loop
; thumb at 0x0223D950, 0x64 bytes
; called from 2 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223D950 f8b5
	sub      sp, #0x10                ; 0223D952 84b0
	str      r0, [sp]                 ; 0223D954 0090
	str      r1, [sp, #4]             ; 0223D956 0191
	ldr      r4, [r0, #8]             ; 0223D958 8468
	ldr      r1, [sp]                 ; 0223D95A 0099
	movs     r0, #0                   ; 0223D95C 0020
	str      r0, [r1, #4]             ; 0223D95E 4860
	str      r2, [sp, #8]             ; 0223D960 0292
	str      r0, [r1]                 ; 0223D962 0860
	adds     r2, r3, #0               ; 0223D964 1a1c
	str      r2, [r1, #0xc]           ; 0223D966 ca60
	str      r3, [sp, #0xc]           ; 0223D968 0393
	adds     r1, r3, #0               ; 0223D96A 191c
	beq      .loc_0223D978            ; 0223D96C 04d0
.loc_0223D96E:
	ldr      r1, [sp, #0xc]           ; 0223D96E 0399
	strb     r0, [r4, r0]             ; 0223D970 2054
	adds     r0, r0, #1               ; 0223D972 401c
	cmp      r0, r1                   ; 0223D974 8842
	blo      .loc_0223D96E            ; 0223D976 fad3
.loc_0223D978:
	ldr      r0, [sp, #0xc]           ; 0223D978 0398
	movs     r1, #0                   ; 0223D97A 0021
	adds     r6, r1, #0               ; 0223D97C 0e1c
	adds     r5, r1, #0               ; 0223D97E 0d1c
	cmp      r0, #0                   ; 0223D980 0028
	bls      .loc_0223D9AE            ; 0223D982 14d9
.loc_0223D984:
	ldr      r0, [sp, #4]             ; 0223D984 0198
	ldrb     r7, [r4, r5]             ; 0223D986 675d
	ldrb     r0, [r0, r6]             ; 0223D988 805d
	adds     r0, r1, r0               ; 0223D98A 0818
	ldr      r1, [sp]                 ; 0223D98C 0099
	adds     r0, r7, r0               ; 0223D98E 3818
	ldr      r1, [r1, #0xc]           ; 0223D990 c968
	blx      DivmodU32                ; 0223D992 e6f5f0eb
	ldrb     r0, [r4, r1]             ; 0223D996 605c
	adds     r6, r6, #1               ; 0223D998 761c
	strb     r7, [r4, r1]             ; 0223D99A 6754
	strb     r0, [r4, r5]             ; 0223D99C 6055
	ldr      r0, [sp, #8]             ; 0223D99E 0298
	cmp      r6, r0                   ; 0223D9A0 8642
	blo      .loc_0223D9A6            ; 0223D9A2 00d3
	movs     r6, #0                   ; 0223D9A4 0026
.loc_0223D9A6:
	ldr      r0, [sp, #0xc]           ; 0223D9A6 0398
	adds     r5, r5, #1               ; 0223D9A8 6d1c
	cmp      r5, r0                   ; 0223D9AA 8542
	blo      .loc_0223D984            ; 0223D9AC ead3
.loc_0223D9AE:
	add      sp, #0x10                ; 0223D9AE 04b0
	pop      {r3, r4, r5, r6, r7, pc} ; 0223D9B0 f8bd
	.hword   0x0000              ; 0223D9B2


WifiSub_0223D9B4::
; Contains a loop
; thumb at 0x0223D9B4, 0x2C bytes
; calls: WifiSub_0223D9E0
; called from 2 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223D9B4 f8b5
	str      r0, [sp]                 ; 0223D9B6 0090
	adds     r5, r1, #0               ; 0223D9B8 0d1c
	adds     r6, r2, #0               ; 0223D9BA 161c
	adds     r7, r3, #0               ; 0223D9BC 1f1c
	ldr      r4, [pc, #0x1c]          ; 0223D9BE 074c
	beq      .loc_0223D9D8            ; 0223D9C0 0ad0
.loc_0223D9C2:
	ldr      r0, [sp]                 ; 0223D9C2 0098
	bl       WifiSub_0223D9E0         ; 0223D9C4 00f00cf8
	lsls     r0, r0, #0x18            ; 0223D9C8 0006
	lsrs     r1, r0, #0x18            ; 0223D9CA 010e
	ldrb     r0, [r6, r4]             ; 0223D9CC 305d
	eors     r0, r1                   ; 0223D9CE 4840
	strb     r0, [r5, r4]             ; 0223D9D0 2855
	adds     r4, r4, #1               ; 0223D9D2 641c
	cmp      r4, r7                   ; 0223D9D4 bc42
	blo      .loc_0223D9C2            ; 0223D9D6 f4d3
.loc_0223D9D8:
	pop      {r3, r4, r5, r6, r7, pc} ; 0223D9D8 f8bd
	.hword   0x46C0              ; 0223D9DA
	.word    0x00000000          ; 0223D9DC


WifiSub_0223D9E0::
; Leaf function (calls nothing)
; thumb at 0x0223D9E0, 0x40 bytes
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223D9E0 f8b5
	adds     r5, r0, #0               ; 0223D9E2 051c
	ldr      r0, [r5, #0xc]           ; 0223D9E4 e868
	ldr      r4, [r5, #8]             ; 0223D9E6 ac68
	str      r0, [sp]                 ; 0223D9E8 0090
	ldr      r0, [r5]                 ; 0223D9EA 2868
	ldr      r1, [sp]                 ; 0223D9EC 0099
	adds     r0, r0, #1               ; 0223D9EE 401c
	blx      DivmodU32                ; 0223D9F0 e6f5c0eb
	lsls     r0, r1, #0x18            ; 0223D9F4 0806
	lsrs     r7, r0, #0x18            ; 0223D9F6 070e
	ldrb     r6, [r4, r7]             ; 0223D9F8 e65d
	ldr      r0, [r5, #4]             ; 0223D9FA 6868
	ldr      r1, [sp]                 ; 0223D9FC 0099
	adds     r0, r6, r0               ; 0223D9FE 3018
	blx      DivmodU32                ; 0223DA00 e6f5b8eb
	lsls     r0, r1, #0x18            ; 0223DA04 0806
	lsrs     r1, r0, #0x18            ; 0223DA06 010e
	ldrb     r0, [r4, r1]             ; 0223DA08 605c
	str      r7, [r5]                 ; 0223DA0A 2f60
	str      r1, [r5, #4]             ; 0223DA0C 6960
	strb     r6, [r4, r1]             ; 0223DA0E 6654
	strb     r0, [r4, r7]             ; 0223DA10 e055
	ldr      r1, [r5, #0xc]           ; 0223DA12 e968
	adds     r0, r6, r0               ; 0223DA14 3018
	blx      DivmodU32                ; 0223DA16 e6f5aeeb
	ldrb     r0, [r4, r1]             ; 0223DA1A 605c
	pop      {r3, r4, r5, r6, r7, pc} ; 0223DA1C f8bd
	.hword   0x0000              ; 0223DA1E


WifiSub_0223DA20::
; General logic (not yet identified)
; thumb at 0x0223DA20, 0x28 bytes
; calls: WifiSub_0223DA48
; called from 2 known site(s)
	.thumb
	push     {r3, lr}                 ; 0223DA20 08b5
	adds     r3, r0, #0               ; 0223DA22 031c
	ldr      r0, [pc, #0x1c]          ; 0223DA24 0748
	adds     r2, r1, #0               ; 0223DA26 0a1c
	str      r0, [sp]                 ; 0223DA28 0090
	movs     r0, #0                   ; 0223DA2A 0020
	adds     r1, r3, #0               ; 0223DA2C 191c
	mvns     r0, r0                   ; 0223DA2E c043
	movs     r3, #0                   ; 0223DA30 0023
	bl       WifiSub_0223DA48         ; 0223DA32 00f009f8
	movs     r1, #0                   ; 0223DA36 0021
	mvns     r1, r1                   ; 0223DA38 c943
	eors     r0, r1                   ; 0223DA3A 4840
	lsls     r0, r0, #0x18            ; 0223DA3C 0006
	lsrs     r0, r0, #0x18            ; 0223DA3E 000e
	pop      {r3, pc}                 ; 0223DA40 08bd
	.hword   0x46C0              ; 0223DA42
	.word    0x02261D00          ; 0223DA44


WifiSub_0223DA48::
; Contains a loop
; thumb at 0x0223DA48, 0x38 bytes
; calls: Memcpy_0223DA80
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223DA48 f8b5
	adds     r5, r0, #0               ; 0223DA4A 051c
	adds     r7, r1, #0               ; 0223DA4C 0f1c
	adds     r4, r2, #0               ; 0223DA4E 141c
	ldr      r6, [sp, #0x18]          ; 0223DA50 069e
	cmp      r3, #0                   ; 0223DA52 002b
	bne      .loc_0223DA5E            ; 0223DA54 03d1
	adds     r0, r3, #0               ; 0223DA56 181c
	adds     r1, r6, #0               ; 0223DA58 311c
	bl       Memcpy_0223DA80          ; 0223DA5A 00f011f8
.loc_0223DA5E:
	movs     r1, #0                   ; 0223DA5E 0021
	cmp      r4, #0                   ; 0223DA60 002c
	ble      .loc_0223DA7A            ; 0223DA62 0add
.loc_0223DA64:
	ldrb     r2, [r7, r1]             ; 0223DA64 7a5c
	lsrs     r0, r5, #8               ; 0223DA66 280a
	adds     r1, r1, #1               ; 0223DA68 491c
	eors     r2, r5                   ; 0223DA6A 6a40
	lsls     r2, r2, #0x18            ; 0223DA6C 1206
	lsrs     r2, r2, #0x16            ; 0223DA6E 920d
	ldr      r2, [r6, r2]             ; 0223DA70 b258
	adds     r5, r0, #0               ; 0223DA72 051c
	eors     r5, r2                   ; 0223DA74 5540
	cmp      r1, r4                   ; 0223DA76 a142
	blt      .loc_0223DA64            ; 0223DA78 f4db
.loc_0223DA7A:
	adds     r0, r5, #0               ; 0223DA7A 281c
	pop      {r3, r4, r5, r6, r7, pc} ; 0223DA7C f8bd
	.hword   0x0000              ; 0223DA7E


Memcpy_0223DA80::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; thumb at 0x0223DA80, 0x38 bytes, class: memcpy
; called from 1 known site(s)
	.thumb
	push     {r4, r5, r6, r7}         ; 0223DA80 f0b4
	movs     r5, #1                   ; 0223DA82 0125
	adds     r3, r5, #0               ; 0223DA84 2b1c
	ldr      r4, [pc, #0x2c]          ; 0223DA86 0b4c
	movs     r0, #0                   ; 0223DA88 0020
	adds     r3, #0xff                ; 0223DA8A ff33
.loc_0223DA8C:
	adds     r7, r0, #0               ; 0223DA8C 071c
	movs     r2, #0                   ; 0223DA8E 0022
.loc_0223DA90:
	adds     r6, r7, #0               ; 0223DA90 3e1c
	tst      r6, r5                   ; 0223DA92 2e42
	beq      .loc_0223DA9E            ; 0223DA94 03d0
	lsrs     r6, r7, #1               ; 0223DA96 7e08
	adds     r7, r6, #0               ; 0223DA98 371c
	eors     r7, r4                   ; 0223DA9A 6740
	b        .loc_0223DAA0            ; 0223DA9C 00e0
.loc_0223DA9E:
	lsrs     r7, r7, #1               ; 0223DA9E 7f08
.loc_0223DAA0:
	adds     r2, r2, #1               ; 0223DAA0 521c
	cmp      r2, #8                   ; 0223DAA2 082a
	blt      .loc_0223DA90            ; 0223DAA4 f4db
	adds     r0, r0, #1               ; 0223DAA6 401c
	stm      r1!, {r7}                ; 0223DAA8 80c1
	cmp      r0, r3                   ; 0223DAAA 9842
	blt      .loc_0223DA8C            ; 0223DAAC eedb
	pop      {r4, r5, r6, r7}         ; 0223DAAE f0bc
	bx       lr                       ; 0223DAB0 7047
	.hword   0x46C0              ; 0223DAB2
	.word    0xEDB88320          ; 0223DAB4


WifiSub_0223DAB8::
; Contains a loop
; thumb at 0x0223DAB8, 0x7C bytes
; calls: Sub_0223BC00, Sub_0223BC10, WifiSub_0223DB34, WifiSub_0223DB68, WifiSub_0223DB8C
; called from 5 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223DAB8 f8b5
	sub      sp, #0x10                ; 0223DABA 84b0
	adds     r5, r1, #0               ; 0223DABC 0d1c
	adds     r7, r0, #0               ; 0223DABE 071c
	lsrs     r0, r5, #0x1f            ; 0223DAC0 e80f
	adds     r0, r5, r0               ; 0223DAC2 2818
	asrs     r0, r0, #1               ; 0223DAC4 4010
	str      r2, [sp, #4]             ; 0223DAC6 0192
	str      r3, [sp, #8]             ; 0223DAC8 0293
	bl       Sub_0223BC00             ; 0223DACA fef799f8
	adds     r6, r0, #0               ; 0223DACE 061c
	bne      .loc_0223DADA            ; 0223DAD0 03d1
	movs     r0, #0                   ; 0223DAD2 0020
	add      sp, #0x10                ; 0223DAD4 04b0
	mvns     r0, r0                   ; 0223DAD6 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223DAD8 f8bd
.loc_0223DADA:
	adds     r0, r5, #0               ; 0223DADA 281c
	bl       Sub_0223BC00             ; 0223DADC fef790f8
	str      r0, [sp, #0xc]           ; 0223DAE0 0390
	cmp      r0, #0                   ; 0223DAE2 0028
	bne      .loc_0223DAF4            ; 0223DAE4 06d1
	adds     r0, r6, #0               ; 0223DAE6 301c
	bl       Sub_0223BC10             ; 0223DAE8 fef792f8
	movs     r0, #0                   ; 0223DAEC 0020
	add      sp, #0x10                ; 0223DAEE 04b0
	mvns     r0, r0                   ; 0223DAF0 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223DAF2 f8bd
.loc_0223DAF4:
	movs     r4, #0                   ; 0223DAF4 0024
.loc_0223DAF6:
	ldr      r0, [sp, #8]             ; 0223DAF6 0298
	ldr      r3, [sp, #4]             ; 0223DAF8 019b
	str      r0, [sp]                 ; 0223DAFA 0090
	adds     r0, r4, #0               ; 0223DAFC 201c
	adds     r1, r6, #0               ; 0223DAFE 311c
	adds     r2, r5, #0               ; 0223DB00 2a1c
	bl       WifiSub_0223DB34         ; 0223DB02 00f017f8
	adds     r0, r6, #0               ; 0223DB06 301c
	adds     r1, r7, #0               ; 0223DB08 391c
	adds     r2, r5, #0               ; 0223DB0A 2a1c
	bl       WifiSub_0223DB68         ; 0223DB0C 00f02cf8
	ldr      r2, [sp, #0xc]           ; 0223DB10 039a
	adds     r0, r7, #0               ; 0223DB12 381c
	adds     r1, r5, #0               ; 0223DB14 291c
	bl       WifiSub_0223DB8C         ; 0223DB16 00f039f8
	adds     r4, r4, #1               ; 0223DB1A 641c
	cmp      r4, #2                   ; 0223DB1C 022c
	blt      .loc_0223DAF6            ; 0223DB1E eadb
	adds     r0, r6, #0               ; 0223DB20 301c
	bl       Sub_0223BC10             ; 0223DB22 fef775f8
	ldr      r0, [sp, #0xc]           ; 0223DB26 0398
	bl       Sub_0223BC10             ; 0223DB28 fef772f8
	movs     r0, #0                   ; 0223DB2C 0020
	add      sp, #0x10                ; 0223DB2E 04b0
	pop      {r3, r4, r5, r6, r7, pc} ; 0223DB30 f8bd
	.hword   0x0000              ; 0223DB32


WifiSub_0223DB34::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; thumb at 0x0223DB34, 0x34 bytes, class: memcpy
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223DB34 f8b5
	adds     r5, r1, #0               ; 0223DB36 0d1c
	lsrs     r1, r2, #0x1f            ; 0223DB38 d10f
	adds     r1, r2, r1               ; 0223DB3A 5118
	ldr      r6, [sp, #0x18]          ; 0223DB3C 069e
	asrs     r4, r1, #1               ; 0223DB3E 4c10
	adds     r1, r6, #0               ; 0223DB40 311c
	adds     r7, r3, #0               ; 0223DB42 1f1c
	blx      MathSdivSoft             ; 0223DB44 e6f510ea
	movs     r0, #0                   ; 0223DB48 0020
	cmp      r4, #0                   ; 0223DB4A 002c
	ble      .loc_0223DB66            ; 0223DB4C 0bdd
.loc_0223DB4E:
	strb     r0, [r5, r0]             ; 0223DB4E 2854
	ldrsb    r2, [r7, r1]             ; 0223DB50 7a56
	ldrsb    r3, [r5, r0]             ; 0223DB52 2b56
	adds     r1, r1, #1               ; 0223DB54 491c
	eors     r2, r3                   ; 0223DB56 5a40
	strb     r2, [r5, r0]             ; 0223DB58 2a54
	cmp      r1, r6                   ; 0223DB5A b142
	blt      .loc_0223DB60            ; 0223DB5C 00db
	movs     r1, #0                   ; 0223DB5E 0021
.loc_0223DB60:
	adds     r0, r0, #1               ; 0223DB60 401c
	cmp      r0, r4                   ; 0223DB62 a042
	blt      .loc_0223DB4E            ; 0223DB64 f3db
.loc_0223DB66:
	pop      {r3, r4, r5, r6, r7, pc} ; 0223DB66 f8bd


WifiSub_0223DB68::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; thumb at 0x0223DB68, 0x24 bytes, class: memcpy
; called from 1 known site(s)
	.thumb
	push     {r4, r5}                 ; 0223DB68 30b4
	lsrs     r3, r2, #0x1f            ; 0223DB6A d30f
	adds     r3, r2, r3               ; 0223DB6C d318
	asrs     r4, r3, #1               ; 0223DB6E 5c10
	movs     r3, #0                   ; 0223DB70 0023
	cmp      r4, #0                   ; 0223DB72 002c
	ble      .loc_0223DB88            ; 0223DB74 08dd
	adds     r5, r1, r4               ; 0223DB76 0d19
.loc_0223DB78:
	ldrsb    r1, [r0, r3]             ; 0223DB78 c156
	ldrb     r2, [r5]                 ; 0223DB7A 2a78
	adds     r3, r3, #1               ; 0223DB7C 5b1c
	eors     r1, r2                   ; 0223DB7E 5140
	strb     r1, [r5]                 ; 0223DB80 2970
	adds     r5, r5, #1               ; 0223DB82 6d1c
	cmp      r3, r4                   ; 0223DB84 a342
	blt      .loc_0223DB78            ; 0223DB86 f7db
.loc_0223DB88:
	pop      {r4, r5}                 ; 0223DB88 30bc
	bx       lr                       ; 0223DB8A 7047


WifiSub_0223DB8C::
; General logic (not yet identified)
; thumb at 0x0223DB8C, 0x30 bytes
; calls: Sub_0223DC80
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223DB8C f8b5
	adds     r6, r1, #0               ; 0223DB8E 0e1c
	adds     r5, r0, #0               ; 0223DB90 051c
	lsrs     r0, r6, #0x1f            ; 0223DB92 f00f
	adds     r0, r6, r0               ; 0223DB94 3018
	asrs     r7, r0, #1               ; 0223DB96 4710
	adds     r4, r2, #0               ; 0223DB98 141c
	adds     r0, r4, #0               ; 0223DB9A 201c
	adds     r1, r5, r7               ; 0223DB9C e919
	adds     r2, r7, #0               ; 0223DB9E 3a1c
	bl       Sub_0223DC80             ; 0223DBA0 00f06ef8
	adds     r0, r4, r7               ; 0223DBA4 e019
	adds     r1, r5, #0               ; 0223DBA6 291c
	adds     r2, r7, #0               ; 0223DBA8 3a1c
	bl       Sub_0223DC80             ; 0223DBAA 00f069f8
	adds     r0, r5, #0               ; 0223DBAE 281c
	adds     r1, r4, #0               ; 0223DBB0 211c
	adds     r2, r6, #0               ; 0223DBB2 321c
	bl       Sub_0223DC80             ; 0223DBB4 00f064f8
	pop      {r3, r4, r5, r6, r7, pc} ; 0223DBB8 f8bd
	.hword   0x0000              ; 0223DBBA


Sub_0223DBBC::
; Leaf function (calls nothing)
; thumb at 0x0223DBBC, 0x18 bytes
; called from 0 known site(s)
	.thumb
	push     {r3, lr}                 ; 0223DBBC 08b5
	cmp      r1, #0                   ; 0223DBBE 0029
	ble      .loc_0223DBCC            ; 0223DBC0 04dd
	adds     r0, r1, #0               ; 0223DBC2 081c
	ldr      r1, [pc, #8]             ; 0223DBC4 0249
	ldr      r1, [r1]                 ; 0223DBC6 0968
	blx      r1                       ; 0223DBC8 8847
	pop      {r3, pc}                 ; 0223DBCA 08bd
.loc_0223DBCC:
	movs     r0, #0                   ; 0223DBCC 0020
	pop      {r3, pc}                 ; 0223DBCE 08bd
	.word    0x02262820          ; 0223DBD0


Sub_0223DBD4::
; Leaf function (calls nothing)
; thumb at 0x0223DBD4, 0x10 bytes
; called from 0 known site(s)
	.thumb
	push     {r3, lr}                 ; 0223DBD4 08b5
	adds     r0, r1, #0               ; 0223DBD6 081c
	ldr      r1, [pc, #4]             ; 0223DBD8 0149
	ldr      r1, [r1]                 ; 0223DBDA 0968
	blx      r1                       ; 0223DBDC 8847
	pop      {r3, pc}                 ; 0223DBDE 08bd
	.word    0x0226282C          ; 0223DBE0


Sub_0223DBE4::
; Contains a loop
; thumb at 0x0223DBE4, 0x58 bytes
; calls: Sub_0223DD34
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, lr}         ; 0223DBE4 38b5
	adds     r5, r1, #0               ; 0223DBE6 0d1c
	adds     r4, r2, #0               ; 0223DBE8 141c
	bl       Sub_0223DD34             ; 0223DBEA 00f0a3f8
	; ptr 0x022604C4
	ldr      r1, [pc, #0x40]          ; 0223DBEE 1049
	str      r0, [r1, #0x18]          ; 0223DBF0 8861
	adds     r0, r5, #0               ; 0223DBF2 281c
	bl       Sub_0223DD34             ; 0223DBF4 00f09ef8
	; ptr 0x022604C4
	ldr      r1, [pc, #0x34]          ; 0223DBF8 0d49
	str      r0, [r1, #0x1c]          ; 0223DBFA c861
	adds     r0, r4, #0               ; 0223DBFC 201c
	bl       Sub_0223DD34             ; 0223DBFE 00f099f8
	; ptr 0x022604C4
	ldr      r1, [pc, #0x2c]          ; 0223DC02 0b49
	str      r0, [r1, #0x20]          ; 0223DC04 0862
	; ptr 0x022604CC
	ldr      r0, [pc, #0x2c]          ; 0223DC06 0b48
	blx      Sub_02073AC0             ; 0223DC08 35f65aef
	cmp      r0, #0                   ; 0223DC0C 0028
	bge      .loc_0223DC16            ; 0223DC0E 02da
	movs     r0, #0                   ; 0223DC10 0020
	mvns     r0, r0                   ; 0223DC12 c043
	pop      {r3, r4, r5, pc}         ; 0223DC14 38bd
.loc_0223DC16:
	ldr      r5, [pc, #0x20]          ; 0223DC16 084d
	ldr      r0, [r5]                 ; 0223DC18 2868
	cmp      r0, #0                   ; 0223DC1A 0028
	bne      .loc_0223DC2C            ; 0223DC1C 06d1
	movs     r4, #0x64                ; 0223DC1E 6424
.loc_0223DC20:
	adds     r0, r4, #0               ; 0223DC20 201c
	blx      Sub_02005934             ; 0223DC22 c7f588ee
	ldr      r0, [r5]                 ; 0223DC26 2868
	cmp      r0, #0                   ; 0223DC28 0028
	beq      .loc_0223DC20            ; 0223DC2A f9d0
.loc_0223DC2C:
	movs     r0, #0                   ; 0223DC2C 0020
	pop      {r3, r4, r5, pc}         ; 0223DC2E 38bd
	.word    0x022604C4          ; 0223DC30
	.word    0x022604CC          ; 0223DC34
	.word    0x02164FD8          ; 0223DC38


Sub_0223DC3C::
; General logic (not yet identified)
; thumb at 0x0223DC3C, 0x24 bytes
; calls: Sub_0223E090
; called from 1 known site(s)
	.thumb
	push     {r3, lr}                 ; 0223DC3C 08b5
	blx      Thunk_02073C54           ; 0223DC3E 36f60ae8
	cmp      r0, #0                   ; 0223DC42 0028
	bge      .loc_0223DC4C            ; 0223DC44 02da
	movs     r0, #0                   ; 0223DC46 0020
	mvns     r0, r0                   ; 0223DC48 c043
	pop      {r3, pc}                 ; 0223DC4A 08bd
.loc_0223DC4C:
	bl       Sub_0223E090             ; 0223DC4C 00f020fa
	cmp      r0, #0                   ; 0223DC50 0028
	beq      .loc_0223DC58            ; 0223DC52 01d0
	movs     r0, #1                   ; 0223DC54 0120
	b        .loc_0223DC5A            ; 0223DC56 00e0
.loc_0223DC58:
	movs     r0, #0                   ; 0223DC58 0020
.loc_0223DC5A:
	rsbs     r0, r0, #0               ; 0223DC5A 4042
	pop      {r3, pc}                 ; 0223DC5C 08bd
	.hword   0x0000              ; 0223DC5E


WifiSub_0223DC60::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; thumb at 0x0223DC60, 0x20 bytes, class: memcpy
; called from 3 known site(s)
	.thumb
	push     {r3, r4}                 ; 0223DC60 18b4
	movs     r3, #0                   ; 0223DC62 0023
	b        .loc_0223DC6A            ; 0223DC64 01e0
.loc_0223DC66:
	adds     r0, r0, #1               ; 0223DC66 401c
	adds     r1, r1, #1               ; 0223DC68 491c
.loc_0223DC6A:
	adds     r4, r2, #0               ; 0223DC6A 141c
	subs     r2, r2, #1               ; 0223DC6C 521e
	cmp      r4, #0                   ; 0223DC6E 002c
	ble      .loc_0223DC7A            ; 0223DC70 03dd
	ldrb     r4, [r0]                 ; 0223DC72 0478
	ldrb     r3, [r1]                 ; 0223DC74 0b78
	subs     r3, r4, r3               ; 0223DC76 e31a
	beq      .loc_0223DC66            ; 0223DC78 f5d0
.loc_0223DC7A:
	adds     r0, r3, #0               ; 0223DC7A 181c
	pop      {r3, r4}                 ; 0223DC7C 18bc
	bx       lr                       ; 0223DC7E 7047


Sub_0223DC80::
; Leaf function (calls nothing)
; thumb at 0x0223DC80, 0x10 bytes
; called from 17 known site(s)
	.thumb
	adds     r3, r0, #0               ; 0223DC80 031c
	adds     r0, r1, #0               ; 0223DC82 081c
	adds     r1, r3, #0               ; 0223DC84 191c
	; func pointer
	ldr      r3, [pc, #4]             ; 0223DC86 014b
	bx       r3                       ; 0223DC88 1847
	.hword   0x46C0              ; 0223DC8A
	.word    0x02008100          ; 0223DC8C


Sub_0223DC90::
; Leaf function (calls nothing)
; thumb at 0x0223DC90, 0xC bytes
; called from 10 known site(s)
	.thumb
	; func pointer
	ldr      r3, [pc, #4]             ; 0223DC90 014b
	lsls     r1, r1, #0x18            ; 0223DC92 0906
	lsrs     r1, r1, #0x18            ; 0223DC94 090e
	bx       r3                       ; 0223DC96 1847
	.word    0x02007F88          ; 0223DC98


Sub_0223DC9C::
; Leaf function (calls nothing)
; thumb at 0x0223DC9C, 0x14 bytes
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, lr}         ; 0223DC9C 38b5
	ldr      r4, [sp, #0x14]          ; 0223DC9E 059c
	ldr      r5, [r4]                 ; 0223DCA0 2568
	ldr      r4, [sp, #0x10]          ; 0223DCA2 049c
	strb     r5, [r4]                 ; 0223DCA4 2570
	str      r4, [sp]                 ; 0223DCA6 0094
	blx      Sub_020736C4             ; 0223DCA8 35f60ced
	pop      {r3, r4, r5, pc}         ; 0223DCAC 38bd
	.hword   0x0000              ; 0223DCAE


Sub_0223DCB0::
; Leaf function (calls nothing)
; thumb at 0x0223DCB0, 0x54 bytes
; called from 1 known site(s)
	.thumb
	push     {r4, r5, r6, lr}         ; 0223DCB0 70b5
	sub      sp, #8                   ; 0223DCB2 82b0
	ldr      r2, [r1]                 ; 0223DCB4 0a68
	ldr      r0, [r1, #4]             ; 0223DCB6 4868
	ldr      r5, [sp, #0x18]          ; 0223DCB8 069d
	str      r2, [sp]                 ; 0223DCBA 0092
	str      r0, [sp, #4]             ; 0223DCBC 0190
	ldr      r0, [r5]                 ; 0223DCBE 2868
	movs     r4, #0                   ; 0223DCC0 0024
	ldr      r2, [pc, #0x3c]          ; 0223DCC2 0f4a
	asrs     r1, r0, #0x1f            ; 0223DCC4 c117
	adds     r3, r4, #0               ; 0223DCC6 231c
	blx      Sub_02023F48             ; 0223DCC8 e6f53ee9
	lsrs     r3, r0, #6               ; 0223DCCC 8309
	lsls     r2, r1, #0x1a            ; 0223DCCE 8a06
	orrs     r3, r2                   ; 0223DCD0 1343
	lsrs     r0, r1, #6               ; 0223DCD2 8809
	adds     r6, r4, r3               ; 0223DCD4 e618
	adcs     r4, r0                   ; 0223DCD6 4441
	ldr      r0, [r5, #4]             ; 0223DCD8 6868
	ldr      r2, [pc, #0x24]          ; 0223DCDA 094a
	asrs     r1, r0, #0x1f            ; 0223DCDC c117
	movs     r3, #0                   ; 0223DCDE 0023
	blx      Sub_02023F48             ; 0223DCE0 e6f532e9
	lsrs     r3, r0, #6               ; 0223DCE4 8309
	lsls     r2, r1, #0x1a            ; 0223DCE6 8a06
	orrs     r3, r2                   ; 0223DCE8 1343
	lsrs     r0, r1, #6               ; 0223DCEA 8809
	adds     r2, r6, r3               ; 0223DCEC f218
	adcs     r4, r0                   ; 0223DCEE 4441
	add      r0, sp, #0               ; 0223DCF0 00a8
	movs     r1, #1                   ; 0223DCF2 0121
	adds     r3, r4, #0               ; 0223DCF4 231c
	blx      Sub_02073D90             ; 0223DCF6 36f64ce8
	add      sp, #8                   ; 0223DCFA 02b0
	pop      {r4, r5, r6, pc}         ; 0223DCFC 70bd
	.hword   0x46C0              ; 0223DCFE
	.word    0x01FF6210          ; 0223DD00


WifiSub_0223DD04::
; Leaf function (calls nothing)
; thumb at 0x0223DD04, 0x10 bytes
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, lr}         ; 0223DD04 38b5
	ldr      r5, [sp, #0x14]          ; 0223DD06 059d
	ldr      r4, [sp, #0x10]          ; 0223DD08 049c
	strb     r5, [r4]                 ; 0223DD0A 2570
	str      r4, [sp]                 ; 0223DD0C 0094
	blx      Sub_02073778             ; 0223DD0E 35f634ed
	pop      {r3, r4, r5, pc}         ; 0223DD12 38bd


Thunk_0223DD14::
; Thunk/veneer: forwards control to another routine
; thumb at 0x0223DD14, 0x4 bytes
; called from 1 known site(s)
	.thumb
	bx       lr                       ; 0223DD14 7047
	.hword   0x0000              ; 0223DD16


Thunk_0223DD18::
; Thunk/veneer: forwards control to another routine
; thumb at 0x0223DD18, 0x8 bytes
; called from 1 known site(s)
	.thumb
	; func pointer
	ldr      r3, [pc, #0]             ; 0223DD18 004b
	bx       r3                       ; 0223DD1A 1847
	.word    0x020735EC          ; 0223DD1C


Thunk_0223DD20::
; Thunk/veneer: forwards control to another routine
; thumb at 0x0223DD20, 0xC bytes
; called from 1 known site(s)
	.thumb
	; func pointer
	ldr      r3, [pc, #4]             ; 0223DD20 014b
	strb     r2, [r1]                 ; 0223DD22 0a70
	bx       r3                       ; 0223DD24 1847
	.hword   0x46C0              ; 0223DD26
	.word    0x02073618          ; 0223DD28


Thunk_0223DD2C::
; Thunk/veneer: forwards control to another routine
; thumb at 0x0223DD2C, 0x8 bytes
; called from 2 known site(s)
	.thumb
	; func pointer
	ldr      r3, [pc, #0]             ; 0223DD2C 004b
	bx       r3                       ; 0223DD2E 1847
	.word    0x02073808          ; 0223DD30


Sub_0223DD34::
; Leaf function (calls nothing)
; thumb at 0x0223DD34, 0x28 bytes
; called from 5 known site(s)
	.thumb
	push     {r4, r5}                 ; 0223DD34 30b4
	movs     r3, #0xff                ; 0223DD36 ff23
	lsls     r1, r0, #0x18            ; 0223DD38 0106
	lsls     r3, r3, #0x18            ; 0223DD3A 1b06
	adds     r2, r1, #0               ; 0223DD3C 0a1c
	lsls     r4, r0, #8               ; 0223DD3E 0402
	lsrs     r1, r3, #8               ; 0223DD40 190a
	ands     r1, r4                   ; 0223DD42 2140
	lsrs     r4, r0, #0x18            ; 0223DD44 040e
	lsls     r4, r4, #0x18            ; 0223DD46 2406
	lsrs     r5, r4, #0x18            ; 0223DD48 250e
	lsrs     r4, r0, #8               ; 0223DD4A 040a
	lsrs     r0, r3, #0x10            ; 0223DD4C 180c
	ands     r0, r4                   ; 0223DD4E 2040
	orrs     r0, r5                   ; 0223DD50 2843
	ands     r2, r3                   ; 0223DD52 1a40
	orrs     r0, r1                   ; 0223DD54 0843
	orrs     r0, r2                   ; 0223DD56 1043
	pop      {r4, r5}                 ; 0223DD58 30bc
	bx       lr                       ; 0223DD5A 7047


Sub_0223DD5C::
; Leaf function (calls nothing)
; thumb at 0x0223DD5C, 0x18 bytes
; called from 9 known site(s)
	.thumb
	asrs     r1, r0, #8               ; 0223DD5C 0112
	lsls     r1, r1, #0x18            ; 0223DD5E 0906
	lsrs     r2, r1, #0x18            ; 0223DD60 0a0e
	lsls     r1, r0, #8               ; 0223DD62 0102
	movs     r0, #0xff                ; 0223DD64 ff20
	lsls     r0, r0, #8               ; 0223DD66 0002
	ands     r0, r1                   ; 0223DD68 0840
	orrs     r0, r2                   ; 0223DD6A 1043
	lsls     r0, r0, #0x10            ; 0223DD6C 0004
	lsrs     r0, r0, #0x10            ; 0223DD6E 000c
	bx       lr                       ; 0223DD70 7047
	.hword   0x0000              ; 0223DD72


Sub_0223DD74::
; Leaf function (calls nothing)
; thumb at 0x0223DD74, 0x28 bytes
; called from 4 known site(s)
	.thumb
	push     {r4, r5}                 ; 0223DD74 30b4
	movs     r3, #0xff                ; 0223DD76 ff23
	lsls     r1, r0, #0x18            ; 0223DD78 0106
	lsls     r3, r3, #0x18            ; 0223DD7A 1b06
	adds     r2, r1, #0               ; 0223DD7C 0a1c
	lsls     r4, r0, #8               ; 0223DD7E 0402
	lsrs     r1, r3, #8               ; 0223DD80 190a
	ands     r1, r4                   ; 0223DD82 2140
	lsrs     r4, r0, #0x18            ; 0223DD84 040e
	lsls     r4, r4, #0x18            ; 0223DD86 2406
	lsrs     r5, r4, #0x18            ; 0223DD88 250e
	lsrs     r4, r0, #8               ; 0223DD8A 040a
	lsrs     r0, r3, #0x10            ; 0223DD8C 180c
	ands     r0, r4                   ; 0223DD8E 2040
	orrs     r0, r5                   ; 0223DD90 2843
	ands     r2, r3                   ; 0223DD92 1a40
	orrs     r0, r1                   ; 0223DD94 0843
	orrs     r0, r2                   ; 0223DD96 1043
	pop      {r4, r5}                 ; 0223DD98 30bc
	bx       lr                       ; 0223DD9A 7047


Bswap16::
; Leaf function (calls nothing)
; thumb at 0x0223DD9C, 0x18 bytes
; called from 12 known site(s)
	.thumb
	asrs     r1, r0, #8               ; 0223DD9C 0112
	lsls     r1, r1, #0x18            ; 0223DD9E 0906
	lsrs     r2, r1, #0x18            ; 0223DDA0 0a0e
	lsls     r1, r0, #8               ; 0223DDA2 0102
	movs     r0, #0xff                ; 0223DDA4 ff20
	lsls     r0, r0, #8               ; 0223DDA6 0002
	ands     r0, r1                   ; 0223DDA8 0840
	orrs     r0, r2                   ; 0223DDAA 1043
	lsls     r0, r0, #0x10            ; 0223DDAC 0004
	lsrs     r0, r0, #0x10            ; 0223DDAE 000c
	bx       lr                       ; 0223DDB0 7047
	.hword   0x0000              ; 0223DDB2


Strlen_0223DDB4::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; thumb at 0x0223DDB4, 0x14 bytes, class: strlen
; called from 6 known site(s)
	.thumb
	movs     r2, #0                   ; 0223DDB4 0022
	ldrsb    r1, [r0, r2]             ; 0223DDB6 8156
	cmp      r1, #0                   ; 0223DDB8 0029
	beq      .loc_0223DDC4            ; 0223DDBA 03d0
.loc_0223DDBC:
	adds     r2, r2, #1               ; 0223DDBC 521c
	ldrsb    r1, [r0, r2]             ; 0223DDBE 8156
	cmp      r1, #0                   ; 0223DDC0 0029
	bne      .loc_0223DDBC            ; 0223DDC2 fbd1
.loc_0223DDC4:
	adds     r0, r2, #0               ; 0223DDC4 101c
	bx       lr                       ; 0223DDC6 7047


Sub_0223DDC8::
; Uses multiply instructions
; thumb at 0x0223DDC8, 0x70 bytes
; calls: Sub_0223DC90
; called from 2 known site(s)
	.thumb
	push     {r3, r4, lr}             ; 0223DDC8 18b5
	sub      sp, #0xc                 ; 0223DDCA 83b0
	ldr      r0, [pc, #0x58]          ; 0223DDCC 1648
	ldr      r0, [r0, #8]             ; 0223DDCE 8068
	cmp      r0, #0                   ; 0223DDD0 0028
	bne      .loc_0223DE0A            ; 0223DDD2 1ad1
	movs     r4, #0                   ; 0223DDD4 0024
	add      r0, sp, #0               ; 0223DDD6 00a8
	adds     r1, r4, #0               ; 0223DDD8 211c
	movs     r2, #0xc                 ; 0223DDDA 0c22
	bl       Sub_0223DC90             ; 0223DDDC fff758ff
	add      r0, sp, #0               ; 0223DDE0 00a8
	blx      Sub_0200F054             ; 0223DDE2 d1f538e9
	cmp      r0, #0                   ; 0223DDE6 0028
	bne      .loc_0223DDFA            ; 0223DDE8 07d1
	ldr      r0, [sp]                 ; 0223DDEA 0098
	lsls     r0, r0, #0xa             ; 0223DDEC 8002
	adds     r1, r4, r0               ; 0223DDEE 2118
	ldr      r0, [sp, #4]             ; 0223DDF0 0198
	lsls     r0, r0, #3               ; 0223DDF2 c000
	adds     r1, r1, r0               ; 0223DDF4 0918
	ldr      r0, [sp, #8]             ; 0223DDF6 0298
	adds     r4, r1, r0               ; 0223DDF8 0c18
.loc_0223DDFA:
	ldr      r0, [pc, #0x2c]          ; 0223DDFA 0b48
	ldr      r1, [pc, #0x2c]          ; 0223DDFC 0b49
	str      r4, [r0, #0x18]          ; 0223DDFE 8461
	str      r1, [r0, #0x1c]          ; 0223DE00 c161
	ldr      r1, [pc, #0x2c]          ; 0223DE02 0b49
	str      r1, [r0, #0x20]          ; 0223DE04 0162
	movs     r1, #1                   ; 0223DE06 0121
	str      r1, [r0, #8]             ; 0223DE08 8160
.loc_0223DE0A:
	ldr      r0, [pc, #0x1c]          ; 0223DE0A 0748
	ldr      r2, [r0, #0x1c]          ; 0223DE0C c269
	ldr      r1, [r0, #0x18]          ; 0223DE0E 8169
	ldr      r3, [r0, #0x20]          ; 0223DE10 036a
	muls     r1, r2, r1               ; 0223DE12 5143
	adds     r1, r3, r1               ; 0223DE14 5918
	str      r1, [r0, #0x18]          ; 0223DE16 8161
	ldr      r0, [pc, #0x18]          ; 0223DE18 0648
	lsrs     r1, r1, #0x10            ; 0223DE1A 090c
	muls     r0, r1, r0               ; 0223DE1C 4843
	lsrs     r0, r0, #0x10            ; 0223DE1E 000c
	lsls     r0, r0, #0x10            ; 0223DE20 0004
	lsrs     r0, r0, #0x10            ; 0223DE22 000c
	add      sp, #0xc                 ; 0223DE24 03b0
	pop      {r3, r4, pc}             ; 0223DE26 18bd
	.word    0x02261A40          ; 0223DE28
	.word    0x5D588B65          ; 0223DE2C
	.word    0x00269EC3          ; 0223DE30
	.word    0x00007FFF          ; 0223DE34


Sub_0223DE38::
; Leaf function (calls nothing)
; thumb at 0x0223DE38, 0xC bytes
; called from 1 known site(s)
	.thumb
	movs     r1, #0                   ; 0223DE38 0021
	str      r1, [r0]                 ; 0223DE3A 0160
	strh     r1, [r0, #4]             ; 0223DE3C 8180
	strh     r1, [r0, #6]             ; 0223DE3E c180
	bx       lr                       ; 0223DE40 7047
	.hword   0x0000              ; 0223DE42


Sub_0223DE44::
; Leaf function (calls nothing)
; thumb at 0x0223DE44, 0x8 bytes
; called from 1 known site(s)
	.thumb
	str      r0, [r1]                 ; 0223DE44 0860
	movs     r0, #1                   ; 0223DE46 0120
	strh     r0, [r1, #4]             ; 0223DE48 8880
	bx       lr                       ; 0223DE4A 7047


Sub_0223DE4C::
; Leaf function (calls nothing)
; Contains a loop
; thumb at 0x0223DE4C, 0x8C bytes
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223DE4C f8b5
	adds     r5, r0, #0               ; 0223DE4E 051c
	ldrh     r0, [r5, #0xa]           ; 0223DE50 6889
	adds     r4, r1, #0               ; 0223DE52 0c1c
	adds     r1, r4, #4               ; 0223DE54 211d
	str      r0, [r4]                 ; 0223DE56 2060
	adds     r0, r5, #0               ; 0223DE58 281c
	adds     r0, #0xc                 ; 0223DE5A 0c30
	movs     r2, #0x20                ; 0223DE5C 2022
	blx      Memcpy_02007EA8          ; 0223DE5E caf524e8
	ldrh     r0, [r5, #0x36]          ; 0223DE62 e88e
	adds     r1, r4, #0               ; 0223DE64 211c
	adds     r1, #0x30                ; 0223DE66 3031
	str      r0, [r4, #0x24]          ; 0223DE68 6062
	adds     r0, r5, #4               ; 0223DE6A 281d
	movs     r2, #6                   ; 0223DE6C 0622
	blx      Memcpy_02007EA8          ; 0223DE6E caf51ce8
	movs     r1, #0                   ; 0223DE72 0021
	; ptr 0x02260538
	ldr      r2, [pc, #0x5c]          ; 0223DE74 174a
	adds     r0, r1, #0               ; 0223DE76 081c
	movs     r6, #0x80                ; 0223DE78 8026
.loc_0223DE7A:
	ldrh     r7, [r5, #0x30]          ; 0223DE7A 2f8e
	ldrh     r3, [r2]                 ; 0223DE7C 1388
	tst      r3, r7                   ; 0223DE7E 3b42
	beq      .loc_0223DEA4            ; 0223DE80 10d0
	ldrb     r7, [r2, #2]             ; 0223DE82 9778
	adds     r3, r4, r1               ; 0223DE84 6318
	adds     r3, #0x3c                ; 0223DE86 3c33
	strb     r7, [r3]                 ; 0223DE88 1f70
	ldrh     r7, [r5, #0x2e]          ; 0223DE8A ef8d
	ldrh     r3, [r2]                 ; 0223DE8C 1388
	tst      r3, r7                   ; 0223DE8E 3b42
	beq      .loc_0223DEA2            ; 0223DE90 07d0
	adds     r3, r4, r1               ; 0223DE92 6318
	adds     r3, #0x3c                ; 0223DE94 3c33
	ldrb     r3, [r3]                 ; 0223DE96 1b78
	adds     r7, r3, #0               ; 0223DE98 1f1c
	adds     r3, r4, r1               ; 0223DE9A 6318
	orrs     r7, r6                   ; 0223DE9C 3743
	adds     r3, #0x3c                ; 0223DE9E 3c33
	strb     r7, [r3]                 ; 0223DEA0 1f70
.loc_0223DEA2:
	adds     r1, r1, #1               ; 0223DEA2 491c
.loc_0223DEA4:
	adds     r0, r0, #1               ; 0223DEA4 401c
	adds     r2, r2, #4               ; 0223DEA6 121d
	cmp      r0, #0xc                 ; 0223DEA8 0c28
	blt      .loc_0223DE7A            ; 0223DEAA e6db
	str      r1, [r4, #0x38]          ; 0223DEAC a163
	ldrh     r0, [r5, #0x32]          ; 0223DEAE 688e
	str      r0, [r4, #0x4c]          ; 0223DEB0 e064
	ldrh     r1, [r5, #0x2c]          ; 0223DEB2 a98d
	movs     r0, #3                   ; 0223DEB4 0320
	ands     r0, r1                   ; 0223DEB6 0840
	cmp      r0, #1                   ; 0223DEB8 0128
	bne      .loc_0223DEC2            ; 0223DEBA 02d1
	movs     r0, #1                   ; 0223DEBC 0120
	str      r0, [r4, #0x50]          ; 0223DEBE 2065
	pop      {r3, r4, r5, r6, r7, pc} ; 0223DEC0 f8bd
.loc_0223DEC2:
	cmp      r0, #2                   ; 0223DEC2 0228
	bne      .loc_0223DECC            ; 0223DEC4 02d1
	movs     r0, #2                   ; 0223DEC6 0220
	str      r0, [r4, #0x50]          ; 0223DEC8 2065
	pop      {r3, r4, r5, r6, r7, pc} ; 0223DECA f8bd
.loc_0223DECC:
	movs     r0, #0                   ; 0223DECC 0020
	str      r0, [r4, #0x50]          ; 0223DECE 2065
	pop      {r3, r4, r5, r6, r7, pc} ; 0223DED0 f8bd
	.hword   0x46C0              ; 0223DED2
	.word    0x02260538          ; 0223DED4


Sub_0223DED8::
; Leaf function (calls nothing)
; thumb at 0x0223DED8, 0x24 bytes
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, lr}         ; 0223DED8 38b5
	adds     r5, r0, #0               ; 0223DEDA 051c
	adds     r4, r1, #0               ; 0223DEDC 0c1c
	movs     r0, #0                   ; 0223DEDE 0020
	adds     r1, #0xc                 ; 0223DEE0 0c31
	movs     r2, #0x20                ; 0223DEE2 2022
	blx      Memset_02007E90          ; 0223DEE4 c9f5d4ef
	ldr      r0, [r5]                 ; 0223DEE8 2868
	adds     r1, r4, #0               ; 0223DEEA 211c
	strh     r0, [r4, #0xa]           ; 0223DEEC 6081
	ldrh     r2, [r4, #0xa]           ; 0223DEEE 6289
	adds     r0, r5, #4               ; 0223DEF0 281d
	adds     r1, #0xc                 ; 0223DEF2 0c31
	blx      MiCpuCopy8               ; 0223DEF4 caf504e9
	pop      {r3, r4, r5, pc}         ; 0223DEF8 38bd
	.hword   0x0000              ; 0223DEFA


Sub_0223DEFC::
; Leaf function (calls nothing)
; thumb at 0x0223DEFC, 0x38 bytes
; called from 1 known site(s)
	.thumb
	adds     r3, r0, #0               ; 0223DEFC 031c
	adds     r0, r1, #0               ; 0223DEFE 081c
	str      r2, [r3]                 ; 0223DF00 1a60
	adds     r1, r3, #4               ; 0223DF02 191d
	; func pointer
	ldr      r3, [pc, #0]             ; 0223DF04 004b
	bx       r3                       ; 0223DF06 1847
	; func pointer -> Sub_0223DE4C
	.word    0x0223DE4D          ; 0223DF08
	.word    0x1C014B02          ; 0223DF0C
	.word    0x22004802          ; 0223DF10
	.word    0x46C04718          ; 0223DF14
	.word    0x02005C20          ; 0223DF18
	.word    0x02262840          ; 0223DF1C
	.word    0x1C014B02          ; 0223DF20
	.word    0x22004802          ; 0223DF24
	.word    0x46C04718          ; 0223DF28
	.word    0x02005C20          ; 0223DF2C
	.word    0x02262840          ; 0223DF30


WifiSub_0223DF34::
; Contains a loop
; thumb at 0x0223DF34, 0xC4 bytes
; calls: WifiSub_0223E9D0
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223DF34 f8b5
	adds     r5, r0, #0               ; 0223DF36 051c
	adds     r6, r1, #0               ; 0223DF38 0e1c
	ldr      r0, [pc, #0xa8]          ; 0223DF3A 2a48
	ldr      r1, [pc, #0xa8]          ; 0223DF3C 2a49
	movs     r2, #4                   ; 0223DF3E 0422
	movs     r4, #1                   ; 0223DF40 0124
	blx      Sub_02005BF8             ; 0223DF42 c7f55aee
	cmp      r5, #0                   ; 0223DF46 002d
	beq      .loc_0223DF4E            ; 0223DF48 01d0
	cmp      r6, #0                   ; 0223DF4A 002e
	bne      .loc_0223DF54            ; 0223DF4C 02d1
.loc_0223DF4E:
	movs     r0, #0                   ; 0223DF4E 0020
	mvns     r0, r0                   ; 0223DF50 c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223DF52 f8bd
.loc_0223DF54:
	blx      OsDisableIrq             ; 0223DF54 c9f5cee9
	ldr      r1, [pc, #0x90]          ; 0223DF58 2449
	str      r5, [r1]                 ; 0223DF5A 0d60
	str      r6, [r1, #0xc]           ; 0223DF5C ce60
	blx      OsRestoreIrq             ; 0223DF5E c9f5d4e9
	ldr      r1, [pc, #0x88]          ; 0223DF62 2249
	ldr      r0, [pc, #0x88]          ; 0223DF64 2248
	ldr      r1, [r1]                 ; 0223DF66 0968
	blx      r1                       ; 0223DF68 8847
	adds     r1, r0, #0               ; 0223DF6A 011c
	ldr      r0, [pc, #0x7c]          ; 0223DF6C 1f48
	str      r1, [r0, #8]             ; 0223DF6E 8160
	bne      .loc_0223DF76            ; 0223DF70 01d1
	subs     r0, r4, #2               ; 0223DF72 a01e
	pop      {r3, r4, r5, r6, r7, pc} ; 0223DF74 f8bd
.loc_0223DF76:
	; ptr 0x0223DF0D
	ldr      r0, [pc, #0x7c]          ; 0223DF76 1f48
	ldr      r2, [pc, #0x74]          ; 0223DF78 1d4a
	bl       WifiSub_0223E9D0         ; 0223DF7A 00f029fd
	cmp      r0, #0                   ; 0223DF7E 0028
	bne      .loc_0223DF84            ; 0223DF80 00d1
	movs     r4, #0                   ; 0223DF82 0024
.loc_0223DF84:
	cmp      r4, #0                   ; 0223DF84 002c
	beq      .loc_0223DFD4            ; 0223DF86 25d0
	ldr      r5, [pc, #0x58]          ; 0223DF88 164d
	add      r6, sp, #0               ; 0223DF8A 00ae
	movs     r7, #1                   ; 0223DF8C 0127
.loc_0223DF8E:
	adds     r0, r5, #0               ; 0223DF8E 281c
	adds     r1, r6, #0               ; 0223DF90 311c
	adds     r2, r7, #0               ; 0223DF92 3a1c
	blx      Sub_02005CB4             ; 0223DF94 c7f58eee
	ldr      r0, [sp]                 ; 0223DF98 0098
	cmp      r0, #0xf                 ; 0223DF9A 0f28
	bhi      .loc_0223DFCE            ; 0223DF9C 17d8
	adds     r0, r0, r0               ; 0223DF9E 0018
	add      r0, pc                   ; 0223DFA0 7844
	ldrh     r0, [r0, #6]             ; 0223DFA2 c088
	lsls     r0, r0, #0x10            ; 0223DFA4 0004
	asrs     r0, r0, #0x10            ; 0223DFA6 0014
	add      pc, r0                   ; 0223DFA8 8744
	.hword   0x0022              ; 0223DFAA
	.word    0x00220022          ; 0223DFAC
	.word    0x00240022          ; 0223DFB0
	.word    0x001E0024          ; 0223DFB4
	.word    0x00220022          ; 0223DFB8
	.word    0x00220022          ; 0223DFBC
	.word    0x00220022          ; 0223DFC0
	.word    0x00220022          ; 0223DFC4
	.hword   0x0022              ; 0223DFC8
.loc_0223DFCA:
	movs     r0, #0                   ; 0223DFCA 0020
	pop      {r3, r4, r5, r6, r7, pc} ; 0223DFCC f8bd
.loc_0223DFCE:
	movs     r4, #0                   ; 0223DFCE 0024
.loc_0223DFD0:
	cmp      r4, #0                   ; 0223DFD0 002c
	bne      .loc_0223DF8E            ; 0223DFD2 dcd1
.loc_0223DFD4:
	ldr      r1, [pc, #0x14]          ; 0223DFD4 0549
	ldr      r0, [r1, #8]             ; 0223DFD6 8868
	ldr      r1, [r1, #0xc]           ; 0223DFD8 c968
	blx      r1                       ; 0223DFDA 8847
	movs     r0, #0                   ; 0223DFDC 0020
	mvns     r0, r0                   ; 0223DFDE c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223DFE0 f8bd
	.hword   0x46C0              ; 0223DFE2
	.word    0x02262840          ; 0223DFE4
	.word    0x02262830          ; 0223DFE8
	.word    0x02262820          ; 0223DFEC
	.word    0x00005890          ; 0223DFF0
	.word    0x0223DF0D          ; 0223DFF4


Sub_0223DFF8::
; Contains a loop
; thumb at 0x0223DFF8, 0x98 bytes
; calls: Sub_0223E8F4
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223DFF8 f8b5
	ldr      r0, [pc, #0x8c]          ; 0223DFFA 2348
	movs     r4, #1                   ; 0223DFFC 0124
	ldr      r0, [r0, #0xc]           ; 0223DFFE c068
	subs     r5, r4, #2               ; 0223E000 a51e
	cmp      r0, #0                   ; 0223E002 0028
	bne      .loc_0223E00A            ; 0223E004 01d1
	adds     r0, r5, #0               ; 0223E006 281c
	pop      {r3, r4, r5, r6, r7, pc} ; 0223E008 f8bd
.loc_0223E00A:
	bl       Sub_0223E8F4             ; 0223E00A 00f073fc
	cmp      r0, #0                   ; 0223E00E 0028
	bne      .loc_0223E016            ; 0223E010 01d1
	subs     r0, r4, #2               ; 0223E012 a01e
	pop      {r3, r4, r5, r6, r7, pc} ; 0223E014 f8bd
.loc_0223E016:
	ldr      r7, [pc, #0x74]          ; 0223E016 1d4f
	ldr      r6, [pc, #0x6c]          ; 0223E018 1b4e
.loc_0223E01A:
	adds     r0, r7, #0               ; 0223E01A 381c
	add      r1, sp, #0               ; 0223E01C 00a9
	movs     r2, #1                   ; 0223E01E 0122
	blx      Sub_02005CB4             ; 0223E020 c7f548ee
	ldr      r0, [sp]                 ; 0223E024 0098
	cmp      r0, #0x14                ; 0223E026 1428
	bhi      .loc_0223E06C            ; 0223E028 20d8
	adds     r0, r0, r0               ; 0223E02A 0018
	add      r0, pc                   ; 0223E02C 7844
	ldrh     r0, [r0, #6]             ; 0223E02E c088
	lsls     r0, r0, #0x10            ; 0223E030 0004
	asrs     r0, r0, #0x10            ; 0223E032 0014
	add      pc, r0                   ; 0223E034 8744
	.hword   0x0034              ; 0223E036
	.word    0x00340034          ; 0223E038
	.word    0x00360034          ; 0223E03C
	.word    0x00340036          ; 0223E040
	.word    0x00340034          ; 0223E044
	.word    0x00340034          ; 0223E048
	.word    0x00340034          ; 0223E04C
	.word    0x00340034          ; 0223E050
	.word    0x00340034          ; 0223E054
	.word    0x00340034          ; 0223E058
	.word    0x00280034          ; 0223E05C
.loc_0223E060:
	ldr      r0, [r6, #8]             ; 0223E060 b068
	movs     r4, #0                   ; 0223E062 0024
	ldr      r1, [r6, #0xc]           ; 0223E064 f168
	adds     r5, r4, #0               ; 0223E066 251c
	blx      r1                       ; 0223E068 8847
	b        .loc_0223E06E            ; 0223E06A 00e0
.loc_0223E06C:
	movs     r4, #0                   ; 0223E06C 0024
.loc_0223E06E:
	cmp      r4, #0                   ; 0223E06E 002c
	bne      .loc_0223E01A            ; 0223E070 d3d1
	blx      OsDisableIrq             ; 0223E072 c9f540e9
	ldr      r1, [pc, #0x10]          ; 0223E076 0449
	movs     r2, #0                   ; 0223E078 0022
	str      r2, [r1]                 ; 0223E07A 0a60
	str      r2, [r1, #0xc]           ; 0223E07C ca60
	blx      OsRestoreIrq             ; 0223E07E c9f544e9
	adds     r0, r5, #0               ; 0223E082 281c
	pop      {r3, r4, r5, r6, r7, pc} ; 0223E084 f8bd
	.hword   0x46C0              ; 0223E086
	.word    0x02262820          ; 0223E088
	.word    0x02262840          ; 0223E08C


Sub_0223E090::
; Contains a loop
; thumb at 0x0223E090, 0x38 bytes
; calls: Sub_0223E8BC
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223E090 f8b5
	movs     r5, #0                   ; 0223E092 0025
	mvns     r5, r5                   ; 0223E094 ed43
	bl       Sub_0223E8BC             ; 0223E096 00f011fc
	cmp      r0, #0                   ; 0223E09A 0028
	beq      .loc_0223E0C0            ; 0223E09C 10d0
	ldr      r4, [pc, #0x24]          ; 0223E09E 094c
	add      r6, sp, #0               ; 0223E0A0 00ae
	movs     r7, #1                   ; 0223E0A2 0127
.loc_0223E0A4:
	adds     r0, r4, #0               ; 0223E0A4 201c
	adds     r1, r6, #0               ; 0223E0A6 311c
	adds     r2, r7, #0               ; 0223E0A8 3a1c
	blx      Sub_02005CB4             ; 0223E0AA c7f504ee
	ldr      r0, [sp]                 ; 0223E0AE 0098
	cmp      r0, #0xe                 ; 0223E0B0 0e28
	bne      .loc_0223E0BA            ; 0223E0B2 02d1
	movs     r0, #0                   ; 0223E0B4 0020
	adds     r5, r0, #0               ; 0223E0B6 051c
	b        .loc_0223E0BC            ; 0223E0B8 00e0
.loc_0223E0BA:
	movs     r0, #0                   ; 0223E0BA 0020
.loc_0223E0BC:
	cmp      r0, #0                   ; 0223E0BC 0028
	bne      .loc_0223E0A4            ; 0223E0BE f1d1
.loc_0223E0C0:
	adds     r0, r5, #0               ; 0223E0C0 281c
	pop      {r3, r4, r5, r6, r7, pc} ; 0223E0C2 f8bd
	.word    0x02262840          ; 0223E0C4


Sub_0223E0C8::
; Uses multiply instructions
; Contains a loop
; thumb at 0x0223E0C8, 0x178 bytes
; calls: Sub_0223E790, Memcpy_0223E74C, Sub_0223E880, Sub_0223DE4C
; called from 1 known site(s)
	.thumb
	push     {r4, r5, r6, r7, lr}     ; 0223E0C8 f0b5
	sub      sp, #0x44                ; 0223E0CA 91b0
	str      r0, [sp, #4]             ; 0223E0CC 0190
	movs     r0, #0                   ; 0223E0CE 0020
	mvns     r0, r0                   ; 0223E0D0 c043
	str      r0, [sp, #0x10]          ; 0223E0D2 0490
	movs     r0, #1                   ; 0223E0D4 0120
	str      r0, [sp, #0xc]           ; 0223E0D6 0390
	movs     r6, #0                   ; 0223E0D8 0026
	ldr      r0, [pc, #0x150]         ; 0223E0DA 5448
	adds     r7, r6, #0               ; 0223E0DC 371c
	ldr      r1, [r0]                 ; 0223E0DE 0168
	adds     r5, r6, #0               ; 0223E0E0 351c
	cmp      r1, #0                   ; 0223E0E2 0029
	beq      .loc_0223E0EC            ; 0223E0E4 02d0
	ldr      r0, [r0, #0xc]           ; 0223E0E6 c068
	cmp      r0, #0                   ; 0223E0E8 0028
	bne      .loc_0223E0F4            ; 0223E0EA 03d1
.loc_0223E0EC:
	movs     r0, #0                   ; 0223E0EC 0020
	add      sp, #0x44                ; 0223E0EE 11b0
	mvns     r0, r0                   ; 0223E0F0 c043
	pop      {r4, r5, r6, r7, pc}     ; 0223E0F2 f0bd
.loc_0223E0F4:
	movs     r0, #3                   ; 0223E0F4 0320
	lsls     r0, r0, #0xc             ; 0223E0F6 0003
	blx      r1                       ; 0223E0F8 8847
	adds     r4, r0, #0               ; 0223E0FA 041c
	bne      .loc_0223E104            ; 0223E0FC 02d1
	add      sp, #0x44                ; 0223E0FE 11b0
	subs     r0, r6, #1               ; 0223E100 701e
	pop      {r4, r5, r6, r7, pc}     ; 0223E102 f0bd
.loc_0223E104:
	adds     r0, r6, #0               ; 0223E104 301c
	ldr      r3, [pc, #0x128]         ; 0223E106 4a4b
	adds     r1, r0, #0               ; 0223E108 011c
	adds     r2, r0, #0               ; 0223E10A 021c
	str      r4, [sp, #8]             ; 0223E10C 0294
	bl       Sub_0223E790             ; 0223E10E 00f03ffb
	cmp      r0, #0                   ; 0223E112 0028
	bne      .loc_0223E118            ; 0223E114 00d1
	b        .loc_0223E21C            ; 0223E116 81e0
.loc_0223E118:
	add      r0, sp, #0x18            ; 0223E118 06a8
	blx      Sub_02006BC0             ; 0223E11A c8f552ed
	movs     r0, #0x13                ; 0223E11E 1320
	str      r0, [sp]                 ; 0223E120 0090
	ldr      r1, [pc, #0x110]         ; 0223E122 4449
	; ptr 0x0223DF21
	ldr      r3, [pc, #0x110]         ; 0223E124 444b
	add      r0, sp, #0x18            ; 0223E126 06a8
	adds     r2, r6, #0               ; 0223E128 321c
	blx      Timer_02006CF8           ; 0223E12A c8f5e6ed
.loc_0223E12E:
	ldr      r0, [pc, #0x10c]         ; 0223E12E 4348
	add      r1, sp, #0x14            ; 0223E130 05a9
	movs     r2, #1                   ; 0223E132 0122
	blx      Sub_02005CB4             ; 0223E134 c7f5beed
	ldr      r0, [sp, #0x14]          ; 0223E138 0598
	cmp      r0, #0x13                ; 0223E13A 1328
	bhi      .loc_0223E202            ; 0223E13C 61d8
	adds     r0, r0, r0               ; 0223E13E 0018
	add      r0, pc                   ; 0223E140 7844
	ldrh     r0, [r0, #6]             ; 0223E142 c088
	lsls     r0, r0, #0x10            ; 0223E144 0004
	asrs     r0, r0, #0x10            ; 0223E146 0014
	add      pc, r0                   ; 0223E148 8744
	.hword   0x00B6              ; 0223E14A
	.word    0x00B600B6          ; 0223E14C
	.word    0x006C00B6          ; 0223E150
	.word    0x00B60044          ; 0223E154
	.word    0x006C00B6          ; 0223E158
	.word    0x006600B6          ; 0223E15C
	.word    0x00B600B6          ; 0223E160
	.word    0x00B600B6          ; 0223E164
	.word    0x00B600B6          ; 0223E168
	.word    0x006C00B6          ; 0223E16C
	.hword   0x0026              ; 0223E170
.loc_0223E172:
	cmp      r6, #0                   ; 0223E172 002e
	bne      .loc_0223E1B8            ; 0223E174 20d1
	cmp      r5, #0                   ; 0223E176 002d
	beq      .loc_0223E184            ; 0223E178 04d0
	adds     r0, r4, #0               ; 0223E17A 201c
	movs     r1, #0x40                ; 0223E17C 4021
	bl       Memcpy_0223E74C          ; 0223E17E 00f0e5fa
	adds     r7, r0, #0               ; 0223E182 071c
.loc_0223E184:
	bl       Sub_0223E880             ; 0223E184 00f07cfb
	cmp      r0, #0                   ; 0223E188 0028
	beq      .loc_0223E202            ; 0223E18A 3ad0
	movs     r6, #1                   ; 0223E18C 0126
	b        .loc_0223E1B8            ; 0223E18E 13e0
.loc_0223E190:
	cmp      r6, #0                   ; 0223E190 002e
	bne      .loc_0223E1B8            ; 0223E192 11d1
	cmp      r5, #8                   ; 0223E194 082d
	bge      .loc_0223E19C            ; 0223E196 01da
	adds     r5, r5, #1               ; 0223E198 6d1c
	b        .loc_0223E1B8            ; 0223E19A 0de0
.loc_0223E19C:
	adds     r0, r4, #0               ; 0223E19C 201c
	movs     r1, #0x40                ; 0223E19E 4021
	bl       Memcpy_0223E74C          ; 0223E1A0 00f0d4fa
	adds     r7, r0, #0               ; 0223E1A4 071c
	bl       Sub_0223E880             ; 0223E1A6 00f06bfb
	cmp      r0, #0                   ; 0223E1AA 0028
	beq      .loc_0223E202            ; 0223E1AC 29d0
	movs     r6, #1                   ; 0223E1AE 0126
	b        .loc_0223E1B8            ; 0223E1B0 02e0
.loc_0223E1B2:
	movs     r0, #0                   ; 0223E1B2 0020
	str      r0, [sp, #0xc]           ; 0223E1B4 0390
	str      r0, [sp, #0x10]          ; 0223E1B6 0490
.loc_0223E1B8:
	ldr      r0, [sp, #0xc]           ; 0223E1B8 0398
	cmp      r0, #0                   ; 0223E1BA 0028
	bne      .loc_0223E12E            ; 0223E1BC b7d1
	cmp      r7, #0                   ; 0223E1BE 002f
	beq      .loc_0223E1D6            ; 0223E1C0 09d0
	subs     r1, r7, #1               ; 0223E1C2 791e
	movs     r0, #0x54                ; 0223E1C4 5420
	muls     r0, r1, r0               ; 0223E1C6 4843
	ldr      r1, [pc, #0x60]          ; 0223E1C8 1849
	adds     r0, #0x58                ; 0223E1CA 5830
	ldr      r1, [r1]                 ; 0223E1CC 0968
	blx      r1                       ; 0223E1CE 8847
	cmp      r0, #0                   ; 0223E1D0 0028
	bne      .loc_0223E1E2            ; 0223E1D2 06d1
	b        .loc_0223E202            ; 0223E1D4 15e0
.loc_0223E1D6:
	ldr      r1, [pc, #0x54]          ; 0223E1D6 1549
	movs     r0, #0x58                ; 0223E1D8 5820
	ldr      r1, [r1]                 ; 0223E1DA 0968
	blx      r1                       ; 0223E1DC 8847
	cmp      r0, #0                   ; 0223E1DE 0028
	beq      .loc_0223E202            ; 0223E1E0 0fd0
.loc_0223E1E2:
	ldr      r1, [sp, #4]             ; 0223E1E2 0199
	movs     r6, #0                   ; 0223E1E4 0026
	str      r0, [r1]                 ; 0223E1E6 0860
	str      r7, [r0]                 ; 0223E1E8 0760
	cmp      r7, #0                   ; 0223E1EA 002f
	ble      .loc_0223E202            ; 0223E1EC 09dd
	adds     r5, r0, #4               ; 0223E1EE 051d
.loc_0223E1F0:
	adds     r0, r4, #0               ; 0223E1F0 201c
	adds     r1, r5, #0               ; 0223E1F2 291c
	bl       Sub_0223DE4C             ; 0223E1F4 fff72afe
	adds     r6, r6, #1               ; 0223E1F8 761c
	adds     r4, #0xc0                ; 0223E1FA c034
	adds     r5, #0x54                ; 0223E1FC 5435
	cmp      r6, r7                   ; 0223E1FE be42
	blt      .loc_0223E1F0            ; 0223E200 f6db
.loc_0223E202:
	add      r0, sp, #0x18            ; 0223E202 06a8
	blx      Timer_02006D64           ; 0223E204 c8f5aeed
	ldr      r5, [pc, #0x30]          ; 0223E208 0c4d
	add      r4, sp, #0x14            ; 0223E20A 05ac
	movs     r6, #0                   ; 0223E20C 0026
.loc_0223E20E:
	adds     r0, r5, #0               ; 0223E20E 281c
	adds     r1, r4, #0               ; 0223E210 211c
	adds     r2, r6, #0               ; 0223E212 321c
	blx      Sub_02005CB4             ; 0223E214 c7f54eed
	cmp      r0, #1                   ; 0223E218 0128
	beq      .loc_0223E20E            ; 0223E21A f8d0
.loc_0223E21C:
	ldr      r1, [pc, #0xc]           ; 0223E21C 0349
	ldr      r0, [sp, #8]             ; 0223E21E 0298
	ldr      r1, [r1, #0xc]           ; 0223E220 c968
	blx      r1                       ; 0223E222 8847
	ldr      r0, [sp, #0x10]          ; 0223E224 0498
	add      sp, #0x44                ; 0223E226 11b0
	pop      {r4, r5, r6, r7, pc}     ; 0223E228 f0bd
	.hword   0x46C0              ; 0223E22A
	.word    0x02262820          ; 0223E22C
	.word    0x0030BFFE          ; 0223E230
	.word    0x003FEC42          ; 0223E234
	.word    0x0223DF21          ; 0223E238
	.word    0x02262840          ; 0223E23C


Sub_0223E240::
; Uses multiply instructions
; Contains a loop
; thumb at 0x0223E240, 0x1D0 bytes
; calls: Sub_0223E790, Memcpy_0223E74C, Sub_0223DED8, Sub_0223E94C, Sub_0223DEFC
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223E240 f8b5
	sub      sp, #0x40                ; 0223E242 90b0
	movs     r4, #1                   ; 0223E244 0124
	adds     r7, r0, #0               ; 0223E246 071c
	subs     r0, r4, #2               ; 0223E248 a01e
	str      r0, [sp, #0xc]           ; 0223E24A 0390
	ldr      r0, [r7, #0x24]          ; 0223E24C 786a
	movs     r6, #0                   ; 0223E24E 0026
	str      r1, [sp, #4]             ; 0223E250 0191
	cmp      r0, #0                   ; 0223E252 0028
	bne      .loc_0223E25A            ; 0223E254 01d1
	lsls     r5, r4, #0x13            ; 0223E256 e504
	b        .loc_0223E262            ; 0223E258 03e0
.loc_0223E25A:
	cmp      r0, #1                   ; 0223E25A 0128
	bne      .loc_0223E262            ; 0223E25C 01d1
	movs     r5, #3                   ; 0223E25E 0325
	lsls     r5, r5, #0x12            ; 0223E260 ad04
.loc_0223E262:
	movs     r0, #3                   ; 0223E262 0320
	lsls     r0, r0, #0x10            ; 0223E264 0004
	orrs     r5, r0                   ; 0223E266 0543
	ldr      r0, [pc, #0x188]         ; 0223E268 6248
	movs     r1, #0                   ; 0223E26A 0021
	movs     r2, #0x60                ; 0223E26C 6022
	blx      MiCpuFill8               ; 0223E26E c9f58cee
	ldr      r0, [r7, #0x28]          ; 0223E272 b86a
	cmp      r0, #5                   ; 0223E274 0528
	bne      .loc_0223E280            ; 0223E276 03d1
	ldr      r0, [pc, #0x178]         ; 0223E278 5e48
	movs     r1, #1                   ; 0223E27A 0121
	strb     r1, [r0]                 ; 0223E27C 0170
	b        .loc_0223E2A0            ; 0223E27E 0fe0
.loc_0223E280:
	cmp      r0, #0xd                 ; 0223E280 0d28
	bne      .loc_0223E28C            ; 0223E282 03d1
	ldr      r0, [pc, #0x16c]         ; 0223E284 5b48
	movs     r1, #2                   ; 0223E286 0221
	strb     r1, [r0]                 ; 0223E288 0170
	b        .loc_0223E2A0            ; 0223E28A 09e0
.loc_0223E28C:
	cmp      r0, #0x10                ; 0223E28C 1028
	bne      .loc_0223E298            ; 0223E28E 03d1
	ldr      r0, [pc, #0x160]         ; 0223E290 5848
	movs     r1, #3                   ; 0223E292 0321
	strb     r1, [r0]                 ; 0223E294 0170
	b        .loc_0223E2A0            ; 0223E296 03e0
.loc_0223E298:
	movs     r0, #0                   ; 0223E298 0020
	add      sp, #0x40                ; 0223E29A 10b0
	mvns     r0, r0                   ; 0223E29C c043
	pop      {r3, r4, r5, r6, r7, pc} ; 0223E29E f8bd
.loc_0223E2A0:
	movs     r1, #0x14                ; 0223E2A0 1421
	ldr      r2, [pc, #0x150]         ; 0223E2A2 544a
	muls     r1, r6, r1               ; 0223E2A4 7143
	adds     r1, r1, #2               ; 0223E2A6 891c
	adds     r0, r7, #0               ; 0223E2A8 381c
	strb     r6, [r2, #1]             ; 0223E2AA 5670
	adds     r1, r2, r1               ; 0223E2AC 5118
	ldr      r2, [r7, #0x28]          ; 0223E2AE ba6a
	adds     r0, #0x2c                ; 0223E2B0 2c30
	blx      MiCpuCopy8               ; 0223E2B2 c9f526ef
	blx      Sub_0204EA20             ; 0223E2B6 10f6b4eb
	ldr      r2, [r7]                 ; 0223E2BA 3a68
	ldr      r3, [pc, #0x138]         ; 0223E2BC 4e4b
	movs     r0, #0                   ; 0223E2BE 0020
	adds     r1, r7, #4               ; 0223E2C0 391d
	bl       Sub_0223E790             ; 0223E2C2 00f065fa
	cmp      r0, #0                   ; 0223E2C6 0028
	bne      .loc_0223E2CC            ; 0223E2C8 00d1
	b        .loc_0223E3DA            ; 0223E2CA 86e0
.loc_0223E2CC:
	movs     r0, #0                   ; 0223E2CC 0020
	str      r0, [sp, #8]             ; 0223E2CE 0290
	add      r0, sp, #0x14            ; 0223E2D0 05a8
	blx      Sub_02006BC0             ; 0223E2D2 c8f576ec
	movs     r0, #0x12                ; 0223E2D6 1220
	str      r0, [sp]                 ; 0223E2D8 0090
	ldr      r1, [pc, #0x120]         ; 0223E2DA 4849
	; ptr 0x0223DF21
	ldr      r3, [pc, #0x120]         ; 0223E2DC 484b
	add      r0, sp, #0x14            ; 0223E2DE 05a8
	movs     r2, #0                   ; 0223E2E0 0022
	blx      Timer_02006CF8           ; 0223E2E2 c8f50aed
	b        .loc_0223E3BC            ; 0223E2E6 69e0
.loc_0223E2E8:
	ldr      r0, [pc, #0x118]         ; 0223E2E8 4648
	add      r1, sp, #0x10            ; 0223E2EA 04a9
	movs     r2, #1                   ; 0223E2EC 0122
	blx      Sub_02005CB4             ; 0223E2EE c7f5e2ec
	ldr      r0, [sp, #0x10]          ; 0223E2F2 0498
	cmp      r0, #0x13                ; 0223E2F4 1328
	bhi      .loc_0223E3BA            ; 0223E2F6 60d8
	adds     r0, r0, r0               ; 0223E2F8 0018
	add      r0, pc                   ; 0223E2FA 7844
	ldrh     r0, [r0, #6]             ; 0223E2FC c088
	lsls     r0, r0, #0x10            ; 0223E2FE 0004
	asrs     r0, r0, #0x10            ; 0223E300 0014
	add      pc, r0                   ; 0223E302 8744
	.word    0x00B400B4          ; 0223E304
	.word    0x00B400B4          ; 0223E308
	.word    0x002E00B6          ; 0223E30C
	.word    0x00B400B4          ; 0223E310
	.word    0x00B400B6          ; 0223E314
	.word    0x00B40074          ; 0223E318
	.word    0x0094008E          ; 0223E31C
	.word    0x00B400B4          ; 0223E320
	.word    0x00B400B4          ; 0223E324
	.word    0x002C0026          ; 0223E328
.loc_0223E32C:
	cmp      r6, #0                   ; 0223E32C 002e
	bne      .loc_0223E3BC            ; 0223E32E 45d1
	movs     r4, #0                   ; 0223E330 0024
.loc_0223E332:
	b        .loc_0223E3BC            ; 0223E332 43e0
.loc_0223E334:
	cmp      r6, #0                   ; 0223E334 002e
	bne      .loc_0223E3BC            ; 0223E336 41d1
	add      r0, sp, #0x14            ; 0223E338 05a8
	blx      Timer_02006D64           ; 0223E33A c8f514ed
	ldr      r0, [pc, #0xc8]          ; 0223E33E 3248
	movs     r1, #1                   ; 0223E340 0121
	bl       Memcpy_0223E74C          ; 0223E342 00f003fa
	cmp      r0, #1                   ; 0223E346 0128
	beq      .loc_0223E34E            ; 0223E348 01d0
	movs     r4, #0                   ; 0223E34A 0024
	b        .loc_0223E3BC            ; 0223E34C 36e0
.loc_0223E34E:
	ldr      r1, [pc, #0xb8]          ; 0223E34E 2e49
	adds     r0, r7, #0               ; 0223E350 381c
	bl       Sub_0223DED8             ; 0223E352 fff7c1fd
	ldr      r1, [pc, #0xb4]          ; 0223E356 2d49
	movs     r0, #0                   ; 0223E358 0020
	ldrh     r1, [r1, #0xa]           ; 0223E35A 4989
	b        .loc_0223E360            ; 0223E35C 00e0
.loc_0223E35E:
	adds     r0, r0, #1               ; 0223E35E 401c
.loc_0223E360:
	cmp      r0, r1                   ; 0223E360 8842
	blt      .loc_0223E35E            ; 0223E362 fcdb
	ldr      r0, [pc, #0xa0]          ; 0223E364 2848
	ldr      r1, [pc, #0x8c]          ; 0223E366 2349
	adds     r2, r5, #0               ; 0223E368 2a1c
	bl       Sub_0223E94C             ; 0223E36A 00f0effa
	cmp      r0, #0                   ; 0223E36E 0028
	bne      .loc_0223E376            ; 0223E370 01d1
	movs     r4, #0                   ; 0223E372 0024
	b        .loc_0223E3BC            ; 0223E374 22e0
.loc_0223E376:
	movs     r6, #1                   ; 0223E376 0126
	b        .loc_0223E3BC            ; 0223E378 20e0
.loc_0223E37A:
	ldr      r1, [pc, #0x8c]          ; 0223E37A 2349
	adds     r0, r7, #0               ; 0223E37C 381c
	bl       Sub_0223DED8             ; 0223E37E fff7abfd
	ldr      r0, [pc, #0x84]          ; 0223E382 2148
	ldr      r1, [pc, #0x6c]          ; 0223E384 1b49
	adds     r2, r5, #0               ; 0223E386 2a1c
	bl       Sub_0223E94C             ; 0223E388 00f0e0fa
	cmp      r0, #0                   ; 0223E38C 0028
	bne      .loc_0223E3BC            ; 0223E38E 15d1
	movs     r4, #0                   ; 0223E390 0024
	b        .loc_0223E3BC            ; 0223E392 13e0
.loc_0223E394:
	movs     r4, #0                   ; 0223E394 0024
	str      r4, [sp, #0xc]           ; 0223E396 0394
	b        .loc_0223E3BC            ; 0223E398 10e0
.loc_0223E39A:
	ldr      r0, [sp, #8]             ; 0223E39A 0298
	adds     r0, r0, #1               ; 0223E39C 401c
	str      r0, [sp, #8]             ; 0223E39E 0290
	cmp      r0, #3                   ; 0223E3A0 0328
	bge      .loc_0223E3B6            ; 0223E3A2 08da
	ldr      r0, [pc, #0x60]          ; 0223E3A4 1848
	ldr      r1, [pc, #0x4c]          ; 0223E3A6 1349
	adds     r2, r5, #0               ; 0223E3A8 2a1c
	bl       Sub_0223E94C             ; 0223E3AA 00f0cffa
	cmp      r0, #0                   ; 0223E3AE 0028
	bne      .loc_0223E3BC            ; 0223E3B0 04d1
	movs     r4, #0                   ; 0223E3B2 0024
	b        .loc_0223E3BC            ; 0223E3B4 02e0
.loc_0223E3B6:
	movs     r4, #0                   ; 0223E3B6 0024
	b        .loc_0223E3BC            ; 0223E3B8 00e0
.loc_0223E3BA:
	movs     r4, #0                   ; 0223E3BA 0024
.loc_0223E3BC:
	cmp      r4, #0                   ; 0223E3BC 002c
	bne      .loc_0223E2E8            ; 0223E3BE 93d1
	add      r0, sp, #0x14            ; 0223E3C0 05a8
	blx      Timer_02006D64           ; 0223E3C2 c8f5d0ec
	ldr      r5, [pc, #0x3c]          ; 0223E3C6 0f4d
	add      r4, sp, #0x10            ; 0223E3C8 04ac
	movs     r6, #0                   ; 0223E3CA 0026
.loc_0223E3CC:
	adds     r0, r5, #0               ; 0223E3CC 281c
	adds     r1, r4, #0               ; 0223E3CE 211c
	adds     r2, r6, #0               ; 0223E3D0 321c
	blx      Sub_02005CB4             ; 0223E3D2 c7f570ec
	cmp      r0, #1                   ; 0223E3D6 0128
	beq      .loc_0223E3CC            ; 0223E3D8 f8d0
.loc_0223E3DA:
	ldr      r0, [sp, #0xc]           ; 0223E3DA 0398
	cmp      r0, #0                   ; 0223E3DC 0028
	bne      .loc_0223E3E4            ; 0223E3DE 01d1
	movs     r2, #1                   ; 0223E3E0 0122
	b        .loc_0223E3E6            ; 0223E3E2 00e0
.loc_0223E3E4:
	movs     r2, #0                   ; 0223E3E4 0022
.loc_0223E3E6:
	ldr      r0, [sp, #4]             ; 0223E3E6 0198
	ldr      r1, [pc, #0x1c]          ; 0223E3E8 0749
	bl       Sub_0223DEFC             ; 0223E3EA fff787fd
	ldr      r0, [sp, #0xc]           ; 0223E3EE 0398
	add      sp, #0x40                ; 0223E3F0 10b0
	pop      {r3, r4, r5, r6, r7, pc} ; 0223E3F2 f8bd
	.word    0x02262920          ; 0223E3F4
	.word    0x0030BFFE          ; 0223E3F8
	.word    0x003FEC42          ; 0223E3FC
	.word    0x0223DF21          ; 0223E400
	.word    0x02262840          ; 0223E404
	.word    0x02262860          ; 0223E408
	.word    0x02262860          ; 0223E40C


Thunk_0223E410::
; Thunk/veneer: forwards control to another routine
; thumb at 0x0223E410, 0x8 bytes
; called from 1 known site(s)
	.thumb
	; func pointer
	ldr      r3, [pc, #0]             ; 0223E410 004b
	bx       r3                       ; 0223E412 1847
	.word    0x02005934          ; 0223E414


Sub_0223E418::
; Leaf function (calls nothing)
; thumb at 0x0223E418, 0x14 bytes
; called from 1 known site(s)
	.thumb
	push     {r3, lr}                 ; 0223E418 08b5
	ldr      r1, [pc, #0xc]           ; 0223E41A 0349
	ldr      r1, [r1, #4]             ; 0223E41C 4968
	cmp      r1, #0                   ; 0223E41E 0029
	beq      .loc_0223E424            ; 0223E420 00d0
	blx      r1                       ; 0223E422 8847
.loc_0223E424:
	movs     r0, #0                   ; 0223E424 0020
	pop      {r3, pc}                 ; 0223E426 08bd
	.word    0x02262820          ; 0223E428


Sub_0223E42C::
; Leaf function (calls nothing)
; thumb at 0x0223E42C, 0x2B8 bytes
; called from 0 known site(s)
	.thumb
	push     {r3, lr}                 ; 0223E42C 08b5
	cmp      r0, #0                   ; 0223E42E 0028
	bne      .loc_0223E434            ; 0223E430 00d1
	b        .loc_0223E6DC            ; 0223E432 53e1
.loc_0223E434:
	movs     r1, #0                   ; 0223E434 0021
	ldrsh    r2, [r0, r1]             ; 0223E436 425e
	cmp      r2, #7                   ; 0223E438 072a
	bls      .loc_0223E43E            ; 0223E43A 00d9
	b        .loc_0223E6CE            ; 0223E43C 47e1
.loc_0223E43E:
	adds     r2, r2, r2               ; 0223E43E 9218
	add      r2, pc                   ; 0223E440 7a44
	ldrh     r2, [r2, #6]             ; 0223E442 d288
	lsls     r2, r2, #0x10            ; 0223E444 1204
	asrs     r2, r2, #0x10            ; 0223E446 1214
	add      pc, r2                   ; 0223E448 9744
	.hword   0x0282              ; 0223E44A
	.word    0x0236000E          ; 0223E44C
	.word    0x00F2008E          ; 0223E450
	.word    0x019200C0          ; 0223E454
	.hword   0x026E              ; 0223E458
.loc_0223E45A:
	movs     r2, #2                   ; 0223E45A 0222
	ldrsh    r0, [r0, r2]             ; 0223E45C 805e
	cmp      r0, #0                   ; 0223E45E 0028
	bne      .loc_0223E4C6            ; 0223E460 31d1
	ldr      r2, [pc, #0x27c]         ; 0223E462 9f4a
	ldr      r0, [r2, #0x18]          ; 0223E464 9069
	cmp      r0, #4                   ; 0223E466 0428
	bne      .loc_0223E47A            ; 0223E468 07d1
	movs     r0, #3                   ; 0223E46A 0320
	str      r0, [r2, #0x18]          ; 0223E46C 9061
	ldr      r2, [r2, #0x1c]          ; 0223E46E d269
	cmp      r2, #0                   ; 0223E470 002a
	beq      .loc_0223E4D2            ; 0223E472 2ed0
	movs     r0, #6                   ; 0223E474 0620
	blx      r2                       ; 0223E476 9047
	pop      {r3, pc}                 ; 0223E478 08bd
.loc_0223E47A:
	cmp      r0, #6                   ; 0223E47A 0628
	bne      .loc_0223E4A0            ; 0223E47C 10d1
	ldr      r0, [r2, #0x10]          ; 0223E47E 1069
	ldr      r1, [r2, #0x14]          ; 0223E480 5169
	ldr      r2, [r2, #4]             ; 0223E482 5268
	blx      Timer_0204E0B0           ; 0223E484 0ff614ee
	cmp      r0, #3                   ; 0223E488 0328
	beq      .loc_0223E4D2            ; 0223E48A 22d0
	ldr      r0, [pc, #0x250]         ; 0223E48C 9448
	movs     r1, #3                   ; 0223E48E 0321
	str      r1, [r0, #0x18]          ; 0223E490 8161
	ldr      r2, [r0, #0x1c]          ; 0223E492 c269
	cmp      r2, #0                   ; 0223E494 002a
	beq      .loc_0223E4D2            ; 0223E496 1cd0
	movs     r0, #2                   ; 0223E498 0220
	movs     r1, #0                   ; 0223E49A 0021
	blx      r2                       ; 0223E49C 9047
	pop      {r3, pc}                 ; 0223E49E 08bd
.loc_0223E4A0:
	cmp      r0, #8                   ; 0223E4A0 0828
	bne      .loc_0223E4D2            ; 0223E4A2 16d1
	ldr      r0, [r2, #0x20]          ; 0223E4A4 106a
	ldr      r1, [r2, #0x24]          ; 0223E4A6 516a
	ldr      r2, [r2, #0xc]           ; 0223E4A8 d268
	blx      Timer_0204E1E0           ; 0223E4AA 0ff69aee
	cmp      r0, #3                   ; 0223E4AE 0328
	beq      .loc_0223E4D2            ; 0223E4B0 0fd0
	ldr      r0, [pc, #0x22c]         ; 0223E4B2 8b48
	movs     r1, #3                   ; 0223E4B4 0321
	str      r1, [r0, #0x18]          ; 0223E4B6 8161
	ldr      r2, [r0, #0x1c]          ; 0223E4B8 c269
	cmp      r2, #0                   ; 0223E4BA 002a
	beq      .loc_0223E4D2            ; 0223E4BC 09d0
	movs     r0, #2                   ; 0223E4BE 0220
	movs     r1, #0                   ; 0223E4C0 0021
	blx      r2                       ; 0223E4C2 9047
	pop      {r3, pc}                 ; 0223E4C4 08bd
.loc_0223E4C6:
	ldr      r0, [pc, #0x218]         ; 0223E4C6 8648
	movs     r3, #1                   ; 0223E4C8 0123
	str      r3, [r0, #0x18]          ; 0223E4CA 8361
	ldr      r3, [r0, #0x1c]          ; 0223E4CC c369
	cmp      r3, #0                   ; 0223E4CE 002b
	bne      .loc_0223E4D4            ; 0223E4D0 00d1
.loc_0223E4D2:
	b        .loc_0223E6DC            ; 0223E4D2 03e1
.loc_0223E4D4:
	adds     r0, r2, #0               ; 0223E4D4 101c
	blx      r3                       ; 0223E4D6 9847
	pop      {r3, pc}                 ; 0223E4D8 08bd
.loc_0223E4DA:
	movs     r2, #2                   ; 0223E4DA 0222
	ldrsh    r0, [r0, r2]             ; 0223E4DC 805e
	cmp      r0, #0                   ; 0223E4DE 0028
	bne      .loc_0223E4FA            ; 0223E4E0 0bd1
	ldr      r0, [pc, #0x1fc]         ; 0223E4E2 7f48
	ldr      r2, [r0, #0x18]          ; 0223E4E4 8269
	cmp      r2, #6                   ; 0223E4E6 062a
	bne      .loc_0223E5D6            ; 0223E4E8 75d1
	movs     r2, #5                   ; 0223E4EA 0522
	str      r2, [r0, #0x18]          ; 0223E4EC 8261
	ldr      r2, [r0, #0x1c]          ; 0223E4EE c269
	cmp      r2, #0                   ; 0223E4F0 002a
	beq      .loc_0223E5D6            ; 0223E4F2 70d0
	movs     r0, #8                   ; 0223E4F4 0820
	blx      r2                       ; 0223E4F6 9047
	pop      {r3, pc}                 ; 0223E4F8 08bd
.loc_0223E4FA:
	ldr      r0, [pc, #0x1e4]         ; 0223E4FA 7948
	movs     r2, #3                   ; 0223E4FC 0322
	str      r2, [r0, #0x18]          ; 0223E4FE 8261
	ldr      r2, [r0, #0x1c]          ; 0223E500 c269
	cmp      r2, #0                   ; 0223E502 002a
	beq      .loc_0223E5D6            ; 0223E504 67d0
	movs     r0, #9                   ; 0223E506 0920
	blx      r2                       ; 0223E508 9047
	pop      {r3, pc}                 ; 0223E50A 08bd
.loc_0223E50C:
	movs     r2, #2                   ; 0223E50C 0222
	ldrsh    r0, [r0, r2]             ; 0223E50E 805e
	cmp      r0, #0                   ; 0223E510 0028
	bne      .loc_0223E52C            ; 0223E512 0bd1
	ldr      r0, [pc, #0x1c8]         ; 0223E514 7248
	ldr      r2, [r0, #0x18]          ; 0223E516 8269
	cmp      r2, #8                   ; 0223E518 082a
	bne      .loc_0223E5D6            ; 0223E51A 5cd1
	movs     r2, #7                   ; 0223E51C 0722
	str      r2, [r0, #0x18]          ; 0223E51E 8261
	ldr      r2, [r0, #0x1c]          ; 0223E520 c269
	cmp      r2, #0                   ; 0223E522 002a
	beq      .loc_0223E5D6            ; 0223E524 57d0
	movs     r0, #0xc                 ; 0223E526 0c20
	blx      r2                       ; 0223E528 9047
	pop      {r3, pc}                 ; 0223E52A 08bd
.loc_0223E52C:
	ldr      r0, [pc, #0x1b0]         ; 0223E52C 6c48
	movs     r2, #3                   ; 0223E52E 0322
	str      r2, [r0, #0x18]          ; 0223E530 8261
	ldr      r2, [r0, #0x1c]          ; 0223E532 c269
	cmp      r2, #0                   ; 0223E534 002a
	beq      .loc_0223E5D6            ; 0223E536 4ed0
	movs     r0, #0xd                 ; 0223E538 0d20
	blx      r2                       ; 0223E53A 9047
	pop      {r3, pc}                 ; 0223E53C 08bd
.loc_0223E53E:
	movs     r2, #2                   ; 0223E53E 0222
	ldrsh    r0, [r0, r2]             ; 0223E540 805e
	cmp      r0, #0                   ; 0223E542 0028
	bne      .loc_0223E5CA            ; 0223E544 41d1
	ldr      r2, [pc, #0x198]         ; 0223E546 664a
	ldr      r0, [r2, #0x18]          ; 0223E548 9069
	cmp      r0, #4                   ; 0223E54A 0428
	bne      .loc_0223E55E            ; 0223E54C 07d1
	movs     r0, #3                   ; 0223E54E 0320
	str      r0, [r2, #0x18]          ; 0223E550 9061
	ldr      r2, [r2, #0x1c]          ; 0223E552 d269
	cmp      r2, #0                   ; 0223E554 002a
	beq      .loc_0223E5D6            ; 0223E556 3ed0
	movs     r0, #0xa                 ; 0223E558 0a20
	blx      r2                       ; 0223E55A 9047
	pop      {r3, pc}                 ; 0223E55C 08bd
.loc_0223E55E:
	cmp      r0, #6                   ; 0223E55E 0628
	bne      .loc_0223E584            ; 0223E560 10d1
	ldr      r0, [r2, #0x10]          ; 0223E562 1069
	ldr      r1, [r2, #0x14]          ; 0223E564 5169
	ldr      r2, [r2, #4]             ; 0223E566 5268
	blx      Timer_0204E0B0           ; 0223E568 0ff6a2ed
	cmp      r0, #3                   ; 0223E56C 0328
	beq      .loc_0223E5D6            ; 0223E56E 32d0
	ldr      r0, [pc, #0x16c]         ; 0223E570 5b48
	movs     r1, #3                   ; 0223E572 0321
	str      r1, [r0, #0x18]          ; 0223E574 8161
	ldr      r2, [r0, #0x1c]          ; 0223E576 c269
	cmp      r2, #0                   ; 0223E578 002a
	beq      .loc_0223E5D6            ; 0223E57A 2cd0
	movs     r0, #2                   ; 0223E57C 0220
	movs     r1, #0                   ; 0223E57E 0021
	blx      r2                       ; 0223E580 9047
	pop      {r3, pc}                 ; 0223E582 08bd
.loc_0223E584:
	cmp      r0, #2                   ; 0223E584 0228
	bne      .loc_0223E5A4            ; 0223E586 0dd1
	blx      Timer_0204E018           ; 0223E588 0ff646ed
	cmp      r0, #3                   ; 0223E58C 0328
	beq      .loc_0223E5D6            ; 0223E58E 22d0
	ldr      r0, [pc, #0x14c]         ; 0223E590 5348
	movs     r1, #3                   ; 0223E592 0321
	str      r1, [r0, #0x18]          ; 0223E594 8161
	ldr      r2, [r0, #0x1c]          ; 0223E596 c269
	cmp      r2, #0                   ; 0223E598 002a
	beq      .loc_0223E5D6            ; 0223E59A 1cd0
	movs     r0, #2                   ; 0223E59C 0220
	movs     r1, #0                   ; 0223E59E 0021
	blx      r2                       ; 0223E5A0 9047
	pop      {r3, pc}                 ; 0223E5A2 08bd
.loc_0223E5A4:
	cmp      r0, #8                   ; 0223E5A4 0828
	bne      .loc_0223E5D6            ; 0223E5A6 16d1
	ldr      r0, [r2, #0x20]          ; 0223E5A8 106a
	ldr      r1, [r2, #0x24]          ; 0223E5AA 516a
	ldr      r2, [r2, #0xc]           ; 0223E5AC d268
	blx      Timer_0204E1E0           ; 0223E5AE 0ff618ee
	cmp      r0, #3                   ; 0223E5B2 0328
	beq      .loc_0223E5D6            ; 0223E5B4 0fd0
	ldr      r0, [pc, #0x128]         ; 0223E5B6 4a48
	movs     r1, #3                   ; 0223E5B8 0321
	str      r1, [r0, #0x18]          ; 0223E5BA 8161
	ldr      r2, [r0, #0x1c]          ; 0223E5BC c269
	cmp      r2, #0                   ; 0223E5BE 002a
	beq      .loc_0223E5D6            ; 0223E5C0 09d0
	movs     r0, #2                   ; 0223E5C2 0220
	movs     r1, #0                   ; 0223E5C4 0021
	blx      r2                       ; 0223E5C6 9047
	pop      {r3, pc}                 ; 0223E5C8 08bd
.loc_0223E5CA:
	ldr      r0, [pc, #0x114]         ; 0223E5CA 4548
	movs     r2, #3                   ; 0223E5CC 0322
	str      r2, [r0, #0x18]          ; 0223E5CE 8261
	ldr      r2, [r0, #0x1c]          ; 0223E5D0 c269
	cmp      r2, #0                   ; 0223E5D2 002a
	bne      .loc_0223E5D8            ; 0223E5D4 00d1
.loc_0223E5D6:
	b        .loc_0223E6DC            ; 0223E5D6 81e0
.loc_0223E5D8:
	movs     r0, #0xb                 ; 0223E5D8 0b20
	blx      r2                       ; 0223E5DA 9047
	pop      {r3, pc}                 ; 0223E5DC 08bd
.loc_0223E5DE:
	movs     r2, #2                   ; 0223E5DE 0222
	ldrsh    r0, [r0, r2]             ; 0223E5E0 805e
	cmp      r0, #0                   ; 0223E5E2 0028
	bne      .loc_0223E670            ; 0223E5E4 44d1
	ldr      r2, [pc, #0xf8]          ; 0223E5E6 3e4a
	ldr      r0, [r2, #0x18]          ; 0223E5E8 9069
	cmp      r0, #4                   ; 0223E5EA 0428
	bne      .loc_0223E5FE            ; 0223E5EC 07d1
	movs     r0, #3                   ; 0223E5EE 0320
	str      r0, [r2, #0x18]          ; 0223E5F0 9061
	ldr      r2, [r2, #0x1c]          ; 0223E5F2 d269
	cmp      r2, #0                   ; 0223E5F4 002a
	beq      .loc_0223E6DC            ; 0223E5F6 71d0
	movs     r0, #0xe                 ; 0223E5F8 0e20
	blx      r2                       ; 0223E5FA 9047
	pop      {r3, pc}                 ; 0223E5FC 08bd
.loc_0223E5FE:
	cmp      r0, #6                   ; 0223E5FE 0628
	bne      .loc_0223E624            ; 0223E600 10d1
	ldr      r0, [r2, #0x10]          ; 0223E602 1069
	ldr      r1, [r2, #0x14]          ; 0223E604 5169
	ldr      r2, [r2, #4]             ; 0223E606 5268
	blx      Timer_0204E0B0           ; 0223E608 0ff652ed
	cmp      r0, #3                   ; 0223E60C 0328
	beq      .loc_0223E6DC            ; 0223E60E 65d0
	ldr      r0, [pc, #0xcc]          ; 0223E610 3348
	movs     r1, #3                   ; 0223E612 0321
	str      r1, [r0, #0x18]          ; 0223E614 8161
	ldr      r2, [r0, #0x1c]          ; 0223E616 c269
	cmp      r2, #0                   ; 0223E618 002a
	beq      .loc_0223E6DC            ; 0223E61A 5fd0
	movs     r0, #2                   ; 0223E61C 0220
	movs     r1, #0                   ; 0223E61E 0021
	blx      r2                       ; 0223E620 9047
	pop      {r3, pc}                 ; 0223E622 08bd
.loc_0223E624:
	cmp      r0, #2                   ; 0223E624 0228
	bne      .loc_0223E644            ; 0223E626 0dd1
	blx      Timer_0204E018           ; 0223E628 0ff6f6ec
	cmp      r0, #3                   ; 0223E62C 0328
	beq      .loc_0223E6DC            ; 0223E62E 55d0
	ldr      r0, [pc, #0xac]          ; 0223E630 2b48
	movs     r1, #3                   ; 0223E632 0321
	str      r1, [r0, #0x18]          ; 0223E634 8161
	ldr      r2, [r0, #0x1c]          ; 0223E636 c269
	cmp      r2, #0                   ; 0223E638 002a
	beq      .loc_0223E6DC            ; 0223E63A 4fd0
	movs     r0, #2                   ; 0223E63C 0220
	movs     r1, #0                   ; 0223E63E 0021
	blx      r2                       ; 0223E640 9047
	pop      {r3, pc}                 ; 0223E642 08bd
.loc_0223E644:
	cmp      r0, #8                   ; 0223E644 0828
	bne      .loc_0223E66A            ; 0223E646 10d1
	ldr      r0, [r2, #0x20]          ; 0223E648 106a
	ldr      r1, [r2, #0x24]          ; 0223E64A 516a
	ldr      r2, [r2, #0xc]           ; 0223E64C d268
	blx      Timer_0204E1E0           ; 0223E64E 0ff6c8ed
	cmp      r0, #3                   ; 0223E652 0328
	beq      .loc_0223E6DC            ; 0223E654 42d0
	ldr      r0, [pc, #0x88]          ; 0223E656 2248
	movs     r1, #3                   ; 0223E658 0321
	str      r1, [r0, #0x18]          ; 0223E65A 8161
	ldr      r2, [r0, #0x1c]          ; 0223E65C c269
	cmp      r2, #0                   ; 0223E65E 002a
	beq      .loc_0223E6DC            ; 0223E660 3cd0
	movs     r0, #2                   ; 0223E662 0220
	movs     r1, #0                   ; 0223E664 0021
	blx      r2                       ; 0223E666 9047
	pop      {r3, pc}                 ; 0223E668 08bd
.loc_0223E66A:
	movs     r0, #3                   ; 0223E66A 0320
	str      r0, [r2, #0x18]          ; 0223E66C 9061
	pop      {r3, pc}                 ; 0223E66E 08bd
.loc_0223E670:
	ldr      r0, [pc, #0x6c]          ; 0223E670 1b48
	movs     r2, #3                   ; 0223E672 0322
	str      r2, [r0, #0x18]          ; 0223E674 8261
	ldr      r2, [r0, #0x1c]          ; 0223E676 c269
	cmp      r2, #0                   ; 0223E678 002a
	beq      .loc_0223E6DC            ; 0223E67A 2fd0
	movs     r0, #0xf                 ; 0223E67C 0f20
	blx      r2                       ; 0223E67E 9047
	pop      {r3, pc}                 ; 0223E680 08bd
.loc_0223E682:
	movs     r2, #2                   ; 0223E682 0222
	ldrsh    r0, [r0, r2]             ; 0223E684 805e
	cmp      r0, #0                   ; 0223E686 0028
	bne      .loc_0223E6A8            ; 0223E688 0ed1
	ldr      r0, [pc, #0x54]          ; 0223E68A 1548
	ldr      r0, [r0, #0x18]          ; 0223E68C 8069
	cmp      r0, #2                   ; 0223E68E 0228
	bne      .loc_0223E6DC            ; 0223E690 24d1
	blx      Sub_0204DEBC             ; 0223E692 0ff614ec
	ldr      r0, [pc, #0x48]          ; 0223E696 1248
	movs     r1, #0                   ; 0223E698 0021
	str      r1, [r0, #0x18]          ; 0223E69A 8161
	ldr      r2, [r0, #0x1c]          ; 0223E69C c269
	cmp      r2, #0                   ; 0223E69E 002a
	beq      .loc_0223E6DC            ; 0223E6A0 1cd0
	movs     r0, #0x14                ; 0223E6A2 1420
	blx      r2                       ; 0223E6A4 9047
	pop      {r3, pc}                 ; 0223E6A6 08bd
.loc_0223E6A8:
	ldr      r0, [pc, #0x34]          ; 0223E6A8 0d48
	movs     r3, #3                   ; 0223E6AA 0323
	str      r3, [r0, #0x18]          ; 0223E6AC 8361
	ldr      r3, [r0, #0x1c]          ; 0223E6AE c369
	cmp      r3, #0                   ; 0223E6B0 002b
	beq      .loc_0223E6DC            ; 0223E6B2 13d0
	adds     r0, r2, #0               ; 0223E6B4 101c
	blx      r3                       ; 0223E6B6 9847
	pop      {r3, pc}                 ; 0223E6B8 08bd
.loc_0223E6BA:
	ldr      r0, [pc, #0x24]          ; 0223E6BA 0948
	ldr      r2, [r0, #0x18]          ; 0223E6BC 8269
	cmp      r2, #5                   ; 0223E6BE 052a
	bne      .loc_0223E6DC            ; 0223E6C0 0cd1
	ldr      r2, [r0, #0x1c]          ; 0223E6C2 c269
	cmp      r2, #0                   ; 0223E6C4 002a
	beq      .loc_0223E6DC            ; 0223E6C6 09d0
	movs     r0, #5                   ; 0223E6C8 0520
	blx      r2                       ; 0223E6CA 9047
	pop      {r3, pc}                 ; 0223E6CC 08bd
.loc_0223E6CE:
	ldr      r0, [pc, #0x10]          ; 0223E6CE 0448
	ldr      r2, [r0, #0x1c]          ; 0223E6D0 c269
	cmp      r2, #0                   ; 0223E6D2 002a
	beq      .loc_0223E6DC            ; 0223E6D4 02d0
	movs     r0, #1                   ; 0223E6D6 0120
	movs     r1, #0                   ; 0223E6D8 0021
	blx      r2                       ; 0223E6DA 9047
.loc_0223E6DC:
	pop      {r3, pc}                 ; 0223E6DC 08bd
	.hword   0x46C0              ; 0223E6DE
	.word    0x02262980          ; 0223E6E0


Sub_0223E6E4::
; Leaf function (calls nothing)
; thumb at 0x0223E6E4, 0x68 bytes
; called from 3 known site(s)
	.thumb
	push     {r3, lr}                 ; 0223E6E4 08b5
	ldr      r1, [pc, #0x5c]          ; 0223E6E6 1749
	ldr      r0, [r1, #0x18]          ; 0223E6E8 8869
	cmp      r0, #8                   ; 0223E6EA 0828
	bhi      .loc_0223E73A            ; 0223E6EC 25d8
	adds     r0, r0, r0               ; 0223E6EE 0018
	add      r0, pc                   ; 0223E6F0 7844
	ldrh     r0, [r0, #6]             ; 0223E6F2 c088
	lsls     r0, r0, #0x10            ; 0223E6F4 0004
	asrs     r0, r0, #0x10            ; 0223E6F6 0014
	add      pc, r0                   ; 0223E6F8 8744
	.hword   0x003E              ; 0223E6FA
	.word    0x003E002E          ; 0223E6FC
	.word    0x003E003E          ; 0223E700
	.word    0x003E0010          ; 0223E704
	.word    0x003E0022          ; 0223E708
.loc_0223E70C:
	movs     r0, #0                   ; 0223E70C 0020
	adds     r1, r0, #0               ; 0223E70E 011c
	adds     r2, r0, #0               ; 0223E710 021c
	blx      Timer_0204E0B0           ; 0223E712 0ff6ceec
	cmp      r0, #3                   ; 0223E716 0328
	beq      .loc_0223E73E            ; 0223E718 11d0
	movs     r0, #0                   ; 0223E71A 0020
	pop      {r3, pc}                 ; 0223E71C 08bd
.loc_0223E71E:
	blx      Timer_0204E390           ; 0223E71E 0ff638ee
	cmp      r0, #3                   ; 0223E722 0328
	beq      .loc_0223E73E            ; 0223E724 0bd0
	movs     r0, #0                   ; 0223E726 0020
	pop      {r3, pc}                 ; 0223E728 08bd
.loc_0223E72A:
	ldr      r0, [r1, #8]             ; 0223E72A 8868
	; func pointer
	ldr      r1, [pc, #0x18]          ; 0223E72C 0649
	blx      Sub_0204DF4C             ; 0223E72E 0ff60eec
	cmp      r0, #3                   ; 0223E732 0328
	beq      .loc_0223E73E            ; 0223E734 03d0
	movs     r0, #0                   ; 0223E736 0020
	pop      {r3, pc}                 ; 0223E738 08bd
.loc_0223E73A:
	movs     r0, #0                   ; 0223E73A 0020
	pop      {r3, pc}                 ; 0223E73C 08bd
.loc_0223E73E:
	movs     r0, #1                   ; 0223E73E 0120
	pop      {r3, pc}                 ; 0223E740 08bd
	.hword   0x46C0              ; 0223E742
	.word    0x02262980          ; 0223E744
	; func pointer -> Sub_0223E42C
	.word    0x0223E42D          ; 0223E748


Memcpy_0223E74C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; thumb at 0x0223E74C, 0x44 bytes, class: memcpy
; called from 2 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223E74C f8b5
	adds     r5, r0, #0               ; 0223E74E 051c
	movs     r0, #1                   ; 0223E750 0120
	adds     r7, r1, #0               ; 0223E752 0f1c
	blx      Sub_0204EAC8             ; 0223E754 10f6b8e9
	blx      Sub_0204EA70             ; 0223E758 10f68ae9
	adds     r6, r0, #0               ; 0223E75C 061c
	cmp      r6, #0                   ; 0223E75E 002e
	ble      .loc_0223E784            ; 0223E760 10dd
	movs     r4, #0                   ; 0223E762 0024
	cmp      r6, #0                   ; 0223E764 002e
	ble      .loc_0223E784            ; 0223E766 0ddd
.loc_0223E768:
	cmp      r4, r7                   ; 0223E768 bc42
	bge      .loc_0223E784            ; 0223E76A 0bda
	lsls     r0, r4, #0x10            ; 0223E76C 2004
	lsrs     r0, r0, #0x10            ; 0223E76E 000c
	blx      Thunk_0204EB40           ; 0223E770 10f6e6e9
	adds     r1, r5, #0               ; 0223E774 291c
	movs     r2, #0xc0                ; 0223E776 c022
	blx      Memcpy_02007ED8          ; 0223E778 c9f5aeeb
	adds     r4, r4, #1               ; 0223E77C 641c
	adds     r5, #0xc0                ; 0223E77E c035
	cmp      r4, r6                   ; 0223E780 b442
	blt      .loc_0223E768            ; 0223E782 f1db
.loc_0223E784:
	movs     r0, #0                   ; 0223E784 0020
	blx      Sub_0204EAC8             ; 0223E786 10f6a0e9
	adds     r0, r6, #0               ; 0223E78A 301c
	pop      {r3, r4, r5, r6, r7, pc} ; 0223E78C f8bd
	.hword   0x0000              ; 0223E78E


Sub_0223E790::
; Contains a loop
; thumb at 0x0223E790, 0xF0 bytes
; calls: Sub_0223E6E4
; called from 2 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223E790 f8b5
	str      r3, [sp]                 ; 0223E792 0093
	adds     r5, r0, #0               ; 0223E794 051c
	adds     r4, r1, #0               ; 0223E796 0c1c
	adds     r6, r2, #0               ; 0223E798 161c
	blx      OsDisableIrq             ; 0223E79A c8f5aced
	adds     r7, r0, #0               ; 0223E79E 071c
	ldr      r1, [pc, #0xc8]          ; 0223E7A0 3249
	ldr      r0, [sp]                 ; 0223E7A2 0098
	cmp      r5, #0                   ; 0223E7A4 002d
	str      r0, [r1, #4]             ; 0223E7A6 4860
	beq      .loc_0223E7C4            ; 0223E7A8 0cd0
	ldr      r2, [pc, #0xc4]          ; 0223E7AA 314a
	movs     r1, #0                   ; 0223E7AC 0021
.loc_0223E7AE:
	ldrb     r0, [r5]                 ; 0223E7AE 2878
	adds     r1, r1, #1               ; 0223E7B0 491c
	adds     r5, r5, #1               ; 0223E7B2 6d1c
	strb     r0, [r2]                 ; 0223E7B4 1070
	adds     r2, r2, #1               ; 0223E7B6 521c
	cmp      r1, #6                   ; 0223E7B8 0629
	blt      .loc_0223E7AE            ; 0223E7BA f8db
	ldr      r1, [pc, #0xb0]          ; 0223E7BC 2c49
	ldr      r0, [pc, #0xac]          ; 0223E7BE 2b48
	str      r1, [r0, #0x10]          ; 0223E7C0 0161
	b        .loc_0223E7D4            ; 0223E7C2 07e0
.loc_0223E7C4:
	ldr      r0, [pc, #0xa8]          ; 0223E7C4 2a48
	movs     r1, #0xff                ; 0223E7C6 ff21
	movs     r2, #6                   ; 0223E7C8 0622
	blx      MiCpuFill8               ; 0223E7CA c9f5deeb
	; ptr 0x0211C2AC
	ldr      r1, [pc, #0xa4]          ; 0223E7CE 2949
	ldr      r0, [pc, #0x98]          ; 0223E7D0 2648
	str      r1, [r0, #0x10]          ; 0223E7D2 0161
.loc_0223E7D4:
	cmp      r4, #0                   ; 0223E7D4 002c
	beq      .loc_0223E812            ; 0223E7D6 1cd0
	cmp      r6, #0                   ; 0223E7D8 002e
	ble      .loc_0223E812            ; 0223E7DA 1add
	cmp      r6, #0x20                ; 0223E7DC 202e
	bgt      .loc_0223E812            ; 0223E7DE 18dc
	movs     r0, #0                   ; 0223E7E0 0020
	cmp      r6, #0                   ; 0223E7E2 002e
	ble      .loc_0223E7F6            ; 0223E7E4 07dd
	ldr      r2, [pc, #0x90]          ; 0223E7E6 244a
.loc_0223E7E8:
	ldrb     r1, [r4]                 ; 0223E7E8 2178
	adds     r0, r0, #1               ; 0223E7EA 401c
	adds     r4, r4, #1               ; 0223E7EC 641c
	strb     r1, [r2]                 ; 0223E7EE 1170
	adds     r2, r2, #1               ; 0223E7F0 521c
	cmp      r0, r6                   ; 0223E7F2 b042
	blt      .loc_0223E7E8            ; 0223E7F4 f8db
.loc_0223E7F6:
	cmp      r0, #0x20                ; 0223E7F6 2028
	bge      .loc_0223E80A            ; 0223E7F8 07da
	ldr      r1, [pc, #0x7c]          ; 0223E7FA 1f49
	adds     r2, r1, r0               ; 0223E7FC 0a18
	movs     r1, #0                   ; 0223E7FE 0021
.loc_0223E800:
	adds     r0, r0, #1               ; 0223E800 401c
	strb     r1, [r2]                 ; 0223E802 1170
	adds     r2, r2, #1               ; 0223E804 521c
	cmp      r0, #0x20                ; 0223E806 2028
	blt      .loc_0223E800            ; 0223E808 fadb
.loc_0223E80A:
	ldr      r1, [pc, #0x6c]          ; 0223E80A 1b49
	ldr      r0, [pc, #0x5c]          ; 0223E80C 1748
	str      r1, [r0, #0x14]          ; 0223E80E 4161
	b        .loc_0223E822            ; 0223E810 07e0
.loc_0223E812:
	ldr      r0, [pc, #0x64]          ; 0223E812 1948
	movs     r1, #0xff                ; 0223E814 ff21
	movs     r2, #0x20                ; 0223E816 2022
	blx      MiCpuFill8               ; 0223E818 c9f5b6eb
	; ptr 0x0211C2B4
	ldr      r1, [pc, #0x5c]          ; 0223E81C 1749
	ldr      r0, [pc, #0x4c]          ; 0223E81E 1348
	str      r1, [r0, #0x14]          ; 0223E820 4161
.loc_0223E822:
	ldr      r2, [pc, #0x48]          ; 0223E822 124a
	ldr      r0, [r2, #0x18]          ; 0223E824 9069
	cmp      r0, #3                   ; 0223E826 0328
	bne      .loc_0223E848            ; 0223E828 0ed1
	ldr      r0, [r2, #0x10]          ; 0223E82A 1069
	ldr      r1, [r2, #0x14]          ; 0223E82C 5169
	ldr      r2, [r2, #4]             ; 0223E82E 5268
	blx      Timer_0204E0B0           ; 0223E830 0ff63eec
	cmp      r0, #3                   ; 0223E834 0328
	bne      .loc_0223E860            ; 0223E836 13d1
	ldr      r0, [pc, #0x30]          ; 0223E838 0c48
	movs     r1, #6                   ; 0223E83A 0621
	str      r1, [r0, #0x18]          ; 0223E83C 8161
	adds     r0, r7, #0               ; 0223E83E 381c
	blx      OsRestoreIrq             ; 0223E840 c8f562ed
	movs     r0, #1                   ; 0223E844 0120
	pop      {r3, r4, r5, r6, r7, pc} ; 0223E846 f8bd
.loc_0223E848:
	bl       Sub_0223E6E4             ; 0223E848 fff74cff
	cmp      r0, #1                   ; 0223E84C 0128
	bne      .loc_0223E860            ; 0223E84E 07d1
	ldr      r0, [pc, #0x18]          ; 0223E850 0648
	movs     r1, #6                   ; 0223E852 0621
	str      r1, [r0, #0x18]          ; 0223E854 8161
	adds     r0, r7, #0               ; 0223E856 381c
	blx      OsRestoreIrq             ; 0223E858 c8f556ed
	movs     r0, #1                   ; 0223E85C 0120
	pop      {r3, r4, r5, r6, r7, pc} ; 0223E85E f8bd
.loc_0223E860:
	adds     r0, r7, #0               ; 0223E860 381c
	blx      OsRestoreIrq             ; 0223E862 c8f552ed
	movs     r0, #0                   ; 0223E866 0020
	pop      {r3, r4, r5, r6, r7, pc} ; 0223E868 f8bd
	.hword   0x46C0              ; 0223E86A
	.word    0x02262980          ; 0223E86C
	.word    0x022629A8          ; 0223E870
	.word    0x0211C2AC          ; 0223E874
	.word    0x022629B0          ; 0223E878
	.word    0x0211C2B4          ; 0223E87C


Sub_0223E880::
; Leaf function (calls nothing)
; thumb at 0x0223E880, 0x3C bytes
; called from 1 known site(s)
	.thumb
	push     {r4, lr}                 ; 0223E880 10b5
	blx      OsDisableIrq             ; 0223E882 c8f538ed
	adds     r4, r0, #0               ; 0223E886 041c
	ldr      r0, [pc, #0x2c]          ; 0223E888 0b48
	ldr      r0, [r0, #0x18]          ; 0223E88A 8069
	cmp      r0, #5                   ; 0223E88C 0528
	bne      .loc_0223E8AE            ; 0223E88E 0ed1
	movs     r0, #0                   ; 0223E890 0020
	adds     r1, r0, #0               ; 0223E892 011c
	adds     r2, r0, #0               ; 0223E894 021c
	blx      Timer_0204E0B0           ; 0223E896 0ff60cec
	cmp      r0, #3                   ; 0223E89A 0328
	bne      .loc_0223E8AE            ; 0223E89C 07d1
	ldr      r0, [pc, #0x18]          ; 0223E89E 0648
	movs     r1, #4                   ; 0223E8A0 0421
	str      r1, [r0, #0x18]          ; 0223E8A2 8161
	adds     r0, r4, #0               ; 0223E8A4 201c
	blx      OsRestoreIrq             ; 0223E8A6 c8f530ed
	movs     r0, #1                   ; 0223E8AA 0120
	pop      {r4, pc}                 ; 0223E8AC 10bd
.loc_0223E8AE:
	adds     r0, r4, #0               ; 0223E8AE 201c
	blx      OsRestoreIrq             ; 0223E8B0 c8f52aed
	movs     r0, #0                   ; 0223E8B4 0020
	pop      {r4, pc}                 ; 0223E8B6 10bd
	.word    0x02262980          ; 0223E8B8


Sub_0223E8BC::
; Leaf function (calls nothing)
; thumb at 0x0223E8BC, 0x38 bytes
; called from 1 known site(s)
	.thumb
	push     {r4, lr}                 ; 0223E8BC 10b5
	blx      OsDisableIrq             ; 0223E8BE c8f51aed
	adds     r4, r0, #0               ; 0223E8C2 041c
	ldr      r0, [pc, #0x28]          ; 0223E8C4 0a48
	ldr      r0, [r0, #0x18]          ; 0223E8C6 8069
	cmp      r0, #7                   ; 0223E8C8 0728
	bne      .loc_0223E8E4            ; 0223E8CA 0bd1
	blx      Timer_0204E390           ; 0223E8CC 0ff660ed
	cmp      r0, #3                   ; 0223E8D0 0328
	bne      .loc_0223E8E4            ; 0223E8D2 07d1
	ldr      r0, [pc, #0x18]          ; 0223E8D4 0648
	movs     r1, #4                   ; 0223E8D6 0421
	str      r1, [r0, #0x18]          ; 0223E8D8 8161
	adds     r0, r4, #0               ; 0223E8DA 201c
	blx      OsRestoreIrq             ; 0223E8DC c8f514ed
	movs     r0, #1                   ; 0223E8E0 0120
	pop      {r4, pc}                 ; 0223E8E2 10bd
.loc_0223E8E4:
	adds     r0, r4, #0               ; 0223E8E4 201c
	blx      OsRestoreIrq             ; 0223E8E6 c8f510ed
	movs     r0, #0                   ; 0223E8EA 0020
	pop      {r4, pc}                 ; 0223E8EC 10bd
	.hword   0x46C0              ; 0223E8EE
	.word    0x02262980          ; 0223E8F0


Sub_0223E8F4::
; General logic (not yet identified)
; thumb at 0x0223E8F4, 0x58 bytes
; calls: Sub_0223E6E4
; called from 1 known site(s)
	.thumb
	push     {r4, lr}                 ; 0223E8F4 10b5
	blx      OsDisableIrq             ; 0223E8F6 c8f5feec
	adds     r4, r0, #0               ; 0223E8FA 041c
	ldr      r0, [pc, #0x48]          ; 0223E8FC 1248
	ldr      r0, [r0, #0x18]          ; 0223E8FE 8069
	cmp      r0, #3                   ; 0223E900 0328
	bne      .loc_0223E926            ; 0223E902 10d1
	blx      Timer_0204E018           ; 0223E904 0ff688eb
	cmp      r0, #3                   ; 0223E908 0328
	beq      .loc_0223E916            ; 0223E90A 04d0
	adds     r0, r4, #0               ; 0223E90C 201c
	blx      OsRestoreIrq             ; 0223E90E c8f5fcec
	movs     r0, #0                   ; 0223E912 0020
	pop      {r4, pc}                 ; 0223E914 10bd
.loc_0223E916:
	ldr      r0, [pc, #0x30]          ; 0223E916 0c48
	movs     r1, #2                   ; 0223E918 0221
	str      r1, [r0, #0x18]          ; 0223E91A 8161
	adds     r0, r4, #0               ; 0223E91C 201c
	blx      OsRestoreIrq             ; 0223E91E c8f5f4ec
	movs     r0, #1                   ; 0223E922 0120
	pop      {r4, pc}                 ; 0223E924 10bd
.loc_0223E926:
	bl       Sub_0223E6E4             ; 0223E926 fff7ddfe
	cmp      r0, #1                   ; 0223E92A 0128
	bne      .loc_0223E93E            ; 0223E92C 07d1
	ldr      r0, [pc, #0x18]          ; 0223E92E 0648
	movs     r1, #2                   ; 0223E930 0221
	str      r1, [r0, #0x18]          ; 0223E932 8161
	adds     r0, r4, #0               ; 0223E934 201c
	blx      OsRestoreIrq             ; 0223E936 c8f5e8ec
	movs     r0, #1                   ; 0223E93A 0120
	pop      {r4, pc}                 ; 0223E93C 10bd
.loc_0223E93E:
	adds     r0, r4, #0               ; 0223E93E 201c
	blx      OsRestoreIrq             ; 0223E940 c8f5e2ec
	movs     r0, #0                   ; 0223E944 0020
	pop      {r4, pc}                 ; 0223E946 10bd
	.word    0x02262980          ; 0223E948


Sub_0223E94C::
; General logic (not yet identified)
; thumb at 0x0223E94C, 0x84 bytes
; calls: Sub_0223E6E4
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223E94C f8b5
	adds     r7, r0, #0               ; 0223E94E 071c
	adds     r5, r1, #0               ; 0223E950 0d1c
	adds     r6, r2, #0               ; 0223E952 161c
	blx      OsDisableIrq             ; 0223E954 c8f5ceec
	ldr      r1, [pc, #0x70]          ; 0223E958 1c49
	adds     r4, r0, #0               ; 0223E95A 041c
	str      r6, [r1, #0xc]           ; 0223E95C ce60
	cmp      r5, #0                   ; 0223E95E 002d
	beq      .loc_0223E96E            ; 0223E960 05d0
	ldr      r1, [r1, #0x24]          ; 0223E962 496a
	adds     r0, r5, #0               ; 0223E964 281c
	movs     r2, #0x50                ; 0223E966 5022
	blx      MiCpuCopy8               ; 0223E968 c9f5caeb
	b        .loc_0223E978            ; 0223E96C 04e0
.loc_0223E96E:
	ldr      r0, [r1, #0x24]          ; 0223E96E 486a
	movs     r1, #0                   ; 0223E970 0021
	movs     r2, #0x50                ; 0223E972 5022
	blx      MiCpuFill8               ; 0223E974 c9f508eb
.loc_0223E978:
	ldr      r1, [pc, #0x50]          ; 0223E978 1449
	adds     r0, r7, #0               ; 0223E97A 381c
	ldr      r1, [r1, #0x20]          ; 0223E97C 096a
	movs     r2, #0xc0                ; 0223E97E c022
	blx      Memcpy_02007ED8          ; 0223E980 c9f5aaea
	bl       Sub_0223E6E4             ; 0223E984 fff7aefe
	cmp      r0, #1                   ; 0223E988 0128
	bne      .loc_0223E99C            ; 0223E98A 07d1
	ldr      r0, [pc, #0x3c]          ; 0223E98C 0f48
	movs     r1, #8                   ; 0223E98E 0821
	str      r1, [r0, #0x18]          ; 0223E990 8161
	adds     r0, r4, #0               ; 0223E992 201c
	blx      OsRestoreIrq             ; 0223E994 c8f5b8ec
	movs     r0, #1                   ; 0223E998 0120
	pop      {r3, r4, r5, r6, r7, pc} ; 0223E99A f8bd
.loc_0223E99C:
	ldr      r2, [pc, #0x2c]          ; 0223E99C 0b4a
	ldr      r0, [r2, #0x18]          ; 0223E99E 9069
	cmp      r0, #3                   ; 0223E9A0 0328
	bne      .loc_0223E9C2            ; 0223E9A2 0ed1
	ldr      r0, [r2, #0x20]          ; 0223E9A4 106a
	ldr      r1, [r2, #0x24]          ; 0223E9A6 516a
	ldr      r2, [r2, #0xc]           ; 0223E9A8 d268
	blx      Timer_0204E1E0           ; 0223E9AA 0ff61aec
	cmp      r0, #3                   ; 0223E9AE 0328
	bne      .loc_0223E9C2            ; 0223E9B0 07d1
	ldr      r0, [pc, #0x18]          ; 0223E9B2 0648
	movs     r1, #8                   ; 0223E9B4 0821
	str      r1, [r0, #0x18]          ; 0223E9B6 8161
	adds     r0, r4, #0               ; 0223E9B8 201c
	blx      OsRestoreIrq             ; 0223E9BA c8f5a6ec
	movs     r0, #1                   ; 0223E9BE 0120
	pop      {r3, r4, r5, r6, r7, pc} ; 0223E9C0 f8bd
.loc_0223E9C2:
	adds     r0, r4, #0               ; 0223E9C2 201c
	blx      OsRestoreIrq             ; 0223E9C4 c8f5a0ec
	movs     r0, #0                   ; 0223E9C8 0020
	pop      {r3, r4, r5, r6, r7, pc} ; 0223E9CA f8bd
	.word    0x02262980          ; 0223E9CC


WifiSub_0223E9D0::
; Leaf function (calls nothing)
; thumb at 0x0223E9D0, 0xB8 bytes
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223E9D0 f8b5
	adds     r5, r1, #0               ; 0223E9D2 0d1c
	adds     r7, r0, #0               ; 0223E9D4 071c
	str      r2, [sp]                 ; 0223E9D6 0092
	blx      OsDisableIrq             ; 0223E9D8 c8f58cec
	adds     r4, r0, #0               ; 0223E9DC 041c
	adds     r0, r5, #0               ; 0223E9DE 281c
	ldr      r2, [pc, #0x98]          ; 0223E9E0 264a
	adds     r0, #0x53                ; 0223E9E2 5330
	movs     r1, #3                   ; 0223E9E4 0321
	bics     r0, r1                   ; 0223E9E6 8843
	adds     r6, r0, #0               ; 0223E9E8 061c
	str      r5, [r2, #0x24]          ; 0223E9EA 5562
	adds     r6, #0x2f                ; 0223E9EC 2f36
	movs     r1, #0x1f                ; 0223E9EE 1f21
	ldr      r3, [pc, #0x8c]          ; 0223E9F0 234b
	str      r0, [r2, #8]             ; 0223E9F2 9060
	bics     r6, r1                   ; 0223E9F4 8e43
	str      r6, [r2]                 ; 0223E9F6 1660
	adds     r6, r6, r3               ; 0223E9F8 f618
	bics     r6, r1                   ; 0223E9FA 8e43
	str      r6, [r2, #0x20]          ; 0223E9FC 1662
	adds     r6, #0xdf                ; 0223E9FE df36
	bics     r6, r1                   ; 0223EA00 8e43
	str      r6, [r0, #4]             ; 0223EA02 4660
	ldr      r1, [sp]                 ; 0223EA04 0099
	ldr      r0, [r2, #8]             ; 0223EA06 9068
	adds     r5, r5, r1               ; 0223EA08 6d18
	ldr      r1, [r0, #4]             ; 0223EA0A 4168
	subs     r1, r5, r1               ; 0223EA0C 691a
	str      r1, [r0, #8]             ; 0223EA0E 8160
	ldr      r0, [r2, #8]             ; 0223EA10 9068
	movs     r1, #0                   ; 0223EA12 0021
	str      r1, [r0, #0xc]           ; 0223EA14 c160
	ldr      r0, [r2, #8]             ; 0223EA16 9068
	movs     r1, #3                   ; 0223EA18 0321
	str      r1, [r0]                 ; 0223EA1A 0160
	str      r7, [r2, #0x1c]          ; 0223EA1C d761
	ldr      r0, [r2, #0x18]          ; 0223EA1E 9069
	cmp      r0, #0                   ; 0223EA20 0028
	bne      .loc_0223EA42            ; 0223EA22 0ed1
	subs     r3, #0x1f                ; 0223EA24 1f3b
	ldr      r0, [r2]                 ; 0223EA26 1068
	adds     r1, r3, #0               ; 0223EA28 191c
	blx      Thunk_0204DD40           ; 0223EA2A 0ff68ae9
	cmp      r0, #0                   ; 0223EA2E 0028
	beq      .loc_0223EA3C            ; 0223EA30 04d0
	adds     r0, r4, #0               ; 0223EA32 201c
	blx      OsRestoreIrq             ; 0223EA34 c8f568ec
	movs     r0, #0                   ; 0223EA38 0020
	pop      {r3, r4, r5, r6, r7, pc} ; 0223EA3A f8bd
.loc_0223EA3C:
	ldr      r0, [pc, #0x3c]          ; 0223EA3C 0f48
	movs     r1, #1                   ; 0223EA3E 0121
	str      r1, [r0, #0x18]          ; 0223EA40 8161
.loc_0223EA42:
	ldr      r0, [pc, #0x38]          ; 0223EA42 0e48
	ldr      r1, [r0, #0x18]          ; 0223EA44 8169
	cmp      r1, #1                   ; 0223EA46 0129
	bne      .loc_0223EA70            ; 0223EA48 12d1
	ldr      r0, [r0, #8]             ; 0223EA4A 8068
	; func pointer
	ldr      r1, [pc, #0x34]          ; 0223EA4C 0d49
	blx      Sub_0204DF4C             ; 0223EA4E 0ff67eea
	cmp      r0, #3                   ; 0223EA52 0328
	beq      .loc_0223EA60            ; 0223EA54 04d0
	adds     r0, r4, #0               ; 0223EA56 201c
	blx      OsRestoreIrq             ; 0223EA58 c8f556ec
	movs     r0, #0                   ; 0223EA5C 0020
	pop      {r3, r4, r5, r6, r7, pc} ; 0223EA5E f8bd
.loc_0223EA60:
	ldr      r0, [pc, #0x18]          ; 0223EA60 0648
	movs     r1, #4                   ; 0223EA62 0421
	str      r1, [r0, #0x18]          ; 0223EA64 8161
	adds     r0, r4, #0               ; 0223EA66 201c
	blx      OsRestoreIrq             ; 0223EA68 c8f54eec
	movs     r0, #1                   ; 0223EA6C 0120
	pop      {r3, r4, r5, r6, r7, pc} ; 0223EA6E f8bd
.loc_0223EA70:
	adds     r0, r4, #0               ; 0223EA70 201c
	blx      OsRestoreIrq             ; 0223EA72 c8f54aec
	movs     r0, #0                   ; 0223EA76 0020
	pop      {r3, r4, r5, r6, r7, pc} ; 0223EA78 f8bd
	.hword   0x46C0              ; 0223EA7A
	.word    0x02262980          ; 0223EA7C
	.word    0x0000231F          ; 0223EA80
	; func pointer -> Sub_0223E42C
	.word    0x0223E42D          ; 0223EA84


Sub_0223EA88::
; Leaf function (calls nothing)
; thumb at 0x0223EA88, 0x30C bytes
; called from 0 known site(s)
	.thumb
	push     {r3, lr}                 ; 0223EA88 08b5
	cmp      r0, #0                   ; 0223EA8A 0028
	bne      .loc_0223EA90            ; 0223EA8C 00d1
	b        .loc_0223ED8A            ; 0223EA8E 7ce1
.loc_0223EA90:
	movs     r1, #0                   ; 0223EA90 0021
	ldrsh    r2, [r0, r1]             ; 0223EA92 425e
	cmp      r2, #9                   ; 0223EA94 092a
	bls      .loc_0223EA9A            ; 0223EA96 00d9
	b        .loc_0223ED7C            ; 0223EA98 70e1
.loc_0223EA9A:
	adds     r2, r2, r2               ; 0223EA9A 9218
	add      r2, pc                   ; 0223EA9C 7a44
	ldrh     r2, [r2, #6]             ; 0223EA9E d288
	lsls     r2, r2, #0x10            ; 0223EAA0 1204
	asrs     r2, r2, #0x10            ; 0223EAA2 1214
	add      pc, r2                   ; 0223EAA4 9744
	.hword   0x02D4              ; 0223EAA6
	.word    0x02620012          ; 0223EAA8
	.word    0x01060098          ; 0223EAAC
	.word    0x01AE00D0          ; 0223EAB0
	.word    0x02B4029E          ; 0223EAB4
	.hword   0x02C2              ; 0223EAB8
.loc_0223EABA:
	movs     r2, #2                   ; 0223EABA 0222
	ldrsh    r0, [r0, r2]             ; 0223EABC 805e
	cmp      r0, #0                   ; 0223EABE 0028
	bne      .loc_0223EB2C            ; 0223EAC0 34d1
	ldr      r2, [pc, #0x2c8]         ; 0223EAC2 b24a
	ldr      r0, [r2, #0x2c]          ; 0223EAC4 d06a
	cmp      r0, #4                   ; 0223EAC6 0428
	bne      .loc_0223EADC            ; 0223EAC8 08d1
	movs     r0, #3                   ; 0223EACA 0320
	str      r0, [r2, #0x2c]          ; 0223EACC d062
	ldr      r0, [pc, #0x2c0]         ; 0223EACE b048
	ldr      r2, [r0]                 ; 0223EAD0 0268
	cmp      r2, #0                   ; 0223EAD2 002a
	beq      .loc_0223EB70            ; 0223EAD4 4cd0
	movs     r0, #6                   ; 0223EAD6 0620
	blx      r2                       ; 0223EAD8 9047
	pop      {r3, pc}                 ; 0223EADA 08bd
.loc_0223EADC:
	cmp      r0, #6                   ; 0223EADC 0628
	bne      .loc_0223EB04            ; 0223EADE 11d1
	ldr      r0, [r2, #0x44]          ; 0223EAE0 506c
	ldr      r1, [r2, #0x48]          ; 0223EAE2 916c
	ldr      r2, [r2, #0x60]          ; 0223EAE4 126e
	blx      Timer_0204E0B0           ; 0223EAE6 0ff6e4ea
	cmp      r0, #3                   ; 0223EAEA 0328
	beq      .loc_0223EB70            ; 0223EAEC 40d0
	ldr      r0, [pc, #0x29c]         ; 0223EAEE a748
	movs     r1, #3                   ; 0223EAF0 0321
	str      r1, [r0, #0x2c]          ; 0223EAF2 c162
	ldr      r0, [pc, #0x298]         ; 0223EAF4 a648
	ldr      r2, [r0]                 ; 0223EAF6 0268
	cmp      r2, #0                   ; 0223EAF8 002a
	beq      .loc_0223EB70            ; 0223EAFA 39d0
	movs     r0, #2                   ; 0223EAFC 0220
	movs     r1, #0                   ; 0223EAFE 0021
	blx      r2                       ; 0223EB00 9047
	pop      {r3, pc}                 ; 0223EB02 08bd
.loc_0223EB04:
	cmp      r0, #8                   ; 0223EB04 0828
	bne      .loc_0223EB70            ; 0223EB06 33d1
	ldr      r0, [r2, #0x4c]          ; 0223EB08 d06c
	ldr      r1, [r2, #0x28]          ; 0223EB0A 916a
	ldr      r2, [r2, #0x58]          ; 0223EB0C 926d
	blx      Timer_0204E1E0           ; 0223EB0E 0ff668eb
	cmp      r0, #3                   ; 0223EB12 0328
	beq      .loc_0223EB70            ; 0223EB14 2cd0
	ldr      r0, [pc, #0x274]         ; 0223EB16 9d48
	movs     r1, #3                   ; 0223EB18 0321
	str      r1, [r0, #0x2c]          ; 0223EB1A c162
	ldr      r0, [pc, #0x270]         ; 0223EB1C 9c48
	ldr      r2, [r0]                 ; 0223EB1E 0268
	cmp      r2, #0                   ; 0223EB20 002a
	beq      .loc_0223EB70            ; 0223EB22 25d0
	movs     r0, #2                   ; 0223EB24 0220
	movs     r1, #0                   ; 0223EB26 0021
	blx      r2                       ; 0223EB28 9047
	pop      {r3, pc}                 ; 0223EB2A 08bd
.loc_0223EB2C:
	ldr      r0, [pc, #0x25c]         ; 0223EB2C 9748
	movs     r3, #1                   ; 0223EB2E 0123
	str      r3, [r0, #0x2c]          ; 0223EB30 c362
	ldr      r0, [pc, #0x25c]         ; 0223EB32 9748
	ldr      r3, [r0]                 ; 0223EB34 0368
	cmp      r3, #0                   ; 0223EB36 002b
	beq      .loc_0223EB70            ; 0223EB38 1ad0
	adds     r0, r2, #0               ; 0223EB3A 101c
	blx      r3                       ; 0223EB3C 9847
	pop      {r3, pc}                 ; 0223EB3E 08bd
.loc_0223EB40:
	movs     r2, #2                   ; 0223EB40 0222
	ldrsh    r0, [r0, r2]             ; 0223EB42 805e
	cmp      r0, #0                   ; 0223EB44 0028
	bne      .loc_0223EB62            ; 0223EB46 0cd1
	ldr      r0, [pc, #0x240]         ; 0223EB48 9048
	ldr      r2, [r0, #0x2c]          ; 0223EB4A c26a
	cmp      r2, #6                   ; 0223EB4C 062a
	bne      .loc_0223EB70            ; 0223EB4E 0fd1
	movs     r2, #5                   ; 0223EB50 0522
	str      r2, [r0, #0x2c]          ; 0223EB52 c262
	ldr      r0, [pc, #0x238]         ; 0223EB54 8e48
	ldr      r2, [r0]                 ; 0223EB56 0268
	cmp      r2, #0                   ; 0223EB58 002a
	beq      .loc_0223EB70            ; 0223EB5A 09d0
	movs     r0, #8                   ; 0223EB5C 0820
	blx      r2                       ; 0223EB5E 9047
	pop      {r3, pc}                 ; 0223EB60 08bd
.loc_0223EB62:
	ldr      r0, [pc, #0x228]         ; 0223EB62 8a48
	movs     r2, #3                   ; 0223EB64 0322
	str      r2, [r0, #0x2c]          ; 0223EB66 c262
	ldr      r0, [pc, #0x224]         ; 0223EB68 8948
	ldr      r2, [r0]                 ; 0223EB6A 0268
	cmp      r2, #0                   ; 0223EB6C 002a
	bne      .loc_0223EB72            ; 0223EB6E 00d1
.loc_0223EB70:
	b        .loc_0223ED8A            ; 0223EB70 0be1
.loc_0223EB72:
	movs     r0, #9                   ; 0223EB72 0920
	blx      r2                       ; 0223EB74 9047
	pop      {r3, pc}                 ; 0223EB76 08bd
.loc_0223EB78:
	movs     r2, #2                   ; 0223EB78 0222
	ldrsh    r0, [r0, r2]             ; 0223EB7A 805e
	cmp      r0, #0                   ; 0223EB7C 0028
	bne      .loc_0223EB9A            ; 0223EB7E 0cd1
	ldr      r0, [pc, #0x208]         ; 0223EB80 8248
	ldr      r2, [r0, #0x2c]          ; 0223EB82 c26a
	cmp      r2, #8                   ; 0223EB84 082a
	bne      .loc_0223EC72            ; 0223EB86 74d1
	movs     r2, #7                   ; 0223EB88 0722
	str      r2, [r0, #0x2c]          ; 0223EB8A c262
	ldr      r0, [pc, #0x200]         ; 0223EB8C 8048
	ldr      r2, [r0]                 ; 0223EB8E 0268
	cmp      r2, #0                   ; 0223EB90 002a
	beq      .loc_0223EC72            ; 0223EB92 6ed0
	movs     r0, #0xc                 ; 0223EB94 0c20
	blx      r2                       ; 0223EB96 9047
	pop      {r3, pc}                 ; 0223EB98 08bd
.loc_0223EB9A:
	ldr      r0, [pc, #0x1f0]         ; 0223EB9A 7c48
	movs     r2, #3                   ; 0223EB9C 0322
	str      r2, [r0, #0x2c]          ; 0223EB9E c262
	ldr      r0, [pc, #0x1ec]         ; 0223EBA0 7b48
	ldr      r2, [r0]                 ; 0223EBA2 0268
	cmp      r2, #0                   ; 0223EBA4 002a
	beq      .loc_0223EC72            ; 0223EBA6 64d0
	movs     r0, #0xd                 ; 0223EBA8 0d20
	blx      r2                       ; 0223EBAA 9047
	pop      {r3, pc}                 ; 0223EBAC 08bd
.loc_0223EBAE:
	movs     r2, #2                   ; 0223EBAE 0222
	ldrsh    r0, [r0, r2]             ; 0223EBB0 805e
	cmp      r0, #0                   ; 0223EBB2 0028
	bne      .loc_0223EC42            ; 0223EBB4 45d1
	ldr      r2, [pc, #0x1d4]         ; 0223EBB6 754a
	ldr      r0, [r2, #0x2c]          ; 0223EBB8 d06a
	cmp      r0, #4                   ; 0223EBBA 0428
	bne      .loc_0223EBD0            ; 0223EBBC 08d1
	movs     r0, #3                   ; 0223EBBE 0320
	str      r0, [r2, #0x2c]          ; 0223EBC0 d062
	ldr      r0, [pc, #0x1cc]         ; 0223EBC2 7348
	ldr      r2, [r0]                 ; 0223EBC4 0268
	cmp      r2, #0                   ; 0223EBC6 002a
	beq      .loc_0223EC72            ; 0223EBC8 53d0
	movs     r0, #0xa                 ; 0223EBCA 0a20
	blx      r2                       ; 0223EBCC 9047
	pop      {r3, pc}                 ; 0223EBCE 08bd
.loc_0223EBD0:
	cmp      r0, #6                   ; 0223EBD0 0628
	bne      .loc_0223EBF8            ; 0223EBD2 11d1
	ldr      r0, [r2, #0x44]          ; 0223EBD4 506c
	ldr      r1, [r2, #0x48]          ; 0223EBD6 916c
	ldr      r2, [r2, #0x60]          ; 0223EBD8 126e
	blx      Timer_0204E0B0           ; 0223EBDA 0ff66aea
	cmp      r0, #3                   ; 0223EBDE 0328
	beq      .loc_0223EC72            ; 0223EBE0 47d0
	ldr      r0, [pc, #0x1a8]         ; 0223EBE2 6a48
	movs     r1, #3                   ; 0223EBE4 0321
	str      r1, [r0, #0x2c]          ; 0223EBE6 c162
	ldr      r0, [pc, #0x1a4]         ; 0223EBE8 6948
	ldr      r2, [r0]                 ; 0223EBEA 0268
	cmp      r2, #0                   ; 0223EBEC 002a
	beq      .loc_0223EC72            ; 0223EBEE 40d0
	movs     r0, #2                   ; 0223EBF0 0220
	movs     r1, #0                   ; 0223EBF2 0021
	blx      r2                       ; 0223EBF4 9047
	pop      {r3, pc}                 ; 0223EBF6 08bd
.loc_0223EBF8:
	cmp      r0, #2                   ; 0223EBF8 0228
	bne      .loc_0223EC1A            ; 0223EBFA 0ed1
	blx      Timer_0204E018           ; 0223EBFC 0ff60cea
	cmp      r0, #3                   ; 0223EC00 0328
	beq      .loc_0223EC72            ; 0223EC02 36d0
	ldr      r0, [pc, #0x184]         ; 0223EC04 6148
	movs     r1, #3                   ; 0223EC06 0321
	str      r1, [r0, #0x2c]          ; 0223EC08 c162
	ldr      r0, [pc, #0x184]         ; 0223EC0A 6148
	ldr      r2, [r0]                 ; 0223EC0C 0268
	cmp      r2, #0                   ; 0223EC0E 002a
	beq      .loc_0223EC72            ; 0223EC10 2fd0
	movs     r0, #2                   ; 0223EC12 0220
	movs     r1, #0                   ; 0223EC14 0021
	blx      r2                       ; 0223EC16 9047
	pop      {r3, pc}                 ; 0223EC18 08bd
.loc_0223EC1A:
	cmp      r0, #8                   ; 0223EC1A 0828
	bne      .loc_0223EC72            ; 0223EC1C 29d1
	ldr      r0, [r2, #0x4c]          ; 0223EC1E d06c
	ldr      r1, [r2, #0x28]          ; 0223EC20 916a
	ldr      r2, [r2, #0x58]          ; 0223EC22 926d
	blx      Timer_0204E1E0           ; 0223EC24 0ff6dcea
	cmp      r0, #3                   ; 0223EC28 0328
	beq      .loc_0223EC72            ; 0223EC2A 22d0
	ldr      r0, [pc, #0x15c]         ; 0223EC2C 5748
	movs     r1, #3                   ; 0223EC2E 0321
	str      r1, [r0, #0x2c]          ; 0223EC30 c162
	ldr      r0, [pc, #0x15c]         ; 0223EC32 5748
	ldr      r2, [r0]                 ; 0223EC34 0268
	cmp      r2, #0                   ; 0223EC36 002a
	beq      .loc_0223EC72            ; 0223EC38 1bd0
	movs     r0, #2                   ; 0223EC3A 0220
	movs     r1, #0                   ; 0223EC3C 0021
	blx      r2                       ; 0223EC3E 9047
	pop      {r3, pc}                 ; 0223EC40 08bd
.loc_0223EC42:
	ldr      r0, [pc, #0x148]         ; 0223EC42 5248
	movs     r2, #3                   ; 0223EC44 0322
	str      r2, [r0, #0x2c]          ; 0223EC46 c262
	ldr      r0, [pc, #0x144]         ; 0223EC48 5148
	ldr      r2, [r0]                 ; 0223EC4A 0268
	cmp      r2, #0                   ; 0223EC4C 002a
	beq      .loc_0223EC72            ; 0223EC4E 10d0
	movs     r0, #0xb                 ; 0223EC50 0b20
	blx      r2                       ; 0223EC52 9047
	pop      {r3, pc}                 ; 0223EC54 08bd
.loc_0223EC56:
	movs     r2, #2                   ; 0223EC56 0222
	ldrsh    r0, [r0, r2]             ; 0223EC58 805e
	cmp      r0, #0                   ; 0223EC5A 0028
	bne      .loc_0223ECF6            ; 0223EC5C 4bd1
	ldr      r2, [pc, #0x12c]         ; 0223EC5E 4b4a
	ldr      r0, [r2, #0x2c]          ; 0223EC60 d06a
	cmp      r0, #4                   ; 0223EC62 0428
	bne      .loc_0223EC7A            ; 0223EC64 09d1
	movs     r0, #3                   ; 0223EC66 0320
	str      r0, [r2, #0x2c]          ; 0223EC68 d062
	ldr      r0, [pc, #0x124]         ; 0223EC6A 4948
	ldr      r2, [r0]                 ; 0223EC6C 0268
	cmp      r2, #0                   ; 0223EC6E 002a
	bne      .loc_0223EC74            ; 0223EC70 00d1
.loc_0223EC72:
	b        .loc_0223ED8A            ; 0223EC72 8ae0
.loc_0223EC74:
	movs     r0, #0xe                 ; 0223EC74 0e20
	blx      r2                       ; 0223EC76 9047
	pop      {r3, pc}                 ; 0223EC78 08bd
.loc_0223EC7A:
	cmp      r0, #6                   ; 0223EC7A 0628
	bne      .loc_0223ECA2            ; 0223EC7C 11d1
	ldr      r0, [r2, #0x44]          ; 0223EC7E 506c
	ldr      r1, [r2, #0x48]          ; 0223EC80 916c
	ldr      r2, [r2, #0x60]          ; 0223EC82 126e
	blx      Timer_0204E0B0           ; 0223EC84 0ff614ea
	cmp      r0, #3                   ; 0223EC88 0328
	beq      .loc_0223ED8A            ; 0223EC8A 7ed0
	ldr      r0, [pc, #0xfc]          ; 0223EC8C 3f48
	movs     r1, #3                   ; 0223EC8E 0321
	str      r1, [r0, #0x2c]          ; 0223EC90 c162
	ldr      r0, [pc, #0xfc]          ; 0223EC92 3f48
	ldr      r2, [r0]                 ; 0223EC94 0268
	cmp      r2, #0                   ; 0223EC96 002a
	beq      .loc_0223ED8A            ; 0223EC98 77d0
	movs     r0, #2                   ; 0223EC9A 0220
	movs     r1, #0                   ; 0223EC9C 0021
	blx      r2                       ; 0223EC9E 9047
	pop      {r3, pc}                 ; 0223ECA0 08bd
.loc_0223ECA2:
	cmp      r0, #2                   ; 0223ECA2 0228
	bne      .loc_0223ECC4            ; 0223ECA4 0ed1
	blx      Timer_0204E018           ; 0223ECA6 0ff6b8e9
	cmp      r0, #3                   ; 0223ECAA 0328
	beq      .loc_0223ED8A            ; 0223ECAC 6dd0
	ldr      r0, [pc, #0xdc]          ; 0223ECAE 3748
	movs     r1, #3                   ; 0223ECB0 0321
	str      r1, [r0, #0x2c]          ; 0223ECB2 c162
	ldr      r0, [pc, #0xd8]          ; 0223ECB4 3648
	ldr      r2, [r0]                 ; 0223ECB6 0268
	cmp      r2, #0                   ; 0223ECB8 002a
	beq      .loc_0223ED8A            ; 0223ECBA 66d0
	movs     r0, #2                   ; 0223ECBC 0220
	movs     r1, #0                   ; 0223ECBE 0021
	blx      r2                       ; 0223ECC0 9047
	pop      {r3, pc}                 ; 0223ECC2 08bd
.loc_0223ECC4:
	cmp      r0, #8                   ; 0223ECC4 0828
	bne      .loc_0223ECEC            ; 0223ECC6 11d1
	ldr      r0, [r2, #0x4c]          ; 0223ECC8 d06c
	ldr      r1, [r2, #0x28]          ; 0223ECCA 916a
	ldr      r2, [r2, #0x58]          ; 0223ECCC 926d
	blx      Timer_0204E1E0           ; 0223ECCE 0ff688ea
	cmp      r0, #3                   ; 0223ECD2 0328
	beq      .loc_0223ED8A            ; 0223ECD4 59d0
	ldr      r0, [pc, #0xb4]          ; 0223ECD6 2d48
	movs     r1, #3                   ; 0223ECD8 0321
	str      r1, [r0, #0x2c]          ; 0223ECDA c162
	ldr      r0, [pc, #0xb0]          ; 0223ECDC 2c48
	ldr      r2, [r0]                 ; 0223ECDE 0268
	cmp      r2, #0                   ; 0223ECE0 002a
	beq      .loc_0223ED8A            ; 0223ECE2 52d0
	movs     r0, #2                   ; 0223ECE4 0220
	movs     r1, #0                   ; 0223ECE6 0021
	blx      r2                       ; 0223ECE8 9047
	pop      {r3, pc}                 ; 0223ECEA 08bd
.loc_0223ECEC:
	cmp      r0, #7                   ; 0223ECEC 0728
	bne      .loc_0223ED8A            ; 0223ECEE 4cd1
	movs     r0, #3                   ; 0223ECF0 0320
	str      r0, [r2, #0x2c]          ; 0223ECF2 d062
	pop      {r3, pc}                 ; 0223ECF4 08bd
.loc_0223ECF6:
	ldr      r0, [pc, #0x94]          ; 0223ECF6 2548
	movs     r2, #3                   ; 0223ECF8 0322
	str      r2, [r0, #0x2c]          ; 0223ECFA c262
	ldr      r0, [pc, #0x90]          ; 0223ECFC 2448
	ldr      r2, [r0]                 ; 0223ECFE 0268
	cmp      r2, #0                   ; 0223ED00 002a
	beq      .loc_0223ED8A            ; 0223ED02 42d0
	movs     r0, #0xf                 ; 0223ED04 0f20
	blx      r2                       ; 0223ED06 9047
	pop      {r3, pc}                 ; 0223ED08 08bd
.loc_0223ED0A:
	movs     r2, #2                   ; 0223ED0A 0222
	ldrsh    r0, [r0, r2]             ; 0223ED0C 805e
	cmp      r0, #0                   ; 0223ED0E 0028
	bne      .loc_0223ED32            ; 0223ED10 0fd1
	ldr      r0, [pc, #0x78]          ; 0223ED12 1e48
	ldr      r0, [r0, #0x2c]          ; 0223ED14 c06a
	cmp      r0, #2                   ; 0223ED16 0228
	bne      .loc_0223ED8A            ; 0223ED18 37d1
	blx      Sub_0204DEBC             ; 0223ED1A 0ff6d0e8
	ldr      r0, [pc, #0x6c]          ; 0223ED1E 1b48
	movs     r1, #0                   ; 0223ED20 0021
	str      r1, [r0, #0x2c]          ; 0223ED22 c162
	ldr      r0, [pc, #0x68]          ; 0223ED24 1a48
	ldr      r2, [r0]                 ; 0223ED26 0268
	cmp      r2, #0                   ; 0223ED28 002a
	beq      .loc_0223ED8A            ; 0223ED2A 2ed0
	movs     r0, #0x14                ; 0223ED2C 1420
	blx      r2                       ; 0223ED2E 9047
	pop      {r3, pc}                 ; 0223ED30 08bd
.loc_0223ED32:
	ldr      r0, [pc, #0x58]          ; 0223ED32 1648
	movs     r3, #3                   ; 0223ED34 0323
	str      r3, [r0, #0x2c]          ; 0223ED36 c362
	ldr      r0, [pc, #0x54]          ; 0223ED38 1548
	ldr      r3, [r0]                 ; 0223ED3A 0368
	cmp      r3, #0                   ; 0223ED3C 002b
	beq      .loc_0223ED8A            ; 0223ED3E 24d0
	adds     r0, r2, #0               ; 0223ED40 101c
	blx      r3                       ; 0223ED42 9847
	pop      {r3, pc}                 ; 0223ED44 08bd
.loc_0223ED46:
	ldr      r0, [pc, #0x44]          ; 0223ED46 1148
	ldr      r0, [r0, #0x2c]          ; 0223ED48 c06a
	cmp      r0, #5                   ; 0223ED4A 0528
	bne      .loc_0223ED8A            ; 0223ED4C 1dd1
	ldr      r0, [pc, #0x40]          ; 0223ED4E 1048
	ldr      r2, [r0]                 ; 0223ED50 0268
	cmp      r2, #0                   ; 0223ED52 002a
	beq      .loc_0223ED8A            ; 0223ED54 19d0
	movs     r0, #5                   ; 0223ED56 0520
	blx      r2                       ; 0223ED58 9047
	pop      {r3, pc}                 ; 0223ED5A 08bd
.loc_0223ED5C:
	ldr      r0, [pc, #0x30]          ; 0223ED5C 0c48
	ldr      r2, [r0]                 ; 0223ED5E 0268
	cmp      r2, #0                   ; 0223ED60 002a
	beq      .loc_0223ED8A            ; 0223ED62 12d0
	movs     r0, #4                   ; 0223ED64 0420
	blx      r2                       ; 0223ED66 9047
	pop      {r3, pc}                 ; 0223ED68 08bd
.loc_0223ED6A:
	ldr      r0, [pc, #0x20]          ; 0223ED6A 0848
	str      r1, [r0, #0x2c]          ; 0223ED6C c162
	ldr      r0, [pc, #0x20]          ; 0223ED6E 0848
	ldr      r2, [r0]                 ; 0223ED70 0268
	cmp      r2, #0                   ; 0223ED72 002a
	beq      .loc_0223ED8A            ; 0223ED74 09d0
	movs     r0, #3                   ; 0223ED76 0320
	blx      r2                       ; 0223ED78 9047
	pop      {r3, pc}                 ; 0223ED7A 08bd
.loc_0223ED7C:
	ldr      r0, [pc, #0x10]          ; 0223ED7C 0448
	ldr      r2, [r0]                 ; 0223ED7E 0268
	cmp      r2, #0                   ; 0223ED80 002a
	beq      .loc_0223ED8A            ; 0223ED82 02d0
	movs     r0, #1                   ; 0223ED84 0120
	movs     r1, #0                   ; 0223ED86 0021
	blx      r2                       ; 0223ED88 9047
.loc_0223ED8A:
	pop      {r3, pc}                 ; 0223ED8A 08bd
	.word    0x022629D0          ; 0223ED8C
	.word    0x02262A50          ; 0223ED90


Sub_0223ED94::
; Leaf function (calls nothing)
; thumb at 0x0223ED94, 0x68 bytes
; called from 3 known site(s)
	.thumb
	push     {r3, lr}                 ; 0223ED94 08b5
	ldr      r1, [pc, #0x5c]          ; 0223ED96 1749
	ldr      r0, [r1, #0x2c]          ; 0223ED98 c86a
	cmp      r0, #8                   ; 0223ED9A 0828
	bhi      .loc_0223EDEA            ; 0223ED9C 25d8
	adds     r0, r0, r0               ; 0223ED9E 0018
	add      r0, pc                   ; 0223EDA0 7844
	ldrh     r0, [r0, #6]             ; 0223EDA2 c088
	lsls     r0, r0, #0x10            ; 0223EDA4 0004
	asrs     r0, r0, #0x10            ; 0223EDA6 0014
	add      pc, r0                   ; 0223EDA8 8744
	.hword   0x003E              ; 0223EDAA
	.word    0x003E002E          ; 0223EDAC
	.word    0x003E003E          ; 0223EDB0
	.word    0x003E0010          ; 0223EDB4
	.word    0x003E0022          ; 0223EDB8
.loc_0223EDBC:
	movs     r0, #0                   ; 0223EDBC 0020
	adds     r1, r0, #0               ; 0223EDBE 011c
	adds     r2, r0, #0               ; 0223EDC0 021c
	blx      Timer_0204E0B0           ; 0223EDC2 0ff676e9
	cmp      r0, #3                   ; 0223EDC6 0328
	beq      .loc_0223EDEE            ; 0223EDC8 11d0
	movs     r0, #0                   ; 0223EDCA 0020
	pop      {r3, pc}                 ; 0223EDCC 08bd
.loc_0223EDCE:
	blx      Timer_0204E390           ; 0223EDCE 0ff6e0ea
	cmp      r0, #3                   ; 0223EDD2 0328
	beq      .loc_0223EDEE            ; 0223EDD4 0bd0
	movs     r0, #0                   ; 0223EDD6 0020
	pop      {r3, pc}                 ; 0223EDD8 08bd
.loc_0223EDDA:
	ldr      r0, [r1, #8]             ; 0223EDDA 8868
	; func pointer
	ldr      r1, [pc, #0x18]          ; 0223EDDC 0649
	blx      Sub_0204DF4C             ; 0223EDDE 0ff6b6e8
	cmp      r0, #3                   ; 0223EDE2 0328
	beq      .loc_0223EDEE            ; 0223EDE4 03d0
	movs     r0, #0                   ; 0223EDE6 0020
	pop      {r3, pc}                 ; 0223EDE8 08bd
.loc_0223EDEA:
	movs     r0, #0                   ; 0223EDEA 0020
	pop      {r3, pc}                 ; 0223EDEC 08bd
.loc_0223EDEE:
	movs     r0, #1                   ; 0223EDEE 0120
	pop      {r3, pc}                 ; 0223EDF0 08bd
	.hword   0x46C0              ; 0223EDF2
	.word    0x022629D0          ; 0223EDF4
	; func pointer -> Sub_0223EA88
	.word    0x0223EA89          ; 0223EDF8


Memcpy_0223EDFC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; thumb at 0x0223EDFC, 0x44 bytes, class: memcpy
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223EDFC f8b5
	adds     r5, r0, #0               ; 0223EDFE 051c
	movs     r0, #1                   ; 0223EE00 0120
	adds     r7, r1, #0               ; 0223EE02 0f1c
	blx      Sub_0204EAC8             ; 0223EE04 0ff660ee
	blx      Sub_0204EA70             ; 0223EE08 0ff632ee
	adds     r6, r0, #0               ; 0223EE0C 061c
	cmp      r6, #0                   ; 0223EE0E 002e
	ble      .loc_0223EE34            ; 0223EE10 10dd
	movs     r4, #0                   ; 0223EE12 0024
	cmp      r6, #0                   ; 0223EE14 002e
	ble      .loc_0223EE34            ; 0223EE16 0ddd
.loc_0223EE18:
	cmp      r4, r7                   ; 0223EE18 bc42
	bge      .loc_0223EE34            ; 0223EE1A 0bda
	lsls     r0, r4, #0x10            ; 0223EE1C 2004
	lsrs     r0, r0, #0x10            ; 0223EE1E 000c
	blx      Thunk_0204EB40           ; 0223EE20 0ff68eee
	adds     r1, r5, #0               ; 0223EE24 291c
	movs     r2, #0xc0                ; 0223EE26 c022
	blx      Memcpy_02007ED8          ; 0223EE28 c9f556e8
	adds     r4, r4, #1               ; 0223EE2C 641c
	adds     r5, #0xc0                ; 0223EE2E c035
	cmp      r4, r6                   ; 0223EE30 b442
	blt      .loc_0223EE18            ; 0223EE32 f1db
.loc_0223EE34:
	movs     r0, #0                   ; 0223EE34 0020
	blx      Sub_0204EAC8             ; 0223EE36 0ff648ee
	adds     r0, r6, #0               ; 0223EE3A 301c
	pop      {r3, r4, r5, r6, r7, pc} ; 0223EE3C f8bd
	.hword   0x0000              ; 0223EE3E


Sub_0223EE40::
; Contains a loop
; thumb at 0x0223EE40, 0xE8 bytes
; calls: Sub_0223ED94
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223EE40 f8b5
	str      r3, [sp]                 ; 0223EE42 0093
	adds     r5, r0, #0               ; 0223EE44 051c
	adds     r4, r1, #0               ; 0223EE46 0c1c
	adds     r6, r2, #0               ; 0223EE48 161c
	blx      OsDisableIrq             ; 0223EE4A c8f554ea
	adds     r7, r0, #0               ; 0223EE4E 071c
	ldr      r1, [pc, #0xc0]          ; 0223EE50 3049
	ldr      r0, [sp]                 ; 0223EE52 0098
	cmp      r5, #0                   ; 0223EE54 002d
	str      r0, [r1, #0x60]          ; 0223EE56 0866
	ldr      r0, [pc, #0xbc]          ; 0223EE58 2f48
	str      r0, [r1, #0x44]          ; 0223EE5A 4864
	beq      .loc_0223EE70            ; 0223EE5C 08d0
	movs     r2, #0                   ; 0223EE5E 0022
.loc_0223EE60:
	ldrb     r1, [r5]                 ; 0223EE60 2978
	adds     r2, r2, #1               ; 0223EE62 521c
	adds     r5, r5, #1               ; 0223EE64 6d1c
	strb     r1, [r0]                 ; 0223EE66 0170
	adds     r0, r0, #1               ; 0223EE68 401c
	cmp      r2, #6                   ; 0223EE6A 062a
	blt      .loc_0223EE60            ; 0223EE6C f8db
	b        .loc_0223EE7E            ; 0223EE6E 06e0
.loc_0223EE70:
	movs     r1, #0xff                ; 0223EE70 ff21
	movs     r2, #6                   ; 0223EE72 0622
	blx      MiCpuFill8               ; 0223EE74 c9f588e8
	; ptr 0x0211C2AC
	ldr      r1, [pc, #0xa0]          ; 0223EE78 2849
	ldr      r0, [pc, #0x98]          ; 0223EE7A 2648
	str      r1, [r0, #0x44]          ; 0223EE7C 4164
.loc_0223EE7E:
	ldr      r2, [pc, #0xa0]          ; 0223EE7E 284a
	ldr      r0, [pc, #0x90]          ; 0223EE80 2448
	cmp      r4, #0                   ; 0223EE82 002c
	str      r2, [r0, #0x48]          ; 0223EE84 8264
	beq      .loc_0223EEBA            ; 0223EE86 18d0
	cmp      r6, #0                   ; 0223EE88 002e
	ble      .loc_0223EEBA            ; 0223EE8A 16dd
	cmp      r6, #0x20                ; 0223EE8C 202e
	bge      .loc_0223EEBA            ; 0223EE8E 14da
	movs     r0, #0                   ; 0223EE90 0020
	cmp      r6, #0                   ; 0223EE92 002e
	ble      .loc_0223EEA4            ; 0223EE94 06dd
.loc_0223EE96:
	ldrb     r1, [r4]                 ; 0223EE96 2178
	adds     r0, r0, #1               ; 0223EE98 401c
	adds     r4, r4, #1               ; 0223EE9A 641c
	strb     r1, [r2]                 ; 0223EE9C 1170
	adds     r2, r2, #1               ; 0223EE9E 521c
	cmp      r0, r6                   ; 0223EEA0 b042
	blt      .loc_0223EE96            ; 0223EEA2 f8db
.loc_0223EEA4:
	cmp      r0, #0x20                ; 0223EEA4 2028
	bge      .loc_0223EECA            ; 0223EEA6 10da
	ldr      r1, [pc, #0x74]          ; 0223EEA8 1d49
	adds     r2, r1, r0               ; 0223EEAA 0a18
	movs     r1, #0                   ; 0223EEAC 0021
.loc_0223EEAE:
	adds     r0, r0, #1               ; 0223EEAE 401c
	strb     r1, [r2]                 ; 0223EEB0 1170
	adds     r2, r2, #1               ; 0223EEB2 521c
	cmp      r0, #0x20                ; 0223EEB4 2028
	blt      .loc_0223EEAE            ; 0223EEB6 fadb
	b        .loc_0223EECA            ; 0223EEB8 07e0
.loc_0223EEBA:
	ldr      r0, [pc, #0x64]          ; 0223EEBA 1948
	movs     r1, #0xff                ; 0223EEBC ff21
	movs     r2, #0x20                ; 0223EEBE 2022
	blx      MiCpuFill8               ; 0223EEC0 c9f562e8
	; ptr 0x0211C2B4
	ldr      r1, [pc, #0x5c]          ; 0223EEC4 1749
	ldr      r0, [pc, #0x4c]          ; 0223EEC6 1348
	str      r1, [r0, #0x48]          ; 0223EEC8 8164
.loc_0223EECA:
	ldr      r2, [pc, #0x48]          ; 0223EECA 124a
	ldr      r0, [r2, #0x2c]          ; 0223EECC d06a
	cmp      r0, #3                   ; 0223EECE 0328
	bne      .loc_0223EEF0            ; 0223EED0 0ed1
	ldr      r1, [r2, #0x48]          ; 0223EED2 916c
	ldr      r0, [pc, #0x40]          ; 0223EED4 1048
	ldr      r2, [r2, #0x60]          ; 0223EED6 126e
	blx      Timer_0204E0B0           ; 0223EED8 0ff6eae8
	cmp      r0, #3                   ; 0223EEDC 0328
	bne      .loc_0223EF08            ; 0223EEDE 13d1
	ldr      r0, [pc, #0x30]          ; 0223EEE0 0c48
	movs     r1, #6                   ; 0223EEE2 0621
	str      r1, [r0, #0x2c]          ; 0223EEE4 c162
	adds     r0, r7, #0               ; 0223EEE6 381c
	blx      OsRestoreIrq             ; 0223EEE8 c8f50eea
	movs     r0, #1                   ; 0223EEEC 0120
	pop      {r3, r4, r5, r6, r7, pc} ; 0223EEEE f8bd
.loc_0223EEF0:
	bl       Sub_0223ED94             ; 0223EEF0 fff750ff
	cmp      r0, #1                   ; 0223EEF4 0128
	bne      .loc_0223EF08            ; 0223EEF6 07d1
	ldr      r0, [pc, #0x18]          ; 0223EEF8 0648
	movs     r1, #6                   ; 0223EEFA 0621
	str      r1, [r0, #0x2c]          ; 0223EEFC c162
	adds     r0, r7, #0               ; 0223EEFE 381c
	blx      OsRestoreIrq             ; 0223EF00 c8f502ea
	movs     r0, #1                   ; 0223EF04 0120
	pop      {r3, r4, r5, r6, r7, pc} ; 0223EF06 f8bd
.loc_0223EF08:
	adds     r0, r7, #0               ; 0223EF08 381c
	blx      OsRestoreIrq             ; 0223EF0A c8f5fee9
	movs     r0, #0                   ; 0223EF0E 0020
	pop      {r3, r4, r5, r6, r7, pc} ; 0223EF10 f8bd
	.hword   0x46C0              ; 0223EF12
	.word    0x022629D0          ; 0223EF14
	.word    0x02262E88          ; 0223EF18
	.word    0x0211C2AC          ; 0223EF1C
	.word    0x02262EC0          ; 0223EF20
	.word    0x0211C2B4          ; 0223EF24


Sub_0223EF28::
; Leaf function (calls nothing)
; thumb at 0x0223EF28, 0x38 bytes
; called from 1 known site(s)
	.thumb
	push     {r4, lr}                 ; 0223EF28 10b5
	blx      OsDisableIrq             ; 0223EF2A c8f5e4e9
	adds     r4, r0, #0               ; 0223EF2E 041c
	ldr      r0, [pc, #0x28]          ; 0223EF30 0a48
	ldr      r0, [r0, #0x2c]          ; 0223EF32 c06a
	cmp      r0, #7                   ; 0223EF34 0728
	bne      .loc_0223EF50            ; 0223EF36 0bd1
	blx      Timer_0204E390           ; 0223EF38 0ff62aea
	cmp      r0, #3                   ; 0223EF3C 0328
	bne      .loc_0223EF50            ; 0223EF3E 07d1
	ldr      r0, [pc, #0x18]          ; 0223EF40 0648
	movs     r1, #4                   ; 0223EF42 0421
	str      r1, [r0, #0x2c]          ; 0223EF44 c162
	adds     r0, r4, #0               ; 0223EF46 201c
	blx      OsRestoreIrq             ; 0223EF48 c8f5dee9
	movs     r0, #1                   ; 0223EF4C 0120
	pop      {r4, pc}                 ; 0223EF4E 10bd
.loc_0223EF50:
	adds     r0, r4, #0               ; 0223EF50 201c
	blx      OsRestoreIrq             ; 0223EF52 c8f5dae9
	movs     r0, #0                   ; 0223EF56 0020
	pop      {r4, pc}                 ; 0223EF58 10bd
	.hword   0x46C0              ; 0223EF5A
	.word    0x022629D0          ; 0223EF5C


Sub_0223EF60::
; General logic (not yet identified)
; thumb at 0x0223EF60, 0x58 bytes
; calls: Sub_0223ED94
; called from 1 known site(s)
	.thumb
	push     {r4, lr}                 ; 0223EF60 10b5
	blx      OsDisableIrq             ; 0223EF62 c8f5c8e9
	adds     r4, r0, #0               ; 0223EF66 041c
	ldr      r0, [pc, #0x48]          ; 0223EF68 1248
	ldr      r0, [r0, #0x2c]          ; 0223EF6A c06a
	cmp      r0, #3                   ; 0223EF6C 0328
	bne      .loc_0223EF92            ; 0223EF6E 10d1
	blx      Timer_0204E018           ; 0223EF70 0ff652e8
	cmp      r0, #3                   ; 0223EF74 0328
	beq      .loc_0223EF82            ; 0223EF76 04d0
	adds     r0, r4, #0               ; 0223EF78 201c
	blx      OsRestoreIrq             ; 0223EF7A c8f5c6e9
	movs     r0, #0                   ; 0223EF7E 0020
	pop      {r4, pc}                 ; 0223EF80 10bd
.loc_0223EF82:
	ldr      r0, [pc, #0x30]          ; 0223EF82 0c48
	movs     r1, #2                   ; 0223EF84 0221
	str      r1, [r0, #0x2c]          ; 0223EF86 c162
	adds     r0, r4, #0               ; 0223EF88 201c
	blx      OsRestoreIrq             ; 0223EF8A c8f5bee9
	movs     r0, #1                   ; 0223EF8E 0120
	pop      {r4, pc}                 ; 0223EF90 10bd
.loc_0223EF92:
	bl       Sub_0223ED94             ; 0223EF92 fff7fffe
	cmp      r0, #1                   ; 0223EF96 0128
	bne      .loc_0223EFAA            ; 0223EF98 07d1
	ldr      r0, [pc, #0x18]          ; 0223EF9A 0648
	movs     r1, #2                   ; 0223EF9C 0221
	str      r1, [r0, #0x2c]          ; 0223EF9E c162
	adds     r0, r4, #0               ; 0223EFA0 201c
	blx      OsRestoreIrq             ; 0223EFA2 c8f5b2e9
	movs     r0, #1                   ; 0223EFA6 0120
	pop      {r4, pc}                 ; 0223EFA8 10bd
.loc_0223EFAA:
	adds     r0, r4, #0               ; 0223EFAA 201c
	blx      OsRestoreIrq             ; 0223EFAC c8f5ace9
	movs     r0, #0                   ; 0223EFB0 0020
	pop      {r4, pc}                 ; 0223EFB2 10bd
	.word    0x022629D0          ; 0223EFB4


Sub_0223EFB8::
; General logic (not yet identified)
; thumb at 0x0223EFB8, 0x84 bytes
; calls: Sub_0223ED94
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223EFB8 f8b5
	adds     r7, r0, #0               ; 0223EFBA 071c
	adds     r5, r1, #0               ; 0223EFBC 0d1c
	adds     r6, r2, #0               ; 0223EFBE 161c
	blx      OsDisableIrq             ; 0223EFC0 c8f598e9
	ldr      r1, [pc, #0x70]          ; 0223EFC4 1c49
	adds     r4, r0, #0               ; 0223EFC6 041c
	str      r6, [r1, #0x58]          ; 0223EFC8 8e65
	cmp      r5, #0                   ; 0223EFCA 002d
	beq      .loc_0223EFDA            ; 0223EFCC 05d0
	ldr      r1, [r1, #0x28]          ; 0223EFCE 896a
	adds     r0, r5, #0               ; 0223EFD0 281c
	movs     r2, #0x60                ; 0223EFD2 6022
	blx      MiCpuCopy8               ; 0223EFD4 c9f594e8
	b        .loc_0223EFE4            ; 0223EFD8 04e0
.loc_0223EFDA:
	ldr      r0, [r1, #0x28]          ; 0223EFDA 886a
	movs     r1, #0                   ; 0223EFDC 0021
	movs     r2, #0x60                ; 0223EFDE 6022
	blx      MiCpuFill8               ; 0223EFE0 c8f5d2ef
.loc_0223EFE4:
	ldr      r1, [pc, #0x50]          ; 0223EFE4 1449
	adds     r0, r7, #0               ; 0223EFE6 381c
	ldr      r1, [r1, #0x4c]          ; 0223EFE8 c96c
	movs     r2, #0xc0                ; 0223EFEA c022
	blx      Memcpy_02007ED8          ; 0223EFEC c8f574ef
	bl       Sub_0223ED94             ; 0223EFF0 fff7d0fe
	cmp      r0, #1                   ; 0223EFF4 0128
	bne      .loc_0223F008            ; 0223EFF6 07d1
	ldr      r0, [pc, #0x3c]          ; 0223EFF8 0f48
	movs     r1, #8                   ; 0223EFFA 0821
	str      r1, [r0, #0x2c]          ; 0223EFFC c162
	adds     r0, r4, #0               ; 0223EFFE 201c
	blx      OsRestoreIrq             ; 0223F000 c8f582e9
	movs     r0, #1                   ; 0223F004 0120
	pop      {r3, r4, r5, r6, r7, pc} ; 0223F006 f8bd
.loc_0223F008:
	ldr      r2, [pc, #0x2c]          ; 0223F008 0b4a
	ldr      r0, [r2, #0x2c]          ; 0223F00A d06a
	cmp      r0, #3                   ; 0223F00C 0328
	bne      .loc_0223F02E            ; 0223F00E 0ed1
	ldr      r0, [r2, #0x4c]          ; 0223F010 d06c
	ldr      r1, [r2, #0x28]          ; 0223F012 916a
	ldr      r2, [r2, #0x58]          ; 0223F014 926d
	blx      Timer_0204E1E0           ; 0223F016 0ff6e4e8
	cmp      r0, #3                   ; 0223F01A 0328
	bne      .loc_0223F02E            ; 0223F01C 07d1
	ldr      r0, [pc, #0x18]          ; 0223F01E 0648
	movs     r1, #8                   ; 0223F020 0821
	str      r1, [r0, #0x2c]          ; 0223F022 c162
	adds     r0, r4, #0               ; 0223F024 201c
	blx      OsRestoreIrq             ; 0223F026 c8f570e9
	movs     r0, #1                   ; 0223F02A 0120
	pop      {r3, r4, r5, r6, r7, pc} ; 0223F02C f8bd
.loc_0223F02E:
	adds     r0, r4, #0               ; 0223F02E 201c
	blx      OsRestoreIrq             ; 0223F030 c8f56ae9
	movs     r0, #0                   ; 0223F034 0020
	pop      {r3, r4, r5, r6, r7, pc} ; 0223F036 f8bd
	.word    0x022629D0          ; 0223F038


Sub_0223F03C::
; Leaf function (calls nothing)
; thumb at 0x0223F03C, 0xBC bytes
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223F03C f8b5
	adds     r5, r1, #0               ; 0223F03E 0d1c
	adds     r7, r0, #0               ; 0223F040 071c
	str      r2, [sp]                 ; 0223F042 0092
	blx      OsDisableIrq             ; 0223F044 c8f556e9
	adds     r4, r0, #0               ; 0223F048 041c
	adds     r0, r5, #0               ; 0223F04A 281c
	ldr      r2, [pc, #0x98]          ; 0223F04C 264a
	adds     r0, #0x63                ; 0223F04E 6330
	movs     r1, #3                   ; 0223F050 0321
	bics     r0, r1                   ; 0223F052 8843
	adds     r6, r0, #0               ; 0223F054 061c
	str      r5, [r2, #0x28]          ; 0223F056 9562
	adds     r6, #0x2f                ; 0223F058 2f36
	movs     r1, #0x1f                ; 0223F05A 1f21
	ldr      r3, [pc, #0x8c]          ; 0223F05C 234b
	str      r0, [r2, #8]             ; 0223F05E 9060
	bics     r6, r1                   ; 0223F060 8e43
	str      r6, [r2, #0x3c]          ; 0223F062 d663
	adds     r6, r6, r3               ; 0223F064 f618
	bics     r6, r1                   ; 0223F066 8e43
	str      r6, [r2, #0x4c]          ; 0223F068 d664
	adds     r6, #0xdf                ; 0223F06A df36
	bics     r6, r1                   ; 0223F06C 8e43
	str      r6, [r0, #4]             ; 0223F06E 4660
	ldr      r1, [sp]                 ; 0223F070 0099
	ldr      r0, [r2, #8]             ; 0223F072 9068
	adds     r5, r5, r1               ; 0223F074 6d18
	ldr      r1, [r0, #4]             ; 0223F076 4168
	subs     r1, r5, r1               ; 0223F078 691a
	str      r1, [r0, #8]             ; 0223F07A 8160
	ldr      r0, [r2, #8]             ; 0223F07C 9068
	movs     r1, #0                   ; 0223F07E 0021
	str      r1, [r0, #0xc]           ; 0223F080 c160
	ldr      r0, [r2, #8]             ; 0223F082 9068
	movs     r1, #3                   ; 0223F084 0321
	str      r1, [r0]                 ; 0223F086 0160
	ldr      r0, [pc, #0x64]          ; 0223F088 1948
	str      r7, [r0]                 ; 0223F08A 0760
	ldr      r0, [r2, #0x2c]          ; 0223F08C d06a
	cmp      r0, #0                   ; 0223F08E 0028
	bne      .loc_0223F0B0            ; 0223F090 0ed1
	subs     r3, #0x1f                ; 0223F092 1f3b
	ldr      r0, [r2, #0x3c]          ; 0223F094 d06b
	adds     r1, r3, #0               ; 0223F096 191c
	blx      Thunk_0204DD40           ; 0223F098 0ef652ee
	cmp      r0, #0                   ; 0223F09C 0028
	beq      .loc_0223F0AA            ; 0223F09E 04d0
	adds     r0, r4, #0               ; 0223F0A0 201c
	blx      OsRestoreIrq             ; 0223F0A2 c8f532e9
	movs     r0, #0                   ; 0223F0A6 0020
	pop      {r3, r4, r5, r6, r7, pc} ; 0223F0A8 f8bd
.loc_0223F0AA:
	ldr      r0, [pc, #0x3c]          ; 0223F0AA 0f48
	movs     r1, #1                   ; 0223F0AC 0121
	str      r1, [r0, #0x2c]          ; 0223F0AE c162
.loc_0223F0B0:
	ldr      r0, [pc, #0x34]          ; 0223F0B0 0d48
	ldr      r1, [r0, #0x2c]          ; 0223F0B2 c16a
	cmp      r1, #1                   ; 0223F0B4 0129
	bne      .loc_0223F0DE            ; 0223F0B6 12d1
	ldr      r0, [r0, #8]             ; 0223F0B8 8068
	; func pointer
	ldr      r1, [pc, #0x38]          ; 0223F0BA 0e49
	blx      Sub_0204DF4C             ; 0223F0BC 0ef646ef
	cmp      r0, #3                   ; 0223F0C0 0328
	beq      .loc_0223F0CE            ; 0223F0C2 04d0
	adds     r0, r4, #0               ; 0223F0C4 201c
	blx      OsRestoreIrq             ; 0223F0C6 c8f520e9
	movs     r0, #0                   ; 0223F0CA 0020
	pop      {r3, r4, r5, r6, r7, pc} ; 0223F0CC f8bd
.loc_0223F0CE:
	ldr      r0, [pc, #0x18]          ; 0223F0CE 0648
	movs     r1, #4                   ; 0223F0D0 0421
	str      r1, [r0, #0x2c]          ; 0223F0D2 c162
	adds     r0, r4, #0               ; 0223F0D4 201c
	blx      OsRestoreIrq             ; 0223F0D6 c8f518e9
	movs     r0, #1                   ; 0223F0DA 0120
	pop      {r3, r4, r5, r6, r7, pc} ; 0223F0DC f8bd
.loc_0223F0DE:
	adds     r0, r4, #0               ; 0223F0DE 201c
	blx      OsRestoreIrq             ; 0223F0E0 c8f512e9
	movs     r0, #0                   ; 0223F0E4 0020
	pop      {r3, r4, r5, r6, r7, pc} ; 0223F0E6 f8bd
	.word    0x022629D0          ; 0223F0E8
	.word    0x0000231F          ; 0223F0EC
	.word    0x02262A50          ; 0223F0F0
	; func pointer -> Sub_0223EA88
	.word    0x0223EA89          ; 0223F0F4


Thunk_0223F0F8::
; Thunk/veneer: forwards control to another routine
; thumb at 0x0223F0F8, 0xC bytes
; called from 1 known site(s)
	.thumb
	ldr      r0, [pc, #4]             ; 0223F0F8 0148
	ldr      r0, [r0, #0x2c]          ; 0223F0FA c06a
	bx       lr                       ; 0223F0FC 7047
	.hword   0x46C0              ; 0223F0FE
	.word    0x022629D0          ; 0223F100


Sub_0223F104::
; Leaf function (calls nothing)
; thumb at 0x0223F104, 0x30 bytes
; called from 0 known site(s)
	.thumb
	push     {r4, lr}                 ; 0223F104 10b5
	adds     r4, r1, #0               ; 0223F106 0c1c
	cmp      r4, #0                   ; 0223F108 002c
	ble      .loc_0223F126            ; 0223F10A 0cdd
	ldr      r0, [pc, #0x1c]          ; 0223F10C 0748
	blx      Sub_02005E8C             ; 0223F10E c6f5beee
	ldr      r1, [pc, #0x1c]          ; 0223F112 0749
	adds     r0, r4, #0               ; 0223F114 201c
	ldr      r1, [r1, #4]             ; 0223F116 4968
	blx      r1                       ; 0223F118 8847
	adds     r4, r0, #0               ; 0223F11A 041c
	ldr      r0, [pc, #0xc]           ; 0223F11C 0348
	blx      Thunk_02005EDC           ; 0223F11E c6f5deee
	adds     r0, r4, #0               ; 0223F122 201c
	pop      {r4, pc}                 ; 0223F124 10bd
.loc_0223F126:
	movs     r0, #0                   ; 0223F126 0020
	pop      {r4, pc}                 ; 0223F128 10bd
	.hword   0x46C0              ; 0223F12A
	.word    0x02262A64          ; 0223F12C
	.word    0x022629D0          ; 0223F130


Sub_0223F134::
; Leaf function (calls nothing)
; thumb at 0x0223F134, 0x28 bytes
; called from 0 known site(s)
	.thumb
	push     {r4, lr}                 ; 0223F134 10b5
	adds     r4, r1, #0               ; 0223F136 0c1c
	beq      .loc_0223F152            ; 0223F138 0bd0
	cmp      r2, #0                   ; 0223F13A 002a
	ble      .loc_0223F152            ; 0223F13C 09dd
	ldr      r0, [pc, #0x14]          ; 0223F13E 0548
	blx      Sub_02005E8C             ; 0223F140 c6f5a4ee
	ldr      r1, [pc, #0x10]          ; 0223F144 0449
	adds     r0, r4, #0               ; 0223F146 201c
	ldr      r1, [r1, #0xc]           ; 0223F148 c968
	blx      r1                       ; 0223F14A 8847
	ldr      r0, [pc, #4]             ; 0223F14C 0148
	blx      Thunk_02005EDC           ; 0223F14E c6f5c6ee
.loc_0223F152:
	pop      {r4, pc}                 ; 0223F152 10bd
	.word    0x02262A64          ; 0223F154
	.word    0x022629D0          ; 0223F158


Memcpy_0223F15C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; thumb at 0x0223F15C, 0x28 bytes, class: memcpy
; called from 1 known site(s)
	.thumb
	push     {r3, lr}                 ; 0223F15C 08b5
	blx      OsDisableIrq             ; 0223F15E c8f5cae8
	ldr      r1, [pc, #0x18]          ; 0223F162 0649
	movs     r2, #0                   ; 0223F164 0022
	str      r2, [r1, #0x68]          ; 0223F166 8a66
	str      r2, [r1, #0x6c]          ; 0223F168 ca66
	ldr      r3, [pc, #0x14]          ; 0223F16A 054b
	adds     r1, r2, #0               ; 0223F16C 111c
.loc_0223F16E:
	adds     r2, r2, #1               ; 0223F16E 521c
	stm      r3!, {r1}                ; 0223F170 02c3
	cmp      r2, #4                   ; 0223F172 042a
	blt      .loc_0223F16E            ; 0223F174 fbdb
	blx      OsRestoreIrq             ; 0223F176 c8f5c8e8
	pop      {r3, pc}                 ; 0223F17A 08bd
	.word    0x022629D0          ; 0223F17C
	.word    0x02262A54          ; 0223F180


Sub_0223F184::
; Leaf function (calls nothing)
; thumb at 0x0223F184, 0x74 bytes
; called from 5 known site(s)
	.thumb
	push     {r3, r4, r5, lr}         ; 0223F184 38b5
	blx      OsDisableIrq             ; 0223F186 c8f5b6e8
	ldr      r1, [pc, #0x28]          ; 0223F18A 0a49
	ldr      r5, [r1, #0x6c]          ; 0223F18C cd6e
	ldr      r2, [r1, #0x68]          ; 0223F18E 8a6e
	cmp      r2, r5                   ; 0223F190 aa42
	bne      .loc_0223F198            ; 0223F192 01d1
	movs     r4, #0                   ; 0223F194 0024
	b        .loc_0223F1AA            ; 0223F196 08e0
.loc_0223F198:
	ldr      r2, [pc, #0x1c]          ; 0223F198 074a
	lsls     r3, r5, #2               ; 0223F19A ab00
	ldr      r4, [r2, r3]             ; 0223F19C d458
	adds     r2, r5, #1               ; 0223F19E 6a1c
	str      r2, [r1, #0x6c]          ; 0223F1A0 ca66
	cmp      r2, #4                   ; 0223F1A2 042a
	blt      .loc_0223F1AA            ; 0223F1A4 01db
	movs     r2, #0                   ; 0223F1A6 0022
	str      r2, [r1, #0x6c]          ; 0223F1A8 ca66
.loc_0223F1AA:
	blx      OsRestoreIrq             ; 0223F1AA c8f5aee8
	adds     r0, r4, #0               ; 0223F1AE 201c
	pop      {r3, r4, r5, pc}         ; 0223F1B0 38bd
	.hword   0x46C0              ; 0223F1B2
	.word    0x022629D0          ; 0223F1B4
	.word    0x02262A54          ; 0223F1B8
	.word    0x4909B418          ; 0223F1BC
	.word    0x6ECA6E8B          ; 0223F1C0
	.word    0x42941C5C          ; 0223F1C4
	.word    0x1CD2D00A          ; 0223F1C8
	.word    0xD0074293          ; 0223F1CC
	.word    0x009B4A05          ; 0223F1D0
	.word    0x668C50D0          ; 0223F1D4
	.word    0xDB012C04          ; 0223F1D8
	.word    0x66882000          ; 0223F1DC
	.word    0x4770BC18          ; 0223F1E0
	.word    0x022629D0          ; 0223F1E4
	.word    0x02262A54          ; 0223F1E8
	.word    0x21004B01          ; 0223F1EC
	.word    0x46C04718          ; 0223F1F0
	.word    0x0223F1BD          ; 0223F1F4


Sub_0223F1F8::
; Uses multiply instructions
; Contains a loop
; thumb at 0x0223F1F8, 0xA4 bytes
; calls: Memcpy_0223F15C, Sub_0223F03C, Sub_0223F184
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223F1F8 f8b5
	adds     r6, r0, #0               ; 0223F1FA 061c
	ldr      r0, [pc, #0x8c]          ; 0223F1FC 2348
	movs     r4, #1                   ; 0223F1FE 0124
	str      r6, [r0, #0x70]          ; 0223F200 0667
	bl       Memcpy_0223F15C          ; 0223F202 fff7abff
	movs     r0, #0xd0                ; 0223F206 d020
	adds     r7, r6, #0               ; 0223F208 371c
	muls     r7, r0, r7               ; 0223F20A 4743
	ldr      r0, [pc, #0x80]          ; 0223F20C 2048
	adds     r1, r7, r0               ; 0223F20E 3918
	movs     r0, #0xc0                ; 0223F210 c020
	muls     r0, r6, r0               ; 0223F212 7043
	adds     r0, r1, r0               ; 0223F214 0818
	ldr      r1, [pc, #0x74]          ; 0223F216 1d49
	ldr      r1, [r1, #4]             ; 0223F218 4968
	blx      r1                       ; 0223F21A 8847
	ldr      r6, [pc, #0x6c]          ; 0223F21C 1b4e
	cmp      r0, #0                   ; 0223F21E 0028
	str      r0, [r6, #0x54]          ; 0223F220 7065
	bne      .loc_0223F228            ; 0223F222 01d1
	subs     r0, r4, #2               ; 0223F224 a01e
	pop      {r3, r4, r5, r6, r7, pc} ; 0223F226 f8bd
.loc_0223F228:
	movs     r1, #0x1f                ; 0223F228 1f21
	adds     r2, r0, r1               ; 0223F22A 4218
	adds     r0, r1, #0               ; 0223F22C 081c
	subs     r0, #0x3f                ; 0223F22E 3f38
	adds     r3, r2, #0               ; 0223F230 131c
	ands     r3, r0                   ; 0223F232 0340
	ldr      r0, [pc, #0x5c]          ; 0223F234 1748
	str      r3, [r6, #0x40]          ; 0223F236 3364
	adds     r2, r7, r0               ; 0223F238 3a18
	adds     r0, r3, r2               ; 0223F23A 9818
	adds     r0, r0, r1               ; 0223F23C 4018
	subs     r1, #0x3f                ; 0223F23E 3f39
	ands     r0, r1                   ; 0223F240 0840
	str      r0, [r6, #0x5c]          ; 0223F242 f065
	; ptr 0x0223F1BD
	ldr      r0, [pc, #0x50]          ; 0223F244 1448
	adds     r1, r3, #0               ; 0223F246 191c
	bl       Sub_0223F03C             ; 0223F248 fff7f8fe
	cmp      r0, #0                   ; 0223F24C 0028
	bne      .loc_0223F254            ; 0223F24E 01d1
	subs     r0, r4, #3               ; 0223F250 e01e
	pop      {r3, r4, r5, r6, r7, pc} ; 0223F252 f8bd
.loc_0223F254:
	movs     r6, #0                   ; 0223F254 0026
	adds     r7, r4, #0               ; 0223F256 271c
.loc_0223F258:
	movs     r0, #0xa                 ; 0223F258 0a20
	blx      Sub_02005934             ; 0223F25A c6f56ceb
	bl       Sub_0223F184             ; 0223F25E fff791ff
	cmp      r0, #0                   ; 0223F262 0028
	beq      .loc_0223F284            ; 0223F264 0ed0
.loc_0223F266:
	cmp      r0, #4                   ; 0223F266 0428
	beq      .loc_0223F27C            ; 0223F268 08d0
	cmp      r0, #5                   ; 0223F26A 0528
	beq      .loc_0223F27C            ; 0223F26C 06d0
	cmp      r0, #6                   ; 0223F26E 0628
	bne      .loc_0223F278            ; 0223F270 02d1
	adds     r4, r6, #0               ; 0223F272 341c
	adds     r5, r7, #0               ; 0223F274 3d1c
	b        .loc_0223F27C            ; 0223F276 01e0
.loc_0223F278:
	movs     r4, #0                   ; 0223F278 0024
	subs     r5, r4, #2               ; 0223F27A a51e
.loc_0223F27C:
	bl       Sub_0223F184             ; 0223F27C fff782ff
	cmp      r0, #0                   ; 0223F280 0028
	bne      .loc_0223F266            ; 0223F282 f0d1
.loc_0223F284:
	cmp      r4, #0                   ; 0223F284 002c
	bne      .loc_0223F258            ; 0223F286 e7d1
	adds     r0, r5, #0               ; 0223F288 281c
	pop      {r3, r4, r5, r6, r7, pc} ; 0223F28A f8bd
	.word    0x022629D0          ; 0223F28C
	.word    0x000024D0          ; 0223F290
	.word    0x00002490          ; 0223F294
	.word    0x0223F1BD          ; 0223F298


Sub_0223F29C::
; Contains a loop
; thumb at 0x0223F29C, 0x58 bytes
; calls: Sub_0223EF60, Sub_0223F184
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223F29C f8b5
	movs     r5, #1                   ; 0223F29E 0125
	bl       Sub_0223EF60             ; 0223F2A0 fff75efe
	cmp      r0, #0                   ; 0223F2A4 0028
	beq      .loc_0223F2DA            ; 0223F2A6 18d0
	movs     r6, #0                   ; 0223F2A8 0026
	adds     r4, r6, #0               ; 0223F2AA 341c
	movs     r7, #0xa                 ; 0223F2AC 0a27
.loc_0223F2AE:
	adds     r0, r7, #0               ; 0223F2AE 381c
	blx      Sub_02005934             ; 0223F2B0 c6f540eb
	bl       Sub_0223F184             ; 0223F2B4 fff766ff
	cmp      r0, #0                   ; 0223F2B8 0028
	beq      .loc_0223F2D6            ; 0223F2BA 0cd0
.loc_0223F2BC:
	cmp      r0, #4                   ; 0223F2BC 0428
	beq      .loc_0223F2CE            ; 0223F2BE 06d0
	cmp      r0, #5                   ; 0223F2C0 0528
	beq      .loc_0223F2CE            ; 0223F2C2 04d0
	cmp      r0, #0x14                ; 0223F2C4 1428
	bne      .loc_0223F2CC            ; 0223F2C6 01d1
	adds     r5, r4, #0               ; 0223F2C8 251c
	b        .loc_0223F2CE            ; 0223F2CA 00e0
.loc_0223F2CC:
	adds     r5, r6, #0               ; 0223F2CC 351c
.loc_0223F2CE:
	bl       Sub_0223F184             ; 0223F2CE fff759ff
	cmp      r0, #0                   ; 0223F2D2 0028
	bne      .loc_0223F2BC            ; 0223F2D4 f2d1
.loc_0223F2D6:
	cmp      r5, #0                   ; 0223F2D6 002d
	bne      .loc_0223F2AE            ; 0223F2D8 e9d1
.loc_0223F2DA:
	ldr      r1, [pc, #0x14]          ; 0223F2DA 0549
	ldr      r0, [r1, #0x54]          ; 0223F2DC 486d
	cmp      r0, #0                   ; 0223F2DE 0028
	beq      .loc_0223F2EC            ; 0223F2E0 04d0
	ldr      r1, [r1, #0xc]           ; 0223F2E2 c968
	blx      r1                       ; 0223F2E4 8847
	ldr      r0, [pc, #8]             ; 0223F2E6 0248
	movs     r1, #0                   ; 0223F2E8 0021
	str      r1, [r0, #0x54]          ; 0223F2EA 4165
.loc_0223F2EC:
	movs     r0, #1                   ; 0223F2EC 0120
	pop      {r3, r4, r5, r6, r7, pc} ; 0223F2EE f8bd
	.word    0x022629D0          ; 0223F2F0


Sub_0223F2F4::
; Uses multiply instructions
; Contains a loop
; thumb at 0x0223F2F4, 0x124 bytes
; calls: Sub_0223EFB8, Sub_02241FD4, Sub_0223F184
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223F2F4 f8b5
	sub      sp, #0x30                ; 0223F2F6 8cb0
	ldr      r0, [pc, #0x108]         ; 0223F2F8 4248
	movs     r4, #1                   ; 0223F2FA 0124
	ldr      r3, [r0, #0x5c]          ; 0223F2FC c36d
	ldr      r0, [r0, #0x18]          ; 0223F2FE 8069
	movs     r2, #0xc0                ; 0223F300 c022
	adds     r1, r0, #0               ; 0223F302 011c
	muls     r1, r2, r1               ; 0223F304 5143
	subs     r5, r4, #3               ; 0223F306 e51e
	adds     r6, r3, r1               ; 0223F308 5e18
	bne      .loc_0223F312            ; 0223F30A 02d1
	add      sp, #0x30                ; 0223F30C 0cb0
	movs     r0, #0                   ; 0223F30E 0020
	pop      {r3, r4, r5, r6, r7, pc} ; 0223F310 f8bd
.loc_0223F312:
	adds     r0, r6, #0               ; 0223F312 301c
	movs     r1, #0                   ; 0223F314 0021
	lsls     r2, r2, #0xa             ; 0223F316 9202
	bl       Sub_0223EFB8             ; 0223F318 fff74efe
	cmp      r0, #0                   ; 0223F31C 0028
	bne      .loc_0223F326            ; 0223F31E 02d1
	add      sp, #0x30                ; 0223F320 0cb0
	subs     r0, r4, #3               ; 0223F322 e01e
	pop      {r3, r4, r5, r6, r7, pc} ; 0223F324 f8bd
.loc_0223F326:
	add      r0, sp, #4               ; 0223F326 01a8
	blx      Sub_02006BC0             ; 0223F328 c7f54aec
	movs     r0, #0x12                ; 0223F32C 1220
	str      r0, [sp]                 ; 0223F32E 0090
	ldr      r1, [pc, #0xd4]          ; 0223F330 3549
	; ptr 0x0223F1ED
	ldr      r3, [pc, #0xd8]          ; 0223F332 364b
	add      r0, sp, #4               ; 0223F334 01a8
	movs     r2, #0                   ; 0223F336 0022
	blx      Timer_02006CF8           ; 0223F338 c7f5deec
	movs     r7, #0                   ; 0223F33C 0027
.loc_0223F33E:
	bl       Sub_02241FD4             ; 0223F33E 02f049fe
	; ptr 0x02260568
	ldr      r1, [pc, #0xcc]          ; 0223F342 3349
	ldr      r1, [r1, #0xc]           ; 0223F344 c968
	cmp      r0, r1                   ; 0223F346 8842
	blo      .loc_0223F350            ; 0223F348 02d3
	movs     r5, #2                   ; 0223F34A 0225
	mvns     r5, r5                   ; 0223F34C ed43
	b        .loc_0223F3D0            ; 0223F34E 3fe0
.loc_0223F350:
	ldr      r0, [pc, #0xb0]          ; 0223F350 2c48
	ldr      r0, [r0, #0x10]          ; 0223F352 0069
	cmp      r0, #0                   ; 0223F354 0028
	beq      .loc_0223F35E            ; 0223F356 02d0
	movs     r5, #7                   ; 0223F358 0725
	mvns     r5, r5                   ; 0223F35A ed43
	b        .loc_0223F3D0            ; 0223F35C 38e0
.loc_0223F35E:
	movs     r0, #0xa                 ; 0223F35E 0a20
	blx      Sub_02005934             ; 0223F360 c6f5e8ea
	bl       Sub_0223F184             ; 0223F364 fff70eff
	cmp      r0, #0                   ; 0223F368 0028
	beq      .loc_0223F3CC            ; 0223F36A 2fd0
.loc_0223F36C:
	cmp      r0, #0xc                 ; 0223F36C 0c28
	bgt      .loc_0223F382            ; 0223F36E 08dc
	bge      .loc_0223F396            ; 0223F370 11da
	cmp      r0, #5                   ; 0223F372 0528
	bgt      .loc_0223F3C2            ; 0223F374 25dc
	cmp      r0, #4                   ; 0223F376 0428
	blt      .loc_0223F3C2            ; 0223F378 23db
	beq      .loc_0223F3C4            ; 0223F37A 23d0
	cmp      r0, #5                   ; 0223F37C 0528
	beq      .loc_0223F3C4            ; 0223F37E 21d0
	b        .loc_0223F3C2            ; 0223F380 1fe0
.loc_0223F382:
	cmp      r0, #0x13                ; 0223F382 1328
	bgt      .loc_0223F3C2            ; 0223F384 1ddc
	cmp      r0, #0xd                 ; 0223F386 0d28
	blt      .loc_0223F3C2            ; 0223F388 1bdb
	beq      .loc_0223F39C            ; 0223F38A 07d0
	cmp      r0, #0x12                ; 0223F38C 1228
	beq      .loc_0223F3C4            ; 0223F38E 19d0
	cmp      r0, #0x13                ; 0223F390 1328
	beq      .loc_0223F3C4            ; 0223F392 17d0
	b        .loc_0223F3C2            ; 0223F394 15e0
.loc_0223F396:
	adds     r4, r7, #0               ; 0223F396 3c1c
	movs     r5, #1                   ; 0223F398 0125
	b        .loc_0223F3C4            ; 0223F39A 13e0
.loc_0223F39C:
	ldr      r0, [pc, #0x64]          ; 0223F39C 1948
	ldr      r0, [r0, #0x10]          ; 0223F39E 0069
	cmp      r0, #0                   ; 0223F3A0 0028
	beq      .loc_0223F3AC            ; 0223F3A2 03d0
	movs     r4, #0                   ; 0223F3A4 0024
	adds     r5, r4, #0               ; 0223F3A6 251c
	subs     r5, #8                   ; 0223F3A8 083d
	b        .loc_0223F3C4            ; 0223F3AA 0be0
.loc_0223F3AC:
	movs     r2, #3                   ; 0223F3AC 0322
	adds     r0, r6, #0               ; 0223F3AE 301c
	movs     r1, #0                   ; 0223F3B0 0021
	lsls     r2, r2, #0x10            ; 0223F3B2 1204
	bl       Sub_0223EFB8             ; 0223F3B4 fff700fe
	cmp      r0, #0                   ; 0223F3B8 0028
	bne      .loc_0223F3C4            ; 0223F3BA 03d1
	add      sp, #0x30                ; 0223F3BC 0cb0
	adds     r0, r5, #0               ; 0223F3BE 281c
	pop      {r3, r4, r5, r6, r7, pc} ; 0223F3C0 f8bd
.loc_0223F3C2:
	movs     r4, #0                   ; 0223F3C2 0024
.loc_0223F3C4:
	bl       Sub_0223F184             ; 0223F3C4 fff7defe
	cmp      r0, #0                   ; 0223F3C8 0028
	bne      .loc_0223F36C            ; 0223F3CA cfd1
.loc_0223F3CC:
	cmp      r4, #0                   ; 0223F3CC 002c
	bne      .loc_0223F33E            ; 0223F3CE b6d1
.loc_0223F3D0:
	add      r0, sp, #4               ; 0223F3D0 01a8
	blx      Timer_02006D64           ; 0223F3D2 c7f5c8ec
.loc_0223F3D6:
	bl       Sub_0223F184             ; 0223F3D6 fff7d5fe
	cmp      r0, #0                   ; 0223F3DA 0028
	bne      .loc_0223F3D6            ; 0223F3DC fbd1
	cmp      r5, #0                   ; 0223F3DE 002d
	ble      .loc_0223F3FE            ; 0223F3E0 0ddd
	ldr      r0, [pc, #0x20]          ; 0223F3E2 0848
	movs     r1, #1                   ; 0223F3E4 0121
	str      r1, [r0, #0x20]          ; 0223F3E6 0162
	; ptr 0x0226057C
	ldr      r0, [pc, #0x28]          ; 0223F3E8 0a48
	blx      Sub_02073AC0             ; 0223F3EA 34f66aeb
	cmp      r0, #0                   ; 0223F3EE 0028
	bge      .loc_0223F3F8            ; 0223F3F0 02da
	movs     r5, #1                   ; 0223F3F2 0125
	mvns     r5, r5                   ; 0223F3F4 ed43
	b        .loc_0223F3FE            ; 0223F3F6 02e0
.loc_0223F3F8:
	ldr      r0, [pc, #8]             ; 0223F3F8 0248
	movs     r1, #1                   ; 0223F3FA 0121
	str      r1, [r0, #0x24]          ; 0223F3FC 4162
.loc_0223F3FE:
	adds     r0, r5, #0               ; 0223F3FE 281c
	add      sp, #0x30                ; 0223F400 0cb0
	pop      {r3, r4, r5, r6, r7, pc} ; 0223F402 f8bd
	.word    0x022629D0          ; 0223F404
	.word    0x003FEC42          ; 0223F408
	.word    0x0223F1ED          ; 0223F40C
	.word    0x02260568          ; 0223F410
	.word    0x0226057C          ; 0223F414


Sub_0223F418::
; Contains a loop
; thumb at 0x0223F418, 0x64 bytes
; calls: Sub_0223EF28, Sub_0223F184
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223F418 f8b5
	ldr      r0, [pc, #0x5c]          ; 0223F41A 1748
	movs     r5, #1                   ; 0223F41C 0125
	ldr      r0, [r0, #0x20]          ; 0223F41E 006a
	cmp      r0, #0                   ; 0223F420 0028
	beq      .loc_0223F464            ; 0223F422 1fd0
	bl       Sub_0223EF28             ; 0223F424 fff780fd
	cmp      r0, #0                   ; 0223F428 0028
	beq      .loc_0223F45E            ; 0223F42A 18d0
	movs     r6, #0                   ; 0223F42C 0026
	adds     r4, r6, #0               ; 0223F42E 341c
	movs     r7, #0xa                 ; 0223F430 0a27
.loc_0223F432:
	adds     r0, r7, #0               ; 0223F432 381c
	blx      Sub_02005934             ; 0223F434 c6f57eea
	bl       Sub_0223F184             ; 0223F438 fff7a4fe
	cmp      r0, #0                   ; 0223F43C 0028
	beq      .loc_0223F45A            ; 0223F43E 0cd0
.loc_0223F440:
	cmp      r0, #4                   ; 0223F440 0428
	beq      .loc_0223F452            ; 0223F442 06d0
	cmp      r0, #5                   ; 0223F444 0528
	beq      .loc_0223F452            ; 0223F446 04d0
	cmp      r0, #0xe                 ; 0223F448 0e28
	bne      .loc_0223F450            ; 0223F44A 01d1
	adds     r5, r4, #0               ; 0223F44C 251c
	b        .loc_0223F452            ; 0223F44E 00e0
.loc_0223F450:
	adds     r5, r6, #0               ; 0223F450 351c
.loc_0223F452:
	bl       Sub_0223F184             ; 0223F452 fff797fe
	cmp      r0, #0                   ; 0223F456 0028
	bne      .loc_0223F440            ; 0223F458 f2d1
.loc_0223F45A:
	cmp      r5, #0                   ; 0223F45A 002d
	bne      .loc_0223F432            ; 0223F45C e9d1
.loc_0223F45E:
	ldr      r0, [pc, #0x18]          ; 0223F45E 0648
	movs     r1, #0                   ; 0223F460 0021
	str      r1, [r0, #0x20]          ; 0223F462 0162
.loc_0223F464:
	ldr      r0, [pc, #0x10]          ; 0223F464 0448
	ldr      r1, [r0, #0x24]          ; 0223F466 416a
	cmp      r1, #0                   ; 0223F468 0029
	beq      .loc_0223F474            ; 0223F46A 03d0
	movs     r1, #0                   ; 0223F46C 0021
	str      r1, [r0, #0x24]          ; 0223F46E 4162
	blx      Thunk_02073C54           ; 0223F470 34f6f0eb
.loc_0223F474:
	pop      {r3, r4, r5, r6, r7, pc} ; 0223F474 f8bd
	.hword   0x46C0              ; 0223F476
	.word    0x022629D0          ; 0223F478


WifiSetup_0223F47C::
; References strings: "******"
; Leaf function (calls nothing)
; Contains a loop
; thumb at 0x0223F47C, 0x1CC bytes
; called from 1 known site(s)
	.thumb
	push     {r4, r5, r6, r7, lr}     ; 0223F47C f0b5
	sub      sp, #0x6c                ; 0223F47E 9bb0
	str      r0, [sp]                 ; 0223F480 0090
	movs     r0, #0                   ; 0223F482 0020
	str      r0, [sp, #0x20]          ; 0223F484 0890
	str      r0, [sp, #0x1c]          ; 0223F486 0790
	ldr      r0, [sp]                 ; 0223F488 0098
	str      r1, [sp, #4]             ; 0223F48A 0191
	adds     r6, r0, #4               ; 0223F48C 061d
	adds     r0, r1, #0               ; 0223F48E 081c
	adds     r4, r0, #4               ; 0223F490 041d
	ldr      r0, [sp, #0x20]          ; 0223F492 0898
	str      r2, [sp, #8]             ; 0223F494 0292
	str      r0, [sp, #0xc]           ; 0223F496 0390
	ldr      r0, [sp]                 ; 0223F498 0098
	ldr      r0, [r0]                 ; 0223F49A 0068
	cmp      r0, #0                   ; 0223F49C 0028
	bls      .loc_0223F550            ; 0223F49E 57d9
.loc_0223F4A0:
	add      r2, sp, #0x48            ; 0223F4A0 12aa
	adds     r2, #2                   ; 0223F4A2 0232
	movs     r1, #0x22                ; 0223F4A4 2221
	movs     r0, #0                   ; 0223F4A6 0020
.loc_0223F4A8:
	strb     r0, [r2]                 ; 0223F4A8 1070
	adds     r2, r2, #1               ; 0223F4AA 521c
	subs     r1, r1, #1               ; 0223F4AC 491e
	bne      .loc_0223F4A8            ; 0223F4AE fbd1
	add      r0, sp, #0x48            ; 0223F4B0 12a8
	adds     r0, #2                   ; 0223F4B2 0230
	adds     r1, r6, #4               ; 0223F4B4 311d
	movs     r2, #0x20                ; 0223F4B6 2022
	blx      Memcpy_0201C5C0          ; 0223F4B8 ddf582e8
	add      r0, sp, #0x48            ; 0223F4BC 12a8
	ldr      r1, [r6]                 ; 0223F4BE 3168
	movs     r7, #0                   ; 0223F4C0 0027
	adds     r0, #2                   ; 0223F4C2 0230
	strb     r7, [r0, r1]             ; 0223F4C4 4754
	ldr      r0, [sp, #4]             ; 0223F4C6 0198
	ldr      r0, [r0]                 ; 0223F4C8 0068
	str      r0, [sp, #0x10]          ; 0223F4CA 0490
	cmp      r0, #0                   ; 0223F4CC 0028
	bls      .loc_0223F534            ; 0223F4CE 31d9
	adds     r0, r6, #0               ; 0223F4D0 301c
	str      r0, [sp, #0x24]          ; 0223F4D2 0990
	adds     r0, #0x28                ; 0223F4D4 2830
	ldr      r5, [r6]                 ; 0223F4D6 3568
	str      r0, [sp, #0x24]          ; 0223F4D8 0990
.loc_0223F4DA:
	cmp      r5, #0                   ; 0223F4DA 002d
	beq      .loc_0223F534            ; 0223F4DC 2ad0
	cmp      r5, #0x20                ; 0223F4DE 202d
	bhi      .loc_0223F534            ; 0223F4E0 28d8
	cmp      r5, #1                   ; 0223F4E2 012d
	bne      .loc_0223F4F0            ; 0223F4E4 04d1
	ldrb     r0, [r6, #4]             ; 0223F4E6 3079
	cmp      r0, #0                   ; 0223F4E8 0028
	beq      .loc_0223F534            ; 0223F4EA 23d0
	cmp      r0, #0x20                ; 0223F4EC 2028
	beq      .loc_0223F534            ; 0223F4EE 21d0
.loc_0223F4F0:
	add      r0, sp, #0x48            ; 0223F4F0 12a8
	adds     r0, #2                   ; 0223F4F2 0230
	blx      Strlen                   ; 0223F4F4 dff580ea
	adds     r2, r0, #0               ; 0223F4F8 021c
	add      r0, sp, #0x48            ; 0223F4FA 12a8
	adds     r0, #2                   ; 0223F4FC 0230
	adds     r1, r4, #4               ; 0223F4FE 211d
	blx      Strlen_0201C66C          ; 0223F500 ddf5b4e8
	cmp      r0, #0                   ; 0223F504 0028
	bne      .loc_0223F52A            ; 0223F506 10d1
	adds     r1, r4, #0               ; 0223F508 211c
	ldr      r0, [sp, #0x24]          ; 0223F50A 0998
	adds     r1, #0x28                ; 0223F50C 2831
	movs     r2, #6                   ; 0223F50E 0622
	blx      Strlen_0201C66C          ; 0223F510 ddf5ace8
	cmp      r0, #0                   ; 0223F514 0028
	bne      .loc_0223F52A            ; 0223F516 08d1
	ldrh     r1, [r6, #0x2e]          ; 0223F518 f18d
	ldrh     r0, [r4, #0x2e]          ; 0223F51A e08d
	cmp      r1, r0                   ; 0223F51C 8142
	beq      .loc_0223F52A            ; 0223F51E 04d0
	cmp      r1, #0                   ; 0223F520 0029
	bne      .loc_0223F52A            ; 0223F522 02d1
	movs     r0, #1                   ; 0223F524 0120
	str      r0, [sp, #0x20]          ; 0223F526 0890
	b        .loc_0223F534            ; 0223F528 04e0
.loc_0223F52A:
	ldr      r0, [sp, #0x10]          ; 0223F52A 0498
	adds     r7, r7, #1               ; 0223F52C 7f1c
	adds     r4, #0x30                ; 0223F52E 3034
	cmp      r7, r0                   ; 0223F530 8742
	blo      .loc_0223F4DA            ; 0223F532 d2d3
.loc_0223F534:
	ldr      r0, [sp, #0x20]          ; 0223F534 0898
	cmp      r0, #0                   ; 0223F536 0028
	bne      .loc_0223F550            ; 0223F538 0ad1
	ldr      r0, [sp, #4]             ; 0223F53A 0198
	adds     r6, #0x30                ; 0223F53C 3036
	adds     r4, r0, #4               ; 0223F53E 041d
	ldr      r0, [sp, #0xc]           ; 0223F540 0398
	adds     r0, r0, #1               ; 0223F542 401c
	str      r0, [sp, #0xc]           ; 0223F544 0390
	ldr      r0, [sp]                 ; 0223F546 0098
	ldr      r1, [r0]                 ; 0223F548 0168
	ldr      r0, [sp, #0xc]           ; 0223F54A 0398
	cmp      r0, r1                   ; 0223F54C 8842
	blo      .loc_0223F4A0            ; 0223F54E a7d3
.loc_0223F550:
	ldr      r0, [sp, #0x20]          ; 0223F550 0898
	cmp      r0, #0                   ; 0223F552 0028
	bne      .loc_0223F62C            ; 0223F554 6ad1
	add      r2, sp, #0x28            ; 0223F556 0aaa
	movs     r1, #0x22                ; 0223F558 2221
	movs     r0, #0                   ; 0223F55A 0020
.loc_0223F55C:
	strb     r0, [r2]                 ; 0223F55C 1070
	adds     r2, r2, #1               ; 0223F55E 521c
	subs     r1, r1, #1               ; 0223F560 491e
	bne      .loc_0223F55C            ; 0223F562 fbd1
	movs     r0, #0                   ; 0223F564 0020
	str      r0, [sp, #0x18]          ; 0223F566 0690
	str      r0, [sp, #0x14]          ; 0223F568 0590
	ldr      r0, [sp]                 ; 0223F56A 0098
	ldr      r6, [sp, #0x18]          ; 0223F56C 069e
	adds     r4, r0, #4               ; 0223F56E 041d
	ldr      r0, [sp, #4]             ; 0223F570 0198
	adds     r5, r0, #4               ; 0223F572 051d
	ldr      r0, [r0]                 ; 0223F574 0068
	cmp      r0, #0                   ; 0223F576 0028
	bls      .loc_0223F5B8            ; 0223F578 1ed9
	add      r7, sp, #0x28            ; 0223F57A 0aaf
.loc_0223F57C:
	adds     r0, r7, #0               ; 0223F57C 381c
	adds     r1, r5, #4               ; 0223F57E 291d
	movs     r2, #0x20                ; 0223F580 2022
	blx      Memcpy_0201C5C0          ; 0223F582 ddf51ee8
	ldr      r1, [r5]                 ; 0223F586 2968
	movs     r0, #0                   ; 0223F588 0020
	strb     r0, [r7, r1]             ; 0223F58A 7854
	; string "******"
	ldr      r0, [pc, #0xb4]          ; 0223F58C 2d48
	blx      Strlen                   ; 0223F58E dff534ea
	adds     r2, r0, #0               ; 0223F592 021c
	; string "******"
	ldr      r1, [pc, #0xac]          ; 0223F594 2b49
	adds     r0, r7, #0               ; 0223F596 381c
	blx      Strlen_0201C66C          ; 0223F598 ddf568e8
	cmp      r0, #0                   ; 0223F59C 0028
	bne      .loc_0223F5AC            ; 0223F59E 05d1
	ldrh     r0, [r5, #0x2e]          ; 0223F5A0 e88d
	cmp      r0, #0                   ; 0223F5A2 0028
	bne      .loc_0223F5AC            ; 0223F5A4 02d1
	movs     r0, #1                   ; 0223F5A6 0120
	str      r0, [sp, #0x14]          ; 0223F5A8 0590
	b        .loc_0223F5B8            ; 0223F5AA 05e0
.loc_0223F5AC:
	ldr      r0, [sp, #4]             ; 0223F5AC 0198
	adds     r6, r6, #1               ; 0223F5AE 761c
	ldr      r0, [r0]                 ; 0223F5B0 0068
	adds     r5, #0x30                ; 0223F5B2 3035
	cmp      r6, r0                   ; 0223F5B4 8642
	blo      .loc_0223F57C            ; 0223F5B6 e1d3
.loc_0223F5B8:
	movs     r0, #0                   ; 0223F5B8 0020
	str      r0, [sp, #0xc]           ; 0223F5BA 0390
	ldr      r0, [sp]                 ; 0223F5BC 0098
	ldr      r0, [r0]                 ; 0223F5BE 0068
	cmp      r0, #0                   ; 0223F5C0 0028
	bls      .loc_0223F61C            ; 0223F5C2 2bd9
	; string "******"
	ldr      r7, [pc, #0x7c]          ; 0223F5C4 1f4f
	add      r5, sp, #0x28            ; 0223F5C6 0aad
.loc_0223F5C8:
	adds     r0, r5, #0               ; 0223F5C8 281c
	adds     r1, r4, #4               ; 0223F5CA 211d
	movs     r2, #0x20                ; 0223F5CC 2022
	blx      Memcpy_0201C5C0          ; 0223F5CE dcf5f8ef
	ldr      r1, [r4]                 ; 0223F5D2 2168
	movs     r0, #0                   ; 0223F5D4 0020
	strb     r0, [r5, r1]             ; 0223F5D6 6854
	adds     r0, r5, #0               ; 0223F5D8 281c
	blx      Strlen                   ; 0223F5DA dff50eea
	adds     r6, r0, #0               ; 0223F5DE 061c
	adds     r0, r7, #0               ; 0223F5E0 381c
	blx      Strlen                   ; 0223F5E2 dff50aea
	cmp      r6, r0                   ; 0223F5E6 8642
	bne      .loc_0223F60A            ; 0223F5E8 0fd1
	adds     r0, r7, #0               ; 0223F5EA 381c
	blx      Strlen                   ; 0223F5EC dff504ea
	adds     r2, r0, #0               ; 0223F5F0 021c
	adds     r0, r5, #0               ; 0223F5F2 281c
	adds     r1, r7, #0               ; 0223F5F4 391c
	blx      Strlen_0201C66C          ; 0223F5F6 ddf53ae8
	cmp      r0, #0                   ; 0223F5FA 0028
	bne      .loc_0223F60A            ; 0223F5FC 05d1
	ldrh     r0, [r4, #0x2e]          ; 0223F5FE e08d
	cmp      r0, #0                   ; 0223F600 0028
	bne      .loc_0223F60A            ; 0223F602 02d1
	movs     r0, #1                   ; 0223F604 0120
	str      r0, [sp, #0x18]          ; 0223F606 0690
	b        .loc_0223F61C            ; 0223F608 08e0
.loc_0223F60A:
	ldr      r0, [sp, #0xc]           ; 0223F60A 0398
	adds     r4, #0x30                ; 0223F60C 3034
	adds     r0, r0, #1               ; 0223F60E 401c
	str      r0, [sp, #0xc]           ; 0223F610 0390
	ldr      r0, [sp]                 ; 0223F612 0098
	ldr      r1, [r0]                 ; 0223F614 0168
	ldr      r0, [sp, #0xc]           ; 0223F616 0398
	cmp      r0, r1                   ; 0223F618 8842
	blo      .loc_0223F5C8            ; 0223F61A d5d3
.loc_0223F61C:
	ldr      r0, [sp, #0x18]          ; 0223F61C 0698
	cmp      r0, #0                   ; 0223F61E 0028
	beq      .loc_0223F62C            ; 0223F620 04d0
	ldr      r0, [sp, #0x14]          ; 0223F622 0598
	cmp      r0, #0                   ; 0223F624 0028
	bne      .loc_0223F62C            ; 0223F626 01d1
	movs     r0, #1                   ; 0223F628 0120
	str      r0, [sp, #0x20]          ; 0223F62A 0890
.loc_0223F62C:
	ldr      r0, [sp, #0x20]          ; 0223F62C 0898
	cmp      r0, #0                   ; 0223F62E 0028
	beq      .loc_0223F63C            ; 0223F630 04d0
	ldr      r1, [sp, #0xc]           ; 0223F632 0399
	ldr      r0, [sp, #8]             ; 0223F634 0298
	str      r1, [r0]                 ; 0223F636 0160
	movs     r0, #1                   ; 0223F638 0120
	str      r0, [sp, #0x1c]          ; 0223F63A 0790
.loc_0223F63C:
	ldr      r0, [sp, #0x1c]          ; 0223F63C 0798
	add      sp, #0x6c                ; 0223F63E 1bb0
	pop      {r4, r5, r6, r7, pc}     ; 0223F640 f0bd
	.hword   0x46C0              ; 0223F642
	; ptr to string "******"
	.word    0x022605D4          ; 0223F644


Sub_0223F648::
; Uses multiply instructions
; Contains a loop
; thumb at 0x0223F648, 0x294 bytes
; calls: Sub_02241FF0, Sub_02241FD4, Sub_0223EE40, Sub_0223F184, Memcpy_0223EDFC, WifiSetup_0223F47C, Sub_02242058, Sub_02242254 ...
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223F648 f8b5
	sub      sp, #0x70                ; 0223F64A 9cb0
	movs     r0, #0                   ; 0223F64C 0020
	str      r0, [sp, #8]             ; 0223F64E 0290
	str      r0, [sp, #0x20]          ; 0223F650 0890
	ldr      r0, [pc, #0x26c]         ; 0223F652 9b48
	movs     r4, #0                   ; 0223F654 0024
	ldr      r1, [r0, #0x70]          ; 0223F656 016f
	movs     r0, #0x30                ; 0223F658 3020
	muls     r0, r1, r0               ; 0223F65A 4843
	str      r0, [sp, #0x10]          ; 0223F65C 0490
	adds     r0, #0x34                ; 0223F65E 3430
	str      r0, [sp, #0x10]          ; 0223F660 0490
	ldr      r1, [sp, #0x10]          ; 0223F662 0499
	movs     r0, #1                   ; 0223F664 0120
	mvns     r4, r4                   ; 0223F666 e443
	bl       Sub_02241FF0             ; 0223F668 02f0c2fc
	str      r0, [sp, #0xc]           ; 0223F66C 0390
	cmp      r0, #0                   ; 0223F66E 0028
	beq      .loc_0223F680            ; 0223F670 06d0
	ldr      r1, [sp, #0x10]          ; 0223F672 0499
	movs     r0, #1                   ; 0223F674 0120
	bl       Sub_02241FF0             ; 0223F676 02f0bbfc
	str      r0, [sp, #8]             ; 0223F67A 0290
	cmp      r0, #0                   ; 0223F67C 0028
	bne      .loc_0223F682            ; 0223F67E 00d1
.loc_0223F680:
	b        .loc_0223F8A6            ; 0223F680 11e1
.loc_0223F682:
	movs     r0, #0                   ; 0223F682 0020
	str      r0, [sp, #0x1c]          ; 0223F684 0790
	b        .loc_0223F86E            ; 0223F686 f2e0
.loc_0223F688:
	bl       Sub_02241FD4             ; 0223F688 02f0a4fc
	; ptr 0x02260568
	ldr      r1, [pc, #0x234]         ; 0223F68C 8d49
	ldr      r1, [r1, #0xc]           ; 0223F68E c968
	cmp      r0, r1                   ; 0223F690 8842
	bhs      .loc_0223F772            ; 0223F692 6ed2
	movs     r0, #0                   ; 0223F694 0020
	ldr      r3, [pc, #0x230]         ; 0223F696 8c4b
	adds     r1, r0, #0               ; 0223F698 011c
	adds     r2, r0, #0               ; 0223F69A 021c
	bl       Sub_0223EE40             ; 0223F69C fff7d0fb
	cmp      r0, #0                   ; 0223F6A0 0028
	bne      .loc_0223F6AA            ; 0223F6A2 02d1
	movs     r4, #1                   ; 0223F6A4 0124
	mvns     r4, r4                   ; 0223F6A6 e443
	b        .loc_0223F8A6            ; 0223F6A8 fde0
.loc_0223F6AA:
	add      r0, sp, #0x24            ; 0223F6AA 09a8
	blx      Sub_02006BC0             ; 0223F6AC c7f588ea
	movs     r0, #0x13                ; 0223F6B0 1320
	str      r0, [sp]                 ; 0223F6B2 0090
	ldr      r1, [pc, #0x214]         ; 0223F6B4 8549
	; ptr 0x0223F1ED
	ldr      r3, [pc, #0x218]         ; 0223F6B6 864b
	add      r0, sp, #0x24            ; 0223F6B8 09a8
	movs     r2, #0                   ; 0223F6BA 0022
	blx      Timer_02006CF8           ; 0223F6BC c7f51ceb
	ldr      r7, [pc, #0x1fc]         ; 0223F6C0 7f4f
	movs     r5, #1                   ; 0223F6C2 0125
	movs     r4, #0                   ; 0223F6C4 0024
	add      r6, sp, #0x24            ; 0223F6C6 09ae
.loc_0223F6C8:
	movs     r0, #0xa                 ; 0223F6C8 0a20
	blx      Sub_02005934             ; 0223F6CA c6f534e9
	bl       Sub_02241FD4             ; 0223F6CE 02f081fc
	; ptr 0x02260568
	ldr      r1, [pc, #0x1f0]         ; 0223F6D2 7c49
	ldr      r1, [r1, #0xc]           ; 0223F6D4 c968
	cmp      r0, r1                   ; 0223F6D6 8842
	bhs      .loc_0223F75C            ; 0223F6D8 40d2
	ldr      r0, [r7, #0x10]          ; 0223F6DA 3869
	cmp      r0, #0                   ; 0223F6DC 0028
	bne      .loc_0223F75C            ; 0223F6DE 3dd1
	bl       Sub_0223F184             ; 0223F6E0 fff750fd
	cmp      r0, #0                   ; 0223F6E4 0028
	beq      .loc_0223F758            ; 0223F6E6 37d0
.loc_0223F6E8:
	cmp      r0, #0x13                ; 0223F6E8 1328
	bhi      .loc_0223F74E            ; 0223F6EA 30d8
	adds     r0, r0, r0               ; 0223F6EC 0018
	add      r0, pc                   ; 0223F6EE 7844
	ldrh     r0, [r0, #6]             ; 0223F6F0 c088
	lsls     r0, r0, #0x10            ; 0223F6F2 0004
	asrs     r0, r0, #0x10            ; 0223F6F4 0014
	add      pc, r0                   ; 0223F6F6 8744
	.word    0x00540054          ; 0223F6F8
	.word    0x00540054          ; 0223F6FC
	.word    0x002A0056          ; 0223F700
	.word    0x00540054          ; 0223F704
	.word    0x00540056          ; 0223F708
	.word    0x00540050          ; 0223F70C
	.word    0x00540054          ; 0223F710
	.word    0x00540054          ; 0223F714
	.word    0x00540054          ; 0223F718
	.word    0x00260056          ; 0223F71C
.loc_0223F720:
	movs     r5, #0                   ; 0223F720 0025
	b        .loc_0223F750            ; 0223F722 15e0
.loc_0223F724:
	ldr      r0, [r7, #0x5c]          ; 0223F724 f86d
	ldr      r1, [r7, #0x70]          ; 0223F726 396f
	bl       Memcpy_0223EDFC          ; 0223F728 fff768fb
	cmp      r0, r4                   ; 0223F72C a042
	ble      .loc_0223F750            ; 0223F72E 0fdd
	adds     r4, r0, #0               ; 0223F730 041c
	adds     r0, r6, #0               ; 0223F732 301c
	blx      Timer_02006D64           ; 0223F734 c7f516eb
	movs     r0, #0x13                ; 0223F738 1320
	str      r0, [sp]                 ; 0223F73A 0090
	ldr      r1, [pc, #0x18c]         ; 0223F73C 6349
	; ptr 0x0223F1ED
	ldr      r3, [pc, #0x190]         ; 0223F73E 644b
	adds     r0, r6, #0               ; 0223F740 301c
	movs     r2, #0                   ; 0223F742 0022
	blx      Timer_02006CF8           ; 0223F744 c7f5d8ea
	b        .loc_0223F750            ; 0223F748 02e0
.loc_0223F74A:
	movs     r5, #0                   ; 0223F74A 0025
	b        .loc_0223F750            ; 0223F74C 00e0
.loc_0223F74E:
	movs     r5, #0                   ; 0223F74E 0025
.loc_0223F750:
	bl       Sub_0223F184             ; 0223F750 fff718fd
	cmp      r0, #0                   ; 0223F754 0028
	bne      .loc_0223F6E8            ; 0223F756 c7d1
.loc_0223F758:
	cmp      r5, #0                   ; 0223F758 002d
	bne      .loc_0223F6C8            ; 0223F75A b5d1
.loc_0223F75C:
	add      r0, sp, #0x24            ; 0223F75C 09a8
	blx      Timer_02006D64           ; 0223F75E c7f502eb
.loc_0223F762:
	bl       Sub_0223F184             ; 0223F762 fff70ffd
	cmp      r0, #0                   ; 0223F766 0028
	bne      .loc_0223F762            ; 0223F768 fbd1
	ldr      r1, [pc, #0x154]         ; 0223F76A 5549
	ldr      r0, [r1, #0x10]          ; 0223F76C 0869
	cmp      r0, #0                   ; 0223F76E 0028
	beq      .loc_0223F774            ; 0223F770 00d0
.loc_0223F772:
	b        .loc_0223F87E            ; 0223F772 84e0
.loc_0223F774:
	movs     r0, #0                   ; 0223F774 0020
	str      r0, [sp, #0x14]          ; 0223F776 0590
	ldr      r0, [r1, #0x70]          ; 0223F778 086f
	cmp      r4, r0                   ; 0223F77A 8442
	blt      .loc_0223F784            ; 0223F77C 02db
	ldr      r0, [sp, #0x14]          ; 0223F77E 0598
	subs     r4, r0, #6               ; 0223F780 841f
	b        .loc_0223F8A6            ; 0223F782 90e0
.loc_0223F784:
	ldr      r0, [sp, #0x14]          ; 0223F784 0598
	ldr      r5, [r1, #0x5c]          ; 0223F786 cd6d
	str      r0, [sp, #0x18]          ; 0223F788 0690
	cmp      r4, #0                   ; 0223F78A 002c
	ble      .loc_0223F7FA            ; 0223F78C 35dd
	ble      .loc_0223F7FA            ; 0223F78E 34dd
	ldr      r0, [sp, #0xc]           ; 0223F790 0398
	ldr      r7, [sp, #0xc]           ; 0223F792 039f
	str      r0, [sp, #4]             ; 0223F794 0190
	adds     r0, #8                   ; 0223F796 0830
	adds     r6, r7, #0               ; 0223F798 3e1c
	str      r0, [sp, #4]             ; 0223F79A 0190
	adds     r6, #0x2c                ; 0223F79C 2c36
.loc_0223F79E:
	adds     r1, r5, #0               ; 0223F79E 291c
	ldr      r0, [sp, #4]             ; 0223F7A0 0198
	adds     r1, #0xc                 ; 0223F7A2 0c31
	movs     r2, #0x20                ; 0223F7A4 2022
	blx      Memcpy_0201C5C0          ; 0223F7A6 dcf50cef
	ldrh     r0, [r5, #0xa]           ; 0223F7AA 6889
	str      r0, [r7, #4]             ; 0223F7AC 7860
	ldrh     r0, [r5, #0xa]           ; 0223F7AE 6889
	adds     r1, r7, r0               ; 0223F7B0 3918
	movs     r0, #0                   ; 0223F7B2 0020
	strb     r0, [r1, #8]             ; 0223F7B4 0872
	ldrh     r1, [r5, #0x2c]          ; 0223F7B6 a98d
	movs     r0, #0x10                ; 0223F7B8 1020
	tst      r0, r1                   ; 0223F7BA 0842
	beq      .loc_0223F7C2            ; 0223F7BC 01d0
	movs     r0, #1                   ; 0223F7BE 0120
	b        .loc_0223F7C4            ; 0223F7C0 00e0
.loc_0223F7C2:
	movs     r0, #0                   ; 0223F7C2 0020
.loc_0223F7C4:
	strh     r0, [r7, #0x32]          ; 0223F7C4 7886
	ldrb     r0, [r5, #4]             ; 0223F7C6 2879
	adds     r7, #0x30                ; 0223F7C8 3037
	strb     r0, [r6]                 ; 0223F7CA 3070
	ldrb     r0, [r5, #5]             ; 0223F7CC 6879
	strb     r0, [r6, #1]             ; 0223F7CE 7070
	ldrb     r0, [r5, #6]             ; 0223F7D0 a879
	strb     r0, [r6, #2]             ; 0223F7D2 b070
	ldrb     r0, [r5, #7]             ; 0223F7D4 e879
	strb     r0, [r6, #3]             ; 0223F7D6 f070
	ldrb     r0, [r5, #8]             ; 0223F7D8 287a
	strb     r0, [r6, #4]             ; 0223F7DA 3071
	ldrb     r0, [r5, #9]             ; 0223F7DC 687a
	adds     r5, #0xc0                ; 0223F7DE c035
	strb     r0, [r6, #5]             ; 0223F7E0 7071
	ldr      r0, [sp, #4]             ; 0223F7E2 0198
	adds     r6, #0x30                ; 0223F7E4 3036
	adds     r0, #0x30                ; 0223F7E6 3030
	str      r0, [sp, #4]             ; 0223F7E8 0190
	ldr      r0, [sp, #0x14]          ; 0223F7EA 0598
	adds     r0, r0, #1               ; 0223F7EC 401c
	str      r0, [sp, #0x14]          ; 0223F7EE 0590
	ldr      r0, [sp, #0x18]          ; 0223F7F0 0698
	adds     r0, r0, #1               ; 0223F7F2 401c
	str      r0, [sp, #0x18]          ; 0223F7F4 0690
	cmp      r0, r4                   ; 0223F7F6 a042
	blt      .loc_0223F79E            ; 0223F7F8 d1db
.loc_0223F7FA:
	ldr      r0, [sp, #0xc]           ; 0223F7FA 0398
	str      r4, [r0]                 ; 0223F7FC 0460
	ldr      r0, [pc, #0xc0]          ; 0223F7FE 3048
	ldr      r0, [r0, #0x38]          ; 0223F800 806b
	cmp      r0, #1                   ; 0223F802 0128
	beq      .loc_0223F854            ; 0223F804 26d0
	ldr      r0, [sp, #0xc]           ; 0223F806 0398
	ldr      r1, [sp, #8]             ; 0223F808 0299
	add      r2, sp, #0x20            ; 0223F80A 08aa
	bl       WifiSetup_0223F47C       ; 0223F80C fff736fe
	cmp      r0, #0                   ; 0223F810 0028
	beq      .loc_0223F854            ; 0223F812 1fd0
	ldr      r0, [sp, #0xc]           ; 0223F814 0398
	ldr      r2, [sp, #0x20]          ; 0223F816 089a
	adds     r1, r0, #4               ; 0223F818 011d
	movs     r0, #0x30                ; 0223F81A 3020
	muls     r0, r2, r0               ; 0223F81C 5043
	adds     r4, r1, r0               ; 0223F81E 0c18
	ldr      r0, [pc, #0x9c]          ; 0223F820 2748
	adds     r1, r4, #4               ; 0223F822 211d
	str      r2, [r0, #0x18]          ; 0223F824 8261
	ldr      r0, [pc, #0xac]          ; 0223F826 2b48
	blx      Sub_0201EA14             ; 0223F828 dff5f4e8
	adds     r0, r4, #0               ; 0223F82C 201c
	adds     r4, #0x28                ; 0223F82E 2834
	ldrb     r2, [r4]                 ; 0223F830 2278
	ldr      r1, [pc, #0xa4]          ; 0223F832 2949
	adds     r0, #0x28                ; 0223F834 2830
	strb     r2, [r1]                 ; 0223F836 0a70
	ldrb     r2, [r0, #1]             ; 0223F838 4278
	strb     r2, [r1, #1]             ; 0223F83A 4a70
	ldrb     r2, [r0, #2]             ; 0223F83C 8278
	strb     r2, [r1, #2]             ; 0223F83E 8a70
	ldrb     r2, [r0, #3]             ; 0223F840 c278
	strb     r2, [r1, #3]             ; 0223F842 ca70
	ldrb     r2, [r0, #4]             ; 0223F844 0279
	strb     r2, [r1, #4]             ; 0223F846 0a71
	ldrb     r0, [r0, #5]             ; 0223F848 4079
	strb     r0, [r1, #5]             ; 0223F84A 4871
	add      r0, sp, #0x50            ; 0223F84C 14a8
	bl       Sub_02242058             ; 0223F84E 02f003fc
	b        .loc_0223F87E            ; 0223F852 14e0
.loc_0223F854:
	ldr      r0, [sp, #8]             ; 0223F854 0298
	ldr      r1, [sp, #0xc]           ; 0223F856 0399
	ldr      r2, [sp, #0x10]          ; 0223F858 049a
	blx      Memcpy_0201C5C0          ; 0223F85A dcf5b2ee
	ldr      r0, [pc, #0x60]          ; 0223F85E 1848
	movs     r1, #2                   ; 0223F860 0221
	str      r1, [r0, #0x38]          ; 0223F862 8163
	bl       Sub_02242254             ; 0223F864 02f0f6fc
	ldr      r0, [sp, #0x1c]          ; 0223F868 0798
	adds     r0, r0, #1               ; 0223F86A 401c
	str      r0, [sp, #0x1c]          ; 0223F86C 0790
.loc_0223F86E:
	ldr      r0, [sp, #0x1c]          ; 0223F86E 0798
	cmp      r0, #0x1e                ; 0223F870 1e28
	bge      .loc_0223F87E            ; 0223F872 04da
	ldr      r0, [pc, #0x48]          ; 0223F874 1248
	ldr      r0, [r0, #0x10]          ; 0223F876 0069
	cmp      r0, #0                   ; 0223F878 0028
	bne      .loc_0223F87E            ; 0223F87A 00d1
	b        .loc_0223F688            ; 0223F87C 04e7
.loc_0223F87E:
	ldr      r0, [sp, #0x1c]          ; 0223F87E 0798
	cmp      r0, #0x1e                ; 0223F880 1e28
	bge      .loc_0223F890            ; 0223F882 05da
	bl       Sub_02241FD4             ; 0223F884 02f0a6fb
	; ptr 0x02260568
	ldr      r1, [pc, #0x38]          ; 0223F888 0e49
	ldr      r1, [r1, #0xc]           ; 0223F88A c968
	cmp      r0, r1                   ; 0223F88C 8842
	bls      .loc_0223F896            ; 0223F88E 02d9
.loc_0223F890:
	movs     r4, #2                   ; 0223F890 0224
	mvns     r4, r4                   ; 0223F892 e443
	b        .loc_0223F8A6            ; 0223F894 07e0
.loc_0223F896:
	ldr      r0, [pc, #0x28]          ; 0223F896 0a48
	ldr      r0, [r0, #0x10]          ; 0223F898 0069
	cmp      r0, #0                   ; 0223F89A 0028
	beq      .loc_0223F8A4            ; 0223F89C 02d0
	movs     r4, #7                   ; 0223F89E 0724
	mvns     r4, r4                   ; 0223F8A0 e443
	b        .loc_0223F8A6            ; 0223F8A2 00e0
.loc_0223F8A4:
	movs     r4, #1                   ; 0223F8A4 0124
.loc_0223F8A6:
	ldr      r0, [sp, #0xc]           ; 0223F8A6 0398
	cmp      r0, #0                   ; 0223F8A8 0028
	beq      .loc_0223F8B0            ; 0223F8AA 01d0
	bl       Sub_02242014             ; 0223F8AC 02f0b2fb
.loc_0223F8B0:
	ldr      r0, [sp, #8]             ; 0223F8B0 0298
	cmp      r0, #0                   ; 0223F8B2 0028
	beq      .loc_0223F8BA            ; 0223F8B4 01d0
	bl       Sub_02242014             ; 0223F8B6 02f0adfb
.loc_0223F8BA:
	adds     r0, r4, #0               ; 0223F8BA 201c
	add      sp, #0x70                ; 0223F8BC 1cb0
	pop      {r3, r4, r5, r6, r7, pc} ; 0223F8BE f8bd
	.word    0x022629D0          ; 0223F8C0
	.word    0x02260568          ; 0223F8C4
	.word    0x0030BFFE          ; 0223F8C8
	.word    0x000FFB10          ; 0223F8CC
	.word    0x0223F1ED          ; 0223F8D0
	.word    0x02262EE0          ; 0223F8D4
	.word    0x02262E80          ; 0223F8D8


Sub_0223F8DC::
; Leaf function (calls nothing)
; thumb at 0x0223F8DC, 0x18 bytes
; called from 1 known site(s)
	.thumb
	push     {r3, lr}                 ; 0223F8DC 08b5
	ldr      r2, [sp, #8]             ; 0223F8DE 029a
	str      r1, [sp]                 ; 0223F8E0 0091
	adds     r1, r3, #0               ; 0223F8E2 191c
	movs     r3, #0                   ; 0223F8E4 0023
.loc_0223F8E6:
	blx      Sub_02073778             ; 0223F8E6 33f648ef
	cmp      r0, #0                   ; 0223F8EA 0028
	bge      .loc_0223F8F2            ; 0223F8EC 01da
	movs     r0, #3                   ; 0223F8EE 0320
	mvns     r0, r0                   ; 0223F8F0 c043
.loc_0223F8F2:
	pop      {r3, pc}                 ; 0223F8F2 08bd


Sub_0223F8F4::
; General logic (not yet identified)
; thumb at 0x0223F8F4, 0x3C bytes
; calls: Sub_0223F8DC
; called from 0 known site(s)
	.thumb
	push     {r4, r5, r6, lr}         ; 0223F8F4 70b5
	sub      sp, #0x10                ; 0223F8F6 84b0
	adds     r5, r0, #0               ; 0223F8F8 051c
	adds     r6, r1, #0               ; 0223F8FA 0e1c
	movs     r1, #8                   ; 0223F8FC 0821
	add      r0, sp, #4               ; 0223F8FE 01a8
	strb     r1, [r0, #4]             ; 0223F900 0171
	movs     r1, #2                   ; 0223F902 0221
	strb     r1, [r0, #5]             ; 0223F904 4171
	subs     r1, r1, #3               ; 0223F906 c91e
	str      r1, [sp, #0xc]           ; 0223F908 0391
	ldr      r1, [pc, #0x20]          ; 0223F90A 0849
	adds     r4, r2, #0               ; 0223F90C 141c
	strh     r1, [r0, #6]             ; 0223F90E c180
	blx      Sub_0207310C             ; 0223F910 33f6fceb
	add      r1, sp, #4               ; 0223F914 01a9
	blx      Sub_02073D70             ; 0223F916 34f62cea
	adds     r0, r5, #0               ; 0223F91A 281c
	add      r1, sp, #8               ; 0223F91C 02a9
	add      r2, sp, #4               ; 0223F91E 01aa
	adds     r3, r6, #0               ; 0223F920 331c
	str      r4, [sp]                 ; 0223F922 0094
	bl       Sub_0223F8DC             ; 0223F924 fff7daff
	add      sp, #0x10                ; 0223F928 04b0
	pop      {r4, r5, r6, pc}         ; 0223F92A 70bd
	.word    0x000001E6          ; 0223F92C


Sub_0223F930::
; Leaf function (calls nothing)
; thumb at 0x0223F930, 0xC bytes
; called from 1 known site(s)
	.thumb
	adds     r1, r2, #0               ; 0223F930 111c
	adds     r2, r3, #0               ; 0223F932 1a1c
	; func pointer
	ldr      r3, [pc, #0]             ; 0223F934 004b
	bx       r3                       ; 0223F936 1847
	; func pointer -> Sub_0223F8F4
	.word    0x0223F8F5          ; 0223F938


Sub_0223F93C::
; Leaf function (calls nothing)
; Contains a loop
; thumb at 0x0223F93C, 0x70 bytes
; called from 2 known site(s)
	.thumb
	push     {r3, r4, r5, r6}         ; 0223F93C 78b4
	ldrh     r5, [r0]                 ; 0223F93E 0588
	movs     r3, #0                   ; 0223F940 0023
	asrs     r4, r5, #8               ; 0223F942 2c12
	lsls     r4, r4, #0x18            ; 0223F944 2406
	lsrs     r6, r4, #0x18            ; 0223F946 260e
	lsls     r4, r5, #8               ; 0223F948 2c02
.loc_0223F94A:
	movs     r5, #0xff                ; 0223F94A ff25
	lsls     r5, r5, #8               ; 0223F94C 2d02
	ands     r4, r5                   ; 0223F94E 2c40
	orrs     r4, r6                   ; 0223F950 3443
	lsls     r4, r4, #0x10            ; 0223F952 2404
	lsrs     r4, r4, #0x10            ; 0223F954 240c
	str      r4, [r1]                 ; 0223F956 0c60
	ldrh     r6, [r0, #2]             ; 0223F958 4688
	asrs     r1, r6, #8               ; 0223F95A 3112
	lsls     r1, r1, #0x18            ; 0223F95C 0906
	lsrs     r4, r1, #0x18            ; 0223F95E 0c0e
	lsls     r1, r6, #8               ; 0223F960 3102
	ands     r1, r5                   ; 0223F962 2940
	orrs     r1, r4                   ; 0223F964 2143
	lsls     r1, r1, #0x10            ; 0223F966 0904
	lsrs     r4, r1, #0x10            ; 0223F968 0c0c
	adds     r1, r0, #6               ; 0223F96A 811d
	str      r4, [r2]                 ; 0223F96C 1460
	adds     r2, r1, r4               ; 0223F96E 0a19
	adds     r4, r0, #0               ; 0223F970 041c
	cmp      r0, r2                   ; 0223F972 9042
	bhs      .loc_0223F980            ; 0223F974 04d2
.loc_0223F976:
	ldrb     r1, [r4]                 ; 0223F976 2178
	adds     r4, r4, #1               ; 0223F978 641c
	adds     r3, r3, r1               ; 0223F97A 5b18
	cmp      r4, r2                   ; 0223F97C 9442
	blo      .loc_0223F976            ; 0223F97E fad3
.loc_0223F980:
	ldrh     r5, [r2]                 ; 0223F980 1588
	lsls     r1, r3, #0x10            ; 0223F982 1904
	lsrs     r1, r1, #0x10            ; 0223F984 090c
	asrs     r2, r5, #8               ; 0223F986 2a12
	lsls     r2, r2, #0x18            ; 0223F988 1206
	lsrs     r4, r2, #0x18            ; 0223F98A 140e
	movs     r2, #0xff                ; 0223F98C ff22
	lsls     r3, r5, #8               ; 0223F98E 2b02
	lsls     r2, r2, #8               ; 0223F990 1202
	ands     r2, r3                   ; 0223F992 1a40
	orrs     r2, r4                   ; 0223F994 2243
	lsls     r2, r2, #0x10            ; 0223F996 1204
	lsrs     r2, r2, #0x10            ; 0223F998 120c
	cmp      r1, r2                   ; 0223F99A 9142
	beq      .loc_0223F9A4            ; 0223F99C 02d0
	movs     r0, #0                   ; 0223F99E 0020
	pop      {r3, r4, r5, r6}         ; 0223F9A0 78bc
	bx       lr                       ; 0223F9A2 7047
.loc_0223F9A4:
	adds     r0, r0, #6               ; 0223F9A4 801d
	pop      {r3, r4, r5, r6}         ; 0223F9A6 78bc
	bx       lr                       ; 0223F9A8 7047
	.hword   0x0000              ; 0223F9AA


Sub_0223F9AC::
; Leaf function (calls nothing)
; thumb at 0x0223F9AC, 0x50 bytes
; called from 3 known site(s)
	.thumb
	push     {r3, r4, r5, r6}         ; 0223F9AC 78b4
	adds     r4, r0, #0               ; 0223F9AE 041c
	ldr      r0, [r4]                 ; 0223F9B0 2068
	cmp      r0, r1                   ; 0223F9B2 8842
	blo      .loc_0223F9BC            ; 0223F9B4 02d3
	movs     r0, #0                   ; 0223F9B6 0020
	pop      {r3, r4, r5, r6}         ; 0223F9B8 78bc
	bx       lr                       ; 0223F9BA 7047
.loc_0223F9BC:
	ldrh     r5, [r0]                 ; 0223F9BC 0588
	asrs     r1, r5, #8               ; 0223F9BE 2912
	lsls     r1, r1, #0x18            ; 0223F9C0 0906
	lsrs     r6, r1, #0x18            ; 0223F9C2 0e0e
	lsls     r1, r5, #8               ; 0223F9C4 2902
	movs     r5, #0xff                ; 0223F9C6 ff25
	lsls     r5, r5, #8               ; 0223F9C8 2d02
	ands     r1, r5                   ; 0223F9CA 2940
	orrs     r1, r6                   ; 0223F9CC 3143
	lsls     r1, r1, #0x10            ; 0223F9CE 0904
	lsrs     r1, r1, #0x10            ; 0223F9D0 090c
	str      r1, [r2]                 ; 0223F9D2 1160
	ldrh     r6, [r0, #2]             ; 0223F9D4 4688
	adds     r0, r0, #4               ; 0223F9D6 001d
	asrs     r1, r6, #8               ; 0223F9D8 3112
	lsls     r1, r1, #0x18            ; 0223F9DA 0906
	lsrs     r2, r1, #0x18            ; 0223F9DC 0a0e
	lsls     r1, r6, #8               ; 0223F9DE 3102
	ands     r1, r5                   ; 0223F9E0 2940
	orrs     r1, r2                   ; 0223F9E2 1143
	lsls     r1, r1, #0x10            ; 0223F9E4 0904
	lsrs     r2, r1, #0x10            ; 0223F9E6 0a0c
	str      r2, [r3]                 ; 0223F9E8 1a60
	adds     r2, #0xb                 ; 0223F9EA 0b32
	movs     r1, #7                   ; 0223F9EC 0721
	bics     r2, r1                   ; 0223F9EE 8a43
	subs     r1, r2, #4               ; 0223F9F0 111f
	adds     r1, r0, r1               ; 0223F9F2 4118
	str      r1, [r4]                 ; 0223F9F4 2160
	pop      {r3, r4, r5, r6}         ; 0223F9F6 78bc
	bx       lr                       ; 0223F9F8 7047
	.hword   0x0000              ; 0223F9FA


Sub_0223F9FC::
; General logic (not yet identified)
; thumb at 0x0223F9FC, 0x34 bytes
; calls: Sub_0223F9AC
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, lr}     ; 0223F9FC 78b5
	sub      sp, #4                   ; 0223F9FE 81b0
	adds     r5, r0, #0               ; 0223FA00 051c
	adds     r5, #8                   ; 0223FA02 0835
	str      r5, [sp]                 ; 0223FA04 0095
	adds     r3, r2, #0               ; 0223FA06 131c
	ldrh     r2, [r0]                 ; 0223FA08 0288
	adds     r4, r1, #0               ; 0223FA0A 0c1c
	add      r0, sp, #0               ; 0223FA0C 00a8
	asrs     r1, r2, #8               ; 0223FA0E 1112
	lsls     r6, r2, #8               ; 0223FA10 1602
	movs     r2, #0xff                ; 0223FA12 ff22
	lsls     r1, r1, #0x18            ; 0223FA14 0906
	lsls     r2, r2, #8               ; 0223FA16 1202
	lsrs     r1, r1, #0x18            ; 0223FA18 090e
	ands     r2, r6                   ; 0223FA1A 3240
	orrs     r1, r2                   ; 0223FA1C 1143
	lsls     r1, r1, #0x10            ; 0223FA1E 0904
	lsrs     r1, r1, #0x10            ; 0223FA20 090c
	adds     r1, r5, r1               ; 0223FA22 6918
	adds     r2, r4, #0               ; 0223FA24 221c
	bl       Sub_0223F9AC             ; 0223FA26 fff7c1ff
	add      sp, #4                   ; 0223FA2A 01b0
	pop      {r3, r4, r5, r6, pc}     ; 0223FA2C 78bd
	.hword   0x0000              ; 0223FA2E


Sub_0223FA30::
; Contains a loop
; thumb at 0x0223FA30, 0xC4 bytes
; calls: Sub_02240670
; called from 2 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223FA30 f8b5
	sub      sp, #8                   ; 0223FA32 82b0
	adds     r7, r3, #0               ; 0223FA34 1f1c
	adds     r6, r0, #0               ; 0223FA36 061c
	adds     r0, r7, #0               ; 0223FA38 381c
	subs     r0, #8                   ; 0223FA3A 0838
	str      r1, [sp, #4]             ; 0223FA3C 0191
	lsls     r0, r0, #0x10            ; 0223FA3E 0004
	adds     r1, r2, #0               ; 0223FA40 111c
	movs     r5, #0                   ; 0223FA42 0025
	strb     r5, [r1]                 ; 0223FA44 0d70
	lsrs     r0, r0, #0x10            ; 0223FA46 000c
	strb     r5, [r1, #1]             ; 0223FA48 4d70
	asrs     r2, r0, #8               ; 0223FA4A 0212
	strb     r5, [r1, #2]             ; 0223FA4C 8d70
	lsls     r2, r2, #0x18            ; 0223FA4E 1206
	strb     r5, [r1, #3]             ; 0223FA50 cd70
	lsrs     r3, r2, #0x18            ; 0223FA52 130e
	lsls     r2, r0, #8               ; 0223FA54 0202
	movs     r0, #0xff                ; 0223FA56 ff20
	strb     r5, [r1, #4]             ; 0223FA58 0d71
	lsls     r0, r0, #8               ; 0223FA5A 0002
	strb     r5, [r1, #5]             ; 0223FA5C 4d71
	ands     r0, r2                   ; 0223FA5E 1040
	strb     r5, [r1, #6]             ; 0223FA60 8d71
	orrs     r0, r3                   ; 0223FA62 1843
	strb     r5, [r1, #7]             ; 0223FA64 cd71
	ldr      r3, [sp, #0x20]          ; 0223FA66 089b
	adds     r4, r6, #0               ; 0223FA68 341c
	strh     r0, [r1]                 ; 0223FA6A 0880
	cmp      r3, #0                   ; 0223FA6C 002b
	beq      .loc_0223FA80            ; 0223FA6E 07d0
	movs     r0, #0x10                ; 0223FA70 1020
	str      r0, [sp]                 ; 0223FA72 0090
	adds     r0, r6, #6               ; 0223FA74 b01d
	adds     r2, r7, #0               ; 0223FA76 3a1c
	bl       Sub_02240670             ; 0223FA78 00f0fafd
	adds     r7, #8                   ; 0223FA7C 0837
	b        .loc_0223FA88            ; 0223FA7E 03e0
.loc_0223FA80:
	adds     r0, r6, #6               ; 0223FA80 b01d
	adds     r2, r7, #0               ; 0223FA82 3a1c
	blx      Memcpy_0201C5C0          ; 0223FA84 dcf59ced
.loc_0223FA88:
	movs     r0, #0                   ; 0223FA88 0020
	strb     r0, [r6]                 ; 0223FA8A 3070
	strb     r0, [r6, #1]             ; 0223FA8C 7070
	strb     r0, [r6, #2]             ; 0223FA8E b070
	strb     r0, [r6, #3]             ; 0223FA90 f070
	strb     r0, [r6, #4]             ; 0223FA92 3071
	strb     r0, [r6, #5]             ; 0223FA94 7071
	ldr      r0, [sp, #4]             ; 0223FA96 0198
	lsls     r0, r0, #0x10            ; 0223FA98 0004
	lsrs     r1, r0, #0x10            ; 0223FA9A 010c
	asrs     r0, r1, #8               ; 0223FA9C 0812
	lsls     r0, r0, #0x18            ; 0223FA9E 0006
	lsrs     r2, r0, #0x18            ; 0223FAA0 020e
	movs     r0, #0xff                ; 0223FAA2 ff20
	lsls     r1, r1, #8               ; 0223FAA4 0902
	lsls     r0, r0, #8               ; 0223FAA6 0002
	ands     r1, r0                   ; 0223FAA8 0140
	orrs     r1, r2                   ; 0223FAAA 1143
	strh     r1, [r6]                 ; 0223FAAC 3180
	lsls     r1, r7, #0x10            ; 0223FAAE 3904
	lsrs     r2, r1, #0x10            ; 0223FAB0 0a0c
	asrs     r1, r2, #8               ; 0223FAB2 1112
	lsls     r1, r1, #0x18            ; 0223FAB4 0906
	lsls     r2, r2, #8               ; 0223FAB6 1202
	lsrs     r1, r1, #0x18            ; 0223FAB8 090e
	ands     r0, r2                   ; 0223FABA 1040
	orrs     r0, r1                   ; 0223FABC 0843
	strh     r0, [r6, #2]             ; 0223FABE 7080
	adds     r0, r4, #6               ; 0223FAC0 a01d
	adds     r4, r0, r7               ; 0223FAC2 c419
	adds     r1, r6, #0               ; 0223FAC4 311c
	cmp      r6, r4                   ; 0223FAC6 a642
	bhs      .loc_0223FAD4            ; 0223FAC8 04d2
.loc_0223FACA:
	ldrb     r0, [r1]                 ; 0223FACA 0878
	adds     r1, r1, #1               ; 0223FACC 491c
	adds     r5, r5, r0               ; 0223FACE 2d18
	cmp      r1, r4                   ; 0223FAD0 a142
	blo      .loc_0223FACA            ; 0223FAD2 fad3
.loc_0223FAD4:
	lsls     r0, r5, #0x10            ; 0223FAD4 2804
	lsrs     r1, r0, #0x10            ; 0223FAD6 010c
	asrs     r0, r1, #8               ; 0223FAD8 0812
	lsls     r0, r0, #0x18            ; 0223FADA 0006
	lsrs     r2, r0, #0x18            ; 0223FADC 020e
	movs     r0, #0xff                ; 0223FADE ff20
	lsls     r1, r1, #8               ; 0223FAE0 0902
	lsls     r0, r0, #8               ; 0223FAE2 0002
	ands     r0, r1                   ; 0223FAE4 0840
	orrs     r0, r2                   ; 0223FAE6 1043
	strh     r0, [r4]                 ; 0223FAE8 2080
	adds     r0, r4, #2               ; 0223FAEA a01c
	subs     r0, r0, r6               ; 0223FAEC 801b
	add      sp, #8                   ; 0223FAEE 02b0
	pop      {r3, r4, r5, r6, r7, pc} ; 0223FAF0 f8bd
	.hword   0x0000              ; 0223FAF2


Sub_0223FAF4::
; Leaf function (calls nothing)
; thumb at 0x0223FAF4, 0x60 bytes
; called from 2 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223FAF4 f8b5
	adds     r5, r0, #0               ; 0223FAF6 051c
	lsls     r0, r1, #0x10            ; 0223FAF8 0804
	adds     r4, r3, #0               ; 0223FAFA 1c1c
	movs     r3, #0                   ; 0223FAFC 0023
	lsrs     r0, r0, #0x10            ; 0223FAFE 000c
	adds     r7, r2, #0               ; 0223FB00 171c
	strb     r3, [r5]                 ; 0223FB02 2b70
	asrs     r1, r0, #8               ; 0223FB04 0112
	lsls     r2, r0, #8               ; 0223FB06 0202
	movs     r0, #0xff                ; 0223FB08 ff20
	strb     r3, [r5, #1]             ; 0223FB0A 6b70
	lsls     r1, r1, #0x18            ; 0223FB0C 0906
	lsls     r0, r0, #8               ; 0223FB0E 0002
	strb     r3, [r5, #2]             ; 0223FB10 ab70
	lsrs     r1, r1, #0x18            ; 0223FB12 090e
	ands     r2, r0                   ; 0223FB14 0240
	orrs     r1, r2                   ; 0223FB16 1143
	strb     r3, [r5, #3]             ; 0223FB18 eb70
	adds     r2, r4, #0               ; 0223FB1A 221c
	strh     r1, [r5]                 ; 0223FB1C 2980
	adds     r2, #0xb                 ; 0223FB1E 0b32
	movs     r1, #7                   ; 0223FB20 0721
	bics     r2, r1                   ; 0223FB22 8a43
	lsls     r1, r4, #0x10            ; 0223FB24 2104
	subs     r6, r2, #4               ; 0223FB26 161f
	lsrs     r2, r1, #0x10            ; 0223FB28 0a0c
	asrs     r1, r2, #8               ; 0223FB2A 1112
	lsls     r1, r1, #0x18            ; 0223FB2C 0906
	lsls     r2, r2, #8               ; 0223FB2E 1202
	ands     r0, r2                   ; 0223FB30 1040
	lsrs     r1, r1, #0x18            ; 0223FB32 090e
	orrs     r0, r1                   ; 0223FB34 0843
	strh     r0, [r5, #2]             ; 0223FB36 6880
	adds     r5, r5, #4               ; 0223FB38 2d1d
	adds     r0, r5, #0               ; 0223FB3A 281c
	adds     r1, r3, #0               ; 0223FB3C 191c
	adds     r2, r6, #0               ; 0223FB3E 321c
	blx      Sub_0201C62C             ; 0223FB40 dcf574ed
	adds     r0, r5, #0               ; 0223FB44 281c
	adds     r1, r7, #0               ; 0223FB46 391c
	adds     r2, r4, #0               ; 0223FB48 221c
	blx      Memcpy_0201C5C0          ; 0223FB4A dcf53aed
	adds     r0, r5, r6               ; 0223FB4E a819
	pop      {r3, r4, r5, r6, r7, pc} ; 0223FB50 f8bd
	.hword   0x0000              ; 0223FB52


Sub_0223FB54::
; General logic (not yet identified)
; thumb at 0x0223FB54, 0x28 bytes
; calls: Sub_0223FAF4
; called from 1 known site(s)
	.thumb
	push     {r4, lr}                 ; 0223FB54 10b5
	adds     r4, r0, #0               ; 0223FB56 041c
	movs     r0, #0                   ; 0223FB58 0020
	strb     r0, [r4]                 ; 0223FB5A 2070
	strb     r0, [r4, #1]             ; 0223FB5C 6070
	strb     r0, [r4, #2]             ; 0223FB5E a070
	strb     r0, [r4, #3]             ; 0223FB60 e070
	strb     r0, [r4, #4]             ; 0223FB62 2071
	strb     r0, [r4, #5]             ; 0223FB64 6071
	strb     r0, [r4, #6]             ; 0223FB66 a071
	strb     r0, [r4, #7]             ; 0223FB68 e071
	adds     r0, r4, #0               ; 0223FB6A 201c
	adds     r0, #8                   ; 0223FB6C 0830
	bl       Sub_0223FAF4             ; 0223FB6E fff7c1ff
	subs     r0, r0, r4               ; 0223FB72 001b
	adds     r1, r0, #0               ; 0223FB74 011c
	subs     r1, #8                   ; 0223FB76 0839
	strh     r1, [r4]                 ; 0223FB78 2180
	pop      {r4, pc}                 ; 0223FB7A 10bd


Sub_0223FB7C::
; Contains a loop
; thumb at 0x0223FB7C, 0xD4 bytes
; calls: Sub_0223F93C, Sub_0223F9AC
; called from 1 known site(s)
	.thumb
	push     {r4, r5, r6, r7, lr}     ; 0223FB7C f0b5
	sub      sp, #0x1c                ; 0223FB7E 87b0
	str      r1, [sp]                 ; 0223FB80 0091
	add      r1, sp, #0x18            ; 0223FB82 06a9
	add      r2, sp, #0x14            ; 0223FB84 05aa
	bl       Sub_0223F93C             ; 0223FB86 fff7d9fe
	movs     r6, #0                   ; 0223FB8A 0026
	adds     r5, r0, #0               ; 0223FB8C 051c
	adds     r7, r6, #0               ; 0223FB8E 371c
	str      r5, [sp, #8]             ; 0223FB90 0295
	str      r6, [sp, #4]             ; 0223FB92 0196
	cmp      r5, #0                   ; 0223FB94 002d
	bne      .loc_0223FB9E            ; 0223FB96 02d1
	add      sp, #0x1c                ; 0223FB98 07b0
	adds     r0, r6, #0               ; 0223FB9A 301c
	pop      {r4, r5, r6, r7, pc}     ; 0223FB9C f0bd
.loc_0223FB9E:
	ldr      r0, [sp, #0x18]          ; 0223FB9E 0698
	cmp      r0, #1                   ; 0223FBA0 0128
	beq      .loc_0223FBAA            ; 0223FBA2 02d0
	add      sp, #0x1c                ; 0223FBA4 07b0
	adds     r0, r6, #0               ; 0223FBA6 301c
	pop      {r4, r5, r6, r7, pc}     ; 0223FBA8 f0bd
.loc_0223FBAA:
	ldr      r4, [sp, #0x14]          ; 0223FBAA 059c
	adds     r0, r5, #0               ; 0223FBAC 281c
	adds     r0, #8                   ; 0223FBAE 0830
	str      r0, [sp, #8]             ; 0223FBB0 0290
	add      r0, sp, #8               ; 0223FBB2 02a8
	adds     r1, r5, r4               ; 0223FBB4 2919
	add      r2, sp, #0x10            ; 0223FBB6 04aa
	add      r3, sp, #0xc             ; 0223FBB8 03ab
	bl       Sub_0223F9AC             ; 0223FBBA fff7f7fe
	cmp      r0, #0                   ; 0223FBBE 0028
	beq      .loc_0223FC2A            ; 0223FBC0 33d0
.loc_0223FBC2:
	ldr      r1, [sp, #0x10]          ; 0223FBC2 0499
	cmp      r1, #1                   ; 0223FBC4 0129
	beq      .loc_0223FBD2            ; 0223FBC6 04d0
	cmp      r1, #2                   ; 0223FBC8 0229
	beq      .loc_0223FBEA            ; 0223FBCA 0ed0
	cmp      r1, #5                   ; 0223FBCC 0529
	beq      .loc_0223FC04            ; 0223FBCE 19d0
	b        .loc_0223FC1A            ; 0223FBD0 23e0
.loc_0223FBD2:
	ldrh     r1, [r0]                 ; 0223FBD2 0188
	asrs     r0, r1, #8               ; 0223FBD4 0812
	lsls     r0, r0, #0x18            ; 0223FBD6 0006
	lsrs     r2, r0, #0x18            ; 0223FBD8 020e
	movs     r0, #0xff                ; 0223FBDA ff20
	lsls     r1, r1, #8               ; 0223FBDC 0902
	lsls     r0, r0, #8               ; 0223FBDE 0002
	ands     r0, r1                   ; 0223FBE0 0840
	orrs     r0, r2                   ; 0223FBE2 1043
	lsls     r0, r0, #0x10            ; 0223FBE4 0004
	lsrs     r6, r0, #0x10            ; 0223FBE6 060c
	b        .loc_0223FC1A            ; 0223FBE8 17e0
.loc_0223FBEA:
	ldrh     r1, [r0]                 ; 0223FBEA 0188
	asrs     r0, r1, #8               ; 0223FBEC 0812
	lsls     r2, r1, #8               ; 0223FBEE 0a02
	movs     r1, #0xff                ; 0223FBF0 ff21
	lsls     r0, r0, #0x18            ; 0223FBF2 0006
	lsls     r1, r1, #8               ; 0223FBF4 0902
	lsrs     r0, r0, #0x18            ; 0223FBF6 000e
	ands     r1, r2                   ; 0223FBF8 1140
	orrs     r0, r1                   ; 0223FBFA 0843
	lsls     r0, r0, #0x10            ; 0223FBFC 0004
	lsrs     r0, r0, #0x10            ; 0223FBFE 000c
	str      r0, [sp, #4]             ; 0223FC00 0190
	b        .loc_0223FC1A            ; 0223FC02 0ae0
.loc_0223FC04:
	ldrh     r1, [r0]                 ; 0223FC04 0188
	asrs     r0, r1, #8               ; 0223FC06 0812
	lsls     r0, r0, #0x18            ; 0223FC08 0006
	lsrs     r2, r0, #0x18            ; 0223FC0A 020e
	movs     r0, #0xff                ; 0223FC0C ff20
	lsls     r1, r1, #8               ; 0223FC0E 0902
	lsls     r0, r0, #8               ; 0223FC10 0002
	ands     r0, r1                   ; 0223FC12 0840
	orrs     r0, r2                   ; 0223FC14 1043
	lsls     r0, r0, #0x10            ; 0223FC16 0004
	lsrs     r7, r0, #0x10            ; 0223FC18 070c
.loc_0223FC1A:
	add      r0, sp, #8               ; 0223FC1A 02a8
	adds     r1, r5, r4               ; 0223FC1C 2919
	add      r2, sp, #0x10            ; 0223FC1E 04aa
	add      r3, sp, #0xc             ; 0223FC20 03ab
	bl       Sub_0223F9AC             ; 0223FC22 fff7c3fe
	cmp      r0, #0                   ; 0223FC26 0028
	bne      .loc_0223FBC2            ; 0223FC28 cbd1
.loc_0223FC2A:
	cmp      r6, #1                   ; 0223FC2A 012e
	bne      .loc_0223FC34            ; 0223FC2C 02d1
	ldr      r0, [sp, #4]             ; 0223FC2E 0198
	cmp      r0, #1                   ; 0223FC30 0128
	beq      .loc_0223FC3A            ; 0223FC32 02d0
.loc_0223FC34:
	add      sp, #0x1c                ; 0223FC34 07b0
	movs     r0, #0                   ; 0223FC36 0020
	pop      {r4, r5, r6, r7, pc}     ; 0223FC38 f0bd
.loc_0223FC3A:
	cmp      r7, #1                   ; 0223FC3A 012f
	blt      .loc_0223FC44            ; 0223FC3C 02db
	movs     r1, #1                   ; 0223FC3E 0121
	ldr      r0, [sp]                 ; 0223FC40 0098
	b        .loc_0223FC48            ; 0223FC42 01e0
.loc_0223FC44:
	ldr      r0, [sp]                 ; 0223FC44 0098
	movs     r1, #0                   ; 0223FC46 0021
.loc_0223FC48:
	str      r1, [r0]                 ; 0223FC48 0160
	movs     r0, #1                   ; 0223FC4A 0120
	add      sp, #0x1c                ; 0223FC4C 07b0
	pop      {r4, r5, r6, r7, pc}     ; 0223FC4E f0bd


Sub_0223FC50::
; General logic (not yet identified)
; thumb at 0x0223FC50, 0x50 bytes
; calls: Sub_0223F93C, Sub_02240828
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, lr}     ; 0223FC50 78b5
	sub      sp, #0xc                 ; 0223FC52 83b0
	adds     r5, r1, #0               ; 0223FC54 0d1c
	adds     r6, r2, #0               ; 0223FC56 161c
	add      r1, sp, #8               ; 0223FC58 02a9
	add      r2, sp, #4               ; 0223FC5A 01aa
	adds     r4, r3, #0               ; 0223FC5C 1c1c
	bl       Sub_0223F93C             ; 0223FC5E fff76dfe
	adds     r1, r0, #0               ; 0223FC62 011c
	bne      .loc_0223FC6C            ; 0223FC64 02d1
	add      sp, #0xc                 ; 0223FC66 03b0
	movs     r0, #0                   ; 0223FC68 0020
	pop      {r3, r4, r5, r6, pc}     ; 0223FC6A 78bd
.loc_0223FC6C:
	ldr      r0, [sp, #8]             ; 0223FC6C 0298
	cmp      r0, r5                   ; 0223FC6E a842
	beq      .loc_0223FC78            ; 0223FC70 02d0
	add      sp, #0xc                 ; 0223FC72 03b0
	movs     r0, #0                   ; 0223FC74 0020
	pop      {r3, r4, r5, r6, pc}     ; 0223FC76 78bd
.loc_0223FC78:
	cmp      r4, #0                   ; 0223FC78 002c
	beq      .loc_0223FC92            ; 0223FC7A 0ad0
	movs     r0, #0x10                ; 0223FC7C 1020
	str      r0, [sp]                 ; 0223FC7E 0090
	ldr      r2, [sp, #4]             ; 0223FC80 019a
	adds     r0, r6, #0               ; 0223FC82 301c
	adds     r3, r4, #0               ; 0223FC84 231c
	bl       Sub_02240828             ; 0223FC86 00f0cffd
	ldr      r0, [sp, #4]             ; 0223FC8A 0198
	subs     r0, #8                   ; 0223FC8C 0838
	str      r0, [sp, #4]             ; 0223FC8E 0190
	b        .loc_0223FC9A            ; 0223FC90 03e0
.loc_0223FC92:
	ldr      r2, [sp, #4]             ; 0223FC92 019a
	adds     r0, r6, #0               ; 0223FC94 301c
	blx      Memcpy_0201C5C0          ; 0223FC96 dcf594ec
.loc_0223FC9A:
	ldr      r0, [sp, #4]             ; 0223FC9A 0198
	add      sp, #0xc                 ; 0223FC9C 03b0
	pop      {r3, r4, r5, r6, pc}     ; 0223FC9E 78bd


Sub_0223FCA0::
; Contains a loop
; thumb at 0x0223FCA0, 0x9C bytes
; calls: Sub_0223FAF4, Sub_0223FA30
; called from 1 known site(s)
	.thumb
	push     {r4, lr}                 ; 0223FCA0 10b5
	sub      sp, #0x10                ; 0223FCA2 84b0
	movs     r1, #1                   ; 0223FCA4 0121
	adds     r4, r0, #0               ; 0223FCA6 041c
	add      r2, sp, #4               ; 0223FCA8 01aa
	lsls     r1, r1, #8               ; 0223FCAA 0902
	add      r0, sp, #4               ; 0223FCAC 01a8
	strh     r1, [r0]                 ; 0223FCAE 0180
	; ptr 0x0225D1E4
	ldr      r3, [pc, #0x74]          ; 0223FCB0 1d4b
	adds     r2, #2                   ; 0223FCB2 0232
	movs     r1, #7                   ; 0223FCB4 0721
.loc_0223FCB6:
	ldrb     r0, [r3]                 ; 0223FCB6 1878
	adds     r3, r3, #1               ; 0223FCB8 5b1c
	strb     r0, [r2]                 ; 0223FCBA 1070
	adds     r2, r2, #1               ; 0223FCBC 521c
	subs     r1, r1, #1               ; 0223FCBE 491e
	bne      .loc_0223FCB6            ; 0223FCC0 f9d1
	; ptr 0x02260568
	ldr      r0, [pc, #0x68]          ; 0223FCC2 1a48
	movs     r1, #1                   ; 0223FCC4 0121
	ldr      r0, [r0]                 ; 0223FCC6 0068
	add      r2, sp, #4               ; 0223FCC8 01aa
	movs     r3, #2                   ; 0223FCCA 0223
	bl       Sub_0223FAF4             ; 0223FCCC fff712ff
	movs     r1, #2                   ; 0223FCD0 0221
	add      r2, sp, #4               ; 0223FCD2 01aa
	adds     r3, r1, #0               ; 0223FCD4 0b1c
	bl       Sub_0223FAF4             ; 0223FCD6 fff70dff
	ldr      r1, [pc, #0x54]          ; 0223FCDA 1549
	ldr      r1, [r1, #0x50]          ; 0223FCDC 096d
	cmp      r1, #0                   ; 0223FCDE 0029
	beq      .loc_0223FCEC            ; 0223FCE0 04d0
	movs     r1, #5                   ; 0223FCE2 0521
	add      r2, sp, #4               ; 0223FCE4 01aa
	movs     r3, #2                   ; 0223FCE6 0223
	bl       Sub_0223FAF4             ; 0223FCE8 fff704ff
.loc_0223FCEC:
	add      r2, sp, #4               ; 0223FCEC 01aa
	movs     r1, #3                   ; 0223FCEE 0321
	adds     r2, #2                   ; 0223FCF0 0232
	movs     r3, #7                   ; 0223FCF2 0723
	bl       Sub_0223FAF4             ; 0223FCF4 fff7fefe
	ldr      r1, [pc, #0x34]          ; 0223FCF8 0d49
	adds     r3, r0, #0               ; 0223FCFA 031c
	ldr      r1, [r1, #0x50]          ; 0223FCFC 096d
	cmp      r1, #0                   ; 0223FCFE 0029
	beq      .loc_0223FD0E            ; 0223FD00 05d0
	ldr      r2, [pc, #0x30]          ; 0223FD02 0c4a
	movs     r1, #4                   ; 0223FD04 0421
	movs     r3, #6                   ; 0223FD06 0623
	bl       Sub_0223FAF4             ; 0223FD08 fff7f4fe
	adds     r3, r0, #0               ; 0223FD0C 031c
.loc_0223FD0E:
	movs     r0, #0                   ; 0223FD0E 0020
	str      r0, [sp]                 ; 0223FD10 0090
	adds     r0, r4, #0               ; 0223FD12 201c
	; ptr 0x02260568
	ldr      r4, [pc, #0x14]          ; 0223FD14 054c
	ldr      r2, [pc, #0x20]          ; 0223FD16 084a
	ldr      r4, [r4]                 ; 0223FD18 2468
	movs     r1, #2                   ; 0223FD1A 0221
	subs     r3, r3, r4               ; 0223FD1C 1b1b
	adds     r3, #8                   ; 0223FD1E 0833
	bl       Sub_0223FA30             ; 0223FD20 fff786fe
	add      sp, #0x10                ; 0223FD24 04b0
	pop      {r4, pc}                 ; 0223FD26 10bd
	.word    0x0225D1E4          ; 0223FD28
	.word    0x02260568          ; 0223FD2C
	.word    0x022629D0          ; 0223FD30
	.word    0x02262E78          ; 0223FD34
	.word    0x02262F04          ; 0223FD38


Sub_0223FD3C::
; Leaf function (calls nothing)
; thumb at 0x0223FD3C, 0xC bytes
; called from 1 known site(s)
	.thumb
	push     {r3, lr}                 ; 0223FD3C 08b5
	blx      Sub_0200747C             ; 0223FD3E c7f59eeb
	movs     r0, #1                   ; 0223FD42 0120
	pop      {r3, pc}                 ; 0223FD44 08bd
	.hword   0x0000              ; 0223FD46


Sub_0223FD48::
; References strings: "WARP"
; thumb at 0x0223FD48, 0xFC bytes
; calls: Sub_0223FD3C, Sub_02242058
; called from 1 known site(s)
	.thumb
	push     {r3, r4, lr}             ; 0223FD48 18b5
	sub      sp, #0x4c                ; 0223FD4A 93b0
	; string "WARP"
	ldr      r1, [pc, #0xe4]          ; 0223FD4C 3949
	adds     r4, r0, #0               ; 0223FD4E 041c
	ldrb     r0, [r1]                 ; 0223FD50 0878
	adds     r2, r4, #0               ; 0223FD52 221c
	adds     r2, #0xc                 ; 0223FD54 0c32
	strb     r0, [r4, #0xc]           ; 0223FD56 2073
	ldrb     r0, [r1, #1]             ; 0223FD58 4878
	strb     r0, [r2, #1]             ; 0223FD5A 5070
	ldrb     r0, [r1, #2]             ; 0223FD5C 8878
	strb     r0, [r2, #2]             ; 0223FD5E 9070
	ldrb     r0, [r1, #3]             ; 0223FD60 c878
	add      r1, sp, #4               ; 0223FD62 01a9
	adds     r1, #2                   ; 0223FD64 0231
	strb     r0, [r2, #3]             ; 0223FD66 d070
	ldr      r0, [pc, #0xcc]          ; 0223FD68 3348
	ldrb     r2, [r0]                 ; 0223FD6A 0278
	strb     r2, [r1]                 ; 0223FD6C 0a70
	ldrb     r2, [r0, #1]             ; 0223FD6E 4278
	strb     r2, [r1, #1]             ; 0223FD70 4a70
	ldrb     r2, [r0, #2]             ; 0223FD72 8278
	strb     r2, [r1, #2]             ; 0223FD74 8a70
	ldrb     r2, [r0, #3]             ; 0223FD76 c278
	strb     r2, [r1, #3]             ; 0223FD78 ca70
	ldrb     r2, [r0, #4]             ; 0223FD7A 0279
	ldrb     r0, [r0, #5]             ; 0223FD7C 4079
	strb     r2, [r1, #4]             ; 0223FD7E 0a71
	strb     r0, [r1, #5]             ; 0223FD80 4871
	add      r1, sp, #0               ; 0223FD82 00a9
	ldrb     r2, [r1, #6]             ; 0223FD84 8a79
	movs     r0, #0xfd                ; 0223FD86 fd20
	ands     r0, r2                   ; 0223FD88 1040
	strb     r0, [r1, #6]             ; 0223FD8A 8871
	add      r0, sp, #0               ; 0223FD8C 00a8
	bl       Sub_0223FD3C             ; 0223FD8E fff7d5ff
	add      r1, sp, #0               ; 0223FD92 00a9
	ldrb     r2, [r1]                 ; 0223FD94 0a78
	ldr      r0, [pc, #0xa4]          ; 0223FD96 2948
	strb     r2, [r0]                 ; 0223FD98 0270
	ldrb     r2, [r1, #1]             ; 0223FD9A 4a78
	strb     r2, [r0, #1]             ; 0223FD9C 4270
	ldrb     r2, [r1, #2]             ; 0223FD9E 8a78
	strb     r2, [r0, #2]             ; 0223FDA0 8270
	ldrb     r2, [r1, #3]             ; 0223FDA2 ca78
	strb     r2, [r0, #3]             ; 0223FDA4 c270
	ldrb     r2, [r1, #4]             ; 0223FDA6 0a79
	strb     r2, [r0, #4]             ; 0223FDA8 0271
	ldrb     r2, [r1, #5]             ; 0223FDAA 4a79
	strb     r2, [r0, #5]             ; 0223FDAC 4271
	add      r0, sp, #4               ; 0223FDAE 01a8
	adds     r0, #2                   ; 0223FDB0 0230
	movs     r2, #6                   ; 0223FDB2 0622
	blx      Strlen_0201C66C          ; 0223FDB4 dcf55aec
	cmp      r0, #0                   ; 0223FDB8 0028
	bgt      .loc_0223FDDC            ; 0223FDBA 0fdc
	add      r1, sp, #0               ; 0223FDBC 00a9
	ldrb     r0, [r1]                 ; 0223FDBE 0878
	strb     r0, [r4]                 ; 0223FDC0 2070
	ldrb     r0, [r1, #1]             ; 0223FDC2 4878
	strb     r0, [r4, #1]             ; 0223FDC4 6070
	ldrb     r0, [r1, #2]             ; 0223FDC6 8878
	strb     r0, [r4, #2]             ; 0223FDC8 a070
	ldrb     r0, [r1, #3]             ; 0223FDCA c878
	strb     r0, [r4, #3]             ; 0223FDCC e070
	ldrb     r0, [r1, #4]             ; 0223FDCE 0879
	strb     r0, [r4, #4]             ; 0223FDD0 2071
	ldrb     r0, [r1, #5]             ; 0223FDD2 4879
	add      r1, sp, #4               ; 0223FDD4 01a9
	adds     r1, #2                   ; 0223FDD6 0231
	strb     r0, [r4, #5]             ; 0223FDD8 6071
	b        .loc_0223FDFA            ; 0223FDDA 0ee0
.loc_0223FDDC:
	add      r1, sp, #4               ; 0223FDDC 01a9
	adds     r1, #2                   ; 0223FDDE 0231
	ldrb     r0, [r1]                 ; 0223FDE0 0878
	strb     r0, [r4]                 ; 0223FDE2 2070
	ldrb     r0, [r1, #1]             ; 0223FDE4 4878
	strb     r0, [r4, #1]             ; 0223FDE6 6070
	ldrb     r0, [r1, #2]             ; 0223FDE8 8878
	strb     r0, [r4, #2]             ; 0223FDEA a070
	ldrb     r0, [r1, #3]             ; 0223FDEC c878
	strb     r0, [r4, #3]             ; 0223FDEE e070
	ldrb     r0, [r1, #4]             ; 0223FDF0 0879
	strb     r0, [r4, #4]             ; 0223FDF2 2071
	ldrb     r0, [r1, #5]             ; 0223FDF4 4879
	add      r1, sp, #0               ; 0223FDF6 00a9
	strb     r0, [r4, #5]             ; 0223FDF8 6071
.loc_0223FDFA:
	ldrb     r0, [r1]                 ; 0223FDFA 0878
	strb     r0, [r4, #6]             ; 0223FDFC a071
	ldrb     r0, [r1, #1]             ; 0223FDFE 4878
	strb     r0, [r4, #7]             ; 0223FE00 e071
	ldrb     r0, [r1, #2]             ; 0223FE02 8878
	strb     r0, [r4, #8]             ; 0223FE04 2072
	ldrb     r0, [r1, #3]             ; 0223FE06 c878
	strb     r0, [r4, #9]             ; 0223FE08 6072
	ldrb     r0, [r1, #4]             ; 0223FE0A 0879
	strb     r0, [r4, #0xa]           ; 0223FE0C a072
	ldrb     r0, [r1, #5]             ; 0223FE0E 4879
	strb     r0, [r4, #0xb]           ; 0223FE10 e072
	; ptr 0x02260568
	ldr      r0, [pc, #0x2c]          ; 0223FE12 0b48
	ldr      r0, [r0, #4]             ; 0223FE14 4068
	cmp      r0, #0                   ; 0223FE16 0028
	beq      .loc_0223FE2C            ; 0223FE18 08d0
	add      r0, sp, #0x2c            ; 0223FE1A 0ba8
	add      r1, sp, #0               ; 0223FE1C 00a9
	bl       Sub_02242058             ; 0223FE1E 02f01bf9
	add      r1, sp, #4               ; 0223FE22 01a9
	add      r0, sp, #0xc             ; 0223FE24 03a8
	adds     r1, #2                   ; 0223FE26 0231
	bl       Sub_02242058             ; 0223FE28 02f016f9
.loc_0223FE2C:
	movs     r0, #1                   ; 0223FE2C 0120
	add      sp, #0x4c                ; 0223FE2E 13b0
	pop      {r3, r4, pc}             ; 0223FE30 18bd
	.hword   0x46C0              ; 0223FE32
	; ptr to string "WARP"
	.word    0x02260628          ; 0223FE34
	.word    0x02262E80          ; 0223FE38
	.word    0x02262E78          ; 0223FE3C
	.word    0x02260568          ; 0223FE40


Sub_0223FE44::
; Uses multiply instructions
; Contains a loop
; thumb at 0x0223FE44, 0x1D4 bytes
; calls: Sub_0223F9AC, Memcpy_02242024
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0223FE44 f8b5
	sub      sp, #0x18                ; 0223FE46 86b0
	adds     r1, r0, #0               ; 0223FE48 011c
	str      r1, [sp, #4]             ; 0223FE4A 0191
	adds     r1, #8                   ; 0223FE4C 0831
	str      r1, [sp, #4]             ; 0223FE4E 0191
	str      r1, [sp, #0x14]          ; 0223FE50 0591
	movs     r1, #0                   ; 0223FE52 0021
	str      r1, [sp]                 ; 0223FE54 0091
	ldrh     r1, [r0]                 ; 0223FE56 0188
	add      r3, sp, #0xc             ; 0223FE58 03ab
	asrs     r0, r1, #8               ; 0223FE5A 0812
	lsls     r0, r0, #0x18            ; 0223FE5C 0006
	lsrs     r2, r0, #0x18            ; 0223FE5E 020e
	movs     r0, #0xff                ; 0223FE60 ff20
	lsls     r1, r1, #8               ; 0223FE62 0902
	lsls     r0, r0, #8               ; 0223FE64 0002
	ands     r0, r1                   ; 0223FE66 0840
	orrs     r0, r2                   ; 0223FE68 1043
	lsls     r0, r0, #0x10            ; 0223FE6A 0004
	lsrs     r0, r0, #0x10            ; 0223FE6C 000c
	str      r0, [sp, #8]             ; 0223FE6E 0290
	ldr      r2, [sp, #4]             ; 0223FE70 019a
	ldr      r1, [sp, #8]             ; 0223FE72 0299
	add      r0, sp, #0x14            ; 0223FE74 05a8
	adds     r1, r2, r1               ; 0223FE76 5118
	add      r2, sp, #0x10            ; 0223FE78 04aa
	bl       Sub_0223F9AC             ; 0223FE7A fff797fd
	adds     r5, r0, #0               ; 0223FE7E 051c
	bne      .loc_0223FE84            ; 0223FE80 00d1
	b        .loc_0223FFF4            ; 0223FE82 b7e0
.loc_0223FE84:
	ldr      r2, [sp, #0x10]          ; 0223FE84 049a
	ldr      r0, [pc, #0x174]         ; 0223FE86 5d48
	subs     r1, r2, r0               ; 0223FE88 111a
	cmp      r1, #9                   ; 0223FE8A 0929
	bhi      .loc_0223FF12            ; 0223FE8C 41d8
	adds     r1, r1, r1               ; 0223FE8E 4918
	add      r1, pc                   ; 0223FE90 7944
	ldrh     r1, [r1, #6]             ; 0223FE92 c988
	lsls     r1, r1, #0x10            ; 0223FE94 0904
	asrs     r1, r1, #0x10            ; 0223FE96 0914
	add      pc, r1                   ; 0223FE98 8f44
	.hword   0x0012              ; 0223FE9A
	.word    0x004E0032          ; 0223FE9C
	.word    0x00A20078          ; 0223FEA0
	.word    0x00BE00BE          ; 0223FEA4
	.word    0x00BE00BE          ; 0223FEA8
	.hword   0x011E              ; 0223FEAC
.loc_0223FEAE:
	ldr      r3, [pc, #0x150]         ; 0223FEAE 544b
	movs     r0, #0                   ; 0223FEB0 0020
	adds     r2, r3, #0               ; 0223FEB2 1a1c
	adds     r1, r0, #0               ; 0223FEB4 011c
	stm      r2!, {r0, r1}            ; 0223FEB6 03c2
	stm      r2!, {r0, r1}            ; 0223FEB8 03c2
	stm      r2!, {r0, r1}            ; 0223FEBA 03c2
	stm      r2!, {r0, r1}            ; 0223FEBC 03c2
	ldr      r2, [sp, #0xc]           ; 0223FEBE 039a
	adds     r0, r3, #0               ; 0223FEC0 181c
	adds     r1, r5, #0               ; 0223FEC2 291c
	blx      Memcpy_0201C5C0          ; 0223FEC4 dcf57ceb
	movs     r0, #1                   ; 0223FEC8 0120
	str      r0, [sp]                 ; 0223FECA 0090
	b        .loc_0223FFDE            ; 0223FECC 87e0
.loc_0223FECE:
	ldrh     r1, [r5]                 ; 0223FECE 2988
	asrs     r0, r1, #8               ; 0223FED0 0812
	lsls     r0, r0, #0x18            ; 0223FED2 0006
	lsrs     r2, r0, #0x18            ; 0223FED4 020e
	movs     r0, #0xff                ; 0223FED6 ff20
	lsls     r1, r1, #8               ; 0223FED8 0902
	lsls     r0, r0, #8               ; 0223FEDA 0002
	ands     r0, r1                   ; 0223FEDC 0840
	orrs     r0, r2                   ; 0223FEDE 1043
	lsls     r0, r0, #0x10            ; 0223FEE0 0004
	lsrs     r1, r0, #0x10            ; 0223FEE2 010c
	ldr      r0, [pc, #0x11c]         ; 0223FEE4 4748
	str      r1, [r0]                 ; 0223FEE6 0160
	b        .loc_0223FFDE            ; 0223FEE8 79e0
.loc_0223FEEA:
	ldrh     r3, [r5]                 ; 0223FEEA 2b88
	ldr      r1, [pc, #0x118]         ; 0223FEEC 4649
	movs     r0, #0                   ; 0223FEEE 0020
	asrs     r2, r3, #8               ; 0223FEF0 1a12
	lsls     r2, r2, #0x18            ; 0223FEF2 1206
	lsrs     r4, r2, #0x18            ; 0223FEF4 140e
	movs     r2, #0xff                ; 0223FEF6 ff22
	lsls     r3, r3, #8               ; 0223FEF8 1b02
	lsls     r2, r2, #8               ; 0223FEFA 1202
	ands     r2, r3                   ; 0223FEFC 1a40
	orrs     r2, r4                   ; 0223FEFE 2243
	lsls     r2, r2, #0x10            ; 0223FF00 1204
	lsrs     r3, r2, #0x10            ; 0223FF02 130c
	movs     r2, #0x57                ; 0223FF04 5722
	lsls     r2, r2, #2               ; 0223FF06 9200
.loc_0223FF08:
	adds     r0, r0, #1               ; 0223FF08 401c
	str      r3, [r1, r2]             ; 0223FF0A 8b50
	adds     r1, #0x28                ; 0223FF0C 2831
	cmp      r0, #4                   ; 0223FF0E 0428
	blt      .loc_0223FF08            ; 0223FF10 fadb
.loc_0223FF12:
	b        .loc_0223FFDE            ; 0223FF12 64e0
.loc_0223FF14:
	ldrh     r3, [r5]                 ; 0223FF14 2b88
	ldr      r0, [pc, #0xf0]          ; 0223FF16 3c48
	movs     r1, #0                   ; 0223FF18 0021
	asrs     r2, r3, #8               ; 0223FF1A 1a12
	lsls     r2, r2, #0x18            ; 0223FF1C 1206
	lsrs     r4, r2, #0x18            ; 0223FF1E 140e
	movs     r2, #0xff                ; 0223FF20 ff22
	lsls     r3, r3, #8               ; 0223FF22 1b02
	lsls     r2, r2, #8               ; 0223FF24 1202
	ands     r2, r3                   ; 0223FF26 1a40
	orrs     r2, r4                   ; 0223FF28 2243
	lsls     r2, r2, #0x10            ; 0223FF2A 1204
	lsrs     r3, r2, #0x10            ; 0223FF2C 130c
	movs     r2, #0x16                ; 0223FF2E 1622
	lsls     r2, r2, #4               ; 0223FF30 1201
.loc_0223FF32:
	adds     r1, r1, #1               ; 0223FF32 491c
	str      r3, [r0, r2]             ; 0223FF34 8350
	adds     r0, #0x28                ; 0223FF36 2830
	cmp      r1, #4                   ; 0223FF38 0429
	blt      .loc_0223FF32            ; 0223FF3A fadb
	b        .loc_0223FFDE            ; 0223FF3C 4fe0
.loc_0223FF3E:
	ldrh     r1, [r5]                 ; 0223FF3E 2988
	asrs     r0, r1, #8               ; 0223FF40 0812
	lsls     r0, r0, #0x18            ; 0223FF42 0006
	lsrs     r2, r0, #0x18            ; 0223FF44 020e
	movs     r0, #0xff                ; 0223FF46 ff20
	lsls     r1, r1, #8               ; 0223FF48 0902
	lsls     r0, r0, #8               ; 0223FF4A 0002
	ands     r0, r1                   ; 0223FF4C 0840
	orrs     r0, r2                   ; 0223FF4E 1043
	lsls     r0, r0, #0x10            ; 0223FF50 0004
	lsrs     r1, r0, #0x10            ; 0223FF52 010c
	ldr      r0, [pc, #0xac]          ; 0223FF54 2b48
	str      r1, [r0, #4]             ; 0223FF56 4160
	b        .loc_0223FFDE            ; 0223FF58 41e0
.loc_0223FF5A:
	adds     r0, r0, #5               ; 0223FF5A 401d
	subs     r2, r2, r0               ; 0223FF5C 121a
	movs     r0, #0x28                ; 0223FF5E 2820
	muls     r0, r2, r0               ; 0223FF60 5043
	ldr      r1, [pc, #0xa8]          ; 0223FF62 2a49
	movs     r2, #0x20                ; 0223FF64 2022
	adds     r0, r1, r0               ; 0223FF66 0818
	movs     r1, #0                   ; 0223FF68 0021
	blx      Sub_0201C62C             ; 0223FF6A dcf560eb
	ldr      r0, [pc, #0x94]          ; 0223FF6E 2548
	ldr      r1, [pc, #0x9c]          ; 0223FF70 2749
	ldr      r0, [r0, #0x30]          ; 0223FF72 006b
	cmp      r0, #1                   ; 0223FF74 0128
	bne      .loc_0223FFA4            ; 0223FF76 15d1
	ldr      r2, [sp, #0x10]          ; 0223FF78 049a
	ldr      r0, [pc, #0x90]          ; 0223FF7A 2448
	subs     r2, r2, r1               ; 0223FF7C 521a
	movs     r1, #0x28                ; 0223FF7E 2821
	muls     r1, r2, r1               ; 0223FF80 5143
	adds     r4, r0, r1               ; 0223FF82 4418
	ldr      r0, [sp, #0xc]           ; 0223FF84 0398
	movs     r6, #0                   ; 0223FF86 0026
	cmp      r0, #0                   ; 0223FF88 0028
	ble      .loc_0223FFDE            ; 0223FF8A 28dd
	adds     r7, r6, #0               ; 0223FF8C 371c
.loc_0223FF8E:
	ldrsb    r1, [r5, r7]             ; 0223FF8E e957
	adds     r0, r4, #0               ; 0223FF90 201c
	adds     r5, r5, #1               ; 0223FF92 6d1c
	bl       Memcpy_02242024          ; 0223FF94 02f046f8
	adds     r4, r4, r0               ; 0223FF98 2418
	ldr      r0, [sp, #0xc]           ; 0223FF9A 0398
	adds     r6, r6, #1               ; 0223FF9C 761c
	cmp      r6, r0                   ; 0223FF9E 8642
	blt      .loc_0223FF8E            ; 0223FFA0 f5db
	b        .loc_0223FFDE            ; 0223FFA2 1ce0
.loc_0223FFA4:
	ldr      r2, [sp, #0x10]          ; 0223FFA4 049a
	ldr      r0, [pc, #0x64]          ; 0223FFA6 1948
	subs     r2, r2, r1               ; 0223FFA8 521a
	movs     r1, #0x28                ; 0223FFAA 2821
	muls     r1, r2, r1               ; 0223FFAC 5143
	adds     r0, r0, r1               ; 0223FFAE 4018
	ldr      r2, [sp, #0xc]           ; 0223FFB0 039a
	adds     r1, r5, #0               ; 0223FFB2 291c
	blx      Memcpy_0201C5C0          ; 0223FFB4 dcf504eb
	b        .loc_0223FFDE            ; 0223FFB8 11e0
.loc_0223FFBA:
	ldr      r3, [pc, #0x58]          ; 0223FFBA 164b
	movs     r0, #0                   ; 0223FFBC 0020
	adds     r2, r3, #0               ; 0223FFBE 1a1c
	adds     r1, r0, #0               ; 0223FFC0 011c
	stm      r2!, {r0, r1}            ; 0223FFC2 03c2
	stm      r2!, {r0, r1}            ; 0223FFC4 03c2
	stm      r2!, {r0, r1}            ; 0223FFC6 03c2
	stm      r2!, {r0, r1}            ; 0223FFC8 03c2
	stm      r2!, {r0, r1}            ; 0223FFCA 03c2
	stm      r2!, {r0, r1}            ; 0223FFCC 03c2
	stm      r2!, {r0, r1}            ; 0223FFCE 03c2
	stm      r2!, {r0, r1}            ; 0223FFD0 03c2
	stm      r2!, {r0, r1}            ; 0223FFD2 03c2
	ldr      r2, [sp, #0xc]           ; 0223FFD4 039a
	adds     r0, r3, #0               ; 0223FFD6 181c
	adds     r1, r5, #0               ; 0223FFD8 291c
	blx      Memcpy_0201C5C0          ; 0223FFDA dcf5f2ea
.loc_0223FFDE:
	ldr      r2, [sp, #4]             ; 0223FFDE 019a
	ldr      r1, [sp, #8]             ; 0223FFE0 0299
	add      r0, sp, #0x14            ; 0223FFE2 05a8
	adds     r1, r2, r1               ; 0223FFE4 5118
	add      r2, sp, #0x10            ; 0223FFE6 04aa
	add      r3, sp, #0xc             ; 0223FFE8 03ab
	bl       Sub_0223F9AC             ; 0223FFEA fff7dffc
	adds     r5, r0, #0               ; 0223FFEE 051c
	beq      .loc_0223FFF4            ; 0223FFF0 00d0
	b        .loc_0223FE84            ; 0223FFF2 47e7
.loc_0223FFF4:
	ldr      r0, [sp]                 ; 0223FFF4 0098
	add      sp, #0x18                ; 0223FFF6 06b0
	pop      {r3, r4, r5, r6, r7, pc} ; 0223FFF8 f8bd
	.hword   0x46C0              ; 0223FFFA
	.word    0x00000201          ; 0223FFFC
	.word    0x02262D24          ; 02240000
	.word    0x02262D50          ; 02240004
	.word    0x02262C24          ; 02240008
	.word    0x02262D88          ; 0224000C
	.word    0x00000206          ; 02240010
	.word    0x02262E20          ; 02240014


Sub_02240018::
; Leaf function (calls nothing)
; Contains a loop
; thumb at 0x02240018, 0xB4 bytes
; called from 1 known site(s)
	.thumb
	push     {r4, r5, r6, r7}         ; 02240018 f0b4
	adds     r4, r2, #0               ; 0224001A 141c
	movs     r2, #0                   ; 0224001C 0022
	adds     r5, r1, #0               ; 0224001E 0d1c
	adds     r3, r2, #0               ; 02240020 131c
	cmp      r4, #0                   ; 02240022 002c
	ble      .loc_022400C6            ; 02240024 4fdd
	movs     r7, #0x1f                ; 02240026 1f27
.loc_02240028:
	ldrsb    r1, [r5, r3]             ; 02240028 e956
	cmp      r1, #0x63                ; 0224002A 6329
	bgt      .loc_0224007E            ; 0224002C 27dc
	bge      .loc_02240096            ; 0224002E 32da
	cmp      r1, #0x61                ; 02240030 6129
	bgt      .loc_02240078            ; 02240032 21dc
	bge      .loc_02240096            ; 02240034 2fda
	adds     r6, r1, #0               ; 02240036 0e1c
	subs     r6, #0x30                ; 02240038 303e
	cmp      r6, #0x16                ; 0224003A 162e
	bhi      .loc_022400A2            ; 0224003C 31d8
	adds     r6, r6, r6               ; 0224003E b619
	add      r6, pc                   ; 02240040 7e44
	ldrh     r6, [r6, #6]             ; 02240042 f688
	lsls     r6, r6, #0x10            ; 02240044 3604
	asrs     r6, r6, #0x10            ; 02240046 3614
	add      pc, r6                   ; 02240048 b744
	.hword   0x0044              ; 0224004A
	.word    0x00440044          ; 0224004C
	.word    0x00440044          ; 02240050
	.word    0x00440044          ; 02240054
	.word    0x00440044          ; 02240058
	.word    0x00560044          ; 0224005C
	.word    0x00560056          ; 02240060
	.word    0x00560056          ; 02240064
	.word    0x00560056          ; 02240068
	.word    0x00500050          ; 0224006C
	.word    0x00500050          ; 02240070
	.word    0x00500050          ; 02240074
.loc_02240078:
	cmp      r1, #0x62                ; 02240078 6229
	beq      .loc_02240096            ; 0224007A 0cd0
	b        .loc_022400A2            ; 0224007C 11e0
.loc_0224007E:
	cmp      r1, #0x65                ; 0224007E 6529
	bgt      .loc_0224008A            ; 02240080 03dc
	bge      .loc_02240096            ; 02240082 08da
	cmp      r1, #0x64                ; 02240084 6429
	beq      .loc_02240096            ; 02240086 06d0
	b        .loc_022400A2            ; 02240088 0be0
.loc_0224008A:
	cmp      r1, #0x66                ; 0224008A 6629
	beq      .loc_02240096            ; 0224008C 03d0
	b        .loc_022400A2            ; 0224008E 08e0
.loc_02240090:
	subs     r1, #0x30                ; 02240090 3039
	adds     r2, r2, r1               ; 02240092 5218
	b        .loc_022400A8            ; 02240094 08e0
.loc_02240096:
	subs     r1, #0x57                ; 02240096 5739
	adds     r2, r2, r1               ; 02240098 5218
	b        .loc_022400A8            ; 0224009A 05e0
.loc_0224009C:
	subs     r1, #0x37                ; 0224009C 3739
	adds     r2, r2, r1               ; 0224009E 5218
	b        .loc_022400A8            ; 022400A0 02e0
.loc_022400A2:
	movs     r0, #0                   ; 022400A2 0020
	pop      {r4, r5, r6, r7}         ; 022400A4 f0bc
	bx       lr                       ; 022400A6 7047
.loc_022400A8:
	lsrs     r6, r3, #0x1f            ; 022400A8 de0f
	lsls     r1, r3, #0x1f            ; 022400AA d907
	subs     r1, r1, r6               ; 022400AC 891b
	rors     r1, r7                   ; 022400AE f941
	adds     r1, r6, r1               ; 022400B0 7118
	bne      .loc_022400B8            ; 022400B2 01d1
	lsls     r2, r2, #4               ; 022400B4 1201
	b        .loc_022400C0            ; 022400B6 03e0
.loc_022400B8:
	adds     r6, r3, r6               ; 022400B8 9e19
	asrs     r1, r6, #1               ; 022400BA 7110
	strb     r2, [r0, r1]             ; 022400BC 4254
	movs     r2, #0                   ; 022400BE 0022
.loc_022400C0:
	adds     r3, r3, #1               ; 022400C0 5b1c
	cmp      r3, r4                   ; 022400C2 a342
	blt      .loc_02240028            ; 022400C4 b0db
.loc_022400C6:
	movs     r0, #1                   ; 022400C6 0120
	pop      {r4, r5, r6, r7}         ; 022400C8 f0bc
	bx       lr                       ; 022400CA 7047


Sub_022400CC::
; Contains a loop
; thumb at 0x022400CC, 0x188 bytes
; calls: Sub_02240018
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 022400CC f8b5
	sub      sp, #0x28                ; 022400CE 8ab0
	movs     r0, #1                   ; 022400D0 0120
	str      r0, [sp]                 ; 022400D2 0090
	ldr      r0, [pc, #0x15c]         ; 022400D4 5748
	ldr      r1, [pc, #0x160]         ; 022400D6 5849
	blx      Sub_0201EA14             ; 022400D8 def59cec
	ldr      r1, [pc, #0x15c]         ; 022400DC 5749
	ldr      r0, [r1]                 ; 022400DE 0868
	cmp      r0, #3                   ; 022400E0 0328
	bls      .loc_022400E6            ; 022400E2 00d9
	b        .loc_02240226            ; 022400E4 9fe0
.loc_022400E6:
	adds     r0, r0, r0               ; 022400E6 0018
	add      r0, pc                   ; 022400E8 7844
	ldrh     r0, [r0, #6]             ; 022400EA c088
	lsls     r0, r0, #0x10            ; 022400EC 0004
	asrs     r0, r0, #0x10            ; 022400EE 0014
	add      pc, r0                   ; 022400F0 8744
	.hword   0x0006              ; 022400F2
	.word    0x0106000E          ; 022400F4
	.hword   0x011C              ; 022400F8
.loc_022400FA:
	ldr      r0, [pc, #0x144]         ; 022400FA 5148
	movs     r1, #0                   ; 022400FC 0021
	str      r1, [r0, #0xc]           ; 022400FE c160
	b        .loc_0224022C            ; 02240100 94e0
.loc_02240102:
	ldr      r1, [r1, #4]             ; 02240102 4968
	cmp      r1, #0                   ; 02240104 0029
	bne      .loc_02240110            ; 02240106 03d1
	movs     r0, #6                   ; 02240108 0620
	mvns     r0, r0                   ; 0224010A c043
	str      r0, [sp]                 ; 0224010C 0090
	b        .loc_0224022C            ; 0224010E 8de0
.loc_02240110:
	ldr      r0, [pc, #0x12c]         ; 02240110 4b48
	ldr      r6, [pc, #0x130]         ; 02240112 4c4e
	ldr      r5, [pc, #0x130]         ; 02240114 4c4d
	str      r1, [r0, #0x10]          ; 02240116 0161
	movs     r7, #0                   ; 02240118 0027
	add      r4, sp, #4               ; 0224011A 01ac
.loc_0224011C:
	add      r0, sp, #4               ; 0224011C 01a8
	adds     r1, r6, #0               ; 0224011E 311c
	movs     r2, #0x20                ; 02240120 2022
	blx      Memcpy_0201C5C0          ; 02240122 dcf54eea
	movs     r1, #0                   ; 02240126 0021
	add      r0, sp, #0x24            ; 02240128 09a8
	strb     r1, [r0]                 ; 0224012A 0170
	add      r0, sp, #4               ; 0224012C 01a8
	blx      Strlen                   ; 0224012E def564ec
	cmp      r0, #0x10                ; 02240132 1028
	bhi      .loc_02240154            ; 02240134 0ed8
	cmp      r0, #0xa                 ; 02240136 0a28
	blo      .loc_02240146            ; 02240138 05d3
	beq      .loc_0224017E            ; 0224013A 20d0
	cmp      r0, #0xd                 ; 0224013C 0d28
	beq      .loc_02240190            ; 0224013E 27d0
	cmp      r0, #0x10                ; 02240140 1028
	beq      .loc_022401BC            ; 02240142 3bd0
	b        .loc_022401E8            ; 02240144 50e0
.loc_02240146:
	cmp      r0, #0                   ; 02240146 0028
	bhi      .loc_0224014E            ; 02240148 01d8
	beq      .loc_022401EE            ; 0224014A 50d0
	b        .loc_022401E8            ; 0224014C 4ce0
.loc_0224014E:
	cmp      r0, #5                   ; 0224014E 0528
	beq      .loc_02240162            ; 02240150 07d0
	b        .loc_022401E8            ; 02240152 49e0
.loc_02240154:
	cmp      r0, #0x1a                ; 02240154 1a28
	bhi      .loc_0224015C            ; 02240156 01d8
	beq      .loc_022401AA            ; 02240158 27d0
	b        .loc_022401E8            ; 0224015A 45e0
.loc_0224015C:
	cmp      r0, #0x20                ; 0224015C 2028
	beq      .loc_022401D6            ; 0224015E 3ad0
	b        .loc_022401E8            ; 02240160 42e0
.loc_02240162:
	ldr      r0, [pc, #0xdc]          ; 02240162 3748
	movs     r1, #1                   ; 02240164 0121
	str      r1, [r0, #0xc]           ; 02240166 c160
	ldrb     r0, [r4]                 ; 02240168 2078
	strb     r0, [r5]                 ; 0224016A 2870
	ldrb     r0, [r4, #1]             ; 0224016C 6078
	strb     r0, [r5, #1]             ; 0224016E 6870
	ldrb     r0, [r4, #2]             ; 02240170 a078
	strb     r0, [r5, #2]             ; 02240172 a870
	ldrb     r0, [r4, #3]             ; 02240174 e078
	strb     r0, [r5, #3]             ; 02240176 e870
	ldrb     r0, [r4, #4]             ; 02240178 2079
	strb     r0, [r5, #4]             ; 0224017A 2871
	b        .loc_022401EE            ; 0224017C 37e0
.loc_0224017E:
	ldr      r0, [pc, #0xc0]          ; 0224017E 3048
	movs     r1, #1                   ; 02240180 0121
	str      r1, [r0, #0xc]           ; 02240182 c160
	adds     r0, r5, #0               ; 02240184 281c
	adds     r1, r4, #0               ; 02240186 211c
	movs     r2, #0xa                 ; 02240188 0a22
	bl       Sub_02240018             ; 0224018A fff745ff
	b        .loc_022401EE            ; 0224018E 2ee0
.loc_02240190:
	ldr      r0, [pc, #0xac]          ; 02240190 2b48
	movs     r1, #2                   ; 02240192 0221
	str      r1, [r0, #0xc]           ; 02240194 c160
	adds     r3, r4, #0               ; 02240196 231c
	adds     r2, r5, #0               ; 02240198 2a1c
	movs     r1, #0xd                 ; 0224019A 0d21
.loc_0224019C:
	ldrb     r0, [r3]                 ; 0224019C 1878
	adds     r3, r3, #1               ; 0224019E 5b1c
	strb     r0, [r2]                 ; 022401A0 1070
	adds     r2, r2, #1               ; 022401A2 521c
	subs     r1, r1, #1               ; 022401A4 491e
	bne      .loc_0224019C            ; 022401A6 f9d1
	b        .loc_022401EE            ; 022401A8 21e0
.loc_022401AA:
	ldr      r0, [pc, #0x94]          ; 022401AA 2548
	movs     r1, #2                   ; 022401AC 0221
	str      r1, [r0, #0xc]           ; 022401AE c160
	adds     r0, r5, #0               ; 022401B0 281c
	adds     r1, r4, #0               ; 022401B2 211c
	movs     r2, #0x1a                ; 022401B4 1a22
	bl       Sub_02240018             ; 022401B6 fff72fff
	b        .loc_022401EE            ; 022401BA 18e0
.loc_022401BC:
	ldr      r0, [pc, #0x80]          ; 022401BC 2048
	movs     r1, #3                   ; 022401BE 0321
	str      r1, [r0, #0xc]           ; 022401C0 c160
	adds     r3, r4, #0               ; 022401C2 231c
	adds     r2, r5, #0               ; 022401C4 2a1c
	movs     r1, #0x10                ; 022401C6 1021
.loc_022401C8:
	ldrb     r0, [r3]                 ; 022401C8 1878
	adds     r3, r3, #1               ; 022401CA 5b1c
	strb     r0, [r2]                 ; 022401CC 1070
	adds     r2, r2, #1               ; 022401CE 521c
	subs     r1, r1, #1               ; 022401D0 491e
	bne      .loc_022401C8            ; 022401D2 f9d1
	b        .loc_022401EE            ; 022401D4 0be0
.loc_022401D6:
	ldr      r0, [pc, #0x68]          ; 022401D6 1a48
	movs     r1, #3                   ; 022401D8 0321
	str      r1, [r0, #0xc]           ; 022401DA c160
	adds     r0, r5, #0               ; 022401DC 281c
	adds     r1, r4, #0               ; 022401DE 211c
	movs     r2, #0x20                ; 022401E0 2022
	bl       Sub_02240018             ; 022401E2 fff719ff
	b        .loc_022401EE            ; 022401E6 02e0
.loc_022401E8:
	movs     r0, #6                   ; 022401E8 0620
	mvns     r0, r0                   ; 022401EA c043
	str      r0, [sp]                 ; 022401EC 0090
.loc_022401EE:
	adds     r7, r7, #1               ; 022401EE 7f1c
	adds     r6, #0x28                ; 022401F0 2836
	adds     r5, #0x20                ; 022401F2 2035
	cmp      r7, #4                   ; 022401F4 042f
	blt      .loc_0224011C            ; 022401F6 91db
	b        .loc_0224022C            ; 022401F8 18e0
.loc_022401FA:
	ldr      r0, [pc, #0x44]          ; 022401FA 1148
	movs     r1, #4                   ; 022401FC 0421
	ldr      r4, [pc, #0x4c]          ; 022401FE 134c
	ldr      r3, [pc, #0x4c]          ; 02240200 134b
	str      r1, [r0, #0xc]           ; 02240202 c160
	movs     r2, #8                   ; 02240204 0822
.loc_02240206:
	ldm      r3!, {r0, r1}            ; 02240206 03cb
	stm      r4!, {r0, r1}            ; 02240208 03c4
	subs     r2, r2, #1               ; 0224020A 521e
	bne      .loc_02240206            ; 0224020C fbd1
	b        .loc_0224022C            ; 0224020E 0de0
.loc_02240210:
	ldr      r0, [pc, #0x2c]          ; 02240210 0b48
	movs     r1, #5                   ; 02240212 0521
	ldr      r4, [pc, #0x34]          ; 02240214 0d4c
	ldr      r3, [pc, #0x38]          ; 02240216 0e4b
	str      r1, [r0, #0xc]           ; 02240218 c160
	movs     r2, #8                   ; 0224021A 0822
.loc_0224021C:
	ldm      r3!, {r0, r1}            ; 0224021C 03cb
	stm      r4!, {r0, r1}            ; 0224021E 03c4
	subs     r2, r2, #1               ; 02240220 521e
	bne      .loc_0224021C            ; 02240222 fbd1
	b        .loc_0224022C            ; 02240224 02e0
.loc_02240226:
	movs     r0, #6                   ; 02240226 0620
	mvns     r0, r0                   ; 02240228 c043
	str      r0, [sp]                 ; 0224022A 0090
.loc_0224022C:
	ldr      r0, [sp]                 ; 0224022C 0098
	add      sp, #0x28                ; 0224022E 0ab0
	pop      {r3, r4, r5, r6, r7, pc} ; 02240230 f8bd
	.hword   0x46C0              ; 02240232
	.word    0x02262B3C          ; 02240234
	.word    0x02262D24          ; 02240238
	.word    0x02262D50          ; 0224023C
	.word    0x02262B50          ; 02240240
	.word    0x02262D88          ; 02240244
	.word    0x02262B64          ; 02240248
	.word    0x02262BE4          ; 0224024C
	.word    0x02262E20          ; 02240250


Sub_02240254::
; Contains a loop
; thumb at 0x02240254, 0x3E4 bytes
; calls: Sub_0223F648, Sub_02242254, Sub_0223F2F4, Sub_02241FD4, Sub_0223FD48, Sub_0223FB7C, Sub_0223FCA0, Sub_0223F930 ...
; called from 1 known site(s)
	.thumb
	push     {r4, r5, r6, r7, lr}     ; 02240254 f0b5
	sub      sp, #0x2c                ; 02240256 8bb0
	movs     r4, #0                   ; 02240258 0024
	subs     r0, r4, #5               ; 0224025A 601f
	str      r0, [sp, #8]             ; 0224025C 0290
	ldr      r0, [pc, #0x33c]         ; 0224025E cf48
	movs     r1, #1                   ; 02240260 0121
	str      r4, [sp, #0xc]           ; 02240262 0394
	str      r4, [sp, #4]             ; 02240264 0194
	adds     r6, r4, #0               ; 02240266 261c
	str      r1, [r0, #0x1c]          ; 02240268 c161
	b        .loc_02240606            ; 0224026A cce1
.loc_0224026C:
	movs     r0, #0x7d                ; 0224026C 7d20
	lsls     r0, r0, #2               ; 0224026E 8000
	blx      Sub_02005934             ; 02240270 c5f560eb
	ldr      r0, [pc, #0x324]         ; 02240274 c948
	ldr      r0, [r0, #0x1c]          ; 02240276 c069
	cmp      r0, #0xa                 ; 02240278 0a28
	bls      .loc_0224027E            ; 0224027A 00d9
	b        .loc_02240606            ; 0224027C c3e1
.loc_0224027E:
	adds     r0, r0, r0               ; 0224027E 0018
	add      r0, pc                   ; 02240280 7844
	ldrh     r0, [r0, #6]             ; 02240282 c088
	lsls     r0, r0, #0x10            ; 02240284 0004
	asrs     r0, r0, #0x10            ; 02240286 0014
	add      pc, r0                   ; 02240288 8744
	.hword   0x037A              ; 0224028A
	.word    0x00340014          ; 0224028C
	.word    0x0098004A          ; 02240290
	.word    0x01240100          ; 02240294
	.word    0x022A01CE          ; 02240298
	.word    0x035002B2          ; 0224029C
.loc_022402A0:
	bl       Sub_0223F648             ; 022402A0 fff7d2f9
	str      r0, [sp, #8]             ; 022402A4 0290
	cmp      r0, #1                   ; 022402A6 0128
	beq      .loc_022402AE            ; 022402A8 01d0
	movs     r6, #1                   ; 022402AA 0126
	b        .loc_02240606            ; 022402AC abe1
.loc_022402AE:
	ldr      r0, [pc, #0x2ec]         ; 022402AE bb48
	movs     r1, #3                   ; 022402B0 0321
	str      r1, [r0, #0x38]          ; 022402B2 8163
	bl       Sub_02242254             ; 022402B4 01f0ceff
	ldr      r0, [pc, #0x2e0]         ; 022402B8 b848
	movs     r1, #2                   ; 022402BA 0221
	str      r1, [r0, #0x1c]          ; 022402BC c161
	b        .loc_02240606            ; 022402BE a2e1
.loc_022402C0:
	bl       Sub_0223F2F4             ; 022402C0 fff718f8
	str      r0, [sp, #8]             ; 022402C4 0290
	cmp      r0, #1                   ; 022402C6 0128
	beq      .loc_022402CE            ; 022402C8 01d0
	movs     r6, #1                   ; 022402CA 0126
	b        .loc_02240606            ; 022402CC 9be1
.loc_022402CE:
	ldr      r0, [pc, #0x2cc]         ; 022402CE b348
	movs     r1, #3                   ; 022402D0 0321
	str      r1, [r0, #0x1c]          ; 022402D2 c161
	b        .loc_02240606            ; 022402D4 97e1
.loc_022402D6:
	movs     r0, #2                   ; 022402D6 0220
	adds     r1, r0, #0               ; 022402D8 011c
	movs     r2, #0                   ; 022402DA 0022
	blx      Sub_020735EC             ; 022402DC 33f686e9
	adds     r4, r0, #0               ; 022402E0 041c
	bpl      .loc_022402EE            ; 022402E2 04d5
	movs     r0, #1                   ; 022402E4 0120
	mvns     r0, r0                   ; 022402E6 c043
	str      r0, [sp, #8]             ; 022402E8 0290
	movs     r6, #1                   ; 022402EA 0126
	b        .loc_02240606            ; 022402EC 8be1
.loc_022402EE:
	add      r5, sp, #0x24            ; 022402EE 09ad
	movs     r1, #0                   ; 022402F0 0021
	str      r1, [r5]                 ; 022402F2 2960
	str      r1, [r5, #4]             ; 022402F4 6960
	movs     r3, #8                   ; 022402F6 0823
	add      r2, sp, #0x10            ; 022402F8 04aa
	strb     r3, [r2, #0x14]          ; 022402FA 1375
	movs     r3, #2                   ; 022402FC 0223
	strb     r3, [r2, #0x15]          ; 022402FE 5375
	ldr      r3, [pc, #0x29c]         ; 02240300 a74b
	strh     r3, [r2, #0x16]          ; 02240302 d382
	str      r1, [sp, #0x28]          ; 02240304 0a91
	adds     r1, r5, #0               ; 02240306 291c
	blx      Sub_02073618             ; 02240308 33f686e9
	str      r0, [sp, #8]             ; 0224030C 0290
	cmp      r0, #0                   ; 0224030E 0028
	bge      .loc_0224031C            ; 02240310 04da
	movs     r0, #1                   ; 02240312 0120
	mvns     r0, r0                   ; 02240314 c043
	str      r0, [sp, #8]             ; 02240316 0290
	movs     r6, #1                   ; 02240318 0126
	b        .loc_02240606            ; 0224031A 74e1
.loc_0224031C:
	ldr      r0, [pc, #0x27c]         ; 0224031C 9f48
	movs     r1, #4                   ; 0224031E 0421
	str      r1, [r0, #0x1c]          ; 02240320 c161
	b        .loc_02240606            ; 02240322 70e1
.loc_02240324:
	bl       Sub_02241FD4             ; 02240324 01f056fe
	; ptr 0x02260568
	ldr      r1, [pc, #0x278]         ; 02240328 9e49
	ldr      r1, [r1, #0xc]           ; 0224032A c968
	cmp      r0, r1                   ; 0224032C 8842
	blo      .loc_02240340            ; 0224032E 07d3
	adds     r0, r4, #0               ; 02240330 201c
	blx      Thunk_02073808           ; 02240332 33f66aea
	movs     r0, #2                   ; 02240336 0220
	mvns     r0, r0                   ; 02240338 c043
	str      r0, [sp, #8]             ; 0224033A 0290
	movs     r6, #1                   ; 0224033C 0126
	b        .loc_02240606            ; 0224033E 62e1
.loc_02240340:
	movs     r1, #8                   ; 02240340 0821
	add      r0, sp, #0x10            ; 02240342 04a8
	strb     r1, [r0, #0xc]           ; 02240344 0173
	ldr      r0, [pc, #0x260]         ; 02240346 9848
	add      r1, sp, #0x1c            ; 02240348 07a9
	bl       Sub_0223FD48             ; 0224034A fff7fdfc
	add      r0, sp, #0x1c            ; 0224034E 07a8
	movs     r2, #2                   ; 02240350 0222
	str      r0, [sp]                 ; 02240352 0090
	ldr      r1, [pc, #0x254]         ; 02240354 9549
	adds     r0, r4, #0               ; 02240356 201c
	lsls     r2, r2, #0xa             ; 02240358 9202
	movs     r3, #4                   ; 0224035A 0423
	blx      Sub_020736C4             ; 0224035C 33f6b2e9
	cmp      r0, #0                   ; 02240360 0028
	ble      .loc_0224043E            ; 02240362 6cdd
	ldr      r0, [pc, #0x244]         ; 02240364 9148
	ldr      r1, [pc, #0x248]         ; 02240366 9249
	bl       Sub_0223FB7C             ; 02240368 fff708fc
	cmp      r0, #0                   ; 0224036C 0028
	beq      .loc_0224043E            ; 0224036E 66d0
	bl       Sub_02241FD4             ; 02240370 01f030fe
	ldr      r1, [pc, #0x23c]         ; 02240374 8f49
	adds     r1, r0, r1               ; 02240376 4118
	; ptr 0x02260568
	ldr      r0, [pc, #0x228]         ; 02240378 8a48
	str      r1, [r0, #0xc]           ; 0224037A c160
	ldr      r0, [pc, #0x21c]         ; 0224037C 8748
	movs     r1, #5                   ; 0224037E 0521
	str      r1, [r0, #0x1c]          ; 02240380 c161
	movs     r1, #4                   ; 02240382 0421
	str      r1, [r0, #0x38]          ; 02240384 8163
	bl       Sub_02242254             ; 02240386 01f065ff
	b        .loc_02240606            ; 0224038A 3ce1
.loc_0224038C:
	ldr      r0, [pc, #0x21c]         ; 0224038C 8748
	bl       Sub_0223FCA0             ; 0224038E fff787fc
	adds     r3, r0, #0               ; 02240392 031c
	ldr      r0, [pc, #0x204]         ; 02240394 8148
	ldr      r2, [pc, #0x214]         ; 02240396 854a
	str      r3, [r0, #0x14]          ; 02240398 4361
	adds     r0, r4, #0               ; 0224039A 201c
	add      r1, sp, #0x1c            ; 0224039C 07a9
	bl       Sub_0223F930             ; 0224039E fff7c7fa
	bl       Sub_02241FD4             ; 022403A2 01f017fe
	str      r0, [sp, #0xc]           ; 022403A6 0390
	ldr      r0, [pc, #0x1f0]         ; 022403A8 7c48
	movs     r1, #6                   ; 022403AA 0621
	str      r1, [r0, #0x1c]          ; 022403AC c161
	b        .loc_02240606            ; 022403AE 2ae1
.loc_022403B0:
	bl       Sub_02241FD4             ; 022403B0 01f010fe
	; ptr 0x02260568
	ldr      r1, [pc, #0x1ec]         ; 022403B4 7b49
	ldr      r1, [r1, #0xc]           ; 022403B6 c968
	cmp      r0, r1                   ; 022403B8 8842
	blo      .loc_022403CC            ; 022403BA 07d3
	adds     r0, r4, #0               ; 022403BC 201c
	blx      Thunk_02073808           ; 022403BE 33f624ea
	movs     r0, #3                   ; 022403C2 0320
	mvns     r0, r0                   ; 022403C4 c043
	str      r0, [sp, #8]             ; 022403C6 0290
	movs     r6, #1                   ; 022403C8 0126
	b        .loc_02240606            ; 022403CA 1ce1
.loc_022403CC:
	add      r0, sp, #0x1c            ; 022403CC 07a8
	movs     r2, #2                   ; 022403CE 0222
	str      r0, [sp]                 ; 022403D0 0090
	ldr      r1, [pc, #0x1d8]         ; 022403D2 7649
	adds     r0, r4, #0               ; 022403D4 201c
	lsls     r2, r2, #0xa             ; 022403D6 9202
	movs     r3, #4                   ; 022403D8 0423
	blx      Sub_020736C4             ; 022403DA 33f674e9
	cmp      r0, #0                   ; 022403DE 0028
	ble      .loc_02240440            ; 022403E0 2edd
	ldr      r0, [pc, #0x1c8]         ; 022403E2 7248
	ldr      r2, [pc, #0x1d0]         ; 022403E4 744a
	ldr      r3, [pc, #0x1c0]         ; 022403E6 704b
	movs     r1, #3                   ; 022403E8 0321
	bl       Sub_0223FC50             ; 022403EA fff731fc
	cmp      r0, #0                   ; 022403EE 0028
	beq      .loc_02240440            ; 022403F0 26d0
	ldr      r0, [pc, #0x1c4]         ; 022403F2 7148
	add      r1, sp, #0x18            ; 022403F4 06a9
	add      r2, sp, #0x14            ; 022403F6 05aa
	bl       Sub_0223F9FC             ; 022403F8 fff700fb
	adds     r5, r0, #0               ; 022403FC 051c
	ldr      r1, [sp, #0x18]          ; 022403FE 0699
	ldr      r0, [pc, #0x1b8]         ; 02240400 6e48
	cmp      r1, r0                   ; 02240402 8142
	bne      .loc_0224043E            ; 02240404 1bd1
	bl       Sub_02241FD4             ; 02240406 01f0e5fd
	ldr      r2, [pc, #0x1b4]         ; 0224040A 6d4a
	str      r0, [sp, #0x10]          ; 0224040C 0490
	movs     r1, #8                   ; 0224040E 0821
.loc_02240410:
	ldrb     r0, [r5]                 ; 02240410 2878
	adds     r5, r5, #1               ; 02240412 6d1c
	strb     r0, [r2]                 ; 02240414 1070
	adds     r2, r2, #1               ; 02240416 521c
	subs     r1, r1, #1               ; 02240418 491e
	bne      .loc_02240410            ; 0224041A f9d1
	ldr      r0, [pc, #0x1a4]         ; 0224041C 6948
	add      r1, sp, #0x10            ; 0224041E 04a9
	movs     r2, #4                   ; 02240420 0422
	bl       Sub_02241FAC             ; 02240422 01f0c3fd
	movs     r0, #0                   ; 02240426 0020
	str      r0, [sp, #4]             ; 02240428 0190
	ldr      r0, [pc, #0x170]         ; 0224042A 5c48
	movs     r1, #7                   ; 0224042C 0721
	str      r1, [r0, #0x1c]          ; 0224042E c161
	movs     r1, #5                   ; 02240430 0521
	str      r1, [r0, #0x38]          ; 02240432 8163
	; ptr 0x02260568
	ldr      r0, [pc, #0x16c]         ; 02240434 5b48
	subs     r1, r1, #6               ; 02240436 891f
	str      r1, [r0, #0xc]           ; 02240438 c160
	bl       Sub_02242254             ; 0224043A 01f00bff
.loc_0224043E:
	b        .loc_02240606            ; 0224043E e2e0
.loc_02240440:
	bl       Sub_02241FD4             ; 02240440 01f0c8fd
	movs     r2, #0xfa                ; 02240444 fa22
	ldr      r1, [sp, #0xc]           ; 02240446 0399
	lsls     r2, r2, #2               ; 02240448 9200
	adds     r1, r1, r2               ; 0224044A 8918
	cmp      r0, r1                   ; 0224044C 8842
	bhs      .loc_02240452            ; 0224044E 00d2
	b        .loc_02240606            ; 02240450 d9e0
.loc_02240452:
	ldr      r0, [pc, #0x148]         ; 02240452 5248
	movs     r1, #5                   ; 02240454 0521
	str      r1, [r0, #0x1c]          ; 02240456 c161
	b        .loc_02240606            ; 02240458 d5e0
.loc_0224045A:
	ldr      r0, [pc, #0x15c]         ; 0224045A 5748
	ldr      r1, [pc, #0x168]         ; 0224045C 5a49
	ldr      r2, [pc, #0x164]         ; 0224045E 594a
	movs     r3, #8                   ; 02240460 0823
	bl       Sub_0223FB54             ; 02240462 fff777fb
	ldr      r3, [pc, #0x134]         ; 02240466 4d4b
	ldr      r2, [pc, #0x14c]         ; 02240468 534a
	str      r0, [r3, #0x34]          ; 0224046A 5863
	ldr      r0, [pc, #0x138]         ; 0224046C 4e48
	movs     r1, #4                   ; 0224046E 0421
	str      r0, [sp]                 ; 02240470 0090
	ldr      r0, [pc, #0x138]         ; 02240472 4e48
	ldr      r3, [r3, #0x34]          ; 02240474 5b6b
	bl       Sub_0223FA30             ; 02240476 fff7dbfa
	adds     r3, r0, #0               ; 0224047A 031c
	ldr      r0, [pc, #0x11c]         ; 0224047C 4748
	ldr      r2, [pc, #0x12c]         ; 0224047E 4b4a
	str      r3, [r0, #0x14]          ; 02240480 4361
	adds     r0, r4, #0               ; 02240482 201c
	add      r1, sp, #0x1c            ; 02240484 07a9
	bl       Sub_0223F930             ; 02240486 fff753fa
	bl       Sub_02241FD4             ; 0224048A 01f0a3fd
	str      r0, [sp, #0xc]           ; 0224048E 0390
	movs     r0, #0                   ; 02240490 0020
	movs     r5, #0x12                ; 02240492 1225
	ldr      r7, [pc, #0x134]         ; 02240494 4d4f
	adds     r1, r0, #0               ; 02240496 011c
	adds     r2, r0, #0               ; 02240498 021c
	adds     r3, r0, #0               ; 0224049A 031c
	mov      ip, r5                   ; 0224049C ac46
.loc_0224049E:
	stm      r7!, {r0, r1, r2, r3}    ; 0224049E 0fc7
	mov      r5, ip                   ; 022404A0 6546
	subs     r5, r5, #1               ; 022404A2 6d1e
	stm      r7!, {r0, r1, r2, r3}    ; 022404A4 0fc7
	mov      ip, r5                   ; 022404A6 ac46
	bne      .loc_0224049E            ; 022404A8 f9d1
	stm      r7!, {r0, r1, r2, r3}    ; 022404AA 0fc7
	str      r0, [r7]                 ; 022404AC 3860
	ldr      r0, [pc, #0xec]          ; 022404AE 3b48
	movs     r1, #8                   ; 022404B0 0821
	str      r1, [r0, #0x1c]          ; 022404B2 c161
	b        .loc_02240606            ; 022404B4 a7e0
.loc_022404B6:
	add      r0, sp, #0x1c            ; 022404B6 07a8
	movs     r2, #2                   ; 022404B8 0222
	str      r0, [sp]                 ; 022404BA 0090
	ldr      r1, [pc, #0xec]          ; 022404BC 3b49
	adds     r0, r4, #0               ; 022404BE 201c
	lsls     r2, r2, #0xa             ; 022404C0 9202
	movs     r3, #4                   ; 022404C2 0423
	blx      Sub_020736C4             ; 022404C4 33f6fee8
	cmp      r0, #0                   ; 022404C8 0028
	ble      .loc_0224050C            ; 022404CA 1fdd
	ldr      r0, [pc, #0xdc]          ; 022404CC 3748
	ldr      r2, [pc, #0xe8]          ; 022404CE 3a4a
	ldr      r3, [pc, #0xec]          ; 022404D0 3b4b
	movs     r1, #5                   ; 022404D2 0521
	bl       Sub_0223FC50             ; 022404D4 fff7bcfb
	ldr      r1, [pc, #0xc0]          ; 022404D8 3049
	cmp      r0, #0                   ; 022404DA 0028
	str      r0, [r1, #0x34]          ; 022404DC 4863
	beq      .loc_0224050C            ; 022404DE 15d0
	ldr      r0, [pc, #0xd4]          ; 022404E0 3548
	bl       Sub_0223FE44             ; 022404E2 fff7affc
	cmp      r0, #0                   ; 022404E6 0028
	beq      .loc_0224050C            ; 022404E8 10d0
	ldr      r1, [pc, #0xe4]          ; 022404EA 3949
	movs     r0, #0x14                ; 022404EC 1420
	ldrsb    r0, [r1, r0]             ; 022404EE 0856
	cmp      r0, #0                   ; 022404F0 0028
	beq      .loc_022404FA            ; 022404F2 02d0
	movs     r1, #1                   ; 022404F4 0121
	ldr      r0, [pc, #0xa4]          ; 022404F6 2948
	b        .loc_022404FE            ; 022404F8 01e0
.loc_022404FA:
	ldr      r0, [pc, #0xa0]          ; 022404FA 2848
	movs     r1, #0                   ; 022404FC 0021
.loc_022404FE:
	strb     r1, [r0]                 ; 022404FE 0170
	movs     r0, #0                   ; 02240500 0020
	str      r0, [sp, #4]             ; 02240502 0190
	ldr      r0, [pc, #0x94]          ; 02240504 2548
	movs     r1, #9                   ; 02240506 0921
	str      r1, [r0, #0x1c]          ; 02240508 c161
	b        .loc_02240606            ; 0224050A 7ce0
.loc_0224050C:
	bl       Sub_02241FD4             ; 0224050C 01f062fd
	movs     r2, #0xfa                ; 02240510 fa22
	ldr      r1, [sp, #0xc]           ; 02240512 0399
	lsls     r2, r2, #2               ; 02240514 9200
	adds     r1, r1, r2               ; 02240516 8918
	cmp      r0, r1                   ; 02240518 8842
	blo      .loc_02240606            ; 0224051A 74d3
	ldr      r0, [sp, #4]             ; 0224051C 0198
	adds     r0, r0, #1               ; 0224051E 401c
	str      r0, [sp, #4]             ; 02240520 0190
	cmp      r0, #0xa                 ; 02240522 0a28
	blt      .loc_02240536            ; 02240524 07db
	adds     r0, r4, #0               ; 02240526 201c
	blx      Thunk_02073808           ; 02240528 33f66ee9
	movs     r0, #1                   ; 0224052C 0120
	mvns     r0, r0                   ; 0224052E c043
	str      r0, [sp, #8]             ; 02240530 0290
	movs     r6, #1                   ; 02240532 0126
	b        .loc_02240606            ; 02240534 67e0
.loc_02240536:
	ldr      r0, [pc, #0x64]          ; 02240536 1948
	movs     r1, #7                   ; 02240538 0721
	str      r1, [r0, #0x1c]          ; 0224053A c161
	b        .loc_02240606            ; 0224053C 63e0
.loc_0224053E:
	ldr      r0, [pc, #0x78]          ; 0224053E 1e48
	ldr      r1, [pc, #0x90]          ; 02240540 2449
	ldr      r2, [pc, #0x94]          ; 02240542 254a
	movs     r3, #1                   ; 02240544 0123
	bl       Sub_0223FB54             ; 02240546 fff705fb
	ldr      r3, [pc, #0x50]          ; 0224054A 144b
	ldr      r2, [pc, #0x68]          ; 0224054C 1a4a
	str      r0, [r3, #0x34]          ; 0224054E 5863
	ldr      r0, [pc, #0x6c]          ; 02240550 1b48
	movs     r1, #6                   ; 02240552 0621
	str      r0, [sp]                 ; 02240554 0090
	ldr      r0, [pc, #0x54]          ; 02240556 1548
	ldr      r3, [r3, #0x34]          ; 02240558 5b6b
	bl       Sub_0223FA30             ; 0224055A fff769fa
	ldr      r1, [pc, #0x3c]          ; 0224055E 0f49
	str      r0, [r1, #0x14]          ; 02240560 4861
	bl       Thunk_0223F0F8           ; 02240562 fef7c9fd
	cmp      r0, #7                   ; 02240566 0728
	beq      .loc_02240580            ; 02240568 0ad0
	bl       Sub_02241FD4             ; 0224056A 01f033fd
	movs     r1, #0xfa                ; 0224056E fa21
	lsls     r1, r1, #2               ; 02240570 8900
	adds     r0, r0, r1               ; 02240572 4018
	str      r0, [sp, #0xc]           ; 02240574 0390
	movs     r0, #0xa                 ; 02240576 0a20
	ldr      r1, [pc, #0x20]          ; 02240578 0849
	str      r0, [sp, #4]             ; 0224057A 0190
	str      r0, [r1, #0x1c]          ; 0224057C c861
	b        .loc_02240606            ; 0224057E 42e0
.loc_02240580:
	ldr      r3, [pc, #0x18]          ; 02240580 064b
	ldr      r2, [pc, #0x28]          ; 02240582 0a4a
	ldr      r3, [r3, #0x14]          ; 02240584 5b69
	adds     r0, r4, #0               ; 02240586 201c
	add      r1, sp, #0x1c            ; 02240588 07a9
	bl       Sub_0223F930             ; 0224058A fff7d1f9
	bl       Sub_02241FD4             ; 0224058E 01f021fd
	str      r0, [sp, #0xc]           ; 02240592 0390
	ldr      r0, [pc, #4]             ; 02240594 0148
	movs     r1, #0xa                 ; 02240596 0a21
	str      r1, [r0, #0x1c]          ; 02240598 c161
	b        .loc_02240606            ; 0224059A 34e0
	.word    0x022629D0          ; 0224059C
	.word    0x000001E6          ; 022405A0
	.word    0x02260568          ; 022405A4
	.word    0x02262E90          ; 022405A8
	.word    0x02263704          ; 022405AC
	.word    0x02262A20          ; 022405B0
	.word    0x00007530          ; 022405B4
	.word    0x02262F04          ; 022405B8
	.word    0x00000101          ; 022405BC
	.word    0x02262EA0          ; 022405C0
	.word    0x02262EA8          ; 022405C4
	.word    0x00000102          ; 022405C8
	.word    0x02262C24          ; 022405CC
	.word    0x02262D10          ; 022405D0
	.word    0x00000301          ; 022405D4
	.word    0x022629D0          ; 022405D8
.loc_022405DC:
	bl       Sub_02241FD4             ; 022405DC 01f0fafc
	movs     r2, #0xfa                ; 022405E0 fa22
	ldr      r1, [sp, #0xc]           ; 022405E2 0399
	lsls     r2, r2, #2               ; 022405E4 9200
	adds     r1, r1, r2               ; 022405E6 8918
	cmp      r0, r1                   ; 022405E8 8842
	blo      .loc_02240606            ; 022405EA 0cd3
	ldr      r0, [sp, #4]             ; 022405EC 0198
	adds     r0, r0, #1               ; 022405EE 401c
	str      r0, [sp, #4]             ; 022405F0 0190
	cmp      r0, #0xa                 ; 022405F2 0a28
	blt      .loc_02240600            ; 022405F4 04db
	movs     r6, #1                   ; 022405F6 0126
	bl       Sub_022400CC             ; 022405F8 fff768fd
	str      r0, [sp, #8]             ; 022405FC 0290
	b        .loc_02240606            ; 022405FE 02e0
.loc_02240600:
	ldr      r0, [pc, #0x30]          ; 02240600 0c48
	movs     r1, #9                   ; 02240602 0921
	str      r1, [r0, #0x1c]          ; 02240604 c161
.loc_02240606:
	cmp      r6, #0                   ; 02240606 002e
	bne      .loc_02240614            ; 02240608 04d1
	ldr      r0, [pc, #0x28]          ; 0224060A 0a48
	ldr      r0, [r0, #0x10]          ; 0224060C 0069
	cmp      r0, #0                   ; 0224060E 0028
	bne      .loc_02240614            ; 02240610 00d1
	b        .loc_0224026C            ; 02240612 2be6
.loc_02240614:
	cmp      r4, #0                   ; 02240614 002c
	beq      .loc_0224061E            ; 02240616 02d0
	adds     r0, r4, #0               ; 02240618 201c
	blx      Thunk_02073808           ; 0224061A 33f6f6e8
.loc_0224061E:
	ldr      r0, [pc, #0x14]          ; 0224061E 0548
	ldr      r0, [r0, #0x10]          ; 02240620 0069
	cmp      r0, #0                   ; 02240622 0028
	beq      .loc_0224062C            ; 02240624 02d0
	movs     r0, #7                   ; 02240626 0720
	mvns     r0, r0                   ; 02240628 c043
	str      r0, [sp, #8]             ; 0224062A 0290
.loc_0224062C:
	ldr      r0, [sp, #8]             ; 0224062C 0298
	add      sp, #0x2c                ; 0224062E 0bb0
	pop      {r4, r5, r6, r7, pc}     ; 02240630 f0bd
	.hword   0x46C0              ; 02240632
	.word    0x022629D0          ; 02240634


Sub_02240638::
; General logic (not yet identified)
; thumb at 0x02240638, 0x38 bytes
; calls: Sub_02240254, Sub_0223F418, Sub_02242254
; called from 0 known site(s)
	.thumb
	push     {r4, lr}                 ; 02240638 10b5
	bl       Sub_02240254             ; 0224063A fff70bfe
	adds     r4, r0, #0               ; 0224063E 041c
	ldr      r0, [pc, #0x24]          ; 02240640 0948
	str      r4, [r0, #0x78]          ; 02240642 8467
	bl       Sub_0223F418             ; 02240644 fef7e8fe
	cmp      r4, #1                   ; 02240648 012c
	bne      .loc_02240652            ; 0224064A 02d1
	movs     r1, #6                   ; 0224064C 0621
	ldr      r0, [pc, #0x18]          ; 0224064E 0648
	b        .loc_02240656            ; 02240650 01e0
.loc_02240652:
	ldr      r0, [pc, #0x14]          ; 02240652 0548
	movs     r1, #7                   ; 02240654 0721
.loc_02240656:
	str      r1, [r0, #0x38]          ; 02240656 8163
	movs     r1, #0                   ; 02240658 0021
	; ptr 0x02260568
	ldr      r0, [pc, #0x10]          ; 0224065A 0448
	mvns     r1, r1                   ; 0224065C c943
	str      r1, [r0, #0xc]           ; 0224065E c160
	bl       Sub_02242254             ; 02240660 01f0f8fd
	pop      {r4, pc}                 ; 02240664 10bd
	.hword   0x46C0              ; 02240666
	.word    0x022629D0          ; 02240668
	.word    0x02260568          ; 0224066C


Sub_02240670::
; Contains a loop
; thumb at 0x02240670, 0x1B8 bytes
; calls: Sub_02240A28, Sub_02240E70, Sub_022409E0
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 02240670 f8b5
	sub      sp, #0x1a8               ; 02240672 eab0
	str      r0, [sp]                 ; 02240674 0090
	ldr      r0, [pc, #0x1ac]         ; 02240676 6b48
	adds     r4, r2, #0               ; 02240678 141c
	adds     r5, r1, #0               ; 0224067A 0d1c
	str      r0, [sp, #0x48]          ; 0224067C 1290
	str      r0, [sp, #0x4c]          ; 0224067E 1390
	movs     r0, #7                   ; 02240680 0720
	adds     r1, r4, #0               ; 02240682 211c
	tst      r1, r0                   ; 02240684 0142
	bne      .loc_0224068E            ; 02240686 02d1
	ldr      r2, [sp, #0x1c0]         ; 02240688 709a
	tst      r0, r2                   ; 0224068A 1042
	beq      .loc_02240694            ; 0224068C 02d0
.loc_0224068E:
	add      sp, #0x1a8               ; 0224068E 6ab0
	movs     r0, #0                   ; 02240690 0020
	pop      {r3, r4, r5, r6, r7, pc} ; 02240692 f8bd
.loc_02240694:
	lsrs     r0, r4, #3               ; 02240694 e008
	str      r0, [sp, #0x14]          ; 02240696 0590
	cmp      r0, #2                   ; 02240698 0228
	bge      .loc_022406A2            ; 0224069A 02da
	add      sp, #0x1a8               ; 0224069C 6ab0
	movs     r0, #0                   ; 0224069E 0020
	pop      {r3, r4, r5, r6, r7, pc} ; 022406A0 f8bd
.loc_022406A2:
	add      r0, sp, #0x68            ; 022406A2 1aa8
	adds     r1, r3, #0               ; 022406A4 191c
	lsls     r2, r2, #3               ; 022406A6 d200
	bl       Sub_02240A28             ; 022406A8 00f0bef9
	str      r0, [sp, #0x1c]          ; 022406AC 0790
	ldr      r0, [sp]                 ; 022406AE 0098
	adds     r1, r5, #0               ; 022406B0 291c
	adds     r0, #8                   ; 022406B2 0830
	adds     r2, r4, #0               ; 022406B4 221c
	blx      Memcpy_0201C5C0          ; 022406B6 dbf584ef
	add      r3, sp, #0x58            ; 022406BA 16ab
	add      r2, sp, #0x48            ; 022406BC 12aa
	movs     r1, #8                   ; 022406BE 0821
.loc_022406C0:
	ldrb     r0, [r2]                 ; 022406C0 1078
	adds     r2, r2, #1               ; 022406C2 521c
	strb     r0, [r3]                 ; 022406C4 1870
	adds     r3, r3, #1               ; 022406C6 5b1c
	subs     r1, r1, #1               ; 022406C8 491e
	bne      .loc_022406C0            ; 022406CA f9d1
	movs     r0, #0                   ; 022406CC 0020
	str      r0, [sp, #0x20]          ; 022406CE 0890
	ldr      r0, [sp, #0x14]          ; 022406D0 0598
	asrs     r0, r0, #0x1f            ; 022406D2 c017
	str      r0, [sp, #0x18]          ; 022406D4 0690
.loc_022406D6:
	ldr      r0, [sp, #0x14]          ; 022406D6 0598
	movs     r4, #1                   ; 022406D8 0124
	cmp      r0, #1                   ; 022406DA 0128
	bge      .loc_022406E0            ; 022406DC 00da
	b        .loc_022407FC            ; 022406DE 8de0
.loc_022406E0:
	ldr      r2, [sp, #0x20]          ; 022406E0 089a
	ldr      r1, [sp, #0x18]          ; 022406E2 0699
	asrs     r3, r2, #0x1f            ; 022406E4 d317
	blx      Sub_02023F48             ; 022406E6 e3f530ec
	str      r0, [sp, #0xc]           ; 022406EA 0390
	movs     r0, #0                   ; 022406EC 0020
	str      r1, [sp, #8]             ; 022406EE 0291
	str      r0, [sp, #0x28]          ; 022406F0 0a90
	movs     r0, #0                   ; 022406F2 0020
	movs     r1, #0                   ; 022406F4 0021
	str      r0, [sp, #0x30]          ; 022406F6 0c90
	adds     r0, r1, #0               ; 022406F8 081c
	orrs     r0, r1                   ; 022406FA 0843
	str      r0, [sp, #0x40]          ; 022406FC 1090
.loc_022406FE:
	ldr      r0, [sp]                 ; 022406FE 0098
	lsls     r1, r4, #3               ; 02240700 e100
	adds     r5, r0, r1               ; 02240702 4518
	adds     r3, r5, #0               ; 02240704 2b1c
	add      r2, sp, #0x60            ; 02240706 18aa
	movs     r1, #8                   ; 02240708 0821
.loc_0224070A:
	ldrb     r0, [r3]                 ; 0224070A 1878
	adds     r3, r3, #1               ; 0224070C 5b1c
	strb     r0, [r2]                 ; 0224070E 1070
	adds     r2, r2, #1               ; 02240710 521c
	subs     r1, r1, #1               ; 02240712 491e
	bne      .loc_0224070A            ; 02240714 f9d1
	add      r2, sp, #0x58            ; 02240716 16aa
	ldr      r1, [sp, #0x1c]          ; 02240718 0799
	add      r0, sp, #0x68            ; 0224071A 1aa8
	adds     r3, r2, #0               ; 0224071C 131c
	bl       Sub_02240E70             ; 0224071E 00f0a7fb
	ldr      r0, [sp, #0xc]           ; 02240722 0398
	asrs     r1, r4, #0x1f            ; 02240724 e117
	adds     r3, r4, r0               ; 02240726 2318
	ldr      r0, [sp, #8]             ; 02240728 0298
	adcs     r1, r0                   ; 0224072A 4141
	movs     r0, #0xff                ; 0224072C ff20
	lsls     r0, r0, #0x18            ; 0224072E 0006
	ands     r0, r1                   ; 02240730 0840
	lsrs     r0, r0, #0x18            ; 02240732 000e
	str      r0, [sp, #0x24]          ; 02240734 0990
	movs     r0, #0xff                ; 02240736 ff20
	lsls     r0, r0, #0x10            ; 02240738 0004
	ands     r0, r1                   ; 0224073A 0840
	lsrs     r0, r0, #8               ; 0224073C 000a
	str      r0, [sp, #0x2c]          ; 0224073E 0b90
	movs     r0, #0xff                ; 02240740 ff20
	lsls     r0, r0, #8               ; 02240742 0002
	movs     r2, #0                   ; 02240744 0022
	ands     r0, r1                   ; 02240746 0840
	ands     r2, r3                   ; 02240748 1a40
	lsls     r6, r0, #8               ; 0224074A 0602
	lsrs     r2, r2, #0x18            ; 0224074C 120e
	str      r2, [sp, #0x34]          ; 0224074E 0d92
	orrs     r2, r6                   ; 02240750 3243
	lsrs     r0, r0, #0x18            ; 02240752 000e
	str      r2, [sp, #0x34]          ; 02240754 0d92
	str      r0, [sp, #0x38]          ; 02240756 0e90
	movs     r0, #0xff                ; 02240758 ff20
	movs     r2, #0                   ; 0224075A 0022
	ands     r0, r1                   ; 0224075C 0840
	ands     r2, r3                   ; 0224075E 1a40
	lsls     r6, r0, #0x18            ; 02240760 0606
	lsrs     r2, r2, #8               ; 02240762 120a
	str      r2, [sp, #0x44]          ; 02240764 1192
	orrs     r2, r6                   ; 02240766 3243
	lsrs     r0, r0, #8               ; 02240768 000a
	str      r2, [sp, #0x44]          ; 0224076A 1192
	str      r0, [sp, #0x3c]          ; 0224076C 0f90
	movs     r0, #0                   ; 0224076E 0020
	adds     r2, r1, #0               ; 02240770 0a1c
	ands     r2, r0                   ; 02240772 0240
	movs     r0, #0xff                ; 02240774 ff20
	lsls     r0, r0, #0x18            ; 02240776 0006
	ands     r0, r3                   ; 02240778 1840
	lsrs     r6, r0, #0x18            ; 0224077A 060e
	lsls     r0, r0, #8               ; 0224077C 0002
	mov      ip, r0                   ; 0224077E 8446
	movs     r0, #0                   ; 02240780 0020
	ands     r1, r0                   ; 02240782 0140
	movs     r0, #0xff                ; 02240784 ff20
	lsls     r0, r0, #0x10            ; 02240786 0004
	lsls     r2, r2, #8               ; 02240788 1202
	ands     r0, r3                   ; 0224078A 1840
	orrs     r2, r6                   ; 0224078C 3243
	lsrs     r6, r0, #8               ; 0224078E 060a
	lsls     r7, r0, #0x18            ; 02240790 0706
	movs     r0, #0xff                ; 02240792 ff20
	lsls     r1, r1, #0x18            ; 02240794 0906
	ands     r0, r3                   ; 02240796 1840
	orrs     r1, r6                   ; 02240798 3143
	lsls     r6, r0, #0x18            ; 0224079A 0606
	movs     r0, #0xff                ; 0224079C ff20
	lsls     r0, r0, #8               ; 0224079E 0002
	ands     r0, r3                   ; 022407A0 1840
	lsls     r0, r0, #8               ; 022407A2 0002
	orrs     r0, r6                   ; 022407A4 3043
	orrs     r1, r0                   ; 022407A6 0143
	ldr      r0, [sp, #0x40]          ; 022407A8 1098
	adds     r3, r7, #0               ; 022407AA 3b1c
	orrs     r3, r0                   ; 022407AC 0343
	mov      r0, ip                   ; 022407AE 6046
	orrs     r1, r2                   ; 022407B0 1143
	adds     r2, r0, #0               ; 022407B2 021c
	ldr      r0, [sp, #0x3c]          ; 022407B4 0f98
	orrs     r2, r3                   ; 022407B6 1a43
	orrs     r1, r0                   ; 022407B8 0143
	ldr      r0, [sp, #0x44]          ; 022407BA 1198
	orrs     r2, r0                   ; 022407BC 0243
	ldr      r0, [sp, #0x38]          ; 022407BE 0e98
	orrs     r1, r0                   ; 022407C0 0143
	ldr      r0, [sp, #0x34]          ; 022407C2 0d98
	orrs     r2, r0                   ; 022407C4 0243
	ldr      r0, [sp, #0x30]          ; 022407C6 0c98
	orrs     r1, r0                   ; 022407C8 0143
	ldr      r0, [sp, #0x2c]          ; 022407CA 0b98
	orrs     r2, r0                   ; 022407CC 0243
	ldr      r0, [sp, #0x28]          ; 022407CE 0a98
	orrs     r1, r0                   ; 022407D0 0143
	ldr      r0, [sp, #0x24]          ; 022407D2 0998
	str      r1, [sp, #0x54]          ; 022407D4 1591
	orrs     r0, r2                   ; 022407D6 1043
	str      r0, [sp, #0x50]          ; 022407D8 1490
	add      r0, sp, #0x58            ; 022407DA 16a8
	add      r1, sp, #0x50            ; 022407DC 14a9
	adds     r2, r0, #0               ; 022407DE 021c
	bl       Sub_022409E0             ; 022407E0 00f0fef8
	add      r2, sp, #0x60            ; 022407E4 18aa
	movs     r1, #8                   ; 022407E6 0821
.loc_022407E8:
	ldrb     r0, [r2]                 ; 022407E8 1078
	adds     r2, r2, #1               ; 022407EA 521c
	strb     r0, [r5]                 ; 022407EC 2870
	adds     r5, r5, #1               ; 022407EE 6d1c
	subs     r1, r1, #1               ; 022407F0 491e
	bne      .loc_022407E8            ; 022407F2 f9d1
	ldr      r0, [sp, #0x14]          ; 022407F4 0598
	adds     r4, r4, #1               ; 022407F6 641c
	cmp      r4, r0                   ; 022407F8 8442
	ble      .loc_022406FE            ; 022407FA 80dd
.loc_022407FC:
	ldr      r0, [sp, #0x20]          ; 022407FC 0898
	adds     r0, r0, #1               ; 022407FE 401c
	str      r0, [sp, #0x20]          ; 02240800 0890
	cmp      r0, #6                   ; 02240802 0628
	bge      .loc_02240808            ; 02240804 00da
	b        .loc_022406D6            ; 02240806 66e7
.loc_02240808:
	add      r3, sp, #0x58            ; 02240808 16ab
	movs     r2, #8                   ; 0224080A 0822
.loc_0224080C:
	ldrb     r1, [r3]                 ; 0224080C 1978
	ldr      r0, [sp]                 ; 0224080E 0098
	adds     r3, r3, #1               ; 02240810 5b1c
	strb     r1, [r0]                 ; 02240812 0170
	adds     r0, r0, #1               ; 02240814 401c
	str      r0, [sp]                 ; 02240816 0090
	subs     r2, r2, #1               ; 02240818 521e
	bne      .loc_0224080C            ; 0224081A f7d1
	movs     r0, #1                   ; 0224081C 0120
	add      sp, #0x1a8               ; 0224081E 6ab0
	pop      {r3, r4, r5, r6, r7, pc} ; 02240820 f8bd
	.hword   0x46C0              ; 02240822
	.word    0xA6A6A6A6          ; 02240824


Sub_02240828::
; Contains a loop
; thumb at 0x02240828, 0x1B8 bytes
; calls: Sub_02240CE0, Sub_022409E0, Sub_0224122C
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 02240828 f8b5
	sub      sp, #0x1a8               ; 0224082A eab0
	str      r0, [sp]                 ; 0224082C 0090
	movs     r0, #1                   ; 0224082E 0120
	str      r0, [sp, #0x1c]          ; 02240830 0790
	ldr      r0, [pc, #0x1a8]         ; 02240832 6a48
	adds     r4, r2, #0               ; 02240834 141c
	adds     r5, r1, #0               ; 02240836 0d1c
	str      r0, [sp, #0x48]          ; 02240838 1290
	str      r0, [sp, #0x4c]          ; 0224083A 1390
	movs     r0, #7                   ; 0224083C 0720
	adds     r1, r4, #0               ; 0224083E 211c
	tst      r1, r0                   ; 02240840 0142
	bne      .loc_0224084A            ; 02240842 02d1
	ldr      r2, [sp, #0x1c0]         ; 02240844 709a
	tst      r0, r2                   ; 02240846 1042
	beq      .loc_02240850            ; 02240848 02d0
.loc_0224084A:
	add      sp, #0x1a8               ; 0224084A 6ab0
	movs     r0, #0                   ; 0224084C 0020
	pop      {r3, r4, r5, r6, r7, pc} ; 0224084E f8bd
.loc_02240850:
	subs     r0, r4, #1               ; 02240850 601e
	lsrs     r0, r0, #3               ; 02240852 c008
	str      r0, [sp, #0x14]          ; 02240854 0590
	cmp      r0, #2                   ; 02240856 0228
	bge      .loc_02240860            ; 02240858 02da
	add      sp, #0x1a8               ; 0224085A 6ab0
	movs     r0, #0                   ; 0224085C 0020
	pop      {r3, r4, r5, r6, r7, pc} ; 0224085E f8bd
.loc_02240860:
	add      r0, sp, #0x68            ; 02240860 1aa8
	adds     r1, r3, #0               ; 02240862 191c
	lsls     r2, r2, #3               ; 02240864 d200
	bl       Sub_02240CE0             ; 02240866 00f03bfa
	str      r0, [sp, #0x20]          ; 0224086A 0890
	add      r3, sp, #0x58            ; 0224086C 16ab
	adds     r2, r5, #0               ; 0224086E 2a1c
	movs     r1, #8                   ; 02240870 0821
.loc_02240872:
	ldrb     r0, [r2]                 ; 02240872 1078
	adds     r2, r2, #1               ; 02240874 521c
	strb     r0, [r3]                 ; 02240876 1870
	adds     r3, r3, #1               ; 02240878 5b1c
	subs     r1, r1, #1               ; 0224087A 491e
	bne      .loc_02240872            ; 0224087C f9d1
	adds     r5, #8                   ; 0224087E 0835
	ldr      r0, [sp]                 ; 02240880 0098
	adds     r1, r5, #0               ; 02240882 291c
	subs     r2, r4, #1               ; 02240884 621e
	blx      Memcpy_0201C5C0          ; 02240886 dbf59cee
	movs     r0, #5                   ; 0224088A 0520
	str      r0, [sp, #0x24]          ; 0224088C 0990
	ldr      r0, [sp, #0x14]          ; 0224088E 0598
	asrs     r0, r0, #0x1f            ; 02240890 c017
	str      r0, [sp, #0x18]          ; 02240892 0690
.loc_02240894:
	ldr      r4, [sp, #0x14]          ; 02240894 059c
	adds     r0, r4, #0               ; 02240896 201c
	cmp      r0, #0                   ; 02240898 0028
	bgt      .loc_0224089E            ; 0224089A 00dc
	b        .loc_022409B8            ; 0224089C 8ce0
.loc_0224089E:
	ldr      r2, [sp, #0x24]          ; 0224089E 099a
	ldr      r1, [sp, #0x18]          ; 022408A0 0699
	asrs     r3, r2, #0x1f            ; 022408A2 d317
	blx      Sub_02023F48             ; 022408A4 e3f550eb
	str      r0, [sp, #0xc]           ; 022408A8 0390
	movs     r0, #0                   ; 022408AA 0020
	str      r1, [sp, #8]             ; 022408AC 0291
	str      r0, [sp, #0x2c]          ; 022408AE 0b90
	movs     r0, #0                   ; 022408B0 0020
	movs     r1, #0                   ; 022408B2 0021
	str      r0, [sp, #0x34]          ; 022408B4 0d90
	adds     r0, r1, #0               ; 022408B6 081c
	orrs     r0, r1                   ; 022408B8 0843
	str      r0, [sp, #0x40]          ; 022408BA 1090
.loc_022408BC:
	ldr      r0, [sp, #0xc]           ; 022408BC 0398
	asrs     r1, r4, #0x1f            ; 022408BE e117
	adds     r5, r4, r0               ; 022408C0 2518
	ldr      r0, [sp, #8]             ; 022408C2 0298
	adcs     r1, r0                   ; 022408C4 4141
	movs     r0, #0xff                ; 022408C6 ff20
	lsls     r0, r0, #0x18            ; 022408C8 0006
	ands     r0, r1                   ; 022408CA 0840
	lsrs     r0, r0, #0x18            ; 022408CC 000e
	str      r0, [sp, #0x28]          ; 022408CE 0a90
	movs     r0, #0xff                ; 022408D0 ff20
	lsls     r0, r0, #0x10            ; 022408D2 0004
	ands     r0, r1                   ; 022408D4 0840
	lsrs     r0, r0, #8               ; 022408D6 000a
	str      r0, [sp, #0x30]          ; 022408D8 0c90
	movs     r0, #0xff                ; 022408DA ff20
	lsls     r0, r0, #8               ; 022408DC 0002
	adds     r2, r1, #0               ; 022408DE 0a1c
	ands     r2, r0                   ; 022408E0 0240
	movs     r0, #0                   ; 022408E2 0020
	adds     r3, r5, #0               ; 022408E4 2b1c
	ands     r3, r0                   ; 022408E6 0340
	lsls     r0, r2, #8               ; 022408E8 1002
	lsrs     r3, r3, #0x18            ; 022408EA 1b0e
	orrs     r3, r0                   ; 022408EC 0343
	lsrs     r0, r2, #0x18            ; 022408EE 100e
	str      r0, [sp, #0x38]          ; 022408F0 0e90
	movs     r0, #0xff                ; 022408F2 ff20
	movs     r2, #0                   ; 022408F4 0022
	ands     r0, r1                   ; 022408F6 0840
	ands     r2, r5                   ; 022408F8 2a40
	lsls     r6, r0, #0x18            ; 022408FA 0606
	lsrs     r2, r2, #8               ; 022408FC 120a
	str      r2, [sp, #0x44]          ; 022408FE 1192
	orrs     r2, r6                   ; 02240900 3243
	lsrs     r0, r0, #8               ; 02240902 000a
	str      r2, [sp, #0x44]          ; 02240904 1192
	str      r0, [sp, #0x3c]          ; 02240906 0f90
	movs     r0, #0                   ; 02240908 0020
	adds     r2, r1, #0               ; 0224090A 0a1c
	ands     r2, r0                   ; 0224090C 0240
	movs     r0, #0xff                ; 0224090E ff20
	lsls     r0, r0, #0x18            ; 02240910 0006
	ands     r0, r5                   ; 02240912 2840
	lsrs     r6, r0, #0x18            ; 02240914 060e
	lsls     r0, r0, #8               ; 02240916 0002
	mov      ip, r0                   ; 02240918 8446
	movs     r0, #0                   ; 0224091A 0020
	ands     r1, r0                   ; 0224091C 0140
	movs     r0, #0xff                ; 0224091E ff20
	lsls     r0, r0, #0x10            ; 02240920 0004
	lsls     r2, r2, #8               ; 02240922 1202
	ands     r0, r5                   ; 02240924 2840
	orrs     r2, r6                   ; 02240926 3243
	lsrs     r6, r0, #8               ; 02240928 060a
	lsls     r7, r0, #0x18            ; 0224092A 0706
	movs     r0, #0xff                ; 0224092C ff20
	lsls     r1, r1, #0x18            ; 0224092E 0906
	ands     r0, r5                   ; 02240930 2840
	orrs     r1, r6                   ; 02240932 3143
	lsls     r6, r0, #0x18            ; 02240934 0606
	movs     r0, #0xff                ; 02240936 ff20
	lsls     r0, r0, #8               ; 02240938 0002
	ands     r0, r5                   ; 0224093A 2840
	lsls     r0, r0, #8               ; 0224093C 0002
	orrs     r0, r6                   ; 0224093E 3043
	orrs     r1, r0                   ; 02240940 0143
	ldr      r0, [sp, #0x40]          ; 02240942 1098
	adds     r5, r7, #0               ; 02240944 3d1c
	orrs     r5, r0                   ; 02240946 0543
	mov      r0, ip                   ; 02240948 6046
	orrs     r1, r2                   ; 0224094A 1143
	adds     r2, r0, #0               ; 0224094C 021c
	ldr      r0, [sp, #0x3c]          ; 0224094E 0f98
	orrs     r2, r5                   ; 02240950 2a43
	orrs     r1, r0                   ; 02240952 0143
	ldr      r0, [sp, #0x44]          ; 02240954 1198
	orrs     r2, r0                   ; 02240956 0243
	ldr      r0, [sp, #0x38]          ; 02240958 0e98
	orrs     r2, r3                   ; 0224095A 1a43
	orrs     r1, r0                   ; 0224095C 0143
	ldr      r0, [sp, #0x34]          ; 0224095E 0d98
	orrs     r1, r0                   ; 02240960 0143
	ldr      r0, [sp, #0x30]          ; 02240962 0c98
	orrs     r2, r0                   ; 02240964 0243
	ldr      r0, [sp, #0x2c]          ; 02240966 0b98
	orrs     r1, r0                   ; 02240968 0143
	ldr      r0, [sp, #0x28]          ; 0224096A 0a98
	str      r1, [sp, #0x54]          ; 0224096C 1591
	orrs     r0, r2                   ; 0224096E 1043
	str      r0, [sp, #0x50]          ; 02240970 1490
	add      r0, sp, #0x58            ; 02240972 16a8
	add      r1, sp, #0x50            ; 02240974 14a9
	adds     r2, r0, #0               ; 02240976 021c
	bl       Sub_022409E0             ; 02240978 00f032f8
	subs     r0, r4, #1               ; 0224097C 601e
	lsls     r1, r0, #3               ; 0224097E c100
	ldr      r0, [sp]                 ; 02240980 0098
	add      r2, sp, #0x60            ; 02240982 18aa
	adds     r5, r0, r1               ; 02240984 4518
	adds     r3, r5, #0               ; 02240986 2b1c
	movs     r1, #8                   ; 02240988 0821
.loc_0224098A:
	ldrb     r0, [r3]                 ; 0224098A 1878
	adds     r3, r3, #1               ; 0224098C 5b1c
	strb     r0, [r2]                 ; 0224098E 1070
	adds     r2, r2, #1               ; 02240990 521c
	subs     r1, r1, #1               ; 02240992 491e
	bne      .loc_0224098A            ; 02240994 f9d1
	add      r2, sp, #0x58            ; 02240996 16aa
	ldr      r1, [sp, #0x20]          ; 02240998 0899
	add      r0, sp, #0x68            ; 0224099A 1aa8
	adds     r3, r2, #0               ; 0224099C 131c
	bl       Sub_0224122C             ; 0224099E 00f045fc
	add      r2, sp, #0x60            ; 022409A2 18aa
	movs     r1, #8                   ; 022409A4 0821
.loc_022409A6:
	ldrb     r0, [r2]                 ; 022409A6 1078
	adds     r2, r2, #1               ; 022409A8 521c
	strb     r0, [r5]                 ; 022409AA 2870
	adds     r5, r5, #1               ; 022409AC 6d1c
	subs     r1, r1, #1               ; 022409AE 491e
	bne      .loc_022409A6            ; 022409B0 f9d1
	subs     r4, r4, #1               ; 022409B2 641e
	cmp      r4, #0                   ; 022409B4 002c
	bgt      .loc_022408BC            ; 022409B6 81dc
.loc_022409B8:
	ldr      r0, [sp, #0x24]          ; 022409B8 0998
	subs     r0, r0, #1               ; 022409BA 401e
	str      r0, [sp, #0x24]          ; 022409BC 0990
	bmi      .loc_022409C2            ; 022409BE 00d4
	b        .loc_02240894            ; 022409C0 68e7
.loc_022409C2:
	add      r0, sp, #0x48            ; 022409C2 12a8
	add      r1, sp, #0x58            ; 022409C4 16a9
	movs     r2, #8                   ; 022409C6 0822
	blx      Strlen_0201C66C          ; 022409C8 dbf550ee
	cmp      r0, #0                   ; 022409CC 0028
	beq      .loc_022409D4            ; 022409CE 01d0
	movs     r0, #0                   ; 022409D0 0020
	str      r0, [sp, #0x1c]          ; 022409D2 0790
.loc_022409D4:
	ldr      r0, [sp, #0x1c]          ; 022409D4 0798
	add      sp, #0x1a8               ; 022409D6 6ab0
	pop      {r3, r4, r5, r6, r7, pc} ; 022409D8 f8bd
	.hword   0x46C0              ; 022409DA
	.word    0xA6A6A6A6          ; 022409DC


Sub_022409E0::
; Leaf function (calls nothing)
; thumb at 0x022409E0, 0x48 bytes
; called from 2 known site(s)
	.thumb
	push     {r3, r4}                 ; 022409E0 18b4
	ldrb     r4, [r0]                 ; 022409E2 0478
	ldrb     r3, [r1]                 ; 022409E4 0b78
	eors     r3, r4                   ; 022409E6 6340
	strb     r3, [r2]                 ; 022409E8 1370
	ldrb     r4, [r0, #1]             ; 022409EA 4478
	ldrb     r3, [r1, #1]             ; 022409EC 4b78
	eors     r3, r4                   ; 022409EE 6340
	strb     r3, [r2, #1]             ; 022409F0 5370
	ldrb     r4, [r0, #2]             ; 022409F2 8478
	ldrb     r3, [r1, #2]             ; 022409F4 8b78
	eors     r3, r4                   ; 022409F6 6340
	strb     r3, [r2, #2]             ; 022409F8 9370
	ldrb     r4, [r0, #3]             ; 022409FA c478
	ldrb     r3, [r1, #3]             ; 022409FC cb78
	eors     r3, r4                   ; 022409FE 6340
	strb     r3, [r2, #3]             ; 02240A00 d370
	ldrb     r4, [r0, #4]             ; 02240A02 0479
	ldrb     r3, [r1, #4]             ; 02240A04 0b79
	eors     r3, r4                   ; 02240A06 6340
	strb     r3, [r2, #4]             ; 02240A08 1371
	ldrb     r4, [r0, #5]             ; 02240A0A 4479
	ldrb     r3, [r1, #5]             ; 02240A0C 4b79
	eors     r3, r4                   ; 02240A0E 6340
	strb     r3, [r2, #5]             ; 02240A10 5371
	ldrb     r4, [r0, #6]             ; 02240A12 8479
	ldrb     r3, [r1, #6]             ; 02240A14 8b79
	eors     r3, r4                   ; 02240A16 6340
	strb     r3, [r2, #6]             ; 02240A18 9371
	ldrb     r3, [r0, #7]             ; 02240A1A c379
	ldrb     r0, [r1, #7]             ; 02240A1C c879
	eors     r0, r3                   ; 02240A1E 5840
	strb     r0, [r2, #7]             ; 02240A20 d071
	pop      {r3, r4}                 ; 02240A22 18bc
	bx       lr                       ; 02240A24 7047
	.hword   0x0000              ; 02240A26


Sub_02240A28::
; Leaf function (calls nothing)
; Contains a loop
; thumb at 0x02240A28, 0x2B8 bytes
; called from 2 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 02240A28 f8b5
	sub      sp, #0x18                ; 02240A2A 86b0
	adds     r3, r1, #0               ; 02240A2C 0b1c
	adds     r1, r2, #0               ; 02240A2E 111c
	movs     r2, #0                   ; 02240A30 0022
	str      r2, [sp]                 ; 02240A32 0092
	ldrb     r2, [r3, #2]             ; 02240A34 9a78
	ldrb     r6, [r3, #1]             ; 02240A36 5e78
	ldrb     r5, [r3, #3]             ; 02240A38 dd78
	lsls     r4, r2, #8               ; 02240A3A 1402
	ldrb     r2, [r3]                 ; 02240A3C 1a78
	lsls     r6, r6, #0x10            ; 02240A3E 3604
	lsls     r2, r2, #0x18            ; 02240A40 1206
	eors     r2, r6                   ; 02240A42 7240
	eors     r2, r4                   ; 02240A44 6240
	eors     r2, r5                   ; 02240A46 6a40
	str      r2, [r0]                 ; 02240A48 0260
	ldrb     r2, [r3, #6]             ; 02240A4A 9a79
	ldrb     r6, [r3, #5]             ; 02240A4C 5e79
	ldrb     r5, [r3, #7]             ; 02240A4E dd79
	lsls     r4, r2, #8               ; 02240A50 1402
	ldrb     r2, [r3, #4]             ; 02240A52 1a79
	lsls     r6, r6, #0x10            ; 02240A54 3604
	lsls     r2, r2, #0x18            ; 02240A56 1206
	eors     r2, r6                   ; 02240A58 7240
	eors     r2, r4                   ; 02240A5A 6240
	eors     r2, r5                   ; 02240A5C 6a40
	str      r2, [r0, #4]             ; 02240A5E 4260
	ldrb     r2, [r3, #0xa]           ; 02240A60 9a7a
	ldrb     r6, [r3, #9]             ; 02240A62 5e7a
	ldrb     r5, [r3, #0xb]           ; 02240A64 dd7a
	lsls     r4, r2, #8               ; 02240A66 1402
	ldrb     r2, [r3, #8]             ; 02240A68 1a7a
	lsls     r6, r6, #0x10            ; 02240A6A 3604
	lsls     r2, r2, #0x18            ; 02240A6C 1206
	eors     r2, r6                   ; 02240A6E 7240
	eors     r2, r4                   ; 02240A70 6240
	eors     r2, r5                   ; 02240A72 6a40
	str      r2, [r0, #8]             ; 02240A74 8260
	ldrb     r2, [r3, #0xe]           ; 02240A76 9a7b
	ldrb     r6, [r3, #0xd]           ; 02240A78 5e7b
	ldrb     r5, [r3, #0xf]           ; 02240A7A dd7b
	lsls     r4, r2, #8               ; 02240A7C 1402
	ldrb     r2, [r3, #0xc]           ; 02240A7E 1a7b
	lsls     r6, r6, #0x10            ; 02240A80 3604
	lsls     r2, r2, #0x18            ; 02240A82 1206
	eors     r2, r6                   ; 02240A84 7240
	eors     r2, r4                   ; 02240A86 6240
	eors     r2, r5                   ; 02240A88 6a40
	str      r2, [r0, #0xc]           ; 02240A8A c260
	cmp      r1, #0x80                ; 02240A8C 8029
	bne      .loc_02240B0C            ; 02240A8E 3dd1
	; ptr 0x0225D1EC
	ldr      r5, [pc, #0x244]         ; 02240A90 914d
	; ptr 0x0225EE14
	ldr      r2, [pc, #0x248]         ; 02240A92 924a
.loc_02240A94:
	ldr      r4, [r0, #0xc]           ; 02240A94 c468
	ldr      r3, [r5]                 ; 02240A96 2b68
	lsrs     r1, r4, #0x18            ; 02240A98 210e
	lsls     r1, r1, #2               ; 02240A9A 8900
	ldr      r1, [r2, r1]             ; 02240A9C 5158
	adds     r5, r5, #4               ; 02240A9E 2d1d
	lsls     r1, r1, #0x18            ; 02240AA0 0906
	lsrs     r1, r1, #0x18            ; 02240AA2 090e
	str      r1, [sp, #8]             ; 02240AA4 0291
	lsls     r1, r4, #0x18            ; 02240AA6 2106
	lsrs     r1, r1, #0x16            ; 02240AA8 890d
	ldr      r6, [r2, r1]             ; 02240AAA 5658
	movs     r1, #0xff                ; 02240AAC ff21
	lsls     r1, r1, #8               ; 02240AAE 0902
	adds     r7, r6, #0               ; 02240AB0 371c
	ands     r7, r1                   ; 02240AB2 0f40
	ldr      r1, [r0]                 ; 02240AB4 0168
	str      r1, [sp, #4]             ; 02240AB6 0191
	lsrs     r1, r4, #0x10            ; 02240AB8 210c
	lsls     r1, r1, #0x18            ; 02240ABA 0906
	lsrs     r1, r1, #0x16            ; 02240ABC 890d
	ldr      r6, [r2, r1]             ; 02240ABE 5658
	movs     r1, #0xff                ; 02240AC0 ff21
	lsls     r1, r1, #0x18            ; 02240AC2 0906
	lsrs     r4, r4, #8               ; 02240AC4 240a
	ands     r6, r1                   ; 02240AC6 0e40
	ldr      r1, [sp, #4]             ; 02240AC8 0199
	lsls     r4, r4, #0x18            ; 02240ACA 2406
	lsrs     r4, r4, #0x16            ; 02240ACC a40d
	eors     r1, r6                   ; 02240ACE 7140
	ldr      r6, [r2, r4]             ; 02240AD0 1659
	movs     r4, #0xff                ; 02240AD2 ff24
	lsls     r4, r4, #0x10            ; 02240AD4 2404
	ands     r4, r6                   ; 02240AD6 3440
	eors     r1, r4                   ; 02240AD8 6140
	adds     r4, r7, #0               ; 02240ADA 3c1c
	eors     r4, r1                   ; 02240ADC 4c40
	ldr      r1, [sp, #8]             ; 02240ADE 0299
	eors     r1, r4                   ; 02240AE0 6140
	eors     r3, r1                   ; 02240AE2 4b40
	str      r3, [r0, #0x10]          ; 02240AE4 0361
	ldr      r1, [r0, #4]             ; 02240AE6 4168
	eors     r3, r1                   ; 02240AE8 4b40
	str      r3, [r0, #0x14]          ; 02240AEA 4361
	ldr      r1, [r0, #8]             ; 02240AEC 8168
	eors     r3, r1                   ; 02240AEE 4b40
	str      r3, [r0, #0x18]          ; 02240AF0 8361
	ldr      r1, [r0, #0xc]           ; 02240AF2 c168
	eors     r1, r3                   ; 02240AF4 5940
	str      r1, [r0, #0x1c]          ; 02240AF6 c161
	ldr      r1, [sp]                 ; 02240AF8 0099
	adds     r1, r1, #1               ; 02240AFA 491c
	str      r1, [sp]                 ; 02240AFC 0091
	cmp      r1, #0xa                 ; 02240AFE 0a29
	blt      .loc_02240B08            ; 02240B00 02db
	add      sp, #0x18                ; 02240B02 06b0
	movs     r0, #0xa                 ; 02240B04 0a20
	pop      {r3, r4, r5, r6, r7, pc} ; 02240B06 f8bd
.loc_02240B08:
	adds     r0, #0x10                ; 02240B08 1030
	b        .loc_02240A94            ; 02240B0A c3e7
.loc_02240B0C:
	ldrb     r2, [r3, #0x12]          ; 02240B0C 9a7c
	ldrb     r6, [r3, #0x11]          ; 02240B0E 5e7c
	ldrb     r5, [r3, #0x13]          ; 02240B10 dd7c
	lsls     r4, r2, #8               ; 02240B12 1402
	ldrb     r2, [r3, #0x10]          ; 02240B14 1a7c
	lsls     r6, r6, #0x10            ; 02240B16 3604
	lsls     r2, r2, #0x18            ; 02240B18 1206
	eors     r2, r6                   ; 02240B1A 7240
	eors     r2, r4                   ; 02240B1C 6240
	eors     r2, r5                   ; 02240B1E 6a40
	str      r2, [r0, #0x10]          ; 02240B20 0261
	ldrb     r2, [r3, #0x16]          ; 02240B22 9a7d
	ldrb     r6, [r3, #0x15]          ; 02240B24 5e7d
	ldrb     r5, [r3, #0x17]          ; 02240B26 dd7d
	lsls     r4, r2, #8               ; 02240B28 1402
	ldrb     r2, [r3, #0x14]          ; 02240B2A 1a7d
	lsls     r6, r6, #0x10            ; 02240B2C 3604
	lsls     r2, r2, #0x18            ; 02240B2E 1206
	eors     r2, r6                   ; 02240B30 7240
	eors     r2, r4                   ; 02240B32 6240
	eors     r2, r5                   ; 02240B34 6a40
	str      r2, [r0, #0x14]          ; 02240B36 4261
	cmp      r1, #0xc0                ; 02240B38 c029
	bne      .loc_02240BC8            ; 02240B3A 45d1
	; ptr 0x0225D1EC
	ldr      r5, [pc, #0x198]         ; 02240B3C 664d
	; ptr 0x0225EE14
	ldr      r3, [pc, #0x19c]         ; 02240B3E 674b
.loc_02240B40:
	ldr      r4, [r0, #0x14]          ; 02240B40 4469
	ldr      r6, [r5]                 ; 02240B42 2e68
	lsrs     r1, r4, #0x18            ; 02240B44 210e
	lsls     r1, r1, #2               ; 02240B46 8900
	ldr      r1, [r3, r1]             ; 02240B48 5958
	adds     r5, r5, #4               ; 02240B4A 2d1d
	lsls     r1, r1, #0x18            ; 02240B4C 0906
	lsrs     r1, r1, #0x18            ; 02240B4E 090e
	str      r1, [sp, #0xc]           ; 02240B50 0391
	lsls     r1, r4, #0x18            ; 02240B52 2106
	lsrs     r1, r1, #0x16            ; 02240B54 890d
	ldr      r2, [r3, r1]             ; 02240B56 5a58
	movs     r1, #0xff                ; 02240B58 ff21
	lsls     r1, r1, #8               ; 02240B5A 0902
	adds     r7, r2, #0               ; 02240B5C 171c
	ands     r7, r1                   ; 02240B5E 0f40
	ldr      r1, [r0]                 ; 02240B60 0168
	mov      lr, r1                   ; 02240B62 8e46
	lsrs     r1, r4, #0x10            ; 02240B64 210c
	lsls     r1, r1, #0x18            ; 02240B66 0906
	lsrs     r1, r1, #0x16            ; 02240B68 890d
	ldr      r2, [r3, r1]             ; 02240B6A 5a58
	movs     r1, #0xff                ; 02240B6C ff21
	lsls     r1, r1, #0x18            ; 02240B6E 0906
	ands     r1, r2                   ; 02240B70 1140
	mov      r2, lr                   ; 02240B72 7246
	eors     r1, r2                   ; 02240B74 5140
	lsrs     r2, r4, #8               ; 02240B76 220a
	lsls     r2, r2, #0x18            ; 02240B78 1206
	lsrs     r2, r2, #0x16            ; 02240B7A 920d
	ldr      r4, [r3, r2]             ; 02240B7C 9c58
	movs     r2, #0xff                ; 02240B7E ff22
	lsls     r2, r2, #0x10            ; 02240B80 1204
	ands     r2, r4                   ; 02240B82 2240
	eors     r1, r2                   ; 02240B84 5140
	adds     r2, r7, #0               ; 02240B86 3a1c
	eors     r2, r1                   ; 02240B88 4a40
	ldr      r1, [sp, #0xc]           ; 02240B8A 0399
	eors     r1, r2                   ; 02240B8C 5140
	adds     r2, r6, #0               ; 02240B8E 321c
	eors     r2, r1                   ; 02240B90 4a40
	str      r2, [r0, #0x18]          ; 02240B92 8261
	ldr      r1, [r0, #4]             ; 02240B94 4168
	eors     r2, r1                   ; 02240B96 4a40
	str      r2, [r0, #0x1c]          ; 02240B98 c261
	ldr      r1, [r0, #8]             ; 02240B9A 8168
	eors     r2, r1                   ; 02240B9C 4a40
	str      r2, [r0, #0x20]          ; 02240B9E 0262
	ldr      r1, [r0, #0xc]           ; 02240BA0 c168
	eors     r1, r2                   ; 02240BA2 5140
	str      r1, [r0, #0x24]          ; 02240BA4 4162
	ldr      r1, [sp]                 ; 02240BA6 0099
	adds     r1, r1, #1               ; 02240BA8 491c
	str      r1, [sp]                 ; 02240BAA 0091
	cmp      r1, #8                   ; 02240BAC 0829
	blt      .loc_02240BB6            ; 02240BAE 02db
	add      sp, #0x18                ; 02240BB0 06b0
	movs     r0, #0xc                 ; 02240BB2 0c20
	pop      {r3, r4, r5, r6, r7, pc} ; 02240BB4 f8bd
.loc_02240BB6:
	ldr      r2, [r0, #0x10]          ; 02240BB6 0269
	ldr      r1, [r0, #0x24]          ; 02240BB8 416a
	eors     r2, r1                   ; 02240BBA 4a40
	str      r2, [r0, #0x28]          ; 02240BBC 8262
	ldr      r1, [r0, #0x14]          ; 02240BBE 4169
	eors     r1, r2                   ; 02240BC0 5140
	str      r1, [r0, #0x2c]          ; 02240BC2 c162
	adds     r0, #0x18                ; 02240BC4 1830
	b        .loc_02240B40            ; 02240BC6 bbe7
.loc_02240BC8:
	ldrb     r2, [r3, #0x1a]          ; 02240BC8 9a7e
	ldrb     r6, [r3, #0x19]          ; 02240BCA 5e7e
	ldrb     r5, [r3, #0x1b]          ; 02240BCC dd7e
	lsls     r4, r2, #8               ; 02240BCE 1402
	ldrb     r2, [r3, #0x18]          ; 02240BD0 1a7e
	lsls     r6, r6, #0x10            ; 02240BD2 3604
	lsls     r2, r2, #0x18            ; 02240BD4 1206
	eors     r2, r6                   ; 02240BD6 7240
	eors     r2, r4                   ; 02240BD8 6240
	eors     r2, r5                   ; 02240BDA 6a40
	str      r2, [r0, #0x18]          ; 02240BDC 8261
	ldrb     r2, [r3, #0x1e]          ; 02240BDE 9a7f
	ldrb     r5, [r3, #0x1f]          ; 02240BE0 dd7f
	lsls     r4, r2, #8               ; 02240BE2 1402
	ldrb     r2, [r3, #0x1c]          ; 02240BE4 1a7f
	ldrb     r3, [r3, #0x1d]          ; 02240BE6 5b7f
	lsls     r2, r2, #0x18            ; 02240BE8 1206
	lsls     r3, r3, #0x10            ; 02240BEA 1b04
	eors     r2, r3                   ; 02240BEC 5a40
	eors     r2, r4                   ; 02240BEE 6240
	eors     r2, r5                   ; 02240BF0 6a40
	str      r2, [r0, #0x1c]          ; 02240BF2 c261
	movs     r2, #1                   ; 02240BF4 0122
	lsls     r2, r2, #8               ; 02240BF6 1202
	cmp      r1, r2                   ; 02240BF8 9142
	bne      .loc_02240CD2            ; 02240BFA 6ad1
	; ptr 0x0225D1EC
	ldr      r5, [pc, #0xd8]          ; 02240BFC 364d
	; ptr 0x0225EE14
	ldr      r3, [pc, #0xdc]          ; 02240BFE 374b
.loc_02240C00:
	ldr      r4, [r0, #0x1c]          ; 02240C00 c469
	ldr      r6, [r5]                 ; 02240C02 2e68
	lsrs     r1, r4, #0x18            ; 02240C04 210e
	lsls     r1, r1, #2               ; 02240C06 8900
	ldr      r1, [r3, r1]             ; 02240C08 5958
	adds     r5, r5, #4               ; 02240C0A 2d1d
	lsls     r1, r1, #0x18            ; 02240C0C 0906
	lsrs     r1, r1, #0x18            ; 02240C0E 090e
	str      r1, [sp, #0x10]          ; 02240C10 0491
	lsls     r1, r4, #0x18            ; 02240C12 2106
	lsrs     r1, r1, #0x16            ; 02240C14 890d
	ldr      r2, [r3, r1]             ; 02240C16 5a58
	movs     r1, #0xff                ; 02240C18 ff21
	lsls     r1, r1, #8               ; 02240C1A 0902
	adds     r7, r2, #0               ; 02240C1C 171c
	ands     r7, r1                   ; 02240C1E 0f40
	ldr      r1, [r0]                 ; 02240C20 0168
	mov      ip, r1                   ; 02240C22 8c46
	lsrs     r1, r4, #0x10            ; 02240C24 210c
	lsls     r1, r1, #0x18            ; 02240C26 0906
	lsrs     r1, r1, #0x16            ; 02240C28 890d
	ldr      r2, [r3, r1]             ; 02240C2A 5a58
	movs     r1, #0xff                ; 02240C2C ff21
	lsls     r1, r1, #0x18            ; 02240C2E 0906
	ands     r1, r2                   ; 02240C30 1140
	mov      r2, ip                   ; 02240C32 6246
	eors     r1, r2                   ; 02240C34 5140
	lsrs     r2, r4, #8               ; 02240C36 220a
	lsls     r2, r2, #0x18            ; 02240C38 1206
	lsrs     r2, r2, #0x16            ; 02240C3A 920d
	ldr      r4, [r3, r2]             ; 02240C3C 9c58
	movs     r2, #0xff                ; 02240C3E ff22
	lsls     r2, r2, #0x10            ; 02240C40 1204
	ands     r2, r4                   ; 02240C42 2240
	eors     r1, r2                   ; 02240C44 5140
	adds     r2, r7, #0               ; 02240C46 3a1c
	eors     r2, r1                   ; 02240C48 4a40
	ldr      r1, [sp, #0x10]          ; 02240C4A 0499
	eors     r1, r2                   ; 02240C4C 5140
	adds     r2, r6, #0               ; 02240C4E 321c
	eors     r2, r1                   ; 02240C50 4a40
	str      r2, [r0, #0x20]          ; 02240C52 0262
	ldr      r1, [r0, #4]             ; 02240C54 4168
	eors     r2, r1                   ; 02240C56 4a40
	str      r2, [r0, #0x24]          ; 02240C58 4262
	ldr      r1, [r0, #8]             ; 02240C5A 8168
	eors     r2, r1                   ; 02240C5C 4a40
	str      r2, [r0, #0x28]          ; 02240C5E 8262
	ldr      r1, [r0, #0xc]           ; 02240C60 c168
	eors     r1, r2                   ; 02240C62 5140
	str      r1, [r0, #0x2c]          ; 02240C64 c162
	ldr      r1, [sp]                 ; 02240C66 0099
	adds     r1, r1, #1               ; 02240C68 491c
	str      r1, [sp]                 ; 02240C6A 0091
	cmp      r1, #7                   ; 02240C6C 0729
	blt      .loc_02240C76            ; 02240C6E 02db
	add      sp, #0x18                ; 02240C70 06b0
	movs     r0, #0xe                 ; 02240C72 0e20
	pop      {r3, r4, r5, r6, r7, pc} ; 02240C74 f8bd
.loc_02240C76:
	ldr      r6, [r0, #0x2c]          ; 02240C76 c66a
	ldr      r7, [r0, #0x10]          ; 02240C78 0769
	lsls     r1, r6, #0x18            ; 02240C7A 3106
	lsrs     r1, r1, #0x16            ; 02240C7C 890d
	ldr      r1, [r3, r1]             ; 02240C7E 5958
	lsls     r1, r1, #0x18            ; 02240C80 0906
	lsrs     r4, r1, #0x18            ; 02240C82 0c0e
	lsrs     r1, r6, #8               ; 02240C84 310a
	lsls     r1, r1, #0x18            ; 02240C86 0906
	lsrs     r1, r1, #0x16            ; 02240C88 890d
	ldr      r2, [r3, r1]             ; 02240C8A 5a58
	movs     r1, #0xff                ; 02240C8C ff21
	lsls     r1, r1, #8               ; 02240C8E 0902
	ands     r1, r2                   ; 02240C90 1140
	str      r1, [sp, #0x14]          ; 02240C92 0591
	lsrs     r1, r6, #0x18            ; 02240C94 310e
	lsls     r1, r1, #2               ; 02240C96 8900
	ldr      r2, [r3, r1]             ; 02240C98 5a58
	movs     r1, #0xff                ; 02240C9A ff21
	lsls     r1, r1, #0x18            ; 02240C9C 0906
	ands     r1, r2                   ; 02240C9E 1140
	lsrs     r2, r6, #0x10            ; 02240CA0 320c
	lsls     r2, r2, #0x18            ; 02240CA2 1206
	lsrs     r2, r2, #0x16            ; 02240CA4 920d
	ldr      r6, [r3, r2]             ; 02240CA6 9e58
	movs     r2, #0xff                ; 02240CA8 ff22
	lsls     r2, r2, #0x10            ; 02240CAA 1204
	eors     r1, r7                   ; 02240CAC 7940
	ands     r2, r6                   ; 02240CAE 3240
	eors     r2, r1                   ; 02240CB0 4a40
	ldr      r1, [sp, #0x14]          ; 02240CB2 0599
	eors     r1, r2                   ; 02240CB4 5140
	adds     r2, r4, #0               ; 02240CB6 221c
	eors     r2, r1                   ; 02240CB8 4a40
	str      r2, [r0, #0x30]          ; 02240CBA 0263
	ldr      r1, [r0, #0x14]          ; 02240CBC 4169
	eors     r2, r1                   ; 02240CBE 4a40
	str      r2, [r0, #0x34]          ; 02240CC0 4263
	ldr      r1, [r0, #0x18]          ; 02240CC2 8169
	eors     r2, r1                   ; 02240CC4 4a40
	str      r2, [r0, #0x38]          ; 02240CC6 8263
	ldr      r1, [r0, #0x1c]          ; 02240CC8 c169
	eors     r1, r2                   ; 02240CCA 5140
	str      r1, [r0, #0x3c]          ; 02240CCC c163
	adds     r0, #0x20                ; 02240CCE 2030
	b        .loc_02240C00            ; 02240CD0 96e7
.loc_02240CD2:
	ldr      r0, [sp]                 ; 02240CD2 0098
	add      sp, #0x18                ; 02240CD4 06b0
	pop      {r3, r4, r5, r6, r7, pc} ; 02240CD6 f8bd
	.word    0x0225D1EC          ; 02240CD8
	.word    0x0225EE14          ; 02240CDC


Sub_02240CE0::
; Contains a loop
; thumb at 0x02240CE0, 0x190 bytes
; calls: Sub_02240A28
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 02240CE0 f8b5
	adds     r4, r0, #0               ; 02240CE2 041c
	bl       Sub_02240A28             ; 02240CE4 fff7a0fe
	mov      ip, r0                   ; 02240CE8 8446
	mov      r1, ip                   ; 02240CEA 6146
	lsls     r6, r1, #2               ; 02240CEC 8e00
	movs     r0, #0                   ; 02240CEE 0020
	cmp      r6, #0                   ; 02240CF0 002e
	ble      .loc_02240D26            ; 02240CF2 18dd
	lsls     r2, r6, #2               ; 02240CF4 b200
	adds     r1, r4, #0               ; 02240CF6 211c
	adds     r2, r4, r2               ; 02240CF8 a218
.loc_02240CFA:
	ldr      r5, [r1]                 ; 02240CFA 0d68
	ldr      r3, [r2]                 ; 02240CFC 1368
	adds     r0, r0, #4               ; 02240CFE 001d
	str      r3, [r1]                 ; 02240D00 0b60
	str      r5, [r2]                 ; 02240D02 1560
	ldr      r5, [r1, #4]             ; 02240D04 4d68
	ldr      r3, [r2, #4]             ; 02240D06 5368
	subs     r6, r6, #4               ; 02240D08 361f
	str      r3, [r1, #4]             ; 02240D0A 4b60
	str      r5, [r2, #4]             ; 02240D0C 5560
	ldr      r5, [r1, #8]             ; 02240D0E 8d68
	ldr      r3, [r2, #8]             ; 02240D10 9368
	str      r3, [r1, #8]             ; 02240D12 8b60
	str      r5, [r2, #8]             ; 02240D14 9560
	ldr      r5, [r1, #0xc]           ; 02240D16 cd68
	ldr      r3, [r2, #0xc]           ; 02240D18 d368
	str      r3, [r1, #0xc]           ; 02240D1A cb60
	str      r5, [r2, #0xc]           ; 02240D1C d560
	adds     r1, #0x10                ; 02240D1E 1031
	subs     r2, #0x10                ; 02240D20 103a
	cmp      r0, r6                   ; 02240D22 b042
	blt      .loc_02240CFA            ; 02240D24 e9db
.loc_02240D26:
	movs     r0, #1                   ; 02240D26 0120
	str      r0, [sp]                 ; 02240D28 0090
	mov      r0, ip                   ; 02240D2A 6046
	cmp      r0, #1                   ; 02240D2C 0128
	bgt      .loc_02240D32            ; 02240D2E 00dc
	b        .loc_02240E56            ; 02240D30 91e0
.loc_02240D32:
	; ptr 0x0225EE14
	ldr      r2, [pc, #0x128]         ; 02240D32 4a4a
	; ptr 0x0225D614
	ldr      r7, [pc, #0x128]         ; 02240D34 4a4f
.loc_02240D36:
	adds     r4, #0x10                ; 02240D36 1034
	ldr      r3, [r4]                 ; 02240D38 2368
	lsls     r0, r3, #0x18            ; 02240D3A 1806
	lsrs     r0, r0, #0x16            ; 02240D3C 800d
	ldr      r0, [r2, r0]             ; 02240D3E 1058
	lsls     r0, r0, #0x18            ; 02240D40 0006
	lsrs     r0, r0, #0x16            ; 02240D42 800d
	ldr      r1, [r7, r0]             ; 02240D44 3958
	lsrs     r0, r3, #8               ; 02240D46 180a
	lsls     r0, r0, #0x18            ; 02240D48 0006
	lsrs     r0, r0, #0x16            ; 02240D4A 800d
	ldr      r0, [r2, r0]             ; 02240D4C 1058
	lsls     r0, r0, #0x18            ; 02240D4E 0006
	lsrs     r5, r0, #0x16            ; 02240D50 850d
	; ptr 0x0225D214
	ldr      r0, [pc, #0x110]         ; 02240D52 4448
	ldr      r6, [r0, r5]             ; 02240D54 4659
	lsrs     r0, r3, #0x18            ; 02240D56 180e
	lsls     r0, r0, #2               ; 02240D58 8000
	lsrs     r3, r3, #0x10            ; 02240D5A 1b0c
	ldr      r0, [r2, r0]             ; 02240D5C 1058
	lsls     r3, r3, #0x18            ; 02240D5E 1b06
	lsrs     r3, r3, #0x16            ; 02240D60 9b0d
	lsls     r0, r0, #0x18            ; 02240D62 0006
	ldr      r3, [r2, r3]             ; 02240D64 d358
	lsrs     r5, r0, #0x16            ; 02240D66 850d
	; ptr 0x0225F214
	ldr      r0, [pc, #0xfc]          ; 02240D68 3f48
	lsls     r3, r3, #0x18            ; 02240D6A 1b06
	ldr      r0, [r0, r5]             ; 02240D6C 4059
	lsrs     r5, r3, #0x16            ; 02240D6E 9d0d
	; ptr 0x0225F614
	ldr      r3, [pc, #0xf8]          ; 02240D70 3e4b
	ldr      r3, [r3, r5]             ; 02240D72 5b59
	eors     r0, r3                   ; 02240D74 5840
	eors     r0, r6                   ; 02240D76 7040
	eors     r0, r1                   ; 02240D78 4840
	str      r0, [r4]                 ; 02240D7A 2060
	ldr      r3, [r4, #4]             ; 02240D7C 6368
	lsls     r0, r3, #0x18            ; 02240D7E 1806
	lsrs     r0, r0, #0x16            ; 02240D80 800d
	ldr      r0, [r2, r0]             ; 02240D82 1058
	lsls     r0, r0, #0x18            ; 02240D84 0006
	lsrs     r0, r0, #0x16            ; 02240D86 800d
	ldr      r1, [r7, r0]             ; 02240D88 3958
	lsrs     r0, r3, #8               ; 02240D8A 180a
	lsls     r0, r0, #0x18            ; 02240D8C 0006
	lsrs     r0, r0, #0x16            ; 02240D8E 800d
	ldr      r0, [r2, r0]             ; 02240D90 1058
	lsls     r0, r0, #0x18            ; 02240D92 0006
	lsrs     r5, r0, #0x16            ; 02240D94 850d
	; ptr 0x0225D214
	ldr      r0, [pc, #0xcc]          ; 02240D96 3348
	ldr      r6, [r0, r5]             ; 02240D98 4659
	lsrs     r0, r3, #0x18            ; 02240D9A 180e
	lsls     r0, r0, #2               ; 02240D9C 8000
	lsrs     r3, r3, #0x10            ; 02240D9E 1b0c
	ldr      r0, [r2, r0]             ; 02240DA0 1058
	lsls     r3, r3, #0x18            ; 02240DA2 1b06
	lsrs     r3, r3, #0x16            ; 02240DA4 9b0d
	lsls     r0, r0, #0x18            ; 02240DA6 0006
	ldr      r3, [r2, r3]             ; 02240DA8 d358
	lsrs     r5, r0, #0x16            ; 02240DAA 850d
	; ptr 0x0225F214
	ldr      r0, [pc, #0xb8]          ; 02240DAC 2e48
	lsls     r3, r3, #0x18            ; 02240DAE 1b06
	ldr      r0, [r0, r5]             ; 02240DB0 4059
	lsrs     r5, r3, #0x16            ; 02240DB2 9d0d
	; ptr 0x0225F614
	ldr      r3, [pc, #0xb4]          ; 02240DB4 2d4b
	ldr      r3, [r3, r5]             ; 02240DB6 5b59
	eors     r0, r3                   ; 02240DB8 5840
	eors     r0, r6                   ; 02240DBA 7040
	eors     r0, r1                   ; 02240DBC 4840
	str      r0, [r4, #4]             ; 02240DBE 6060
	ldr      r3, [r4, #8]             ; 02240DC0 a368
	lsls     r0, r3, #0x18            ; 02240DC2 1806
	lsrs     r0, r0, #0x16            ; 02240DC4 800d
	ldr      r0, [r2, r0]             ; 02240DC6 1058
	lsls     r0, r0, #0x18            ; 02240DC8 0006
	lsrs     r0, r0, #0x16            ; 02240DCA 800d
	ldr      r1, [r7, r0]             ; 02240DCC 3958
	lsrs     r0, r3, #8               ; 02240DCE 180a
	lsls     r0, r0, #0x18            ; 02240DD0 0006
	lsrs     r0, r0, #0x16            ; 02240DD2 800d
	ldr      r0, [r2, r0]             ; 02240DD4 1058
	lsls     r0, r0, #0x18            ; 02240DD6 0006
	lsrs     r5, r0, #0x16            ; 02240DD8 850d
	; ptr 0x0225D214
	ldr      r0, [pc, #0x88]          ; 02240DDA 2248
	ldr      r6, [r0, r5]             ; 02240DDC 4659
	lsrs     r0, r3, #0x18            ; 02240DDE 180e
	lsls     r0, r0, #2               ; 02240DE0 8000
	lsrs     r3, r3, #0x10            ; 02240DE2 1b0c
	ldr      r0, [r2, r0]             ; 02240DE4 1058
	lsls     r3, r3, #0x18            ; 02240DE6 1b06
	lsrs     r3, r3, #0x16            ; 02240DE8 9b0d
	lsls     r0, r0, #0x18            ; 02240DEA 0006
	ldr      r3, [r2, r3]             ; 02240DEC d358
	lsrs     r5, r0, #0x16            ; 02240DEE 850d
	; ptr 0x0225F214
	ldr      r0, [pc, #0x74]          ; 02240DF0 1d48
	lsls     r3, r3, #0x18            ; 02240DF2 1b06
	ldr      r0, [r0, r5]             ; 02240DF4 4059
	lsrs     r5, r3, #0x16            ; 02240DF6 9d0d
	; ptr 0x0225F614
	ldr      r3, [pc, #0x70]          ; 02240DF8 1c4b
	ldr      r3, [r3, r5]             ; 02240DFA 5b59
	eors     r0, r3                   ; 02240DFC 5840
	eors     r0, r6                   ; 02240DFE 7040
	eors     r0, r1                   ; 02240E00 4840
	str      r0, [r4, #8]             ; 02240E02 a060
	ldr      r3, [r4, #0xc]           ; 02240E04 e368
	lsls     r0, r3, #0x18            ; 02240E06 1806
	lsrs     r0, r0, #0x16            ; 02240E08 800d
	ldr      r0, [r2, r0]             ; 02240E0A 1058
	lsls     r0, r0, #0x18            ; 02240E0C 0006
	lsrs     r0, r0, #0x16            ; 02240E0E 800d
	ldr      r1, [r7, r0]             ; 02240E10 3958
	lsrs     r0, r3, #8               ; 02240E12 180a
	lsls     r0, r0, #0x18            ; 02240E14 0006
	lsrs     r0, r0, #0x16            ; 02240E16 800d
	ldr      r0, [r2, r0]             ; 02240E18 1058
	lsls     r0, r0, #0x18            ; 02240E1A 0006
	lsrs     r5, r0, #0x16            ; 02240E1C 850d
	; ptr 0x0225D214
	ldr      r0, [pc, #0x44]          ; 02240E1E 1148
	ldr      r6, [r0, r5]             ; 02240E20 4659
	lsrs     r0, r3, #0x18            ; 02240E22 180e
	lsls     r0, r0, #2               ; 02240E24 8000
	lsrs     r3, r3, #0x10            ; 02240E26 1b0c
	ldr      r0, [r2, r0]             ; 02240E28 1058
	lsls     r3, r3, #0x18            ; 02240E2A 1b06
	lsrs     r3, r3, #0x16            ; 02240E2C 9b0d
	lsls     r0, r0, #0x18            ; 02240E2E 0006
	ldr      r3, [r2, r3]             ; 02240E30 d358
	lsrs     r5, r0, #0x16            ; 02240E32 850d
	; ptr 0x0225F214
	ldr      r0, [pc, #0x30]          ; 02240E34 0c48
	lsls     r3, r3, #0x18            ; 02240E36 1b06
	ldr      r0, [r0, r5]             ; 02240E38 4059
	lsrs     r5, r3, #0x16            ; 02240E3A 9d0d
	; ptr 0x0225F614
	ldr      r3, [pc, #0x2c]          ; 02240E3C 0b4b
	ldr      r3, [r3, r5]             ; 02240E3E 5b59
	eors     r0, r3                   ; 02240E40 5840
	eors     r0, r6                   ; 02240E42 7040
	eors     r0, r1                   ; 02240E44 4840
	str      r0, [r4, #0xc]           ; 02240E46 e060
	ldr      r0, [sp]                 ; 02240E48 0098
	adds     r1, r0, #1               ; 02240E4A 411c
	mov      r0, ip                   ; 02240E4C 6046
	str      r1, [sp]                 ; 02240E4E 0091
	cmp      r1, r0                   ; 02240E50 8142
	bge      .loc_02240E56            ; 02240E52 00da
	b        .loc_02240D36            ; 02240E54 6fe7
.loc_02240E56:
	mov      r0, ip                   ; 02240E56 6046
	pop      {r3, r4, r5, r6, r7, pc} ; 02240E58 f8bd
	.hword   0x46C0              ; 02240E5A
	.word    0x0225EE14          ; 02240E5C
	.word    0x0225D614          ; 02240E60
	.word    0x0225D214          ; 02240E64
	.word    0x0225F214          ; 02240E68
	.word    0x0225F614          ; 02240E6C


Sub_02240E70::
; Leaf function (calls nothing)
; Contains a loop
; thumb at 0x02240E70, 0x3BC bytes
; called from 1 known site(s)
	.thumb
	push     {r4, r5, r6, r7, lr}     ; 02240E70 f0b5
	sub      sp, #0x4c                ; 02240E72 93b0
	adds     r7, r1, #0               ; 02240E74 0f1c
	adds     r1, r2, #0               ; 02240E76 111c
	ldrb     r2, [r1, #2]             ; 02240E78 8a78
	str      r3, [sp]                 ; 02240E7A 0093
	ldrb     r6, [r1, #1]             ; 02240E7C 4e78
	lsls     r3, r2, #8               ; 02240E7E 1302
	ldrb     r2, [r1]                 ; 02240E80 0a78
	ldrb     r4, [r1, #3]             ; 02240E82 cc78
	lsls     r6, r6, #0x10            ; 02240E84 3604
	lsls     r2, r2, #0x18            ; 02240E86 1206
	eors     r2, r6                   ; 02240E88 7240
	eors     r2, r3                   ; 02240E8A 5a40
	eors     r2, r4                   ; 02240E8C 6240
	ldr      r5, [r0]                 ; 02240E8E 0568
	ldrb     r6, [r1, #5]             ; 02240E90 4e79
	eors     r2, r5                   ; 02240E92 6a40
	str      r2, [sp, #0xc]           ; 02240E94 0392
	ldrb     r2, [r1, #6]             ; 02240E96 8a79
	ldrb     r4, [r1, #7]             ; 02240E98 cc79
	lsls     r6, r6, #0x10            ; 02240E9A 3604
	lsls     r3, r2, #8               ; 02240E9C 1302
	ldrb     r2, [r1, #4]             ; 02240E9E 0a79
	ldr      r5, [r0, #4]             ; 02240EA0 4568
	lsls     r2, r2, #0x18            ; 02240EA2 1206
	eors     r2, r6                   ; 02240EA4 7240
	eors     r2, r3                   ; 02240EA6 5a40
	eors     r2, r4                   ; 02240EA8 6240
	eors     r2, r5                   ; 02240EAA 6a40
	str      r2, [sp, #8]             ; 02240EAC 0292
	ldrb     r2, [r1, #0xa]           ; 02240EAE 8a7a
	ldrb     r6, [r1, #9]             ; 02240EB0 4e7a
	ldrb     r4, [r1, #0xb]           ; 02240EB2 cc7a
	lsls     r3, r2, #8               ; 02240EB4 1302
	ldrb     r2, [r1, #8]             ; 02240EB6 0a7a
	lsls     r6, r6, #0x10            ; 02240EB8 3604
	ldr      r5, [r0, #8]             ; 02240EBA 8568
	lsls     r2, r2, #0x18            ; 02240EBC 1206
	eors     r2, r6                   ; 02240EBE 7240
	eors     r2, r3                   ; 02240EC0 5a40
	eors     r2, r4                   ; 02240EC2 6240
	eors     r5, r2                   ; 02240EC4 5540
	ldrb     r2, [r1, #0xe]           ; 02240EC6 8a7b
	ldrb     r4, [r1, #0xf]           ; 02240EC8 cc7b
	ldr      r6, [r0, #0xc]           ; 02240ECA c668
	lsls     r3, r2, #8               ; 02240ECC 1302
	ldrb     r2, [r1, #0xc]           ; 02240ECE 0a7b
	ldrb     r1, [r1, #0xd]           ; 02240ED0 497b
	lsls     r2, r2, #0x18            ; 02240ED2 1206
	lsls     r1, r1, #0x10            ; 02240ED4 0904
	eors     r1, r2                   ; 02240ED6 5140
	eors     r1, r3                   ; 02240ED8 5940
	eors     r1, r4                   ; 02240EDA 6140
	eors     r6, r1                   ; 02240EDC 4e40
	asrs     r1, r7, #1               ; 02240EDE 7910
	str      r1, [sp, #4]             ; 02240EE0 0191
.loc_02240EE2:
	lsls     r1, r6, #0x18            ; 02240EE2 3106
	lsrs     r2, r1, #0x16            ; 02240EE4 8a0d
	; ptr 0x0225EA14
	ldr      r1, [pc, #0x330]         ; 02240EE6 cc49
	ldr      r4, [r0, #0x10]          ; 02240EE8 0469
	ldr      r3, [r1, r2]             ; 02240EEA 8b58
	lsrs     r1, r5, #8               ; 02240EEC 290a
	lsls     r1, r1, #0x18            ; 02240EEE 0906
	lsrs     r2, r1, #0x16            ; 02240EF0 8a0d
	; ptr 0x0225E614
	ldr      r1, [pc, #0x328]         ; 02240EF2 ca49
	ldr      r1, [r1, r2]             ; 02240EF4 8958
	str      r1, [sp, #0x40]          ; 02240EF6 1091
	ldr      r1, [sp, #0xc]           ; 02240EF8 0399
	lsrs     r1, r1, #0x18            ; 02240EFA 090e
	lsls     r2, r1, #2               ; 02240EFC 8a00
	; ptr 0x0225DE14
	ldr      r1, [pc, #0x320]         ; 02240EFE c849
	ldr      r7, [r1, r2]             ; 02240F00 8f58
	ldr      r1, [sp, #8]             ; 02240F02 0299
	lsrs     r1, r1, #0x10            ; 02240F04 090c
	lsls     r1, r1, #0x18            ; 02240F06 0906
	lsrs     r2, r1, #0x16            ; 02240F08 8a0d
	; ptr 0x0225E214
	ldr      r1, [pc, #0x318]         ; 02240F0A c649
	ldr      r1, [r1, r2]             ; 02240F0C 8958
	adds     r2, r7, #0               ; 02240F0E 3a1c
	eors     r2, r1                   ; 02240F10 4a40
	ldr      r1, [sp, #0x40]          ; 02240F12 1099
	eors     r1, r2                   ; 02240F14 5140
	eors     r1, r3                   ; 02240F16 5940
	eors     r1, r4                   ; 02240F18 6140
	str      r1, [sp, #0x10]          ; 02240F1A 0491
	ldr      r1, [sp, #0xc]           ; 02240F1C 0399
	ldr      r4, [r0, #0x14]          ; 02240F1E 4469
	lsls     r1, r1, #0x18            ; 02240F20 0906
	lsrs     r2, r1, #0x16            ; 02240F22 8a0d
	; ptr 0x0225EA14
	ldr      r1, [pc, #0x2f0]         ; 02240F24 bc49
	ldr      r3, [r1, r2]             ; 02240F26 8b58
	lsrs     r1, r6, #8               ; 02240F28 310a
	lsls     r1, r1, #0x18            ; 02240F2A 0906
	lsrs     r2, r1, #0x16            ; 02240F2C 8a0d
	; ptr 0x0225E614
	ldr      r1, [pc, #0x2ec]         ; 02240F2E bb49
	ldr      r1, [r1, r2]             ; 02240F30 8958
	str      r1, [sp, #0x48]          ; 02240F32 1291
	ldr      r1, [sp, #8]             ; 02240F34 0299
	lsrs     r1, r1, #0x18            ; 02240F36 090e
	lsls     r2, r1, #2               ; 02240F38 8a00
	; ptr 0x0225DE14
	ldr      r1, [pc, #0x2e4]         ; 02240F3A b949
	ldr      r7, [r1, r2]             ; 02240F3C 8f58
	lsrs     r1, r5, #0x10            ; 02240F3E 290c
	lsls     r1, r1, #0x18            ; 02240F40 0906
	lsrs     r2, r1, #0x16            ; 02240F42 8a0d
	; ptr 0x0225E214
	ldr      r1, [pc, #0x2dc]         ; 02240F44 b749
	ldr      r1, [r1, r2]             ; 02240F46 8958
	adds     r2, r7, #0               ; 02240F48 3a1c
	eors     r2, r1                   ; 02240F4A 4a40
	ldr      r1, [sp, #0x48]          ; 02240F4C 1299
	eors     r1, r2                   ; 02240F4E 5140
	eors     r1, r3                   ; 02240F50 5940
	eors     r1, r4                   ; 02240F52 6140
	str      r1, [sp, #0x44]          ; 02240F54 1191
	ldr      r1, [sp, #8]             ; 02240F56 0299
	ldr      r4, [r0, #0x18]          ; 02240F58 8469
	lsls     r1, r1, #0x18            ; 02240F5A 0906
	lsrs     r2, r1, #0x16            ; 02240F5C 8a0d
	; ptr 0x0225EA14
	ldr      r1, [pc, #0x2b8]         ; 02240F5E ae49
	ldr      r3, [r1, r2]             ; 02240F60 8b58
	ldr      r1, [sp, #0xc]           ; 02240F62 0399
	lsrs     r1, r1, #8               ; 02240F64 090a
	lsls     r1, r1, #0x18            ; 02240F66 0906
	lsrs     r2, r1, #0x16            ; 02240F68 8a0d
	; ptr 0x0225E614
	ldr      r1, [pc, #0x2b0]         ; 02240F6A ac49
	ldr      r1, [r1, r2]             ; 02240F6C 8958
	str      r1, [sp, #0x14]          ; 02240F6E 0591
	lsrs     r1, r5, #0x18            ; 02240F70 290e
	lsls     r2, r1, #2               ; 02240F72 8a00
	; ptr 0x0225DE14
	ldr      r1, [pc, #0x2a8]         ; 02240F74 aa49
	ldr      r7, [r1, r2]             ; 02240F76 8f58
	lsrs     r1, r6, #0x10            ; 02240F78 310c
	lsls     r1, r1, #0x18            ; 02240F7A 0906
	lsrs     r2, r1, #0x16            ; 02240F7C 8a0d
	; ptr 0x0225E214
	ldr      r1, [pc, #0x2a4]         ; 02240F7E a949
	ldr      r1, [r1, r2]             ; 02240F80 8958
	adds     r2, r7, #0               ; 02240F82 3a1c
	eors     r2, r1                   ; 02240F84 4a40
	ldr      r1, [sp, #0x14]          ; 02240F86 0599
	ldr      r7, [r0, #0x1c]          ; 02240F88 c769
	eors     r1, r2                   ; 02240F8A 5140
	eors     r1, r3                   ; 02240F8C 5940
	adds     r2, r4, #0               ; 02240F8E 221c
	eors     r2, r1                   ; 02240F90 4a40
	lsls     r1, r5, #0x18            ; 02240F92 2906
	lsrs     r3, r1, #0x16            ; 02240F94 8b0d
	; ptr 0x0225EA14
	ldr      r1, [pc, #0x280]         ; 02240F96 a049
	adds     r0, #0x20                ; 02240F98 2030
	ldr      r3, [r1, r3]             ; 02240F9A cb58
	ldr      r1, [sp, #8]             ; 02240F9C 0299
	lsrs     r1, r1, #8               ; 02240F9E 090a
	lsls     r1, r1, #0x18            ; 02240FA0 0906
	lsrs     r4, r1, #0x16            ; 02240FA2 8c0d
	; ptr 0x0225E614
	ldr      r1, [pc, #0x274]         ; 02240FA4 9d49
	ldr      r1, [r1, r4]             ; 02240FA6 0959
	lsrs     r4, r6, #0x18            ; 02240FA8 340e
	lsls     r5, r4, #2               ; 02240FAA a500
	; ptr 0x0225DE14
	ldr      r4, [pc, #0x270]         ; 02240FAC 9c4c
	ldr      r6, [r4, r5]             ; 02240FAE 6659
	ldr      r4, [sp, #0xc]           ; 02240FB0 039c
	lsrs     r4, r4, #0x10            ; 02240FB2 240c
	lsls     r4, r4, #0x18            ; 02240FB4 2406
	lsrs     r5, r4, #0x16            ; 02240FB6 a50d
	; ptr 0x0225E214
	ldr      r4, [pc, #0x268]         ; 02240FB8 9a4c
	ldr      r4, [r4, r5]             ; 02240FBA 6459
	eors     r4, r6                   ; 02240FBC 7440
	eors     r1, r4                   ; 02240FBE 6140
	eors     r1, r3                   ; 02240FC0 5940
	ldr      r3, [sp, #4]             ; 02240FC2 019b
	eors     r1, r7                   ; 02240FC4 7940
	subs     r3, r3, #1               ; 02240FC6 5b1e
	str      r3, [sp, #4]             ; 02240FC8 0193
	beq      .loc_022410AC            ; 02240FCA 6fd0
	lsls     r3, r1, #0x18            ; 02240FCC 0b06
	lsrs     r5, r3, #0x16            ; 02240FCE 9d0d
	; ptr 0x0225EA14
	ldr      r3, [pc, #0x244]         ; 02240FD0 914b
	ldr      r4, [r0]                 ; 02240FD2 0468
	ldr      r3, [r3, r5]             ; 02240FD4 5b59
	lsrs     r5, r2, #8               ; 02240FD6 150a
	lsls     r5, r5, #0x18            ; 02240FD8 2d06
	lsrs     r6, r5, #0x16            ; 02240FDA ae0d
	; ptr 0x0225E614
	ldr      r5, [pc, #0x23c]         ; 02240FDC 8f4d
	ldr      r7, [r5, r6]             ; 02240FDE af59
	ldr      r5, [sp, #0x10]          ; 02240FE0 049d
	lsrs     r5, r5, #0x18            ; 02240FE2 2d0e
	lsls     r6, r5, #2               ; 02240FE4 ae00
	; ptr 0x0225DE14
	ldr      r5, [pc, #0x238]         ; 02240FE6 8e4d
	ldr      r5, [r5, r6]             ; 02240FE8 ad59
	str      r5, [sp, #0x18]          ; 02240FEA 0695
	ldr      r5, [sp, #0x44]          ; 02240FEC 119d
	lsrs     r5, r5, #0x10            ; 02240FEE 2d0c
	lsls     r5, r5, #0x18            ; 02240FF0 2d06
	lsrs     r6, r5, #0x16            ; 02240FF2 ae0d
	; ptr 0x0225E214
	ldr      r5, [pc, #0x22c]         ; 02240FF4 8b4d
	ldr      r6, [r5, r6]             ; 02240FF6 ae59
	ldr      r5, [sp, #0x18]          ; 02240FF8 069d
	eors     r5, r6                   ; 02240FFA 7540
	eors     r5, r7                   ; 02240FFC 7d40
	eors     r3, r5                   ; 02240FFE 6b40
	eors     r3, r4                   ; 02241000 6340
	str      r3, [sp, #0xc]           ; 02241002 0393
	ldr      r3, [sp, #0x10]          ; 02241004 049b
	ldr      r4, [r0, #4]             ; 02241006 4468
	lsls     r3, r3, #0x18            ; 02241008 1b06
	lsrs     r5, r3, #0x16            ; 0224100A 9d0d
	; ptr 0x0225EA14
	ldr      r3, [pc, #0x208]         ; 0224100C 824b
	ldr      r3, [r3, r5]             ; 0224100E 5b59
	lsrs     r5, r1, #8               ; 02241010 0d0a
	lsls     r5, r5, #0x18            ; 02241012 2d06
	lsrs     r6, r5, #0x16            ; 02241014 ae0d
	; ptr 0x0225E614
	ldr      r5, [pc, #0x204]         ; 02241016 814d
	ldr      r7, [r5, r6]             ; 02241018 af59
	ldr      r5, [sp, #0x44]          ; 0224101A 119d
	lsrs     r5, r5, #0x18            ; 0224101C 2d0e
	lsls     r6, r5, #2               ; 0224101E ae00
	; ptr 0x0225DE14
	ldr      r5, [pc, #0x1fc]         ; 02241020 7f4d
	ldr      r5, [r5, r6]             ; 02241022 ad59
	str      r5, [sp, #0x1c]          ; 02241024 0795
	lsrs     r5, r2, #0x10            ; 02241026 150c
	lsls     r5, r5, #0x18            ; 02241028 2d06
	lsrs     r6, r5, #0x16            ; 0224102A ae0d
	; ptr 0x0225E214
	ldr      r5, [pc, #0x1f4]         ; 0224102C 7d4d
	ldr      r6, [r5, r6]             ; 0224102E ae59
	ldr      r5, [sp, #0x1c]          ; 02241030 079d
	eors     r5, r6                   ; 02241032 7540
	eors     r5, r7                   ; 02241034 7d40
	eors     r3, r5                   ; 02241036 6b40
	eors     r3, r4                   ; 02241038 6340
	str      r3, [sp, #8]             ; 0224103A 0293
	ldr      r3, [sp, #0x44]          ; 0224103C 119b
	ldr      r6, [r0, #8]             ; 0224103E 8668
	lsls     r3, r3, #0x18            ; 02241040 1b06
	lsrs     r4, r3, #0x16            ; 02241042 9c0d
	; ptr 0x0225EA14
	ldr      r3, [pc, #0x1d0]         ; 02241044 744b
	ldr      r5, [r3, r4]             ; 02241046 1d59
	ldr      r3, [sp, #0x10]          ; 02241048 049b
	lsrs     r3, r3, #8               ; 0224104A 1b0a
	lsls     r3, r3, #0x18            ; 0224104C 1b06
	lsrs     r4, r3, #0x16            ; 0224104E 9c0d
	; ptr 0x0225E614
	ldr      r3, [pc, #0x1c8]         ; 02241050 724b
	ldr      r3, [r3, r4]             ; 02241052 1b59
	str      r3, [sp, #0x20]          ; 02241054 0893
	lsrs     r3, r2, #0x18            ; 02241056 130e
	lsls     r4, r3, #2               ; 02241058 9c00
	; ptr 0x0225DE14
	ldr      r3, [pc, #0x1c4]         ; 0224105A 714b
	lsls     r2, r2, #0x18            ; 0224105C 1206
	ldr      r7, [r3, r4]             ; 0224105E 1f59
	lsrs     r3, r1, #0x10            ; 02241060 0b0c
	lsls     r3, r3, #0x18            ; 02241062 1b06
	lsrs     r4, r3, #0x16            ; 02241064 9c0d
	; ptr 0x0225E214
	ldr      r3, [pc, #0x1bc]         ; 02241066 6f4b
	lsrs     r1, r1, #0x18            ; 02241068 090e
	ldr      r3, [r3, r4]             ; 0224106A 1b59
	adds     r4, r7, #0               ; 0224106C 3c1c
	eors     r4, r3                   ; 0224106E 5c40
	ldr      r3, [sp, #0x20]          ; 02241070 089b
	ldr      r7, [r0, #0xc]           ; 02241072 c768
	eors     r3, r4                   ; 02241074 6340
	eors     r3, r5                   ; 02241076 6b40
	adds     r5, r6, #0               ; 02241078 351c
	eors     r5, r3                   ; 0224107A 5d40
	lsrs     r3, r2, #0x16            ; 0224107C 930d
	; ptr 0x0225EA14
	ldr      r2, [pc, #0x198]         ; 0224107E 664a
	ldr      r3, [r2, r3]             ; 02241080 d358
	ldr      r2, [sp, #0x44]          ; 02241082 119a
	lsrs     r2, r2, #8               ; 02241084 120a
	lsls     r2, r2, #0x18            ; 02241086 1206
	lsrs     r4, r2, #0x16            ; 02241088 940d
	; ptr 0x0225E614
	ldr      r2, [pc, #0x190]         ; 0224108A 644a
	ldr      r2, [r2, r4]             ; 0224108C 1259
	lsls     r4, r1, #2               ; 0224108E 8c00
	; ptr 0x0225DE14
	ldr      r1, [pc, #0x18c]         ; 02241090 6349
	ldr      r6, [r1, r4]             ; 02241092 0e59
	ldr      r1, [sp, #0x10]          ; 02241094 0499
	lsrs     r1, r1, #0x10            ; 02241096 090c
	lsls     r1, r1, #0x18            ; 02241098 0906
	lsrs     r4, r1, #0x16            ; 0224109A 8c0d
	; ptr 0x0225E214
	ldr      r1, [pc, #0x184]         ; 0224109C 6149
	ldr      r1, [r1, r4]             ; 0224109E 0959
	eors     r1, r6                   ; 022410A0 7140
	eors     r1, r2                   ; 022410A2 5140
	eors     r1, r3                   ; 022410A4 5940
	adds     r6, r7, #0               ; 022410A6 3e1c
	eors     r6, r1                   ; 022410A8 4e40
	b        .loc_02240EE2            ; 022410AA 1ae7
.loc_022410AC:
	ldr      r3, [r0]                 ; 022410AC 0368
	movs     r6, #0xff                ; 022410AE ff26
	str      r3, [sp, #0x24]          ; 022410B0 0993
	lsls     r3, r1, #0x18            ; 022410B2 0b06
	lsrs     r4, r3, #0x16            ; 022410B4 9c0d
	; ptr 0x0225EE14
	ldr      r3, [pc, #0x170]         ; 022410B6 5c4b
	lsls     r6, r6, #0x10            ; 022410B8 3604
	ldr      r4, [r3, r4]             ; 022410BA 1c59
	lsls     r4, r4, #0x18            ; 022410BC 2406
	lsrs     r4, r4, #0x18            ; 022410BE 240e
	str      r4, [sp, #0x28]          ; 022410C0 0a94
	lsrs     r4, r2, #8               ; 022410C2 140a
	lsls     r4, r4, #0x18            ; 022410C4 2406
	lsrs     r4, r4, #0x16            ; 022410C6 a40d
	ldr      r5, [r3, r4]             ; 022410C8 1d59
	movs     r4, #0xff                ; 022410CA ff24
	lsls     r4, r4, #8               ; 022410CC 2402
	ands     r4, r5                   ; 022410CE 2c40
	str      r4, [sp, #0x2c]          ; 022410D0 0b94
	ldr      r4, [sp, #0x10]          ; 022410D2 049c
	lsrs     r4, r4, #0x18            ; 022410D4 240e
	lsls     r4, r4, #2               ; 022410D6 a400
	ldr      r5, [r3, r4]             ; 022410D8 1d59
	movs     r4, #0xff                ; 022410DA ff24
	lsls     r4, r4, #0x18            ; 022410DC 2406
	ands     r5, r4                   ; 022410DE 2540
	ldr      r4, [sp, #0x44]          ; 022410E0 119c
	lsrs     r4, r4, #0x10            ; 022410E2 240c
	lsls     r4, r4, #0x18            ; 022410E4 2406
	lsrs     r4, r4, #0x16            ; 022410E6 a40d
	ldr      r4, [r3, r4]             ; 022410E8 1c59
	ands     r4, r6                   ; 022410EA 3440
	eors     r5, r4                   ; 022410EC 6540
	ldr      r4, [sp, #0x2c]          ; 022410EE 0b9c
	eors     r5, r4                   ; 022410F0 6540
	ldr      r4, [sp, #0x28]          ; 022410F2 0a9c
	eors     r5, r4                   ; 022410F4 6540
	ldr      r4, [sp, #0x24]          ; 022410F6 099c
	eors     r4, r5                   ; 022410F8 6c40
	ldr      r5, [sp]                 ; 022410FA 009d
	lsrs     r6, r4, #0x18            ; 022410FC 260e
	strb     r6, [r5]                 ; 022410FE 2e70
	lsrs     r6, r4, #0x10            ; 02241100 260c
	strb     r6, [r5, #1]             ; 02241102 6e70
	lsrs     r6, r4, #8               ; 02241104 260a
	strb     r6, [r5, #2]             ; 02241106 ae70
	strb     r4, [r5, #3]             ; 02241108 ec70
	ldr      r4, [r0, #4]             ; 0224110A 4468
	movs     r6, #0xff                ; 0224110C ff26
	str      r4, [sp, #0x30]          ; 0224110E 0c94
	ldr      r4, [sp, #0x10]          ; 02241110 049c
	lsls     r6, r6, #0x10            ; 02241112 3604
	lsls     r4, r4, #0x18            ; 02241114 2406
	lsrs     r4, r4, #0x16            ; 02241116 a40d
	ldr      r4, [r3, r4]             ; 02241118 1c59
	lsls     r4, r4, #0x18            ; 0224111A 2406
	lsrs     r4, r4, #0x18            ; 0224111C 240e
	str      r4, [sp, #0x34]          ; 0224111E 0d94
	lsrs     r4, r1, #8               ; 02241120 0c0a
	lsls     r4, r4, #0x18            ; 02241122 2406
	lsrs     r4, r4, #0x16            ; 02241124 a40d
	ldr      r5, [r3, r4]             ; 02241126 1d59
	movs     r4, #0xff                ; 02241128 ff24
	lsls     r4, r4, #8               ; 0224112A 2402
	ands     r4, r5                   ; 0224112C 2c40
	str      r4, [sp, #0x38]          ; 0224112E 0e94
	ldr      r4, [sp, #0x44]          ; 02241130 119c
	lsrs     r4, r4, #0x18            ; 02241132 240e
	lsls     r4, r4, #2               ; 02241134 a400
	ldr      r5, [r3, r4]             ; 02241136 1d59
	movs     r4, #0xff                ; 02241138 ff24
	lsls     r4, r4, #0x18            ; 0224113A 2406
	ands     r5, r4                   ; 0224113C 2540
	lsrs     r4, r2, #0x10            ; 0224113E 140c
	lsls     r4, r4, #0x18            ; 02241140 2406
	lsrs     r4, r4, #0x16            ; 02241142 a40d
	ldr      r4, [r3, r4]             ; 02241144 1c59
	ands     r4, r6                   ; 02241146 3440
	eors     r5, r4                   ; 02241148 6540
	ldr      r4, [sp, #0x38]          ; 0224114A 0e9c
	eors     r5, r4                   ; 0224114C 6540
	ldr      r4, [sp, #0x34]          ; 0224114E 0d9c
	eors     r5, r4                   ; 02241150 6540
	ldr      r4, [sp, #0x30]          ; 02241152 0c9c
	eors     r4, r5                   ; 02241154 6c40
	ldr      r5, [sp]                 ; 02241156 009d
	lsrs     r6, r4, #0x18            ; 02241158 260e
	strb     r6, [r5, #4]             ; 0224115A 2e71
	lsrs     r6, r4, #0x10            ; 0224115C 260c
	strb     r6, [r5, #5]             ; 0224115E 6e71
	lsrs     r6, r4, #8               ; 02241160 260a
	strb     r6, [r5, #6]             ; 02241162 ae71
	strb     r4, [r5, #7]             ; 02241164 ec71
	ldr      r4, [r0, #8]             ; 02241166 8468
	str      r4, [sp, #0x3c]          ; 02241168 0f94
	ldr      r4, [sp, #0x44]          ; 0224116A 119c
	lsls     r4, r4, #0x18            ; 0224116C 2406
	lsrs     r4, r4, #0x16            ; 0224116E a40d
	ldr      r4, [r3, r4]             ; 02241170 1c59
	lsls     r4, r4, #0x18            ; 02241172 2406
	lsrs     r4, r4, #0x18            ; 02241174 240e
	mov      lr, r4                   ; 02241176 a646
	ldr      r4, [sp, #0x10]          ; 02241178 049c
	lsrs     r4, r4, #8               ; 0224117A 240a
	lsls     r4, r4, #0x18            ; 0224117C 2406
	lsrs     r4, r4, #0x16            ; 0224117E a40d
	ldr      r5, [r3, r4]             ; 02241180 1d59
	movs     r4, #0xff                ; 02241182 ff24
	lsls     r4, r4, #8               ; 02241184 2402
	ands     r4, r5                   ; 02241186 2c40
	mov      ip, r4                   ; 02241188 a446
	lsrs     r4, r2, #0x18            ; 0224118A 140e
	lsls     r4, r4, #2               ; 0224118C a400
	ldr      r5, [r3, r4]             ; 0224118E 1d59
	movs     r4, #0xff                ; 02241190 ff24
	lsls     r4, r4, #0x18            ; 02241192 2406
	adds     r6, r5, #0               ; 02241194 2e1c
	ands     r6, r4                   ; 02241196 2640
	lsrs     r4, r1, #0x10            ; 02241198 0c0c
	lsls     r4, r4, #0x18            ; 0224119A 2406
	lsrs     r4, r4, #0x16            ; 0224119C a40d
	ldr      r5, [r3, r4]             ; 0224119E 1d59
	movs     r4, #0xff                ; 022411A0 ff24
	lsls     r4, r4, #0x10            ; 022411A2 2404
	ands     r4, r5                   ; 022411A4 2c40
	eors     r4, r6                   ; 022411A6 7440
	mov      r5, ip                   ; 022411A8 6546
	eors     r5, r4                   ; 022411AA 6540
	mov      r4, lr                   ; 022411AC 7446
	eors     r5, r4                   ; 022411AE 6540
	ldr      r4, [sp, #0x3c]          ; 022411B0 0f9c
	eors     r4, r5                   ; 022411B2 6c40
	ldr      r5, [sp]                 ; 022411B4 009d
	lsrs     r6, r4, #0x18            ; 022411B6 260e
	strb     r6, [r5, #8]             ; 022411B8 2e72
	lsrs     r6, r4, #0x10            ; 022411BA 260c
	strb     r6, [r5, #9]             ; 022411BC 6e72
	lsrs     r6, r4, #8               ; 022411BE 260a
	strb     r6, [r5, #0xa]           ; 022411C0 ae72
	strb     r4, [r5, #0xb]           ; 022411C2 ec72
	ldr      r5, [r0, #0xc]           ; 022411C4 c568
	lsls     r0, r2, #0x18            ; 022411C6 1006
	lsrs     r0, r0, #0x16            ; 022411C8 800d
	ldr      r0, [r3, r0]             ; 022411CA 1858
	lsls     r0, r0, #0x18            ; 022411CC 0006
	lsrs     r4, r0, #0x18            ; 022411CE 040e
	ldr      r0, [sp, #0x44]          ; 022411D0 1198
	lsrs     r0, r0, #8               ; 022411D2 000a
	lsls     r0, r0, #0x18            ; 022411D4 0006
	lsrs     r0, r0, #0x16            ; 022411D6 800d
	ldr      r2, [r3, r0]             ; 022411D8 1a58
	movs     r0, #0xff                ; 022411DA ff20
	lsls     r0, r0, #8               ; 022411DC 0002
	ands     r2, r0                   ; 022411DE 0240
	lsrs     r0, r1, #0x18            ; 022411E0 080e
	lsls     r0, r0, #2               ; 022411E2 8000
	ldr      r1, [r3, r0]             ; 022411E4 1958
	movs     r0, #0xff                ; 022411E6 ff20
	lsls     r0, r0, #0x18            ; 022411E8 0006
	ands     r0, r1                   ; 022411EA 0840
	ldr      r1, [sp, #0x10]          ; 022411EC 0499
	lsrs     r1, r1, #0x10            ; 022411EE 090c
	lsls     r1, r1, #0x18            ; 022411F0 0906
	lsrs     r1, r1, #0x16            ; 022411F2 890d
	ldr      r3, [r3, r1]             ; 022411F4 5b58
	movs     r1, #0xff                ; 022411F6 ff21
	lsls     r1, r1, #0x10            ; 022411F8 0904
	ands     r1, r3                   ; 022411FA 1940
	eors     r0, r1                   ; 022411FC 4840
	eors     r0, r2                   ; 022411FE 5040
	eors     r0, r4                   ; 02241200 6040
	eors     r0, r5                   ; 02241202 6840
	ldr      r1, [sp]                 ; 02241204 0099
	lsrs     r2, r0, #0x18            ; 02241206 020e
	strb     r2, [r1, #0xc]           ; 02241208 0a73
	lsrs     r2, r0, #0x10            ; 0224120A 020c
	strb     r2, [r1, #0xd]           ; 0224120C 4a73
	lsrs     r2, r0, #8               ; 0224120E 020a
	strb     r2, [r1, #0xe]           ; 02241210 8a73
	strb     r0, [r1, #0xf]           ; 02241212 c873
	add      sp, #0x4c                ; 02241214 13b0
	pop      {r4, r5, r6, r7, pc}     ; 02241216 f0bd
	.word    0x0225EA14          ; 02241218
	.word    0x0225E614          ; 0224121C
	.word    0x0225DE14          ; 02241220
	.word    0x0225E214          ; 02241224
	.word    0x0225EE14          ; 02241228


Sub_0224122C::
; Leaf function (calls nothing)
; Contains a loop
; thumb at 0x0224122C, 0x3BC bytes
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 0224122C f8b5
	sub      sp, #0x48                ; 0224122E 92b0
	adds     r7, r1, #0               ; 02241230 0f1c
	adds     r1, r2, #0               ; 02241232 111c
	ldrb     r2, [r1, #2]             ; 02241234 8a78
	str      r3, [sp]                 ; 02241236 0093
	ldrb     r6, [r1, #1]             ; 02241238 4e78
	lsls     r3, r2, #8               ; 0224123A 1302
	ldrb     r2, [r1]                 ; 0224123C 0a78
	ldrb     r4, [r1, #3]             ; 0224123E cc78
	lsls     r6, r6, #0x10            ; 02241240 3604
	lsls     r2, r2, #0x18            ; 02241242 1206
	eors     r2, r6                   ; 02241244 7240
	eors     r2, r3                   ; 02241246 5a40
	eors     r2, r4                   ; 02241248 6240
	ldr      r5, [r0]                 ; 0224124A 0568
	ldrb     r6, [r1, #5]             ; 0224124C 4e79
	eors     r2, r5                   ; 0224124E 6a40
	str      r2, [sp, #0xc]           ; 02241250 0392
	ldrb     r2, [r1, #6]             ; 02241252 8a79
	ldrb     r4, [r1, #7]             ; 02241254 cc79
	lsls     r6, r6, #0x10            ; 02241256 3604
	lsls     r3, r2, #8               ; 02241258 1302
	ldrb     r2, [r1, #4]             ; 0224125A 0a79
	ldr      r5, [r0, #4]             ; 0224125C 4568
	lsls     r2, r2, #0x18            ; 0224125E 1206
	eors     r2, r6                   ; 02241260 7240
	eors     r2, r3                   ; 02241262 5a40
	eors     r2, r4                   ; 02241264 6240
	eors     r2, r5                   ; 02241266 6a40
	str      r2, [sp, #8]             ; 02241268 0292
	ldrb     r2, [r1, #0xa]           ; 0224126A 8a7a
	ldrb     r6, [r1, #9]             ; 0224126C 4e7a
	ldrb     r4, [r1, #0xb]           ; 0224126E cc7a
	lsls     r3, r2, #8               ; 02241270 1302
	ldrb     r2, [r1, #8]             ; 02241272 0a7a
	lsls     r6, r6, #0x10            ; 02241274 3604
	ldr      r5, [r0, #8]             ; 02241276 8568
	lsls     r2, r2, #0x18            ; 02241278 1206
	eors     r2, r6                   ; 0224127A 7240
	eors     r2, r3                   ; 0224127C 5a40
	eors     r2, r4                   ; 0224127E 6240
	eors     r2, r5                   ; 02241280 6a40
	str      r2, [sp, #0x40]          ; 02241282 1092
	ldrb     r2, [r1, #0xe]           ; 02241284 8a7b
	ldr      r5, [r0, #0xc]           ; 02241286 c568
	ldrb     r4, [r1, #0xf]           ; 02241288 cc7b
	lsls     r3, r2, #8               ; 0224128A 1302
	ldrb     r2, [r1, #0xc]           ; 0224128C 0a7b
	ldrb     r1, [r1, #0xd]           ; 0224128E 497b
	adds     r6, r5, #0               ; 02241290 2e1c
	lsls     r2, r2, #0x18            ; 02241292 1206
	lsls     r1, r1, #0x10            ; 02241294 0904
	eors     r1, r2                   ; 02241296 5140
	eors     r1, r3                   ; 02241298 5940
	eors     r1, r4                   ; 0224129A 6140
	eors     r6, r1                   ; 0224129C 4e40
	asrs     r1, r7, #1               ; 0224129E 7910
	str      r1, [sp, #4]             ; 022412A0 0191
.loc_022412A2:
	ldr      r1, [sp, #8]             ; 022412A2 0299
	ldr      r5, [r0, #0x10]          ; 022412A4 0569
	lsls     r1, r1, #0x18            ; 022412A6 0906
	lsrs     r2, r1, #0x16            ; 022412A8 8a0d
	; ptr 0x0225D614
	ldr      r1, [pc, #0x328]         ; 022412AA ca49
	ldr      r4, [r1, r2]             ; 022412AC 8c58
	ldr      r1, [sp, #0x40]          ; 022412AE 1099
	lsrs     r1, r1, #8               ; 022412B0 090a
	lsls     r1, r1, #0x18            ; 022412B2 0906
	lsrs     r2, r1, #0x16            ; 022412B4 8a0d
	; ptr 0x0225D214
	ldr      r1, [pc, #0x320]         ; 022412B6 c849
	ldr      r3, [r1, r2]             ; 022412B8 8b58
	ldr      r1, [sp, #0xc]           ; 022412BA 0399
	lsrs     r1, r1, #0x18            ; 022412BC 090e
	lsls     r2, r1, #2               ; 022412BE 8a00
	; ptr 0x0225F214
	ldr      r1, [pc, #0x318]         ; 022412C0 c649
	ldr      r7, [r1, r2]             ; 022412C2 8f58
	lsrs     r1, r6, #0x10            ; 022412C4 310c
	lsls     r1, r1, #0x18            ; 022412C6 0906
	lsrs     r2, r1, #0x16            ; 022412C8 8a0d
	; ptr 0x0225F614
	ldr      r1, [pc, #0x314]         ; 022412CA c549
	ldr      r1, [r1, r2]             ; 022412CC 8958
	eors     r1, r7                   ; 022412CE 7940
	eors     r1, r3                   ; 022412D0 5940
	eors     r1, r4                   ; 022412D2 6140
	eors     r1, r5                   ; 022412D4 6940
	str      r1, [sp, #0x10]          ; 022412D6 0491
	ldr      r1, [sp, #0x40]          ; 022412D8 1099
	ldr      r5, [r0, #0x14]          ; 022412DA 4569
	lsls     r1, r1, #0x18            ; 022412DC 0906
	lsrs     r2, r1, #0x16            ; 022412DE 8a0d
	; ptr 0x0225D614
	ldr      r1, [pc, #0x2f0]         ; 022412E0 bc49
	ldr      r4, [r1, r2]             ; 022412E2 8c58
	lsrs     r1, r6, #8               ; 022412E4 310a
	lsls     r1, r1, #0x18            ; 022412E6 0906
	lsrs     r2, r1, #0x16            ; 022412E8 8a0d
	; ptr 0x0225D214
	ldr      r1, [pc, #0x2ec]         ; 022412EA bb49
	ldr      r3, [r1, r2]             ; 022412EC 8b58
	ldr      r1, [sp, #8]             ; 022412EE 0299
	lsrs     r1, r1, #0x18            ; 022412F0 090e
	lsls     r2, r1, #2               ; 022412F2 8a00
	; ptr 0x0225F214
	ldr      r1, [pc, #0x2e4]         ; 022412F4 b949
	ldr      r7, [r1, r2]             ; 022412F6 8f58
	ldr      r1, [sp, #0xc]           ; 022412F8 0399
	lsrs     r1, r1, #0x10            ; 022412FA 090c
	lsls     r1, r1, #0x18            ; 022412FC 0906
	lsrs     r2, r1, #0x16            ; 022412FE 8a0d
	; ptr 0x0225F614
	ldr      r1, [pc, #0x2dc]         ; 02241300 b749
	ldr      r1, [r1, r2]             ; 02241302 8958
	eors     r1, r7                   ; 02241304 7940
	eors     r1, r3                   ; 02241306 5940
	eors     r1, r4                   ; 02241308 6140
	eors     r1, r5                   ; 0224130A 6940
	str      r1, [sp, #0x44]          ; 0224130C 1191
	lsls     r1, r6, #0x18            ; 0224130E 3106
	lsrs     r2, r1, #0x16            ; 02241310 8a0d
	; ptr 0x0225D614
	ldr      r1, [pc, #0x2c0]         ; 02241312 b049
	ldr      r3, [r0, #0x18]          ; 02241314 8369
	ldr      r2, [r1, r2]             ; 02241316 8a58
	ldr      r1, [sp, #0xc]           ; 02241318 0399
	lsrs     r1, r1, #8               ; 0224131A 090a
	lsls     r1, r1, #0x18            ; 0224131C 0906
	lsrs     r4, r1, #0x16            ; 0224131E 8c0d
	; ptr 0x0225D214
	ldr      r1, [pc, #0x2b4]         ; 02241320 ad49
	ldr      r1, [r1, r4]             ; 02241322 0959
	str      r1, [sp, #0x14]          ; 02241324 0591
	ldr      r1, [sp, #0x40]          ; 02241326 1099
	lsrs     r1, r1, #0x18            ; 02241328 090e
	lsls     r4, r1, #2               ; 0224132A 8c00
	; ptr 0x0225F214
	ldr      r1, [pc, #0x2ac]         ; 0224132C ab49
	ldr      r1, [r1, r4]             ; 0224132E 0959
	ldr      r4, [sp, #8]             ; 02241330 029c
	lsrs     r4, r4, #0x10            ; 02241332 240c
	lsls     r4, r4, #0x18            ; 02241334 2406
	lsrs     r5, r4, #0x16            ; 02241336 a50d
	; ptr 0x0225F614
	ldr      r4, [pc, #0x2a4]         ; 02241338 a94c
	ldr      r4, [r4, r5]             ; 0224133A 6459
	eors     r4, r1                   ; 0224133C 4c40
	ldr      r1, [sp, #0x14]          ; 0224133E 0599
	eors     r1, r4                   ; 02241340 6140
	eors     r1, r2                   ; 02241342 5140
	adds     r2, r3, #0               ; 02241344 1a1c
	eors     r2, r1                   ; 02241346 4a40
	ldr      r1, [sp, #0xc]           ; 02241348 0399
	ldr      r3, [r0, #0x1c]          ; 0224134A c369
	lsls     r1, r1, #0x18            ; 0224134C 0906
	lsrs     r4, r1, #0x16            ; 0224134E 8c0d
	; ptr 0x0225D614
	ldr      r1, [pc, #0x280]         ; 02241350 a049
	adds     r0, #0x20                ; 02241352 2030
	ldr      r1, [r1, r4]             ; 02241354 0959
	ldr      r4, [sp, #8]             ; 02241356 029c
	lsrs     r4, r4, #8               ; 02241358 240a
	lsls     r4, r4, #0x18            ; 0224135A 2406
	lsrs     r5, r4, #0x16            ; 0224135C a50d
	; ptr 0x0225D214
	ldr      r4, [pc, #0x278]         ; 0224135E 9e4c
	ldr      r7, [r4, r5]             ; 02241360 6759
	lsrs     r4, r6, #0x18            ; 02241362 340e
	lsls     r5, r4, #2               ; 02241364 a500
	; ptr 0x0225F214
	ldr      r4, [pc, #0x274]         ; 02241366 9d4c
	ldr      r6, [r4, r5]             ; 02241368 6659
	ldr      r4, [sp, #0x40]          ; 0224136A 109c
	lsrs     r4, r4, #0x10            ; 0224136C 240c
	lsls     r4, r4, #0x18            ; 0224136E 2406
	lsrs     r5, r4, #0x16            ; 02241370 a50d
	; ptr 0x0225F614
	ldr      r4, [pc, #0x26c]         ; 02241372 9b4c
	ldr      r4, [r4, r5]             ; 02241374 6459
	eors     r4, r6                   ; 02241376 7440
	eors     r4, r7                   ; 02241378 7c40
	eors     r1, r4                   ; 0224137A 6140
	eors     r1, r3                   ; 0224137C 5940
	ldr      r3, [sp, #4]             ; 0224137E 019b
	subs     r3, r3, #1               ; 02241380 5b1e
	str      r3, [sp, #4]             ; 02241382 0193
	beq      .loc_02241466            ; 02241384 6fd0
	ldr      r3, [sp, #0x44]          ; 02241386 119b
	ldr      r4, [r0]                 ; 02241388 0468
	lsls     r3, r3, #0x18            ; 0224138A 1b06
	lsrs     r5, r3, #0x16            ; 0224138C 9d0d
	; ptr 0x0225D614
	ldr      r3, [pc, #0x244]         ; 0224138E 914b
	ldr      r3, [r3, r5]             ; 02241390 5b59
	lsrs     r5, r2, #8               ; 02241392 150a
	lsls     r5, r5, #0x18            ; 02241394 2d06
	lsrs     r6, r5, #0x16            ; 02241396 ae0d
	; ptr 0x0225D214
	ldr      r5, [pc, #0x23c]         ; 02241398 8f4d
	ldr      r7, [r5, r6]             ; 0224139A af59
	ldr      r5, [sp, #0x10]          ; 0224139C 049d
	lsrs     r5, r5, #0x18            ; 0224139E 2d0e
	lsls     r6, r5, #2               ; 022413A0 ae00
	; ptr 0x0225F214
	ldr      r5, [pc, #0x238]         ; 022413A2 8e4d
	ldr      r5, [r5, r6]             ; 022413A4 ad59
	str      r5, [sp, #0x18]          ; 022413A6 0695
	lsrs     r5, r1, #0x10            ; 022413A8 0d0c
	lsls     r5, r5, #0x18            ; 022413AA 2d06
	lsrs     r6, r5, #0x16            ; 022413AC ae0d
	; ptr 0x0225F614
	ldr      r5, [pc, #0x230]         ; 022413AE 8c4d
	ldr      r6, [r5, r6]             ; 022413B0 ae59
	ldr      r5, [sp, #0x18]          ; 022413B2 069d
	eors     r5, r6                   ; 022413B4 7540
	eors     r5, r7                   ; 022413B6 7d40
	eors     r3, r5                   ; 022413B8 6b40
	eors     r3, r4                   ; 022413BA 6340
	str      r3, [sp, #0xc]           ; 022413BC 0393
	lsls     r3, r2, #0x18            ; 022413BE 1306
	lsrs     r5, r3, #0x16            ; 022413C0 9d0d
	; ptr 0x0225D614
	ldr      r3, [pc, #0x210]         ; 022413C2 844b
	ldr      r4, [r0, #4]             ; 022413C4 4468
	ldr      r3, [r3, r5]             ; 022413C6 5b59
	lsrs     r5, r1, #8               ; 022413C8 0d0a
	lsls     r5, r5, #0x18            ; 022413CA 2d06
	lsrs     r6, r5, #0x16            ; 022413CC ae0d
	; ptr 0x0225D214
	ldr      r5, [pc, #0x208]         ; 022413CE 824d
	ldr      r7, [r5, r6]             ; 022413D0 af59
	ldr      r5, [sp, #0x44]          ; 022413D2 119d
	lsrs     r5, r5, #0x18            ; 022413D4 2d0e
	lsls     r6, r5, #2               ; 022413D6 ae00
	; ptr 0x0225F214
	ldr      r5, [pc, #0x200]         ; 022413D8 804d
	ldr      r5, [r5, r6]             ; 022413DA ad59
	str      r5, [sp, #0x1c]          ; 022413DC 0795
	ldr      r5, [sp, #0x10]          ; 022413DE 049d
	lsrs     r5, r5, #0x10            ; 022413E0 2d0c
	lsls     r5, r5, #0x18            ; 022413E2 2d06
	lsrs     r6, r5, #0x16            ; 022413E4 ae0d
	; ptr 0x0225F614
	ldr      r5, [pc, #0x1f8]         ; 022413E6 7e4d
	ldr      r6, [r5, r6]             ; 022413E8 ae59
	ldr      r5, [sp, #0x1c]          ; 022413EA 079d
	eors     r5, r6                   ; 022413EC 7540
	eors     r5, r7                   ; 022413EE 7d40
	eors     r3, r5                   ; 022413F0 6b40
	eors     r3, r4                   ; 022413F2 6340
	str      r3, [sp, #8]             ; 022413F4 0293
	lsls     r3, r1, #0x18            ; 022413F6 0b06
	lsrs     r4, r3, #0x16            ; 022413F8 9c0d
	; ptr 0x0225D614
	ldr      r3, [pc, #0x1d8]         ; 022413FA 764b
	ldr      r6, [r0, #8]             ; 022413FC 8668
	ldr      r5, [r3, r4]             ; 022413FE 1d59
	ldr      r3, [sp, #0x10]          ; 02241400 049b
	lsrs     r1, r1, #0x18            ; 02241402 090e
	lsrs     r3, r3, #8               ; 02241404 1b0a
	lsls     r3, r3, #0x18            ; 02241406 1b06
	lsrs     r4, r3, #0x16            ; 02241408 9c0d
	; ptr 0x0225D214
	ldr      r3, [pc, #0x1cc]         ; 0224140A 734b
	ldr      r3, [r3, r4]             ; 0224140C 1b59
	str      r3, [sp, #0x20]          ; 0224140E 0893
	lsrs     r3, r2, #0x18            ; 02241410 130e
	lsls     r4, r3, #2               ; 02241412 9c00
	; ptr 0x0225F214
	ldr      r3, [pc, #0x1c4]         ; 02241414 714b
	lsrs     r2, r2, #0x10            ; 02241416 120c
	ldr      r7, [r3, r4]             ; 02241418 1f59
	ldr      r3, [sp, #0x44]          ; 0224141A 119b
	lsls     r2, r2, #0x18            ; 0224141C 1206
	lsrs     r3, r3, #0x10            ; 0224141E 1b0c
	lsls     r3, r3, #0x18            ; 02241420 1b06
	lsrs     r4, r3, #0x16            ; 02241422 9c0d
	; ptr 0x0225F614
	ldr      r3, [pc, #0x1b8]         ; 02241424 6e4b
	ldr      r3, [r3, r4]             ; 02241426 1b59
	adds     r4, r7, #0               ; 02241428 3c1c
	eors     r4, r3                   ; 0224142A 5c40
	ldr      r3, [sp, #0x20]          ; 0224142C 089b
	eors     r3, r4                   ; 0224142E 6340
	eors     r3, r5                   ; 02241430 6b40
	eors     r3, r6                   ; 02241432 7340
	str      r3, [sp, #0x40]          ; 02241434 1093
	ldr      r3, [sp, #0x10]          ; 02241436 049b
	ldr      r5, [r0, #0xc]           ; 02241438 c568
	lsls     r3, r3, #0x18            ; 0224143A 1b06
	lsrs     r4, r3, #0x16            ; 0224143C 9c0d
	; ptr 0x0225D614
	ldr      r3, [pc, #0x194]         ; 0224143E 654b
	ldr      r4, [r3, r4]             ; 02241440 1c59
	ldr      r3, [sp, #0x44]          ; 02241442 119b
	lsrs     r3, r3, #8               ; 02241444 1b0a
	lsls     r3, r3, #0x18            ; 02241446 1b06
	lsrs     r6, r3, #0x16            ; 02241448 9e0d
	; ptr 0x0225D214
	ldr      r3, [pc, #0x18c]         ; 0224144A 634b
	ldr      r3, [r3, r6]             ; 0224144C 9b59
	lsls     r6, r1, #2               ; 0224144E 8e00
	; ptr 0x0225F214
	ldr      r1, [pc, #0x188]         ; 02241450 6249
	ldr      r1, [r1, r6]             ; 02241452 8959
	lsrs     r6, r2, #0x16            ; 02241454 960d
	; ptr 0x0225F614
	ldr      r2, [pc, #0x188]         ; 02241456 624a
	ldr      r2, [r2, r6]             ; 02241458 9259
	adds     r6, r5, #0               ; 0224145A 2e1c
	eors     r1, r2                   ; 0224145C 5140
	eors     r1, r3                   ; 0224145E 5940
	eors     r1, r4                   ; 02241460 6140
	eors     r6, r1                   ; 02241462 4e40
	b        .loc_022412A2            ; 02241464 1de7
.loc_02241466:
	ldr      r3, [r0]                 ; 02241466 0368
	movs     r6, #0xff                ; 02241468 ff26
	str      r3, [sp, #0x24]          ; 0224146A 0993
	ldr      r3, [sp, #0x44]          ; 0224146C 119b
	lsls     r6, r6, #0x10            ; 0224146E 3604
	lsls     r3, r3, #0x18            ; 02241470 1b06
	lsrs     r4, r3, #0x16            ; 02241472 9c0d
	; ptr 0x0225DA14
	ldr      r3, [pc, #0x16c]         ; 02241474 5b4b
	ldr      r4, [r3, r4]             ; 02241476 1c59
	lsls     r4, r4, #0x18            ; 02241478 2406
	lsrs     r4, r4, #0x18            ; 0224147A 240e
	str      r4, [sp, #0x28]          ; 0224147C 0a94
	lsrs     r4, r2, #8               ; 0224147E 140a
	lsls     r4, r4, #0x18            ; 02241480 2406
	lsrs     r4, r4, #0x16            ; 02241482 a40d
	ldr      r5, [r3, r4]             ; 02241484 1d59
	movs     r4, #0xff                ; 02241486 ff24
	lsls     r4, r4, #8               ; 02241488 2402
	ands     r4, r5                   ; 0224148A 2c40
	str      r4, [sp, #0x2c]          ; 0224148C 0b94
	ldr      r4, [sp, #0x10]          ; 0224148E 049c
	lsrs     r4, r4, #0x18            ; 02241490 240e
	lsls     r4, r4, #2               ; 02241492 a400
	ldr      r5, [r3, r4]             ; 02241494 1d59
	movs     r4, #0xff                ; 02241496 ff24
	lsls     r4, r4, #0x18            ; 02241498 2406
	ands     r5, r4                   ; 0224149A 2540
	lsrs     r4, r1, #0x10            ; 0224149C 0c0c
	lsls     r4, r4, #0x18            ; 0224149E 2406
	lsrs     r4, r4, #0x16            ; 022414A0 a40d
	ldr      r4, [r3, r4]             ; 022414A2 1c59
	ands     r4, r6                   ; 022414A4 3440
	eors     r5, r4                   ; 022414A6 6540
	ldr      r4, [sp, #0x2c]          ; 022414A8 0b9c
	eors     r5, r4                   ; 022414AA 6540
	ldr      r4, [sp, #0x28]          ; 022414AC 0a9c
	eors     r5, r4                   ; 022414AE 6540
	ldr      r4, [sp, #0x24]          ; 022414B0 099c
	eors     r4, r5                   ; 022414B2 6c40
	ldr      r5, [sp]                 ; 022414B4 009d
	lsrs     r6, r4, #0x18            ; 022414B6 260e
	strb     r6, [r5]                 ; 022414B8 2e70
	lsrs     r6, r4, #0x10            ; 022414BA 260c
	strb     r6, [r5, #1]             ; 022414BC 6e70
	lsrs     r6, r4, #8               ; 022414BE 260a
	strb     r6, [r5, #2]             ; 022414C0 ae70
	strb     r4, [r5, #3]             ; 022414C2 ec70
	ldr      r4, [r0, #4]             ; 022414C4 4468
	movs     r6, #0xff                ; 022414C6 ff26
	str      r4, [sp, #0x30]          ; 022414C8 0c94
	lsls     r4, r2, #0x18            ; 022414CA 1406
	lsrs     r4, r4, #0x16            ; 022414CC a40d
	ldr      r4, [r3, r4]             ; 022414CE 1c59
	lsls     r6, r6, #0x10            ; 022414D0 3604
	lsls     r4, r4, #0x18            ; 022414D2 2406
	lsrs     r4, r4, #0x18            ; 022414D4 240e
	str      r4, [sp, #0x34]          ; 022414D6 0d94
	lsrs     r4, r1, #8               ; 022414D8 0c0a
	lsls     r4, r4, #0x18            ; 022414DA 2406
	lsrs     r4, r4, #0x16            ; 022414DC a40d
	ldr      r5, [r3, r4]             ; 022414DE 1d59
	movs     r4, #0xff                ; 022414E0 ff24
	lsls     r4, r4, #8               ; 022414E2 2402
	ands     r4, r5                   ; 022414E4 2c40
	str      r4, [sp, #0x38]          ; 022414E6 0e94
	ldr      r4, [sp, #0x44]          ; 022414E8 119c
	lsrs     r4, r4, #0x18            ; 022414EA 240e
	lsls     r4, r4, #2               ; 022414EC a400
	ldr      r5, [r3, r4]             ; 022414EE 1d59
	movs     r4, #0xff                ; 022414F0 ff24
	lsls     r4, r4, #0x18            ; 022414F2 2406
	ands     r5, r4                   ; 022414F4 2540
	ldr      r4, [sp, #0x10]          ; 022414F6 049c
	lsrs     r4, r4, #0x10            ; 022414F8 240c
	lsls     r4, r4, #0x18            ; 022414FA 2406
	lsrs     r4, r4, #0x16            ; 022414FC a40d
	ldr      r4, [r3, r4]             ; 022414FE 1c59
	ands     r4, r6                   ; 02241500 3440
	eors     r5, r4                   ; 02241502 6540
	ldr      r4, [sp, #0x38]          ; 02241504 0e9c
	eors     r5, r4                   ; 02241506 6540
	ldr      r4, [sp, #0x34]          ; 02241508 0d9c
	eors     r5, r4                   ; 0224150A 6540
	ldr      r4, [sp, #0x30]          ; 0224150C 0c9c
	eors     r4, r5                   ; 0224150E 6c40
	ldr      r5, [sp]                 ; 02241510 009d
	lsrs     r6, r4, #0x18            ; 02241512 260e
	strb     r6, [r5, #4]             ; 02241514 2e71
	lsrs     r6, r4, #0x10            ; 02241516 260c
	strb     r6, [r5, #5]             ; 02241518 6e71
	lsrs     r6, r4, #8               ; 0224151A 260a
	strb     r6, [r5, #6]             ; 0224151C ae71
	strb     r4, [r5, #7]             ; 0224151E ec71
	ldr      r4, [r0, #8]             ; 02241520 8468
	str      r4, [sp, #0x3c]          ; 02241522 0f94
	lsls     r4, r1, #0x18            ; 02241524 0c06
	lsrs     r4, r4, #0x16            ; 02241526 a40d
	ldr      r4, [r3, r4]             ; 02241528 1c59
	lsls     r4, r4, #0x18            ; 0224152A 2406
	lsrs     r4, r4, #0x18            ; 0224152C 240e
	mov      lr, r4                   ; 0224152E a646
	ldr      r4, [sp, #0x10]          ; 02241530 049c
	lsrs     r4, r4, #8               ; 02241532 240a
	lsls     r4, r4, #0x18            ; 02241534 2406
	lsrs     r4, r4, #0x16            ; 02241536 a40d
	ldr      r5, [r3, r4]             ; 02241538 1d59
	movs     r4, #0xff                ; 0224153A ff24
	lsls     r4, r4, #8               ; 0224153C 2402
	ands     r4, r5                   ; 0224153E 2c40
	mov      ip, r4                   ; 02241540 a446
	lsrs     r4, r2, #0x18            ; 02241542 140e
	lsls     r4, r4, #2               ; 02241544 a400
	ldr      r5, [r3, r4]             ; 02241546 1d59
	movs     r4, #0xff                ; 02241548 ff24
	lsls     r4, r4, #0x18            ; 0224154A 2406
	adds     r6, r5, #0               ; 0224154C 2e1c
	ands     r6, r4                   ; 0224154E 2640
	ldr      r4, [sp, #0x44]          ; 02241550 119c
	lsrs     r4, r4, #0x10            ; 02241552 240c
	lsls     r4, r4, #0x18            ; 02241554 2406
	lsrs     r4, r4, #0x16            ; 02241556 a40d
	ldr      r5, [r3, r4]             ; 02241558 1d59
	movs     r4, #0xff                ; 0224155A ff24
	lsls     r4, r4, #0x10            ; 0224155C 2404
	ands     r4, r5                   ; 0224155E 2c40
	eors     r4, r6                   ; 02241560 7440
	mov      r5, ip                   ; 02241562 6546
	eors     r5, r4                   ; 02241564 6540
	mov      r4, lr                   ; 02241566 7446
	eors     r5, r4                   ; 02241568 6540
	ldr      r4, [sp, #0x3c]          ; 0224156A 0f9c
	eors     r4, r5                   ; 0224156C 6c40
	ldr      r5, [sp]                 ; 0224156E 009d
	lsrs     r6, r4, #0x18            ; 02241570 260e
	strb     r6, [r5, #8]             ; 02241572 2e72
	lsrs     r6, r4, #0x10            ; 02241574 260c
	strb     r6, [r5, #9]             ; 02241576 6e72
	lsrs     r6, r4, #8               ; 02241578 260a
	strb     r6, [r5, #0xa]           ; 0224157A ae72
	strb     r4, [r5, #0xb]           ; 0224157C ec72
	ldr      r5, [r0, #0xc]           ; 0224157E c568
	ldr      r0, [sp, #0x10]          ; 02241580 0498
	lsrs     r2, r2, #0x10            ; 02241582 120c
	lsls     r0, r0, #0x18            ; 02241584 0006
	lsrs     r0, r0, #0x16            ; 02241586 800d
	ldr      r0, [r3, r0]             ; 02241588 1858
	lsrs     r1, r1, #0x18            ; 0224158A 090e
	lsls     r0, r0, #0x18            ; 0224158C 0006
	lsrs     r4, r0, #0x18            ; 0224158E 040e
	ldr      r0, [sp, #0x44]          ; 02241590 1198
	lsls     r2, r2, #0x18            ; 02241592 1206
	lsrs     r0, r0, #8               ; 02241594 000a
	lsls     r0, r0, #0x18            ; 02241596 0006
	lsrs     r0, r0, #0x16            ; 02241598 800d
	ldr      r6, [r3, r0]             ; 0224159A 1e58
	movs     r0, #0xff                ; 0224159C ff20
	lsls     r0, r0, #8               ; 0224159E 0002
	lsls     r1, r1, #2               ; 022415A0 8900
	ands     r0, r6                   ; 022415A2 3040
	movs     r6, #0xff                ; 022415A4 ff26
	lsrs     r2, r2, #0x16            ; 022415A6 920d
	ldr      r1, [r3, r1]             ; 022415A8 5958
	ldr      r3, [r3, r2]             ; 022415AA 9b58
	movs     r2, #0xff                ; 022415AC ff22
	lsls     r6, r6, #0x18            ; 022415AE 3606
	lsls     r2, r2, #0x10            ; 022415B0 1204
	ands     r1, r6                   ; 022415B2 3140
	ands     r2, r3                   ; 022415B4 1a40
	eors     r1, r2                   ; 022415B6 5140
	eors     r0, r1                   ; 022415B8 4840
	eors     r0, r4                   ; 022415BA 6040
	eors     r0, r5                   ; 022415BC 6840
	ldr      r1, [sp]                 ; 022415BE 0099
	lsrs     r2, r0, #0x18            ; 022415C0 020e
	strb     r2, [r1, #0xc]           ; 022415C2 0a73
	lsrs     r2, r0, #0x10            ; 022415C4 020c
	strb     r2, [r1, #0xd]           ; 022415C6 4a73
	lsrs     r2, r0, #8               ; 022415C8 020a
	strb     r2, [r1, #0xe]           ; 022415CA 8a73
	strb     r0, [r1, #0xf]           ; 022415CC c873
	add      sp, #0x48                ; 022415CE 12b0
	pop      {r3, r4, r5, r6, r7, pc} ; 022415D0 f8bd
	.hword   0x46C0              ; 022415D2
	.word    0x0225D614          ; 022415D4
	.word    0x0225D214          ; 022415D8
	.word    0x0225F214          ; 022415DC
	.word    0x0225F614          ; 022415E0
	.word    0x0225DA14          ; 022415E4


Sub_022415E8::
; Leaf function (calls nothing)
; thumb at 0x022415E8, 0x28 bytes
; called from 1 known site(s)
	.thumb
	movs     r1, #0                   ; 022415E8 0021
	str      r1, [r0, #0x14]          ; 022415EA 4161
	str      r1, [r0, #0x10]          ; 022415EC 0161
	ldr      r1, [pc, #0x10]          ; 022415EE 0449
	str      r1, [r0]                 ; 022415F0 0160
	ldr      r1, [pc, #0x10]          ; 022415F2 0449
	str      r1, [r0, #4]             ; 022415F4 4160
	ldr      r1, [pc, #0x10]          ; 022415F6 0449
	str      r1, [r0, #8]             ; 022415F8 8160
	ldr      r1, [pc, #0x10]          ; 022415FA 0449
	str      r1, [r0, #0xc]           ; 022415FC c160
	bx       lr                       ; 022415FE 7047
	.word    0x67452301          ; 02241600
	.word    0xEFCDAB89          ; 02241604
	.word    0x98BADCFE          ; 02241608
	.word    0x10325476          ; 0224160C


Sub_02241610::
; Contains a loop
; thumb at 0x02241610, 0x78 bytes
; calls: Memcpy_02241F7C, Sub_022416DC
; called from 2 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 02241610 f8b5
	adds     r5, r0, #0               ; 02241612 051c
	adds     r7, r1, #0               ; 02241614 0f1c
	ldr      r1, [r5, #0x10]          ; 02241616 2969
	adds     r6, r2, #0               ; 02241618 161c
	lsrs     r2, r1, #3               ; 0224161A ca08
	movs     r0, #0x3f                ; 0224161C 3f20
	ands     r0, r2                   ; 0224161E 1040
	lsls     r2, r6, #3               ; 02241620 f200
	adds     r1, r1, r2               ; 02241622 8918
	str      r1, [r5, #0x10]          ; 02241624 2961
	cmp      r1, r2                   ; 02241626 9142
	bhs      .loc_02241630            ; 02241628 02d2
	ldr      r1, [r5, #0x14]          ; 0224162A 6969
	adds     r1, r1, #1               ; 0224162C 491c
	str      r1, [r5, #0x14]          ; 0224162E 6961
.loc_02241630:
	ldr      r2, [r5, #0x14]          ; 02241630 6a69
	lsrs     r1, r6, #0x1d            ; 02241632 710f
	adds     r1, r2, r1               ; 02241634 5118
	str      r1, [r5, #0x14]          ; 02241636 6961
	movs     r1, #0x40                ; 02241638 4021
	subs     r4, r1, r0               ; 0224163A 0c1a
	cmp      r6, r4                   ; 0224163C a642
	blo      .loc_02241676            ; 0224163E 1ad3
	adds     r1, r5, #0               ; 02241640 291c
	adds     r1, #0x18                ; 02241642 1831
	adds     r0, r1, r0               ; 02241644 0818
	adds     r1, r7, #0               ; 02241646 391c
	adds     r2, r4, #0               ; 02241648 221c
	bl       Memcpy_02241F7C          ; 0224164A 00f097fc
	adds     r1, r5, #0               ; 0224164E 291c
	adds     r0, r5, #0               ; 02241650 281c
	adds     r1, #0x18                ; 02241652 1831
	bl       Sub_022416DC             ; 02241654 00f042f8
	adds     r0, r4, #0               ; 02241658 201c
	adds     r0, #0x3f                ; 0224165A 3f30
	cmp      r0, r6                   ; 0224165C b042
	bhs      .loc_02241672            ; 0224165E 08d2
.loc_02241660:
	adds     r0, r5, #0               ; 02241660 281c
	adds     r1, r7, r4               ; 02241662 3919
	bl       Sub_022416DC             ; 02241664 00f03af8
	adds     r4, #0x40                ; 02241668 4034
	adds     r0, r4, #0               ; 0224166A 201c
	adds     r0, #0x3f                ; 0224166C 3f30
	cmp      r0, r6                   ; 0224166E b042
	blo      .loc_02241660            ; 02241670 f6d3
.loc_02241672:
	movs     r0, #0                   ; 02241672 0020
	b        .loc_02241678            ; 02241674 00e0
.loc_02241676:
	movs     r4, #0                   ; 02241676 0024
.loc_02241678:
	adds     r5, #0x18                ; 02241678 1835
	adds     r0, r5, r0               ; 0224167A 2818
	adds     r1, r7, r4               ; 0224167C 3919
	subs     r2, r6, r4               ; 0224167E 321b
	bl       Memcpy_02241F7C          ; 02241680 00f07cfc
	pop      {r3, r4, r5, r6, r7, pc} ; 02241684 f8bd
	.hword   0x0000              ; 02241686


Sub_02241688::
; General logic (not yet identified)
; thumb at 0x02241688, 0x54 bytes
; calls: Memcpy_02241F24, Sub_02241610, Memset_02241F94
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, lr}         ; 02241688 38b5
	sub      sp, #8                   ; 0224168A 82b0
	adds     r5, r0, #0               ; 0224168C 051c
	adds     r4, r1, #0               ; 0224168E 0c1c
	add      r0, sp, #0               ; 02241690 00a8
	adds     r1, #0x10                ; 02241692 1031
	movs     r2, #8                   ; 02241694 0822
	bl       Memcpy_02241F24          ; 02241696 00f045fc
	ldr      r0, [r4, #0x10]          ; 0224169A 2069
	lsrs     r1, r0, #3               ; 0224169C c108
	movs     r0, #0x3f                ; 0224169E 3f20
	ands     r1, r0                   ; 022416A0 0140
	cmp      r1, #0x38                ; 022416A2 3829
	bhs      .loc_022416AA            ; 022416A4 01d2
	movs     r0, #0x38                ; 022416A6 3820
	b        .loc_022416AC            ; 022416A8 00e0
.loc_022416AA:
	movs     r0, #0x78                ; 022416AA 7820
.loc_022416AC:
	subs     r2, r0, r1               ; 022416AC 421a
	; ptr 0x022605E8
	ldr      r1, [pc, #0x28]          ; 022416AE 0a49
	adds     r0, r4, #0               ; 022416B0 201c
	bl       Sub_02241610             ; 022416B2 fff7adff
	adds     r0, r4, #0               ; 022416B6 201c
	add      r1, sp, #0               ; 022416B8 00a9
	movs     r2, #8                   ; 022416BA 0822
	bl       Sub_02241610             ; 022416BC fff7a8ff
	adds     r0, r5, #0               ; 022416C0 281c
	adds     r1, r4, #0               ; 022416C2 211c
	movs     r2, #0x10                ; 022416C4 1022
	bl       Memcpy_02241F24          ; 022416C6 00f02dfc
	adds     r0, r4, #0               ; 022416CA 201c
	movs     r1, #0                   ; 022416CC 0021
	movs     r2, #0x58                ; 022416CE 5822
	bl       Memset_02241F94          ; 022416D0 00f060fc
	add      sp, #8                   ; 022416D4 02b0
	pop      {r3, r4, r5, pc}         ; 022416D6 38bd
	.word    0x022605E8          ; 022416D8


Sub_022416DC::
; General logic (not yet identified)
; thumb at 0x022416DC, 0x848 bytes
; calls: Memcpy_02241F50, Memset_02241F94
; called from 1 known site(s)
	.thumb
	push     {r4, r5, r6, r7, lr}     ; 022416DC f0b5
	sub      sp, #0x84                ; 022416DE a1b0
	adds     r7, r0, #0               ; 022416E0 071c
	ldr      r0, [r7]                 ; 022416E2 3868
	movs     r2, #0x40                ; 022416E4 4022
	str      r0, [sp]                 ; 022416E6 0090
	add      r0, sp, #0x44            ; 022416E8 11a8
	ldr      r4, [r7, #4]             ; 022416EA 7c68
	ldr      r5, [r7, #8]             ; 022416EC bd68
	ldr      r6, [r7, #0xc]           ; 022416EE fe68
	bl       Memcpy_02241F50          ; 022416F0 00f02efc
	ldr      r0, [sp, #0x44]          ; 022416F4 1198
	adds     r1, r4, #0               ; 022416F6 211c
	str      r0, [sp, #4]             ; 022416F8 0190
	mvns     r0, r4                   ; 022416FA e043
	ands     r1, r5                   ; 022416FC 2940
	ands     r0, r6                   ; 022416FE 3040
	orrs     r1, r0                   ; 02241700 0143
	ldr      r0, [sp, #4]             ; 02241702 0198
	adds     r1, r0, r1               ; 02241704 4118
	ldr      r0, [pc, #0x3ac]         ; 02241706 eb48
	subs     r1, r1, r0               ; 02241708 091a
	ldr      r0, [sp]                 ; 0224170A 0098
	adds     r0, r0, r1               ; 0224170C 4018
	lsls     r1, r0, #7               ; 0224170E c101
	lsrs     r0, r0, #0x19            ; 02241710 400e
	orrs     r0, r1                   ; 02241712 0843
	adds     r3, r0, r4               ; 02241714 0319
	ldr      r0, [sp, #0x48]          ; 02241716 1298
	mvns     r1, r3                   ; 02241718 d943
	str      r0, [sp, #8]             ; 0224171A 0290
	adds     r0, r3, #0               ; 0224171C 181c
	ands     r0, r4                   ; 0224171E 2040
	ands     r1, r5                   ; 02241720 2940
	orrs     r1, r0                   ; 02241722 0143
	ldr      r0, [sp, #8]             ; 02241724 0298
	adds     r1, r0, r1               ; 02241726 4118
	ldr      r0, [pc, #0x38c]         ; 02241728 e348
	subs     r0, r1, r0               ; 0224172A 081a
	adds     r0, r6, r0               ; 0224172C 3018
	lsls     r1, r0, #0xc             ; 0224172E 0103
	lsrs     r0, r0, #0x14            ; 02241730 000d
	orrs     r0, r1                   ; 02241732 0843
	adds     r2, r0, r3               ; 02241734 c218
	ldr      r0, [sp, #0x4c]          ; 02241736 1398
	mvns     r1, r2                   ; 02241738 d143
	str      r0, [sp, #0xc]           ; 0224173A 0390
	adds     r0, r2, #0               ; 0224173C 101c
	ands     r0, r3                   ; 0224173E 1840
	ands     r1, r4                   ; 02241740 2140
	orrs     r1, r0                   ; 02241742 0143
	ldr      r0, [sp, #0xc]           ; 02241744 0398
	adds     r1, r0, r1               ; 02241746 4118
	ldr      r0, [pc, #0x370]         ; 02241748 dc48
	adds     r0, r1, r0               ; 0224174A 0818
	adds     r0, r5, r0               ; 0224174C 2818
	lsls     r1, r0, #0x11            ; 0224174E 4104
	lsrs     r0, r0, #0xf             ; 02241750 c00b
	orrs     r0, r1                   ; 02241752 0843
	adds     r1, r0, r2               ; 02241754 8118
	ldr      r0, [sp, #0x50]          ; 02241756 1498
	mvns     r5, r1                   ; 02241758 cd43
	str      r0, [sp, #0x10]          ; 0224175A 0490
	adds     r0, r1, #0               ; 0224175C 081c
	ands     r0, r2                   ; 0224175E 1040
	ands     r5, r3                   ; 02241760 1d40
	orrs     r5, r0                   ; 02241762 0543
	ldr      r0, [sp, #0x10]          ; 02241764 0498
	adds     r5, r0, r5               ; 02241766 4519
	ldr      r0, [pc, #0x354]         ; 02241768 d548
	subs     r0, r5, r0               ; 0224176A 281a
	adds     r0, r4, r0               ; 0224176C 2018
	lsls     r4, r0, #0x16            ; 0224176E 8405
	lsrs     r0, r0, #0xa             ; 02241770 800a
	orrs     r0, r4                   ; 02241772 2043
	ldr      r4, [sp, #0x54]          ; 02241774 159c
	adds     r0, r0, r1               ; 02241776 4018
	str      r4, [sp, #0x14]          ; 02241778 0594
	adds     r4, r0, #0               ; 0224177A 041c
	mvns     r5, r0                   ; 0224177C c543
	ands     r4, r1                   ; 0224177E 0c40
	ands     r5, r2                   ; 02241780 1540
	orrs     r5, r4                   ; 02241782 2543
	ldr      r4, [sp, #0x14]          ; 02241784 059c
	adds     r5, r4, r5               ; 02241786 6519
	ldr      r4, [pc, #0x338]         ; 02241788 ce4c
	subs     r4, r5, r4               ; 0224178A 2c1b
	adds     r3, r3, r4               ; 0224178C 1b19
	lsls     r4, r3, #7               ; 0224178E dc01
	lsrs     r3, r3, #0x19            ; 02241790 5b0e
	orrs     r3, r4                   ; 02241792 2343
	ldr      r4, [sp, #0x58]          ; 02241794 169c
	adds     r3, r3, r0               ; 02241796 1b18
	str      r4, [sp, #0x18]          ; 02241798 0694
	adds     r4, r3, #0               ; 0224179A 1c1c
	mvns     r5, r3                   ; 0224179C dd43
	ands     r4, r0                   ; 0224179E 0440
	ands     r5, r1                   ; 022417A0 0d40
	orrs     r5, r4                   ; 022417A2 2543
	ldr      r4, [sp, #0x18]          ; 022417A4 069c
	adds     r5, r4, r5               ; 022417A6 6519
	ldr      r4, [pc, #0x31c]         ; 022417A8 c74c
	adds     r4, r5, r4               ; 022417AA 2c19
	adds     r2, r2, r4               ; 022417AC 1219
	lsls     r4, r2, #0xc             ; 022417AE 1403
	lsrs     r2, r2, #0x14            ; 022417B0 120d
	orrs     r2, r4                   ; 022417B2 2243
	ldr      r4, [sp, #0x5c]          ; 022417B4 179c
	adds     r2, r2, r3               ; 022417B6 d218
	str      r4, [sp, #0x1c]          ; 022417B8 0794
	adds     r4, r2, #0               ; 022417BA 141c
	mvns     r5, r2                   ; 022417BC d543
	ands     r4, r3                   ; 022417BE 1c40
	ands     r5, r0                   ; 022417C0 0540
	orrs     r5, r4                   ; 022417C2 2543
	ldr      r4, [sp, #0x1c]          ; 022417C4 079c
	adds     r5, r4, r5               ; 022417C6 6519
	ldr      r4, [pc, #0x300]         ; 022417C8 c04c
	subs     r4, r5, r4               ; 022417CA 2c1b
	adds     r1, r1, r4               ; 022417CC 0919
	lsls     r4, r1, #0x11            ; 022417CE 4c04
	lsrs     r1, r1, #0xf             ; 022417D0 c90b
	orrs     r1, r4                   ; 022417D2 2143
	ldr      r4, [sp, #0x60]          ; 022417D4 189c
	adds     r1, r1, r2               ; 022417D6 8918
	str      r4, [sp, #0x20]          ; 022417D8 0894
	adds     r4, r1, #0               ; 022417DA 0c1c
	mvns     r5, r1                   ; 022417DC cd43
	ands     r4, r2                   ; 022417DE 1440
	ands     r5, r3                   ; 022417E0 1d40
	orrs     r5, r4                   ; 022417E2 2543
	ldr      r4, [sp, #0x20]          ; 022417E4 089c
	adds     r5, r4, r5               ; 022417E6 6519
	ldr      r4, [pc, #0x2e4]         ; 022417E8 b94c
	subs     r4, r5, r4               ; 022417EA 2c1b
	adds     r0, r0, r4               ; 022417EC 0019
	lsls     r4, r0, #0x16            ; 022417EE 8405
	lsrs     r0, r0, #0xa             ; 022417F0 800a
	orrs     r0, r4                   ; 022417F2 2043
	ldr      r4, [sp, #0x64]          ; 022417F4 199c
	adds     r0, r0, r1               ; 022417F6 4018
	str      r4, [sp, #0x24]          ; 022417F8 0994
	adds     r4, r0, #0               ; 022417FA 041c
	mvns     r5, r0                   ; 022417FC c543
	ands     r4, r1                   ; 022417FE 0c40
	ands     r5, r2                   ; 02241800 1540
	orrs     r5, r4                   ; 02241802 2543
	ldr      r4, [sp, #0x24]          ; 02241804 099c
	adds     r5, r4, r5               ; 02241806 6519
	ldr      r4, [pc, #0x2c8]         ; 02241808 b24c
	adds     r4, r5, r4               ; 0224180A 2c19
	adds     r3, r3, r4               ; 0224180C 1b19
	lsls     r4, r3, #7               ; 0224180E dc01
	lsrs     r3, r3, #0x19            ; 02241810 5b0e
	orrs     r3, r4                   ; 02241812 2343
	ldr      r4, [sp, #0x68]          ; 02241814 1a9c
	adds     r3, r3, r0               ; 02241816 1b18
	str      r4, [sp, #0x28]          ; 02241818 0a94
	adds     r4, r3, #0               ; 0224181A 1c1c
	mvns     r5, r3                   ; 0224181C dd43
	ands     r4, r0                   ; 0224181E 0440
	ands     r5, r1                   ; 02241820 0d40
	orrs     r5, r4                   ; 02241822 2543
	ldr      r4, [sp, #0x28]          ; 02241824 0a9c
	adds     r5, r4, r5               ; 02241826 6519
	ldr      r4, [pc, #0x2ac]         ; 02241828 ab4c
	subs     r4, r5, r4               ; 0224182A 2c1b
	adds     r2, r2, r4               ; 0224182C 1219
	lsls     r4, r2, #0xc             ; 0224182E 1403
	lsrs     r2, r2, #0x14            ; 02241830 120d
	orrs     r2, r4                   ; 02241832 2243
	ldr      r4, [sp, #0x6c]          ; 02241834 1b9c
	adds     r2, r2, r3               ; 02241836 d218
	str      r4, [sp, #0x2c]          ; 02241838 0b94
	adds     r4, r2, #0               ; 0224183A 141c
	mvns     r5, r2                   ; 0224183C d543
	ands     r4, r3                   ; 0224183E 1c40
	ands     r5, r0                   ; 02241840 0540
	orrs     r5, r4                   ; 02241842 2543
	ldr      r4, [sp, #0x2c]          ; 02241844 0b9c
	adds     r5, r4, r5               ; 02241846 6519
	ldr      r4, [pc, #0x290]         ; 02241848 a44c
	subs     r4, r5, r4               ; 0224184A 2c1b
	adds     r1, r1, r4               ; 0224184C 0919
	lsls     r4, r1, #0x11            ; 0224184E 4c04
	lsrs     r1, r1, #0xf             ; 02241850 c90b
	orrs     r1, r4                   ; 02241852 2143
	ldr      r4, [sp, #0x70]          ; 02241854 1c9c
	adds     r1, r1, r2               ; 02241856 8918
	str      r4, [sp, #0x30]          ; 02241858 0c94
	adds     r4, r1, #0               ; 0224185A 0c1c
	mvns     r5, r1                   ; 0224185C cd43
	ands     r4, r2                   ; 0224185E 1440
	ands     r5, r3                   ; 02241860 1d40
	orrs     r5, r4                   ; 02241862 2543
	ldr      r4, [sp, #0x30]          ; 02241864 0c9c
	adds     r5, r4, r5               ; 02241866 6519
	ldr      r4, [pc, #0x274]         ; 02241868 9d4c
	subs     r4, r5, r4               ; 0224186A 2c1b
	adds     r0, r0, r4               ; 0224186C 0019
	lsls     r4, r0, #0x16            ; 0224186E 8405
	lsrs     r0, r0, #0xa             ; 02241870 800a
	orrs     r0, r4                   ; 02241872 2043
	adds     r0, r0, r1               ; 02241874 4018
	ldr      r4, [sp, #0x74]          ; 02241876 1d9c
	mvns     r5, r0                   ; 02241878 c543
	str      r4, [sp, #0x34]          ; 0224187A 0d94
	adds     r4, r0, #0               ; 0224187C 041c
	ands     r4, r1                   ; 0224187E 0c40
	ands     r5, r2                   ; 02241880 1540
	orrs     r5, r4                   ; 02241882 2543
	ldr      r4, [sp, #0x34]          ; 02241884 0d9c
	adds     r5, r4, r5               ; 02241886 6519
	ldr      r4, [pc, #0x258]         ; 02241888 964c
	adds     r4, r5, r4               ; 0224188A 2c19
	adds     r3, r3, r4               ; 0224188C 1b19
	lsls     r4, r3, #7               ; 0224188E dc01
	lsrs     r3, r3, #0x19            ; 02241890 5b0e
	orrs     r3, r4                   ; 02241892 2343
	adds     r4, r3, r0               ; 02241894 1c18
	ldr      r3, [sp, #0x78]          ; 02241896 1e9b
	mvns     r5, r4                   ; 02241898 e543
	str      r3, [sp, #0x38]          ; 0224189A 0e93
	adds     r3, r4, #0               ; 0224189C 231c
	ands     r3, r0                   ; 0224189E 0340
	ands     r5, r1                   ; 022418A0 0d40
	orrs     r5, r3                   ; 022418A2 1d43
	ldr      r3, [sp, #0x38]          ; 022418A4 0e9b
	adds     r5, r3, r5               ; 022418A6 5d19
	ldr      r3, [pc, #0x23c]         ; 022418A8 8f4b
	subs     r3, r5, r3               ; 022418AA eb1a
	adds     r2, r2, r3               ; 022418AC d218
	lsls     r3, r2, #0xc             ; 022418AE 1303
	lsrs     r2, r2, #0x14            ; 022418B0 120d
	orrs     r2, r3                   ; 022418B2 1a43
	adds     r3, r2, r4               ; 022418B4 1319
	mvns     r2, r3                   ; 022418B6 da43
	str      r2, [sp, #0x3c]          ; 022418B8 0f92
	ldr      r2, [sp, #0x7c]          ; 022418BA 1f9a
	ldr      r5, [sp, #0x3c]          ; 022418BC 0f9d
	str      r2, [sp, #0x40]          ; 022418BE 1092
	adds     r2, r3, #0               ; 022418C0 1a1c
	ands     r2, r4                   ; 022418C2 2240
	ands     r5, r0                   ; 022418C4 0540
	orrs     r5, r2                   ; 022418C6 1543
	ldr      r2, [sp, #0x40]          ; 022418C8 109a
	adds     r5, r2, r5               ; 022418CA 5519
	ldr      r2, [pc, #0x21c]         ; 022418CC 874a
	subs     r2, r5, r2               ; 022418CE aa1a
	adds     r1, r1, r2               ; 022418D0 8918
	lsls     r2, r1, #0x11            ; 022418D2 4a04
	lsrs     r1, r1, #0xf             ; 022418D4 c90b
	orrs     r1, r2                   ; 022418D6 1143
	adds     r2, r1, r3               ; 022418D8 ca18
	ldr      r1, [sp, #0x80]          ; 022418DA 2099
	adds     r5, r2, #0               ; 022418DC 151c
	mvns     r6, r2                   ; 022418DE d643
	mov      ip, r1                   ; 022418E0 8c46
	adds     r1, r6, #0               ; 022418E2 311c
	ands     r5, r3                   ; 022418E4 1d40
	ands     r1, r4                   ; 022418E6 2140
	orrs     r5, r1                   ; 022418E8 0d43
	mov      r1, ip                   ; 022418EA 6146
	adds     r5, r1, r5               ; 022418EC 4d19
	ldr      r1, [pc, #0x200]         ; 022418EE 8049
	adds     r1, r5, r1               ; 022418F0 6918
	adds     r0, r0, r1               ; 022418F2 4018
	lsls     r1, r0, #0x16            ; 022418F4 8105
	lsrs     r0, r0, #0xa             ; 022418F6 800a
	orrs     r0, r1                   ; 022418F8 0843
	adds     r1, r0, r2               ; 022418FA 8118
	ldr      r5, [sp, #0x3c]          ; 022418FC 0f9d
	adds     r0, r1, #0               ; 022418FE 081c
	ands     r0, r3                   ; 02241900 1840
	ands     r5, r2                   ; 02241902 1540
	orrs     r5, r0                   ; 02241904 0543
	ldr      r0, [sp, #8]             ; 02241906 0298
	adds     r5, r0, r5               ; 02241908 4519
	ldr      r0, [pc, #0x1e8]         ; 0224190A 7a48
	subs     r0, r5, r0               ; 0224190C 281a
	adds     r0, r4, r0               ; 0224190E 2018
	lsls     r4, r0, #5               ; 02241910 4401
	lsrs     r0, r0, #0x1b            ; 02241912 c00e
	orrs     r0, r4                   ; 02241914 2043
	adds     r0, r0, r1               ; 02241916 4018
	adds     r4, r0, #0               ; 02241918 041c
	adds     r5, r1, #0               ; 0224191A 0d1c
	ands     r4, r2                   ; 0224191C 1440
	bics     r5, r2                   ; 0224191E 9543
	orrs     r5, r4                   ; 02241920 2543
	ldr      r4, [sp, #0x1c]          ; 02241922 079c
	adds     r5, r4, r5               ; 02241924 6519
	ldr      r4, [pc, #0x1d0]         ; 02241926 744c
	subs     r4, r5, r4               ; 02241928 2c1b
	adds     r3, r3, r4               ; 0224192A 1b19
	lsls     r4, r3, #9               ; 0224192C 5c02
	lsrs     r3, r3, #0x17            ; 0224192E db0d
	orrs     r3, r4                   ; 02241930 2343
	adds     r3, r3, r0               ; 02241932 1b18
	adds     r4, r3, #0               ; 02241934 1c1c
	mvns     r5, r1                   ; 02241936 cd43
	ands     r4, r1                   ; 02241938 0c40
	ands     r5, r0                   ; 0224193A 0540
	orrs     r5, r4                   ; 0224193C 2543
	ldr      r4, [sp, #0x30]          ; 0224193E 0c9c
	adds     r5, r4, r5               ; 02241940 6519
	ldr      r4, [pc, #0x1b8]         ; 02241942 6e4c
	adds     r4, r5, r4               ; 02241944 2c19
	adds     r2, r2, r4               ; 02241946 1219
	lsls     r4, r2, #0xe             ; 02241948 9403
	lsrs     r2, r2, #0x12            ; 0224194A 920c
	orrs     r2, r4                   ; 0224194C 2243
	adds     r2, r2, r3               ; 0224194E d218
	adds     r4, r2, #0               ; 02241950 141c
	mvns     r5, r0                   ; 02241952 c543
	ands     r4, r0                   ; 02241954 0440
	ands     r5, r3                   ; 02241956 1d40
	orrs     r5, r4                   ; 02241958 2543
	ldr      r4, [sp, #4]             ; 0224195A 019c
	adds     r5, r4, r5               ; 0224195C 6519
	ldr      r4, [pc, #0x1a0]         ; 0224195E 684c
	subs     r4, r5, r4               ; 02241960 2c1b
	adds     r1, r1, r4               ; 02241962 0919
	lsls     r4, r1, #0x14            ; 02241964 0c05
	lsrs     r1, r1, #0xc             ; 02241966 090b
	orrs     r1, r4                   ; 02241968 2143
	adds     r1, r1, r2               ; 0224196A 8918
	adds     r4, r1, #0               ; 0224196C 0c1c
	mvns     r5, r3                   ; 0224196E dd43
	ands     r4, r3                   ; 02241970 1c40
	ands     r5, r2                   ; 02241972 1540
	orrs     r5, r4                   ; 02241974 2543
	ldr      r4, [sp, #0x18]          ; 02241976 069c
	adds     r5, r4, r5               ; 02241978 6519
	ldr      r4, [pc, #0x188]         ; 0224197A 624c
	subs     r4, r5, r4               ; 0224197C 2c1b
	adds     r0, r0, r4               ; 0224197E 0019
	lsls     r4, r0, #5               ; 02241980 4401
	lsrs     r0, r0, #0x1b            ; 02241982 c00e
	orrs     r0, r4                   ; 02241984 2043
	adds     r4, r0, r1               ; 02241986 4418
	adds     r0, r4, #0               ; 02241988 201c
	mvns     r5, r2                   ; 0224198A d543
	ands     r0, r2                   ; 0224198C 1040
	ands     r5, r1                   ; 0224198E 0d40
	orrs     r5, r0                   ; 02241990 0543
	ldr      r0, [sp, #0x2c]          ; 02241992 0b98
	adds     r5, r0, r5               ; 02241994 4519
	ldr      r0, [pc, #0x170]         ; 02241996 5c48
	adds     r0, r5, r0               ; 02241998 2818
	adds     r0, r3, r0               ; 0224199A 1818
	lsls     r3, r0, #9               ; 0224199C 4302
	lsrs     r0, r0, #0x17            ; 0224199E c00d
	orrs     r0, r3                   ; 022419A0 1843
	adds     r3, r0, r4               ; 022419A2 0319
	adds     r0, r3, #0               ; 022419A4 181c
	mvns     r5, r1                   ; 022419A6 cd43
	ands     r0, r1                   ; 022419A8 0840
	ands     r5, r4                   ; 022419AA 2540
	orrs     r5, r0                   ; 022419AC 0543
	mov      r0, ip                   ; 022419AE 6046
	adds     r5, r0, r5               ; 022419B0 4519
	ldr      r0, [pc, #0x158]         ; 022419B2 5648
	subs     r0, r5, r0               ; 022419B4 281a
	adds     r0, r2, r0               ; 022419B6 1018
	lsls     r2, r0, #0xe             ; 022419B8 8203
	lsrs     r0, r0, #0x12            ; 022419BA 800c
	orrs     r0, r2                   ; 022419BC 1043
	adds     r0, r0, r3               ; 022419BE c018
	adds     r2, r0, #0               ; 022419C0 021c
	mvns     r5, r4                   ; 022419C2 e543
	ands     r2, r4                   ; 022419C4 2240
	ands     r5, r3                   ; 022419C6 1d40
	orrs     r5, r2                   ; 022419C8 1543
	ldr      r2, [sp, #0x14]          ; 022419CA 059a
	adds     r5, r2, r5               ; 022419CC 5519
	ldr      r2, [pc, #0x140]         ; 022419CE 504a
	subs     r2, r5, r2               ; 022419D0 aa1a
	adds     r1, r1, r2               ; 022419D2 8918
	lsls     r2, r1, #0x14            ; 022419D4 0a05
	lsrs     r1, r1, #0xc             ; 022419D6 090b
	orrs     r1, r2                   ; 022419D8 1143
	adds     r5, r1, r0               ; 022419DA 0d18
	adds     r1, r5, #0               ; 022419DC 291c
	mvns     r2, r3                   ; 022419DE da43
	ands     r1, r3                   ; 022419E0 1940
	ands     r2, r0                   ; 022419E2 0240
	orrs     r2, r1                   ; 022419E4 0a43
	ldr      r1, [sp, #0x28]          ; 022419E6 0a99
	adds     r2, r1, r2               ; 022419E8 8a18
	ldr      r1, [pc, #0x128]         ; 022419EA 4a49
	adds     r1, r2, r1               ; 022419EC 5118
	adds     r1, r4, r1               ; 022419EE 6118
	lsls     r2, r1, #5               ; 022419F0 4a01
	lsrs     r1, r1, #0x1b            ; 022419F2 c90e
	orrs     r1, r2                   ; 022419F4 1143
	adds     r2, r1, r5               ; 022419F6 4a19
	adds     r1, r2, #0               ; 022419F8 111c
	mvns     r4, r0                   ; 022419FA c443
	ands     r1, r0                   ; 022419FC 0140
	ands     r4, r5                   ; 022419FE 2c40
	orrs     r4, r1                   ; 02241A00 0c43
	ldr      r1, [sp, #0x40]          ; 02241A02 1099
	adds     r4, r1, r4               ; 02241A04 0c19
	ldr      r1, [pc, #0x110]         ; 02241A06 4449
	subs     r1, r4, r1               ; 02241A08 611a
	adds     r1, r3, r1               ; 02241A0A 5918
	lsls     r3, r1, #9               ; 02241A0C 4b02
	lsrs     r1, r1, #0x17            ; 02241A0E c90d
	orrs     r1, r3                   ; 02241A10 1943
	adds     r1, r1, r2               ; 02241A12 8918
	adds     r3, r1, #0               ; 02241A14 0b1c
	mvns     r4, r5                   ; 02241A16 ec43
	ands     r3, r5                   ; 02241A18 2b40
	ands     r4, r2                   ; 02241A1A 1440
	orrs     r4, r3                   ; 02241A1C 1c43
	ldr      r3, [sp, #0x10]          ; 02241A1E 049b
	adds     r4, r3, r4               ; 02241A20 1c19
	ldr      r3, [pc, #0xf8]          ; 02241A22 3e4b
	subs     r3, r4, r3               ; 02241A24 e31a
	adds     r0, r0, r3               ; 02241A26 c018
	lsls     r3, r0, #0xe             ; 02241A28 8303
	lsrs     r0, r0, #0x12            ; 02241A2A 800c
	orrs     r0, r3                   ; 02241A2C 1843
	adds     r4, r0, r1               ; 02241A2E 4418
	adds     r0, r4, #0               ; 02241A30 201c
	mvns     r3, r2                   ; 02241A32 d343
	ands     r0, r2                   ; 02241A34 1040
	ands     r3, r1                   ; 02241A36 0b40
	orrs     r3, r0                   ; 02241A38 0343
	ldr      r0, [sp, #0x24]          ; 02241A3A 0998
	adds     r3, r0, r3               ; 02241A3C c318
	ldr      r0, [pc, #0xe0]          ; 02241A3E 3848
	adds     r0, r3, r0               ; 02241A40 1818
	adds     r0, r5, r0               ; 02241A42 2818
	lsls     r3, r0, #0x14            ; 02241A44 0305
	lsrs     r0, r0, #0xc             ; 02241A46 000b
	orrs     r0, r3                   ; 02241A48 1843
	adds     r3, r0, r4               ; 02241A4A 0319
	adds     r0, r3, #0               ; 02241A4C 181c
	mvns     r5, r1                   ; 02241A4E cd43
	ands     r0, r1                   ; 02241A50 0840
	ands     r5, r4                   ; 02241A52 2540
	orrs     r5, r0                   ; 02241A54 0543
	ldr      r0, [sp, #0x38]          ; 02241A56 0e98
	adds     r5, r0, r5               ; 02241A58 4519
	ldr      r0, [pc, #0xc8]          ; 02241A5A 3248
	subs     r0, r5, r0               ; 02241A5C 281a
	adds     r0, r2, r0               ; 02241A5E 1018
	lsls     r2, r0, #5               ; 02241A60 4201
	lsrs     r0, r0, #0x1b            ; 02241A62 c00e
	orrs     r0, r2                   ; 02241A64 1043
	adds     r0, r0, r3               ; 02241A66 c018
	adds     r2, r0, #0               ; 02241A68 021c
	mvns     r5, r4                   ; 02241A6A e543
	ands     r2, r4                   ; 02241A6C 2240
	ands     r5, r3                   ; 02241A6E 1d40
	orrs     r5, r2                   ; 02241A70 1543
	ldr      r2, [sp, #0xc]           ; 02241A72 039a
	adds     r5, r2, r5               ; 02241A74 5519
	ldr      r2, [pc, #0xb0]          ; 02241A76 2c4a
	subs     r2, r5, r2               ; 02241A78 aa1a
	adds     r1, r1, r2               ; 02241A7A 8918
	lsls     r2, r1, #9               ; 02241A7C 4a02
	lsrs     r1, r1, #0x17            ; 02241A7E c90d
	orrs     r1, r2                   ; 02241A80 1143
	adds     r5, r1, r0               ; 02241A82 0d18
	adds     r1, r5, #0               ; 02241A84 291c
	mvns     r2, r3                   ; 02241A86 da43
	ands     r1, r3                   ; 02241A88 1940
	ands     r2, r0                   ; 02241A8A 0240
	orrs     r2, r1                   ; 02241A8C 0a43
	ldr      r1, [sp, #0x20]          ; 02241A8E 0899
	adds     r2, r1, r2               ; 02241A90 8a18
	ldr      r1, [pc, #0x98]          ; 02241A92 2649
	adds     r1, r2, r1               ; 02241A94 5118
	adds     r1, r4, r1               ; 02241A96 6118
	lsls     r2, r1, #0xe             ; 02241A98 8a03
	lsrs     r1, r1, #0x12            ; 02241A9A 890c
	orrs     r1, r2                   ; 02241A9C 1143
	adds     r2, r1, r5               ; 02241A9E 4a19
	adds     r1, r2, #0               ; 02241AA0 111c
	mvns     r4, r0                   ; 02241AA2 c443
	ands     r1, r0                   ; 02241AA4 0140
	ands     r4, r5                   ; 02241AA6 2c40
	orrs     r4, r1                   ; 02241AA8 0c43
	ldr      r1, [sp, #0x34]          ; 02241AAA 0d99
	adds     r4, r1, r4               ; 02241AAC 0c19
	ldr      r1, [pc, #0x80]          ; 02241AAE 2049
	b        .loc_02241B34            ; 02241AB0 40e0
	.hword   0x46C0              ; 02241AB2
	.word    0x28955B88          ; 02241AB4
	.word    0x173848AA          ; 02241AB8
	.word    0x242070DB          ; 02241ABC
	.word    0x3E423112          ; 02241AC0
	.word    0x0A83F051          ; 02241AC4
	.word    0x4787C62A          ; 02241AC8
	.word    0x57CFB9ED          ; 02241ACC
	.word    0x02B96AFF          ; 02241AD0
	.word    0x698098D8          ; 02241AD4
	.word    0x74BB0851          ; 02241AD8
	.word    0x0000A44F          ; 02241ADC
	.word    0x76A32842          ; 02241AE0
	.word    0x6B901122          ; 02241AE4
	.word    0x02678E6D          ; 02241AE8
	.word    0x5986BC72          ; 02241AEC
	.word    0x49B40821          ; 02241AF0
	.word    0x09E1DA9E          ; 02241AF4
	.word    0x3FBF4CC0          ; 02241AF8
	.word    0x265E5A51          ; 02241AFC
	.word    0x16493856          ; 02241B00
	.word    0x29D0EFA3          ; 02241B04
	.word    0x02441453          ; 02241B08
	.word    0x275E197F          ; 02241B0C
	.word    0x182C0438          ; 02241B10
	.word    0x21E1CDE6          ; 02241B14
	.word    0x3CC8F82A          ; 02241B18
	.word    0x0B2AF279          ; 02241B1C
	.word    0x455A14ED          ; 02241B20
	.word    0x561C16FB          ; 02241B24
	.word    0x03105C08          ; 02241B28
	.word    0x676F02D9          ; 02241B2C
	.word    0x72D5B376          ; 02241B30
.loc_02241B34:
	subs     r1, r4, r1               ; 02241B34 611a
	adds     r1, r3, r1               ; 02241B36 5918
	lsls     r3, r1, #0x14            ; 02241B38 0b05
	lsrs     r1, r1, #0xc             ; 02241B3A 090b
	orrs     r1, r3                   ; 02241B3C 1943
	adds     r1, r1, r2               ; 02241B3E 8918
	adds     r3, r1, #0               ; 02241B40 0b1c
	eors     r3, r2                   ; 02241B42 5340
	adds     r4, r5, #0               ; 02241B44 2c1c
	eors     r4, r3                   ; 02241B46 5c40
	ldr      r3, [sp, #0x18]          ; 02241B48 069b
	adds     r4, r3, r4               ; 02241B4A 1c19
	ldr      r3, [pc, #0x354]         ; 02241B4C d54b
	subs     r3, r4, r3               ; 02241B4E e31a
	adds     r0, r0, r3               ; 02241B50 c018
	lsls     r3, r0, #4               ; 02241B52 0301
	lsrs     r0, r0, #0x1c            ; 02241B54 000f
	orrs     r0, r3                   ; 02241B56 1843
	adds     r4, r0, r1               ; 02241B58 4418
	adds     r0, r4, #0               ; 02241B5A 201c
	eors     r0, r1                   ; 02241B5C 4840
	adds     r3, r2, #0               ; 02241B5E 131c
	eors     r3, r0                   ; 02241B60 4340
	ldr      r0, [sp, #0x24]          ; 02241B62 0998
	adds     r3, r0, r3               ; 02241B64 c318
	ldr      r0, [pc, #0x340]         ; 02241B66 d048
	subs     r0, r3, r0               ; 02241B68 181a
	adds     r0, r5, r0               ; 02241B6A 2818
	lsls     r3, r0, #0xb             ; 02241B6C c302
	lsrs     r0, r0, #0x15            ; 02241B6E 400d
	orrs     r0, r3                   ; 02241B70 1843
	adds     r3, r0, r4               ; 02241B72 0319
	adds     r0, r3, #0               ; 02241B74 181c
	eors     r0, r4                   ; 02241B76 6040
	adds     r5, r1, #0               ; 02241B78 0d1c
	eors     r5, r0                   ; 02241B7A 4540
	ldr      r0, [sp, #0x30]          ; 02241B7C 0c98
	adds     r5, r0, r5               ; 02241B7E 4519
	ldr      r0, [pc, #0x328]         ; 02241B80 ca48
	adds     r0, r5, r0               ; 02241B82 2818
	adds     r0, r2, r0               ; 02241B84 1018
	lsls     r2, r0, #0x10            ; 02241B86 0204
	lsrs     r0, r0, #0x10            ; 02241B88 000c
	orrs     r0, r2                   ; 02241B8A 1043
	adds     r0, r0, r3               ; 02241B8C c018
	adds     r2, r0, #0               ; 02241B8E 021c
	eors     r2, r3                   ; 02241B90 5a40
	adds     r5, r4, #0               ; 02241B92 251c
	eors     r5, r2                   ; 02241B94 5540
	ldr      r2, [sp, #0x40]          ; 02241B96 109a
	adds     r5, r2, r5               ; 02241B98 5519
	ldr      r2, [pc, #0x314]         ; 02241B9A c54a
	subs     r2, r5, r2               ; 02241B9C aa1a
	adds     r1, r1, r2               ; 02241B9E 8918
	lsls     r2, r1, #0x17            ; 02241BA0 ca05
	lsrs     r1, r1, #9               ; 02241BA2 490a
	orrs     r1, r2                   ; 02241BA4 1143
	adds     r5, r1, r0               ; 02241BA6 0d18
	adds     r1, r5, #0               ; 02241BA8 291c
	eors     r1, r0                   ; 02241BAA 4140
	adds     r2, r3, #0               ; 02241BAC 1a1c
	eors     r2, r1                   ; 02241BAE 4a40
	ldr      r1, [sp, #8]             ; 02241BB0 0299
	adds     r2, r1, r2               ; 02241BB2 8a18
	ldr      r1, [pc, #0x2fc]         ; 02241BB4 bf49
	subs     r1, r2, r1               ; 02241BB6 511a
	adds     r1, r4, r1               ; 02241BB8 6118
	lsls     r2, r1, #4               ; 02241BBA 0a01
	lsrs     r1, r1, #0x1c            ; 02241BBC 090f
	orrs     r1, r2                   ; 02241BBE 1143
	adds     r2, r1, r5               ; 02241BC0 4a19
	adds     r1, r2, #0               ; 02241BC2 111c
	eors     r1, r5                   ; 02241BC4 6940
	adds     r4, r0, #0               ; 02241BC6 041c
	eors     r4, r1                   ; 02241BC8 4c40
	ldr      r1, [sp, #0x14]          ; 02241BCA 0599
	adds     r4, r1, r4               ; 02241BCC 0c19
	ldr      r1, [pc, #0x2e8]         ; 02241BCE ba49
	adds     r1, r4, r1               ; 02241BD0 6118
	adds     r1, r3, r1               ; 02241BD2 5918
	lsls     r3, r1, #0xb             ; 02241BD4 cb02
	lsrs     r1, r1, #0x15            ; 02241BD6 490d
	orrs     r1, r3                   ; 02241BD8 1943
	adds     r1, r1, r2               ; 02241BDA 8918
	adds     r3, r1, #0               ; 02241BDC 0b1c
	eors     r3, r2                   ; 02241BDE 5340
	adds     r4, r5, #0               ; 02241BE0 2c1c
	eors     r4, r3                   ; 02241BE2 5c40
	ldr      r3, [sp, #0x20]          ; 02241BE4 089b
	adds     r4, r3, r4               ; 02241BE6 1c19
	ldr      r3, [pc, #0x2d0]         ; 02241BE8 b44b
	subs     r3, r4, r3               ; 02241BEA e31a
	adds     r0, r0, r3               ; 02241BEC c018
	lsls     r3, r0, #0x10            ; 02241BEE 0304
	lsrs     r0, r0, #0x10            ; 02241BF0 000c
	orrs     r0, r3                   ; 02241BF2 1843
	adds     r4, r0, r1               ; 02241BF4 4418
	adds     r0, r4, #0               ; 02241BF6 201c
	eors     r0, r1                   ; 02241BF8 4840
	adds     r3, r2, #0               ; 02241BFA 131c
	eors     r3, r0                   ; 02241BFC 4340
	ldr      r0, [sp, #0x2c]          ; 02241BFE 0b98
	adds     r3, r0, r3               ; 02241C00 c318
	ldr      r0, [pc, #0x2bc]         ; 02241C02 af48
	subs     r0, r3, r0               ; 02241C04 181a
	adds     r0, r5, r0               ; 02241C06 2818
	lsls     r3, r0, #0x17            ; 02241C08 c305
	lsrs     r0, r0, #9               ; 02241C0A 400a
	orrs     r0, r3                   ; 02241C0C 1843
	adds     r3, r0, r4               ; 02241C0E 0319
	adds     r0, r3, #0               ; 02241C10 181c
	eors     r0, r4                   ; 02241C12 6040
	adds     r5, r1, #0               ; 02241C14 0d1c
	eors     r5, r0                   ; 02241C16 4540
	ldr      r0, [sp, #0x38]          ; 02241C18 0e98
	adds     r5, r0, r5               ; 02241C1A 4519
	ldr      r0, [pc, #0x2a4]         ; 02241C1C a948
	adds     r0, r5, r0               ; 02241C1E 2818
	adds     r0, r2, r0               ; 02241C20 1018
	lsls     r2, r0, #4               ; 02241C22 0201
	lsrs     r0, r0, #0x1c            ; 02241C24 000f
	orrs     r0, r2                   ; 02241C26 1043
	adds     r0, r0, r3               ; 02241C28 c018
	adds     r2, r0, #0               ; 02241C2A 021c
	eors     r2, r3                   ; 02241C2C 5a40
	adds     r5, r4, #0               ; 02241C2E 251c
	eors     r5, r2                   ; 02241C30 5540
	ldr      r2, [sp, #4]             ; 02241C32 019a
	adds     r5, r2, r5               ; 02241C34 5519
	ldr      r2, [pc, #0x290]         ; 02241C36 a44a
	subs     r2, r5, r2               ; 02241C38 aa1a
	adds     r1, r1, r2               ; 02241C3A 8918
	lsls     r2, r1, #0xb             ; 02241C3C ca02
	lsrs     r1, r1, #0x15            ; 02241C3E 490d
	orrs     r1, r2                   ; 02241C40 1143
	adds     r5, r1, r0               ; 02241C42 0d18
	adds     r1, r5, #0               ; 02241C44 291c
	eors     r1, r0                   ; 02241C46 4140
	adds     r2, r3, #0               ; 02241C48 1a1c
	eors     r2, r1                   ; 02241C4A 4a40
	ldr      r1, [sp, #0x10]          ; 02241C4C 0499
	adds     r2, r1, r2               ; 02241C4E 8a18
	ldr      r1, [pc, #0x278]         ; 02241C50 9e49
	subs     r1, r2, r1               ; 02241C52 511a
	adds     r1, r4, r1               ; 02241C54 6118
	lsls     r2, r1, #0x10            ; 02241C56 0a04
	lsrs     r1, r1, #0x10            ; 02241C58 090c
	orrs     r1, r2                   ; 02241C5A 1143
	adds     r2, r1, r5               ; 02241C5C 4a19
	adds     r1, r2, #0               ; 02241C5E 111c
	eors     r1, r5                   ; 02241C60 6940
	adds     r4, r0, #0               ; 02241C62 041c
	eors     r4, r1                   ; 02241C64 4c40
	ldr      r1, [sp, #0x1c]          ; 02241C66 0799
	adds     r4, r1, r4               ; 02241C68 0c19
	ldr      r1, [pc, #0x264]         ; 02241C6A 9949
	adds     r1, r4, r1               ; 02241C6C 6118
	adds     r1, r3, r1               ; 02241C6E 5918
	lsls     r3, r1, #0x17            ; 02241C70 cb05
	lsrs     r1, r1, #9               ; 02241C72 490a
	orrs     r1, r3                   ; 02241C74 1943
	adds     r1, r1, r2               ; 02241C76 8918
	adds     r3, r1, #0               ; 02241C78 0b1c
	eors     r3, r2                   ; 02241C7A 5340
	adds     r4, r5, #0               ; 02241C7C 2c1c
	eors     r4, r3                   ; 02241C7E 5c40
	ldr      r3, [sp, #0x28]          ; 02241C80 0a9b
	adds     r4, r3, r4               ; 02241C82 1c19
	ldr      r3, [pc, #0x24c]         ; 02241C84 934b
	subs     r3, r4, r3               ; 02241C86 e31a
	adds     r0, r0, r3               ; 02241C88 c018
	lsls     r3, r0, #4               ; 02241C8A 0301
	lsrs     r0, r0, #0x1c            ; 02241C8C 000f
	orrs     r0, r3                   ; 02241C8E 1843
	adds     r4, r0, r1               ; 02241C90 4418
	adds     r0, r4, #0               ; 02241C92 201c
	eors     r0, r1                   ; 02241C94 4840
	adds     r3, r2, #0               ; 02241C96 131c
	eors     r3, r0                   ; 02241C98 4340
	ldr      r0, [sp, #0x34]          ; 02241C9A 0d98
	adds     r3, r0, r3               ; 02241C9C c318
	ldr      r0, [pc, #0x238]         ; 02241C9E 8e48
	subs     r0, r3, r0               ; 02241CA0 181a
	adds     r0, r5, r0               ; 02241CA2 2818
	lsls     r3, r0, #0xb             ; 02241CA4 c302
	lsrs     r0, r0, #0x15            ; 02241CA6 400d
	orrs     r0, r3                   ; 02241CA8 1843
	adds     r3, r0, r4               ; 02241CAA 0319
	adds     r0, r3, #0               ; 02241CAC 181c
	eors     r0, r4                   ; 02241CAE 6040
	adds     r5, r1, #0               ; 02241CB0 0d1c
	eors     r5, r0                   ; 02241CB2 4540
	mov      r0, ip                   ; 02241CB4 6046
	adds     r5, r0, r5               ; 02241CB6 4519
	ldr      r0, [pc, #0x220]         ; 02241CB8 8848
	adds     r0, r5, r0               ; 02241CBA 2818
	adds     r0, r2, r0               ; 02241CBC 1018
	lsls     r2, r0, #0x10            ; 02241CBE 0204
	lsrs     r0, r0, #0x10            ; 02241CC0 000c
	orrs     r0, r2                   ; 02241CC2 1043
	adds     r0, r0, r3               ; 02241CC4 c018
	adds     r2, r0, #0               ; 02241CC6 021c
	eors     r2, r3                   ; 02241CC8 5a40
	adds     r5, r4, #0               ; 02241CCA 251c
	eors     r5, r2                   ; 02241CCC 5540
	ldr      r2, [sp, #0xc]           ; 02241CCE 039a
	adds     r5, r2, r5               ; 02241CD0 5519
	ldr      r2, [pc, #0x20c]         ; 02241CD2 834a
	subs     r2, r5, r2               ; 02241CD4 aa1a
	adds     r1, r1, r2               ; 02241CD6 8918
	lsls     r2, r1, #0x17            ; 02241CD8 ca05
	lsrs     r1, r1, #9               ; 02241CDA 490a
	orrs     r1, r2                   ; 02241CDC 1143
	adds     r5, r1, r0               ; 02241CDE 0d18
	mvns     r1, r3                   ; 02241CE0 d943
	orrs     r1, r5                   ; 02241CE2 2943
	adds     r2, r0, #0               ; 02241CE4 021c
	eors     r2, r1                   ; 02241CE6 4a40
	ldr      r1, [sp, #4]             ; 02241CE8 0199
	adds     r2, r1, r2               ; 02241CEA 8a18
	ldr      r1, [pc, #0x1f4]         ; 02241CEC 7d49
	subs     r1, r2, r1               ; 02241CEE 511a
	adds     r1, r4, r1               ; 02241CF0 6118
	lsls     r2, r1, #6               ; 02241CF2 8a01
	lsrs     r1, r1, #0x1a            ; 02241CF4 890e
	orrs     r1, r2                   ; 02241CF6 1143
	adds     r2, r1, r5               ; 02241CF8 4a19
	mvns     r1, r0                   ; 02241CFA c143
	orrs     r1, r2                   ; 02241CFC 1143
	adds     r4, r5, #0               ; 02241CFE 2c1c
	eors     r4, r1                   ; 02241D00 4c40
	ldr      r1, [sp, #0x20]          ; 02241D02 0899
	adds     r4, r1, r4               ; 02241D04 0c19
	ldr      r1, [pc, #0x1e0]         ; 02241D06 7849
	adds     r1, r4, r1               ; 02241D08 6118
	adds     r1, r3, r1               ; 02241D0A 5918
	lsls     r3, r1, #0xa             ; 02241D0C 8b02
	lsrs     r1, r1, #0x16            ; 02241D0E 890d
	orrs     r1, r3                   ; 02241D10 1943
	adds     r1, r1, r2               ; 02241D12 8918
	mvns     r3, r5                   ; 02241D14 eb43
	orrs     r3, r1                   ; 02241D16 0b43
	adds     r4, r2, #0               ; 02241D18 141c
	eors     r4, r3                   ; 02241D1A 5c40
	ldr      r3, [sp, #0x40]          ; 02241D1C 109b
	adds     r4, r3, r4               ; 02241D1E 1c19
	ldr      r3, [pc, #0x1c8]         ; 02241D20 724b
	subs     r3, r4, r3               ; 02241D22 e31a
	adds     r0, r0, r3               ; 02241D24 c018
	lsls     r3, r0, #0xf             ; 02241D26 c303
	lsrs     r0, r0, #0x11            ; 02241D28 400c
	orrs     r0, r3                   ; 02241D2A 1843
	adds     r4, r0, r1               ; 02241D2C 4418
	mvns     r0, r2                   ; 02241D2E d043
	orrs     r0, r4                   ; 02241D30 2043
	adds     r3, r1, #0               ; 02241D32 0b1c
	eors     r3, r0                   ; 02241D34 4340
	ldr      r0, [sp, #0x18]          ; 02241D36 0698
	adds     r3, r0, r3               ; 02241D38 c318
	ldr      r0, [pc, #0x1b4]         ; 02241D3A 6d48
	subs     r0, r3, r0               ; 02241D3C 181a
	adds     r0, r5, r0               ; 02241D3E 2818
	lsls     r3, r0, #0x15            ; 02241D40 4305
	lsrs     r0, r0, #0xb             ; 02241D42 c00a
	orrs     r0, r3                   ; 02241D44 1843
	adds     r3, r0, r4               ; 02241D46 0319
	mvns     r0, r1                   ; 02241D48 c843
	orrs     r0, r3                   ; 02241D4A 1843
	adds     r5, r4, #0               ; 02241D4C 251c
	eors     r5, r0                   ; 02241D4E 4540
	ldr      r0, [sp, #0x34]          ; 02241D50 0d98
	adds     r5, r0, r5               ; 02241D52 4519
	ldr      r0, [pc, #0x19c]         ; 02241D54 6748
	adds     r0, r5, r0               ; 02241D56 2818
	adds     r0, r2, r0               ; 02241D58 1018
	lsls     r2, r0, #6               ; 02241D5A 8201
	lsrs     r0, r0, #0x1a            ; 02241D5C 800e
	orrs     r0, r2                   ; 02241D5E 1043
	adds     r0, r0, r3               ; 02241D60 c018
	mvns     r2, r4                   ; 02241D62 e243
	orrs     r2, r0                   ; 02241D64 0243
	adds     r5, r3, #0               ; 02241D66 1d1c
	eors     r5, r2                   ; 02241D68 5540
	ldr      r2, [sp, #0x10]          ; 02241D6A 049a
	adds     r5, r2, r5               ; 02241D6C 5519
	ldr      r2, [pc, #0x188]         ; 02241D6E 624a
	subs     r2, r5, r2               ; 02241D70 aa1a
	adds     r1, r1, r2               ; 02241D72 8918
	lsls     r2, r1, #0xa             ; 02241D74 8a02
	lsrs     r1, r1, #0x16            ; 02241D76 890d
	orrs     r1, r2                   ; 02241D78 1143
	adds     r5, r1, r0               ; 02241D7A 0d18
	mvns     r1, r3                   ; 02241D7C d943
	orrs     r1, r5                   ; 02241D7E 2943
	adds     r2, r0, #0               ; 02241D80 021c
	eors     r2, r1                   ; 02241D82 4a40
	ldr      r1, [sp, #0x2c]          ; 02241D84 0b99
	adds     r2, r1, r2               ; 02241D86 8a18
	ldr      r1, [pc, #0x170]         ; 02241D88 5c49
	subs     r1, r2, r1               ; 02241D8A 511a
	adds     r1, r4, r1               ; 02241D8C 6118
	lsls     r2, r1, #0xf             ; 02241D8E ca03
	lsrs     r1, r1, #0x11            ; 02241D90 490c
	orrs     r1, r2                   ; 02241D92 1143
	adds     r2, r1, r5               ; 02241D94 4a19
	mvns     r1, r0                   ; 02241D96 c143
	orrs     r1, r2                   ; 02241D98 1143
	adds     r4, r5, #0               ; 02241D9A 2c1c
	eors     r4, r1                   ; 02241D9C 4c40
	ldr      r1, [sp, #8]             ; 02241D9E 0299
	adds     r4, r1, r4               ; 02241DA0 0c19
	ldr      r1, [pc, #0x15c]         ; 02241DA2 5749
	subs     r1, r4, r1               ; 02241DA4 611a
	adds     r1, r3, r1               ; 02241DA6 5918
	lsls     r3, r1, #0x15            ; 02241DA8 4b05
	lsrs     r1, r1, #0xb             ; 02241DAA c90a
	orrs     r1, r3                   ; 02241DAC 1943
	adds     r1, r1, r2               ; 02241DAE 8918
	mvns     r3, r5                   ; 02241DB0 eb43
	orrs     r3, r1                   ; 02241DB2 0b43
	adds     r4, r2, #0               ; 02241DB4 141c
	eors     r4, r3                   ; 02241DB6 5c40
	ldr      r3, [sp, #0x24]          ; 02241DB8 099b
	adds     r4, r3, r4               ; 02241DBA 1c19
	ldr      r3, [pc, #0x144]         ; 02241DBC 514b
	adds     r3, r4, r3               ; 02241DBE e318
	adds     r0, r0, r3               ; 02241DC0 c018
	lsls     r3, r0, #6               ; 02241DC2 8301
	lsrs     r0, r0, #0x1a            ; 02241DC4 800e
	orrs     r0, r3                   ; 02241DC6 1843
	adds     r3, r0, r1               ; 02241DC8 4318
	mvns     r0, r2                   ; 02241DCA d043
	orrs     r0, r3                   ; 02241DCC 1843
	eors     r0, r1                   ; 02241DCE 4840
	mov      r4, ip                   ; 02241DD0 6446
	adds     r4, r4, r0               ; 02241DD2 2418
	ldr      r0, [pc, #0x130]         ; 02241DD4 4c48
	subs     r0, r4, r0               ; 02241DD6 201a
	adds     r0, r5, r0               ; 02241DD8 2818
	lsls     r4, r0, #0xa             ; 02241DDA 8402
	lsrs     r0, r0, #0x16            ; 02241DDC 800d
	orrs     r0, r4                   ; 02241DDE 2043
	adds     r0, r0, r3               ; 02241DE0 c018
	mvns     r4, r1                   ; 02241DE2 cc43
	orrs     r4, r0                   ; 02241DE4 0443
	adds     r5, r3, #0               ; 02241DE6 1d1c
	eors     r5, r4                   ; 02241DE8 6540
	ldr      r4, [sp, #0x1c]          ; 02241DEA 079c
	adds     r5, r4, r5               ; 02241DEC 6519
	ldr      r4, [pc, #0x11c]         ; 02241DEE 474c
	subs     r4, r5, r4               ; 02241DF0 2c1b
	adds     r2, r2, r4               ; 02241DF2 1219
	lsls     r4, r2, #0xf             ; 02241DF4 d403
	lsrs     r2, r2, #0x11            ; 02241DF6 520c
	orrs     r2, r4                   ; 02241DF8 2243
	adds     r4, r2, r0               ; 02241DFA 1418
	mvns     r2, r3                   ; 02241DFC da43
	orrs     r2, r4                   ; 02241DFE 2243
	adds     r5, r0, #0               ; 02241E00 051c
	eors     r5, r2                   ; 02241E02 5540
	ldr      r2, [sp, #0x38]          ; 02241E04 0e9a
	adds     r5, r2, r5               ; 02241E06 5519
	ldr      r2, [pc, #0x104]         ; 02241E08 414a
	adds     r2, r5, r2               ; 02241E0A aa18
	adds     r1, r1, r2               ; 02241E0C 8918
	lsls     r2, r1, #0x15            ; 02241E0E 4a05
	lsrs     r1, r1, #0xb             ; 02241E10 c90a
	orrs     r1, r2                   ; 02241E12 1143
	adds     r2, r1, r4               ; 02241E14 0a19
	mvns     r1, r0                   ; 02241E16 c143
	orrs     r1, r2                   ; 02241E18 1143
	adds     r5, r4, #0               ; 02241E1A 251c
	eors     r5, r1                   ; 02241E1C 4d40
	ldr      r1, [sp, #0x14]          ; 02241E1E 0599
	adds     r5, r1, r5               ; 02241E20 4d19
	ldr      r1, [pc, #0xf0]          ; 02241E22 3c49
	subs     r1, r5, r1               ; 02241E24 691a
	adds     r1, r3, r1               ; 02241E26 5918
	lsls     r3, r1, #6               ; 02241E28 8b01
	lsrs     r1, r1, #0x1a            ; 02241E2A 890e
	orrs     r1, r3                   ; 02241E2C 1943
	adds     r1, r1, r2               ; 02241E2E 8918
	mvns     r3, r4                   ; 02241E30 e343
	orrs     r3, r1                   ; 02241E32 0b43
	adds     r5, r2, #0               ; 02241E34 151c
	eors     r5, r3                   ; 02241E36 5d40
	ldr      r3, [sp, #0x30]          ; 02241E38 0c9b
	adds     r5, r3, r5               ; 02241E3A 5d19
	ldr      r3, [pc, #0xd8]          ; 02241E3C 364b
	subs     r3, r5, r3               ; 02241E3E eb1a
	adds     r0, r0, r3               ; 02241E40 c018
	lsls     r3, r0, #0xa             ; 02241E42 8302
	lsrs     r0, r0, #0x16            ; 02241E44 800d
	orrs     r0, r3                   ; 02241E46 1843
	adds     r5, r0, r1               ; 02241E48 4518
	mvns     r0, r2                   ; 02241E4A d043
	orrs     r0, r5                   ; 02241E4C 2843
	adds     r3, r1, #0               ; 02241E4E 0b1c
	eors     r3, r0                   ; 02241E50 4340
	ldr      r0, [sp, #0xc]           ; 02241E52 0398
	adds     r3, r0, r3               ; 02241E54 c318
	ldr      r0, [pc, #0xc4]          ; 02241E56 3148
	adds     r0, r3, r0               ; 02241E58 1818
	adds     r0, r4, r0               ; 02241E5A 2018
	lsls     r3, r0, #0xf             ; 02241E5C c303
	lsrs     r0, r0, #0x11            ; 02241E5E 400c
	orrs     r0, r3                   ; 02241E60 1843
	adds     r3, r0, r5               ; 02241E62 4319
	mvns     r0, r1                   ; 02241E64 c843
	orrs     r0, r3                   ; 02241E66 1843
	adds     r4, r5, #0               ; 02241E68 2c1c
	eors     r4, r0                   ; 02241E6A 4440
	ldr      r0, [sp, #0x28]          ; 02241E6C 0a98
	adds     r4, r0, r4               ; 02241E6E 0419
	ldr      r0, [pc, #0xac]          ; 02241E70 2b48
	subs     r0, r4, r0               ; 02241E72 201a
	adds     r0, r2, r0               ; 02241E74 1018
	lsls     r2, r0, #0x15            ; 02241E76 4205
	lsrs     r0, r0, #0xb             ; 02241E78 c00a
	orrs     r0, r2                   ; 02241E7A 1043
	ldr      r2, [r7]                 ; 02241E7C 3a68
	adds     r0, r0, r3               ; 02241E7E c018
	adds     r1, r2, r1               ; 02241E80 5118
	str      r1, [r7]                 ; 02241E82 3960
	ldr      r1, [r7, #4]             ; 02241E84 7968
	movs     r2, #0x40                ; 02241E86 4022
	adds     r0, r1, r0               ; 02241E88 0818
	str      r0, [r7, #4]             ; 02241E8A 7860
	ldr      r0, [r7, #8]             ; 02241E8C b868
	movs     r1, #0                   ; 02241E8E 0021
	adds     r0, r0, r3               ; 02241E90 c018
	str      r0, [r7, #8]             ; 02241E92 b860
	ldr      r0, [r7, #0xc]           ; 02241E94 f868
	adds     r0, r0, r5               ; 02241E96 4019
	str      r0, [r7, #0xc]           ; 02241E98 f860
	add      r0, sp, #0x44            ; 02241E9A 11a8
	bl       Memset_02241F94          ; 02241E9C 00f07af8
	add      sp, #0x84                ; 02241EA0 21b0
	pop      {r4, r5, r6, r7, pc}     ; 02241EA2 f0bd
	.word    0x0005C6BE          ; 02241EA4
	.word    0x788E097F          ; 02241EA8
	.word    0x6D9D6122          ; 02241EAC
	.word    0x021AC7F4          ; 02241EB0
	.word    0x5B4115BC          ; 02241EB4
	.word    0x4BDECFA9          ; 02241EB8
	.word    0x0944B4A0          ; 02241EBC
	.word    0x41404390          ; 02241EC0
	.word    0x289B7EC6          ; 02241EC4
	.word    0x155ED806          ; 02241EC8
	.word    0x2B10CF7B          ; 02241ECC
	.word    0x04881D05          ; 02241ED0
	.word    0x262B2FC7          ; 02241ED4
	.word    0x1924661B          ; 02241ED8
	.word    0x1FA27CF8          ; 02241EDC
	.word    0x3B53A99B          ; 02241EE0
	.word    0x0BD6DDBC          ; 02241EE4
	.word    0x432AFF97          ; 02241EE8
	.word    0x546BDC59          ; 02241EEC
	.word    0x036C5FC7          ; 02241EF0
	.word    0x655B59C3          ; 02241EF4
	.word    0x70F3336E          ; 02241EF8
	.word    0x00100B83          ; 02241EFC
	.word    0x7A7BA22F          ; 02241F00
	.word    0x6FA87E4F          ; 02241F04
	.word    0x01D31920          ; 02241F08
	.word    0x5CFEBCEC          ; 02241F0C
	.word    0x4E0811A1          ; 02241F10
	.word    0x08AC817E          ; 02241F14
	.word    0x42C50DCB          ; 02241F18
	.word    0x2AD7D2BB          ; 02241F1C
	.word    0x14792C6F          ; 02241F20


Memcpy_02241F24::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; thumb at 0x02241F24, 0x2C bytes, class: memcpy
; called from 1 known site(s)
	.thumb
	push     {r4, r5}                 ; 02241F24 30b4
	movs     r4, #0                   ; 02241F26 0024
	cmp      r2, #0                   ; 02241F28 002a
	bls      .loc_02241F4C            ; 02241F2A 0fd9
.loc_02241F2C:
	ldr      r5, [r1]                 ; 02241F2C 0d68
	adds     r3, r0, r4               ; 02241F2E 0319
	strb     r5, [r0, r4]             ; 02241F30 0555
	ldr      r5, [r1]                 ; 02241F32 0d68
	adds     r4, r4, #4               ; 02241F34 241d
	lsrs     r5, r5, #8               ; 02241F36 2d0a
	strb     r5, [r3, #1]             ; 02241F38 5d70
	ldr      r5, [r1]                 ; 02241F3A 0d68
	lsrs     r5, r5, #0x10            ; 02241F3C 2d0c
	strb     r5, [r3, #2]             ; 02241F3E 9d70
	ldr      r5, [r1]                 ; 02241F40 0d68
	adds     r1, r1, #4               ; 02241F42 091d
	lsrs     r5, r5, #0x18            ; 02241F44 2d0e
	strb     r5, [r3, #3]             ; 02241F46 dd70
	cmp      r4, r2                   ; 02241F48 9442
	blo      .loc_02241F2C            ; 02241F4A efd3
.loc_02241F4C:
	pop      {r4, r5}                 ; 02241F4C 30bc
	bx       lr                       ; 02241F4E 7047


Memcpy_02241F50::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; thumb at 0x02241F50, 0x2C bytes, class: memcpy
; called from 1 known site(s)
	.thumb
	push     {r4, r5, r6, r7}         ; 02241F50 f0b4
	movs     r7, #0                   ; 02241F52 0027
	cmp      r2, #0                   ; 02241F54 002a
	bls      .loc_02241F76            ; 02241F56 0ed9
.loc_02241F58:
	adds     r6, r1, r7               ; 02241F58 ce19
	ldrb     r3, [r6, #3]             ; 02241F5A f378
	lsls     r5, r3, #0x18            ; 02241F5C 1d06
	ldrb     r3, [r6, #2]             ; 02241F5E b378
	ldrb     r6, [r6, #1]             ; 02241F60 7678
	lsls     r4, r3, #0x10            ; 02241F62 1c04
	ldrb     r3, [r1, r7]             ; 02241F64 cb5d
	lsls     r6, r6, #8               ; 02241F66 3602
	adds     r7, r7, #4               ; 02241F68 3f1d
	orrs     r3, r6                   ; 02241F6A 3343
	orrs     r3, r4                   ; 02241F6C 2343
	orrs     r3, r5                   ; 02241F6E 2b43
	stm      r0!, {r3}                ; 02241F70 08c0
	cmp      r7, r2                   ; 02241F72 9742
	blo      .loc_02241F58            ; 02241F74 f0d3
.loc_02241F76:
	pop      {r4, r5, r6, r7}         ; 02241F76 f0bc
	bx       lr                       ; 02241F78 7047
	.hword   0x0000              ; 02241F7A


Memcpy_02241F7C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; thumb at 0x02241F7C, 0x18 bytes, class: memcpy
; called from 1 known site(s)
	.thumb
	push     {r3, r4}                 ; 02241F7C 18b4
	movs     r4, #0                   ; 02241F7E 0024
	cmp      r2, #0                   ; 02241F80 002a
	bls      .loc_02241F8E            ; 02241F82 04d9
.loc_02241F84:
	ldrb     r3, [r1, r4]             ; 02241F84 0b5d
	strb     r3, [r0, r4]             ; 02241F86 0355
	adds     r4, r4, #1               ; 02241F88 641c
	cmp      r4, r2                   ; 02241F8A 9442
	blo      .loc_02241F84            ; 02241F8C fad3
.loc_02241F8E:
	pop      {r3, r4}                 ; 02241F8E 18bc
	bx       lr                       ; 02241F90 7047
	.hword   0x0000              ; 02241F92


Memset_02241F94::
; Small leaf loop that only stores memory (memset/fill-style)
; Leaf function (calls nothing)
; Contains a loop
; thumb at 0x02241F94, 0x18 bytes, class: memset
; called from 2 known site(s)
	.thumb
	movs     r3, #0                   ; 02241F94 0023
	cmp      r2, #0                   ; 02241F96 002a
	bls      .loc_02241FA8            ; 02241F98 06d9
	lsls     r1, r1, #0x18            ; 02241F9A 0906
	asrs     r1, r1, #0x18            ; 02241F9C 0916
.loc_02241F9E:
	adds     r3, r3, #1               ; 02241F9E 5b1c
	strb     r1, [r0]                 ; 02241FA0 0170
	adds     r0, r0, #1               ; 02241FA2 401c
	cmp      r3, r2                   ; 02241FA4 9342
	blo      .loc_02241F9E            ; 02241FA6 fad3
.loc_02241FA8:
	bx       lr                       ; 02241FA8 7047
	.hword   0x0000              ; 02241FAA


Sub_02241FAC::
; General logic (not yet identified)
; thumb at 0x02241FAC, 0x28 bytes
; calls: Sub_022415E8, Sub_02241610, Sub_02241688
; called from 1 known site(s)
	.thumb
	push     {r4, r5, r6, lr}         ; 02241FAC 70b5
	sub      sp, #0x58                ; 02241FAE 96b0
	adds     r5, r0, #0               ; 02241FB0 051c
	adds     r4, r1, #0               ; 02241FB2 0c1c
	adds     r6, r2, #0               ; 02241FB4 161c
	add      r0, sp, #0               ; 02241FB6 00a8
	bl       Sub_022415E8             ; 02241FB8 fff716fb
	add      r0, sp, #0               ; 02241FBC 00a8
	adds     r1, r4, #0               ; 02241FBE 211c
	adds     r2, r6, #0               ; 02241FC0 321c
	bl       Sub_02241610             ; 02241FC2 fff725fb
	adds     r0, r5, #0               ; 02241FC6 281c
	add      r1, sp, #0               ; 02241FC8 00a9
	bl       Sub_02241688             ; 02241FCA fff75dfb
	add      sp, #0x58                ; 02241FCE 16b0
	pop      {r4, r5, r6, pc}         ; 02241FD0 70bd
	.hword   0x0000              ; 02241FD2


Sub_02241FD4::
; Leaf function (calls nothing)
; thumb at 0x02241FD4, 0x1C bytes
; called from 5 known site(s)
	.thumb
	push     {r3, lr}                 ; 02241FD4 08b5
	blx      OsGetTick                ; 02241FD6 c4f532ed
	lsrs     r2, r0, #0x1a            ; 02241FDA 820e
	lsls     r1, r1, #6               ; 02241FDC 8901
	orrs     r1, r2                   ; 02241FDE 1143
	ldr      r2, [pc, #8]             ; 02241FE0 024a
	lsls     r0, r0, #6               ; 02241FE2 8001
	movs     r3, #0                   ; 02241FE4 0023
	blx      Thunk_02023F00           ; 02241FE6 e1f58cef
	pop      {r3, pc}                 ; 02241FEA 08bd
	.word    0x000082EA          ; 02241FEC


Sub_02241FF0::
; Uses multiply instructions
; Leaf function (calls nothing)
; thumb at 0x02241FF0, 0x24 bytes
; called from 1 known site(s)
	.thumb
	push     {r3, r4, r5, lr}         ; 02241FF0 38b5
	adds     r4, r0, #0               ; 02241FF2 041c
	muls     r4, r1, r4               ; 02241FF4 4c43
	ldr      r1, [pc, #0x18]          ; 02241FF6 0649
	adds     r0, r4, #0               ; 02241FF8 201c
	ldr      r1, [r1, #4]             ; 02241FFA 4968
	blx      r1                       ; 02241FFC 8847
	adds     r5, r0, #0               ; 02241FFE 051c
	beq      .loc_0224200A            ; 02242000 03d0
	movs     r1, #0                   ; 02242002 0021
	adds     r2, r4, #0               ; 02242004 221c
	blx      Sub_0201C62C             ; 02242006 daf512eb
.loc_0224200A:
	adds     r0, r5, #0               ; 0224200A 281c
	pop      {r3, r4, r5, pc}         ; 0224200C 38bd
	.hword   0x46C0              ; 0224200E
	.word    0x022629D0          ; 02242010


Sub_02242014::
; Leaf function (calls nothing)
; thumb at 0x02242014, 0x10 bytes
; called from 1 known site(s)
	.thumb
	push     {r3, lr}                 ; 02242014 08b5
	ldr      r1, [pc, #8]             ; 02242016 0249
	ldr      r1, [r1, #0xc]           ; 02242018 c968
	blx      r1                       ; 0224201A 8847
	pop      {r3, pc}                 ; 0224201C 08bd
	.hword   0x46C0              ; 0224201E
	.word    0x022629D0          ; 02242020


Memcpy_02242024::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; thumb at 0x02242024, 0x34 bytes, class: memcpy
; called from 2 known site(s)
	.thumb
	push     {r4, r5}                 ; 02242024 30b4
	lsls     r1, r1, #0x18            ; 02242026 0906
	lsrs     r3, r1, #0x18            ; 02242028 0b0e
	movs     r1, #0xf0                ; 0224202A f021
	ands     r1, r3                   ; 0224202C 1940
	asrs     r5, r1, #4               ; 0224202E 0d11
	movs     r1, #0xf                 ; 02242030 0f21
	adds     r2, r0, #0               ; 02242032 021c
	movs     r4, #0                   ; 02242034 0024
	ands     r1, r3                   ; 02242036 1940
.loc_02242038:
	cmp      r5, #9                   ; 02242038 092d
	bgt      .loc_02242040            ; 0224203A 01dc
	adds     r5, #0x30                ; 0224203C 3035
	b        .loc_02242042            ; 0224203E 00e0
.loc_02242040:
	adds     r5, #0x37                ; 02242040 3735
.loc_02242042:
	adds     r4, r4, #1               ; 02242042 641c
	strb     r5, [r2]                 ; 02242044 1570
	adds     r2, r2, #1               ; 02242046 521c
	adds     r5, r1, #0               ; 02242048 0d1c
	cmp      r4, #2                   ; 0224204A 022c
	blt      .loc_02242038            ; 0224204C f4db
	movs     r1, #0                   ; 0224204E 0021
	strb     r1, [r2]                 ; 02242050 1170
	subs     r0, r2, r0               ; 02242052 101a
	pop      {r4, r5}                 ; 02242054 30bc
	bx       lr                       ; 02242056 7047


Sub_02242058::
; Contains a loop
; thumb at 0x02242058, 0x34 bytes
; calls: Memcpy_02242024
; called from 2 known site(s)
	.thumb
	push     {r3, r4, r5, r6, r7, lr} ; 02242058 f8b5
	str      r0, [sp]                 ; 0224205A 0090
	adds     r6, r1, #0               ; 0224205C 0e1c
	adds     r4, r0, #0               ; 0224205E 041c
	movs     r5, #0                   ; 02242060 0025
	movs     r7, #0x3a                ; 02242062 3a27
.loc_02242064:
	movs     r1, #0                   ; 02242064 0021
	ldrsb    r1, [r6, r1]             ; 02242066 7156
	adds     r0, r4, #0               ; 02242068 201c
	adds     r6, r6, #1               ; 0224206A 761c
	bl       Memcpy_02242024          ; 0224206C fff7daff
	adds     r0, r4, r0               ; 02242070 2018
	adds     r4, r0, #0               ; 02242072 041c
	cmp      r5, #5                   ; 02242074 052d
	bge      .loc_0224207C            ; 02242076 01da
	adds     r4, r0, #1               ; 02242078 441c
	strb     r7, [r0]                 ; 0224207A 0770
.loc_0224207C:
	adds     r5, r5, #1               ; 0224207C 6d1c
	cmp      r5, #6                   ; 0224207E 062d
	blt      .loc_02242064            ; 02242080 f0db
	movs     r0, #0                   ; 02242082 0020
	strb     r0, [r4]                 ; 02242084 2070
	ldr      r0, [sp]                 ; 02242086 0098
	subs     r0, r4, r0               ; 02242088 201a
	pop      {r3, r4, r5, r6, r7, pc} ; 0224208A f8bd


Sub_0224208C::
; Contains a loop
; thumb at 0x0224208C, 0xE8 bytes
; calls: Sub_0223F1F8, Sub_02241FD4, Sub_02242254
; called from 1 known site(s)
	.thumb
	push     {r4, r5, r6, lr}         ; 0224208C 70b5
	sub      sp, #8                   ; 0224208E 82b0
	adds     r4, r0, #0               ; 02242090 041c
	ldr      r0, [pc, #0xc8]          ; 02242092 3248
	ldr      r0, [r0, #0x38]          ; 02242094 806b
	cmp      r0, #1                   ; 02242096 0128
	blt      .loc_022420A6            ; 02242098 05db
	cmp      r0, #5                   ; 0224209A 0528
	bgt      .loc_022420A6            ; 0224209C 03dc
	movs     r0, #9                   ; 0224209E 0920
	add      sp, #8                   ; 022420A0 02b0
	mvns     r0, r0                   ; 022420A2 c043
	pop      {r4, r5, r6, pc}         ; 022420A4 70bd
.loc_022420A6:
	; ptr 0x02260568
	ldr      r5, [pc, #0xb8]          ; 022420A6 2e4d
	ldr      r0, [pc, #0xb0]          ; 022420A8 2c48
	movs     r6, #7                   ; 022420AA 0726
	str      r1, [r5, #0x10]          ; 022420AC 2961
	str      r6, [r0, #0x38]          ; 022420AE 8663
	str      r2, [r0, #0x7c]          ; 022420B0 c267
	ldr      r2, [sp, #0x18]          ; 022420B2 069a
	str      r3, [r0, #4]             ; 022420B4 4360
	str      r2, [r0, #0xc]           ; 022420B6 c260
	ldr      r0, [sp, #0x1c]          ; 022420B8 0798
	str      r0, [r5, #8]             ; 022420BA a860
	adds     r0, r1, #0               ; 022420BC 081c
	bl       Sub_0223F1F8             ; 022420BE fdf79bf8
	movs     r2, #1                   ; 022420C2 0122
	ldr      r1, [pc, #0x94]          ; 022420C4 2549
	cmp      r0, #0                   ; 022420C6 0028
	str      r2, [r1, #0x74]          ; 022420C8 4a67
	bge      .loc_022420D2            ; 022420CA 02da
	str      r0, [r1, #0x78]          ; 022420CC 8867
	add      sp, #8                   ; 022420CE 02b0
	pop      {r4, r5, r6, pc}         ; 022420D0 70bd
.loc_022420D2:
	adds     r0, r5, #0               ; 022420D2 281c
	ldr      r0, [r0, #8]             ; 022420D4 8068
	ldr      r1, [r1, #4]             ; 022420D6 4968
	blx      r1                       ; 022420D8 8847
	ldr      r1, [pc, #0x80]          ; 022420DA 2049
	cmp      r0, #0                   ; 022420DC 0028
	str      r0, [r1, #0x30]          ; 022420DE 0863
	bne      .loc_022420EC            ; 022420E0 04d1
	adds     r0, r6, #0               ; 022420E2 301c
	subs     r0, #8                   ; 022420E4 0838
	str      r0, [r1, #0x78]          ; 022420E6 8867
	add      sp, #8                   ; 022420E8 02b0
	pop      {r4, r5, r6, pc}         ; 022420EA 70bd
.loc_022420EC:
	blx      Thunk_020053BC           ; 022420EC c3f566e9
	cmp      r0, #1                   ; 022420F0 0128
	beq      .loc_02242100            ; 022420F2 05d0
	adds     r0, r6, #0               ; 022420F4 301c
	ldr      r1, [pc, #0x64]          ; 022420F6 1949
	subs     r0, #0x10                ; 022420F8 1038
	str      r0, [r1, #0x78]          ; 022420FA 8867
	add      sp, #8                   ; 022420FC 02b0
	pop      {r4, r5, r6, pc}         ; 022420FE 70bd
.loc_02242100:
	adds     r0, r5, #0               ; 02242100 281c
	ldr      r3, [r0, #8]             ; 02242102 8368
	ldr      r0, [pc, #0x5c]          ; 02242104 1748
	str      r3, [sp]                 ; 02242106 0093
	str      r4, [sp, #4]             ; 02242108 0194
	ldr      r4, [pc, #0x50]          ; 0224210A 144c
	; func pointer
	ldr      r1, [pc, #0x58]          ; 0224210C 1649
	ldr      r5, [r4, #0x30]          ; 0224210E 256b
	movs     r4, #7                   ; 02242110 0724
	bics     r3, r4                   ; 02242112 a343
	movs     r2, #0                   ; 02242114 0022
	adds     r3, r5, r3               ; 02242116 eb18
	blx      Sub_020053CC             ; 02242118 c3f558e9
	ldr      r0, [pc, #0x3c]          ; 0224211C 0f48
	movs     r1, #1                   ; 0224211E 0121
	str      r1, [r0, #0x38]          ; 02242120 8163
	bl       Sub_02241FD4             ; 02242122 fff757ff
	ldr      r1, [pc, #0x44]          ; 02242126 1149
	ldr      r5, [pc, #0x44]          ; 02242128 114d
	adds     r1, r0, r1               ; 0224212A 4118
	; ptr 0x02260568
	ldr      r0, [pc, #0x30]          ; 0224212C 0c48
	adds     r4, r6, #0               ; 0224212E 341c
	str      r1, [r0, #0xc]           ; 02242130 c160
	movs     r0, #0                   ; 02242132 0020
	ldr      r1, [pc, #0x24]          ; 02242134 0949
	adds     r2, r0, #0               ; 02242136 021c
	str      r0, [r1, #0x10]          ; 02242138 0861
	adds     r1, r0, #0               ; 0224213A 011c
	adds     r3, r0, #0               ; 0224213C 031c
.loc_0224213E:
	stm      r5!, {r0, r1, r2, r3}    ; 0224213E 0fc5
	stm      r5!, {r0, r1, r2, r3}    ; 02242140 0fc5
	subs     r4, r4, #1               ; 02242142 641e
	bne      .loc_0224213E            ; 02242144 fbd1
	stm      r5!, {r0, r1}            ; 02242146 03c5
	bl       Sub_02242254             ; 02242148 00f084f8
	ldr      r0, [pc, #0x14]          ; 0224214C 0548
	blx      Sub_02005764             ; 0224214E c3f50aeb
	ldr      r1, [pc, #8]             ; 02242152 0249
	movs     r0, #1                   ; 02242154 0120
	str      r0, [r1, #0x64]          ; 02242156 4866
	add      sp, #8                   ; 02242158 02b0
	pop      {r4, r5, r6, pc}         ; 0224215A 70bd
	.word    0x022629D0          ; 0224215C
	.word    0x02260568          ; 02242160
	.word    0x02262A7C          ; 02242164
	; func pointer -> Sub_02240638
	.word    0x02240639          ; 02242168
	.word    0x0000EA60          ; 0224216C
	.word    0x02262B3C          ; 02242170


Sub_02242174::
; Contains a loop
; thumb at 0x02242174, 0x94 bytes
; calls: Sub_02242254, Sub_0223F29C
; called from 1 known site(s)
	.thumb
	push     {r4, r5, r6, lr}         ; 02242174 70b5
	ldr      r4, [pc, #0x88]          ; 02242176 224c
	ldr      r0, [r4, #0x64]          ; 02242178 606e
	cmp      r0, #0                   ; 0224217A 0028
	beq      .loc_022421E4            ; 0224217C 32d0
	ldr      r6, [r4, #0x38]          ; 0224217E a66b
	movs     r0, #1                   ; 02242180 0120
	str      r0, [r4, #0x10]          ; 02242182 2061
	movs     r5, #0x64                ; 02242184 6425
	b        .loc_0224218E            ; 02242186 02e0
.loc_02242188:
	adds     r0, r5, #0               ; 02242188 281c
	blx      Sub_02005934             ; 0224218A c3f5d4eb
.loc_0224218E:
	ldr      r0, [r4, #0x38]          ; 0224218E a06b
	cmp      r0, #1                   ; 02242190 0128
	blt      .loc_02242198            ; 02242192 01db
	cmp      r0, #5                   ; 02242194 0528
	ble      .loc_02242188            ; 02242196 f7dd
.loc_02242198:
	movs     r0, #0x7d                ; 02242198 7d20
	lsls     r0, r0, #2               ; 0224219A 8000
	blx      Sub_02005934             ; 0224219C c3f5caeb
	ldr      r0, [pc, #0x60]          ; 022421A0 1848
	blx      Sub_02005698             ; 022421A2 c3f57aea
	cmp      r0, #0                   ; 022421A6 0028
	bne      .loc_022421C2            ; 022421A8 0bd1
	ldr      r4, [pc, #0x58]          ; 022421AA 164c
.loc_022421AC:
	adds     r0, r4, #0               ; 022421AC 201c
	blx      Sub_02005764             ; 022421AE c3f5daea
	adds     r0, r4, #0               ; 022421B2 201c
	blx      Sub_0200565C             ; 022421B4 c3f552ea
	adds     r0, r4, #0               ; 022421B8 201c
	blx      Sub_02005698             ; 022421BA c3f56eea
	cmp      r0, #0                   ; 022421BE 0028
	beq      .loc_022421AC            ; 022421C0 f4d0
.loc_022421C2:
	ldr      r1, [pc, #0x3c]          ; 022421C2 0f49
	ldr      r0, [r1, #0x30]          ; 022421C4 086b
	cmp      r0, #0                   ; 022421C6 0028
	beq      .loc_022421D4            ; 022421C8 04d0
	ldr      r1, [r1, #0xc]           ; 022421CA c968
	blx      r1                       ; 022421CC 8847
	ldr      r0, [pc, #0x30]          ; 022421CE 0c48
	movs     r1, #0                   ; 022421D0 0021
	str      r1, [r0, #0x30]          ; 022421D2 0163
.loc_022421D4:
	ldr      r0, [pc, #0x28]          ; 022421D4 0a48
	movs     r1, #0                   ; 022421D6 0021
	str      r1, [r0, #0x64]          ; 022421D8 4166
	ldr      r0, [r0, #0x38]          ; 022421DA 806b
	cmp      r6, r0                   ; 022421DC 8642
	beq      .loc_022421E4            ; 022421DE 01d0
	bl       Sub_02242254             ; 022421E0 00f038f8
.loc_022421E4:
	ldr      r0, [pc, #0x18]          ; 022421E4 0648
	ldr      r0, [r0, #0x74]          ; 022421E6 406f
	cmp      r0, #0                   ; 022421E8 0028
	ble      .loc_022421F8            ; 022421EA 05dd
	bl       Sub_0223F29C             ; 022421EC fdf756f8
	ldr      r1, [pc, #0xc]           ; 022421F0 0349
	movs     r2, #0                   ; 022421F2 0022
	str      r2, [r1, #0x74]          ; 022421F4 4a67
	pop      {r4, r5, r6, pc}         ; 022421F6 70bd
.loc_022421F8:
	movs     r0, #9                   ; 022421F8 0920
	mvns     r0, r0                   ; 022421FA c043
	pop      {r4, r5, r6, pc}         ; 022421FC 70bd
	.hword   0x46C0              ; 022421FE
	.word    0x022629D0          ; 02242200
	.word    0x02262A7C          ; 02242204


Sub_02242208::
; General logic (not yet identified)
; thumb at 0x02242208, 0x38 bytes
; calls: Sub_02241FD4
; called from 1 known site(s)
	.thumb
	push     {r4, lr}                 ; 02242208 10b5
	adds     r4, r0, #0               ; 0224220A 041c
	ldr      r0, [pc, #0x28]          ; 0224220C 0a48
	ldr      r0, [r0, #0x38]          ; 0224220E 806b
	str      r0, [r4]                 ; 02242210 2060
	; ptr 0x02260568
	ldr      r0, [pc, #0x28]          ; 02242212 0a48
	ldr      r1, [r0, #0xc]           ; 02242214 c168
	movs     r0, #0                   ; 02242216 0020
	mvns     r0, r0                   ; 02242218 c043
	cmp      r1, r0                   ; 0224221A 8142
	bne      .loc_02242220            ; 0224221C 00d1
	b        .loc_0224222A            ; 0224221E 04e0
.loc_02242220:
	bl       Sub_02241FD4             ; 02242220 fff7d8fe
	; ptr 0x02260568
	ldr      r1, [pc, #0x14]          ; 02242224 0549
	ldr      r1, [r1, #0xc]           ; 02242226 c968
	subs     r0, r1, r0               ; 02242228 081a
.loc_0224222A:
	str      r0, [r4, #4]             ; 0224222A 6060
	ldr      r0, [pc, #8]             ; 0224222C 0248
	ldr      r0, [r0, #0x78]          ; 0224222E 806f
	str      r0, [r4, #8]             ; 02242230 a060
	movs     r0, #1                   ; 02242232 0120
	pop      {r4, pc}                 ; 02242234 10bd
	.hword   0x46C0              ; 02242236
	.word    0x022629D0          ; 02242238
	.word    0x02260568          ; 0224223C


Sub_02242240::
; Leaf function (calls nothing)
; thumb at 0x02242240, 0x14 bytes
; called from 2 known site(s)
	.thumb
	push     {r3, lr}                 ; 02242240 08b5
	ldr      r1, [pc, #0xc]           ; 02242242 0349
	movs     r2, #0xe8                ; 02242244 e822
	blx      Memcpy_0201C5C0          ; 02242246 daf5bce9
	movs     r0, #1                   ; 0224224A 0120
	pop      {r3, pc}                 ; 0224224C 08bd
	.hword   0x46C0              ; 0224224E
	.word    0x02262B3C          ; 02242250


Sub_02242254::
; General logic (not yet identified)
; thumb at 0x02242254, 0x1C bytes
; calls: Sub_02242208
; called from 5 known site(s)
	.thumb
	push     {lr}                     ; 02242254 00b5
	sub      sp, #0xc                 ; 02242256 83b0
	add      r0, sp, #0               ; 02242258 00a8
	bl       Sub_02242208             ; 0224225A fff7d5ff
	ldr      r1, [pc, #0xc]           ; 0224225E 0349
	add      r0, sp, #0               ; 02242260 00a8
	ldr      r1, [r1, #0x7c]          ; 02242262 c96f
	blx      r1                       ; 02242264 8847
	add      sp, #0xc                 ; 02242266 03b0
	pop      {pc}                     ; 02242268 00bd
	.hword   0x46C0              ; 0224226A
	.word    0x022629D0          ; 0224226C


Sub_02242270::
; General logic (not yet identified)
; arm at 0x02242270, 0xCC bytes
; calls: Sub_0225BE48, Sub_0225AD9C, Sub_0225D0B4
; called from 9 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02242270 70402de9
	mov      r6, r0                   ; 02242274 0060a0e1
	mov      r0, #0xc                 ; 02242278 0c00a0e3
	mov      r1, #4                   ; 0224227C 0410a0e3
	bl       Sub_0225BE48             ; 02242280 f06600eb
	ldr      r5, [pc, #0xa0]          ; 02242284 a0509fe5
	mov      r4, #0                   ; 02242288 0040a0e3
	str      r0, [r5]                 ; 0224228C 000085e5
	strb     r6, [r0, #8]             ; 02242290 0860c0e5
	mov      r0, r4                   ; 02242294 0400a0e1
	mov      r1, #0x47                ; 02242298 4710a0e3
	bl       Sub_0225AD9C             ; 0224229C be6200eb
	ldr      r2, [r5]                 ; 022422A0 002095e5
	; ptr 0x0225FA14
	ldr      r1, [pc, #0x84]          ; 022422A4 84109fe5
	str      r0, [r2, #4]             ; 022422A8 040082e5
	ldr      r0, [r5]                 ; 022422AC 000095e5
	ldrb     lr, [r1, r6]             ; 022422B0 06e0d1e7
	ldr      r6, [r0, #4]             ; 022422B4 046090e5
	ldr      ip, [pc, #0x74]          ; 022422B8 74c09fe5
	mov      r2, r4                   ; 022422BC 0420a0e1
	ldrh     r3, [r6, #4]             ; 022422C0 b430d6e1
	mov      r0, #1                   ; 022422C4 0100a0e3
	; func pointer
	ldr      r1, [pc, #0x68]          ; 022422C8 68109fe5
	bic      r3, r3, #0xc00           ; 022422CC 033bc3e3
	orr      r3, r3, #0x400           ; 022422D0 013b83e3
	strh     r3, [r6, #4]             ; 022422D4 b430c6e1
	ldr      r4, [r5]                 ; 022422D8 004095e5
	mov      r3, #0x78                ; 022422DC 7830a0e3
	ldr      r6, [r4, #4]             ; 022422E0 046094e5
	ldr      r4, [r6]                 ; 022422E4 004096e5
	bic      r4, r4, #0xc00           ; 022422E8 034bc4e3
	str      r4, [r6]                 ; 022422EC 004086e5
	ldrh     r4, [r6, #4]             ; 022422F0 b440d6e1
	bic      r4, r4, #0xf000          ; 022422F4 0f4ac4e3
	orr      r4, r4, lr, lsl #12      ; 022422F8 0e4684e1
	strh     r4, [r6, #4]             ; 022422FC b440c6e1
	ldr      r4, [r5]                 ; 02242300 004095e5
	ldr      lr, [r4, #4]             ; 02242304 04e094e5
	ldr      r4, [lr]                 ; 02242308 00409ee5
	and      r4, r4, ip               ; 0224230C 0c4004e0
	orr      r4, r4, #0x8b            ; 02242310 8b4084e3
	orr      r4, r4, #0xe60000        ; 02242314 e64884e3
	str      r4, [lr]                 ; 02242318 00408ee5
	bl       Sub_0225D0B4             ; 0224231C 646b00eb
	ldr      r1, [r5]                 ; 02242320 001095e5
	str      r0, [r1]                 ; 02242324 000081e5
	pop      {r4, r5, r6, pc}         ; 02242328 7080bde8
	.word    0x02263F04          ; 0224232C
	.word    0x0225FA14          ; 02242330
	.word    0xFE00FF00          ; 02242334
	; func pointer -> Sub_02242374
	.word    0x02242374          ; 02242338


Sub_0224233C::
; General logic (not yet identified)
; arm at 0x0224233C, 0x38 bytes
; calls: Thunk_0225D178, Sub_0225C96C, Sub_0225BE6C
; called from 9 known site(s)
	.arm
	push     {r4, lr}                 ; 0224233C 10402de9
	ldr      r4, [pc, #0x24]          ; 02242340 24409fe5
	mov      r0, #1                   ; 02242344 0100a0e3
	ldr      r1, [r4]                 ; 02242348 001094e5
	ldr      r1, [r1]                 ; 0224234C 001091e5
	bl       Thunk_0225D178           ; 02242350 886b00eb
	ldr      r0, [r4]                 ; 02242354 000094e5
	ldr      r0, [r0, #4]             ; 02242358 040090e5
	bl       Sub_0225C96C             ; 0224235C 826900eb
	ldr      r0, [pc, #8]             ; 02242360 08009fe5
	bl       Sub_0225BE6C             ; 02242364 c06600eb
	pop      {r4, pc}                 ; 02242368 1080bde8
	.word    0x02263F04          ; 0224236C
	.word    0x02263F04          ; 02242370


Sub_02242374::
; General logic (not yet identified)
; arm at 0x02242374, 0xC0 bytes
; calls: Memcpy_0225AD08
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02242374 10402de9
	ldr      r4, [pc, #0xa8]          ; 02242378 a8409fe5
	mov      r1, #0x28                ; 0224237C 2810a0e3
	ldr      r0, [r4]                 ; 02242380 000094e5
	ldrb     r0, [r0, #9]             ; 02242384 0900d0e5
	add      r0, r0, #1               ; 02242388 010080e2
	bl       Math_020012F4            ; 0224238C d8fbf6eb
	ldr      r2, [r4]                 ; 02242390 002094e5
	mov      r1, #5                   ; 02242394 0510a0e3
	strb     r0, [r2, #9]             ; 02242398 0900c2e5
	ldr      r0, [r4]                 ; 0224239C 000094e5
	ldrb     r0, [r0, #9]             ; 022423A0 0900d0e5
	bl       Math_020012B8            ; 022423A4 c3fbf6eb
	ldr      r2, [r4]                 ; 022423A8 002094e5
	add      r1, r0, #0x47            ; 022423AC 471080e2
	ldr      r2, [r2, #4]             ; 022423B0 042092e5
	mov      r0, #0                   ; 022423B4 0000a0e3
	bl       Memcpy_0225AD08          ; 022423B8 526200eb
	ldr      r0, [r4]                 ; 022423BC 000094e5
	; ptr 0x0225FA14
	ldr      r3, [pc, #0x64]          ; 022423C0 64309fe5
	ldr      r2, [r0, #4]             ; 022423C4 042090e5
	ldr      r0, [pc, #0x60]          ; 022423C8 60009fe5
	ldrh     r1, [r2, #4]             ; 022423CC b410d2e1
	bic      r1, r1, #0xc00           ; 022423D0 031bc1e3
	orr      r1, r1, #0x400           ; 022423D4 011b81e3
	strh     r1, [r2, #4]             ; 022423D8 b410c2e1
	ldr      r1, [r4]                 ; 022423DC 001094e5
	ldrb     ip, [r1, #8]             ; 022423E0 08c0d1e5
	ldr      r2, [r1, #4]             ; 022423E4 042091e5
	ldr      r1, [r2]                 ; 022423E8 001092e5
	ldrb     r3, [r3, ip]             ; 022423EC 0c30d3e7
	bic      r1, r1, #0xc00           ; 022423F0 031bc1e3
	str      r1, [r2]                 ; 022423F4 001082e5
	ldrh     r1, [r2, #4]             ; 022423F8 b410d2e1
	bic      r1, r1, #0xf000          ; 022423FC 0f1ac1e3
	orr      r1, r1, r3, lsl #12      ; 02242400 031681e1
	strh     r1, [r2, #4]             ; 02242404 b410c2e1
	ldr      r1, [r4]                 ; 02242408 001094e5
	ldr      r2, [r1, #4]             ; 0224240C 042091e5
	ldr      r1, [r2]                 ; 02242410 001092e5
	and      r0, r1, r0               ; 02242414 000001e0
	orr      r0, r0, #0x8b            ; 02242418 8b0080e3
	orr      r0, r0, #0xe60000        ; 0224241C e60880e3
	str      r0, [r2]                 ; 02242420 000082e5
	pop      {r4, pc}                 ; 02242424 1080bde8
	.word    0x02263F04          ; 02242428
	.word    0x0225FA14          ; 0224242C
	.word    0xFE00FF00          ; 02242430


Sub_02242434::
; Contains a loop
; arm at 0x02242434, 0x100 bytes
; calls: Sub_0225BE48, Sub_0225ADC8, Memcpy_0225AC24, Sub_02242604, Sub_0225D0B4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02242434 f0472de9
	mov      r5, #4                   ; 02242438 0450a0e3
	mov      r4, r0                   ; 0224243C 0040a0e1
	; ptr 0x0225FA24
	ldr      r2, [pc, #0xdc]          ; 02242440 dc209fe5
	mov      r1, r5                   ; 02242444 0510a0e1
	mov      r0, #0x1c                ; 02242448 1c00a0e3
	ldrb     r7, [r2, r4]             ; 0224244C 0470d2e7
	bl       Sub_0225BE48             ; 02242450 7c6600eb
	ldr      sb, [pc, #0xcc]          ; 02242454 cc909fe5
	sub      r1, r5, #6               ; 02242458 061045e2
	str      r0, [sb]                 ; 0224245C 000089e5
	strb     r1, [r0, #0x16]          ; 02242460 1610c0e5
	ldr      r0, [sb]                 ; 02242464 000099e5
	cmp      r7, #0                   ; 02242468 000057e3
	strb     r4, [r0, #0x17]          ; 0224246C 1740c0e5
	mov      r8, #0                   ; 02242470 0080a0e3
	ble      .loc_022424C4            ; 02242474 120000da
	; ptr 0x0225FA34
	ldr      r0, [pc, #0xac]          ; 02242478 ac009fe5
	mov      r6, r8                   ; 0224247C 0860a0e1
	add      r5, r0, r4, lsl #1       ; 02242480 845080e0
	mov      r4, #1                   ; 02242484 0140a0e3
	mvn      sl, #0                   ; 02242488 00a0e0e3
.loc_0224248C:
	ldrb     r1, [r8, r5]             ; 0224248C 0510d8e7
	mov      r0, r6                   ; 02242490 0600a0e1
	mov      r2, r4                   ; 02242494 0420a0e1
	bl       Sub_0225ADC8             ; 02242498 4a6200eb
	ldr      r2, [sb]                 ; 0224249C 002099e5
	mov      r1, sl                   ; 022424A0 0a10a0e1
	str      r0, [r2, r8, lsl #2]     ; 022424A4 080182e7
	ldr      r0, [sb]                 ; 022424A8 000099e5
	mov      r2, r4                   ; 022424AC 0420a0e1
	ldr      r0, [r0, r8, lsl #2]     ; 022424B0 080190e7
	bl       Memcpy_0225AC24          ; 022424B4 da6100eb
	add      r8, r8, #1               ; 022424B8 018088e2
	cmp      r8, r7                   ; 022424BC 070058e1
	blt      .loc_0224248C            ; 022424C0 f1ffffba
.loc_022424C4:
	mov      r5, #1                   ; 022424C4 0150a0e3
	mov      r6, #0                   ; 022424C8 0060a0e3
	mov      r0, r6                   ; 022424CC 0600a0e1
	mov      r1, r5                   ; 022424D0 0510a0e1
	mov      r2, r5                   ; 022424D4 0520a0e1
	bl       Sub_0225ADC8             ; 022424D8 3a6200eb
	ldr      r4, [pc, #0x44]          ; 022424DC 44409fe5
	mov      r2, r5                   ; 022424E0 0520a0e1
	ldr      r3, [r4]                 ; 022424E4 003094e5
	sub      r1, r5, #2               ; 022424E8 021045e2
	str      r0, [r3, #8]             ; 022424EC 080083e5
	ldr      r0, [r4]                 ; 022424F0 000094e5
	ldr      r0, [r0, #8]             ; 022424F4 080090e5
	bl       Memcpy_0225AC24          ; 022424F8 c96100eb
	mov      r0, #0xc0                ; 022424FC c000a0e3
	bl       Sub_02242604             ; 02242500 3f0000eb
	mov      r0, r6                   ; 02242504 0600a0e1
	mov      r2, r6                   ; 02242508 0620a0e1
	; func pointer
	ldr      r1, [pc, #0x1c]          ; 0224250C 1c109fe5
	mov      r3, #0x78                ; 02242510 7830a0e3
	bl       Sub_0225D0B4             ; 02242514 e66a00eb
	ldr      r1, [r4]                 ; 02242518 001094e5
	str      r0, [r1, #0xc]           ; 0224251C 0c0081e5
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02242520 f087bde8
	.word    0x0225FA24          ; 02242524
	.word    0x02263F08          ; 02242528
	.word    0x0225FA34          ; 0224252C
	; func pointer -> Sub_02242694
	.word    0x02242694          ; 02242530


Sub_02242534::
; Leaf function (calls nothing)
; arm at 0x02242534, 0x30 bytes
; called from 18 known site(s)
	.arm
	ldr      r0, [pc, #0x1c]          ; 02242534 1c009fe5
	mov      r3, #1                   ; 02242538 0130a0e3
	ldr      r2, [r0]                 ; 0224253C 002090e5
	; func pointer
	ldr      r1, [pc, #0x14]          ; 02242540 14109fe5
	strb     r3, [r2, #0x19]          ; 02242544 1930c2e5
	ldr      r0, [r0]                 ; 02242548 000090e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 0224254C 0cc09fe5
	ldr      r0, [r0, #0xc]           ; 02242550 0c0090e5
	bx       ip                       ; 02242554 1cff2fe1
	.word    0x02263F08          ; 02242558
	; func pointer -> Sub_022428CC
	.word    0x022428CC          ; 0224255C
	; func pointer -> Thunk_0225D150
	.word    0x0225D150          ; 02242560


Sub_02242564::
; Leaf function (calls nothing)
; arm at 0x02242564, 0x14 bytes
; called from 42 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02242564 08009fe5
	ldr      r0, [r0]                 ; 02242568 000090e5
	ldrsb    r0, [r0, #0x16]          ; 0224256C d601d0e1
	bx       lr                       ; 02242570 1eff2fe1
	.word    0x02263F08          ; 02242574


Sub_02242578::
; Leaf function (calls nothing)
; arm at 0x02242578, 0x1C bytes
; called from 21 known site(s)
	.arm
	ldr      r1, [pc, #0x10]          ; 02242578 10109fe5
	ldr      r2, [r1]                 ; 0224257C 002091e5
	ldrsb    r1, [r2, #0x16]          ; 02242580 d611d2e1
	cmn      r1, #1                   ; 02242584 010071e3
	strbeq   r0, [r2, #0x16]          ; 02242588 1600c205
	bx       lr                       ; 0224258C 1eff2fe1
	.word    0x02263F08          ; 02242590


Sub_02242594::
; Leaf function (calls nothing)
; arm at 0x02242594, 0x14 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 02242594 08109fe5
	ldr      r1, [r1]                 ; 02242598 001091e5
	strb     r0, [r1, #0x16]          ; 0224259C 1600c1e5
	bx       lr                       ; 022425A0 1eff2fe1
	.word    0x02263F08          ; 022425A4


Sub_022425A8::
; Leaf function (calls nothing)
; arm at 0x022425A8, 0x2C bytes
; called from 18 known site(s)
	.arm
	ldr      r0, [pc, #0x20]          ; 022425A8 20009fe5
	ldr      r0, [r0]                 ; 022425AC 000090e5
	cmp      r0, #0                   ; 022425B0 000050e3
	moveq    r0, #1                   ; 022425B4 0100a003
	bxeq     lr                       ; 022425B8 1eff2f01
	ldrb     r0, [r0, #0x19]          ; 022425BC 1900d0e5
	cmp      r0, #0                   ; 022425C0 000050e3
	moveq    r0, #1                   ; 022425C4 0100a003
	movne    r0, #0                   ; 022425C8 0000a013
	bx       lr                       ; 022425CC 1eff2fe1
	.word    0x02263F08          ; 022425D0


Sub_022425D4::
; Leaf function (calls nothing)
; arm at 0x022425D4, 0x18 bytes
; called from 23 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 022425D4 0c009fe5
	mov      r1, #0                   ; 022425D8 0010a0e3
	ldr      r0, [r0]                 ; 022425DC 000090e5
	strb     r1, [r0, #0x18]          ; 022425E0 1810c0e5
	bx       lr                       ; 022425E4 1eff2fe1
	.word    0x02263F08          ; 022425E8


Sub_022425EC::
; Leaf function (calls nothing)
; arm at 0x022425EC, 0x18 bytes
; called from 33 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 022425EC 0c009fe5
	mov      r1, #1                   ; 022425F0 0110a0e3
	ldr      r0, [r0]                 ; 022425F4 000090e5
	strb     r1, [r0, #0x18]          ; 022425F8 1810c0e5
	bx       lr                       ; 022425FC 1eff2fe1
	.word    0x02263F08          ; 02242600


Sub_02242604::
; Contains a loop
; arm at 0x02242604, 0x90 bytes
; calls: Sub_0225AB4C
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02242604 f0472de9
	ldr      sb, [pc, #0x74]          ; 02242608 74909fe5
	mov      r8, r0                   ; 0224260C 0080a0e1
	ldr      r2, [sb]                 ; 02242610 002099e5
	; ptr 0x0225FA24
	ldr      r0, [pc, #0x6c]          ; 02242614 6c009fe5
	ldrb     r1, [r2, #0x17]          ; 02242618 1710d2e5
	mvn      r5, #0                   ; 0224261C 0050e0e3
	mov      r7, #0                   ; 02242620 0070a0e3
	ldrb     r6, [r0, r1]             ; 02242624 0160d0e7
	ldr      r0, [r2, #8]             ; 02242628 080092e5
	mov      r1, r5                   ; 0224262C 0510a0e1
	mov      r2, r7                   ; 02242630 0720a0e1
	mov      r3, r8                   ; 02242634 0830a0e1
	bl       Sub_0225AB4C             ; 02242638 436100eb
	cmp      r6, #0                   ; 0224263C 000056e3
	pople    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02242640 f087bdd8
	; ptr 0x0225FA42
	ldr      r4, [pc, #0x40]          ; 02242644 40409fe5
	; ptr 0x0225FA2C
	ldr      sl, [pc, #0x40]          ; 02242648 40a09fe5
.loc_0224264C:
	ldr      r0, [sb]                 ; 0224264C 000099e5
	mov      r1, r5                   ; 02242650 0510a0e1
	ldrb     r2, [r0, #0x17]          ; 02242654 1720d0e5
	ldr      r0, [r0, r7, lsl #2]     ; 02242658 070190e7
	add      r3, r8, #4               ; 0224265C 043088e2
	add      r2, r4, r2, lsl #1       ; 02242660 822084e0
	ldrb     r2, [r7, r2]             ; 02242664 0220d7e7
	lsl      r2, r2, #2               ; 02242668 0221a0e1
	ldrh     r2, [sl, r2]             ; 0224266C b2209ae1
	bl       Sub_0225AB4C             ; 02242670 356100eb
	add      r7, r7, #1               ; 02242674 017087e2
	cmp      r7, r6                   ; 02242678 060057e1
	blt      .loc_0224264C            ; 0224267C f2ffffba
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02242680 f087bde8
	.word    0x02263F08          ; 02242684
	.word    0x0225FA24          ; 02242688
	.word    0x0225FA42          ; 0224268C
	.word    0x0225FA2C          ; 02242690


Sub_02242694::
; General logic (not yet identified)
; arm at 0x02242694, 0x6C bytes
; calls: Sub_0225AC84, Sub_02242604, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02242694 10402de9
	sub      sp, sp, #8               ; 02242698 08d04de2
	ldr      r1, [pc, #0x54]          ; 0224269C 54109fe5
	mov      r4, r0                   ; 022426A0 0040a0e1
	ldr      r0, [r1]                 ; 022426A4 000091e5
	add      r2, sp, #4               ; 022426A8 04208de2
	ldr      r0, [r0, #8]             ; 022426AC 080090e5
	add      r3, sp, #0               ; 022426B0 00308de2
	mov      r1, #0                   ; 022426B4 0010a0e3
	bl       Sub_0225AC84             ; 022426B8 716100eb
	ldr      r0, [sp]                 ; 022426BC 00009de5
	sub      r0, r0, #4               ; 022426C0 040040e2
	str      r0, [sp]                 ; 022426C4 00008de5
	bl       Sub_02242604             ; 022426C8 cdffffeb
	ldr      r0, [sp]                 ; 022426CC 00009de5
	cmp      r0, #0xa8                ; 022426D0 a80050e3
	addgt    sp, sp, #8               ; 022426D4 08d08dc2
	popgt    {r4, pc}                 ; 022426D8 1080bdc8
	mov      r0, #0xa8                ; 022426DC a800a0e3
	bl       Sub_02242604             ; 022426E0 c7ffffeb
	; func pointer
	ldr      r1, [pc, #0x10]          ; 022426E4 10109fe5
	mov      r0, r4                   ; 022426E8 0400a0e1
	bl       Thunk_0225D150           ; 022426EC 976a00eb
	add      sp, sp, #8               ; 022426F0 08d08de2
	pop      {r4, pc}                 ; 022426F4 1080bde8
	.word    0x02263F08          ; 022426F8
	; func pointer -> Sub_02242700
	.word    0x02242700          ; 022426FC


Sub_02242700::
; General logic (not yet identified)
; arm at 0x02242700, 0x50 bytes
; calls: Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02242700 08402de9
	ldr      r1, [pc, #0x3c]          ; 02242704 3c109fe5
	mvn      r3, #0                   ; 02242708 0030e0e3
	ldr      r2, [r1]                 ; 0224270C 002091e5
	strb     r3, [r2, #0x16]          ; 02242710 1630c2e5
	ldr      r3, [r1]                 ; 02242714 003091e5
	ldrh     r2, [r3, #0x14]          ; 02242718 b421d3e1
	add      r2, r2, #1               ; 0224271C 012082e2
	strh     r2, [r3, #0x14]          ; 02242720 b421c3e1
	ldr      r3, [r1]                 ; 02242724 003091e5
	ldrh     r1, [r3, #0x14]          ; 02242728 b411d3e1
	cmp      r1, #4                   ; 0224272C 040051e3
	poplo    {r3, pc}                 ; 02242730 0880bd38
	; func pointer
	ldr      r1, [pc, #0x10]          ; 02242734 10109fe5
	mov      r2, #0                   ; 02242738 0020a0e3
	strh     r2, [r3, #0x14]          ; 0224273C b421c3e1
	bl       Thunk_0225D150           ; 02242740 826a00eb
	pop      {r3, pc}                 ; 02242744 0880bde8
	.word    0x02263F08          ; 02242748
	; func pointer -> Sub_02242750
	.word    0x02242750          ; 0224274C


Sub_02242750::
; Contains a loop
; arm at 0x02242750, 0x17C bytes
; calls: Sub_0225BA40, Sub_0225C3A0, Thunk_0225AA14, Memcpy_0225AD08, Sub_0225AB4C, Memcpy_0225AC24, Sub_0225D0B4
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02242750 f0472de9
	sub      sp, sp, #8               ; 02242754 08d04de2
	ldr      r5, [pc, #0x14c]         ; 02242758 4c519fe5
	; ptr 0x0225FA24
	ldr      r1, [pc, #0x14c]         ; 0224275C 4c119fe5
	ldr      r3, [r5]                 ; 02242760 003095e5
	ldrb     r2, [r3, #0x17]          ; 02242764 1720d3e5
	ldrb     r0, [r3, #0x18]          ; 02242768 1800d3e5
	ldrb     r4, [r1, r2]             ; 0224276C 0240d1e7
	cmp      r0, #0                   ; 02242770 000050e3
	bne      .loc_02242894            ; 02242774 4600001a
	ldrsb    r0, [r3, #0x16]          ; 02242778 d601d3e1
	cmn      r0, #1                   ; 0224277C 010070e3
	addne    sp, sp, #8               ; 02242780 08d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02242784 f087bd18
	cmp      r4, #0                   ; 02242788 000054e3
	mov      r8, #0                   ; 0224278C 0080a0e3
	ble      .loc_02242894            ; 02242790 3f0000da
	; ptr 0x0225FA2C
	ldr      r7, [pc, #0x118]         ; 02242794 18719fe5
	; ptr 0x0225FA42
	ldr      r6, [pc, #0x118]         ; 02242798 18619fe5
	; ptr 0x0225FA20
	ldr      sl, [pc, #0x118]         ; 0224279C 18a19fe5
	add      sb, sp, #0               ; 022427A0 00908de2
.loc_022427A4:
	ldr      r0, [r5]                 ; 022427A4 000095e5
	mov      r1, sl                   ; 022427A8 0a10a0e1
	ldrb     r0, [r0, #0x17]          ; 022427AC 1700d0e5
	mov      r2, sb                   ; 022427B0 0920a0e1
	add      r0, r6, r0, lsl #1       ; 022427B4 800086e0
	ldrb     r0, [r8, r0]             ; 022427B8 0000d8e7
	add      r0, r7, r0, lsl #2       ; 022427BC 000187e0
	bl       Sub_0225BA40             ; 022427C0 9e6400eb
	mov      r0, sb                   ; 022427C4 0900a0e1
	bl       Sub_0225C3A0             ; 022427C8 f46600eb
	cmp      r0, #0                   ; 022427CC 000050e3
	beq      .loc_02242888            ; 022427D0 2c00000a
	ldr      sb, [pc, #0xd0]          ; 022427D4 d0909fe5
	ldr      r2, [sb]                 ; 022427D8 002099e5
	ldr      r0, [r2, #0x10]          ; 022427DC 100092e5
	cmp      r0, #0                   ; 022427E0 000050e3
	bne      .loc_02242894            ; 022427E4 2a00001a
	ldrb     r1, [r2, #0x17]          ; 022427E8 1710d2e5
	; ptr 0x0225FA34
	ldr      r0, [pc, #0xcc]          ; 022427EC cc009fe5
	mov      r5, #0                   ; 022427F0 0050a0e3
	add      r0, r0, r1, lsl #1       ; 022427F4 810080e0
	ldrb     r4, [r8, r0]             ; 022427F8 0040d8e7
	ldr      r0, [r2, r8, lsl #2]     ; 022427FC 080192e7
	mov      r1, r5                   ; 02242800 0510a0e1
	bl       Thunk_0225AA14           ; 02242804 826000eb
	mov      r2, r0                   ; 02242808 0020a0e1
	mov      r0, r5                   ; 0224280C 0500a0e1
	add      r1, r4, #1               ; 02242810 011084e2
	bl       Memcpy_0225AD08          ; 02242814 3b6100eb
	ldr      r0, [sb]                 ; 02242818 000099e5
	; ptr 0x0225FA2E
	ldr      r3, [pc, #0xa0]          ; 0224281C a0309fe5
	ldrb     r2, [r0, #0x17]          ; 02242820 1720d0e5
	sub      r4, r5, #1               ; 02242824 014045e2
	ldr      r0, [r0, r8, lsl #2]     ; 02242828 080190e7
	add      r2, r6, r2, lsl #1       ; 0224282C 822086e0
	ldrb     r2, [r8, r2]             ; 02242830 0220d8e7
	mov      r1, r4                   ; 02242834 0410a0e1
	lsl      r6, r2, #2               ; 02242838 0261a0e1
	ldrh     r2, [r7, r6]             ; 0224283C b62097e1
	ldrh     r3, [r3, r6]             ; 02242840 b63093e1
	bl       Sub_0225AB4C             ; 02242844 c06000eb
	ldr      r0, [sb]                 ; 02242848 000099e5
	mov      r1, r4                   ; 0224284C 0410a0e1
	ldr      r0, [r0, r8, lsl #2]     ; 02242850 080190e7
	mov      r2, #1                   ; 02242854 0120a0e3
	bl       Memcpy_0225AC24          ; 02242858 f16000eb
	; func pointer
	ldr      r1, [pc, #0x64]          ; 0224285C 64109fe5
	mov      r0, r5                   ; 02242860 0500a0e1
	mov      r2, r5                   ; 02242864 0520a0e1
	mov      r3, #0x6e                ; 02242868 6e30a0e3
	bl       Sub_0225D0B4             ; 0224286C 106a00eb
	ldr      r1, [sb]                 ; 02242870 001099e5
	add      sp, sp, #8               ; 02242874 08d08de2
	str      r0, [r1, #0x10]          ; 02242878 100081e5
	ldr      r0, [sb]                 ; 0224287C 000099e5
	strb     r8, [r0, #0x16]          ; 02242880 1680c0e5
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02242884 f087bde8
.loc_02242888:
	add      r8, r8, #1               ; 02242888 018088e2
	cmp      r8, r4                   ; 0224288C 040058e1
	blt      .loc_022427A4            ; 02242890 c3ffffba
.loc_02242894:
	ldr      r0, [pc, #0x10]          ; 02242894 10009fe5
	mvn      r1, #0                   ; 02242898 0010e0e3
	ldr      r0, [r0]                 ; 0224289C 000090e5
	strb     r1, [r0, #0x16]          ; 022428A0 1610c0e5
	add      sp, sp, #8               ; 022428A4 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 022428A8 f087bde8
	.word    0x02263F08          ; 022428AC
	.word    0x0225FA24          ; 022428B0
	.word    0x0225FA2C          ; 022428B4
	.word    0x0225FA42          ; 022428B8
	.word    0x0225FA20          ; 022428BC
	.word    0x0225FA34          ; 022428C0
	.word    0x0225FA2E          ; 022428C4
	; func pointer -> Sub_022429AC
	.word    0x022429AC          ; 022428C8


Sub_022428CC::
; General logic (not yet identified)
; arm at 0x022428CC, 0x64 bytes
; calls: Sub_0225AC84, Sub_02242604, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 022428CC 10402de9
	sub      sp, sp, #8               ; 022428D0 08d04de2
	ldr      r1, [pc, #0x4c]          ; 022428D4 4c109fe5
	mov      r4, r0                   ; 022428D8 0040a0e1
	ldr      r0, [r1]                 ; 022428DC 000091e5
	add      r2, sp, #4               ; 022428E0 04208de2
	ldr      r0, [r0, #8]             ; 022428E4 080090e5
	add      r3, sp, #0               ; 022428E8 00308de2
	mov      r1, #0                   ; 022428EC 0010a0e3
	bl       Sub_0225AC84             ; 022428F0 e36000eb
	ldr      r0, [sp]                 ; 022428F4 00009de5
	add      r0, r0, #4               ; 022428F8 040080e2
	str      r0, [sp]                 ; 022428FC 00008de5
	bl       Sub_02242604             ; 02242900 3fffffeb
	ldr      r0, [sp]                 ; 02242904 00009de5
	cmp      r0, #0xc0                ; 02242908 c00050e3
	addlt    sp, sp, #8               ; 0224290C 08d08db2
	poplt    {r4, pc}                 ; 02242910 1080bdb8
	; func pointer
	ldr      r1, [pc, #0x10]          ; 02242914 10109fe5
	mov      r0, r4                   ; 02242918 0400a0e1
	bl       Thunk_0225D150           ; 0224291C 0b6a00eb
	add      sp, sp, #8               ; 02242920 08d08de2
	pop      {r4, pc}                 ; 02242924 1080bde8
	.word    0x02263F08          ; 02242928
	; func pointer -> Sub_02242930
	.word    0x02242930          ; 0224292C


Sub_02242930::
; Contains a loop
; arm at 0x02242930, 0x7C bytes
; calls: Sub_0225D158, Sub_0225A994, Sub_0225BE6C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02242930 38402de9
	mov      r4, #0                   ; 02242934 0040a0e3
	mov      r1, r0                   ; 02242938 0010a0e1
	mov      r0, r4                   ; 0224293C 0400a0e1
	bl       Sub_0225D158             ; 02242940 046a00eb
	ldr      r0, [pc, #0x58]          ; 02242944 58009fe5
	ldr      r0, [r0]                 ; 02242948 000090e5
	ldr      r1, [r0, #0x10]          ; 0224294C 101090e5
	cmp      r1, #0                   ; 02242950 000051e3
	beq      .loc_02242960            ; 02242954 0100000a
	mov      r0, r4                   ; 02242958 0400a0e1
	bl       Sub_0225D158             ; 0224295C fd6900eb
.loc_02242960:
	ldr      r4, [pc, #0x3c]          ; 02242960 3c409fe5
	mov      r5, #0                   ; 02242964 0050a0e3
.loc_02242968:
	ldr      r0, [r4]                 ; 02242968 000094e5
	ldr      r0, [r0, r5, lsl #2]     ; 0224296C 050190e7
	cmp      r0, #0                   ; 02242970 000050e3
	beq      .loc_0224297C            ; 02242974 0000000a
	bl       Sub_0225A994             ; 02242978 056000eb
.loc_0224297C:
	add      r5, r5, #1               ; 0224297C 015085e2
	cmp      r5, #2                   ; 02242980 020055e3
	blt      .loc_02242968            ; 02242984 f7ffffba
	ldr      r0, [pc, #0x14]          ; 02242988 14009fe5
	ldr      r0, [r0]                 ; 0224298C 000090e5
	ldr      r0, [r0, #8]             ; 02242990 080090e5
	bl       Sub_0225A994             ; 02242994 fe5f00eb
	ldr      r0, [pc, #8]             ; 02242998 08009fe5
	bl       Sub_0225BE6C             ; 0224299C 326500eb
	pop      {r3, r4, r5, pc}         ; 022429A0 3880bde8
	.word    0x02263F08          ; 022429A4
	.word    0x02263F08          ; 022429A8


Sub_022429AC::
; Contains a loop
; arm at 0x022429AC, 0xF0 bytes
; calls: Thunk_0225AA14, Memcpy_0225AD08, Memcpy_0225AC24, Sub_02242604, Sub_0225D158
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 022429AC f84f2de9
	ldr      r4, [pc, #0xd8]          ; 022429B0 d8409fe5
	str      r0, [sp]                 ; 022429B4 00008de5
	ldr      r1, [r4]                 ; 022429B8 001094e5
	ldrh     r0, [r1, #0x14]          ; 022429BC b401d1e1
	add      r0, r0, #1               ; 022429C0 010080e2
	strh     r0, [r1, #0x14]          ; 022429C4 b401c1e1
	ldr      r1, [r4]                 ; 022429C8 001094e5
	ldrh     r0, [r1, #0x14]          ; 022429CC b401d1e1
	cmp      r0, #0x10                ; 022429D0 100050e3
	poplo    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022429D4 f88fbd38
	ldrb     r1, [r1, #0x17]          ; 022429D8 1710d1e5
	; ptr 0x0225FA24
	ldr      r0, [pc, #0xb0]          ; 022429DC b0009fe5
	mov      sb, #0                   ; 022429E0 0090a0e3
	ldrb     r8, [r0, r1]             ; 022429E4 0180d0e7
	cmp      r8, #0                   ; 022429E8 000058e3
	ble      .loc_02242A4C            ; 022429EC 160000da
	; ptr 0x0225FA34
	ldr      r7, [pc, #0xa0]          ; 022429F0 a0709fe5
	mov      r6, sb                   ; 022429F4 0960a0e1
	mvn      r5, #0                   ; 022429F8 0050e0e3
	mov      fp, #1                   ; 022429FC 01b0a0e3
.loc_02242A00:
	ldr      r0, [r4]                 ; 02242A00 000094e5
	mov      r1, r6                   ; 02242A04 0610a0e1
	ldrb     r2, [r0, #0x17]          ; 02242A08 1720d0e5
	ldr      r0, [r0, sb, lsl #2]     ; 02242A0C 090190e7
	add      r2, r7, r2, lsl #1       ; 02242A10 822087e0
	ldrb     sl, [sb, r2]             ; 02242A14 02a0d9e7
	bl       Thunk_0225AA14           ; 02242A18 fd5f00eb
	mov      r2, r0                   ; 02242A1C 0020a0e1
	mov      r0, r6                   ; 02242A20 0600a0e1
	mov      r1, sl                   ; 02242A24 0a10a0e1
	bl       Memcpy_0225AD08          ; 02242A28 b66000eb
	ldr      r0, [r4]                 ; 02242A2C 000094e5
	mov      r1, r5                   ; 02242A30 0510a0e1
	ldr      r0, [r0, sb, lsl #2]     ; 02242A34 090190e7
	mov      r2, fp                   ; 02242A38 0b20a0e1
	bl       Memcpy_0225AC24          ; 02242A3C 786000eb
	add      sb, sb, #1               ; 02242A40 019089e2
	cmp      sb, r8                   ; 02242A44 080059e1
	blt      .loc_02242A00            ; 02242A48 ecffffba
.loc_02242A4C:
	mov      r0, #0xa8                ; 02242A4C a800a0e3
	bl       Sub_02242604             ; 02242A50 ebfeffeb
	ldr      r1, [pc, #0x34]          ; 02242A54 34109fe5
	mov      r0, #0                   ; 02242A58 0000a0e3
	ldr      r2, [r1]                 ; 02242A5C 002091e5
	sub      r3, r0, #1               ; 02242A60 013040e2
	strh     r0, [r2, #0x14]          ; 02242A64 b401c2e1
	ldr      r2, [r1]                 ; 02242A68 002091e5
	strb     r3, [r2, #0x16]          ; 02242A6C 1630c2e5
	ldr      r2, [r1]                 ; 02242A70 002091e5
	ldr      r1, [r2, #0x10]          ; 02242A74 101092e5
	cmp      r1, #0                   ; 02242A78 000051e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02242A7C f88fbd08
	ldr      r1, [sp]                 ; 02242A80 00109de5
	str      r0, [r2, #0x10]          ; 02242A84 100082e5
	bl       Sub_0225D158             ; 02242A88 b26900eb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02242A8C f88fbde8
	.word    0x02263F08          ; 02242A90
	.word    0x0225FA24          ; 02242A94
	.word    0x0225FA34          ; 02242A98


UiSub_02242A9C::
; Leaf function (calls nothing)
; arm at 0x02242A9C, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02242A9C 08009fe5
	mov      r1, #0                   ; 02242AA0 0010a0e3
	strb     r1, [r0]                 ; 02242AA4 0010c0e5
	bx       lr                       ; 02242AA8 1eff2fe1
	.word    0x02263F0C          ; 02242AAC


UiJtNull_02242AB0::
; Accesses hardware: Engine B display regs
; References strings: "char/jtNull.nsc.l"
; arm at 0x02242AB0, 0xD8 bytes, class: display
; calls: UiSub_02242C24, Display_0225B48C, Sub_02246A7C, Sub_02242E1C, Sub_0225B890, Sub_0225B9F8
; called from 19 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02242AB0 f8432de9
	sub      sp, sp, #0x10            ; 02242AB4 10d04de2
	ldr      r4, [pc, #0xb0]          ; 02242AB8 b0409fe5
	mov      sb, r0                   ; 02242ABC 0090a0e1
	ldrb     r0, [r4]                 ; 02242AC0 0000d4e5
	mov      r8, r1                   ; 02242AC4 0180a0e1
	mov      r5, r2                   ; 02242AC8 0250a0e1
	cmp      r0, #0                   ; 02242ACC 000050e3
	addne    sp, sp, #0x10            ; 02242AD0 10d08d12
	movne    r0, #0                   ; 02242AD4 0000a013
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02242AD8 f883bd18
	; string "char/jtNull.nsc.l"
	ldr      r0, [pc, #0x90]          ; 02242ADC 90009fe5
	; func pointer
	ldr      r1, [pc, #0x90]          ; 02242AE0 90109fe5
	bl       UiSub_02242C24           ; 02242AE4 4e0000eb
	mov      r7, #1                   ; 02242AE8 0170a0e3
	mov      r6, #0                   ; 02242AEC 0060a0e3
	ldr      r3, [pc, #0x84]          ; 02242AF0 84309fe5
	; HW: Engine B display regs
	ldr      r2, [pc, #0x84]          ; 02242AF4 84209fe5
	mov      r0, r7                   ; 02242AF8 0700a0e1
	mov      r1, r6                   ; 02242AFC 0610a0e1
	; HW: Engine B display regs
	str      r3, [r2]                 ; 02242B00 003082e5
	bl       Display_0225B48C         ; 02242B04 606200eb
	mov      r1, sb                   ; 02242B08 0910a0e1
	mov      r2, r8                   ; 02242B0C 0820a0e1
	mov      r3, r5                   ; 02242B10 0530a0e1
	mov      r5, r0                   ; 02242B14 0050a0e1
	ldr      r0, [pc, #0x64]          ; 02242B18 64009fe5
	ldr      r0, [r0]                 ; 02242B1C 000090e5
	bl       Sub_02246A7C             ; 02242B20 d50f00eb
	mov      r8, r0                   ; 02242B24 0080a0e1
	bl       Sub_02242E1C             ; 02242B28 bb0000eb
	mov      r2, r6                   ; 02242B2C 0620a0e1
	mov      r1, #0x40                ; 02242B30 4010a0e3
	str      r1, [sp]                 ; 02242B34 00108de5
	mov      r1, #2                   ; 02242B38 0210a0e3
	str      r1, [sp, #4]             ; 02242B3C 04108de5
	str      r0, [sp, #8]             ; 02242B40 08008de5
	str      r8, [sp, #0xc]           ; 02242B44 0c808de5
	mov      r0, r5                   ; 02242B48 0500a0e1
	mov      r1, #0x14                ; 02242B4C 1410a0e3
	mov      r3, #0xd8                ; 02242B50 d830a0e3
	bl       Sub_0225B890             ; 02242B54 4d6300eb
	mov      r0, r5                   ; 02242B58 0500a0e1
	bl       Sub_0225B9F8             ; 02242B5C a56300eb
	strb     r7, [r4]                 ; 02242B60 0070c4e5
	mov      r0, r7                   ; 02242B64 0700a0e1
	add      sp, sp, #0x10            ; 02242B68 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02242B6C f883bde8
	.word    0x02263F0C          ; 02242B70
	; ptr to string "char/jtNull.nsc.l"
	.word    0x02260630          ; 02242B74
	.word    0x020027B0          ; 02242B78
	.word    0x01920000          ; 02242B7C
	; HW: Engine B display regs
	.word    0x04001010          ; 02242B80
	.word    0x02263F98          ; 02242B84


Sub_02242B88::
; General logic (not yet identified)
; arm at 0x02242B88, 0x38 bytes
; calls: Sub_0225B6DC
; called from 28 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02242B88 38402de9
	ldr      r4, [pc, #0x28]          ; 02242B8C 28409fe5
	ldrb     r0, [r4]                 ; 02242B90 0000d4e5
	cmp      r0, #0                   ; 02242B94 000050e3
	moveq    r0, #0                   ; 02242B98 0000a003
	popeq    {r3, r4, r5, pc}         ; 02242B9C 3880bd08
	mov      r5, #1                   ; 02242BA0 0150a0e3
	mov      r0, r5                   ; 02242BA4 0500a0e1
	bl       Sub_0225B6DC             ; 02242BA8 cb6200eb
	mov      r1, #0                   ; 02242BAC 0010a0e3
	mov      r0, r5                   ; 02242BB0 0500a0e1
	strb     r1, [r4]                 ; 02242BB4 0010c4e5
	pop      {r3, r4, r5, pc}         ; 02242BB8 3880bde8
	.word    0x02263F0C          ; 02242BBC


Sub_02242BC0::
; References strings: "jefgisk"
; arm at 0x02242BC0, 0x64 bytes
; calls: Thunk_022468FC
; called from 10 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02242BC0 38402de9
	ldr      r4, [pc, #0x50]          ; 02242BC4 50409fe5
	mov      r5, r0                   ; 02242BC8 0050a0e1
	mov      r0, r4                   ; 02242BCC 0400a0e1
	mov      r1, r5                   ; 02242BD0 0510a0e1
	mov      r2, #0x3f                ; 02242BD4 3f20a0e3
	bl       Memcpy_0201EADC          ; 02242BD8 bf6ff7eb
	ldrb     r0, [r5, #5]             ; 02242BDC 0500d5e5
	cmp      r0, #0x78                ; 02242BE0 780050e3
	moveq    r0, r4                   ; 02242BE4 0400a001
	popeq    {r3, r4, r5, pc}         ; 02242BE8 3880bd08
	bl       Thunk_022468FC           ; 02242BEC 420f00eb
	ldrb     r1, [r5, #5]             ; 02242BF0 0510d5e5
	cmp      r1, #0x79                ; 02242BF4 790051e3
	bne      .loc_02242C08            ; 02242BF8 0200001a
	cmp      r0, #0                   ; 02242BFC 000050e3
	movne    r0, r4                   ; 02242C00 0400a011
	popne    {r3, r4, r5, pc}         ; 02242C04 3880bd18
.loc_02242C08:
	; string "jefgisk"
	ldr      r1, [pc, #0x10]          ; 02242C08 10109fe5
	ldrb     r1, [r1, r0]             ; 02242C0C 0010d1e7
	ldr      r0, [pc, #4]             ; 02242C10 04009fe5
	strb     r1, [r0, #5]             ; 02242C14 0510c0e5
	pop      {r3, r4, r5, pc}         ; 02242C18 3880bde8
	.word    0x02263F10          ; 02242C1C
	; ptr to string "jefgisk"
	.word    0x0225FA60          ; 02242C20


UiSub_02242C24::
; General logic (not yet identified)
; arm at 0x02242C24, 0x40 bytes
; calls: Sub_02242BC0, Sub_0225A59C, Sub_0225A69C
; called from 39 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02242C24 38402de9
	mov      r5, r1                   ; 02242C28 0150a0e1
	bl       Sub_02242BC0             ; 02242C2C e3ffffeb
	add      r1, sp, #0               ; 02242C30 00108de2
	mov      r2, #4                   ; 02242C34 0420a0e3
	bl       Sub_0225A59C             ; 02242C38 575e00eb
	ldr      r1, [sp]                 ; 02242C3C 00109de5
	mov      r4, r0                   ; 02242C40 0040a0e1
	bl       CacheMpu_02006154        ; 02242C44 420df7eb
	ldr      r2, [sp]                 ; 02242C48 00209de5
	mov      r0, r4                   ; 02242C4C 0400a0e1
	mov      r1, #0                   ; 02242C50 0010a0e3
	blx      r5                       ; 02242C54 35ff2fe1
	mov      r0, r4                   ; 02242C58 0400a0e1
	bl       Sub_0225A69C             ; 02242C5C 8e5e00eb
	pop      {r3, r4, r5, pc}         ; 02242C60 3880bde8


Sub_02242C64::
; General logic (not yet identified)
; arm at 0x02242C64, 0x50 bytes
; calls: Sub_02246898, Sub_02255A74, Sub_02255FF0
; called from 12 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02242C64 18402de9
	sub      sp, sp, #4               ; 02242C68 04d04de2
	mov      r4, r0                   ; 02242C6C 0040a0e1
	add      r0, sp, #0               ; 02242C70 00008de2
	mov      r1, #0                   ; 02242C74 0010a0e3
	bl       Sub_02246898             ; 02242C78 060f00eb
	ldr      r0, [sp]                 ; 02242C7C 00009de5
	cmp      r0, #1                   ; 02242C80 010050e3
	bne      .loc_02242C98            ; 02242C84 0300001a
	mov      r0, r4                   ; 02242C88 0400a0e1
	bl       Sub_02255A74             ; 02242C8C 784b00eb
	add      sp, sp, #4               ; 02242C90 04d08de2
	pop      {r3, r4, pc}             ; 02242C94 1880bde8
.loc_02242C98:
	cmp      r0, #2                   ; 02242C98 020050e3
	addne    sp, sp, #4               ; 02242C9C 04d08d12
	popne    {r3, r4, pc}             ; 02242CA0 1880bd18
	mov      r0, r4                   ; 02242CA4 0400a0e1
	bl       Sub_02255FF0             ; 02242CA8 d04c00eb
	add      sp, sp, #4               ; 02242CAC 04d08de2
	pop      {r3, r4, pc}             ; 02242CB0 1880bde8


Sub_02242CB4::
; General logic (not yet identified)
; arm at 0x02242CB4, 0x38 bytes
; calls: Sub_02246898, Sub_02242434
; called from 21 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02242CB4 18402de9
	sub      sp, sp, #4               ; 02242CB8 04d04de2
	mov      r4, r0                   ; 02242CBC 0040a0e1
	add      r1, sp, #0               ; 02242CC0 00108de2
	mov      r0, #0                   ; 02242CC4 0000a0e3
	bl       Sub_02246898             ; 02242CC8 f20e00eb
	ldr      r0, [sp]                 ; 02242CCC 00009de5
	cmp      r0, #1                   ; 02242CD0 010050e3
	addne    sp, sp, #4               ; 02242CD4 04d08d12
	popne    {r3, r4, pc}             ; 02242CD8 1880bd18
	mov      r0, r4                   ; 02242CDC 0400a0e1
	bl       Sub_02242434             ; 02242CE0 d3fdffeb
	add      sp, sp, #4               ; 02242CE4 04d08de2
	pop      {r3, r4, pc}             ; 02242CE8 1880bde8


Sub_02242CEC::
; General logic (not yet identified)
; arm at 0x02242CEC, 0x74 bytes
; calls: Display_0225B48C, Sub_02246A64, Sub_02242E1C, Sub_0225B890, Sub_0225B9F8
; called from 20 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02242CEC 38402de9
	sub      sp, sp, #0x10            ; 02242CF0 10d04de2
	mov      r4, r0                   ; 02242CF4 0040a0e1
	mov      r0, #0                   ; 02242CF8 0000a0e3
	mov      r1, r0                   ; 02242CFC 0010a0e1
	bl       Display_0225B48C         ; 02242D00 e16100eb
	ldr      r1, [pc, #0x50]          ; 02242D04 50109fe5
	mov      r5, r0                   ; 02242D08 0050a0e1
	ldr      r0, [r1]                 ; 02242D0C 000091e5
	mov      r1, r4                   ; 02242D10 0410a0e1
	bl       Sub_02246A64             ; 02242D14 520f00eb
	mov      r4, r0                   ; 02242D18 0040a0e1
	bl       Sub_02242E1C             ; 02242D1C 3e0000eb
	mov      r1, #0x70                ; 02242D20 7010a0e3
	str      r1, [sp]                 ; 02242D24 00108de5
	mov      r1, #2                   ; 02242D28 0210a0e3
	str      r1, [sp, #4]             ; 02242D2C 04108de5
	str      r0, [sp, #8]             ; 02242D30 08008de5
	str      r4, [sp, #0xc]           ; 02242D34 0c408de5
	mov      r0, r5                   ; 02242D38 0500a0e1
	mov      r1, #0xd                 ; 02242D3C 0d10a0e3
	mov      r2, #0x28                ; 02242D40 2820a0e3
	mov      r3, #0xe6                ; 02242D44 e630a0e3
	bl       Sub_0225B890             ; 02242D48 d06200eb
	mov      r0, r5                   ; 02242D4C 0500a0e1
	bl       Sub_0225B9F8             ; 02242D50 286300eb
	add      sp, sp, #0x10            ; 02242D54 10d08de2
	pop      {r3, r4, r5, pc}         ; 02242D58 3880bde8
	.word    0x02263F98          ; 02242D5C


Sub_02242D60::
; General logic (not yet identified)
; arm at 0x02242D60, 0xBC bytes
; calls: Display_0225B48C, Sub_02246A64, Sub_02242E1C, Sub_0225B890, Thunk_022468FC, Sub_0225B700, Sub_0225B9F8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02242D60 f0412de9
	sub      sp, sp, #0x10            ; 02242D64 10d04de2
	mov      r5, r0                   ; 02242D68 0050a0e1
	mov      r0, #0                   ; 02242D6C 0000a0e3
	mov      r6, r1                   ; 02242D70 0160a0e1
	mov      r1, r0                   ; 02242D74 0010a0e1
	bl       Display_0225B48C         ; 02242D78 c36100eb
	ldr      r1, [pc, #0x8c]          ; 02242D7C 8c109fe5
	mov      r4, r0                   ; 02242D80 0040a0e1
	ldr      r0, [r1]                 ; 02242D84 000091e5
	mov      r1, r6                   ; 02242D88 0610a0e1
	bl       Sub_02246A64             ; 02242D8C 340f00eb
	mov      r6, r0                   ; 02242D90 0060a0e1
	bl       Sub_02242E1C             ; 02242D94 200000eb
	mov      r1, #0x5e                ; 02242D98 5e10a0e3
	str      r1, [sp]                 ; 02242D9C 00108de5
	mov      r8, #2                   ; 02242DA0 0280a0e3
	str      r8, [sp, #4]             ; 02242DA4 04808de5
	str      r0, [sp, #8]             ; 02242DA8 08008de5
	mov      r7, #0xd                 ; 02242DAC 0d70a0e3
	mov      r0, r4                   ; 02242DB0 0400a0e1
	mov      r1, r7                   ; 02242DB4 0710a0e1
	mov      r2, #0x3c                ; 02242DB8 3c20a0e3
	mov      r3, #0xe6                ; 02242DBC e630a0e3
	str      r6, [sp, #0xc]           ; 02242DC0 0c608de5
	bl       Sub_0225B890             ; 02242DC4 b16200eb
	bl       Thunk_022468FC           ; 02242DC8 cb0e00eb
	mov      r6, r0                   ; 02242DCC 0060a0e1
	bl       Thunk_022468FC           ; 02242DD0 c90e00eb
	add      r1, r7, #0x1fc           ; 02242DD4 7f1f87e2
	stm      sp, {r1, r5}             ; 02242DD8 22008de8
	lsl      r5, r0, #2               ; 02242DDC 0051a0e1
	; ptr 0x0225FA86
	ldr      r2, [pc, #0x2c]          ; 02242DE0 2c209fe5
	; ptr 0x0225FA84
	ldr      r1, [pc, #0x2c]          ; 02242DE4 2c109fe5
	lsl      ip, r6, #2               ; 02242DE8 06c1a0e1
	ldrh     r1, [r1, ip]             ; 02242DEC bc1091e1
	ldrh     r2, [r2, r5]             ; 02242DF0 b52092e1
	mov      r3, r8                   ; 02242DF4 0830a0e1
	mov      r0, r4                   ; 02242DF8 0400a0e1
	bl       Sub_0225B700             ; 02242DFC 3f6200eb
	mov      r0, r4                   ; 02242E00 0400a0e1
	bl       Sub_0225B9F8             ; 02242E04 fb6200eb
	add      sp, sp, #0x10            ; 02242E08 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02242E0C f081bde8
	.word    0x02263F98          ; 02242E10
	.word    0x0225FA86          ; 02242E14
	.word    0x0225FA84          ; 02242E18


Sub_02242E1C::
; General logic (not yet identified)
; arm at 0x02242E1C, 0x18 bytes
; calls: Thunk_022468FC
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 02242E1C 08402de9
	bl       Thunk_022468FC           ; 02242E20 b50e00eb
	; ptr 0x0225FA68
	ldr      r1, [pc, #4]             ; 02242E24 04109fe5
	ldr      r0, [r1, r0, lsl #2]     ; 02242E28 000191e7
	pop      {r3, pc}                 ; 02242E2C 0880bde8
	.word    0x0225FA68          ; 02242E30


UiSub_02242E34::
; General logic (not yet identified)
; arm at 0x02242E34, 0x20 bytes
; calls: Sub_0225BE48
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02242E34 08402de9
	mov      r0, #0x10                ; 02242E38 1000a0e3
	mov      r1, #4                   ; 02242E3C 0410a0e3
	bl       Sub_0225BE48             ; 02242E40 006400eb
	ldr      r1, [pc, #4]             ; 02242E44 04109fe5
	str      r0, [r1]                 ; 02242E48 000081e5
	pop      {r3, pc}                 ; 02242E4C 0880bde8
	.word    0x02263F50          ; 02242E50


Sub_02242E54::
; General logic (not yet identified)
; arm at 0x02242E54, 0x18 bytes
; calls: Sub_02242FF8, Sub_0225BE6C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02242E54 08402de9
	bl       Sub_02242FF8             ; 02242E58 660000eb
	ldr      r0, [pc, #4]             ; 02242E5C 04009fe5
	bl       Sub_0225BE6C             ; 02242E60 016400eb
	pop      {r3, pc}                 ; 02242E64 0880bde8
	.word    0x02263F50          ; 02242E68


Sub_02242E6C::
; Contains a loop
; arm at 0x02242E6C, 0xAC bytes
; calls: Sub_02242FF8, Sub_0225ADC8, Memcpy_0225AC24, Sub_0225AB4C
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02242E6C f84f2de9
	mov      r4, r0                   ; 02242E70 0040a0e1
	mov      fp, r1                   ; 02242E74 01b0a0e1
	str      r2, [sp]                 ; 02242E78 00208de5
	mov      sl, r3                   ; 02242E7C 03a0a0e1
	bl       Sub_02242FF8             ; 02242E80 5c0000eb
	; ptr 0x0225FAA0
	ldr      r0, [pc, #0x84]          ; 02242E84 84009fe5
	mov      sb, #0                   ; 02242E88 0090a0e3
	add      r7, r0, r4, lsl #1       ; 02242E8C 847080e0
	ldr      r4, [pc, #0x7c]          ; 02242E90 7c409fe5
	mov      r8, sb                   ; 02242E94 0980a0e1
	mov      r6, #1                   ; 02242E98 0160a0e3
	mvn      r5, #0                   ; 02242E9C 0050e0e3
.loc_02242EA0:
	ldrb     r1, [sb, r7]             ; 02242EA0 0710d9e7
	mov      r0, r8                   ; 02242EA4 0800a0e1
	mov      r2, r6                   ; 02242EA8 0620a0e1
	bl       Sub_0225ADC8             ; 02242EAC c55f00eb
	ldr      r2, [r4]                 ; 02242EB0 002094e5
	mov      r1, r5                   ; 02242EB4 0510a0e1
	str      r0, [r2, sb, lsl #2]     ; 02242EB8 090182e7
	ldr      r0, [r4]                 ; 02242EBC 000094e5
	mov      r2, r6                   ; 02242EC0 0620a0e1
	ldr      r0, [r0, sb, lsl #2]     ; 02242EC4 090190e7
	bl       Memcpy_0225AC24          ; 02242EC8 555f00eb
	add      sb, sb, #1               ; 02242ECC 019089e2
	cmp      sb, #2                   ; 02242ED0 020059e3
	blt      .loc_02242EA0            ; 02242ED4 f1ffffba
	ldr      r4, [pc, #0x34]          ; 02242ED8 34409fe5
	mov      r1, r5                   ; 02242EDC 0510a0e1
	ldr      r0, [r4]                 ; 02242EE0 000094e5
	mov      r2, fp                   ; 02242EE4 0b20a0e1
	ldr      r0, [r0]                 ; 02242EE8 000090e5
	mov      r3, sl                   ; 02242EEC 0a30a0e1
	bl       Sub_0225AB4C             ; 02242EF0 155f00eb
	ldr      r0, [r4]                 ; 02242EF4 000094e5
	ldr      r2, [sp]                 ; 02242EF8 00209de5
	ldr      r0, [r0, #4]             ; 02242EFC 040090e5
	mov      r1, r5                   ; 02242F00 0510a0e1
	mov      r3, sl                   ; 02242F04 0a30a0e1
	bl       Sub_0225AB4C             ; 02242F08 0f5f00eb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02242F0C f88fbde8
	.word    0x0225FAA0          ; 02242F10
	.word    0x02263F50          ; 02242F14


Sub_02242F18::
; Contains a loop
; arm at 0x02242F18, 0xE0 bytes
; calls: Sub_02242FF8, Sub_0225ADC8, Memcpy_0225AC24, Sub_0225AB4C
; called from 10 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02242F18 f84f2de9
	sub      sp, sp, #8               ; 02242F1C 08d04de2
	mov      sl, r0                   ; 02242F20 00a0a0e1
	mov      fp, r1                   ; 02242F24 01b0a0e1
	str      r2, [sp]                 ; 02242F28 00208de5
	str      r3, [sp, #4]             ; 02242F2C 04308de5
	mov      r8, #6                   ; 02242F30 0680a0e3
	bl       Sub_02242FF8             ; 02242F34 2f0000eb
	mov      sb, #0                   ; 02242F38 0090a0e3
	ldr      r4, [pc, #0xb0]          ; 02242F3C b0409fe5
	mov      r7, sb                   ; 02242F40 0970a0e1
	mov      r6, #1                   ; 02242F44 0160a0e3
	mvn      r5, #0                   ; 02242F48 0050e0e3
.loc_02242F4C:
	mov      r0, r7                   ; 02242F4C 0700a0e1
	mov      r1, r8                   ; 02242F50 0810a0e1
	mov      r2, r6                   ; 02242F54 0620a0e1
	bl       Sub_0225ADC8             ; 02242F58 9a5f00eb
	ldr      r2, [r4]                 ; 02242F5C 002094e5
	mov      r1, r5                   ; 02242F60 0510a0e1
	str      r0, [r2, sb, lsl #2]     ; 02242F64 090182e7
	ldr      r0, [r4]                 ; 02242F68 000094e5
	mov      r2, r6                   ; 02242F6C 0620a0e1
	ldr      r0, [r0, sb, lsl #2]     ; 02242F70 090190e7
	bl       Memcpy_0225AC24          ; 02242F74 2a5f00eb
	add      sb, sb, #1               ; 02242F78 019089e2
	cmp      sb, #4                   ; 02242F7C 040059e3
	add      r8, r8, #1               ; 02242F80 018088e2
	blt      .loc_02242F4C            ; 02242F84 f0ffffba
	ldr      r4, [pc, #0x64]          ; 02242F88 64409fe5
	ldr      r3, [sp]                 ; 02242F8C 00309de5
	ldr      r0, [r4]                 ; 02242F90 000094e5
	mov      r1, r5                   ; 02242F94 0510a0e1
	ldr      r0, [r0]                 ; 02242F98 000090e5
	mov      r2, sl                   ; 02242F9C 0a20a0e1
	bl       Sub_0225AB4C             ; 02242FA0 e95e00eb
	ldr      r0, [r4]                 ; 02242FA4 000094e5
	ldr      r3, [sp]                 ; 02242FA8 00309de5
	ldr      r0, [r0, #4]             ; 02242FAC 040090e5
	mov      r1, r5                   ; 02242FB0 0510a0e1
	mov      r2, fp                   ; 02242FB4 0b20a0e1
	bl       Sub_0225AB4C             ; 02242FB8 e35e00eb
	ldr      r0, [r4]                 ; 02242FBC 000094e5
	ldr      r3, [sp, #4]             ; 02242FC0 04309de5
	ldr      r0, [r0, #8]             ; 02242FC4 080090e5
	mov      r2, sl                   ; 02242FC8 0a20a0e1
	mov      r1, r5                   ; 02242FCC 0510a0e1
	bl       Sub_0225AB4C             ; 02242FD0 dd5e00eb
	ldr      r0, [r4]                 ; 02242FD4 000094e5
	ldr      r3, [sp, #4]             ; 02242FD8 04309de5
	ldr      r0, [r0, #0xc]           ; 02242FDC 0c0090e5
	mov      r1, r5                   ; 02242FE0 0510a0e1
	mov      r2, fp                   ; 02242FE4 0b20a0e1
	bl       Sub_0225AB4C             ; 02242FE8 d75e00eb
	add      sp, sp, #8               ; 02242FEC 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02242FF0 f88fbde8
	.word    0x02263F50          ; 02242FF4


Sub_02242FF8::
; Contains a loop
; arm at 0x02242FF8, 0x40 bytes
; calls: Sub_0225A994
; called from 15 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02242FF8 70402de9
	mov      r6, #0                   ; 02242FFC 0060a0e3
	ldr      r4, [pc, #0x2c]          ; 02243000 2c409fe5
	mov      r5, r6                   ; 02243004 0650a0e1
.loc_02243008:
	ldr      r0, [r4]                 ; 02243008 000094e5
	ldr      r0, [r0, r6, lsl #2]     ; 0224300C 060190e7
	cmp      r0, #0                   ; 02243010 000050e3
	beq      .loc_02243024            ; 02243014 0200000a
	bl       Sub_0225A994             ; 02243018 5d5e00eb
	ldr      r0, [r4]                 ; 0224301C 000094e5
	str      r5, [r0, r6, lsl #2]     ; 02243020 065180e7
.loc_02243024:
	add      r6, r6, #1               ; 02243024 016086e2
	cmp      r6, #4                   ; 02243028 040056e3
	blt      .loc_02243008            ; 0224302C f5ffffba
	pop      {r4, r5, r6, pc}         ; 02243030 7080bde8
	.word    0x02263F50          ; 02243034


UiJbBgHl_02243038::
; References strings: "char/jbBgHl.ncg.l"
; arm at 0x02243038, 0x78 bytes
; calls: Sub_0225BE48, UiSub_02242C24, Sub_0224690C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02243038 08402de9
	mov      r0, #0xc0                ; 0224303C c000a0e3
	mov      r1, #4                   ; 02243040 0410a0e3
	bl       Sub_0225BE48             ; 02243044 7f6300eb
	ldr      r2, [pc, #0x4c]          ; 02243048 4c209fe5
	; func pointer
	ldr      r1, [pc, #0x4c]          ; 0224304C 4c109fe5
	str      r0, [r2]                 ; 02243050 000082e5
	; string "char/jbBgHl.ncg.l"
	ldr      r0, [pc, #0x48]          ; 02243054 48009fe5
	bl       UiSub_02242C24           ; 02243058 f1feffeb
	bl       Sub_0224690C             ; 0224305C 2a0e00eb
	cmp      r0, #0                   ; 02243060 000050e3
	beq      .loc_02243074            ; 02243064 0200000a
	cmp      r0, #1                   ; 02243068 010050e3
	beq      .loc_02243088            ; 0224306C 0500000a
	pop      {r3, pc}                 ; 02243070 0880bde8
.loc_02243074:
	; ptr 0x02260814
	ldr      r0, [pc, #0x2c]          ; 02243074 2c009fe5
	; func pointer
	ldr      r1, [pc, #0x2c]          ; 02243078 2c109fe5
	ldr      r0, [r0]                 ; 0224307C 000090e5
	bl       UiSub_02242C24           ; 02243080 e7feffeb
	pop      {r3, pc}                 ; 02243084 0880bde8
.loc_02243088:
	; ptr 0x02260814
	ldr      r0, [pc, #0x18]          ; 02243088 18009fe5
	; func pointer
	ldr      r1, [pc, #0x18]          ; 0224308C 18109fe5
	ldr      r0, [r0, #4]             ; 02243090 040090e5
	bl       UiSub_02242C24           ; 02243094 e2feffeb
	pop      {r3, pc}                 ; 02243098 0880bde8
	.word    0x02263F54          ; 0224309C
	.word    0x02002BA0          ; 022430A0
	; ptr to string "char/jbBgHl.ncg.l"
	.word    0x02260864          ; 022430A4
	.word    0x02260814          ; 022430A8
	.word    0x02002820          ; 022430AC


Thunk_022430B0::
; Thunk/veneer: forwards control to another routine
; arm at 0x022430B0, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 022430B0 04009fe5
	; func pointer
	ldr      ip, [pc, #4]             ; 022430B4 04c09fe5
	bx       ip                       ; 022430B8 1cff2fe1
	.word    0x02263F54          ; 022430BC
	; func pointer -> Sub_0225BE6C
	.word    0x0225BE6C          ; 022430C0


Sub_022430C4::
; General logic (not yet identified)
; arm at 0x022430C4, 0x60 bytes
; calls: Sub_02242BC0, Sub_0225A59C, Sub_0225A69C, Sub_0225D0B4
; called from 13 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022430C4 38402de9
	; ptr 0x02260814
	ldr      r1, [pc, #0x48]          ; 022430C8 48109fe5
	ldr      r0, [r1, r0, lsl #2]     ; 022430CC 000191e7
	bl       Sub_02242BC0             ; 022430D0 bafeffeb
	mov      r5, #0                   ; 022430D4 0050a0e3
	mov      r1, r5                   ; 022430D8 0510a0e1
	mov      r2, #4                   ; 022430DC 0420a0e3
	bl       Sub_0225A59C             ; 022430E0 2d5d00eb
	ldr      r1, [pc, #0x30]          ; 022430E4 30109fe5
	mov      r4, r0                   ; 022430E8 0040a0e1
	ldr      r1, [r1]                 ; 022430EC 001091e5
	mov      r2, #0xc0                ; 022430F0 c020a0e3
	bl       Memcpy_02007F3C          ; 022430F4 9013f7eb
	mov      r0, r4                   ; 022430F8 0400a0e1
	bl       Sub_0225A69C             ; 022430FC 665d00eb
	mov      r2, r5                   ; 02243100 0520a0e1
	mov      r0, #1                   ; 02243104 0100a0e3
	; func pointer
	ldr      r1, [pc, #0x10]          ; 02243108 10109fe5
	mov      r3, #0x78                ; 0224310C 7830a0e3
	bl       Sub_0225D0B4             ; 02243110 e76700eb
	pop      {r3, r4, r5, pc}         ; 02243114 3880bde8
	.word    0x02260814          ; 02243118
	.word    0x02263F54          ; 0224311C
	; func pointer -> Sub_02243154
	.word    0x02243154          ; 02243120


Sub_02243124::
; General logic (not yet identified)
; arm at 0x02243124, 0x18 bytes
; calls: Sub_02254E38, Sub_022430C4
; called from 12 known site(s)
	.arm
	push     {r3, lr}                 ; 02243124 08402de9
	bl       Sub_02254E38             ; 02243128 424700eb
	ldrb     r0, [r0, #0xf4]          ; 0224312C f400d0e5
	add      r0, r0, #5               ; 02243130 050080e2
	bl       Sub_022430C4             ; 02243134 e2ffffeb
	pop      {r3, pc}                 ; 02243138 0880bde8


Sub_0224313C::
; General logic (not yet identified)
; arm at 0x0224313C, 0x18 bytes
; calls: Sub_02254E38, Sub_022430C4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0224313C 08402de9
	bl       Sub_02254E38             ; 02243140 3c4700eb
	ldrb     r0, [r0, #0xf4]          ; 02243144 f400d0e5
	add      r0, r0, #2               ; 02243148 020080e2
	bl       Sub_022430C4             ; 0224314C dcffffeb
	pop      {r3, pc}                 ; 02243150 0880bde8


Sub_02243154::
; General logic (not yet identified)
; arm at 0x02243154, 0x40 bytes
; calls: Sub_0225D158
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02243154 70402de9
	ldr      r4, [pc, #0x30]          ; 02243158 30409fe5
	mov      r6, r0                   ; 0224315C 0060a0e1
	mov      r5, #0xc0                ; 02243160 c050a0e3
	ldr      r0, [r4]                 ; 02243164 000094e5
	mov      r1, r5                   ; 02243168 0510a0e1
	bl       CacheMpu_02006154        ; 0224316C f80bf7eb
	ldr      r0, [r4]                 ; 02243170 000094e5
	mov      r2, r5                   ; 02243174 0520a0e1
	mov      r1, #0                   ; 02243178 0010a0e3
	bl       Display_02002820         ; 0224317C a7fdf6eb
	mov      r1, r6                   ; 02243180 0610a0e1
	mov      r0, #1                   ; 02243184 0100a0e3
	bl       Sub_0225D158             ; 02243188 f26700eb
	pop      {r4, r5, r6, pc}         ; 0224318C 7080bde8
	.word    0x02263F54          ; 02243190


Sub_02243194::
; General logic (not yet identified)
; arm at 0x02243194, 0xB0 bytes
; calls: Sub_0225BE48, Sub_0225AD9C, Sub_0225D0B4
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02243194 70402de9
	ldr      r4, [pc, #0x94]          ; 02243198 94409fe5
	mov      r5, r0                   ; 0224319C 0050a0e1
	ldr      r0, [r4]                 ; 022431A0 000094e5
	cmp      r0, #0                   ; 022431A4 000050e3
	popne    {r4, r5, r6, pc}         ; 022431A8 7080bd18
	mov      r0, #0xc                 ; 022431AC 0c00a0e3
	mov      r1, #4                   ; 022431B0 0410a0e3
	bl       Sub_0225BE48             ; 022431B4 236300eb
	; ptr 0x0225FAAC
	ldr      r1, [pc, #0x78]          ; 022431B8 78109fe5
	str      r0, [r4]                 ; 022431BC 000084e5
	ldrb     r1, [r1, r5, lsl #2]     ; 022431C0 0511d1e7
	mov      r6, #0                   ; 022431C4 0060a0e3
	strb     r5, [r0, #8]             ; 022431C8 0850c0e5
	mov      r0, r6                   ; 022431CC 0600a0e1
	bl       Sub_0225AD9C             ; 022431D0 f15e00eb
	ldr      r1, [r4]                 ; 022431D4 001094e5
	ldr      ip, [pc, #0x5c]          ; 022431D8 5cc09fe5
	str      r0, [r1]                 ; 022431DC 000081e5
	ldr      r0, [r4]                 ; 022431E0 000094e5
	; func pointer
	ldr      r1, [pc, #0x54]          ; 022431E4 54109fe5
	ldr      r5, [r0]                 ; 022431E8 005090e5
	mov      r0, r6                   ; 022431EC 0600a0e1
	mov      r2, r6                   ; 022431F0 0620a0e1
	ldr      lr, [r5]                 ; 022431F4 00e095e5
	mov      r3, #0x78                ; 022431F8 7830a0e3
	and      ip, lr, ip               ; 022431FC 0cc00ee0
	orr      ip, ip, #0x26            ; 02243200 26c08ce3
	orr      ip, ip, #0xe50000        ; 02243204 e5c88ce3
	str      ip, [r5]                 ; 02243208 00c085e5
	ldr      ip, [r4]                 ; 0224320C 00c094e5
	ldr      lr, [ip]                 ; 02243210 00e09ce5
	ldrh     ip, [lr, #4]             ; 02243214 b4c0dee1
	bic      ip, ip, #0xc00           ; 02243218 03cbcce3
	orr      ip, ip, #0x800           ; 0224321C 02cb8ce3
	strh     ip, [lr, #4]             ; 02243220 b4c0cee1
	bl       Sub_0225D0B4             ; 02243224 a26700eb
	ldr      r1, [r4]                 ; 02243228 001094e5
	str      r0, [r1, #4]             ; 0224322C 040081e5
	pop      {r4, r5, r6, pc}         ; 02243230 7080bde8
	.word    0x02263F58          ; 02243234
	.word    0x0225FAAC          ; 02243238
	.word    0xFE00FF00          ; 0224323C
	; func pointer -> Irq_02243284
	.word    0x02243284          ; 02243240


Sub_02243244::
; General logic (not yet identified)
; arm at 0x02243244, 0x40 bytes
; calls: Thunk_0225D178, Sub_0225C96C, Sub_0225BE6C
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02243244 10402de9
	ldr      r4, [pc, #0x2c]          ; 02243248 2c409fe5
	ldr      r0, [r4]                 ; 0224324C 000094e5
	cmp      r0, #0                   ; 02243250 000050e3
	popeq    {r4, pc}                 ; 02243254 1080bd08
	ldr      r1, [r0, #4]             ; 02243258 041090e5
	mov      r0, #0                   ; 0224325C 0000a0e3
	bl       Thunk_0225D178           ; 02243260 c46700eb
	ldr      r0, [r4]                 ; 02243264 000094e5
	ldr      r0, [r0]                 ; 02243268 000090e5
	bl       Sub_0225C96C             ; 0224326C be6500eb
	ldr      r0, [pc, #8]             ; 02243270 08009fe5
	bl       Sub_0225BE6C             ; 02243274 fc6200eb
	pop      {r4, pc}                 ; 02243278 1080bde8
	.word    0x02263F58          ; 0224327C
	.word    0x02263F58          ; 02243280


Irq_02243284::
; Accesses hardware: IME/IE/IF interrupt regs
; arm at 0x02243284, 0xA4 bytes, class: irq
; calls: Memcpy_0225AD08
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02243284 70402de9
	; HW: IME/IE/IF interrupt regs
	ldr      r0, [pc, #0x88]          ; 02243288 88009fe5
	mov      r4, #0                   ; 0224328C 0040a0e3
	; HW: IME/IE/IF interrupt regs
	ldrh     r6, [r0]                 ; 02243290 b060d0e1
	; HW: IME/IE/IF interrupt regs
	strh     r4, [r0]                 ; 02243294 b040c0e1
	bl       CacheMpu_020120A0        ; 02243298 803bf7eb
	cmp      r0, #0x8000              ; 0224329C 020950e3
	beq      .loc_022432AC            ; 022432A0 0100000a
	bl       CacheMpu_020120C0        ; 022432A4 853bf7eb
	; HW: IME/IE/IF interrupt regs
	mov      r4, r0                   ; 022432A8 0040a0e1
.loc_022432AC:
	; HW: IME/IE/IF interrupt regs
	ldr      r2, [pc, #0x64]          ; 022432AC 64209fe5
	ldr      r5, [pc, #0x64]          ; 022432B0 64509fe5
	; HW: IME/IE/IF interrupt regs
	ldrh     r0, [r2]                 ; 022432B4 b000d2e1
	; ptr 0x0225FAAC
	ldr      r1, [pc, #0x60]          ; 022432B8 60109fe5
	mov      r0, #0                   ; 022432BC 0000a0e3
	; HW: IME/IE/IF interrupt regs
	strh     r6, [r2]                 ; 022432C0 b060c2e1
	ldr      r2, [r5]                 ; 022432C4 002095e5
	ldrsb    r3, [r2, #8]             ; 022432C8 d830d2e1
	ldr      r2, [r2]                 ; 022432CC 002092e5
	add      r1, r1, r3, lsl #2       ; 022432D0 031181e0
	ldrb     r1, [r4, r1]             ; 022432D4 0110d4e7
	bl       Memcpy_0225AD08          ; 022432D8 8a5e00eb
	ldr      r1, [r5]                 ; 022432DC 001095e5
	ldr      r0, [pc, #0x3c]          ; 022432E0 3c009fe5
	ldr      r2, [r1]                 ; 022432E4 002091e5
	ldr      r1, [r2]                 ; 022432E8 001092e5
	and      r0, r1, r0               ; 022432EC 000001e0
	orr      r0, r0, #0x26            ; 022432F0 260080e3
	orr      r0, r0, #0xe50000        ; 022432F4 e50880e3
	str      r0, [r2]                 ; 022432F8 000082e5
	ldr      r0, [r5]                 ; 022432FC 000095e5
	ldr      r1, [r0]                 ; 02243300 001090e5
	ldrh     r0, [r1, #4]             ; 02243304 b400d1e1
	bic      r0, r0, #0xc00           ; 02243308 030bc0e3
	orr      r0, r0, #0x800           ; 0224330C 020b80e3
	strh     r0, [r1, #4]             ; 02243310 b400c1e1
	pop      {r4, r5, r6, pc}         ; 02243314 7080bde8
	; HW: IME/IE/IF interrupt regs
	.word    0x04000208          ; 02243318
	.word    0x02263F58          ; 0224331C
	.word    0x0225FAAC          ; 02243320
	.word    0xFE00FF00          ; 02243324

