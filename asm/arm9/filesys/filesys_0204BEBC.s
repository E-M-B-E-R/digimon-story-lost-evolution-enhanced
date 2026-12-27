; filesys/filesys_0204BEBC.s  0x0204BEBC-0x0204E018  (filesys)
; ROM file-system access. Categories are heuristic.

	.text


Filesys_0204BEBC::
; General logic (not yet identified)
; arm at 0x0204BEBC, 0x3C bytes, class: filesys
; calls: Filesys_0204C004, Filesys_0204BEF8, Timer_0204D364
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0204BEBC 10402de9
	movs     r4, r0                   ; 0204BEC0 0040b0e1
	; ptr 0x0214E5E8
	ldreq    r0, [pc, #0x28]          ; 0204BEC4 28009f05
	ldreq    r4, [r0]                 ; 0204BEC8 00409005
	ldr      r0, [r4, #0xbc]          ; 0204BECC bc0094e5
	cmp      r0, #0                   ; 0204BED0 000050e3
	beq      .loc_0204BEE0            ; 0204BED4 0100000a
	mov      r0, r4                   ; 0204BED8 0400a0e1
	bl       Filesys_0204C004         ; 0204BEDC 480000eb
.loc_0204BEE0:
	mov      r0, r4                   ; 0204BEE0 0400a0e1
	bl       Filesys_0204BEF8         ; 0204BEE4 030000eb
	mov      r0, r4                   ; 0204BEE8 0400a0e1
	bl       Timer_0204D364           ; 0204BEEC 1c0500eb
	pop      {r4, pc}                 ; 0204BEF0 1080bde8
	.word    0x0214E5E8          ; 0204BEF4


Filesys_0204BEF8::
; Contains a loop
; arm at 0x0204BEF8, 0x10C bytes, class: filesys
; calls: Sub_0203567C, Sub_020353F0, Sub_02035E3C, Sub_02035F14, Sub_0204D3A8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0204BEF8 f04f2de9
	sub      sp, sp, #0x14            ; 0204BEFC 14d04de2
	mov      r1, #8                   ; 0204BF00 0810a0e3
	mov      sl, r0                   ; 0204BF04 00a0a0e1
	str      r1, [sp, #8]             ; 0204BF08 08108de5
	ldr      r0, [sl, #0xc4]          ; 0204BF0C c4009ae5
	cmp      r0, #0                   ; 0204BF10 000050e3
	addeq    sp, sp, #0x14            ; 0204BF14 14d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204BF18 f08fbd08
	ldr      r0, [sl]                 ; 0204BF1C 00009ae5
	bl       Sub_0203567C             ; 0204BF20 d5a5ffeb
	cmp      r0, #0                   ; 0204BF24 000050e3
	addeq    sp, sp, #0x14            ; 0204BF28 14d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204BF2C f08fbd08
	ldr      r8, [pc, #0xbc]          ; 0204BF30 bc809fe5
	mov      r5, #3                   ; 0204BF34 0350a0e3
	add      sb, sp, #0xc             ; 0204BF38 0c908de2
	add      fp, sp, #8               ; 0204BF3C 08b08de2
	mov      r7, #0                   ; 0204BF40 0070a0e3
	mvn      r4, #0                   ; 0204BF44 0040e0e3
.loc_0204BF48:
	stm      sp, {sb, fp}             ; 0204BF48 000a8de8
	ldr      r0, [sl]                 ; 0204BF4C 00009ae5
	mov      r1, r8                   ; 0204BF50 0810a0e1
	mov      r2, #0xff                ; 0204BF54 ff20a0e3
	mov      r3, r7                   ; 0204BF58 0730a0e1
	bl       Sub_020353F0             ; 0204BF5C 23a5ffeb
	mov      r6, r0                   ; 0204BF60 0060a0e1
	cmp      r6, r4                   ; 0204BF64 040056e1
	mov      r2, #0x10                ; 0204BF68 1020a0e3
	beq      .loc_0204BFB8            ; 0204BF6C 1100000a
	; ptr 0x0214F48C
	ldr      r3, [pc, #0x80]          ; 0204BF70 80309fe5
	strb     r7, [r8, r6]             ; 0204BF74 0670c8e7
	mov      r0, r5                   ; 0204BF78 0500a0e1
	mov      r1, r7                   ; 0204BF7C 0710a0e1
	str      r6, [sp]                 ; 0204BF80 00608de5
	bl       Sub_02035E3C             ; 0204BF84 aca7ffeb
	mov      r0, r5                   ; 0204BF88 0500a0e1
	mov      r1, r7                   ; 0204BF8C 0710a0e1
	mov      r2, #0x20                ; 0204BF90 2020a0e3
	mov      r3, r8                   ; 0204BF94 0830a0e1
	str      r6, [sp]                 ; 0204BF98 00608de5
	bl       Sub_02035F14             ; 0204BF9C dca7ffeb
	mov      r2, r6                   ; 0204BFA0 0620a0e1
	mov      r0, sl                   ; 0204BFA4 0a00a0e1
	mov      r1, r8                   ; 0204BFA8 0810a0e1
	mov      r3, sb                   ; 0204BFAC 0930a0e1
	bl       Sub_0204D3A8             ; 0204BFB0 fc0400eb
	b        .loc_0204BFDC            ; 0204BFB4 080000ea
.loc_0204BFB8:
	cmp      r6, #0                   ; 0204BFB8 000056e3
	str      r6, [sp]                 ; 0204BFBC 00608de5
	mov      r0, #3                   ; 0204BFC0 0300a0e3
	mov      r1, r7                   ; 0204BFC4 0710a0e1
	bne      .loc_0204BFD4            ; 0204BFC8 0100001a
	; ptr 0x0214F4B0
	ldr      r3, [pc, #0x28]          ; 0204BFCC 28309fe5
	b        .loc_0204BFD8            ; 0204BFD0 000000ea
.loc_0204BFD4:
	; ptr 0x0214F4F0
	ldr      r3, [pc, #0x24]          ; 0204BFD4 24309fe5
.loc_0204BFD8:
	bl       Sub_02035E3C             ; 0204BFD8 97a7ffeb
.loc_0204BFDC:
	ldr      r0, [sl]                 ; 0204BFDC 00009ae5
	bl       Sub_0203567C             ; 0204BFE0 a5a5ffeb
	cmp      r0, #0                   ; 0204BFE4 000050e3
	bne      .loc_0204BF48            ; 0204BFE8 d6ffff1a
	add      sp, sp, #0x14            ; 0204BFEC 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204BFF0 f08fbde8
	.word    0x02164E34          ; 0204BFF4
	.word    0x0214F48C          ; 0204BFF8
	.word    0x0214F4B0          ; 0204BFFC
	.word    0x0214F4F0          ; 0204C000


Filesys_0204C004::
; References strings: "No challenge value was received from the"
; arm at 0x0204C004, 0x140 bytes, class: filesys
; calls: Timer_020358B4, Sub_02035E3C, Format_0204D9A4, Timer_0204D908
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204C004 38402de9
	mov      r4, r0                   ; 0204C008 0040a0e1
	bl       Timer_020358B4           ; 0204C00C 28a6ffeb
	ldr      r1, [r4]                 ; 0204C010 001094e5
	cmn      r1, #1                   ; 0204C014 010071e3
	bne      .loc_0204C034            ; 0204C018 0500001a
	; ptr 0x0214F52C
	ldr      r3, [pc, #0x108]         ; 0204C01C 08319fe5
	mov      r0, #3                   ; 0204C020 0300a0e3
	mov      r1, #0                   ; 0204C024 0010a0e3
	mov      r2, #2                   ; 0204C028 0220a0e3
	bl       Sub_02035E3C             ; 0204C02C 82a7ffeb
	pop      {r3, r4, r5, pc}         ; 0204C030 3880bde8
.loc_0204C034:
	ldr      r3, [r4, #0xb8]          ; 0204C034 b83094e5
	cmp      r3, #0                   ; 0204C038 000053e3
	ble      .loc_0204C0AC            ; 0204C03C 1a0000da
	ldr      r2, [r4, #0xac]          ; 0204C040 ac2094e5
	ldr      r1, [pc, #0xe4]          ; 0204C044 e4109fe5
	sub      r2, r0, r2               ; 0204C048 022040e0
	cmp      r2, r1                   ; 0204C04C 010052e1
	bls      .loc_0204C0AC            ; 0204C050 1500009a
	cmp      r3, #4                   ; 0204C054 040053e3
	blt      .loc_0204C090            ; 0204C058 0c0000ba
	mov      r5, #0                   ; 0204C05C 0050a0e3
	; ptr 0x0214F540
	ldr      r3, [pc, #0xcc]          ; 0204C060 cc309fe5
	mov      r1, r5                   ; 0204C064 0510a0e1
	mov      r0, #3                   ; 0204C068 0300a0e3
	mov      r2, #1                   ; 0204C06C 0120a0e3
	bl       Sub_02035E3C             ; 0204C070 71a7ffeb
	ldr      r2, [r4, #0x10c]         ; 0204C074 0c2194e5
	ldr      r3, [r4, #0x9c]          ; 0204C078 9c3094e5
	; string "No challenge value was received from the master "
	ldr      r1, [pc, #0xb4]          ; 0204C07C b4109fe5
	mov      r0, #5                   ; 0204C080 0500a0e3
	str      r5, [r4, #0xb8]          ; 0204C084 b85084e5
	blx      r3                       ; 0204C088 33ff2fe1
	pop      {r3, r4, r5, pc}         ; 0204C08C 3880bde8
.loc_0204C090:
	mov      r0, r4                   ; 0204C090 0400a0e1
	mov      r1, #3                   ; 0204C094 0310a0e3
	bl       Format_0204D9A4          ; 0204C098 410600eb
	ldr      r0, [r4, #0xb8]          ; 0204C09C b80094e5
	add      r0, r0, #1               ; 0204C0A0 010080e2
	str      r0, [r4, #0xb8]          ; 0204C0A4 b80084e5
	b        .loc_0204C108            ; 0204C0A8 160000ea
.loc_0204C0AC:
	ldr      r1, [r4, #0xb4]          ; 0204C0AC b41094e5
	cmp      r1, #0                   ; 0204C0B0 000051e3
	beq      .loc_0204C0D8            ; 0204C0B4 0700000a
	ldr      r2, [r4, #0xac]          ; 0204C0B8 ac2094e5
	ldr      r1, [pc, #0x6c]          ; 0204C0BC 6c109fe5
	sub      r2, r0, r2               ; 0204C0C0 022040e0
	cmp      r2, r1                   ; 0204C0C4 010052e1
	bls      .loc_0204C0D8            ; 0204C0C8 0200009a
	mov      r0, r4                   ; 0204C0CC 0400a0e1
	mov      r1, #1                   ; 0204C0D0 0110a0e3
	b        .loc_0204C104            ; 0204C0D4 0a0000ea
.loc_0204C0D8:
	ldr      r3, [r4, #0xac]          ; 0204C0D8 ac3094e5
	ldr      r1, [pc, #0x58]          ; 0204C0DC 58109fe5
	sub      r2, r0, r3               ; 0204C0E0 032040e0
	cmp      r2, r1                   ; 0204C0E4 010052e1
	bhi      .loc_0204C0FC            ; 0204C0E8 0300008a
	cmp      r3, #0                   ; 0204C0EC 000053e3
	beq      .loc_0204C0FC            ; 0204C0F0 0100000a
	cmp      r0, r3                   ; 0204C0F4 030050e1
	bhs      .loc_0204C108            ; 0204C0F8 0200002a
.loc_0204C0FC:
	mov      r0, r4                   ; 0204C0FC 0400a0e1
	mov      r1, #0                   ; 0204C100 0010a0e3
.loc_0204C104:
	bl       Format_0204D9A4          ; 0204C104 260600eb
.loc_0204C108:
	bl       Timer_020358B4           ; 0204C108 e9a5ffeb
	ldr      r2, [r4, #0xb0]          ; 0204C10C b02094e5
	ldr      r1, [pc, #0x28]          ; 0204C110 28109fe5
	sub      r0, r0, r2               ; 0204C114 020040e0
	cmp      r0, r1                   ; 0204C118 010050e1
	popls    {r3, r4, r5, pc}         ; 0204C11C 3880bd98
	mov      r0, r4                   ; 0204C120 0400a0e1
	bl       Timer_0204D908           ; 0204C124 f70500eb
	pop      {r3, r4, r5, pc}         ; 0204C128 3880bde8
	.word    0x0214F52C          ; 0204C12C
	.word    0x00002710          ; 0204C130
	.word    0x0214F540          ; 0204C134
	; ptr to string "No challenge value was received from the master "
	.word    0x0214F580          ; 0204C138
	.word    0x0000EA60          ; 0204C13C
	.word    0x00004E20          ; 0204C140


Sub_0204C144::
; General logic (not yet identified)
; arm at 0x0204C144, 0xB0 bytes
; calls: Sub_02035E3C, Timer_020358B4, Format_0204D9A4
; called from 12 known site(s)
	.arm
	push     {r4, lr}                 ; 0204C144 10402de9
	; ptr 0x0214F5B8
	ldr      r3, [pc, #0x90]          ; 0204C148 90309fe5
	mov      r4, r0                   ; 0204C14C 0040a0e1
	mov      r0, #3                   ; 0204C150 0300a0e3
	mov      r1, #4                   ; 0204C154 0410a0e3
	mov      r2, #0x40                ; 0204C158 4020a0e3
	bl       Sub_02035E3C             ; 0204C15C 36a7ffeb
	cmp      r4, #0                   ; 0204C160 000054e3
	; ptr 0x0214E5E8
	ldreq    r0, [pc, #0x78]          ; 0204C164 78009f05
	ldreq    r4, [r0]                 ; 0204C168 00409005
	ldr      r0, [r4, #0xbc]          ; 0204C16C bc0094e5
	cmp      r0, #0                   ; 0204C170 000050e3
	bne      .loc_0204C190            ; 0204C174 0500001a
	mov      r1, #4                   ; 0204C178 0410a0e3
	; ptr 0x0214F5D4
	ldr      r3, [pc, #0x64]          ; 0204C17C 64309fe5
	mov      r2, r1                   ; 0204C180 0120a0e1
	mov      r0, #3                   ; 0204C184 0300a0e3
	bl       Sub_02035E3C             ; 0204C188 2ba7ffeb
	pop      {r4, pc}                 ; 0204C18C 1080bde8
.loc_0204C190:
	bl       Timer_020358B4           ; 0204C190 c7a5ffeb
	ldr      r2, [r4, #0xac]          ; 0204C194 ac2094e5
	ldr      r1, [pc, #0x4c]          ; 0204C198 4c109fe5
	sub      r0, r0, r2               ; 0204C19C 020040e0
	cmp      r0, r1                   ; 0204C1A0 010050e1
	bhs      .loc_0204C1C8            ; 0204C1A4 0700002a
	; ptr 0x0214F60C
	ldr      r3, [pc, #0x40]          ; 0204C1A8 40309fe5
	mov      r0, #3                   ; 0204C1AC 0300a0e3
	mov      r1, #4                   ; 0204C1B0 0410a0e3
	mov      r2, #8                   ; 0204C1B4 0820a0e3
	bl       Sub_02035E3C             ; 0204C1B8 1fa7ffeb
	mov      r0, #1                   ; 0204C1BC 0100a0e3
	str      r0, [r4, #0xb4]          ; 0204C1C0 b40084e5
	pop      {r4, pc}                 ; 0204C1C4 1080bde8
.loc_0204C1C8:
	mov      r0, r4                   ; 0204C1C8 0400a0e1
	mov      r1, #1                   ; 0204C1CC 0110a0e3
	bl       Format_0204D9A4          ; 0204C1D0 f30500eb
	mov      r0, #0                   ; 0204C1D4 0000a0e3
	str      r0, [r4, #0xb4]          ; 0204C1D8 b40084e5
	pop      {r4, pc}                 ; 0204C1DC 1080bde8
	.word    0x0214F5B8          ; 0204C1E0
	.word    0x0214E5E8          ; 0204C1E4
	.word    0x0214F5D4          ; 0204C1E8
	.word    0x00002710          ; 0204C1EC
	.word    0x0214F60C          ; 0204C1F0


Sub_0204C1F4::
; General logic (not yet identified)
; arm at 0x0204C1F4, 0x9C bytes
; calls: Sub_02035E3C, Format_0204D9A4, Sub_02035318, Thunk_020358B0, Sub_02035FE4
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 0204C1F4 10402de9
	; ptr 0x0214F63C
	ldr      r3, [pc, #0x84]          ; 0204C1F8 84309fe5
	mov      r4, r0                   ; 0204C1FC 0040a0e1
	mov      r0, #3                   ; 0204C200 0300a0e3
	mov      r1, #0                   ; 0204C204 0010a0e3
	mov      r2, #0x40                ; 0204C208 4020a0e3
	bl       Sub_02035E3C             ; 0204C20C 0aa7ffeb
	cmp      r4, #0                   ; 0204C210 000054e3
	; ptr 0x0214E5E8
	ldreq    r0, [pc, #0x6c]          ; 0204C214 6c009f05
	ldreq    r4, [r0]                 ; 0204C218 00409005
	ldr      r0, [r4, #0xbc]          ; 0204C21C bc0094e5
	cmp      r0, #0                   ; 0204C220 000050e3
	beq      .loc_0204C234            ; 0204C224 0200000a
	mov      r0, r4                   ; 0204C228 0400a0e1
	mov      r1, #2                   ; 0204C22C 0210a0e3
	bl       Format_0204D9A4          ; 0204C230 db0500eb
.loc_0204C234:
	ldr      r0, [r4]                 ; 0204C234 000094e5
	cmn      r0, #1                   ; 0204C238 010070e3
	ldrne    r1, [r4, #0xc4]          ; 0204C23C c4109415
	cmpne    r1, #0                   ; 0204C240 00005113
	beq      .loc_0204C24C            ; 0204C244 0000000a
	bl       Sub_02035318             ; 0204C248 32a4ffeb
.loc_0204C24C:
	mvn      r0, #0                   ; 0204C24C 0000e0e3
	str      r0, [r4]                 ; 0204C250 000084e5
	mov      r0, #0                   ; 0204C254 0000a0e3
	str      r0, [r4, #0xac]          ; 0204C258 ac0084e5
	ldr      r0, [r4, #0xc4]          ; 0204C25C c40094e5
	cmp      r0, #0                   ; 0204C260 000050e3
	beq      .loc_0204C26C            ; 0204C264 0000000a
	bl       Thunk_020358B0           ; 0204C268 90a5ffeb
.loc_0204C26C:
	; ptr 0x0214E5EC
	ldr      r0, [pc, #0x18]          ; 0204C26C 18009fe5
	cmp      r4, r0                   ; 0204C270 000054e1
	popeq    {r4, pc}                 ; 0204C274 1080bd08
	mov      r0, r4                   ; 0204C278 0400a0e1
	bl       Sub_02035FE4             ; 0204C27C 58a7ffeb
	pop      {r4, pc}                 ; 0204C280 1080bde8
	.word    0x0214F63C          ; 0204C284
	.word    0x0214E5E8          ; 0204C288
	.word    0x0214E5EC          ; 0204C28C


Sub_0204C290::
; Leaf function (calls nothing)
; arm at 0x0204C290, 0x3C bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [r0, #0x100]         ; 0204C290 003190e5
	cmp      r3, #0xfe                ; 0204C294 fe0053e3
	movge    r0, #0                   ; 0204C298 0000a0a3
	bxge     lr                       ; 0204C29C 1eff2fa1
	cmp      r1, #1                   ; 0204C2A0 010051e3
	blt      .loc_0204C2B0            ; 0204C2A4 010000ba
	cmp      r1, #0xfe                ; 0204C2A8 fe0051e3
	ble      .loc_0204C2B8            ; 0204C2AC 010000da
.loc_0204C2B0:
	mov      r0, #0                   ; 0204C2B0 0000a0e3
	bx       lr                       ; 0204C2B4 1eff2fe1
.loc_0204C2B8:
	add      r2, r3, #1               ; 0204C2B8 012083e2
	str      r2, [r0, #0x100]         ; 0204C2BC 002180e5
	strb     r1, [r0, r3]             ; 0204C2C0 0310c0e7
	mov      r0, #1                   ; 0204C2C4 0100a0e3
	bx       lr                       ; 0204C2C8 1eff2fe1


Sub_0204C2CC::
; General logic (not yet identified)
; arm at 0x0204C2CC, 0x38 bytes
; calls: Sub_02004F4C, Sub_0204C304
; called from 3 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0204C2CC 30402de9
	sub      sp, sp, #0x14            ; 0204C2D0 14d04de2
	mov      r2, r1                   ; 0204C2D4 0120a0e1
	add      r4, sp, #0               ; 0204C2D8 00408de2
	mov      r5, r0                   ; 0204C2DC 0050a0e1
	; ptr 0x0214F650
	ldr      r1, [pc, #0x18]          ; 0204C2E0 18109fe5
	mov      r0, r4                   ; 0204C2E4 0400a0e1
	bl       Sub_02004F4C             ; 0204C2E8 17e3feeb
	mov      r0, r5                   ; 0204C2EC 0500a0e1
	mov      r1, r4                   ; 0204C2F0 0410a0e1
	bl       Sub_0204C304             ; 0204C2F4 020000eb
	add      sp, sp, #0x14            ; 0204C2F8 14d08de2
	pop      {r4, r5, pc}             ; 0204C2FC 3080bde8
	.word    0x0214F650          ; 0204C300


Sub_0204C304::
; General logic (not yet identified)
; arm at 0x0204C304, 0x6C bytes
; calls: Strlen, Memcpy_0201C5C0
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0204C304 70402de9
	mov      r6, r1                   ; 0204C308 0160a0e1
	mov      r4, r0                   ; 0204C30C 0040a0e1
	mov      r0, r6                   ; 0204C310 0600a0e1
	bl       Strlen                   ; 0204C314 b749ffeb
	ldr      r3, [r4, #0x578]         ; 0204C318 783594e5
	ldr      r1, [pc, #0x48]          ; 0204C31C 48109fe5
	add      r5, r0, #1               ; 0204C320 015080e2
	sub      r0, r1, r3               ; 0204C324 030041e0
	cmp      r5, r0                   ; 0204C328 000055e1
	movgt    r5, r0                   ; 0204C32C 0050a0c1
	cmp      r5, #0                   ; 0204C330 000055e3
	movle    r0, #0                   ; 0204C334 0000a0d3
	pople    {r4, r5, r6, pc}         ; 0204C338 7080bdd8
	mov      r1, r6                   ; 0204C33C 0610a0e1
	mov      r2, r5                   ; 0204C340 0520a0e1
	add      r0, r4, r3               ; 0204C344 030084e0
	bl       Memcpy_0201C5C0          ; 0204C348 9c40ffeb
	ldr      r0, [r4, #0x578]         ; 0204C34C 780594e5
	mov      r1, #0                   ; 0204C350 0010a0e3
	add      r0, r0, r5               ; 0204C354 050080e0
	str      r0, [r4, #0x578]         ; 0204C358 780584e5
	sub      r0, r0, #1               ; 0204C35C 010040e2
	strb     r1, [r4, r0]             ; 0204C360 0010c4e7
	mov      r0, #1                   ; 0204C364 0100a0e3
	pop      {r4, r5, r6, pc}         ; 0204C368 7080bde8
	.word    0x00000578          ; 0204C36C


GamespySub_0204C370::
; Contains a loop
; arm at 0x0204C370, 0x70 bytes
; calls: Socket_020356E4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204C370 38402de9
	bl       Socket_020356E4          ; 0204C374 daa4ffeb
	cmp      r0, #0                   ; 0204C378 000050e3
	popeq    {r3, r4, r5, pc}         ; 0204C37C 3880bd08
	ldr      r1, [pc, #0x50]          ; 0204C380 50109fe5
	mov      r5, #0                   ; 0204C384 0050a0e3
	ldr      ip, [pc, #0x4c]          ; 0204C388 4cc09fe5
	str      r5, [r1]                 ; 0204C38C 005081e5
.loc_0204C390:
	ldr      r2, [r0, #0xc]           ; 0204C390 0c2090e5
	ldr      r4, [r2, r5, lsl #2]     ; 0204C394 054192e7
	cmp      r4, #0                   ; 0204C398 000054e3
	popeq    {r3, r4, r5, pc}         ; 0204C39C 3880bd08
	ldrb     r3, [r4]                 ; 0204C3A0 0030d4e5
	ldrb     r2, [r4, #1]             ; 0204C3A4 0120d4e5
	add      lr, ip, r5, lsl #2       ; 0204C3A8 05e18ce0
	strb     r3, [ip, r5, lsl #2]     ; 0204C3AC 0531cce7
	strb     r2, [lr, #1]             ; 0204C3B0 0120cee5
	ldrb     r3, [r4, #2]             ; 0204C3B4 0230d4e5
	ldrb     r2, [r4, #3]             ; 0204C3B8 0320d4e5
	add      r5, r5, #1               ; 0204C3BC 015085e2
	cmp      r5, #5                   ; 0204C3C0 050055e3
	strb     r3, [lr, #2]             ; 0204C3C4 0230cee5
	strb     r2, [lr, #3]             ; 0204C3C8 0320cee5
	str      r5, [r1]                 ; 0204C3CC 005081e5
	blt      .loc_0204C390            ; 0204C3D0 eeffffba
	pop      {r3, r4, r5, pc}         ; 0204C3D4 3880bde8
	.word    0x02164DDC          ; 0204C3D8
	.word    0x02164DE0          ; 0204C3DC


GamespySub_0204C3E0::
; References strings: "255.255.255.255"
; arm at 0x0204C3E0, 0xA4 bytes
; calls: Sub_020354B4, Sub_0201EB5C, Sub_02073814
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0204C3E0 f8402de9
	lsl      r1, r1, #0x10            ; 0204C3E4 0118a0e1
	lsr      r1, r1, #0x10            ; 0204C3E8 2118a0e1
	asr      r4, r1, #8               ; 0204C3EC 4144a0e1
	lsl      r1, r1, #8               ; 0204C3F0 0114a0e1
	mov      r6, r2                   ; 0204C3F4 0260a0e1
	mov      r2, #2                   ; 0204C3F8 0220a0e3
	and      r4, r4, #0xff            ; 0204C3FC ff4004e2
	and      r1, r1, #0xff00          ; 0204C400 ff1c01e2
	orr      r1, r4, r1               ; 0204C404 011084e1
	mov      r4, #0                   ; 0204C408 0040a0e3
	movs     r7, r0                   ; 0204C40C 0070b0e1
	mov      r5, r3                   ; 0204C410 0350a0e1
	strb     r2, [r6, #1]             ; 0204C414 0120c6e5
	strh     r1, [r6, #2]             ; 0204C418 b210c6e1
	streq    r4, [r6, #4]             ; 0204C41C 04408605
	beq      .loc_0204C42C            ; 0204C420 0100000a
	bl       Sub_020354B4             ; 0204C424 22a4ffeb
	str      r0, [r6, #4]             ; 0204C428 040086e5
.loc_0204C42C:
	ldr      r0, [r6, #4]             ; 0204C42C 040096e5
	cmn      r0, #1                   ; 0204C430 010070e3
	bne      .loc_0204C470            ; 0204C434 0d00001a
	; string "255.255.255.255"
	ldr      r1, [pc, #0x40]          ; 0204C438 40109fe5
	mov      r0, r7                   ; 0204C43C 0700a0e1
	bl       Sub_0201EB5C             ; 0204C440 c549ffeb
	cmp      r0, #0                   ; 0204C444 000050e3
	beq      .loc_0204C470            ; 0204C448 0800000a
	mov      r0, r7                   ; 0204C44C 0700a0e1
	bl       Sub_02073814             ; 0204C450 ef9c00eb
	movs     r4, r0                   ; 0204C454 0040b0e1
	moveq    r0, #0                   ; 0204C458 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 0204C45C f880bd08
	ldr      r0, [r4, #0xc]           ; 0204C460 0c0094e5
	ldr      r0, [r0]                 ; 0204C464 000090e5
	ldr      r0, [r0]                 ; 0204C468 000090e5
	str      r0, [r6, #4]             ; 0204C46C 040086e5
.loc_0204C470:
	cmp      r5, #0                   ; 0204C470 000055e3
	strne    r4, [r5]                 ; 0204C474 00408515
	mov      r0, #1                   ; 0204C478 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0204C47C f880bde8
	; ptr to string "255.255.255.255"
	.word    0x0214F654          ; 0204C480


Sub_0204C484::
; Leaf function (calls nothing)
; arm at 0x0204C484, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldrb     r3, [r0]                 ; 0204C484 0030d0e5
	ldrb     r2, [r1]                 ; 0204C488 0020d1e5
	strb     r2, [r0]                 ; 0204C48C 0020c0e5
	strb     r3, [r1]                 ; 0204C490 0030c1e5
	bx       lr                       ; 0204C494 1eff2fe1


Sub_0204C498::
; Leaf function (calls nothing)
; arm at 0x0204C498, 0x48 bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0x1a                ; 0204C498 1a0050e3
	addlo    r0, r0, #0x41            ; 0204C49C 41008032
	andlo    r0, r0, #0xff            ; 0204C4A0 ff000032
	bxlo     lr                       ; 0204C4A4 1eff2f31
	cmp      r0, #0x34                ; 0204C4A8 340050e3
	addlo    r0, r0, #0x47            ; 0204C4AC 47008032
	andlo    r0, r0, #0xff            ; 0204C4B0 ff000032
	bxlo     lr                       ; 0204C4B4 1eff2f31
	cmp      r0, #0x3e                ; 0204C4B8 3e0050e3
	sublo    r0, r0, #4               ; 0204C4BC 04004032
	andlo    r0, r0, #0xff            ; 0204C4C0 ff000032
	bxlo     lr                       ; 0204C4C4 1eff2f31
	moveq    r0, #0x2b                ; 0204C4C8 2b00a003
	bxeq     lr                       ; 0204C4CC 1eff2f01
	cmp      r0, #0x3f                ; 0204C4D0 3f0050e3
	moveq    r0, #0x2f                ; 0204C4D4 2f00a003
	movne    r0, #0                   ; 0204C4D8 0000a013
	bx       lr                       ; 0204C4DC 1eff2fe1


Sub_0204C4E0::
; Contains a loop
; arm at 0x0204C4E0, 0xC0 bytes
; calls: Sub_0204C498
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0204C4E0 f84f2de9
	sub      sp, sp, #8               ; 0204C4E4 08d04de2
	mov      fp, #0                   ; 0204C4E8 00b0a0e3
	mov      sb, r1                   ; 0204C4EC 0190a0e1
	mov      sl, r0                   ; 0204C4F0 00a0a0e1
	mov      r8, r2                   ; 0204C4F4 0280a0e1
	cmp      sb, #0                   ; 0204C4F8 000059e3
	mov      r5, fp                   ; 0204C4FC 0b50a0e1
	mov      r6, fp                   ; 0204C500 0b60a0e1
	ble      .loc_0204C594            ; 0204C504 220000da
.loc_0204C508:
	mov      r2, #0                   ; 0204C508 0020a0e3
	add      r0, sp, #4               ; 0204C50C 04008de2
.loc_0204C510:
	cmp      r6, sb                   ; 0204C510 090056e1
	ldrblt   r1, [sl], #1             ; 0204C514 0110dab4
	add      r6, r6, #1               ; 0204C518 016086e2
	strblt   r1, [r0, r2]             ; 0204C51C 0210c0b7
	strbge   r5, [r0, r2]             ; 0204C520 0250c0a7
	add      r2, r2, #1               ; 0204C524 012082e2
	cmp      r2, #2                   ; 0204C528 020052e3
	ble      .loc_0204C510            ; 0204C52C f7ffffda
	ldrb     r0, [sp, #4]             ; 0204C530 0400dde5
	ldrb     r7, [sp, #5]             ; 0204C534 0570dde5
	ldrb     r2, [sp, #6]             ; 0204C538 0620dde5
	lsl      r3, r0, #0x1e            ; 0204C53C 003fa0e1
	asr      r1, r7, #4               ; 0204C540 4712a0e1
	add      r4, r1, r3, lsr #26      ; 0204C544 234d81e0
	and      r1, r2, #0x3f            ; 0204C548 3f1002e2
	lsl      r3, r7, #0x1c            ; 0204C54C 073ea0e1
	asr      r2, r2, #6               ; 0204C550 4223a0e1
	asr      r0, r0, #2               ; 0204C554 4001a0e1
	add      r2, r2, r3, lsr #26      ; 0204C558 232d82e0
	strb     r4, [sp, #1]             ; 0204C55C 0140cde5
	strb     r0, [sp]                 ; 0204C560 0000cde5
	strb     r2, [sp, #2]             ; 0204C564 0220cde5
	strb     r1, [sp, #3]             ; 0204C568 0310cde5
	mov      r7, #0                   ; 0204C56C 0070a0e3
	add      r4, sp, #0               ; 0204C570 00408de2
.loc_0204C574:
	ldrb     r0, [r4, r7]             ; 0204C574 0700d4e7
	bl       Sub_0204C498             ; 0204C578 c6ffffeb
	add      r7, r7, #1               ; 0204C57C 017087e2
	cmp      r7, #3                   ; 0204C580 030057e3
	strb     r0, [r8], #1             ; 0204C584 0100c8e4
	ble      .loc_0204C574            ; 0204C588 f9ffffda
	cmp      r6, sb                   ; 0204C58C 090056e1
	blt      .loc_0204C508            ; 0204C590 dcffffba
.loc_0204C594:
	strb     fp, [r8]                 ; 0204C594 00b0c8e5
	add      sp, sp, #8               ; 0204C598 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204C59C f88fbde8


Sub_0204C5A0::
; Contains a loop
; arm at 0x0204C5A0, 0x13C bytes
; calls: MathSdivSoft, Sub_0204C484
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0204C5A0 f84f2de9
	sub      sp, sp, #0x100           ; 0204C5A4 01dc4de2
	mov      sb, r1                   ; 0204C5A8 0190a0e1
	mov      r8, r2                   ; 0204C5AC 0280a0e1
	mov      sl, r0                   ; 0204C5B0 00a0a0e1
	mov      r7, r3                   ; 0204C5B4 0370a0e1
	mov      r2, #0                   ; 0204C5B8 0020a0e3
	add      r1, sp, #0               ; 0204C5BC 00108de2
.loc_0204C5C0:
	add      r0, r2, #1               ; 0204C5C0 010082e2
	lsl      r0, r0, #0x10            ; 0204C5C4 0008a0e1
	strb     r2, [r1, r2]             ; 0204C5C8 0220c1e7
	asr      r2, r0, #0x10            ; 0204C5CC 4028a0e1
	cmp      r2, #0x100               ; 0204C5D0 010c52e3
	blt      .loc_0204C5C0            ; 0204C5D4 f9ffffba
	mov      r4, #0                   ; 0204C5D8 0040a0e3
	mov      r5, r4                   ; 0204C5DC 0450a0e1
	mov      r6, r4                   ; 0204C5E0 0460a0e1
	add      fp, sp, #0               ; 0204C5E4 00b08de2
.loc_0204C5E8:
	ldrb     r3, [fp, r6]             ; 0204C5E8 0630dbe7
	ldrb     r2, [sl, r4]             ; 0204C5EC 0420dae7
	mov      r1, sb                   ; 0204C5F0 0910a0e1
	add      r0, r4, #1               ; 0204C5F4 010084e2
	add      r2, r3, r2               ; 0204C5F8 022083e0
	add      r2, r5, r2               ; 0204C5FC 022085e0
	lsr      r3, r2, #0x1f            ; 0204C600 a23fa0e1
	rsb      r2, r3, r2, lsl #24      ; 0204C604 022c63e0
	add      r2, r3, r2, ror #24      ; 0204C608 622c83e0
	and      r5, r2, #0xff            ; 0204C60C ff5002e2
	bl       MathSdivSoft             ; 0204C610 545effeb
	and      r4, r1, #0xff            ; 0204C614 ff4001e2
	add      r0, fp, r6               ; 0204C618 06008be0
	add      r1, fp, r5               ; 0204C61C 05108be0
	bl       Sub_0204C484             ; 0204C620 97ffffeb
	add      r0, r6, #1               ; 0204C624 010086e2
	lsl      r0, r0, #0x10            ; 0204C628 0008a0e1
	asr      r6, r0, #0x10            ; 0204C62C 4068a0e1
	cmp      r6, #0x100               ; 0204C630 010c56e3
	blt      .loc_0204C5E8            ; 0204C634 ebffffba
	mov      r6, #0                   ; 0204C638 0060a0e3
	cmp      r7, #0                   ; 0204C63C 000057e3
	mov      sb, r6                   ; 0204C640 0690a0e1
	mov      r5, r6                   ; 0204C644 0650a0e1
	addle    sp, sp, #0x100           ; 0204C648 01dc8dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204C64C f88fbdd8
	add      r4, sp, #0               ; 0204C650 00408de2
.loc_0204C654:
	ldrb     r0, [r8, r5]             ; 0204C654 0500d8e7
	add      r0, r6, r0               ; 0204C658 000086e0
	add      r0, r0, #1               ; 0204C65C 010080e2
	lsr      r1, r0, #0x1f            ; 0204C660 a01fa0e1
	rsb      r0, r1, r0, lsl #24      ; 0204C664 000c61e0
	add      r0, r1, r0, ror #24      ; 0204C668 600c81e0
	and      r6, r0, #0xff            ; 0204C66C ff6000e2
	ldrb     r1, [r4, r6]             ; 0204C670 0610d4e7
	add      r0, r4, r6               ; 0204C674 060084e0
	add      r1, r1, sb               ; 0204C678 091081e0
	lsr      r2, r1, #0x1f            ; 0204C67C a12fa0e1
	rsb      r1, r2, r1, lsl #24      ; 0204C680 011c62e0
	add      r1, r2, r1, ror #24      ; 0204C684 611c82e0
	and      sb, r1, #0xff            ; 0204C688 ff9001e2
	add      r1, r4, sb               ; 0204C68C 091084e0
	bl       Sub_0204C484             ; 0204C690 7bffffeb
	ldrb     r3, [r4, r6]             ; 0204C694 0630d4e7
	ldrb     r1, [r4, sb]             ; 0204C698 0910d4e7
	add      r0, r5, #1               ; 0204C69C 010085e2
	lsl      r2, r0, #0x10            ; 0204C6A0 0028a0e1
	add      r0, r3, r1               ; 0204C6A4 010083e0
	lsr      r1, r0, #0x1f            ; 0204C6A8 a01fa0e1
	rsb      r0, r1, r0, lsl #24      ; 0204C6AC 000c61e0
	add      r0, r1, r0, ror #24      ; 0204C6B0 600c81e0
	and      r0, r0, #0xff            ; 0204C6B4 ff0000e2
	ldrb     r1, [r8, r5]             ; 0204C6B8 0510d8e7
	ldrb     r0, [r4, r0]             ; 0204C6BC 0000d4e7
	cmp      r7, r2, asr #16          ; 0204C6C0 420857e1
	eor      r0, r1, r0               ; 0204C6C4 000021e0
	strb     r0, [r8, r5]             ; 0204C6C8 0500c8e7
	asr      r5, r2, #0x10            ; 0204C6CC 4258a0e1
	bgt      .loc_0204C654            ; 0204C6D0 dfffffca
	add      sp, sp, #0x100           ; 0204C6D4 01dc8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204C6D8 f88fbde8


Sub_0204C6DC::
; Leaf function (calls nothing)
; arm at 0x0204C6DC, 0x30 bytes
; called from 3 known site(s)
	.arm
	strb     r1, [r0]                 ; 0204C6DC 0010c0e5
	ldrb     ip, [r2]                 ; 0204C6E0 00c0d2e5
	ldrb     r3, [r2, #1]             ; 0204C6E4 0130d2e5
	mov      r1, #5                   ; 0204C6E8 0510a0e3
	strb     ip, [r0, #1]             ; 0204C6EC 01c0c0e5
	strb     r3, [r0, #2]             ; 0204C6F0 0230c0e5
	ldrb     r3, [r2, #2]             ; 0204C6F4 0230d2e5
	ldrb     r2, [r2, #3]             ; 0204C6F8 0320d2e5
	strb     r3, [r0, #3]             ; 0204C6FC 0330c0e5
	strb     r2, [r0, #4]             ; 0204C700 0420c0e5
	str      r1, [r0, #0x578]         ; 0204C704 781580e5
	bx       lr                       ; 0204C708 1eff2fe1


Sub_0204C70C::
; General logic (not yet identified)
; arm at 0x0204C70C, 0x9C bytes
; calls: Sub_0201EA14, Strlen, Sub_0204C5A0, Sub_0204C4E0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0204C70C f0402de9
	sub      sp, sp, #0x44            ; 0204C710 44d04de2
	mov      r6, r3                   ; 0204C714 0360a0e1
	cmp      r6, #1                   ; 0204C718 010056e3
	mov      r7, r0                   ; 0204C71C 0070a0e1
	mov      r4, r1                   ; 0204C720 0140a0e1
	addlt    sp, sp, #0x44            ; 0204C724 44d08db2
	poplt    {r4, r5, r6, r7, pc}     ; 0204C728 f080bdb8
	cmp      r6, #0x41                ; 0204C72C 410056e3
	suble    r0, r6, #1               ; 0204C730 010046d2
	ldrsble  r0, [r2, r0]             ; 0204C734 d00092d1
	cmple    r0, #0                   ; 0204C738 000050d3
	addne    sp, sp, #0x44            ; 0204C73C 44d08d12
	popne    {r4, r5, r6, r7, pc}     ; 0204C740 f080bd18
	add      r5, sp, #0               ; 0204C744 00508de2
	mov      r1, r2                   ; 0204C748 0210a0e1
	mov      r0, r5                   ; 0204C74C 0500a0e1
	bl       Sub_0201EA14             ; 0204C750 af48ffeb
	add      r0, r7, #0x44            ; 0204C754 440087e2
	bl       Strlen                   ; 0204C758 a648ffeb
	mov      r1, r0                   ; 0204C75C 0010a0e1
	add      r0, r7, #0x44            ; 0204C760 440087e2
	mov      r2, r5                   ; 0204C764 0520a0e1
	sub      r3, r6, #1               ; 0204C768 013046e2
	bl       Sub_0204C5A0             ; 0204C76C 8bffffeb
	ldr      r2, [r4, #0x578]         ; 0204C770 782594e5
	mov      r0, r5                   ; 0204C774 0500a0e1
	sub      r1, r6, #1               ; 0204C778 011046e2
	add      r2, r4, r2               ; 0204C77C 022084e0
	bl       Sub_0204C4E0             ; 0204C780 56ffffeb
	ldr      r0, [r4, #0x578]         ; 0204C784 780594e5
	add      r0, r4, r0               ; 0204C788 000084e0
	bl       Strlen                   ; 0204C78C 9948ffeb
	ldr      r1, [r4, #0x578]         ; 0204C790 781594e5
	add      r0, r0, #1               ; 0204C794 010080e2
	add      r0, r1, r0               ; 0204C798 000081e0
	str      r0, [r4, #0x578]         ; 0204C79C 780584e5
	add      sp, sp, #0x44            ; 0204C7A0 44d08de2
	pop      {r4, r5, r6, r7, pc}     ; 0204C7A4 f080bde8


Sub_0204C7A8::
; References strings: "%08X%04X"
; arm at 0x0204C7A8, 0xD8 bytes
; calls: Sub_0201AF44, Sub_02073C60, Sub_02035E3C
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0204C7A8 30402de9
	sub      sp, sp, #0x14            ; 0204C7AC 14d04de2
	mov      r4, r0                   ; 0204C7B0 0040a0e1
	mov      r0, r1                   ; 0204C7B4 0100a0e1
	; string "%08X%04X"
	ldr      r1, [pc, #0xb8]          ; 0204C7B8 b8109fe5
	add      r2, sp, #0x10            ; 0204C7BC 10208de2
	add      r3, sp, #0xc             ; 0204C7C0 0c308de2
	bl       Sub_0201AF44             ; 0204C7C4 de39ffeb
	ldr      r1, [sp, #0x10]          ; 0204C7C8 10109de5
	ldr      lr, [sp, #0xc]           ; 0204C7CC 0ce09de5
	lsr      r2, r1, #0x18            ; 0204C7D0 212ca0e1
	lsr      r0, r1, #8               ; 0204C7D4 2104a0e1
	lsl      r3, r1, #8               ; 0204C7D8 0134a0e1
	lsl      ip, r1, #0x18            ; 0204C7DC 01cca0e1
	lsl      r1, lr, #0x10            ; 0204C7E0 0e18a0e1
	and      r2, r2, #0xff            ; 0204C7E4 ff2002e2
	and      r0, r0, #0xff00          ; 0204C7E8 ff0c00e2
	orr      r0, r2, r0               ; 0204C7EC 000082e1
	and      r3, r3, #0xff0000        ; 0204C7F0 ff3803e2
	and      r2, ip, #0xff000000      ; 0204C7F4 ff240ce2
	orr      r0, r3, r0               ; 0204C7F8 000083e1
	orrs     r0, r2, r0               ; 0204C7FC 000092e1
	lsr      r5, r1, #0x10            ; 0204C800 2158a0e1
	str      r0, [sp, #0x10]          ; 0204C804 10008de5
	cmpne    r5, #0                   ; 0204C808 00005513
	addeq    sp, sp, #0x14            ; 0204C80C 14d08d02
	popeq    {r4, r5, pc}             ; 0204C810 3080bd08
	bl       Sub_02073C60             ; 0204C814 119d00eb
	stm      sp, {r0, r5}             ; 0204C818 21008de8
	; ptr 0x0214F670
	ldr      r3, [pc, #0x58]          ; 0204C81C 58309fe5
	mov      r0, #3                   ; 0204C820 0300a0e3
	mov      r1, #0                   ; 0204C824 0010a0e3
	mov      r2, #8                   ; 0204C828 0820a0e3
	bl       Sub_02035E3C             ; 0204C82C 82a5ffeb
	ldr      r1, [sp, #0x10]          ; 0204C830 10109de5
	ldr      r0, [r4, #0x104]         ; 0204C834 040194e5
	cmp      r0, r1                   ; 0204C838 010050e1
	addeq    r0, r4, #0x100           ; 0204C83C 010c8402
	ldrheq   r0, [r0, #8]             ; 0204C840 b800d001
	cmpeq    r0, r5                   ; 0204C844 05005001
	addeq    sp, sp, #0x14            ; 0204C848 14d08d02
	popeq    {r4, r5, pc}             ; 0204C84C 3080bd08
	add      r0, r4, #0x100           ; 0204C850 010c84e2
	str      r1, [r4, #0x104]         ; 0204C854 041184e5
	strh     r5, [r0, #8]             ; 0204C858 b850c0e1
	ldr      r0, [sp, #0x10]          ; 0204C85C 10009de5
	ldr      r2, [r4, #0x10c]         ; 0204C860 0c2194e5
	ldr      r3, [r4, #0xa8]          ; 0204C864 a83094e5
	mov      r1, r5                   ; 0204C868 0510a0e1
	blx      r3                       ; 0204C86C 33ff2fe1
	add      sp, sp, #0x14            ; 0204C870 14d08de2
	pop      {r4, r5, pc}             ; 0204C874 3080bde8
	; ptr to string "%08X%04X"
	.word    0x0214F664          ; 0204C878
	.word    0x0214F670          ; 0204C87C


Sub_0204C880::
; References strings: "unknown"
; Contains a loop
; arm at 0x0204C880, 0x254 bytes
; calls: Sub_0204C304
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0204C880 f04f2de9
	sub      sp, sp, #0x10c           ; 0204C884 43df4de2
	movs     fp, r3                   ; 0204C888 03b0b0e1
	mov      r3, #0                   ; 0204C88C 0030a0e3
	ldr      r7, [sp, #0x130]         ; 0204C890 30719de5
	str      r3, [sp, #0x108]         ; 0204C894 08318de5
	mov      sl, r0                   ; 0204C898 00a0a0e1
	mov      sb, r1                   ; 0204C89C 0190a0e1
	mov      r8, r2                   ; 0204C8A0 0280a0e1
	addeq    sp, sp, #0x10c           ; 0204C8A4 43df8d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204C8A8 f08fbd08
	sub      r0, r8, #1               ; 0204C8AC 010048e2
	cmp      r0, #1                   ; 0204C8B0 010050e3
	bhi      .loc_0204C930            ; 0204C8B4 1d00008a
	ldr      r1, [sb, #0x578]         ; 0204C8B8 781599e5
	ldr      r0, [pc, #0x200]         ; 0204C8BC 00029fe5
	sub      r0, r0, r1               ; 0204C8C0 010040e0
	cmp      r0, #2                   ; 0204C8C4 020050e3
	addlo    sp, sp, #0x10c           ; 0204C8C8 43df8d32
	poplo    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204C8CC f08fbd38
	ldr      r1, [sl, #0x10c]         ; 0204C8D0 0c119ae5
	ldr      r2, [sl, #0x98]          ; 0204C8D4 98209ae5
	mov      r0, r8                   ; 0204C8D8 0800a0e1
	blx      r2                       ; 0204C8DC 32ff2fe1
	str      r0, [sp]                 ; 0204C8E0 00008de5
	lsl      r0, r0, #0x10            ; 0204C8E4 0008a0e1
	lsr      r0, r0, #0x10            ; 0204C8E8 2008a0e1
	asr      r1, r0, #8               ; 0204C8EC 4014a0e1
	lsl      r0, r0, #8               ; 0204C8F0 0004a0e1
	ldr      r2, [sb, #0x578]         ; 0204C8F4 782599e5
	and      r1, r1, #0xff            ; 0204C8F8 ff1001e2
	and      r0, r0, #0xff00          ; 0204C8FC ff0c00e2
	orr      r1, r1, r0               ; 0204C900 001081e1
	add      r0, sp, #4               ; 0204C904 04008de2
	strh     r1, [sp, #4]             ; 0204C908 b410cde1
	ldrb     r1, [r0]                 ; 0204C90C 0010d0e5
	ldrb     r0, [r0, #1]             ; 0204C910 0100d0e5
	add      r3, sb, r2               ; 0204C914 023089e0
	strb     r1, [sb, r2]             ; 0204C918 0210c9e7
	strb     r0, [r3, #1]             ; 0204C91C 0100c3e5
	ldr      r0, [sb, #0x578]         ; 0204C920 780599e5
	add      r0, r0, #2               ; 0204C924 020080e2
	str      r0, [sb, #0x578]         ; 0204C928 780589e5
	b        .loc_0204C938            ; 0204C92C 010000ea
.loc_0204C930:
	mov      r0, #1                   ; 0204C930 0100a0e3
	str      r0, [sp]                 ; 0204C934 00008de5
.loc_0204C938:
	cmp      fp, #0xff                ; 0204C938 ff005be3
	bne      .loc_0204CA0C            ; 0204C93C 3200001a
	add      r5, sp, #8               ; 0204C940 08508de2
	ldr      r2, [sl, #0x10c]         ; 0204C944 0c219ae5
	ldr      r3, [sl, #0x94]          ; 0204C948 94309ae5
	mov      r0, r8                   ; 0204C94C 0800a0e1
	mov      r1, r5                   ; 0204C950 0510a0e1
	blx      r3                       ; 0204C954 33ff2fe1
	ldr      r0, [sp, #0x108]         ; 0204C958 08019de5
	mov      r6, #0                   ; 0204C95C 0060a0e3
	cmp      r0, #0                   ; 0204C960 000050e3
	ble      .loc_0204C9D0            ; 0204C964 190000da
	; string "unknown"
	ldr      fp, [pc, #0x158]         ; 0204C968 58b19fe5
	; ptr 0x0214FC10
	ldr      r4, [pc, #0x158]         ; 0204C96C 58419fe5
.loc_0204C970:
	ldrb     r0, [r5, r6]             ; 0204C970 0600d5e7
	ldr      r1, [r4, r0, lsl #2]     ; 0204C974 001194e7
	mov      r0, sb                   ; 0204C978 0900a0e1
	cmp      r1, #0                   ; 0204C97C 000051e3
	moveq    r1, fp                   ; 0204C980 0b10a001
	bl       Sub_0204C304             ; 0204C984 5efeffeb
	cmp      r8, #0                   ; 0204C988 000058e3
	bne      .loc_0204C9C0            ; 0204C98C 0b00001a
	ldrb     r0, [r5, r6]             ; 0204C990 0600d5e7
	ldr      r2, [sl, #0x10c]         ; 0204C994 0c219ae5
	ldr      r3, [sl, #0x88]          ; 0204C998 88309ae5
	mov      r1, sb                   ; 0204C99C 0910a0e1
	ldr      r7, [sb, #0x578]         ; 0204C9A0 787599e5
	blx      r3                       ; 0204C9A4 33ff2fe1
	ldr      r0, [sb, #0x578]         ; 0204C9A8 780599e5
	cmp      r7, r0                   ; 0204C9AC 000057e1
	bne      .loc_0204C9C0            ; 0204C9B0 0200001a
	; ptr 0x0214F69C
	ldr      r1, [pc, #0x114]         ; 0204C9B4 14119fe5
	mov      r0, sb                   ; 0204C9B8 0900a0e1
	bl       Sub_0204C304             ; 0204C9BC 50feffeb
.loc_0204C9C0:
	ldr      r0, [sp, #0x108]         ; 0204C9C0 08019de5
	add      r6, r6, #1               ; 0204C9C4 016086e2
	cmp      r6, r0                   ; 0204C9C8 000056e1
	blt      .loc_0204C970            ; 0204C9CC e7ffffba
.loc_0204C9D0:
	ldr      r2, [sb, #0x578]         ; 0204C9D0 782599e5
	ldr      r0, [pc, #0xe8]          ; 0204C9D4 e8009fe5
	mov      r1, #0                   ; 0204C9D8 0010a0e3
	sub      r0, r0, r2               ; 0204C9DC 020040e0
	cmp      r0, #1                   ; 0204C9E0 010050e3
	addlt    sp, sp, #0x10c           ; 0204C9E4 43df8db2
	poplt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204C9E8 f08fbdb8
	add      r0, r2, #1               ; 0204C9EC 010082e2
	str      r0, [sb, #0x578]         ; 0204C9F0 780589e5
	strb     r1, [sb, r2]             ; 0204C9F4 0210c9e7
	ldr      fp, [sp, #0x108]         ; 0204C9F8 08b19de5
	cmp      r8, #0                   ; 0204C9FC 000058e3
	add      r7, sp, #8               ; 0204CA00 08708de2
	addeq    sp, sp, #0x10c           ; 0204CA04 43df8d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204CA08 f08fbd08
.loc_0204CA0C:
	ldr      r0, [sp]                 ; 0204CA0C 00009de5
	mov      r4, #0                   ; 0204CA10 0040a0e3
	cmp      r0, #0                   ; 0204CA14 000050e3
	addle    sp, sp, #0x10c           ; 0204CA18 43df8dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204CA1C f08fbdd8
.loc_0204CA20:
	mov      r5, #0                   ; 0204CA20 0050a0e3
	cmp      fp, #0                   ; 0204CA24 00005be3
	ble      .loc_0204CAAC            ; 0204CA28 1f0000da
.loc_0204CA2C:
	cmp      r8, #0                   ; 0204CA2C 000058e3
	ldr      r6, [sb, #0x578]         ; 0204CA30 786599e5
	bne      .loc_0204CA50            ; 0204CA34 0500001a
	ldrb     r0, [r7, r5]             ; 0204CA38 0500d7e7
	ldr      r2, [sl, #0x10c]         ; 0204CA3C 0c219ae5
	ldr      r3, [sl, #0x88]          ; 0204CA40 88309ae5
	mov      r1, sb                   ; 0204CA44 0910a0e1
	blx      r3                       ; 0204CA48 33ff2fe1
	b        .loc_0204CA88            ; 0204CA4C 0d0000ea
.loc_0204CA50:
	cmp      r8, #1                   ; 0204CA50 010058e3
	bne      .loc_0204CA68            ; 0204CA54 0300001a
	ldrb     r0, [r7, r5]             ; 0204CA58 0500d7e7
	ldr      r3, [sl, #0x10c]         ; 0204CA5C 0c319ae5
	ldr      ip, [sl, #0x8c]          ; 0204CA60 8cc09ae5
	b        .loc_0204CA7C            ; 0204CA64 040000ea
.loc_0204CA68:
	cmp      r8, #2                   ; 0204CA68 020058e3
	bne      .loc_0204CA88            ; 0204CA6C 0500001a
	ldrb     r0, [r7, r5]             ; 0204CA70 0500d7e7
	ldr      r3, [sl, #0x10c]         ; 0204CA74 0c319ae5
	ldr      ip, [sl, #0x90]          ; 0204CA78 90c09ae5
.loc_0204CA7C:
	mov      r1, r4                   ; 0204CA7C 0410a0e1
	mov      r2, sb                   ; 0204CA80 0920a0e1
	blx      ip                       ; 0204CA84 3cff2fe1
.loc_0204CA88:
	ldr      r0, [sb, #0x578]         ; 0204CA88 780599e5
	cmp      r6, r0                   ; 0204CA8C 000056e1
	bne      .loc_0204CAA0            ; 0204CA90 0200001a
	; ptr 0x0214F69C
	ldr      r1, [pc, #0x34]          ; 0204CA94 34109fe5
	mov      r0, sb                   ; 0204CA98 0900a0e1
	bl       Sub_0204C304             ; 0204CA9C 18feffeb
.loc_0204CAA0:
	add      r5, r5, #1               ; 0204CAA0 015085e2
	cmp      r5, fp                   ; 0204CAA4 0b0055e1
	blt      .loc_0204CA2C            ; 0204CAA8 dfffffba
.loc_0204CAAC:
	ldr      r0, [sp]                 ; 0204CAAC 00009de5
	add      r4, r4, #1               ; 0204CAB0 014084e2
	cmp      r4, r0                   ; 0204CAB4 000054e1
	blt      .loc_0204CA20            ; 0204CAB8 d8ffffba
	add      sp, sp, #0x10c           ; 0204CABC 43df8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204CAC0 f08fbde8
	.word    0x00000578          ; 0204CAC4
	; ptr to string "unknown"
	.word    0x0214F694          ; 0204CAC8
	.word    0x0214FC10          ; 0204CACC
	.word    0x0214F69C          ; 0204CAD0


Sub_0204CAD4::
; General logic (not yet identified)
; arm at 0x0204CAD4, 0x58 bytes
; calls: Sub_0204C880
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204CAD4 38402de9
	str      r3, [sp]                 ; 0204CAD8 00308de5
	mov      r3, r2                   ; 0204CADC 0230a0e1
	mov      r2, #0                   ; 0204CAE0 0020a0e3
	mov      r5, r0                   ; 0204CAE4 0050a0e1
	mov      r4, r1                   ; 0204CAE8 0140a0e1
	bl       Sub_0204C880             ; 0204CAEC 63ffffeb
	ldr      ip, [sp, #0x14]          ; 0204CAF0 14c09de5
	ldr      r3, [sp, #0x10]          ; 0204CAF4 10309de5
	mov      r0, r5                   ; 0204CAF8 0500a0e1
	mov      r1, r4                   ; 0204CAFC 0410a0e1
	mov      r2, #1                   ; 0204CB00 0120a0e3
	str      ip, [sp]                 ; 0204CB04 00c08de5
	bl       Sub_0204C880             ; 0204CB08 5cffffeb
	ldr      r0, [sp, #0x1c]          ; 0204CB0C 1c009de5
	ldr      r3, [sp, #0x18]          ; 0204CB10 18309de5
	str      r0, [sp]                 ; 0204CB14 00008de5
	mov      r0, r5                   ; 0204CB18 0500a0e1
	mov      r1, r4                   ; 0204CB1C 0410a0e1
	mov      r2, #2                   ; 0204CB20 0220a0e3
	bl       Sub_0204C880             ; 0204CB24 55ffffeb
	pop      {r3, r4, r5, pc}         ; 0204CB28 3880bde8


Gamespy_0204CB2C::
; References strings: "splitnum"
; Contains a loop
; arm at 0x0204CB2C, 0x27C bytes
; calls: Sub_0204C304
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0204CB2C f84f2de9
	mov      r8, r2                   ; 0204CB30 0280a0e1
	ldr      r2, [r8]                 ; 0204CB34 002098e5
	mov      sl, r0                   ; 0204CB38 00a0a0e1
	mov      sb, r1                   ; 0204CB3C 0190a0e1
	mov      r5, #0                   ; 0204CB40 0050a0e3
	cmp      r2, #3                   ; 0204CB44 030052e3
	movge    r0, r5                   ; 0204CB48 0500a0a1
	popge    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204CB4C f88fbda8
	ldr      r1, [sb, #0x578]         ; 0204CB50 781599e5
	ldr      r0, [pc, #0x240]         ; 0204CB54 40029fe5
	sub      r0, r0, r1               ; 0204CB58 010040e0
	cmp      r0, #0x20                ; 0204CB5C 200050e3
	movlt    r0, r5                   ; 0204CB60 0500a0b1
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204CB64 f88fbdb8
	; string "splitnum"
	ldr      r1, [pc, #0x230]         ; 0204CB68 30129fe5
	mov      r0, sb                   ; 0204CB6C 0900a0e1
	bl       Sub_0204C304             ; 0204CB70 e3fdffeb
	ldr      fp, [sb, #0x578]         ; 0204CB74 78b599e5
	add      r0, fp, #1               ; 0204CB78 01008be2
	str      r0, [sb, #0x578]         ; 0204CB7C 780589e5
	ldr      r1, [r8, #4]             ; 0204CB80 041098e5
	add      r0, r1, #1               ; 0204CB84 010081e2
	str      r0, [r8, #4]             ; 0204CB88 040088e5
	strb     r1, [sb, fp]             ; 0204CB8C 0b10c9e7
	ldr      r0, [r8]                 ; 0204CB90 000098e5
	cmp      r0, #3                   ; 0204CB94 030050e3
	bge      .loc_0204CD88            ; 0204CB98 7a0000aa
.loc_0204CB9C:
	ldr      r0, [r8, #0x114]         ; 0204CB9C 140198e5
	cmp      r0, #0                   ; 0204CBA0 000050e3
	bne      .loc_0204CBBC            ; 0204CBA4 0400001a
	ldr      r0, [r8]                 ; 0204CBA8 000098e5
	ldr      r2, [sl, #0x10c]         ; 0204CBAC 0c219ae5
	ldr      r3, [sl, #0x94]          ; 0204CBB0 94309ae5
	add      r1, r8, #0x14            ; 0204CBB4 141088e2
	blx      r3                       ; 0204CBB8 33ff2fe1
.loc_0204CBBC:
	ldr      r0, [r8, #0xc]           ; 0204CBBC 0c0098e5
	cmp      r0, #0                   ; 0204CBC0 000050e3
	bne      .loc_0204CBE4            ; 0204CBC4 0600001a
	ldr      r0, [r8]                 ; 0204CBC8 000098e5
	cmp      r0, #0                   ; 0204CBCC 000050e3
	beq      .loc_0204CBE4            ; 0204CBD0 0300000a
	ldr      r1, [sl, #0x10c]         ; 0204CBD4 0c119ae5
	ldr      r2, [sl, #0x98]          ; 0204CBD8 98209ae5
	blx      r2                       ; 0204CBDC 32ff2fe1
	str      r0, [r8, #0xc]           ; 0204CBE0 0c0088e5
.loc_0204CBE4:
	ldr      r1, [sb, #0x578]         ; 0204CBE4 781599e5
	ldr      r4, [pc, #0x1ac]         ; 0204CBE8 ac419fe5
	sub      r0, r4, r1               ; 0204CBEC 010044e0
	cmp      r0, #0x64                ; 0204CBF0 640050e3
	movlt    r0, #1                   ; 0204CBF4 0100a0b3
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204CBF8 f88fbdb8
	add      r0, r1, #1               ; 0204CBFC 010081e2
	str      r0, [sb, #0x578]         ; 0204CC00 780589e5
	ldr      r0, [r8]                 ; 0204CC04 000098e5
	strb     r0, [sb, r1]             ; 0204CC08 0100c9e7
	ldr      r1, [r8, #8]             ; 0204CC0C 081098e5
	ldr      r0, [r8, #0x114]         ; 0204CC10 140198e5
	cmp      r1, r0                   ; 0204CC14 000051e1
	bge      .loc_0204CD48            ; 0204CC18 4a0000aa
	; ptr 0x0214FC10
	ldr      r6, [pc, #0x180]         ; 0204CC1C 80619fe5
.loc_0204CC20:
	add      r0, r8, r1               ; 0204CC20 010088e0
	ldrb     r7, [r0, #0x14]          ; 0204CC24 1470d0e5
	mov      r0, sb                   ; 0204CC28 0900a0e1
	ldr      r1, [r6, r7, lsl #2]     ; 0204CC2C 071196e7
	bl       Sub_0204C304             ; 0204CC30 b3fdffeb
	cmp      r0, #0                   ; 0204CC34 000050e3
	moveq    r0, #1                   ; 0204CC38 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204CC3C f88fbd08
	ldr      r0, [r8]                 ; 0204CC40 000098e5
	cmp      r0, #0                   ; 0204CC44 000050e3
	bne      .loc_0204CC78            ; 0204CC48 0a00001a
	ldr      r2, [sl, #0x10c]         ; 0204CC4C 0c219ae5
	ldr      r3, [sl, #0x88]          ; 0204CC50 88309ae5
	mov      r0, r7                   ; 0204CC54 0700a0e1
	mov      r1, sb                   ; 0204CC58 0910a0e1
	blx      r3                       ; 0204CC5C 33ff2fe1
	ldr      r0, [sb, #0x578]         ; 0204CC60 780599e5
	sub      r0, r4, r0               ; 0204CC64 000044e0
	cmp      r0, #1                   ; 0204CC68 010050e3
	bge      .loc_0204CD2C            ; 0204CC6C 2e0000aa
	mov      r0, #1                   ; 0204CC70 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204CC74 f88fbde8
.loc_0204CC78:
	ldr      r1, [sb, #0x578]         ; 0204CC78 781599e5
	sub      r0, r4, r1               ; 0204CC7C 010044e0
	cmp      r0, #1                   ; 0204CC80 010050e3
	movlt    r0, #1                   ; 0204CC84 0100a0b3
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204CC88 f88fbdb8
	mov      r0, r1                   ; 0204CC8C 0100a0e1
	add      r0, r0, #1               ; 0204CC90 010080e2
	str      r0, [sb, #0x578]         ; 0204CC94 780589e5
	ldr      r0, [r8, #0x10]          ; 0204CC98 100098e5
	strb     r0, [sb, r1]             ; 0204CC9C 0100c9e7
	ldr      r1, [r8, #0x10]          ; 0204CCA0 101098e5
	ldr      r0, [r8, #0xc]           ; 0204CCA4 0c0098e5
	cmp      r1, r0                   ; 0204CCA8 000051e1
	bge      .loc_0204CD10            ; 0204CCAC 170000aa
.loc_0204CCB0:
	ldr      r0, [r8]                 ; 0204CCB0 000098e5
	cmp      r0, #1                   ; 0204CCB4 010050e3
	bne      .loc_0204CCC8            ; 0204CCB8 0200001a
	ldr      r3, [sl, #0x10c]         ; 0204CCBC 0c319ae5
	ldr      ip, [sl, #0x8c]          ; 0204CCC0 8cc09ae5
	b        .loc_0204CCD8            ; 0204CCC4 030000ea
.loc_0204CCC8:
	cmp      r0, #2                   ; 0204CCC8 020050e3
	bne      .loc_0204CCE4            ; 0204CCCC 0400001a
	ldr      r3, [sl, #0x10c]         ; 0204CCD0 0c319ae5
	ldr      ip, [sl, #0x90]          ; 0204CCD4 90c09ae5
.loc_0204CCD8:
	mov      r0, r7                   ; 0204CCD8 0700a0e1
	mov      r2, sb                   ; 0204CCDC 0920a0e1
	blx      ip                       ; 0204CCE0 3cff2fe1
.loc_0204CCE4:
	ldr      r0, [sb, #0x578]         ; 0204CCE4 780599e5
	sub      r0, r4, r0               ; 0204CCE8 000044e0
	cmp      r0, #1                   ; 0204CCEC 010050e3
	movlt    r0, #1                   ; 0204CCF0 0100a0b3
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204CCF4 f88fbdb8
	ldr      r1, [r8, #0x10]          ; 0204CCF8 101098e5
	ldr      r0, [r8, #0xc]           ; 0204CCFC 0c0098e5
	add      r1, r1, #1               ; 0204CD00 011081e2
	str      r1, [r8, #0x10]          ; 0204CD04 101088e5
	cmp      r1, r0                   ; 0204CD08 000051e1
	blt      .loc_0204CCB0            ; 0204CD0C e7ffffba
.loc_0204CD10:
	ldr      r1, [sb, #0x578]         ; 0204CD10 781599e5
	sub      r0, r4, r1               ; 0204CD14 010044e0
	cmp      r0, #0                   ; 0204CD18 000050e3
	movgt    r0, r1                   ; 0204CD1C 0100a0c1
	addgt    r0, r0, #1               ; 0204CD20 010080c2
	strgt    r0, [sb, #0x578]         ; 0204CD24 780589c5
	strbgt   r5, [sb, r1]             ; 0204CD28 0150c9c7
.loc_0204CD2C:
	ldr      r1, [r8, #8]             ; 0204CD2C 081098e5
	ldr      r0, [r8, #0x114]         ; 0204CD30 140198e5
	add      r1, r1, #1               ; 0204CD34 011081e2
	str      r1, [r8, #8]             ; 0204CD38 081088e5
	str      r5, [r8, #0x10]          ; 0204CD3C 105088e5
	cmp      r1, r0                   ; 0204CD40 000051e1
	blt      .loc_0204CC20            ; 0204CD44 b5ffffba
.loc_0204CD48:
	ldr      r1, [sb, #0x578]         ; 0204CD48 781599e5
	ldr      r0, [pc, #0x48]          ; 0204CD4C 48009fe5
	sub      r0, r0, r1               ; 0204CD50 010040e0
	cmp      r0, #0                   ; 0204CD54 000050e3
	addgt    r0, r1, #1               ; 0204CD58 010081c2
	strgt    r0, [sb, #0x578]         ; 0204CD5C 780589c5
	strbgt   r5, [sb, r1]             ; 0204CD60 0150c9c7
	ldr      r0, [r8]                 ; 0204CD64 000098e5
	str      r5, [r8, #8]             ; 0204CD68 085088e5
	add      r0, r0, #1               ; 0204CD6C 010080e2
	str      r0, [r8]                 ; 0204CD70 000088e5
	str      r5, [r8, #0xc]           ; 0204CD74 0c5088e5
	str      r5, [r8, #0x10]          ; 0204CD78 105088e5
	str      r5, [r8, #0x114]         ; 0204CD7C 145188e5
	cmp      r0, #3                   ; 0204CD80 030050e3
	blt      .loc_0204CB9C            ; 0204CD84 84ffffba
.loc_0204CD88:
	ldrb     r1, [sb, fp]             ; 0204CD88 0b10d9e7
	mov      r0, #1                   ; 0204CD8C 0100a0e3
	orr      r1, r1, #0x80            ; 0204CD90 801081e3
	strb     r1, [sb, fp]             ; 0204CD94 0b10c9e7
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204CD98 f88fbde8
	.word    0x00000578          ; 0204CD9C
	; ptr to string "splitnum"
	.word    0x0214F6A0          ; 0204CDA0
	.word    0x0214FC10          ; 0204CDA4


Sub_0204CDA8::
; Contains a loop
; arm at 0x0204CDA8, 0x250 bytes
; calls: Sub_02035E3C, Gamespy_0204CB2C, Sub_02035434, Sub_0204CAD4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0204CDA8 f04f2de9
	sub      sp, sp, #0x12c           ; 0204CDAC 4bdf4de2
	mov      sb, r1                   ; 0204CDB0 0190a0e1
	mov      r1, #0                   ; 0204CDB4 0010a0e3
	mov      sl, r0                   ; 0204CDB8 00a0a0e1
	str      r1, [sp, #0x10]          ; 0204CDBC 10108de5
	mov      fp, r1                   ; 0204CDC0 01b0a0e1
	mov      r7, r1                   ; 0204CDC4 0170a0e1
	cmp      r3, #3                   ; 0204CDC8 030053e3
	ldr      r8, [sp, #0x150]         ; 0204CDCC 50819de5
	bge      .loc_0204CDF0            ; 0204CDD0 060000aa
	str      r3, [sp]                 ; 0204CDD4 00308de5
	; ptr 0x0214F6AC
	ldr      r3, [pc, #0x1fc]         ; 0204CDD8 fc319fe5
	mov      r0, #3                   ; 0204CDDC 0300a0e3
	mov      r2, #2                   ; 0204CDE0 0220a0e3
	bl       Sub_02035E3C             ; 0204CDE4 14a4ffeb
	add      sp, sp, #0x12c           ; 0204CDE8 4bdf8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204CDEC f08fbde8
.loc_0204CDF0:
	ldrb     r4, [r2], #1             ; 0204CDF0 0140d2e4
	sub      r3, r3, #1               ; 0204CDF4 013043e2
	cmp      r4, #0                   ; 0204CDF8 000054e3
	cmpne    r4, #0xff                ; 0204CDFC ff005413
	strne    r2, [sp, #0x10]          ; 0204CE00 10208d15
	subne    r3, r3, r4               ; 0204CE04 04304310
	addne    r2, r2, r4               ; 0204CE08 04208210
	cmp      r3, #2                   ; 0204CE0C 020053e3
	bge      .loc_0204CE34            ; 0204CE10 070000aa
	str      r3, [sp]                 ; 0204CE14 00308de5
	; ptr 0x0214F6E8
	ldr      r3, [pc, #0x1c0]         ; 0204CE18 c0319fe5
	mov      r0, #3                   ; 0204CE1C 0300a0e3
	mov      r1, #0                   ; 0204CE20 0010a0e3
	mov      r2, #2                   ; 0204CE24 0220a0e3
	bl       Sub_02035E3C             ; 0204CE28 03a4ffeb
	add      sp, sp, #0x12c           ; 0204CE2C 4bdf8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204CE30 f08fbde8
.loc_0204CE34:
	ldrb     r5, [r2], #1             ; 0204CE34 0150d2e4
	sub      r3, r3, #1               ; 0204CE38 013043e2
	cmp      r5, #0                   ; 0204CE3C 000055e3
	cmpne    r5, #0xff                ; 0204CE40 ff005513
	movne    fp, r2                   ; 0204CE44 02b0a011
	subne    r3, r3, r5               ; 0204CE48 05304310
	addne    r2, r2, r5               ; 0204CE4C 05208210
	cmp      r3, #1                   ; 0204CE50 010053e3
	bge      .loc_0204CE78            ; 0204CE54 070000aa
	str      r3, [sp]                 ; 0204CE58 00308de5
	; ptr 0x0214F724
	ldr      r3, [pc, #0x180]         ; 0204CE5C 80319fe5
	mov      r0, #3                   ; 0204CE60 0300a0e3
	mov      r1, #0                   ; 0204CE64 0010a0e3
	mov      r2, #2                   ; 0204CE68 0220a0e3
	bl       Sub_02035E3C             ; 0204CE6C f2a3ffeb
	add      sp, sp, #0x12c           ; 0204CE70 4bdf8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204CE74 f08fbde8
.loc_0204CE78:
	ldrb     r6, [r2], #1             ; 0204CE78 0160d2e4
	sub      r3, r3, #1               ; 0204CE7C 013043e2
	cmp      r6, #0                   ; 0204CE80 000056e3
	cmpne    r6, #0xff                ; 0204CE84 ff005613
	movne    r7, r2                   ; 0204CE88 0270a011
	subne    r3, r3, r6               ; 0204CE8C 06304310
	addne    r2, r2, r6               ; 0204CE90 06208210
	cmp      r3, #0                   ; 0204CE94 000053e3
	bge      .loc_0204CEBC            ; 0204CE98 070000aa
	str      r3, [sp]                 ; 0204CE9C 00308de5
	; ptr 0x0214F760
	ldr      r3, [pc, #0x140]         ; 0204CEA0 40319fe5
	mov      r0, #3                   ; 0204CEA4 0300a0e3
	mov      r1, #0                   ; 0204CEA8 0010a0e3
	mov      r2, #2                   ; 0204CEAC 0220a0e3
	bl       Sub_02035E3C             ; 0204CEB0 e1a3ffeb
	add      sp, sp, #0x12c           ; 0204CEB4 4bdf8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204CEB8 f08fbde8
.loc_0204CEBC:
	ldrbgt   r1, [r2]                 ; 0204CEBC 0010d2c5
	mov      r2, #0x10                ; 0204CEC0 1020a0e3
	and      r0, r1, #1               ; 0204CEC4 010001e2
	cmp      r0, #1                   ; 0204CEC8 010050e3
	mov      r1, #0                   ; 0204CECC 0010a0e3
	mov      r0, #3                   ; 0204CED0 0300a0e3
	bne      .loc_0204CF8C            ; 0204CED4 2c00001a
	; ptr 0x0214F79C
	ldr      r3, [pc, #0x10c]         ; 0204CED8 0c319fe5
	str      r1, [sp, #0x18]          ; 0204CEDC 18108de5
	str      r1, [sp, #0x14]          ; 0204CEE0 14108de5
	str      r1, [sp, #0x1c]          ; 0204CEE4 1c108de5
	str      r1, [sp, #0x20]          ; 0204CEE8 20108de5
	str      r1, [sp, #0x24]          ; 0204CEEC 24108de5
	str      r1, [sp, #0x128]         ; 0204CEF0 28118de5
	mov      r5, r1                   ; 0204CEF4 0150a0e1
	bl       Sub_02035E3C             ; 0204CEF8 cfa3ffeb
	add      r7, sp, #0x14            ; 0204CEFC 14708de2
	mov      r0, sl                   ; 0204CF00 0a00a0e1
	mov      r1, sb                   ; 0204CF04 0910a0e1
	mov      r2, r7                   ; 0204CF08 0720a0e1
	bl       Gamespy_0204CB2C         ; 0204CF0C 06ffffeb
	cmp      r0, #1                   ; 0204CF10 010050e3
	bne      .loc_0204CF68            ; 0204CF14 1300001a
	mov      r6, #8                   ; 0204CF18 0860a0e3
	mov      r4, #5                   ; 0204CF1C 0540a0e3
.loc_0204CF20:
	str      r8, [sp]                 ; 0204CF20 00808de5
	str      r6, [sp, #4]             ; 0204CF24 04608de5
	ldr      r0, [sl]                 ; 0204CF28 00009ae5
	ldr      r2, [sb, #0x578]         ; 0204CF2C 782599e5
	mov      r1, sb                   ; 0204CF30 0910a0e1
	mov      r3, r5                   ; 0204CF34 0530a0e1
	bl       Sub_02035434             ; 0204CF38 3da1ffeb
	str      r4, [sb, #0x578]         ; 0204CF3C 784589e5
	ldr      r0, [sp, #0x18]          ; 0204CF40 18009de5
	cmp      r0, #7                   ; 0204CF44 070050e3
	addgt    sp, sp, #0x12c           ; 0204CF48 4bdf8dc2
	popgt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204CF4C f08fbdc8
	mov      r0, sl                   ; 0204CF50 0a00a0e1
	mov      r1, sb                   ; 0204CF54 0910a0e1
	mov      r2, r7                   ; 0204CF58 0720a0e1
	bl       Gamespy_0204CB2C         ; 0204CF5C f2feffeb
	cmp      r0, #1                   ; 0204CF60 010050e3
	beq      .loc_0204CF20            ; 0204CF64 edffff0a
.loc_0204CF68:
	ldr      r4, [sp, #0x18]          ; 0204CF68 18409de5
	; ptr 0x0214F7CC
	ldr      r3, [pc, #0x7c]          ; 0204CF6C 7c309fe5
	mov      r0, #3                   ; 0204CF70 0300a0e3
	mov      r1, #0                   ; 0204CF74 0010a0e3
	mov      r2, #0x10                ; 0204CF78 1020a0e3
	str      r4, [sp]                 ; 0204CF7C 00408de5
	bl       Sub_02035E3C             ; 0204CF80 ada3ffeb
	add      sp, sp, #0x12c           ; 0204CF84 4bdf8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204CF88 f08fbde8
.loc_0204CF8C:
	; ptr 0x0214F7F8
	ldr      r3, [pc, #0x60]          ; 0204CF8C 60309fe5
	bl       Sub_02035E3C             ; 0204CF90 a9a3ffeb
	stm      sp, {r5, fp}             ; 0204CF94 20088de8
	str      r6, [sp, #8]             ; 0204CF98 08608de5
	ldr      r3, [sp, #0x10]          ; 0204CF9C 10309de5
	mov      r0, sl                   ; 0204CFA0 0a00a0e1
	mov      r1, sb                   ; 0204CFA4 0910a0e1
	mov      r2, r4                   ; 0204CFA8 0420a0e1
	str      r7, [sp, #0xc]           ; 0204CFAC 0c708de5
	bl       Sub_0204CAD4             ; 0204CFB0 c7feffeb
	str      r8, [sp]                 ; 0204CFB4 00808de5
	mov      r0, #8                   ; 0204CFB8 0800a0e3
	str      r0, [sp, #4]             ; 0204CFBC 04008de5
	ldr      r0, [sl]                 ; 0204CFC0 00009ae5
	ldr      r2, [sb, #0x578]         ; 0204CFC4 782599e5
	mov      r1, sb                   ; 0204CFC8 0910a0e1
	mov      r3, #0                   ; 0204CFCC 0030a0e3
	bl       Sub_02035434             ; 0204CFD0 17a1ffeb
	add      sp, sp, #0x12c           ; 0204CFD4 4bdf8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204CFD8 f08fbde8
	.word    0x0214F6AC          ; 0204CFDC
	.word    0x0214F6E8          ; 0204CFE0
	.word    0x0214F724          ; 0204CFE4
	.word    0x0214F760          ; 0204CFE8
	.word    0x0214F79C          ; 0204CFEC
	.word    0x0214F7CC          ; 0204CFF0
	.word    0x0214F7F8          ; 0204CFF4


Sub_0204CFF8::
; Contains a loop
; arm at 0x0204CFF8, 0x144 bytes
; calls: Sub_02035E3C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 0204CFF8 f8472de9
	sub      sp, sp, #0xc             ; 0204CFFC 0cd04de2
	; ptr 0x0211C2A4
	ldr      r3, [pc, #0x12c]         ; 0204D000 2c319fe5
	mov      r6, r0                   ; 0204D004 0060a0e1
	ldrb     sb, [r3]                 ; 0204D008 0090d3e5
	ldrb     r8, [r3, #1]             ; 0204D00C 0180d3e5
	ldrb     r7, [r3, #2]             ; 0204D010 0270d3e5
	ldrb     lr, [r3, #3]             ; 0204D014 03e0d3e5
	ldrb     ip, [r3, #4]             ; 0204D018 04c0d3e5
	ldrb     sl, [r3, #5]             ; 0204D01C 05a0d3e5
	mov      r5, r1                   ; 0204D020 0150a0e1
	mov      r4, r2                   ; 0204D024 0240a0e1
	strb     r8, [sp, #5]             ; 0204D028 0580cde5
	strb     r7, [sp, #6]             ; 0204D02C 0670cde5
	; ptr 0x0214F820
	ldr      r3, [pc, #0x100]         ; 0204D030 00319fe5
	mov      r0, #3                   ; 0204D034 0300a0e3
	mov      r1, #4                   ; 0204D038 0410a0e3
	mov      r2, #8                   ; 0204D03C 0820a0e3
	strb     sb, [sp, #4]             ; 0204D040 0490cde5
	strb     lr, [sp, #7]             ; 0204D044 07e0cde5
	strb     ip, [sp, #8]             ; 0204D048 08c0cde5
	strb     sl, [sp, #9]             ; 0204D04C 09a0cde5
	add      r8, sp, #4               ; 0204D050 04808de2
	mov      r7, #1                   ; 0204D054 0170a0e3
	bl       Sub_02035E3C             ; 0204D058 77a3ffeb
	cmp      r4, #0xa                 ; 0204D05C 0a0054e3
	blt      .loc_0204D08C            ; 0204D060 090000ba
	mov      r2, #0                   ; 0204D064 0020a0e3
.loc_0204D068:
	ldrb     r1, [r8, r2]             ; 0204D068 0210d8e7
	ldrb     r0, [r5, r2]             ; 0204D06C 0200d5e7
	cmp      r1, r0                   ; 0204D070 000051e1
	movne    r7, #0                   ; 0204D074 0070a013
	bne      .loc_0204D090            ; 0204D078 0400001a
	add      r2, r2, #1               ; 0204D07C 012082e2
	cmp      r2, #6                   ; 0204D080 060052e3
	blt      .loc_0204D068            ; 0204D084 f7ffffba
	b        .loc_0204D090            ; 0204D088 000000ea
.loc_0204D08C:
	mov      r7, #0                   ; 0204D08C 0070a0e3
.loc_0204D090:
	cmp      r7, #0                   ; 0204D090 000057e3
	beq      .loc_0204D10C            ; 0204D094 1c00000a
	ldr      r2, [r6, #0xa0]          ; 0204D098 a02096e5
	ldrb     r4, [r5, #6]             ; 0204D09C 0640d5e5
	add      r7, sp, #0               ; 0204D0A0 00708de2
	ldrb     r3, [r5, #7]             ; 0204D0A4 0730d5e5
	ldrb     r1, [r5, #8]             ; 0204D0A8 0810d5e5
	ldrb     r0, [r5, #9]             ; 0204D0AC 0900d5e5
	cmp      r2, #0                   ; 0204D0B0 000052e3
	addeq    sp, sp, #0xc             ; 0204D0B4 0cd08d02
	strb     r4, [r7]                 ; 0204D0B8 0040c7e5
	strb     r3, [r7, #1]             ; 0204D0BC 0130c7e5
	strb     r1, [r7, #2]             ; 0204D0C0 0210c7e5
	strb     r0, [r7, #3]             ; 0204D0C4 0300c7e5
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0204D0C8 f887bd08
	ldr      r5, [sp]                 ; 0204D0CC 00509de5
	ldr      r1, [r6, #0x10c]         ; 0204D0D0 0c1196e5
	lsr      r3, r5, #0x18            ; 0204D0D4 253ca0e1
	lsr      r0, r5, #8               ; 0204D0D8 2504a0e1
	lsl      r4, r5, #8               ; 0204D0DC 0544a0e1
	and      r3, r3, #0xff            ; 0204D0E0 ff3003e2
	and      r0, r0, #0xff00          ; 0204D0E4 ff0c00e2
	lsl      r5, r5, #0x18            ; 0204D0E8 055ca0e1
	orr      r0, r3, r0               ; 0204D0EC 000083e1
	and      r4, r4, #0xff0000        ; 0204D0F0 ff4804e2
	and      r3, r5, #0xff000000      ; 0204D0F4 ff3405e2
	orr      r0, r4, r0               ; 0204D0F8 000084e1
	orr      r0, r3, r0               ; 0204D0FC 000083e1
	blx      r2                       ; 0204D100 32ff2fe1
	add      sp, sp, #0xc             ; 0204D104 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0204D108 f887bde8
.loc_0204D10C:
	ldr      r3, [r6, #0xa4]          ; 0204D10C a43096e5
	cmp      r3, #0                   ; 0204D110 000053e3
	addeq    sp, sp, #0xc             ; 0204D114 0cd08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0204D118 f887bd08
	ldr      r2, [r6, #0x10c]         ; 0204D11C 0c2196e5
	mov      r0, r5                   ; 0204D120 0500a0e1
	mov      r1, r4                   ; 0204D124 0410a0e1
	blx      r3                       ; 0204D128 33ff2fe1
	add      sp, sp, #0xc             ; 0204D12C 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0204D130 f887bde8
	.word    0x0211C2A4          ; 0204D134
	.word    0x0214F820          ; 0204D138


Memcpy_0204D13C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0204D13C, 0x64 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0204D13C 10402de9
	mov      r3, #0                   ; 0204D140 0030a0e3
.loc_0204D144:
	add      r2, r0, r3, lsl #2       ; 0204D144 032180e0
	ldr      r2, [r2, #0xd8]          ; 0204D148 d82092e5
	cmp      r1, r2                   ; 0204D14C 020051e1
	moveq    r0, #1                   ; 0204D150 0100a003
	popeq    {r4, pc}                 ; 0204D154 1080bd08
	add      r3, r3, #1               ; 0204D158 013083e2
	cmp      r3, #0xa                 ; 0204D15C 0a0053e3
	blt      .loc_0204D144            ; 0204D160 f7ffffba
	ldr      r2, [r0, #0x100]         ; 0204D164 002190e5
	ldr      ip, [pc, #0x2c]          ; 0204D168 2cc09fe5
	add      lr, r2, #1               ; 0204D16C 01e082e2
	lsr      r2, lr, #0x1f            ; 0204D170 ae2fa0e1
	smull    r3, r4, ip, lr           ; 0204D174 9c3ec4e0
	add      r4, r2, r4, asr #2       ; 0204D178 444182e0
	mov      ip, #0xa                 ; 0204D17C 0ac0a0e3
	smull    r2, r3, ip, r4           ; 0204D180 9c24c3e0
	sub      r4, lr, r2               ; 0204D184 02404ee0
	str      r4, [r0, #0x100]         ; 0204D188 004180e5
	add      r0, r0, r4, lsl #2       ; 0204D18C 040180e0
	str      r1, [r0, #0xd8]          ; 0204D190 d81080e5
	mov      r0, #0                   ; 0204D194 0000a0e3
	pop      {r4, pc}                 ; 0204D198 1080bde8
	.word    0x66666667          ; 0204D19C


Timer_0204D1A0::
; Contains a loop
; arm at 0x0204D1A0, 0x16C bytes, class: timer
; calls: Timer_020358B4, Sub_0204C2CC, Sub_0201E910
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0204D1A0 f04f2de9
	sub      sp, sp, #0xc             ; 0204D1A4 0cd04de2
	mov      sl, r0                   ; 0204D1A8 00a0a0e1
	mov      sb, r1                   ; 0204D1AC 0190a0e1
	mov      r4, r2                   ; 0204D1B0 0240a0e1
	mov      r5, #0                   ; 0204D1B4 0050a0e3
	bl       Timer_020358B4           ; 0204D1B8 bda1ffeb
	ldrb     r1, [sl, #0x110]         ; 0204D1BC 1011dae5
	mov      r7, r0                   ; 0204D1C0 0070a0e1
	mov      r0, r5                   ; 0204D1C4 0500a0e1
	tst      r1, #0x80                ; 0204D1C8 800011e3
	sub      r8, r5, #1               ; 0204D1CC 018045e2
	bne      .loc_0204D1EC            ; 0204D1D0 0500001a
	mov      r0, sb                   ; 0204D1D4 0900a0e1
	mov      r1, r5                   ; 0204D1D8 0510a0e1
	bl       Sub_0204C2CC             ; 0204D1DC 3afcffeb
	add      sp, sp, #0xc             ; 0204D1E0 0cd08de2
	mov      r0, #1                   ; 0204D1E4 0100a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204D1E8 f08fbde8
.loc_0204D1EC:
	ldr      r1, [r4, #4]             ; 0204D1EC 041094e5
	mvn      r3, #0                   ; 0204D1F0 0030e0e3
.loc_0204D1F4:
	cmp      r8, r3                   ; 0204D1F4 030058e1
	addeq    r2, sl, r5, lsl #4       ; 0204D1F8 05228a00
	ldreq    r2, [r2, #0x118]         ; 0204D1FC 18219205
	add      r6, sl, r5, lsl #4       ; 0204D200 05628ae0
	cmpeq    r2, #0                   ; 0204D204 00005203
	moveq    r8, r5                   ; 0204D208 0580a001
	ldr      r2, [r6, #0x118]         ; 0204D20C 182196e5
	add      r5, r5, #1               ; 0204D210 015085e2
	cmp      r1, r2                   ; 0204D214 020051e1
	addeq    r2, r6, #0x100           ; 0204D218 012c8602
	ldrheq   r6, [r4, #2]             ; 0204D21C b260d401
	ldrheq   r2, [r2, #0x16]          ; 0204D220 b621d201
	cmpeq    r6, r2                   ; 0204D224 02005601
	addeq    r0, r0, #1               ; 0204D228 01008002
	cmp      r5, #0xc8                ; 0204D22C c80055e3
	blt      .loc_0204D1F4            ; 0204D230 efffffba
	cmp      r0, #5                   ; 0204D234 050050e3
	addgt    sp, sp, #0xc             ; 0204D238 0cd08dc2
	movgt    r0, #0                   ; 0204D23C 0000a0c3
	popgt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204D240 f08fbdc8
	cmn      r8, #1                   ; 0204D244 010078e3
	addeq    sp, sp, #0xc             ; 0204D248 0cd08d02
	moveq    r0, #0                   ; 0204D24C 0000a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204D250 f08fbd08
	ldr      r1, [r4]                 ; 0204D254 001094e5
	ldr      r0, [r4, #4]             ; 0204D258 040094e5
	add      r2, sl, r8, lsl #4       ; 0204D25C 08228ae0
	str      r1, [r2, #0x114]         ; 0204D260 141182e5
	str      r0, [r2, #0x118]         ; 0204D264 180182e5
	bl       Sub_0201E910             ; 0204D268 a845ffeb
	mov      r6, r0                   ; 0204D26C 0060a0e1
	bl       Sub_0201E910             ; 0204D270 a645ffeb
	mov      r5, r0                   ; 0204D274 0050a0e1
	bl       Sub_0201E910             ; 0204D278 a445ffeb
	mov      r4, r0                   ; 0204D27C 0040a0e1
	bl       Sub_0201E910             ; 0204D280 a245ffeb
	mov      fp, r0                   ; 0204D284 00b0a0e1
	bl       Sub_0201E910             ; 0204D288 a045ffeb
	str      r0, [sp]                 ; 0204D28C 00008de5
	bl       Sub_0201E910             ; 0204D290 9e45ffeb
	str      r0, [sp, #4]             ; 0204D294 04008de5
	bl       Sub_0201E910             ; 0204D298 9c45ffeb
	str      r0, [sp, #8]             ; 0204D29C 08008de5
	bl       Sub_0201E910             ; 0204D2A0 9a45ffeb
	orr      r6, r5, r6, lsl #16      ; 0204D2A4 066885e1
	orr      r5, fp, r4, lsl #16      ; 0204D2A8 04588be1
	ldr      r2, [sp, #4]             ; 0204D2AC 04209de5
	ldr      r1, [sp]                 ; 0204D2B0 00109de5
	add      r4, sl, r8, lsl #4       ; 0204D2B4 08428ae0
	orr      r3, r2, r1, lsl #16      ; 0204D2B8 013882e1
	lsl      r1, r6, #0x18            ; 0204D2BC 061ca0e1
	and      r2, r1, #0xff000000      ; 0204D2C0 ff2401e2
	lsl      r1, r5, #8               ; 0204D2C4 0514a0e1
	lsr      r3, r3, #0x18            ; 0204D2C8 233ca0e1
	and      r5, r3, #0xff            ; 0204D2CC ff5003e2
	ldr      r3, [sp, #8]             ; 0204D2D0 08309de5
	and      r1, r1, #0xff0000        ; 0204D2D4 ff1801e2
	orr      r0, r0, r3, lsl #16      ; 0204D2D8 030880e1
	lsr      r0, r0, #8               ; 0204D2DC 2004a0e1
	and      r0, r0, #0xff00          ; 0204D2E0 ff0c00e2
	orr      r0, r5, r0               ; 0204D2E4 000085e1
	orr      r0, r1, r0               ; 0204D2E8 000081e1
	orr      r1, r2, r0               ; 0204D2EC 001082e1
	str      r1, [r4, #0x11c]         ; 0204D2F0 1c1184e5
	mov      r0, sb                   ; 0204D2F4 0900a0e1
	str      r7, [r4, #0x120]         ; 0204D2F8 207184e5
	bl       Sub_0204C2CC             ; 0204D2FC f2fbffeb
	mov      r0, #1                   ; 0204D300 0100a0e3
	add      sp, sp, #0xc             ; 0204D304 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204D308 f08fbde8


Timer_0204D30C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0204D30C, 0x58 bytes, class: timer
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0204D30C 70402de9
	ldr      r6, [r1, #4]             ; 0204D310 046091e5
	mov      r5, #0                   ; 0204D314 0050a0e3
.loc_0204D318:
	add      r4, r0, r5, lsl #4       ; 0204D318 054280e0
	ldr      r3, [r4, #0x118]         ; 0204D31C 183194e5
	cmp      r6, r3                   ; 0204D320 030056e1
	addeq    r3, r4, #0x100           ; 0204D324 013c8402
	ldrheq   lr, [r1, #2]             ; 0204D328 b2e0d101
	ldrheq   ip, [r3, #0x16]          ; 0204D32C b6c1d301
	cmpeq    lr, ip                   ; 0204D330 0c005e01
	ldreq    ip, [r4, #0x11c]         ; 0204D334 1cc19405
	cmpeq    r2, ip                   ; 0204D338 0c005201
	moveq    r0, #0                   ; 0204D33C 0000a003
	streq    r0, [r4, #0x118]         ; 0204D340 18018405
	strheq   r0, [r3, #0x16]          ; 0204D344 b601c301
	moveq    r0, #1                   ; 0204D348 0100a003
	popeq    {r4, r5, r6, pc}         ; 0204D34C 7080bd08
	add      r5, r5, #1               ; 0204D350 015085e2
	cmp      r5, #0xc8                ; 0204D354 c80055e3
	blt      .loc_0204D318            ; 0204D358 eeffffba
	mov      r0, #0                   ; 0204D35C 0000a0e3
	pop      {r4, r5, r6, pc}         ; 0204D360 7080bde8


Timer_0204D364::
; Contains a loop
; arm at 0x0204D364, 0x44 bytes, class: timer
; calls: Timer_020358B4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204D364 38402de9
	mov      r5, r0                   ; 0204D368 0050a0e1
	mov      r4, #0                   ; 0204D36C 0040a0e3
	bl       Timer_020358B4           ; 0204D370 4fa1ffeb
	mov      r1, r4                   ; 0204D374 0410a0e1
.loc_0204D378:
	add      r3, r5, r4, lsl #4       ; 0204D378 043285e0
	ldr      r2, [r3, #0x118]         ; 0204D37C 182193e5
	cmp      r2, #0                   ; 0204D380 000052e3
	beq      .loc_0204D398            ; 0204D384 0300000a
	ldr      r2, [r3, #0x120]         ; 0204D388 202193e5
	sub      r2, r0, r2               ; 0204D38C 022040e0
	cmp      r2, #0xfa0               ; 0204D390 fa0e52e3
	strhi    r1, [r3, #0x118]         ; 0204D394 18118385
.loc_0204D398:
	add      r4, r4, #1               ; 0204D398 014084e2
	cmp      r4, #0xc8                ; 0204D39C c80054e3
	blt      .loc_0204D378            ; 0204D3A0 f4ffffba
	pop      {r3, r4, r5, pc}         ; 0204D3A4 3880bde8


Sub_0204D3A8::
; General logic (not yet identified)
; arm at 0x0204D3A8, 0x110 bytes
; calls: Sub_02035E3C, Sub_0204C6DC
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0204D3A8 f04f2de9
	sub      sp, sp, #0x18c           ; 0204D3AC 63df4de2
	sub      sp, sp, #0x400           ; 0204D3B0 01db4de2
	mov      r7, r3                   ; 0204D3B4 0370a0e1
	mov      sb, r0                   ; 0204D3B8 0090a0e1
	mov      r6, r1                   ; 0204D3BC 0160a0e1
	mov      r1, #0                   ; 0204D3C0 0010a0e3
	mov      r8, r2                   ; 0204D3C4 0280a0e1
	; ptr 0x0214F83C
	ldr      r3, [pc, #0x4fc]         ; 0204D3C8 fc349fe5
	mov      r0, #3                   ; 0204D3CC 0300a0e3
	mov      r2, #0x40                ; 0204D3D0 4020a0e3
	str      r1, [sp, #0x588]         ; 0204D3D4 88158de5
	mov      r4, r1                   ; 0204D3D8 0140a0e1
	bl       Sub_02035E3C             ; 0204D3DC 96a2ffeb
	cmp      sb, #0                   ; 0204D3E0 000059e3
	; ptr 0x0214E5E8
	ldreq    r0, [pc, #0x4e4]         ; 0204D3E4 e4049f05
	add      fp, sp, #0x10            ; 0204D3E8 10b08de2
	ldreq    sb, [r0]                 ; 0204D3EC 00909005
	ldrsb    r0, [r6]                 ; 0204D3F0 d000d6e1
	cmp      r0, #0x3b                ; 0204D3F4 3b0050e3
	bne      .loc_0204D454            ; 0204D3F8 1500001a
	ldr      r0, [sb, #0xd4]          ; 0204D3FC d40099e5
	mov      r1, #0                   ; 0204D400 0010a0e3
	cmp      r0, #0                   ; 0204D404 000050e3
	mov      r0, #3                   ; 0204D408 0300a0e3
	beq      .loc_0204D43C            ; 0204D40C 0a00000a
	; ptr 0x0214F854
	ldr      r3, [pc, #0x4bc]         ; 0204D410 bc349fe5
	mov      r2, #8                   ; 0204D414 0820a0e3
	bl       Sub_02035E3C             ; 0204D418 87a2ffeb
	ldr      r3, [sb, #0xd4]          ; 0204D41C d43099e5
	mov      r0, r6                   ; 0204D420 0600a0e1
	mov      r1, r8                   ; 0204D424 0810a0e1
	mov      r2, r7                   ; 0204D428 0720a0e1
	blx      r3                       ; 0204D42C 33ff2fe1
	add      sp, sp, #0x18c           ; 0204D430 63df8de2
	add      sp, sp, #0x400           ; 0204D434 01db8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204D438 f08fbde8
.loc_0204D43C:
	; ptr 0x0214F87C
	ldr      r3, [pc, #0x494]         ; 0204D43C 94349fe5
	mov      r2, #2                   ; 0204D440 0220a0e3
	bl       Sub_02035E3C             ; 0204D444 7ca2ffeb
	add      sp, sp, #0x18c           ; 0204D448 63df8de2
	add      sp, sp, #0x400           ; 0204D44C 01db8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204D450 f08fbde8
.loc_0204D454:
	cmp      r8, #7                   ; 0204D454 070058e3
	andge    r0, r0, #0xff            ; 0204D458 ff0000a2
	cmpge    r0, #0xfe                ; 0204D45C fe0050a3
	ldrbeq   r0, [r6, #1]             ; 0204D460 0100d605
	cmpeq    r0, #0xfd                ; 0204D464 fd005003
	addne    sp, sp, #0x18c           ; 0204D468 63df8d12
	addne    sp, sp, #0x400           ; 0204D46C 01db8d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204D470 f08fbd18
	ldr      r0, [sb, #0xb8]          ; 0204D474 b80099e5
	add      r5, r6, #3               ; 0204D478 035086e2
	cmp      r0, #0                   ; 0204D47C 000050e3
	strgt    r4, [sb, #0xb8]          ; 0204D480 b84089c5
	ldrsb    r4, [r6, #2]             ; 0204D484 d240d6e1
	mov      r0, fp                   ; 0204D488 0b00a0e1
	mov      r2, r5                   ; 0204D48C 0520a0e1
	mov      r1, r4                   ; 0204D490 0410a0e1
	add      r6, r6, #7               ; 0204D494 076086e2
	sub      r8, r8, #7               ; 0204D498 078048e2
	bl       Sub_0204C6DC             ; 0204D49C 8efcffeb
	cmp      r4, #9                   ; 0204D4A0 090054e3
	addhi    sp, sp, #0x18c           ; 0204D4A4 63df8d82
	addhi    sp, sp, #0x400           ; 0204D4A8 01db8d82
	pophi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204D4AC f08fbd88
	add      sl, sp, #0x10            ; 0204D4B0 10a08de2
	add      pc, pc, r4, lsl #2       ; 0204D4B4 04f18fe0


Sub_0204D4B8::
; References strings: "%02x"
; Contains a loop
; arm at 0x0204D4B8, 0x450 bytes
; calls: Sub_02035E3C, Timer_0204D1A0, Timer_0204D30C, Sub_0204CDA8, Sub_0201AF44, Sub_0204C7A8, Sub_0204C70C, Memcpy_0201C5C0 ...
; called from 0 known site(s)
	.arm
	mov      r0, r0                   ; 0204D4B8 0000a0e1
.loc_0204D4BC:
	b        .loc_0204D51C            ; 0204D4BC 160000ea
.loc_0204D4C0:
	b        .loc_0204D5C4            ; 0204D4C0 3f0000ea
.loc_0204D4C4:
	b        .loc_0204D694            ; 0204D4C4 720000ea
.loc_0204D4C8:
	b        .loc_0204D850            ; 0204D4C8 e00000ea
.loc_0204D4CC:
	b        .loc_0204D6DC            ; 0204D4CC 820000ea
.loc_0204D4D0:
	b        .loc_0204D850            ; 0204D4D0 de0000ea
.loc_0204D4D4:
	b        .loc_0204D76C            ; 0204D4D4 a40000ea
.loc_0204D4D8:
	b        .loc_0204D850            ; 0204D4D8 dc0000ea
.loc_0204D4DC:
	b        .loc_0204D83C            ; 0204D4DC d60000ea
.loc_0204D4E0:
	b        .loc_0204D4E4            ; 0204D4E0 ffffffea
.loc_0204D4E4:
	; ptr 0x0214F8B8
	ldr      r3, [pc, #0x3f0]         ; 0204D4E4 f0339fe5
	mov      r0, #3                   ; 0204D4E8 0300a0e3
	mov      r1, #0                   ; 0204D4EC 0010a0e3
	mov      r2, #8                   ; 0204D4F0 0820a0e3
	bl       Sub_02035E3C             ; 0204D4F4 50a2ffeb
	mov      r0, sb                   ; 0204D4F8 0900a0e1
	mov      r1, fp                   ; 0204D4FC 0b10a0e1
	mov      r2, r7                   ; 0204D500 0720a0e1
	bl       Timer_0204D1A0           ; 0204D504 25ffffeb
	cmp      r0, #0                   ; 0204D508 000050e3
	bne      .loc_0204D85C            ; 0204D50C d200001a
	add      sp, sp, #0x18c           ; 0204D510 63df8de2
	add      sp, sp, #0x400           ; 0204D514 01db8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204D518 f08fbde8
.loc_0204D51C:
	; ptr 0x0214F8E0
	ldr      r3, [pc, #0x3bc]         ; 0204D51C bc339fe5
	mov      r0, #3                   ; 0204D520 0300a0e3
	mov      r1, #0                   ; 0204D524 0010a0e3
	mov      r2, #8                   ; 0204D528 0820a0e3
	bl       Sub_02035E3C             ; 0204D52C 42a2ffeb
	ldrb     r0, [sb, #0x110]         ; 0204D530 1001d9e5
	and      r0, r0, #0x80            ; 0204D534 800000e2
	cmp      r0, #0x80                ; 0204D538 800050e3
	bne      .loc_0204D5A0            ; 0204D53C 1700001a
	cmp      r8, #4                   ; 0204D540 040058e3
	addlt    sp, sp, #0x18c           ; 0204D544 63df8db2
	addlt    sp, sp, #0x400           ; 0204D548 01db8db2
	poplt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204D54C f08fbdb8
	ldr      r4, [r6], #4             ; 0204D550 044096e4
	mov      r0, sb                   ; 0204D554 0900a0e1
	lsr      r2, r4, #0x18            ; 0204D558 242ca0e1
	lsr      r1, r4, #8               ; 0204D55C 2414a0e1
	lsl      r3, r4, #8               ; 0204D560 0434a0e1
	lsl      r4, r4, #0x18            ; 0204D564 044ca0e1
	and      r2, r2, #0xff            ; 0204D568 ff2002e2
	and      r1, r1, #0xff00          ; 0204D56C ff1c01e2
	and      r3, r3, #0xff0000        ; 0204D570 ff3803e2
	orr      r1, r2, r1               ; 0204D574 011082e1
	orr      r2, r3, r1               ; 0204D578 012083e1
	and      r4, r4, #0xff000000      ; 0204D57C ff4404e2
	mov      r1, r7                   ; 0204D580 0710a0e1
	orr      r2, r4, r2               ; 0204D584 022084e1
	sub      r8, r8, #4               ; 0204D588 048048e2
	bl       Timer_0204D30C           ; 0204D58C 5effffeb
	cmp      r0, #0                   ; 0204D590 000050e3
	addeq    sp, sp, #0x18c           ; 0204D594 63df8d02
	addeq    sp, sp, #0x400           ; 0204D598 01db8d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204D59C f08fbd08
.loc_0204D5A0:
	add      r1, sp, #0x10            ; 0204D5A0 10108de2
	mov      r0, sb                   ; 0204D5A4 0900a0e1
	mov      r2, r6                   ; 0204D5A8 0620a0e1
	mov      r3, r8                   ; 0204D5AC 0830a0e1
	str      r7, [sp]                 ; 0204D5B0 00708de5
	bl       Sub_0204CDA8             ; 0204D5B4 fbfdffeb
	add      sp, sp, #0x18c           ; 0204D5B8 63df8de2
	add      sp, sp, #0x400           ; 0204D5BC 01db8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204D5C0 f08fbde8
.loc_0204D5C4:
	mov      sl, #0                   ; 0204D5C4 00a0a0e3
	; ptr 0x0214F8FC
	ldr      r3, [pc, #0x314]         ; 0204D5C8 14339fe5
	mov      r1, sl                   ; 0204D5CC 0a10a0e1
	mov      r0, #3                   ; 0204D5D0 0300a0e3
	mov      r2, #8                   ; 0204D5D4 0820a0e3
	bl       Sub_02035E3C             ; 0204D5D8 17a2ffeb
	mov      fp, #8                   ; 0204D5DC 08b0a0e3
	mov      r4, #3                   ; 0204D5E0 0340a0e3
.loc_0204D5E4:
	add      r0, sb, sl               ; 0204D5E4 0a0089e0
	ldrsb    r1, [r5, sl]             ; 0204D5E8 da1095e1
	ldrsb    r0, [r0, #0x84]          ; 0204D5EC d408d0e1
	cmp      r1, r0                   ; 0204D5F0 000051e1
	addne    sp, sp, #0x18c           ; 0204D5F4 63df8d12
	addne    sp, sp, #0x400           ; 0204D5F8 01db8d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204D5FC f08fbd18
	add      sl, sl, #1               ; 0204D600 01a08ae2
	cmp      sl, #4                   ; 0204D604 04005ae3
	blt      .loc_0204D5E4            ; 0204D608 f5ffffba
	cmp      r8, #0xf                 ; 0204D60C 0f0058e3
	blt      .loc_0204D67C            ; 0204D610 190000ba
	add      r5, r6, r8               ; 0204D614 085086e0
	; string "%02x"
	ldr      r1, [pc, #0x2c8]         ; 0204D618 c8129fe5
	add      r2, sp, #8               ; 0204D61C 08208de2
	sub      r0, r5, #0xf             ; 0204D620 0f0045e2
	bl       Sub_0201AF44             ; 0204D624 4636ffeb
	ldr      r0, [sp, #8]             ; 0204D628 08009de5
	; ptr 0x0214F924
	ldr      r3, [pc, #0x2b8]         ; 0204D62C b8329fe5
	strb     r0, [sb, #0x110]         ; 0204D630 1001c9e5
	and      r1, r0, #0xff            ; 0204D634 ff1000e2
	str      r1, [sp]                 ; 0204D638 00108de5
	mov      r0, r4                   ; 0204D63C 0400a0e1
	mov      r2, fp                   ; 0204D640 0b20a0e1
	mov      r1, #4                   ; 0204D644 0410a0e3
	bl       Sub_02035E3C             ; 0204D648 fba1ffeb
	ldr      r0, [sb, #0xa8]          ; 0204D64C a80099e5
	cmp      r0, #0                   ; 0204D650 000050e3
	beq      .loc_0204D668            ; 0204D654 0300000a
	mov      r0, sb                   ; 0204D658 0900a0e1
	sub      r1, r5, #0xd             ; 0204D65C 0d1045e2
	bl       Sub_0204C7A8             ; 0204D660 50fcffeb
	b        .loc_0204D67C            ; 0204D664 040000ea
.loc_0204D668:
	; ptr 0x0214F944
	ldr      r3, [pc, #0x280]         ; 0204D668 80329fe5
	mov      r0, r4                   ; 0204D66C 0400a0e1
	mov      r2, fp                   ; 0204D670 0b20a0e1
	mov      r1, #0                   ; 0204D674 0010a0e3
	bl       Sub_02035E3C             ; 0204D678 efa1ffeb
.loc_0204D67C:
	add      r1, sp, #0x10            ; 0204D67C 10108de2
	mov      r0, sb                   ; 0204D680 0900a0e1
	mov      r2, r6                   ; 0204D684 0620a0e1
	mov      r3, r8                   ; 0204D688 0830a0e1
	bl       Sub_0204C70C             ; 0204D68C 1efcffeb
	b        .loc_0204D85C            ; 0204D690 710000ea
.loc_0204D694:
	; ptr 0x0214F974
	ldr      r3, [pc, #0x258]         ; 0204D694 58329fe5
	mov      r0, #3                   ; 0204D698 0300a0e3
	mov      r1, #0                   ; 0204D69C 0010a0e3
	mov      r2, #8                   ; 0204D6A0 0820a0e3
	bl       Sub_02035E3C             ; 0204D6A4 e4a1ffeb
	ldr      r0, [sp, #0x588]         ; 0204D6A8 88059de5
	cmp      r8, #0x20                ; 0204D6AC 200058e3
	movgt    r8, #0x20                ; 0204D6B0 2080a0c3
	mov      r3, #5                   ; 0204D6B4 0530a0e3
	mov      r1, r6                   ; 0204D6B8 0610a0e1
	mov      r2, r8                   ; 0204D6BC 0820a0e1
	add      r0, sl, r0               ; 0204D6C0 00008ae0
	strb     r3, [sp, #0x10]          ; 0204D6C4 1030cde5
	bl       Memcpy_0201C5C0          ; 0204D6C8 bc3bffeb
	ldr      r0, [sp, #0x588]         ; 0204D6CC 88059de5
	add      r0, r0, r8               ; 0204D6D0 080080e0
	str      r0, [sp, #0x588]         ; 0204D6D4 88058de5
	b        .loc_0204D85C            ; 0204D6D8 5f0000ea
.loc_0204D6DC:
	mov      r4, #0                   ; 0204D6DC 0040a0e3
	; ptr 0x0214F990
	ldr      r3, [pc, #0x210]         ; 0204D6E0 10329fe5
	mov      r1, r4                   ; 0204D6E4 0410a0e1
	mov      r0, #3                   ; 0204D6E8 0300a0e3
	mov      r2, #2                   ; 0204D6EC 0220a0e3
	bl       Sub_02035E3C             ; 0204D6F0 d1a1ffeb
	ldr      r1, [sb, #0xb8]          ; 0204D6F4 b81099e5
	sub      r0, r4, #1               ; 0204D6F8 010044e2
	cmp      r1, r0                   ; 0204D6FC 000051e1
	addeq    sp, sp, #0x18c           ; 0204D700 63df8d02
	addeq    sp, sp, #0x400           ; 0204D704 01db8d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204D708 f08fbd08
.loc_0204D70C:
	add      r0, sb, r4               ; 0204D70C 040089e0
	ldrsb    r1, [r5, r4]             ; 0204D710 d41095e1
	ldrsb    r0, [r0, #0x84]          ; 0204D714 d408d0e1
	cmp      r1, r0                   ; 0204D718 000051e1
	addne    sp, sp, #0x18c           ; 0204D71C 63df8d12
	addne    sp, sp, #0x400           ; 0204D720 01db8d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204D724 f08fbd18
	add      r4, r4, #1               ; 0204D728 014084e2
	cmp      r4, #4                   ; 0204D72C 040054e3
	blt      .loc_0204D70C            ; 0204D730 f5ffffba
	cmp      r8, #2                   ; 0204D734 020058e3
	addlt    sp, sp, #0x18c           ; 0204D738 63df8db2
	addlt    sp, sp, #0x400           ; 0204D73C 01db8db2
	poplt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204D740 f08fbdb8
	mvn      r0, #0                   ; 0204D744 0000e0e3
	str      r0, [sb, #0xb8]          ; 0204D748 b80089e5
	ldrsb    r0, [r6]                 ; 0204D74C d000d6e1
	ldr      r2, [sb, #0x10c]         ; 0204D750 0c2199e5
	ldr      r3, [sb, #0x9c]          ; 0204D754 9c3099e5
	add      r1, r6, #1               ; 0204D758 011086e2
	blx      r3                       ; 0204D75C 33ff2fe1
	add      sp, sp, #0x18c           ; 0204D760 63df8de2
	add      sp, sp, #0x400           ; 0204D764 01db8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204D768 f08fbde8
.loc_0204D76C:
	mov      r4, #0                   ; 0204D76C 0040a0e3
	; ptr 0x0214F9B0
	ldr      r3, [pc, #0x184]         ; 0204D770 84319fe5
	mov      r1, r4                   ; 0204D774 0410a0e1
	mov      r0, #3                   ; 0204D778 0300a0e3
	mov      r2, #8                   ; 0204D77C 0820a0e3
	bl       Sub_02035E3C             ; 0204D780 ada1ffeb
	mov      r2, sl                   ; 0204D784 0a20a0e1
.loc_0204D788:
	add      r0, sb, r4               ; 0204D788 040089e0
	ldrsb    r1, [r5, r4]             ; 0204D78C d41095e1
	ldrsb    r0, [r0, #0x84]          ; 0204D790 d408d0e1
	cmp      r1, r0                   ; 0204D794 000051e1
	addne    sp, sp, #0x18c           ; 0204D798 63df8d12
	addne    sp, sp, #0x400           ; 0204D79C 01db8d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204D7A0 f08fbd18
	add      r4, r4, #1               ; 0204D7A4 014084e2
	str      r4, [sp, #0xc]           ; 0204D7A8 0c408de5
	cmp      r4, #4                   ; 0204D7AC 040054e3
	blt      .loc_0204D788            ; 0204D7B0 f4ffffba
	cmp      r8, #4                   ; 0204D7B4 040058e3
	addlt    sp, sp, #0x18c           ; 0204D7B8 63df8db2
	addlt    sp, sp, #0x400           ; 0204D7BC 01db8db2
	poplt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204D7C0 f08fbdb8
	mov      r0, #7                   ; 0204D7C4 0700a0e3
	strb     r0, [sp, #0x10]          ; 0204D7C8 1000cde5
	ldrb     r4, [r6]                 ; 0204D7CC 0040d6e5
	ldr      r0, [sp, #0x588]         ; 0204D7D0 88059de5
	ldrb     r1, [r6, #1]             ; 0204D7D4 0110d6e5
	add      r5, r2, r0               ; 0204D7D8 005082e0
	strb     r4, [r2, r0]             ; 0204D7DC 0040c2e7
	strb     r1, [r5, #1]             ; 0204D7E0 0110c5e5
	ldrb     r3, [r6, #2]             ; 0204D7E4 0230d6e5
	ldrb     r2, [r6, #3]             ; 0204D7E8 0320d6e5
	add      r0, sp, #0xc             ; 0204D7EC 0c008de2
	strb     r1, [r0, #1]             ; 0204D7F0 0110c0e5
	strb     r3, [r5, #2]             ; 0204D7F4 0230c5e5
	strb     r2, [r5, #3]             ; 0204D7F8 0320c5e5
	ldr      r1, [sp, #0x588]         ; 0204D7FC 88159de5
	strb     r2, [r0, #3]             ; 0204D800 0320c0e5
	add      r2, r1, #4               ; 0204D804 042081e2
	strb     r4, [r0]                 ; 0204D808 0040c0e5
	strb     r3, [r0, #2]             ; 0204D80C 0230c0e5
	ldr      r1, [sp, #0xc]           ; 0204D810 0c109de5
	mov      r0, sb                   ; 0204D814 0900a0e1
	str      r2, [sp, #0x588]         ; 0204D818 88258de5
	bl       Memcpy_0204D13C          ; 0204D81C 46feffeb
	cmp      r0, #0                   ; 0204D820 000050e3
	bne      .loc_0204D85C            ; 0204D824 0c00001a
	mov      r0, sb                   ; 0204D828 0900a0e1
	add      r1, r6, #4               ; 0204D82C 041086e2
	sub      r2, r8, #4               ; 0204D830 042048e2
	bl       Sub_0204CFF8             ; 0204D834 effdffeb
	b        .loc_0204D85C            ; 0204D838 070000ea
.loc_0204D83C:
	; ptr 0x0214F9D4
	ldr      r3, [pc, #0xbc]          ; 0204D83C bc309fe5
	mov      r0, #3                   ; 0204D840 0300a0e3
	mov      r1, #0                   ; 0204D844 0010a0e3
	mov      r2, #0x10                ; 0204D848 1020a0e3
	bl       Sub_02035E3C             ; 0204D84C 7aa1ffeb
.loc_0204D850:
	add      sp, sp, #0x18c           ; 0204D850 63df8de2
	add      sp, sp, #0x400           ; 0204D854 01db8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204D858 f08fbde8
.loc_0204D85C:
	str      r7, [sp]                 ; 0204D85C 00708de5
	mov      r0, #8                   ; 0204D860 0800a0e3
	str      r0, [sp, #4]             ; 0204D864 04008de5
	add      r7, sp, #0x10            ; 0204D868 10708de2
	mov      r6, #0                   ; 0204D86C 0060a0e3
	ldr      r0, [sb]                 ; 0204D870 000099e5
	ldr      r2, [sp, #0x588]         ; 0204D874 88259de5
	mov      r1, r7                   ; 0204D878 0710a0e1
	mov      r3, r6                   ; 0204D87C 0630a0e1
	bl       Sub_02035434             ; 0204D880 eb9effeb
	ldr      r2, [sp, #0x588]         ; 0204D884 88259de5
	mov      r5, #3                   ; 0204D888 0350a0e3
	str      r2, [sp]                 ; 0204D88C 00208de5
	; ptr 0x0214F9F4
	ldr      r3, [pc, #0x6c]          ; 0204D890 6c309fe5
	mov      r0, r5                   ; 0204D894 0500a0e1
	mov      r1, r6                   ; 0204D898 0610a0e1
	mov      r2, #0x10                ; 0204D89C 1020a0e3
	bl       Sub_02035E3C             ; 0204D8A0 65a1ffeb
	ldr      r4, [sp, #0x588]         ; 0204D8A4 88459de5
	mov      r0, r5                   ; 0204D8A8 0500a0e1
	mov      r1, r6                   ; 0204D8AC 0610a0e1
	mov      r3, r7                   ; 0204D8B0 0730a0e1
	mov      r2, #0x20                ; 0204D8B4 2020a0e3
	str      r4, [sp]                 ; 0204D8B8 00408de5
	bl       Sub_02035F14             ; 0204D8BC 94a1ffeb
	add      sp, sp, #0x18c           ; 0204D8C0 63df8de2
	add      sp, sp, #0x400           ; 0204D8C4 01db8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204D8C8 f08fbde8
	.word    0x0214F83C          ; 0204D8CC
	.word    0x0214E5E8          ; 0204D8D0
	.word    0x0214F854          ; 0204D8D4
	.word    0x0214F87C          ; 0204D8D8
	.word    0x0214F8B8          ; 0204D8DC
	.word    0x0214F8E0          ; 0204D8E0
	.word    0x0214F8FC          ; 0204D8E4
	; ptr to string "%02x"
	.word    0x0214F91C          ; 0204D8E8
	.word    0x0214F924          ; 0204D8EC
	.word    0x0214F944          ; 0204D8F0
	.word    0x0214F974          ; 0204D8F4
	.word    0x0214F990          ; 0204D8F8
	.word    0x0214F9B0          ; 0204D8FC
	.word    0x0214F9D4          ; 0204D900
	.word    0x0214F9F4          ; 0204D904


Timer_0204D908::
; Contains a loop
; arm at 0x0204D908, 0x9C bytes, class: timer
; calls: Sub_0204C6DC, Sub_02035434, Timer_020358B4, Sub_02035E3C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0204D908 f8402de9
	sub      sp, sp, #0x2f8           ; 0204D90C bedf4de2
	sub      sp, sp, #0x800           ; 0204D910 02db4de2
	add      r5, sp, #0x500           ; 0204D914 055c8de2
	mov      r7, r0                   ; 0204D918 0070a0e1
	add      r5, r5, #0x7c            ; 0204D91C 7c5085e2
	mov      r4, #8                   ; 0204D920 0840a0e3
	mov      r6, #0                   ; 0204D924 0060a0e3
	mov      r0, r5                   ; 0204D928 0500a0e1
	mov      r1, r4                   ; 0204D92C 0410a0e1
	add      r2, r7, #0x84            ; 0204D930 842087e2
	str      r6, [sp, #0xaf4]         ; 0204D934 f46a8de5
	bl       Sub_0204C6DC             ; 0204D938 67fbffeb
	add      r0, r7, #0xcc            ; 0204D93C cc0087e2
	stm      sp, {r0, r4}             ; 0204D940 11008de8
	ldr      r0, [r7]                 ; 0204D944 000097e5
	ldr      r2, [sp, #0xaf4]         ; 0204D948 f42a9de5
	mov      r1, r5                   ; 0204D94C 0510a0e1
	mov      r3, r6                   ; 0204D950 0630a0e1
	bl       Sub_02035434             ; 0204D954 b69effeb
	bl       Timer_020358B4           ; 0204D958 d59fffeb
	mov      lr, sp                   ; 0204D95C 0de0a0e1
	str      r0, [r7, #0xb0]          ; 0204D960 b00087e5
	mov      ip, #0x57                ; 0204D964 57c0a0e3
.loc_0204D968:
	ldm      r5!, {r0, r1, r2, r3}    ; 0204D968 0f00b5e8
	stm      lr!, {r0, r1, r2, r3}    ; 0204D96C 0f00aee8
	subs     ip, ip, #1               ; 0204D970 01c05ce2
	bne      .loc_0204D968            ; 0204D974 fbffff1a
	; ptr 0x0214FA1C
	ldr      r3, [pc, #0x20]          ; 0204D978 20309fe5
	ldm      r5, {r0, r1, r2}         ; 0204D97C 070095e8
	stm      lr, {r0, r1, r2}         ; 0204D980 07008ee8
	mov      r0, #3                   ; 0204D984 0300a0e3
	mov      r1, #0                   ; 0204D988 0010a0e3
	mov      r2, #0x10                ; 0204D98C 1020a0e3
	bl       Sub_02035E3C             ; 0204D990 29a1ffeb
	add      sp, sp, #0x2f8           ; 0204D994 bedf8de2
	add      sp, sp, #0x800           ; 0204D998 02db8de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0204D99C f880bde8
	.word    0x0214FA1C          ; 0204D9A0


Format_0204D9A4::
; References strings: "localip%d" | "localport" | "natneg"
; Contains a loop
; arm at 0x0204D9A4, 0x2BC bytes, class: format
; calls: Sub_0204C6DC, Sub_02004F4C, Sub_0204C304, Sub_02073C60, Sub_0204C2CC, Memcpy_0201C5C0, Sub_0204CAD4, Sub_02035434 ...
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0204D9A4 f04f2de9
	sub      sp, sp, #0x31c           ; 0204D9A8 c7df4de2
	sub      sp, sp, #0x800           ; 0204D9AC 02db4de2
	mov      sl, r0                   ; 0204D9B0 00a0a0e1
	add      r7, sp, #0x5a0           ; 0204D9B4 5a7e8de2
	mov      sb, r1                   ; 0204D9B8 0190a0e1
	mov      r8, #0                   ; 0204D9BC 0080a0e3
	mov      r0, r7                   ; 0204D9C0 0700a0e1
	add      r2, sl, #0x84            ; 0204D9C4 84208ae2
	mov      r1, #3                   ; 0204D9C8 0310a0e3
	str      r8, [sp, #0xb18]         ; 0204D9CC 188b8de5
	bl       Sub_0204C6DC             ; 0204D9D0 41fbffeb
	ldr      r4, [pc, #0x250]         ; 0204D9D4 50429fe5
	ldr      r0, [r4]                 ; 0204D9D8 000094e5
	cmp      r0, #0                   ; 0204D9DC 000050e3
	ble      .loc_0204DA30            ; 0204D9E0 120000da
	; string "localip%d"
	ldr      fp, [pc, #0x244]         ; 0204D9E4 44b29fe5
	ldr      r5, [pc, #0x244]         ; 0204D9E8 44529fe5
	add      r6, sp, #0x10            ; 0204D9EC 10608de2
.loc_0204D9F0:
	mov      r0, r6                   ; 0204D9F0 0600a0e1
	mov      r1, fp                   ; 0204D9F4 0b10a0e1
	mov      r2, r8                   ; 0204D9F8 0820a0e1
	bl       Sub_02004F4C             ; 0204D9FC 52ddfeeb
	mov      r0, r7                   ; 0204DA00 0700a0e1
	mov      r1, r6                   ; 0204DA04 0610a0e1
	bl       Sub_0204C304             ; 0204DA08 3dfaffeb
	ldr      r0, [r5, r8, lsl #2]     ; 0204DA0C 080195e7
	bl       Sub_02073C60             ; 0204DA10 929800eb
	mov      r1, r0                   ; 0204DA14 0010a0e1
	mov      r0, r7                   ; 0204DA18 0700a0e1
	bl       Sub_0204C304             ; 0204DA1C 38faffeb
	add      r8, r8, #1               ; 0204DA20 018088e2
	ldr      r0, [r4]                 ; 0204DA24 000094e5
	cmp      r8, r0                   ; 0204DA28 000058e1
	blt      .loc_0204D9F0            ; 0204DA2C efffffba
.loc_0204DA30:
	add      r5, sp, #0x5a0           ; 0204DA30 5a5e8de2
	; string "localport"
	ldr      r1, [pc, #0x1fc]         ; 0204DA34 fc119fe5
	mov      r0, r5                   ; 0204DA38 0500a0e1
	mov      r4, #0                   ; 0204DA3C 0040a0e3
	bl       Sub_0204C304             ; 0204DA40 2ffaffeb
	ldr      r1, [sl, #0xc0]          ; 0204DA44 c0109ae5
	mov      r0, r5                   ; 0204DA48 0500a0e1
	bl       Sub_0204C2CC             ; 0204DA4C 1efaffeb
	; string "natneg"
	ldr      r1, [pc, #0x1e4]         ; 0204DA50 e4119fe5
	mov      r0, r5                   ; 0204DA54 0500a0e1
	bl       Sub_0204C304             ; 0204DA58 29faffeb
	ldr      r0, [sl, #0xc8]          ; 0204DA5C c8009ae5
	; ptr 0x0214FA58
	ldr      r1, [pc, #0x1d8]         ; 0204DA60 d8119fe5
	cmp      r0, #0                   ; 0204DA64 000050e3
	; ptr 0x0214FA5C
	ldreq    r1, [pc, #0x1d4]         ; 0204DA68 d4119f05
	mov      r0, r5                   ; 0204DA6C 0500a0e1
	bl       Sub_0204C304             ; 0204DA70 23faffeb
	cmp      sb, #0                   ; 0204DA74 000059e3
	beq      .loc_0204DA94            ; 0204DA78 0500000a
	; string "statechanged"
	ldr      r1, [pc, #0x1c4]         ; 0204DA7C c4119fe5
	mov      r0, r5                   ; 0204DA80 0500a0e1
	bl       Sub_0204C304             ; 0204DA84 1efaffeb
	mov      r0, r5                   ; 0204DA88 0500a0e1
	mov      r1, sb                   ; 0204DA8C 0910a0e1
	bl       Sub_0204C2CC             ; 0204DA90 0dfaffeb
.loc_0204DA94:
	; string "gamename"
	ldr      r1, [pc, #0x1b0]         ; 0204DA94 b0119fe5
	mov      r0, r5                   ; 0204DA98 0500a0e1
	bl       Sub_0204C304             ; 0204DA9C 18faffeb
	mov      r0, r5                   ; 0204DAA0 0500a0e1
	add      r1, sl, #4               ; 0204DAA4 04108ae2
	bl       Sub_0204C304             ; 0204DAA8 15faffeb
	ldr      r0, [sl, #0xa8]          ; 0204DAAC a8009ae5
	cmp      r0, #0                   ; 0204DAB0 000050e3
	beq      .loc_0204DAEC            ; 0204DAB4 0c00000a
	; string "publicip"
	ldr      r1, [pc, #0x190]         ; 0204DAB8 90119fe5
	mov      r0, r5                   ; 0204DABC 0500a0e1
	bl       Sub_0204C304             ; 0204DAC0 0ffaffeb
	ldr      r1, [sl, #0x104]         ; 0204DAC4 04119ae5
	mov      r0, r5                   ; 0204DAC8 0500a0e1
	bl       Sub_0204C2CC             ; 0204DACC fef9ffeb
	; string "publicport"
	ldr      r1, [pc, #0x17c]         ; 0204DAD0 7c119fe5
	mov      r0, r5                   ; 0204DAD4 0500a0e1
	bl       Sub_0204C304             ; 0204DAD8 09faffeb
	add      r0, sl, #0x100           ; 0204DADC 010c8ae2
	ldrh     r1, [r0, #8]             ; 0204DAE0 b810d0e1
	mov      r0, r5                   ; 0204DAE4 0500a0e1
	bl       Sub_0204C2CC             ; 0204DAE8 f7f9ffeb
.loc_0204DAEC:
	cmp      sb, #2                   ; 0204DAEC 020059e3
	beq      .loc_0204DB90            ; 0204DAF0 2600000a
	add      r6, sp, #0x24            ; 0204DAF4 24608de2
	ldr      r2, [sp, #0xb18]         ; 0204DAF8 182b9de5
	add      r1, sp, #0x5a0           ; 0204DAFC 5a1e8de2
	mov      r0, r6                   ; 0204DB00 0600a0e1
	bl       Memcpy_0201C5C0          ; 0204DB04 ad3affeb
	ldr      r0, [sp, #0xb18]         ; 0204DB08 180b9de5
	mov      r5, #0xff                ; 0204DB0C ff50a0e3
	str      r0, [sp, #0x59c]         ; 0204DB10 9c058de5
	str      r5, [sp]                 ; 0204DB14 00508de5
	stmib    sp, {r4, r5}             ; 0204DB18 30008de9
	mov      r0, sl                   ; 0204DB1C 0a00a0e1
	mov      r1, r6                   ; 0204DB20 0610a0e1
	mov      r2, r5                   ; 0204DB24 0520a0e1
	mov      r3, r4                   ; 0204DB28 0430a0e1
	str      r4, [sp, #0xc]           ; 0204DB2C 0c408de5
	bl       Sub_0204CAD4             ; 0204DB30 e7fbffeb
	ldr      r1, [sp, #0x59c]         ; 0204DB34 9c159de5
	ldr      r0, [pc, #0x118]         ; 0204DB38 18019fe5
	sub      r0, r0, r1               ; 0204DB3C 010040e0
	cmp      r0, #1                   ; 0204DB40 010050e3
	bge      .loc_0204DB74            ; 0204DB44 0a0000aa
	ldr      r1, [sp, #0xb18]         ; 0204DB48 181b9de5
	mov      r0, sl                   ; 0204DB4C 0a00a0e1
	str      r1, [sp, #0x59c]         ; 0204DB50 9c158de5
	str      r4, [sp]                 ; 0204DB54 00408de5
	str      r4, [sp, #4]             ; 0204DB58 04408de5
	str      r4, [sp, #8]             ; 0204DB5C 08408de5
	mov      r1, r6                   ; 0204DB60 0610a0e1
	mov      r2, r5                   ; 0204DB64 0520a0e1
	mov      r3, r4                   ; 0204DB68 0430a0e1
	str      r4, [sp, #0xc]           ; 0204DB6C 0c408de5
	bl       Sub_0204CAD4             ; 0204DB70 d7fbffeb
.loc_0204DB74:
	ldr      r2, [sp, #0x59c]         ; 0204DB74 9c259de5
	add      r0, sp, #0x5a0           ; 0204DB78 5a0e8de2
	add      r1, sp, #0x24            ; 0204DB7C 24108de2
	bl       Memcpy_0201C5C0          ; 0204DB80 8e3affeb
	ldr      r0, [sp, #0x59c]         ; 0204DB84 9c059de5
	str      r0, [sp, #0xb18]         ; 0204DB88 180b8de5
	b        .loc_0204DBAC            ; 0204DB8C 060000ea
.loc_0204DB90:
	ldr      r1, [sp, #0xb18]         ; 0204DB90 181b9de5
	ldr      r0, [pc, #0xbc]          ; 0204DB94 bc009fe5
	sub      r0, r0, r1               ; 0204DB98 010040e0
	cmp      r0, #1                   ; 0204DB9C 010050e3
	addge    r0, r1, #1               ; 0204DBA0 010081a2
	strge    r0, [sp, #0xb18]         ; 0204DBA4 180b8da5
	strbge   r4, [r5, r1]             ; 0204DBA8 0140c5a7
.loc_0204DBAC:
	add      r0, sl, #0xcc            ; 0204DBAC cc008ae2
	str      r0, [sp]                 ; 0204DBB0 00008de5
	mov      r0, #8                   ; 0204DBB4 0800a0e3
	str      r0, [sp, #4]             ; 0204DBB8 04008de5
	ldr      r0, [sl]                 ; 0204DBBC 00009ae5
	ldr      r2, [sp, #0xb18]         ; 0204DBC0 182b9de5
	add      r1, sp, #0x5a0           ; 0204DBC4 5a1e8de2
	mov      r3, r4                   ; 0204DBC8 0430a0e1
	bl       Sub_02035434             ; 0204DBCC 189effeb
	bl       Timer_020358B4           ; 0204DBD0 379fffeb
	cmp      sb, #0                   ; 0204DBD4 000059e3
	str      r0, [sl, #0xac]          ; 0204DBD8 ac008ae5
	str      r0, [sl, #0xb0]          ; 0204DBDC b0008ae5
	strne    r4, [sl, #0xb4]          ; 0204DBE0 b4408a15
	ldr      r2, [sp, #0xb18]         ; 0204DBE4 182b9de5
	mov      r6, #3                   ; 0204DBE8 0360a0e3
	str      r2, [sp]                 ; 0204DBEC 00208de5
	; ptr 0x0214FA94
	ldr      r3, [pc, #0x64]          ; 0204DBF0 64309fe5
	mov      r0, r6                   ; 0204DBF4 0600a0e1
	mov      r1, r4                   ; 0204DBF8 0410a0e1
	mov      r2, #0x10                ; 0204DBFC 1020a0e3
	bl       Sub_02035E3C             ; 0204DC00 8da0ffeb
	ldr      r5, [sp, #0xb18]         ; 0204DC04 185b9de5
	add      r3, sp, #0x5a0           ; 0204DC08 5a3e8de2
	mov      r0, r6                   ; 0204DC0C 0600a0e1
	mov      r1, r4                   ; 0204DC10 0410a0e1
	mov      r2, #0x20                ; 0204DC14 2020a0e3
	str      r5, [sp]                 ; 0204DC18 00508de5
	bl       Sub_02035F14             ; 0204DC1C bca0ffeb
	add      sp, sp, #0x31c           ; 0204DC20 c7df8de2
	add      sp, sp, #0x800           ; 0204DC24 02db8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204DC28 f08fbde8
	.word    0x02164DDC          ; 0204DC2C
	; ptr to string "localip%d"
	.word    0x0214FA38          ; 0204DC30
	.word    0x02164DE0          ; 0204DC34
	; ptr to string "localport"
	.word    0x0214FA44          ; 0204DC38
	; ptr to string "natneg"
	.word    0x0214FA50          ; 0204DC3C
	.word    0x0214FA58          ; 0204DC40
	.word    0x0214FA5C          ; 0204DC44
	; ptr to string "statechanged"
	.word    0x0214FA60          ; 0204DC48
	; ptr to string "gamename"
	.word    0x0214FA70          ; 0204DC4C
	; ptr to string "publicip"
	.word    0x0214FA7C          ; 0204DC50
	; ptr to string "publicport"
	.word    0x0214FA88          ; 0204DC54
	.word    0x00000578          ; 0204DC58
	.word    0x0214FA94          ; 0204DC5C


GamespySub_0204DC60::
; General logic (not yet identified)
; arm at 0x0204DC60, 0x44 bytes
; calls: Sub_0201EB5C
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204DC60 38402de9
	; ptr 0x0214FC10
	ldr      r4, [pc, #0x34]          ; 0204DC64 34409fe5
	mov      r5, r0                   ; 0204DC68 0050a0e1
	ldr      r1, [r4, #0x7c]          ; 0204DC6C 7c1094e5
	bl       Sub_0201EB5C             ; 0204DC70 b943ffeb
	cmp      r0, #0                   ; 0204DC74 000050e3
	beq      .loc_0204DC90            ; 0204DC78 0400000a
	ldr      r1, [r4, #0x80]          ; 0204DC7C 801094e5
	mov      r0, r5                   ; 0204DC80 0500a0e1
	bl       Sub_0201EB5C             ; 0204DC84 b443ffeb
	cmp      r0, #0                   ; 0204DC88 000050e3
	bne      .loc_0204DC98            ; 0204DC8C 0100001a
.loc_0204DC90:
	mov      r0, #1                   ; 0204DC90 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0204DC94 3880bde8
.loc_0204DC98:
	mov      r0, #0                   ; 0204DC98 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0204DC9C 3880bde8
	.word    0x0214FC10          ; 0204DCA0


Sub_0204DCA4::
; General logic (not yet identified)
; arm at 0x0204DCA4, 0x9C bytes
; calls: Sub_02035E3C
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0204DCA4 f8402de9
	sub      sp, sp, #8               ; 0204DCA8 08d04de2
	mov      r5, #3                   ; 0204DCAC 0350a0e3
	mov      r7, r0                   ; 0204DCB0 0070a0e1
	mov      r4, #4                   ; 0204DCB4 0440a0e3
	mov      r6, r1                   ; 0204DCB8 0160a0e1
	; ptr 0x02150008
	ldr      r3, [pc, #0x6c]          ; 0204DCBC 6c309fe5
	mov      r0, r5                   ; 0204DCC0 0500a0e1
	mov      r1, r4                   ; 0204DCC4 0410a0e1
	mov      r2, #0x40                ; 0204DCC8 4020a0e3
	bl       Sub_02035E3C             ; 0204DCCC 5aa0ffeb
	cmp      r7, #0x32                ; 0204DCD0 320057e3
	blt      .loc_0204DCE0            ; 0204DCD4 010000ba
	cmp      r7, #0xfe                ; 0204DCD8 fe0057e3
	ble      .loc_0204DD04            ; 0204DCDC 080000da
.loc_0204DCE0:
	; ptr 0x02150020
	ldr      r3, [pc, #0x4c]          ; 0204DCE0 4c309fe5
	str      r7, [sp]                 ; 0204DCE4 00708de5
	mov      r0, #3                   ; 0204DCE8 0300a0e3
	mov      r1, #4                   ; 0204DCEC 0410a0e3
	mov      r2, #2                   ; 0204DCF0 0220a0e3
	str      r6, [sp, #4]             ; 0204DCF4 04608de5
	bl       Sub_02035E3C             ; 0204DCF8 4fa0ffeb
	add      sp, sp, #8               ; 0204DCFC 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0204DD00 f880bde8
.loc_0204DD04:
	; ptr 0x0215004C
	ldr      r3, [pc, #0x2c]          ; 0204DD04 2c309fe5
	str      r7, [sp]                 ; 0204DD08 00708de5
	mov      r0, r5                   ; 0204DD0C 0500a0e1
	mov      r1, r4                   ; 0204DD10 0410a0e1
	mov      r2, #0x10                ; 0204DD14 1020a0e3
	str      r6, [sp, #4]             ; 0204DD18 04608de5
	bl       Sub_02035E3C             ; 0204DD1C 46a0ffeb
	; ptr 0x0214FC10
	ldr      r0, [pc, #0x14]          ; 0204DD20 14009fe5
	str      r6, [r0, r7, lsl #2]     ; 0204DD24 076180e7
	add      sp, sp, #8               ; 0204DD28 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0204DD2C f880bde8
	.word    0x02150008          ; 0204DD30
	.word    0x02150020          ; 0204DD34
	.word    0x0215004C          ; 0204DD38
	.word    0x0214FC10          ; 0204DD3C


Thunk_0204DD40::
; Thunk/veneer: forwards control to another routine
; arm at 0x0204DD40, 0x10 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 0204DD40 04c09fe5
	mov      r2, #1                   ; 0204DD44 0120a0e3
	bx       ip                       ; 0204DD48 1cff2fe1
	; func pointer -> Sub_0204DD50
	.word    0x0204DD50          ; 0204DD4C


Sub_0204DD50::
; General logic (not yet identified)
; arm at 0x0204DD50, 0x16C bytes
; calls: OsDisableIrq, OsRestoreIrq, MiCpuFill8, Thunk_0204EA18, Sub_0204DF14, Sub_0204E7A8, Sub_0204F060, Thunk_020069C4 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0204DD50 f8432de9
	mov      r8, r0                   ; 0204DD54 0080a0e1
	mov      r7, r1                   ; 0204DD58 0170a0e1
	mov      r6, r2                   ; 0204DD5C 0260a0e1
	mov      r4, #1                   ; 0204DD60 0140a0e3
	bl       OsDisableIrq             ; 0204DD64 62e5feeb
	ldr      sb, [pc, #0x148]         ; 0204DD68 48919fe5
	mov      r1, #0                   ; 0204DD6C 0010a0e3
	ldr      r2, [sb, #4]             ; 0204DD70 042099e5
	mov      r5, r0                   ; 0204DD74 0050a0e1
	str      r1, [sp]                 ; 0204DD78 00108de5
	cmp      r2, #0                   ; 0204DD7C 000052e3
	beq      .loc_0204DD90            ; 0204DD80 0200000a
	bl       OsRestoreIrq             ; 0204DD84 5fe5feeb
	mov      r0, r4                   ; 0204DD88 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0204DD8C f883bde8
.loc_0204DD90:
	cmp      r8, #0                   ; 0204DD90 000058e3
	bne      .loc_0204DDA4            ; 0204DD94 0200001a
	bl       OsRestoreIrq             ; 0204DD98 5ae5feeb
	mov      r0, r4                   ; 0204DD9C 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0204DDA0 f883bde8
.loc_0204DDA4:
	tst      r8, #0x1f                ; 0204DDA4 1f0018e3
	beq      .loc_0204DDB8            ; 0204DDA8 0200000a
	bl       OsRestoreIrq             ; 0204DDAC 55e5feeb
	mov      r0, r4                   ; 0204DDB0 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0204DDB4 f883bde8
.loc_0204DDB8:
	mov      r0, r8                   ; 0204DDB8 0800a0e1
	mov      r2, r7                   ; 0204DDBC 0720a0e1
	bl       MiCpuFill8               ; 0204DDC0 70e8feeb
	cmp      r6, #0                   ; 0204DDC4 000056e3
	ldrbeq   r6, [sb]                 ; 0204DDC8 0060d905
	cmpeq    r6, #0                   ; 0204DDCC 00005603
	bne      .loc_0204DDDC            ; 0204DDD0 0100001a
	bl       Thunk_0204EA18           ; 0204DDD4 0f0300eb
	mov      r6, r0                   ; 0204DDD8 0060a0e1
.loc_0204DDDC:
	add      r0, sp, #0               ; 0204DDDC 00008de2
	mov      r1, r6                   ; 0204DDE0 0610a0e1
	bl       Sub_0204DF14             ; 0204DDE4 4a0000eb
	cmp      r0, #0                   ; 0204DDE8 000050e3
	bne      .loc_0204DE00            ; 0204DDEC 0300001a
	mov      r0, r5                   ; 0204DDF0 0500a0e1
	bl       OsRestoreIrq             ; 0204DDF4 43e5feeb
	mov      r0, #1                   ; 0204DDF8 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0204DDFC f883bde8
.loc_0204DE00:
	ldr      r0, [sp]                 ; 0204DE00 00009de5
	cmp      r7, r0                   ; 0204DE04 000057e1
	bge      .loc_0204DE1C            ; 0204DE08 030000aa
	mov      r0, r5                   ; 0204DE0C 0500a0e1
	bl       OsRestoreIrq             ; 0204DE10 3ce5feeb
	mov      r0, #6                   ; 0204DE14 0600a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0204DE18 f883bde8
.loc_0204DE1C:
	ldr      r1, [pc, #0x94]          ; 0204DE1C 94109fe5
	add      r0, r8, #0x1000          ; 0204DE20 010a88e2
	str      r8, [r1, #4]             ; 0204DE24 048081e5
	strb     r4, [r0, #0x2de]         ; 0204DE28 de42c0e5
	ldr      r0, [r1, #4]             ; 0204DE2C 040091e5
	mov      r2, #0                   ; 0204DE30 0020a0e3
	add      r0, r0, #0x1200          ; 0204DE34 120c80e2
	strh     r2, [r0, #0xda]          ; 0204DE38 ba2dc0e1
	ldr      r0, [r1, #4]             ; 0204DE3C 040091e5
	add      r0, r0, #0x1200          ; 0204DE40 120c80e2
	strh     r2, [r0, #0xd8]          ; 0204DE44 b82dc0e1
	ldr      r0, [r1, #4]             ; 0204DE48 040091e5
	add      r0, r0, #0x1000          ; 0204DE4C 010a80e2
	strb     r2, [r0, #0x2dc]         ; 0204DE50 dc22c0e5
	ldr      r0, [r1, #4]             ; 0204DE54 040091e5
	add      r0, r0, #0x1000          ; 0204DE58 010a80e2
	strb     r2, [r0, #0x2dd]         ; 0204DE5C dd22c0e5
	ldr      r0, [r1, #4]             ; 0204DE60 040091e5
	add      r0, r0, #0x1000          ; 0204DE64 010a80e2
	strb     r6, [r0, #0x2df]         ; 0204DE68 df62c0e5
	bl       Sub_0204E7A8             ; 0204DE6C 4d0200eb
	bl       Sub_0204F060             ; 0204DE70 7a0400eb
	bl       Thunk_020069C4           ; 0204DE74 d2e2feeb
	cmp      r0, #0                   ; 0204DE78 000050e3
	bne      .loc_0204DE84            ; 0204DE7C 0000001a
	bl       Timer_02006954           ; 0204DE80 b3e2feeb
.loc_0204DE84:
	bl       Thunk_02006BB0           ; 0204DE84 49e3feeb
	cmp      r0, #0                   ; 0204DE88 000050e3
	bne      .loc_0204DE94            ; 0204DE8C 0000001a
	bl       Irq_02006B74             ; 0204DE90 37e3feeb
.loc_0204DE94:
	ldr      r0, [pc, #0x1c]          ; 0204DE94 1c009fe5
	ldr      r0, [r0, #4]             ; 0204DE98 040090e5
	add      r0, r0, #0x294           ; 0204DE9C a50f80e2
	add      r0, r0, #0x1000          ; 0204DEA0 010a80e2
	bl       Sub_02006BC0             ; 0204DEA4 45e3feeb
	mov      r0, r5                   ; 0204DEA8 0500a0e1
	bl       OsRestoreIrq             ; 0204DEAC 15e5feeb
	mov      r0, #0                   ; 0204DEB0 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0204DEB4 f883bde8
	.word    0x02164F34          ; 0204DEB8


Sub_0204DEBC::
; General logic (not yet identified)
; arm at 0x0204DEBC, 0x58 bytes
; calls: OsDisableIrq, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0204DEBC 10402de9
	bl       OsDisableIrq             ; 0204DEC0 0be5feeb
	ldr      r2, [pc, #0x44]          ; 0204DEC4 44209fe5
	ldr      r1, [r2, #4]             ; 0204DEC8 041092e5
	cmp      r1, #0                   ; 0204DECC 000051e3
	bne      .loc_0204DEE0            ; 0204DED0 0200001a
	bl       OsRestoreIrq             ; 0204DED4 0be5feeb
	mov      r0, #1                   ; 0204DED8 0100a0e3
	pop      {r4, pc}                 ; 0204DEDC 1080bde8
.loc_0204DEE0:
	add      r1, r1, #0x1000          ; 0204DEE0 011a81e2
	ldrb     r1, [r1, #0x2de]         ; 0204DEE4 de12d1e5
	cmp      r1, #1                   ; 0204DEE8 010051e3
	beq      .loc_0204DEFC            ; 0204DEEC 0200000a
	bl       OsRestoreIrq             ; 0204DEF0 04e5feeb
	mov      r0, #1                   ; 0204DEF4 0100a0e3
	pop      {r4, pc}                 ; 0204DEF8 1080bde8
.loc_0204DEFC:
	mov      r4, #0                   ; 0204DEFC 0040a0e3
	str      r4, [r2, #4]             ; 0204DF00 044082e5
	bl       OsRestoreIrq             ; 0204DF04 ffe4feeb
	mov      r0, r4                   ; 0204DF08 0400a0e1
	pop      {r4, pc}                 ; 0204DF0C 1080bde8
	.word    0x02164F34          ; 0204DF10


Sub_0204DF14::
; General logic (not yet identified)
; arm at 0x0204DF14, 0x38 bytes
; calls: Thunk_0204EA18
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0204DF14 10402de9
	mov      r4, r0                   ; 0204DF18 0040a0e1
	cmp      r1, #0                   ; 0204DF1C 000051e3
	bne      .loc_0204DF2C            ; 0204DF20 0100001a
	bl       Thunk_0204EA18           ; 0204DF24 bb0200eb
	mov      r1, r0                   ; 0204DF28 0010a0e1
.loc_0204DF2C:
	cmp      r1, #1                   ; 0204DF2C 010051e3
	moveq    r0, #0x2300              ; 0204DF30 230ca003
	streq    r0, [r4]                 ; 0204DF34 00008405
	beq      .loc_0204DF44            ; 0204DF38 0100000a
	mov      r0, #0                   ; 0204DF3C 0000a0e3
	pop      {r4, pc}                 ; 0204DF40 1080bde8
.loc_0204DF44:
	mov      r0, #1                   ; 0204DF44 0100a0e3
	pop      {r4, pc}                 ; 0204DF48 1080bde8


Sub_0204DF4C::
; General logic (not yet identified)
; arm at 0x0204DF4C, 0xCC bytes
; calls: OsDisableIrq, OsRestoreIrq, Sub_0204E688, CacheMpu_020120A0, Sub_0204F4EC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0204DF4C f8402de9
	mov      r7, r0                   ; 0204DF50 0070a0e1
	mov      r6, r1                   ; 0204DF54 0160a0e1
	bl       OsDisableIrq             ; 0204DF58 e5e4feeb
	ldr      r5, [pc, #0xb0]          ; 0204DF5C b0509fe5
	mov      r4, r0                   ; 0204DF60 0040a0e1
	ldr      r1, [r5, #4]             ; 0204DF64 041095e5
	cmp      r1, #0                   ; 0204DF68 000051e3
	bne      .loc_0204DF7C            ; 0204DF6C 0200001a
	bl       OsRestoreIrq             ; 0204DF70 e4e4feeb
	mov      r0, #1                   ; 0204DF74 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0204DF78 f880bde8
.loc_0204DF7C:
	add      r1, r1, #0x1000          ; 0204DF7C 011a81e2
	ldrb     r1, [r1, #0x2de]         ; 0204DF80 de12d1e5
	cmp      r1, #1                   ; 0204DF84 010051e3
	beq      .loc_0204DFA0            ; 0204DF88 0400000a
	cmp      r1, #2                   ; 0204DF8C 020051e3
	beq      .loc_0204DFB0            ; 0204DF90 0600000a
	cmp      r1, #3                   ; 0204DF94 030051e3
	beq      .loc_0204DFBC            ; 0204DF98 0700000a
	b        .loc_0204DFC8            ; 0204DF9C 090000ea
.loc_0204DFA0:
	mov      r0, r7                   ; 0204DFA0 0700a0e1
	mov      r1, r6                   ; 0204DFA4 0610a0e1
	bl       Sub_0204E688             ; 0204DFA8 b60100eb
	b        .loc_0204DFD4            ; 0204DFAC 080000ea
.loc_0204DFB0:
	bl       OsRestoreIrq             ; 0204DFB0 d4e4feeb
	mov      r0, #2                   ; 0204DFB4 0200a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0204DFB8 f880bde8
.loc_0204DFBC:
	bl       OsRestoreIrq             ; 0204DFBC d1e4feeb
	mov      r0, #0                   ; 0204DFC0 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0204DFC4 f880bde8
.loc_0204DFC8:
	bl       OsRestoreIrq             ; 0204DFC8 cee4feeb
	mov      r0, #1                   ; 0204DFCC 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0204DFD0 f880bde8
.loc_0204DFD4:
	bl       CacheMpu_020120A0        ; 0204DFD4 3110ffeb
	cmp      r0, #0                   ; 0204DFD8 000050e3
	moveq    r0, #5                   ; 0204DFDC 0500a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 0204DFE0 f880bd08
	ldr      r0, [r5, #4]             ; 0204DFE4 040095e5
	add      r0, r0, #0x1000          ; 0204DFE8 010a80e2
	ldrb     r0, [r0, #0x2df]         ; 0204DFEC df02d0e5
	cmp      r0, #1                   ; 0204DFF0 010050e3
	movne    r5, #7                   ; 0204DFF4 0750a013
	bne      .loc_0204E004            ; 0204DFF8 0100001a
	bl       Sub_0204F4EC             ; 0204DFFC 3a0500eb
	mov      r5, r0                   ; 0204E000 0050a0e1
.loc_0204E004:
	mov      r0, r4                   ; 0204E004 0400a0e1
	bl       OsRestoreIrq             ; 0204E008 bee4feeb
	mov      r0, r5                   ; 0204E00C 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0204E010 f880bde8
	.word    0x02164F34          ; 0204E014

