; unknown/unknown_0223BC00.s  0x0223BC00-0x02243830  (unknown)
; Game/library logic not yet identified; grouped by address proximity. Categories are heuristic.

	.text


Ov0SceneCreate::
; Leaf function (calls nothing)
; arm at 0x0223BC00, 0x58 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0223BC00 38402de9
	ldr      r4, [pc, #0x40]          ; 0223BC04 40409fe5
	mov      r5, r0                   ; 0223BC08 0050a0e1
	ldr      r0, [r4, #4]             ; 0223BC0C 040094e5
	cmp      r0, #0                   ; 0223BC10 000050e3
	popne    {r3, r4, r5, pc}         ; 0223BC14 3880bd18
	; func pointer
	ldr      r0, [pc, #0x30]          ; 0223BC18 30009fe5
	mov      r1, #0x200               ; 0223BC1C 021ca0e3
	bl       TaskCreate               ; 0223BC20 01f5f8eb
	; func pointer
	ldr      r1, [pc, #0x28]          ; 0223BC24 28109fe5
	mov      r2, #0                   ; 0223BC28 0020a0e3
	str      r1, [r0, #0x10]          ; 0223BC2C 101080e5
	str      r2, [r0, #0x20]          ; 0223BC30 202080e5
	sub      r1, r2, #1               ; 0223BC34 011042e2
	str      r1, [r0, #0x24]          ; 0223BC38 241080e5
	str      r2, [r0, #0x1c]          ; 0223BC3C 1c2080e5
	str      r5, [r0, #0x2c]          ; 0223BC40 2c5080e5
	str      r0, [r4, #4]             ; 0223BC44 040084e5
	pop      {r3, r4, r5, pc}         ; 0223BC48 3880bde8
	.word    0x02263920          ; 0223BC4C
	; func pointer -> Ov0SceneUpdate
	.word    0x0223BC58          ; 0223BC50
	; func pointer -> Sub_0223CA78
	.word    0x0223CA78          ; 0223BC54


Ov0SceneUpdate::
; Uses multiply instructions
; Contains a loop
; arm at 0x0223BC58, 0xD08 bytes
; calls: Ov0SceneInit, Ov0Sub_0223D09C, Sub_02243B00, Sub_02247170, Sub_02240A94, Sub_0223ED18, Sub_022437B0, Ov0Sub_0223DBCC ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0223BC58 f84f2de9
	sub      sp, sp, #0xa0            ; 0223BC5C a0d04de2
	mov      sl, #0x320               ; 0223BC60 32aea0e3
	mov      r5, #0x258               ; 0223BC64 965fa0e3
	mov      fp, #0x62                ; 0223BC68 62b0a0e3
	mov      r7, #1                   ; 0223BC6C 0170a0e3
	mov      r6, #3                   ; 0223BC70 0360a0e3
	mov      r8, #0                   ; 0223BC74 0080a0e3
	bl       TaskGetCurrent           ; 0223BC78 30f5f8eb
	mov      sb, r0                   ; 0223BC7C 0090a0e1
	ldr      r1, [sb, #0x24]          ; 0223BC80 241099e5
	mvn      r0, #0                   ; 0223BC84 0000e0e3
	cmp      r1, r0                   ; 0223BC88 000051e1
	strne    r1, [sb, #0x20]          ; 0223BC8C 20108915
	strne    r0, [sb, #0x24]          ; 0223BC90 24008915
	ldr      r0, [sb, #0x20]          ; 0223BC94 200099e5
	ldr      r4, [pc, #0xca0]         ; 0223BC98 a04c9fe5
	cmp      r0, r4                   ; 0223BC9C 040050e1
	bgt      .loc_0223BDF4            ; 0223BCA0 530000ca
	bge      .loc_0223C50C            ; 0223BCA4 180200aa
	cmp      r0, #0x3e8               ; 0223BCA8 fa0f50e3
	bgt      .loc_0223BD68            ; 0223BCAC 2d0000ca
	bge      .loc_0223C2D0            ; 0223BCB0 860100aa
	sub      r1, r4, #0x3e8           ; 0223BCB4 fa1f44e2
	cmp      r0, r1                   ; 0223BCB8 010050e1
	bgt      .loc_0223BD0C            ; 0223BCBC 120000ca
	cmp      r0, r1                   ; 0223BCC0 010050e1
	mov      r4, #0x258               ; 0223BCC4 964fa0e3
	bge      .loc_0223C130            ; 0223BCC8 180100aa
	ldr      r1, [pc, #0xc70]         ; 0223BCCC 701c9fe5
	cmp      r0, r1                   ; 0223BCD0 010050e1
	bgt      .loc_0223BD00            ; 0223BCD4 090000ca
	subs     r1, r0, #0x190           ; 0223BCD8 191e50e2
	addpl    pc, pc, r1, lsl #2       ; 0223BCDC 01f18f50
	b        .loc_0223BCF4            ; 0223BCE0 030000ea
.loc_0223BCE4:
	b        .loc_0223BF50            ; 0223BCE4 990000ea
.loc_0223BCE8:
	b        .loc_0223BFCC            ; 0223BCE8 b70000ea
.loc_0223BCEC:
	b        .loc_0223BFE8            ; 0223BCEC bd0000ea
.loc_0223BCF0:
	b        .loc_0223C034            ; 0223BCF0 cf0000ea
.loc_0223BCF4:
	cmp      r0, #0                   ; 0223BCF4 000050e3
	beq      .loc_0223BF40            ; 0223BCF8 9000000a
	b        .loc_0223C934            ; 0223BCFC 0c0300ea
.loc_0223BD00:
	cmp      r0, #0x258               ; 0223BD00 960f50e3
	beq      .loc_0223C048            ; 0223BD04 cf00000a
	b        .loc_0223C934            ; 0223BD08 090300ea
.loc_0223BD0C:
	cmp      r0, #0x25c               ; 0223BD0C 970f50e3
	mov      sl, #2                   ; 0223BD10 02a0a0e3
	mov      r6, #0x320               ; 0223BD14 326ea0e3
	bgt      .loc_0223BD48            ; 0223BD18 0a0000ca
	ldr      r1, [pc, #0xc24]         ; 0223BD1C 241c9fe5
	cmp      r0, r1                   ; 0223BD20 010050e1
	blt      .loc_0223BD38            ; 0223BD24 030000ba
	beq      .loc_0223C1DC            ; 0223BD28 2b01000a
	cmp      r0, #0x25c               ; 0223BD2C 970f50e3
	beq      .loc_0223C1F8            ; 0223BD30 3001000a
	b        .loc_0223C934            ; 0223BD34 fe0200ea
.loc_0223BD38:
	sub      r1, r1, #1               ; 0223BD38 011041e2
	cmp      r0, r1                   ; 0223BD3C 010050e1
	beq      .loc_0223C174            ; 0223BD40 0b01000a
	b        .loc_0223C934            ; 0223BD44 fa0200ea
.loc_0223BD48:
	cmp      r0, #0x320               ; 0223BD48 320e50e3
	bgt      .loc_0223BD58            ; 0223BD4C 010000ca
	beq      .loc_0223C228            ; 0223BD50 3401000a
	b        .loc_0223C934            ; 0223BD54 f60200ea
.loc_0223BD58:
	sub      r1, r4, #0x320           ; 0223BD58 321e44e2
	cmp      r0, r1                   ; 0223BD5C 010050e1
	beq      .loc_0223C238            ; 0223BD60 3401000a
	b        .loc_0223C934            ; 0223BD64 f20200ea
.loc_0223BD68:
	ldr      r1, [pc, #0xbdc]         ; 0223BD68 dc1b9fe5
	cmp      r0, r1                   ; 0223BD6C 010050e1
	bgt      .loc_0223BDAC            ; 0223BD70 0d0000ca
	cmp      r0, r1                   ; 0223BD74 010050e1
	mov      sl, #0x320               ; 0223BD78 32aea0e3
	bge      .loc_0223C384            ; 0223BD7C 800100aa
	cmp      r0, #0x4b0               ; 0223BD80 4b0e50e3
	bgt      .loc_0223BD9C            ; 0223BD84 040000ca
	bge      .loc_0223C32C            ; 0223BD88 670100aa
	sub      r1, r1, #0xc9            ; 0223BD8C c91041e2
	cmp      r0, r1                   ; 0223BD90 010050e1
	beq      .loc_0223C2E8            ; 0223BD94 5301000a
	b        .loc_0223C934            ; 0223BD98 e50200ea
.loc_0223BD9C:
	sub      r1, r1, #1               ; 0223BD9C 011041e2
	cmp      r0, r1                   ; 0223BDA0 010050e1
	beq      .loc_0223C330            ; 0223BDA4 6101000a
	b        .loc_0223C934            ; 0223BDA8 e10200ea
.loc_0223BDAC:
	add      r2, r1, #0xc7            ; 0223BDAC c72081e2
	cmp      r0, r2                   ; 0223BDB0 020050e1
	bgt      .loc_0223BDCC            ; 0223BDB4 040000ca
	bge      .loc_0223C3F8            ; 0223BDB8 8e0100aa
	add      r1, r1, #0xc6            ; 0223BDBC c61081e2
	cmp      r0, r1                   ; 0223BDC0 010050e1
	beq      .loc_0223C3F0            ; 0223BDC4 8901000a
	b        .loc_0223C934            ; 0223BDC8 d90200ea
.loc_0223BDCC:
	add      r2, r1, #0xc8            ; 0223BDCC c82081e2
	cmp      r0, r2                   ; 0223BDD0 020050e1
	bgt      .loc_0223BDE8            ; 0223BDD4 030000ca
	add      r1, r1, #0xc8            ; 0223BDD8 c81081e2
	cmp      r0, r1                   ; 0223BDDC 010050e1
	beq      .loc_0223C49C            ; 0223BDE0 ad01000a
	b        .loc_0223C934            ; 0223BDE4 d20200ea
.loc_0223BDE8:
	cmp      r0, #0x640               ; 0223BDE8 190d50e3
	beq      .loc_0223C508            ; 0223BDEC c501000a
	b        .loc_0223C934            ; 0223BDF0 cf0200ea
.loc_0223BDF4:
	add      r1, r4, #0x190           ; 0223BDF4 191e84e2
	cmp      r0, r1                   ; 0223BDF8 010050e1
	bgt      .loc_0223BEAC            ; 0223BDFC 2a0000ca
	bge      .loc_0223C6C8            ; 0223BE00 300200aa
	add      r1, r4, #0xc7            ; 0223BE04 c71084e2
	cmp      r0, r1                   ; 0223BE08 010050e1
	bgt      .loc_0223BE6C            ; 0223BE0C 160000ca
	bge      .loc_0223C640            ; 0223BE10 0a0200aa
	add      r1, r4, #2               ; 0223BE14 021084e2
	cmp      r0, r1                   ; 0223BE18 010050e1
	bgt      .loc_0223BE34            ; 0223BE1C 040000ca
	bge      .loc_0223C56C            ; 0223BE20 d10100aa
	add      r1, r4, #1               ; 0223BE24 011084e2
	cmp      r0, r1                   ; 0223BE28 010050e1
	beq      .loc_0223C530            ; 0223BE2C bf01000a
	b        .loc_0223C934            ; 0223BE30 bf0200ea
.loc_0223BE34:
	add      r1, r4, #5               ; 0223BE34 051084e2
	cmp      r0, r1                   ; 0223BE38 010050e1
	bgt      .loc_0223C934            ; 0223BE3C bc0200ca
	add      r1, r4, #3               ; 0223BE40 031084e2
	cmp      r0, r1                   ; 0223BE44 010050e1
	blt      .loc_0223C934            ; 0223BE48 b90200ba
	beq      .loc_0223C5B4            ; 0223BE4C d801000a
	add      r1, r4, #4               ; 0223BE50 041084e2
	cmp      r0, r1                   ; 0223BE54 010050e1
	beq      .loc_0223C5F8            ; 0223BE58 e601000a
	add      r1, r4, #5               ; 0223BE5C 051084e2
	cmp      r0, r1                   ; 0223BE60 010050e1
	beq      .loc_0223C630            ; 0223BE64 f101000a
	b        .loc_0223C934            ; 0223BE68 b10200ea
.loc_0223BE6C:
	add      r1, r4, #0xc9            ; 0223BE6C c91084e2
	cmp      r0, r1                   ; 0223BE70 010050e1
	bgt      .loc_0223BE8C            ; 0223BE74 040000ca
	bge      .loc_0223C658            ; 0223BE78 f60100aa
	add      r1, r4, #0xc8            ; 0223BE7C c81084e2
	cmp      r0, r1                   ; 0223BE80 010050e1
	beq      .loc_0223C644            ; 0223BE84 ee01000a
	b        .loc_0223C934            ; 0223BE88 a90200ea
.loc_0223BE8C:
	add      r1, r4, #0xca            ; 0223BE8C ca1084e2
	cmp      r0, r1                   ; 0223BE90 010050e1
	bgt      .loc_0223BEA0            ; 0223BE94 010000ca
	beq      .loc_0223C694            ; 0223BE98 fd01000a
	b        .loc_0223C934            ; 0223BE9C a40200ea
.loc_0223BEA0:
	cmp      r0, #0x7d0               ; 0223BEA0 7d0e50e3
	beq      .loc_0223C6C4            ; 0223BEA4 0602000a
	b        .loc_0223C934            ; 0223BEA8 a10200ea
.loc_0223BEAC:
	cmp      r0, #0xfa0               ; 0223BEAC fa0e50e3
	bgt      .loc_0223BEFC            ; 0223BEB0 110000ca
	bge      .loc_0223C7D0            ; 0223BEB4 450200aa
	ldr      r1, [pc, #0xa90]         ; 0223BEB8 901a9fe5
	cmp      r0, r1                   ; 0223BEBC 010050e1
	bgt      .loc_0223BED8            ; 0223BEC0 040000ca
	bge      .loc_0223C734            ; 0223BEC4 1a0200aa
	sub      r1, r1, #1               ; 0223BEC8 011041e2
	cmp      r0, r1                   ; 0223BECC 010050e1
	beq      .loc_0223C6EC            ; 0223BED0 0502000a
	b        .loc_0223C934            ; 0223BED4 960200ea
.loc_0223BED8:
	ldr      r1, [pc, #0xa74]         ; 0223BED8 741a9fe5
	cmp      r0, r1                   ; 0223BEDC 010050e1
	bgt      .loc_0223BEEC            ; 0223BEE0 010000ca
	beq      .loc_0223C744            ; 0223BEE4 1602000a
	b        .loc_0223C934            ; 0223BEE8 910200ea
.loc_0223BEEC:
	add      r1, r1, #1               ; 0223BEEC 011081e2
	cmp      r0, r1                   ; 0223BEF0 010050e1
	beq      .loc_0223C79C            ; 0223BEF4 2802000a
	b        .loc_0223C934            ; 0223BEF8 8d0200ea
.loc_0223BEFC:
	ldr      r5, [pc, #0xa54]         ; 0223BEFC 545a9fe5
	cmp      r0, r5                   ; 0223BF00 050050e1
	bgt      .loc_0223BF1C            ; 0223BF04 040000ca
	bge      .loc_0223C8BC            ; 0223BF08 6b0200aa
	add      r1, r4, #0x960           ; 0223BF0C 961e84e2
	cmp      r0, r1                   ; 0223BF10 010050e1
	beq      .loc_0223C890            ; 0223BF14 5d02000a
	b        .loc_0223C934            ; 0223BF18 850200ea
.loc_0223BF1C:
	add      r1, r5, #1               ; 0223BF1C 011085e2
	cmp      r0, r1                   ; 0223BF20 010050e1
	bgt      .loc_0223BF30            ; 0223BF24 010000ca
	beq      .loc_0223C8D4            ; 0223BF28 6902000a
	b        .loc_0223C934            ; 0223BF2C 800200ea
.loc_0223BF30:
	add      r1, r5, #2               ; 0223BF30 021085e2
	cmp      r0, r1                   ; 0223BF34 010050e1
	beq      .loc_0223C904            ; 0223BF38 7102000a
	b        .loc_0223C934            ; 0223BF3C 7c0200ea
.loc_0223BF40:
	mov      r0, sb                   ; 0223BF40 0900a0e1
	bl       Ov0SceneInit             ; 0223BF44 850200eb
	mov      r0, #0x190               ; 0223BF48 190ea0e3
	b        .loc_0223C2AC            ; 0223BF4C d60000ea
.loc_0223BF50:
	ldr      r0, [sb, #0x1c]          ; 0223BF50 1c0099e5
	tst      r0, #8                   ; 0223BF54 080010e3
	bne      .loc_0223BFBC            ; 0223BF58 1700001a
	mov      r0, r8                   ; 0223BF5C 0800a0e1
	bl       MusicPlay                ; 0223BF60 1e40f9eb
	bl       Memcpy_0207FAD4          ; 0223BF64 da0ef9eb
	str      r8, [sp]                 ; 0223BF68 00808de5
	str      r8, [sp, #4]             ; 0223BF6C 04808de5
	mov      r0, r8                   ; 0223BF70 0800a0e1
	str      r8, [sp, #8]             ; 0223BF74 08808de5
	mov      r1, r6                   ; 0223BF78 0610a0e1
	mov      r2, fp                   ; 0223BF7C 0b20a0e1
	mov      r3, r7                   ; 0223BF80 0730a0e1
	bl       Sub_02087A48             ; 0223BF84 af2ef9eb
	str      r8, [sp]                 ; 0223BF88 00808de5
	str      r8, [sp, #4]             ; 0223BF8C 04808de5
	mov      r2, fp                   ; 0223BF90 0b20a0e1
	mov      r0, r7                   ; 0223BF94 0700a0e1
	mov      r3, r7                   ; 0223BF98 0730a0e1
	mov      r1, r6                   ; 0223BF9C 0610a0e1
	str      r8, [sp, #8]             ; 0223BFA0 08808de5
	bl       Sub_02087A48             ; 0223BFA4 a72ef9eb
	mov      r0, r6                   ; 0223BFA8 0600a0e1
	mov      r1, r8                   ; 0223BFAC 0810a0e1
	mov      r2, r8                   ; 0223BFB0 0820a0e1
	mov      r3, #0xa                 ; 0223BFB4 0a30a0e3
	bl       ScreenEffectStart        ; 0223BFB8 0bf6f8eb
.loc_0223BFBC:
	ldr      r0, [sb, #0x1c]          ; 0223BFBC 1c0099e5
	bic      r0, r0, #8               ; 0223BFC0 0800c0e3
	str      r0, [sb, #0x1c]          ; 0223BFC4 1c0089e5
	b        .loc_0223C5A4            ; 0223BFC8 750100ea
.loc_0223BFCC:
	mov      r0, #3                   ; 0223BFCC 0300a0e3
	bl       ScreenEffectIsIdle       ; 0223BFD0 52f6f8eb
	cmp      r0, #0                   ; 0223BFD4 000050e3
	beq      .loc_0223C934            ; 0223BFD8 5502000a
	mov      r0, sb                   ; 0223BFDC 0900a0e1
	bl       Ov0Sub_0223D09C          ; 0223BFE0 2d0400eb
	b        .loc_0223C5A4            ; 0223BFE4 6e0100ea
.loc_0223BFE8:
	bl       Sub_02243B00             ; 0223BFE8 c41e00eb
	cmp      r0, #0                   ; 0223BFEC 000050e3
	beq      .loc_0223C934            ; 0223BFF0 4f02000a
	mov      r0, r8                   ; 0223BFF4 0800a0e1
	bl       SaveDataSetAddress       ; 0223BFF8 f3c3f9eb
	ldr      r1, [sb, #0x34]          ; 0223BFFC 341099e5
	sub      r0, r8, #1               ; 0223C000 010048e2
	cmp      r1, r0                   ; 0223C004 000051e1
	moveq    r0, #0xfa0               ; 0223C008 fa0ea003
	streq    r0, [sb, #0x24]          ; 0223C00C 24008905
	beq      .loc_0223C934            ; 0223C010 4702000a
	mov      r2, r8                   ; 0223C014 0820a0e1
	mov      r0, #3                   ; 0223C018 0300a0e3
	mov      r1, #1                   ; 0223C01C 0110a0e3
	mov      r3, #0xa                 ; 0223C020 0a30a0e3
	bl       ScreenEffectStart        ; 0223C024 f0f5f8eb
	ldr      r0, [sb, #0x34]          ; 0223C028 340099e5
	str      r0, [sb, #0x30]          ; 0223C02C 300089e5
	b        .loc_0223C5A4            ; 0223C030 5b0100ea
.loc_0223C034:
	mov      r0, #3                   ; 0223C034 0300a0e3
	bl       ScreenEffectIsIdle       ; 0223C038 38f6f8eb
	cmp      r0, #0                   ; 0223C03C 000050e3
	strne    r4, [sb, #0x24]          ; 0223C040 24408915
	b        .loc_0223C934            ; 0223C044 3a0200ea
.loc_0223C048:
	ldr      r0, [sb, #0x1c]          ; 0223C048 1c0099e5
	tst      r0, #2                   ; 0223C04C 020010e3
	bne      .loc_0223C120            ; 0223C050 3200001a
	str      r8, [sp]                 ; 0223C054 00808de5
	mov      r0, #0x12                ; 0223C058 1200a0e3
	str      r0, [sp, #4]             ; 0223C05C 04008de5
	ldr      r0, [sb, #0x70]          ; 0223C060 700099e5
	mov      r1, r7                   ; 0223C064 0710a0e1
	mov      r2, r8                   ; 0223C068 0820a0e1
	mov      r3, #2                   ; 0223C06C 0230a0e3
	bl       Sub_02247170             ; 0223C070 3e2c00eb
	str      r8, [sp]                 ; 0223C074 00808de5
	str      r8, [sp, #4]             ; 0223C078 04808de5
	mov      r0, r7                   ; 0223C07C 0700a0e1
	mov      r1, r6                   ; 0223C080 0610a0e1
	mov      r3, r7                   ; 0223C084 0730a0e1
	str      r8, [sp, #8]             ; 0223C088 08808de5
	mov      r2, #0x62                ; 0223C08C 6220a0e3
	bl       Sub_02087A48             ; 0223C090 6c2ef9eb
	ldr      r0, [sb, #0x64]          ; 0223C094 640099e5
	bl       SaveDataSetAddress       ; 0223C098 cbc3f9eb
	mov      r0, r8                   ; 0223C09C 0800a0e1
	bl       SaveDigimonGet           ; 0223C0A0 6fc7f9eb
	mov      r4, r0                   ; 0223C0A4 0040a0e1
	mov      r0, r8                   ; 0223C0A8 0800a0e1
	bl       SaveDataSetAddress       ; 0223C0AC c6c3f9eb
	ldr      r2, [sb, #0x6c]          ; 0223C0B0 6c2099e5
	mov      r1, r4                   ; 0223C0B4 0410a0e1
	str      r2, [sp]                 ; 0223C0B8 00208de5
	ldr      r2, [sb, #0x2c]          ; 0223C0BC 2c2099e5
	ldr      r3, [sb, #0x30]          ; 0223C0C0 303099e5
	add      r2, r2, #0x2dc           ; 0223C0C4 b72f82e2
	add      r4, r2, #0x1000          ; 0223C0C8 014a82e2
	mov      r2, #0xd0                ; 0223C0CC d020a0e3
	mla      r2, r3, r2, r4           ; 0223C0D0 934222e0
	mov      r0, r8                   ; 0223C0D4 0800a0e1
	mov      r3, #0x78                ; 0223C0D8 7830a0e3
	bl       Sub_021137F0             ; 0223C0DC c35dfbeb
	mov      r0, r7                   ; 0223C0E0 0700a0e1
	mov      r1, r8                   ; 0223C0E4 0810a0e1
	bl       Sub_02240A94             ; 0223C0E8 691200eb
	ldr      r0, [sb, #0x6c]          ; 0223C0EC 6c0099e5
	ldr      r0, [r0, #0xc]           ; 0223C0F0 0c0090e5
	bl       Sub_0223ED18             ; 0223C0F4 070b00eb
	bl       MusicPlay                ; 0223C0F8 b83ff9eb
	mov      r0, r6                   ; 0223C0FC 0600a0e1
	mov      r1, r8                   ; 0223C100 0810a0e1
	mov      r2, r8                   ; 0223C104 0820a0e1
	mov      r3, #0xa                 ; 0223C108 0a30a0e3
	bl       ScreenEffectStart        ; 0223C10C b6f5f8eb
	ldr      r0, [sb, #0x1c]          ; 0223C110 1c0099e5
	orr      r0, r0, #2               ; 0223C114 020080e3
	str      r0, [sb, #0x1c]          ; 0223C118 1c0089e5
	b        .loc_0223C12C            ; 0223C11C 020000ea
.loc_0223C120:
	add      r0, sb, #0xac            ; 0223C120 ac0089e2
	str      r8, [sb, #0xb0]          ; 0223C124 b08089e5
	bl       Sub_022437B0             ; 0223C128 a01d00eb
.loc_0223C12C:
	b        .loc_0223C5A4            ; 0223C12C 1c0100ea
.loc_0223C130:
	mov      r0, #3                   ; 0223C130 0300a0e3
	bl       ScreenEffectIsIdle       ; 0223C134 f9f5f8eb
	cmp      r0, #0                   ; 0223C138 000050e3
	beq      .loc_0223C934            ; 0223C13C fc01000a
	ldr      r0, [sb, #0x1c]          ; 0223C140 1c0099e5
	tst      r0, #4                   ; 0223C144 040010e3
	bicne    r0, r0, #4               ; 0223C148 0400c013
	strne    r0, [sb, #0x1c]          ; 0223C14C 1c008915
	movne    r0, #0x3e8               ; 0223C150 fa0fa013
	strne    r0, [sb, #0x24]          ; 0223C154 24008915
	bne      .loc_0223C934            ; 0223C158 f501001a
	mov      r0, #0                   ; 0223C15C 0000a0e3
	bl       Ov0Sub_0223DBCC          ; 0223C160 990600eb
	bl       Sub_0224742C             ; 0223C164 b02c00eb
	mov      r0, sb                   ; 0223C168 0900a0e1
	bl       Ov0Sub_0223CB50          ; 0223C16C 770200eb
	b        .loc_0223C5A4            ; 0223C170 0b0100ea
.loc_0223C174:
	add      r0, sb, #0x74            ; 0223C174 740089e2
	bl       Sub_02247BEC             ; 0223C178 9b2e00eb
	cmp      r0, #0                   ; 0223C17C 000050e3
	bne      .loc_0223C18C            ; 0223C180 0100001a
	mov      r0, sb                   ; 0223C184 0900a0e1
	bl       Ov0Sub_0223CC44          ; 0223C188 ad0200eb
.loc_0223C18C:
	cmp      r0, #1                   ; 0223C18C 010050e3
	beq      .loc_0223C1A8            ; 0223C190 0400000a
	cmp      r0, #2                   ; 0223C194 020050e3
	beq      .loc_0223C1D8            ; 0223C198 0e00000a
	cmp      r0, #3                   ; 0223C19C 030050e3
	beq      .loc_0223C1C8            ; 0223C1A0 0800000a
	b        .loc_0223C934            ; 0223C1A4 e20100ea
.loc_0223C1A8:
	ldr      r0, [sb, #0x9c]          ; 0223C1A8 9c0099e5
	ldr      r1, [sb, #0x98]          ; 0223C1AC 981099e5
	bl       Memcpy_02247618          ; 0223C1B0 182d00eb
	str      r0, [sb, #0x38]          ; 0223C1B4 380089e5
	mov      r0, sb                   ; 0223C1B8 0900a0e1
	bl       Ov0Sub_0223CC14          ; 0223C1BC 940200eb
	str      r6, [sb, #0x24]          ; 0223C1C0 246089e5
	b        .loc_0223C934            ; 0223C1C4 da0100ea
.loc_0223C1C8:
	mov      r0, sb                   ; 0223C1C8 0900a0e1
	bl       Ov0Sub_0223CC14          ; 0223C1CC 900200eb
	mov      r0, #0x3e8               ; 0223C1D0 fa0fa0e3
	b        .loc_0223C2AC            ; 0223C1D4 340000ea
.loc_0223C1D8:
	b        .loc_0223C8BC            ; 0223C1D8 b70100ea
.loc_0223C1DC:
	mov      r0, #3                   ; 0223C1DC 0300a0e3
	bl       ScreenEffectIsIdle       ; 0223C1E0 cef5f8eb
	cmp      r0, #0                   ; 0223C1E4 000050e3
	beq      .loc_0223C934            ; 0223C1E8 d101000a
	mov      r0, sb                   ; 0223C1EC 0900a0e1
	bl       Ov0Sub_0223CC14          ; 0223C1F0 870200eb
	b        .loc_0223C6D8            ; 0223C1F4 370100ea
.loc_0223C1F8:
	mov      r0, #0                   ; 0223C1F8 0000a0e3
	bl       Sub_02113A2C             ; 0223C1FC 0a5efbeb
	cmp      r0, #0                   ; 0223C200 000050e3
	beq      .loc_0223C934            ; 0223C204 ca01000a
	bl       Sub_02243768             ; 0223C208 561d00eb
	cmp      r0, #0                   ; 0223C20C 000050e3
	beq      .loc_0223C934            ; 0223C210 c701000a
	ldr      r1, [sb, #0x1c]          ; 0223C214 1c1099e5
	mov      r0, #0x190               ; 0223C218 190ea0e3
	bic      r1, r1, #2               ; 0223C21C 0210c1e3
.loc_0223C220:
	str      r1, [sb, #0x1c]          ; 0223C220 1c1089e5
	b        .loc_0223C5AC            ; 0223C224 e00000ea
.loc_0223C228:
	ldr      r1, [sb, #0x38]          ; 0223C228 381099e5
	mov      r0, sb                   ; 0223C22C 0900a0e1
	bl       Ov0Sub_0223CCB8          ; 0223C230 a00200eb
	b        .loc_0223C5A4            ; 0223C234 da0000ea
.loc_0223C238:
	mov      r0, sb                   ; 0223C238 0900a0e1
	bl       Ov0Sub_0223CDB8          ; 0223C23C dd0200eb
	cmp      r0, #6                   ; 0223C240 060050e3
	addls    pc, pc, r0, lsl #2       ; 0223C244 00f18f90
	b        .loc_0223C934            ; 0223C248 b90100ea
.loc_0223C24C:
	b        .loc_0223C934            ; 0223C24C b80100ea
.loc_0223C250:
	b        .loc_0223C268            ; 0223C250 040000ea
.loc_0223C254:
	b        .loc_0223C2B0            ; 0223C254 150000ea
.loc_0223C258:
	b        .loc_0223C2BC            ; 0223C258 170000ea
.loc_0223C25C:
	b        .loc_0223C934            ; 0223C25C b40100ea
.loc_0223C260:
	b        .loc_0223C934            ; 0223C260 b30100ea
.loc_0223C264:
	b        .loc_0223C2C8            ; 0223C264 170000ea
.loc_0223C268:
	str      r8, [sb, #0x58]          ; 0223C268 588089e5
	ldr      r0, [sb, #0x38]          ; 0223C26C 380099e5
	ldr      r0, [r0, #0x24]          ; 0223C270 240090e5
	tst      r0, #1                   ; 0223C274 010010e3
	beq      .loc_0223C284            ; 0223C278 0100000a
	mov      r0, #0x2e                ; 0223C27C 2e00a0e3
	b        .loc_0223C298            ; 0223C280 040000ea
.loc_0223C284:
	tst      r0, #8                   ; 0223C284 080010e3
	moveq    r0, #0x640               ; 0223C288 190da003
	streq    r0, [sb, #0x24]          ; 0223C28C 24008905
	beq      .loc_0223C934            ; 0223C290 a701000a
	mov      r0, #0x3b                ; 0223C294 3b00a0e3
.loc_0223C298:
	str      r0, [sb, #0xe8]          ; 0223C298 e80089e5
	mov      r0, #3                   ; 0223C29C 0300a0e3
	str      r6, [sb, #0x28]          ; 0223C2A0 286089e5
	bl       SoundEffectPlay          ; 0223C2A4 ca3ff9eb
	ldr      r0, [pc, #0x6a4]         ; 0223C2A8 a4069fe5
.loc_0223C2AC:
	b        .loc_0223C5AC            ; 0223C2AC be0000ea
.loc_0223C2B0:
	str      r7, [sb, #0x58]          ; 0223C2B0 587089e5
	mov      r0, #0x4b0               ; 0223C2B4 4b0ea0e3
	b        .loc_0223C2AC            ; 0223C2B8 fbffffea
.loc_0223C2BC:
	str      sl, [sb, #0x58]          ; 0223C2BC 58a089e5
	sub      r0, r4, #0xc9            ; 0223C2C0 c90044e2
	b        .loc_0223C2AC            ; 0223C2C4 f8ffffea
.loc_0223C2C8:
	str      r8, [sb, #0x58]          ; 0223C2C8 588089e5
.loc_0223C2CC:
	b        .loc_0223C6BC            ; 0223C2CC fa0000ea
.loc_0223C2D0:
	mov      r0, #0                   ; 0223C2D0 0000a0e3
	bl       Ov0Sub_0223DBCC          ; 0223C2D4 3c0600eb
	bl       Sub_0224742C             ; 0223C2D8 532c00eb
	mov      r0, sb                   ; 0223C2DC 0900a0e1
	bl       Ov0Sub_0223CE14          ; 0223C2E0 cb0200eb
	b        .loc_0223C5A4            ; 0223C2E4 ae0000ea
.loc_0223C2E8:
	mov      r0, sb                   ; 0223C2E8 0900a0e1
	bl       Ov0Sub_0223CF0C          ; 0223C2EC 060300eb
	cmp      r0, #6                   ; 0223C2F0 060050e3
	addls    pc, pc, r0, lsl #2       ; 0223C2F4 00f18f90
	b        .loc_0223C934            ; 0223C2F8 8d0100ea
.loc_0223C2FC:
	b        .loc_0223C934            ; 0223C2FC 8c0100ea
.loc_0223C300:
	b        .loc_0223C934            ; 0223C300 8b0100ea
.loc_0223C304:
	b        .loc_0223C934            ; 0223C304 8a0100ea
.loc_0223C308:
	b        .loc_0223C934            ; 0223C308 890100ea
.loc_0223C30C:
	b        .loc_0223C318            ; 0223C30C 010000ea
.loc_0223C310:
	b        .loc_0223C320            ; 0223C310 020000ea
.loc_0223C314:
	b        .loc_0223C328            ; 0223C314 030000ea
.loc_0223C318:
	add      r0, r4, #0xc7            ; 0223C318 c70084e2
	b        .loc_0223C2AC            ; 0223C31C e2ffffea
.loc_0223C320:
	mov      r0, #0x7d0               ; 0223C320 7d0ea0e3
	b        .loc_0223C2AC            ; 0223C324 e0ffffea
.loc_0223C328:
	b        .loc_0223C2CC            ; 0223C328 e7ffffea
.loc_0223C32C:
	b        .loc_0223C3F0            ; 0223C32C 2f0000ea
.loc_0223C330:
	bl       Sub_02243768             ; 0223C330 0c1d00eb
	cmp      r0, #0                   ; 0223C334 000050e3
	beq      .loc_0223C934            ; 0223C338 7d01000a
	ldr      r1, [sb, #0x6c]          ; 0223C33C 6c1099e5
	ldr      r0, [r1]                 ; 0223C340 000091e5
	orr      r0, r0, #0x400           ; 0223C344 010b80e3
	str      r0, [r1]                 ; 0223C348 000081e5
	ldr      r0, [sb, #0x6c]          ; 0223C34C 6c0099e5
	bl       Sub_02114434             ; 0223C350 3760fbeb
	bl       Sub_022474D8             ; 0223C354 5f2c00eb
	str      r7, [sp, #0x48]          ; 0223C358 48708de5
	ldr      r2, [sb, #0x38]          ; 0223C35C 382099e5
	mov      r1, #8                   ; 0223C360 0810a0e3
	add      r0, sp, #0x48            ; 0223C364 48008de2
	str      r2, [sp, #0x4c]          ; 0223C368 4c208de5
	strb     r1, [sp, #0x50]          ; 0223C36C 5010cde5
	strb     r6, [sp, #0x51]          ; 0223C370 5160cde5
	strb     r8, [sp, #0x52]          ; 0223C374 5280cde5
	strb     r8, [sp, #0x53]          ; 0223C378 5380cde5
	bl       Sub_0224A260             ; 0223C37C b73700eb
	b        .loc_0223C5A4            ; 0223C380 870000ea
.loc_0223C384:
	bl       Ov0Sub_0224AFDC          ; 0223C384 143b00eb
	cmp      r0, #0                   ; 0223C388 000050e3
	beq      .loc_0223C934            ; 0223C38C 6801000a
	str      r8, [sp]                 ; 0223C390 00808de5
	mov      r0, #0x12                ; 0223C394 1200a0e3
	str      r0, [sp, #4]             ; 0223C398 04008de5
	ldr      r0, [sb, #0x70]          ; 0223C39C 700099e5
	mov      r1, r7                   ; 0223C3A0 0710a0e1
	mov      r2, r8                   ; 0223C3A4 0820a0e1
	mov      r3, #2                   ; 0223C3A8 0230a0e3
	bl       Sub_02247170             ; 0223C3AC 6f2b00eb
	mov      r0, r8                   ; 0223C3B0 0800a0e1
	bl       Ov0Sub_0223DBCC          ; 0223C3B4 040600eb
	bl       Sub_0224742C             ; 0223C3B8 1b2c00eb
	ldr      r1, [sb, #0x6c]          ; 0223C3BC 6c1099e5
	ldr      r0, [r1]                 ; 0223C3C0 000091e5
	orr      r0, r0, #0x30            ; 0223C3C4 300080e3
	str      r0, [r1]                 ; 0223C3C8 000081e5
	ldr      r0, [sb, #0x6c]          ; 0223C3CC 6c0099e5
	bl       Sub_021141D8             ; 0223C3D0 805ffbeb
.loc_0223C3D4:
	mov      r0, r7                   ; 0223C3D4 0700a0e1
	mov      r1, r8                   ; 0223C3D8 0810a0e1
	bl       Sub_02240A94             ; 0223C3DC ac1100eb
	add      r0, sb, #0xac            ; 0223C3E0 ac0089e2
	bl       Sub_022437B0             ; 0223C3E4 f11c00eb
	str      sl, [sb, #0x24]          ; 0223C3E8 24a089e5
	b        .loc_0223C934            ; 0223C3EC 500100ea
.loc_0223C3F0:
	bl       Sub_02243784             ; 0223C3F0 e31c00eb
	b        .loc_0223C5A4            ; 0223C3F4 6a0000ea
.loc_0223C3F8:
	bl       Sub_02243768             ; 0223C3F8 da1c00eb
	cmp      r0, #0                   ; 0223C3FC 000050e3
	beq      .loc_0223C934            ; 0223C400 4b01000a
	bl       Sub_022474D8             ; 0223C404 332c00eb
	mov      r0, r8                   ; 0223C408 0800a0e1
	bl       Sub_02080E98             ; 0223C40C a112f9eb
	strh     r0, [sb, #0xec]          ; 0223C410 bc0ec9e1
	mov      r0, r7                   ; 0223C414 0700a0e1
	bl       Sub_02080E98             ; 0223C418 9e12f9eb
	strh     r0, [sb, #0xee]          ; 0223C41C be0ec9e1
	mov      r0, r8                   ; 0223C420 0800a0e1
	bl       Sub_02080EAC             ; 0223C424 a012f9eb
	strh     r0, [sb, #0xf0]          ; 0223C428 b00fc9e1
	mov      r0, r7                   ; 0223C42C 0700a0e1
	bl       Sub_02080EAC             ; 0223C430 9d12f9eb
	strh     r0, [sb, #0xf2]          ; 0223C434 b20fc9e1
	mov      r0, #8                   ; 0223C438 0800a0e3
	sub      r6, sp, #0x10            ; 0223C43C 10604de2
	str      r0, [sp, #0x2c]          ; 0223C440 2c008de5
	str      r0, [sp, #0x30]          ; 0223C444 30008de5
	str      r0, [sp, #0x38]          ; 0223C448 38008de5
	ldr      r0, [sb, #0x38]          ; 0223C44C 380099e5
	str      r7, [sp, #0x1c]          ; 0223C450 1c708de5
	str      r7, [sp, #0x24]          ; 0223C454 24708de5
	str      r7, [sp, #0x28]          ; 0223C458 28708de5
	str      r8, [sp, #0x34]          ; 0223C45C 34808de5
	str      r8, [sp, #0x3c]          ; 0223C460 3c808de5
	str      r8, [sp, #0x20]          ; 0223C464 20808de5
	str      r8, [sp, #0x40]          ; 0223C468 40808de5
	add      r5, sp, #0x1c            ; 0223C46C 1c508de2
	str      r0, [sp, #0x44]          ; 0223C470 44008de5
	mov      r4, r6                   ; 0223C474 0640a0e1
	ldm      r5!, {r0, r1, r2, r3}    ; 0223C478 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 0223C47C 0f00a4e8
	ldm      r5!, {r0, r1, r2, r3}    ; 0223C480 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 0223C484 0f00a4e8
	ldm      r5, {r0, r1, r2}         ; 0223C488 070095e8
	stm      r4, {r0, r1, r2}         ; 0223C48C 070084e8
	ldm      r6, {r0, r1, r2, r3}     ; 0223C490 0f0096e8
	bl       Sub_021172AC             ; 0223C494 846bfbeb
	b        .loc_0223C5A4            ; 0223C498 410000ea
.loc_0223C49C:
	bl       Display_02117354         ; 0223C49C ac6bfbeb
	cmp      r0, #0                   ; 0223C4A0 000050e3
	beq      .loc_0223C934            ; 0223C4A4 2201000a
	ldrh     r1, [sb, #0xec]          ; 0223C4A8 bc1ed9e1
	mov      r0, r8                   ; 0223C4AC 0800a0e1
	bl       Sub_02080EC0             ; 0223C4B0 8212f9eb
	ldrh     r1, [sb, #0xee]          ; 0223C4B4 be1ed9e1
	mov      r0, r7                   ; 0223C4B8 0700a0e1
	bl       Sub_02080EC0             ; 0223C4BC 7f12f9eb
	ldrh     r1, [sb, #0xf0]          ; 0223C4C0 b01fd9e1
	mov      r0, r8                   ; 0223C4C4 0800a0e1
	bl       Sub_02080ED8             ; 0223C4C8 8212f9eb
	ldrh     r1, [sb, #0xf2]          ; 0223C4CC b21fd9e1
	mov      r0, r7                   ; 0223C4D0 0700a0e1
	bl       Sub_02080ED8             ; 0223C4D4 7f12f9eb
	str      r8, [sp]                 ; 0223C4D8 00808de5
	mov      r0, #0x12                ; 0223C4DC 1200a0e3
	str      r0, [sp, #4]             ; 0223C4E0 04008de5
	ldr      r0, [sb, #0x70]          ; 0223C4E4 700099e5
	mov      r1, r7                   ; 0223C4E8 0710a0e1
	mov      r2, r8                   ; 0223C4EC 0820a0e1
	mov      r3, #2                   ; 0223C4F0 0230a0e3
	bl       Sub_02247170             ; 0223C4F4 1d2b00eb
	mov      r0, r8                   ; 0223C4F8 0800a0e1
	bl       Ov0Sub_0223DBCC          ; 0223C4FC b20500eb
	bl       Sub_0224742C             ; 0223C500 c92b00eb
	b        .loc_0223C3D4            ; 0223C504 b2ffffea
.loc_0223C508:
	b        .loc_0223C8BC            ; 0223C508 eb0000ea
.loc_0223C50C:
	mov      r0, #3                   ; 0223C50C 0300a0e3
	bl       ScreenEffectIsIdle       ; 0223C510 02f5f8eb
	cmp      r0, #0                   ; 0223C514 000050e3
	beq      .loc_0223C934            ; 0223C518 0501000a
	bl       Sub_02243784             ; 0223C51C 981c00eb
	ldr      r0, [sb, #0x6c]          ; 0223C520 6c0099e5
	bl       Sub_02113A14             ; 0223C524 3a5dfbeb
	bl       Sub_022474D8             ; 0223C528 ea2b00eb
	b        .loc_0223C5A4            ; 0223C52C 1c0000ea
.loc_0223C530:
	mov      r0, #0                   ; 0223C530 0000a0e3
	bl       Sub_02113A2C             ; 0223C534 3c5dfbeb
	cmp      r0, #0                   ; 0223C538 000050e3
	beq      .loc_0223C934            ; 0223C53C fc00000a
	bl       Sub_02243768             ; 0223C540 881c00eb
	cmp      r0, #0                   ; 0223C544 000050e3
	beq      .loc_0223C934            ; 0223C548 f900000a
	ldr      r1, [sb, #0x1c]          ; 0223C54C 1c1099e5
	mov      r0, #0x62                ; 0223C550 6200a0e3
	bic      r1, r1, #2               ; 0223C554 0210c1e3
	str      r1, [sb, #0x1c]          ; 0223C558 1c1089e5
	bl       ImageFree                ; 0223C55C f92ef9eb
	bl       Display_02083B54         ; 0223C560 7b1df9eb
	mov      r0, #1                   ; 0223C564 0100a0e3
	b        .loc_0223C724            ; 0223C568 6d0000ea
.loc_0223C56C:
	bl       Sub_020E6470             ; 0223C56C bfa7faeb
	cmp      r0, #0                   ; 0223C570 000050e3
	bne      .loc_0223C934            ; 0223C574 ee00001a
	mov      r0, #0xd                 ; 0223C578 0d00a0e3
	bl       ModeChange               ; 0223C57C 621df9eb
	mov      r0, #0x62                ; 0223C580 6200a0e3
	bl       ImageLoad                ; 0223C584 e72ef9eb
	bl       Sub_020E649C             ; 0223C588 c3a7faeb
	cmp      r1, r8                   ; 0223C58C 080051e1
	cmpeq    r0, r8                   ; 0223C590 08005001
	streq    r5, [sb, #0x24]          ; 0223C594 24508905
	beq      .loc_0223C934            ; 0223C598 e500000a
	bl       DigimonFindByUid         ; 0223C59C 42c6f9eb
	str      r0, [sb, #0x3c]          ; 0223C5A0 3c0089e5
.loc_0223C5A4:
	ldr      r0, [sb, #0x20]          ; 0223C5A4 200099e5
	add      r0, r0, #1               ; 0223C5A8 010080e2
.loc_0223C5AC:
	str      r0, [sb, #0x24]          ; 0223C5AC 240089e5
	b        .loc_0223C934            ; 0223C5B0 df0000ea
.loc_0223C5B4:
	ldr      r0, [sb, #0x3c]          ; 0223C5B4 3c0099e5
	ldr      r1, [sb, #0x38]          ; 0223C5B8 381099e5
	bl       Ov0Sub_0223D1F4          ; 0223C5BC 0c0300eb
	str      r0, [sb, #0x40]          ; 0223C5C0 400089e5
	ldr      r0, [sb, #0x3c]          ; 0223C5C4 3c0099e5
	ldr      r1, [sb, #0x38]          ; 0223C5C8 381099e5
	bl       Ov0Sub_0223D79C          ; 0223C5CC 720400eb
	str      r0, [sb, #0x44]          ; 0223C5D0 440089e5
	lsl      r1, r0, #0x10            ; 0223C5D4 0018a0e1
	ldr      r0, [sb, #0x40]          ; 0223C5D8 400099e5
	ldr      r2, [sb, #0x3c]          ; 0223C5DC 3c2099e5
	ldr      r3, [sb, #0x38]          ; 0223C5E0 383099e5
	asr      r1, r1, #0x10            ; 0223C5E4 4118a0e1
	bl       Ov0Sub_0223D3BC          ; 0223C5E8 730300eb
	str      r0, [sb, #0x48]          ; 0223C5EC 480089e5
	str      r1, [sb, #0x4c]          ; 0223C5F0 4c1089e5
	b        .loc_0223C5A4            ; 0223C5F4 eaffffea
.loc_0223C5F8:
	ldr      r0, [sb, #0x48]          ; 0223C5F8 480099e5
	ldr      r1, [sb, #0x4c]          ; 0223C5FC 4c1099e5
	bl       DigimonFindByUid         ; 0223C600 29c6f9eb
	str      r0, [sp]                 ; 0223C604 00008de5
	ldr      r0, [sb, #0x3c]          ; 0223C608 3c0099e5
	ldr      r2, [sb, #0x38]          ; 0223C60C 382099e5
	ldr      r3, [sb, #0x44]          ; 0223C610 443099e5
	ldrsh    r1, [r0, #0xc]           ; 0223C614 fc10d0e1
	lsl      r0, r3, #0x10            ; 0223C618 0308a0e1
	ldrsh    r2, [r2, #0xc]           ; 0223C61C fc20d2e1
	ldr      r3, [sb, #0x40]          ; 0223C620 403099e5
	asr      r0, r0, #0x10            ; 0223C624 4008a0e1
	bl       Ov0Sub_0223DBEC          ; 0223C628 6f0500eb
	b        .loc_0223C5A4            ; 0223C62C dcffffea
.loc_0223C630:
	bl       Ov0Sub_0223E0C0          ; 0223C630 a20600eb
	cmp      r0, #0                   ; 0223C634 000050e3
	strne    r5, [sb, #0x24]          ; 0223C638 24508915
	b        .loc_0223C934            ; 0223C63C bc0000ea
.loc_0223C640:
	b        .loc_0223C8BC            ; 0223C640 9d0000ea
.loc_0223C644:
	mov      r0, #3                   ; 0223C644 0300a0e3
	bl       ScreenEffectIsIdle       ; 0223C648 b4f4f8eb
	cmp      r0, #0                   ; 0223C64C 000050e3
	beq      .loc_0223C934            ; 0223C650 b700000a
	b        .loc_0223C6D8            ; 0223C654 1f0000ea
.loc_0223C658:
	mov      r0, #0                   ; 0223C658 0000a0e3
	bl       Sub_02113A2C             ; 0223C65C f25cfbeb
	cmp      r0, #0                   ; 0223C660 000050e3
	beq      .loc_0223C934            ; 0223C664 b200000a
	bl       Sub_02243768             ; 0223C668 3e1c00eb
	cmp      r0, #0                   ; 0223C66C 000050e3
	beq      .loc_0223C934            ; 0223C670 af00000a
	ldr      r1, [sb, #0x1c]          ; 0223C674 1c1099e5
	mov      r0, #0x62                ; 0223C678 6200a0e3
	bic      r1, r1, #2               ; 0223C67C 0210c1e3
	str      r1, [sb, #0x1c]          ; 0223C680 1c1089e5
	bl       ImageFree                ; 0223C684 af2ef9eb
	bl       Display_02083B54         ; 0223C688 311df9eb
	bl       Sub_021041F4             ; 0223C68C d81efbeb
	b        .loc_0223C5A4            ; 0223C690 c3ffffea
.loc_0223C694:
	bl       Sub_02104230             ; 0223C694 e51efbeb
	cmp      r0, #0                   ; 0223C698 000050e3
	beq      .loc_0223C934            ; 0223C69C a400000a
.loc_0223C6A0:
	mov      r0, #0xd                 ; 0223C6A0 0d00a0e3
	bl       ModeChange               ; 0223C6A4 181df9eb
	mov      r0, #0x62                ; 0223C6A8 6200a0e3
	bl       ImageLoad                ; 0223C6AC 9d2ef9eb
	ldr      r0, [sb, #0x1c]          ; 0223C6B0 1c0099e5
	orr      r0, r0, #4               ; 0223C6B4 040080e3
	str      r0, [sb, #0x1c]          ; 0223C6B8 1c0089e5
.loc_0223C6BC:
	str      r5, [sb, #0x24]          ; 0223C6BC 245089e5
	b        .loc_0223C934            ; 0223C6C0 9b0000ea
.loc_0223C6C4:
	b        .loc_0223C8BC            ; 0223C6C4 7c0000ea
.loc_0223C6C8:
	mov      r0, #3                   ; 0223C6C8 0300a0e3
	bl       ScreenEffectIsIdle       ; 0223C6CC 93f4f8eb
	cmp      r0, #0                   ; 0223C6D0 000050e3
	beq      .loc_0223C934            ; 0223C6D4 9600000a
.loc_0223C6D8:
	bl       Sub_02243784             ; 0223C6D8 291c00eb
	bl       Sub_022474D8             ; 0223C6DC 7d2b00eb
	ldr      r0, [sb, #0x6c]          ; 0223C6E0 6c0099e5
	bl       Sub_02113A14             ; 0223C6E4 ca5cfbeb
	b        .loc_0223C5A4            ; 0223C6E8 adffffea
.loc_0223C6EC:
	mov      r0, #0                   ; 0223C6EC 0000a0e3
	bl       Sub_02113A2C             ; 0223C6F0 cd5cfbeb
	cmp      r0, #0                   ; 0223C6F4 000050e3
	beq      .loc_0223C934            ; 0223C6F8 8d00000a
	bl       Sub_02243768             ; 0223C6FC 191c00eb
	cmp      r0, #0                   ; 0223C700 000050e3
	beq      .loc_0223C934            ; 0223C704 8a00000a
	ldr      r1, [sb, #0x1c]          ; 0223C708 1c1099e5
	mov      r0, #0x62                ; 0223C70C 6200a0e3
	bic      r1, r1, #2               ; 0223C710 0210c1e3
	str      r1, [sb, #0x1c]          ; 0223C714 1c1089e5
	bl       ImageFree                ; 0223C718 8a2ef9eb
	bl       Display_02083B54         ; 0223C71C 0c1df9eb
	mov      r0, #2                   ; 0223C720 0200a0e3
.loc_0223C724:
	bl       Thunk_020E648C           ; 0223C724 58a7faeb
	mov      r0, #0x200               ; 0223C728 020ca0e3
	bl       Sub_020E63F4             ; 0223C72C 30a7faeb
	b        .loc_0223C5A4            ; 0223C730 9bffffea
.loc_0223C734:
	bl       Sub_020E6470             ; 0223C734 4da7faeb
	cmp      r0, #0                   ; 0223C738 000050e3
	bne      .loc_0223C934            ; 0223C73C 7c00001a
	b        .loc_0223C6A0            ; 0223C740 d6ffffea
.loc_0223C744:
	ldr      r0, [pc, #0x210]         ; 0223C744 10029fe5
	mov      r1, #0x80                ; 0223C748 8010a0e3
	ldr      r0, [r0]                 ; 0223C74C 000090e5
	mov      r2, #4                   ; 0223C750 0420a0e3
	bl       HeapAlloc                ; 0223C754 dcaff7eb
	movs     r4, r0                   ; 0223C758 0040b0e1
	beq      .loc_0223C764            ; 0223C75C 0000000a
	bl       AllocCountInc            ; 0223C760 6cf6f8eb
.loc_0223C764:
	str      r4, [sb, #0xe4]          ; 0223C764 e44089e5
	ldr      r0, [sb, #0xe8]          ; 0223C768 e80099e5
	bl       Ov0Sub_0223DBCC          ; 0223C76C 160500eb
	ldr      r1, [sb, #0xe4]          ; 0223C770 e41099e5
	mov      r2, #0x40                ; 0223C774 4020a0e3
	bl       MsgExpandEscapes         ; 0223C778 70a0f9eb
	ldr      r2, [sb, #0xe4]          ; 0223C77C e42099e5
	mov      r0, #0                   ; 0223C780 0000a0e3
	mov      r1, r0                   ; 0223C784 0010a0e1
	str      r2, [sp]                 ; 0223C788 00208de5
	mov      r2, #0xe                 ; 0223C78C 0e20a0e3
	mov      r3, #0xf                 ; 0223C790 0f30a0e3
	bl       Sub_0209AB84             ; 0223C794 fa78f9eb
	b        .loc_0223C5A4            ; 0223C798 81ffffea
.loc_0223C79C:
	bl       MsgWindowIsClosed        ; 0223C79C f178f9eb
	cmp      r0, #0                   ; 0223C7A0 000050e3
	beq      .loc_0223C934            ; 0223C7A4 6200000a
	ldr      r4, [sb, #0xe4]          ; 0223C7A8 e44099e5
	cmp      r4, #0                   ; 0223C7AC 000054e3
	beq      .loc_0223C7B8            ; 0223C7B0 0000000a
	bl       AllocCountDec            ; 0223C7B4 5df6f8eb
.loc_0223C7B8:
	ldr      r0, [pc, #0x19c]         ; 0223C7B8 9c019fe5
	mov      r1, r4                   ; 0223C7BC 0410a0e1
	ldr      r0, [r0]                 ; 0223C7C0 000090e5
	bl       HeapFree                 ; 0223C7C4 ccaff7eb
	ldr      r0, [sb, #0x28]          ; 0223C7C8 280099e5
	b        .loc_0223C2AC            ; 0223C7CC b6feffea
.loc_0223C7D0:
	mov      r0, #3                   ; 0223C7D0 0300a0e3
	mov      r1, #0x40                ; 0223C7D4 4010a0e3
	bl       Sub_020A5494             ; 0223C7D8 2da3f9eb
	mov      r4, r0                   ; 0223C7DC 0040a0e1
	mov      r0, #4                   ; 0223C7E0 0400a0e3
	bl       Ov0Sub_0223DBCC          ; 0223C7E4 f80400eb
	mov      r1, r0                   ; 0223C7E8 0010a0e1
	mov      r0, r4                   ; 0223C7EC 0400a0e1
	bl       ScriptSub_020A5558       ; 0223C7F0 58a3f9eb
	mov      r0, #7                   ; 0223C7F4 0700a0e3
	bl       Ov0Sub_0223DBCC          ; 0223C7F8 f30400eb
	mov      r1, r0                   ; 0223C7FC 0010a0e1
	mov      r0, r4                   ; 0223C800 0400a0e1
	bl       ScriptSub_020A5558       ; 0223C804 53a3f9eb
	mov      r0, #0xa                 ; 0223C808 0a00a0e3
	bl       Ov0Sub_0223DBCC          ; 0223C80C ee0400eb
	mov      r1, r0                   ; 0223C810 0010a0e1
	mov      r0, r4                   ; 0223C814 0400a0e1
	bl       ScriptSub_020A5558       ; 0223C818 4ea3f9eb
	mov      r1, #0                   ; 0223C81C 0010a0e3
	sub      r0, r1, #1               ; 0223C820 010041e2
	str      r0, [sp, #0x5c]          ; 0223C824 5c008de5
	add      r0, sb, #0x60            ; 0223C828 600089e2
	str      r0, [sp, #0x78]          ; 0223C82C 78008de5
	mov      r0, #0x40000001          ; 0223C830 0501a0e3
	str      r0, [sp, #0x7c]          ; 0223C834 7c008de5
	mov      r0, #0xb                 ; 0223C838 0b00a0e3
	strb     r0, [sp, #0x60]          ; 0223C83C 6000cde5
	mov      r0, #0xc                 ; 0223C840 0c00a0e3
	strb     r0, [sp, #0x61]          ; 0223C844 6100cde5
	mov      r0, #0xd                 ; 0223C848 0d00a0e3
	strb     r0, [sp, #0x62]          ; 0223C84C 6200cde5
	mov      r0, r4                   ; 0223C850 0400a0e1
	str      r7, [sp, #0x68]          ; 0223C854 68708de5
	str      r4, [sp, #0x80]          ; 0223C858 80408de5
	str      r1, [sp, #0x54]          ; 0223C85C 54108de5
	str      r1, [sp, #0x58]          ; 0223C860 58108de5
	str      r1, [sp, #0x64]          ; 0223C864 64108de5
	bl       Thunk_020A55F8           ; 0223C868 62a3f9eb
	mov      r5, r0                   ; 0223C86C 0050a0e1
	mov      r1, r7                   ; 0223C870 0710a0e1
	mov      r0, r4                   ; 0223C874 0400a0e1
	bl       ScriptSub_020A55EC       ; 0223C878 5ba3f9eb
	mov      r2, r0                   ; 0223C87C 0020a0e1
	mov      r1, r5                   ; 0223C880 0510a0e1
	add      r0, sp, #0x54            ; 0223C884 54008de2
	bl       MsgWindowOpen            ; 0223C888 8c71f9eb
	b        .loc_0223C5A4            ; 0223C88C 44ffffea
.loc_0223C890:
	bl       MsgWindowIsClosed        ; 0223C890 b478f9eb
	cmp      r0, #0                   ; 0223C894 000050e3
	beq      .loc_0223C934            ; 0223C898 2500000a
	ldr      r0, [sb, #0x60]          ; 0223C89C 600099e5
	cmp      r0, #0                   ; 0223C8A0 000050e3
	streq    r5, [sb, #0x24]          ; 0223C8A4 24508905
	beq      .loc_0223C934            ; 0223C8A8 2100000a
	ldr      r1, [sb, #0x1c]          ; 0223C8AC 1c1099e5
	mov      r0, #0x190               ; 0223C8B0 190ea0e3
	orr      r1, r1, #8               ; 0223C8B4 081081e3
	b        .loc_0223C220            ; 0223C8B8 58feffea
.loc_0223C8BC:
	mov      r0, #3                   ; 0223C8BC 0300a0e3
	mov      r1, #1                   ; 0223C8C0 0110a0e3
	mov      r2, #0                   ; 0223C8C4 0020a0e3
	mov      r3, #0xa                 ; 0223C8C8 0a30a0e3
	bl       ScreenEffectStart        ; 0223C8CC c6f3f8eb
	b        .loc_0223C5A4            ; 0223C8D0 33ffffea
.loc_0223C8D4:
	mov      r0, #3                   ; 0223C8D4 0300a0e3
	bl       ScreenEffectIsIdle       ; 0223C8D8 10f4f8eb
	cmp      r0, #0                   ; 0223C8DC 000050e3
	beq      .loc_0223C934            ; 0223C8E0 1300000a
	ldr      r0, [sb, #0x1c]          ; 0223C8E4 1c0099e5
	tst      r0, #2                   ; 0223C8E8 020010e3
	beq      .loc_0223C900            ; 0223C8EC 0300000a
	bl       Sub_02243784             ; 0223C8F0 a31b00eb
	bl       Sub_022474D8             ; 0223C8F4 f72a00eb
	ldr      r0, [sb, #0x6c]          ; 0223C8F8 6c0099e5
	bl       Sub_02113A14             ; 0223C8FC 445cfbeb
.loc_0223C900:
	b        .loc_0223C5A4            ; 0223C900 27ffffea
.loc_0223C904:
	mov      r0, #0                   ; 0223C904 0000a0e3
	bl       Sub_02113A2C             ; 0223C908 475cfbeb
	cmp      r0, #0                   ; 0223C90C 000050e3
	beq      .loc_0223C934            ; 0223C910 0700000a
	bl       Sub_02243768             ; 0223C914 931b00eb
	cmp      r0, #0                   ; 0223C918 000050e3
	beq      .loc_0223C934            ; 0223C91C 0400000a
	ldr      r1, [sb, #0x1c]          ; 0223C920 1c1099e5
	mov      r0, sb                   ; 0223C924 0900a0e1
	bic      r1, r1, #2               ; 0223C928 0210c1e3
	str      r1, [sb, #0x1c]          ; 0223C92C 1c1089e5
	bl       TaskDelete               ; 0223C930 f8f1f8eb
.loc_0223C934:
	bl       Sub_02247350             ; 0223C934 852a00eb
	add      sp, sp, #0xa0            ; 0223C938 a0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223C93C f88fbde8
	.word    0x00000641          ; 0223C940
	.word    0x00000193          ; 0223C944
	.word    0x0000025B          ; 0223C948
	.word    0x000004B2          ; 0223C94C
	.word    0x000007D3          ; 0223C950
	.word    0x00000ED8          ; 0223C954
	.word    0x00002710          ; 0223C958
	.word    0x02173614          ; 0223C95C


Ov0SceneInit::
; General logic (not yet identified)
; arm at 0x0223C960, 0x118 bytes
; calls: Ov0Sub_0223CF64
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0223C960 70402de9
	mov      r4, r0                   ; 0223C964 0040a0e1
	mov      r1, #0                   ; 0223C968 0010a0e3
	mov      r0, #0xd                 ; 0223C96C 0d00a0e3
	str      r1, [r4, #0x1c]          ; 0223C970 1c1084e5
	bl       ModeChange               ; 0223C974 641cf9eb
	ldr      r0, [pc, #0xf0]          ; 0223C978 f0009fe5
	mov      r1, #0x28                ; 0223C97C 2810a0e3
	ldr      r0, [r0]                 ; 0223C980 000090e5
	mov      r2, #4                   ; 0223C984 0420a0e3
	bl       HeapAlloc                ; 0223C988 4faff7eb
	movs     r5, r0                   ; 0223C98C 0050b0e1
	beq      .loc_0223C998            ; 0223C990 0000000a
	bl       AllocCountInc            ; 0223C994 dff5f8eb
.loc_0223C998:
	ldr      r0, [pc, #0xd4]          ; 0223C998 d4009fe5
	str      r5, [r4, #0x70]          ; 0223C99C 705084e5
	bl       MsgSetupPack3Slot6       ; 0223C9A0 ba26fbeb
	mov      r0, #6                   ; 0223C9A4 0600a0e3
	bl       ResourceRefAcquire       ; 0223C9A8 df30f9eb
	mov      r6, #0                   ; 0223C9AC 0060a0e3
	mov      r0, r6                   ; 0223C9B0 0600a0e1
	bl       ResourceRefAcquire       ; 0223C9B4 dc30f9eb
	mov      r5, #4                   ; 0223C9B8 0450a0e3
	mov      r0, r5                   ; 0223C9BC 0500a0e1
	bl       ResourceRefAcquire       ; 0223C9C0 d930f9eb
	bl       MsgAllocSlot             ; 0223C9C4 ffa3f9eb
	mov      r3, r6                   ; 0223C9C8 0630a0e1
	mov      r1, #1                   ; 0223C9CC 0110a0e3
	mov      r2, #0xb                 ; 0223C9D0 0b20a0e3
	str      r0, [r4, #0xc8]          ; 0223C9D4 c80084e5
	bl       MsgLoadPack              ; 0223C9D8 1ea3f9eb
	bl       SaveDataGetSize          ; 0223C9DC 77c1f9eb
	mov      r1, r0                   ; 0223C9E0 0010a0e1
	ldr      r0, [pc, #0x84]          ; 0223C9E4 84009fe5
	mov      r2, r5                   ; 0223C9E8 0520a0e1
	ldr      r0, [r0]                 ; 0223C9EC 000090e5
	bl       HeapAlloc                ; 0223C9F0 35aff7eb
	movs     r5, r0                   ; 0223C9F4 0050b0e1
	beq      .loc_0223CA00            ; 0223C9F8 0000000a
	bl       AllocCountInc            ; 0223C9FC c5f5f8eb
.loc_0223CA00:
	ldr      r0, [pc, #0x68]          ; 0223CA00 68009fe5
	str      r5, [r4, #0x64]          ; 0223CA04 645084e5
	ldr      r0, [r0]                 ; 0223CA08 000090e5
	mov      r1, #0x16c               ; 0223CA0C 5b1fa0e3
	mov      r2, #4                   ; 0223CA10 0420a0e3
	bl       HeapAlloc                ; 0223CA14 2caff7eb
	movs     r5, r0                   ; 0223CA18 0050b0e1
	beq      .loc_0223CA24            ; 0223CA1C 0000000a
	bl       AllocCountInc            ; 0223CA20 bcf5f8eb
.loc_0223CA24:
	ldr      r0, [r4, #0x64]          ; 0223CA24 640094e5
	ldr      r1, [r4, #0x2c]          ; 0223CA28 2c1094e5
	str      r5, [r4, #0x6c]          ; 0223CA2C 6c5084e5
	bl       Ov0Sub_0223CF64          ; 0223CA30 4b0100eb
	mov      r5, #0                   ; 0223CA34 0050a0e3
	mov      r0, r5                   ; 0223CA38 0500a0e1
	mov      r1, r5                   ; 0223CA3C 0510a0e1
	mov      r2, r5                   ; 0223CA40 0520a0e1
	bl       PlayTimeGet              ; 0223CA44 22c2f9eb
	sub      r1, r5, #1               ; 0223CA48 011045e2
	str      r0, [r4, #0x68]          ; 0223CA4C 680084e5
	mov      r0, #0x62                ; 0223CA50 6200a0e3
	str      r1, [r4, #0xc0]          ; 0223CA54 c01084e5
	str      r1, [r4, #0xc4]          ; 0223CA58 c41084e5
	str      r5, [r4, #0x30]          ; 0223CA5C 305084e5
	str      r5, [r4, #0x58]          ; 0223CA60 585084e5
	str      r5, [r4, #0x50]          ; 0223CA64 505084e5
	bl       ImageLoad                ; 0223CA68 ae2df9eb
	pop      {r4, r5, r6, pc}         ; 0223CA6C 7080bde8
	.word    0x02173614          ; 0223CA70
	.word    0x00001010          ; 0223CA74


Sub_0223CA78::
; General logic (not yet identified)
; arm at 0x0223CA78, 0xD8 bytes
; calls: Sub_022474D8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0223CA78 38402de9
	bl       TaskGetCurrent           ; 0223CA7C aff1f8eb
	mov      r4, r0                   ; 0223CA80 0040a0e1
	ldr      r0, [r4, #0xc0]          ; 0223CA84 c00094e5
	cmn      r0, #1                   ; 0223CA88 010070e3
	beq      .loc_0223CA94            ; 0223CA8C 0000000a
	bl       ObjDestroy               ; 0223CA90 c320f9eb
.loc_0223CA94:
	ldr      r0, [r4, #0xc4]          ; 0223CA94 c40094e5
	cmn      r0, #1                   ; 0223CA98 010070e3
	beq      .loc_0223CAA4            ; 0223CA9C 0000000a
	bl       ObjDestroy               ; 0223CAA0 bf20f9eb
.loc_0223CAA4:
	mov      r0, #0x62                ; 0223CAA4 6200a0e3
	bl       ImageFree                ; 0223CAA8 a62df9eb
	mov      r0, #6                   ; 0223CAAC 0600a0e3
	bl       ResourceRefRelease       ; 0223CAB0 bb30f9eb
	mov      r0, #0                   ; 0223CAB4 0000a0e3
	bl       ResourceRefRelease       ; 0223CAB8 b930f9eb
	mov      r0, #4                   ; 0223CABC 0400a0e3
	bl       ResourceRefRelease       ; 0223CAC0 b730f9eb
	bl       Sub_022474D8             ; 0223CAC4 832a00eb
	ldr      r5, [r4, #0x70]          ; 0223CAC8 705094e5
	cmp      r5, #0                   ; 0223CACC 000055e3
	beq      .loc_0223CAD8            ; 0223CAD0 0000000a
	bl       AllocCountDec            ; 0223CAD4 95f5f8eb
.loc_0223CAD8:
	ldr      r0, [pc, #0x68]          ; 0223CAD8 68009fe5
	mov      r1, r5                   ; 0223CADC 0510a0e1
	ldr      r0, [r0]                 ; 0223CAE0 000090e5
	bl       HeapFree                 ; 0223CAE4 04aff7eb
	bl       Thunk_02106530           ; 0223CAE8 9026fbeb
	ldr      r0, [r4, #0xc8]          ; 0223CAEC c80094e5
	bl       MsgFreeSlot              ; 0223CAF0 48a3f9eb
	ldr      r5, [r4, #0x64]          ; 0223CAF4 645094e5
	cmp      r5, #0                   ; 0223CAF8 000055e3
	beq      .loc_0223CB04            ; 0223CAFC 0000000a
	bl       AllocCountDec            ; 0223CB00 8af5f8eb
.loc_0223CB04:
	ldr      r0, [pc, #0x3c]          ; 0223CB04 3c009fe5
	mov      r1, r5                   ; 0223CB08 0510a0e1
	ldr      r0, [r0]                 ; 0223CB0C 000090e5
	bl       HeapFree                 ; 0223CB10 f9aef7eb
	ldr      r4, [r4, #0x6c]          ; 0223CB14 6c4094e5
	cmp      r4, #0                   ; 0223CB18 000054e3
	beq      .loc_0223CB24            ; 0223CB1C 0000000a
	bl       AllocCountDec            ; 0223CB20 82f5f8eb
.loc_0223CB24:
	ldr      r0, [pc, #0x1c]          ; 0223CB24 1c009fe5
	mov      r1, r4                   ; 0223CB28 0410a0e1
	ldr      r0, [r0]                 ; 0223CB2C 000090e5
	bl       HeapFree                 ; 0223CB30 f1aef7eb
	bl       Display_02083B54         ; 0223CB34 061cf9eb
	ldr      r0, [pc, #0xc]           ; 0223CB38 0c009fe5
	mov      r1, #0                   ; 0223CB3C 0010a0e3
	str      r1, [r0, #4]             ; 0223CB40 041080e5
	pop      {r3, r4, r5, pc}         ; 0223CB44 3880bde8
	.word    0x02173614          ; 0223CB48
	.word    0x02263920          ; 0223CB4C


Ov0Sub_0223CB50::
; General logic (not yet identified)
; arm at 0x0223CB50, 0xC4 bytes
; calls: Sub_022476FC, Sub_02247A14
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0223CB50 f0472de9
	sub      sp, sp, #0x28            ; 0223CB54 28d04de2
	mov      r5, r0                   ; 0223CB58 0050a0e1
	ldrh     r2, [r5, #0x74]          ; 0223CB5C b427d5e1
	ldr      r1, [r5, #0x6c]          ; 0223CB60 6c1095e5
	add      r0, r5, #0x74            ; 0223CB64 740085e2
	orr      r2, r2, #0x4a00          ; 0223CB68 4a2c82e3
	strh     r2, [r5, #0x74]          ; 0223CB6C b427c5e1
	bl       Sub_022476FC             ; 0223CB70 e12a00eb
	add      r0, r5, #0x74            ; 0223CB74 740085e2
	mov      r1, #1                   ; 0223CB78 0110a0e3
	bl       Sub_02247A14             ; 0223CB7C a42b00eb
	mov      sb, #0                   ; 0223CB80 0090a0e3
	ldr      r4, [pc, #0x84]          ; 0223CB84 84409fe5
	mov      r0, #0xf8                ; 0223CB88 f800a0e3
	mov      sl, #0xa8                ; 0223CB8C a8a0a0e3
	mov      r8, #0x1f                ; 0223CB90 1f80a0e3
	mov      r7, #2                   ; 0223CB94 0270a0e3
	str      r0, [sp, #8]             ; 0223CB98 08008de5
	str      r4, [sp, #4]             ; 0223CB9C 04408de5
	str      sl, [sp, #0xc]           ; 0223CBA0 0ca08de5
	str      sb, [sp, #0x14]          ; 0223CBA4 14908de5
	strb     r8, [sp, #0x1c]          ; 0223CBA8 1c80cde5
	strb     r7, [sp, #0x1d]          ; 0223CBAC 1d70cde5
	add      r6, sp, #4               ; 0223CBB0 04608de2
	mov      r0, #0xb0                ; 0223CBB4 b000a0e3
	str      r6, [sp]                 ; 0223CBB8 00608de5
	mov      r1, sb                   ; 0223CBBC 0910a0e1
	mov      r2, sb                   ; 0223CBC0 0920a0e1
	mov      r3, sb                   ; 0223CBC4 0930a0e1
	bl       ObjCreate                ; 0223CBC8 771ff9eb
	str      r0, [r5, #0xc0]          ; 0223CBCC c00085e5
	mov      r0, #8                   ; 0223CBD0 0800a0e3
	str      r0, [sp, #8]             ; 0223CBD4 08008de5
	str      r4, [sp, #4]             ; 0223CBD8 04408de5
	str      sl, [sp, #0xc]           ; 0223CBDC 0ca08de5
	strb     r8, [sp, #0x1c]          ; 0223CBE0 1c80cde5
	strb     r7, [sp, #0x1d]          ; 0223CBE4 1d70cde5
	str      sb, [sp, #0x14]          ; 0223CBE8 14908de5
	add      r0, r0, #0xba0           ; 0223CBEC ba0e80e2
	mov      r1, sb                   ; 0223CBF0 0910a0e1
	mov      r2, sb                   ; 0223CBF4 0920a0e1
	mov      r3, sb                   ; 0223CBF8 0930a0e1
	str      r6, [sp]                 ; 0223CBFC 00608de5
	bl       ObjCreate                ; 0223CC00 691ff9eb
	str      r0, [r5, #0xc4]          ; 0223CC04 c40085e5
	add      sp, sp, #0x28            ; 0223CC08 28d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0223CC0C f087bde8
	.word    0x00020065          ; 0223CC10


Ov0Sub_0223CC14::
; General logic (not yet identified)
; arm at 0x0223CC14, 0x30 bytes
; calls: Sub_0224799C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0223CC14 38402de9
	mov      r5, r0                   ; 0223CC18 0050a0e1
	add      r0, r5, #0x74            ; 0223CC1C 740085e2
	bl       Sub_0224799C             ; 0223CC20 5d2b00eb
	ldr      r0, [r5, #0xc0]          ; 0223CC24 c00095e5
	bl       ObjDestroy               ; 0223CC28 5d20f9eb
	mvn      r4, #0                   ; 0223CC2C 0040e0e3
	ldr      r0, [r5, #0xc4]          ; 0223CC30 c40095e5
	str      r4, [r5, #0xc0]          ; 0223CC34 c04085e5
	bl       ObjDestroy               ; 0223CC38 5920f9eb
	str      r4, [r5, #0xc4]          ; 0223CC3C c44085e5
	pop      {r3, r4, r5, pc}         ; 0223CC40 3880bde8


Ov0Sub_0223CC44::
; Leaf function (calls nothing)
; arm at 0x0223CC44, 0x74 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0223CC44 70402de9
	mov      r6, r0                   ; 0223CC48 0060a0e1
	mov      r5, #0                   ; 0223CC4C 0050a0e3
	bl       PadGetPressed            ; 0223CC50 daf5f8eb
	mov      r4, r0                   ; 0223CC54 0040a0e1
	tst      r4, #2                   ; 0223CC58 020014e3
	bne      .loc_0223CC70            ; 0223CC5C 0300001a
	ldr      r0, [r6, #0xc4]          ; 0223CC60 c40096e5
	bl       ScriptSub_02098DF0       ; 0223CC64 6170f9eb
	cmp      r0, #0                   ; 0223CC68 000050e3
	beq      .loc_0223CC80            ; 0223CC6C 0300000a
.loc_0223CC70:
	mov      r5, #2                   ; 0223CC70 0250a0e3
	mov      r0, r5                   ; 0223CC74 0500a0e1
	bl       SoundEffectPlay          ; 0223CC78 553df9eb
	b        .loc_0223CCB0            ; 0223CC7C 0b0000ea
.loc_0223CC80:
	tst      r4, #0x400               ; 0223CC80 010b14e3
	bne      .loc_0223CC98            ; 0223CC84 0300001a
	ldr      r0, [r6, #0xc0]          ; 0223CC88 c00096e5
	bl       ScriptSub_02098DF0       ; 0223CC8C 5770f9eb
	cmp      r0, #0                   ; 0223CC90 000050e3
	beq      .loc_0223CCB0            ; 0223CC94 0500000a
.loc_0223CC98:
	mov      r4, #0                   ; 0223CC98 0040a0e3
	mov      r0, r4                   ; 0223CC9C 0400a0e1
	bl       Sub_020ABC1C             ; 0223CCA0 ddbbf9eb
	mov      r0, r4                   ; 0223CCA4 0400a0e1
	bl       SoundEffectPlay          ; 0223CCA8 493df9eb
	mov      r5, #3                   ; 0223CCAC 0350a0e3
.loc_0223CCB0:
	mov      r0, r5                   ; 0223CCB0 0500a0e1
	pop      {r4, r5, r6, pc}         ; 0223CCB4 7080bde8


Ov0Sub_0223CCB8::
; General logic (not yet identified)
; arm at 0x0223CCB8, 0x100 bytes
; calls: Ov0Sub_0223DBCC
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0223CCB8 30402de9
	sub      sp, sp, #0x4c            ; 0223CCBC 4cd04de2
	mov      r5, r0                   ; 0223CCC0 0050a0e1
	mov      r4, r1                   ; 0223CCC4 0140a0e1
	mov      r0, #5                   ; 0223CCC8 0500a0e3
	mov      r1, #0x20                ; 0223CCCC 2010a0e3
	bl       Sub_020A5494             ; 0223CCD0 efa1f9eb
	add      r1, r4, #0xe             ; 0223CCD4 0e1084e2
	mov      r4, r0                   ; 0223CCD8 0040a0e1
	bl       ScriptSub_020A5558       ; 0223CCDC 1da2f9eb
	mov      r0, #0x22                ; 0223CCE0 2200a0e3
	bl       Ov0Sub_0223DBCC          ; 0223CCE4 b80300eb
	mov      r1, r0                   ; 0223CCE8 0010a0e1
	mov      r0, r4                   ; 0223CCEC 0400a0e1
	bl       ScriptSub_020A5558       ; 0223CCF0 18a2f9eb
	mov      r0, #0x23                ; 0223CCF4 2300a0e3
	bl       Ov0Sub_0223DBCC          ; 0223CCF8 b30300eb
	mov      r1, r0                   ; 0223CCFC 0010a0e1
	mov      r0, r4                   ; 0223CD00 0400a0e1
	bl       ScriptSub_020A5558       ; 0223CD04 13a2f9eb
	mov      r0, #0x24                ; 0223CD08 2400a0e3
	bl       Ov0Sub_0223DBCC          ; 0223CD0C ae0300eb
	mov      r1, r0                   ; 0223CD10 0010a0e1
	mov      r0, r4                   ; 0223CD14 0400a0e1
	bl       ScriptSub_020A5558       ; 0223CD18 0ea2f9eb
	mov      r0, #0x1e                ; 0223CD1C 1e00a0e3
	bl       Ov0Sub_0223DBCC          ; 0223CD20 a90300eb
	mov      r1, r0                   ; 0223CD24 0010a0e1
	mov      r0, r4                   ; 0223CD28 0400a0e1
	bl       ScriptSub_020A5558       ; 0223CD2C 09a2f9eb
	mov      r1, #0                   ; 0223CD30 0010a0e3
	sub      r0, r1, #1               ; 0223CD34 010041e2
	str      r0, [sp, #8]             ; 0223CD38 08008de5
	str      r1, [sp]                 ; 0223CD3C 00108de5
	str      r1, [sp, #4]             ; 0223CD40 04108de5
	str      r1, [sp, #0x10]          ; 0223CD44 10108de5
	ldr      r2, [r5, #0x58]          ; 0223CD48 582095e5
	add      r0, r5, #0x5c            ; 0223CD4C 5c0085e2
	str      r0, [sp, #0x24]          ; 0223CD50 24008de5
	mov      r0, #3                   ; 0223CD54 0300a0e3
	str      r0, [sp, #0x18]          ; 0223CD58 18008de5
	mov      r0, #0xb                 ; 0223CD5C 0b00a0e3
	strb     r0, [sp, #0xc]           ; 0223CD60 0c00cde5
	mov      r0, #0xc                 ; 0223CD64 0c00a0e3
	str      r2, [sp, #0x14]          ; 0223CD68 14208de5
	ldr      r2, [pc, #0x40]          ; 0223CD6C 40209fe5
	strb     r0, [sp, #0xd]           ; 0223CD70 0d00cde5
	mov      r0, #0xd                 ; 0223CD74 0d00a0e3
	strb     r0, [sp, #0xe]           ; 0223CD78 0e00cde5
	mov      r0, r4                   ; 0223CD7C 0400a0e1
	str      r4, [sp, #0x2c]          ; 0223CD80 2c408de5
	str      r2, [sp, #0x28]          ; 0223CD84 28208de5
	bl       Thunk_020A55F8           ; 0223CD88 1aa2f9eb
	mov      r5, r0                   ; 0223CD8C 0050a0e1
	mov      r0, r4                   ; 0223CD90 0400a0e1
	mov      r1, #1                   ; 0223CD94 0110a0e3
	bl       ScriptSub_020A55EC       ; 0223CD98 13a2f9eb
	mov      r2, r0                   ; 0223CD9C 0020a0e1
	mov      r1, r5                   ; 0223CDA0 0510a0e1
	add      r0, sp, #0               ; 0223CDA4 00008de2
	bl       MsgWindowOpen            ; 0223CDA8 4470f9eb
	add      sp, sp, #0x4c            ; 0223CDAC 4cd08de2
	pop      {r4, r5, pc}             ; 0223CDB0 3080bde8
	.word    0x40010100          ; 0223CDB4


Ov0Sub_0223CDB8::
; Leaf function (calls nothing)
; arm at 0x0223CDB8, 0x5C bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0223CDB8 38402de9
	mov      r5, r0                   ; 0223CDBC 0050a0e1
	mov      r4, #0                   ; 0223CDC0 0040a0e3
	bl       MsgWindowIsClosed        ; 0223CDC4 6777f9eb
	cmp      r0, #0                   ; 0223CDC8 000050e3
	beq      .loc_0223CE0C            ; 0223CDCC 0e00000a
	ldr      r0, [r5, #0x5c]          ; 0223CDD0 5c0095e5
	cmp      r0, #3                   ; 0223CDD4 030050e3
	addls    pc, pc, r0, lsl #2       ; 0223CDD8 00f18f90
	b        .loc_0223CE0C            ; 0223CDDC 0a0000ea
.loc_0223CDE0:
	b        .loc_0223CDF0            ; 0223CDE0 020000ea
.loc_0223CDE4:
	b        .loc_0223CDF8            ; 0223CDE4 030000ea
.loc_0223CDE8:
	b        .loc_0223CE00            ; 0223CDE8 040000ea
.loc_0223CDEC:
	b        .loc_0223CE08            ; 0223CDEC 050000ea
.loc_0223CDF0:
	mov      r4, #1                   ; 0223CDF0 0140a0e3
	b        .loc_0223CE0C            ; 0223CDF4 040000ea
.loc_0223CDF8:
	mov      r4, #2                   ; 0223CDF8 0240a0e3
	b        .loc_0223CE0C            ; 0223CDFC 020000ea
.loc_0223CE00:
	mov      r4, #3                   ; 0223CE00 0340a0e3
	b        .loc_0223CE0C            ; 0223CE04 000000ea
.loc_0223CE08:
	mov      r4, #6                   ; 0223CE08 0640a0e3
.loc_0223CE0C:
	mov      r0, r4                   ; 0223CE0C 0400a0e1
	pop      {r3, r4, r5, pc}         ; 0223CE10 3880bde8


Ov0Sub_0223CE14::
; General logic (not yet identified)
; arm at 0x0223CE14, 0xF8 bytes
; calls: Ov0Sub_0223DBCC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0223CE14 78402de9
	sub      sp, sp, #0x4c            ; 0223CE18 4cd04de2
	mov      r5, #0x20                ; 0223CE1C 2050a0e3
	mov      r6, r0                   ; 0223CE20 0060a0e1
	mov      r1, r5                   ; 0223CE24 0510a0e1
	mov      r0, #5                   ; 0223CE28 0500a0e3
	bl       Sub_020A5494             ; 0223CE2C 98a1f9eb
	mov      r4, r0                   ; 0223CE30 0040a0e1
	mov      r0, #0x1f                ; 0223CE34 1f00a0e3
	bl       Ov0Sub_0223DBCC          ; 0223CE38 630300eb
	mov      r1, r0                   ; 0223CE3C 0010a0e1
	mov      r0, r4                   ; 0223CE40 0400a0e1
	bl       ScriptSub_020A5558       ; 0223CE44 c3a1f9eb
	mov      r0, r5                   ; 0223CE48 0500a0e1
	bl       Ov0Sub_0223DBCC          ; 0223CE4C 5e0300eb
	mov      r1, r0                   ; 0223CE50 0010a0e1
	mov      r0, r4                   ; 0223CE54 0400a0e1
	bl       ScriptSub_020A5558       ; 0223CE58 bea1f9eb
	mov      r0, #0x21                ; 0223CE5C 2100a0e3
	bl       Ov0Sub_0223DBCC          ; 0223CE60 590300eb
	mov      r1, r0                   ; 0223CE64 0010a0e1
	mov      r0, r4                   ; 0223CE68 0400a0e1
	bl       ScriptSub_020A5558       ; 0223CE6C b9a1f9eb
	mov      r0, #0x1e                ; 0223CE70 1e00a0e3
	bl       Ov0Sub_0223DBCC          ; 0223CE74 540300eb
	mov      r1, r0                   ; 0223CE78 0010a0e1
	mov      r0, r4                   ; 0223CE7C 0400a0e1
	bl       ScriptSub_020A5558       ; 0223CE80 b4a1f9eb
	mov      r1, #0                   ; 0223CE84 0010a0e3
	sub      r0, r1, #1               ; 0223CE88 010041e2
	str      r0, [sp, #8]             ; 0223CE8C 08008de5
	str      r1, [sp]                 ; 0223CE90 00108de5
	str      r1, [sp, #4]             ; 0223CE94 04108de5
	str      r1, [sp, #0x10]          ; 0223CE98 10108de5
	ldr      r2, [r6, #0x50]          ; 0223CE9C 502096e5
	add      r0, r6, #0x54            ; 0223CEA0 540086e2
	str      r0, [sp, #0x24]          ; 0223CEA4 24008de5
	mov      r0, #2                   ; 0223CEA8 0200a0e3
	str      r0, [sp, #0x18]          ; 0223CEAC 18008de5
	mov      r0, #0xb                 ; 0223CEB0 0b00a0e3
	strb     r0, [sp, #0xc]           ; 0223CEB4 0c00cde5
	mov      r0, #0xc                 ; 0223CEB8 0c00a0e3
	str      r2, [sp, #0x14]          ; 0223CEBC 14208de5
	ldr      r2, [pc, #0x40]          ; 0223CEC0 40209fe5
	strb     r0, [sp, #0xd]           ; 0223CEC4 0d00cde5
	mov      r0, #0xd                 ; 0223CEC8 0d00a0e3
	strb     r0, [sp, #0xe]           ; 0223CECC 0e00cde5
	mov      r0, r4                   ; 0223CED0 0400a0e1
	str      r4, [sp, #0x2c]          ; 0223CED4 2c408de5
	str      r2, [sp, #0x28]          ; 0223CED8 28208de5
	bl       Thunk_020A55F8           ; 0223CEDC c5a1f9eb
	mov      r5, r0                   ; 0223CEE0 0050a0e1
	mov      r0, r4                   ; 0223CEE4 0400a0e1
	mov      r1, #1                   ; 0223CEE8 0110a0e3
	bl       ScriptSub_020A55EC       ; 0223CEEC bea1f9eb
	mov      r2, r0                   ; 0223CEF0 0020a0e1
	mov      r1, r5                   ; 0223CEF4 0510a0e1
	add      r0, sp, #0               ; 0223CEF8 00008de2
	bl       MsgWindowOpen            ; 0223CEFC ef6ff9eb
	add      sp, sp, #0x4c            ; 0223CF00 4cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 0223CF04 7880bde8
	.word    0x40010080          ; 0223CF08


Ov0Sub_0223CF0C::
; Leaf function (calls nothing)
; arm at 0x0223CF0C, 0x58 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0223CF0C 38402de9
	mov      r5, r0                   ; 0223CF10 0050a0e1
	mov      r4, #0                   ; 0223CF14 0040a0e3
	bl       MsgWindowIsClosed        ; 0223CF18 1277f9eb
	cmp      r0, #0                   ; 0223CF1C 000050e3
	beq      .loc_0223CF5C            ; 0223CF20 0d00000a
	ldr      r0, [r5, #0x54]          ; 0223CF24 540095e5
	cmp      r0, #0                   ; 0223CF28 000050e3
	beq      .loc_0223CF48            ; 0223CF2C 0500000a
	cmp      r0, #1                   ; 0223CF30 010050e3
	beq      .loc_0223CF54            ; 0223CF34 0600000a
	cmp      r0, #2                   ; 0223CF38 020050e3
	streq    r4, [r5, #0x50]          ; 0223CF3C 50408505
	moveq    r4, #6                   ; 0223CF40 0640a003
	b        .loc_0223CF5C            ; 0223CF44 040000ea
.loc_0223CF48:
	str      r0, [r5, #0x50]          ; 0223CF48 500085e5
	mov      r4, #4                   ; 0223CF4C 0440a0e3
	b        .loc_0223CF5C            ; 0223CF50 010000ea
.loc_0223CF54:
	str      r0, [r5, #0x50]          ; 0223CF54 500085e5
	mov      r4, #5                   ; 0223CF58 0540a0e3
.loc_0223CF5C:
	mov      r0, r4                   ; 0223CF5C 0400a0e1
	pop      {r3, r4, r5, pc}         ; 0223CF60 3880bde8


Ov0Sub_0223CF64::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0223CF64, 0x138 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0223CF64 f0472de9
	mov      r8, r1                   ; 0223CF68 0180a0e1
	bl       SaveDataSetAddress       ; 0223CF6C 16c0f9eb
	mov      r7, #0                   ; 0223CF70 0070a0e3
	mov      r0, r7                   ; 0223CF74 0700a0e1
	bl       NewGameInit              ; 0223CF78 6dbff9eb
	bl       GetPlayerNamePtr         ; 0223CF7C c5c2f9eb
	mov      r1, r0                   ; 0223CF80 0010a0e1
	add      r0, r8, #4               ; 0223CF84 040088e2
	mov      r2, #9                   ; 0223CF88 0920a0e3
	bl       MsgExpandEscapes         ; 0223CF8C 6b9ef9eb
	mov      r4, #0x78                ; 0223CF90 7840a0e3
	add      r5, r8, #0x18            ; 0223CF94 185088e2
	mov      sl, #9                   ; 0223CF98 09a0a0e3
	mov      sb, r4                   ; 0223CF9C 0490a0e1
.loc_0223CFA0:
	mov      r0, r7                   ; 0223CFA0 0700a0e1
	bl       SaveDigimonGet           ; 0223CFA4 aec3f9eb
	mov      r6, r0                   ; 0223CFA8 0060a0e1
	mla      r0, r7, sb, r5           ; 0223CFAC 975920e0
	mov      r1, r6                   ; 0223CFB0 0610a0e1
	mov      r2, r4                   ; 0223CFB4 0420a0e1
	bl       MiCpuCopy8               ; 0223CFB8 502cf7eb
	ldr      r0, [r6, #0x24]          ; 0223CFBC 240096e5
	tst      r0, #0x200               ; 0223CFC0 020c10e3
	beq      .loc_0223CFE8            ; 0223CFC4 0700000a
	ldrsh    r0, [r6, #0xc]           ; 0223CFC8 fc00d6e1
	bl       SpeciesGetInfo           ; 0223CFCC 01bef9eb
	ldr      r0, [r0, #4]             ; 0223CFD0 040090e5
	ldrsh    r0, [r0, #0xe]           ; 0223CFD4 fe00d0e1
	bl       MsgGetStringBank7        ; 0223CFD8 2525fbeb
	mov      r2, sl                   ; 0223CFDC 0a20a0e1
	add      r1, r6, #0xe             ; 0223CFE0 0e1086e2
	bl       MsgExpandEscapes         ; 0223CFE4 559ef9eb
.loc_0223CFE8:
	add      r7, r7, #1               ; 0223CFE8 017087e2
	cmp      r7, #0x28                ; 0223CFEC 280057e3
	blt      .loc_0223CFA0            ; 0223CFF0 eaffffba
	add      r4, r8, #0x1000          ; 0223CFF4 014a88e2
	ldr      r0, [r4, #0x2d8]         ; 0223CFF8 d80294e5
	mov      r5, #0                   ; 0223CFFC 0050a0e3
	cmp      r0, #0                   ; 0223D000 000050e3
	ble      .loc_0223D01C            ; 0223D004 040000da
.loc_0223D008:
	bl       FarmCreate               ; 0223D008 0bc6f9eb
	ldr      r0, [r4, #0x2d8]         ; 0223D00C d80294e5
	add      r5, r5, #1               ; 0223D010 015085e2
	cmp      r5, r0                   ; 0223D014 000055e1
	blt      .loc_0223D008            ; 0223D018 faffffba
.loc_0223D01C:
	cmp      r0, #0                   ; 0223D01C 000050e3
	mov      sb, #0                   ; 0223D020 0090a0e3
	ble      .loc_0223D090            ; 0223D024 190000da
	add      r0, r8, #0x2dc           ; 0223D028 b70f88e2
	mov      r6, #0xd0                ; 0223D02C d060a0e3
	add      r7, r0, #0x1000          ; 0223D030 017a80e2
	add      sl, r8, #0x1000          ; 0223D034 01aa88e2
	mov      r5, #9                   ; 0223D038 0950a0e3
	mov      r4, r6                   ; 0223D03C 0640a0e1
.loc_0223D040:
	mov      r0, sb                   ; 0223D040 0900a0e1
	bl       Sub_020AE8B8             ; 0223D044 1bc6f9eb
	mov      r8, r0                   ; 0223D048 0080a0e1
	mla      r0, sb, r4, r7           ; 0223D04C 997420e0
	mov      r1, r8                   ; 0223D050 0810a0e1
	mov      r2, r6                   ; 0223D054 0620a0e1
	bl       MiCpuCopy8               ; 0223D058 282cf7eb
	ldr      r0, [r8]                 ; 0223D05C 000098e5
	tst      r0, #2                   ; 0223D060 020010e3
	beq      .loc_0223D080            ; 0223D064 0500000a
	add      r0, sb, #0x6e            ; 0223D068 6e0089e2
	add      r0, r0, #0x1000          ; 0223D06C 010a80e2
	bl       Format_021064D8          ; 0223D070 1825fbeb
	mov      r2, r5                   ; 0223D074 0520a0e1
	add      r1, r8, #4               ; 0223D078 041088e2
	bl       MsgExpandEscapes         ; 0223D07C 2f9ef9eb
.loc_0223D080:
	ldr      r0, [sl, #0x2d8]         ; 0223D080 d8029ae5
	add      sb, sb, #1               ; 0223D084 019089e2
	cmp      sb, r0                   ; 0223D088 000059e1
	blt      .loc_0223D040            ; 0223D08C ebffffba
.loc_0223D090:
	mov      r0, #0                   ; 0223D090 0000a0e3
	bl       SaveDataSetAddress       ; 0223D094 ccbff9eb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0223D098 f087bde8


Ov0Sub_0223D09C::
; General logic (not yet identified)
; arm at 0x0223D09C, 0x24 bytes
; calls: Sub_022437C8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0223D09C 10402de9
	mov      r4, r0                   ; 0223D0A0 0040a0e1
	ldr      r0, [r4, #0x64]          ; 0223D0A4 640094e5
	bl       SaveDataSetAddress       ; 0223D0A8 c7bff9eb
	ldr      r0, [r4, #0x30]          ; 0223D0AC 300094e5
	add      r2, r4, #0x34            ; 0223D0B0 342084e2
	mov      r1, #1                   ; 0223D0B4 0110a0e3
	bl       Sub_022437C8             ; 0223D0B8 c21900eb
	pop      {r4, pc}                 ; 0223D0BC 1080bde8


Sub_0223D0C0::
; Leaf function (calls nothing)
; arm at 0x0223D0C0, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0223D0C0 10009fe5
	ldr      r0, [r0, #4]             ; 0223D0C4 040090e5
	cmp      r0, #0                   ; 0223D0C8 000050e3
	moveq    r0, #1                   ; 0223D0CC 0100a003
	movne    r0, #0                   ; 0223D0D0 0000a013
	bx       lr                       ; 0223D0D4 1eff2fe1
	.word    0x02263920          ; 0223D0D8


Sub_0223D0DC::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0223D0DC, 0xD8 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0223D0DC f8432de9
	ldr      r0, [pc, #0xc4]          ; 0223D0E0 c4009fe5
	ldr      r1, [pc, #0xc4]          ; 0223D0E4 c4109fe5
	ldr      r0, [r0]                 ; 0223D0E8 000090e5
	mov      r2, #4                   ; 0223D0EC 0420a0e3
	bl       HeapAlloc                ; 0223D0F0 75adf7eb
	movs     r7, r0                   ; 0223D0F4 0070b0e1
	beq      .loc_0223D100            ; 0223D0F8 0000000a
	bl       AllocCountInc            ; 0223D0FC 05f4f8eb
.loc_0223D100:
	mov      r6, #0                   ; 0223D100 0060a0e3
	str      r6, [r7]                 ; 0223D104 006087e5
	bl       GetPlayerNamePtr         ; 0223D108 62c2f9eb
	add      r1, r7, #4               ; 0223D10C 041087e2
	mov      r2, #9                   ; 0223D110 0920a0e3
	bl       MsgExpandEscapes         ; 0223D114 099ef9eb
	mov      r4, #0x78                ; 0223D118 7840a0e3
	add      r5, r7, #0x18            ; 0223D11C 185087e2
	mov      r8, r4                   ; 0223D120 0480a0e1
.loc_0223D124:
	mov      r0, r6                   ; 0223D124 0600a0e1
	bl       SaveDigimonGet           ; 0223D128 4dc3f9eb
	mul      sb, r6, r8               ; 0223D12C 960809e0
	mov      r2, r4                   ; 0223D130 0420a0e1
	add      r1, r5, sb               ; 0223D134 091085e0
	bl       MiCpuCopy8               ; 0223D138 f02bf7eb
	add      r1, r7, sb               ; 0223D13C 091087e0
	ldr      r0, [r1, #0x3c]          ; 0223D140 3c0091e5
	add      r6, r6, #1               ; 0223D144 016086e2
	orr      r0, r0, #0x400           ; 0223D148 010b80e3
	str      r0, [r1, #0x3c]          ; 0223D14C 3c0081e5
	cmp      r6, #0x28                ; 0223D150 280056e3
	blt      .loc_0223D124            ; 0223D154 f2ffffba
	bl       FarmGetCount             ; 0223D158 afc5f9eb
	add      r6, r7, #0x1000          ; 0223D15C 016a87e2
	str      r0, [r6, #0x2d8]         ; 0223D160 d80286e5
	cmp      r0, #0                   ; 0223D164 000050e3
	mov      r4, #0                   ; 0223D168 0040a0e3
	ble      .loc_0223D1A4            ; 0223D16C 0c0000da
	add      r0, r7, #0x2dc           ; 0223D170 b70f87e2
	mov      r8, #0xd0                ; 0223D174 d080a0e3
	add      sb, r0, #0x1000          ; 0223D178 019a80e2
	mov      r5, r8                   ; 0223D17C 0850a0e1
.loc_0223D180:
	mov      r0, r4                   ; 0223D180 0400a0e1
	bl       Sub_020AE8B8             ; 0223D184 cbc5f9eb
	mla      r1, r4, r5, sb           ; 0223D188 949521e0
	mov      r2, r8                   ; 0223D18C 0820a0e1
	bl       MiCpuCopy8               ; 0223D190 da2bf7eb
	ldr      r0, [r6, #0x2d8]         ; 0223D194 d80296e5
	add      r4, r4, #1               ; 0223D198 014084e2
	cmp      r4, r0                   ; 0223D19C 000054e1
	blt      .loc_0223D180            ; 0223D1A0 f6ffffba
.loc_0223D1A4:
	mov      r0, r7                   ; 0223D1A4 0700a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0223D1A8 f883bde8
	.word    0x02173614          ; 0223D1AC
	.word    0x0000161C          ; 0223D1B0


Sub_0223D1B4::
; Leaf function (calls nothing)
; arm at 0x0223D1B4, 0x28 bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0223D1B4 10402de9
	movs     r4, r0                   ; 0223D1B8 0040b0e1
	beq      .loc_0223D1C4            ; 0223D1BC 0000000a
	bl       AllocCountDec            ; 0223D1C0 daf3f8eb
.loc_0223D1C4:
	ldr      r0, [pc, #0xc]           ; 0223D1C4 0c009fe5
	mov      r1, r4                   ; 0223D1C8 0410a0e1
	ldr      r0, [r0]                 ; 0223D1CC 000090e5
	bl       HeapFree                 ; 0223D1D0 49adf7eb
	pop      {r4, pc}                 ; 0223D1D4 1080bde8
	.word    0x02173614          ; 0223D1D8


Sub_0223D1DC::
; Leaf function (calls nothing)
; arm at 0x0223D1DC, 0x18 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0223D1DC 0c009fe5
	ldr      r0, [r0, #4]             ; 0223D1E0 040090e5
	ldr      r0, [r0, #0x38]          ; 0223D1E4 380090e5
	add      r0, r0, #0xe             ; 0223D1E8 0e0080e2
	bx       lr                       ; 0223D1EC 1eff2fe1
	.word    0x02263920          ; 0223D1F0


Ov0Sub_0223D1F4::
; Uses multiply instructions
; Contains a loop
; arm at 0x0223D1F4, 0x1C8 bytes
; calls: Ov0Sub_0223D424, Sub_0223D6F8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0223D1F4 f0472de9
	sub      sp, sp, #0xd8            ; 0223D1F8 d8d04de2
	ldr      r6, [pc, #0x1b0]         ; 0223D1FC b0619fe5
	mov      sl, r0                   ; 0223D200 00a0a0e1
	mov      sb, r1                   ; 0223D204 0190a0e1
	mov      r8, #0                   ; 0223D208 0080a0e3
	add      r5, sp, #0x6c            ; 0223D20C 6c508de2
.loc_0223D210:
	lsl      r1, r8, #1               ; 0223D210 8810a0e1
	mov      r0, r8                   ; 0223D214 0800a0e1
	strh     r6, [r5, r1]             ; 0223D218 b16085e1
	bl       SpeciesGetInfo           ; 0223D21C 6dbdf9eb
	mov      r7, r0                   ; 0223D220 0070a0e1
	ldr      r0, [r7]                 ; 0223D224 000097e5
	mov      r1, sl                   ; 0223D228 0a10a0e1
	ldr      r4, [r0, #0x34]          ; 0223D22C 344090e5
	ldrsb    r0, [r4, #0xa]           ; 0223D230 da00d4e1
	bl       Ov0Sub_0223D424          ; 0223D234 7a0000eb
	cmp      r0, #1                   ; 0223D238 010050e3
	bne      .loc_0223D294            ; 0223D23C 1400001a
	ldrsb    r0, [r4, #0xb]           ; 0223D240 db00d4e1
	ldrsh    r1, [r4, #0xc]           ; 0223D244 fc10d4e1
	mov      r2, sl                   ; 0223D248 0a20a0e1
	bl       Sub_0223D6F8             ; 0223D24C 290100eb
	cmp      r0, #1                   ; 0223D250 010050e3
	bne      .loc_0223D294            ; 0223D254 0e00001a
	ldrsb    r0, [r4, #0xe]           ; 0223D258 de00d4e1
	mov      r1, sb                   ; 0223D25C 0910a0e1
	bl       Ov0Sub_0223D424          ; 0223D260 6f0000eb
	cmp      r0, #1                   ; 0223D264 010050e3
	bne      .loc_0223D294            ; 0223D268 0900001a
	ldrsb    r0, [r4, #0xf]           ; 0223D26C df00d4e1
	ldrsh    r1, [r4, #0x10]          ; 0223D270 f011d4e1
	mov      r2, sb                   ; 0223D274 0920a0e1
	bl       Sub_0223D6F8             ; 0223D278 1e0100eb
	cmp      r0, #1                   ; 0223D27C 010050e3
	ldreq    r1, [r7]                 ; 0223D280 00109705
	lsleq    r0, r8, #1               ; 0223D284 8800a001
	ldreq    r1, [r1, #0x34]          ; 0223D288 34109105
	ldrheq   r1, [r1]                 ; 0223D28C b010d101
	strheq   r1, [r5, r0]             ; 0223D290 b0108501
.loc_0223D294:
	ldrsb    r0, [r4, #0xa]           ; 0223D294 da00d4e1
	mov      r1, sb                   ; 0223D298 0910a0e1
	bl       Ov0Sub_0223D424          ; 0223D29C 600000eb
	cmp      r0, #1                   ; 0223D2A0 010050e3
	bne      .loc_0223D2FC            ; 0223D2A4 1400001a
	ldrsb    r0, [r4, #0xb]           ; 0223D2A8 db00d4e1
	ldrsh    r1, [r4, #0xc]           ; 0223D2AC fc10d4e1
	mov      r2, sb                   ; 0223D2B0 0920a0e1
	bl       Sub_0223D6F8             ; 0223D2B4 0f0100eb
	cmp      r0, #1                   ; 0223D2B8 010050e3
	bne      .loc_0223D2FC            ; 0223D2BC 0e00001a
	ldrsb    r0, [r4, #0xe]           ; 0223D2C0 de00d4e1
	mov      r1, sl                   ; 0223D2C4 0a10a0e1
	bl       Ov0Sub_0223D424          ; 0223D2C8 550000eb
	cmp      r0, #1                   ; 0223D2CC 010050e3
	bne      .loc_0223D2FC            ; 0223D2D0 0900001a
	ldrsb    r0, [r4, #0xf]           ; 0223D2D4 df00d4e1
	ldrsh    r1, [r4, #0x10]          ; 0223D2D8 f011d4e1
	mov      r2, sl                   ; 0223D2DC 0a20a0e1
	bl       Sub_0223D6F8             ; 0223D2E0 040100eb
	cmp      r0, #1                   ; 0223D2E4 010050e3
	ldreq    r1, [r7]                 ; 0223D2E8 00109705
	lsleq    r0, r8, #1               ; 0223D2EC 8800a001
	ldreq    r1, [r1, #0x34]          ; 0223D2F0 34109105
	ldrheq   r1, [r1]                 ; 0223D2F4 b010d101
	strheq   r1, [r5, r0]             ; 0223D2F8 b0108501
.loc_0223D2FC:
	add      r8, r8, #1               ; 0223D2FC 018088e2
	cmp      r8, #0x35                ; 0223D300 350058e3
	ble      .loc_0223D210            ; 0223D304 c1ffffda
	ldr      r3, [pc, #0xa4]          ; 0223D308 a4309fe5
	mov      r2, #0                   ; 0223D30C 0020a0e3
	add      r1, sp, #0x6c            ; 0223D310 6c108de2
.loc_0223D314:
	lsl      r0, r2, #1               ; 0223D314 8200a0e1
	ldrh     r0, [r1, r0]             ; 0223D318 b00091e1
	add      r2, r2, #1               ; 0223D31C 012082e2
	cmp      r0, r3                   ; 0223D320 030050e1
	movlo    r3, r0                   ; 0223D324 0030a031
	cmp      r2, #0x36                ; 0223D328 360052e3
	blt      .loc_0223D314            ; 0223D32C f8ffffba
	mov      r4, #0                   ; 0223D330 0040a0e3
	mov      r5, r4                   ; 0223D334 0450a0e1
	add      r0, sp, #0               ; 0223D338 00008de2
	add      r2, sp, #0x6c            ; 0223D33C 6c208de2
.loc_0223D340:
	lsl      r1, r5, #1               ; 0223D340 8510a0e1
	ldrh     r1, [r2, r1]             ; 0223D344 b11092e1
	cmp      r3, r1                   ; 0223D348 010053e1
	lsleq    r1, r4, #1               ; 0223D34C 8410a001
	strheq   r5, [r0, r1]             ; 0223D350 b1508001
	add      r5, r5, #1               ; 0223D354 015085e2
	addeq    r4, r4, #1               ; 0223D358 01408402
	cmp      r5, #0x36                ; 0223D35C 360055e3
	blt      .loc_0223D340            ; 0223D360 f6ffffba
	mov      r0, #0x64                ; 0223D364 6400a0e3
	mul      r0, r4, r0               ; 0223D368 940000e0
	lsl      r0, r0, #0x10            ; 0223D36C 0008a0e1
	lsr      r0, r0, #0x10            ; 0223D370 2008a0e1
	bl       RandRange                ; 0223D374 9eeff8eb
	ldr      r2, [pc, #0x38]          ; 0223D378 38209fe5
	lsr      r1, r0, #0x1f            ; 0223D37C a01fa0e1
	smull    r0, r3, r2, r0           ; 0223D380 9200c3e0
	add      r3, r1, r3, asr #5       ; 0223D384 c33281e0
	add      r0, sp, #0               ; 0223D388 00008de2
	lsl      r1, r3, #1               ; 0223D38C 8310a0e1
	ldrsh    r0, [r0, r1]             ; 0223D390 f10090e1
	cmp      r0, #0                   ; 0223D394 000050e3
	blt      .loc_0223D3A8            ; 0223D398 020000ba
	cmp      r0, #0x35                ; 0223D39C 350050e3
	addle    sp, sp, #0xd8            ; 0223D3A0 d8d08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, pc} ; 0223D3A4 f087bdd8
.loc_0223D3A8:
	mov      r0, #0                   ; 0223D3A8 0000a0e3
	add      sp, sp, #0xd8            ; 0223D3AC d8d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0223D3B0 f087bde8
	.word    0x0000EA60          ; 0223D3B4
	.word    0x51EB851F          ; 0223D3B8


Ov0Sub_0223D3BC::
; General logic (not yet identified)
; arm at 0x0223D3BC, 0x68 bytes
; calls: Ov0Sub_0223D9AC, Ov0Sub_0223DA28
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0223D3BC f8402de9
	mov      r6, r1                   ; 0223D3C0 0160a0e1
	mov      r7, r0                   ; 0223D3C4 0070a0e1
	mov      r1, #0x64                ; 0223D3C8 6410a0e3
	mov      r5, r2                   ; 0223D3CC 0250a0e1
	mov      r4, r3                   ; 0223D3D0 0340a0e1
	bl       Sub_020AE72C             ; 0223D3D4 d4c4f9eb
	mov      r0, r7                   ; 0223D3D8 0700a0e1
	bl       DexGetScanRate           ; 0223D3DC c9c4f9eb
	mov      r1, r0                   ; 0223D3E0 0010a0e1
	mov      r0, r7                   ; 0223D3E4 0700a0e1
	mov      r2, #1                   ; 0223D3E8 0120a0e3
	bl       PartyCreateDigimon       ; 0223D3EC c5c2f9eb
	bl       DigimonFindByUid         ; 0223D3F0 adc2f9eb
	mov      r2, r4                   ; 0223D3F4 0420a0e1
	mov      r4, r0                   ; 0223D3F8 0040a0e1
	strh     r6, [r4, #0x6a]          ; 0223D3FC ba66c4e1
	ldr      r3, [r4, #0x24]          ; 0223D400 243094e5
	mov      r1, r5                   ; 0223D404 0510a0e1
	orr      r3, r3, #1               ; 0223D408 013083e3
	str      r3, [r4, #0x24]          ; 0223D40C 243084e5
	bl       Ov0Sub_0223D9AC          ; 0223D410 650100eb
	mov      r0, r4                   ; 0223D414 0400a0e1
	bl       Ov0Sub_0223DA28          ; 0223D418 820100eb
	ldm      r4, {r0, r1}             ; 0223D41C 030094e8
	pop      {r3, r4, r5, r6, r7, pc} ; 0223D420 f880bde8


Ov0Sub_0223D424::
; Leaf function (calls nothing)
; arm at 0x0223D424, 0x2D4 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0223D424 70402de9
	movs     r5, r1                   ; 0223D428 0150b0e1
	mov      r6, r0                   ; 0223D42C 0060a0e1
	mov      r4, #0                   ; 0223D430 0040a0e3
	moveq    r0, r4                   ; 0223D434 0400a001
	popeq    {r4, r5, r6, pc}         ; 0223D438 7080bd08
	ldrsh    r0, [r5, #0xc]           ; 0223D43C fc00d5e1
	bl       SpeciesGetInfo           ; 0223D440 e4bcf9eb
	add      r1, r6, #1               ; 0223D444 011086e2
	cmp      r1, #0x26                ; 0223D448 260051e3
	addls    pc, pc, r1, lsl #2       ; 0223D44C 01f18f90
	b        .loc_0223D6D0            ; 0223D450 9e0000ea
.loc_0223D454:
	b        .loc_0223D4F0            ; 0223D454 250000ea
.loc_0223D458:
	b        .loc_0223D4F8            ; 0223D458 260000ea
.loc_0223D45C:
	b        .loc_0223D504            ; 0223D45C 280000ea
.loc_0223D460:
	b        .loc_0223D510            ; 0223D460 2a0000ea
.loc_0223D464:
	b        .loc_0223D51C            ; 0223D464 2c0000ea
.loc_0223D468:
	b        .loc_0223D528            ; 0223D468 2e0000ea
.loc_0223D46C:
	b        .loc_0223D534            ; 0223D46C 300000ea
.loc_0223D470:
	b        .loc_0223D540            ; 0223D470 320000ea
.loc_0223D474:
	b        .loc_0223D550            ; 0223D474 350000ea
.loc_0223D478:
	b        .loc_0223D560            ; 0223D478 380000ea
.loc_0223D47C:
	b        .loc_0223D570            ; 0223D47C 3b0000ea
.loc_0223D480:
	b        .loc_0223D57C            ; 0223D480 3d0000ea
.loc_0223D484:
	b        .loc_0223D588            ; 0223D484 3f0000ea
.loc_0223D488:
	b        .loc_0223D594            ; 0223D488 410000ea
.loc_0223D48C:
	b        .loc_0223D5A0            ; 0223D48C 430000ea
.loc_0223D490:
	b        .loc_0223D5AC            ; 0223D490 450000ea
.loc_0223D494:
	b        .loc_0223D5B8            ; 0223D494 470000ea
.loc_0223D498:
	b        .loc_0223D5C4            ; 0223D498 490000ea
.loc_0223D49C:
	b        .loc_0223D5D0            ; 0223D49C 4b0000ea
.loc_0223D4A0:
	b        .loc_0223D5DC            ; 0223D4A0 4d0000ea
.loc_0223D4A4:
	b        .loc_0223D5E8            ; 0223D4A4 4f0000ea
.loc_0223D4A8:
	b        .loc_0223D5F4            ; 0223D4A8 510000ea
.loc_0223D4AC:
	b        .loc_0223D600            ; 0223D4AC 530000ea
.loc_0223D4B0:
	b        .loc_0223D60C            ; 0223D4B0 550000ea
.loc_0223D4B4:
	b        .loc_0223D618            ; 0223D4B4 570000ea
.loc_0223D4B8:
	b        .loc_0223D624            ; 0223D4B8 590000ea
.loc_0223D4BC:
	b        .loc_0223D630            ; 0223D4BC 5b0000ea
.loc_0223D4C0:
	b        .loc_0223D63C            ; 0223D4C0 5d0000ea
.loc_0223D4C4:
	b        .loc_0223D648            ; 0223D4C4 5f0000ea
.loc_0223D4C8:
	b        .loc_0223D654            ; 0223D4C8 610000ea
.loc_0223D4CC:
	b        .loc_0223D660            ; 0223D4CC 630000ea
.loc_0223D4D0:
	b        .loc_0223D66C            ; 0223D4D0 650000ea
.loc_0223D4D4:
	b        .loc_0223D678            ; 0223D4D4 670000ea
.loc_0223D4D8:
	b        .loc_0223D684            ; 0223D4D8 690000ea
.loc_0223D4DC:
	b        .loc_0223D690            ; 0223D4DC 6b0000ea
.loc_0223D4E0:
	b        .loc_0223D69C            ; 0223D4E0 6d0000ea
.loc_0223D4E4:
	b        .loc_0223D6A8            ; 0223D4E4 6f0000ea
.loc_0223D4E8:
	b        .loc_0223D6B4            ; 0223D4E8 710000ea
.loc_0223D4EC:
	b        .loc_0223D6C0            ; 0223D4EC 730000ea
.loc_0223D4F0:
	mov      r4, #1                   ; 0223D4F0 0140a0e3
	b        .loc_0223D6D0            ; 0223D4F4 750000ea
.loc_0223D4F8:
	ldr      r0, [r0]                 ; 0223D4F8 000090e5
	ldrsb    r0, [r0, #3]             ; 0223D4FC d300d0e1
	b        .loc_0223D574            ; 0223D500 1b0000ea
.loc_0223D504:
	ldr      r0, [r0]                 ; 0223D504 000090e5
	ldrsb    r0, [r0, #3]             ; 0223D508 d300d0e1
	b        .loc_0223D580            ; 0223D50C 1b0000ea
.loc_0223D510:
	ldr      r0, [r0]                 ; 0223D510 000090e5
	ldrsb    r0, [r0, #3]             ; 0223D514 d300d0e1
	b        .loc_0223D58C            ; 0223D518 1b0000ea
.loc_0223D51C:
	ldr      r0, [r0]                 ; 0223D51C 000090e5
	ldrsb    r0, [r0, #3]             ; 0223D520 d300d0e1
	b        .loc_0223D598            ; 0223D524 1b0000ea
.loc_0223D528:
	ldr      r0, [r0]                 ; 0223D528 000090e5
	ldrsb    r0, [r0, #3]             ; 0223D52C d300d0e1
	b        .loc_0223D5A4            ; 0223D530 1b0000ea
.loc_0223D534:
	ldr      r0, [r0]                 ; 0223D534 000090e5
	ldrsb    r0, [r0, #3]             ; 0223D538 d300d0e1
	b        .loc_0223D5B0            ; 0223D53C 1b0000ea
.loc_0223D540:
	ldr      r0, [r0]                 ; 0223D540 000090e5
	ldrsb    r0, [r0, #3]             ; 0223D544 d300d0e1
	cmp      r0, #6                   ; 0223D548 060050e3
	b        .loc_0223D698            ; 0223D54C 510000ea
.loc_0223D550:
	ldr      r0, [r0]                 ; 0223D550 000090e5
	ldrsb    r0, [r0, #3]             ; 0223D554 d300d0e1
	cmp      r0, #7                   ; 0223D558 070050e3
	b        .loc_0223D698            ; 0223D55C 4d0000ea
.loc_0223D560:
	ldr      r0, [r0]                 ; 0223D560 000090e5
	ldrsb    r0, [r0, #3]             ; 0223D564 d300d0e1
	cmp      r0, #8                   ; 0223D568 080050e3
	b        .loc_0223D698            ; 0223D56C 490000ea
.loc_0223D570:
	ldrsb    r0, [r5, #0x20]          ; 0223D570 d002d5e1
.loc_0223D574:
	cmp      r0, #0                   ; 0223D574 000050e3
	b        .loc_0223D6CC            ; 0223D578 530000ea
.loc_0223D57C:
	ldrsb    r0, [r5, #0x20]          ; 0223D57C d002d5e1
.loc_0223D580:
	cmp      r0, #1                   ; 0223D580 010050e3
	b        .loc_0223D6CC            ; 0223D584 500000ea
.loc_0223D588:
	ldrsb    r0, [r5, #0x20]          ; 0223D588 d002d5e1
.loc_0223D58C:
	cmp      r0, #2                   ; 0223D58C 020050e3
	b        .loc_0223D6CC            ; 0223D590 4d0000ea
.loc_0223D594:
	ldrsb    r0, [r5, #0x20]          ; 0223D594 d002d5e1
.loc_0223D598:
	cmp      r0, #3                   ; 0223D598 030050e3
	b        .loc_0223D6CC            ; 0223D59C 4a0000ea
.loc_0223D5A0:
	ldrsb    r0, [r5, #0x20]          ; 0223D5A0 d002d5e1
.loc_0223D5A4:
	cmp      r0, #4                   ; 0223D5A4 040050e3
	b        .loc_0223D6CC            ; 0223D5A8 470000ea
.loc_0223D5AC:
	ldrsb    r0, [r5, #0x20]          ; 0223D5AC d002d5e1
.loc_0223D5B0:
	cmp      r0, #5                   ; 0223D5B0 050050e3
	b        .loc_0223D6CC            ; 0223D5B4 440000ea
.loc_0223D5B8:
	ldrsh    r0, [r5, #0xc]           ; 0223D5B8 fc00d5e1
	cmp      r0, #0x87                ; 0223D5BC 870050e3
	b        .loc_0223D698            ; 0223D5C0 340000ea
.loc_0223D5C4:
	ldrsh    r0, [r5, #0xc]           ; 0223D5C4 fc00d5e1
	cmp      r0, #0x88                ; 0223D5C8 880050e3
	b        .loc_0223D698            ; 0223D5CC 310000ea
.loc_0223D5D0:
	ldrsh    r0, [r5, #0xc]           ; 0223D5D0 fc00d5e1
	cmp      r0, #0xb1                ; 0223D5D4 b10050e3
	b        .loc_0223D698            ; 0223D5D8 2e0000ea
.loc_0223D5DC:
	ldrsh    r0, [r5, #0xc]           ; 0223D5DC fc00d5e1
	cmp      r0, #0xb5                ; 0223D5E0 b50050e3
	b        .loc_0223D698            ; 0223D5E4 2b0000ea
.loc_0223D5E8:
	ldrsh    r0, [r5, #0xc]           ; 0223D5E8 fc00d5e1
	cmp      r0, #0xb9                ; 0223D5EC b90050e3
	b        .loc_0223D698            ; 0223D5F0 280000ea
.loc_0223D5F4:
	ldrsh    r0, [r5, #0xc]           ; 0223D5F4 fc00d5e1
	cmp      r0, #0xbf                ; 0223D5F8 bf0050e3
	b        .loc_0223D698            ; 0223D5FC 250000ea
.loc_0223D600:
	ldrsh    r0, [r5, #0xc]           ; 0223D600 fc00d5e1
	cmp      r0, #0xc0                ; 0223D604 c00050e3
	b        .loc_0223D698            ; 0223D608 220000ea
.loc_0223D60C:
	ldrsh    r0, [r5, #0xc]           ; 0223D60C fc00d5e1
	cmp      r0, #0xc2                ; 0223D610 c20050e3
	b        .loc_0223D698            ; 0223D614 1f0000ea
.loc_0223D618:
	ldrsh    r0, [r5, #0xc]           ; 0223D618 fc00d5e1
	cmp      r0, #0xc4                ; 0223D61C c40050e3
	b        .loc_0223D698            ; 0223D620 1c0000ea
.loc_0223D624:
	ldrsh    r0, [r5, #0xc]           ; 0223D624 fc00d5e1
	cmp      r0, #0xc5                ; 0223D628 c50050e3
	b        .loc_0223D698            ; 0223D62C 190000ea
.loc_0223D630:
	ldrsh    r0, [r5, #0xc]           ; 0223D630 fc00d5e1
	cmp      r0, #0xc7                ; 0223D634 c70050e3
	b        .loc_0223D698            ; 0223D638 160000ea
.loc_0223D63C:
	ldrsh    r0, [r5, #0xc]           ; 0223D63C fc00d5e1
	cmp      r0, #0xc9                ; 0223D640 c90050e3
	b        .loc_0223D698            ; 0223D644 130000ea
.loc_0223D648:
	ldrsh    r0, [r5, #0xc]           ; 0223D648 fc00d5e1
	cmp      r0, #0xcc                ; 0223D64C cc0050e3
	b        .loc_0223D698            ; 0223D650 100000ea
.loc_0223D654:
	ldrsh    r0, [r5, #0xc]           ; 0223D654 fc00d5e1
	cmp      r0, #0xfc                ; 0223D658 fc0050e3
	b        .loc_0223D698            ; 0223D65C 0d0000ea
.loc_0223D660:
	ldrsh    r1, [r5, #0xc]           ; 0223D660 fc10d5e1
	ldr      r0, [pc, #0x6c]          ; 0223D664 6c009fe5
	b        .loc_0223D6C8            ; 0223D668 160000ea
.loc_0223D66C:
	ldrsh    r1, [r5, #0xc]           ; 0223D66C fc10d5e1
	ldr      r0, [pc, #0x64]          ; 0223D670 64009fe5
	b        .loc_0223D6C8            ; 0223D674 130000ea
.loc_0223D678:
	ldrsh    r1, [r5, #0xc]           ; 0223D678 fc10d5e1
	ldr      r0, [pc, #0x5c]          ; 0223D67C 5c009fe5
	b        .loc_0223D6C8            ; 0223D680 100000ea
.loc_0223D684:
	ldrsh    r1, [r5, #0xc]           ; 0223D684 fc10d5e1
	ldr      r0, [pc, #0x54]          ; 0223D688 54009fe5
	b        .loc_0223D6C8            ; 0223D68C 0d0000ea
.loc_0223D690:
	ldrsh    r0, [r5, #0xc]           ; 0223D690 fc00d5e1
	cmp      r0, #0x13c               ; 0223D694 4f0f50e3
.loc_0223D698:
	b        .loc_0223D6CC            ; 0223D698 0b0000ea
.loc_0223D69C:
	ldrsh    r1, [r5, #0xc]           ; 0223D69C fc10d5e1
	ldr      r0, [pc, #0x40]          ; 0223D6A0 40009fe5
	b        .loc_0223D6C8            ; 0223D6A4 070000ea
.loc_0223D6A8:
	ldrsh    r1, [r5, #0xc]           ; 0223D6A8 fc10d5e1
	ldr      r0, [pc, #0x38]          ; 0223D6AC 38009fe5
	b        .loc_0223D6C8            ; 0223D6B0 040000ea
.loc_0223D6B4:
	ldrsh    r1, [r5, #0xc]           ; 0223D6B4 fc10d5e1
	ldr      r0, [pc, #0x30]          ; 0223D6B8 30009fe5
	b        .loc_0223D6C8            ; 0223D6BC 010000ea
.loc_0223D6C0:
	ldrsh    r1, [r5, #0xc]           ; 0223D6C0 fc10d5e1
	ldr      r0, [pc, #0x28]          ; 0223D6C4 28009fe5
.loc_0223D6C8:
	cmp      r1, r0                   ; 0223D6C8 000051e1
.loc_0223D6CC:
	moveq    r4, #1                   ; 0223D6CC 0140a003
.loc_0223D6D0:
	mov      r0, r4                   ; 0223D6D0 0400a0e1
	pop      {r4, r5, r6, pc}         ; 0223D6D4 7080bde8
	.word    0x0000010D          ; 0223D6D8
	.word    0x0000011B          ; 0223D6DC
	.word    0x00000139          ; 0223D6E0
	.word    0x0000013B          ; 0223D6E4
	.word    0x00000151          ; 0223D6E8
	.word    0x00000152          ; 0223D6EC
	.word    0x00000157          ; 0223D6F0
	.word    0x0000016F          ; 0223D6F4


Sub_0223D6F8::
; Leaf function (calls nothing)
; arm at 0x0223D6F8, 0xA4 bytes
; called from 2 known site(s)
	.arm
	mov      r3, #0                   ; 0223D6F8 0030a0e3
	cmp      r2, #0                   ; 0223D6FC 000052e3
	moveq    r0, r3                   ; 0223D700 0300a001
	bxeq     lr                       ; 0223D704 1eff2f01
	add      r0, r0, #1               ; 0223D708 010080e2
	cmp      r0, #9                   ; 0223D70C 090050e3
	addls    pc, pc, r0, lsl #2       ; 0223D710 00f18f90
	b        .loc_0223D794            ; 0223D714 1e0000ea
.loc_0223D718:
	b        .loc_0223D740            ; 0223D718 080000ea
.loc_0223D71C:
	b        .loc_0223D748            ; 0223D71C 090000ea
.loc_0223D720:
	b        .loc_0223D750            ; 0223D720 0a0000ea
.loc_0223D724:
	b        .loc_0223D758            ; 0223D724 0b0000ea
.loc_0223D728:
	b        .loc_0223D760            ; 0223D728 0c0000ea
.loc_0223D72C:
	b        .loc_0223D768            ; 0223D72C 0d0000ea
.loc_0223D730:
	b        .loc_0223D770            ; 0223D730 0e0000ea
.loc_0223D734:
	b        .loc_0223D778            ; 0223D734 0f0000ea
.loc_0223D738:
	b        .loc_0223D780            ; 0223D738 100000ea
.loc_0223D73C:
	b        .loc_0223D788            ; 0223D73C 110000ea
.loc_0223D740:
	mov      r3, #1                   ; 0223D740 0130a0e3
	b        .loc_0223D794            ; 0223D744 120000ea
.loc_0223D748:
	ldrsb    r0, [r2, #0x3c]          ; 0223D748 dc03d2e1
	b        .loc_0223D78C            ; 0223D74C 0e0000ea
.loc_0223D750:
	ldrsb    r0, [r2, #0x3d]          ; 0223D750 dd03d2e1
	b        .loc_0223D78C            ; 0223D754 0c0000ea
.loc_0223D758:
	ldrsh    r0, [r2, #0x2a]          ; 0223D758 fa02d2e1
	b        .loc_0223D78C            ; 0223D75C 0a0000ea
.loc_0223D760:
	ldrsh    r0, [r2, #0x2e]          ; 0223D760 fe02d2e1
	b        .loc_0223D78C            ; 0223D764 080000ea
.loc_0223D768:
	ldrsh    r0, [r2, #0x30]          ; 0223D768 f003d2e1
	b        .loc_0223D78C            ; 0223D76C 060000ea
.loc_0223D770:
	ldrsh    r0, [r2, #0x32]          ; 0223D770 f203d2e1
	b        .loc_0223D78C            ; 0223D774 040000ea
.loc_0223D778:
	ldrsh    r0, [r2, #0x34]          ; 0223D778 f403d2e1
	b        .loc_0223D78C            ; 0223D77C 020000ea
.loc_0223D780:
	ldrsh    r0, [r2, #0x36]          ; 0223D780 f603d2e1
	b        .loc_0223D78C            ; 0223D784 000000ea
.loc_0223D788:
	ldrsh    r0, [r2, #0x38]          ; 0223D788 f803d2e1
.loc_0223D78C:
	cmp      r0, r1                   ; 0223D78C 010050e1
	movge    r3, #1                   ; 0223D790 0130a0a3
.loc_0223D794:
	mov      r0, r3                   ; 0223D794 0300a0e1
	bx       lr                       ; 0223D798 1eff2fe1


Ov0Sub_0223D79C::
; Uses multiply instructions
; arm at 0x0223D79C, 0xB0 bytes
; calls: Ov0Sub_0223D84C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0223D79C 70402de9
	mov      r4, r0                   ; 0223D7A0 0040a0e1
	mov      r6, r1                   ; 0223D7A4 0160a0e1
	bl       Sub_020AF10C             ; 0223D7A8 57c6f9eb
	ldr      r2, [pc, #0x8c]          ; 0223D7AC 8c209fe5
	lsr      r1, r0, #0x1f            ; 0223D7B0 a01fa0e1
	smull    r0, r5, r2, r0           ; 0223D7B4 9200c5e0
	add      r5, r1, r5, asr #2       ; 0223D7B8 455181e0
	cmp      r5, #9                   ; 0223D7BC 090055e3
	movgt    r5, #9                   ; 0223D7C0 0950a0c3
	bgt      .loc_0223D7D0            ; 0223D7C4 010000ca
	cmp      r5, #0                   ; 0223D7C8 000055e3
	movlt    r5, #0                   ; 0223D7CC 0050a0b3
.loc_0223D7D0:
	mov      r0, r4                   ; 0223D7D0 0400a0e1
	bl       Ov0Sub_0223D84C          ; 0223D7D4 1c0000eb
	mov      r4, r0                   ; 0223D7D8 0040a0e1
	mov      r0, r6                   ; 0223D7DC 0600a0e1
	bl       Ov0Sub_0223D84C          ; 0223D7E0 190000eb
	add      r0, r4, r0               ; 0223D7E4 000084e0
	ldr      r4, [pc, #0x54]          ; 0223D7E8 54409fe5
	add      r5, r5, r0               ; 0223D7EC 005085e0
	mov      r0, r4                   ; 0223D7F0 0400a0e1
	bl       RandRange                ; 0223D7F4 7eeef8eb
	mov      r1, #0xba                ; 0223D7F8 ba10a0e3
	add      r0, r0, #0x328           ; 0223D7FC ca0f80e2
	mul      r1, r5, r1               ; 0223D800 950101e0
	add      r0, r0, #0x2000          ; 0223D804 020a80e2
	mul      r1, r0, r1               ; 0223D808 900101e0
	ldr      r2, [pc, #0x34]          ; 0223D80C 34209fe5
	lsr      r0, r1, #0x1f            ; 0223D810 a10fa0e1
	smull    r1, r3, r2, r1           ; 0223D814 9211c3e0
	add      r3, r0, r3, asr #12      ; 0223D818 433680e0
	rsb      r0, r4, #0x3e80          ; 0223D81C fa0d64e2
	cmp      r3, r0                   ; 0223D820 000053e1
	movgt    r3, r0                   ; 0223D824 0030a0c1
	bgt      .loc_0223D834            ; 0223D828 010000ca
	cmp      r3, #0xa                 ; 0223D82C 0a0053e3
	movlt    r3, #0xa                 ; 0223D830 0a30a0b3
.loc_0223D834:
	lsl      r0, r3, #0x10            ; 0223D834 0308a0e1
	asr      r0, r0, #0x10            ; 0223D838 4008a0e1
	pop      {r4, r5, r6, pc}         ; 0223D83C 7080bde8
	.word    0x66666667          ; 0223D840
	.word    0x00001771          ; 0223D844
	.word    0x68DB8BAD          ; 0223D848


Ov0Sub_0223D84C::
; Leaf function (calls nothing)
; arm at 0x0223D84C, 0xC0 bytes
; called from 1 known site(s)
	.arm
	ldrsh    r2, [r0, #0x2a]          ; 0223D84C fa22d0e1
	ldr      r1, [pc, #0xb0]          ; 0223D850 b0109fe5
	mov      r3, #0                   ; 0223D854 0030a0e3
	cmp      r2, r1                   ; 0223D858 010052e1
	addge    r3, r3, #3               ; 0223D85C 033083a2
	bge      .loc_0223D870            ; 0223D860 020000aa
	cmp      r2, #0x3e8               ; 0223D864 fa0f52e3
	addge    r3, r3, #2               ; 0223D868 023083a2
	addlt    r3, r3, #1               ; 0223D86C 013083b2
.loc_0223D870:
	ldrsh    r2, [r0, #0x2e]          ; 0223D870 fe22d0e1
	ldr      r1, [pc, #0x8c]          ; 0223D874 8c109fe5
	cmp      r2, r1                   ; 0223D878 010052e1
	addge    r3, r3, #3               ; 0223D87C 033083a2
	bge      .loc_0223D890            ; 0223D880 020000aa
	cmp      r2, #0x3e8               ; 0223D884 fa0f52e3
	addge    r3, r3, #2               ; 0223D888 023083a2
	addlt    r3, r3, #1               ; 0223D88C 013083b2
.loc_0223D890:
	ldrsh    r1, [r0, #0x30]          ; 0223D890 f013d0e1
	cmp      r1, #0x190               ; 0223D894 190e51e3
	addge    r3, r3, #3               ; 0223D898 033083a2
	bge      .loc_0223D8AC            ; 0223D89C 020000aa
	cmp      r1, #0xc8                ; 0223D8A0 c80051e3
	addge    r3, r3, #2               ; 0223D8A4 023083a2
	addlt    r3, r3, #1               ; 0223D8A8 013083b2
.loc_0223D8AC:
	ldrsh    r1, [r0, #0x32]          ; 0223D8AC f213d0e1
	cmp      r1, #0x190               ; 0223D8B0 190e51e3
	addge    r3, r3, #3               ; 0223D8B4 033083a2
	bge      .loc_0223D8C8            ; 0223D8B8 020000aa
	cmp      r1, #0xc8                ; 0223D8BC c80051e3
	addge    r3, r3, #2               ; 0223D8C0 023083a2
	addlt    r3, r3, #1               ; 0223D8C4 013083b2
.loc_0223D8C8:
	ldrsh    r1, [r0, #0x34]          ; 0223D8C8 f413d0e1
	cmp      r1, #0x190               ; 0223D8CC 190e51e3
	addge    r3, r3, #3               ; 0223D8D0 033083a2
	bge      .loc_0223D8E4            ; 0223D8D4 020000aa
	cmp      r1, #0xc8                ; 0223D8D8 c80051e3
	addge    r3, r3, #2               ; 0223D8DC 023083a2
	addlt    r3, r3, #1               ; 0223D8E0 013083b2
.loc_0223D8E4:
	ldrsb    r0, [r0, #0x3a]          ; 0223D8E4 da03d0e1
	cmp      r0, #0x64                ; 0223D8E8 640050e3
	addge    r3, r3, #3               ; 0223D8EC 033083a2
	bge      .loc_0223D900            ; 0223D8F0 020000aa
	cmp      r0, #0x3c                ; 0223D8F4 3c0050e3
	addge    r3, r3, #2               ; 0223D8F8 023083a2
	addlt    r3, r3, #1               ; 0223D8FC 013083b2
.loc_0223D900:
	mov      r0, r3                   ; 0223D900 0300a0e1
	bx       lr                       ; 0223D904 1eff2fe1
	.word    0x000009C4          ; 0223D908


Memcpy_0223D90C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0223D90C, 0xA0 bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0223D90C f84f2de9
	mov      fp, #0                   ; 0223D910 00b0a0e3
	mov      r8, fp                   ; 0223D914 0b80a0e1
	mov      sb, fp                   ; 0223D918 0b90a0e1
	bl       FarmGetCount             ; 0223D91C bec3f9eb
	mov      r7, r0                   ; 0223D920 0070a0e1
	mov      r5, fp                   ; 0223D924 0b50a0e1
	cmp      r7, #0                   ; 0223D928 000057e3
	ble      .loc_0223D984            ; 0223D92C 140000da
	mov      r4, fp                   ; 0223D930 0b40a0e1
.loc_0223D934:
	mov      r0, r5                   ; 0223D934 0500a0e1
	bl       Sub_020AE97C             ; 0223D938 0fc4f9eb
	mov      sl, r0                   ; 0223D93C 00a0a0e1
	mov      r6, r4                   ; 0223D940 0460a0e1
	cmp      sl, #0                   ; 0223D944 00005ae3
	add      r8, r8, sl               ; 0223D948 0a8088e0
	ble      .loc_0223D978            ; 0223D94C 090000da
.loc_0223D950:
	mov      r0, r5                   ; 0223D950 0500a0e1
	mov      r1, r6                   ; 0223D954 0610a0e1
	bl       Sub_020AE948             ; 0223D958 fac3f9eb
	bl       DigimonFindByUid         ; 0223D95C 52c1f9eb
	ldr      r0, [r0, #0x24]          ; 0223D960 240090e5
	add      r6, r6, #1               ; 0223D964 016086e2
	tst      r0, #0xd                 ; 0223D968 0d0010e3
	addeq    sb, sb, #1               ; 0223D96C 01908902
	cmp      r6, sl                   ; 0223D970 0a0056e1
	blt      .loc_0223D950            ; 0223D974 f5ffffba
.loc_0223D978:
	add      r5, r5, #1               ; 0223D978 015085e2
	cmp      r5, r7                   ; 0223D97C 070055e1
	blt      .loc_0223D934            ; 0223D980 ebffffba
.loc_0223D984:
	cmp      r7, #1                   ; 0223D984 010057e3
	movlt    fp, #1                   ; 0223D988 01b0a0b3
	blt      .loc_0223D9A4            ; 0223D98C 040000ba
	cmp      r8, #1                   ; 0223D990 010058e3
	movlt    fp, #2                   ; 0223D994 02b0a0b3
	blt      .loc_0223D9A4            ; 0223D998 010000ba
	cmp      sb, #1                   ; 0223D99C 010059e3
	movlt    fp, #3                   ; 0223D9A0 03b0a0b3
.loc_0223D9A4:
	mov      r0, fp                   ; 0223D9A4 0b00a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223D9A8 f88fbde8


Ov0Sub_0223D9AC::
; Leaf function (calls nothing)
; arm at 0x0223D9AC, 0x34 bytes
; called from 1 known site(s)
	.arm
	ldrsh    r3, [r1, #0xc]           ; 0223D9AC fc30d1e1
	strh     r3, [r0, #0x5c]          ; 0223D9B0 bc35c0e1
	ldrsh    r3, [r2, #0xc]           ; 0223D9B4 fc30d2e1
	strh     r3, [r0, #0x5e]          ; 0223D9B8 be35c0e1
	ldrsh    r3, [r1, #0x5c]          ; 0223D9BC fc35d1e1
	strh     r3, [r0, #0x60]          ; 0223D9C0 b036c0e1
	ldrsh    r1, [r1, #0x5e]          ; 0223D9C4 fe15d1e1
	strh     r1, [r0, #0x62]          ; 0223D9C8 b216c0e1
	ldrsh    r1, [r2, #0x5c]          ; 0223D9CC fc15d2e1
	strh     r1, [r0, #0x64]          ; 0223D9D0 b416c0e1
	ldrsh    r1, [r2, #0x5e]          ; 0223D9D4 fe15d2e1
	strh     r1, [r0, #0x66]          ; 0223D9D8 b616c0e1
	bx       lr                       ; 0223D9DC 1eff2fe1


Sub_0223D9E0::
; General logic (not yet identified)
; arm at 0x0223D9E0, 0x48 bytes
; calls: Memcpy_0223DA78
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0223D9E0 70402de9
	mov      r6, r0                   ; 0223D9E4 0060a0e1
	ldrsh    r0, [r6, #0xc]           ; 0223D9E8 fc00d6e1
	mov      r5, r1                   ; 0223D9EC 0150a0e1
	bl       SpeciesGetInfo           ; 0223D9F0 78bbf9eb
	ldrsh    r0, [r6, #0xc]           ; 0223D9F4 fc00d6e1
	bl       Sub_020AE7F8             ; 0223D9F8 7ec3f9eb
	mov      r0, r6                   ; 0223D9FC 0600a0e1
	mov      r1, r5                   ; 0223DA00 0510a0e1
	ldrsh    r4, [r6, #0xc]           ; 0223DA04 fc40d6e1
	bl       Sub_020AE19C             ; 0223DA08 e3c1f9eb
	ldr      r1, [r6, #0x24]          ; 0223DA0C 241096e5
	mov      r0, r4                   ; 0223DA10 0400a0e1
	bic      r2, r1, #1               ; 0223DA14 0120c1e3
	mov      r1, r5                   ; 0223DA18 0510a0e1
	str      r2, [r6, #0x24]          ; 0223DA1C 242086e5
	bl       Memcpy_0223DA78          ; 0223DA20 140000eb
	pop      {r4, r5, r6, pc}         ; 0223DA24 7080bde8


Ov0Sub_0223DA28::
; Leaf function (calls nothing)
; arm at 0x0223DA28, 0x50 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0223DA28 10402de9
	mov      r4, r0                   ; 0223DA2C 0040a0e1
	ldrsh    r0, [r4, #0xc]           ; 0223DA30 fc00d4e1
	bl       Sub_020AE7F8             ; 0223DA34 6fc3f9eb
	ldrsh    r2, [r4, #0x6a]          ; 0223DA38 fa26d4e1
	ldrsh    r1, [r0, #6]             ; 0223DA3C f610d0e1
	cmp      r2, r1                   ; 0223DA40 010052e1
	strhgt   r2, [r0, #6]             ; 0223DA44 b620c0c1
	ldrshgt  r1, [r4, #0x5e]          ; 0223DA48 fe15d4c1
	strhgt   r1, [r0, #2]             ; 0223DA4C b210c0c1
	ldrshgt  r1, [r4, #0x5c]          ; 0223DA50 fc15d4c1
	strhgt   r1, [r0, #4]             ; 0223DA54 b410c0c1
	ldrb     r1, [r0, #1]             ; 0223DA58 0110d0e5
	add      r2, r1, #1               ; 0223DA5C 012081e2
	and      r1, r2, #0xff            ; 0223DA60 ff1002e2
	cmp      r1, #0x63                ; 0223DA64 630051e3
	strb     r2, [r0, #1]             ; 0223DA68 0120c0e5
	movhi    r1, #0x63                ; 0223DA6C 6310a083
	strbhi   r1, [r0, #1]             ; 0223DA70 0110c085
	pop      {r4, pc}                 ; 0223DA74 1080bde8


Memcpy_0223DA78::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0223DA78, 0x64 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0223DA78 70402de9
	mov      r6, r0                   ; 0223DA7C 0060a0e1
	mov      r5, r1                   ; 0223DA80 0150a0e1
	bl       Sub_020AE7F8             ; 0223DA84 5bc3f9eb
	mov      r4, r0                   ; 0223DA88 0040a0e1
	mov      r0, r6                   ; 0223DA8C 0600a0e1
	bl       SpeciesGetInfo           ; 0223DA90 50bbf9eb
	ldr      r0, [r0]                 ; 0223DA94 000090e5
	mov      r1, #0                   ; 0223DA98 0010a0e3
	ldr      r2, [r0, #0x34]          ; 0223DA9C 342090e5
.loc_0223DAA0:
	add      r0, r2, r1, lsl #2       ; 0223DAA0 010182e0
	ldrsh    r0, [r0, #0x12]          ; 0223DAA4 f201d0e1
	cmp      r5, r0                   ; 0223DAA8 000055e1
	bne      .loc_0223DACC            ; 0223DAAC 0600001a
	mov      r0, #1                   ; 0223DAB0 0100a0e3
	lsl      r0, r0, r1               ; 0223DAB4 1001a0e1
	ldrb     r1, [r4]                 ; 0223DAB8 0010d4e5
	and      r0, r0, #0xff            ; 0223DABC ff0000e2
	orr      r0, r1, r0               ; 0223DAC0 000081e1
	strb     r0, [r4]                 ; 0223DAC4 0000c4e5
	pop      {r4, r5, r6, pc}         ; 0223DAC8 7080bde8
.loc_0223DACC:
	add      r1, r1, #1               ; 0223DACC 011081e2
	cmp      r1, #4                   ; 0223DAD0 040051e3
	blt      .loc_0223DAA0            ; 0223DAD4 f1ffffba
	pop      {r4, r5, r6, pc}         ; 0223DAD8 7080bde8


Sub_0223DADC::
; Contains a loop
; arm at 0x0223DADC, 0x6C bytes
; calls: Sub_0223D6F8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0223DADC f0412de9
	mov      r7, r0                   ; 0223DAE0 0070a0e1
	mov      r0, #0x82                ; 0223DAE4 8200a0e3
	mov      r4, #1                   ; 0223DAE8 0140a0e3
	bl       EventFlagTest            ; 0223DAEC 7abdf9eb
	cmp      r0, #0                   ; 0223DAF0 000050e3
	movne    r0, r4                   ; 0223DAF4 0400a011
	popne    {r4, r5, r6, r7, r8, pc} ; 0223DAF8 f081bd18
	ldrsh    r0, [r7, #0xc]           ; 0223DAFC fc00d7e1
	bl       SpeciesGetInfo           ; 0223DB00 34bbf9eb
	mov      r5, #0                   ; 0223DB04 0050a0e3
	mov      r6, r0                   ; 0223DB08 0060a0e1
	mov      r8, r5                   ; 0223DB0C 0580a0e1
.loc_0223DB10:
	ldr      r0, [r6]                 ; 0223DB10 000096e5
	mov      r2, r7                   ; 0223DB14 0720a0e1
	ldr      r0, [r0, #0x34]          ; 0223DB18 340090e5
	add      r1, r0, r5, lsl #2       ; 0223DB1C 051180e0
	ldrsb    r0, [r1, #0x22]          ; 0223DB20 d202d1e1
	ldrsh    r1, [r1, #0x24]          ; 0223DB24 f412d1e1
	bl       Sub_0223D6F8             ; 0223DB28 f2feffeb
	cmp      r0, #0                   ; 0223DB2C 000050e3
	add      r5, r5, #1               ; 0223DB30 015085e2
	moveq    r4, r8                   ; 0223DB34 0840a001
	cmp      r5, #2                   ; 0223DB38 020055e3
	blt      .loc_0223DB10            ; 0223DB3C f3ffffba
	mov      r0, r4                   ; 0223DB40 0400a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 0223DB44 f081bde8


Memcpy_0223DB48::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0223DB48, 0x84 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0223DB48 38402de9
	mvn      r5, #0                   ; 0223DB4C 0050e0e3
	bl       SpeciesGetInfo           ; 0223DB50 20bbf9eb
	mov      r4, r0                   ; 0223DB54 0040a0e1
	ldr      r0, [pc, #0x64]          ; 0223DB58 64009fe5
	bl       RandRange                ; 0223DB5C a4edf8eb
	ldr      r2, [pc, #0x60]          ; 0223DB60 60209fe5
	ldr      ip, [r4]                 ; 0223DB64 00c094e5
	smull    r1, r3, r2, r0           ; 0223DB68 9210c3e0
	mov      r4, #0                   ; 0223DB6C 0040a0e3
	lsr      r0, r0, #0x1f            ; 0223DB70 a00fa0e1
	ldr      r2, [ip, #0x34]          ; 0223DB74 34209ce5
	mov      r1, r4                   ; 0223DB78 0410a0e1
	add      r3, r0, r3, asr #5       ; 0223DB7C c33280e0
.loc_0223DB80:
	add      r0, r2, r1, lsl #2       ; 0223DB80 010182e0
	ldrsb    r0, [r0, #0x14]          ; 0223DB84 d401d0e1
	add      r4, r4, r0               ; 0223DB88 004084e0
	cmp      r3, r4                   ; 0223DB8C 040053e1
	ldrlt    r0, [ip, #0x34]          ; 0223DB90 34009cb5
	addlt    r0, r0, r1, lsl #2       ; 0223DB94 010180b0
	ldrshlt  r5, [r0, #0x12]          ; 0223DB98 f251d0b1
	blt      .loc_0223DBAC            ; 0223DB9C 020000ba
	add      r1, r1, #1               ; 0223DBA0 011081e2
	cmp      r1, #4                   ; 0223DBA4 040051e3
	blt      .loc_0223DB80            ; 0223DBA8 f4ffffba
.loc_0223DBAC:
	cmn      r5, #1                   ; 0223DBAC 010075e3
	ldreq    r0, [ip, #0x34]          ; 0223DBB0 34009c05
	ldrsheq  r5, [r0, #0x12]          ; 0223DBB4 f251d001
	lsl      r0, r5, #0x10            ; 0223DBB8 0508a0e1
	asr      r0, r0, #0x10            ; 0223DBBC 4008a0e1
	pop      {r3, r4, r5, pc}         ; 0223DBC0 3880bde8
	.word    0x00002710          ; 0223DBC4
	.word    0x51EB851F          ; 0223DBC8


Ov0Sub_0223DBCC::
; Leaf function (calls nothing)
; arm at 0x0223DBCC, 0x20 bytes
; called from 3 known site(s)
	.arm
	ldr      r2, [pc, #0x10]          ; 0223DBCC 10209fe5
	mov      r1, r0                   ; 0223DBD0 0010a0e1
	ldr      r0, [r2, #4]             ; 0223DBD4 040092e5
	; func pointer
	ldr      ip, [pc, #8]             ; 0223DBD8 08c09fe5
	ldr      r0, [r0, #0xc8]          ; 0223DBDC c80090e5
	bx       ip                       ; 0223DBE0 1cff2fe1
	.word    0x02263920          ; 0223DBE4
	.word    0x020A586C          ; 0223DBE8


Ov0Sub_0223DBEC::
; General logic (not yet identified)
; arm at 0x0223DBEC, 0x70 bytes
; calls: Ov0Sub_0223DF9C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0223DBEC f8402de9
	mov      r7, r0                   ; 0223DBF0 0070a0e1
	mov      r6, r1                   ; 0223DBF4 0160a0e1
	; func pointer
	ldr      r0, [pc, #0x50]          ; 0223DBF8 50009fe5
	mov      r1, #0x200               ; 0223DBFC 021ca0e3
	mov      r5, r2                   ; 0223DC00 0250a0e1
	mov      r4, r3                   ; 0223DC04 0340a0e1
	bl       TaskCreate               ; 0223DC08 07edf8eb
	; func pointer
	ldr      r3, [pc, #0x40]          ; 0223DC0C 40309fe5
	mov      r2, #0                   ; 0223DC10 0020a0e3
	ldr      r1, [pc, #0x3c]          ; 0223DC14 3c109fe5
	str      r3, [r0, #0x10]          ; 0223DC18 103080e5
	str      r0, [r1]                 ; 0223DC1C 000081e5
	str      r2, [r0, #0x1c]          ; 0223DC20 1c2080e5
	sub      r1, r2, #1               ; 0223DC24 011042e2
	str      r1, [r0, #0x20]          ; 0223DC28 201080e5
	str      r2, [r0, #0x24]          ; 0223DC2C 242080e5
	strh     r7, [r0, #0x2c]          ; 0223DC30 bc72c0e1
	str      r6, [r0, #0x34]          ; 0223DC34 346080e5
	str      r5, [r0, #0x38]          ; 0223DC38 385080e5
	ldr      r1, [sp, #0x18]          ; 0223DC3C 18109de5
	str      r4, [r0, #0x3c]          ; 0223DC40 3c4080e5
	str      r1, [r0, #0x40]          ; 0223DC44 401080e5
	bl       Ov0Sub_0223DF9C          ; 0223DC48 d30000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0223DC4C f880bde8
	; func pointer -> Sub_0223DC5C
	.word    0x0223DC5C          ; 0223DC50
	; func pointer -> Sub_0223E068
	.word    0x0223E068          ; 0223DC54
	.word    0x02263920          ; 0223DC58


Sub_0223DC5C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0223DC5C, 0x340 bytes
; calls: Sub_02240A94, Sub_022437B0, Sub_02247BC0, Sub_02243784, Sub_02243768
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0223DC5C f84f2de9
	sub      sp, sp, #0x28            ; 0223DC60 28d04de2
	bl       TaskGetCurrent           ; 0223DC64 35edf8eb
	mov      sb, r0                   ; 0223DC68 0090a0e1
	ldr      r0, [sb, #0x24]          ; 0223DC6C 240099e5
	cmp      r0, #0                   ; 0223DC70 000050e3
	subne    r0, r0, #1               ; 0223DC74 01004012
	addne    sp, sp, #0x28            ; 0223DC78 28d08d12
	strne    r0, [sb, #0x24]          ; 0223DC7C 24008915
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223DC80 f88fbd18
	ldr      r1, [sb, #0x20]          ; 0223DC84 201099e5
	mvn      r0, #0                   ; 0223DC88 0000e0e3
	cmp      r1, r0                   ; 0223DC8C 000051e1
	strne    r1, [sb, #0x1c]          ; 0223DC90 1c108915
	strne    r0, [sb, #0x20]          ; 0223DC94 20008915
	ldr      r1, [sb, #0x1c]          ; 0223DC98 1c1099e5
	cmp      r1, #0xc9                ; 0223DC9C c90051e3
	bgt      .loc_0223DCE0            ; 0223DCA0 0e0000ca
	bge      .loc_0223DF38            ; 0223DCA4 a30000aa
	cmp      r1, #1                   ; 0223DCA8 010051e3
	bgt      .loc_0223DCD0            ; 0223DCAC 070000ca
	cmp      r1, #0                   ; 0223DCB0 000051e3
	addlt    sp, sp, #0x28            ; 0223DCB4 28d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223DCB8 f88fbdb8
	beq      .loc_0223DD0C            ; 0223DCBC 1200000a
	cmp      r1, #1                   ; 0223DCC0 010051e3
	beq      .loc_0223DD7C            ; 0223DCC4 2c00000a
	add      sp, sp, #0x28            ; 0223DCC8 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223DCCC f88fbde8
.loc_0223DCD0:
	cmp      r1, #0xc8                ; 0223DCD0 c80051e3
	beq      .loc_0223DEB4            ; 0223DCD4 7600000a
	add      sp, sp, #0x28            ; 0223DCD8 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223DCDC f88fbde8
.loc_0223DCE0:
	ldr      r0, [pc, #0x2a4]         ; 0223DCE0 a4029fe5
	cmp      r1, r0                   ; 0223DCE4 000051e1
	bgt      .loc_0223DCF8            ; 0223DCE8 020000ca
	beq      .loc_0223DF54            ; 0223DCEC 9800000a
	add      sp, sp, #0x28            ; 0223DCF0 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223DCF4 f88fbde8
.loc_0223DCF8:
	add      r0, r0, #1               ; 0223DCF8 010080e2
	cmp      r1, r0                   ; 0223DCFC 000051e1
	beq      .loc_0223DF6C            ; 0223DD00 9900000a
	add      sp, sp, #0x28            ; 0223DD04 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223DD08 f88fbde8
.loc_0223DD0C:
	ldr      r0, [pc, #0x27c]         ; 0223DD0C 7c029fe5
	mov      r1, #0x210               ; 0223DD10 211ea0e3
	mov      r2, #0x20000000          ; 0223DD14 0222a0e3
	bl       ScriptLoad               ; 0223DD18 b77bf9eb
	str      r0, [sb, #0x30]          ; 0223DD1C 300089e5
	ldr      r2, [sb, #0x34]          ; 0223DD20 342099e5
	mov      r1, #0                   ; 0223DD24 0010a0e3
	bl       ScriptTaskSetVar         ; 0223DD28 967df9eb
	ldr      r0, [sb, #0x30]          ; 0223DD2C 300099e5
	ldr      r2, [sb, #0x38]          ; 0223DD30 382099e5
	mov      r1, #1                   ; 0223DD34 0110a0e3
	bl       ScriptTaskSetVar         ; 0223DD38 927df9eb
	mov      r4, #2                   ; 0223DD3C 0240a0e3
	ldr      r0, [sb, #0x30]          ; 0223DD40 300099e5
	mov      r1, r4                   ; 0223DD44 0410a0e1
	mov      r2, r4                   ; 0223DD48 0420a0e1
	bl       ScriptTaskSetVar         ; 0223DD4C 8d7df9eb
	ldr      r0, [sb, #0x30]          ; 0223DD50 300099e5
	ldr      r2, [sb, #0x3c]          ; 0223DD54 3c2099e5
	mov      r1, #3                   ; 0223DD58 0310a0e3
	bl       ScriptTaskSetVar         ; 0223DD5C 897df9eb
	add      r0, r4, #0x158           ; 0223DD60 560f84e2
	str      r0, [sb, #0x24]          ; 0223DD64 240089e5
	ldr      r0, [sb, #0x1c]          ; 0223DD68 1c0099e5
	add      sp, sp, #0x28            ; 0223DD6C 28d08de2
	add      r0, r0, #1               ; 0223DD70 010080e2
	str      r0, [sb, #0x20]          ; 0223DD74 200089e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223DD78 f88fbde8
.loc_0223DD7C:
	ldrsh    r6, [sb, #0x2c]          ; 0223DD7C fc62d9e1
	ldr      r0, [pc, #0x20c]         ; 0223DD80 0c029fe5
	mov      r3, #0xa                 ; 0223DD84 0a30a0e3
	smull    r2, r1, r0, r6           ; 0223DD88 9026c1e0
	smull    r2, r4, r0, r6           ; 0223DD8C 9026c4e0
	lsr      r5, r6, #0x1f            ; 0223DD90 a65fa0e1
	add      r4, r5, r4, asr #2       ; 0223DD94 444185e0
	smull    r2, r4, r3, r4           ; 0223DD98 9324c4e0
	add      r1, r5, r1, asr #2       ; 0223DD9C 411185e0
	sub      r4, r6, r2               ; 0223DDA0 024046e0
	smull    r6, r2, r0, r1           ; 0223DDA4 9061c2e0
	smull    r6, r8, r0, r1           ; 0223DDA8 9061c8e0
	lsr      r7, r1, #0x1f            ; 0223DDAC a17fa0e1
	add      r8, r7, r8, asr #2       ; 0223DDB0 488187e0
	add      r2, r7, r2, asr #2       ; 0223DDB4 422187e0
	smull    r6, r7, r3, r8           ; 0223DDB8 9368c7e0
	sub      r8, r1, r6               ; 0223DDBC 068041e0
	mov      r5, #0xb                 ; 0223DDC0 0b50a0e3
	str      r5, [sp, #8]             ; 0223DDC4 08508de5
	str      r4, [sp, #0xc]           ; 0223DDC8 0c408de5
	smull    r5, r1, r0, r2           ; 0223DDCC 9052c1e0
	lsr      r6, r2, #0x1f            ; 0223DDD0 a26fa0e1
	smull    r4, r7, r0, r2           ; 0223DDD4 9042c7e0
	add      r1, r6, r1, asr #2       ; 0223DDD8 411186e0
	add      r7, r6, r7, asr #2       ; 0223DDDC 477186e0
	smull    r4, r5, r0, r1           ; 0223DDE0 9041c5e0
	smull    r0, r4, r3, r7           ; 0223DDE4 9307c4e0
	sub      r7, r2, r0               ; 0223DDE8 007042e0
	lsr      r0, r1, #0x1f            ; 0223DDEC a10fa0e1
	add      r5, r0, r5, asr #2       ; 0223DDF0 455180e0
	smull    r0, r2, r3, r5           ; 0223DDF4 9305c2e0
	str      r7, [sp, #0x18]          ; 0223DDF8 18708de5
	sub      r5, r1, r0               ; 0223DDFC 005041e0
	str      r5, [sp, #0x1c]          ; 0223DE00 1c508de5
	ldr      fp, [pc, #0x184]         ; 0223DE04 84b19fe5
	; ptr 0x02260B20
	ldr      r7, [pc, #0x188]         ; 0223DE08 88719fe5
	str      r8, [sp, #0x14]          ; 0223DE0C 14808de5
	str      r3, [sp, #0x10]          ; 0223DE10 10308de5
	mov      sl, #0                   ; 0223DE14 00a0a0e3
	mov      r6, #4                   ; 0223DE18 0460a0e3
	add      r5, sp, #8               ; 0223DE1C 08508de2
	mov      r4, r3                   ; 0223DE20 0340a0e1
.loc_0223DE24:
	mov      r0, fp                   ; 0223DE24 0b00a0e1
	mov      r1, #0x210               ; 0223DE28 211ea0e3
	mov      r2, #0x20000000          ; 0223DE2C 0222a0e3
	bl       ScriptLoad               ; 0223DE30 717bf9eb
	lsl      r2, sl, #1               ; 0223DE34 8a20a0e1
	ldrsh    r2, [r7, r2]             ; 0223DE38 f22097e1
	mov      r8, r0                   ; 0223DE3C 0080a0e1
	mov      r1, #0                   ; 0223DE40 0010a0e3
	bl       ScriptTaskSetVar         ; 0223DE44 4f7df9eb
	mov      r0, r8                   ; 0223DE48 0800a0e1
	mov      r1, #1                   ; 0223DE4C 0110a0e3
	mov      r2, #0x90                ; 0223DE50 9020a0e3
	bl       ScriptTaskSetVar         ; 0223DE54 4b7df9eb
	mov      r0, r8                   ; 0223DE58 0800a0e1
	mov      r1, #2                   ; 0223DE5C 0210a0e3
	mov      r2, r6                   ; 0223DE60 0620a0e1
	bl       ScriptTaskSetVar         ; 0223DE64 477df9eb
	mul      r2, sl, r4               ; 0223DE68 9a0402e0
	mov      r0, r8                   ; 0223DE6C 0800a0e1
	mov      r1, #3                   ; 0223DE70 0310a0e3
	bl       ScriptTaskSetVar         ; 0223DE74 437df9eb
	ldr      r2, [r5, sl, lsl #2]     ; 0223DE78 0a2195e7
	mov      r0, r8                   ; 0223DE7C 0800a0e1
	mov      r1, r6                   ; 0223DE80 0610a0e1
	bl       ScriptTaskSetVar         ; 0223DE84 3f7df9eb
	mov      r0, r8                   ; 0223DE88 0800a0e1
	mov      r1, #5                   ; 0223DE8C 0510a0e3
	mov      r2, #0xa2                ; 0223DE90 a220a0e3
	bl       ScriptTaskSetVar         ; 0223DE94 3b7df9eb
	add      sl, sl, #1               ; 0223DE98 01a08ae2
	cmp      sl, #6                   ; 0223DE9C 06005ae3
	blt      .loc_0223DE24            ; 0223DEA0 dfffffba
	mov      r0, #0xc8                ; 0223DEA4 c800a0e3
	add      sp, sp, #0x28            ; 0223DEA8 28d08de2
	str      r0, [sb, #0x20]          ; 0223DEAC 200089e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223DEB0 f88fbde8
.loc_0223DEB4:
	mov      r0, #0x85                ; 0223DEB4 8500a0e3
	bl       EventFlagTest            ; 0223DEB8 87bcf9eb
	cmp      r0, #0                   ; 0223DEBC 000050e3
	addeq    sp, sp, #0x28            ; 0223DEC0 28d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223DEC4 f88fbd08
	mov      r5, #0                   ; 0223DEC8 0050a0e3
	mov      r1, r5                   ; 0223DECC 0510a0e1
	mov      r0, #1                   ; 0223DED0 0100a0e3
	bl       Sub_02240A94             ; 0223DED4 ee0a00eb
	mov      r4, #7                   ; 0223DED8 0740a0e3
	strh     r4, [sb, #0x44]          ; 0223DEDC b444c9e1
	ldr      r1, [sb, #0x40]          ; 0223DEE0 401099e5
	add      r0, sb, #0x44            ; 0223DEE4 440089e2
	str      r1, [sb, #0x48]          ; 0223DEE8 481089e5
	bl       Sub_022437B0             ; 0223DEEC 2f1600eb
	ldr      r0, [sb, #0x3c]          ; 0223DEF0 3c0099e5
	bl       Sub_02247BC0             ; 0223DEF4 312700eb
	sub      r2, r4, #8               ; 0223DEF8 082044e2
	ldr      r4, [sb, #0x28]          ; 0223DEFC 284099e5
	mov      r1, r5                   ; 0223DF00 0510a0e1
	str      r2, [sp]                 ; 0223DF04 00208de5
	str      r0, [sp, #4]             ; 0223DF08 04008de5
	mov      r0, r4                   ; 0223DF0C 0400a0e1
	mov      r2, r5                   ; 0223DF10 0520a0e1
	mov      r3, r5                   ; 0223DF14 0530a0e1
	bl       CanvasDrawText           ; 0223DF18 d72cf9eb
	mov      r0, r4                   ; 0223DF1C 0400a0e1
	bl       CanvasUpload             ; 0223DF20 df2cf9eb
	ldr      r0, [sb, #0x1c]          ; 0223DF24 1c0099e5
	add      sp, sp, #0x28            ; 0223DF28 28d08de2
	add      r0, r0, #1               ; 0223DF2C 010080e2
	str      r0, [sb, #0x20]          ; 0223DF30 200089e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223DF34 f88fbde8
.loc_0223DF38:
	ldr      r0, [sb, #0x30]          ; 0223DF38 300099e5
	bl       Sub_0209D164             ; 0223DF3C 887cf9eb
	cmp      r0, #0                   ; 0223DF40 000050e3
	ldreq    r0, [pc, #0x40]          ; 0223DF44 40009f05
	add      sp, sp, #0x28            ; 0223DF48 28d08de2
	streq    r0, [sb, #0x20]          ; 0223DF4C 20008905
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223DF50 f88fbde8
.loc_0223DF54:
	bl       Sub_02243784             ; 0223DF54 0a1600eb
	ldr      r0, [sb, #0x1c]          ; 0223DF58 1c0099e5
	add      sp, sp, #0x28            ; 0223DF5C 28d08de2
	add      r0, r0, #1               ; 0223DF60 010080e2
	str      r0, [sb, #0x20]          ; 0223DF64 200089e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223DF68 f88fbde8
.loc_0223DF6C:
	bl       Sub_02243768             ; 0223DF6C fd1500eb
	cmp      r0, #0                   ; 0223DF70 000050e3
	addeq    sp, sp, #0x28            ; 0223DF74 28d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223DF78 f88fbd08
	mov      r0, sb                   ; 0223DF7C 0900a0e1
	bl       TaskDelete               ; 0223DF80 64ecf8eb
	add      sp, sp, #0x28            ; 0223DF84 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223DF88 f88fbde8
	.word    0x00002710          ; 0223DF8C
	.word    0x00000FA1          ; 0223DF90
	.word    0x66666667          ; 0223DF94
	.word    0x02260B20          ; 0223DF98


Ov0Sub_0223DF9C::
; Leaf function (calls nothing)
; arm at 0x0223DF9C, 0xCC bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0223DF9C f0412de9
	sub      sp, sp, #0x30            ; 0223DFA0 30d04de2
	mov      r0, #3                   ; 0223DFA4 0300a0e3
	bl       ResourceRefAcquire       ; 0223DFA8 5f2bf9eb
	mov      r0, #0x86                ; 0223DFAC 8600a0e3
	bl       EventFlagClear           ; 0223DFB0 39bcf9eb
	mov      r0, #0x85                ; 0223DFB4 8500a0e3
	bl       EventFlagClear           ; 0223DFB8 37bcf9eb
	ldr      r0, [pc, #0x9c]          ; 0223DFBC 9c009fe5
	mov      r1, #0x50                ; 0223DFC0 5010a0e3
	ldr      r0, [r0]                 ; 0223DFC4 000090e5
	mov      r2, #4                   ; 0223DFC8 0420a0e3
	bl       HeapAlloc                ; 0223DFCC bea9f7eb
	movs     r4, r0                   ; 0223DFD0 0040b0e1
	beq      .loc_0223DFDC            ; 0223DFD4 0000000a
	bl       AllocCountInc            ; 0223DFD8 4ef0f8eb
.loc_0223DFDC:
	ldr      r0, [pc, #0x80]          ; 0223DFDC 80009fe5
	mov      lr, #2                   ; 0223DFE0 02e0a0e3
	ldr      r1, [r0]                 ; 0223DFE4 001090e5
	sub      ip, lr, #3               ; 0223DFE8 03c04ee2
	str      r4, [r1, #0x28]          ; 0223DFEC 284081e5
	mov      r8, #0                   ; 0223DFF0 0080a0e3
	mov      r7, #3                   ; 0223DFF4 0370a0e3
	mov      r6, #9                   ; 0223DFF8 0960a0e3
	mov      r5, #0xe                 ; 0223DFFC 0e50a0e3
	mov      r4, #1                   ; 0223E000 0140a0e3
	mov      r3, #0xc                 ; 0223E004 0c30a0e3
	mov      r2, #0xf                 ; 0223E008 0f20a0e3
	mov      r1, #8                   ; 0223E00C 0810a0e3
	strh     r1, [sp, #0x20]          ; 0223E010 b012cde1
	ldr      r0, [r0]                 ; 0223E014 000090e5
	str      r8, [sp]                 ; 0223E018 00808de5
	str      r8, [sp, #4]             ; 0223E01C 04808de5
	str      r7, [sp, #8]             ; 0223E020 08708de5
	str      r6, [sp, #0xc]           ; 0223E024 0c608de5
	str      r5, [sp, #0x10]          ; 0223E028 10508de5
	str      r4, [sp, #0x14]          ; 0223E02C 14408de5
	str      r8, [sp, #0x18]          ; 0223E030 18808de5
	strh     lr, [sp, #0x28]          ; 0223E034 b8e2cde1
	strh     ip, [sp, #0x2e]          ; 0223E038 bec2cde1
	str      ip, [sp, #0x1c]          ; 0223E03C 1cc08de5
	strh     r3, [sp, #0x24]          ; 0223E040 b432cde1
	strh     r2, [sp, #0x26]          ; 0223E044 b622cde1
	strh     lr, [sp, #0x22]          ; 0223E048 b2e2cde1
	ldr      r0, [r0, #0x28]          ; 0223E04C 280090e5
	add      r1, sp, #0               ; 0223E050 00108de2
	bl       Thunk_02088E5C           ; 0223E054 802bf9eb
	add      sp, sp, #0x30            ; 0223E058 30d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0223E05C f081bde8
	.word    0x02173614          ; 0223E060
	.word    0x02263920          ; 0223E064


Sub_0223E068::
; Leaf function (calls nothing)
; arm at 0x0223E068, 0x58 bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0223E068 10402de9
	ldr      r4, [pc, #0x44]          ; 0223E06C 44409fe5
	ldr      r0, [r4]                 ; 0223E070 000094e5
	ldr      r0, [r0, #0x28]          ; 0223E074 280090e5
	bl       GfxResourceFree          ; 0223E078 662cf9eb
	ldr      r0, [r4]                 ; 0223E07C 000094e5
	ldr      r4, [r0, #0x28]          ; 0223E080 284090e5
	cmp      r4, #0                   ; 0223E084 000054e3
	beq      .loc_0223E090            ; 0223E088 0000000a
	bl       AllocCountDec            ; 0223E08C 27f0f8eb
.loc_0223E090:
	ldr      r0, [pc, #0x24]          ; 0223E090 24009fe5
	mov      r1, r4                   ; 0223E094 0410a0e1
	ldr      r0, [r0]                 ; 0223E098 000090e5
	bl       HeapFree                 ; 0223E09C 96a9f7eb
	mov      r0, #3                   ; 0223E0A0 0300a0e3
	bl       ResourceRefRelease       ; 0223E0A4 3e2bf9eb
	ldr      r0, [pc, #8]             ; 0223E0A8 08009fe5
	mov      r1, #0                   ; 0223E0AC 0010a0e3
	str      r1, [r0]                 ; 0223E0B0 001080e5
	pop      {r4, pc}                 ; 0223E0B4 1080bde8
	.word    0x02263920          ; 0223E0B8
	.word    0x02173614          ; 0223E0BC


Ov0Sub_0223E0C0::
; Leaf function (calls nothing)
; arm at 0x0223E0C0, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0223E0C0 10009fe5
	ldr      r0, [r0]                 ; 0223E0C4 000090e5
	cmp      r0, #0                   ; 0223E0C8 000050e3
	moveq    r0, #1                   ; 0223E0CC 0100a003
	movne    r0, #0                   ; 0223E0D0 0000a013
	bx       lr                       ; 0223E0D4 1eff2fe1
	.word    0x02263920          ; 0223E0D8


Sub_0223E0DC::
; Leaf function (calls nothing)
; arm at 0x0223E0DC, 0x64 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0223E0DC 70402de9
	ldr      r4, [pc, #0x4c]          ; 0223E0E0 4c409fe5
	mov      r6, r0                   ; 0223E0E4 0060a0e1
	ldr      r0, [r4, #4]             ; 0223E0E8 040094e5
	cmp      r0, #0                   ; 0223E0EC 000050e3
	popne    {r4, r5, r6, pc}         ; 0223E0F0 7080bd18
	; func pointer
	ldr      r0, [pc, #0x3c]          ; 0223E0F4 3c009fe5
	mov      r1, #0x200               ; 0223E0F8 021ca0e3
	bl       TaskCreate               ; 0223E0FC caebf8eb
	mov      r1, #0                   ; 0223E100 0010a0e3
	; func pointer
	ldr      r2, [pc, #0x30]          ; 0223E104 30209fe5
	mov      r5, r0                   ; 0223E108 0050a0e1
	str      r2, [r5, #0x10]          ; 0223E10C 102085e5
	str      r1, [r5, #0x20]          ; 0223E110 201085e5
	sub      r0, r1, #1               ; 0223E114 010041e2
	str      r0, [r5, #0x24]          ; 0223E118 240085e5
	str      r6, [r5, #0x1c]          ; 0223E11C 1c6085e5
	str      r1, [r5, #0x28]          ; 0223E120 281085e5
	bl       Thunk_0207A148           ; 0223E124 07f0f8eb
	str      r0, [r5, #0x94]          ; 0223E128 940085e5
	str      r5, [r4, #4]             ; 0223E12C 045084e5
	pop      {r4, r5, r6, pc}         ; 0223E130 7080bde8
	.word    0x02263928          ; 0223E134
	; func pointer -> Sub_0223E140
	.word    0x0223E140          ; 0223E138
	; func pointer -> Sub_0223E718
	.word    0x0223E718          ; 0223E13C


Sub_0223E140::
; Contains a loop
; arm at 0x0223E140, 0x54C bytes
; calls: Sub_0223E68C, Sub_0223E8D8, Sub_0223E9A4, Memcpy_0223EC5C, Sub_022474D8, Sub_02240954, Sub_02240A78, Sub_0223E964 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0223E140 f8412de9
	sub      sp, sp, #0x54            ; 0223E144 54d04de2
	mov      r6, #0xc8                ; 0223E148 c860a0e3
	mov      r4, #1                   ; 0223E14C 0140a0e3
	mov      r5, #0                   ; 0223E150 0050a0e3
	bl       TaskGetCurrent           ; 0223E154 f9ebf8eb
	mov      r7, r0                   ; 0223E158 0070a0e1
	ldr      r0, [r7, #0x28]          ; 0223E15C 280097e5
	cmp      r0, #0                   ; 0223E160 000050e3
	subne    r0, r0, #1               ; 0223E164 01004012
	addne    sp, sp, #0x54            ; 0223E168 54d08d12
	strne    r0, [r7, #0x28]          ; 0223E16C 28008715
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 0223E170 f881bd18
	ldr      r1, [r7, #0x24]          ; 0223E174 241097e5
	mvn      r0, #0                   ; 0223E178 0000e0e3
	cmp      r1, r0                   ; 0223E17C 000051e1
	strne    r1, [r7, #0x20]          ; 0223E180 20108715
	strne    r0, [r7, #0x24]          ; 0223E184 24008715
	ldr      r1, [r7, #0x20]          ; 0223E188 201097e5
	cmp      r1, #0x320               ; 0223E18C 320e51e3
	bgt      .loc_0223E21C            ; 0223E190 210000ca
	bge      .loc_0223E490            ; 0223E194 bd0000aa
	cmp      r1, #0x190               ; 0223E198 190e51e3
	bgt      .loc_0223E1DC            ; 0223E19C 0e0000ca
	bge      .loc_0223E668            ; 0223E1A0 300100aa
	cmp      r1, #0                   ; 0223E1A4 000051e3
	bgt      .loc_0223E1B4            ; 0223E1A8 010000ca
	beq      .loc_0223E278            ; 0223E1AC 3100000a
	b        .loc_0223E668            ; 0223E1B0 2c0100ea
.loc_0223E1B4:
	cmp      r1, #0xca                ; 0223E1B4 ca0051e3
	bgt      .loc_0223E668            ; 0223E1B8 2a0100ca
	cmp      r1, #0xc8                ; 0223E1BC c80051e3
	blt      .loc_0223E668            ; 0223E1C0 280100ba
	beq      .loc_0223E290            ; 0223E1C4 3100000a
	cmp      r1, #0xc9                ; 0223E1C8 c90051e3
	beq      .loc_0223E2D4            ; 0223E1CC 4000000a
	cmp      r1, #0xca                ; 0223E1D0 ca0051e3
	beq      .loc_0223E2F0            ; 0223E1D4 4500000a
	b        .loc_0223E668            ; 0223E1D8 220100ea
.loc_0223E1DC:
	ldr      r8, [pc, #0x490]         ; 0223E1DC 90849fe5
	cmp      r1, r8                   ; 0223E1E0 080051e1
	bgt      .loc_0223E1F8            ; 0223E1E4 030000ca
	bge      .loc_0223E370            ; 0223E1E8 600000aa
	cmp      r1, #0x258               ; 0223E1EC 960f51e3
	beq      .loc_0223E350            ; 0223E1F0 5600000a
	b        .loc_0223E668            ; 0223E1F4 1b0100ea
.loc_0223E1F8:
	add      r0, r8, #1               ; 0223E1F8 010088e2
	sub      r0, r1, r0               ; 0223E1FC 000041e0
	cmp      r0, #3                   ; 0223E200 030050e3
	addls    pc, pc, r0, lsl #2       ; 0223E204 00f18f90
	b        .loc_0223E668            ; 0223E208 160100ea
.loc_0223E20C:
	b        .loc_0223E38C            ; 0223E20C 5e0000ea
.loc_0223E210:
	b        .loc_0223E3E0            ; 0223E210 720000ea
.loc_0223E214:
	b        .loc_0223E418            ; 0223E214 7f0000ea
.loc_0223E218:
	b        .loc_0223E478            ; 0223E218 960000ea
.loc_0223E21C:
	cmp      r1, #0x3e8               ; 0223E21C fa0f51e3
	bgt      .loc_0223E24C            ; 0223E220 090000ca
	bge      .loc_0223E520            ; 0223E224 bd0000aa
	ldr      r0, [pc, #0x448]         ; 0223E228 48049fe5
	cmp      r1, r0                   ; 0223E22C 000051e1
	bgt      .loc_0223E23C            ; 0223E230 010000ca
	beq      .loc_0223E49C            ; 0223E234 9800000a
	b        .loc_0223E668            ; 0223E238 0a0100ea
.loc_0223E23C:
	add      r0, r0, #1               ; 0223E23C 010080e2
	cmp      r1, r0                   ; 0223E240 000051e1
	beq      .loc_0223E4D0            ; 0223E244 a100000a
	b        .loc_0223E668            ; 0223E248 060100ea
.loc_0223E24C:
	cmp      r1, #0x4b0               ; 0223E24C 4b0e51e3
	bgt      .loc_0223E268            ; 0223E250 040000ca
	bge      .loc_0223E640            ; 0223E254 f90000aa
	ldr      r4, [pc, #0x41c]         ; 0223E258 1c449fe5
	cmp      r1, r4                   ; 0223E25C 040051e1
	beq      .loc_0223E5F4            ; 0223E260 e300000a
	b        .loc_0223E668            ; 0223E264 ff0000ea
.loc_0223E268:
	ldr      r0, [pc, #0x410]         ; 0223E268 10049fe5
	cmp      r1, r0                   ; 0223E26C 000051e1
	beq      .loc_0223E644            ; 0223E270 f300000a
	b        .loc_0223E668            ; 0223E274 fb0000ea
.loc_0223E278:
	mov      r0, r7                   ; 0223E278 0700a0e1
	bl       Sub_0223E68C             ; 0223E27C 020100eb
	mov      r0, #0                   ; 0223E280 0000a0e3
	bl       MusicPlay                ; 0223E284 5537f9eb
.loc_0223E288:
	str      r6, [r7, #0x24]          ; 0223E288 246087e5
	b        .loc_0223E668            ; 0223E28C f50000ea
.loc_0223E290:
	mov      r0, r7                   ; 0223E290 0700a0e1
	mov      r1, #0x5e                ; 0223E294 5e10a0e3
	bl       Sub_0223E8D8             ; 0223E298 8e0100eb
	mov      r0, r7                   ; 0223E29C 0700a0e1
	bl       Sub_0223E9A4             ; 0223E2A0 bf0100eb
	ldr      r0, [r7, #0x1c]          ; 0223E2A4 1c0097e5
	tst      r0, #1                   ; 0223E2A8 010010e3
	bne      .loc_0223E2C4            ; 0223E2AC 0400001a
	mov      r1, #0                   ; 0223E2B0 0010a0e3
	mov      r2, r1                   ; 0223E2B4 0120a0e1
	mov      r0, #3                   ; 0223E2B8 0300a0e3
	mov      r3, #0xa                 ; 0223E2BC 0a30a0e3
	bl       ScreenEffectStart        ; 0223E2C0 49edf8eb
.loc_0223E2C4:
	ldr      r0, [r7, #0x1c]          ; 0223E2C4 1c0097e5
	bic      r0, r0, #1               ; 0223E2C8 0100c0e3
	str      r0, [r7, #0x1c]          ; 0223E2CC 1c0087e5
	b        .loc_0223E468            ; 0223E2D0 640000ea
.loc_0223E2D4:
	mov      r0, #3                   ; 0223E2D4 0300a0e3
	bl       ScreenEffectIsIdle       ; 0223E2D8 90edf8eb
	cmp      r0, #0                   ; 0223E2DC 000050e3
	beq      .loc_0223E668            ; 0223E2E0 e000000a
	ldr      r0, [r7, #0x84]          ; 0223E2E4 840097e5
	bl       Sub_02098860             ; 0223E2E8 5c69f9eb
	b        .loc_0223E468            ; 0223E2EC 5d0000ea
.loc_0223E2F0:
	ldr      r0, [r7, #0x84]          ; 0223E2F0 840097e5
	bl       Sub_020988B4             ; 0223E2F4 6e69f9eb
	cmp      r0, #0                   ; 0223E2F8 000050e3
	beq      .loc_0223E340            ; 0223E2FC 0f00000a
	ldr      r1, [r7, #0x50]          ; 0223E300 501097e5
	cmp      r1, #0                   ; 0223E304 000051e3
	beq      .loc_0223E328            ; 0223E308 0600000a
	cmp      r1, #1                   ; 0223E30C 010051e3
	beq      .loc_0223E330            ; 0223E310 0600000a
	ldr      r0, [pc, #0x368]         ; 0223E314 68039fe5
	cmp      r1, r0                   ; 0223E318 000051e1
	moveq    r0, #0x3e8               ; 0223E31C fa0fa003
	streq    r0, [r7, #0x24]          ; 0223E320 24008705
	b        .loc_0223E668            ; 0223E324 cf0000ea
.loc_0223E328:
	mov      r0, #0x258               ; 0223E328 960fa0e3
	b        .loc_0223E63C            ; 0223E32C c20000ea
.loc_0223E330:
	mov      r0, r7                   ; 0223E330 0700a0e1
	bl       Memcpy_0223EC5C          ; 0223E334 480200eb
	mov      r0, #0x320               ; 0223E338 320ea0e3
	b        .loc_0223E63C            ; 0223E33C be0000ea
.loc_0223E340:
	ldr      r0, [r7, #0x84]          ; 0223E340 840097e5
	bl       Sub_020988E8             ; 0223E344 6769f9eb
	str      r0, [r7, #0x40]          ; 0223E348 400087e5
	b        .loc_0223E668            ; 0223E34C c50000ea
.loc_0223E350:
	rsb      r0, r8, #0x258           ; 0223E350 960f68e2
	bl       SoundEffectIsPlaying     ; 0223E354 1938f9eb
	cmp      r0, #0                   ; 0223E358 000050e3
	bne      .loc_0223E668            ; 0223E35C c100001a
	mov      r0, r7                   ; 0223E360 0700a0e1
	bl       Memcpy_0223EC5C          ; 0223E364 3c0200eb
	bl       Sub_022474D8             ; 0223E368 5a2400eb
	b        .loc_0223E468            ; 0223E36C 3d0000ea
.loc_0223E370:
	mov      r0, r7                   ; 0223E370 0700a0e1
	mov      r1, #0x5f                ; 0223E374 5f10a0e3
	bl       Sub_0223E8D8             ; 0223E378 560100eb
	ldr      r1, [r7, #0x90]          ; 0223E37C 901097e5
	add      r0, r7, #0x90            ; 0223E380 900087e2
	bl       Sub_02240954             ; 0223E384 720900eb
	b        .loc_0223E468            ; 0223E388 360000ea
.loc_0223E38C:
	bl       Sub_02240A78             ; 0223E38C b90900eb
	cmp      r0, #0                   ; 0223E390 000050e3
	beq      .loc_0223E668            ; 0223E394 b300000a
	ldr      r1, [r7, #0x90]          ; 0223E398 901097e5
	rsb      r0, r8, #0x258           ; 0223E39C 960f68e2
	cmp      r1, r0                   ; 0223E3A0 000051e1
	mov      r1, #1                   ; 0223E3A4 0110a0e3
	bne      .loc_0223E3D4            ; 0223E3A8 0900001a
	ldr      r0, [r7, #0x1c]          ; 0223E3AC 1c0097e5
	mov      r4, #0x12                ; 0223E3B0 1240a0e3
	orr      r0, r0, #1               ; 0223E3B4 010080e3
	str      r0, [r7, #0x1c]          ; 0223E3B8 1c0087e5
	str      r5, [sp]                 ; 0223E3BC 00508de5
	add      r0, r7, #0x54            ; 0223E3C0 540087e2
	mov      r2, #2                   ; 0223E3C4 0220a0e3
	mov      r3, #0xf                 ; 0223E3C8 0f30a0e3
	str      r4, [sp, #4]             ; 0223E3CC 04408de5
	b        .loc_0223E518            ; 0223E3D0 500000ea
.loc_0223E3D4:
	mov      r0, #3                   ; 0223E3D4 0300a0e3
.loc_0223E3D8:
	mov      r2, #0                   ; 0223E3D8 0020a0e3
	b        .loc_0223E460            ; 0223E3DC 1f0000ea
.loc_0223E3E0:
	mov      r0, #3                   ; 0223E3E0 0300a0e3
	bl       ScreenEffectIsIdle       ; 0223E3E4 4dedf8eb
	cmp      r0, #0                   ; 0223E3E8 000050e3
	beq      .loc_0223E668            ; 0223E3EC 9d00000a
	mov      r0, r7                   ; 0223E3F0 0700a0e1
	bl       Memcpy_0223EC5C          ; 0223E3F4 180200eb
	bl       Sub_022474D8             ; 0223E3F8 362400eb
	mov      r0, r7                   ; 0223E3FC 0700a0e1
	bl       Sub_0223E964             ; 0223E400 570100eb
	bl       Display_02083B54         ; 0223E404 d215f9eb
	ldr      r0, [r7, #0x90]          ; 0223E408 900097e5
	add      r1, r7, #0x88            ; 0223E40C 881087e2
	bl       Sub_0223FF94             ; 0223E410 df0600eb
	b        .loc_0223E468            ; 0223E414 130000ea
.loc_0223E418:
	bl       Sub_02240914             ; 0223E418 3d0900eb
	cmp      r0, #0                   ; 0223E41C 000050e3
	beq      .loc_0223E668            ; 0223E420 9000000a
	mov      r0, #0xd                 ; 0223E424 0d00a0e3
	bl       ModeChange               ; 0223E428 b715f9eb
	mov      r0, r7                   ; 0223E42C 0700a0e1
	bl       Sub_0223E768             ; 0223E430 cc0000eb
	mov      r0, r7                   ; 0223E434 0700a0e1
	mov      r1, #0x5f                ; 0223E438 5f10a0e3
	bl       Sub_0223E8D8             ; 0223E43C 250100eb
	ldr      r0, [r7, #0x88]          ; 0223E440 880097e5
	cmp      r0, #0                   ; 0223E444 000050e3
	ldrne    r0, [pc, #0x230]         ; 0223E448 30029f15
	strne    r0, [r7, #0x24]          ; 0223E44C 24008715
	bne      .loc_0223E668            ; 0223E450 8400001a
	mov      r1, #0                   ; 0223E454 0010a0e3
	mov      r2, r1                   ; 0223E458 0120a0e1
	mov      r0, #3                   ; 0223E45C 0300a0e3
.loc_0223E460:
	mov      r3, #0xa                 ; 0223E460 0a30a0e3
	bl       ScreenEffectStart        ; 0223E464 e0ecf8eb
.loc_0223E468:
	ldr      r0, [r7, #0x20]          ; 0223E468 200097e5
	add      r0, r0, #1               ; 0223E46C 010080e2
.loc_0223E470:
	str      r0, [r7, #0x24]          ; 0223E470 240087e5
	b        .loc_0223E668            ; 0223E474 7b0000ea
.loc_0223E478:
	mov      r0, #3                   ; 0223E478 0300a0e3
	bl       ScreenEffectIsIdle       ; 0223E47C 27edf8eb
	cmp      r0, #0                   ; 0223E480 000050e3
	movne    r0, #0x258               ; 0223E484 960fa013
	strne    r0, [r7, #0x24]          ; 0223E488 24008715
	b        .loc_0223E668            ; 0223E48C 750000ea
.loc_0223E490:
	mov      r0, #3                   ; 0223E490 0300a0e3
	mov      r1, #1                   ; 0223E494 0110a0e3
	b        .loc_0223E3D8            ; 0223E498 ceffffea
.loc_0223E49C:
	mov      r0, #3                   ; 0223E49C 0300a0e3
	bl       ScreenEffectIsIdle       ; 0223E4A0 1eedf8eb
	cmp      r0, #0                   ; 0223E4A4 000050e3
	beq      .loc_0223E668            ; 0223E4A8 6e00000a
	mov      r0, r7                   ; 0223E4AC 0700a0e1
	bl       Memcpy_0223EC5C          ; 0223E4B0 e90100eb
	bl       Sub_022474D8             ; 0223E4B4 072400eb
	mov      r0, r7                   ; 0223E4B8 0700a0e1
	bl       Sub_0223E964             ; 0223E4BC 280100eb
	bl       Display_02083B54         ; 0223E4C0 a315f9eb
	mov      r0, r7                   ; 0223E4C4 0700a0e1
	bl       Sub_0223EC9C             ; 0223E4C8 f30100eb
	b        .loc_0223E468            ; 0223E4CC e5ffffea
.loc_0223E4D0:
	mov      r0, r7                   ; 0223E4D0 0700a0e1
	bl       Sub_0223ECB4             ; 0223E4D4 f60100eb
	cmp      r0, #0                   ; 0223E4D8 000050e3
	beq      .loc_0223E668            ; 0223E4DC 6100000a
	mov      r0, #0xd                 ; 0223E4E0 0d00a0e3
	bl       ModeChange               ; 0223E4E4 8815f9eb
	mov      r0, r7                   ; 0223E4E8 0700a0e1
	bl       Sub_0223E768             ; 0223E4EC 9d0000eb
	mov      r0, r7                   ; 0223E4F0 0700a0e1
	mov      r1, #0x5e                ; 0223E4F4 5e10a0e3
	bl       Sub_0223E8D8             ; 0223E4F8 f60000eb
	str      r5, [sp]                 ; 0223E4FC 00508de5
	mov      r0, #0x12                ; 0223E500 1200a0e3
	str      r0, [sp, #4]             ; 0223E504 04008de5
	add      r0, r7, #0x54            ; 0223E508 540087e2
	mov      r1, #1                   ; 0223E50C 0110a0e3
	mov      r2, #2                   ; 0223E510 0220a0e3
	mov      r3, #0xf                 ; 0223E514 0f30a0e3
.loc_0223E518:
	bl       Sub_02247170             ; 0223E518 142300eb
	b        .loc_0223E288            ; 0223E51C 59ffffea
.loc_0223E520:
	mov      r0, r7                   ; 0223E520 0700a0e1
	bl       Memcpy_0223EC5C          ; 0223E524 cc0100eb
	ldr      r6, [pc, #0x158]         ; 0223E528 58619fe5
	mov      r0, r6                   ; 0223E52C 0600a0e1
	bl       MsgSetupPack3Slot6       ; 0223E530 d61ffbeb
	mov      r0, #3                   ; 0223E534 0300a0e3
	mov      r1, #0x40                ; 0223E538 4010a0e3
	bl       Sub_020A5494             ; 0223E53C d49bf9eb
	mov      r5, r0                   ; 0223E540 0050a0e1
	mov      r0, r6                   ; 0223E544 0600a0e1
	bl       Format_021064D8          ; 0223E548 e21ffbeb
	mov      r1, r0                   ; 0223E54C 0010a0e1
	mov      r0, r5                   ; 0223E550 0500a0e1
	bl       ScriptSub_020A5558       ; 0223E554 ff9bf9eb
	add      r0, r6, #5               ; 0223E558 050086e2
	bl       Format_021064D8          ; 0223E55C dd1ffbeb
	mov      r1, r0                   ; 0223E560 0010a0e1
	mov      r0, r5                   ; 0223E564 0500a0e1
	bl       ScriptSub_020A5558       ; 0223E568 fa9bf9eb
	add      r0, r6, #0xa             ; 0223E56C 0a0086e2
	bl       Format_021064D8          ; 0223E570 d81ffbeb
	mov      r1, r0                   ; 0223E574 0010a0e1
	mov      r0, r5                   ; 0223E578 0500a0e1
	bl       ScriptSub_020A5558       ; 0223E57C f59bf9eb
	mov      r1, #0                   ; 0223E580 0010a0e3
	sub      r0, r1, #1               ; 0223E584 010041e2
	str      r0, [sp, #0x10]          ; 0223E588 10008de5
	add      r0, r7, #0x8c            ; 0223E58C 8c0087e2
	str      r0, [sp, #0x2c]          ; 0223E590 2c008de5
	mov      r0, #0x40000001          ; 0223E594 0501a0e3
	str      r0, [sp, #0x30]          ; 0223E598 30008de5
	mov      r0, #0xb                 ; 0223E59C 0b00a0e3
	strb     r0, [sp, #0x14]          ; 0223E5A0 1400cde5
	mov      r0, #0xc                 ; 0223E5A4 0c00a0e3
	strb     r0, [sp, #0x15]          ; 0223E5A8 1500cde5
	mov      r0, #0xd                 ; 0223E5AC 0d00a0e3
	strb     r0, [sp, #0x16]          ; 0223E5B0 1600cde5
	mov      r0, r5                   ; 0223E5B4 0500a0e1
	str      r4, [sp, #0x1c]          ; 0223E5B8 1c408de5
	str      r5, [sp, #0x34]          ; 0223E5BC 34508de5
	str      r1, [sp, #8]             ; 0223E5C0 08108de5
	str      r1, [sp, #0xc]           ; 0223E5C4 0c108de5
	str      r1, [sp, #0x18]          ; 0223E5C8 18108de5
	bl       Thunk_020A55F8           ; 0223E5CC 099cf9eb
	mov      r1, r4                   ; 0223E5D0 0410a0e1
	mov      r4, r0                   ; 0223E5D4 0040a0e1
	mov      r0, r5                   ; 0223E5D8 0500a0e1
	bl       ScriptSub_020A55EC       ; 0223E5DC 029cf9eb
	mov      r2, r0                   ; 0223E5E0 0020a0e1
	mov      r1, r4                   ; 0223E5E4 0410a0e1
	add      r0, sp, #8               ; 0223E5E8 08008de2
	bl       MsgWindowOpen            ; 0223E5EC 336af9eb
	b        .loc_0223E468            ; 0223E5F0 9cffffea
.loc_0223E5F4:
	bl       MsgWindowIsClosed        ; 0223E5F4 5b71f9eb
	cmp      r0, #0                   ; 0223E5F8 000050e3
	beq      .loc_0223E668            ; 0223E5FC 1900000a
	ldr      r0, [r7, #0x8c]          ; 0223E600 8c0097e5
	cmp      r0, #0                   ; 0223E604 000050e3
	ldrne    r0, [r7, #0x1c]          ; 0223E608 1c009715
	orrne    r0, r0, #1               ; 0223E60C 01008013
	strne    r0, [r7, #0x1c]          ; 0223E610 1c008715
	strne    r6, [r7, #0x24]          ; 0223E614 24608715
	bne      .loc_0223E668            ; 0223E618 1200001a
	rsb      r0, r4, #0x3e8           ; 0223E61C fa0f64e2
	bl       MusicStop                ; 0223E620 aa36f9eb
	mov      r0, #3                   ; 0223E624 0300a0e3
	mov      r1, #1                   ; 0223E628 0110a0e3
	mov      r2, #0                   ; 0223E62C 0020a0e3
	mov      r3, #0x1e                ; 0223E630 1e30a0e3
	bl       ScreenEffectStart        ; 0223E634 6cecf8eb
	ldr      r0, [pc, #0x40]          ; 0223E638 40009fe5
.loc_0223E63C:
	b        .loc_0223E470            ; 0223E63C 8bffffea
.loc_0223E640:
	b        .loc_0223E288            ; 0223E640 10ffffea
.loc_0223E644:
	mov      r0, #3                   ; 0223E644 0300a0e3
	bl       ScreenEffectIsIdle       ; 0223E648 b4ecf8eb
	cmp      r0, #0                   ; 0223E64C 000050e3
	beq      .loc_0223E668            ; 0223E650 0400000a
	bl       MusicIsPlaying           ; 0223E654 c036f9eb
	cmp      r0, #0                   ; 0223E658 000050e3
	bne      .loc_0223E668            ; 0223E65C 0100001a
	mov      r0, r7                   ; 0223E660 0700a0e1
	bl       TaskDelete               ; 0223E664 abeaf8eb
.loc_0223E668:
	bl       Sub_02247350             ; 0223E668 382300eb
	add      sp, sp, #0x54            ; 0223E66C 54d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0223E670 f881bde8
	.word    0x00000259          ; 0223E674
	.word    0x00000321          ; 0223E678
	.word    0x000003E9          ; 0223E67C
	.word    0x00002710          ; 0223E680
	.word    0x0000270F          ; 0223E684
	.word    0x00001010          ; 0223E688


Sub_0223E68C::
; General logic (not yet identified)
; arm at 0x0223E68C, 0x8C bytes
; calls: Sub_0223E768, Sub_0223E8D8, Sub_02247170
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0223E68C 38402de9
	sub      sp, sp, #8               ; 0223E690 08d04de2
	mov      r4, #0xd                 ; 0223E694 0d40a0e3
	mov      r5, r0                   ; 0223E698 0050a0e1
	mov      r0, r4                   ; 0223E69C 0400a0e1
	bl       ModeChange               ; 0223E6A0 1915f9eb
	ldr      r0, [pc, #0x68]          ; 0223E6A4 68009fe5
	bl       MsgSetupPack3Slot6       ; 0223E6A8 781ffbeb
	sub      r1, r4, #0xe             ; 0223E6AC 0e1044e2
	mov      r0, r5                   ; 0223E6B0 0500a0e1
	str      r1, [r5, #0x3c]          ; 0223E6B4 3c1085e5
	bl       Sub_0223E768             ; 0223E6B8 2a0000eb
	mov      r0, r5                   ; 0223E6BC 0500a0e1
	mov      r1, #0x5e                ; 0223E6C0 5e10a0e3
	bl       Sub_0223E8D8             ; 0223E6C4 830000eb
	mov      r0, #6                   ; 0223E6C8 0600a0e3
	bl       ResourceRefAcquire       ; 0223E6CC 9629f9eb
	mov      r4, #0                   ; 0223E6D0 0040a0e3
	mov      r0, r4                   ; 0223E6D4 0400a0e1
	bl       ResourceRefAcquire       ; 0223E6D8 9329f9eb
	mov      r0, #4                   ; 0223E6DC 0400a0e3
	bl       ResourceRefAcquire       ; 0223E6E0 9129f9eb
	str      r4, [r5, #0x40]          ; 0223E6E4 404085e5
	str      r4, [sp]                 ; 0223E6E8 00408de5
	mov      r0, #0x12                ; 0223E6EC 1200a0e3
	str      r0, [sp, #4]             ; 0223E6F0 04008de5
	add      r0, r5, #0x54            ; 0223E6F4 540085e2
	mov      r1, #1                   ; 0223E6F8 0110a0e3
	mov      r2, #2                   ; 0223E6FC 0220a0e3
	mov      r3, #0xf                 ; 0223E700 0f30a0e3
	bl       Sub_02247170             ; 0223E704 992200eb
	str      r4, [r5, #0x90]          ; 0223E708 904085e5
	add      sp, sp, #8               ; 0223E70C 08d08de2
	pop      {r3, r4, r5, pc}         ; 0223E710 3880bde8
	.word    0x00001010          ; 0223E714


Sub_0223E718::
; General logic (not yet identified)
; arm at 0x0223E718, 0x50 bytes
; calls: Memcpy_0223EC5C, Sub_022474D8, Sub_0223E964
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0223E718 10402de9
	bl       TaskGetCurrent           ; 0223E71C 87eaf8eb
	mov      r4, r0                   ; 0223E720 0040a0e1
	bl       Memcpy_0223EC5C          ; 0223E724 4c0100eb
	bl       Sub_022474D8             ; 0223E728 6a2300eb
	mov      r0, r4                   ; 0223E72C 0400a0e1
	bl       Sub_0223E964             ; 0223E730 8b0000eb
	mov      r0, #6                   ; 0223E734 0600a0e3
	bl       ResourceRefRelease       ; 0223E738 9929f9eb
	mov      r4, #0                   ; 0223E73C 0040a0e3
	mov      r0, r4                   ; 0223E740 0400a0e1
	bl       ResourceRefRelease       ; 0223E744 9629f9eb
	mov      r0, #4                   ; 0223E748 0400a0e3
	bl       ResourceRefRelease       ; 0223E74C 9429f9eb
	bl       Thunk_02106530           ; 0223E750 761ffbeb
	bl       Display_02083B54         ; 0223E754 fe14f9eb
	ldr      r0, [pc, #4]             ; 0223E758 04009fe5
	str      r4, [r0, #4]             ; 0223E75C 044080e5
	pop      {r4, pc}                 ; 0223E760 1080bde8
	.word    0x02263928          ; 0223E764


Sub_0223E768::
; Leaf function (calls nothing)
; arm at 0x0223E768, 0x170 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0223E768 f0472de9
	sub      sp, sp, #0x18            ; 0223E76C 18d04de2
	; ptr 0x02260988
	ldr      r1, [pc, #0x15c]         ; 0223E770 5c119fe5
	mov      r4, #0x40                ; 0223E774 4040a0e3
	ldrh     r3, [r1]                 ; 0223E778 b030d1e1
	ldrh     r2, [r1, #2]             ; 0223E77C b220d1e1
	mov      r8, r0                   ; 0223E780 0080a0e1
	strh     r3, [sp, #0x10]          ; 0223E784 b031cde1
	strh     r2, [sp, #0x12]          ; 0223E788 b221cde1
	ldrh     r2, [r1, #4]             ; 0223E78C b420d1e1
	ldrh     r1, [r1, #6]             ; 0223E790 b610d1e1
	add      r6, sp, #0xc             ; 0223E794 0c608de2
	mov      r5, #0                   ; 0223E798 0050a0e3
	mov      r0, r4                   ; 0223E79C 0400a0e1
	strh     r2, [sp, #0x14]          ; 0223E7A0 b421cde1
	strh     r1, [sp, #0x16]          ; 0223E7A4 b611cde1
	strh     r5, [r6]                 ; 0223E7A8 b050c6e1
	strh     r5, [r6, #2]             ; 0223E7AC b250c6e1
	add      r7, sp, #0x10            ; 0223E7B0 10708de2
	bl       ImageLoad                ; 0223E7B4 5b26f9eb
	mov      sb, #0x41                ; 0223E7B8 4190a0e3
	mov      r0, sb                   ; 0223E7BC 0900a0e1
	bl       ImageLoad                ; 0223E7C0 5826f9eb
	mov      r0, #0x42                ; 0223E7C4 4200a0e3
	bl       ImageLoad                ; 0223E7C8 5626f9eb
	mov      r0, #0x43                ; 0223E7CC 4300a0e3
	bl       ImageLoad                ; 0223E7D0 5426f9eb
	mov      r0, r4                   ; 0223E7D4 0400a0e1
	bl       Sub_02088154             ; 0223E7D8 5d26f9eb
	mov      sl, #3                   ; 0223E7DC 03a0a0e3
	mov      r1, r0                   ; 0223E7E0 0010a0e1
	mov      r0, sl                   ; 0223E7E4 0a00a0e1
	bl       Sub_02080DF8             ; 0223E7E8 8209f9eb
	strh     r0, [r8, #0x30]          ; 0223E7EC b003c8e1
	mov      r0, sb                   ; 0223E7F0 0900a0e1
	bl       Sub_02088154             ; 0223E7F4 5626f9eb
	mov      r1, r0                   ; 0223E7F8 0010a0e1
	mov      r0, sl                   ; 0223E7FC 0a00a0e1
	bl       Sub_02080DF8             ; 0223E800 7c09f9eb
	strh     r0, [r8, #0x34]          ; 0223E804 b403c8e1
	mov      r0, r4                   ; 0223E808 0400a0e1
	bl       Sub_02088154             ; 0223E80C 5026f9eb
	mov      r1, r0                   ; 0223E810 0010a0e1
	mov      r0, sl                   ; 0223E814 0a00a0e1
	bl       Sub_02080E48             ; 0223E818 8a09f9eb
	strh     r0, [r8, #0x32]          ; 0223E81C b203c8e1
	mov      r0, sb                   ; 0223E820 0900a0e1
	bl       Sub_02088154             ; 0223E824 4a26f9eb
	mov      r1, r0                   ; 0223E828 0010a0e1
	mov      r0, sl                   ; 0223E82C 0a00a0e1
	bl       Sub_02080E48             ; 0223E830 8409f9eb
	strh     r0, [r8, #0x36]          ; 0223E834 b603c8e1
	mov      sb, #0xe                 ; 0223E838 0e90a0e3
	str      sb, [sp]                 ; 0223E83C 00908de5
	str      r7, [sp, #4]             ; 0223E840 04708de5
	str      r6, [sp, #8]             ; 0223E844 08608de5
	ldrh     r3, [r8, #0x30]          ; 0223E848 b033d8e1
	mov      r0, r5                   ; 0223E84C 0500a0e1
	mov      r1, sl                   ; 0223E850 0a10a0e1
	mov      r2, r4                   ; 0223E854 0420a0e1
	bl       Sub_02087A48             ; 0223E858 7a24f9eb
	str      sb, [sp]                 ; 0223E85C 00908de5
	str      r7, [sp, #4]             ; 0223E860 04708de5
	str      r6, [sp, #8]             ; 0223E864 08608de5
	mov      sb, #1                   ; 0223E868 0190a0e3
	ldrh     r3, [r8, #0x32]          ; 0223E86C b233d8e1
	mov      r1, sl                   ; 0223E870 0a10a0e1
	mov      r2, r4                   ; 0223E874 0420a0e1
	mov      r0, sb                   ; 0223E878 0900a0e1
	bl       Sub_02087A48             ; 0223E87C 7124f9eb
	mov      r7, #0xa000              ; 0223E880 0a7aa0e3
	str      r7, [sp]                 ; 0223E884 00708de5
	mov      r6, #0xe8                ; 0223E888 e860a0e3
	mov      r4, #8                   ; 0223E88C 0840a0e3
	str      r5, [sp, #4]             ; 0223E890 04508de5
	mov      r0, #4                   ; 0223E894 0400a0e3
	mov      r1, r6                   ; 0223E898 0610a0e1
	mov      r2, r4                   ; 0223E89C 0420a0e1
	mov      r3, sb                   ; 0223E8A0 0930a0e1
	bl       PaletteAnimStart         ; 0223E8A4 0231f9eb
	str      r0, [r8, #0x7c]          ; 0223E8A8 7c0088e5
	str      r7, [sp]                 ; 0223E8AC 00708de5
	mov      r1, r6                   ; 0223E8B0 0610a0e1
	mov      r2, r4                   ; 0223E8B4 0420a0e1
	mov      r3, sb                   ; 0223E8B8 0930a0e1
	mov      r0, #6                   ; 0223E8BC 0600a0e3
	str      r5, [sp, #4]             ; 0223E8C0 04508de5
	bl       PaletteAnimStart         ; 0223E8C4 fa30f9eb
	str      r0, [r8, #0x80]          ; 0223E8C8 800088e5
	add      sp, sp, #0x18            ; 0223E8CC 18d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0223E8D0 f087bde8
	.word    0x02260988          ; 0223E8D4


Sub_0223E8D8::
; Leaf function (calls nothing)
; arm at 0x0223E8D8, 0x68 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0223E8D8 38402de9
	sub      sp, sp, #0x28            ; 0223E8DC 28d04de2
	mov      r5, r0                   ; 0223E8E0 0050a0e1
	ldr      r0, [r5, #0x3c]          ; 0223E8E4 3c0095e5
	mov      r4, r1                   ; 0223E8E8 0140a0e1
	cmn      r0, #1                   ; 0223E8EC 010070e3
	beq      .loc_0223E8F8            ; 0223E8F0 0000000a
	bl       ObjDestroy               ; 0223E8F4 2a19f9eb
.loc_0223E8F8:
	ldr      r1, [pc, #0x3c]          ; 0223E8F8 3c109fe5
	mov      r3, #0                   ; 0223E8FC 0030a0e3
	str      r1, [sp, #4]             ; 0223E900 04108de5
	add      ip, sp, #4               ; 0223E904 04c08de2
	mov      r0, r4                   ; 0223E908 0400a0e1
	str      r3, [sp, #8]             ; 0223E90C 08308de5
	str      r3, [sp, #0xc]           ; 0223E910 0c308de5
	str      r3, [sp, #0x14]          ; 0223E914 14308de5
	strb     r3, [sp, #0x1c]          ; 0223E918 1c30cde5
	strb     r3, [sp, #0x1d]          ; 0223E91C 1d30cde5
	mov      r1, #1                   ; 0223E920 0110a0e3
	mov      r2, #2                   ; 0223E924 0220a0e3
	str      ip, [sp]                 ; 0223E928 00c08de5
	bl       ObjCreate                ; 0223E92C 1e18f9eb
	str      r0, [r5, #0x3c]          ; 0223E930 3c0085e5
	add      sp, sp, #0x28            ; 0223E934 28d08de2
	pop      {r3, r4, r5, pc}         ; 0223E938 3880bde8
	.word    0x00020065          ; 0223E93C


Sub_0223E940::
; Leaf function (calls nothing)
; arm at 0x0223E940, 0x24 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0223E940 38402de9
	mov      r5, r0                   ; 0223E944 0050a0e1
	ldr      r0, [r5, #0x3c]          ; 0223E948 3c0095e5
	mvn      r4, #0                   ; 0223E94C 0040e0e3
	cmp      r0, r4                   ; 0223E950 040050e1
	popeq    {r3, r4, r5, pc}         ; 0223E954 3880bd08
	bl       ObjDestroy               ; 0223E958 1119f9eb
	str      r4, [r5, #0x3c]          ; 0223E95C 3c4085e5
	pop      {r3, r4, r5, pc}         ; 0223E960 3880bde8


Sub_0223E964::
; General logic (not yet identified)
; arm at 0x0223E964, 0x40 bytes
; calls: Sub_0223E940
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0223E964 10402de9
	mov      r4, r0                   ; 0223E968 0040a0e1
	bl       Sub_0223E940             ; 0223E96C f3ffffeb
	ldr      r0, [r4, #0x7c]          ; 0223E970 7c0094e5
	bl       PaletteAnimStop          ; 0223E974 9131f9eb
	ldr      r0, [r4, #0x80]          ; 0223E978 800094e5
	bl       PaletteAnimStop          ; 0223E97C 8f31f9eb
	mov      r0, #0x40                ; 0223E980 4000a0e3
	bl       ImageFree                ; 0223E984 ef25f9eb
	mov      r0, #0x41                ; 0223E988 4100a0e3
	bl       ImageFree                ; 0223E98C ed25f9eb
	mov      r0, #0x42                ; 0223E990 4200a0e3
	bl       ImageFree                ; 0223E994 eb25f9eb
	mov      r0, #0x43                ; 0223E998 4300a0e3
	bl       ImageFree                ; 0223E99C e925f9eb
	pop      {r4, pc}                 ; 0223E9A0 1080bde8


Sub_0223E9A4::
; General logic (not yet identified)
; arm at 0x0223E9A4, 0x174 bytes
; calls: Sub_0223EBDC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0223E9A4 f84f2de9
	sub      sp, sp, #0x28            ; 0223E9A8 28d04de2
	ldr      r4, [pc, #0x15c]         ; 0223E9AC 5c419fe5
	mov      fp, #0                   ; 0223E9B0 00b0a0e3
	mov      r6, #0x80                ; 0223E9B4 8060a0e3
	mov      r1, #0x30                ; 0223E9B8 3010a0e3
	mov      sl, #0x65                ; 0223E9BC 65a0a0e3
	mov      r7, #1                   ; 0223E9C0 0170a0e3
	str      r1, [sp, #0xc]           ; 0223E9C4 0c108de5
	add      sb, sp, #4               ; 0223E9C8 04908de2
	str      r4, [sp, #4]             ; 0223E9CC 04408de5
	str      r6, [sp, #8]             ; 0223E9D0 08608de5
	str      fp, [sp, #0x14]          ; 0223E9D4 14b08de5
	strb     sl, [sp, #0x1c]          ; 0223E9D8 1ca0cde5
	strb     fp, [sp, #0x1d]          ; 0223E9DC 1db0cde5
	mov      r8, #0x44                ; 0223E9E0 4480a0e3
	mov      r5, r0                   ; 0223E9E4 0050a0e1
	mov      r0, r8                   ; 0223E9E8 0800a0e1
	mov      r1, fp                   ; 0223E9EC 0b10a0e1
	mov      r2, r7                   ; 0223E9F0 0720a0e1
	mov      r3, fp                   ; 0223E9F4 0b30a0e1
	str      sb, [sp]                 ; 0223E9F8 00908de5
	bl       ObjCreate                ; 0223E9FC ea17f9eb
	str      r0, [r5, #0x44]          ; 0223EA00 440085e5
	mov      r0, #0x70                ; 0223EA04 7000a0e3
	str      r6, [sp, #8]             ; 0223EA08 08608de5
	mov      r6, #3                   ; 0223EA0C 0360a0e3
	str      r0, [sp, #0xc]           ; 0223EA10 0c008de5
	str      r4, [sp, #4]             ; 0223EA14 04408de5
	str      r6, [sp, #0x14]          ; 0223EA18 14608de5
	strb     sl, [sp, #0x1c]          ; 0223EA1C 1ca0cde5
	strb     fp, [sp, #0x1d]          ; 0223EA20 1db0cde5
	mov      r0, r8                   ; 0223EA24 0800a0e1
	mov      r1, fp                   ; 0223EA28 0b10a0e1
	mov      r2, r7                   ; 0223EA2C 0720a0e1
	str      sb, [sp]                 ; 0223EA30 00908de5
	mov      r3, fp                   ; 0223EA34 0b30a0e1
	bl       ObjCreate                ; 0223EA38 db17f9eb
	str      r0, [r5, #0x48]          ; 0223EA3C 480085e5
	sub      r1, r4, #4               ; 0223EA40 041044e2
	str      r1, [sp, #4]             ; 0223EA44 04108de5
	mov      r4, #8                   ; 0223EA48 0840a0e3
	mov      r0, #0xa8                ; 0223EA4C a800a0e3
	mov      r1, #0x66                ; 0223EA50 6610a0e3
	str      r0, [sp, #0xc]           ; 0223EA54 0c008de5
	strb     r1, [sp, #0x1c]          ; 0223EA58 1c10cde5
	strb     fp, [sp, #0x1d]          ; 0223EA5C 1db0cde5
	str      r4, [sp, #8]             ; 0223EA60 08408de5
	add      r0, r0, #0xb00           ; 0223EA64 0b0c80e2
	str      sb, [sp]                 ; 0223EA68 00908de5
	mov      r1, fp                   ; 0223EA6C 0b10a0e1
	mov      r2, fp                   ; 0223EA70 0b20a0e1
	mov      r3, fp                   ; 0223EA74 0b30a0e1
	bl       ObjCreate                ; 0223EA78 cb17f9eb
	str      r0, [r5, #0x4c]          ; 0223EA7C 4c0085e5
	add      r0, r5, #0x50            ; 0223EA80 500085e2
	str      r0, [sp]                 ; 0223EA84 00008de5
	ldr      r2, [r5, #0x40]          ; 0223EA88 402095e5
	; func pointer
	ldr      r3, [pc, #0x80]          ; 0223EA8C 80309fe5
	mov      r0, r6                   ; 0223EA90 0600a0e1
	mov      r1, r6                   ; 0223EA94 0610a0e1
	bl       Sub_02097B54             ; 0223EA98 2d64f9eb
	mov      r3, r0                   ; 0223EA9C 0030a0e1
	ldr      r1, [r5, #0x44]          ; 0223EAA0 441095e5
	str      r3, [r5, #0x84]          ; 0223EAA4 843085e5
	mov      r0, fp                   ; 0223EAA8 0b00a0e1
	mov      r2, fp                   ; 0223EAAC 0b20a0e1
	bl       Sub_02098B6C             ; 0223EAB0 2d68f9eb
	ldr      r1, [r5, #0x48]          ; 0223EAB4 481095e5
	ldr      r3, [r5, #0x84]          ; 0223EAB8 843095e5
	mov      r0, r7                   ; 0223EABC 0700a0e1
	mov      r2, fp                   ; 0223EAC0 0b20a0e1
	bl       Sub_02098B6C             ; 0223EAC4 2868f9eb
	mov      r2, r4                   ; 0223EAC8 0420a0e1
	mov      r4, #2                   ; 0223EACC 0240a0e3
	ldr      r1, [r5, #0x4c]          ; 0223EAD0 4c1095e5
	ldr      r3, [r5, #0x84]          ; 0223EAD4 843095e5
	mov      r0, r4                   ; 0223EAD8 0400a0e1
	bl       Sub_02098B6C             ; 0223EADC 2268f9eb
	ldr      r1, [r5, #0x40]          ; 0223EAE0 401095e5
	mov      r0, r5                   ; 0223EAE4 0500a0e1
	bl       Sub_0223EBDC             ; 0223EAE8 3b0000eb
	ldr      r0, [r5, #0x84]          ; 0223EAEC 840095e5
	bl       Sub_02098830             ; 0223EAF0 4e67f9eb
	sub      r0, r4, #3               ; 0223EAF4 030044e2
	str      r0, [r5, #0x50]          ; 0223EAF8 500085e5
	ldr      r0, [r5, #0x1c]          ; 0223EAFC 1c0095e5
	orr      r0, r0, #4               ; 0223EB00 040080e3
	str      r0, [r5, #0x1c]          ; 0223EB04 1c0085e5
	add      sp, sp, #0x28            ; 0223EB08 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223EB0C f88fbde8
	.word    0x00020065          ; 0223EB10
	; func pointer -> Sub_0223EB18
	.word    0x0223EB18          ; 0223EB14


Sub_0223EB18::
; General logic (not yet identified)
; arm at 0x0223EB18, 0xC4 bytes
; calls: Sub_0223EBDC
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0223EB18 70402de9
	ldr      r2, [pc, #0xb0]          ; 0223EB1C b0209fe5
	mov      r5, #1                   ; 0223EB20 0150a0e3
	mov      r1, r5                   ; 0223EB24 0510a0e1
	mov      r6, r0                   ; 0223EB28 0060a0e1
	ldr      r4, [r2, #4]             ; 0223EB2C 044092e5
	bl       Sub_02098704             ; 0223EB30 f366f9eb
	cmp      r0, #0                   ; 0223EB34 000050e3
	bne      .loc_0223EB4C            ; 0223EB38 0300001a
	mov      r0, r6                   ; 0223EB3C 0600a0e1
	bl       Sub_02098730             ; 0223EB40 fa66f9eb
	cmp      r0, #0                   ; 0223EB44 000050e3
	moveq    r5, #0                   ; 0223EB48 0050a003
.loc_0223EB4C:
	mov      r0, r6                   ; 0223EB4C 0600a0e1
	mov      r1, #2                   ; 0223EB50 0210a0e3
	bl       Sub_02098704             ; 0223EB54 ea66f9eb
	cmp      r0, #0                   ; 0223EB58 000050e3
	bne      .loc_0223EB6C            ; 0223EB5C 0200001a
	ldr      r0, [r6, #8]             ; 0223EB60 080096e5
	cmp      r0, #2                   ; 0223EB64 020050e3
	bne      .loc_0223EB8C            ; 0223EB68 0700001a
.loc_0223EB6C:
	mov      r0, #2                   ; 0223EB6C 0200a0e3
	bl       SoundEffectPlay          ; 0223EB70 9735f9eb
	ldr      r0, [r6, #0x30]          ; 0223EB74 300096e5
	ldr      r1, [pc, #0x58]          ; 0223EB78 58109fe5
	bl       Sub_0209879C             ; 0223EB7C 0667f9eb
	ldr      r0, [r6, #0x30]          ; 0223EB80 300096e5
	bl       Sub_0209889C             ; 0223EB84 4467f9eb
	pop      {r4, r5, r6, pc}         ; 0223EB88 7080bde8
.loc_0223EB8C:
	cmp      r5, #0                   ; 0223EB8C 000055e3
	beq      .loc_0223EBB4            ; 0223EB90 0700000a
	mov      r0, #1                   ; 0223EB94 0100a0e3
	bl       SoundEffectPlay          ; 0223EB98 8d35f9eb
	ldr      r0, [r6, #0x30]          ; 0223EB9C 300096e5
	ldr      r1, [r6, #0xc]           ; 0223EBA0 0c1096e5
	bl       Sub_0209879C             ; 0223EBA4 fc66f9eb
	ldr      r0, [r6, #0x30]          ; 0223EBA8 300096e5
	bl       Sub_0209889C             ; 0223EBAC 3a67f9eb
	pop      {r4, r5, r6, pc}         ; 0223EBB0 7080bde8
.loc_0223EBB4:
	mov      r0, r6                   ; 0223EBB4 0600a0e1
	bl       Sub_0209877C             ; 0223EBB8 ef66f9eb
	cmp      r0, #0                   ; 0223EBBC 000050e3
	popeq    {r4, r5, r6, pc}         ; 0223EBC0 7080bd08
	ldr      r1, [r6, #8]             ; 0223EBC4 081096e5
	mov      r0, r4                   ; 0223EBC8 0400a0e1
	bl       Sub_0223EBDC             ; 0223EBCC 020000eb
	pop      {r4, r5, r6, pc}         ; 0223EBD0 7080bde8
	.word    0x02263928          ; 0223EBD4
	.word    0x0000270F          ; 0223EBD8


Sub_0223EBDC::
; Contains a loop
; arm at 0x0223EBDC, 0x80 bytes
; calls: Sub_02247414
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0223EBDC 70402de9
	sub      sp, sp, #8               ; 0223EBE0 08d04de2
	; ptr 0x02260980
	ldr      r2, [pc, #0x6c]          ; 0223EBE4 6c209fe5
	mov      r5, r0                   ; 0223EBE8 0050a0e1
	ldr      r3, [r2]                 ; 0223EBEC 003092e5
	ldr      r0, [r2, #4]             ; 0223EBF0 040092e5
	mov      r4, r1                   ; 0223EBF4 0140a0e1
	str      r3, [sp]                 ; 0223EBF8 00308de5
	str      r0, [sp, #4]             ; 0223EBFC 04008de5
	mov      r6, #0                   ; 0223EC00 0060a0e3
.loc_0223EC04:
	cmp      r4, r6                   ; 0223EC04 060054e1
	add      r0, r5, r6, lsl #2       ; 0223EC08 060185e0
	bne      .loc_0223EC20            ; 0223EC0C 0300001a
	add      r1, r6, r6, lsl #1       ; 0223EC10 861086e0
	ldr      r0, [r0, #0x44]          ; 0223EC14 440090e5
	add      r1, r1, #2               ; 0223EC18 021081e2
	b        .loc_0223EC28            ; 0223EC1C 010000ea
.loc_0223EC20:
	ldr      r0, [r0, #0x44]          ; 0223EC20 440090e5
	add      r1, r6, r6, lsl #1       ; 0223EC24 861086e0
.loc_0223EC28:
	bl       ObjSetAnim               ; 0223EC28 b418f9eb
	add      r6, r6, #1               ; 0223EC2C 016086e2
	cmp      r6, #2                   ; 0223EC30 020056e3
	blt      .loc_0223EC04            ; 0223EC34 f2ffffba
	cmp      r4, #2                   ; 0223EC38 020054e3
	addge    sp, sp, #8               ; 0223EC3C 08d08da2
	popge    {r4, r5, r6, pc}         ; 0223EC40 7080bda8
	add      r0, sp, #0               ; 0223EC44 00008de2
	ldr      r0, [r0, r4, lsl #2]     ; 0223EC48 040190e7
	bl       Sub_02247414             ; 0223EC4C f02100eb
	add      sp, sp, #8               ; 0223EC50 08d08de2
	pop      {r4, r5, r6, pc}         ; 0223EC54 7080bde8
	.word    0x02260980          ; 0223EC58


Memcpy_0223EC5C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0223EC5C, 0x40 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0223EC5C 38402de9
	mov      r5, r0                   ; 0223EC60 0050a0e1
	ldr      r0, [r5, #0x1c]          ; 0223EC64 1c0095e5
	tst      r0, #4                   ; 0223EC68 040010e3
	popeq    {r3, r4, r5, pc}         ; 0223EC6C 3880bd08
	mov      r4, #0                   ; 0223EC70 0040a0e3
.loc_0223EC74:
	add      r0, r5, r4, lsl #2       ; 0223EC74 040185e0
	ldr      r0, [r0, #0x44]          ; 0223EC78 440090e5
	bl       ObjDestroy               ; 0223EC7C 4818f9eb
	add      r4, r4, #1               ; 0223EC80 014084e2
	cmp      r4, #3                   ; 0223EC84 030054e3
	blt      .loc_0223EC74            ; 0223EC88 f9ffffba
	ldr      r0, [r5, #0x1c]          ; 0223EC8C 1c0095e5
	bic      r0, r0, #4               ; 0223EC90 0400c0e3
	str      r0, [r5, #0x1c]          ; 0223EC94 1c0085e5
	pop      {r3, r4, r5, pc}         ; 0223EC98 3880bde8


Sub_0223EC9C::
; Leaf function (calls nothing)
; arm at 0x0223EC9C, 0x18 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0223EC9C 08402de9
	mov      r0, #0                   ; 0223ECA0 0000a0e3
	bl       Thunk_020E648C           ; 0223ECA4 f89dfaeb
	mov      r0, #0x200               ; 0223ECA8 020ca0e3
	bl       Sub_020E63F4             ; 0223ECAC d09dfaeb
	pop      {r3, pc}                 ; 0223ECB0 0880bde8


Sub_0223ECB4::
; Leaf function (calls nothing)
; arm at 0x0223ECB4, 0x18 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0223ECB4 08402de9
	bl       Sub_020E6470             ; 0223ECB8 ec9dfaeb
	cmp      r0, #0                   ; 0223ECBC 000050e3
	moveq    r0, #1                   ; 0223ECC0 0100a003
	movne    r0, #0                   ; 0223ECC4 0000a013
	pop      {r3, pc}                 ; 0223ECC8 0880bde8


Sub_0223ECCC::
; Leaf function (calls nothing)
; arm at 0x0223ECCC, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0223ECCC 10009fe5
	ldr      r0, [r0, #4]             ; 0223ECD0 040090e5
	cmp      r0, #0                   ; 0223ECD4 000050e3
	moveq    r0, #1                   ; 0223ECD8 0100a003
	movne    r0, #0                   ; 0223ECDC 0000a013
	bx       lr                       ; 0223ECE0 1eff2fe1
	.word    0x02263928          ; 0223ECE4


Sub_0223ECE8::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0223ECE8, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02260B2E
	ldr      r2, [pc, #8]             ; 0223ECE8 08209fe5
	mov      r1, #6                   ; 0223ECEC 0610a0e3
	mla      r0, r1, r0, r2           ; 0223ECF0 912020e0
	bx       lr                       ; 0223ECF4 1eff2fe1
	.word    0x02260B2E          ; 0223ECF8


Thunk_0223ECFC::
; Thunk/veneer: forwards control to another routine
; arm at 0x0223ECFC, 0xC bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02260BAC
	ldr      r0, [pc]                 ; 0223ECFC 00009fe5
	bx       lr                       ; 0223ED00 1eff2fe1
	.word    0x02260BAC          ; 0223ED04


Thunk_0223ED08::
; Thunk/veneer: forwards control to another routine
; arm at 0x0223ED08, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02260B64
	ldr      r1, [pc, #4]             ; 0223ED08 04109fe5
	add      r0, r1, r0, lsl #3       ; 0223ED0C 800181e0
	bx       lr                       ; 0223ED10 1eff2fe1
	.word    0x02260B64          ; 0223ED14


Sub_0223ED18::
; Leaf function (calls nothing)
; arm at 0x0223ED18, 0x14 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x02260B64
	ldr      r1, [pc, #8]             ; 0223ED18 08109fe5
	lsl      r0, r0, #3               ; 0223ED1C 8001a0e1
	ldrsh    r0, [r1, r0]             ; 0223ED20 f00091e1
	bx       lr                       ; 0223ED24 1eff2fe1
	.word    0x02260B64          ; 0223ED28


Sub_0223ED2C::
; Leaf function (calls nothing)
; arm at 0x0223ED2C, 0x14 bytes
; called from 3 known site(s)
	.arm
	ldr      r2, [pc, #8]             ; 0223ED2C 08209fe5
	str      r0, [r2, #8]             ; 0223ED30 080082e5
	str      r1, [r2, #0xc]           ; 0223ED34 0c1082e5
	bx       lr                       ; 0223ED38 1eff2fe1
	.word    0x02263928          ; 0223ED3C


Sub_0223ED40::
; Leaf function (calls nothing)
; arm at 0x0223ED40, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 0223ED40 08109fe5
	ldr      r0, [r1, #8]             ; 0223ED44 080091e5
	ldr      r1, [r1, #0xc]           ; 0223ED48 0c1091e5
	bx       lr                       ; 0223ED4C 1eff2fe1
	.word    0x02263928          ; 0223ED50


Thunk_0223ED54::
; Thunk/veneer: forwards control to another routine
; arm at 0x0223ED54, 0x10 bytes
; called from 4 known site(s)
	.arm
	; ptr 0x02260B2C
	ldr      r1, [pc, #4]             ; 0223ED54 04109fe5
	strh     r0, [r1]                 ; 0223ED58 b000c1e1
	bx       lr                       ; 0223ED5C 1eff2fe1
	.word    0x02260B2C          ; 0223ED60


Thunk_0223ED64::
; Thunk/veneer: forwards control to another routine
; arm at 0x0223ED64, 0x10 bytes
; called from 0 known site(s)
	.arm
	; ptr 0x02260B2C
	ldr      r0, [pc, #4]             ; 0223ED64 04009fe5
	ldrsh    r0, [r0]                 ; 0223ED68 f000d0e1
	bx       lr                       ; 0223ED6C 1eff2fe1
	.word    0x02260B2C          ; 0223ED70


Thunk_0223ED74::
; Thunk/veneer: forwards control to another routine
; arm at 0x0223ED74, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 0223ED74 04109fe5
	strh     r0, [r1]                 ; 0223ED78 b000c1e1
	bx       lr                       ; 0223ED7C 1eff2fe1
	.word    0x02263928          ; 0223ED80


Thunk_0223ED84::
; Thunk/veneer: forwards control to another routine
; arm at 0x0223ED84, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0223ED84 04009fe5
	ldrsh    r0, [r0]                 ; 0223ED88 f000d0e1
	bx       lr                       ; 0223ED8C 1eff2fe1
	.word    0x02263928          ; 0223ED90


Sub_0223ED94::
; General logic (not yet identified)
; arm at 0x0223ED94, 0x60 bytes
; calls: Sub_0223F1A4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0223ED94 70402de9
	ldr      r4, [pc, #0x48]          ; 0223ED98 48409fe5
	mov      r6, r0                   ; 0223ED9C 0060a0e1
	ldr      r0, [r4]                 ; 0223EDA0 000094e5
	cmp      r0, #0                   ; 0223EDA4 000050e3
	popne    {r4, r5, r6, pc}         ; 0223EDA8 7080bd18
	; func pointer
	ldr      r0, [pc, #0x38]          ; 0223EDAC 38009fe5
	mov      r1, #0x200               ; 0223EDB0 021ca0e3
	bl       TaskCreate               ; 0223EDB4 9ce8f8eb
	mov      r2, #0                   ; 0223EDB8 0020a0e3
	; func pointer
	ldr      r1, [pc, #0x2c]          ; 0223EDBC 2c109fe5
	mov      r5, r0                   ; 0223EDC0 0050a0e1
	str      r1, [r5, #0x10]          ; 0223EDC4 101085e5
	str      r2, [r5, #0x20]          ; 0223EDC8 202085e5
	sub      r1, r2, #1               ; 0223EDCC 011042e2
	str      r1, [r5, #0x24]          ; 0223EDD0 241085e5
	str      r2, [r5, #0x1c]          ; 0223EDD4 1c2085e5
	str      r6, [r5, #0x8c]          ; 0223EDD8 8c6085e5
	bl       Sub_0223F1A4             ; 0223EDDC f00000eb
	str      r5, [r4]                 ; 0223EDE0 005084e5
	pop      {r4, r5, r6, pc}         ; 0223EDE4 7080bde8
	.word    0x02263938          ; 0223EDE8
	; func pointer -> Sub_0223EDF4
	.word    0x0223EDF4          ; 0223EDEC
	; func pointer -> Sub_0223F1D8
	.word    0x0223F1D8          ; 0223EDF0


Sub_0223EDF4::
; General logic (not yet identified)
; arm at 0x0223EDF4, 0x3B0 bytes
; calls: Sub_02247170, Sub_02247414, Sub_02240A94, Sub_022476FC, Sub_02247BEC, Sub_0224799C, Sub_022474D8, Sub_0223F234 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0223EDF4 f8402de9
	sub      sp, sp, #8               ; 0223EDF8 08d04de2
	mov      r4, #0                   ; 0223EDFC 0040a0e3
	bl       TaskGetCurrent           ; 0223EE00 cee8f8eb
	mov      r5, r0                   ; 0223EE04 0050a0e1
	ldr      r1, [r5, #0x24]          ; 0223EE08 241095e5
	mvn      r0, #0                   ; 0223EE0C 0000e0e3
	cmp      r1, r0                   ; 0223EE10 000051e1
	strne    r1, [r5, #0x20]          ; 0223EE14 20108515
	strne    r0, [r5, #0x24]          ; 0223EE18 24008515
	ldr      r2, [r5, #0x20]          ; 0223EE1C 202095e5
	cmp      r2, #0x190               ; 0223EE20 190e52e3
	bgt      .loc_0223EE50            ; 0223EE24 090000ca
	bge      .loc_0223EF20            ; 0223EE28 3c0000aa
	cmp      r2, #0                   ; 0223EE2C 000052e3
	bgt      .loc_0223EE40            ; 0223EE30 020000ca
	beq      .loc_0223EE98            ; 0223EE34 1700000a
	add      sp, sp, #8               ; 0223EE38 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0223EE3C f880bde8
.loc_0223EE40:
	cmp      r2, #0xc8                ; 0223EE40 c80052e3
	beq      .loc_0223EEEC            ; 0223EE44 2800000a
	add      sp, sp, #8               ; 0223EE48 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0223EE4C f880bde8
.loc_0223EE50:
	cmp      r2, #0x258               ; 0223EE50 960f52e3
	bgt      .loc_0223EE64            ; 0223EE54 020000ca
	beq      .loc_0223F020            ; 0223EE58 7000000a
	add      sp, sp, #8               ; 0223EE5C 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0223EE60 f880bde8
.loc_0223EE64:
	ldr      r1, [pc, #0x328]         ; 0223EE64 28139fe5
	cmp      r2, r1                   ; 0223EE68 010052e1
	addgt    sp, sp, #8               ; 0223EE6C 08d08dc2
	popgt    {r3, r4, r5, r6, r7, pc} ; 0223EE70 f880bdc8
	sub      r0, r1, #1               ; 0223EE74 010041e2
	cmp      r2, r0                   ; 0223EE78 000052e1
	addlt    sp, sp, #8               ; 0223EE7C 08d08db2
	poplt    {r3, r4, r5, r6, r7, pc} ; 0223EE80 f880bdb8
	beq      .loc_0223F150            ; 0223EE84 b100000a
	cmp      r2, r1                   ; 0223EE88 010052e1
	beq      .loc_0223F168            ; 0223EE8C b500000a
	add      sp, sp, #8               ; 0223EE90 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0223EE94 f880bde8
.loc_0223EE98:
	str      r4, [sp]                 ; 0223EE98 00408de5
	str      r4, [sp, #4]             ; 0223EE9C 04408de5
	ldr      r0, [r5, #0x28]          ; 0223EEA0 280095e5
	mov      r1, r4                   ; 0223EEA4 0410a0e1
	mov      r2, #1                   ; 0223EEA8 0120a0e3
	mov      r3, #0xd                 ; 0223EEAC 0d30a0e3
	bl       Sub_02247170             ; 0223EEB0 ae2000eb
	ldr      r0, [pc, #0x2dc]         ; 0223EEB4 dc029fe5
	bl       Sub_02247414             ; 0223EEB8 552100eb
	mov      r0, r4                   ; 0223EEBC 0400a0e1
	mov      r1, r4                   ; 0223EEC0 0410a0e1
	bl       Sub_02240A94             ; 0223EEC4 f20600eb
	mov      r0, #0x400               ; 0223EEC8 010ba0e3
	strh     r0, [r5, #0x40]          ; 0223EECC b004c5e1
	ldr      r1, [r5, #0x8c]          ; 0223EED0 8c1095e5
	add      r0, r5, #0x40            ; 0223EED4 400085e2
	bl       Sub_022476FC             ; 0223EED8 072200eb
	mov      r0, #0xc8                ; 0223EEDC c800a0e3
	add      sp, sp, #8               ; 0223EEE0 08d08de2
	str      r0, [r5, #0x24]          ; 0223EEE4 240085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0223EEE8 f880bde8
.loc_0223EEEC:
	add      r0, r5, #0x40            ; 0223EEEC 400085e2
	bl       Sub_02247BEC             ; 0223EEF0 3d2300eb
	cmp      r0, #1                   ; 0223EEF4 010050e3
	beq      .loc_0223EF10            ; 0223EEF8 0400000a
	cmp      r0, #2                   ; 0223EEFC 020050e3
	ldreq    r0, [pc, #0x294]         ; 0223EF00 94029f05
	add      sp, sp, #8               ; 0223EF04 08d08de2
	streq    r0, [r5, #0x24]          ; 0223EF08 24008505
	pop      {r3, r4, r5, r6, r7, pc} ; 0223EF0C f880bde8
.loc_0223EF10:
	mov      r0, #0x190               ; 0223EF10 190ea0e3
	add      sp, sp, #8               ; 0223EF14 08d08de2
	str      r0, [r5, #0x24]          ; 0223EF18 240085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0223EF1C f880bde8
.loc_0223EF20:
	add      r0, r5, #0x40            ; 0223EF20 400085e2
	bl       Sub_0224799C             ; 0223EF24 9c2200eb
	bl       Sub_022474D8             ; 0223EF28 6a2100eb
	mov      r0, r5                   ; 0223EF2C 0500a0e1
	bl       Sub_0223F234             ; 0223EF30 bf0000eb
	strh     r0, [r5, #0x3e]          ; 0223EF34 be03c5e1
	ldrsh    r0, [r5, #0x3e]          ; 0223EF38 fe03d5e1
	ldr      r1, [r5, #0x64]          ; 0223EF3C 641095e5
	cmp      r0, #0x1b                ; 0223EF40 1b0050e3
	ldr      r0, [r5, #0x68]          ; 0223EF44 680095e5
	bne      .loc_0223EFAC            ; 0223EF48 1700001a
	bl       Memcpy_02247618          ; 0223EF4C b12100eb
	ldr      r2, [r0]                 ; 0223EF50 002090e5
	ldr      r1, [r0, #4]             ; 0223EF54 041090e5
	mov      r0, r2                   ; 0223EF58 0200a0e1
	bl       Sub_0223ED2C             ; 0223EF5C 72ffffeb
	bl       QuestFindActive          ; 0223EF60 025cfaeb
	mov      r4, r0                   ; 0223EF64 0040a0e1
	bl       QuestDataOpen            ; 0223EF68 d65bfaeb
	mov      r0, r4                   ; 0223EF6C 0400a0e1
	bl       QuestDataGet             ; 0223EF70 f85bfaeb
	ldr      r0, [r0, #0xbc]          ; 0223EF74 bc0090e5
	mov      r1, #0x210               ; 0223EF78 211ea0e3
	mov      r2, #0x22000000          ; 0223EF7C 2224a0e3
	bl       ScriptLoad               ; 0223EF80 1d77f9eb
	str      r0, [r5, #0x2c]          ; 0223EF84 2c0085e5
	ldr      r2, [r5, #0x64]          ; 0223EF88 642095e5
	mov      r1, #0                   ; 0223EF8C 0010a0e3
	bl       ScriptTaskSetVar         ; 0223EF90 fc78f9eb
	ldr      r0, [r5, #0x64]          ; 0223EF94 640095e5
	lsl      r0, r0, #0x10            ; 0223EF98 0008a0e1
	asr      r0, r0, #0x10            ; 0223EF9C 4008a0e1
	bl       Thunk_0223ED54           ; 0223EFA0 6bffffeb
	bl       QuestDataClose           ; 0223EFA4 d65bfaeb
	b        .loc_0223F010            ; 0223EFA8 180000ea
.loc_0223EFAC:
	bl       Memcpy_02247618          ; 0223EFAC 992100eb
	mov      r4, r0                   ; 0223EFB0 0040a0e1
	ldm      r4, {r0, r1}             ; 0223EFB4 030094e8
	bl       Sub_0223ED2C             ; 0223EFB8 5bffffeb
	ldrsb    r0, [r4, #0x20]          ; 0223EFBC d002d4e1
	bl       Sub_02246498             ; 0223EFC0 341d00eb
	mov      r1, #0x210               ; 0223EFC4 211ea0e3
	mov      r2, #0x22000000          ; 0223EFC8 2224a0e3
	bl       ScriptLoad               ; 0223EFCC 0a77f9eb
	str      r0, [r5, #0x2c]          ; 0223EFD0 2c0085e5
	ldr      r2, [r5, #0x64]          ; 0223EFD4 642095e5
	mov      r1, #0                   ; 0223EFD8 0010a0e3
	bl       ScriptTaskSetVar         ; 0223EFDC e978f9eb
	ldr      r0, [r5, #0x64]          ; 0223EFE0 640095e5
	lsl      r0, r0, #0x10            ; 0223EFE4 0008a0e1
	asr      r0, r0, #0x10            ; 0223EFE8 4008a0e1
	bl       Thunk_0223ED54           ; 0223EFEC 58ffffeb
	ldrsh    r2, [r5, #0x3c]          ; 0223EFF0 fc23d5e1
	ldr      r0, [r5, #0x2c]          ; 0223EFF4 2c0095e5
	mov      r1, #1                   ; 0223EFF8 0110a0e3
	bl       ScriptTaskSetVar         ; 0223EFFC e178f9eb
	ldrsh    r2, [r5, #0x3e]          ; 0223F000 fe23d5e1
	ldr      r0, [r5, #0x2c]          ; 0223F004 2c0095e5
	mov      r1, #2                   ; 0223F008 0210a0e3
	bl       ScriptTaskSetVar         ; 0223F00C dd78f9eb
.loc_0223F010:
	mov      r0, #0x258               ; 0223F010 960fa0e3
	add      sp, sp, #8               ; 0223F014 08d08de2
	str      r0, [r5, #0x24]          ; 0223F018 240085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0223F01C f880bde8
.loc_0223F020:
	ldr      r0, [r5, #0x2c]          ; 0223F020 2c0095e5
	bl       Sub_0209D164             ; 0223F024 4e78f9eb
	cmp      r0, #0                   ; 0223F028 000050e3
	addne    sp, sp, #8               ; 0223F02C 08d08d12
	popne    {r3, r4, r5, r6, r7, pc} ; 0223F030 f880bd18
	mov      r6, #0x80                ; 0223F034 8060a0e3
	mov      r0, r6                   ; 0223F038 0600a0e1
	bl       EventFlagTest            ; 0223F03C 26b8f9eb
	cmp      r0, #0                   ; 0223F040 000050e3
	beq      .loc_0223F06C            ; 0223F044 0800000a
	ldr      r0, [r5, #0x68]          ; 0223F048 680095e5
	ldr      r1, [r5, #0x64]          ; 0223F04C 641095e5
	bl       Memcpy_02247618          ; 0223F050 702100eb
	ldrsh    r1, [r5, #0x3c]          ; 0223F054 fc13d5e1
	bl       Sub_0223D9E0             ; 0223F058 60faffeb
	ldrsh    r0, [r5, #0x3c]          ; 0223F05C fc03d5e1
	bl       Sub_020AD7C8             ; 0223F060 d8b9f9eb
	mov      r0, r6                   ; 0223F064 0600a0e1
	bl       EventFlagClear           ; 0223F068 0bb8f9eb
.loc_0223F06C:
	ldr      r6, [pc, #0x12c]         ; 0223F06C 2c619fe5
	mov      r0, r6                   ; 0223F070 0600a0e1
	bl       MsgSetupPack3Slot6       ; 0223F074 051dfbeb
	add      r0, r5, #0x40            ; 0223F078 400085e2
	bl       Memcpy_02248234          ; 0223F07C 6c2400eb
	ldrh     r1, [r5, #0x40]          ; 0223F080 b014d5e1
	add      r0, r5, #0x40            ; 0223F084 400085e2
	orr      r1, r1, #0x2400          ; 0223F088 091b81e3
	strh     r1, [r5, #0x40]          ; 0223F08C b014c5e1
	ldr      r1, [r5, #0x8c]          ; 0223F090 8c1095e5
	bl       Sub_022476FC             ; 0223F094 982100eb
	ldr      r1, [r5, #0x64]          ; 0223F098 641095e5
	add      r0, r5, #0x40            ; 0223F09C 400085e2
	bl       Sub_02247914             ; 0223F0A0 1b2200eb
	mov      r1, #0                   ; 0223F0A4 0010a0e3
	str      r1, [sp]                 ; 0223F0A8 00108de5
	str      r1, [sp, #4]             ; 0223F0AC 04108de5
	ldr      r0, [r5, #0x28]          ; 0223F0B0 280095e5
	mov      r2, #1                   ; 0223F0B4 0120a0e3
	mov      r3, #0xd                 ; 0223F0B8 0d30a0e3
	bl       Sub_02247170             ; 0223F0BC 2b2000eb
	sub      r0, r6, #0x15            ; 0223F0C0 150046e2
	bl       Sub_02247414             ; 0223F0C4 d22000eb
	ldr      r0, [r5, #0x68]          ; 0223F0C8 680095e5
	ldr      r1, [r5, #0x64]          ; 0223F0CC 641095e5
	bl       Memcpy_02247618          ; 0223F0D0 502100eb
	mov      r6, #4                   ; 0223F0D4 0460a0e3
	mov      r7, r0                   ; 0223F0D8 0070a0e1
	mov      r2, r6                   ; 0223F0DC 0620a0e1
	ldm      r7, {r0, r1}             ; 0223F0E0 030097e8
	bl       ScriptSub_020AEB30       ; 0223F0E4 91bef9eb
	cmp      r0, #0                   ; 0223F0E8 000050e3
	bne      .loc_0223F114            ; 0223F0EC 0800001a
	ldr      r0, [r7, #0x24]          ; 0223F0F0 240097e5
	tst      r0, #1                   ; 0223F0F4 010010e3
	bne      .loc_0223F114            ; 0223F0F8 0500001a
	mov      r0, r7                   ; 0223F0FC 0700a0e1
	mov      r1, #0xf                 ; 0223F100 0f10a0e3
	bl       DigimonAddFriendship     ; 0223F104 37bcf9eb
	mov      r2, r6                   ; 0223F108 0620a0e1
	ldm      r7, {r0, r1}             ; 0223F10C 030097e8
	bl       ScriptSub_020AEAF0       ; 0223F110 76bef9eb
.loc_0223F114:
	ldrsh    r0, [r5, #0x3e]          ; 0223F114 fe03d5e1
	cmp      r0, #0xa                 ; 0223F118 0a0050e3
	bne      .loc_0223F134            ; 0223F11C 0400001a
	ldm      r7, {r0, r1}             ; 0223F120 030097e8
	bl       ScriptSub_020AE9B8       ; 0223F124 23bef9eb
	bl       Sub_020AE8B8             ; 0223F128 e2bdf9eb
	mvn      r1, #0                   ; 0223F12C 0010e0e3
	strh     r1, [r0, #0xb4]          ; 0223F130 b41bc0e1
.loc_0223F134:
	add      r0, r5, #0x78            ; 0223F134 780085e2
	str      r4, [r5, #0x7c]          ; 0223F138 7c4085e5
	bl       Sub_022437B0             ; 0223F13C 9b1100eb
	mov      r0, #0xc8                ; 0223F140 c800a0e3
	add      sp, sp, #8               ; 0223F144 08d08de2
	str      r0, [r5, #0x24]          ; 0223F148 240085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0223F14C f880bde8
.loc_0223F150:
	bl       Sub_02243784             ; 0223F150 8b1100eb
	ldr      r0, [r5, #0x20]          ; 0223F154 200095e5
	add      sp, sp, #8               ; 0223F158 08d08de2
	add      r0, r0, #1               ; 0223F15C 010080e2
	str      r0, [r5, #0x24]          ; 0223F160 240085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0223F164 f880bde8
.loc_0223F168:
	bl       Sub_02243768             ; 0223F168 7e1100eb
	cmp      r0, #0                   ; 0223F16C 000050e3
	addeq    sp, sp, #8               ; 0223F170 08d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 0223F174 f880bd08
	add      r0, r5, #0x40            ; 0223F178 400085e2
	bl       Sub_0224799C             ; 0223F17C 062200eb
	bl       Sub_022474D8             ; 0223F180 d42000eb
	mov      r0, r5                   ; 0223F184 0500a0e1
	bl       TaskDelete               ; 0223F188 e2e7f8eb
	add      sp, sp, #8               ; 0223F18C 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0223F190 f880bde8
	.word    0x00002711          ; 0223F194
	.word    0x00001026          ; 0223F198
	.word    0x00002710          ; 0223F19C
	.word    0x0000103B          ; 0223F1A0


Sub_0223F1A4::
; Leaf function (calls nothing)
; arm at 0x0223F1A4, 0x34 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0223F1A4 38402de9
	ldr      r1, [pc, #0x24]          ; 0223F1A8 24109fe5
	mov      r5, r0                   ; 0223F1AC 0050a0e1
	ldr      r0, [r1]                 ; 0223F1B0 000091e5
	mov      r1, #0x28                ; 0223F1B4 2810a0e3
	mov      r2, #4                   ; 0223F1B8 0420a0e3
	bl       HeapAlloc                ; 0223F1BC 42a5f7eb
	movs     r4, r0                   ; 0223F1C0 0040b0e1
	beq      .loc_0223F1CC            ; 0223F1C4 0000000a
	bl       AllocCountInc            ; 0223F1C8 d2ebf8eb
.loc_0223F1CC:
	str      r4, [r5, #0x28]          ; 0223F1CC 284085e5
	pop      {r3, r4, r5, pc}         ; 0223F1D0 3880bde8
	.word    0x02173614          ; 0223F1D4


Sub_0223F1D8::
; Leaf function (calls nothing)
; arm at 0x0223F1D8, 0x40 bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0223F1D8 10402de9
	bl       TaskGetCurrent           ; 0223F1DC d7e7f8eb
	ldr      r4, [r0, #0x28]          ; 0223F1E0 284090e5
	cmp      r4, #0                   ; 0223F1E4 000054e3
	beq      .loc_0223F1F0            ; 0223F1E8 0000000a
	bl       AllocCountDec            ; 0223F1EC cfebf8eb
.loc_0223F1F0:
	ldr      r0, [pc, #0x18]          ; 0223F1F0 18009fe5
	mov      r1, r4                   ; 0223F1F4 0410a0e1
	ldr      r0, [r0]                 ; 0223F1F8 000090e5
	bl       HeapFree                 ; 0223F1FC 3ea5f7eb
	ldr      r0, [pc, #0xc]           ; 0223F200 0c009fe5
	mov      r1, #0                   ; 0223F204 0010a0e3
	str      r1, [r0]                 ; 0223F208 001080e5
	pop      {r4, pc}                 ; 0223F20C 1080bde8
	.word    0x02173614          ; 0223F210
	.word    0x02263938          ; 0223F214


Sub_0223F218::
; Leaf function (calls nothing)
; arm at 0x0223F218, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0223F218 10009fe5
	ldr      r0, [r0]                 ; 0223F21C 000090e5
	cmp      r0, #0                   ; 0223F220 000050e3
	moveq    r0, #1                   ; 0223F224 0100a003
	movne    r0, #0                   ; 0223F228 0000a013
	bx       lr                       ; 0223F22C 1eff2fe1
	.word    0x02263938          ; 0223F230


Sub_0223F234::
; General logic (not yet identified)
; arm at 0x0223F234, 0xEC bytes
; calls: Memcpy_02247618, Sub_0223DADC, Memcpy_0223DB48, Memcpy_0223F320, Sub_0223F38C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0223F234 70402de9
	mov      r6, r0                   ; 0223F238 0060a0e1
	ldr      r0, [r6, #0x68]          ; 0223F23C 680096e5
	ldr      r1, [r6, #0x64]          ; 0223F240 641096e5
	bl       Memcpy_02247618          ; 0223F244 f32000eb
	mov      r5, r0                   ; 0223F248 0050a0e1
	ldm      r5, {r0, r1}             ; 0223F24C 030095e8
	bl       ScriptSub_020AE9B8       ; 0223F250 d8bdf9eb
	bl       Sub_020AE8B8             ; 0223F254 97bdf9eb
	ldr      r1, [r5, #0x24]          ; 0223F258 241095e5
	mov      r4, r0                   ; 0223F25C 0040a0e1
	tst      r1, #2                   ; 0223F260 020011e3
	movne    r6, #0x1b                ; 0223F264 1b60a013
	bne      .loc_0223F30C            ; 0223F268 2700001a
	tst      r1, #1                   ; 0223F26C 010011e3
	beq      .loc_0223F2C0            ; 0223F270 1200000a
	mov      r0, r5                   ; 0223F274 0500a0e1
	bl       Sub_0223DADC             ; 0223F278 17faffeb
	cmp      r0, #0                   ; 0223F27C 000050e3
	beq      .loc_0223F2A4            ; 0223F280 0700000a
	mov      r0, #0x80                ; 0223F284 8000a0e3
	bl       EventFlagSet             ; 0223F288 73b7f9eb
	ldrsh    r0, [r5, #0xc]           ; 0223F28C fc00d5e1
	bl       Memcpy_0223DB48          ; 0223F290 2cfaffeb
	strh     r0, [r6, #0x3c]          ; 0223F294 bc03c6e1
	ldm      r5, {r0, r1}             ; 0223F298 030095e8
	bl       Sub_020A4864             ; 0223F29C 7095f9eb
	b        .loc_0223F2B8            ; 0223F2A0 040000ea
.loc_0223F2A4:
	mov      r4, #0x80                ; 0223F2A4 8040a0e3
	mov      r0, r4                   ; 0223F2A8 0400a0e1
	bl       EventFlagClear           ; 0223F2AC 7ab7f9eb
	sub      r0, r4, #0x81            ; 0223F2B0 810044e2
	strh     r0, [r6, #0x3c]          ; 0223F2B4 bc03c6e1
.loc_0223F2B8:
	mov      r6, #0xb                 ; 0223F2B8 0b60a0e3
	b        .loc_0223F30C            ; 0223F2BC 120000ea
.loc_0223F2C0:
	mov      r6, #2                   ; 0223F2C0 0260a0e3
	mov      r2, r6                   ; 0223F2C4 0620a0e1
	ldm      r5, {r0, r1}             ; 0223F2C8 030095e8
	bl       ScriptSub_020AEB30       ; 0223F2CC 17bef9eb
	cmp      r0, #0                   ; 0223F2D0 000050e3
	moveq    r6, #0                   ; 0223F2D4 0060a003
	beq      .loc_0223F30C            ; 0223F2D8 0b00000a
	ldrsh    r1, [r4, #0xb4]          ; 0223F2DC f41bd4e1
	sub      r0, r6, #3               ; 0223F2E0 030046e2
	cmp      r1, r0                   ; 0223F2E4 000051e1
	movne    r6, #0xa                 ; 0223F2E8 0a60a013
	bne      .loc_0223F30C            ; 0223F2EC 0600001a
	mov      r0, r4                   ; 0223F2F0 0400a0e1
	bl       Memcpy_0223F320          ; 0223F2F4 090000eb
	mov      r6, r0                   ; 0223F2F8 0060a0e1
	cmp      r6, #1                   ; 0223F2FC 010056e3
	ldreq    r0, [r4]                 ; 0223F300 00009405
	orreq    r0, r0, #4               ; 0223F304 04008003
	streq    r0, [r4]                 ; 0223F308 00008405
.loc_0223F30C:
	mov      r0, r5                   ; 0223F30C 0500a0e1
	mov      r1, r6                   ; 0223F310 0610a0e1
	bl       Sub_0223F38C             ; 0223F314 1c0000eb
	mov      r0, r6                   ; 0223F318 0600a0e1
	pop      {r4, r5, r6, pc}         ; 0223F31C 7080bde8


Memcpy_0223F320::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0223F320, 0x6C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0223F320 08402de9
	sub      sp, sp, #0x18            ; 0223F324 18d04de2
	ldr      r0, [r0]                 ; 0223F328 000090e5
	mov      ip, #0                   ; 0223F32C 00c0a0e3
	and      lr, r0, #4               ; 0223F330 04e000e2
	; ptr 0x02260C04
	ldr      r2, [pc, #0x4c]          ; 0223F334 4c209fe5
	mov      r3, ip                   ; 0223F338 0c30a0e1
	add      r0, sp, #0               ; 0223F33C 00008de2
.loc_0223F340:
	cmp      lr, #0                   ; 0223F340 00005ee3
	beq      .loc_0223F354            ; 0223F344 0200000a
	ldrsb    r1, [r2, r3]             ; 0223F348 d31092e1
	cmp      r1, #1                   ; 0223F34C 010051e3
	beq      .loc_0223F360            ; 0223F350 0200000a
.loc_0223F354:
	ldrsb    r1, [r2, r3]             ; 0223F354 d31092e1
	strb     r1, [r0, ip]             ; 0223F358 0c10c0e7
	add      ip, ip, #1               ; 0223F35C 01c08ce2
.loc_0223F360:
	add      r3, r3, #1               ; 0223F360 013083e2
	cmp      r3, #0x18                ; 0223F364 180053e3
	blo      .loc_0223F340            ; 0223F368 f4ffff3a
	lsl      r0, ip, #0x10            ; 0223F36C 0c08a0e1
	lsr      r0, r0, #0x10            ; 0223F370 2008a0e1
	bl       RandRange                ; 0223F374 9ee7f8eb
	add      r1, sp, #0               ; 0223F378 00108de2
	ldrsb    r0, [r1, r0]             ; 0223F37C d00091e1
	add      sp, sp, #0x18            ; 0223F380 18d08de2
	pop      {r3, pc}                 ; 0223F384 0880bde8
	.word    0x02260C04          ; 0223F388


Sub_0223F38C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0223F38C, 0x1BC bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0223F38C 70402de9
	sub      sp, sp, #0x18            ; 0223F390 18d04de2
	mov      r6, r0                   ; 0223F394 0060a0e1
	mov      r5, #2                   ; 0223F398 0250a0e3
	mov      r4, r1                   ; 0223F39C 0140a0e1
	mov      r0, r5                   ; 0223F3A0 0500a0e1
	add      r1, r6, #0xe             ; 0223F3A4 0e1086e2
	bl       MsgNameSlotSet           ; 0223F3A8 6397f9eb
	cmp      r4, #0x1b                ; 0223F3AC 1b0054e3
	addls    pc, pc, r4, lsl #2       ; 0223F3B0 04f18f90
	b        .loc_0223F53C            ; 0223F3B4 600000ea
.loc_0223F3B8:
	b        .loc_0223F428            ; 0223F3B8 1a0000ea
.loc_0223F3BC:
	b        .loc_0223F53C            ; 0223F3BC 5e0000ea
.loc_0223F3C0:
	b        .loc_0223F53C            ; 0223F3C0 5d0000ea
.loc_0223F3C4:
	b        .loc_0223F53C            ; 0223F3C4 5c0000ea
.loc_0223F3C8:
	b        .loc_0223F47C            ; 0223F3C8 2b0000ea
.loc_0223F3CC:
	b        .loc_0223F4C8            ; 0223F3CC 3d0000ea
.loc_0223F3D0:
	b        .loc_0223F504            ; 0223F3D0 4b0000ea
.loc_0223F3D4:
	b        .loc_0223F53C            ; 0223F3D4 580000ea
.loc_0223F3D8:
	b        .loc_0223F53C            ; 0223F3D8 570000ea
.loc_0223F3DC:
	b        .loc_0223F53C            ; 0223F3DC 560000ea
.loc_0223F3E0:
	b        .loc_0223F53C            ; 0223F3E0 550000ea
.loc_0223F3E4:
	b        .loc_0223F53C            ; 0223F3E4 540000ea
.loc_0223F3E8:
	b        .loc_0223F53C            ; 0223F3E8 530000ea
.loc_0223F3EC:
	b        .loc_0223F53C            ; 0223F3EC 520000ea
.loc_0223F3F0:
	b        .loc_0223F53C            ; 0223F3F0 510000ea
.loc_0223F3F4:
	b        .loc_0223F53C            ; 0223F3F4 500000ea
.loc_0223F3F8:
	b        .loc_0223F53C            ; 0223F3F8 4f0000ea
.loc_0223F3FC:
	b        .loc_0223F53C            ; 0223F3FC 4e0000ea
.loc_0223F400:
	b        .loc_0223F53C            ; 0223F400 4d0000ea
.loc_0223F404:
	b        .loc_0223F53C            ; 0223F404 4c0000ea
.loc_0223F408:
	b        .loc_0223F53C            ; 0223F408 4b0000ea
.loc_0223F40C:
	b        .loc_0223F53C            ; 0223F40C 4a0000ea
.loc_0223F410:
	b        .loc_0223F53C            ; 0223F410 490000ea
.loc_0223F414:
	b        .loc_0223F53C            ; 0223F414 480000ea
.loc_0223F418:
	b        .loc_0223F53C            ; 0223F418 470000ea
.loc_0223F41C:
	b        .loc_0223F53C            ; 0223F41C 460000ea
.loc_0223F420:
	b        .loc_0223F53C            ; 0223F420 450000ea
.loc_0223F424:
	b        .loc_0223F53C            ; 0223F424 440000ea
.loc_0223F428:
	ldrsh    r0, [r6, #0xc]           ; 0223F428 fc00d6e1
	bl       SpeciesGetInfo           ; 0223F42C e9b4f9eb
	mov      r4, r0                   ; 0223F430 0040a0e1
	ldr      r0, [r4]                 ; 0223F434 000094e5
	ldrsb    r0, [r0, #3]             ; 0223F438 d300d0e1
	add      r0, r0, #0x25            ; 0223F43C 250080e2
	add      r0, r0, #0xa00           ; 0223F440 0a0c80e2
	bl       MsgGetStringBank7        ; 0223F444 0a1cfbeb
	mov      r1, r0                   ; 0223F448 0010a0e1
	mov      r0, #0                   ; 0223F44C 0000a0e3
	bl       MsgNameSlotSet           ; 0223F450 3997f9eb
	ldr      r0, [r4]                 ; 0223F454 000094e5
	ldrsb    r0, [r0, #4]             ; 0223F458 d400d0e1
	add      r0, r0, #0x2e            ; 0223F45C 2e0080e2
	add      r0, r0, #0xa00           ; 0223F460 0a0c80e2
	bl       MsgGetStringBank7        ; 0223F464 021cfbeb
	mov      r1, r0                   ; 0223F468 0010a0e1
	mov      r0, #1                   ; 0223F46C 0100a0e3
	bl       MsgNameSlotSet           ; 0223F470 3197f9eb
	add      sp, sp, #0x18            ; 0223F474 18d08de2
	pop      {r4, r5, r6, pc}         ; 0223F478 7080bde8
.loc_0223F47C:
	mov      r4, #0                   ; 0223F47C 0040a0e3
	add      r0, sp, #8               ; 0223F480 08008de2
	add      r1, sp, #4               ; 0223F484 04108de2
	mov      r2, r4                   ; 0223F488 0420a0e1
	bl       PlayTimeGet              ; 0223F48C 90b7f9eb
	str      r4, [sp]                 ; 0223F490 00408de5
	ldr      r1, [sp, #8]             ; 0223F494 08109de5
	mov      r0, r4                   ; 0223F498 0400a0e1
	asr      r2, r1, #0x1f            ; 0223F49C c12fa0e1
	mov      r3, #3                   ; 0223F4A0 0330a0e3
	bl       Sub_020A5168             ; 0223F4A4 2f97f9eb
	str      r4, [sp]                 ; 0223F4A8 00408de5
	ldr      r1, [sp, #4]             ; 0223F4AC 04109de5
	mov      r3, r5                   ; 0223F4B0 0530a0e1
	asr      r2, r1, #0x1f            ; 0223F4B4 c12fa0e1
	mov      r0, #1                   ; 0223F4B8 0100a0e3
	bl       Sub_020A5168             ; 0223F4BC 2997f9eb
	add      sp, sp, #0x18            ; 0223F4C0 18d08de2
	pop      {r4, r5, r6, pc}         ; 0223F4C4 7080bde8
.loc_0223F4C8:
	bl       Sub_0210CF64             ; 0223F4C8 a536fbeb
	mov      r1, #0x64                ; 0223F4CC 6410a0e3
	mul      ip, r0, r1               ; 0223F4D0 90010ce0
	ldr      r3, [pc, #0x68]          ; 0223F4D4 68309fe5
	mov      r0, #0                   ; 0223F4D8 0000a0e3
	smull    r2, r1, r3, ip           ; 0223F4DC 932cc1e0
	add      r1, ip, r1               ; 0223F4E0 01108ce0
	lsr      r2, ip, #0x1f            ; 0223F4E4 ac2fa0e1
	add      r1, r2, r1, asr #7       ; 0223F4E8 c11382e0
	asr      r2, r1, #0x1f            ; 0223F4EC c12fa0e1
	mov      r3, #3                   ; 0223F4F0 0330a0e3
	str      r0, [sp]                 ; 0223F4F4 00008de5
	bl       Sub_020A5168             ; 0223F4F8 1a97f9eb
	add      sp, sp, #0x18            ; 0223F4FC 18d08de2
	pop      {r4, r5, r6, pc}         ; 0223F500 7080bde8
.loc_0223F504:
	add      r2, sp, #0xc             ; 0223F504 0c208de2
	ldm      r6, {r0, r1}             ; 0223F508 030096e8
	bl       ScriptSub_0210C828       ; 0223F50C c534fbeb
	cmp      r0, #0                   ; 0223F510 000050e3
	addle    sp, sp, #0x18            ; 0223F514 18d08dd2
	pople    {r4, r5, r6, pc}         ; 0223F518 7080bdd8
	ldr      r0, [sp, #0xc]           ; 0223F51C 0c009de5
	bl       SpeciesGetInfo           ; 0223F520 acb4f9eb
	ldr      r0, [r0, #4]             ; 0223F524 040090e5
	ldrsh    r0, [r0, #0xe]           ; 0223F528 fe00d0e1
	bl       MsgGetStringBank7        ; 0223F52C d01bfbeb
	mov      r1, r0                   ; 0223F530 0010a0e1
	mov      r0, #0                   ; 0223F534 0000a0e3
	bl       MsgNameSlotSet           ; 0223F538 ff96f9eb
.loc_0223F53C:
	add      sp, sp, #0x18            ; 0223F53C 18d08de2
	pop      {r4, r5, r6, pc}         ; 0223F540 7080bde8
	.word    0x81848DA9          ; 0223F544


Sub_0223F548::
; Leaf function (calls nothing)
; arm at 0x0223F548, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0223F548 10009fe5
	ldr      r0, [r0]                 ; 0223F54C 000090e5
	cmp      r0, #0                   ; 0223F550 000050e3
	ldrshne  r0, [r0, #0x3c]          ; 0223F554 fc03d011
	moveq    r0, #0x36                ; 0223F558 3600a003
	bx       lr                       ; 0223F55C 1eff2fe1
	.word    0x02263938          ; 0223F560


Memcpy_0223F564::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0223F564, 0x60 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0223F564 f0412de9
	mov      r6, #0                   ; 0223F568 0060a0e3
	; ptr 0x02260C1C
	ldr      r4, [pc, #0x4c]          ; 0223F56C 4c409fe5
	mov      r5, r6                   ; 0223F570 0650a0e1
	mov      r3, #6                   ; 0223F574 0630a0e3
	mov      ip, #0x18                ; 0223F578 18c0a0e3
.loc_0223F57C:
	mla      r8, r6, ip, r4           ; 0223F57C 964c28e0
	mov      r7, r5                   ; 0223F580 0570a0e1
.loc_0223F584:
	mla      lr, r7, r3, r8           ; 0223F584 97832ee0
	ldrsh    lr, [lr, #2]             ; 0223F588 f2e0dee1
	cmp      r0, lr                   ; 0223F58C 0e0050e1
	streq    r6, [r1]                 ; 0223F590 00608105
	streq    r7, [r2]                 ; 0223F594 00708205
	moveq    r0, #1                   ; 0223F598 0100a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 0223F59C f081bd08
	add      r7, r7, #1               ; 0223F5A0 017087e2
	cmp      r7, #4                   ; 0223F5A4 040057e3
	blt      .loc_0223F584            ; 0223F5A8 f5ffffba
	add      r6, r6, #1               ; 0223F5AC 016086e2
	cmp      r6, #3                   ; 0223F5B0 030056e3
	blt      .loc_0223F57C            ; 0223F5B4 f0ffffba
	mov      r0, #0                   ; 0223F5B8 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0223F5BC f081bde8
	.word    0x02260C1C          ; 0223F5C0


Sub_0223F5C4::
; Leaf function (calls nothing)
; arm at 0x0223F5C4, 0x78 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0223F5C4 f0412de9
	ldr      r8, [pc, #0x60]          ; 0223F5C8 60809fe5
	mov      r7, r0                   ; 0223F5CC 0070a0e1
	ldr      r0, [r8]                 ; 0223F5D0 000098e5
	mov      r6, r1                   ; 0223F5D4 0160a0e1
	mov      r5, r2                   ; 0223F5D8 0250a0e1
	mov      r4, r3                   ; 0223F5DC 0340a0e1
	cmp      r0, #0                   ; 0223F5E0 000050e3
	popne    {r4, r5, r6, r7, r8, pc} ; 0223F5E4 f081bd18
	; func pointer
	ldr      r0, [pc, #0x44]          ; 0223F5E8 44009fe5
	mov      r1, #0x200               ; 0223F5EC 021ca0e3
	bl       TaskCreate               ; 0223F5F0 8de6f8eb
	; func pointer
	ldr      r1, [pc, #0x3c]          ; 0223F5F4 3c109fe5
	mov      r2, #0                   ; 0223F5F8 0020a0e3
	str      r1, [r0, #0x10]          ; 0223F5FC 101080e5
	str      r2, [r0, #0x20]          ; 0223F600 202080e5
	sub      r1, r2, #1               ; 0223F604 011042e2
	str      r1, [r0, #0x24]          ; 0223F608 241080e5
	str      r2, [r0, #0x1c]          ; 0223F60C 1c2080e5
	str      r6, [r0, #0x28]          ; 0223F610 286080e5
	ldr      r1, [sp, #0x18]          ; 0223F614 18109de5
	str      r4, [r0, #0x38]          ; 0223F618 384080e5
	str      r1, [r0, #0x3c]          ; 0223F61C 3c1080e5
	str      r5, [r0, #0x2c]          ; 0223F620 2c5080e5
	str      r7, [r0, #0x40]          ; 0223F624 407080e5
	str      r0, [r8]                 ; 0223F628 000088e5
	pop      {r4, r5, r6, r7, r8, pc} ; 0223F62C f081bde8
	.word    0x0226393C          ; 0223F630
	; func pointer -> Sub_0223F63C
	.word    0x0223F63C          ; 0223F634
	; func pointer -> Sub_0223F9E4
	.word    0x0223F9E4          ; 0223F638


Sub_0223F63C::
; General logic (not yet identified)
; arm at 0x0223F63C, 0xBC bytes
; calls: Sub_0223FEE0, Sub_0223F6F8
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0223F63C 10402de9
	bl       TaskGetCurrent           ; 0223F640 bee6f8eb
	mov      r4, r0                   ; 0223F644 0040a0e1
	bl       Sub_0223FEE0             ; 0223F648 240200eb
	ldr      r1, [r4, #0x24]          ; 0223F64C 241094e5
	mvn      r0, #0                   ; 0223F650 0000e0e3
	cmp      r1, r0                   ; 0223F654 000051e1
	strne    r1, [r4, #0x20]          ; 0223F658 20108415
	strne    r0, [r4, #0x24]          ; 0223F65C 24008415
	ldr      r2, [r4, #0x20]          ; 0223F660 202094e5
	cmp      r2, #0xc8                ; 0223F664 c80052e3
	bgt      .loc_0223F67C            ; 0223F668 030000ca
	popge    {r4, pc}                 ; 0223F66C 1080bda8
	cmp      r2, #0                   ; 0223F670 000052e3
	beq      .loc_0223F6B4            ; 0223F674 0e00000a
	pop      {r4, pc}                 ; 0223F678 1080bde8
.loc_0223F67C:
	cmp      r2, #0x190               ; 0223F67C 190e52e3
	bgt      .loc_0223F68C            ; 0223F680 010000ca
	beq      .loc_0223F6C8            ; 0223F684 0f00000a
	pop      {r4, pc}                 ; 0223F688 1080bde8
.loc_0223F68C:
	ldr      r1, [pc, #0x5c]          ; 0223F68C 5c109fe5
	cmp      r2, r1                   ; 0223F690 010052e1
	popgt    {r4, pc}                 ; 0223F694 1080bdc8
	sub      r0, r1, #1               ; 0223F698 010041e2
	cmp      r2, r0                   ; 0223F69C 000052e1
	poplt    {r4, pc}                 ; 0223F6A0 1080bdb8
	popeq    {r4, pc}                 ; 0223F6A4 1080bd08
	cmp      r2, r1                   ; 0223F6A8 010052e1
	beq      .loc_0223F6E4            ; 0223F6AC 0c00000a
	pop      {r4, pc}                 ; 0223F6B0 1080bde8
.loc_0223F6B4:
	mov      r0, r4                   ; 0223F6B4 0400a0e1
	bl       Sub_0223F6F8             ; 0223F6B8 0e0000eb
	ldr      r0, [pc, #0x30]          ; 0223F6BC 30009fe5
	str      r0, [r4, #0x24]          ; 0223F6C0 240084e5
	pop      {r4, pc}                 ; 0223F6C4 1080bde8
.loc_0223F6C8:
	ldr      r2, [r4, #0x34]          ; 0223F6C8 342094e5
	cmn      r2, #1                   ; 0223F6CC 010072e3
	ldrne    r1, [r4, #0x2c]          ; 0223F6D0 2c109415
	ldrne    r0, [pc, #0x14]          ; 0223F6D4 14009f15
	strne    r2, [r1]                 ; 0223F6D8 00208115
	strne    r0, [r4, #0x24]          ; 0223F6DC 24008415
	pop      {r4, pc}                 ; 0223F6E0 1080bde8
.loc_0223F6E4:
	mov      r0, r4                   ; 0223F6E4 0400a0e1
	bl       TaskDelete               ; 0223F6E8 8ae6f8eb
	pop      {r4, pc}                 ; 0223F6EC 1080bde8
	.word    0x00002710          ; 0223F6F0
	.word    0x0000270F          ; 0223F6F4


Sub_0223F6F8::
; General logic (not yet identified)
; arm at 0x0223F6F8, 0x2EC bytes
; calls: Sub_02247170, Sub_02247414, Memcpy_0223FC7C, Sub_0223FD1C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0223F6F8 f04f2de9
	sub      sp, sp, #0x6c            ; 0223F6FC 6cd04de2
	mov      r2, #0                   ; 0223F700 0020a0e3
	mov      sl, r0                   ; 0223F704 00a0a0e1
	sub      r1, r2, #1               ; 0223F708 011042e2
	ldr      r0, [pc, #0x2bc]         ; 0223F70C bc029fe5
	str      r2, [sl, #0x54]          ; 0223F710 54208ae5
	str      r2, [sl, #0x58]          ; 0223F714 58208ae5
	str      r1, [sl, #0x30]          ; 0223F718 30108ae5
	str      r1, [sl, #0x34]          ; 0223F71C 34108ae5
	ldr      r0, [r0]                 ; 0223F720 000090e5
	mov      r1, #0x28                ; 0223F724 2810a0e3
	mov      r2, #4                   ; 0223F728 0420a0e3
	bl       HeapAlloc                ; 0223F72C e6a3f7eb
	movs     r4, r0                   ; 0223F730 0040b0e1
	beq      .loc_0223F73C            ; 0223F734 0000000a
	bl       AllocCountInc            ; 0223F738 76eaf8eb
.loc_0223F73C:
	mov      r0, #0                   ; 0223F73C 0000a0e3
	str      r4, [sl, #0x5c]          ; 0223F740 5c408ae5
	bl       Sub_02080E98             ; 0223F744 d305f9eb
	mov      sb, #1                   ; 0223F748 0190a0e3
	str      r0, [sl, #0xb0]          ; 0223F74C b0008ae5
	mov      r0, sb                   ; 0223F750 0900a0e1
	bl       Sub_02080E98             ; 0223F754 cf05f9eb
	mov      r8, #0x42                ; 0223F758 4280a0e3
	str      r0, [sl, #0xb4]          ; 0223F75C b4008ae5
	mov      r0, r8                   ; 0223F760 0800a0e1
	bl       Sub_02088154             ; 0223F764 7a22f9eb
	add      r0, r0, #1               ; 0223F768 010080e2
	lsl      r0, r0, #0x10            ; 0223F76C 0008a0e1
	lsr      r1, r0, #0x10            ; 0223F770 2018a0e1
	mov      r0, sb                   ; 0223F774 0900a0e1
	bl       Sub_02080DF8             ; 0223F778 9e05f9eb
	mov      r1, #0                   ; 0223F77C 0010a0e3
	str      r0, [sl, #0xb8]          ; 0223F780 b8008ae5
	add      r0, sb, #0x20000         ; 0223F784 020889e2
	str      r0, [sp, #0x48]          ; 0223F788 48008de5
	mov      r0, #0x30                ; 0223F78C 3000a0e3
	mov      r7, #0x60                ; 0223F790 6070a0e3
	mov      r6, #0x64                ; 0223F794 6460a0e3
	mov      fp, #0x45                ; 0223F798 45b0a0e3
	str      r0, [sp, #0x4c]          ; 0223F79C 4c008de5
	str      r7, [sp, #0x50]          ; 0223F7A0 50708de5
	strb     r6, [sp, #0x60]          ; 0223F7A4 6060cde5
	add      r5, sp, #0x48            ; 0223F7A8 48508de2
	mov      r0, fp                   ; 0223F7AC 0b00a0e1
	mov      r2, r1                   ; 0223F7B0 0120a0e1
	mov      r3, r1                   ; 0223F7B4 0130a0e1
	str      r5, [sp]                 ; 0223F7B8 00508de5
	bl       ObjCreate                ; 0223F7BC 7a14f9eb
	str      r0, [sl, #0x44]          ; 0223F7C0 44008ae5
	mov      r1, #0                   ; 0223F7C4 0010a0e3
	ldr      r4, [pc, #0x204]         ; 0223F7C8 04429fe5
	mov      r0, #0x80                ; 0223F7CC 8000a0e3
	str      r0, [sp, #0x4c]          ; 0223F7D0 4c008de5
	str      r7, [sp, #0x50]          ; 0223F7D4 50708de5
	strb     r6, [sp, #0x60]          ; 0223F7D8 6060cde5
	str      r4, [sp, #0x48]          ; 0223F7DC 48408de5
	str      r5, [sp]                 ; 0223F7E0 00508de5
	mov      r0, #0x46                ; 0223F7E4 4600a0e3
	mov      r2, r1                   ; 0223F7E8 0120a0e1
	mov      r3, r1                   ; 0223F7EC 0130a0e1
	bl       ObjCreate                ; 0223F7F0 6d14f9eb
	str      r0, [sl, #0x48]          ; 0223F7F4 48008ae5
	mov      r1, #0                   ; 0223F7F8 0010a0e3
	mov      r0, #0xd0                ; 0223F7FC d000a0e3
	str      r0, [sp, #0x4c]          ; 0223F800 4c008de5
	str      r7, [sp, #0x50]          ; 0223F804 50708de5
	strb     r6, [sp, #0x60]          ; 0223F808 6060cde5
	str      r4, [sp, #0x48]          ; 0223F80C 48408de5
	str      r5, [sp]                 ; 0223F810 00508de5
	mov      r0, #0x47                ; 0223F814 4700a0e3
	mov      r2, r1                   ; 0223F818 0120a0e1
	mov      r3, r1                   ; 0223F81C 0130a0e1
	bl       ObjCreate                ; 0223F820 6114f9eb
	str      r0, [sl, #0x4c]          ; 0223F824 4c008ae5
	mov      r0, #0                   ; 0223F828 0000a0e3
	mov      r1, #0                   ; 0223F82C 0010a0e3
	str      r4, [sp, #0x48]          ; 0223F830 48408de5
	str      r0, [sp, #0x4c]          ; 0223F834 4c008de5
	str      r0, [sp, #0x50]          ; 0223F838 50008de5
	str      r5, [sp]                 ; 0223F83C 00508de5
	mov      r5, #2                   ; 0223F840 0250a0e3
	mov      r0, #0x4b                ; 0223F844 4b00a0e3
	mov      r2, r5                   ; 0223F848 0520a0e1
	mov      r3, r1                   ; 0223F84C 0130a0e1
	bl       ObjCreate                ; 0223F850 5514f9eb
	str      r0, [sl, #0x50]          ; 0223F854 50008ae5
	; ptr 0x02260994
	ldr      r1, [pc, #0x178]         ; 0223F858 78119fe5
	; ptr 0x02260990
	ldr      r0, [pc, #0x178]         ; 0223F85C 78019fe5
	ldrh     r7, [r1]                 ; 0223F860 b070d1e1
	ldrh     r6, [r1, #2]             ; 0223F864 b260d1e1
	mov      r2, r8                   ; 0223F868 0820a0e1
	strh     r7, [sp, #0x10]          ; 0223F86C b071cde1
	strh     r6, [sp, #0x12]          ; 0223F870 b261cde1
	ldrh     r7, [r1, #4]             ; 0223F874 b470d1e1
	ldrh     r1, [r1, #6]             ; 0223F878 b610d1e1
	ldrh     r8, [r0]                 ; 0223F87C b080d0e1
	mov      r6, #0xa                 ; 0223F880 0a60a0e3
	strh     r1, [sp, #0x16]          ; 0223F884 b611cde1
	strh     r7, [sp, #0x14]          ; 0223F888 b471cde1
	ldrh     r7, [r0, #2]             ; 0223F88C b270d0e1
	add      r4, sp, #0x10            ; 0223F890 10408de2
	add      r3, sp, #0xc             ; 0223F894 0c308de2
	strh     r8, [sp, #0xc]           ; 0223F898 bc80cde1
	strh     r7, [sp, #0xe]           ; 0223F89C be70cde1
	str      r6, [sp]                 ; 0223F8A0 00608de5
	str      r4, [sp, #4]             ; 0223F8A4 04408de5
	str      r3, [sp, #8]             ; 0223F8A8 08308de5
	ldr      r3, [sl, #0xb8]          ; 0223F8AC b8309ae5
	mov      r0, #0                   ; 0223F8B0 0000a0e3
	mov      r1, sb                   ; 0223F8B4 0910a0e1
	add      r3, r3, #1               ; 0223F8B8 013083e2
	bl       Sub_02087A48             ; 0223F8BC 6120f9eb
	add      r0, sl, #0x30            ; 0223F8C0 30008ae2
	str      r0, [sp]                 ; 0223F8C4 00008de5
	mov      r4, #3                   ; 0223F8C8 0340a0e3
	ldr      r2, [sl, #0x38]          ; 0223F8CC 38209ae5
	; func pointer
	ldr      r3, [pc, #0x108]         ; 0223F8D0 08319fe5
	mov      r0, #0                   ; 0223F8D4 0000a0e3
	mov      r1, r4                   ; 0223F8D8 0410a0e1
	bl       Sub_02097B54             ; 0223F8DC 9c60f9eb
	mov      r3, r0                   ; 0223F8E0 0030a0e1
	mov      r0, #0                   ; 0223F8E4 0000a0e3
	ldr      r1, [sl, #0x44]          ; 0223F8E8 44109ae5
	str      r3, [sl, #0x54]          ; 0223F8EC 54308ae5
	mov      r2, r0                   ; 0223F8F0 0020a0e1
	bl       Sub_02098B6C             ; 0223F8F4 9c64f9eb
	ldr      r1, [sl, #0x48]          ; 0223F8F8 48109ae5
	ldr      r3, [sl, #0x54]          ; 0223F8FC 54309ae5
	mov      r0, sb                   ; 0223F900 0900a0e1
	mov      r2, #0                   ; 0223F904 0020a0e3
	bl       Sub_02098B6C             ; 0223F908 9764f9eb
	ldr      r1, [sl, #0x4c]          ; 0223F90C 4c109ae5
	ldr      r3, [sl, #0x54]          ; 0223F910 54309ae5
	mov      r0, r5                   ; 0223F914 0500a0e1
	mov      r2, #0                   ; 0223F918 0020a0e3
	bl       Sub_02098B6C             ; 0223F91C 9264f9eb
	mov      r0, #0                   ; 0223F920 0000a0e3
	str      r4, [sp, #0x2c]          ; 0223F924 2c408de5
	mov      r4, #0x10                ; 0223F928 1040a0e3
	str      r0, [sp, #0x18]          ; 0223F92C 18008de5
	str      r0, [sp, #0x1c]          ; 0223F930 1c008de5
	str      r0, [sp, #0x20]          ; 0223F934 20008de5
	str      r0, [sp, #0x30]          ; 0223F938 30008de5
	strh     r0, [sp, #0x40]          ; 0223F93C b004cde1
	mov      r0, #0xe                 ; 0223F940 0e00a0e3
	str      r0, [sp, #0x28]          ; 0223F944 28008de5
	sub      r0, r0, #0xf             ; 0223F948 0f0040e2
	strh     r0, [sp, #0x46]          ; 0223F94C b604cde1
	str      r0, [sp, #0x34]          ; 0223F950 34008de5
	mov      r0, #8                   ; 0223F954 0800a0e3
	strh     r0, [sp, #0x3c]          ; 0223F958 bc03cde1
	strh     r0, [sp, #0x3a]          ; 0223F95C ba03cde1
	mov      r0, #0xb                 ; 0223F960 0b00a0e3
	strh     r0, [sp, #0x3e]          ; 0223F964 be03cde1
	add      r0, sl, #0x60            ; 0223F968 60008ae2
	add      r1, sp, #0x18            ; 0223F96C 18108de2
	str      sb, [sp, #0x24]          ; 0223F970 24908de5
	strh     r4, [sp, #0x38]          ; 0223F974 b843cde1
	bl       Thunk_02088E5C           ; 0223F978 3725f9eb
	mov      r0, #0                   ; 0223F97C 0000a0e3
	str      r0, [sp]                 ; 0223F980 00008de5
	str      r0, [sp, #4]             ; 0223F984 04008de5
	mov      r1, r0                   ; 0223F988 0010a0e1
	ldr      r0, [sl, #0x5c]          ; 0223F98C 5c009ae5
	mov      r2, sb                   ; 0223F990 0920a0e1
	mov      r3, #0xd                 ; 0223F994 0d30a0e3
	bl       Sub_02247170             ; 0223F998 f41d00eb
	add      r0, fp, #0xfe0           ; 0223F99C fe0e8be2
	bl       Sub_02247414             ; 0223F9A0 9b1e00eb
	ldr      r1, [sl, #0x38]          ; 0223F9A4 38109ae5
	mov      r0, sl                   ; 0223F9A8 0a00a0e1
	mov      r2, r4                   ; 0223F9AC 0420a0e1
	bl       Memcpy_0223FC7C          ; 0223F9B0 b10000eb
	ldr      r1, [sl, #0x38]          ; 0223F9B4 38109ae5
	ldr      r2, [sl, #0x3c]          ; 0223F9B8 3c209ae5
	mov      r3, r4                   ; 0223F9BC 0430a0e1
	mov      r0, sl                   ; 0223F9C0 0a00a0e1
	bl       Sub_0223FD1C             ; 0223F9C4 d40000eb
	add      sp, sp, #0x6c            ; 0223F9C8 6cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223F9CC f08fbde8
	.word    0x02173614          ; 0223F9D0
	.word    0x00020021          ; 0223F9D4
	.word    0x02260994          ; 0223F9D8
	.word    0x02260990          ; 0223F9DC
	; func pointer -> Sub_0223FAD8
	.word    0x0223FAD8          ; 0223F9E0


Sub_0223F9E4::
; General logic (not yet identified)
; arm at 0x0223F9E4, 0xF4 bytes
; calls: Sub_022474D8
; called from 0 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0223F9E4 30402de9
	sub      sp, sp, #0xc             ; 0223F9E8 0cd04de2
	bl       TaskGetCurrent           ; 0223F9EC d3e5f8eb
	mov      r4, r0                   ; 0223F9F0 0040a0e1
	ldr      r0, [r4, #0x54]          ; 0223F9F4 540094e5
	cmp      r0, #0                   ; 0223F9F8 000050e3
	beq      .loc_0223FA04            ; 0223F9FC 0000000a
	bl       Sub_0209889C             ; 0223FA00 a563f9eb
.loc_0223FA04:
	ldr      r0, [r4, #0x58]          ; 0223FA04 580094e5
	cmp      r0, #0                   ; 0223FA08 000050e3
	beq      .loc_0223FA14            ; 0223FA0C 0000000a
	bl       Sub_0209889C             ; 0223FA10 a163f9eb
.loc_0223FA14:
	ldr      r0, [r4, #0x44]          ; 0223FA14 440094e5
	bl       ObjDestroy               ; 0223FA18 e114f9eb
	ldr      r0, [r4, #0x48]          ; 0223FA1C 480094e5
	bl       ObjDestroy               ; 0223FA20 df14f9eb
	ldr      r0, [r4, #0x4c]          ; 0223FA24 4c0094e5
	bl       ObjDestroy               ; 0223FA28 dd14f9eb
	ldr      r0, [r4, #0x50]          ; 0223FA2C 500094e5
	bl       ObjDestroy               ; 0223FA30 db14f9eb
	add      r0, r4, #0x60            ; 0223FA34 600084e2
	bl       GfxResourceFree          ; 0223FA38 f625f9eb
	bl       Sub_022474D8             ; 0223FA3C a51e00eb
	ldr      r1, [r4, #0xb0]          ; 0223FA40 b01094e5
	mov      r0, #0                   ; 0223FA44 0000a0e3
	bl       Sub_02080EC0             ; 0223FA48 1c05f9eb
	mov      r0, #1                   ; 0223FA4C 0100a0e3
	ldr      r1, [r4, #0xb4]          ; 0223FA50 b41094e5
	bl       Sub_02080EC0             ; 0223FA54 1905f9eb
	ldr      r4, [r4, #0x5c]          ; 0223FA58 5c4094e5
	cmp      r4, #0                   ; 0223FA5C 000054e3
	beq      .loc_0223FA68            ; 0223FA60 0000000a
	bl       AllocCountDec            ; 0223FA64 b1e9f8eb
.loc_0223FA68:
	ldr      r0, [pc, #0x60]          ; 0223FA68 60009fe5
	mov      r1, r4                   ; 0223FA6C 0410a0e1
	ldr      r0, [r0]                 ; 0223FA70 000090e5
	bl       HeapFree                 ; 0223FA74 20a3f7eb
	mov      r4, #0                   ; 0223FA78 0040a0e3
	mov      r5, #0x20                ; 0223FA7C 2050a0e3
	str      r5, [sp]                 ; 0223FA80 00508de5
	str      r5, [sp, #4]             ; 0223FA84 04508de5
	mov      r0, r4                   ; 0223FA88 0400a0e1
	mov      r1, r4                   ; 0223FA8C 0410a0e1
	mov      r2, r4                   ; 0223FA90 0420a0e1
	mov      r3, r4                   ; 0223FA94 0430a0e1
	str      r4, [sp, #8]             ; 0223FA98 08408de5
	bl       GfxDrawClipped           ; 0223FA9C 94f6f8eb
	str      r5, [sp]                 ; 0223FAA0 00508de5
	str      r5, [sp, #4]             ; 0223FAA4 04508de5
	mov      r0, r4                   ; 0223FAA8 0400a0e1
	mov      r2, r4                   ; 0223FAAC 0420a0e1
	mov      r3, r4                   ; 0223FAB0 0430a0e1
	mov      r1, #1                   ; 0223FAB4 0110a0e3
	str      r4, [sp, #8]             ; 0223FAB8 08408de5
	bl       GfxDrawClipped           ; 0223FABC 8cf6f8eb
	ldr      r0, [pc, #0xc]           ; 0223FAC0 0c009fe5
	str      r4, [r0]                 ; 0223FAC4 004080e5
	add      sp, sp, #0xc             ; 0223FAC8 0cd08de2
	pop      {r4, r5, pc}             ; 0223FACC 3080bde8
	.word    0x02173614          ; 0223FAD0
	.word    0x0226393C          ; 0223FAD4


Sub_0223FAD8::
; General logic (not yet identified)
; arm at 0x0223FAD8, 0xF4 bytes
; calls: Memcpy_0223FC7C, Sub_0223FD1C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0223FAD8 70402de9
	ldr      r1, [pc, #0xe4]          ; 0223FADC e4109fe5
	mov      r6, r0                   ; 0223FAE0 0060a0e1
	ldr      r4, [r1]                 ; 0223FAE4 004091e5
	ldr      r1, [r4, #0x1c]          ; 0223FAE8 1c1094e5
	bic      r1, r1, #0x40            ; 0223FAEC 4010c1e3
	str      r1, [r4, #0x1c]          ; 0223FAF0 1c1084e5
	bl       Sub_0209877C             ; 0223FAF4 2063f9eb
	cmp      r0, #0                   ; 0223FAF8 000050e3
	ldrne    r1, [r6, #0xc]           ; 0223FAFC 0c109615
	ldrne    r0, [r4, #0x38]          ; 0223FB00 38009415
	cmpne    r0, r1                   ; 0223FB04 01005011
	beq      .loc_0223FB1C            ; 0223FB08 0300000a
	mov      r5, #0                   ; 0223FB0C 0050a0e3
	mov      r0, r4                   ; 0223FB10 0400a0e1
	mov      r2, r5                   ; 0223FB14 0520a0e1
	b        .loc_0223FB44            ; 0223FB18 090000ea
.loc_0223FB1C:
	mov      r0, r6                   ; 0223FB1C 0600a0e1
	mov      r1, #2                   ; 0223FB20 0210a0e3
	bl       Sub_02098704             ; 0223FB24 f662f9eb
	cmp      r0, #0                   ; 0223FB28 000050e3
	beq      .loc_0223FB68            ; 0223FB2C 0d00000a
	mov      r5, #0                   ; 0223FB30 0050a0e3
	mov      r0, r4                   ; 0223FB34 0400a0e1
	mov      r1, r5                   ; 0223FB38 0510a0e1
	mov      r2, r5                   ; 0223FB3C 0520a0e1
	str      r5, [r6, #0xc]           ; 0223FB40 0c5086e5
.loc_0223FB44:
	bl       Memcpy_0223FC7C          ; 0223FB44 4c0000eb
	ldr      r1, [r4, #0x38]          ; 0223FB48 381094e5
	mov      r0, r4                   ; 0223FB4C 0400a0e1
	mov      r2, r5                   ; 0223FB50 0520a0e1
	mov      r3, #0x10                ; 0223FB54 1030a0e3
	bl       Sub_0223FD1C             ; 0223FB58 6f0000eb
	ldr      r0, [r4, #0x1c]          ; 0223FB5C 1c0094e5
	orr      r0, r0, #0x40            ; 0223FB60 400080e3
	str      r0, [r4, #0x1c]          ; 0223FB64 1c0084e5
.loc_0223FB68:
	ldr      r0, [r4, #0x1c]          ; 0223FB68 1c0094e5
	tst      r0, #8                   ; 0223FB6C 080010e3
	popeq    {r4, r5, r6, pc}         ; 0223FB70 7080bd08
	ldr      r0, [r4, #0x38]          ; 0223FB74 380094e5
	add      r0, r4, r0, lsl #2       ; 0223FB78 000184e0
	ldr      r0, [r0, #0x44]          ; 0223FB7C 440090e5
	bl       ObjGetAnim               ; 0223FB80 f014f9eb
	cmp      r0, #1                   ; 0223FB84 010050e3
	popne    {r4, r5, r6, pc}         ; 0223FB88 7080bd18
	ldr      r0, [r4, #0x38]          ; 0223FB8C 380094e5
	add      r0, r4, r0, lsl #2       ; 0223FB90 000184e0
	ldr      r0, [r0, #0x44]          ; 0223FB94 440090e5
	bl       ObjGetFlags              ; 0223FB98 4e15f9eb
	tst      r0, #0x40                ; 0223FB9C 400010e3
	popeq    {r4, r5, r6, pc}         ; 0223FBA0 7080bd08
	ldr      r0, [r4, #0x38]          ; 0223FBA4 380094e5
	mov      r1, #2                   ; 0223FBA8 0210a0e3
	add      r0, r4, r0, lsl #2       ; 0223FBAC 000184e0
	ldr      r0, [r0, #0x44]          ; 0223FBB0 440090e5
	bl       ObjSetAnim               ; 0223FBB4 d114f9eb
	ldr      r0, [r4, #0x1c]          ; 0223FBB8 1c0094e5
	bic      r0, r0, #8               ; 0223FBBC 0800c0e3
	str      r0, [r4, #0x1c]          ; 0223FBC0 1c0084e5
	pop      {r4, r5, r6, pc}         ; 0223FBC4 7080bde8
	.word    0x0226393C          ; 0223FBC8


Sub_0223FBCC::
; Uses multiply instructions
; arm at 0x0223FBCC, 0xB0 bytes
; calls: Sub_0223FD1C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0223FBCC 38402de9
	ldr      r2, [pc, #0x9c]          ; 0223FBD0 9c209fe5
	mov      r1, #1                   ; 0223FBD4 0110a0e3
	mov      r4, r0                   ; 0223FBD8 0040a0e1
	ldr      r5, [r2]                 ; 0223FBDC 005092e5
	bl       Sub_02098704             ; 0223FBE0 c762f9eb
	cmp      r0, #0                   ; 0223FBE4 000050e3
	bne      .loc_0223FBFC            ; 0223FBE8 0300001a
	mov      r0, r4                   ; 0223FBEC 0400a0e1
	bl       Sub_02098730             ; 0223FBF0 ce62f9eb
	cmp      r0, #0                   ; 0223FBF4 000050e3
	beq      .loc_0223FC44            ; 0223FBF8 1100000a
.loc_0223FBFC:
	ldr      r0, [r5, #0x1c]          ; 0223FBFC 1c0095e5
	tst      r0, #0x40                ; 0223FC00 400010e3
	bne      .loc_0223FC44            ; 0223FC04 0e00001a
	mov      r0, #1                   ; 0223FC08 0100a0e3
	bl       SoundEffectPlay          ; 0223FC0C 7031f9eb
	ldr      ip, [r5, #0x38]          ; 0223FC10 38c095e5
	ldr      r2, [r4, #0xc]           ; 0223FC14 0c2094e5
	mov      r1, #6                   ; 0223FC18 0610a0e3
	; ptr 0x02260C1E
	ldr      r3, [pc, #0x54]          ; 0223FC1C 54309fe5
	mov      r0, #0x18                ; 0223FC20 1800a0e3
	mul      r1, r2, r1               ; 0223FC24 920101e0
	mla      r0, ip, r0, r3           ; 0223FC28 9c3020e0
	ldrsh    r1, [r1, r0]             ; 0223FC2C f01091e1
	ldr      r0, [r4, #0x30]          ; 0223FC30 300094e5
	bl       Sub_0209879C             ; 0223FC34 d862f9eb
	ldr      r0, [r4, #0x30]          ; 0223FC38 300094e5
	bl       Sub_02098830             ; 0223FC3C fb62f9eb
	pop      {r3, r4, r5, pc}         ; 0223FC40 3880bde8
.loc_0223FC44:
	mov      r0, r4                   ; 0223FC44 0400a0e1
	bl       Sub_0209877C             ; 0223FC48 cb62f9eb
	cmp      r0, #0                   ; 0223FC4C 000050e3
	ldrne    r2, [r4, #0xc]           ; 0223FC50 0c209415
	ldrne    r0, [r5, #0x3c]          ; 0223FC54 3c009515
	cmpne    r0, r2                   ; 0223FC58 02005011
	popeq    {r3, r4, r5, pc}         ; 0223FC5C 3880bd08
	ldr      r1, [r5, #0x38]          ; 0223FC60 381095e5
	mov      r0, r5                   ; 0223FC64 0500a0e1
	mov      r3, #0                   ; 0223FC68 0030a0e3
	bl       Sub_0223FD1C             ; 0223FC6C 2a0000eb
	pop      {r3, r4, r5, pc}         ; 0223FC70 3880bde8
	.word    0x0226393C          ; 0223FC74
	.word    0x02260C1E          ; 0223FC78


Memcpy_0223FC7C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0223FC7C, 0xA0 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0223FC7C f0472de9
	mov      sb, r0                   ; 0223FC80 0090a0e1
	ldr      r0, [sb, #0x38]          ; 0223FC84 380099e5
	mov      r8, r1                   ; 0223FC88 0180a0e1
	cmp      r8, r0                   ; 0223FC8C 000058e1
	bne      .loc_0223FC9C            ; 0223FC90 0100001a
	tst      r2, #0x10                ; 0223FC94 100012e3
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 0223FC98 f087bd08
.loc_0223FC9C:
	mov      r7, #0                   ; 0223FC9C 0070a0e3
	mov      sl, #3                   ; 0223FCA0 03a0a0e3
	mov      r4, #0x64                ; 0223FCA4 6440a0e3
	mov      r6, #0x63                ; 0223FCA8 6360a0e3
	mov      r5, #1                   ; 0223FCAC 0150a0e3
.loc_0223FCB0:
	add      r0, sb, r7, lsl #2       ; 0223FCB0 070189e0
	cmp      r7, r8                   ; 0223FCB4 080057e1
	ldr      r0, [r0, #0x44]          ; 0223FCB8 440090e5
	bne      .loc_0223FCD8            ; 0223FCBC 0500001a
	mov      r1, r6                   ; 0223FCC0 0610a0e1
	bl       Sub_02085004             ; 0223FCC4 ce14f9eb
	add      r0, sb, r7, lsl #2       ; 0223FCC8 070189e0
	ldr      r0, [r0, #0x44]          ; 0223FCCC 440090e5
	mov      r1, r5                   ; 0223FCD0 0510a0e1
	b        .loc_0223FCF8            ; 0223FCD4 070000ea
.loc_0223FCD8:
	mov      r1, r4                   ; 0223FCD8 0410a0e1
	bl       Sub_02085004             ; 0223FCDC c814f9eb
	ldr      r0, [sb, #0x38]          ; 0223FCE0 380099e5
	cmp      r7, r0                   ; 0223FCE4 000057e1
	bne      .loc_0223FCFC            ; 0223FCE8 0300001a
	add      r0, sb, r7, lsl #2       ; 0223FCEC 070189e0
	ldr      r0, [r0, #0x44]          ; 0223FCF0 440090e5
	mov      r1, sl                   ; 0223FCF4 0a10a0e1
.loc_0223FCF8:
	bl       ObjSetAnim               ; 0223FCF8 8014f9eb
.loc_0223FCFC:
	add      r7, r7, #1               ; 0223FCFC 017087e2
	cmp      r7, #3                   ; 0223FD00 030057e3
	blt      .loc_0223FCB0            ; 0223FD04 e9ffffba
	ldr      r0, [sb, #0x1c]          ; 0223FD08 1c0099e5
	str      r8, [sb, #0x38]          ; 0223FD0C 388089e5
	orr      r0, r0, #8               ; 0223FD10 080080e3
	str      r0, [sb, #0x1c]          ; 0223FD14 1c0089e5
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0223FD18 f087bde8


Sub_0223FD1C::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0223FD1C, 0x1C4 bytes
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0223FD1C f84f2de9
	sub      sp, sp, #0x28            ; 0223FD20 28d04de2
	mov      sl, r0                   ; 0223FD24 00a0a0e1
	ldr      r0, [sl, #0x38]          ; 0223FD28 38009ae5
	mov      r4, r1                   ; 0223FD2C 0140a0e1
	str      r2, [sp, #0xc]           ; 0223FD30 0c208de5
	cmp      r0, r4                   ; 0223FD34 040050e1
	bne      .loc_0223FD44            ; 0223FD38 0100001a
	tst      r3, #0x10                ; 0223FD3C 100013e3
	beq      .loc_0223FEA8            ; 0223FD40 5800000a
.loc_0223FD44:
	ldr      r0, [sl, #0x58]          ; 0223FD44 58009ae5
	cmp      r0, #0                   ; 0223FD48 000050e3
	beq      .loc_0223FD54            ; 0223FD4C 0000000a
	bl       Sub_0209889C             ; 0223FD50 d162f9eb
.loc_0223FD54:
	ldr      r0, [pc, #0x178]         ; 0223FD54 78019fe5
	bl       MsgSetupPack3Slot6       ; 0223FD58 cc19fbeb
	add      r0, sl, #0x60            ; 0223FD5C 60008ae2
	bl       CanvasClear              ; 0223FD60 5a25f9eb
	mov      r8, #0                   ; 0223FD64 0080a0e3
	; ptr 0x02260C1C
	ldr      r1, [pc, #0x168]         ; 0223FD68 68119fe5
	mov      r0, #0x18                ; 0223FD6C 1800a0e3
	mla      sb, r4, r0, r1           ; 0223FD70 941029e0
	mov      r7, r8                   ; 0223FD74 0870a0e1
	mvn      r6, #0                   ; 0223FD78 0060e0e3
	mov      r5, #8                   ; 0223FD7C 0850a0e3
	mov      fp, r8                   ; 0223FD80 08b0a0e1
	mov      r4, #6                   ; 0223FD84 0640a0e3
.loc_0223FD88:
	mul      r0, r7, r4               ; 0223FD88 970400e0
	ldrsh    r0, [sb, r0]             ; 0223FD8C f00099e1
	cmp      r0, r6                   ; 0223FD90 060050e1
	beq      .loc_0223FDC4            ; 0223FD94 0a00000a
	bl       Format_021064D8          ; 0223FD98 ce19fbeb
	str      r6, [sp]                 ; 0223FD9C 00608de5
	str      r0, [sp, #4]             ; 0223FDA0 04008de5
	mov      r1, r5                   ; 0223FDA4 0510a0e1
	add      r0, sl, #0x60            ; 0223FDA8 60008ae2
	lsl      r2, r7, #4               ; 0223FDAC 0722a0e1
	mov      r3, fp                   ; 0223FDB0 0b30a0e1
	bl       CanvasDrawText           ; 0223FDB4 3025f9eb
	add      r0, sl, #0x60            ; 0223FDB8 60008ae2
	bl       CanvasUpload             ; 0223FDBC 3825f9eb
	add      r8, r8, #1               ; 0223FDC0 018088e2
.loc_0223FDC4:
	add      r7, r7, #1               ; 0223FDC4 017087e2
	cmp      r7, #4                   ; 0223FDC8 040057e3
	blt      .loc_0223FD88            ; 0223FDCC edffffba
	add      r0, sl, #0x34            ; 0223FDD0 34008ae2
	str      r0, [sp]                 ; 0223FDD4 00008de5
	; func pointer
	ldr      r3, [pc, #0xfc]          ; 0223FDD8 fc309fe5
	ldr      r2, [sp, #0xc]           ; 0223FDDC 0c209de5
	mov      r1, r8                   ; 0223FDE0 0810a0e1
	mov      r0, #2                   ; 0223FDE4 0200a0e3
	bl       Sub_02097B54             ; 0223FDE8 595ff9eb
	str      r0, [sl, #0x58]          ; 0223FDEC 58008ae5
	cmp      r8, #0                   ; 0223FDF0 000058e3
	mov      r6, #0                   ; 0223FDF4 0060a0e3
	ble      .loc_0223FEA8            ; 0223FDF8 2a0000da
.loc_0223FDFC:
	lsl      r0, r6, #1               ; 0223FDFC 8600a0e1
	add      r0, r0, #0xb             ; 0223FE00 0b0080e2
	strh     r0, [sp, #0x12]          ; 0223FE04 b201cde1
	mov      r0, #0x12                ; 0223FE08 1200a0e3
	mov      r5, #7                   ; 0223FE0C 0750a0e3
	strh     r0, [sp, #0x14]          ; 0223FE10 b401cde1
	mov      r0, #2                   ; 0223FE14 0200a0e3
	sub      r2, sp, #8               ; 0223FE18 08204de2
	strh     r0, [sp, #0x16]          ; 0223FE1C b601cde1
	ldrh     r1, [sp, #0x12]          ; 0223FE20 b211dde1
	strh     r5, [r2]                 ; 0223FE24 b050c2e1
	ldrh     r0, [sp, #0x14]          ; 0223FE28 b401dde1
	strh     r1, [r2, #2]             ; 0223FE2C b210c2e1
	ldrh     r1, [sp, #0x16]          ; 0223FE30 b611dde1
	strh     r0, [r2, #4]             ; 0223FE34 b400c2e1
	add      r4, sp, #0x18            ; 0223FE38 18408de2
	strh     r1, [r2, #6]             ; 0223FE3C b610c2e1
	mov      r0, r4                   ; 0223FE40 0400a0e1
	ldm      r2, {r1, r2}             ; 0223FE44 060092e8
	mov      r3, #1                   ; 0223FE48 0130a0e3
	strh     r5, [sp, #0x10]          ; 0223FE4C b051cde1
	bl       Sub_02098D04             ; 0223FE50 ab63f9eb
	mov      r0, #0                   ; 0223FE54 0000a0e3
	str      r0, [sp, #4]             ; 0223FE58 04008de5
	ldr      r0, [sl, #0x58]          ; 0223FE5C 58009ae5
	sub      r5, sp, #0xc             ; 0223FE60 0c504de2
	mov      r3, r5                   ; 0223FE64 0530a0e1
	str      r0, [sp, #8]             ; 0223FE68 08008de5
	mov      r2, #4                   ; 0223FE6C 0420a0e3
.loc_0223FE70:
	ldrh     r1, [r4]                 ; 0223FE70 b010d4e1
	ldrh     r0, [r4, #2]             ; 0223FE74 b200d4e1
	add      r4, r4, #4               ; 0223FE78 044084e2
	subs     r2, r2, #1               ; 0223FE7C 012052e2
	strh     r0, [r3, #2]             ; 0223FE80 b200c3e1
	strh     r1, [r3], #4             ; 0223FE84 b410c3e0
	bne      .loc_0223FE70            ; 0223FE88 f8ffff1a
	lsl      r0, r6, #0x10            ; 0223FE8C 0608a0e1
	asr      r0, r0, #0x10            ; 0223FE90 4008a0e1
	ldm      r5, {r1, r2, r3}         ; 0223FE94 0e0095e8
	bl       Sub_02098A70             ; 0223FE98 f462f9eb
	add      r6, r6, #1               ; 0223FE9C 016086e2
	cmp      r6, r8                   ; 0223FEA0 080056e1
	blt      .loc_0223FDFC            ; 0223FEA4 d4ffffba
.loc_0223FEA8:
	ldr      r0, [sp, #0xc]           ; 0223FEA8 0c009de5
	lsl      r0, r0, #1               ; 0223FEAC 8000a0e1
	add      r1, r0, #0xb             ; 0223FEB0 0b1080e2
	lsl      r2, r1, #3               ; 0223FEB4 8121a0e1
	ldr      r0, [sl, #0x50]          ; 0223FEB8 50009ae5
	mov      r1, #0x38                ; 0223FEBC 3810a0e3
	bl       ObjSetPosition           ; 0223FEC0 e713f9eb
	ldr      r0, [sp, #0xc]           ; 0223FEC4 0c009de5
	str      r0, [sl, #0x3c]          ; 0223FEC8 3c008ae5
	add      sp, sp, #0x28            ; 0223FECC 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223FED0 f88fbde8
	.word    0x00001031          ; 0223FED4
	.word    0x02260C1C          ; 0223FED8
	; func pointer -> Sub_0223FBCC
	.word    0x0223FBCC          ; 0223FEDC


Sub_0223FEE0::
; Leaf function (calls nothing)
; arm at 0x0223FEE0, 0x70 bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [r0, #0x1c]          ; 0223FEE0 1c3090e5
	tst      r3, #4                   ; 0223FEE4 040013e3
	ldrne    r2, [pc, #0x58]          ; 0223FEE8 58209f15
	bicne    r1, r3, #4               ; 0223FEEC 0410c313
	strne    r2, [r0, #0x24]          ; 0223FEF0 24208015
	strne    r1, [r0, #0x1c]          ; 0223FEF4 1c108015
	bxne     lr                       ; 0223FEF8 1eff2f11
	ldr      r2, [r0, #0x20]          ; 0223FEFC 202090e5
	ldr      r1, [pc, #0x44]          ; 0223FF00 44109fe5
	cmp      r2, r1                   ; 0223FF04 010052e1
	bne      .loc_0223FF24            ; 0223FF08 0500001a
	tst      r3, #1                   ; 0223FF0C 010013e3
	bicne    r1, r3, #1               ; 0223FF10 0110c313
	movne    r2, #0x190               ; 0223FF14 192ea013
	strne    r2, [r0, #0x24]          ; 0223FF18 24208015
	strne    r1, [r0, #0x1c]          ; 0223FF1C 1c108015
	bxne     lr                       ; 0223FF20 1eff2f11
.loc_0223FF24:
	cmp      r2, #0x190               ; 0223FF24 190e52e3
	bxne     lr                       ; 0223FF28 1eff2f11
	tst      r3, #2                   ; 0223FF2C 020013e3
	ldrne    r1, [r0, #0x1c]          ; 0223FF30 1c109015
	ldrne    r2, [pc, #0x10]          ; 0223FF34 10209f15
	bicne    r1, r1, #2               ; 0223FF38 0210c113
	strne    r2, [r0, #0x24]          ; 0223FF3C 24208015
	strne    r1, [r0, #0x1c]          ; 0223FF40 1c108015
	bx       lr                       ; 0223FF44 1eff2fe1
	.word    0x00002710          ; 0223FF48
	.word    0x0000270F          ; 0223FF4C


Sub_0223FF50::
; Leaf function (calls nothing)
; arm at 0x0223FF50, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 0223FF50 18009fe5
	ldr      r1, [r0]                 ; 0223FF54 001090e5
	cmp      r1, #0                   ; 0223FF58 000051e3
	movne    r0, #0                   ; 0223FF5C 0000a013
	moveq    r1, #0                   ; 0223FF60 0010a003
	streq    r1, [r0]                 ; 0223FF64 00108005
	moveq    r0, #1                   ; 0223FF68 0100a003
	bx       lr                       ; 0223FF6C 1eff2fe1
	.word    0x0226393C          ; 0223FF70


Sub_0223FF74::
; Leaf function (calls nothing)
; arm at 0x0223FF74, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 0223FF74 14009fe5
	ldr      r1, [r0]                 ; 0223FF78 001090e5
	cmp      r1, #0                   ; 0223FF7C 000051e3
	ldrne    r0, [r1, #0x1c]          ; 0223FF80 1c009115
	orrne    r0, r0, #1               ; 0223FF84 01008013
	strne    r0, [r1, #0x1c]          ; 0223FF88 1c008115
	bx       lr                       ; 0223FF8C 1eff2fe1
	.word    0x0226393C          ; 0223FF90


Sub_0223FF94::
; Leaf function (calls nothing)
; arm at 0x0223FF94, 0x6C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0223FF94 70402de9
	ldr      r4, [pc, #0x54]          ; 0223FF98 54409fe5
	mov      r6, r0                   ; 0223FF9C 0060a0e1
	ldr      r0, [r4, #4]             ; 0223FFA0 040094e5
	mov      r5, r1                   ; 0223FFA4 0150a0e1
	cmp      r0, #0                   ; 0223FFA8 000050e3
	popne    {r4, r5, r6, pc}         ; 0223FFAC 7080bd18
	; func pointer
	ldr      r0, [pc, #0x40]          ; 0223FFB0 40009fe5
	mov      r1, #0x200               ; 0223FFB4 021ca0e3
	bl       TaskCreate               ; 0223FFB8 1be4f8eb
	; func pointer
	ldr      r1, [pc, #0x38]          ; 0223FFBC 38109fe5
	mov      r2, #0                   ; 0223FFC0 0020a0e3
	str      r1, [r0, #0x10]          ; 0223FFC4 101080e5
	str      r2, [r0, #0x20]          ; 0223FFC8 202080e5
	sub      r1, r2, #1               ; 0223FFCC 011042e2
	str      r1, [r0, #0x24]          ; 0223FFD0 241080e5
	str      r2, [r0, #0x1c]          ; 0223FFD4 1c2080e5
	strh     r6, [r0, #0x28]          ; 0223FFD8 b862c0e1
	str      r5, [r0, #0x30]          ; 0223FFDC 305080e5
	mov      r1, #1                   ; 0223FFE0 0110a0e3
	strh     r1, [r0, #0x3a]          ; 0223FFE4 ba13c0e1
	strh     r2, [r0, #0x3c]          ; 0223FFE8 bc23c0e1
	str      r0, [r4, #4]             ; 0223FFEC 040084e5
	pop      {r4, r5, r6, pc}         ; 0223FFF0 7080bde8
	.word    0x02263940          ; 0223FFF4
	; func pointer -> Sub_02240000
	.word    0x02240000          ; 0223FFF8
	; func pointer -> Sub_02240888
	.word    0x02240888          ; 0223FFFC


Sub_02240000::
; Contains a loop
; arm at 0x02240000, 0x888 bytes
; calls: Sub_0223F5C4, Sub_0223ED18, Sub_0223FF74, Sub_02240A94, Sub_022437B0, Sub_0223FF50, Memcpy_0223F564, Sub_02243784 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 02240000 f0432de9
	sub      sp, sp, #0x6c            ; 02240004 6cd04de2
	; ptr 0x0226099C
	ldr      r0, [pc, #0x83c]         ; 02240008 3c089fe5
	add      r1, sp, #0x14            ; 0224000C 14108de2
	ldrh     r3, [r0]                 ; 02240010 b030d0e1
	ldrh     r2, [r0, #2]             ; 02240014 b220d0e1
	mov      r5, #0                   ; 02240018 0050a0e3
	strh     r3, [sp, #0x18]          ; 0224001C b831cde1
	strh     r2, [sp, #0x1a]          ; 02240020 ba21cde1
	ldrh     r2, [r0, #4]             ; 02240024 b420d0e1
	ldrh     r0, [r0, #6]             ; 02240028 b600d0e1
	mov      r4, #1                   ; 0224002C 0140a0e3
	mov      sb, #3                   ; 02240030 0390a0e3
	strh     r2, [sp, #0x1c]          ; 02240034 bc21cde1
	strh     r0, [sp, #0x1e]          ; 02240038 be01cde1
	strh     r5, [r1]                 ; 0224003C b050c1e1
	strh     r5, [r1, #2]             ; 02240040 b250c1e1
	mov      r8, #0xc8                ; 02240044 c880a0e3
	bl       TaskGetCurrent           ; 02240048 3ce4f8eb
	mov      r6, r0                   ; 0224004C 0060a0e1
	ldr      r1, [r6, #0x24]          ; 02240050 241096e5
	sub      r0, r5, #1               ; 02240054 010045e2
	cmp      r1, r0                   ; 02240058 000051e1
	strne    r1, [r6, #0x20]          ; 0224005C 20108615
	strne    r0, [r6, #0x24]          ; 02240060 24008615
	ldr      r0, [r6, #0x20]          ; 02240064 200096e5
	ldr      r7, [pc, #0x7e0]         ; 02240068 e0779fe5
	cmp      r0, r7                   ; 0224006C 070050e1
	bgt      .loc_02240174            ; 02240070 3f0000ca
	sub      r1, r7, #1               ; 02240074 011047e2
	cmp      r0, r1                   ; 02240078 010050e1
	blt      .loc_02240090            ; 0224007C 030000ba
	beq      .loc_02240678            ; 02240080 7c01000a
	cmp      r0, r7                   ; 02240084 070050e1
	beq      .loc_022406B4            ; 02240088 8901000a
	b        .loc_0224083C            ; 0224008C ea0100ea
.loc_02240090:
	cmp      r0, #0x320               ; 02240090 320e50e3
	bgt      .loc_0224010C            ; 02240094 1c0000ca
	bge      .loc_022405A8            ; 02240098 420100aa
	cmp      r0, #0x190               ; 0224009C 190e50e3
	bgt      .loc_022400E0            ; 022400A0 0e0000ca
	bge      .loc_02240498            ; 022400A4 fb0000aa
	cmp      r0, #0                   ; 022400A8 000050e3
	bgt      .loc_022400B8            ; 022400AC 010000ca
	beq      .loc_0224024C            ; 022400B0 6500000a
	b        .loc_0224083C            ; 022400B4 e00100ea
.loc_022400B8:
	cmp      r0, #0xca                ; 022400B8 ca0050e3
	bgt      .loc_0224083C            ; 022400BC de0100ca
	cmp      r0, #0xc8                ; 022400C0 c80050e3
	blt      .loc_0224083C            ; 022400C4 dc0100ba
	beq      .loc_02240350            ; 022400C8 a000000a
	cmp      r0, #0xc9                ; 022400CC c90050e3
	beq      .loc_022403A8            ; 022400D0 b400000a
	cmp      r0, #0xca                ; 022400D4 ca0050e3
	beq      .loc_022403EC            ; 022400D8 c300000a
	b        .loc_0224083C            ; 022400DC d60100ea
.loc_022400E0:
	cmp      r0, #0x258               ; 022400E0 960f50e3
	bgt      .loc_022400FC            ; 022400E4 040000ca
	bge      .loc_0224058C            ; 022400E8 270100aa
	ldr      r4, [pc, #0x760]         ; 022400EC 60479fe5
	cmp      r0, r4                   ; 022400F0 040050e1
	beq      .loc_02240564            ; 022400F4 1a01000a
	b        .loc_0224083C            ; 022400F8 cf0100ea
.loc_022400FC:
	ldr      r1, [pc, #0x754]         ; 022400FC 54179fe5
	cmp      r0, r1                   ; 02240100 010050e1
	beq      .loc_02240598            ; 02240104 2301000a
	b        .loc_0224083C            ; 02240108 cb0100ea
.loc_0224010C:
	cmp      r0, #0x4b0               ; 0224010C 4b0e50e3
	bgt      .loc_02240144            ; 02240110 0b0000ca
	bge      .loc_022405E0            ; 02240114 310100aa
	cmp      r0, #0x3e8               ; 02240118 fa0f50e3
	bgt      .loc_02240134            ; 0224011C 040000ca
	bge      .loc_022405C4            ; 02240120 270100aa
	ldr      r1, [pc, #0x730]         ; 02240124 30179fe5
	cmp      r0, r1                   ; 02240128 010050e1
	beq      .loc_022405B4            ; 0224012C 2001000a
	b        .loc_0224083C            ; 02240130 c10100ea
.loc_02240134:
	ldr      r1, [pc, #0x724]         ; 02240134 24179fe5
	cmp      r0, r1                   ; 02240138 010050e1
	beq      .loc_022405D0            ; 0224013C 2301000a
	b        .loc_0224083C            ; 02240140 bd0100ea
.loc_02240144:
	sub      r1, r7, #3               ; 02240144 031047e2
	cmp      r0, r1                   ; 02240148 010050e1
	bgt      .loc_02240164            ; 0224014C 040000ca
	bge      .loc_02240644            ; 02240150 3b0100aa
	sub      r1, r7, #0xca            ; 02240154 ca1047e2
	cmp      r0, r1                   ; 02240158 010050e1
	beq      .loc_022405F8            ; 0224015C 2501000a
	b        .loc_0224083C            ; 02240160 b50100ea
.loc_02240164:
	sub      r1, r7, #2               ; 02240164 021047e2
	cmp      r0, r1                   ; 02240168 010050e1
	beq      .loc_02240654            ; 0224016C 3801000a
	b        .loc_0224083C            ; 02240170 b10100ea
.loc_02240174:
	ldr      r2, [pc, #0x6e8]         ; 02240174 e8269fe5
	cmp      r0, r2                   ; 02240178 020050e1
	bgt      .loc_022401E0            ; 0224017C 170000ca
	bge      .loc_022407A8            ; 02240180 880100aa
	sub      r1, r2, #0x190           ; 02240184 191e42e2
	cmp      r0, r1                   ; 02240188 010050e1
	bgt      .loc_022401B4            ; 0224018C 080000ca
	bge      .loc_02240744            ; 02240190 6b0100aa
	cmp      r0, #0x640               ; 02240194 190d50e3
	bgt      .loc_022401A4            ; 02240198 010000ca
	beq      .loc_022406E0            ; 0224019C 4f01000a
	b        .loc_0224083C            ; 022401A0 a50100ea
.loc_022401A4:
	ldr      r1, [pc, #0x6bc]         ; 022401A4 bc169fe5
	cmp      r0, r1                   ; 022401A8 010050e1
	beq      .loc_022406E4            ; 022401AC 4c01000a
	b        .loc_0224083C            ; 022401B0 a10100ea
.loc_022401B4:
	sub      r1, r2, #0xc8            ; 022401B4 c81042e2
	cmp      r0, r1                   ; 022401B8 010050e1
	bgt      .loc_022401D0            ; 022401BC 030000ca
	bge      .loc_0224078C            ; 022401C0 710100aa
	cmp      r0, #0x7d0               ; 022401C4 7d0e50e3
	beq      .loc_02240778            ; 022401C8 6a01000a
	b        .loc_0224083C            ; 022401CC 9a0100ea
.loc_022401D0:
	sub      r1, r2, #1               ; 022401D0 011042e2
	cmp      r0, r1                   ; 022401D4 010050e1
	beq      .loc_0224079C            ; 022401D8 6f01000a
	b        .loc_0224083C            ; 022401DC 960100ea
.loc_022401E0:
	add      r1, r2, #0x190           ; 022401E0 191e82e2
	cmp      r0, r1                   ; 022401E4 010050e1
	bgt      .loc_0224021C            ; 022401E8 0b0000ca
	bge      .loc_022407E0            ; 022401EC 7b0100aa
	add      r1, r2, #0xc8            ; 022401F0 c81082e2
	cmp      r0, r1                   ; 022401F4 010050e1
	bgt      .loc_0224020C            ; 022401F8 030000ca
	bge      .loc_022407C4            ; 022401FC 700100aa
	cmp      r0, #0x960               ; 02240200 960e50e3
	beq      .loc_022407B8            ; 02240204 6b01000a
	b        .loc_0224083C            ; 02240208 8b0100ea
.loc_0224020C:
	ldr      r1, [pc, #0x658]         ; 0224020C 58169fe5
	cmp      r0, r1                   ; 02240210 010050e1
	beq      .loc_022407D4            ; 02240214 6e01000a
	b        .loc_0224083C            ; 02240218 870100ea
.loc_0224021C:
	ldr      r1, [pc, #0x64c]         ; 0224021C 4c169fe5
	cmp      r0, r1                   ; 02240220 010050e1
	bgt      .loc_0224023C            ; 02240224 040000ca
	bge      .loc_02240808            ; 02240228 760100aa
	sub      r1, r1, #1               ; 0224022C 011041e2
	cmp      r0, r1                   ; 02240230 010050e1
	beq      .loc_022407F0            ; 02240234 6d01000a
	b        .loc_0224083C            ; 02240238 7f0100ea
.loc_0224023C:
	add      r1, r1, #1               ; 0224023C 011081e2
	cmp      r0, r1                   ; 02240240 010050e1
	beq      .loc_02240824            ; 02240244 7601000a
	b        .loc_0224083C            ; 02240248 7b0100ea
.loc_0224024C:
	mov      r0, #2                   ; 0224024C 0200a0e3
	bl       ModeChange               ; 02240250 2d0ef9eb
	mov      r0, #0x43                ; 02240254 4300a0e3
	bl       ImageLoad                ; 02240258 b21ff9eb
	mov      r0, #0x42                ; 0224025C 4200a0e3
	bl       ImageLoad                ; 02240260 b01ff9eb
	mov      r0, #0x41                ; 02240264 4100a0e3
	bl       ImageLoad                ; 02240268 ae1ff9eb
	mov      r0, #6                   ; 0224026C 0600a0e3
	bl       ResourceRefAcquire       ; 02240270 ad22f9eb
	mov      r0, #0                   ; 02240274 0000a0e3
	bl       ResourceRefAcquire       ; 02240278 ab22f9eb
	mov      r7, #4                   ; 0224027C 0470a0e3
	mov      r0, r7                   ; 02240280 0700a0e1
	bl       ResourceRefAcquire       ; 02240284 a822f9eb
	ldr      r0, [pc, #0x5e4]         ; 02240288 e4059fe5
	mov      r2, r7                   ; 0224028C 0720a0e1
	ldr      r0, [r0]                 ; 02240290 000090e5
	mov      r1, #0x16c               ; 02240294 5b1fa0e3
	bl       HeapAlloc                ; 02240298 0ba1f7eb
	movs     r7, r0                   ; 0224029C 0070b0e1
	beq      .loc_022402A8            ; 022402A0 0000000a
	bl       AllocCountInc            ; 022402A4 9be7f8eb
.loc_022402A8:
	str      r7, [r6, #0x40]          ; 022402A8 407086e5
	mov      r1, #0xe                 ; 022402AC 0e10a0e3
	str      r1, [sp]                 ; 022402B0 00108de5
	add      r0, sp, #0x18            ; 022402B4 18008de2
	str      r0, [sp, #4]             ; 022402B8 04008de5
	add      r2, sp, #0x14            ; 022402BC 14208de2
	str      r2, [sp, #8]             ; 022402C0 08208de5
	mov      r0, r4                   ; 022402C4 0400a0e1
	mov      r1, sb                   ; 022402C8 0910a0e1
	mov      r3, r4                   ; 022402CC 0430a0e1
	mov      r2, #0x41                ; 022402D0 4120a0e3
	bl       Sub_02087A48             ; 022402D4 db1df9eb
	ldrsh    r1, [r6, #0x28]          ; 022402D8 f812d6e1
	ldr      r3, [r6, #0x40]          ; 022402DC 403096e5
	mov      r0, r5                   ; 022402E0 0500a0e1
	mov      r2, #0x38                ; 022402E4 3820a0e3
	bl       Sub_021137A4             ; 022402E8 2d4dfbeb
	ldrsh    r1, [r6, #0x3c]          ; 022402EC fc13d6e1
	; func pointer
	ldr      r0, [pc, #0x580]         ; 022402F0 80059fe5
	add      r2, r6, #0x2c            ; 022402F4 2c2086e2
	str      r1, [sp]                 ; 022402F8 00108de5
	ldrsh    r1, [r6, #0x28]          ; 022402FC f812d6e1
	ldrsh    r3, [r6, #0x3a]          ; 02240300 fa33d6e1
	bl       Sub_0223F5C4             ; 02240304 aefcffeb
	ldrsh    r0, [r6, #0x28]          ; 02240308 f802d6e1
	bl       Sub_020AEBE4             ; 0224030C 34baf9eb
	bl       Sub_0223ED18             ; 02240310 80faffeb
	bl       MusicPlay                ; 02240314 312ff9eb
	mov      r0, #0xa000              ; 02240318 0a0aa0e3
	stm      sp, {r0, r5}             ; 0224031C 21008de8
	mov      r3, r4                   ; 02240320 0430a0e1
	mov      r0, #6                   ; 02240324 0600a0e3
	mov      r1, #0xe8                ; 02240328 e810a0e3
	mov      r2, #8                   ; 0224032C 0820a0e3
	bl       PaletteAnimStart         ; 02240330 5f2af9eb
	str      r0, [r6, #0x50]          ; 02240334 500086e5
	mov      r0, sb                   ; 02240338 0900a0e1
	mov      r1, r5                   ; 0224033C 0510a0e1
	mov      r2, r5                   ; 02240340 0520a0e1
	mov      r3, #0xa                 ; 02240344 0a30a0e3
	bl       ScreenEffectStart        ; 02240348 27e5f8eb
	b        .loc_0224063C            ; 0224034C ba0000ea
.loc_02240350:
	mov      r0, #3                   ; 02240350 0300a0e3
	bl       ScreenEffectIsIdle       ; 02240354 71e5f8eb
	cmp      r0, #0                   ; 02240358 000050e3
	beq      .loc_0224083C            ; 0224035C 3601000a
	bl       Sub_0223FF74             ; 02240360 03ffffeb
	mov      r0, #4                   ; 02240364 0400a0e3
	mov      r1, #0                   ; 02240368 0010a0e3
	ldr      r4, [r6, #0x40]          ; 0224036C 404096e5
	bl       Sub_02240A94             ; 02240370 c70100eb
	ldrh     r2, [r6, #0x54]          ; 02240374 b425d6e1
	add      r1, r4, #0x14            ; 02240378 141084e2
	add      r0, r6, #0x54            ; 0224037C 540086e2
	orr      r2, r2, #7               ; 02240380 072082e3
	strh     r2, [r6, #0x54]          ; 02240384 b425c6e1
	ldr      r2, [r4, #0x10]          ; 02240388 102094e5
	str      r2, [r6, #0x58]          ; 0224038C 582086e5
	str      r1, [r6, #0x5c]          ; 02240390 5c1086e5
	bl       Sub_022437B0             ; 02240394 050d00eb
.loc_02240398:
	ldr      r0, [r6, #0x20]          ; 02240398 200096e5
	add      r0, r0, #1               ; 0224039C 010080e2
.loc_022403A0:
	str      r0, [r6, #0x24]          ; 022403A0 240086e5
	b        .loc_0224083C            ; 022403A4 240100ea
.loc_022403A8:
	bl       Sub_0223FF50             ; 022403A8 e8feffeb
	cmp      r0, #0                   ; 022403AC 000050e3
	beq      .loc_0224083C            ; 022403B0 2101000a
	ldr      r0, [r6, #0x2c]          ; 022403B4 2c0096e5
	add      r1, sp, #0x10            ; 022403B8 10108de2
	add      r2, sp, #0xc             ; 022403BC 0c208de2
	bl       Memcpy_0223F564          ; 022403C0 67fcffeb
	cmp      r0, #0                   ; 022403C4 000050e3
	ldrne    r0, [sp, #0x10]          ; 022403C8 10009d15
	strhne   r0, [r6, #0x3a]          ; 022403CC ba03c611
	ldrne    r0, [sp, #0xc]           ; 022403D0 0c009d15
	strhne   r0, [r6, #0x3c]          ; 022403D4 bc03c611
	ldr      r0, [r6, #0x2c]          ; 022403D8 2c0096e5
	cmn      r0, #1                   ; 022403DC 010070e3
	beq      .loc_0224083C            ; 022403E0 1501000a
	bl       Sub_02243784             ; 022403E4 e60c00eb
	b        .loc_02240398            ; 022403E8 eaffffea
.loc_022403EC:
	bl       Sub_02243768             ; 022403EC dd0c00eb
	cmp      r0, #0                   ; 022403F0 000050e3
	beq      .loc_0224083C            ; 022403F4 1001000a
	ldr      r0, [r6, #0x2c]          ; 022403F8 2c0096e5
	cmp      r0, #9                   ; 022403FC 090050e3
	addls    pc, pc, r0, lsl #2       ; 02240400 00f18f90
	b        .loc_0224083C            ; 02240404 0c0100ea
.loc_02240408:
	b        .loc_02240430            ; 02240408 080000ea
.loc_0224040C:
	b        .loc_02240448            ; 0224040C 0d0000ea
.loc_02240410:
	b        .loc_02240458            ; 02240410 100000ea
.loc_02240414:
	b        .loc_02240488            ; 02240414 1b0000ea
.loc_02240418:
	b        .loc_02240480            ; 02240418 180000ea
.loc_0224041C:
	b        .loc_02240490            ; 0224041C 1b0000ea
.loc_02240420:
	b        .loc_02240478            ; 02240420 140000ea
.loc_02240424:
	b        .loc_02240460            ; 02240424 0d0000ea
.loc_02240428:
	b        .loc_02240470            ; 02240428 100000ea
.loc_0224042C:
	b        .loc_02240468            ; 0224042C 0d0000ea
.loc_02240430:
	ldr      r1, [r6, #0x30]          ; 02240430 301096e5
	mov      r0, #0                   ; 02240434 0000a0e3
	str      r0, [r1]                 ; 02240438 000081e5
	bl       MusicPlay                ; 0224043C e72ef9eb
.loc_02240440:
	ldr      r0, [pc, #0x434]         ; 02240440 34049fe5
.loc_02240444:
	b        .loc_022403A0            ; 02240444 d5ffffea
.loc_02240448:
	ldr      r0, [r6, #0x30]          ; 02240448 300096e5
	str      r4, [r0]                 ; 0224044C 004080e5
	mov      r0, #0x190               ; 02240450 190ea0e3
	b        .loc_02240444            ; 02240454 faffffea
.loc_02240458:
	mov      r0, #0x258               ; 02240458 960fa0e3
	b        .loc_02240444            ; 0224045C f8ffffea
.loc_02240460:
	mov      r0, #0x320               ; 02240460 320ea0e3
	b        .loc_02240444            ; 02240464 f6ffffea
.loc_02240468:
	mov      r0, #0x3e8               ; 02240468 fa0fa0e3
	b        .loc_02240444            ; 0224046C f4ffffea
.loc_02240470:
	mov      r0, #0x4b0               ; 02240470 4b0ea0e3
	b        .loc_02240444            ; 02240474 f2ffffea
.loc_02240478:
	mov      r0, #0x7d0               ; 02240478 7d0ea0e3
	b        .loc_02240444            ; 0224047C f0ffffea
.loc_02240480:
	ldr      r0, [pc, #0x3f8]         ; 02240480 f8039fe5
	b        .loc_02240444            ; 02240484 eeffffea
.loc_02240488:
	mov      r0, #0x960               ; 02240488 960ea0e3
	b        .loc_02240444            ; 0224048C ecffffea
.loc_02240490:
	ldr      r0, [pc, #0x3d4]         ; 02240490 d4039fe5
	b        .loc_02240444            ; 02240494 eaffffea
.loc_02240498:
	ldr      r7, [pc, #0x3e4]         ; 02240498 e4739fe5
	mov      r0, r7                   ; 0224049C 0700a0e1
	bl       MsgSetupPack3Slot6       ; 022404A0 fa17fbeb
	mov      r0, #3                   ; 022404A4 0300a0e3
	mov      r1, #0x40                ; 022404A8 4010a0e3
	bl       Sub_020A5494             ; 022404AC f893f9eb
	mov      r5, r0                   ; 022404B0 0050a0e1
	mov      r0, r7                   ; 022404B4 0700a0e1
	bl       Format_021064D8          ; 022404B8 0618fbeb
	mov      r1, r0                   ; 022404BC 0010a0e1
	mov      r0, r5                   ; 022404C0 0500a0e1
	bl       ScriptSub_020A5558       ; 022404C4 2394f9eb
	add      r0, r7, #5               ; 022404C8 050087e2
	bl       Format_021064D8          ; 022404CC 0118fbeb
	mov      r1, r0                   ; 022404D0 0010a0e1
	mov      r0, r5                   ; 022404D4 0500a0e1
	bl       ScriptSub_020A5558       ; 022404D8 1e94f9eb
	add      r0, r7, #0xa             ; 022404DC 0a0087e2
	bl       Format_021064D8          ; 022404E0 fc17fbeb
	mov      r1, r0                   ; 022404E4 0010a0e1
	mov      r0, r5                   ; 022404E8 0500a0e1
	bl       ScriptSub_020A5558       ; 022404EC 1994f9eb
	mov      r1, #0                   ; 022404F0 0010a0e3
	sub      r0, r1, #1               ; 022404F4 010041e2
	str      r0, [sp, #0x28]          ; 022404F8 28008de5
	add      r0, r6, #0x34            ; 022404FC 340086e2
	str      r0, [sp, #0x44]          ; 02240500 44008de5
	mov      r0, #0x40000001          ; 02240504 0501a0e3
	str      r0, [sp, #0x48]          ; 02240508 48008de5
	mov      r0, #0xf                 ; 0224050C 0f00a0e3
	strb     r0, [sp, #0x2c]          ; 02240510 2c00cde5
	mov      r0, #0xe                 ; 02240514 0e00a0e3
	strb     r0, [sp, #0x2d]          ; 02240518 2d00cde5
	mov      r0, #0xd                 ; 0224051C 0d00a0e3
	strb     r0, [sp, #0x2e]          ; 02240520 2e00cde5
	mov      r0, r5                   ; 02240524 0500a0e1
	str      r4, [sp, #0x34]          ; 02240528 34408de5
	str      r5, [sp, #0x4c]          ; 0224052C 4c508de5
	str      r1, [sp, #0x20]          ; 02240530 20108de5
	str      r1, [sp, #0x24]          ; 02240534 24108de5
	str      r1, [sp, #0x30]          ; 02240538 30108de5
	bl       Thunk_020A55F8           ; 0224053C 2d94f9eb
	mov      r1, r4                   ; 02240540 0410a0e1
	mov      r4, r0                   ; 02240544 0040a0e1
	mov      r0, r5                   ; 02240548 0500a0e1
	bl       ScriptSub_020A55EC       ; 0224054C 2694f9eb
	mov      r2, r0                   ; 02240550 0020a0e1
	mov      r1, r4                   ; 02240554 0410a0e1
	add      r0, sp, #0x20            ; 02240558 20008de2
	bl       MsgWindowOpen            ; 0224055C 5762f9eb
	b        .loc_02240398            ; 02240560 8cffffea
.loc_02240564:
	bl       MsgWindowIsClosed        ; 02240564 7f69f9eb
	cmp      r0, #0                   ; 02240568 000050e3
	beq      .loc_0224083C            ; 0224056C b200000a
	ldr      r0, [r6, #0x34]          ; 02240570 340096e5
	cmp      r0, #0                   ; 02240574 000050e3
	bne      .loc_02240588            ; 02240578 0200001a
	rsb      r0, r4, #0x190           ; 0224057C 190e64e2
	bl       MusicStop                ; 02240580 d22ef9eb
	b        .loc_02240440            ; 02240584 adffffea
.loc_02240588:
	b        .loc_02240620            ; 02240588 240000ea
.loc_0224058C:
	ldr      r0, [r6, #0x40]          ; 0224058C 400096e5
	bl       Sub_0223ED94             ; 02240590 fff9ffeb
	b        .loc_02240398            ; 02240594 7fffffea
.loc_02240598:
	bl       Sub_0223F218             ; 02240598 1efbffeb
	cmp      r0, #0                   ; 0224059C 000050e3
	beq      .loc_0224083C            ; 022405A0 a500000a
	b        .loc_02240620            ; 022405A4 1d0000ea
.loc_022405A8:
	ldrsh    r0, [r6, #0x28]          ; 022405A8 f802d6e1
	bl       Sub_02243B44             ; 022405AC 640d00eb
	b        .loc_02240398            ; 022405B0 78ffffea
.loc_022405B4:
	bl       Sub_02244F34             ; 022405B4 5e1200eb
	cmp      r0, #0                   ; 022405B8 000050e3
	beq      .loc_0224083C            ; 022405BC 9e00000a
	b        .loc_02240620            ; 022405C0 160000ea
.loc_022405C4:
	ldrsh    r0, [r6, #0x28]          ; 022405C4 f802d6e1
	bl       Sub_02244F50             ; 022405C8 601200eb
	b        .loc_02240398            ; 022405CC 71ffffea
.loc_022405D0:
	bl       Sub_022459D4             ; 022405D0 ff1400eb
	cmp      r0, #0                   ; 022405D4 000050e3
	beq      .loc_0224083C            ; 022405D8 9700000a
	b        .loc_02240620            ; 022405DC 0f0000ea
.loc_022405E0:
	ldrsh    r0, [r6, #0x28]          ; 022405E0 f802d6e1
	bl       Sub_022459F0             ; 022405E4 011500eb
	ldrsh    r0, [r6, #0x28]          ; 022405E8 f802d6e1
	bl       Sub_020AEB70             ; 022405EC 5fb9f9eb
	strh     r0, [r6, #0x38]          ; 022405F0 b803c6e1
	b        .loc_02240398            ; 022405F4 67ffffea
.loc_022405F8:
	bl       Sub_0224647C             ; 022405F8 9f1700eb
	cmp      r0, #0                   ; 022405FC 000050e3
	beq      .loc_0224083C            ; 02240600 8d00000a
	ldrsh    r0, [r6, #0x28]          ; 02240604 f802d6e1
	bl       Sub_020AEB70             ; 02240608 58b9f9eb
	ldrsh    r1, [r6, #0x38]          ; 0224060C f813d6e1
	cmp      r1, r0                   ; 02240610 000051e1
	subne    r0, r7, #3               ; 02240614 03004712
	strne    r0, [r6, #0x24]          ; 02240618 24008615
	bne      .loc_0224083C            ; 0224061C 8600001a
.loc_02240620:
	ldrsh    r1, [r6, #0x3c]          ; 02240620 fc13d6e1
	; func pointer
	ldr      r0, [pc, #0x24c]         ; 02240624 4c029fe5
	add      r2, r6, #0x2c            ; 02240628 2c2086e2
	str      r1, [sp]                 ; 0224062C 00108de5
	ldrsh    r1, [r6, #0x28]          ; 02240630 f812d6e1
	ldrsh    r3, [r6, #0x3a]          ; 02240634 fa33d6e1
	bl       Sub_0223F5C4             ; 02240638 e1fbffeb
.loc_0224063C:
	str      r8, [r6, #0x24]          ; 0224063C 248086e5
	b        .loc_0224083C            ; 02240640 7d0000ea
.loc_02240644:
	mov      r0, #0                   ; 02240644 0000a0e3
	mov      r2, r0                   ; 02240648 0020a0e1
	mov      r1, #1                   ; 0224064C 0110a0e3
	b        .loc_022407FC            ; 02240650 690000ea
.loc_02240654:
	mov      r0, #3                   ; 02240654 0300a0e3
	bl       ScreenEffectIsIdle       ; 02240658 b0e4f8eb
	cmp      r0, #0                   ; 0224065C 000050e3
	beq      .loc_02240678            ; 02240660 0400000a
	ldr      r0, [r6, #0x40]          ; 02240664 400096e5
	bl       Sub_02113A14             ; 02240668 e94cfbeb
	ldr      r0, [r6, #0x20]          ; 0224066C 200096e5
	add      r0, r0, #1               ; 02240670 010080e2
	str      r0, [r6, #0x24]          ; 02240674 240086e5
.loc_02240678:
	mov      r0, r5                   ; 02240678 0500a0e1
	bl       Sub_02113A2C             ; 0224067C ea4cfbeb
	cmp      r0, #0                   ; 02240680 000050e3
	beq      .loc_0224083C            ; 02240684 6c00000a
	mov      r0, r5                   ; 02240688 0500a0e1
	mov      r1, r5                   ; 0224068C 0510a0e1
	mov      r2, r5                   ; 02240690 0520a0e1
	mov      r3, #0xa                 ; 02240694 0a30a0e3
	bl       ScreenEffectStart        ; 02240698 53e4f8eb
	ldrsh    r1, [r6, #0x28]          ; 0224069C f812d6e1
	ldr      r3, [r6, #0x40]          ; 022406A0 403096e5
	mov      r0, r5                   ; 022406A4 0500a0e1
	mov      r2, #0x38                ; 022406A8 3820a0e3
	bl       Sub_021137A4             ; 022406AC 3c4cfbeb
	b        .loc_02240398            ; 022406B0 38ffffea
.loc_022406B4:
	mov      r0, #3                   ; 022406B4 0300a0e3
	bl       ScreenEffectIsIdle       ; 022406B8 98e4f8eb
	cmp      r0, #0                   ; 022406BC 000050e3
	beq      .loc_0224083C            ; 022406C0 5d00000a
	add      r1, r7, #0xad0           ; 022406C4 ad1e87e2
	ldr      r0, [pc, #0x198]         ; 022406C8 98019fe5
	strh     r1, [r6, #0x44]          ; 022406CC b414c6e1
	str      r0, [r6, #0x24]          ; 022406D0 240086e5
	mov      r0, #0x640               ; 022406D4 190da0e3
	strh     r0, [r6, #0x4c]          ; 022406D8 bc04c6e1
	b        .loc_0224083C            ; 022406DC 560000ea
.loc_022406E0:
	b        .loc_02240620            ; 022406E0 ceffffea
.loc_022406E4:
	ldr      r0, [pc, #0x188]         ; 022406E4 88019fe5
	mov      r1, #0x80                ; 022406E8 8010a0e3
	ldr      r0, [r0]                 ; 022406EC 000090e5
	mov      r2, #4                   ; 022406F0 0420a0e3
	bl       HeapAlloc                ; 022406F4 f49ff7eb
	movs     r4, r0                   ; 022406F8 0040b0e1
	beq      .loc_02240704            ; 022406FC 0000000a
	bl       AllocCountInc            ; 02240700 84e6f8eb
.loc_02240704:
	str      r4, [r6, #0x48]          ; 02240704 484086e5
	ldrsh    r0, [r6, #0x44]          ; 02240708 f404d6e1
	bl       MsgSetupPack3Slot6       ; 0224070C 5f17fbeb
	ldrsh    r0, [r6, #0x44]          ; 02240710 f404d6e1
	bl       Format_021064D8          ; 02240714 6f17fbeb
	ldr      r1, [r6, #0x48]          ; 02240718 481096e5
	mov      r2, #0x40                ; 0224071C 4020a0e3
	bl       MsgExpandEscapes         ; 02240720 8690f9eb
	ldr      r1, [r6, #0x48]          ; 02240724 481096e5
	mov      r0, #0                   ; 02240728 0000a0e3
	str      r1, [sp]                 ; 0224072C 00108de5
	mov      r1, r0                   ; 02240730 0010a0e1
	mov      r2, #0xe                 ; 02240734 0e20a0e3
	mov      r3, #0xf                 ; 02240738 0f30a0e3
	bl       Sub_0209AB84             ; 0224073C 1069f9eb
	b        .loc_02240398            ; 02240740 14ffffea
.loc_02240744:
	bl       MsgWindowIsClosed        ; 02240744 0769f9eb
	cmp      r0, #0                   ; 02240748 000050e3
	beq      .loc_0224083C            ; 0224074C 3a00000a
	ldr      r4, [r6, #0x48]          ; 02240750 484096e5
	cmp      r4, #0                   ; 02240754 000054e3
	beq      .loc_02240760            ; 02240758 0000000a
	bl       AllocCountDec            ; 0224075C 73e6f8eb
.loc_02240760:
	ldr      r0, [pc, #0x10c]         ; 02240760 0c019fe5
	mov      r1, r4                   ; 02240764 0410a0e1
	ldr      r0, [r0]                 ; 02240768 000090e5
	bl       HeapFree                 ; 0224076C e29ff7eb
	ldrsh    r0, [r6, #0x4c]          ; 02240770 fc04d6e1
	b        .loc_02240444            ; 02240774 32ffffea
.loc_02240778:
	ldrsh    r0, [r6, #0x28]          ; 02240778 f802d6e1
	mov      r1, #2                   ; 0224077C 0210a0e3
	mov      r2, #0                   ; 02240780 0020a0e3
	bl       Sub_022437C8             ; 02240784 0f0c00eb
	b        .loc_02240398            ; 02240788 02ffffea
.loc_0224078C:
	bl       Sub_02243B00             ; 0224078C db0c00eb
	cmp      r0, #0                   ; 02240790 000050e3
	beq      .loc_0224083C            ; 02240794 2800000a
	b        .loc_02240620            ; 02240798 a0ffffea
.loc_0224079C:
	ldr      r0, [r6, #0x40]          ; 0224079C 400096e5
	bl       Sub_0224864C             ; 022407A0 a91f00eb
	b        .loc_02240398            ; 022407A4 fbfeffea
.loc_022407A8:
	bl       Sub_02248FE8             ; 022407A8 0e2200eb
	cmp      r0, #0                   ; 022407AC 000050e3
	beq      .loc_0224083C            ; 022407B0 2100000a
	b        .loc_02240620            ; 022407B4 99ffffea
.loc_022407B8:
	ldr      r0, [r6, #0x40]          ; 022407B8 400096e5
	bl       Sub_02249648             ; 022407BC a12300eb
	b        .loc_02240398            ; 022407C0 f4feffea
.loc_022407C4:
	bl       Sub_02249C9C             ; 022407C4 342500eb
	cmp      r0, #0                   ; 022407C8 000050e3
	beq      .loc_0224083C            ; 022407CC 1a00000a
	b        .loc_02240620            ; 022407D0 92ffffea
.loc_022407D4:
	ldr      r0, [r6, #0x40]          ; 022407D4 400096e5
	bl       Sub_02249004             ; 022407D8 092200eb
	b        .loc_02240398            ; 022407DC edfeffea
.loc_022407E0:
	bl       Sub_0224962C             ; 022407E0 912300eb
	cmp      r0, #0                   ; 022407E4 000050e3
	beq      .loc_0224083C            ; 022407E8 1300000a
	b        .loc_02240620            ; 022407EC 8bffffea
.loc_022407F0:
	mov      r0, #3                   ; 022407F0 0300a0e3
	mov      r1, #1                   ; 022407F4 0110a0e3
	mov      r2, #0                   ; 022407F8 0020a0e3
.loc_022407FC:
	mov      r3, #0xa                 ; 022407FC 0a30a0e3
	bl       ScreenEffectStart        ; 02240800 f9e3f8eb
	b        .loc_02240398            ; 02240804 e3feffea
.loc_02240808:
	mov      r0, #3                   ; 02240808 0300a0e3
	bl       ScreenEffectIsIdle       ; 0224080C 43e4f8eb
	cmp      r0, #0                   ; 02240810 000050e3
	beq      .loc_0224083C            ; 02240814 0800000a
	ldr      r0, [r6, #0x40]          ; 02240818 400096e5
	bl       Sub_02113A14             ; 0224081C 7c4cfbeb
	b        .loc_02240398            ; 02240820 dcfeffea
.loc_02240824:
	mov      r0, #0                   ; 02240824 0000a0e3
	bl       Sub_02113A2C             ; 02240828 7f4cfbeb
	cmp      r0, #0                   ; 0224082C 000050e3
	beq      .loc_0224083C            ; 02240830 0100000a
	mov      r0, r6                   ; 02240834 0600a0e1
	bl       TaskDelete               ; 02240838 36e2f8eb
.loc_0224083C:
	ldr      r0, [r6, #0x40]          ; 0224083C 400096e5
	bl       Sub_02114550             ; 02240840 424ffbeb
	add      sp, sp, #0x6c            ; 02240844 6cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02240848 f083bde8
	.word    0x0226099C          ; 0224084C
	.word    0x0000057B          ; 02240850
	.word    0x00000191          ; 02240854
	.word    0x00000259          ; 02240858
	.word    0x00000321          ; 0224085C
	.word    0x000003E9          ; 02240860
	.word    0x00000899          ; 02240864
	.word    0x00000708          ; 02240868
	.word    0x00000A28          ; 0224086C
	.word    0x00002711          ; 02240870
	.word    0x02173614          ; 02240874
	; func pointer -> Thunk_02240908
	.word    0x02240908          ; 02240878
	.word    0x00002710          ; 0224087C
	.word    0x00000898          ; 02240880
	.word    0x00001010          ; 02240884


Sub_02240888::
; Leaf function (calls nothing)
; arm at 0x02240888, 0x80 bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02240888 10402de9
	bl       TaskGetCurrent           ; 0224088C 2be2f8eb
	mov      r4, r0                   ; 02240890 0040a0e1
	ldr      r0, [r4, #0x50]          ; 02240894 500094e5
	bl       PaletteAnimStop          ; 02240898 c829f9eb
	mov      r0, #0x41                ; 0224089C 4100a0e3
	bl       ImageFree                ; 022408A0 281ef9eb
	mov      r0, #0x43                ; 022408A4 4300a0e3
	bl       ImageFree                ; 022408A8 261ef9eb
	mov      r0, #0x42                ; 022408AC 4200a0e3
	bl       ImageFree                ; 022408B0 241ef9eb
	mov      r0, #6                   ; 022408B4 0600a0e3
	bl       ResourceRefRelease       ; 022408B8 3921f9eb
	mov      r0, #0                   ; 022408BC 0000a0e3
	bl       ResourceRefRelease       ; 022408C0 3721f9eb
	mov      r0, #4                   ; 022408C4 0400a0e3
	bl       ResourceRefRelease       ; 022408C8 3521f9eb
	ldr      r4, [r4, #0x40]          ; 022408CC 404094e5
	cmp      r4, #0                   ; 022408D0 000054e3
	beq      .loc_022408DC            ; 022408D4 0000000a
	bl       AllocCountDec            ; 022408D8 14e6f8eb
.loc_022408DC:
	ldr      r0, [pc, #0x1c]          ; 022408DC 1c009fe5
	mov      r1, r4                   ; 022408E0 0410a0e1
	ldr      r0, [r0]                 ; 022408E4 000090e5
	bl       HeapFree                 ; 022408E8 839ff7eb
	bl       Display_02083B54         ; 022408EC 980cf9eb
	ldr      r0, [pc, #0xc]           ; 022408F0 0c009fe5
	mov      r1, #0                   ; 022408F4 0010a0e3
	str      r1, [r0, #4]             ; 022408F8 041080e5
	pop      {r4, pc}                 ; 022408FC 1080bde8
	.word    0x02173614          ; 02240900
	.word    0x02263940          ; 02240904


Thunk_02240908::
; Thunk/veneer: forwards control to another routine
; arm at 0x02240908, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02240908 00c09fe5
	bx       ip                       ; 0224090C 1cff2fe1
	.word    0x02079140          ; 02240910


Sub_02240914::
; Leaf function (calls nothing)
; arm at 0x02240914, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02240914 10009fe5
	ldr      r0, [r0, #4]             ; 02240918 040090e5
	cmp      r0, #0                   ; 0224091C 000050e3
	moveq    r0, #1                   ; 02240920 0100a003
	movne    r0, #0                   ; 02240924 0000a013
	bx       lr                       ; 02240928 1eff2fe1
	.word    0x02263940          ; 0224092C


Sub_02240930::
; Leaf function (calls nothing)
; arm at 0x02240930, 0x24 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02240930 08402de9
	ldr      r0, [pc, #0x14]          ; 02240934 14009fe5
	ldr      r0, [r0, #4]             ; 02240938 040090e5
	cmp      r0, #0                   ; 0224093C 000050e3
	popeq    {r3, pc}                 ; 02240940 0880bd08
	ldr      r0, [r0, #0x40]          ; 02240944 400090e5
	bl       Sub_02113948             ; 02240948 fe4bfbeb
	pop      {r3, pc}                 ; 0224094C 0880bde8
	.word    0x02263940          ; 02240950


Sub_02240954::
; Leaf function (calls nothing)
; arm at 0x02240954, 0x7C bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02240954 38402de9
	ldr      r2, [pc, #0x64]          ; 02240958 64209fe5
	mov      r4, r0                   ; 0224095C 0040a0e1
	ldr      r0, [r2]                 ; 02240960 000092e5
	mov      r5, r1                   ; 02240964 0150a0e1
	cmp      r0, #0                   ; 02240968 000050e3
	popne    {r3, r4, r5, pc}         ; 0224096C 3880bd18
	cmp      r5, #3                   ; 02240970 030055e3
	movgt    r5, #3                   ; 02240974 0350a0c3
	bgt      .loc_02240984            ; 02240978 010000ca
	cmp      r5, #0                   ; 0224097C 000055e3
	movlt    r5, #0                   ; 02240980 0050a0b3
.loc_02240984:
	; func pointer
	ldr      r0, [pc, #0x3c]          ; 02240984 3c009fe5
	mov      r1, #0x200               ; 02240988 021ca0e3
	bl       TaskCreate               ; 0224098C a6e1f8eb
	; func pointer
	ldr      r2, [pc, #0x34]          ; 02240990 34209fe5
	mov      r1, #0                   ; 02240994 0010a0e3
	str      r2, [r0, #0x10]          ; 02240998 102080e5
	str      r1, [r0, #0x20]          ; 0224099C 201080e5
	sub      r2, r1, #1               ; 022409A0 012041e2
	str      r2, [r0, #0x24]          ; 022409A4 242080e5
	str      r1, [r0, #0x1c]          ; 022409A8 1c1080e5
	str      r5, [r0, #0x30]          ; 022409AC 305080e5
	str      r4, [r0, #0x28]          ; 022409B0 284080e5
	ldr      r1, [pc, #8]             ; 022409B4 08109fe5
	str      r2, [r4]                 ; 022409B8 002084e5
	str      r0, [r1]                 ; 022409BC 000081e5
	pop      {r3, r4, r5, pc}         ; 022409C0 3880bde8
	.word    0x02263940          ; 022409C4
	; func pointer -> Sub_022409D0
	.word    0x022409D0          ; 022409C8
	; func pointer -> Sub_02240A64
	.word    0x02240A64          ; 022409CC


Sub_022409D0::
; General logic (not yet identified)
; arm at 0x022409D0, 0x94 bytes
; calls: Sub_022437C8, Sub_02243B00
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 022409D0 10402de9
	bl       TaskGetCurrent           ; 022409D4 d9e1f8eb
	mov      r4, r0                   ; 022409D8 0040a0e1
	ldr      r1, [r4, #0x24]          ; 022409DC 241094e5
	mvn      r0, #0                   ; 022409E0 0000e0e3
	cmp      r1, r0                   ; 022409E4 000051e1
	strne    r1, [r4, #0x20]          ; 022409E8 20108415
	strne    r0, [r4, #0x24]          ; 022409EC 24008415
	ldr      r1, [r4, #0x20]          ; 022409F0 201094e5
	cmp      r1, #0                   ; 022409F4 000051e3
	beq      .loc_02240A14            ; 022409F8 0500000a
	cmp      r1, #0xc8                ; 022409FC c80051e3
	beq      .loc_02240A30            ; 02240A00 0a00000a
	ldr      r0, [pc, #0x54]          ; 02240A04 54009fe5
	cmp      r1, r0                   ; 02240A08 000051e1
	beq      .loc_02240A54            ; 02240A0C 1000000a
	pop      {r4, pc}                 ; 02240A10 1080bde8
.loc_02240A14:
	ldr      r0, [r4, #0x30]          ; 02240A14 300094e5
	add      r2, r4, #0x2c            ; 02240A18 2c2084e2
	mov      r1, #1                   ; 02240A1C 0110a0e3
	bl       Sub_022437C8             ; 02240A20 680b00eb
	mov      r0, #0xc8                ; 02240A24 c800a0e3
	str      r0, [r4, #0x24]          ; 02240A28 240084e5
	pop      {r4, pc}                 ; 02240A2C 1080bde8
.loc_02240A30:
	bl       Sub_02243B00             ; 02240A30 320c00eb
	cmp      r0, #0                   ; 02240A34 000050e3
	popeq    {r4, pc}                 ; 02240A38 1080bd08
	ldr      r2, [r4, #0x2c]          ; 02240A3C 2c2094e5
	ldr      r1, [r4, #0x28]          ; 02240A40 281094e5
	ldr      r0, [pc, #0x14]          ; 02240A44 14009fe5
	str      r2, [r1]                 ; 02240A48 002081e5
	str      r0, [r4, #0x24]          ; 02240A4C 240084e5
	pop      {r4, pc}                 ; 02240A50 1080bde8
.loc_02240A54:
	mov      r0, r4                   ; 02240A54 0400a0e1
	bl       TaskDelete               ; 02240A58 aee1f8eb
	pop      {r4, pc}                 ; 02240A5C 1080bde8
	.word    0x00002710          ; 02240A60


Sub_02240A64::
; Leaf function (calls nothing)
; arm at 0x02240A64, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02240A64 08009fe5
	mov      r1, #0                   ; 02240A68 0010a0e3
	str      r1, [r0]                 ; 02240A6C 001080e5
	bx       lr                       ; 02240A70 1eff2fe1
	.word    0x02263940          ; 02240A74


Sub_02240A78::
; Leaf function (calls nothing)
; arm at 0x02240A78, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02240A78 10009fe5
	ldr      r0, [r0]                 ; 02240A7C 000090e5
	cmp      r0, #0                   ; 02240A80 000050e3
	moveq    r0, #1                   ; 02240A84 0100a003
	movne    r0, #0                   ; 02240A88 0000a013
	bx       lr                       ; 02240A8C 1eff2fe1
	.word    0x02263940          ; 02240A90


Sub_02240A94::
; General logic (not yet identified)
; arm at 0x02240A94, 0x70 bytes
; calls: Sub_02240BDC
; called from 10 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02240A94 70402de9
	ldr      r4, [pc, #0x54]          ; 02240A98 54409fe5
	mov      r6, r0                   ; 02240A9C 0060a0e1
	ldr      r0, [r4]                 ; 02240AA0 000094e5
	mov      r5, r1                   ; 02240AA4 0150a0e1
	cmp      r0, #0                   ; 02240AA8 000050e3
	popne    {r4, r5, r6, pc}         ; 02240AAC 7080bd18
	; func pointer
	ldr      r0, [pc, #0x40]          ; 02240AB0 40009fe5
	ldr      r1, [pc, #0x40]          ; 02240AB4 40109fe5
	bl       TaskCreate               ; 02240AB8 5be1f8eb
	; func pointer
	ldr      r2, [pc, #0x3c]          ; 02240ABC 3c209fe5
	mov      r1, #0xc8                ; 02240AC0 c810a0e3
	str      r2, [r0, #0x10]          ; 02240AC4 102080e5
	str      r1, [r0, #0x20]          ; 02240AC8 201080e5
	sub      r1, r1, #0xc9            ; 02240ACC c91041e2
	str      r1, [r0, #0x24]          ; 02240AD0 241080e5
	str      r5, [r0, #0x1c]          ; 02240AD4 1c5080e5
	str      r6, [r0, #0x2c]          ; 02240AD8 2c6080e5
	mov      r1, #0                   ; 02240ADC 0010a0e3
	str      r1, [r0, #0x48]          ; 02240AE0 481080e5
	str      r1, [r0, #0x4c]          ; 02240AE4 4c1080e5
	str      r0, [r4]                 ; 02240AE8 000084e5
	bl       Sub_02240BDC             ; 02240AEC 3a0000eb
	pop      {r4, r5, r6, pc}         ; 02240AF0 7080bde8
	.word    0x02263948          ; 02240AF4
	; func pointer -> Sub_02240B04
	.word    0x02240B04          ; 02240AF8
	.word    0x00000201          ; 02240AFC
	; func pointer -> Sub_02240C60
	.word    0x02240C60          ; 02240B00


Sub_02240B04::
; Leaf function (calls nothing)
; arm at 0x02240B04, 0xD8 bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02240B04 10402de9
	bl       TaskGetCurrent           ; 02240B08 8ce1f8eb
	mov      r4, r0                   ; 02240B0C 0040a0e1
	ldr      r1, [r4, #0x24]          ; 02240B10 241094e5
	mvn      r0, #0                   ; 02240B14 0000e0e3
	cmp      r1, r0                   ; 02240B18 000051e1
	strne    r1, [r4, #0x20]          ; 02240B1C 20108415
	strne    r0, [r4, #0x24]          ; 02240B20 24008415
	ldr      r1, [r4, #0x20]          ; 02240B24 201094e5
	cmp      r1, #0xc8                ; 02240B28 c80051e3
	beq      .loc_02240B4C            ; 02240B2C 0600000a
	ldr      r0, [pc, #0x94]          ; 02240B30 94009fe5
	cmp      r1, r0                   ; 02240B34 000051e1
	beq      .loc_02240B80            ; 02240B38 1000000a
	add      r0, r0, #1               ; 02240B3C 010080e2
	cmp      r1, r0                   ; 02240B40 000051e1
	beq      .loc_02240BA0            ; 02240B44 1500000a
	pop      {r4, pc}                 ; 02240B48 1080bde8
.loc_02240B4C:
	ldr      r0, [r4, #0x4c]          ; 02240B4C 4c0094e5
	cmp      r0, #0                   ; 02240B50 000050e3
	popeq    {r4, pc}                 ; 02240B54 1080bd08
	ldr      r1, [r4, #0x2c]          ; 02240B58 2c1094e5
	; ptr 0x02260F50
	ldr      r0, [pc, #0x6c]          ; 02240B5C 6c009fe5
	ldr      r0, [r0, r1, lsl #4]     ; 02240B60 010290e7
	blx      r0                       ; 02240B64 30ff2fe1
	cmp      r0, #0                   ; 02240B68 000050e3
	ldrne    r1, [r4, #0x4c]          ; 02240B6C 4c109415
	movne    r0, #0                   ; 02240B70 0000a013
	strne    r1, [r4, #0x48]          ; 02240B74 48108415
	strne    r0, [r4, #0x4c]          ; 02240B78 4c008415
	pop      {r4, pc}                 ; 02240B7C 1080bde8
.loc_02240B80:
	ldr      r1, [r4, #0x2c]          ; 02240B80 2c1094e5
	; ptr 0x02260F54
	ldr      r0, [pc, #0x48]          ; 02240B84 48009fe5
	ldr      r0, [r0, r1, lsl #4]     ; 02240B88 010290e7
	blx      r0                       ; 02240B8C 30ff2fe1
	ldr      r0, [r4, #0x20]          ; 02240B90 200094e5
	add      r0, r0, #1               ; 02240B94 010080e2
	str      r0, [r4, #0x24]          ; 02240B98 240084e5
	pop      {r4, pc}                 ; 02240B9C 1080bde8
.loc_02240BA0:
	ldr      r1, [r4, #0x2c]          ; 02240BA0 2c1094e5
	; ptr 0x02260F58
	ldr      r0, [pc, #0x2c]          ; 02240BA4 2c009fe5
	ldr      r0, [r0, r1, lsl #4]     ; 02240BA8 010290e7
	cmp      r0, #0                   ; 02240BAC 000050e3
	beq      .loc_02240BC0            ; 02240BB0 0200000a
	blx      r0                       ; 02240BB4 30ff2fe1
	cmp      r0, #0                   ; 02240BB8 000050e3
	popeq    {r4, pc}                 ; 02240BBC 1080bd08
.loc_02240BC0:
	mov      r0, r4                   ; 02240BC0 0400a0e1
	bl       TaskDelete               ; 02240BC4 53e1f8eb
	pop      {r4, pc}                 ; 02240BC8 1080bde8
	.word    0x00002710          ; 02240BCC
	.word    0x02260F50          ; 02240BD0
	.word    0x02260F54          ; 02240BD4
	.word    0x02260F58          ; 02240BD8


Sub_02240BDC::
; Leaf function (calls nothing)
; arm at 0x02240BDC, 0x84 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02240BDC 70402de9
	mov      r4, #0xd                 ; 02240BE0 0d40a0e3
	mov      r5, #1                   ; 02240BE4 0150a0e3
	mov      r6, r0                   ; 02240BE8 0060a0e1
	mov      r0, r5                   ; 02240BEC 0500a0e1
	mov      r1, r4                   ; 02240BF0 0410a0e1
	bl       Memcpy_020A5950          ; 02240BF4 5593f9eb
	strh     r0, [r6, #0x50]          ; 02240BF8 b005c6e1
	ldrsh    r1, [r6, #0x50]          ; 02240BFC f015d6e1
	sub      r0, r4, #0xe             ; 02240C00 0e0044e2
	cmp      r1, r0                   ; 02240C04 000051e1
	bne      .loc_02240C34            ; 02240C08 0900001a
	bl       MsgAllocSlot             ; 02240C0C 6d93f9eb
	strh     r0, [r6, #0x50]          ; 02240C10 b005c6e1
	ldrsh    r0, [r6, #0x50]          ; 02240C14 f005d6e1
	mov      r1, r5                   ; 02240C18 0510a0e1
	mov      r2, r4                   ; 02240C1C 0420a0e1
	mov      r3, #0                   ; 02240C20 0030a0e3
	bl       MsgLoadPack              ; 02240C24 8b92f9eb
	ldr      r0, [r6, #0x1c]          ; 02240C28 1c0096e5
	orr      r0, r0, #2               ; 02240C2C 020080e3
	str      r0, [r6, #0x1c]          ; 02240C30 1c0086e5
.loc_02240C34:
	bl       MsgAllocSlot             ; 02240C34 6393f9eb
	strh     r0, [r6, #0x52]          ; 02240C38 b205c6e1
	ldrsh    r0, [r6, #0x52]          ; 02240C3C f205d6e1
	mov      r1, #0                   ; 02240C40 0010a0e3
	bl       MsgSetupPack4            ; 02240C44 4216fbeb
	ldr      r1, [r6, #0x2c]          ; 02240C48 2c1096e5
	; ptr 0x02260F4C
	ldr      r0, [pc, #8]             ; 02240C4C 08009fe5
	ldr      r0, [r0, r1, lsl #4]     ; 02240C50 010290e7
	blx      r0                       ; 02240C54 30ff2fe1
	pop      {r4, r5, r6, pc}         ; 02240C58 7080bde8
	.word    0x02260F4C          ; 02240C5C


Sub_02240C60::
; Leaf function (calls nothing)
; arm at 0x02240C60, 0x48 bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02240C60 10402de9
	bl       TaskGetCurrent           ; 02240C64 35e1f8eb
	mov      r4, r0                   ; 02240C68 0040a0e1
	ldr      r0, [r4, #0x1c]          ; 02240C6C 1c0094e5
	tst      r0, #2                   ; 02240C70 020010e3
	beq      .loc_02240C8C            ; 02240C74 0400000a
	ldrsh    r0, [r4, #0x50]          ; 02240C78 f005d4e1
	bl       MsgFreeSlot              ; 02240C7C e592f9eb
	ldr      r0, [r4, #0x1c]          ; 02240C80 1c0094e5
	bic      r0, r0, #2               ; 02240C84 0200c0e3
	str      r0, [r4, #0x1c]          ; 02240C88 1c0084e5
.loc_02240C8C:
	ldrsh    r0, [r4, #0x52]          ; 02240C8C f205d4e1
	bl       MsgFreeSlot_021065F0     ; 02240C90 5616fbeb
	ldr      r0, [pc, #8]             ; 02240C94 08009fe5
	mov      r1, #0                   ; 02240C98 0010a0e3
	str      r1, [r0]                 ; 02240C9C 001080e5
	pop      {r4, pc}                 ; 02240CA0 1080bde8
	.word    0x02263948          ; 02240CA4


Thunk_02240CA8::
; Thunk/veneer: forwards control to another routine
; arm at 0x02240CA8, 0x10 bytes
; called from 23 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 02240CA8 04009fe5
	ldr      r0, [r0]                 ; 02240CAC 000090e5
	bx       lr                       ; 02240CB0 1eff2fe1
	.word    0x02263948          ; 02240CB4


Sub_02240CB8::
; General logic (not yet identified)
; arm at 0x02240CB8, 0xFC bytes
; calls: Thunk_02240CA8, Sub_02243620, Sub_022482B0
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 02240CB8 f0402de9
	sub      sp, sp, #0x14            ; 02240CBC 14d04de2
	bl       Thunk_02240CA8           ; 02240CC0 f8ffffeb
	mov      r4, #0                   ; 02240CC4 0040a0e3
	mov      r5, r0                   ; 02240CC8 0050a0e1
	mov      r0, r4                   ; 02240CCC 0400a0e1
	bl       ResourceRefAcquire       ; 02240CD0 1520f9eb
	mov      r7, #0x42                ; 02240CD4 4270a0e3
	mov      r0, r7                   ; 02240CD8 0700a0e1
	bl       ImageLoad                ; 02240CDC 111df9eb
	str      r4, [r5, #0x58]          ; 02240CE0 584085e5
	str      r4, [r5, #0x5c]          ; 02240CE4 5c4085e5
	strh     r4, [r5, #0x54]          ; 02240CE8 b445c5e1
	mov      r0, #0x30                ; 02240CEC 3000a0e3
	mov      r6, #1                   ; 02240CF0 0160a0e3
	strh     r0, [r5, #0x56]          ; 02240CF4 b605c5e1
	mov      r0, r6                   ; 02240CF8 0600a0e1
	bl       Sub_02080EAC             ; 02240CFC 6a00f9eb
	strh     r0, [r5, #0x68]          ; 02240D00 b806c5e1
	mov      r0, r4                   ; 02240D04 0400a0e1
	bl       Sub_02080EAC             ; 02240D08 6700f9eb
	strh     r0, [r5, #0x6a]          ; 02240D0C ba06c5e1
	mov      r0, r4                   ; 02240D10 0400a0e1
	mov      r1, r6                   ; 02240D14 0610a0e1
	bl       Sub_02080E48             ; 02240D18 4a00f9eb
	mov      r0, r6                   ; 02240D1C 0600a0e1
	mov      r1, r6                   ; 02240D20 0610a0e1
	bl       Sub_02080E48             ; 02240D24 4700f9eb
	mov      r0, r7                   ; 02240D28 0700a0e1
	bl       Sub_02088154             ; 02240D2C 081df9eb
	add      r0, r0, #1               ; 02240D30 010080e2
	lsl      r0, r0, #0x10            ; 02240D34 0008a0e1
	lsr      r1, r0, #0x10            ; 02240D38 2018a0e1
	mov      r0, r6                   ; 02240D3C 0600a0e1
	bl       Sub_02080E48             ; 02240D40 4000f9eb
	strh     r0, [r5, #0x6c]          ; 02240D44 bc06c5e1
	bl       MsgAllocSlot             ; 02240D48 1e93f9eb
	strh     r0, [r5, #0x6e]          ; 02240D4C be06c5e1
	ldrsh    r0, [r5, #0x6e]          ; 02240D50 fe06d5e1
	mov      r1, r4                   ; 02240D54 0410a0e1
	bl       MsgSetupPack4            ; 02240D58 fd15fbeb
	; ptr 0x02260CD8
	ldr      r0, [pc, #0x4c]          ; 02240D5C 4c009fe5
	mov      r1, r4                   ; 02240D60 0410a0e1
	bl       Sub_02243620             ; 02240D64 2d0a00eb
	str      r0, [r5, #0x60]          ; 02240D68 600085e5
	sub      r0, r6, #2               ; 02240D6C 020046e2
	str      r0, [r5, #0x64]          ; 02240D70 640085e5
	mov      r0, #0x10                ; 02240D74 1000a0e3
	stm      sp, {r0, r4}             ; 02240D78 11008de8
	str      r4, [sp, #8]             ; 02240D7C 08408de5
	str      r4, [sp, #0xc]           ; 02240D80 0c408de5
	mov      r1, r6                   ; 02240D84 0610a0e1
	mov      r3, r4                   ; 02240D88 0430a0e1
	mov      r0, #0x60                ; 02240D8C 6000a0e3
	mov      r2, #0xf                 ; 02240D90 0f20a0e3
	str      r4, [sp, #0x10]          ; 02240D94 10408de5
	bl       Sub_022482B0             ; 02240D98 441d00eb
	mov      r1, #2                   ; 02240D9C 0210a0e3
	str      r0, [r5, #0x64]          ; 02240DA0 640085e5
	bl       ObjFlagsSet              ; 02240DA4 b610f9eb
	add      sp, sp, #0x14            ; 02240DA8 14d08de2
	pop      {r4, r5, r6, r7, pc}     ; 02240DAC f080bde8
	.word    0x02260CD8          ; 02240DB0


Sub_02240DB4::
; General logic (not yet identified)
; arm at 0x02240DB4, 0x24 bytes
; calls: Thunk_02240CA8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02240DB4 08402de9
	bl       Thunk_02240CA8           ; 02240DB8 baffffeb
	mov      r1, #0x80                ; 02240DBC 8010a0e3
	str      r1, [r0, #0x58]          ; 02240DC0 581080e5
	mov      r1, #0                   ; 02240DC4 0010a0e3
	str      r1, [r0, #0x5c]          ; 02240DC8 5c1080e5
	strh     r1, [r0, #0x54]          ; 02240DCC b415c0e1
	strh     r1, [r0, #0x56]          ; 02240DD0 b615c0e1
	pop      {r3, pc}                 ; 02240DD4 0880bde8


Sub_02240DD8::
; General logic (not yet identified)
; arm at 0x02240DD8, 0x1E4 bytes
; calls: Thunk_02240CA8, Sub_022434F8, Sub_022435C4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02240DD8 f8412de9
	sub      sp, sp, #0x1c            ; 02240DDC 1cd04de2
	mov      r5, #1                   ; 02240DE0 0150a0e3
	bl       Thunk_02240CA8           ; 02240DE4 afffffeb
	mov      r6, r0                   ; 02240DE8 0060a0e1
	ldr      r7, [r6, #0x4c]          ; 02240DEC 4c7096e5
	cmp      r7, #0                   ; 02240DF0 000057e3
	addeq    sp, sp, #0x1c            ; 02240DF4 1cd08d02
	moveq    r0, r5                   ; 02240DF8 0500a001
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02240DFC f881bd08
	ldr      r1, [r7, #4]             ; 02240E00 041097e5
	cmp      r1, #0                   ; 02240E04 000051e3
	bne      .loc_02240E60            ; 02240E08 1400001a
	ldr      r0, [r6, #0x58]          ; 02240E0C 580096e5
	tst      r0, #1                   ; 02240E10 010010e3
	beq      .loc_02240E54            ; 02240E14 0e00000a
	tst      r0, #0x80                ; 02240E18 800010e3
	bne      .loc_02240E3C            ; 02240E1C 0600001a
	ldr      r0, [r6, #0x64]          ; 02240E20 640096e5
	mov      r1, #2                   ; 02240E24 0210a0e3
	bl       ObjFlagsSet              ; 02240E28 9510f9eb
	; ptr 0x02260CD8
	ldr      r0, [pc, #0x184]         ; 02240E2C 84019fe5
	mov      r1, r5                   ; 02240E30 0510a0e1
	mov      r2, #0                   ; 02240E34 0020a0e3
	bl       Sub_022434F8             ; 02240E38 ae0900eb
.loc_02240E3C:
	bl       Thunk_021051EC           ; 02240E3C ea10fbeb
	ldr      r0, [r6, #0x58]          ; 02240E40 580096e5
	bic      r0, r0, #1               ; 02240E44 0100c0e3
	str      r0, [r6, #0x58]          ; 02240E48 580086e5
	ldr      r0, [r7, #4]             ; 02240E4C 040097e5
	str      r0, [r6, #0x5c]          ; 02240E50 5c0086e5
.loc_02240E54:
	add      sp, sp, #0x1c            ; 02240E54 1cd08de2
	mov      r0, #1                   ; 02240E58 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02240E5C f881bde8
.loc_02240E60:
	ldr      r0, [r6, #0x5c]          ; 02240E60 5c0096e5
	cmp      r1, r0                   ; 02240E64 000051e1
	beq      .loc_02240FAC            ; 02240E68 4f00000a
	bl       PadGetHeld               ; 02240E6C 4fe5f8eb
	tst      r0, #0xf0                ; 02240E70 f00010e3
	bne      .loc_02240FAC            ; 02240E74 4c00001a
	bl       TouchGetFlag             ; 02240E78 38e9f8eb
	cmp      r0, #0                   ; 02240E7C 000050e3
	bne      .loc_02240FAC            ; 02240E80 4900001a
	ldrsh    r1, [r6, #0x54]          ; 02240E84 f415d6e1
	ldrsh    r0, [r6, #0x56]          ; 02240E88 f605d6e1
	mov      r4, #0                   ; 02240E8C 0040a0e3
	mov      r2, #3                   ; 02240E90 0320a0e3
	sub      r8, sp, #0x10            ; 02240E94 10804de2
	add      lr, sp, #8               ; 02240E98 08e08de2
	str      r5, [sp, #8]             ; 02240E9C 08508de5
	str      r5, [sp, #0xc]           ; 02240EA0 0c508de5
	str      r4, [sp, #0x14]          ; 02240EA4 14408de5
	str      r2, [sp, #0x10]          ; 02240EA8 10208de5
	strh     r1, [sp, #0x18]          ; 02240EAC b811cde1
	strh     r0, [sp, #0x1a]          ; 02240EB0 ba01cde1
	ldm      lr!, {r0, r1, r2, r3}    ; 02240EB4 0f00bee8
	mov      ip, r8                   ; 02240EB8 08c0a0e1
	stm      ip!, {r0, r1, r2, r3}    ; 02240EBC 0f00ace8
	ldr      r0, [lr]                 ; 02240EC0 00009ee5
	str      r0, [ip]                 ; 02240EC4 00008ce5
	ldm      r8, {r0, r1, r2, r3}     ; 02240EC8 0f0098e8
	bl       Sub_02105120             ; 02240ECC 9310fbeb
	ldr      r0, [r7, #4]             ; 02240ED0 040097e5
	bl       Sub_021051B4             ; 02240ED4 b610fbeb
	ldr      r0, [r6, #0x58]          ; 02240ED8 580096e5
	orr      r1, r0, #1               ; 02240EDC 011080e3
	str      r1, [r6, #0x58]          ; 02240EE0 581086e5
	ldr      r0, [r7, #4]             ; 02240EE4 040097e5
	tst      r1, #0x80                ; 02240EE8 800011e3
	str      r0, [r6, #0x5c]          ; 02240EEC 5c0086e5
	bne      .loc_02240FA0            ; 02240EF0 2a00001a
	ldr      r1, [r6, #0x5c]          ; 02240EF4 5c1096e5
	ldr      r0, [r1, #0x24]          ; 02240EF8 240091e5
	tst      r0, #1                   ; 02240EFC 010010e3
	beq      .loc_02240F84            ; 02240F00 1f00000a
	ldrsh    r0, [r1, #0xc]           ; 02240F04 fc00d1e1
	bl       SpeciesGetInfo           ; 02240F08 32aef9eb
	mov      r7, r0                   ; 02240F0C 0070a0e1
	ldr      r0, [r6, #0x60]          ; 02240F10 600096e5
	bl       Sub_020892E4             ; 02240F14 f220f9eb
	ldr      r0, [r6, #0x60]          ; 02240F18 600096e5
	bl       CanvasClear              ; 02240F1C eb20f9eb
	ldr      r1, [r7]                 ; 02240F20 001097e5
	ldrsh    r0, [r6, #0x6e]          ; 02240F24 fe06d6e1
	ldr      r1, [r1, #0x34]          ; 02240F28 341091e5
	ldrsh    r1, [r1, #8]             ; 02240F2C f810d1e1
	bl       Format_0210659C          ; 02240F30 9915fbeb
	ldr      r7, [r6, #0x60]          ; 02240F34 607096e5
	sub      r1, r4, #1               ; 02240F38 011044e2
	str      r1, [sp]                 ; 02240F3C 00108de5
	str      r0, [sp, #4]             ; 02240F40 04008de5
	mov      r0, r7                   ; 02240F44 0700a0e1
	mov      r1, r4                   ; 02240F48 0410a0e1
	mov      r2, r4                   ; 02240F4C 0420a0e1
	mov      r3, r4                   ; 02240F50 0430a0e1
	bl       CanvasDrawText           ; 02240F54 c820f9eb
	mov      r0, r7                   ; 02240F58 0700a0e1
	bl       CanvasUpload             ; 02240F5C d020f9eb
	ldr      r0, [r6, #0x64]          ; 02240F60 640096e5
	mov      r1, #2                   ; 02240F64 0210a0e3
	bl       ObjFlagsClear            ; 02240F68 4f10f9eb
	mov      r1, r5                   ; 02240F6C 0510a0e1
	ldrh     r2, [r6, #0x6c]          ; 02240F70 bc26d6e1
	; ptr 0x02260CD8
	ldr      r0, [pc, #0x3c]          ; 02240F74 3c009fe5
	mov      r3, #0xb                 ; 02240F78 0b30a0e3
	bl       Sub_022435C4             ; 02240F7C 900900eb
	b        .loc_02240FA0            ; 02240F80 060000ea
.loc_02240F84:
	ldr      r0, [r6, #0x64]          ; 02240F84 640096e5
	mov      r1, #2                   ; 02240F88 0210a0e3
	bl       ObjFlagsSet              ; 02240F8C 3c10f9eb
	; ptr 0x02260CD8
	ldr      r0, [pc, #0x20]          ; 02240F90 20009fe5
	mov      r1, r5                   ; 02240F94 0510a0e1
	mov      r2, r4                   ; 02240F98 0420a0e1
	bl       Sub_022434F8             ; 02240F9C 550900eb
.loc_02240FA0:
	add      sp, sp, #0x1c            ; 02240FA0 1cd08de2
	mov      r0, #1                   ; 02240FA4 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02240FA8 f881bde8
.loc_02240FAC:
	mov      r0, #0                   ; 02240FAC 0000a0e3
	add      sp, sp, #0x1c            ; 02240FB0 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02240FB4 f881bde8
	.word    0x02260CD8          ; 02240FB8


Sub_02240FBC::
; General logic (not yet identified)
; arm at 0x02240FBC, 0x98 bytes
; calls: Thunk_02240CA8, Memcpy_0224372C, Sub_022434F8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02240FBC 38402de9
	bl       Thunk_02240CA8           ; 02240FC0 38ffffeb
	mov      r5, r0                   ; 02240FC4 0050a0e1
	ldr      r0, [r5, #0x58]          ; 02240FC8 580095e5
	tst      r0, #1                   ; 02240FCC 010010e3
	beq      .loc_02240FE4            ; 02240FD0 0300000a
	bl       Thunk_021051EC           ; 02240FD4 8410fbeb
	ldr      r0, [r5, #0x58]          ; 02240FD8 580095e5
	bic      r0, r0, #1               ; 02240FDC 0100c0e3
	str      r0, [r5, #0x58]          ; 02240FE0 580085e5
.loc_02240FE4:
	ldr      r0, [r5, #0x58]          ; 02240FE4 580095e5
	tst      r0, #0x80                ; 02240FE8 800010e3
	popne    {r3, r4, r5, pc}         ; 02240FEC 3880bd18
	ldr      r0, [r5, #0x64]          ; 02240FF0 640095e5
	mvn      r4, #0                   ; 02240FF4 0040e0e3
	cmp      r0, r4                   ; 02240FF8 040050e1
	beq      .loc_02241008            ; 02240FFC 0100000a
	bl       ObjDestroy               ; 02241000 670ff9eb
	str      r4, [r5, #0x64]          ; 02241004 644085e5
.loc_02241008:
	; ptr 0x02260CD8
	ldr      r4, [pc, #0x3c]          ; 02241008 3c409fe5
	ldr      r0, [r5, #0x60]          ; 0224100C 600095e5
	mov      r1, r4                   ; 02241010 0410a0e1
	bl       Memcpy_0224372C          ; 02241014 c40900eb
	mov      r0, r4                   ; 02241018 0400a0e1
	mov      r1, #1                   ; 0224101C 0110a0e3
	mov      r2, #0                   ; 02241020 0020a0e3
	bl       Sub_022434F8             ; 02241024 330900eb
	ldr      r4, [r5, #0x60]          ; 02241028 604095e5
	cmp      r4, #0                   ; 0224102C 000054e3
	beq      .loc_02241038            ; 02241030 0000000a
	bl       AllocCountDec            ; 02241034 3de4f8eb
.loc_02241038:
	ldr      r0, [pc, #0x10]          ; 02241038 10009fe5
	mov      r1, r4                   ; 0224103C 0410a0e1
	ldr      r0, [r0]                 ; 02241040 000090e5
	bl       HeapFree                 ; 02241044 ac9df7eb
	pop      {r3, r4, r5, pc}         ; 02241048 3880bde8
	.word    0x02260CD8          ; 0224104C
	.word    0x02173614          ; 02241050


Sub_02241054::
; General logic (not yet identified)
; arm at 0x02241054, 0x5C bytes
; calls: Thunk_02240CA8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02241054 70402de9
	bl       Sub_02105198             ; 02241058 4e10fbeb
	cmp      r0, #0                   ; 0224105C 000050e3
	moveq    r0, #0                   ; 02241060 0000a003
	popeq    {r4, r5, r6, pc}         ; 02241064 7080bd08
	bl       Thunk_02240CA8           ; 02241068 0effffeb
	mov      r5, #0                   ; 0224106C 0050a0e3
	mov      r6, r0                   ; 02241070 0060a0e1
	mov      r0, r5                   ; 02241074 0500a0e1
	bl       ResourceRefRelease       ; 02241078 491ff9eb
	mov      r0, #0x42                ; 0224107C 4200a0e3
	bl       ImageFree                ; 02241080 301cf9eb
	mov      r4, #1                   ; 02241084 0140a0e3
	ldrh     r1, [r6, #0x68]          ; 02241088 b816d6e1
	mov      r0, r4                   ; 0224108C 0400a0e1
	bl       Sub_02080ED8             ; 02241090 90fff8eb
	ldrh     r1, [r6, #0x6a]          ; 02241094 ba16d6e1
	mov      r0, r5                   ; 02241098 0500a0e1
	bl       Sub_02080ED8             ; 0224109C 8dfff8eb
	ldrsh    r0, [r6, #0x6e]          ; 022410A0 fe06d6e1
	bl       MsgFreeSlot_021065F0     ; 022410A4 5115fbeb
	mov      r0, r4                   ; 022410A8 0400a0e1
	pop      {r4, r5, r6, pc}         ; 022410AC 7080bde8


Sub_022410B0::
; Contains a loop
; arm at 0x022410B0, 0xC4 bytes
; calls: Thunk_02240CA8, Sub_02243620
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 022410B0 f0412de9
	bl       Thunk_02240CA8           ; 022410B4 fbfeffeb
	mov      r8, r0                   ; 022410B8 0080a0e1
	mov      r7, #1                   ; 022410BC 0170a0e3
	mov      r0, r7                   ; 022410C0 0700a0e1
	add      r4, r8, #0x58            ; 022410C4 584088e2
	bl       Sub_02080EAC             ; 022410C8 77fff8eb
	mov      r5, #0                   ; 022410CC 0050a0e3
	strh     r0, [r4, #0x34]          ; 022410D0 b403c4e1
	mov      r0, r5                   ; 022410D4 0500a0e1
	bl       Sub_02080EAC             ; 022410D8 73fff8eb
	strh     r0, [r4, #0x36]          ; 022410DC b603c4e1
	mov      r0, r5                   ; 022410E0 0500a0e1
	mov      r1, r7                   ; 022410E4 0710a0e1
	bl       Sub_02080E48             ; 022410E8 56fff8eb
	mov      r0, r7                   ; 022410EC 0700a0e1
	mov      r1, r7                   ; 022410F0 0710a0e1
	bl       Sub_02080E48             ; 022410F4 53fff8eb
	mov      r0, r5                   ; 022410F8 0500a0e1
	bl       ResourceRefAcquire       ; 022410FC 0a1ff9eb
	mov      r6, #0x42                ; 02241100 4260a0e3
	mov      r0, r6                   ; 02241104 0600a0e1
	bl       ImageLoad                ; 02241108 061cf9eb
	mov      r0, r6                   ; 0224110C 0600a0e1
	bl       Sub_02088154             ; 02241110 0f1cf9eb
	add      r0, r0, #1               ; 02241114 010080e2
	lsl      r0, r0, #0x10            ; 02241118 0008a0e1
	lsr      r1, r0, #0x10            ; 0224111C 2018a0e1
	mov      r0, r7                   ; 02241120 0700a0e1
	bl       Sub_02080E48             ; 02241124 47fff8eb
	strh     r0, [r4, #0x38]          ; 02241128 b803c4e1
	; ptr 0x02260DA0
	ldr      r0, [pc, #0x38]          ; 0224112C 38009fe5
	str      r5, [r8, #0x58]          ; 02241130 585088e5
	mov      r1, r5                   ; 02241134 0510a0e1
	bl       Sub_02243620             ; 02241138 380900eb
	str      r0, [r4, #4]             ; 0224113C 040084e5
	; ptr 0x02260D50
	ldr      r0, [pc, #0x28]          ; 02241140 28009fe5
	mov      r1, r5                   ; 02241144 0510a0e1
	bl       Sub_02243620             ; 02241148 340900eb
	str      r0, [r4, #0xc]           ; 0224114C 0c0084e5
	mvn      r1, #0                   ; 02241150 0010e0e3
.loc_02241154:
	add      r0, r4, r5, lsl #2       ; 02241154 050184e0
	add      r5, r5, #1               ; 02241158 015085e2
	str      r1, [r0, #0x10]          ; 0224115C 101080e5
	cmp      r5, #9                   ; 02241160 090055e3
	blt      .loc_02241154            ; 02241164 faffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 02241168 f081bde8
	.word    0x02260DA0          ; 0224116C
	.word    0x02260D50          ; 02241170


Sub_02241174::
; Contains a loop
; arm at 0x02241174, 0xF8 bytes
; calls: Thunk_02240CA8, Memcpy_0224372C, Sub_022434F8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02241174 70402de9
	bl       Thunk_02240CA8           ; 02241178 cafeffeb
	add      r4, r0, #0x58            ; 0224117C 584080e2
	mov      r6, #0                   ; 02241180 0060a0e3
	mvn      r5, #0                   ; 02241184 0050e0e3
.loc_02241188:
	add      r0, r4, r6, lsl #2       ; 02241188 060184e0
	ldr      r0, [r0, #0x10]          ; 0224118C 100090e5
	cmp      r0, r5                   ; 02241190 050050e1
	beq      .loc_022411A4            ; 02241194 0200000a
	bl       ObjDestroy               ; 02241198 010ff9eb
	add      r0, r4, r6, lsl #2       ; 0224119C 060184e0
	str      r5, [r0, #0x10]          ; 022411A0 105080e5
.loc_022411A4:
	add      r6, r6, #1               ; 022411A4 016086e2
	cmp      r6, #9                   ; 022411A8 090056e3
	blt      .loc_02241188            ; 022411AC f5ffffba
	; ptr 0x02260DA0
	ldr      r5, [pc, #0xa8]          ; 022411B0 a8509fe5
	ldr      r0, [r4, #4]             ; 022411B4 040094e5
	mov      r1, r5                   ; 022411B8 0510a0e1
	bl       Memcpy_0224372C          ; 022411BC 5a0900eb
	mov      r0, r5                   ; 022411C0 0500a0e1
	mov      r1, #1                   ; 022411C4 0110a0e3
	mov      r2, #0                   ; 022411C8 0020a0e3
	bl       Sub_022434F8             ; 022411CC c90800eb
	ldr      r5, [r4, #4]             ; 022411D0 045094e5
	cmp      r5, #0                   ; 022411D4 000055e3
	beq      .loc_022411E0            ; 022411D8 0000000a
	bl       AllocCountDec            ; 022411DC d3e3f8eb
.loc_022411E0:
	ldr      r0, [pc, #0x7c]          ; 022411E0 7c009fe5
	mov      r1, r5                   ; 022411E4 0510a0e1
	ldr      r0, [r0]                 ; 022411E8 000090e5
	bl       HeapFree                 ; 022411EC 429df7eb
	; ptr 0x02260D50
	ldr      r5, [pc, #0x70]          ; 022411F0 70509fe5
	ldr      r0, [r4, #0xc]           ; 022411F4 0c0094e5
	mov      r1, r5                   ; 022411F8 0510a0e1
	bl       Memcpy_0224372C          ; 022411FC 4a0900eb
	mov      r0, r5                   ; 02241200 0500a0e1
	mov      r1, #1                   ; 02241204 0110a0e3
	mov      r2, #0                   ; 02241208 0020a0e3
	bl       Sub_022434F8             ; 0224120C b90800eb
	ldr      r5, [r4, #0xc]           ; 02241210 0c5094e5
	cmp      r5, #0                   ; 02241214 000055e3
	beq      .loc_02241220            ; 02241218 0000000a
	bl       AllocCountDec            ; 0224121C c3e3f8eb
.loc_02241220:
	ldr      r0, [pc, #0x3c]          ; 02241220 3c009fe5
	mov      r1, r5                   ; 02241224 0510a0e1
	ldr      r0, [r0]                 ; 02241228 000090e5
	bl       HeapFree                 ; 0224122C 329df7eb
	mov      r5, #0                   ; 02241230 0050a0e3
	mov      r0, r5                   ; 02241234 0500a0e1
	bl       ResourceRefRelease       ; 02241238 d91ef9eb
	mov      r0, #0x42                ; 0224123C 4200a0e3
	bl       ImageFree                ; 02241240 c01bf9eb
	ldrh     r1, [r4, #0x34]          ; 02241244 b413d4e1
	mov      r0, #1                   ; 02241248 0100a0e3
	bl       Sub_02080ED8             ; 0224124C 21fff8eb
	ldrh     r1, [r4, #0x36]          ; 02241250 b613d4e1
	mov      r0, r5                   ; 02241254 0500a0e1
	bl       Sub_02080ED8             ; 02241258 1efff8eb
	pop      {r4, r5, r6, pc}         ; 0224125C 7080bde8
	.word    0x02260DA0          ; 02241260
	.word    0x02173614          ; 02241264
	.word    0x02260D50          ; 02241268


Sub_0224126C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0224126C, 0x2BC bytes
; calls: Thunk_02240CA8, Sub_022435C4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0224126C f84f2de9
	sub      sp, sp, #0x70            ; 02241270 70d04de2
	bl       Thunk_02240CA8           ; 02241274 8bfeffeb
	ldr      r7, [r0, #0x4c]          ; 02241278 4c7090e5
	str      r0, [sp, #8]             ; 0224127C 08008de5
	ldrsh    r1, [r7, #4]             ; 02241280 f410d7e1
	add      r6, r0, #0x58            ; 02241284 586080e2
	ldrsh    r0, [r7]                 ; 02241288 f000d7e1
	lsl      r1, r1, #0x18            ; 0224128C 011ca0e1
	asr      r1, r1, #0x18            ; 02241290 411ca0e1
	bl       Sub_020AEB94             ; 02241294 3eb6f9eb
	sub      r0, r0, #1               ; 02241298 010040e2
	lsl      r0, r0, #0x10            ; 0224129C 0008a0e1
	asr      r8, r0, #0x10            ; 022412A0 4088a0e1
	cmp      r8, #9                   ; 022412A4 090058e3
	movgt    r8, #9                   ; 022412A8 0980a0c3
	bgt      .loc_022412B8            ; 022412AC 010000ca
	cmp      r8, #0                   ; 022412B0 000058e3
	movlt    r8, #0                   ; 022412B4 0080a0b3
.loc_022412B8:
	ldr      r0, [r6]                 ; 022412B8 000096e5
	tst      r0, #1                   ; 022412BC 010010e3
	bne      .loc_022413DC            ; 022412C0 4500001a
	ldrh     r2, [r6, #0x38]          ; 022412C4 b823d6e1
	mov      r5, #1                   ; 022412C8 0150a0e3
	mov      r4, #0xb                 ; 022412CC 0b40a0e3
	; ptr 0x02260DA0
	ldr      r0, [pc, #0x23c]         ; 022412D0 3c029fe5
	mov      r1, r5                   ; 022412D4 0510a0e1
	mov      r3, r4                   ; 022412D8 0430a0e1
	bl       Sub_022435C4             ; 022412DC b80800eb
	ldrh     r2, [r6, #0x38]          ; 022412E0 b823d6e1
	; ptr 0x02260D50
	ldr      r0, [pc, #0x22c]         ; 022412E4 2c029fe5
	mov      r1, r5                   ; 022412E8 0510a0e1
	mov      r3, r4                   ; 022412EC 0430a0e1
	bl       Sub_022435C4             ; 022412F0 b30800eb
	mov      r5, #0                   ; 022412F4 0050a0e3
	; ptr 0x02260C64
	ldr      sb, [pc, #0x21c]         ; 022412F8 1c929fe5
	mov      r4, r5                   ; 022412FC 0540a0e1
	mov      sl, #1                   ; 02241300 01a0a0e3
.loc_02241304:
	mov      r0, #0xe                 ; 02241304 0e00a0e3
	mul      r1, r5, r0               ; 02241308 950001e0
	ldr      r0, [pc, #0x20c]         ; 0224130C 0c029fe5
	strb     r4, [sp, #0x24]          ; 02241310 2440cde5
	strb     r4, [sp, #0x25]          ; 02241314 2540cde5
	str      r0, [sp, #0xc]           ; 02241318 0c008de5
	ldr      r0, [sb, #0xfc]          ; 0224131C fc0099e5
	ldrsh    fp, [sb, #0xee]          ; 02241320 febed9e1
	ldrsh    r3, [r0, r1]             ; 02241324 f13090e1
	add      r2, r0, r1               ; 02241328 012080e0
	mov      r0, #0x37                ; 0224132C 3700a0e3
	add      r3, fp, r3               ; 02241330 03308be0
	lsl      r3, r3, #3               ; 02241334 8331a0e1
	sub      r3, r3, #0x10            ; 02241338 103043e2
	str      r3, [sp, #0x10]          ; 0224133C 10308de5
	ldrsh    fp, [r2, #2]             ; 02241340 f2b0d2e1
	ldrsh    ip, [sb, #0xf0]          ; 02241344 f0cfd9e1
	mov      r1, sl                   ; 02241348 0a10a0e1
	mov      r2, sl                   ; 0224134C 0a20a0e1
	add      fp, ip, fp               ; 02241350 0bb08ce0
	lsl      fp, fp, #3               ; 02241354 8bb1a0e1
	add      fp, fp, #0x10            ; 02241358 10b08be2
	str      fp, [sp, #0x14]          ; 0224135C 14b08de5
	mov      r3, r4                   ; 02241360 0430a0e1
	str      r5, [sp, #0x1c]          ; 02241364 1c508de5
	add      fp, sp, #0xc             ; 02241368 0cb08de2
	str      fp, [sp]                 ; 0224136C 00b08de5
	bl       ObjCreate                ; 02241370 8d0df9eb
	add      r1, r6, r5, lsl #2       ; 02241374 051186e0
	add      r5, r5, #1               ; 02241378 015085e2
	str      r0, [r1, #0x10]          ; 0224137C 100081e5
	cmp      r5, #9                   ; 02241380 090055e3
	blt      .loc_02241304            ; 02241384 deffffba
	ldr      r0, [r6, #4]             ; 02241388 040096e5
	bl       CanvasClear              ; 0224138C cf1ff9eb
	ldr      r0, [sp, #8]             ; 02241390 08009de5
	mov      r5, #0xbe                ; 02241394 be50a0e3
	ldrsh    r0, [r0, #0x50]          ; 02241398 f005d0e1
	mov      r1, r5                   ; 0224139C 0510a0e1
	bl       MsgGetString             ; 022413A0 3191f9eb
	sub      r2, r5, #0xbf            ; 022413A4 bf2045e2
	ldr      r5, [r6, #4]             ; 022413A8 045096e5
	mov      r1, r4                   ; 022413AC 0410a0e1
	str      r2, [sp]                 ; 022413B0 00208de5
	str      r0, [sp, #4]             ; 022413B4 04008de5
	mov      r0, r5                   ; 022413B8 0500a0e1
	mov      r2, r4                   ; 022413BC 0420a0e1
	mov      r3, r4                   ; 022413C0 0430a0e1
	bl       CanvasDrawText           ; 022413C4 ac1ff9eb
	mov      r0, r5                   ; 022413C8 0500a0e1
	bl       CanvasUpload             ; 022413CC b41ff9eb
	ldr      r0, [r6]                 ; 022413D0 000096e5
	orr      r0, r0, #1               ; 022413D4 010080e3
	str      r0, [r6]                 ; 022413D8 000086e5
.loc_022413DC:
	cmp      r8, #9                   ; 022413DC 090058e3
	bne      .loc_02241408            ; 022413E0 0800001a
	ldr      r0, [sp, #8]             ; 022413E4 08009de5
	mov      r1, #0xbf                ; 022413E8 bf10a0e3
	ldrsh    r0, [r0, #0x50]          ; 022413EC f005d0e1
	bl       MsgGetString             ; 022413F0 1d91f9eb
	add      r4, sp, #0x30            ; 022413F4 30408de2
	mov      r2, #0x20                ; 022413F8 2020a0e3
	mov      r1, r4                   ; 022413FC 0410a0e1
	bl       MsgExpandEscapes         ; 02241400 4e8df9eb
	b        .loc_02241430            ; 02241404 090000ea
.loc_02241408:
	add      r1, r8, #1               ; 02241408 011088e2
	mov      r0, #0                   ; 0224140C 0000a0e3
	mov      r4, r0                   ; 02241410 0040a0e1
	asr      r2, r1, #0x1f            ; 02241414 c12fa0e1
	mov      r3, #3                   ; 02241418 0330a0e3
	str      r4, [sp]                 ; 0224141C 00408de5
	bl       Sub_020A5168             ; 02241420 508ff9eb
	mov      r0, r4                   ; 02241424 0400a0e1
	bl       MsgNameSlotPtr           ; 02241428 5d8ff9eb
	mov      r4, r0                   ; 0224142C 0040a0e1
.loc_02241430:
	ldr      r0, [r6, #4]             ; 02241430 040096e5
	add      r0, r0, #0x50            ; 02241434 500080e2
	bl       CanvasClear              ; 02241438 a41ff9eb
	mov      sb, #0                   ; 0224143C 0090a0e3
	ldr      sl, [r6, #4]             ; 02241440 04a096e5
	mvn      r5, #0                   ; 02241444 0050e0e3
	str      r5, [sp]                 ; 02241448 00508de5
	mov      r1, sb                   ; 0224144C 0910a0e1
	mov      r2, sb                   ; 02241450 0920a0e1
	mov      r3, sb                   ; 02241454 0930a0e1
	str      r4, [sp, #4]             ; 02241458 04408de5
	add      r0, sl, #0x50            ; 0224145C 50008ae2
	bl       CanvasDrawText           ; 02241460 851ff9eb
	add      r0, sl, #0x50            ; 02241464 50008ae2
	bl       CanvasUpload             ; 02241468 8d1ff9eb
	mov      r0, #0x20                ; 0224146C 2000a0e3
	orr      fp, r0, #8               ; 02241470 08b080e3
.loc_02241474:
	ldrsh    r0, [r7, #4]             ; 02241474 f400d7e1
	lsl      r2, sb, #0x10            ; 02241478 0928a0e1
	mov      r1, r8                   ; 0224147C 0810a0e1
	asr      r2, r2, #0x10            ; 02241480 4228a0e1
	mov      r4, #0x20                ; 02241484 2040a0e3
	bl       Sub_020CBBB8             ; 02241488 ca29faeb
	movs     r1, r0                   ; 0224148C 0010b0e1
	movne    r4, fp                   ; 02241490 0b40a011
	mov      r0, #0                   ; 02241494 0000a0e3
	asr      r2, r1, #0x1f            ; 02241498 c12fa0e1
	mov      r3, #5                   ; 0224149C 0530a0e3
	str      r4, [sp]                 ; 022414A0 00408de5
	bl       Sub_020A5168             ; 022414A4 2f8ff9eb
	ldr      r0, [pc, #0x74]          ; 022414A8 74009fe5
	bl       Format_021064D8          ; 022414AC 0914fbeb
	add      r1, sp, #0x30            ; 022414B0 30108de2
	mov      r2, #0x10                ; 022414B4 1020a0e3
	bl       MsgExpandEscapes         ; 022414B8 208df9eb
	mov      r0, #0x50                ; 022414BC 5000a0e3
	mul      sl, sb, r0               ; 022414C0 99000ae0
	ldr      r0, [r6, #0xc]           ; 022414C4 0c0096e5
	add      r0, r0, sl               ; 022414C8 0a0080e0
	bl       CanvasClear              ; 022414CC 7f1ff9eb
	mov      r1, #0                   ; 022414D0 0010a0e3
	ldr      r4, [r6, #0xc]           ; 022414D4 0c4096e5
	add      r0, sp, #0x30            ; 022414D8 30008de2
	str      r5, [sp]                 ; 022414DC 00508de5
	str      r0, [sp, #4]             ; 022414E0 04008de5
	add      r0, r4, sl               ; 022414E4 0a0084e0
	mov      r2, r1                   ; 022414E8 0120a0e1
	mov      r3, r1                   ; 022414EC 0130a0e1
	bl       CanvasDrawText           ; 022414F0 611ff9eb
	add      r0, r4, sl               ; 022414F4 0a0084e0
	bl       CanvasUpload             ; 022414F8 691ff9eb
	add      sb, sb, #1               ; 022414FC 019089e2
	cmp      sb, #9                   ; 02241500 090059e3
	blt      .loc_02241474            ; 02241504 daffffba
	mov      r0, #1                   ; 02241508 0100a0e3
	add      sp, sp, #0x70            ; 0224150C 70d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02241510 f88fbde8
	.word    0x02260DA0          ; 02241514
	.word    0x02260D50          ; 02241518
	.word    0x02260C64          ; 0224151C
	.word    0x00020065          ; 02241520
	.word    0x00001072          ; 02241524


Sub_02241528::
; Contains a loop
; arm at 0x02241528, 0xE4 bytes
; calls: Thunk_02240CA8, Sub_02243620
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02241528 f8402de9
	bl       Thunk_02240CA8           ; 0224152C ddfdffeb
	mov      r5, #0                   ; 02241530 0050a0e3
	mov      r7, #1                   ; 02241534 0170a0e3
	str      r5, [r0, #0x58]          ; 02241538 585080e5
	add      r4, r0, #0x58            ; 0224153C 584080e2
	mov      r0, r7                   ; 02241540 0700a0e1
	bl       Sub_02080EAC             ; 02241544 58fef8eb
	strh     r0, [r4, #0x60]          ; 02241548 b006c4e1
	mov      r0, r5                   ; 0224154C 0500a0e1
	bl       Sub_02080EAC             ; 02241550 55fef8eb
	strh     r0, [r4, #0x62]          ; 02241554 b206c4e1
	mov      r0, r5                   ; 02241558 0500a0e1
	mov      r1, r7                   ; 0224155C 0710a0e1
	bl       Sub_02080E48             ; 02241560 38fef8eb
	mov      r0, r7                   ; 02241564 0700a0e1
	mov      r1, r7                   ; 02241568 0710a0e1
	bl       Sub_02080E48             ; 0224156C 35fef8eb
	mov      r0, #3                   ; 02241570 0300a0e3
	bl       ResourceRefAcquire       ; 02241574 ec1df9eb
	mov      r0, r5                   ; 02241578 0500a0e1
	bl       ResourceRefAcquire       ; 0224157C ea1df9eb
	mov      r6, #0x42                ; 02241580 4260a0e3
	mov      r0, r6                   ; 02241584 0600a0e1
	bl       ImageLoad                ; 02241588 e61af9eb
	mov      r0, r6                   ; 0224158C 0600a0e1
	bl       Sub_02088154             ; 02241590 ef1af9eb
	add      r0, r0, #1               ; 02241594 010080e2
	lsl      r0, r0, #0x10            ; 02241598 0008a0e1
	lsr      r1, r0, #0x10            ; 0224159C 2018a0e1
	mov      r0, r7                   ; 022415A0 0700a0e1
	bl       Sub_02080E48             ; 022415A4 27fef8eb
	strh     r0, [r4, #0x64]          ; 022415A8 b406c4e1
	; ptr 0x02260D00
	ldr      r0, [pc, #0x4c]          ; 022415AC 4c009fe5
	mov      r1, r5                   ; 022415B0 0510a0e1
	bl       Sub_02243620             ; 022415B4 190800eb
	str      r0, [r4, #0x54]          ; 022415B8 540084e5
	; ptr 0x02260D8C
	ldr      r0, [pc, #0x40]          ; 022415BC 40009fe5
	mov      r1, r5                   ; 022415C0 0510a0e1
	bl       Sub_02243620             ; 022415C4 150800eb
	str      r0, [r4, #0x58]          ; 022415C8 580084e5
	; ptr 0x02260D64
	ldr      r0, [pc, #0x34]          ; 022415CC 34009fe5
	mov      r1, r5                   ; 022415D0 0510a0e1
	bl       Sub_02243620             ; 022415D4 110800eb
	str      r0, [r4, #0x5c]          ; 022415D8 5c0084e5
	mvn      r1, #0                   ; 022415DC 0010e0e3
.loc_022415E0:
	add      r0, r4, r5, lsl #2       ; 022415E0 050184e0
	str      r1, [r0, #8]             ; 022415E4 081080e5
	add      r5, r5, #1               ; 022415E8 015085e2
	str      r1, [r0, #0x2c]          ; 022415EC 2c1080e5
	cmp      r5, #9                   ; 022415F0 090055e3
	blt      .loc_022415E0            ; 022415F4 f9ffffba
	str      r1, [r4, #0x50]          ; 022415F8 501084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 022415FC f880bde8
	.word    0x02260D00          ; 02241600
	.word    0x02260D8C          ; 02241604
	.word    0x02260D64          ; 02241608


Sub_0224160C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0224160C, 0x5BC bytes
; calls: Thunk_02240CA8, Sub_022435C4, Sub_022435D8, Sub_022482B0
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0224160C f04f2de9
	sub      sp, sp, #0x44            ; 02241610 44d04de2
	mov      r6, #0                   ; 02241614 0060a0e3
	bl       Thunk_02240CA8           ; 02241618 a2fdffeb
	ldr      r1, [r0, #0x58]          ; 0224161C 581090e5
	add      r4, r0, #0x58            ; 02241620 584080e2
	ldr      r0, [r0, #0x4c]          ; 02241624 4c0090e5
	tst      r1, #1                   ; 02241628 010011e3
	str      r0, [sp, #0x20]          ; 0224162C 20008de5
	bne      .loc_02241720            ; 02241630 3a00001a
	ldrh     r2, [r4, #0x64]          ; 02241634 b426d4e1
	mov      r5, #1                   ; 02241638 0150a0e3
	mov      r7, #0xb                 ; 0224163C 0b70a0e3
	; ptr 0x02260D00
	ldr      r0, [pc, #0x55c]         ; 02241640 5c059fe5
	mov      r1, r5                   ; 02241644 0510a0e1
	mov      r3, r7                   ; 02241648 0730a0e1
	bl       Sub_022435C4             ; 0224164C dc0700eb
	str      r5, [sp]                 ; 02241650 00508de5
	ldrh     r2, [r4, #0x64]          ; 02241654 b426d4e1
	; ptr 0x02260D8C
	ldr      r0, [pc, #0x548]         ; 02241658 48059fe5
	mov      r1, r5                   ; 0224165C 0510a0e1
	mov      r3, r7                   ; 02241660 0730a0e1
	bl       Sub_022435D8             ; 02241664 db0700eb
	str      r5, [sp]                 ; 02241668 00508de5
	ldrh     r2, [r4, #0x64]          ; 0224166C b426d4e1
	; ptr 0x02260D64
	ldr      r0, [pc, #0x534]         ; 02241670 34059fe5
	mov      r1, r5                   ; 02241674 0510a0e1
	mov      r3, r7                   ; 02241678 0730a0e1
	bl       Sub_022435D8             ; 0224167C d50700eb
	str      r5, [sp]                 ; 02241680 00508de5
	ldrh     r2, [r4, #0x64]          ; 02241684 b426d4e1
	; ptr 0x02260CC4
	ldr      r0, [pc, #0x520]         ; 02241688 20059fe5
	mov      r1, r5                   ; 0224168C 0510a0e1
	mov      r3, r7                   ; 02241690 0730a0e1
	bl       Sub_022435D8             ; 02241694 cf0700eb
	ldr      r0, [r4, #0x5c]          ; 02241698 5c0094e5
	bl       CanvasClear              ; 0224169C 0b1ff9eb
	ldr      r5, [pc, #0x50c]         ; 022416A0 0c559fe5
	mov      r0, r5                   ; 022416A4 0500a0e1
	bl       Format_021064D8          ; 022416A8 8a13fbeb
	ldr      r8, [r4, #0x5c]          ; 022416AC 5c8094e5
	sub      r7, r7, #0xc             ; 022416B0 0c7047e2
	str      r7, [sp]                 ; 022416B4 00708de5
	str      r0, [sp, #4]             ; 022416B8 04008de5
	mov      r1, r6                   ; 022416BC 0610a0e1
	mov      r0, r8                   ; 022416C0 0800a0e1
	mov      r2, r6                   ; 022416C4 0620a0e1
	mov      r3, r6                   ; 022416C8 0630a0e1
	bl       CanvasDrawText           ; 022416CC ea1ef9eb
	mov      r0, r8                   ; 022416D0 0800a0e1
	bl       CanvasUpload             ; 022416D4 f21ef9eb
	ldr      r0, [r4, #0x5c]          ; 022416D8 5c0094e5
	add      r0, r0, #0xa0            ; 022416DC a00080e2
	bl       CanvasClear              ; 022416E0 fa1ef9eb
	add      r0, r5, #1               ; 022416E4 010085e2
	bl       Format_021064D8          ; 022416E8 7a13fbeb
	ldr      r5, [r4, #0x5c]          ; 022416EC 5c5094e5
	mov      r1, r6                   ; 022416F0 0610a0e1
	str      r7, [sp]                 ; 022416F4 00708de5
	str      r0, [sp, #4]             ; 022416F8 04008de5
	add      r0, r5, #0xa0            ; 022416FC a00085e2
	mov      r2, r6                   ; 02241700 0620a0e1
	mov      r3, r6                   ; 02241704 0630a0e1
	bl       CanvasDrawText           ; 02241708 db1ef9eb
	add      r0, r5, #0xa0            ; 0224170C a00085e2
	bl       CanvasUpload             ; 02241710 e31ef9eb
	ldr      r0, [r4]                 ; 02241714 000094e5
	orr      r0, r0, #1               ; 02241718 010080e3
	str      r0, [r4]                 ; 0224171C 000084e5
.loc_02241720:
	ldr      r1, [sp, #0x20]          ; 02241720 20109de5
	ldr      r0, [r4, #0x54]          ; 02241724 540094e5
	ldr      r6, [r1, #8]             ; 02241728 086091e5
	bl       CanvasClear              ; 0224172C e71ef9eb
	mov      r0, #0                   ; 02241730 0000a0e3
	str      r0, [sp, #0x14]          ; 02241734 14008de5
	ldr      r7, [r4, #0x54]          ; 02241738 547094e5
	mvn      r5, #0                   ; 0224173C 0050e0e3
	ldr      r0, [sp, #0x20]          ; 02241740 20009de5
	str      r5, [sp]                 ; 02241744 00508de5
	ldr      r1, [r0, #4]             ; 02241748 041090e5
	mov      r0, r7                   ; 0224174C 0700a0e1
	add      r2, r1, #4               ; 02241750 042081e2
	ldr      r1, [sp, #0x14]          ; 02241754 14109de5
	str      r2, [sp, #4]             ; 02241758 04208de5
	mov      r2, r1                   ; 0224175C 0120a0e1
	mov      r3, r1                   ; 02241760 0130a0e1
	bl       CanvasDrawText           ; 02241764 c41ef9eb
	mov      r0, r7                   ; 02241768 0700a0e1
	bl       CanvasUpload             ; 0224176C cc1ef9eb
	ldr      r0, [sp, #0x20]          ; 02241770 20009de5
	ldr      r2, [sp, #0x14]          ; 02241774 14209de5
	ldr      r3, [r0, #4]             ; 02241778 043090e5
	mov      r1, #0xc                 ; 0224177C 0c10a0e3
.loc_02241780:
	mla      r0, r2, r1, r3           ; 02241780 923120e0
	ldrsh    r0, [r0, #0x5a]          ; 02241784 fa05d0e1
	add      r2, r2, #1               ; 02241788 012082e2
	cmp      r0, r5                   ; 0224178C 050050e1
	ldrne    r0, [sp, #0x14]          ; 02241790 14009d15
	addne    r0, r0, #1               ; 02241794 01008012
	strne    r0, [sp, #0x14]          ; 02241798 14008d15
	cmp      r2, #6                   ; 0224179C 060052e3
	blt      .loc_02241780            ; 022417A0 f6ffffba
	mov      sl, #0                   ; 022417A4 00a0a0e3
	str      sl, [sp, #0x18]          ; 022417A8 18a08de5
.loc_022417AC:
	mov      r0, #0xa0                ; 022417AC a000a0e3
	mul      sb, sl, r0               ; 022417B0 9a0009e0
	ldr      r0, [r4, #0x58]          ; 022417B4 580094e5
	add      r0, r0, sb               ; 022417B8 090080e0
	bl       CanvasClear              ; 022417BC c31ef9eb
	lsl      r0, sl, #1               ; 022417C0 8a00a0e1
	add      r1, r0, #1               ; 022417C4 011080e2
	mov      r0, #0x50                ; 022417C8 5000a0e3
	mul      r8, r1, r0               ; 022417CC 910008e0
	ldr      r0, [r4, #0x58]          ; 022417D0 580094e5
	add      r0, r0, r8               ; 022417D4 080080e0
	bl       CanvasClear              ; 022417D8 bc1ef9eb
	ldr      r0, [sp, #0x20]          ; 022417DC 20009de5
	mov      r5, #0                   ; 022417E0 0050a0e3
	ldr      r0, [r0, #4]             ; 022417E4 040090e5
	add      r1, r0, sl, lsl #3       ; 022417E8 8a1180e0
	ldr      r0, [r1, #0x1c]          ; 022417EC 1c0091e5
	ldr      r2, [r1, #0x18]          ; 022417F0 182091e5
	cmp      r0, #0                   ; 022417F4 000050e3
	cmpeq    r2, #0                   ; 022417F8 00005203
	beq      .loc_022419B0            ; 022417FC 6b00000a
	mov      r1, #0x1c                ; 02241800 1c10a0e3
.loc_02241804:
	mla      r3, r5, r1, r6           ; 02241804 956123e0
	ldr      r7, [r3, #8]             ; 02241808 087093e5
	ldm      r7, {ip, lr}             ; 0224180C 005097e8
	cmp      lr, r0                   ; 02241810 00005ee1
	cmpeq    ip, r2                   ; 02241814 02005c01
	bne      .loc_022419A0            ; 02241818 6000001a
	ldrsh    r0, [r7, #0xc]           ; 0224181C fc00d7e1
	bl       SpeciesGetInfo           ; 02241820 ecabf9eb
	mov      r1, #0                   ; 02241824 0010a0e3
	str      r1, [sp]                 ; 02241828 00108de5
	ldrsb    r1, [r7, #0x3c]          ; 0224182C dc13d7e1
	add      fp, r7, #0xe             ; 02241830 0eb087e2
	mov      r7, #2                   ; 02241834 0270a0e3
	str      r0, [sp, #0x1c]          ; 02241838 1c008de5
	mov      r0, #0                   ; 0224183C 0000a0e3
	asr      r2, r1, #0x1f            ; 02241840 c12fa0e1
	mov      r3, r7                   ; 02241844 0730a0e1
	bl       Sub_020A5168             ; 02241848 468ef9eb
	mov      r0, #0                   ; 0224184C 0000a0e3
	bl       MsgNameSlotPtr           ; 02241850 538ef9eb
	ldr      r5, [r4, #0x58]          ; 02241854 585094e5
	sub      r1, r7, #3               ; 02241858 031047e2
	str      r1, [sp]                 ; 0224185C 00108de5
	mov      r1, #0                   ; 02241860 0010a0e3
	str      r0, [sp, #4]             ; 02241864 04008de5
	add      r0, r5, r8               ; 02241868 080085e0
	mov      r2, r1                   ; 0224186C 0120a0e1
	mov      r3, r1                   ; 02241870 0130a0e1
	bl       CanvasDrawText           ; 02241874 801ef9eb
	add      r0, r5, r8               ; 02241878 080085e0
	bl       CanvasUpload             ; 0224187C 881ef9eb
	add      r0, r4, sl, lsl #2       ; 02241880 0a0184e0
	ldr      r0, [r0, #8]             ; 02241884 080090e5
	sub      r1, r7, #3               ; 02241888 031047e2
	cmp      r0, r1                   ; 0224188C 010050e1
	beq      .loc_02241898            ; 02241890 0000000a
	bl       ObjDestroy               ; 02241894 420df9eb
.loc_02241898:
	mov      r0, #0x1c                ; 02241898 1c00a0e3
	mul      r5, sl, r0               ; 0224189C 9a0005e0
	; ptr 0x02260C64
	ldr      r0, [pc, #0x310]         ; 022418A0 10039fe5
	; ptr 0x02260D64
	ldr      r1, [pc, #0x310]         ; 022418A4 10139fe5
	ldr      r0, [r0, #0x138]         ; 022418A8 380190e5
	ldrsh    r7, [r1, #0x2a]          ; 022418AC fa72d1e1
	ldrsh    r2, [r0, r5]             ; 022418B0 f52090e1
	add      r0, r0, r5               ; 022418B4 050080e0
	mov      r3, #0                   ; 022418B8 0030a0e3
	add      r2, r7, r2               ; 022418BC 022087e0
	lsl      r2, r2, #3               ; 022418C0 8221a0e1
	sub      r2, r2, #0x10            ; 022418C4 102042e2
	str      r2, [sp]                 ; 022418C8 00208de5
	ldrsh    r2, [r1, #0x2c]          ; 022418CC fc22d1e1
	ldrsh    r1, [r0, #2]             ; 022418D0 f210d0e1
	mov      r7, #1                   ; 022418D4 0170a0e3
	mov      r0, #0x37                ; 022418D8 3700a0e3
	add      r1, r2, r1               ; 022418DC 011082e0
	lsl      r1, r1, #3               ; 022418E0 8111a0e1
	add      r1, r1, #0x10            ; 022418E4 101081e2
	str      r1, [sp, #4]             ; 022418E8 04108de5
	ldr      r1, [sp, #0x1c]          ; 022418EC 1c109de5
	ldr      r2, [r1]                 ; 022418F0 002091e5
	mov      r1, r7                   ; 022418F4 0710a0e1
	ldrsb    r8, [r2, #3]             ; 022418F8 d380d2e1
	mov      r2, r7                   ; 022418FC 0720a0e1
	str      r8, [sp, #8]             ; 02241900 08808de5
	str      r3, [sp, #0xc]           ; 02241904 0c308de5
	str      r3, [sp, #0x10]          ; 02241908 10308de5
	bl       Sub_022482B0             ; 0224190C 671a00eb
	add      r1, r4, sl, lsl #2       ; 02241910 0a1184e0
	str      r0, [r1, #8]             ; 02241914 080081e5
	ldr      r0, [r1, #0x2c]          ; 02241918 2c0091e5
	sub      r1, r7, #2               ; 0224191C 021047e2
	cmp      r0, r1                   ; 02241920 010050e1
	beq      .loc_0224192C            ; 02241924 0000000a
	bl       ObjDestroy               ; 02241928 1d0df9eb
.loc_0224192C:
	; ptr 0x02260C64
	ldr      r0, [pc, #0x284]         ; 0224192C 84029fe5
	; ptr 0x02260D64
	ldr      r7, [pc, #0x284]         ; 02241930 84729fe5
	ldr      r0, [r0, #0x138]         ; 02241934 380190e5
	ldrsh    r8, [r7, #0x2a]          ; 02241938 fa82d7e1
	add      r2, r0, r5               ; 0224193C 052080e0
	ldrsh    r5, [r2, #0xe]           ; 02241940 fe50d2e1
	mov      r1, #1                   ; 02241944 0110a0e3
	mov      r3, #0                   ; 02241948 0030a0e3
	add      r5, r8, r5               ; 0224194C 055088e0
	lsl      r5, r5, #3               ; 02241950 8551a0e1
	sub      r5, r5, #0x17            ; 02241954 175045e2
	str      r5, [sp]                 ; 02241958 00508de5
	ldrsh    r5, [r2, #0x10]          ; 0224195C f051d2e1
	ldrsh    r7, [r7, #0x2c]          ; 02241960 fc72d7e1
	mov      r0, #0x2d                ; 02241964 2d00a0e3
	mov      r2, r1                   ; 02241968 0120a0e1
	add      r5, r7, r5               ; 0224196C 055087e0
	lsl      r5, r5, #3               ; 02241970 8551a0e1
	add      r5, r5, #0xd             ; 02241974 0d5085e2
	stmib    sp, {r5, sl}             ; 02241978 20048de9
	str      r3, [sp, #0xc]           ; 0224197C 0c308de5
	str      r3, [sp, #0x10]          ; 02241980 10308de5
	bl       Sub_022482B0             ; 02241984 491a00eb
	add      r1, r4, sl, lsl #2       ; 02241988 0a1184e0
	str      r0, [r1, #0x2c]          ; 0224198C 2c0081e5
	ldr      r0, [sp, #0x18]          ; 02241990 18009de5
	add      r0, r0, #1               ; 02241994 010080e2
	str      r0, [sp, #0x18]          ; 02241998 18008de5
	b        .loc_02241A00            ; 0224199C 170000ea
.loc_022419A0:
	add      r5, r5, #1               ; 022419A0 015085e2
	cmp      r5, #8                   ; 022419A4 080055e3
	blt      .loc_02241804            ; 022419A8 95ffffba
	b        .loc_02241A00            ; 022419AC 130000ea
.loc_022419B0:
	add      r0, r4, sl, lsl #2       ; 022419B0 0a0184e0
	ldr      r0, [r0, #8]             ; 022419B4 080090e5
	sub      r1, r5, #1               ; 022419B8 011045e2
	cmp      r0, r1                   ; 022419BC 010050e1
	beq      .loc_022419D4            ; 022419C0 0300000a
	bl       ObjDestroy               ; 022419C4 f60cf9eb
	sub      r1, r5, #1               ; 022419C8 011045e2
	add      r0, r4, sl, lsl #2       ; 022419CC 0a0184e0
	str      r1, [r0, #8]             ; 022419D0 081080e5
.loc_022419D4:
	add      r0, r4, sl, lsl #2       ; 022419D4 0a0184e0
	ldr      r0, [r0, #0x2c]          ; 022419D8 2c0090e5
	mvn      r5, #0                   ; 022419DC 0050e0e3
	cmp      r0, r5                   ; 022419E0 050050e1
	beq      .loc_022419F4            ; 022419E4 0200000a
	bl       ObjDestroy               ; 022419E8 ed0cf9eb
	add      r0, r4, sl, lsl #2       ; 022419EC 0a0184e0
	str      r5, [r0, #0x2c]          ; 022419F0 2c5080e5
.loc_022419F4:
	mov      r0, #0x3c                ; 022419F4 3c00a0e3
	bl       MsgGetStringBank7        ; 022419F8 9d12fbeb
	mov      fp, r0                   ; 022419FC 00b0a0e1
.loc_02241A00:
	ldr      r7, [r4, #0x58]          ; 02241A00 587094e5
	mov      r1, #0                   ; 02241A04 0010a0e3
	mvn      r5, #0                   ; 02241A08 0050e0e3
	mov      r2, r1                   ; 02241A0C 0120a0e1
	mov      r3, r1                   ; 02241A10 0130a0e1
	add      r0, r7, sb               ; 02241A14 090087e0
	stm      sp, {r5, fp}             ; 02241A18 20088de8
	bl       CanvasDrawText           ; 02241A1C 161ef9eb
	add      r0, r7, sb               ; 02241A20 090087e0
	bl       CanvasUpload             ; 02241A24 1e1ef9eb
	add      sl, sl, #1               ; 02241A28 01a08ae2
	cmp      sl, #8                   ; 02241A2C 08005ae3
	blt      .loc_022417AC            ; 02241A30 5dffffba
	ldr      r0, [r4, #0x50]          ; 02241A34 500094e5
	mov      sl, #0                   ; 02241A38 00a0a0e3
	cmp      r0, r5                   ; 02241A3C 050050e1
	beq      .loc_02241A48            ; 02241A40 0000000a
	bl       ObjDestroy               ; 02241A44 d60cf9eb
.loc_02241A48:
	; ptr 0x02260C64
	ldr      r0, [pc, #0x168]         ; 02241A48 68019fe5
	; ptr 0x02260C9C
	ldr      r5, [pc, #0x16c]         ; 02241A4C 6c519fe5
	ldrsh    r1, [r0, #0x62]          ; 02241A50 f216d0e1
	mov      fp, #1                   ; 02241A54 01b0a0e3
	mov      r2, sl                   ; 02241A58 0a20a0e1
	lsl      r1, r1, #3               ; 02241A5C 8111a0e1
	str      r1, [sp]                 ; 02241A60 00108de5
	ldrsh    r0, [r0, #0x64]          ; 02241A64 f406d0e1
	mov      r1, fp                   ; 02241A68 0b10a0e1
	mov      r3, sl                   ; 02241A6C 0a30a0e1
	lsl      r0, r0, #3               ; 02241A70 8001a0e1
	stmib    sp, {r0, sl}             ; 02241A74 01048de9
	str      sl, [sp, #0xc]           ; 02241A78 0ca08de5
	ldr      r0, [sp, #0x20]          ; 02241A7C 20009de5
	str      sl, [sp, #0x10]          ; 02241A80 10a08de5
	ldr      r0, [r0, #4]             ; 02241A84 040090e5
	ldrsb    r0, [r0, #0xa0]          ; 02241A88 d00ad0e1
	lsl      r0, r0, #1               ; 02241A8C 8000a0e1
	ldrsh    r0, [r5, r0]             ; 02241A90 f00095e1
	bl       Sub_022482B0             ; 02241A94 051a00eb
	str      r0, [r4, #0x50]          ; 02241A98 500084e5
	ldr      r1, [sp, #0x18]          ; 02241A9C 18109de5
	mov      r0, sl                   ; 02241AA0 0a00a0e1
	mov      r2, r1                   ; 02241AA4 0120a0e1
	mov      r3, fp                   ; 02241AA8 0b30a0e1
	asr      r2, r2, #0x1f            ; 02241AAC c22fa0e1
	str      sl, [sp]                 ; 02241AB0 00a08de5
	bl       Sub_020A5168             ; 02241AB4 ab8df9eb
	mov      r0, fp                   ; 02241AB8 0b00a0e1
	mov      r2, sl                   ; 02241ABC 0a20a0e1
	mov      r1, #8                   ; 02241AC0 0810a0e3
	mov      r3, fp                   ; 02241AC4 0b30a0e1
	str      sl, [sp]                 ; 02241AC8 00a08de5
	bl       Sub_020A5168             ; 02241ACC a58df9eb
	ldr      sb, [pc, #0xec]          ; 02241AD0 ec909fe5
	mov      r0, sb                   ; 02241AD4 0900a0e1
	bl       Format_021064D8          ; 02241AD8 7e12fbeb
	add      r8, sp, #0x24            ; 02241ADC 24808de2
	mov      r7, #6                   ; 02241AE0 0670a0e3
	mov      r1, r8                   ; 02241AE4 0810a0e1
	mov      r2, r7                   ; 02241AE8 0720a0e1
	bl       MsgExpandEscapes         ; 02241AEC 938bf9eb
	ldr      r0, [r4, #0x5c]          ; 02241AF0 5c0094e5
	add      r0, r0, #0x50            ; 02241AF4 500080e2
	bl       CanvasClear              ; 02241AF8 f41df9eb
	ldr      r6, [r4, #0x5c]          ; 02241AFC 5c6094e5
	sub      r5, r7, #7               ; 02241B00 075047e2
	add      r0, r6, #0x50            ; 02241B04 500086e2
	mov      r1, sl                   ; 02241B08 0a10a0e1
	mov      r2, sl                   ; 02241B0C 0a20a0e1
	mov      r3, sl                   ; 02241B10 0a30a0e1
	stm      sp, {r5, r8}             ; 02241B14 20018de8
	bl       CanvasDrawText           ; 02241B18 d71df9eb
	add      r0, r6, #0x50            ; 02241B1C 500086e2
	bl       CanvasUpload             ; 02241B20 df1df9eb
	ldr      r1, [sp, #0x14]          ; 02241B24 14109de5
	mov      r0, sl                   ; 02241B28 0a00a0e1
	asr      r2, r1, #0x1f            ; 02241B2C c12fa0e1
	mov      r3, fp                   ; 02241B30 0b30a0e1
	str      sl, [sp]                 ; 02241B34 00a08de5
	bl       Sub_020A5168             ; 02241B38 8a8df9eb
	mov      r0, fp                   ; 02241B3C 0b00a0e1
	mov      r1, r7                   ; 02241B40 0710a0e1
	mov      r2, sl                   ; 02241B44 0a20a0e1
	mov      r3, fp                   ; 02241B48 0b30a0e1
	str      sl, [sp]                 ; 02241B4C 00a08de5
	bl       Sub_020A5168             ; 02241B50 848df9eb
	add      r0, sb, #1               ; 02241B54 010089e2
	bl       Format_021064D8          ; 02241B58 5e12fbeb
	mov      r2, r7                   ; 02241B5C 0720a0e1
	mov      r1, r8                   ; 02241B60 0810a0e1
	bl       MsgExpandEscapes         ; 02241B64 758bf9eb
	ldr      r0, [r4, #0x5c]          ; 02241B68 5c0094e5
	add      r0, r0, #0xf0            ; 02241B6C f00080e2
	bl       CanvasClear              ; 02241B70 d61df9eb
	ldr      r4, [r4, #0x5c]          ; 02241B74 5c4094e5
	mov      r1, sl                   ; 02241B78 0a10a0e1
	add      r0, r4, #0xf0            ; 02241B7C f00084e2
	mov      r2, sl                   ; 02241B80 0a20a0e1
	mov      r3, sl                   ; 02241B84 0a30a0e1
	stm      sp, {r5, r8}             ; 02241B88 20018de8
	bl       CanvasDrawText           ; 02241B8C ba1df9eb
	add      r0, r4, #0xf0            ; 02241B90 f00084e2
	bl       CanvasUpload             ; 02241B94 c21df9eb
	mov      r0, fp                   ; 02241B98 0b00a0e1
	add      sp, sp, #0x44            ; 02241B9C 44d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02241BA0 f08fbde8
	.word    0x02260D00          ; 02241BA4
	.word    0x02260D8C          ; 02241BA8
	.word    0x02260D64          ; 02241BAC
	.word    0x02260CC4          ; 02241BB0
	.word    0x00001059          ; 02241BB4
	.word    0x02260C64          ; 02241BB8
	.word    0x02260D64          ; 02241BBC
	.word    0x02260C9C          ; 02241BC0
	.word    0x00001082          ; 02241BC4


Sub_02241BC8::
; Contains a loop
; arm at 0x02241BC8, 0x1C0 bytes
; calls: Thunk_02240CA8, Memcpy_0224372C, Sub_022434F8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02241BC8 f8402de9
	mov      r6, #0                   ; 02241BCC 0060a0e3
	bl       Thunk_02240CA8           ; 02241BD0 34fcffeb
	add      r4, r0, #0x58            ; 02241BD4 584080e2
	ldr      r0, [r4, #0x50]          ; 02241BD8 500094e5
	mvn      r5, #0                   ; 02241BDC 0050e0e3
	cmp      r0, r5                   ; 02241BE0 050050e1
	beq      .loc_02241BF0            ; 02241BE4 0100000a
	bl       ObjDestroy               ; 02241BE8 6d0cf9eb
	str      r5, [r4, #0x50]          ; 02241BEC 505084e5
.loc_02241BF0:
	mov      r5, #0                   ; 02241BF0 0050a0e3
	mvn      r7, #0                   ; 02241BF4 0070e0e3
.loc_02241BF8:
	add      r0, r4, r5, lsl #2       ; 02241BF8 050184e0
	ldr      r0, [r0, #8]             ; 02241BFC 080090e5
	cmp      r0, r7                   ; 02241C00 070050e1
	beq      .loc_02241C14            ; 02241C04 0200000a
	bl       ObjDestroy               ; 02241C08 650cf9eb
	add      r0, r4, r5, lsl #2       ; 02241C0C 050184e0
	str      r7, [r0, #8]             ; 02241C10 087080e5
.loc_02241C14:
	add      r0, r4, r5, lsl #2       ; 02241C14 050184e0
	ldr      r0, [r0, #0x2c]          ; 02241C18 2c0090e5
	cmp      r0, r7                   ; 02241C1C 070050e1
	beq      .loc_02241C30            ; 02241C20 0200000a
	bl       ObjDestroy               ; 02241C24 5e0cf9eb
	add      r0, r4, r5, lsl #2       ; 02241C28 050184e0
	str      r7, [r0, #0x2c]          ; 02241C2C 2c7080e5
.loc_02241C30:
	add      r5, r5, #1               ; 02241C30 015085e2
	cmp      r5, #9                   ; 02241C34 090055e3
	blt      .loc_02241BF8            ; 02241C38 eeffffba
	; ptr 0x02260D00
	ldr      r5, [pc, #0x130]         ; 02241C3C 30519fe5
	ldr      r0, [r4, #0x54]          ; 02241C40 540094e5
	mov      r1, r5                   ; 02241C44 0510a0e1
	bl       Memcpy_0224372C          ; 02241C48 b70600eb
	mov      r0, r5                   ; 02241C4C 0500a0e1
	mov      r1, #1                   ; 02241C50 0110a0e3
	mov      r2, #0                   ; 02241C54 0020a0e3
	bl       Sub_022434F8             ; 02241C58 260600eb
	ldr      r5, [r4, #0x54]          ; 02241C5C 545094e5
	cmp      r5, #0                   ; 02241C60 000055e3
	beq      .loc_02241C6C            ; 02241C64 0000000a
	bl       AllocCountDec            ; 02241C68 30e1f8eb
.loc_02241C6C:
	ldr      r0, [pc, #0x104]         ; 02241C6C 04019fe5
	mov      r1, r5                   ; 02241C70 0510a0e1
	ldr      r0, [r0]                 ; 02241C74 000090e5
	bl       HeapFree                 ; 02241C78 9f9af7eb
	; ptr 0x02260D8C
	ldr      r5, [pc, #0xf8]          ; 02241C7C f8509fe5
	ldr      r0, [r4, #0x58]          ; 02241C80 580094e5
	mov      r1, r5                   ; 02241C84 0510a0e1
	bl       Memcpy_0224372C          ; 02241C88 a70600eb
	mov      r0, r5                   ; 02241C8C 0500a0e1
	mov      r1, #1                   ; 02241C90 0110a0e3
	mov      r2, #0                   ; 02241C94 0020a0e3
	bl       Sub_022434F8             ; 02241C98 160600eb
	ldr      r5, [r4, #0x58]          ; 02241C9C 585094e5
	cmp      r5, #0                   ; 02241CA0 000055e3
	beq      .loc_02241CAC            ; 02241CA4 0000000a
	bl       AllocCountDec            ; 02241CA8 20e1f8eb
.loc_02241CAC:
	ldr      r0, [pc, #0xc4]          ; 02241CAC c4009fe5
	mov      r1, r5                   ; 02241CB0 0510a0e1
	ldr      r0, [r0]                 ; 02241CB4 000090e5
	bl       HeapFree                 ; 02241CB8 8f9af7eb
	; ptr 0x02260D64
	ldr      r5, [pc, #0xbc]          ; 02241CBC bc509fe5
	ldr      r0, [r4, #0x5c]          ; 02241CC0 5c0094e5
	mov      r1, r5                   ; 02241CC4 0510a0e1
	bl       Memcpy_0224372C          ; 02241CC8 970600eb
	mov      r0, r5                   ; 02241CCC 0500a0e1
	mov      r1, #1                   ; 02241CD0 0110a0e3
	mov      r2, #0                   ; 02241CD4 0020a0e3
	bl       Sub_022434F8             ; 02241CD8 060600eb
	ldr      r5, [r4, #0x5c]          ; 02241CDC 5c5094e5
	cmp      r5, #0                   ; 02241CE0 000055e3
	beq      .loc_02241CEC            ; 02241CE4 0000000a
	bl       AllocCountDec            ; 02241CE8 10e1f8eb
.loc_02241CEC:
	ldr      r0, [pc, #0x84]          ; 02241CEC 84009fe5
	mov      r1, r5                   ; 02241CF0 0510a0e1
	ldr      r0, [r0]                 ; 02241CF4 000090e5
	bl       HeapFree                 ; 02241CF8 7f9af7eb
	mov      r5, #1                   ; 02241CFC 0150a0e3
	; ptr 0x02260D00
	ldr      r0, [pc, #0x6c]          ; 02241D00 6c009fe5
	mov      r1, r5                   ; 02241D04 0510a0e1
	mov      r2, r6                   ; 02241D08 0620a0e1
	bl       Sub_022434F8             ; 02241D0C f90500eb
	; ptr 0x02260D8C
	ldr      r0, [pc, #0x64]          ; 02241D10 64009fe5
	mov      r1, r5                   ; 02241D14 0510a0e1
	mov      r2, r6                   ; 02241D18 0620a0e1
	bl       Sub_022434F8             ; 02241D1C f50500eb
	; ptr 0x02260D64
	ldr      r0, [pc, #0x58]          ; 02241D20 58009fe5
	mov      r1, r5                   ; 02241D24 0510a0e1
	mov      r2, r6                   ; 02241D28 0620a0e1
	bl       Sub_022434F8             ; 02241D2C f10500eb
	; ptr 0x02260CC4
	ldr      r0, [pc, #0x4c]          ; 02241D30 4c009fe5
	mov      r1, r5                   ; 02241D34 0510a0e1
	mov      r2, r6                   ; 02241D38 0620a0e1
	bl       Sub_022434F8             ; 02241D3C ed0500eb
	mov      r0, r6                   ; 02241D40 0600a0e1
	bl       ResourceRefRelease       ; 02241D44 161cf9eb
	mov      r0, #3                   ; 02241D48 0300a0e3
	bl       ResourceRefRelease       ; 02241D4C 141cf9eb
	mov      r0, #0x42                ; 02241D50 4200a0e3
	bl       ImageFree                ; 02241D54 fb18f9eb
	ldrh     r1, [r4, #0x60]          ; 02241D58 b016d4e1
	mov      r0, r5                   ; 02241D5C 0500a0e1
	bl       Sub_02080ED8             ; 02241D60 5cfcf8eb
	ldrh     r1, [r4, #0x62]          ; 02241D64 b216d4e1
	mov      r0, r6                   ; 02241D68 0600a0e1
	bl       Sub_02080ED8             ; 02241D6C 59fcf8eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02241D70 f880bde8
	.word    0x02260D00          ; 02241D74
	.word    0x02173614          ; 02241D78
	.word    0x02260D8C          ; 02241D7C
	.word    0x02260D64          ; 02241D80
	.word    0x02260CC4          ; 02241D84


Sub_02241D88::
; Contains a loop
; arm at 0x02241D88, 0xC4 bytes
; calls: Thunk_02240CA8, Sub_02243620
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02241D88 f0412de9
	bl       Thunk_02240CA8           ; 02241D8C c5fbffeb
	mov      r8, r0                   ; 02241D90 0080a0e1
	mov      r7, #1                   ; 02241D94 0170a0e3
	mov      r0, r7                   ; 02241D98 0700a0e1
	add      r4, r8, #0x58            ; 02241D9C 584088e2
	bl       Sub_02080EAC             ; 02241DA0 41fcf8eb
	mov      r5, #0                   ; 02241DA4 0050a0e3
	strh     r0, [r4, #0x34]          ; 02241DA8 b403c4e1
	mov      r0, r5                   ; 02241DAC 0500a0e1
	bl       Sub_02080EAC             ; 02241DB0 3dfcf8eb
	strh     r0, [r4, #0x36]          ; 02241DB4 b603c4e1
	mov      r0, r5                   ; 02241DB8 0500a0e1
	mov      r1, r7                   ; 02241DBC 0710a0e1
	bl       Sub_02080E48             ; 02241DC0 20fcf8eb
	mov      r0, r7                   ; 02241DC4 0700a0e1
	mov      r1, r7                   ; 02241DC8 0710a0e1
	bl       Sub_02080E48             ; 02241DCC 1dfcf8eb
	mov      r0, r5                   ; 02241DD0 0500a0e1
	bl       ResourceRefAcquire       ; 02241DD4 d41bf9eb
	mov      r6, #0x42                ; 02241DD8 4260a0e3
	mov      r0, r6                   ; 02241DDC 0600a0e1
	bl       ImageLoad                ; 02241DE0 d018f9eb
	mov      r0, r6                   ; 02241DE4 0600a0e1
	bl       Sub_02088154             ; 02241DE8 d918f9eb
	add      r0, r0, #1               ; 02241DEC 010080e2
	lsl      r0, r0, #0x10            ; 02241DF0 0008a0e1
	lsr      r1, r0, #0x10            ; 02241DF4 2018a0e1
	mov      r0, r7                   ; 02241DF8 0700a0e1
	bl       Sub_02080E48             ; 02241DFC 11fcf8eb
	strh     r0, [r4, #0x38]          ; 02241E00 b803c4e1
	; ptr 0x02260DA0
	ldr      r0, [pc, #0x38]          ; 02241E04 38009fe5
	str      r5, [r8, #0x58]          ; 02241E08 585088e5
	mov      r1, r5                   ; 02241E0C 0510a0e1
	bl       Sub_02243620             ; 02241E10 020600eb
	str      r0, [r4, #4]             ; 02241E14 040084e5
	; ptr 0x02260D50
	ldr      r0, [pc, #0x28]          ; 02241E18 28009fe5
	mov      r1, r5                   ; 02241E1C 0510a0e1
	bl       Sub_02243620             ; 02241E20 fe0500eb
	str      r0, [r4, #0xc]           ; 02241E24 0c0084e5
	mvn      r1, #0                   ; 02241E28 0010e0e3
.loc_02241E2C:
	add      r0, r4, r5, lsl #2       ; 02241E2C 050184e0
	add      r5, r5, #1               ; 02241E30 015085e2
	str      r1, [r0, #0x10]          ; 02241E34 101080e5
	cmp      r5, #9                   ; 02241E38 090055e3
	blt      .loc_02241E2C            ; 02241E3C faffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 02241E40 f081bde8
	.word    0x02260DA0          ; 02241E44
	.word    0x02260D50          ; 02241E48


Sub_02241E4C::
; Uses multiply instructions
; Contains a loop
; arm at 0x02241E4C, 0x2BC bytes
; calls: Thunk_02240CA8, Sub_022435C4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02241E4C f84f2de9
	sub      sp, sp, #0x70            ; 02241E50 70d04de2
	bl       Thunk_02240CA8           ; 02241E54 93fbffeb
	ldr      r7, [r0, #0x4c]          ; 02241E58 4c7090e5
	str      r0, [sp, #8]             ; 02241E5C 08008de5
	ldrsh    r1, [r7, #4]             ; 02241E60 f410d7e1
	add      r6, r0, #0x58            ; 02241E64 586080e2
	ldrsh    r0, [r7]                 ; 02241E68 f000d7e1
	lsl      r1, r1, #0x18            ; 02241E6C 011ca0e1
	asr      r1, r1, #0x18            ; 02241E70 411ca0e1
	bl       Sub_020AEC08             ; 02241E74 63b3f9eb
	sub      r0, r0, #1               ; 02241E78 010040e2
	lsl      r0, r0, #0x10            ; 02241E7C 0008a0e1
	asr      r8, r0, #0x10            ; 02241E80 4088a0e1
	cmp      r8, #9                   ; 02241E84 090058e3
	movgt    r8, #9                   ; 02241E88 0980a0c3
	bgt      .loc_02241E98            ; 02241E8C 010000ca
	cmp      r8, #0                   ; 02241E90 000058e3
	movlt    r8, #0                   ; 02241E94 0080a0b3
.loc_02241E98:
	ldr      r0, [r6]                 ; 02241E98 000096e5
	tst      r0, #1                   ; 02241E9C 010010e3
	bne      .loc_02241FBC            ; 02241EA0 4500001a
	ldrh     r2, [r6, #0x38]          ; 02241EA4 b823d6e1
	mov      r5, #1                   ; 02241EA8 0150a0e3
	mov      r4, #0xb                 ; 02241EAC 0b40a0e3
	; ptr 0x02260DA0
	ldr      r0, [pc, #0x23c]         ; 02241EB0 3c029fe5
	mov      r1, r5                   ; 02241EB4 0510a0e1
	mov      r3, r4                   ; 02241EB8 0430a0e1
	bl       Sub_022435C4             ; 02241EBC c00500eb
	ldrh     r2, [r6, #0x38]          ; 02241EC0 b823d6e1
	; ptr 0x02260D50
	ldr      r0, [pc, #0x22c]         ; 02241EC4 2c029fe5
	mov      r1, r5                   ; 02241EC8 0510a0e1
	mov      r3, r4                   ; 02241ECC 0430a0e1
	bl       Sub_022435C4             ; 02241ED0 bb0500eb
	mov      r5, #0                   ; 02241ED4 0050a0e3
	; ptr 0x02260C64
	ldr      sb, [pc, #0x21c]         ; 02241ED8 1c929fe5
	mov      r4, r5                   ; 02241EDC 0540a0e1
	mov      sl, #1                   ; 02241EE0 01a0a0e3
.loc_02241EE4:
	mov      r0, #0xe                 ; 02241EE4 0e00a0e3
	mul      r1, r5, r0               ; 02241EE8 950001e0
	ldr      r0, [pc, #0x20c]         ; 02241EEC 0c029fe5
	strb     r4, [sp, #0x24]          ; 02241EF0 2440cde5
	strb     r4, [sp, #0x25]          ; 02241EF4 2540cde5
	str      r0, [sp, #0xc]           ; 02241EF8 0c008de5
	ldr      r0, [sb, #0xfc]          ; 02241EFC fc0099e5
	ldrsh    fp, [sb, #0xee]          ; 02241F00 febed9e1
	ldrsh    r3, [r0, r1]             ; 02241F04 f13090e1
	add      r2, r0, r1               ; 02241F08 012080e0
	mov      r0, #0x37                ; 02241F0C 3700a0e3
	add      r3, fp, r3               ; 02241F10 03308be0
	lsl      r3, r3, #3               ; 02241F14 8331a0e1
	sub      r3, r3, #0x10            ; 02241F18 103043e2
	str      r3, [sp, #0x10]          ; 02241F1C 10308de5
	ldrsh    fp, [r2, #2]             ; 02241F20 f2b0d2e1
	ldrsh    ip, [sb, #0xf0]          ; 02241F24 f0cfd9e1
	mov      r1, sl                   ; 02241F28 0a10a0e1
	mov      r2, sl                   ; 02241F2C 0a20a0e1
	add      fp, ip, fp               ; 02241F30 0bb08ce0
	lsl      fp, fp, #3               ; 02241F34 8bb1a0e1
	add      fp, fp, #0x10            ; 02241F38 10b08be2
	str      fp, [sp, #0x14]          ; 02241F3C 14b08de5
	mov      r3, r4                   ; 02241F40 0430a0e1
	str      r5, [sp, #0x1c]          ; 02241F44 1c508de5
	add      fp, sp, #0xc             ; 02241F48 0cb08de2
	str      fp, [sp]                 ; 02241F4C 00b08de5
	bl       ObjCreate                ; 02241F50 950af9eb
	add      r1, r6, r5, lsl #2       ; 02241F54 051186e0
	add      r5, r5, #1               ; 02241F58 015085e2
	str      r0, [r1, #0x10]          ; 02241F5C 100081e5
	cmp      r5, #9                   ; 02241F60 090055e3
	blt      .loc_02241EE4            ; 02241F64 deffffba
	ldr      r0, [r6, #4]             ; 02241F68 040096e5
	bl       CanvasClear              ; 02241F6C d71cf9eb
	ldr      r0, [sp, #8]             ; 02241F70 08009de5
	mov      r5, #0xbe                ; 02241F74 be50a0e3
	ldrsh    r0, [r0, #0x50]          ; 02241F78 f005d0e1
	mov      r1, r5                   ; 02241F7C 0510a0e1
	bl       MsgGetString             ; 02241F80 398ef9eb
	sub      r2, r5, #0xbf            ; 02241F84 bf2045e2
	ldr      r5, [r6, #4]             ; 02241F88 045096e5
	mov      r1, r4                   ; 02241F8C 0410a0e1
	str      r2, [sp]                 ; 02241F90 00208de5
	str      r0, [sp, #4]             ; 02241F94 04008de5
	mov      r0, r5                   ; 02241F98 0500a0e1
	mov      r2, r4                   ; 02241F9C 0420a0e1
	mov      r3, r4                   ; 02241FA0 0430a0e1
	bl       CanvasDrawText           ; 02241FA4 b41cf9eb
	mov      r0, r5                   ; 02241FA8 0500a0e1
	bl       CanvasUpload             ; 02241FAC bc1cf9eb
	ldr      r0, [r6]                 ; 02241FB0 000096e5
	orr      r0, r0, #1               ; 02241FB4 010080e3
	str      r0, [r6]                 ; 02241FB8 000086e5
.loc_02241FBC:
	cmp      r8, #9                   ; 02241FBC 090058e3
	bne      .loc_02241FE8            ; 02241FC0 0800001a
	ldr      r0, [sp, #8]             ; 02241FC4 08009de5
	mov      r1, #0xbf                ; 02241FC8 bf10a0e3
	ldrsh    r0, [r0, #0x50]          ; 02241FCC f005d0e1
	bl       MsgGetString             ; 02241FD0 258ef9eb
	add      r4, sp, #0x30            ; 02241FD4 30408de2
	mov      r2, #0x20                ; 02241FD8 2020a0e3
	mov      r1, r4                   ; 02241FDC 0410a0e1
	bl       MsgExpandEscapes         ; 02241FE0 568af9eb
	b        .loc_02242010            ; 02241FE4 090000ea
.loc_02241FE8:
	add      r1, r8, #1               ; 02241FE8 011088e2
	mov      r0, #0                   ; 02241FEC 0000a0e3
	mov      r4, r0                   ; 02241FF0 0040a0e1
	asr      r2, r1, #0x1f            ; 02241FF4 c12fa0e1
	mov      r3, #3                   ; 02241FF8 0330a0e3
	str      r4, [sp]                 ; 02241FFC 00408de5
	bl       Sub_020A5168             ; 02242000 588cf9eb
	mov      r0, r4                   ; 02242004 0400a0e1
	bl       MsgNameSlotPtr           ; 02242008 658cf9eb
	mov      r4, r0                   ; 0224200C 0040a0e1
.loc_02242010:
	ldr      r0, [r6, #4]             ; 02242010 040096e5
	add      r0, r0, #0x50            ; 02242014 500080e2
	bl       CanvasClear              ; 02242018 ac1cf9eb
	mov      sb, #0                   ; 0224201C 0090a0e3
	ldr      sl, [r6, #4]             ; 02242020 04a096e5
	mvn      r5, #0                   ; 02242024 0050e0e3
	str      r5, [sp]                 ; 02242028 00508de5
	mov      r1, sb                   ; 0224202C 0910a0e1
	mov      r2, sb                   ; 02242030 0920a0e1
	mov      r3, sb                   ; 02242034 0930a0e1
	str      r4, [sp, #4]             ; 02242038 04408de5
	add      r0, sl, #0x50            ; 0224203C 50008ae2
	bl       CanvasDrawText           ; 02242040 8d1cf9eb
	add      r0, sl, #0x50            ; 02242044 50008ae2
	bl       CanvasUpload             ; 02242048 951cf9eb
	mov      r0, #0x20                ; 0224204C 2000a0e3
	orr      fp, r0, #8               ; 02242050 08b080e3
.loc_02242054:
	ldrsh    r0, [r7, #4]             ; 02242054 f400d7e1
	lsl      r2, sb, #0x10            ; 02242058 0928a0e1
	mov      r1, r8                   ; 0224205C 0810a0e1
	asr      r2, r2, #0x10            ; 02242060 4228a0e1
	mov      r4, #0x20                ; 02242064 2040a0e3
	bl       Sub_020CBBE4             ; 02242068 dd26faeb
	movs     r1, r0                   ; 0224206C 0010b0e1
	movne    r4, fp                   ; 02242070 0b40a011
	mov      r0, #0                   ; 02242074 0000a0e3
	asr      r2, r1, #0x1f            ; 02242078 c12fa0e1
	mov      r3, #5                   ; 0224207C 0530a0e3
	str      r4, [sp]                 ; 02242080 00408de5
	bl       Sub_020A5168             ; 02242084 378cf9eb
	ldr      r0, [pc, #0x74]          ; 02242088 74009fe5
	bl       Format_021064D8          ; 0224208C 1111fbeb
	add      r1, sp, #0x30            ; 02242090 30108de2
	mov      r2, #0x10                ; 02242094 1020a0e3
	bl       MsgExpandEscapes         ; 02242098 288af9eb
	mov      r0, #0x50                ; 0224209C 5000a0e3
	mul      sl, sb, r0               ; 022420A0 99000ae0
	ldr      r0, [r6, #0xc]           ; 022420A4 0c0096e5
	add      r0, r0, sl               ; 022420A8 0a0080e0
	bl       CanvasClear              ; 022420AC 871cf9eb
	mov      r1, #0                   ; 022420B0 0010a0e3
	ldr      r4, [r6, #0xc]           ; 022420B4 0c4096e5
	add      r0, sp, #0x30            ; 022420B8 30008de2
	str      r5, [sp]                 ; 022420BC 00508de5
	str      r0, [sp, #4]             ; 022420C0 04008de5
	add      r0, r4, sl               ; 022420C4 0a0084e0
	mov      r2, r1                   ; 022420C8 0120a0e1
	mov      r3, r1                   ; 022420CC 0130a0e1
	bl       CanvasDrawText           ; 022420D0 691cf9eb
	add      r0, r4, sl               ; 022420D4 0a0084e0
	bl       CanvasUpload             ; 022420D8 711cf9eb
	add      sb, sb, #1               ; 022420DC 019089e2
	cmp      sb, #9                   ; 022420E0 090059e3
	blt      .loc_02242054            ; 022420E4 daffffba
	mov      r0, #1                   ; 022420E8 0100a0e3
	add      sp, sp, #0x70            ; 022420EC 70d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022420F0 f88fbde8
	.word    0x02260DA0          ; 022420F4
	.word    0x02260D50          ; 022420F8
	.word    0x02260C64          ; 022420FC
	.word    0x00020065          ; 02242100
	.word    0x00001072          ; 02242104


Sub_02242108::
; Contains a loop
; arm at 0x02242108, 0xF8 bytes
; calls: Thunk_02240CA8, Memcpy_0224372C, Sub_022434F8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02242108 70402de9
	bl       Thunk_02240CA8           ; 0224210C e5faffeb
	add      r4, r0, #0x58            ; 02242110 584080e2
	mov      r6, #0                   ; 02242114 0060a0e3
	mvn      r5, #0                   ; 02242118 0050e0e3
.loc_0224211C:
	add      r0, r4, r6, lsl #2       ; 0224211C 060184e0
	ldr      r0, [r0, #0x10]          ; 02242120 100090e5
	cmp      r0, r5                   ; 02242124 050050e1
	beq      .loc_02242138            ; 02242128 0200000a
	bl       ObjDestroy               ; 0224212C 1c0bf9eb
	add      r0, r4, r6, lsl #2       ; 02242130 060184e0
	str      r5, [r0, #0x10]          ; 02242134 105080e5
.loc_02242138:
	add      r6, r6, #1               ; 02242138 016086e2
	cmp      r6, #9                   ; 0224213C 090056e3
	blt      .loc_0224211C            ; 02242140 f5ffffba
	; ptr 0x02260DA0
	ldr      r5, [pc, #0xa8]          ; 02242144 a8509fe5
	ldr      r0, [r4, #4]             ; 02242148 040094e5
	mov      r1, r5                   ; 0224214C 0510a0e1
	bl       Memcpy_0224372C          ; 02242150 750500eb
	mov      r0, r5                   ; 02242154 0500a0e1
	mov      r1, #1                   ; 02242158 0110a0e3
	mov      r2, #0                   ; 0224215C 0020a0e3
	bl       Sub_022434F8             ; 02242160 e40400eb
	ldr      r5, [r4, #4]             ; 02242164 045094e5
	cmp      r5, #0                   ; 02242168 000055e3
	beq      .loc_02242174            ; 0224216C 0000000a
	bl       AllocCountDec            ; 02242170 eedff8eb
.loc_02242174:
	ldr      r0, [pc, #0x7c]          ; 02242174 7c009fe5
	mov      r1, r5                   ; 02242178 0510a0e1
	ldr      r0, [r0]                 ; 0224217C 000090e5
	bl       HeapFree                 ; 02242180 5d99f7eb
	; ptr 0x02260D50
	ldr      r5, [pc, #0x70]          ; 02242184 70509fe5
	ldr      r0, [r4, #0xc]           ; 02242188 0c0094e5
	mov      r1, r5                   ; 0224218C 0510a0e1
	bl       Memcpy_0224372C          ; 02242190 650500eb
	mov      r0, r5                   ; 02242194 0500a0e1
	mov      r1, #1                   ; 02242198 0110a0e3
	mov      r2, #0                   ; 0224219C 0020a0e3
	bl       Sub_022434F8             ; 022421A0 d40400eb
	ldr      r5, [r4, #0xc]           ; 022421A4 0c5094e5
	cmp      r5, #0                   ; 022421A8 000055e3
	beq      .loc_022421B4            ; 022421AC 0000000a
	bl       AllocCountDec            ; 022421B0 dedff8eb
.loc_022421B4:
	ldr      r0, [pc, #0x3c]          ; 022421B4 3c009fe5
	mov      r1, r5                   ; 022421B8 0510a0e1
	ldr      r0, [r0]                 ; 022421BC 000090e5
	bl       HeapFree                 ; 022421C0 4d99f7eb
	mov      r5, #0                   ; 022421C4 0050a0e3
	mov      r0, r5                   ; 022421C8 0500a0e1
	bl       ResourceRefRelease       ; 022421CC f41af9eb
	mov      r0, #0x42                ; 022421D0 4200a0e3
	bl       ImageFree                ; 022421D4 db17f9eb
	ldrh     r1, [r4, #0x34]          ; 022421D8 b413d4e1
	mov      r0, #1                   ; 022421DC 0100a0e3
	bl       Sub_02080ED8             ; 022421E0 3cfbf8eb
	ldrh     r1, [r4, #0x36]          ; 022421E4 b613d4e1
	mov      r0, r5                   ; 022421E8 0500a0e1
	bl       Sub_02080ED8             ; 022421EC 39fbf8eb
	pop      {r4, r5, r6, pc}         ; 022421F0 7080bde8
	.word    0x02260DA0          ; 022421F4
	.word    0x02173614          ; 022421F8
	.word    0x02260D50          ; 022421FC


Sub_02242200::
; General logic (not yet identified)
; arm at 0x02242200, 0xC0 bytes
; calls: Thunk_02240CA8, Sub_02243620
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02242200 f8402de9
	bl       Thunk_02240CA8           ; 02242204 a7faffeb
	mov      r6, #1                   ; 02242208 0160a0e3
	mov      r7, r0                   ; 0224220C 0070a0e1
	mov      r0, r6                   ; 02242210 0600a0e1
	bl       Sub_02080EAC             ; 02242214 24fbf8eb
	mov      r5, #0                   ; 02242218 0050a0e3
	strh     r0, [r7, #0x74]          ; 0224221C b407c7e1
	mov      r0, r5                   ; 02242220 0500a0e1
	bl       Sub_02080EAC             ; 02242224 20fbf8eb
	strh     r0, [r7, #0x76]          ; 02242228 b607c7e1
	mov      r0, r5                   ; 0224222C 0500a0e1
	mov      r1, r6                   ; 02242230 0610a0e1
	bl       Sub_02080E48             ; 02242234 03fbf8eb
	mov      r0, r6                   ; 02242238 0600a0e1
	mov      r1, r6                   ; 0224223C 0610a0e1
	bl       Sub_02080E48             ; 02242240 00fbf8eb
	mov      r0, r5                   ; 02242244 0500a0e1
	bl       ResourceRefAcquire       ; 02242248 b71af9eb
	mov      r4, #0x42                ; 0224224C 4240a0e3
	mov      r0, r4                   ; 02242250 0400a0e1
	bl       ImageLoad                ; 02242254 b317f9eb
	mov      r0, r4                   ; 02242258 0400a0e1
	bl       Sub_02088154             ; 0224225C bc17f9eb
	add      r0, r0, #1               ; 02242260 010080e2
	lsl      r0, r0, #0x10            ; 02242264 0008a0e1
	lsr      r1, r0, #0x10            ; 02242268 2018a0e1
	mov      r0, r6                   ; 0224226C 0600a0e1
	bl       Sub_02080E48             ; 02242270 f4faf8eb
	strh     r0, [r7, #0x78]          ; 02242274 b807c7e1
	str      r5, [r7, #0x58]          ; 02242278 585087e5
	; ptr 0x02260D78
	ldr      r0, [pc, #0x34]          ; 0224227C 34009fe5
	mov      r1, r5                   ; 02242280 0510a0e1
	bl       Sub_02243620             ; 02242284 e50400eb
	mov      r1, r5                   ; 02242288 0510a0e1
	str      r0, [r7, #0x5c]          ; 0224228C 5c0087e5
	; ptr 0x02260D28
	ldr      r0, [pc, #0x24]          ; 02242290 24009fe5
	bl       Sub_02243620             ; 02242294 e10400eb
	str      r0, [r7, #0x60]          ; 02242298 600087e5
	sub      r0, r4, #0x43            ; 0224229C 430044e2
	str      r0, [r7, #0x70]          ; 022422A0 700087e5
	str      r0, [r7, #0x68]          ; 022422A4 680087e5
	str      r0, [r7, #0x64]          ; 022422A8 640087e5
	str      r0, [r7, #0x6c]          ; 022422AC 6c0087e5
	strh     r0, [r7, #0x7a]          ; 022422B0 ba07c7e1
	pop      {r3, r4, r5, r6, r7, pc} ; 022422B4 f880bde8
	.word    0x02260D78          ; 022422B8
	.word    0x02260D28          ; 022422BC


Sub_022422C0::
; General logic (not yet identified)
; arm at 0x022422C0, 0x140 bytes
; calls: Thunk_02240CA8, Memcpy_0224372C, Sub_022434F8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 022422C0 70402de9
	bl       Thunk_02240CA8           ; 022422C4 77faffeb
	mov      r4, r0                   ; 022422C8 0040a0e1
	ldr      r0, [r4, #0x70]          ; 022422CC 700094e5
	mvn      r5, #0                   ; 022422D0 0050e0e3
	cmp      r0, r5                   ; 022422D4 050050e1
	beq      .loc_022422E4            ; 022422D8 0100000a
	bl       ObjDestroy               ; 022422DC b00af9eb
	str      r5, [r4, #0x70]          ; 022422E0 705084e5
.loc_022422E4:
	ldr      r0, [r4, #0x68]          ; 022422E4 680094e5
	mvn      r5, #0                   ; 022422E8 0050e0e3
	cmp      r0, r5                   ; 022422EC 050050e1
	beq      .loc_022422FC            ; 022422F0 0100000a
	bl       ObjDestroy               ; 022422F4 aa0af9eb
	str      r5, [r4, #0x68]          ; 022422F8 685084e5
.loc_022422FC:
	ldr      r0, [r4, #0x64]          ; 022422FC 640094e5
	mvn      r5, #0                   ; 02242300 0050e0e3
	cmp      r0, r5                   ; 02242304 050050e1
	beq      .loc_02242314            ; 02242308 0100000a
	bl       ObjDestroy               ; 0224230C a40af9eb
	str      r5, [r4, #0x64]          ; 02242310 645084e5
.loc_02242314:
	ldr      r0, [r4, #0x6c]          ; 02242314 6c0094e5
	mvn      r5, #0                   ; 02242318 0050e0e3
	cmp      r0, r5                   ; 0224231C 050050e1
	beq      .loc_0224232C            ; 02242320 0100000a
	bl       ObjDestroy               ; 02242324 9e0af9eb
	str      r5, [r4, #0x6c]          ; 02242328 6c5084e5
.loc_0224232C:
	; ptr 0x02260D78
	ldr      r5, [pc, #0xbc]          ; 0224232C bc509fe5
	ldr      r0, [r4, #0x5c]          ; 02242330 5c0094e5
	mov      r1, r5                   ; 02242334 0510a0e1
	bl       Memcpy_0224372C          ; 02242338 fb0400eb
	mov      r0, r5                   ; 0224233C 0500a0e1
	mov      r1, #1                   ; 02242340 0110a0e3
	mov      r2, #0                   ; 02242344 0020a0e3
	bl       Sub_022434F8             ; 02242348 6a0400eb
	ldr      r5, [r4, #0x5c]          ; 0224234C 5c5094e5
	cmp      r5, #0                   ; 02242350 000055e3
	beq      .loc_0224235C            ; 02242354 0000000a
	bl       AllocCountDec            ; 02242358 74dff8eb
.loc_0224235C:
	ldr      r0, [pc, #0x90]          ; 0224235C 90009fe5
	mov      r1, r5                   ; 02242360 0510a0e1
	ldr      r0, [r0]                 ; 02242364 000090e5
	bl       HeapFree                 ; 02242368 e398f7eb
	; ptr 0x02260D28
	ldr      r5, [pc, #0x84]          ; 0224236C 84509fe5
	ldr      r0, [r4, #0x60]          ; 02242370 600094e5
	mov      r1, r5                   ; 02242374 0510a0e1
	bl       Memcpy_0224372C          ; 02242378 eb0400eb
	mov      r0, r5                   ; 0224237C 0500a0e1
	mov      r1, #1                   ; 02242380 0110a0e3
	mov      r2, #0                   ; 02242384 0020a0e3
	bl       Sub_022434F8             ; 02242388 5a0400eb
	ldr      r5, [r4, #0x60]          ; 0224238C 605094e5
	cmp      r5, #0                   ; 02242390 000055e3
	beq      .loc_0224239C            ; 02242394 0000000a
	bl       AllocCountDec            ; 02242398 64dff8eb
.loc_0224239C:
	ldr      r0, [pc, #0x50]          ; 0224239C 50009fe5
	mov      r1, r5                   ; 022423A0 0510a0e1
	ldr      r0, [r0]                 ; 022423A4 000090e5
	bl       HeapFree                 ; 022423A8 d398f7eb
	mov      r6, #1                   ; 022423AC 0160a0e3
	mov      r5, #0                   ; 022423B0 0050a0e3
	; ptr 0x02260CB0
	ldr      r0, [pc, #0x40]          ; 022423B4 40009fe5
	mov      r1, r6                   ; 022423B8 0610a0e1
	mov      r2, r5                   ; 022423BC 0520a0e1
	bl       Sub_022434F8             ; 022423C0 4c0400eb
	mov      r0, r5                   ; 022423C4 0500a0e1
	bl       ResourceRefRelease       ; 022423C8 751af9eb
	mov      r0, #0x42                ; 022423CC 4200a0e3
	bl       ImageFree                ; 022423D0 5c17f9eb
	ldrh     r1, [r4, #0x74]          ; 022423D4 b417d4e1
	mov      r0, r6                   ; 022423D8 0600a0e1
	bl       Sub_02080ED8             ; 022423DC bdfaf8eb
	ldrh     r1, [r4, #0x76]          ; 022423E0 b617d4e1
	mov      r0, r5                   ; 022423E4 0500a0e1
	bl       Sub_02080ED8             ; 022423E8 bafaf8eb
	pop      {r4, r5, r6, pc}         ; 022423EC 7080bde8
	.word    0x02260D78          ; 022423F0
	.word    0x02173614          ; 022423F4
	.word    0x02260D28          ; 022423F8
	.word    0x02260CB0          ; 022423FC


Sub_02242400::
; General logic (not yet identified)
; arm at 0x02242400, 0x57C bytes
; calls: Thunk_02240CA8, Sub_022435C4, Sub_022482B0, Sub_02248300, Sub_02248314
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02242400 f04f2de9
	sub      sp, sp, #0x14            ; 02242404 14d04de2
	mov      fp, #0                   ; 02242408 00b0a0e3
	bl       Thunk_02240CA8           ; 0224240C 25faffeb
	mov      r7, r0                   ; 02242410 0070a0e1
	ldr      r8, [r7, #0x4c]          ; 02242414 4c8097e5
	ldrsh    r0, [r7, #0x7a]          ; 02242418 fa07d7e1
	ldrsh    r1, [r8, #2]             ; 0224241C f210d8e1
	cmp      r1, r0                   ; 02242420 000051e1
	ldrne    r0, [r7, #0x58]          ; 02242424 58009715
	bicne    r0, r0, #0x1c            ; 02242428 1c00c013
	strne    r0, [r7, #0x58]          ; 0224242C 58008715
	ldr      r0, [r7, #0x58]          ; 02242430 580097e5
	tst      r0, #1                   ; 02242434 010010e3
	bne      .loc_0224259C            ; 02242438 5700001a
	ldrh     r2, [r7, #0x78]          ; 0224243C b827d7e1
	mov      r6, #1                   ; 02242440 0160a0e3
	mov      r5, #0xb                 ; 02242444 0b50a0e3
	; ptr 0x02260D78
	ldr      r0, [pc, #0x508]         ; 02242448 08059fe5
	mov      r1, r6                   ; 0224244C 0610a0e1
	mov      r3, r5                   ; 02242450 0530a0e1
	bl       Sub_022435C4             ; 02242454 5a0400eb
	ldrh     r2, [r7, #0x78]          ; 02242458 b827d7e1
	; ptr 0x02260CB0
	ldr      r0, [pc, #0x4f8]         ; 0224245C f8049fe5
	mov      r1, r6                   ; 02242460 0610a0e1
	mov      r3, r5                   ; 02242464 0530a0e1
	bl       Sub_022435C4             ; 02242468 550400eb
	ldrh     r2, [r7, #0x78]          ; 0224246C b827d7e1
	; ptr 0x02260D28
	ldr      r0, [pc, #0x4e8]         ; 02242470 e8049fe5
	mov      r1, r6                   ; 02242474 0610a0e1
	mov      r3, r5                   ; 02242478 0530a0e1
	bl       Sub_022435C4             ; 0224247C 500400eb
	ldr      r4, [pc, #0x4dc]         ; 02242480 dc449fe5
	mov      r0, r4                   ; 02242484 0400a0e1
	bl       Format_021064D8          ; 02242488 1210fbeb
	ldr      sb, [r7, #0x5c]          ; 0224248C 5c9097e5
	sub      sl, r5, #0xc             ; 02242490 0ca045e2
	str      sl, [sp]                 ; 02242494 00a08de5
	str      r0, [sp, #4]             ; 02242498 04008de5
	add      r0, sb, #0x50            ; 0224249C 500089e2
	mov      r1, fp                   ; 022424A0 0b10a0e1
	mov      r2, fp                   ; 022424A4 0b20a0e1
	mov      r3, fp                   ; 022424A8 0b30a0e1
	bl       CanvasDrawText           ; 022424AC 721bf9eb
	add      r0, sb, #0x50            ; 022424B0 500089e2
	bl       CanvasUpload             ; 022424B4 7a1bf9eb
	add      r0, r4, #1               ; 022424B8 010084e2
	bl       Format_021064D8          ; 022424BC 0510fbeb
	ldr      sb, [r7, #0x5c]          ; 022424C0 5c9097e5
	mov      r1, fp                   ; 022424C4 0b10a0e1
	str      sl, [sp]                 ; 022424C8 00a08de5
	str      r0, [sp, #4]             ; 022424CC 04008de5
	add      r0, sb, #0xf0            ; 022424D0 f00089e2
	mov      r2, fp                   ; 022424D4 0b20a0e1
	mov      r3, fp                   ; 022424D8 0b30a0e1
	bl       CanvasDrawText           ; 022424DC 661bf9eb
	add      r0, sb, #0xf0            ; 022424E0 f00089e2
	bl       CanvasUpload             ; 022424E4 6e1bf9eb
	add      r0, r4, #2               ; 022424E8 020084e2
	bl       Format_021064D8          ; 022424EC f90ffbeb
	ldr      r4, [r7, #0x5c]          ; 022424F0 5c4097e5
	mov      r1, fp                   ; 022424F4 0b10a0e1
	str      sl, [sp]                 ; 022424F8 00a08de5
	str      r0, [sp, #4]             ; 022424FC 04008de5
	add      r0, r4, #0x190           ; 02242500 190e84e2
	mov      r2, fp                   ; 02242504 0b20a0e1
	mov      r3, fp                   ; 02242508 0b30a0e1
	bl       CanvasDrawText           ; 0224250C 5a1bf9eb
	add      r0, r4, #0x190           ; 02242510 190e84e2
	bl       CanvasUpload             ; 02242514 621bf9eb
	mov      r0, #0x80                ; 02242518 8000a0e3
	str      r0, [sp]                 ; 0224251C 00008de5
	mov      r0, #0x60                ; 02242520 6000a0e3
	stmib    sp, {r0, fp}             ; 02242524 01088de9
	mov      r4, #0x64                ; 02242528 6440a0e3
	str      r4, [sp, #0xc]           ; 0224252C 0c408de5
	str      fp, [sp, #0x10]          ; 02242530 10b08de5
	mov      r0, #0x4d                ; 02242534 4d00a0e3
	mov      r1, r6                   ; 02242538 0610a0e1
	mov      r2, r6                   ; 0224253C 0620a0e1
	mov      r3, fp                   ; 02242540 0b30a0e1
	bl       Sub_022482B0             ; 02242544 591700eb
	str      r0, [r7, #0x64]          ; 02242548 640087e5
	add      r0, r5, #0xb40           ; 0224254C 2d0d85e2
	; ptr 0x02260D64
	ldr      r5, [pc, #0x410]         ; 02242550 10549fe5
	mov      r1, r6                   ; 02242554 0610a0e1
	ldrsh    sb, [r5, #0x16]          ; 02242558 f691d5e1
	mov      r2, fp                   ; 0224255C 0b20a0e1
	mov      r3, fp                   ; 02242560 0b30a0e1
	lsl      sb, sb, #3               ; 02242564 8991a0e1
	add      sb, sb, #0x18            ; 02242568 189089e2
	str      sb, [sp]                 ; 0224256C 00908de5
	ldrsh    r5, [r5, #0x18]          ; 02242570 f851d5e1
	lsl      r5, r5, #3               ; 02242574 8551a0e1
	add      r5, r5, #0x20            ; 02242578 205085e2
	stmib    sp, {r5, r6}             ; 0224257C 60008de9
	str      r4, [sp, #0xc]           ; 02242580 0c408de5
	str      fp, [sp, #0x10]          ; 02242584 10b08de5
	bl       Sub_022482B0             ; 02242588 481700eb
	str      r0, [r7, #0x70]          ; 0224258C 700087e5
	ldr      r0, [r7, #0x58]          ; 02242590 580097e5
	orr      r0, r0, #1               ; 02242594 010080e3
	str      r0, [r7, #0x58]          ; 02242598 580087e5
.loc_0224259C:
	ldrsh    r0, [r8, #2]             ; 0224259C f200d8e1
	mvn      r6, #0                   ; 022425A0 0060e0e3
	mov      r4, #0                   ; 022425A4 0040a0e3
	bl       ItemGetRecord            ; 022425A8 cda8f9eb
	movs     sb, r0                   ; 022425AC 0090b0e1
	bne      .loc_02242648            ; 022425B0 2400001a
	ldr      r0, [r7, #0x5c]          ; 022425B4 5c0097e5
	bl       CanvasClear              ; 022425B8 441bf9eb
	ldr      r0, [r7, #0x5c]          ; 022425BC 5c0097e5
	bl       CanvasUpload             ; 022425C0 371bf9eb
	ldr      r0, [r7, #0x5c]          ; 022425C4 5c0097e5
	add      r0, r0, #0xa0            ; 022425C8 a00080e2
	bl       CanvasClear              ; 022425CC 3f1bf9eb
	ldr      r0, [r7, #0x5c]          ; 022425D0 5c0097e5
	add      r0, r0, #0xa0            ; 022425D4 a00080e2
	bl       CanvasUpload             ; 022425D8 311bf9eb
	ldr      r0, [r7, #0x5c]          ; 022425DC 5c0097e5
	add      r0, r0, #0x140           ; 022425E0 050d80e2
	bl       CanvasClear              ; 022425E4 391bf9eb
	ldr      r0, [r7, #0x5c]          ; 022425E8 5c0097e5
	add      r0, r0, #0x140           ; 022425EC 050d80e2
	bl       CanvasUpload             ; 022425F0 2b1bf9eb
	ldr      r0, [r7, #0x5c]          ; 022425F4 5c0097e5
	add      r0, r0, #0x1e0           ; 022425F8 1e0e80e2
	bl       CanvasClear              ; 022425FC 331bf9eb
	ldr      r0, [r7, #0x5c]          ; 02242600 5c0097e5
	add      r0, r0, #0x1e0           ; 02242604 1e0e80e2
	bl       CanvasUpload             ; 02242608 251bf9eb
	ldr      r0, [r7, #0x60]          ; 0224260C 600097e5
	bl       CanvasClear              ; 02242610 2e1bf9eb
	ldr      r0, [r7, #0x60]          ; 02242614 600097e5
	bl       CanvasUpload             ; 02242618 211bf9eb
	ldr      r0, [r7, #0x6c]          ; 0224261C 6c0097e5
	cmp      r0, r6                   ; 02242620 060050e1
	beq      .loc_02242630            ; 02242624 0100000a
	bl       ObjDestroy               ; 02242628 dd09f9eb
	str      r6, [r7, #0x6c]          ; 0224262C 6c6087e5
.loc_02242630:
	ldr      r0, [r7, #0x68]          ; 02242630 680097e5
	cmp      r0, r6                   ; 02242634 060050e1
	beq      .loc_02242944            ; 02242638 c100000a
	bl       ObjDestroy               ; 0224263C d809f9eb
	str      r6, [r7, #0x68]          ; 02242640 686087e5
	b        .loc_02242944            ; 02242644 be0000ea
.loc_02242648:
	ldr      r0, [sb, #0xc]           ; 02242648 0c0099e5
	ldrsh    r0, [r0, #0x10]          ; 0224264C f001d0e1
	bl       SpeciesGetInfo           ; 02242650 60a8f9eb
	ldr      r1, [r7, #0x58]          ; 02242654 581097e5
	mov      fp, r0                   ; 02242658 00b0a0e1
	tst      r1, #4                   ; 0224265C 040011e3
	bne      .loc_0224280C            ; 02242660 6900001a
	ldrh     r0, [r8]                 ; 02242664 b000d8e1
	tst      r0, #1                   ; 02242668 010010e3
	beq      .loc_0224280C            ; 0224266C 6600000a
	ldr      r0, [r7, #0x5c]          ; 02242670 5c0097e5
	bl       CanvasClear              ; 02242674 151bf9eb
	ldrsh    r0, [r8, #2]             ; 02242678 f200d8e1
	bl       Sub_02248300             ; 0224267C 1f1700eb
	ldr      r5, [r7, #0x5c]          ; 02242680 5c5097e5
	mov      r1, r4                   ; 02242684 0410a0e1
	str      r6, [sp]                 ; 02242688 00608de5
	str      r0, [sp, #4]             ; 0224268C 04008de5
	mov      r0, r5                   ; 02242690 0500a0e1
	mov      r2, r4                   ; 02242694 0420a0e1
	mov      r3, r4                   ; 02242698 0430a0e1
	bl       CanvasDrawText           ; 0224269C f61af9eb
	mov      r0, r5                   ; 022426A0 0500a0e1
	bl       CanvasUpload             ; 022426A4 fe1af9eb
	ldr      r0, [r7, #0x5c]          ; 022426A8 5c0097e5
	add      r0, r0, #0xa0            ; 022426AC a00080e2
	bl       CanvasClear              ; 022426B0 061bf9eb
	ldrsb    r1, [sb, #2]             ; 022426B4 d210d9e1
	; ptr 0x02260C8E
	ldr      r0, [pc, #0x2ac]         ; 022426B8 ac029fe5
	lsl      r1, r1, #1               ; 022426BC 8110a0e1
	ldrsh    r0, [r0, r1]             ; 022426C0 f10090e1
	bl       Format_021064D8          ; 022426C4 830ffbeb
	ldr      r5, [r7, #0x5c]          ; 022426C8 5c5097e5
	mov      r1, r4                   ; 022426CC 0410a0e1
	str      r6, [sp]                 ; 022426D0 00608de5
	str      r0, [sp, #4]             ; 022426D4 04008de5
	add      r0, r5, #0xa0            ; 022426D8 a00085e2
	mov      r2, r4                   ; 022426DC 0420a0e1
	mov      r3, r4                   ; 022426E0 0430a0e1
	bl       CanvasDrawText           ; 022426E4 e41af9eb
	add      r0, r5, #0xa0            ; 022426E8 a00085e2
	bl       CanvasUpload             ; 022426EC ec1af9eb
	ldr      r0, [r7, #0x5c]          ; 022426F0 5c0097e5
	add      r0, r0, #0x140           ; 022426F4 050d80e2
	bl       CanvasClear              ; 022426F8 f41af9eb
	ldr      r1, [sb, #0xc]           ; 022426FC 0c1099e5
	; ptr 0x02260DD0
	ldr      r0, [pc, #0x268]         ; 02242700 68029fe5
	ldrsb    r1, [r1, #8]             ; 02242704 d810d1e1
	lsl      r1, r1, #1               ; 02242708 8110a0e1
	ldrsh    r0, [r0, r1]             ; 0224270C f10090e1
	bl       Format_021064D8          ; 02242710 700ffbeb
	ldr      r5, [r7, #0x5c]          ; 02242714 5c5097e5
	mov      r1, r4                   ; 02242718 0410a0e1
	str      r6, [sp]                 ; 0224271C 00608de5
	str      r0, [sp, #4]             ; 02242720 04008de5
	add      r0, r5, #0x140           ; 02242724 050d85e2
	mov      r2, r4                   ; 02242728 0420a0e1
	mov      r3, r4                   ; 0224272C 0430a0e1
	bl       CanvasDrawText           ; 02242730 d11af9eb
	add      r0, r5, #0x140           ; 02242734 050d85e2
	bl       CanvasUpload             ; 02242738 d91af9eb
	ldr      r1, [sb, #0xc]           ; 0224273C 0c1099e5
	ldrsb    r0, [r1, #8]             ; 02242740 d800d1e1
	cmp      r0, #6                   ; 02242744 060050e3
	blt      .loc_02242760            ; 02242748 040000ba
	cmp      r0, #0xe                 ; 0224274C 0e0050e3
	bgt      .loc_02242760            ; 02242750 020000ca
	mov      r0, #0x37                ; 02242754 3700a0e3
	bl       MsgGetStringBank7        ; 02242758 450ffbeb
	b        .loc_02242784            ; 0224275C 080000ea
.loc_02242760:
	mov      r4, #0                   ; 02242760 0040a0e3
	str      r4, [sp]                 ; 02242764 00408de5
	ldrsh    r1, [r1, #0xe]           ; 02242768 fe10d1e1
	mov      r0, r4                   ; 0224276C 0400a0e1
	mov      r3, #4                   ; 02242770 0430a0e3
	asr      r2, r1, #0x1f            ; 02242774 c12fa0e1
	bl       Sub_020A5168             ; 02242778 7a8af9eb
	mov      r0, r4                   ; 0224277C 0400a0e1
	bl       MsgNameSlotPtr           ; 02242780 878af9eb
.loc_02242784:
	mov      sl, r0                   ; 02242784 00a0a0e1
	ldr      r0, [r7, #0x5c]          ; 02242788 5c0097e5
	add      r0, r0, #0x1e0           ; 0224278C 1e0e80e2
	bl       CanvasClear              ; 02242790 ce1af9eb
	mov      r1, #0                   ; 02242794 0010a0e3
	ldr      r5, [r7, #0x5c]          ; 02242798 5c5097e5
	mvn      r4, #0                   ; 0224279C 0040e0e3
	stm      sp, {r4, sl}             ; 022427A0 10048de8
	mov      r2, r1                   ; 022427A4 0120a0e1
	add      r0, r5, #0x1e0           ; 022427A8 1e0e85e2
	mov      r3, r1                   ; 022427AC 0130a0e1
	bl       CanvasDrawText           ; 022427B0 b11af9eb
	add      r0, r5, #0x1e0           ; 022427B4 1e0e85e2
	bl       CanvasUpload             ; 022427B8 b91af9eb
	ldr      r0, [r7, #0x60]          ; 022427BC 600097e5
	bl       CanvasClear              ; 022427C0 c21af9eb
	ldr      r0, [pc, #0x1a8]         ; 022427C4 a8019fe5
	ldrsh    r1, [sb, #6]             ; 022427C8 f610d9e1
	ldr      r0, [r0]                 ; 022427CC 000090e5
	ldrsh    r0, [r0, #0x52]          ; 022427D0 f205d0e1
	bl       Format_0210659C          ; 022427D4 700ffbeb
	mov      r1, #0                   ; 022427D8 0010a0e3
	ldr      r5, [r7, #0x60]          ; 022427DC 605097e5
	mov      r2, r1                   ; 022427E0 0120a0e1
	str      r4, [sp]                 ; 022427E4 00408de5
	str      r0, [sp, #4]             ; 022427E8 04008de5
	mov      r0, r5                   ; 022427EC 0500a0e1
	mov      r3, r1                   ; 022427F0 0130a0e1
	bl       CanvasDrawText           ; 022427F4 a01af9eb
	mov      r0, r5                   ; 022427F8 0500a0e1
	bl       CanvasUpload             ; 022427FC a81af9eb
	ldr      r0, [r7, #0x58]          ; 02242800 580097e5
	orr      r0, r0, #4               ; 02242804 040080e3
	str      r0, [r7, #0x58]          ; 02242808 580087e5
.loc_0224280C:
	ldr      r0, [r7, #0x58]          ; 0224280C 580097e5
	tst      r0, #0x10                ; 02242810 100010e3
	bne      .loc_0224288C            ; 02242814 1c00001a
	ldrh     r0, [r8]                 ; 02242818 b000d8e1
	tst      r0, #4                   ; 0224281C 040010e3
	beq      .loc_0224288C            ; 02242820 1900000a
	ldr      r0, [r7, #0x6c]          ; 02242824 6c0097e5
	cmp      r0, r6                   ; 02242828 060050e1
	beq      .loc_02242834            ; 0224282C 0000000a
	bl       ObjDestroy               ; 02242830 5b09f9eb
.loc_02242834:
	; ptr 0x02260C64
	ldr      r0, [pc, #0x13c]         ; 02242834 3c019fe5
	mov      r2, #0                   ; 02242838 0020a0e3
	ldrsh    r1, [r0, #0x4e]          ; 0224283C fe14d0e1
	mov      r4, #0x63                ; 02242840 6340a0e3
	mov      r3, r2                   ; 02242844 0230a0e1
	lsl      r1, r1, #3               ; 02242848 8111a0e1
	add      r1, r1, #0x20            ; 0224284C 201081e2
	str      r1, [sp]                 ; 02242850 00108de5
	ldrsh    r0, [r0, #0x50]          ; 02242854 f005d0e1
	mov      r1, #1                   ; 02242858 0110a0e3
	lsl      r0, r0, #3               ; 0224285C 8001a0e1
	add      r0, r0, #0x10            ; 02242860 100080e2
	stmib    sp, {r0, r2}             ; 02242864 05008de9
	str      r4, [sp, #0xc]           ; 02242868 0c408de5
	str      r2, [sp, #0x10]          ; 0224286C 10208de5
	ldr      r0, [fp, #4]             ; 02242870 04009be5
	ldrsh    r0, [r0]                 ; 02242874 f000d0e1
	bl       Sub_022482B0             ; 02242878 8c1600eb
	str      r0, [r7, #0x6c]          ; 0224287C 6c0087e5
	ldr      r0, [r7, #0x58]          ; 02242880 580097e5
	orr      r0, r0, #0x10            ; 02242884 100080e3
	str      r0, [r7, #0x58]          ; 02242888 580087e5
.loc_0224288C:
	ldr      r0, [r7, #0x58]          ; 0224288C 580097e5
	tst      r0, #8                   ; 02242890 080010e3
	bne      .loc_02242944            ; 02242894 2a00001a
	ldrh     r0, [r8]                 ; 02242898 b000d8e1
	tst      r0, #2                   ; 0224289C 020010e3
	beq      .loc_02242944            ; 022428A0 2700000a
	ldr      r0, [r7, #0x68]          ; 022428A4 680097e5
	cmp      r0, r6                   ; 022428A8 060050e1
	beq      .loc_022428B4            ; 022428AC 0000000a
	bl       ObjDestroy               ; 022428B0 3b09f9eb
.loc_022428B4:
	ldrsh    r0, [r8, #2]             ; 022428B4 f200d8e1
	bl       Sub_02248314             ; 022428B8 951600eb
	mov      r4, r0                   ; 022428BC 0040a0e1
	cmp      r4, r6                   ; 022428C0 060054e1
	beq      .loc_02242938            ; 022428C4 1b00000a
	ldr      r0, [sb, #0xc]           ; 022428C8 0c0099e5
	ldrsh    r0, [r0]                 ; 022428CC f000d0e1
	cmp      r0, #0                   ; 022428D0 000050e3
	ldr      r0, [r7, #0x64]          ; 022428D4 640097e5
	bne      .loc_022428E4            ; 022428D8 0100001a
	mov      r1, #0                   ; 022428DC 0010a0e3
	b        .loc_022428E8            ; 022428E0 000000ea
.loc_022428E4:
	mov      r1, #2                   ; 022428E4 0210a0e3
.loc_022428E8:
	bl       ObjSetAnim               ; 022428E8 8409f9eb
	; ptr 0x02260D64
	ldr      r1, [pc, #0x74]          ; 022428EC 74109fe5
	mov      r3, #0                   ; 022428F0 0030a0e3
	ldrsh    r2, [r1, #0x16]          ; 022428F4 f621d1e1
	mov      r5, #0x63                ; 022428F8 6350a0e3
	mov      r0, r4                   ; 022428FC 0400a0e1
	lsl      r2, r2, #3               ; 02242900 8221a0e1
	add      r2, r2, #0x90            ; 02242904 902082e2
	str      r2, [sp]                 ; 02242908 00208de5
	ldrsh    r4, [r1, #0x18]          ; 0224290C f841d1e1
	mov      r1, #1                   ; 02242910 0110a0e3
	mov      r2, #2                   ; 02242914 0220a0e3
	lsl      r4, r4, #3               ; 02242918 8441a0e1
	add      r4, r4, #0x90            ; 0224291C 904084e2
	str      r4, [sp, #4]             ; 02242920 04408de5
	str      r3, [sp, #8]             ; 02242924 08308de5
	str      r5, [sp, #0xc]           ; 02242928 0c508de5
	str      r3, [sp, #0x10]          ; 0224292C 10308de5
	bl       Sub_022482B0             ; 02242930 5e1600eb
	str      r0, [r7, #0x68]          ; 02242934 680087e5
.loc_02242938:
	ldr      r0, [r7, #0x58]          ; 02242938 580097e5
	orr      r0, r0, #8               ; 0224293C 080080e3
	str      r0, [r7, #0x58]          ; 02242940 580087e5
.loc_02242944:
	ldrsh    r1, [r8, #2]             ; 02242944 f210d8e1
	mov      r0, #1                   ; 02242948 0100a0e3
	strh     r1, [r7, #0x7a]          ; 0224294C ba17c7e1
	add      sp, sp, #0x14            ; 02242950 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02242954 f08fbde8
	.word    0x02260D78          ; 02242958
	.word    0x02260CB0          ; 0224295C
	.word    0x02260D28          ; 02242960
	.word    0x00001067          ; 02242964
	.word    0x02260D64          ; 02242968
	.word    0x02260C8E          ; 0224296C
	.word    0x02260DD0          ; 02242970
	.word    0x02263948          ; 02242974
	.word    0x02260C64          ; 02242978


Sub_0224297C::
; General logic (not yet identified)
; arm at 0x0224297C, 0x130 bytes
; calls: Thunk_02240CA8, Sub_02243620
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0224297C f8402de9
	bl       Thunk_02240CA8           ; 02242980 c8f8ffeb
	mov      r5, #0x10                ; 02242984 1050a0e3
	mov      r6, #1                   ; 02242988 0160a0e3
	mov      r4, r0                   ; 0224298C 0040a0e1
	mov      r2, #0                   ; 02242990 0020a0e3
	mov      r0, r6                   ; 02242994 0600a0e1
	mov      r1, r5                   ; 02242998 0510a0e1
	str      r2, [r4, #0x58]          ; 0224299C 582084e5
	bl       Memcpy_020A5950          ; 022429A0 ea8bf9eb
	sub      r1, r5, #0x11            ; 022429A4 111045e2
	str      r0, [r4, #0x70]          ; 022429A8 700084e5
	cmp      r0, r1                   ; 022429AC 010050e1
	bne      .loc_022429D8            ; 022429B0 0800001a
	bl       MsgAllocSlot             ; 022429B4 038cf9eb
	mov      r1, r6                   ; 022429B8 0610a0e1
	mov      r2, r5                   ; 022429BC 0520a0e1
	mov      r3, r6                   ; 022429C0 0630a0e1
	str      r0, [r4, #0x70]          ; 022429C4 700084e5
	bl       MsgLoadPack              ; 022429C8 228bf9eb
	ldr      r0, [r4, #0x58]          ; 022429CC 580094e5
	orr      r0, r0, #0x20            ; 022429D0 200080e3
	str      r0, [r4, #0x58]          ; 022429D4 580084e5
.loc_022429D8:
	mov      r6, #1                   ; 022429D8 0160a0e3
	mov      r5, #0x11                ; 022429DC 1150a0e3
	mov      r0, r6                   ; 022429E0 0600a0e1
	mov      r1, r5                   ; 022429E4 0510a0e1
	bl       Memcpy_020A5950          ; 022429E8 d88bf9eb
	sub      r1, r5, #0x12            ; 022429EC 121045e2
	str      r0, [r4, #0x74]          ; 022429F0 740084e5
	cmp      r0, r1                   ; 022429F4 010050e1
	bne      .loc_02242A20            ; 022429F8 0800001a
	bl       MsgAllocSlot             ; 022429FC f18bf9eb
	mov      r1, r6                   ; 02242A00 0610a0e1
	mov      r2, r5                   ; 02242A04 0520a0e1
	mov      r3, r6                   ; 02242A08 0630a0e1
	str      r0, [r4, #0x74]          ; 02242A0C 740084e5
	bl       MsgLoadPack              ; 02242A10 108bf9eb
	ldr      r0, [r4, #0x58]          ; 02242A14 580094e5
	orr      r0, r0, #0x40            ; 02242A18 400080e3
	str      r0, [r4, #0x58]          ; 02242A1C 580084e5
.loc_02242A20:
	mov      r7, #1                   ; 02242A20 0170a0e3
	mov      r0, r7                   ; 02242A24 0700a0e1
	bl       Sub_02080EAC             ; 02242A28 1ff9f8eb
	mov      r6, #0                   ; 02242A2C 0060a0e3
	strh     r0, [r4, #0x68]          ; 02242A30 b806c4e1
	mov      r0, r6                   ; 02242A34 0600a0e1
	bl       Sub_02080EAC             ; 02242A38 1bf9f8eb
	strh     r0, [r4, #0x6a]          ; 02242A3C ba06c4e1
	mov      r0, r6                   ; 02242A40 0600a0e1
	mov      r1, r7                   ; 02242A44 0710a0e1
	bl       Sub_02080E48             ; 02242A48 fef8f8eb
	mov      r0, r7                   ; 02242A4C 0700a0e1
	mov      r1, r7                   ; 02242A50 0710a0e1
	bl       Sub_02080E48             ; 02242A54 fbf8f8eb
	mov      r0, r6                   ; 02242A58 0600a0e1
	bl       ResourceRefAcquire       ; 02242A5C b218f9eb
	mov      r5, #0x42                ; 02242A60 4250a0e3
	mov      r0, r5                   ; 02242A64 0500a0e1
	bl       ImageLoad                ; 02242A68 ae15f9eb
	mov      r0, r5                   ; 02242A6C 0500a0e1
	bl       Sub_02088154             ; 02242A70 b715f9eb
	mov      r1, r0                   ; 02242A74 0010a0e1
	mov      r0, r7                   ; 02242A78 0700a0e1
	bl       Sub_02080E48             ; 02242A7C f1f8f8eb
	mov      r1, r6                   ; 02242A80 0610a0e1
	strh     r0, [r4, #0x6c]          ; 02242A84 bc06c4e1
	; ptr 0x02260D3C
	ldr      r0, [pc, #0x18]          ; 02242A88 18009fe5
	bl       Sub_02243620             ; 02242A8C e30200eb
	str      r0, [r4, #0x5c]          ; 02242A90 5c0084e5
	sub      r0, r5, #0x43            ; 02242A94 430045e2
	str      r0, [r4, #0x60]          ; 02242A98 600084e5
	str      r0, [r4, #0x64]          ; 02242A9C 640084e5
	strh     r0, [r4, #0x6e]          ; 02242AA0 be06c4e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02242AA4 f880bde8
	.word    0x02260D3C          ; 02242AA8


Sub_02242AAC::
; General logic (not yet identified)
; arm at 0x02242AAC, 0xF4 bytes
; calls: Thunk_02240CA8, Memcpy_0224372C, Sub_022434F8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02242AAC 38402de9
	bl       Thunk_02240CA8           ; 02242AB0 7cf8ffeb
	mov      r4, r0                   ; 02242AB4 0040a0e1
	ldr      r0, [r4, #0x58]          ; 02242AB8 580094e5
	tst      r0, #0x20                ; 02242ABC 200010e3
	beq      .loc_02242AD8            ; 02242AC0 0400000a
	ldr      r0, [r4, #0x70]          ; 02242AC4 700094e5
	bl       MsgFreeSlot              ; 02242AC8 528bf9eb
	ldr      r0, [r4, #0x58]          ; 02242ACC 580094e5
	bic      r0, r0, #0x20            ; 02242AD0 2000c0e3
	str      r0, [r4, #0x58]          ; 02242AD4 580084e5
.loc_02242AD8:
	ldr      r0, [r4, #0x58]          ; 02242AD8 580094e5
	tst      r0, #0x40                ; 02242ADC 400010e3
	beq      .loc_02242AF8            ; 02242AE0 0400000a
	ldr      r0, [r4, #0x74]          ; 02242AE4 740094e5
	bl       MsgFreeSlot              ; 02242AE8 4a8bf9eb
	ldr      r0, [r4, #0x58]          ; 02242AEC 580094e5
	bic      r0, r0, #0x40            ; 02242AF0 4000c0e3
	str      r0, [r4, #0x58]          ; 02242AF4 580084e5
.loc_02242AF8:
	ldr      r0, [r4, #0x60]          ; 02242AF8 600094e5
	mvn      r5, #0                   ; 02242AFC 0050e0e3
	cmp      r0, r5                   ; 02242B00 050050e1
	beq      .loc_02242B10            ; 02242B04 0100000a
	bl       ObjDestroy               ; 02242B08 a508f9eb
	str      r5, [r4, #0x60]          ; 02242B0C 605084e5
.loc_02242B10:
	ldr      r0, [r4, #0x64]          ; 02242B10 640094e5
	mvn      r5, #0                   ; 02242B14 0050e0e3
	cmp      r0, r5                   ; 02242B18 050050e1
	beq      .loc_02242B28            ; 02242B1C 0100000a
	bl       ObjDestroy               ; 02242B20 9f08f9eb
	str      r5, [r4, #0x64]          ; 02242B24 645084e5
.loc_02242B28:
	; ptr 0x02260D3C
	ldr      r5, [pc, #0x68]          ; 02242B28 68509fe5
	ldr      r0, [r4, #0x5c]          ; 02242B2C 5c0094e5
	mov      r1, r5                   ; 02242B30 0510a0e1
	bl       Memcpy_0224372C          ; 02242B34 fc0200eb
	mov      r0, r5                   ; 02242B38 0500a0e1
	mov      r1, #1                   ; 02242B3C 0110a0e3
	mov      r2, #0                   ; 02242B40 0020a0e3
	bl       Sub_022434F8             ; 02242B44 6b0200eb
	ldr      r5, [r4, #0x5c]          ; 02242B48 5c5094e5
	cmp      r5, #0                   ; 02242B4C 000055e3
	beq      .loc_02242B58            ; 02242B50 0000000a
	bl       AllocCountDec            ; 02242B54 75ddf8eb
.loc_02242B58:
	ldr      r0, [pc, #0x3c]          ; 02242B58 3c009fe5
	mov      r1, r5                   ; 02242B5C 0510a0e1
	ldr      r0, [r0]                 ; 02242B60 000090e5
	bl       HeapFree                 ; 02242B64 e496f7eb
	mov      r5, #0                   ; 02242B68 0050a0e3
	mov      r0, r5                   ; 02242B6C 0500a0e1
	bl       ResourceRefRelease       ; 02242B70 8b18f9eb
	mov      r0, #0x42                ; 02242B74 4200a0e3
	bl       ImageFree                ; 02242B78 7215f9eb
	ldrh     r1, [r4, #0x68]          ; 02242B7C b816d4e1
	mov      r0, #1                   ; 02242B80 0100a0e3
	bl       Sub_02080ED8             ; 02242B84 d3f8f8eb
	ldrh     r1, [r4, #0x6a]          ; 02242B88 ba16d4e1
	mov      r0, r5                   ; 02242B8C 0500a0e1
	bl       Sub_02080ED8             ; 02242B90 d0f8f8eb
	pop      {r3, r4, r5, pc}         ; 02242B94 3880bde8
	.word    0x02260D3C          ; 02242B98
	.word    0x02173614          ; 02242B9C


Sub_02242BA0::
; General logic (not yet identified)
; arm at 0x02242BA0, 0x308 bytes
; calls: Thunk_02240CA8, Sub_022435C4, Sub_022482B0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 02242BA0 f8472de9
	sub      sp, sp, #0x14            ; 02242BA4 14d04de2
	bl       Thunk_02240CA8           ; 02242BA8 3ef8ffeb
	mov      r4, r0                   ; 02242BAC 0040a0e1
	ldr      r5, [r4, #0x4c]          ; 02242BB0 4c5094e5
	ldrsh    r0, [r4, #0x6e]          ; 02242BB4 fe06d4e1
	ldrsh    r1, [r5, #2]             ; 02242BB8 f210d5e1
	cmp      r1, r0                   ; 02242BBC 000051e1
	ldrne    r0, [r4, #0x58]          ; 02242BC0 58009415
	bicne    r0, r0, #0x1c            ; 02242BC4 1c00c013
	strne    r0, [r4, #0x58]          ; 02242BC8 58008415
	ldrsh    r0, [r5, #2]             ; 02242BCC f200d5e1
	bl       Memcpy_0210FE40          ; 02242BD0 9a34fbeb
	movs     r6, r0                   ; 02242BD4 0060b0e1
	bne      .loc_02242C38            ; 02242BD8 1600001a
	ldr      r0, [r4, #0x5c]          ; 02242BDC 5c0094e5
	bl       CanvasClear              ; 02242BE0 ba19f9eb
	ldr      r0, [r4, #0x5c]          ; 02242BE4 5c0094e5
	bl       CanvasUpload             ; 02242BE8 ad19f9eb
	ldr      r0, [r4, #0x5c]          ; 02242BEC 5c0094e5
	add      r0, r0, #0x50            ; 02242BF0 500080e2
	bl       CanvasClear              ; 02242BF4 b519f9eb
	ldr      r0, [r4, #0x5c]          ; 02242BF8 5c0094e5
	add      r0, r0, #0x50            ; 02242BFC 500080e2
	bl       CanvasUpload             ; 02242C00 a719f9eb
	ldr      r0, [r4, #0x5c]          ; 02242C04 5c0094e5
	add      r0, r0, #0xf0            ; 02242C08 f00080e2
	bl       CanvasClear              ; 02242C0C af19f9eb
	ldr      r0, [r4, #0x5c]          ; 02242C10 5c0094e5
	add      r0, r0, #0xf0            ; 02242C14 f00080e2
	bl       CanvasUpload             ; 02242C18 a119f9eb
	ldr      r0, [r4, #0x60]          ; 02242C1C 600094e5
	mvn      r6, #0                   ; 02242C20 0060e0e3
	cmp      r0, r6                   ; 02242C24 060050e1
	beq      .loc_02242E88            ; 02242C28 9600000a
	bl       ObjDestroy               ; 02242C2C 5c08f9eb
	str      r6, [r4, #0x60]          ; 02242C30 606084e5
	b        .loc_02242E88            ; 02242C34 930000ea
.loc_02242C38:
	ldr      r0, [r4, #0x58]          ; 02242C38 580094e5
	tst      r0, #1                   ; 02242C3C 010010e3
	bne      .loc_02242CF0            ; 02242C40 2a00001a
	ldrh     r2, [r4, #0x6c]          ; 02242C44 bc26d4e1
	mov      r8, #1                   ; 02242C48 0180a0e3
	mov      sb, #0xb                 ; 02242C4C 0b90a0e3
	; ptr 0x02260D3C
	ldr      r0, [pc, #0x244]         ; 02242C50 44029fe5
	mov      r1, r8                   ; 02242C54 0810a0e1
	mov      r3, sb                   ; 02242C58 0930a0e1
	bl       Sub_022435C4             ; 02242C5C 580200eb
	ldr      r0, [pc, #0x238]         ; 02242C60 38029fe5
	bl       Format_021064D8          ; 02242C64 1b0efbeb
	mov      r7, #0                   ; 02242C68 0070a0e3
	sub      r2, sb, #0xc             ; 02242C6C 0c2049e2
	ldr      sb, [r4, #0x5c]          ; 02242C70 5c9094e5
	mov      r1, r7                   ; 02242C74 0710a0e1
	str      r2, [sp]                 ; 02242C78 00208de5
	str      r0, [sp, #4]             ; 02242C7C 04008de5
	add      r0, sb, #0xa0            ; 02242C80 a00089e2
	mov      r2, r7                   ; 02242C84 0720a0e1
	mov      r3, r7                   ; 02242C88 0730a0e1
	bl       CanvasDrawText           ; 02242C8C 7a19f9eb
	add      r0, sb, #0xa0            ; 02242C90 a00089e2
	bl       CanvasUpload             ; 02242C94 8219f9eb
	; ptr 0x02260C64
	ldr      r2, [pc, #0x204]         ; 02242C98 04229fe5
	mov      sb, #0x64                ; 02242C9C 6490a0e3
	ldrsh    r3, [r2, #0xda]          ; 02242CA0 fa3dd2e1
	mov      r0, #0x4d                ; 02242CA4 4d00a0e3
	mov      r1, r8                   ; 02242CA8 0810a0e1
	lsl      r3, r3, #3               ; 02242CAC 8331a0e1
	add      r3, r3, #0x68            ; 02242CB0 683083e2
	str      r3, [sp]                 ; 02242CB4 00308de5
	ldrsh    sl, [r2, #0xdc]          ; 02242CB8 fcadd2e1
	mov      r2, r8                   ; 02242CBC 0820a0e1
	mov      r3, r7                   ; 02242CC0 0730a0e1
	lsl      r8, sl, #3               ; 02242CC4 8a81a0e1
	sub      r8, r8, #0x16            ; 02242CC8 168048e2
	str      r8, [sp, #4]             ; 02242CCC 04808de5
	str      r7, [sp, #8]             ; 02242CD0 08708de5
	str      sb, [sp, #0xc]           ; 02242CD4 0c908de5
	str      r7, [sp, #0x10]          ; 02242CD8 10708de5
	bl       Sub_022482B0             ; 02242CDC 731500eb
	str      r0, [r4, #0x64]          ; 02242CE0 640084e5
	ldr      r0, [r4, #0x58]          ; 02242CE4 580094e5
	orr      r0, r0, #1               ; 02242CE8 010080e3
	str      r0, [r4, #0x58]          ; 02242CEC 580084e5
.loc_02242CF0:
	ldr      r0, [r4, #0x58]          ; 02242CF0 580094e5
	tst      r0, #4                   ; 02242CF4 040010e3
	bne      .loc_02242DFC            ; 02242CF8 3f00001a
	ldrh     r0, [r5]                 ; 02242CFC b000d5e1
	tst      r0, #1                   ; 02242D00 010010e3
	beq      .loc_02242DFC            ; 02242D04 3c00000a
	ldr      r0, [r4, #0x5c]          ; 02242D08 5c0094e5
	bl       CanvasClear              ; 02242D0C 6f19f9eb
	ldr      r0, [r4, #0x70]          ; 02242D10 700094e5
	ldr      r1, [r6, #4]             ; 02242D14 041096e5
	bl       MsgGetString             ; 02242D18 d38af9eb
	mov      r8, #0                   ; 02242D1C 0080a0e3
	ldr      r7, [r4, #0x5c]          ; 02242D20 5c7094e5
	mvn      sb, #0                   ; 02242D24 0090e0e3
	str      sb, [sp]                 ; 02242D28 00908de5
	str      r0, [sp, #4]             ; 02242D2C 04008de5
	mov      r0, r7                   ; 02242D30 0700a0e1
	mov      r1, r8                   ; 02242D34 0810a0e1
	mov      r2, r8                   ; 02242D38 0820a0e1
	mov      r3, r8                   ; 02242D3C 0830a0e1
	bl       CanvasDrawText           ; 02242D40 4d19f9eb
	mov      r0, r7                   ; 02242D44 0700a0e1
	bl       CanvasUpload             ; 02242D48 5519f9eb
	ldr      r0, [r4, #0x5c]          ; 02242D4C 5c0094e5
	add      r0, r0, #0x50            ; 02242D50 500080e2
	bl       CanvasClear              ; 02242D54 5d19f9eb
	ldr      r0, [r4, #0x74]          ; 02242D58 740094e5
	ldr      r1, [r6, #0x24]          ; 02242D5C 241096e5
	bl       MsgGetString             ; 02242D60 c18af9eb
	ldr      r7, [r4, #0x5c]          ; 02242D64 5c7094e5
	mov      r1, r8                   ; 02242D68 0810a0e1
	str      sb, [sp]                 ; 02242D6C 00908de5
	str      r0, [sp, #4]             ; 02242D70 04008de5
	add      r0, r7, #0x50            ; 02242D74 500087e2
	mov      r2, r8                   ; 02242D78 0820a0e1
	mov      r3, r8                   ; 02242D7C 0830a0e1
	bl       CanvasDrawText           ; 02242D80 3d19f9eb
	add      r0, r7, #0x50            ; 02242D84 500087e2
	bl       CanvasUpload             ; 02242D88 4519f9eb
	mov      r0, #2                   ; 02242D8C 0200a0e3
	str      r0, [sp]                 ; 02242D90 00008de5
	mov      r0, r8                   ; 02242D94 0800a0e1
	ldrsb    r2, [r6, #0x1a]          ; 02242D98 da21d6e1
	ldrsb    r1, [r6, #0x19]          ; 02242D9C d911d6e1
	mov      r3, #3                   ; 02242DA0 0330a0e3
	add      r1, r2, r1               ; 02242DA4 011082e0
	asr      r2, r1, #0x1f            ; 02242DA8 c12fa0e1
	bl       Sub_020A5168             ; 02242DAC ed88f9eb
	mov      r0, r8                   ; 02242DB0 0800a0e1
	bl       MsgNameSlotPtr           ; 02242DB4 fa88f9eb
	mov      r7, r0                   ; 02242DB8 0070a0e1
	ldr      r0, [r4, #0x5c]          ; 02242DBC 5c0094e5
	add      r0, r0, #0xf0            ; 02242DC0 f00080e2
	bl       CanvasClear              ; 02242DC4 4119f9eb
	ldr      sl, [r4, #0x5c]          ; 02242DC8 5ca094e5
	mov      r1, r8                   ; 02242DCC 0810a0e1
	str      sb, [sp]                 ; 02242DD0 00908de5
	str      r7, [sp, #4]             ; 02242DD4 04708de5
	add      r0, sl, #0xf0            ; 02242DD8 f0008ae2
	mov      r2, r8                   ; 02242DDC 0820a0e1
	mov      r3, r8                   ; 02242DE0 0830a0e1
	bl       CanvasDrawText           ; 02242DE4 2419f9eb
	add      r0, sl, #0xf0            ; 02242DE8 f0008ae2
	bl       CanvasUpload             ; 02242DEC 2c19f9eb
	ldr      r0, [r4, #0x58]          ; 02242DF0 580094e5
	orr      r0, r0, #4               ; 02242DF4 040080e3
	str      r0, [r4, #0x58]          ; 02242DF8 580084e5
.loc_02242DFC:
	ldr      r0, [r4, #0x58]          ; 02242DFC 580094e5
	tst      r0, #8                   ; 02242E00 080010e3
	bne      .loc_02242E88            ; 02242E04 1f00001a
	ldrh     r0, [r5]                 ; 02242E08 b000d5e1
	tst      r0, #2                   ; 02242E0C 020010e3
	beq      .loc_02242E88            ; 02242E10 1c00000a
	ldr      r0, [r4, #0x60]          ; 02242E14 600094e5
	cmn      r0, #1                   ; 02242E18 010070e3
	beq      .loc_02242E24            ; 02242E1C 0000000a
	bl       ObjDestroy               ; 02242E20 df07f9eb
.loc_02242E24:
	mov      r7, #0                   ; 02242E24 0070a0e3
	ldr      r0, [r4, #0x64]          ; 02242E28 640094e5
	mov      r1, r7                   ; 02242E2C 0710a0e1
	bl       ObjSetAnim               ; 02242E30 3208f9eb
	; ptr 0x02260C64
	ldr      r0, [pc, #0x68]          ; 02242E34 68009fe5
	mov      r8, #0x63                ; 02242E38 6380a0e3
	ldrsh    r2, [r0, #0xda]          ; 02242E3C fa2dd0e1
	mov      r3, r7                   ; 02242E40 0730a0e1
	mov      r1, #1                   ; 02242E44 0110a0e3
	lsl      r2, r2, #3               ; 02242E48 8221a0e1
	add      r2, r2, #0xc8            ; 02242E4C c82082e2
	str      r2, [sp]                 ; 02242E50 00208de5
	ldrsh    r0, [r0, #0xdc]          ; 02242E54 fc0dd0e1
	mov      r2, #2                   ; 02242E58 0220a0e3
	lsl      r0, r0, #3               ; 02242E5C 8001a0e1
	add      r0, r0, #0x18            ; 02242E60 180080e2
	stmib    sp, {r0, r7}             ; 02242E64 81008de9
	str      r8, [sp, #0xc]           ; 02242E68 0c808de5
	str      r7, [sp, #0x10]          ; 02242E6C 10708de5
	ldr      r0, [r6, #8]             ; 02242E70 080096e5
	bl       Sub_022482B0             ; 02242E74 0d1500eb
	str      r0, [r4, #0x60]          ; 02242E78 600084e5
	ldr      r0, [r4, #0x58]          ; 02242E7C 580094e5
	orr      r0, r0, #8               ; 02242E80 080080e3
	str      r0, [r4, #0x58]          ; 02242E84 580084e5
.loc_02242E88:
	ldrsh    r1, [r5, #2]             ; 02242E88 f210d5e1
	mov      r0, #1                   ; 02242E8C 0100a0e3
	strh     r1, [r4, #0x6e]          ; 02242E90 be16c4e1
	add      sp, sp, #0x14            ; 02242E94 14d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02242E98 f887bde8
	.word    0x02260D3C          ; 02242E9C
	.word    0x0000105F          ; 02242EA0
	.word    0x02260C64          ; 02242EA4


Sub_02242EA8::
; General logic (not yet identified)
; arm at 0x02242EA8, 0x14C bytes
; calls: Thunk_02240CA8, Sub_02243620
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02242EA8 f8402de9
	bl       Thunk_02240CA8           ; 02242EAC 7df7ffeb
	mov      r5, #0xe                 ; 02242EB0 0e50a0e3
	mov      r6, #1                   ; 02242EB4 0160a0e3
	mov      r4, r0                   ; 02242EB8 0040a0e1
	mov      r2, #0                   ; 02242EBC 0020a0e3
	mov      r0, r6                   ; 02242EC0 0600a0e1
	mov      r1, r5                   ; 02242EC4 0510a0e1
	str      r2, [r4, #0x58]          ; 02242EC8 582084e5
	bl       Memcpy_020A5950          ; 02242ECC 9f8af9eb
	sub      r1, r5, #0xf             ; 02242ED0 0f1045e2
	str      r0, [r4, #0x7c]          ; 02242ED4 7c0084e5
	cmp      r0, r1                   ; 02242ED8 010050e1
	bne      .loc_02242F04            ; 02242EDC 0800001a
	bl       MsgAllocSlot             ; 02242EE0 b88af9eb
	mov      r1, r6                   ; 02242EE4 0610a0e1
	mov      r2, r5                   ; 02242EE8 0520a0e1
	mov      r3, r6                   ; 02242EEC 0630a0e1
	str      r0, [r4, #0x7c]          ; 02242EF0 7c0084e5
	bl       MsgLoadPack              ; 02242EF4 d789f9eb
	ldr      r0, [r4, #0x58]          ; 02242EF8 580094e5
	orr      r0, r0, #0x20            ; 02242EFC 200080e3
	str      r0, [r4, #0x58]          ; 02242F00 580084e5
.loc_02242F04:
	mov      r6, #1                   ; 02242F04 0160a0e3
	mov      r5, #0x11                ; 02242F08 1150a0e3
	mov      r0, r6                   ; 02242F0C 0600a0e1
	mov      r1, r5                   ; 02242F10 0510a0e1
	bl       Memcpy_020A5950          ; 02242F14 8d8af9eb
	sub      r1, r5, #0x12            ; 02242F18 121045e2
	str      r0, [r4, #0x80]          ; 02242F1C 800084e5
	cmp      r0, r1                   ; 02242F20 010050e1
	bne      .loc_02242F4C            ; 02242F24 0800001a
	bl       MsgAllocSlot             ; 02242F28 a68af9eb
	mov      r1, r6                   ; 02242F2C 0610a0e1
	mov      r3, r6                   ; 02242F30 0630a0e1
	str      r0, [r4, #0x80]          ; 02242F34 800084e5
	mov      r2, #0xf                 ; 02242F38 0f20a0e3
	bl       MsgLoadPack              ; 02242F3C c589f9eb
	ldr      r0, [r4, #0x58]          ; 02242F40 580094e5
	orr      r0, r0, #0x40            ; 02242F44 400080e3
	str      r0, [r4, #0x58]          ; 02242F48 580084e5
.loc_02242F4C:
	mov      r7, #1                   ; 02242F4C 0170a0e3
	mov      r0, r7                   ; 02242F50 0700a0e1
	bl       Sub_02080EAC             ; 02242F54 d4f7f8eb
	mov      r6, #0                   ; 02242F58 0060a0e3
	strh     r0, [r4, #0x6c]          ; 02242F5C bc06c4e1
	mov      r0, r6                   ; 02242F60 0600a0e1
	bl       Sub_02080EAC             ; 02242F64 d0f7f8eb
	strh     r0, [r4, #0x6e]          ; 02242F68 be06c4e1
	mov      r0, r6                   ; 02242F6C 0600a0e1
	mov      r1, r7                   ; 02242F70 0710a0e1
	bl       Sub_02080E48             ; 02242F74 b3f7f8eb
	mov      r0, r7                   ; 02242F78 0700a0e1
	mov      r1, r7                   ; 02242F7C 0710a0e1
	bl       Sub_02080E48             ; 02242F80 b0f7f8eb
	mov      r0, r6                   ; 02242F84 0600a0e1
	bl       ResourceRefAcquire       ; 02242F88 6717f9eb
	mov      r5, #0x42                ; 02242F8C 4250a0e3
	mov      r0, r5                   ; 02242F90 0500a0e1
	bl       ImageLoad                ; 02242F94 6314f9eb
	mov      r0, r5                   ; 02242F98 0500a0e1
	bl       Sub_02088154             ; 02242F9C 6c14f9eb
	mov      r1, r0                   ; 02242FA0 0010a0e1
	mov      r0, r7                   ; 02242FA4 0700a0e1
	bl       Sub_02080E48             ; 02242FA8 a6f7f8eb
	strh     r0, [r4, #0x70]          ; 02242FAC b007c4e1
	mov      r0, r5                   ; 02242FB0 0500a0e1
	bl       Sub_02088154             ; 02242FB4 6614f9eb
	mov      r1, r0                   ; 02242FB8 0010a0e1
	mov      r0, r6                   ; 02242FBC 0600a0e1
	bl       Sub_02080E48             ; 02242FC0 a0f7f8eb
	mov      r1, r6                   ; 02242FC4 0610a0e1
	strh     r0, [r4, #0x72]          ; 02242FC8 b207c4e1
	; ptr 0x02260CEC
	ldr      r0, [pc, #0x1c]          ; 02242FCC 1c009fe5
	bl       Sub_02243620             ; 02242FD0 920100eb
	str      r0, [r4, #0x5c]          ; 02242FD4 5c0084e5
	sub      r0, r5, #0x43            ; 02242FD8 430045e2
	str      r0, [r4, #0x60]          ; 02242FDC 600084e5
	str      r0, [r4, #0x64]          ; 02242FE0 640084e5
	str      r0, [r4, #0x68]          ; 02242FE4 680084e5
	strh     r0, [r4, #0x74]          ; 02242FE8 b407c4e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02242FEC f880bde8
	.word    0x02260CEC          ; 02242FF0


Sub_02242FF4::
; General logic (not yet identified)
; arm at 0x02242FF4, 0x120 bytes
; calls: Thunk_02240CA8, Memcpy_0224372C, Sub_022434F8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02242FF4 38402de9
	bl       Thunk_02240CA8           ; 02242FF8 2af7ffeb
	mov      r4, r0                   ; 02242FFC 0040a0e1
	ldr      r0, [r4, #0x58]          ; 02243000 580094e5
	tst      r0, #0x20                ; 02243004 200010e3
	beq      .loc_02243020            ; 02243008 0400000a
	ldr      r0, [r4, #0x7c]          ; 0224300C 7c0094e5
	bl       MsgFreeSlot              ; 02243010 008af9eb
	ldr      r0, [r4, #0x58]          ; 02243014 580094e5
	bic      r0, r0, #0x20            ; 02243018 2000c0e3
	str      r0, [r4, #0x58]          ; 0224301C 580084e5
.loc_02243020:
	ldr      r0, [r4, #0x58]          ; 02243020 580094e5
	tst      r0, #0x40                ; 02243024 400010e3
	beq      .loc_02243040            ; 02243028 0400000a
	ldr      r0, [r4, #0x80]          ; 0224302C 800094e5
	bl       MsgFreeSlot              ; 02243030 f889f9eb
	ldr      r0, [r4, #0x58]          ; 02243034 580094e5
	bic      r0, r0, #0x40            ; 02243038 4000c0e3
	str      r0, [r4, #0x58]          ; 0224303C 580084e5
.loc_02243040:
	ldr      r0, [r4, #0x60]          ; 02243040 600094e5
	mvn      r5, #0                   ; 02243044 0050e0e3
	cmp      r0, r5                   ; 02243048 050050e1
	beq      .loc_02243058            ; 0224304C 0100000a
	bl       ObjDestroy               ; 02243050 5307f9eb
	str      r5, [r4, #0x60]          ; 02243054 605084e5
.loc_02243058:
	ldr      r0, [r4, #0x64]          ; 02243058 640094e5
	mvn      r5, #0                   ; 0224305C 0050e0e3
	cmp      r0, r5                   ; 02243060 050050e1
	beq      .loc_02243070            ; 02243064 0100000a
	bl       ObjDestroy               ; 02243068 4d07f9eb
	str      r5, [r4, #0x64]          ; 0224306C 645084e5
.loc_02243070:
	ldr      r0, [r4, #0x68]          ; 02243070 680094e5
	mvn      r5, #0                   ; 02243074 0050e0e3
	cmp      r0, r5                   ; 02243078 050050e1
	beq      .loc_02243088            ; 0224307C 0100000a
	bl       ObjDestroy               ; 02243080 4707f9eb
	str      r5, [r4, #0x68]          ; 02243084 685084e5
.loc_02243088:
	; ptr 0x02260CEC
	ldr      r5, [pc, #0x78]          ; 02243088 78509fe5
	ldr      r0, [r4, #0x5c]          ; 0224308C 5c0094e5
	mov      r1, r5                   ; 02243090 0510a0e1
	bl       Memcpy_0224372C          ; 02243094 a40100eb
	mov      r0, r5                   ; 02243098 0500a0e1
	mov      r1, #1                   ; 0224309C 0110a0e3
	mov      r2, #0                   ; 022430A0 0020a0e3
	bl       Sub_022434F8             ; 022430A4 130100eb
	ldr      r5, [r4, #0x5c]          ; 022430A8 5c5094e5
	cmp      r5, #0                   ; 022430AC 000055e3
	beq      .loc_022430B8            ; 022430B0 0000000a
	bl       AllocCountDec            ; 022430B4 1ddcf8eb
.loc_022430B8:
	ldr      r0, [pc, #0x4c]          ; 022430B8 4c009fe5
	mov      r1, r5                   ; 022430BC 0510a0e1
	ldr      r0, [r0]                 ; 022430C0 000090e5
	bl       HeapFree                 ; 022430C4 8c95f7eb
	mov      r5, #0                   ; 022430C8 0050a0e3
	; ptr 0x02260D14
	ldr      r0, [pc, #0x3c]          ; 022430CC 3c009fe5
	mov      r1, r5                   ; 022430D0 0510a0e1
	mov      r2, r5                   ; 022430D4 0520a0e1
	bl       Sub_022434F8             ; 022430D8 060100eb
	mov      r0, r5                   ; 022430DC 0500a0e1
	bl       ResourceRefRelease       ; 022430E0 2f17f9eb
	mov      r0, #0x42                ; 022430E4 4200a0e3
	bl       ImageFree                ; 022430E8 1614f9eb
	ldrh     r1, [r4, #0x6c]          ; 022430EC bc16d4e1
	mov      r0, #1                   ; 022430F0 0100a0e3
	bl       Sub_02080ED8             ; 022430F4 77f7f8eb
	ldrh     r1, [r4, #0x6e]          ; 022430F8 be16d4e1
	mov      r0, r5                   ; 022430FC 0500a0e1
	bl       Sub_02080ED8             ; 02243100 74f7f8eb
	pop      {r3, r4, r5, pc}         ; 02243104 3880bde8
	.word    0x02260CEC          ; 02243108
	.word    0x02173614          ; 0224310C
	.word    0x02260D14          ; 02243110


Sub_02243114::
; General logic (not yet identified)
; arm at 0x02243114, 0x3E4 bytes
; calls: Thunk_02240CA8, Sub_022435C4, Sub_022482B0, Sub_02248368
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 02243114 f0432de9
	sub      sp, sp, #0x14            ; 02243118 14d04de2
	mov      r4, #0                   ; 0224311C 0040a0e3
	bl       Thunk_02240CA8           ; 02243120 e0f6ffeb
	mov      r6, r0                   ; 02243124 0060a0e1
	ldr      r7, [r6, #0x4c]          ; 02243128 4c7096e5
	ldrsh    r0, [r6, #0x74]          ; 0224312C f407d6e1
	ldrsh    r1, [r7, #2]             ; 02243130 f210d7e1
	cmp      r1, r0                   ; 02243134 000051e1
	ldreq    r1, [r7, #4]             ; 02243138 04109705
	ldreq    r0, [r6, #0x78]          ; 0224313C 78009605
	cmpeq    r1, r0                   ; 02243140 00005101
	ldrne    r0, [r6, #0x58]          ; 02243144 58009615
	bicne    r0, r0, #0x1c            ; 02243148 1c00c013
	strne    r0, [r6, #0x58]          ; 0224314C 58008615
	ldrsh    r0, [r7, #2]             ; 02243150 f200d7e1
	bl       Memcpy_0210FE04          ; 02243154 2a33fbeb
	movs     r8, r0                   ; 02243158 0080b0e1
	bne      .loc_022431BC            ; 0224315C 1600001a
	ldr      r0, [r6, #0x5c]          ; 02243160 5c0096e5
	bl       CanvasClear              ; 02243164 5918f9eb
	ldr      r0, [r6, #0x5c]          ; 02243168 5c0096e5
	bl       CanvasUpload             ; 0224316C 4c18f9eb
	ldr      r0, [r6, #0x5c]          ; 02243170 5c0096e5
	add      r0, r0, #0x50            ; 02243174 500080e2
	bl       CanvasClear              ; 02243178 5418f9eb
	ldr      r0, [r6, #0x5c]          ; 0224317C 5c0096e5
	add      r0, r0, #0x50            ; 02243180 500080e2
	bl       CanvasUpload             ; 02243184 4618f9eb
	ldr      r0, [r6, #0x5c]          ; 02243188 5c0096e5
	add      r0, r0, #0xf0            ; 0224318C f00080e2
	bl       CanvasClear              ; 02243190 4e18f9eb
	ldr      r0, [r6, #0x5c]          ; 02243194 5c0096e5
	add      r0, r0, #0xf0            ; 02243198 f00080e2
	bl       CanvasUpload             ; 0224319C 4018f9eb
	ldr      r0, [r6, #0x60]          ; 022431A0 600096e5
	mvn      r4, #0                   ; 022431A4 0040e0e3
	cmp      r0, r4                   ; 022431A8 040050e1
	beq      .loc_022434C8            ; 022431AC c500000a
	bl       ObjDestroy               ; 022431B0 fb06f9eb
	str      r4, [r6, #0x60]          ; 022431B4 604086e5
	b        .loc_022434C8            ; 022431B8 c20000ea
.loc_022431BC:
	ldr      r0, [r6, #0x58]          ; 022431BC 580096e5
	tst      r0, #1                   ; 022431C0 010010e3
	bne      .loc_02243284            ; 022431C4 2e00001a
	ldrh     r2, [r6, #0x70]          ; 022431C8 b027d6e1
	mov      r5, #1                   ; 022431CC 0150a0e3
	mov      sb, #0xb                 ; 022431D0 0b90a0e3
	; ptr 0x02260CEC
	ldr      r0, [pc, #0x308]         ; 022431D4 08039fe5
	mov      r1, r5                   ; 022431D8 0510a0e1
	mov      r3, sb                   ; 022431DC 0930a0e1
	bl       Sub_022435C4             ; 022431E0 f70000eb
	ldrh     r2, [r6, #0x72]          ; 022431E4 b227d6e1
	; ptr 0x02260D14
	ldr      r0, [pc, #0x2f8]         ; 022431E8 f8029fe5
	mov      r1, r4                   ; 022431EC 0410a0e1
	mov      r3, sb                   ; 022431F0 0930a0e1
	bl       Sub_022435C4             ; 022431F4 f20000eb
	ldr      r0, [pc, #0x2ec]         ; 022431F8 ec029fe5
	bl       Format_021064D8          ; 022431FC b50cfbeb
	ldr      sb, [r6, #0x5c]          ; 02243200 5c9096e5
	sub      r1, r4, #1               ; 02243204 011044e2
	str      r1, [sp]                 ; 02243208 00108de5
	str      r0, [sp, #4]             ; 0224320C 04008de5
	add      r0, sb, #0xa0            ; 02243210 a00089e2
	mov      r1, r4                   ; 02243214 0410a0e1
	mov      r2, r4                   ; 02243218 0420a0e1
	mov      r3, r4                   ; 0224321C 0430a0e1
	bl       CanvasDrawText           ; 02243220 1518f9eb
	add      r0, sb, #0xa0            ; 02243224 a00089e2
	bl       CanvasUpload             ; 02243228 1d18f9eb
	; ptr 0x02260C64
	ldr      r1, [pc, #0x2bc]         ; 0224322C bc129fe5
	mov      sb, #2                   ; 02243230 0290a0e3
	ldrsh    r2, [r1, #0x8a]          ; 02243234 fa28d1e1
	mov      r3, #0x64                ; 02243238 6430a0e3
	mov      r0, #0x4d                ; 0224323C 4d00a0e3
	lsl      r2, r2, #3               ; 02243240 8221a0e1
	add      r2, r2, #0x68            ; 02243244 682082e2
	str      r2, [sp]                 ; 02243248 00208de5
	ldrsh    ip, [r1, #0x8c]          ; 0224324C fcc8d1e1
	mov      r1, r5                   ; 02243250 0510a0e1
	mov      r2, r5                   ; 02243254 0520a0e1
	lsl      r5, ip, #3               ; 02243258 8c51a0e1
	sub      r5, r5, #0x16            ; 0224325C 165045e2
	stmib    sp, {r5, sb}             ; 02243260 20028de9
	str      r3, [sp, #0xc]           ; 02243264 0c308de5
	str      r4, [sp, #0x10]          ; 02243268 10408de5
	mov      r3, r4                   ; 0224326C 0430a0e1
	bl       Sub_022482B0             ; 02243270 0e1400eb
	str      r0, [r6, #0x64]          ; 02243274 640086e5
	ldr      r0, [r6, #0x58]          ; 02243278 580096e5
	orr      r0, r0, #1               ; 0224327C 010080e3
	str      r0, [r6, #0x58]          ; 02243280 580086e5
.loc_02243284:
	ldr      r0, [r6, #0x58]          ; 02243284 580096e5
	tst      r0, #4                   ; 02243288 040010e3
	bne      .loc_022433C4            ; 0224328C 4c00001a
	ldrh     r0, [r7]                 ; 02243290 b000d7e1
	tst      r0, #1                   ; 02243294 010010e3
	beq      .loc_022433C4            ; 02243298 4900000a
	ldr      r0, [r6, #0x5c]          ; 0224329C 5c0096e5
	bl       CanvasClear              ; 022432A0 0a18f9eb
	ldr      r0, [r6, #0x7c]          ; 022432A4 7c0096e5
	ldr      r1, [r8, #4]             ; 022432A8 041098e5
	bl       MsgGetString             ; 022432AC 6e89f9eb
	ldr      r5, [r6, #0x5c]          ; 022432B0 5c5096e5
	mvn      sb, #0                   ; 022432B4 0090e0e3
	str      sb, [sp]                 ; 022432B8 00908de5
	str      r0, [sp, #4]             ; 022432BC 04008de5
	mov      r0, r5                   ; 022432C0 0500a0e1
	mov      r1, r4                   ; 022432C4 0410a0e1
	mov      r2, r4                   ; 022432C8 0420a0e1
	mov      r3, r4                   ; 022432CC 0430a0e1
	bl       CanvasDrawText           ; 022432D0 e917f9eb
	mov      r0, r5                   ; 022432D4 0500a0e1
	bl       CanvasUpload             ; 022432D8 f117f9eb
	ldr      r0, [r6, #0x5c]          ; 022432DC 5c0096e5
	add      r0, r0, #0x50            ; 022432E0 500080e2
	bl       CanvasClear              ; 022432E4 f917f9eb
	ldr      r0, [r6, #0x80]          ; 022432E8 800096e5
	ldr      r1, [r8, #0x10]          ; 022432EC 101098e5
	bl       MsgGetString             ; 022432F0 5d89f9eb
	ldr      r5, [r6, #0x5c]          ; 022432F4 5c5096e5
	mov      r1, r4                   ; 022432F8 0410a0e1
	str      sb, [sp]                 ; 022432FC 00908de5
	str      r0, [sp, #4]             ; 02243300 04008de5
	add      r0, r5, #0x50            ; 02243304 500085e2
	mov      r2, r4                   ; 02243308 0420a0e1
	mov      r3, r4                   ; 0224330C 0430a0e1
	bl       CanvasDrawText           ; 02243310 d917f9eb
	add      r0, r5, #0x50            ; 02243314 500085e2
	bl       CanvasUpload             ; 02243318 e117f9eb
	ldr      r0, [r7, #4]             ; 0224331C 040097e5
	cmp      r0, #0                   ; 02243320 000050e3
	bne      .loc_02243350            ; 02243324 0900001a
	mov      r0, #0x2d                ; 02243328 2d00a0e3
	bl       MsgGetStringBank7        ; 0224332C 500cfbeb
	mov      r1, r0                   ; 02243330 0010a0e1
	mov      r0, r4                   ; 02243334 0400a0e1
	bl       MsgNameSlotSet           ; 02243338 7f87f9eb
	mov      r1, r0                   ; 0224333C 0010a0e1
	; ptr 0x022610AC
	ldr      r0, [pc, #0x1ac]         ; 02243340 ac019fe5
	mov      r2, #2                   ; 02243344 0220a0e3
	bl       MsgExpandEscapes         ; 02243348 7c85f9eb
	b        .loc_02243374            ; 0224334C 080000ea
.loc_02243350:
	ldrsh    r1, [r7, #2]             ; 02243350 f210d7e1
	bl       Sub_02248368             ; 02243354 031400eb
	mov      r1, r0                   ; 02243358 0010a0e1
	mov      r5, #2                   ; 0224335C 0250a0e3
	mov      r0, r4                   ; 02243360 0400a0e1
	asr      r2, r1, #0x1f            ; 02243364 c12fa0e1
	mov      r3, #3                   ; 02243368 0330a0e3
	str      r5, [sp]                 ; 0224336C 00508de5
	bl       Sub_020A5168             ; 02243370 7c87f9eb
.loc_02243374:
	mov      r0, r4                   ; 02243374 0400a0e1
	bl       MsgNameSlotPtr           ; 02243378 8987f9eb
	mov      r5, r0                   ; 0224337C 0050a0e1
	ldr      r0, [r6, #0x5c]          ; 02243380 5c0096e5
	add      r0, r0, #0xf0            ; 02243384 f00080e2
	bl       CanvasClear              ; 02243388 d017f9eb
	mov      r1, #0                   ; 0224338C 0010a0e3
	ldr      r4, [r6, #0x5c]          ; 02243390 5c4096e5
	mvn      r0, #0                   ; 02243394 0000e0e3
	str      r0, [sp]                 ; 02243398 00008de5
	mov      r2, r1                   ; 0224339C 0120a0e1
	mov      r3, r1                   ; 022433A0 0130a0e1
	add      r0, r4, #0xf0            ; 022433A4 f00084e2
	str      r5, [sp, #4]             ; 022433A8 04508de5
	bl       CanvasDrawText           ; 022433AC b217f9eb
	add      r0, r4, #0xf0            ; 022433B0 f00084e2
	bl       CanvasUpload             ; 022433B4 ba17f9eb
	ldr      r0, [r6, #0x58]          ; 022433B8 580096e5
	orr      r0, r0, #4               ; 022433BC 040080e3
	str      r0, [r6, #0x58]          ; 022433C0 580086e5
.loc_022433C4:
	ldr      r0, [r6, #0x58]          ; 022433C4 580096e5
	tst      r0, #8                   ; 022433C8 080010e3
	bne      .loc_022434C8            ; 022433CC 3d00001a
	ldrh     r0, [r7]                 ; 022433D0 b000d7e1
	tst      r0, #2                   ; 022433D4 020010e3
	beq      .loc_022434C8            ; 022433D8 3a00000a
	ldr      r0, [r6, #0x60]          ; 022433DC 600096e5
	cmn      r0, #1                   ; 022433E0 010070e3
	beq      .loc_022433EC            ; 022433E4 0000000a
	bl       ObjDestroy               ; 022433E8 6d06f9eb
.loc_022433EC:
	; ptr 0x02260C64
	ldr      r0, [pc, #0xfc]          ; 022433EC fc009fe5
	mov      r4, #2                   ; 022433F0 0240a0e3
	ldrsh    r1, [r0, #0x8a]          ; 022433F4 fa18d0e1
	mov      r3, #0                   ; 022433F8 0030a0e3
	mov      r5, #0x63                ; 022433FC 6350a0e3
	lsl      r1, r1, #3               ; 02243400 8111a0e1
	add      r1, r1, #0xc8            ; 02243404 c81081e2
	str      r1, [sp]                 ; 02243408 00108de5
	ldrsh    r0, [r0, #0x8c]          ; 0224340C fc08d0e1
	mov      r2, r4                   ; 02243410 0420a0e1
	mov      r1, #1                   ; 02243414 0110a0e3
	lsl      r0, r0, #3               ; 02243418 8001a0e1
	add      r0, r0, #0x18            ; 0224341C 180080e2
	stmib    sp, {r0, r3}             ; 02243420 09008de9
	str      r5, [sp, #0xc]           ; 02243424 0c508de5
	str      r3, [sp, #0x10]          ; 02243428 10308de5
	ldr      r0, [r8, #8]             ; 0224342C 080098e5
	bl       Sub_022482B0             ; 02243430 9e1300eb
	str      r0, [r6, #0x60]          ; 02243434 600086e5
	ldr      r0, [r6, #0x68]          ; 02243438 680096e5
	sub      r1, r4, #3               ; 0224343C 031044e2
	cmp      r0, r1                   ; 02243440 010050e1
	beq      .loc_02243454            ; 02243444 0200000a
	bl       ObjDestroy               ; 02243448 5506f9eb
	sub      r0, r4, #3               ; 0224344C 030044e2
	str      r0, [r6, #0x68]          ; 02243450 680086e5
.loc_02243454:
	ldr      r0, [r7, #4]             ; 02243454 040097e5
	cmp      r0, #0                   ; 02243458 000050e3
	beq      .loc_022434BC            ; 0224345C 1600000a
	ldrsh    r0, [r0, #0xc]           ; 02243460 fc00d0e1
	bl       SpeciesGetInfo           ; 02243464 dba4f9eb
	; ptr 0x02260C64
	ldr      r1, [pc, #0x80]          ; 02243468 80109fe5
	mov      r2, #0                   ; 0224346C 0020a0e3
	ldrsh    r3, [r1, #0xb2]          ; 02243470 f23bd1e1
	mov      r5, #5                   ; 02243474 0550a0e3
	mov      r4, #0x63                ; 02243478 6340a0e3
	lsl      r3, r3, #3               ; 0224347C 8331a0e1
	add      r3, r3, #0x20            ; 02243480 203083e2
	str      r3, [sp]                 ; 02243484 00308de5
	ldrsh    r8, [r1, #0xb4]          ; 02243488 f48bd1e1
	mov      r3, r2                   ; 0224348C 0230a0e1
	mov      r1, #1                   ; 02243490 0110a0e3
	lsl      r8, r8, #3               ; 02243494 8881a0e1
	add      r8, r8, #0x18            ; 02243498 188088e2
	str      r8, [sp, #4]             ; 0224349C 04808de5
	str      r5, [sp, #8]             ; 022434A0 08508de5
	str      r4, [sp, #0xc]           ; 022434A4 0c408de5
	str      r2, [sp, #0x10]          ; 022434A8 10208de5
	ldr      r0, [r0, #4]             ; 022434AC 040090e5
	ldrsh    r0, [r0]                 ; 022434B0 f000d0e1
	bl       Sub_022482B0             ; 022434B4 7d1300eb
	str      r0, [r6, #0x68]          ; 022434B8 680086e5
.loc_022434BC:
	ldr      r0, [r6, #0x58]          ; 022434BC 580096e5
	orr      r0, r0, #8               ; 022434C0 080080e3
	str      r0, [r6, #0x58]          ; 022434C4 580086e5
.loc_022434C8:
	ldrsh    r1, [r7, #2]             ; 022434C8 f210d7e1
	mov      r0, #1                   ; 022434CC 0100a0e3
	strh     r1, [r6, #0x74]          ; 022434D0 b417c6e1
	ldr      r1, [r7, #4]             ; 022434D4 041097e5
	str      r1, [r6, #0x78]          ; 022434D8 781086e5
	add      sp, sp, #0x14            ; 022434DC 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 022434E0 f083bde8
	.word    0x02260CEC          ; 022434E4
	.word    0x02260D14          ; 022434E8
	.word    0x0000105F          ; 022434EC
	.word    0x02260C64          ; 022434F0
	.word    0x022610AC          ; 022434F4


Sub_022434F8::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022434F8, 0xCC bytes
; called from 8 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 022434F8 f8472de9
	sub      sp, sp, #0xc             ; 022434FC 0cd04de2
	mov      r6, r0                   ; 02243500 0060a0e1
	ldrsh    r0, [r6]                 ; 02243504 f000d6e1
	mov      r5, r2                   ; 02243508 0250a0e1
	cmn      r0, #1                   ; 0224350C 010070e3
	beq      .loc_0224353C            ; 02243510 0900000a
	ldrsh    r3, [r6, #0xa]           ; 02243514 fa30d6e1
	mov      r2, #0                   ; 02243518 0020a0e3
	mov      r0, #1                   ; 0224351C 0100a0e3
	str      r3, [sp]                 ; 02243520 00308de5
	ldrsh    r3, [r6, #0xc]           ; 02243524 fc30d6e1
	str      r3, [sp, #4]             ; 02243528 04308de5
	str      r2, [sp, #8]             ; 0224352C 08208de5
	ldrsh    r2, [r6, #2]             ; 02243530 f220d6e1
	ldrsh    r3, [r6, #4]             ; 02243534 f430d6e1
	bl       GfxDrawClipped           ; 02243538 ede7f8eb
.loc_0224353C:
	ldrsh    r0, [r6, #0xe]           ; 0224353C fe00d6e1
	mov      r4, #0                   ; 02243540 0040a0e3
	cmp      r0, #0                   ; 02243544 000050e3
	addle    sp, sp, #0xc             ; 02243548 0cd08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0224354C f887bdd8
	mov      sb, r4                   ; 02243550 0490a0e1
	mov      r8, #1                   ; 02243554 0180a0e3
	mov      r7, #0xe                 ; 02243558 0e70a0e3
.loc_0224355C:
	mul      r3, r4, r7               ; 0224355C 940703e0
	ldr      ip, [r6, #0x10]          ; 02243560 10c096e5
	mov      r0, r8                   ; 02243564 0800a0e1
	add      lr, ip, r3               ; 02243568 03e08ce0
	ldrsh    r2, [lr, #4]             ; 0224356C f420dee1
	mov      r1, r5                   ; 02243570 0510a0e1
	str      r2, [sp]                 ; 02243574 00208de5
	ldrsh    r2, [lr, #6]             ; 02243578 f620dee1
	stmib    sp, {r2, sb}             ; 0224357C 04028de9
	ldrsh    sl, [ip, r3]             ; 02243580 f3a09ce1
	ldrsh    r2, [r6, #2]             ; 02243584 f220d6e1
	ldrsh    ip, [r6, #4]             ; 02243588 f4c0d6e1
	ldrsh    r3, [lr, #2]             ; 0224358C f230dee1
	add      r2, r2, sl               ; 02243590 0a2082e0
	lsl      r2, r2, #0x10            ; 02243594 0228a0e1
	add      r3, ip, r3               ; 02243598 03308ce0
	lsl      r3, r3, #0x10            ; 0224359C 0338a0e1
	asr      r2, r2, #0x10            ; 022435A0 4228a0e1
	asr      r3, r3, #0x10            ; 022435A4 4338a0e1
	bl       GfxDrawClipped           ; 022435A8 d1e7f8eb
	ldrsh    r0, [r6, #0xe]           ; 022435AC fe00d6e1
	add      r4, r4, #1               ; 022435B0 014084e2
	cmp      r4, r0                   ; 022435B4 000054e1
	blt      .loc_0224355C            ; 022435B8 e7ffffba
	add      sp, sp, #0xc             ; 022435BC 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 022435C0 f887bde8


Sub_022435C4::
; General logic (not yet identified)
; arm at 0x022435C4, 0x14 bytes
; calls: Sub_022435D8
; called from 7 known site(s)
	.arm
	push     {r3, lr}                 ; 022435C4 08402de9
	mov      ip, #7                   ; 022435C8 07c0a0e3
	str      ip, [sp]                 ; 022435CC 00c08de5
	bl       Sub_022435D8             ; 022435D0 000000eb
	pop      {r3, pc}                 ; 022435D4 0880bde8


Sub_022435D8::
; Leaf function (calls nothing)
; arm at 0x022435D8, 0x48 bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 022435D8 08402de9
	sub      sp, sp, #0x10            ; 022435DC 10d04de2
	ldrsh    lr, [r0]                 ; 022435E0 f0e0d0e1
	cmn      lr, #1                   ; 022435E4 01007ee3
	addeq    sp, sp, #0x10            ; 022435E8 10d08d02
	popeq    {r3, pc}                 ; 022435EC 0880bd08
	stm      sp, {r2, r3}             ; 022435F0 0c008de8
	add      r2, r0, #6               ; 022435F4 062080e2
	add      ip, r0, #2               ; 022435F8 02c080e2
	str      r2, [sp, #8]             ; 022435FC 08208de5
	mov      r2, r1                   ; 02243600 0120a0e1
	ldr      r0, [sp, #0x18]          ; 02243604 18009de5
	mov      r3, lr                   ; 02243608 0e30a0e1
	mov      r1, #1                   ; 0224360C 0110a0e3
	str      ip, [sp, #0xc]           ; 02243610 0cc08de5
	bl       Sub_02087A8C             ; 02243614 1c11f9eb
	add      sp, sp, #0x10            ; 02243618 10d08de2
	pop      {r3, pc}                 ; 0224361C 0880bde8


Sub_02243620::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02243620, 0x10C bytes
; called from 7 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02243620 f84f2de9
	sub      sp, sp, #0x30            ; 02243624 30d04de2
	mov      r8, r0                   ; 02243628 0080a0e1
	ldrsh    r2, [r8, #0xe]           ; 0224362C fe20d8e1
	mov      r7, r1                   ; 02243630 0170a0e1
	cmp      r2, #1                   ; 02243634 010052e3
	addlt    sp, sp, #0x30            ; 02243638 30d08db2
	movlt    r0, #0                   ; 0224363C 0000a0b3
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02243640 f88fbdb8
	mov      r0, #0x50                ; 02243644 5000a0e3
	mul      r1, r2, r0               ; 02243648 920001e0
	ldr      r0, [pc, #0xd4]          ; 0224364C d4009fe5
	mov      r2, #4                   ; 02243650 0420a0e3
	ldr      r0, [r0]                 ; 02243654 000090e5
	bl       HeapAlloc                ; 02243658 1b94f7eb
	movs     r6, r0                   ; 0224365C 0060b0e1
	beq      .loc_02243668            ; 02243660 0000000a
	bl       AllocCountInc            ; 02243664 abdaf8eb
.loc_02243668:
	ldrsh    r0, [r8, #0xe]           ; 02243668 fe00d8e1
	mov      r5, #0                   ; 0224366C 0050a0e3
	cmp      r0, #0                   ; 02243670 000050e3
	ble      .loc_0224371C            ; 02243674 280000da
	mov      r4, #1                   ; 02243678 0140a0e3
	mov      sl, r5                   ; 0224367C 05a0a0e1
	mvn      sb, #0                   ; 02243680 0090e0e3
	mov      fp, #0x50                ; 02243684 50b0a0e3
.loc_02243688:
	mov      r0, #0xe                 ; 02243688 0e00a0e3
	mul      ip, r5, r0               ; 0224368C 95000ce0
	str      r4, [sp]                 ; 02243690 00408de5
	str      r7, [sp, #4]             ; 02243694 04708de5
	ldr      r3, [r8, #0x10]          ; 02243698 103098e5
	mla      r0, r5, fp, r6           ; 0224369C 956b20e0
	add      r2, r3, ip               ; 022436A0 0c2083e0
	ldrsb    lr, [r2, #0xa]           ; 022436A4 dae0d2e1
	add      r1, sp, #0               ; 022436A8 00108de2
	str      lr, [sp, #8]             ; 022436AC 08e08de5
	ldrsb    lr, [r2, #0xb]           ; 022436B0 dbe0d2e1
	str      r4, [sp, #0x10]          ; 022436B4 10408de5
	str      lr, [sp, #0xc]           ; 022436B8 0ce08de5
	ldrsb    lr, [r2, #0xc]           ; 022436BC dce0d2e1
	str      sl, [sp, #0x18]          ; 022436C0 18a08de5
	str      lr, [sp, #0x14]          ; 022436C4 14e08de5
	ldrh     lr, [r2, #8]             ; 022436C8 b8e0d2e1
	strh     lr, [sp, #0x28]          ; 022436CC b8e2cde1
	strh     sb, [sp, #0x2e]          ; 022436D0 be92cde1
	str      sb, [sp, #0x1c]          ; 022436D4 1c908de5
	ldrsh    r3, [r3, ip]             ; 022436D8 fc3093e1
	ldrsh    ip, [r8, #2]             ; 022436DC f2c0d8e1
	add      r3, ip, r3               ; 022436E0 03308ce0
	strh     r3, [sp, #0x24]          ; 022436E4 b432cde1
	ldrsh    ip, [r8, #4]             ; 022436E8 f4c0d8e1
	ldrsh    r3, [r2, #2]             ; 022436EC f230d2e1
	add      r3, ip, r3               ; 022436F0 03308ce0
	strh     r3, [sp, #0x26]          ; 022436F4 b632cde1
	ldrsh    r3, [r2, #4]             ; 022436F8 f430d2e1
	strh     r3, [sp, #0x20]          ; 022436FC b032cde1
	ldrsh    r2, [r2, #6]             ; 02243700 f620d2e1
	strh     r2, [sp, #0x22]          ; 02243704 b222cde1
	bl       Thunk_02088E5C           ; 02243708 d315f9eb
	ldrsh    r0, [r8, #0xe]           ; 0224370C fe00d8e1
	add      r5, r5, #1               ; 02243710 015085e2
	cmp      r5, r0                   ; 02243714 000055e1
	blt      .loc_02243688            ; 02243718 daffffba
.loc_0224371C:
	mov      r0, r6                   ; 0224371C 0600a0e1
	add      sp, sp, #0x30            ; 02243720 30d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02243724 f88fbde8
	.word    0x02173614          ; 02243728


Memcpy_0224372C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224372C, 0x3C bytes, class: memcpy
; called from 7 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0224372C f8402de9
	mov      r6, r1                   ; 02243730 0160a0e1
	ldrsh    r1, [r6, #0xe]           ; 02243734 fe10d6e1
	mov      r7, r0                   ; 02243738 0070a0e1
	mov      r5, #0                   ; 0224373C 0050a0e3
	cmp      r1, #0                   ; 02243740 000051e3
	pople    {r3, r4, r5, r6, r7, pc} ; 02243744 f880bdd8
	mov      r4, #0x50                ; 02243748 5040a0e3
.loc_0224374C:
	mla      r0, r5, r4, r7           ; 0224374C 957420e0
	bl       GfxResourceFree          ; 02243750 b016f9eb
	ldrsh    r0, [r6, #0xe]           ; 02243754 fe00d6e1
	add      r5, r5, #1               ; 02243758 015085e2
	cmp      r5, r0                   ; 0224375C 000055e1
	blt      .loc_0224374C            ; 02243760 f9ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 02243764 f880bde8


Sub_02243768::
; Leaf function (calls nothing)
; arm at 0x02243768, 0x1C bytes
; called from 10 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02243768 10009fe5
	ldr      r0, [r0]                 ; 0224376C 000090e5
	cmp      r0, #0                   ; 02243770 000050e3
	moveq    r0, #1                   ; 02243774 0100a003
	movne    r0, #0                   ; 02243778 0000a013
	bx       lr                       ; 0224377C 1eff2fe1
	.word    0x02263948          ; 02243780


Sub_02243784::
; Leaf function (calls nothing)
; arm at 0x02243784, 0x2C bytes
; called from 10 known site(s)
	.arm
	ldr      r0, [pc, #0x1c]          ; 02243784 1c009fe5
	ldr      r3, [r0]                 ; 02243788 003090e5
	cmp      r3, #0                   ; 0224378C 000053e3
	ldrne    r2, [pc, #0x14]          ; 02243790 14209f15
	movne    r1, #0                   ; 02243794 0010a013
	strne    r2, [r3, #0x24]          ; 02243798 24208315
	ldrne    r0, [r0]                 ; 0224379C 00009015
	strne    r1, [r0, #0x4c]          ; 022437A0 4c108015
	bx       lr                       ; 022437A4 1eff2fe1
	.word    0x02263948          ; 022437A8
	.word    0x00002710          ; 022437AC


Sub_022437B0::
; Leaf function (calls nothing)
; arm at 0x022437B0, 0x18 bytes
; called from 13 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 022437B0 0c109fe5
	ldr      r1, [r1]                 ; 022437B4 001091e5
	cmp      r1, #0                   ; 022437B8 000051e3
	strne    r0, [r1, #0x4c]          ; 022437BC 4c008115
	bx       lr                       ; 022437C0 1eff2fe1
	.word    0x02263948          ; 022437C4


Sub_022437C8::
; Leaf function (calls nothing)
; arm at 0x022437C8, 0x68 bytes
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 022437C8 f8402de9
	ldr      r7, [pc, #0x50]          ; 022437CC 50709fe5
	mov      r6, r0                   ; 022437D0 0060a0e1
	ldr      r0, [r7, #4]             ; 022437D4 040097e5
	mov      r5, r1                   ; 022437D8 0150a0e1
	mov      r4, r2                   ; 022437DC 0240a0e1
	cmp      r0, #0                   ; 022437E0 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 022437E4 f880bd18
	; func pointer
	ldr      r0, [pc, #0x38]          ; 022437E8 38009fe5
	mov      r1, #0x200               ; 022437EC 021ca0e3
	bl       TaskCreate               ; 022437F0 0dd6f8eb
	; func pointer
	ldr      r1, [pc, #0x30]          ; 022437F4 30109fe5
	mov      r2, #0                   ; 022437F8 0020a0e3
	str      r1, [r0, #0x10]          ; 022437FC 101080e5
	str      r2, [r0, #0x20]          ; 02243800 202080e5
	sub      r1, r2, #1               ; 02243804 011042e2
	str      r1, [r0, #0x24]          ; 02243808 241080e5
	str      r2, [r0, #0x1c]          ; 0224380C 1c2080e5
	str      r6, [r0, #0x28]          ; 02243810 286080e5
	str      r5, [r0, #0x2c]          ; 02243814 2c5080e5
	str      r4, [r0, #0x30]          ; 02243818 304080e5
	str      r0, [r7, #4]             ; 0224381C 040087e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02243820 f880bde8
	.word    0x02263948          ; 02243824
	; func pointer -> Display_02243830
	.word    0x02243830          ; 02243828
	; func pointer -> Sub_02243AEC
	.word    0x02243AEC          ; 0224382C

