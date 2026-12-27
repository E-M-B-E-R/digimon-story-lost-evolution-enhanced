; ipc/ipc_0238C9C0.s  0x0238C9C0-0x0238CE68  (ipc)
; Inter-processor communication (ARM9<->ARM7 FIFO/sync). Categories are heuristic.

	.text


Ipc_0238C9C0::
; Contains a loop
; arm at 0x0238C9C0, 0x1A0 bytes, class: ipc
; calls: Sub_0238B138, Ipc_0238B004
; called from 1 known site(s)
	.arm
	push     {r2, r3, r4, r5, r6, lr} ; 0238C9C0 7c402de9
	tst      r0, #0x2000000           ; 0238C9C4 020410e3
	mov      r6, #3                   ; 0238C9C8 0360a0e3
	mov      r3, #0                   ; 0238C9CC 0030a0e3
	beq      .loc_0238C9F0            ; 0238C9D0 0600000a
	ldr      r1, [pc, #0x17c]         ; 0238C9D4 7c119fe5
	mov      r4, r3                   ; 0238C9D8 0340a0e1
.loc_0238C9DC:
	lsl      r2, r4, #1               ; 0238C9DC 8420a0e1
	add      r4, r4, #1               ; 0238C9E0 014084e2
	strh     r3, [r1, r2]             ; 0238C9E4 b23081e1
	cmp      r4, #0x10                ; 0238C9E8 100054e3
	blt      .loc_0238C9DC            ; 0238C9EC faffffba
.loc_0238C9F0:
	ldr      r4, [pc, #0x160]         ; 0238C9F0 60419fe5
	and      r1, r0, #0xf0000         ; 0238C9F4 0f1800e2
	lsr      r1, r1, #0x10            ; 0238C9F8 2118a0e1
	lsl      r1, r1, #1               ; 0238C9FC 8110a0e1
	strh     r0, [r4, r1]             ; 0238CA00 b10084e1
	tst      r0, #0x1000000           ; 0238CA04 010410e3
	beq      .loc_0238CB50            ; 0238CA08 5000000a
	ldrh     r1, [r4]                 ; 0238CA0C b010d4e1
	and      r0, r1, #0xff00          ; 0238CA10 ff0c01e2
	lsl      r0, r0, #8               ; 0238CA14 0004a0e1
	lsr      r5, r0, #0x10            ; 0238CA18 2058a0e1
	cmp      r5, #3                   ; 0238CA1C 030055e3
	bhi      .loc_0238CB44            ; 0238CA20 4700008a
	add      r0, pc, r5, lsl #1       ; 0238CA24 85008fe0
	ldrh     r0, [r0, #4]             ; 0238CA28 b400d0e1
	add      pc, pc, r0               ; 0238CA2C 00f08fe0
	.word    0x0050002C          ; 0238CA30
	.word    0x000400CC          ; 0238CA34
.loc_0238CA38:
	and      r0, r1, #0xff            ; 0238CA38 ff0001e2
	lsl      r0, r0, #0x10            ; 0238CA3C 0008a0e1
	lsrs     r2, r0, #0x10            ; 0238CA40 2028b0e1
	mov      r0, #3                   ; 0238CA44 0300a0e3
	bne      .loc_0238CA50            ; 0238CA48 0000001a
	b        .loc_0238CAC4            ; 0238CA4C 1c0000ea
.loc_0238CA50:
	str      r2, [r4, #0x24]          ; 0238CA50 242084e5
	mov      r1, #0                   ; 0238CA54 0010a0e3
	str      r2, [r4, #0x28]          ; 0238CA58 282084e5
	b        .loc_0238CB4C            ; 0238CA5C 3a0000ea
.loc_0238CA60:
	mov      r0, #0                   ; 0238CA60 0000a0e3
	mov      r1, r5                   ; 0238CA64 0510a0e1
	mov      r2, r0                   ; 0238CA68 0020a0e1
	bl       Sub_0238B138             ; 0238CA6C b1f9ffeb
	cmp      r0, #0                   ; 0238CA70 000050e3
	bne      .loc_0238CB50            ; 0238CA74 3500001a
	mov      r0, r5                   ; 0238CA78 0500a0e1
	mov      r1, #4                   ; 0238CA7C 0410a0e3
	b        .loc_0238CB4C            ; 0238CA80 310000ea
.loc_0238CA84:
	ldr      r0, [r4, #0x20]          ; 0238CA84 200094e5
	cmp      r0, #0                   ; 0238CA88 000050e3
	beq      .loc_0238CA94            ; 0238CA8C 0000000a
	b        .loc_0238CB0C            ; 0238CA90 1d0000ea
.loc_0238CA94:
	and      r0, r1, #0xff            ; 0238CA94 ff0001e2
	lsl      r0, r0, #0x10            ; 0238CA98 0008a0e1
	lsrs     r3, r0, #0x10            ; 0238CA9C 2038b0e1
	beq      .loc_0238CAAC            ; 0238CAA0 0100000a
	cmp      r3, #4                   ; 0238CAA4 040053e3
	bls      .loc_0238CAB0            ; 0238CAA8 0000009a
.loc_0238CAAC:
	b        .loc_0238CAC0            ; 0238CAAC 030000ea
.loc_0238CAB0:
	ldrh     r6, [r4, #2]             ; 0238CAB0 b260d4e1
	ldr      r0, [pc, #0xa0]          ; 0238CAB4 a0009fe5
	cmp      r6, r0                   ; 0238CAB8 000056e1
	blo      .loc_0238CACC            ; 0238CABC 0200003a
.loc_0238CAC0:
	mov      r0, r5                   ; 0238CAC0 0500a0e1
.loc_0238CAC4:
	mov      r1, #2                   ; 0238CAC4 0210a0e3
	b        .loc_0238CB4C            ; 0238CAC8 1f0000ea
.loc_0238CACC:
	mov      r1, r5                   ; 0238CACC 0510a0e1
	mov      r0, #0                   ; 0238CAD0 0000a0e3
	mov      r2, #2                   ; 0238CAD4 0220a0e3
	str      r6, [sp]                 ; 0238CAD8 00608de5
	bl       Sub_0238B138             ; 0238CADC 95f9ffeb
	cmp      r0, #0                   ; 0238CAE0 000050e3
	movne    r0, #1                   ; 0238CAE4 0100a013
	strne    r0, [r4, #0x20]          ; 0238CAE8 20008415
	bne      .loc_0238CB50            ; 0238CAEC 1700001a
	mov      r0, r5                   ; 0238CAF0 0500a0e1
	mov      r1, #4                   ; 0238CAF4 0410a0e3
	bl       Ipc_0238B004             ; 0238CAF8 41f9ffeb
	b        .loc_0238CB50            ; 0238CAFC 130000ea
.loc_0238CB00:
	ldr      r0, [r4, #0x20]          ; 0238CB00 200094e5
	cmp      r0, #2                   ; 0238CB04 020050e3
	beq      .loc_0238CB18            ; 0238CB08 0200000a
.loc_0238CB0C:
	mov      r0, r5                   ; 0238CB0C 0500a0e1
	mov      r1, #3                   ; 0238CB10 0310a0e3
	b        .loc_0238CB4C            ; 0238CB14 0c0000ea
.loc_0238CB18:
	mov      r0, #0                   ; 0238CB18 0000a0e3
	mov      r1, r5                   ; 0238CB1C 0510a0e1
	mov      r2, r0                   ; 0238CB20 0020a0e1
	bl       Sub_0238B138             ; 0238CB24 83f9ffeb
	cmp      r0, #0                   ; 0238CB28 000050e3
	strne    r6, [r4, #0x20]          ; 0238CB2C 20608415
	bne      .loc_0238CB50            ; 0238CB30 0600001a
	mov      r0, r5                   ; 0238CB34 0500a0e1
	mov      r1, #4                   ; 0238CB38 0410a0e3
	bl       Ipc_0238B004             ; 0238CB3C 30f9ffeb
	b        .loc_0238CB50            ; 0238CB40 020000ea
.loc_0238CB44:
	mov      r0, r5                   ; 0238CB44 0500a0e1
	mov      r1, #1                   ; 0238CB48 0110a0e3
.loc_0238CB4C:
	bl       Ipc_0238B004             ; 0238CB4C 2cf9ffeb
.loc_0238CB50:
	pop      {r2, r3, r4, r5, r6, lr} ; 0238CB50 7c40bde8
	bx       lr                       ; 0238CB54 1eff2fe1
	.word    0x03809C08          ; 0238CB58
	.word    0x00000107          ; 0238CB5C


Ipc_0238CB60::
; Uses multiply instructions
; Contains a loop
; arm at 0x0238CB60, 0x2A4 bytes, class: ipc
; calls: OsDisableIrq, Sub_0238B0C8, OsRestoreIrq, Sub_0238B0E4, Spi_0238D154, Ipc_0238B004, Sub_0238B0FC, Sub_02383A4C ...
; called from 1 known site(s)
	.arm
	push     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0238CB60 fe4f2de9
	mov      sl, r0                   ; 0238CB64 00a0a0e1
	ldr      r1, [sl, #4]             ; 0238CB68 04109ae5
	ldr      r5, [pc, #0x274]         ; 0238CB6C 74529fe5
	ldr      r6, [pc, #0x274]         ; 0238CB70 74629fe5
	cmp      r1, #2                   ; 0238CB74 020051e3
	mov      r7, #3                   ; 0238CB78 0370a0e3
	mov      r4, #0                   ; 0238CB7C 0040a0e3
	bhi      .loc_0238CBA0            ; 0238CB80 0600008a
	cmp      r1, #0                   ; 0238CB84 000051e3
	beq      .loc_0238CBB0            ; 0238CB88 0800000a
	cmp      r1, #1                   ; 0238CB8C 010051e3
	beq      .loc_0238CCF4            ; 0238CB90 5700000a
	cmp      r1, #2                   ; 0238CB94 020051e3
	beq      .loc_0238CDA0            ; 0238CB98 8000000a
	b        .loc_0238CDE0            ; 0238CB9C 8f0000ea
.loc_0238CBA0:
	cmp      r1, #0x10                ; 0238CBA0 100051e3
	ldreq    r0, [r6, #0x20]          ; 0238CBA4 20009605
	cmpeq    r0, #2                   ; 0238CBA8 02005003
	bne      .loc_0238CDE0            ; 0238CBAC 8b00001a
.loc_0238CBB0:
	bl       OsDisableIrq             ; 0238CBB0 0ae7ffeb
	mov      r8, r0                   ; 0238CBB4 0080a0e1
	mov      r0, r4                   ; 0238CBB8 0400a0e1
	bl       Sub_0238B0C8             ; 0238CBBC 41f9ffeb
	cmp      r0, #0                   ; 0238CBC0 000050e3
	bne      .loc_0238CBE4            ; 0238CBC4 0600001a
	mov      r0, r8                   ; 0238CBC8 0800a0e1
	bl       OsRestoreIrq             ; 0238CBCC 08e7ffeb
	ldr      r0, [sl, #4]             ; 0238CBD0 04009ae5
	mov      r1, #4                   ; 0238CBD4 0410a0e3
	lsl      r0, r0, #0x10            ; 0238CBD8 0008a0e1
	lsr      r0, r0, #0x10            ; 0238CBDC 2008a0e1
	b        .loc_0238CDDC            ; 0238CBE0 7d0000ea
.loc_0238CBE4:
	mov      r0, r4                   ; 0238CBE4 0400a0e1
	bl       Sub_0238B0E4             ; 0238CBE8 3df9ffeb
	mov      r0, r8                   ; 0238CBEC 0800a0e1
	bl       OsRestoreIrq             ; 0238CBF0 ffe6ffeb
	ldr      r1, [r6, #0x24]          ; 0238CBF4 241096e5
	add      r0, sp, #8               ; 0238CBF8 08008de2
	add      r2, sp, #4               ; 0238CBFC 04208de2
	bl       Spi_0238D154             ; 0238CC00 530100eb
	ldr      r0, [sp, #8]             ; 0238CC04 08009de5
	ldrh     r3, [sp, #4]             ; 0238CC08 b430dde1
	lsl      r1, r0, #7               ; 0238CC0C 8013a0e1
	lsrs     r1, r1, #0x1f            ; 0238CC10 a11fb0e1
	strbeq   r4, [r5, #1]             ; 0238CC14 0140c505
	strbeq   r4, [r5]                 ; 0238CC18 0040c505
	beq      .loc_0238CCA4            ; 0238CC1C 2000000a
	lsl      r0, r0, #5               ; 0238CC20 8002a0e1
	lsrs     r0, r0, #0x1e            ; 0238CC24 200fb0e1
	beq      .loc_0238CC60            ; 0238CC28 0c00000a
	strb     r4, [r5]                 ; 0238CC2C 0040c5e5
	ldrb     r0, [r5, #1]             ; 0238CC30 0100d5e5
	add      r1, r0, #1               ; 0238CC34 011080e2
	and      r0, r1, #0xff            ; 0238CC38 ff0001e2
	strb     r1, [r5, #1]             ; 0238CC3C 0110c5e5
	cmp      r0, #4                   ; 0238CC40 040050e3
	blo      .loc_0238CCA4            ; 0238CC44 1600003a
	strb     r4, [r5, #1]             ; 0238CC48 0140c5e5
	ldr      r0, [r6, #0x24]          ; 0238CC4C 240096e5
	cmp      r0, #0x23                ; 0238CC50 230050e3
	addlt    r0, r0, #1               ; 0238CC54 010080b2
	strlt    r0, [r6, #0x24]          ; 0238CC58 240086b5
	b        .loc_0238CCA4            ; 0238CC5C 100000ea
.loc_0238CC60:
	strb     r4, [r5, #1]             ; 0238CC60 0140c5e5
	ldr      r2, [r6, #0x24]          ; 0238CC64 242096e5
	cmp      r3, r2, asr #1           ; 0238CC68 c20053e1
	strbge   r4, [r5]                 ; 0238CC6C 0040c5a5
	bge      .loc_0238CCA4            ; 0238CC70 0b0000aa
	ldrb     r0, [r5]                 ; 0238CC74 0000d5e5
	add      r1, r0, #1               ; 0238CC78 011080e2
	and      r0, r1, #0xff            ; 0238CC7C ff0001e2
	strb     r1, [r5]                 ; 0238CC80 0010c5e5
	cmp      r0, #4                   ; 0238CC84 040050e3
	blo      .loc_0238CCA4            ; 0238CC88 0500003a
	strb     r4, [r5]                 ; 0238CC8C 0040c5e5
	ldr      r0, [r6, #0x28]          ; 0238CC90 280096e5
	cmp      r2, r0                   ; 0238CC94 000052e1
	subgt    r0, r2, #1               ; 0238CC98 010042c2
	strgt    r0, [r6, #0x24]          ; 0238CC9C 240086c5
	strbgt   r7, [r5, #1]             ; 0238CCA0 0170c5c5
.loc_0238CCA4:
	ldrh     r0, [sp, #8]             ; 0238CCA4 b800dde1
	ldr      r1, [pc, #0x140]         ; 0238CCA8 40119fe5
	strh     r0, [r1]                 ; 0238CCAC b000c1e1
	ldrh     r0, [sp, #0xa]           ; 0238CCB0 ba00dde1
	strh     r0, [r1, #2]             ; 0238CCB4 b200c1e1
	ldr      r0, [sl, #4]             ; 0238CCB8 04009ae5
	cmp      r0, #0                   ; 0238CCBC 000050e3
	bne      .loc_0238CCD4            ; 0238CCC0 0300001a
	lsl      r0, r0, #0x10            ; 0238CCC4 0008a0e1
	lsr      r0, r0, #0x10            ; 0238CCC8 2008a0e1
	mov      r1, #0                   ; 0238CCCC 0010a0e3
	b        .loc_0238CCE4            ; 0238CCD0 030000ea
.loc_0238CCD4:
	ldr      r1, [sl, #8]             ; 0238CCD4 08109ae5
	lsl      r0, r0, #0x10            ; 0238CCD8 0008a0e1
	and      r1, r1, #0xff            ; 0238CCDC ff1001e2
	lsr      r0, r0, #0x10            ; 0238CCE0 2008a0e1
.loc_0238CCE4:
	bl       Ipc_0238B004             ; 0238CCE4 c6f8ffeb
	mov      r0, #0                   ; 0238CCE8 0000a0e3
	bl       Sub_0238B0FC             ; 0238CCEC 02f9ffeb
	b        .loc_0238CDE0            ; 0238CCF0 3a0000ea
.loc_0238CCF4:
	ldr      r0, [r6, #0x20]          ; 0238CCF4 200096e5
	cmp      r0, #1                   ; 0238CCF8 010050e3
	bne      .loc_0238CD9C            ; 0238CCFC 2600001a
	ldr      r8, [pc, #0xec]          ; 0238CD00 ec809fe5
	mov      sb, r4                   ; 0238CD04 0490a0e1
	ldr      r5, [pc, #0xe8]          ; 0238CD08 e8509fe5
	mov      r7, #0xd7                ; 0238CD0C d770a0e3
	mov      fp, #0xa                 ; 0238CD10 0ab0a0e3
	mov      r4, #0x28                ; 0238CD14 2840a0e3
	b        .loc_0238CD70            ; 0238CD18 140000ea
.loc_0238CD1C:
	mul      r0, sb, r8               ; 0238CD1C 990800e0
	bl       Sub_02383A4C             ; 0238CD20 49dbffeb
	ldr      r2, [sl, #0xc]           ; 0238CD24 0c209ae5
	mov      r1, r8                   ; 0238CD28 0810a0e1
	add      r0, r2, r0               ; 0238CD2C 000082e0
	bl       Sub_02383A4C             ; 0238CD30 45dbffeb
	lsl      r0, r1, #0x10            ; 0238CD34 0108a0e1
	lsr      r0, r0, #0x10            ; 0238CD38 2008a0e1
	cmp      r0, #0xc8                ; 0238CD3C c80050e3
	blo      .loc_0238CD4C            ; 0238CD40 0100003a
	cmp      r0, #0xd7                ; 0238CD44 d70050e3
	movlo    r0, r7                   ; 0238CD48 0700a031
.loc_0238CD4C:
	add      r1, r6, sb, lsl #1       ; 0238CD4C 891086e0
	strh     r0, [r1, #0xcc]          ; 0238CD50 bc0cc1e1
	str      sb, [sp]                 ; 0238CD54 00908de5
	mla      r0, sb, r4, r5           ; 0238CD58 995420e0
	ldrsh    r1, [r1, #0xcc]          ; 0238CD5C fc1cd1e1
	ldr      r3, [pc, #0x94]          ; 0238CD60 94309fe5
	mov      r2, fp                   ; 0238CD64 0b20a0e1
	bl       Display_02386424         ; 0238CD68 ade5ffeb
	add      sb, sb, #1               ; 0238CD6C 019089e2
.loc_0238CD70:
	ldr      r1, [sl, #8]             ; 0238CD70 08109ae5
	cmp      sb, r1                   ; 0238CD74 010059e1
	blo      .loc_0238CD1C            ; 0238CD78 e7ffff3a
	ldr      r0, [sl, #4]             ; 0238CD7C 04009ae5
	mov      r1, #0                   ; 0238CD80 0010a0e3
	lsl      r0, r0, #0x10            ; 0238CD84 0008a0e1
	lsr      r0, r0, #0x10            ; 0238CD88 2008a0e1
	bl       Ipc_0238B004             ; 0238CD8C 9cf8ffeb
	mov      r0, #2                   ; 0238CD90 0200a0e3
	str      r0, [r6, #0x20]          ; 0238CD94 200086e5
	b        .loc_0238CDE0            ; 0238CD98 100000ea
.loc_0238CD9C:
	b        .loc_0238CDD0            ; 0238CD9C 0b0000ea
.loc_0238CDA0:
	ldr      r0, [r6, #0x20]          ; 0238CDA0 200096e5
	cmp      r0, #3                   ; 0238CDA4 030050e3
	bne      .loc_0238CDD0            ; 0238CDA8 0800001a
	ldr      r0, [pc, #0x4c]          ; 0238CDAC 4c009fe5
	bl       Sub_0238657C             ; 0238CDB0 f1e5ffeb
	ldr      r0, [sl, #4]             ; 0238CDB4 04009ae5
	mov      r1, r4                   ; 0238CDB8 0410a0e1
	lsl      r0, r0, #0x10            ; 0238CDBC 0008a0e1
	lsr      r0, r0, #0x10            ; 0238CDC0 2008a0e1
	bl       Ipc_0238B004             ; 0238CDC4 8ef8ffeb
	str      r4, [r6, #0x20]          ; 0238CDC8 204086e5
	b        .loc_0238CDE0            ; 0238CDCC 030000ea
.loc_0238CDD0:
	lsl      r0, r1, #0x10            ; 0238CDD0 0108a0e1
	lsr      r0, r0, #0x10            ; 0238CDD4 2008a0e1
	mov      r1, r7                   ; 0238CDD8 0710a0e1
.loc_0238CDDC:
	bl       Ipc_0238B004             ; 0238CDDC 88f8ffeb
.loc_0238CDE0:
	pop      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0238CDE0 fe4fbde8
	bx       lr                       ; 0238CDE4 1eff2fe1
	.word    0x03809C04          ; 0238CDE8
	.word    0x03809C08          ; 0238CDEC
	.word    0x02FFFFAA          ; 0238CDF0
	.word    0x00000107          ; 0238CDF4
	.word    0x03809C34          ; 0238CDF8
	.word    0x03804B20          ; 0238CDFC
	.word    0x54505641          ; 0238CE00


Ipc_0238CE04::
; General logic (not yet identified)
; arm at 0x0238CE04, 0x64 bytes, class: ipc
; calls: Sub_0238B138, Ipc_0238B004
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0238CE04 38402de9
	mov      r5, r0                   ; 0238CE08 0050a0e1
	mov      r4, #0x10                ; 0238CE0C 1040a0e3
	mov      r1, r4                   ; 0238CE10 0410a0e1
	mov      r3, r5                   ; 0238CE14 0530a0e1
	mov      r0, #0                   ; 0238CE18 0000a0e3
	mov      r2, #1                   ; 0238CE1C 0120a0e3
	bl       Sub_0238B138             ; 0238CE20 c4f8ffeb
	cmp      r0, #0                   ; 0238CE24 000050e3
	bne      .loc_0238CE5C            ; 0238CE28 0b00001a
	ldr      r0, [sp]                 ; 0238CE2C 00009de5
	ldr      r3, [pc, #0x2c]          ; 0238CE30 2c309fe5
	bic      r0, r0, #0x6000000       ; 0238CE34 0604c0e3
	orr      r0, r0, #0x6000000       ; 0238CE38 060480e3
	str      r0, [sp]                 ; 0238CE3C 00008de5
	ldrh     r0, [sp]                 ; 0238CE40 b000dde1
	ldrh     r2, [sp, #2]             ; 0238CE44 b220dde1
	strh     r0, [r3]                 ; 0238CE48 b000c3e1
	and      r1, r5, #0xff            ; 0238CE4C ff1005e2
	mov      r0, r4                   ; 0238CE50 0400a0e1
	strh     r2, [r3, #2]             ; 0238CE54 b220c3e1
	bl       Ipc_0238B004             ; 0238CE58 69f8ffeb
.loc_0238CE5C:
	pop      {r3, r4, r5, lr}         ; 0238CE5C 3840bde8
	bx       lr                       ; 0238CE60 1eff2fe1
	.word    0x02FFFFAA          ; 0238CE64

