; unknown/unknown_0223BC00.s  0x0223BC00-0x022435B8  (unknown)
; Game/library logic not yet identified; grouped by address proximity. Categories are heuristic.

	.text


BattleSub_0223BC00::
; General logic (not yet identified)
; arm at 0x0223BC00, 0x4C bytes
; calls: BattleSub_0223C0D0
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0223BC00 38402de9
	ldr      r4, [pc, #0x3c]          ; 0223BC04 3c409fe5
	mov      r5, r0                   ; 0223BC08 0050a0e1
	ldr      r0, [r4]                 ; 0223BC0C 000094e5
	add      r0, r0, #0x800           ; 0223BC10 020b80e2
	ldrsh    r0, [r0, #0x48]          ; 0223BC14 f804d0e1
	cmp      r0, r5                   ; 0223BC18 050050e1
	popeq    {r3, r4, r5, pc}         ; 0223BC1C 3880bd08
	bl       BattleSub_0223C0D0       ; 0223BC20 2a0100eb
	ldr      r0, [r4]                 ; 0223BC24 000094e5
	add      r0, r0, #0x800           ; 0223BC28 020b80e2
	strh     r5, [r0, #0x48]          ; 0223BC2C b854c0e1
	ldr      r0, [r4]                 ; 0223BC30 000094e5
	add      r0, r0, #0x800           ; 0223BC34 020b80e2
	ldrsh    r1, [r0, #0x4a]          ; 0223BC38 fa14d0e1
	add      r1, r1, #1               ; 0223BC3C 011081e2
	strh     r1, [r0, #0x4a]          ; 0223BC40 ba14c0e1
	pop      {r3, r4, r5, pc}         ; 0223BC44 3880bde8
	.word    0x0225F900          ; 0223BC48


BattleDrawHpTextA::
; References strings: "%4d/%4d"
; Uses multiply instructions
; Contains a loop
; arm at 0x0223BC4C, 0x1CC bytes
; calls: UnitGetMood
; called from 10 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0223BC4C f8432de9
	ldr      r4, [pc, #0x1ac]         ; 0223BC50 ac419fe5
	ldr      r0, [r4]                 ; 0223BC54 000094e5
	add      r0, r0, #0x800           ; 0223BC58 020b80e2
	ldrsh    r0, [r0, #0x48]          ; 0223BC5C f804d0e1
	cmp      r0, #0                   ; 0223BC60 000050e3
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0223BC64 f883bd18
	mov      r6, #0                   ; 0223BC68 0060a0e3
	mov      r8, r6                   ; 0223BC6C 0680a0e1
.loc_0223BC70:
	mov      r5, #0                   ; 0223BC70 0050a0e3
	ldr      r2, [pc, #0x18c]         ; 0223BC74 8c219fe5
	mov      r7, r5                   ; 0223BC78 0570a0e1
	mov      r1, #0x114               ; 0223BC7C 451fa0e3
.loc_0223BC80:
	smlabb   r3, r7, r1, r2           ; 0223BC80 872103e1
	ldrsb    r0, [r3, #0x6e]          ; 0223BC84 de06d3e1
	cmp      r6, r0                   ; 0223BC88 000056e1
	add      r0, r7, #1               ; 0223BC8C 010087e2
	lsl      r0, r0, #0x10            ; 0223BC90 0008a0e1
	asr      r7, r0, #0x10            ; 0223BC94 4078a0e1
	moveq    r5, r3                   ; 0223BC98 0350a001
	cmp      r7, #6                   ; 0223BC9C 060057e3
	blt      .loc_0223BC80            ; 0223BCA0 f6ffffba
	cmp      r5, #0                   ; 0223BCA4 000055e3
	beq      .loc_0223BDEC            ; 0223BCA8 4f00000a
	ldr      r0, [r4]                 ; 0223BCAC 000094e5
	add      r0, r0, r8, lsl #5       ; 0223BCB0 880280e0
	ldr      r0, [r0, #0x800]         ; 0223BCB4 000890e5
	cmn      r0, #1                   ; 0223BCB8 010070e3
	beq      .loc_0223BD28            ; 0223BCBC 1900000a
	bl       Sub_0209AD9C             ; 0223BCC0 357cf9eb
	ldr      r7, [r5, #0x34]          ; 0223BCC4 347095e5
	mov      sb, r0                   ; 0223BCC8 0090a0e1
	sub      r0, sb, r7               ; 0223BCCC 070049e0
	bl       FloatFromS32             ; 0223BCD0 f69ff7eb
	mov      r1, r0                   ; 0223BCD4 0010a0e1
	ldr      r0, [pc, #0x12c]         ; 0223BCD8 2c019fe5
	bl       FloatMul                 ; 0223BCDC 7da2f7eb
	cmp      sb, #0                   ; 0223BCE0 000059e3
	lsl      r0, sb, #0xc             ; 0223BCE4 0906a0e1
	ble      .loc_0223BD00            ; 0223BCE8 040000da
	bl       FloatFromS32             ; 0223BCEC ef9ff7eb
	mov      r1, r0                   ; 0223BCF0 0010a0e1
	mov      r0, #0x3f000000          ; 0223BCF4 3f04a0e3
	bl       FloatAdd                 ; 0223BCF8 eea2f7eb
	b        .loc_0223BD0C            ; 0223BCFC 020000ea
.loc_0223BD00:
	bl       FloatFromS32             ; 0223BD00 ea9ff7eb
	mov      r1, #0x3f000000          ; 0223BD04 3f14a0e3
	bl       FloatSub                 ; 0223BD08 76a3f7eb
.loc_0223BD0C:
	bl       FloatToS32               ; 0223BD0C 91a1f7eb
	ldr      r1, [r4]                 ; 0223BD10 001094e5
	mov      r2, r0                   ; 0223BD14 0020a0e1
	add      r0, r1, r8, lsl #5       ; 0223BD18 880281e0
	ldr      r0, [r0, #0x800]         ; 0223BD1C 000890e5
	mov      r1, r7                   ; 0223BD20 0710a0e1
	bl       BarSet                   ; 0223BD24 da7bf9eb
.loc_0223BD28:
	ldr      r0, [r4]                 ; 0223BD28 000094e5
	add      r0, r0, r8, lsl #5       ; 0223BD2C 880280e0
	ldr      r0, [r0, #0x804]         ; 0223BD30 040890e5
	cmn      r0, #1                   ; 0223BD34 010070e3
	beq      .loc_0223BD70            ; 0223BD38 0c00000a
	bl       Sub_0209AD9C             ; 0223BD3C 167cf9eb
	ldrsh    r7, [r5, #0x3c]          ; 0223BD40 fc73d5e1
	sub      r0, r0, r7               ; 0223BD44 070040e0
	bl       FloatFromS32             ; 0223BD48 d89ff7eb
	mov      r1, r0                   ; 0223BD4C 0010a0e1
	ldr      r0, [pc, #0xb4]          ; 0223BD50 b4009fe5
	bl       FloatMul                 ; 0223BD54 5fa2f7eb
	mov      r1, r7                   ; 0223BD58 0710a0e1
	ldr      r0, [r4]                 ; 0223BD5C 000094e5
	mov      r2, #0x2000              ; 0223BD60 022aa0e3
	add      r0, r0, r8, lsl #5       ; 0223BD64 880280e0
	ldr      r0, [r0, #0x804]         ; 0223BD68 040890e5
	bl       BarSet                   ; 0223BD6C c87bf9eb
.loc_0223BD70:
	ldr      r0, [r4]                 ; 0223BD70 000094e5
	add      r0, r0, r8, lsl #5       ; 0223BD74 880280e0
	ldr      r0, [r0, #0x7f8]         ; 0223BD78 f80790e5
	cmn      r0, #1                   ; 0223BD7C 010070e3
	beq      .loc_0223BD94            ; 0223BD80 0300000a
	ldr      r2, [r5, #0x34]          ; 0223BD84 342095e5
	ldr      r3, [r5, #0x38]          ; 0223BD88 383095e5
	; string "%4d/%4d"
	ldr      r1, [pc, #0x7c]          ; 0223BD8C 7c109fe5
	bl       Sub_0208D8E0             ; 0223BD90 d246f9eb
.loc_0223BD94:
	ldr      r0, [r4]                 ; 0223BD94 000094e5
	add      r0, r0, r8, lsl #5       ; 0223BD98 880280e0
	ldr      r0, [r0, #0x7fc]         ; 0223BD9C fc0790e5
	cmn      r0, #1                   ; 0223BDA0 010070e3
	beq      .loc_0223BDB8            ; 0223BDA4 0300000a
	ldrsh    r2, [r5, #0x3c]          ; 0223BDA8 fc23d5e1
	ldrsh    r3, [r5, #0x3e]          ; 0223BDAC fe33d5e1
	; string "%4d/%4d"
	ldr      r1, [pc, #0x5c]          ; 0223BDB0 5c109fe5
	bl       Sub_0208D8E0             ; 0223BDB4 c946f9eb
.loc_0223BDB8:
	mov      r0, r5                   ; 0223BDB8 0500a0e1
	bl       UnitGetMood              ; 0223BDBC be0a00eb
	ldr      r2, [r4]                 ; 0223BDC0 002094e5
	mov      r1, r0                   ; 0223BDC4 0010a0e1
	add      r0, r2, #0x3ec           ; 0223BDC8 fb0f82e2
	add      r0, r0, #0x400           ; 0223BDCC 010b80e2
	add      r0, r0, r8, lsl #5       ; 0223BDD0 880280e0
	bl       Sub_020CA930             ; 0223BDD4 d53afaeb
	add      r0, r8, #1               ; 0223BDD8 010088e2
	lsl      r0, r0, #0x10            ; 0223BDDC 0008a0e1
	asr      r8, r0, #0x10            ; 0223BDE0 4088a0e1
	cmp      r8, #3                   ; 0223BDE4 030058e3
	popge    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0223BDE8 f883bda8
.loc_0223BDEC:
	add      r0, r6, #1               ; 0223BDEC 010086e2
	lsl      r0, r0, #0x10            ; 0223BDF0 0008a0e1
	asr      r6, r0, #0x10            ; 0223BDF4 4068a0e1
	cmp      r6, #5                   ; 0223BDF8 050056e3
	blt      .loc_0223BC70            ; 0223BDFC 9bffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0223BE00 f883bde8
	.word    0x0225F900          ; 0223BE04
	.word    0x0225FB7C          ; 0223BE08
	.word    0x3C23D70A          ; 0223BE0C
	; ptr to string "%4d/%4d"
	.word    0x0225F2E0          ; 0223BE10
	; ptr to string "%4d/%4d"
	.word    0x0225F2E8          ; 0223BE14


Sub_0223BE18::
; Leaf function (calls nothing)
; arm at 0x0223BE18, 0x1C8 bytes
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 0223BE18 f0432de9
	sub      sp, sp, #0x5c            ; 0223BE1C 5cd04de2
	ldr      r4, [pc, #0x1b0]         ; 0223BE20 b0419fe5
	mov      r7, r0                   ; 0223BE24 0070a0e1
	ldr      r0, [r4]                 ; 0223BE28 000094e5
	ldr      r0, [r0, #0x84c]         ; 0223BE2C 4c0890e5
	cmn      r0, #1                   ; 0223BE30 010070e3
	bne      .loc_0223BE88            ; 0223BE34 1300001a
	mov      r0, #0x11c               ; 0223BE38 470fa0e3
	mov      r6, #0                   ; 0223BE3C 0060a0e3
	mov      r5, #1                   ; 0223BE40 0150a0e3
	add      r8, sp, #0x38            ; 0223BE44 38808de2
	str      r0, [sp]                 ; 0223BE48 00008de5
	mov      sb, #0x70                ; 0223BE4C 7090a0e3
	mov      r0, r8                   ; 0223BE50 0800a0e1
	mov      r1, r6                   ; 0223BE54 0610a0e1
	mov      r2, r5                   ; 0223BE58 0520a0e1
	mov      r3, r6                   ; 0223BE5C 0630a0e1
	str      sb, [sp, #4]             ; 0223BE60 04908de5
	bl       Sub_020CA7AC             ; 0223BE64 503afaeb
	stm      sp, {r6, r8}             ; 0223BE68 40018de8
	ldr      r0, [r4]                 ; 0223BE6C 000094e5
	ldr      r1, [pc, #0x164]         ; 0223BE70 64119fe5
	add      r0, r0, #0x4c            ; 0223BE74 4c0080e2
	mov      r2, r5                   ; 0223BE78 0520a0e1
	add      r0, r0, #0x800           ; 0223BE7C 020b80e2
	mov      r3, #0xd                 ; 0223BE80 0d30a0e3
	bl       Sub_020CA7D4             ; 0223BE84 523afaeb
.loc_0223BE88:
	ldr      r8, [pc, #0x148]         ; 0223BE88 48819fe5
	ldr      r0, [r8]                 ; 0223BE8C 000098e5
	add      r0, r0, #0x800           ; 0223BE90 020b80e2
	ldrsh    r0, [r0, #0xa0]          ; 0223BE94 f00ad0e1
	cmp      r0, #0                   ; 0223BE98 000050e3
	bne      .loc_0223BF20            ; 0223BE9C 1f00001a
	add      r6, sp, #8               ; 0223BEA0 08608de2
	mov      r5, #0                   ; 0223BEA4 0050a0e3
	mov      r0, r6                   ; 0223BEA8 0600a0e1
	mov      r1, r5                   ; 0223BEAC 0510a0e1
	mov      r2, #0x30                ; 0223BEB0 3020a0e3
	bl       MiCpuFill8               ; 0223BEB4 3330f7eb
	mov      r4, #1                   ; 0223BEB8 0140a0e3
	mov      sb, #3                   ; 0223BEBC 0390a0e3
	mov      lr, #6                   ; 0223BEC0 06e0a0e3
	ldr      r0, [r8]                 ; 0223BEC4 000098e5
	mov      ip, #0x200               ; 0223BEC8 02cca0e3
	mov      r3, #0x20                ; 0223BECC 2030a0e3
	mov      r2, #7                   ; 0223BED0 0720a0e3
	mov      r1, r6                   ; 0223BED4 0610a0e1
	add      r0, r0, #0x850           ; 0223BED8 850e80e2
	str      r4, [sp, #8]             ; 0223BEDC 08408de5
	str      sb, [sp, #0xc]           ; 0223BEE0 0c908de5
	str      r5, [sp, #0x10]          ; 0223BEE4 10508de5
	str      r4, [sp, #0x14]          ; 0223BEE8 14408de5
	str      lr, [sp, #0x18]          ; 0223BEEC 18e08de5
	str      sb, [sp, #0x1c]          ; 0223BEF0 1c908de5
	str      r5, [sp, #0x20]          ; 0223BEF4 20508de5
	str      ip, [sp, #0x24]          ; 0223BEF8 24c08de5
	strh     r3, [sp, #0x28]          ; 0223BEFC b832cde1
	strh     lr, [sp, #0x2a]          ; 0223BF00 bae2cde1
	strh     r5, [sp, #0x2c]          ; 0223BF04 bc52cde1
	strh     r2, [sp, #0x2e]          ; 0223BF08 be22cde1
	strh     r5, [sp, #0x30]          ; 0223BF0C b053cde1
	bl       Thunk_02088E5C           ; 0223BF10 d133f9eb
	ldr      r0, [r8]                 ; 0223BF14 000098e5
	add      r0, r0, #0x800           ; 0223BF18 020b80e2
	strh     r4, [r0, #0xa0]          ; 0223BF1C b04ac0e1
.loc_0223BF20:
	ldr      r4, [pc, #0xb0]          ; 0223BF20 b0409fe5
	ldr      r2, [r4]                 ; 0223BF24 002094e5
	add      r0, r2, #0x800           ; 0223BF28 020b82e2
	ldrsh    r1, [r0, #0xa4]          ; 0223BF2C f41ad0e1
	cmp      r1, #0                   ; 0223BF30 000051e3
	bne      .loc_0223BF68            ; 0223BF34 0b00001a
	mov      r1, #0x100               ; 0223BF38 011ca0e3
	strh     r1, [r0, #0xa2]          ; 0223BF3C b21ac0e1
	ldr      r0, [r4]                 ; 0223BF40 000094e5
	mov      r1, r7                   ; 0223BF44 0710a0e1
	add      r0, r0, #0xa6            ; 0223BF48 a60080e2
	add      r0, r0, #0x800           ; 0223BF4C 020b80e2
	bl       Strcpy                   ; 0223BF50 397bf7eb
	ldr      r0, [r4]                 ; 0223BF54 000094e5
	mov      r1, #1                   ; 0223BF58 0110a0e3
	add      r0, r0, #0x800           ; 0223BF5C 020b80e2
	strh     r1, [r0, #0xa4]          ; 0223BF60 b41ac0e1
	b        .loc_0223BFC0            ; 0223BF64 150000ea
.loc_0223BF68:
	cmp      r1, #2                   ; 0223BF68 020051e3
	bne      .loc_0223BFC0            ; 0223BF6C 1300001a
	add      r0, r2, #0xa6            ; 0223BF70 a60082e2
	mov      r1, r7                   ; 0223BF74 0710a0e1
	add      r0, r0, #0x800           ; 0223BF78 020b80e2
	bl       Strcpy                   ; 0223BF7C 2e7bf7eb
	ldr      r0, [r4]                 ; 0223BF80 000094e5
	add      r0, r0, #0x850           ; 0223BF84 850e80e2
	bl       CanvasClear              ; 0223BF88 d034f9eb
	ldr      r5, [r4]                 ; 0223BF8C 005094e5
	mvn      r1, #0                   ; 0223BF90 0010e0e3
	add      r0, r5, #0xa6            ; 0223BF94 a60085e2
	mov      r2, #0                   ; 0223BF98 0020a0e3
	mov      r3, r2                   ; 0223BF9C 0230a0e1
	str      r1, [sp]                 ; 0223BFA0 00108de5
	add      r4, r0, #0x800           ; 0223BFA4 024b80e2
	add      r0, r5, #0x850           ; 0223BFA8 850e85e2
	mov      r1, #0x20                ; 0223BFAC 2010a0e3
	str      r4, [sp, #4]             ; 0223BFB0 04408de5
	bl       CanvasDrawText           ; 0223BFB4 b034f9eb
	add      r0, r5, #0x850           ; 0223BFB8 850e85e2
	bl       CanvasUpload             ; 0223BFBC b834f9eb
.loc_0223BFC0:
	ldr      r0, [pc, #0x10]          ; 0223BFC0 10009fe5
	mov      r1, #0                   ; 0223BFC4 0010a0e3
	ldr      r0, [r0]                 ; 0223BFC8 000090e5
	strb     r1, [r0, #0x966]         ; 0223BFCC 6619c0e5
	add      sp, sp, #0x5c            ; 0223BFD0 5cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0223BFD4 f083bde8
	.word    0x0225F900          ; 0223BFD8
	.word    0x000006E3          ; 0223BFDC


Sub_0223BFE0::
; Leaf function (calls nothing)
; arm at 0x0223BFE0, 0x18 bytes
; called from 4 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0223BFE0 0c009fe5
	mov      r1, #1                   ; 0223BFE4 0110a0e3
	ldr      r0, [r0]                 ; 0223BFE8 000090e5
	strb     r1, [r0, #0x966]         ; 0223BFEC 6619c0e5
	bx       lr                       ; 0223BFF0 1eff2fe1
	.word    0x0225F900          ; 0223BFF4


BattleSub_0223BFF8::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0223BFF8, 0xD8 bytes
; called from 4 known site(s)
	.arm
	ldr      r3, [pc, #0xcc]          ; 0223BFF8 cc309fe5
	mvn      r0, #0                   ; 0223BFFC 0000e0e3
	ldr      r2, [r3]                 ; 0223C000 002093e5
	mov      r1, #0                   ; 0223C004 0010a0e3
	add      r2, r2, #0x800           ; 0223C008 022b82e2
	strh     r0, [r2, #0x48]          ; 0223C00C b804c2e1
	ldr      r2, [r3]                 ; 0223C010 002093e5
	add      r2, r2, #0x800           ; 0223C014 022b82e2
	strh     r1, [r2, #0x4a]          ; 0223C018 ba14c2e1
.loc_0223C01C:
	ldr      r2, [r3]                 ; 0223C01C 002093e5
	add      r2, r2, r1, lsl #5       ; 0223C020 812282e0
	str      r0, [r2, #0x7e8]         ; 0223C024 e80782e5
	ldr      r2, [r3]                 ; 0223C028 002093e5
	add      r2, r2, r1, lsl #5       ; 0223C02C 812282e0
	str      r0, [r2, #0x7ec]         ; 0223C030 ec0782e5
	ldr      r2, [r3]                 ; 0223C034 002093e5
	add      r2, r2, r1, lsl #5       ; 0223C038 812282e0
	str      r0, [r2, #0x7f0]         ; 0223C03C f00782e5
	ldr      r2, [r3]                 ; 0223C040 002093e5
	add      r2, r2, r1, lsl #5       ; 0223C044 812282e0
	str      r0, [r2, #0x7f4]         ; 0223C048 f40782e5
	ldr      r2, [r3]                 ; 0223C04C 002093e5
	add      r2, r2, r1, lsl #5       ; 0223C050 812282e0
	str      r0, [r2, #0x7f8]         ; 0223C054 f80782e5
	ldr      r2, [r3]                 ; 0223C058 002093e5
	add      r2, r2, r1, lsl #5       ; 0223C05C 812282e0
	str      r0, [r2, #0x7fc]         ; 0223C060 fc0782e5
	ldr      r2, [r3]                 ; 0223C064 002093e5
	add      r2, r2, r1, lsl #5       ; 0223C068 812282e0
	str      r0, [r2, #0x800]         ; 0223C06C 000882e5
	ldr      r2, [r3]                 ; 0223C070 002093e5
	add      r2, r2, r1, lsl #5       ; 0223C074 812282e0
	add      r1, r1, #1               ; 0223C078 011081e2
	str      r0, [r2, #0x804]         ; 0223C07C 040882e5
	cmp      r1, #3                   ; 0223C080 030051e3
	blt      .loc_0223C01C            ; 0223C084 e4ffffba
	ldr      r1, [pc, #0x3c]          ; 0223C088 3c109fe5
	mov      r3, #0                   ; 0223C08C 0030a0e3
	ldr      ip, [r1]                 ; 0223C090 00c091e5
	mov      r2, #0x100               ; 0223C094 012ca0e3
	str      r0, [ip, #0x84c]         ; 0223C098 4c088ce5
	ldr      r0, [r1]                 ; 0223C09C 000091e5
	add      r0, r0, #0x800           ; 0223C0A0 020b80e2
	strh     r3, [r0, #0xa0]          ; 0223C0A4 b03ac0e1
	ldr      r0, [r1]                 ; 0223C0A8 000091e5
	add      r0, r0, #0x800           ; 0223C0AC 020b80e2
	strh     r2, [r0, #0xa2]          ; 0223C0B0 b22ac0e1
	ldr      r0, [r1]                 ; 0223C0B4 000091e5
	add      r0, r0, #0x800           ; 0223C0B8 020b80e2
	strh     r3, [r0, #0xa4]          ; 0223C0BC b43ac0e1
	ldr      r0, [r1]                 ; 0223C0C0 000091e5
	strb     r3, [r0, #0x966]         ; 0223C0C4 6639c0e5
	bx       lr                       ; 0223C0C8 1eff2fe1
	.word    0x0225F900          ; 0223C0CC


BattleSub_0223C0D0::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0223C0D0, 0x100 bytes
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0223C0D0 f0412de9
	ldr      r4, [pc, #0xf0]          ; 0223C0D4 f0409fe5
	ldr      r0, [r4]                 ; 0223C0D8 000094e5
	add      r0, r0, #0x4c            ; 0223C0DC 4c0080e2
	add      r0, r0, #0x800           ; 0223C0E0 020b80e2
	bl       Sub_020CA8C8             ; 0223C0E4 f739faeb
	ldr      r1, [r4]                 ; 0223C0E8 001094e5
	add      r0, r1, #0x800           ; 0223C0EC 020b81e2
	ldrsh    r0, [r0, #0xa0]          ; 0223C0F0 f00ad0e1
	cmp      r0, #0                   ; 0223C0F4 000050e3
	beq      .loc_0223C120            ; 0223C0F8 0800000a
	add      r0, r1, #0x850           ; 0223C0FC 850e81e2
	bl       CanvasClear              ; 0223C100 7234f9eb
	ldr      r0, [r4]                 ; 0223C104 000094e5
	add      r0, r0, #0x850           ; 0223C108 850e80e2
	bl       GfxResourceFree          ; 0223C10C 4134f9eb
	ldr      r0, [r4]                 ; 0223C110 000094e5
	mov      r1, #0                   ; 0223C114 0010a0e3
	add      r0, r0, #0x800           ; 0223C118 020b80e2
	strh     r1, [r0, #0xa0]          ; 0223C11C b01ac0e1
.loc_0223C120:
	ldr      r0, [pc, #0xa4]          ; 0223C120 a4009fe5
	ldr      r0, [r0]                 ; 0223C124 000090e5
	add      r0, r0, #0x800           ; 0223C128 020b80e2
	ldrsh    r0, [r0, #0x48]          ; 0223C12C f804d0e1
	cmp      r0, #0                   ; 0223C130 000050e3
	popne    {r4, r5, r6, r7, r8, pc} ; 0223C134 f081bd18
	mov      r6, #0                   ; 0223C138 0060a0e3
	mov      r4, r6                   ; 0223C13C 0640a0e1
	mov      r5, r6                   ; 0223C140 0650a0e1
.loc_0223C144:
	ldr      r8, [pc, #0x80]          ; 0223C144 80809fe5
	ldr      r0, [r8]                 ; 0223C148 000098e5
	add      r0, r0, #0x3e8           ; 0223C14C fa0f80e2
	add      r0, r0, #0x400           ; 0223C150 010b80e2
	add      r0, r0, r6, lsl #5       ; 0223C154 860280e0
	bl       Sub_020CA8C8             ; 0223C158 da39faeb
	ldr      r0, [r8]                 ; 0223C15C 000098e5
	add      r0, r0, #0x3ec           ; 0223C160 fb0f80e2
	add      r0, r0, #0x400           ; 0223C164 010b80e2
	add      r0, r0, r6, lsl #5       ; 0223C168 860280e0
	bl       Sub_020CA8C8             ; 0223C16C d539faeb
	mov      r7, r5                   ; 0223C170 0570a0e1
.loc_0223C174:
	ldr      r0, [r8]                 ; 0223C174 000098e5
	add      r0, r0, #0x7f0           ; 0223C178 7f0e80e2
	add      r0, r0, r6, lsl #5       ; 0223C17C 860280e0
	add      r0, r0, r7, lsl #2       ; 0223C180 070180e0
	bl       Sub_020CA9D4             ; 0223C184 123afaeb
	add      r7, r7, #1               ; 0223C188 017087e2
	cmp      r7, #4                   ; 0223C18C 040057e3
	blt      .loc_0223C174            ; 0223C190 f7ffffba
	ldr      r8, [pc, #0x30]          ; 0223C194 30809fe5
	mov      r7, r4                   ; 0223C198 0470a0e1
.loc_0223C19C:
	ldr      r0, [r8]                 ; 0223C19C 000098e5
	add      r0, r0, #0x800           ; 0223C1A0 020b80e2
	add      r0, r0, r6, lsl #5       ; 0223C1A4 860280e0
	add      r0, r0, r7, lsl #2       ; 0223C1A8 070180e0
	bl       Sub_020CA9B0             ; 0223C1AC ff39faeb
	add      r7, r7, #1               ; 0223C1B0 017087e2
	cmp      r7, #2                   ; 0223C1B4 020057e3
	blt      .loc_0223C19C            ; 0223C1B8 f7ffffba
	add      r6, r6, #1               ; 0223C1BC 016086e2
	cmp      r6, #3                   ; 0223C1C0 030056e3
	blt      .loc_0223C144            ; 0223C1C4 deffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 0223C1C8 f081bde8
	.word    0x0225F900          ; 0223C1CC


BattleDrawHpTextB::
; References strings: "%4d/%4d"
; Uses multiply instructions
; Contains a loop
; arm at 0x0223C1D0, 0x57C bytes
; calls: UnitGetMood, Sub_0223F138, UnitGetName, Sub_0223F0E0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0223C1D0 f84f2de9
	sub      sp, sp, #0x38            ; 0223C1D4 38d04de2
	ldr      r4, [pc, #0x554]         ; 0223C1D8 54459fe5
	mov      r6, #0                   ; 0223C1DC 0060a0e3
	ldr      r3, [r4]                 ; 0223C1E0 003094e5
	add      r0, r3, #0x800           ; 0223C1E4 020b83e2
	ldrsh    r1, [r0, #0xa4]          ; 0223C1E8 f41ad0e1
	cmp      r1, #1                   ; 0223C1EC 010051e3
	bne      .loc_0223C258            ; 0223C1F0 1800001a
	ldrsh    r1, [r0, #0xa2]          ; 0223C1F4 f21ad0e1
	sub      r1, r1, #0x20            ; 0223C1F8 201041e2
	strh     r1, [r0, #0xa2]          ; 0223C1FC b21ac0e1
	ldr      r0, [r4]                 ; 0223C200 000094e5
	add      r0, r0, #0x800           ; 0223C204 020b80e2
	ldrsh    r1, [r0, #0xa2]          ; 0223C208 f21ad0e1
	cmp      r1, #0                   ; 0223C20C 000051e3
	bne      .loc_0223C254            ; 0223C210 0f00001a
	ldrsh    r3, [r0, #0xa4]          ; 0223C214 f43ad0e1
	mov      r2, r6                   ; 0223C218 0620a0e1
	mvn      r1, #0                   ; 0223C21C 0010e0e3
	add      r3, r3, #1               ; 0223C220 013083e2
	strh     r3, [r0, #0xa4]          ; 0223C224 b43ac0e1
	ldr      r7, [r4]                 ; 0223C228 007094e5
	mov      r3, r2                   ; 0223C22C 0230a0e1
	add      r0, r7, #0xa6            ; 0223C230 a60087e2
	str      r1, [sp]                 ; 0223C234 00108de5
	add      r5, r0, #0x800           ; 0223C238 025b80e2
	add      r0, r7, #0x850           ; 0223C23C 850e87e2
	mov      r1, #0x20                ; 0223C240 2010a0e3
	str      r5, [sp, #4]             ; 0223C244 04508de5
	bl       CanvasDrawText           ; 0223C248 0b34f9eb
	add      r0, r7, #0x850           ; 0223C24C 850e87e2
	bl       CanvasUpload             ; 0223C250 1334f9eb
.loc_0223C254:
	b        .loc_0223C330            ; 0223C254 350000ea
.loc_0223C258:
	cmp      r1, #2                   ; 0223C258 020051e3
	bne      .loc_0223C2AC            ; 0223C25C 1200001a
	add      r0, r3, #0x900           ; 0223C260 090c83e2
	ldrsb    r0, [r0, #0x66]          ; 0223C264 d606d0e1
	cmp      r0, #0                   ; 0223C268 000050e3
	beq      .loc_0223C350            ; 0223C26C 3700000a
	mov      r2, r6                   ; 0223C270 0620a0e1
	strb     r2, [r3, #0x966]         ; 0223C274 6629c3e5
	ldr      r0, [r4]                 ; 0223C278 000094e5
	mov      r1, #3                   ; 0223C27C 0310a0e3
	add      r0, r0, #0x800           ; 0223C280 020b80e2
	strh     r1, [r0, #0xa4]          ; 0223C284 b41ac0e1
	mov      r0, #0x20                ; 0223C288 2000a0e3
	str      r0, [sp]                 ; 0223C28C 00008de5
	mov      r0, #6                   ; 0223C290 0600a0e3
	str      r0, [sp, #4]             ; 0223C294 04008de5
	mov      r0, #1                   ; 0223C298 0100a0e3
	mov      r3, #7                   ; 0223C29C 0730a0e3
	str      r2, [sp, #8]             ; 0223C2A0 08208de5
	bl       GfxDrawClipped           ; 0223C2A4 9204f9eb
	b        .loc_0223C350            ; 0223C2A8 280000ea
.loc_0223C2AC:
	cmp      r1, #3                   ; 0223C2AC 030051e3
	bne      .loc_0223C350            ; 0223C2B0 2600001a
	add      r0, r3, #0x850           ; 0223C2B4 850e83e2
	bl       CanvasClear              ; 0223C2B8 0434f9eb
	ldr      r0, [r4]                 ; 0223C2BC 000094e5
	add      r0, r0, #0x800           ; 0223C2C0 020b80e2
	ldrsh    r1, [r0, #0xa2]          ; 0223C2C4 f21ad0e1
	add      r1, r1, #0x20            ; 0223C2C8 201081e2
	strh     r1, [r0, #0xa2]          ; 0223C2CC b21ac0e1
	ldr      r1, [r4]                 ; 0223C2D0 001094e5
	add      r0, r1, #0x800           ; 0223C2D4 020b81e2
	ldrsh    r0, [r0, #0xa2]          ; 0223C2D8 f20ad0e1
	cmp      r0, #0x100               ; 0223C2DC 010c50e3
	blt      .loc_0223C330            ; 0223C2E0 120000ba
	add      r0, r1, #0x4c            ; 0223C2E4 4c0081e2
	add      r0, r0, #0x800           ; 0223C2E8 020b80e2
	bl       Sub_020CA8C8             ; 0223C2EC 7539faeb
	ldr      r0, [r4]                 ; 0223C2F0 000094e5
	add      r0, r0, #0x800           ; 0223C2F4 020b80e2
	strh     r6, [r0, #0xa4]          ; 0223C2F8 b46ac0e1
	ldr      r1, [r4]                 ; 0223C2FC 001094e5
	add      r0, r1, #0x800           ; 0223C300 020b81e2
	ldrsh    r0, [r0, #0xa0]          ; 0223C304 f00ad0e1
	cmp      r0, #0                   ; 0223C308 000050e3
	beq      .loc_0223C330            ; 0223C30C 0700000a
	add      r0, r1, #0x850           ; 0223C310 850e81e2
	bl       CanvasClear              ; 0223C314 ed33f9eb
	ldr      r0, [r4]                 ; 0223C318 000094e5
	add      r0, r0, #0x850           ; 0223C31C 850e80e2
	bl       GfxResourceFree          ; 0223C320 bc33f9eb
	ldr      r0, [r4]                 ; 0223C324 000094e5
	add      r0, r0, #0x800           ; 0223C328 020b80e2
	strh     r6, [r0, #0xa0]          ; 0223C32C b06ac0e1
.loc_0223C330:
	ldr      r3, [r4]                 ; 0223C330 003094e5
	mov      r2, #0x70                ; 0223C334 7020a0e3
	add      r0, r3, #0x800           ; 0223C338 020b83e2
	ldrsh    r1, [r0, #0xa2]          ; 0223C33C f21ad0e1
	add      r0, r3, #0x4c            ; 0223C340 4c0083e2
	add      r0, r0, #0x800           ; 0223C344 020b80e2
	add      r1, r1, #0x1c            ; 0223C348 1c1081e2
	bl       Sub_020CA8EC             ; 0223C34C 6639faeb
.loc_0223C350:
	mov      r7, #0                   ; 0223C350 0070a0e3
	mov      r5, r7                   ; 0223C354 0750a0e1
.loc_0223C358:
	mov      r0, #0                   ; 0223C358 0000a0e3
	ldr      r3, [pc, #0x3d4]         ; 0223C35C d4339fe5
	mov      sb, r0                   ; 0223C360 0090a0e1
	mov      r2, #0x114               ; 0223C364 452fa0e3
.loc_0223C368:
	smlabb   r8, sb, r2, r3           ; 0223C368 893208e1
	ldrsb    r1, [r8, #0x6e]          ; 0223C36C de16d8e1
	cmp      r7, r1                   ; 0223C370 010057e1
	add      r1, sb, #1               ; 0223C374 011089e2
	lsl      r1, r1, #0x10            ; 0223C378 0118a0e1
	asr      sb, r1, #0x10            ; 0223C37C 4198a0e1
	moveq    r0, r8                   ; 0223C380 0800a001
	cmp      sb, #6                   ; 0223C384 060059e3
	blt      .loc_0223C368            ; 0223C388 f6ffffba
	cmp      r0, #0                   ; 0223C38C 000050e3
	beq      .loc_0223C3F8            ; 0223C390 1800000a
	ldrsb    r1, [r0, #0x78]          ; 0223C394 d817d0e1
	cmp      r1, #0                   ; 0223C398 000051e3
	beq      .loc_0223C3C8            ; 0223C39C 0900000a
	ldr      r2, [r4]                 ; 0223C3A0 002094e5
	ldr      r1, [r2]                 ; 0223C3A4 001092e5
	tst      r1, #0x10                ; 0223C3A8 100011e3
	beq      .loc_0223C3C4            ; 0223C3AC 0400000a
	add      r0, r2, #0x3ec           ; 0223C3B0 fb0f82e2
	add      r0, r0, #0x400           ; 0223C3B4 010b80e2
	add      r0, r0, r5, lsl #5       ; 0223C3B8 850280e0
	mov      r1, #0xb                 ; 0223C3BC 0b10a0e3
	b        .loc_0223C3E0            ; 0223C3C0 060000ea
.loc_0223C3C4:
	b        .loc_0223C3C8            ; 0223C3C4 ffffffea
.loc_0223C3C8:
	bl       UnitGetMood              ; 0223C3C8 3b0900eb
	ldr      r2, [r4]                 ; 0223C3CC 002094e5
	mov      r1, r0                   ; 0223C3D0 0010a0e1
	add      r0, r2, #0x3ec           ; 0223C3D4 fb0f82e2
	add      r0, r0, #0x400           ; 0223C3D8 010b80e2
	add      r0, r0, r5, lsl #5       ; 0223C3DC 850280e0
.loc_0223C3E0:
	bl       Sub_020CA930             ; 0223C3E0 5239faeb
	add      r0, r5, #1               ; 0223C3E4 010085e2
	lsl      r0, r0, #0x10            ; 0223C3E8 0008a0e1
	asr      r5, r0, #0x10            ; 0223C3EC 4058a0e1
	cmp      r5, #3                   ; 0223C3F0 030055e3
	bge      .loc_0223C40C            ; 0223C3F4 040000aa
.loc_0223C3F8:
	add      r0, r7, #1               ; 0223C3F8 010087e2
	lsl      r0, r0, #0x10            ; 0223C3FC 0008a0e1
	asr      r7, r0, #0x10            ; 0223C400 4078a0e1
	cmp      r7, #5                   ; 0223C404 050057e3
	blt      .loc_0223C358            ; 0223C408 d2ffffba
.loc_0223C40C:
	ldr      r0, [r4]                 ; 0223C40C 000094e5
	add      r0, r0, #0x800           ; 0223C410 020b80e2
	ldrsh    r1, [r0, #0x4a]          ; 0223C414 fa14d0e1
	cmp      r1, #0                   ; 0223C418 000051e3
	addeq    sp, sp, #0x38            ; 0223C41C 38d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223C420 f88fbd08
	mov      r8, #0                   ; 0223C424 0080a0e3
	strh     r8, [r0, #0x4a]          ; 0223C428 ba84c0e1
	ldr      r0, [r4]                 ; 0223C42C 000094e5
	add      r0, r0, #0x800           ; 0223C430 020b80e2
	ldrsh    r0, [r0, #0x48]          ; 0223C434 f804d0e1
	cmp      r0, #0                   ; 0223C438 000050e3
	addne    sp, sp, #0x38            ; 0223C43C 38d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223C440 f88fbd18
	mov      sb, r8                   ; 0223C444 0890a0e1
.loc_0223C448:
	mov      sl, #0                   ; 0223C448 00a0a0e3
	ldr      r2, [pc, #0x2e4]         ; 0223C44C e4229fe5
	mov      r5, sl                   ; 0223C450 0a50a0e1
	mov      r1, #0x114               ; 0223C454 451fa0e3
.loc_0223C458:
	smlabb   r3, r5, r1, r2           ; 0223C458 852103e1
	ldrsb    r0, [r3, #0x6e]          ; 0223C45C de06d3e1
	cmp      r8, r0                   ; 0223C460 000058e1
	add      r0, r5, #1               ; 0223C464 010085e2
	lsl      r0, r0, #0x10            ; 0223C468 0008a0e1
	asr      r5, r0, #0x10            ; 0223C46C 4058a0e1
	moveq    sl, r3                   ; 0223C470 03a0a001
	cmp      r5, #6                   ; 0223C474 060055e3
	blt      .loc_0223C458            ; 0223C478 f6ffffba
	cmp      sl, #0                   ; 0223C47C 00005ae3
	beq      .loc_0223C718            ; 0223C480 a400000a
	lsl      r7, sb, #5               ; 0223C484 8972a0e1
	mov      r0, #0x80                ; 0223C488 8000a0e3
	mov      r5, #1                   ; 0223C48C 0150a0e3
	str      r0, [sp]                 ; 0223C490 00008de5
	add      r1, r7, #8               ; 0223C494 081087e2
	mov      fp, #6                   ; 0223C498 06b0a0e3
	str      r1, [sp, #4]             ; 0223C49C 04108de5
	add      r0, sp, #0x14            ; 0223C4A0 14008de2
	mov      r1, fp                   ; 0223C4A4 0b10a0e1
	mov      r2, r5                   ; 0223C4A8 0520a0e1
	mov      r3, r6                   ; 0223C4AC 0630a0e1
	bl       Sub_020CA7AC             ; 0223C4B0 bd38faeb
	str      r6, [sp]                 ; 0223C4B4 00608de5
	add      r0, sp, #0x14            ; 0223C4B8 14008de2
	str      r0, [sp, #4]             ; 0223C4BC 04008de5
	ldr      r0, [r4]                 ; 0223C4C0 000094e5
	ldr      r1, [pc, #0x270]         ; 0223C4C4 70129fe5
	add      r0, r0, #0x3e8           ; 0223C4C8 fa0f80e2
	add      r0, r0, #0x400           ; 0223C4CC 010b80e2
	mov      r3, fp                   ; 0223C4D0 0b30a0e1
	add      r0, r0, sb, lsl #5       ; 0223C4D4 890280e0
	mov      r2, r5                   ; 0223C4D8 0520a0e1
	bl       Sub_020CA7D4             ; 0223C4DC bc38faeb
	mov      r0, sl                   ; 0223C4E0 0a00a0e1
	add      fp, r7, #0x20            ; 0223C4E4 20b087e2
	bl       UnitGetMood              ; 0223C4E8 f30800eb
	mov      r3, r0                   ; 0223C4EC 0030a0e1
	mov      r0, #0xc8                ; 0223C4F0 c800a0e3
	stm      sp, {r0, fp}             ; 0223C4F4 01088de8
	add      r0, sp, #0x14            ; 0223C4F8 14008de2
	mov      r1, #5                   ; 0223C4FC 0510a0e3
	mov      r2, r5                   ; 0223C500 0520a0e1
	bl       Sub_020CA7AC             ; 0223C504 a838faeb
	ldr      r0, [pc, #0x22c]         ; 0223C508 2c029fe5
	str      r6, [sp]                 ; 0223C50C 00608de5
	sub      r1, r0, #0xb             ; 0223C510 0b1040e2
	add      r0, sp, #0x14            ; 0223C514 14008de2
	str      r0, [sp, #4]             ; 0223C518 04008de5
	ldr      r0, [r4]                 ; 0223C51C 000094e5
	mov      r2, r5                   ; 0223C520 0520a0e1
	add      r0, r0, #0x3ec           ; 0223C524 fb0f80e2
	add      r0, r0, #0x400           ; 0223C528 010b80e2
	add      r0, r0, sb, lsl #5       ; 0223C52C 890280e0
	mov      r3, r6                   ; 0223C530 0630a0e1
	bl       Sub_020CA7D4             ; 0223C534 a638faeb
	mov      r0, #0x80                ; 0223C538 8000a0e3
	str      r0, [sp]                 ; 0223C53C 00008de5
	add      r0, r7, #0x10            ; 0223C540 100087e2
	str      r0, [sp, #4]             ; 0223C544 04008de5
	mov      r0, #5                   ; 0223C548 0500a0e3
	str      r0, [sp, #8]             ; 0223C54C 08008de5
	str      r5, [sp, #0xc]           ; 0223C550 0c508de5
	mov      r0, r5                   ; 0223C554 0500a0e1
	mov      r1, r6                   ; 0223C558 0610a0e1
	mov      r2, #2                   ; 0223C55C 0220a0e3
	mov      r3, #4                   ; 0223C560 0430a0e3
	bl       Sub_0223F138             ; 0223C564 f30a00eb
	ldr      r1, [r4]                 ; 0223C568 001094e5
	add      r1, r1, sb, lsl #5       ; 0223C56C 891281e0
	str      r0, [r1, #0x7f0]         ; 0223C570 f00781e5
	ldrsb    r0, [sl, #0x76]          ; 0223C574 d607dae1
	bl       UnitGetName              ; 0223C578 c70a00eb
	mov      r1, r0                   ; 0223C57C 0010a0e1
	ldr      r0, [r4]                 ; 0223C580 000094e5
	add      r0, r0, sb, lsl #5       ; 0223C584 890280e0
	ldr      r0, [r0, #0x7f0]         ; 0223C588 f00790e5
	bl       Sub_0208D950             ; 0223C58C ef44f9eb
	mov      r0, #0xce                ; 0223C590 ce00a0e3
	str      r0, [sp]                 ; 0223C594 00008de5
	add      r0, r7, #0x18            ; 0223C598 180087e2
	str      r0, [sp, #4]             ; 0223C59C 04008de5
	mov      r0, #5                   ; 0223C5A0 0500a0e3
	str      r0, [sp, #8]             ; 0223C5A4 08008de5
	str      r5, [sp, #0xc]           ; 0223C5A8 0c508de5
	mov      r0, r5                   ; 0223C5AC 0500a0e1
	mov      r1, r5                   ; 0223C5B0 0510a0e1
	mov      r2, r5                   ; 0223C5B4 0520a0e1
	mov      r3, #3                   ; 0223C5B8 0330a0e3
	bl       Sub_0223F138             ; 0223C5BC dd0a00eb
	ldr      r2, [r4]                 ; 0223C5C0 002094e5
	; ptr 0x0225F2F0
	ldr      r1, [pc, #0x174]         ; 0223C5C4 74119fe5
	add      r2, r2, sb, lsl #5       ; 0223C5C8 892282e0
	str      r0, [r2, #0x7f4]         ; 0223C5CC f40782e5
	ldr      r0, [r4]                 ; 0223C5D0 000094e5
	ldrb     r2, [sl, #0x70]          ; 0223C5D4 7020dae5
	add      r0, r0, sb, lsl #5       ; 0223C5D8 890280e0
	ldr      r0, [r0, #0x7f4]         ; 0223C5DC f40790e5
	bl       Sub_0208D8E0             ; 0223C5E0 be44f9eb
	str      fp, [sp]                 ; 0223C5E4 00b08de5
	mov      r0, #5                   ; 0223C5E8 0500a0e3
	stmib    sp, {r0, r5}             ; 0223C5EC 21008de9
	ldr      r1, [sl, #0x34]          ; 0223C5F0 34109ae5
	mov      r0, r5                   ; 0223C5F4 0500a0e1
	str      r1, [sp, #0xc]           ; 0223C5F8 0c108de5
	ldr      r2, [sl, #0x38]          ; 0223C5FC 38209ae5
	mov      r1, r6                   ; 0223C600 0610a0e1
	str      r2, [sp, #0x10]          ; 0223C604 10208de5
	mov      r2, #4                   ; 0223C608 0420a0e3
	mov      r3, #0x90                ; 0223C60C 9030a0e3
	bl       Sub_0223F0E0             ; 0223C610 b20a00eb
	ldr      ip, [r4]                 ; 0223C614 00c094e5
	mov      r2, #4                   ; 0223C618 0420a0e3
	add      ip, ip, sb, lsl #5       ; 0223C61C 89c28ce0
	str      r0, [ip, #0x800]         ; 0223C620 00088ce5
	str      fp, [sp]                 ; 0223C624 00b08de5
	mov      r0, #5                   ; 0223C628 0500a0e3
	stmib    sp, {r0, r5}             ; 0223C62C 21008de9
	ldrsh    fp, [sl, #0x3c]          ; 0223C630 fcb3dae1
	mov      r3, #0xc8                ; 0223C634 c830a0e3
	mov      r1, r5                   ; 0223C638 0510a0e1
	str      fp, [sp, #0xc]           ; 0223C63C 0cb08de5
	ldrsh    fp, [sl, #0x3e]          ; 0223C640 feb3dae1
	mov      r0, r5                   ; 0223C644 0500a0e1
	str      fp, [sp, #0x10]          ; 0223C648 10b08de5
	bl       Sub_0223F0E0             ; 0223C64C a30a00eb
	ldr      r2, [r4]                 ; 0223C650 002094e5
	add      r7, r7, #0x28            ; 0223C654 287087e2
	add      r2, r2, sb, lsl #5       ; 0223C658 892282e0
	str      r0, [r2, #0x804]         ; 0223C65C 040882e5
	mov      r1, #0x8c                ; 0223C660 8c10a0e3
	stm      sp, {r1, r7}             ; 0223C664 82008de8
	mov      r0, #5                   ; 0223C668 0500a0e3
	str      r0, [sp, #8]             ; 0223C66C 08008de5
	str      r5, [sp, #0xc]           ; 0223C670 0c508de5
	mov      r0, r5                   ; 0223C674 0500a0e1
	mov      r1, r6                   ; 0223C678 0610a0e1
	mov      r2, r6                   ; 0223C67C 0620a0e1
	mov      r3, r5                   ; 0223C680 0530a0e1
	bl       Sub_0223F138             ; 0223C684 ab0a00eb
	ldr      r2, [r4]                 ; 0223C688 002094e5
	; string "%4d/%4d"
	ldr      r1, [pc, #0xb0]          ; 0223C68C b0109fe5
	add      r2, r2, sb, lsl #5       ; 0223C690 892282e0
	str      r0, [r2, #0x7f8]         ; 0223C694 f80782e5
	ldr      r0, [r4]                 ; 0223C698 000094e5
	ldr      r2, [sl, #0x34]          ; 0223C69C 34209ae5
	add      r0, r0, sb, lsl #5       ; 0223C6A0 890280e0
	ldr      r0, [r0, #0x7f8]         ; 0223C6A4 f80790e5
	ldr      r3, [sl, #0x38]          ; 0223C6A8 38309ae5
	bl       Sub_0208D8E0             ; 0223C6AC 8b44f9eb
	mov      r0, #0xc4                ; 0223C6B0 c400a0e3
	stm      sp, {r0, r7}             ; 0223C6B4 81008de8
	mov      r0, #5                   ; 0223C6B8 0500a0e3
	str      r0, [sp, #8]             ; 0223C6BC 08008de5
	str      r5, [sp, #0xc]           ; 0223C6C0 0c508de5
	mov      r0, r5                   ; 0223C6C4 0500a0e1
	mov      r3, r5                   ; 0223C6C8 0530a0e1
	mov      r1, r6                   ; 0223C6CC 0610a0e1
	mov      r2, r6                   ; 0223C6D0 0620a0e1
	bl       Sub_0223F138             ; 0223C6D4 970a00eb
	ldr      r2, [r4]                 ; 0223C6D8 002094e5
	; string "%4d/%4d"
	ldr      r1, [pc, #0x64]          ; 0223C6DC 64109fe5
	add      r2, r2, sb, lsl #5       ; 0223C6E0 892282e0
	str      r0, [r2, #0x7fc]         ; 0223C6E4 fc0782e5
	ldr      r0, [r4]                 ; 0223C6E8 000094e5
	ldrsh    r2, [sl, #0x3c]          ; 0223C6EC fc23dae1
	add      r0, r0, sb, lsl #5       ; 0223C6F0 890280e0
	ldrsh    r3, [sl, #0x3e]          ; 0223C6F4 fe33dae1
	ldr      r0, [r0, #0x7fc]         ; 0223C6F8 fc0790e5
	bl       Sub_0208D8E0             ; 0223C6FC 7744f9eb
	add      r0, sb, #1               ; 0223C700 010089e2
	lsl      r0, r0, #0x10            ; 0223C704 0008a0e1
	asr      sb, r0, #0x10            ; 0223C708 4098a0e1
	cmp      sb, #3                   ; 0223C70C 030059e3
	addge    sp, sp, #0x38            ; 0223C710 38d08da2
	popge    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223C714 f88fbda8
.loc_0223C718:
	add      r0, r8, #1               ; 0223C718 010088e2
	lsl      r0, r0, #0x10            ; 0223C71C 0008a0e1
	asr      r8, r0, #0x10            ; 0223C720 4088a0e1
	cmp      r8, #5                   ; 0223C724 050058e3
	blt      .loc_0223C448            ; 0223C728 46ffffba
	add      sp, sp, #0x38            ; 0223C72C 38d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223C730 f88fbde8
	.word    0x0225F900          ; 0223C734
	.word    0x0225FB7C          ; 0223C738
	.word    0x000006D2          ; 0223C73C
	.word    0x0225F2F0          ; 0223C740
	; ptr to string "%4d/%4d"
	.word    0x0225F2F4          ; 0223C744
	; ptr to string "%4d/%4d"
	.word    0x0225F2FC          ; 0223C748


BattleSub_0223C74C::
; Leaf function (calls nothing)
; arm at 0x0223C74C, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 0223C74C 18009fe5
	ldr      r0, [r0]                 ; 0223C750 000090e5
	add      r0, r0, #0xf00           ; 0223C754 0f0c80e2
	ldrsh    r1, [r0, #0x34]          ; 0223C758 f413d0e1
	cmp      r1, #0                   ; 0223C75C 000051e3
	moveq    r1, #1                   ; 0223C760 0110a003
	strheq   r1, [r0, #0x34]          ; 0223C764 b413c001
	bx       lr                       ; 0223C768 1eff2fe1
	.word    0x0225F900          ; 0223C76C


BattleSub_0223C770::
; Leaf function (calls nothing)
; arm at 0x0223C770, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 0223C770 18009fe5
	ldr      r0, [r0]                 ; 0223C774 000090e5
	add      r0, r0, #0xf00           ; 0223C778 0f0c80e2
	ldrsh    r0, [r0, #0x34]          ; 0223C77C f403d0e1
	cmp      r0, #0                   ; 0223C780 000050e3
	movne    r0, #1                   ; 0223C784 0100a013
	moveq    r0, #0                   ; 0223C788 0000a003
	bx       lr                       ; 0223C78C 1eff2fe1
	.word    0x0225F900          ; 0223C790


BattleSub_0223C794::
; Leaf function (calls nothing)
; arm at 0x0223C794, 0x44 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0223C794 38402de9
	ldr      r5, [pc, #0x34]          ; 0223C798 34509fe5
	mov      r4, #0                   ; 0223C79C 0040a0e3
	ldr      r1, [r5]                 ; 0223C7A0 001095e5
	mov      r0, r4                   ; 0223C7A4 0400a0e1
	add      r1, r1, #0x31c           ; 0223C7A8 c71f81e2
	add      r2, r1, #0xc00           ; 0223C7AC 032b81e2
	mov      r1, #5                   ; 0223C7B0 0510a0e3
	bl       Memset_020CA784          ; 0223C7B4 f237faeb
	ldr      r0, [r5]                 ; 0223C7B8 000095e5
	add      r0, r0, #0xf00           ; 0223C7BC 0f0c80e2
	strh     r4, [r0, #0x34]          ; 0223C7C0 b443c0e1
	ldr      r0, [r5]                 ; 0223C7C4 000095e5
	add      r0, r0, #0xf00           ; 0223C7C8 0f0c80e2
	strh     r4, [r0, #0x36]          ; 0223C7CC b643c0e1
	pop      {r3, r4, r5, pc}         ; 0223C7D0 3880bde8
	.word    0x0225F900          ; 0223C7D4


BattleSub_0223C7D8::
; Leaf function (calls nothing)
; arm at 0x0223C7D8, 0x28 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x18]          ; 0223C7D8 18109fe5
	; func pointer
	ldr      ip, [pc, #0x18]          ; 0223C7DC 18c09fe5
	ldr      r2, [r1]                 ; 0223C7E0 002091e5
	mov      r0, #0                   ; 0223C7E4 0000a0e3
	add      r2, r2, #0x31c           ; 0223C7E8 c72f82e2
	mov      r1, #5                   ; 0223C7EC 0510a0e3
	add      r2, r2, #0xc00           ; 0223C7F0 032b82e2
	bx       ip                       ; 0223C7F4 1cff2fe1
	.word    0x0225F900          ; 0223C7F8
	.word    0x020CA888          ; 0223C7FC


BattleSub_0223C800::
; Leaf function (calls nothing)
; arm at 0x0223C800, 0x1C0 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0223C800 78402de9
	sub      sp, sp, #0x2c            ; 0223C804 2cd04de2
	ldr      r4, [pc, #0x1a4]         ; 0223C808 a4419fe5
	ldr      r0, [r4]                 ; 0223C80C 000094e5
	add      r0, r0, #0xf00           ; 0223C810 0f0c80e2
	ldrsh    r1, [r0, #0x34]          ; 0223C814 f413d0e1
	cmp      r1, #0                   ; 0223C818 000051e3
	addeq    sp, sp, #0x2c            ; 0223C81C 2cd08d02
	popeq    {r3, r4, r5, r6, pc}     ; 0223C820 7880bd08
	cmp      r1, #1                   ; 0223C824 010051e3
	bne      .loc_0223C8A4            ; 0223C828 1d00001a
	mov      r5, #0                   ; 0223C82C 0050a0e3
	add      r6, sp, #8               ; 0223C830 08608de2
	str      r5, [sp]                 ; 0223C834 00508de5
	mov      r1, #0x80                ; 0223C838 8010a0e3
	str      r1, [sp, #4]             ; 0223C83C 04108de5
	mov      r0, r6                   ; 0223C840 0600a0e1
	mov      r2, r5                   ; 0223C844 0520a0e1
	mov      r3, r5                   ; 0223C848 0530a0e1
	mov      r1, #1                   ; 0223C84C 0110a0e3
	bl       Sub_020CA7AC             ; 0223C850 d537faeb
	stm      sp, {r5, r6}             ; 0223C854 60008de8
	ldr      r0, [r4]                 ; 0223C858 000094e5
	ldr      r1, [pc, #0x154]         ; 0223C85C 54119fe5
	add      r0, r0, #0x31c           ; 0223C860 c70f80e2
	mov      r2, r5                   ; 0223C864 0520a0e1
	add      r0, r0, #0xc00           ; 0223C868 030b80e2
	mov      r3, #8                   ; 0223C86C 0830a0e3
	bl       Sub_020CA7D4             ; 0223C870 d737faeb
	ldr      r1, [r4]                 ; 0223C874 001094e5
	mov      r0, #0x31                ; 0223C878 3100a0e3
	add      r1, r1, #0xf00           ; 0223C87C 0f1c81e2
	ldrsh    r2, [r1, #0x34]          ; 0223C880 f423d1e1
	add      r2, r2, #1               ; 0223C884 012082e2
	strh     r2, [r1, #0x34]          ; 0223C888 b423c1e1
	ldr      r1, [r4]                 ; 0223C88C 001094e5
	add      r1, r1, #0xf00           ; 0223C890 0f1c81e2
	strh     r5, [r1, #0x36]          ; 0223C894 b653c1e1
	bl       SoundEffectPlay          ; 0223C898 4d3ef9eb
	add      sp, sp, #0x2c            ; 0223C89C 2cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 0223C8A0 7880bde8
.loc_0223C8A4:
	cmp      r1, #2                   ; 0223C8A4 020051e3
	bne      .loc_0223C958            ; 0223C8A8 2a00001a
	ldrsh    r1, [r0, #0x36]          ; 0223C8AC f613d0e1
	add      r1, r1, #1               ; 0223C8B0 011081e2
	strh     r1, [r0, #0x36]          ; 0223C8B4 b613c0e1
	ldr      r1, [r4]                 ; 0223C8B8 001094e5
	add      r0, r1, #0xf00           ; 0223C8BC 0f0c81e2
	ldrsh    r0, [r0, #0x36]          ; 0223C8C0 f603d0e1
	cmp      r0, #0x32                ; 0223C8C4 320050e3
	addle    sp, sp, #0x2c            ; 0223C8C8 2cd08dd2
	pople    {r3, r4, r5, r6, pc}     ; 0223C8CC 7880bdd8
	add      r0, r1, #0x31c           ; 0223C8D0 c70f81e2
	add      r0, r0, #0xc00           ; 0223C8D4 030b80e2
	bl       Sub_020CA8C8             ; 0223C8D8 fa37faeb
	mov      r5, #0                   ; 0223C8DC 0050a0e3
	mov      r2, #0x65                ; 0223C8E0 6520a0e3
	mov      r1, #1                   ; 0223C8E4 0110a0e3
	mov      r0, #0x80                ; 0223C8E8 8000a0e3
	str      r2, [sp, #8]             ; 0223C8EC 08208de5
	strb     r1, [sp, #0x20]          ; 0223C8F0 2010cde5
	str      r0, [sp, #0x10]          ; 0223C8F4 10008de5
	strb     r5, [sp, #0x21]          ; 0223C8F8 2150cde5
	str      r5, [sp, #0x18]          ; 0223C8FC 18508de5
	str      r5, [sp, #0xc]           ; 0223C900 0c508de5
	add      r0, sp, #8               ; 0223C904 08008de2
	str      r5, [sp]                 ; 0223C908 00508de5
	str      r0, [sp, #4]             ; 0223C90C 04008de5
	ldr      r0, [r4]                 ; 0223C910 000094e5
	ldr      r1, [pc, #0xa0]          ; 0223C914 a0109fe5
	mov      r2, r5                   ; 0223C918 0520a0e1
	add      r0, r0, #0xf20           ; 0223C91C f20e80e2
	mov      r3, #8                   ; 0223C920 0830a0e3
	bl       Sub_020CA7D4             ; 0223C924 aa37faeb
	ldr      r1, [r4]                 ; 0223C928 001094e5
	mov      r0, #0x32                ; 0223C92C 3200a0e3
	add      r1, r1, #0xf00           ; 0223C930 0f1c81e2
	ldrsh    r2, [r1, #0x34]          ; 0223C934 f423d1e1
	add      r2, r2, #1               ; 0223C938 012082e2
	strh     r2, [r1, #0x34]          ; 0223C93C b423c1e1
	ldr      r1, [r4]                 ; 0223C940 001094e5
	add      r1, r1, #0xf00           ; 0223C944 0f1c81e2
	strh     r5, [r1, #0x36]          ; 0223C948 b653c1e1
	bl       SoundEffectPlay          ; 0223C94C 203ef9eb
	add      sp, sp, #0x2c            ; 0223C950 2cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 0223C954 7880bde8
.loc_0223C958:
	cmp      r1, #3                   ; 0223C958 030051e3
	addne    sp, sp, #0x2c            ; 0223C95C 2cd08d12
	popne    {r3, r4, r5, r6, pc}     ; 0223C960 7880bd18
	ldrsh    r1, [r0, #0x36]          ; 0223C964 f613d0e1
	add      r1, r1, #1               ; 0223C968 011081e2
	strh     r1, [r0, #0x36]          ; 0223C96C b613c0e1
	ldr      r1, [r4]                 ; 0223C970 001094e5
	add      r0, r1, #0xf00           ; 0223C974 0f0c81e2
	ldrsh    r0, [r0, #0x36]          ; 0223C978 f603d0e1
	cmp      r0, #0x32                ; 0223C97C 320050e3
	addle    sp, sp, #0x2c            ; 0223C980 2cd08dd2
	pople    {r3, r4, r5, r6, pc}     ; 0223C984 7880bdd8
	add      r0, r1, #0xf20           ; 0223C988 f20e81e2
	bl       Sub_020CA8C8             ; 0223C98C cd37faeb
	ldr      r0, [r4]                 ; 0223C990 000094e5
	mov      r1, #0                   ; 0223C994 0010a0e3
	add      r0, r0, #0xf00           ; 0223C998 0f0c80e2
	strh     r1, [r0, #0x36]          ; 0223C99C b613c0e1
	ldr      r0, [r4]                 ; 0223C9A0 000094e5
	add      r0, r0, #0xf00           ; 0223C9A4 0f0c80e2
	strh     r1, [r0, #0x34]          ; 0223C9A8 b413c0e1
	add      sp, sp, #0x2c            ; 0223C9AC 2cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 0223C9B0 7880bde8
	.word    0x0225F900          ; 0223C9B4
	.word    0x00000709          ; 0223C9B8
	.word    0x0000070A          ; 0223C9BC


BattleSub_0223C9C0::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0223C9C0, 0x1C8 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0223C9C0 f8402de9
	ldr      r4, [pc, #0x1ac]         ; 0223C9C4 ac419fe5
	mov      r2, #0x114               ; 0223C9C8 452fa0e3
	ldr      r1, [r4]                 ; 0223C9CC 001094e5
	mov      r3, #1                   ; 0223C9D0 0130a0e3
	add      r1, r1, #0x700           ; 0223C9D4 071c81e2
	strh     r3, [r1, #0xda]          ; 0223C9D8 ba3dc1e1
	ldr      r1, [r4]                 ; 0223C9DC 001094e5
	smulbb   r5, r0, r2               ; 0223C9E0 800265e1
	add      r1, r1, #0x700           ; 0223C9E4 071c81e2
	strh     r0, [r1, #0xdc]          ; 0223C9E8 bc0dc1e1
	ldr      r1, [pc, #0x188]         ; 0223C9EC 88119fe5
	ldr      r0, [r4]                 ; 0223C9F0 000094e5
	ldrsh    r1, [r1, r5]             ; 0223C9F4 f51091e1
	add      r0, r0, #0x700           ; 0223C9F8 070c80e2
	mov      r2, #0x100               ; 0223C9FC 012ca0e3
	strh     r1, [r0, #0xde]          ; 0223CA00 be1dc0e1
	ldr      r1, [r4]                 ; 0223CA04 001094e5
	mov      r0, #0                   ; 0223CA08 0000a0e3
	add      r1, r1, #0x700           ; 0223CA0C 071c81e2
	strh     r2, [r1, #0xd8]          ; 0223CA10 b82dc1e1
	ldr      r1, [r4]                 ; 0223CA14 001094e5
	add      r1, r1, #0x700           ; 0223CA18 071c81e2
	strh     r0, [r1, #0xe0]          ; 0223CA1C b00ec1e1
	ldr      r1, [r4]                 ; 0223CA20 001094e5
	add      r1, r1, #0x700           ; 0223CA24 071c81e2
	ldrh     r2, [r1, #0xe4]          ; 0223CA28 b42ed1e1
	strh     r2, [r1, #0xe2]          ; 0223CA2C b22ec1e1
	ldr      r3, [r4]                 ; 0223CA30 003094e5
	add      r1, r3, #0x700           ; 0223CA34 071c83e2
	ldrsh    r2, [r1, #0xde]          ; 0223CA38 fe2dd1e1
	cmp      r2, #0                   ; 0223CA3C 000052e3
	blt      .loc_0223CA7C            ; 0223CA40 0d0000ba
	cmp      r2, #2                   ; 0223CA44 020052e3
	bne      .loc_0223CA70            ; 0223CA48 0800001a
	ldrh     r2, [r1, #0xe2]          ; 0223CA4C b22ed1e1
	tst      r2, #8                   ; 0223CA50 080012e3
	beq      .loc_0223CA70            ; 0223CA54 0500000a
	sub      r2, r0, #1               ; 0223CA58 012040e2
	strh     r2, [r1, #0xde]          ; 0223CA5C be2dc1e1
	ldr      r1, [r4]                 ; 0223CA60 001094e5
	add      r1, r1, #0x700           ; 0223CA64 071c81e2
	strh     r0, [r1, #0xe0]          ; 0223CA68 b00ec1e1
	b        .loc_0223CA7C            ; 0223CA6C 020000ea
.loc_0223CA70:
	add      r0, r3, #0x700           ; 0223CA70 070c83e2
	mov      r1, #7                   ; 0223CA74 0710a0e3
	strh     r1, [r0, #0xe0]          ; 0223CA78 b01ec0e1
.loc_0223CA7C:
	mov      r7, #0                   ; 0223CA7C 0070a0e3
	mov      r6, r7                   ; 0223CA80 0760a0e1
.loc_0223CA84:
	mov      r0, r6                   ; 0223CA84 0600a0e1
	bl       InventoryGetCountB       ; 0223CA88 4bc2f9eb
	cmp      r0, #0                   ; 0223CA8C 000050e3
	addne    r0, r7, #1               ; 0223CA90 01008712
	lslne    r0, r0, #0x10            ; 0223CA94 0008a011
	asrne    r7, r0, #0x10            ; 0223CA98 4078a011
	add      r0, r6, #1               ; 0223CA9C 010086e2
	lsl      r0, r0, #0x10            ; 0223CAA0 0008a0e1
	asr      r6, r0, #0x10            ; 0223CAA4 4068a0e1
	cmp      r6, #0x18                ; 0223CAA8 180056e3
	blt      .loc_0223CA84            ; 0223CAAC f4ffffba
	cmp      r7, #0                   ; 0223CAB0 000057e3
	ldreq    r0, [r4]                 ; 0223CAB4 00009405
	addeq    r0, r0, #0x700           ; 0223CAB8 070c8002
	ldrsheq  r1, [r0, #0xde]          ; 0223CABC fe1dd001
	cmpeq    r1, #2                   ; 0223CAC0 02005103
	bne      .loc_0223CAE0            ; 0223CAC4 0500001a
	mvn      r1, #0                   ; 0223CAC8 0010e0e3
	strh     r1, [r0, #0xde]          ; 0223CACC be1dc0e1
	ldr      r0, [r4]                 ; 0223CAD0 000094e5
	mov      r1, #0                   ; 0223CAD4 0010a0e3
	add      r0, r0, #0x700           ; 0223CAD8 070c80e2
	strh     r1, [r0, #0xe0]          ; 0223CADC b01ec0e1
.loc_0223CAE0:
	ldr      r0, [pc, #0x98]          ; 0223CAE0 98009fe5
	ldrb     r0, [r0, r5]             ; 0223CAE4 0500d0e7
	cmp      r0, #1                   ; 0223CAE8 010050e3
	bne      .loc_0223CB4C            ; 0223CAEC 1600001a
	ldr      r1, [r4]                 ; 0223CAF0 001094e5
	add      r0, r1, #0x700           ; 0223CAF4 070c81e2
	ldrsh    r0, [r0, #0xde]          ; 0223CAF8 fe0dd0e1
	cmp      r0, #3                   ; 0223CAFC 030050e3
	cmpne    r0, #6                   ; 0223CB00 06005013
	bne      .loc_0223CB24            ; 0223CB04 0600001a
	add      r0, r1, #0x700           ; 0223CB08 070c81e2
	mvn      r1, #0                   ; 0223CB0C 0010e0e3
	strh     r1, [r0, #0xde]          ; 0223CB10 be1dc0e1
	ldr      r0, [r4]                 ; 0223CB14 000094e5
	mov      r1, #0                   ; 0223CB18 0010a0e3
	add      r0, r0, #0x700           ; 0223CB1C 070c80e2
	strh     r1, [r0, #0xe0]          ; 0223CB20 b01ec0e1
.loc_0223CB24:
	ldr      r0, [r4]                 ; 0223CB24 000094e5
	add      r0, r0, #0x700           ; 0223CB28 070c80e2
	ldrh     r1, [r0, #0xe2]          ; 0223CB2C b21ed0e1
	orr      r1, r1, #4               ; 0223CB30 041081e3
	strh     r1, [r0, #0xe2]          ; 0223CB34 b21ec0e1
	ldr      r0, [r4]                 ; 0223CB38 000094e5
	add      r0, r0, #0x700           ; 0223CB3C 070c80e2
	ldrh     r1, [r0, #0xe2]          ; 0223CB40 b21ed0e1
	orr      r1, r1, #0x10            ; 0223CB44 101081e3
	strh     r1, [r0, #0xe2]          ; 0223CB48 b21ec0e1
.loc_0223CB4C:
	ldr      r0, [pc, #0x30]          ; 0223CB4C 30009fe5
	ldr      r0, [r0]                 ; 0223CB50 000090e5
	cmp      r0, #0                   ; 0223CB54 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 0223CB58 f880bd08
	ldr      r0, [r4]                 ; 0223CB5C 000094e5
	add      r0, r0, #0x700           ; 0223CB60 070c80e2
	ldrsh    r1, [r0, #0xde]          ; 0223CB64 fe1dd0e1
	cmp      r1, #5                   ; 0223CB68 050051e3
	moveq    r1, #1                   ; 0223CB6C 0110a003
	strheq   r1, [r0, #0xde]          ; 0223CB70 be1dc001
	pop      {r3, r4, r5, r6, r7, pc} ; 0223CB74 f880bde8
	.word    0x0225F900          ; 0223CB78
	.word    0x0225FBDC          ; 0223CB7C
	.word    0x0225FBF0          ; 0223CB80
	.word    0x0225FB10          ; 0223CB84


BattleFlagsSet::
; Leaf function (calls nothing)
; arm at 0x0223CB88, 0x24 bytes
; called from 2 known site(s)
	.arm
	ldr      r2, [pc, #0x18]          ; 0223CB88 18209fe5
	ldr      r1, [r2]                 ; 0223CB8C 001092e5
	add      r1, r1, #0x700           ; 0223CB90 071c81e2
	strh     r0, [r1, #0xe2]          ; 0223CB94 b20ec1e1
	ldr      r1, [r2]                 ; 0223CB98 001092e5
	add      r1, r1, #0x700           ; 0223CB9C 071c81e2
	strh     r0, [r1, #0xe4]          ; 0223CBA0 b40ec1e1
	bx       lr                       ; 0223CBA4 1eff2fe1
	.word    0x0225F900          ; 0223CBA8


BattleFlagsGet::
; Leaf function (calls nothing)
; arm at 0x0223CBAC, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0223CBAC 0c009fe5
	ldr      r0, [r0]                 ; 0223CBB0 000090e5
	add      r0, r0, #0x700           ; 0223CBB4 070c80e2
	ldrh     r0, [r0, #0xe2]          ; 0223CBB8 b20ed0e1
	bx       lr                       ; 0223CBBC 1eff2fe1
	.word    0x0225F900          ; 0223CBC0


BattleSub_0223CBC4::
; Leaf function (calls nothing)
; arm at 0x0223CBC4, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 0223CBC4 18009fe5
	ldr      r0, [r0]                 ; 0223CBC8 000090e5
	add      r0, r0, #0x700           ; 0223CBCC 070c80e2
	ldrsh    r0, [r0, #0xda]          ; 0223CBD0 fa0dd0e1
	cmp      r0, #0                   ; 0223CBD4 000050e3
	movne    r0, #1                   ; 0223CBD8 0100a013
	moveq    r0, #0                   ; 0223CBDC 0000a003
	bx       lr                       ; 0223CBE0 1eff2fe1
	.word    0x0225F900          ; 0223CBE4


BattleSub_0223CBE8::
; Leaf function (calls nothing)
; arm at 0x0223CBE8, 0xB8 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0223CBE8 30402de9
	sub      sp, sp, #0xc             ; 0223CBEC 0cd04de2
	ldr      r4, [pc, #0xa4]          ; 0223CBF0 a4409fe5
	ldr      r1, [r4]                 ; 0223CBF4 001094e5
	add      r0, r1, #0x700           ; 0223CBF8 070c81e2
	ldrsh    r0, [r0, #0xda]          ; 0223CBFC fa0dd0e1
	cmp      r0, #3                   ; 0223CC00 030050e3
	addne    sp, sp, #0xc             ; 0223CC04 0cd08d12
	movne    r0, #0                   ; 0223CC08 0000a013
	popne    {r4, r5, pc}             ; 0223CC0C 3080bd18
	add      r0, r1, #0x358           ; 0223CC10 d60f81e2
	mov      r5, #0                   ; 0223CC14 0050a0e3
	mov      r1, r5                   ; 0223CC18 0510a0e1
	add      r0, r0, #0x400           ; 0223CC1C 010b80e2
	bl       UiObjSetFlag2            ; 0223CC20 4f37faeb
	ldr      r0, [r4]                 ; 0223CC24 000094e5
	mov      r1, r5                   ; 0223CC28 0510a0e1
	add      r0, r0, #0x35c           ; 0223CC2C d70f80e2
	add      r0, r0, #0x400           ; 0223CC30 010b80e2
	bl       UiObjSetFlag2            ; 0223CC34 4a37faeb
	ldr      r0, [r4]                 ; 0223CC38 000094e5
	add      r0, r0, #0xb20           ; 0223CC3C b20e80e2
	bl       CanvasClear              ; 0223CC40 a231f9eb
	mov      r0, #0x20                ; 0223CC44 2000a0e3
	str      r0, [sp]                 ; 0223CC48 00008de5
	stmib    sp, {r0, r5}             ; 0223CC4C 21008de9
	mov      r0, r5                   ; 0223CC50 0500a0e1
	mov      r1, r5                   ; 0223CC54 0510a0e1
	mov      r2, r5                   ; 0223CC58 0520a0e1
	mov      r3, r5                   ; 0223CC5C 0530a0e1
	bl       GfxDrawClipped           ; 0223CC60 2302f9eb
	ldr      r1, [r4]                 ; 0223CC64 001094e5
	mov      r0, #1                   ; 0223CC68 0100a0e3
	add      r1, r1, #0x700           ; 0223CC6C 071c81e2
	strh     r0, [r1, #0xde]          ; 0223CC70 be0dc1e1
	ldr      r1, [r4]                 ; 0223CC74 001094e5
	mov      r2, #4                   ; 0223CC78 0420a0e3
	add      r1, r1, #0x700           ; 0223CC7C 071c81e2
	ldrsh    r3, [r1, #0xde]          ; 0223CC80 fe3dd1e1
	strh     r3, [r1, #0xe0]          ; 0223CC84 b03ec1e1
	ldr      r1, [r4]                 ; 0223CC88 001094e5
	add      r1, r1, #0x700           ; 0223CC8C 071c81e2
	strh     r2, [r1, #0xda]          ; 0223CC90 ba2dc1e1
	add      sp, sp, #0xc             ; 0223CC94 0cd08de2
	pop      {r4, r5, pc}             ; 0223CC98 3080bde8
	.word    0x0225F900          ; 0223CC9C


BattleSub_0223CCA0::
; Leaf function (calls nothing)
; arm at 0x0223CCA0, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 0223CCA0 18009fe5
	ldr      r0, [r0]                 ; 0223CCA4 000090e5
	add      r0, r0, #0x700           ; 0223CCA8 070c80e2
	ldrsh    r1, [r0, #0xda]          ; 0223CCAC fa1dd0e1
	cmp      r1, #0                   ; 0223CCB0 000051e3
	mvnne    r0, #0                   ; 0223CCB4 0000e013
	ldrsheq  r0, [r0, #0xe0]          ; 0223CCB8 f00ed001
	bx       lr                       ; 0223CCBC 1eff2fe1
	.word    0x0225F900          ; 0223CCC0


BattleSub_0223CCC4::
; Leaf function (calls nothing)
; arm at 0x0223CCC4, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 0223CCC4 0c109fe5
	ldr      r1, [r1]                 ; 0223CCC8 001091e5
	add      r1, r1, #0x700           ; 0223CCCC 071c81e2
	strh     r0, [r1, #0xde]          ; 0223CCD0 be0dc1e1
	bx       lr                       ; 0223CCD4 1eff2fe1
	.word    0x0225F900          ; 0223CCD8


BattleSub_0223CCDC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0223CCDC, 0x8C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0223CCDC 38402de9
	ldr      r5, [pc, #0x78]          ; 0223CCE0 78509fe5
	mov      r4, #0                   ; 0223CCE4 0040a0e3
	ldr      r0, [r5]                 ; 0223CCE8 000095e5
	mov      r1, #0x100               ; 0223CCEC 011ca0e3
	add      r0, r0, #0x700           ; 0223CCF0 070c80e2
	strh     r1, [r0, #0xd8]          ; 0223CCF4 b81dc0e1
	ldr      r1, [r5]                 ; 0223CCF8 001095e5
	mov      r0, r4                   ; 0223CCFC 0400a0e1
	add      r1, r1, #0x700           ; 0223CD00 071c81e2
	strh     r4, [r1, #0xe6]          ; 0223CD04 b64ec1e1
	ldr      r2, [r5]                 ; 0223CD08 002095e5
	mov      r1, #0xe                 ; 0223CD0C 0e10a0e3
	add      r2, r2, #0x324           ; 0223CD10 c92f82e2
	add      r2, r2, #0x400           ; 0223CD14 012b82e2
	bl       Memset_020CA784          ; 0223CD18 9936faeb
	; ptr 0x0225F304
	ldr      r3, [pc, #0x40]          ; 0223CD1C 40309fe5
.loc_0223CD20:
	lsl      r2, r4, #1               ; 0223CD20 8420a0e1
	ldr      r0, [r5]                 ; 0223CD24 000095e5
	ldr      r1, [r3, r2, lsl #2]     ; 0223CD28 021193e7
	add      r0, r0, r4, lsl #3       ; 0223CD2C 840180e0
	str      r1, [r0, #0x760]         ; 0223CD30 601780e5
	add      r2, r3, r2, lsl #2       ; 0223CD34 022183e0
	add      r0, r4, #1               ; 0223CD38 010084e2
	ldr      r1, [r5]                 ; 0223CD3C 001095e5
	lsl      r0, r0, #0x10            ; 0223CD40 0008a0e1
	add      r1, r1, r4, lsl #3       ; 0223CD44 841181e0
	ldr      r2, [r2, #4]             ; 0223CD48 042092e5
	asr      r4, r0, #0x10            ; 0223CD4C 4048a0e1
	str      r2, [r1, #0x764]         ; 0223CD50 642781e5
	cmp      r4, #0xf                 ; 0223CD54 0f0054e3
	blt      .loc_0223CD20            ; 0223CD58 f0ffffba
	pop      {r3, r4, r5, pc}         ; 0223CD5C 3880bde8
	.word    0x0225F900          ; 0223CD60
	.word    0x0225F304          ; 0223CD64


BattleSub_0223CD68::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0223CD68, 0x100 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0223CD68 30402de9
	sub      sp, sp, #0xc             ; 0223CD6C 0cd04de2
	ldr      r5, [pc, #0xe8]          ; 0223CD70 e8509fe5
	mov      r4, #0                   ; 0223CD74 0040a0e3
	ldr      r1, [r5]                 ; 0223CD78 001095e5
	mov      r0, r4                   ; 0223CD7C 0400a0e1
	add      r1, r1, #0x324           ; 0223CD80 c91f81e2
	add      r2, r1, #0x400           ; 0223CD84 012b81e2
	mov      r1, #0xe                 ; 0223CD88 0e10a0e3
	bl       Sub_020CA888             ; 0223CD8C bd36faeb
	ldr      r1, [r5]                 ; 0223CD90 001095e5
	ldrb     r0, [r1, #0xbbc]         ; 0223CD94 bc0bd1e5
	cmp      r0, #0                   ; 0223CD98 000050e3
	beq      .loc_0223CDE0            ; 0223CD9C 0f00000a
	add      r0, r1, #0xb20           ; 0223CDA0 b20e81e2
	bl       CanvasClear              ; 0223CDA4 4931f9eb
	ldr      r0, [r5]                 ; 0223CDA8 000095e5
	add      r0, r0, #0xb20           ; 0223CDAC b20e80e2
	bl       GfxResourceFree          ; 0223CDB0 1831f9eb
	ldr      r1, [r5]                 ; 0223CDB4 001095e5
	mov      r0, #0x20                ; 0223CDB8 2000a0e3
	strb     r4, [r1, #0xbbc]         ; 0223CDBC bc4bc1e5
	str      r0, [sp]                 ; 0223CDC0 00008de5
	str      r0, [sp, #4]             ; 0223CDC4 04008de5
	mov      r0, r4                   ; 0223CDC8 0400a0e1
	mov      r1, r4                   ; 0223CDCC 0410a0e1
	mov      r2, r4                   ; 0223CDD0 0420a0e1
	mov      r3, r4                   ; 0223CDD4 0430a0e1
	str      r4, [sp, #8]             ; 0223CDD8 08408de5
	bl       GfxDrawClipped           ; 0223CDDC c401f9eb
.loc_0223CDE0:
	; ptr 0x0225F304
	ldr      r4, [pc, #0x7c]          ; 0223CDE0 7c409fe5
	ldr      r1, [pc, #0x74]          ; 0223CDE4 74109fe5
	mov      r5, #0                   ; 0223CDE8 0050a0e3
.loc_0223CDEC:
	lsl      r3, r5, #1               ; 0223CDEC 8530a0e1
	ldr      r0, [r1]                 ; 0223CDF0 000091e5
	ldr      r2, [r4, r3, lsl #2]     ; 0223CDF4 032194e7
	add      r0, r0, r5, lsl #3       ; 0223CDF8 850180e0
	str      r2, [r0, #0x760]         ; 0223CDFC 602780e5
	add      r3, r4, r3, lsl #2       ; 0223CE00 033184e0
	add      r0, r5, #1               ; 0223CE04 010085e2
	ldr      r2, [r1]                 ; 0223CE08 002091e5
	lsl      r0, r0, #0x10            ; 0223CE0C 0008a0e1
	add      r2, r2, r5, lsl #3       ; 0223CE10 852182e0
	ldr      r3, [r3, #4]             ; 0223CE14 043093e5
	asr      r5, r0, #0x10            ; 0223CE18 4058a0e1
	str      r3, [r2, #0x764]         ; 0223CE1C 643782e5
	cmp      r5, #0xf                 ; 0223CE20 0f0055e3
	blt      .loc_0223CDEC            ; 0223CE24 f0ffffba
	ldr      r1, [pc, #0x30]          ; 0223CE28 30109fe5
	mov      r3, #0x100               ; 0223CE2C 013ca0e3
	ldr      r0, [r1]                 ; 0223CE30 000091e5
	mov      r2, #0                   ; 0223CE34 0020a0e3
	add      r0, r0, #0x700           ; 0223CE38 070c80e2
	strh     r3, [r0, #0xd8]          ; 0223CE3C b83dc0e1
	ldr      r0, [r1]                 ; 0223CE40 000091e5
	add      r0, r0, #0x700           ; 0223CE44 070c80e2
	strh     r2, [r0, #0xe6]          ; 0223CE48 b62ec0e1
	ldr      r0, [r1]                 ; 0223CE4C 000091e5
	add      r0, r0, #0x700           ; 0223CE50 070c80e2
	strh     r2, [r0, #0xda]          ; 0223CE54 ba2dc0e1
	add      sp, sp, #0xc             ; 0223CE58 0cd08de2
	pop      {r4, r5, pc}             ; 0223CE5C 3080bde8
	.word    0x0225F900          ; 0223CE60
	.word    0x0225F304          ; 0223CE64


BattleSub_0223CE68::
; General logic (not yet identified)
; arm at 0x0223CE68, 0x74 bytes
; calls: BattleSub_0223CEDC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0223CE68 10402de9
	mov      r4, r1                   ; 0223CE6C 0140a0e1
	cmp      r0, #7                   ; 0223CE70 070050e3
	bne      .loc_0223CE84            ; 0223CE74 0200001a
	ldr      r2, [pc, #0x58]          ; 0223CE78 58209fe5
	mov      r1, #2                   ; 0223CE7C 0210a0e3
	b        .loc_0223CE8C            ; 0223CE80 010000ea
.loc_0223CE84:
	ldr      r2, [pc, #0x4c]          ; 0223CE84 4c209fe5
	mov      r1, #0                   ; 0223CE88 0010a0e3
.loc_0223CE8C:
	ldr      r2, [r2]                 ; 0223CE8C 002092e5
	add      r2, r2, #0x324           ; 0223CE90 c92f82e2
	add      r2, r2, #0x400           ; 0223CE94 012b82e2
	add      r0, r2, r0, lsl #2       ; 0223CE98 000182e0
	bl       Sub_020CA930             ; 0223CE9C a336faeb
	cmp      r4, #7                   ; 0223CEA0 070054e3
	bne      .loc_0223CEB4            ; 0223CEA4 0200001a
	ldr      r0, [pc, #0x28]          ; 0223CEA8 28009fe5
	mov      r1, #3                   ; 0223CEAC 0310a0e3
	b        .loc_0223CEBC            ; 0223CEB0 010000ea
.loc_0223CEB4:
	ldr      r0, [pc, #0x1c]          ; 0223CEB4 1c009fe5
	mov      r1, #1                   ; 0223CEB8 0110a0e3
.loc_0223CEBC:
	ldr      r0, [r0]                 ; 0223CEBC 000090e5
	add      r0, r0, #0x324           ; 0223CEC0 c90f80e2
	add      r0, r0, #0x400           ; 0223CEC4 010b80e2
	add      r0, r0, r4, lsl #2       ; 0223CEC8 040180e0
	bl       Sub_020CA930             ; 0223CECC 9736faeb
	bl       BattleSub_0223CEDC       ; 0223CED0 010000eb
	pop      {r4, pc}                 ; 0223CED4 1080bde8
	.word    0x0225F900          ; 0223CED8


BattleSub_0223CEDC::
; General logic (not yet identified)
; arm at 0x0223CEDC, 0x18C bytes
; calls: BattleSub_0223EEFC
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0223CEDC f0402de9
	sub      sp, sp, #0x5c            ; 0223CEE0 5cd04de2
	; ptr 0x0225EE78
	ldr      ip, [pc, #0x170]         ; 0223CEE4 70c19fe5
	add      r4, sp, #0x1c            ; 0223CEE8 1c408de2
	ldm      ip!, {r0, r1, r2, r3}    ; 0223CEEC 0f00bce8
	mov      r5, r4                   ; 0223CEF0 0450a0e1
	stm      r4!, {r0, r1, r2, r3}    ; 0223CEF4 0f00a4e8
	ldm      ip!, {r0, r1, r2, r3}    ; 0223CEF8 0f00bce8
	stm      r4!, {r0, r1, r2, r3}    ; 0223CEFC 0f00a4e8
	ldm      ip!, {r0, r1, r2, r3}    ; 0223CF00 0f00bce8
	stm      r4!, {r0, r1, r2, r3}    ; 0223CF04 0f00a4e8
	ldm      ip, {r0, r1, r2, r3}     ; 0223CF08 0f009ce8
	ldr      r6, [pc, #0x14c]         ; 0223CF0C 4c619fe5
	stm      r4, {r0, r1, r2, r3}     ; 0223CF10 0f0084e8
	ldr      r0, [r6]                 ; 0223CF14 000096e5
	add      r0, r0, #0xb20           ; 0223CF18 b20e80e2
	bl       CanvasClear              ; 0223CF1C eb30f9eb
	ldr      r0, [r6]                 ; 0223CF20 000096e5
	add      r0, r0, #0x700           ; 0223CF24 070c80e2
	ldrsh    r1, [r0, #0xe0]          ; 0223CF28 f01ed0e1
	cmp      r1, #7                   ; 0223CF2C 070051e3
	bne      .loc_0223CFB4            ; 0223CF30 1f00001a
	ldrsh    r0, [r0, #0xde]          ; 0223CF34 fe0dd0e1
	add      r0, r0, #0xa             ; 0223CF38 0a0080e2
	lsl      r0, r0, #0x10            ; 0223CF3C 0008a0e1
	asr      r0, r0, #0x10            ; 0223CF40 4008a0e1
	bl       BattleSub_0223EEFC       ; 0223CF44 ec0700eb
	add      r4, sp, #8               ; 0223CF48 08408de2
	mov      r1, r0                   ; 0223CF4C 0010a0e1
	mov      r0, r4                   ; 0223CF50 0400a0e1
	bl       Strcpy                   ; 0223CF54 3877f7eb
	ldr      r6, [r6]                 ; 0223CF58 006096e5
	mov      r0, r4                   ; 0223CF5C 0400a0e1
	add      r1, r6, #0x700           ; 0223CF60 071c86e2
	ldrsh    r1, [r1, #0xe0]          ; 0223CF64 f01ed1e1
	lsl      r1, r1, #1               ; 0223CF68 8110a0e1
	add      r1, r1, #1               ; 0223CF6C 011081e2
	ldr      r7, [r5, r1, lsl #2]     ; 0223CF70 017195e7
	bl       Memcpy_0201AD98          ; 0223CF74 8777f7eb
	add      r1, r6, #0x700           ; 0223CF78 071c86e2
	ldrsh    ip, [r1, #0xe0]          ; 0223CF7C f0ced1e1
	mvn      r1, #0                   ; 0223CF80 0010e0e3
	mov      r2, r7                   ; 0223CF84 0720a0e1
	lsl      ip, ip, #1               ; 0223CF88 8cc0a0e1
	ldr      r5, [r5, ip, lsl #2]     ; 0223CF8C 0c5195e7
	mov      r3, #0                   ; 0223CF90 0030a0e3
	stm      sp, {r1, r4}             ; 0223CF94 12008de8
	sub      r1, r5, r0, lsl #1       ; 0223CF98 801045e0
	add      r0, r6, #0xb20           ; 0223CF9C b20e86e2
	bl       CanvasDrawText           ; 0223CFA0 b530f9eb
	add      r0, r6, #0xb20           ; 0223CFA4 b20e86e2
	bl       CanvasUpload             ; 0223CFA8 bd30f9eb
	add      sp, sp, #0x5c            ; 0223CFAC 5cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0223CFB0 f080bde8
.loc_0223CFB4:
	ldr      r0, [pc, #0xa8]          ; 0223CFB4 a8009fe5
	ldr      r0, [r0]                 ; 0223CFB8 000090e5
	cmp      r0, #0                   ; 0223CFBC 000050e3
	beq      .loc_0223CFD4            ; 0223CFC0 0300000a
	cmp      r1, #5                   ; 0223CFC4 050051e3
	bne      .loc_0223CFD4            ; 0223CFC8 0100001a
	mov      r0, #0x23                ; 0223CFCC 2300a0e3
	b        .loc_0223CFE0            ; 0223CFD0 020000ea
.loc_0223CFD4:
	add      r0, r1, #0xa             ; 0223CFD4 0a0081e2
	lsl      r0, r0, #0x10            ; 0223CFD8 0008a0e1
	asr      r0, r0, #0x10            ; 0223CFDC 4008a0e1
.loc_0223CFE0:
	bl       BattleSub_0223EEFC       ; 0223CFE0 c50700eb
	mov      r1, r0                   ; 0223CFE4 0010a0e1
	add      r0, sp, #8               ; 0223CFE8 08008de2
	bl       Strcpy                   ; 0223CFEC 1277f7eb
	ldr      r0, [pc, #0x68]          ; 0223CFF0 68009fe5
	add      r4, sp, #8               ; 0223CFF4 08408de2
	ldr      r6, [r0]                 ; 0223CFF8 006090e5
	add      r5, sp, #0x1c            ; 0223CFFC 1c508de2
	add      r0, r6, #0x700           ; 0223D000 070c86e2
	ldrsh    r1, [r0, #0xe0]          ; 0223D004 f01ed0e1
	mov      r0, r4                   ; 0223D008 0400a0e1
	lsl      r1, r1, #1               ; 0223D00C 8110a0e1
	add      r1, r1, #1               ; 0223D010 011081e2
	ldr      r7, [r5, r1, lsl #2]     ; 0223D014 017195e7
	bl       Memcpy_0201AD98          ; 0223D018 5e77f7eb
	add      r1, r6, #0x700           ; 0223D01C 071c86e2
	ldrsh    r3, [r1, #0xe0]          ; 0223D020 f03ed1e1
	mvn      r1, #0                   ; 0223D024 0010e0e3
	mov      r2, r7                   ; 0223D028 0720a0e1
	lsl      r3, r3, #1               ; 0223D02C 8330a0e1
	ldr      r5, [r5, r3, lsl #2]     ; 0223D030 035195e7
	mov      r3, #0                   ; 0223D034 0030a0e3
	str      r1, [sp]                 ; 0223D038 00108de5
	sub      r1, r5, r0, lsl #1       ; 0223D03C 801045e0
	add      r0, r6, #0xb20           ; 0223D040 b20e86e2
	str      r4, [sp, #4]             ; 0223D044 04408de5
	bl       CanvasDrawText           ; 0223D048 8b30f9eb
	add      r0, r6, #0xb20           ; 0223D04C b20e86e2
	bl       CanvasUpload             ; 0223D050 9330f9eb
	add      sp, sp, #0x5c            ; 0223D054 5cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0223D058 f080bde8
	.word    0x0225EE78          ; 0223D05C
	.word    0x0225F900          ; 0223D060
	.word    0x0225FB10          ; 0223D064


BattleSub_0223D068::
; Uses multiply instructions
; Contains a loop
; arm at 0x0223D068, 0x1854 bytes
; calls: BattleSub_02245BA4, BattleSub_0223CEDC, Sub_0223F3A4, BattleSub_0223CE68
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0223D068 f04f2de9
	sub      sp, sp, #0x14c           ; 0223D06C 53df4de2
	; ptr 0x0225EEB8
	ldr      r8, [pc, #0xf90]         ; 0223D070 908f9fe5
	add      r7, sp, #0x98            ; 0223D074 98708de2
	mov      r6, #0                   ; 0223D078 0060a0e3
	mov      r4, #0xb                 ; 0223D07C 0b40a0e3
.loc_0223D080:
	ldm      r8!, {r0, r1, r2, r3}    ; 0223D080 0f00b8e8
	stm      r7!, {r0, r1, r2, r3}    ; 0223D084 0f00a7e8
	subs     r4, r4, #1               ; 0223D088 014054e2
	ldr      r5, [pc, #0xf78]         ; 0223D08C 785f9fe5
	bne      .loc_0223D080            ; 0223D090 faffff1a
	ldr      r0, [r8]                 ; 0223D094 000098e5
	; ptr 0x0225EE40
	ldr      r4, [pc, #0xf70]         ; 0223D098 704f9fe5
	add      r3, sp, #0xc             ; 0223D09C 0c308de2
	str      r0, [r7]                 ; 0223D0A0 000087e5
	mov      fp, #1                   ; 0223D0A4 01b0a0e3
	mov      r2, #0xe                 ; 0223D0A8 0e20a0e3
.loc_0223D0AC:
	ldrh     r0, [r4, #2]             ; 0223D0AC b200d4e1
	ldrh     r1, [r4], #4             ; 0223D0B0 b410d4e0
	subs     r2, r2, #1               ; 0223D0B4 012052e2
	strh     r0, [r3, #2]             ; 0223D0B8 b200c3e1
	strh     r1, [r3], #4             ; 0223D0BC b410c3e0
	mov      r7, #0x20                ; 0223D0C0 2070a0e3
	bne      .loc_0223D0AC            ; 0223D0C4 f8ffff1a
	ldr      r0, [r5]                 ; 0223D0C8 000095e5
	add      r1, r0, #0x700           ; 0223D0CC 071c80e2
	ldrsh    r2, [r1, #0xda]          ; 0223D0D0 fa2dd1e1
	cmp      r2, #0                   ; 0223D0D4 000052e3
	addeq    sp, sp, #0x14c           ; 0223D0D8 53df8d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223D0DC f08fbd08
	cmp      r2, #5                   ; 0223D0E0 050052e3
	addls    pc, pc, r2, lsl #2       ; 0223D0E4 02f18f90
	b        .loc_0223E40C            ; 0223D0E8 c70400ea
.loc_0223D0EC:
	b        .loc_0223E40C            ; 0223D0EC c60400ea
.loc_0223D0F0:
	b        .loc_0223D104            ; 0223D0F0 030000ea
.loc_0223D0F4:
	b        .loc_0223D35C            ; 0223D0F4 980000ea
.loc_0223D0F8:
	b        .loc_0223D390            ; 0223D0F8 a40000ea
.loc_0223D0FC:
	b        .loc_0223E318            ; 0223D0FC 850400ea
.loc_0223D100:
	b        .loc_0223E378            ; 0223D100 9c0400ea
.loc_0223D104:
	add      r0, r0, #0x100           ; 0223D104 010c80e2
	strh     fp, [r0, #0xa8]          ; 0223D108 b8bac0e1
	ldr      r0, [r5]                 ; 0223D10C 000095e5
	add      r0, r0, #0x700           ; 0223D110 070c80e2
	ldrsh    r0, [r0, #0xde]          ; 0223D114 fe0dd0e1
	cmp      r0, #0                   ; 0223D118 000050e3
	blt      .loc_0223D13C            ; 0223D11C 060000ba
	add      r2, sp, #0x98            ; 0223D120 98208de2
	add      r0, r0, r0, lsl #1       ; 0223D124 800080e0
	ldr      r1, [r2, r0, lsl #2]     ; 0223D128 001192e7
	add      r0, r0, #1               ; 0223D12C 010080e2
	str      r1, [sp, #0xec]          ; 0223D130 ec108de5
	ldr      r0, [r2, r0, lsl #2]     ; 0223D134 000192e7
	str      r0, [sp, #0xf0]          ; 0223D138 f0008de5
.loc_0223D13C:
	mov      sl, #0                   ; 0223D13C 00a0a0e3
	add      r8, sp, #0x74            ; 0223D140 74808de2
	add      r7, sp, #0x98            ; 0223D144 98708de2
	mvn      r4, #0                   ; 0223D148 0040e0e3
.loc_0223D14C:
	ldr      r1, [r5]                 ; 0223D14C 001095e5
	add      r0, r1, sl, lsl #2       ; 0223D150 0a0181e0
	ldr      r0, [r0, #0x724]         ; 0223D154 240790e5
	cmp      r0, r4                   ; 0223D158 040050e1
	bne      .loc_0223D1EC            ; 0223D15C 2200001a
	cmp      sl, #7                   ; 0223D160 07005ae3
	bne      .loc_0223D178            ; 0223D164 0300001a
	add      r0, r1, #0x700           ; 0223D168 070c81e2
	ldrsh    r0, [r0, #0xde]          ; 0223D16C fe0dd0e1
	cmp      r0, #0                   ; 0223D170 000050e3
	blt      .loc_0223D1EC            ; 0223D174 1c0000ba
.loc_0223D178:
	ldr      r1, [r5]                 ; 0223D178 001095e5
	add      sb, sl, sl, lsl #1       ; 0223D17C 8a908ae0
	add      r0, r1, #0x700           ; 0223D180 070c81e2
	add      r2, r1, sl, lsl #3       ; 0223D184 8a2181e0
	ldrsh    r3, [r0, #0xd8]          ; 0223D188 f83dd0e1
	ldr      r0, [r2, #0x760]         ; 0223D18C 600792e5
	add      r1, r7, sb, lsl #2       ; 0223D190 091187e0
	add      r0, r3, r0               ; 0223D194 000083e0
	str      r0, [sp]                 ; 0223D198 00008de5
	ldr      r2, [r2, #0x764]         ; 0223D19C 642792e5
	mov      r0, r8                   ; 0223D1A0 0800a0e1
	str      r2, [sp, #4]             ; 0223D1A4 04208de5
	ldr      r1, [r1, #8]             ; 0223D1A8 081091e5
	mov      r2, fp                   ; 0223D1AC 0b20a0e1
	add      r1, r1, #0x20            ; 0223D1B0 201081e2
	mov      r3, r6                   ; 0223D1B4 0630a0e1
	and      r1, r1, #0xff            ; 0223D1B8 ff1001e2
	bl       Sub_020CA7AC             ; 0223D1BC 7a35faeb
	stm      sp, {r6, r8}             ; 0223D1C0 40018de8
	ldr      r0, [r5]                 ; 0223D1C4 000095e5
	add      r2, r7, sb, lsl #2       ; 0223D1C8 092187e0
	ldr      r3, [r2, #4]             ; 0223D1CC 043092e5
	add      r0, r0, #0x324           ; 0223D1D0 c90f80e2
	add      r0, r0, #0x400           ; 0223D1D4 010b80e2
	ldr      r1, [r7, sb, lsl #2]     ; 0223D1D8 091197e7
	add      r0, r0, sl, lsl #2       ; 0223D1DC 0a0180e0
	mov      r2, r6                   ; 0223D1E0 0620a0e1
	and      r3, r3, #0xff            ; 0223D1E4 ff3003e2
	bl       Sub_020CA7D4             ; 0223D1E8 7935faeb
.loc_0223D1EC:
	add      r0, sl, #1               ; 0223D1EC 01008ae2
	lsl      r0, r0, #0x10            ; 0223D1F0 0008a0e1
	asr      sl, r0, #0x10            ; 0223D1F4 40a8a0e1
	cmp      sl, #0xf                 ; 0223D1F8 0f005ae3
	ldr      sb, [pc, #0xe08]         ; 0223D1FC 089e9fe5
	blt      .loc_0223D14C            ; 0223D200 d1ffffba
	ldr      r0, [sb]                 ; 0223D204 000099e5
	mov      r8, #3                   ; 0223D208 0380a0e3
	add      r0, r0, #0x700           ; 0223D20C 070c80e2
	ldrsh    r1, [r0, #0xda]          ; 0223D210 fa1dd0e1
	mov      r7, #2                   ; 0223D214 0270a0e3
	mov      sl, #0                   ; 0223D218 00a0a0e3
	add      r1, r1, #1               ; 0223D21C 011081e2
	strh     r1, [r0, #0xda]          ; 0223D220 ba1dc0e1
.loc_0223D224:
	ldr      r1, [sb]                 ; 0223D224 001099e5
	add      r0, r1, #0x700           ; 0223D228 070c81e2
	ldrsh    r0, [r0, #0xe0]          ; 0223D22C f00ed0e1
	cmp      r0, sl                   ; 0223D230 0a0050e1
	bne      .loc_0223D258            ; 0223D234 0700001a
	add      r0, r1, #0x324           ; 0223D238 c90f81e2
	cmp      sl, #7                   ; 0223D23C 07005ae3
	add      r0, r0, #0x400           ; 0223D240 010b80e2
	bne      .loc_0223D250            ; 0223D244 0100001a
	mov      r1, r8                   ; 0223D248 0810a0e1
	b        .loc_0223D274            ; 0223D24C 080000ea
.loc_0223D250:
	mov      r1, #1                   ; 0223D250 0110a0e3
	b        .loc_0223D274            ; 0223D254 060000ea
.loc_0223D258:
	add      r0, r1, #0x324           ; 0223D258 c90f81e2
	cmp      sl, #7                   ; 0223D25C 07005ae3
	add      r0, r0, #0x400           ; 0223D260 010b80e2
	bne      .loc_0223D270            ; 0223D264 0100001a
	mov      r1, r7                   ; 0223D268 0710a0e1
	b        .loc_0223D274            ; 0223D26C 000000ea
.loc_0223D270:
	mov      r1, r6                   ; 0223D270 0610a0e1
.loc_0223D274:
	add      r0, r0, sl, lsl #2       ; 0223D274 0a0180e0
	bl       Sub_020CA930             ; 0223D278 ac35faeb
	add      r0, sl, #1               ; 0223D27C 01008ae2
	lsl      r0, r0, #0x10            ; 0223D280 0008a0e1
	asr      sl, r0, #0x10            ; 0223D284 40a8a0e1
	cmp      sl, #8                   ; 0223D288 08005ae3
	mov      fp, #3                   ; 0223D28C 03b0a0e3
	mov      r4, #1                   ; 0223D290 0140a0e3
	blt      .loc_0223D224            ; 0223D294 e2ffffba
	ldr      r0, [sb]                 ; 0223D298 000099e5
	mov      r1, r6                   ; 0223D29C 0610a0e1
	add      r0, r0, #0x358           ; 0223D2A0 d60f80e2
	add      r0, r0, #0x400           ; 0223D2A4 010b80e2
	bl       UiObjSetFlag2            ; 0223D2A8 ad35faeb
	ldr      r0, [sb]                 ; 0223D2AC 000099e5
	mov      r1, r6                   ; 0223D2B0 0610a0e1
	add      r0, r0, #0x35c           ; 0223D2B4 d70f80e2
	add      r0, r0, #0x400           ; 0223D2B8 010b80e2
	bl       UiObjSetFlag2            ; 0223D2BC a835faeb
	ldr      r1, [sb]                 ; 0223D2C0 001099e5
	add      r7, sp, #0x44            ; 0223D2C4 44708de2
	strb     r4, [r1, #0xbbc]         ; 0223D2C8 bc4bc1e5
	mov      r0, r7                   ; 0223D2CC 0700a0e1
	mov      r1, r6                   ; 0223D2D0 0610a0e1
	mov      r2, #0x30                ; 0223D2D4 3020a0e3
	bl       MiCpuFill8               ; 0223D2D8 2a2bf7eb
	ldr      r0, [sb]                 ; 0223D2DC 000099e5
	mov      r2, #0x20                ; 0223D2E0 2020a0e3
	strh     r2, [sp, #0x64]          ; 0223D2E4 b426cde1
	mov      r2, #0x18                ; 0223D2E8 1820a0e3
	mov      r1, r7                   ; 0223D2EC 0710a0e1
	add      r0, r0, #0xb20           ; 0223D2F0 b20e80e2
	str      fp, [sp, #0x58]          ; 0223D2F4 58b08de5
	str      r6, [sp, #0x44]          ; 0223D2F8 44608de5
	str      r6, [sp, #0x48]          ; 0223D2FC 48608de5
	str      r6, [sp, #0x4c]          ; 0223D300 4c608de5
	str      r4, [sp, #0x50]          ; 0223D304 50408de5
	str      r4, [sp, #0x60]          ; 0223D308 60408de5
	strh     r2, [sp, #0x66]          ; 0223D30C b626cde1
	str      r6, [sp, #0x54]          ; 0223D310 54608de5
	str      r6, [sp, #0x5c]          ; 0223D314 5c608de5
	strh     r6, [sp, #0x68]          ; 0223D318 b866cde1
	strh     r6, [sp, #0x6a]          ; 0223D31C ba66cde1
	strh     r6, [sp, #0x6c]          ; 0223D320 bc66cde1
	bl       Thunk_02088E5C           ; 0223D324 cc2ef9eb
	ldr      r0, [sb]                 ; 0223D328 000099e5
	mov      r1, #0x100               ; 0223D32C 011ca0e3
	add      r0, r0, #0x700           ; 0223D330 070c80e2
	strh     r1, [r0, #0xd8]          ; 0223D334 b81dc0e1
	bl       BattleSub_02245BA4       ; 0223D338 192200eb
	cmp      r0, #0                   ; 0223D33C 000050e3
	bne      .loc_0223E40C            ; 0223D340 3104001a
	ldr      r0, [sb]                 ; 0223D344 000099e5
	add      r0, r0, #0x700           ; 0223D348 070c80e2
	ldrh     r1, [r0, #0xe2]          ; 0223D34C b21ed0e1
	orr      r1, r1, #8               ; 0223D350 081081e3
	strh     r1, [r0, #0xe2]          ; 0223D354 b21ec0e1
	b        .loc_0223E40C            ; 0223D358 2b0400ea
.loc_0223D35C:
	ldrsh    r0, [r1, #0xd8]          ; 0223D35C f80dd1e1
	sub      r0, r0, #0x10            ; 0223D360 100040e2
	strh     r0, [r1, #0xd8]          ; 0223D364 b80dc1e1
	ldr      r0, [r5]                 ; 0223D368 000095e5
	add      r0, r0, #0x700           ; 0223D36C 070c80e2
	ldrsh    r1, [r0, #0xd8]          ; 0223D370 f81dd0e1
	cmp      r1, #0                   ; 0223D374 000051e3
	bne      .loc_0223E40C            ; 0223D378 2304001a
	ldrsh    r1, [r0, #0xda]          ; 0223D37C fa1dd0e1
	add      r1, r1, #1               ; 0223D380 011081e2
	strh     r1, [r0, #0xda]          ; 0223D384 ba1dc0e1
	bl       BattleSub_0223CEDC       ; 0223D388 d3feffeb
	b        .loc_0223E40C            ; 0223D38C 1e0400ea
.loc_0223D390:
	add      r0, r0, #0x100           ; 0223D390 010c80e2
	strh     fp, [r0, #0xa8]          ; 0223D394 b8bac0e1
	ldr      r0, [r5]                 ; 0223D398 000095e5
	mov      sb, #0                   ; 0223D39C 0090a0e3
	add      r0, r0, #0x700           ; 0223D3A0 070c80e2
	strh     sb, [r0, #0xe6]          ; 0223D3A4 b69ec0e1
	ldr      r8, [r5]                 ; 0223D3A8 008095e5
	mov      r2, r7                   ; 0223D3AC 0720a0e1
	add      r0, r8, #0x700           ; 0223D3B0 070c88e2
	ldrsh    r4, [r0, #0xe0]          ; 0223D3B4 f04ed0e1
	mov      r3, r7                   ; 0223D3B8 0730a0e1
	str      sb, [sp]                 ; 0223D3BC 00908de5
	str      sb, [sp, #4]             ; 0223D3C0 04908de5
	ldr      r1, [r8, #0x764]         ; 0223D3C4 641798e5
	ldrsh    r0, [r0, #0xd8]          ; 0223D3C8 f80dd0e1
	ldr      r8, [r8, #0x760]         ; 0223D3CC 608798e5
	sub      r1, r1, r0               ; 0223D3D0 001041e0
	lsl      r0, r8, #0x10            ; 0223D3D4 0808a0e1
	lsl      r1, r1, #0x10            ; 0223D3D8 0118a0e1
	asr      r0, r0, #0x10            ; 0223D3DC 4008a0e1
	asr      r1, r1, #0x10            ; 0223D3E0 4118a0e1
	bl       Sub_0223F3A4             ; 0223D3E4 ee0700eb
	cmp      r0, #0                   ; 0223D3E8 000050e3
	beq      .loc_0223D408            ; 0223D3EC 0500000a
	ldr      r2, [r5]                 ; 0223D3F0 002095e5
	mov      r1, sb                   ; 0223D3F4 0910a0e1
	add      r0, r2, #0x700           ; 0223D3F8 070c82e2
	ldrsh    r0, [r0, #0xe0]          ; 0223D3FC f00ed0e1
	cmp      r0, #0                   ; 0223D400 000050e3
	b        .loc_0223D5D0            ; 0223D404 710000ea
.loc_0223D408:
	ldr      r3, [r5]                 ; 0223D408 003095e5
	mov      r2, r7                   ; 0223D40C 0720a0e1
	str      sb, [sp]                 ; 0223D410 00908de5
	str      sb, [sp, #4]             ; 0223D414 04908de5
	add      r0, r3, #0x700           ; 0223D418 070c83e2
	ldrsh    r0, [r0, #0xd8]          ; 0223D41C f80dd0e1
	ldr      r1, [r3, #0x76c]         ; 0223D420 6c1793e5
	ldr      r3, [r3, #0x768]         ; 0223D424 683793e5
	add      r1, r1, r0               ; 0223D428 001081e0
	lsl      r0, r3, #0x10            ; 0223D42C 0308a0e1
	lsl      r1, r1, #0x10            ; 0223D430 0118a0e1
	mov      r3, r7                   ; 0223D434 0730a0e1
	asr      r0, r0, #0x10            ; 0223D438 4008a0e1
	asr      r1, r1, #0x10            ; 0223D43C 4118a0e1
	bl       Sub_0223F3A4             ; 0223D440 d70700eb
	cmp      r0, #0                   ; 0223D444 000050e3
	beq      .loc_0223D464            ; 0223D448 0500000a
	ldr      r2, [r5]                 ; 0223D44C 002095e5
	mov      r1, #1                   ; 0223D450 0110a0e3
	add      r0, r2, #0x700           ; 0223D454 070c82e2
	ldrsh    r0, [r0, #0xe0]          ; 0223D458 f00ed0e1
	cmp      r0, #1                   ; 0223D45C 010050e3
	b        .loc_0223D5D0            ; 0223D460 5a0000ea
.loc_0223D464:
	ldr      r1, [r5]                 ; 0223D464 001095e5
	mov      r2, r7                   ; 0223D468 0720a0e1
	str      sb, [sp]                 ; 0223D46C 00908de5
	str      sb, [sp, #4]             ; 0223D470 04908de5
	add      r0, r1, #0x700           ; 0223D474 070c81e2
	ldrsh    r0, [r0, #0xd8]          ; 0223D478 f80dd0e1
	ldr      r3, [r1, #0x770]         ; 0223D47C 703791e5
	ldr      r1, [r1, #0x774]         ; 0223D480 741791e5
	add      r0, r3, r0               ; 0223D484 000083e0
	lsl      r0, r0, #0x10            ; 0223D488 0008a0e1
	lsl      r1, r1, #0x10            ; 0223D48C 0118a0e1
	mov      r3, r7                   ; 0223D490 0730a0e1
	asr      r0, r0, #0x10            ; 0223D494 4008a0e1
	asr      r1, r1, #0x10            ; 0223D498 4118a0e1
	bl       Sub_0223F3A4             ; 0223D49C c00700eb
	cmp      r0, #0                   ; 0223D4A0 000050e3
	beq      .loc_0223D4C0            ; 0223D4A4 0500000a
	ldr      r2, [r5]                 ; 0223D4A8 002095e5
	mov      r1, #2                   ; 0223D4AC 0210a0e3
	add      r0, r2, #0x700           ; 0223D4B0 070c82e2
	ldrsh    r0, [r0, #0xe0]          ; 0223D4B4 f00ed0e1
	cmp      r0, #2                   ; 0223D4B8 020050e3
	b        .loc_0223D5D0            ; 0223D4BC 430000ea
.loc_0223D4C0:
	ldr      r1, [r5]                 ; 0223D4C0 001095e5
	mov      r2, r7                   ; 0223D4C4 0720a0e1
	str      sb, [sp]                 ; 0223D4C8 00908de5
	str      sb, [sp, #4]             ; 0223D4CC 04908de5
	add      r0, r1, #0x700           ; 0223D4D0 070c81e2
	ldrsh    r0, [r0, #0xd8]          ; 0223D4D4 f80dd0e1
	ldr      r3, [r1, #0x778]         ; 0223D4D8 783791e5
	ldr      r1, [r1, #0x77c]         ; 0223D4DC 7c1791e5
	sub      r0, r3, r0               ; 0223D4E0 000043e0
	lsl      r0, r0, #0x10            ; 0223D4E4 0008a0e1
	lsl      r1, r1, #0x10            ; 0223D4E8 0118a0e1
	mov      r3, r7                   ; 0223D4EC 0730a0e1
	asr      r0, r0, #0x10            ; 0223D4F0 4008a0e1
	asr      r1, r1, #0x10            ; 0223D4F4 4118a0e1
	bl       Sub_0223F3A4             ; 0223D4F8 a90700eb
	cmp      r0, #0                   ; 0223D4FC 000050e3
	beq      .loc_0223D51C            ; 0223D500 0500000a
	ldr      r2, [r5]                 ; 0223D504 002095e5
	mov      r1, #3                   ; 0223D508 0310a0e3
	add      r0, r2, #0x700           ; 0223D50C 070c82e2
	ldrsh    r0, [r0, #0xe0]          ; 0223D510 f00ed0e1
	cmp      r0, #3                   ; 0223D514 030050e3
	b        .loc_0223D5D0            ; 0223D518 2c0000ea
.loc_0223D51C:
	ldr      r3, [r5]                 ; 0223D51C 003095e5
	mov      r2, r7                   ; 0223D520 0720a0e1
	str      sb, [sp]                 ; 0223D524 00908de5
	str      sb, [sp, #4]             ; 0223D528 04908de5
	add      r0, r3, #0x700           ; 0223D52C 070c83e2
	ldrsh    r0, [r0, #0xd8]          ; 0223D530 f80dd0e1
	ldr      r1, [r3, #0x784]         ; 0223D534 841793e5
	ldr      r3, [r3, #0x780]         ; 0223D538 803793e5
	sub      r1, r1, r0               ; 0223D53C 001041e0
	lsl      r0, r3, #0x10            ; 0223D540 0308a0e1
	lsl      r1, r1, #0x10            ; 0223D544 0118a0e1
	mov      r3, r7                   ; 0223D548 0730a0e1
	asr      r0, r0, #0x10            ; 0223D54C 4008a0e1
	asr      r1, r1, #0x10            ; 0223D550 4118a0e1
	bl       Sub_0223F3A4             ; 0223D554 920700eb
	cmp      r0, #0                   ; 0223D558 000050e3
	beq      .loc_0223D578            ; 0223D55C 0500000a
	ldr      r2, [r5]                 ; 0223D560 002095e5
	mov      r1, #4                   ; 0223D564 0410a0e3
	add      r0, r2, #0x700           ; 0223D568 070c82e2
	ldrsh    r0, [r0, #0xe0]          ; 0223D56C f00ed0e1
	cmp      r0, #4                   ; 0223D570 040050e3
	b        .loc_0223D5D0            ; 0223D574 150000ea
.loc_0223D578:
	ldr      r3, [r5]                 ; 0223D578 003095e5
	mov      r2, r7                   ; 0223D57C 0720a0e1
	str      sb, [sp]                 ; 0223D580 00908de5
	str      sb, [sp, #4]             ; 0223D584 04908de5
	add      r0, r3, #0x700           ; 0223D588 070c83e2
	ldrsh    r0, [r0, #0xd8]          ; 0223D58C f80dd0e1
	ldr      r1, [r3, #0x78c]         ; 0223D590 8c1793e5
	ldr      r3, [r3, #0x788]         ; 0223D594 883793e5
	add      r1, r1, r0               ; 0223D598 001081e0
	lsl      r0, r3, #0x10            ; 0223D59C 0308a0e1
	lsl      r1, r1, #0x10            ; 0223D5A0 0118a0e1
	mov      r3, r7                   ; 0223D5A4 0730a0e1
	asr      r0, r0, #0x10            ; 0223D5A8 4008a0e1
	asr      r1, r1, #0x10            ; 0223D5AC 4118a0e1
	bl       Sub_0223F3A4             ; 0223D5B0 7b0700eb
	cmp      r0, #0                   ; 0223D5B4 000050e3
	beq      .loc_0223D5E8            ; 0223D5B8 0a00000a
	ldr      r2, [r5]                 ; 0223D5BC 002095e5
	mov      r1, #5                   ; 0223D5C0 0510a0e3
	add      r0, r2, #0x700           ; 0223D5C4 070c82e2
	ldrsh    r0, [r0, #0xe0]          ; 0223D5C8 f00ed0e1
	cmp      r0, #5                   ; 0223D5CC 050050e3
.loc_0223D5D0:
	addeq    r0, sb, #1               ; 0223D5D0 01008902
	lsleq    r0, r0, #0x10            ; 0223D5D4 0008a001
	asreq    sb, r0, #0x10            ; 0223D5D8 4098a001
	add      r0, r2, #0x700           ; 0223D5DC 070c82e2
.loc_0223D5E0:
	strh     r1, [r0, #0xe0]          ; 0223D5E0 b01ec0e1
	b        .loc_0223D6C0            ; 0223D5E4 350000ea
.loc_0223D5E8:
	ldr      r1, [r5]                 ; 0223D5E8 001095e5
	mov      r2, r7                   ; 0223D5EC 0720a0e1
	str      sb, [sp]                 ; 0223D5F0 00908de5
	str      sb, [sp, #4]             ; 0223D5F4 04908de5
	ldr      r0, [r1, #0x798]         ; 0223D5F8 980791e5
	ldr      r1, [r1, #0x79c]         ; 0223D5FC 9c1791e5
	lsl      r0, r0, #0x10            ; 0223D600 0008a0e1
	lsl      r1, r1, #0x10            ; 0223D604 0118a0e1
	mov      r3, r7                   ; 0223D608 0730a0e1
	asr      r0, r0, #0x10            ; 0223D60C 4008a0e1
	asr      r1, r1, #0x10            ; 0223D610 4118a0e1
	bl       Sub_0223F3A4             ; 0223D614 620700eb
	cmp      r0, #0                   ; 0223D618 000050e3
	beq      .loc_0223D654            ; 0223D61C 0c00000a
	ldr      r3, [r5]                 ; 0223D620 003095e5
	mov      r1, #7                   ; 0223D624 0710a0e3
	add      r0, r3, #0x700           ; 0223D628 070c83e2
	ldrsh    r2, [r0, #0xde]          ; 0223D62C fe2dd0e1
	cmp      r2, #0                   ; 0223D630 000052e3
	blt      .loc_0223D6C0            ; 0223D634 210000ba
	ldrsh    r0, [r0, #0xe0]          ; 0223D638 f00ed0e1
	cmp      r0, #7                   ; 0223D63C 070050e3
	addeq    r0, sb, #1               ; 0223D640 01008902
	lsleq    r0, r0, #0x10            ; 0223D644 0008a001
	asreq    sb, r0, #0x10            ; 0223D648 4098a001
	add      r0, r3, #0x700           ; 0223D64C 070c83e2
	b        .loc_0223D5E0            ; 0223D650 e2ffffea
.loc_0223D654:
	ldr      r1, [r5]                 ; 0223D654 001095e5
	mov      r2, r7                   ; 0223D658 0720a0e1
	str      sb, [sp]                 ; 0223D65C 00908de5
	str      sb, [sp, #4]             ; 0223D660 04908de5
	add      r0, r1, #0x700           ; 0223D664 070c81e2
	ldrsh    r0, [r0, #0xd8]          ; 0223D668 f80dd0e1
	ldr      r3, [r1, #0x790]         ; 0223D66C 903791e5
	ldr      r1, [r1, #0x794]         ; 0223D670 941791e5
	sub      r0, r3, r0               ; 0223D674 000043e0
	lsl      r0, r0, #0x10            ; 0223D678 0008a0e1
	lsl      r1, r1, #0x10            ; 0223D67C 0118a0e1
	mov      r3, r7                   ; 0223D680 0730a0e1
	asr      r0, r0, #0x10            ; 0223D684 4008a0e1
	asr      r1, r1, #0x10            ; 0223D688 4118a0e1
	mov      r7, #6                   ; 0223D68C 0670a0e3
	bl       Sub_0223F3A4             ; 0223D690 430700eb
	cmp      r0, #0                   ; 0223D694 000050e3
	beq      .loc_0223D6C0            ; 0223D698 0800000a
	ldr      r1, [r5]                 ; 0223D69C 001095e5
	add      r0, r1, #0x700           ; 0223D6A0 070c81e2
	ldrsh    r0, [r0, #0xe0]          ; 0223D6A4 f00ed0e1
	cmp      r0, #6                   ; 0223D6A8 060050e3
	addeq    r0, sb, #1               ; 0223D6AC 01008902
	lsleq    r0, r0, #0x10            ; 0223D6B0 0008a001
	asreq    sb, r0, #0x10            ; 0223D6B4 4098a001
	add      r0, r1, #0x700           ; 0223D6B8 070c81e2
	strh     r7, [r0, #0xe0]          ; 0223D6BC b07ec0e1
.loc_0223D6C0:
	ldr      r7, [pc, #0x944]         ; 0223D6C0 44799fe5
	mov      r8, #2                   ; 0223D6C4 0280a0e3
	ldr      r0, [r7]                 ; 0223D6C8 000097e5
	add      r0, r0, #0x700           ; 0223D6CC 070c80e2
	ldrsh    r1, [r0, #0xe0]          ; 0223D6D0 f01ed0e1
	cmp      r1, r4                   ; 0223D6D4 040051e1
	beq      .loc_0223D6EC            ; 0223D6D8 0300000a
	mov      r0, r4                   ; 0223D6DC 0400a0e1
	bl       BattleSub_0223CE68       ; 0223D6E0 e0fdffeb
	mov      r0, #0                   ; 0223D6E4 0000a0e3
	bl       SoundEffectPlay          ; 0223D6E8 b93af9eb
.loc_0223D6EC:
	ldr      r2, [r7]                 ; 0223D6EC 002097e5
	stm      sp, {r6, r8}             ; 0223D6F0 40018de8
	add      r0, r2, #0x700           ; 0223D6F4 070c82e2
	ldr      r3, [r2, #0x760]         ; 0223D6F8 603792e5
	ldrsh    r1, [r0, #0xd8]          ; 0223D6FC f81dd0e1
	ldr      r2, [r2, #0x764]         ; 0223D700 642792e5
	lsl      r0, r3, #0x10            ; 0223D704 0308a0e1
	sub      r1, r2, r1               ; 0223D708 011042e0
	lsl      r1, r1, #0x10            ; 0223D70C 0118a0e1
	mov      r2, #0x20                ; 0223D710 2020a0e3
	mov      r3, r2                   ; 0223D714 0230a0e1
	asr      r0, r0, #0x10            ; 0223D718 4008a0e1
	asr      r1, r1, #0x10            ; 0223D71C 4118a0e1
	bl       Sub_0223F3A4             ; 0223D720 1f0700eb
	cmp      r0, #0                   ; 0223D724 000050e3
	beq      .loc_0223D748            ; 0223D728 0600000a
	ldr      r0, [r7]                 ; 0223D72C 000097e5
	mov      r1, #1                   ; 0223D730 0110a0e3
	add      r0, r0, #0x700           ; 0223D734 070c80e2
	strh     r1, [r0, #0xe6]          ; 0223D738 b61ec0e1
	ldr      r0, [r7]                 ; 0223D73C 000097e5
	add      r0, r0, #0x100           ; 0223D740 010c80e2
	strh     r6, [r0, #0xa8]          ; 0223D744 b86ac0e1
.loc_0223D748:
	ldr      r2, [r7]                 ; 0223D748 002097e5
	mov      r0, #2                   ; 0223D74C 0200a0e3
	str      r6, [sp]                 ; 0223D750 00608de5
	str      r0, [sp, #4]             ; 0223D754 04008de5
	add      r0, r2, #0x700           ; 0223D758 070c82e2
	ldr      r3, [r2, #0x768]         ; 0223D75C 683792e5
	ldrsh    r1, [r0, #0xd8]          ; 0223D760 f81dd0e1
	ldr      r2, [r2, #0x76c]         ; 0223D764 6c2792e5
	lsl      r0, r3, #0x10            ; 0223D768 0308a0e1
	add      r1, r2, r1               ; 0223D76C 011082e0
	lsl      r1, r1, #0x10            ; 0223D770 0118a0e1
	mov      r2, #0x20                ; 0223D774 2020a0e3
	mov      r3, r2                   ; 0223D778 0230a0e1
	asr      r0, r0, #0x10            ; 0223D77C 4008a0e1
	asr      r1, r1, #0x10            ; 0223D780 4118a0e1
	bl       Sub_0223F3A4             ; 0223D784 060700eb
	cmp      r0, #0                   ; 0223D788 000050e3
	beq      .loc_0223D7AC            ; 0223D78C 0600000a
	ldr      r0, [r7]                 ; 0223D790 000097e5
	mov      r1, #1                   ; 0223D794 0110a0e3
	add      r0, r0, #0x700           ; 0223D798 070c80e2
	strh     r1, [r0, #0xe6]          ; 0223D79C b61ec0e1
	ldr      r0, [r7]                 ; 0223D7A0 000097e5
	add      r0, r0, #0x100           ; 0223D7A4 010c80e2
	strh     r6, [r0, #0xa8]          ; 0223D7A8 b86ac0e1
.loc_0223D7AC:
	ldr      r2, [r7]                 ; 0223D7AC 002097e5
	mov      r0, #2                   ; 0223D7B0 0200a0e3
	str      r6, [sp]                 ; 0223D7B4 00608de5
	str      r0, [sp, #4]             ; 0223D7B8 04008de5
	add      r0, r2, #0x700           ; 0223D7BC 070c82e2
	ldr      r1, [r2, #0x774]         ; 0223D7C0 741792e5
	ldrsh    r0, [r0, #0xd8]          ; 0223D7C4 f80dd0e1
	ldr      r2, [r2, #0x770]         ; 0223D7C8 702792e5
	lsl      r1, r1, #0x10            ; 0223D7CC 0118a0e1
	add      r0, r2, r0               ; 0223D7D0 000082e0
	lsl      r0, r0, #0x10            ; 0223D7D4 0008a0e1
	mov      r2, #0x20                ; 0223D7D8 2020a0e3
	mov      r3, r2                   ; 0223D7DC 0230a0e1
	asr      r0, r0, #0x10            ; 0223D7E0 4008a0e1
	asr      r1, r1, #0x10            ; 0223D7E4 4118a0e1
	bl       Sub_0223F3A4             ; 0223D7E8 ed0600eb
	cmp      r0, #0                   ; 0223D7EC 000050e3
	beq      .loc_0223D810            ; 0223D7F0 0600000a
	ldr      r0, [r7]                 ; 0223D7F4 000097e5
	mov      r1, #1                   ; 0223D7F8 0110a0e3
	add      r0, r0, #0x700           ; 0223D7FC 070c80e2
	strh     r1, [r0, #0xe6]          ; 0223D800 b61ec0e1
	ldr      r0, [r7]                 ; 0223D804 000097e5
	add      r0, r0, #0x100           ; 0223D808 010c80e2
	strh     r6, [r0, #0xa8]          ; 0223D80C b86ac0e1
.loc_0223D810:
	ldr      r2, [r7]                 ; 0223D810 002097e5
	mov      r0, #2                   ; 0223D814 0200a0e3
	str      r6, [sp]                 ; 0223D818 00608de5
	str      r0, [sp, #4]             ; 0223D81C 04008de5
	add      r0, r2, #0x700           ; 0223D820 070c82e2
	ldr      r1, [r2, #0x77c]         ; 0223D824 7c1792e5
	ldrsh    r0, [r0, #0xd8]          ; 0223D828 f80dd0e1
	ldr      r2, [r2, #0x778]         ; 0223D82C 782792e5
	lsl      r1, r1, #0x10            ; 0223D830 0118a0e1
	sub      r0, r2, r0               ; 0223D834 000042e0
	lsl      r0, r0, #0x10            ; 0223D838 0008a0e1
	mov      r2, #0x20                ; 0223D83C 2020a0e3
	mov      r3, r2                   ; 0223D840 0230a0e1
	asr      r0, r0, #0x10            ; 0223D844 4008a0e1
	asr      r1, r1, #0x10            ; 0223D848 4118a0e1
	bl       Sub_0223F3A4             ; 0223D84C d40600eb
	cmp      r0, #0                   ; 0223D850 000050e3
	beq      .loc_0223D874            ; 0223D854 0600000a
	ldr      r0, [r7]                 ; 0223D858 000097e5
	mov      r1, #1                   ; 0223D85C 0110a0e3
	add      r0, r0, #0x700           ; 0223D860 070c80e2
	strh     r1, [r0, #0xe6]          ; 0223D864 b61ec0e1
	ldr      r0, [r7]                 ; 0223D868 000097e5
	add      r0, r0, #0x100           ; 0223D86C 010c80e2
	strh     r6, [r0, #0xa8]          ; 0223D870 b86ac0e1
.loc_0223D874:
	ldr      r2, [r7]                 ; 0223D874 002097e5
	mov      r0, #2                   ; 0223D878 0200a0e3
	str      r6, [sp]                 ; 0223D87C 00608de5
	str      r0, [sp, #4]             ; 0223D880 04008de5
	add      r0, r2, #0x700           ; 0223D884 070c82e2
	ldr      r3, [r2, #0x780]         ; 0223D888 803792e5
	ldrsh    r1, [r0, #0xd8]          ; 0223D88C f81dd0e1
	ldr      r2, [r2, #0x784]         ; 0223D890 842792e5
	lsl      r0, r3, #0x10            ; 0223D894 0308a0e1
	sub      r1, r2, r1               ; 0223D898 011042e0
	lsl      r1, r1, #0x10            ; 0223D89C 0118a0e1
	mov      r2, #0x20                ; 0223D8A0 2020a0e3
	mov      r3, r2                   ; 0223D8A4 0230a0e1
	asr      r0, r0, #0x10            ; 0223D8A8 4008a0e1
	asr      r1, r1, #0x10            ; 0223D8AC 4118a0e1
	bl       Sub_0223F3A4             ; 0223D8B0 bb0600eb
	cmp      r0, #0                   ; 0223D8B4 000050e3
	beq      .loc_0223D8D8            ; 0223D8B8 0600000a
	ldr      r0, [r7]                 ; 0223D8BC 000097e5
	mov      r1, #1                   ; 0223D8C0 0110a0e3
	add      r0, r0, #0x700           ; 0223D8C4 070c80e2
	strh     r1, [r0, #0xe6]          ; 0223D8C8 b61ec0e1
	ldr      r0, [r7]                 ; 0223D8CC 000097e5
	add      r0, r0, #0x100           ; 0223D8D0 010c80e2
	strh     r6, [r0, #0xa8]          ; 0223D8D4 b86ac0e1
.loc_0223D8D8:
	ldr      r2, [r7]                 ; 0223D8D8 002097e5
	mov      r0, #2                   ; 0223D8DC 0200a0e3
	str      r6, [sp]                 ; 0223D8E0 00608de5
	str      r0, [sp, #4]             ; 0223D8E4 04008de5
	add      r0, r2, #0x700           ; 0223D8E8 070c82e2
	ldr      r3, [r2, #0x788]         ; 0223D8EC 883792e5
	ldrsh    r1, [r0, #0xd8]          ; 0223D8F0 f81dd0e1
	ldr      r2, [r2, #0x78c]         ; 0223D8F4 8c2792e5
	lsl      r0, r3, #0x10            ; 0223D8F8 0308a0e1
	add      r1, r2, r1               ; 0223D8FC 011082e0
	lsl      r1, r1, #0x10            ; 0223D900 0118a0e1
	mov      r2, #0x20                ; 0223D904 2020a0e3
	mov      r3, r2                   ; 0223D908 0230a0e1
	asr      r0, r0, #0x10            ; 0223D90C 4008a0e1
	asr      r1, r1, #0x10            ; 0223D910 4118a0e1
	bl       Sub_0223F3A4             ; 0223D914 a20600eb
	cmp      r0, #0                   ; 0223D918 000050e3
	beq      .loc_0223D93C            ; 0223D91C 0600000a
	ldr      r0, [r7]                 ; 0223D920 000097e5
	mov      r1, #1                   ; 0223D924 0110a0e3
	add      r0, r0, #0x700           ; 0223D928 070c80e2
	strh     r1, [r0, #0xe6]          ; 0223D92C b61ec0e1
	ldr      r0, [r7]                 ; 0223D930 000097e5
	add      r0, r0, #0x100           ; 0223D934 010c80e2
	strh     r6, [r0, #0xa8]          ; 0223D938 b86ac0e1
.loc_0223D93C:
	ldr      r1, [r7]                 ; 0223D93C 001097e5
	mov      r2, #0x20                ; 0223D940 2020a0e3
	str      r6, [sp]                 ; 0223D944 00608de5
	mov      r0, #2                   ; 0223D948 0200a0e3
	str      r0, [sp, #4]             ; 0223D94C 04008de5
	ldr      r0, [r1, #0x798]         ; 0223D950 980791e5
	ldr      r1, [r1, #0x79c]         ; 0223D954 9c1791e5
	lsl      r0, r0, #0x10            ; 0223D958 0008a0e1
	lsl      r1, r1, #0x10            ; 0223D95C 0118a0e1
	mov      r3, r2                   ; 0223D960 0230a0e1
	asr      r0, r0, #0x10            ; 0223D964 4008a0e1
	asr      r1, r1, #0x10            ; 0223D968 4118a0e1
	bl       Sub_0223F3A4             ; 0223D96C 8c0600eb
	cmp      r0, #0                   ; 0223D970 000050e3
	beq      .loc_0223D994            ; 0223D974 0600000a
	ldr      r0, [r7]                 ; 0223D978 000097e5
	mov      r1, #1                   ; 0223D97C 0110a0e3
	add      r0, r0, #0x700           ; 0223D980 070c80e2
	strh     r1, [r0, #0xe6]          ; 0223D984 b61ec0e1
	ldr      r0, [r7]                 ; 0223D988 000097e5
	add      r0, r0, #0x100           ; 0223D98C 010c80e2
	strh     r6, [r0, #0xa8]          ; 0223D990 b86ac0e1
.loc_0223D994:
	ldr      r2, [r7]                 ; 0223D994 002097e5
	mov      r0, #2                   ; 0223D998 0200a0e3
	str      r6, [sp]                 ; 0223D99C 00608de5
	str      r0, [sp, #4]             ; 0223D9A0 04008de5
	add      r0, r2, #0x700           ; 0223D9A4 070c82e2
	ldr      r1, [r2, #0x794]         ; 0223D9A8 941792e5
	ldrsh    r0, [r0, #0xd8]          ; 0223D9AC f80dd0e1
	ldr      r2, [r2, #0x790]         ; 0223D9B0 902792e5
	lsl      r1, r1, #0x10            ; 0223D9B4 0118a0e1
	sub      r0, r2, r0               ; 0223D9B8 000042e0
	lsl      r0, r0, #0x10            ; 0223D9BC 0008a0e1
	mov      r2, #0x20                ; 0223D9C0 2020a0e3
	mov      r3, r2                   ; 0223D9C4 0230a0e1
	asr      r0, r0, #0x10            ; 0223D9C8 4008a0e1
	asr      r1, r1, #0x10            ; 0223D9CC 4118a0e1
	bl       Sub_0223F3A4             ; 0223D9D0 730600eb
	cmp      r0, #0                   ; 0223D9D4 000050e3
	beq      .loc_0223D9F8            ; 0223D9D8 0600000a
	ldr      r0, [r7]                 ; 0223D9DC 000097e5
	mov      r1, #1                   ; 0223D9E0 0110a0e3
	add      r0, r0, #0x700           ; 0223D9E4 070c80e2
	strh     r1, [r0, #0xe6]          ; 0223D9E8 b61ec0e1
	ldr      r0, [r7]                 ; 0223D9EC 000097e5
	add      r0, r0, #0x100           ; 0223D9F0 010c80e2
	strh     r6, [r0, #0xa8]          ; 0223D9F4 b86ac0e1
.loc_0223D9F8:
	ldr      r0, [r7]                 ; 0223D9F8 000097e5
	; ptr 0x0225F304
	ldr      r4, [pc, #0x610]         ; 0223D9FC 10469fe5
	add      r0, r0, #0x700           ; 0223DA00 070c80e2
	ldrsh    r0, [r0, #0xe0]          ; 0223DA04 f00ed0e1
	mov      r8, #3                   ; 0223DA08 0380a0e3
	mov      fp, #2                   ; 0223DA0C 02b0a0e3
	cmp      r0, #7                   ; 0223DA10 070050e3
	mov      sl, #1                   ; 0223DA14 01a0a0e3
	addls    pc, pc, r0, lsl #2       ; 0223DA18 00f18f90
	b        .loc_0223DFB4            ; 0223DA1C 640100ea
.loc_0223DA20:
	b        .loc_0223DA40            ; 0223DA20 060000ea
.loc_0223DA24:
	b        .loc_0223DB0C            ; 0223DA24 380000ea
.loc_0223DA28:
	b        .loc_0223DCA8            ; 0223DA28 9e0000ea
.loc_0223DA2C:
	b        .loc_0223DBDC            ; 0223DA2C 6a0000ea
.loc_0223DA30:
	b        .loc_0223DD5C            ; 0223DA30 c90000ea
.loc_0223DA34:
	b        .loc_0223DDD8            ; 0223DA34 e70000ea
.loc_0223DA38:
	b        .loc_0223DE64            ; 0223DA38 090100ea
.loc_0223DA3C:
	b        .loc_0223DEF8            ; 0223DA3C 2d0100ea
.loc_0223DA40:
	bl       PadGetPressed            ; 0223DA40 5ef2f8eb
	tst      r0, #0x40                ; 0223DA44 400010e3
	beq      .loc_0223DA78            ; 0223DA48 0a00000a
	ldr      r0, [r7]                 ; 0223DA4C 000097e5
	mov      r1, #4                   ; 0223DA50 0410a0e3
	add      r0, r0, #0x700           ; 0223DA54 070c80e2
	strh     r1, [r0, #0xe0]          ; 0223DA58 b01ec0e1
.loc_0223DA5C:
	ldr      r1, [r7]                 ; 0223DA5C 001097e5
	mov      r0, r6                   ; 0223DA60 0600a0e1
.loc_0223DA64:
	add      r1, r1, #0x700           ; 0223DA64 071c81e2
	ldrsh    r1, [r1, #0xe0]          ; 0223DA68 f01ed1e1
.loc_0223DA6C:
	bl       BattleSub_0223CE68       ; 0223DA6C fdfcffeb
	mov      r0, r6                   ; 0223DA70 0600a0e1
	b        .loc_0223DFB0            ; 0223DA74 4d0100ea
.loc_0223DA78:
	bl       PadGetPressed            ; 0223DA78 50f2f8eb
	tst      r0, #0x80                ; 0223DA7C 800010e3
	beq      .loc_0223DABC            ; 0223DA80 0d00000a
	ldr      r0, [r7]                 ; 0223DA84 000097e5
	add      r0, r0, #0x700           ; 0223DA88 070c80e2
	strh     sl, [r0, #0xe0]          ; 0223DA8C b0aec0e1
	ldr      r0, [r7]                 ; 0223DA90 000097e5
	add      r1, r0, #0x700           ; 0223DA94 071c80e2
	ldrsh    r0, [r1, #0xde]          ; 0223DA98 fe0dd1e1
	cmp      r0, #0                   ; 0223DA9C 000050e3
	movge    r0, #7                   ; 0223DAA0 0700a0a3
	strhge   r0, [r1, #0xe0]          ; 0223DAA4 b00ec1a1
	ldr      r0, [r7]                 ; 0223DAA8 000097e5
	add      r0, r0, #0x700           ; 0223DAAC 070c80e2
	ldrsh    r1, [r0, #0xe0]          ; 0223DAB0 f01ed0e1
	mov      r0, r6                   ; 0223DAB4 0600a0e1
	b        .loc_0223DA6C            ; 0223DAB8 ebffffea
.loc_0223DABC:
	bl       PadGetPressed            ; 0223DABC 3ff2f8eb
	tst      r0, #0x20                ; 0223DAC0 200010e3
	beq      .loc_0223DAD8            ; 0223DAC4 0300000a
	ldr      r0, [r7]                 ; 0223DAC8 000097e5
	add      r0, r0, #0x700           ; 0223DACC 070c80e2
	strh     r8, [r0, #0xe0]          ; 0223DAD0 b08ec0e1
	b        .loc_0223DA5C            ; 0223DAD4 e0ffffea
.loc_0223DAD8:
	bl       PadGetPressed            ; 0223DAD8 38f2f8eb
	tst      r0, #0x10                ; 0223DADC 100010e3
	beq      .loc_0223DAF4            ; 0223DAE0 0300000a
	ldr      r0, [r7]                 ; 0223DAE4 000097e5
	add      r0, r0, #0x700           ; 0223DAE8 070c80e2
	strh     fp, [r0, #0xe0]          ; 0223DAEC b0bec0e1
	b        .loc_0223DA5C            ; 0223DAF0 d9ffffea
.loc_0223DAF4:
	bl       PadGetPressed            ; 0223DAF4 31f2f8eb
	tst      r0, #1                   ; 0223DAF8 010010e3
	bne      .loc_0223DB08            ; 0223DAFC 0100001a
	cmp      sb, #0                   ; 0223DB00 000059e3
	beq      .loc_0223DFB4            ; 0223DB04 2a01000a
.loc_0223DB08:
	b        .loc_0223DF98            ; 0223DB08 220100ea
.loc_0223DB0C:
	mov      sl, #7                   ; 0223DB0C 07a0a0e3
	bl       PadGetPressed            ; 0223DB10 2af2f8eb
	tst      r0, #0x40                ; 0223DB14 400010e3
	beq      .loc_0223DB40            ; 0223DB18 0800000a
	ldr      r0, [r7]                 ; 0223DB1C 000097e5
	add      r0, r0, #0x700           ; 0223DB20 070c80e2
	strh     r6, [r0, #0xe0]          ; 0223DB24 b06ec0e1
	ldr      r0, [r7]                 ; 0223DB28 000097e5
	add      r0, r0, #0x700           ; 0223DB2C 070c80e2
	ldrsh    r1, [r0, #0xde]          ; 0223DB30 fe1dd0e1
	cmp      r1, #0                   ; 0223DB34 000051e3
	strhge   sl, [r0, #0xe0]          ; 0223DB38 b0aec0a1
	b        .loc_0223DB94            ; 0223DB3C 140000ea
.loc_0223DB40:
	bl       PadGetPressed            ; 0223DB40 1ef2f8eb
	tst      r0, #0x80                ; 0223DB44 800010e3
	beq      .loc_0223DB60            ; 0223DB48 0400000a
	ldr      r0, [r7]                 ; 0223DB4C 000097e5
	add      r1, r0, #0x700           ; 0223DB50 071c80e2
	mov      r0, #5                   ; 0223DB54 0500a0e3
	strh     r0, [r1, #0xe0]          ; 0223DB58 b00ec1e1
	b        .loc_0223DB94            ; 0223DB5C 0c0000ea
.loc_0223DB60:
	bl       PadGetPressed            ; 0223DB60 16f2f8eb
	tst      r0, #0x20                ; 0223DB64 200010e3
	beq      .loc_0223DB7C            ; 0223DB68 0300000a
	ldr      r0, [r7]                 ; 0223DB6C 000097e5
	add      r0, r0, #0x700           ; 0223DB70 070c80e2
	strh     r8, [r0, #0xe0]          ; 0223DB74 b08ec0e1
	b        .loc_0223DB94            ; 0223DB78 050000ea
.loc_0223DB7C:
	bl       PadGetPressed            ; 0223DB7C 0ff2f8eb
	tst      r0, #0x10                ; 0223DB80 100010e3
	beq      .loc_0223DBA0            ; 0223DB84 0500000a
	ldr      r0, [r7]                 ; 0223DB88 000097e5
	add      r0, r0, #0x700           ; 0223DB8C 070c80e2
	strh     fp, [r0, #0xe0]          ; 0223DB90 b0bec0e1
.loc_0223DB94:
	ldr      r1, [r7]                 ; 0223DB94 001097e5
	mov      r0, #1                   ; 0223DB98 0100a0e3
	b        .loc_0223DD28            ; 0223DB9C 610000ea
.loc_0223DBA0:
	bl       PadGetPressed            ; 0223DBA0 06f2f8eb
	tst      r0, #1                   ; 0223DBA4 010010e3
	bne      .loc_0223DBB4            ; 0223DBA8 0100001a
	cmp      sb, #0                   ; 0223DBAC 000059e3
	beq      .loc_0223DFB4            ; 0223DBB0 ff00000a
.loc_0223DBB4:
	ldr      r0, [r7]                 ; 0223DBB4 000097e5
	add      r1, r0, #0x700           ; 0223DBB8 071c80e2
	ldrh     r0, [r1, #0xe2]          ; 0223DBBC b20ed1e1
	tst      r0, #1                   ; 0223DBC0 010010e3
	bne      .loc_0223DBD4            ; 0223DBC4 0200001a
.loc_0223DBC8:
	ldrsh    r2, [r1, #0xda]          ; 0223DBC8 fa2dd1e1
	mov      r0, #1                   ; 0223DBCC 0100a0e3
	b        .loc_0223DFA8            ; 0223DBD0 f40000ea
.loc_0223DBD4:
	mov      r0, #3                   ; 0223DBD4 0300a0e3
	b        .loc_0223DFB0            ; 0223DBD8 f40000ea
.loc_0223DBDC:
	mov      r8, #7                   ; 0223DBDC 0780a0e3
	bl       PadGetPressed            ; 0223DBE0 f6f1f8eb
	tst      r0, #0x40                ; 0223DBE4 400010e3
	beq      .loc_0223DC04            ; 0223DBE8 0500000a
	ldr      r0, [r7]                 ; 0223DBEC 000097e5
	add      r0, r0, #0x700           ; 0223DBF0 070c80e2
	strh     r6, [r0, #0xe0]          ; 0223DBF4 b06ec0e1
	ldr      r1, [r7]                 ; 0223DBF8 001097e5
	mov      r0, #3                   ; 0223DBFC 0300a0e3
	b        .loc_0223DA64            ; 0223DC00 97ffffea
.loc_0223DC04:
	bl       PadGetPressed            ; 0223DC04 edf1f8eb
	tst      r0, #0x80                ; 0223DC08 800010e3
	beq      .loc_0223DC20            ; 0223DC0C 0300000a
	ldr      r0, [r7]                 ; 0223DC10 000097e5
	add      r0, r0, #0x700           ; 0223DC14 070c80e2
	strh     sl, [r0, #0xe0]          ; 0223DC18 b0aec0e1
	b        .loc_0223DC6C            ; 0223DC1C 120000ea
.loc_0223DC20:
	bl       PadGetPressed            ; 0223DC20 e6f1f8eb
	tst      r0, #0x10                ; 0223DC24 100010e3
	beq      .loc_0223DC50            ; 0223DC28 0800000a
	ldr      r0, [r7]                 ; 0223DC2C 000097e5
	add      r0, r0, #0x700           ; 0223DC30 070c80e2
	strh     fp, [r0, #0xe0]          ; 0223DC34 b0bec0e1
	ldr      r0, [r7]                 ; 0223DC38 000097e5
	add      r0, r0, #0x700           ; 0223DC3C 070c80e2
	ldrsh    r1, [r0, #0xde]          ; 0223DC40 fe1dd0e1
	cmp      r1, #0                   ; 0223DC44 000051e3
	strhge   r8, [r0, #0xe0]          ; 0223DC48 b08ec0a1
	b        .loc_0223DC6C            ; 0223DC4C 060000ea
.loc_0223DC50:
	bl       PadGetPressed            ; 0223DC50 daf1f8eb
	tst      r0, #0x20                ; 0223DC54 200010e3
	beq      .loc_0223DC78            ; 0223DC58 0600000a
	ldr      r0, [r7]                 ; 0223DC5C 000097e5
	add      r1, r0, #0x700           ; 0223DC60 071c80e2
	mov      r0, #6                   ; 0223DC64 0600a0e3
	strh     r0, [r1, #0xe0]          ; 0223DC68 b00ec1e1
.loc_0223DC6C:
	ldr      r1, [r7]                 ; 0223DC6C 001097e5
	mov      r0, #3                   ; 0223DC70 0300a0e3
	b        .loc_0223DD28            ; 0223DC74 2b0000ea
.loc_0223DC78:
	bl       PadGetPressed            ; 0223DC78 d0f1f8eb
	tst      r0, #1                   ; 0223DC7C 010010e3
	bne      .loc_0223DC8C            ; 0223DC80 0100001a
	cmp      sb, #0                   ; 0223DC84 000059e3
	beq      .loc_0223DFB4            ; 0223DC88 c900000a
.loc_0223DC8C:
	ldr      r0, [r7]                 ; 0223DC8C 000097e5
	add      r1, r0, #0x700           ; 0223DC90 071c80e2
	ldrh     r0, [r1, #0xe2]          ; 0223DC94 b20ed1e1
	tst      r0, #4                   ; 0223DC98 040010e3
	bne      .loc_0223DCA4            ; 0223DC9C 0000001a
	b        .loc_0223DBC8            ; 0223DCA0 c8ffffea
.loc_0223DCA4:
	b        .loc_0223DBD4            ; 0223DCA4 caffffea
.loc_0223DCA8:
	bl       PadGetPressed            ; 0223DCA8 c4f1f8eb
	tst      r0, #0x40                ; 0223DCAC 400010e3
	beq      .loc_0223DCCC            ; 0223DCB0 0500000a
	ldr      r0, [r7]                 ; 0223DCB4 000097e5
	add      r0, r0, #0x700           ; 0223DCB8 070c80e2
	strh     r6, [r0, #0xe0]          ; 0223DCBC b06ec0e1
	ldr      r1, [r7]                 ; 0223DCC0 001097e5
	mov      r0, fp                   ; 0223DCC4 0b00a0e1
	b        .loc_0223DA64            ; 0223DCC8 65ffffea
.loc_0223DCCC:
	bl       PadGetPressed            ; 0223DCCC bbf1f8eb
	tst      r0, #0x80                ; 0223DCD0 800010e3
	beq      .loc_0223DCF0            ; 0223DCD4 0500000a
	ldr      r0, [r7]                 ; 0223DCD8 000097e5
	add      r0, r0, #0x700           ; 0223DCDC 070c80e2
	strh     sl, [r0, #0xe0]          ; 0223DCE0 b0aec0e1
	ldr      r1, [r7]                 ; 0223DCE4 001097e5
	mov      r0, fp                   ; 0223DCE8 0b00a0e1
	b        .loc_0223DD28            ; 0223DCEC 0d0000ea
.loc_0223DCF0:
	bl       PadGetPressed            ; 0223DCF0 b2f1f8eb
	tst      r0, #0x20                ; 0223DCF4 200010e3
	beq      .loc_0223DD2C            ; 0223DCF8 0b00000a
	ldr      r0, [r7]                 ; 0223DCFC 000097e5
	add      r0, r0, #0x700           ; 0223DD00 070c80e2
	strh     r8, [r0, #0xe0]          ; 0223DD04 b08ec0e1
	ldr      r0, [r7]                 ; 0223DD08 000097e5
	add      r1, r0, #0x700           ; 0223DD0C 071c80e2
	ldrsh    r0, [r1, #0xde]          ; 0223DD10 fe0dd1e1
	cmp      r0, #0                   ; 0223DD14 000050e3
	movge    r0, #7                   ; 0223DD18 0700a0a3
	strhge   r0, [r1, #0xe0]          ; 0223DD1C b00ec1a1
	ldr      r1, [r7]                 ; 0223DD20 001097e5
	mov      r0, #2                   ; 0223DD24 0200a0e3
.loc_0223DD28:
	b        .loc_0223DF3C            ; 0223DD28 830000ea
.loc_0223DD2C:
	bl       PadGetPressed            ; 0223DD2C a3f1f8eb
	tst      r0, #1                   ; 0223DD30 010010e3
	bne      .loc_0223DD40            ; 0223DD34 0100001a
	cmp      sb, #0                   ; 0223DD38 000059e3
	beq      .loc_0223DFB4            ; 0223DD3C 9c00000a
.loc_0223DD40:
	ldr      r0, [r7]                 ; 0223DD40 000097e5
	add      r1, r0, #0x700           ; 0223DD44 071c80e2
	ldrh     r0, [r1, #0xe2]          ; 0223DD48 b20ed1e1
	tst      r0, #8                   ; 0223DD4C 080010e3
	bne      .loc_0223DD58            ; 0223DD50 0000001a
	b        .loc_0223DBC8            ; 0223DD54 9bffffea
.loc_0223DD58:
	b        .loc_0223DBD4            ; 0223DD58 9dffffea
.loc_0223DD5C:
	bl       PadGetPressed            ; 0223DD5C 97f1f8eb
	tst      r0, #0x80                ; 0223DD60 800010e3
	beq      .loc_0223DD80            ; 0223DD64 0500000a
	ldr      r0, [r7]                 ; 0223DD68 000097e5
	add      r0, r0, #0x700           ; 0223DD6C 070c80e2
	strh     r6, [r0, #0xe0]          ; 0223DD70 b06ec0e1
	ldr      r1, [r7]                 ; 0223DD74 001097e5
	mov      r0, #4                   ; 0223DD78 0400a0e3
	b        .loc_0223DA64            ; 0223DD7C 38ffffea
.loc_0223DD80:
	bl       PadGetPressed            ; 0223DD80 8ef1f8eb
	tst      r0, #0x20                ; 0223DD84 200010e3
	beq      .loc_0223DDA4            ; 0223DD88 0500000a
	ldr      r0, [r7]                 ; 0223DD8C 000097e5
	add      r0, r0, #0x700           ; 0223DD90 070c80e2
	strh     r8, [r0, #0xe0]          ; 0223DD94 b08ec0e1
.loc_0223DD98:
	ldr      r1, [r7]                 ; 0223DD98 001097e5
	mov      r0, #4                   ; 0223DD9C 0400a0e3
	b        .loc_0223DF3C            ; 0223DDA0 650000ea
.loc_0223DDA4:
	bl       PadGetPressed            ; 0223DDA4 85f1f8eb
	tst      r0, #0x10                ; 0223DDA8 100010e3
	beq      .loc_0223DDC0            ; 0223DDAC 0300000a
	ldr      r0, [r7]                 ; 0223DDB0 000097e5
	add      r0, r0, #0x700           ; 0223DDB4 070c80e2
	strh     fp, [r0, #0xe0]          ; 0223DDB8 b0bec0e1
	b        .loc_0223DD98            ; 0223DDBC f5ffffea
.loc_0223DDC0:
	bl       PadGetPressed            ; 0223DDC0 7ef1f8eb
	tst      r0, #1                   ; 0223DDC4 010010e3
	bne      .loc_0223DDD4            ; 0223DDC8 0100001a
	cmp      sb, #0                   ; 0223DDCC 000059e3
	beq      .loc_0223DFB4            ; 0223DDD0 7700000a
.loc_0223DDD4:
	b        .loc_0223DF98            ; 0223DDD4 6f0000ea
.loc_0223DDD8:
	bl       PadGetPressed            ; 0223DDD8 78f1f8eb
	tst      r0, #0x40                ; 0223DDDC 400010e3
	beq      .loc_0223DDFC            ; 0223DDE0 0500000a
	ldr      r0, [r7]                 ; 0223DDE4 000097e5
	add      r0, r0, #0x700           ; 0223DDE8 070c80e2
	strh     sl, [r0, #0xe0]          ; 0223DDEC b0aec0e1
.loc_0223DDF0:
	ldr      r1, [r7]                 ; 0223DDF0 001097e5
	mov      r0, #5                   ; 0223DDF4 0500a0e3
	b        .loc_0223DF3C            ; 0223DDF8 4f0000ea
.loc_0223DDFC:
	bl       PadGetPressed            ; 0223DDFC 6ff1f8eb
	tst      r0, #0x20                ; 0223DE00 200010e3
	beq      .loc_0223DE18            ; 0223DE04 0300000a
	ldr      r0, [r7]                 ; 0223DE08 000097e5
	add      r0, r0, #0x700           ; 0223DE0C 070c80e2
	strh     r8, [r0, #0xe0]          ; 0223DE10 b08ec0e1
	b        .loc_0223DDF0            ; 0223DE14 f5ffffea
.loc_0223DE18:
	bl       PadGetPressed            ; 0223DE18 68f1f8eb
	tst      r0, #0x10                ; 0223DE1C 100010e3
	beq      .loc_0223DE34            ; 0223DE20 0300000a
	ldr      r0, [r7]                 ; 0223DE24 000097e5
	add      r0, r0, #0x700           ; 0223DE28 070c80e2
	strh     fp, [r0, #0xe0]          ; 0223DE2C b0bec0e1
	b        .loc_0223DDF0            ; 0223DE30 eeffffea
.loc_0223DE34:
	bl       PadGetPressed            ; 0223DE34 61f1f8eb
	tst      r0, #1                   ; 0223DE38 010010e3
	bne      .loc_0223DE48            ; 0223DE3C 0100001a
	cmp      sb, #0                   ; 0223DE40 000059e3
	beq      .loc_0223DFB4            ; 0223DE44 5a00000a
.loc_0223DE48:
	ldr      r0, [r7]                 ; 0223DE48 000097e5
	add      r1, r0, #0x700           ; 0223DE4C 071c80e2
	ldrh     r0, [r1, #0xe2]          ; 0223DE50 b20ed1e1
	tst      r0, #2                   ; 0223DE54 020010e3
	bne      .loc_0223DE60            ; 0223DE58 0000001a
	b        .loc_0223DBC8            ; 0223DE5C 59ffffea
.loc_0223DE60:
	b        .loc_0223DBD4            ; 0223DE60 5bffffea
.loc_0223DE64:
	bl       PadGetPressed            ; 0223DE64 55f1f8eb
	tst      r0, #0x40                ; 0223DE68 400010e3
	beq      .loc_0223DE88            ; 0223DE6C 0500000a
	ldr      r0, [r7]                 ; 0223DE70 000097e5
	add      r0, r0, #0x700           ; 0223DE74 070c80e2
	strh     r6, [r0, #0xe0]          ; 0223DE78 b06ec0e1
	ldr      r1, [r7]                 ; 0223DE7C 001097e5
	mov      r0, #6                   ; 0223DE80 0600a0e3
	b        .loc_0223DA64            ; 0223DE84 f6feffea
.loc_0223DE88:
	bl       PadGetPressed            ; 0223DE88 4cf1f8eb
	tst      r0, #0x80                ; 0223DE8C 800010e3
	beq      .loc_0223DEAC            ; 0223DE90 0500000a
	ldr      r0, [r7]                 ; 0223DE94 000097e5
	add      r0, r0, #0x700           ; 0223DE98 070c80e2
	strh     sl, [r0, #0xe0]          ; 0223DE9C b0aec0e1
.loc_0223DEA0:
	ldr      r1, [r7]                 ; 0223DEA0 001097e5
	mov      r0, #6                   ; 0223DEA4 0600a0e3
	b        .loc_0223DF3C            ; 0223DEA8 230000ea
.loc_0223DEAC:
	bl       PadGetPressed            ; 0223DEAC 43f1f8eb
	tst      r0, #0x10                ; 0223DEB0 100010e3
	beq      .loc_0223DEC8            ; 0223DEB4 0300000a
	ldr      r0, [r7]                 ; 0223DEB8 000097e5
	add      r0, r0, #0x700           ; 0223DEBC 070c80e2
	strh     r8, [r0, #0xe0]          ; 0223DEC0 b08ec0e1
	b        .loc_0223DEA0            ; 0223DEC4 f5ffffea
.loc_0223DEC8:
	bl       PadGetPressed            ; 0223DEC8 3cf1f8eb
	tst      r0, #1                   ; 0223DECC 010010e3
	bne      .loc_0223DEDC            ; 0223DED0 0100001a
	cmp      sb, #0                   ; 0223DED4 000059e3
	beq      .loc_0223DFB4            ; 0223DED8 3500000a
.loc_0223DEDC:
	ldr      r0, [r7]                 ; 0223DEDC 000097e5
	add      r1, r0, #0x700           ; 0223DEE0 071c80e2
	ldrh     r0, [r1, #0xe2]          ; 0223DEE4 b20ed1e1
	tst      r0, #0x10                ; 0223DEE8 100010e3
	bne      .loc_0223DEF4            ; 0223DEEC 0000001a
	b        .loc_0223DBC8            ; 0223DEF0 34ffffea
.loc_0223DEF4:
	b        .loc_0223DBD4            ; 0223DEF4 36ffffea
.loc_0223DEF8:
	bl       PadGetPressed            ; 0223DEF8 30f1f8eb
	tst      r0, #0x40                ; 0223DEFC 400010e3
	beq      .loc_0223DF1C            ; 0223DF00 0500000a
	ldr      r0, [r7]                 ; 0223DF04 000097e5
	add      r0, r0, #0x700           ; 0223DF08 070c80e2
	strh     r6, [r0, #0xe0]          ; 0223DF0C b06ec0e1
	ldr      r1, [r7]                 ; 0223DF10 001097e5
	mov      r0, #7                   ; 0223DF14 0700a0e3
	b        .loc_0223DA64            ; 0223DF18 d1feffea
.loc_0223DF1C:
	bl       PadGetPressed            ; 0223DF1C 27f1f8eb
	tst      r0, #0x80                ; 0223DF20 800010e3
	beq      .loc_0223DF50            ; 0223DF24 0900000a
	ldr      r0, [r7]                 ; 0223DF28 000097e5
	add      r0, r0, #0x700           ; 0223DF2C 070c80e2
	strh     sl, [r0, #0xe0]          ; 0223DF30 b0aec0e1
.loc_0223DF34:
	ldr      r1, [r7]                 ; 0223DF34 001097e5
	mov      r0, #7                   ; 0223DF38 0700a0e3
.loc_0223DF3C:
	add      r1, r1, #0x700           ; 0223DF3C 071c81e2
	ldrsh    r1, [r1, #0xe0]          ; 0223DF40 f01ed1e1
	bl       BattleSub_0223CE68       ; 0223DF44 c7fbffeb
	mov      r0, #0                   ; 0223DF48 0000a0e3
	b        .loc_0223DFB0            ; 0223DF4C 170000ea
.loc_0223DF50:
	bl       PadGetPressed            ; 0223DF50 1af1f8eb
	tst      r0, #0x20                ; 0223DF54 200010e3
	beq      .loc_0223DF6C            ; 0223DF58 0300000a
	ldr      r0, [r7]                 ; 0223DF5C 000097e5
	add      r0, r0, #0x700           ; 0223DF60 070c80e2
	strh     r8, [r0, #0xe0]          ; 0223DF64 b08ec0e1
	b        .loc_0223DF34            ; 0223DF68 f1ffffea
.loc_0223DF6C:
	bl       PadGetPressed            ; 0223DF6C 13f1f8eb
	tst      r0, #0x10                ; 0223DF70 100010e3
	beq      .loc_0223DF88            ; 0223DF74 0300000a
	ldr      r0, [r7]                 ; 0223DF78 000097e5
	add      r0, r0, #0x700           ; 0223DF7C 070c80e2
	strh     fp, [r0, #0xe0]          ; 0223DF80 b0bec0e1
	b        .loc_0223DF34            ; 0223DF84 eaffffea
.loc_0223DF88:
	bl       PadGetPressed            ; 0223DF88 0cf1f8eb
	tst      r0, #1                   ; 0223DF8C 010010e3
	cmpeq    sb, #0                   ; 0223DF90 00005903
	beq      .loc_0223DFB4            ; 0223DF94 0600000a
.loc_0223DF98:
	ldr      r1, [r7]                 ; 0223DF98 001097e5
	mov      r0, #1                   ; 0223DF9C 0100a0e3
	add      r1, r1, #0x700           ; 0223DFA0 071c81e2
	ldrsh    r2, [r1, #0xda]          ; 0223DFA4 fa2dd1e1
.loc_0223DFA8:
	add      r2, r2, #1               ; 0223DFA8 012082e2
	strh     r2, [r1, #0xda]          ; 0223DFAC ba2dc1e1
.loc_0223DFB0:
	bl       SoundEffectPlay          ; 0223DFB0 8738f9eb
.loc_0223DFB4:
	ldr      r0, [r7]                 ; 0223DFB4 000097e5
	mov      r8, #0x20                ; 0223DFB8 2080a0e3
	add      r1, r0, #0x700           ; 0223DFBC 071c80e2
	ldrsh    r1, [r1, #0xe0]          ; 0223DFC0 f01ed1e1
	cmp      r1, #6                   ; 0223DFC4 060051e3
	addls    pc, pc, r1, lsl #2       ; 0223DFC8 01f18f90
	b        .loc_0223E098            ; 0223DFCC 310000ea
.loc_0223DFD0:
	b        .loc_0223DFEC            ; 0223DFD0 050000ea
.loc_0223DFD4:
	b        .loc_0223E018            ; 0223DFD4 0f0000ea
.loc_0223DFD8:
	b        .loc_0223E098            ; 0223DFD8 2e0000ea
.loc_0223DFDC:
	b        .loc_0223E04C            ; 0223DFDC 1a0000ea
.loc_0223DFE0:
	b        .loc_0223DFEC            ; 0223DFE0 010000ea
.loc_0223DFE4:
	b        .loc_0223E018            ; 0223DFE4 0b0000ea
.loc_0223DFE8:
	b        .loc_0223E04C            ; 0223DFE8 170000ea
.loc_0223DFEC:
	ldr      r1, [r4, #0x24]          ; 0223DFEC 241094e5
	ldr      r2, [r0, #0x784]         ; 0223DFF0 842790e5
	sub      r1, r1, #0x20            ; 0223DFF4 201041e2
	cmp      r2, r1                   ; 0223DFF8 010052e1
	subgt    r1, r2, #2               ; 0223DFFC 021042c2
	strgt    r1, [r0, #0x784]         ; 0223E000 841780c5
	b        .loc_0223E0AC            ; 0223E004 280000ea
	.word    0x0225EEB8          ; 0223E008
	.word    0x0225F900          ; 0223E00C
	.word    0x0225EE40          ; 0223E010
	.word    0x0225F304          ; 0223E014
.loc_0223E018:
	ldr      r1, [r4, #0x2c]          ; 0223E018 2c1094e5
	ldr      r2, [r0, #0x78c]         ; 0223E01C 8c2790e5
	add      r1, r1, #0x20            ; 0223E020 201081e2
	cmp      r2, r1                   ; 0223E024 010052e1
	addlt    r1, r2, #2               ; 0223E028 021082b2
	strlt    r1, [r0, #0x78c]         ; 0223E02C 8c1780b5
	ldr      r2, [r7]                 ; 0223E030 002097e5
	ldr      r0, [r4, #0x24]          ; 0223E034 240094e5
	ldr      r1, [r2, #0x784]         ; 0223E038 841792e5
	cmp      r1, r0                   ; 0223E03C 000051e1
	addlt    r0, r1, #2               ; 0223E040 020081b2
	strlt    r0, [r2, #0x784]         ; 0223E044 840782b5
	b        .loc_0223E0C4            ; 0223E048 1d0000ea
.loc_0223E04C:
	ldr      r1, [r4, #0x34]          ; 0223E04C 341094e5
	ldr      r2, [r0, #0x790]         ; 0223E050 902790e5
	sub      r1, r1, #0x20            ; 0223E054 201041e2
	cmp      r2, r1                   ; 0223E058 010052e1
	subgt    r1, r2, #2               ; 0223E05C 021042c2
	strgt    r1, [r0, #0x790]         ; 0223E060 901780c5
	ldr      r2, [r7]                 ; 0223E064 002097e5
	ldr      r0, [r4, #0x24]          ; 0223E068 240094e5
	ldr      r1, [r2, #0x784]         ; 0223E06C 841792e5
	cmp      r1, r0                   ; 0223E070 000051e1
	addlt    r0, r1, #2               ; 0223E074 020081b2
	strlt    r0, [r2, #0x784]         ; 0223E078 840782b5
	ldr      r2, [r7]                 ; 0223E07C 002097e5
	ldr      r0, [r4, #0x2c]          ; 0223E080 2c0094e5
	ldr      r1, [r2, #0x78c]         ; 0223E084 8c1792e5
	cmp      r1, r0                   ; 0223E088 000051e1
	subgt    r0, r1, #2               ; 0223E08C 020041c2
	strgt    r0, [r2, #0x78c]         ; 0223E090 8c0782c5
	b        .loc_0223E0DC            ; 0223E094 100000ea
.loc_0223E098:
	ldr      r2, [r0, #0x784]         ; 0223E098 842790e5
	ldr      r1, [r4, #0x24]          ; 0223E09C 241094e5
	cmp      r2, r1                   ; 0223E0A0 010052e1
	addlt    r1, r2, #2               ; 0223E0A4 021082b2
	strlt    r1, [r0, #0x784]         ; 0223E0A8 841780b5
.loc_0223E0AC:
	ldr      r2, [r7]                 ; 0223E0AC 002097e5
	ldr      r0, [r4, #0x2c]          ; 0223E0B0 2c0094e5
	ldr      r1, [r2, #0x78c]         ; 0223E0B4 8c1792e5
	cmp      r1, r0                   ; 0223E0B8 000051e1
	subgt    r0, r1, #2               ; 0223E0BC 020041c2
	strgt    r0, [r2, #0x78c]         ; 0223E0C0 8c0782c5
.loc_0223E0C4:
	ldr      r2, [r7]                 ; 0223E0C4 002097e5
	ldr      r0, [r4, #0x34]          ; 0223E0C8 340094e5
	ldr      r1, [r2, #0x790]         ; 0223E0CC 901792e5
	cmp      r1, r0                   ; 0223E0D0 000051e1
	addlt    r0, r1, #2               ; 0223E0D4 020081b2
	strlt    r0, [r2, #0x790]         ; 0223E0D8 900782b5
.loc_0223E0DC:
	ldr      r0, [r7]                 ; 0223E0DC 000097e5
	add      r1, r0, #0x700           ; 0223E0E0 071c80e2
	ldrsh    r1, [r1, #0xe0]          ; 0223E0E4 f01ed1e1
	cmp      r1, #7                   ; 0223E0E8 070051e3
	addls    pc, pc, r1, lsl #2       ; 0223E0EC 01f18f90
	b        .loc_0223E2B0            ; 0223E0F0 6e0000ea
.loc_0223E0F4:
	b        .loc_0223E114            ; 0223E0F4 060000ea
.loc_0223E0F8:
	b        .loc_0223E140            ; 0223E0F8 100000ea
.loc_0223E0FC:
	b        .loc_0223E1A4            ; 0223E0FC 280000ea
.loc_0223E100:
	b        .loc_0223E174            ; 0223E100 1b0000ea
.loc_0223E104:
	b        .loc_0223E1D0            ; 0223E104 310000ea
.loc_0223E108:
	b        .loc_0223E20C            ; 0223E108 3f0000ea
.loc_0223E10C:
	b        .loc_0223E248            ; 0223E10C 4d0000ea
.loc_0223E110:
	b        .loc_0223E274            ; 0223E110 570000ea
.loc_0223E114:
	add      r0, r0, #0x358           ; 0223E114 d60f80e2
	ldm      r4, {r1, r2}             ; 0223E118 060094e8
	add      r0, r0, #0x400           ; 0223E11C 010b80e2
	add      r1, r1, #0x10            ; 0223E120 101081e2
	bl       Sub_020CA8EC             ; 0223E124 f031faeb
	ldr      r0, [r7]                 ; 0223E128 000097e5
	ldm      r4, {r1, r2}             ; 0223E12C 060094e8
	add      r0, r0, #0x35c           ; 0223E130 d70f80e2
	add      r0, r0, #0x400           ; 0223E134 010b80e2
	add      r1, r1, #0x10            ; 0223E138 101081e2
.loc_0223E13C:
	b        .loc_0223E2AC            ; 0223E13C 5a0000ea
.loc_0223E140:
	ldr      r1, [r4, #8]             ; 0223E140 081094e5
	add      r0, r0, #0x358           ; 0223E144 d60f80e2
	ldr      r2, [r4, #0xc]           ; 0223E148 0c2094e5
	add      r0, r0, #0x400           ; 0223E14C 010b80e2
	add      r1, r1, #0x10            ; 0223E150 101081e2
	bl       Sub_020CA8EC             ; 0223E154 e431faeb
	ldr      r0, [r7]                 ; 0223E158 000097e5
	ldr      r1, [r4, #8]             ; 0223E15C 081094e5
	add      r0, r0, #0x35c           ; 0223E160 d70f80e2
	ldr      r2, [r4, #0xc]           ; 0223E164 0c2094e5
	add      r0, r0, #0x400           ; 0223E168 010b80e2
	add      r1, r1, #0x10            ; 0223E16C 101081e2
	b        .loc_0223E13C            ; 0223E170 f1ffffea
.loc_0223E174:
	ldr      r2, [r4, #0x1c]          ; 0223E174 1c2094e5
	add      r0, r0, #0x358           ; 0223E178 d60f80e2
	ldr      r1, [r4, #0x18]          ; 0223E17C 181094e5
	add      r0, r0, #0x400           ; 0223E180 010b80e2
	sub      r2, r2, #0x10            ; 0223E184 102042e2
	bl       Sub_020CA8EC             ; 0223E188 d731faeb
	ldr      r0, [r7]                 ; 0223E18C 000097e5
	ldr      r2, [r4, #0x1c]          ; 0223E190 1c2094e5
	ldr      r1, [r4, #0x18]          ; 0223E194 181094e5
	add      r0, r0, #0x35c           ; 0223E198 d70f80e2
.loc_0223E19C:
	add      r0, r0, #0x400           ; 0223E19C 010b80e2
	b        .loc_0223E2A8            ; 0223E1A0 400000ea
.loc_0223E1A4:
	ldr      r2, [r4, #0x14]          ; 0223E1A4 142094e5
	add      r0, r0, #0x358           ; 0223E1A8 d60f80e2
	ldr      r1, [r4, #0x10]          ; 0223E1AC 101094e5
	add      r0, r0, #0x400           ; 0223E1B0 010b80e2
	sub      r2, r2, #0x10            ; 0223E1B4 102042e2
	bl       Sub_020CA8EC             ; 0223E1B8 cb31faeb
	ldr      r0, [r7]                 ; 0223E1BC 000097e5
	ldr      r2, [r4, #0x14]          ; 0223E1C0 142094e5
	add      r0, r0, #0x35c           ; 0223E1C4 d70f80e2
	ldr      r1, [r4, #0x10]          ; 0223E1C8 101094e5
	b        .loc_0223E19C            ; 0223E1CC f2ffffea
.loc_0223E1D0:
	ldr      r1, [r4, #0x20]          ; 0223E1D0 201094e5
	ldr      r2, [r4, #0x24]          ; 0223E1D4 242094e5
	add      r0, r0, #0x358           ; 0223E1D8 d60f80e2
	add      r0, r0, #0x400           ; 0223E1DC 010b80e2
	add      r1, r1, #0x10            ; 0223E1E0 101081e2
	sub      r2, r2, #0x20            ; 0223E1E4 202042e2
	bl       Sub_020CA8EC             ; 0223E1E8 bf31faeb
	ldr      r0, [r7]                 ; 0223E1EC 000097e5
	ldr      r1, [r4, #0x20]          ; 0223E1F0 201094e5
	ldr      r2, [r4, #0x24]          ; 0223E1F4 242094e5
	add      r0, r0, #0x35c           ; 0223E1F8 d70f80e2
	add      r0, r0, #0x400           ; 0223E1FC 010b80e2
	add      r1, r1, #0x10            ; 0223E200 101081e2
	sub      r2, r2, #0x20            ; 0223E204 202042e2
	b        .loc_0223E13C            ; 0223E208 cbffffea
.loc_0223E20C:
	ldr      r1, [r4, #0x28]          ; 0223E20C 281094e5
	ldr      r2, [r4, #0x2c]          ; 0223E210 2c2094e5
	add      r0, r0, #0x358           ; 0223E214 d60f80e2
	add      r0, r0, #0x400           ; 0223E218 010b80e2
	add      r1, r1, #0x10            ; 0223E21C 101081e2
	add      r2, r2, #0x20            ; 0223E220 202082e2
	bl       Sub_020CA8EC             ; 0223E224 b031faeb
	ldr      r0, [r7]                 ; 0223E228 000097e5
	ldr      r1, [r4, #0x28]          ; 0223E22C 281094e5
	ldr      r2, [r4, #0x2c]          ; 0223E230 2c2094e5
	add      r0, r0, #0x35c           ; 0223E234 d70f80e2
	add      r0, r0, #0x400           ; 0223E238 010b80e2
	add      r1, r1, #0x10            ; 0223E23C 101081e2
	add      r2, r2, #0x20            ; 0223E240 202082e2
	b        .loc_0223E13C            ; 0223E244 bcffffea
.loc_0223E248:
	ldr      r2, [r4, #0x34]          ; 0223E248 342094e5
	add      r0, r0, #0x358           ; 0223E24C d60f80e2
	ldr      r1, [r4, #0x30]          ; 0223E250 301094e5
	add      r0, r0, #0x400           ; 0223E254 010b80e2
	sub      r2, r2, #0x10            ; 0223E258 102042e2
	bl       Sub_020CA8EC             ; 0223E25C a231faeb
	ldr      r0, [r7]                 ; 0223E260 000097e5
	ldr      r2, [r4, #0x34]          ; 0223E264 342094e5
	add      r0, r0, #0x35c           ; 0223E268 d70f80e2
	ldr      r1, [r4, #0x30]          ; 0223E26C 301094e5
	b        .loc_0223E19C            ; 0223E270 c9ffffea
.loc_0223E274:
	ldr      r1, [r4, #0x38]          ; 0223E274 381094e5
	ldr      r2, [r4, #0x3c]          ; 0223E278 3c2094e5
	add      r0, r0, #0x358           ; 0223E27C d60f80e2
	add      r0, r0, #0x400           ; 0223E280 010b80e2
	add      r1, r1, #0x10            ; 0223E284 101081e2
	sub      r2, r2, #0x10            ; 0223E288 102042e2
	bl       Sub_020CA8EC             ; 0223E28C 9631faeb
	ldr      r0, [r7]                 ; 0223E290 000097e5
	ldr      r1, [r4, #0x38]          ; 0223E294 381094e5
	add      r0, r0, #0x35c           ; 0223E298 d70f80e2
	ldr      r2, [r4, #0x3c]          ; 0223E29C 3c2094e5
	add      r0, r0, #0x400           ; 0223E2A0 010b80e2
	add      r1, r1, #0x10            ; 0223E2A4 101081e2
.loc_0223E2A8:
	sub      r2, r2, #0x10            ; 0223E2A8 102042e2
.loc_0223E2AC:
	bl       Sub_020CA8EC             ; 0223E2AC 8e31faeb
.loc_0223E2B0:
	ldr      r1, [r7]                 ; 0223E2B0 001097e5
	add      r0, r1, #0x700           ; 0223E2B4 070c81e2
	ldrsh    r0, [r0, #0xda]          ; 0223E2B8 fa0dd0e1
	cmp      r0, #4                   ; 0223E2BC 040050e3
	bne      .loc_0223E40C            ; 0223E2C0 5100001a
	add      r0, r1, #0x358           ; 0223E2C4 d60f81e2
	mov      r1, r6                   ; 0223E2C8 0610a0e1
	add      r0, r0, #0x400           ; 0223E2CC 010b80e2
	bl       UiObjSetFlag2            ; 0223E2D0 a331faeb
	ldr      r0, [r7]                 ; 0223E2D4 000097e5
	mov      r1, r6                   ; 0223E2D8 0610a0e1
	add      r0, r0, #0x35c           ; 0223E2DC d70f80e2
	add      r0, r0, #0x400           ; 0223E2E0 010b80e2
	bl       UiObjSetFlag2            ; 0223E2E4 9e31faeb
	ldr      r0, [r7]                 ; 0223E2E8 000097e5
	add      r0, r0, #0xb20           ; 0223E2EC b20e80e2
	bl       CanvasClear              ; 0223E2F0 f62bf9eb
	str      r8, [sp]                 ; 0223E2F4 00808de5
	str      r8, [sp, #4]             ; 0223E2F8 04808de5
	mov      r0, r6                   ; 0223E2FC 0600a0e1
	mov      r1, r6                   ; 0223E300 0610a0e1
	mov      r2, r6                   ; 0223E304 0620a0e1
	mov      r3, r6                   ; 0223E308 0630a0e1
	str      r6, [sp, #8]             ; 0223E30C 08608de5
	bl       GfxDrawClipped           ; 0223E310 77fcf8eb
	b        .loc_0223E40C            ; 0223E314 3c0000ea
.loc_0223E318:
	add      r0, r0, #0x100           ; 0223E318 010c80e2
	strh     fp, [r0, #0xa8]          ; 0223E31C b8bac0e1
	ldr      r1, [r5]                 ; 0223E320 001095e5
	ldr      r0, [r1, #0x764]         ; 0223E324 640791e5
	str      r0, [r1, #0x784]         ; 0223E328 840781e5
	ldr      r1, [r5]                 ; 0223E32C 001095e5
	ldr      r0, [r1, #0x76c]         ; 0223E330 6c0791e5
	str      r0, [r1, #0x78c]         ; 0223E334 8c0781e5
	ldr      r1, [r5]                 ; 0223E338 001095e5
	ldr      r0, [r1, #0x778]         ; 0223E33C 780791e5
	str      r0, [r1, #0x790]         ; 0223E340 900781e5
	ldr      r0, [r5]                 ; 0223E344 000095e5
	add      r0, r0, #0x700           ; 0223E348 070c80e2
	ldrsh    r1, [r0, #0xd8]          ; 0223E34C f81dd0e1
	add      r1, r1, #0x10            ; 0223E350 101081e2
	strh     r1, [r0, #0xd8]          ; 0223E354 b81dc0e1
	ldr      r0, [r5]                 ; 0223E358 000095e5
	add      r0, r0, #0x700           ; 0223E35C 070c80e2
	ldrsh    r1, [r0, #0xd8]          ; 0223E360 f81dd0e1
	cmp      r1, #0x100               ; 0223E364 010c51e3
	ldrsheq  r1, [r0, #0xda]          ; 0223E368 fa1dd001
	addeq    r1, r1, #1               ; 0223E36C 01108102
	strheq   r1, [r0, #0xda]          ; 0223E370 ba1dc001
	b        .loc_0223E40C            ; 0223E374 240000ea
.loc_0223E378:
	ldrsh    r4, [r1, #0xe0]          ; 0223E378 f04ed1e1
	cmp      r4, #7                   ; 0223E37C 070054e3
	ldrshne  r3, [r1, #0xdc]          ; 0223E380 fc3dd111
	movne    r1, #0x114               ; 0223E384 451fa013
	ldrne    r2, [pc, #0x528]         ; 0223E388 28259f15
	smulbbne r1, r3, r1               ; 0223E38C 83016111
	strhne   r4, [r2, r1]             ; 0223E390 b1408211
	bne      .loc_0223E3C0            ; 0223E394 0900001a
	ldrsh    r0, [r1, #0xde]          ; 0223E398 fe0dd1e1
	mov      r2, #0x114               ; 0223E39C 452fa0e3
	ldr      r3, [pc, #0x510]         ; 0223E3A0 10359fe5
	strh     r0, [r1, #0xe0]          ; 0223E3A4 b00ec1e1
	ldr      r0, [r5]                 ; 0223E3A8 000095e5
	add      r1, r0, #0x700           ; 0223E3AC 071c80e2
	ldrsh    r4, [r1, #0xdc]          ; 0223E3B0 fc4dd1e1
	ldrsh    r7, [r1, #0xe0]          ; 0223E3B4 f07ed1e1
	smulbb   r1, r4, r2               ; 0223E3B8 840261e1
	strh     r7, [r3, r1]             ; 0223E3BC b17083e1
.loc_0223E3C0:
	add      r0, r0, #0x700           ; 0223E3C0 070c80e2
	strh     r6, [r0, #0xda]          ; 0223E3C4 ba6dc0e1
	ldr      r1, [r5]                 ; 0223E3C8 001095e5
	ldrb     r0, [r1, #0xbbc]         ; 0223E3CC bc0bd1e5
	cmp      r0, #0                   ; 0223E3D0 000050e3
	beq      .loc_0223E3F4            ; 0223E3D4 0600000a
	add      r0, r1, #0xb20           ; 0223E3D8 b20e81e2
	bl       CanvasClear              ; 0223E3DC bb2bf9eb
	ldr      r0, [r5]                 ; 0223E3E0 000095e5
	add      r0, r0, #0xb20           ; 0223E3E4 b20e80e2
	bl       GfxResourceFree          ; 0223E3E8 8a2bf9eb
	ldr      r0, [r5]                 ; 0223E3EC 000095e5
	strb     r6, [r0, #0xbbc]         ; 0223E3F0 bc6bc0e5
.loc_0223E3F4:
	ldr      r1, [r5]                 ; 0223E3F4 001095e5
	mov      r0, #0                   ; 0223E3F8 0000a0e3
	add      r1, r1, #0x324           ; 0223E3FC c91f81e2
	add      r2, r1, #0x400           ; 0223E400 012b81e2
	mov      r1, #0xe                 ; 0223E404 0e10a0e3
	bl       Sub_020CA888             ; 0223E408 1e31faeb
.loc_0223E40C:
	ldr      r1, [r5]                 ; 0223E40C 001095e5
	add      r0, r1, #0x700           ; 0223E410 070c81e2
	ldrsh    r2, [r0, #0xd8]          ; 0223E414 f82dd0e1
	ldr      r3, [r1, #0x764]         ; 0223E418 643791e5
	add      r0, r1, #0x324           ; 0223E41C c90f81e2
	ldr      r1, [r1, #0x760]         ; 0223E420 601791e5
	add      r0, r0, #0x400           ; 0223E424 010b80e2
	sub      r2, r3, r2               ; 0223E428 022043e0
	bl       Sub_020CA8EC             ; 0223E42C 2e31faeb
	ldr      r4, [r5]                 ; 0223E430 004095e5
	add      r1, r4, #0x700           ; 0223E434 071c84e2
	ldrsh    r2, [r1, #0xd8]          ; 0223E438 f82dd1e1
	ldr      r3, [r4, #0x76c]         ; 0223E43C 6c3794e5
	add      r0, r4, #0x328           ; 0223E440 ca0f84e2
	ldr      r1, [r4, #0x768]         ; 0223E444 681794e5
	add      r0, r0, #0x400           ; 0223E448 010b80e2
	add      r2, r3, r2               ; 0223E44C 022083e0
	bl       Sub_020CA8EC             ; 0223E450 2531faeb
	ldr      r2, [r5]                 ; 0223E454 002095e5
	add      r1, r2, #0x700           ; 0223E458 071c82e2
	add      r0, r2, #0x32c           ; 0223E45C cb0f82e2
	ldr      r3, [r2, #0x770]         ; 0223E460 703792e5
	ldrsh    r1, [r1, #0xd8]          ; 0223E464 f81dd1e1
	ldr      r2, [r2, #0x774]         ; 0223E468 742792e5
	add      r0, r0, #0x400           ; 0223E46C 010b80e2
	add      r1, r3, r1               ; 0223E470 011083e0
	bl       Sub_020CA8EC             ; 0223E474 1c31faeb
	ldr      r3, [r5]                 ; 0223E478 003095e5
	add      r0, r3, #0x700           ; 0223E47C 070c83e2
	ldrsh    r0, [r0, #0xd8]          ; 0223E480 f80dd0e1
	ldr      r1, [r3, #0x778]         ; 0223E484 781793e5
	ldr      r2, [r3, #0x77c]         ; 0223E488 7c2793e5
	sub      r1, r1, r0               ; 0223E48C 001041e0
	add      r0, r3, #0x730           ; 0223E490 730e83e2
	bl       Sub_020CA8EC             ; 0223E494 1431faeb
	ldr      r2, [r5]                 ; 0223E498 002095e5
	add      r0, r2, #0x334           ; 0223E49C cd0f82e2
	ldr      r1, [r2, #0x780]         ; 0223E4A0 801792e5
	ldr      r3, [r2, #0x784]         ; 0223E4A4 843792e5
	add      r2, r2, #0x700           ; 0223E4A8 072c82e2
	ldrsh    r2, [r2, #0xd8]          ; 0223E4AC f82dd2e1
	add      r0, r0, #0x400           ; 0223E4B0 010b80e2
	sub      r2, r3, r2               ; 0223E4B4 022043e0
	bl       Sub_020CA8EC             ; 0223E4B8 0b31faeb
	ldr      r2, [r5]                 ; 0223E4BC 002095e5
	add      r0, r2, #0x338           ; 0223E4C0 ce0f82e2
	ldr      r1, [r2, #0x788]         ; 0223E4C4 881792e5
	ldr      r3, [r2, #0x78c]         ; 0223E4C8 8c3792e5
	add      r2, r2, #0x700           ; 0223E4CC 072c82e2
	ldrsh    r2, [r2, #0xd8]          ; 0223E4D0 f82dd2e1
	add      r0, r0, #0x400           ; 0223E4D4 010b80e2
	add      r2, r3, r2               ; 0223E4D8 022083e0
	bl       Sub_020CA8EC             ; 0223E4DC 0231faeb
	ldr      r2, [r5]                 ; 0223E4E0 002095e5
	add      r0, r2, #0x740           ; 0223E4E4 1d0d82e2
	ldr      r1, [r2, #0x798]         ; 0223E4E8 981792e5
	ldr      r2, [r2, #0x79c]         ; 0223E4EC 9c2792e5
	bl       Sub_020CA8EC             ; 0223E4F0 fd30faeb
	ldr      r2, [r5]                 ; 0223E4F4 002095e5
	add      r1, r2, #0x700           ; 0223E4F8 071c82e2
	add      r0, r2, #0x33c           ; 0223E4FC cf0f82e2
	ldr      r3, [r2, #0x790]         ; 0223E500 903792e5
	ldrsh    r1, [r1, #0xd8]          ; 0223E504 f81dd1e1
	ldr      r2, [r2, #0x794]         ; 0223E508 942792e5
	add      r0, r0, #0x400           ; 0223E50C 010b80e2
	sub      r1, r3, r1               ; 0223E510 011043e0
	bl       Sub_020CA8EC             ; 0223E514 f430faeb
	ldr      r1, [r5]                 ; 0223E518 001095e5
	add      r0, r1, #0x700           ; 0223E51C 070c81e2
	ldrh     r0, [r0, #0xe2]          ; 0223E520 b20ed0e1
	tst      r0, #1                   ; 0223E524 010010e3
	add      r0, r1, #0x344           ; 0223E528 d10f81e2
	add      r0, r0, #0x400           ; 0223E52C 010b80e2
	beq      .loc_0223E564            ; 0223E530 0b00000a
	mov      r1, #1                   ; 0223E534 0110a0e3
	bl       UiObjSetFlag2            ; 0223E538 0931faeb
	ldr      r4, [r5]                 ; 0223E53C 004095e5
	add      r1, r4, #0x700           ; 0223E540 071c84e2
	ldrsh    r2, [r1, #0xd8]          ; 0223E544 f82dd1e1
	ldr      r3, [r4, #0x76c]         ; 0223E548 6c3794e5
	add      r0, r4, #0x344           ; 0223E54C d10f84e2
	ldr      r1, [r4, #0x768]         ; 0223E550 681794e5
	add      r0, r0, #0x400           ; 0223E554 010b80e2
	add      r2, r3, r2               ; 0223E558 022083e0
	bl       Sub_020CA8EC             ; 0223E55C e230faeb
	b        .loc_0223E56C            ; 0223E560 010000ea
.loc_0223E564:
	mov      r1, #0                   ; 0223E564 0010a0e3
	bl       UiObjSetFlag2            ; 0223E568 fd30faeb
.loc_0223E56C:
	ldr      r1, [r5]                 ; 0223E56C 001095e5
	add      r0, r1, #0x700           ; 0223E570 070c81e2
	ldrh     r0, [r0, #0xe2]          ; 0223E574 b20ed0e1
	tst      r0, #2                   ; 0223E578 020010e3
	add      r0, r1, #0x348           ; 0223E57C d20f81e2
	add      r0, r0, #0x400           ; 0223E580 010b80e2
	beq      .loc_0223E5B8            ; 0223E584 0b00000a
	mov      r1, #1                   ; 0223E588 0110a0e3
	bl       UiObjSetFlag2            ; 0223E58C f430faeb
	ldr      r4, [r5]                 ; 0223E590 004095e5
	add      r1, r4, #0x700           ; 0223E594 071c84e2
	ldrsh    r2, [r1, #0xd8]          ; 0223E598 f82dd1e1
	ldr      r3, [r4, #0x78c]         ; 0223E59C 8c3794e5
	add      r0, r4, #0x348           ; 0223E5A0 d20f84e2
	ldr      r1, [r4, #0x788]         ; 0223E5A4 881794e5
	add      r0, r0, #0x400           ; 0223E5A8 010b80e2
	add      r2, r3, r2               ; 0223E5AC 022083e0
	bl       Sub_020CA8EC             ; 0223E5B0 cd30faeb
	b        .loc_0223E5C0            ; 0223E5B4 010000ea
.loc_0223E5B8:
	mov      r1, #0                   ; 0223E5B8 0010a0e3
	bl       UiObjSetFlag2            ; 0223E5BC e830faeb
.loc_0223E5C0:
	ldr      r1, [r5]                 ; 0223E5C0 001095e5
	add      r0, r1, #0x700           ; 0223E5C4 070c81e2
	ldrh     r0, [r0, #0xe2]          ; 0223E5C8 b20ed0e1
	tst      r0, #4                   ; 0223E5CC 040010e3
	add      r0, r1, #0x34c           ; 0223E5D0 d30f81e2
	add      r0, r0, #0x400           ; 0223E5D4 010b80e2
	beq      .loc_0223E60C            ; 0223E5D8 0b00000a
	mov      r1, #1                   ; 0223E5DC 0110a0e3
	bl       UiObjSetFlag2            ; 0223E5E0 df30faeb
	ldr      r2, [r5]                 ; 0223E5E4 002095e5
	add      r1, r2, #0x700           ; 0223E5E8 071c82e2
	add      r0, r2, #0x34c           ; 0223E5EC d30f82e2
	ldr      r3, [r2, #0x778]         ; 0223E5F0 783792e5
	ldrsh    r1, [r1, #0xd8]          ; 0223E5F4 f81dd1e1
	ldr      r2, [r2, #0x77c]         ; 0223E5F8 7c2792e5
	add      r0, r0, #0x400           ; 0223E5FC 010b80e2
	sub      r1, r3, r1               ; 0223E600 011043e0
	bl       Sub_020CA8EC             ; 0223E604 b830faeb
	b        .loc_0223E614            ; 0223E608 010000ea
.loc_0223E60C:
	mov      r1, #0                   ; 0223E60C 0010a0e3
	bl       UiObjSetFlag2            ; 0223E610 d330faeb
.loc_0223E614:
	ldr      r1, [r5]                 ; 0223E614 001095e5
	add      r0, r1, #0x700           ; 0223E618 070c81e2
	ldrh     r0, [r0, #0xe2]          ; 0223E61C b20ed0e1
	tst      r0, #8                   ; 0223E620 080010e3
	add      r0, r1, #0x750           ; 0223E624 750e81e2
	beq      .loc_0223E658            ; 0223E628 0a00000a
	mov      r1, #1                   ; 0223E62C 0110a0e3
	bl       UiObjSetFlag2            ; 0223E630 cb30faeb
	ldr      r4, [r5]                 ; 0223E634 004095e5
	add      r0, r4, #0x700           ; 0223E638 070c84e2
	ldrsh    r1, [r0, #0xd8]          ; 0223E63C f81dd0e1
	ldr      r3, [r4, #0x770]         ; 0223E640 703794e5
	ldr      r2, [r4, #0x774]         ; 0223E644 742794e5
	add      r0, r4, #0x750           ; 0223E648 750e84e2
	add      r1, r3, r1               ; 0223E64C 011083e0
	bl       Sub_020CA8EC             ; 0223E650 a530faeb
	b        .loc_0223E660            ; 0223E654 010000ea
.loc_0223E658:
	mov      r1, #0                   ; 0223E658 0010a0e3
	bl       UiObjSetFlag2            ; 0223E65C c030faeb
.loc_0223E660:
	ldr      r1, [r5]                 ; 0223E660 001095e5
	add      r0, r1, #0x700           ; 0223E664 070c81e2
	ldrh     r0, [r0, #0xe2]          ; 0223E668 b20ed0e1
	tst      r0, #0x10                ; 0223E66C 100010e3
	add      r0, r1, #0x354           ; 0223E670 d50f81e2
	add      r0, r0, #0x400           ; 0223E674 010b80e2
	beq      .loc_0223E6AC            ; 0223E678 0b00000a
	mov      r1, #1                   ; 0223E67C 0110a0e3
	bl       UiObjSetFlag2            ; 0223E680 b730faeb
	ldr      r2, [r5]                 ; 0223E684 002095e5
	add      r1, r2, #0x700           ; 0223E688 071c82e2
	add      r0, r2, #0x354           ; 0223E68C d50f82e2
	ldr      r3, [r2, #0x790]         ; 0223E690 903792e5
	ldrsh    r1, [r1, #0xd8]          ; 0223E694 f81dd1e1
	ldr      r2, [r2, #0x794]         ; 0223E698 942792e5
	add      r0, r0, #0x400           ; 0223E69C 010b80e2
	sub      r1, r3, r1               ; 0223E6A0 011043e0
	bl       Sub_020CA8EC             ; 0223E6A4 9030faeb
	b        .loc_0223E6B4            ; 0223E6A8 010000ea
.loc_0223E6AC:
	mov      r1, #0                   ; 0223E6AC 0010a0e3
	bl       UiObjSetFlag2            ; 0223E6B0 ab30faeb
.loc_0223E6B4:
	ldr      r3, [r5]                 ; 0223E6B4 003095e5
	add      r0, r3, #0x700           ; 0223E6B8 070c83e2
	ldrsh    r0, [r0, #0xd8]          ; 0223E6BC f80dd0e1
	cmp      r0, #0                   ; 0223E6C0 000050e3
	bne      .loc_0223E6D8            ; 0223E6C4 0300001a
	mov      r1, #0x1000              ; 0223E6C8 011aa0e3
	mov      r2, r1                   ; 0223E6CC 0120a0e1
	add      r0, r3, #0x740           ; 0223E6D0 1d0d83e2
	b        .loc_0223E720            ; 0223E6D4 110000ea
.loc_0223E6D8:
	cmp      r0, #0x100               ; 0223E6D8 010c50e3
	add      r0, r3, #0x740           ; 0223E6DC 1d0d83e2
	bne      .loc_0223E6F0            ; 0223E6E0 0200001a
	mov      r1, #0                   ; 0223E6E4 0010a0e3
	bl       UiObjSetFlag2            ; 0223E6E8 9d30faeb
	b        .loc_0223E724            ; 0223E6EC 0c0000ea
.loc_0223E6F0:
	mov      r1, #1                   ; 0223E6F0 0110a0e3
	bl       UiObjSetFlag2            ; 0223E6F4 9a30faeb
	ldr      r2, [r5]                 ; 0223E6F8 002095e5
	add      r0, r2, #0x700           ; 0223E6FC 070c82e2
	ldrsh    r1, [r0, #0xd8]          ; 0223E700 f81dd0e1
	add      r0, r2, #0x740           ; 0223E704 1d0d82e2
	rsb      r1, r1, #0x100           ; 0223E708 011c61e2
	lsl      r2, r1, #0xc             ; 0223E70C 0126a0e1
	asr      r1, r2, #7               ; 0223E710 c213a0e1
	add      r1, r2, r1, lsr #24      ; 0223E714 211c82e0
	asr      r1, r1, #8               ; 0223E718 4114a0e1
	mov      r2, r1                   ; 0223E71C 0120a0e1
.loc_0223E720:
	bl       Sub_020CA994             ; 0223E720 9b30faeb
.loc_0223E724:
	ldr      r0, [r5]                 ; 0223E724 000095e5
	add      r1, r0, #0x700           ; 0223E728 071c80e2
	ldrsh    r2, [r1, #0xda]          ; 0223E72C fa2dd1e1
	cmp      r2, #3                   ; 0223E730 030052e3
	addne    sp, sp, #0x14c           ; 0223E734 53df8d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223E738 f08fbd18
	ldrsh    r2, [r1, #0xe0]          ; 0223E73C f02ed1e1
	add      r4, sp, #0xc             ; 0223E740 0c408de2
	cmp      r2, #7                   ; 0223E744 070052e3
	bne      .loc_0223E808            ; 0223E748 2e00001a
	ldrsh    r1, [r1, #0xde]          ; 0223E74C fe1dd1e1
	add      r0, r0, #0x358           ; 0223E750 d60f80e2
	add      r0, r0, #0x400           ; 0223E754 010b80e2
	lsl      r1, r1, #1               ; 0223E758 8110a0e1
	add      r1, r1, #0xe             ; 0223E75C 0e1081e2
	lsl      r1, r1, #1               ; 0223E760 8110a0e1
	ldrsh    r1, [r4, r1]             ; 0223E764 f11094e1
	cmp      r1, #0                   ; 0223E768 000051e3
	bne      .loc_0223E7BC            ; 0223E76C 1200001a
	mov      r1, #1                   ; 0223E770 0110a0e3
	bl       UiObjSetFlag2            ; 0223E774 7a30faeb
	ldr      r0, [r5]                 ; 0223E778 000095e5
	mov      r1, #0                   ; 0223E77C 0010a0e3
	add      r0, r0, #0x35c           ; 0223E780 d70f80e2
	add      r0, r0, #0x400           ; 0223E784 010b80e2
	bl       UiObjSetFlag2            ; 0223E788 7530faeb
	ldr      r2, [r5]                 ; 0223E78C 002095e5
	add      r0, r2, #0x700           ; 0223E790 070c82e2
	ldrsh    r1, [r0, #0xde]          ; 0223E794 fe1dd0e1
	add      r0, r2, #0x358           ; 0223E798 d60f82e2
	add      r0, r0, #0x400           ; 0223E79C 010b80e2
	lsl      r1, r1, #1               ; 0223E7A0 8110a0e1
	add      r1, r1, #0xf             ; 0223E7A4 0f1081e2
	lsl      r1, r1, #1               ; 0223E7A8 8110a0e1
	ldrsh    r1, [r4, r1]             ; 0223E7AC f11094e1
	bl       Sub_020CA930             ; 0223E7B0 5e30faeb
	add      sp, sp, #0x14c           ; 0223E7B4 53df8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223E7B8 f08fbde8
.loc_0223E7BC:
	mov      r1, #0                   ; 0223E7BC 0010a0e3
	bl       UiObjSetFlag2            ; 0223E7C0 6730faeb
	ldr      r0, [r5]                 ; 0223E7C4 000095e5
	mov      r1, #1                   ; 0223E7C8 0110a0e3
	add      r0, r0, #0x35c           ; 0223E7CC d70f80e2
	add      r0, r0, #0x400           ; 0223E7D0 010b80e2
	bl       UiObjSetFlag2            ; 0223E7D4 6230faeb
	ldr      r2, [r5]                 ; 0223E7D8 002095e5
	add      r0, r2, #0x700           ; 0223E7DC 070c82e2
	ldrsh    r1, [r0, #0xde]          ; 0223E7E0 fe1dd0e1
	add      r0, r2, #0x35c           ; 0223E7E4 d70f82e2
	add      r0, r0, #0x400           ; 0223E7E8 010b80e2
	lsl      r1, r1, #1               ; 0223E7EC 8110a0e1
	add      r1, r1, #0xf             ; 0223E7F0 0f1081e2
	lsl      r1, r1, #1               ; 0223E7F4 8110a0e1
	ldrsh    r1, [r4, r1]             ; 0223E7F8 f11094e1
	bl       Sub_020CA930             ; 0223E7FC 4b30faeb
	add      sp, sp, #0x14c           ; 0223E800 53df8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223E804 f08fbde8
.loc_0223E808:
	lsl      r1, r2, #2               ; 0223E808 0211a0e1
	ldrsh    r1, [r4, r1]             ; 0223E80C f11094e1
	add      r0, r0, #0x358           ; 0223E810 d60f80e2
	add      r0, r0, #0x400           ; 0223E814 010b80e2
	cmp      r1, #0                   ; 0223E818 000051e3
	bne      .loc_0223E86C            ; 0223E81C 1200001a
	mov      r1, #1                   ; 0223E820 0110a0e3
	bl       UiObjSetFlag2            ; 0223E824 4e30faeb
	ldr      r0, [r5]                 ; 0223E828 000095e5
	mov      r1, #0                   ; 0223E82C 0010a0e3
	add      r0, r0, #0x35c           ; 0223E830 d70f80e2
	add      r0, r0, #0x400           ; 0223E834 010b80e2
	bl       UiObjSetFlag2            ; 0223E838 4930faeb
	ldr      r2, [r5]                 ; 0223E83C 002095e5
	add      r0, r2, #0x700           ; 0223E840 070c82e2
	ldrsh    r1, [r0, #0xe0]          ; 0223E844 f01ed0e1
	add      r0, r2, #0x358           ; 0223E848 d60f82e2
	add      r0, r0, #0x400           ; 0223E84C 010b80e2
	lsl      r1, r1, #1               ; 0223E850 8110a0e1
	add      r1, r1, #1               ; 0223E854 011081e2
	lsl      r1, r1, #1               ; 0223E858 8110a0e1
	ldrsh    r1, [r4, r1]             ; 0223E85C f11094e1
	bl       Sub_020CA930             ; 0223E860 3230faeb
	add      sp, sp, #0x14c           ; 0223E864 53df8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223E868 f08fbde8
.loc_0223E86C:
	mov      r1, #0                   ; 0223E86C 0010a0e3
	bl       UiObjSetFlag2            ; 0223E870 3b30faeb
	ldr      r0, [r5]                 ; 0223E874 000095e5
	mov      r1, #1                   ; 0223E878 0110a0e3
	add      r0, r0, #0x35c           ; 0223E87C d70f80e2
	add      r0, r0, #0x400           ; 0223E880 010b80e2
	bl       UiObjSetFlag2            ; 0223E884 3630faeb
	ldr      r2, [r5]                 ; 0223E888 002095e5
	add      r0, r2, #0x700           ; 0223E88C 070c82e2
	ldrsh    r1, [r0, #0xe0]          ; 0223E890 f01ed0e1
	add      r0, r2, #0x35c           ; 0223E894 d70f82e2
	add      r0, r0, #0x400           ; 0223E898 010b80e2
	lsl      r1, r1, #1               ; 0223E89C 8110a0e1
	add      r1, r1, #1               ; 0223E8A0 011081e2
	lsl      r1, r1, #1               ; 0223E8A4 8110a0e1
	ldrsh    r1, [r4, r1]             ; 0223E8A8 f11094e1
	bl       Sub_020CA930             ; 0223E8AC 1f30faeb
	add      sp, sp, #0x14c           ; 0223E8B0 53df8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223E8B4 f08fbde8
	.word    0x0225FBDC          ; 0223E8B8


UnitGetMood::
; Leaf function (calls nothing)
; arm at 0x0223E8BC, 0x34 bytes
; called from 8 known site(s)
	.arm
	ldrb     r1, [r0, #0x74]          ; 0223E8BC 7410d0e5
	cmp      r1, #0                   ; 0223E8C0 000051e3
	addne    r0, r1, #8               ; 0223E8C4 08008112
	bxne     lr                       ; 0223E8C8 1eff2f11
	ldrb     r1, [r0, #0x72]          ; 0223E8CC 7210d0e5
	cmp      r1, #0                   ; 0223E8D0 000051e3
	movne    r0, #0xe                 ; 0223E8D4 0e00a013
	bxne     lr                       ; 0223E8D8 1eff2f11
	ldr      r1, [r0, #0x34]          ; 0223E8DC 341090e5
	cmp      r1, #0                   ; 0223E8E0 000051e3
	ldrbne   r0, [r0, #0x71]          ; 0223E8E4 7100d015
	moveq    r0, #0xb                 ; 0223E8E8 0b00a003
	bx       lr                       ; 0223E8EC 1eff2fe1


BattleSub_0223E8F0::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0223E8F0, 0x88 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0223E8F0 f8402de9
	sub      ip, r2, #1               ; 0223E8F4 01c042e2
	mov      r3, #0                   ; 0223E8F8 0030a0e3
	cmp      ip, #0                   ; 0223E8FC 00005ce3
	pople    {r3, r4, r5, r6, r7, pc} ; 0223E900 f880bdd8
	lsl      r2, ip, #0x10            ; 0223E904 0c28a0e1
	asr      r2, r2, #0x10            ; 0223E908 4228a0e1
.loc_0223E90C:
	mov      r7, r2                   ; 0223E90C 0270a0e1
	cmp      r2, r3                   ; 0223E910 030052e1
	ble      .loc_0223E960            ; 0223E914 110000da
.loc_0223E918:
	lsl      r6, r7, #1               ; 0223E918 8760a0e1
	add      r5, r1, r7, lsl #1       ; 0223E91C 875081e0
	ldrsh    lr, [r1, r6]             ; 0223E920 f6e091e1
	ldrsh    r4, [r5, #-2]            ; 0223E924 f24055e1
	cmp      r4, lr                   ; 0223E928 0e0054e1
	bge      .loc_0223E94C            ; 0223E92C 060000aa
	strh     r4, [r1, r6]             ; 0223E930 b64081e1
	strh     lr, [r5, #-2]            ; 0223E934 b2e045e1
	add      r4, r0, r6               ; 0223E938 064080e0
	ldrsh    r5, [r0, r6]             ; 0223E93C f65090e1
	ldrsh    lr, [r4, #-2]            ; 0223E940 f2e054e1
	strh     lr, [r0, r6]             ; 0223E944 b6e080e1
	strh     r5, [r4, #-2]            ; 0223E948 b25044e1
.loc_0223E94C:
	sub      lr, r7, #1               ; 0223E94C 01e047e2
	lsl      lr, lr, #0x10            ; 0223E950 0ee8a0e1
	cmp      r3, lr, asr #16          ; 0223E954 4e0853e1
	asr      r7, lr, #0x10            ; 0223E958 4e78a0e1
	blt      .loc_0223E918            ; 0223E95C edffffba
.loc_0223E960:
	add      r3, r3, #1               ; 0223E960 013083e2
	lsl      r3, r3, #0x10            ; 0223E964 0338a0e1
	cmp      ip, r3, asr #16          ; 0223E968 43085ce1
	asr      r3, r3, #0x10            ; 0223E96C 4338a0e1
	bgt      .loc_0223E90C            ; 0223E970 e5ffffca
	pop      {r3, r4, r5, r6, r7, pc} ; 0223E974 f880bde8


BattleSub_0223E978::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0223E978, 0x9C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0223E978 f84f2de9
	; ptr 0x0225F348
	ldr      fp, [pc, #0x84]          ; 0223E97C 84b09fe5
	mov      sl, r0                   ; 0223E980 00a0a0e1
	mov      sb, r1                   ; 0223E984 0190a0e1
	mov      r8, r2                   ; 0223E988 0280a0e1
	mov      r7, r3                   ; 0223E98C 0370a0e1
	mov      r6, #0                   ; 0223E990 0060a0e3
	mov      r4, #2                   ; 0223E994 0240a0e3
	mov      r5, #1                   ; 0223E998 0150a0e3
.loc_0223E99C:
	tst      r8, r5, lsl r6           ; 0223E99C 150618e1
	beq      .loc_0223E9D4            ; 0223E9A0 0b00000a
	lsl      r0, r6, #1               ; 0223E9A4 8600a0e1
	add      r1, r0, #6               ; 0223E9A8 061080e2
	cmp      r7, #0                   ; 0223E9AC 000057e3
	mov      r0, sl                   ; 0223E9B0 0a00a0e1
	add      r1, r1, sb, lsl #4       ; 0223E9B4 091281e0
	beq      .loc_0223E9C8            ; 0223E9B8 0200000a
	mov      r2, r4                   ; 0223E9BC 0420a0e1
	mov      r3, fp                   ; 0223E9C0 0b30a0e1
	b        .loc_0223E9EC            ; 0223E9C4 080000ea
.loc_0223E9C8:
	mov      r2, #2                   ; 0223E9C8 0220a0e3
	; ptr 0x0225F344
	ldr      r3, [pc, #0x38]          ; 0223E9CC 38309fe5
	b        .loc_0223E9EC            ; 0223E9D0 050000ea
.loc_0223E9D4:
	lsl      r0, r6, #1               ; 0223E9D4 8600a0e1
	add      r1, r0, #6               ; 0223E9D8 061080e2
	; ptr 0x0225F34C
	ldr      r3, [pc, #0x2c]          ; 0223E9DC 2c309fe5
	mov      r0, sl                   ; 0223E9E0 0a00a0e1
	add      r1, r1, sb, lsl #4       ; 0223E9E4 091281e0
	mov      r2, #2                   ; 0223E9E8 0220a0e3
.loc_0223E9EC:
	bl       Sub_0207F60C             ; 0223E9EC 0603f9eb
	add      r0, r6, #1               ; 0223E9F0 010086e2
	lsl      r0, r0, #0x10            ; 0223E9F4 0008a0e1
	asr      r6, r0, #0x10            ; 0223E9F8 4068a0e1
	cmp      r6, #5                   ; 0223E9FC 050056e3
	blt      .loc_0223E99C            ; 0223EA00 e5ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223EA04 f88fbde8
	.word    0x0225F348          ; 0223EA08
	.word    0x0225F344          ; 0223EA0C
	.word    0x0225F34C          ; 0223EA10


BattleSub_0223EA14::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0223EA14, 0x144 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0223EA14 f04f2de9
	sub      sp, sp, #0xc             ; 0223EA18 0cd04de2
	mov      sb, #0                   ; 0223EA1C 0090a0e3
	str      r0, [sp]                 ; 0223EA20 00008de5
	mov      r0, sb                   ; 0223EA24 0900a0e1
	add      r0, r0, #1               ; 0223EA28 010080e2
	lsl      r0, r0, #0x10            ; 0223EA2C 0008a0e1
	lsr      r0, r0, #0x10            ; 0223EA30 2008a0e1
	ldrh     r8, [sp, #0x30]          ; 0223EA34 b083dde1
	ldr      r4, [pc, #0x108]         ; 0223EA38 08419fe5
	mov      sl, r2                   ; 0223EA3C 02a0a0e1
	mov      fp, r3                   ; 0223EA40 03b0a0e1
	lsl      r5, r1, #0x14            ; 0223EA44 015aa0e1
	str      r0, [sp, #4]             ; 0223EA48 04008de5
	add      r6, sp, #8               ; 0223EA4C 08608de2
.loc_0223EA50:
	mov      r0, #1                   ; 0223EA50 0100a0e3
	tst      sl, r0, lsl sb           ; 0223EA54 10091ae1
	mov      r7, #0                   ; 0223EA58 0070a0e3
	mov      r2, #4                   ; 0223EA5C 0420a0e3
	beq      .loc_0223EA88            ; 0223EA60 0800000a
	cmp      fp, #0                   ; 0223EA64 00005be3
	beq      .loc_0223EA74            ; 0223EA68 0100000a
	; ptr 0x0225F348
	ldr      r0, [pc, #0xd8]          ; 0223EA6C d8009fe5
	b        .loc_0223EA8C            ; 0223EA70 050000ea
.loc_0223EA74:
	; ptr 0x0225F344
	ldr      r0, [pc, #0xd4]          ; 0223EA74 d4009fe5
	mov      r1, r6                   ; 0223EA78 0610a0e1
	bl       MiCpuCopy8               ; 0223EA7C 9f25f7eb
	ldr      r7, [sp, #4]             ; 0223EA80 04709de5
	b        .loc_0223EA94            ; 0223EA84 020000ea
.loc_0223EA88:
	; ptr 0x0225F34C
	ldr      r0, [pc, #0xc4]          ; 0223EA88 c4009fe5
.loc_0223EA8C:
	mov      r1, r6                   ; 0223EA8C 0610a0e1
	bl       MiCpuCopy8               ; 0223EA90 9a25f7eb
.loc_0223EA94:
	ldrh     r3, [sp, #8]             ; 0223EA94 b830dde1
	cmp      r7, #0                   ; 0223EA98 000057e3
	and      r0, r3, #0x1f            ; 0223EA9C 1f0003e2
	and      r1, r3, #0x3e0           ; 0223EAA0 3e1e03e2
	lsl      r1, r1, #0xb             ; 0223EAA4 8115a0e1
	lsr      r2, r1, #0x10            ; 0223EAA8 2128a0e1
	and      r1, r3, #0x7c00          ; 0223EAAC 1f1b03e2
	movne    r0, #0x1e                ; 0223EAB0 1e00a013
	lsl      r1, r1, #6               ; 0223EAB4 0113a0e1
	mul      r3, r0, r8               ; 0223EAB8 900803e0
	lsr      r7, r1, #0x10            ; 0223EABC 2178a0e1
	movne    r2, #0                   ; 0223EAC0 0020a013
	movne    r7, r2                   ; 0223EAC4 0270a011
	mul      r1, r2, r8               ; 0223EAC8 920801e0
	mul      r0, r7, r8               ; 0223EACC 970800e0
	smull    r2, r7, r4, r3           ; 0223EAD0 9423c7e0
	lsr      r2, r3, #0x1f            ; 0223EAD4 a32fa0e1
	add      r7, r2, r7, asr #5       ; 0223EAD8 c77282e0
	lsl      r2, r7, #0x10            ; 0223EADC 0728a0e1
	smull    r3, r7, r4, r1           ; 0223EAE0 9431c7e0
	lsr      r1, r1, #0x1f            ; 0223EAE4 a11fa0e1
	add      r7, r1, r7, asr #5       ; 0223EAE8 c77281e0
	lsl      r1, r7, #0x10            ; 0223EAEC 0718a0e1
	lsr      r3, r1, #0xb             ; 0223EAF0 a135a0e1
	smull    r1, r7, r4, r0           ; 0223EAF4 9410c7e0
	lsr      r0, r0, #0x1f            ; 0223EAF8 a00fa0e1
	add      r7, r0, r7, asr #5       ; 0223EAFC c77280e0
	lsl      r0, r7, #0x10            ; 0223EB00 0708a0e1
	orr      r0, r3, r0, lsr #6       ; 0223EB04 200383e1
	orr      r0, r0, r2, lsr #16      ; 0223EB08 220880e1
	lsl      r1, sb, #1               ; 0223EB0C 8910a0e1
	strh     r0, [sp, #8]             ; 0223EB10 b800cde1
	add      r1, r1, #6               ; 0223EB14 061081e2
	ldr      r0, [sp]                 ; 0223EB18 00009de5
	add      r1, r1, r5, lsr #16      ; 0223EB1C 251881e0
	mov      r2, #1                   ; 0223EB20 0120a0e3
	mov      r3, r6                   ; 0223EB24 0630a0e1
	bl       Sub_0207EFDC             ; 0223EB28 2b01f9eb
	add      r0, sb, #1               ; 0223EB2C 010089e2
	lsl      r0, r0, #0x10            ; 0223EB30 0008a0e1
	asr      sb, r0, #0x10            ; 0223EB34 4098a0e1
	cmp      sb, #5                   ; 0223EB38 050059e3
	blt      .loc_0223EA50            ; 0223EB3C c3ffffba
	add      sp, sp, #0xc             ; 0223EB40 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223EB44 f08fbde8
	.word    0x51EB851F          ; 0223EB48
	.word    0x0225F348          ; 0223EB4C
	.word    0x0225F344          ; 0223EB50
	.word    0x0225F34C          ; 0223EB54


SkillGetName::
; Leaf function (calls nothing)
; arm at 0x0223EB58, 0x28 bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0223EB58 08402de9
	bl       SkillGetRecord           ; 0223EB5C 31b7f9eb
	cmp      r0, #0                   ; 0223EB60 000050e3
	; ptr 0x0225F350
	ldreq    r0, [pc, #0x10]          ; 0223EB64 10009f05
	popeq    {r3, pc}                 ; 0223EB68 0880bd08
	ldr      r0, [r0]                 ; 0223EB6C 000090e5
	ldrsh    r0, [r0, #0x1a]          ; 0223EB70 fa01d0e1
	bl       MsgGetStringBank7        ; 0223EB74 3e1efbeb
	pop      {r3, pc}                 ; 0223EB78 0880bde8
	.word    0x0225F350          ; 0223EB7C


SkillGetTargets::
; Leaf function (calls nothing)
; arm at 0x0223EB80, 0x70 bytes
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 0223EB80 08402de9
	bl       SkillGetRecord           ; 0223EB84 27b7f9eb
	cmp      r0, #0                   ; 0223EB88 000050e3
	moveq    r0, #4                   ; 0223EB8C 0400a003
	popeq    {r3, pc}                 ; 0223EB90 0880bd08
	ldr      r2, [r0]                 ; 0223EB94 002090e5
	mov      r0, #0                   ; 0223EB98 0000a0e3
	ldrh     r1, [r2, #0xe]           ; 0223EB9C be10d2e1
	lsl      r1, r1, #0x10            ; 0223EBA0 0118a0e1
	lsrs     r1, r1, #0x1f            ; 0223EBA4 a11fb0e1
	ldrh     r1, [r2, #0xe]           ; 0223EBA8 be10d2e1
	orrne    r0, r0, #1               ; 0223EBAC 01008013
	lsl      r1, r1, #0x11            ; 0223EBB0 8118a0e1
	lsrs     r1, r1, #0x1f            ; 0223EBB4 a11fb0e1
	ldrh     r1, [r2, #0xe]           ; 0223EBB8 be10d2e1
	orrne    r0, r0, #2               ; 0223EBBC 02008013
	lsl      r1, r1, #0x12            ; 0223EBC0 0119a0e1
	lsrs     r1, r1, #0x1f            ; 0223EBC4 a11fb0e1
	ldrh     r1, [r2, #0xe]           ; 0223EBC8 be10d2e1
	orrne    r0, r0, #4               ; 0223EBCC 04008013
	lsl      r1, r1, #0x13            ; 0223EBD0 8119a0e1
	lsrs     r1, r1, #0x1f            ; 0223EBD4 a11fb0e1
	ldrh     r1, [r2, #0xe]           ; 0223EBD8 be10d2e1
	orrne    r0, r0, #8               ; 0223EBDC 08008013
	lsl      r1, r1, #0x14            ; 0223EBE0 011aa0e1
	lsrs     r1, r1, #0x1f            ; 0223EBE4 a11fb0e1
	orrne    r0, r0, #0x10            ; 0223EBE8 10008013
	pop      {r3, pc}                 ; 0223EBEC 0880bde8


SkillHitsAll::
; Leaf function (calls nothing)
; arm at 0x0223EBF0, 0x28 bytes
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 0223EBF0 08402de9
	bl       SkillGetRecord           ; 0223EBF4 0bb7f9eb
	cmp      r0, #0                   ; 0223EBF8 000050e3
	moveq    r0, #0                   ; 0223EBFC 0000a003
	ldrne    r0, [r0]                 ; 0223EC00 00009015
	ldrhne   r0, [r0, #0xe]           ; 0223EC04 be00d011
	lslne    r0, r0, #0x18            ; 0223EC08 000ca011
	lsrne    r0, r0, #0x1c            ; 0223EC0C 200ea011
	andne    r0, r0, #0xff            ; 0223EC10 ff000012
	pop      {r3, pc}                 ; 0223EC14 0880bde8


SkillGetEffectType::
; Leaf function (calls nothing)
; arm at 0x0223EC18, 0x2C bytes
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 0223EC18 10402de9
	mov      r4, r1                   ; 0223EC1C 0140a0e1
	bl       SkillGetRecord           ; 0223EC20 00b7f9eb
	cmp      r0, #0                   ; 0223EC24 000050e3
	moveq    r0, #0                   ; 0223EC28 0000a003
	popeq    {r4, pc}                 ; 0223EC2C 1080bd08
	ldr      r0, [r0]                 ; 0223EC30 000090e5
	cmp      r4, #0                   ; 0223EC34 000054e3
	ldrsbne  r0, [r0, #0xa]           ; 0223EC38 da00d011
	ldrsbeq  r0, [r0, #6]             ; 0223EC3C d600d001
	pop      {r4, pc}                 ; 0223EC40 1080bde8


SkillGetEffectSubtype::
; Leaf function (calls nothing)
; arm at 0x0223EC44, 0x2C bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0223EC44 10402de9
	mov      r4, r1                   ; 0223EC48 0140a0e1
	bl       SkillGetRecord           ; 0223EC4C f5b6f9eb
	cmp      r0, #0                   ; 0223EC50 000050e3
	moveq    r0, #0                   ; 0223EC54 0000a003
	popeq    {r4, pc}                 ; 0223EC58 1080bd08
	ldr      r0, [r0]                 ; 0223EC5C 000090e5
	cmp      r4, #0                   ; 0223EC60 000054e3
	ldrsbne  r0, [r0, #0xb]           ; 0223EC64 db00d011
	ldrsbeq  r0, [r0, #7]             ; 0223EC68 d700d001
	pop      {r4, pc}                 ; 0223EC6C 1080bde8


SkillGetEffectValue::
; Leaf function (calls nothing)
; arm at 0x0223EC70, 0x2C bytes
; called from 5 known site(s)
	.arm
	push     {r4, lr}                 ; 0223EC70 10402de9
	mov      r4, r1                   ; 0223EC74 0140a0e1
	bl       SkillGetRecord           ; 0223EC78 eab6f9eb
	cmp      r0, #0                   ; 0223EC7C 000050e3
	moveq    r0, #0                   ; 0223EC80 0000a003
	popeq    {r4, pc}                 ; 0223EC84 1080bd08
	ldr      r0, [r0]                 ; 0223EC88 000090e5
	cmp      r4, #0                   ; 0223EC8C 000054e3
	ldrshne  r0, [r0, #0xc]           ; 0223EC90 fc00d011
	ldrsheq  r0, [r0, #8]             ; 0223EC94 f800d001
	pop      {r4, pc}                 ; 0223EC98 1080bde8


SkillGetMpCost::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0223EC9C, 0x70 bytes
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 0223EC9C 10402de9
	mov      r4, r0                   ; 0223ECA0 0040a0e1
	mov      r0, r1                   ; 0223ECA4 0100a0e1
	bl       SkillGetRecord           ; 0223ECA8 deb6f9eb
	cmp      r0, #0                   ; 0223ECAC 000050e3
	moveq    r0, #0                   ; 0223ECB0 0000a003
	popeq    {r4, pc}                 ; 0223ECB4 1080bd08
	ldr      r0, [r0]                 ; 0223ECB8 000090e5
	cmp      r4, #0                   ; 0223ECBC 000054e3
	ldrsh    r0, [r0, #2]             ; 0223ECC0 f200d0e1
	poplt    {r4, pc}                 ; 0223ECC4 1080bdb8
	mov      r1, #0x114               ; 0223ECC8 451fa0e3
	smulbb   r2, r4, r1               ; 0223ECCC 840162e1
	ldr      r1, [pc, #0x2c]          ; 0223ECD0 2c109fe5
	ldr      r3, [pc, #0x2c]          ; 0223ECD4 2c309fe5
	ldrsh    r1, [r1, r2]             ; 0223ECD8 f21091e1
	smulbb   r2, r0, r1               ; 0223ECDC 800162e1
	lsr      r1, r2, #0x1f            ; 0223ECE0 a21fa0e1
	smull    r2, ip, r3, r2           ; 0223ECE4 9322cce0
	add      ip, r1, ip, asr #5       ; 0223ECE8 ccc281e0
	lsl      r1, ip, #0x10            ; 0223ECEC 0c18a0e1
	sub      r0, r0, r1, asr #16      ; 0223ECF0 410840e0
	lsl      r0, r0, #0x10            ; 0223ECF4 0008a0e1
	asrs     r0, r0, #0x10            ; 0223ECF8 4008b0e1
	movmi    r0, #0                   ; 0223ECFC 0000a043
	pop      {r4, pc}                 ; 0223ED00 1080bde8
	.word    0x0225FC68          ; 0223ED04
	.word    0x51EB851F          ; 0223ED08


SkillGetElement::
; Leaf function (calls nothing)
; arm at 0x0223ED0C, 0x1C bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0223ED0C 08402de9
	bl       SkillGetRecord           ; 0223ED10 c4b6f9eb
	cmp      r0, #0                   ; 0223ED14 000050e3
	moveq    r0, #0                   ; 0223ED18 0000a003
	ldrne    r0, [r0]                 ; 0223ED1C 00009015
	ldrsbne  r0, [r0, #4]             ; 0223ED20 d400d011
	pop      {r3, pc}                 ; 0223ED24 0880bde8


SkillGetAccuracy::
; Leaf function (calls nothing)
; arm at 0x0223ED28, 0x1C bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0223ED28 08402de9
	bl       SkillGetRecord           ; 0223ED2C bdb6f9eb
	cmp      r0, #0                   ; 0223ED30 000050e3
	moveq    r0, #0                   ; 0223ED34 0000a003
	ldrne    r0, [r0]                 ; 0223ED38 00009015
	ldrbne   r0, [r0, #0x11]          ; 0223ED3C 1100d015
	pop      {r3, pc}                 ; 0223ED40 0880bde8


Sub_0223ED44::
; Leaf function (calls nothing)
; arm at 0x0223ED44, 0x24 bytes
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 0223ED44 08402de9
	bl       SkillGetRecord           ; 0223ED48 b6b6f9eb
	cmp      r0, #0                   ; 0223ED4C 000050e3
	moveq    r0, #0                   ; 0223ED50 0000a003
	ldrne    r0, [r0]                 ; 0223ED54 00009015
	ldrhne   r0, [r0, #0xe]           ; 0223ED58 be00d011
	lslne    r0, r0, #0x15            ; 0223ED5C 800aa011
	lsrne    r0, r0, #0x1d            ; 0223ED60 a00ea011
	pop      {r3, pc}                 ; 0223ED64 0880bde8


SkillGetStunChance::
; Leaf function (calls nothing)
; arm at 0x0223ED68, 0x1C bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0223ED68 08402de9
	bl       SkillGetRecord           ; 0223ED6C adb6f9eb
	cmp      r0, #0                   ; 0223ED70 000050e3
	moveq    r0, #0                   ; 0223ED74 0000a003
	ldrne    r0, [r0]                 ; 0223ED78 00009015
	ldrbne   r0, [r0, #0x13]          ; 0223ED7C 1300d015
	pop      {r3, pc}                 ; 0223ED80 0880bde8


SkillGetKnockBackChance::
; Leaf function (calls nothing)
; arm at 0x0223ED84, 0x1C bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0223ED84 08402de9
	bl       SkillGetRecord           ; 0223ED88 a6b6f9eb
	cmp      r0, #0                   ; 0223ED8C 000050e3
	moveq    r0, #0                   ; 0223ED90 0000a003
	ldrne    r0, [r0]                 ; 0223ED94 00009015
	ldrbne   r0, [r0, #0x14]          ; 0223ED98 1400d015
	pop      {r3, pc}                 ; 0223ED9C 0880bde8


SkillGetCriticalBonus::
; Leaf function (calls nothing)
; arm at 0x0223EDA0, 0x1C bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0223EDA0 08402de9
	bl       SkillGetRecord           ; 0223EDA4 9fb6f9eb
	cmp      r0, #0                   ; 0223EDA8 000050e3
	moveq    r0, #0                   ; 0223EDAC 0000a003
	ldrne    r0, [r0]                 ; 0223EDB0 00009015
	ldrbne   r0, [r0, #0x12]          ; 0223EDB4 1200d015
	pop      {r3, pc}                 ; 0223EDB8 0880bde8


ItemGetName::
; Leaf function (calls nothing)
; arm at 0x0223EDBC, 0x14 bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0223EDBC 08402de9
	bl       ItemGetRecord            ; 0223EDC0 c7b6f9eb
	ldrsh    r0, [r0, #4]             ; 0223EDC4 f400d0e1
	bl       MsgGetStringBank7        ; 0223EDC8 a91dfbeb
	pop      {r3, pc}                 ; 0223EDCC 0880bde8


ItemGetDescription::
; Leaf function (calls nothing)
; arm at 0x0223EDD0, 0x4C bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0223EDD0 38402de9
	bl       ItemGetRecord            ; 0223EDD4 c2b6f9eb
	mov      r5, #2                   ; 0223EDD8 0250a0e3
	mov      r4, r0                   ; 0223EDDC 0040a0e1
	mov      r0, r5                   ; 0223EDE0 0500a0e1
	mov      r1, #0                   ; 0223EDE4 0010a0e3
	bl       MsgSetupPack4            ; 0223EDE8 d91dfbeb
	ldrsh    r1, [r4, #6]             ; 0223EDEC f610d4e1
	mov      r0, r5                   ; 0223EDF0 0500a0e1
	bl       Format_0210659C          ; 0223EDF4 e81dfbeb
	ldr      r4, [pc, #0x18]          ; 0223EDF8 18409fe5
	mov      r1, r0                   ; 0223EDFC 0010a0e1
	mov      r0, r4                   ; 0223EE00 0400a0e1
	bl       Strcpy                   ; 0223EE04 8c6ff7eb
	mov      r0, r5                   ; 0223EE08 0500a0e1
	bl       MsgFreeSlot_021065F0     ; 0223EE0C f71dfbeb
	mov      r0, r4                   ; 0223EE10 0400a0e1
	pop      {r3, r4, r5, pc}         ; 0223EE14 3880bde8
	.word    0x0225F800          ; 0223EE18


ItemGetTargets::
; Leaf function (calls nothing)
; arm at 0x0223EE1C, 0x68 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0223EE1C 10402de9
	mov      r4, #0                   ; 0223EE20 0040a0e3
	bl       ItemGetRecord            ; 0223EE24 aeb6f9eb
	ldr      r1, [r0, #0xc]           ; 0223EE28 0c1090e5
	ldrh     r0, [r1, #8]             ; 0223EE2C b800d1e1
	lsl      r0, r0, #0x10            ; 0223EE30 0008a0e1
	lsrs     r0, r0, #0x1f            ; 0223EE34 a00fb0e1
	ldrh     r0, [r1, #8]             ; 0223EE38 b800d1e1
	orrne    r4, r4, #1               ; 0223EE3C 01408413
	lsl      r0, r0, #0x11            ; 0223EE40 8008a0e1
	lsrs     r0, r0, #0x1f            ; 0223EE44 a00fb0e1
	ldrh     r0, [r1, #8]             ; 0223EE48 b800d1e1
	orrne    r4, r4, #2               ; 0223EE4C 02408413
	lsl      r0, r0, #0x12            ; 0223EE50 0009a0e1
	lsrs     r0, r0, #0x1f            ; 0223EE54 a00fb0e1
	ldrh     r0, [r1, #8]             ; 0223EE58 b800d1e1
	orrne    r4, r4, #4               ; 0223EE5C 04408413
	lsl      r0, r0, #0x13            ; 0223EE60 8009a0e1
	lsrs     r0, r0, #0x1f            ; 0223EE64 a00fb0e1
	ldrh     r0, [r1, #8]             ; 0223EE68 b800d1e1
	orrne    r4, r4, #8               ; 0223EE6C 08408413
	lsl      r0, r0, #0x14            ; 0223EE70 000aa0e1
	lsrs     r0, r0, #0x1f            ; 0223EE74 a00fb0e1
	orrne    r4, r4, #0x10            ; 0223EE78 10408413
	mov      r0, r4                   ; 0223EE7C 0400a0e1
	pop      {r4, pc}                 ; 0223EE80 1080bde8


ItemGetKind::
; Leaf function (calls nothing)
; arm at 0x0223EE84, 0x14 bytes
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 0223EE84 08402de9
	bl       ItemGetRecord            ; 0223EE88 95b6f9eb
	ldr      r0, [r0, #0xc]           ; 0223EE8C 0c0090e5
	ldrb     r0, [r0, #4]             ; 0223EE90 0400d0e5
	pop      {r3, pc}                 ; 0223EE94 0880bde8


ItemGetBattleClass::
; Leaf function (calls nothing)
; arm at 0x0223EE98, 0x14 bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0223EE98 08402de9
	bl       ItemGetRecord            ; 0223EE9C 90b6f9eb
	ldr      r0, [r0, #0xc]           ; 0223EEA0 0c0090e5
	ldrb     r0, [r0]                 ; 0223EEA4 0000d0e5
	pop      {r3, pc}                 ; 0223EEA8 0880bde8


ItemAmountIsPercent::
; Leaf function (calls nothing)
; arm at 0x0223EEAC, 0x20 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0223EEAC 08402de9
	bl       ItemGetRecord            ; 0223EEB0 8bb6f9eb
	ldr      r0, [r0, #0xc]           ; 0223EEB4 0c0090e5
	ldrsh    r0, [r0, #6]             ; 0223EEB8 f600d0e1
	lsl      r0, r0, #0x1f            ; 0223EEBC 800fa0e1
	asr      r0, r0, #0x1f            ; 0223EEC0 c00fa0e1
	and      r0, r0, #0xff            ; 0223EEC4 ff0000e2
	pop      {r3, pc}                 ; 0223EEC8 0880bde8


ItemGetAmount::
; Leaf function (calls nothing)
; arm at 0x0223EECC, 0x1C bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0223EECC 08402de9
	bl       ItemGetRecord            ; 0223EED0 83b6f9eb
	ldr      r0, [r0, #0xc]           ; 0223EED4 0c0090e5
	ldrsh    r0, [r0, #6]             ; 0223EED8 f600d0e1
	lsl      r0, r0, #0x10            ; 0223EEDC 0008a0e1
	asr      r0, r0, #0x11            ; 0223EEE0 c008a0e1
	pop      {r3, pc}                 ; 0223EEE4 0880bde8


ItemGetUsedSkill::
; Leaf function (calls nothing)
; arm at 0x0223EEE8, 0x14 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0223EEE8 08402de9
	bl       ItemGetRecord            ; 0223EEEC 7cb6f9eb
	ldr      r0, [r0, #0xc]           ; 0223EEF0 0c0090e5
	ldrsh    r0, [r0, #2]             ; 0223EEF4 f200d0e1
	pop      {r3, pc}                 ; 0223EEF8 0880bde8


BattleSub_0223EEFC::
; Contains a loop
; arm at 0x0223EEFC, 0x104 bytes
; calls: BattleMessageGet, TurnGetCurrentUnit, UnitGetName
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0223EEFC 38402de9
	mov      r5, r0                   ; 0223EF00 0050a0e1
	cmp      r5, #0x24                ; 0223EF04 240055e3
	addls    pc, pc, r5, lsl #2       ; 0223EF08 05f18f90
	b        .loc_0223EFE8            ; 0223EF0C 350000ea
.loc_0223EF10:
	b        .loc_0223EFD0            ; 0223EF10 2e0000ea
.loc_0223EF14:
	b        .loc_0223EFD0            ; 0223EF14 2d0000ea
.loc_0223EF18:
	b        .loc_0223EFD0            ; 0223EF18 2c0000ea
.loc_0223EF1C:
	b        .loc_0223EFD0            ; 0223EF1C 2b0000ea
.loc_0223EF20:
	b        .loc_0223EFA4            ; 0223EF20 1f0000ea
.loc_0223EF24:
	b        .loc_0223EFE8            ; 0223EF24 2f0000ea
.loc_0223EF28:
	b        .loc_0223EFE8            ; 0223EF28 2e0000ea
.loc_0223EF2C:
	b        .loc_0223EFE8            ; 0223EF2C 2d0000ea
.loc_0223EF30:
	b        .loc_0223EFE8            ; 0223EF30 2c0000ea
.loc_0223EF34:
	b        .loc_0223EFE8            ; 0223EF34 2b0000ea
.loc_0223EF38:
	b        .loc_0223EFE8            ; 0223EF38 2a0000ea
.loc_0223EF3C:
	b        .loc_0223EFE8            ; 0223EF3C 290000ea
.loc_0223EF40:
	b        .loc_0223EFE8            ; 0223EF40 280000ea
.loc_0223EF44:
	b        .loc_0223EFE8            ; 0223EF44 270000ea
.loc_0223EF48:
	b        .loc_0223EFE8            ; 0223EF48 260000ea
.loc_0223EF4C:
	b        .loc_0223EFE8            ; 0223EF4C 250000ea
.loc_0223EF50:
	b        .loc_0223EFE8            ; 0223EF50 240000ea
.loc_0223EF54:
	b        .loc_0223EFD0            ; 0223EF54 1d0000ea
.loc_0223EF58:
	b        .loc_0223EFD0            ; 0223EF58 1c0000ea
.loc_0223EF5C:
	b        .loc_0223EFE8            ; 0223EF5C 210000ea
.loc_0223EF60:
	b        .loc_0223EFD0            ; 0223EF60 1a0000ea
.loc_0223EF64:
	b        .loc_0223EFD0            ; 0223EF64 190000ea
.loc_0223EF68:
	b        .loc_0223EFD0            ; 0223EF68 180000ea
.loc_0223EF6C:
	b        .loc_0223EFD0            ; 0223EF6C 170000ea
.loc_0223EF70:
	b        .loc_0223EFD0            ; 0223EF70 160000ea
.loc_0223EF74:
	b        .loc_0223EFD0            ; 0223EF74 150000ea
.loc_0223EF78:
	b        .loc_0223EFD0            ; 0223EF78 140000ea
.loc_0223EF7C:
	b        .loc_0223EFD0            ; 0223EF7C 130000ea
.loc_0223EF80:
	b        .loc_0223EFD0            ; 0223EF80 120000ea
.loc_0223EF84:
	b        .loc_0223EFE8            ; 0223EF84 170000ea
.loc_0223EF88:
	b        .loc_0223EFE8            ; 0223EF88 160000ea
.loc_0223EF8C:
	b        .loc_0223EFE8            ; 0223EF8C 150000ea
.loc_0223EF90:
	b        .loc_0223EFE8            ; 0223EF90 140000ea
.loc_0223EF94:
	b        .loc_0223EFE8            ; 0223EF94 130000ea
.loc_0223EF98:
	b        .loc_0223EFE8            ; 0223EF98 120000ea
.loc_0223EF9C:
	b        .loc_0223EFE8            ; 0223EF9C 110000ea
.loc_0223EFA0:
	b        .loc_0223EFD0            ; 0223EFA0 0a0000ea
.loc_0223EFA4:
	bl       Memcpy_020A50FC          ; 0223EFA4 5498f9eb
	bl       GetPlayerNamePtr         ; 0223EFA8 babaf9eb
.loc_0223EFAC:
	mov      r1, r0                   ; 0223EFAC 0010a0e1
	mov      r0, #0                   ; 0223EFB0 0000a0e3
	bl       MsgNameSlotSet           ; 0223EFB4 6098f9eb
	mov      r0, r5                   ; 0223EFB8 0500a0e1
	bl       BattleMessageGet         ; 0223EFBC a30100eb
	ldr      r1, [pc, #0x34]          ; 0223EFC0 34109fe5
	mov      r2, #0x100               ; 0223EFC4 012ca0e3
	bl       MsgExpandEscapes         ; 0223EFC8 5c96f9eb
	b        .loc_0223EFF4            ; 0223EFCC 080000ea
.loc_0223EFD0:
	bl       TurnGetCurrentUnit       ; 0223EFD0 570d00eb
	mov      r4, r0                   ; 0223EFD4 0040a0e1
	bl       Memcpy_020A50FC          ; 0223EFD8 4798f9eb
	mov      r0, r4                   ; 0223EFDC 0400a0e1
	bl       UnitGetName              ; 0223EFE0 2d0000eb
	b        .loc_0223EFAC            ; 0223EFE4 f0ffffea
.loc_0223EFE8:
	mov      r0, r5                   ; 0223EFE8 0500a0e1
	bl       BattleMessageGet         ; 0223EFEC 970100eb
	pop      {r3, r4, r5, pc}         ; 0223EFF0 3880bde8
.loc_0223EFF4:
	ldr      r0, [pc]                 ; 0223EFF4 00009fe5
	pop      {r3, r4, r5, pc}         ; 0223EFF8 3880bde8
	.word    0x0225F700          ; 0223EFFC


SkillGetDescription::
; Leaf function (calls nothing)
; arm at 0x0223F000, 0x5C bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0223F000 38402de9
	bl       SkillGetRecord           ; 0223F004 07b6f9eb
	movs     r4, r0                   ; 0223F008 0040b0e1
	; ptr 0x0225F350
	ldreq    r0, [pc, #0x40]          ; 0223F00C 40009f05
	popeq    {r3, r4, r5, pc}         ; 0223F010 3880bd08
	mov      r5, #2                   ; 0223F014 0250a0e3
	mov      r0, r5                   ; 0223F018 0500a0e1
	mov      r1, #0                   ; 0223F01C 0010a0e3
	bl       MsgSetupPack4            ; 0223F020 4b1dfbeb
	ldr      r1, [r4]                 ; 0223F024 001094e5
	mov      r0, r5                   ; 0223F028 0500a0e1
	ldrsh    r1, [r1, #0x1c]          ; 0223F02C fc11d1e1
	bl       Format_0210659C          ; 0223F030 591dfbeb
	ldr      r4, [pc, #0x1c]          ; 0223F034 1c409fe5
	mov      r1, r0                   ; 0223F038 0010a0e1
	mov      r0, r4                   ; 0223F03C 0400a0e1
	bl       Strcpy                   ; 0223F040 fd6ef7eb
	mov      r0, r5                   ; 0223F044 0500a0e1
	bl       MsgFreeSlot_021065F0     ; 0223F048 681dfbeb
	mov      r0, r4                   ; 0223F04C 0400a0e1
	pop      {r3, r4, r5, pc}         ; 0223F050 3880bde8
	.word    0x0225F350          ; 0223F054
	.word    0x0225F800          ; 0223F058


DigimonGetNickname::
; Leaf function (calls nothing)
; arm at 0x0223F05C, 0x28 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0223F05C 08402de9
	mov      r2, #0                   ; 0223F060 0020a0e3
	cmp      r1, #0                   ; 0223F064 000051e3
	cmpeq    r0, #0                   ; 0223F068 00005003
	moveq    r0, r2                   ; 0223F06C 0200a001
	popeq    {r3, pc}                 ; 0223F070 0880bd08
	bl       SaveDigimonFindSlot      ; 0223F074 61bbf9eb
	bl       SaveDigimonGet           ; 0223F078 79bbf9eb
	add      r0, r0, #0xe             ; 0223F07C 0e0080e2
	pop      {r3, pc}                 ; 0223F080 0880bde8


SpeciesGetName::
; Leaf function (calls nothing)
; arm at 0x0223F084, 0x18 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0223F084 08402de9
	bl       SpeciesGetInfo           ; 0223F088 d2b5f9eb
	ldr      r0, [r0, #4]             ; 0223F08C 040090e5
	ldrsh    r0, [r0, #0xe]           ; 0223F090 fe00d0e1
	bl       MsgGetStringBank7        ; 0223F094 f61cfbeb
	pop      {r3, pc}                 ; 0223F098 0880bde8


UnitGetName::
; Uses multiply instructions
; arm at 0x0223F09C, 0x44 bytes
; calls: SpeciesGetName
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 0223F09C 08402de9
	mov      r1, #0x114               ; 0223F0A0 451fa0e3
	smulbb   r1, r0, r1               ; 0223F0A4 800161e1
	ldr      r0, [pc, #0x24]          ; 0223F0A8 24009fe5
	ldrsb    r0, [r0, r1]             ; 0223F0AC d10090e1
	cmp      r0, #0                   ; 0223F0B0 000050e3
	ldrne    r0, [pc, #0x1c]          ; 0223F0B4 1c009f15
	addne    r0, r0, r1               ; 0223F0B8 01008010
	addne    r0, r0, #0xc             ; 0223F0BC 0c008012
	popne    {r3, pc}                 ; 0223F0C0 0880bd18
	ldr      r0, [pc, #0x10]          ; 0223F0C4 10009fe5
	ldrsh    r0, [r0, r1]             ; 0223F0C8 f10090e1
	bl       SpeciesGetName           ; 0223F0CC ecffffeb
	pop      {r3, pc}                 ; 0223F0D0 0880bde8
	.word    0x0225FB88          ; 0223F0D4
	.word    0x0225FB7C          ; 0223F0D8
	.word    0x0225FBA4          ; 0223F0DC


Sub_0223F0E0::
; Leaf function (calls nothing)
; arm at 0x0223F0E0, 0x58 bytes
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0223F0E0 f0402de9
	sub      sp, sp, #0x24            ; 0223F0E4 24d04de2
	ldrb     r5, [sp, #0x3c]          ; 0223F0E8 3c50dde5
	ldrb     r4, [sp, #0x40]          ; 0223F0EC 4040dde5
	ldr      r6, [sp, #0x38]          ; 0223F0F0 38609de5
	ldr      lr, [sp, #0x44]          ; 0223F0F4 44e09de5
	ldr      ip, [sp, #0x48]          ; 0223F0F8 48c09de5
	str      r0, [sp]                 ; 0223F0FC 00008de5
	mov      r7, #2                   ; 0223F100 0270a0e3
	add      r0, sp, #0               ; 0223F104 00008de2
	str      r1, [sp, #4]             ; 0223F108 04108de5
	strb     r7, [sp, #8]             ; 0223F10C 0870cde5
	str      r2, [sp, #0xc]           ; 0223F110 0c208de5
	str      r3, [sp, #0x10]          ; 0223F114 10308de5
	str      r6, [sp, #0x14]          ; 0223F118 14608de5
	strb     r5, [sp, #0x18]          ; 0223F11C 1850cde5
	strb     r4, [sp, #0x19]          ; 0223F120 1940cde5
	str      lr, [sp, #0x1c]          ; 0223F124 1ce08de5
	str      ip, [sp, #0x20]          ; 0223F128 20c08de5
	bl       BarCreate                ; 0223F12C be6ef9eb
	add      sp, sp, #0x24            ; 0223F130 24d08de2
	pop      {r4, r5, r6, r7, pc}     ; 0223F134 f080bde8


Sub_0223F138::
; Leaf function (calls nothing)
; arm at 0x0223F138, 0x50 bytes
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0223F138 78402de9
	sub      sp, sp, #0x24            ; 0223F13C 24d04de2
	ldr      r6, [sp, #0x38]          ; 0223F140 38609de5
	ldr      r5, [sp, #0x3c]          ; 0223F144 3c509de5
	ldr      r4, [sp, #0x40]          ; 0223F148 40409de5
	ldr      lr, [sp, #0x44]          ; 0223F14C 44e09de5
	str      r0, [sp]                 ; 0223F150 00008de5
	mov      ip, #3                   ; 0223F154 03c0a0e3
	add      r0, sp, #0               ; 0223F158 00008de2
	str      r1, [sp, #4]             ; 0223F15C 04108de5
	str      r2, [sp, #8]             ; 0223F160 08208de5
	str      r3, [sp, #0xc]           ; 0223F164 0c308de5
	str      r6, [sp, #0x10]          ; 0223F168 10608de5
	str      r5, [sp, #0x14]          ; 0223F16C 14508de5
	str      r4, [sp, #0x18]          ; 0223F170 18408de5
	str      lr, [sp, #0x1c]          ; 0223F174 1ce08de5
	str      ip, [sp, #0x20]          ; 0223F178 20c08de5
	bl       Sub_0208D780             ; 0223F17C 7f39f9eb
	add      sp, sp, #0x24            ; 0223F180 24d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0223F184 7880bde8


BattleLoadEffectData::
; References strings: "BTLEFF.BIN" | "BTLEFFPK.PAK"
; arm at 0x0223F188, 0x114 bytes
; calls: BattleSub_0224F7F0, BattleSub_0224550C, BattleSub_02248078, BattleSub_02242860, BattleSub_0223CCDC, BattleSub_02245D28, BattleSub_0223BFF8, BattleSub_0224CC5C ...
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0223F188 78402de9
	sub      sp, sp, #0x14            ; 0223F18C 14d04de2
	ldr      r0, [pc, #0xec]          ; 0223F190 ec009fe5
	ldr      r1, [pc, #0xec]          ; 0223F194 ec109fe5
	ldr      r0, [r0]                 ; 0223F198 000090e5
	mov      r2, #4                   ; 0223F19C 0420a0e3
	bl       HeapAlloc                ; 0223F1A0 49a5f7eb
	movs     r4, r0                   ; 0223F1A4 0040b0e1
	beq      .loc_0223F1B0            ; 0223F1A8 0000000a
	bl       AllocCountInc            ; 0223F1AC d9ebf8eb
.loc_0223F1B0:
	ldr      r6, [pc, #0xd4]          ; 0223F1B0 d4609fe5
	mov      r5, #0                   ; 0223F1B4 0050a0e3
	ldr      r2, [pc, #0xc8]          ; 0223F1B8 c8209fe5
	mov      r0, r4                   ; 0223F1BC 0400a0e1
	mov      r1, r5                   ; 0223F1C0 0510a0e1
	str      r4, [r6]                 ; 0223F1C4 004086e5
	bl       MiCpuFill8               ; 0223F1C8 6e23f7eb
	ldr      r0, [r6]                 ; 0223F1CC 000096e5
	mov      r4, #1                   ; 0223F1D0 0140a0e3
	add      r0, r0, #0x700           ; 0223F1D4 070c80e2
	strh     r5, [r0, #0x1e]          ; 0223F1D8 be51c0e1
	ldr      r0, [r6]                 ; 0223F1DC 000096e5
	strh     r4, [r0, #0x26]          ; 0223F1E0 b642c0e1
	ldr      r0, [r6]                 ; 0223F1E4 000096e5
	str      r4, [r0, #0x1c]          ; 0223F1E8 1c4080e5
	ldr      r0, [r6]                 ; 0223F1EC 000096e5
	add      r0, r0, #0x100           ; 0223F1F0 010c80e2
	strh     r4, [r0, #0xa8]          ; 0223F1F4 b84ac0e1
	bl       BattleSub_0224F7F0       ; 0223F1F8 7c4100eb
	bl       BattleSub_0224550C       ; 0223F1FC c21800eb
	bl       BattleSub_02248078       ; 0223F200 9c2300eb
	bl       BattleSub_02242860       ; 0223F204 950d00eb
	bl       BattleSub_0223CCDC       ; 0223F208 b3f6ffeb
	bl       BattleSub_02245D28       ; 0223F20C c51a00eb
	; string "BTLEFF.BIN"
	ldr      r0, [pc, #0x78]          ; 0223F210 78009fe5
	bl       MenuSub_0208EC60         ; 0223F214 913ef9eb
	mov      r1, #0xf                 ; 0223F218 0f10a0e3
	stm      sp, {r1, r4}             ; 0223F21C 12008de8
	mov      r1, #2                   ; 0223F220 0210a0e3
	str      r1, [sp, #8]             ; 0223F224 08108de5
	mov      r2, #5                   ; 0223F228 0520a0e3
	str      r2, [sp, #0xc]           ; 0223F22C 0c208de5
	ldr      r3, [pc, #0x5c]          ; 0223F230 5c309fe5
	mov      r0, r5                   ; 0223F234 0500a0e1
	str      r3, [sp, #0x10]          ; 0223F238 10308de5
	; string "BTLEFFPK.PAK"
	ldr      r3, [pc, #0x54]          ; 0223F23C 54309fe5
	mov      r2, r4                   ; 0223F240 0420a0e1
	bl       MenuSub_0208DCE0         ; 0223F244 a53af9eb
	bl       BattleSub_0223BFF8       ; 0223F248 6af3ffeb
	bl       BattleSub_0224CC5C       ; 0223F24C 823600eb
	bl       BattleSub_022441E0       ; 0223F250 e21300eb
	bl       BattleSub_02246E40       ; 0223F254 f91e00eb
	bl       BattleSub_0223F734       ; 0223F258 350100eb
	bl       BattleSub_0224DEA4       ; 0223F25C 103b00eb
	bl       BattleSub_02240794       ; 0223F260 4b0500eb
	bl       BattleSub_0224F958       ; 0223F264 bb4100eb
	bl       BattleSub_0223C794       ; 0223F268 49f5ffeb
	bl       BattleSub_0225EB20       ; 0223F26C 2b7e00eb
	bl       BattleSub_0225B7D8       ; 0223F270 587100eb
	str      r4, [r6, #4]             ; 0223F274 044086e5
	bl       BattleMessagesLoad       ; 0223F278 e90000eb
	add      sp, sp, #0x14            ; 0223F27C 14d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0223F280 7880bde8
	.word    0x02173614          ; 0223F284
	.word    0x00000FD8          ; 0223F288
	.word    0x0225F900          ; 0223F28C
	; ptr to string "BTLEFF.BIN"
	.word    0x0225F360          ; 0223F290
	.word    0x0000C970          ; 0223F294
	; ptr to string "BTLEFFPK.PAK"
	.word    0x0225F36C          ; 0223F298


BattleUnload::
; General logic (not yet identified)
; arm at 0x0223F29C, 0x90 bytes
; calls: BattleMessagesFree, BattleSub_0224F8B0, BattleSub_02244FB8, BattleSub_02245B4C, BattleSub_022481B4, BattleSub_022429E0, BattleSub_0223CD68, BattleSub_02245D68 ...
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0223F29C 10402de9
	bl       BattleMessagesFree       ; 0223F2A0 e60000eb
	bl       BattleSub_0224F8B0       ; 0223F2A4 814100eb
	bl       BattleSub_02244FB8       ; 0223F2A8 421700eb
	bl       BattleSub_02245B4C       ; 0223F2AC 261a00eb
	bl       BattleSub_022481B4       ; 0223F2B0 bf2300eb
	bl       BattleSub_022429E0       ; 0223F2B4 c90d00eb
	bl       BattleSub_0223CD68       ; 0223F2B8 aaf6ffeb
	bl       BattleSub_02245D68       ; 0223F2BC a91a00eb
	bl       MenuSub_0208ECA8         ; 0223F2C0 783ef9eb
	bl       BattleSub_0223C0D0       ; 0223F2C4 81f3ffeb
	bl       BattleSub_0224CD14       ; 0223F2C8 913600eb
	bl       BattleSub_02244244       ; 0223F2CC dc1300eb
	bl       BattleSub_02246E84       ; 0223F2D0 eb1e00eb
	bl       BattleSub_0223F7BC       ; 0223F2D4 380100eb
	bl       BattleSub_0224DF3C       ; 0223F2D8 173b00eb
	bl       BattleSub_02240808       ; 0223F2DC 490500eb
	bl       BattleSub_0224F990       ; 0223F2E0 aa4100eb
	bl       BattleSub_0223C7D8       ; 0223F2E4 3bf5ffeb
	bl       BattleSub_0225EB54       ; 0223F2E8 197e00eb
	bl       BattleSub_0225B81C       ; 0223F2EC 4a7100eb
	ldr      r0, [pc, #0x2c]          ; 0223F2F0 2c009fe5
	ldr      r4, [r0]                 ; 0223F2F4 004090e5
	cmp      r4, #0                   ; 0223F2F8 000054e3
	beq      .loc_0223F304            ; 0223F2FC 0000000a
	bl       AllocCountDec            ; 0223F300 8aebf8eb
.loc_0223F304:
	ldr      r0, [pc, #0x1c]          ; 0223F304 1c009fe5
	mov      r1, r4                   ; 0223F308 0410a0e1
	ldr      r0, [r0]                 ; 0223F30C 000090e5
	bl       HeapFree                 ; 0223F310 f9a4f7eb
	ldr      r0, [pc, #8]             ; 0223F314 08009fe5
	mov      r1, #0                   ; 0223F318 0010a0e3
	str      r1, [r0, #4]             ; 0223F31C 041080e5
	pop      {r4, pc}                 ; 0223F320 1080bde8
	.word    0x0225F900          ; 0223F324
	.word    0x02173614          ; 0223F328


BattleUiUpdate::
; General logic (not yet identified)
; arm at 0x0223F32C, 0x78 bytes
; calls: BattleSub_02244A3C, UnitsFadeUpdate, UnitPanelsUpdate, BattleSub_022435B8, BattleSub_0224F808, BattleSub_0223D068, BattleSub_0224E2CC, BattleSub_02245F50 ...
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0223F32C 10402de9
	ldr      r4, [pc, #0x68]          ; 0223F330 68409fe5
	ldr      r0, [r4, #4]             ; 0223F334 040094e5
	cmp      r0, #0                   ; 0223F338 000050e3
	popeq    {r4, pc}                 ; 0223F33C 1080bd08
	bl       BattleSub_02244A3C       ; 0223F340 bd1500eb
	bl       UnitsFadeUpdate          ; 0223F344 ad1800eb
	bl       UnitPanelsUpdate         ; 0223F348 972500eb
	bl       BattleSub_022435B8       ; 0223F34C 991000eb
	bl       BattleSub_0224F808       ; 0223F350 2c4100eb
	bl       BattleSub_0223D068       ; 0223F354 43f7ffeb
	bl       BattleSub_0224E2CC       ; 0223F358 db3b00eb
	bl       BattleSub_02245F50       ; 0223F35C fb1a00eb
	ldr      r1, [r4]                 ; 0223F360 001094e5
	ldmib    r1, {r0, r1}             ; 0223F364 030091e9
	bl       Sub_0208DD30             ; 0223F368 703af9eb
	bl       BtleffScriptRun          ; 0223F36C 703ef9eb
	bl       BattleDrawHpTextB        ; 0223F370 96f3ffeb
	bl       BattleSub_0224CF68       ; 0223F374 fb3600eb
	bl       BattleSignsUpdate        ; 0223F378 cf1300eb
	bl       BattleSub_02246F2C       ; 0223F37C ea1e00eb
	bl       BattleSub_0223F84C       ; 0223F380 310100eb
	bl       BattleResultScreen       ; 0223F384 a60600eb
	bl       BattleSub_0224F9B8       ; 0223F388 8a4100eb
	bl       BattleSub_0223C800       ; 0223F38C 1bf5ffeb
	bl       BattleSub_0225EBF8       ; 0223F390 187e00eb
	bl       BattleSub_0225B864       ; 0223F394 327100eb
	bl       PadGetPressed            ; 0223F398 08ecf8eb
	pop      {r4, pc}                 ; 0223F39C 1080bde8
	.word    0x0225F900          ; 0223F3A0


Sub_0223F3A4::
; Leaf function (calls nothing)
; arm at 0x0223F3A4, 0x118 bytes
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0223F3A4 f0412de9
	mov      r8, r0                   ; 0223F3A8 0080a0e1
	mov      r7, r1                   ; 0223F3AC 0170a0e1
	mov      r6, r2                   ; 0223F3B0 0260a0e1
	mov      r5, r3                   ; 0223F3B4 0350a0e1
	mov      r4, #0                   ; 0223F3B8 0040a0e3
	bl       Thunk_0207B3A0           ; 0223F3BC f7eff8eb
	cmp      r0, #0                   ; 0223F3C0 000050e3
	beq      .loc_0223F3DC            ; 0223F3C4 0400000a
	ldrsh    r0, [sp, #0x1c]          ; 0223F3C8 fc01dde1
	cmp      r0, #0                   ; 0223F3CC 000050e3
	addeq    r0, r4, #1               ; 0223F3D0 01008402
	lsleq    r0, r0, #0x10            ; 0223F3D4 0008a001
	asreq    r4, r0, #0x10            ; 0223F3D8 4048a001
.loc_0223F3DC:
	bl       Thunk_0207B390           ; 0223F3DC ebeff8eb
	cmp      r0, #0                   ; 0223F3E0 000050e3
	beq      .loc_0223F3FC            ; 0223F3E4 0400000a
	ldrsh    r0, [sp, #0x1c]          ; 0223F3E8 fc01dde1
	cmp      r0, #1                   ; 0223F3EC 010050e3
	addeq    r0, r4, #1               ; 0223F3F0 01008402
	lsleq    r0, r0, #0x10            ; 0223F3F4 0008a001
	asreq    r4, r0, #0x10            ; 0223F3F8 4048a001
.loc_0223F3FC:
	bl       TouchGetFlag             ; 0223F3FC d7eff8eb
	cmp      r0, #0                   ; 0223F400 000050e3
	beq      .loc_0223F41C            ; 0223F404 0400000a
	ldrsh    r0, [sp, #0x1c]          ; 0223F408 fc01dde1
	cmp      r0, #2                   ; 0223F40C 020050e3
	addeq    r0, r4, #1               ; 0223F410 01008402
	lsleq    r0, r0, #0x10            ; 0223F414 0008a001
	asreq    r4, r0, #0x10            ; 0223F418 4048a001
.loc_0223F41C:
	cmp      r4, #0                   ; 0223F41C 000054e3
	beq      .loc_0223F4B4            ; 0223F420 2300000a
	bl       TouchGetX                ; 0223F424 e1eff8eb
	lsl      r0, r0, #0x10            ; 0223F428 0008a0e1
	asr      r4, r0, #0x10            ; 0223F42C 4048a0e1
	bl       TouchGetY                ; 0223F430 e2eff8eb
	ldrsh    r1, [sp, #0x18]          ; 0223F434 f811dde1
	lsl      r0, r0, #0x10            ; 0223F438 0008a0e1
	asr      r0, r0, #0x10            ; 0223F43C 4008a0e1
	cmp      r1, #0                   ; 0223F440 000051e3
	bne      .loc_0223F488            ; 0223F444 0f00001a
	add      r1, r6, r6, lsr #31      ; 0223F448 a61f86e0
	sub      r2, r8, r1, asr #1       ; 0223F44C c12048e0
	cmp      r4, r2                   ; 0223F450 020054e1
	blt      .loc_0223F4B4            ; 0223F454 160000ba
	add      r1, r8, r1, asr #1       ; 0223F458 c11088e0
	cmp      r4, r1                   ; 0223F45C 010054e1
	bge      .loc_0223F4B4            ; 0223F460 130000aa
	add      r1, r5, r5, lsr #31      ; 0223F464 a51f85e0
	sub      r2, r7, r1, asr #1       ; 0223F468 c12047e0
	cmp      r0, r2                   ; 0223F46C 020050e1
	blt      .loc_0223F4B4            ; 0223F470 0f0000ba
	add      r1, r7, r1, asr #1       ; 0223F474 c11087e0
	cmp      r0, r1                   ; 0223F478 010050e1
	bge      .loc_0223F4B4            ; 0223F47C 0c0000aa
	mov      r0, #1                   ; 0223F480 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0223F484 f081bde8
.loc_0223F488:
	cmp      r4, r8                   ; 0223F488 080054e1
	blt      .loc_0223F4B4            ; 0223F48C 080000ba
	add      r1, r8, r6               ; 0223F490 061088e0
	cmp      r4, r1                   ; 0223F494 010054e1
	bge      .loc_0223F4B4            ; 0223F498 050000aa
	cmp      r0, r7                   ; 0223F49C 070050e1
	blt      .loc_0223F4B4            ; 0223F4A0 030000ba
	add      r1, r7, r5               ; 0223F4A4 051087e0
	cmp      r0, r1                   ; 0223F4A8 010050e1
	movlt    r0, #1                   ; 0223F4AC 0100a0b3
	poplt    {r4, r5, r6, r7, r8, pc} ; 0223F4B0 f081bdb8
.loc_0223F4B4:
	mov      r0, #0                   ; 0223F4B4 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0223F4B8 f081bde8


BattleSub_0223F4BC::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0223F4BC, 0x168 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0223F4BC f8432de9
	sub      sp, sp, #0x30            ; 0223F4C0 30d04de2
	; ptr 0x0225EF6C
	ldr      r6, [pc, #0x14c]         ; 0223F4C4 4c619fe5
	add      r4, sp, #0               ; 0223F4C8 00408de2
	ldm      r6!, {r0, r1, r2, r3}    ; 0223F4CC 0f00b6e8
	mov      r5, r4                   ; 0223F4D0 0450a0e1
	stm      r4!, {r0, r1, r2, r3}    ; 0223F4D4 0f00a4e8
	ldm      r6!, {r0, r1, r2, r3}    ; 0223F4D8 0f00b6e8
	stm      r4!, {r0, r1, r2, r3}    ; 0223F4DC 0f00a4e8
	ldm      r6, {r0, r1, r2, r3}     ; 0223F4E0 0f0096e8
	stm      r4, {r0, r1, r2, r3}     ; 0223F4E4 0f0084e8
	bl       Thunk_0207B3A0           ; 0223F4E8 aceff8eb
	cmp      r0, #0                   ; 0223F4EC 000050e3
	beq      .loc_0223F60C            ; 0223F4F0 4500000a
	bl       TouchGetX                ; 0223F4F4 adeff8eb
	ldr      r4, [pc, #0x11c]         ; 0223F4F8 1c419fe5
	ldr      r1, [r4]                 ; 0223F4FC 001094e5
	ldr      r1, [r1, #4]             ; 0223F500 041091e5
	add      r0, r1, r0               ; 0223F504 000081e0
	lsl      r0, r0, #0x10            ; 0223F508 0008a0e1
	asr      r6, r0, #0x10            ; 0223F50C 4068a0e1
	bl       TouchGetY                ; 0223F510 aaeff8eb
	ldr      r1, [r4]                 ; 0223F514 001094e5
	ldr      r1, [r1, #8]             ; 0223F518 081091e5
	add      r0, r1, r0               ; 0223F51C 000081e0
	lsl      r0, r0, #0x10            ; 0223F520 0008a0e1
	asr      r0, r0, #0x10            ; 0223F524 4008a0e1
	cmp      r0, #0x84                ; 0223F528 840050e3
	ble      .loc_0223F5F4            ; 0223F52C 300000da
	sub      r0, r0, #0x84            ; 0223F530 840040e2
	lsl      r0, r0, #0x10            ; 0223F534 0008a0e1
	asr      r0, r0, #0x10            ; 0223F538 4008a0e1
	bl       FloatFromS32             ; 0223F53C db91f7eb
	ldr      r1, [pc, #0xd8]          ; 0223F540 d8109fe5
	bl       FloatDiv                 ; 0223F544 0896f7eb
	mov      r8, r0                   ; 0223F548 0080a0e1
	mov      r7, #0                   ; 0223F54C 0070a0e3
.loc_0223F550:
	lsl      sb, r7, #1               ; 0223F550 8790a0e1
	add      r0, r5, sb, lsl #2       ; 0223F554 090185e0
	ldr      r0, [r0, #4]             ; 0223F558 040090e5
	ldr      r1, [r5, sb, lsl #2]     ; 0223F55C 091195e7
	bl       FloatSub                 ; 0223F560 6095f7eb
	mov      r1, r0                   ; 0223F564 0010a0e1
	mov      r0, r8                   ; 0223F568 0800a0e1
	bl       FloatMul                 ; 0223F56C 5994f7eb
	mov      r1, r0                   ; 0223F570 0010a0e1
	ldr      r0, [r5, sb, lsl #2]     ; 0223F574 090195e7
	bl       FloatAdd                 ; 0223F578 ce94f7eb
	add      r1, r5, sb, lsl #2       ; 0223F57C 091185e0
	mov      r4, r0                   ; 0223F580 0040a0e1
	ldr      r0, [r1, #0xc]           ; 0223F584 0c0091e5
	ldr      r1, [r1, #8]             ; 0223F588 081091e5
	bl       FloatSub                 ; 0223F58C 5595f7eb
	mov      r1, r0                   ; 0223F590 0010a0e1
	mov      r0, r8                   ; 0223F594 0800a0e1
	bl       FloatMul                 ; 0223F598 4e94f7eb
	add      r2, r5, sb, lsl #2       ; 0223F59C 092185e0
	mov      r1, r0                   ; 0223F5A0 0010a0e1
	ldr      r0, [r2, #8]             ; 0223F5A4 080092e5
	bl       FloatAdd                 ; 0223F5A8 c294f7eb
	mov      sb, r0                   ; 0223F5AC 0090a0e1
	mov      r0, r6                   ; 0223F5B0 0600a0e1
	bl       FloatFromS32             ; 0223F5B4 bd91f7eb
	mov      r1, r4                   ; 0223F5B8 0410a0e1
	bl       FloatGe                  ; 0223F5BC 2191f7eb
	blo      .loc_0223F5E0            ; 0223F5C0 0600003a
	mov      r0, r6                   ; 0223F5C4 0600a0e1
	bl       FloatFromS32             ; 0223F5C8 b891f7eb
	mov      r1, sb                   ; 0223F5CC 0910a0e1
	bl       FloatLt                  ; 0223F5D0 6491f7eb
	addlo    sp, sp, #0x30            ; 0223F5D4 30d08d32
	movlo    r0, r7                   ; 0223F5D8 0700a031
	poplo    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0223F5DC f883bd38
.loc_0223F5E0:
	add      r0, r7, #1               ; 0223F5E0 010087e2
	lsl      r0, r0, #0x10            ; 0223F5E4 0008a0e1
	asr      r7, r0, #0x10            ; 0223F5E8 4078a0e1
	cmp      r7, #5                   ; 0223F5EC 050057e3
	blt      .loc_0223F550            ; 0223F5F0 d6ffffba
.loc_0223F5F4:
	bl       TouchGetX                ; 0223F5F4 6deff8eb
	cmp      r0, #0x80                ; 0223F5F8 800050e3
	mvnlo    r0, #1                   ; 0223F5FC 0100e033
	add      sp, sp, #0x30            ; 0223F600 30d08de2
	mvnhs    r0, #2                   ; 0223F604 0200e023
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0223F608 f883bde8
.loc_0223F60C:
	mvn      r0, #0                   ; 0223F60C 0000e0e3
	add      sp, sp, #0x30            ; 0223F610 30d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0223F614 f883bde8
	.word    0x0225EF6C          ; 0223F618
	.word    0x0225F900          ; 0223F61C
	.word    0x42F80000          ; 0223F620


BattleMessagesLoad::
; Leaf function (calls nothing)
; arm at 0x0223F624, 0x1C bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #0x10]          ; 0223F624 10c09fe5
	mov      r0, #5                   ; 0223F628 0500a0e3
	mov      r1, #1                   ; 0223F62C 0110a0e3
	mov      r2, #4                   ; 0223F630 0420a0e3
	mov      r3, #0                   ; 0223F634 0030a0e3
	bx       ip                       ; 0223F638 1cff2fe1
	.word    0x020A5658          ; 0223F63C


BattleMessagesFree::
; Thunk/veneer: forwards control to another routine
; arm at 0x0223F640, 0x10 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 0223F640 04c09fe5
	mov      r0, #5                   ; 0223F644 0500a0e3
	bx       ip                       ; 0223F648 1cff2fe1
	.word    0x020A5818          ; 0223F64C


BattleMessageGet::
; Leaf function (calls nothing)
; arm at 0x0223F650, 0x14 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 0223F650 08c09fe5
	mov      r1, r0                   ; 0223F654 0010a0e1
	mov      r0, #5                   ; 0223F658 0500a0e3
	bx       ip                       ; 0223F65C 1cff2fe1
	.word    0x020A586C          ; 0223F660


BattleSub_0223F664::
; Leaf function (calls nothing)
; arm at 0x0223F664, 0x54 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0223F664 08402de9
	ldr      r2, [pc, #0x44]          ; 0223F668 44209fe5
	mov      lr, #1                   ; 0223F66C 01e0a0e3
	ldr      r1, [r2]                 ; 0223F670 001092e5
	mov      ip, #0xa                 ; 0223F674 0ac0a0e3
	add      r1, r1, #0xa00           ; 0223F678 0a1c81e2
	strh     lr, [r1, #0xe8]          ; 0223F67C b8eec1e1
	ldr      r1, [r2]                 ; 0223F680 001092e5
	mov      r3, #2                   ; 0223F684 0230a0e3
	add      r1, r1, #0xa00           ; 0223F688 0a1c81e2
	strh     ip, [r1, #0xea]          ; 0223F68C bacec1e1
	ldr      r1, [r2]                 ; 0223F690 001092e5
	add      r1, r1, #0xa00           ; 0223F694 0a1c81e2
	strh     r0, [r1, #0xf0]          ; 0223F698 b00fc1e1
	ldr      r0, [r2]                 ; 0223F69C 000092e5
	strh     r3, [r0, #0x26]          ; 0223F6A0 b632c0e1
	ldr      r0, [r2]                 ; 0223F6A4 000092e5
	add      r0, r0, #0xa00           ; 0223F6A8 0a0c80e2
	strh     lr, [r0, #0xf8]          ; 0223F6AC b8efc0e1
	pop      {r3, pc}                 ; 0223F6B0 0880bde8
	.word    0x0225F900          ; 0223F6B4


BattleSub_0223F6B8::
; Leaf function (calls nothing)
; arm at 0x0223F6B8, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 0223F6B8 18009fe5
	ldr      r0, [r0]                 ; 0223F6BC 000090e5
	add      r0, r0, #0xa00           ; 0223F6C0 0a0c80e2
	ldrsh    r1, [r0, #0xe8]          ; 0223F6C4 f81ed0e1
	cmp      r1, #4                   ; 0223F6C8 040051e3
	moveq    r1, #0xa                 ; 0223F6CC 0a10a003
	strheq   r1, [r0, #0xe8]          ; 0223F6D0 b81ec001
	bx       lr                       ; 0223F6D4 1eff2fe1
	.word    0x0225F900          ; 0223F6D8


BattleSub_0223F6DC::
; Leaf function (calls nothing)
; arm at 0x0223F6DC, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x20]          ; 0223F6DC 20009fe5
	ldr      r0, [r0]                 ; 0223F6E0 000090e5
	add      r0, r0, #0xa00           ; 0223F6E4 0a0c80e2
	ldrsh    r0, [r0, #0xe8]          ; 0223F6E8 f80ed0e1
	cmp      r0, #0                   ; 0223F6EC 000050e3
	movne    r0, #1                   ; 0223F6F0 0100a013
	moveq    r0, #0                   ; 0223F6F4 0000a003
	lsl      r0, r0, #0x10            ; 0223F6F8 0008a0e1
	asr      r0, r0, #0x10            ; 0223F6FC 4008a0e1
	bx       lr                       ; 0223F700 1eff2fe1
	.word    0x0225F900          ; 0223F704


BattleSub_0223F708::
; Leaf function (calls nothing)
; arm at 0x0223F708, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x20]          ; 0223F708 20009fe5
	ldr      r0, [r0]                 ; 0223F70C 000090e5
	add      r0, r0, #0xa00           ; 0223F710 0a0c80e2
	ldrsh    r0, [r0, #0xea]          ; 0223F714 fa0ed0e1
	cmp      r0, #0                   ; 0223F718 000050e3
	movne    r0, #1                   ; 0223F71C 0100a013
	moveq    r0, #0                   ; 0223F720 0000a003
	lsl      r0, r0, #0x10            ; 0223F724 0008a0e1
	asr      r0, r0, #0x10            ; 0223F728 4008a0e1
	bx       lr                       ; 0223F72C 1eff2fe1
	.word    0x0225F900          ; 0223F730


BattleSub_0223F734::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0223F734, 0x88 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0223F734 38402de9
	ldr      r4, [pc, #0x78]          ; 0223F738 78409fe5
	mov      r5, #0                   ; 0223F73C 0050a0e3
	ldr      r1, [r4]                 ; 0223F740 001094e5
	mov      r0, r5                   ; 0223F744 0500a0e1
	add      r1, r1, #0xa00           ; 0223F748 0a1c81e2
	strh     r5, [r1, #0xe8]          ; 0223F74C b85ec1e1
	ldr      r2, [r4]                 ; 0223F750 002094e5
	mov      r1, #2                   ; 0223F754 0210a0e3
	add      r2, r2, #0xa00           ; 0223F758 0a2c82e2
	strh     r5, [r2, #0xec]          ; 0223F75C bc5ec2e1
	ldr      r2, [r4]                 ; 0223F760 002094e5
	add      r2, r2, #0xa00           ; 0223F764 0a2c82e2
	strh     r5, [r2, #0xee]          ; 0223F768 be5ec2e1
	ldr      r2, [r4]                 ; 0223F76C 002094e5
	str      r5, [r2, #0xaf4]         ; 0223F770 f45a82e5
	ldr      r2, [r4]                 ; 0223F774 002094e5
	add      r2, r2, #0xa00           ; 0223F778 0a2c82e2
	strh     r5, [r2, #0xf8]          ; 0223F77C b85fc2e1
	ldr      r2, [r4]                 ; 0223F780 002094e5
	add      r2, r2, #0x2dc           ; 0223F784 b72f82e2
	add      r2, r2, #0x800           ; 0223F788 022b82e2
	bl       Memset_020CA784          ; 0223F78C fc2bfaeb
	mvn      r2, #0                   ; 0223F790 0020e0e3
.loc_0223F794:
	add      r0, r5, #1               ; 0223F794 010085e2
	ldr      r1, [r4]                 ; 0223F798 001094e5
	lsl      r0, r0, #0x10            ; 0223F79C 0008a0e1
	add      r1, r1, r5, lsl #2       ; 0223F7A0 051181e0
	asr      r5, r0, #0x10            ; 0223F7A4 4058a0e1
	str      r2, [r1, #0xac8]         ; 0223F7A8 c82a81e5
	cmp      r5, #5                   ; 0223F7AC 050055e3
	blt      .loc_0223F794            ; 0223F7B0 f7ffffba
	pop      {r3, r4, r5, pc}         ; 0223F7B4 3880bde8
	.word    0x0225F900          ; 0223F7B8


BattleSub_0223F7BC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0223F7BC, 0x90 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0223F7BC 38402de9
	ldr      r4, [pc, #0x80]          ; 0223F7C0 80409fe5
	mov      r5, #0                   ; 0223F7C4 0050a0e3
	ldr      r1, [r4]                 ; 0223F7C8 001094e5
	mov      r0, r5                   ; 0223F7CC 0500a0e1
	add      r1, r1, #0x2dc           ; 0223F7D0 b71f81e2
	add      r2, r1, #0x800           ; 0223F7D4 022b81e2
	mov      r1, #2                   ; 0223F7D8 0210a0e3
	bl       Sub_020CA888             ; 0223F7DC 292cfaeb
.loc_0223F7E0:
	ldr      r0, [r4]                 ; 0223F7E0 000094e5
	add      r0, r0, #0x2c8           ; 0223F7E4 b20f80e2
	add      r0, r0, #0x800           ; 0223F7E8 020b80e2
	add      r0, r0, r5, lsl #2       ; 0223F7EC 050180e0
	bl       Sub_020CA9D4             ; 0223F7F0 772cfaeb
	add      r0, r5, #1               ; 0223F7F4 010085e2
	lsl      r0, r0, #0x10            ; 0223F7F8 0008a0e1
	asr      r5, r0, #0x10            ; 0223F7FC 4058a0e1
	cmp      r5, #5                   ; 0223F800 050055e3
	blt      .loc_0223F7E0            ; 0223F804 f5ffffba
	ldr      r4, [pc, #0x38]          ; 0223F808 38409fe5
	ldr      r1, [r4]                 ; 0223F80C 001094e5
	ldrb     r0, [r1, #0xee0]         ; 0223F810 e00ed1e5
	cmp      r0, #0                   ; 0223F814 000050e3
	popeq    {r3, r4, r5, pc}         ; 0223F818 3880bd08
	add      r0, r1, #0x228           ; 0223F81C 8a0f81e2
	add      r0, r0, #0xc00           ; 0223F820 030b80e2
	bl       CanvasClear              ; 0223F824 a926f9eb
	ldr      r0, [r4]                 ; 0223F828 000094e5
	add      r0, r0, #0x228           ; 0223F82C 8a0f80e2
	add      r0, r0, #0xc00           ; 0223F830 030b80e2
	bl       GfxResourceFree          ; 0223F834 7726f9eb
	ldr      r0, [r4]                 ; 0223F838 000094e5
	mov      r1, #0                   ; 0223F83C 0010a0e3
	strb     r1, [r0, #0xee0]         ; 0223F840 e01ec0e5
	pop      {r3, r4, r5, pc}         ; 0223F844 3880bde8
	.word    0x0225F900          ; 0223F848


BattleSub_0223F84C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0223F84C, 0x8F8 bytes
; calls: BattleSub_022453AC, BattleScanGain
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0223F84C f84f2de9
	sub      sp, sp, #0xa0            ; 0223F850 a0d04de2
	ldr      r4, [pc, #0x8d4]         ; 0223F854 d4489fe5
	mov      r5, #0x20                ; 0223F858 2050a0e3
	ldr      r0, [r4]                 ; 0223F85C 000094e5
	mov      r6, #3                   ; 0223F860 0360a0e3
	add      r0, r0, #0xa00           ; 0223F864 0a0c80e2
	ldrsh    r1, [r0, #0xe8]          ; 0223F868 f81ed0e1
	mov      r8, #1                   ; 0223F86C 0180a0e3
	mov      r7, #0                   ; 0223F870 0070a0e3
	cmp      r1, #1                   ; 0223F874 010051e3
	beq      .loc_0223F890            ; 0223F878 0400000a
	cmp      r1, #2                   ; 0223F87C 020051e3
	beq      .loc_0223F958            ; 0223F880 3400000a
	cmp      r1, #3                   ; 0223F884 030051e3
	beq      .loc_0223FA34            ; 0223F888 6900000a
	b        .loc_0223FA80            ; 0223F88C 7b0000ea
.loc_0223F890:
	ldrsh    r0, [r0, #0xf0]          ; 0223F890 f00fd0e1
	mov      r5, #0xc9                ; 0223F894 c950a0e3
	cmp      r0, #1                   ; 0223F898 010050e3
	moveq    r5, #0xcd                ; 0223F89C cd50a003
	mov      r0, r5                   ; 0223F8A0 0500a0e1
	bl       ImageLoad                ; 0223F8A4 1f22f9eb
	str      r7, [sp]                 ; 0223F8A8 00708de5
	str      r7, [sp, #4]             ; 0223F8AC 04708de5
	mov      r0, r8                   ; 0223F8B0 0800a0e1
	mov      r1, r6                   ; 0223F8B4 0610a0e1
	mov      r2, r5                   ; 0223F8B8 0520a0e1
	mov      r3, r7                   ; 0223F8BC 0730a0e1
	str      r7, [sp, #8]             ; 0223F8C0 08708de5
	bl       Sub_02087A48             ; 0223F8C4 5f20f9eb
	mov      r0, r5                   ; 0223F8C8 0500a0e1
	bl       Sub_020881FC             ; 0223F8CC 4a22f9eb
	ldr      r1, [r4]                 ; 0223F8D0 001094e5
	mov      r0, r8                   ; 0223F8D4 0800a0e1
	add      r3, r1, #0xa00           ; 0223F8D8 0a3c81e2
	ldrsh    r5, [r3, #0xe8]          ; 0223F8DC f85ed3e1
	mov      r1, r6                   ; 0223F8E0 0610a0e1
	mov      r2, r7                   ; 0223F8E4 0720a0e1
	add      r5, r5, #1               ; 0223F8E8 015085e2
	strh     r5, [r3, #0xe8]          ; 0223F8EC b85ec3e1
	ldr      r5, [r4]                 ; 0223F8F0 005094e5
	mov      r3, #0x20                ; 0223F8F4 2030a0e3
	add      r5, r5, #0xa00           ; 0223F8F8 0a5c85e2
	strh     r7, [r5, #0xec]          ; 0223F8FC bc7ec5e1
	ldr      r5, [r4]                 ; 0223F900 005094e5
	add      r5, r5, #0xa00           ; 0223F904 0a5c85e2
	strh     r7, [r5, #0xee]          ; 0223F908 be7ec5e1
	ldr      r5, [r4]                 ; 0223F90C 005094e5
	str      r7, [r5, #0xaf4]         ; 0223F910 f47a85e5
	bl       BgSetScroll              ; 0223F914 8d00f9eb
	ldr      r1, [r4]                 ; 0223F918 001094e5
	mov      r0, r8                   ; 0223F91C 0800a0e1
	ldr      r2, [r1, #0xaf4]         ; 0223F920 f42a91e5
	mov      r1, r6                   ; 0223F924 0610a0e1
	mov      r3, r2                   ; 0223F928 0230a0e1
	bl       Math_0207FC2C            ; 0223F92C be00f9eb
	mov      r3, #0x80                ; 0223F930 8030a0e3
	str      r3, [sp]                 ; 0223F934 00308de5
	ldr      r2, [r4]                 ; 0223F938 002094e5
	mov      r0, r8                   ; 0223F93C 0800a0e1
	add      r2, r2, #0xa00           ; 0223F940 0a2c82e2
	ldrsh    r2, [r2, #0xec]          ; 0223F944 fc2ed2e1
	mov      r1, r6                   ; 0223F948 0610a0e1
.loc_0223F94C:
	rsb      r2, r2, #0               ; 0223F94C 002062e2
	bl       Sub_0207FBE0             ; 0223F950 a200f9eb
	b        .loc_0223FA80            ; 0223F954 490000ea
.loc_0223F958:
	ldrsh    r1, [r0, #0xec]          ; 0223F958 fc1ed0e1
	add      r1, r1, #0x14            ; 0223F95C 141081e2
	strh     r1, [r0, #0xec]          ; 0223F960 bc1ec0e1
	ldr      r0, [r4]                 ; 0223F964 000094e5
	add      r0, r0, #0xa00           ; 0223F968 0a0c80e2
	ldrsh    r1, [r0, #0xec]          ; 0223F96C fc1ed0e1
	cmp      r1, #0x168               ; 0223F970 5a0f51e3
	blt      .loc_0223F994            ; 0223F974 060000ba
	sub      r1, r1, #0x168           ; 0223F978 5a1f41e2
	strh     r1, [r0, #0xec]          ; 0223F97C bc1ec0e1
	ldr      r0, [r4]                 ; 0223F980 000094e5
	add      r0, r0, #0xa00           ; 0223F984 0a0c80e2
	ldrsh    r1, [r0, #0xee]          ; 0223F988 fe1ed0e1
	add      r1, r1, #1               ; 0223F98C 011081e2
	strh     r1, [r0, #0xee]          ; 0223F990 be1ec0e1
.loc_0223F994:
	mov      r5, #0x1000              ; 0223F994 015aa0e3
	mov      r0, r5                   ; 0223F998 0500a0e1
	mov      r1, #0x24000             ; 0223F99C 0919a0e3
	bl       Math_020011E8            ; 0223F9A0 1006f7eb
	ldr      r2, [r4]                 ; 0223F9A4 002094e5
	ldr      r1, [r2, #0xaf4]         ; 0223F9A8 f41a92e5
	add      r0, r1, r0               ; 0223F9AC 000081e0
	str      r0, [r2, #0xaf4]         ; 0223F9B0 f40a82e5
	ldr      r2, [r4]                 ; 0223F9B4 002094e5
	add      r0, r2, #0xa00           ; 0223F9B8 0a0c82e2
	ldrsh    r1, [r0, #0xee]          ; 0223F9BC fe1ed0e1
	cmp      r1, #2                   ; 0223F9C0 020051e3
	ldrshge  r0, [r0, #0xec]          ; 0223F9C4 fc0ed0a1
	cmpge    r0, #0                   ; 0223F9C8 000050a3
	bne      .loc_0223F9FC            ; 0223F9CC 0a00001a
	str      r5, [r2, #0xaf4]         ; 0223F9D0 f45a82e5
	ldr      r1, [r4]                 ; 0223F9D4 001094e5
	mov      r0, #1                   ; 0223F9D8 0100a0e3
	add      r5, r1, #0xa00           ; 0223F9DC 0a5c81e2
	ldrsh    r3, [r5, #0xe8]          ; 0223F9E0 f83ed5e1
	mov      r1, r0                   ; 0223F9E4 0010a0e1
	mov      r2, r0                   ; 0223F9E8 0020a0e1
	add      sb, r3, #1               ; 0223F9EC 019083e2
	mov      r3, #0x14                ; 0223F9F0 1430a0e3
	strh     sb, [r5, #0xe8]          ; 0223F9F4 b89ec5e1
	bl       ScreenEffectStart        ; 0223F9F8 7be7f8eb
.loc_0223F9FC:
	ldr      r0, [r4]                 ; 0223F9FC 000094e5
	mov      r1, r6                   ; 0223FA00 0610a0e1
	ldr      r2, [r0, #0xaf4]         ; 0223FA04 f42a90e5
	mov      r0, r8                   ; 0223FA08 0800a0e1
	mov      r3, r2                   ; 0223FA0C 0230a0e1
	bl       Math_0207FC2C            ; 0223FA10 8500f9eb
	mov      r3, #0x80                ; 0223FA14 8030a0e3
	str      r3, [sp]                 ; 0223FA18 00308de5
	ldr      r1, [r4]                 ; 0223FA1C 001094e5
	mov      r0, r8                   ; 0223FA20 0800a0e1
	add      r1, r1, #0xa00           ; 0223FA24 0a1c81e2
	ldrsh    r2, [r1, #0xec]          ; 0223FA28 fc2ed1e1
	mov      r1, r6                   ; 0223FA2C 0610a0e1
	b        .loc_0223F94C            ; 0223FA30 c5ffffea
.loc_0223FA34:
	mov      r0, r8                   ; 0223FA34 0800a0e1
	bl       ScreenEffectIsIdle       ; 0223FA38 b8e7f8eb
	cmp      r0, #0                   ; 0223FA3C 000050e3
	beq      .loc_0223FA80            ; 0223FA40 0e00000a
	ldr      r0, [r4]                 ; 0223FA44 000094e5
	mov      r1, r6                   ; 0223FA48 0610a0e1
	add      r4, r0, #0xa00           ; 0223FA4C 0a4c80e2
	mov      r0, r8                   ; 0223FA50 0800a0e1
	mov      r2, r7                   ; 0223FA54 0720a0e1
	mov      r3, r7                   ; 0223FA58 0730a0e1
	strh     r7, [r4, #0xe8]          ; 0223FA5C b87ec4e1
	bl       BgSetScroll              ; 0223FA60 3a00f9eb
	str      r5, [sp]                 ; 0223FA64 00508de5
	mov      r0, r8                   ; 0223FA68 0800a0e1
	mov      r1, r6                   ; 0223FA6C 0610a0e1
	mov      r2, r7                   ; 0223FA70 0720a0e1
	mov      r3, r7                   ; 0223FA74 0730a0e1
	stmib    sp, {r5, r7}             ; 0223FA78 a0008de9
	bl       GfxDrawClipped           ; 0223FA7C 9cf6f8eb
.loc_0223FA80:
	ldr      r5, [pc, #0x6a8]         ; 0223FA80 a8569fe5
	mov      r8, #0x20                ; 0223FA84 2080a0e3
	ldr      r2, [r5]                 ; 0223FA88 002095e5
	mov      r6, #3                   ; 0223FA8C 0360a0e3
	add      r0, r2, #0xa00           ; 0223FA90 0a0c82e2
	ldrsh    r1, [r0, #0xea]          ; 0223FA94 fa1ed0e1
	mov      r4, #1                   ; 0223FA98 0140a0e3
	cmp      r1, #0                   ; 0223FA9C 000051e3
	addeq    sp, sp, #0xa0            ; 0223FAA0 a0d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223FAA4 f88fbd08
	cmp      r1, #0xf                 ; 0223FAA8 0f0051e3
	addls    pc, pc, r1, lsl #2       ; 0223FAAC 01f18f90
	b        .loc_02240128            ; 0223FAB0 9c0100ea
.loc_0223FAB4:
	b        .loc_02240128            ; 0223FAB4 9b0100ea
.loc_0223FAB8:
	b        .loc_0223FAF4            ; 0223FAB8 0d0000ea
.loc_0223FABC:
	b        .loc_02240128            ; 0223FABC 990100ea
.loc_0223FAC0:
	b        .loc_02240128            ; 0223FAC0 980100ea
.loc_0223FAC4:
	b        .loc_02240128            ; 0223FAC4 970100ea
.loc_0223FAC8:
	b        .loc_02240128            ; 0223FAC8 960100ea
.loc_0223FACC:
	b        .loc_02240128            ; 0223FACC 950100ea
.loc_0223FAD0:
	b        .loc_02240128            ; 0223FAD0 940100ea
.loc_0223FAD4:
	b        .loc_02240128            ; 0223FAD4 930100ea
.loc_0223FAD8:
	b        .loc_02240128            ; 0223FAD8 920100ea
.loc_0223FADC:
	b        .loc_0223FB18            ; 0223FADC 0d0000ea
.loc_0223FAE0:
	b        .loc_0223FB78            ; 0223FAE0 240000ea
.loc_0223FAE4:
	b        .loc_0223FBBC            ; 0223FAE4 340000ea
.loc_0223FAE8:
	b        .loc_0223FF94            ; 0223FAE8 290100ea
.loc_0223FAEC:
	b        .loc_02240034            ; 0223FAEC 500100ea
.loc_0223FAF0:
	b        .loc_02240064            ; 0223FAF0 5b0100ea
.loc_0223FAF4:
	mov      r0, #0                   ; 0223FAF4 0000a0e3
	bl       ScreenEffectIsIdle       ; 0223FAF8 88e7f8eb
	cmp      r0, #0                   ; 0223FAFC 000050e3
	ldrne    r0, [r5]                 ; 0223FB00 00009515
	movne    r1, #0xa                 ; 0223FB04 0a10a013
	addne    r0, r0, #0xa00           ; 0223FB08 0a0c8012
	strhne   r1, [r0, #0xea]          ; 0223FB0C ba1ec011
	add      sp, sp, #0xa0            ; 0223FB10 a0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223FB14 f88fbde8
.loc_0223FB18:
	mov      r0, r7                   ; 0223FB18 0700a0e1
	mov      r1, r7                   ; 0223FB1C 0710a0e1
	str      r6, [sp]                 ; 0223FB20 00608de5
	mov      r2, #2                   ; 0223FB24 0220a0e3
	mov      r3, r4                   ; 0223FB28 0430a0e1
	bl       BgSetPriorities          ; 0223FB2C 5900f9eb
	str      r7, [sp]                 ; 0223FB30 00708de5
	ldr      r0, [r5]                 ; 0223FB34 000095e5
	mov      r2, #0xb                 ; 0223FB38 0b20a0e3
	add      r0, r0, #0xa00           ; 0223FB3C 0a0c80e2
	ldrsh    r3, [r0, #0xfc]          ; 0223FB40 fc3fd0e1
	mov      r1, r7                   ; 0223FB44 0710a0e1
	mov      r0, #0x63                ; 0223FB48 6300a0e3
	smulbb   r2, r3, r2               ; 0223FB4C 830262e1
	add      r2, r2, #1               ; 0223FB50 012082e2
	mov      r3, #0xc                 ; 0223FB54 0c30a0e3
	bl       BtleffSlotStart          ; 0223FB58 7938f9eb
	ldr      r0, [r5]                 ; 0223FB5C 000095e5
	add      sp, sp, #0xa0            ; 0223FB60 a0d08de2
	add      r0, r0, #0xa00           ; 0223FB64 0a0c80e2
	ldrsh    r1, [r0, #0xea]          ; 0223FB68 fa1ed0e1
	add      r1, r1, #1               ; 0223FB6C 011081e2
	strh     r1, [r0, #0xea]          ; 0223FB70 ba1ec0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223FB74 f88fbde8
.loc_0223FB78:
	bl       BtleffSlotsBusy          ; 0223FB78 d338f9eb
	cmp      r0, #0                   ; 0223FB7C 000050e3
	addne    sp, sp, #0xa0            ; 0223FB80 a0d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223FB84 f88fbd18
	ldr      r1, [r5]                 ; 0223FB88 001095e5
	mov      r0, #0                   ; 0223FB8C 0000a0e3
	add      r2, r1, #0xa00           ; 0223FB90 0a2c81e2
	ldrsh    r3, [r2, #0xea]          ; 0223FB94 fa3ed2e1
	mov      r1, r0                   ; 0223FB98 0010a0e1
	add      r3, r3, #1               ; 0223FB9C 013083e2
	strh     r3, [r2, #0xea]          ; 0223FBA0 ba3ec2e1
	mov      r2, r4                   ; 0223FBA4 0420a0e1
	mov      r3, #2                   ; 0223FBA8 0230a0e3
	str      r6, [sp]                 ; 0223FBAC 00608de5
	bl       BgSetPriorities          ; 0223FBB0 3800f9eb
	add      sp, sp, #0xa0            ; 0223FBB4 a0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223FBB8 f88fbde8
.loc_0223FBBC:
	ldrb     r0, [r2, #0xee0]         ; 0223FBBC e00ed2e5
	mov      sl, #2                   ; 0223FBC0 02a0a0e3
	cmp      r0, #0                   ; 0223FBC4 000050e3
	bne      .loc_0223FC3C            ; 0223FBC8 1b00001a
	add      sb, sp, #0x28            ; 0223FBCC 28908de2
	mov      r0, sb                   ; 0223FBD0 0900a0e1
	mov      r1, r7                   ; 0223FBD4 0710a0e1
	mov      r2, #0x30                ; 0223FBD8 3020a0e3
	bl       MiCpuFill8               ; 0223FBDC e920f7eb
	ldr      r0, [r5]                 ; 0223FBE0 000095e5
	mov      r2, #0x10                ; 0223FBE4 1020a0e3
	add      r0, r0, #0x228           ; 0223FBE8 8a0f80e2
	mov      r1, sb                   ; 0223FBEC 0910a0e1
	add      r0, r0, #0xc00           ; 0223FBF0 030b80e2
	str      r6, [sp, #0x3c]          ; 0223FBF4 3c608de5
	strh     r8, [sp, #0x48]          ; 0223FBF8 b884cde1
	str      r7, [sp, #0x28]          ; 0223FBFC 28708de5
	str      r7, [sp, #0x2c]          ; 0223FC00 2c708de5
	str      r7, [sp, #0x30]          ; 0223FC04 30708de5
	str      r4, [sp, #0x34]          ; 0223FC08 34408de5
	str      r7, [sp, #0x38]          ; 0223FC0C 38708de5
	str      r7, [sp, #0x40]          ; 0223FC10 40708de5
	str      r4, [sp, #0x44]          ; 0223FC14 44408de5
	strh     r2, [sp, #0x4a]          ; 0223FC18 ba24cde1
	strh     r7, [sp, #0x4c]          ; 0223FC1C bc74cde1
	strh     r7, [sp, #0x4e]          ; 0223FC20 be74cde1
	strh     r7, [sp, #0x50]          ; 0223FC24 b075cde1
	bl       Thunk_02088E5C           ; 0223FC28 8b24f9eb
	ldr      r1, [r5]                 ; 0223FC2C 001095e5
	ldrb     r0, [r1, #0xee0]         ; 0223FC30 e00ed1e5
	add      r0, r0, #1               ; 0223FC34 010080e2
	strb     r0, [r1, #0xee0]         ; 0223FC38 e00ec1e5
.loc_0223FC3C:
	mov      r6, #0xed                ; 0223FC3C ed60a0e3
	mov      r0, r6                   ; 0223FC40 0600a0e1
	bl       ImageLoad                ; 0223FC44 3721f9eb
	mov      sb, #0                   ; 0223FC48 0090a0e3
	str      sl, [sp]                 ; 0223FC4C 00a08de5
	str      sb, [sp, #4]             ; 0223FC50 04908de5
	mov      r0, sb                   ; 0223FC54 0900a0e1
	mov      r1, r4                   ; 0223FC58 0410a0e1
	mov      r2, r6                   ; 0223FC5C 0620a0e1
	mov      r3, sb                   ; 0223FC60 0930a0e1
	str      sb, [sp, #8]             ; 0223FC64 08908de5
	bl       Sub_02087A48             ; 0223FC68 761ff9eb
	mov      r0, r6                   ; 0223FC6C 0600a0e1
	bl       Sub_020881FC             ; 0223FC70 6121f9eb
	mov      r0, r4                   ; 0223FC74 0400a0e1
	bl       BattleSub_022453AC       ; 0223FC78 cb1500eb
	mov      r0, #0xb8                ; 0223FC7C b800a0e3
	str      r0, [sp]                 ; 0223FC80 00008de5
	mov      r0, #0x40                ; 0223FC84 4000a0e3
	add      r7, sp, #0x58            ; 0223FC88 58708de2
	str      r0, [sp, #4]             ; 0223FC8C 04008de5
	mov      r1, r8                   ; 0223FC90 0810a0e1
	mov      r0, r7                   ; 0223FC94 0700a0e1
	mov      r2, r4                   ; 0223FC98 0420a0e1
	mov      r3, #6                   ; 0223FC9C 0630a0e3
	bl       Sub_020CA7AC             ; 0223FCA0 c12afaeb
	str      sb, [sp]                 ; 0223FCA4 00908de5
	str      r7, [sp, #4]             ; 0223FCA8 04708de5
	ldr      r0, [r5]                 ; 0223FCAC 000095e5
	ldr      r6, [pc, #0x47c]         ; 0223FCB0 7c649fe5
	add      r0, r0, #0x2dc           ; 0223FCB4 b70f80e2
	mov      fp, #5                   ; 0223FCB8 05b0a0e3
	add      r0, r0, #0x800           ; 0223FCBC 020b80e2
	mov      r1, r6                   ; 0223FCC0 0610a0e1
	mov      r2, sb                   ; 0223FCC4 0920a0e1
	mov      r3, fp                   ; 0223FCC8 0b30a0e1
	bl       Sub_020CA7D4             ; 0223FCCC c02afaeb
	mov      r0, #0xc0                ; 0223FCD0 c000a0e3
	str      r0, [sp]                 ; 0223FCD4 00008de5
	mov      r0, #0x30                ; 0223FCD8 3000a0e3
	str      r0, [sp, #4]             ; 0223FCDC 04008de5
	mov      r0, r7                   ; 0223FCE0 0700a0e1
	mov      r1, r8                   ; 0223FCE4 0810a0e1
	mov      r2, r4                   ; 0223FCE8 0420a0e1
	mov      r3, fp                   ; 0223FCEC 0b30a0e1
	bl       Sub_020CA7AC             ; 0223FCF0 ad2afaeb
	str      sb, [sp]                 ; 0223FCF4 00908de5
	str      r7, [sp, #4]             ; 0223FCF8 04708de5
	ldr      r0, [r5]                 ; 0223FCFC 000095e5
	mov      r1, r6                   ; 0223FD00 0610a0e1
	add      r0, r0, #0xae0           ; 0223FD04 ae0e80e2
	mov      r2, sb                   ; 0223FD08 0920a0e1
	mov      r3, fp                   ; 0223FD0C 0b30a0e1
	bl       Sub_020CA7D4             ; 0223FD10 af2afaeb
	mov      r0, #0x78                ; 0223FD14 7800a0e3
	str      r0, [sp]                 ; 0223FD18 00008de5
	mov      r0, #0xb0                ; 0223FD1C b000a0e3
	str      r0, [sp, #4]             ; 0223FD20 04008de5
	mov      r1, r8                   ; 0223FD24 0810a0e1
	mov      r2, r4                   ; 0223FD28 0420a0e1
	mov      r0, r7                   ; 0223FD2C 0700a0e1
	mov      r3, sb                   ; 0223FD30 0930a0e1
	bl       Sub_020CA7AC             ; 0223FD34 9c2afaeb
	str      sb, [sp]                 ; 0223FD38 00908de5
	str      r7, [sp, #4]             ; 0223FD3C 04708de5
	ldr      r0, [r5]                 ; 0223FD40 000095e5
	mov      r1, r6                   ; 0223FD44 0610a0e1
	add      r0, r0, #0x2e4           ; 0223FD48 b90f80e2
	mov      r3, fp                   ; 0223FD4C 0b30a0e1
	mov      r2, sb                   ; 0223FD50 0920a0e1
	add      r0, r0, #0x800           ; 0223FD54 020b80e2
	bl       Sub_020CA7D4             ; 0223FD58 9d2afaeb
	ldr      r0, [r5]                 ; 0223FD5C 000095e5
	add      r8, sp, #0xc             ; 0223FD60 0c808de2
	add      r0, r0, #0xa00           ; 0223FD64 0a0c80e2
	mov      r1, #0x28                ; 0223FD68 2810a0e3
	strh     r1, [r0, #0xfa]          ; 0223FD6C ba1fc0e1
	mov      r4, #4                   ; 0223FD70 0440a0e3
	mov      r2, #0xa                 ; 0223FD74 0a20a0e3
	mov      r3, #3                   ; 0223FD78 0330a0e3
	mov      r0, r8                   ; 0223FD7C 0800a0e1
	mov      r1, sb                   ; 0223FD80 0910a0e1
	str      sb, [sp, #0x7c]          ; 0223FD84 7c908de5
	str      sb, [sp, #0x80]          ; 0223FD88 80908de5
	str      sl, [sp, #0x84]          ; 0223FD8C 84a08de5
	str      r4, [sp, #0x88]          ; 0223FD90 88408de5
	str      r2, [sp, #0x94]          ; 0223FD94 94208de5
	str      sb, [sp, #0x98]          ; 0223FD98 98908de5
	str      r3, [sp, #0x9c]          ; 0223FD9C 9c308de5
	mov      r6, #1                   ; 0223FDA0 0160a0e3
	bl       MiCpuFill8               ; 0223FDA4 7720f7eb
	ldr      r0, [r5]                 ; 0223FDA8 000095e5
	ldr      r7, [pc, #0x384]         ; 0223FDAC 84739fe5
	add      r0, r0, #0xa00           ; 0223FDB0 0a0c80e2
	strh     sb, [r0, #0xf8]          ; 0223FDB4 b89fc0e1
	mvn      r4, #1                   ; 0223FDB8 0140e0e3
	mov      fp, #0x114               ; 0223FDBC 45bfa0e3
.loc_0223FDC0:
	smlabb   sl, sb, fp, r7           ; 0223FDC0 897b0ae1
	add      r0, sl, #0x600           ; 0223FDC4 060c8ae2
	ldrsh    r0, [r0, #0xa0]          ; 0223FDC8 f00ad0e1
	cmp      r0, #0                   ; 0223FDCC 000050e3
	blt      .loc_0223FE10            ; 0223FDD0 0e0000ba
	mov      r1, #0                   ; 0223FDD4 0010a0e3
	bl       BattleScanGain           ; 0223FDD8 884a00eb
	mov      r1, r0                   ; 0223FDDC 0010a0e1
	cmp      r1, #0                   ; 0223FDE0 000051e3
	lslle    r0, sb, #1               ; 0223FDE4 8900a0d1
	strhle   r4, [r8, r0]             ; 0223FDE8 b04088d1
	ble      .loc_0223FE10            ; 0223FDEC 070000da
	add      r0, sl, #0x600           ; 0223FDF0 060c8ae2
	ldrsh    r0, [r0, #0xa0]          ; 0223FDF4 f00ad0e1
	lsl      r2, sb, #1               ; 0223FDF8 8920a0e1
	strh     r1, [r8, r2]             ; 0223FDFC b21088e1
	bl       DexSetScanRate           ; 0223FE00 53baf9eb
	ldr      r0, [r5]                 ; 0223FE04 000095e5
	add      r0, r0, #0xa00           ; 0223FE08 0a0c80e2
	strh     r6, [r0, #0xf8]          ; 0223FE0C b86fc0e1
.loc_0223FE10:
	add      r0, sb, #1               ; 0223FE10 010089e2
	lsl      r0, r0, #0x10            ; 0223FE14 0008a0e1
	asr      sb, r0, #0x10            ; 0223FE18 4098a0e1
	cmp      sb, #5                   ; 0223FE1C 050059e3
	blt      .loc_0223FDC0            ; 0223FE20 e6ffffba
	ldr      r4, [pc, #0x304]         ; 0223FE24 04439fe5
	mov      sl, #0                   ; 0223FE28 00a0a0e3
	add      r7, sp, #0x16            ; 0223FE2C 16708de2
	mvn      r6, #0                   ; 0223FE30 0060e0e3
.loc_0223FE34:
	ldr      r0, [pc, #0x2fc]         ; 0223FE34 fc029fe5
	mov      r1, #0x114               ; 0223FE38 451fa0e3
	mla      fp, sl, r1, r0           ; 0223FE3C 9a012be0
	add      r0, fp, #0x600           ; 0223FE40 060c8be2
	ldrsh    r0, [r0, #0xa0]          ; 0223FE44 f00ad0e1
	cmp      r0, #0                   ; 0223FE48 000050e3
	blt      .loc_0223FF2C            ; 0223FE4C 360000ba
	mov      r0, #0xc                 ; 0223FE50 0c00a0e3
	str      r0, [sp, #0x8c]          ; 0223FE54 8c008de5
	lsl      r0, sl, #4               ; 0223FE58 0a02a0e1
	add      sb, r0, #0x1d            ; 0223FE5C 1d9080e2
	add      r0, sp, #0x7c            ; 0223FE60 7c008de2
	str      sb, [sp, #0x90]          ; 0223FE64 90908de5
	bl       Sub_0208D780             ; 0223FE68 4436f9eb
	ldr      r1, [pc, #0x2c4]         ; 0223FE6C c4129fe5
	mov      r2, #0x114               ; 0223FE70 452fa0e3
	mla      r8, sl, r2, r1           ; 0223FE74 9a1228e0
	ldr      r3, [r4]                 ; 0223FE78 003094e5
	add      r1, r3, sl, lsl #2       ; 0223FE7C 0a1183e0
	str      r0, [r1, #0xac8]         ; 0223FE80 c80a81e5
	ldr      r0, [r4]                 ; 0223FE84 000094e5
	add      r1, r8, #0x600           ; 0223FE88 061c88e2
	add      r0, r0, sl, lsl #2       ; 0223FE8C 0a0180e0
	ldrsh    r1, [r1, #0xa0]          ; 0223FE90 f01ad1e1
	ldr      r0, [r0, #0xac8]         ; 0223FE94 c80a90e5
	bl       Sub_0208D870             ; 0223FE98 7436f9eb
	mov      r0, r7                   ; 0223FE9C 0700a0e1
	mov      r1, #0                   ; 0223FEA0 0010a0e3
	mov      r2, #0x10                ; 0223FEA4 1020a0e3
	bl       MiCpuFill8               ; 0223FEA8 3620f7eb
	add      r0, r8, #0x600           ; 0223FEAC 060c88e2
	ldrsh    r0, [r0, #0xa0]          ; 0223FEB0 f00ad0e1
	mov      r1, #1                   ; 0223FEB4 0110a0e3
	bl       Sub_020AE694             ; 0223FEB8 f5b9f9eb
	lsl      r1, sl, #1               ; 0223FEBC 8a10a0e1
	add      r0, sp, #0xc             ; 0223FEC0 0c008de2
	ldrsh    r0, [r0, r1]             ; 0223FEC4 f10090e1
	cmp      r0, #0                   ; 0223FEC8 000050e3
	ble      .loc_0223FF04            ; 0223FECC 0c0000da
	add      r0, fp, #0x600           ; 0223FED0 060c8be2
	ldrsh    r0, [r0, #0xa0]          ; 0223FED4 f00ad0e1
	bl       DexGetScanRate           ; 0223FED8 0abaf9eb
	mov      r1, #2                   ; 0223FEDC 0210a0e3
	str      r1, [sp]                 ; 0223FEE0 00108de5
	asr      r1, r0, #0x1f            ; 0223FEE4 c01fa0e1
	mov      r2, #3                   ; 0223FEE8 0320a0e3
	mov      r3, r7                   ; 0223FEEC 0730a0e1
	bl       NumberToText             ; 0223FEF0 b094f9eb
	mov      r2, sb                   ; 0223FEF4 0920a0e1
	ldr      r0, [r4]                 ; 0223FEF8 000094e5
	mov      r1, #0x5c                ; 0223FEFC 5c10a0e3
	b        .loc_0223FF1C            ; 0223FF00 050000ea
.loc_0223FF04:
	; ptr 0x0225F37C
	ldr      r1, [pc, #0x230]         ; 0223FF04 30129fe5
	mov      r0, r7                   ; 0223FF08 0700a0e1
	bl       Sprintf                  ; 0223FF0C 267af7eb
	ldr      r0, [r4]                 ; 0223FF10 000094e5
	mov      r2, sb                   ; 0223FF14 0920a0e1
	mov      r1, #0x40                ; 0223FF18 4010a0e3
.loc_0223FF1C:
	add      r8, r0, #0x228           ; 0223FF1C 8a8f80e2
	stm      sp, {r6, r7}             ; 0223FF20 c0008de8
	add      r0, r8, #0xc00           ; 0223FF24 030b88e2
	b        .loc_0223FF50            ; 0223FF28 080000ea
.loc_0223FF2C:
	ldr      r0, [r4]                 ; 0223FF2C 000094e5
	lsl      r2, sl, #4               ; 0223FF30 0a22a0e1
	add      r8, r0, #0x228           ; 0223FF34 8a8f80e2
	; ptr 0x0225F38C
	ldr      r0, [pc, #0x200]         ; 0223FF38 00029fe5
	str      r6, [sp]                 ; 0223FF3C 00608de5
	str      r0, [sp, #4]             ; 0223FF40 04008de5
	mov      r1, #0xc                 ; 0223FF44 0c10a0e3
	add      r0, r8, #0xc00           ; 0223FF48 030b88e2
	add      r2, r2, #0x1d            ; 0223FF4C 1d2082e2
.loc_0223FF50:
	mov      r3, #0                   ; 0223FF50 0030a0e3
	bl       CanvasDrawText           ; 0223FF54 c824f9eb
	add      r0, r8, #0xc00           ; 0223FF58 030b88e2
	bl       CanvasUpload             ; 0223FF5C d024f9eb
	add      r0, sl, #1               ; 0223FF60 01008ae2
	lsl      r0, r0, #0x10            ; 0223FF64 0008a0e1
	asr      sl, r0, #0x10            ; 0223FF68 40a8a0e1
	cmp      sl, #5                   ; 0223FF6C 05005ae3
	blt      .loc_0223FE34            ; 0223FF70 afffffba
	mov      r0, #3                   ; 0223FF74 0300a0e3
	bl       BattleSub_022453AC       ; 0223FF78 0b1500eb
	ldr      r0, [pc, #0x1ac]         ; 0223FF7C ac019fe5
	ldr      r0, [r0]                 ; 0223FF80 000090e5
	add      r0, r0, #0xa00           ; 0223FF84 0a0c80e2
	ldrsh    r1, [r0, #0xea]          ; 0223FF88 fa1ed0e1
	add      r1, r1, #1               ; 0223FF8C 011081e2
	strh     r1, [r0, #0xea]          ; 0223FF90 ba1ec0e1
.loc_0223FF94:
	ldr      r0, [r5]                 ; 0223FF94 000095e5
	add      r0, r0, #0xa00           ; 0223FF98 0a0c80e2
	ldrsh    r1, [r0, #0xfa]          ; 0223FF9C fa1fd0e1
	sub      r1, r1, #1               ; 0223FFA0 011041e2
	strh     r1, [r0, #0xfa]          ; 0223FFA4 ba1fc0e1
	ldr      r0, [r5]                 ; 0223FFA8 000095e5
	add      r0, r0, #0xa00           ; 0223FFAC 0a0c80e2
	ldrsh    r1, [r0, #0xfa]          ; 0223FFB0 fa1fd0e1
	cmp      r1, #0                   ; 0223FFB4 000051e3
	addne    sp, sp, #0xa0            ; 0223FFB8 a0d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0223FFBC f88fbd18
	ldrsh    r1, [r0, #0xea]          ; 0223FFC0 fa1ed0e1
	add      r1, r1, #1               ; 0223FFC4 011081e2
	strh     r1, [r0, #0xea]          ; 0223FFC8 ba1ec0e1
	ldr      r1, [r5]                 ; 0223FFCC 001095e5
	add      r0, r1, #0xa00           ; 0223FFD0 0a0c81e2
	ldrsh    r0, [r0, #0xf8]          ; 0223FFD4 f80fd0e1
	cmp      r0, #0                   ; 0223FFD8 000050e3
	add      r0, r1, #0x2e4           ; 0223FFDC b90f81e2
	add      r0, r0, #0x800           ; 0223FFE0 020b80e2
	beq      .loc_0223FFFC            ; 0223FFE4 0400000a
	mov      r1, #3                   ; 0223FFE8 0310a0e3
	bl       Sub_020CA930             ; 0223FFEC 4f2afaeb
	ldr      r0, [r5]                 ; 0223FFF0 000095e5
	mov      r1, #0xd0                ; 0223FFF4 d010a0e3
	b        .loc_0224000C            ; 0223FFF8 030000ea
.loc_0223FFFC:
	mov      r1, #1                   ; 0223FFFC 0110a0e3
	bl       Sub_020CA930             ; 02240000 4a2afaeb
	ldr      r0, [r5]                 ; 02240004 000095e5
	mov      r1, #0x98                ; 02240008 9810a0e3
.loc_0224000C:
	add      r0, r0, #0x2e4           ; 0224000C b90f80e2
	add      r0, r0, #0x800           ; 02240010 020b80e2
	mov      r2, #0xa8                ; 02240014 a820a0e3
	bl       Sub_020CA8EC             ; 02240018 332afaeb
	ldr      r0, [r5]                 ; 0224001C 000095e5
	mov      r1, #0x14                ; 02240020 1410a0e3
	add      r0, r0, #0xa00           ; 02240024 0a0c80e2
	strh     r1, [r0, #0xfa]          ; 02240028 ba1fc0e1
	add      sp, sp, #0xa0            ; 0224002C a0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02240030 f88fbde8
.loc_02240034:
	ldrsh    r1, [r0, #0xfa]          ; 02240034 fa1fd0e1
	add      sp, sp, #0xa0            ; 02240038 a0d08de2
	sub      r1, r1, #1               ; 0224003C 011041e2
	strh     r1, [r0, #0xfa]          ; 02240040 ba1fc0e1
	ldr      r0, [r5]                 ; 02240044 000095e5
	add      r0, r0, #0xa00           ; 02240048 0a0c80e2
	ldrsh    r1, [r0, #0xfa]          ; 0224004C fa1fd0e1
	cmp      r1, #0                   ; 02240050 000051e3
	ldrsheq  r1, [r0, #0xea]          ; 02240054 fa1ed001
	addeq    r1, r1, #1               ; 02240058 01108102
	strheq   r1, [r0, #0xea]          ; 0224005C ba1ec001
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02240060 f88fbde8
.loc_02240064:
	mov      r4, #0                   ; 02240064 0040a0e3
	strh     r4, [r0, #0xea]          ; 02240068 ba4ec0e1
	ldr      r0, [r5]                 ; 0224006C 000095e5
	mov      r1, #1                   ; 02240070 0110a0e3
	strh     r1, [r0, #0x26]          ; 02240074 b612c0e1
	str      r8, [sp]                 ; 02240078 00808de5
	str      r8, [sp, #4]             ; 0224007C 04808de5
	mov      r0, r4                   ; 02240080 0400a0e1
	mov      r2, r4                   ; 02240084 0420a0e1
	mov      r3, r4                   ; 02240088 0430a0e1
	str      r4, [sp, #8]             ; 0224008C 08408de5
	bl       GfxDrawClipped           ; 02240090 17f5f8eb
	ldr      r1, [r5]                 ; 02240094 001095e5
	mov      r0, r4                   ; 02240098 0400a0e1
	add      r1, r1, #0x2dc           ; 0224009C b71f81e2
	add      r2, r1, #0x800           ; 022400A0 022b81e2
	mov      r1, #2                   ; 022400A4 0210a0e3
	bl       Sub_020CA888             ; 022400A8 f629faeb
.loc_022400AC:
	ldr      r0, [r5]                 ; 022400AC 000095e5
	add      r0, r0, #0x2c8           ; 022400B0 b20f80e2
	add      r0, r0, #0x800           ; 022400B4 020b80e2
	add      r0, r0, r4, lsl #2       ; 022400B8 040180e0
	bl       Sub_020CA9D4             ; 022400BC 442afaeb
	add      r0, r4, #1               ; 022400C0 010084e2
	lsl      r0, r0, #0x10            ; 022400C4 0008a0e1
	asr      r4, r0, #0x10            ; 022400C8 4048a0e1
	cmp      r4, #5                   ; 022400CC 050054e3
	blt      .loc_022400AC            ; 022400D0 f5ffffba
	ldr      r1, [r5]                 ; 022400D4 001095e5
	ldrb     r0, [r1, #0xee0]         ; 022400D8 e00ed1e5
	cmp      r0, #0                   ; 022400DC 000050e3
	beq      .loc_02240108            ; 022400E0 0800000a
	add      r0, r1, #0x228           ; 022400E4 8a0f81e2
	add      r0, r0, #0xc00           ; 022400E8 030b80e2
	bl       CanvasClear              ; 022400EC 7724f9eb
	ldr      r0, [r5]                 ; 022400F0 000095e5
	add      r0, r0, #0x228           ; 022400F4 8a0f80e2
	add      r0, r0, #0xc00           ; 022400F8 030b80e2
	bl       GfxResourceFree          ; 022400FC 4524f9eb
	ldr      r0, [r5]                 ; 02240100 000095e5
	strb     r7, [r0, #0xee0]         ; 02240104 e07ec0e5
.loc_02240108:
	mov      r0, #0                   ; 02240108 0000a0e3
	str      r8, [sp]                 ; 0224010C 00808de5
	str      r8, [sp, #4]             ; 02240110 04808de5
	mov      r1, r0                   ; 02240114 0010a0e1
	mov      r2, r0                   ; 02240118 0020a0e1
	mov      r3, r0                   ; 0224011C 0030a0e1
	str      r0, [sp, #8]             ; 02240120 08008de5
	bl       GfxDrawClipped           ; 02240124 f2f4f8eb
.loc_02240128:
	add      sp, sp, #0xa0            ; 02240128 a0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224012C f88fbde8
	.word    0x0225F900          ; 02240130
	.word    0x00000707          ; 02240134
	.word    0x0225FB7C          ; 02240138
	.word    0x0225F37C          ; 0224013C
	.word    0x0225F38C          ; 02240140


BattleSub_02240144::
; Leaf function (calls nothing)
; arm at 0x02240144, 0x38 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x2c]          ; 02240144 2c109fe5
	mov      r3, #1                   ; 02240148 0130a0e3
	ldr      r0, [r1]                 ; 0224014C 000091e5
	mov      r2, #0                   ; 02240150 0020a0e3
	add      r0, r0, #0xd00           ; 02240154 0d0c80e2
	strh     r3, [r0, #0xc4]          ; 02240158 b43cc0e1
	ldr      r0, [r1]                 ; 0224015C 000091e5
	strh     r2, [r0, #0x26]          ; 02240160 b622c0e1
	ldr      r1, [r1]                 ; 02240164 001091e5
	ldrb     r0, [r1, #0x24]          ; 02240168 2400d1e5
	orr      r0, r0, #0x20            ; 0224016C 200080e3
	strb     r0, [r1, #0x24]          ; 02240170 2400c1e5
	bx       lr                       ; 02240174 1eff2fe1
	.word    0x0225F900          ; 02240178


BattleSub_0224017C::
; Leaf function (calls nothing)
; arm at 0x0224017C, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 0224017C 18009fe5
	ldr      r0, [r0]                 ; 02240180 000090e5
	add      r0, r0, #0xd00           ; 02240184 0d0c80e2
	ldrsh    r0, [r0, #0xc4]          ; 02240188 f40cd0e1
	cmp      r0, #0                   ; 0224018C 000050e3
	movne    r0, #1                   ; 02240190 0100a013
	moveq    r0, #0                   ; 02240194 0000a003
	bx       lr                       ; 02240198 1eff2fe1
	.word    0x0225F900          ; 0224019C


BattleSub_022401A0::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022401A0, 0x74 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022401A0 38402de9
	ldr      r5, [pc, #0x64]          ; 022401A4 64509fe5
	mov      r4, r0                   ; 022401A8 0040a0e1
	ldr      r0, [r5]                 ; 022401AC 000095e5
	mov      r1, #0xff                ; 022401B0 ff10a0e3
	add      r0, r0, #0xf6            ; 022401B4 f60080e2
	add      r0, r0, #0xe00           ; 022401B8 0e0c80e2
	mov      r2, #0xa                 ; 022401BC 0a20a0e3
	bl       MiCpuFill8               ; 022401C0 701ff7eb
	mov      r1, #0                   ; 022401C4 0010a0e3
	mov      ip, r1                   ; 022401C8 01c0a0e1
.loc_022401CC:
	lsl      r0, ip, #1               ; 022401CC 8c00a0e1
	ldrsh    r3, [r4, r0]             ; 022401D0 f03094e1
	cmp      r3, #0                   ; 022401D4 000053e3
	blt      .loc_022401F8            ; 022401D8 060000ba
	ldr      r0, [r5]                 ; 022401DC 000095e5
	add      r2, r1, #1               ; 022401E0 012081e2
	add      r1, r0, r1, lsl #1       ; 022401E4 811080e0
	add      r1, r1, #0xe00           ; 022401E8 0e1c81e2
	lsl      r0, r2, #0x10            ; 022401EC 0208a0e1
	strh     r3, [r1, #0xf6]          ; 022401F0 b63fc1e1
	asr      r1, r0, #0x10            ; 022401F4 4018a0e1
.loc_022401F8:
	add      r0, ip, #1               ; 022401F8 01008ce2
	lsl      r0, r0, #0x10            ; 022401FC 0008a0e1
	asr      ip, r0, #0x10            ; 02240200 40c8a0e1
	cmp      ip, #5                   ; 02240204 05005ce3
	blt      .loc_022401CC            ; 02240208 efffffba
	pop      {r3, r4, r5, pc}         ; 0224020C 3880bde8
	.word    0x0225F900          ; 02240210


BattleCalcReward::
; Uses multiply instructions
; Contains a loop
; arm at 0x02240214, 0xF0 bytes
; calls: BattleSub_022523A0, BattleSub_02252418
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02240214 10402de9
	mov      r4, #0                   ; 02240218 0040a0e3
	ldr      r3, [pc, #0xd4]          ; 0224021C d4309fe5
	mov      r2, r4                   ; 02240220 0420a0e1
.loc_02240224:
	ldrsh    r1, [r3, #0x28]          ; 02240224 f812d3e1
	cmp      r1, #0                   ; 02240228 000051e3
	blt      .loc_02240250            ; 0224022C 070000ba
	ldrsb    r1, [r3, #0x6e]          ; 02240230 de16d3e1
	cmp      r1, #0x10                ; 02240234 100051e3
	bge      .loc_02240250            ; 02240238 040000aa
	cmp      r0, #0                   ; 0224023C 000050e3
	ldreq    r1, [r3, #0x20]          ; 02240240 20109305
	addeq    r4, r4, r1               ; 02240244 01408400
	ldrne    r1, [r3, #0x24]          ; 02240248 24109315
	addne    r4, r4, r1               ; 0224024C 01408410
.loc_02240250:
	add      r1, r2, #1               ; 02240250 011082e2
	lsl      r1, r1, #0x10            ; 02240254 0118a0e1
	asr      r2, r1, #0x10            ; 02240258 4128a0e1
	cmp      r2, #5                   ; 0224025C 050052e3
	add      r3, r3, #0x114           ; 02240260 453f83e2
	blt      .loc_02240224            ; 02240264 eeffffba
	cmp      r0, #0                   ; 02240268 000050e3
	bne      .loc_022402B8            ; 0224026C 1100001a
	mov      r0, #0x17                ; 02240270 1700a0e3
	bl       BattleSub_022523A0       ; 02240274 494800eb
	cmp      r0, #0                   ; 02240278 000050e3
	mulne    r1, r4, r0               ; 0224027C 94000110
	ldrne    r0, [pc, #0x74]          ; 02240280 74009f15
	umullne  r0, r2, r1, r0           ; 02240284 91008210
	addne    r4, r4, r2, lsr #5       ; 02240288 a2428410
	mov      r0, #0x17                ; 0224028C 1700a0e3
	bl       BattleSub_02252418       ; 02240290 604800eb
	cmp      r0, #0                   ; 02240294 000050e3
	mulne    r1, r4, r0               ; 02240298 94000110
	ldrne    r0, [pc, #0x58]          ; 0224029C 58009f15
	umullne  r0, r2, r1, r0           ; 022402A0 91008210
	ldr      r0, [pc, #0x54]          ; 022402A4 54009fe5
	addne    r4, r4, r2, lsr #5       ; 022402A8 a2428410
	ldr      r0, [r0]                 ; 022402AC 000090e5
	add      r4, r4, r0               ; 022402B0 004084e0
	b        .loc_022402F0            ; 022402B4 0d0000ea
.loc_022402B8:
	mov      r0, #0x16                ; 022402B8 1600a0e3
	bl       BattleSub_022523A0       ; 022402BC 374800eb
	cmp      r0, #0                   ; 022402C0 000050e3
	mulne    r1, r4, r0               ; 022402C4 94000110
	ldrne    r0, [pc, #0x2c]          ; 022402C8 2c009f15
	umullne  r0, r2, r1, r0           ; 022402CC 91008210
	addne    r4, r4, r2, lsr #5       ; 022402D0 a2428410
	mov      r0, #0x16                ; 022402D4 1600a0e3
	bl       BattleSub_02252418       ; 022402D8 4e4800eb
	cmp      r0, #0                   ; 022402DC 000050e3
	mulne    r1, r4, r0               ; 022402E0 94000110
	ldrne    r0, [pc, #0x10]          ; 022402E4 10009f15
	umullne  r0, r2, r1, r0           ; 022402E8 91008210
	addne    r4, r4, r2, lsr #5       ; 022402EC a2428410
.loc_022402F0:
	mov      r0, r4                   ; 022402F0 0400a0e1
	pop      {r4, pc}                 ; 022402F4 1080bde8
	.word    0x022601F4          ; 022402F8
	.word    0x51EB851F          ; 022402FC
	.word    0x0225FB18          ; 02240300


BattleResultSetup::
; Uses multiply instructions
; Contains a loop
; arm at 0x02240304, 0x490 bytes
; calls: BattleCalcReward
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02240304 f0472de9
	sub      sp, sp, #8               ; 02240308 08d04de2
	; ptr 0x0225EFA4
	ldr      r5, [pc, #0x470]         ; 0224030C 70549fe5
	add      r3, sp, #0               ; 02240310 00308de2
	mov      r4, #0                   ; 02240314 0040a0e3
	mov      r2, #4                   ; 02240318 0420a0e3
.loc_0224031C:
	ldrb     r0, [r5, #1]             ; 0224031C 0100d5e5
	ldrb     r1, [r5], #2             ; 02240320 0210d5e4
	subs     r2, r2, #1               ; 02240324 012052e2
	strb     r0, [r3, #1]             ; 02240328 0100c3e5
	strb     r1, [r3], #2             ; 0224032C 0210c3e4
	bne      .loc_0224031C            ; 02240330 f9ffff1a
	ldr      r6, [pc, #0x44c]         ; 02240334 4c649fe5
	mov      r5, #0                   ; 02240338 0050a0e3
	ldr      r0, [r6]                 ; 0224033C 000096e5
	mov      r1, r5                   ; 02240340 0510a0e1
	add      r0, r0, #0x3fc           ; 02240344 ff0f80e2
	add      r0, r0, #0x800           ; 02240348 020b80e2
	mov      r2, #0x1c8               ; 0224034C 722fa0e3
	bl       MiCpuFill8               ; 02240350 0c1ff7eb
	mov      r0, r5                   ; 02240354 0500a0e1
	bl       BattleCalcReward         ; 02240358 adffffeb
	ldr      r1, [r6]                 ; 0224035C 001096e5
	mvn      r7, #0                   ; 02240360 0070e0e3
	str      r0, [r1, #0xf00]         ; 02240364 000f81e5
	mov      r0, #0x4c                ; 02240368 4c00a0e3
.loc_0224036C:
	ldr      r2, [r6]                 ; 0224036C 002096e5
	add      r1, r5, #1               ; 02240370 011085e2
	smlabb   r3, r5, r0, r2           ; 02240374 852003e1
	lsl      r2, r1, #0x10            ; 02240378 0128a0e1
	add      r1, r3, #0xc00           ; 0224037C 031b83e2
	asr      r5, r2, #0x10            ; 02240380 4258a0e1
	strh     r7, [r1, #4]             ; 02240384 b470c1e1
	cmp      r5, #6                   ; 02240388 060055e3
	blt      .loc_0224036C            ; 0224038C f6ffffba
	mov      r5, #0                   ; 02240390 0050a0e3
	mov      sb, r5                   ; 02240394 0590a0e1
.loc_02240398:
	add      r0, sp, #0               ; 02240398 00008de2
	ldrsb    r8, [r0, sb]             ; 0224039C d98090e1
	mov      r6, #0                   ; 022403A0 0060a0e3
	ldr      r2, [pc, #0x3e0]         ; 022403A4 e0239fe5
	mov      r7, r6                   ; 022403A8 0670a0e1
	mov      r1, #0x114               ; 022403AC 451fa0e3
.loc_022403B0:
	smlabb   r3, r7, r1, r2           ; 022403B0 872103e1
	ldrsb    r0, [r3, #0x6e]          ; 022403B4 de06d3e1
	cmp      r8, r0                   ; 022403B8 000058e1
	add      r0, r7, #1               ; 022403BC 010087e2
	lsl      r0, r0, #0x10            ; 022403C0 0008a0e1
	asr      r7, r0, #0x10            ; 022403C4 4078a0e1
	moveq    r6, r3                   ; 022403C8 0360a001
	cmp      r7, #6                   ; 022403CC 060057e3
	blt      .loc_022403B0            ; 022403D0 f6ffffba
	cmp      r6, #0                   ; 022403D4 000056e3
	beq      .loc_02240768            ; 022403D8 e200000a
	ldm      r6, {r0, r1}             ; 022403DC 030096e8
	cmp      r1, r4                   ; 022403E0 040051e1
	cmpeq    r0, r4                   ; 022403E4 04005001
	beq      .loc_02240768            ; 022403E8 de00000a
	mov      r2, #0x4c                ; 022403EC 4c20a0e3
	mul      r8, r5, r2               ; 022403F0 950208e0
	ldr      sl, [pc, #0x38c]         ; 022403F4 8ca39fe5
	ldr      r2, [sl]                 ; 022403F8 00209ae5
	add      r2, r2, r8               ; 022403FC 082082e0
	str      r0, [r2, #0xbfc]         ; 02240400 fc0b82e5
	str      r1, [r2, #0xc00]         ; 02240404 001c82e5
	bl       SaveDigimonFindSlot      ; 02240408 7cb6f9eb
	bl       SaveDigimonGet           ; 0224040C 94b6f9eb
	ldr      r1, [sl]                 ; 02240410 00109ae5
	ldrsh    r2, [r6, #0x28]          ; 02240414 f822d6e1
	add      r1, r1, r8               ; 02240418 081081e0
	add      r1, r1, #0xc00           ; 0224041C 031b81e2
	strh     r2, [r1, #4]             ; 02240420 b420c1e1
	ldr      r1, [sl]                 ; 02240424 00109ae5
	ldrh     r2, [r6, #0x2e]          ; 02240428 be22d6e1
	add      r1, r1, r8               ; 0224042C 081081e0
	add      r1, r1, #0xc00           ; 02240430 031b81e2
	strh     r2, [r1, #6]             ; 02240434 b620c1e1
	ldr      r1, [sl]                 ; 02240438 00109ae5
	ldrb     r2, [r6, #0x73]          ; 0224043C 7320d6e5
	add      r1, r1, r8               ; 02240440 081081e0
	mov      r7, r0                   ; 02240444 0070a0e1
	strb     r2, [r1, #0xc08]         ; 02240448 082cc1e5
	ldr      r0, [sl]                 ; 0224044C 00009ae5
	ldrb     r1, [r6, #0x71]          ; 02240450 7110d6e5
	add      r0, r0, r8               ; 02240454 080080e0
	strb     r1, [r0, #0xc09]         ; 02240458 091cc0e5
	ldr      r0, [sl]                 ; 0224045C 00009ae5
	ldr      r1, [r6, #0x20]          ; 02240460 201096e5
	add      r0, r0, r8               ; 02240464 080080e0
	str      r1, [r0, #0xc0c]         ; 02240468 0c1c80e5
	ldr      r0, [sl]                 ; 0224046C 00009ae5
	ldr      r1, [r6, #0x20]          ; 02240470 201096e5
	add      r0, r0, r8               ; 02240474 080080e0
	str      r1, [r0, #0xc10]         ; 02240478 101c80e5
	ldr      r0, [sl]                 ; 0224047C 00009ae5
	ldrb     r1, [r6, #0x70]          ; 02240480 7010d6e5
	add      r0, r0, r8               ; 02240484 080080e0
	add      r0, r0, #0xc00           ; 02240488 030b80e2
	strh     r1, [r0, #0x20]          ; 0224048C b012c0e1
	ldr      r0, [sl]                 ; 02240490 00009ae5
	ldrb     r1, [r6, #0x70]          ; 02240494 7010d6e5
	add      r0, r0, r8               ; 02240498 080080e0
	add      r0, r0, #0xc00           ; 0224049C 030b80e2
	strh     r1, [r0, #0x24]          ; 022404A0 b412c0e1
	ldr      r0, [sl]                 ; 022404A4 00009ae5
	ldr      r1, [r6, #0x38]          ; 022404A8 381096e5
	add      r0, r0, r8               ; 022404AC 080080e0
	str      r1, [r0, #0xc18]         ; 022404B0 181c80e5
	ldr      r0, [sl]                 ; 022404B4 00009ae5
	ldrsh    r1, [r6, #0x3e]          ; 022404B8 fe13d6e1
	add      r0, r0, r8               ; 022404BC 080080e0
	add      r0, r0, #0xc00           ; 022404C0 030b80e2
	strh     r1, [r0, #0x26]          ; 022404C4 b612c0e1
	ldr      r0, [r6, #0x90]          ; 022404C8 900096e5
	bl       FloatToS32               ; 022404CC a18ff7eb
	ldr      r1, [sl]                 ; 022404D0 00109ae5
	add      r1, r1, r8               ; 022404D4 081081e0
	add      r1, r1, #0xc00           ; 022404D8 031b81e2
	strh     r0, [r1, #0x2a]          ; 022404DC ba02c1e1
	ldr      r0, [r6, #0x94]          ; 022404E0 940096e5
	bl       FloatToS32               ; 022404E4 9b8ff7eb
	ldr      r1, [sl]                 ; 022404E8 00109ae5
	add      r1, r1, r8               ; 022404EC 081081e0
	add      r1, r1, #0xc00           ; 022404F0 031b81e2
	strh     r0, [r1, #0x2e]          ; 022404F4 be02c1e1
	ldr      r0, [r6, #0x98]          ; 022404F8 980096e5
	bl       FloatToS32               ; 022404FC 958ff7eb
	ldr      r1, [sl]                 ; 02240500 00109ae5
	add      r1, r1, r8               ; 02240504 081081e0
	add      r1, r1, #0xc00           ; 02240508 031b81e2
	strh     r0, [r1, #0x32]          ; 0224050C b203c1e1
	ldr      r0, [sl]                 ; 02240510 00009ae5
	ldrsh    r1, [r6, #0x32]          ; 02240514 f213d6e1
	add      r0, r0, r8               ; 02240518 080080e0
	add      r0, r0, #0xc00           ; 0224051C 030b80e2
	strh     r1, [r0, #0x36]          ; 02240520 b613c0e1
	ldr      r0, [sl]                 ; 02240524 00009ae5
	ldr      r1, [r6, #0x34]          ; 02240528 341096e5
	add      r0, r0, r8               ; 0224052C 080080e0
	str      r1, [r0, #0xc44]         ; 02240530 441c80e5
	ldr      r0, [r6, #0x34]          ; 02240534 340096e5
	cmp      r0, #0                   ; 02240538 000050e3
	ldr      r0, [sl]                 ; 0224053C 00009ae5
	ldrle    r1, [r6, #0x20]          ; 02240540 201096d5
	addle    r0, r0, r8               ; 02240544 080080d0
	ble      .loc_02240564            ; 02240548 050000da
	ldr      r1, [r0, #0xf00]         ; 0224054C 001f90e5
	ldr      r2, [r6, #0x20]          ; 02240550 202096e5
	ldrh     r3, [r7, #0x44]          ; 02240554 b434d7e1
	add      r1, r2, r1               ; 02240558 011082e0
	add      r0, r0, r8               ; 0224055C 080080e0
	add      r1, r3, r1               ; 02240560 011083e0
.loc_02240564:
	str      r1, [r0, #0xc14]         ; 02240564 141c80e5
	ldr      r0, [pc, #0x218]         ; 02240568 18029fe5
	ldr      r1, [pc, #0x21c]         ; 0224056C 1c129fe5
	ldr      r0, [r0]                 ; 02240570 000090e5
	ldr      sl, [pc, #0x20c]         ; 02240574 0ca29fe5
	add      r2, r0, r8               ; 02240578 082080e0
	ldr      r0, [r2, #0xc14]         ; 0224057C 140c92e5
	cmp      r0, r1                   ; 02240580 010050e1
	strgt    r1, [r2, #0xc14]         ; 02240584 141c82c5
	ldr      r0, [sl]                 ; 02240588 00009ae5
	ldrb     r1, [r6, #0x70]          ; 0224058C 7010d6e5
	add      r0, r0, r8               ; 02240590 080080e0
	add      r0, r0, #0xc00           ; 02240594 030b80e2
	strh     r1, [r0, #0x22]          ; 02240598 b212c0e1
	ldr      r0, [sl]                 ; 0224059C 00009ae5
	ldr      r1, [r6, #0x38]          ; 022405A0 381096e5
	add      r0, r0, r8               ; 022405A4 080080e0
	str      r1, [r0, #0xc1c]         ; 022405A8 1c1c80e5
	ldr      r0, [sl]                 ; 022405AC 00009ae5
	ldrsh    r1, [r6, #0x3e]          ; 022405B0 fe13d6e1
	add      r0, r0, r8               ; 022405B4 080080e0
	add      r0, r0, #0xc00           ; 022405B8 030b80e2
	strh     r1, [r0, #0x28]          ; 022405BC b812c0e1
	ldr      r0, [r6, #0x90]          ; 022405C0 900096e5
	bl       FloatToS32               ; 022405C4 638ff7eb
	ldr      r1, [sl]                 ; 022405C8 00109ae5
	add      r1, r1, r8               ; 022405CC 081081e0
	add      r1, r1, #0xc00           ; 022405D0 031b81e2
	strh     r0, [r1, #0x2c]          ; 022405D4 bc02c1e1
	ldr      r0, [r6, #0x94]          ; 022405D8 940096e5
	bl       FloatToS32               ; 022405DC 5d8ff7eb
	ldr      r1, [sl]                 ; 022405E0 00109ae5
	add      r1, r1, r8               ; 022405E4 081081e0
	add      r1, r1, #0xc00           ; 022405E8 031b81e2
	strh     r0, [r1, #0x30]          ; 022405EC b003c1e1
	ldr      r0, [r6, #0x98]          ; 022405F0 980096e5
	bl       FloatToS32               ; 022405F4 578ff7eb
	ldr      r1, [sl]                 ; 022405F8 00109ae5
	cmp      r7, #0                   ; 022405FC 000057e3
	add      r1, r1, r8               ; 02240600 081081e0
	add      r1, r1, #0xc00           ; 02240604 031b81e2
	strh     r0, [r1, #0x34]          ; 02240608 b403c1e1
	ldr      r0, [sl]                 ; 0224060C 00009ae5
	ldrsh    r1, [r6, #0x32]          ; 02240610 f213d6e1
	add      r0, r0, r8               ; 02240614 080080e0
	add      r0, r0, #0xc00           ; 02240618 030b80e2
	strh     r1, [r0, #0x38]          ; 0224061C b813c0e1
	ldrne    r0, [r6, #0x34]          ; 02240620 34009615
	cmpne    r0, #0                   ; 02240624 00005013
	ble      .loc_02240750            ; 02240628 480000da
	ldr      r0, [sl]                 ; 0224062C 00009ae5
	ldrh     r1, [r7, #0x44]          ; 02240630 b414d7e1
	ldr      r2, [r0, #0xf00]         ; 02240634 002f90e5
	mov      r0, r7                   ; 02240638 0700a0e1
	add      r1, r2, r1               ; 0224063C 011082e0
	bl       DigimonAddExp            ; 02240640 dfb6f9eb
	ldr      r1, [sl]                 ; 02240644 00109ae5
	lsl      r0, r0, #0x10            ; 02240648 0008a0e1
	add      r1, r1, r8               ; 0224064C 081081e0
	add      r1, r1, #0xc00           ; 02240650 031b81e2
	ldrsh    r2, [r1, #0x22]          ; 02240654 f222d1e1
	add      r0, r2, r0, asr #16      ; 02240658 400882e0
	strh     r0, [r1, #0x22]          ; 0224065C b202c1e1
	ldr      r0, [sl]                 ; 02240660 00009ae5
	ldrsh    r1, [r7, #0x2a]          ; 02240664 fa12d7e1
	add      r0, r0, r8               ; 02240668 080080e0
	str      r1, [r0, #0xc1c]         ; 0224066C 1c1c80e5
	ldr      r0, [sl]                 ; 02240670 00009ae5
	ldrsh    r1, [r7, #0x2e]          ; 02240674 fe12d7e1
	add      r0, r0, r8               ; 02240678 080080e0
	add      r0, r0, #0xc00           ; 0224067C 030b80e2
	strh     r1, [r0, #0x28]          ; 02240680 b812c0e1
	ldr      r0, [sl]                 ; 02240684 00009ae5
	ldrsh    r1, [r7, #0x30]          ; 02240688 f013d7e1
	add      r0, r0, r8               ; 0224068C 080080e0
	add      r0, r0, #0xc00           ; 02240690 030b80e2
	strh     r1, [r0, #0x2c]          ; 02240694 bc12c0e1
	ldr      r0, [sl]                 ; 02240698 00009ae5
	ldrsh    r1, [r7, #0x32]          ; 0224069C f213d7e1
	add      r0, r0, r8               ; 022406A0 080080e0
	add      r0, r0, #0xc00           ; 022406A4 030b80e2
	strh     r1, [r0, #0x30]          ; 022406A8 b013c0e1
	ldr      r0, [sl]                 ; 022406AC 00009ae5
	ldrsh    r1, [r7, #0x34]          ; 022406B0 f413d7e1
	add      r0, r0, r8               ; 022406B4 080080e0
	add      r0, r0, #0xc00           ; 022406B8 030b80e2
	strh     r1, [r0, #0x34]          ; 022406BC b413c0e1
	ldr      r0, [sl]                 ; 022406C0 00009ae5
	ldrsb    r1, [r7, #0x3a]          ; 022406C4 da13d7e1
	add      r0, r0, r8               ; 022406C8 080080e0
	add      r0, r0, #0xc00           ; 022406CC 030b80e2
	strh     r1, [r0, #0x38]          ; 022406D0 b813c0e1
	ldr      r0, [sl]                 ; 022406D4 00009ae5
	add      r0, r0, r8               ; 022406D8 080080e0
	add      r0, r0, #0xc00           ; 022406DC 030b80e2
	ldrsh    r1, [r0, #0x20]          ; 022406E0 f012d0e1
	ldrsh    r0, [r0, #0x22]          ; 022406E4 f202d0e1
	cmp      r1, r0                   ; 022406E8 000051e1
	beq      .loc_02240750            ; 022406EC 1700000a
	ldrsh    r0, [r7, #0x2a]          ; 022406F0 fa02d7e1
	mov      r8, #0                   ; 022406F4 0080a0e3
	mov      sl, #0x114               ; 022406F8 45afa0e3
	strh     r0, [r7, #0x28]          ; 022406FC b802c7e1
	ldrsh    r0, [r7, #0x2e]          ; 02240700 fe02d7e1
	strh     r0, [r7, #0x2c]          ; 02240704 bc02c7e1
	ldm      r7, {r2, r3}             ; 02240708 0c0097e8
	ldr      r0, [pc, #0x78]          ; 0224070C 78009fe5
.loc_02240710:
	mul      lr, r8, sl               ; 02240710 980a0ee0
	add      r1, r0, lr               ; 02240714 0e1080e0
	ldr      ip, [r1, #4]             ; 02240718 04c091e5
	ldr      lr, [r0, lr]             ; 0224071C 0ee090e7
	cmp      r3, ip                   ; 02240720 0c0053e1
	cmpeq    r2, lr                   ; 02240724 0e005201
	ldrsheq  r0, [r7, #0x2a]          ; 02240728 fa02d701
	streq    r0, [r1, #0x34]          ; 0224072C 34008105
	ldrsheq  r0, [r7, #0x2e]          ; 02240730 fe02d701
	strheq   r0, [r1, #0x3c]          ; 02240734 bc03c101
	beq      .loc_02240750            ; 02240738 0400000a
	add      r1, r8, #1               ; 0224073C 011088e2
	lsl      r1, r1, #0x10            ; 02240740 0118a0e1
	asr      r8, r1, #0x10            ; 02240744 4188a0e1
	cmp      r8, #6                   ; 02240748 060058e3
	blt      .loc_02240710            ; 0224074C efffffba
.loc_02240750:
	ldr      r0, [r6, #0x34]          ; 02240750 340096e5
	cmp      r0, #0                   ; 02240754 000050e3
	add      r0, r5, #1               ; 02240758 010085e2
	lsl      r0, r0, #0x10            ; 0224075C 0008a0e1
	strhge   r4, [r7, #0x44]          ; 02240760 b444c7a1
	asr      r5, r0, #0x10            ; 02240764 4058a0e1
.loc_02240768:
	add      r0, sb, #1               ; 02240768 010089e2
	lsl      r0, r0, #0x10            ; 0224076C 0008a0e1
	asr      sb, r0, #0x10            ; 02240770 4098a0e1
	cmp      sb, #8                   ; 02240774 080059e3
	blt      .loc_02240398            ; 02240778 06ffffba
	add      sp, sp, #8               ; 0224077C 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02240780 f087bde8
	.word    0x0225EFA4          ; 02240784
	.word    0x0225F900          ; 02240788
	.word    0x0225FB7C          ; 0224078C
	.word    0x000F423F          ; 02240790


BattleSub_02240794::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02240794, 0x74 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02240794 38402de9
	ldr      r5, [pc, #0x64]          ; 02240798 64509fe5
	mov      r4, #0                   ; 0224079C 0040a0e3
	ldr      r1, [r5]                 ; 022407A0 001095e5
	mov      r0, r4                   ; 022407A4 0400a0e1
	add      r1, r1, #0xd00           ; 022407A8 0d1c81e2
	strh     r4, [r1, #0xc4]          ; 022407AC b44cc1e1
	ldr      r2, [r5]                 ; 022407B0 002095e5
	mov      r1, #0x17                ; 022407B4 1710a0e3
	add      r2, r2, #0x1c8           ; 022407B8 722f82e2
	add      r2, r2, #0xc00           ; 022407BC 032b82e2
	bl       Memset_020CA784          ; 022407C0 ef27faeb
	mvn      r2, #0                   ; 022407C4 0020e0e3
.loc_022407C8:
	add      r0, r4, #1               ; 022407C8 010084e2
	ldr      r1, [r5]                 ; 022407CC 001095e5
	lsl      r0, r0, #0x10            ; 022407D0 0008a0e1
	add      r1, r1, r4, lsl #2       ; 022407D4 041181e0
	asr      r4, r0, #0x10            ; 022407D8 4048a0e1
	str      r2, [r1, #0xec8]         ; 022407DC c82e81e5
	cmp      r4, #6                   ; 022407E0 060054e3
	blt      .loc_022407C8            ; 022407E4 f7ffffba
	ldr      r0, [pc, #0x14]          ; 022407E8 14009fe5
	mov      r2, #0                   ; 022407EC 0020a0e3
	ldr      r1, [r0]                 ; 022407F0 001090e5
	strb     r2, [r1, #0xee0]         ; 022407F4 e02ec1e5
	ldr      r0, [r0]                 ; 022407F8 000090e5
	strb     r2, [r0, #0xee1]         ; 022407FC e12ec0e5
	pop      {r3, r4, r5, pc}         ; 02240800 3880bde8
	.word    0x0225F900          ; 02240804


BattleSub_02240808::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02240808, 0x120 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02240808 78402de9
	sub      sp, sp, #0xc             ; 0224080C 0cd04de2
	ldr      r4, [pc, #0x10c]         ; 02240810 0c419fe5
	ldr      r1, [r4]                 ; 02240814 001094e5
	ldrb     r0, [r1, #0xee0]         ; 02240818 e00ed1e5
	cmp      r0, #0                   ; 0224081C 000050e3
	beq      .loc_0224084C            ; 02240820 0900000a
	add      r0, r1, #0x228           ; 02240824 8a0f81e2
	add      r0, r0, #0xc00           ; 02240828 030b80e2
	bl       CanvasClear              ; 0224082C a722f9eb
	ldr      r0, [r4]                 ; 02240830 000094e5
	add      r0, r0, #0x228           ; 02240834 8a0f80e2
	add      r0, r0, #0xc00           ; 02240838 030b80e2
	bl       GfxResourceFree          ; 0224083C 7522f9eb
	ldr      r0, [r4]                 ; 02240840 000094e5
	mov      r1, #0                   ; 02240844 0010a0e3
	strb     r1, [r0, #0xee0]         ; 02240848 e01ec0e5
.loc_0224084C:
	ldr      r4, [pc, #0xd0]          ; 0224084C d0409fe5
	ldr      r1, [r4]                 ; 02240850 001094e5
	ldrb     r0, [r1, #0xee1]         ; 02240854 e10ed1e5
	cmp      r0, #0                   ; 02240858 000050e3
	beq      .loc_02240888            ; 0224085C 0900000a
	add      r0, r1, #0x278           ; 02240860 9e0f81e2
	add      r0, r0, #0xc00           ; 02240864 030b80e2
	bl       CanvasClear              ; 02240868 9822f9eb
	ldr      r0, [r4]                 ; 0224086C 000094e5
	add      r0, r0, #0x278           ; 02240870 9e0f80e2
	add      r0, r0, #0xc00           ; 02240874 030b80e2
	bl       GfxResourceFree          ; 02240878 6622f9eb
	ldr      r0, [r4]                 ; 0224087C 000094e5
	mov      r1, #0                   ; 02240880 0010a0e3
	strb     r1, [r0, #0xee1]         ; 02240884 e11ec0e5
.loc_02240888:
	ldr      r4, [pc, #0x94]          ; 02240888 94409fe5
	mov      r5, #0                   ; 0224088C 0050a0e3
	ldr      r1, [r4]                 ; 02240890 001094e5
	mov      r0, r5                   ; 02240894 0500a0e1
	add      r1, r1, #0x1c8           ; 02240898 721f81e2
	add      r2, r1, #0xc00           ; 0224089C 032b81e2
	mov      r1, #0x17                ; 022408A0 1710a0e3
	bl       Sub_020CA888             ; 022408A4 f727faeb
.loc_022408A8:
	ldr      r0, [r4]                 ; 022408A8 000094e5
	add      r0, r0, #0x2c8           ; 022408AC b20f80e2
	add      r0, r0, #0xc00           ; 022408B0 030b80e2
	add      r0, r0, r5, lsl #2       ; 022408B4 050180e0
	bl       Sub_020CA9D4             ; 022408B8 4528faeb
	add      r0, r5, #1               ; 022408BC 010085e2
	lsl      r0, r0, #0x10            ; 022408C0 0008a0e1
	asr      r5, r0, #0x10            ; 022408C4 4058a0e1
	cmp      r5, #6                   ; 022408C8 060055e3
	blt      .loc_022408A8            ; 022408CC f5ffffba
	mov      r6, #0x40                ; 022408D0 4060a0e3
	str      r6, [sp]                 ; 022408D4 00608de5
	mov      r4, #0                   ; 022408D8 0040a0e3
	mov      r5, #0x20                ; 022408DC 2050a0e3
	str      r5, [sp, #4]             ; 022408E0 04508de5
	mov      r0, #1                   ; 022408E4 0100a0e3
	mov      r1, r0                   ; 022408E8 0010a0e1
	mov      r2, r4                   ; 022408EC 0420a0e1
	mov      r3, r4                   ; 022408F0 0430a0e1
	str      r4, [sp, #8]             ; 022408F4 08408de5
	bl       GfxDrawClipped           ; 022408F8 fdf2f8eb
	str      r6, [sp]                 ; 022408FC 00608de5
	str      r5, [sp, #4]             ; 02240900 04508de5
	mov      r0, r4                   ; 02240904 0400a0e1
	mov      r2, r4                   ; 02240908 0420a0e1
	mov      r3, r4                   ; 0224090C 0430a0e1
	mov      r1, #2                   ; 02240910 0210a0e3
	str      r4, [sp, #8]             ; 02240914 08408de5
	bl       GfxDrawClipped           ; 02240918 f5f2f8eb
	add      sp, sp, #0xc             ; 0224091C 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 02240920 7880bde8
	.word    0x0225F900          ; 02240924


BattleSub_02240928::
; Uses multiply instructions
; Contains a loop
; arm at 0x02240928, 0x3C8 bytes
; calls: BattleSub_02240CF0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02240928 f04f2de9
	sub      sp, sp, #0x2c            ; 0224092C 2cd04de2
	ldr      r0, [pc, #0x3a8]         ; 02240930 a8039fe5
	mov      r7, #0                   ; 02240934 0070a0e3
	ldr      r0, [r0]                 ; 02240938 000090e5
	mov      r6, r7                   ; 0224093C 0760a0e1
	add      r0, r0, #0x278           ; 02240940 9e0f80e2
	add      r0, r0, #0xc00           ; 02240944 030b80e2
	mov      fp, r7                   ; 02240948 07b0a0e1
	mov      r5, r7                   ; 0224094C 0750a0e1
	bl       CanvasClear              ; 02240950 5e22f9eb
	; ptr 0x0225EFAC
	ldr      r0, [pc, #0x388]         ; 02240954 88039fe5
	mov      r1, #1                   ; 02240958 0110a0e3
	bl       Sub_020CA4BC             ; 0224095C d626faeb
	mov      r4, r0                   ; 02240960 0040a0e1
	bl       PadGetPressed            ; 02240964 95e6f8eb
	tst      r0, #1                   ; 02240968 010010e3
	bne      .loc_02240978            ; 0224096C 0100001a
	cmp      r4, #0                   ; 02240970 000054e3
	bne      .loc_02240A20            ; 02240974 2900001a
.loc_02240978:
	ldr      r8, [pc, #0x360]         ; 02240978 60839fe5
	mov      sb, #0                   ; 0224097C 0090a0e3
	mov      r4, #0x4c                ; 02240980 4c40a0e3
.loc_02240984:
	mul      sl, sb, r4               ; 02240984 99040ae0
	ldr      r0, [r8]                 ; 02240988 000098e5
	add      r0, r0, sl               ; 0224098C 0a0080e0
	add      r0, r0, #0xc00           ; 02240990 030b80e2
	ldrsh    r1, [r0, #4]             ; 02240994 f410d0e1
	cmp      r1, #0                   ; 02240998 000051e3
	blt      .loc_02240A0C            ; 0224099C 1a0000ba
	ldrsh    r1, [r0, #0x24]          ; 022409A0 f412d0e1
	ldrsh    r0, [r0, #0x22]          ; 022409A4 f202d0e1
	cmp      r1, r0                   ; 022409A8 000051e1
	beq      .loc_022409E8            ; 022409AC 0d00000a
	mov      r0, sb                   ; 022409B0 0900a0e1
	bl       BattleSub_02240CF0       ; 022409B4 cd0000eb
	cmp      sb, #3                   ; 022409B8 030059e3
	bge      .loc_022409DC            ; 022409BC 060000aa
	ldr      r0, [r8]                 ; 022409C0 000098e5
	add      r2, sb, #0xa             ; 022409C4 0a2089e2
	add      r0, r0, #0x1c8           ; 022409C8 720f80e2
	add      r0, r0, #0xc00           ; 022409CC 030b80e2
	mov      r1, fp                   ; 022409D0 0b10a0e1
	add      r0, r0, r2, lsl #2       ; 022409D4 020180e0
	bl       Sub_020CA930             ; 022409D8 d427faeb
.loc_022409DC:
	add      r0, r7, #1               ; 022409DC 010087e2
	lsl      r0, r0, #0x10            ; 022409E0 0008a0e1
	asr      r7, r0, #0x10            ; 022409E4 4078a0e1
.loc_022409E8:
	ldr      r0, [r8]                 ; 022409E8 000098e5
	add      r0, r0, sl               ; 022409EC 0a0080e0
	add      r0, r0, #0xc00           ; 022409F0 030b80e2
	ldrsh    r1, [r0, #0x22]          ; 022409F4 f212d0e1
	strh     r1, [r0, #0x24]          ; 022409F8 b412c0e1
	ldr      r0, [r8]                 ; 022409FC 000098e5
	add      r1, r0, sl               ; 02240A00 0a1080e0
	ldr      r0, [r1, #0xc14]         ; 02240A04 140c91e5
	str      r0, [r1, #0xc0c]         ; 02240A08 0c0c81e5
.loc_02240A0C:
	add      r0, sb, #1               ; 02240A0C 010089e2
	lsl      r0, r0, #0x10            ; 02240A10 0008a0e1
	asr      sb, r0, #0x10            ; 02240A14 4098a0e1
	cmp      sb, #6                   ; 02240A18 060059e3
	blt      .loc_02240984            ; 02240A1C d8ffffba
.loc_02240A20:
	ldr      r4, [pc, #0x2b8]         ; 02240A20 b8429fe5
	mov      sl, #0                   ; 02240A24 00a0a0e3
	mvn      fp, #0                   ; 02240A28 00b0e0e3
.loc_02240A2C:
	mov      r0, #0x4c                ; 02240A2C 4c00a0e3
	mul      sb, sl, r0               ; 02240A30 9a0009e0
	ldr      r0, [r4]                 ; 02240A34 000094e5
	add      r0, r0, sb               ; 02240A38 090080e0
	add      r0, r0, #0xc00           ; 02240A3C 030b80e2
	ldrsh    r1, [r0, #4]             ; 02240A40 f410d0e1
	cmp      r1, #0                   ; 02240A44 000051e3
	blt      .loc_02240C8C            ; 02240A48 8f0000ba
	ldrsh    r0, [r0, #0x24]          ; 02240A4C f402d0e1
	add      r0, r0, #1               ; 02240A50 010080e2
	bl       Sub_020CF768             ; 02240A54 433bfaeb
	mov      r8, r0                   ; 02240A58 0080a0e1
	ldr      r0, [r4]                 ; 02240A5C 000094e5
	add      r0, r0, sb               ; 02240A60 090080e0
	add      r1, r0, #0xc00           ; 02240A64 031b80e2
	ldrsh    r2, [r1, #0x24]          ; 02240A68 f422d1e1
	ldrsh    r1, [r1, #0x22]          ; 02240A6C f212d1e1
	cmp      r2, r1                   ; 02240A70 010052e1
	ldr      r2, [r0, #0xc0c]         ; 02240A74 0c2c90e5
	beq      .loc_02240AF0            ; 02240A78 1c00000a
	add      r2, r2, #1               ; 02240A7C 012082e2
	add      r1, r6, #1               ; 02240A80 011086e2
	str      r2, [r0, #0xc0c]         ; 02240A84 0c2c80e5
	lsl      r0, r1, #0x10            ; 02240A88 0108a0e1
	asr      r6, r0, #0x10            ; 02240A8C 4068a0e1
	ldr      r0, [r4]                 ; 02240A90 000094e5
	add      r1, r0, sb               ; 02240A94 091080e0
	ldr      r0, [r1, #0xc0c]         ; 02240A98 0c0c91e5
	cmp      r8, r0                   ; 02240A9C 000058e1
	bne      .loc_02240B0C            ; 02240AA0 1900001a
	add      r1, r1, #0xc00           ; 02240AA4 031b81e2
	ldrsh    r2, [r1, #0x24]          ; 02240AA8 f422d1e1
	mov      r0, sl                   ; 02240AAC 0a00a0e1
	add      r2, r2, #1               ; 02240AB0 012082e2
	strh     r2, [r1, #0x24]          ; 02240AB4 b422c1e1
	bl       BattleSub_02240CF0       ; 02240AB8 8c0000eb
	cmp      sl, #3                   ; 02240ABC 03005ae3
	add      r0, r7, #1               ; 02240AC0 010087e2
	lsl      r0, r0, #0x10            ; 02240AC4 0008a0e1
	asr      r7, r0, #0x10            ; 02240AC8 4078a0e1
	bge      .loc_02240B0C            ; 02240ACC 0e0000aa
	ldr      r0, [r4]                 ; 02240AD0 000094e5
	add      r1, sl, #0xa             ; 02240AD4 0a108ae2
	add      r0, r0, #0x1c8           ; 02240AD8 720f80e2
	add      r0, r0, #0xc00           ; 02240ADC 030b80e2
	add      r0, r0, r1, lsl #2       ; 02240AE0 010180e0
	mov      r1, #0                   ; 02240AE4 0010a0e3
	bl       Sub_020CA930             ; 02240AE8 9027faeb
	b        .loc_02240B0C            ; 02240AEC 060000ea
.loc_02240AF0:
	ldr      r1, [r0, #0xc14]         ; 02240AF0 141c90e5
	cmp      r2, r1                   ; 02240AF4 010052e1
	addlt    r1, r2, #1               ; 02240AF8 011082b2
	strlt    r1, [r0, #0xc0c]         ; 02240AFC 0c1c80b5
	addlt    r0, r6, #1               ; 02240B00 010086b2
	lsllt    r0, r0, #0x10            ; 02240B04 0008a0b1
	asrlt    r6, r0, #0x10            ; 02240B08 4068a0b1
.loc_02240B0C:
	ldr      r0, [r4]                 ; 02240B0C 000094e5
	add      r1, r0, sb               ; 02240B10 091080e0
	ldr      r0, [r1, #0xc0c]         ; 02240B14 0c0c91e5
	subs     r0, r8, r0               ; 02240B18 000058e0
	str      r0, [sp, #8]             ; 02240B1C 08008de5
	movmi    r0, #0                   ; 02240B20 0000a043
	strmi    r0, [sp, #8]             ; 02240B24 08008d45
	ldr      r0, [r1, #0xbfc]         ; 02240B28 fc0b91e5
	ldr      r1, [r1, #0xc00]         ; 02240B2C 001c91e5
	bl       SaveDigimonFindSlot      ; 02240B30 b2b4f9eb
	bl       SaveDigimonGet           ; 02240B34 cab4f9eb
	str      r0, [sp, #0xc]           ; 02240B38 0c008de5
	add      r0, sp, #0x18            ; 02240B3C 18008de2
	mov      r1, r5                   ; 02240B40 0510a0e1
	mov      r2, #0x14                ; 02240B44 1420a0e3
	bl       MiCpuFill8               ; 02240B48 0e1df7eb
	str      r5, [sp]                 ; 02240B4C 00508de5
	ldr      r0, [r4]                 ; 02240B50 000094e5
	mov      r2, #2                   ; 02240B54 0220a0e3
	add      r0, r0, sb               ; 02240B58 090080e0
	add      r0, r0, #0xc00           ; 02240B5C 030b80e2
	ldrsh    r0, [r0, #0x24]          ; 02240B60 f402d0e1
	add      r3, sp, #0x18            ; 02240B64 18308de2
	asr      r1, r0, #0x1f            ; 02240B68 c01fa0e1
	bl       NumberToText             ; 02240B6C 9191f9eb
	ldr      r0, [pc, #0x170]         ; 02240B70 70019fe5
	ldr      r3, [r4]                 ; 02240B74 003094e5
	smull    r1, r2, r0, sl           ; 02240B78 901ac2e0
	add      r0, r3, #0x278           ; 02240B7C 9e0f83e2
	str      r0, [sp, #0x14]          ; 02240B80 14008de5
	add      r2, r2, sl, lsr #31      ; 02240B84 aa2f82e0
	ldr      r1, [pc, #0x158]         ; 02240B88 58119fe5
	str      fp, [sp]                 ; 02240B8C 00b08de5
	add      r0, sp, #0x18            ; 02240B90 18008de2
	str      r0, [sp, #4]             ; 02240B94 04008de5
	lsl      r8, r2, #6               ; 02240B98 0283a0e1
	smull    r2, r0, r1, sl           ; 02240B9C 912ac0e0
	add      r0, r0, sl, lsr #31      ; 02240BA0 aa0f80e0
	mov      r1, #3                   ; 02240BA4 0310a0e3
	smull    r0, r2, r1, r0           ; 02240BA8 9100c2e0
	sub      r0, sl, r0               ; 02240BAC 00004ae0
	mov      r1, #0x50                ; 02240BB0 5010a0e3
	mul      r1, r0, r1               ; 02240BB4 900101e0
	ldr      r0, [sp, #0x14]          ; 02240BB8 14009de5
	str      r1, [sp, #0x10]          ; 02240BBC 10108de5
	add      r0, r0, #0xc00           ; 02240BC0 030b80e2
	add      r1, r1, #0x10            ; 02240BC4 101081e2
	add      r2, r8, #0x58            ; 02240BC8 582088e2
	mov      r3, r5                   ; 02240BCC 0530a0e1
	bl       CanvasDrawText           ; 02240BD0 a921f9eb
	ldr      r0, [sp, #0x14]          ; 02240BD4 14009de5
	add      r0, r0, #0xc00           ; 02240BD8 030b80e2
	bl       CanvasUpload             ; 02240BDC b021f9eb
	ldr      r0, [sp, #0xc]           ; 02240BE0 0c009de5
	ldr      r2, [r4]                 ; 02240BE4 002094e5
	ldrsb    r1, [r0, #0x3d]          ; 02240BE8 dd13d0e1
	add      r0, r2, sb               ; 02240BEC 090082e0
	add      r0, r0, #0xc00           ; 02240BF0 030b80e2
	ldrsh    r0, [r0, #0x24]          ; 02240BF4 f402d0e1
	cmp      r0, r1                   ; 02240BF8 010050e1
	blt      .loc_02240C30            ; 02240BFC 0b0000ba
	ldr      r0, [sp, #0x10]          ; 02240C00 10009de5
	add      sb, r2, #0x278           ; 02240C04 9e9f82e2
	add      r1, r0, #0x10            ; 02240C08 101080e2
	; ptr 0x0225F3A0
	ldr      r0, [pc, #0xd8]          ; 02240C0C d8009fe5
	str      fp, [sp]                 ; 02240C10 00b08de5
	str      r0, [sp, #4]             ; 02240C14 04008de5
	add      r2, r8, #0x62            ; 02240C18 622088e2
	add      r0, sb, #0xc00           ; 02240C1C 030b89e2
	mov      r3, r5                   ; 02240C20 0530a0e1
	bl       CanvasDrawText           ; 02240C24 9421f9eb
	add      r0, sb, #0xc00           ; 02240C28 030b89e2
	b        .loc_02240C88            ; 02240C2C 150000ea
.loc_02240C30:
	add      r0, sp, #0x18            ; 02240C30 18008de2
	mov      r1, r5                   ; 02240C34 0510a0e1
	mov      r2, #0x14                ; 02240C38 1420a0e3
	bl       MiCpuFill8               ; 02240C3C d11cf7eb
	ldr      r0, [sp, #8]             ; 02240C40 08009de5
	mov      r2, #8                   ; 02240C44 0820a0e3
	asr      r1, r0, #0x1f            ; 02240C48 c01fa0e1
	add      r3, sp, #0x18            ; 02240C4C 18308de2
	str      r5, [sp]                 ; 02240C50 00508de5
	bl       NumberToText             ; 02240C54 5791f9eb
	ldr      r0, [sp, #0x10]          ; 02240C58 10009de5
	add      r2, r8, #0x62            ; 02240C5C 622088e2
	add      r1, r0, #0x10            ; 02240C60 101080e2
	ldr      r0, [r4]                 ; 02240C64 000094e5
	mov      r3, r5                   ; 02240C68 0530a0e1
	add      r8, r0, #0x278           ; 02240C6C 9e8f80e2
	str      fp, [sp]                 ; 02240C70 00b08de5
	add      r0, sp, #0x18            ; 02240C74 18008de2
	str      r0, [sp, #4]             ; 02240C78 04008de5
	add      r0, r8, #0xc00           ; 02240C7C 030b88e2
	bl       CanvasDrawText           ; 02240C80 7d21f9eb
	add      r0, r8, #0xc00           ; 02240C84 030b88e2
.loc_02240C88:
	bl       CanvasUpload             ; 02240C88 8521f9eb
.loc_02240C8C:
	add      r0, sl, #1               ; 02240C8C 01008ae2
	lsl      r0, r0, #0x10            ; 02240C90 0008a0e1
	asr      sl, r0, #0x10            ; 02240C94 40a8a0e1
	cmp      sl, #6                   ; 02240C98 06005ae3
	blt      .loc_02240A2C            ; 02240C9C 62ffffba
	ldr      r0, [pc, #0x38]          ; 02240CA0 38009fe5
	ldr      r1, [r0]                 ; 02240CA4 001090e5
	ldr      r0, [r1, #0xf00]         ; 02240CA8 000f91e5
	cmp      r0, #0                   ; 02240CAC 000050e3
	subne    r0, r0, #1               ; 02240CB0 01004012
	strne    r0, [r1, #0xf00]         ; 02240CB4 000f8115
	cmp      r7, #0                   ; 02240CB8 000057e3
	beq      .loc_02240CD4            ; 02240CBC 0400000a
	mov      r4, #0x15                ; 02240CC0 1540a0e3
	mov      r0, r4                   ; 02240CC4 0400a0e1
	bl       SoundEffectStop          ; 02240CC8 832df9eb
	mov      r0, r4                   ; 02240CCC 0400a0e1
	bl       SoundEffectPlay          ; 02240CD0 3f2df9eb
.loc_02240CD4:
	mov      r0, r6                   ; 02240CD4 0600a0e1
	add      sp, sp, #0x2c            ; 02240CD8 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02240CDC f08fbde8
	.word    0x0225F900          ; 02240CE0
	.word    0x0225EFAC          ; 02240CE4
	.word    0x55555556          ; 02240CE8
	.word    0x0225F3A0          ; 02240CEC


BattleSub_02240CF0::
; Leaf function (calls nothing)
; arm at 0x02240CF0, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x14]          ; 02240CF0 14109fe5
	mov      r2, #1                   ; 02240CF4 0120a0e3
	ldr      r1, [r1]                 ; 02240CF8 001091e5
	add      r0, r1, r0, lsl #1       ; 02240CFC 800081e0
	add      r0, r0, #0xe00           ; 02240D00 0e0c80e2
	strh     r2, [r0, #0xe2]          ; 02240D04 b22ec0e1
	bx       lr                       ; 02240D08 1eff2fe1
	.word    0x0225F900          ; 02240D0C


BattleSub_02240D10::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02240D10, 0x114 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02240D10 f84f2de9
	mov      sb, #0                   ; 02240D14 0090a0e3
	ldr      r6, [pc, #0xfc]          ; 02240D18 fc609fe5
	ldr      r4, [pc, #0xfc]          ; 02240D1C fc409fe5
	mov      r7, sb                   ; 02240D20 0970a0e1
	mov      fp, #3                   ; 02240D24 03b0a0e3
	mov      r5, #0x50                ; 02240D28 5050a0e3
.loc_02240D2C:
	ldr      r0, [r6]                 ; 02240D2C 000096e5
	add      r0, r0, sb, lsl #1       ; 02240D30 890080e0
	add      r0, r0, #0xe00           ; 02240D34 0e0c80e2
	ldrsh    r1, [r0, #0xe2]          ; 02240D38 f21ed0e1
	cmp      r1, #0                   ; 02240D3C 000051e3
	beq      .loc_02240E04            ; 02240D40 2f00000a
	add      r1, r1, #1               ; 02240D44 011081e2
	strh     r1, [r0, #0xe2]          ; 02240D48 b21ec0e1
	smull    r1, r2, r4, sb           ; 02240D4C 9419c2e0
	ldr      r0, [r6]                 ; 02240D50 000096e5
	add      r2, r2, sb, lsr #31      ; 02240D54 a92f82e0
	mov      r1, #0x58                ; 02240D58 5810a0e3
	mul      r3, r2, r1               ; 02240D5C 920103e0
	add      r1, r0, sb, lsl #1       ; 02240D60 891080e0
	add      r1, r1, #0xe00           ; 02240D64 0e1c81e2
	ldrsh    r2, [r1, #0xe2]          ; 02240D68 f22ed1e1
	add      r1, r0, #0x1c8           ; 02240D6C 721f80e2
	add      r3, r3, #0x40            ; 02240D70 403083e2
	add      r0, r2, r2, lsr #31      ; 02240D74 a20f82e0
	sub      r0, r3, r0, asr #1       ; 02240D78 c00043e0
	lsl      r2, r0, #0x10            ; 02240D7C 0028a0e1
	add      r0, r1, #0xc00           ; 02240D80 030b81e2
	add      r8, sb, #0xd             ; 02240D84 0d8089e2
	mov      r1, #1                   ; 02240D88 0110a0e3
	add      r0, r0, r8, lsl #2       ; 02240D8C 080180e0
	asr      sl, r2, #0x10            ; 02240D90 42a8a0e1
	bl       UiObjSetFlag2            ; 02240D94 f226faeb
	smull    r0, r1, r4, sb           ; 02240D98 9409c1e0
	ldr      r3, [r6]                 ; 02240D9C 003096e5
	add      r1, r1, sb, lsr #31      ; 02240DA0 a91f81e0
	add      r0, r3, #0x1c8           ; 02240DA4 720f83e2
	smull    r1, r3, fp, r1           ; 02240DA8 9b11c3e0
	sub      r1, sb, r1               ; 02240DAC 011049e0
	mul      r3, r1, r5               ; 02240DB0 910503e0
	add      r1, r3, #0x30            ; 02240DB4 301083e2
	add      r0, r0, #0xc00           ; 02240DB8 030b80e2
	lsl      r1, r1, #0x10            ; 02240DBC 0118a0e1
	mov      r2, sl                   ; 02240DC0 0a20a0e1
	add      r0, r0, r8, lsl #2       ; 02240DC4 080180e0
	asr      r1, r1, #0x10            ; 02240DC8 4118a0e1
	bl       Sub_020CA8EC             ; 02240DCC c626faeb
	ldr      r0, [r6]                 ; 02240DD0 000096e5
	add      r0, r0, sb, lsl #1       ; 02240DD4 890080e0
	add      r0, r0, #0xe00           ; 02240DD8 0e0c80e2
	ldrsh    r1, [r0, #0xe2]          ; 02240DDC f21ed0e1
	cmp      r1, #0x20                ; 02240DE0 200051e3
	ble      .loc_02240E04            ; 02240DE4 060000da
	strh     r7, [r0, #0xe2]          ; 02240DE8 b27ec0e1
	ldr      r0, [r6]                 ; 02240DEC 000096e5
	mov      r1, r7                   ; 02240DF0 0710a0e1
	add      r0, r0, #0x1c8           ; 02240DF4 720f80e2
	add      r0, r0, #0xc00           ; 02240DF8 030b80e2
	add      r0, r0, r8, lsl #2       ; 02240DFC 080180e0
	bl       UiObjSetFlag2            ; 02240E00 d726faeb
.loc_02240E04:
	add      r0, sb, #1               ; 02240E04 010089e2
	lsl      r0, r0, #0x10            ; 02240E08 0008a0e1
	asr      sb, r0, #0x10            ; 02240E0C 4098a0e1
	cmp      sb, #6                   ; 02240E10 060059e3
	blt      .loc_02240D2C            ; 02240E14 c4ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02240E18 f88fbde8
	.word    0x0225F900          ; 02240E1C
	.word    0x55555556          ; 02240E20


BattleResultScreen::
; Uses multiply instructions
; Contains a loop
; arm at 0x02240E24, 0xDA0 bytes
; calls: BattleResultSetup, DigimonGetNickname, BattleCalcReward, BattleSub_02240928, BattleSub_02240D10
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02240E24 f84f2de9
	sub      sp, sp, #0x1d8           ; 02240E28 76df4de2
	; ptr 0x0225EFBC
	ldr      sb, [pc, #0xd54]         ; 02240E2C 549d9fe5
	add      r7, sp, #0xe8            ; 02240E30 e8708de2
	mov      r6, #1                   ; 02240E34 0160a0e3
	mov      r4, #0                   ; 02240E38 0040a0e3
	mov      r5, #0xf                 ; 02240E3C 0f50a0e3
.loc_02240E40:
	ldm      sb!, {r0, r1, r2, r3}    ; 02240E40 0f00b9e8
	stm      r7!, {r0, r1, r2, r3}    ; 02240E44 0f00a7e8
	subs     r5, r5, #1               ; 02240E48 015055e2
	ldr      r8, [pc, #0xd38]         ; 02240E4C 388d9fe5
	bne      .loc_02240E40            ; 02240E50 faffff1a
	ldr      r0, [r8]                 ; 02240E54 000098e5
	mov      r7, #0x4c                ; 02240E58 4c70a0e3
	add      r0, r0, #0xd00           ; 02240E5C 0d0c80e2
	ldrsh    r0, [r0, #0xc4]          ; 02240E60 f40cd0e1
	mov      sb, #3                   ; 02240E64 0390a0e3
	mov      r5, #0                   ; 02240E68 0050a0e3
	cmp      r0, #0                   ; 02240E6C 000050e3
	addeq    sp, sp, #0x1d8           ; 02240E70 76df8d02
	mov      r2, #0x40                ; 02240E74 4020a0e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02240E78 f88fbd08
	cmp      r0, #1                   ; 02240E7C 010050e3
	bne      .loc_02241778            ; 02240E80 3c02001a
	bl       BattleResultSetup        ; 02240E84 1efdffeb
	mov      r7, #0xee                ; 02240E88 ee70a0e3
	mov      r0, r7                   ; 02240E8C 0700a0e1
	bl       ImageLoad                ; 02240E90 a41cf9eb
	str      r6, [sp]                 ; 02240E94 00608de5
	str      r5, [sp, #4]             ; 02240E98 04508de5
	mov      r0, r6                   ; 02240E9C 0600a0e1
	mov      r1, r6                   ; 02240EA0 0610a0e1
	mov      r2, r7                   ; 02240EA4 0720a0e1
	mov      r3, r5                   ; 02240EA8 0530a0e1
	str      r5, [sp, #8]             ; 02240EAC 08508de5
	bl       Sub_02087A48             ; 02240EB0 e41af9eb
	mov      r0, r7                   ; 02240EB4 0700a0e1
	bl       Sub_020881FC             ; 02240EB8 cf1cf9eb
	mov      r7, #0xef                ; 02240EBC ef70a0e3
	mov      r0, r7                   ; 02240EC0 0700a0e1
	bl       ImageLoad                ; 02240EC4 971cf9eb
	str      r6, [sp]                 ; 02240EC8 00608de5
	str      r5, [sp, #4]             ; 02240ECC 04508de5
	mov      r0, r5                   ; 02240ED0 0500a0e1
	mov      r1, #2                   ; 02240ED4 0210a0e3
	mov      r2, r7                   ; 02240ED8 0720a0e1
	mov      r3, r5                   ; 02240EDC 0530a0e1
	str      r5, [sp, #8]             ; 02240EE0 08508de5
	bl       Sub_02087A48             ; 02240EE4 d71af9eb
	mov      r0, r7                   ; 02240EE8 0700a0e1
	bl       Sub_020881FC             ; 02240EEC c21cf9eb
	ldr      r0, [r8]                 ; 02240EF0 000098e5
	ldrb     r0, [r0, #0xee0]         ; 02240EF4 e00ed0e5
	cmp      r0, #0                   ; 02240EF8 000050e3
	bne      .loc_02240F74            ; 02240EFC 1c00001a
	add      r7, sp, #0x94            ; 02240F00 94708de2
	mov      r1, r5                   ; 02240F04 0510a0e1
	mov      r0, r7                   ; 02240F08 0700a0e1
	mov      r2, #0x30                ; 02240F0C 3020a0e3
	bl       MiCpuFill8               ; 02240F10 1c1cf7eb
	ldr      r0, [r8]                 ; 02240F14 000098e5
	mov      r3, #0x20                ; 02240F18 2030a0e3
	add      r0, r0, #0x228           ; 02240F1C 8a0f80e2
	mov      r2, #0x16                ; 02240F20 1620a0e3
	mov      r1, r7                   ; 02240F24 0710a0e1
	add      r0, r0, #0xc00           ; 02240F28 030b80e2
	str      r5, [sp, #0x94]          ; 02240F2C 94508de5
	str      r6, [sp, #0x98]          ; 02240F30 98608de5
	str      r5, [sp, #0x9c]          ; 02240F34 9c508de5
	str      r6, [sp, #0xa0]          ; 02240F38 a0608de5
	str      r5, [sp, #0xa4]          ; 02240F3C a4508de5
	str      sb, [sp, #0xa8]          ; 02240F40 a8908de5
	str      r5, [sp, #0xac]          ; 02240F44 ac508de5
	str      r6, [sp, #0xb0]          ; 02240F48 b0608de5
	strh     r3, [sp, #0xb4]          ; 02240F4C b43bcde1
	strh     r2, [sp, #0xb6]          ; 02240F50 b62bcde1
	strh     r5, [sp, #0xb8]          ; 02240F54 b85bcde1
	strh     r5, [sp, #0xba]          ; 02240F58 ba5bcde1
	strh     r5, [sp, #0xbc]          ; 02240F5C bc5bcde1
	bl       Thunk_02088E5C           ; 02240F60 bd1ff9eb
	ldr      r1, [r8]                 ; 02240F64 001098e5
	ldrb     r0, [r1, #0xee0]         ; 02240F68 e00ed1e5
	add      r0, r0, #1               ; 02240F6C 010080e2
	strb     r0, [r1, #0xee0]         ; 02240F70 e00ec1e5
.loc_02240F74:
	ldr      r5, [pc, #0xc10]         ; 02240F74 105c9fe5
	mov      sb, #3                   ; 02240F78 0390a0e3
	ldr      r0, [r5]                 ; 02240F7C 000095e5
	mov      r7, #0x20                ; 02240F80 2070a0e3
	ldrb     r0, [r0, #0xee1]         ; 02240F84 e10ed0e5
	mov      r8, #2                   ; 02240F88 0280a0e3
	cmp      r0, #0                   ; 02240F8C 000050e3
	bne      .loc_02241008            ; 02240F90 1c00001a
	add      sl, sp, #0x94            ; 02240F94 94a08de2
	mov      r0, sl                   ; 02240F98 0a00a0e1
	mov      r1, r4                   ; 02240F9C 0410a0e1
	mov      r2, #0x30                ; 02240FA0 3020a0e3
	bl       MiCpuFill8               ; 02240FA4 f71bf7eb
	ldr      r0, [r5]                 ; 02240FA8 000095e5
	mov      r3, #0xf                 ; 02240FAC 0f30a0e3
	add      r0, r0, #0x278           ; 02240FB0 9e0f80e2
	mov      r2, #0x18                ; 02240FB4 1820a0e3
	mov      r1, sl                   ; 02240FB8 0a10a0e1
	add      r0, r0, #0xc00           ; 02240FBC 030b80e2
	str      r6, [sp, #0x94]          ; 02240FC0 94608de5
	str      r4, [sp, #0x98]          ; 02240FC4 98408de5
	str      r4, [sp, #0x9c]          ; 02240FC8 9c408de5
	str      r6, [sp, #0xa0]          ; 02240FCC a0608de5
	str      r3, [sp, #0xa4]          ; 02240FD0 a4308de5
	str      sb, [sp, #0xa8]          ; 02240FD4 a8908de5
	str      r4, [sp, #0xac]          ; 02240FD8 ac408de5
	str      r6, [sp, #0xb0]          ; 02240FDC b0608de5
	strh     r7, [sp, #0xb4]          ; 02240FE0 b47bcde1
	strh     r2, [sp, #0xb6]          ; 02240FE4 b62bcde1
	strh     r4, [sp, #0xb8]          ; 02240FE8 b84bcde1
	strh     r4, [sp, #0xba]          ; 02240FEC ba4bcde1
	strh     r4, [sp, #0xbc]          ; 02240FF0 bc4bcde1
	bl       Thunk_02088E5C           ; 02240FF4 981ff9eb
	ldr      r1, [r5]                 ; 02240FF8 001095e5
	ldrb     r0, [r1, #0xee1]         ; 02240FFC e10ed1e5
	add      r0, r0, #1               ; 02241000 010080e2
	strb     r0, [r1, #0xee1]         ; 02241004 e10ec1e5
.loc_02241008:
	mov      r1, #0x65                ; 02241008 6510a0e3
	mov      r0, #0x10                ; 0224100C 1000a0e3
	mov      sb, #0                   ; 02241010 0090a0e3
	str      r1, [sp, #0xc4]          ; 02241014 c4108de5
	strb     r8, [sp, #0xdd]          ; 02241018 dd80cde5
	strb     r0, [sp, #0xdc]          ; 0224101C dc00cde5
	add      r7, sp, #0xe8            ; 02241020 e8708de2
	add      r6, sp, #0xc4            ; 02241024 c4608de2
	mov      r4, sb                   ; 02241028 0940a0e1
	mov      fp, #6                   ; 0224102C 06b0a0e3
.loc_02241030:
	smulbb   sl, sb, fp               ; 02241030 890b6ae1
	add      r3, r7, sl, lsl #2       ; 02241034 0a3187e0
	ldr      r1, [r3, #0x10]          ; 02241038 101093e5
	mov      r0, r6                   ; 0224103C 0600a0e1
	str      r1, [sp]                 ; 02241040 00108de5
	ldr      r2, [r3, #0x14]          ; 02241044 142093e5
	mov      r1, #0x10                ; 02241048 1010a0e3
	str      r2, [sp, #4]             ; 0224104C 04208de5
	ldr      r3, [r3, #0xc]           ; 02241050 0c3093e5
	mov      r2, r8                   ; 02241054 0820a0e1
	bl       Sub_020CA7AC             ; 02241058 d325faeb
	stm      sp, {r4, r6}             ; 0224105C 50008de8
	add      r3, r7, sl, lsl #2       ; 02241060 0a3187e0
	ldr      r0, [r5]                 ; 02241064 000095e5
	ldr      r2, [r3]                 ; 02241068 002093e5
	ldr      r1, [r3, #8]             ; 0224106C 081093e5
	add      r0, r0, #0x1c8           ; 02241070 720f80e2
	ldr      r3, [r3, #4]             ; 02241074 043093e5
	add      r0, r0, #0xc00           ; 02241078 030b80e2
	add      r0, r0, sb, lsl #2       ; 0224107C 090180e0
	and      r3, r3, #0xff            ; 02241080 ff3003e2
	bl       Sub_020CA7D4             ; 02241084 d225faeb
	add      r0, sb, #1               ; 02241088 010089e2
	lsl      r0, r0, #0x10            ; 0224108C 0008a0e1
	asr      sb, r0, #0x10            ; 02241090 4098a0e1
	cmp      sb, #0xa                 ; 02241094 0a0059e3
	blt      .loc_02241030            ; 02241098 e4ffffba
	ldr      r5, [pc, #0xaec]         ; 0224109C ec5a9fe5
	ldr      r6, [pc, #0xae4]         ; 022410A0 e46a9fe5
	add      sb, sp, #0xc4            ; 022410A4 c4908de2
	mov      r8, #1                   ; 022410A8 0180a0e3
	mov      sl, #0                   ; 022410AC 00a0a0e3
	mov      fp, #0x50                ; 022410B0 50b0a0e3
.loc_022410B4:
	smull    r0, r1, r5, r4           ; 022410B4 9504c1e0
	add      r1, r1, r4, lsr #31      ; 022410B8 a41f81e0
	mov      r0, #3                   ; 022410BC 0300a0e3
	smull    r1, r2, r0, r1           ; 022410C0 9011c2e0
	sub      r1, r4, r1               ; 022410C4 011044e0
	mul      r0, r1, fp               ; 022410C8 910b00e0
	add      r0, r0, #8               ; 022410CC 080080e2
	str      r0, [sp]                 ; 022410D0 00008de5
	smull    r0, r1, r5, r4           ; 022410D4 9504c1e0
	add      r1, r1, r4, lsr #31      ; 022410D8 a41f81e0
	lsl      r0, r1, #6               ; 022410DC 0103a0e1
	add      r0, r0, #0x48            ; 022410E0 480080e2
	str      r0, [sp, #4]             ; 022410E4 04008de5
	mov      r0, sb                   ; 022410E8 0900a0e1
	mov      r1, r8                   ; 022410EC 0810a0e1
	mov      r2, #2                   ; 022410F0 0220a0e3
	mov      r3, sl                   ; 022410F4 0a30a0e1
	bl       Sub_020CA7AC             ; 022410F8 ab25faeb
	str      sl, [sp]                 ; 022410FC 00a08de5
	str      sb, [sp, #4]             ; 02241100 04908de5
	ldr      r0, [r6]                 ; 02241104 000096e5
	add      r7, r4, #0xd             ; 02241108 0d7084e2
	add      r0, r0, #0x1c8           ; 0224110C 720f80e2
	add      r0, r0, #0xc00           ; 02241110 030b80e2
	ldr      r1, [pc, #0xa78]         ; 02241114 781a9fe5
	add      r0, r0, r7, lsl #2       ; 02241118 070180e0
	mov      r2, r8                   ; 0224111C 0820a0e1
	mov      r3, #0xe                 ; 02241120 0e30a0e3
	bl       Sub_020CA7D4             ; 02241124 aa25faeb
	ldr      r0, [r6]                 ; 02241128 000096e5
	mov      r1, sl                   ; 0224112C 0a10a0e1
	add      r0, r0, #0x1c8           ; 02241130 720f80e2
	add      r0, r0, #0xc00           ; 02241134 030b80e2
	add      r0, r0, r7, lsl #2       ; 02241138 070180e0
	bl       UiObjSetFlag2            ; 0224113C 0826faeb
	add      r0, r4, #1               ; 02241140 010084e2
	lsl      r0, r0, #0x10            ; 02241144 0008a0e1
	asr      r4, r0, #0x10            ; 02241148 4048a0e1
	cmp      r4, #6                   ; 0224114C 060054e3
	blt      .loc_022410B4            ; 02241150 d7ffffba
	ldr      r6, [pc, #0xa30]         ; 02241154 306a9fe5
	ldr      r5, [pc, #0xa30]         ; 02241158 305a9fe5
	add      r8, sp, #0xc4            ; 0224115C c4808de2
	mov      fp, #0                   ; 02241160 00b0a0e3
	mov      r7, #1                   ; 02241164 0170a0e3
	mvn      r4, #0                   ; 02241168 0040e0e3
.loc_0224116C:
	mov      r0, #0x4c                ; 0224116C 4c00a0e3
	mul      sb, sl, r0               ; 02241170 9a0009e0
	ldr      r1, [r6]                 ; 02241174 001096e5
	add      r0, r1, sb               ; 02241178 090081e0
	add      r0, r0, #0xc00           ; 0224117C 030b80e2
	ldrsh    r0, [r0, #4]             ; 02241180 f400d0e1
	cmp      r0, #0                   ; 02241184 000050e3
	add      r0, r1, #0x1c8           ; 02241188 720f81e2
	add      r1, r0, #0xc00           ; 0224118C 031b80e2
	add      r0, sl, #4               ; 02241190 04008ae2
	add      r0, r1, r0, lsl #2       ; 02241194 000181e0
	blt      .loc_0224132C            ; 02241198 630000ba
	mov      r1, #1                   ; 0224119C 0110a0e3
	bl       UiObjSetFlag2            ; 022411A0 ef25faeb
	cmp      sl, #3                   ; 022411A4 03005ae3
	bge      .loc_02241270            ; 022411A8 300000aa
	ldr      r0, [r6]                 ; 022411AC 000096e5
	add      r0, r0, sb               ; 022411B0 090080e0
	ldr      r0, [r0, #0xc44]         ; 022411B4 440c90e5
	cmp      r0, #0                   ; 022411B8 000050e3
	smull    r0, r1, r5, sl           ; 022411BC 950ac1e0
	mov      r0, #3                   ; 022411C0 0300a0e3
	add      r1, r1, sl, lsr #31      ; 022411C4 aa1f81e0
	smull    r1, r2, r0, r1           ; 022411C8 9011c2e0
	mov      r0, #0x50                ; 022411CC 5000a0e3
	sub      r1, sl, r1               ; 022411D0 01104ae0
	mov      r2, #2                   ; 022411D4 0220a0e3
	bne      .loc_0224120C            ; 022411D8 0b00001a
	mul      r0, r1, r0               ; 022411DC 910000e0
	add      r0, r0, #0x30            ; 022411E0 300080e2
	str      r0, [sp]                 ; 022411E4 00008de5
	smull    r0, r1, r5, sl           ; 022411E8 950ac1e0
	add      r1, r1, sl, lsr #31      ; 022411EC aa1f81e0
	lsl      r0, r1, #6               ; 022411F0 0103a0e1
	add      r0, r0, #0x48            ; 022411F4 480080e2
	str      r0, [sp, #4]             ; 022411F8 04008de5
	mov      r0, r8                   ; 022411FC 0800a0e1
	mov      r1, #0xc                 ; 02241200 0c10a0e3
	mov      r3, #8                   ; 02241204 0830a0e3
	b        .loc_02241238            ; 02241208 0a0000ea
.loc_0224120C:
	mul      r0, r1, r0               ; 0224120C 910000e0
	add      r0, r0, #0x30            ; 02241210 300080e2
	str      r0, [sp]                 ; 02241214 00008de5
	smull    r0, r1, r5, sl           ; 02241218 950ac1e0
	add      r1, r1, sl, lsr #31      ; 0224121C aa1f81e0
	lsl      r0, r1, #6               ; 02241220 0103a0e1
	add      r0, r0, #0x48            ; 02241224 480080e2
	str      r0, [sp, #4]             ; 02241228 04008de5
	mov      r0, r8                   ; 0224122C 0800a0e1
	mov      r1, #0xc                 ; 02241230 0c10a0e3
	mov      r3, #6                   ; 02241234 0630a0e3
.loc_02241238:
	bl       Sub_020CA7AC             ; 02241238 5b25faeb
	ldr      r2, [r6]                 ; 0224123C 002096e5
	add      r1, sl, #0xa             ; 02241240 0a108ae2
	add      r0, r2, #0x1c8           ; 02241244 720f82e2
	add      r0, r0, #0xc00           ; 02241248 030b80e2
	str      fp, [sp]                 ; 0224124C 00b08de5
	add      r0, r0, r1, lsl #2       ; 02241250 010180e0
	add      r1, r2, sb               ; 02241254 091082e0
	str      r8, [sp, #4]             ; 02241258 04808de5
	add      r1, r1, #0xc00           ; 0224125C 031b81e2
	ldrsh    r1, [r1, #6]             ; 02241260 f610d1e1
	mov      r2, #1                   ; 02241264 0120a0e3
	and      r3, sl, #0xff            ; 02241268 ff300ae2
	bl       Sub_020CA7D4             ; 0224126C 5825faeb
.loc_02241270:
	ldr      r0, [r6]                 ; 02241270 000096e5
	add      r0, r0, sl, lsl #2       ; 02241274 0a0180e0
	ldr      r0, [r0, #0xec8]         ; 02241278 c80e90e5
	cmp      r0, r4                   ; 0224127C 040050e1
	bne      .loc_02241334            ; 02241280 2b00001a
	mov      r0, #0                   ; 02241284 0000a0e3
	str      r0, [sp, #0x74]          ; 02241288 74008de5
	mov      r0, #2                   ; 0224128C 0200a0e3
	str      r0, [sp, #0x78]          ; 02241290 78008de5
	mov      r0, #4                   ; 02241294 0400a0e3
	str      r0, [sp, #0x7c]          ; 02241298 7c008de5
	mov      r0, #0xa                 ; 0224129C 0a00a0e3
	str      r0, [sp, #0x88]          ; 022412A0 88008de5
	mov      r0, #3                   ; 022412A4 0300a0e3
	str      r0, [sp, #0x90]          ; 022412A8 90008de5
	smull    r0, r1, r5, sl           ; 022412AC 950ac1e0
	add      r1, r1, sl, lsr #31      ; 022412B0 aa1f81e0
	mov      r0, #3                   ; 022412B4 0300a0e3
	smull    r1, r2, r0, r1           ; 022412B8 9011c2e0
	sub      r1, sl, r1               ; 022412BC 01104ae0
	mov      r0, #0x50                ; 022412C0 5000a0e3
	mul      r0, r1, r0               ; 022412C4 910000e0
	add      r0, r0, #0x10            ; 022412C8 100080e2
	str      r0, [sp, #0x80]          ; 022412CC 80008de5
	smull    r0, r1, r5, sl           ; 022412D0 950ac1e0
	add      r1, r1, sl, lsr #31      ; 022412D4 aa1f81e0
	lsl      r0, r1, #6               ; 022412D8 0103a0e1
	add      r0, r0, #0x48            ; 022412DC 480080e2
	str      r0, [sp, #0x84]          ; 022412E0 84008de5
	add      r0, sp, #0x70            ; 022412E4 70008de2
	str      r7, [sp, #0x70]          ; 022412E8 70708de5
	str      r7, [sp, #0x8c]          ; 022412EC 8c708de5
	bl       Sub_0208D780             ; 022412F0 2231f9eb
	ldr      r1, [r6]                 ; 022412F4 001096e5
	add      r1, r1, sl, lsl #2       ; 022412F8 0a1181e0
	str      r0, [r1, #0xec8]         ; 022412FC c80e81e5
	ldr      r0, [r6]                 ; 02241300 000096e5
	add      r1, r0, sb               ; 02241304 091080e0
	ldr      r0, [r1, #0xbfc]         ; 02241308 fc0b91e5
	ldr      r1, [r1, #0xc00]         ; 0224130C 001c91e5
	bl       DigimonGetNickname       ; 02241310 51f7ffeb
	mov      r1, r0                   ; 02241314 0010a0e1
	ldr      r0, [r6]                 ; 02241318 000096e5
	add      r0, r0, sl, lsl #2       ; 0224131C 0a0180e0
	ldr      r0, [r0, #0xec8]         ; 02241320 c80e90e5
	bl       Sub_0208D950             ; 02241324 8931f9eb
	b        .loc_02241334            ; 02241328 010000ea
.loc_0224132C:
	mov      r1, #0                   ; 0224132C 0010a0e3
	bl       UiObjSetFlag2            ; 02241330 8b25faeb
.loc_02241334:
	add      r0, sl, #1               ; 02241334 01008ae2
	lsl      r0, r0, #0x10            ; 02241338 0008a0e1
	asr      sl, r0, #0x10            ; 0224133C 40a8a0e1
	cmp      sl, #6                   ; 02241340 06005ae3
	blt      .loc_0224116C            ; 02241344 88ffffba
	add      r8, sp, #0x5c            ; 02241348 5c808de2
	mov      sb, #0                   ; 0224134C 0090a0e3
	mov      r0, r8                   ; 02241350 0800a0e1
	mov      r1, sb                   ; 02241354 0910a0e1
	mov      r2, #0x14                ; 02241358 1420a0e3
	bl       MiCpuFill8               ; 0224135C 091bf7eb
	mov      r0, sb                   ; 02241360 0900a0e1
	bl       BattleCalcReward         ; 02241364 aafbffeb
	mov      r5, #8                   ; 02241368 0850a0e3
	mov      r7, #0x18                ; 0224136C 1870a0e3
	mov      r2, r5                   ; 02241370 0520a0e1
	mov      r1, #0                   ; 02241374 0010a0e3
	mov      r3, r8                   ; 02241378 0830a0e1
	str      r7, [sp]                 ; 0224137C 00708de5
	bl       NumberToText             ; 02241380 8c8ff9eb
	ldr      r4, [pc, #0x800]         ; 02241384 00489fe5
	mov      fp, #0x68                ; 02241388 68b0a0e3
	ldr      r0, [r4]                 ; 0224138C 000094e5
	sub      r6, r5, #9               ; 02241390 096045e2
	add      sl, r0, #0x228           ; 02241394 8aaf80e2
	add      r0, sl, #0xc00           ; 02241398 030b8ae2
	mov      r1, fp                   ; 0224139C 0b10a0e1
	mov      r2, #0x20                ; 022413A0 2020a0e3
	mov      r3, sb                   ; 022413A4 0930a0e1
	stm      sp, {r6, r8}             ; 022413A8 40018de8
	bl       CanvasDrawText           ; 022413AC b21ff9eb
	add      r0, sl, #0xc00           ; 022413B0 030b8ae2
	bl       CanvasUpload             ; 022413B4 ba1ff9eb
	mov      r0, #1                   ; 022413B8 0100a0e3
	bl       BattleCalcReward         ; 022413BC 94fbffeb
	mov      sl, r0                   ; 022413C0 00a0a0e1
	mov      r2, #0x14                ; 022413C4 1420a0e3
	mov      r0, r8                   ; 022413C8 0800a0e1
	mov      r1, sb                   ; 022413CC 0910a0e1
	bl       MiCpuFill8               ; 022413D0 ec1af7eb
	str      r7, [sp]                 ; 022413D4 00708de5
	mov      r2, r5                   ; 022413D8 0520a0e1
	mov      r0, sl                   ; 022413DC 0a00a0e1
	mov      r1, #0                   ; 022413E0 0010a0e3
	mov      r3, r8                   ; 022413E4 0830a0e1
	bl       NumberToText             ; 022413E8 728ff9eb
	ldr      r0, [r4]                 ; 022413EC 000094e5
	mov      r1, fp                   ; 022413F0 0b10a0e1
	add      r5, r0, #0x228           ; 022413F4 8a5f80e2
	mov      r2, #0x40                ; 022413F8 4020a0e3
	add      r0, r5, #0xc00           ; 022413FC 030b85e2
	mov      r3, sb                   ; 02241400 0930a0e1
	stm      sp, {r6, r8}             ; 02241404 40018de8
	bl       CanvasDrawText           ; 02241408 9b1ff9eb
	add      r0, r5, #0xc00           ; 0224140C 030b85e2
	bl       CanvasUpload             ; 02241410 a31ff9eb
	mov      r0, sl                   ; 02241414 0a00a0e1
	bl       BitsAdd                  ; 02241418 07b1f9eb
	ldr      r0, [pc, #0x774]         ; 0224141C 74079fe5
	add      r5, sp, #0xc4            ; 02241420 c4508de2
	sub      fp, r0, #1               ; 02241424 01b040e2
	ldr      r0, [pc, #0x76c]         ; 02241428 6c079fe5
	sub      r0, r0, #0xfc            ; 0224142C fc0040e2
	str      r0, [sp, #0xc]           ; 02241430 0c008de5
	ldr      r0, [pc, #0x764]         ; 02241434 64079fe5
	add      r0, r0, #0xfe            ; 02241438 fe0080e2
	str      r0, [sp, #0x10]          ; 0224143C 10008de5
.loc_02241440:
	ldr      r0, [r4]                 ; 02241440 000094e5
	add      r0, r0, sb, lsl #1       ; 02241444 890080e0
	add      r0, r0, #0xe00           ; 02241448 0e0c80e2
	ldrsh    r0, [r0, #0xf6]          ; 0224144C f60fd0e1
	cmp      r0, #0                   ; 02241450 000050e3
	blt      .loc_022416F0            ; 02241454 a50000ba
	ldr      r1, [sp, #0xc]           ; 02241458 0c109de5
	cmp      r0, r1                   ; 0224145C 010050e1
	blt      .loc_022414A4            ; 02241460 0f0000ba
	ldr      r1, [pc, #0x730]         ; 02241464 30179fe5
	cmp      r0, r1                   ; 02241468 010050e1
	bgt      .loc_022414A4            ; 0224146C 0c0000ca
	bl       Sub_0210CE1C             ; 02241470 692efbeb
	cmp      r0, #1                   ; 02241474 010050e3
	ldr      r0, [r4]                 ; 02241478 000094e5
	bne      .loc_02241490            ; 0224147C 0300001a
	add      r0, r0, sb, lsl #1       ; 02241480 890080e0
	add      r0, r0, #0xe00           ; 02241484 0e0c80e2
	ldrsh    r0, [r0, #0xf6]          ; 02241488 f60fd0e1
	b        .loc_022414A4            ; 0224148C 040000ea
.loc_02241490:
	add      sl, r0, #0x228           ; 02241490 8aaf80e2
	lsl      r7, sb, #4               ; 02241494 0972a0e1
	str      r6, [sp]                 ; 02241498 00608de5
	; ptr 0x0225F3B0
	ldr      r0, [pc, #0x700]         ; 0224149C 00079fe5
	b        .loc_022414C0            ; 022414A0 060000ea
.loc_022414A4:
	bl       ItemGetRecord            ; 022414A4 0eadf9eb
	ldrsh    r0, [r0, #4]             ; 022414A8 f400d0e1
	bl       MsgGetStringBank7        ; 022414AC f013fbeb
	ldr      r1, [r4]                 ; 022414B0 001094e5
	lsl      r7, sb, #4               ; 022414B4 0972a0e1
	add      sl, r1, #0x228           ; 022414B8 8aaf81e2
	str      r6, [sp]                 ; 022414BC 00608de5
.loc_022414C0:
	add      r8, r7, #0x60            ; 022414C0 608087e2
	str      r0, [sp, #4]             ; 022414C4 04008de5
	add      r0, sl, #0xc00           ; 022414C8 030b8ae2
	mov      r1, #0x50                ; 022414CC 5010a0e3
	mov      r2, r8                   ; 022414D0 0820a0e1
	mov      r3, #0                   ; 022414D4 0030a0e3
	bl       CanvasDrawText           ; 022414D8 671ff9eb
	add      r0, sl, #0xc00           ; 022414DC 030b8ae2
	bl       CanvasUpload             ; 022414E0 6f1ff9eb
	ldr      r0, [r4]                 ; 022414E4 000094e5
	add      r0, r0, sb, lsl #1       ; 022414E8 890080e0
	add      r0, r0, #0xe00           ; 022414EC 0e0c80e2
	ldrsh    r0, [r0, #0xf6]          ; 022414F0 f60fd0e1
	cmp      r0, #0                   ; 022414F4 000050e3
	blt      .loc_0224154C            ; 022414F8 130000ba
	cmp      r0, #0x17                ; 022414FC 170050e3
	bgt      .loc_0224154C            ; 02241500 110000ca
	mov      r0, #0x40                ; 02241504 4000a0e3
	stm      sp, {r0, r8}             ; 02241508 01018de8
	mov      r0, r5                   ; 0224150C 0500a0e1
	mov      r1, #0x20                ; 02241510 2010a0e3
	mov      r2, #2                   ; 02241514 0220a0e3
	mov      r3, #0xb                 ; 02241518 0b30a0e3
.loc_0224151C:
	bl       Sub_020CA7AC             ; 0224151C a224faeb
	mov      r0, #0                   ; 02241520 0000a0e3
	stm      sp, {r0, r5}             ; 02241524 21008de8
	ldr      r0, [r4]                 ; 02241528 000094e5
	add      r1, sb, #0x13            ; 0224152C 131089e2
	add      r0, r0, #0x1c8           ; 02241530 720f80e2
	add      r0, r0, #0xc00           ; 02241534 030b80e2
	add      r0, r0, r1, lsl #2       ; 02241538 010180e0
	mov      r1, fp                   ; 0224153C 0b10a0e1
	mov      r2, #0                   ; 02241540 0020a0e3
	mov      r3, #9                   ; 02241544 0930a0e3
	b        .loc_022416D4            ; 02241548 610000ea
.loc_0224154C:
	cmp      r0, #0x18                ; 0224154C 180050e3
	blt      .loc_02241580            ; 02241550 0a0000ba
	cmp      r0, #0xe1                ; 02241554 e10050e3
	bgt      .loc_02241580            ; 02241558 080000ca
	bl       ItemGetRecord            ; 0224155C e0acf9eb
	mov      r1, #0x40                ; 02241560 4010a0e3
	stm      sp, {r1, r8}             ; 02241564 02018de8
	ldr      r1, [r0, #0xc]           ; 02241568 0c1090e5
	mov      r0, r5                   ; 0224156C 0500a0e1
	ldrh     r3, [r1]                 ; 02241570 b030d1e1
	mov      r1, #0x20                ; 02241574 2010a0e3
	mov      r2, #2                   ; 02241578 0220a0e3
	b        .loc_0224151C            ; 0224157C e6ffffea
.loc_02241580:
	cmp      r0, #0xe2                ; 02241580 e20050e3
	blt      .loc_022415B0            ; 02241584 090000ba
	ldr      r1, [pc, #0x610]         ; 02241588 10169fe5
	cmp      r0, r1                   ; 0224158C 010050e1
	bgt      .loc_022415B0            ; 02241590 060000ca
	mov      r0, #0x40                ; 02241594 4000a0e3
	stm      sp, {r0, r8}             ; 02241598 01018de8
	mov      r0, r5                   ; 0224159C 0500a0e1
	mov      r1, #0x20                ; 022415A0 2010a0e3
	mov      r2, #2                   ; 022415A4 0220a0e3
	mov      r3, #0                   ; 022415A8 0030a0e3
	b        .loc_022416A8            ; 022415AC 3d0000ea
.loc_022415B0:
	ldr      r1, [sp, #0x10]          ; 022415B0 10109de5
	cmp      r0, r1                   ; 022415B4 010050e1
	blt      .loc_02241690            ; 022415B8 340000ba
	ldr      r1, [pc, #0x5d8]         ; 022415BC d8159fe5
	cmp      r0, r1                   ; 022415C0 010050e1
	bgt      .loc_02241690            ; 022415C4 310000ca
	bl       Sub_0210CE1C             ; 022415C8 132efbeb
	cmp      r0, #1                   ; 022415CC 010050e3
	bne      .loc_02241670            ; 022415D0 2600001a
	ldr      r0, [r4]                 ; 022415D4 000094e5
	add      r0, r0, sb, lsl #1       ; 022415D8 890080e0
	add      r0, r0, #0xe00           ; 022415DC 0e0c80e2
	ldrsh    r0, [r0, #0xf6]          ; 022415E0 f60fd0e1
	bl       Sub_0210CF30             ; 022415E4 512efbeb
	cmp      r0, #0                   ; 022415E8 000050e3
	bge      .loc_0224163C            ; 022415EC 120000aa
	add      r1, r7, #0x70            ; 022415F0 701087e2
	mov      r0, #0x3f                ; 022415F4 3f00a0e3
	stm      sp, {r0, r1}             ; 022415F8 03008de8
	mov      r0, r5                   ; 022415FC 0500a0e1
	mov      r1, #0x20                ; 02241600 2010a0e3
	mov      r2, #2                   ; 02241604 0220a0e3
	mov      r3, #9                   ; 02241608 0930a0e3
.loc_0224160C:
	bl       Sub_020CA7AC             ; 0224160C 6624faeb
	mov      r0, #0                   ; 02241610 0000a0e3
	stm      sp, {r0, r5}             ; 02241614 21008de8
	ldr      r0, [r4]                 ; 02241618 000094e5
	add      r1, sb, #0x13            ; 0224161C 131089e2
	add      r0, r0, #0x1c8           ; 02241620 720f80e2
	add      r0, r0, #0xc00           ; 02241624 030b80e2
	add      r0, r0, r1, lsl #2       ; 02241628 010180e0
	mov      r1, #0x37                ; 0224162C 3710a0e3
	mov      r2, #0                   ; 02241630 0020a0e3
	mov      r3, #0xb                 ; 02241634 0b30a0e3
	b        .loc_022416D4            ; 02241638 250000ea
.loc_0224163C:
	ldr      r0, [r4]                 ; 0224163C 000094e5
	add      r0, r0, sb, lsl #1       ; 02241640 890080e0
	add      r0, r0, #0xe00           ; 02241644 0e0c80e2
	ldrsh    r0, [r0, #0xf6]          ; 02241648 f60fd0e1
	bl       Sub_0210CF30             ; 0224164C 372efbeb
	mov      r3, r0                   ; 02241650 0030a0e1
	add      r2, r7, #0x70            ; 02241654 702087e2
	mov      r1, #0x3f                ; 02241658 3f10a0e3
	stm      sp, {r1, r2}             ; 0224165C 06008de8
	mov      r0, r5                   ; 02241660 0500a0e1
	mov      r1, #0x20                ; 02241664 2010a0e3
	mov      r2, #2                   ; 02241668 0220a0e3
	b        .loc_0224160C            ; 0224166C e6ffffea
.loc_02241670:
	add      r1, r7, #0x70            ; 02241670 701087e2
	mov      r0, #0x3f                ; 02241674 3f00a0e3
	stm      sp, {r0, r1}             ; 02241678 03008de8
	mov      r0, r5                   ; 0224167C 0500a0e1
	mov      r1, #0x20                ; 02241680 2010a0e3
	mov      r2, #2                   ; 02241684 0220a0e3
	mov      r3, #0x24                ; 02241688 2430a0e3
	b        .loc_0224160C            ; 0224168C deffffea
.loc_02241690:
	mov      r0, #0x40                ; 02241690 4000a0e3
	stm      sp, {r0, r8}             ; 02241694 01018de8
	mov      r0, r5                   ; 02241698 0500a0e1
	mov      r1, #0x20                ; 0224169C 2010a0e3
	mov      r2, #2                   ; 022416A0 0220a0e3
	mov      r3, #6                   ; 022416A4 0630a0e3
.loc_022416A8:
	bl       Sub_020CA7AC             ; 022416A8 3f24faeb
	mov      r0, #0                   ; 022416AC 0000a0e3
	stm      sp, {r0, r5}             ; 022416B0 21008de8
	ldr      r0, [r4]                 ; 022416B4 000094e5
	add      r1, sb, #0x13            ; 022416B8 131089e2
	add      r0, r0, #0x1c8           ; 022416BC 720f80e2
	add      r0, r0, #0xc00           ; 022416C0 030b80e2
	add      r0, r0, r1, lsl #2       ; 022416C4 010180e0
	ldr      r1, [pc, #0x4c8]         ; 022416C8 c8149fe5
	mov      r2, #0                   ; 022416CC 0020a0e3
	mov      r3, #0xa                 ; 022416D0 0a30a0e3
.loc_022416D4:
	bl       Sub_020CA7D4             ; 022416D4 3e24faeb
	ldr      r0, [r4]                 ; 022416D8 000094e5
	mov      r1, #1                   ; 022416DC 0110a0e3
	add      r0, r0, sb, lsl #1       ; 022416E0 890080e0
	add      r0, r0, #0xe00           ; 022416E4 0e0c80e2
	ldrsh    r0, [r0, #0xf6]          ; 022416E8 f60fd0e1
	bl       InventoryAddItem         ; 022416EC 4daff9eb
.loc_022416F0:
	add      r0, sb, #1               ; 022416F0 010089e2
	lsl      r0, r0, #0x10            ; 022416F4 0008a0e1
	asr      sb, r0, #0x10            ; 022416F8 4098a0e1
	cmp      sb, #5                   ; 022416FC 050059e3
	blt      .loc_02241440            ; 02241700 4effffba
	mov      r5, #0                   ; 02241704 0050a0e3
	ldr      r4, [pc, #0x47c]         ; 02241708 7c449fe5
	ldr      r7, [pc, #0x494]         ; 0224170C 94749fe5
	mov      r6, #1                   ; 02241710 0160a0e3
	mov      r8, r5                   ; 02241714 0580a0e1
.loc_02241718:
	ldrsh    r0, [r7, #0x28]          ; 02241718 f802d7e1
	cmp      r0, #0                   ; 0224171C 000050e3
	blt      .loc_02241738            ; 02241720 040000ba
	ldrsb    r1, [r7, #0x6e]          ; 02241724 de16d7e1
	cmp      r1, #0x10                ; 02241728 100051e3
	bge      .loc_02241738            ; 0224172C 010000aa
	mov      r1, r6                   ; 02241730 0610a0e1
	bl       Sub_020AE6E0             ; 02241734 e9b3f9eb
.loc_02241738:
	add      r0, r8, #1               ; 02241738 010088e2
	lsl      r0, r0, #0x10            ; 0224173C 0008a0e1
	asr      r8, r0, #0x10            ; 02241740 4088a0e1
	cmp      r8, #5                   ; 02241744 050058e3
	add      r7, r7, #0x114           ; 02241748 457f87e2
	blt      .loc_02241718            ; 0224174C f1ffffba
	bl       BattleSub_02240928       ; 02241750 74fcffeb
	ldr      r0, [r4]                 ; 02241754 000094e5
	add      r0, r0, #0xe00           ; 02241758 0e0c80e2
	strh     r5, [r0, #0xee]          ; 0224175C be5ec0e1
	ldr      r0, [r4]                 ; 02241760 000094e5
.loc_02241764:
	add      r0, r0, #0xd00           ; 02241764 0d0c80e2
	ldrsh    r1, [r0, #0xc4]          ; 02241768 f41cd0e1
	add      r1, r1, #1               ; 0224176C 011081e2
	strh     r1, [r0, #0xc4]          ; 02241770 b41cc0e1
	b        .loc_02241B7C            ; 02241774 000100ea
.loc_02241778:
	cmp      r0, #2                   ; 02241778 020050e3
	bne      .loc_02241830            ; 0224177C 2b00001a
	bl       BattleSub_02240928       ; 02241780 68fcffeb
	cmp      r0, #0                   ; 02241784 000050e3
	bne      .loc_02241B7C            ; 02241788 fb00001a
	; ptr 0x0225EFAC
	ldr      r0, [pc, #0x418]         ; 0224178C 18049fe5
	mov      r1, #1                   ; 02241790 0110a0e3
	bl       Sub_020CA4BC             ; 02241794 4823faeb
	cmp      r0, #0                   ; 02241798 000050e3
	addeq    r0, r5, #1               ; 0224179C 01008502
	lsleq    r0, r0, #0x10            ; 022417A0 0008a001
	asreq    r5, r0, #0x10            ; 022417A4 4058a001
	beq      .loc_022417C0            ; 022417A8 0400000a
	bl       PadGetPressed            ; 022417AC 03e3f8eb
	tst      r0, #1                   ; 022417B0 010010e3
	addne    r0, r5, #1               ; 022417B4 01008512
	lslne    r0, r0, #0x10            ; 022417B8 0008a011
	asrne    r5, r0, #0x10            ; 022417BC 4058a011
.loc_022417C0:
	cmp      r5, #0                   ; 022417C0 000055e3
	beq      .loc_02241B7C            ; 022417C4 ec00000a
	mov      r0, #1                   ; 022417C8 0100a0e3
	bl       SoundEffectPlay          ; 022417CC 802af9eb
	ldr      r2, [r8]                 ; 022417D0 002098e5
	add      r0, r2, #0xe00           ; 022417D4 0e0c82e2
	ldrsh    r1, [r0, #0xee]          ; 022417D8 fe1ed0e1
	cmp      r1, #6                   ; 022417DC 060051e3
	bge      .loc_0224182C            ; 022417E0 110000aa
.loc_022417E4:
	ldr      r0, [r8]                 ; 022417E4 000098e5
	smlabb   r0, r1, r7, r0           ; 022417E8 810700e1
	add      r0, r0, #0xc00           ; 022417EC 030b80e2
	ldrsh    r1, [r0, #0x20]          ; 022417F0 f012d0e1
	ldrsh    r0, [r0, #0x22]          ; 022417F4 f202d0e1
	cmp      r1, r0                   ; 022417F8 000051e1
	addne    r0, r2, #0xd00           ; 022417FC 0d0c8212
	strhne   sb, [r0, #0xc4]          ; 02241800 b49cc011
	bne      .loc_0224182C            ; 02241804 0800001a
	add      r0, r2, #0xe00           ; 02241808 0e0c82e2
	ldrsh    r1, [r0, #0xee]          ; 0224180C fe1ed0e1
	add      r1, r1, #1               ; 02241810 011081e2
	strh     r1, [r0, #0xee]          ; 02241814 be1ec0e1
	ldr      r2, [r8]                 ; 02241818 002098e5
	add      r0, r2, #0xe00           ; 0224181C 0e0c82e2
	ldrsh    r1, [r0, #0xee]          ; 02241820 fe1ed0e1
	cmp      r1, #6                   ; 02241824 060051e3
	blt      .loc_022417E4            ; 02241828 edffffba
.loc_0224182C:
	b        .loc_02241B68            ; 0224182C cd0000ea
.loc_02241830:
	cmp      r0, #3                   ; 02241830 030050e3
	bne      .loc_02241AA8            ; 02241834 9b00001a
	mov      r4, #6                   ; 02241838 0640a0e3
	mov      sb, #5                   ; 0224183C 0590a0e3
	mov      r3, #4                   ; 02241840 0430a0e3
	add      r1, sp, #0x48            ; 02241844 48108de2
	add      r0, r4, #0x1fc           ; 02241848 7f0f84e2
	str      r5, [sp, #0x48]          ; 0224184C 48508de5
	str      r5, [sp, #0x4c]          ; 02241850 4c508de5
	strh     sb, [sp, #0x50]          ; 02241854 b095cde1
	strh     r4, [sp, #0x52]          ; 02241858 b245cde1
	strh     r5, [sp, #0x54]          ; 0224185C b455cde1
	strh     r3, [sp, #0x56]          ; 02241860 b635cde1
	strh     r2, [sp, #0x58]          ; 02241864 b825cde1
	bl       Sub_020B1A60             ; 02241868 7cc0f9eb
	ldr      r1, [r8]                 ; 0224186C 001098e5
	add      r4, sp, #0x14            ; 02241870 14408de2
	add      r0, r1, #0xe00           ; 02241874 0e0c81e2
	ldrsh    r2, [r0, #0xee]          ; 02241878 fe2ed0e1
	smlabb   r2, r2, r7, r1           ; 0224187C 821702e1
	add      r2, r2, #0x3fc           ; 02241880 ff2f82e2
	add      r2, r2, #0x800           ; 02241884 022b82e2
	ldm      r2, {r2, r3}             ; 02241888 0c0092e8
	stm      r4, {r2, r3}             ; 0224188C 0c0084e8
	ldrsh    r2, [r0, #0xee]          ; 02241890 fe2ed0e1
	smlabb   r2, r2, r7, r1           ; 02241894 821702e1
	add      r2, r2, #0xc00           ; 02241898 032b82e2
	ldrsh    r2, [r2, #6]             ; 0224189C f620d2e1
	str      r2, [sp, #0x1c]          ; 022418A0 1c208de5
	ldrsh    r2, [r0, #0xee]          ; 022418A4 fe2ed0e1
	smlabb   r2, r2, r7, r1           ; 022418A8 821702e1
	add      r2, r2, #0xc00           ; 022418AC 032b82e2
	ldrsh    r2, [r2, #4]             ; 022418B0 f420d2e1
	str      r2, [sp, #0x20]          ; 022418B4 20208de5
	ldrsh    r2, [r0, #0xee]          ; 022418B8 fe2ed0e1
	smlabb   r2, r2, r7, r1           ; 022418BC 821702e1
	add      r2, r2, #0xc00           ; 022418C0 032b82e2
	ldrsb    r2, [r2, #8]             ; 022418C4 d820d2e1
	strb     r2, [sp, #0x24]          ; 022418C8 2420cde5
	ldrsh    r2, [r0, #0xee]          ; 022418CC fe2ed0e1
	smlabb   r2, r2, r7, r1           ; 022418D0 821702e1
	add      r2, r2, #0xc00           ; 022418D4 032b82e2
	ldrsb    r2, [r2, #9]             ; 022418D8 d920d2e1
	strb     r2, [sp, #0x25]          ; 022418DC 2520cde5
	ldrsh    r2, [r0, #0xee]          ; 022418E0 fe2ed0e1
	smlabb   r2, r2, r7, r1           ; 022418E4 821702e1
	add      r2, r2, #0xc00           ; 022418E8 032b82e2
	ldrsh    r2, [r2, #0x20]          ; 022418EC f022d2e1
	strb     r2, [sp, #0x27]          ; 022418F0 2720cde5
	ldrsh    r2, [r0, #0xee]          ; 022418F4 fe2ed0e1
	smlabb   r2, r2, r7, r1           ; 022418F8 821702e1
	add      r2, r2, #0xc00           ; 022418FC 032b82e2
	ldrsh    r2, [r2, #0x22]          ; 02241900 f222d2e1
	strb     r2, [sp, #0x26]          ; 02241904 2620cde5
	ldrsh    r2, [r0, #0xee]          ; 02241908 fe2ed0e1
	smlabb   r2, r2, r7, r1           ; 0224190C 821702e1
	ldr      r2, [r2, #0xc18]         ; 02241910 182c92e5
	str      r2, [sp, #0x28]          ; 02241914 28208de5
	ldrsh    r2, [r0, #0xee]          ; 02241918 fe2ed0e1
	smlabb   r2, r2, r7, r1           ; 0224191C 821702e1
	add      r2, r2, #0xc00           ; 02241920 032b82e2
	ldrsh    r2, [r2, #0x26]          ; 02241924 f622d2e1
	strh     r2, [sp, #0x2c]          ; 02241928 bc22cde1
	ldrsh    r2, [r0, #0xee]          ; 0224192C fe2ed0e1
	smlabb   r2, r2, r7, r1           ; 02241930 821702e1
	add      r2, r2, #0xc00           ; 02241934 032b82e2
	ldrsh    r2, [r2, #0x2a]          ; 02241938 fa22d2e1
	strh     r2, [sp, #0x2e]          ; 0224193C be22cde1
	ldrsh    r2, [r0, #0xee]          ; 02241940 fe2ed0e1
	smlabb   r2, r2, r7, r1           ; 02241944 821702e1
	add      r2, r2, #0xc00           ; 02241948 032b82e2
	ldrsh    r2, [r2, #0x2e]          ; 0224194C fe22d2e1
	strh     r2, [sp, #0x30]          ; 02241950 b023cde1
	ldrsh    r2, [r0, #0xee]          ; 02241954 fe2ed0e1
	smlabb   r2, r2, r7, r1           ; 02241958 821702e1
	add      r2, r2, #0xc00           ; 0224195C 032b82e2
	ldrsh    r2, [r2, #0x32]          ; 02241960 f223d2e1
	strh     r2, [sp, #0x32]          ; 02241964 b223cde1
	ldrsh    r2, [r0, #0xee]          ; 02241968 fe2ed0e1
	smlabb   r2, r2, r7, r1           ; 0224196C 821702e1
	add      r2, r2, #0xc00           ; 02241970 032b82e2
	ldrsh    r2, [r2, #0x36]          ; 02241974 f623d2e1
	strh     r2, [sp, #0x34]          ; 02241978 b423cde1
	ldrsh    r2, [r0, #0xee]          ; 0224197C fe2ed0e1
	smlabb   r2, r2, r7, r1           ; 02241980 821702e1
	ldr      r2, [r2, #0xc1c]         ; 02241984 1c2c92e5
	str      r2, [sp, #0x38]          ; 02241988 38208de5
	ldrsh    r2, [r0, #0xee]          ; 0224198C fe2ed0e1
	smlabb   r2, r2, r7, r1           ; 02241990 821702e1
	add      r2, r2, #0xc00           ; 02241994 032b82e2
	ldrsh    r2, [r2, #0x28]          ; 02241998 f822d2e1
	strh     r2, [sp, #0x3c]          ; 0224199C bc23cde1
	ldrsh    r2, [r0, #0xee]          ; 022419A0 fe2ed0e1
	smlabb   r2, r2, r7, r1           ; 022419A4 821702e1
	add      r2, r2, #0xc00           ; 022419A8 032b82e2
	ldrsh    r2, [r2, #0x2c]          ; 022419AC fc22d2e1
	strh     r2, [sp, #0x3e]          ; 022419B0 be23cde1
	ldrsh    r2, [r0, #0xee]          ; 022419B4 fe2ed0e1
	smlabb   r2, r2, r7, r1           ; 022419B8 821702e1
	add      r2, r2, #0xc00           ; 022419BC 032b82e2
	ldrsh    r2, [r2, #0x30]          ; 022419C0 f023d2e1
	strh     r2, [sp, #0x40]          ; 022419C4 b024cde1
	ldrsh    r2, [r0, #0xee]          ; 022419C8 fe2ed0e1
	smlabb   r2, r2, r7, r1           ; 022419CC 821702e1
	add      r2, r2, #0xc00           ; 022419D0 032b82e2
	ldrsh    r2, [r2, #0x34]          ; 022419D4 f423d2e1
	strh     r2, [sp, #0x42]          ; 022419D8 b224cde1
	ldrsh    r2, [r0, #0xee]          ; 022419DC fe2ed0e1
	smlabb   r2, r2, r7, r1           ; 022419E0 821702e1
	add      r2, r2, #0xc00           ; 022419E4 032b82e2
	ldrsh    r2, [r2, #0x38]          ; 022419E8 f823d2e1
	strh     r2, [sp, #0x44]          ; 022419EC b424cde1
	strh     r5, [sp, #0x46]          ; 022419F0 b654cde1
	ldrsh    r0, [r0, #0xee]          ; 022419F4 fe0ed0e1
	smlabb   r1, r0, r7, r1           ; 022419F8 801701e1
	ldr      r0, [r1, #0xbfc]         ; 022419FC fc0b91e5
	ldr      r1, [r1, #0xc00]         ; 02241A00 001c91e5
	bl       SaveDigimonFindSlot      ; 02241A04 fdb0f9eb
	bl       SaveDigimonGet           ; 02241A08 15b1f9eb
	ldrb     r0, [r0, #0x21]          ; 02241A0C 2100d0e5
	ldr      r2, [r8]                 ; 02241A10 002098e5
	ldr      r5, [pc, #0x194]         ; 02241A14 94519fe5
	cmp      r0, #0                   ; 02241A18 000050e3
	strhne   r6, [sp, #0x46]          ; 02241A1C b664cd11
	add      r0, r2, #0xe00           ; 02241A20 0e0c82e2
	ldrsh    r0, [r0, #0xee]          ; 02241A24 fe0ed0e1
	mov      r1, #0                   ; 02241A28 0010a0e3
	smlabb   r0, r0, r7, r2           ; 02241A2C 802700e1
	ldr      r6, [r0, #0xbfc]         ; 02241A30 fc6b90e5
	ldr      r7, [r0, #0xc00]         ; 02241A34 007c90e5
	mov      r2, #0x114               ; 02241A38 452fa0e3
.loc_02241A3C:
	mul      r0, r1, r2               ; 02241A3C 910200e0
	add      r3, r5, r0               ; 02241A40 003085e0
	ldr      r3, [r3, #4]             ; 02241A44 043093e5
	ldr      r4, [r5, r0]             ; 02241A48 004095e7
	cmp      r3, r7                   ; 02241A4C 070053e1
	cmpeq    r4, r6                   ; 02241A50 06005401
	bne      .loc_02241A84            ; 02241A54 0a00001a
	ldr      r4, [sp, #0x38]          ; 02241A58 38409de5
	ldr      r3, [pc, #0x150]         ; 02241A5C 50319fe5
	ldrsh    r2, [sp, #0x3c]          ; 02241A60 fc23dde1
	str      r4, [r3, r0]             ; 02241A64 004083e7
	ldr      r1, [pc, #0x148]         ; 02241A68 48119fe5
	ldr      r3, [pc, #0x148]         ; 02241A6C 48319fe5
	str      r4, [r1, r0]             ; 02241A70 004081e7
	ldr      r1, [pc, #0x144]         ; 02241A74 44119fe5
	strh     r2, [r3, r0]             ; 02241A78 b02083e1
	strh     r2, [r1, r0]             ; 02241A7C b02081e1
	b        .loc_02241A98            ; 02241A80 040000ea
.loc_02241A84:
	add      r0, r1, #1               ; 02241A84 010081e2
	lsl      r0, r0, #0x10            ; 02241A88 0008a0e1
	asr      r1, r0, #0x10            ; 02241A8C 4018a0e1
	cmp      r1, #6                   ; 02241A90 060051e3
	blt      .loc_02241A3C            ; 02241A94 e8ffffba
.loc_02241A98:
	add      r0, sp, #0x14            ; 02241A98 14008de2
	bl       Sub_020B1AF4             ; 02241A9C 14c0f9eb
	ldr      r0, [r8]                 ; 02241AA0 000098e5
	b        .loc_02241764            ; 02241AA4 2effffea
.loc_02241AA8:
	cmp      r0, #4                   ; 02241AA8 040050e3
	bne      .loc_02241B7C            ; 02241AAC 3200001a
	; ptr 0x0225EFAC
	ldr      r0, [pc, #0xf4]          ; 02241AB0 f4009fe5
	mov      r1, #1                   ; 02241AB4 0110a0e3
	bl       Sub_020CA4BC             ; 02241AB8 7f22faeb
	cmp      r0, #0                   ; 02241ABC 000050e3
	addeq    r0, r5, #1               ; 02241AC0 01008502
	lsleq    r0, r0, #0x10            ; 02241AC4 0008a001
	asreq    r5, r0, #0x10            ; 02241AC8 4058a001
	beq      .loc_02241AE4            ; 02241ACC 0400000a
	bl       PadGetPressed            ; 02241AD0 3ae2f8eb
	tst      r0, #1                   ; 02241AD4 010010e3
	addne    r0, r5, #1               ; 02241AD8 01008512
	lslne    r0, r0, #0x10            ; 02241ADC 0008a011
	asrne    r5, r0, #0x10            ; 02241AE0 4058a011
.loc_02241AE4:
	cmp      r5, #0                   ; 02241AE4 000055e3
	beq      .loc_02241B7C            ; 02241AE8 2300000a
	mov      r0, #1                   ; 02241AEC 0100a0e3
	bl       SoundEffectPlay          ; 02241AF0 b729f9eb
	bl       Sub_020B1C14             ; 02241AF4 46c0f9eb
	ldr      r0, [r8]                 ; 02241AF8 000098e5
	add      r0, r0, #0xe00           ; 02241AFC 0e0c80e2
	ldrsh    r1, [r0, #0xee]          ; 02241B00 fe1ed0e1
	add      r1, r1, #1               ; 02241B04 011081e2
	strh     r1, [r0, #0xee]          ; 02241B08 be1ec0e1
	ldr      r2, [r8]                 ; 02241B0C 002098e5
	add      r0, r2, #0xe00           ; 02241B10 0e0c82e2
	ldrsh    r1, [r0, #0xee]          ; 02241B14 fe1ed0e1
	cmp      r1, #6                   ; 02241B18 060051e3
	bge      .loc_02241B68            ; 02241B1C 110000aa
.loc_02241B20:
	ldr      r0, [r8]                 ; 02241B20 000098e5
	smlabb   r0, r1, r7, r0           ; 02241B24 810700e1
	add      r0, r0, #0xc00           ; 02241B28 030b80e2
	ldrsh    r1, [r0, #0x20]          ; 02241B2C f012d0e1
	ldrsh    r0, [r0, #0x22]          ; 02241B30 f202d0e1
	cmp      r1, r0                   ; 02241B34 000051e1
	addne    r0, r2, #0xd00           ; 02241B38 0d0c8212
	strhne   sb, [r0, #0xc4]          ; 02241B3C b49cc011
	bne      .loc_02241B68            ; 02241B40 0800001a
	add      r0, r2, #0xe00           ; 02241B44 0e0c82e2
	ldrsh    r1, [r0, #0xee]          ; 02241B48 fe1ed0e1
	add      r1, r1, #1               ; 02241B4C 011081e2
	strh     r1, [r0, #0xee]          ; 02241B50 be1ec0e1
	ldr      r2, [r8]                 ; 02241B54 002098e5
	add      r0, r2, #0xe00           ; 02241B58 0e0c82e2
	ldrsh    r1, [r0, #0xee]          ; 02241B5C fe1ed0e1
	cmp      r1, #6                   ; 02241B60 060051e3
	blt      .loc_02241B20            ; 02241B64 edffffba
.loc_02241B68:
	ldr      r0, [r8]                 ; 02241B68 000098e5
	add      r0, r0, #0xd00           ; 02241B6C 0d0c80e2
	ldrsh    r1, [r0, #0xc4]          ; 02241B70 f41cd0e1
	cmp      r1, #3                   ; 02241B74 030051e3
	strhne   r4, [r0, #0xc4]          ; 02241B78 b44cc011
.loc_02241B7C:
	bl       BattleSub_02240D10       ; 02241B7C 63fcffeb
	add      sp, sp, #0x1d8           ; 02241B80 76df8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02241B84 f88fbde8
	.word    0x0225EFBC          ; 02241B88
	.word    0x0225F900          ; 02241B8C
	.word    0x55555556          ; 02241B90
	.word    0x000006B2          ; 02241B94
	.word    0x00000B4B          ; 02241B98
	.word    0x00000317          ; 02241B9C
	.word    0x0000011D          ; 02241BA0
	.word    0x0225F3B0          ; 02241BA4
	.word    0x022601F4          ; 02241BA8
	.word    0x0225EFAC          ; 02241BAC
	.word    0x0225FB7C          ; 02241BB0
	.word    0x0225FBB4          ; 02241BB4
	.word    0x0225FBB0          ; 02241BB8
	.word    0x0225FBBA          ; 02241BBC
	.word    0x0225FBB8          ; 02241BC0


BattleSub_02241BC4::
; Leaf function (calls nothing)
; arm at 0x02241BC4, 0x18 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02241BC4 08402de9
	; func pointer
	ldr      r0, [pc, #8]             ; 02241BC8 08009fe5
	add      r1, sp, #0               ; 02241BCC 00108de2
	bl       CacheMpu_02079258        ; 02241BD0 a0ddf8eb
	pop      {r3, pc}                 ; 02241BD4 0880bde8
	; func pointer -> Memcpy_02241C90
	.word    0x02241C90          ; 02241BD8


BattleSub_02241BDC::
; Leaf function (calls nothing)
; arm at 0x02241BDC, 0x18 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02241BDC 08402de9
	; func pointer
	ldr      r0, [pc, #8]             ; 02241BE0 08009fe5
	add      r1, sp, #0               ; 02241BE4 00108de2
	bl       CacheMpu_02079258        ; 02241BE8 9addf8eb
	pop      {r3, pc}                 ; 02241BEC 0880bde8
	; func pointer -> Memcpy_02241BF4
	.word    0x02241BF4          ; 02241BF0


Memcpy_02241BF4::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02241BF4, 0x9C bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02241BF4 f8402de9
	sub      sp, sp, #8               ; 02241BF8 08d04de2
	; ptr 0x0225EF9C
	ldr      r0, [pc, #0x84]          ; 02241BFC 84009fe5
	add      r5, sp, #0               ; 02241C00 00508de2
	ldrh     r3, [r0]                 ; 02241C04 b030d0e1
	ldrh     r2, [r0, #2]             ; 02241C08 b220d0e1
	ldrh     r1, [r0, #4]             ; 02241C0C b410d0e1
	ldrh     r0, [r0, #6]             ; 02241C10 b600d0e1
	strh     r3, [sp]                 ; 02241C14 b030cde1
	strh     r2, [sp, #2]             ; 02241C18 b220cde1
	strh     r1, [sp, #4]             ; 02241C1C b410cde1
	strh     r0, [sp, #6]             ; 02241C20 b600cde1
	bl       Display_02002268         ; 02241C24 8f01f7eb
	ldr      r4, [pc, #0x5c]          ; 02241C28 5c409fe5
	mov      r6, r0                   ; 02241C2C 0060a0e1
	mov      r7, #0                   ; 02241C30 0070a0e3
.loc_02241C34:
	mov      r0, r4                   ; 02241C34 0400a0e1
	bl       RandRange                ; 02241C38 6dddf8eb
	tst      r0, #1                   ; 02241C3C 010010e3
	beq      .loc_02241C6C            ; 02241C40 0900000a
	mov      r0, r4                   ; 02241C44 0400a0e1
	bl       RandRange                ; 02241C48 69ddf8eb
	add      r2, r6, r7, lsl #1       ; 02241C4C 872086e0
	lsl      r1, r0, #0x1e            ; 02241C50 001fa0e1
	add      r0, r2, #0x7f00          ; 02241C54 7f0c82e2
	lsr      r1, r1, #0x1d            ; 02241C58 a11ea0e1
	ldrh     r2, [r0, #0xe0]          ; 02241C5C b02ed0e1
	ldrh     r1, [r5, r1]             ; 02241C60 b11095e1
	orr      r1, r2, r1               ; 02241C64 011082e1
	strh     r1, [r0, #0xe0]          ; 02241C68 b01ec0e1
.loc_02241C6C:
	add      r0, r7, #1               ; 02241C6C 010087e2
	lsl      r0, r0, #0x10            ; 02241C70 0008a0e1
	asr      r7, r0, #0x10            ; 02241C74 4078a0e1
	cmp      r7, #0x10                ; 02241C78 100057e3
	blt      .loc_02241C34            ; 02241C7C ecffffba
	add      sp, sp, #8               ; 02241C80 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02241C84 f880bde8
	.word    0x0225EF9C          ; 02241C88
	.word    0x0000FFFF          ; 02241C8C


Memcpy_02241C90::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02241C90, 0x5C bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02241C90 10402de9
	bl       Display_02002268         ; 02241C94 7301f7eb
	mov      r2, #0                   ; 02241C98 0020a0e3
	mov      r4, r2                   ; 02241C9C 0240a0e1
.loc_02241CA0:
	add      r1, r2, #1               ; 02241CA0 011082e2
	add      r3, r0, r2, lsl #1       ; 02241CA4 823080e0
	lsl      r2, r1, #0x10            ; 02241CA8 0128a0e1
	add      r1, r3, #0x7f00          ; 02241CAC 7f1c83e2
	asr      r2, r2, #0x10            ; 02241CB0 4228a0e1
	strh     r4, [r1, #0xe0]          ; 02241CB4 b04ec1e1
	cmp      r2, #0x10                ; 02241CB8 100052e3
	blt      .loc_02241CA0            ; 02241CBC f7ffffba
	bl       Display_02001FD0         ; 02241CC0 c200f7eb
	ldr      r3, [pc, #0x1c]          ; 02241CC4 1c309fe5
.loc_02241CC8:
	add      r1, r4, #1               ; 02241CC8 011084e2
	lsl      r1, r1, #0x10            ; 02241CCC 0118a0e1
	lsl      r2, r4, #1               ; 02241CD0 8420a0e1
	asr      r4, r1, #0x10            ; 02241CD4 4148a0e1
	strh     r3, [r0, r2]             ; 02241CD8 b23080e1
	cmp      r4, #0x400               ; 02241CDC 010b54e3
	blt      .loc_02241CC8            ; 02241CE0 f8ffffba
	pop      {r4, pc}                 ; 02241CE4 1080bde8
	.word    0x000003FF          ; 02241CE8


TurnPlatesUpdate::
; Uses multiply instructions
; Contains a loop
; arm at 0x02241CEC, 0x398 bytes
; calls: TurnSub_02242D60, UnitGetMood, Sub_0223F0E0, Sub_0223F138, UnitGetName
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02241CEC f84f2de9
	sub      sp, sp, #0x38            ; 02241CF0 38d04de2
	ldr      r4, [pc, #0x374]         ; 02241CF4 74439fe5
	cmp      r0, #0                   ; 02241CF8 000050e3
	mov      r7, #0                   ; 02241CFC 0070a0e3
	addlt    sp, sp, #0x38            ; 02241D00 38d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02241D04 f88fbdb8
	ldr      r2, [pc, #0x364]         ; 02241D08 64239fe5
	mov      r1, #0x114               ; 02241D0C 451fa0e3
	mla      sb, r0, r1, r2           ; 02241D10 902129e0
	ldr      r5, [r4]                 ; 02241D14 005094e5
	mov      r8, r7                   ; 02241D18 0780a0e1
	mov      r1, #0x34                ; 02241D1C 3410a0e3
	mvn      r2, #0                   ; 02241D20 0020e0e3
.loc_02241D24:
	mul      sl, r8, r1               ; 02241D24 98010ae0
	add      r3, r5, sl               ; 02241D28 0a3085e0
	ldr      r0, [r3, #0x580]         ; 02241D2C 800593e5
	cmp      r0, r2                   ; 02241D30 020050e1
	bne      .loc_02242054            ; 02241D34 c600001a
	mov      r0, #0x64                ; 02241D38 6400a0e3
	str      r0, [r3, #0x58c]         ; 02241D3C 8c0583e5
	ldr      r0, [r4]                 ; 02241D40 000094e5
	mov      r5, #1                   ; 02241D44 0150a0e3
	add      r0, r0, sl               ; 02241D48 0a0080e0
	str      r7, [r0, #0x590]         ; 02241D4C 907580e5
	bl       TurnSub_02242D60         ; 02241D50 020400eb
	cmp      r0, #0                   ; 02241D54 000050e3
	ldrle    r1, [r4]                 ; 02241D58 001094d5
	suble    r2, r0, #0x28            ; 02241D5C 282040d2
	addle    r0, r1, sl               ; 02241D60 0a0081d0
	strle    r2, [r0, #0x594]         ; 02241D64 942580d5
	ldrgt    r0, [r4]                 ; 02241D68 000094c5
	add      r6, sp, #0x14            ; 02241D6C 14608de2
	addgt    r0, r0, sl               ; 02241D70 0a0080c0
	strgt    r7, [r0, #0x594]         ; 02241D74 947580c5
	ldr      r0, [r4]                 ; 02241D78 000094e5
	ldrsb    r1, [sb, #0x76]          ; 02241D7C d617d9e1
	add      r0, r0, sl               ; 02241D80 0a0080e0
	add      r0, r0, #0x500           ; 02241D84 050c80e2
	strh     r1, [r0, #0x98]          ; 02241D88 b819c0e1
	ldr      r0, [r4]                 ; 02241D8C 000094e5
	ldrsb    r1, [sb, #0x76]          ; 02241D90 d617d9e1
	add      r0, r0, #0x600           ; 02241D94 060c80e2
	mov      r2, r5                   ; 02241D98 0520a0e1
	strh     r1, [r0, #0xfc]          ; 02241D9C bc1fc0e1
	ldr      r0, [r4]                 ; 02241DA0 000094e5
	mov      r3, r7                   ; 02241DA4 0730a0e1
	add      r1, r0, sl               ; 02241DA8 0a1080e0
	ldr      r0, [r1, #0x590]         ; 02241DAC 900591e5
	str      r0, [sp]                 ; 02241DB0 00008de5
	ldr      r1, [r1, #0x594]         ; 02241DB4 941591e5
	mov      r0, r6                   ; 02241DB8 0600a0e1
	str      r1, [sp, #4]             ; 02241DBC 04108de5
	mov      r1, #0x21                ; 02241DC0 2110a0e3
	bl       Sub_020CA7AC             ; 02241DC4 7822faeb
	ldrsb    r0, [sb, #0x76]          ; 02241DC8 d607d9e1
	str      r7, [sp]                 ; 02241DCC 00708de5
	str      r6, [sp, #4]             ; 02241DD0 04608de5
	cmp      r0, #6                   ; 02241DD4 060050e3
	ldr      r0, [r4]                 ; 02241DD8 000094e5
	bge      .loc_02241DE8            ; 02241DDC 010000aa
	ldr      r1, [pc, #0x290]         ; 02241DE0 90129fe5
	b        .loc_02241DEC            ; 02241DE4 000000ea
.loc_02241DE8:
	ldr      r1, [pc, #0x28c]         ; 02241DE8 8c129fe5
.loc_02241DEC:
	add      r0, r0, #0x580           ; 02241DEC 160d80e2
	mov      r2, r5                   ; 02241DF0 0520a0e1
	mov      r3, r5                   ; 02241DF4 0530a0e1
	add      r0, r0, sl               ; 02241DF8 0a0080e0
	bl       Sub_020CA7D4             ; 02241DFC 7422faeb
	ldr      r4, [pc, #0x268]         ; 02241E00 68429fe5
	mov      r0, sb                   ; 02241E04 0900a0e1
	ldr      r5, [r4]                 ; 02241E08 005094e5
	bl       UnitGetMood              ; 02241E0C aaf2ffeb
	add      r2, r5, sl               ; 02241E10 0a2085e0
	ldr      r1, [r2, #0x590]         ; 02241E14 901592e5
	mov      fp, #0x20                ; 02241E18 20b0a0e3
	str      r1, [sp]                 ; 02241E1C 00108de5
	ldr      r1, [r2, #0x594]         ; 02241E20 941592e5
	mov      r6, #1                   ; 02241E24 0160a0e3
	str      r1, [sp, #4]             ; 02241E28 04108de5
	add      r7, sp, #0x14            ; 02241E2C 14708de2
	mov      r3, r0                   ; 02241E30 0030a0e1
	mov      r0, r7                   ; 02241E34 0700a0e1
	mov      r1, fp                   ; 02241E38 0b10a0e1
	mov      r2, r6                   ; 02241E3C 0620a0e1
	bl       Sub_020CA7AC             ; 02241E40 5922faeb
	mov      r5, #0                   ; 02241E44 0050a0e3
	stm      sp, {r5, r7}             ; 02241E48 a0008de8
	ldr      r0, [r4]                 ; 02241E4C 000094e5
	ldr      r1, [pc, #0x228]         ; 02241E50 28129fe5
	add      r0, r0, #0x184           ; 02241E54 610f80e2
	add      r0, r0, #0x400           ; 02241E58 010b80e2
	add      r0, r0, sl               ; 02241E5C 0a0080e0
	mov      r2, r6                   ; 02241E60 0620a0e1
	mov      r3, r5                   ; 02241E64 0530a0e1
	bl       Sub_020CA7D4             ; 02241E68 5922faeb
	ldr      r2, [r4]                 ; 02241E6C 002094e5
	mov      r1, fp                   ; 02241E70 0b10a0e1
	add      fp, r2, sl               ; 02241E74 0ab082e0
	ldr      r3, [fp, #0x590]         ; 02241E78 90359be5
	mov      r0, r7                   ; 02241E7C 0700a0e1
	add      r3, r3, #0x10            ; 02241E80 103083e2
	str      r3, [sp]                 ; 02241E84 00308de5
	ldr      fp, [fp, #0x594]         ; 02241E88 94b59be5
	mov      r2, r6                   ; 02241E8C 0620a0e1
	sub      fp, fp, #0x10            ; 02241E90 10b04be2
	mov      r3, r5                   ; 02241E94 0530a0e1
	str      fp, [sp, #4]             ; 02241E98 04b08de5
	bl       Sub_020CA7AC             ; 02241E9C 4222faeb
	ldrh     r1, [sb, #0x2a]          ; 02241EA0 ba12d9e1
	rsb      r0, r6, #0x10000         ; 02241EA4 010866e2
	cmp      r1, r0                   ; 02241EA8 000051e1
	beq      .loc_02241ED4            ; 02241EAC 0800000a
	stm      sp, {r5, r7}             ; 02241EB0 a0008de8
	ldr      r0, [r4]                 ; 02241EB4 000094e5
	add      r3, r8, #7               ; 02241EB8 073088e2
	add      r0, r0, #0x188           ; 02241EBC 620f80e2
	add      r0, r0, #0x400           ; 02241EC0 010b80e2
	mov      r2, r6                   ; 02241EC4 0620a0e1
	add      r0, r0, sl               ; 02241EC8 0a0080e0
	and      r3, r3, #0xff            ; 02241ECC ff3003e2
	bl       Sub_020CA7D4             ; 02241ED0 3f22faeb
.loc_02241ED4:
	ldrsb    r0, [sb, #0x76]          ; 02241ED4 d607d9e1
	ldr      r7, [pc, #0x190]         ; 02241ED8 90719fe5
	mov      r5, #1                   ; 02241EDC 0150a0e3
	cmp      r0, #6                   ; 02241EE0 060050e3
	ldr      r0, [r7]                 ; 02241EE4 000097e5
	bge      .loc_02241F90            ; 02241EE8 280000aa
	add      r3, r0, sl               ; 02241EEC 0a3080e0
	ldr      r0, [r3, #0x594]         ; 02241EF0 940593e5
	mov      r4, #4                   ; 02241EF4 0440a0e3
	sub      r0, r0, #0x20            ; 02241EF8 200040e2
	str      r0, [sp]                 ; 02241EFC 00008de5
	mov      r6, #0x1f                ; 02241F00 1f60a0e3
	str      r6, [sp, #4]             ; 02241F04 04608de5
	str      r5, [sp, #8]             ; 02241F08 08508de5
	ldr      r1, [sb, #0x34]          ; 02241F0C 341099e5
	mov      r0, r5                   ; 02241F10 0500a0e1
	str      r1, [sp, #0xc]           ; 02241F14 0c108de5
	ldr      r1, [sb, #0x38]          ; 02241F18 381099e5
	mov      r2, r4                   ; 02241F1C 0420a0e1
	str      r1, [sp, #0x10]          ; 02241F20 10108de5
	ldr      r3, [r3, #0x590]         ; 02241F24 903593e5
	mov      r1, #0                   ; 02241F28 0010a0e3
	add      r3, r3, #0x40            ; 02241F2C 403083e2
	bl       Sub_0223F0E0             ; 02241F30 6af4ffeb
	ldr      r2, [r7]                 ; 02241F34 002097e5
	mov      r1, r5                   ; 02241F38 0510a0e1
	add      r2, r2, sl               ; 02241F3C 0a2082e0
	str      r0, [r2, #0x578]         ; 02241F40 780582e5
	ldr      r2, [r7]                 ; 02241F44 002097e5
	mov      r0, r5                   ; 02241F48 0500a0e1
	add      r8, r2, sl               ; 02241F4C 0a8082e0
	ldr      r3, [r8, #0x594]         ; 02241F50 943598e5
	mov      r2, r4                   ; 02241F54 0420a0e1
	sub      r3, r3, #0x18            ; 02241F58 183043e2
	stm      sp, {r3, r6}             ; 02241F5C 48008de8
	str      r5, [sp, #8]             ; 02241F60 08508de5
	ldrsh    r3, [sb, #0x3c]          ; 02241F64 fc33d9e1
	str      r3, [sp, #0xc]           ; 02241F68 0c308de5
	ldrsh    r3, [sb, #0x3e]          ; 02241F6C fe33d9e1
	str      r3, [sp, #0x10]          ; 02241F70 10308de5
	ldr      r3, [r8, #0x590]         ; 02241F74 903598e5
	add      r3, r3, #0x40            ; 02241F78 403083e2
	bl       Sub_0223F0E0             ; 02241F7C 57f4ffeb
	ldr      r1, [r7]                 ; 02241F80 001097e5
	add      r1, r1, sl               ; 02241F84 0a1081e0
	str      r0, [r1, #0x57c]         ; 02241F88 7c0581e5
	b        .loc_02241FE0            ; 02241F8C 130000ea
.loc_02241F90:
	add      r4, r0, sl               ; 02241F90 0a4080e0
	ldr      r2, [r4, #0x594]         ; 02241F94 942594e5
	mov      r1, #0x1f                ; 02241F98 1f10a0e3
	sub      r2, r2, #0x18            ; 02241F9C 182042e2
	str      r2, [sp]                 ; 02241FA0 00208de5
	str      r1, [sp, #4]             ; 02241FA4 04108de5
	mov      r0, r5                   ; 02241FA8 0500a0e1
	str      r0, [sp, #8]             ; 02241FAC 08008de5
	ldr      r2, [sb, #0x34]          ; 02241FB0 342099e5
	mov      r1, #0                   ; 02241FB4 0010a0e3
	str      r2, [sp, #0xc]           ; 02241FB8 0c208de5
	ldr      r3, [sb, #0x38]          ; 02241FBC 383099e5
	mov      r2, #4                   ; 02241FC0 0420a0e3
	str      r3, [sp, #0x10]          ; 02241FC4 10308de5
	ldr      r3, [r4, #0x590]         ; 02241FC8 903594e5
	add      r3, r3, #0x40            ; 02241FCC 403083e2
	bl       Sub_0223F0E0             ; 02241FD0 42f4ffeb
	ldr      r1, [r7]                 ; 02241FD4 001097e5
	add      r1, r1, sl               ; 02241FD8 0a1081e0
	str      r0, [r1, #0x578]         ; 02241FDC 780581e5
.loc_02241FE0:
	ldr      r4, [pc, #0x88]          ; 02241FE0 88409fe5
	mov      r3, #0x1f                ; 02241FE4 1f30a0e3
	ldr      r1, [r4]                 ; 02241FE8 001094e5
	mov      r0, #1                   ; 02241FEC 0100a0e3
	add      r5, r1, sl               ; 02241FF0 0a5081e0
	ldr      r2, [r5, #0x590]         ; 02241FF4 902595e5
	mov      r1, r0                   ; 02241FF8 0010a0e1
	add      r2, r2, #0x60            ; 02241FFC 602082e2
	str      r2, [sp]                 ; 02242000 00208de5
	ldr      r5, [r5, #0x594]         ; 02242004 945595e5
	mov      r2, #2                   ; 02242008 0220a0e3
	sub      r5, r5, #0x10            ; 0224200C 105045e2
	str      r5, [sp, #4]             ; 02242010 04508de5
	str      r3, [sp, #8]             ; 02242014 08308de5
	str      r0, [sp, #0xc]           ; 02242018 0c008de5
	mov      r3, #4                   ; 0224201C 0430a0e3
	bl       Sub_0223F138             ; 02242020 44f4ffeb
	ldr      r1, [r4]                 ; 02242024 001094e5
	add      r1, r1, sl               ; 02242028 0a1081e0
	str      r0, [r1, #0x568]         ; 0224202C 680581e5
	ldrsb    r0, [sb, #0x76]          ; 02242030 d607d9e1
	bl       UnitGetName              ; 02242034 18f4ffeb
	ldr      r2, [r4]                 ; 02242038 002094e5
	mov      r1, r0                   ; 0224203C 0010a0e1
	add      r0, r2, sl               ; 02242040 0a0082e0
	ldr      r0, [r0, #0x568]         ; 02242044 680590e5
	bl       Sub_0208D950             ; 02242048 402ef9eb
	add      sp, sp, #0x38            ; 0224204C 38d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02242050 f88fbde8
.loc_02242054:
	add      r0, r8, #1               ; 02242054 010088e2
	lsl      r0, r0, #0x10            ; 02242058 0008a0e1
	asr      r8, r0, #0x10            ; 0224205C 4088a0e1
	cmp      r8, #6                   ; 02242060 060058e3
	blt      .loc_02241D24            ; 02242064 2effffba
	add      sp, sp, #0x38            ; 02242068 38d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224206C f88fbde8
	.word    0x0225F900          ; 02242070
	.word    0x0225FB7C          ; 02242074
	.word    0x000006C5          ; 02242078
	.word    0x000006C6          ; 0224207C
	.word    0x000006C7          ; 02242080


BattleSub_02242084::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02242084, 0x74 bytes, class: memcpy
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02242084 70402de9
	ldr      lr, [pc, #0x64]          ; 02242088 64e09fe5
	mov      r1, #0                   ; 0224208C 0010a0e3
	mov      r5, #0xc8                ; 02242090 c850a0e3
	mov      r3, #0x34                ; 02242094 3430a0e3
	mvn      ip, #0                   ; 02242098 00c0e0e3
.loc_0224209C:
	ldr      r2, [lr]                 ; 0224209C 00209ee5
	smlabb   r6, r1, r3, r2           ; 022420A0 812306e1
	ldr      r2, [r6, #0x580]         ; 022420A4 802596e5
	cmp      r2, ip                   ; 022420A8 0c0052e1
	beq      .loc_022420DC            ; 022420AC 0a00000a
	add      r2, r6, #0x500           ; 022420B0 052c86e2
	ldrsb    r4, [r0, #0x76]          ; 022420B4 d647d0e1
	ldrsh    r2, [r2, #0x98]          ; 022420B8 f829d2e1
	cmp      r4, r2                   ; 022420BC 020054e1
	bne      .loc_022420DC            ; 022420C0 0500001a
	str      r5, [r6, #0x58c]         ; 022420C4 8c5586e5
	ldr      r2, [lr]                 ; 022420C8 00209ee5
	add      r2, r2, #0x600           ; 022420CC 062c82e2
	ldrsh    r4, [r2, #0xfa]          ; 022420D0 fa4fd2e1
	add      r4, r4, #1               ; 022420D4 014084e2
	strh     r4, [r2, #0xfa]          ; 022420D8 ba4fc2e1
.loc_022420DC:
	add      r1, r1, #1               ; 022420DC 011081e2
	lsl      r1, r1, #0x10            ; 022420E0 0118a0e1
	asr      r1, r1, #0x10            ; 022420E4 4118a0e1
	cmp      r1, #6                   ; 022420E8 060051e3
	blt      .loc_0224209C            ; 022420EC eaffffba
	pop      {r4, r5, r6, pc}         ; 022420F0 7080bde8
	.word    0x0225F900          ; 022420F4


BattleSub_022420F8::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022420F8, 0x60 bytes, class: memcpy
; called from 6 known site(s)
	.arm
	push     {r4, lr}                 ; 022420F8 10402de9
	ldr      r3, [pc, #0x50]          ; 022420FC 50309fe5
	mov      r4, #0                   ; 02242100 0040a0e3
	mov      lr, #0xc8                ; 02242104 c8e0a0e3
	mov      r1, #0x34                ; 02242108 3410a0e3
	mvn      r2, #0                   ; 0224210C 0020e0e3
.loc_02242110:
	ldr      r0, [r3]                 ; 02242110 000093e5
	smlabb   ip, r4, r1, r0           ; 02242114 84010ce1
	ldr      r0, [ip, #0x580]         ; 02242118 80059ce5
	cmp      r0, r2                   ; 0224211C 020050e1
	beq      .loc_0224213C            ; 02242120 0500000a
	str      lr, [ip, #0x58c]         ; 02242124 8ce58ce5
	ldr      r0, [r3]                 ; 02242128 000093e5
	add      r0, r0, #0x600           ; 0224212C 060c80e2
	ldrsh    ip, [r0, #0xfa]          ; 02242130 facfd0e1
	add      ip, ip, #1               ; 02242134 01c08ce2
	strh     ip, [r0, #0xfa]          ; 02242138 bacfc0e1
.loc_0224213C:
	add      r0, r4, #1               ; 0224213C 010084e2
	lsl      r0, r0, #0x10            ; 02242140 0008a0e1
	asr      r4, r0, #0x10            ; 02242144 4048a0e1
	cmp      r4, #6                   ; 02242148 060054e3
	blt      .loc_02242110            ; 0224214C efffffba
	pop      {r4, pc}                 ; 02242150 1080bde8
	.word    0x0225F900          ; 02242154


TurnPlatesMoving::
; Leaf function (calls nothing)
; arm at 0x02242158, 0x18 bytes
; called from 10 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 02242158 0c009fe5
	ldr      r0, [r0]                 ; 0224215C 000090e5
	add      r0, r0, #0x600           ; 02242160 060c80e2
	ldrsh    r0, [r0, #0xfa]          ; 02242164 fa0fd0e1
	bx       lr                       ; 02242168 1eff2fe1
	.word    0x0225F900          ; 0224216C


BattleSub_02242170::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02242170, 0x50 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02242170 08402de9
	ldr      r1, [pc, #0x40]          ; 02242174 40109fe5
	mov      r0, #0                   ; 02242178 0000a0e3
	ldr      lr, [r1]                 ; 0224217C 00e091e5
	mov      ip, r0                   ; 02242180 00c0a0e1
	mov      r2, #0x34                ; 02242184 3420a0e3
	mvn      r3, #0                   ; 02242188 0030e0e3
.loc_0224218C:
	smlabb   r1, ip, r2, lr           ; 0224218C 8ce201e1
	ldr      r1, [r1, #0x580]         ; 02242190 801591e5
	cmp      r1, r3                   ; 02242194 030051e1
	add      r1, ip, #1               ; 02242198 01108ce2
	addne    r0, r0, #1               ; 0224219C 01008012
	lsl      r1, r1, #0x10            ; 022421A0 0118a0e1
	lslne    r0, r0, #0x10            ; 022421A4 0008a011
	asr      ip, r1, #0x10            ; 022421A8 41c8a0e1
	asrne    r0, r0, #0x10            ; 022421AC 4008a011
	cmp      ip, #6                   ; 022421B0 06005ce3
	blt      .loc_0224218C            ; 022421B4 f4ffffba
	pop      {r3, pc}                 ; 022421B8 0880bde8
	.word    0x0225F900          ; 022421BC


BattleSub_022421C0::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022421C0, 0x88 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022421C0 38402de9
	ldr      r0, [pc, #0x78]          ; 022421C4 78009fe5
	mov      lr, #0                   ; 022421C8 00e0a0e3
	ldr      r5, [r0]                 ; 022421CC 005090e5
	mov      ip, lr                   ; 022421D0 0ec0a0e1
	mov      r4, #0x200               ; 022421D4 024ca0e3
	mov      r1, #0x34                ; 022421D8 3410a0e3
	mvn      r2, #0                   ; 022421DC 0020e0e3
.loc_022421E0:
	smlabb   r3, ip, r1, r5           ; 022421E0 8c5103e1
	ldr      r0, [r3, #0x580]         ; 022421E4 800593e5
	cmp      r0, r2                   ; 022421E8 020050e1
	ldrne    r0, [r3, #0x594]         ; 022421EC 94059315
	cmpne    r0, r4                   ; 022421F0 04005011
	lsllt    r0, r0, #0x10            ; 022421F4 0008a0b1
	asrlt    r4, r0, #0x10            ; 022421F8 4048a0b1
	add      r0, ip, #1               ; 022421FC 01008ce2
	lsl      r0, r0, #0x10            ; 02242200 0008a0e1
	movlt    lr, ip                   ; 02242204 0ce0a0b1
	asr      ip, r0, #0x10            ; 02242208 40c8a0e1
	cmp      ip, #6                   ; 0224220C 06005ce3
	blt      .loc_022421E0            ; 02242210 f2ffffba
	cmp      r4, #0x200               ; 02242214 020c54e3
	bne      .loc_02242230            ; 02242218 0400001a
	ldr      r0, [r5, #0x6b8]         ; 0224221C b80695e5
	cmn      r0, #1                   ; 02242220 010070e3
	addne    r0, r5, #0x600           ; 02242224 060c8512
	ldrshne  r0, [r0, #0xd0]          ; 02242228 f00dd011
	popne    {r3, r4, r5, pc}         ; 0224222C 3880bd18
.loc_02242230:
	mov      r0, #0x34                ; 02242230 3400a0e3
	smlabb   r0, lr, r0, r5           ; 02242234 8e5000e1
	add      r0, r0, #0x500           ; 02242238 050c80e2
	ldrsh    r0, [r0, #0x98]          ; 0224223C f809d0e1
	pop      {r3, r4, r5, pc}         ; 02242240 3880bde8
	.word    0x0225F900          ; 02242244


BattleSub_02242248::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02242248, 0xA0 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02242248 08402de9
	ldr      r0, [pc, #0x90]          ; 0224224C 90009fe5
	ldr      ip, [r0]                 ; 02242250 00c090e5
	ldr      r0, [ip, #0x6c4]         ; 02242254 c4069ce5
	cmp      r0, #0x64                ; 02242258 640050e3
	moveq    r0, #0x1f4               ; 0224225C 7d0fa003
	streq    r0, [ip, #0x6c4]         ; 02242260 c4068c05
	moveq    r0, #0                   ; 02242264 0000a003
	popeq    {r3, pc}                 ; 02242268 0880bd08
	cmp      r0, #0x258               ; 0224226C 960f50e3
	beq      .loc_0224227C            ; 02242270 0100000a
	cmp      r0, #0                   ; 02242274 000050e3
	bne      .loc_022422DC            ; 02242278 1700001a
.loc_0224227C:
	mov      r3, #0                   ; 0224227C 0030a0e3
	mov      r1, #0x34                ; 02242280 3410a0e3
.loc_02242284:
	smlabb   r2, r3, r1, ip           ; 02242284 83c102e1
	ldr      r0, [r2, #0x594]         ; 02242288 940592e5
	cmp      r0, #0xb0                ; 0224228C b00050e3
	bne      .loc_022422C8            ; 02242290 0c00001a
	ldr      r1, [pc, #0x48]          ; 02242294 48109fe5
	mov      r0, #0x12c               ; 02242298 4b0fa0e3
	str      r0, [r2, #0x58c]         ; 0224229C 8c0582e5
	ldr      r0, [r1]                 ; 022422A0 000091e5
	mov      r2, #0                   ; 022422A4 0020a0e3
	add      r0, r0, #0x700           ; 022422A8 070c80e2
	strh     r2, [r0, #0xe]           ; 022422AC be20c0e1
	ldr      r0, [r1]                 ; 022422B0 000091e5
	add      r0, r0, #0x148           ; 022422B4 520f80e2
	add      r0, r0, #0x400           ; 022422B8 010b80e2
	bl       Sub_020CA8C8             ; 022422BC 8121faeb
	mov      r0, #1                   ; 022422C0 0100a0e3
	pop      {r3, pc}                 ; 022422C4 0880bde8
.loc_022422C8:
	add      r0, r3, #1               ; 022422C8 010083e2
	lsl      r0, r0, #0x10            ; 022422CC 0008a0e1
	asr      r3, r0, #0x10            ; 022422D0 4038a0e1
	cmp      r3, #6                   ; 022422D4 060053e3
	blt      .loc_02242284            ; 022422D8 e9ffffba
.loc_022422DC:
	mov      r0, #0                   ; 022422DC 0000a0e3
	pop      {r3, pc}                 ; 022422E0 0880bde8
	.word    0x0225F900          ; 022422E4


BattleSub_022422E8::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022422E8, 0xD0 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 022422E8 f0472de9
	mov      r5, r0                   ; 022422EC 0050a0e1
	mov      r4, r2                   ; 022422F0 0240a0e1
	cmp      r1, #0                   ; 022422F4 000051e3
	mov      sl, #0                   ; 022422F8 00a0a0e3
	mov      r7, #0x34                ; 022422FC 3470a0e3
	beq      .loc_0224235C            ; 02242300 1500000a
	ldr      r8, [pc, #0xa8]          ; 02242304 a8809fe5
	mov      sb, #0xd                 ; 02242308 0d90a0e3
	mvn      r6, #0                   ; 0224230C 0060e0e3
.loc_02242310:
	ldr      r0, [r8]                 ; 02242310 000098e5
	smlabb   r1, sl, r7, r0           ; 02242314 8a0701e1
	add      r0, r1, #0x500           ; 02242318 050c81e2
	ldrsh    r0, [r0, #0x98]          ; 0224231C f809d0e1
	cmp      r5, r0                   ; 02242320 000055e1
	beq      .loc_02242330            ; 02242324 0100000a
	cmp      r4, #0                   ; 02242328 000054e3
	beq      .loc_02242344            ; 0224232C 0400000a
.loc_02242330:
	ldr      r0, [r1, #0x580]         ; 02242330 800591e5
	cmp      r0, r6                   ; 02242334 060050e1
	beq      .loc_02242344            ; 02242338 0100000a
	mov      r1, sb                   ; 0224233C 0910a0e1
	bl       Sub_020850F0             ; 02242340 6a0bf9eb
.loc_02242344:
	add      r0, sl, #1               ; 02242344 01008ae2
	lsl      r0, r0, #0x10            ; 02242348 0008a0e1
	asr      sl, r0, #0x10            ; 0224234C 40a8a0e1
	cmp      sl, #7                   ; 02242350 07005ae3
	blt      .loc_02242310            ; 02242354 edffffba
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02242358 f087bde8
.loc_0224235C:
	ldr      r8, [pc, #0x50]          ; 0224235C 50809fe5
	mov      sb, #1                   ; 02242360 0190a0e3
	mvn      r6, #0                   ; 02242364 0060e0e3
.loc_02242368:
	ldr      r0, [r8]                 ; 02242368 000098e5
	smlabb   r1, sl, r7, r0           ; 0224236C 8a0701e1
	add      r0, r1, #0x500           ; 02242370 050c81e2
	ldrsh    r0, [r0, #0x98]          ; 02242374 f809d0e1
	cmp      r5, r0                   ; 02242378 000055e1
	beq      .loc_02242388            ; 0224237C 0100000a
	cmp      r4, #0                   ; 02242380 000054e3
	beq      .loc_0224239C            ; 02242384 0400000a
.loc_02242388:
	ldr      r0, [r1, #0x580]         ; 02242388 800591e5
	cmp      r0, r6                   ; 0224238C 060050e1
	beq      .loc_0224239C            ; 02242390 0100000a
	mov      r1, sb                   ; 02242394 0910a0e1
	bl       Sub_020850F0             ; 02242398 540bf9eb
.loc_0224239C:
	add      r0, sl, #1               ; 0224239C 01008ae2
	lsl      r0, r0, #0x10            ; 022423A0 0008a0e1
	asr      sl, r0, #0x10            ; 022423A4 40a8a0e1
	cmp      sl, #7                   ; 022423A8 07005ae3
	blt      .loc_02242368            ; 022423AC edffffba
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 022423B0 f087bde8
	.word    0x0225F900          ; 022423B4


BattleSub_022423B8::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022423B8, 0x118 bytes
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 022423B8 f0472de9
	cmp      r0, #0                   ; 022423BC 000050e3
	beq      .loc_022424B4            ; 022423C0 3b00000a
	ldr      r2, [pc, #0x100]         ; 022423C4 00219fe5
	mov      r0, #1                   ; 022423C8 0100a0e3
	ldr      r1, [r2]                 ; 022423CC 001092e5
	add      r1, r1, #0x700           ; 022423D0 071c81e2
	strh     r0, [r1, #6]             ; 022423D4 b600c1e1
	ldr      r1, [r2]                 ; 022423D8 001092e5
	ldr      r1, [r1, #0x700]         ; 022423DC 001791e5
	cmp      r1, #0                   ; 022423E0 000051e3
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 022423E4 f087bd08
	mov      r1, #0x10                ; 022423E8 1010a0e3
	bl       PaletteGetPtr            ; 022423EC 93f4f8eb
	mov      r6, #0                   ; 022423F0 0060a0e3
.loc_022423F4:
	mov      ip, #0x1f                ; 022423F4 1fc0a0e3
	ldr      r1, [pc, #0xcc]          ; 022423F8 cc109fe5
	lsl      lr, r6, #4               ; 022423FC 06e2a0e1
	mov      r7, #0                   ; 02242400 0070a0e3
	mov      r3, ip                   ; 02242404 0c30a0e1
	mov      r2, ip                   ; 02242408 0c20a0e1
.loc_0224240C:
	lsl      r4, r7, #1               ; 0224240C 8740a0e1
	ldrh     r8, [r0, r4]             ; 02242410 b48090e1
	and      r4, r8, #0x1f            ; 02242414 1f4008e2
	and      r5, r8, #0x3e0           ; 02242418 3e5e08e2
	and      r8, r8, #0x7c00          ; 0224241C 1f8b08e2
	lsl      r4, r4, #0x10            ; 02242420 0448a0e1
	lsl      r8, r8, #6               ; 02242424 0883a0e1
	add      r4, r6, r4, lsr #16      ; 02242428 244886e0
	lsl      r4, r4, #0x10            ; 0224242C 0448a0e1
	lsr      r4, r4, #0x10            ; 02242430 2448a0e1
	cmp      r4, #0x1f                ; 02242434 1f0054e3
	lsl      r5, r5, #0xb             ; 02242438 8555a0e1
	add      sb, r6, r8, lsr #16      ; 0224243C 289886e0
	add      r8, r6, r5, lsr #16      ; 02242440 258886e0
	lsl      r5, sb, #0x10            ; 02242444 0958a0e1
	lsl      r8, r8, #0x10            ; 02242448 0888a0e1
	ldr      sb, [r1]                 ; 0224244C 009091e5
	lsr      r8, r8, #0x10            ; 02242450 2888a0e1
	movhi    r4, ip                   ; 02242454 0c40a081
	cmp      r8, #0x1f                ; 02242458 1f0058e3
	movhi    r8, r3                   ; 0224245C 0380a081
	lsr      r5, r5, #0x10            ; 02242460 2558a0e1
	cmp      r5, #0x1f                ; 02242464 1f0055e3
	lsl      sl, r8, #5               ; 02242468 88a2a0e1
	movhi    r5, r2                   ; 0224246C 0250a081
	add      r8, r7, #1               ; 02242470 018087e2
	orr      sl, sl, r5, lsl #10      ; 02242474 05a58ae1
	lsl      r5, r8, #0x10            ; 02242478 0858a0e1
	lsl      r8, r7, #1               ; 0224247C 8780a0e1
	lsr      r7, r5, #0x10            ; 02242480 2578a0e1
	ldr      sb, [sb, #0x700]         ; 02242484 009799e5
	orr      r5, r4, sl               ; 02242488 0a5084e1
	add      r4, sb, lr, lsl #1       ; 0224248C 8e4089e0
	strh     r5, [r8, r4]             ; 02242490 b45088e1
	cmp      r7, #0x10                ; 02242494 100057e3
	blo      .loc_0224240C            ; 02242498 dbffff3a
	add      r1, r6, #1               ; 0224249C 011086e2
	lsl      r1, r1, #0x10            ; 022424A0 0118a0e1
	lsr      r6, r1, #0x10            ; 022424A4 2168a0e1
	cmp      r6, #0x10                ; 022424A8 100056e3
	blo      .loc_022423F4            ; 022424AC d0ffff3a
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 022424B0 f087bde8
.loc_022424B4:
	ldr      r0, [pc, #0x10]          ; 022424B4 10009fe5
	mov      r1, #0                   ; 022424B8 0010a0e3
	ldr      r0, [r0]                 ; 022424BC 000090e5
	add      r0, r0, #0x700           ; 022424C0 070c80e2
	strh     r1, [r0, #6]             ; 022424C4 b610c0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 022424C8 f087bde8
	.word    0x0225F900          ; 022424CC


Sub_022424D0::
; Leaf function (calls nothing)
; arm at 0x022424D0, 0x44 bytes
; called from 3 known site(s)
	.arm
	cmp      r0, #0                   ; 022424D0 000050e3
	bne      .loc_022424F4            ; 022424D4 0600001a
	ldr      r0, [pc, #0x30]          ; 022424D8 30009fe5
	ldr      r1, [r0]                 ; 022424DC 001090e5
	ldr      r0, [r1, #0x6c4]         ; 022424E0 c40691e5
	cmp      r0, #0x64                ; 022424E4 640050e3
	moveq    r0, #0x1f4               ; 022424E8 7d0fa003
	streq    r0, [r1, #0x6c4]         ; 022424EC c4068105
	bx       lr                       ; 022424F0 1eff2fe1
.loc_022424F4:
	ldr      r0, [pc, #0x14]          ; 022424F4 14009fe5
	ldr      r1, [r0]                 ; 022424F8 001090e5
	ldr      r0, [r1, #0x6c4]         ; 022424FC c40691e5
	cmp      r0, #0x258               ; 02242500 960f50e3
	moveq    r0, #0x190               ; 02242504 190ea003
	streq    r0, [r1, #0x6c4]         ; 02242508 c4068105
	bx       lr                       ; 0224250C 1eff2fe1
	.word    0x0225F900          ; 02242510


BattleSub_02242514::
; Leaf function (calls nothing)
; arm at 0x02242514, 0x20 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 02242514 14009fe5
	ldr      r0, [r0]                 ; 02242518 000090e5
	ldr      r0, [r0, #0x6c4]         ; 0224251C c40690e5
	cmp      r0, #0x258               ; 02242520 960f50e3
	moveq    r0, #1                   ; 02242524 0100a003
	movne    r0, #0                   ; 02242528 0000a013
	bx       lr                       ; 0224252C 1eff2fe1
	.word    0x0225F900          ; 02242530


TurnGetCurrentUnit::
; Leaf function (calls nothing)
; arm at 0x02242534, 0x18 bytes
; called from 9 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 02242534 0c009fe5
	ldr      r0, [r0]                 ; 02242538 000090e5
	add      r0, r0, #0x700           ; 0224253C 070c80e2
	ldrsh    r0, [r0, #8]             ; 02242540 f800d0e1
	bx       lr                       ; 02242544 1eff2fe1
	.word    0x0225F900          ; 02242548


TurnGetPredictedUnit::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224254C, 0xD0 bytes
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0224254C 10402de9
	ldr      lr, [pc, #0xc0]          ; 02242550 c0e09fe5
	mov      r1, #0                   ; 02242554 0010a0e3
	mov      ip, #0x34                ; 02242558 34c0a0e3
.loc_0224255C:
	mul      r2, r1, ip               ; 0224255C 910c02e0
	ldr      r3, [lr]                 ; 02242560 00309ee5
	add      r1, r1, #1               ; 02242564 011081e2
	add      r4, r3, r2               ; 02242568 024083e0
	ldr      r3, [r4, #0x594]         ; 0224256C 943594e5
	cmp      r3, #0xb0                ; 02242570 b00053e3
	addeq    r3, r4, #0x500           ; 02242574 053c8402
	ldrsheq  r3, [r3, #0x98]          ; 02242578 f839d301
	streq    r3, [r0]                 ; 0224257C 00308005
	ldr      r3, [lr]                 ; 02242580 00309ee5
	add      r4, r3, r2               ; 02242584 024083e0
	ldr      r3, [r4, #0x594]         ; 02242588 943594e5
	cmp      r3, #0x80                ; 0224258C 800053e3
	addeq    r3, r4, #0x500           ; 02242590 053c8402
	ldrsheq  r3, [r3, #0x98]          ; 02242594 f839d301
	streq    r3, [r0, #4]             ; 02242598 04308005
	ldr      r3, [lr]                 ; 0224259C 00309ee5
	add      r4, r3, r2               ; 022425A0 024083e0
	ldr      r3, [r4, #0x594]         ; 022425A4 943594e5
	cmp      r3, #0x60                ; 022425A8 600053e3
	addeq    r3, r4, #0x500           ; 022425AC 053c8402
	ldrsheq  r3, [r3, #0x98]          ; 022425B0 f839d301
	streq    r3, [r0, #8]             ; 022425B4 08308005
	ldr      r3, [lr]                 ; 022425B8 00309ee5
	add      r4, r3, r2               ; 022425BC 024083e0
	ldr      r3, [r4, #0x594]         ; 022425C0 943594e5
	cmp      r3, #0x40                ; 022425C4 400053e3
	addeq    r3, r4, #0x500           ; 022425C8 053c8402
	ldrsheq  r3, [r3, #0x98]          ; 022425CC f839d301
	streq    r3, [r0, #0xc]           ; 022425D0 0c308005
	ldr      r3, [lr]                 ; 022425D4 00309ee5
	add      r4, r3, r2               ; 022425D8 024083e0
	ldr      r3, [r4, #0x594]         ; 022425DC 943594e5
	cmp      r3, #0x20                ; 022425E0 200053e3
	addeq    r3, r4, #0x500           ; 022425E4 053c8402
	ldrsheq  r3, [r3, #0x98]          ; 022425E8 f839d301
	streq    r3, [r0, #0x10]          ; 022425EC 10308005
	ldr      r3, [lr]                 ; 022425F0 00309ee5
	add      r3, r3, r2               ; 022425F4 023083e0
	ldr      r2, [r3, #0x594]         ; 022425F8 942593e5
	cmp      r2, #0                   ; 022425FC 000052e3
	addeq    r2, r3, #0x500           ; 02242600 052c8302
	ldrsheq  r2, [r2, #0x98]          ; 02242604 f829d201
	streq    r2, [r0, #0x14]          ; 02242608 14208005
	cmp      r1, #6                   ; 0224260C 060051e3
	blt      .loc_0224255C            ; 02242610 d1ffffba
	pop      {r4, pc}                 ; 02242614 1080bde8
	.word    0x0225F900          ; 02242618


BattleSub_0224261C::
; Leaf function (calls nothing)
; arm at 0x0224261C, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0224261C 0c009fe5
	ldr      r0, [r0]                 ; 02242620 000090e5
	add      r0, r0, #0x600           ; 02242624 060c80e2
	ldrsh    r0, [r0, #0xfc]          ; 02242628 fc0fd0e1
	bx       lr                       ; 0224262C 1eff2fe1
	.word    0x0225F900          ; 02242630


BattleHpMpBarRetarget::
; Uses multiply instructions
; Contains a loop
; arm at 0x02242634, 0x19C bytes
; calls: UnitGetMood
; called from 11 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02242634 f84f2de9
	ldr      fp, [pc, #0x180]         ; 02242638 80b19fe5
	ldr      r5, [pc, #0x180]         ; 0224263C 80519fe5
	mov      r7, #0                   ; 02242640 0070a0e3
	mvn      r4, #0                   ; 02242644 0040e0e3
.loc_02242648:
	mov      r0, #0x34                ; 02242648 3400a0e3
	smulbb   sl, r7, r0               ; 0224264C 87006ae1
	ldr      r0, [r5]                 ; 02242650 000095e5
	mov      r2, #0x114               ; 02242654 452fa0e3
	add      r1, r0, sl               ; 02242658 0a1080e0
	add      r0, r1, #0x500           ; 0224265C 050c81e2
	ldrsh    r3, [r0, #0x98]          ; 02242660 f839d0e1
	ldr      r0, [r1, #0x578]         ; 02242664 780591e5
	ldr      r1, [pc, #0x158]         ; 02242668 58119fe5
	smlabb   r1, r3, r2, r1           ; 0224266C 831201e1
	str      r1, [sp]                 ; 02242670 00108de5
	cmp      r0, r4                   ; 02242674 040050e1
	ldr      sb, [r1, #0x34]          ; 02242678 349091e5
	ldrsh    r8, [r1, #0x3c]          ; 0224267C fc83d1e1
	beq      .loc_022426F8            ; 02242680 1c00000a
	bl       Sub_0209AD9C             ; 02242684 c461f9eb
	cmp      r0, sb                   ; 02242688 090050e1
	beq      .loc_022426F8            ; 0224268C 1900000a
	sub      r0, r0, sb               ; 02242690 090040e0
	bl       FloatFromS32             ; 02242694 8585f7eb
	mov      r1, r0                   ; 02242698 0010a0e1
	ldr      r0, [pc, #0x128]         ; 0224269C 28019fe5
	bl       FloatMul                 ; 022426A0 0c88f7eb
	mov      r6, r0                   ; 022426A4 0060a0e1
	mov      r1, #0                   ; 022426A8 0010a0e3
	bl       FloatGt                  ; 022426AC fc84f7eb
	mov      r1, r6                   ; 022426B0 0610a0e1
	mov      r0, fp                   ; 022426B4 0b00a0e1
	bls      .loc_022426D0            ; 022426B8 0400009a
	bl       FloatMul                 ; 022426BC 0588f7eb
	mov      r1, r0                   ; 022426C0 0010a0e1
	mov      r0, #0x3f000000          ; 022426C4 3f04a0e3
	bl       FloatAdd                 ; 022426C8 7a88f7eb
	b        .loc_022426DC            ; 022426CC 020000ea
.loc_022426D0:
	bl       FloatMul                 ; 022426D0 0088f7eb
	mov      r1, #0x3f000000          ; 022426D4 3f14a0e3
	bl       FloatSub                 ; 022426D8 0289f7eb
.loc_022426DC:
	bl       FloatToS32               ; 022426DC 1d87f7eb
	mov      r1, sb                   ; 022426E0 0910a0e1
	mov      r2, r0                   ; 022426E4 0020a0e1
	ldr      r0, [r5]                 ; 022426E8 000095e5
	add      r0, r0, sl               ; 022426EC 0a0080e0
	ldr      r0, [r0, #0x578]         ; 022426F0 780590e5
	bl       BarSet                   ; 022426F4 6661f9eb
.loc_022426F8:
	ldr      r0, [r5]                 ; 022426F8 000095e5
	add      r0, r0, sl               ; 022426FC 0a0080e0
	ldr      r0, [r0, #0x57c]         ; 02242700 7c0590e5
	cmp      r0, r4                   ; 02242704 040050e1
	beq      .loc_02242788            ; 02242708 1e00000a
	bl       Sub_0209AD9C             ; 0224270C a261f9eb
	lsl      r0, r0, #0x10            ; 02242710 0008a0e1
	asr      r0, r0, #0x10            ; 02242714 4008a0e1
	cmp      r0, r8                   ; 02242718 080050e1
	beq      .loc_02242788            ; 0224271C 1900000a
	sub      r0, r0, r8               ; 02242720 080040e0
	bl       FloatFromS32             ; 02242724 6185f7eb
	mov      r1, r0                   ; 02242728 0010a0e1
	ldr      r0, [pc, #0x98]          ; 0224272C 98009fe5
	bl       FloatMul                 ; 02242730 e887f7eb
	mov      r6, r0                   ; 02242734 0060a0e1
	mov      r1, #0                   ; 02242738 0010a0e3
	bl       FloatGt                  ; 0224273C d884f7eb
	mov      r1, r6                   ; 02242740 0610a0e1
	mov      r0, fp                   ; 02242744 0b00a0e1
	bls      .loc_02242760            ; 02242748 0400009a
	bl       FloatMul                 ; 0224274C e187f7eb
	mov      r1, r0                   ; 02242750 0010a0e1
	mov      r0, #0x3f000000          ; 02242754 3f04a0e3
	bl       FloatAdd                 ; 02242758 5688f7eb
	b        .loc_0224276C            ; 0224275C 020000ea
.loc_02242760:
	bl       FloatMul                 ; 02242760 dc87f7eb
	mov      r1, #0x3f000000          ; 02242764 3f14a0e3
	bl       FloatSub                 ; 02242768 de88f7eb
.loc_0224276C:
	bl       FloatToS32               ; 0224276C f986f7eb
	mov      r1, r8                   ; 02242770 0810a0e1
	mov      r2, r0                   ; 02242774 0020a0e1
	ldr      r0, [r5]                 ; 02242778 000095e5
	add      r0, r0, sl               ; 0224277C 0a0080e0
	ldr      r0, [r0, #0x57c]         ; 02242780 7c0590e5
	bl       BarSet                   ; 02242784 4261f9eb
.loc_02242788:
	ldr      r0, [sp]                 ; 02242788 00009de5
	bl       UnitGetMood              ; 0224278C 4af0ffeb
	mov      r1, r0                   ; 02242790 0010a0e1
	ldr      r0, [r5]                 ; 02242794 000095e5
	add      r0, r0, #0x184           ; 02242798 610f80e2
	add      r0, r0, #0x400           ; 0224279C 010b80e2
	add      r0, r0, sl               ; 022427A0 0a0080e0
	bl       Sub_020CA930             ; 022427A4 6120faeb
	add      r0, r7, #1               ; 022427A8 010087e2
	lsl      r0, r0, #0x10            ; 022427AC 0008a0e1
	asr      r7, r0, #0x10            ; 022427B0 4078a0e1
	cmp      r7, #7                   ; 022427B4 070057e3
	blt      .loc_02242648            ; 022427B8 a2ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022427BC f88fbde8
	.word    0x45800000          ; 022427C0
	.word    0x0225F900          ; 022427C4
	.word    0x0225FB7C          ; 022427C8
	.word    0x3C23D70A          ; 022427CC


BattleSub_022427D0::
; Leaf function (calls nothing)
; arm at 0x022427D0, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 022427D0 0c109fe5
	ldr      r1, [r1]                 ; 022427D4 001091e5
	add      r1, r1, #0x700           ; 022427D8 071c81e2
	strh     r0, [r1, #0xa]           ; 022427DC ba00c1e1
	bx       lr                       ; 022427E0 1eff2fe1
	.word    0x0225F900          ; 022427E4


Memcpy_022427E8::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022427E8, 0x50 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 022427E8 10402de9
	ldr      r3, [pc, #0x40]          ; 022427EC 40309fe5
	mov      r4, #0                   ; 022427F0 0040a0e3
	mov      ip, #0xc                 ; 022427F4 0cc0a0e3
	mov      r2, #0x34                ; 022427F8 3420a0e3
.loc_022427FC:
	ldr      lr, [r3]                 ; 022427FC 00e093e5
	mla      r1, r4, r2, lr           ; 02242800 94e221e0
	add      r1, r1, #0x500           ; 02242804 051c81e2
	ldrsh    r1, [r1, #0x98]          ; 02242808 f819d1e1
	cmp      r0, r1                   ; 0224280C 010050e1
	addeq    r1, lr, r4, lsl #1       ; 02242810 84108e00
	addeq    r1, r1, #0x600           ; 02242814 061c8102
	strheq   ip, [r1, #0xec]          ; 02242818 bccec101
	add      r1, r4, #1               ; 0224281C 011084e2
	lsl      r1, r1, #0x10            ; 02242820 0118a0e1
	asr      r4, r1, #0x10            ; 02242824 4148a0e1
	cmp      r4, #7                   ; 02242828 070054e3
	blt      .loc_022427FC            ; 0224282C f2ffffba
	pop      {r4, pc}                 ; 02242830 1080bde8
	.word    0x0225F900          ; 02242834


BattleSub_02242838::
; Leaf function (calls nothing)
; arm at 0x02242838, 0x28 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x1c]          ; 02242838 1c209fe5
	mov      r3, #1                   ; 0224283C 0130a0e3
	ldr      r1, [r2]                 ; 02242840 001092e5
	add      r1, r1, #0x700           ; 02242844 071c81e2
	strh     r0, [r1, #0xc]           ; 02242848 bc00c1e1
	ldr      r0, [r2]                 ; 0224284C 000092e5
	add      r0, r0, #0x700           ; 02242850 070c80e2
	strh     r3, [r0, #0xe]           ; 02242854 be30c0e1
	bx       lr                       ; 02242858 1eff2fe1
	.word    0x0225F900          ; 0224285C


BattleSub_02242860::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02242860, 0x180 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02242860 f0412de9
	ldr      r0, [pc, #0x16c]         ; 02242864 6c019fe5
	mov      r7, #0                   ; 02242868 0070a0e3
	ldr      r1, [r0]                 ; 0224286C 001090e5
	mov      r0, r7                   ; 02242870 0700a0e1
	add      r1, r1, #0x144           ; 02242874 511f81e2
	add      r2, r1, #0x400           ; 02242878 012b81e2
	mov      r1, #2                   ; 0224287C 0210a0e3
	bl       Memset_020CA784          ; 02242880 bf1ffaeb
.loc_02242884:
	mov      r0, #0x34                ; 02242884 3400a0e3
	mul      r6, r7, r0               ; 02242888 970006e0
	ldr      r8, [pc, #0x144]         ; 0224288C 44819fe5
	mov      r4, #2                   ; 02242890 0240a0e3
	ldr      r0, [r8]                 ; 02242894 000098e5
	mov      r5, #0                   ; 02242898 0050a0e3
	add      r2, r0, #0x580           ; 0224289C 162d80e2
	mov      r0, r5                   ; 022428A0 0500a0e1
	mov      r1, r4                   ; 022428A4 0410a0e1
	add      r2, r2, r6               ; 022428A8 062082e0
	bl       Memset_020CA784          ; 022428AC b41ffaeb
	ldr      r0, [r8]                 ; 022428B0 000098e5
	sub      r2, r4, #3               ; 022428B4 032044e2
	add      r0, r0, r6               ; 022428B8 060080e0
	str      r2, [r0, #0x57c]         ; 022428BC 7c2580e5
	ldr      r0, [r8]                 ; 022428C0 000098e5
	add      r1, r0, r6               ; 022428C4 061080e0
	ldr      r0, [r1, #0x57c]         ; 022428C8 7c0591e5
	str      r0, [r1, #0x578]         ; 022428CC 780581e5
.loc_022428D0:
	ldr      r1, [r8]                 ; 022428D0 001098e5
	add      r0, r5, #1               ; 022428D4 010085e2
	add      r1, r6, r1               ; 022428D8 011086e0
	add      r1, r1, r5, lsl #2       ; 022428DC 051181e0
	lsl      r0, r0, #0x10            ; 022428E0 0008a0e1
	asr      r5, r0, #0x10            ; 022428E4 4058a0e1
	str      r2, [r1, #0x568]         ; 022428E8 682581e5
	cmp      r5, #4                   ; 022428EC 040055e3
	blt      .loc_022428D0            ; 022428F0 f6ffffba
	mov      r0, #0x34                ; 022428F4 3400a0e3
	mul      r1, r7, r0               ; 022428F8 970001e0
	ldr      r4, [pc, #0xd4]          ; 022428FC d4409fe5
	mov      r0, #0                   ; 02242900 0000a0e3
	ldr      r5, [r4]                 ; 02242904 005094e5
	add      r3, r7, #1               ; 02242908 013087e2
	add      r5, r5, r1               ; 0224290C 015085e0
	str      r0, [r5, #0x58c]         ; 02242910 8c0585e5
	ldr      r5, [r4]                 ; 02242914 005094e5
	sub      r6, r0, #0x100           ; 02242918 016c40e2
	add      r5, r5, r1               ; 0224291C 015085e0
	str      r6, [r5, #0x594]         ; 02242920 946585e5
	ldr      r5, [r4]                 ; 02242924 005094e5
	lsl      r3, r3, #0x10            ; 02242928 0338a0e1
	add      r6, r5, r1               ; 0224292C 016085e0
	ldr      r5, [r6, #0x594]         ; 02242930 945596e5
	str      r5, [r6, #0x590]         ; 02242934 905586e5
	ldr      r5, [r4]                 ; 02242938 005094e5
	add      r1, r5, r1               ; 0224293C 011085e0
	add      r1, r1, #0x500           ; 02242940 051c81e2
	strh     r2, [r1, #0x98]          ; 02242944 b829c1e1
	ldr      r1, [r4]                 ; 02242948 001094e5
	add      r1, r1, r7, lsl #1       ; 0224294C 871081e0
	add      r1, r1, #0x600           ; 02242950 061c81e2
	asr      r7, r3, #0x10            ; 02242954 4378a0e1
	strh     r0, [r1, #0xec]          ; 02242958 bc0ec1e1
	cmp      r7, #7                   ; 0224295C 070057e3
	blt      .loc_02242884            ; 02242960 c7ffffba
	ldr      r0, [pc, #0x70]          ; 02242964 70009fe5
	mov      r1, #0x200               ; 02242968 021ca0e3
	ldr      r0, [r0]                 ; 0224296C 000090e5
	mov      r2, #4                   ; 02242970 0420a0e3
	bl       HeapAlloc                ; 02242974 5497f7eb
	movs     r4, r0                   ; 02242978 0040b0e1
	beq      .loc_02242984            ; 0224297C 0000000a
	bl       AllocCountInc            ; 02242980 e4ddf8eb
.loc_02242984:
	ldr      r1, [pc, #0x4c]          ; 02242984 4c109fe5
	mov      r3, #0                   ; 02242988 0030a0e3
	ldr      r0, [r1]                 ; 0224298C 000091e5
	sub      r2, r3, #1               ; 02242990 012043e2
	str      r4, [r0, #0x700]         ; 02242994 004780e5
	ldr      r0, [r1]                 ; 02242998 000091e5
	add      r0, r0, #0x700           ; 0224299C 070c80e2
	strh     r3, [r0, #6]             ; 022429A0 b630c0e1
	ldr      r0, [r1]                 ; 022429A4 000091e5
	add      r0, r0, #0x700           ; 022429A8 070c80e2
	strh     r2, [r0, #8]             ; 022429AC b820c0e1
	ldr      r0, [r1]                 ; 022429B0 000091e5
	add      r0, r0, #0x700           ; 022429B4 070c80e2
	strh     r3, [r0, #0xa]           ; 022429B8 ba30c0e1
	ldr      r0, [r1]                 ; 022429BC 000091e5
	add      r0, r0, #0x700           ; 022429C0 070c80e2
	strh     r3, [r0, #0xc]           ; 022429C4 bc30c0e1
	ldr      r0, [r1]                 ; 022429C8 000091e5
	add      r0, r0, #0x700           ; 022429CC 070c80e2
	strh     r3, [r0, #0xe]           ; 022429D0 be30c0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 022429D4 f081bde8
	.word    0x0225F900          ; 022429D8
	.word    0x02173614          ; 022429DC


BattleSub_022429E0::
; Uses multiply instructions
; Contains a loop
; arm at 0x022429E0, 0x114 bytes
; calls: BattleSub_022423B8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 022429E0 f8402de9
	ldr      r0, [pc, #0x100]         ; 022429E4 00019fe5
	mov      r6, #0                   ; 022429E8 0060a0e3
	ldr      r1, [r0]                 ; 022429EC 001090e5
	mov      r0, r6                   ; 022429F0 0600a0e1
	add      r1, r1, #0x144           ; 022429F4 511f81e2
	add      r2, r1, #0x400           ; 022429F8 012b81e2
	mov      r1, #2                   ; 022429FC 0210a0e3
	bl       Sub_020CA888             ; 02242A00 a01ffaeb
.loc_02242A04:
	mov      r0, #0x34                ; 02242A04 3400a0e3
	mul      r7, r6, r0               ; 02242A08 960007e0
	ldr      r4, [pc, #0xd8]          ; 02242A0C d8409fe5
	ldr      r0, [r4]                 ; 02242A10 000094e5
	add      r0, r0, #0x580           ; 02242A14 160d80e2
	add      r0, r0, r7               ; 02242A18 070080e0
	bl       Sub_020CA8C8             ; 02242A1C a91ffaeb
	ldr      r0, [r4]                 ; 02242A20 000094e5
	add      r0, r0, #0x184           ; 02242A24 610f80e2
	add      r0, r0, #0x400           ; 02242A28 010b80e2
	add      r0, r0, r7               ; 02242A2C 070080e0
	bl       Sub_020CA8C8             ; 02242A30 a41ffaeb
	ldr      r0, [r4]                 ; 02242A34 000094e5
	add      r0, r0, #0x188           ; 02242A38 620f80e2
	add      r0, r0, #0x400           ; 02242A3C 010b80e2
	add      r0, r0, r7               ; 02242A40 070080e0
	bl       Sub_020CA8C8             ; 02242A44 9f1ffaeb
	ldr      r0, [r4]                 ; 02242A48 000094e5
	add      r0, r0, #0x178           ; 02242A4C 5e0f80e2
	add      r0, r0, #0x400           ; 02242A50 010b80e2
	add      r0, r0, r7               ; 02242A54 070080e0
	bl       Sub_020CA9B0             ; 02242A58 d41ffaeb
	ldr      r0, [r4]                 ; 02242A5C 000094e5
	add      r0, r0, #0x17c           ; 02242A60 5f0f80e2
	add      r0, r0, #0x400           ; 02242A64 010b80e2
	add      r0, r0, r7               ; 02242A68 070080e0
	bl       Sub_020CA9B0             ; 02242A6C cf1ffaeb
	mov      r5, #0                   ; 02242A70 0050a0e3
.loc_02242A74:
	ldr      r0, [r4]                 ; 02242A74 000094e5
	add      r0, r0, #0x168           ; 02242A78 5a0f80e2
	add      r0, r0, #0x400           ; 02242A7C 010b80e2
	add      r0, r0, r7               ; 02242A80 070080e0
	add      r0, r0, r5, lsl #2       ; 02242A84 050180e0
	bl       Sub_020CA9D4             ; 02242A88 d11ffaeb
	add      r0, r5, #1               ; 02242A8C 010085e2
	lsl      r0, r0, #0x10            ; 02242A90 0008a0e1
	asr      r5, r0, #0x10            ; 02242A94 4058a0e1
	cmp      r5, #4                   ; 02242A98 040055e3
	blt      .loc_02242A74            ; 02242A9C f4ffffba
	add      r0, r6, #1               ; 02242AA0 010086e2
	lsl      r0, r0, #0x10            ; 02242AA4 0008a0e1
	asr      r6, r0, #0x10            ; 02242AA8 4068a0e1
	cmp      r6, #7                   ; 02242AAC 070056e3
	blt      .loc_02242A04            ; 02242AB0 d3ffffba
	mov      r0, #0                   ; 02242AB4 0000a0e3
	bl       BattleSub_022423B8       ; 02242AB8 3efeffeb
	ldr      r0, [pc, #0x28]          ; 02242ABC 28009fe5
	ldr      r0, [r0]                 ; 02242AC0 000090e5
	ldr      r4, [r0, #0x700]         ; 02242AC4 004790e5
	cmp      r4, #0                   ; 02242AC8 000054e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02242ACC f880bd08
	beq      .loc_02242AD8            ; 02242AD0 0000000a
	bl       AllocCountDec            ; 02242AD4 95ddf8eb
.loc_02242AD8:
	ldr      r0, [pc, #0x10]          ; 02242AD8 10009fe5
	mov      r1, r4                   ; 02242ADC 0410a0e1
	ldr      r0, [r0]                 ; 02242AE0 000090e5
	bl       HeapFree                 ; 02242AE4 0497f7eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02242AE8 f880bde8
	.word    0x0225F900          ; 02242AEC
	.word    0x02173614          ; 02242AF0


BattleSub_02242AF4::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02242AF4, 0xF8 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02242AF4 f8402de9
	mov      r7, r0                   ; 02242AF8 0070a0e1
	mov      r0, #0x34                ; 02242AFC 3400a0e3
	mul      r6, r7, r0               ; 02242B00 970006e0
	ldr      r4, [pc, #0xdc]          ; 02242B04 dc409fe5
	ldr      r0, [r4]                 ; 02242B08 000094e5
	add      r0, r0, #0x580           ; 02242B0C 160d80e2
	add      r0, r0, r6               ; 02242B10 060080e0
	bl       Sub_020CA8C8             ; 02242B14 6b1ffaeb
	ldr      r0, [r4]                 ; 02242B18 000094e5
	add      r0, r0, #0x184           ; 02242B1C 610f80e2
	add      r0, r0, #0x400           ; 02242B20 010b80e2
	add      r0, r0, r6               ; 02242B24 060080e0
	bl       Sub_020CA8C8             ; 02242B28 661ffaeb
	ldr      r0, [r4]                 ; 02242B2C 000094e5
	add      r0, r0, #0x188           ; 02242B30 620f80e2
	add      r0, r0, #0x400           ; 02242B34 010b80e2
	add      r0, r0, r6               ; 02242B38 060080e0
	bl       Sub_020CA8C8             ; 02242B3C 611ffaeb
	ldr      r0, [r4]                 ; 02242B40 000094e5
	add      r0, r0, #0x178           ; 02242B44 5e0f80e2
	add      r0, r0, #0x400           ; 02242B48 010b80e2
	add      r0, r0, r6               ; 02242B4C 060080e0
	bl       Sub_020CA9B0             ; 02242B50 961ffaeb
	ldr      r0, [r4]                 ; 02242B54 000094e5
	add      r0, r0, #0x17c           ; 02242B58 5f0f80e2
	add      r0, r0, #0x400           ; 02242B5C 010b80e2
	add      r0, r0, r6               ; 02242B60 060080e0
	bl       Sub_020CA9B0             ; 02242B64 911ffaeb
	mov      r5, #0                   ; 02242B68 0050a0e3
.loc_02242B6C:
	ldr      r0, [r4]                 ; 02242B6C 000094e5
	add      r0, r0, #0x168           ; 02242B70 5a0f80e2
	add      r0, r0, #0x400           ; 02242B74 010b80e2
	add      r0, r0, r6               ; 02242B78 060080e0
	add      r0, r0, r5, lsl #2       ; 02242B7C 050180e0
	bl       Sub_020CA9D4             ; 02242B80 931ffaeb
	add      r0, r5, #1               ; 02242B84 010085e2
	lsl      r0, r0, #0x10            ; 02242B88 0008a0e1
	asr      r5, r0, #0x10            ; 02242B8C 4058a0e1
	cmp      r5, #4                   ; 02242B90 040055e3
	blt      .loc_02242B6C            ; 02242B94 f4ffffba
	mov      r0, #0x34                ; 02242B98 3400a0e3
	mul      r5, r7, r0               ; 02242B9C 970005e0
	mov      r4, #0                   ; 02242BA0 0040a0e3
	ldr      r0, [pc, #0x3c]          ; 02242BA4 3c009fe5
	sub      r3, r4, #0x100           ; 02242BA8 013c44e2
	ldr      r2, [r0]                 ; 02242BAC 002090e5
	sub      r1, r4, #1               ; 02242BB0 011044e2
	add      r2, r2, r5               ; 02242BB4 052082e0
	str      r4, [r2, #0x58c]         ; 02242BB8 8c4582e5
	ldr      r2, [r0]                 ; 02242BBC 002090e5
	add      r2, r2, r5               ; 02242BC0 052082e0
	str      r3, [r2, #0x590]         ; 02242BC4 903582e5
	ldr      r2, [r0]                 ; 02242BC8 002090e5
	add      r2, r2, r5               ; 02242BCC 052082e0
	str      r3, [r2, #0x594]         ; 02242BD0 943582e5
	ldr      r0, [r0]                 ; 02242BD4 000090e5
	add      r0, r0, r5               ; 02242BD8 050080e0
	add      r0, r0, #0x500           ; 02242BDC 050c80e2
	strh     r1, [r0, #0x98]          ; 02242BE0 b819c0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02242BE4 f880bde8
	.word    0x0225F900          ; 02242BE8


BattleSub_02242BEC::
; Uses multiply instructions
; Contains a loop
; arm at 0x02242BEC, 0xE0 bytes
; calls: BattleSub_0223E8F0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02242BEC 38402de9
	mvn      r4, #0                   ; 02242BF0 0040e0e3
	ldr      r2, [pc, #0xcc]          ; 02242BF4 cc209fe5
	mov      r5, #0                   ; 02242BF8 0050a0e3
	sub      r3, r4, #0xff            ; 02242BFC ff3044e2
.loc_02242C00:
	ldr      r0, [r2]                 ; 02242C00 000092e5
	add      r1, r5, #1               ; 02242C04 011085e2
	add      r0, r0, r5, lsl #1       ; 02242C08 850080e0
	add      r0, r0, #0x600           ; 02242C0C 060c80e2
	strh     r4, [r0, #0xd4]          ; 02242C10 b44dc0e1
	ldr      r0, [r2]                 ; 02242C14 000092e5
	lsl      r1, r1, #0x10            ; 02242C18 0118a0e1
	add      r0, r0, r5, lsl #1       ; 02242C1C 850080e0
	add      r0, r0, #0x600           ; 02242C20 060c80e2
	asr      r5, r1, #0x10            ; 02242C24 4158a0e1
	strh     r3, [r0, #0xe0]          ; 02242C28 b03ec0e1
	cmp      r5, #6                   ; 02242C2C 060055e3
	blt      .loc_02242C00            ; 02242C30 f2ffffba
	mov      r2, #0                   ; 02242C34 0020a0e3
	ldr      ip, [pc, #0x88]          ; 02242C38 88c09fe5
	mov      r0, r2                   ; 02242C3C 0200a0e1
	mov      r3, #0x34                ; 02242C40 3430a0e3
.loc_02242C44:
	smulbb   r5, r0, r3               ; 02242C44 800365e1
	ldr      lr, [ip]                 ; 02242C48 00e09ce5
	add      r4, lr, r5               ; 02242C4C 05408ee0
	ldr      r1, [r4, #0x58c]         ; 02242C50 8c1594e5
	cmp      r1, #0                   ; 02242C54 000051e3
	beq      .loc_02242C98            ; 02242C58 0e00000a
	ldr      r1, [r4, #0x594]         ; 02242C5C 941594e5
	cmp      r1, #0xb0                ; 02242C60 b00051e3
	bgt      .loc_02242C98            ; 02242C64 0b0000ca
	add      r1, lr, r2, lsl #1       ; 02242C68 82108ee0
	add      r1, r1, #0x600           ; 02242C6C 061c81e2
	strh     r0, [r1, #0xd4]          ; 02242C70 b40dc1e1
	ldr      lr, [ip]                 ; 02242C74 00e09ce5
	add      r1, r2, #1               ; 02242C78 011082e2
	add      r4, lr, r5               ; 02242C7C 05408ee0
	add      lr, lr, r2, lsl #1       ; 02242C80 82e08ee0
	lsl      r2, r1, #0x10            ; 02242C84 0128a0e1
	ldr      r4, [r4, #0x594]         ; 02242C88 944594e5
	add      r1, lr, #0x600           ; 02242C8C 061c8ee2
	strh     r4, [r1, #0xe0]          ; 02242C90 b04ec1e1
	asr      r2, r2, #0x10            ; 02242C94 4228a0e1
.loc_02242C98:
	add      r0, r0, #1               ; 02242C98 010080e2
	lsl      r0, r0, #0x10            ; 02242C9C 0008a0e1
	asr      r0, r0, #0x10            ; 02242CA0 4008a0e1
	cmp      r0, #6                   ; 02242CA4 060050e3
	blt      .loc_02242C44            ; 02242CA8 e5ffffba
	ldr      r0, [pc, #0x14]          ; 02242CAC 14009fe5
	ldr      r1, [r0]                 ; 02242CB0 001090e5
	add      r0, r1, #0x2d4           ; 02242CB4 b50f81e2
	add      r0, r0, #0x400           ; 02242CB8 010b80e2
	add      r1, r1, #0x6e0           ; 02242CBC 6e1e81e2
	bl       BattleSub_0223E8F0       ; 02242CC0 0aefffeb
	pop      {r3, r4, r5, pc}         ; 02242CC4 3880bde8
	.word    0x0225F900          ; 02242CC8


BattleSub_02242CCC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02242CCC, 0x94 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 02242CCC 30402de9
	sub      sp, sp, #0xc             ; 02242CD0 0cd04de2
	; ptr 0x0225F0AC
	ldr      r2, [pc, #0x7c]          ; 02242CD4 7c209fe5
	ldr      r1, [pc, #0x7c]          ; 02242CD8 7c109fe5
	ldrh     r5, [r2]                 ; 02242CDC b050d2e1
	ldrh     r4, [r2, #2]             ; 02242CE0 b240d2e1
	ldrh     lr, [r2, #4]             ; 02242CE4 b4e0d2e1
	ldrh     ip, [r2, #6]             ; 02242CE8 b6c0d2e1
	ldrh     r3, [r2, #8]             ; 02242CEC b830d2e1
	ldrh     r2, [r2, #0xa]           ; 02242CF0 ba20d2e1
	strh     r4, [sp, #2]             ; 02242CF4 b240cde1
	ldr      r1, [r1]                 ; 02242CF8 001091e5
	strh     r5, [sp]                 ; 02242CFC b050cde1
	strh     lr, [sp, #4]             ; 02242D00 b4e0cde1
	strh     ip, [sp, #6]             ; 02242D04 b6c0cde1
	strh     r3, [sp, #8]             ; 02242D08 b830cde1
	strh     r2, [sp, #0xa]           ; 02242D0C ba20cde1
	mov      r4, #0                   ; 02242D10 0040a0e3
.loc_02242D14:
	add      r2, r1, r4, lsl #1       ; 02242D14 842081e0
	add      r2, r2, #0x600           ; 02242D18 062c82e2
	ldrsh    r2, [r2, #0xd4]          ; 02242D1C f42dd2e1
	lsl      r3, r4, #1               ; 02242D20 8430a0e1
	cmp      r0, r2                   ; 02242D24 020050e1
	addeq    r0, sp, #0               ; 02242D28 00008d02
	addeq    sp, sp, #0xc             ; 02242D2C 0cd08d02
	ldrsheq  r0, [r0, r3]             ; 02242D30 f3009001
	popeq    {r4, r5, pc}             ; 02242D34 3080bd08
	add      r2, r4, #1               ; 02242D38 012084e2
	lsl      r2, r2, #0x10            ; 02242D3C 0228a0e1
	asr      r4, r2, #0x10            ; 02242D40 4248a0e1
	cmp      r4, #6                   ; 02242D44 060054e3
	blt      .loc_02242D14            ; 02242D48 f1ffffba
	mov      r0, #0                   ; 02242D4C 0000a0e3
	add      sp, sp, #0xc             ; 02242D50 0cd08de2
	pop      {r4, r5, pc}             ; 02242D54 3080bde8
	.word    0x0225F0AC          ; 02242D58
	.word    0x0225F900          ; 02242D5C


TurnSub_02242D60::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02242D60, 0x74 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02242D60 38402de9
	ldr      r0, [pc, #0x64]          ; 02242D64 64009fe5
	mov      r5, #0                   ; 02242D68 0050a0e3
	ldr      r1, [r0]                 ; 02242D6C 001090e5
	mov      r4, r5                   ; 02242D70 0540a0e1
	mov      r0, #0x200               ; 02242D74 020ca0e3
	mov      r3, #0x34                ; 02242D78 3430a0e3
	mvn      ip, #0                   ; 02242D7C 00c0e0e3
.loc_02242D80:
	smlabb   lr, r4, r3, r1           ; 02242D80 84130ee1
	ldr      r2, [lr, #0x580]         ; 02242D84 80259ee5
	cmp      r2, ip                   ; 02242D88 0c0052e1
	beq      .loc_02242DB0            ; 02242D8C 0700000a
	ldr      r2, [lr, #0x594]         ; 02242D90 94259ee5
	lsl      r2, r2, #0x10            ; 02242D94 0228a0e1
	cmp      r0, r2, asr #16          ; 02242D98 420850e1
	asr      r2, r2, #0x10            ; 02242D9C 4228a0e1
	movgt    r0, r2                   ; 02242DA0 0200a0c1
	add      r2, r5, #1               ; 02242DA4 012085e2
	lsl      r2, r2, #0x10            ; 02242DA8 0228a0e1
	asr      r5, r2, #0x10            ; 02242DAC 4258a0e1
.loc_02242DB0:
	add      r2, r4, #1               ; 02242DB0 012084e2
	lsl      r2, r2, #0x10            ; 02242DB4 0228a0e1
	asr      r4, r2, #0x10            ; 02242DB8 4248a0e1
	cmp      r4, #6                   ; 02242DBC 060054e3
	blt      .loc_02242D80            ; 02242DC0 eeffffba
	cmp      r5, #0                   ; 02242DC4 000055e3
	moveq    r0, #0                   ; 02242DC8 0000a003
	pop      {r3, r4, r5, pc}         ; 02242DCC 3880bde8
	.word    0x0225F900          ; 02242DD0


BattleSub_02242DD4::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02242DD4, 0x26C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02242DD4 f04f2de9
	sub      sp, sp, #0x34            ; 02242DD8 34d04de2
	; ptr 0x0225F0CC
	ldr      r4, [pc, #0x254]         ; 02242DDC 54429fe5
	mov      sl, r0                   ; 02242DE0 00a0a0e1
	ldm      r4!, {r0, r1, r2, r3}    ; 02242DE4 0f00b4e8
	add      r5, sp, #0               ; 02242DE8 00508de2
	stm      r5!, {r0, r1, r2, r3}    ; 02242DEC 0f00a5e8
	ldm      r4!, {r0, r1, r2, r3}    ; 02242DF0 0f00b4e8
	stm      r5!, {r0, r1, r2, r3}    ; 02242DF4 0f00a5e8
	ldm      r4!, {r0, r1, r2, r3}    ; 02242DF8 0f00b4e8
	stm      r5!, {r0, r1, r2, r3}    ; 02242DFC 0f00a5e8
	ldr      r0, [r4]                 ; 02242E00 000094e5
	mov      r4, #0x34                ; 02242E04 3440a0e3
	mul      r8, sl, r4               ; 02242E08 9a0408e0
	ldr      fp, [pc, #0x228]         ; 02242E0C 28b29fe5
	str      r0, [r5]                 ; 02242E10 000085e5
	ldr      r0, [fp]                 ; 02242E14 00009be5
	cmp      sl, #6                   ; 02242E18 06005ae3
	add      r1, r0, r8               ; 02242E1C 081080e0
	add      r1, r1, #0x500           ; 02242E20 051c81e2
	bne      .loc_02242E44            ; 02242E24 0600001a
	ldrsh    r1, [r1, #0x98]          ; 02242E28 f819d1e1
	cmp      r1, #6                   ; 02242E2C 060051e3
	sublt    r5, r4, #0x54            ; 02242E30 545044b2
	sublt    r6, r4, #0x44            ; 02242E34 446044b2
	subge    r5, r4, #0x4c            ; 02242E38 4c5044a2
	subge    r6, r4, #0x44            ; 02242E3C 446044a2
	b        .loc_02242E5C            ; 02242E40 050000ea
.loc_02242E44:
	ldrsh    r1, [r1, #0x98]          ; 02242E44 f819d1e1
	cmp      r1, #6                   ; 02242E48 060051e3
	sublt    r5, r4, #0x54            ; 02242E4C 545044b2
	sublt    r6, r4, #0x4c            ; 02242E50 4c6044b2
	subge    r5, r4, #0x4c            ; 02242E54 4c5044a2
	movge    r6, r5                   ; 02242E58 0560a0a1
.loc_02242E5C:
	add      r1, r0, sl, lsl #1       ; 02242E5C 8a1080e0
	add      r1, r1, #0x600           ; 02242E60 061c81e2
	ldrsh    r1, [r1, #0xec]          ; 02242E64 fc1ed1e1
	lsl      r2, sl, #1               ; 02242E68 8a20a0e1
	mul      sb, sl, r4               ; 02242E6C 9a0409e0
	cmp      r1, #0                   ; 02242E70 000051e3
	addne    r0, r0, #0x2ec           ; 02242E74 bb0f8012
	addne    r1, r0, #0x400           ; 02242E78 011b8012
	ldrshne  r0, [r1, r2]             ; 02242E7C f2009111
	subne    r0, r0, #1               ; 02242E80 01004012
	strhne   r0, [r1, r2]             ; 02242E84 b2008111
	ldr      r1, [fp]                 ; 02242E88 00109be5
	add      r0, r1, sl, lsl #1       ; 02242E8C 8a0081e0
	add      r0, r0, #0x600           ; 02242E90 060c80e2
	ldrsh    r7, [r0, #0xec]          ; 02242E94 fc7ed0e1
	add      r0, sp, #0               ; 02242E98 00008de2
	add      r2, r1, sb               ; 02242E9C 092081e0
	add      r3, r1, #0x580           ; 02242EA0 163d81e2
	ldr      r1, [r2, #0x590]         ; 02242EA4 901592e5
	ldr      r7, [r0, r7, lsl #2]     ; 02242EA8 077190e7
	ldr      r2, [r2, #0x594]         ; 02242EAC 942592e5
	add      r0, r3, sb               ; 02242EB0 090083e0
	add      r1, r7, r1               ; 02242EB4 011087e0
	bl       Sub_020CA8EC             ; 02242EB8 8b1efaeb
	ldr      r0, [fp]                 ; 02242EBC 00009be5
	add      r2, r0, sb               ; 02242EC0 092080e0
	ldr      r1, [r2, #0x590]         ; 02242EC4 901592e5
	add      r0, r0, #0x184           ; 02242EC8 610f80e2
	ldr      r2, [r2, #0x594]         ; 02242ECC 942592e5
	add      r0, r0, #0x400           ; 02242ED0 010b80e2
	add      r0, r0, sb               ; 02242ED4 090080e0
	add      r1, r7, r1               ; 02242ED8 011087e0
	sub      r2, r2, #0x10            ; 02242EDC 102042e2
	bl       Sub_020CA8EC             ; 02242EE0 811efaeb
	ldr      r1, [fp]                 ; 02242EE4 00109be5
	add      r0, r1, #0x188           ; 02242EE8 620f81e2
	add      r2, r1, sb               ; 02242EEC 092081e0
	ldr      r1, [r2, #0x590]         ; 02242EF0 901592e5
	ldr      r2, [r2, #0x594]         ; 02242EF4 942592e5
	add      r0, r0, #0x400           ; 02242EF8 010b80e2
	add      r1, r1, #0x10            ; 02242EFC 101081e2
	add      r0, r0, sb               ; 02242F00 090080e0
	add      r1, r7, r1               ; 02242F04 011087e0
	sub      r2, r2, #0x20            ; 02242F08 202042e2
	bl       Sub_020CA8EC             ; 02242F0C 761efaeb
	ldr      r2, [fp]                 ; 02242F10 00209be5
	sub      r1, r4, #0x35            ; 02242F14 351044e2
	add      r0, r2, sb               ; 02242F18 090082e0
	ldr      r0, [r0, #0x578]         ; 02242F1C 780590e5
	cmp      r0, r1                   ; 02242F20 010050e1
	beq      .loc_02242F44            ; 02242F24 0600000a
	mla      r2, sl, r4, r2           ; 02242F28 9a2422e0
	ldr      r1, [r2, #0x590]         ; 02242F2C 901592e5
	ldr      r2, [r2, #0x594]         ; 02242F30 942592e5
	add      r1, r1, #0x40            ; 02242F34 401081e2
	add      r1, r7, r1               ; 02242F38 011087e0
	add      r2, r5, r2               ; 02242F3C 022085e0
	bl       Sub_0209ADD4             ; 02242F40 a35ff9eb
.loc_02242F44:
	ldr      r5, [pc, #0xf0]          ; 02242F44 f0509fe5
	mov      r4, #0x34                ; 02242F48 3440a0e3
	ldr      r2, [r5]                 ; 02242F4C 002095e5
	add      r1, r2, r8               ; 02242F50 081082e0
	add      r0, r1, #0x500           ; 02242F54 050c81e2
	ldrsh    r0, [r0, #0x98]          ; 02242F58 f809d0e1
	cmp      r0, #6                   ; 02242F5C 060050e3
	bge      .loc_02242F8C            ; 02242F60 090000aa
	ldr      r0, [r1, #0x57c]         ; 02242F64 7c0591e5
	cmn      r0, #1                   ; 02242F68 010070e3
	beq      .loc_02242F8C            ; 02242F6C 0600000a
	mla      r2, sl, r4, r2           ; 02242F70 9a2422e0
	ldr      r1, [r2, #0x590]         ; 02242F74 901592e5
	ldr      r2, [r2, #0x594]         ; 02242F78 942592e5
	add      r1, r1, #0x40            ; 02242F7C 401081e2
	add      r1, r7, r1               ; 02242F80 011087e0
	add      r2, r6, r2               ; 02242F84 022086e0
	bl       Sub_0209ADD4             ; 02242F88 915ff9eb
.loc_02242F8C:
	ldr      r1, [r5]                 ; 02242F8C 001095e5
	add      r0, r1, r8               ; 02242F90 080081e0
	ldr      r0, [r0, #0x568]         ; 02242F94 680590e5
	cmn      r0, #1                   ; 02242F98 010070e3
	cmpne    sl, #6                   ; 02242F9C 06005a13
	beq      .loc_02242FC0            ; 02242FA0 0600000a
	mla      r2, sl, r4, r1           ; 02242FA4 9a1422e0
	ldr      r1, [r2, #0x590]         ; 02242FA8 901592e5
	ldr      r2, [r2, #0x594]         ; 02242FAC 942592e5
	add      r1, r1, #0x20            ; 02242FB0 201081e2
	add      r1, r7, r1               ; 02242FB4 011087e0
	sub      r2, r2, #0x10            ; 02242FB8 102042e2
	bl       Sub_0208D814             ; 02242FBC 142af9eb
.loc_02242FC0:
	cmp      sl, #6                   ; 02242FC0 06005ae3
	addne    sp, sp, #0x34            ; 02242FC4 34d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02242FC8 f08fbd18
	ldr      r1, [r5]                 ; 02242FCC 001095e5
	add      r0, r1, r8               ; 02242FD0 080081e0
	ldr      r0, [r0, #0x56c]         ; 02242FD4 6c0590e5
	cmn      r0, #1                   ; 02242FD8 010070e3
	beq      .loc_02242FFC            ; 02242FDC 0600000a
	mla      r2, sl, r4, r1           ; 02242FE0 9a1422e0
	ldr      r1, [r2, #0x590]         ; 02242FE4 901592e5
	ldr      r2, [r2, #0x594]         ; 02242FE8 942592e5
	add      r1, r1, #0x36            ; 02242FEC 361081e2
	add      r1, r7, r1               ; 02242FF0 011087e0
	sub      r2, r2, #0x18            ; 02242FF4 182042e2
	bl       Sub_0208D814             ; 02242FF8 052af9eb
.loc_02242FFC:
	ldr      r1, [r5]                 ; 02242FFC 001095e5
	add      r0, r1, r8               ; 02243000 080081e0
	ldr      r0, [r0, #0x570]         ; 02243004 700590e5
	cmn      r0, #1                   ; 02243008 010070e3
	addeq    sp, sp, #0x34            ; 0224300C 34d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02243010 f08fbd08
	mla      r2, sl, r4, r1           ; 02243014 9a1422e0
	ldr      r1, [r2, #0x590]         ; 02243018 901592e5
	ldr      r2, [r2, #0x594]         ; 0224301C 942592e5
	add      r1, r1, #0x36            ; 02243020 361081e2
	add      r1, r7, r1               ; 02243024 011087e0
	sub      r2, r2, #8               ; 02243028 082042e2
	bl       Sub_0208D814             ; 0224302C f829f9eb
	add      sp, sp, #0x34            ; 02243030 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02243034 f08fbde8
	.word    0x0225F0CC          ; 02243038
	.word    0x0225F900          ; 0224303C


BattleDrawStatPair::
; References strings: "%4d %4d"
; Uses multiply instructions
; arm at 0x02243040, 0x4D4 bytes
; calls: UnitGetMood, Sub_0223F0E0, Sub_0223F138, UnitGetName
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02243040 f8432de9
	sub      sp, sp, #0x38            ; 02243044 38d04de2
	ldr      r6, [pc, #0x488]         ; 02243048 88649fe5
	mvn      r7, #0                   ; 0224304C 0070e0e3
	ldr      r1, [r6]                 ; 02243050 001096e5
	mov      r5, #1                   ; 02243054 0150a0e3
	ldr      r0, [r1, #0x544]         ; 02243058 440591e5
	mov      r4, #0                   ; 0224305C 0040a0e3
	cmp      r0, r7                   ; 02243060 070050e1
	bne      .loc_022430C8            ; 02243064 1700001a
	sub      r0, r7, #0x67            ; 02243068 670047e2
	str      r0, [r1, #0x550]         ; 0224306C 500581e5
	ldr      r0, [r6]                 ; 02243070 000096e5
	mov      r1, #0xc0                ; 02243074 c010a0e3
	str      r1, [r0, #0x554]         ; 02243078 541580e5
	ldr      r1, [r6]                 ; 0224307C 001096e5
	add      r8, sp, #0x14            ; 02243080 14808de2
	ldr      r0, [r1, #0x550]         ; 02243084 500591e5
	mov      r3, r4                   ; 02243088 0430a0e1
	str      r0, [sp]                 ; 0224308C 00008de5
	ldr      r1, [r1, #0x554]         ; 02243090 541591e5
	mov      r0, r8                   ; 02243094 0800a0e1
	str      r1, [sp, #4]             ; 02243098 04108de5
	mov      r1, r5                   ; 0224309C 0510a0e1
	mov      r2, #0x22                ; 022430A0 2220a0e3
	bl       Sub_020CA7AC             ; 022430A4 c01dfaeb
	stm      sp, {r4, r8}             ; 022430A8 10018de8
	ldr      r0, [r6]                 ; 022430AC 000096e5
	ldr      r1, [pc, #0x424]         ; 022430B0 24149fe5
	add      r0, r0, #0x144           ; 022430B4 510f80e2
	mov      r2, r4                   ; 022430B8 0420a0e1
	add      r0, r0, #0x400           ; 022430BC 010b80e2
	mov      r3, #4                   ; 022430C0 0430a0e3
	bl       Sub_020CA7D4             ; 022430C4 c21dfaeb
.loc_022430C8:
	ldr      r1, [r6]                 ; 022430C8 001096e5
	ldr      r0, [r1, #0x6b8]         ; 022430CC b80691e5
	cmp      r0, r7                   ; 022430D0 070050e1
	addne    sp, sp, #0x38            ; 022430D4 38d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 022430D8 f883bd18
	ldr      r0, [r1, #0x6c8]         ; 022430DC c80691e5
	add      r7, sp, #0x14            ; 022430E0 14708de2
	str      r0, [sp]                 ; 022430E4 00008de5
	ldr      r1, [r1, #0x6cc]         ; 022430E8 cc1691e5
	mov      r0, r7                   ; 022430EC 0700a0e1
	str      r1, [sp, #4]             ; 022430F0 04108de5
	mov      r2, r5                   ; 022430F4 0520a0e1
	mov      r3, r4                   ; 022430F8 0430a0e1
	mov      r1, #0x21                ; 022430FC 2110a0e3
	bl       Sub_020CA7AC             ; 02243100 a91dfaeb
	ldr      r1, [r6]                 ; 02243104 001096e5
	add      r0, r1, #0x600           ; 02243108 060c81e2
	ldrsh    r0, [r0, #0xd0]          ; 0224310C f00dd0e1
	cmp      r0, #6                   ; 02243110 060050e3
	add      r0, r1, #0x2b8           ; 02243114 ae0f81e2
	bge      .loc_02243124            ; 02243118 010000aa
	ldr      r1, [pc, #0x3bc]         ; 0224311C bc139fe5
	b        .loc_02243128            ; 02243120 000000ea
.loc_02243124:
	ldr      r1, [pc, #0x3b8]         ; 02243124 b8139fe5
.loc_02243128:
	mov      r2, r4                   ; 02243128 0420a0e1
	mov      r3, r5                   ; 0224312C 0530a0e1
	add      r0, r0, #0x400           ; 02243130 010b80e2
	stm      sp, {r4, r7}             ; 02243134 90008de8
	bl       Sub_020CA7D4             ; 02243138 a51dfaeb
	ldr      r7, [r6]                 ; 0224313C 007096e5
	ldr      r1, [pc, #0x3a0]         ; 02243140 a0139fe5
	add      r0, r7, #0x600           ; 02243144 060c87e2
	ldrsh    r0, [r0, #0xd0]          ; 02243148 f00dd0e1
	mov      r5, #0x114               ; 0224314C 455fa0e3
	smlabb   r0, r0, r5, r1           ; 02243150 801500e1
	bl       UnitGetMood              ; 02243154 d8edffeb
	ldr      r1, [r7, #0x6c8]         ; 02243158 c81697e5
	mov      r8, #0x20                ; 0224315C 2080a0e3
	str      r1, [sp]                 ; 02243160 00108de5
	ldr      r1, [r7, #0x6cc]         ; 02243164 cc1697e5
	mov      r7, #1                   ; 02243168 0170a0e3
	sub      r2, r1, #0x10            ; 0224316C 102041e2
	str      r2, [sp, #4]             ; 02243170 04208de5
	add      sb, sp, #0x14            ; 02243174 14908de2
	mov      r3, r0                   ; 02243178 0030a0e1
	mov      r0, sb                   ; 0224317C 0900a0e1
	mov      r1, r8                   ; 02243180 0810a0e1
	mov      r2, r7                   ; 02243184 0720a0e1
	bl       Sub_020CA7AC             ; 02243188 871dfaeb
	stm      sp, {r4, sb}             ; 0224318C 10028de8
	ldr      r0, [r6]                 ; 02243190 000096e5
	ldr      r1, [pc, #0x350]         ; 02243194 50139fe5
	add      r0, r0, #0x2bc           ; 02243198 af0f80e2
	add      r0, r0, #0x400           ; 0224319C 010b80e2
	mov      r2, r4                   ; 022431A0 0420a0e1
	mov      r3, r4                   ; 022431A4 0430a0e1
	bl       Sub_020CA7D4             ; 022431A8 891dfaeb
	mov      r1, r8                   ; 022431AC 0810a0e1
	ldr      r8, [r6]                 ; 022431B0 008096e5
	mov      r0, sb                   ; 022431B4 0900a0e1
	ldr      r3, [r8, #0x6c8]         ; 022431B8 c83698e5
	mov      r2, r7                   ; 022431BC 0720a0e1
	str      r3, [sp]                 ; 022431C0 00308de5
	ldr      r8, [r8, #0x6cc]         ; 022431C4 cc8698e5
	mov      r3, r4                   ; 022431C8 0430a0e1
	sub      r8, r8, #0x10            ; 022431CC 108048e2
	str      r8, [sp, #4]             ; 022431D0 04808de5
	bl       Sub_020CA7AC             ; 022431D4 741dfaeb
	ldr      r3, [r6]                 ; 022431D8 003096e5
	rsb      r2, r7, #0x10000         ; 022431DC 012867e2
	add      r0, r3, #0x600           ; 022431E0 060c83e2
	ldrsh    r1, [r0, #0xd0]          ; 022431E4 f01dd0e1
	ldr      r0, [pc, #0x300]         ; 022431E8 00039fe5
	smulbb   r1, r1, r5               ; 022431EC 810561e1
	ldrh     r1, [r0, r1]             ; 022431F0 b11090e1
	cmp      r1, r2                   ; 022431F4 020051e1
	beq      .loc_02243210            ; 022431F8 0400000a
	add      r0, r3, #0x6c0           ; 022431FC 1b0d83e2
	mov      r2, r4                   ; 02243200 0420a0e1
	mov      r3, #5                   ; 02243204 0530a0e3
	stm      sp, {r4, sb}             ; 02243208 10028de8
	bl       Sub_020CA7D4             ; 0224320C 701dfaeb
.loc_02243210:
	ldr      r5, [pc, #0x2c0]         ; 02243210 c0529fe5
	mov      r7, #0                   ; 02243214 0070a0e3
	ldr      r1, [r5]                 ; 02243218 001095e5
	mov      r6, #4                   ; 0224321C 0460a0e3
	add      r0, r1, #0x600           ; 02243220 060c81e2
	ldr      r2, [r1, #0x6cc]         ; 02243224 cc2691e5
	ldrsh    r3, [r0, #0xd0]          ; 02243228 f03dd0e1
	sub      r0, r2, #0x20            ; 0224322C 200042e2
	mov      r4, #0x114               ; 02243230 454fa0e3
	str      r0, [sp]                 ; 02243234 00008de5
	mov      sb, #0x1f                ; 02243238 1f90a0e3
	str      sb, [sp, #4]             ; 0224323C 04908de5
	mov      r8, #1                   ; 02243240 0180a0e3
	smulbb   r3, r3, r4               ; 02243244 830463e1
	ldr      r0, [pc, #0x2a4]         ; 02243248 a4029fe5
	str      r8, [sp, #8]             ; 0224324C 08808de5
	ldr      r2, [r0, r3]             ; 02243250 032090e7
	ldr      r0, [pc, #0x29c]         ; 02243254 9c029fe5
	str      r2, [sp, #0xc]           ; 02243258 0c208de5
	ldr      r2, [r0, r3]             ; 0224325C 032090e7
	mov      r0, r7                   ; 02243260 0700a0e1
	str      r2, [sp, #0x10]          ; 02243264 10208de5
	ldr      r3, [r1, #0x6c8]         ; 02243268 c83691e5
	mov      r1, r7                   ; 0224326C 0710a0e1
	mov      r2, r6                   ; 02243270 0620a0e1
	add      r3, r3, #0x40            ; 02243274 403083e2
	bl       Sub_0223F0E0             ; 02243278 98efffeb
	ldr      r1, [r5]                 ; 0224327C 001095e5
	str      r0, [r1, #0x6b0]         ; 02243280 b00681e5
	ldr      r3, [r5]                 ; 02243284 003095e5
	add      r0, r3, #0x600           ; 02243288 060c83e2
	ldrsh    r1, [r0, #0xd0]          ; 0224328C f01dd0e1
	cmp      r1, #6                   ; 02243290 060051e3
	bge      .loc_022432E4            ; 02243294 120000aa
	ldr      r0, [r3, #0x6cc]         ; 02243298 cc0693e5
	smulbb   r4, r1, r4               ; 0224329C 810464e1
	sub      r0, r0, #0x10            ; 022432A0 100040e2
	stm      sp, {r0, sb}             ; 022432A4 01028de8
	ldr      r0, [pc, #0x24c]         ; 022432A8 4c029fe5
	str      r8, [sp, #8]             ; 022432AC 08808de5
	ldrsh    r2, [r0, r4]             ; 022432B0 f42090e1
	ldr      r1, [pc, #0x244]         ; 022432B4 44129fe5
	mov      r0, r7                   ; 022432B8 0700a0e1
	str      r2, [sp, #0xc]           ; 022432BC 0c208de5
	ldrsh    r4, [r1, r4]             ; 022432C0 f44091e1
	mov      r1, r8                   ; 022432C4 0810a0e1
	mov      r2, r6                   ; 022432C8 0620a0e1
	str      r4, [sp, #0x10]          ; 022432CC 10408de5
	ldr      r3, [r3, #0x6c8]         ; 022432D0 c83693e5
	add      r3, r3, #0x40            ; 022432D4 403083e2
	bl       Sub_0223F0E0             ; 022432D8 80efffeb
	ldr      r1, [r5]                 ; 022432DC 001095e5
	str      r0, [r1, #0x6b4]         ; 022432E0 b40681e5
.loc_022432E4:
	ldr      r6, [pc, #0x1ec]         ; 022432E4 ec619fe5
	mvn      r5, #0                   ; 022432E8 0050e0e3
	ldr      r1, [r6]                 ; 022432EC 001096e5
	mov      r4, #0x114               ; 022432F0 454fa0e3
	ldr      r0, [r1, #0x6a0]         ; 022432F4 a00691e5
	mov      r8, #1                   ; 022432F8 0180a0e3
	cmp      r0, r5                   ; 022432FC 050050e1
	mov      r7, #0                   ; 02243300 0070a0e3
	bne      .loc_022433C0            ; 02243304 2d00001a
	ldr      r0, [r1, #0x6c8]         ; 02243308 c80691e5
	mov      sb, #0x1f                ; 0224330C 1f90a0e3
	add      r0, r0, #0x40            ; 02243310 400080e2
	str      r0, [sp]                 ; 02243314 00008de5
	ldr      r0, [r1, #0x6cc]         ; 02243318 cc0691e5
	mov      r1, r8                   ; 0224331C 0810a0e1
	str      r0, [sp, #4]             ; 02243320 04008de5
	str      sb, [sp, #8]             ; 02243324 08908de5
	mov      r0, r7                   ; 02243328 0700a0e1
	str      r8, [sp, #0xc]           ; 0224332C 0c808de5
	mov      r2, #2                   ; 02243330 0220a0e3
	mov      r3, #4                   ; 02243334 0430a0e3
	bl       Sub_0223F138             ; 02243338 7eefffeb
	ldr      r1, [r6]                 ; 0224333C 001096e5
	str      r0, [r1, #0x6a0]         ; 02243340 a00681e5
	ldr      r0, [r6]                 ; 02243344 000096e5
	add      r0, r0, #0x600           ; 02243348 060c80e2
	ldrsh    r0, [r0, #0xd0]          ; 0224334C f00dd0e1
	bl       UnitGetName              ; 02243350 51efffeb
	mov      r1, r0                   ; 02243354 0010a0e1
	ldr      r0, [r6]                 ; 02243358 000096e5
	ldr      r0, [r0, #0x6a0]         ; 0224335C a00690e5
	bl       Sub_0208D950             ; 02243360 7a29f9eb
	mov      r0, r7                   ; 02243364 0700a0e1
	ldr      r7, [r6]                 ; 02243368 007096e5
	mov      r1, r8                   ; 0224336C 0810a0e1
	ldr      r3, [r7, #0x6c8]         ; 02243370 c83697e5
	mov      r2, r8                   ; 02243374 0820a0e1
	add      r3, r3, #0x40            ; 02243378 403083e2
	str      r3, [sp]                 ; 0224337C 00308de5
	ldr      r7, [r7, #0x6cc]         ; 02243380 cc7697e5
	mov      r3, #3                   ; 02243384 0330a0e3
	stmib    sp, {r7, sb}             ; 02243388 80028de9
	str      r8, [sp, #0xc]           ; 0224338C 0c808de5
	bl       Sub_0223F138             ; 02243390 68efffeb
	ldr      r2, [r6]                 ; 02243394 002096e5
	; ptr 0x0225F3C4
	ldr      r1, [pc, #0x164]         ; 02243398 64119fe5
	str      r0, [r2, #0x6ac]         ; 0224339C ac0682e5
	ldr      r2, [r6]                 ; 022433A0 002096e5
	ldr      r0, [r2, #0x6ac]         ; 022433A4 ac0692e5
	add      r2, r2, #0x600           ; 022433A8 062c82e2
	ldrsh    r3, [r2, #0xd0]          ; 022433AC f03dd2e1
	ldr      r2, [pc, #0x150]         ; 022433B0 50219fe5
	smulbb   r3, r3, r4               ; 022433B4 830463e1
	ldrb     r2, [r2, r3]             ; 022433B8 0320d2e7
	bl       Sub_0208D8E0             ; 022433BC 4729f9eb
.loc_022433C0:
	ldr      r2, [r6]                 ; 022433C0 002096e5
	add      r0, r2, #0x600           ; 022433C4 060c82e2
	ldrsh    r0, [r0, #0xd0]          ; 022433C8 f00dd0e1
	cmp      r0, #6                   ; 022433CC 060050e3
	addge    sp, sp, #0x38            ; 022433D0 38d08da2
	popge    {r3, r4, r5, r6, r7, r8, sb, pc} ; 022433D4 f883bda8
	ldr      r0, [r2, #0x6a4]         ; 022433D8 a40692e5
	cmp      r0, r5                   ; 022433DC 050050e1
	bne      .loc_02243450            ; 022433E0 1a00001a
	ldr      r1, [r2, #0x6c8]         ; 022433E4 c81692e5
	mov      r0, #0                   ; 022433E8 0000a0e3
	add      r1, r1, #0x36            ; 022433EC 361081e2
	str      r1, [sp]                 ; 022433F0 00108de5
	ldr      r2, [r2, #0x6cc]         ; 022433F4 cc2692e5
	mov      r1, #0x1f                ; 022433F8 1f10a0e3
	sub      r2, r2, #0x18            ; 022433FC 182042e2
	str      r2, [sp, #4]             ; 02243400 04208de5
	str      r1, [sp, #8]             ; 02243404 08108de5
	mov      r3, #1                   ; 02243408 0130a0e3
	mov      r1, r0                   ; 0224340C 0010a0e1
	mov      r2, r0                   ; 02243410 0020a0e1
	str      r3, [sp, #0xc]           ; 02243414 0c308de5
	bl       Sub_0223F138             ; 02243418 46efffeb
	ldr      r1, [r6]                 ; 0224341C 001096e5
	ldr      r2, [pc, #0xcc]          ; 02243420 cc209fe5
	str      r0, [r1, #0x6a4]         ; 02243424 a40681e5
	ldr      r7, [r6]                 ; 02243428 007096e5
	ldr      r1, [pc, #0xc4]          ; 0224342C c4109fe5
	add      r0, r7, #0x600           ; 02243430 060c87e2
	ldrsh    r3, [r0, #0xd0]          ; 02243434 f03dd0e1
	ldr      r0, [r7, #0x6a4]         ; 02243438 a40697e5
	smulbb   r3, r3, r4               ; 0224343C 830463e1
	ldr      r2, [r2, r3]             ; 02243440 032092e7
	ldr      r3, [r1, r3]             ; 02243444 033091e7
	; string "%4d %4d"
	ldr      r1, [pc, #0xbc]          ; 02243448 bc109fe5
	bl       Sub_0208D8E0             ; 0224344C 2329f9eb
.loc_02243450:
	ldr      r2, [r6]                 ; 02243450 002096e5
	ldr      r0, [r2, #0x6a8]         ; 02243454 a80692e5
	cmp      r0, r5                   ; 02243458 050050e1
	addne    sp, sp, #0x38            ; 0224345C 38d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02243460 f883bd18
	ldr      r1, [r2, #0x6c8]         ; 02243464 c81692e5
	mov      r0, #0                   ; 02243468 0000a0e3
	add      r1, r1, #0x36            ; 0224346C 361081e2
	str      r1, [sp]                 ; 02243470 00108de5
	ldr      r2, [r2, #0x6cc]         ; 02243474 cc2692e5
	mov      r1, #0x1f                ; 02243478 1f10a0e3
	sub      r2, r2, #8               ; 0224347C 082042e2
	str      r2, [sp, #4]             ; 02243480 04208de5
	str      r1, [sp, #8]             ; 02243484 08108de5
	mov      r3, #1                   ; 02243488 0130a0e3
	mov      r1, r0                   ; 0224348C 0010a0e1
	mov      r2, r0                   ; 02243490 0020a0e1
	str      r3, [sp, #0xc]           ; 02243494 0c308de5
	bl       Sub_0223F138             ; 02243498 26efffeb
	ldr      r1, [r6]                 ; 0224349C 001096e5
	ldr      r2, [pc, #0x54]          ; 022434A0 54209fe5
	str      r0, [r1, #0x6a8]         ; 022434A4 a80681e5
	ldr      r5, [r6]                 ; 022434A8 005096e5
	ldr      r1, [pc, #0x4c]          ; 022434AC 4c109fe5
	add      r0, r5, #0x600           ; 022434B0 060c85e2
	ldrsh    r3, [r0, #0xd0]          ; 022434B4 f03dd0e1
	ldr      r0, [r5, #0x6a8]         ; 022434B8 a80695e5
	smulbb   r3, r3, r4               ; 022434BC 830463e1
	ldrsh    r2, [r2, r3]             ; 022434C0 f32092e1
	ldrsh    r3, [r1, r3]             ; 022434C4 f33091e1
	; string "%4d %4d"
	ldr      r1, [pc, #0x40]          ; 022434C8 40109fe5
	bl       Sub_0208D8E0             ; 022434CC 0329f9eb
	add      sp, sp, #0x38            ; 022434D0 38d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022434D4 f883bde8
	.word    0x0225F900          ; 022434D8
	.word    0x000006D4          ; 022434DC
	.word    0x000006C3          ; 022434E0
	.word    0x000006C4          ; 022434E4
	.word    0x0225FB7C          ; 022434E8
	.word    0x000006C7          ; 022434EC
	.word    0x0225FBA6          ; 022434F0
	.word    0x0225FBB0          ; 022434F4
	.word    0x0225FBB4          ; 022434F8
	.word    0x0225FBB8          ; 022434FC
	.word    0x0225FBBA          ; 02243500
	.word    0x0225F3C4          ; 02243504
	.word    0x0225FBEC          ; 02243508
	; ptr to string "%4d %4d"
	.word    0x0225F3C8          ; 0224350C
	; ptr to string "%4d %4d"
	.word    0x0225F3D0          ; 02243510


BattleSub_02243514::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02243514, 0xA4 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02243514 38402de9
	ldr      r4, [pc, #0x94]          ; 02243518 94409fe5
	ldr      r0, [r4]                 ; 0224351C 000094e5
	add      r0, r0, #0x2b8           ; 02243520 ae0f80e2
	add      r0, r0, #0x400           ; 02243524 010b80e2
	bl       Sub_020CA8C8             ; 02243528 e61cfaeb
	ldr      r0, [r4]                 ; 0224352C 000094e5
	add      r0, r0, #0x2bc           ; 02243530 af0f80e2
	add      r0, r0, #0x400           ; 02243534 010b80e2
	bl       Sub_020CA8C8             ; 02243538 e21cfaeb
	ldr      r0, [r4]                 ; 0224353C 000094e5
	add      r0, r0, #0x6c0           ; 02243540 1b0d80e2
	bl       Sub_020CA8C8             ; 02243544 df1cfaeb
	ldr      r0, [r4]                 ; 02243548 000094e5
	add      r0, r0, #0x6b0           ; 0224354C 6b0e80e2
	bl       Sub_020CA9B0             ; 02243550 161dfaeb
	ldr      r0, [r4]                 ; 02243554 000094e5
	add      r0, r0, #0x2b4           ; 02243558 ad0f80e2
	add      r0, r0, #0x400           ; 0224355C 010b80e2
	bl       Sub_020CA9B0             ; 02243560 121dfaeb
	mov      r5, #0                   ; 02243564 0050a0e3
.loc_02243568:
	ldr      r0, [r4]                 ; 02243568 000094e5
	add      r0, r0, #0x6a0           ; 0224356C 6a0e80e2
	add      r0, r0, r5, lsl #2       ; 02243570 050180e0
	bl       Sub_020CA9D4             ; 02243574 161dfaeb
	add      r0, r5, #1               ; 02243578 010085e2
	lsl      r0, r0, #0x10            ; 0224357C 0008a0e1
	asr      r5, r0, #0x10            ; 02243580 4058a0e1
	cmp      r5, #4                   ; 02243584 040055e3
	blt      .loc_02243568            ; 02243588 f6ffffba
	ldr      r4, [pc, #0x20]          ; 0224358C 20409fe5
	ldr      r0, [r4]                 ; 02243590 000094e5
	add      r0, r0, #0x144           ; 02243594 510f80e2
	add      r0, r0, #0x400           ; 02243598 010b80e2
	bl       Sub_020CA8C8             ; 0224359C c91cfaeb
	ldr      r0, [r4]                 ; 022435A0 000094e5
	add      r0, r0, #0x148           ; 022435A4 520f80e2
	add      r0, r0, #0x400           ; 022435A8 010b80e2
	bl       Sub_020CA8C8             ; 022435AC c51cfaeb
	pop      {r3, r4, r5, pc}         ; 022435B0 3880bde8
	.word    0x0225F900          ; 022435B4

