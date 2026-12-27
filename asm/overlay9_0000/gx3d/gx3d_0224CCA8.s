; gx3d/gx3d_0224CCA8.s  0x0224CCA8-0x02255C08  (gx3d)
; 3D geometry/rendering engine setup and command submission. Categories are heuristic.

	.text


Sub_0224CCA8::
; Leaf function (calls nothing)
; arm at 0x0224CCA8, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0224CCA8 0c009fe5
	ldr      r0, [r0]                 ; 0224CCAC 000090e5
	add      r0, r0, #0x500           ; 0224CCB0 050c80e2
	ldrsh    r0, [r0, #0x3c]          ; 0224CCB4 fc03d0e1
	bx       lr                       ; 0224CCB8 1eff2fe1
	.word    0x02263D90          ; 0224CCBC


Memcpy_0224CCC0::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224CCC0, 0x4C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x40]          ; 0224CCC0 40109fe5
	mov      ip, #0                   ; 0224CCC4 00c0a0e3
	ldr      r0, [r1]                 ; 0224CCC8 000091e5
	mvn      r3, #0                   ; 0224CCCC 0030e0e3
	add      r0, r0, #0x400           ; 0224CCD0 010b80e2
	strh     ip, [r0, #0xc0]          ; 0224CCD4 b0ccc0e1
	ldr      r0, [r1]                 ; 0224CCD8 000091e5
	add      r0, r0, #0x400           ; 0224CCDC 010b80e2
	strh     ip, [r0, #0xc2]          ; 0224CCE0 b2ccc0e1
.loc_0224CCE4:
	add      r0, ip, #1               ; 0224CCE4 01008ce2
	ldr      r2, [r1]                 ; 0224CCE8 002091e5
	lsl      r0, r0, #0x10            ; 0224CCEC 0008a0e1
	add      r2, r2, ip, lsl #2       ; 0224CCF0 0c2182e0
	asr      ip, r0, #0x10            ; 0224CCF4 40c8a0e1
	str      r3, [r2, #0x464]         ; 0224CCF8 643482e5
	cmp      ip, #3                   ; 0224CCFC 03005ce3
	blt      .loc_0224CCE4            ; 0224CD00 f7ffffba
	bx       lr                       ; 0224CD04 1eff2fe1
	.word    0x02263D90          ; 0224CD08


Sub_0224CD0C::
; General logic (not yet identified)
; arm at 0x0224CD0C, 0xA4 bytes
; calls: Memcpy_0224D8D8
; called from 2 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0224CD0C 30402de9
	sub      sp, sp, #0xc             ; 0224CD10 0cd04de2
	mov      r0, #0x20                ; 0224CD14 2000a0e3
	mov      r4, #0                   ; 0224CD18 0040a0e3
	str      r0, [sp]                 ; 0224CD1C 00008de5
	mov      r0, #8                   ; 0224CD20 0800a0e3
	str      r0, [sp, #4]             ; 0224CD24 04008de5
	mov      r0, r4                   ; 0224CD28 0400a0e1
	mov      r1, r4                   ; 0224CD2C 0410a0e1
	mov      r2, r4                   ; 0224CD30 0420a0e1
	mov      r3, #0xa                 ; 0224CD34 0a30a0e3
	str      r4, [sp, #8]             ; 0224CD38 08408de5
	bl       GfxDrawClipped           ; 0224CD3C ecc1f8eb
	ldr      r5, [pc, #0x64]          ; 0224CD40 64509fe5
	mov      r0, r4                   ; 0224CD44 0400a0e1
	ldr      r2, [r5]                 ; 0224CD48 002095e5
	mov      r1, #2                   ; 0224CD4C 0210a0e3
	add      r2, r2, #0x64            ; 0224CD50 642082e2
	add      r2, r2, #0x400           ; 0224CD54 012b82e2
	bl       Memcpy_0224D8D8          ; 0224CD58 de0200eb
	ldr      r1, [r5]                 ; 0224CD5C 001095e5
	add      r0, r1, #0x400           ; 0224CD60 010b81e2
	ldrsh    r0, [r0, #0xc2]          ; 0224CD64 f20cd0e1
	cmp      r0, #0                   ; 0224CD68 000050e3
	beq      .loc_0224CD90            ; 0224CD6C 0700000a
	add      r0, r1, #0x470           ; 0224CD70 470e81e2
	bl       CanvasClear              ; 0224CD74 55f1f8eb
	ldr      r0, [r5]                 ; 0224CD78 000095e5
	add      r0, r0, #0x470           ; 0224CD7C 470e80e2
	bl       GfxResourceFree          ; 0224CD80 24f1f8eb
	ldr      r0, [r5]                 ; 0224CD84 000095e5
	add      r0, r0, #0x400           ; 0224CD88 010b80e2
	strh     r4, [r0, #0xc2]          ; 0224CD8C b24cc0e1
.loc_0224CD90:
	ldr      r0, [pc, #0x14]          ; 0224CD90 14009fe5
	mov      r1, #0                   ; 0224CD94 0010a0e3
	ldr      r0, [r0]                 ; 0224CD98 000090e5
	add      r0, r0, #0x400           ; 0224CD9C 010b80e2
	strh     r1, [r0, #0xc0]          ; 0224CDA0 b01cc0e1
	add      sp, sp, #0xc             ; 0224CDA4 0cd08de2
	pop      {r4, r5, pc}             ; 0224CDA8 3080bde8
	.word    0x02263D90          ; 0224CDAC


Sub_0224CDB0::
; References strings: "Total"
; Uses multiply instructions
; Contains a loop
; arm at 0x0224CDB0, 0x6B4 bytes
; calls: Sub_0224CD0C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0224CDB0 f04f2de9
	sub      sp, sp, #0x94            ; 0224CDB4 94d04de2
	ldr      r4, [pc, #0x688]         ; 0224CDB8 88469fe5
	; ptr 0x022609D4
	ldr      r5, [pc, #0x688]         ; 0224CDBC 88569fe5
	add      r3, sp, #0x18            ; 0224CDC0 18308de2
	mov      r7, #0                   ; 0224CDC4 0070a0e3
	mov      r2, #0xa                 ; 0224CDC8 0a20a0e3
.loc_0224CDCC:
	ldrh     r0, [r5, #2]             ; 0224CDCC b200d5e1
	ldrh     r1, [r5], #4             ; 0224CDD0 b410d5e0
	subs     r2, r2, #1               ; 0224CDD4 012052e2
	strh     r0, [r3, #2]             ; 0224CDD8 b200c3e1
	strh     r1, [r3], #4             ; 0224CDDC b410c3e0
	bne      .loc_0224CDCC            ; 0224CDE0 f9ffff1a
	ldr      r0, [r4]                 ; 0224CDE4 000094e5
	mov      sl, #0                   ; 0224CDE8 00a0a0e3
	add      r0, r0, #0x400           ; 0224CDEC 010b80e2
	ldrsh    r0, [r0, #0xc0]          ; 0224CDF0 f00cd0e1
	mov      r5, sl                   ; 0224CDF4 0a50a0e1
	cmp      r0, #1                   ; 0224CDF8 010050e3
	bne      .loc_0224D134            ; 0224CDFC cc00001a
	mov      r8, #0x37                ; 0224CE00 3780a0e3
	mov      r5, #0x2b                ; 0224CE04 2b50a0e3
	mov      r3, #0x20                ; 0224CE08 2030a0e3
	mov      r2, #8                   ; 0224CE0C 0820a0e3
	mov      r1, #0xa                 ; 0224CE10 0a10a0e3
	mov      r0, r8                   ; 0224CE14 0800a0e1
	strh     sl, [sp, #0x10]          ; 0224CE18 b0a1cde1
	strh     r5, [sp, #0x12]          ; 0224CE1C b251cde1
	strh     r3, [sp, #0x14]          ; 0224CE20 b431cde1
	strh     r2, [sp, #0x16]          ; 0224CE24 b621cde1
	strh     sl, [sp, #0xc]           ; 0224CE28 bca0cde1
	strh     r1, [sp, #0xe]           ; 0224CE2C be10cde1
	bl       ImageLoad                ; 0224CE30 bcecf8eb
	mov      r6, #1                   ; 0224CE34 0160a0e3
	add      r0, sp, #0x10            ; 0224CE38 10008de2
	str      r6, [sp]                 ; 0224CE3C 00608de5
	str      r0, [sp, #4]             ; 0224CE40 04008de5
	add      r3, sp, #0xc             ; 0224CE44 0c308de2
	str      r3, [sp, #8]             ; 0224CE48 08308de5
	mov      r0, sl                   ; 0224CE4C 0a00a0e1
	mov      r1, sl                   ; 0224CE50 0a10a0e1
	mov      r2, r8                   ; 0224CE54 0820a0e1
	mov      r3, sl                   ; 0224CE58 0a30a0e1
	bl       Sub_02087A48             ; 0224CE5C f9eaf8eb
	mov      r0, r8                   ; 0224CE60 0800a0e1
	bl       Sub_020881FC             ; 0224CE64 e4ecf8eb
	sub      r0, r6, #2               ; 0224CE68 020046e2
	str      r0, [sp, #0x4c]          ; 0224CE6C 4c008de5
	mov      r0, #2                   ; 0224CE70 0200a0e3
	str      r0, [sp, #0x50]          ; 0224CE74 50008de5
	strh     r0, [sp, #0x64]          ; 0224CE78 b406cde1
	mov      r0, #7                   ; 0224CE7C 0700a0e3
	str      r0, [sp, #0x54]          ; 0224CE80 54008de5
	mov      r0, #0xf                 ; 0224CE84 0f00a0e3
	str      r0, [sp, #0x58]          ; 0224CE88 58008de5
	mov      r0, #0x81                ; 0224CE8C 8100a0e3
	str      r0, [sp, #0x5c]          ; 0224CE90 5c008de5
	mov      r0, #0x1c                ; 0224CE94 1c00a0e3
	strh     r0, [sp, #0x60]          ; 0224CE98 b006cde1
	mov      r0, #4                   ; 0224CE9C 0400a0e3
	strh     r0, [sp, #0x62]          ; 0224CEA0 b206cde1
	mov      r0, #0xc                 ; 0224CEA4 0c00a0e3
	strh     r0, [sp, #0x66]          ; 0224CEA8 b606cde1
	ldr      r0, [r4]                 ; 0224CEAC 000094e5
	add      r1, sp, #0x40            ; 0224CEB0 40108de2
	add      r0, r0, #0x470           ; 0224CEB4 470e80e2
	str      sl, [sp, #0x40]          ; 0224CEB8 40a08de5
	str      sl, [sp, #0x44]          ; 0224CEBC 44a08de5
	str      sl, [sp, #0x48]          ; 0224CEC0 48a08de5
	strh     sl, [sp, #0x68]          ; 0224CEC4 b8a6cde1
	bl       Thunk_02088E5C           ; 0224CEC8 e3eff8eb
	ldr      r0, [r4]                 ; 0224CECC 000094e5
	mov      r2, #0x61                ; 0224CED0 6120a0e3
	add      r0, r0, #0x400           ; 0224CED4 010b80e2
	strh     r6, [r0, #0xc2]          ; 0224CED8 b26cc0e1
	mov      r0, #0x40                ; 0224CEDC 4000a0e3
	strb     r0, [sp, #0x88]          ; 0224CEE0 8800cde5
	ldr      r0, [r4]                 ; 0224CEE4 000094e5
	strb     sl, [sp, #0x89]          ; 0224CEE8 89a0cde5
	str      r2, [sp, #0x70]          ; 0224CEEC 70208de5
	add      r0, r0, #0x500           ; 0224CEF0 050c80e2
	ldrsh    r0, [r0, #0x38]          ; 0224CEF4 f803d0e1
	rsb      r1, r2, #0x27c           ; 0224CEF8 9f1f62e2
	add      r5, sl, #1               ; 0224CEFC 01508ae2
	cmp      r0, r1                   ; 0224CF00 010050e1
	blt      .loc_0224CF90            ; 0224CF04 210000ba
	rsb      r1, r2, #0x378           ; 0224CF08 de1f62e2
	cmp      r0, r1                   ; 0224CF0C 010050e1
	mov      r1, #0x10                ; 0224CF10 1010a0e3
	add      r2, sp, #0x70            ; 0224CF14 70208de2
	bgt      .loc_0224CF90            ; 0224CF18 1c0000ca
	mov      r0, #0x70                ; 0224CF1C 7000a0e3
	str      r1, [sp, #0x74]          ; 0224CF20 74108de5
	str      r0, [sp, #0x78]          ; 0224CF24 78008de5
	str      r2, [sp]                 ; 0224CF28 00208de5
	mov      r0, r8                   ; 0224CF2C 0800a0e1
	mov      r1, sl                   ; 0224CF30 0a10a0e1
	mov      r3, sl                   ; 0224CF34 0a30a0e1
	mov      r2, #0xb                 ; 0224CF38 0b20a0e3
	bl       ObjCreate                ; 0224CF3C 9adef8eb
	ldr      r1, [r4]                 ; 0224CF40 001094e5
	str      r0, [r1, #0x464]         ; 0224CF44 640481e5
	ldr      r0, [r4]                 ; 0224CF48 000094e5
	add      r0, r0, #0x500           ; 0224CF4C 050c80e2
	ldrsh    r0, [r0, #0x38]          ; 0224CF50 f803d0e1
	bl       Sub_0210CE1C             ; 0224CF54 b0fffaeb
	cmp      r0, #0                   ; 0224CF58 000050e3
	ldr      r0, [r4]                 ; 0224CF5C 000094e5
	beq      .loc_0224CF88            ; 0224CF60 0800000a
	add      r0, r0, #0x500           ; 0224CF64 050c80e2
	ldrsh    r0, [r0, #0x38]          ; 0224CF68 f803d0e1
	bl       Sub_0210CF30             ; 0224CF6C effffaeb
	movs     r1, r0                   ; 0224CF70 0010b0e1
	ldr      r0, [r4]                 ; 0224CF74 000094e5
	bmi      .loc_0224CF80            ; 0224CF78 0000004a
	b        .loc_0224D03C            ; 0224CF7C 2e0000ea
.loc_0224CF80:
	mov      r1, #9                   ; 0224CF80 0910a0e3
	b        .loc_0224D03C            ; 0224CF84 2c0000ea
.loc_0224CF88:
	mov      r1, #0x24                ; 0224CF88 2410a0e3
	b        .loc_0224D03C            ; 0224CF8C 2a0000ea
.loc_0224CF90:
	cmp      r0, #0xe2                ; 0224CF90 e20050e3
	mov      r2, #0x10                ; 0224CF94 1020a0e3
	add      r8, sp, #0x70            ; 0224CF98 70808de2
	mov      r6, #0                   ; 0224CF9C 0060a0e3
	blt      .loc_0224CFE8            ; 0224CFA0 100000ba
	ldr      r1, [pc, #0x4a4]         ; 0224CFA4 a4149fe5
	cmp      r0, r1                   ; 0224CFA8 010050e1
	bgt      .loc_0224CFE8            ; 0224CFAC 0d0000ca
	mov      sb, #0x60                ; 0224CFB0 6090a0e3
	str      r2, [sp, #0x74]          ; 0224CFB4 74208de5
	str      sb, [sp, #0x78]          ; 0224CFB8 78908de5
	ldr      r0, [pc, #0x490]         ; 0224CFBC 90049fe5
	mov      r1, r6                   ; 0224CFC0 0610a0e1
	mov      r3, r6                   ; 0224CFC4 0630a0e1
	mov      r2, #5                   ; 0224CFC8 0520a0e3
	str      r8, [sp]                 ; 0224CFCC 00808de5
	bl       ObjCreate                ; 0224CFD0 75def8eb
	ldr      r2, [r4]                 ; 0224CFD4 002094e5
	mov      r1, r6                   ; 0224CFD8 0610a0e1
	str      r0, [r2, #0x464]         ; 0224CFDC 640482e5
	ldr      r0, [r4]                 ; 0224CFE0 000094e5
	b        .loc_0224D03C            ; 0224CFE4 140000ea
.loc_0224CFE8:
	cmp      r0, #0                   ; 0224CFE8 000050e3
	blt      .loc_0224D044            ; 0224CFEC 140000ba
	cmp      r0, #0x17                ; 0224CFF0 170050e3
	bgt      .loc_0224D044            ; 0224CFF4 120000ca
	mov      r6, #0x60                ; 0224CFF8 6060a0e3
	mov      r1, #0                   ; 0224CFFC 0010a0e3
	str      r2, [sp, #0x74]          ; 0224D000 74208de5
	str      r6, [sp, #0x78]          ; 0224D004 78608de5
	ldr      r0, [pc, #0x448]         ; 0224D008 48049fe5
	mov      r3, r1                   ; 0224D00C 0130a0e1
	mov      r2, #5                   ; 0224D010 0520a0e3
	str      r8, [sp]                 ; 0224D014 00808de5
	bl       ObjCreate                ; 0224D018 63def8eb
	ldr      r1, [r4]                 ; 0224D01C 001094e5
	str      r0, [r1, #0x464]         ; 0224D020 640481e5
	ldr      r0, [r4]                 ; 0224D024 000094e5
	add      r0, r0, #0x500           ; 0224D028 050c80e2
	ldrsh    r0, [r0, #0x38]          ; 0224D02C f803d0e1
	bl       ItemGetRecord            ; 0224D030 2b7ef9eb
	ldr      r0, [r4]                 ; 0224D034 000094e5
	mov      r1, #0xb                 ; 0224D038 0b10a0e3
.loc_0224D03C:
	ldr      r0, [r0, #0x464]         ; 0224D03C 640490e5
	b        .loc_0224D090            ; 0224D040 120000ea
.loc_0224D044:
	mov      r6, #0x60                ; 0224D044 6060a0e3
	mov      r1, #0                   ; 0224D048 0010a0e3
	str      r2, [sp, #0x74]          ; 0224D04C 74208de5
	str      r6, [sp, #0x78]          ; 0224D050 78608de5
	ldr      r0, [pc, #0x3fc]         ; 0224D054 fc039fe5
	mov      r3, r1                   ; 0224D058 0130a0e1
	mov      r2, #5                   ; 0224D05C 0520a0e3
	str      r8, [sp]                 ; 0224D060 00808de5
	bl       ObjCreate                ; 0224D064 50def8eb
	ldr      r1, [r4]                 ; 0224D068 001094e5
	str      r0, [r1, #0x464]         ; 0224D06C 640481e5
	ldr      r0, [r4]                 ; 0224D070 000094e5
	add      r0, r0, #0x500           ; 0224D074 050c80e2
	ldrsh    r0, [r0, #0x38]          ; 0224D078 f803d0e1
	bl       ItemGetRecord            ; 0224D07C 187ef9eb
	ldr      r0, [r0, #0xc]           ; 0224D080 0c0090e5
	ldr      r2, [r4]                 ; 0224D084 002094e5
	ldrh     r1, [r0]                 ; 0224D088 b010d0e1
	ldr      r0, [r2, #0x464]         ; 0224D08C 640492e5
.loc_0224D090:
	bl       ObjSetAnim               ; 0224D090 9adff8eb
	ldr      r8, [pc, #0x3c0]         ; 0224D094 c0839fe5
	mov      fp, #0x38                ; 0224D098 38b0a0e3
	mov      sl, #0x78                ; 0224D09C 78a0a0e3
	mov      r6, #6                   ; 0224D0A0 0660a0e3
	add      sb, sp, #0x70            ; 0224D0A4 70908de2
	str      fp, [sp, #0x74]          ; 0224D0A8 74b08de5
	str      sl, [sp, #0x78]          ; 0224D0AC 78a08de5
	mov      r0, r8                   ; 0224D0B0 0800a0e1
	mov      r1, r7                   ; 0224D0B4 0710a0e1
	mov      r2, r6                   ; 0224D0B8 0620a0e1
	mov      r3, r7                   ; 0224D0BC 0730a0e1
	str      sb, [sp]                 ; 0224D0C0 00908de5
	bl       ObjCreate                ; 0224D0C4 38def8eb
	ldr      r2, [r4]                 ; 0224D0C8 002094e5
	mov      r1, #0x60                ; 0224D0CC 6010a0e3
	str      r0, [r2, #0x468]         ; 0224D0D0 680482e5
	str      r1, [sp, #0x74]          ; 0224D0D4 74108de5
	str      sl, [sp, #0x78]          ; 0224D0D8 78a08de5
	mov      r0, r8                   ; 0224D0DC 0800a0e1
	mov      r1, r7                   ; 0224D0E0 0710a0e1
	mov      r2, r6                   ; 0224D0E4 0620a0e1
	mov      r3, r7                   ; 0224D0E8 0730a0e1
	str      sb, [sp]                 ; 0224D0EC 00908de5
	bl       ObjCreate                ; 0224D0F0 2ddef8eb
	ldr      r2, [r4]                 ; 0224D0F4 002094e5
	mov      r1, #2                   ; 0224D0F8 0210a0e3
	str      r0, [r2, #0x46c]         ; 0224D0FC 6c0482e5
	ldr      r0, [r4]                 ; 0224D100 000094e5
	ldr      r0, [r0, #0x468]         ; 0224D104 680490e5
	bl       ObjSetAnim               ; 0224D108 7cdff8eb
	ldr      r0, [r4]                 ; 0224D10C 000094e5
	mov      r1, #3                   ; 0224D110 0310a0e3
	ldr      r0, [r0, #0x46c]         ; 0224D114 6c0490e5
	bl       ObjSetAnim               ; 0224D118 78dff8eb
	ldr      r0, [r4]                 ; 0224D11C 000094e5
	add      r0, r0, #0x400           ; 0224D120 010b80e2
	ldrsh    r1, [r0, #0xc0]          ; 0224D124 f01cd0e1
	add      r1, r1, #1               ; 0224D128 011081e2
	strh     r1, [r0, #0xc0]          ; 0224D12C b01cc0e1
	b        .loc_0224D304            ; 0224D130 730000ea
.loc_0224D134:
	cmp      r0, #2                   ; 0224D134 020050e3
	bne      .loc_0224D2F8            ; 0224D138 6e00001a
	add      fp, sp, #0x18            ; 0224D13C 18b08de2
	mov      r1, sl                   ; 0224D140 0a10a0e1
	mov      r0, fp                   ; 0224D144 0b00a0e1
	mov      sb, sl                   ; 0224D148 0a90a0e1
	mov      r8, sl                   ; 0224D14C 0a80a0e1
	mov      r7, sl                   ; 0224D150 0a70a0e1
	mov      r6, sl                   ; 0224D154 0a60a0e1
	bl       Sub_020CA4BC             ; 0224D158 d7f4f9eb
	mov      r0, fp                   ; 0224D15C 0b00a0e1
	mov      r1, #1                   ; 0224D160 0110a0e3
	bl       Sub_020CA4BC             ; 0224D164 d4f4f9eb
	cmp      r0, #2                   ; 0224D168 020050e3
	addeq    r0, sl, #1               ; 0224D16C 01008a02
	lsleq    r0, r0, #0x10            ; 0224D170 0008a001
	asreq    r6, r0, #0x10            ; 0224D174 4068a001
	moveq    r7, r6                   ; 0224D178 0670a001
	beq      .loc_0224D1C4            ; 0224D17C 1000000a
	cmp      r0, #3                   ; 0224D180 030050e3
	addeq    r0, sl, #1               ; 0224D184 01008a02
	lsleq    r0, r0, #0x10            ; 0224D188 0008a001
	asreq    r6, r0, #0x10            ; 0224D18C 4068a001
	moveq    r8, r6                   ; 0224D190 0680a001
	beq      .loc_0224D1C4            ; 0224D194 0a00000a
	cmp      r0, #0                   ; 0224D198 000050e3
	addeq    r5, sl, #1               ; 0224D19C 01508a02
	lsleq    r0, r5, #0x10            ; 0224D1A0 0508a001
	asreq    r6, r0, #0x10            ; 0224D1A4 4068a001
	moveq    sb, r6                   ; 0224D1A8 0690a001
	beq      .loc_0224D1C4            ; 0224D1AC 0400000a
	cmp      r0, #1                   ; 0224D1B0 010050e3
	addeq    r5, sl, #1               ; 0224D1B4 01508a02
	lsleq    r0, r5, #0x10            ; 0224D1B8 0508a001
	asreq    r6, r0, #0x10            ; 0224D1BC 4068a001
	moveq    sl, r6                   ; 0224D1C0 06a0a001
.loc_0224D1C4:
	cmp      r6, #0                   ; 0224D1C4 000056e3
	bne      .loc_0224D228            ; 0224D1C8 1600001a
	bl       Thunk_0207A3E0           ; 0224D1CC 83b4f8eb
	tst      r0, #0x20                ; 0224D1D0 200010e3
	addne    r0, sb, #1               ; 0224D1D4 01008912
	lslne    r0, r0, #0x10            ; 0224D1D8 0008a011
	asrne    sb, r0, #0x10            ; 0224D1DC 4098a011
	bne      .loc_0224D228            ; 0224D1E0 1000001a
	bl       Thunk_0207A3E0           ; 0224D1E4 7db4f8eb
	tst      r0, #0x10                ; 0224D1E8 100010e3
	addne    r0, sl, #1               ; 0224D1EC 01008a12
	lslne    r0, r0, #0x10            ; 0224D1F0 0008a011
	asrne    sl, r0, #0x10            ; 0224D1F4 40a8a011
	bne      .loc_0224D228            ; 0224D1F8 0a00001a
	bl       PadGetPressed            ; 0224D1FC 6fb4f8eb
	tst      r0, #1                   ; 0224D200 010010e3
	addne    r0, r8, #1               ; 0224D204 01008812
	lslne    r0, r0, #0x10            ; 0224D208 0008a011
	asrne    r8, r0, #0x10            ; 0224D20C 4088a011
	bne      .loc_0224D228            ; 0224D210 0400001a
	bl       PadGetPressed            ; 0224D214 69b4f8eb
	tst      r0, #2                   ; 0224D218 020010e3
	addne    r0, r7, #1               ; 0224D21C 01008712
	lslne    r0, r0, #0x10            ; 0224D220 0008a011
	asrne    r7, r0, #0x10            ; 0224D224 4078a011
.loc_0224D228:
	cmp      r7, #0                   ; 0224D228 000057e3
	beq      .loc_0224D260            ; 0224D22C 0b00000a
	ldr      r0, [r4]                 ; 0224D230 000094e5
	mvn      r1, #1                   ; 0224D234 0110e0e3
	add      r0, r0, #0x500           ; 0224D238 050c80e2
	strh     r1, [r0, #0x3c]          ; 0224D23C bc13c0e1
	ldr      r1, [r4]                 ; 0224D240 001094e5
	mov      r0, #2                   ; 0224D244 0200a0e3
.loc_0224D248:
	add      r1, r1, #0x400           ; 0224D248 011b81e2
	ldrsh    r2, [r1, #0xc0]          ; 0224D24C f02cd1e1
	add      r2, r2, #1               ; 0224D250 012082e2
	strh     r2, [r1, #0xc0]          ; 0224D254 b02cc1e1
	bl       SoundEffectPlay          ; 0224D258 ddfbf8eb
	b        .loc_0224D304            ; 0224D25C 280000ea
.loc_0224D260:
	cmp      r8, #0                   ; 0224D260 000058e3
	beq      .loc_0224D284            ; 0224D264 0600000a
	ldr      r1, [r4]                 ; 0224D268 001094e5
	mov      r0, #1                   ; 0224D26C 0100a0e3
	add      r1, r1, #0x500           ; 0224D270 051c81e2
	ldrsh    r2, [r1, #0x3a]          ; 0224D274 fa23d1e1
	strh     r2, [r1, #0x3c]          ; 0224D278 bc23c1e1
	ldr      r1, [r4]                 ; 0224D27C 001094e5
	b        .loc_0224D248            ; 0224D280 f0ffffea
.loc_0224D284:
	cmp      sb, #0                   ; 0224D284 000059e3
	beq      .loc_0224D2BC            ; 0224D288 0b00000a
	ldr      r0, [r4]                 ; 0224D28C 000094e5
	add      r0, r0, #0x500           ; 0224D290 050c80e2
	ldrsh    r1, [r0, #0x3a]          ; 0224D294 fa13d0e1
	sub      r1, r1, #1               ; 0224D298 011041e2
	strh     r1, [r0, #0x3a]          ; 0224D29C ba13c0e1
	ldr      r0, [r4]                 ; 0224D2A0 000094e5
	add      r0, r0, #0x500           ; 0224D2A4 050c80e2
	ldrsh    r2, [r0, #0x34]          ; 0224D2A8 f423d0e1
	ldrsh    r1, [r0, #0x3a]          ; 0224D2AC fa13d0e1
	cmp      r1, r2                   ; 0224D2B0 020051e1
	strhlt   r2, [r0, #0x3a]          ; 0224D2B4 ba23c0b1
	b        .loc_0224D2F0            ; 0224D2B8 0c0000ea
.loc_0224D2BC:
	cmp      sl, #0                   ; 0224D2BC 00005ae3
	beq      .loc_0224D304            ; 0224D2C0 0f00000a
	ldr      r0, [r4]                 ; 0224D2C4 000094e5
	add      r0, r0, #0x500           ; 0224D2C8 050c80e2
	ldrsh    r1, [r0, #0x3a]          ; 0224D2CC fa13d0e1
	add      r1, r1, #1               ; 0224D2D0 011081e2
	strh     r1, [r0, #0x3a]          ; 0224D2D4 ba13c0e1
	ldr      r0, [r4]                 ; 0224D2D8 000094e5
	add      r0, r0, #0x500           ; 0224D2DC 050c80e2
	ldrsh    r2, [r0, #0x36]          ; 0224D2E0 f623d0e1
	ldrsh    r1, [r0, #0x3a]          ; 0224D2E4 fa13d0e1
	cmp      r1, r2                   ; 0224D2E8 020051e1
	strhgt   r2, [r0, #0x3a]          ; 0224D2EC ba23c0c1
.loc_0224D2F0:
	add      r5, r5, #1               ; 0224D2F0 015085e2
	b        .loc_0224D304            ; 0224D2F4 020000ea
.loc_0224D2F8:
	cmp      r0, #3                   ; 0224D2F8 030050e3
	bne      .loc_0224D304            ; 0224D2FC 0000001a
	bl       Sub_0224CD0C             ; 0224D300 81feffeb
.loc_0224D304:
	ldr      r4, [pc, #0x13c]         ; 0224D304 3c419fe5
	cmp      r5, #0                   ; 0224D308 000055e3
	mov      r7, #0x10                ; 0224D30C 1070a0e3
	mov      r6, #0                   ; 0224D310 0060a0e3
	addeq    sp, sp, #0x94            ; 0224D314 94d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224D318 f08fbd08
	ldr      r0, [r4]                 ; 0224D31C 000094e5
	add      r0, r0, #0x470           ; 0224D320 470e80e2
	bl       CanvasClear              ; 0224D324 e9eff8eb
	ldr      sb, [r4]                 ; 0224D328 009094e5
	mvn      r8, #0                   ; 0224D32C 0080e0e3
	add      r0, sb, #0xc4            ; 0224D330 c40089e2
	add      r5, r0, #0x400           ; 0224D334 015b80e2
	str      r8, [sp]                 ; 0224D338 00808de5
	mov      r1, r7                   ; 0224D33C 0710a0e1
	mov      r2, r6                   ; 0224D340 0620a0e1
	mov      r3, r6                   ; 0224D344 0630a0e1
	add      r0, sb, #0x470           ; 0224D348 470e89e2
	str      r5, [sp, #4]             ; 0224D34C 04508de5
	bl       CanvasDrawText           ; 0224D350 c9eff8eb
	add      r0, sb, #0x470           ; 0224D354 470e89e2
	bl       CanvasUpload             ; 0224D358 d1eff8eb
	ldr      r5, [r4]                 ; 0224D35C 005094e5
	; string "Total"
	ldr      r0, [pc, #0xf8]          ; 0224D360 f8009fe5
	str      r8, [sp]                 ; 0224D364 00808de5
	str      r0, [sp, #4]             ; 0224D368 04008de5
	mov      r1, #0x70                ; 0224D36C 7010a0e3
	add      r0, r5, #0x470           ; 0224D370 470e85e2
	mov      r2, r7                   ; 0224D374 0720a0e1
	mov      r3, r6                   ; 0224D378 0630a0e1
	bl       CanvasDrawText           ; 0224D37C beeff8eb
	add      r0, r5, #0x470           ; 0224D380 470e85e2
	bl       CanvasUpload             ; 0224D384 c6eff8eb
	ldr      sb, [r4]                 ; 0224D388 009094e5
	add      r0, sb, #0x500           ; 0224D38C 050c89e2
	ldrsh    r0, [r0, #0x38]          ; 0224D390 f803d0e1
	bl       ItemGetRecord            ; 0224D394 527df9eb
	add      r1, sb, #0x500           ; 0224D398 051c89e2
	ldrsh    r1, [r1, #0x3e]          ; 0224D39C fe13d1e1
	ldr      r0, [r0, #8]             ; 0224D3A0 080090e5
	bl       DivmodU32                ; 0224D3A4 725bf7eb
	mov      r5, r0                   ; 0224D3A8 0050a0e1
	add      r0, sb, #0x500           ; 0224D3AC 050c89e2
	add      r1, sb, #0xfc            ; 0224D3B0 fc1089e2
	ldrsh    r0, [r0, #0x3a]          ; 0224D3B4 fa03d0e1
	add      r1, r1, #0x400           ; 0224D3B8 011b81e2
	mov      r2, #1                   ; 0224D3BC 0120a0e3
	bl       Sub_02093534             ; 0224D3C0 5b18f9eb
	ldr      r1, [r4]                 ; 0224D3C4 001094e5
	add      r0, r1, #0x500           ; 0224D3C8 050c81e2
	ldrsh    r2, [r0, #0x3a]          ; 0224D3CC fa23d0e1
	add      r0, r1, #0x10c           ; 0224D3D0 430f81e2
	add      r1, r0, #0x400           ; 0224D3D4 011b80e2
	mul      r0, r2, r5               ; 0224D3D8 920500e0
	bl       Sub_02093420             ; 0224D3DC 0f18f9eb
	ldr      r5, [r4]                 ; 0224D3E0 005094e5
	mov      r1, #0x30                ; 0224D3E4 3010a0e3
	add      r0, r5, #0xfc            ; 0224D3E8 fc0085e2
	str      r8, [sp]                 ; 0224D3EC 00808de5
	add      r0, r0, #0x400           ; 0224D3F0 010b80e2
	str      r0, [sp, #4]             ; 0224D3F4 04008de5
	add      r0, r5, #0x470           ; 0224D3F8 470e85e2
	mov      r2, r7                   ; 0224D3FC 0720a0e1
	mov      r3, r6                   ; 0224D400 0630a0e1
	bl       CanvasDrawText           ; 0224D404 9ceff8eb
	add      r0, r5, #0x470           ; 0224D408 470e85e2
	bl       CanvasUpload             ; 0224D40C a4eff8eb
	ldr      r4, [r4]                 ; 0224D410 004094e5
	mov      r2, r7                   ; 0224D414 0720a0e1
	add      r0, r4, #0x10c           ; 0224D418 430f84e2
	str      r8, [sp]                 ; 0224D41C 00808de5
	add      r0, r0, #0x400           ; 0224D420 010b80e2
	str      r0, [sp, #4]             ; 0224D424 04008de5
	mov      r3, r6                   ; 0224D428 0630a0e1
	add      r0, r4, #0x470           ; 0224D42C 470e84e2
	mov      r1, #0x90                ; 0224D430 9010a0e3
	bl       CanvasDrawText           ; 0224D434 90eff8eb
	add      r0, r4, #0x470           ; 0224D438 470e84e2
	bl       CanvasUpload             ; 0224D43C 98eff8eb
	add      sp, sp, #0x94            ; 0224D440 94d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224D444 f08fbde8
	.word    0x02263D90          ; 0224D448
	.word    0x022609D4          ; 0224D44C
	.word    0x0000011D          ; 0224D450
	.word    0x00000B4B          ; 0224D454
	.word    0x00000B4A          ; 0224D458
	.word    0x00000B43          ; 0224D45C
	; ptr to string "Total"
	.word    0x022611A8          ; 0224D460


Sub_0224D464::
; Leaf function (calls nothing)
; arm at 0x0224D464, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x14]          ; 0224D464 14109fe5
	mov      r2, #1                   ; 0224D468 0120a0e3
	ldr      r3, [r1]                 ; 0224D46C 003091e5
	strh     r0, [r3, #6]             ; 0224D470 b600c3e1
	ldr      r0, [r1]                 ; 0224D474 000091e5
	strh     r2, [r0, #4]             ; 0224D478 b420c0e1
	bx       lr                       ; 0224D47C 1eff2fe1
	.word    0x02263D90          ; 0224D480


Sub_0224D484::
; Leaf function (calls nothing)
; arm at 0x0224D484, 0x44 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x34]          ; 0224D484 34209fe5
	mov      r0, #0                   ; 0224D488 0000a0e3
	ldr      r3, [r2]                 ; 0224D48C 003092e5
	; func pointer
	ldr      ip, [pc, #0x2c]          ; 0224D490 2cc09fe5
	strh     r0, [r3, #4]             ; 0224D494 b400c3e1
	ldr      r3, [r2]                 ; 0224D498 003092e5
	mov      r1, r0                   ; 0224D49C 0010a0e1
	str      r0, [r3, #8]             ; 0224D4A0 080083e5
	ldr      r3, [r2]                 ; 0224D4A4 003092e5
	str      r0, [r3, #0xc]           ; 0224D4A8 0c0083e5
	ldr      r3, [r2]                 ; 0224D4AC 003092e5
	strh     r0, [r3, #6]             ; 0224D4B0 b600c3e1
	ldr      r2, [r2]                 ; 0224D4B4 002092e5
	add      r2, r2, #0x10            ; 0224D4B8 102082e2
	bx       ip                       ; 0224D4BC 1cff2fe1
	.word    0x02263D90          ; 0224D4C0
	; func pointer -> Memset_0224D858
	.word    0x0224D858          ; 0224D4C4


Sub_0224D4C8::
; Contains a loop
; arm at 0x0224D4C8, 0x4C bytes
; calls: Sub_0224D918
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224D4C8 38402de9
	ldr      r4, [pc, #0x3c]          ; 0224D4CC 3c409fe5
	ldr      r0, [r4]                 ; 0224D4D0 000094e5
	add      r0, r0, #0x10            ; 0224D4D4 100080e2
	bl       Sub_0224D918             ; 0224D4D8 0e0100eb
	mov      r5, #0                   ; 0224D4DC 0050a0e3
.loc_0224D4E0:
	ldr      r0, [r4]                 ; 0224D4E0 000094e5
	add      r0, r0, r5, lsl #2       ; 0224D4E4 050180e0
	ldr      r0, [r0, #8]             ; 0224D4E8 080090e5
	cmp      r0, #0                   ; 0224D4EC 000050e3
	beq      .loc_0224D4F8            ; 0224D4F0 0000000a
	bl       PaletteAnimStop          ; 0224D4F4 b1f6f8eb
.loc_0224D4F8:
	add      r0, r5, #1               ; 0224D4F8 010085e2
	lsl      r0, r0, #0x10            ; 0224D4FC 0008a0e1
	asr      r5, r0, #0x10            ; 0224D500 4058a0e1
	cmp      r5, #2                   ; 0224D504 020055e3
	blt      .loc_0224D4E0            ; 0224D508 f4ffffba
	pop      {r3, r4, r5, pc}         ; 0224D50C 3880bde8
	.word    0x02263D90          ; 0224D510


Sub_0224D514::
; General logic (not yet identified)
; arm at 0x0224D514, 0x164 bytes
; calls: Sub_0224D880
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 0224D514 f0432de9
	sub      sp, sp, #0x3c            ; 0224D518 3cd04de2
	; ptr 0x022609FC
	ldr      r0, [pc, #0x14c]         ; 0224D51C 4c019fe5
	ldr      r7, [pc, #0x14c]         ; 0224D520 4c719fe5
	add      r6, sp, #0xc             ; 0224D524 0c608de2
	ldm      r0, {r0, r1, r2}         ; 0224D528 070090e8
	stm      r6, {r0, r1, r2}         ; 0224D52C 070086e8
	ldr      r0, [r7]                 ; 0224D530 000097e5
	ldrsh    r0, [r0, #4]             ; 0224D534 f400d0e1
	cmp      r0, #1                   ; 0224D538 010050e3
	bne      .loc_0224D600            ; 0224D53C 2f00001a
	mov      r5, #0x36                ; 0224D540 3650a0e3
	mov      r0, r5                   ; 0224D544 0500a0e1
	bl       ImageLoad                ; 0224D548 f6eaf8eb
	mov      r4, #0                   ; 0224D54C 0040a0e3
	mov      r0, #9                   ; 0224D550 0900a0e3
	stm      sp, {r0, r4}             ; 0224D554 11008de8
	mov      sb, #3                   ; 0224D558 0390a0e3
	mov      r0, r4                   ; 0224D55C 0400a0e1
	mov      r1, sb                   ; 0224D560 0910a0e1
	mov      r2, r5                   ; 0224D564 0520a0e1
	mov      r3, r4                   ; 0224D568 0430a0e1
	str      r4, [sp, #8]             ; 0224D56C 08408de5
	bl       Sub_02087A48             ; 0224D570 34e9f8eb
	mov      r0, #0xf                 ; 0224D574 0f00a0e3
	stm      sp, {r0, r4}             ; 0224D578 11008de8
	mov      r8, #1                   ; 0224D57C 0180a0e3
	mov      r0, r8                   ; 0224D580 0800a0e1
	mov      r1, sb                   ; 0224D584 0910a0e1
	mov      r2, r5                   ; 0224D588 0520a0e1
	mov      r3, r4                   ; 0224D58C 0430a0e1
	str      r4, [sp, #8]             ; 0224D590 08408de5
	bl       Sub_02087A48             ; 0224D594 2be9f8eb
	mov      r0, r5                   ; 0224D598 0500a0e1
	bl       Sub_020881FC             ; 0224D59C 16ebf8eb
	mov      r0, #0x61                ; 0224D5A0 6100a0e3
	str      r0, [sp, #0x18]          ; 0224D5A4 18008de5
	mov      r0, #0x32                ; 0224D5A8 3200a0e3
	strb     r0, [sp, #0x30]          ; 0224D5AC 3000cde5
	mov      r0, #4                   ; 0224D5B0 0400a0e3
	str      r0, [sp, #0x20]          ; 0224D5B4 20008de5
	ldr      r1, [r7]                 ; 0224D5B8 001097e5
	strb     sb, [sp, #0x31]          ; 0224D5BC 3190cde5
	str      r4, [sp, #0x1c]          ; 0224D5C0 1c408de5
	add      r0, sp, #0x18            ; 0224D5C4 18008de2
	str      r4, [sp]                 ; 0224D5C8 00408de5
	str      r0, [sp, #4]             ; 0224D5CC 04008de5
	add      r0, r1, #0x10            ; 0224D5D0 100081e2
	ldrsh    r1, [r1, #6]             ; 0224D5D4 f610d1e1
	mov      r2, r8                   ; 0224D5D8 0820a0e1
	mov      r3, #0xe                 ; 0224D5DC 0e30a0e3
	ldr      r1, [r6, r1, lsl #2]     ; 0224D5E0 011196e7
	bl       Sub_0224D880             ; 0224D5E4 a50000eb
	ldr      r1, [r7]                 ; 0224D5E8 001097e5
	add      sp, sp, #0x3c            ; 0224D5EC 3cd08de2
	ldrsh    r0, [r1, #4]             ; 0224D5F0 f400d1e1
	add      r0, r0, #1               ; 0224D5F4 010080e2
	strh     r0, [r1, #4]             ; 0224D5F8 b400c1e1
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0224D5FC f083bde8
.loc_0224D600:
	cmp      r0, #2                   ; 0224D600 020050e3
	addne    sp, sp, #0x3c            ; 0224D604 3cd08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 0224D608 f083bd18
	mov      r6, #0x8000              ; 0224D60C 0269a0e3
	mov      r5, #0xc                 ; 0224D610 0c50a0e3
	mov      r4, #1                   ; 0224D614 0140a0e3
	mov      r2, r5                   ; 0224D618 0520a0e1
	mov      r3, r4                   ; 0224D61C 0430a0e1
	str      r6, [sp]                 ; 0224D620 00608de5
	mov      r0, #4                   ; 0224D624 0400a0e3
	mov      r1, #0x94                ; 0224D628 9410a0e3
	bl       Sub_0208AC90             ; 0224D62C 97f5f8eb
	ldr      r1, [r7]                 ; 0224D630 001097e5
	mov      r2, r5                   ; 0224D634 0520a0e1
	str      r0, [r1, #8]             ; 0224D638 080081e5
	mov      r3, r4                   ; 0224D63C 0430a0e1
	str      r6, [sp]                 ; 0224D640 00608de5
	mov      r0, #6                   ; 0224D644 0600a0e3
	mov      r1, #0xf4                ; 0224D648 f410a0e3
	bl       Sub_0208AC90             ; 0224D64C 8ff5f8eb
	ldr      r1, [r7]                 ; 0224D650 001097e5
	str      r0, [r1, #0xc]           ; 0224D654 0c0081e5
	ldr      r1, [r7]                 ; 0224D658 001097e5
	ldrsh    r0, [r1, #4]             ; 0224D65C f400d1e1
	add      r0, r0, #1               ; 0224D660 010080e2
	strh     r0, [r1, #4]             ; 0224D664 b400c1e1
	add      sp, sp, #0x3c            ; 0224D668 3cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0224D66C f083bde8
	.word    0x022609FC          ; 0224D670
	.word    0x02263D90          ; 0224D674


Sub_0224D678::
; General logic (not yet identified)
; arm at 0x0224D678, 0x15C bytes
; calls: Sub_0224D484, Sub_02252D78, Sub_0224E998, Sub_0224E58C, Memcpy_0224DC60, Memcpy_0224CCC0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 0224D678 f8472de9
	sub      sp, sp, #4               ; 0224D67C 04d04de2
	ldr      r0, [pc, #0x140]         ; 0224D680 40019fe5
	mov      r1, #0x580               ; 0224D684 161da0e3
	ldr      r0, [r0]                 ; 0224D688 000090e5
	mov      r2, #4                   ; 0224D68C 0420a0e3
	bl       HeapAlloc                ; 0224D690 0d6cf7eb
	movs     r6, r0                   ; 0224D694 0060b0e1
	beq      .loc_0224D6A0            ; 0224D698 0000000a
	bl       AllocCountInc            ; 0224D69C 9db2f8eb
.loc_0224D6A0:
	ldr      r5, [pc, #0x124]         ; 0224D6A0 24519fe5
	mov      r4, #0                   ; 0224D6A4 0040a0e3
	mov      r0, r6                   ; 0224D6A8 0600a0e1
	mov      r1, r4                   ; 0224D6AC 0410a0e1
	mov      r2, #0x580               ; 0224D6B0 162da0e3
	str      r6, [r5]                 ; 0224D6B4 006085e5
	bl       MiCpuFill8               ; 0224D6B8 32eaf6eb
	ldr      sl, [pc, #0x10c]         ; 0224D6BC 0ca19fe5
	mov      sb, #0x40                ; 0224D6C0 4090a0e3
	mov      r0, sl                   ; 0224D6C4 0a00a0e1
	mov      r1, r4                   ; 0224D6C8 0410a0e1
	mov      r2, sb                   ; 0224D6CC 0920a0e1
	bl       MiCpuFill8               ; 0224D6D0 2ceaf6eb
	mov      r0, r4                   ; 0224D6D4 0400a0e1
	mov      r1, r4                   ; 0224D6D8 0410a0e1
	str      sb, [sp]                 ; 0224D6DC 00908de5
	mov      r2, r4                   ; 0224D6E0 0420a0e1
	mov      r3, sl                   ; 0224D6E4 0a30a0e1
	bl       Sub_0207B55C             ; 0224D6E8 9bb7f8eb
	str      sb, [sp]                 ; 0224D6EC 00908de5
	mov      r0, r4                   ; 0224D6F0 0400a0e1
	mov      r8, #1                   ; 0224D6F4 0180a0e3
	mov      r1, r8                   ; 0224D6F8 0810a0e1
	mov      r2, r4                   ; 0224D6FC 0420a0e1
	mov      r3, sl                   ; 0224D700 0a30a0e1
	bl       Sub_0207B55C             ; 0224D704 94b7f8eb
	str      sb, [sp]                 ; 0224D708 00908de5
	mov      r0, r4                   ; 0224D70C 0400a0e1
	mov      r7, #2                   ; 0224D710 0270a0e3
	mov      r1, r7                   ; 0224D714 0710a0e1
	mov      r2, r4                   ; 0224D718 0420a0e1
	mov      r3, sl                   ; 0224D71C 0a30a0e1
	bl       Sub_0207B55C             ; 0224D720 8db7f8eb
	str      sb, [sp]                 ; 0224D724 00908de5
	mov      r0, r4                   ; 0224D728 0400a0e1
	mov      r6, #3                   ; 0224D72C 0360a0e3
	mov      r1, r6                   ; 0224D730 0610a0e1
	mov      r2, r4                   ; 0224D734 0420a0e1
	mov      r3, sl                   ; 0224D738 0a30a0e1
	bl       Sub_0207B55C             ; 0224D73C 86b7f8eb
	str      sb, [sp]                 ; 0224D740 00908de5
	mov      r0, r8                   ; 0224D744 0800a0e1
	mov      r1, r4                   ; 0224D748 0410a0e1
	mov      r2, r4                   ; 0224D74C 0420a0e1
	mov      r3, sl                   ; 0224D750 0a30a0e1
	bl       Sub_0207B55C             ; 0224D754 80b7f8eb
	str      sb, [sp]                 ; 0224D758 00908de5
	mov      r0, r8                   ; 0224D75C 0800a0e1
	mov      r1, r8                   ; 0224D760 0810a0e1
	mov      r2, r4                   ; 0224D764 0420a0e1
	mov      r3, sl                   ; 0224D768 0a30a0e1
	bl       Sub_0207B55C             ; 0224D76C 7ab7f8eb
	mov      r1, r7                   ; 0224D770 0710a0e1
	str      sb, [sp]                 ; 0224D774 00908de5
	mov      r0, r8                   ; 0224D778 0800a0e1
	mov      r2, r4                   ; 0224D77C 0420a0e1
	mov      r3, sl                   ; 0224D780 0a30a0e1
	bl       Sub_0207B55C             ; 0224D784 74b7f8eb
	str      sb, [sp]                 ; 0224D788 00908de5
	mov      r0, r8                   ; 0224D78C 0800a0e1
	mov      r1, r6                   ; 0224D790 0610a0e1
	mov      r3, sl                   ; 0224D794 0a30a0e1
	mov      r2, r4                   ; 0224D798 0420a0e1
	bl       Sub_0207B55C             ; 0224D79C 6eb7f8eb
	bl       Sub_0224D484             ; 0224D7A0 37ffffeb
	bl       Sub_02252D78             ; 0224D7A4 731500eb
	bl       Sub_0224E998             ; 0224D7A8 7a0400eb
	bl       Sub_0224E58C             ; 0224D7AC 760300eb
	bl       Memcpy_0224DC60          ; 0224D7B0 2a0100eb
	bl       Memcpy_0224CCC0          ; 0224D7B4 41fdffeb
	ldr      r0, [r5]                 ; 0224D7B8 000095e5
	strh     r4, [r0]                 ; 0224D7BC b040c0e1
	add      sp, sp, #4               ; 0224D7C0 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0224D7C4 f887bde8
	.word    0x02173614          ; 0224D7C8
	.word    0x02263D90          ; 0224D7CC
	.word    0x02263D94          ; 0224D7D0


Sub_0224D7D4::
; General logic (not yet identified)
; arm at 0x0224D7D4, 0x4C bytes
; calls: Sub_0224D4C8, Sub_02252DA0, Sub_0224E9CC, Sub_0224E5B0, Sub_0224DD00, Sub_0224CD0C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0224D7D4 10402de9
	bl       Sub_0224D4C8             ; 0224D7D8 3affffeb
	bl       Sub_02252DA0             ; 0224D7DC 6f1500eb
	bl       Sub_0224E9CC             ; 0224D7E0 790400eb
	bl       Sub_0224E5B0             ; 0224D7E4 710300eb
	bl       Sub_0224DD00             ; 0224D7E8 440100eb
	bl       Sub_0224CD0C             ; 0224D7EC 46fdffeb
	ldr      r0, [pc, #0x20]          ; 0224D7F0 20009fe5
	ldr      r4, [r0]                 ; 0224D7F4 004090e5
	cmp      r4, #0                   ; 0224D7F8 000054e3
	beq      .loc_0224D804            ; 0224D7FC 0000000a
	bl       AllocCountDec            ; 0224D800 4ab2f8eb
.loc_0224D804:
	ldr      r0, [pc, #0x10]          ; 0224D804 10009fe5
	mov      r1, r4                   ; 0224D808 0410a0e1
	ldr      r0, [r0]                 ; 0224D80C 000090e5
	bl       HeapFree                 ; 0224D810 b96bf7eb
	pop      {r4, pc}                 ; 0224D814 1080bde8
	.word    0x02263D90          ; 0224D818
	.word    0x02173614          ; 0224D81C


Sub_0224D820::
; General logic (not yet identified)
; arm at 0x0224D820, 0x38 bytes
; calls: Sub_0224D514, Sub_02252E50, Sub_0224E9F0, Sub_0224E5F8, Sub_0224DF2C, Sub_0224CDB0
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0224D820 08402de9
	bl       Sub_0224D514             ; 0224D824 3affffeb
	bl       Sub_02252E50             ; 0224D828 881500eb
	bl       Sub_0224E9F0             ; 0224D82C 6f0400eb
	bl       Sub_0224E5F8             ; 0224D830 700300eb
	bl       Sub_0224DF2C             ; 0224D834 bc0100eb
	bl       Sub_0224CDB0             ; 0224D838 5cfdffeb
	ldr      r0, [pc, #0x10]          ; 0224D83C 10009fe5
	ldr      r1, [r0]                 ; 0224D840 001090e5
	ldrsh    r0, [r1]                 ; 0224D844 f000d1e1
	add      r0, r0, #1               ; 0224D848 010080e2
	strh     r0, [r1]                 ; 0224D84C b000c1e1
	pop      {r3, pc}                 ; 0224D850 0880bde8
	.word    0x02263D90          ; 0224D854


Memset_0224D858::
; Small leaf loop that only stores memory (memset/fill-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224D858, 0x28 bytes, class: memset
; called from 0 known site(s)
	.arm
	cmp      r2, #0                   ; 0224D858 000052e3
	addne    r3, r1, #1               ; 0224D85C 01308112
	cmpne    r0, r3                   ; 0224D860 03005011
	bxge     lr                       ; 0224D864 1eff2fa1
	mvn      r1, #0                   ; 0224D868 0010e0e3
.loc_0224D86C:
	str      r1, [r2, r0, lsl #2]     ; 0224D86C 001182e7
	add      r0, r0, #1               ; 0224D870 010080e2
	cmp      r0, r3                   ; 0224D874 030050e1
	blt      .loc_0224D86C            ; 0224D878 fbffffba
	bx       lr                       ; 0224D87C 1eff2fe1


Sub_0224D880::
; Leaf function (calls nothing)
; arm at 0x0224D880, 0x58 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0224D880 18402de9
	sub      sp, sp, #4               ; 0224D884 04d04de2
	mov      r4, r0                   ; 0224D888 0040a0e1
	ldr      r0, [r4]                 ; 0224D88C 000094e5
	ldr      lr, [sp, #0x14]          ; 0224D890 14e09de5
	cmn      r0, #1                   ; 0224D894 010070e3
	addne    sp, sp, #4               ; 0224D898 04d08d12
	popne    {r3, r4, pc}             ; 0224D89C 1880bd18
	ldr      ip, [lr]                 ; 0224D8A0 00c09ee5
	mov      r0, r1                   ; 0224D8A4 0100a0e1
	mov      r1, r2                   ; 0224D8A8 0210a0e1
	mov      r2, r3                   ; 0224D8AC 0320a0e1
	orr      ip, ip, #0x100           ; 0224D8B0 01cc8ce3
	ldrb     r3, [sp, #0x10]          ; 0224D8B4 1030dde5
	str      ip, [lr]                 ; 0224D8B8 00c08ee5
	mov      ip, #0                   ; 0224D8BC 00c0a0e3
	strb     ip, [lr, #0x20]          ; 0224D8C0 20c0cee5
	str      lr, [sp]                 ; 0224D8C4 00e08de5
	bl       ObjCreate                ; 0224D8C8 37dcf8eb
	str      r0, [r4]                 ; 0224D8CC 000084e5
	add      sp, sp, #4               ; 0224D8D0 04d08de2
	pop      {r3, r4, pc}             ; 0224D8D4 1880bde8


Memcpy_0224D8D8::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224D8D8, 0x40 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0224D8D8 f8402de9
	movs     r6, r2                   ; 0224D8DC 0260b0e1
	mov      r7, r0                   ; 0224D8E0 0070a0e1
	addne    r5, r1, #1               ; 0224D8E4 01508112
	cmpne    r7, r5                   ; 0224D8E8 05005711
	popge    {r3, r4, r5, r6, r7, pc} ; 0224D8EC f880bda8
	mvn      r4, #0                   ; 0224D8F0 0040e0e3
.loc_0224D8F4:
	ldr      r0, [r6, r7, lsl #2]     ; 0224D8F4 070196e7
	cmp      r0, r4                   ; 0224D8F8 040050e1
	beq      .loc_0224D908            ; 0224D8FC 0100000a
	bl       ObjDestroy               ; 0224D900 27ddf8eb
	str      r4, [r6, r7, lsl #2]     ; 0224D904 074186e7
.loc_0224D908:
	add      r7, r7, #1               ; 0224D908 017087e2
	cmp      r7, r5                   ; 0224D90C 050057e1
	blt      .loc_0224D8F4            ; 0224D910 f7ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 0224D914 f880bde8


Sub_0224D918::
; Leaf function (calls nothing)
; arm at 0x0224D918, 0x24 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224D918 38402de9
	movs     r5, r0                   ; 0224D91C 0050b0e1
	ldrne    r0, [r5]                 ; 0224D920 00009515
	mvnne    r4, #0                   ; 0224D924 0040e013
	cmpne    r0, r4                   ; 0224D928 04005011
	popeq    {r3, r4, r5, pc}         ; 0224D92C 3880bd08
	bl       ObjDestroy               ; 0224D930 1bddf8eb
	str      r4, [r5]                 ; 0224D934 004085e5
	pop      {r3, r4, r5, pc}         ; 0224D938 3880bde8


Sub_0224D93C::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224D93C, 0x28C bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0224D93C f8432de9
	cmp      r0, #0                   ; 0224D940 000050e3
	mov      r6, #0                   ; 0224D944 0060a0e3
	ldr      r4, [pc, #0x274]         ; 0224D948 74429fe5
	bne      .loc_0224D9A8            ; 0224D94C 1500001a
	ldr      r0, [r4]                 ; 0224D950 000094e5
	mov      r5, #2                   ; 0224D954 0250a0e3
	add      r1, r0, #0x324           ; 0224D958 c91f80e2
	mov      r2, r5                   ; 0224D95C 0520a0e1
	mov      r0, r6                   ; 0224D960 0600a0e1
	bl       MsgCopyStringPack1       ; 0224D964 02f7f9eb
	ldr      r0, [r4]                 ; 0224D968 000094e5
	mov      r2, r5                   ; 0224D96C 0520a0e1
	add      r1, r0, #0x340           ; 0224D970 0d1d80e2
	mov      r0, #4                   ; 0224D974 0400a0e3
	bl       MsgCopyStringPack1       ; 0224D978 fdf6f9eb
	ldr      r0, [r4]                 ; 0224D97C 000094e5
	mov      r1, #0x1e                ; 0224D980 1e10a0e3
	add      r0, r0, #0x300           ; 0224D984 030c80e2
	strh     r1, [r0, #0x1c]          ; 0224D988 bc11c0e1
	ldr      r0, [r4]                 ; 0224D98C 000094e5
.loc_0224D990:
	add      r0, r0, #0x300           ; 0224D990 030c80e2
	strh     r1, [r0, #0x1e]          ; 0224D994 be11c0e1
.loc_0224D998:
	ldr      r0, [r4]                 ; 0224D998 000094e5
	add      r0, r0, #0x300           ; 0224D99C 030c80e2
	strh     r5, [r0, #0x9c]          ; 0224D9A0 bc59c0e1
	b        .loc_0224DB94            ; 0224D9A4 7a0000ea
.loc_0224D9A8:
	cmp      r0, #1                   ; 0224D9A8 010050e3
	bne      .loc_0224DA4C            ; 0224D9AC 2600001a
	ldr      r0, [r4]                 ; 0224D9B0 000094e5
	mov      r6, #2                   ; 0224D9B4 0260a0e3
	add      r1, r0, #0x324           ; 0224D9B8 c91f80e2
	mov      r2, r6                   ; 0224D9BC 0620a0e1
	mov      r0, #0x49                ; 0224D9C0 4900a0e3
	bl       MsgCopyStringPack1       ; 0224D9C4 eaf6f9eb
	ldr      r0, [r4]                 ; 0224D9C8 000094e5
	mov      r2, r6                   ; 0224D9CC 0620a0e1
	add      r1, r0, #0x340           ; 0224D9D0 0d1d80e2
	mov      r0, #0x4a                ; 0224D9D4 4a00a0e3
	bl       MsgCopyStringPack1       ; 0224D9D8 e5f6f9eb
	ldr      r0, [r4]                 ; 0224D9DC 000094e5
	mov      r2, r6                   ; 0224D9E0 0620a0e1
	add      r1, r0, #0x35c           ; 0224D9E4 d71f80e2
	mov      r0, #0x4b                ; 0224D9E8 4b00a0e3
	bl       MsgCopyStringPack1       ; 0224D9EC e0f6f9eb
	ldr      r1, [r4]                 ; 0224D9F0 001094e5
	mov      r5, #4                   ; 0224D9F4 0450a0e3
	mov      r0, r5                   ; 0224D9F8 0500a0e1
	add      r1, r1, #0x378           ; 0224D9FC de1f81e2
	mov      r2, r6                   ; 0224DA00 0620a0e1
	bl       MsgCopyStringPack1       ; 0224DA04 daf6f9eb
	ldr      r0, [r4]                 ; 0224DA08 000094e5
	mov      r1, #0x12                ; 0224DA0C 1210a0e3
	add      r0, r0, #0x300           ; 0224DA10 030c80e2
	strh     r1, [r0, #0x1c]          ; 0224DA14 bc11c0e1
	ldr      r0, [r4]                 ; 0224DA18 000094e5
	mov      r1, #0x1e                ; 0224DA1C 1e10a0e3
	add      r0, r0, #0x300           ; 0224DA20 030c80e2
	strh     r1, [r0, #0x1e]          ; 0224DA24 be11c0e1
	ldr      r0, [r4]                 ; 0224DA28 000094e5
	mov      r1, #0xa                 ; 0224DA2C 0a10a0e3
	add      r0, r0, #0x300           ; 0224DA30 030c80e2
	strh     r1, [r0, #0x20]          ; 0224DA34 b012c0e1
	ldr      r0, [r4]                 ; 0224DA38 000094e5
	mov      r1, #0x22                ; 0224DA3C 2210a0e3
	add      r0, r0, #0x300           ; 0224DA40 030c80e2
	strh     r1, [r0, #0x22]          ; 0224DA44 b212c0e1
	b        .loc_0224D998            ; 0224DA48 d2ffffea
.loc_0224DA4C:
	cmp      r0, #2                   ; 0224DA4C 020050e3
	bne      .loc_0224DA9C            ; 0224DA50 1100001a
	ldr      r0, [r4]                 ; 0224DA54 000094e5
	mov      r5, #2                   ; 0224DA58 0250a0e3
	add      r1, r0, #0x324           ; 0224DA5C c91f80e2
	mov      r2, r5                   ; 0224DA60 0520a0e1
	mov      r0, #0x4c                ; 0224DA64 4c00a0e3
	bl       MsgCopyStringPack1       ; 0224DA68 c1f6f9eb
	ldr      r0, [r4]                 ; 0224DA6C 000094e5
	mov      r2, r5                   ; 0224DA70 0520a0e1
	add      r1, r0, #0x340           ; 0224DA74 0d1d80e2
	mov      r0, #4                   ; 0224DA78 0400a0e3
	bl       MsgCopyStringPack1       ; 0224DA7C bcf6f9eb
	ldr      r0, [r4]                 ; 0224DA80 000094e5
	mov      r1, #8                   ; 0224DA84 0810a0e3
	add      r0, r0, #0x300           ; 0224DA88 030c80e2
	strh     r1, [r0, #0x1c]          ; 0224DA8C bc11c0e1
	ldr      r0, [r4]                 ; 0224DA90 000094e5
	mov      r1, #0x24                ; 0224DA94 2410a0e3
	b        .loc_0224D990            ; 0224DA98 bcffffea
.loc_0224DA9C:
	cmp      r0, #3                   ; 0224DA9C 030050e3
	bne      .loc_0224DB94            ; 0224DAA0 3b00001a
	mov      r7, r6                   ; 0224DAA4 0670a0e1
	bl       FarmGetCount             ; 0224DAA8 5b83f9eb
	cmp      r0, #0                   ; 0224DAAC 000050e3
	ble      .loc_0224DB18            ; 0224DAB0 180000da
	mov      r5, #0x1c                ; 0224DAB4 1c50a0e3
	mov      sb, r5                   ; 0224DAB8 0590a0e1
.loc_0224DABC:
	mul      r8, r7, sb               ; 0224DABC 970908e0
	ldr      r0, [r4]                 ; 0224DAC0 000094e5
	mov      r1, r6                   ; 0224DAC4 0610a0e1
	add      r0, r0, #0x324           ; 0224DAC8 c90f80e2
	mov      r2, r5                   ; 0224DACC 0520a0e1
	add      r0, r0, r8               ; 0224DAD0 080080e0
	bl       MiCpuFill8               ; 0224DAD4 2be9f6eb
	mov      r0, r7                   ; 0224DAD8 0700a0e1
	bl       FarmGetName              ; 0224DADC 6c83f9eb
	mov      r1, r0                   ; 0224DAE0 0010a0e1
	ldrsb    r0, [r1]                 ; 0224DAE4 d000d1e1
	cmp      r0, #0                   ; 0224DAE8 000050e3
	beq      .loc_0224DB00            ; 0224DAEC 0300000a
	ldr      r0, [r4]                 ; 0224DAF0 000094e5
	add      r0, r0, #0x324           ; 0224DAF4 c90f80e2
	add      r0, r0, r8               ; 0224DAF8 080080e0
	bl       Sprintf                  ; 0224DAFC 2a43f7eb
.loc_0224DB00:
	add      r0, r7, #1               ; 0224DB00 010087e2
	lsl      r8, r0, #0x10            ; 0224DB04 0088a0e1
	asr      r7, r8, #0x10            ; 0224DB08 4878a0e1
	bl       FarmGetCount             ; 0224DB0C 4283f9eb
	cmp      r0, r8, asr #16          ; 0224DB10 480850e1
	bgt      .loc_0224DABC            ; 0224DB14 e8ffffca
.loc_0224DB18:
	ldr      r0, [r4]                 ; 0224DB18 000094e5
	mov      r5, #0                   ; 0224DB1C 0050a0e3
	add      r0, r0, #0x300           ; 0224DB20 030c80e2
	strh     r5, [r0, #0x9c]          ; 0224DB24 bc59c0e1
	bl       FarmGetCount             ; 0224DB28 3b83f9eb
	cmp      r0, #0                   ; 0224DB2C 000050e3
	ble      .loc_0224DB94            ; 0224DB30 170000da
	mov      r7, #0x1c                ; 0224DB34 1c70a0e3
.loc_0224DB38:
	ldr      r0, [r4]                 ; 0224DB38 000094e5
	add      r0, r0, #0x324           ; 0224DB3C c90f80e2
	mla      r0, r5, r7, r0           ; 0224DB40 950720e0
	bl       Memcpy_0201AD98          ; 0224DB44 9334f7eb
	cmp      r0, #0                   ; 0224DB48 000050e3
	beq      .loc_0224DB7C            ; 0224DB4C 0a00000a
	ldr      r1, [r4]                 ; 0224DB50 001094e5
	add      r2, r0, r0, lsl #1       ; 0224DB54 802080e0
	add      r0, r1, r5, lsl #1       ; 0224DB58 850081e0
	rsb      r1, r2, #0x4b            ; 0224DB5C 4b1062e2
	add      r0, r0, #0x300           ; 0224DB60 030c80e2
	strh     r1, [r0, #0x1c]          ; 0224DB64 bc11c0e1
	ldr      r0, [r4]                 ; 0224DB68 000094e5
	add      r0, r0, #0x300           ; 0224DB6C 030c80e2
	ldrsh    r1, [r0, #0x9c]          ; 0224DB70 fc19d0e1
	add      r1, r1, #1               ; 0224DB74 011081e2
	strh     r1, [r0, #0x9c]          ; 0224DB78 bc19c0e1
.loc_0224DB7C:
	add      r0, r5, #1               ; 0224DB7C 010085e2
	lsl      r6, r0, #0x10            ; 0224DB80 0068a0e1
	asr      r5, r6, #0x10            ; 0224DB84 4658a0e1
	bl       FarmGetCount             ; 0224DB88 2383f9eb
	cmp      r0, r6, asr #16          ; 0224DB8C 460850e1
	bgt      .loc_0224DB38            ; 0224DB90 e8ffffca
.loc_0224DB94:
	ldr      r1, [pc, #0x28]          ; 0224DB94 28109fe5
	mov      r2, #0                   ; 0224DB98 0020a0e3
	ldr      r0, [r1]                 ; 0224DB9C 000091e5
	add      r0, r0, #0x300           ; 0224DBA0 030c80e2
	strh     r2, [r0, #0xa2]          ; 0224DBA4 b22ac0e1
	ldr      r0, [r1]                 ; 0224DBA8 000091e5
	add      r0, r0, #0x300           ; 0224DBAC 030c80e2
	ldrsh    r1, [r0, #0x98]          ; 0224DBB0 f819d0e1
	cmp      r1, #0                   ; 0224DBB4 000051e3
	moveq    r1, #1                   ; 0224DBB8 0110a003
	strheq   r1, [r0, #0x98]          ; 0224DBBC b819c001
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0224DBC0 f883bde8
	.word    0x02263D90          ; 0224DBC4


Sub_0224DBC8::
; Leaf function (calls nothing)
; arm at 0x0224DBC8, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0224DBC8 10009fe5
	mov      r1, #0xa                 ; 0224DBCC 0a10a0e3
	ldr      r0, [r0]                 ; 0224DBD0 000090e5
	add      r0, r0, #0x300           ; 0224DBD4 030c80e2
	strh     r1, [r0, #0x98]          ; 0224DBD8 b819c0e1
	bx       lr                       ; 0224DBDC 1eff2fe1
	.word    0x02263D90          ; 0224DBE0


Sub_0224DBE4::
; Leaf function (calls nothing)
; arm at 0x0224DBE4, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 0224DBE4 0c109fe5
	ldr      r1, [r1]                 ; 0224DBE8 001091e5
	add      r1, r1, #0x300           ; 0224DBEC 031c81e2
	strh     r0, [r1, #0xa2]          ; 0224DBF0 b20ac1e1
	bx       lr                       ; 0224DBF4 1eff2fe1
	.word    0x02263D90          ; 0224DBF8


Sub_0224DBFC::
; Leaf function (calls nothing)
; arm at 0x0224DBFC, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 0224DBFC 14009fe5
	mvn      r2, #0                   ; 0224DC00 0020e0e3
	ldr      r0, [r0]                 ; 0224DC04 000090e5
	add      r1, r0, #0x300           ; 0224DC08 031c80e2
	ldrsh    r0, [r1, #0x9e]          ; 0224DC0C fe09d1e1
	strh     r2, [r1, #0x9e]          ; 0224DC10 be29c1e1
	bx       lr                       ; 0224DC14 1eff2fe1
	.word    0x02263D90          ; 0224DC18


Sub_0224DC1C::
; Leaf function (calls nothing)
; arm at 0x0224DC1C, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0224DC1C 0c009fe5
	ldr      r0, [r0]                 ; 0224DC20 000090e5
	add      r0, r0, #0x300           ; 0224DC24 030c80e2
	ldrsh    r0, [r0, #0xa4]          ; 0224DC28 f40ad0e1
	bx       lr                       ; 0224DC2C 1eff2fe1
	.word    0x02263D90          ; 0224DC30


Sub_0224DC34::
; Leaf function (calls nothing)
; arm at 0x0224DC34, 0x2C bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0                   ; 0224DC34 000050e3
	ldrlt    r0, [pc, #0x1c]          ; 0224DC38 1c009fb5
	ldrge    r1, [pc, #0x18]          ; 0224DC3C 18109fa5
	ldrlt    r0, [r0]                 ; 0224DC40 000090b5
	ldrge    r1, [r1]                 ; 0224DC44 001091a5
	addlt    r0, r0, #0x300           ; 0224DC48 030c80b2
	ldrshlt  r0, [r0, #0x9a]          ; 0224DC4C fa09d0b1
	addge    r1, r1, #0x300           ; 0224DC50 031c81a2
	strhge   r0, [r1, #0x9a]          ; 0224DC54 ba09c1a1
	bx       lr                       ; 0224DC58 1eff2fe1
	.word    0x02263D90          ; 0224DC5C


Memcpy_0224DC60::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224DC60, 0xA0 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0224DC60 f0412de9
	ldr      r4, [pc, #0x90]          ; 0224DC64 90409fe5
	mov      r5, #0                   ; 0224DC68 0050a0e3
	ldr      r0, [r4]                 ; 0224DC6C 000094e5
	mov      r7, #0x1c                ; 0224DC70 1c70a0e3
	add      r0, r0, #0x300           ; 0224DC74 030c80e2
	strh     r5, [r0, #0x98]          ; 0224DC78 b859c0e1
	ldr      r0, [r4]                 ; 0224DC7C 000094e5
	sub      r1, r5, #3               ; 0224DC80 031045e2
	add      r0, r0, #0x300           ; 0224DC84 030c80e2
	strh     r5, [r0, #0x9a]          ; 0224DC88 ba59c0e1
	ldr      r0, [r4]                 ; 0224DC8C 000094e5
	mov      r8, r5                   ; 0224DC90 0580a0e1
	str      r5, [r0, #0x394]         ; 0224DC94 945380e5
	ldr      r0, [r4]                 ; 0224DC98 000094e5
	mov      r6, r7                   ; 0224DC9C 0760a0e1
	add      r0, r0, #0x300           ; 0224DCA0 030c80e2
	strh     r5, [r0, #0xa0]          ; 0224DCA4 b05ac0e1
	ldr      r0, [r4]                 ; 0224DCA8 000094e5
	add      r0, r0, #0x300           ; 0224DCAC 030c80e2
	strh     r5, [r0, #0xa2]          ; 0224DCB0 b25ac0e1
	ldr      r0, [r4]                 ; 0224DCB4 000094e5
	add      r0, r0, #0x300           ; 0224DCB8 030c80e2
	strh     r5, [r0, #0xa4]          ; 0224DCBC b45ac0e1
	ldr      r0, [r4]                 ; 0224DCC0 000094e5
	add      r0, r0, #0x300           ; 0224DCC4 030c80e2
	strh     r1, [r0, #0x9e]          ; 0224DCC8 be19c0e1
.loc_0224DCCC:
	ldr      r0, [r4]                 ; 0224DCCC 000094e5
	mov      r1, r8                   ; 0224DCD0 0810a0e1
	add      r0, r0, #0x324           ; 0224DCD4 c90f80e2
	smlabb   r0, r5, r6, r0           ; 0224DCD8 850600e1
	mov      r2, r7                   ; 0224DCDC 0720a0e1
	bl       MiCpuFill8               ; 0224DCE0 a8e8f6eb
	add      r0, r5, #1               ; 0224DCE4 010085e2
	lsl      r0, r0, #0x10            ; 0224DCE8 0008a0e1
	asr      r5, r0, #0x10            ; 0224DCEC 4058a0e1
	cmp      r5, #4                   ; 0224DCF0 040055e3
	blt      .loc_0224DCCC            ; 0224DCF4 f4ffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 0224DCF8 f081bde8
	.word    0x02263D90          ; 0224DCFC


Sub_0224DD00::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224DD00, 0xC8 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0224DD00 f8402de9
	ldr      r0, [pc, #0xb8]          ; 0224DD04 b8009fe5
	ldr      r0, [r0]                 ; 0224DD08 000090e5
	ldr      r0, [r0, #0x394]         ; 0224DD0C 940390e5
	cmp      r0, #0                   ; 0224DD10 000050e3
	beq      .loc_0224DD1C            ; 0224DD14 0000000a
	bl       PaletteAnimStop          ; 0224DD18 a8f4f8eb
.loc_0224DD1C:
	ldr      r7, [pc, #0xa0]          ; 0224DD1C a0709fe5
	ldr      r2, [r7]                 ; 0224DD20 002097e5
	add      r0, r2, #0x300           ; 0224DD24 030c82e2
	ldrsh    r1, [r0, #0xa0]          ; 0224DD28 f01ad0e1
	cmp      r1, #0                   ; 0224DD2C 000051e3
	beq      .loc_0224DD94            ; 0224DD30 1700000a
	ldrsh    r0, [r0, #0x9c]          ; 0224DD34 fc09d0e1
	mov      r4, #0                   ; 0224DD38 0040a0e3
	cmp      r0, #0                   ; 0224DD3C 000050e3
	ble      .loc_0224DD88            ; 0224DD40 100000da
	mov      r6, #0x50                ; 0224DD44 5060a0e3
.loc_0224DD48:
	smulbb   r5, r4, r6               ; 0224DD48 840665e1
	add      r0, r2, #0x1dc           ; 0224DD4C 770f82e2
	add      r0, r0, r5               ; 0224DD50 050080e0
	bl       CanvasClear              ; 0224DD54 5dedf8eb
	ldr      r0, [r7]                 ; 0224DD58 000097e5
	add      r0, r0, #0x1dc           ; 0224DD5C 770f80e2
	add      r0, r0, r5               ; 0224DD60 050080e0
	bl       GfxResourceFree          ; 0224DD64 2bedf8eb
	ldr      r2, [r7]                 ; 0224DD68 002097e5
	add      r0, r4, #1               ; 0224DD6C 010084e2
	add      r1, r2, #0x300           ; 0224DD70 031c82e2
	lsl      r0, r0, #0x10            ; 0224DD74 0008a0e1
	ldrsh    r1, [r1, #0x9c]          ; 0224DD78 fc19d1e1
	asr      r4, r0, #0x10            ; 0224DD7C 4048a0e1
	cmp      r1, r0, asr #16          ; 0224DD80 400851e1
	bgt      .loc_0224DD48            ; 0224DD84 efffffca
.loc_0224DD88:
	add      r0, r2, #0x300           ; 0224DD88 030c82e2
	mov      r1, #0                   ; 0224DD8C 0010a0e3
	strh     r1, [r0, #0xa0]          ; 0224DD90 b01ac0e1
.loc_0224DD94:
	ldr      r1, [pc, #0x28]          ; 0224DD94 28109fe5
	mov      r2, #0                   ; 0224DD98 0020a0e3
	ldr      r0, [r1]                 ; 0224DD9C 000091e5
	add      r0, r0, #0x300           ; 0224DDA0 030c80e2
	strh     r2, [r0, #0x98]          ; 0224DDA4 b829c0e1
	ldr      r0, [r1]                 ; 0224DDA8 000091e5
	add      r0, r0, #0x300           ; 0224DDAC 030c80e2
	strh     r2, [r0, #0x9a]          ; 0224DDB0 ba29c0e1
	ldr      r0, [r1]                 ; 0224DDB4 000091e5
	add      r0, r0, #0x300           ; 0224DDB8 030c80e2
	strh     r2, [r0, #0xa2]          ; 0224DDBC b22ac0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0224DDC0 f880bde8
	.word    0x02263D90          ; 0224DDC4


Sub_0224DDC8::
; Contains a loop
; arm at 0x0224DDC8, 0x90 bytes
; calls: Sub_0224DE58
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0224DDC8 f8432de9
	ldr      r4, [pc, #0x80]          ; 0224DDCC 80409fe5
	mov      sb, #0                   ; 0224DDD0 0090a0e3
	ldr      r3, [r4]                 ; 0224DDD4 003094e5
	add      r0, r3, #0x300           ; 0224DDD8 030c83e2
	ldrsh    r0, [r0, #0x9c]          ; 0224DDDC fc09d0e1
	cmp      r0, #0                   ; 0224DDE0 000050e3
	pople    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0224DDE4 f883bdd8
	mov      r6, #5                   ; 0224DDE8 0560a0e3
	mov      r5, sb                   ; 0224DDEC 0950a0e1
	mov      r8, r6                   ; 0224DDF0 0680a0e1
	mov      r7, #1                   ; 0224DDF4 0170a0e3
.loc_0224DDF8:
	add      r0, r3, #0x300           ; 0224DDF8 030c83e2
	ldrsh    r0, [r0, #0x9a]          ; 0224DDFC fa09d0e1
	cmp      r0, sb                   ; 0224DE00 090050e1
	lsl      r0, sb, #2               ; 0224DE04 0901a0e1
	add      r0, r0, #6               ; 0224DE08 060080e2
	lsl      r1, r0, #0x10            ; 0224DE0C 0018a0e1
	bne      .loc_0224DE20            ; 0224DE10 0200001a
	mov      r0, r8                   ; 0224DE14 0800a0e1
	mov      r2, r7                   ; 0224DE18 0720a0e1
	b        .loc_0224DE28            ; 0224DE1C 010000ea
.loc_0224DE20:
	mov      r0, r6                   ; 0224DE20 0600a0e1
	mov      r2, r5                   ; 0224DE24 0520a0e1
.loc_0224DE28:
	asr      r1, r1, #0x10            ; 0224DE28 4118a0e1
	bl       Sub_0224DE58             ; 0224DE2C 090000eb
	ldr      r3, [r4]                 ; 0224DE30 003094e5
	add      r2, sb, #1               ; 0224DE34 012089e2
	add      r0, r3, #0x300           ; 0224DE38 030c83e2
	ldrsh    r1, [r0, #0x9c]          ; 0224DE3C fc19d0e1
	lsl      r0, r2, #0x10            ; 0224DE40 0208a0e1
	asr      sb, r0, #0x10            ; 0224DE44 4098a0e1
	cmp      r1, r0, asr #16          ; 0224DE48 400851e1
	bgt      .loc_0224DDF8            ; 0224DE4C e9ffffca
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0224DE50 f883bde8
	.word    0x02263D90          ; 0224DE54


Sub_0224DE58::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224DE58, 0xD4 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0224DE58 f0412de9
	mov      r4, r1                   ; 0224DE5C 0140a0e1
	mov      r6, r2                   ; 0224DE60 0260a0e1
	mov      r5, r0                   ; 0224DE64 0050a0e1
	bl       Display_02002078         ; 0224DE68 82d0f6eb
	add      r3, r0, r5, lsl #1       ; 0224DE6C 853080e0
	mov      r2, #0x700               ; 0224DE70 072ca0e3
	cmp      r6, #0                   ; 0224DE74 000056e3
	add      r1, r4, #3               ; 0224DE78 031084e2
	lsl      r6, r1, #5               ; 0224DE7C 8162a0e1
	movne    r2, #0x780               ; 0224DE80 1e2da013
	mov      r1, #0                   ; 0224DE84 0010a0e3
	add      r7, r0, r2, lsl #1       ; 0224DE88 827080e0
	add      lr, r3, r4, lsl #6       ; 0224DE8C 04e383e0
	add      r6, r3, r6, lsl #1       ; 0224DE90 866083e0
.loc_0224DE94:
	lsl      r8, r1, #1               ; 0224DE94 8180a0e1
	ldrsh    ip, [r8, r7]             ; 0224DE98 f7c098e1
	add      r3, r1, #1               ; 0224DE9C 013081e2
	add      r1, r7, r1, lsl #1       ; 0224DEA0 811087e0
	strh     ip, [r8, lr]             ; 0224DEA4 bec088e1
	ldrsh    ip, [r1, #0xc0]          ; 0224DEA8 f0ccd1e1
	lsl      r1, r3, #0x10            ; 0224DEAC 0318a0e1
	asr      r1, r1, #0x10            ; 0224DEB0 4118a0e1
	strh     ip, [r8, r6]             ; 0224DEB4 b6c088e1
	cmp      r1, #0x16                ; 0224DEB8 160051e3
	blt      .loc_0224DE94            ; 0224DEBC f4ffffba
	add      r3, r4, #1               ; 0224DEC0 013084e2
	add      r1, r4, #2               ; 0224DEC4 021084e2
	lsl      r6, r3, #5               ; 0224DEC8 8362a0e1
	lsl      r4, r1, #5               ; 0224DECC 8142a0e1
	add      r3, r0, r5, lsl #1       ; 0224DED0 853080e0
	add      r5, r3, r6, lsl #1       ; 0224DED4 865083e0
	mov      r1, #0                   ; 0224DED8 0010a0e3
	add      lr, r0, r2, lsl #1       ; 0224DEDC 82e080e0
	add      r3, r3, r4, lsl #1       ; 0224DEE0 843083e0
.loc_0224DEE4:
	add      ip, lr, r1, lsl #1       ; 0224DEE4 81c08ee0
	ldrsh    r2, [ip, #0x40]          ; 0224DEE8 f024dce1
	lsl      r6, r1, #1               ; 0224DEEC 8160a0e1
	add      r0, r1, #1               ; 0224DEF0 010081e2
	strh     r2, [r6, r5]             ; 0224DEF4 b52086e1
	ldrsh    r4, [ip, #0x68]          ; 0224DEF8 f846dce1
	add      r2, r5, r1, lsl #1       ; 0224DEFC 812085e0
	lsl      r0, r0, #0x10            ; 0224DF00 0008a0e1
	strh     r4, [r2, #0x28]          ; 0224DF04 b842c2e1
	ldrsh    r4, [ip, #0x80]          ; 0224DF08 f048dce1
	add      r2, r3, r1, lsl #1       ; 0224DF0C 812083e0
	asr      r1, r0, #0x10            ; 0224DF10 4018a0e1
	strh     r4, [r6, r3]             ; 0224DF14 b34086e1
	ldrsh    r0, [ip, #0xa8]          ; 0224DF18 f80adce1
	cmp      r1, #2                   ; 0224DF1C 020051e3
	strh     r0, [r2, #0x28]          ; 0224DF20 b802c2e1
	blt      .loc_0224DEE4            ; 0224DF24 eeffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 0224DF28 f081bde8


Sub_0224DF2C::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224DF2C, 0x598 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0224DF2C f04f2de9
	sub      sp, sp, #0x7c            ; 0224DF30 7cd04de2
	ldr      r4, [pc, #0x57c]         ; 0224DF34 7c459fe5
	; ptr 0x02260A08
	ldr      r7, [pc, #0x57c]         ; 0224DF38 7c759fe5
	add      r3, sp, #0x1c            ; 0224DF3C 1c308de2
	mov      r6, #2                   ; 0224DF40 0260a0e3
	mov      r5, #1                   ; 0224DF44 0150a0e3
	mov      sb, #0                   ; 0224DF48 0090a0e3
	mov      r2, #0xc                 ; 0224DF4C 0c20a0e3
.loc_0224DF50:
	ldrh     r0, [r7, #2]             ; 0224DF50 b200d7e1
	ldrh     r1, [r7], #4             ; 0224DF54 b410d7e0
	subs     r2, r2, #1               ; 0224DF58 012052e2
	strh     r0, [r3, #2]             ; 0224DF5C b200c3e1
	strh     r1, [r3], #4             ; 0224DF60 b410c3e0
	bne      .loc_0224DF50            ; 0224DF64 f9ffff1a
	ldr      r0, [r4]                 ; 0224DF68 000094e5
	mov      sl, #0                   ; 0224DF6C 00a0a0e3
	add      r0, r0, #0x300           ; 0224DF70 030c80e2
	strh     sl, [r0, #0xa4]          ; 0224DF74 b4aac0e1
	ldr      r2, [r4]                 ; 0224DF78 002094e5
	mov      r7, sl                   ; 0224DF7C 0a70a0e1
	add      r0, r2, #0x300           ; 0224DF80 030c82e2
	ldrsh    r1, [r0, #0x98]          ; 0224DF84 f819d0e1
	cmp      r1, #1                   ; 0224DF88 010051e3
	bne      .loc_0224E1E0            ; 0224DF8C 9300001a
	mov      r0, #0x38                ; 0224DF90 3800a0e3
	bl       ImageLoad                ; 0224DF94 63e8f8eb
	ldr      r0, [r4]                 ; 0224DF98 000094e5
	add      r1, r0, #0x300           ; 0224DF9C 031c80e2
	ldrsh    r1, [r1, #0x9c]          ; 0224DFA0 fc19d1e1
	cmp      r1, #0                   ; 0224DFA4 000051e3
	ble      .loc_0224E03C            ; 0224DFA8 230000da
	mov      r8, #4                   ; 0224DFAC 0480a0e3
	mov      r7, #0x16                ; 0224DFB0 1670a0e3
	mov      r6, r8                   ; 0224DFB4 0860a0e1
	mov      r5, #5                   ; 0224DFB8 0550a0e3
	mov      fp, #0xa                 ; 0224DFBC 0ab0a0e3
.loc_0224DFC0:
	add      r0, r0, #0x300           ; 0224DFC0 030c80e2
	ldrsh    r0, [r0, #0x9a]          ; 0224DFC4 fa09d0e1
	mov      r1, #2                   ; 0224DFC8 0210a0e3
	mov      r2, #0x38                ; 0224DFCC 3820a0e3
	cmp      r0, sl                   ; 0224DFD0 0a0050e1
	lsl      r0, sl, #2               ; 0224DFD4 0a01a0e1
	strheq   sb, [sp, #0x14]          ; 0224DFD8 b491cd01
	strheq   r8, [sp, #0x16]          ; 0224DFDC b681cd01
	add      r0, r0, #6               ; 0224DFE0 060080e2
	strh     r0, [sp, #0x12]          ; 0224DFE4 b201cde1
	strhne   sb, [sp, #0x14]          ; 0224DFE8 b491cd11
	strhne   sb, [sp, #0x16]          ; 0224DFEC b691cd11
	strh     r7, [sp, #0x18]          ; 0224DFF0 b871cde1
	strh     r6, [sp, #0x1a]          ; 0224DFF4 ba61cde1
	strh     r5, [sp, #0x10]          ; 0224DFF8 b051cde1
	str      fp, [sp]                 ; 0224DFFC 00b08de5
	add      r0, sp, #0x14            ; 0224E000 14008de2
	str      r0, [sp, #4]             ; 0224E004 04008de5
	add      r0, sp, #0x10            ; 0224E008 10008de2
	str      r0, [sp, #8]             ; 0224E00C 08008de5
	mov      r0, sb                   ; 0224E010 0900a0e1
	mov      r3, #0xf5                ; 0224E014 f530a0e3
	bl       Sub_02087A48             ; 0224E018 8ae6f8eb
	add      r0, sl, #1               ; 0224E01C 01008ae2
	lsl      r1, r0, #0x10            ; 0224E020 0018a0e1
	ldr      r0, [r4]                 ; 0224E024 000094e5
	asr      sl, r1, #0x10            ; 0224E028 41a8a0e1
	add      r2, r0, #0x300           ; 0224E02C 032c80e2
	ldrsh    r2, [r2, #0x9c]          ; 0224E030 fc29d2e1
	cmp      r2, r1, asr #16          ; 0224E034 410852e1
	bgt      .loc_0224DFC0            ; 0224E038 e0ffffca
.loc_0224E03C:
	mov      sl, #0                   ; 0224E03C 00a0a0e3
	mov      r3, #0x16                ; 0224E040 1630a0e3
	mov      r2, #8                   ; 0224E044 0820a0e3
	mov      r1, #0x20                ; 0224E048 2010a0e3
	mov      r0, #0x18                ; 0224E04C 1800a0e3
	strh     r3, [sp, #0x18]          ; 0224E050 b831cde1
	strh     r1, [sp, #0x10]          ; 0224E054 b011cde1
	strh     r0, [sp, #0x12]          ; 0224E058 b201cde1
	strh     sl, [sp, #0x14]          ; 0224E05C b4a1cde1
	strh     sl, [sp, #0x16]          ; 0224E060 b6a1cde1
	strh     r2, [sp, #0x1a]          ; 0224E064 ba21cde1
	mov      r1, #0xa                 ; 0224E068 0a10a0e3
	mov      r4, #0x38                ; 0224E06C 3840a0e3
	str      r1, [sp]                 ; 0224E070 00108de5
	add      r0, sp, #0x14            ; 0224E074 14008de2
	str      r0, [sp, #4]             ; 0224E078 04008de5
	add      r5, sp, #0x10            ; 0224E07C 10508de2
	mov      r1, #2                   ; 0224E080 0210a0e3
	mov      r0, sl                   ; 0224E084 0a00a0e1
	mov      r2, r4                   ; 0224E088 0420a0e1
	mov      r3, #0xf5                ; 0224E08C f530a0e3
	str      r5, [sp, #8]             ; 0224E090 08508de5
	mov      r7, r1                   ; 0224E094 0170a0e1
	mov      r8, sl                   ; 0224E098 0a80a0e1
	bl       Sub_02087A48             ; 0224E09C 69e6f8eb
	mov      r0, r4                   ; 0224E0A0 0400a0e1
	bl       Sub_020881FC             ; 0224E0A4 54e8f8eb
	ldr      r4, [pc, #0x408]         ; 0224E0A8 08449fe5
	ldr      r0, [r4]                 ; 0224E0AC 000094e5
	add      r1, r0, #0x300           ; 0224E0B0 031c80e2
	ldrsh    r2, [r1, #0xa0]          ; 0224E0B4 f02ad1e1
	cmp      r2, #0                   ; 0224E0B8 000052e3
	bne      .loc_0224E1B4            ; 0224E0BC 3c00001a
	ldrsh    r1, [r1, #0x9c]          ; 0224E0C0 fc19d1e1
	cmp      r1, #0                   ; 0224E0C4 000051e3
	ble      .loc_0224E1A8            ; 0224E0C8 360000da
	mov      fp, #6                   ; 0224E0CC 06b0a0e3
	mvn      r6, #0                   ; 0224E0D0 0060e0e3
.loc_0224E0D4:
	mov      r1, #0xa                 ; 0224E0D4 0a10a0e3
	str      r1, [sp, #0x5c]          ; 0224E0D8 5c108de5
	mov      r1, #4                   ; 0224E0DC 0410a0e3
	str      r1, [sp, #0x64]          ; 0224E0E0 64108de5
	mov      r1, #0x12                ; 0224E0E4 1210a0e3
	strh     r1, [sp, #0x6c]          ; 0224E0E8 bc16cde1
	mov      r1, #7                   ; 0224E0EC 0710a0e3
	strh     r1, [sp, #0x70]          ; 0224E0F0 b017cde1
	mov      r1, #0x24                ; 0224E0F4 2410a0e3
	mul      r1, sl, r1               ; 0224E0F8 9a0101e0
	add      r1, r1, #0x16            ; 0224E0FC 161081e2
	add      r1, r1, #0x100           ; 0224E100 011c81e2
	str      r1, [sp, #0x68]          ; 0224E104 68108de5
	lsl      r1, sl, #2               ; 0224E108 0a11a0e1
	add      r1, r1, #7               ; 0224E10C 071081e2
	strh     r1, [sp, #0x72]          ; 0224E110 b217cde1
	mov      r1, #0x50                ; 0224E114 5010a0e3
	mul      sb, sl, r1               ; 0224E118 9a0109e0
	add      r0, r0, #0x1dc           ; 0224E11C 770f80e2
	add      r0, r0, sb               ; 0224E120 090080e0
	add      r1, sp, #0x4c            ; 0224E124 4c108de2
	str      r8, [sp, #0x4c]          ; 0224E128 4c808de5
	str      r7, [sp, #0x50]          ; 0224E12C 50708de5
	str      fp, [sp, #0x54]          ; 0224E130 54b08de5
	str      r6, [sp, #0x58]          ; 0224E134 58608de5
	str      fp, [sp, #0x60]          ; 0224E138 60b08de5
	strh     r7, [sp, #0x6e]          ; 0224E13C be76cde1
	strh     r8, [sp, #0x74]          ; 0224E140 b487cde1
	bl       Thunk_02088E5C           ; 0224E144 44ebf8eb
	ldr      r3, [r4]                 ; 0224E148 003094e5
	mov      r0, #0x1c                ; 0224E14C 1c00a0e3
	add      r1, r3, #0x324           ; 0224E150 c91f83e2
	mla      r0, sl, r0, r1           ; 0224E154 9a1020e0
	str      r6, [sp]                 ; 0224E158 00608de5
	str      r0, [sp, #4]             ; 0224E15C 04008de5
	add      r0, r3, sl, lsl #1       ; 0224E160 8a0083e0
	add      r0, r0, #0x300           ; 0224E164 030c80e2
	add      r5, r3, #0x1dc           ; 0224E168 775f83e2
	ldrsh    r1, [r0, #0x1c]          ; 0224E16C fc11d0e1
	mov      r2, r8                   ; 0224E170 0820a0e1
	add      r0, r5, sb               ; 0224E174 090085e0
	mov      r3, r8                   ; 0224E178 0830a0e1
	bl       CanvasDrawText           ; 0224E17C 3eecf8eb
	add      r0, r5, sb               ; 0224E180 090085e0
	bl       CanvasUpload             ; 0224E184 46ecf8eb
	add      r0, sl, #1               ; 0224E188 01008ae2
	lsl      r1, r0, #0x10            ; 0224E18C 0018a0e1
	ldr      r0, [r4]                 ; 0224E190 000094e5
	asr      sl, r1, #0x10            ; 0224E194 41a8a0e1
	add      r2, r0, #0x300           ; 0224E198 032c80e2
	ldrsh    r2, [r2, #0x9c]          ; 0224E19C fc29d2e1
	cmp      r2, r1, asr #16          ; 0224E1A0 410852e1
	bgt      .loc_0224E0D4            ; 0224E1A4 caffffca
.loc_0224E1A8:
	add      r0, r0, #0x300           ; 0224E1A8 030c80e2
	mov      r1, #1                   ; 0224E1AC 0110a0e3
	strh     r1, [r0, #0xa0]          ; 0224E1B0 b01ac0e1
.loc_0224E1B4:
	ldr      r0, [r4]                 ; 0224E1B4 000094e5
	mvn      r1, #0                   ; 0224E1B8 0010e0e3
	add      r0, r0, #0x300           ; 0224E1BC 030c80e2
	strh     r1, [r0, #0x9e]          ; 0224E1C0 be19c0e1
	ldr      r0, [r4]                 ; 0224E1C4 000094e5
	add      sp, sp, #0x7c            ; 0224E1C8 7cd08de2
	add      r0, r0, #0x300           ; 0224E1CC 030c80e2
	ldrsh    r1, [r0, #0x98]          ; 0224E1D0 f819d0e1
	add      r1, r1, #1               ; 0224E1D4 011081e2
	strh     r1, [r0, #0x98]          ; 0224E1D8 b819c0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224E1DC f08fbde8
.loc_0224E1E0:
	cmp      r1, #2                   ; 0224E1E0 020051e3
	bne      .loc_0224E238            ; 0224E1E4 1300001a
	ldr      r0, [r2, #0x394]         ; 0224E1E8 940392e5
	cmp      r0, #0                   ; 0224E1EC 000050e3
	beq      .loc_0224E1F8            ; 0224E1F0 0000000a
	bl       PaletteAnimStop          ; 0224E1F4 71f3f8eb
.loc_0224E1F8:
	mov      r5, #0x2000              ; 0224E1F8 025aa0e3
	mov      r0, #4                   ; 0224E1FC 0400a0e3
	mov      r1, #0xaa                ; 0224E200 aa10a0e3
	mov      r2, #6                   ; 0224E204 0620a0e3
	mov      r3, #1                   ; 0224E208 0130a0e3
	str      r5, [sp]                 ; 0224E20C 00508de5
	bl       Sub_0208AC90             ; 0224E210 9ef2f8eb
	ldr      r1, [r4]                 ; 0224E214 001094e5
	add      sp, sp, #0x7c            ; 0224E218 7cd08de2
	str      r0, [r1, #0x394]         ; 0224E21C 940381e5
	ldr      r0, [r4]                 ; 0224E220 000094e5
	add      r0, r0, #0x300           ; 0224E224 030c80e2
	ldrsh    r1, [r0, #0x98]          ; 0224E228 f819d0e1
	add      r1, r1, #1               ; 0224E22C 011081e2
	strh     r1, [r0, #0x98]          ; 0224E230 b819c0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224E234 f08fbde8
.loc_0224E238:
	cmp      r1, #3                   ; 0224E238 030051e3
	bne      .loc_0224E3F0            ; 0224E23C 6b00001a
	ldrsh    r0, [r0, #0xa2]          ; 0224E240 f20ad0e1
	mov      sb, sl                   ; 0224E244 0a90a0e1
	mov      r8, sl                   ; 0224E248 0a80a0e1
	cmp      r0, #0                   ; 0224E24C 000050e3
	bne      .loc_0224E2CC            ; 0224E250 1d00001a
	add      fp, sp, #0x1c            ; 0224E254 1cb08de2
	mov      r1, sl                   ; 0224E258 0a10a0e1
	mov      r0, fp                   ; 0224E25C 0b00a0e1
	bl       Sub_020CA4BC             ; 0224E260 95f0f9eb
	mov      r0, fp                   ; 0224E264 0b00a0e1
	mov      r1, #1                   ; 0224E268 0110a0e3
	bl       Sub_020CA4BC             ; 0224E26C 92f0f9eb
	cmp      r0, #4                   ; 0224E270 040050e3
	addeq    r0, sl, #1               ; 0224E274 01008a02
	lsleq    r0, r0, #0x10            ; 0224E278 0008a001
	asreq    sl, r0, #0x10            ; 0224E27C 40a8a001
	beq      .loc_0224E2CC            ; 0224E280 1100000a
	cmp      r0, #0                   ; 0224E284 000050e3
	blt      .loc_0224E2CC            ; 0224E288 0f0000ba
	ldr      r1, [r4]                 ; 0224E28C 001094e5
	add      r2, r1, #0x300           ; 0224E290 032c81e2
	ldrsh    r1, [r2, #0x9c]          ; 0224E294 fc19d2e1
	cmp      r0, r1                   ; 0224E298 010050e1
	bge      .loc_0224E2CC            ; 0224E29C 0a0000aa
	add      r1, sl, #1               ; 0224E2A0 01108ae2
	ldrsh    r3, [r2, #0x9a]          ; 0224E2A4 fa39d2e1
	lsl      r1, r1, #0x10            ; 0224E2A8 0118a0e1
	asr      sb, r1, #0x10            ; 0224E2AC 4198a0e1
	cmp      r0, r3                   ; 0224E2B0 030050e1
	mov      r7, sb                   ; 0224E2B4 0970a0e1
	moveq    r8, sb                   ; 0224E2B8 0980a001
	beq      .loc_0224E2CC            ; 0224E2BC 0200000a
	strh     r0, [r2, #0x9a]          ; 0224E2C0 ba09c2e1
	mov      r0, sl                   ; 0224E2C4 0a00a0e1
	bl       SoundEffectPlay          ; 0224E2C8 c1f7f8eb
.loc_0224E2CC:
	cmp      sb, #0                   ; 0224E2CC 000059e3
	ldreq    r0, [r4]                 ; 0224E2D0 00009405
	addeq    r0, r0, #0x300           ; 0224E2D4 030c8002
	ldrsheq  r0, [r0, #0xa2]          ; 0224E2D8 f20ad001
	cmpeq    r0, #0                   ; 0224E2DC 00005003
	bne      .loc_0224E384            ; 0224E2E0 2700001a
	bl       Thunk_0207A3E0           ; 0224E2E4 3db0f8eb
	tst      r0, #0x40                ; 0224E2E8 400010e3
	beq      .loc_0224E324            ; 0224E2EC 0c00000a
	ldr      r0, [r4]                 ; 0224E2F0 000094e5
	add      r2, r0, #0x300           ; 0224E2F4 032c80e2
	ldrsh    r1, [r2, #0x9a]          ; 0224E2F8 fa19d2e1
	cmp      r1, #0                   ; 0224E2FC 000051e3
	beq      .loc_0224E384            ; 0224E300 1f00000a
	add      r0, r7, #1               ; 0224E304 010087e2
	sub      r3, r1, #1               ; 0224E308 013041e2
.loc_0224E30C:
	lsl      r1, r0, #0x10            ; 0224E30C 0018a0e1
	mov      r0, #0                   ; 0224E310 0000a0e3
	strh     r3, [r2, #0x9a]          ; 0224E314 ba39c2e1
	asr      r7, r1, #0x10            ; 0224E318 4178a0e1
	bl       SoundEffectPlay          ; 0224E31C acf7f8eb
	b        .loc_0224E384            ; 0224E320 170000ea
.loc_0224E324:
	bl       Thunk_0207A3E0           ; 0224E324 2db0f8eb
	tst      r0, #0x80                ; 0224E328 800010e3
	beq      .loc_0224E358            ; 0224E32C 0900000a
	ldr      r0, [r4]                 ; 0224E330 000094e5
	add      r2, r0, #0x300           ; 0224E334 032c80e2
	ldrsh    r0, [r2, #0x9c]          ; 0224E338 fc09d2e1
	ldrsh    r1, [r2, #0x9a]          ; 0224E33C fa19d2e1
	sub      r0, r0, #1               ; 0224E340 010040e2
	cmp      r1, r0                   ; 0224E344 000051e1
	bge      .loc_0224E384            ; 0224E348 0d0000aa
	add      r0, r7, #1               ; 0224E34C 010087e2
	add      r3, r1, #1               ; 0224E350 013081e2
	b        .loc_0224E30C            ; 0224E354 ecffffea
.loc_0224E358:
	bl       PadGetPressed            ; 0224E358 18b0f8eb
	tst      r0, #1                   ; 0224E35C 010010e3
	addne    r0, r8, #1               ; 0224E360 01008812
	lslne    r0, r0, #0x10            ; 0224E364 0008a011
	asrne    r8, r0, #0x10            ; 0224E368 4088a011
	bne      .loc_0224E384            ; 0224E36C 0400001a
	bl       PadGetPressed            ; 0224E370 12b0f8eb
	tst      r0, #2                   ; 0224E374 020010e3
	addne    r0, sl, #1               ; 0224E378 01008a12
	lslne    r0, r0, #0x10            ; 0224E37C 0008a011
	asrne    sl, r0, #0x10            ; 0224E380 40a8a011
.loc_0224E384:
	cmp      r8, #0                   ; 0224E384 000058e3
	beq      .loc_0224E3A4            ; 0224E388 0500000a
	mov      r0, #1                   ; 0224E38C 0100a0e3
	bl       SoundEffectPlay          ; 0224E390 8ff7f8eb
	ldr      r0, [r4]                 ; 0224E394 000094e5
	add      r0, r0, #0x300           ; 0224E398 030c80e2
	ldrsh    r1, [r0, #0x9a]          ; 0224E39C fa19d0e1
	b        .loc_0224E3C0            ; 0224E3A0 060000ea
.loc_0224E3A4:
	cmp      sl, #0                   ; 0224E3A4 00005ae3
	beq      .loc_0224E3C4            ; 0224E3A8 0500000a
	mov      r0, r6                   ; 0224E3AC 0600a0e1
	bl       SoundEffectPlay          ; 0224E3B0 87f7f8eb
	ldr      r0, [r4]                 ; 0224E3B4 000094e5
	sub      r1, r6, #4               ; 0224E3B8 041046e2
	add      r0, r0, #0x300           ; 0224E3BC 030c80e2
.loc_0224E3C0:
	strh     r1, [r0, #0x9e]          ; 0224E3C0 be19c0e1
.loc_0224E3C4:
	cmp      r7, #0                   ; 0224E3C4 000057e3
	addeq    sp, sp, #0x7c            ; 0224E3C8 7cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224E3CC f08fbd08
	; func pointer
	ldr      r0, [pc, #0xe8]          ; 0224E3D0 e8009fe5
	add      r1, sp, #0xc             ; 0224E3D4 0c108de2
	bl       CacheMpu_02079258        ; 0224E3D8 9eabf8eb
	ldr      r0, [r4]                 ; 0224E3DC 000094e5
	add      sp, sp, #0x7c            ; 0224E3E0 7cd08de2
	add      r0, r0, #0x300           ; 0224E3E4 030c80e2
	strh     r5, [r0, #0xa4]          ; 0224E3E8 b45ac0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224E3EC f08fbde8
.loc_0224E3F0:
	cmp      r1, #0xa                 ; 0224E3F0 0a0051e3
	addne    sp, sp, #0x7c            ; 0224E3F4 7cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224E3F8 f08fbd18
	ldr      r0, [r2, #0x394]         ; 0224E3FC 940392e5
	cmp      r0, #0                   ; 0224E400 000050e3
	beq      .loc_0224E40C            ; 0224E404 0000000a
	bl       PaletteAnimStop          ; 0224E408 ecf2f8eb
.loc_0224E40C:
	ldr      r2, [r4]                 ; 0224E40C 002094e5
	add      r0, r2, #0x300           ; 0224E410 030c82e2
	ldrsh    r1, [r0, #0xa0]          ; 0224E414 f01ad0e1
	cmp      r1, #0                   ; 0224E418 000051e3
	beq      .loc_0224E47C            ; 0224E41C 1600000a
	ldrsh    r0, [r0, #0x9c]          ; 0224E420 fc09d0e1
	mov      r6, #0                   ; 0224E424 0060a0e3
	cmp      r0, #0                   ; 0224E428 000050e3
	ble      .loc_0224E474            ; 0224E42C 100000da
	mov      r7, #0x50                ; 0224E430 5070a0e3
.loc_0224E434:
	smulbb   r5, r6, r7               ; 0224E434 860765e1
	add      r0, r2, #0x1dc           ; 0224E438 770f82e2
	add      r0, r0, r5               ; 0224E43C 050080e0
	bl       CanvasClear              ; 0224E440 a2ebf8eb
	ldr      r0, [r4]                 ; 0224E444 000094e5
	add      r0, r0, #0x1dc           ; 0224E448 770f80e2
	add      r0, r0, r5               ; 0224E44C 050080e0
	bl       GfxResourceFree          ; 0224E450 70ebf8eb
	ldr      r2, [r4]                 ; 0224E454 002094e5
	add      r0, r6, #1               ; 0224E458 010086e2
	add      r1, r2, #0x300           ; 0224E45C 031c82e2
	lsl      r0, r0, #0x10            ; 0224E460 0008a0e1
	ldrsh    r1, [r1, #0x9c]          ; 0224E464 fc19d1e1
	asr      r6, r0, #0x10            ; 0224E468 4068a0e1
	cmp      r1, r0, asr #16          ; 0224E46C 400851e1
	bgt      .loc_0224E434            ; 0224E470 efffffca
.loc_0224E474:
	add      r0, r2, #0x300           ; 0224E474 030c82e2
	strh     sb, [r0, #0xa0]          ; 0224E478 b09ac0e1
.loc_0224E47C:
	mov      r0, #0x16                ; 0224E47C 1600a0e3
	str      r0, [sp]                 ; 0224E480 00008de5
	mov      r0, #0x10                ; 0224E484 1000a0e3
	str      r0, [sp, #4]             ; 0224E488 04008de5
	mov      r0, sb                   ; 0224E48C 0900a0e1
	mov      r1, #2                   ; 0224E490 0210a0e3
	mov      r2, #5                   ; 0224E494 0520a0e3
	mov      r3, #6                   ; 0224E498 0630a0e3
	str      sb, [sp, #8]             ; 0224E49C 08908de5
	bl       GfxDrawClipped           ; 0224E4A0 13bcf8eb
	ldr      r0, [r4]                 ; 0224E4A4 000094e5
	add      r0, r0, #0x300           ; 0224E4A8 030c80e2
	strh     sb, [r0, #0x98]          ; 0224E4AC b899c0e1
	add      sp, sp, #0x7c            ; 0224E4B0 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224E4B4 f08fbde8
	.word    0x02263D90          ; 0224E4B8
	.word    0x02260A08          ; 0224E4BC
	; func pointer -> Sub_0224DDC8
	.word    0x0224DDC8          ; 0224E4C0


Sub_0224E4C4::
; Leaf function (calls nothing)
; arm at 0x0224E4C4, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 0224E4C4 14009fe5
	ldr      r1, [r0]                 ; 0224E4C8 001090e5
	ldrsh    r0, [r1, #0xbc]          ; 0224E4CC fc0bd1e1
	cmp      r0, #0                   ; 0224E4D0 000050e3
	moveq    r0, #1                   ; 0224E4D4 0100a003
	strheq   r0, [r1, #0xbc]          ; 0224E4D8 bc0bc101
	bx       lr                       ; 0224E4DC 1eff2fe1
	.word    0x02263D90          ; 0224E4E0


Sub_0224E4E4::
; Leaf function (calls nothing)
; arm at 0x0224E4E4, 0x88 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0224E4E4 f8412de9
	sub      sp, sp, #0xc             ; 0224E4E8 0cd04de2
	ldr      r0, [pc, #0x74]          ; 0224E4EC 74009fe5
	ldr      r1, [r0]                 ; 0224E4F0 001090e5
	ldrsh    r0, [r1, #0xbc]          ; 0224E4F4 fc0bd1e1
	cmp      r0, #0xa                 ; 0224E4F8 0a0050e3
	addne    sp, sp, #0xc             ; 0224E4FC 0cd08d12
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 0224E500 f881bd18
	mov      r0, #0xb                 ; 0224E504 0b00a0e3
	strh     r0, [r1, #0xbc]          ; 0224E508 bc0bc1e1
	mov      r8, #0x12                ; 0224E50C 1280a0e3
	mov      r6, #0                   ; 0224E510 0060a0e3
	mov      r5, #1                   ; 0224E514 0150a0e3
	mov      r4, #0xe                 ; 0224E518 0e40a0e3
	str      r8, [sp]                 ; 0224E51C 00808de5
	mov      r7, #4                   ; 0224E520 0470a0e3
	str      r7, [sp, #4]             ; 0224E524 04708de5
	mov      r0, r5                   ; 0224E528 0500a0e1
	mov      r2, r4                   ; 0224E52C 0420a0e1
	mov      r3, r6                   ; 0224E530 0630a0e1
	str      r6, [sp, #8]             ; 0224E534 08608de5
	mov      r1, #2                   ; 0224E538 0210a0e3
	bl       GfxDrawClipped           ; 0224E53C ecbbf8eb
	str      r8, [sp]                 ; 0224E540 00808de5
	str      r7, [sp, #4]             ; 0224E544 04708de5
	mov      r0, r5                   ; 0224E548 0500a0e1
	mov      r1, r5                   ; 0224E54C 0510a0e1
	mov      r2, r4                   ; 0224E550 0420a0e1
	mov      r3, r6                   ; 0224E554 0630a0e1
	str      r6, [sp, #8]             ; 0224E558 08608de5
	bl       GfxDrawClipped           ; 0224E55C e4bbf8eb
	add      sp, sp, #0xc             ; 0224E560 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0224E564 f881bde8
	.word    0x02263D90          ; 0224E568


Sub_0224E56C::
; Leaf function (calls nothing)
; arm at 0x0224E56C, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 0224E56C 14009fe5
	ldr      r1, [r0]                 ; 0224E570 001090e5
	ldrsh    r0, [r1, #0xbc]          ; 0224E574 fc0bd1e1
	cmp      r0, #0xa                 ; 0224E578 0a0050e3
	moveq    r0, #0xc                 ; 0224E57C 0c00a003
	strheq   r0, [r1, #0xbc]          ; 0224E580 bc0bc101
	bx       lr                       ; 0224E584 1eff2fe1
	.word    0x02263D90          ; 0224E588


Sub_0224E58C::
; Leaf function (calls nothing)
; arm at 0x0224E58C, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x18]          ; 0224E58C 18109fe5
	mov      r2, #0                   ; 0224E590 0020a0e3
	ldr      r0, [r1]                 ; 0224E594 000091e5
	add      r0, r0, #0x100           ; 0224E598 010c80e2
	strh     r2, [r0, #0x10]          ; 0224E59C b021c0e1
	ldr      r0, [r1]                 ; 0224E5A0 000091e5
	strh     r2, [r0, #0xbc]          ; 0224E5A4 bc2bc0e1
	bx       lr                       ; 0224E5A8 1eff2fe1
	.word    0x02263D90          ; 0224E5AC


Sub_0224E5B0::
; Leaf function (calls nothing)
; arm at 0x0224E5B0, 0x48 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0224E5B0 10402de9
	ldr      r4, [pc, #0x38]          ; 0224E5B4 38409fe5
	ldr      r1, [r4]                 ; 0224E5B8 001094e5
	add      r0, r1, #0x100           ; 0224E5BC 010c81e2
	ldrsh    r0, [r0, #0x10]          ; 0224E5C0 f001d0e1
	cmp      r0, #0                   ; 0224E5C4 000050e3
	popeq    {r4, pc}                 ; 0224E5C8 1080bd08
	add      r0, r1, #0xc0            ; 0224E5CC c00081e2
	bl       CanvasClear              ; 0224E5D0 3eebf8eb
	ldr      r0, [r4]                 ; 0224E5D4 000094e5
	add      r0, r0, #0xc0            ; 0224E5D8 c00080e2
	bl       GfxResourceFree          ; 0224E5DC 0debf8eb
	ldr      r0, [r4]                 ; 0224E5E0 000094e5
	mov      r1, #0                   ; 0224E5E4 0010a0e3
	add      r0, r0, #0x100           ; 0224E5E8 010c80e2
	strh     r1, [r0, #0x10]          ; 0224E5EC b011c0e1
	pop      {r4, pc}                 ; 0224E5F0 1080bde8
	.word    0x02263D90          ; 0224E5F4


Sub_0224E5F8::
; References strings: "Money"
; Leaf function (calls nothing)
; arm at 0x0224E5F8, 0x2C8 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 0224E5F8 f0432de9
	sub      sp, sp, #0x4c            ; 0224E5FC 4cd04de2
	ldr      r6, [pc, #0x2a4]         ; 0224E600 a4629fe5
	mov      r5, #0                   ; 0224E604 0050a0e3
	ldr      r1, [r6]                 ; 0224E608 001096e5
	ldrsh    r0, [r1, #0xbc]          ; 0224E60C fc0bd1e1
	cmp      r0, #1                   ; 0224E610 010050e3
	bne      .loc_0224E778            ; 0224E614 5700001a
	mov      sb, #0x37                ; 0224E618 3790a0e3
	mov      r4, #0x20                ; 0224E61C 2040a0e3
	mov      r3, #0x12                ; 0224E620 1230a0e3
	mov      r2, #4                   ; 0224E624 0420a0e3
	mov      r1, #0xe                 ; 0224E628 0e10a0e3
	mov      r0, sb                   ; 0224E62C 0900a0e1
	strh     r4, [sp, #0x12]          ; 0224E630 b241cde1
	strh     r5, [sp, #0x14]          ; 0224E634 b451cde1
	strh     r3, [sp, #0x16]          ; 0224E638 b631cde1
	strh     r2, [sp, #0x18]          ; 0224E63C b821cde1
	strh     r1, [sp, #0xe]           ; 0224E640 be10cde1
	strh     r5, [sp, #0x10]          ; 0224E644 b051cde1
	bl       ImageLoad                ; 0224E648 b6e6f8eb
	mov      r7, #2                   ; 0224E64C 0270a0e3
	mov      r4, #1                   ; 0224E650 0140a0e3
	add      r0, sp, #0x12            ; 0224E654 12008de2
	str      r5, [sp]                 ; 0224E658 00508de5
	str      r0, [sp, #4]             ; 0224E65C 04008de5
	add      r8, sp, #0xe             ; 0224E660 0e808de2
	mov      r0, r4                   ; 0224E664 0400a0e1
	mov      r1, r7                   ; 0224E668 0710a0e1
	mov      r2, sb                   ; 0224E66C 0920a0e1
	mov      r3, r5                   ; 0224E670 0530a0e1
	str      r8, [sp, #8]             ; 0224E674 08808de5
	bl       Sub_02087A48             ; 0224E678 f2e4f8eb
	mov      r0, sb                   ; 0224E67C 0900a0e1
	bl       Sub_020881FC             ; 0224E680 dde6f8eb
	mov      r0, #5                   ; 0224E684 0500a0e3
	str      r0, [sp, #0x2c]          ; 0224E688 2c008de5
	mov      r0, #3                   ; 0224E68C 0300a0e3
	str      r0, [sp, #0x30]          ; 0224E690 30008de5
	rsb      r0, r0, #0x1e0           ; 0224E694 1e0e60e2
	str      r0, [sp, #0x38]          ; 0224E698 38008de5
	mov      r0, #0x11                ; 0224E69C 1100a0e3
	strh     r0, [sp, #0x3c]          ; 0224E6A0 bc03cde1
	ldr      r0, [r6]                 ; 0224E6A4 000096e5
	strh     r7, [sp, #0x3e]          ; 0224E6A8 be73cde1
	mov      r7, #0xf                 ; 0224E6AC 0f70a0e3
	add      r1, sp, #0x1c            ; 0224E6B0 1c108de2
	add      r0, r0, #0xc0            ; 0224E6B4 c00080e2
	str      r4, [sp, #0x1c]          ; 0224E6B8 1c408de5
	str      r4, [sp, #0x20]          ; 0224E6BC 20408de5
	str      r5, [sp, #0x24]          ; 0224E6C0 24508de5
	str      r4, [sp, #0x28]          ; 0224E6C4 28408de5
	str      r5, [sp, #0x34]          ; 0224E6C8 34508de5
	strh     r4, [sp, #0x42]          ; 0224E6CC b244cde1
	strh     r5, [sp, #0x44]          ; 0224E6D0 b454cde1
	strh     r7, [sp, #0x40]          ; 0224E6D4 b074cde1
	bl       Thunk_02088E5C           ; 0224E6D8 dfe9f8eb
	ldr      r0, [r6]                 ; 0224E6DC 000096e5
	sub      r8, r7, #0x10            ; 0224E6E0 108047e2
	add      r0, r0, #0x100           ; 0224E6E4 010c80e2
	strh     r4, [r0, #0x10]          ; 0224E6E8 b041c0e1
	ldr      r4, [r6]                 ; 0224E6EC 004096e5
	; string "Money"
	ldr      r2, [pc, #0x1b8]         ; 0224E6F0 b8219fe5
	str      r8, [sp]                 ; 0224E6F4 00808de5
	str      r2, [sp, #4]             ; 0224E6F8 04208de5
	mov      r1, #0x10                ; 0224E6FC 1010a0e3
	add      r0, r4, #0xc0            ; 0224E700 c00084e2
	mov      r2, r5                   ; 0224E704 0520a0e1
	mov      r3, r5                   ; 0224E708 0530a0e1
	bl       CanvasDrawText           ; 0224E70C daeaf8eb
	add      r0, r4, #0xc0            ; 0224E710 c00084e2
	bl       CanvasUpload             ; 0224E714 e2eaf8eb
	ldr      r7, [pc, #0x194]         ; 0224E718 94719fe5
	mov      r1, r5                   ; 0224E71C 0510a0e1
	mov      r0, r7                   ; 0224E720 0700a0e1
	mov      r2, #0x14                ; 0224E724 1420a0e3
	bl       MiCpuFill8               ; 0224E728 16e6f6eb
	bl       BitsGet                  ; 0224E72C 3d7cf9eb
	mov      r1, r7                   ; 0224E730 0710a0e1
	bl       Sub_02093420             ; 0224E734 3913f9eb
	ldr      r4, [r6]                 ; 0224E738 004096e5
	mov      r1, #0x48                ; 0224E73C 4810a0e3
	str      r8, [sp]                 ; 0224E740 00808de5
	add      r0, r4, #0xc0            ; 0224E744 c00084e2
	mov      r2, r5                   ; 0224E748 0520a0e1
	mov      r3, r5                   ; 0224E74C 0530a0e1
	str      r7, [sp, #4]             ; 0224E750 04708de5
	bl       CanvasDrawText           ; 0224E754 c8eaf8eb
	add      r0, r4, #0xc0            ; 0224E758 c00084e2
	bl       CanvasUpload             ; 0224E75C d0eaf8eb
	ldr      r1, [r6]                 ; 0224E760 001096e5
	add      sp, sp, #0x4c            ; 0224E764 4cd08de2
	ldrsh    r0, [r1, #0xbc]          ; 0224E768 fc0bd1e1
	add      r0, r0, #1               ; 0224E76C 010080e2
	strh     r0, [r1, #0xbc]          ; 0224E770 bc0bc1e1
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0224E774 f083bde8
.loc_0224E778:
	cmp      r0, #2                   ; 0224E778 020050e3
	bne      .loc_0224E7A4            ; 0224E77C 0800001a
	; func pointer
	ldr      r0, [pc, #0x130]         ; 0224E780 30019fe5
	add      r1, sp, #0xc             ; 0224E784 0c108de2
	strh     r5, [sp, #0xc]           ; 0224E788 bc50cde1
	bl       CacheMpu_02079258        ; 0224E78C b1aaf8eb
	ldr      r0, [r6]                 ; 0224E790 000096e5
	mov      r1, #0xa                 ; 0224E794 0a10a0e3
	strh     r1, [r0, #0xbc]          ; 0224E798 bc1bc0e1
	add      sp, sp, #0x4c            ; 0224E79C 4cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0224E7A0 f083bde8
.loc_0224E7A4:
	cmp      r0, #0xa                 ; 0224E7A4 0a0050e3
	addeq    sp, sp, #0x4c            ; 0224E7A8 4cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 0224E7AC f083bd08
	cmp      r0, #0xb                 ; 0224E7B0 0b0050e3
	bne      .loc_0224E7FC            ; 0224E7B4 1000001a
	add      r0, r1, #0x100           ; 0224E7B8 010c81e2
	ldrsh    r0, [r0, #0x10]          ; 0224E7BC f001d0e1
	cmp      r0, #0                   ; 0224E7C0 000050e3
	beq      .loc_0224E7E8            ; 0224E7C4 0700000a
	add      r0, r1, #0xc0            ; 0224E7C8 c00081e2
	bl       CanvasClear              ; 0224E7CC bfeaf8eb
	ldr      r0, [r6]                 ; 0224E7D0 000096e5
	add      r0, r0, #0xc0            ; 0224E7D4 c00080e2
	bl       GfxResourceFree          ; 0224E7D8 8eeaf8eb
	ldr      r0, [r6]                 ; 0224E7DC 000096e5
	add      r0, r0, #0x100           ; 0224E7E0 010c80e2
	strh     r5, [r0, #0x10]          ; 0224E7E4 b051c0e1
.loc_0224E7E8:
	ldr      r0, [pc, #0xbc]          ; 0224E7E8 bc009fe5
	add      sp, sp, #0x4c            ; 0224E7EC 4cd08de2
	ldr      r0, [r0]                 ; 0224E7F0 000090e5
	strh     r5, [r0, #0xbc]          ; 0224E7F4 bc5bc0e1
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0224E7F8 f083bde8
.loc_0224E7FC:
	cmp      r0, #0xc                 ; 0224E7FC 0c0050e3
	addne    sp, sp, #0x4c            ; 0224E800 4cd08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 0224E804 f083bd18
	add      r0, r1, #0xc0            ; 0224E808 c00081e2
	bl       CanvasClear              ; 0224E80C afeaf8eb
	ldr      r4, [r6]                 ; 0224E810 004096e5
	mvn      r8, #0                   ; 0224E814 0080e0e3
	; string "Money"
	ldr      r7, [pc, #0x9c]          ; 0224E818 9c709fe5
	str      r8, [sp]                 ; 0224E81C 00808de5
	mov      r2, r5                   ; 0224E820 0520a0e1
	mov      r3, r5                   ; 0224E824 0530a0e1
	add      r0, r4, #0xc0            ; 0224E828 c00084e2
	mov      r1, #0x10                ; 0224E82C 1010a0e3
	str      r7, [sp, #4]             ; 0224E830 04708de5
	bl       CanvasDrawText           ; 0224E834 90eaf8eb
	add      r0, r4, #0xc0            ; 0224E838 c00084e2
	bl       CanvasUpload             ; 0224E83C 98eaf8eb
	ldr      r7, [pc, #0x6c]          ; 0224E840 6c709fe5
	mov      r1, r5                   ; 0224E844 0510a0e1
	mov      r0, r7                   ; 0224E848 0700a0e1
	mov      r2, #0x14                ; 0224E84C 1420a0e3
	bl       MiCpuFill8               ; 0224E850 cce5f6eb
	bl       BitsGet                  ; 0224E854 f37bf9eb
	mov      r1, r7                   ; 0224E858 0710a0e1
	bl       Sub_02093420             ; 0224E85C ef12f9eb
	ldr      r4, [r6]                 ; 0224E860 004096e5
	mov      r1, #0x48                ; 0224E864 4810a0e3
	str      r8, [sp]                 ; 0224E868 00808de5
	add      r0, r4, #0xc0            ; 0224E86C c00084e2
	mov      r2, r5                   ; 0224E870 0520a0e1
	mov      r3, r5                   ; 0224E874 0530a0e1
	str      r7, [sp, #4]             ; 0224E878 04708de5
	bl       CanvasDrawText           ; 0224E87C 7eeaf8eb
	add      r0, r4, #0xc0            ; 0224E880 c00084e2
	bl       CanvasUpload             ; 0224E884 86eaf8eb
	; func pointer
	ldr      r0, [pc, #0x28]          ; 0224E888 28009fe5
	add      r1, sp, #0xc             ; 0224E88C 0c108de2
	strh     r5, [sp, #0xc]           ; 0224E890 bc50cde1
	bl       CacheMpu_02079258        ; 0224E894 6faaf8eb
	ldr      r0, [r6]                 ; 0224E898 000096e5
	mov      r1, #2                   ; 0224E89C 0210a0e3
	strh     r1, [r0, #0xbc]          ; 0224E8A0 bc1bc0e1
	add      sp, sp, #0x4c            ; 0224E8A4 4cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0224E8A8 f083bde8
	.word    0x02263D90          ; 0224E8AC
	; ptr to string "Money"
	.word    0x022611B4          ; 0224E8B0
	.word    0x02263DD4          ; 0224E8B4
	; func pointer -> Memcpy_0224E8C0
	.word    0x0224E8C0          ; 0224E8B8
	; ptr to string "Money"
	.word    0x022611C0          ; 0224E8BC


Memcpy_0224E8C0::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224E8C0, 0x58 bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224E8C0 38402de9
	bl       Display_02002024         ; 0224E8C4 d6cdf6eb
	mov      r5, #0x15                ; 0224E8C8 1550a0e3
	mov      lr, #0                   ; 0224E8CC 00e0a0e3
.loc_0224E8D0:
	mov      r4, lr                   ; 0224E8D0 0e40a0e1
	add      ip, r0, r5, lsl #6       ; 0224E8D4 05c380e0
.loc_0224E8D8:
	lsl      r3, r4, #1               ; 0224E8D8 8430a0e1
	add      r1, r4, #1               ; 0224E8DC 011084e2
	add      r2, ip, r4, lsl #1       ; 0224E8E0 84208ce0
	lsl      r1, r1, #0x10            ; 0224E8E4 0118a0e1
	asr      r4, r1, #0x10            ; 0224E8E8 4148a0e1
	ldrh     r3, [r3, ip]             ; 0224E8EC bc3093e1
	add      r1, r2, #0x800           ; 0224E8F0 021b82e2
	cmp      r4, #0x20                ; 0224E8F4 200054e3
	strh     r3, [r1]                 ; 0224E8F8 b030c1e1
	blt      .loc_0224E8D8            ; 0224E8FC f5ffffba
	add      r1, r5, #1               ; 0224E900 011085e2
	lsl      r1, r1, #0x10            ; 0224E904 0118a0e1
	asr      r5, r1, #0x10            ; 0224E908 4158a0e1
	cmp      r5, #0x17                ; 0224E90C 170055e3
	blt      .loc_0224E8D0            ; 0224E910 eeffffba
	pop      {r3, r4, r5, pc}         ; 0224E914 3880bde8


Sub_0224E918::
; Leaf function (calls nothing)
; arm at 0x0224E918, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 0224E918 14009fe5
	ldr      r1, [r0]                 ; 0224E91C 001090e5
	ldrsh    r0, [r1, #0xa8]          ; 0224E920 f80ad1e1
	cmp      r0, #0                   ; 0224E924 000050e3
	moveq    r0, #1                   ; 0224E928 0100a003
	strheq   r0, [r1, #0xa8]          ; 0224E92C b80ac101
	bx       lr                       ; 0224E930 1eff2fe1
	.word    0x02263D90          ; 0224E934


Sub_0224E938::
; Leaf function (calls nothing)
; arm at 0x0224E938, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 0224E938 14009fe5
	ldr      r1, [r0]                 ; 0224E93C 001090e5
	ldrsh    r0, [r1, #0xa8]          ; 0224E940 f80ad1e1
	cmp      r0, #3                   ; 0224E944 030050e3
	addeq    r0, r0, #1               ; 0224E948 01008002
	strheq   r0, [r1, #0xa8]          ; 0224E94C b80ac101
	bx       lr                       ; 0224E950 1eff2fe1
	.word    0x02263D90          ; 0224E954


Sub_0224E958::
; Leaf function (calls nothing)
; arm at 0x0224E958, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 0224E958 14009fe5
	ldr      r1, [r0]                 ; 0224E95C 001090e5
	ldrsh    r0, [r1, #0xaa]          ; 0224E960 fa0ad1e1
	cmp      r0, #0                   ; 0224E964 000050e3
	moveq    r0, #1                   ; 0224E968 0100a003
	strheq   r0, [r1, #0xaa]          ; 0224E96C ba0ac101
	bx       lr                       ; 0224E970 1eff2fe1
	.word    0x02263D90          ; 0224E974


Sub_0224E978::
; Leaf function (calls nothing)
; arm at 0x0224E978, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 0224E978 14009fe5
	ldr      r1, [r0]                 ; 0224E97C 001090e5
	ldrsh    r0, [r1, #0xaa]          ; 0224E980 fa0ad1e1
	cmp      r0, #3                   ; 0224E984 030050e3
	addeq    r0, r0, #1               ; 0224E988 01008002
	strheq   r0, [r1, #0xaa]          ; 0224E98C ba0ac101
	bx       lr                       ; 0224E990 1eff2fe1
	.word    0x02263D90          ; 0224E994


Sub_0224E998::
; Leaf function (calls nothing)
; arm at 0x0224E998, 0x34 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x24]          ; 0224E998 24209fe5
	mov      r0, #0                   ; 0224E99C 0000a0e3
	ldr      r3, [r2]                 ; 0224E9A0 003092e5
	; func pointer
	ldr      ip, [pc, #0x1c]          ; 0224E9A4 1cc09fe5
	strh     r0, [r3, #0xa8]          ; 0224E9A8 b80ac3e1
	ldr      r3, [r2]                 ; 0224E9AC 003092e5
	mov      r1, #1                   ; 0224E9B0 0110a0e3
	strh     r0, [r3, #0xaa]          ; 0224E9B4 ba0ac3e1
	ldr      r2, [r2]                 ; 0224E9B8 002092e5
	add      r2, r2, #0xac            ; 0224E9BC ac2082e2
	bx       ip                       ; 0224E9C0 1cff2fe1
	.word    0x02263D90          ; 0224E9C4
	; func pointer -> Memset_0224D858
	.word    0x0224D858          ; 0224E9C8


Sub_0224E9CC::
; Leaf function (calls nothing)
; arm at 0x0224E9CC, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x14]          ; 0224E9CC 14109fe5
	; func pointer
	ldr      ip, [pc, #0x14]          ; 0224E9D0 14c09fe5
	ldr      r2, [r1]                 ; 0224E9D4 002091e5
	mov      r0, #0                   ; 0224E9D8 0000a0e3
	mov      r1, #1                   ; 0224E9DC 0110a0e3
	add      r2, r2, #0xac            ; 0224E9E0 ac2082e2
	bx       ip                       ; 0224E9E4 1cff2fe1
	.word    0x02263D90          ; 0224E9E8
	; func pointer -> Memcpy_0224D8D8
	.word    0x0224D8D8          ; 0224E9EC


Sub_0224E9F0::
; General logic (not yet identified)
; arm at 0x0224E9F0, 0x188 bytes
; calls: Sub_0224D880
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0224E9F0 30402de9
	sub      sp, sp, #0x2c            ; 0224E9F4 2cd04de2
	ldr      r4, [pc, #0x174]         ; 0224E9F8 74419fe5
	ldr      ip, [r4]                 ; 0224E9FC 00c094e5
	ldrsh    r0, [ip, #0xa8]          ; 0224EA00 f80adce1
	cmp      r0, #1                   ; 0224EA04 010050e3
	bne      .loc_0224EA80            ; 0224EA08 1c00001a
	ldr      r0, [ip, #0xac]          ; 0224EA0C ac009ce5
	cmn      r0, #1                   ; 0224EA10 010070e3
	bne      .loc_0224EA60            ; 0224EA14 1100001a
	mov      r1, #8                   ; 0224EA18 0810a0e3
	mov      r4, #0x61                ; 0224EA1C 6140a0e3
	mov      r3, #0x32                ; 0224EA20 3230a0e3
	mov      r2, #2                   ; 0224EA24 0220a0e3
	mov      r0, #0xac                ; 0224EA28 ac00a0e3
	str      r4, [sp, #8]             ; 0224EA2C 08408de5
	strb     r3, [sp, #0x20]          ; 0224EA30 2030cde5
	strb     r2, [sp, #0x21]          ; 0224EA34 2120cde5
	str      r1, [sp, #0xc]           ; 0224EA38 0c108de5
	str      r0, [sp, #0x10]          ; 0224EA3C 10008de5
	mov      r2, #0                   ; 0224EA40 0020a0e3
	add      r4, sp, #8               ; 0224EA44 08408de2
	add      r0, ip, #0xac            ; 0224EA48 ac008ce2
	add      r1, r1, #0xba0           ; 0224EA4C ba1e81e2
	mov      r3, #0xa                 ; 0224EA50 0a30a0e3
	stm      sp, {r2, r4}             ; 0224EA54 14008de8
	bl       Sub_0224D880             ; 0224EA58 88fbffeb
	b        .loc_0224EA6C            ; 0224EA5C 020000ea
.loc_0224EA60:
	add      r0, ip, #0xac            ; 0224EA60 ac008ce2
	mov      r1, #1                   ; 0224EA64 0110a0e3
	bl       UiObjSetFlag2            ; 0224EA68 bdeff9eb
.loc_0224EA6C:
	ldr      r0, [pc, #0x100]         ; 0224EA6C 00019fe5
	mov      r1, #3                   ; 0224EA70 0310a0e3
	ldr      r0, [r0]                 ; 0224EA74 000090e5
	strh     r1, [r0, #0xa8]          ; 0224EA78 b81ac0e1
	b        .loc_0224EAA8            ; 0224EA7C 090000ea
.loc_0224EA80:
	cmp      r0, #3                   ; 0224EA80 030050e3
	beq      .loc_0224EAA8            ; 0224EA84 0700000a
	cmp      r0, #4                   ; 0224EA88 040050e3
	bne      .loc_0224EAA8            ; 0224EA8C 0500001a
	mov      r5, #0                   ; 0224EA90 0050a0e3
	mov      r1, r5                   ; 0224EA94 0510a0e1
	add      r0, ip, #0xac            ; 0224EA98 ac008ce2
	bl       UiObjSetFlag2            ; 0224EA9C b0eff9eb
	ldr      r0, [r4]                 ; 0224EAA0 000094e5
	strh     r5, [r0, #0xa8]          ; 0224EAA4 b85ac0e1
.loc_0224EAA8:
	ldr      r4, [pc, #0xc4]          ; 0224EAA8 c4409fe5
	ldr      r0, [r4]                 ; 0224EAAC 000094e5
	ldrsh    r1, [r0, #0xaa]          ; 0224EAB0 fa1ad0e1
	cmp      r1, #1                   ; 0224EAB4 010051e3
	bne      .loc_0224EB3C            ; 0224EAB8 1f00001a
	ldr      r1, [r0, #0xb0]          ; 0224EABC b01090e5
	cmn      r1, #1                   ; 0224EAC0 010071e3
	bne      .loc_0224EB18            ; 0224EAC4 1300001a
	mov      r3, #0x48                ; 0224EAC8 4830a0e3
	mov      ip, #0x65                ; 0224EACC 65c0a0e3
	mov      r5, #0x32                ; 0224EAD0 3250a0e3
	mov      r4, #2                   ; 0224EAD4 0240a0e3
	mov      r2, #1                   ; 0224EAD8 0120a0e3
	mov      r1, #0xac                ; 0224EADC ac10a0e3
	strb     r4, [sp, #0x21]          ; 0224EAE0 2140cde5
	str      r2, [sp, #0x18]          ; 0224EAE4 18208de5
	str      r1, [sp, #0x10]          ; 0224EAE8 10108de5
	str      ip, [sp, #8]             ; 0224EAEC 08c08de5
	strb     r5, [sp, #0x20]          ; 0224EAF0 2050cde5
	str      r3, [sp, #0xc]           ; 0224EAF4 0c308de5
	add      r1, r3, #0xb60           ; 0224EAF8 b61e83e2
	mov      r2, #0                   ; 0224EAFC 0020a0e3
	add      r4, sp, #8               ; 0224EB00 08408de2
	add      r0, r0, #0xb0            ; 0224EB04 b00080e2
	mov      r3, #0xa                 ; 0224EB08 0a30a0e3
	stm      sp, {r2, r4}             ; 0224EB0C 14008de8
	bl       Sub_0224D880             ; 0224EB10 5afbffeb
	b        .loc_0224EB24            ; 0224EB14 020000ea
.loc_0224EB18:
	add      r0, r0, #0xb0            ; 0224EB18 b00080e2
	mov      r1, #1                   ; 0224EB1C 0110a0e3
	bl       UiObjSetFlag2            ; 0224EB20 8feff9eb
.loc_0224EB24:
	ldr      r0, [pc, #0x48]          ; 0224EB24 48009fe5
	mov      r1, #3                   ; 0224EB28 0310a0e3
	ldr      r0, [r0]                 ; 0224EB2C 000090e5
	add      sp, sp, #0x2c            ; 0224EB30 2cd08de2
	strh     r1, [r0, #0xaa]          ; 0224EB34 ba1ac0e1
	pop      {r4, r5, pc}             ; 0224EB38 3080bde8
.loc_0224EB3C:
	cmp      r1, #3                   ; 0224EB3C 030051e3
	addeq    sp, sp, #0x2c            ; 0224EB40 2cd08d02
	popeq    {r4, r5, pc}             ; 0224EB44 3080bd08
	cmp      r1, #4                   ; 0224EB48 040051e3
	addne    sp, sp, #0x2c            ; 0224EB4C 2cd08d12
	popne    {r4, r5, pc}             ; 0224EB50 3080bd18
	mov      r5, #0                   ; 0224EB54 0050a0e3
	mov      r1, r5                   ; 0224EB58 0510a0e1
	add      r0, r0, #0xb0            ; 0224EB5C b00080e2
	bl       UiObjSetFlag2            ; 0224EB60 7feff9eb
	ldr      r0, [r4]                 ; 0224EB64 000094e5
	strh     r5, [r0, #0xaa]          ; 0224EB68 ba5ac0e1
	add      sp, sp, #0x2c            ; 0224EB6C 2cd08de2
	pop      {r4, r5, pc}             ; 0224EB70 3080bde8
	.word    0x02263D90          ; 0224EB74


Sub_0224EB78::
; General logic (not yet identified)
; arm at 0x0224EB78, 0x54 bytes
; calls: Sub_0224EBDC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224EB78 38402de9
	mov      r5, r0                   ; 0224EB7C 0050a0e1
	; func pointer
	ldr      r0, [pc, #0x34]          ; 0224EB80 34009fe5
	ldr      r1, [pc, #0x34]          ; 0224EB84 34109fe5
	bl       TaskCreate               ; 0224EB88 27a9f8eb
	ldr      r4, [pc, #0x30]          ; 0224EB8C 30409fe5
	; func pointer
	ldr      r1, [pc, #0x30]          ; 0224EB90 30109fe5
	str      r0, [r4]                 ; 0224EB94 000084e5
	str      r1, [r0, #0x10]          ; 0224EB98 101080e5
	mov      r0, #8                   ; 0224EB9C 0800a0e3
	bl       ModeChange               ; 0224EBA0 d9d3f8eb
	bl       Sub_0224EBDC             ; 0224EBA4 0c0000eb
	ldr      r0, [r4]                 ; 0224EBA8 000094e5
	ldr      r0, [r0, #0x20]          ; 0224EBAC 200090e5
	add      r0, r0, #0x200           ; 0224EBB0 020c80e2
	strh     r5, [r0, #0x2e]          ; 0224EBB4 be52c0e1
	pop      {r3, r4, r5, pc}         ; 0224EBB8 3880bde8
	; func pointer -> Sub_0224ECF4
	.word    0x0224ECF4          ; 0224EBBC
	.word    0x00000203          ; 0224EBC0
	.word    0x02263DE8          ; 0224EBC4
	; func pointer -> Sub_0224EC90
	.word    0x0224EC90          ; 0224EBC8


Thunk_0224EBCC::
; Thunk/veneer: forwards control to another routine
; arm at 0x0224EBCC, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0224EBCC 04009fe5
	ldr      r0, [r0, #4]             ; 0224EBD0 040090e5
	bx       lr                       ; 0224EBD4 1eff2fe1
	.word    0x02263DE8          ; 0224EBD8


Sub_0224EBDC::
; General logic (not yet identified)
; arm at 0x0224EBDC, 0xB4 bytes
; calls: Sub_0224D678, Sub_022529D8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0224EBDC 70402de9
	ldr      r0, [pc, #0x98]          ; 0224EBE0 98009fe5
	ldr      r4, [pc, #0x98]          ; 0224EBE4 98409fe5
	ldr      r2, [r0]                 ; 0224EBE8 002090e5
	mov      r3, #0x64                ; 0224EBEC 6430a0e3
	mov      r1, r4                   ; 0224EBF0 0410a0e1
	mov      r0, #0                   ; 0224EBF4 0000a0e3
	str      r3, [r2, #0x1c]          ; 0224EBF8 1c3082e5
	bl       Sub_0207EC24             ; 0224EBFC 08c0f8eb
	mov      r1, r4                   ; 0224EC00 0410a0e1
	mov      r0, #1                   ; 0224EC04 0100a0e3
	bl       Sub_0207EC24             ; 0224EC08 05c0f8eb
	ldr      r0, [pc, #0x74]          ; 0224EC0C 74009fe5
	ldr      r1, [pc, #0x74]          ; 0224EC10 74109fe5
	ldr      r0, [r0]                 ; 0224EC14 000090e5
	mov      r2, #4                   ; 0224EC18 0420a0e3
	bl       HeapAlloc                ; 0224EC1C aa66f7eb
	movs     r6, r0                   ; 0224EC20 0060b0e1
	beq      .loc_0224EC2C            ; 0224EC24 0000000a
	bl       AllocCountInc            ; 0224EC28 3aadf8eb
.loc_0224EC2C:
	ldr      r4, [pc, #0x4c]          ; 0224EC2C 4c409fe5
	mov      r5, #0                   ; 0224EC30 0050a0e3
	ldr      r0, [r4]                 ; 0224EC34 000094e5
	ldr      r2, [pc, #0x4c]          ; 0224EC38 4c209fe5
	str      r6, [r0, #0x20]          ; 0224EC3C 206080e5
	ldr      r0, [r4]                 ; 0224EC40 000094e5
	mov      r1, r5                   ; 0224EC44 0510a0e1
	ldr      r0, [r0, #0x20]          ; 0224EC48 200090e5
	bl       MiCpuFill8               ; 0224EC4C cde4f6eb
	mov      r0, r5                   ; 0224EC50 0500a0e1
	bl       ResourceRefAcquire       ; 0224EC54 34e8f8eb
	mov      r0, #6                   ; 0224EC58 0600a0e3
	bl       ResourceRefAcquire       ; 0224EC5C 32e8f8eb
	bl       Sub_0224D678             ; 0224EC60 84faffeb
	mov      r0, r5                   ; 0224EC64 0500a0e1
	bl       MusicPlay                ; 0224EC68 dcf4f8eb
	mov      r0, #1                   ; 0224EC6C 0100a0e3
	str      r0, [r4, #4]             ; 0224EC70 040084e5
	bl       Sub_022529D8             ; 0224EC74 570f00eb
	bl       Sub_020E2718             ; 0224EC78 a64efaeb
	pop      {r4, r5, r6, pc}         ; 0224EC7C 7080bde8
	.word    0x02263DE8          ; 0224EC80
	.word    0x00007FFF          ; 0224EC84
	.word    0x02173614          ; 0224EC88
	.word    0x00009048          ; 0224EC8C


Sub_0224EC90::
; General logic (not yet identified)
; arm at 0x0224EC90, 0x64 bytes
; calls: Sub_0224D7D4, Thunk_022529F4
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0224EC90 10402de9
	bl       Sub_020E2754             ; 0224EC94 ae4efaeb
	bl       Sub_0224D7D4             ; 0224EC98 cdfaffeb
	ldr      r0, [pc, #0x48]          ; 0224EC9C 48009fe5
	ldr      r0, [r0]                 ; 0224ECA0 000090e5
	ldr      r4, [r0, #0x20]          ; 0224ECA4 204090e5
	cmp      r4, #0                   ; 0224ECA8 000054e3
	beq      .loc_0224ECB4            ; 0224ECAC 0000000a
	bl       AllocCountDec            ; 0224ECB0 1eadf8eb
.loc_0224ECB4:
	ldr      r0, [pc, #0x34]          ; 0224ECB4 34009fe5
	mov      r1, r4                   ; 0224ECB8 0410a0e1
	ldr      r0, [r0]                 ; 0224ECBC 000090e5
	bl       HeapFree                 ; 0224ECC0 8d66f7eb
	bl       Thunk_022529F4           ; 0224ECC4 4a0f00eb
	bl       Display_02083B54         ; 0224ECC8 a1d3f8eb
	mov      r0, #6                   ; 0224ECCC 0600a0e3
	bl       ResourceRefRelease       ; 0224ECD0 33e8f8eb
	mov      r4, #0                   ; 0224ECD4 0040a0e3
	mov      r0, r4                   ; 0224ECD8 0400a0e1
	bl       ResourceRefRelease       ; 0224ECDC 30e8f8eb
	ldr      r0, [pc, #4]             ; 0224ECE0 04009fe5
	str      r4, [r0, #4]             ; 0224ECE4 044080e5
	pop      {r4, pc}                 ; 0224ECE8 1080bde8
	.word    0x02263DE8          ; 0224ECEC
	.word    0x02173614          ; 0224ECF0


Sub_0224ECF4::
; General logic (not yet identified)
; arm at 0x0224ECF4, 0x34 bytes
; calls: Sub_0224ED28, Sub_0224D820
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0224ECF4 10402de9
	ldr      r4, [pc, #0x24]          ; 0224ECF8 24409fe5
	ldr      r0, [r4]                 ; 0224ECFC 000094e5
	bl       Sub_0224ED28             ; 0224ED00 080000eb
	bl       Sub_0224D820             ; 0224ED04 c5faffeb
	ldr      r0, [r4]                 ; 0224ED08 000094e5
	ldr      r0, [r0, #0x1c]          ; 0224ED0C 1c0090e5
	cmp      r0, #0                   ; 0224ED10 000050e3
	popne    {r4, pc}                 ; 0224ED14 1080bd18
	bl       TaskGetCurrent           ; 0224ED18 08a9f8eb
	bl       TaskDelete               ; 0224ED1C fda8f8eb
	pop      {r4, pc}                 ; 0224ED20 1080bde8
	.word    0x02263DE8          ; 0224ED24


Sub_0224ED28::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224ED28, 0x19C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0224ED28 f04f2de9
	sub      sp, sp, #0x7c            ; 0224ED2C 7cd04de2
	; ptr 0x02260A38
	ldr      r5, [pc, #0xb58]         ; 0224ED30 585b9fe5
	add      r3, sp, #0x6c            ; 0224ED34 6c308de2
	mov      r4, r0                   ; 0224ED38 0040a0e1
	mov      r2, #4                   ; 0224ED3C 0420a0e3
.loc_0224ED40:
	ldrh     r0, [r5, #2]             ; 0224ED40 b200d5e1
	ldrh     r1, [r5], #4             ; 0224ED44 b410d5e0
	subs     r2, r2, #1               ; 0224ED48 012052e2
	strh     r0, [r3, #2]             ; 0224ED4C b200c3e1
	strh     r1, [r3], #4             ; 0224ED50 b410c3e0
	bne      .loc_0224ED40            ; 0224ED54 f9ffff1a
	bl       PadGetHeld               ; 0224ED58 94adf8eb
	mov      r8, #0                   ; 0224ED5C 0080a0e3
	ldr      r1, [r4, #0x1c]          ; 0224ED60 1c1094e5
	ldr      r5, [pc, #0xb28]         ; 0224ED64 285b9fe5
	mov      sl, r0                   ; 0224ED68 00a0a0e1
	mov      sb, r8                   ; 0224ED6C 0890a0e1
	cmp      r1, r5                   ; 0224ED70 050051e1
	bgt      .loc_0224EFE4            ; 0224ED74 9a0000ca
	ldrge    r5, [pc, #0xb18]         ; 0224ED78 185b9fa5
	bge      .loc_02251ACC            ; 0224ED7C 520b00aa
	cmp      r1, #0x190               ; 0224ED80 190e51e3
	bgt      .loc_0224EEA0            ; 0224ED84 450000ca
	bge      .loc_022500D0            ; 0224ED88 d00400aa
	sub      r0, r5, #0xcb            ; 0224ED8C cb0045e2
	cmp      r1, r0                   ; 0224ED90 000051e1
	mov      sl, #3                   ; 0224ED94 03a0a0e3
	mov      r7, #1                   ; 0224ED98 0170a0e3
	ldr      r6, [pc, #0xaf4]         ; 0224ED9C f46a9fe5
	bgt      .loc_0224EE4C            ; 0224EDA0 290000ca
	sub      r0, r5, #0xd4            ; 0224EDA4 d40045e2
	subs     r0, r1, r0               ; 0224EDA8 000051e0
	mov      fp, sl                   ; 0224EDAC 0ab0a0e1
	addpl    pc, pc, r0, lsl #2       ; 0224EDB0 00f18f50
	b        .loc_0224EDE0            ; 0224EDB4 090000ea
.loc_0224EDB8:
	b        .loc_0224F620            ; 0224EDB8 180200ea
.loc_0224EDBC:
	b        .loc_0224F6AC            ; 0224EDBC 3a0200ea
.loc_0224EDC0:
	b        .loc_0224F774            ; 0224EDC0 6b0200ea
.loc_0224EDC4:
	b        .loc_0224F80C            ; 0224EDC4 900200ea
.loc_0224EDC8:
	b        .loc_0225266C            ; 0224EDC8 270e00ea
.loc_0224EDCC:
	b        .loc_0225266C            ; 0224EDCC 260e00ea
.loc_0224EDD0:
	b        .loc_0225266C            ; 0224EDD0 250e00ea
.loc_0224EDD4:
	b        .loc_0225266C            ; 0224EDD4 240e00ea
.loc_0224EDD8:
	b        .loc_0225266C            ; 0224EDD8 230e00ea
.loc_0224EDDC:
	b        .loc_0224F848            ; 0224EDDC 990200ea
.loc_0224EDE0:
	cmp      r1, #0xc8                ; 0224EDE0 c80051e3
	mov      sl, #8                   ; 0224EDE4 08a0a0e3
	mov      r8, #7                   ; 0224EDE8 0780a0e3
	mov      r5, #0x12c               ; 0224EDEC 4b5fa0e3
	bgt      .loc_0224EE28            ; 0224EDF0 0c0000ca
	cmp      r1, #0xc8                ; 0224EDF4 c80051e3
	bge      .loc_0224F2D0            ; 0224EDF8 340100aa
	cmp      r1, #0x65                ; 0224EDFC 650051e3
	addgt    sp, sp, #0x7c            ; 0224EE00 7cd08dc2
	popgt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224EE04 f08fbdc8
	cmp      r1, #0x64                ; 0224EE08 640051e3
	addlt    sp, sp, #0x7c            ; 0224EE0C 7cd08db2
	poplt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224EE10 f08fbdb8
	beq      .loc_0224F1CC            ; 0224EE14 ec00000a
	cmp      r1, #0x65                ; 0224EE18 650051e3
	beq      .loc_0224F244            ; 0224EE1C 0801000a
	add      sp, sp, #0x7c            ; 0224EE20 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224EE24 f08fbde8
.loc_0224EE28:
	cmp      r1, #0xc9                ; 0224EE28 c90051e3
	bgt      .loc_0224EE3C            ; 0224EE2C 020000ca
	beq      .loc_0224F31C            ; 0224EE30 3901000a
	add      sp, sp, #0x7c            ; 0224EE34 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224EE38 f08fbde8
.loc_0224EE3C:
	cmp      r1, #0x12c               ; 0224EE3C 4b0f51e3
	beq      .loc_0224F334            ; 0224EE40 3b01000a
	add      sp, sp, #0x7c            ; 0224EE44 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224EE48 f08fbde8
.loc_0224EE4C:
	sub      r0, r5, #0xc0            ; 0224EE4C c00045e2
	cmp      r1, r0                   ; 0224EE50 000051e1
	mov      r7, #0x12c               ; 0224EE54 4b7fa0e3
	bgt      .loc_0224EE74            ; 0224EE58 050000ca
	cmp      r1, r0                   ; 0224EE5C 000051e1
	bge      .loc_0224FF30            ; 0224EE60 320400aa
	cmp      r1, #0x140               ; 0224EE64 050d51e3
	beq      .loc_0224FF14            ; 0224EE68 2904000a
	add      sp, sp, #0x7c            ; 0224EE6C 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224EE70 f08fbde8
.loc_0224EE74:
	sub      r0, r5, #0xbf            ; 0224EE74 bf0045e2
	cmp      r1, r0                   ; 0224EE78 000051e1
	bgt      .loc_0224EE8C            ; 0224EE7C 020000ca
	beq      .loc_0224FF8C            ; 0224EE80 4104000a
	add      sp, sp, #0x7c            ; 0224EE84 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224EE88 f08fbde8
.loc_0224EE8C:
	sub      r0, r5, #0xbe            ; 0224EE8C be0045e2
	cmp      r1, r0                   ; 0224EE90 000051e1
	beq      .loc_022500A4            ; 0224EE94 8204000a
	add      sp, sp, #0x7c            ; 0224EE98 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224EE9C f08fbde8
.loc_0224EEA0:
	sub      r0, r5, #0x58            ; 0224EEA0 580045e2
	cmp      r1, r0                   ; 0224EEA4 000051e1
	ldr      r6, [pc, #0x9e8]         ; 0224EEA8 e8699fe5
	bgt      .loc_0224EF70            ; 0224EEAC 2f0000ca
	subs     r0, r1, #0x198           ; 0224EEB0 660f51e2
	mov      sl, #1                   ; 0224EEB4 01a0a0e3
	bmi      .loc_0224EF10            ; 0224EEB8 1400004a
	mov      r7, #0x190               ; 0224EEBC 197ea0e3
	add      pc, pc, r0, lsl #2       ; 0224EEC0 00f18fe0


Sub_0224EEC4::
; Uses multiply instructions
; Contains a loop
; arm at 0x0224EEC4, 0x37CC bytes
; calls: Sub_0224D464, Sub_0224E4C4, Sub_0224E918, Sub_0224D93C, Sub_02252A04, Sub_02252C38, Sub_0224CAC4, Sub_02252C68 ...
; called from 0 known site(s)
	.arm
	mov      r0, r0                   ; 0224EEC4 0000a0e1
.loc_0224EEC8:
	b        .loc_02250B9C            ; 0224EEC8 330700ea
.loc_0224EECC:
	b        .loc_0225266C            ; 0224EECC e60d00ea
.loc_0224EED0:
	b        .loc_02250BDC            ; 0224EED0 410700ea
.loc_0224EED4:
	b        .loc_02250C4C            ; 0224EED4 5c0700ea
.loc_0224EED8:
	b        .loc_02250D7C            ; 0224EED8 a70700ea
.loc_0224EEDC:
	b        .loc_02250E68            ; 0224EEDC e10700ea
.loc_0224EEE0:
	b        .loc_02250F54            ; 0224EEE0 1b0800ea
.loc_0224EEE4:
	b        .loc_02250FF4            ; 0224EEE4 420800ea
.loc_0224EEE8:
	b        .loc_0225266C            ; 0224EEE8 df0d00ea
.loc_0224EEEC:
	b        .loc_0225266C            ; 0224EEEC de0d00ea
.loc_0224EEF0:
	b        .loc_0225266C            ; 0224EEF0 dd0d00ea
.loc_0224EEF4:
	b        .loc_0225266C            ; 0224EEF4 dc0d00ea
.loc_0224EEF8:
	b        .loc_02251020            ; 0224EEF8 480800ea
.loc_0224EEFC:
	b        .loc_02251070            ; 0224EEFC 5b0800ea
.loc_0224EF00:
	b        .loc_022510FC            ; 0224EF00 7d0800ea
.loc_0224EF04:
	b        .loc_0225266C            ; 0224EF04 d80d00ea
.loc_0224EF08:
	b        .loc_0225266C            ; 0224EF08 d70d00ea
.loc_0224EF0C:
	b        .loc_0225115C            ; 0224EF0C 920800ea
.loc_0224EF10:
	ldr      r2, [pc, #0x984]         ; 0224EF10 84299fe5
	mov      r7, #0x190               ; 0224EF14 197ea0e3
	cmp      r1, r2                   ; 0224EF18 020051e1
	mov      r5, #3                   ; 0224EF1C 0350a0e3
	bgt      .loc_0224EF44            ; 0224EF20 070000ca
	cmp      r1, r2                   ; 0224EF24 020051e1
	mov      r7, #0x12c               ; 0224EF28 4b7fa0e3
	bge      .loc_02250818            ; 0224EF2C 390600aa
	sub      r0, r2, #4               ; 0224EF30 040042e2
	cmp      r1, r0                   ; 0224EF34 000051e1
	beq      .loc_022506C8            ; 0224EF38 e205000a
	add      sp, sp, #0x7c            ; 0224EF3C 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224EF40 f08fbde8
.loc_0224EF44:
	add      r0, r2, #1               ; 0224EF44 010082e2
	cmp      r1, r0                   ; 0224EF48 000051e1
	bgt      .loc_0224EF5C            ; 0224EF4C 020000ca
	beq      .loc_02250998            ; 0224EF50 9006000a
	add      sp, sp, #0x7c            ; 0224EF54 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224EF58 f08fbde8
.loc_0224EF5C:
	add      r0, r2, #2               ; 0224EF5C 020082e2
	cmp      r1, r0                   ; 0224EF60 000051e1
	beq      .loc_02250ADC            ; 0224EF64 dc06000a
	add      sp, sp, #0x7c            ; 0224EF68 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224EF6C f08fbde8
.loc_0224EF70:
	sub      r0, r5, #3               ; 0224EF70 030045e2
	cmp      r1, r0                   ; 0224EF74 000051e1
	bgt      .loc_0224EFB4            ; 0224EF78 0d0000ca
	movge    r7, #0x1f4               ; 0224EF7C 7d7fa0a3
	bge      .loc_0225170C            ; 0224EF80 e10900aa
	cmp      r1, #0x1f4               ; 0224EF84 7d0f51e3
	mov      fp, #6                   ; 0224EF88 06b0a0e3
	bgt      .loc_0224EFA0            ; 0224EF8C 030000ca
	cmp      r1, #0x1f4               ; 0224EF90 7d0f51e3
	beq      .loc_02251180            ; 0224EF94 7908000a
	add      sp, sp, #0x7c            ; 0224EF98 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224EF9C f08fbde8
.loc_0224EFA0:
	sub      r0, r5, #0xc             ; 0224EFA0 0c0045e2
	cmp      r1, r0                   ; 0224EFA4 000051e1
	beq      .loc_0225166C            ; 0224EFA8 af09000a
	add      sp, sp, #0x7c            ; 0224EFAC 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224EFB0 f08fbde8
.loc_0224EFB4:
	sub      r0, r5, #2               ; 0224EFB4 020045e2
	cmp      r1, r0                   ; 0224EFB8 000051e1
	mov      r7, #0x1f4               ; 0224EFBC 7d7fa0e3
	bgt      .loc_0224EFD4            ; 0224EFC0 030000ca
	cmp      r1, r0                   ; 0224EFC4 000051e1
	beq      .loc_0225177C            ; 0224EFC8 eb09000a
	add      sp, sp, #0x7c            ; 0224EFCC 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224EFD0 f08fbde8
.loc_0224EFD4:
	cmp      r1, #0x200               ; 0224EFD4 020c51e3
	beq      .loc_022518C8            ; 0224EFD8 3a0a000a
	add      sp, sp, #0x7c            ; 0224EFDC 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224EFE0 f08fbde8
.loc_0224EFE4:
	add      r0, r5, #0x5e            ; 0224EFE4 5e0085e2
	cmp      r1, r0                   ; 0224EFE8 000051e1
	mov      fp, r8                   ; 0224EFEC 08b0a0e1
	ldr      r6, [pc, #0x8a0]         ; 0224EFF0 a0689fe5
	bgt      .loc_0224F0D8            ; 0224EFF4 370000ca
	cmp      r1, r0                   ; 0224EFF8 000051e1
	mov      r7, r8                   ; 0224EFFC 0870a0e1
	bge      .loc_02251F4C            ; 0224F000 d10b00aa
	add      r0, r5, #0x58            ; 0224F004 580085e2
	cmp      r1, r0                   ; 0224F008 000051e1
	mov      sl, #8                   ; 0224F00C 08a0a0e3
	mov      sb, #0x1f4               ; 0224F010 7d9fa0e3
	mov      r7, #0x12c               ; 0224F014 4b7fa0e3
	bgt      .loc_0224F06C            ; 0224F018 130000ca
	cmp      r1, r0                   ; 0224F01C 000051e1
	bge      .loc_02251CF8            ; 0224F020 340b00aa
	cmp      r1, #0x208               ; 0224F024 820f51e3
	bgt      .loc_0224F044            ; 0224F028 050000ca
	bge      .loc_02251BF8            ; 0224F02C f10a00aa
	add      r0, r5, #1               ; 0224F030 010085e2
	cmp      r1, r0                   ; 0224F034 000051e1
	beq      .loc_02251BD4            ; 0224F038 e50a000a
	add      sp, sp, #0x7c            ; 0224F03C 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F040 f08fbde8
.loc_0224F044:
	add      r0, r5, #0xc             ; 0224F044 0c0085e2
	cmp      r1, r0                   ; 0224F048 000051e1
	bgt      .loc_0224F05C            ; 0224F04C 020000ca
	beq      .loc_02251C48            ; 0224F050 fc0a000a
	add      sp, sp, #0x7c            ; 0224F054 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F058 f08fbde8
.loc_0224F05C:
	cmp      r1, #0x258               ; 0224F05C 960f51e3
	beq      .loc_02251C70            ; 0224F060 020b000a
	add      sp, sp, #0x7c            ; 0224F064 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F068 f08fbde8
.loc_0224F06C:
	cmp      r1, #0x25c               ; 0224F06C 970f51e3
	mov      r7, #2                   ; 0224F070 0270a0e3
	bgt      .loc_0224F0AC            ; 0224F074 0c0000ca
	cmp      r1, #0x25c               ; 0224F078 970f51e3
	bge      .loc_02251DDC            ; 0224F07C 560b00aa
	add      r0, r5, #0x59            ; 0224F080 590085e2
	cmp      r1, r0                   ; 0224F084 000051e1
	bgt      .loc_0224F098            ; 0224F088 020000ca
	beq      .loc_02251D88            ; 0224F08C 3d0b000a
	add      sp, sp, #0x7c            ; 0224F090 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F094 f08fbde8
.loc_0224F098:
	add      r0, r5, #0x5a            ; 0224F098 5a0085e2
	cmp      r1, r0                   ; 0224F09C 000051e1
	beq      .loc_02251DC0            ; 0224F0A0 460b000a
	add      sp, sp, #0x7c            ; 0224F0A4 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F0A8 f08fbde8
.loc_0224F0AC:
	add      r0, r5, #0x5c            ; 0224F0AC 5c0085e2
	cmp      r1, r0                   ; 0224F0B0 000051e1
	bgt      .loc_0224F0C4            ; 0224F0B4 020000ca
	beq      .loc_02251EA8            ; 0224F0B8 7a0b000a
	add      sp, sp, #0x7c            ; 0224F0BC 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F0C0 f08fbde8
.loc_0224F0C4:
	add      r0, r5, #0x5d            ; 0224F0C4 5d0085e2
	cmp      r1, r0                   ; 0224F0C8 000051e1
	beq      .loc_02251EF4            ; 0224F0CC 880b000a
	add      sp, sp, #0x7c            ; 0224F0D0 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F0D4 f08fbde8
.loc_0224F0D8:
	cmp      r1, #0x264               ; 0224F0D8 990f51e3
	mov      r7, #0x12c               ; 0224F0DC 4b7fa0e3
	bgt      .loc_0224F140            ; 0224F0E0 160000ca
	cmp      r1, #0x264               ; 0224F0E4 990f51e3
	bge      .loc_0225240C            ; 0224F0E8 c70c00aa
	add      r0, r5, #0x60            ; 0224F0EC 600085e2
	cmp      r1, r0                   ; 0224F0F0 000051e1
	bgt      .loc_0224F10C            ; 0224F0F4 040000ca
	bge      .loc_02252188            ; 0224F0F8 220c00aa
	cmp      r1, #0x260               ; 0224F0FC 260e51e3
	beq      .loc_02252104            ; 0224F100 ff0b000a
	add      sp, sp, #0x7c            ; 0224F104 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F108 f08fbde8
.loc_0224F10C:
	add      r0, r5, #0x61            ; 0224F10C 610085e2
	cmp      r1, r0                   ; 0224F110 000051e1
	bgt      .loc_0224F12C            ; 0224F114 040000ca
	cmp      r1, r0                   ; 0224F118 000051e1
	mov      r5, #9                   ; 0224F11C 0950a0e3
	beq      .loc_022521F0            ; 0224F120 320c000a
	add      sp, sp, #0x7c            ; 0224F124 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F128 f08fbde8
.loc_0224F12C:
	add      r0, r5, #0x62            ; 0224F12C 620085e2
	cmp      r1, r0                   ; 0224F130 000051e1
	beq      .loc_0225224C            ; 0224F134 440c000a
	add      sp, sp, #0x7c            ; 0224F138 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F13C f08fbde8
.loc_0224F140:
	add      r0, r5, #0x70            ; 0224F140 700085e2
	cmp      r1, r0                   ; 0224F144 000051e1
	bgt      .loc_0224F1A4            ; 0224F148 150000ca
	cmp      r1, #0x26c               ; 0224F14C 9b0f51e3
	blt      .loc_0224F178            ; 0224F150 080000ba
	beq      .loc_0225252C            ; 0224F154 f40c000a
	add      r0, r5, #0x6c            ; 0224F158 6c0085e2
	cmp      r1, r0                   ; 0224F15C 000051e1
	beq      .loc_02252564            ; 0224F160 ff0c000a
	add      r0, r5, #0x70            ; 0224F164 700085e2
	cmp      r1, r0                   ; 0224F168 000051e1
	beq      .loc_02252598            ; 0224F16C 090d000a
	add      sp, sp, #0x7c            ; 0224F170 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F174 f08fbde8
.loc_0224F178:
	add      r0, r5, #0x64            ; 0224F178 640085e2
	cmp      r1, r0                   ; 0224F17C 000051e1
	bgt      .loc_0224F190            ; 0224F180 020000ca
	beq      .loc_02252490            ; 0224F184 c10c000a
	add      sp, sp, #0x7c            ; 0224F188 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F18C f08fbde8
.loc_0224F190:
	add      r0, r5, #0x65            ; 0224F190 650085e2
	cmp      r1, r0                   ; 0224F194 000051e1
	beq      .loc_022524F8            ; 0224F198 d60c000a
	add      sp, sp, #0x7c            ; 0224F19C 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F1A0 f08fbde8
.loc_0224F1A4:
	cmp      r1, #0x2bc               ; 0224F1A4 af0f51e3
	bgt      .loc_0224F1B8            ; 0224F1A8 020000ca
	beq      .loc_022525BC            ; 0224F1AC 020d000a
	add      sp, sp, #0x7c            ; 0224F1B0 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F1B4 f08fbde8
.loc_0224F1B8:
	add      r0, r5, #0xbc            ; 0224F1B8 bc0085e2
	cmp      r1, r0                   ; 0224F1BC 000051e1
	beq      .loc_02252638            ; 0224F1C0 1c0d000a
	add      sp, sp, #0x7c            ; 0224F1C4 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F1C8 f08fbde8
.loc_0224F1CC:
	mov      r1, #0                   ; 0224F1CC 0010a0e3
	mov      r2, r1                   ; 0224F1D0 0120a0e1
	mov      r0, #3                   ; 0224F1D4 0300a0e3
	mov      r3, #0x14                ; 0224F1D8 1430a0e3
	bl       ScreenEffectStart        ; 0224F1DC 82a9f8eb
	ldr      r0, [r6]                 ; 0224F1E0 000096e5
	; ptr 0x02261382
	ldr      r5, [pc, #0x6b4]         ; 0224F1E4 b4569fe5
	ldr      r0, [r0, #0x20]          ; 0224F1E8 200090e5
	add      r0, r0, #0x200           ; 0224F1EC 020c80e2
	ldrsh    r0, [r0, #0x2e]          ; 0224F1F0 fe02d0e1
	add      r0, r0, r0, lsl #2       ; 0224F1F4 000180e0
	ldrsb    r0, [r5, r0]             ; 0224F1F8 d00095e1
	bl       Sub_0224D464             ; 0224F1FC 98f8ffeb
	bl       Sub_0224E4C4             ; 0224F200 affcffeb
	bl       Sub_0224E918             ; 0224F204 c3fdffeb
	ldr      r0, [r6]                 ; 0224F208 000096e5
	ldr      r0, [r0, #0x20]          ; 0224F20C 200090e5
	add      r0, r0, #0x200           ; 0224F210 020c80e2
	ldrsh    r0, [r0, #0x2e]          ; 0224F214 fe02d0e1
	add      r0, r0, r0, lsl #2       ; 0224F218 000180e0
	ldrsb    r0, [r5, r0]             ; 0224F21C d00095e1
	bl       Sub_0224D93C             ; 0224F220 c5f9ffeb
	mov      r0, #0x17                ; 0224F224 1700a0e3
	bl       Sub_02252A04             ; 0224F228 f50d00eb
	bl       Sub_02252C38             ; 0224F22C 810e00eb
	ldr      r0, [r4, #0x1c]          ; 0224F230 1c0094e5
	add      sp, sp, #0x7c            ; 0224F234 7cd08de2
	add      r0, r0, #1               ; 0224F238 010080e2
	str      r0, [r4, #0x1c]          ; 0224F23C 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F240 f08fbde8
.loc_0224F244:
	mov      r0, #0                   ; 0224F244 0000a0e3
	bl       ScreenEffectIsIdle       ; 0224F248 b4a9f8eb
	cmp      r0, #0                   ; 0224F24C 000050e3
	addeq    sp, sp, #0x7c            ; 0224F250 7cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F254 f08fbd08
	str      r5, [r4, #0x1c]          ; 0224F258 1c5084e5
	ldr      r0, [r6]                 ; 0224F25C 000096e5
	; ptr 0x02261382
	ldr      r1, [pc, #0x638]         ; 0224F260 38169fe5
	ldr      r0, [r0, #0x20]          ; 0224F264 200090e5
	add      r0, r0, #0x200           ; 0224F268 020c80e2
	ldrsh    r0, [r0, #0x2e]          ; 0224F26C fe02d0e1
	add      r0, r0, r0, lsl #2       ; 0224F270 000180e0
	ldrsb    r0, [r1, r0]             ; 0224F274 d00091e1
	cmp      r0, #0                   ; 0224F278 000050e3
	bne      .loc_0224F294            ; 0224F27C 0400001a
	mov      r0, #0x17                ; 0224F280 1700a0e3
	bl       Sub_02252A04             ; 0224F284 de0d00eb
	bl       Sub_02252C38             ; 0224F288 6a0e00eb
	add      sp, sp, #0x7c            ; 0224F28C 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F290 f08fbde8
.loc_0224F294:
	cmp      r0, #1                   ; 0224F294 010050e3
	bne      .loc_0224F2B0            ; 0224F298 0400001a
	mov      r0, #0x18                ; 0224F29C 1800a0e3
	bl       Sub_02252A04             ; 0224F2A0 d70d00eb
	bl       Sub_02252C38             ; 0224F2A4 630e00eb
	add      sp, sp, #0x7c            ; 0224F2A8 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F2AC f08fbde8
.loc_0224F2B0:
	cmp      r0, #2                   ; 0224F2B0 020050e3
	addne    sp, sp, #0x7c            ; 0224F2B4 7cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F2B8 f08fbd18
	mov      r0, #0x19                ; 0224F2BC 1900a0e3
	bl       Sub_02252A04             ; 0224F2C0 cf0d00eb
	bl       Sub_02252C38             ; 0224F2C4 5b0e00eb
	add      sp, sp, #0x7c            ; 0224F2C8 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F2CC f08fbde8
.loc_0224F2D0:
	bl       Sub_0224CAC4             ; 0224F2D0 fbf5ffeb
	cmp      r0, #0                   ; 0224F2D4 000050e3
	beq      .loc_0224F2E0            ; 0224F2D8 0000000a
	bl       Sub_0209306C             ; 0224F2DC 620ff9eb
.loc_0224F2E0:
	bl       Sub_02252C68             ; 0224F2E0 600e00eb
	bl       Sub_0224E4E4             ; 0224F2E4 7efcffeb
	mov      r5, #0x14                ; 0224F2E8 1450a0e3
	mov      r3, r5                   ; 0224F2EC 0530a0e1
	mov      r0, #3                   ; 0224F2F0 0300a0e3
	mov      r1, #1                   ; 0224F2F4 0110a0e3
	mov      r2, #0                   ; 0224F2F8 0020a0e3
	bl       ScreenEffectStart        ; 0224F2FC 3aa9f8eb
	sub      r0, r5, #0x15            ; 0224F300 150045e2
	bl       MusicStop                ; 0224F304 71f3f8eb
	ldr      r0, [r4, #0x1c]          ; 0224F308 1c0094e5
	add      sp, sp, #0x7c            ; 0224F30C 7cd08de2
	add      r0, r0, #1               ; 0224F310 010080e2
	str      r0, [r4, #0x1c]          ; 0224F314 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F318 f08fbde8
.loc_0224F31C:
	mov      r0, sb                   ; 0224F31C 0900a0e1
	bl       ScreenEffectIsIdle       ; 0224F320 7ea9f8eb
	cmp      r0, #0                   ; 0224F324 000050e3
	add      sp, sp, #0x7c            ; 0224F328 7cd08de2
	strne    sb, [r4, #0x1c]          ; 0224F32C 1c908415
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F330 f08fbde8
.loc_0224F334:
	bl       Sub_0224E918             ; 0224F334 77fdffeb
	bl       Sub_0224DBFC             ; 0224F338 2ffaffeb
	mov      r5, r0                   ; 0224F33C 0050a0e1
	mvn      r1, #2                   ; 0224F340 0210e0e3
	cmp      r5, r1                   ; 0224F344 010055e1
	addeq    sp, sp, #0x7c            ; 0224F348 7cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F34C f08fbd08
	add      r0, r1, #1               ; 0224F350 010081e2
	cmp      r5, r0                   ; 0224F354 000055e1
	beq      .loc_0224F370            ; 0224F358 0400000a
	add      r0, r1, #2               ; 0224F35C 020081e2
	cmp      r5, r0                   ; 0224F360 000055e1
	addeq    sp, sp, #0x7c            ; 0224F364 7cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F368 f08fbd08
	b        .loc_0224F38C            ; 0224F36C 060000ea
.loc_0224F370:
	mov      r0, #1                   ; 0224F370 0100a0e3
	bl       Sub_0224DBE4             ; 0224F374 1afaffeb
	mov      r0, #0x2bc               ; 0224F378 af0fa0e3
	str      r0, [r4, #0x1c]          ; 0224F37C 1c0084e5
	bl       Sub_0224E938             ; 0224F380 6cfdffeb
	add      sp, sp, #0x7c            ; 0224F384 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F388 f08fbde8
.loc_0224F38C:
	mov      r0, r7                   ; 0224F38C 0700a0e1
	bl       Sub_0224DBE4             ; 0224F390 13faffeb
	ldr      r0, [r6]                 ; 0224F394 000096e5
	; ptr 0x02261382
	ldr      r2, [pc, #0x500]         ; 0224F398 00259fe5
	ldr      r0, [r0, #0x20]          ; 0224F39C 200090e5
	add      r1, r0, #0x200           ; 0224F3A0 021c80e2
	ldrsh    r1, [r1, #0x2e]          ; 0224F3A4 fe12d1e1
	add      r1, r1, r1, lsl #2       ; 0224F3A8 011181e0
	ldrsb    r1, [r2, r1]             ; 0224F3AC d11092e1
	cmp      r1, #0                   ; 0224F3B0 000051e3
	bne      .loc_0224F4A4            ; 0224F3B4 3a00001a
	cmp      r5, #0                   ; 0224F3B8 000055e3
	bne      .loc_0224F420            ; 0224F3BC 1700001a
	mov      r0, sb                   ; 0224F3C0 0900a0e1
	bl       Sub_02252A04             ; 0224F3C4 8e0d00eb
	mov      r8, r0                   ; 0224F3C8 0080a0e1
	mov      r0, r7                   ; 0224F3CC 0700a0e1
	bl       Sub_02252A04             ; 0224F3D0 8b0d00eb
	mov      r6, r0                   ; 0224F3D4 0060a0e1
	mov      r0, #2                   ; 0224F3D8 0200a0e3
	bl       Sub_02252A04             ; 0224F3DC 880d00eb
	mov      r5, r0                   ; 0224F3E0 0050a0e1
	mov      r0, fp                   ; 0224F3E4 0b00a0e1
	bl       Sub_02252A04             ; 0224F3E8 850d00eb
	str      sb, [sp]                 ; 0224F3EC 00908de5
	str      sb, [sp, #4]             ; 0224F3F0 04908de5
	mov      r3, r0                   ; 0224F3F4 0030a0e1
	mov      r1, r6                   ; 0224F3F8 0610a0e1
	mov      r2, r5                   ; 0224F3FC 0520a0e1
	mov      r0, r8                   ; 0224F400 0800a0e1
	str      sb, [sp, #8]             ; 0224F404 08908de5
	bl       Sub_02252B48             ; 0224F408 ce0d00eb
	rsb      r0, fp, #0x130           ; 0224F40C 130e6be2
	str      r0, [r4, #0x1c]          ; 0224F410 1c0084e5
	bl       Sub_0224E938             ; 0224F414 47fdffeb
	add      sp, sp, #0x7c            ; 0224F418 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F41C f08fbde8
.loc_0224F420:
	cmp      r5, #1                   ; 0224F420 010055e3
	addne    sp, sp, #0x7c            ; 0224F424 7cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F428 f08fbd18
	mov      r0, #4                   ; 0224F42C 0400a0e3
	bl       Sub_02252A04             ; 0224F430 730d00eb
	mov      sl, r0                   ; 0224F434 00a0a0e1
	mov      r0, #5                   ; 0224F438 0500a0e3
	bl       Sub_02252A04             ; 0224F43C 700d00eb
	mov      r8, r0                   ; 0224F440 0080a0e1
	mov      r0, #6                   ; 0224F444 0600a0e3
	bl       Sub_02252A04             ; 0224F448 6d0d00eb
	mov      r7, r0                   ; 0224F44C 0070a0e1
	mov      r0, #7                   ; 0224F450 0700a0e3
	bl       Sub_02252A04             ; 0224F454 6a0d00eb
	mov      r6, r0                   ; 0224F458 0060a0e1
	mov      r0, #8                   ; 0224F45C 0800a0e3
	bl       Sub_02252A04             ; 0224F460 670d00eb
	mov      r5, r0                   ; 0224F464 0050a0e1
	mov      r0, #3                   ; 0224F468 0300a0e3
	bl       Sub_02252A04             ; 0224F46C 640d00eb
	str      r5, [sp]                 ; 0224F470 00508de5
	stmib    sp, {r0, sb}             ; 0224F474 01028de9
	mov      r1, r8                   ; 0224F478 0810a0e1
	mov      r2, r7                   ; 0224F47C 0720a0e1
	mov      r3, r6                   ; 0224F480 0630a0e1
	mov      r0, sl                   ; 0224F484 0a00a0e1
	bl       Sub_02252B48             ; 0224F488 ae0d00eb
	mov      r0, #6                   ; 0224F48C 0600a0e3
	add      r0, r0, #0x128           ; 0224F490 4a0f80e2
	str      r0, [r4, #0x1c]          ; 0224F494 1c0084e5
	bl       Sub_0224E938             ; 0224F498 26fdffeb
	add      sp, sp, #0x7c            ; 0224F49C 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F4A0 f08fbde8
.loc_0224F4A4:
	cmp      r1, #1                   ; 0224F4A4 010051e3
	mov      fp, #6                   ; 0224F4A8 06b0a0e3
	bne      .loc_0224F578            ; 0224F4AC 3100001a
	cmp      r5, #0                   ; 0224F4B0 000055e3
	addeq    r0, r0, #0x400           ; 0224F4B4 010b8002
	ldreq    r1, [pc, #0x3e4]         ; 0224F4B8 e4139f05
	strheq   r8, [r0, #0x40]          ; 0224F4BC b084c001
	addeq    sp, sp, #0x7c            ; 0224F4C0 7cd08d02
	streq    r1, [r4, #0x1c]          ; 0224F4C4 1c108405
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F4C8 f08fbd08
	cmp      r5, #1                   ; 0224F4CC 010055e3
	moveq    r0, #0x258               ; 0224F4D0 960fa003
	addeq    sp, sp, #0x7c            ; 0224F4D4 7cd08d02
	streq    r0, [r4, #0x1c]          ; 0224F4D8 1c008405
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F4DC f08fbd08
	cmp      r5, #2                   ; 0224F4E0 020055e3
	bne      .loc_0224F4FC            ; 0224F4E4 0400001a
	mov      r0, #0x140               ; 0224F4E8 050da0e3
	str      r0, [r4, #0x1c]          ; 0224F4EC 1c0084e5
	bl       Sub_0224DBC8             ; 0224F4F0 b4f9ffeb
	add      sp, sp, #0x7c            ; 0224F4F4 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F4F8 f08fbde8
.loc_0224F4FC:
	cmp      r5, #3                   ; 0224F4FC 030055e3
	addne    sp, sp, #0x7c            ; 0224F500 7cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F504 f08fbd18
	mov      r0, #4                   ; 0224F508 0400a0e3
	bl       Sub_02252A04             ; 0224F50C 3c0d00eb
	mov      sl, r0                   ; 0224F510 00a0a0e1
	mov      r0, #5                   ; 0224F514 0500a0e3
	bl       Sub_02252A04             ; 0224F518 390d00eb
	mov      r8, r0                   ; 0224F51C 0080a0e1
	mov      r0, fp                   ; 0224F520 0b00a0e1
	bl       Sub_02252A04             ; 0224F524 360d00eb
	mov      r7, r0                   ; 0224F528 0070a0e1
	mov      r0, #7                   ; 0224F52C 0700a0e3
	bl       Sub_02252A04             ; 0224F530 330d00eb
	mov      r6, r0                   ; 0224F534 0060a0e1
	mov      r0, #8                   ; 0224F538 0800a0e3
	bl       Sub_02252A04             ; 0224F53C 300d00eb
	mov      r5, r0                   ; 0224F540 0050a0e1
	mov      r0, #3                   ; 0224F544 0300a0e3
	bl       Sub_02252A04             ; 0224F548 2d0d00eb
	str      r5, [sp]                 ; 0224F54C 00508de5
	stmib    sp, {r0, sb}             ; 0224F550 01028de9
	mov      r1, r8                   ; 0224F554 0810a0e1
	mov      r2, r7                   ; 0224F558 0720a0e1
	mov      r3, r6                   ; 0224F55C 0630a0e1
	mov      r0, sl                   ; 0224F560 0a00a0e1
	bl       Sub_02252B48             ; 0224F564 770d00eb
	add      r0, fp, #0x128           ; 0224F568 4a0f8be2
	add      sp, sp, #0x7c            ; 0224F56C 7cd08de2
	str      r0, [r4, #0x1c]          ; 0224F570 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F574 f08fbde8
.loc_0224F578:
	cmp      r1, #2                   ; 0224F578 020051e3
	addne    sp, sp, #0x7c            ; 0224F57C 7cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F580 f08fbd18
	cmp      r5, #0                   ; 0224F584 000055e3
	addeq    r0, r0, #0x400           ; 0224F588 010b8002
	ldreq    r1, [pc, #0x310]         ; 0224F58C 10139f05
	strheq   sl, [r0, #0x40]          ; 0224F590 b0a4c001
	addeq    sp, sp, #0x7c            ; 0224F594 7cd08d02
	streq    r1, [r4, #0x1c]          ; 0224F598 1c108405
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F59C f08fbd08
	cmp      r5, #1                   ; 0224F5A0 010055e3
	addne    sp, sp, #0x7c            ; 0224F5A4 7cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F5A8 f08fbd18
	mov      r0, #4                   ; 0224F5AC 0400a0e3
	bl       Sub_02252A04             ; 0224F5B0 130d00eb
	mov      sl, r0                   ; 0224F5B4 00a0a0e1
	mov      r0, #5                   ; 0224F5B8 0500a0e3
	bl       Sub_02252A04             ; 0224F5BC 100d00eb
	mov      r8, r0                   ; 0224F5C0 0080a0e1
	mov      r0, fp                   ; 0224F5C4 0b00a0e1
	bl       Sub_02252A04             ; 0224F5C8 0d0d00eb
	mov      r7, r0                   ; 0224F5CC 0070a0e1
	mov      r0, #7                   ; 0224F5D0 0700a0e3
	bl       Sub_02252A04             ; 0224F5D4 0a0d00eb
	mov      r6, r0                   ; 0224F5D8 0060a0e1
	mov      r0, #8                   ; 0224F5DC 0800a0e3
	bl       Sub_02252A04             ; 0224F5E0 070d00eb
	mov      r5, r0                   ; 0224F5E4 0050a0e1
	mov      r0, #3                   ; 0224F5E8 0300a0e3
	bl       Sub_02252A04             ; 0224F5EC 040d00eb
	str      r5, [sp]                 ; 0224F5F0 00508de5
	stmib    sp, {r0, sb}             ; 0224F5F4 01028de9
	mov      r1, r8                   ; 0224F5F8 0810a0e1
	mov      r2, r7                   ; 0224F5FC 0720a0e1
	mov      r3, r6                   ; 0224F600 0630a0e1
	mov      r0, sl                   ; 0224F604 0a00a0e1
	bl       Sub_02252B48             ; 0224F608 4e0d00eb
	add      r0, fp, #0x128           ; 0224F60C 4a0f8be2
	str      r0, [r4, #0x1c]          ; 0224F610 1c0084e5
	bl       Sub_0224E938             ; 0224F614 c7fcffeb
	add      sp, sp, #0x7c            ; 0224F618 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F61C f08fbde8
.loc_0224F620:
	mov      sl, #2                   ; 0224F620 02a0a0e3
	mov      fp, #0x12c               ; 0224F624 4bbfa0e3
	bl       Sub_0224E938             ; 0224F628 c2fcffeb
	bl       Sub_02252A90             ; 0224F62C 170d00eb
	mov      sb, r0                   ; 0224F630 0090a0e1
	add      r0, sb, #1               ; 0224F634 010089e2
	cmp      r0, #3                   ; 0224F638 030050e3
	addls    pc, pc, r0, lsl #2       ; 0224F63C 00f18f90
	b        .loc_0224F694            ; 0224F640 130000ea
.loc_0224F644:
	b        .loc_0224F694            ; 0224F644 120000ea
.loc_0224F648:
	b        .loc_0224F654            ; 0224F648 010000ea
.loc_0224F64C:
	b        .loc_0224F670            ; 0224F64C 070000ea
.loc_0224F650:
	b        .loc_0224F688            ; 0224F650 0c0000ea
.loc_0224F654:
	ldr      r0, [r6]                 ; 0224F654 000096e5
	sub      r1, r5, #0xcb            ; 0224F658 cb1045e2
	ldr      r0, [r0, #0x20]          ; 0224F65C 200090e5
	add      r0, r0, #0x400           ; 0224F660 010b80e2
	strh     r7, [r0, #0x40]          ; 0224F664 b074c0e1
.loc_0224F668:
	str      r1, [r4, #0x1c]          ; 0224F668 1c1084e5
	b        .loc_0224F694            ; 0224F66C 080000ea
.loc_0224F670:
	ldr      r0, [r6]                 ; 0224F670 000096e5
	add      r1, sl, #0x134           ; 0224F674 4d1f8ae2
	ldr      r0, [r0, #0x20]          ; 0224F678 200090e5
	add      r0, r0, #0x400           ; 0224F67C 010b80e2
	strh     sl, [r0, #0x40]          ; 0224F680 b0a4c0e1
	b        .loc_0224F668            ; 0224F684 f7ffffea
.loc_0224F688:
	mov      r0, r8                   ; 0224F688 0800a0e1
	str      fp, [r4, #0x1c]          ; 0224F68C 1cb084e5
	bl       Sub_0224DBE4             ; 0224F690 53f9ffeb
.loc_0224F694:
	ldr      r0, [r6]                 ; 0224F694 000096e5
	add      sp, sp, #0x7c            ; 0224F698 7cd08de2
	ldr      r0, [r0, #0x20]          ; 0224F69C 200090e5
	add      r0, r0, #0x400           ; 0224F6A0 010b80e2
	strh     sb, [r0, #0x42]          ; 0224F6A4 b294c0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F6A8 f08fbde8
.loc_0224F6AC:
	mov      sb, #4                   ; 0224F6AC 0490a0e3
	mov      fp, #0x12c               ; 0224F6B0 4bbfa0e3
	bl       Sub_0224E938             ; 0224F6B4 9ffcffeb
	bl       Sub_02252A90             ; 0224F6B8 f40c00eb
	mov      r7, r0                   ; 0224F6BC 0070a0e1
	add      r0, r7, #1               ; 0224F6C0 010087e2
	cmp      r0, #5                   ; 0224F6C4 050050e3
	addls    pc, pc, r0, lsl #2       ; 0224F6C8 00f18f90
	b        .loc_0224F75C            ; 0224F6CC 220000ea
.loc_0224F6D0:
	b        .loc_0224F75C            ; 0224F6D0 210000ea
.loc_0224F6D4:
	b        .loc_0224F6E8            ; 0224F6D4 030000ea
.loc_0224F6D8:
	b        .loc_0224F700            ; 0224F6D8 080000ea
.loc_0224F6DC:
	b        .loc_0224F718            ; 0224F6DC 0d0000ea
.loc_0224F6E0:
	b        .loc_0224F738            ; 0224F6E0 140000ea
.loc_0224F6E4:
	b        .loc_0224F74C            ; 0224F6E4 180000ea
.loc_0224F6E8:
	ldr      r0, [r6]                 ; 0224F6E8 000096e5
	sub      r1, r5, #0xcb            ; 0224F6EC cb1045e2
	ldr      r0, [r0, #0x20]          ; 0224F6F0 200090e5
	add      r0, r0, #0x400           ; 0224F6F4 010b80e2
	strh     sl, [r0, #0x40]          ; 0224F6F8 b0a4c0e1
.loc_0224F6FC:
	b        .loc_0224F730            ; 0224F6FC 0b0000ea
.loc_0224F700:
	ldr      r0, [r6]                 ; 0224F700 000096e5
	sub      r1, r5, #0xcb            ; 0224F704 cb1045e2
	ldr      r0, [r0, #0x20]          ; 0224F708 200090e5
	add      r0, r0, #0x400           ; 0224F70C 010b80e2
	strh     sb, [r0, #0x40]          ; 0224F710 b094c0e1
	b        .loc_0224F6FC            ; 0224F714 f8ffffea
.loc_0224F718:
	ldr      r0, [r6]                 ; 0224F718 000096e5
	mov      r2, #5                   ; 0224F71C 0520a0e3
	ldr      r0, [r0, #0x20]          ; 0224F720 200090e5
	sub      r1, r5, #0xcb            ; 0224F724 cb1045e2
.loc_0224F728:
	add      r0, r0, #0x400           ; 0224F728 010b80e2
	strh     r2, [r0, #0x40]          ; 0224F72C b024c0e1
.loc_0224F730:
	str      r1, [r4, #0x1c]          ; 0224F730 1c1084e5
	b        .loc_0224F75C            ; 0224F734 080000ea
.loc_0224F738:
	ldr      r0, [r6]                 ; 0224F738 000096e5
	mov      r2, #6                   ; 0224F73C 0620a0e3
	ldr      r0, [r0, #0x20]          ; 0224F740 200090e5
	add      r1, r2, #0x130           ; 0224F744 131e82e2
	b        .loc_0224F728            ; 0224F748 f6ffffea
.loc_0224F74C:
	mov      r0, r8                   ; 0224F74C 0800a0e1
	str      fp, [r4, #0x1c]          ; 0224F750 1cb084e5
	bl       Sub_0224DBE4             ; 0224F754 22f9ffeb
	bl       Sub_0224E918             ; 0224F758 6efcffeb
.loc_0224F75C:
	ldr      r0, [r6]                 ; 0224F75C 000096e5
	add      sp, sp, #0x7c            ; 0224F760 7cd08de2
	ldr      r0, [r0, #0x20]          ; 0224F764 200090e5
	add      r0, r0, #0x400           ; 0224F768 010b80e2
	strh     r7, [r0, #0x42]          ; 0224F76C b274c0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F770 f08fbde8
.loc_0224F774:
	mov      r7, #0xa                 ; 0224F774 0a70a0e3
	mov      r8, #9                   ; 0224F778 0980a0e3
	bl       Sub_0224E938             ; 0224F77C 6dfcffeb
	bl       Sub_02252A90             ; 0224F780 c20c00eb
	mov      sb, r0                   ; 0224F784 0090a0e1
	add      r0, sb, #1               ; 0224F788 010089e2
	cmp      r0, #3                   ; 0224F78C 030050e3
	addls    pc, pc, r0, lsl #2       ; 0224F790 00f18f90
	b        .loc_0224F7F4            ; 0224F794 160000ea
.loc_0224F798:
	b        .loc_0224F7F4            ; 0224F798 150000ea
.loc_0224F79C:
	b        .loc_0224F7A8            ; 0224F79C 010000ea
.loc_0224F7A0:
	b        .loc_0224F7C4            ; 0224F7A0 070000ea
.loc_0224F7A4:
	b        .loc_0224F7E4            ; 0224F7A4 0e0000ea
.loc_0224F7A8:
	bl       Sub_0208F2F8             ; 0224F7A8 d2fef8eb
	ldr      r0, [r6]                 ; 0224F7AC 000096e5
	sub      r1, r5, #0xcb            ; 0224F7B0 cb1045e2
	ldr      r0, [r0, #0x20]          ; 0224F7B4 200090e5
	add      r0, r0, #0x400           ; 0224F7B8 010b80e2
	strh     r8, [r0, #0x40]          ; 0224F7BC b084c0e1
	b        .loc_0224F7DC            ; 0224F7C0 050000ea
.loc_0224F7C4:
	bl       Sub_0208F2F8             ; 0224F7C4 cbfef8eb
	ldr      r0, [r6]                 ; 0224F7C8 000096e5
	add      r1, r7, #0x12c           ; 0224F7CC 4b1f87e2
	ldr      r0, [r0, #0x20]          ; 0224F7D0 200090e5
	add      r0, r0, #0x400           ; 0224F7D4 010b80e2
	strh     r7, [r0, #0x40]          ; 0224F7D8 b074c0e1
.loc_0224F7DC:
	str      r1, [r4, #0x1c]          ; 0224F7DC 1c1084e5
	b        .loc_0224F7F0            ; 0224F7E0 020000ea
.loc_0224F7E4:
	bl       Sub_0208F2F8             ; 0224F7E4 c3fef8eb
	mov      r0, #0x130               ; 0224F7E8 130ea0e3
	str      r0, [r4, #0x1c]          ; 0224F7EC 1c0084e5
.loc_0224F7F0:
	bl       Sub_0224E918             ; 0224F7F0 48fcffeb
.loc_0224F7F4:
	ldr      r0, [r6]                 ; 0224F7F4 000096e5
	add      sp, sp, #0x7c            ; 0224F7F8 7cd08de2
	ldr      r0, [r0, #0x20]          ; 0224F7FC 200090e5
	add      r0, r0, #0x400           ; 0224F800 010b80e2
	strh     sb, [r0, #0x42]          ; 0224F804 b294c0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F808 f08fbde8
.loc_0224F80C:
	mov      r1, r8                   ; 0224F80C 0810a0e1
	add      r0, r5, #2               ; 0224F810 020085e2
	bl       Sub_0208F134             ; 0224F814 46fef8eb
	ldr      r0, [r6]                 ; 0224F818 000096e5
	ldr      r0, [r0, #0x20]          ; 0224F81C 200090e5
	add      r0, r0, #0x400           ; 0224F820 010b80e2
	ldrsh    r0, [r0, #0x44]          ; 0224F824 f404d0e1
	bl       Sub_02092518             ; 0224F828 3a0bf9eb
	sub      r1, r5, #0xbf            ; 0224F82C bf1045e2
	mov      r0, r8                   ; 0224F830 0800a0e1
	str      r1, [r4, #0x1c]          ; 0224F834 1c1084e5
	bl       Sub_0224DBE4             ; 0224F838 e9f8ffeb
	bl       Sub_0224E918             ; 0224F83C 35fcffeb
	add      sp, sp, #0x7c            ; 0224F840 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F844 f08fbde8
.loc_0224F848:
	ldr      r0, [r6]                 ; 0224F848 000096e5
	ldr      r0, [r0, #0x20]          ; 0224F84C 200090e5
	add      r0, r0, #0x400           ; 0224F850 010b80e2
	ldrsh    r0, [r0, #0x40]          ; 0224F854 f004d0e1
	cmp      r0, #0xa                 ; 0224F858 0a0050e3
	addls    pc, pc, r0, lsl #2       ; 0224F85C 00f18f90
	b        .loc_0225266C            ; 0224F860 810b00ea
.loc_0224F864:
	b        .loc_0225266C            ; 0224F864 800b00ea
.loc_0224F868:
	b        .loc_0224F8C0            ; 0224F868 140000ea
.loc_0224F86C:
	b        .loc_0224F95C            ; 0224F86C 3a0000ea
.loc_0224F870:
	b        .loc_0224FC98            ; 0224F870 080100ea
.loc_0224F874:
	b        .loc_0224FD34            ; 0224F874 2e0100ea
.loc_0224F878:
	b        .loc_0224FDD4            ; 0224F878 550100ea
.loc_0224F87C:
	b        .loc_0224FE74            ; 0224F87C 7c0100ea
.loc_0224F880:
	b        .loc_0224FA00            ; 0224F880 5e0000ea
.loc_0224F884:
	b        .loc_0224FAA0            ; 0224F884 850000ea
.loc_0224F888:
	b        .loc_0224FB40            ; 0224F888 ac0000ea
.loc_0224F88C:
	b        .loc_0224FBE8            ; 0224F88C d50000ea
	.word    0x02260A38          ; 0224F890
	.word    0x00000201          ; 0224F894
	.word    0x02263DE8          ; 0224F898
	.word    0x00000195          ; 0224F89C
	.word    0x02261382          ; 0224F8A0
	.word    0x00000136          ; 0224F8A4
	.word    0x0226137F          ; 0224F8A8
	.word    0x022613BC          ; 0224F8AC
	.word    0x0226137E          ; 0224F8B0
	.word    0x02261380          ; 0224F8B4
	.word    0x02261381          ; 0224F8B8
	.word    0x02261208          ; 0224F8BC
.loc_0224F8C0:
	mov      r0, #0x1a                ; 0224F8C0 1a00a0e3
	bl       Sub_02252A04             ; 0224F8C4 4e0c00eb
	bl       Sub_02252C90             ; 0224F8C8 f00c00eb
	bl       Sub_0224E918             ; 0224F8CC 11fcffeb
	ldr      r0, [r6]                 ; 0224F8D0 000096e5
	; ptr 0x0226137F
	ldr      sb, [pc, #-0x34]         ; 0224F8D4 34901fe5
	ldr      r0, [r0, #0x20]          ; 0224F8D8 200090e5
	; ptr 0x022613BC
	ldr      fp, [pc, #-0x38]         ; 0224F8DC 38b01fe5
	add      r0, r0, #0x200           ; 0224F8E0 020c80e2
	ldrsh    r0, [r0, #0x2e]          ; 0224F8E4 fe02d0e1
	add      r0, r0, r0, lsl #2       ; 0224F8E8 000180e0
	ldrsb    r0, [sb, r0]             ; 0224F8EC d00099e1
	ldr      sl, [fp, r0, lsl #2]     ; 0224F8F0 00a19be7
	mov      r0, sl                   ; 0224F8F4 0a00a0e1
	bl       Strlen_02252690          ; 0224F8F8 640b00eb
	mov      r1, sl                   ; 0224F8FC 0a10a0e1
	mov      r2, r8                   ; 0224F900 0820a0e1
	bl       Sub_0224B79C             ; 0224F904 a4efffeb
	add      r0, r5, #2               ; 0224F908 020085e2
	mov      r1, r8                   ; 0224F90C 0810a0e1
	bl       Sub_0208F134             ; 0224F910 07fef8eb
	ldr      r0, [r6]                 ; 0224F914 000096e5
	mov      r1, r8                   ; 0224F918 0810a0e1
	ldr      r0, [r0, #0x20]          ; 0224F91C 200090e5
	add      r0, r0, #0x200           ; 0224F920 020c80e2
	ldrsh    r0, [r0, #0x2e]          ; 0224F924 fe02d0e1
	add      r0, r0, r0, lsl #2       ; 0224F928 000180e0
	ldrsb    r0, [sb, r0]             ; 0224F92C d00099e1
	ldr      r0, [fp, r0, lsl #2]     ; 0224F930 00019be7
	ldrsh    r0, [r0]                 ; 0224F934 f000d0e1
	bl       Sub_02090830             ; 0224F938 bc03f9eb
	mov      r0, #0x190               ; 0224F93C 190ea0e3
	str      r0, [r4, #0x1c]          ; 0224F940 1c0084e5
	ldr      r0, [r6]                 ; 0224F944 000096e5
	add      sp, sp, #0x7c            ; 0224F948 7cd08de2
	ldr      r0, [r0, #0x20]          ; 0224F94C 200090e5
	add      r0, r0, #0x200           ; 0224F950 020c80e2
	strh     r7, [r0, #0x30]          ; 0224F954 b073c0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F958 f08fbde8
.loc_0224F95C:
	mov      sb, #0x1b                ; 0224F95C 1b90a0e3
	mov      r0, sb                   ; 0224F960 0900a0e1
	bl       Sub_02252A04             ; 0224F964 260c00eb
	bl       Sub_02252C90             ; 0224F968 c80c00eb
	bl       Sub_0224E918             ; 0224F96C e9fbffeb
	ldr      r0, [r6]                 ; 0224F970 000096e5
	; ptr 0x0226137E
	ldr      r7, [pc, #-0xcc]         ; 0224F974 cc701fe5
	ldr      r0, [r0, #0x20]          ; 0224F978 200090e5
	; ptr 0x022613BC
	ldr      r5, [pc, #-0xd8]         ; 0224F97C d8501fe5
	add      r0, r0, #0x200           ; 0224F980 020c80e2
	ldrsh    r0, [r0, #0x2e]          ; 0224F984 fe02d0e1
	add      r0, r0, r0, lsl #2       ; 0224F988 000180e0
	ldrsb    r0, [r7, r0]             ; 0224F98C d00097e1
	ldr      sl, [r5, r0, lsl #2]     ; 0224F990 00a195e7
	mov      r0, sl                   ; 0224F994 0a00a0e1
	bl       Strlen_02252690          ; 0224F998 3c0b00eb
	mov      r1, sl                   ; 0224F99C 0a10a0e1
	mov      r2, r8                   ; 0224F9A0 0820a0e1
	bl       Sub_0224B4A0             ; 0224F9A4 bdeeffeb
	add      r0, sb, #0x1e8           ; 0224F9A8 7a0f89e2
	mov      r1, r8                   ; 0224F9AC 0810a0e1
	bl       Sub_0208F134             ; 0224F9B0 dffdf8eb
	ldr      r0, [r6]                 ; 0224F9B4 000096e5
	mov      r1, r8                   ; 0224F9B8 0810a0e1
	ldr      r0, [r0, #0x20]          ; 0224F9BC 200090e5
	add      r0, r0, #0x200           ; 0224F9C0 020c80e2
	ldrsh    r0, [r0, #0x2e]          ; 0224F9C4 fe02d0e1
	add      r0, r0, r0, lsl #2       ; 0224F9C8 000180e0
	ldrsb    r0, [r7, r0]             ; 0224F9CC d00097e1
	ldr      r0, [r5, r0, lsl #2]     ; 0224F9D0 000195e7
	ldrsh    r0, [r0]                 ; 0224F9D4 f000d0e1
	bl       Sub_02090ED8             ; 0224F9D8 3e05f9eb
	mov      r0, #0x190               ; 0224F9DC 190ea0e3
	str      r0, [r4, #0x1c]          ; 0224F9E0 1c0084e5
	ldr      r0, [r6]                 ; 0224F9E4 000096e5
	mov      r1, #2                   ; 0224F9E8 0210a0e3
	ldr      r0, [r0, #0x20]          ; 0224F9EC 200090e5
	add      sp, sp, #0x7c            ; 0224F9F0 7cd08de2
	add      r0, r0, #0x200           ; 0224F9F4 020c80e2
	strh     r1, [r0, #0x30]          ; 0224F9F8 b013c0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F9FC f08fbde8
.loc_0224FA00:
	mov      r0, #0x1c                ; 0224FA00 1c00a0e3
	bl       Sub_02252A04             ; 0224FA04 fe0b00eb
	bl       Sub_02252C90             ; 0224FA08 a00c00eb
	bl       Sub_0224E918             ; 0224FA0C c1fbffeb
	ldr      r0, [r6]                 ; 0224FA10 000096e5
	; ptr 0x02261380
	ldr      sb, [pc, #-0x168]        ; 0224FA14 68911fe5
	ldr      r0, [r0, #0x20]          ; 0224FA18 200090e5
	; ptr 0x022613BC
	ldr      r7, [pc, #-0x178]        ; 0224FA1C 78711fe5
	add      r0, r0, #0x200           ; 0224FA20 020c80e2
	ldrsh    r0, [r0, #0x2e]          ; 0224FA24 fe02d0e1
	add      r0, r0, r0, lsl #2       ; 0224FA28 000180e0
	ldrsb    r0, [sb, r0]             ; 0224FA2C d00099e1
	ldr      sl, [r7, r0, lsl #2]     ; 0224FA30 00a197e7
	mov      r0, sl                   ; 0224FA34 0a00a0e1
	bl       Strlen_02252690          ; 0224FA38 140b00eb
	mov      r1, sl                   ; 0224FA3C 0a10a0e1
	mov      r2, r8                   ; 0224FA40 0820a0e1
	bl       Sub_0224BB1C             ; 0224FA44 34f0ffeb
	add      r0, r5, #2               ; 0224FA48 020085e2
	mov      r1, r8                   ; 0224FA4C 0810a0e1
	bl       Sub_0208F134             ; 0224FA50 b7fdf8eb
	ldr      r0, [r6]                 ; 0224FA54 000096e5
	mov      r1, r8                   ; 0224FA58 0810a0e1
	ldr      r0, [r0, #0x20]          ; 0224FA5C 200090e5
	add      r0, r0, #0x200           ; 0224FA60 020c80e2
	ldrsh    r0, [r0, #0x2e]          ; 0224FA64 fe02d0e1
	add      r0, r0, r0, lsl #2       ; 0224FA68 000180e0
	ldrsb    r0, [sb, r0]             ; 0224FA6C d00099e1
	ldr      r0, [r7, r0, lsl #2]     ; 0224FA70 000197e7
	ldrsh    r0, [r0]                 ; 0224FA74 f000d0e1
	bl       Sub_02091270             ; 0224FA78 fc05f9eb
	mov      r0, #0x190               ; 0224FA7C 190ea0e3
	str      r0, [r4, #0x1c]          ; 0224FA80 1c0084e5
	ldr      r0, [r6]                 ; 0224FA84 000096e5
	mov      r1, #7                   ; 0224FA88 0710a0e3
	ldr      r0, [r0, #0x20]          ; 0224FA8C 200090e5
	add      sp, sp, #0x7c            ; 0224FA90 7cd08de2
	add      r0, r0, #0x200           ; 0224FA94 020c80e2
	strh     r1, [r0, #0x30]          ; 0224FA98 b013c0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224FA9C f08fbde8
.loc_0224FAA0:
	mov      sb, #0x1d                ; 0224FAA0 1d90a0e3
	mov      r0, sb                   ; 0224FAA4 0900a0e1
	bl       Sub_02252A04             ; 0224FAA8 d50b00eb
	bl       Sub_02252C90             ; 0224FAAC 770c00eb
	bl       Sub_0224E918             ; 0224FAB0 98fbffeb
	ldr      r0, [r6]                 ; 0224FAB4 000096e5
	; ptr 0x02261381
	ldr      r7, [pc, #-0x208]        ; 0224FAB8 08721fe5
	ldr      r0, [r0, #0x20]          ; 0224FABC 200090e5
	; ptr 0x022613BC
	ldr      r5, [pc, #-0x21c]        ; 0224FAC0 1c521fe5
	add      r0, r0, #0x200           ; 0224FAC4 020c80e2
	ldrsh    r0, [r0, #0x2e]          ; 0224FAC8 fe02d0e1
	add      r0, r0, r0, lsl #2       ; 0224FACC 000180e0
	ldrsb    r0, [r7, r0]             ; 0224FAD0 d00097e1
	ldr      sl, [r5, r0, lsl #2]     ; 0224FAD4 00a195e7
	mov      r0, sl                   ; 0224FAD8 0a00a0e1
	bl       Strlen_02252690          ; 0224FADC eb0a00eb
	mov      r1, sl                   ; 0224FAE0 0a10a0e1
	mov      r2, r8                   ; 0224FAE4 0820a0e1
	bl       Sub_0224C8A0             ; 0224FAE8 6cf3ffeb
	rsb      r0, sb, #0x220           ; 0224FAEC 220e69e2
	mov      r1, r8                   ; 0224FAF0 0810a0e1
	bl       Sub_0208F134             ; 0224FAF4 8efdf8eb
	ldr      r0, [r6]                 ; 0224FAF8 000096e5
	ldr      r0, [r0, #0x20]          ; 0224FAFC 200090e5
	add      r0, r0, #0x200           ; 0224FB00 020c80e2
	ldrsh    r0, [r0, #0x2e]          ; 0224FB04 fe02d0e1
	add      r0, r0, r0, lsl #2       ; 0224FB08 000180e0
	ldrsb    r0, [r7, r0]             ; 0224FB0C d00097e1
	ldr      r0, [r5, r0, lsl #2]     ; 0224FB10 000195e7
	ldrsh    r0, [r0]                 ; 0224FB14 f000d0e1
	bl       Sub_02092408             ; 0224FB18 3a0af9eb
	mov      r0, #0x190               ; 0224FB1C 190ea0e3
	str      r0, [r4, #0x1c]          ; 0224FB20 1c0084e5
	ldr      r0, [r6]                 ; 0224FB24 000096e5
	mov      r1, #8                   ; 0224FB28 0810a0e3
	ldr      r0, [r0, #0x20]          ; 0224FB2C 200090e5
	add      sp, sp, #0x7c            ; 0224FB30 7cd08de2
	add      r0, r0, #0x200           ; 0224FB34 020c80e2
	strh     r1, [r0, #0x30]          ; 0224FB38 b013c0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224FB3C f08fbde8
.loc_0224FB40:
	mov      r5, #0x33                ; 0224FB40 3350a0e3
	mov      r0, r5                   ; 0224FB44 0500a0e1
	bl       Sub_02252A04             ; 0224FB48 ad0b00eb
	bl       Sub_02252C90             ; 0224FB4C 4f0c00eb
	bl       Sub_0224E918             ; 0224FB50 70fbffeb
	ldr      r2, [r6]                 ; 0224FB54 002096e5
	add      r0, r5, #0x1d0           ; 0224FB58 1d0e85e2
	ldr      r2, [r2, #0x20]          ; 0224FB5C 202092e5
	mov      r1, r8                   ; 0224FB60 0810a0e1
	add      r2, r2, #0x400           ; 0224FB64 012b82e2
	strh     r8, [r2, #0x3a]          ; 0224FB68 ba83c2e1
	bl       Sub_0208F134             ; 0224FB6C 70fdf8eb
	ldr      r0, [r6]                 ; 0224FB70 000096e5
	mov      r1, r8                   ; 0224FB74 0810a0e1
	ldr      r0, [r0, #0x20]          ; 0224FB78 200090e5
	mov      r2, r8                   ; 0224FB7C 0820a0e1
	add      r0, r0, #0x400           ; 0224FB80 010b80e2
	ldrsh    r0, [r0, #0x44]          ; 0224FB84 f404d0e1
	bl       Sub_020CBC38             ; 0224FB88 2af0f9eb
	mov      r1, r0                   ; 0224FB8C 0010a0e1
	ldr      r0, [r6]                 ; 0224FB90 000096e5
	ldr      r0, [r0, #0x20]          ; 0224FB94 200090e5
	add      r0, r0, #0x400           ; 0224FB98 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 0224FB9C fa03d0e1
	bl       Sub_020920CC             ; 0224FBA0 4909f9eb
	ldr      r3, [r6]                 ; 0224FBA4 003096e5
	mov      r5, #9                   ; 0224FBA8 0950a0e3
	ldr      r3, [r3, #0x20]          ; 0224FBAC 203093e5
	; ptr 0x02261208
	ldr      r1, [pc, #-0x2fc]        ; 0224FBB0 fc121fe5
	add      r3, r3, #0x400           ; 0224FBB4 013b83e2
	ldrsh    r3, [r3, #0x44]          ; 0224FBB8 f434d3e1
	mov      r0, r5                   ; 0224FBBC 0500a0e1
	mov      r2, r7                   ; 0224FBC0 0720a0e1
	bl       Sub_0224C194             ; 0224FBC4 72f1ffeb
	mov      r0, #0x190               ; 0224FBC8 190ea0e3
	str      r0, [r4, #0x1c]          ; 0224FBCC 1c0084e5
	ldr      r0, [r6]                 ; 0224FBD0 000096e5
	add      sp, sp, #0x7c            ; 0224FBD4 7cd08de2
	ldr      r0, [r0, #0x20]          ; 0224FBD8 200090e5
	add      r0, r0, #0x200           ; 0224FBDC 020c80e2
	strh     r5, [r0, #0x30]          ; 0224FBE0 b053c0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224FBE4 f08fbde8
.loc_0224FBE8:
	mov      r0, #0x34                ; 0224FBE8 3400a0e3
	bl       Sub_02252A04             ; 0224FBEC 840b00eb
	bl       Sub_02252C90             ; 0224FBF0 260c00eb
	bl       Sub_0224E918             ; 0224FBF4 47fbffeb
	ldr      r2, [r6]                 ; 0224FBF8 002096e5
	add      r0, r5, #2               ; 0224FBFC 020085e2
	ldr      r2, [r2, #0x20]          ; 0224FC00 202092e5
	mov      r1, r8                   ; 0224FC04 0810a0e1
	add      r2, r2, #0x400           ; 0224FC08 012b82e2
	strh     r8, [r2, #0x3a]          ; 0224FC0C ba83c2e1
	bl       Sub_0208F134             ; 0224FC10 47fdf8eb
	ldr      r0, [r6]                 ; 0224FC14 000096e5
	mov      r2, r8                   ; 0224FC18 0820a0e1
	ldr      r0, [r0, #0x20]          ; 0224FC1C 200090e5
	mov      r1, r7                   ; 0224FC20 0710a0e1
	add      r0, r0, #0x400           ; 0224FC24 010b80e2
	ldrsh    r0, [r0, #0x44]          ; 0224FC28 f404d0e1
	bl       Sub_020CBC38             ; 0224FC2C 01f0f9eb
	mov      r1, r0                   ; 0224FC30 0010a0e1
	ldr      r0, [r6]                 ; 0224FC34 000096e5
	ldr      r0, [r0, #0x20]          ; 0224FC38 200090e5
	add      r0, r0, #0x400           ; 0224FC3C 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 0224FC40 fa03d0e1
	add      r0, r0, #9               ; 0224FC44 090080e2
	lsl      r0, r0, #0x10            ; 0224FC48 0008a0e1
	asr      r0, r0, #0x10            ; 0224FC4C 4008a0e1
	bl       Sub_020920CC             ; 0224FC50 1d09f9eb
	ldr      r3, [r6]                 ; 0224FC54 003096e5
	; ptr 0x02261208
	ldr      r1, [pc, #-0x3a4]        ; 0224FC58 a4131fe5
	ldr      r3, [r3, #0x20]          ; 0224FC5C 203093e5
	mov      r2, r7                   ; 0224FC60 0720a0e1
	add      r3, r3, #0x400           ; 0224FC64 013b83e2
	ldrsh    r3, [r3, #0x44]          ; 0224FC68 f434d3e1
	mov      r0, #9                   ; 0224FC6C 0900a0e3
	bl       Sub_0224C530             ; 0224FC70 2ef2ffeb
	mov      r0, #0x190               ; 0224FC74 190ea0e3
	str      r0, [r4, #0x1c]          ; 0224FC78 1c0084e5
	ldr      r0, [r6]                 ; 0224FC7C 000096e5
	mov      r1, #0xa                 ; 0224FC80 0a10a0e3
	ldr      r0, [r0, #0x20]          ; 0224FC84 200090e5
	add      sp, sp, #0x7c            ; 0224FC88 7cd08de2
	add      r0, r0, #0x200           ; 0224FC8C 020c80e2
	strh     r1, [r0, #0x30]          ; 0224FC90 b013c0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224FC94 f08fbde8
.loc_0224FC98:
	mov      r5, #0x1f4               ; 0224FC98 7d5fa0e3
	bl       Sub_0224E918             ; 0224FC9C 1dfbffeb
	mov      r0, #0x1e                ; 0224FCA0 1e00a0e3
	bl       Sub_02252A04             ; 0224FCA4 560b00eb
	bl       Sub_02252C90             ; 0224FCA8 f80b00eb
	bl       Memcpy_0225295C          ; 0224FCAC 2a0b00eb
	ldr      r1, [r6]                 ; 0224FCB0 001096e5
	mov      r2, r7                   ; 0224FCB4 0720a0e1
	ldr      r1, [r1, #0x20]          ; 0224FCB8 201091e5
	add      r1, r1, #0x400           ; 0224FCBC 011b81e2
	strh     r0, [r1, #0x46]          ; 0224FCC0 b604c1e1
	ldr      r0, [r6]                 ; 0224FCC4 000096e5
	ldr      r1, [r0, #0x20]          ; 0224FCC8 201090e5
	add      r0, r1, #0x400           ; 0224FCCC 010b81e2
	ldrsh    r0, [r0, #0x46]          ; 0224FCD0 f604d0e1
	add      r1, r1, #0x238           ; 0224FCD4 8e1f81e2
	bl       Sub_0224B79C             ; 0224FCD8 afeeffeb
	ldr      r0, [r6]                 ; 0224FCDC 000096e5
	ldr      r0, [r0, #0x20]          ; 0224FCE0 200090e5
	add      r0, r0, #0x400           ; 0224FCE4 010b80e2
	ldrsh    r0, [r0, #0x46]          ; 0224FCE8 f604d0e1
	cmp      r0, #0                   ; 0224FCEC 000050e3
	beq      .loc_0224FD18            ; 0224FCF0 0800000a
	mov      r1, r8                   ; 0224FCF4 0810a0e1
	rsb      r0, r7, #0x204           ; 0224FCF8 810f67e2
	bl       Sub_0208F134             ; 0224FCFC 0cfdf8eb
	ldr      r0, [r6]                 ; 0224FD00 000096e5
	mov      r1, r7                   ; 0224FD04 0710a0e1
	ldr      r0, [r0, #0x20]          ; 0224FD08 200090e5
	add      r0, r0, #0x200           ; 0224FD0C 020c80e2
	ldrsh    r0, [r0, #0x38]          ; 0224FD10 f803d0e1
	bl       Sub_02090830             ; 0224FD14 c502f9eb
.loc_0224FD18:
	ldr      r0, [r6]                 ; 0224FD18 000096e5
	add      sp, sp, #0x7c            ; 0224FD1C 7cd08de2
	ldr      r0, [r0, #0x20]          ; 0224FD20 200090e5
	add      r0, r0, #0x200           ; 0224FD24 020c80e2
	strh     sl, [r0, #0x30]          ; 0224FD28 b0a3c0e1
	str      r5, [r4, #0x1c]          ; 0224FD2C 1c5084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224FD30 f08fbde8
.loc_0224FD34:
	mov      sb, #4                   ; 0224FD34 0490a0e3
	mov      r5, #0x1f4               ; 0224FD38 7d5fa0e3
	bl       Sub_0224E918             ; 0224FD3C f5faffeb
	mov      r0, #0x1f                ; 0224FD40 1f00a0e3
	bl       Sub_02252A04             ; 0224FD44 2e0b00eb
	bl       Sub_02252C90             ; 0224FD48 d00b00eb
	bl       Memcpy_022528E4          ; 0224FD4C e40a00eb
	ldr      r1, [r6]                 ; 0224FD50 001096e5
	mov      r2, r7                   ; 0224FD54 0720a0e1
	ldr      r1, [r1, #0x20]          ; 0224FD58 201091e5
	add      r1, r1, #0x400           ; 0224FD5C 011b81e2
	strh     r0, [r1, #0x46]          ; 0224FD60 b604c1e1
	ldr      r0, [r6]                 ; 0224FD64 000096e5
	ldr      r1, [r0, #0x20]          ; 0224FD68 201090e5
	add      r0, r1, #0x400           ; 0224FD6C 010b81e2
	ldrsh    r0, [r0, #0x46]          ; 0224FD70 f604d0e1
	add      r1, r1, #0x238           ; 0224FD74 8e1f81e2
	bl       Sub_0224B4A0             ; 0224FD78 c8edffeb
	ldr      r0, [r6]                 ; 0224FD7C 000096e5
	ldr      r0, [r0, #0x20]          ; 0224FD80 200090e5
	add      r0, r0, #0x400           ; 0224FD84 010b80e2
	ldrsh    r0, [r0, #0x46]          ; 0224FD88 f604d0e1
	cmp      r0, #0                   ; 0224FD8C 000050e3
	beq      .loc_0224FDB8            ; 0224FD90 0800000a
	mov      r1, r8                   ; 0224FD94 0810a0e1
	rsb      r0, r7, #0x204           ; 0224FD98 810f67e2
	bl       Sub_0208F134             ; 0224FD9C e4fcf8eb
	ldr      r0, [r6]                 ; 0224FDA0 000096e5
	mov      r1, r7                   ; 0224FDA4 0710a0e1
	ldr      r0, [r0, #0x20]          ; 0224FDA8 200090e5
	add      r0, r0, #0x200           ; 0224FDAC 020c80e2
	ldrsh    r0, [r0, #0x38]          ; 0224FDB0 f803d0e1
	bl       Sub_02090ED8             ; 0224FDB4 4704f9eb
.loc_0224FDB8:
	ldr      r0, [r6]                 ; 0224FDB8 000096e5
	add      sp, sp, #0x7c            ; 0224FDBC 7cd08de2
	ldr      r0, [r0, #0x20]          ; 0224FDC0 200090e5
	add      r0, r0, #0x200           ; 0224FDC4 020c80e2
	strh     sb, [r0, #0x30]          ; 0224FDC8 b093c0e1
	str      r5, [r4, #0x1c]          ; 0224FDCC 1c5084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224FDD0 f08fbde8
.loc_0224FDD4:
	mov      sb, #5                   ; 0224FDD4 0590a0e3
	mov      r5, #0x1f4               ; 0224FDD8 7d5fa0e3
	bl       Sub_0224E918             ; 0224FDDC cdfaffeb
	mov      r0, #0x20                ; 0224FDE0 2000a0e3
	bl       Sub_02252A04             ; 0224FDE4 060b00eb
	bl       Sub_02252C90             ; 0224FDE8 a80b00eb
	bl       Sub_022527D0             ; 0224FDEC 770a00eb
	ldr      r1, [r6]                 ; 0224FDF0 001096e5
	mov      r2, r7                   ; 0224FDF4 0720a0e1
	ldr      r1, [r1, #0x20]          ; 0224FDF8 201091e5
	add      r1, r1, #0x400           ; 0224FDFC 011b81e2
	strh     r0, [r1, #0x46]          ; 0224FE00 b604c1e1
	ldr      r0, [r6]                 ; 0224FE04 000096e5
	ldr      r1, [r0, #0x20]          ; 0224FE08 201090e5
	add      r0, r1, #0x400           ; 0224FE0C 010b81e2
	ldrsh    r0, [r0, #0x46]          ; 0224FE10 f604d0e1
	add      r1, r1, #0x238           ; 0224FE14 8e1f81e2
	bl       Sub_0224BB1C             ; 0224FE18 3fefffeb
	ldr      r0, [r6]                 ; 0224FE1C 000096e5
	ldr      r0, [r0, #0x20]          ; 0224FE20 200090e5
	add      r0, r0, #0x400           ; 0224FE24 010b80e2
	ldrsh    r0, [r0, #0x46]          ; 0224FE28 f604d0e1
	cmp      r0, #0                   ; 0224FE2C 000050e3
	beq      .loc_0224FE58            ; 0224FE30 0800000a
	mov      r1, r8                   ; 0224FE34 0810a0e1
	rsb      r0, r7, #0x204           ; 0224FE38 810f67e2
	bl       Sub_0208F134             ; 0224FE3C bcfcf8eb
	ldr      r0, [r6]                 ; 0224FE40 000096e5
	mov      r1, r7                   ; 0224FE44 0710a0e1
	ldr      r0, [r0, #0x20]          ; 0224FE48 200090e5
	add      r0, r0, #0x200           ; 0224FE4C 020c80e2
	ldrsh    r0, [r0, #0x38]          ; 0224FE50 f803d0e1
	bl       Sub_02091270             ; 0224FE54 0505f9eb
.loc_0224FE58:
	ldr      r0, [r6]                 ; 0224FE58 000096e5
	add      sp, sp, #0x7c            ; 0224FE5C 7cd08de2
	ldr      r0, [r0, #0x20]          ; 0224FE60 200090e5
	add      r0, r0, #0x200           ; 0224FE64 020c80e2
	strh     sb, [r0, #0x30]          ; 0224FE68 b093c0e1
	str      r5, [r4, #0x1c]          ; 0224FE6C 1c5084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224FE70 f08fbde8
.loc_0224FE74:
	mov      sb, #6                   ; 0224FE74 0690a0e3
	mov      r5, #0x1f4               ; 0224FE78 7d5fa0e3
	bl       Sub_0224E918             ; 0224FE7C a5faffeb
	mov      r0, #0x21                ; 0224FE80 2100a0e3
	bl       Sub_02252A04             ; 0224FE84 de0a00eb
	bl       Sub_02252C90             ; 0224FE88 800b00eb
	bl       Sub_022526B8             ; 0224FE8C 090a00eb
	ldr      r1, [r6]                 ; 0224FE90 001096e5
	mov      r2, r7                   ; 0224FE94 0720a0e1
	ldr      r1, [r1, #0x20]          ; 0224FE98 201091e5
	add      r1, r1, #0x400           ; 0224FE9C 011b81e2
	strh     r0, [r1, #0x46]          ; 0224FEA0 b604c1e1
	ldr      r0, [r6]                 ; 0224FEA4 000096e5
	ldr      r1, [r0, #0x20]          ; 0224FEA8 201090e5
	add      r0, r1, #0x400           ; 0224FEAC 010b81e2
	ldrsh    r0, [r0, #0x46]          ; 0224FEB0 f604d0e1
	add      r1, r1, #0x238           ; 0224FEB4 8e1f81e2
	bl       Sub_0224BE88             ; 0224FEB8 f2efffeb
	ldr      r0, [r6]                 ; 0224FEBC 000096e5
	ldr      r0, [r0, #0x20]          ; 0224FEC0 200090e5
	add      r0, r0, #0x400           ; 0224FEC4 010b80e2
	ldrsh    r0, [r0, #0x46]          ; 0224FEC8 f604d0e1
	cmp      r0, #0                   ; 0224FECC 000050e3
	beq      .loc_0224FEF8            ; 0224FED0 0800000a
	mov      r1, r8                   ; 0224FED4 0810a0e1
	rsb      r0, r7, #0x204           ; 0224FED8 810f67e2
	bl       Sub_0208F134             ; 0224FEDC 94fcf8eb
	ldr      r0, [r6]                 ; 0224FEE0 000096e5
	mov      r1, r7                   ; 0224FEE4 0710a0e1
	ldr      r0, [r0, #0x20]          ; 0224FEE8 200090e5
	add      r0, r0, #0x200           ; 0224FEEC 020c80e2
	ldrsh    r0, [r0, #0x38]          ; 0224FEF0 f803d0e1
	bl       Sub_02091840             ; 0224FEF4 5106f9eb
.loc_0224FEF8:
	ldr      r0, [r6]                 ; 0224FEF8 000096e5
	add      sp, sp, #0x7c            ; 0224FEFC 7cd08de2
	ldr      r0, [r0, #0x20]          ; 0224FF00 200090e5
	add      r0, r0, #0x200           ; 0224FF04 020c80e2
	strh     sb, [r0, #0x30]          ; 0224FF08 b093c0e1
	str      r5, [r4, #0x1c]          ; 0224FF0C 1c5084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224FF10 f08fbde8
.loc_0224FF14:
	add      r1, r1, #1               ; 0224FF14 011081e2
	mov      r0, #0x35                ; 0224FF18 3500a0e3
	str      r1, [r4, #0x1c]          ; 0224FF1C 1c1084e5
	bl       Sub_02252A04             ; 0224FF20 b70a00eb
	bl       Sub_02252C90             ; 0224FF24 590b00eb
	add      sp, sp, #0x7c            ; 0224FF28 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224FF2C f08fbde8
.loc_0224FF30:
	add      r1, r1, #1               ; 0224FF30 011081e2
	mov      r0, sl                   ; 0224FF34 0a00a0e1
	str      r1, [r4, #0x1c]          ; 0224FF38 1c1084e5
	bl       Sub_0224D93C             ; 0224FF3C 7ef6ffeb
	ldr      r0, [r6]                 ; 0224FF40 000096e5
	ldr      r0, [r0, #0x20]          ; 0224FF44 200090e5
	add      r0, r0, #0x400           ; 0224FF48 010b80e2
	strh     r8, [r0, #0x44]          ; 0224FF4C b484c0e1
	ldr      r0, [r6]                 ; 0224FF50 000096e5
	ldr      r0, [r0, #0x20]          ; 0224FF54 200090e5
	add      r0, r0, #0x400           ; 0224FF58 010b80e2
	ldrsh    r0, [r0, #0x44]          ; 0224FF5C f404d0e1
	bl       Sub_0224DC34             ; 0224FF60 33f7ffeb
	mov      r1, r8                   ; 0224FF64 0810a0e1
	add      r0, sl, #0x200           ; 0224FF68 020c8ae2
	bl       Sub_0208F134             ; 0224FF6C 70fcf8eb
	ldr      r0, [r6]                 ; 0224FF70 000096e5
	ldr      r0, [r0, #0x20]          ; 0224FF74 200090e5
	add      r0, r0, #0x400           ; 0224FF78 010b80e2
	ldrsh    r0, [r0, #0x44]          ; 0224FF7C f404d0e1
	bl       Sub_02092518             ; 0224FF80 6409f9eb
	add      sp, sp, #0x7c            ; 0224FF84 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224FF88 f08fbde8
.loc_0224FF8C:
	bl       Sub_0224DC1C             ; 0224FF8C 22f7ffeb
	cmp      r0, #0                   ; 0224FF90 000050e3
	beq      .loc_0224FFC4            ; 0224FF94 0a00000a
	rsb      r0, r5, #0x200           ; 0224FF98 020c65e2
	bl       Sub_0224DC34             ; 0224FF9C 24f7ffeb
	ldr      r1, [r6]                 ; 0224FFA0 001096e5
	ldr      r1, [r1, #0x20]          ; 0224FFA4 201091e5
	add      r1, r1, #0x400           ; 0224FFA8 011b81e2
	strh     r0, [r1, #0x44]          ; 0224FFAC b404c1e1
	ldr      r0, [r6]                 ; 0224FFB0 000096e5
	ldr      r0, [r0, #0x20]          ; 0224FFB4 200090e5
	add      r0, r0, #0x400           ; 0224FFB8 010b80e2
	ldrsh    r0, [r0, #0x44]          ; 0224FFBC f404d0e1
	bl       Sub_02092518             ; 0224FFC0 5409f9eb
.loc_0224FFC4:
	bl       Sub_0224DBFC             ; 0224FFC4 0cf7ffeb
	mov      r5, r0                   ; 0224FFC8 0050a0e1
	mvn      r1, #2                   ; 0224FFCC 0210e0e3
	cmp      r5, r1                   ; 0224FFD0 010055e1
	addeq    sp, sp, #0x7c            ; 0224FFD4 7cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224FFD8 f08fbd08
	add      r0, r1, #1               ; 0224FFDC 010081e2
	cmp      r5, r0                   ; 0224FFE0 000055e1
	beq      .loc_0224FFFC            ; 0224FFE4 0400000a
	add      r0, r1, #2               ; 0224FFE8 020081e2
	cmp      r5, r0                   ; 0224FFEC 000055e1
	addeq    sp, sp, #0x7c            ; 0224FFF0 7cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224FFF4 f08fbd08
	b        .loc_02250024            ; 0224FFF8 090000ea
.loc_0224FFFC:
	bl       Sub_0224DBC8             ; 0224FFFC f1f6ffeb
	bl       Sub_0208F2F8             ; 02250000 bcfcf8eb
	ldr      r1, [r4, #0x1c]          ; 02250004 1c1094e5
	mov      r0, #0x17                ; 02250008 1700a0e3
	add      r1, r1, #1               ; 0225000C 011081e2
	str      r1, [r4, #0x1c]          ; 02250010 1c1084e5
	bl       Sub_02252A04             ; 02250014 7a0a00eb
	bl       Sub_02252C90             ; 02250018 1c0b00eb
	add      sp, sp, #0x7c            ; 0225001C 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250020 f08fbde8
.loc_02250024:
	mov      r0, #1                   ; 02250024 0100a0e3
	bl       Sub_0224DBE4             ; 02250028 edf6ffeb
	ldr      r0, [r6]                 ; 0225002C 000096e5
	ldr      r0, [r0, #0x20]          ; 02250030 200090e5
	add      r0, r0, #0x400           ; 02250034 010b80e2
	strh     r5, [r0, #0x44]          ; 02250038 b454c0e1
	ldr      r0, [r6]                 ; 0225003C 000096e5
	ldr      r0, [r0, #0x20]          ; 02250040 200090e5
	add      r0, r0, #0x400           ; 02250044 010b80e2
	ldrsh    r0, [r0, #0x44]          ; 02250048 f404d0e1
	bl       FarmGetName              ; 0225004C 107af9eb
	mov      r7, r0                   ; 02250050 0070a0e1
	mov      r0, #0x36                ; 02250054 3600a0e3
	bl       Sub_02252A04             ; 02250058 690a00eb
	mov      r6, r0                   ; 0225005C 0060a0e1
	mov      r0, #0x37                ; 02250060 3700a0e3
	bl       Sub_02252A04             ; 02250064 660a00eb
	mov      r5, r0                   ; 02250068 0050a0e1
	mov      r0, sl                   ; 0225006C 0a00a0e1
	bl       Sub_02252A04             ; 02250070 630a00eb
	str      sb, [sp]                 ; 02250074 00908de5
	str      sb, [sp, #4]             ; 02250078 04908de5
	mov      r3, r0                   ; 0225007C 0030a0e1
	mov      r1, r6                   ; 02250080 0610a0e1
	mov      r2, r5                   ; 02250084 0520a0e1
	mov      r0, r7                   ; 02250088 0700a0e1
	str      sb, [sp, #8]             ; 0225008C 08908de5
	bl       Sub_02252B48             ; 02250090 ac0a00eb
	add      r0, sl, #0x12c           ; 02250094 4b0f8ae2
	add      sp, sp, #0x7c            ; 02250098 7cd08de2
	str      r0, [r4, #0x1c]          ; 0225009C 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022500A0 f08fbde8
.loc_022500A4:
	ldr      r0, [r6]                 ; 022500A4 000096e5
	; ptr 0x02261382
	ldr      r1, [pc, #-0x810]        ; 022500A8 10181fe5
	ldr      r0, [r0, #0x20]          ; 022500AC 200090e5
	add      r0, r0, #0x200           ; 022500B0 020c80e2
	ldrsh    r0, [r0, #0x2e]          ; 022500B4 fe02d0e1
	add      r0, r0, r0, lsl #2       ; 022500B8 000180e0
	ldrsb    r0, [r1, r0]             ; 022500BC d00091e1
	bl       Sub_0224D93C             ; 022500C0 1df6ffeb
	add      sp, sp, #0x7c            ; 022500C4 7cd08de2
	str      r7, [r4, #0x1c]          ; 022500C8 1c7084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022500CC f08fbde8
.loc_022500D0:
	bl       Sub_0224E918             ; 022500D0 10faffeb
	add      r0, sp, #0x6c            ; 022500D4 6c008de2
	mov      r1, #1                   ; 022500D8 0110a0e3
	bl       Sub_020CA4BC             ; 022500DC f6e8f9eb
	cmp      r0, #0                   ; 022500E0 000050e3
	bne      .loc_0225010C            ; 022500E4 0800001a
	bl       Sub_0208F2F8             ; 022500E8 82fcf8eb
	bl       Thunk_0224CAA0           ; 022500EC 6bf2ffeb
	ldr      r1, [r4, #0x1c]          ; 022500F0 1c1094e5
	mov      r0, #2                   ; 022500F4 0200a0e3
	add      r1, r1, #1               ; 022500F8 011081e2
	str      r1, [r4, #0x1c]          ; 022500FC 1c1084e5
	bl       SoundEffectPlay          ; 02250100 33f0f8eb
	add      sp, sp, #0x7c            ; 02250104 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250108 f08fbde8
.loc_0225010C:
	bl       Thunk_0224CAAC           ; 0225010C 66f2ffeb
	mov      r1, #1                   ; 02250110 0110a0e3
	sub      r1, r1, #4               ; 02250114 041041e2
	cmp      r0, r1                   ; 02250118 010050e1
	beq      .loc_022504C4            ; 0225011C e800000a
	mov      r1, #1                   ; 02250120 0110a0e3
	sub      r1, r1, #3               ; 02250124 031041e2
	cmp      r0, r1                   ; 02250128 010050e1
	beq      .loc_02250148            ; 0225012C 0500000a
	mov      r1, #1                   ; 02250130 0110a0e3
	sub      r1, r1, #2               ; 02250134 021041e2
	cmp      r0, r1                   ; 02250138 010050e1
	beq      .loc_022504C4            ; 0225013C e000000a
	ldr      r7, [pc, #-0x8b0]        ; 02250140 b0781fe5
	b        .loc_02250160            ; 02250144 050000ea
.loc_02250148:
	bl       Sub_0208F2F8             ; 02250148 6afcf8eb
	bl       Thunk_0224CAA0           ; 0225014C 53f2ffeb
	ldr      r0, [r4, #0x1c]          ; 02250150 1c0094e5
	add      r0, r0, #1               ; 02250154 010080e2
	str      r0, [r4, #0x1c]          ; 02250158 1c0084e5
	b        .loc_022504C4            ; 0225015C d80000ea
.loc_02250160:
	ldr      r0, [r7]                 ; 02250160 000097e5
	add      r2, r8, #1               ; 02250164 012088e2
	ldr      r1, [r0, #0x20]          ; 02250168 201090e5
	lsl      r0, r2, #0x10            ; 0225016C 0208a0e1
	add      r1, r1, #0x400           ; 02250170 011b81e2
	ldrsh    r2, [r1, #0x3e]          ; 02250174 fe23d1e1
	lsr      sb, r0, #0x10            ; 02250178 2098a0e1
	mov      r5, #0x63                ; 0225017C 6350a0e3
	add      r0, r2, #1               ; 02250180 010082e2
	strh     r0, [r1, #0x3e]          ; 02250184 be03c1e1
	bl       Thunk_0224CAE8           ; 02250188 56f2ffeb
	ldr      r1, [r7]                 ; 0225018C 001097e5
	mov      r7, r0                   ; 02250190 0070a0e1
	ldr      r0, [r1, #0x20]          ; 02250194 200091e5
	add      r1, r0, #0x200           ; 02250198 021c80e2
	ldrsh    r2, [r1, #0x30]          ; 0225019C f023d1e1
	cmp      r2, #0xa                 ; 022501A0 0a0052e3
	addls    pc, pc, r2, lsl #2       ; 022501A4 02f18f90
	b        .loc_02250240            ; 022501A8 240000ea
.loc_022501AC:
	b        .loc_02250240            ; 022501AC 230000ea
.loc_022501B0:
	b        .loc_022501F4            ; 022501B0 0f0000ea
.loc_022501B4:
	b        .loc_022501D8            ; 022501B4 070000ea
.loc_022501B8:
	b        .loc_02250240            ; 022501B8 200000ea
.loc_022501BC:
	b        .loc_02250240            ; 022501BC 1f0000ea
.loc_022501C0:
	b        .loc_02250240            ; 022501C0 1e0000ea
.loc_022501C4:
	b        .loc_02250240            ; 022501C4 1d0000ea
.loc_022501C8:
	b        .loc_02250200            ; 022501C8 0c0000ea
.loc_022501CC:
	b        .loc_0225021C            ; 022501CC 120000ea
.loc_022501D0:
	b        .loc_02250238            ; 022501D0 180000ea
.loc_022501D4:
	b        .loc_02250238            ; 022501D4 170000ea
.loc_022501D8:
	ldrsh    r3, [r1, #0x2e]          ; 022501D8 fe32d1e1
	; ptr 0x0226137E
	ldr      r2, [pc, #-0x934]        ; 022501DC 34291fe5
.loc_022501E0:
	add      r3, r3, r3, lsl #2       ; 022501E0 033183e0
	ldrsb    r2, [r2, r3]             ; 022501E4 d32092e1
	; ptr 0x022613BC
	ldr      r1, [pc, #-0x944]        ; 022501E8 44191fe5
.loc_022501EC:
	ldr      r6, [r1, r2, lsl #2]     ; 022501EC 026191e7
	b        .loc_02250240            ; 022501F0 120000ea
.loc_022501F4:
	ldrsh    r3, [r1, #0x2e]          ; 022501F4 fe32d1e1
	; ptr 0x0226137F
	ldr      r2, [pc, #-0x958]        ; 022501F8 58291fe5
	b        .loc_022501E0            ; 022501FC f7ffffea
.loc_02250200:
	ldrsh    r3, [r1, #0x2e]          ; 02250200 fe32d1e1
	; ptr 0x02261380
	ldr      r2, [pc, #-0x958]        ; 02250204 58291fe5
	; ptr 0x022613BC
	ldr      r1, [pc, #-0x964]        ; 02250208 64191fe5
	add      r3, r3, r3, lsl #2       ; 0225020C 033183e0
	ldrsb    r2, [r2, r3]             ; 02250210 d32092e1
	mov      r5, #9                   ; 02250214 0950a0e3
	b        .loc_022501EC            ; 02250218 f3ffffea
.loc_0225021C:
	ldrsh    r3, [r1, #0x2e]          ; 0225021C fe32d1e1
	; ptr 0x02261381
	ldr      r2, [pc, #-0x970]        ; 02250220 70291fe5
	; ptr 0x022613BC
	ldr      r1, [pc, #-0x980]        ; 02250224 80191fe5
	add      r3, r3, r3, lsl #2       ; 02250228 033183e0
	ldrsb    r2, [r2, r3]             ; 0225022C d32092e1
	mov      r5, #1                   ; 02250230 0150a0e3
	b        .loc_022501EC            ; 02250234 ecffffea
.loc_02250238:
	; ptr 0x02261208
	ldr      r6, [pc, #-0x984]        ; 02250238 84691fe5
	mov      r5, #1                   ; 0225023C 0150a0e3
.loc_02250240:
	lsl      r1, r7, #1               ; 02250240 8710a0e1
	ldrsh    r1, [r6, r1]             ; 02250244 f11096e1
	add      r0, r0, #0x400           ; 02250248 010b80e2
	strh     r1, [r0, #0x3a]          ; 0225024C ba13c0e1
	bl       Sub_0224E938             ; 02250250 b8f9ffeb
	ldr      r8, [pc, #-0x9c4]        ; 02250254 c4891fe5
	ldr      r0, [r8]                 ; 02250258 000098e5
	ldr      r1, [r0, #0x20]          ; 0225025C 201090e5
	add      r0, r1, #0x200           ; 02250260 020c81e2
	ldrsh    r0, [r0, #0x30]          ; 02250264 f003d0e1
	cmp      r0, #0xa                 ; 02250268 0a0050e3
	addls    pc, pc, r0, lsl #2       ; 0225026C 00f18f90
	b        .loc_022504C4            ; 02250270 930000ea
.loc_02250274:
	b        .loc_022504C4            ; 02250274 920000ea
.loc_02250278:
	b        .loc_022502A0            ; 02250278 080000ea
.loc_0225027C:
	b        .loc_022502A0            ; 0225027C 070000ea
.loc_02250280:
	b        .loc_022504C4            ; 02250280 8f0000ea
.loc_02250284:
	b        .loc_022504C4            ; 02250284 8e0000ea
.loc_02250288:
	b        .loc_022504C4            ; 02250288 8d0000ea
.loc_0225028C:
	b        .loc_022504C4            ; 0225028C 8c0000ea
.loc_02250290:
	b        .loc_022502A0            ; 02250290 020000ea
.loc_02250294:
	b        .loc_02250358            ; 02250294 2f0000ea
.loc_02250298:
	b        .loc_022503D0            ; 02250298 4c0000ea
.loc_0225029C:
	b        .loc_022503D0            ; 0225029C 4b0000ea
.loc_022502A0:
	add      r0, r1, #0x400           ; 022502A0 010b81e2
	ldrsh    r0, [r0, #0x3a]          ; 022502A4 fa03d0e1
	mov      fp, #0                   ; 022502A8 00b0a0e3
	bl       InventoryGetCountB       ; 022502AC 4274f9eb
	cmp      r0, r5                   ; 022502B0 050050e1
	blt      .loc_022502C4            ; 022502B4 020000ba
	ldr      r1, [pc, #0xf54]         ; 022502B8 541f9fe5
	mov      r0, #1                   ; 022502BC 0100a0e3
	b        .loc_022504BC            ; 022502C0 7d0000ea
.loc_022502C4:
	ldr      r0, [r8]                 ; 022502C4 000098e5
	ldr      r0, [r0, #0x20]          ; 022502C8 200090e5
	add      r0, r0, #0x400           ; 022502CC 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 022502D0 fa03d0e1
	bl       ItemGetRecord            ; 022502D4 8271f9eb
	mov      r5, r0                   ; 022502D8 0050a0e1
	bl       BitsGet                  ; 022502DC 5175f9eb
	ldr      r1, [r5, #8]             ; 022502E0 081095e5
	cmp      r1, r0                   ; 022502E4 000051e1
	mov      r0, #1                   ; 022502E8 0100a0e3
	bls      .loc_022502F4            ; 022502EC 0000009a
	b        .loc_022504A0            ; 022502F0 6a0000ea
.loc_022502F4:
	ldr      r1, [pc, #0xf1c]         ; 022502F4 1c1f9fe5
	str      r1, [r4, #0x1c]          ; 022502F8 1c1084e5
	mov      r4, #9                   ; 022502FC 0940a0e3
	bl       Thunk_0224CAB8           ; 02250300 ecf1ffeb
	ldr      r0, [r8]                 ; 02250304 000098e5
	ldr      r0, [r0, #0x20]          ; 02250308 200090e5
	add      r0, r0, #0x200           ; 0225030C 020c80e2
	ldrsh    r0, [r0, #0x30]          ; 02250310 f003d0e1
	cmp      r0, #7                   ; 02250314 070050e3
	mov      r0, #0x22                ; 02250318 2200a0e3
	bne      .loc_02250340            ; 0225031C 0700001a
	bl       Sub_02252A04             ; 02250320 b70900eb
	stm      sp, {r4, fp}             ; 02250324 10088de8
	sub      r1, fp, #1               ; 02250328 01104be2
.loc_0225032C:
	lsl      r2, r7, #1               ; 0225032C 8720a0e1
	ldrsh    r3, [r6, r2]             ; 02250330 f23096e1
	mov      r2, r1                   ; 02250334 0120a0e1
	bl       Format_0224CAF4          ; 02250338 edf1ffeb
	b        .loc_022504C4            ; 0225033C 600000ea
.loc_02250340:
	bl       Sub_02252A04             ; 02250340 af0900eb
	mov      r1, #0x63                ; 02250344 6310a0e3
	str      r1, [sp]                 ; 02250348 00108de5
	sub      r1, fp, #1               ; 0225034C 01104be2
	str      fp, [sp, #4]             ; 02250350 04b08de5
	b        .loc_0225032C            ; 02250354 f4ffffea
.loc_02250358:
	add      r0, r1, #0x400           ; 02250358 010b81e2
	ldrsh    r0, [r0, #0x3a]          ; 0225035C fa03d0e1
	mov      r6, #1                   ; 02250360 0160a0e3
	bl       InventoryGetCountB       ; 02250364 1474f9eb
	cmp      r0, r5                   ; 02250368 050050e1
	blt      .loc_02250378            ; 0225036C 010000ba
	ldr      r1, [pc, #0xe9c]         ; 02250370 9c1e9fe5
	b        .loc_022503A4            ; 02250374 0a0000ea
.loc_02250378:
	ldr      r0, [r8]                 ; 02250378 000098e5
	ldr      r0, [r0, #0x20]          ; 0225037C 200090e5
	add      r0, r0, #0x400           ; 02250380 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 02250384 fa03d0e1
	bl       ItemGetRecord            ; 02250388 5571f9eb
	mov      r5, r0                   ; 0225038C 0050a0e1
	bl       BitsGet                  ; 02250390 2475f9eb
	ldr      r1, [r5, #8]             ; 02250394 081095e5
	cmp      r1, r0                   ; 02250398 000051e1
	bls      .loc_022503AC            ; 0225039C 0200009a
	mov      r1, #0x1a4               ; 022503A0 691fa0e3
.loc_022503A4:
	mov      r0, r6                   ; 022503A4 0600a0e1
	b        .loc_022504BC            ; 022503A8 430000ea
.loc_022503AC:
	mov      r0, r6                   ; 022503AC 0600a0e1
	bl       Thunk_0224CAB8           ; 022503B0 c0f1ffeb
	rsb      r0, r6, #0x19c           ; 022503B4 670f66e2
	str      r0, [r4, #0x1c]          ; 022503B8 1c0084e5
	ldr      r0, [r8]                 ; 022503BC 000098e5
	ldr      r0, [r0, #0x20]          ; 022503C0 200090e5
	add      r0, r0, #0x400           ; 022503C4 010b80e2
	strh     r6, [r0, #0x38]          ; 022503C8 b863c0e1
	b        .loc_022504C4            ; 022503CC 3c0000ea
.loc_022503D0:
	cmp      r0, #9                   ; 022503D0 090050e3
	ldr      r5, [pc, #-0xb44]        ; 022503D4 445b1fe5
	bne      .loc_02250428            ; 022503D8 1200001a
	add      r0, r1, #0x400           ; 022503DC 010b81e2
	ldrsh    r1, [r0, #0x3a]          ; 022503E0 fa13d0e1
	ldrsh    r0, [r0, #0x44]          ; 022503E4 f404d0e1
	mov      r6, #0                   ; 022503E8 0060a0e3
	lsl      r2, r1, #0x18            ; 022503EC 012ca0e1
	mov      r1, r6                   ; 022503F0 0610a0e1
	asr      r2, r2, #0x18            ; 022503F4 422ca0e1
	bl       Sub_020CBC38             ; 022503F8 0eeef9eb
	ldr      r1, [r8]                 ; 022503FC 001098e5
	mov      fp, r0                   ; 02250400 00b0a0e1
	ldr      r0, [r1, #0x20]          ; 02250404 200091e5
	add      r1, fp, #1               ; 02250408 01108be2
	add      r0, r0, #0x400           ; 0225040C 010b80e2
	lsl      r1, r1, #0x10            ; 02250410 0118a0e1
	ldrsh    r0, [r0, #0x3a]          ; 02250414 fa03d0e1
	mov      r2, r6                   ; 02250418 0620a0e1
	asr      r1, r1, #0x10            ; 0225041C 4118a0e1
	bl       Sub_020CBB74             ; 02250420 d3edf9eb
	str      r0, [sp, #0x60]          ; 02250424 60008de5
.loc_02250428:
	ldr      r0, [r5]                 ; 02250428 000095e5
	mov      r6, #1                   ; 0225042C 0160a0e3
	ldr      r1, [r0, #0x20]          ; 02250430 201090e5
	add      r0, r1, #0x200           ; 02250434 020c81e2
	ldrsh    r0, [r0, #0x30]          ; 02250438 f003d0e1
	cmp      r0, #0xa                 ; 0225043C 0a0050e3
	bne      .loc_0225048C            ; 02250440 1100001a
	add      r0, r1, #0x400           ; 02250444 010b81e2
	ldrsh    r1, [r0, #0x3a]          ; 02250448 fa13d0e1
	ldrsh    r0, [r0, #0x44]          ; 0225044C f404d0e1
	lsl      r2, r1, #0x18            ; 02250450 012ca0e1
	mov      r1, r6                   ; 02250454 0610a0e1
	asr      r2, r2, #0x18            ; 02250458 422ca0e1
	bl       Sub_020CBC38             ; 0225045C f5edf9eb
	ldr      r1, [r5]                 ; 02250460 001095e5
	mov      fp, r0                   ; 02250464 00b0a0e1
	ldr      r0, [r1, #0x20]          ; 02250468 200091e5
	add      r1, fp, #1               ; 0225046C 01108be2
	add      r0, r0, #0x400           ; 02250470 010b80e2
	lsl      r1, r1, #0x10            ; 02250474 0118a0e1
	ldrsh    r0, [r0, #0x3a]          ; 02250478 fa03d0e1
	mov      r2, r6                   ; 0225047C 0620a0e1
	asr      r1, r1, #0x10            ; 02250480 4118a0e1
	bl       Sub_020CBB74             ; 02250484 baedf9eb
	str      r0, [sp, #0x60]          ; 02250488 60008de5
.loc_0225048C:
	bl       BitsGet                  ; 0225048C e574f9eb
	ldr      r1, [sp, #0x60]          ; 02250490 60109de5
	cmp      r1, r0                   ; 02250494 000051e1
	mov      r0, #1                   ; 02250498 0100a0e3
	ble      .loc_022504A8            ; 0225049C 010000da
.loc_022504A0:
	mov      r1, #0x1a4               ; 022504A0 691fa0e3
	b        .loc_022504BC            ; 022504A4 040000ea
.loc_022504A8:
	cmp      fp, #0xa                 ; 022504A8 0a005be3
	blt      .loc_022504B8            ; 022504AC 010000ba
	ldr      r1, [pc, #0xd64]         ; 022504B0 641d9fe5
	b        .loc_022504BC            ; 022504B4 000000ea
.loc_022504B8:
	ldr      r1, [pc, #-0xc24]        ; 022504B8 241c1fe5
.loc_022504BC:
	str      r1, [r4, #0x1c]          ; 022504BC 1c1084e5
	bl       Thunk_0224CAB8           ; 022504C0 7cf1ffeb
.loc_022504C4:
	; ptr 0x02261208
	ldr      r6, [pc, #-0xc10]        ; 022504C4 106c1fe5
	; ptr 0x022613BC
	ldr      r7, [pc, #-0xc24]        ; 022504C8 247c1fe5
	mov      r4, #0                   ; 022504CC 0040a0e3
	ldr      r5, [pc, #-0xc40]        ; 022504D0 405c1fe5
	bl       Thunk_0224CADC           ; 022504D4 80f1ffeb
	cmp      r0, #1                   ; 022504D8 010050e3
	beq      .loc_022504F8            ; 022504DC 0500000a
	ldr      r0, [r5]                 ; 022504E0 000095e5
	ldr      r0, [r0, #0x20]          ; 022504E4 200090e5
	add      r0, r0, #0x400           ; 022504E8 010b80e2
	ldrsh    r0, [r0, #0x3c]          ; 022504EC fc03d0e1
	cmp      r0, #0                   ; 022504F0 000050e3
	beq      .loc_02250524            ; 022504F4 0a00000a
.loc_022504F8:
	ldr      r0, [r5]                 ; 022504F8 000095e5
	ldr      r0, [r0, #0x20]          ; 022504FC 200090e5
	add      r0, r0, #0x400           ; 02250500 010b80e2
	strh     r4, [r0, #0x3c]          ; 02250504 bc43c0e1
	ldr      r0, [r5]                 ; 02250508 000095e5
	ldr      r0, [r0, #0x20]          ; 0225050C 200090e5
	add      r0, r0, #0x400           ; 02250510 010b80e2
	ldrsh    r1, [r0, #0x3e]          ; 02250514 fe13d0e1
	add      r1, r1, #1               ; 02250518 011081e2
	strh     r1, [r0, #0x3e]          ; 0225051C be13c0e1
	bl       Sub_0224E56C             ; 02250520 11f8ffeb
.loc_02250524:
	cmp      sl, #0                   ; 02250524 00005ae3
	beq      .loc_02250538            ; 02250528 0200000a
	cmp      sb, #0                   ; 0225052C 000059e3
	addeq    sp, sp, #0x7c            ; 02250530 7cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250534 f08fbd08
.loc_02250538:
	ldr      r0, [r5]                 ; 02250538 000095e5
	ldr      r0, [r0, #0x20]          ; 0225053C 200090e5
	add      r0, r0, #0x400           ; 02250540 010b80e2
	ldrsh    r1, [r0, #0x3e]          ; 02250544 fe13d0e1
	cmp      r1, #0                   ; 02250548 000051e3
	addeq    sp, sp, #0x7c            ; 0225054C 7cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250550 f08fbd08
	strh     r4, [r0, #0x3e]          ; 02250554 be43c0e1
	bl       Thunk_0224CAE8           ; 02250558 62f1ffeb
	ldr      r1, [r5]                 ; 0225055C 001095e5
	mov      r5, r0                   ; 02250560 0050a0e1
	ldr      r2, [r1, #0x20]          ; 02250564 202091e5
	add      r0, r2, #0x200           ; 02250568 020c82e2
	ldrsh    r1, [r0, #0x30]          ; 0225056C f013d0e1
	cmp      r1, #0xa                 ; 02250570 0a0051e3
	addls    pc, pc, r1, lsl #2       ; 02250574 01f18f90
	b        .loc_0225266C            ; 02250578 3b0800ea
.loc_0225057C:
	b        .loc_0225266C            ; 0225057C 3a0800ea
.loc_02250580:
	b        .loc_022505D4            ; 02250580 130000ea
.loc_02250584:
	b        .loc_022505A8            ; 02250584 070000ea
.loc_02250588:
	b        .loc_0225266C            ; 02250588 370800ea
.loc_0225058C:
	b        .loc_0225266C            ; 0225058C 360800ea
.loc_02250590:
	b        .loc_0225266C            ; 02250590 350800ea
.loc_02250594:
	b        .loc_0225266C            ; 02250594 340800ea
.loc_02250598:
	b        .loc_02250600            ; 02250598 180000ea
.loc_0225059C:
	b        .loc_0225062C            ; 0225059C 220000ea
.loc_022505A0:
	b        .loc_02250654            ; 022505A0 2b0000ea
.loc_022505A4:
	b        .loc_02250688            ; 022505A4 370000ea
.loc_022505A8:
	ldrsh    r1, [r0, #0x2e]          ; 022505A8 fe12d0e1
	; ptr 0x0226137E
	ldr      r0, [pc, #-0xd04]        ; 022505AC 040d1fe5
	add      r1, r1, r1, lsl #2       ; 022505B0 011181e0
	ldrsb    r2, [r0, r1]             ; 022505B4 d12090e1
	lsl      r0, r5, #1               ; 022505B8 8500a0e1
	mov      r1, r4                   ; 022505BC 0410a0e1
	ldr      r2, [r7, r2, lsl #2]     ; 022505C0 022197e7
	ldrsh    r0, [r2, r0]             ; 022505C4 f00092e1
	bl       Sub_02090ED8             ; 022505C8 4202f9eb
	add      sp, sp, #0x7c            ; 022505CC 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022505D0 f08fbde8
.loc_022505D4:
	ldrsh    r1, [r0, #0x2e]          ; 022505D4 fe12d0e1
	; ptr 0x0226137F
	ldr      r0, [pc, #-0xd38]        ; 022505D8 380d1fe5
	add      r1, r1, r1, lsl #2       ; 022505DC 011181e0
	ldrsb    r2, [r0, r1]             ; 022505E0 d12090e1
	lsl      r0, r5, #1               ; 022505E4 8500a0e1
	mov      r1, r4                   ; 022505E8 0410a0e1
	ldr      r2, [r7, r2, lsl #2]     ; 022505EC 022197e7
	ldrsh    r0, [r2, r0]             ; 022505F0 f00092e1
	bl       Sub_02090830             ; 022505F4 8d00f9eb
	add      sp, sp, #0x7c            ; 022505F8 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022505FC f08fbde8
.loc_02250600:
	ldrsh    r1, [r0, #0x2e]          ; 02250600 fe12d0e1
	; ptr 0x02261380
	ldr      r0, [pc, #-0xd58]        ; 02250604 580d1fe5
	add      r1, r1, r1, lsl #2       ; 02250608 011181e0
	ldrsb    r2, [r0, r1]             ; 0225060C d12090e1
	lsl      r0, r5, #1               ; 02250610 8500a0e1
	mov      r1, r4                   ; 02250614 0410a0e1
	ldr      r2, [r7, r2, lsl #2]     ; 02250618 022197e7
	ldrsh    r0, [r2, r0]             ; 0225061C f00092e1
	bl       Sub_02091270             ; 02250620 1203f9eb
	add      sp, sp, #0x7c            ; 02250624 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250628 f08fbde8
.loc_0225062C:
	ldrsh    r1, [r0, #0x2e]          ; 0225062C fe12d0e1
	; ptr 0x02261381
	ldr      r0, [pc, #-0xd80]        ; 02250630 800d1fe5
	add      r1, r1, r1, lsl #2       ; 02250634 011181e0
	ldrsb    r1, [r0, r1]             ; 02250638 d11090e1
	lsl      r0, r5, #1               ; 0225063C 8500a0e1
	ldr      r1, [r7, r1, lsl #2]     ; 02250640 011197e7
	ldrsh    r0, [r1, r0]             ; 02250644 f00091e1
	bl       Sub_02092408             ; 02250648 6e07f9eb
	add      sp, sp, #0x7c            ; 0225064C 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250650 f08fbde8
.loc_02250654:
	add      r0, r2, #0x400           ; 02250654 010b82e2
	ldrsh    r0, [r0, #0x44]          ; 02250658 f404d0e1
	mov      r1, r4                   ; 0225065C 0410a0e1
	mov      r2, r5                   ; 02250660 0520a0e1
	bl       Sub_020CBC38             ; 02250664 73edf9eb
	lsl      r2, r5, #1               ; 02250668 8520a0e1
	mov      r1, r0                   ; 0225066C 0010a0e1
	ldrsh    r0, [r6, r2]             ; 02250670 f20096e1
	bl       Sub_020920CC             ; 02250674 9406f9eb
	mov      r0, #9                   ; 02250678 0900a0e3
	bl       Sub_02092F8C             ; 0225067C 420af9eb
	add      sp, sp, #0x7c            ; 02250680 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250684 f08fbde8
.loc_02250688:
	add      r0, r2, #0x400           ; 02250688 010b82e2
	ldrsh    r0, [r0, #0x44]          ; 0225068C f404d0e1
	mov      r2, r5                   ; 02250690 0520a0e1
	mov      r1, #1                   ; 02250694 0110a0e3
	bl       Sub_020CBC38             ; 02250698 66edf9eb
	lsl      r1, r5, #1               ; 0225069C 8510a0e1
	ldrsh    r2, [r6, r1]             ; 022506A0 f12096e1
	mov      r1, r0                   ; 022506A4 0010a0e1
	add      r0, r2, #9               ; 022506A8 090082e2
	lsl      r0, r0, #0x10            ; 022506AC 0008a0e1
	asr      r0, r0, #0x10            ; 022506B0 4008a0e1
	bl       Sub_020920CC             ; 022506B4 8406f9eb
	mov      r0, #9                   ; 022506B8 0900a0e3
	bl       Sub_02092F8C             ; 022506BC 320af9eb
	add      sp, sp, #0x7c            ; 022506C0 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022506C4 f08fbde8
.loc_022506C8:
	bl       Sub_0224CAC4             ; 022506C8 fdf0ffeb
	cmp      r0, #0                   ; 022506CC 000050e3
	addne    sp, sp, #0x7c            ; 022506D0 7cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022506D4 f08fbd18
	ldr      r0, [r6]                 ; 022506D8 000096e5
	ldr      r8, [r0, #0x20]          ; 022506DC 208090e5
	add      r0, r8, #0x200           ; 022506E0 020c88e2
	ldrsh    r0, [r0, #0x30]          ; 022506E4 f003d0e1
	cmp      r0, #0xa                 ; 022506E8 0a0050e3
	addls    pc, pc, r0, lsl #2       ; 022506EC 00f18f90
	b        .loc_02250804            ; 022506F0 430000ea
.loc_022506F4:
	b        .loc_02250804            ; 022506F4 420000ea
.loc_022506F8:
	b        .loc_02250720            ; 022506F8 080000ea
.loc_022506FC:
	b        .loc_02250720            ; 022506FC 070000ea
.loc_02250700:
	b        .loc_02250804            ; 02250700 3f0000ea
.loc_02250704:
	b        .loc_02250804            ; 02250704 3e0000ea
.loc_02250708:
	b        .loc_02250804            ; 02250708 3d0000ea
.loc_0225070C:
	b        .loc_02250804            ; 0225070C 3c0000ea
.loc_02250710:
	b        .loc_0225077C            ; 02250710 190000ea
.loc_02250714:
	b        .loc_0225077C            ; 02250714 180000ea
.loc_02250718:
	b        .loc_0225078C            ; 02250718 1b0000ea
.loc_0225071C:
	b        .loc_0225078C            ; 0225071C 1a0000ea
.loc_02250720:
	mov      r0, sb                   ; 02250720 0900a0e1
	bl       Sub_02252A04             ; 02250724 b60800eb
	mov      sl, r0                   ; 02250728 00a0a0e1
	mov      r0, #1                   ; 0225072C 0100a0e3
	bl       Sub_02252A04             ; 02250730 b30800eb
	mov      r7, r0                   ; 02250734 0070a0e1
	mov      r0, #2                   ; 02250738 0200a0e3
	bl       Sub_02252A04             ; 0225073C b00800eb
	mov      r6, r0                   ; 02250740 0060a0e1
	mov      r0, r5                   ; 02250744 0500a0e1
	bl       Sub_02252A04             ; 02250748 ad0800eb
	str      sb, [sp]                 ; 0225074C 00908de5
	add      r3, r8, #0x400           ; 02250750 013b88e2
	str      sb, [sp, #4]             ; 02250754 04908de5
	mov      r2, r6                   ; 02250758 0620a0e1
	ldrsh    r6, [r3, #0x42]          ; 0225075C f264d3e1
	mov      r3, r0                   ; 02250760 0030a0e1
	mov      r1, r7                   ; 02250764 0710a0e1
	mov      r0, sl                   ; 02250768 0a00a0e1
	str      r6, [sp, #8]             ; 0225076C 08608de5
	bl       Sub_02252B48             ; 02250770 f40800eb
	rsb      r0, r5, #0x130           ; 02250774 130e65e2
	b        .loc_02250800            ; 02250778 200000ea
.loc_0225077C:
	mov      r0, #0                   ; 0225077C 0000a0e3
	bl       Sub_0224DBE4             ; 02250780 17f5ffeb
	str      r7, [r4, #0x1c]          ; 02250784 1c7084e5
	b        .loc_02250804            ; 02250788 1d0000ea
.loc_0225078C:
	add      r0, r8, #0x400           ; 0225078C 010b88e2
	ldrsh    r0, [r0, #0x44]          ; 02250790 f404d0e1
	bl       FarmGetName              ; 02250794 3e78f9eb
	mov      sl, r0                   ; 02250798 00a0a0e1
	mov      r0, #0x36                ; 0225079C 3600a0e3
	bl       Sub_02252A04             ; 022507A0 970800eb
	mov      r8, r0                   ; 022507A4 0080a0e1
	mov      r0, #0x37                ; 022507A8 3700a0e3
	bl       Sub_02252A04             ; 022507AC 940800eb
	mov      r7, r0                   ; 022507B0 0070a0e1
	mov      r0, r5                   ; 022507B4 0500a0e1
	bl       Sub_02252A04             ; 022507B8 910800eb
	str      sb, [sp]                 ; 022507BC 00908de5
	str      sb, [sp, #4]             ; 022507C0 04908de5
	mov      r3, r0                   ; 022507C4 0030a0e1
	mov      r1, r8                   ; 022507C8 0810a0e1
	mov      r2, r7                   ; 022507CC 0720a0e1
	mov      r0, sl                   ; 022507D0 0a00a0e1
	str      sb, [sp, #8]             ; 022507D4 08908de5
	bl       Sub_02252B48             ; 022507D8 da0800eb
	mov      r1, sb                   ; 022507DC 0910a0e1
	add      r0, r5, #0x200           ; 022507E0 020c85e2
	bl       Sub_0208F134             ; 022507E4 52faf8eb
	ldr      r0, [r6]                 ; 022507E8 000096e5
	ldr      r0, [r0, #0x20]          ; 022507EC 200090e5
	add      r0, r0, #0x400           ; 022507F0 010b80e2
	ldrsh    r0, [r0, #0x44]          ; 022507F4 f404d0e1
	bl       Sub_02092518             ; 022507F8 4607f9eb
	add      r0, r5, #0x12c           ; 022507FC 4b0f85e2
.loc_02250800:
	str      r0, [r4, #0x1c]          ; 02250800 1c0084e5
.loc_02250804:
	mov      r0, #0x17                ; 02250804 1700a0e3
	bl       Sub_02252A04             ; 02250808 7d0800eb
	bl       Sub_02252C90             ; 0225080C 1f0900eb
	add      sp, sp, #0x7c            ; 02250810 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250814 f08fbde8
.loc_02250818:
	bl       Sub_0224E938             ; 02250818 46f8ffeb
	bl       Memcpy_020A50FC          ; 0225081C 3652f9eb
	ldr      r0, [r6]                 ; 02250820 000096e5
	ldr      r1, [r0, #0x20]          ; 02250824 201090e5
	add      r0, r1, #0x200           ; 02250828 020c81e2
	ldrsh    r0, [r0, #0x30]          ; 0225082C f003d0e1
	cmp      r0, #9                   ; 02250830 090050e3
	bne      .loc_02250894            ; 02250834 1600001a
	add      r0, r1, #0x400           ; 02250838 010b81e2
	ldrsh    r0, [r0, #0x3a]          ; 0225083C fa03d0e1
	add      r0, r0, #0x67            ; 02250840 670080e2
	add      r0, r0, #0xa00           ; 02250844 0a0c80e2
	bl       MsgGetStringBank7        ; 02250848 09d7faeb
	mov      r1, r0                   ; 0225084C 0010a0e1
	mov      r0, sb                   ; 02250850 0900a0e1
	bl       MsgNameSlotSet           ; 02250854 3852f9eb
	ldr      r0, [r6]                 ; 02250858 000096e5
	mov      r1, sb                   ; 0225085C 0910a0e1
	ldr      r0, [r0, #0x20]          ; 02250860 200090e5
	add      r2, r0, #0x400           ; 02250864 012b80e2
	ldrsh    r0, [r2, #0x44]          ; 02250868 f404d2e1
	ldrsh    r2, [r2, #0x3a]          ; 0225086C fa23d2e1
	bl       Sub_020CBC38             ; 02250870 f0ecf9eb
	add      r0, r0, #0x39            ; 02250874 390080e2
	bl       Sub_02252A04             ; 02250878 610800eb
	mov      r2, r0                   ; 0225087C 0020a0e1
	ldr      r0, [r6]                 ; 02250880 000096e5
	; ptr 0x02261474
	ldr      r1, [pc, #0x994]         ; 02250884 94199fe5
	ldr      r0, [r0, #0x20]          ; 02250888 200090e5
	add      r0, r0, #0x168           ; 0225088C 5a0f80e2
	bl       Sprintf                  ; 02250890 c537f7eb
.loc_02250894:
	ldr      r0, [r6]                 ; 02250894 000096e5
	ldr      r1, [r0, #0x20]          ; 02250898 201090e5
	add      r0, r1, #0x200           ; 0225089C 020c81e2
	ldrsh    r0, [r0, #0x30]          ; 022508A0 f003d0e1
	cmp      r0, #0xa                 ; 022508A4 0a0050e3
	bne      .loc_02250908            ; 022508A8 1600001a
	add      r0, r1, #0x400           ; 022508AC 010b81e2
	ldrsh    r0, [r0, #0x3a]          ; 022508B0 fa03d0e1
	add      r0, r0, #0x5e            ; 022508B4 5e0080e2
	add      r0, r0, #0xa00           ; 022508B8 0a0c80e2
	bl       MsgGetStringBank7        ; 022508BC ecd6faeb
	mov      r1, r0                   ; 022508C0 0010a0e1
	mov      r0, #0                   ; 022508C4 0000a0e3
	bl       MsgNameSlotSet           ; 022508C8 1b52f9eb
	ldr      r0, [r6]                 ; 022508CC 000096e5
	mov      r1, #1                   ; 022508D0 0110a0e3
	ldr      r0, [r0, #0x20]          ; 022508D4 200090e5
	add      r2, r0, #0x400           ; 022508D8 012b80e2
	ldrsh    r0, [r2, #0x44]          ; 022508DC f404d2e1
	ldrsh    r2, [r2, #0x3a]          ; 022508E0 fa23d2e1
	bl       Sub_020CBC38             ; 022508E4 d3ecf9eb
	add      r0, r0, #0x39            ; 022508E8 390080e2
	bl       Sub_02252A04             ; 022508EC 440800eb
	mov      r2, r0                   ; 022508F0 0020a0e1
	ldr      r0, [r6]                 ; 022508F4 000096e5
	; ptr 0x02261478
	ldr      r1, [pc, #0x924]         ; 022508F8 24199fe5
	ldr      r0, [r0, #0x20]          ; 022508FC 200090e5
	add      r0, r0, #0x168           ; 02250900 5a0f80e2
	bl       Sprintf                  ; 02250904 a837f7eb
.loc_02250908:
	ldr      r0, [r6]                 ; 02250908 000096e5
	ldr      r1, [r0, #0x20]          ; 0225090C 201090e5
	mov      r0, sl                   ; 02250910 0a00a0e1
	add      r1, r1, #0x168           ; 02250914 5a1f81e2
	bl       MsgNameSlotSet           ; 02250918 0752f9eb
	mov      r0, #0x43                ; 0225091C 4300a0e3
	bl       Sub_02252A04             ; 02250920 370800eb
	ldr      r1, [r6]                 ; 02250924 001096e5
	mov      r2, #0x78                ; 02250928 7820a0e3
	ldr      r1, [r1, #0x20]          ; 0225092C 201091e5
	bl       MsgExpandEscapes         ; 02250930 0250f9eb
	mov      r0, #0xa                 ; 02250934 0a00a0e3
	bl       Sub_02252A04             ; 02250938 310800eb
	mov      r1, r0                   ; 0225093C 0010a0e1
	ldr      r0, [r6]                 ; 02250940 000096e5
	ldr      r0, [r0, #0x20]          ; 02250944 200090e5
	add      r0, r0, #0xf0            ; 02250948 f00080e2
	bl       Sprintf                  ; 0225094C 9637f7eb
	mov      r0, #0xb                 ; 02250950 0b00a0e3
	bl       Sub_02252A04             ; 02250954 2a0800eb
	mov      r1, r0                   ; 02250958 0010a0e1
	ldr      r0, [r6]                 ; 0225095C 000096e5
	ldr      r0, [r0, #0x20]          ; 02250960 200090e5
	add      r0, r0, #0x12c           ; 02250964 4b0f80e2
	bl       Sprintf                  ; 02250968 8f37f7eb
	ldr      r0, [r6]                 ; 0225096C 000096e5
	mov      r3, sl                   ; 02250970 0a30a0e1
	ldr      r0, [r0, #0x20]          ; 02250974 200090e5
	add      r1, r0, #0xf0            ; 02250978 f01080e2
	add      r2, r0, #0x12c           ; 0225097C 4b2f80e2
	bl       Sub_02252A18             ; 02250980 240800eb
	ldr      r0, [r4, #0x1c]          ; 02250984 1c0094e5
	add      sp, sp, #0x7c            ; 02250988 7cd08de2
	add      r0, r0, #1               ; 0225098C 010080e2
	str      r0, [r4, #0x1c]          ; 02250990 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250994 f08fbde8
.loc_02250998:
	bl       Sub_02252A90             ; 02250998 3c0800eb
	cmp      r0, #0                   ; 0225099C 000050e3
	bne      .loc_02250AB8            ; 022509A0 4400001a
	ldr      r0, [r6]                 ; 022509A4 000096e5
	ldr      r1, [r0, #0x20]          ; 022509A8 201090e5
	add      r0, r1, #0x200           ; 022509AC 020c81e2
	ldrsh    r0, [r0, #0x30]          ; 022509B0 f003d0e1
	cmp      r0, #9                   ; 022509B4 090050e3
	bne      .loc_02250A1C            ; 022509B8 1700001a
	add      r1, r1, #0x400           ; 022509BC 011b81e2
	ldrsh    r0, [r1, #0x44]          ; 022509C0 f404d1e1
	ldrsh    r2, [r1, #0x3a]          ; 022509C4 fa23d1e1
	mov      r1, sb                   ; 022509C8 0910a0e1
	bl       Sub_020CBC38             ; 022509CC 99ecf9eb
	ldr      r1, [r6]                 ; 022509D0 001096e5
	add      r5, r0, #1               ; 022509D4 015080e2
	ldr      r0, [r1, #0x20]          ; 022509D8 200091e5
	lsl      r1, r5, #0x10            ; 022509DC 0518a0e1
	add      r0, r0, #0x400           ; 022509E0 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 022509E4 fa03d0e1
	mov      r2, sb                   ; 022509E8 0920a0e1
	asr      r1, r1, #0x10            ; 022509EC 4118a0e1
	bl       Sub_020CBB74             ; 022509F0 5fecf9eb
	ldr      r2, [r6]                 ; 022509F4 002096e5
	lsl      r3, r5, #0x10            ; 022509F8 0538a0e1
	ldr      r2, [r2, #0x20]          ; 022509FC 202092e5
	str      r0, [sp, #0x60]          ; 02250A00 60008de5
	add      r2, r2, #0x400           ; 02250A04 012b82e2
	ldrsh    r0, [r2, #0x44]          ; 02250A08 f404d2e1
	ldrsh    r2, [r2, #0x3a]          ; 02250A0C fa23d2e1
	mov      r1, sb                   ; 02250A10 0910a0e1
	asr      r3, r3, #0x10            ; 02250A14 4338a0e1
	bl       Sub_020CBC88             ; 02250A18 9aecf9eb
.loc_02250A1C:
	ldr      r0, [r6]                 ; 02250A1C 000096e5
	ldr      r1, [r0, #0x20]          ; 02250A20 201090e5
	add      r0, r1, #0x200           ; 02250A24 020c81e2
	ldrsh    r0, [r0, #0x30]          ; 02250A28 f003d0e1
	cmp      r0, #0xa                 ; 02250A2C 0a0050e3
	bne      .loc_02250A94            ; 02250A30 1700001a
	add      r1, r1, #0x400           ; 02250A34 011b81e2
	ldrsh    r0, [r1, #0x44]          ; 02250A38 f404d1e1
	ldrsh    r2, [r1, #0x3a]          ; 02250A3C fa23d1e1
	mov      r1, sl                   ; 02250A40 0a10a0e1
	bl       Sub_020CBC38             ; 02250A44 7becf9eb
	ldr      r1, [r6]                 ; 02250A48 001096e5
	add      r5, r0, #1               ; 02250A4C 015080e2
	ldr      r0, [r1, #0x20]          ; 02250A50 200091e5
	lsl      r1, r5, #0x10            ; 02250A54 0518a0e1
	add      r0, r0, #0x400           ; 02250A58 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 02250A5C fa03d0e1
	mov      r2, sl                   ; 02250A60 0a20a0e1
	asr      r1, r1, #0x10            ; 02250A64 4118a0e1
	bl       Sub_020CBB74             ; 02250A68 41ecf9eb
	ldr      r1, [r6]                 ; 02250A6C 001096e5
	lsl      r3, r5, #0x10            ; 02250A70 0538a0e1
	ldr      r1, [r1, #0x20]          ; 02250A74 201091e5
	str      r0, [sp, #0x60]          ; 02250A78 60008de5
	add      r2, r1, #0x400           ; 02250A7C 012b81e2
	ldrsh    r0, [r2, #0x44]          ; 02250A80 f404d2e1
	ldrsh    r2, [r2, #0x3a]          ; 02250A84 fa23d2e1
	mov      r1, sl                   ; 02250A88 0a10a0e1
	asr      r3, r3, #0x10            ; 02250A8C 4338a0e1
	bl       Sub_020CBC88             ; 02250A90 7cecf9eb
.loc_02250A94:
	ldr      r0, [sp, #0x60]          ; 02250A94 60009de5
	rsb      r0, r0, #0               ; 02250A98 000060e2
	bl       BitsAdd                  ; 02250A9C 6673f9eb
	bl       Sub_0224E56C             ; 02250AA0 b1f6ffeb
	ldr      r0, [r4, #0x1c]          ; 02250AA4 1c0094e5
	add      sp, sp, #0x7c            ; 02250AA8 7cd08de2
	add      r0, r0, #1               ; 02250AAC 010080e2
	str      r0, [r4, #0x1c]          ; 02250AB0 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250AB4 f08fbde8
.loc_02250AB8:
	cmp      r0, #1                   ; 02250AB8 010050e3
	addne    sp, sp, #0x7c            ; 02250ABC 7cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250AC0 f08fbd18
	mov      r0, #0                   ; 02250AC4 0000a0e3
	str      r7, [r4, #0x1c]          ; 02250AC8 1c7084e5
	bl       Thunk_0224CAB8           ; 02250ACC f9efffeb
	bl       Sub_0224E918             ; 02250AD0 90f7ffeb
	add      sp, sp, #0x7c            ; 02250AD4 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250AD8 f08fbde8
.loc_02250ADC:
	bl       Memcpy_020A50FC          ; 02250ADC 8651f9eb
	ldr      r0, [r6]                 ; 02250AE0 000096e5
	ldr      r1, [r0, #0x20]          ; 02250AE4 201090e5
	add      r0, r1, #0x200           ; 02250AE8 020c81e2
	ldrsh    r0, [r0, #0x30]          ; 02250AEC f003d0e1
	cmp      r0, #9                   ; 02250AF0 090050e3
	bne      .loc_02250B18            ; 02250AF4 0700001a
	add      r0, r1, #0x400           ; 02250AF8 010b81e2
	ldrsh    r0, [r0, #0x3a]          ; 02250AFC fa03d0e1
	add      r0, r0, #0x67            ; 02250B00 670080e2
	add      r0, r0, #0xa00           ; 02250B04 0a0c80e2
	bl       MsgGetStringBank7        ; 02250B08 59d6faeb
	mov      r1, r0                   ; 02250B0C 0010a0e1
	mov      r0, #0                   ; 02250B10 0000a0e3
	bl       MsgNameSlotSet           ; 02250B14 8851f9eb
.loc_02250B18:
	ldr      r0, [r6]                 ; 02250B18 000096e5
	ldr      r1, [r0, #0x20]          ; 02250B1C 201090e5
	add      r0, r1, #0x200           ; 02250B20 020c81e2
	ldrsh    r0, [r0, #0x30]          ; 02250B24 f003d0e1
	cmp      r0, #0xa                 ; 02250B28 0a0050e3
	bne      .loc_02250B50            ; 02250B2C 0700001a
	add      r0, r1, #0x400           ; 02250B30 010b81e2
	ldrsh    r0, [r0, #0x3a]          ; 02250B34 fa03d0e1
	add      r0, r0, #0x5e            ; 02250B38 5e0080e2
	add      r0, r0, #0xa00           ; 02250B3C 0a0c80e2
	bl       MsgGetStringBank7        ; 02250B40 4bd6faeb
	mov      r1, r0                   ; 02250B44 0010a0e1
	mov      r0, #0                   ; 02250B48 0000a0e3
	bl       MsgNameSlotSet           ; 02250B4C 7a51f9eb
.loc_02250B50:
	ldr      r1, [r6]                 ; 02250B50 001096e5
	mov      r0, #1                   ; 02250B54 0100a0e3
	ldr      r1, [r1, #0x20]          ; 02250B58 201091e5
	add      r1, r1, #0x168           ; 02250B5C 5a1f81e2
	bl       MsgNameSlotSet           ; 02250B60 7551f9eb
	mov      r0, #0x44                ; 02250B64 4400a0e3
	bl       Sub_02252A04             ; 02250B68 a50700eb
	ldr      r1, [r6]                 ; 02250B6C 001096e5
	mov      r2, #0x78                ; 02250B70 7820a0e3
	ldr      r1, [r1, #0x20]          ; 02250B74 201091e5
	bl       MsgExpandEscapes         ; 02250B78 704ff9eb
	ldr      r0, [r6]                 ; 02250B7C 000096e5
	ldr      r0, [r0, #0x20]          ; 02250B80 200090e5
	bl       Sub_02252AC0             ; 02250B84 cd0700eb
	ldr      r0, [r4, #0x1c]          ; 02250B88 1c0094e5
	add      sp, sp, #0x7c            ; 02250B8C 7cd08de2
	add      r0, r0, #1               ; 02250B90 010080e2
	str      r0, [r4, #0x1c]          ; 02250B94 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250B98 f08fbde8
.loc_02250B9C:
	bl       Sub_02252B30             ; 02250B9C e30700eb
	cmp      r0, #0                   ; 02250BA0 000050e3
	addle    sp, sp, #0x7c            ; 02250BA4 7cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250BA8 f08fbdd8
	mov      r0, r8                   ; 02250BAC 0800a0e1
	str      r7, [r4, #0x1c]          ; 02250BB0 1c7084e5
	bl       Thunk_0224CAB8           ; 02250BB4 bfefffeb
	bl       Sub_0224E918             ; 02250BB8 56f7ffeb
	ldr      r0, [r6]                 ; 02250BBC 000096e5
	add      sp, sp, #0x7c            ; 02250BC0 7cd08de2
	ldr      r0, [r0, #0x20]          ; 02250BC4 200090e5
	add      r0, r0, #0x400           ; 02250BC8 010b80e2
	ldrsh    r1, [r0, #0x3c]          ; 02250BCC fc13d0e1
	add      r1, r1, #1               ; 02250BD0 011081e2
	strh     r1, [r0, #0x3c]          ; 02250BD4 bc13c0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250BD8 f08fbde8
.loc_02250BDC:
	bl       Sub_0224E918             ; 02250BDC 4df7ffeb
	bl       Sub_0224E958             ; 02250BE0 5cf7ffeb
	bl       Sub_0224CCA8             ; 02250BE4 2ff0ffeb
	sub      r1, r8, #2               ; 02250BE8 021048e2
	cmp      r0, r1                   ; 02250BEC 010050e1
	beq      .loc_02250C08            ; 02250BF0 0400000a
	rsb      r1, r5, #0x200           ; 02250BF4 021c65e2
	cmp      r0, r1                   ; 02250BF8 010050e1
	addeq    sp, sp, #0x7c            ; 02250BFC 7cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250C00 f08fbd08
	b        .loc_02250C20            ; 02250C04 050000ea
.loc_02250C08:
	mov      r0, r8                   ; 02250C08 0800a0e1
	str      r7, [r4, #0x1c]          ; 02250C0C 1c7084e5
	bl       Thunk_0224CAB8           ; 02250C10 a8efffeb
	bl       Sub_0224E978             ; 02250C14 57f7ffeb
	add      sp, sp, #0x7c            ; 02250C18 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250C1C f08fbde8
.loc_02250C20:
	ldr      r1, [r4, #0x1c]          ; 02250C20 1c1094e5
	add      r1, r1, #1               ; 02250C24 011081e2
	str      r1, [r4, #0x1c]          ; 02250C28 1c1084e5
	ldr      r1, [r6]                 ; 02250C2C 001096e5
	ldr      r1, [r1, #0x20]          ; 02250C30 201091e5
	add      r1, r1, #0x400           ; 02250C34 011b81e2
	strh     r0, [r1, #0x38]          ; 02250C38 b803c1e1
	bl       Sub_0224E978             ; 02250C3C 4df7ffeb
	bl       Sub_0224E938             ; 02250C40 3cf7ffeb
	add      sp, sp, #0x7c            ; 02250C44 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250C48 f08fbde8
.loc_02250C4C:
	ldr      r0, [r6]                 ; 02250C4C 000096e5
	mov      r2, r8                   ; 02250C50 0820a0e1
	ldr      r1, [r0, #0x20]          ; 02250C54 201090e5
	add      r0, r1, #0x400           ; 02250C58 010b81e2
	ldrsh    r0, [r0, #0x38]          ; 02250C5C f803d0e1
	add      r1, r1, #0x168           ; 02250C60 5a1f81e2
	bl       Sub_02093534             ; 02250C64 320af9eb
	ldr      r0, [r6]                 ; 02250C68 000096e5
	ldr      r0, [r0, #0x20]          ; 02250C6C 200090e5
	add      r0, r0, #0x200           ; 02250C70 020c80e2
	ldrsh    r0, [r0, #0x30]          ; 02250C74 f003d0e1
	cmp      r0, #8                   ; 02250C78 080050e3
	beq      .loc_02250CC8            ; 02250C7C 1100000a
	bl       Memcpy_020A50FC          ; 02250C80 1d51f9eb
	ldr      r0, [r6]                 ; 02250C84 000096e5
	ldr      r0, [r0, #0x20]          ; 02250C88 200090e5
	add      r0, r0, #0x400           ; 02250C8C 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 02250C90 fa03d0e1
	bl       ItemGetRecord            ; 02250C94 126ff9eb
	ldrsh    r0, [r0, #4]             ; 02250C98 f400d0e1
	bl       MsgGetStringBank7        ; 02250C9C f4d5faeb
	mov      r1, r0                   ; 02250CA0 0010a0e1
	mov      r0, r8                   ; 02250CA4 0800a0e1
	bl       MsgNameSlotSet           ; 02250CA8 2351f9eb
	ldr      r1, [r6]                 ; 02250CAC 001096e5
	mov      r0, sl                   ; 02250CB0 0a00a0e1
	ldr      r1, [r1, #0x20]          ; 02250CB4 201091e5
	add      r1, r1, #0x168           ; 02250CB8 5a1f81e2
	bl       MsgNameSlotSet           ; 02250CBC 1e51f9eb
	mov      r0, #0x24                ; 02250CC0 2400a0e3
	b        .loc_02250D04            ; 02250CC4 0e0000ea
.loc_02250CC8:
	bl       Memcpy_020A50FC          ; 02250CC8 0b51f9eb
	ldr      r0, [r6]                 ; 02250CCC 000096e5
	ldr      r0, [r0, #0x20]          ; 02250CD0 200090e5
	add      r0, r0, #0x400           ; 02250CD4 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 02250CD8 fa03d0e1
	bl       ItemGetRecord            ; 02250CDC 006ff9eb
	ldrsh    r0, [r0, #4]             ; 02250CE0 f400d0e1
	bl       MsgGetStringBank7        ; 02250CE4 e2d5faeb
	mov      r1, r0                   ; 02250CE8 0010a0e1
	mov      r0, r8                   ; 02250CEC 0800a0e1
	bl       MsgNameSlotSet           ; 02250CF0 1151f9eb
	; ptr 0x0226147C
	ldr      r1, [pc, #0x52c]         ; 02250CF4 2c159fe5
	mov      r0, sl                   ; 02250CF8 0a00a0e1
	bl       MsgNameSlotSet           ; 02250CFC 0e51f9eb
	mov      r0, #0x43                ; 02250D00 4300a0e3
.loc_02250D04:
	bl       Sub_02252A04             ; 02250D04 3e0700eb
	ldr      r1, [r6]                 ; 02250D08 001096e5
	mov      r2, #0x78                ; 02250D0C 7820a0e3
	ldr      r1, [r1, #0x20]          ; 02250D10 201091e5
	bl       MsgExpandEscapes         ; 02250D14 094ff9eb
	mov      r0, #0xa                 ; 02250D18 0a00a0e3
	bl       Sub_02252A04             ; 02250D1C 380700eb
	ldr      r2, [r6]                 ; 02250D20 002096e5
	mov      r1, r0                   ; 02250D24 0010a0e1
	ldr      r0, [r2, #0x20]          ; 02250D28 200092e5
	add      r0, r0, #0xf0            ; 02250D2C f00080e2
	bl       Sprintf                  ; 02250D30 9d36f7eb
	mov      r0, #0xb                 ; 02250D34 0b00a0e3
	bl       Sub_02252A04             ; 02250D38 310700eb
	mov      r1, r0                   ; 02250D3C 0010a0e1
	ldr      r0, [r6]                 ; 02250D40 000096e5
	ldr      r0, [r0, #0x20]          ; 02250D44 200090e5
	add      r0, r0, #0x12c           ; 02250D48 4b0f80e2
	bl       Sprintf                  ; 02250D4C 9636f7eb
	ldr      r0, [r6]                 ; 02250D50 000096e5
	mov      r3, #1                   ; 02250D54 0130a0e3
	ldr      r0, [r0, #0x20]          ; 02250D58 200090e5
	add      r1, r0, #0xf0            ; 02250D5C f01080e2
	add      r2, r0, #0x12c           ; 02250D60 4b2f80e2
	bl       Sub_02252A18             ; 02250D64 2b0700eb
	ldr      r0, [r4, #0x1c]          ; 02250D68 1c0094e5
	add      sp, sp, #0x7c            ; 02250D6C 7cd08de2
	add      r0, r0, #1               ; 02250D70 010080e2
	str      r0, [r4, #0x1c]          ; 02250D74 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250D78 f08fbde8
.loc_02250D7C:
	bl       Sub_02252A90             ; 02250D7C 430700eb
	cmp      r0, #0                   ; 02250D80 000050e3
	bne      .loc_02250E48            ; 02250D84 2f00001a
	ldr      r0, [r6]                 ; 02250D88 000096e5
	ldr      r0, [r0, #0x20]          ; 02250D8C 200090e5
	add      r1, r0, #0x400           ; 02250D90 011b80e2
	ldrsh    r0, [r1, #0x3a]          ; 02250D94 fa03d1e1
	ldrsh    r1, [r1, #0x38]          ; 02250D98 f813d1e1
	bl       InventoryAddItem         ; 02250D9C a171f9eb
	ldr      r0, [r6]                 ; 02250DA0 000096e5
	ldr      r0, [r0, #0x20]          ; 02250DA4 200090e5
	add      r0, r0, #0x400           ; 02250DA8 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 02250DAC fa03d0e1
	bl       ItemGetRecord            ; 02250DB0 cb6ef9eb
	ldr      r1, [r6]                 ; 02250DB4 001096e5
	ldr      r0, [r0, #8]             ; 02250DB8 080090e5
	ldr      r2, [r1, #0x20]          ; 02250DBC 202091e5
	rsb      r1, r0, #0               ; 02250DC0 001060e2
	add      r0, r2, #0x400           ; 02250DC4 010b82e2
	ldrsh    r2, [r0, #0x38]          ; 02250DC8 f823d0e1
	mul      r0, r2, r1               ; 02250DCC 920100e0
	bl       BitsAdd                  ; 02250DD0 9972f9eb
	bl       Sub_0224E56C             ; 02250DD4 e4f5ffeb
	ldr      r0, [r6]                 ; 02250DD8 000096e5
	ldr      r1, [r0, #0x20]          ; 02250DDC 201090e5
	add      r0, r1, #0x200           ; 02250DE0 020c81e2
	ldrsh    r0, [r0, #0x30]          ; 02250DE4 f003d0e1
	cmp      r0, #1                   ; 02250DE8 010050e3
	beq      .loc_02250E0C            ; 02250DEC 0600000a
	cmp      r0, #2                   ; 02250DF0 020050e3
	bne      .loc_02250E1C            ; 02250DF4 0800001a
	add      r0, r1, #0x400           ; 02250DF8 010b81e2
	ldrsh    r0, [r0, #0x3a]          ; 02250DFC fa03d0e1
	mov      r1, r8                   ; 02250E00 0810a0e1
	bl       Sub_02090ED8             ; 02250E04 3300f9eb
	b        .loc_02250E1C            ; 02250E08 030000ea
.loc_02250E0C:
	add      r0, r1, #0x400           ; 02250E0C 010b81e2
	ldrsh    r0, [r0, #0x3a]          ; 02250E10 fa03d0e1
	mov      r1, r8                   ; 02250E14 0810a0e1
	bl       Sub_02090830             ; 02250E18 84fef8eb
.loc_02250E1C:
	ldr      r0, [r6]                 ; 02250E1C 000096e5
	add      sp, sp, #0x7c            ; 02250E20 7cd08de2
	ldr      r0, [r0, #0x20]          ; 02250E24 200090e5
	add      r0, r0, #0x400           ; 02250E28 010b80e2
	ldrsh    r1, [r0, #0x3c]          ; 02250E2C fc13d0e1
	add      r1, r1, #1               ; 02250E30 011081e2
	strh     r1, [r0, #0x3c]          ; 02250E34 bc13c0e1
	ldr      r0, [r4, #0x1c]          ; 02250E38 1c0094e5
	add      r0, r0, #1               ; 02250E3C 010080e2
	str      r0, [r4, #0x1c]          ; 02250E40 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250E44 f08fbde8
.loc_02250E48:
	cmp      r0, #1                   ; 02250E48 010050e3
	addne    sp, sp, #0x7c            ; 02250E4C 7cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250E50 f08fbd18
	mov      r0, r8                   ; 02250E54 0800a0e1
	str      r7, [r4, #0x1c]          ; 02250E58 1c7084e5
	bl       Thunk_0224CAB8           ; 02250E5C 15efffeb
	add      sp, sp, #0x7c            ; 02250E60 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250E64 f08fbde8
.loc_02250E68:
	ldr      r0, [r6]                 ; 02250E68 000096e5
	mov      r2, r8                   ; 02250E6C 0820a0e1
	ldr      r1, [r0, #0x20]          ; 02250E70 201090e5
	add      r0, r1, #0x400           ; 02250E74 010b81e2
	ldrsh    r0, [r0, #0x38]          ; 02250E78 f803d0e1
	add      r1, r1, #0x168           ; 02250E7C 5a1f81e2
	bl       Sub_02093534             ; 02250E80 ab09f9eb
	ldr      r0, [r6]                 ; 02250E84 000096e5
	ldr      r0, [r0, #0x20]          ; 02250E88 200090e5
	add      r0, r0, #0x200           ; 02250E8C 020c80e2
	ldrsh    r0, [r0, #0x30]          ; 02250E90 f003d0e1
	cmp      r0, #8                   ; 02250E94 080050e3
	beq      .loc_02250EE4            ; 02250E98 1100000a
	bl       Memcpy_020A50FC          ; 02250E9C 9650f9eb
	ldr      r0, [r6]                 ; 02250EA0 000096e5
	ldr      r0, [r0, #0x20]          ; 02250EA4 200090e5
	add      r0, r0, #0x400           ; 02250EA8 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 02250EAC fa03d0e1
	bl       ItemGetRecord            ; 02250EB0 8b6ef9eb
	ldrsh    r0, [r0, #4]             ; 02250EB4 f400d0e1
	bl       MsgGetStringBank7        ; 02250EB8 6dd5faeb
	mov      r1, r0                   ; 02250EBC 0010a0e1
	mov      r0, r8                   ; 02250EC0 0800a0e1
	bl       MsgNameSlotSet           ; 02250EC4 9c50f9eb
	ldr      r1, [r6]                 ; 02250EC8 001096e5
	mov      r0, sl                   ; 02250ECC 0a00a0e1
	ldr      r1, [r1, #0x20]          ; 02250ED0 201091e5
	add      r1, r1, #0x168           ; 02250ED4 5a1f81e2
	bl       MsgNameSlotSet           ; 02250ED8 9750f9eb
	mov      r0, #0x25                ; 02250EDC 2500a0e3
	b        .loc_02250F20            ; 02250EE0 0e0000ea
.loc_02250EE4:
	bl       Memcpy_020A50FC          ; 02250EE4 8450f9eb
	ldr      r0, [r6]                 ; 02250EE8 000096e5
	ldr      r0, [r0, #0x20]          ; 02250EEC 200090e5
	add      r0, r0, #0x400           ; 02250EF0 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 02250EF4 fa03d0e1
	bl       ItemGetRecord            ; 02250EF8 796ef9eb
	ldrsh    r0, [r0, #4]             ; 02250EFC f400d0e1
	bl       MsgGetStringBank7        ; 02250F00 5bd5faeb
	mov      r1, r0                   ; 02250F04 0010a0e1
	mov      r0, r8                   ; 02250F08 0800a0e1
	bl       MsgNameSlotSet           ; 02250F0C 8a50f9eb
	; ptr 0x02261480
	ldr      r1, [pc, #0x314]         ; 02250F10 14139fe5
	mov      r0, sl                   ; 02250F14 0a00a0e1
	bl       MsgNameSlotSet           ; 02250F18 8750f9eb
	mov      r0, #0x4e                ; 02250F1C 4e00a0e3
.loc_02250F20:
	bl       Sub_02252A04             ; 02250F20 b70600eb
	ldr      r1, [r6]                 ; 02250F24 001096e5
	mov      r2, #0x78                ; 02250F28 7820a0e3
	ldr      r1, [r1, #0x20]          ; 02250F2C 201091e5
	bl       MsgExpandEscapes         ; 02250F30 824ef9eb
	ldr      r0, [r6]                 ; 02250F34 000096e5
	ldr      r0, [r0, #0x20]          ; 02250F38 200090e5
	bl       Sub_02252AC0             ; 02250F3C df0600eb
	ldr      r0, [r4, #0x1c]          ; 02250F40 1c0094e5
	add      sp, sp, #0x7c            ; 02250F44 7cd08de2
	add      r0, r0, #1               ; 02250F48 010080e2
	str      r0, [r4, #0x1c]          ; 02250F4C 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250F50 f08fbde8
.loc_02250F54:
	bl       Sub_02252B30             ; 02250F54 f50600eb
	cmp      r0, #0                   ; 02250F58 000050e3
	addle    sp, sp, #0x7c            ; 02250F5C 7cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250F60 f08fbdd8
	ldr      r0, [r6]                 ; 02250F64 000096e5
	ldr      r0, [r0, #0x20]          ; 02250F68 200090e5
	add      r0, r0, #0x200           ; 02250F6C 020c80e2
	ldrsh    r0, [r0, #0x30]          ; 02250F70 f003d0e1
	cmp      r0, #8                   ; 02250F74 080050e3
	beq      .loc_02250F90            ; 02250F78 0400000a
	mov      r0, r8                   ; 02250F7C 0800a0e1
	str      r7, [r4, #0x1c]          ; 02250F80 1c7084e5
	bl       Thunk_0224CAB8           ; 02250F84 cbeeffeb
	add      sp, sp, #0x7c            ; 02250F88 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250F8C f08fbde8
.loc_02250F90:
	bl       Memcpy_020A50FC          ; 02250F90 5950f9eb
	ldr      r0, [r6]                 ; 02250F94 000096e5
	ldr      r0, [r0, #0x20]          ; 02250F98 200090e5
	add      r0, r0, #0x400           ; 02250F9C 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 02250FA0 fa03d0e1
	bl       ItemGetRecord            ; 02250FA4 4e6ef9eb
	ldrsh    r0, [r0, #4]             ; 02250FA8 f400d0e1
	bl       MsgGetStringBank7        ; 02250FAC 30d5faeb
	mov      r1, r0                   ; 02250FB0 0010a0e1
	mov      r0, r8                   ; 02250FB4 0800a0e1
	bl       MsgNameSlotSet           ; 02250FB8 5f50f9eb
	mov      r0, #0x4f                ; 02250FBC 4f00a0e3
	bl       Sub_02252A04             ; 02250FC0 8f0600eb
	ldr      r1, [r6]                 ; 02250FC4 001096e5
	mov      r2, #0x78                ; 02250FC8 7820a0e3
	ldr      r1, [r1, #0x20]          ; 02250FCC 201091e5
	bl       MsgExpandEscapes         ; 02250FD0 5a4ef9eb
	ldr      r0, [r6]                 ; 02250FD4 000096e5
	ldr      r0, [r0, #0x20]          ; 02250FD8 200090e5
	bl       Sub_02252AC0             ; 02250FDC b70600eb
	ldr      r0, [r4, #0x1c]          ; 02250FE0 1c0094e5
	add      sp, sp, #0x7c            ; 02250FE4 7cd08de2
	add      r0, r0, #1               ; 02250FE8 010080e2
	str      r0, [r4, #0x1c]          ; 02250FEC 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02250FF0 f08fbde8
.loc_02250FF4:
	bl       Sub_02252B30             ; 02250FF4 cd0600eb
	cmp      r0, #0                   ; 02250FF8 000050e3
	addle    sp, sp, #0x7c            ; 02250FFC 7cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251000 f08fbdd8
	mov      r0, r8                   ; 02251004 0800a0e1
	str      r7, [r4, #0x1c]          ; 02251008 1c7084e5
	bl       Thunk_0224CAB8           ; 0225100C a9eeffeb
	rsb      r0, r5, #0x200           ; 02251010 020c65e2
	bl       Sub_02092F8C             ; 02251014 dc07f9eb
	add      sp, sp, #0x7c            ; 02251018 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225101C f08fbde8
.loc_02251020:
	ldr      r0, [r6]                 ; 02251020 000096e5
	mov      r2, r8                   ; 02251024 0820a0e1
	ldr      r1, [r0, #0x20]          ; 02251028 201090e5
	add      r0, r1, #0x400           ; 0225102C 010b81e2
	ldrsh    r0, [r0, #0x38]          ; 02251030 f803d0e1
	add      r1, r1, #0x168           ; 02251034 5a1f81e2
	bl       Sub_02093534             ; 02251038 3d09f9eb
	mov      r0, #0x26                ; 0225103C 2600a0e3
	bl       Sub_02252A04             ; 02251040 6f0600eb
	ldr      r2, [r6]                 ; 02251044 002096e5
	mov      r1, r0                   ; 02251048 0010a0e1
	ldr      r0, [r2, #0x20]          ; 0225104C 200092e5
	bl       Sprintf                  ; 02251050 d535f7eb
	ldr      r0, [r6]                 ; 02251054 000096e5
	ldr      r0, [r0, #0x20]          ; 02251058 200090e5
	bl       Sub_02252AC0             ; 0225105C 970600eb
	sub      r0, r5, #0x58            ; 02251060 580045e2
	add      sp, sp, #0x7c            ; 02251064 7cd08de2
	str      r0, [r4, #0x1c]          ; 02251068 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225106C f08fbde8
.loc_02251070:
	ldr      r0, [r6]                 ; 02251070 000096e5
	ldr      r0, [r0, #0x20]          ; 02251074 200090e5
	add      r0, r0, #0x200           ; 02251078 020c80e2
	ldrsh    r0, [r0, #0x30]          ; 0225107C f003d0e1
	cmp      r0, #8                   ; 02251080 080050e3
	addls    pc, pc, r0, lsl #2       ; 02251084 00f18f90
	b        .loc_022510E0            ; 02251088 140000ea
.loc_0225108C:
	b        .loc_022510E0            ; 0225108C 130000ea
.loc_02251090:
	b        .loc_022510B8            ; 02251090 080000ea
.loc_02251094:
	b        .loc_022510B0            ; 02251094 050000ea
.loc_02251098:
	b        .loc_022510E0            ; 02251098 100000ea
.loc_0225109C:
	b        .loc_022510E0            ; 0225109C 0f0000ea
.loc_022510A0:
	b        .loc_022510E0            ; 022510A0 0e0000ea
.loc_022510A4:
	b        .loc_022510E0            ; 022510A4 0d0000ea
.loc_022510A8:
	b        .loc_022510C0            ; 022510A8 040000ea
.loc_022510AC:
	b        .loc_022510C8            ; 022510AC 050000ea
.loc_022510B0:
	mov      r0, #0x27                ; 022510B0 2700a0e3
	b        .loc_022510CC            ; 022510B4 040000ea
.loc_022510B8:
	mov      r0, #0x28                ; 022510B8 2800a0e3
	b        .loc_022510CC            ; 022510BC 020000ea
.loc_022510C0:
	mov      r0, #0x29                ; 022510C0 2900a0e3
	b        .loc_022510CC            ; 022510C4 000000ea
.loc_022510C8:
	mov      r0, #0x2a                ; 022510C8 2a00a0e3
.loc_022510CC:
	bl       Sub_02252A04             ; 022510CC 4c0600eb
	ldr      r2, [r6]                 ; 022510D0 002096e5
	mov      r1, r0                   ; 022510D4 0010a0e1
	ldr      r0, [r2, #0x20]          ; 022510D8 200092e5
	bl       Sprintf                  ; 022510DC b235f7eb
.loc_022510E0:
	ldr      r0, [r6]                 ; 022510E0 000096e5
	ldr      r0, [r0, #0x20]          ; 022510E4 200090e5
	bl       Sub_02252AC0             ; 022510E8 740600eb
	ldr      r0, [pc, #0x13c]         ; 022510EC 3c019fe5
	add      sp, sp, #0x7c            ; 022510F0 7cd08de2
	str      r0, [r4, #0x1c]          ; 022510F4 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022510F8 f08fbde8
.loc_022510FC:
	ldr      r0, [r6]                 ; 022510FC 000096e5
	ldr      r0, [r0, #0x20]          ; 02251100 200090e5
	add      r0, r0, #0x200           ; 02251104 020c80e2
	ldrsh    r0, [r0, #0x30]          ; 02251108 f003d0e1
	cmp      r0, #9                   ; 0225110C 090050e3
	beq      .loc_02251120            ; 02251110 0200000a
	cmp      r0, #0xa                 ; 02251114 0a0050e3
	beq      .loc_02251128            ; 02251118 0200000a
	b        .loc_02251140            ; 0225111C 070000ea
.loc_02251120:
	mov      r0, #0x45                ; 02251120 4500a0e3
	b        .loc_0225112C            ; 02251124 000000ea
.loc_02251128:
	mov      r0, #0x46                ; 02251128 4600a0e3
.loc_0225112C:
	bl       Sub_02252A04             ; 0225112C 340600eb
	ldr      r2, [r6]                 ; 02251130 002096e5
	mov      r1, r0                   ; 02251134 0010a0e1
	ldr      r0, [r2, #0x20]          ; 02251138 200092e5
	bl       Sprintf                  ; 0225113C 9a35f7eb
.loc_02251140:
	ldr      r0, [r6]                 ; 02251140 000096e5
	ldr      r0, [r0, #0x20]          ; 02251144 200090e5
	bl       Sub_02252AC0             ; 02251148 5c0600eb
	ldr      r0, [pc, #0xdc]          ; 0225114C dc009fe5
	add      sp, sp, #0x7c            ; 02251150 7cd08de2
	str      r0, [r4, #0x1c]          ; 02251154 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251158 f08fbde8
.loc_0225115C:
	bl       Sub_02252B30             ; 0225115C 730600eb
	cmp      r0, #0                   ; 02251160 000050e3
	addle    sp, sp, #0x7c            ; 02251164 7cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251168 f08fbdd8
	mov      r0, r8                   ; 0225116C 0800a0e1
	str      r7, [r4, #0x1c]          ; 02251170 1c7084e5
	bl       Thunk_0224CAB8           ; 02251174 4feeffeb
	add      sp, sp, #0x7c            ; 02251178 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225117C f08fbde8
.loc_02251180:
	bl       Sub_0224E918             ; 02251180 e4f5ffeb
	add      r0, sp, #0x6c            ; 02251184 6c008de2
	mov      r1, #1                   ; 02251188 0110a0e3
	bl       Sub_020CA4BC             ; 0225118C cae4f9eb
	cmp      r0, #0                   ; 02251190 000050e3
	bne      .loc_022511BC            ; 02251194 0800001a
	bl       Sub_0208F2F8             ; 02251198 56f8f8eb
	bl       Thunk_0224CAA0           ; 0225119C 3feeffeb
	mov      r0, #2                   ; 022511A0 0200a0e3
	bl       SoundEffectPlay          ; 022511A4 0aecf8eb
	ldr      r0, [r4, #0x1c]          ; 022511A8 1c0094e5
	add      sp, sp, #0x7c            ; 022511AC 7cd08de2
	add      r0, r0, #1               ; 022511B0 010080e2
	str      r0, [r4, #0x1c]          ; 022511B4 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022511B8 f08fbde8
.loc_022511BC:
	bl       Thunk_0224CAAC           ; 022511BC 3aeeffeb
	mov      r1, #1                   ; 022511C0 0110a0e3
	sub      r1, r1, #4               ; 022511C4 041041e2
	cmp      r0, r1                   ; 022511C8 010050e1
	beq      .loc_022514EC            ; 022511CC c600000a
	mov      r1, #1                   ; 022511D0 0110a0e3
	sub      r1, r1, #3               ; 022511D4 031041e2
	cmp      r0, r1                   ; 022511D8 010050e1
	mov      r7, r6                   ; 022511DC 0670a0e1
	beq      .loc_022511F8            ; 022511E0 0400000a
	mov      r1, #1                   ; 022511E4 0110a0e3
	sub      r1, r1, #2               ; 022511E8 021041e2
	cmp      r0, r1                   ; 022511EC 010050e1
	beq      .loc_022514EC            ; 022511F0 bd00000a
	b        .loc_02251234            ; 022511F4 0e0000ea
.loc_022511F8:
	bl       Thunk_0224CAA0           ; 022511F8 28eeffeb
	bl       Sub_0224E938             ; 022511FC cdf5ffeb
	bl       Sub_0208F2F8             ; 02251200 3cf8f8eb
	ldr      r0, [r4, #0x1c]          ; 02251204 1c0094e5
	add      r0, r0, #1               ; 02251208 010080e2
	str      r0, [r4, #0x1c]          ; 0225120C 1c0084e5
	b        .loc_022514EC            ; 02251210 b50000ea
	.word    0x000001A5          ; 02251214
	.word    0x0000019A          ; 02251218
	.word    0x000001A6          ; 0225121C
	.word    0x02261474          ; 02251220
	.word    0x02261478          ; 02251224
	.word    0x0226147C          ; 02251228
	.word    0x02261480          ; 0225122C
	.word    0x000001A9          ; 02251230
.loc_02251234:
	bl       Thunk_0224CAE8           ; 02251234 2beeffeb
	ldr      r1, [r7]                 ; 02251238 001097e5
	mov      fp, r0                   ; 0225123C 00b0a0e1
	ldr      r3, [r1, #0x20]          ; 02251240 203091e5
	add      r1, r8, #1               ; 02251244 011088e2
	add      r0, r3, fp, lsl #1       ; 02251248 8b0083e0
	add      r0, r0, #0x200           ; 0225124C 020c80e2
	ldrsh    r2, [r0, #0x38]          ; 02251250 f823d0e1
	add      r0, r3, #0x400           ; 02251254 010b83e2
	lsl      r1, r1, #0x10            ; 02251258 0118a0e1
	strh     r2, [r0, #0x3a]          ; 0225125C ba23c0e1
	ldr      r0, [r7]                 ; 02251260 000097e5
	lsr      sb, r1, #0x10            ; 02251264 2198a0e1
	ldr      r0, [r0, #0x20]          ; 02251268 200090e5
	add      r0, r0, #0x400           ; 0225126C 010b80e2
	ldrsh    r1, [r0, #0x3e]          ; 02251270 fe13d0e1
	add      r1, r1, #1               ; 02251274 011081e2
	strh     r1, [r0, #0x3e]          ; 02251278 be13c0e1
	ldr      r0, [r7]                 ; 0225127C 000097e5
	ldr      r8, [r0, #0x20]          ; 02251280 208090e5
	add      r0, r8, #0x200           ; 02251284 020c88e2
	ldrsh    r0, [r0, #0x30]          ; 02251288 f003d0e1
	cmp      r0, #3                   ; 0225128C 030050e3
	bne      .loc_02251374            ; 02251290 3700001a
	add      r0, r8, #0x400           ; 02251294 010b88e2
	ldrsh    r0, [r0, #0x3a]          ; 02251298 fa03d0e1
	bl       InventoryGetCountB       ; 0225129C 4670f9eb
	add      r1, r8, #0x400           ; 022512A0 011b88e2
	mov      r8, r0                   ; 022512A4 0080a0e1
	ldrsh    r0, [r1, #0x3a]          ; 022512A8 fa03d1e1
	bl       ItemCountEquipped        ; 022512AC 7a70f9eb
	subs     r0, r8, r0               ; 022512B0 000058e0
	mov      r0, #1                   ; 022512B4 0100a0e3
	bne      .loc_022512CC            ; 022512B8 0300001a
	mov      r1, #0x208               ; 022512BC 821fa0e3
	str      r1, [r4, #0x1c]          ; 022512C0 1c1084e5
	bl       Thunk_0224CAB8           ; 022512C4 fbedffeb
	b        .loc_022514EC            ; 022512C8 870000ea
.loc_022512CC:
	sub      r1, r5, #3               ; 022512CC 031045e2
	str      r1, [r4, #0x1c]          ; 022512D0 1c1084e5
	bl       Thunk_0224CAB8           ; 022512D4 f7edffeb
	ldr      r1, [r7]                 ; 022512D8 001097e5
	mov      r0, #0x2b                ; 022512DC 2b00a0e3
	ldr      r4, [r1, #0x20]          ; 022512E0 204091e5
	bl       Sub_02252A04             ; 022512E4 c60500eb
	str      r0, [sp, #0x64]          ; 022512E8 64008de5
	ldr      r0, [r7]                 ; 022512EC 000097e5
	ldr      r0, [r0, #0x20]          ; 022512F0 200090e5
	add      r0, r0, #0x400           ; 022512F4 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 022512F8 fa03d0e1
	bl       InventoryGetCountB       ; 022512FC 2e70f9eb
	mov      r8, r0                   ; 02251300 0080a0e1
	add      r0, r4, #0x400           ; 02251304 010b84e2
	ldrsh    r0, [r0, #0x3a]          ; 02251308 fa03d0e1
	bl       ItemCountEquipped        ; 0225130C 6270f9eb
	ldr      r1, [r7]                 ; 02251310 001097e5
	mov      r5, r0                   ; 02251314 0050a0e1
	ldr      r0, [r1, #0x20]          ; 02251318 200091e5
	add      r0, r0, #0x400           ; 0225131C 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 02251320 fa03d0e1
	bl       InventoryGetCountB       ; 02251324 2470f9eb
	mov      r7, r0                   ; 02251328 0070a0e1
	add      r0, r4, #0x400           ; 0225132C 010b84e2
	ldrsh    r0, [r0, #0x3a]          ; 02251330 fa03d0e1
	bl       ItemCountEquipped        ; 02251334 5870f9eb
	sub      r0, r7, r0               ; 02251338 000047e0
	sub      r1, r8, r5               ; 0225133C 051048e0
	lsl      r0, r0, #0x10            ; 02251340 0008a0e1
	asr      r0, r0, #0x10            ; 02251344 4008a0e1
	lsl      r1, r1, #0x10            ; 02251348 0118a0e1
	add      r3, r4, fp, lsl #1       ; 0225134C 8b3084e0
	str      r0, [sp]                 ; 02251350 00008de5
	asr      r2, r1, #0x10            ; 02251354 4128a0e1
	mov      r1, #1                   ; 02251358 0110a0e3
	add      r3, r3, #0x200           ; 0225135C 023c83e2
	str      r1, [sp, #4]             ; 02251360 04108de5
	ldrsh    r3, [r3, #0x38]          ; 02251364 f833d3e1
	ldr      r0, [sp, #0x64]          ; 02251368 64009de5
	bl       Format_0224CAF4          ; 0225136C e0edffeb
	b        .loc_022514E8            ; 02251370 5c0000ea
.loc_02251374:
	cmp      r0, #5                   ; 02251374 050050e3
	add      r0, r8, #0x400           ; 02251378 010b88e2
	ldrsh    r0, [r0, #0x3a]          ; 0225137C fa03d0e1
	bne      .loc_0225145C            ; 02251380 3500001a
	bl       InventoryGetCountB       ; 02251384 0c70f9eb
	add      r1, r8, #0x400           ; 02251388 011b88e2
	mov      r8, r0                   ; 0225138C 0080a0e1
	ldrsh    r0, [r1, #0x3a]          ; 02251390 fa03d1e1
	bl       Sub_020AEDA8             ; 02251394 8376f9eb
	subs     r0, r8, r0               ; 02251398 000058e0
	mov      r0, #1                   ; 0225139C 0100a0e3
	bne      .loc_022513B4            ; 022513A0 0300001a
	mov      r1, #0x208               ; 022513A4 821fa0e3
	str      r1, [r4, #0x1c]          ; 022513A8 1c1084e5
	bl       Thunk_0224CAB8           ; 022513AC c1edffeb
	b        .loc_02251458            ; 022513B0 280000ea
.loc_022513B4:
	sub      r1, r5, #3               ; 022513B4 031045e2
	str      r1, [r4, #0x1c]          ; 022513B8 1c1084e5
	bl       Thunk_0224CAB8           ; 022513BC bdedffeb
	ldr      r1, [r7]                 ; 022513C0 001097e5
	mov      r0, #0x2b                ; 022513C4 2b00a0e3
	ldr      r4, [r1, #0x20]          ; 022513C8 204091e5
	bl       Sub_02252A04             ; 022513CC 8c0500eb
	str      r0, [sp, #0x68]          ; 022513D0 68008de5
	ldr      r0, [r7]                 ; 022513D4 000097e5
	ldr      r0, [r0, #0x20]          ; 022513D8 200090e5
	add      r0, r0, #0x400           ; 022513DC 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 022513E0 fa03d0e1
	bl       InventoryGetCountB       ; 022513E4 f46ff9eb
	mov      r8, r0                   ; 022513E8 0080a0e1
	add      r0, r4, #0x400           ; 022513EC 010b84e2
	ldrsh    r0, [r0, #0x3a]          ; 022513F0 fa03d0e1
	bl       Sub_020AEDA8             ; 022513F4 6b76f9eb
	ldr      r1, [r7]                 ; 022513F8 001097e5
	mov      r5, r0                   ; 022513FC 0050a0e1
	ldr      r0, [r1, #0x20]          ; 02251400 200091e5
	add      r0, r0, #0x400           ; 02251404 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 02251408 fa03d0e1
	bl       InventoryGetCountB       ; 0225140C ea6ff9eb
	mov      r7, r0                   ; 02251410 0070a0e1
	add      r0, r4, #0x400           ; 02251414 010b84e2
	ldrsh    r0, [r0, #0x3a]          ; 02251418 fa03d0e1
	bl       Sub_020AEDA8             ; 0225141C 6176f9eb
	sub      r0, r7, r0               ; 02251420 000047e0
	sub      r1, r8, r5               ; 02251424 051048e0
	lsl      r0, r0, #0x10            ; 02251428 0008a0e1
	asr      r0, r0, #0x10            ; 0225142C 4008a0e1
	lsl      r1, r1, #0x10            ; 02251430 0118a0e1
	add      r3, r4, fp, lsl #1       ; 02251434 8b3084e0
	str      r0, [sp]                 ; 02251438 00008de5
	asr      r2, r1, #0x10            ; 0225143C 4128a0e1
	mov      r1, #1                   ; 02251440 0110a0e3
	add      r3, r3, #0x200           ; 02251444 023c83e2
	str      r1, [sp, #4]             ; 02251448 04108de5
	ldrsh    r3, [r3, #0x38]          ; 0225144C f833d3e1
	ldr      r0, [sp, #0x68]          ; 02251450 68009de5
	bl       Format_0224CAF4          ; 02251454 a6edffeb
.loc_02251458:
	b        .loc_022514E8            ; 02251458 220000ea
.loc_0225145C:
	bl       InventoryGetCountB       ; 0225145C d66ff9eb
	cmp      r0, #0                   ; 02251460 000050e3
	mov      r0, #1                   ; 02251464 0100a0e3
	bne      .loc_0225147C            ; 02251468 0300001a
	bl       Thunk_0224CAB8           ; 0225146C 91edffeb
	mov      r0, #0x208               ; 02251470 820fa0e3
	str      r0, [r4, #0x1c]          ; 02251474 1c0084e5
	b        .loc_022514E8            ; 02251478 1a0000ea
.loc_0225147C:
	sub      r1, r5, #3               ; 0225147C 031045e2
	str      r1, [r4, #0x1c]          ; 02251480 1c1084e5
	bl       Thunk_0224CAB8           ; 02251484 8bedffeb
	ldr      r1, [r7]                 ; 02251488 001097e5
	mov      r0, #0x2b                ; 0225148C 2b00a0e3
	ldr      r5, [r1, #0x20]          ; 02251490 205091e5
	bl       Sub_02252A04             ; 02251494 5a0500eb
	mov      r7, r0                   ; 02251498 0070a0e1
	add      r0, r5, #0x400           ; 0225149C 010b85e2
	ldrsh    r0, [r0, #0x3a]          ; 022514A0 fa03d0e1
	bl       InventoryGetCountB       ; 022514A4 c46ff9eb
	mov      r4, r0                   ; 022514A8 0040a0e1
	add      r0, r5, #0x400           ; 022514AC 010b85e2
	ldrsh    r0, [r0, #0x3a]          ; 022514B0 fa03d0e1
	bl       InventoryGetCountB       ; 022514B4 c06ff9eb
	lsl      r0, r0, #0x10            ; 022514B8 0008a0e1
	lsl      r1, r4, #0x10            ; 022514BC 0418a0e1
	asr      r0, r0, #0x10            ; 022514C0 4008a0e1
	add      r3, r5, fp, lsl #1       ; 022514C4 8b3085e0
	asr      r2, r1, #0x10            ; 022514C8 4128a0e1
	str      r0, [sp]                 ; 022514CC 00008de5
	mov      r1, #1                   ; 022514D0 0110a0e3
	add      r3, r3, #0x200           ; 022514D4 023c83e2
	str      r1, [sp, #4]             ; 022514D8 04108de5
	ldrsh    r3, [r3, #0x38]          ; 022514DC f833d3e1
	mov      r0, r7                   ; 022514E0 0700a0e1
	bl       Format_0224CAF4          ; 022514E4 82edffeb
.loc_022514E8:
	bl       Sub_0224E938             ; 022514E8 12f5ffeb
.loc_022514EC:
	mov      r4, #0                   ; 022514EC 0040a0e3
	bl       Thunk_0224CADC           ; 022514F0 79edffeb
	cmp      r0, #1                   ; 022514F4 010050e3
	beq      .loc_02251514            ; 022514F8 0500000a
	ldr      r0, [r6]                 ; 022514FC 000096e5
	ldr      r0, [r0, #0x20]          ; 02251500 200090e5
	add      r0, r0, #0x400           ; 02251504 010b80e2
	ldrsh    r0, [r0, #0x3c]          ; 02251508 fc03d0e1
	cmp      r0, #0                   ; 0225150C 000050e3
	beq      .loc_02251560            ; 02251510 1200000a
.loc_02251514:
	ldr      r0, [r6]                 ; 02251514 000096e5
	ldr      r0, [r0, #0x20]          ; 02251518 200090e5
	add      r0, r0, #0x400           ; 0225151C 010b80e2
	strh     r4, [r0, #0x3c]          ; 02251520 bc43c0e1
	ldr      r0, [r6]                 ; 02251524 000096e5
	ldr      r0, [r0, #0x20]          ; 02251528 200090e5
	add      r0, r0, #0x400           ; 0225152C 010b80e2
	ldrsh    r0, [r0, #0x46]          ; 02251530 f604d0e1
	cmp      r0, #0                   ; 02251534 000050e3
	beq      .loc_0225155C            ; 02251538 0700000a
	sub      r0, r4, #1               ; 0225153C 010044e2
	bl       Sub_02092F8C             ; 02251540 9106f9eb
	ldr      r0, [r6]                 ; 02251544 000096e5
	ldr      r0, [r0, #0x20]          ; 02251548 200090e5
	add      r0, r0, #0x400           ; 0225154C 010b80e2
	ldrsh    r1, [r0, #0x3e]          ; 02251550 fe13d0e1
	add      r1, r1, #1               ; 02251554 011081e2
	strh     r1, [r0, #0x3e]          ; 02251558 be13c0e1
.loc_0225155C:
	bl       Sub_0224E56C             ; 0225155C 02f4ffeb
.loc_02251560:
	cmp      sl, #0                   ; 02251560 00005ae3
	beq      .loc_02251574            ; 02251564 0200000a
	cmp      sb, #0                   ; 02251568 000059e3
	addeq    sp, sp, #0x7c            ; 0225156C 7cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251570 f08fbd08
.loc_02251574:
	ldr      r0, [r6]                 ; 02251574 000096e5
	ldr      r0, [r0, #0x20]          ; 02251578 200090e5
	add      r0, r0, #0x400           ; 0225157C 010b80e2
	ldrsh    r1, [r0, #0x3e]          ; 02251580 fe13d0e1
	cmp      r1, #0                   ; 02251584 000051e3
	addeq    sp, sp, #0x7c            ; 02251588 7cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225158C f08fbd08
	strh     r4, [r0, #0x3e]          ; 02251590 be43c0e1
	ldr      r0, [r6]                 ; 02251594 000096e5
	ldr      r0, [r0, #0x20]          ; 02251598 200090e5
	add      r0, r0, #0x200           ; 0225159C 020c80e2
	ldrsh    r0, [r0, #0x30]          ; 022515A0 f003d0e1
	cmp      r0, #6                   ; 022515A4 060050e3
	addls    pc, pc, r0, lsl #2       ; 022515A8 00f18f90
	b        .loc_0225266C            ; 022515AC 2e0400ea
.loc_022515B0:
	b        .loc_0225266C            ; 022515B0 2d0400ea
.loc_022515B4:
	b        .loc_0225266C            ; 022515B4 2c0400ea
.loc_022515B8:
	b        .loc_0225266C            ; 022515B8 2b0400ea
.loc_022515BC:
	b        .loc_022515CC            ; 022515BC 020000ea
.loc_022515C0:
	b        .loc_022515F4            ; 022515C0 0b0000ea
.loc_022515C4:
	b        .loc_0225161C            ; 022515C4 140000ea
.loc_022515C8:
	b        .loc_02251644            ; 022515C8 1d0000ea
.loc_022515CC:
	bl       Thunk_0224CAE8           ; 022515CC 45edffeb
	ldr      r2, [r6]                 ; 022515D0 002096e5
	mov      r1, #1                   ; 022515D4 0110a0e3
	ldr      r2, [r2, #0x20]          ; 022515D8 202092e5
	add      r0, r2, r0, lsl #1       ; 022515DC 800082e0
	add      r0, r0, #0x200           ; 022515E0 020c80e2
	ldrsh    r0, [r0, #0x38]          ; 022515E4 f803d0e1
	bl       Sub_02090830             ; 022515E8 90fcf8eb
	add      sp, sp, #0x7c            ; 022515EC 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022515F0 f08fbde8
.loc_022515F4:
	bl       Thunk_0224CAE8           ; 022515F4 3bedffeb
	ldr      r2, [r6]                 ; 022515F8 002096e5
	mov      r1, #1                   ; 022515FC 0110a0e3
	ldr      r2, [r2, #0x20]          ; 02251600 202092e5
	add      r0, r2, r0, lsl #1       ; 02251604 800082e0
	add      r0, r0, #0x200           ; 02251608 020c80e2
	ldrsh    r0, [r0, #0x38]          ; 0225160C f803d0e1
	bl       Sub_02090ED8             ; 02251610 30fef8eb
	add      sp, sp, #0x7c            ; 02251614 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251618 f08fbde8
.loc_0225161C:
	bl       Thunk_0224CAE8           ; 0225161C 31edffeb
	ldr      r2, [r6]                 ; 02251620 002096e5
	mov      r1, #1                   ; 02251624 0110a0e3
	ldr      r2, [r2, #0x20]          ; 02251628 202092e5
	add      r0, r2, r0, lsl #1       ; 0225162C 800082e0
	add      r0, r0, #0x200           ; 02251630 020c80e2
	ldrsh    r0, [r0, #0x38]          ; 02251634 f803d0e1
	bl       Sub_02091270             ; 02251638 0cfff8eb
	add      sp, sp, #0x7c            ; 0225163C 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251640 f08fbde8
.loc_02251644:
	bl       Thunk_0224CAE8           ; 02251644 27edffeb
	ldr      r2, [r6]                 ; 02251648 002096e5
	mov      r1, #1                   ; 0225164C 0110a0e3
	ldr      r2, [r2, #0x20]          ; 02251650 202092e5
	add      r0, r2, r0, lsl #1       ; 02251654 800082e0
	add      r0, r0, #0x200           ; 02251658 020c80e2
	ldrsh    r0, [r0, #0x38]          ; 0225165C f803d0e1
	bl       Sub_02091840             ; 02251660 7600f9eb
	add      sp, sp, #0x7c            ; 02251664 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251668 f08fbde8
.loc_0225166C:
	bl       Sub_0224CAC4             ; 0225166C 14edffeb
	cmp      r0, #0                   ; 02251670 000050e3
	addne    sp, sp, #0x7c            ; 02251674 7cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251678 f08fbd18
	mov      r0, #4                   ; 0225167C 0400a0e3
	bl       Sub_02252A04             ; 02251680 df0400eb
	mov      sl, r0                   ; 02251684 00a0a0e1
	mov      r0, #5                   ; 02251688 0500a0e3
	bl       Sub_02252A04             ; 0225168C dc0400eb
	mov      sb, r0                   ; 02251690 0090a0e1
	mov      r0, fp                   ; 02251694 0b00a0e1
	bl       Sub_02252A04             ; 02251698 d90400eb
	mov      r8, r0                   ; 0225169C 0080a0e1
	mov      r0, #7                   ; 022516A0 0700a0e3
	bl       Sub_02252A04             ; 022516A4 d60400eb
	mov      r7, r0                   ; 022516A8 0070a0e1
	mov      r0, #8                   ; 022516AC 0800a0e3
	bl       Sub_02252A04             ; 022516B0 d30400eb
	mov      r5, r0                   ; 022516B4 0050a0e1
	mov      r0, #3                   ; 022516B8 0300a0e3
	bl       Sub_02252A04             ; 022516BC d00400eb
	str      r5, [sp]                 ; 022516C0 00508de5
	str      r0, [sp, #4]             ; 022516C4 04008de5
	ldr      r5, [r6]                 ; 022516C8 005096e5
	mov      r1, sb                   ; 022516CC 0910a0e1
	ldr      r5, [r5, #0x20]          ; 022516D0 205095e5
	mov      r2, r8                   ; 022516D4 0820a0e1
	add      r5, r5, #0x400           ; 022516D8 015b85e2
	ldrsh    r5, [r5, #0x42]          ; 022516DC f254d5e1
	mov      r3, r7                   ; 022516E0 0730a0e1
	mov      r0, sl                   ; 022516E4 0a00a0e1
	str      r5, [sp, #8]             ; 022516E8 08508de5
	bl       Sub_02252B48             ; 022516EC 150500eb
	add      r0, fp, #0x128           ; 022516F0 4a0f8be2
	str      r0, [r4, #0x1c]          ; 022516F4 1c0084e5
	mov      r0, #0x17                ; 022516F8 1700a0e3
	bl       Sub_02252A04             ; 022516FC c00400eb
	bl       Sub_02252C90             ; 02251700 620500eb
	add      sp, sp, #0x7c            ; 02251704 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251708 f08fbde8
.loc_0225170C:
	bl       Sub_0224E918             ; 0225170C 81f4ffeb
	bl       Sub_0224E958             ; 02251710 90f4ffeb
	bl       Sub_0224CCA8             ; 02251714 63edffeb
	sub      r1, r8, #2               ; 02251718 021048e2
	cmp      r0, r1                   ; 0225171C 010050e1
	beq      .loc_02251738            ; 02251720 0400000a
	rsb      r1, r5, #0x200           ; 02251724 021c65e2
	cmp      r0, r1                   ; 02251728 010050e1
	addeq    sp, sp, #0x7c            ; 0225172C 7cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251730 f08fbd08
	b        .loc_02251750            ; 02251734 050000ea
.loc_02251738:
	mov      r0, r8                   ; 02251738 0800a0e1
	str      r7, [r4, #0x1c]          ; 0225173C 1c7084e5
	bl       Thunk_0224CAB8           ; 02251740 dcecffeb
	bl       Sub_0224E978             ; 02251744 8bf4ffeb
	add      sp, sp, #0x7c            ; 02251748 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225174C f08fbde8
.loc_02251750:
	ldr      r1, [r4, #0x1c]          ; 02251750 1c1094e5
	add      r1, r1, #1               ; 02251754 011081e2
	str      r1, [r4, #0x1c]          ; 02251758 1c1084e5
	ldr      r1, [r6]                 ; 0225175C 001096e5
	ldr      r1, [r1, #0x20]          ; 02251760 201091e5
	add      r1, r1, #0x400           ; 02251764 011b81e2
	strh     r0, [r1, #0x38]          ; 02251768 b803c1e1
	bl       Sub_0224E978             ; 0225176C 81f4ffeb
	bl       Sub_0224E938             ; 02251770 70f4ffeb
	add      sp, sp, #0x7c            ; 02251774 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251778 f08fbde8
.loc_0225177C:
	ldr      r0, [r6]                 ; 0225177C 000096e5
	mov      r2, r8                   ; 02251780 0820a0e1
	ldr      r1, [r0, #0x20]          ; 02251784 201090e5
	add      r0, r1, #0x400           ; 02251788 010b81e2
	ldrsh    r0, [r0, #0x38]          ; 0225178C f803d0e1
	add      r1, r1, #0x168           ; 02251790 5a1f81e2
	bl       Sub_02093534             ; 02251794 6607f9eb
	ldr      r0, [r6]                 ; 02251798 000096e5
	ldr      r0, [r0, #0x20]          ; 0225179C 200090e5
	add      r0, r0, #0x200           ; 022517A0 020c80e2
	ldrsh    r0, [r0, #0x30]          ; 022517A4 f003d0e1
	cmp      r0, #6                   ; 022517A8 060050e3
	bne      .loc_0225180C            ; 022517AC 1600001a
	bl       Memcpy_020A50FC          ; 022517B0 514ef9eb
	ldr      r0, [r6]                 ; 022517B4 000096e5
	ldr      r0, [r0, #0x20]          ; 022517B8 200090e5
	add      r0, r0, #0x400           ; 022517BC 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 022517C0 fa03d0e1
	bl       Sub_0210CE1C             ; 022517C4 94edfaeb
	cmp      r0, #0                   ; 022517C8 000050e3
	beq      .loc_022517F4            ; 022517CC 0800000a
	ldr      r0, [r6]                 ; 022517D0 000096e5
	ldr      r0, [r0, #0x20]          ; 022517D4 200090e5
	add      r0, r0, #0x400           ; 022517D8 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 022517DC fa03d0e1
	bl       ItemGetRecord            ; 022517E0 3f6cf9eb
	ldrsh    r0, [r0, #4]             ; 022517E4 f400d0e1
	bl       MsgGetStringBank7        ; 022517E8 21d3faeb
	mov      r1, r0                   ; 022517EC 0010a0e1
	b        .loc_022517F8            ; 022517F0 000000ea
.loc_022517F4:
	; ptr 0x02261484
	ldr      r1, [pc, #0xe78]         ; 022517F4 781e9fe5
.loc_022517F8:
	mov      r0, r8                   ; 022517F8 0800a0e1
	bl       MsgNameSlotSet           ; 022517FC 4e4ef9eb
	ldr      r1, [r6]                 ; 02251800 001096e5
	mov      r0, #1                   ; 02251804 0100a0e3
	b        .loc_02251840            ; 02251808 0c0000ea
.loc_0225180C:
	bl       Memcpy_020A50FC          ; 0225180C 3a4ef9eb
	ldr      r0, [r6]                 ; 02251810 000096e5
	ldr      r0, [r0, #0x20]          ; 02251814 200090e5
	add      r0, r0, #0x400           ; 02251818 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 0225181C fa03d0e1
	bl       ItemGetRecord            ; 02251820 2f6cf9eb
	ldrsh    r0, [r0, #4]             ; 02251824 f400d0e1
	bl       MsgGetStringBank7        ; 02251828 11d3faeb
	mov      r1, r0                   ; 0225182C 0010a0e1
	mov      r0, r8                   ; 02251830 0800a0e1
	bl       MsgNameSlotSet           ; 02251834 404ef9eb
	mov      r0, #1                   ; 02251838 0100a0e3
	ldr      r1, [r6]                 ; 0225183C 001096e5
.loc_02251840:
	ldr      r1, [r1, #0x20]          ; 02251840 201091e5
	add      r1, r1, #0x168           ; 02251844 5a1f81e2
	bl       MsgNameSlotSet           ; 02251848 3b4ef9eb
	mov      r0, #0x2c                ; 0225184C 2c00a0e3
	bl       Sub_02252A04             ; 02251850 6b0400eb
	ldr      r1, [r6]                 ; 02251854 001096e5
	mov      r2, #0x78                ; 02251858 7820a0e3
	ldr      r1, [r1, #0x20]          ; 0225185C 201091e5
	bl       MsgExpandEscapes         ; 02251860 364cf9eb
	mov      r0, #0x2d                ; 02251864 2d00a0e3
	bl       Sub_02252A04             ; 02251868 650400eb
	ldr      r2, [r6]                 ; 0225186C 002096e5
	mov      r1, r0                   ; 02251870 0010a0e1
	ldr      r0, [r2, #0x20]          ; 02251874 200092e5
	add      r0, r0, #0xf0            ; 02251878 f00080e2
	bl       Sprintf                  ; 0225187C ca33f7eb
	mov      r0, #0x2e                ; 02251880 2e00a0e3
	bl       Sub_02252A04             ; 02251884 5e0400eb
	mov      r1, r0                   ; 02251888 0010a0e1
	ldr      r0, [r6]                 ; 0225188C 000096e5
	ldr      r0, [r0, #0x20]          ; 02251890 200090e5
	add      r0, r0, #0x12c           ; 02251894 4b0f80e2
	bl       Sprintf                  ; 02251898 c333f7eb
	ldr      r0, [r6]                 ; 0225189C 000096e5
	mov      r3, #1                   ; 022518A0 0130a0e3
	ldr      r0, [r0, #0x20]          ; 022518A4 200090e5
	add      r1, r0, #0xf0            ; 022518A8 f01080e2
	add      r2, r0, #0x12c           ; 022518AC 4b2f80e2
	bl       Sub_02252A18             ; 022518B0 580400eb
	ldr      r0, [r4, #0x1c]          ; 022518B4 1c0094e5
	add      sp, sp, #0x7c            ; 022518B8 7cd08de2
	add      r0, r0, #1               ; 022518BC 010080e2
	str      r0, [r4, #0x1c]          ; 022518C0 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022518C4 f08fbde8
.loc_022518C8:
	bl       Sub_02252A90             ; 022518C8 700400eb
	cmp      r0, #0                   ; 022518CC 000050e3
	bne      .loc_02251AA8            ; 022518D0 7400001a
	ldr      r0, [r6]                 ; 022518D4 000096e5
	ldr      r0, [r0, #0x20]          ; 022518D8 200090e5
	add      r0, r0, #0x400           ; 022518DC 010b80e2
	ldrsh    r1, [r0, #0x38]          ; 022518E0 f813d0e1
	ldrsh    r0, [r0, #0x3a]          ; 022518E4 fa03d0e1
	rsb      r1, r1, #0               ; 022518E8 001061e2
	bl       InventoryAddItem         ; 022518EC cd6ef9eb
	ldr      r0, [r6]                 ; 022518F0 000096e5
	ldr      r0, [r0, #0x20]          ; 022518F4 200090e5
	add      r0, r0, #0x400           ; 022518F8 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 022518FC fa03d0e1
	bl       ItemGetRecord            ; 02251900 f76bf9eb
	ldr      r1, [r6]                 ; 02251904 001096e5
	ldr      r0, [r0, #8]             ; 02251908 080090e5
	ldr      r2, [r1, #0x20]          ; 0225190C 202091e5
	lsr      r1, r0, #1               ; 02251910 a010a0e1
	add      r0, r2, #0x400           ; 02251914 010b82e2
	ldrsh    r2, [r0, #0x38]          ; 02251918 f823d0e1
	mul      r0, r2, r1               ; 0225191C 920100e0
	bl       BitsAdd                  ; 02251920 c56ff9eb
	bl       Sub_0224E56C             ; 02251924 10f3ffeb
	ldr      r0, [r6]                 ; 02251928 000096e5
	ldr      r0, [r0, #0x20]          ; 0225192C 200090e5
	add      r0, r0, #0x200           ; 02251930 020c80e2
	ldrsh    r0, [r0, #0x30]          ; 02251934 f003d0e1
	cmp      r0, #6                   ; 02251938 060050e3
	addls    pc, pc, r0, lsl #2       ; 0225193C 00f18f90
	b        .loc_02251980            ; 02251940 0e0000ea
.loc_02251944:
	b        .loc_02251980            ; 02251944 0d0000ea
.loc_02251948:
	b        .loc_02251980            ; 02251948 0c0000ea
.loc_0225194C:
	b        .loc_02251980            ; 0225194C 0b0000ea
.loc_02251950:
	b        .loc_02251960            ; 02251950 020000ea
.loc_02251954:
	b        .loc_02251968            ; 02251954 030000ea
.loc_02251958:
	b        .loc_02251970            ; 02251958 040000ea
.loc_0225195C:
	b        .loc_02251978            ; 0225195C 050000ea
.loc_02251960:
	bl       Memcpy_0225295C          ; 02251960 fd0300eb
	b        .loc_0225197C            ; 02251964 040000ea
.loc_02251968:
	bl       Memcpy_022528E4          ; 02251968 dd0300eb
	b        .loc_0225197C            ; 0225196C 020000ea
.loc_02251970:
	bl       Sub_022527D0             ; 02251970 960300eb
	b        .loc_0225197C            ; 02251974 000000ea
.loc_02251978:
	bl       Sub_022526B8             ; 02251978 4e0300eb
.loc_0225197C:
	mov      r8, r0                   ; 0225197C 0080a0e1
.loc_02251980:
	ldr      r0, [r6]                 ; 02251980 000096e5
	ldr      r0, [r0, #0x20]          ; 02251984 200090e5
	add      r0, r0, #0x400           ; 02251988 010b80e2
	ldrsh    r0, [r0, #0x46]          ; 0225198C f604d0e1
	cmp      r0, r8                   ; 02251990 080050e1
	beq      .loc_02251A70            ; 02251994 3500000a
	bl       Sub_02093198             ; 02251998 fe05f9eb
	ldr      r0, [r6]                 ; 0225199C 000096e5
	ldr      r0, [r0, #0x20]          ; 022519A0 200090e5
	add      r0, r0, #0x400           ; 022519A4 010b80e2
	strh     r8, [r0, #0x46]          ; 022519A8 b684c0e1
	ldr      r0, [r6]                 ; 022519AC 000096e5
	ldr      r0, [r0, #0x20]          ; 022519B0 200090e5
	add      r0, r0, #0x200           ; 022519B4 020c80e2
	ldrsh    r0, [r0, #0x30]          ; 022519B8 f003d0e1
	cmp      r0, #6                   ; 022519BC 060050e3
	addls    pc, pc, r0, lsl #2       ; 022519C0 00f18f90
	b        .loc_02251A70            ; 022519C4 290000ea
.loc_022519C8:
	b        .loc_02251A70            ; 022519C8 280000ea
.loc_022519CC:
	b        .loc_02251A70            ; 022519CC 270000ea
.loc_022519D0:
	b        .loc_02251A70            ; 022519D0 260000ea
.loc_022519D4:
	b        .loc_022519E4            ; 022519D4 020000ea
.loc_022519D8:
	b        .loc_02251A08            ; 022519D8 0a0000ea
.loc_022519DC:
	b        .loc_02251A2C            ; 022519DC 120000ea
.loc_022519E0:
	b        .loc_02251A50            ; 022519E0 1a0000ea
.loc_022519E4:
	bl       Memcpy_0225295C          ; 022519E4 dc0300eb
	bl       Sub_02092F8C             ; 022519E8 6705f9eb
	ldr      r0, [r6]                 ; 022519EC 000096e5
	mov      r1, #1                   ; 022519F0 0110a0e3
	ldr      r0, [r0, #0x20]          ; 022519F4 200090e5
	add      r0, r0, #0x200           ; 022519F8 020c80e2
	ldrsh    r0, [r0, #0x38]          ; 022519FC f803d0e1
	bl       Sub_02090830             ; 02251A00 8afbf8eb
	b        .loc_02251A70            ; 02251A04 190000ea
.loc_02251A08:
	bl       Memcpy_022528E4          ; 02251A08 b50300eb
	bl       Sub_02092F8C             ; 02251A0C 5e05f9eb
	ldr      r0, [r6]                 ; 02251A10 000096e5
	mov      r1, #1                   ; 02251A14 0110a0e3
	ldr      r0, [r0, #0x20]          ; 02251A18 200090e5
	add      r0, r0, #0x200           ; 02251A1C 020c80e2
	ldrsh    r0, [r0, #0x38]          ; 02251A20 f803d0e1
	bl       Sub_02090ED8             ; 02251A24 2bfdf8eb
	b        .loc_02251A70            ; 02251A28 100000ea
.loc_02251A2C:
	bl       Sub_022527D0             ; 02251A2C 670300eb
	bl       Sub_02092F8C             ; 02251A30 5505f9eb
	ldr      r0, [r6]                 ; 02251A34 000096e5
	mov      r1, #1                   ; 02251A38 0110a0e3
	ldr      r0, [r0, #0x20]          ; 02251A3C 200090e5
	add      r0, r0, #0x200           ; 02251A40 020c80e2
	ldrsh    r0, [r0, #0x38]          ; 02251A44 f803d0e1
	bl       Sub_02091270             ; 02251A48 08fef8eb
	b        .loc_02251A70            ; 02251A4C 070000ea
.loc_02251A50:
	bl       Sub_022526B8             ; 02251A50 180300eb
	bl       Sub_02092F8C             ; 02251A54 4c05f9eb
	ldr      r0, [r6]                 ; 02251A58 000096e5
	mov      r1, #1                   ; 02251A5C 0110a0e3
	ldr      r0, [r0, #0x20]          ; 02251A60 200090e5
	add      r0, r0, #0x200           ; 02251A64 020c80e2
	ldrsh    r0, [r0, #0x38]          ; 02251A68 f803d0e1
	bl       Sub_02091840             ; 02251A6C 73fff8eb
.loc_02251A70:
	cmp      r8, #0                   ; 02251A70 000058e3
	bne      .loc_02251A7C            ; 02251A74 0000001a
	bl       Sub_0208F2F8             ; 02251A78 1ef6f8eb
.loc_02251A7C:
	ldr      r0, [r6]                 ; 02251A7C 000096e5
	add      sp, sp, #0x7c            ; 02251A80 7cd08de2
	ldr      r0, [r0, #0x20]          ; 02251A84 200090e5
	add      r0, r0, #0x400           ; 02251A88 010b80e2
	ldrsh    r1, [r0, #0x3c]          ; 02251A8C fc13d0e1
	add      r1, r1, #1               ; 02251A90 011081e2
	strh     r1, [r0, #0x3c]          ; 02251A94 bc13c0e1
	ldr      r0, [r4, #0x1c]          ; 02251A98 1c0094e5
	add      r0, r0, #1               ; 02251A9C 010080e2
	str      r0, [r4, #0x1c]          ; 02251AA0 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251AA4 f08fbde8
.loc_02251AA8:
	cmp      r0, #1                   ; 02251AA8 010050e3
	addne    sp, sp, #0x7c            ; 02251AAC 7cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251AB0 f08fbd18
	mov      r0, r8                   ; 02251AB4 0800a0e1
	str      r7, [r4, #0x1c]          ; 02251AB8 1c7084e5
	bl       Thunk_0224CAB8           ; 02251ABC fdebffeb
	bl       Sub_0224E918             ; 02251AC0 94f3ffeb
	add      sp, sp, #0x7c            ; 02251AC4 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251AC8 f08fbde8
.loc_02251ACC:
	ldr      r0, [r5]                 ; 02251ACC 000095e5
	mov      r2, r8                   ; 02251AD0 0820a0e1
	ldr      r1, [r0, #0x20]          ; 02251AD4 201090e5
	add      r0, r1, #0x400           ; 02251AD8 010b81e2
	ldrsh    r0, [r0, #0x38]          ; 02251ADC f803d0e1
	add      r1, r1, #0x168           ; 02251AE0 5a1f81e2
	bl       Sub_02093534             ; 02251AE4 9206f9eb
	ldr      r0, [r5]                 ; 02251AE8 000095e5
	ldr      r0, [r0, #0x20]          ; 02251AEC 200090e5
	add      r0, r0, #0x200           ; 02251AF0 020c80e2
	ldrsh    r0, [r0, #0x30]          ; 02251AF4 f003d0e1
	cmp      r0, #6                   ; 02251AF8 060050e3
	bne      .loc_02251B5C            ; 02251AFC 1600001a
	bl       Memcpy_020A50FC          ; 02251B00 7d4df9eb
	ldr      r0, [r5]                 ; 02251B04 000095e5
	ldr      r0, [r0, #0x20]          ; 02251B08 200090e5
	add      r0, r0, #0x400           ; 02251B0C 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 02251B10 fa03d0e1
	bl       Sub_0210CE1C             ; 02251B14 c0ecfaeb
	cmp      r0, #0                   ; 02251B18 000050e3
	beq      .loc_02251B44            ; 02251B1C 0800000a
	ldr      r0, [r5]                 ; 02251B20 000095e5
	ldr      r0, [r0, #0x20]          ; 02251B24 200090e5
	add      r0, r0, #0x400           ; 02251B28 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 02251B2C fa03d0e1
	bl       ItemGetRecord            ; 02251B30 6b6bf9eb
	ldrsh    r0, [r0, #4]             ; 02251B34 f400d0e1
	bl       MsgGetStringBank7        ; 02251B38 4dd2faeb
	mov      r1, r0                   ; 02251B3C 0010a0e1
	b        .loc_02251B48            ; 02251B40 000000ea
.loc_02251B44:
	; ptr 0x02261498
	ldr      r1, [pc, #0xb2c]         ; 02251B44 2c1b9fe5
.loc_02251B48:
	mov      r0, r8                   ; 02251B48 0800a0e1
	bl       MsgNameSlotSet           ; 02251B4C 7a4df9eb
	ldr      r1, [r5]                 ; 02251B50 001095e5
	mov      r0, #1                   ; 02251B54 0100a0e3
	b        .loc_02251B90            ; 02251B58 0c0000ea
.loc_02251B5C:
	bl       Memcpy_020A50FC          ; 02251B5C 664df9eb
	ldr      r0, [r5]                 ; 02251B60 000095e5
	ldr      r0, [r0, #0x20]          ; 02251B64 200090e5
	add      r0, r0, #0x400           ; 02251B68 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 02251B6C fa03d0e1
	bl       ItemGetRecord            ; 02251B70 5b6bf9eb
	ldrsh    r0, [r0, #4]             ; 02251B74 f400d0e1
	bl       MsgGetStringBank7        ; 02251B78 3dd2faeb
	mov      r1, r0                   ; 02251B7C 0010a0e1
	mov      r0, r8                   ; 02251B80 0800a0e1
	bl       MsgNameSlotSet           ; 02251B84 6c4df9eb
	mov      r0, #1                   ; 02251B88 0100a0e3
	ldr      r1, [r5]                 ; 02251B8C 001095e5
.loc_02251B90:
	ldr      r1, [r1, #0x20]          ; 02251B90 201091e5
	add      r1, r1, #0x168           ; 02251B94 5a1f81e2
	bl       MsgNameSlotSet           ; 02251B98 674df9eb
	mov      r0, #0x2f                ; 02251B9C 2f00a0e3
	bl       Sub_02252A04             ; 02251BA0 970300eb
	ldr      r1, [r5]                 ; 02251BA4 001095e5
	mov      r2, #0x78                ; 02251BA8 7820a0e3
	ldr      r1, [r1, #0x20]          ; 02251BAC 201091e5
	bl       MsgExpandEscapes         ; 02251BB0 624bf9eb
	ldr      r0, [r5]                 ; 02251BB4 000095e5
	ldr      r0, [r0, #0x20]          ; 02251BB8 200090e5
	bl       Sub_02252AC0             ; 02251BBC bf0300eb
	ldr      r0, [r4, #0x1c]          ; 02251BC0 1c0094e5
	add      sp, sp, #0x7c            ; 02251BC4 7cd08de2
	add      r0, r0, #1               ; 02251BC8 010080e2
	str      r0, [r4, #0x1c]          ; 02251BCC 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251BD0 f08fbde8
.loc_02251BD4:
	bl       Sub_02252B30             ; 02251BD4 d50300eb
	cmp      r0, #0                   ; 02251BD8 000050e3
	addle    sp, sp, #0x7c            ; 02251BDC 7cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251BE0 f08fbdd8
	mov      r0, r8                   ; 02251BE4 0800a0e1
	str      sb, [r4, #0x1c]          ; 02251BE8 1c9084e5
	bl       Thunk_0224CAB8           ; 02251BEC b1ebffeb
	add      sp, sp, #0x7c            ; 02251BF0 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251BF4 f08fbde8
.loc_02251BF8:
	ldr      r0, [r6]                 ; 02251BF8 000096e5
	mov      r2, r8                   ; 02251BFC 0820a0e1
	ldr      r1, [r0, #0x20]          ; 02251C00 201090e5
	add      r0, r1, #0x400           ; 02251C04 010b81e2
	ldrsh    r0, [r0, #0x38]          ; 02251C08 f803d0e1
	add      r1, r1, #0x168           ; 02251C0C 5a1f81e2
	bl       Sub_02093534             ; 02251C10 4706f9eb
	mov      r0, #0x30                ; 02251C14 3000a0e3
	bl       Sub_02252A04             ; 02251C18 790300eb
	ldr      r2, [r6]                 ; 02251C1C 002096e5
	mov      r1, r0                   ; 02251C20 0010a0e1
	ldr      r0, [r2, #0x20]          ; 02251C24 200092e5
	bl       Sprintf                  ; 02251C28 df32f7eb
	ldr      r0, [r6]                 ; 02251C2C 000096e5
	ldr      r0, [r0, #0x20]          ; 02251C30 200090e5
	bl       Sub_02252AC0             ; 02251C34 a10300eb
	add      r0, r5, #0xc             ; 02251C38 0c0085e2
	add      sp, sp, #0x7c            ; 02251C3C 7cd08de2
	str      r0, [r4, #0x1c]          ; 02251C40 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251C44 f08fbde8
.loc_02251C48:
	bl       Sub_02252B30             ; 02251C48 b80300eb
	cmp      r0, #0                   ; 02251C4C 000050e3
	addle    sp, sp, #0x7c            ; 02251C50 7cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251C54 f08fbdd8
	mov      r0, r8                   ; 02251C58 0800a0e1
	str      sb, [r4, #0x1c]          ; 02251C5C 1c9084e5
	bl       Thunk_0224CAB8           ; 02251C60 94ebffeb
	bl       Sub_0224E918             ; 02251C64 2bf3ffeb
	add      sp, sp, #0x7c            ; 02251C68 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251C6C f08fbde8
.loc_02251C70:
	mov      r0, #1                   ; 02251C70 0100a0e3
	bl       Sub_0224DBE4             ; 02251C74 daefffeb
	mov      r0, #9                   ; 02251C78 0900a0e3
	bl       Sub_02252A04             ; 02251C7C 600300eb
	ldr      r2, [r6]                 ; 02251C80 002096e5
	mov      r1, r0                   ; 02251C84 0010a0e1
	ldr      r0, [r2, #0x20]          ; 02251C88 200092e5
	bl       Sprintf                  ; 02251C8C c632f7eb
	mov      r0, #0xa                 ; 02251C90 0a00a0e3
	bl       Sub_02252A04             ; 02251C94 5a0300eb
	mov      r1, r0                   ; 02251C98 0010a0e1
	ldr      r0, [r6]                 ; 02251C9C 000096e5
	ldr      r0, [r0, #0x20]          ; 02251CA0 200090e5
	add      r0, r0, #0xf0            ; 02251CA4 f00080e2
	bl       Sprintf                  ; 02251CA8 bf32f7eb
	mov      r0, #0xb                 ; 02251CAC 0b00a0e3
	bl       Sub_02252A04             ; 02251CB0 530300eb
	mov      r1, r0                   ; 02251CB4 0010a0e1
	ldr      r0, [r6]                 ; 02251CB8 000096e5
	ldr      r0, [r0, #0x20]          ; 02251CBC 200090e5
	add      r0, r0, #0x12c           ; 02251CC0 4b0f80e2
	bl       Sprintf                  ; 02251CC4 b832f7eb
	ldr      r0, [r6]                 ; 02251CC8 000096e5
	mov      r3, #1                   ; 02251CCC 0130a0e3
	ldr      r0, [r0, #0x20]          ; 02251CD0 200090e5
	add      r1, r0, #0xf0            ; 02251CD4 f01080e2
	add      r2, r0, #0x12c           ; 02251CD8 4b2f80e2
	bl       Sub_02252A18             ; 02251CDC 4d0300eb
	bl       Sub_0224E938             ; 02251CE0 14f3ffeb
	ldr      r0, [r4, #0x1c]          ; 02251CE4 1c0094e5
	add      sp, sp, #0x7c            ; 02251CE8 7cd08de2
	add      r0, r0, #1               ; 02251CEC 010080e2
	str      r0, [r4, #0x1c]          ; 02251CF0 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251CF4 f08fbde8
.loc_02251CF8:
	bl       Sub_02252A90             ; 02251CF8 640300eb
	cmp      r0, #0                   ; 02251CFC 000050e3
	bne      .loc_02251D68            ; 02251D00 1800001a
	bl       FarmGetCount             ; 02251D04 c472f9eb
	cmp      r0, #4                   ; 02251D08 040050e3
	blt      .loc_02251D24            ; 02251D0C 040000ba
	add      r0, r5, #0x6c            ; 02251D10 6c0085e2
	str      r0, [r4, #0x1c]          ; 02251D14 1c0084e5
	bl       Sub_0224E938             ; 02251D18 06f3ffeb
	add      sp, sp, #0x7c            ; 02251D1C 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251D20 f08fbde8
.loc_02251D24:
	bl       BitsGet                  ; 02251D24 bf6ef9eb
	ldr      r1, [pc, #0x94c]         ; 02251D28 4c199fe5
	cmp      r0, r1                   ; 02251D2C 010050e1
	bge      .loc_02251D48            ; 02251D30 040000aa
	mov      r0, #0x26c               ; 02251D34 9b0fa0e3
	str      r0, [r4, #0x1c]          ; 02251D38 1c0084e5
	bl       Sub_0224E938             ; 02251D3C fdf2ffeb
	add      sp, sp, #0x7c            ; 02251D40 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251D44 f08fbde8
.loc_02251D48:
	rsb      r0, r1, #0               ; 02251D48 000061e2
	bl       BitsAdd                  ; 02251D4C ba6ef9eb
	bl       Sub_0224E56C             ; 02251D50 05f2ffeb
	ldr      r0, [r4, #0x1c]          ; 02251D54 1c0094e5
	add      sp, sp, #0x7c            ; 02251D58 7cd08de2
	add      r0, r0, #1               ; 02251D5C 010080e2
	str      r0, [r4, #0x1c]          ; 02251D60 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251D64 f08fbde8
.loc_02251D68:
	cmp      r0, #1                   ; 02251D68 010050e3
	addne    sp, sp, #0x7c            ; 02251D6C 7cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251D70 f08fbd18
	mov      r0, r8                   ; 02251D74 0800a0e1
	bl       Sub_0224DBE4             ; 02251D78 99efffeb
	add      sp, sp, #0x7c            ; 02251D7C 7cd08de2
	str      r7, [r4, #0x1c]          ; 02251D80 1c7084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251D84 f08fbde8
.loc_02251D88:
	mov      r0, #0xc                 ; 02251D88 0c00a0e3
	bl       Sub_02252A04             ; 02251D8C 1c0300eb
	ldr      r2, [r6]                 ; 02251D90 002096e5
	mov      r1, r0                   ; 02251D94 0010a0e1
	ldr      r0, [r2, #0x20]          ; 02251D98 200092e5
	bl       Sprintf                  ; 02251D9C 8232f7eb
	ldr      r0, [r6]                 ; 02251DA0 000096e5
	ldr      r0, [r0, #0x20]          ; 02251DA4 200090e5
	bl       Sub_02252AC0             ; 02251DA8 440300eb
	ldr      r0, [r4, #0x1c]          ; 02251DAC 1c0094e5
	add      sp, sp, #0x7c            ; 02251DB0 7cd08de2
	add      r0, r0, #1               ; 02251DB4 010080e2
	str      r0, [r4, #0x1c]          ; 02251DB8 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251DBC f08fbde8
.loc_02251DC0:
	bl       Sub_02252B30             ; 02251DC0 5a0300eb
	cmp      r0, #0                   ; 02251DC4 000050e3
	ldrge    r0, [r4, #0x1c]          ; 02251DC8 1c0094a5
	add      sp, sp, #0x7c            ; 02251DCC 7cd08de2
	addge    r0, r0, #1               ; 02251DD0 010080a2
	strge    r0, [r4, #0x1c]          ; 02251DD4 1c0084a5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251DD8 f08fbde8
.loc_02251DDC:
	bl       FarmGetCount             ; 02251DDC 8e72f9eb
	ldr      r1, [r6]                 ; 02251DE0 001096e5
	ldr      sb, [pc, #0x894]         ; 02251DE4 94989fe5
	ldr      r2, [r1, #0x20]          ; 02251DE8 202091e5
	mov      r1, r8                   ; 02251DEC 0810a0e1
	add      r2, r2, #0x400           ; 02251DF0 012b82e2
	strh     r0, [r2, #0x44]          ; 02251DF4 b404c2e1
	mov      r0, sb                   ; 02251DF8 0900a0e1
	mov      r2, #0x70                ; 02251DFC 7020a0e3
	bl       MiCpuFill8               ; 02251E00 60d8f6eb
	str      r8, [sb]                 ; 02251E04 008089e5
	mov      r0, #1                   ; 02251E08 0100a0e3
	stmib    sb, {r0, r7}             ; 02251E0C 810089e9
	str      sl, [sb, #0xc]           ; 02251E10 0ca089e5
	mov      r0, #0xd                 ; 02251E14 0d00a0e3
	str      r0, [sb, #0x10]          ; 02251E18 100089e5
	mov      r5, #7                   ; 02251E1C 0750a0e3
	str      r5, [sb, #0x14]          ; 02251E20 145089e5
	ldr      r2, [r6]                 ; 02251E24 002096e5
	ldr      r1, [pc, #0x854]         ; 02251E28 54189fe5
	ldr      r0, [r2, #0x20]          ; 02251E2C 200092e5
	add      r0, r0, #0x1e8           ; 02251E30 7a0f80e2
	str      r0, [sb, #0x6c]          ; 02251E34 6c0089e5
	ldr      r0, [r2, #0x20]          ; 02251E38 200092e5
	add      r0, r0, #0x400           ; 02251E3C 010b80e2
	ldrsh    r0, [r0, #0x44]          ; 02251E40 f404d0e1
	add      r0, r0, #0x6e            ; 02251E44 6e0080e2
	add      r0, r0, #0x1000          ; 02251E48 010a80e2
	bl       Sub_020CB5C0             ; 02251E4C dbe5f9eb
	ldr      r0, [r6]                 ; 02251E50 000096e5
	ldr      r1, [pc, #0x82c]         ; 02251E54 2c189fe5
	ldr      r0, [r0, #0x20]          ; 02251E58 200090e5
	add      r0, r0, #0x400           ; 02251E5C 010b80e2
	ldrsh    r0, [r0, #0x44]          ; 02251E60 f404d0e1
	add      r0, r0, #0x6e            ; 02251E64 6e0080e2
	add      r0, r0, #0x1000          ; 02251E68 010a80e2
	bl       Sub_020CB5C0             ; 02251E6C d3e5f9eb
	sub      r7, sp, #0x10            ; 02251E70 10704de2
	mov      r6, r7                   ; 02251E74 0760a0e1
.loc_02251E78:
	ldm      sb!, {r0, r1, r2, r3}    ; 02251E78 0f00b9e8
	stm      r6!, {r0, r1, r2, r3}    ; 02251E7C 0f00a6e8
	subs     r5, r5, #1               ; 02251E80 015055e2
	bne      .loc_02251E78            ; 02251E84 fbffff1a
	ldm      r7, {r0, r1, r2, r3}     ; 02251E88 0f0097e8
	bl       Sub_020B6F9C             ; 02251E8C 4294f9eb
	bl       Sub_020B6F64             ; 02251E90 3394f9eb
	ldr      r0, [r4, #0x1c]          ; 02251E94 1c0094e5
	add      sp, sp, #0x7c            ; 02251E98 7cd08de2
	add      r0, r0, #1               ; 02251E9C 010080e2
	str      r0, [r4, #0x1c]          ; 02251EA0 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251EA4 f08fbde8
.loc_02251EA8:
	bl       Sub_020B7084             ; 02251EA8 7594f9eb
	cmp      r0, #1                   ; 02251EAC 010050e3
	addne    sp, sp, #0x7c            ; 02251EB0 7cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251EB4 f08fbd18
	ldr      r1, [r4, #0x1c]          ; 02251EB8 1c1094e5
	mov      r0, #0x31                ; 02251EBC 3100a0e3
	add      r1, r1, #1               ; 02251EC0 011081e2
	str      r1, [r4, #0x1c]          ; 02251EC4 1c1084e5
	bl       Sub_02252A04             ; 02251EC8 cd0200eb
	bl       Sub_02252C90             ; 02251ECC 6f0300eb
	bl       FarmCreate               ; 02251ED0 5972f9eb
	ldr      r0, [r6]                 ; 02251ED4 000096e5
	ldr      r1, [r0, #0x20]          ; 02251ED8 201090e5
	add      r0, r1, #0x400           ; 02251EDC 010b81e2
	ldrsh    r0, [r0, #0x44]          ; 02251EE0 f404d0e1
	add      r1, r1, #0x1e8           ; 02251EE4 7a1f81e2
	bl       Sub_020AE85C             ; 02251EE8 5b72f9eb
	add      sp, sp, #0x7c            ; 02251EEC 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251EF0 f08fbde8
.loc_02251EF4:
	mov      r1, r8                   ; 02251EF4 0810a0e1
	add      r0, r5, #2               ; 02251EF8 020085e2
	bl       Sub_0208F134             ; 02251EFC 8cf4f8eb
	ldr      r0, [r6]                 ; 02251F00 000096e5
	mov      r1, r8                   ; 02251F04 0810a0e1
	ldr      r0, [r0, #0x20]          ; 02251F08 200090e5
	add      r0, r0, #0x400           ; 02251F0C 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 02251F10 fa03d0e1
	bl       Sub_020920CC             ; 02251F14 6c00f9eb
	ldr      r0, [r6]                 ; 02251F18 000096e5
	; ptr 0x02261208
	ldr      r1, [pc, #0x768]         ; 02251F1C 68179fe5
	ldr      r0, [r0, #0x20]          ; 02251F20 200090e5
	mov      r2, r8                   ; 02251F24 0820a0e1
	add      r0, r0, #0x400           ; 02251F28 010b80e2
	ldrsh    r3, [r0, #0x44]          ; 02251F2C f434d0e1
	mov      r0, #9                   ; 02251F30 0900a0e3
	bl       Sub_0224C194             ; 02251F34 96e8ffeb
	ldr      r0, [r4, #0x1c]          ; 02251F38 1c0094e5
	add      sp, sp, #0x7c            ; 02251F3C 7cd08de2
	add      r0, r0, #1               ; 02251F40 010080e2
	str      r0, [r4, #0x1c]          ; 02251F44 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251F48 f08fbde8
.loc_02251F4C:
	bl       Sub_0224E938             ; 02251F4C 79f2ffeb
	bl       Thunk_0224CAAC           ; 02251F50 d5eaffeb
	sub      r1, r5, #0x204           ; 02251F54 811f45e2
	cmp      r0, r1                   ; 02251F58 010050e1
	subne    r1, r8, #2               ; 02251F5C 02104812
	cmpne    r0, r1                   ; 02251F60 01005011
	rsbne    r1, r5, #0x200           ; 02251F64 021c6512
	cmpne    r0, r1                   ; 02251F68 01005011
	beq      .loc_02252050            ; 02251F6C 3700000a
	ldr      r1, [r6]                 ; 02251F70 001096e5
	add      r0, r8, #1               ; 02251F74 010088e2
	ldr      r2, [r1, #0x20]          ; 02251F78 202091e5
	lsl      r1, r0, #0x10            ; 02251F7C 0018a0e1
	add      r0, r2, #0x400           ; 02251F80 010b82e2
	ldrsh    r2, [r0, #0x3e]          ; 02251F84 fe23d0e1
	lsr      sb, r1, #0x10            ; 02251F88 2198a0e1
	add      r1, r2, #1               ; 02251F8C 011082e2
	strh     r1, [r0, #0x3e]          ; 02251F90 be13c0e1
	bl       Thunk_0224CAE8           ; 02251F94 d3eaffeb
	ldr      r1, [r6]                 ; 02251F98 001096e5
	ldr      r1, [r1, #0x20]          ; 02251F9C 201091e5
	add      r1, r1, #0x400           ; 02251FA0 011b81e2
	strh     r0, [r1, #0x3a]          ; 02251FA4 ba03c1e1
	ldr      r1, [r4, #0x1c]          ; 02251FA8 1c1094e5
	mov      r0, #1                   ; 02251FAC 0100a0e3
	add      r1, r1, #1               ; 02251FB0 011081e2
	str      r1, [r4, #0x1c]          ; 02251FB4 1c1084e5
	bl       Thunk_0224CAB8           ; 02251FB8 beeaffeb
	bl       Memcpy_020A50FC          ; 02251FBC 4e4cf9eb
	ldr      r0, [r6]                 ; 02251FC0 000096e5
	ldr      r0, [r0, #0x20]          ; 02251FC4 200090e5
	add      r0, r0, #0x400           ; 02251FC8 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 02251FCC fa03d0e1
	add      r0, r0, #0x67            ; 02251FD0 670080e2
	add      r0, r0, #0xa00           ; 02251FD4 0a0c80e2
	bl       MsgGetStringBank7        ; 02251FD8 25d1faeb
	mov      r1, r0                   ; 02251FDC 0010a0e1
	mov      r0, r8                   ; 02251FE0 0800a0e1
	bl       MsgNameSlotSet           ; 02251FE4 544cf9eb
	mov      r0, #0xf                 ; 02251FE8 0f00a0e3
	bl       Sub_02252A04             ; 02251FEC 840200eb
	ldr      r1, [r6]                 ; 02251FF0 001096e5
	mov      r2, #0x78                ; 02251FF4 7820a0e3
	ldr      r1, [r1, #0x20]          ; 02251FF8 201091e5
	bl       MsgExpandEscapes         ; 02251FFC 4f4af9eb
	mov      r0, #0x10                ; 02252000 1000a0e3
	bl       Sub_02252A04             ; 02252004 7e0200eb
	mov      r1, r0                   ; 02252008 0010a0e1
	ldr      r0, [r6]                 ; 0225200C 000096e5
	ldr      r0, [r0, #0x20]          ; 02252010 200090e5
	add      r0, r0, #0xf0            ; 02252014 f00080e2
	bl       Sprintf                  ; 02252018 e331f7eb
	mov      r0, #0x11                ; 0225201C 1100a0e3
	bl       Sub_02252A04             ; 02252020 770200eb
	mov      r1, r0                   ; 02252024 0010a0e1
	ldr      r0, [r6]                 ; 02252028 000096e5
	ldr      r0, [r0, #0x20]          ; 0225202C 200090e5
	add      r0, r0, #0x12c           ; 02252030 4b0f80e2
	bl       Sprintf                  ; 02252034 dc31f7eb
	ldr      r0, [r6]                 ; 02252038 000096e5
	mov      r3, #1                   ; 0225203C 0130a0e3
	ldr      r0, [r0, #0x20]          ; 02252040 200090e5
	add      r1, r0, #0xf0            ; 02252044 f01080e2
	add      r2, r0, #0x12c           ; 02252048 4b2f80e2
	bl       Sub_02252A18             ; 0225204C 710200eb
.loc_02252050:
	bl       Thunk_0224CADC           ; 02252050 a1eaffeb
	cmp      r0, #1                   ; 02252054 010050e3
	beq      .loc_02252074            ; 02252058 0500000a
	ldr      r0, [r6]                 ; 0225205C 000096e5
	ldr      r0, [r0, #0x20]          ; 02252060 200090e5
	add      r0, r0, #0x400           ; 02252064 010b80e2
	ldrsh    r0, [r0, #0x3c]          ; 02252068 fc03d0e1
	cmp      r0, #0                   ; 0225206C 000050e3
	beq      .loc_0225208C            ; 02252070 0500000a
.loc_02252074:
	ldr      r0, [r6]                 ; 02252074 000096e5
	ldr      r0, [r0, #0x20]          ; 02252078 200090e5
	add      r0, r0, #0x400           ; 0225207C 010b80e2
	ldrsh    r1, [r0, #0x3e]          ; 02252080 fe13d0e1
	add      r1, r1, #1               ; 02252084 011081e2
	strh     r1, [r0, #0x3e]          ; 02252088 be13c0e1
.loc_0225208C:
	cmp      sl, #0                   ; 0225208C 00005ae3
	beq      .loc_022520A0            ; 02252090 0200000a
	cmp      sb, #0                   ; 02252094 000059e3
	addeq    sp, sp, #0x7c            ; 02252098 7cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225209C f08fbd08
.loc_022520A0:
	ldr      r0, [r6]                 ; 022520A0 000096e5
	ldr      r0, [r0, #0x20]          ; 022520A4 200090e5
	add      r0, r0, #0x400           ; 022520A8 010b80e2
	ldrsh    r1, [r0, #0x3e]          ; 022520AC fe13d0e1
	cmp      r1, #0                   ; 022520B0 000051e3
	addeq    sp, sp, #0x7c            ; 022520B4 7cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022520B8 f08fbd08
	strh     r7, [r0, #0x3e]          ; 022520BC be73c0e1
	bl       Thunk_0224CAE8           ; 022520C0 88eaffeb
	ldr      r2, [r6]                 ; 022520C4 002096e5
	mov      r1, r7                   ; 022520C8 0710a0e1
	ldr      r2, [r2, #0x20]          ; 022520CC 202092e5
	add      r2, r2, #0x400           ; 022520D0 012b82e2
	strh     r0, [r2, #0x3a]          ; 022520D4 ba03c2e1
	ldr      r0, [r6]                 ; 022520D8 000096e5
	ldr      r0, [r0, #0x20]          ; 022520DC 200090e5
	add      r0, r0, #0x400           ; 022520E0 010b80e2
	strh     r7, [r0, #0x3c]          ; 022520E4 bc73c0e1
	ldr      r0, [r6]                 ; 022520E8 000096e5
	ldr      r0, [r0, #0x20]          ; 022520EC 200090e5
	add      r0, r0, #0x400           ; 022520F0 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 022520F4 fa03d0e1
	bl       Sub_020920CC             ; 022520F8 f3fff8eb
	add      sp, sp, #0x7c            ; 022520FC 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02252100 f08fbde8
.loc_02252104:
	bl       Sub_02252A90             ; 02252104 610200eb
	cmp      r0, #0                   ; 02252108 000050e3
	bne      .loc_02252164            ; 0225210C 1400001a
	ldr      r0, [r4, #0x1c]          ; 02252110 1c0094e5
	add      r0, r0, #1               ; 02252114 010080e2
	str      r0, [r4, #0x1c]          ; 02252118 1c0084e5
	ldr      r0, [r6]                 ; 0225211C 000096e5
	ldr      r0, [r0, #0x20]          ; 02252120 200090e5
	add      r0, r0, #0x400           ; 02252124 010b80e2
	ldrsh    r1, [r0, #0x3a]          ; 02252128 fa13d0e1
	ldrsh    r0, [r0, #0x44]          ; 0225212C f404d0e1
	lsl      r1, r1, #0x18            ; 02252130 011ca0e1
	asr      r1, r1, #0x18            ; 02252134 411ca0e1
	bl       ScriptSub_020AEB48       ; 02252138 8272f9eb
	ldr      r0, [r6]                 ; 0225213C 000096e5
	mov      r1, r8                   ; 02252140 0810a0e1
	ldr      r0, [r0, #0x20]          ; 02252144 200090e5
	mov      r3, #1                   ; 02252148 0130a0e3
	add      r2, r0, #0x400           ; 0225214C 012b80e2
	ldrsh    r0, [r2, #0x44]          ; 02252150 f404d2e1
	ldrsh    r2, [r2, #0x3a]          ; 02252154 fa23d2e1
	bl       Sub_020CBC88             ; 02252158 cae6f9eb
	add      sp, sp, #0x7c            ; 0225215C 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02252160 f08fbde8
.loc_02252164:
	cmp      r0, #1                   ; 02252164 010050e3
	addne    sp, sp, #0x7c            ; 02252168 7cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225216C f08fbd18
	mov      r0, r8                   ; 02252170 0800a0e1
	bl       Thunk_0224CAB8           ; 02252174 4feaffeb
	add      r0, r5, #0x5e            ; 02252178 5e0085e2
	add      sp, sp, #0x7c            ; 0225217C 7cd08de2
	str      r0, [r4, #0x1c]          ; 02252180 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02252184 f08fbde8
.loc_02252188:
	bl       Thunk_0224CAA0           ; 02252188 44eaffeb
	bl       Memcpy_020A50FC          ; 0225218C da4bf9eb
	ldr      r0, [r6]                 ; 02252190 000096e5
	ldr      r0, [r0, #0x20]          ; 02252194 200090e5
	add      r0, r0, #0x400           ; 02252198 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 0225219C fa03d0e1
	add      r0, r0, #0x67            ; 022521A0 670080e2
	add      r0, r0, #0xa00           ; 022521A4 0a0c80e2
	bl       MsgGetStringBank7        ; 022521A8 b1d0faeb
	mov      r1, r0                   ; 022521AC 0010a0e1
	mov      r0, r8                   ; 022521B0 0800a0e1
	bl       MsgNameSlotSet           ; 022521B4 e04bf9eb
	mov      r0, #0x12                ; 022521B8 1200a0e3
	bl       Sub_02252A04             ; 022521BC 100200eb
	ldr      r1, [r6]                 ; 022521C0 001096e5
	mov      r2, #0x78                ; 022521C4 7820a0e3
	ldr      r1, [r1, #0x20]          ; 022521C8 201091e5
	bl       MsgExpandEscapes         ; 022521CC db49f9eb
	ldr      r0, [r6]                 ; 022521D0 000096e5
	ldr      r0, [r0, #0x20]          ; 022521D4 200090e5
	bl       Sub_02252AC0             ; 022521D8 380200eb
	ldr      r0, [r4, #0x1c]          ; 022521DC 1c0094e5
	add      sp, sp, #0x7c            ; 022521E0 7cd08de2
	add      r0, r0, #1               ; 022521E4 010080e2
	str      r0, [r4, #0x1c]          ; 022521E8 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022521EC f08fbde8
.loc_022521F0:
	bl       Sub_02252B30             ; 022521F0 4e0200eb
	cmp      r0, #0                   ; 022521F4 000050e3
	addle    sp, sp, #0x7c            ; 022521F8 7cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022521FC f08fbdd8
	mov      r0, r5                   ; 02252200 0500a0e1
	mov      r1, r8                   ; 02252204 0810a0e1
	bl       Sub_020920CC             ; 02252208 affff8eb
	ldr      r0, [r6]                 ; 0225220C 000096e5
	; ptr 0x02261208
	ldr      r1, [pc, #0x474]         ; 02252210 74149fe5
	ldr      r2, [r0, #0x20]          ; 02252214 202090e5
	mov      r0, r5                   ; 02252218 0500a0e1
	add      r2, r2, #0x400           ; 0225221C 012b82e2
	ldrsh    r3, [r2, #0x44]          ; 02252220 f434d2e1
	mov      r2, r8                   ; 02252224 0820a0e1
	bl       Sub_0224C530             ; 02252228 c0e8ffeb
	ldr      r1, [r4, #0x1c]          ; 0225222C 1c1094e5
	mov      r0, #0x32                ; 02252230 3200a0e3
	add      r1, r1, #1               ; 02252234 011081e2
	str      r1, [r4, #0x1c]          ; 02252238 1c1084e5
	bl       Sub_02252A04             ; 0225223C f00100eb
	bl       Sub_02252C90             ; 02252240 920200eb
	add      sp, sp, #0x7c            ; 02252244 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02252248 f08fbde8
.loc_0225224C:
	bl       Thunk_0224CAAC           ; 0225224C 16eaffeb
	sub      r1, r5, #0x204           ; 02252250 811f45e2
	cmp      r0, r1                   ; 02252254 010050e1
	subne    r1, r8, #2               ; 02252258 02104812
	cmpne    r0, r1                   ; 0225225C 01005011
	rsbne    r1, r5, #0x200           ; 02252260 021c6512
	cmpne    r0, r1                   ; 02252264 01005011
	beq      .loc_0225234C            ; 02252268 3700000a
	bl       Thunk_0224CAE8           ; 0225226C 1deaffeb
	ldr      r2, [r6]                 ; 02252270 002096e5
	add      r1, r8, #1               ; 02252274 011088e2
	ldr      r3, [r2, #0x20]          ; 02252278 203092e5
	lsl      r2, r1, #0x10            ; 0225227C 0128a0e1
	add      r1, r3, #0x400           ; 02252280 011b83e2
	strh     r0, [r1, #0x3a]          ; 02252284 ba03c1e1
	ldr      r0, [r4, #0x1c]          ; 02252288 1c0094e5
	lsr      sb, r2, #0x10            ; 0225228C 2298a0e1
	add      r0, r0, #1               ; 02252290 010080e2
	str      r0, [r4, #0x1c]          ; 02252294 1c0084e5
	ldr      r1, [r6]                 ; 02252298 001096e5
	mov      r0, #1                   ; 0225229C 0100a0e3
	ldr      r1, [r1, #0x20]          ; 022522A0 201091e5
	add      r1, r1, #0x400           ; 022522A4 011b81e2
	ldrsh    r2, [r1, #0x3e]          ; 022522A8 fe23d1e1
	add      r2, r2, #1               ; 022522AC 012082e2
	strh     r2, [r1, #0x3e]          ; 022522B0 be23c1e1
	bl       Thunk_0224CAB8           ; 022522B4 ffe9ffeb
	bl       Memcpy_020A50FC          ; 022522B8 8f4bf9eb
	ldr      r0, [r6]                 ; 022522BC 000096e5
	ldr      r0, [r0, #0x20]          ; 022522C0 200090e5
	add      r0, r0, #0x400           ; 022522C4 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 022522C8 fa03d0e1
	add      r0, r0, #0x5e            ; 022522CC 5e0080e2
	add      r0, r0, #0xa00           ; 022522D0 0a0c80e2
	bl       MsgGetStringBank7        ; 022522D4 66d0faeb
	mov      r1, r0                   ; 022522D8 0010a0e1
	mov      r0, r8                   ; 022522DC 0800a0e1
	bl       MsgNameSlotSet           ; 022522E0 954bf9eb
	mov      r0, #0x13                ; 022522E4 1300a0e3
	bl       Sub_02252A04             ; 022522E8 c50100eb
	ldr      r1, [r6]                 ; 022522EC 001096e5
	mov      r2, #0x78                ; 022522F0 7820a0e3
	ldr      r1, [r1, #0x20]          ; 022522F4 201091e5
	bl       MsgExpandEscapes         ; 022522F8 9049f9eb
	mov      r0, #0x10                ; 022522FC 1000a0e3
	bl       Sub_02252A04             ; 02252300 bf0100eb
	mov      r1, r0                   ; 02252304 0010a0e1
	ldr      r0, [r6]                 ; 02252308 000096e5
	ldr      r0, [r0, #0x20]          ; 0225230C 200090e5
	add      r0, r0, #0xf0            ; 02252310 f00080e2
	bl       Sprintf                  ; 02252314 2431f7eb
	mov      r0, #0x11                ; 02252318 1100a0e3
	bl       Sub_02252A04             ; 0225231C b80100eb
	mov      r1, r0                   ; 02252320 0010a0e1
	ldr      r0, [r6]                 ; 02252324 000096e5
	ldr      r0, [r0, #0x20]          ; 02252328 200090e5
	add      r0, r0, #0x12c           ; 0225232C 4b0f80e2
	bl       Sprintf                  ; 02252330 1d31f7eb
	ldr      r0, [r6]                 ; 02252334 000096e5
	mov      r3, #1                   ; 02252338 0130a0e3
	ldr      r0, [r0, #0x20]          ; 0225233C 200090e5
	add      r1, r0, #0xf0            ; 02252340 f01080e2
	add      r2, r0, #0x12c           ; 02252344 4b2f80e2
	bl       Sub_02252A18             ; 02252348 b20100eb
.loc_0225234C:
	bl       Thunk_0224CADC           ; 0225234C e2e9ffeb
	cmp      r0, #1                   ; 02252350 010050e3
	beq      .loc_02252370            ; 02252354 0500000a
	ldr      r0, [r6]                 ; 02252358 000096e5
	ldr      r0, [r0, #0x20]          ; 0225235C 200090e5
	add      r0, r0, #0x400           ; 02252360 010b80e2
	ldrsh    r0, [r0, #0x3c]          ; 02252364 fc03d0e1
	cmp      r0, #0                   ; 02252368 000050e3
	beq      .loc_02252388            ; 0225236C 0500000a
.loc_02252370:
	ldr      r0, [r6]                 ; 02252370 000096e5
	ldr      r0, [r0, #0x20]          ; 02252374 200090e5
	add      r0, r0, #0x400           ; 02252378 010b80e2
	ldrsh    r1, [r0, #0x3e]          ; 0225237C fe13d0e1
	add      r1, r1, #1               ; 02252380 011081e2
	strh     r1, [r0, #0x3e]          ; 02252384 be13c0e1
.loc_02252388:
	cmp      sl, #0                   ; 02252388 00005ae3
	beq      .loc_0225239C            ; 0225238C 0200000a
	cmp      sb, #0                   ; 02252390 000059e3
	addeq    sp, sp, #0x7c            ; 02252394 7cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02252398 f08fbd08
.loc_0225239C:
	ldr      r0, [r6]                 ; 0225239C 000096e5
	ldr      r0, [r0, #0x20]          ; 022523A0 200090e5
	add      r0, r0, #0x400           ; 022523A4 010b80e2
	ldrsh    r1, [r0, #0x3e]          ; 022523A8 fe13d0e1
	cmp      r1, #0                   ; 022523AC 000051e3
	addeq    sp, sp, #0x7c            ; 022523B0 7cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022523B4 f08fbd08
	strh     fp, [r0, #0x3e]          ; 022523B8 beb3c0e1
	bl       Thunk_0224CAE8           ; 022523BC c9e9ffeb
	ldr      r2, [r6]                 ; 022523C0 002096e5
	mov      r1, fp                   ; 022523C4 0b10a0e1
	ldr      r2, [r2, #0x20]          ; 022523C8 202092e5
	add      r2, r2, #0x400           ; 022523CC 012b82e2
	strh     r0, [r2, #0x3a]          ; 022523D0 ba03c2e1
	ldr      r0, [r6]                 ; 022523D4 000096e5
	ldr      r0, [r0, #0x20]          ; 022523D8 200090e5
	add      r0, r0, #0x400           ; 022523DC 010b80e2
	strh     fp, [r0, #0x3c]          ; 022523E0 bcb3c0e1
	ldr      r0, [r6]                 ; 022523E4 000096e5
	ldr      r0, [r0, #0x20]          ; 022523E8 200090e5
	add      r0, r0, #0x400           ; 022523EC 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 022523F0 fa03d0e1
	add      r0, r0, #9               ; 022523F4 090080e2
	lsl      r0, r0, #0x10            ; 022523F8 0008a0e1
	asr      r0, r0, #0x10            ; 022523FC 4008a0e1
	bl       Sub_020920CC             ; 02252400 31fff8eb
	add      sp, sp, #0x7c            ; 02252404 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02252408 f08fbde8
.loc_0225240C:
	bl       Sub_02252A90             ; 0225240C 9f0100eb
	cmp      r0, #0                   ; 02252410 000050e3
	bne      .loc_0225246C            ; 02252414 1400001a
	ldr      r0, [r6]                 ; 02252418 000096e5
	ldr      r0, [r0, #0x20]          ; 0225241C 200090e5
	add      r0, r0, #0x400           ; 02252420 010b80e2
	ldrsh    r1, [r0, #0x3a]          ; 02252424 fa13d0e1
	ldrsh    r0, [r0, #0x44]          ; 02252428 f404d0e1
	lsl      r1, r1, #0x18            ; 0225242C 011ca0e1
	asr      r1, r1, #0x18            ; 02252430 411ca0e1
	bl       ScriptSub_020AEBBC       ; 02252434 e071f9eb
	ldr      r0, [r6]                 ; 02252438 000096e5
	mov      r1, #1                   ; 0225243C 0110a0e3
	ldr      r0, [r0, #0x20]          ; 02252440 200090e5
	mov      r3, r1                   ; 02252444 0130a0e1
	add      r2, r0, #0x400           ; 02252448 012b80e2
	ldrsh    r0, [r2, #0x44]          ; 0225244C f404d2e1
	ldrsh    r2, [r2, #0x3a]          ; 02252450 fa23d2e1
	bl       Sub_020CBC88             ; 02252454 0be6f9eb
	ldr      r0, [r4, #0x1c]          ; 02252458 1c0094e5
	add      sp, sp, #0x7c            ; 0225245C 7cd08de2
	add      r0, r0, #1               ; 02252460 010080e2
	str      r0, [r4, #0x1c]          ; 02252464 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02252468 f08fbde8
.loc_0225246C:
	cmp      r0, #1                   ; 0225246C 010050e3
	addne    sp, sp, #0x7c            ; 02252470 7cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02252474 f08fbd18
	mov      r0, r8                   ; 02252478 0800a0e1
	bl       Thunk_0224CAB8           ; 0225247C 8de9ffeb
	add      r0, r5, #0x62            ; 02252480 620085e2
	add      sp, sp, #0x7c            ; 02252484 7cd08de2
	str      r0, [r4, #0x1c]          ; 02252488 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225248C f08fbde8
.loc_02252490:
	bl       Thunk_0224CAA0           ; 02252490 82e9ffeb
	bl       Memcpy_020A50FC          ; 02252494 184bf9eb
	ldr      r0, [r6]                 ; 02252498 000096e5
	ldr      r0, [r0, #0x20]          ; 0225249C 200090e5
	add      r0, r0, #0x400           ; 022524A0 010b80e2
	ldrsh    r0, [r0, #0x3a]          ; 022524A4 fa03d0e1
	add      r0, r0, #0x5e            ; 022524A8 5e0080e2
	add      r0, r0, #0xa00           ; 022524AC 0a0c80e2
	bl       MsgGetStringBank7        ; 022524B0 efcffaeb
	mov      r1, r0                   ; 022524B4 0010a0e1
	mov      r0, r8                   ; 022524B8 0800a0e1
	bl       MsgNameSlotSet           ; 022524BC 1e4bf9eb
	mov      r0, #0x12                ; 022524C0 1200a0e3
	bl       Sub_02252A04             ; 022524C4 4e0100eb
	ldr      r1, [r6]                 ; 022524C8 001096e5
	mov      r2, #0x78                ; 022524CC 7820a0e3
	ldr      r1, [r1, #0x20]          ; 022524D0 201091e5
	bl       MsgExpandEscapes         ; 022524D4 1949f9eb
	ldr      r0, [r6]                 ; 022524D8 000096e5
	ldr      r0, [r0, #0x20]          ; 022524DC 200090e5
	bl       Sub_02252AC0             ; 022524E0 760100eb
	ldr      r0, [r4, #0x1c]          ; 022524E4 1c0094e5
	add      sp, sp, #0x7c            ; 022524E8 7cd08de2
	add      r0, r0, #1               ; 022524EC 010080e2
	str      r0, [r4, #0x1c]          ; 022524F0 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022524F4 f08fbde8
.loc_022524F8:
	bl       Sub_02252B30             ; 022524F8 8c0100eb
	cmp      r0, #0                   ; 022524FC 000050e3
	addle    sp, sp, #0x7c            ; 02252500 7cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02252504 f08fbdd8
	bl       Sub_0208F2F8             ; 02252508 7af3f8eb
	mov      r0, #0x17                ; 0225250C 1700a0e3
	str      r7, [r4, #0x1c]          ; 02252510 1c7084e5
	bl       Sub_02252A04             ; 02252514 3a0100eb
	bl       Sub_02252C90             ; 02252518 dc0100eb
	mov      r0, r8                   ; 0225251C 0800a0e1
	bl       Sub_0224DBE4             ; 02252520 afedffeb
	add      sp, sp, #0x7c            ; 02252524 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02252528 f08fbde8
.loc_0225252C:
	mov      r5, #0xd                 ; 0225252C 0d50a0e3
	mov      r0, r5                   ; 02252530 0500a0e1
	bl       Sub_02252A04             ; 02252534 320100eb
	ldr      r2, [r6]                 ; 02252538 002096e5
	mov      r1, r0                   ; 0225253C 0010a0e1
	ldr      r0, [r2, #0x20]          ; 02252540 200092e5
	bl       Sprintf                  ; 02252544 9830f7eb
	ldr      r0, [r6]                 ; 02252548 000096e5
	ldr      r0, [r0, #0x20]          ; 0225254C 200090e5
	bl       Sub_02252AC0             ; 02252550 5a0100eb
	add      r0, r5, #0x264           ; 02252554 990f85e2
	add      sp, sp, #0x7c            ; 02252558 7cd08de2
	str      r0, [r4, #0x1c]          ; 0225255C 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02252560 f08fbde8
.loc_02252564:
	mov      r0, #0xe                 ; 02252564 0e00a0e3
	bl       Sub_02252A04             ; 02252568 250100eb
	ldr      r2, [r6]                 ; 0225256C 002096e5
	mov      r1, r0                   ; 02252570 0010a0e1
	ldr      r0, [r2, #0x20]          ; 02252574 200092e5
	bl       Sprintf                  ; 02252578 8b30f7eb
	ldr      r0, [r6]                 ; 0225257C 000096e5
	ldr      r0, [r0, #0x20]          ; 02252580 200090e5
	bl       Sub_02252AC0             ; 02252584 4d0100eb
	add      r0, r5, #0x70            ; 02252588 700085e2
	add      sp, sp, #0x7c            ; 0225258C 7cd08de2
	str      r0, [r4, #0x1c]          ; 02252590 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02252594 f08fbde8
.loc_02252598:
	bl       Sub_02252B30             ; 02252598 640100eb
	cmp      r0, #0                   ; 0225259C 000050e3
	addle    sp, sp, #0x7c            ; 022525A0 7cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022525A4 f08fbdd8
	mov      r0, r8                   ; 022525A8 0800a0e1
	str      r7, [r4, #0x1c]          ; 022525AC 1c7084e5
	bl       Sub_0224DBE4             ; 022525B0 8bedffeb
	add      sp, sp, #0x7c            ; 022525B4 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022525B8 f08fbde8
.loc_022525BC:
	mov      r0, #0x14                ; 022525BC 1400a0e3
	bl       Sub_02252A04             ; 022525C0 0f0100eb
	ldr      r2, [r6]                 ; 022525C4 002096e5
	mov      r1, r0                   ; 022525C8 0010a0e1
	ldr      r0, [r2, #0x20]          ; 022525CC 200092e5
	bl       Sprintf                  ; 022525D0 7530f7eb
	mov      r0, #0x15                ; 022525D4 1500a0e3
	bl       Sub_02252A04             ; 022525D8 090100eb
	mov      r1, r0                   ; 022525DC 0010a0e1
	ldr      r0, [r6]                 ; 022525E0 000096e5
	ldr      r0, [r0, #0x20]          ; 022525E4 200090e5
	add      r0, r0, #0xf0            ; 022525E8 f00080e2
	bl       Sprintf                  ; 022525EC 6e30f7eb
	mov      r0, #0x16                ; 022525F0 1600a0e3
	bl       Sub_02252A04             ; 022525F4 020100eb
	mov      r1, r0                   ; 022525F8 0010a0e1
	ldr      r0, [r6]                 ; 022525FC 000096e5
	ldr      r0, [r0, #0x20]          ; 02252600 200090e5
	add      r0, r0, #0x12c           ; 02252604 4b0f80e2
	bl       Sprintf                  ; 02252608 6730f7eb
	ldr      r0, [r6]                 ; 0225260C 000096e5
	mov      r3, #1                   ; 02252610 0130a0e3
	ldr      r0, [r0, #0x20]          ; 02252614 200090e5
	add      r1, r0, #0xf0            ; 02252618 f01080e2
	add      r2, r0, #0x12c           ; 0225261C 4b2f80e2
	bl       Sub_02252A18             ; 02252620 fc0000eb
	ldr      r0, [r4, #0x1c]          ; 02252624 1c0094e5
	add      sp, sp, #0x7c            ; 02252628 7cd08de2
	add      r0, r0, #1               ; 0225262C 010080e2
	str      r0, [r4, #0x1c]          ; 02252630 1c0084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02252634 f08fbde8
.loc_02252638:
	bl       Sub_02252A90             ; 02252638 140100eb
	cmp      r0, #0                   ; 0225263C 000050e3
	moveq    r0, #0xc8                ; 02252640 c800a003
	addeq    sp, sp, #0x7c            ; 02252644 7cd08d02
	streq    r0, [r4, #0x1c]          ; 02252648 1c008405
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225264C f08fbd08
	cmp      r0, #1                   ; 02252650 010050e3
	addne    sp, sp, #0x7c            ; 02252654 7cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02252658 f08fbd18
	mov      r0, r8                   ; 0225265C 0800a0e1
	str      r7, [r4, #0x1c]          ; 02252660 1c7084e5
	bl       Sub_0224DBE4             ; 02252664 5eedffeb
	bl       Sub_0224E918             ; 02252668 aaf0ffeb
.loc_0225266C:
	add      sp, sp, #0x7c            ; 0225266C 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02252670 f08fbde8
	.word    0x02261484          ; 02252674
	.word    0x02261498          ; 02252678
	.word    0x00007530          ; 0225267C
	.word    0x02263DF0          ; 02252680
	.word    0x02263E08          ; 02252684
	.word    0x02263E40          ; 02252688
	.word    0x02261208          ; 0225268C


Strlen_02252690::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02252690, 0x28 bytes, class: strlen
; called from 1 known site(s)
	.arm
	mov      r2, #0                   ; 02252690 0020a0e3
.loc_02252694:
	lsl      r1, r2, #1               ; 02252694 8210a0e1
	ldrsh    r1, [r0, r1]             ; 02252698 f11090e1
	cmp      r1, #0                   ; 0225269C 000051e3
	addge    r1, r2, #1               ; 022526A0 011082a2
	lslge    r1, r1, #0x10            ; 022526A4 0118a0a1
	asrge    r2, r1, #0x10            ; 022526A8 4128a0a1
	bge      .loc_02252694            ; 022526AC f8ffffaa
	mov      r0, r2                   ; 022526B0 0200a0e1
	bx       lr                       ; 022526B4 1eff2fe1


Sub_022526B8::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022526B8, 0x118 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 022526B8 f8432de9
	ldr      r4, [pc, #0x108]         ; 022526BC 08419fe5
	mov      r1, #0xff                ; 022526C0 ff10a0e3
	ldr      r0, [r4]                 ; 022526C4 000094e5
	mov      r2, #0x200               ; 022526C8 022ca0e3
	ldr      r0, [r0, #0x20]          ; 022526CC 200090e5
	add      r0, r0, #0x238           ; 022526D0 8e0f80e2
	bl       MiCpuFill8               ; 022526D4 2bd6f6eb
	mov      r6, #0                   ; 022526D8 0060a0e3
	mov      r5, r6                   ; 022526DC 0650a0e1
	mov      sb, #0x8c                ; 022526E0 8c90a0e3
.loc_022526E4:
	add      r0, r5, #0x1b            ; 022526E4 1b0085e2
	add      r8, r0, #0x200           ; 022526E8 028c80e2
	mov      r0, r8                   ; 022526EC 0800a0e1
	bl       InventoryGetCountB       ; 022526F0 316bf9eb
	cmp      r0, #0                   ; 022526F4 000050e3
	beq      .loc_02252750            ; 022526F8 1400000a
	lsl      r0, r8, #0x10            ; 022526FC 0808a0e1
	asr      r0, r0, #0x10            ; 02252700 4008a0e1
	smulbb   r7, r6, sb               ; 02252704 860967e1
	bl       ItemGetRecord            ; 02252708 7568f9eb
	ldrsh    r0, [r0, #4]             ; 0225270C f400d0e1
	bl       MsgGetStringBank7        ; 02252710 57cffaeb
	ldr      r2, [r4]                 ; 02252714 002094e5
	mov      r1, r0                   ; 02252718 0010a0e1
	ldr      r0, [r2, #0x20]          ; 0225271C 200092e5
	add      r0, r0, #0x48            ; 02252720 480080e2
	add      r0, r0, #0x400           ; 02252724 010b80e2
	add      r0, r0, r7               ; 02252728 070080e0
	bl       Strcpy                   ; 0225272C 4221f7eb
	ldr      r1, [r4]                 ; 02252730 001094e5
	add      r0, r6, #1               ; 02252734 010086e2
	ldr      r2, [r1, #0x20]          ; 02252738 202091e5
	lsl      r1, r0, #0x10            ; 0225273C 0018a0e1
	add      r0, r2, r7               ; 02252740 070082e0
	add      r0, r0, #0x400           ; 02252744 010b80e2
	strh     r8, [r0, #0xc6]          ; 02252748 b68cc0e1
	asr      r6, r1, #0x10            ; 0225274C 4168a0e1
.loc_02252750:
	add      r0, r5, #1               ; 02252750 010085e2
	lsl      r0, r0, #0x10            ; 02252754 0008a0e1
	asr      r5, r0, #0x10            ; 02252758 4058a0e1
	cmp      r5, #0xfd                ; 0225275C fd0055e3
	blt      .loc_022526E4            ; 02252760 dfffffba
	ldr      r4, [pc, #0x60]          ; 02252764 60409fe5
	mov      r1, r6                   ; 02252768 0610a0e1
	ldr      r0, [r4]                 ; 0225276C 000094e5
	ldr      r0, [r0, #0x20]          ; 02252770 200090e5
	add      r0, r0, #0x48            ; 02252774 480080e2
	add      r0, r0, #0x400           ; 02252778 010b80e2
	bl       Sub_020CAC0C             ; 0225277C 22e1f9eb
	cmp      r6, #0                   ; 02252780 000056e3
	mov      r7, #0                   ; 02252784 0070a0e3
	ble      .loc_022527C4            ; 02252788 0d0000da
	mov      r0, #0x8c                ; 0225278C 8c00a0e3
.loc_02252790:
	ldr      r2, [r4]                 ; 02252790 002094e5
	add      r1, r7, #1               ; 02252794 011087e2
	ldr      r5, [r2, #0x20]          ; 02252798 205092e5
	lsl      r2, r1, #0x10            ; 0225279C 0128a0e1
	mla      r1, r7, r0, r5           ; 022527A0 975021e0
	add      r1, r1, #0x400           ; 022527A4 011b81e2
	ldrsh    r3, [r1, #0xc6]          ; 022527A8 f63cd1e1
	add      r1, r5, r7, lsl #1       ; 022527AC 871085e0
	add      r1, r1, #0x200           ; 022527B0 021c81e2
	strh     r3, [r1, #0x38]          ; 022527B4 b833c1e1
	cmp      r6, r2, asr #16          ; 022527B8 420856e1
	asr      r7, r2, #0x10            ; 022527BC 4278a0e1
	bgt      .loc_02252790            ; 022527C0 f2ffffca
.loc_022527C4:
	mov      r0, r6                   ; 022527C4 0600a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022527C8 f883bde8
	.word    0x02263DE8          ; 022527CC


Sub_022527D0::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022527D0, 0x114 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 022527D0 f8432de9
	ldr      r4, [pc, #0x104]         ; 022527D4 04419fe5
	mov      r1, #0xff                ; 022527D8 ff10a0e3
	ldr      r0, [r4]                 ; 022527DC 000094e5
	mov      r2, #0x200               ; 022527E0 022ca0e3
	ldr      r0, [r0, #0x20]          ; 022527E4 200090e5
	add      r0, r0, #0x238           ; 022527E8 8e0f80e2
	bl       MiCpuFill8               ; 022527EC e5d5f6eb
	mov      r6, #0                   ; 022527F0 0060a0e3
	mov      r5, r6                   ; 022527F4 0650a0e1
	mov      sb, #0x8c                ; 022527F8 8c90a0e3
.loc_022527FC:
	add      r8, r5, #0xe2            ; 022527FC e28085e2
	mov      r0, r8                   ; 02252800 0800a0e1
	bl       InventoryGetCountB       ; 02252804 ec6af9eb
	cmp      r0, #0                   ; 02252808 000050e3
	beq      .loc_02252864            ; 0225280C 1400000a
	lsl      r0, r8, #0x10            ; 02252810 0808a0e1
	asr      r0, r0, #0x10            ; 02252814 4008a0e1
	smulbb   r7, r6, sb               ; 02252818 860967e1
	bl       ItemGetRecord            ; 0225281C 3068f9eb
	ldrsh    r0, [r0, #4]             ; 02252820 f400d0e1
	bl       MsgGetStringBank7        ; 02252824 12cffaeb
	ldr      r2, [r4]                 ; 02252828 002094e5
	mov      r1, r0                   ; 0225282C 0010a0e1
	ldr      r0, [r2, #0x20]          ; 02252830 200092e5
	add      r0, r0, #0x48            ; 02252834 480080e2
	add      r0, r0, #0x400           ; 02252838 010b80e2
	add      r0, r0, r7               ; 0225283C 070080e0
	bl       Strcpy                   ; 02252840 fd20f7eb
	ldr      r1, [r4]                 ; 02252844 001094e5
	add      r0, r6, #1               ; 02252848 010086e2
	ldr      r2, [r1, #0x20]          ; 0225284C 202091e5
	lsl      r1, r0, #0x10            ; 02252850 0018a0e1
	add      r0, r2, r7               ; 02252854 070082e0
	add      r0, r0, #0x400           ; 02252858 010b80e2
	strh     r8, [r0, #0xc6]          ; 0225285C b68cc0e1
	asr      r6, r1, #0x10            ; 02252860 4168a0e1
.loc_02252864:
	add      r0, r5, #1               ; 02252864 010085e2
	lsl      r0, r0, #0x10            ; 02252868 0008a0e1
	asr      r5, r0, #0x10            ; 0225286C 4058a0e1
	cmp      r5, #0x3c                ; 02252870 3c0055e3
	blt      .loc_022527FC            ; 02252874 e0ffffba
	ldr      r4, [pc, #0x60]          ; 02252878 60409fe5
	mov      r1, r6                   ; 0225287C 0610a0e1
	ldr      r0, [r4]                 ; 02252880 000094e5
	ldr      r0, [r0, #0x20]          ; 02252884 200090e5
	add      r0, r0, #0x48            ; 02252888 480080e2
	add      r0, r0, #0x400           ; 0225288C 010b80e2
	bl       Sub_020CAC0C             ; 02252890 dde0f9eb
	cmp      r6, #0                   ; 02252894 000056e3
	mov      r7, #0                   ; 02252898 0070a0e3
	ble      .loc_022528D8            ; 0225289C 0d0000da
	mov      r0, #0x8c                ; 022528A0 8c00a0e3
.loc_022528A4:
	ldr      r2, [r4]                 ; 022528A4 002094e5
	add      r1, r7, #1               ; 022528A8 011087e2
	ldr      r5, [r2, #0x20]          ; 022528AC 205092e5
	lsl      r2, r1, #0x10            ; 022528B0 0128a0e1
	mla      r1, r7, r0, r5           ; 022528B4 975021e0
	add      r1, r1, #0x400           ; 022528B8 011b81e2
	ldrsh    r3, [r1, #0xc6]          ; 022528BC f63cd1e1
	add      r1, r5, r7, lsl #1       ; 022528C0 871085e0
	add      r1, r1, #0x200           ; 022528C4 021c81e2
	strh     r3, [r1, #0x38]          ; 022528C8 b833c1e1
	cmp      r6, r2, asr #16          ; 022528CC 420856e1
	asr      r7, r2, #0x10            ; 022528D0 4278a0e1
	bgt      .loc_022528A4            ; 022528D4 f2ffffca
.loc_022528D8:
	mov      r0, r6                   ; 022528D8 0600a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022528DC f883bde8
	.word    0x02263DE8          ; 022528E0


Memcpy_022528E4::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022528E4, 0x78 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 022528E4 70402de9
	ldr      r6, [pc, #0x68]          ; 022528E8 68609fe5
	mov      r1, #0xff                ; 022528EC ff10a0e3
	ldr      r0, [r6]                 ; 022528F0 000096e5
	mov      r2, #0x200               ; 022528F4 022ca0e3
	ldr      r0, [r0, #0x20]          ; 022528F8 200090e5
	add      r0, r0, #0x238           ; 022528FC 8e0f80e2
	bl       MiCpuFill8               ; 02252900 a0d5f6eb
	mov      r5, #0                   ; 02252904 0050a0e3
	mov      r4, r5                   ; 02252908 0540a0e1
.loc_0225290C:
	mov      r0, r4                   ; 0225290C 0400a0e1
	bl       InventoryGetCountB       ; 02252910 a96af9eb
	cmp      r0, #0                   ; 02252914 000050e3
	beq      .loc_0225293C            ; 02252918 0700000a
	ldr      r0, [r6]                 ; 0225291C 000096e5
	add      r2, r5, #1               ; 02252920 012085e2
	ldr      r0, [r0, #0x20]          ; 02252924 200090e5
	add      r1, r0, r5, lsl #1       ; 02252928 851080e0
	lsl      r0, r2, #0x10            ; 0225292C 0208a0e1
	add      r1, r1, #0x200           ; 02252930 021c81e2
	strh     r4, [r1, #0x38]          ; 02252934 b843c1e1
	asr      r5, r0, #0x10            ; 02252938 4058a0e1
.loc_0225293C:
	add      r0, r4, #1               ; 0225293C 010084e2
	lsl      r0, r0, #0x10            ; 02252940 0008a0e1
	asr      r4, r0, #0x10            ; 02252944 4048a0e1
	cmp      r4, #0x18                ; 02252948 180054e3
	blt      .loc_0225290C            ; 0225294C eeffffba
	mov      r0, r5                   ; 02252950 0500a0e1
	pop      {r4, r5, r6, pc}         ; 02252954 7080bde8
	.word    0x02263DE8          ; 02252958


Memcpy_0225295C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225295C, 0x7C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0225295C f8402de9
	ldr      r7, [pc, #0x6c]          ; 02252960 6c709fe5
	mov      r1, #0xff                ; 02252964 ff10a0e3
	ldr      r0, [r7]                 ; 02252968 000097e5
	mov      r2, #0x200               ; 0225296C 022ca0e3
	ldr      r0, [r0, #0x20]          ; 02252970 200090e5
	add      r0, r0, #0x238           ; 02252974 8e0f80e2
	bl       MiCpuFill8               ; 02252978 82d5f6eb
	mov      r5, #0                   ; 0225297C 0050a0e3
	mov      r4, r5                   ; 02252980 0540a0e1
.loc_02252984:
	add      r6, r4, #0x18            ; 02252984 186084e2
	mov      r0, r6                   ; 02252988 0600a0e1
	bl       InventoryGetCountB       ; 0225298C 8a6af9eb
	cmp      r0, #0                   ; 02252990 000050e3
	beq      .loc_022529B8            ; 02252994 0700000a
	ldr      r0, [r7]                 ; 02252998 000097e5
	add      r2, r5, #1               ; 0225299C 012085e2
	ldr      r0, [r0, #0x20]          ; 022529A0 200090e5
	add      r1, r0, r5, lsl #1       ; 022529A4 851080e0
	lsl      r0, r2, #0x10            ; 022529A8 0208a0e1
	add      r1, r1, #0x200           ; 022529AC 021c81e2
	strh     r6, [r1, #0x38]          ; 022529B0 b863c1e1
	asr      r5, r0, #0x10            ; 022529B4 4058a0e1
.loc_022529B8:
	add      r0, r4, #1               ; 022529B8 010084e2
	lsl      r0, r0, #0x10            ; 022529BC 0008a0e1
	asr      r4, r0, #0x10            ; 022529C0 4048a0e1
	cmp      r4, #0xca                ; 022529C4 ca0054e3
	blt      .loc_02252984            ; 022529C8 edffffba
	mov      r0, r5                   ; 022529CC 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 022529D0 f880bde8
	.word    0x02263DE8          ; 022529D4


Sub_022529D8::
; Leaf function (calls nothing)
; arm at 0x022529D8, 0x1C bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #0x10]          ; 022529D8 10c09fe5
	mov      r0, #3                   ; 022529DC 0300a0e3
	mov      r1, #1                   ; 022529E0 0110a0e3
	mov      r2, #2                   ; 022529E4 0220a0e3
	mov      r3, #0                   ; 022529E8 0030a0e3
	bx       ip                       ; 022529EC 1cff2fe1
	.word    0x020A5658          ; 022529F0


Thunk_022529F4::
; Thunk/veneer: forwards control to another routine
; arm at 0x022529F4, 0x10 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 022529F4 04c09fe5
	mov      r0, #3                   ; 022529F8 0300a0e3
	bx       ip                       ; 022529FC 1cff2fe1
	.word    0x020A5818          ; 02252A00


Sub_02252A04::
; Leaf function (calls nothing)
; arm at 0x02252A04, 0x14 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 02252A04 08c09fe5
	mov      r1, r0                   ; 02252A08 0010a0e1
	mov      r0, #3                   ; 02252A0C 0300a0e3
	bx       ip                       ; 02252A10 1cff2fe1
	.word    0x020A586C          ; 02252A14


Sub_02252A18::
; Leaf function (calls nothing)
; arm at 0x02252A18, 0x78 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02252A18 f8412de9
	sub      sp, sp, #0x54            ; 02252A1C 54d04de2
	ldr      ip, [pc, #0x64]          ; 02252A20 64c09fe5
	mov      r7, #0                   ; 02252A24 0070a0e3
	ldr      ip, [ip]                 ; 02252A28 00c09ce5
	mov      r8, r0                   ; 02252A2C 0080a0e1
	add      lr, ip, #0x170           ; 02252A30 17ee8ce2
	str      r1, [sp]                 ; 02252A34 00108de5
	sub      r1, r7, #1               ; 02252A38 011047e2
	str      r2, [sp, #4]             ; 02252A3C 04208de5
	mov      r6, #0xd                 ; 02252A40 0d60a0e3
	mov      r5, #0xe                 ; 02252A44 0e50a0e3
	mov      r4, #0xf                 ; 02252A48 0f40a0e3
	mov      ip, #1                   ; 02252A4C 01c0a0e3
	str      r1, [sp, #0x10]          ; 02252A50 10108de5
	add      r0, sp, #8               ; 02252A54 08008de2
	add      r2, sp, #0               ; 02252A58 00208de2
	mov      r1, r8                   ; 02252A5C 0810a0e1
	str      r7, [sp, #8]             ; 02252A60 08708de5
	str      r7, [sp, #0xc]           ; 02252A64 0c708de5
	strb     r6, [sp, #0x14]          ; 02252A68 1460cde5
	strb     r5, [sp, #0x15]          ; 02252A6C 1550cde5
	strb     r4, [sp, #0x16]          ; 02252A70 1640cde5
	str      r3, [sp, #0x1c]          ; 02252A74 1c308de5
	str      lr, [sp, #0x2c]          ; 02252A78 2ce08de5
	str      ip, [sp, #0x30]          ; 02252A7C 30c08de5
	bl       MsgWindowOpen            ; 02252A80 0e19f9eb
	add      sp, sp, #0x54            ; 02252A84 54d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02252A88 f881bde8
	.word    0x02263D90          ; 02252A8C


Sub_02252A90::
; Leaf function (calls nothing)
; arm at 0x02252A90, 0x30 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02252A90 08402de9
	bl       MsgWindowIsClosed        ; 02252A94 3320f9eb
	cmp      r0, #0                   ; 02252A98 000050e3
	mvneq    r0, #0                   ; 02252A9C 0000e003
	popeq    {r3, pc}                 ; 02252AA0 0880bd08
	ldr      r0, [pc, #0x10]          ; 02252AA4 10009fe5
	ldr      r0, [r0]                 ; 02252AA8 000090e5
	ldr      r0, [r0, #0x170]         ; 02252AAC 700190e5
	lsl      r0, r0, #0x10            ; 02252AB0 0008a0e1
	asr      r0, r0, #0x10            ; 02252AB4 4008a0e1
	pop      {r3, pc}                 ; 02252AB8 0880bde8
	.word    0x02263D90          ; 02252ABC


Sub_02252AC0::
; Leaf function (calls nothing)
; arm at 0x02252AC0, 0x70 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02252AC0 70402de9
	sub      sp, sp, #0x50            ; 02252AC4 50d04de2
	mov      r1, #0                   ; 02252AC8 0010a0e3
	mov      r4, #0xf                 ; 02252ACC 0f40a0e3
	; ptr 0x02262460
	ldr      lr, [pc, #0x50]          ; 02252AD0 50e09fe5
	ldr      ip, [pc, #0x50]          ; 02252AD4 50c09fe5
	str      r0, [sp]                 ; 02252AD8 00008de5
	sub      r6, r1, #1               ; 02252ADC 016041e2
	mov      r5, #0xe                 ; 02252AE0 0e50a0e3
	mov      r3, #0x10                ; 02252AE4 1030a0e3
	add      r0, sp, #4               ; 02252AE8 04008de2
	add      r2, sp, #0               ; 02252AEC 00208de2
	str      r1, [sp, #4]             ; 02252AF0 04108de5
	str      r1, [sp, #8]             ; 02252AF4 08108de5
	str      r6, [sp, #0xc]           ; 02252AF8 0c608de5
	strb     r5, [sp, #0x10]          ; 02252AFC 1050cde5
	strb     r4, [sp, #0x11]          ; 02252B00 1140cde5
	strb     r4, [sp, #0x12]          ; 02252B04 1240cde5
	str      lr, [sp, #0x14]          ; 02252B08 14e08de5
	str      r1, [sp, #0x18]          ; 02252B0C 18108de5
	str      r1, [sp, #0x28]          ; 02252B10 28108de5
	str      ip, [sp, #0x2c]          ; 02252B14 2cc08de5
	str      r3, [sp, #0x34]          ; 02252B18 34308de5
	bl       MsgWindowOpen            ; 02252B1C e718f9eb
	add      sp, sp, #0x50            ; 02252B20 50d08de2
	pop      {r4, r5, r6, pc}         ; 02252B24 7080bde8
	.word    0x02262460          ; 02252B28
	.word    0x00080020          ; 02252B2C


Sub_02252B30::
; Leaf function (calls nothing)
; arm at 0x02252B30, 0x18 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02252B30 08402de9
	bl       MsgWindowIsClosed        ; 02252B34 0b20f9eb
	cmp      r0, #0                   ; 02252B38 000050e3
	movne    r0, #1                   ; 02252B3C 0100a013
	mvneq    r0, #0                   ; 02252B40 0000e003
	pop      {r3, pc}                 ; 02252B44 0880bde8


Sub_02252B48::
; Leaf function (calls nothing)
; arm at 0x02252B48, 0xF0 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 02252B48 f0432de9
	sub      sp, sp, #0x4c            ; 02252B4C 4cd04de2
	ldr      lr, [pc, #0xd4]          ; 02252B50 d4e09fe5
	mov      ip, #0                   ; 02252B54 00c0a0e3
	ldr      r4, [lr]                 ; 02252B58 00409ee5
	mov      r8, #0xd                 ; 02252B5C 0d80a0e3
	add      r6, r4, #0x170           ; 02252B60 176e84e2
	ldr      r7, [sp, #0x70]          ; 02252B64 70709de5
	mov      r5, #0x200               ; 02252B68 025ca0e3
	mov      r4, #4                   ; 02252B6C 0440a0e3
	sub      sb, ip, #1               ; 02252B70 01904ce2
	mov      lr, r0                   ; 02252B74 00e0a0e1
	cmp      r3, #0                   ; 02252B78 000053e3
	str      ip, [sp]                 ; 02252B7C 00c08de5
	str      ip, [sp, #4]             ; 02252B80 04c08de5
	str      r5, [sp, #0x28]          ; 02252B84 28508de5
	moveq    ip, #0x40                ; 02252B88 40c0a003
	str      r4, [sp, #0x18]          ; 02252B8C 18408de5
	moveq    r0, #1                   ; 02252B90 0100a003
	str      sb, [sp, #8]             ; 02252B94 08908de5
	strb     r8, [sp, #0xc]           ; 02252B98 0c80cde5
	strb     r8, [sp, #0xd]           ; 02252B9C 0d80cde5
	strb     r8, [sp, #0xe]           ; 02252BA0 0e80cde5
	str      r7, [sp, #0x14]          ; 02252BA4 14708de5
	str      r6, [sp, #0x24]          ; 02252BA8 24608de5
	streq    ip, [sp, #0x28]          ; 02252BAC 28c08d05
	streq    r0, [sp, #0x18]          ; 02252BB0 18008d05
	beq      .loc_02252BEC            ; 02252BB4 0c00000a
	ldr      r0, [sp, #0x68]          ; 02252BB8 68009de5
	cmp      r0, #0                   ; 02252BBC 000050e3
	moveq    ip, #0x80                ; 02252BC0 80c0a003
	moveq    r0, #2                   ; 02252BC4 0200a003
	streq    ip, [sp, #0x28]          ; 02252BC8 28c08d05
	streq    r0, [sp, #0x18]          ; 02252BCC 18008d05
	beq      .loc_02252BEC            ; 02252BD0 0500000a
	ldr      r0, [sp, #0x6c]          ; 02252BD4 6c009de5
	cmp      r0, #0                   ; 02252BD8 000050e3
	moveq    ip, #0x100               ; 02252BDC 01cca003
	moveq    r0, #3                   ; 02252BE0 0300a003
	streq    ip, [sp, #0x28]          ; 02252BE4 28c08d05
	streq    r0, [sp, #0x18]          ; 02252BE8 18008d05
.loc_02252BEC:
	ldr      ip, [pc, #0x3c]          ; 02252BEC 3cc09fe5
	ldr      r0, [sp, #0x28]          ; 02252BF0 28009de5
	stm      ip, {r1, r2}             ; 02252BF4 06008ce8
	orr      r1, r0, #0x10000         ; 02252BF8 011880e3
	str      r1, [sp, #0x28]          ; 02252BFC 28108de5
	str      r3, [ip, #8]             ; 02252C00 08308ce5
	ldr      r0, [sp, #0x68]          ; 02252C04 68009de5
	ldr      r3, [sp, #0x6c]          ; 02252C08 6c309de5
	str      r0, [ip, #0xc]           ; 02252C0C 0c008ce5
	ldr      r2, [pc, #0x1c]          ; 02252C10 1c209fe5
	add      r0, sp, #0               ; 02252C14 00008de2
	mov      r1, lr                   ; 02252C18 0e10a0e1
	str      r3, [ip, #0x10]          ; 02252C1C 10308ce5
	bl       MsgWindowOpen            ; 02252C20 a618f9eb
	add      sp, sp, #0x4c            ; 02252C24 4cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02252C28 f083bde8
	.word    0x02263D90          ; 02252C2C
	.word    0x02263E60          ; 02252C30
	.word    0x02263E60          ; 02252C34


Sub_02252C38::
; Leaf function (calls nothing)
; arm at 0x02252C38, 0x30 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x24]          ; 02252C38 24109fe5
	ldr      r1, [r1]                 ; 02252C3C 001091e5
	add      r1, r1, #0x100           ; 02252C40 011c81e2
	ldrsh    r2, [r1, #0x64]          ; 02252C44 f426d1e1
	cmp      r2, #0                   ; 02252C48 000052e3
	moveq    r2, #1                   ; 02252C4C 0120a003
	strheq   r2, [r1, #0x64]          ; 02252C50 b426c101
	ldr      r1, [pc, #8]             ; 02252C54 08109fe5
	ldr      r1, [r1]                 ; 02252C58 001091e5
	str      r0, [r1, #0x168]         ; 02252C5C 680181e5
	bx       lr                       ; 02252C60 1eff2fe1
	.word    0x02263D90          ; 02252C64


Sub_02252C68::
; General logic (not yet identified)
; arm at 0x02252C68, 0x28 bytes
; calls: Sub_02252DA0
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02252C68 08402de9
	ldr      r0, [pc, #0x18]          ; 02252C6C 18009fe5
	ldr      r0, [r0]                 ; 02252C70 000090e5
	add      r0, r0, #0x100           ; 02252C74 010c80e2
	ldrsh    r0, [r0, #0x64]          ; 02252C78 f406d0e1
	cmp      r0, #3                   ; 02252C7C 030050e3
	popne    {r3, pc}                 ; 02252C80 0880bd18
	bl       Sub_02252DA0             ; 02252C84 450000eb
	pop      {r3, pc}                 ; 02252C88 0880bde8
	.word    0x02263D90          ; 02252C8C


Sub_02252C90::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02252C90, 0xE8 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02252C90 38402de9
	sub      sp, sp, #8               ; 02252C94 08d04de2
	ldr      r1, [pc, #0xd4]          ; 02252C98 d4109fe5
	mov      r4, r0                   ; 02252C9C 0040a0e1
	ldr      r1, [r1]                 ; 02252CA0 001091e5
	add      r0, r1, #0x100           ; 02252CA4 010c81e2
	ldrsh    r0, [r0, #0x64]          ; 02252CA8 f406d0e1
	cmp      r0, #4                   ; 02252CAC 040050e3
	addne    sp, sp, #8               ; 02252CB0 08d08d12
	popne    {r3, r4, r5, pc}         ; 02252CB4 3880bd18
	add      r0, r1, #0x114           ; 02252CB8 450f81e2
	bl       CanvasClear              ; 02252CBC 83d9f8eb
	cmp      r4, #0                   ; 02252CC0 000054e3
	addeq    sp, sp, #8               ; 02252CC4 08d08d02
	popeq    {r3, r4, r5, pc}         ; 02252CC8 3880bd08
	mov      r2, #0                   ; 02252CCC 0020a0e3
	mov      r1, r2                   ; 02252CD0 0210a0e1
.loc_02252CD4:
	ldrsb    r0, [r4, r1]             ; 02252CD4 d10094e1
	cmp      r0, #0                   ; 02252CD8 000050e3
	beq      .loc_02252D00            ; 02252CDC 0700000a
	cmp      r0, #0xa                 ; 02252CE0 0a0050e3
	addeq    r0, r2, #1               ; 02252CE4 01008202
	lsleq    r0, r0, #0x10            ; 02252CE8 0008a001
	asreq    r2, r0, #0x10            ; 02252CEC 4028a001
	add      r0, r1, #1               ; 02252CF0 010081e2
	lsl      r0, r0, #0x10            ; 02252CF4 0008a0e1
	asr      r1, r0, #0x10            ; 02252CF8 4018a0e1
	b        .loc_02252CD4            ; 02252CFC f4ffffea
.loc_02252D00:
	cmp      r2, #0                   ; 02252D00 000052e3
	mov      r1, #0                   ; 02252D04 0010a0e3
	bne      .loc_02252D40            ; 02252D08 0c00001a
	ldr      r0, [pc, #0x60]          ; 02252D0C 60009fe5
	mov      r3, r1                   ; 02252D10 0130a0e1
	ldr      r5, [r0]                 ; 02252D14 005090e5
	mvn      r0, #0                   ; 02252D18 0000e0e3
	str      r0, [sp]                 ; 02252D1C 00008de5
	add      r0, r5, #0x114           ; 02252D20 450f85e2
	mov      r2, #8                   ; 02252D24 0820a0e3
	str      r4, [sp, #4]             ; 02252D28 04408de5
	bl       CanvasDrawText           ; 02252D2C 52d9f8eb
	add      r0, r5, #0x114           ; 02252D30 450f85e2
	bl       CanvasUpload             ; 02252D34 5ad9f8eb
	add      sp, sp, #8               ; 02252D38 08d08de2
	pop      {r3, r4, r5, pc}         ; 02252D3C 3880bde8
.loc_02252D40:
	ldr      r0, [pc, #0x2c]          ; 02252D40 2c009fe5
	mov      r2, r1                   ; 02252D44 0120a0e1
	ldr      r5, [r0]                 ; 02252D48 005090e5
	mvn      r0, #0                   ; 02252D4C 0000e0e3
	str      r0, [sp]                 ; 02252D50 00008de5
	mov      r3, r1                   ; 02252D54 0130a0e1
	add      r0, r5, #0x114           ; 02252D58 450f85e2
	str      r4, [sp, #4]             ; 02252D5C 04408de5
	bl       CanvasDrawText           ; 02252D60 45d9f8eb
	add      r0, r5, #0x114           ; 02252D64 450f85e2
	bl       CanvasUpload             ; 02252D68 4dd9f8eb
	add      sp, sp, #8               ; 02252D6C 08d08de2
	pop      {r3, r4, r5, pc}         ; 02252D70 3880bde8
	.word    0x02263D90          ; 02252D74


Sub_02252D78::
; Leaf function (calls nothing)
; arm at 0x02252D78, 0x28 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x1c]          ; 02252D78 1c109fe5
	mov      r2, #0                   ; 02252D7C 0020a0e3
	ldr      r0, [r1]                 ; 02252D80 000091e5
	add      r0, r0, #0x100           ; 02252D84 010c80e2
	strh     r2, [r0, #0x64]          ; 02252D88 b426c0e1
	ldr      r0, [r1]                 ; 02252D8C 000091e5
	add      r0, r0, #0x100           ; 02252D90 010c80e2
	strh     r2, [r0, #0x66]          ; 02252D94 b626c0e1
	bx       lr                       ; 02252D98 1eff2fe1
	.word    0x02263D90          ; 02252D9C


Sub_02252DA0::
; Leaf function (calls nothing)
; arm at 0x02252DA0, 0xB0 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02252DA0 f8412de9
	sub      sp, sp, #0xc             ; 02252DA4 0cd04de2
	mov      r7, #0x20                ; 02252DA8 2070a0e3
	mov      r5, #0                   ; 02252DAC 0050a0e3
	mov      r4, #2                   ; 02252DB0 0240a0e3
	str      r7, [sp]                 ; 02252DB4 00708de5
	mov      r6, #6                   ; 02252DB8 0660a0e3
	str      r6, [sp, #4]             ; 02252DBC 04608de5
	mov      r0, r5                   ; 02252DC0 0500a0e1
	mov      r1, r4                   ; 02252DC4 0410a0e1
	mov      r2, r5                   ; 02252DC8 0520a0e1
	mov      r3, r5                   ; 02252DCC 0530a0e1
	str      r5, [sp, #8]             ; 02252DD0 08508de5
	bl       GfxDrawClipped           ; 02252DD4 c6a9f8eb
	ldr      r8, [pc, #0x6c]          ; 02252DD8 6c809fe5
	ldr      r1, [r8]                 ; 02252DDC 001098e5
	add      r0, r1, #0x100           ; 02252DE0 010c81e2
	ldrsh    r0, [r0, #0x66]          ; 02252DE4 f606d0e1
	cmp      r0, #0                   ; 02252DE8 000050e3
	beq      .loc_02252E30            ; 02252DEC 0f00000a
	add      r0, r1, #0x114           ; 02252DF0 450f81e2
	bl       CanvasClear              ; 02252DF4 35d9f8eb
	ldr      r0, [r8]                 ; 02252DF8 000098e5
	add      r0, r0, #0x114           ; 02252DFC 450f80e2
	bl       GfxResourceFree          ; 02252E00 04d9f8eb
	ldr      r1, [r8]                 ; 02252E04 001098e5
	mov      r0, r5                   ; 02252E08 0500a0e1
	add      r1, r1, #0x100           ; 02252E0C 011c81e2
	strh     r5, [r1, #0x66]          ; 02252E10 b656c1e1
	str      r7, [sp]                 ; 02252E14 00708de5
	str      r6, [sp, #4]             ; 02252E18 04608de5
	mov      r1, r4                   ; 02252E1C 0410a0e1
	mov      r2, r5                   ; 02252E20 0520a0e1
	mov      r3, r5                   ; 02252E24 0530a0e1
	str      r5, [sp, #8]             ; 02252E28 08508de5
	bl       GfxDrawClipped           ; 02252E2C b0a9f8eb
.loc_02252E30:
	ldr      r0, [pc, #0x14]          ; 02252E30 14009fe5
	mov      r1, #0                   ; 02252E34 0010a0e3
	ldr      r0, [r0]                 ; 02252E38 000090e5
	add      r0, r0, #0x100           ; 02252E3C 010c80e2
	strh     r1, [r0, #0x64]          ; 02252E40 b416c0e1
	add      sp, sp, #0xc             ; 02252E44 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02252E48 f881bde8
	.word    0x02263D90          ; 02252E4C


Sub_02252E50::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02252E50, 0x254 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02252E50 f84f2de9
	sub      sp, sp, #0x48            ; 02252E54 48d04de2
	ldr      r6, [pc, #0x240]         ; 02252E58 40629fe5
	mov      r5, #0                   ; 02252E5C 0050a0e3
	ldr      r1, [r6]                 ; 02252E60 001096e5
	add      r0, r1, #0x100           ; 02252E64 010c81e2
	ldrsh    r0, [r0, #0x64]          ; 02252E68 f406d0e1
	cmp      r0, #1                   ; 02252E6C 010050e3
	bne      .loc_02252FBC            ; 02252E70 5100001a
	mov      r4, #1                   ; 02252E74 0140a0e3
	mov      r7, #0x20                ; 02252E78 2070a0e3
	mov      r0, #0x37                ; 02252E7C 3700a0e3
	strh     r5, [sp, #0x10]          ; 02252E80 b051cde1
	strh     r5, [sp, #0x12]          ; 02252E84 b251cde1
	strh     r4, [sp, #0x14]          ; 02252E88 b441cde1
	strh     r4, [sp, #0x16]          ; 02252E8C b641cde1
	strh     r7, [sp, #0xc]           ; 02252E90 bc70cde1
	strh     r5, [sp, #0xe]           ; 02252E94 be50cde1
	bl       ImageLoad                ; 02252E98 a2d4f8eb
	add      sl, sp, #0x10            ; 02252E9C 10a08de2
	mov      r8, #2                   ; 02252EA0 0280a0e3
	mov      fp, #0xd                 ; 02252EA4 0db0a0e3
	stm      sp, {r4, sl}             ; 02252EA8 10048de8
	add      sb, sp, #0xc             ; 02252EAC 0c908de2
	mov      r0, r5                   ; 02252EB0 0500a0e1
	mov      r1, r8                   ; 02252EB4 0810a0e1
	mov      r2, #0x37                ; 02252EB8 3720a0e3
	mov      r3, fp                   ; 02252EBC 0b30a0e1
	str      sb, [sp, #8]             ; 02252EC0 08908de5
	bl       Sub_02087A48             ; 02252EC4 dfd2f8eb
	mov      r0, #0x37                ; 02252EC8 3700a0e3
	bl       Sub_020881FC             ; 02252ECC cad4f8eb
	mov      r0, #6                   ; 02252ED0 0600a0e3
	strh     r0, [sp, #0x16]          ; 02252ED4 b601cde1
	mov      r0, #0xab                ; 02252ED8 ab00a0e3
	strh     r7, [sp, #0x14]          ; 02252EDC b471cde1
	strh     r5, [sp, #0x10]          ; 02252EE0 b051cde1
	strh     r5, [sp, #0x12]          ; 02252EE4 b251cde1
	strh     r5, [sp, #0xc]           ; 02252EE8 bc50cde1
	strh     r5, [sp, #0xe]           ; 02252EEC be50cde1
	bl       ImageLoad                ; 02252EF0 8cd4f8eb
	mov      r7, #8                   ; 02252EF4 0870a0e3
	stm      sp, {r7, sl}             ; 02252EF8 80048de8
	mov      r0, r5                   ; 02252EFC 0500a0e1
	mov      r1, r8                   ; 02252F00 0810a0e1
	mov      r2, #0xab                ; 02252F04 ab20a0e3
	mov      r3, fp                   ; 02252F08 0b30a0e1
	str      sb, [sp, #8]             ; 02252F0C 08908de5
	bl       Sub_02087A48             ; 02252F10 ccd2f8eb
	mov      r0, #0xab                ; 02252F14 ab00a0e3
	bl       Sub_020881FC             ; 02252F18 b7d4f8eb
	mov      r0, #7                   ; 02252F1C 0700a0e3
	str      r0, [sp, #0x2c]          ; 02252F20 2c008de5
	mov      r0, #0x8d                ; 02252F24 8d00a0e3
	str      r0, [sp, #0x34]          ; 02252F28 34008de5
	mov      r0, #0x1a                ; 02252F2C 1a00a0e3
	strh     r0, [sp, #0x38]          ; 02252F30 b803cde1
	mov      r0, #4                   ; 02252F34 0400a0e3
	strh     r0, [sp, #0x3a]          ; 02252F38 ba03cde1
	ldr      r0, [r6]                 ; 02252F3C 000096e5
	str      r8, [sp, #0x1c]          ; 02252F40 1c808de5
	str      r8, [sp, #0x28]          ; 02252F44 28808de5
	strh     r8, [sp, #0x3c]          ; 02252F48 bc83cde1
	sub      r8, r7, #9               ; 02252F4C 098047e2
	add      r1, sp, #0x18            ; 02252F50 18108de2
	add      r0, r0, #0x114           ; 02252F54 450f80e2
	str      fp, [sp, #0x30]          ; 02252F58 30b08de5
	str      r5, [sp, #0x18]          ; 02252F5C 18508de5
	str      r5, [sp, #0x20]          ; 02252F60 20508de5
	strh     r4, [sp, #0x3e]          ; 02252F64 be43cde1
	strh     r5, [sp, #0x40]          ; 02252F68 b054cde1
	str      r8, [sp, #0x24]          ; 02252F6C 24808de5
	bl       Thunk_02088E5C           ; 02252F70 b9d7f8eb
	ldr      r0, [r6]                 ; 02252F74 000096e5
	add      r0, r0, #0x114           ; 02252F78 450f80e2
	bl       CanvasClear              ; 02252F7C d3d8f8eb
	mov      r2, r7                   ; 02252F80 0720a0e1
	ldr      r7, [r6]                 ; 02252F84 007096e5
	mov      r1, r5                   ; 02252F88 0510a0e1
	str      r8, [sp]                 ; 02252F8C 00808de5
	mov      r3, r5                   ; 02252F90 0530a0e1
	ldr      r5, [r7, #0x168]         ; 02252F94 685197e5
	add      r0, r7, #0x114           ; 02252F98 450f87e2
	str      r5, [sp, #4]             ; 02252F9C 04508de5
	bl       CanvasDrawText           ; 02252FA0 b5d8f8eb
	add      r0, r7, #0x114           ; 02252FA4 450f87e2
	bl       CanvasUpload             ; 02252FA8 bdd8f8eb
	ldr      r0, [r6]                 ; 02252FAC 000096e5
	add      r0, r0, #0x100           ; 02252FB0 010c80e2
	strh     r4, [r0, #0x66]          ; 02252FB4 b646c0e1
	b        .loc_02252FFC            ; 02252FB8 0f0000ea
.loc_02252FBC:
	cmp      r0, #2                   ; 02252FBC 020050e3
	bne      .loc_02253004            ; 02252FC0 0f00001a
	add      r0, r1, #0x114           ; 02252FC4 450f81e2
	bl       CanvasClear              ; 02252FC8 c0d8f8eb
	ldr      r5, [r6]                 ; 02252FCC 005096e5
	mvn      r0, #0                   ; 02252FD0 0000e0e3
	str      r0, [sp]                 ; 02252FD4 00008de5
	ldr      r4, [r5, #0x168]         ; 02252FD8 684195e5
	mov      r1, #0                   ; 02252FDC 0010a0e3
	mov      r3, r1                   ; 02252FE0 0130a0e1
	add      r0, r5, #0x114           ; 02252FE4 450f85e2
	mov      r2, #8                   ; 02252FE8 0820a0e3
	str      r4, [sp, #4]             ; 02252FEC 04408de5
	bl       CanvasDrawText           ; 02252FF0 a1d8f8eb
	add      r0, r5, #0x114           ; 02252FF4 450f85e2
	bl       CanvasUpload             ; 02252FF8 a9d8f8eb
.loc_02252FFC:
	ldr      r0, [r6]                 ; 02252FFC 000096e5
	b        .loc_02253074            ; 02253000 1b0000ea
.loc_02253004:
	cmp      r0, #3                   ; 02253004 030050e3
	bne      .loc_02253084            ; 02253008 1d00001a
	bl       Display_02002078         ; 0225300C 19bcf6eb
	mov      r4, r5                   ; 02253010 0540a0e1
.loc_02253014:
	lsl      r3, r4, #1               ; 02253014 8430a0e1
	add      r1, r4, #1               ; 02253018 011084e2
	add      r2, r0, r4, lsl #1       ; 0225301C 842080e0
	lsl      r1, r1, #0x10            ; 02253020 0118a0e1
	lsr      r4, r1, #0x10            ; 02253024 2148a0e1
	ldrh     r3, [r0, r3]             ; 02253028 b33090e1
	add      r1, r2, #0x800           ; 0225302C 021b82e2
	cmp      r4, #0x80                ; 02253030 800054e3
	strh     r3, [r1]                 ; 02253034 b030c1e1
	blo      .loc_02253014            ; 02253038 f5ffff3a
	bl       Display_02002024         ; 0225303C f8bbf6eb
	mov      r4, #0                   ; 02253040 0040a0e3
.loc_02253044:
	lsl      r3, r4, #1               ; 02253044 8430a0e1
	add      r1, r4, #1               ; 02253048 011084e2
	add      r2, r0, r4, lsl #1       ; 0225304C 842080e0
	lsl      r1, r1, #0x10            ; 02253050 0118a0e1
	lsr      r4, r1, #0x10            ; 02253054 2148a0e1
	ldrh     r3, [r0, r3]             ; 02253058 b33090e1
	add      r1, r2, #0x800           ; 0225305C 021b82e2
	cmp      r4, #0x80                ; 02253060 800054e3
	strh     r3, [r1]                 ; 02253064 b030c1e1
	blo      .loc_02253044            ; 02253068 f5ffff3a
	ldr      r0, [pc, #0x2c]          ; 0225306C 2c009fe5
	ldr      r0, [r0]                 ; 02253070 000090e5
.loc_02253074:
	add      r0, r0, #0x100           ; 02253074 010c80e2
	ldrsh    r1, [r0, #0x64]          ; 02253078 f416d0e1
	add      r1, r1, #1               ; 0225307C 011081e2
	strh     r1, [r0, #0x64]          ; 02253080 b416c0e1
.loc_02253084:
	mov      r0, #0                   ; 02253084 0000a0e3
	mov      r2, r0                   ; 02253088 0020a0e1
	mov      r1, #2                   ; 0225308C 0210a0e3
	mov      r3, #5                   ; 02253090 0530a0e3
	bl       BgSetScroll              ; 02253094 adb2f8eb
	add      sp, sp, #0x48            ; 02253098 48d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225309C f88fbde8
	.word    0x02263D90          ; 022530A0


Memcpy_022530A4::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022530A4, 0x88 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 022530A4 10402de9
	ldr      r1, [pc, #0x70]          ; 022530A8 70109fe5
	mov      r4, r0                   ; 022530AC 0040a0e1
	ldr      r0, [r1]                 ; 022530B0 000091e5
	cmp      r0, #0                   ; 022530B4 000050e3
	popne    {r4, pc}                 ; 022530B8 1080bd18
	; func pointer
	ldr      r0, [pc, #0x60]          ; 022530BC 60009fe5
	mov      r1, #0x200               ; 022530C0 021ca0e3
	bl       TaskCreate               ; 022530C4 d897f8eb
	; func pointer
	ldr      r1, [pc, #0x58]          ; 022530C8 58109fe5
	mov      r3, #0                   ; 022530CC 0030a0e3
	str      r1, [r0, #0x10]          ; 022530D0 101080e5
	str      r3, [r0, #0x20]          ; 022530D4 203080e5
	sub      r2, r3, #1               ; 022530D8 012043e2
	str      r2, [r0, #0x24]          ; 022530DC 242080e5
	str      r3, [r0, #0x28]          ; 022530E0 283080e5
	str      r4, [r0, #0x1c]          ; 022530E4 1c4080e5
	str      r2, [r0, #0x44]          ; 022530E8 442080e5
	str      r2, [r0, #0x48]          ; 022530EC 482080e5
	str      r2, [r0, #0x54]          ; 022530F0 542080e5
	str      r2, [r0, #0x4c]          ; 022530F4 4c2080e5
	str      r2, [r0, #0x50]          ; 022530F8 502080e5
.loc_022530FC:
	add      r1, r0, r3, lsl #3       ; 022530FC 831180e0
	str      r2, [r1, #0x2c]          ; 02253100 2c2081e5
	add      r3, r3, #1               ; 02253104 013083e2
	str      r2, [r1, #0x30]          ; 02253108 302081e5
	cmp      r3, #3                   ; 0225310C 030053e3
	blt      .loc_022530FC            ; 02253110 f9ffffba
	ldr      r1, [pc, #4]             ; 02253114 04109fe5
	str      r0, [r1]                 ; 02253118 000081e5
	pop      {r4, pc}                 ; 0225311C 1080bde8
	.word    0x02263E78          ; 02253120
	; func pointer -> Sub_0225312C
	.word    0x0225312C          ; 02253124
	; func pointer -> Memcpy_022532DC
	.word    0x022532DC          ; 02253128


Sub_0225312C::
; Contains a loop
; arm at 0x0225312C, 0x1B0 bytes
; calls: Sub_02253338, Sub_0225F1D0, Sub_0226090C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0225312C f0412de9
	bl       TaskGetCurrent           ; 02253130 0298f8eb
	mov      r5, r0                   ; 02253134 0050a0e1
	ldr      r0, [r5, #0x28]          ; 02253138 280095e5
	cmp      r0, #0                   ; 0225313C 000050e3
	beq      .loc_02253150            ; 02253140 0200000a
	subs     r0, r0, #1               ; 02253144 010050e2
	str      r0, [r5, #0x28]          ; 02253148 280085e5
	popne    {r4, r5, r6, r7, r8, pc} ; 0225314C f081bd18
.loc_02253150:
	ldr      r1, [r5, #0x24]          ; 02253150 241095e5
	mvn      r0, #0                   ; 02253154 0000e0e3
	cmp      r1, r0                   ; 02253158 000051e1
	strne    r1, [r5, #0x20]          ; 0225315C 20108515
	strne    r0, [r5, #0x24]          ; 02253160 24008515
	ldr      r2, [r5, #0x20]          ; 02253164 202095e5
	cmp      r2, #0x190               ; 02253168 190e52e3
	bgt      .loc_02253194            ; 0225316C 080000ca
	popge    {r4, r5, r6, r7, r8, pc} ; 02253170 f081bda8
	cmp      r2, #0                   ; 02253174 000052e3
	bgt      .loc_02253184            ; 02253178 010000ca
	beq      .loc_022531CC            ; 0225317C 1200000a
	pop      {r4, r5, r6, r7, r8, pc} ; 02253180 f081bde8
.loc_02253184:
	cmp      r2, #0xc8                ; 02253184 c80052e3
	moveq    r0, #0x190               ; 02253188 190ea003
	streq    r0, [r5, #0x24]          ; 0225318C 24008505
	pop      {r4, r5, r6, r7, r8, pc} ; 02253190 f081bde8
.loc_02253194:
	cmp      r2, #0x258               ; 02253194 960f52e3
	bgt      .loc_022531A4            ; 02253198 010000ca
	beq      .loc_02253214            ; 0225319C 1c00000a
	pop      {r4, r5, r6, r7, r8, pc} ; 022531A0 f081bde8
.loc_022531A4:
	ldr      r1, [pc, #0x120]         ; 022531A4 20119fe5
	cmp      r2, r1                   ; 022531A8 010052e1
	popgt    {r4, r5, r6, r7, r8, pc} ; 022531AC f081bdc8
	sub      r0, r1, #1               ; 022531B0 010041e2
	cmp      r2, r0                   ; 022531B4 000052e1
	poplt    {r4, r5, r6, r7, r8, pc} ; 022531B8 f081bdb8
	popeq    {r4, r5, r6, r7, r8, pc} ; 022531BC f081bd08
	cmp      r2, r1                   ; 022531C0 010052e1
	beq      .loc_022532C0            ; 022531C4 3d00000a
	pop      {r4, r5, r6, r7, r8, pc} ; 022531C8 f081bde8
.loc_022531CC:
	mov      r0, #0xd7                ; 022531CC d700a0e3
	bl       SoundMark                ; 022531D0 2ce3f8eb
	mov      r0, #0xf0                ; 022531D4 f000a0e3
	bl       SoundMark                ; 022531D8 2ae3f8eb
	bl       SoundLoadMarked          ; 022531DC 34e3f8eb
	ldr      r0, [r5, #0x1c]          ; 022531E0 1c0095e5
	tst      r0, #0x40000000          ; 022531E4 010110e3
	orrne    r1, r0, #0x40            ; 022531E8 40108013
	; ptr 0x022624A0
	ldrne    r0, [pc, #0xdc]          ; 022531EC dc009f15
	strne    r1, [r5, #0x1c]          ; 022531F0 1c108515
	; ptr 0x02262488
	ldreq    r0, [pc, #0xd8]          ; 022531F4 d8009f05
	str      r0, [r5, #0x58]          ; 022531F8 580085e5
	mov      r1, r0                   ; 022531FC 0010a0e1
	mov      r0, r5                   ; 02253200 0500a0e1
	bl       Sub_02253338             ; 02253204 4b0000eb
	ldr      r0, [pc, #0xc8]          ; 02253208 c8009fe5
	str      r0, [r5, #0x24]          ; 0225320C 240085e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02253210 f081bde8
.loc_02253214:
	ldr      r0, [r5, #0x50]          ; 02253214 500095e5
	mvn      r7, #0                   ; 02253218 0070e0e3
	cmp      r0, r7                   ; 0225321C 070050e1
	beq      .loc_022532B4            ; 02253220 2300000a
	ldr      r1, [r5, #0x4c]          ; 02253224 4c1095e5
	cmp      r1, r0                   ; 02253228 000051e1
	beq      .loc_022532AC            ; 0225322C 1e00000a
	bl       Sub_0225F1D0             ; 02253230 e62f00eb
	mov      r6, #0                   ; 02253234 0060a0e3
	mov      r8, #0xd7                ; 02253238 d780a0e3
.loc_0225323C:
	add      r1, r5, r6, lsl #3       ; 0225323C 861185e0
	ldr      r0, [r1, #0x30]          ; 02253240 300091e5
	cmp      r0, r7                   ; 02253244 070050e1
	beq      .loc_02253298            ; 02253248 1200000a
	ldr      r0, [r1, #0x2c]          ; 0225324C 2c0091e5
	bl       Sub_0226090C             ; 02253250 ad3500eb
	add      r2, r5, r6, lsl #3       ; 02253254 862185e0
	ldr      r3, [r5, #0x50]          ; 02253258 503095e5
	ldr      r1, [r2, #0x2c]          ; 0225325C 2c1092e5
	mov      r4, r0                   ; 02253260 0040a0e1
	cmp      r3, r1                   ; 02253264 010053e1
	bne      .loc_0225328C            ; 02253268 0700001a
	mov      r0, r8                   ; 0225326C 0800a0e1
	bl       SoundEffectStop          ; 02253270 19e4f8eb
	mov      r0, r8                   ; 02253274 0800a0e1
	bl       SoundEffectPlay          ; 02253278 d5e3f8eb
	add      r0, r5, r6, lsl #3       ; 0225327C 860185e0
	ldr      r0, [r0, #0x30]          ; 02253280 300090e5
	ldr      r1, [r4, #8]             ; 02253284 081094e5
	b        .loc_02253294            ; 02253288 010000ea
.loc_0225328C:
	ldr      r0, [r2, #0x30]          ; 0225328C 300092e5
	ldr      r1, [r4, #0xc]           ; 02253290 0c1094e5
.loc_02253294:
	bl       ObjSetAnim               ; 02253294 19c7f8eb
.loc_02253298:
	add      r6, r6, #1               ; 02253298 016086e2
	cmp      r6, #3                   ; 0225329C 030056e3
	blt      .loc_0225323C            ; 022532A0 e5ffffba
	ldr      r0, [r5, #0x50]          ; 022532A4 500095e5
	str      r0, [r5, #0x4c]          ; 022532A8 4c0085e5
.loc_022532AC:
	mvn      r0, #0                   ; 022532AC 0000e0e3
	str      r0, [r5, #0x50]          ; 022532B0 500085e5
.loc_022532B4:
	mov      r0, #0x190               ; 022532B4 190ea0e3
	str      r0, [r5, #0x24]          ; 022532B8 240085e5
	pop      {r4, r5, r6, r7, r8, pc} ; 022532BC f081bde8
.loc_022532C0:
	mov      r0, r5                   ; 022532C0 0500a0e1
	bl       TaskDelete               ; 022532C4 9397f8eb
	pop      {r4, r5, r6, r7, r8, pc} ; 022532C8 f081bde8
	.word    0x00002710          ; 022532CC
	.word    0x022624A0          ; 022532D0
	.word    0x02262488          ; 022532D4
	.word    0x0000270F          ; 022532D8


Memcpy_022532DC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022532DC, 0x5C bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 022532DC 70402de9
	bl       TaskGetCurrent           ; 022532E0 9697f8eb
	mov      r6, r0                   ; 022532E4 0060a0e1
	ldr      r0, [r6, #0x44]          ; 022532E8 440096e5
	bl       ObjDestroy               ; 022532EC acc6f8eb
	ldr      r0, [r6, #0x48]          ; 022532F0 480096e5
	bl       ObjDestroy               ; 022532F4 aac6f8eb
	mov      r5, #0                   ; 022532F8 0050a0e3
	mvn      r4, #0                   ; 022532FC 0040e0e3
.loc_02253300:
	add      r0, r6, r5, lsl #3       ; 02253300 850186e0
	ldr      r0, [r0, #0x30]          ; 02253304 300090e5
	cmp      r0, r4                   ; 02253308 040050e1
	beq      .loc_02253314            ; 0225330C 0000000a
	bl       ObjDestroy               ; 02253310 a3c6f8eb
.loc_02253314:
	add      r5, r5, #1               ; 02253314 015085e2
	cmp      r5, #3                   ; 02253318 030055e3
	blt      .loc_02253300            ; 0225331C f7ffffba
	bl       SoundFreeLoaded          ; 02253320 fae2f8eb
	ldr      r0, [pc, #8]             ; 02253324 08009fe5
	mov      r1, #0                   ; 02253328 0010a0e3
	str      r1, [r0]                 ; 0225332C 001080e5
	pop      {r4, r5, r6, pc}         ; 02253330 7080bde8
	.word    0x02263E78          ; 02253334


Sub_02253338::
; Contains a loop
; arm at 0x02253338, 0x1D0 bytes
; calls: Sub_0226090C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02253338 f84f2de9
	sub      sp, sp, #0x28            ; 0225333C 28d04de2
	mov      sb, r0                   ; 02253340 0090a0e1
	ldr      r0, [sb, #0x1c]          ; 02253344 1c0099e5
	mov      r8, r1                   ; 02253348 0180a0e1
	tst      r0, #0x40                ; 0225334C 400010e3
	mov      r0, #0x65                ; 02253350 6500a0e3
	str      r0, [sp, #4]             ; 02253354 04008de5
	ldrsh    r2, [r8]                 ; 02253358 f020d8e1
	mov      r1, #8                   ; 0225335C 0810a0e3
	mov      r0, #1                   ; 02253360 0100a0e3
	str      r2, [sp, #0x14]          ; 02253364 14208de5
	mvnne    r7, #0x1f                ; 02253368 1f70e013
	strb     r1, [sp, #0x1c]          ; 0225336C 1c10cde5
	strb     r0, [sp, #0x1d]          ; 02253370 1d00cde5
	ldrsh    r0, [r8, #2]             ; 02253374 f200d8e1
	moveq    r7, #0x20                ; 02253378 2070a003
	mov      r6, #0                   ; 0225337C 0060a0e3
	add      r0, r0, r7               ; 02253380 070080e0
	str      r0, [sp, #8]             ; 02253384 08008de5
	ldrsh    r1, [r8, #4]             ; 02253388 f410d8e1
	ldr      r0, [pc, #0x170]         ; 0225338C 70019fe5
	add      r5, sp, #4               ; 02253390 04508de2
	str      r1, [sp, #0xc]           ; 02253394 0c108de5
	mov      r2, r6                   ; 02253398 0620a0e1
	mov      r3, r6                   ; 0225339C 0630a0e1
	mov      r1, #2                   ; 022533A0 0210a0e3
	str      r5, [sp]                 ; 022533A4 00508de5
	bl       ObjCreate                ; 022533A8 7fc5f8eb
	str      r0, [sb, #0x44]          ; 022533AC 440089e5
	mov      r4, #0x65                ; 022533B0 6540a0e3
	mov      fp, #7                   ; 022533B4 07b0a0e3
	mvn      sl, #0                   ; 022533B8 00a0e0e3
.loc_022533BC:
	add      r0, sb, r6, lsl #3       ; 022533BC 860189e0
	ldr      r0, [r0, #0x2c]          ; 022533C0 2c0090e5
	cmp      r0, sl                   ; 022533C4 0a0050e1
	beq      .loc_02253430            ; 022533C8 1800000a
	bl       Sub_0226090C             ; 022533CC 4e3500eb
	mov      r1, #1                   ; 022533D0 0110a0e3
	strb     r1, [sp, #0x1d]          ; 022533D4 1d10cde5
	str      r4, [sp, #4]             ; 022533D8 04408de5
	strb     fp, [sp, #0x1c]          ; 022533DC 1cb0cde5
	ldr      r0, [r0, #0xc]           ; 022533E0 0c0090e5
	add      r3, r8, r6, lsl #2       ; 022533E4 063188e0
	str      r0, [sp, #0x14]          ; 022533E8 14008de5
	ldrsh    ip, [r8, #2]             ; 022533EC f2c0d8e1
	ldrsh    r2, [r3, #6]             ; 022533F0 f620d3e1
	ldr      r0, [pc, #0x108]         ; 022533F4 08019fe5
	mov      r1, #2                   ; 022533F8 0210a0e3
	add      r2, ip, r2               ; 022533FC 02208ce0
	add      r2, r7, r2               ; 02253400 022087e0
	str      r2, [sp, #8]             ; 02253404 08208de5
	ldrsh    ip, [r3, #8]             ; 02253408 f8c0d3e1
	ldrsh    lr, [r8, #4]             ; 0225340C f4e0d8e1
	mov      r2, #0                   ; 02253410 0020a0e3
	mov      r3, r2                   ; 02253414 0230a0e1
	add      ip, lr, ip               ; 02253418 0cc08ee0
	str      ip, [sp, #0xc]           ; 0225341C 0cc08de5
	str      r5, [sp]                 ; 02253420 00508de5
	bl       ObjCreate                ; 02253424 60c5f8eb
	add      r1, sb, r6, lsl #3       ; 02253428 861189e0
	str      r0, [r1, #0x30]          ; 0225342C 300081e5
.loc_02253430:
	add      r6, r6, #1               ; 02253430 016086e2
	cmp      r6, #3                   ; 02253434 030056e3
	blt      .loc_022533BC            ; 02253438 dfffffba
	mov      r0, #0x65                ; 0225343C 6500a0e3
	str      r0, [sp, #4]             ; 02253440 04008de5
	ldrsh    r2, [r8, #0x12]          ; 02253444 f221d8e1
	mov      r1, #7                   ; 02253448 0710a0e3
	mov      r0, #1                   ; 0225344C 0100a0e3
	str      r2, [sp, #0x14]          ; 02253450 14208de5
	strb     r1, [sp, #0x1c]          ; 02253454 1c10cde5
	strb     r0, [sp, #0x1d]          ; 02253458 1d00cde5
	ldrsh    r1, [r8, #0x14]          ; 0225345C f411d8e1
	ldrsh    r0, [r8, #2]             ; 02253460 f200d8e1
	mov      r4, #0                   ; 02253464 0040a0e3
	mov      r5, #2                   ; 02253468 0250a0e3
	add      r0, r1, r0               ; 0225346C 000081e0
	add      r0, r7, r0               ; 02253470 000087e0
	str      r0, [sp, #8]             ; 02253474 08008de5
	ldrsh    r3, [r8, #0x16]          ; 02253478 f631d8e1
	ldrsh    r2, [r8, #4]             ; 0225347C f420d8e1
	add      r6, sp, #4               ; 02253480 04608de2
	ldr      r0, [pc, #0x78]          ; 02253484 78009fe5
	add      r2, r3, r2               ; 02253488 022083e0
	str      r2, [sp, #0xc]           ; 0225348C 0c208de5
	mov      r1, r5                   ; 02253490 0510a0e1
	mov      r2, r4                   ; 02253494 0420a0e1
	mov      r3, r4                   ; 02253498 0430a0e1
	str      r6, [sp]                 ; 0225349C 00608de5
	bl       ObjCreate                ; 022534A0 41c5f8eb
	ldr      r1, [sb, #0x1c]          ; 022534A4 1c1099e5
	str      r0, [sb, #0x48]          ; 022534A8 480089e5
	tst      r1, #0x20000000          ; 022534AC 020211e3
	addeq    sp, sp, #0x28            ; 022534B0 28d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022534B4 f88fbd08
	ldr      r0, [sb, #0x44]          ; 022534B8 440099e5
	mov      r1, r5                   ; 022534BC 0510a0e1
	bl       ObjFlagsSet              ; 022534C0 efc6f8eb
	ldr      r0, [sb, #0x48]          ; 022534C4 480099e5
	mov      r1, r5                   ; 022534C8 0510a0e1
	bl       ObjFlagsSet              ; 022534CC ecc6f8eb
	mov      r6, r5                   ; 022534D0 0560a0e1
	mvn      r5, #0                   ; 022534D4 0050e0e3
.loc_022534D8:
	add      r0, sb, r4, lsl #3       ; 022534D8 840189e0
	ldr      r0, [r0, #0x30]          ; 022534DC 300090e5
	cmp      r0, r5                   ; 022534E0 050050e1
	beq      .loc_022534F0            ; 022534E4 0100000a
	mov      r1, r6                   ; 022534E8 0610a0e1
	bl       ObjFlagsSet              ; 022534EC e4c6f8eb
.loc_022534F0:
	add      r4, r4, #1               ; 022534F0 014084e2
	cmp      r4, #3                   ; 022534F4 030054e3
	blt      .loc_022534D8            ; 022534F8 f6ffffba
	add      sp, sp, #0x28            ; 022534FC 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02253500 f88fbde8
	.word    0x000009B6          ; 02253504


Sub_02253508::
; Contains a loop
; arm at 0x02253508, 0x1D4 bytes
; calls: Sub_02253BB8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02253508 f0472de9
	ldr      r1, [pc, #0x1c4]         ; 0225350C c4119fe5
	mov      r5, r0                   ; 02253510 0050a0e1
	ldr      r8, [r1]                 ; 02253514 008091e5
	cmp      r8, #0                   ; 02253518 000058e3
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 0225351C f087bd08
	ldr      r0, [r8, #0x1c]          ; 02253520 1c0098e5
	tst      r0, #0x40                ; 02253524 400010e3
	beq      .loc_02253564            ; 02253528 0d00000a
	mov      r4, #1                   ; 0225352C 0140a0e3
	mov      r0, r4                   ; 02253530 0400a0e1
	bl       Sub_02253BB8             ; 02253534 9f0100eb
	cmp      r5, #0                   ; 02253538 000055e3
	ldr      r0, [r8, #0x1c]          ; 0225353C 1c0098e5
	subne    r6, r4, #0x21            ; 02253540 21604412
	bicne    r0, r0, #4               ; 02253544 0400c013
	strne    r0, [r8, #0x1c]          ; 02253548 1c008815
	orreq    r0, r0, #4               ; 0225354C 04008003
	movne    r7, #0                   ; 02253550 0070a013
	moveq    r6, #0                   ; 02253554 0060a003
	streq    r0, [r8, #0x1c]          ; 02253558 1c008805
	subeq    r7, r6, #0x20            ; 0225355C 20704602
	b        .loc_02253594            ; 02253560 0b0000ea
.loc_02253564:
	mov      r7, #0                   ; 02253564 0070a0e3
	mov      r0, r7                   ; 02253568 0700a0e1
	bl       Sub_02253BB8             ; 0225356C 910100eb
	cmp      r5, #0                   ; 02253570 000055e3
	ldr      r0, [r8, #0x1c]          ; 02253574 1c0098e5
	movne    r6, #0x20                ; 02253578 2060a013
	bicne    r0, r0, #4               ; 0225357C 0400c013
	strne    r0, [r8, #0x1c]          ; 02253580 1c008815
	orreq    r0, r0, #4               ; 02253584 04008003
	moveq    r6, r7                   ; 02253588 0760a001
	streq    r0, [r8, #0x1c]          ; 0225358C 1c008805
	moveq    r7, #0x20                ; 02253590 2070a003
.loc_02253594:
	mov      r5, #2                   ; 02253594 0250a0e3
	ldr      r0, [r8, #0x44]          ; 02253598 440098e5
	mov      r1, r5                   ; 0225359C 0510a0e1
	bl       ObjFlagsClear            ; 022535A0 c1c6f8eb
	ldr      r2, [r8, #0x58]          ; 022535A4 582098e5
	ldr      r0, [r8, #0x44]          ; 022535A8 440098e5
	ldrsh    r1, [r2, #2]             ; 022535AC f210d2e1
	ldrsh    r2, [r2, #4]             ; 022535B0 f420d2e1
	add      r1, r1, r6               ; 022535B4 061081e0
	bl       ObjSetPosition           ; 022535B8 29c6f8eb
	ldr      r2, [r8, #0x58]          ; 022535BC 582098e5
	mov      r4, #0x2000              ; 022535C0 024aa0e3
	ldrsh    r1, [r2, #2]             ; 022535C4 f210d2e1
	ldrsh    r2, [r2, #4]             ; 022535C8 f420d2e1
	ldr      r0, [r8, #0x44]          ; 022535CC 440098e5
	mov      r3, r4                   ; 022535D0 0430a0e1
	add      r1, r1, r7               ; 022535D4 071081e0
	bl       ObjMoveTo                ; 022535D8 cfc6f8eb
	ldr      r0, [r8, #0x48]          ; 022535DC 480098e5
	mov      r1, r5                   ; 022535E0 0510a0e1
	bl       ObjFlagsClear            ; 022535E4 b0c6f8eb
	ldr      r2, [r8, #0x58]          ; 022535E8 582098e5
	ldr      r0, [r8, #0x48]          ; 022535EC 480098e5
	ldrsh    r5, [r2, #0x14]          ; 022535F0 f451d2e1
	ldrsh    r1, [r2, #2]             ; 022535F4 f210d2e1
	ldrsh    r3, [r2, #0x16]          ; 022535F8 f631d2e1
	ldrsh    r2, [r2, #4]             ; 022535FC f420d2e1
	add      r1, r5, r1               ; 02253600 011085e0
	add      r1, r6, r1               ; 02253604 011086e0
	add      r2, r3, r2               ; 02253608 022083e0
	bl       ObjSetPosition           ; 0225360C 14c6f8eb
	ldr      r2, [r8, #0x58]          ; 02253610 582098e5
	mov      r3, r4                   ; 02253614 0430a0e1
	ldrsh    r5, [r2, #0x14]          ; 02253618 f451d2e1
	ldrsh    r1, [r2, #2]             ; 0225361C f210d2e1
	ldrsh    r4, [r2, #0x16]          ; 02253620 f641d2e1
	ldrsh    r2, [r2, #4]             ; 02253624 f420d2e1
	add      r1, r5, r1               ; 02253628 011085e0
	ldr      r0, [r8, #0x48]          ; 0225362C 480098e5
	add      r1, r7, r1               ; 02253630 011087e0
	add      r2, r4, r2               ; 02253634 022084e0
	bl       ObjMoveTo                ; 02253638 b7c6f8eb
	mov      r5, #0                   ; 0225363C 0050a0e3
	mov      r4, #2                   ; 02253640 0240a0e3
	mov      sl, #0x2000              ; 02253644 02aaa0e3
	mvn      sb, #0                   ; 02253648 0090e0e3
.loc_0225364C:
	add      r0, r8, r5, lsl #3       ; 0225364C 850188e0
	ldr      r0, [r0, #0x30]          ; 02253650 300090e5
	cmp      r0, sb                   ; 02253654 090050e1
	beq      .loc_022536C8            ; 02253658 1a00000a
	mov      r1, r4                   ; 0225365C 0410a0e1
	bl       ObjFlagsClear            ; 02253660 91c6f8eb
	ldr      r2, [r8, #0x58]          ; 02253664 582098e5
	add      r0, r8, r5, lsl #3       ; 02253668 850188e0
	add      r1, r2, r5, lsl #2       ; 0225366C 051182e0
	ldr      r0, [r0, #0x30]          ; 02253670 300090e5
	ldrsh    ip, [r2, #2]             ; 02253674 f2c0d2e1
	ldrsh    r2, [r2, #4]             ; 02253678 f420d2e1
	ldrsh    r3, [r1, #6]             ; 0225367C f630d1e1
	ldrsh    r1, [r1, #8]             ; 02253680 f810d1e1
	add      r3, ip, r3               ; 02253684 03308ce0
	add      r2, r2, r1               ; 02253688 012082e0
	add      r1, r6, r3               ; 0225368C 031086e0
	bl       ObjSetPosition           ; 02253690 f3c5f8eb
	ldr      r3, [r8, #0x58]          ; 02253694 583098e5
	add      r0, r8, r5, lsl #3       ; 02253698 850188e0
	ldr      r0, [r0, #0x30]          ; 0225369C 300090e5
	ldrsh    r1, [r3, #2]             ; 022536A0 f210d3e1
	add      r2, r3, r5, lsl #2       ; 022536A4 052183e0
	ldrsh    ip, [r3, #4]             ; 022536A8 f4c0d3e1
	ldrsh    lr, [r2, #6]             ; 022536AC f6e0d2e1
	ldrsh    r2, [r2, #8]             ; 022536B0 f820d2e1
	mov      r3, sl                   ; 022536B4 0a30a0e1
	add      r1, r1, lr               ; 022536B8 0e1081e0
	add      r2, ip, r2               ; 022536BC 02208ce0
	add      r1, r7, r1               ; 022536C0 011087e0
	bl       ObjMoveTo                ; 022536C4 94c6f8eb
.loc_022536C8:
	add      r5, r5, #1               ; 022536C8 015085e2
	cmp      r5, #3                   ; 022536CC 030055e3
	blt      .loc_0225364C            ; 022536D0 ddffffba
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 022536D4 f087bde8
	.word    0x02263E78          ; 022536D8


Sub_022536DC::
; Leaf function (calls nothing)
; arm at 0x022536DC, 0x34 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 022536DC 10402de9
	ldr      r0, [pc, #0x24]          ; 022536E0 24009fe5
	mov      r4, #0                   ; 022536E4 0040a0e3
	ldr      r0, [r0]                 ; 022536E8 000090e5
	cmp      r0, #0                   ; 022536EC 000050e3
	beq      .loc_02253704            ; 022536F0 0300000a
	ldr      r0, [r0, #0x44]          ; 022536F4 440090e5
	bl       ObjGetFlags              ; 022536F8 76c6f8eb
	tst      r0, #0x30                ; 022536FC 300010e3
	moveq    r4, #1                   ; 02253700 0140a003
.loc_02253704:
	mov      r0, r4                   ; 02253704 0400a0e1
	pop      {r4, pc}                 ; 02253708 1080bde8
	.word    0x02263E78          ; 0225370C


Memcpy_02253710::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02253710, 0x74 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02253710 f8402de9
	ldr      r0, [pc, #0x64]          ; 02253714 64009fe5
	ldr      r4, [r0]                 ; 02253718 004090e5
	cmp      r4, #0                   ; 0225371C 000054e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02253720 f880bd08
	mov      r5, #2                   ; 02253724 0250a0e3
	ldr      r0, [r4, #0x44]          ; 02253728 440094e5
	mov      r1, r5                   ; 0225372C 0510a0e1
	bl       ObjFlagsClear            ; 02253730 5dc6f8eb
	ldr      r0, [r4, #0x48]          ; 02253734 480094e5
	mov      r1, r5                   ; 02253738 0510a0e1
	bl       ObjFlagsClear            ; 0225373C 5ac6f8eb
	mov      r6, r5                   ; 02253740 0560a0e1
	mov      r7, #0                   ; 02253744 0070a0e3
	mvn      r5, #0                   ; 02253748 0050e0e3
.loc_0225374C:
	add      r0, r4, r7, lsl #3       ; 0225374C 870184e0
	ldr      r0, [r0, #0x30]          ; 02253750 300090e5
	cmp      r0, r5                   ; 02253754 050050e1
	beq      .loc_02253764            ; 02253758 0100000a
	mov      r1, r6                   ; 0225375C 0610a0e1
	bl       ObjFlagsClear            ; 02253760 51c6f8eb
.loc_02253764:
	add      r7, r7, #1               ; 02253764 017087e2
	cmp      r7, #3                   ; 02253768 030057e3
	blt      .loc_0225374C            ; 0225376C f6ffffba
	ldr      r0, [r4, #0x1c]          ; 02253770 1c0094e5
	orr      r0, r0, #4               ; 02253774 040080e3
	str      r0, [r4, #0x1c]          ; 02253778 1c0084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0225377C f880bde8
	.word    0x02263E78          ; 02253780


Memcpy_02253784::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02253784, 0x74 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02253784 f8402de9
	ldr      r0, [pc, #0x64]          ; 02253788 64009fe5
	ldr      r4, [r0]                 ; 0225378C 004090e5
	cmp      r4, #0                   ; 02253790 000054e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02253794 f880bd08
	mov      r5, #2                   ; 02253798 0250a0e3
	ldr      r0, [r4, #0x44]          ; 0225379C 440094e5
	mov      r1, r5                   ; 022537A0 0510a0e1
	bl       ObjFlagsSet              ; 022537A4 36c6f8eb
	ldr      r0, [r4, #0x48]          ; 022537A8 480094e5
	mov      r1, r5                   ; 022537AC 0510a0e1
	bl       ObjFlagsSet              ; 022537B0 33c6f8eb
	mov      r6, r5                   ; 022537B4 0560a0e1
	mov      r7, #0                   ; 022537B8 0070a0e3
	mvn      r5, #0                   ; 022537BC 0050e0e3
.loc_022537C0:
	add      r0, r4, r7, lsl #3       ; 022537C0 870184e0
	ldr      r0, [r0, #0x30]          ; 022537C4 300090e5
	cmp      r0, r5                   ; 022537C8 050050e1
	beq      .loc_022537D8            ; 022537CC 0100000a
	mov      r1, r6                   ; 022537D0 0610a0e1
	bl       ObjFlagsSet              ; 022537D4 2ac6f8eb
.loc_022537D8:
	add      r7, r7, #1               ; 022537D8 017087e2
	cmp      r7, #3                   ; 022537DC 030057e3
	blt      .loc_022537C0            ; 022537E0 f6ffffba
	ldr      r0, [r4, #0x1c]          ; 022537E4 1c0094e5
	orr      r0, r0, #4               ; 022537E8 040080e3
	str      r0, [r4, #0x1c]          ; 022537EC 1c0084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 022537F0 f880bde8
	.word    0x02263E78          ; 022537F4


Sub_022537F8::
; Leaf function (calls nothing)
; arm at 0x022537F8, 0x20 bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 022537F8 10009fe5
	ldr      r1, [r0]                 ; 022537FC 001090e5
	cmp      r1, #0                   ; 02253800 000051e3
	ldrne    r0, [pc, #8]             ; 02253804 08009f15
	strne    r0, [r1, #0x24]          ; 02253808 24008115
	bx       lr                       ; 0225380C 1eff2fe1
	.word    0x02263E78          ; 02253810
	.word    0x00002710          ; 02253814


Sub_02253818::
; Leaf function (calls nothing)
; arm at 0x02253818, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02253818 10009fe5
	ldr      r0, [r0]                 ; 0225381C 000090e5
	cmp      r0, #0                   ; 02253820 000050e3
	moveq    r0, #1                   ; 02253824 0100a003
	movne    r0, #0                   ; 02253828 0000a013
	bx       lr                       ; 0225382C 1eff2fe1
	.word    0x02263E78          ; 02253830


Sub_02253834::
; Leaf function (calls nothing)
; arm at 0x02253834, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02253834 10009fe5
	ldr      r1, [r0]                 ; 02253838 001090e5
	cmp      r1, #0                   ; 0225383C 000051e3
	movne    r0, #0x190               ; 02253840 190ea013
	strne    r0, [r1, #0x24]          ; 02253844 24008115
	bx       lr                       ; 02253848 1eff2fe1
	.word    0x02263E78          ; 0225384C


Sub_02253850::
; Leaf function (calls nothing)
; arm at 0x02253850, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x20]          ; 02253850 20009fe5
	ldr      r0, [r0]                 ; 02253854 000090e5
	cmp      r0, #0                   ; 02253858 000050e3
	moveq    r0, #1                   ; 0225385C 0100a003
	bxeq     lr                       ; 02253860 1eff2f01
	ldr      r0, [r0, #0x20]          ; 02253864 200090e5
	cmp      r0, #0x190               ; 02253868 190e50e3
	moveq    r0, #1                   ; 0225386C 0100a003
	movne    r0, #0                   ; 02253870 0000a013
	bx       lr                       ; 02253874 1eff2fe1
	.word    0x02263E78          ; 02253878


Sub_0225387C::
; Leaf function (calls nothing)
; arm at 0x0225387C, 0x6C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0225387C f0412de9
	ldr      r0, [pc, #0x5c]          ; 02253880 5c009fe5
	mov      r4, #0                   ; 02253884 0040a0e3
	ldr      r6, [r0]                 ; 02253888 006090e5
	cmp      r6, #0                   ; 0225388C 000056e3
	beq      .loc_022538DC            ; 02253890 1100000a
	bl       TouchGetX                ; 02253894 c59ef8eb
	mov      r5, r0                   ; 02253898 0050a0e1
	bl       TouchGetY                ; 0225389C c79ef8eb
	ldr      r7, [r6, #0x48]          ; 022538A0 487096e5
	sub      r1, r4, #1               ; 022538A4 011044e2
	mov      r8, #1                   ; 022538A8 0180a0e3
	cmp      r7, r1                   ; 022538AC 010057e1
	moveq    r8, r4                   ; 022538B0 0480a001
	mov      r6, r0                   ; 022538B4 0060a0e1
	bl       Thunk_0207B370           ; 022538B8 ac9ef8eb
	tst      r8, r0                   ; 022538BC 000018e1
	beq      .loc_022538DC            ; 022538C0 0500000a
	mov      r0, r7                   ; 022538C4 0700a0e1
	mov      r1, r5                   ; 022538C8 0510a0e1
	mov      r2, r6                   ; 022538CC 0620a0e1
	bl       CacheMpu_020852CC        ; 022538D0 7dc6f8eb
	cmp      r0, #0                   ; 022538D4 000050e3
	movne    r4, #1                   ; 022538D8 0140a013
.loc_022538DC:
	mov      r0, r4                   ; 022538DC 0400a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 022538E0 f081bde8
	.word    0x02263E78          ; 022538E4


Sub_022538E8::
; Leaf function (calls nothing)
; arm at 0x022538E8, 0x54 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 022538E8 70402de9
	ldr      r0, [pc, #0x44]          ; 022538EC 44009fe5
	mov      r5, #0                   ; 022538F0 0050a0e3
	ldr      r6, [r0]                 ; 022538F4 006090e5
	cmp      r6, #0                   ; 022538F8 000056e3
	beq      .loc_02253930            ; 022538FC 0b00000a
	bl       TouchGetX                ; 02253900 aa9ef8eb
	mov      r4, r0                   ; 02253904 0040a0e1
	bl       TouchGetY                ; 02253908 ac9ef8eb
	mov      r2, r0                   ; 0225390C 0020a0e1
	ldr      r0, [r6, #0x44]          ; 02253910 440096e5
	sub      r1, r5, #1               ; 02253914 011045e2
	cmp      r0, r1                   ; 02253918 010050e1
	beq      .loc_02253930            ; 0225391C 0300000a
	mov      r1, r4                   ; 02253920 0410a0e1
	bl       CacheMpu_020852CC        ; 02253924 68c6f8eb
	cmp      r0, #0                   ; 02253928 000050e3
	movne    r5, #1                   ; 0225392C 0150a013
.loc_02253930:
	mov      r0, r5                   ; 02253930 0500a0e1
	pop      {r4, r5, r6, pc}         ; 02253934 7080bde8
	.word    0x02263E78          ; 02253938


Memcpy_0225393C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225393C, 0x78 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0225393C f0412de9
	ldr      r0, [pc, #0x68]          ; 02253940 68009fe5
	mvn      r4, #0                   ; 02253944 0040e0e3
	ldr      r8, [r0]                 ; 02253948 008090e5
	cmp      r8, #0                   ; 0225394C 000058e3
	beq      .loc_022539A8            ; 02253950 1400000a
	bl       TouchGetX                ; 02253954 959ef8eb
	mov      r7, r0                   ; 02253958 0070a0e1
	bl       TouchGetY                ; 0225395C 979ef8eb
	mov      r6, r0                   ; 02253960 0060a0e1
	bl       Thunk_0207B370           ; 02253964 819ef8eb
	cmp      r0, #0                   ; 02253968 000050e3
	beq      .loc_022539A8            ; 0225396C 0d00000a
	mov      r5, #0                   ; 02253970 0050a0e3
.loc_02253974:
	add      r0, r8, r5, lsl #3       ; 02253974 850188e0
	ldr      r0, [r0, #0x30]          ; 02253978 300090e5
	cmp      r0, r4                   ; 0225397C 040050e1
	beq      .loc_0225399C            ; 02253980 0500000a
	mov      r1, r7                   ; 02253984 0710a0e1
	mov      r2, r6                   ; 02253988 0620a0e1
	bl       CacheMpu_020852CC        ; 0225398C 4ec6f8eb
	cmp      r0, #0                   ; 02253990 000050e3
	movne    r4, r5                   ; 02253994 0540a011
	bne      .loc_022539A8            ; 02253998 0200001a
.loc_0225399C:
	add      r5, r5, #1               ; 0225399C 015085e2
	cmp      r5, #3                   ; 022539A0 030055e3
	blt      .loc_02253974            ; 022539A4 f2ffffba
.loc_022539A8:
	mov      r0, r4                   ; 022539A8 0400a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 022539AC f081bde8
	.word    0x02263E78          ; 022539B0


Sub_022539B4::
; General logic (not yet identified)
; arm at 0x022539B4, 0x48 bytes
; calls: Memcpy_022539FC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 022539B4 10402de9
	ldr      r1, [pc, #0x38]          ; 022539B8 38109fe5
	ldr      r1, [r1]                 ; 022539BC 001091e5
	cmp      r1, #0                   ; 022539C0 000051e3
	popeq    {r4, pc}                 ; 022539C4 1080bd08
	add      r0, r1, r0, lsl #3       ; 022539C8 800181e0
	ldr      r0, [r0, #0x2c]          ; 022539CC 2c0090e5
	cmn      r0, #1                   ; 022539D0 010070e3
	beq      .loc_022539E0            ; 022539D4 0100000a
	bl       Memcpy_022539FC          ; 022539D8 070000eb
	pop      {r4, pc}                 ; 022539DC 1080bde8
.loc_022539E0:
	mov      r4, #3                   ; 022539E0 0340a0e3
	mov      r0, r4                   ; 022539E4 0400a0e1
	bl       SoundEffectStop          ; 022539E8 3be2f8eb
	mov      r0, r4                   ; 022539EC 0400a0e1
	bl       SoundEffectPlay          ; 022539F0 f7e1f8eb
	pop      {r4, pc}                 ; 022539F4 1080bde8
	.word    0x02263E78          ; 022539F8


Memcpy_022539FC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022539FC, 0x44 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x38]          ; 022539FC 38109fe5
	ldr      r3, [r1]                 ; 02253A00 003091e5
	cmp      r3, #0                   ; 02253A04 000053e3
	bxeq     lr                       ; 02253A08 1eff2f01
	mov      r2, #0                   ; 02253A0C 0020a0e3
.loc_02253A10:
	add      r1, r3, r2, lsl #3       ; 02253A10 821183e0
	ldr      r1, [r1, #0x2c]          ; 02253A14 2c1091e5
	cmp      r0, r1                   ; 02253A18 010050e1
	strne    r0, [r3, #0x50]          ; 02253A1C 50008315
	movne    r0, #0x258               ; 02253A20 960fa013
	strne    r0, [r3, #0x24]          ; 02253A24 24008315
	bxne     lr                       ; 02253A28 1eff2f11
	add      r2, r2, #1               ; 02253A2C 012082e2
	cmp      r2, #3                   ; 02253A30 030052e3
	blt      .loc_02253A10            ; 02253A34 f5ffffba
	bx       lr                       ; 02253A38 1eff2fe1
	.word    0x02263E78          ; 02253A3C


Sub_02253A40::
; Contains a loop
; arm at 0x02253A40, 0x128 bytes
; calls: Sub_02260920, Sub_0226090C
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02253A40 f8402de9
	sub      sp, sp, #0x30            ; 02253A44 30d04de2
	ldr      r2, [pc, #0x110]         ; 02253A48 10219fe5
	mov      r7, r1                   ; 02253A4C 0170a0e1
	ldr      r6, [r2]                 ; 02253A50 006092e5
	cmp      r6, #0                   ; 02253A54 000056e3
	addeq    sp, sp, #0x30            ; 02253A58 30d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 02253A5C f880bd08
	bl       Sub_02260920             ; 02253A60 ae3300eb
	mov      r5, r0                   ; 02253A64 0050a0e1
	mvn      r0, #0                   ; 02253A68 0000e0e3
	cmp      r5, r0                   ; 02253A6C 000055e1
	addeq    sp, sp, #0x30            ; 02253A70 30d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 02253A74 f880bd08
	cmp      r7, r0                   ; 02253A78 000057e1
	bne      .loc_02253AA4            ; 02253A7C 0800001a
	mov      r2, #0                   ; 02253A80 0020a0e3
.loc_02253A84:
	add      r1, r6, r2, lsl #3       ; 02253A84 821186e0
	ldr      r1, [r1, #0x2c]          ; 02253A88 2c1091e5
	cmp      r1, r0                   ; 02253A8C 000051e1
	moveq    r7, r2                   ; 02253A90 0270a001
	beq      .loc_02253AA4            ; 02253A94 0200000a
	add      r2, r2, #1               ; 02253A98 012082e2
	cmp      r2, #3                   ; 02253A9C 030052e3
	blt      .loc_02253A84            ; 02253AA0 f7ffffba
.loc_02253AA4:
	mov      r0, r5                   ; 02253AA4 0500a0e1
	bl       Sub_0226090C             ; 02253AA8 973300eb
	add      r1, r6, r7, lsl #3       ; 02253AAC 871186e0
	mov      r4, r0                   ; 02253AB0 0040a0e1
	ldr      r0, [r1, #0x30]          ; 02253AB4 300091e5
	cmn      r0, #1                   ; 02253AB8 010070e3
	bne      .loc_02253B48            ; 02253ABC 2100001a
	ldr      r0, [r6, #0x44]          ; 02253AC0 440096e5
	add      r1, sp, #8               ; 02253AC4 08108de2
	add      r2, sp, #4               ; 02253AC8 04208de2
	bl       ObjGetPosition           ; 02253ACC f0c4f8eb
	mov      r2, #0x65                ; 02253AD0 6520a0e3
	mov      r1, #7                   ; 02253AD4 0710a0e3
	mov      r0, #1                   ; 02253AD8 0100a0e3
	str      r2, [sp, #0xc]           ; 02253ADC 0c208de5
	strb     r1, [sp, #0x24]          ; 02253AE0 2410cde5
	strb     r0, [sp, #0x25]          ; 02253AE4 2500cde5
	ldr      r0, [r4, #0xc]           ; 02253AE8 0c0094e5
	ldr      r1, [sp, #8]             ; 02253AEC 08109de5
	str      r0, [sp, #0x1c]          ; 02253AF0 1c008de5
	ldr      r0, [r6, #0x58]          ; 02253AF4 580096e5
	mov      r2, #0                   ; 02253AF8 0020a0e3
	add      r0, r0, r7, lsl #2       ; 02253AFC 070180e0
	ldrsh    r0, [r0, #6]             ; 02253B00 f600d0e1
	ldr      lr, [sp, #4]             ; 02253B04 04e09de5
	add      r4, sp, #0xc             ; 02253B08 0c408de2
	add      r0, r1, r0               ; 02253B0C 000081e0
	str      r0, [sp, #0x10]          ; 02253B10 10008de5
	ldr      r1, [r6, #0x58]          ; 02253B14 581096e5
	ldr      r0, [pc, #0x44]          ; 02253B18 44009fe5
	add      r1, r1, r7, lsl #2       ; 02253B1C 071181e0
	ldrsh    ip, [r1, #8]             ; 02253B20 f8c0d1e1
	mov      r3, r2                   ; 02253B24 0230a0e1
	mov      r1, #2                   ; 02253B28 0210a0e3
	add      ip, lr, ip               ; 02253B2C 0cc08ee0
	str      ip, [sp, #0x14]          ; 02253B30 14c08de5
	str      r4, [sp]                 ; 02253B34 00408de5
	bl       ObjCreate                ; 02253B38 9bc3f8eb
	add      r1, r6, r7, lsl #3       ; 02253B3C 871186e0
	str      r0, [r1, #0x30]          ; 02253B40 300081e5
	b        .loc_02253B50            ; 02253B44 010000ea
.loc_02253B48:
	ldr      r1, [r4, #0xc]           ; 02253B48 0c1094e5
	bl       ObjSetAnim               ; 02253B4C ebc4f8eb
.loc_02253B50:
	add      r0, r6, r7, lsl #3       ; 02253B50 870186e0
	str      r5, [r0, #0x2c]          ; 02253B54 2c5080e5
	add      sp, sp, #0x30            ; 02253B58 30d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02253B5C f880bde8
	.word    0x02263E78          ; 02253B60
	.word    0x000009B6          ; 02253B64


Memcpy_02253B68::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02253B68, 0x50 bytes, class: memcpy
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02253B68 70402de9
	ldr      r0, [pc, #0x40]          ; 02253B6C 40009fe5
	ldr      r6, [r0]                 ; 02253B70 006090e5
	cmp      r6, #0                   ; 02253B74 000056e3
	popeq    {r4, r5, r6, pc}         ; 02253B78 7080bd08
	mov      r5, #0                   ; 02253B7C 0050a0e3
	mvn      r4, #0                   ; 02253B80 0040e0e3
.loc_02253B84:
	add      r0, r6, r5, lsl #3       ; 02253B84 850186e0
	ldr      r0, [r0, #0x30]          ; 02253B88 300090e5
	cmp      r0, r4                   ; 02253B8C 040050e1
	beq      .loc_02253BA4            ; 02253B90 0300000a
	bl       ObjDestroy               ; 02253B94 82c4f8eb
	add      r0, r6, r5, lsl #3       ; 02253B98 850186e0
	str      r4, [r0, #0x2c]          ; 02253B9C 2c4080e5
	str      r4, [r0, #0x30]          ; 02253BA0 304080e5
.loc_02253BA4:
	add      r5, r5, #1               ; 02253BA4 015085e2
	cmp      r5, #3                   ; 02253BA8 030055e3
	blt      .loc_02253B84            ; 02253BAC f4ffffba
	pop      {r4, r5, r6, pc}         ; 02253BB0 7080bde8
	.word    0x02263E78          ; 02253BB4


Sub_02253BB8::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02253BB8, 0x108 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02253BB8 f8402de9
	ldr      r1, [pc, #0xf0]          ; 02253BBC f0109fe5
	mov      r6, r0                   ; 02253BC0 0060a0e1
	ldr      r5, [r1]                 ; 02253BC4 005091e5
	cmp      r5, #0                   ; 02253BC8 000055e3
	beq      .loc_02253CAC            ; 02253BCC 3600000a
	cmn      r6, #1                   ; 02253BD0 010076e3
	bne      .loc_02253BF8            ; 02253BD4 0700001a
	ldr      r0, [r5, #0x1c]          ; 02253BD8 1c0095e5
	tst      r0, #0x40                ; 02253BDC 400010e3
	bicne    r0, r0, #0x40            ; 02253BE0 4000c013
	strne    r0, [r5, #0x1c]          ; 02253BE4 1c008515
	movne    r6, #0                   ; 02253BE8 0060a013
	orreq    r0, r0, #0x40            ; 02253BEC 40008003
	streq    r0, [r5, #0x1c]          ; 02253BF0 1c008505
	moveq    r6, #1                   ; 02253BF4 0160a003
.loc_02253BF8:
	cmp      r6, #0                   ; 02253BF8 000056e3
	mov      r0, #0x9b                ; 02253BFC 9b00a0e3
	bne      .loc_02253C10            ; 02253C00 0200001a
	bl       EventFlagClear           ; 02253C04 2465f9eb
	; ptr 0x02262488
	ldr      r0, [pc, #0xa8]          ; 02253C08 a8009fe5
	b        .loc_02253C18            ; 02253C0C 010000ea
.loc_02253C10:
	bl       EventFlagSet             ; 02253C10 1165f9eb
	; ptr 0x022624A0
	ldr      r0, [pc, #0xa0]          ; 02253C14 a0009fe5
.loc_02253C18:
	str      r0, [r5, #0x58]          ; 02253C18 580085e5
	mov      r2, r0                   ; 02253C1C 0020a0e1
	ldrsh    r1, [r2, #2]             ; 02253C20 f210d2e1
	ldrsh    r2, [r2, #4]             ; 02253C24 f420d2e1
	ldr      r0, [r5, #0x44]          ; 02253C28 440095e5
	bl       ObjSetPosition           ; 02253C2C 8cc4f8eb
	ldr      r1, [r5, #0x58]          ; 02253C30 581095e5
	ldr      r0, [r5, #0x44]          ; 02253C34 440095e5
	ldrsh    r1, [r1]                 ; 02253C38 f010d1e1
	bl       ObjSetAnim               ; 02253C3C afc4f8eb
	ldr      r2, [r5, #0x58]          ; 02253C40 582095e5
	ldr      r0, [r5, #0x48]          ; 02253C44 480095e5
	ldrsh    r1, [r2, #2]             ; 02253C48 f210d2e1
	ldrsh    r2, [r2, #4]             ; 02253C4C f420d2e1
	bl       ObjSetPosition           ; 02253C50 83c4f8eb
	ldr      r1, [r5, #0x58]          ; 02253C54 581095e5
	ldr      r0, [r5, #0x48]          ; 02253C58 480095e5
	ldrsh    r1, [r1, #0x12]          ; 02253C5C f211d1e1
	bl       ObjSetAnim               ; 02253C60 a6c4f8eb
	mov      r4, #0                   ; 02253C64 0040a0e3
	mvn      r7, #0                   ; 02253C68 0070e0e3
.loc_02253C6C:
	add      r0, r5, r4, lsl #3       ; 02253C6C 840185e0
	ldr      r0, [r0, #0x30]          ; 02253C70 300090e5
	cmp      r0, r7                   ; 02253C74 070050e1
	beq      .loc_02253CA0            ; 02253C78 0800000a
	ldr      r3, [r5, #0x58]          ; 02253C7C 583095e5
	add      r2, r3, r4, lsl #2       ; 02253C80 042183e0
	ldrsh    ip, [r3, #2]             ; 02253C84 f2c0d3e1
	ldrsh    r1, [r2, #6]             ; 02253C88 f610d2e1
	ldrsh    r3, [r3, #4]             ; 02253C8C f430d3e1
	ldrsh    r2, [r2, #8]             ; 02253C90 f820d2e1
	add      r1, ip, r1               ; 02253C94 01108ce0
	add      r2, r3, r2               ; 02253C98 022083e0
	bl       ObjSetPosition           ; 02253C9C 70c4f8eb
.loc_02253CA0:
	add      r4, r4, #1               ; 02253CA0 014084e2
	cmp      r4, #3                   ; 02253CA4 030054e3
	blt      .loc_02253C6C            ; 02253CA8 efffffba
.loc_02253CAC:
	mov      r0, r6                   ; 02253CAC 0600a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02253CB0 f880bde8
	.word    0x02263E78          ; 02253CB4
	.word    0x02262488          ; 02253CB8
	.word    0x022624A0          ; 02253CBC


Sub_02253CC0::
; Leaf function (calls nothing)
; arm at 0x02253CC0, 0x68 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02253CC0 70402de9
	ldr      r4, [pc, #0x50]          ; 02253CC4 50409fe5
	mov      r6, r0                   ; 02253CC8 0060a0e1
	ldr      r0, [r4, #0x10]          ; 02253CCC 100094e5
	mov      r5, r1                   ; 02253CD0 0150a0e1
	cmp      r0, #0                   ; 02253CD4 000050e3
	popne    {r4, r5, r6, pc}         ; 02253CD8 7080bd18
	; func pointer
	ldr      r0, [pc, #0x3c]          ; 02253CDC 3c009fe5
	mov      r1, #0x200               ; 02253CE0 021ca0e3
	bl       TaskCreate               ; 02253CE4 d094f8eb
	; func pointer
	ldr      r1, [pc, #0x34]          ; 02253CE8 34109fe5
	mov      r2, #0                   ; 02253CEC 0020a0e3
	str      r1, [r0, #0x10]          ; 02253CF0 101080e5
	str      r2, [r0, #0x1c]          ; 02253CF4 1c2080e5
	sub      r1, r2, #1               ; 02253CF8 011042e2
	str      r1, [r0, #0x20]          ; 02253CFC 201080e5
	str      r6, [r0, #0x34]          ; 02253D00 346080e5
	str      r5, [r0, #0x38]          ; 02253D04 385080e5
	str      r2, [r0, #0x30]          ; 02253D08 302080e5
	str      r2, [r0, #0x40]          ; 02253D0C 402080e5
	str      r2, [r0, #0x28]          ; 02253D10 282080e5
	str      r0, [r4, #0x10]          ; 02253D14 100084e5
	pop      {r4, r5, r6, pc}         ; 02253D18 7080bde8
	.word    0x02263E7C          ; 02253D1C
	; func pointer -> Sub_02253D28
	.word    0x02253D28          ; 02253D20
	; func pointer -> Sub_022540EC
	.word    0x022540EC          ; 02253D24


Sub_02253D28::
; General logic (not yet identified)
; arm at 0x02253D28, 0x29C bytes
; calls: Sub_0225C7D8, Power_0225C888, Sub_0225468C, Sub_02256564, Sub_02254B8C, Sub_02254BAC, Sub_0225B6B8, Sub_0225E998 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02253D28 38402de9
	bl       TaskGetCurrent           ; 02253D2C 0395f8eb
	mov      r4, r0                   ; 02253D30 0040a0e1
	ldr      r0, [r4, #0x28]          ; 02253D34 280094e5
	cmp      r0, #0                   ; 02253D38 000050e3
	beq      .loc_02253D54            ; 02253D3C 0400000a
	mov      r5, #0                   ; 02253D40 0050a0e3
	mov      r1, r5                   ; 02253D44 0510a0e1
	bl       Sub_0225C7D8             ; 02253D48 a22200eb
	str      r0, [r4, #0x40]          ; 02253D4C 400084e5
	str      r5, [r4, #0x28]          ; 02253D50 285084e5
.loc_02253D54:
	ldr      r0, [r4, #0x40]          ; 02253D54 400094e5
	cmp      r0, #0                   ; 02253D58 000050e3
	beq      .loc_02253D74            ; 02253D5C 0400000a
	bl       Power_0225C888           ; 02253D60 c82200eb
	cmp      r0, #0                   ; 02253D64 000050e3
	moveq    r0, #0                   ; 02253D68 0000a003
	streq    r0, [r4, #0x40]          ; 02253D6C 40008405
	pop      {r3, r4, r5, pc}         ; 02253D70 3880bde8
.loc_02253D74:
	ldr      r0, [r4, #0x30]          ; 02253D74 300094e5
	cmp      r0, #0                   ; 02253D78 000050e3
	beq      .loc_02253D90            ; 02253D7C 0300000a
	sub      r0, r0, #1               ; 02253D80 010040e2
	str      r0, [r4, #0x30]          ; 02253D84 300084e5
	cmp      r0, #0                   ; 02253D88 000050e3
	popgt    {r3, r4, r5, pc}         ; 02253D8C 3880bdc8
.loc_02253D90:
	ldr      r1, [r4, #0x20]          ; 02253D90 201094e5
	mvn      r0, #0                   ; 02253D94 0000e0e3
	cmp      r1, r0                   ; 02253D98 000051e1
	strne    r1, [r4, #0x1c]          ; 02253D9C 1c108415
	strne    r0, [r4, #0x20]          ; 02253DA0 20008415
	ldr      r2, [r4, #0x1c]          ; 02253DA4 1c2094e5
	cmp      r2, #0x320               ; 02253DA8 320e52e3
	bgt      .loc_02253DFC            ; 02253DAC 120000ca
	bge      .loc_02253F24            ; 02253DB0 5b0000aa
	ldr      r1, [pc, #0x1e8]         ; 02253DB4 e8119fe5
	cmp      r2, r1                   ; 02253DB8 010052e1
	bgt      .loc_02253DF0            ; 02253DBC 0b0000ca
	cmp      r2, #0x190               ; 02253DC0 190e52e3
	blt      .loc_02253DE4            ; 02253DC4 060000ba
	beq      .loc_02253EA0            ; 02253DC8 3400000a
	sub      r0, r1, #1               ; 02253DCC 010041e2
	cmp      r2, r0                   ; 02253DD0 000052e1
	beq      .loc_02253EB8            ; 02253DD4 3700000a
	cmp      r2, r1                   ; 02253DD8 010052e1
	beq      .loc_02253ECC            ; 02253DDC 3a00000a
	pop      {r3, r4, r5, pc}         ; 02253DE0 3880bde8
.loc_02253DE4:
	cmp      r2, #0                   ; 02253DE4 000052e3
	beq      .loc_02253E3C            ; 02253DE8 1300000a
	pop      {r3, r4, r5, pc}         ; 02253DEC 3880bde8
.loc_02253DF0:
	cmp      r2, #0x258               ; 02253DF0 960f52e3
	beq      .loc_02253EE0            ; 02253DF4 3900000a
	pop      {r3, r4, r5, pc}         ; 02253DF8 3880bde8
.loc_02253DFC:
	ldr      r1, [pc, #0x1a4]         ; 02253DFC a4119fe5
	cmp      r2, r1                   ; 02253E00 010052e1
	bgt      .loc_02253E18            ; 02253E04 030000ca
	bge      .loc_02253F58            ; 02253E08 520000aa
	cmp      r2, #0x3e8               ; 02253E0C fa0f52e3
	beq      .loc_02253F40            ; 02253E10 4a00000a
	pop      {r3, r4, r5, pc}         ; 02253E14 3880bde8
.loc_02253E18:
	add      r0, r1, #1               ; 02253E18 010081e2
	cmp      r2, r0                   ; 02253E1C 000052e1
	bgt      .loc_02253E2C            ; 02253E20 010000ca
	beq      .loc_02253F70            ; 02253E24 5100000a
	pop      {r3, r4, r5, pc}         ; 02253E28 3880bde8
.loc_02253E2C:
	ldr      r0, [pc, #0x178]         ; 02253E2C 78019fe5
	cmp      r2, r0                   ; 02253E30 000052e1
	beq      .loc_02253F98            ; 02253E34 5700000a
	pop      {r3, r4, r5, pc}         ; 02253E38 3880bde8
.loc_02253E3C:
	mov      r0, #0                   ; 02253E3C 0000a0e3
	bl       Sub_0225468C             ; 02253E40 110200eb
	ldr      r0, [r4, #0x38]          ; 02253E44 380094e5
	cmp      r0, #0                   ; 02253E48 000050e3
	moveq    r0, #0xc8                ; 02253E4C c800a003
	streq    r0, [r4, #0x20]          ; 02253E50 20008405
	popeq    {r3, r4, r5, pc}         ; 02253E54 3880bd08
	cmp      r0, #1                   ; 02253E58 010050e3
	moveq    r0, #0x190               ; 02253E5C 190ea003
	streq    r0, [r4, #0x20]          ; 02253E60 20008405
	popeq    {r3, r4, r5, pc}         ; 02253E64 3880bd08
	cmp      r0, #2                   ; 02253E68 020050e3
	moveq    r0, #0x258               ; 02253E6C 960fa003
	streq    r0, [r4, #0x20]          ; 02253E70 20008405
	popeq    {r3, r4, r5, pc}         ; 02253E74 3880bd08
	cmp      r0, #3                   ; 02253E78 030050e3
	bne      .loc_02253E90            ; 02253E7C 0300001a
	bl       Sub_02256564             ; 02253E80 b70900eb
	mov      r0, #0x320               ; 02253E84 320ea0e3
	str      r0, [r4, #0x20]          ; 02253E88 200084e5
	pop      {r3, r4, r5, pc}         ; 02253E8C 3880bde8
.loc_02253E90:
	cmp      r0, #4                   ; 02253E90 040050e3
	moveq    r0, #0x3e8               ; 02253E94 fa0fa003
	streq    r0, [r4, #0x20]          ; 02253E98 20008405
	pop      {r3, r4, r5, pc}         ; 02253E9C 3880bde8
.loc_02253EA0:
	; ptr 0x02263124
	ldr      r0, [pc, #0x108]         ; 02253EA0 08019fe5
	str      r0, [r4, #0x28]          ; 02253EA4 280084e5
	ldr      r0, [r4, #0x1c]          ; 02253EA8 1c0094e5
	add      r0, r0, #1               ; 02253EAC 010080e2
	str      r0, [r4, #0x20]          ; 02253EB0 200084e5
	pop      {r3, r4, r5, pc}         ; 02253EB4 3880bde8
.loc_02253EB8:
	bl       Sub_02254B8C             ; 02253EB8 330300eb
	ldr      r0, [r4, #0x1c]          ; 02253EBC 1c0094e5
	add      r0, r0, #1               ; 02253EC0 010080e2
	str      r0, [r4, #0x20]          ; 02253EC4 200084e5
	pop      {r3, r4, r5, pc}         ; 02253EC8 3880bde8
.loc_02253ECC:
	bl       Sub_02254BAC             ; 02253ECC 360300eb
	cmp      r0, #0                   ; 02253ED0 000050e3
	ldrne    r0, [pc, #0xd0]          ; 02253ED4 d0009f15
	strne    r0, [r4, #0x20]          ; 02253ED8 20008415
	pop      {r3, r4, r5, pc}         ; 02253EDC 3880bde8
.loc_02253EE0:
	bl       Sub_02256564             ; 02253EE0 9f0900eb
	bl       Sub_0225B6B8             ; 02253EE4 f31d00eb
	cmp      r0, #0                   ; 02253EE8 000050e3
	beq      .loc_02253F18            ; 02253EEC 0900000a
	bl       Sub_0225E998             ; 02253EF0 a82a00eb
	cmp      r0, #0                   ; 02253EF4 000050e3
	; ptr 0x02262CD8
	ldreq    r0, [pc, #0xb4]          ; 02253EF8 b4009f05
	ldr      r1, [pc, #0xa8]          ; 02253EFC a8109fe5
	; ptr 0x02262938
	ldrne    r0, [pc, #0xb0]          ; 02253F00 b0009f15
	str      r0, [r4, #0x2c]          ; 02253F04 2c0084e5
	ldr      r0, [pc, #0x98]          ; 02253F08 98009fe5
	str      r1, [r4, #0x24]          ; 02253F0C 241084e5
	str      r0, [r4, #0x20]          ; 02253F10 200084e5
	pop      {r3, r4, r5, pc}         ; 02253F14 3880bde8
.loc_02253F18:
	mov      r0, #0x320               ; 02253F18 320ea0e3
	str      r0, [r4, #0x20]          ; 02253F1C 200084e5
	pop      {r3, r4, r5, pc}         ; 02253F20 3880bde8
.loc_02253F24:
	; ptr 0x0226327C
	ldr      r0, [pc, #0x90]          ; 02253F24 90009fe5
	ldr      r1, [pc, #0x78]          ; 02253F28 78109fe5
	str      r0, [r4, #0x2c]          ; 02253F2C 2c0084e5
	ldr      r0, [pc, #0x74]          ; 02253F30 74009fe5
	str      r1, [r4, #0x20]          ; 02253F34 201084e5
	str      r0, [r4, #0x24]          ; 02253F38 240084e5
	pop      {r3, r4, r5, pc}         ; 02253F3C 3880bde8
.loc_02253F40:
	; ptr 0x02262988
	ldr      r2, [pc, #0x78]          ; 02253F40 78209fe5
	mov      r0, #0x258               ; 02253F44 960fa0e3
	str      r2, [r4, #0x2c]          ; 02253F48 2c2084e5
	str      r1, [r4, #0x20]          ; 02253F4C 201084e5
	str      r0, [r4, #0x24]          ; 02253F50 240084e5
	pop      {r3, r4, r5, pc}         ; 02253F54 3880bde8
.loc_02253F58:
	bl       Sub_0225F194             ; 02253F58 8d2c00eb
	bl       Sub_022537F8             ; 02253F5C 25feffeb
	ldr      r0, [r4, #0x1c]          ; 02253F60 1c0094e5
	add      r0, r0, #1               ; 02253F64 010080e2
	str      r0, [r4, #0x20]          ; 02253F68 200084e5
	pop      {r3, r4, r5, pc}         ; 02253F6C 3880bde8
.loc_02253F70:
	bl       Sub_0225F1B4             ; 02253F70 8f2c00eb
	cmp      r0, #0                   ; 02253F74 000050e3
	popeq    {r3, r4, r5, pc}         ; 02253F78 3880bd08
	bl       Sub_02253818             ; 02253F7C 25feffeb
	cmp      r0, #0                   ; 02253F80 000050e3
	ldrne    r0, [r4, #0x2c]          ; 02253F84 2c009415
	strne    r0, [r4, #0x28]          ; 02253F88 28008415
	ldrne    r0, [r4, #0x24]          ; 02253F8C 24009415
	strne    r0, [r4, #0x20]          ; 02253F90 20008415
	pop      {r3, r4, r5, pc}         ; 02253F94 3880bde8
.loc_02253F98:
	mov      r0, r4                   ; 02253F98 0400a0e1
	bl       TaskDelete               ; 02253F9C 5d94f8eb
	pop      {r3, r4, r5, pc}         ; 02253FA0 3880bde8
	.word    0x00000192          ; 02253FA4
	.word    0x00000708          ; 02253FA8
	.word    0x00002710          ; 02253FAC
	.word    0x02263124          ; 02253FB0
	.word    0x02262CD8          ; 02253FB4
	.word    0x02262938          ; 02253FB8
	.word    0x0226327C          ; 02253FBC
	.word    0x02262988          ; 02253FC0


Sub_02253FC4::
; General logic (not yet identified)
; arm at 0x02253FC4, 0x30 bytes
; calls: Memcpy_02253B68, Sub_02253A40
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02253FC4 08402de9
	bl       Memcpy_02253B68          ; 02253FC8 e6feffeb
	mov      r0, #3                   ; 02253FCC 0300a0e3
	mov      r1, #0                   ; 02253FD0 0010a0e3
	bl       Sub_02253A40             ; 02253FD4 99feffeb
	mov      r0, #4                   ; 02253FD8 0400a0e3
	mov      r1, #1                   ; 02253FDC 0110a0e3
	bl       Sub_02253A40             ; 02253FE0 96feffeb
	mov      r0, #5                   ; 02253FE4 0500a0e3
	mov      r1, #2                   ; 02253FE8 0210a0e3
	bl       Sub_02253A40             ; 02253FEC 93feffeb
	pop      {r3, pc}                 ; 02253FF0 0880bde8


Sub_02253FF4::
; General logic (not yet identified)
; arm at 0x02253FF4, 0x60 bytes
; calls: Thunk_02256558, Sub_022599B0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02253FF4 38402de9
	bl       Thunk_02256558           ; 02253FF8 560900eb
	mov      r5, r0                   ; 02253FFC 0050a0e1
	ldr      r0, [r5, #0x38]          ; 02254000 380095e5
	bl       Sub_020E27AC             ; 02254004 e839faeb
	ldr      r0, [r0, #8]             ; 02254008 080090e5
	bl       Sub_0210CD64             ; 0225400C 54e3faeb
	bl       ItemGetRecord            ; 02254010 3362f9eb
	ldrsh    r0, [r0, #4]             ; 02254014 f400d0e1
	bl       MsgGetStringBank7        ; 02254018 15c9faeb
	mov      r1, r0                   ; 0225401C 0010a0e1
	mov      r4, #0                   ; 02254020 0040a0e3
	mov      r0, r4                   ; 02254024 0400a0e1
	bl       MsgNameSlotSet           ; 02254028 4344f9eb
	ldr      r0, [r5, #0x64]          ; 0225402C 640095e5
	bl       Sub_022599B0             ; 02254030 5e1600eb
	mov      r0, #2                   ; 02254034 0200a0e3
	str      r0, [sp]                 ; 02254038 00008de5
	mov      r0, r4                   ; 0225403C 0400a0e1
	mov      r1, r4                   ; 02254040 0410a0e1
	mov      r2, #3                   ; 02254044 0320a0e3
	mov      r3, #1                   ; 02254048 0130a0e3
	bl       BgSetPriorities          ; 0225404C 11aff8eb
	pop      {r3, r4, r5, pc}         ; 02254050 3880bde8


Sub_02254054::
; General logic (not yet identified)
; arm at 0x02254054, 0x6C bytes
; calls: Thunk_02256558
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02254054 18402de9
	sub      sp, sp, #4               ; 02254058 04d04de2
	bl       Thunk_02256558           ; 0225405C 3d0900eb
	mov      r4, r0                   ; 02254060 0040a0e1
	ldr      r0, [r4, #0x38]          ; 02254064 380094e5
	bl       Sub_020E27AC             ; 02254068 cf39faeb
	ldr      r4, [r4, #0x64]          ; 0225406C 644094e5
	ldr      r0, [r0, #8]             ; 02254070 080090e5
	bl       Sub_0210CD64             ; 02254074 3ae3faeb
	ldrsh    r1, [r4, #0x1c]          ; 02254078 fc11d4e1
	bl       InventoryRaiseCount      ; 0225407C 2a65f9eb
	cmp      r0, #0                   ; 02254080 000050e3
	bne      .loc_02254094            ; 02254084 0200001a
	mov      r0, #0x14                ; 02254088 1400a0e3
	mov      r1, #1                   ; 0225408C 0110a0e3
	bl       InventoryAddItem         ; 02254090 e464f9eb
.loc_02254094:
	ldr      r0, [r4, #0x28]          ; 02254094 280094e5
	bl       #0x20ad898               ; 02254098 fe65f9eb
	mov      r0, #0                   ; 0225409C 0000a0e3
	mov      ip, #2                   ; 022540A0 02c0a0e3
	mov      r1, r0                   ; 022540A4 0010a0e1
	mov      r2, #3                   ; 022540A8 0320a0e3
	mov      r3, #1                   ; 022540AC 0130a0e3
	str      ip, [sp]                 ; 022540B0 00c08de5
	bl       BgSetPriorities          ; 022540B4 f7aef8eb
	add      sp, sp, #4               ; 022540B8 04d08de2
	pop      {r3, r4, pc}             ; 022540BC 1880bde8


Sub_022540C0::
; General logic (not yet identified)
; arm at 0x022540C0, 0x10 bytes
; calls: Sub_022565C8, Sub_022594A8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022540C0 08402de9
	bl       Sub_022565C8             ; 022540C4 3f0900eb
	bl       Sub_022594A8             ; 022540C8 f61400eb
	pop      {r3, pc}                 ; 022540CC 0880bde8


Sub_022540D0::
; General logic (not yet identified)
; arm at 0x022540D0, 0x1C bytes
; calls: Sub_022565C8, Sub_022594A8, Thunk_0225EA70
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022540D0 08402de9
	bl       Sub_022565C8             ; 022540D4 3b0900eb
	bl       Sub_022594A8             ; 022540D8 f21400eb
	ldr      r0, [pc, #4]             ; 022540DC 04009fe5
	bl       Thunk_0225EA70           ; 022540E0 622a00eb
	pop      {r3, pc}                 ; 022540E4 0880bde8
	.word    0x0000270F          ; 022540E8


Sub_022540EC::
; Leaf function (calls nothing)
; arm at 0x022540EC, 0x1C bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022540EC 08402de9
	bl       TaskGetCurrent           ; 022540F0 1294f8eb
	ldr      r0, [pc, #8]             ; 022540F4 08009fe5
	mov      r1, #0                   ; 022540F8 0010a0e3
	str      r1, [r0, #0x10]          ; 022540FC 101080e5
	pop      {r3, pc}                 ; 02254100 0880bde8
	.word    0x02263E7C          ; 02254104


Sub_02254108::
; Leaf function (calls nothing)
; arm at 0x02254108, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02254108 10009fe5
	ldr      r0, [r0, #0x10]          ; 0225410C 100090e5
	cmp      r0, #0                   ; 02254110 000050e3
	moveq    r0, #1                   ; 02254114 0100a003
	movne    r0, #0                   ; 02254118 0000a013
	bx       lr                       ; 0225411C 1eff2fe1
	.word    0x02263E7C          ; 02254120


Sub_02254124::
; Leaf function (calls nothing)
; arm at 0x02254124, 0x7C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02254124 f0412de9
	ldr      r8, [pc, #0x64]          ; 02254128 64809fe5
	mov      r7, r0                   ; 0225412C 0070a0e1
	ldr      r0, [r8, #8]             ; 02254130 080098e5
	mov      r6, r1                   ; 02254134 0160a0e1
	mov      r5, r2                   ; 02254138 0250a0e1
	mov      r4, r3                   ; 0225413C 0340a0e1
	cmp      r0, #0                   ; 02254140 000050e3
	popne    {r4, r5, r6, r7, r8, pc} ; 02254144 f081bd18
	; func pointer
	ldr      r0, [pc, #0x48]          ; 02254148 48009fe5
	mov      r1, #0x200               ; 0225414C 021ca0e3
	bl       TaskCreate               ; 02254150 b593f8eb
	; func pointer
	ldr      r2, [pc, #0x40]          ; 02254154 40209fe5
	mov      r1, #0                   ; 02254158 0010a0e3
	str      r2, [r0, #0x10]          ; 0225415C 102080e5
	str      r1, [r0, #0x1c]          ; 02254160 1c1080e5
	sub      r1, r1, #1               ; 02254164 011041e2
	str      r1, [r0, #0x20]          ; 02254168 201080e5
	and      r1, r4, #0x60            ; 0225416C 601004e2
	str      r1, [r0, #0x24]          ; 02254170 241080e5
	str      r7, [r0, #0x28]          ; 02254174 287080e5
	str      r6, [r0, #0x2c]          ; 02254178 2c6080e5
	str      r5, [r0, #0x30]          ; 0225417C 305080e5
	bic      r1, r4, #0x60            ; 02254180 6010c4e3
	str      r1, [r0, #0x34]          ; 02254184 341080e5
	ldr      r0, [r0, #0x14]          ; 02254188 140090e5
	str      r0, [r8, #8]             ; 0225418C 080088e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02254190 f081bde8
	.word    0x02263E7C          ; 02254194
	; func pointer -> Sub_022541A0
	.word    0x022541A0          ; 02254198
	; func pointer -> Sub_02254618
	.word    0x02254618          ; 0225419C


Sub_022541A0::
; Leaf function (calls nothing)
; arm at 0x022541A0, 0x478 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 022541A0 f0402de9
	sub      sp, sp, #0x34            ; 022541A4 34d04de2
	bl       TaskGetCurrent           ; 022541A8 e493f8eb
	mov      r6, r0                   ; 022541AC 0060a0e1
	ldr      r1, [r6, #0x20]          ; 022541B0 201096e5
	mvn      r0, #0                   ; 022541B4 0000e0e3
	cmp      r1, r0                   ; 022541B8 000051e1
	strne    r1, [r6, #0x1c]          ; 022541BC 1c108615
	strne    r0, [r6, #0x20]          ; 022541C0 20008615
	ldr      r2, [r6, #0x1c]          ; 022541C4 1c2096e5
	ldr      r1, [pc, #0x428]         ; 022541C8 28149fe5
	cmp      r2, r1                   ; 022541CC 010052e1
	bgt      .loc_02254214            ; 022541D0 0f0000ca
	cmp      r2, #0x190               ; 022541D4 190e52e3
	blt      .loc_022541F0            ; 022541D8 040000ba
	beq      .loc_022543DC            ; 022541DC 7e00000a
	cmp      r2, r1                   ; 022541E0 010052e1
	beq      .loc_02254418            ; 022541E4 8b00000a
	add      sp, sp, #0x34            ; 022541E8 34d08de2
	pop      {r4, r5, r6, r7, pc}     ; 022541EC f080bde8
.loc_022541F0:
	cmp      r2, #0                   ; 022541F0 000052e3
	bgt      .loc_02254204            ; 022541F4 020000ca
	beq      .loc_02254248            ; 022541F8 1200000a
	add      sp, sp, #0x34            ; 022541FC 34d08de2
	pop      {r4, r5, r6, r7, pc}     ; 02254200 f080bde8
.loc_02254204:
	cmp      r2, #0xc8                ; 02254204 c80052e3
	beq      .loc_022543B0            ; 02254208 6800000a
	add      sp, sp, #0x34            ; 0225420C 34d08de2
	pop      {r4, r5, r6, r7, pc}     ; 02254210 f080bde8
.loc_02254214:
	add      r0, r1, #0xc8            ; 02254214 c80081e2
	cmp      r2, r0                   ; 02254218 000052e1
	bgt      .loc_02254234            ; 0225421C 040000ca
	bge      .loc_022545BC            ; 02254220 e50000aa
	cmp      r2, #0x258               ; 02254224 960f52e3
	beq      .loc_022544C8            ; 02254228 a600000a
	add      sp, sp, #0x34            ; 0225422C 34d08de2
	pop      {r4, r5, r6, r7, pc}     ; 02254230 f080bde8
.loc_02254234:
	ldr      r0, [pc, #0x3c0]         ; 02254234 c0039fe5
	cmp      r2, r0                   ; 02254238 000052e1
	beq      .loc_022545E8            ; 0225423C e900000a
	add      sp, sp, #0x34            ; 02254240 34d08de2
	pop      {r4, r5, r6, r7, pc}     ; 02254244 f080bde8
.loc_02254248:
	mov      r0, #9                   ; 02254248 0900a0e3
	bl       SoundMark                ; 0225424C 0ddff8eb
	mov      r4, #0                   ; 02254250 0040a0e3
	mov      r5, #1                   ; 02254254 0150a0e3
	rsb      r1, r5, #0x3e8           ; 02254258 fa1f65e2
	mov      r2, #0x65                ; 0225425C 6520a0e3
	str      r2, [sp, #0x10]          ; 02254260 10208de5
	add      r0, sp, #0x10            ; 02254264 10008de2
	str      r5, [sp, #0x20]          ; 02254268 20508de5
	strb     r4, [sp, #0x29]          ; 0225426C 2940cde5
	strb     r4, [sp, #0x28]          ; 02254270 2840cde5
	str      r1, [sp, #0x14]          ; 02254274 14108de5
	str      r1, [sp, #0x18]          ; 02254278 18108de5
	mov      r7, #2                   ; 0225427C 0270a0e3
	str      r0, [sp]                 ; 02254280 00008de5
	ldr      r0, [r6, #0x28]          ; 02254284 280096e5
	mov      r1, r7                   ; 02254288 0710a0e1
	mov      r2, r4                   ; 0225428C 0420a0e1
	mov      r3, r4                   ; 02254290 0430a0e1
	bl       ObjCreate                ; 02254294 c4c1f8eb
	str      r0, [r6, #0x38]          ; 02254298 380086e5
	ldr      r0, [r6, #0x24]          ; 0225429C 240096e5
	tst      r0, #0x20                ; 022542A0 200010e3
	bne      .loc_022542C4            ; 022542A4 0600001a
	mov      ip, #3                   ; 022542A8 03c0a0e3
	mov      r0, r4                   ; 022542AC 0400a0e1
	mov      r1, r4                   ; 022542B0 0410a0e1
	mov      r2, r5                   ; 022542B4 0520a0e1
	mov      r3, r7                   ; 022542B8 0730a0e1
	str      ip, [sp]                 ; 022542BC 00c08de5
	bl       BgSetPriorities          ; 022542C0 74aef8eb
.loc_022542C4:
	ldr      r0, [r6, #0x2c]          ; 022542C4 2c0096e5
	cmp      r0, #0                   ; 022542C8 000050e3
	beq      .loc_022542E8            ; 022542CC 0500000a
	cmp      r0, #1                   ; 022542D0 010050e3
	beq      .loc_0225433C            ; 022542D4 1800000a
	cmp      r0, #2                   ; 022542D8 020050e3
	beq      .loc_02254390            ; 022542DC 2b00000a
	add      sp, sp, #0x34            ; 022542E0 34d08de2
	pop      {r4, r5, r6, r7, pc}     ; 022542E4 f080bde8
.loc_022542E8:
	ldr      r0, [r6, #0x24]          ; 022542E8 240096e5
	tst      r0, #0x40                ; 022542EC 400010e3
	bne      .loc_022542FC            ; 022542F0 0100001a
	mov      r0, #9                   ; 022542F4 0900a0e3
	bl       SoundEffectPlay          ; 022542F8 b5dff8eb
.loc_022542FC:
	add      r0, r6, #0x3c            ; 022542FC 3c0086e2
	sub      ip, sp, #0xc             ; 02254300 0cc04de2
	; ptr 0x022624F0
	ldr      r5, [pc, #0x2f4]         ; 02254304 f4529fe5
	str      r0, [sp, #0xc]           ; 02254308 0c008de5
	mov      r4, ip                   ; 0225430C 0c40a0e1
	ldm      r5!, {r0, r1, r2, r3}    ; 02254310 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 02254314 0f00a4e8
	ldm      r5, {r0, r1}             ; 02254318 030095e8
	stm      r4, {r0, r1}             ; 0225431C 030084e8
	ldm      ip, {r1, r2, r3}         ; 02254320 0e009ce8
	mov      r0, #0x20                ; 02254324 2000a0e3
	bl       CurveInit                ; 02254328 800df9eb
	mov      r0, #0xc8                ; 0225432C c800a0e3
	add      sp, sp, #0x34            ; 02254330 34d08de2
	str      r0, [r6, #0x20]          ; 02254334 200086e5
	pop      {r4, r5, r6, r7, pc}     ; 02254338 f080bde8
.loc_0225433C:
	ldr      r0, [r6, #0x24]          ; 0225433C 240096e5
	tst      r0, #0x40                ; 02254340 400010e3
	bne      .loc_02254350            ; 02254344 0100001a
	mov      r0, #9                   ; 02254348 0900a0e3
	bl       SoundEffectPlay          ; 0225434C a0dff8eb
.loc_02254350:
	add      r0, r6, #0x3c            ; 02254350 3c0086e2
	sub      ip, sp, #0xc             ; 02254354 0cc04de2
	; ptr 0x02262508
	ldr      r5, [pc, #0x2a4]         ; 02254358 a4529fe5
	str      r0, [sp, #0xc]           ; 0225435C 0c008de5
	mov      r4, ip                   ; 02254360 0c40a0e1
	ldm      r5!, {r0, r1, r2, r3}    ; 02254364 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 02254368 0f00a4e8
	ldm      r5, {r0, r1}             ; 0225436C 030095e8
	stm      r4, {r0, r1}             ; 02254370 030084e8
	ldm      ip, {r1, r2, r3}         ; 02254374 0e009ce8
	mov      r0, #0x20                ; 02254378 2000a0e3
	bl       CurveInit                ; 0225437C 6b0df9eb
	mov      r0, #0xc8                ; 02254380 c800a0e3
	add      sp, sp, #0x34            ; 02254384 34d08de2
	str      r0, [r6, #0x20]          ; 02254388 200086e5
	pop      {r4, r5, r6, r7, pc}     ; 0225438C f080bde8
.loc_02254390:
	ldr      r0, [r6, #0x38]          ; 02254390 380096e5
	mov      r1, #0x80                ; 02254394 8010a0e3
	mov      r2, #0x60                ; 02254398 6020a0e3
	bl       ObjSetPosition           ; 0225439C b0c2f8eb
	mov      r0, #0x190               ; 022543A0 190ea0e3
	add      sp, sp, #0x34            ; 022543A4 34d08de2
	str      r0, [r6, #0x20]          ; 022543A8 200086e5
	pop      {r4, r5, r6, r7, pc}     ; 022543AC f080bde8
.loc_022543B0:
	add      r0, r6, #0x3c            ; 022543B0 3c0086e2
	bl       CurveStep                ; 022543B4 9a0df9eb
	cmp      r0, #0                   ; 022543B8 000050e3
	moveq    r0, #0x190               ; 022543BC 190ea003
	streq    r0, [r6, #0x20]          ; 022543C0 20008605
	ldr      r0, [r6, #0x38]          ; 022543C4 380096e5
	ldr      r1, [r6, #0x5c]          ; 022543C8 5c1096e5
	ldr      r2, [r6, #0x60]          ; 022543CC 602096e5
	bl       ObjSetPosition           ; 022543D0 a3c2f8eb
	add      sp, sp, #0x34            ; 022543D4 34d08de2
	pop      {r4, r5, r6, r7, pc}     ; 022543D8 f080bde8
.loc_022543DC:
	ldr      r0, [r6, #0x34]          ; 022543DC 340096e5
	tst      r0, #2                   ; 022543E0 020010e3
	movne    r0, #0x3c                ; 022543E4 3c00a013
	strne    r0, [r6, #0x6c]          ; 022543E8 6c008615
	bne      .loc_02254404            ; 022543EC 0400001a
	tst      r0, #4                   ; 022543F0 040010e3
	movne    r0, #0x78                ; 022543F4 7800a013
	strne    r0, [r6, #0x6c]          ; 022543F8 6c008615
	moveq    r0, #0                   ; 022543FC 0000a003
	streq    r0, [r6, #0x6c]          ; 02254400 6c008605
.loc_02254404:
	ldr      r0, [r6, #0x1c]          ; 02254404 1c0096e5
	add      sp, sp, #0x34            ; 02254408 34d08de2
	add      r0, r0, #1               ; 0225440C 010080e2
	str      r0, [r6, #0x20]          ; 02254410 200086e5
	pop      {r4, r5, r6, r7, pc}     ; 02254414 f080bde8
.loc_02254418:
	ldr      r0, [r6, #0x6c]          ; 02254418 6c0096e5
	cmp      r0, #0                   ; 0225441C 000050e3
	subgt    r0, r0, #1               ; 02254420 010040c2
	strgt    r0, [r6, #0x6c]          ; 02254424 6c0086c5
	ldr      r1, [r6, #0x34]          ; 02254428 341096e5
	tst      r1, #6                   ; 0225442C 060011e3
	ldrne    r0, [r6, #0x6c]          ; 02254430 6c009615
	cmpne    r0, #1                   ; 02254434 01005013
	movlt    r0, #0x258               ; 02254438 960fa0b3
	addlt    sp, sp, #0x34            ; 0225443C 34d08db2
	strlt    r0, [r6, #0x20]          ; 02254440 200086b5
	poplt    {r4, r5, r6, r7, pc}     ; 02254444 f080bdb8
	tst      r1, #8                   ; 02254448 080011e3
	beq      .loc_0225447C            ; 0225444C 0a00000a
	bl       PadGetPressed            ; 02254450 da97f8eb
	ldr      r1, [pc, #0x1ac]         ; 02254454 ac119fe5
	tst      r0, r1                   ; 02254458 010010e1
	beq      .loc_0225447C            ; 0225445C 0600000a
	ldr      r0, [r6, #0x24]          ; 02254460 240096e5
	tst      r0, #0x40                ; 02254464 400010e3
	bne      .loc_02254474            ; 02254468 0100001a
	mov      r0, #1                   ; 0225446C 0100a0e3
	bl       SoundEffectPlay          ; 02254470 57dff8eb
.loc_02254474:
	mov      r0, #0x258               ; 02254474 960fa0e3
	str      r0, [r6, #0x20]          ; 02254478 200086e5
.loc_0225447C:
	ldr      r0, [r6, #0x34]          ; 0225447C 340096e5
	tst      r0, #0x10                ; 02254480 100010e3
	beq      .loc_022544B0            ; 02254484 0900000a
	bl       Thunk_0207B370           ; 02254488 b89bf8eb
	cmp      r0, #0                   ; 0225448C 000050e3
	beq      .loc_022544B0            ; 02254490 0600000a
	ldr      r0, [r6, #0x24]          ; 02254494 240096e5
	tst      r0, #0x40                ; 02254498 400010e3
	bne      .loc_022544A8            ; 0225449C 0100001a
	mov      r0, #1                   ; 022544A0 0100a0e3
	bl       SoundEffectPlay          ; 022544A4 4adff8eb
.loc_022544A8:
	mov      r0, #0x258               ; 022544A8 960fa0e3
	str      r0, [r6, #0x20]          ; 022544AC 200086e5
.loc_022544B0:
	ldr      r0, [r6, #0x34]          ; 022544B0 340096e5
	add      sp, sp, #0x34            ; 022544B4 34d08de2
	tst      r0, #1                   ; 022544B8 010010e3
	movne    r0, #0x258               ; 022544BC 960fa013
	strne    r0, [r6, #0x20]          ; 022544C0 20008615
	pop      {r4, r5, r6, r7, pc}     ; 022544C4 f080bde8
.loc_022544C8:
	ldr      r0, [r6, #0x30]          ; 022544C8 300096e5
	cmp      r0, #0                   ; 022544CC 000050e3
	beq      .loc_022544EC            ; 022544D0 0500000a
	cmp      r0, #1                   ; 022544D4 010050e3
	beq      .loc_02254544            ; 022544D8 1900000a
	cmp      r0, #2                   ; 022544DC 020050e3
	beq      .loc_0225459C            ; 022544E0 2d00000a
	add      sp, sp, #0x34            ; 022544E4 34d08de2
	pop      {r4, r5, r6, r7, pc}     ; 022544E8 f080bde8
.loc_022544EC:
	ldr      r0, [r6, #0x24]          ; 022544EC 240096e5
	tst      r0, #0x40                ; 022544F0 400010e3
	bne      .loc_02254500            ; 022544F4 0100001a
	mov      r0, #9                   ; 022544F8 0900a0e3
	bl       SoundEffectPlay          ; 022544FC 34dff8eb
.loc_02254500:
	add      r0, r6, #0x3c            ; 02254500 3c0086e2
	sub      ip, sp, #0xc             ; 02254504 0cc04de2
	; ptr 0x022624C0
	ldr      r5, [pc, #0xfc]          ; 02254508 fc509fe5
	str      r0, [sp, #0xc]           ; 0225450C 0c008de5
	mov      r4, ip                   ; 02254510 0c40a0e1
	ldm      r5!, {r0, r1, r2, r3}    ; 02254514 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 02254518 0f00a4e8
	ldm      r5, {r0, r1}             ; 0225451C 030095e8
	stm      r4, {r0, r1}             ; 02254520 030084e8
	mov      r0, #0x20                ; 02254524 2000a0e3
	ldm      ip, {r1, r2, r3}         ; 02254528 0e009ce8
	bl       CurveInit                ; 0225452C ff0cf9eb
	ldr      r0, [r6, #0x1c]          ; 02254530 1c0096e5
	add      sp, sp, #0x34            ; 02254534 34d08de2
	add      r0, r0, #1               ; 02254538 010080e2
	str      r0, [r6, #0x20]          ; 0225453C 200086e5
	pop      {r4, r5, r6, r7, pc}     ; 02254540 f080bde8
.loc_02254544:
	ldr      r0, [r6, #0x24]          ; 02254544 240096e5
	tst      r0, #0x40                ; 02254548 400010e3
	bne      .loc_02254558            ; 0225454C 0100001a
	mov      r0, #9                   ; 02254550 0900a0e3
	bl       SoundEffectPlay          ; 02254554 1edff8eb
.loc_02254558:
	add      r0, r6, #0x3c            ; 02254558 3c0086e2
	sub      ip, sp, #0xc             ; 0225455C 0cc04de2
	; ptr 0x022624D8
	ldr      r5, [pc, #0xa8]          ; 02254560 a8509fe5
	str      r0, [sp, #0xc]           ; 02254564 0c008de5
	mov      r4, ip                   ; 02254568 0c40a0e1
	ldm      r5!, {r0, r1, r2, r3}    ; 0225456C 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 02254570 0f00a4e8
	ldm      r5, {r0, r1}             ; 02254574 030095e8
	stm      r4, {r0, r1}             ; 02254578 030084e8
	mov      r0, #0x20                ; 0225457C 2000a0e3
	ldm      ip, {r1, r2, r3}         ; 02254580 0e009ce8
	bl       CurveInit                ; 02254584 e90cf9eb
	ldr      r0, [r6, #0x1c]          ; 02254588 1c0096e5
	add      sp, sp, #0x34            ; 0225458C 34d08de2
	add      r0, r0, #1               ; 02254590 010080e2
	str      r0, [r6, #0x20]          ; 02254594 200086e5
	pop      {r4, r5, r6, r7, pc}     ; 02254598 f080bde8
.loc_0225459C:
	ldr      r1, [pc, #0x70]          ; 0225459C 70109fe5
	ldr      r0, [r6, #0x38]          ; 022545A0 380096e5
	mov      r2, r1                   ; 022545A4 0120a0e1
	bl       ObjSetPosition           ; 022545A8 2dc2f8eb
	ldr      r0, [pc, #0x48]          ; 022545AC 48009fe5
	add      sp, sp, #0x34            ; 022545B0 34d08de2
	str      r0, [r6, #0x20]          ; 022545B4 200086e5
	pop      {r4, r5, r6, r7, pc}     ; 022545B8 f080bde8
.loc_022545BC:
	add      r0, r6, #0x3c            ; 022545BC 3c0086e2
	bl       CurveStep                ; 022545C0 170df9eb
	cmp      r0, #0                   ; 022545C4 000050e3
	ldreq    r0, [pc, #0x2c]          ; 022545C8 2c009f05
	streq    r0, [r6, #0x20]          ; 022545CC 20008605
	ldr      r0, [r6, #0x38]          ; 022545D0 380096e5
	ldr      r1, [r6, #0x5c]          ; 022545D4 5c1096e5
	ldr      r2, [r6, #0x60]          ; 022545D8 602096e5
	bl       ObjSetPosition           ; 022545DC 20c2f8eb
	add      sp, sp, #0x34            ; 022545E0 34d08de2
	pop      {r4, r5, r6, r7, pc}     ; 022545E4 f080bde8
.loc_022545E8:
	mov      r0, r6                   ; 022545E8 0600a0e1
	bl       TaskDelete               ; 022545EC c992f8eb
	add      sp, sp, #0x34            ; 022545F0 34d08de2
	pop      {r4, r5, r6, r7, pc}     ; 022545F4 f080bde8
	.word    0x00000191          ; 022545F8
	.word    0x00002710          ; 022545FC
	.word    0x022624F0          ; 02254600
	.word    0x02262508          ; 02254604
	.word    0x00002F0F          ; 02254608
	.word    0x022624C0          ; 0225460C
	.word    0x022624D8          ; 02254610
	.word    0x000003E7          ; 02254614


Sub_02254618::
; Leaf function (calls nothing)
; arm at 0x02254618, 0x58 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02254618 18402de9
	sub      sp, sp, #4               ; 0225461C 04d04de2
	bl       TaskGetCurrent           ; 02254620 c692f8eb
	mov      r4, r0                   ; 02254624 0040a0e1
	ldr      r0, [r4, #0x24]          ; 02254628 240094e5
	tst      r0, #0x20                ; 0225462C 200010e3
	bne      .loc_02254650            ; 02254630 0600001a
	mov      r0, #0                   ; 02254634 0000a0e3
	mov      ip, #3                   ; 02254638 03c0a0e3
	mov      r3, r0                   ; 0225463C 0030a0e1
	mov      r1, #1                   ; 02254640 0110a0e3
	mov      r2, #2                   ; 02254644 0220a0e3
	str      ip, [sp]                 ; 02254648 00c08de5
	bl       BgSetPriorities          ; 0225464C 91adf8eb
.loc_02254650:
	ldr      r0, [r4, #0x38]          ; 02254650 380094e5
	bl       ObjDestroy               ; 02254654 d2c1f8eb
	ldr      r0, [pc, #0xc]           ; 02254658 0c009fe5
	mov      r1, #0                   ; 0225465C 0010a0e3
	str      r1, [r0, #8]             ; 02254660 081080e5
	add      sp, sp, #4               ; 02254664 04d08de2
	pop      {r3, r4, pc}             ; 02254668 1880bde8
	.word    0x02263E7C          ; 0225466C


Sub_02254670::
; Leaf function (calls nothing)
; arm at 0x02254670, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02254670 10009fe5
	ldr      r0, [r0, #8]             ; 02254674 080090e5
	cmp      r0, #0                   ; 02254678 000050e3
	moveq    r0, #1                   ; 0225467C 0100a003
	movne    r0, #0                   ; 02254680 0000a013
	bx       lr                       ; 02254684 1eff2fe1
	.word    0x02263E7C          ; 02254688


Sub_0225468C::
; Leaf function (calls nothing)
; arm at 0x0225468C, 0x58 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225468C 38402de9
	ldr      r4, [pc, #0x40]          ; 02254690 40409fe5
	mov      r5, r0                   ; 02254694 0050a0e1
	ldr      r0, [r4]                 ; 02254698 000094e5
	cmp      r0, #0                   ; 0225469C 000050e3
	popne    {r3, r4, r5, pc}         ; 022546A0 3880bd18
	; func pointer
	ldr      r0, [pc, #0x30]          ; 022546A4 30009fe5
	mov      r1, #0x200               ; 022546A8 021ca0e3
	bl       TaskCreate               ; 022546AC 5e92f8eb
	; func pointer
	ldr      r1, [pc, #0x28]          ; 022546B0 28109fe5
	mov      r2, #0                   ; 022546B4 0020a0e3
	str      r1, [r0, #0x10]          ; 022546B8 101080e5
	str      r2, [r0, #0x1c]          ; 022546BC 1c2080e5
	sub      r1, r2, #1               ; 022546C0 011042e2
	str      r1, [r0, #0x20]          ; 022546C4 201080e5
	str      r2, [r0, #0x24]          ; 022546C8 242080e5
	str      r5, [r0, #0x28]          ; 022546CC 285080e5
	str      r0, [r4]                 ; 022546D0 000084e5
	pop      {r3, r4, r5, pc}         ; 022546D4 3880bde8
	.word    0x02263E7C          ; 022546D8
	; func pointer -> Sub_022546E4
	.word    0x022546E4          ; 022546DC
	; func pointer -> Sub_02254B44
	.word    0x02254B44          ; 022546E0


Sub_022546E4::
; Leaf function (calls nothing)
; arm at 0x022546E4, 0x460 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 022546E4 f84f2de9
	sub      sp, sp, #0x68            ; 022546E8 68d04de2
	bl       TaskGetCurrent           ; 022546EC 9392f8eb
	mov      sl, r0                   ; 022546F0 00a0a0e1
	ldr      r1, [sl, #0x20]          ; 022546F4 20109ae5
	mvn      r0, #0                   ; 022546F8 0000e0e3
	cmp      r1, r0                   ; 022546FC 000051e1
	strne    r1, [sl, #0x1c]          ; 02254700 1c108a15
	strne    r0, [sl, #0x20]          ; 02254704 20008a15
	ldr      r2, [sl, #0x1c]          ; 02254708 1c209ae5
	cmp      r2, #0x258               ; 0225470C 960f52e3
	bgt      .loc_02254748            ; 02254710 0c0000ca
	bge      .loc_022549B0            ; 02254714 a50000aa
	cmp      r2, #0xc8                ; 02254718 c80052e3
	bgt      .loc_02254738            ; 0225471C 050000ca
	addge    sp, sp, #0x68            ; 02254720 68d08da2
	popge    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02254724 f88fbda8
	cmp      r2, #0                   ; 02254728 000052e3
	beq      .loc_022547A4            ; 0225472C 1c00000a
	add      sp, sp, #0x68            ; 02254730 68d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02254734 f88fbde8
.loc_02254738:
	cmp      r2, #0x190               ; 02254738 190e52e3
	beq      .loc_02254920            ; 0225473C 7700000a
	add      sp, sp, #0x68            ; 02254740 68d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02254744 f88fbde8
.loc_02254748:
	ldr      r4, [pc, #0x3d8]         ; 02254748 d8439fe5
	cmp      r2, r4                   ; 0225474C 040052e1
	bgt      .loc_0225476C            ; 02254750 050000ca
	addge    sp, sp, #0x68            ; 02254754 68d08da2
	popge    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02254758 f88fbda8
	cmp      r2, #0x320               ; 0225475C 320e52e3
	beq      .loc_02254A40            ; 02254760 b600000a
	add      sp, sp, #0x68            ; 02254764 68d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02254768 f88fbde8
.loc_0225476C:
	ldr      r1, [pc, #0x3b8]         ; 0225476C b8139fe5
	cmp      r2, r1                   ; 02254770 010052e1
	addgt    sp, sp, #0x68            ; 02254774 68d08dc2
	popgt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02254778 f88fbdc8
	sub      r0, r1, #1               ; 0225477C 010041e2
	cmp      r2, r0                   ; 02254780 000052e1
	addlt    sp, sp, #0x68            ; 02254784 68d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02254788 f88fbdb8
	addeq    sp, sp, #0x68            ; 0225478C 68d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02254790 f88fbd08
	cmp      r2, r1                   ; 02254794 010052e1
	beq      .loc_02254B18            ; 02254798 de00000a
	add      sp, sp, #0x68            ; 0225479C 68d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022547A0 f88fbde8
.loc_022547A4:
	ldr      r0, [sl, #0x28]          ; 022547A4 28009ae5
	cmp      r0, #1                   ; 022547A8 010050e3
	mvnne    r5, #0x10                ; 022547AC 1050e013
	movne    r4, #0x21                ; 022547B0 2140a013
	bne      .loc_022547CC            ; 022547B4 0400001a
	ldr      r0, [sl, #0x24]          ; 022547B8 24009ae5
	mov      r5, #0                   ; 022547BC 0050a0e3
	orr      r0, r0, #1               ; 022547C0 010080e3
	str      r0, [sl, #0x24]          ; 022547C4 24008ae5
	mov      r4, #0x10                ; 022547C8 1040a0e3
.loc_022547CC:
	mov      sb, #0x64                ; 022547CC 6490a0e3
	mov      r0, sb                   ; 022547D0 0900a0e1
	bl       ImageLoad                ; 022547D4 53cef8eb
	mov      r8, #0                   ; 022547D8 0080a0e3
	mov      r7, #2                   ; 022547DC 0270a0e3
	mov      r6, #0x10                ; 022547E0 1060a0e3
	mov      fp, #0x18                ; 022547E4 18b0a0e3
	str      r5, [sp, #0x50]          ; 022547E8 50508de5
	mov      r5, #1                   ; 022547EC 0150a0e3
	mov      r0, #4                   ; 022547F0 0400a0e3
	strb     r0, [sp, #0x58]          ; 022547F4 5800cde5
	str      r8, [sp, #0x3c]          ; 022547F8 3c808de5
	str      r7, [sp, #0x40]          ; 022547FC 40708de5
	str      sb, [sp, #0x44]          ; 02254800 44908de5
	strh     r8, [sp, #0x48]          ; 02254804 b884cde1
	strh     r8, [sp, #0x4a]          ; 02254808 ba84cde1
	strh     r6, [sp, #0x4c]          ; 0225480C bc64cde1
	strh     fp, [sp, #0x4e]          ; 02254810 beb4cde1
	str      r8, [sp, #0x54]          ; 02254814 54808de5
	strh     r5, [sp, #0x5a]          ; 02254818 ba55cde1
	str      r8, [sp, #0x5c]          ; 0225481C 5c808de5
	add      r0, sp, #0x3c            ; 02254820 3c008de2
	bl       Sub_02087250             ; 02254824 89caf8eb
	str      r0, [sl, #0x2c]          ; 02254828 2c008ae5
	mov      r0, #4                   ; 0225482C 0400a0e3
	strb     r0, [sp, #0x58]          ; 02254830 5800cde5
	strh     fp, [sp, #0x4e]          ; 02254834 beb4cde1
	str      r4, [sp, #0x50]          ; 02254838 50408de5
	add      r0, sp, #0x3c            ; 0225483C 3c008de2
	str      r8, [sp, #0x3c]          ; 02254840 3c808de5
	str      r7, [sp, #0x40]          ; 02254844 40708de5
	str      sb, [sp, #0x44]          ; 02254848 44908de5
	strh     r6, [sp, #0x48]          ; 0225484C b864cde1
	strh     r6, [sp, #0x4c]          ; 02254850 bc64cde1
	strh     r8, [sp, #0x4a]          ; 02254854 ba84cde1
	str      r8, [sp, #0x54]          ; 02254858 54808de5
	strh     r5, [sp, #0x5a]          ; 0225485C ba55cde1
	str      r8, [sp, #0x5c]          ; 02254860 5c808de5
	bl       Sub_02087250             ; 02254864 79caf8eb
	str      r0, [sl, #0x30]          ; 02254868 30008ae5
	add      r6, sp, #0x14            ; 0225486C 14608de2
	add      fp, sp, #0x10            ; 02254870 10b08de2
	ldr      r0, [sl, #0x2c]          ; 02254874 2c009ae5
	mov      r1, r6                   ; 02254878 0610a0e1
	mov      r2, fp                   ; 0225487C 0b20a0e1
	bl       Sub_0208734C             ; 02254880 b1caf8eb
	str      sb, [sp, #0x18]          ; 02254884 18908de5
	str      r8, [sp, #0x28]          ; 02254888 28808de5
	strb     r8, [sp, #0x31]          ; 0225488C 3180cde5
	strb     r5, [sp, #0x30]          ; 02254890 3050cde5
	add      r4, sp, #0x18            ; 02254894 18408de2
	ldr      r0, [pc, #0x290]         ; 02254898 90029fe5
	str      r4, [sp]                 ; 0225489C 00408de5
	mov      r1, r7                   ; 022548A0 0710a0e1
	mov      r2, r8                   ; 022548A4 0820a0e1
	mov      r3, r8                   ; 022548A8 0830a0e1
	bl       ObjCreate                ; 022548AC 3ec0f8eb
	str      r0, [sl, #0x34]          ; 022548B0 34008ae5
	ldr      r0, [sl, #0x30]          ; 022548B4 30009ae5
	mov      r1, r6                   ; 022548B8 0610a0e1
	mov      r2, fp                   ; 022548BC 0b20a0e1
	bl       Sub_0208734C             ; 022548C0 a1caf8eb
	str      sb, [sp, #0x18]          ; 022548C4 18908de5
	ldr      r0, [pc, #0x260]         ; 022548C8 60029fe5
	str      r5, [sp, #0x28]          ; 022548CC 28508de5
	strb     r5, [sp, #0x30]          ; 022548D0 3050cde5
	strb     r8, [sp, #0x31]          ; 022548D4 3180cde5
	str      r4, [sp]                 ; 022548D8 00408de5
	mov      r1, r7                   ; 022548DC 0710a0e1
	mov      r2, r8                   ; 022548E0 0820a0e1
	mov      r3, r8                   ; 022548E4 0830a0e1
	bl       ObjCreate                ; 022548E8 2fc0f8eb
	str      r0, [sl, #0x38]          ; 022548EC 38008ae5
	ldr      r0, [sl, #0x34]          ; 022548F0 34009ae5
	mov      r1, r7                   ; 022548F4 0710a0e1
	bl       ObjFlagsSet              ; 022548F8 e1c1f8eb
	ldr      r0, [sl, #0x38]          ; 022548FC 38009ae5
	mov      r1, r7                   ; 02254900 0710a0e1
	bl       ObjFlagsSet              ; 02254904 dec1f8eb
	mov      r0, #0xd2                ; 02254908 d200a0e3
	bl       ScriptSub_0208BE60       ; 0225490C 53ddf8eb
	mov      r0, #0xc8                ; 02254910 c800a0e3
	add      sp, sp, #0x68            ; 02254914 68d08de2
	str      r0, [sl, #0x20]          ; 02254918 20008ae5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225491C f88fbde8
.loc_02254920:
	add      r0, sl, #0x3c            ; 02254920 3c008ae2
	sub      r6, sp, #0xc             ; 02254924 0c604de2
	; ptr 0x02260A60
	ldr      r5, [pc, #0x204]         ; 02254928 04529fe5
	str      r0, [sp, #0xc]           ; 0225492C 0c008de5
	mov      r4, r6                   ; 02254930 0640a0e1
	ldm      r5!, {r0, r1, r2, r3}    ; 02254934 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 02254938 0f00a4e8
	ldm      r5, {r0, r1}             ; 0225493C 030095e8
	stm      r4, {r0, r1}             ; 02254940 030084e8
	mov      r7, #0x20                ; 02254944 2070a0e3
	ldm      r6, {r1, r2, r3}         ; 02254948 0e0096e8
	mov      r0, r7                   ; 0225494C 0700a0e1
	bl       CurveInit                ; 02254950 f60bf9eb
	add      r0, sl, #0x6c            ; 02254954 6c008ae2
	sub      r6, sp, #0xc             ; 02254958 0c604de2
	; ptr 0x02260A78
	ldr      r5, [pc, #0x1d4]         ; 0225495C d4519fe5
	str      r0, [sp, #0xc]           ; 02254960 0c008de5
	mov      r4, r6                   ; 02254964 0640a0e1
	ldm      r5!, {r0, r1, r2, r3}    ; 02254968 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 0225496C 0f00a4e8
	ldm      r5, {r0, r1}             ; 02254970 030095e8
	stm      r4, {r0, r1}             ; 02254974 030084e8
	mov      r0, r7                   ; 02254978 0700a0e1
	ldm      r6, {r1, r2, r3}         ; 0225497C 0e0096e8
	bl       CurveInit                ; 02254980 ea0bf9eb
	mov      r0, #0xd0                ; 02254984 d000a0e3
	bl       SoundEffectPlay          ; 02254988 11def8eb
	mov      r0, #0xd1                ; 0225498C d100a0e3
	str      r0, [sl, #0x9c]          ; 02254990 9c008ae5
	ldr      r1, [sl, #0x24]          ; 02254994 24109ae5
	mov      r0, #0x320               ; 02254998 320ea0e3
	bic      r1, r1, #1               ; 0225499C 0110c1e3
	str      r1, [sl, #0x24]          ; 022549A0 24108ae5
	add      sp, sp, #0x68            ; 022549A4 68d08de2
	str      r0, [sl, #0x20]          ; 022549A8 20008ae5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022549AC f88fbde8
.loc_022549B0:
	add      r0, sl, #0x3c            ; 022549B0 3c008ae2
	sub      r6, sp, #0xc             ; 022549B4 0c604de2
	; ptr 0x02260A48
	ldr      r5, [pc, #0x17c]         ; 022549B8 7c519fe5
	str      r0, [sp, #0xc]           ; 022549BC 0c008de5
	mov      r4, r6                   ; 022549C0 0640a0e1
	ldm      r5!, {r0, r1, r2, r3}    ; 022549C4 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 022549C8 0f00a4e8
	ldm      r5, {r0, r1}             ; 022549CC 030095e8
	stm      r4, {r0, r1}             ; 022549D0 030084e8
	mov      r7, #0x10                ; 022549D4 1070a0e3
	ldm      r6, {r1, r2, r3}         ; 022549D8 0e0096e8
	mov      r0, r7                   ; 022549DC 0700a0e1
	bl       CurveInit                ; 022549E0 d20bf9eb
	add      r0, sl, #0x6c            ; 022549E4 6c008ae2
	sub      r6, sp, #0xc             ; 022549E8 0c604de2
	; ptr 0x02260A90
	ldr      r5, [pc, #0x14c]         ; 022549EC 4c519fe5
	str      r0, [sp, #0xc]           ; 022549F0 0c008de5
	mov      r4, r6                   ; 022549F4 0640a0e1
	ldm      r5!, {r0, r1, r2, r3}    ; 022549F8 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 022549FC 0f00a4e8
	ldm      r5, {r0, r1}             ; 02254A00 030095e8
	stm      r4, {r0, r1}             ; 02254A04 030084e8
	mov      r0, r7                   ; 02254A08 0700a0e1
	ldm      r6, {r1, r2, r3}         ; 02254A0C 0e0096e8
	bl       CurveInit                ; 02254A10 c60bf9eb
	mov      r0, #0xd0                ; 02254A14 d000a0e3
	bl       SoundEffectPlay          ; 02254A18 edddf8eb
	mov      r0, #0xd2                ; 02254A1C d200a0e3
	str      r0, [sl, #0x9c]          ; 02254A20 9c008ae5
	ldr      r1, [sl, #0x24]          ; 02254A24 24109ae5
	mov      r0, #0x320               ; 02254A28 320ea0e3
	orr      r1, r1, #1               ; 02254A2C 011081e3
	str      r1, [sl, #0x24]          ; 02254A30 24108ae5
	add      sp, sp, #0x68            ; 02254A34 68d08de2
	str      r0, [sl, #0x20]          ; 02254A38 20008ae5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02254A3C f88fbde8
.loc_02254A40:
	add      r0, sl, #0x3c            ; 02254A40 3c008ae2
	bl       CurveStep                ; 02254A44 f60bf9eb
	mov      r5, r0                   ; 02254A48 0050a0e1
	add      r0, sl, #0x6c            ; 02254A4C 6c008ae2
	bl       CurveStep                ; 02254A50 f30bf9eb
	cmp      r5, #0                   ; 02254A54 000055e3
	cmpeq    r0, #0                   ; 02254A58 00005003
	bne      .loc_02254A94            ; 02254A5C 0c00001a
	mov      r5, #2                   ; 02254A60 0250a0e3
	ldr      r0, [sl, #0x34]          ; 02254A64 34009ae5
	mov      r1, r5                   ; 02254A68 0510a0e1
	bl       ObjFlagsSet              ; 02254A6C 84c1f8eb
	ldr      r0, [sl, #0x38]          ; 02254A70 38009ae5
	mov      r1, r5                   ; 02254A74 0510a0e1
	bl       ObjFlagsSet              ; 02254A78 81c1f8eb
	ldr      r0, [sl, #0x9c]          ; 02254A7C 9c009ae5
	bl       SoundEffectPlay          ; 02254A80 d3ddf8eb
	mov      r0, #0xd0                ; 02254A84 d000a0e3
	bl       SoundEffectStop          ; 02254A88 13def8eb
	str      r4, [sl, #0x20]          ; 02254A8C 20408ae5
	b        .loc_02254AB0            ; 02254A90 060000ea
.loc_02254A94:
	mov      r4, #2                   ; 02254A94 0240a0e3
	ldr      r0, [sl, #0x34]          ; 02254A98 34009ae5
	mov      r1, r4                   ; 02254A9C 0410a0e1
	bl       ObjFlagsClear            ; 02254AA0 81c1f8eb
	ldr      r0, [sl, #0x38]          ; 02254AA4 38009ae5
	mov      r1, r4                   ; 02254AA8 0410a0e1
	bl       ObjFlagsClear            ; 02254AAC 7ec1f8eb
.loc_02254AB0:
	ldr      r0, [sl, #0x2c]          ; 02254AB0 2c009ae5
	ldr      r1, [sl, #0x5c]          ; 02254AB4 5c109ae5
	ldr      r2, [sl, #0x60]          ; 02254AB8 60209ae5
	bl       Sub_02087388             ; 02254ABC 31caf8eb
	ldr      r0, [sl, #0x30]          ; 02254AC0 30009ae5
	ldr      r1, [sl, #0x8c]          ; 02254AC4 8c109ae5
	ldr      r2, [sl, #0x90]          ; 02254AC8 90209ae5
	bl       Sub_02087388             ; 02254ACC 2dcaf8eb
	ldr      r1, [sl, #0x5c]          ; 02254AD0 5c109ae5
	ldr      r0, [sl, #0x60]          ; 02254AD4 60009ae5
	lsl      r1, r1, #3               ; 02254AD8 8111a0e1
	lsl      r2, r0, #3               ; 02254ADC 8021a0e1
	ldr      r0, [sl, #0x34]          ; 02254AE0 34009ae5
	add      r1, r1, #0x81            ; 02254AE4 811081e2
	add      r2, r2, #0x60            ; 02254AE8 602082e2
	bl       ObjSetPosition           ; 02254AEC dcc0f8eb
	ldr      r1, [sl, #0x8c]          ; 02254AF0 8c109ae5
	ldr      r0, [sl, #0x90]          ; 02254AF4 90009ae5
	lsl      r1, r1, #3               ; 02254AF8 8111a0e1
	lsl      r2, r0, #3               ; 02254AFC 8021a0e1
	ldr      r0, [sl, #0x38]          ; 02254B00 38009ae5
	sub      r1, r1, #2               ; 02254B04 021041e2
	add      r2, r2, #0x60            ; 02254B08 602082e2
	bl       ObjSetPosition           ; 02254B0C d4c0f8eb
	add      sp, sp, #0x68            ; 02254B10 68d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02254B14 f88fbde8
.loc_02254B18:
	mov      r0, sl                   ; 02254B18 0a00a0e1
	bl       TaskDelete               ; 02254B1C 7d91f8eb
	add      sp, sp, #0x68            ; 02254B20 68d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02254B24 f88fbde8
	.word    0x000016A8          ; 02254B28
	.word    0x00002710          ; 02254B2C
	.word    0x000009AB          ; 02254B30
	.word    0x02260A60          ; 02254B34
	.word    0x02260A78          ; 02254B38
	.word    0x02260A48          ; 02254B3C
	.word    0x02260A90          ; 02254B40


Sub_02254B44::
; Leaf function (calls nothing)
; arm at 0x02254B44, 0x48 bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02254B44 10402de9
	bl       TaskGetCurrent           ; 02254B48 7c91f8eb
	mov      r4, r0                   ; 02254B4C 0040a0e1
	ldr      r0, [r4, #0x34]          ; 02254B50 340094e5
	bl       ObjDestroy               ; 02254B54 92c0f8eb
	ldr      r0, [r4, #0x38]          ; 02254B58 380094e5
	bl       ObjDestroy               ; 02254B5C 90c0f8eb
	ldr      r0, [r4, #0x2c]          ; 02254B60 2c0094e5
	bl       Sub_020872E4             ; 02254B64 dec9f8eb
	ldr      r0, [r4, #0x30]          ; 02254B68 300094e5
	bl       Sub_020872E4             ; 02254B6C dcc9f8eb
	mov      r0, #0x64                ; 02254B70 6400a0e3
	bl       ImageFree                ; 02254B74 73cdf8eb
	ldr      r0, [pc, #8]             ; 02254B78 08009fe5
	mov      r1, #0                   ; 02254B7C 0010a0e3
	str      r1, [r0]                 ; 02254B80 001080e5
	pop      {r4, pc}                 ; 02254B84 1080bde8
	.word    0x02263E7C          ; 02254B88


Sub_02254B8C::
; Leaf function (calls nothing)
; arm at 0x02254B8C, 0x20 bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02254B8C 10009fe5
	ldr      r1, [r0]                 ; 02254B90 001090e5
	cmp      r1, #0                   ; 02254B94 000051e3
	ldrne    r0, [pc, #8]             ; 02254B98 08009f15
	strne    r0, [r1, #0x1c]          ; 02254B9C 1c008115
	bx       lr                       ; 02254BA0 1eff2fe1
	.word    0x02263E7C          ; 02254BA4
	.word    0x00002710          ; 02254BA8


Sub_02254BAC::
; General logic (not yet identified)
; arm at 0x02254BAC, 0x18 bytes
; calls: Sub_02254C18
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02254BAC 08402de9
	bl       Sub_02254C18             ; 02254BB0 180000eb
	cmn      r0, #1                   ; 02254BB4 010070e3
	moveq    r0, #1                   ; 02254BB8 0100a003
	movne    r0, #0                   ; 02254BBC 0000a013
	pop      {r3, pc}                 ; 02254BC0 0880bde8


Sub_02254BC4::
; Leaf function (calls nothing)
; arm at 0x02254BC4, 0x54 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x44]          ; 02254BC4 44109fe5
	ldr      r2, [r1]                 ; 02254BC8 002091e5
	cmp      r2, #0                   ; 02254BCC 000052e3
	bxeq     lr                       ; 02254BD0 1eff2f01
	cmp      r0, #0                   ; 02254BD4 000050e3
	moveq    r0, #0x190               ; 02254BD8 190ea003
	streq    r0, [r2, #0x20]          ; 02254BDC 20008205
	bxeq     lr                       ; 02254BE0 1eff2f01
	cmp      r0, #1                   ; 02254BE4 010050e3
	moveq    r0, #0x258               ; 02254BE8 960fa003
	streq    r0, [r2, #0x20]          ; 02254BEC 20008205
	bxeq     lr                       ; 02254BF0 1eff2f01
	cmp      r0, #2                   ; 02254BF4 020050e3
	ldreq    r1, [r2, #0x1c]          ; 02254BF8 1c109205
	ldreq    r0, [pc, #0x10]          ; 02254BFC 10009f05
	cmpeq    r1, r0                   ; 02254C00 00005101
	moveq    r0, #0xc8                ; 02254C04 c800a003
	streq    r0, [r2, #0x20]          ; 02254C08 20008205
	bx       lr                       ; 02254C0C 1eff2fe1
	.word    0x02263E7C          ; 02254C10
	.word    0x000016A8          ; 02254C14


Sub_02254C18::
; Leaf function (calls nothing)
; arm at 0x02254C18, 0x54 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x40]          ; 02254C18 40109fe5
	mvn      r0, #0                   ; 02254C1C 0000e0e3
	ldr      r1, [r1]                 ; 02254C20 001091e5
	cmp      r1, #0                   ; 02254C24 000051e3
	bxeq     lr                       ; 02254C28 1eff2f01
	ldr      r1, [r1, #0x1c]          ; 02254C2C 1c1091e5
	ldr      r0, [pc, #0x2c]          ; 02254C30 2c009fe5
	cmp      r1, r0                   ; 02254C34 000051e1
	moveq    r0, #0                   ; 02254C38 0000a003
	bxeq     lr                       ; 02254C3C 1eff2f01
	cmp      r1, #0xc8                ; 02254C40 c80051e3
	moveq    r0, #1                   ; 02254C44 0100a003
	bxeq     lr                       ; 02254C48 1eff2f01
	ldr      r0, [pc, #0x14]          ; 02254C4C 14009fe5
	cmp      r1, r0                   ; 02254C50 000051e1
	moveq    r0, #3                   ; 02254C54 0300a003
	movne    r0, #2                   ; 02254C58 0200a013
	bx       lr                       ; 02254C5C 1eff2fe1
	.word    0x02263E7C          ; 02254C60
	.word    0x0000270F          ; 02254C64
	.word    0x000016A8          ; 02254C68


Sub_02254C6C::
; Leaf function (calls nothing)
; arm at 0x02254C6C, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02254C6C 10009fe5
	ldr      r0, [r0]                 ; 02254C70 000090e5
	cmp      r0, #0                   ; 02254C74 000050e3
	ldrne    r0, [r0, #0x24]          ; 02254C78 24009015
	moveq    r0, #0                   ; 02254C7C 0000a003
	bx       lr                       ; 02254C80 1eff2fe1
	.word    0x02263E7C          ; 02254C84


Sub_02254C88::
; Uses multiply instructions
; Contains a loop
; arm at 0x02254C88, 0x17C bytes
; calls: Sub_02260920
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02254C88 f8402de9
	ldr      r2, [pc, #0x15c]         ; 02254C8C 5c219fe5
	mov      r6, r0                   ; 02254C90 0060a0e1
	ldr      r0, [r2]                 ; 02254C94 000092e5
	mov      r5, r1                   ; 02254C98 0150a0e1
	mov      r1, #0x48                ; 02254C9C 4810a0e3
	mov      r2, #4                   ; 02254CA0 0420a0e3
	bl       HeapAlloc                ; 02254CA4 884ef7eb
	movs     r4, r0                   ; 02254CA8 0040b0e1
	beq      .loc_02254CB4            ; 02254CAC 0000000a
	bl       AllocCountInc            ; 02254CB0 1895f8eb
.loc_02254CB4:
	mov      r0, #0x68                ; 02254CB4 6800a0e3
	mul      r1, r6, r0               ; 02254CB8 960001e0
	ldr      r2, [pc, #0x130]         ; 02254CBC 30219fe5
	ldr      r0, [pc, #0x128]         ; 02254CC0 28019fe5
	str      r2, [r4]                 ; 02254CC4 002084e5
	ldr      r0, [r0]                 ; 02254CC8 000090e5
	mov      r2, #4                   ; 02254CCC 0420a0e3
	bl       HeapAlloc                ; 02254CD0 7d4ef7eb
	movs     r7, r0                   ; 02254CD4 0070b0e1
	beq      .loc_02254CE0            ; 02254CD8 0000000a
	bl       AllocCountInc            ; 02254CDC 0d95f8eb
.loc_02254CE0:
	mov      ip, #0                   ; 02254CE0 00c0a0e3
	str      r7, [r4, #0x10]          ; 02254CE4 107084e5
	str      ip, [r4, #4]             ; 02254CE8 04c084e5
	str      r6, [r4, #8]             ; 02254CEC 086084e5
	str      ip, [r4, #0xc]           ; 02254CF0 0cc084e5
	str      ip, [r4, #0x24]          ; 02254CF4 24c084e5
	str      ip, [r4, #0x28]          ; 02254CF8 28c084e5
	str      ip, [r4, #0x2c]          ; 02254CFC 2cc084e5
	sub      r0, ip, #1               ; 02254D00 01004ce2
	str      r0, [r4, #0x34]          ; 02254D04 340084e5
	cmp      r6, #0                   ; 02254D08 000056e3
	ble      .loc_02254D30            ; 02254D0C 070000da
	mov      r3, ip                   ; 02254D10 0c30a0e1
	mov      r0, #0x68                ; 02254D14 6800a0e3
.loc_02254D18:
	mul      r1, ip, r0               ; 02254D18 9c0001e0
	ldr      r2, [r4, #0x10]          ; 02254D1C 102094e5
	add      ip, ip, #1               ; 02254D20 01c08ce2
	str      r3, [r2, r1]             ; 02254D24 013082e7
	cmp      ip, r6                   ; 02254D28 06005ce1
	blt      .loc_02254D18            ; 02254D2C f9ffffba
.loc_02254D30:
	mov      r0, #3                   ; 02254D30 0300a0e3
	strh     r5, [r4, #0x44]          ; 02254D34 b454c4e1
	bl       Sub_02260920             ; 02254D38 f82e00eb
	mov      r7, #0                   ; 02254D3C 0070a0e3
	cmp      r0, #3                   ; 02254D40 030050e3
	ldreq    r0, [pc, #0xac]          ; 02254D44 ac009f05
	mov      r6, #2                   ; 02254D48 0260a0e3
	ldrne    r0, [pc, #0xa8]          ; 02254D4C a8009f15
	mov      r1, r6                   ; 02254D50 0610a0e1
	strh     r0, [r4, #0x46]          ; 02254D54 b604c4e1
	mov      r0, r5                   ; 02254D58 0500a0e1
	mov      r2, r7                   ; 02254D5C 0720a0e1
	mov      r3, r7                   ; 02254D60 0730a0e1
	str      r7, [sp]                 ; 02254D64 00708de5
	bl       ObjCreate                ; 02254D68 0fbff8eb
	str      r0, [r4, #0x14]          ; 02254D6C 140084e5
	ldr      r5, [pc, #0x88]          ; 02254D70 88509fe5
	mov      r1, r6                   ; 02254D74 0610a0e1
	mov      r0, r5                   ; 02254D78 0500a0e1
	mov      r2, r7                   ; 02254D7C 0720a0e1
	mov      r3, r7                   ; 02254D80 0730a0e1
	str      r7, [sp]                 ; 02254D84 00708de5
	bl       ObjCreate                ; 02254D88 07bff8eb
	str      r0, [r4, #0x18]          ; 02254D8C 180084e5
	str      r7, [sp]                 ; 02254D90 00708de5
	ldrsh    r0, [r4, #0x46]          ; 02254D94 f604d4e1
	mov      r1, r6                   ; 02254D98 0610a0e1
	mov      r2, r7                   ; 02254D9C 0720a0e1
	mov      r3, r7                   ; 02254DA0 0730a0e1
	bl       ObjCreate                ; 02254DA4 00bff8eb
	str      r0, [r4, #0x1c]          ; 02254DA8 1c0084e5
	mov      r1, r6                   ; 02254DAC 0610a0e1
	add      r0, r5, #3               ; 02254DB0 030085e2
	mov      r2, r7                   ; 02254DB4 0720a0e1
	mov      r3, r7                   ; 02254DB8 0730a0e1
	str      r7, [sp]                 ; 02254DBC 00708de5
	bl       ObjCreate                ; 02254DC0 f9bef8eb
	str      r0, [r4, #0x20]          ; 02254DC4 200084e5
	mov      r5, r6                   ; 02254DC8 0650a0e1
.loc_02254DCC:
	add      r0, r4, r7, lsl #2       ; 02254DCC 070184e0
	ldr      r0, [r0, #0x14]          ; 02254DD0 140090e5
	mov      r1, r5                   ; 02254DD4 0510a0e1
	bl       ObjFlagsSet              ; 02254DD8 a9c0f8eb
	add      r7, r7, #1               ; 02254DDC 017087e2
	cmp      r7, #4                   ; 02254DE0 040057e3
	blt      .loc_02254DCC            ; 02254DE4 f8ffffba
	mov      r0, r4                   ; 02254DE8 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02254DEC f880bde8
	.word    0x02173614          ; 02254DF0
	.word    0x44555354          ; 02254DF4
	.word    0x000009A6          ; 02254DF8
	.word    0x000009A7          ; 02254DFC
	.word    0x000009AF          ; 02254E00


Sub_02254E04::
; General logic (not yet identified)
; arm at 0x02254E04, 0x58 bytes
; calls: Thunk_02256558
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02254E04 70402de9
	mov      r6, r0                   ; 02254E08 0060a0e1
	mov      r5, r1                   ; 02254E0C 0150a0e1
	mov      r4, r2                   ; 02254E10 0240a0e1
	bl       Thunk_02256558           ; 02254E14 cf0500eb
	ldr      r2, [r0, #0x30]          ; 02254E18 302090e5
	ldr      r0, [r2, #4]             ; 02254E1C 040092e5
	tst      r0, #4                   ; 02254E20 040010e3
	beq      .loc_02254E30            ; 02254E24 0100000a
	tst      r0, #2                   ; 02254E28 020010e3
	popeq    {r4, r5, r6, pc}         ; 02254E2C 7080bd08
.loc_02254E30:
	str      r5, [r2, #0x24]          ; 02254E30 245082e5
	str      r4, [r2, #0x28]          ; 02254E34 284082e5
	str      r4, [r2, #0x2c]          ; 02254E38 2c4082e5
	mov      r0, #0                   ; 02254E3C 0000a0e3
	str      r0, [r2, #0x30]          ; 02254E40 300082e5
	and      r0, r6, #0xe             ; 02254E44 0e0006e2
	ldr      r1, [r2, #4]             ; 02254E48 041092e5
	orr      r0, r0, #4               ; 02254E4C 040080e3
	orr      r0, r1, r0               ; 02254E50 000081e1
	str      r0, [r2, #4]             ; 02254E54 040082e5
	pop      {r4, r5, r6, pc}         ; 02254E58 7080bde8


Sub_02254E5C::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02254E5C, 0xC0 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02254E5C 70402de9
	mov      r5, r0                   ; 02254E60 0050a0e1
	ldr      r1, [r5]                 ; 02254E64 001095e5
	ldr      r0, [pc, #0xa4]          ; 02254E68 a4009fe5
	cmp      r1, r0                   ; 02254E6C 000051e1
	popne    {r4, r5, r6, pc}         ; 02254E70 7080bd18
	ldr      r0, [r5, #8]             ; 02254E74 080095e5
	mov      r4, #0                   ; 02254E78 0040a0e3
	cmp      r0, #0                   ; 02254E7C 000050e3
	ble      .loc_02254EB8            ; 02254E80 0c0000da
	mov      r6, #0x68                ; 02254E84 6860a0e3
.loc_02254E88:
	mul      r1, r4, r6               ; 02254E88 940601e0
	ldr      r2, [r5, #0x10]          ; 02254E8C 102095e5
	ldr      r0, [r2, r1]             ; 02254E90 010092e7
	add      r1, r2, r1               ; 02254E94 011082e0
	tst      r0, #1                   ; 02254E98 010010e3
	beq      .loc_02254EA8            ; 02254E9C 0100000a
	ldr      r0, [r1, #8]             ; 02254EA0 080091e5
	bl       ObjDestroy               ; 02254EA4 bebff8eb
.loc_02254EA8:
	ldr      r0, [r5, #8]             ; 02254EA8 080095e5
	add      r4, r4, #1               ; 02254EAC 014084e2
	cmp      r4, r0                   ; 02254EB0 000054e1
	blt      .loc_02254E88            ; 02254EB4 f3ffffba
.loc_02254EB8:
	mov      r4, #0                   ; 02254EB8 0040a0e3
.loc_02254EBC:
	add      r0, r5, r4, lsl #2       ; 02254EBC 040185e0
	ldr      r0, [r0, #0x14]          ; 02254EC0 140090e5
	bl       ObjDestroy               ; 02254EC4 b6bff8eb
	add      r4, r4, #1               ; 02254EC8 014084e2
	cmp      r4, #4                   ; 02254ECC 040054e3
	blt      .loc_02254EBC            ; 02254ED0 f9ffffba
	ldr      r4, [r5, #0x10]          ; 02254ED4 104095e5
	cmp      r4, #0                   ; 02254ED8 000054e3
	beq      .loc_02254EE4            ; 02254EDC 0000000a
	bl       AllocCountDec            ; 02254EE0 9294f8eb
.loc_02254EE4:
	ldr      r0, [pc, #0x2c]          ; 02254EE4 2c009fe5
	mov      r1, r4                   ; 02254EE8 0410a0e1
	ldr      r0, [r0]                 ; 02254EEC 000090e5
	bl       HeapFree                 ; 02254EF0 014ef7eb
	cmp      r5, #0                   ; 02254EF4 000055e3
	beq      .loc_02254F00            ; 02254EF8 0000000a
	bl       AllocCountDec            ; 02254EFC 8b94f8eb
.loc_02254F00:
	ldr      r0, [pc, #0x10]          ; 02254F00 10009fe5
	mov      r1, r5                   ; 02254F04 0510a0e1
	ldr      r0, [r0]                 ; 02254F08 000090e5
	bl       HeapFree                 ; 02254F0C fa4df7eb
	pop      {r4, r5, r6, pc}         ; 02254F10 7080bde8
	.word    0x44555354          ; 02254F14
	.word    0x02173614          ; 02254F18


Memcpy_02254F1C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02254F1C, 0x5C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02254F1C f0412de9
	mov      r6, r0                   ; 02254F20 0060a0e1
	ldr      r0, [r6, #8]             ; 02254F24 080096e5
	mov      r4, #0                   ; 02254F28 0040a0e3
	cmp      r0, #0                   ; 02254F2C 000050e3
	pople    {r4, r5, r6, r7, r8, pc} ; 02254F30 f081bdd8
	mov      r8, r4                   ; 02254F34 0480a0e1
	mov      r7, #0x68                ; 02254F38 6870a0e3
.loc_02254F3C:
	mul      r5, r4, r7               ; 02254F3C 940705e0
	ldr      r1, [r6, #0x10]          ; 02254F40 101096e5
	ldr      r0, [r1, r5]             ; 02254F44 050091e7
	add      r1, r1, r5               ; 02254F48 051081e0
	cmp      r0, #0                   ; 02254F4C 000050e3
	beq      .loc_02254F64            ; 02254F50 0300000a
	ldr      r0, [r1, #8]             ; 02254F54 080091e5
	bl       ObjDestroy               ; 02254F58 91bff8eb
	ldr      r0, [r6, #0x10]          ; 02254F5C 100096e5
	str      r8, [r0, r5]             ; 02254F60 058080e7
.loc_02254F64:
	ldr      r0, [r6, #8]             ; 02254F64 080096e5
	add      r4, r4, #1               ; 02254F68 014084e2
	cmp      r4, r0                   ; 02254F6C 000054e1
	blt      .loc_02254F3C            ; 02254F70 f1ffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 02254F74 f081bde8


Sub_02254F78::
; General logic (not yet identified)
; arm at 0x02254F78, 0x78 bytes
; calls: Thunk_02256558, Sub_0225512C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02254F78 f8402de9
	sub      sp, sp, #0x20            ; 02254F7C 20d04de2
	mov      r7, r0                   ; 02254F80 0070a0e1
	mov      r6, r1                   ; 02254F84 0160a0e1
	mov      r5, r2                   ; 02254F88 0250a0e1
	mov      r4, r3                   ; 02254F8C 0340a0e1
	bl       Thunk_02256558           ; 02254F90 700500eb
	cmp      r0, #0                   ; 02254F94 000050e3
	addeq    sp, sp, #0x20            ; 02254F98 20d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 02254F9C f880bd08
	mov      r1, #1                   ; 02254FA0 0110a0e3
	str      r1, [sp]                 ; 02254FA4 00108de5
	str      r1, [sp, #4]             ; 02254FA8 04108de5
	str      r1, [sp, #8]             ; 02254FAC 08108de5
	mov      r2, #0                   ; 02254FB0 0020a0e3
	ldr      r1, [sp, #0x40]          ; 02254FB4 40109de5
	str      r2, [sp, #0xc]           ; 02254FB8 0c208de5
	ldr      r2, [sp, #0x3c]          ; 02254FBC 3c209de5
	str      r1, [sp, #0x10]          ; 02254FC0 10108de5
	ldr      r1, [sp, #0x38]          ; 02254FC4 38109de5
	str      r2, [sp, #0x14]          ; 02254FC8 14208de5
	str      r1, [sp, #0x18]          ; 02254FCC 18108de5
	str      r4, [sp, #0x1c]          ; 02254FD0 1c408de5
	ldr      r0, [r0, #0x30]          ; 02254FD4 300090e5
	mov      r1, r7                   ; 02254FD8 0710a0e1
	mov      r2, r6                   ; 02254FDC 0620a0e1
	mov      r3, r5                   ; 02254FE0 0530a0e1
	bl       Sub_0225512C             ; 02254FE4 500000eb
	add      sp, sp, #0x20            ; 02254FE8 20d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02254FEC f880bde8


Sub_02254FF0::
; Contains a loop
; arm at 0x02254FF0, 0x13C bytes
; calls: Sub_0225512C
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02254FF0 f0412de9
	sub      sp, sp, #0x20            ; 02254FF4 20d04de2
	ldr      r8, [sp, #0x40]          ; 02254FF8 40809de5
	mov      r7, r0                   ; 02254FFC 0070a0e1
	mov      r6, r1                   ; 02255000 0160a0e1
	mov      r5, r2                   ; 02255004 0250a0e1
	mov      r4, r3                   ; 02255008 0340a0e1
	tst      r8, #0x80                ; 0225500C 800018e3
	beq      .loc_0225502C            ; 02255010 0500000a
	mov      lr, #1                   ; 02255014 01e0a0e3
	mov      r3, lr                   ; 02255018 0e30a0e1
	mov      r1, lr                   ; 0225501C 0e10a0e1
	ldr      ip, [pc, #0xf8]          ; 02255020 f8c09fe5
	mov      r8, #0x40                ; 02255024 4080a0e3
	b        .loc_022550E4            ; 02255028 2d0000ea
.loc_0225502C:
	tst      r8, #0x20                ; 0225502C 200018e3
	beq      .loc_02255054            ; 02255030 0700000a
	mov      r0, #4                   ; 02255034 0400a0e3
	bl       RandRange                ; 02255038 6d90f8eb
	add      lr, r0, #1               ; 0225503C 01e080e2
	ldrsh    ip, [r7, #0x46]          ; 02255040 f6c4d7e1
	mov      r3, #1                   ; 02255044 0130a0e3
.loc_02255048:
	mov      r1, #2                   ; 02255048 0210a0e3
	mov      r8, #0x10                ; 0225504C 1080a0e3
	b        .loc_022550E4            ; 02255050 230000ea
.loc_02255054:
	tst      r8, #0x40                ; 02255054 400018e3
	beq      .loc_02255074            ; 02255058 0500000a
	mov      r0, #4                   ; 0225505C 0400a0e3
	bl       RandRange                ; 02255060 6390f8eb
	mov      r3, #1                   ; 02255064 0130a0e3
	add      lr, r0, #1               ; 02255068 01e080e2
	rsb      ip, r3, #0x9b0           ; 0225506C 9bce63e2
	b        .loc_02255048            ; 02255070 f4ffffea
.loc_02255074:
	tst      r8, #8                   ; 02255074 080018e3
	beq      .loc_02255094            ; 02255078 0500000a
	mov      r0, #4                   ; 0225507C 0400a0e3
	bl       RandRange                ; 02255080 5b90f8eb
	add      lr, r0, #1               ; 02255084 01e080e2
	ldrsh    ip, [r7, #0x44]          ; 02255088 f4c4d7e1
	mov      r3, #3                   ; 0225508C 0330a0e3
	b        .loc_02255048            ; 02255090 ecffffea
.loc_02255094:
	tst      r8, #0x10                ; 02255094 100018e3
	beq      .loc_022550AC            ; 02255098 0300000a
	mov      lr, #1                   ; 0225509C 01e0a0e3
	mov      r3, #6                   ; 022550A0 0630a0e3
	ldr      ip, [pc, #0x78]          ; 022550A4 78c09fe5
	b        .loc_02255048            ; 022550A8 e6ffffea
.loc_022550AC:
	tst      r8, #4                   ; 022550AC 040018e3
	mov      r0, #4                   ; 022550B0 0400a0e3
	mov      r8, #0x10                ; 022550B4 1080a0e3
	beq      .loc_022550D0            ; 022550B8 0400000a
	bl       RandRange                ; 022550BC 4c90f8eb
	add      lr, r0, #1               ; 022550C0 01e080e2
	mov      r3, #6                   ; 022550C4 0630a0e3
	ldr      ip, [pc, #0x58]          ; 022550C8 58c09fe5
	b        .loc_022550E0            ; 022550CC 030000ea
.loc_022550D0:
	bl       RandRange                ; 022550D0 4790f8eb
	ldrsh    ip, [r7, #0x44]          ; 022550D4 f4c4d7e1
	add      lr, r0, #1               ; 022550D8 01e080e2
	mov      r3, #6                   ; 022550DC 0630a0e3
.loc_022550E0:
	mov      r1, #2                   ; 022550E0 0210a0e3
.loc_022550E4:
	ldr      r2, [sp, #0x38]          ; 022550E4 38209de5
	ldr      r0, [sp, #0x3c]          ; 022550E8 3c009de5
	stm      sp, {r2, r3, lr}         ; 022550EC 0c408de8
	str      r4, [sp, #0xc]           ; 022550F0 0c408de5
	str      r8, [sp, #0x10]          ; 022550F4 10808de5
	str      r0, [sp, #0x14]          ; 022550F8 14008de5
	mov      r0, r7                   ; 022550FC 0700a0e1
	mov      r2, r6                   ; 02255100 0620a0e1
	mov      r3, r5                   ; 02255104 0530a0e1
	str      ip, [sp, #0x18]          ; 02255108 18c08de5
	mov      r4, #0                   ; 0225510C 0040a0e3
	str      r4, [sp, #0x1c]          ; 02255110 1c408de5
	bl       Sub_0225512C             ; 02255114 040000eb
	add      sp, sp, #0x20            ; 02255118 20d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0225511C f081bde8
	.word    0x000009B9          ; 02255120
	.word    0x000009B2          ; 02255124
	.word    0x000009AF          ; 02255128


Sub_0225512C::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225512C, 0x230 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225512C f04f2de9
	sub      sp, sp, #0x44            ; 02255130 44d04de2
	ldr      r4, [sp, #0x68]          ; 02255134 68409de5
	mov      sl, r0                   ; 02255138 00a0a0e1
	mov      r0, r4                   ; 0225513C 0400a0e1
	cmp      r0, #0                   ; 02255140 000050e3
	ldr      r0, [sp, #0x6c]          ; 02255144 6c009de5
	ldr      sb, [sp, #0x74]          ; 02255148 74909de5
	str      r0, [sp, #0x6c]          ; 0225514C 6c008de5
	ldr      r0, [sp, #0x70]          ; 02255150 70009de5
	ldr      r8, [sp, #0x78]          ; 02255154 78809de5
	str      r0, [sp, #0x70]          ; 02255158 70008de5
	ldr      r0, [sp, #0x80]          ; 0225515C 80009de5
	ldr      r7, [sp, #0x7c]          ; 02255160 7c709de5
	str      r0, [sp, #0x80]          ; 02255164 80008de5
	ldr      r0, [sp, #0x84]          ; 02255168 84009de5
	str      r4, [sp, #0x68]          ; 0225516C 68408de5
	str      r1, [sp, #0x10]          ; 02255170 10108de5
	str      r2, [sp, #0x14]          ; 02255174 14208de5
	str      r3, [sp, #0x18]          ; 02255178 18308de5
	str      r0, [sp, #0x84]          ; 0225517C 84008de5
	mov      fp, #0                   ; 02255180 00b0a0e3
	addle    sp, sp, #0x44            ; 02255184 44d08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255188 f08fbdd8
	lsl      r0, sb, #1               ; 0225518C 8900a0e1
	lsl      r0, r0, #0x10            ; 02255190 0008a0e1
	lsr      r5, r0, #0x10            ; 02255194 2058a0e1
	mvn      r0, #0                   ; 02255198 0000e0e3
	sub      r4, sp, #0xc             ; 0225519C 0c404de2
	str      r0, [sp, #0x1c]          ; 022551A0 1c008de5
.loc_022551A4:
	ldr      r2, [sl, #0xc]           ; 022551A4 0c209ae5
	mov      r0, #0x68                ; 022551A8 6800a0e3
	mul      r6, r2, r0               ; 022551AC 920006e0
	ldr      r1, [sl, #0x10]          ; 022551B0 10109ae5
	ldr      r0, [r1, r6]             ; 022551B4 060091e7
	add      r2, r1, r6               ; 022551B8 062081e0
	cmp      r0, #0                   ; 022551BC 000050e3
	beq      .loc_022551CC            ; 022551C0 0100000a
	ldr      r0, [r2, #8]             ; 022551C4 080092e5
	bl       ObjDestroy               ; 022551C8 f5bef8eb
.loc_022551CC:
	ldr      r2, [sl, #0x10]          ; 022551CC 10209ae5
	mov      r1, #3                   ; 022551D0 0310a0e3
	str      r1, [r2, r6]             ; 022551D4 061082e7
	ldr      r1, [sp, #0x70]          ; 022551D8 70109de5
	add      r6, r2, r6               ; 022551DC 066082e0
	mov      r0, #8                   ; 022551E0 0800a0e3
	str      r1, [r6, #4]             ; 022551E4 041086e5
	bl       RandRange                ; 022551E8 0190f8eb
	str      r0, [r6, #0x5c]          ; 022551EC 5c0086e5
	ldr      r0, [sp, #0x6c]          ; 022551F0 6c009de5
	str      r8, [r6, #0x64]          ; 022551F4 648086e5
	str      r0, [r6, #0x60]          ; 022551F8 600086e5
	mov      r0, r5                   ; 022551FC 0500a0e1
	bl       RandRange                ; 02255200 fb8ff8eb
	sub      r0, r0, sb               ; 02255204 090040e0
	lsl      r0, r0, #1               ; 02255208 8000a0e1
	str      r0, [r6, #0x54]          ; 0225520C 540086e5
	mov      r0, r5                   ; 02255210 0500a0e1
	bl       RandRange                ; 02255214 f68ff8eb
	subs     r0, r0, sb               ; 02255218 090050e0
	ldr      r1, [sp, #0x18]          ; 0225521C 18109de5
	str      r0, [r6, #0x58]          ; 02255220 580086e5
	add      r2, r1, r0               ; 02255224 002081e0
	ldr      r3, [r6, #0x54]          ; 02255228 543096e5
	ldr      r1, [sp, #0x14]          ; 0225522C 14109de5
	add      lr, r6, #0x3c            ; 02255230 3ce086e2
	add      r3, r1, r3               ; 02255234 033081e0
	str      r3, [r6, #0x3c]          ; 02255238 3c3086e5
	str      r2, [r6, #0x40]          ; 0225523C 402086e5
	ldr      r1, [r6, #0x54]          ; 02255240 541096e5
	add      r1, r3, r1               ; 02255244 011083e0
	str      r1, [r6, #0x44]          ; 02255248 441086e5
	movpl    r3, r0                   ; 0225524C 0030a051
	ldr      r2, [r6, #0x40]          ; 02255250 402096e5
	ldr      ip, [r6, #4]             ; 02255254 04c096e5
	rsbmi    r3, r0, #0               ; 02255258 00306042
	mul      r3, ip, r3               ; 0225525C 9c0303e0
	ldr      r1, [r6, #0x60]          ; 02255260 601096e5
	add      r2, r2, r0               ; 02255264 002082e0
	mul      r3, r1, r3               ; 02255268 910303e0
	sub      r1, r2, r3               ; 0225526C 031042e0
	str      r1, [r6, #0x48]          ; 02255270 481086e5
	ldr      r2, [r6, #0x3c]          ; 02255274 3c2096e5
	ldr      r1, [r6, #0x54]          ; 02255278 541096e5
	add      r0, r6, #0xc             ; 0225527C 0c0086e2
	add      r1, r2, r1, lsl #1       ; 02255280 811082e0
	str      r1, [r6, #0x4c]          ; 02255284 4c1086e5
	ldr      r2, [r6, #0x40]          ; 02255288 402096e5
	ldr      r1, [r6, #0x58]          ; 0225528C 581096e5
	mov      ip, r4                   ; 02255290 04c0a0e1
	add      r1, r2, r1, lsl #1       ; 02255294 811082e0
	str      r1, [r6, #0x50]          ; 02255298 501086e5
	str      r0, [sp, #0xc]           ; 0225529C 0c008de5
	ldm      lr!, {r0, r1, r2, r3}    ; 022552A0 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 022552A4 0f00ace8
	ldm      lr, {r0, r1}             ; 022552A8 03009ee8
	stm      ip, {r0, r1}             ; 022552AC 03008ce8
	mov      r0, r8                   ; 022552B0 0800a0e1
	ldm      r4, {r1, r2, r3}         ; 022552B4 0e0094e8
	bl       CurveInit                ; 022552B8 9c09f9eb
	ldr      r0, [sp, #0x1c]          ; 022552BC 1c009de5
	cmp      r7, r0                   ; 022552C0 000057e1
	bne      .loc_022552D4            ; 022552C4 0200001a
	mov      r0, #4                   ; 022552C8 0400a0e3
	bl       RandRange                ; 022552CC c88ff8eb
	mov      r7, r0                   ; 022552D0 0070a0e1
.loc_022552D4:
	mov      r0, #0x25                ; 022552D4 2500a0e3
	str      r0, [sp, #0x20]          ; 022552D8 20008de5
	lsl      r0, r7, #0x10            ; 022552DC 0708a0e1
	lsr      r0, r0, #0x10            ; 022552E0 2008a0e1
	str      r0, [sp, #0x30]          ; 022552E4 30008de5
	ldr      r1, [r6, #0x3c]          ; 022552E8 3c1096e5
	ldr      r0, [sp, #0x80]          ; 022552EC 80009de5
	str      r1, [sp, #0x24]          ; 022552F0 24108de5
	ldr      r2, [r6, #0x40]          ; 022552F4 402096e5
	ldr      r1, [sp, #0x10]          ; 022552F8 10109de5
	str      r2, [sp, #0x28]          ; 022552FC 28208de5
	mov      r2, #0                   ; 02255300 0020a0e3
	strb     r2, [sp, #0x38]          ; 02255304 3820cde5
	add      r2, sp, #0x20            ; 02255308 20208de2
	str      r2, [sp]                 ; 0225530C 00208de5
	ldr      r2, [sp, #0x84]          ; 02255310 84209de5
	mov      r3, #0                   ; 02255314 0030a0e3
	bl       ObjCreate                ; 02255318 a3bdf8eb
	str      r0, [r6, #8]             ; 0225531C 080086e5
	mov      r1, #2                   ; 02255320 0210a0e3
	bl       Sub_0208504C             ; 02255324 48bff8eb
	ldr      r1, [sl, #0xc]           ; 02255328 0c109ae5
	ldr      r0, [sl, #8]             ; 0225532C 08009ae5
	add      r1, r1, #1               ; 02255330 011081e2
	cmp      r1, r0                   ; 02255334 000051e1
	str      r1, [sl, #0xc]           ; 02255338 0c108ae5
	movge    r0, #0                   ; 0225533C 0000a0a3
	strge    r0, [sl, #0xc]           ; 02255340 0c008aa5
	ldr      r0, [sp, #0x68]          ; 02255344 68009de5
	add      fp, fp, #1               ; 02255348 01b08be2
	cmp      fp, r0                   ; 0225534C 00005be1
	blt      .loc_022551A4            ; 02255350 93ffffba
	add      sp, sp, #0x44            ; 02255354 44d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02255358 f08fbde8


Sub_0225535C::
; General logic (not yet identified)
; arm at 0x0225535C, 0x20 bytes
; calls: Sub_0225537C, Sub_022554F8, Sub_022555A4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225535C 10402de9
	mov      r4, r0                   ; 02255360 0040a0e1
	bl       Sub_0225537C             ; 02255364 040000eb
	mov      r0, r4                   ; 02255368 0400a0e1
	bl       Sub_022554F8             ; 0225536C 610000eb
	mov      r0, r4                   ; 02255370 0400a0e1
	bl       Sub_022555A4             ; 02255374 8a0000eb
	pop      {r4, pc}                 ; 02255378 1080bde8


Sub_0225537C::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225537C, 0x17C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0225537C f0472de9
	sub      sp, sp, #0x10            ; 02255380 10d04de2
	mov      sb, r0                   ; 02255384 0090a0e1
	ldr      r0, [sb, #8]             ; 02255388 080099e5
	mov      r7, #0                   ; 0225538C 0070a0e3
	cmp      r0, #0                   ; 02255390 000050e3
	addle    sp, sp, #0x10            ; 02255394 10d08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02255398 f087bdd8
	sub      r5, sp, #0xc             ; 0225539C 0c504de2
	mov      r4, r7                   ; 022553A0 0740a0e1
	mov      r6, #2                   ; 022553A4 0260a0e3
	mov      sl, #0x68                ; 022553A8 68a0a0e3
.loc_022553AC:
	mul      r1, r7, sl               ; 022553AC 970a01e0
	ldr      r2, [sb, #0x10]          ; 022553B0 102099e5
	ldr      r0, [r2, r1]             ; 022553B4 010092e7
	add      r8, r2, r1               ; 022553B8 018082e0
	tst      r0, #1                   ; 022553BC 010010e3
	beq      .loc_022554E0            ; 022553C0 4600000a
	tst      r0, #2                   ; 022553C4 020010e3
	beq      .loc_022553FC            ; 022553C8 0b00000a
	ldr      r0, [r8, #0x5c]          ; 022553CC 5c0098e5
	sub      r0, r0, #1               ; 022553D0 010040e2
	str      r0, [r8, #0x5c]          ; 022553D4 5c0088e5
	cmp      r0, #1                   ; 022553D8 010050e3
	bge      .loc_022554E0            ; 022553DC 3f0000aa
	ldr      r0, [r8]                 ; 022553E0 000098e5
	mov      r1, r6                   ; 022553E4 0610a0e1
	bic      r0, r0, #2               ; 022553E8 0200c0e3
	str      r0, [r8]                 ; 022553EC 000088e5
	ldr      r0, [r8, #8]             ; 022553F0 080098e5
	bl       ObjFlagsClear            ; 022553F4 2cbff8eb
	b        .loc_022554E0            ; 022553F8 380000ea
.loc_022553FC:
	add      r0, r8, #0xc             ; 022553FC 0c0088e2
	bl       CurveStep                ; 02255400 8709f9eb
	cmp      r0, #0                   ; 02255404 000050e3
	bne      .loc_022554B8            ; 02255408 2a00001a
	ldr      r0, [r8, #4]             ; 0225540C 040098e5
	sub      r0, r0, #1               ; 02255410 010040e2
	str      r0, [r8, #4]             ; 02255414 040088e5
	cmp      r0, #0                   ; 02255418 000050e3
	ble      .loc_022554B8            ; 0225541C 250000da
	ldr      r1, [r8, #0x4c]          ; 02255420 4c1098e5
	mov      ip, r5                   ; 02255424 05c0a0e1
	str      r1, [r8, #0x3c]          ; 02255428 3c1088e5
	ldr      r0, [r8, #0x50]          ; 0225542C 500098e5
	add      lr, r8, #0x3c            ; 02255430 3ce088e2
	str      r0, [r8, #0x40]          ; 02255434 400088e5
	ldr      r0, [r8, #0x54]          ; 02255438 540098e5
	add      r0, r1, r0               ; 0225543C 000081e0
	str      r0, [r8, #0x44]          ; 02255440 440088e5
	ldr      r3, [r8, #0x58]          ; 02255444 583098e5
	ldr      r0, [r8, #4]             ; 02255448 040098e5
	mov      r1, r3                   ; 0225544C 0310a0e1
	cmp      r3, #0                   ; 02255450 000053e3
	rsblt    r1, r3, #0               ; 02255454 001063b2
	mul      r1, r0, r1               ; 02255458 900101e0
	ldr      r0, [r8, #0x60]          ; 0225545C 600098e5
	ldr      r2, [r8, #0x40]          ; 02255460 402098e5
	mul      r1, r0, r1               ; 02255464 900101e0
	add      r2, r2, r3               ; 02255468 032082e0
	sub      r0, r2, r1               ; 0225546C 010042e0
	str      r0, [r8, #0x48]          ; 02255470 480088e5
	ldr      r2, [r8, #0x3c]          ; 02255474 3c2098e5
	ldr      r1, [r8, #0x54]          ; 02255478 541098e5
	add      r0, r8, #0xc             ; 0225547C 0c0088e2
	add      r1, r2, r1, lsl #1       ; 02255480 811082e0
	str      r1, [r8, #0x4c]          ; 02255484 4c1088e5
	ldr      r2, [r8, #0x40]          ; 02255488 402098e5
	ldr      r1, [r8, #0x58]          ; 0225548C 581098e5
	add      r1, r2, r1, lsl #1       ; 02255490 811082e0
	str      r1, [r8, #0x50]          ; 02255494 501088e5
	str      r0, [sp, #0xc]           ; 02255498 0c008de5
	ldm      lr!, {r0, r1, r2, r3}    ; 0225549C 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 022554A0 0f00ace8
	ldm      lr, {r0, r1}             ; 022554A4 03009ee8
	stm      ip, {r0, r1}             ; 022554A8 03008ce8
	ldr      r0, [r8, #0x64]          ; 022554AC 640098e5
	ldm      r5, {r1, r2, r3}         ; 022554B0 0e0095e8
	bl       CurveInit                ; 022554B4 1d09f9eb
.loc_022554B8:
	ldr      r0, [r8, #8]             ; 022554B8 080098e5
	ldr      r1, [r8, #0x2c]          ; 022554BC 2c1098e5
	ldr      r2, [r8, #0x30]          ; 022554C0 302098e5
	bl       ObjSetPosition           ; 022554C4 66bef8eb
	ldr      r0, [r8, #4]             ; 022554C8 040098e5
	cmp      r0, #0                   ; 022554CC 000050e3
	bne      .loc_022554E0            ; 022554D0 0200001a
	ldr      r0, [r8, #8]             ; 022554D4 080098e5
	bl       ObjDestroy               ; 022554D8 31bef8eb
	str      r4, [r8]                 ; 022554DC 004088e5
.loc_022554E0:
	ldr      r0, [sb, #8]             ; 022554E0 080099e5
	add      r7, r7, #1               ; 022554E4 017087e2
	cmp      r7, r0                   ; 022554E8 000057e1
	blt      .loc_022553AC            ; 022554EC aeffffba
	add      sp, sp, #0x10            ; 022554F0 10d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 022554F4 f087bde8


Sub_022554F8::
; General logic (not yet identified)
; arm at 0x022554F8, 0xAC bytes
; calls: Sub_02259934
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 022554F8 10402de9
	mov      r4, r0                   ; 022554FC 0040a0e1
	ldr      r1, [r4, #4]             ; 02255500 041094e5
	mov      r2, #1                   ; 02255504 0120a0e3
	tst      r1, #4                   ; 02255508 040011e3
	popeq    {r4, pc}                 ; 0225550C 1080bd08
	ldr      r0, [r4, #0x30]          ; 02255510 300094e5
	sub      r0, r0, #1               ; 02255514 010040e2
	str      r0, [r4, #0x30]          ; 02255518 300084e5
	cmp      r0, #1                   ; 0225551C 010050e3
	bge      .loc_02255558            ; 02255520 0c0000aa
	tst      r1, #8                   ; 02255524 080011e3
	beq      .loc_0225553C            ; 02255528 0300000a
	ldr      r0, [r4, #0x2c]          ; 0225552C 2c0094e5
	sub      r0, r0, #1               ; 02255530 010040e2
	str      r0, [r4, #0x2c]          ; 02255534 2c0084e5
	b        .loc_02255548            ; 02255538 020000ea
.loc_0225553C:
	ldr      r0, [r4, #0x24]          ; 0225553C 240094e5
	sub      r0, r0, #1               ; 02255540 010040e2
	str      r0, [r4, #0x24]          ; 02255544 240084e5
.loc_02255548:
	cmp      r0, #1                   ; 02255548 010050e3
	mov      r0, #3                   ; 0225554C 0300a0e3
	movlt    r2, #0                   ; 02255550 0020a0b3
	str      r0, [r4, #0x30]          ; 02255554 300084e5
.loc_02255558:
	cmp      r2, #0                   ; 02255558 000052e3
	bne      .loc_0225557C            ; 0225555C 0600001a
	ldr      r1, [r4, #4]             ; 02255560 041094e5
	mov      r0, #0                   ; 02255564 0000a0e3
	bic      r2, r1, #4               ; 02255568 0420c1e3
	mov      r1, r0                   ; 0225556C 0010a0e1
	str      r2, [r4, #4]             ; 02255570 042084e5
	bl       Sub_02259934             ; 02255574 ee1000eb
	pop      {r4, pc}                 ; 02255578 1080bde8
.loc_0225557C:
	ldr      r0, [r4, #0x2c]          ; 0225557C 2c0094e5
	lsl      r0, r0, #0x10            ; 02255580 0008a0e1
	lsr      r0, r0, #0x10            ; 02255584 2008a0e1
	bl       RandRange                ; 02255588 198ff8eb
	ldr      r2, [r4, #0x2c]          ; 0225558C 2c2094e5
	mov      r1, #0                   ; 02255590 0010a0e3
	add      r2, r2, r2, lsr #31      ; 02255594 a22f82e0
	sub      r0, r0, r2, asr #1       ; 02255598 c20040e0
	bl       Sub_02259934             ; 0225559C e41000eb
	pop      {r4, pc}                 ; 022555A0 1080bde8


Sub_022555A4::
; General logic (not yet identified)
; arm at 0x022555A4, 0xBC bytes
; calls: Sub_022565A0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 022555A4 10402de9
	mov      r4, r0                   ; 022555A8 0040a0e1
	ldr      r0, [r4, #0x34]          ; 022555AC 340094e5
	cmn      r0, #1                   ; 022555B0 010070e3
	bne      .loc_022555EC            ; 022555B4 0c00001a
	mov      r0, #0x80                ; 022555B8 8000a0e3
	bl       Sub_022565A0             ; 022555BC f70300eb
	cmp      r0, #0                   ; 022555C0 000050e3
	popeq    {r4, pc}                 ; 022555C4 1080bd08
	ldr      r3, [r0, #8]             ; 022555C8 083090e5
	mov      r1, #0x1f                ; 022555CC 1f10a0e3
	sub      r0, r1, #0x21            ; 022555D0 210041e2
	mov      r2, #0                   ; 022555D4 0020a0e3
	str      r3, [r4, #0x34]          ; 022555D8 343084e5
	str      r2, [r4, #0x38]          ; 022555DC 382084e5
	str      r1, [r4, #0x3c]          ; 022555E0 3c1084e5
	str      r0, [r4, #0x40]          ; 022555E4 400084e5
	pop      {r4, pc}                 ; 022555E8 1080bde8
.loc_022555EC:
	ldr      r0, [r4, #0x38]          ; 022555EC 380094e5
	sub      r0, r0, #1               ; 022555F0 010040e2
	str      r0, [r4, #0x38]          ; 022555F4 380084e5
	cmp      r0, #1                   ; 022555F8 010050e3
	popge    {r4, pc}                 ; 022555FC 1080bda8
	ldr      r1, [r4, #0x3c]          ; 02255600 3c1094e5
	ldr      r0, [r4, #0x40]          ; 02255604 400094e5
	mov      r2, #2                   ; 02255608 0220a0e3
	add      r0, r1, r0               ; 0225560C 000081e0
	cmp      r0, #8                   ; 02255610 080050e3
	str      r0, [r4, #0x3c]          ; 02255614 3c0084e5
	movle    r0, #8                   ; 02255618 0800a0d3
	str      r2, [r4, #0x38]          ; 0225561C 382084e5
	strle    r0, [r4, #0x3c]          ; 02255620 3c0084d5
	strle    r2, [r4, #0x40]          ; 02255624 402084d5
	ble      .loc_02255640            ; 02255628 040000da
	cmp      r0, #0x1f                ; 0225562C 1f0050e3
	movge    r1, #0x1f                ; 02255630 1f10a0a3
	subge    r0, r1, #0x21            ; 02255634 210041a2
	strge    r1, [r4, #0x3c]          ; 02255638 3c1084a5
	strge    r0, [r4, #0x40]          ; 0225563C 400084a5
.loc_02255640:
	ldr      r2, [r4, #0x3c]          ; 02255640 3c2094e5
	ldr      r0, [r4, #0x34]          ; 02255644 340094e5
	orr      r1, r2, r2, lsl #5       ; 02255648 821282e1
	orr      r1, r1, r2, lsl #10      ; 0225564C 021581e1
	lsl      r1, r1, #0x10            ; 02255650 0118a0e1
	lsr      r1, r1, #0x10            ; 02255654 2118a0e1
	bl       Sub_02086CF0             ; 02255658 a4c5f8eb
	pop      {r4, pc}                 ; 0225565C 1080bde8


Sub_02255660::
; Contains a loop
; arm at 0x02255660, 0x35C bytes
; calls: Sub_0225C61C, Sub_02255A08, Sub_0225C4D8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02255660 f8402de9
	ldr      r6, [pc, #0x334]         ; 02255664 34639fe5
	mvn      r4, #0                   ; 02255668 0040e0e3
	ldr      r1, [r6, #4]             ; 0225566C 041096e5
	mov      r5, r4                   ; 02255670 0450a0e1
	tst      r1, #2                   ; 02255674 020011e3
	beq      .loc_02255684            ; 02255678 0100000a
	mov      r7, #0xde                ; 0225567C de70a0e3
	b        .loc_022557D0            ; 02255680 520000ea
.loc_02255684:
	tst      r1, #1                   ; 02255684 010011e3
	beq      .loc_02255704            ; 02255688 1d00000a
	mov      r0, #2                   ; 0225568C 0200a0e3
	bl       RandRange                ; 02255690 d78ef8eb
	ldr      r1, [r6, #4]             ; 02255694 041096e5
	; ptr 0x022624B8
	ldr      r2, [pc, #0x304]         ; 02255698 04239fe5
	lsl      r3, r0, #2               ; 0225569C 0031a0e1
	; ptr 0x022624BA
	ldr      r0, [pc, #0x300]         ; 022556A0 00039fe5
	tst      r1, #0x40000             ; 022556A4 010711e3
	ldrsh    r5, [r2, r3]             ; 022556A8 f35092e1
	ldrsh    r4, [r0, r3]             ; 022556AC f34090e1
	beq      .loc_022556E4            ; 022556B0 0b00000a
	mov      r7, #0xf6                ; 022556B4 f670a0e3
	mov      r0, r7                   ; 022556B8 0700a0e1
	bl       SoundEffectIsPlaying     ; 022556BC 3fdbf8eb
	cmp      r0, #0                   ; 022556C0 000050e3
	bne      .loc_022557E0            ; 022556C4 4500001a
	mov      r0, #0xf4                ; 022556C8 f400a0e3
	bl       SoundEffectStop          ; 022556CC 02dbf8eb
	mov      r0, r7                   ; 022556D0 0700a0e1
	bl       SoundEffectPlay          ; 022556D4 bedaf8eb
.loc_022556D8:
	mov      r0, #0xf8                ; 022556D8 f800a0e3
	bl       SoundEffectStop          ; 022556DC fedaf8eb
	b        .loc_022557E0            ; 022556E0 3e0000ea
.loc_022556E4:
	tst      r1, #0x100000            ; 022556E4 010611e3
	beq      .loc_022556F4            ; 022556E8 0100000a
	mov      r7, #0xdb                ; 022556EC db70a0e3
	b        .loc_022557D0            ; 022556F0 360000ea
.loc_022556F4:
	tst      r1, #0x80000             ; 022556F4 020711e3
	beq      .loc_022557E0            ; 022556F8 3800000a
	ldr      r7, [pc, #0x2a8]         ; 022556FC a8729fe5
	b        .loc_022557D0            ; 02255700 320000ea
.loc_02255704:
	tst      r1, #4                   ; 02255704 040011e3
	beq      .loc_0225576C            ; 02255708 1700000a
	bl       Sub_0225C61C             ; 0225570C c21b00eb
	ldr      r0, [r6, #4]             ; 02255710 040096e5
	tst      r0, #0x40000             ; 02255714 010710e3
	beq      .loc_02255744            ; 02255718 0900000a
	mov      r7, #0xf4                ; 0225571C f470a0e3
	mov      r0, r7                   ; 02255720 0700a0e1
	bl       SoundEffectIsPlaying     ; 02255724 25dbf8eb
	cmp      r0, #0                   ; 02255728 000050e3
	bne      .loc_022557E0            ; 0225572C 2b00001a
	mov      r0, r7                   ; 02255730 0700a0e1
	bl       SoundEffectPlay          ; 02255734 a6daf8eb
	mov      r0, #0xf6                ; 02255738 f600a0e3
	bl       SoundEffectStop          ; 0225573C e6daf8eb
	b        .loc_022556D8            ; 02255740 e4ffffea
.loc_02255744:
	tst      r0, #0x100000            ; 02255744 010610e3
	beq      .loc_02255754            ; 02255748 0100000a
	mov      r7, #0xda                ; 0225574C da70a0e3
	b        .loc_022557D0            ; 02255750 1e0000ea
.loc_02255754:
	tst      r0, #0x80000             ; 02255754 020710e3
	beq      .loc_022557E0            ; 02255758 2000000a
	add      r0, r4, #0x108           ; 0225575C 420f84e2
	bl       SoundEffectStop          ; 02255760 dddaf8eb
	add      r0, r4, #0x108           ; 02255764 420f84e2
.loc_02255768:
	b        .loc_022557DC            ; 02255768 1b0000ea
.loc_0225576C:
	tst      r1, #8                   ; 0225576C 080011e3
	beq      .loc_022557E0            ; 02255770 1a00000a
	bics     r0, r1, #8               ; 02255774 0800d1e3
	ldreq    r4, [pc, #0x230]         ; 02255778 30429f05
	moveq    r5, #3                   ; 0225577C 0350a003
	tst      r1, #0x40000             ; 02255780 010711e3
	beq      .loc_022557B4            ; 02255784 0a00000a
	mov      r7, #0xf8                ; 02255788 f870a0e3
	mov      r0, r7                   ; 0225578C 0700a0e1
	bl       SoundEffectIsPlaying     ; 02255790 0adbf8eb
	cmp      r0, #0                   ; 02255794 000050e3
	bne      .loc_022557E0            ; 02255798 1000001a
	mov      r0, #0xf4                ; 0225579C f400a0e3
	bl       SoundEffectStop          ; 022557A0 cddaf8eb
	mov      r0, #0xf6                ; 022557A4 f600a0e3
	bl       SoundEffectStop          ; 022557A8 cbdaf8eb
	mov      r0, r7                   ; 022557AC 0700a0e1
	b        .loc_02255768            ; 022557B0 ecffffea
.loc_022557B4:
	tst      r1, #0x100000            ; 022557B4 010611e3
	beq      .loc_022557C4            ; 022557B8 0100000a
	mov      r7, #0xf7                ; 022557BC f770a0e3
	b        .loc_022557D0            ; 022557C0 020000ea
.loc_022557C4:
	tst      r1, #0x80000             ; 022557C4 020711e3
	beq      .loc_022557E0            ; 022557C8 0400000a
	mov      r7, #0x108               ; 022557CC 427fa0e3
.loc_022557D0:
	mov      r0, r7                   ; 022557D0 0700a0e1
	bl       SoundEffectStop          ; 022557D4 c0daf8eb
	mov      r0, r7                   ; 022557D8 0700a0e1
.loc_022557DC:
	bl       SoundEffectPlay          ; 022557DC 7cdaf8eb
.loc_022557E0:
	ldr      r0, [r6, #4]             ; 022557E0 040096e5
	tst      r0, #0x10                ; 022557E4 100010e3
	beq      .loc_02255800            ; 022557E8 0400000a
	mov      r7, #0xdd                ; 022557EC dd70a0e3
	mov      r0, r7                   ; 022557F0 0700a0e1
	bl       SoundEffectStop          ; 022557F4 b8daf8eb
	mov      r0, r7                   ; 022557F8 0700a0e1
	b        .loc_0225580C            ; 022557FC 020000ea
.loc_02255800:
	tst      r0, #0x20                ; 02255800 200010e3
	beq      .loc_02255810            ; 02255804 0100000a
	mov      r0, #0xdc                ; 02255808 dc00a0e3
.loc_0225580C:
	bl       SoundEffectPlay          ; 0225580C 70daf8eb
.loc_02255810:
	ldr      r0, [r6, #4]             ; 02255810 040096e5
	tst      r0, #0x40                ; 02255814 400010e3
	beq      .loc_02255824            ; 02255818 0100000a
	mov      r7, #0xe1                ; 0225581C e170a0e3
	b        .loc_02255854            ; 02255820 0b0000ea
.loc_02255824:
	tst      r0, #0x80                ; 02255824 800010e3
	beq      .loc_02255848            ; 02255828 0600000a
	mov      r7, #0xf4                ; 0225582C f470a0e3
	mov      r0, r7                   ; 02255830 0700a0e1
	bl       SoundEffectIsPlaying     ; 02255834 e1daf8eb
	cmp      r0, #0                   ; 02255838 000050e3
	bne      .loc_02255914            ; 0225583C 3400001a
	mov      r0, r7                   ; 02255840 0700a0e1
.loc_02255844:
	b        .loc_02255910            ; 02255844 310000ea
.loc_02255848:
	tst      r0, #0x400               ; 02255848 010b10e3
	beq      .loc_0225585C            ; 0225584C 0200000a
	mov      r7, #0xf5                ; 02255850 f570a0e3
.loc_02255854:
	mov      r0, r7                   ; 02255854 0700a0e1
	b        .loc_02255908            ; 02255858 2a0000ea
.loc_0225585C:
	tst      r0, #0x100               ; 0225585C 010c10e3
	beq      .loc_0225586C            ; 02255860 0100000a
	mov      r0, #0xe2                ; 02255864 e200a0e3
	b        .loc_02255844            ; 02255868 f5ffffea
.loc_0225586C:
	tst      r0, #0x200               ; 0225586C 020c10e3
	beq      .loc_0225587C            ; 02255870 0100000a
	mov      r0, #0xf9                ; 02255874 f900a0e3
	b        .loc_02255844            ; 02255878 f1ffffea
.loc_0225587C:
	tst      r0, #0x1000              ; 0225587C 010a10e3
	beq      .loc_022558A0            ; 02255880 0600000a
	mov      r7, #0xe4                ; 02255884 e470a0e3
	mov      r0, r7                   ; 02255888 0700a0e1
	bl       SoundEffectIsPlaying     ; 0225588C cbdaf8eb
	cmp      r0, #0                   ; 02255890 000050e3
	bne      .loc_02255914            ; 02255894 1e00001a
	mov      r0, #0xe5                ; 02255898 e500a0e3
	b        .loc_02255908            ; 0225589C 190000ea
.loc_022558A0:
	tst      r0, #0x800               ; 022558A0 020b10e3
	beq      .loc_022558C4            ; 022558A4 0600000a
	mov      r7, #0xe5                ; 022558A8 e570a0e3
	mov      r0, r7                   ; 022558AC 0700a0e1
	bl       SoundEffectIsPlaying     ; 022558B0 c2daf8eb
	cmp      r0, #0                   ; 022558B4 000050e3
	bne      .loc_02255914            ; 022558B8 1500001a
	mov      r0, #0xe4                ; 022558BC e400a0e3
	b        .loc_02255908            ; 022558C0 100000ea
.loc_022558C4:
	tst      r0, #0x400000            ; 022558C4 010510e3
	beq      .loc_022558E8            ; 022558C8 0600000a
	ldr      r7, [pc, #0xe0]          ; 022558CC e0709fe5
	mov      r0, r7                   ; 022558D0 0700a0e1
	bl       SoundEffectIsPlaying     ; 022558D4 b9daf8eb
	cmp      r0, #0                   ; 022558D8 000050e3
	bne      .loc_02255914            ; 022558DC 0c00001a
	add      r0, r7, #1               ; 022558E0 010087e2
	b        .loc_02255908            ; 022558E4 070000ea
.loc_022558E8:
	tst      r0, #0x200000            ; 022558E8 020610e3
	beq      .loc_02255914            ; 022558EC 0800000a
	ldr      r7, [pc, #0xc0]          ; 022558F0 c0709fe5
	mov      r0, r7                   ; 022558F4 0700a0e1
	bl       SoundEffectIsPlaying     ; 022558F8 b0daf8eb
	cmp      r0, #0                   ; 022558FC 000050e3
	bne      .loc_02255914            ; 02255900 0300001a
	sub      r0, r7, #1               ; 02255904 010047e2
.loc_02255908:
	bl       SoundEffectStop          ; 02255908 73daf8eb
	mov      r0, r7                   ; 0225590C 0700a0e1
.loc_02255910:
	bl       SoundEffectPlay          ; 02255910 2fdaf8eb
.loc_02255914:
	ldr      r0, [r6, #4]             ; 02255914 040096e5
	tst      r0, #0x8000              ; 02255918 020910e3
	bne      .loc_0225593C            ; 0225591C 0600001a
	tst      r0, #0x10000             ; 02255920 010810e3
	beq      .loc_0225593C            ; 02255924 0400000a
	mov      r7, #0xfa                ; 02255928 fa70a0e3
	mov      r0, r7                   ; 0225592C 0700a0e1
	bl       SoundEffectStop          ; 02255930 69daf8eb
	mov      r0, r7                   ; 02255934 0700a0e1
	bl       SoundEffectPlay          ; 02255938 25daf8eb
.loc_0225593C:
	ldr      r0, [r6, #4]             ; 0225593C 040096e5
	tst      r0, #0x20000             ; 02255940 020810e3
	beq      .loc_0225595C            ; 02255944 0400000a
	mov      r7, #0xd3                ; 02255948 d370a0e3
	mov      r0, r7                   ; 0225594C 0700a0e1
	bl       SoundEffectStop          ; 02255950 61daf8eb
	mov      r0, r7                   ; 02255954 0700a0e1
	bl       SoundEffectPlay          ; 02255958 1ddaf8eb
.loc_0225595C:
	ldr      r0, [r6, #4]             ; 0225595C 040096e5
	tst      r0, #0x4000              ; 02255960 010910e3
	beq      .loc_0225597C            ; 02255964 0400000a
	mov      r6, #0x26                ; 02255968 2660a0e3
	mov      r0, r6                   ; 0225596C 0600a0e1
	bl       SoundEffectStop          ; 02255970 59daf8eb
	mov      r0, r6                   ; 02255974 0600a0e1
	bl       SoundEffectPlay          ; 02255978 15daf8eb
.loc_0225597C:
	bl       Sub_02255A08             ; 0225597C 210000eb
	cmn      r4, #1                   ; 02255980 010074e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02255984 f880bd08
	mov      r0, r5                   ; 02255988 0500a0e1
	mov      r1, r4                   ; 0225598C 0410a0e1
	mov      r2, #0x78                ; 02255990 7820a0e3
	mov      r3, #0                   ; 02255994 0030a0e3
	bl       Sub_0225C4D8             ; 02255998 ce1a00eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0225599C f880bde8
	.word    0x02263E7C          ; 022559A0
	.word    0x022624B8          ; 022559A4
	.word    0x022624BA          ; 022559A8
	.word    0x0000010D          ; 022559AC
	.word    0x00000FD9          ; 022559B0
	.word    0x0000010E          ; 022559B4
	.word    0x0000010F          ; 022559B8


Sub_022559BC::
; Leaf function (calls nothing)
; arm at 0x022559BC, 0x18 bytes
; called from 12 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 022559BC 0c109fe5
	ldr      r2, [r1, #4]             ; 022559C0 042091e5
	orr      r0, r2, r0               ; 022559C4 000082e1
	str      r0, [r1, #4]             ; 022559C8 040081e5
	bx       lr                       ; 022559CC 1eff2fe1
	.word    0x02263E7C          ; 022559D0


Sub_022559D4::
; Leaf function (calls nothing)
; arm at 0x022559D4, 0x34 bytes
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 022559D4 10402de9
	mov      r0, #0xf4                ; 022559D8 f400a0e3
	bl       SoundEffectStop          ; 022559DC 3edaf8eb
	mov      r0, #0xe4                ; 022559E0 e400a0e3
	bl       SoundEffectStop          ; 022559E4 3cdaf8eb
	mov      r4, #0xe5                ; 022559E8 e540a0e3
	mov      r0, r4                   ; 022559EC 0400a0e1
	bl       SoundEffectStop          ; 022559F0 39daf8eb
	add      r0, r4, #0x29            ; 022559F4 290084e2
	bl       SoundEffectStop          ; 022559F8 37daf8eb
	add      r0, r4, #0x2a            ; 022559FC 2a0084e2
	bl       SoundEffectStop          ; 02255A00 35daf8eb
	pop      {r4, pc}                 ; 02255A04 1080bde8


Sub_02255A08::
; Leaf function (calls nothing)
; arm at 0x02255A08, 0x14 bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02255A08 08009fe5
	mov      r1, #0                   ; 02255A0C 0010a0e3
	str      r1, [r0, #4]             ; 02255A10 041080e5
	bx       lr                       ; 02255A14 1eff2fe1
	.word    0x02263E7C          ; 02255A18


Sub_02255A1C::
; Leaf function (calls nothing)
; arm at 0x02255A1C, 0x44 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02255A1C 08402de9
	; func pointer
	ldr      r0, [pc, #0x2c]          ; 02255A20 2c009fe5
	mov      r1, #0x200               ; 02255A24 021ca0e3
	bl       TaskCreate               ; 02255A28 7f8df8eb
	; func pointer
	ldr      r1, [pc, #0x24]          ; 02255A2C 24109fe5
	mov      r2, #0                   ; 02255A30 0020a0e3
	str      r1, [r0, #0x10]          ; 02255A34 101080e5
	str      r2, [r0, #0x1c]          ; 02255A38 1c2080e5
	sub      r1, r2, #1               ; 02255A3C 011042e2
	str      r1, [r0, #0x20]          ; 02255A40 201080e5
	ldr      r1, [pc, #0x10]          ; 02255A44 10109fe5
	str      r2, [r0, #0x28]          ; 02255A48 282080e5
	str      r0, [r1, #0xc]           ; 02255A4C 0c0081e5
	pop      {r3, pc}                 ; 02255A50 0880bde8
	; func pointer -> Sub_02255A60
	.word    0x02255A60          ; 02255A54
	; func pointer -> Sub_02255B18
	.word    0x02255B18          ; 02255A58
	.word    0x02263E7C          ; 02255A5C


Sub_02255A60::
; General logic (not yet identified)
; arm at 0x02255A60, 0xB8 bytes
; calls: Sub_0225B874, Sub_0225BD80, Sub_0225BDB8
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02255A60 10402de9
	bl       TaskGetCurrent           ; 02255A64 b58df8eb
	mov      r4, r0                   ; 02255A68 0040a0e1
	ldr      r1, [r4, #0x20]          ; 02255A6C 201094e5
	mvn      r0, #0                   ; 02255A70 0000e0e3
	cmp      r1, r0                   ; 02255A74 000051e1
	strne    r1, [r4, #0x1c]          ; 02255A78 1c108415
	strne    r0, [r4, #0x20]          ; 02255A7C 20008415
	ldr      r1, [r4, #0x1c]          ; 02255A80 1c1094e5
	cmp      r1, #0                   ; 02255A84 000051e3
	beq      .loc_02255AA4            ; 02255A88 0500000a
	cmp      r1, #0xc8                ; 02255A8C c80051e3
	beq      .loc_02255AC4            ; 02255A90 0b00000a
	ldr      r0, [pc, #0x74]          ; 02255A94 74009fe5
	cmp      r1, r0                   ; 02255A98 000051e1
	beq      .loc_02255B04            ; 02255A9C 1800000a
	pop      {r4, pc}                 ; 02255AA0 1080bde8
.loc_02255AA4:
	bl       Sub_0225B874             ; 02255AA4 721700eb
	bl       Sub_0225BD80             ; 02255AA8 b41800eb
	str      r0, [r4, #0x2c]          ; 02255AAC 2c0084e5
	ldr      r0, [pc, #0x5c]          ; 02255AB0 5c009fe5
	bl       ScriptSub_0208BE60       ; 02255AB4 e9d8f8eb
	mov      r0, #0xc8                ; 02255AB8 c800a0e3
	str      r0, [r4, #0x20]          ; 02255ABC 200084e5
	pop      {r4, pc}                 ; 02255AC0 1080bde8
.loc_02255AC4:
	ldr      r0, [r4, #0x2c]          ; 02255AC4 2c0094e5
	sub      r0, r0, #1               ; 02255AC8 010040e2
	str      r0, [r4, #0x2c]          ; 02255ACC 2c0084e5
	cmp      r0, #1                   ; 02255AD0 010050e3
	ldrlt    r0, [pc, #0x34]          ; 02255AD4 34009fb5
	strlt    r0, [r4, #0x20]          ; 02255AD8 200084b5
	ldr      r0, [r4, #0x2c]          ; 02255ADC 2c0094e5
	lsr      r1, r0, #0x1f            ; 02255AE0 a01fa0e1
	rsb      r0, r1, r0, lsl #30      ; 02255AE4 000f61e0
	adds     r0, r1, r0, ror #30      ; 02255AE8 600f91e0
	bne      .loc_02255AF8            ; 02255AEC 0100001a
	ldr      r0, [pc, #0x1c]          ; 02255AF0 1c009fe5
	bl       SoundEffectPlay          ; 02255AF4 b6d9f8eb
.loc_02255AF8:
	ldr      r0, [r4, #0x2c]          ; 02255AF8 2c0094e5
	bl       Sub_0225BDB8             ; 02255AFC ad1800eb
	pop      {r4, pc}                 ; 02255B00 1080bde8
.loc_02255B04:
	mov      r0, r4                   ; 02255B04 0400a0e1
	bl       TaskDelete               ; 02255B08 828df8eb
	pop      {r4, pc}                 ; 02255B0C 1080bde8
	.word    0x00002710          ; 02255B10
	.word    0x0000010A          ; 02255B14


Sub_02255B18::
; Leaf function (calls nothing)
; arm at 0x02255B18, 0x1C bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02255B18 08402de9
	bl       TaskGetCurrent           ; 02255B1C 878df8eb
	ldr      r0, [pc, #8]             ; 02255B20 08009fe5
	mov      r1, #0                   ; 02255B24 0010a0e3
	str      r1, [r0, #0xc]           ; 02255B28 0c1080e5
	pop      {r3, pc}                 ; 02255B2C 0880bde8
	.word    0x02263E7C          ; 02255B30


Sub_02255B34::
; Leaf function (calls nothing)
; arm at 0x02255B34, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02255B34 10009fe5
	ldr      r0, [r0, #0xc]           ; 02255B38 0c0090e5
	cmp      r0, #0                   ; 02255B3C 000050e3
	moveq    r0, #1                   ; 02255B40 0100a003
	movne    r0, #0                   ; 02255B44 0000a013
	bx       lr                       ; 02255B48 1eff2fe1
	.word    0x02263E7C          ; 02255B4C


Gx3d_02255B50::
; General logic (not yet identified)
; arm at 0x02255B50, 0x18 bytes, class: gx3d
; calls: Gx3d_02255B68
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02255B50 10402de9
	mov      r4, r1                   ; 02255B54 0140a0e1
	bl       Sub_020E27D4             ; 02255B58 1d33faeb
	mov      r1, r4                   ; 02255B5C 0410a0e1
	bl       Gx3d_02255B68            ; 02255B60 000000eb
	pop      {r4, pc}                 ; 02255B64 1080bde8


Gx3d_02255B68::
; Accesses hardware: 3D render regs (DISP3DCNT/capture/master bright)
; Leaf function (calls nothing)
; arm at 0x02255B68, 0xA0 bytes, class: gx3d
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02255B68 f8402de9
	ldr      r4, [pc, #0x84]          ; 02255B6C 84409fe5
	mov      r6, r0                   ; 02255B70 0060a0e1
	ldr      r0, [r4, #4]             ; 02255B74 040094e5
	mov      r5, r1                   ; 02255B78 0150a0e1
	cmp      r0, #0                   ; 02255B7C 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02255B80 f880bd18
	; func pointer
	ldr      r0, [pc, #0x70]          ; 02255B84 70009fe5
	mov      r1, #0x200               ; 02255B88 021ca0e3
	bl       TaskCreate               ; 02255B8C 268df8eb
	mov      r7, #0                   ; 02255B90 0070a0e3
	; func pointer
	ldr      r2, [pc, #0x64]          ; 02255B94 64209fe5
	sub      r1, r7, #1               ; 02255B98 011047e2
	str      r2, [r0, #0x10]          ; 02255B9C 102080e5
	str      r7, [r0, #0x20]          ; 02255BA0 207080e5
	str      r1, [r0, #0x24]          ; 02255BA4 241080e5
	str      r5, [r0, #0x1c]          ; 02255BA8 1c5080e5
	str      r7, [r0, #0x28]          ; 02255BAC 287080e5
	str      r6, [r0, #0x38]          ; 02255BB0 386080e5
	sub      r5, r7, #0x10            ; 02255BB4 105047e2
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	ldr      r6, [pc, #0x44]          ; 02255BB8 44609fe5
	str      r0, [r4, #4]             ; 02255BBC 040084e5
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	mov      r0, r6                   ; 02255BC0 0600a0e1
	mov      r1, r5                   ; 02255BC4 0510a0e1
	bl       Sub_02001A3C             ; 02255BC8 9baff6eb
	mov      r1, r5                   ; 02255BCC 0510a0e1
	add      r0, r6, #0x1000          ; 02255BD0 010a86e2
	bl       Sub_02001A3C             ; 02255BD4 98aff6eb
	mov      r0, #3                   ; 02255BD8 0300a0e3
	str      r0, [sp]                 ; 02255BDC 00008de5
	mov      r0, r7                   ; 02255BE0 0700a0e1
	mov      r1, r7                   ; 02255BE4 0710a0e1
	mov      r2, #1                   ; 02255BE8 0120a0e3
	mov      r3, #2                   ; 02255BEC 0230a0e3
	bl       BgSetPriorities          ; 02255BF0 28a8f8eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02255BF4 f880bde8
	.word    0x02263E90          ; 02255BF8
	; func pointer -> Sub_02255C08
	.word    0x02255C08          ; 02255BFC
	; func pointer -> Sub_0225749C
	.word    0x0225749C          ; 02255C00
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	.word    0x0400006C          ; 02255C04

