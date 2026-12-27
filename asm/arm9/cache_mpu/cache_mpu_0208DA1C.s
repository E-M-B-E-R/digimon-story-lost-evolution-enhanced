; cache_mpu/cache_mpu_0208DA1C.s  0x0208DA1C-0x02095820  (cache_mpu)
; CP15 cache, protection unit and TCM control. Categories are heuristic.

	.text


CacheMpu_0208DA1C::
; General logic (not yet identified)
; arm at 0x0208DA1C, 0x1A8 bytes, class: cache_mpu
; calls: ResourceRefAcquire, ObjCreate, Sub_02088E44, Sub_0207F60C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0208DA1C f8402de9
	sub      sp, sp, #0x28            ; 0208DA20 28d04de2
	mov      r6, r1                   ; 0208DA24 0160a0e1
	ldr      r1, [r6, #8]             ; 0208DA28 081096e5
	mov      r7, r0                   ; 0208DA2C 0070a0e1
	strh     r1, [r7, #6]             ; 0208DA30 b610c7e1
	ldrsh    r0, [r7, #6]             ; 0208DA34 f600d7e1
	ldr      r1, [r6, #4]             ; 0208DA38 041096e5
	mov      r4, #0                   ; 0208DA3C 0040a0e3
	cmp      r0, #5                   ; 0208DA40 050050e3
	movgt    r0, #5                   ; 0208DA44 0500a0c3
	strh     r1, [r7, #4]             ; 0208DA48 b410c7e1
	strhgt   r0, [r7, #6]             ; 0208DA4C b600c7c1
	bgt      .loc_0208DA5C            ; 0208DA50 010000ca
	cmp      r0, #0                   ; 0208DA54 000050e3
	strhlt   r4, [r7, #6]             ; 0208DA58 b640c7b1
.loc_0208DA5C:
	ldr      r0, [r6, #0xc]           ; 0208DA5C 0c0096e5
	strh     r0, [r7, #8]             ; 0208DA60 b800c7e1
	ldrsh    r0, [r7, #8]             ; 0208DA64 f800d7e1
	cmp      r0, #6                   ; 0208DA68 060050e3
	movgt    r0, #6                   ; 0208DA6C 0600a0c3
	strhgt   r0, [r7, #8]             ; 0208DA70 b800c7c1
	bgt      .loc_0208DA80            ; 0208DA74 010000ca
	cmp      r0, #0                   ; 0208DA78 000050e3
	strhlt   r4, [r7, #8]             ; 0208DA7C b840c7b1
.loc_0208DA80:
	ldrsh    r1, [r7, #6]             ; 0208DA80 f610d7e1
	; ptr 0x02121CFC
	ldr      r0, [pc, #0x128]         ; 0208DA84 28019fe5
	ldr      r0, [r0, r1, lsl #3]     ; 0208DA88 810190e7
	bl       ResourceRefAcquire       ; 0208DA8C a6ecffeb
	ldr      r1, [r6, #0x18]          ; 0208DA90 181096e5
	ldr      r3, [r6, #0x10]          ; 0208DA94 103096e5
	ldr      r2, [r6, #0x14]          ; 0208DA98 142096e5
	ldr      r5, [pc, #0x114]         ; 0208DA9C 14519fe5
	and      r0, r1, #0xff            ; 0208DAA0 ff0001e2
	cmp      r0, #0x7f                ; 0208DAA4 7f0050e3
	strb     r1, [sp, #0x1c]          ; 0208DAA8 1c10cde5
	movhs    r0, #0x7f                ; 0208DAAC 7f00a023
	str      r5, [sp, #4]             ; 0208DAB0 04508de5
	str      r3, [sp, #8]             ; 0208DAB4 08308de5
	str      r2, [sp, #0xc]           ; 0208DAB8 0c208de5
	strbhs   r0, [sp, #0x1c]          ; 0208DABC 1c00cd25
	bhs      .loc_0208DACC            ; 0208DAC0 0100002a
	cmp      r0, #0                   ; 0208DAC4 000050e3
	strbeq   r4, [sp, #0x1c]          ; 0208DAC8 1c40cd05
.loc_0208DACC:
	ldr      r1, [r6, #0x1c]          ; 0208DACC 1c1096e5
	and      r0, r1, #0xff            ; 0208DAD0 ff0001e2
	cmp      r0, #3                   ; 0208DAD4 030050e3
	strb     r1, [sp, #0x1d]          ; 0208DAD8 1d10cde5
	movhs    r0, #3                   ; 0208DADC 0300a023
	strbhs   r0, [sp, #0x1d]          ; 0208DAE0 1d00cd25
	bhs      .loc_0208DAF0            ; 0208DAE4 0100002a
	cmp      r0, #0                   ; 0208DAE8 000050e3
	strbeq   r4, [sp, #0x1d]          ; 0208DAEC 1d40cd05
.loc_0208DAF0:
	ldr      r0, [r6, #0x20]          ; 0208DAF0 200096e5
	and      r5, r0, #0xff            ; 0208DAF4 ff5000e2
	cmp      r5, #0xf                 ; 0208DAF8 0f0055e3
	movhs    r5, #0xf                 ; 0208DAFC 0f50a023
	bhs      .loc_0208DB0C            ; 0208DB00 0100002a
	cmp      r5, #0                   ; 0208DB04 000055e3
	moveq    r5, #0                   ; 0208DB08 0050a003
.loc_0208DB0C:
	ldr      r0, [r6, #4]             ; 0208DB0C 040096e5
	mov      r2, r5                   ; 0208DB10 0520a0e1
	tst      r0, #2                   ; 0208DB14 020010e3
	ldrne    r0, [sp, #4]             ; 0208DB18 04009d15
	orrne    r0, r0, #0x20000         ; 0208DB1C 02088013
	strne    r0, [sp, #4]             ; 0208DB20 04008d15
	ldr      r1, [sp, #4]             ; 0208DB24 04109de5
	ldr      r0, [r6]                 ; 0208DB28 000096e5
	orr      r1, r1, #0x80000000      ; 0208DB2C 021181e3
	str      r1, [sp, #4]             ; 0208DB30 04108de5
	cmp      r0, #0                   ; 0208DB34 000050e3
	add      r0, sp, #4               ; 0208DB38 04008de2
	str      r0, [sp]                 ; 0208DB3C 00008de5
	mov      r1, #0                   ; 0208DB40 0010a0e3
	ldrsh    r3, [r7, #8]             ; 0208DB44 f830d7e1
	; ptr 0x02121D2C
	ldr      r0, [pc, #0x6c]          ; 0208DB48 6c009fe5
	movne    r1, #1                   ; 0208DB4C 0110a013
	ldr      r0, [r0, r3, lsl #3]     ; 0208DB50 830190e7
	mov      r3, r4                   ; 0208DB54 0430a0e1
	bl       ObjCreate                ; 0208DB58 93dbffeb
	sub      r1, r4, #1               ; 0208DB5C 011044e2
	cmp      r0, r1                   ; 0208DB60 010050e1
	str      r0, [r7, #0xc]           ; 0208DB64 0c0087e5
	addeq    sp, sp, #0x28            ; 0208DB68 28d08d02
	moveq    r0, r4                   ; 0208DB6C 0400a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 0208DB70 f880bd08
	ldrsh    r1, [r7, #6]             ; 0208DB74 f610d7e1
	; ptr 0x02121D00
	ldr      r0, [pc, #0x40]          ; 0208DB78 40009fe5
	lsl      r1, r1, #3               ; 0208DB7C 8111a0e1
	ldrsb    r0, [r0, r1]             ; 0208DB80 d10090e1
	bl       Sub_02088E44             ; 0208DB84 aeecffeb
	movs     r3, r0                   ; 0208DB88 0030b0e1
	addeq    sp, sp, #0x28            ; 0208DB8C 28d08d02
	moveq    r0, r4                   ; 0208DB90 0400a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 0208DB94 f880bd08
	ldr      r0, [r6]                 ; 0208DB98 000096e5
	lsl      r1, r5, #4               ; 0208DB9C 0512a0e1
	mov      r2, #0x10                ; 0208DBA0 1020a0e3
	bl       Sub_0207F60C             ; 0208DBA4 98c6ffeb
	mov      r0, #1                   ; 0208DBA8 0100a0e3
	add      sp, sp, #0x28            ; 0208DBAC 28d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0208DBB0 f880bde8
	.word    0x02121CFC          ; 0208DBB4
	.word    0x40010061          ; 0208DBB8
	.word    0x02121D2C          ; 0208DBBC
	.word    0x02121D00          ; 0208DBC0


Sub_0208DBC4::
; General logic (not yet identified)
; arm at 0x0208DBC4, 0x2C bytes
; calls: ObjDestroy, ResourceRefRelease
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0208DBC4 10402de9
	mov      r4, r0                   ; 0208DBC8 0040a0e1
	ldr      r0, [r4, #0xc]           ; 0208DBCC 0c0094e5
	bl       ObjDestroy               ; 0208DBD0 73dcffeb
	ldrsh    r1, [r4, #6]             ; 0208DBD4 f610d4e1
	; ptr 0x02121CFC
	ldr      r0, [pc, #0xc]           ; 0208DBD8 0c009fe5
	ldr      r0, [r0, r1, lsl #3]     ; 0208DBDC 810190e7
	bl       ResourceRefRelease       ; 0208DBE0 6fecffeb
	mov      r0, #1                   ; 0208DBE4 0100a0e3
	pop      {r4, pc}                 ; 0208DBE8 1080bde8
	.word    0x02121CFC          ; 0208DBEC


Sub_0208DBF0::
; General logic (not yet identified)
; arm at 0x0208DBF0, 0xF0 bytes
; calls: Sub_02088448
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0208DBF0 f0402de9
	sub      sp, sp, #0x2c            ; 0208DBF4 2cd04de2
	mov      r3, #5                   ; 0208DBF8 0530a0e3
	str      r3, [sp, #8]             ; 0208DBFC 08308de5
	ldr      r3, [r0, #0xc]           ; 0208DC00 0c3090e5
	; ptr 0x02121D30
	ldr      r5, [pc, #0xbc]          ; 0208DC04 bc509fe5
	str      r3, [sp, #0xc]           ; 0208DC08 0c308de5
	ldrsh    r6, [r0, #8]             ; 0208DC0C f860d0e1
	; ptr 0x02121D32
	ldr      r3, [pc, #0xb4]          ; 0208DC10 b4309fe5
	; ptr 0x02121D01
	ldr      r4, [pc, #0xb4]          ; 0208DC14 b4409fe5
	lsl      r6, r6, #3               ; 0208DC18 8661a0e1
	ldrsh    r5, [r5, r6]             ; 0208DC1C f65095e1
	ldrsh    r3, [r3, r6]             ; 0208DC20 f63093e1
	; ptr 0x02121D02
	ldr      ip, [pc, #0xa8]          ; 0208DC24 a8c09fe5
	str      r5, [sp, #0x10]          ; 0208DC28 10508de5
	str      r3, [sp, #0x14]          ; 0208DC2C 14308de5
	ldrsh    r6, [r0, #6]             ; 0208DC30 f660d0e1
	; ptr 0x02121D03
	ldr      r3, [pc, #0x9c]          ; 0208DC34 9c309fe5
	; ptr 0x02121CFC
	ldr      r5, [pc, #0x9c]          ; 0208DC38 9c509fe5
	lsl      r7, r6, #3               ; 0208DC3C 8671a0e1
	ldrsb    r4, [r4, r7]             ; 0208DC40 d74094e1
	ldrsb    lr, [ip, r7]             ; 0208DC44 d7e09ce1
	ldrsb    r3, [r3, r7]             ; 0208DC48 d73093e1
	ldr      r5, [r5, r6, lsl #3]     ; 0208DC4C 865195e7
	mov      ip, #0x8800              ; 0208DC50 22cba0e3
	str      r5, [sp, #0x18]          ; 0208DC54 18508de5
	str      r4, [sp, #0x1c]          ; 0208DC58 1c408de5
	str      lr, [sp, #0x20]          ; 0208DC5C 20e08de5
	strh     ip, [sp, #0x24]          ; 0208DC60 b4c2cde1
	strh     r3, [sp, #0x2a]          ; 0208DC64 ba32cde1
	cmp      r1, #0                   ; 0208DC68 000051e3
	blt      .loc_0208DC7C            ; 0208DC6C 020000ba
	cmp      r1, #0xf                 ; 0208DC70 0f0051e3
	andle    r1, r1, #0xff            ; 0208DC74 ff1001d2
	strle    r1, [sp, #0x1c]          ; 0208DC78 1c108dd5
.loc_0208DC7C:
	ldrh     r0, [r0, #4]             ; 0208DC7C b400d0e1
	mov      r1, #0                   ; 0208DC80 0010a0e3
	mov      r3, r1                   ; 0208DC84 0130a0e1
	tst      r0, #1                   ; 0208DC88 010010e3
	ldrhne   r0, [sp, #0x24]          ; 0208DC8C b402dd11
	orrne    r0, r0, #1               ; 0208DC90 01008013
	strhne   r0, [sp, #0x24]          ; 0208DC94 b402cd11
	cmp      r2, #0                   ; 0208DC98 000052e3
	ldreq    r0, [sp, #8]             ; 0208DC9C 08009d05
	orreq    r0, r0, #2               ; 0208DCA0 02008003
	streq    r0, [sp, #8]             ; 0208DCA4 08008d05
	mvn      r0, #0                   ; 0208DCA8 0000e0e3
	stm      sp, {r0, r2}             ; 0208DCAC 05008de8
	add      r0, sp, #8               ; 0208DCB0 08008de2
	mov      r2, r1                   ; 0208DCB4 0120a0e1
	bl       Sub_02088448             ; 0208DCB8 e2e9ffeb
	mov      r0, #1                   ; 0208DCBC 0100a0e3
	add      sp, sp, #0x2c            ; 0208DCC0 2cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0208DCC4 f080bde8
	.word    0x02121D30          ; 0208DCC8
	.word    0x02121D32          ; 0208DCCC
	.word    0x02121D01          ; 0208DCD0
	.word    0x02121D02          ; 0208DCD4
	.word    0x02121D03          ; 0208DCD8
	.word    0x02121CFC          ; 0208DCDC


MenuSub_0208DCE0::
; General logic (not yet identified)
; arm at 0x0208DCE0, 0x50 bytes
; calls: Strcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0208DCE0 10402de9
	ldr      r4, [pc, #0x40]          ; 0208DCE4 40409fe5
	ldrb     ip, [sp, #8]             ; 0208DCE8 08c0dde5
	str      r0, [r4, #0x44]          ; 0208DCEC 440084e5
	str      r1, [r4, #0x48]          ; 0208DCF0 481084e5
	str      r2, [r4, #0x4c]          ; 0208DCF4 4c2084e5
	ldrb     r0, [sp, #0xc]           ; 0208DCF8 0c00dde5
	strb     ip, [r4, #0x40]          ; 0208DCFC 40c0c4e5
	ldrb     r2, [sp, #0x10]          ; 0208DD00 1020dde5
	strb     r0, [r4, #0x41]          ; 0208DD04 4100c4e5
	mov      r0, r4                   ; 0208DD08 0400a0e1
	mov      r1, r3                   ; 0208DD0C 0310a0e1
	strb     r2, [r4, #0x42]          ; 0208DD10 4220c4e5
	bl       Strcpy                   ; 0208DD14 c833feeb
	ldr      r1, [sp, #0x18]          ; 0208DD18 18109de5
	ldrsh    r0, [sp, #0x14]          ; 0208DD1C f401dde1
	str      r1, [r4, #0x50]          ; 0208DD20 501084e5
	strh     r0, [r4, #0x54]          ; 0208DD24 b405c4e1
	pop      {r4, pc}                 ; 0208DD28 1080bde8
	.word    0x022312A8          ; 0208DD2C


Sub_0208DD30::
; Leaf function (calls nothing)
; arm at 0x0208DD30, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r2, [pc, #8]             ; 0208DD30 08209fe5
	str      r0, [r2, #0x428]         ; 0208DD34 280482e5
	str      r1, [r2, #0x42c]         ; 0208DD38 2c1482e5
	bx       lr                       ; 0208DD3C 1eff2fe1
	.word    0x02232300          ; 0208DD40


BtleffSlotStart::
; Starts a BTLEFFPK FRMD effect in a slot: copies the pack entry header (0x14
; bytes) and its 12-byte frame table into the slot.
; arm at 0x0208DD44, 0x140 bytes
; calls: Sub_0208DE84, FsLoadFile, MiCpuCopy8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208DD44 f8432de9
	mov      r4, #0x274               ; 0208DD48 9d4fa0e3
	mul      r7, r1, r4               ; 0208DD4C 910407e0
	ldr      r4, [pc, #0xf4]          ; 0208DD50 f4409fe5
	mov      r6, r0                   ; 0208DD54 0060a0e1
	ldr      r0, [r4, r7]             ; 0208DD58 070094e7
	mov      sb, r2                   ; 0208DD5C 0290a0e1
	mov      r8, r3                   ; 0208DD60 0380a0e1
	cmp      r0, #0                   ; 0208DD64 000050e3
	beq      .loc_0208DD74            ; 0208DD68 0100000a
	mov      r0, r1                   ; 0208DD6C 0100a0e1
	bl       Sub_0208DE84             ; 0208DD70 430000eb
.loc_0208DD74:
	ldr      r4, [pc, #0xd4]          ; 0208DD74 d4409fe5
	ldr      r5, [pc, #0xcc]          ; 0208DD78 cc509fe5
	mov      r1, r6                   ; 0208DD7C 0610a0e1
	mov      r0, r4                   ; 0208DD80 0400a0e1
	add      r6, r5, r7               ; 0208DD84 076085e0
	bl       FsLoadFile               ; 0208DD88 08f1ffeb
	str      r0, [r5, r7]             ; 0208DD8C 070085e7
	add      r0, r0, #4               ; 0208DD90 040080e2
	add      r1, r6, #4               ; 0208DD94 041086e2
	mov      r2, #0x14                ; 0208DD98 1420a0e3
	bl       MiCpuCopy8               ; 0208DD9C d7e8fdeb
	ldr      r0, [pc, #0xac]          ; 0208DDA0 ac009fe5
	ldr      r3, [r5, r7]             ; 0208DDA4 073095e7
	ldr      r1, [r0, r7]             ; 0208DDA8 071090e7
	mov      r0, #0xc                 ; 0208DDAC 0c00a0e3
	mul      r2, r1, r0               ; 0208DDB0 910002e0
	add      r0, r3, #0x18            ; 0208DDB4 180083e2
	add      r1, r6, #0x18            ; 0208DDB8 181086e2
	bl       MiCpuCopy8               ; 0208DDBC cfe8fdeb
	ldr      r0, [pc, #0x90]          ; 0208DDC0 90009fe5
	ldr      r2, [pc, #0x90]          ; 0208DDC4 90209fe5
	ldr      r1, [r0, r7]             ; 0208DDC8 071090e7
	ldr      r0, [sp, #0x20]          ; 0208DDCC 20009de5
	add      r5, sb, r1               ; 0208DDD0 015089e0
	str      r5, [r2, r7]             ; 0208DDD4 075082e7
	ldr      r1, [pc, #0x80]          ; 0208DDD8 80109fe5
	ldr      r2, [pc, #0x80]          ; 0208DDDC 80209fe5
	ldr      r1, [r1, r7]             ; 0208DDE0 071091e7
	mov      r3, #0                   ; 0208DDE4 0030a0e3
	add      r5, r8, r1               ; 0208DDE8 015088e0
	str      r5, [r2, r7]             ; 0208DDEC 075082e7
	ldr      r1, [pc, #0x70]          ; 0208DDF0 70109fe5
	mov      r5, #1                   ; 0208DDF4 0150a0e3
	strh     r5, [r1, r7]             ; 0208DDF8 b75081e1
	ldr      r2, [pc, #0x68]          ; 0208DDFC 68209fe5
	ldr      r1, [pc, #0x68]          ; 0208DE00 68109fe5
	strh     r3, [r2, r7]             ; 0208DE04 b73082e1
	strh     r3, [r1, r7]             ; 0208DE08 b73081e1
	sub      r1, r3, #1               ; 0208DE0C 011043e2
	ldr      r2, [pc, #0x5c]          ; 0208DE10 5c209fe5
	ldr      r3, [pc, #0x5c]          ; 0208DE14 5c309fe5
	strh     r1, [r2, r7]             ; 0208DE18 b71082e1
	ldrsh    r2, [r2, r7]             ; 0208DE1C f72092e1
	ldr      r1, [pc, #0x54]          ; 0208DE20 54109fe5
	cmp      r0, #0                   ; 0208DE24 000050e3
	strh     r2, [r3, r7]             ; 0208DE28 b72083e1
	strh     r2, [r1, r7]             ; 0208DE2C b72081e1
	ldr      r1, [r4, #0x48]          ; 0208DE30 481094e5
	ldr      r2, [pc, #0x44]          ; 0208DE34 44209fe5
	str      r1, [r2, r7]             ; 0208DE38 071082e7
	ldrne    r0, [r4, #0x4c]          ; 0208DE3C 4c009415
	strne    r0, [r2, r7]             ; 0208DE40 07008217
	mov      r0, #1                   ; 0208DE44 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208DE48 f883bde8
	.word    0x02231300          ; 0208DE4C
	.word    0x022312A8          ; 0208DE50
	.word    0x02231304          ; 0208DE54
	.word    0x02231308          ; 0208DE58
	.word    0x02231560          ; 0208DE5C
	.word    0x0223130C          ; 0208DE60
	.word    0x02231564          ; 0208DE64
	.word    0x02231558          ; 0208DE68
	.word    0x0223155A          ; 0208DE6C
	.word    0x0223155C          ; 0208DE70
	.word    0x0223156C          ; 0208DE74
	.word    0x0223156A          ; 0208DE78
	.word    0x02231568          ; 0208DE7C
	.word    0x02231570          ; 0208DE80


Sub_0208DE84::
; Uses multiply instructions
; arm at 0x0208DE84, 0x48 bytes
; calls: AllocCountDec, HeapFree
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0208DE84 70402de9
	mov      r1, #0x274               ; 0208DE88 9d1fa0e3
	mul      r4, r0, r1               ; 0208DE8C 900104e0
	ldr      r5, [pc, #0x2c]          ; 0208DE90 2c509fe5
	ldr      r6, [r5, r4]             ; 0208DE94 046095e7
	cmp      r6, #0                   ; 0208DE98 000056e3
	popeq    {r4, r5, r6, pc}         ; 0208DE9C 7080bd08
	beq      .loc_0208DEA8            ; 0208DEA0 0000000a
	bl       AllocCountDec            ; 0208DEA4 a1b0ffeb
.loc_0208DEA8:
	ldr      r0, [pc, #0x18]          ; 0208DEA8 18009fe5
	mov      r1, r6                   ; 0208DEAC 0610a0e1
	ldr      r0, [r0]                 ; 0208DEB0 000090e5
	bl       HeapFree                 ; 0208DEB4 106afeeb
	mov      r0, #0                   ; 0208DEB8 0000a0e3
	str      r0, [r5, r4]             ; 0208DEBC 040085e7
	pop      {r4, r5, r6, pc}         ; 0208DEC0 7080bde8
	.word    0x02231300          ; 0208DEC4
	.word    0x02173614          ; 0208DEC8


BtleffSlotsBusy::
; Returns 1 while any effect slot is playing (BTLEFF op 7 waits on this).
; arm at 0x0208DECC, 0x5C bytes, class: strlen
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x50]          ; 0208DECC 50209fe5
	mov      r3, #0                   ; 0208DED0 0030a0e3
	mov      r1, #0x274               ; 0208DED4 9d1fa0e3
.loc_0208DED8:
	mla      r0, r3, r1, r2           ; 0208DED8 932120e0
	add      r0, r0, #0x200           ; 0208DEDC 020c80e2
	ldrsh    r0, [r0, #0x58]          ; 0208DEE0 f805d0e1
	cmp      r0, #0                   ; 0208DEE4 000050e3
	movne    r0, #1                   ; 0208DEE8 0100a013
	bxne     lr                       ; 0208DEEC 1eff2f11
	add      r0, r2, r3, lsl #1       ; 0208DEF0 830082e0
	add      r0, r0, #0x1300          ; 0208DEF4 130c80e2
	ldrsh    r0, [r0, #0xa0]          ; 0208DEF8 f00ad0e1
	cmp      r0, #0                   ; 0208DEFC 000050e3
	movne    r0, #1                   ; 0208DF00 0100a013
	bxne     lr                       ; 0208DF04 1eff2f11
	add      r0, r3, #1               ; 0208DF08 010083e2
	lsl      r0, r0, #0x10            ; 0208DF0C 0008a0e1
	asr      r3, r0, #0x10            ; 0208DF10 4038a0e1
	cmp      r3, #8                   ; 0208DF14 080053e3
	blt      .loc_0208DED8            ; 0208DF18 eeffffba
	mov      r0, #0                   ; 0208DF1C 0000a0e3
	bx       lr                       ; 0208DF20 1eff2fe1
	.word    0x02231300          ; 0208DF24


BtleffSub_0208DF28::
; General logic (not yet identified)
; arm at 0x0208DF28, 0x24 bytes
; calls: BtleffSpawnSprite
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0208DF28 10402de9
	mov      r4, r1                   ; 0208DF2C 0140a0e1
	bl       BtleffSpawnSprite        ; 0208DF30 f10200eb
	ldr      r0, [pc, #0xc]           ; 0208DF34 0c009fe5
	lsl      r1, r4, #1               ; 0208DF38 8410a0e1
	mov      r2, #1                   ; 0208DF3C 0120a0e3
	strh     r2, [r0, r1]             ; 0208DF40 b12080e1
	pop      {r4, pc}                 ; 0208DF44 1080bde8
	.word    0x022326A0          ; 0208DF48


MenuSub_0208DF4C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0208DF4C, 0x80 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0208DF4C f8402de9
	mov      r7, #0                   ; 0208DF50 0070a0e3
	ldr      r6, [pc, #0x6c]          ; 0208DF54 6c609fe5
	mov      r4, r7                   ; 0208DF58 0740a0e1
	mvn      ip, #0                   ; 0208DF5C 00c0e0e3
	mov      r0, #0x274               ; 0208DF60 9d0fa0e3
.loc_0208DF64:
	mul      r5, r7, r0               ; 0208DF64 970005e0
	add      r2, r6, r5               ; 0208DF68 052086e0
	add      r1, r2, #0x200           ; 0208DF6C 021c82e2
	strh     r4, [r1, #0x58]          ; 0208DF70 b845c1e1
	str      r4, [r2, #0x264]         ; 0208DF74 644282e5
	str      r4, [r2, #0x260]         ; 0208DF78 604282e5
	strh     r4, [r1, #0x5a]          ; 0208DF7C ba45c1e1
	strh     r4, [r1, #0x5c]          ; 0208DF80 bc45c1e1
	strh     r4, [r1, #0x6c]          ; 0208DF84 bc46c1e1
	ldrsh    r3, [r1, #0x6c]          ; 0208DF88 fc36d1e1
	add      r2, r7, #1               ; 0208DF8C 012087e2
	add      lr, r6, r7, lsl #1       ; 0208DF90 87e086e0
	strh     r3, [r1, #0x6a]          ; 0208DF94 ba36c1e1
	strh     r3, [r1, #0x68]          ; 0208DF98 b836c1e1
	lsl      r1, r2, #0x10            ; 0208DF9C 0218a0e1
	add      r3, r6, r7, lsl #2       ; 0208DFA0 073186e0
	asr      r7, r1, #0x10            ; 0208DFA4 4178a0e1
	str      r4, [r6, r5]             ; 0208DFA8 054086e7
	add      r1, lr, #0x1300          ; 0208DFAC 131c8ee2
	strh     r4, [r1, #0xa0]          ; 0208DFB0 b04ac1e1
	add      r1, r3, #0x1000          ; 0208DFB4 011a83e2
	str      ip, [r1, #0x3b0]         ; 0208DFB8 b0c381e5
	cmp      r7, #8                   ; 0208DFBC 080057e3
	blt      .loc_0208DF64            ; 0208DFC0 e7ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 0208DFC4 f880bde8
	.word    0x02231300          ; 0208DFC8


MenuSub_0208DFCC::
; Contains a loop
; arm at 0x0208DFCC, 0x34 bytes
; calls: Sub_0208EBB8, Sub_0208DE84, MenuSub_0208DF4C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0208DFCC 10402de9
	mov      r4, #0                   ; 0208DFD0 0040a0e3
.loc_0208DFD4:
	mov      r0, r4                   ; 0208DFD4 0400a0e1
	bl       Sub_0208EBB8             ; 0208DFD8 f60200eb
	mov      r0, r4                   ; 0208DFDC 0400a0e1
	bl       Sub_0208DE84             ; 0208DFE0 a7ffffeb
	add      r0, r4, #1               ; 0208DFE4 010084e2
	lsl      r0, r0, #0x10            ; 0208DFE8 0008a0e1
	lsr      r4, r0, #0x10            ; 0208DFEC 2048a0e1
	cmp      r4, #8                   ; 0208DFF0 080054e3
	blo      .loc_0208DFD4            ; 0208DFF4 f6ffff3a
	bl       MenuSub_0208DF4C         ; 0208DFF8 d3ffffeb
	pop      {r4, pc}                 ; 0208DFFC 1080bde8


BtleffSlotsTick::
; Per-frame tick of the 8 BTLEFFPK effect slots (0x274 bytes each at
; 0x02231300). The frame timer at 0x0208E104 (add r0,r0,#1) advances a frame
; when duration < ticks>>1.
; arm at 0x0208E000, 0x280 bytes
; calls: CacheMpu_02079258, BlendSetPercent, BtleffSub_0208E3C8, Sub_0208DE84, ObjSetPosition, ObjFlagsSet, ObjGetFlags, Sub_0208EBB8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0208E000 f04f2de9
	sub      sp, sp, #0x34            ; 0208E004 34d04de2
	; ptr 0x02121DD4
	ldr      r6, [pc, #0x25c]         ; 0208E008 5c629fe5
	add      r4, sp, #0xc             ; 0208E00C 0c408de2
	ldm      r6!, {r0, r1, r2, r3}    ; 0208E010 0f00b6e8
	mov      r5, r4                   ; 0208E014 0450a0e1
	stm      r4!, {r0, r1, r2, r3}    ; 0208E018 0f00a4e8
	ldm      r6!, {r0, r1, r2, r3}    ; 0208E01C 0f00b6e8
	mov      r8, #0                   ; 0208E020 0080a0e3
	stm      r4!, {r0, r1, r2, r3}    ; 0208E024 0f00a4e8
	ldm      r6, {r0, r1}             ; 0208E028 030096e8
	stm      r4, {r0, r1}             ; 0208E02C 030084e8
	ldr      r0, [sp, #0x30]          ; 0208E030 30009de5
	ldr      r4, [pc, #0x234]         ; 0208E034 34429fe5
	str      r0, [sp, #8]             ; 0208E038 08008de5
	ldr      r0, [sp, #0x2c]          ; 0208E03C 2c009de5
	ldr      fp, [pc, #0x22c]         ; 0208E040 2cb29fe5
	str      r0, [sp, #4]             ; 0208E044 04008de5
	mov      sl, r8                   ; 0208E048 08a0a0e1
	mov      sb, r8                   ; 0208E04C 0890a0e1
.loc_0208E050:
	mov      r0, #0x274               ; 0208E050 9d0fa0e3
	mla      r6, r8, r0, r4           ; 0208E054 984026e0
	add      r0, r6, #0x200           ; 0208E058 020c86e2
	ldrsh    r0, [r0, #0x58]          ; 0208E05C f805d0e1
	cmp      r0, #1                   ; 0208E060 010050e3
	beq      .loc_0208E074            ; 0208E064 0200000a
	cmp      r0, #2                   ; 0208E068 020050e3
	beq      .loc_0208E0F0            ; 0208E06C 1f00000a
	b        .loc_0208E188            ; 0208E070 440000ea
.loc_0208E074:
	; func pointer
	ldr      r0, [pc, #0x1fc]         ; 0208E074 fc019fe5
	mov      r1, #0                   ; 0208E078 0010a0e3
	bl       CacheMpu_02079258        ; 0208E07C 75acffeb
	mov      r0, #0x274               ; 0208E080 9d0fa0e3
	mla      r7, r8, r0, r4           ; 0208E084 984027e0
	add      r0, r7, #0x200           ; 0208E088 020c87e2
	ldrh     ip, [r0, #0x5c]          ; 0208E08C bcc5d0e1
	mov      r1, #0xc                 ; 0208E090 0c10a0e3
	ldr      r2, [fp, #0x48]          ; 0208E094 48209be5
	mla      r3, ip, r1, r7           ; 0208E098 9c7123e0
	ldrsh    lr, [r3, #0x22]          ; 0208E09C f2e2d3e1
	mov      ip, #0x64                ; 0208E0A0 64c0a0e3
	mov      r0, #0                   ; 0208E0A4 0000a0e3
	smulbb   lr, lr, ip               ; 0208E0A8 8e0c6ee1
	asr      ip, lr, #3               ; 0208E0AC cec1a0e1
	add      ip, lr, ip, lsr #28      ; 0208E0B0 2cce8ee0
	asr      ip, ip, #4               ; 0208E0B4 4cc2a0e1
	str      ip, [sp]                 ; 0208E0B8 00c08de5
	ldrsh    ip, [r3, #0x20]          ; 0208E0BC f0c2d3e1
	mov      r3, #0x64                ; 0208E0C0 6430a0e3
	add      r2, r5, r2, lsl #3       ; 0208E0C4 822185e0
	smulbb   ip, ip, r3               ; 0208E0C8 8c036ce1
	asr      r3, ip, #3               ; 0208E0CC cc31a0e1
	add      r3, ip, r3, lsr #28      ; 0208E0D0 233e8ce0
	asr      r3, r3, #4               ; 0208E0D4 4332a0e1
	ldm      r2, {r1, r2}             ; 0208E0D8 060092e8
	bl       BlendSetPercent          ; 0208E0DC 78c7ffeb
	add      r0, r7, #0x200           ; 0208E0E0 020c87e2
	ldrsh    r1, [r0, #0x58]          ; 0208E0E4 f815d0e1
	add      r1, r1, #1               ; 0208E0E8 011081e2
	strh     r1, [r0, #0x58]          ; 0208E0EC b815c0e1
.loc_0208E0F0:
	mov      r0, #0x274               ; 0208E0F0 9d0fa0e3
	mla      r1, r8, r0, r4           ; 0208E0F4 984021e0
	add      r3, r1, #0x200           ; 0208E0F8 023c81e2
	ldrh     r0, [r3, #0x5a]          ; 0208E0FC ba05d3e1
	mov      r2, #0xc                 ; 0208E100 0c20a0e3
	add      r0, r0, #1               ; 0208E104 010080e2
	strh     r0, [r3, #0x5a]          ; 0208E108 ba05c3e1
	ldrh     r7, [r3, #0x5c]          ; 0208E10C bc75d3e1
	ldrh     r0, [r3, #0x5a]          ; 0208E110 ba05d3e1
	mla      r2, r7, r2, r1           ; 0208E114 971222e0
	ldrsh    r2, [r2, #0x18]          ; 0208E118 f821d2e1
	cmp      r2, r0, asr #1           ; 0208E11C c00052e1
	bge      .loc_0208E188            ; 0208E120 180000aa
	strh     sl, [r3, #0x5a]          ; 0208E124 baa5c3e1
	mov      r0, #1                   ; 0208E128 0100a0e3
	strh     r0, [r3, #0x58]          ; 0208E12C b805c3e1
	ldrh     r0, [r3, #0x5c]          ; 0208E130 bc05d3e1
	add      r0, r0, #1               ; 0208E134 010080e2
	strh     r0, [r3, #0x5c]          ; 0208E138 bc05c3e1
	ldrh     r2, [r3, #0x5c]          ; 0208E13C bc25d3e1
	ldr      r0, [r1, #4]             ; 0208E140 040091e5
	cmp      r2, r0                   ; 0208E144 000052e1
	blo      .loc_0208E188            ; 0208E148 0e00003a
	add      r0, r6, #0x200           ; 0208E14C 020c86e2
	strh     sl, [r0, #0x58]          ; 0208E150 b8a5c0e1
	mov      r0, r8                   ; 0208E154 0800a0e1
	bl       BtleffSub_0208E3C8       ; 0208E158 9a0000eb
	mov      r0, r8                   ; 0208E15C 0800a0e1
	bl       Sub_0208DE84             ; 0208E160 47ffffeb
	ldr      r1, [fp, #0x48]          ; 0208E164 48109be5
	mov      r0, sl                   ; 0208E168 0a00a0e1
	lsl      r2, r1, #1               ; 0208E16C 8120a0e1
	str      sl, [sp]                 ; 0208E170 00a08de5
	ldr      r1, [r5, r2, lsl #2]     ; 0208E174 021195e7
	add      r2, r5, r2, lsl #2       ; 0208E178 022185e0
	ldr      r2, [r2, #4]             ; 0208E17C 042092e5
	mov      r3, #0x64                ; 0208E180 6430a0e3
	bl       BlendSetPercent          ; 0208E184 4ec7ffeb
.loc_0208E188:
	add      r0, r4, r8, lsl #1       ; 0208E188 880084e0
	add      r0, r0, #0x1300          ; 0208E18C 130c80e2
	ldrsh    r0, [r0, #0xa0]          ; 0208E190 f00ad0e1
	cmp      r0, #1                   ; 0208E194 010050e3
	bne      .loc_0208E250            ; 0208E198 2c00001a
	add      r1, r4, r8, lsl #3       ; 0208E19C 881184e0
	add      r2, r1, #0x1000          ; 0208E1A0 012a81e2
	ldr      r1, [r2, #0x3d0]         ; 0208E1A4 d01392e5
	ldr      r3, [r2, #0x3d4]         ; 0208E1A8 d43392e5
	ldr      r2, [pc, #0xc8]          ; 0208E1AC c8209fe5
	add      r0, r4, r8, lsl #2       ; 0208E1B0 080184e0
	ldr      r6, [r2, #0x428]         ; 0208E1B4 286492e5
	add      r0, r0, #0x1000          ; 0208E1B8 010a80e2
	ldr      r2, [r2, #0x42c]         ; 0208E1BC 2c2492e5
	ldr      r0, [r0, #0x3b0]         ; 0208E1C0 b00390e5
	sub      r1, r1, r6               ; 0208E1C4 061041e0
	sub      r2, r3, r2               ; 0208E1C8 022043e0
	bl       ObjSetPosition           ; 0208E1CC 24dbffeb
	add      r0, r4, r8, lsl #2       ; 0208E1D0 080184e0
	add      r0, r0, #0x1000          ; 0208E1D4 010a80e2
	ldr      r0, [r0, #0x3b0]         ; 0208E1D8 b00390e5
	mov      r1, #0x10                ; 0208E1DC 1010a0e3
	bl       ObjFlagsSet              ; 0208E1E0 a7dbffeb
	mov      r0, #0x64                ; 0208E1E4 6400a0e3
	str      r0, [sp]                 ; 0208E1E8 00008de5
	ldr      r1, [sp, #4]             ; 0208E1EC 04109de5
	ldr      r2, [sp, #8]             ; 0208E1F0 08209de5
	mov      r0, sb                   ; 0208E1F4 0900a0e1
	mov      r3, #0x32                ; 0208E1F8 3230a0e3
	bl       BlendSetPercent          ; 0208E1FC 30c7ffeb
	add      r0, r4, r8, lsl #2       ; 0208E200 080184e0
	add      r0, r0, #0x1000          ; 0208E204 010a80e2
	ldr      r0, [r0, #0x3b0]         ; 0208E208 b00390e5
	bl       ObjGetFlags              ; 0208E20C b1dbffeb
	tst      r0, #0x40                ; 0208E210 400010e3
	beq      .loc_0208E250            ; 0208E214 0d00000a
	mov      r0, r8                   ; 0208E218 0800a0e1
	bl       Sub_0208EBB8             ; 0208E21C 650200eb
	add      r0, r4, r8, lsl #1       ; 0208E220 880084e0
	add      r0, r0, #0x1300          ; 0208E224 130c80e2
	strh     sb, [r0, #0xa0]          ; 0208E228 b09ac0e1
	ldr      r1, [fp, #0x48]          ; 0208E22C 48109be5
	mov      r0, sb                   ; 0208E230 0900a0e1
	lsl      r2, r1, #1               ; 0208E234 8120a0e1
	str      sb, [sp]                 ; 0208E238 00908de5
	ldr      r1, [r5, r2, lsl #2]     ; 0208E23C 021195e7
	add      r2, r5, r2, lsl #2       ; 0208E240 022185e0
	ldr      r2, [r2, #4]             ; 0208E244 042092e5
	mov      r3, #0x64                ; 0208E248 6430a0e3
	bl       BlendSetPercent          ; 0208E24C 1cc7ffeb
.loc_0208E250:
	add      r0, r8, #1               ; 0208E250 010088e2
	lsl      r0, r0, #0x10            ; 0208E254 0008a0e1
	lsr      r8, r0, #0x10            ; 0208E258 2088a0e1
	cmp      r8, #8                   ; 0208E25C 080058e3
	blo      .loc_0208E050            ; 0208E260 7affff3a
	add      sp, sp, #0x34            ; 0208E264 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0208E268 f08fbde8
	.word    0x02121DD4          ; 0208E26C
	.word    0x02231300          ; 0208E270
	.word    0x022312A8          ; 0208E274
	; func pointer -> Sub_0208E9EC
	.word    0x0208E9EC          ; 0208E278
	.word    0x02232300          ; 0208E27C


Sub_0208E280::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0208E280, 0x148 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208E280 f8432de9
	mov      r4, #0x274               ; 0208E284 9d4fa0e3
	mul      lr, r0, r4               ; 0208E288 90040ee0
	ldr      r5, [sp, #0x24]          ; 0208E28C 24509de5
	mov      r4, #0                   ; 0208E290 0040a0e3
	ldr      ip, [pc, #0x124]         ; 0208E294 24c19fe5
	str      r4, [r5]                 ; 0208E298 004085e5
	ldr      r0, [pc, #0x120]         ; 0208E29C 20019fe5
	ldr      sb, [ip, lr]             ; 0208E2A0 0e909ce7
	ldr      r8, [r0, lr]             ; 0208E2A4 0e8090e7
	ldr      r6, [sp, #0x20]          ; 0208E2A8 20609de5
	add      r7, r8, sb               ; 0208E2AC 097088e0
	cmp      r7, #0x20                ; 0208E2B0 200057e3
	bhs      .loc_0208E300            ; 0208E2B4 1100002a
	cmp      r8, #0                   ; 0208E2B8 000058e3
	bge      .loc_0208E2E8            ; 0208E2BC 090000aa
	rsb      r7, r8, #0               ; 0208E2C0 007068e2
	str      r7, [r5]                 ; 0208E2C4 007085e5
	ldr      r5, [ip, lr]             ; 0208E2C8 0e509ce7
	ldr      r0, [r0, lr]             ; 0208E2CC 0e0090e7
	add      r0, r5, r0               ; 0208E2D0 000085e0
	str      r0, [r1]                 ; 0208E2D4 000081e5
	str      r4, [r2]                 ; 0208E2D8 004082e5
	str      r4, [r3]                 ; 0208E2DC 004083e5
	str      r4, [r6]                 ; 0208E2E0 004086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208E2E4 f883bde8
.loc_0208E2E8:
	str      sb, [r1]                 ; 0208E2E8 009081e5
	str      r4, [r2]                 ; 0208E2EC 004082e5
	ldr      r0, [r0, lr]             ; 0208E2F0 0e0090e7
	str      r0, [r3]                 ; 0208E2F4 000083e5
	str      r4, [r6]                 ; 0208E2F8 004086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208E2FC f883bde8
.loc_0208E300:
	cmp      r8, #0x20                ; 0208E300 200058e3
	blt      .loc_0208E354            ; 0208E304 120000ba
	cmp      r7, #0x3f                ; 0208E308 3f0057e3
	bls      .loc_0208E334            ; 0208E30C 0800009a
	str      r4, [r3]                 ; 0208E310 004083e5
	ldr      r3, [r0, lr]             ; 0208E314 0e3090e7
	sub      r3, r3, #0x20            ; 0208E318 203043e2
	str      r3, [r6]                 ; 0208E31C 003086e5
	str      r4, [r1]                 ; 0208E320 004081e5
	ldr      r0, [r0, lr]             ; 0208E324 0e0090e7
	rsb      r0, r0, #0x40            ; 0208E328 400060e2
	str      r0, [r2]                 ; 0208E32C 000082e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208E330 f883bde8
.loc_0208E334:
	str      r4, [r1]                 ; 0208E334 004081e5
	ldr      r1, [ip, lr]             ; 0208E338 0e109ce7
	str      r1, [r2]                 ; 0208E33C 001082e5
	str      r4, [r3]                 ; 0208E340 004083e5
	ldr      r0, [r0, lr]             ; 0208E344 0e0090e7
	sub      r0, r0, #0x20            ; 0208E348 200040e2
	str      r0, [r6]                 ; 0208E34C 000086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208E350 f883bde8
.loc_0208E354:
	cmp      r8, #0                   ; 0208E354 000058e3
	bge      .loc_0208E39C            ; 0208E358 0f0000aa
	cmp      r7, #0                   ; 0208E35C 000057e3
	strle    r4, [r1]                 ; 0208E360 004081d5
	strle    r4, [r2]                 ; 0208E364 004082d5
	strle    r4, [r3]                 ; 0208E368 004083d5
	strle    r4, [r6]                 ; 0208E36C 004086d5
	pople    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208E370 f883bdd8
	rsb      r7, r8, #0               ; 0208E374 007068e2
	str      r7, [r5]                 ; 0208E378 007085e5
	ldr      r5, [ip, lr]             ; 0208E37C 0e509ce7
	ldr      r0, [r0, lr]             ; 0208E380 0e0090e7
	add      r0, r5, r0               ; 0208E384 000085e0
	str      r0, [r1]                 ; 0208E388 000081e5
	str      r4, [r2]                 ; 0208E38C 004082e5
	str      r4, [r3]                 ; 0208E390 004083e5
	str      r4, [r6]                 ; 0208E394 004086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208E398 f883bde8
.loc_0208E39C:
	sub      r5, r7, #0x20            ; 0208E39C 205047e2
	str      r5, [r2]                 ; 0208E3A0 005082e5
	ldr      r2, [ip, lr]             ; 0208E3A4 0e209ce7
	sub      r2, r2, r5               ; 0208E3A8 052042e0
	str      r2, [r1]                 ; 0208E3AC 002081e5
	ldr      r0, [r0, lr]             ; 0208E3B0 0e0090e7
	str      r0, [r3]                 ; 0208E3B4 000083e5
	str      r4, [r6]                 ; 0208E3B8 004086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208E3BC f883bde8
	.word    0x02231310          ; 0208E3C0
	.word    0x02231560          ; 0208E3C4


BtleffSub_0208E3C8::
; Uses multiply instructions
; Contains a loop
; arm at 0x0208E3C8, 0x1BC bytes
; calls: HeapAlloc, AllocCountInc, MiCpuFill8, Sub_0208E280, Sub_0207B4D4, AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 0208E3C8 f0432de9
	sub      sp, sp, #0x3c            ; 0208E3CC 3cd04de2
	mov      r6, r0                   ; 0208E3D0 0060a0e1
	mov      r0, #0x274               ; 0208E3D4 9d0fa0e3
	; ptr 0x02121D94
	ldr      r8, [pc, #0x188]         ; 0208E3D8 88819fe5
	mul      r5, r6, r0               ; 0208E3DC 960005e0
	add      r4, sp, #0x1c            ; 0208E3E0 1c408de2
	ldm      r8!, {r0, r1, r2, r3}    ; 0208E3E4 0f00b8e8
	stm      r4!, {r0, r1, r2, r3}    ; 0208E3E8 0f00a4e8
	ldm      r8, {r0, r1, r2, r3}     ; 0208E3EC 0f0098e8
	stm      r4, {r0, r1, r2, r3}     ; 0208E3F0 0f0084e8
	ldr      r7, [pc, #0x170]         ; 0208E3F4 70719fe5
	ldr      r0, [pc, #0x170]         ; 0208E3F8 70019fe5
	ldr      r1, [r7, r5]             ; 0208E3FC 051097e7
	ldr      r0, [r0]                 ; 0208E400 000090e5
	lsl      r1, r1, #1               ; 0208E404 8110a0e1
	mov      r2, #4                   ; 0208E408 0420a0e3
	mov      r4, #0                   ; 0208E40C 0040a0e3
	bl       HeapAlloc                ; 0208E410 ad68feeb
	movs     r8, r0                   ; 0208E414 0080b0e1
	beq      .loc_0208E420            ; 0208E418 0000000a
	bl       AllocCountInc            ; 0208E41C 3dafffeb
.loc_0208E420:
	ldr      r1, [r7, r5]             ; 0208E420 051097e7
	mov      r0, r8                   ; 0208E424 0800a0e1
	lsl      r2, r1, #1               ; 0208E428 8120a0e1
	mov      r1, #0                   ; 0208E42C 0010a0e3
	bl       MiCpuFill8               ; 0208E430 d4e6fdeb
	add      r0, sp, #0xc             ; 0208E434 0c008de2
	str      r0, [sp]                 ; 0208E438 00008de5
	add      r7, sp, #8               ; 0208E43C 08708de2
	add      r1, sp, #0x18            ; 0208E440 18108de2
	add      r2, sp, #0x14            ; 0208E444 14208de2
	add      r3, sp, #0x10            ; 0208E448 10308de2
	mov      r0, r6                   ; 0208E44C 0600a0e1
	str      r7, [sp, #4]             ; 0208E450 04708de5
	bl       Sub_0208E280             ; 0208E454 89ffffeb
	mov      r0, #0x274               ; 0208E458 9d0fa0e3
	mul      r2, r6, r0               ; 0208E45C 960002e0
	ldr      r1, [pc, #0x10c]         ; 0208E460 0c119fe5
	mov      r6, #0                   ; 0208E464 0060a0e3
	ldr      r0, [r1, #0x44]          ; 0208E468 440091e5
	ldr      r1, [pc, #0x104]         ; 0208E46C 04119fe5
	cmp      r0, #1                   ; 0208E470 010050e3
	ldr      r0, [pc, #0x100]         ; 0208E474 00019fe5
	ldr      r7, [r1, r2]             ; 0208E478 027091e7
	ldr      r0, [r0, r5]             ; 0208E47C 050090e7
	addeq    r7, r7, #4               ; 0208E480 04708702
	cmp      r0, #0                   ; 0208E484 000050e3
	bls      .loc_0208E544            ; 0208E488 2d00009a
	ldr      r0, [pc, #0xec]          ; 0208E48C ec009fe5
	add      sb, r0, r5               ; 0208E490 059080e0
	add      r5, sp, #0x1c            ; 0208E494 1c508de2
.loc_0208E498:
	ldr      r0, [sb, #0x264]         ; 0208E498 640299e5
	adds     r2, r6, r0               ; 0208E49C 002096e0
	bmi      .loc_0208E534            ; 0208E4A0 2300004a
	ldr      r3, [sp, #0x18]          ; 0208E4A4 18309de5
	cmp      r3, #0                   ; 0208E4A8 000053e3
	beq      .loc_0208E4CC            ; 0208E4AC 0600000a
	ldr      r1, [sp, #0x10]          ; 0208E4B0 10109de5
	ldr      r0, [r5, r7, lsl #2]     ; 0208E4B4 070195e7
	add      r1, r1, r2, lsl #5       ; 0208E4B8 821281e0
	mov      r2, r4                   ; 0208E4BC 0420a0e1
	lsl      r1, r1, #1               ; 0208E4C0 8110a0e1
	lsl      r3, r3, #1               ; 0208E4C4 8330a0e1
	bl       Sub_0207B4D4             ; 0208E4C8 01b4ffeb
.loc_0208E4CC:
	ldr      r3, [sp, #0x18]          ; 0208E4CC 18309de5
	cmp      r3, #0x20                ; 0208E4D0 200053e3
	bne      .loc_0208E500            ; 0208E4D4 0900001a
	ldr      r0, [sb, #0x264]         ; 0208E4D8 640299e5
	ldr      r1, [sp, #0x10]          ; 0208E4DC 10109de5
	add      r0, r6, r0               ; 0208E4E0 000086e0
	add      r0, r1, r0, lsl #5       ; 0208E4E4 800281e0
	add      r1, r0, #0x400           ; 0208E4E8 011b80e2
	ldr      r0, [r5, r7, lsl #2]     ; 0208E4EC 070195e7
	mov      r2, r4                   ; 0208E4F0 0420a0e1
	lsl      r1, r1, #1               ; 0208E4F4 8110a0e1
	lsl      r3, r3, #1               ; 0208E4F8 8330a0e1
	bl       Sub_0207B4D4             ; 0208E4FC f4b3ffeb
.loc_0208E500:
	ldr      r3, [sp, #0x14]          ; 0208E500 14309de5
	cmp      r3, #0                   ; 0208E504 000053e3
	beq      .loc_0208E534            ; 0208E508 0900000a
	ldr      r0, [sb, #0x264]         ; 0208E50C 640299e5
	ldr      r1, [sp, #0xc]           ; 0208E510 0c109de5
	add      r0, r6, r0               ; 0208E514 000086e0
	add      r0, r1, r0, lsl #5       ; 0208E518 800281e0
	add      r1, r0, #0x400           ; 0208E51C 011b80e2
	ldr      r0, [r5, r7, lsl #2]     ; 0208E520 070195e7
	mov      r2, r4                   ; 0208E524 0420a0e1
	lsl      r1, r1, #1               ; 0208E528 8110a0e1
	lsl      r3, r3, #1               ; 0208E52C 8330a0e1
	bl       Sub_0207B4D4             ; 0208E530 e7b3ffeb
.loc_0208E534:
	ldr      r0, [sb, #0x14]          ; 0208E534 140099e5
	add      r6, r6, #1               ; 0208E538 016086e2
	cmp      r6, r0                   ; 0208E53C 000056e1
	blo      .loc_0208E498            ; 0208E540 d4ffff3a
.loc_0208E544:
	cmp      r8, #0                   ; 0208E544 000058e3
	beq      .loc_0208E550            ; 0208E548 0000000a
	bl       AllocCountDec            ; 0208E54C f7aeffeb
.loc_0208E550:
	ldr      r0, [pc, #0x18]          ; 0208E550 18009fe5
	mov      r1, r8                   ; 0208E554 0810a0e1
	ldr      r0, [r0]                 ; 0208E558 000090e5
	bl       HeapFree                 ; 0208E55C 6668feeb
	add      sp, sp, #0x3c            ; 0208E560 3cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0208E564 f083bde8
	.word    0x02121D94          ; 0208E568
	.word    0x02231310          ; 0208E56C
	.word    0x02173614          ; 0208E570
	.word    0x022312A8          ; 0208E574
	.word    0x02231570          ; 0208E578
	.word    0x02231314          ; 0208E57C
	.word    0x02231300          ; 0208E580


Sub_0208E584::
; References strings: "[SCRN%02d]"
; Uses multiply instructions
; Contains a loop
; arm at 0x0208E584, 0x284 bytes
; calls: Sprintf, Sub_0201AE1C, MiCpuCopy8, Sub_0208E280, Sub_0207B4D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 0208E584 f8472de9
	sub      sp, sp, #0x3c            ; 0208E588 3cd04de2
	mov      r4, r1                   ; 0208E58C 0140a0e1
	mov      r1, #0x274               ; 0208E590 9d1fa0e3
	mul      r7, r4, r1               ; 0208E594 940107e0
	ldr      r1, [pc, #0x240]         ; 0208E598 40129fe5
	; ptr 0x02121DB4
	ldr      r6, [pc, #0x240]         ; 0208E59C 40629fe5
	ldr      r8, [r1, r7]             ; 0208E5A0 078091e7
	mov      sb, r0                   ; 0208E5A4 0090a0e1
	add      r5, sp, #0x1c            ; 0208E5A8 1c508de2
	ldm      r6!, {r0, r1, r2, r3}    ; 0208E5AC 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 0208E5B0 0f00a5e8
	cmp      r8, #0                   ; 0208E5B4 000058e3
	ldm      r6, {r0, r1, r2, r3}     ; 0208E5B8 0f0096e8
	addeq    sp, sp, #0x3c            ; 0208E5BC 3cd08d02
	stm      r5, {r0, r1, r2, r3}     ; 0208E5C0 0f0085e8
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0208E5C4 f887bd08
	ldr      r6, [pc, #0x218]         ; 0208E5C8 18629fe5
	; string "[SCRN%02d]"
	ldr      r1, [pc, #0x218]         ; 0208E5CC 18129fe5
	mov      r0, r6                   ; 0208E5D0 0600a0e1
	mov      r2, sb                   ; 0208E5D4 0920a0e1
	bl       Sprintf                  ; 0208E5D8 7340feeb
	ldr      sl, [pc, #0x20c]         ; 0208E5DC 0ca29fe5
	mov      sb, #0                   ; 0208E5E0 0090a0e3
	ldr      r0, [sl, #0x50]          ; 0208E5E4 50009ae5
	cmp      r0, #0                   ; 0208E5E8 000050e3
	bls      .loc_0208E634            ; 0208E5EC 1000009a
	mov      r5, #8                   ; 0208E5F0 0850a0e3
.loc_0208E5F4:
	mov      r1, r6                   ; 0208E5F4 0610a0e1
	mov      r2, r5                   ; 0208E5F8 0520a0e1
	add      r0, r8, sb               ; 0208E5FC 090088e0
	bl       Sub_0201AE1C             ; 0208E600 0532feeb
	cmp      r0, #0                   ; 0208E604 000050e3
	bne      .loc_0208E624            ; 0208E608 0500001a
	ldr      r1, [pc, #0x1e0]         ; 0208E60C e0119fe5
	add      r0, r8, sb               ; 0208E610 090088e0
	mov      r2, #0xc                 ; 0208E614 0c20a0e3
	bl       MiCpuCopy8               ; 0208E618 b8e6fdeb
	add      sb, sb, #0xc             ; 0208E61C 0c9089e2
	b        .loc_0208E634            ; 0208E620 030000ea
.loc_0208E624:
	ldr      r0, [sl, #0x50]          ; 0208E624 50009ae5
	add      sb, sb, #1               ; 0208E628 019089e2
	cmp      sb, r0                   ; 0208E62C 000059e1
	blo      .loc_0208E5F4            ; 0208E630 efffff3a
.loc_0208E634:
	ldr      r0, [pc, #0x1b4]         ; 0208E634 b4019fe5
	ldr      r5, [pc, #0x1b8]         ; 0208E638 b8519fe5
	ldr      r2, [r0, #0x4c]          ; 0208E63C 4c2090e5
	ldr      r1, [r5, r7]             ; 0208E640 071095e7
	add      r6, r8, sb               ; 0208E644 096088e0
	cmp      r2, r1                   ; 0208E648 010052e1
	ldrb     r2, [r0, #0x41]          ; 0208E64C 4120d0e5
	ldrbeq   r2, [r0, #0x42]          ; 0208E650 4220d005
	cmp      r2, #0                   ; 0208E654 000052e3
	beq      .loc_0208E6AC            ; 0208E658 1300000a
	ldr      r3, [pc, #0x198]         ; 0208E65C 98319fe5
	mov      r0, #0                   ; 0208E660 0000a0e3
	ldr      r1, [r3, #8]             ; 0208E664 081093e5
	lsrs     r1, r1, #1               ; 0208E668 a110b0e1
	beq      .loc_0208E6AC            ; 0208E66C 0e00000a
	lsl      r1, r2, #0x1c            ; 0208E670 021ea0e1
	lsr      r1, r1, #0x10            ; 0208E674 2118a0e1
	lsl      r2, r1, #0x10            ; 0208E678 0128a0e1
	ldr      r1, [pc, #0x17c]         ; 0208E67C 7c119fe5
.loc_0208E680:
	lsl      sb, r0, #1               ; 0208E680 8090a0e1
	ldrh     r8, [r6, sb]             ; 0208E684 b98096e1
	add      r0, r0, #1               ; 0208E688 010080e2
	and      r8, r8, r1               ; 0208E68C 018008e0
	strh     r8, [r6, sb]             ; 0208E690 b98086e1
	ldrh     r8, [r6, sb]             ; 0208E694 b98096e1
	orr      r8, r8, r2, lsr #16      ; 0208E698 228888e1
	strh     r8, [r6, sb]             ; 0208E69C b98086e1
	ldr      r8, [r3, #8]             ; 0208E6A0 088093e5
	cmp      r0, r8, lsr #1           ; 0208E6A4 a80050e1
	blo      .loc_0208E680            ; 0208E6A8 f4ffff3a
.loc_0208E6AC:
	add      r0, sp, #0xc             ; 0208E6AC 0c008de2
	str      r0, [sp]                 ; 0208E6B0 00008de5
	add      r8, sp, #8               ; 0208E6B4 08808de2
	add      r1, sp, #0x18            ; 0208E6B8 18108de2
	add      r2, sp, #0x14            ; 0208E6BC 14208de2
	add      r3, sp, #0x10            ; 0208E6C0 10308de2
	mov      r0, r4                   ; 0208E6C4 0400a0e1
	str      r8, [sp, #4]             ; 0208E6C8 04808de5
	bl       Sub_0208E280             ; 0208E6CC ebfeffeb
	ldr      r0, [pc, #0x118]         ; 0208E6D0 18019fe5
	ldr      r4, [r5, r7]             ; 0208E6D4 074095e7
	ldr      r0, [r0, #0x44]          ; 0208E6D8 440090e5
	mov      r5, #0                   ; 0208E6DC 0050a0e3
	cmp      r0, #1                   ; 0208E6E0 010050e3
	ldr      r0, [pc, #0x118]         ; 0208E6E4 18019fe5
	addeq    r4, r4, #4               ; 0208E6E8 04408402
	ldr      r0, [r0, r7]             ; 0208E6EC 070090e7
	cmp      r0, #0                   ; 0208E6F0 000050e3
	addls    sp, sp, #0x3c            ; 0208E6F4 3cd08d92
	popls    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0208E6F8 f887bd98
	ldr      r0, [pc, #0xdc]          ; 0208E6FC dc009fe5
	add      r8, sp, #0x1c            ; 0208E700 1c808de2
	add      r7, r0, r7               ; 0208E704 077080e0
.loc_0208E708:
	ldr      r0, [r7, #0x264]         ; 0208E708 640297e5
	adds     sl, r5, r0               ; 0208E70C 00a095e0
	bmi      .loc_0208E7C8            ; 0208E710 2c00004a
	ldr      r3, [sp, #0x18]          ; 0208E714 18309de5
	cmp      r3, #0                   ; 0208E718 000053e3
	beq      .loc_0208E748            ; 0208E71C 0900000a
	ldr      r1, [sp, #8]             ; 0208E720 08109de5
	ldr      r0, [r7, #0x10]          ; 0208E724 100097e5
	ldr      sb, [sp, #0x10]          ; 0208E728 10909de5
	mla      r2, r5, r0, r1           ; 0208E72C 951022e0
	add      r1, sb, sl, lsl #5       ; 0208E730 8a1289e0
	ldr      r0, [r8, r4, lsl #2]     ; 0208E734 040198e7
	lsl      r1, r1, #1               ; 0208E738 8110a0e1
	add      r2, r6, r2, lsl #1       ; 0208E73C 822086e0
	lsl      r3, r3, #1               ; 0208E740 8330a0e1
	bl       Sub_0207B4D4             ; 0208E744 62b3ffeb
.loc_0208E748:
	ldr      r3, [sp, #0x18]          ; 0208E748 18309de5
	cmp      r3, #0x20                ; 0208E74C 200053e3
	bne      .loc_0208E788            ; 0208E750 0c00001a
	ldr      r1, [sp, #8]             ; 0208E754 08109de5
	ldr      r0, [r7, #0x10]          ; 0208E758 100097e5
	ldr      sb, [r7, #0x264]         ; 0208E75C 649297e5
	mla      r2, r5, r0, r1           ; 0208E760 951022e0
	ldr      r1, [sp, #0x10]          ; 0208E764 10109de5
	add      r0, r5, sb               ; 0208E768 090085e0
	add      r0, r1, r0, lsl #5       ; 0208E76C 800281e0
	add      r1, r0, #0x400           ; 0208E770 011b80e2
	ldr      r0, [r8, r4, lsl #2]     ; 0208E774 040198e7
	lsl      r1, r1, #1               ; 0208E778 8110a0e1
	add      r2, r6, r2, lsl #1       ; 0208E77C 822086e0
	lsl      r3, r3, #1               ; 0208E780 8330a0e1
	bl       Sub_0207B4D4             ; 0208E784 52b3ffeb
.loc_0208E788:
	ldr      r3, [sp, #0x14]          ; 0208E788 14309de5
	cmp      r3, #0                   ; 0208E78C 000053e3
	beq      .loc_0208E7C8            ; 0208E790 0c00000a
	ldr      r1, [sp, #0x18]          ; 0208E794 18109de5
	ldr      r0, [r7, #0x10]          ; 0208E798 100097e5
	ldr      sb, [r7, #0x264]         ; 0208E79C 649297e5
	mla      r2, r5, r0, r1           ; 0208E7A0 951022e0
	ldr      r1, [sp, #0xc]           ; 0208E7A4 0c109de5
	add      r0, r5, sb               ; 0208E7A8 090085e0
	add      r0, r1, r0, lsl #5       ; 0208E7AC 800281e0
	add      r1, r0, #0x400           ; 0208E7B0 011b80e2
	ldr      r0, [r8, r4, lsl #2]     ; 0208E7B4 040198e7
	lsl      r1, r1, #1               ; 0208E7B8 8110a0e1
	add      r2, r6, r2, lsl #1       ; 0208E7BC 822086e0
	lsl      r3, r3, #1               ; 0208E7C0 8330a0e1
	bl       Sub_0207B4D4             ; 0208E7C4 42b3ffeb
.loc_0208E7C8:
	ldr      r0, [r7, #0x14]          ; 0208E7C8 140097e5
	add      r5, r5, #1               ; 0208E7CC 015085e2
	cmp      r5, r0                   ; 0208E7D0 000055e1
	blo      .loc_0208E708            ; 0208E7D4 cbffff3a
	add      sp, sp, #0x3c            ; 0208E7D8 3cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0208E7DC f887bde8
	.word    0x02231300          ; 0208E7E0
	.word    0x02121DB4          ; 0208E7E4
	.word    0x02231298          ; 0208E7E8
	; ptr to string "[SCRN%02d]"
	.word    0x02152870          ; 0208E7EC
	.word    0x022312A8          ; 0208E7F0
	.word    0x0223128C          ; 0208E7F4
	.word    0x02231570          ; 0208E7F8
	.word    0x0223128C          ; 0208E7FC
	.word    0x00000FFF          ; 0208E800
	.word    0x02231314          ; 0208E804


Sub_0208E808::
; References strings: "[NCGD%02d]"
; Uses multiply instructions
; Contains a loop
; arm at 0x0208E808, 0x108 bytes
; calls: Sprintf, Sub_0201AE1C, MiCpuCopy8, Sub_0207B4D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208E808 f8432de9
	sub      sp, sp, #0x20            ; 0208E80C 20d04de2
	mov      r2, #0x274               ; 0208E810 9d2fa0e3
	mul      r7, r1, r2               ; 0208E814 910207e0
	ldr      r1, [pc, #0xd0]          ; 0208E818 d0109fe5
	; ptr 0x02121D74
	ldr      r6, [pc, #0xd0]          ; 0208E81C d0609fe5
	ldr      r5, [r1, r7]             ; 0208E820 075091e7
	mov      r8, r0                   ; 0208E824 0080a0e1
	add      r4, sp, #0               ; 0208E828 00408de2
	ldm      r6!, {r0, r1, r2, r3}    ; 0208E82C 0f00b6e8
	stm      r4!, {r0, r1, r2, r3}    ; 0208E830 0f00a4e8
	cmp      r5, #0                   ; 0208E834 000055e3
	ldm      r6, {r0, r1, r2, r3}     ; 0208E838 0f0096e8
	addeq    sp, sp, #0x20            ; 0208E83C 20d08d02
	stm      r4, {r0, r1, r2, r3}     ; 0208E840 0f0084e8
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208E844 f883bd08
	ldr      r4, [pc, #0xa8]          ; 0208E848 a8409fe5
	; string "[NCGD%02d]"
	ldr      r1, [pc, #0xa8]          ; 0208E84C a8109fe5
	mov      r0, r4                   ; 0208E850 0400a0e1
	mov      r2, r8                   ; 0208E854 0820a0e1
	bl       Sprintf                  ; 0208E858 d33ffeeb
	ldr      r8, [pc, #0x9c]          ; 0208E85C 9c809fe5
	mov      r6, #0                   ; 0208E860 0060a0e3
	ldr      r0, [r8, #0x50]          ; 0208E864 500098e5
	cmp      r0, #0                   ; 0208E868 000050e3
	bls      .loc_0208E8B4            ; 0208E86C 1000009a
	mov      sb, #8                   ; 0208E870 0890a0e3
.loc_0208E874:
	mov      r1, r4                   ; 0208E874 0410a0e1
	mov      r2, sb                   ; 0208E878 0920a0e1
	add      r0, r5, r6               ; 0208E87C 060085e0
	bl       Sub_0201AE1C             ; 0208E880 6531feeb
	cmp      r0, #0                   ; 0208E884 000050e3
	bne      .loc_0208E8A4            ; 0208E888 0500001a
	ldr      r1, [pc, #0x70]          ; 0208E88C 70109fe5
	add      r0, r5, r6               ; 0208E890 060085e0
	mov      r2, #0xc                 ; 0208E894 0c20a0e3
	bl       MiCpuCopy8               ; 0208E898 18e6fdeb
	add      r6, r6, #0xc             ; 0208E89C 0c6086e2
	b        .loc_0208E8B4            ; 0208E8A0 030000ea
.loc_0208E8A4:
	ldr      r0, [r8, #0x50]          ; 0208E8A4 500098e5
	add      r6, r6, #1               ; 0208E8A8 016086e2
	cmp      r6, r0                   ; 0208E8AC 000056e1
	blo      .loc_0208E874            ; 0208E8B0 efffff3a
.loc_0208E8B4:
	ldr      r0, [pc, #0x44]          ; 0208E8B4 44009fe5
	ldr      r1, [pc, #0x48]          ; 0208E8B8 48109fe5
	ldr      r0, [r0, #0x44]          ; 0208E8BC 440090e5
	ldr      r2, [r1, r7]             ; 0208E8C0 072091e7
	cmp      r0, #1                   ; 0208E8C4 010050e3
	ldr      r1, [pc, #0x3c]          ; 0208E8C8 3c109fe5
	addeq    r2, r2, #4               ; 0208E8CC 04208202
	add      r0, sp, #0               ; 0208E8D0 00008de2
	ldr      r0, [r0, r2, lsl #2]     ; 0208E8D4 020190e7
	ldr      r3, [r1, #8]             ; 0208E8D8 083091e5
	add      r2, r5, r6               ; 0208E8DC 062085e0
	mov      r1, #0                   ; 0208E8E0 0010a0e3
	bl       Sub_0207B4D4             ; 0208E8E4 fab2ffeb
	add      sp, sp, #0x20            ; 0208E8E8 20d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208E8EC f883bde8
	.word    0x02231300          ; 0208E8F0
	.word    0x02121D74          ; 0208E8F4
	.word    0x02231298          ; 0208E8F8
	; ptr to string "[NCGD%02d]"
	.word    0x0215287C          ; 0208E8FC
	.word    0x022312A8          ; 0208E900
	.word    0x0223128C          ; 0208E904
	.word    0x02231570          ; 0208E908
	.word    0x0223128C          ; 0208E90C


Sub_0208E910::
; References strings: "[NCLD%02d]"
; Uses multiply instructions
; Contains a loop
; arm at 0x0208E910, 0xDC bytes
; calls: Sprintf, Sub_0201AE1C, MiCpuCopy8, Sub_0207EFDC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208E910 f8432de9
	mov      r2, #0x274               ; 0208E914 9d2fa0e3
	mul      r7, r1, r2               ; 0208E918 910207e0
	ldr      r1, [pc, #0xb0]          ; 0208E91C b0109fe5
	mov      r2, r0                   ; 0208E920 0020a0e1
	ldr      r5, [r1, r7]             ; 0208E924 075091e7
	cmp      r5, #0                   ; 0208E928 000055e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208E92C f883bd08
	ldr      r4, [pc, #0xa0]          ; 0208E930 a0409fe5
	; string "[NCLD%02d]"
	ldr      r1, [pc, #0xa0]          ; 0208E934 a0109fe5
	mov      r0, r4                   ; 0208E938 0400a0e1
	bl       Sprintf                  ; 0208E93C 9a3ffeeb
	ldr      r8, [pc, #0x98]          ; 0208E940 98809fe5
	mov      r6, #0                   ; 0208E944 0060a0e3
	ldr      r0, [r8, #0x50]          ; 0208E948 500098e5
	cmp      r0, #0                   ; 0208E94C 000050e3
	bls      .loc_0208E998            ; 0208E950 1000009a
	mov      sb, #8                   ; 0208E954 0890a0e3
.loc_0208E958:
	mov      r1, r4                   ; 0208E958 0410a0e1
	mov      r2, sb                   ; 0208E95C 0920a0e1
	add      r0, r5, r6               ; 0208E960 060085e0
	bl       Sub_0201AE1C             ; 0208E964 2c31feeb
	cmp      r0, #0                   ; 0208E968 000050e3
	bne      .loc_0208E988            ; 0208E96C 0500001a
	ldr      r1, [pc, #0x6c]          ; 0208E970 6c109fe5
	add      r0, r5, r6               ; 0208E974 060085e0
	mov      r2, #0xc                 ; 0208E978 0c20a0e3
	bl       MiCpuCopy8               ; 0208E97C dfe5fdeb
	add      r6, r6, #0xc             ; 0208E980 0c6086e2
	b        .loc_0208E998            ; 0208E984 030000ea
.loc_0208E988:
	ldr      r0, [r8, #0x50]          ; 0208E988 500098e5
	add      r6, r6, #1               ; 0208E98C 016086e2
	cmp      r6, r0                   ; 0208E990 000056e1
	blo      .loc_0208E958            ; 0208E994 efffff3a
.loc_0208E998:
	ldr      r0, [pc, #0x40]          ; 0208E998 40009fe5
	ldr      r1, [pc, #0x44]          ; 0208E99C 44109fe5
	ldrb     r3, [r0, #0x41]          ; 0208E9A0 4130d0e5
	ldr      r2, [r0, #0x4c]          ; 0208E9A4 4c2090e5
	ldr      r1, [r1, r7]             ; 0208E9A8 071091e7
	cmp      r2, r1                   ; 0208E9AC 010052e1
	ldrbeq   r3, [r0, #0x42]          ; 0208E9B0 4230d005
	ldr      r0, [pc, #0x24]          ; 0208E9B4 24009fe5
	mov      r2, #0x10                ; 0208E9B8 1020a0e3
	lsl      r1, r3, #0x14            ; 0208E9BC 031aa0e1
	ldr      r0, [r0, #0x44]          ; 0208E9C0 440090e5
	lsr      r1, r1, #0x10            ; 0208E9C4 2118a0e1
	add      r3, r5, r6               ; 0208E9C8 063085e0
	bl       Sub_0207EFDC             ; 0208E9CC 82c1ffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208E9D0 f883bde8
	.word    0x02231300          ; 0208E9D4
	.word    0x02231298          ; 0208E9D8
	; ptr to string "[NCLD%02d]"
	.word    0x02152888          ; 0208E9DC
	.word    0x022312A8          ; 0208E9E0
	.word    0x0223128C          ; 0208E9E4
	.word    0x02231570          ; 0208E9E8


Sub_0208E9EC::
; Uses multiply instructions
; Contains a loop
; arm at 0x0208E9EC, 0x110 bytes
; calls: Sub_0208E910, Sub_0208E808, Sub_0208E584
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0208E9EC f0412de9
	ldr      r6, [pc, #0x100]         ; 0208E9F0 00619fe5
	mov      r4, #0xc                 ; 0208E9F4 0c40a0e3
	mov      r7, #0                   ; 0208E9F8 0070a0e3
	mov      r5, #0x274               ; 0208E9FC 9d5fa0e3
.loc_0208EA00:
	mla      r8, r7, r5, r6           ; 0208EA00 976528e0
	add      r0, r8, #0x200           ; 0208EA04 020c88e2
	ldrsh    r1, [r0, #0x58]          ; 0208EA08 f815d0e1
	cmp      r1, #0                   ; 0208EA0C 000051e3
	beq      .loc_0208EAE0            ; 0208EA10 3200000a
	ldrh     r2, [r0, #0x5c]          ; 0208EA14 bc25d0e1
	mla      r1, r2, r4, r8           ; 0208EA18 928421e0
	ldrsh    r1, [r1, #0x1e]          ; 0208EA1C fe11d1e1
	cmp      r1, #0                   ; 0208EA20 000051e3
	blt      .loc_0208EA44            ; 0208EA24 060000ba
	ldrsh    r0, [r0, #0x68]          ; 0208EA28 f806d0e1
	cmp      r0, r1                   ; 0208EA2C 010050e1
	beq      .loc_0208EA44            ; 0208EA30 0300000a
	lsl      r0, r1, #0x10            ; 0208EA34 0108a0e1
	mov      r1, r7                   ; 0208EA38 0710a0e1
	lsr      r0, r0, #0x10            ; 0208EA3C 2008a0e1
	bl       Sub_0208E910             ; 0208EA40 b2ffffeb
.loc_0208EA44:
	add      r0, r8, #0x200           ; 0208EA44 020c88e2
	ldrh     r2, [r0, #0x5c]          ; 0208EA48 bc25d0e1
	mla      r1, r2, r4, r8           ; 0208EA4C 928421e0
	ldrsh    r1, [r1, #0x1c]          ; 0208EA50 fc11d1e1
	cmp      r1, #0                   ; 0208EA54 000051e3
	blt      .loc_0208EA78            ; 0208EA58 060000ba
	ldrsh    r0, [r0, #0x6a]          ; 0208EA5C fa06d0e1
	cmp      r0, r1                   ; 0208EA60 010050e1
	beq      .loc_0208EA78            ; 0208EA64 0300000a
	lsl      r0, r1, #0x10            ; 0208EA68 0108a0e1
	mov      r1, r7                   ; 0208EA6C 0710a0e1
	lsr      r0, r0, #0x10            ; 0208EA70 2008a0e1
	bl       Sub_0208E808             ; 0208EA74 63ffffeb
.loc_0208EA78:
	add      r0, r8, #0x200           ; 0208EA78 020c88e2
	ldrh     r2, [r0, #0x5c]          ; 0208EA7C bc25d0e1
	mla      r1, r2, r4, r8           ; 0208EA80 928421e0
	ldrsh    r1, [r1, #0x1a]          ; 0208EA84 fa11d1e1
	cmp      r1, #0                   ; 0208EA88 000051e3
	blt      .loc_0208EAAC            ; 0208EA8C 060000ba
	ldrsh    r0, [r0, #0x6c]          ; 0208EA90 fc06d0e1
	cmp      r0, r1                   ; 0208EA94 010050e1
	beq      .loc_0208EAAC            ; 0208EA98 0300000a
	lsl      r0, r1, #0x10            ; 0208EA9C 0108a0e1
	mov      r1, r7                   ; 0208EAA0 0710a0e1
	lsr      r0, r0, #0x10            ; 0208EAA4 2008a0e1
	bl       Sub_0208E584             ; 0208EAA8 b5feffeb
.loc_0208EAAC:
	add      r0, r8, #0x200           ; 0208EAAC 020c88e2
	ldrh     r2, [r0, #0x5c]          ; 0208EAB0 bc25d0e1
	mla      r1, r2, r4, r8           ; 0208EAB4 928421e0
	ldrsh    r1, [r1, #0x1e]          ; 0208EAB8 fe11d1e1
	strh     r1, [r0, #0x68]          ; 0208EABC b816c0e1
	ldrh     r2, [r0, #0x5c]          ; 0208EAC0 bc25d0e1
	mla      r1, r2, r4, r8           ; 0208EAC4 928421e0
	ldrsh    r1, [r1, #0x1c]          ; 0208EAC8 fc11d1e1
	strh     r1, [r0, #0x6a]          ; 0208EACC ba16c0e1
	ldrh     r2, [r0, #0x5c]          ; 0208EAD0 bc25d0e1
	mla      r1, r2, r4, r8           ; 0208EAD4 928421e0
	ldrsh    r1, [r1, #0x1a]          ; 0208EAD8 fa11d1e1
	strh     r1, [r0, #0x6c]          ; 0208EADC bc16c0e1
.loc_0208EAE0:
	add      r0, r7, #1               ; 0208EAE0 010087e2
	lsl      r0, r0, #0x10            ; 0208EAE4 0008a0e1
	lsr      r7, r0, #0x10            ; 0208EAE8 2078a0e1
	cmp      r7, #8                   ; 0208EAEC 080057e3
	blo      .loc_0208EA00            ; 0208EAF0 c2ffff3a
	pop      {r4, r5, r6, r7, r8, pc} ; 0208EAF4 f081bde8
	.word    0x02231300          ; 0208EAF8


BtleffSpawnSprite::
; btleff_spawn_sprite: BTLEFF script op 4 handler (called from
; btleff_script_run); creates the effect's sprite object with ObjCreate
; (0x020849AC) and stores the handle in the table at 0x022326B0 indexed by
; effect id. 0x0208EB94 is the hook point used by
; patches/50_fast_battle_moves.py to set the sprite's animation speed.
; arm at 0x0208EAFC, 0xBC bytes
; calls: Sub_0208EBB8, ObjCreate
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0208EAFC f8402de9
	sub      sp, sp, #0x28            ; 0208EB00 28d04de2
	ldr      r4, [pc, #0x98]          ; 0208EB04 98409fe5
	mov      r6, r1                   ; 0208EB08 0160a0e1
	ldr      r1, [r4, r6, lsl #2]     ; 0208EB0C 061194e7
	mov      r7, r0                   ; 0208EB10 0070a0e1
	mov      r5, r2                   ; 0208EB14 0250a0e1
	mov      r4, r3                   ; 0208EB18 0340a0e1
	cmn      r1, #1                   ; 0208EB1C 010071e3
	beq      .loc_0208EB2C            ; 0208EB20 0100000a
	mov      r0, r6                   ; 0208EB24 0600a0e1
	bl       Sub_0208EBB8             ; 0208EB28 220000eb
.loc_0208EB2C:
	ldr      r0, [pc, #0x74]          ; 0208EB2C 74009fe5
	ldr      r1, [pc, #0x74]          ; 0208EB30 74109fe5
	str      r5, [r0, r6, lsl #3]     ; 0208EB34 865180e7
	mov      r2, #0x69                ; 0208EB38 6920a0e3
	str      r4, [r1, r6, lsl #3]     ; 0208EB3C 864181e7
	ldr      r0, [pc, #0x68]          ; 0208EB40 68009fe5
	str      r2, [sp, #4]             ; 0208EB44 04208de5
	ldr      r2, [r0, #0x428]         ; 0208EB48 282490e5
	mov      r1, #0                   ; 0208EB4C 0010a0e3
	sub      r2, r5, r2               ; 0208EB50 022045e0
	str      r2, [sp, #8]             ; 0208EB54 08208de5
	ldr      r2, [r0, #0x42c]         ; 0208EB58 2c2490e5
	ldr      r0, [pc, #0x50]          ; 0208EB5C 50009fe5
	sub      r2, r4, r2               ; 0208EB60 022044e0
	str      r2, [sp, #0xc]           ; 0208EB64 0c208de5
	strb     r1, [sp, #0x1d]          ; 0208EB68 1d10cde5
	ldrsh    r4, [r0, #0x54]          ; 0208EB6C f445d0e1
	mov      r3, #1                   ; 0208EB70 0130a0e3
	add      r2, sp, #4               ; 0208EB74 04208de2
	strh     r3, [sp, #0x18]          ; 0208EB78 b831cde1
	strb     r4, [sp, #0x1c]          ; 0208EB7C 1c40cde5
	str      r2, [sp]                 ; 0208EB80 00208de5
	ldrb     r2, [r0, #0x40]          ; 0208EB84 4020d0e5
	mov      r0, r7                   ; 0208EB88 0700a0e1
	mov      r3, r1                   ; 0208EB8C 0130a0e1
	bl       ObjCreate                ; 0208EB90 85d7ffeb
	ldr      r1, [pc, #8]             ; 0208EB94 08109fe5
	str      r0, [r1, r6, lsl #2]     ; 0208EB98 060181e7
	add      sp, sp, #0x28            ; 0208EB9C 28d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0208EBA0 f880bde8
	.word    0x022326B0          ; 0208EBA4
	.word    0x022326D0          ; 0208EBA8
	.word    0x022326D4          ; 0208EBAC
	.word    0x02232300          ; 0208EBB0
	.word    0x022312A8          ; 0208EBB4


Sub_0208EBB8::
; General logic (not yet identified)
; arm at 0x0208EBB8, 0x2C bytes
; calls: ObjDestroy
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0208EBB8 70402de9
	ldr      r5, [pc, #0x1c]          ; 0208EBBC 1c509fe5
	mov      r6, r0                   ; 0208EBC0 0060a0e1
	ldr      r0, [r5, r6, lsl #2]     ; 0208EBC4 060195e7
	mvn      r4, #0                   ; 0208EBC8 0040e0e3
	cmp      r0, r4                   ; 0208EBCC 040050e1
	popeq    {r4, r5, r6, pc}         ; 0208EBD0 7080bd08
	bl       ObjDestroy               ; 0208EBD4 72d8ffeb
	str      r4, [r5, r6, lsl #2]     ; 0208EBD8 064185e7
	pop      {r4, r5, r6, pc}         ; 0208EBDC 7080bde8
	.word    0x022326B0          ; 0208EBE0


MenuSub_0208EBE4::
; Leaf function (calls nothing)
; arm at 0x0208EBE4, 0x60 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0208EBE4 08402de9
	ldr      ip, [pc, #0x4c]          ; 0208EBE8 4cc09fe5
	mov      lr, #1                   ; 0208EBEC 01e0a0e3
	ldr      r3, [pc, #0x48]          ; 0208EBF0 48309fe5
	strh     lr, [ip, #0x18]          ; 0208EBF4 b8e1cce1
	ldr      ip, [r3, #0x414]         ; 0208EBF8 14c493e5
	cmp      ip, #0                   ; 0208EBFC 00005ce3
	ldrne    r0, [ip, r0, lsl #2]     ; 0208EC00 00019c17
	addne    r0, r0, r0, lsr #31      ; 0208EC04 a00f8010
	asrne    r0, r0, #1               ; 0208EC08 c000a011
	addne    r0, ip, r0, lsl #1       ; 0208EC0C 80008c10
	strne    r0, [r3, #0x41c]         ; 0208EC10 1c048315
	ldr      r3, [pc, #0x20]          ; 0208EC14 20309fe5
	mov      ip, #0                   ; 0208EC18 00c0a0e3
	ldr      r0, [pc, #0x1c]          ; 0208EC1C 1c009fe5
	strh     ip, [r3, #0x1a]          ; 0208EC20 bac1c3e1
	str      r1, [r0, #0x420]         ; 0208EC24 201480e5
	str      r2, [r0, #0x424]         ; 0208EC28 242480e5
	strb     ip, [r0, #0x436]         ; 0208EC2C 36c4c0e5
	sub      r0, ip, #1               ; 0208EC30 01004ce2
	strh     r0, [r3, #0x34]          ; 0208EC34 b403c3e1
	pop      {r3, pc}                 ; 0208EC38 0880bde8
	.word    0x02232700          ; 0208EC3C
	.word    0x02232300          ; 0208EC40


MenuSub_0208EC44::
; Leaf function (calls nothing)
; arm at 0x0208EC44, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0208EC44 10009fe5
	ldrsh    r0, [r0, #0x18]          ; 0208EC48 f801d0e1
	cmp      r0, #0                   ; 0208EC4C 000050e3
	movne    r0, #1                   ; 0208EC50 0100a013
	moveq    r0, #0                   ; 0208EC54 0000a003
	bx       lr                       ; 0208EC58 1eff2fe1
	.word    0x02232700          ; 0208EC5C


MenuSub_0208EC60::
; General logic (not yet identified)
; arm at 0x0208EC60, 0x48 bytes
; calls: Thunk_0208A154, MenuSub_0208DF4C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0208EC60 08402de9
	bl       Thunk_0208A154           ; 0208EC64 3aedffeb
	ldr      r2, [pc, #0x30]          ; 0208EC68 30209fe5
	mov      r3, #0x1f                ; 0208EC6C 1f30a0e3
	ldr      r1, [pc, #0x2c]          ; 0208EC70 2c109fe5
	str      r0, [r2, #0x414]         ; 0208EC74 140482e5
	mov      r0, #0                   ; 0208EC78 0000a0e3
	strh     r0, [r1, #0x18]          ; 0208EC7C b801c1e1
	strh     r0, [r1, #0x1a]          ; 0208EC80 ba01c1e1
	strh     r3, [r1, #0x30]          ; 0208EC84 b033c1e1
	strh     r3, [r1, #0x32]          ; 0208EC88 b233c1e1
	sub      r0, r3, #0x20            ; 0208EC8C 200043e2
	str      r0, [r2, #0x410]         ; 0208EC90 100482e5
	strh     r0, [r1, #0x34]          ; 0208EC94 b403c1e1
	bl       MenuSub_0208DF4C         ; 0208EC98 abfcffeb
	pop      {r3, pc}                 ; 0208EC9C 0880bde8
	.word    0x02232300          ; 0208ECA0
	.word    0x02232700          ; 0208ECA4


MenuSub_0208ECA8::
; General logic (not yet identified)
; arm at 0x0208ECA8, 0x54 bytes
; calls: Sub_0208D648, MenuSub_0208DFCC, AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208ECA8 38402de9
	ldr      r4, [pc, #0x40]          ; 0208ECAC 40409fe5
	mvn      r5, #0                   ; 0208ECB0 0050e0e3
	ldr      r0, [r4, #0x410]         ; 0208ECB4 100494e5
	cmp      r0, r5                   ; 0208ECB8 050050e1
	beq      .loc_0208ECC8            ; 0208ECBC 0100000a
	bl       Sub_0208D648             ; 0208ECC0 60faffeb
	str      r5, [r4, #0x410]         ; 0208ECC4 105484e5
.loc_0208ECC8:
	bl       MenuSub_0208DFCC         ; 0208ECC8 bffcffeb
	ldr      r0, [pc, #0x20]          ; 0208ECCC 20009fe5
	ldr      r4, [r0, #0x414]         ; 0208ECD0 144490e5
	cmp      r4, #0                   ; 0208ECD4 000054e3
	beq      .loc_0208ECE0            ; 0208ECD8 0000000a
	bl       AllocCountDec            ; 0208ECDC 13adffeb
.loc_0208ECE0:
	ldr      r0, [pc, #0x10]          ; 0208ECE0 10009fe5
	mov      r1, r4                   ; 0208ECE4 0410a0e1
	ldr      r0, [r0]                 ; 0208ECE8 000090e5
	bl       HeapFree                 ; 0208ECEC 8266feeb
	pop      {r3, r4, r5, pc}         ; 0208ECF0 3880bde8
	.word    0x02232300          ; 0208ECF4
	.word    0x02173614          ; 0208ECF8


Thunk_0208ECFC::
; Thunk/veneer: forwards control to another routine
; arm at 0x0208ECFC, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0208ECFC 04009fe5
	ldrsh    r0, [r0, #0x30]          ; 0208ED00 f003d0e1
	bx       lr                       ; 0208ED04 1eff2fe1
	.word    0x02232700          ; 0208ED08


Thunk_0208ED0C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0208ED0C, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0208ED0C 04009fe5
	ldrb     r0, [r0, #0x436]         ; 0208ED10 3604d0e5
	bx       lr                       ; 0208ED14 1eff2fe1
	.word    0x02232300          ; 0208ED18


MenuSub_0208ED1C::
; Leaf function (calls nothing)
; arm at 0x0208ED1C, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 0208ED1C 0c109fe5
	mvn      r2, #0                   ; 0208ED20 0020e0e3
	ldrsh    r0, [r1, #0x34]          ; 0208ED24 f403d1e1
	strh     r2, [r1, #0x34]          ; 0208ED28 b423c1e1
	bx       lr                       ; 0208ED2C 1eff2fe1
	.word    0x02232700          ; 0208ED30


BtleffScriptRun::
; BTLEFF.BIN script interpreter: 8-byte commands (s16 op,a,b,c) at
; [0x02232300+0x41C]; see tools/btleff.py and docs/battle_animation.md.
; arm at 0x0208ED34, 0x400 bytes
; calls: GfxDrawClipped, Sub_0208D648, BtleffSub_0208DF28, BtleffSlotStart, FloatFromS32, FloatMul, FloatGt, FloatAdd ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0208ED34 f04f2de9
	sub      sp, sp, #0x1c            ; 0208ED38 1cd04de2
	; ptr 0x02121D64
	ldr      r0, [pc, #0x3d8]         ; 0208ED3C d8039fe5
	ldr      r5, [pc, #0x3d8]         ; 0208ED40 d8539fe5
	add      r4, sp, #0xc             ; 0208ED44 0c408de2
	ldm      r0, {r0, r1, r2, r3}     ; 0208ED48 0f0090e8
	stm      r4, {r0, r1, r2, r3}     ; 0208ED4C 0f0084e8
	ldrsh    r0, [r5, #0x18]          ; 0208ED50 f801d5e1
	mov      sl, #0                   ; 0208ED54 00a0a0e3
	cmp      r0, #1                   ; 0208ED58 010050e3
	bne      .loc_0208F054            ; 0208ED5C bc00001a
	ldr      r4, [pc, #0x3bc]         ; 0208ED60 bc439fe5
	mvn      r6, #0                   ; 0208ED64 0060e0e3
.loc_0208ED68:
	ldr      r0, [r4, #0x41c]         ; 0208ED68 1c0494e5
	ldrsh    fp, [r0]                 ; 0208ED6C f0b0d0e1
	ldrsh    r7, [r0, #2]             ; 0208ED70 f270d0e1
	ldrsh    r8, [r0, #4]             ; 0208ED74 f480d0e1
	ldrsh    sb, [r0, #6]             ; 0208ED78 f690d0e1
	cmp      fp, #0                   ; 0208ED7C 00005be3
	bge      .loc_0208EE00            ; 0208ED80 1e0000aa
	strh     sl, [r5, #0x18]          ; 0208ED84 b8a1c5e1
	strh     sl, [r5, #0x1a]          ; 0208ED88 baa1c5e1
	mov      r0, #0x40                ; 0208ED8C 4000a0e3
	str      r0, [sp]                 ; 0208ED90 00008de5
	mov      r0, #0x20                ; 0208ED94 2000a0e3
	stmib    sp, {r0, sl}             ; 0208ED98 01048de9
	ldr      r0, [pc, #0x384]         ; 0208ED9C 84039fe5
	ldr      r1, [pc, #0x380]         ; 0208EDA0 80139fe5
	ldr      r0, [r0, #0x44]          ; 0208EDA4 440090e5
	ldr      r1, [r1, #0x48]          ; 0208EDA8 481091e5
	mov      r2, sl                   ; 0208EDAC 0a20a0e1
	mov      r3, sl                   ; 0208EDB0 0a30a0e1
	bl       GfxDrawClipped           ; 0208EDB4 ceb9ffeb
	mov      r0, #0x40                ; 0208EDB8 4000a0e3
	str      r0, [sp]                 ; 0208EDBC 00008de5
	mov      r0, #0x20                ; 0208EDC0 2000a0e3
	stmib    sp, {r0, sl}             ; 0208EDC4 01048de9
	ldr      r0, [pc, #0x358]         ; 0208EDC8 58039fe5
	ldr      r1, [pc, #0x354]         ; 0208EDCC 54139fe5
	ldr      r0, [r0, #0x44]          ; 0208EDD0 440090e5
	ldr      r1, [r1, #0x4c]          ; 0208EDD4 4c1091e5
	mov      r2, sl                   ; 0208EDD8 0a20a0e1
	mov      r3, sl                   ; 0208EDDC 0a30a0e1
	bl       GfxDrawClipped           ; 0208EDE0 c3b9ffeb
	strb     sl, [r4, #0x436]         ; 0208EDE4 36a4c4e5
	strh     r6, [r5, #0x34]          ; 0208EDE8 b463c5e1
	ldr      r0, [r4, #0x410]         ; 0208EDEC 100494e5
	cmp      r0, r6                   ; 0208EDF0 060050e1
	beq      .loc_0208EE00            ; 0208EDF4 0100000a
	bl       Sub_0208D648             ; 0208EDF8 12faffeb
	str      r6, [r4, #0x410]         ; 0208EDFC 106484e5
.loc_0208EE00:
	cmp      fp, #0xb                 ; 0208EE00 0b005be3
	addls    pc, pc, fp, lsl #2       ; 0208EE04 0bf18f90
	b        .loc_0208F044            ; 0208EE08 8d0000ea
.loc_0208EE0C:
	b        .loc_0208EE3C            ; 0208EE0C 0a0000ea
.loc_0208EE10:
	b        .loc_0208EE48            ; 0208EE10 0c0000ea
.loc_0208EE14:
	b        .loc_0208F044            ; 0208EE14 8a0000ea
.loc_0208EE18:
	b        .loc_0208F044            ; 0208EE18 890000ea
.loc_0208EE1C:
	b        .loc_0208EE50            ; 0208EE1C 0b0000ea
.loc_0208EE20:
	b        .loc_0208EE7C            ; 0208EE20 150000ea
.loc_0208EE24:
	b        .loc_0208EED0            ; 0208EE24 290000ea
.loc_0208EE28:
	b        .loc_0208EED8            ; 0208EE28 2a0000ea
.loc_0208EE2C:
	b        .loc_0208EEE0            ; 0208EE2C 2b0000ea
.loc_0208EE30:
	b        .loc_0208EF44            ; 0208EE30 430000ea
.loc_0208EE34:
	b        .loc_0208EF78            ; 0208EE34 4f0000ea
.loc_0208EE38:
	b        .loc_0208F024            ; 0208EE38 790000ea
.loc_0208EE3C:
	add      r0, r7, #0x1f            ; 0208EE3C 1f0087e2
	strh     r0, [r5, #0x32]          ; 0208EE40 b203c5e1
	b        .loc_0208F038            ; 0208EE44 7b0000ea
.loc_0208EE48:
	mov      r0, #3                   ; 0208EE48 0300a0e3
	b        .loc_0208EF70            ; 0208EE4C 470000ea
.loc_0208EE50:
	sub      r0, r7, #0x3e8           ; 0208EE50 fa0f47e2
	add      r0, r0, #0x23            ; 0208EE54 230080e2
	add      r0, r0, #0x900           ; 0208EE58 090c80e2
	ldrh     r1, [r5, #0x1a]          ; 0208EE5C ba11d5e1
	ldr      r3, [r4, #0x420]         ; 0208EE60 203494e5
	ldr      r2, [r4, #0x424]         ; 0208EE64 242494e5
	add      r7, r8, r3               ; 0208EE68 037088e0
	add      r3, sb, r2               ; 0208EE6C 023089e0
	add      r2, r7, #2               ; 0208EE70 022087e2
	bl       BtleffSub_0208DF28       ; 0208EE74 2bfcffeb
	b        .loc_0208EF34            ; 0208EE78 2d0000ea
.loc_0208EE7C:
	ldrb     r0, [r4, #0x436]         ; 0208EE7C 3604d4e5
	tst      r0, #1                   ; 0208EE80 010010e3
	mov      r0, r7                   ; 0208EE84 0700a0e1
	beq      .loc_0208EEA0            ; 0208EE88 0400000a
	str      sl, [sp]                 ; 0208EE8C 00a08de5
	mov      r2, r8                   ; 0208EE90 0820a0e1
	mov      r3, sb                   ; 0208EE94 0930a0e1
	ldrh     r1, [r5, #0x1a]          ; 0208EE98 ba11d5e1
	b        .loc_0208EEC8            ; 0208EE9C 090000ea
.loc_0208EEA0:
	str      sl, [sp]                 ; 0208EEA0 00a08de5
	ldr      r7, [r4, #0x420]         ; 0208EEA4 207494e5
	ldr      r3, [r4, #0x424]         ; 0208EEA8 243494e5
	asr      r2, r7, #2               ; 0208EEAC 4721a0e1
	add      r2, r7, r2, lsr #29      ; 0208EEB0 a22e87e0
	asr      r7, r3, #2               ; 0208EEB4 4371a0e1
	add      r3, r3, r7, lsr #29      ; 0208EEB8 a73e83e0
	ldrh     r1, [r5, #0x1a]          ; 0208EEBC ba11d5e1
	add      r2, r8, r2, asr #3       ; 0208EEC0 c22188e0
	add      r3, sb, r3, asr #3       ; 0208EEC4 c33189e0
.loc_0208EEC8:
	bl       BtleffSlotStart          ; 0208EEC8 9dfbffeb
	b        .loc_0208EF34            ; 0208EECC 180000ea
.loc_0208EED0:
	strh     r7, [r5, #0x34]          ; 0208EED0 b473c5e1
	b        .loc_0208F038            ; 0208EED4 570000ea
.loc_0208EED8:
	mov      r0, #2                   ; 0208EED8 0200a0e3
	b        .loc_0208EF70            ; 0208EEDC 230000ea
.loc_0208EEE0:
	ldrb     r0, [r4, #0x436]         ; 0208EEE0 3604d4e5
	mov      r1, #1                   ; 0208EEE4 0110a0e3
	tst      r0, #2                   ; 0208EEE8 020010e3
	mov      r0, r7                   ; 0208EEEC 0700a0e1
	beq      .loc_0208EF08            ; 0208EEF0 0400000a
	str      r1, [sp]                 ; 0208EEF4 00108de5
	mov      r2, r8                   ; 0208EEF8 0820a0e1
	mov      r3, sb                   ; 0208EEFC 0930a0e1
	ldrh     r1, [r5, #0x1a]          ; 0208EF00 ba11d5e1
	b        .loc_0208EF30            ; 0208EF04 090000ea
.loc_0208EF08:
	str      r1, [sp]                 ; 0208EF08 00108de5
	ldr      r7, [r4, #0x420]         ; 0208EF0C 207494e5
	ldr      r3, [r4, #0x424]         ; 0208EF10 243494e5
	asr      r2, r7, #2               ; 0208EF14 4721a0e1
	add      r2, r7, r2, lsr #29      ; 0208EF18 a22e87e0
	asr      r7, r3, #2               ; 0208EF1C 4371a0e1
	add      r3, r3, r7, lsr #29      ; 0208EF20 a73e83e0
	ldrh     r1, [r5, #0x1a]          ; 0208EF24 ba11d5e1
	add      r2, r8, r2, asr #3       ; 0208EF28 c22188e0
	add      r3, sb, r3, asr #3       ; 0208EF2C c33189e0
.loc_0208EF30:
	bl       BtleffSlotStart          ; 0208EF30 83fbffeb
.loc_0208EF34:
	ldrsh    r0, [r5, #0x1a]          ; 0208EF34 fa01d5e1
	add      r0, r0, #1               ; 0208EF38 010080e2
	strh     r0, [r5, #0x1a]          ; 0208EF3C ba01c5e1
	b        .loc_0208F038            ; 0208EF40 3c0000ea
.loc_0208EF44:
	ldrb     r0, [r4, #0x436]         ; 0208EF44 3604d4e5
	cmp      r7, #0                   ; 0208EF48 000057e3
	orrne    r0, r0, #1               ; 0208EF4C 01008013
	andeq    r0, r0, #0xfe            ; 0208EF50 fe000002
	strb     r0, [r4, #0x436]         ; 0208EF54 3604c4e5
	and      r0, r0, #0xff            ; 0208EF58 ff0000e2
	cmp      r8, #0                   ; 0208EF5C 000058e3
	orrne    r0, r0, #2               ; 0208EF60 02008013
	andeq    r0, r0, #0xfd            ; 0208EF64 fd000002
	strb     r0, [r4, #0x436]         ; 0208EF68 3604c4e5
	mov      r0, #4                   ; 0208EF6C 0400a0e3
.loc_0208EF70:
	strh     r0, [r5, #0x18]          ; 0208EF70 b801c5e1
	b        .loc_0208F044            ; 0208EF74 320000ea
.loc_0208EF78:
	ldr      r0, [r4, #0x410]         ; 0208EF78 100494e5
	cmp      r0, r6                   ; 0208EF7C 060050e1
	bne      .loc_0208F020            ; 0208EF80 2600001a
	mov      r0, sb                   ; 0208EF84 0900a0e1
	bl       FloatFromS32             ; 0208EF88 4853feeb
	mov      r1, r0                   ; 0208EF8C 0010a0e1
	ldr      r0, [pc, #0x194]         ; 0208EF90 94019fe5
	bl       FloatMul                 ; 0208EF94 cf55feeb
	mov      r1, sl                   ; 0208EF98 0a10a0e1
	bl       FloatGt                  ; 0208EF9C c052feeb
	mov      r0, sb                   ; 0208EFA0 0900a0e1
	bls      .loc_0208EFD4            ; 0208EFA4 0a00009a
	bl       FloatFromS32             ; 0208EFA8 4053feeb
	mov      r1, r0                   ; 0208EFAC 0010a0e1
	ldr      r0, [pc, #0x174]         ; 0208EFB0 74019fe5
	bl       FloatMul                 ; 0208EFB4 c755feeb
	mov      r1, r0                   ; 0208EFB8 0010a0e1
	ldr      r0, [pc, #0x16c]         ; 0208EFBC 6c019fe5
	bl       FloatMul                 ; 0208EFC0 c455feeb
	mov      r1, r0                   ; 0208EFC4 0010a0e1
	mov      r0, #0x3f000000          ; 0208EFC8 3f04a0e3
	bl       FloatAdd                 ; 0208EFCC 3956feeb
	b        .loc_0208EFF8            ; 0208EFD0 080000ea
.loc_0208EFD4:
	bl       FloatFromS32             ; 0208EFD4 3553feeb
	mov      r1, r0                   ; 0208EFD8 0010a0e1
	ldr      r0, [pc, #0x148]         ; 0208EFDC 48019fe5
	bl       FloatMul                 ; 0208EFE0 bc55feeb
	mov      r1, r0                   ; 0208EFE4 0010a0e1
	ldr      r0, [pc, #0x140]         ; 0208EFE8 40019fe5
	bl       FloatMul                 ; 0208EFEC b955feeb
	mov      r1, #0x3f000000          ; 0208EFF0 3f14a0e3
	bl       FloatSub                 ; 0208EFF4 bb56feeb
.loc_0208EFF8:
	bl       FloatToS32               ; 0208EFF8 d654feeb
	str      sl, [sp]                 ; 0208EFFC 00a08de5
	mov      r2, r0                   ; 0208F000 0020a0e1
	str      sl, [sp, #4]             ; 0208F004 04a08de5
	add      r1, sp, #0xc             ; 0208F008 0c108de2
	ldr      r3, [r1, r7, lsl #2]     ; 0208F00C 073191e7
	mov      r0, r8                   ; 0208F010 0800a0e1
	mov      r1, #0x78                ; 0208F014 7810a0e3
	bl       Sub_0208D0F8             ; 0208F018 36f8ffeb
	str      r0, [r4, #0x410]         ; 0208F01C 100484e5
.loc_0208F020:
	b        .loc_0208F038            ; 0208F020 040000ea
.loc_0208F024:
	ldr      r0, [r4, #0x410]         ; 0208F024 100494e5
	cmp      r0, r6                   ; 0208F028 060050e1
	beq      .loc_0208F038            ; 0208F02C 0100000a
	bl       Sub_0208D648             ; 0208F030 84f9ffeb
	str      r6, [r4, #0x410]         ; 0208F034 106484e5
.loc_0208F038:
	ldr      r0, [r4, #0x41c]         ; 0208F038 1c0494e5
	add      r0, r0, #8               ; 0208F03C 080080e2
	str      r0, [r4, #0x41c]         ; 0208F040 1c0484e5
.loc_0208F044:
	ldrsh    r0, [r5, #0x18]          ; 0208F044 f801d5e1
	cmp      r0, #1                   ; 0208F048 010050e3
	beq      .loc_0208ED68            ; 0208F04C 45ffff0a
	b        .loc_0208F110            ; 0208F050 2e0000ea
.loc_0208F054:
	cmp      r0, #2                   ; 0208F054 020050e3
	bne      .loc_0208F088            ; 0208F058 0a00001a
	bl       BtleffSlotsBusy          ; 0208F05C 9afbffeb
	cmp      r0, #0                   ; 0208F060 000050e3
	bne      .loc_0208F110            ; 0208F064 2900001a
	ldr      r1, [pc, #0xb4]          ; 0208F068 b4109fe5
	mov      r0, #1                   ; 0208F06C 0100a0e3
	strh     r0, [r5, #0x18]          ; 0208F070 b801c5e1
	ldr      r0, [r1, #0x41c]         ; 0208F074 1c0491e5
	add      r0, r0, #8               ; 0208F078 080080e2
	str      r0, [r1, #0x41c]         ; 0208F07C 1c0481e5
	strh     sl, [r5, #0x1a]          ; 0208F080 baa1c5e1
	b        .loc_0208F110            ; 0208F084 210000ea
.loc_0208F088:
	cmp      r0, #3                   ; 0208F088 030050e3
	bne      .loc_0208F0F0            ; 0208F08C 1700001a
	ldrsh    r1, [r5, #0x30]          ; 0208F090 f013d5e1
	ldrsh    r0, [r5, #0x32]          ; 0208F094 f203d5e1
	cmp      r1, r0                   ; 0208F098 000051e1
	addlt    r0, r1, #1               ; 0208F09C 010081b2
	strhlt   r0, [r5, #0x30]          ; 0208F0A0 b003c5b1
	ldr      r0, [pc, #0x74]          ; 0208F0A4 74009fe5
	ldrsh    r2, [r0, #0x30]          ; 0208F0A8 f023d0e1
	ldrsh    r1, [r0, #0x32]          ; 0208F0AC f213d0e1
	cmp      r2, r1                   ; 0208F0B0 010052e1
	subgt    r1, r2, #1               ; 0208F0B4 011042c2
	ldr      r2, [pc, #0x60]          ; 0208F0B8 60209fe5
	strhgt   r1, [r0, #0x30]          ; 0208F0BC b013c0c1
	ldrsh    r1, [r2, #0x30]          ; 0208F0C0 f013d2e1
	ldrsh    r0, [r2, #0x32]          ; 0208F0C4 f203d2e1
	cmp      r1, r0                   ; 0208F0C8 000051e1
	bne      .loc_0208F110            ; 0208F0CC 0f00001a
	ldr      r1, [pc, #0x4c]          ; 0208F0D0 4c109fe5
	mov      r0, #1                   ; 0208F0D4 0100a0e3
	strh     r0, [r2, #0x18]          ; 0208F0D8 b801c2e1
	ldr      r0, [r1, #0x41c]         ; 0208F0DC 1c0491e5
	add      r0, r0, #8               ; 0208F0E0 080080e2
	str      r0, [r1, #0x41c]         ; 0208F0E4 1c0481e5
	strh     sl, [r2, #0x1a]          ; 0208F0E8 baa1c2e1
	b        .loc_0208F110            ; 0208F0EC 070000ea
.loc_0208F0F0:
	cmp      r0, #4                   ; 0208F0F0 040050e3
	bne      .loc_0208F110            ; 0208F0F4 0500001a
	ldr      r0, [pc, #0x24]          ; 0208F0F8 24009fe5
	ldr      r1, [r0, #0x41c]         ; 0208F0FC 1c1490e5
	add      r1, r1, #8               ; 0208F100 081081e2
	str      r1, [r0, #0x41c]         ; 0208F104 1c1480e5
	mov      r0, #1                   ; 0208F108 0100a0e3
	strh     r0, [r5, #0x18]          ; 0208F10C b801c5e1
.loc_0208F110:
	bl       BtleffSlotsTick          ; 0208F110 bafbffeb
	add      sp, sp, #0x1c            ; 0208F114 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0208F118 f08fbde8
	.word    0x02121D64          ; 0208F11C
	.word    0x02232700          ; 0208F120
	.word    0x02232300          ; 0208F124
	.word    0x022312A8          ; 0208F128
	.word    0x3DCCCCCD          ; 0208F12C
	.word    0x45800000          ; 0208F130


Sub_0208F134::
; General logic (not yet identified)
; arm at 0x0208F134, 0x40 bytes
; calls: TaskCreate, Sub_0208F5CC
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 0208F134 10402de9
	mov      r2, r0                   ; 0208F138 0020a0e1
	mov      r4, r1                   ; 0208F13C 0140a0e1
	; func pointer
	ldr      r0, [pc, #0x20]          ; 0208F140 20009fe5
	mov      r1, r2                   ; 0208F144 0210a0e1
	bl       TaskCreate               ; 0208F148 b7a7ffeb
	; func pointer
	ldr      r2, [pc, #0x18]          ; 0208F14C 18209fe5
	ldr      r1, [pc, #0x18]          ; 0208F150 18109fe5
	str      r2, [r0, #0x10]          ; 0208F154 102080e5
	str      r0, [r1]                 ; 0208F158 000081e5
	str      r4, [r0, #0x24]          ; 0208F15C 244080e5
	bl       Sub_0208F5CC             ; 0208F160 190100eb
	pop      {r4, pc}                 ; 0208F164 1080bde8
	; func pointer -> Sub_020901C4
	.word    0x020901C4          ; 0208F168
	; func pointer -> Sub_0208F6B4
	.word    0x0208F6B4          ; 0208F16C
	.word    0x02232738          ; 0208F170


Sub_0208F174::
; Leaf function (calls nothing)
; arm at 0x0208F174, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x10]          ; 0208F174 10109fe5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 0208F178 10c09fe5
	ldr      r1, [r1]                 ; 0208F17C 001091e5
	mov      r2, #0x20                ; 0208F180 2020a0e3
	ldr      r1, [r1, #0x1c]          ; 0208F184 1c1091e5
	bx       ip                       ; 0208F188 1cff2fe1
	.word    0x02232738          ; 0208F18C
	; func pointer -> MiCpuCopy8
	.word    0x02008100          ; 0208F190


Sub_0208F194::
; General logic (not yet identified)
; arm at 0x0208F194, 0x164 bytes
; calls: CanvasClear, GfxResourceFree, Sub_020CA888, GfxDrawClipped, MiCpuCopy8
; called from 10 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0208F194 f0402de9
	sub      sp, sp, #0xc             ; 0208F198 0cd04de2
	cmp      r0, #0                   ; 0208F19C 000050e3
	bne      .loc_0208F2B4            ; 0208F1A0 4300001a
	ldr      r4, [pc, #0x148]         ; 0208F1A4 48419fe5
	ldr      r1, [r4]                 ; 0208F1A8 001094e5
	ldrsb    r0, [r1, #0x22]          ; 0208F1AC d202d1e1
	cmp      r0, #0                   ; 0208F1B0 000050e3
	beq      .loc_0208F210            ; 0208F1B4 1500000a
	ldr      r0, [r1, #0x1c]          ; 0208F1B8 1c0091e5
	add      r0, r0, #0x3e8           ; 0208F1BC fa0f80e2
	add      r0, r0, #0x800           ; 0208F1C0 020b80e2
	bl       CanvasClear              ; 0208F1C4 41e8ffeb
	ldr      r0, [r4]                 ; 0208F1C8 000094e5
	ldr      r0, [r0, #0x1c]          ; 0208F1CC 1c0090e5
	add      r0, r0, #0x3e8           ; 0208F1D0 fa0f80e2
	add      r0, r0, #0x800           ; 0208F1D4 020b80e2
	bl       GfxResourceFree          ; 0208F1D8 0ee8ffeb
	ldr      r0, [r4]                 ; 0208F1DC 000094e5
	ldr      r0, [r0, #0x1c]          ; 0208F1E0 1c0090e5
	add      r0, r0, #0x38            ; 0208F1E4 380080e2
	add      r0, r0, #0xc00           ; 0208F1E8 030b80e2
	bl       CanvasClear              ; 0208F1EC 37e8ffeb
	ldr      r0, [r4]                 ; 0208F1F0 000094e5
	ldr      r0, [r0, #0x1c]          ; 0208F1F4 1c0090e5
	add      r0, r0, #0x38            ; 0208F1F8 380080e2
	add      r0, r0, #0xc00           ; 0208F1FC 030b80e2
	bl       GfxResourceFree          ; 0208F200 04e8ffeb
	ldr      r0, [r4]                 ; 0208F204 000094e5
	mov      r1, #0                   ; 0208F208 0010a0e3
	strb     r1, [r0, #0x22]          ; 0208F20C 2210c0e5
.loc_0208F210:
	ldr      r7, [pc, #0xdc]          ; 0208F210 dc709fe5
	mov      r6, #0                   ; 0208F214 0060a0e3
	ldr      r0, [r7]                 ; 0208F218 000097e5
	mov      r5, #0x20                ; 0208F21C 2050a0e3
	ldr      r1, [r0, #0x1c]          ; 0208F220 1c1090e5
	mov      r0, r6                   ; 0208F224 0600a0e1
	add      r2, r1, #0x364           ; 0208F228 d92f81e2
	mov      r1, r5                   ; 0208F22C 0510a0e1
	add      r2, r2, #0x800           ; 0208F230 022b82e2
	bl       Sub_020CA888             ; 0208F234 93ed00eb
	ldr      r0, [r7]                 ; 0208F238 000097e5
	mov      r4, #0x18                ; 0208F23C 1840a0e3
	ldr      r1, [r0, #0x1c]          ; 0208F240 1c1090e5
	mov      r2, r6                   ; 0208F244 0620a0e1
	str      r5, [sp]                 ; 0208F248 00508de5
	stmib    sp, {r4, r6}             ; 0208F24C 50008de9
	ldrsh    r3, [r1, #0x12]          ; 0208F250 f231d1e1
	ldm      r1, {r0, r1}             ; 0208F254 030091e8
	bl       GfxDrawClipped           ; 0208F258 a5b8ffeb
	ldr      r0, [r7]                 ; 0208F25C 000097e5
	ldr      r2, [r0, #0x1c]          ; 0208F260 1c2090e5
	ldmib    r2, {r0, r1}             ; 0208F264 030092e9
	cmp      r1, r0                   ; 0208F268 000051e1
	beq      .loc_0208F28C            ; 0208F26C 0600000a
	str      r5, [sp]                 ; 0208F270 00508de5
	stmib    sp, {r4, r6}             ; 0208F274 50008de9
	ldrsh    r3, [r2, #0x12]          ; 0208F278 f231d2e1
	ldr      r0, [r2]                 ; 0208F27C 000092e5
	ldr      r1, [r2, #8]             ; 0208F280 081092e5
	mov      r2, r6                   ; 0208F284 0620a0e1
	bl       GfxDrawClipped           ; 0208F288 99b8ffeb
.loc_0208F28C:
	ldr      r1, [pc, #0x60]          ; 0208F28C 60109fe5
	mov      r2, #0                   ; 0208F290 0020a0e3
	ldr      r0, [r1]                 ; 0208F294 000091e5
	add      sp, sp, #0xc             ; 0208F298 0cd08de2
	ldr      r0, [r0, #0x1c]          ; 0208F29C 1c0090e5
	add      r0, r0, #0xc00           ; 0208F2A0 030b80e2
	strh     r2, [r0, #0x88]          ; 0208F2A4 b828c0e1
	ldr      r0, [r1]                 ; 0208F2A8 000091e5
	strh     r2, [r0, #0x20]          ; 0208F2AC b022c0e1
	pop      {r4, r5, r6, r7, pc}     ; 0208F2B0 f080bde8
.loc_0208F2B4:
	ldr      r4, [pc, #0x38]          ; 0208F2B4 38409fe5
	mov      r3, #0x64                ; 0208F2B8 6430a0e3
	ldr      r1, [r4]                 ; 0208F2BC 001094e5
	mov      r2, #0x78                ; 0208F2C0 7820a0e3
	strh     r3, [r1, #0x20]          ; 0208F2C4 b032c1e1
	ldr      r1, [r4]                 ; 0208F2C8 001094e5
	ldr      r1, [r1, #0x1c]          ; 0208F2CC 1c1091e5
	add      r1, r1, #0x20            ; 0208F2D0 201081e2
	bl       MiCpuCopy8               ; 0208F2D4 89e3fdeb
	ldr      r0, [r4]                 ; 0208F2D8 000094e5
	mov      r1, #1                   ; 0208F2DC 0110a0e3
	ldr      r0, [r0, #0x1c]          ; 0208F2E0 1c0090e5
	add      r0, r0, #0xc00           ; 0208F2E4 030b80e2
	strh     r1, [r0, #0x88]          ; 0208F2E8 b818c0e1
	add      sp, sp, #0xc             ; 0208F2EC 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0208F2F0 f080bde8
	.word    0x02232738          ; 0208F2F4


Sub_0208F2F8::
; General logic (not yet identified)
; arm at 0x0208F2F8, 0x34 bytes
; calls: TaskDelete
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 0208F2F8 08402de9
	ldr      r1, [pc, #0x24]          ; 0208F2FC 24109fe5
	ldr      r0, [r1]                 ; 0208F300 000091e5
	cmp      r0, #0                   ; 0208F304 000050e3
	popeq    {r3, pc}                 ; 0208F308 0880bd08
	ldr      r0, [r0, #0x1c]          ; 0208F30C 1c0090e5
	mov      r2, #0                   ; 0208F310 0020a0e3
	add      r0, r0, #0xc00           ; 0208F314 030b80e2
	strh     r2, [r0, #0x88]          ; 0208F318 b828c0e1
	ldr      r0, [r1]                 ; 0208F31C 000091e5
	bl       TaskDelete               ; 0208F320 7ca7ffeb
	pop      {r3, pc}                 ; 0208F324 0880bde8
	.word    0x02232738          ; 0208F328


Sub_0208F32C::
; General logic (not yet identified)
; arm at 0x0208F32C, 0x30 bytes
; calls: MiCpuCopy8
; called from 9 known site(s)
	.arm
	push     {r4, lr}                 ; 0208F32C 10402de9
	ldr      r4, [pc, #0x20]          ; 0208F330 20409fe5
	mov      r2, #0x78                ; 0208F334 7820a0e3
	ldr      r1, [r4]                 ; 0208F338 001094e5
	ldr      r1, [r1, #0x1c]          ; 0208F33C 1c1091e5
	add      r1, r1, #0x20            ; 0208F340 201081e2
	bl       MiCpuCopy8               ; 0208F344 6de3fdeb
	ldr      r0, [r4]                 ; 0208F348 000094e5
	mov      r1, #1                   ; 0208F34C 0110a0e3
	strb     r1, [r0, #0x23]          ; 0208F350 2310c0e5
	pop      {r4, pc}                 ; 0208F354 1080bde8
	.word    0x02232738          ; 0208F358


Sub_0208F35C::
; General logic (not yet identified)
; arm at 0x0208F35C, 0xEC bytes
; calls: MiCpuFill8
; called from 9 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0208F35C 70402de9
	ldr      r5, [pc, #0xdc]          ; 0208F360 dc509fe5
	mov      r4, #0                   ; 0208F364 0040a0e3
	ldr      r0, [r5]                 ; 0208F368 000095e5
	mov      r1, r4                   ; 0208F36C 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 0208F370 1c0090e5
	mov      r2, #0x30                ; 0208F374 3020a0e3
	add      r0, r0, #0x98            ; 0208F378 980080e2
	bl       MiCpuFill8               ; 0208F37C 01e3fdeb
	ldr      r0, [r5]                 ; 0208F380 000095e5
	mov      r1, r4                   ; 0208F384 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 0208F388 1c0090e5
	mov      r2, #0x700               ; 0208F38C 072ca0e3
	add      r0, r0, #0xc8            ; 0208F390 c80080e2
	bl       MiCpuFill8               ; 0208F394 fbe2fdeb
	ldr      r0, [r5]                 ; 0208F398 000095e5
	mov      r1, r4                   ; 0208F39C 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 0208F3A0 1c0090e5
	mov      r2, #0x240               ; 0208F3A4 092da0e3
	add      r0, r0, #0x3c8           ; 0208F3A8 f20f80e2
	add      r0, r0, #0x400           ; 0208F3AC 010b80e2
	bl       MiCpuFill8               ; 0208F3B0 f4e2fdeb
	ldr      r0, [r5]                 ; 0208F3B4 000095e5
	mov      r6, #0x40                ; 0208F3B8 4060a0e3
	ldr      r0, [r0, #0x1c]          ; 0208F3BC 1c0090e5
	mov      r1, r4                   ; 0208F3C0 0410a0e1
	add      r0, r0, #0x208           ; 0208F3C4 820f80e2
	add      r0, r0, #0x800           ; 0208F3C8 020b80e2
	mov      r2, r6                   ; 0208F3CC 0620a0e1
	bl       MiCpuFill8               ; 0208F3D0 ece2fdeb
	mov      r2, r6                   ; 0208F3D4 0620a0e1
	ldr      r0, [r5]                 ; 0208F3D8 000095e5
	mov      r1, r4                   ; 0208F3DC 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 0208F3E0 1c0090e5
	add      r0, r0, #0x248           ; 0208F3E4 920f80e2
	add      r0, r0, #0x800           ; 0208F3E8 020b80e2
	bl       MiCpuFill8               ; 0208F3EC e5e2fdeb
	ldr      r0, [r5]                 ; 0208F3F0 000095e5
	mov      r1, r4                   ; 0208F3F4 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 0208F3F8 1c0090e5
	mov      r6, #8                   ; 0208F3FC 0860a0e3
	add      r0, r0, #0x2a8           ; 0208F400 aa0f80e2
	add      r0, r0, #0x800           ; 0208F404 020b80e2
	mov      r2, r6                   ; 0208F408 0620a0e1
	bl       MiCpuFill8               ; 0208F40C dde2fdeb
	mov      r2, r6                   ; 0208F410 0620a0e1
	ldr      r0, [r5]                 ; 0208F414 000095e5
	mov      r1, r4                   ; 0208F418 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 0208F41C 1c0090e5
	add      r0, r0, #0xab0           ; 0208F420 ab0e80e2
	bl       MiCpuFill8               ; 0208F424 d7e2fdeb
	ldr      r0, [r5]                 ; 0208F428 000095e5
	ldr      r0, [r0, #0x1c]          ; 0208F42C 1c0090e5
	str      r4, [r0, #0xabc]         ; 0208F430 bc4a80e5
	ldr      r0, [r5]                 ; 0208F434 000095e5
	ldr      r0, [r0, #0x1c]          ; 0208F438 1c0090e5
	str      r4, [r0, #0xac0]         ; 0208F43C c04a80e5
	pop      {r4, r5, r6, pc}         ; 0208F440 7080bde8
	.word    0x02232738          ; 0208F444


Sub_0208F448::
; Uses multiply instructions
; arm at 0x0208F448, 0x9C bytes
; calls: Strcpy
; called from 9 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0208F448 f8402de9
	ldr      r7, [pc, #0x8c]          ; 0208F44C 8c709fe5
	mov      r6, r0                   ; 0208F450 0060a0e1
	ldr      r0, [r7]                 ; 0208F454 000097e5
	mov      r4, r2                   ; 0208F458 0240a0e1
	ldr      r0, [r0, #0x1c]          ; 0208F45C 1c0090e5
	mov      r5, r1                   ; 0208F460 0150a0e1
	ldr      r2, [r0, #0xabc]         ; 0208F464 bc2a90e5
	cmp      r2, #0x20                ; 0208F468 200052e3
	popge    {r3, r4, r5, r6, r7, pc} ; 0208F46C f880bda8
	add      r1, r0, #0xc8            ; 0208F470 c81080e2
	mov      r0, #0x38                ; 0208F474 3800a0e3
	mla      r0, r2, r0, r1           ; 0208F478 921020e0
	mov      r1, r3                   ; 0208F47C 0310a0e1
	bl       Strcpy                   ; 0208F480 ed2dfeeb
	ldr      r0, [r7]                 ; 0208F484 000097e5
	ldr      r1, [r0, #0x1c]          ; 0208F488 1c1090e5
	ldr      r0, [r1, #0xabc]         ; 0208F48C bc0a91e5
	add      r0, r1, r0, lsl #1       ; 0208F490 800081e0
	add      r0, r0, #0xa00           ; 0208F494 0a0c80e2
	strh     r6, [r0, #8]             ; 0208F498 b860c0e1
	ldr      r0, [r7]                 ; 0208F49C 000097e5
	ldr      r1, [r0, #0x1c]          ; 0208F4A0 1c1090e5
	ldr      r0, [r1, #0xabc]         ; 0208F4A4 bc0a91e5
	add      r0, r1, r0, lsl #1       ; 0208F4A8 800081e0
	add      r0, r0, #0xa00           ; 0208F4AC 0a0c80e2
	strh     r5, [r0, #0x48]          ; 0208F4B0 b854c0e1
	ldr      r0, [r7]                 ; 0208F4B4 000097e5
	ldr      r1, [r0, #0x1c]          ; 0208F4B8 1c1090e5
	ldr      r0, [r1, #0xabc]         ; 0208F4BC bc0a91e5
	add      r0, r1, r0               ; 0208F4C0 000081e0
	strb     r4, [r0, #0xa88]         ; 0208F4C4 884ac0e5
	ldr      r0, [r7]                 ; 0208F4C8 000097e5
	ldr      r1, [r0, #0x1c]          ; 0208F4CC 1c1090e5
	ldr      r0, [r1, #0xabc]         ; 0208F4D0 bc0a91e5
	add      r0, r0, #1               ; 0208F4D4 010080e2
	str      r0, [r1, #0xabc]         ; 0208F4D8 bc0a81e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0208F4DC f880bde8
	.word    0x02232738          ; 0208F4E0


Sub_0208F4E4::
; Uses multiply instructions
; arm at 0x0208F4E4, 0xA0 bytes
; calls: Strcpy
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0208F4E4 f8402de9
	ldr      r4, [pc, #0x90]          ; 0208F4E8 90409fe5
	mov      r7, r0                   ; 0208F4EC 0070a0e1
	ldr      r0, [r4]                 ; 0208F4F0 000094e5
	mov      r5, r2                   ; 0208F4F4 0250a0e1
	ldr      r0, [r0, #0x1c]          ; 0208F4F8 1c0090e5
	mov      r6, r1                   ; 0208F4FC 0160a0e1
	ldr      r2, [r0, #0xac0]         ; 0208F500 c02a90e5
	cmp      r2, #4                   ; 0208F504 040052e3
	popge    {r3, r4, r5, r6, r7, pc} ; 0208F508 f880bda8
	add      r0, r0, #0x3c8           ; 0208F50C f20f80e2
	add      r1, r0, #0x400           ; 0208F510 011b80e2
	mov      r0, #0x90                ; 0208F514 9000a0e3
	mla      r0, r2, r0, r1           ; 0208F518 921020e0
	mov      r1, r3                   ; 0208F51C 0310a0e1
	bl       Strcpy                   ; 0208F520 c52dfeeb
	ldr      r0, [r4]                 ; 0208F524 000094e5
	ldr      r1, [r0, #0x1c]          ; 0208F528 1c1090e5
	ldr      r0, [r1, #0xac0]         ; 0208F52C c00a91e5
	add      r0, r1, r0, lsl #1       ; 0208F530 800081e0
	add      r0, r0, #0xa00           ; 0208F534 0a0c80e2
	strh     r7, [r0, #0xa8]          ; 0208F538 b87ac0e1
	ldr      r0, [r4]                 ; 0208F53C 000094e5
	ldr      r1, [r0, #0x1c]          ; 0208F540 1c1090e5
	ldr      r0, [r1, #0xac0]         ; 0208F544 c00a91e5
	add      r0, r1, r0, lsl #1       ; 0208F548 800081e0
	add      r0, r0, #0xa00           ; 0208F54C 0a0c80e2
	strh     r6, [r0, #0xb0]          ; 0208F550 b06bc0e1
	ldr      r0, [r4]                 ; 0208F554 000094e5
	ldr      r1, [r0, #0x1c]          ; 0208F558 1c1090e5
	ldr      r0, [r1, #0xac0]         ; 0208F55C c00a91e5
	add      r0, r1, r0               ; 0208F560 000081e0
	strb     r5, [r0, #0xab8]         ; 0208F564 b85ac0e5
	ldr      r0, [r4]                 ; 0208F568 000094e5
	ldr      r1, [r0, #0x1c]          ; 0208F56C 1c1090e5
	ldr      r0, [r1, #0xac0]         ; 0208F570 c00a91e5
	add      r0, r0, #1               ; 0208F574 010080e2
	str      r0, [r1, #0xac0]         ; 0208F578 c00a81e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0208F57C f880bde8
	.word    0x02232738          ; 0208F580


Sub_0208F584::
; General logic (not yet identified)
; arm at 0x0208F584, 0x48 bytes
; calls: MsgAllocSlot, MsgLoadPack, MsgGetString, Strcpy, MsgFreeSlot
; called from 9 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0208F584 70402de9
	mov      r6, r0                   ; 0208F588 0060a0e1
	mov      r5, r1                   ; 0208F58C 0150a0e1
	bl       MsgAllocSlot             ; 0208F590 0c5900eb
	mov      r4, r0                   ; 0208F594 0040a0e1
	mov      r1, #1                   ; 0208F598 0110a0e3
	mov      r2, #7                   ; 0208F59C 0720a0e3
	mov      r3, #0                   ; 0208F5A0 0030a0e3
	bl       MsgLoadPack              ; 0208F5A4 2b5800eb
	mov      r0, r4                   ; 0208F5A8 0400a0e1
	mov      r1, r6                   ; 0208F5AC 0610a0e1
	bl       MsgGetString             ; 0208F5B0 ad5800eb
	mov      r1, r0                   ; 0208F5B4 0010a0e1
	mov      r0, r5                   ; 0208F5B8 0500a0e1
	bl       Strcpy                   ; 0208F5BC 9e2dfeeb
	mov      r0, r4                   ; 0208F5C0 0400a0e1
	bl       MsgFreeSlot              ; 0208F5C4 935800eb
	pop      {r4, r5, r6, pc}         ; 0208F5C8 7080bde8


Sub_0208F5CC::
; General logic (not yet identified)
; arm at 0x0208F5CC, 0xE8 bytes
; calls: ResourceRefAcquire, HeapAlloc, AllocCountInc, MiCpuFill8, Memset_020CA784
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0208F5CC 70402de9
	mov      r0, #0                   ; 0208F5D0 0000a0e3
	bl       ResourceRefAcquire       ; 0208F5D4 d4e5ffeb
	ldr      r0, [pc, #0xc8]          ; 0208F5D8 c8009fe5
	ldr      r1, [pc, #0xc8]          ; 0208F5DC c8109fe5
	ldr      r0, [r0]                 ; 0208F5E0 000090e5
	mov      r2, #4                   ; 0208F5E4 0420a0e3
	bl       HeapAlloc                ; 0208F5E8 3764feeb
	movs     r6, r0                   ; 0208F5EC 0060b0e1
	beq      .loc_0208F5F8            ; 0208F5F0 0000000a
	bl       AllocCountInc            ; 0208F5F4 c7aaffeb
.loc_0208F5F8:
	ldr      r5, [pc, #0xb0]          ; 0208F5F8 b0509fe5
	mov      r4, #0                   ; 0208F5FC 0040a0e3
	ldr      r0, [r5]                 ; 0208F600 000095e5
	ldr      r2, [pc, #0xa0]          ; 0208F604 a0209fe5
	str      r6, [r0, #0x1c]          ; 0208F608 1c6080e5
	ldr      r0, [r5]                 ; 0208F60C 000095e5
	mov      r1, r4                   ; 0208F610 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 0208F614 1c0090e5
	bl       MiCpuFill8               ; 0208F618 5ae2fdeb
	ldr      r0, [r5]                 ; 0208F61C 000095e5
	mov      r2, #1                   ; 0208F620 0120a0e3
	strh     r4, [r0, #0x20]          ; 0208F624 b042c0e1
	ldr      r0, [r5]                 ; 0208F628 000095e5
	mov      lr, #2                   ; 0208F62C 02e0a0e3
	ldr      r0, [r0, #0x1c]          ; 0208F630 1c0090e5
	mov      ip, #0x40                ; 0208F634 40c0a0e3
	str      r2, [r0]                 ; 0208F638 002080e5
	ldr      r0, [r5]                 ; 0208F63C 000095e5
	mov      r3, #4                   ; 0208F640 0430a0e3
	ldr      r1, [r0, #0x1c]          ; 0208F644 1c1090e5
	mov      r0, r4                   ; 0208F648 0400a0e1
	str      lr, [r1, #4]             ; 0208F64C 04e081e5
	ldr      lr, [r5]                 ; 0208F650 00e095e5
	mov      r1, #0x20                ; 0208F654 2010a0e3
	ldr      lr, [lr, #0x1c]          ; 0208F658 1ce09ee5
	str      r2, [lr, #8]             ; 0208F65C 08208ee5
	ldr      r2, [r5]                 ; 0208F660 002095e5
	ldr      r2, [r2, #0x1c]          ; 0208F664 1c2092e5
	strh     r4, [r2, #0xc]           ; 0208F668 bc40c2e1
	ldr      r2, [r5]                 ; 0208F66C 002095e5
	ldr      r2, [r2, #0x1c]          ; 0208F670 1c2092e5
	strh     r4, [r2, #0xe]           ; 0208F674 be40c2e1
	ldr      r2, [r5]                 ; 0208F678 002095e5
	ldr      r2, [r2, #0x1c]          ; 0208F67C 1c2092e5
	strh     ip, [r2, #0x10]          ; 0208F680 b0c1c2e1
	ldr      r2, [r5]                 ; 0208F684 002095e5
	ldr      r2, [r2, #0x1c]          ; 0208F688 1c2092e5
	strh     r3, [r2, #0x12]          ; 0208F68C b231c2e1
	ldr      r2, [r5]                 ; 0208F690 002095e5
	ldr      r2, [r2, #0x1c]          ; 0208F694 1c2092e5
	add      r2, r2, #0x364           ; 0208F698 d92f82e2
	add      r2, r2, #0x800           ; 0208F69C 022b82e2
	bl       Memset_020CA784          ; 0208F6A0 37ec00eb
	pop      {r4, r5, r6, pc}         ; 0208F6A4 7080bde8
	.word    0x02173614          ; 0208F6A8
	.word    0x00000C8C          ; 0208F6AC
	.word    0x02232738          ; 0208F6B0


Sub_0208F6B4::
; General logic (not yet identified)
; arm at 0x0208F6B4, 0x13C bytes
; calls: CanvasClear, GfxResourceFree, Sub_020CA888, GfxDrawClipped, AllocCountDec, HeapFree, ResourceRefRelease
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0208F6B4 f0402de9
	sub      sp, sp, #0xc             ; 0208F6B8 0cd04de2
	ldr      r4, [pc, #0x124]         ; 0208F6BC 24419fe5
	ldr      r1, [r4]                 ; 0208F6C0 001094e5
	ldrsb    r0, [r1, #0x22]          ; 0208F6C4 d202d1e1
	cmp      r0, #0                   ; 0208F6C8 000050e3
	beq      .loc_0208F728            ; 0208F6CC 1500000a
	ldr      r0, [r1, #0x1c]          ; 0208F6D0 1c0091e5
	add      r0, r0, #0x3e8           ; 0208F6D4 fa0f80e2
	add      r0, r0, #0x800           ; 0208F6D8 020b80e2
	bl       CanvasClear              ; 0208F6DC fbe6ffeb
	ldr      r0, [r4]                 ; 0208F6E0 000094e5
	ldr      r0, [r0, #0x1c]          ; 0208F6E4 1c0090e5
	add      r0, r0, #0x3e8           ; 0208F6E8 fa0f80e2
	add      r0, r0, #0x800           ; 0208F6EC 020b80e2
	bl       GfxResourceFree          ; 0208F6F0 c8e6ffeb
	ldr      r0, [r4]                 ; 0208F6F4 000094e5
	ldr      r0, [r0, #0x1c]          ; 0208F6F8 1c0090e5
	add      r0, r0, #0x38            ; 0208F6FC 380080e2
	add      r0, r0, #0xc00           ; 0208F700 030b80e2
	bl       CanvasClear              ; 0208F704 f1e6ffeb
	ldr      r0, [r4]                 ; 0208F708 000094e5
	ldr      r0, [r0, #0x1c]          ; 0208F70C 1c0090e5
	add      r0, r0, #0x38            ; 0208F710 380080e2
	add      r0, r0, #0xc00           ; 0208F714 030b80e2
	bl       GfxResourceFree          ; 0208F718 bee6ffeb
	ldr      r0, [r4]                 ; 0208F71C 000094e5
	mov      r1, #0                   ; 0208F720 0010a0e3
	strb     r1, [r0, #0x22]          ; 0208F724 2210c0e5
.loc_0208F728:
	ldr      r7, [pc, #0xb8]          ; 0208F728 b8709fe5
	mov      r6, #0                   ; 0208F72C 0060a0e3
	ldr      r0, [r7]                 ; 0208F730 000097e5
	mov      r5, #0x20                ; 0208F734 2050a0e3
	ldr      r1, [r0, #0x1c]          ; 0208F738 1c1090e5
	mov      r0, r6                   ; 0208F73C 0600a0e1
	add      r2, r1, #0x364           ; 0208F740 d92f81e2
	mov      r1, r5                   ; 0208F744 0510a0e1
	add      r2, r2, #0x800           ; 0208F748 022b82e2
	bl       Sub_020CA888             ; 0208F74C 4dec00eb
	ldr      r0, [r7]                 ; 0208F750 000097e5
	mov      r4, #0x18                ; 0208F754 1840a0e3
	ldr      r1, [r0, #0x1c]          ; 0208F758 1c1090e5
	mov      r2, r6                   ; 0208F75C 0620a0e1
	str      r5, [sp]                 ; 0208F760 00508de5
	stmib    sp, {r4, r6}             ; 0208F764 50008de9
	ldrsh    r3, [r1, #0x12]          ; 0208F768 f231d1e1
	ldm      r1, {r0, r1}             ; 0208F76C 030091e8
	bl       GfxDrawClipped           ; 0208F770 5fb7ffeb
	ldr      r0, [r7]                 ; 0208F774 000097e5
	ldr      r2, [r0, #0x1c]          ; 0208F778 1c2090e5
	ldmib    r2, {r0, r1}             ; 0208F77C 030092e9
	cmp      r1, r0                   ; 0208F780 000051e1
	beq      .loc_0208F7A4            ; 0208F784 0600000a
	str      r5, [sp]                 ; 0208F788 00508de5
	stmib    sp, {r4, r6}             ; 0208F78C 50008de9
	ldrsh    r3, [r2, #0x12]          ; 0208F790 f231d2e1
	ldr      r0, [r2]                 ; 0208F794 000092e5
	ldr      r1, [r2, #8]             ; 0208F798 081092e5
	mov      r2, r6                   ; 0208F79C 0620a0e1
	bl       GfxDrawClipped           ; 0208F7A0 53b7ffeb
.loc_0208F7A4:
	ldr      r0, [pc, #0x3c]          ; 0208F7A4 3c009fe5
	ldr      r0, [r0]                 ; 0208F7A8 000090e5
	ldr      r4, [r0, #0x1c]          ; 0208F7AC 1c4090e5
	cmp      r4, #0                   ; 0208F7B0 000054e3
	beq      .loc_0208F7BC            ; 0208F7B4 0000000a
	bl       AllocCountDec            ; 0208F7B8 5caaffeb
.loc_0208F7BC:
	ldr      r0, [pc, #0x28]          ; 0208F7BC 28009fe5
	mov      r1, r4                   ; 0208F7C0 0410a0e1
	ldr      r0, [r0]                 ; 0208F7C4 000090e5
	bl       HeapFree                 ; 0208F7C8 cb63feeb
	mov      r4, #0                   ; 0208F7CC 0040a0e3
	mov      r0, r4                   ; 0208F7D0 0400a0e1
	bl       ResourceRefRelease       ; 0208F7D4 72e5ffeb
	ldr      r0, [pc, #8]             ; 0208F7D8 08009fe5
	str      r4, [r0]                 ; 0208F7DC 004080e5
	add      sp, sp, #0xc             ; 0208F7E0 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0208F7E4 f080bde8
	.word    0x02232738          ; 0208F7E8
	.word    0x02173614          ; 0208F7EC


Sub_0208F7F0::
; Uses multiply instructions
; Contains a loop
; arm at 0x0208F7F0, 0x9D4 bytes
; calls: Sub_020CA7D4, Sub_020CA930, Sub_02090650, UiObjSetFlag2
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0208F7F0 f04f2de9
	sub      sp, sp, #0x44            ; 0208F7F4 44d04de2
	; ptr 0x02121E0C
	ldr      r5, [pc, #0x9a4]         ; 0208F7F8 a4599fe5
	add      r4, sp, #8               ; 0208F7FC 08408de2
	ldm      r5!, {r0, r1, r2, r3}    ; 0208F800 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 0208F804 0f00a4e8
	ldm      r5, {r0, r1}             ; 0208F808 030095e8
	stm      r4, {r0, r1}             ; 0208F80C 030084e8
	ldr      r7, [pc, #0x990]         ; 0208F810 90799fe5
	mov      r1, #0x61                ; 0208F814 6110a0e3
	ldr      r0, [r7]                 ; 0208F818 000097e5
	mov      r5, #0                   ; 0208F81C 0050a0e3
	ldr      r0, [r0, #0x1c]          ; 0208F820 1c0090e5
	mov      fp, #1                   ; 0208F824 01b0a0e3
	ldr      r0, [r0]                 ; 0208F828 000090e5
	mov      r8, r5                   ; 0208F82C 0580a0e1
	cmp      r0, #1                   ; 0208F830 010050e3
	ldr      r0, [r7]                 ; 0208F834 000097e5
	str      r1, [sp, #0x20]          ; 0208F838 20108de5
	ldr      r1, [r0, #0x1c]          ; 0208F83C 1c1090e5
	add      r4, sp, #0x20            ; 0208F840 20408de2
	ldrsh    r1, [r1, #0x10]          ; 0208F844 f011d1e1
	moveq    r8, fp                   ; 0208F848 0b80a001
	strb     r1, [sp, #0x38]          ; 0208F84C 3810cde5
	ldr      r1, [r0, #0x1c]          ; 0208F850 1c1090e5
	ldr      r1, [r1, #4]             ; 0208F854 041091e5
	strb     r1, [sp, #0x39]          ; 0208F858 3910cde5
	ldr      r1, [r0, #0x1c]          ; 0208F85C 1c1090e5
	ldr      r1, [r1, #0x14]          ; 0208F860 141091e5
	tst      r1, #1                   ; 0208F864 010011e3
	beq      .loc_0208F914            ; 0208F868 2900000a
	mov      r1, #0x10                ; 0208F86C 1010a0e3
	str      r1, [sp, #0x24]          ; 0208F870 24108de5
	ldr      r1, [r0, #0x1c]          ; 0208F874 1c1090e5
	ldrsh    r1, [r1, #0x12]          ; 0208F878 f211d1e1
	lsl      r1, r1, #3               ; 0208F87C 8111a0e1
	add      r1, r1, #0x20            ; 0208F880 201081e2
	str      r1, [sp, #0x28]          ; 0208F884 28108de5
	ldr      r1, [r0, #0x1c]          ; 0208F888 1c1090e5
	ldrsb    r0, [r1, #0x78]          ; 0208F88C d807d1e1
	cmp      r0, #0                   ; 0208F890 000050e3
	blt      .loc_0208F914            ; 0208F894 1e0000ba
	str      r5, [sp]                 ; 0208F898 00508de5
	str      r4, [sp, #4]             ; 0208F89C 04408de5
	cmp      r0, #0xc                 ; 0208F8A0 0c0050e3
	ldrsh    r2, [r1, #0xe]           ; 0208F8A4 fe20d1e1
	add      r0, r1, #0x364           ; 0208F8A8 d90f81e2
	bge      .loc_0208F8E0            ; 0208F8AC 0b0000aa
	add      r3, r2, #1               ; 0208F8B0 013082e2
	ldr      r1, [pc, #0x8f0]         ; 0208F8B4 f0189fe5
	mov      r2, r8                   ; 0208F8B8 0820a0e1
	add      r0, r0, #0x800           ; 0208F8BC 020b80e2
	and      r3, r3, #0xff            ; 0208F8C0 ff3003e2
	bl       Sub_020CA7D4             ; 0208F8C4 c2eb00eb
	ldr      r0, [r7]                 ; 0208F8C8 000097e5
	ldr      r1, [r0, #0x1c]          ; 0208F8CC 1c1090e5
	add      r0, r1, #0x364           ; 0208F8D0 d90f81e2
	ldrsb    r1, [r1, #0x78]          ; 0208F8D4 d817d1e1
	add      r0, r0, #0x800           ; 0208F8D8 020b80e2
	b        .loc_0208F910            ; 0208F8DC 0b0000ea
.loc_0208F8E0:
	add      r3, r2, #1               ; 0208F8E0 013082e2
	ldr      r1, [pc, #0x8c4]         ; 0208F8E4 c4189fe5
	mov      r2, r8                   ; 0208F8E8 0820a0e1
	add      r0, r0, #0x800           ; 0208F8EC 020b80e2
	and      r3, r3, #0xff            ; 0208F8F0 ff3003e2
	bl       Sub_020CA7D4             ; 0208F8F4 b6eb00eb
	ldr      r0, [r7]                 ; 0208F8F8 000097e5
	ldr      r0, [r0, #0x1c]          ; 0208F8FC 1c0090e5
	ldrsb    r1, [r0, #0x78]          ; 0208F900 d817d0e1
	add      r0, r0, #0x364           ; 0208F904 d90f80e2
	add      r0, r0, #0x800           ; 0208F908 020b80e2
	sub      r1, r1, #0xc             ; 0208F90C 0c1041e2
.loc_0208F910:
	bl       Sub_020CA930             ; 0208F910 06ec00eb
.loc_0208F914:
	ldr      r0, [r7]                 ; 0208F914 000097e5
	ldr      r1, [r0, #0x1c]          ; 0208F918 1c1090e5
	ldr      r1, [r1, #0x14]          ; 0208F91C 141091e5
	tst      r1, #4                   ; 0208F920 040011e3
	beq      .loc_0208F9D8            ; 0208F924 2b00000a
	mov      r3, #0xc8                ; 0208F928 c830a0e3
	str      r3, [sp, #0x24]          ; 0208F92C 24308de5
	ldr      r1, [r0, #0x1c]          ; 0208F930 1c1090e5
	mov      r2, r8                   ; 0208F934 0820a0e1
	ldrsh    r1, [r1, #0x12]          ; 0208F938 f211d1e1
	lsl      r1, r1, #3               ; 0208F93C 8111a0e1
	add      r1, r1, #0x1e            ; 0208F940 1e1081e2
	str      r1, [sp, #0x28]          ; 0208F944 28108de5
	ldr      r0, [r0, #0x1c]          ; 0208F948 1c0090e5
	add      r1, r3, #0x620           ; 0208F94C 621e83e2
	str      r5, [sp]                 ; 0208F950 00508de5
	str      r4, [sp, #4]             ; 0208F954 04408de5
	ldrsh    r3, [r0, #0xe]           ; 0208F958 fe30d0e1
	add      r0, r0, #0x368           ; 0208F95C da0f80e2
	add      r0, r0, #0x800           ; 0208F960 020b80e2
	and      r3, r3, #0xff            ; 0208F964 ff3003e2
	bl       Sub_020CA7D4             ; 0208F968 99eb00eb
	mov      r0, #0xab                ; 0208F96C ab00a0e3
	ldr      r3, [r7]                 ; 0208F970 003097e5
	str      r0, [sp, #0x24]          ; 0208F974 24008de5
	ldr      r0, [r3, #0x1c]          ; 0208F978 1c0093e5
	ldr      r1, [pc, #0x830]         ; 0208F97C 30189fe5
	ldrsh    r0, [r0, #0x12]          ; 0208F980 f201d0e1
	mov      r2, r8                   ; 0208F984 0820a0e1
	lsl      r0, r0, #3               ; 0208F988 8001a0e1
	add      r0, r0, #0x20            ; 0208F98C 200080e2
	str      r0, [sp, #0x28]          ; 0208F990 28008de5
	ldr      r0, [r3, #0x1c]          ; 0208F994 1c0093e5
	str      r5, [sp]                 ; 0208F998 00508de5
	str      r4, [sp, #4]             ; 0208F99C 04408de5
	ldrsh    r3, [r0, #0xe]           ; 0208F9A0 fe30d0e1
	add      r0, r0, #0x36c           ; 0208F9A4 db0f80e2
	add      r0, r0, #0x800           ; 0208F9A8 020b80e2
	add      r3, r3, #2               ; 0208F9AC 023083e2
	and      r3, r3, #0xff            ; 0208F9B0 ff3003e2
	bl       Sub_020CA7D4             ; 0208F9B4 86eb00eb
	ldr      r0, [r7]                 ; 0208F9B8 000097e5
	ldr      r3, [r0, #0x1c]          ; 0208F9BC 1c3090e5
	ldrsh    r1, [r3, #0xe]           ; 0208F9C0 fe10d3e1
	ldr      r0, [r3]                 ; 0208F9C4 000093e5
	ldrb     r2, [r3, #0x7a]          ; 0208F9C8 7a20d3e5
	ldrb     r3, [r3, #0x7b]          ; 0208F9CC 7b30d3e5
	and      r1, r1, #0xff            ; 0208F9D0 ff1001e2
	bl       Sub_02090650             ; 0208F9D4 1d0300eb
.loc_0208F9D8:
	ldr      r0, [r7]                 ; 0208F9D8 000097e5
	ldr      r1, [r0, #0x1c]          ; 0208F9DC 1c1090e5
	ldr      r1, [r1, #0x14]          ; 0208F9E0 141091e5
	tst      r1, #0x10                ; 0208F9E4 100011e3
	beq      .loc_0208FA5C            ; 0208F9E8 1b00000a
	mov      r1, #0x10                ; 0208F9EC 1010a0e3
	str      r1, [sp, #0x24]          ; 0208F9F0 24108de5
	ldr      r1, [r0, #0x1c]          ; 0208F9F4 1c1090e5
	ldrsh    r2, [r1, #0x12]          ; 0208F9F8 f221d1e1
	ldr      r1, [pc, #0x7b4]         ; 0208F9FC b4179fe5
	lsl      r2, r2, #3               ; 0208FA00 8221a0e1
	add      r2, r2, #0x30            ; 0208FA04 302082e2
	str      r2, [sp, #0x28]          ; 0208FA08 28208de5
	ldr      r0, [r0, #0x1c]          ; 0208FA0C 1c0090e5
	mov      r2, r8                   ; 0208FA10 0820a0e1
	str      r5, [sp]                 ; 0208FA14 00508de5
	str      r4, [sp, #4]             ; 0208FA18 04408de5
	ldrsh    r3, [r0, #0xe]           ; 0208FA1C fe30d0e1
	add      r0, r0, #0xb70           ; 0208FA20 b70e80e2
	add      r3, r3, #3               ; 0208FA24 033083e2
	and      r3, r3, #0xff            ; 0208FA28 ff3003e2
	bl       Sub_020CA7D4             ; 0208FA2C 68eb00eb
	ldr      r0, [r7]                 ; 0208FA30 000097e5
	ldr      r2, [r0, #0x1c]          ; 0208FA34 1c2090e5
	ldr      r0, [r2, #0x14]          ; 0208FA38 140092e5
	tst      r0, #0x800               ; 0208FA3C 020b10e3
	beq      .loc_0208FA50            ; 0208FA40 0200000a
	add      r0, r2, #0xb70           ; 0208FA44 b70e82e2
	mov      r1, #7                   ; 0208FA48 0710a0e3
	b        .loc_0208FA58            ; 0208FA4C 010000ea
.loc_0208FA50:
	ldrsb    r1, [r2, #0x79]          ; 0208FA50 d917d2e1
	add      r0, r2, #0xb70           ; 0208FA54 b70e82e2
.loc_0208FA58:
	bl       Sub_020CA930             ; 0208FA58 b4eb00eb
.loc_0208FA5C:
	ldr      r0, [r7]                 ; 0208FA5C 000097e5
	ldr      r0, [r0, #0x1c]          ; 0208FA60 1c0090e5
	ldr      r0, [r0, #0x14]          ; 0208FA64 140090e5
	tst      r0, #8                   ; 0208FA68 080010e3
	beq      .loc_0208FB40            ; 0208FA6C 3300000a
	ldr      sl, [pc, #0x744]         ; 0208FA70 44a79fe5
	mov      r6, #0                   ; 0208FA74 0060a0e3
.loc_0208FA78:
	lsl      r0, r6, #4               ; 0208FA78 0602a0e1
	add      r1, r0, #0xa8            ; 0208FA7C a81080e2
	ldr      r0, [r7]                 ; 0208FA80 000097e5
	str      r1, [sp, #0x24]          ; 0208FA84 24108de5
	ldr      r1, [r0, #0x1c]          ; 0208FA88 1c1090e5
	add      sb, r6, #4               ; 0208FA8C 049086e2
	ldrsh    r3, [r1, #0x12]          ; 0208FA90 f231d1e1
	mov      r1, sl                   ; 0208FA94 0a10a0e1
	mov      r2, r8                   ; 0208FA98 0820a0e1
	lsl      r3, r3, #3               ; 0208FA9C 8331a0e1
	add      r3, r3, #0x30            ; 0208FAA0 303083e2
	str      r3, [sp, #0x28]          ; 0208FAA4 28308de5
	ldr      r0, [r0, #0x1c]          ; 0208FAA8 1c0090e5
	str      r5, [sp]                 ; 0208FAAC 00508de5
	str      r4, [sp, #4]             ; 0208FAB0 04408de5
	ldrsh    r3, [r0, #0xe]           ; 0208FAB4 fe30d0e1
	add      r0, r0, #0x364           ; 0208FAB8 d90f80e2
	add      r0, r0, #0x800           ; 0208FABC 020b80e2
	add      r3, r3, #4               ; 0208FAC0 043083e2
	add      r0, r0, sb, lsl #2       ; 0208FAC4 090180e0
	and      r3, r3, #0xff            ; 0208FAC8 ff3003e2
	bl       Sub_020CA7D4             ; 0208FACC 40eb00eb
	ldr      r0, [r7]                 ; 0208FAD0 000097e5
	ldr      r1, [r0, #0x1c]          ; 0208FAD4 1c1090e5
	add      r0, r1, r6               ; 0208FAD8 060081e0
	ldrsb    r0, [r0, #0x74]          ; 0208FADC d407d0e1
	cmp      r0, #0                   ; 0208FAE0 000050e3
	add      r0, r1, #0x364           ; 0208FAE4 d90f81e2
	add      r0, r0, #0x800           ; 0208FAE8 020b80e2
	bge      .loc_0208FB00            ; 0208FAEC 030000aa
	mov      r1, r5                   ; 0208FAF0 0510a0e1
	add      r0, r0, sb, lsl #2       ; 0208FAF4 090180e0
	bl       UiObjSetFlag2            ; 0208FAF8 99eb00eb
	b        .loc_0208FB2C            ; 0208FAFC 0a0000ea
.loc_0208FB00:
	mov      r1, fp                   ; 0208FB00 0b10a0e1
	add      r0, r0, sb, lsl #2       ; 0208FB04 090180e0
	bl       UiObjSetFlag2            ; 0208FB08 95eb00eb
	ldr      r0, [r7]                 ; 0208FB0C 000097e5
	ldr      r0, [r0, #0x1c]          ; 0208FB10 1c0090e5
	add      r1, r0, r6               ; 0208FB14 061080e0
	add      r0, r0, #0x364           ; 0208FB18 d90f80e2
	add      r0, r0, #0x800           ; 0208FB1C 020b80e2
	ldrsb    r1, [r1, #0x74]          ; 0208FB20 d417d1e1
	add      r0, r0, sb, lsl #2       ; 0208FB24 090180e0
	bl       Sub_020CA930             ; 0208FB28 80eb00eb
.loc_0208FB2C:
	add      r0, r6, #1               ; 0208FB2C 010086e2
	lsl      r0, r0, #0x10            ; 0208FB30 0008a0e1
	asr      r6, r0, #0x10            ; 0208FB34 4068a0e1
	cmp      r6, #4                   ; 0208FB38 040056e3
	blt      .loc_0208FA78            ; 0208FB3C cdffffba
.loc_0208FB40:
	ldr      r4, [pc, #0x660]         ; 0208FB40 60469fe5
	add      r7, sp, #0x20            ; 0208FB44 20708de2
	ldr      r0, [r4]                 ; 0208FB48 000094e5
	mov      r5, #0                   ; 0208FB4C 0050a0e3
	ldr      r2, [r0, #0x1c]          ; 0208FB50 1c2090e5
	ldr      r1, [r2, #0x14]          ; 0208FB54 141092e5
	tst      r1, #0x40                ; 0208FB58 400011e3
	beq      .loc_0208FC34            ; 0208FB5C 3400000a
	ldr      r1, [r2, #0x4c]          ; 0208FB60 4c1092e5
	cmp      r1, #0                   ; 0208FB64 000051e3
	blt      .loc_0208FC34            ; 0208FB68 310000ba
	mov      r1, #0xd4                ; 0208FB6C d410a0e3
	str      r1, [sp, #0x24]          ; 0208FB70 24108de5
	ldr      r1, [r0, #0x1c]          ; 0208FB74 1c1090e5
	mov      r2, r8                   ; 0208FB78 0820a0e1
	ldrsh    r1, [r1, #0x12]          ; 0208FB7C f211d1e1
	lsl      r1, r1, #3               ; 0208FB80 8111a0e1
	add      r1, r1, #0x68            ; 0208FB84 681081e2
	str      r1, [sp, #0x28]          ; 0208FB88 28108de5
	ldr      r1, [r0, #0x1c]          ; 0208FB8C 1c1090e5
	stm      sp, {r5, r7}             ; 0208FB90 a0008de8
	ldrsh    r3, [r1, #0xe]           ; 0208FB94 fe30d1e1
	add      r0, r1, #0x384           ; 0208FB98 e10f81e2
	ldr      r1, [r1, #0x4c]          ; 0208FB9C 4c1091e5
	add      r3, r3, #5               ; 0208FBA0 053083e2
	add      r0, r0, #0x800           ; 0208FBA4 020b80e2
	and      r3, r3, #0xff            ; 0208FBA8 ff3003e2
	bl       Sub_020CA7D4             ; 0208FBAC 08eb00eb
	mov      r1, #0xbc                ; 0208FBB0 bc10a0e3
	ldr      r0, [r4]                 ; 0208FBB4 000094e5
	str      r1, [sp, #0x24]          ; 0208FBB8 24108de5
	ldr      r1, [r0, #0x1c]          ; 0208FBBC 1c1090e5
	mov      r2, r8                   ; 0208FBC0 0820a0e1
	ldrsh    r3, [r1, #0x12]          ; 0208FBC4 f231d1e1
	mov      r1, #0x4d                ; 0208FBC8 4d10a0e3
	lsl      r3, r3, #3               ; 0208FBCC 8331a0e1
	add      r3, r3, #0x40            ; 0208FBD0 403083e2
	str      r3, [sp, #0x28]          ; 0208FBD4 28308de5
	ldr      r3, [r0, #0x1c]          ; 0208FBD8 1c3090e5
	ldrsh    r3, [r3, #0x10]          ; 0208FBDC f031d3e1
	add      r3, r3, #1               ; 0208FBE0 013083e2
	strb     r3, [sp, #0x38]          ; 0208FBE4 3830cde5
	ldr      r0, [r0, #0x1c]          ; 0208FBE8 1c0090e5
	stm      sp, {r5, r7}             ; 0208FBEC a0008de8
	ldrsh    r3, [r0, #0xe]           ; 0208FBF0 fe30d0e1
	add      r0, r0, #0x388           ; 0208FBF4 e20f80e2
	add      r0, r0, #0x800           ; 0208FBF8 020b80e2
	add      r3, r3, #4               ; 0208FBFC 043083e2
	and      r3, r3, #0xff            ; 0208FC00 ff3003e2
	bl       Sub_020CA7D4             ; 0208FC04 f2ea00eb
	ldr      r0, [r4]                 ; 0208FC08 000094e5
	ldr      r1, [r0, #0x1c]          ; 0208FC0C 1c1090e5
	ldr      r0, [r1, #0x14]          ; 0208FC10 140091e5
	tst      r0, #0x1000              ; 0208FC14 010a10e3
	add      r0, r1, #0x388           ; 0208FC18 e20f81e2
	add      r0, r0, #0x800           ; 0208FC1C 020b80e2
	beq      .loc_0208FC2C            ; 0208FC20 0100000a
	mov      r1, #3                   ; 0208FC24 0310a0e3
	b        .loc_0208FC30            ; 0208FC28 000000ea
.loc_0208FC2C:
	mov      r1, #1                   ; 0208FC2C 0110a0e3
.loc_0208FC30:
	bl       Sub_020CA930             ; 0208FC30 3eeb00eb
.loc_0208FC34:
	ldr      r0, [r4]                 ; 0208FC34 000094e5
	ldr      r2, [r0, #0x1c]          ; 0208FC38 1c2090e5
	ldr      r1, [r2, #0x14]          ; 0208FC3C 141092e5
	tst      r1, #0x20                ; 0208FC40 200011e3
	beq      .loc_0208FC98            ; 0208FC44 1300000a
	ldr      r1, [r2, #0x48]          ; 0208FC48 481092e5
	cmp      r1, #0                   ; 0208FC4C 000051e3
	blt      .loc_0208FC98            ; 0208FC50 100000ba
	mov      r1, #0x30                ; 0208FC54 3010a0e3
	str      r1, [sp, #0x24]          ; 0208FC58 24108de5
	ldr      r1, [r0, #0x1c]          ; 0208FC5C 1c1090e5
	mov      r2, r8                   ; 0208FC60 0820a0e1
	ldrsh    r1, [r1, #0x12]          ; 0208FC64 f211d1e1
	lsl      r1, r1, #3               ; 0208FC68 8111a0e1
	add      r1, r1, #0x78            ; 0208FC6C 781081e2
	str      r1, [sp, #0x28]          ; 0208FC70 28108de5
	ldr      r1, [r0, #0x1c]          ; 0208FC74 1c1090e5
	stm      sp, {r5, r7}             ; 0208FC78 a0008de8
	ldrsh    r3, [r1, #0xe]           ; 0208FC7C fe30d1e1
	add      r0, r1, #0x38c           ; 0208FC80 e30f81e2
	ldr      r1, [r1, #0x48]          ; 0208FC84 481091e5
	add      r3, r3, #6               ; 0208FC88 063083e2
	add      r0, r0, #0x800           ; 0208FC8C 020b80e2
	and      r3, r3, #0xff            ; 0208FC90 ff3003e2
	bl       Sub_020CA7D4             ; 0208FC94 ceea00eb
.loc_0208FC98:
	ldr      r1, [r4]                 ; 0208FC98 001094e5
	ldr      r0, [r1, #0x1c]          ; 0208FC9C 1c0091e5
	ldr      r0, [r0, #0x14]          ; 0208FCA0 140090e5
	tst      r0, #2                   ; 0208FCA4 020010e3
	beq      .loc_0208FD30            ; 0208FCA8 2000000a
	mov      r0, #0x10                ; 0208FCAC 1000a0e3
	str      r0, [sp, #0x24]          ; 0208FCB0 24008de5
	ldr      r0, [r1, #0x1c]          ; 0208FCB4 1c0091e5
	mov      r2, r8                   ; 0208FCB8 0820a0e1
	ldrsh    r0, [r0, #0x12]          ; 0208FCBC f201d0e1
	lsl      r0, r0, #3               ; 0208FCC0 8001a0e1
	add      r0, r0, #0x30            ; 0208FCC4 300080e2
	str      r0, [sp, #0x28]          ; 0208FCC8 28008de5
	ldr      r0, [r1, #0x1c]          ; 0208FCCC 1c0091e5
	mov      r1, #0x37                ; 0208FCD0 3710a0e3
	stm      sp, {r5, r7}             ; 0208FCD4 a0008de8
	ldrsh    r3, [r0, #0xe]           ; 0208FCD8 fe30d0e1
	add      r0, r0, #0xb90           ; 0208FCDC b90e80e2
	add      r3, r3, #4               ; 0208FCE0 043083e2
	and      r3, r3, #0xff            ; 0208FCE4 ff3003e2
	bl       Sub_020CA7D4             ; 0208FCE8 b9ea00eb
	ldr      r0, [r4]                 ; 0208FCEC 000094e5
	ldr      r2, [r0, #0x1c]          ; 0208FCF0 1c2090e5
	ldrsb    r0, [r2, #0x7c]          ; 0208FCF4 dc07d2e1
	cmp      r0, #0                   ; 0208FCF8 000050e3
	bge      .loc_0208FD10            ; 0208FCFC 030000aa
	mov      r1, r5                   ; 0208FD00 0510a0e1
	add      r0, r2, #0xb90           ; 0208FD04 b90e82e2
	bl       UiObjSetFlag2            ; 0208FD08 15eb00eb
	b        .loc_0208FD30            ; 0208FD0C 070000ea
.loc_0208FD10:
	add      r0, r2, #0xb90           ; 0208FD10 b90e82e2
	mov      r1, #1                   ; 0208FD14 0110a0e3
	bl       UiObjSetFlag2            ; 0208FD18 11eb00eb
	ldr      r0, [r4]                 ; 0208FD1C 000094e5
	ldr      r0, [r0, #0x1c]          ; 0208FD20 1c0090e5
	ldrsb    r1, [r0, #0x7c]          ; 0208FD24 dc17d0e1
	add      r0, r0, #0xb90           ; 0208FD28 b90e80e2
	bl       Sub_020CA930             ; 0208FD2C ffea00eb
.loc_0208FD30:
	ldr      r0, [r4]                 ; 0208FD30 000094e5
	ldr      r0, [r0, #0x1c]          ; 0208FD34 1c0090e5
	ldr      r0, [r0, #0x14]          ; 0208FD38 140090e5
	tst      r0, #0x80                ; 0208FD3C 800010e3
	beq      .loc_0208FEC4            ; 0208FD40 5f00000a
	mov      sl, #0                   ; 0208FD44 00a0a0e3
	mov      fp, #0x10                ; 0208FD48 10b0a0e3
	mov      r6, #0x80                ; 0208FD4C 8060a0e3
	mov      sb, sl                   ; 0208FD50 0a90a0e1
.loc_0208FD54:
	tst      sl, #1                   ; 0208FD54 01001ae3
	strne    r6, [sp, #0x24]          ; 0208FD58 24608d15
	ldr      r0, [r4]                 ; 0208FD5C 000094e5
	streq    fp, [sp, #0x24]          ; 0208FD60 24b08d05
	ldr      r3, [r0, #0x1c]          ; 0208FD64 1c3090e5
	add      r1, sl, sl, lsr #31      ; 0208FD68 aa1f8ae0
	ldrsh    r3, [r3, #0x12]          ; 0208FD6C f231d3e1
	asr      r2, r1, #1               ; 0208FD70 c120a0e1
	add      r5, sl, #0xc             ; 0208FD74 0c508ae2
	lsl      r3, r3, #3               ; 0208FD78 8331a0e1
	add      r3, r3, #0x30            ; 0208FD7C 303083e2
	add      r2, r3, r2, lsl #4       ; 0208FD80 022283e0
	str      r2, [sp, #0x28]          ; 0208FD84 28208de5
	ldr      r0, [r0, #0x1c]          ; 0208FD88 1c0090e5
	ldr      r1, [pc, #0x428]         ; 0208FD8C 28149fe5
	str      sb, [sp]                 ; 0208FD90 00908de5
	str      r7, [sp, #4]             ; 0208FD94 04708de5
	ldrsh    r3, [r0, #0xe]           ; 0208FD98 fe30d0e1
	add      r0, r0, #0x364           ; 0208FD9C d90f80e2
	add      r0, r0, #0x800           ; 0208FDA0 020b80e2
	add      r3, r3, #4               ; 0208FDA4 043083e2
	mov      r2, r8                   ; 0208FDA8 0820a0e1
	add      r0, r0, r5, lsl #2       ; 0208FDAC 050180e0
	and      r3, r3, #0xff            ; 0208FDB0 ff3003e2
	bl       Sub_020CA7D4             ; 0208FDB4 86ea00eb
	ldr      r0, [r4]                 ; 0208FDB8 000094e5
	mov      r1, sl                   ; 0208FDBC 0a10a0e1
	ldr      r0, [r0, #0x1c]          ; 0208FDC0 1c0090e5
	add      r0, r0, #0x364           ; 0208FDC4 d90f80e2
	add      r0, r0, #0x800           ; 0208FDC8 020b80e2
	add      r0, r0, r5, lsl #2       ; 0208FDCC 050180e0
	bl       Sub_020CA930             ; 0208FDD0 d6ea00eb
	add      r0, sl, #1               ; 0208FDD4 01008ae2
	lsl      r0, r0, #0x10            ; 0208FDD8 0008a0e1
	asr      sl, r0, #0x10            ; 0208FDDC 40a8a0e1
	cmp      sl, #9                   ; 0208FDE0 09005ae3
	blt      .loc_0208FD54            ; 0208FDE4 daffffba
	ldr      r6, [pc, #0x3cc]         ; 0208FDE8 cc639fe5
	ldr      r4, [pc, #0x3b4]         ; 0208FDEC b4439fe5
	mov      fp, #1                   ; 0208FDF0 01b0a0e3
	mov      sl, #0                   ; 0208FDF4 00a0a0e3
	add      r7, sp, #0x20            ; 0208FDF8 20708de2
.loc_0208FDFC:
	lsl      r0, sb, #4               ; 0208FDFC 0902a0e1
	add      r1, r0, #0xb8            ; 0208FE00 b81080e2
	ldr      r0, [r4]                 ; 0208FE04 000094e5
	str      r1, [sp, #0x24]          ; 0208FE08 24108de5
	ldr      r1, [r0, #0x1c]          ; 0208FE0C 1c1090e5
	add      r5, sb, #4               ; 0208FE10 045089e2
	ldrsh    r3, [r1, #0x12]          ; 0208FE14 f231d1e1
	mov      r1, r6                   ; 0208FE18 0610a0e1
	mov      r2, r8                   ; 0208FE1C 0820a0e1
	lsl      r3, r3, #3               ; 0208FE20 8331a0e1
	add      r3, r3, #0x70            ; 0208FE24 703083e2
	str      r3, [sp, #0x28]          ; 0208FE28 28308de5
	ldr      r0, [r0, #0x1c]          ; 0208FE2C 1c0090e5
	str      sl, [sp]                 ; 0208FE30 00a08de5
	str      r7, [sp, #4]             ; 0208FE34 04708de5
	ldrsh    r3, [r0, #0xe]           ; 0208FE38 fe30d0e1
	add      r0, r0, #0x364           ; 0208FE3C d90f80e2
	add      r0, r0, #0x800           ; 0208FE40 020b80e2
	add      r3, r3, #4               ; 0208FE44 043083e2
	add      r0, r0, r5, lsl #2       ; 0208FE48 050180e0
	and      r3, r3, #0xff            ; 0208FE4C ff3003e2
	bl       Sub_020CA7D4             ; 0208FE50 5fea00eb
	ldr      r0, [r4]                 ; 0208FE54 000094e5
	ldr      r1, [r0, #0x1c]          ; 0208FE58 1c1090e5
	add      r0, r1, sb               ; 0208FE5C 090081e0
	ldrsb    r0, [r0, #0x66]          ; 0208FE60 d606d0e1
	cmp      r0, #0                   ; 0208FE64 000050e3
	add      r0, r1, #0x364           ; 0208FE68 d90f81e2
	add      r0, r0, #0x800           ; 0208FE6C 020b80e2
	bge      .loc_0208FE84            ; 0208FE70 030000aa
	mov      r1, sl                   ; 0208FE74 0a10a0e1
	add      r0, r0, r5, lsl #2       ; 0208FE78 050180e0
	bl       UiObjSetFlag2            ; 0208FE7C b8ea00eb
	b        .loc_0208FEB0            ; 0208FE80 0a0000ea
.loc_0208FE84:
	mov      r1, fp                   ; 0208FE84 0b10a0e1
	add      r0, r0, r5, lsl #2       ; 0208FE88 050180e0
	bl       UiObjSetFlag2            ; 0208FE8C b4ea00eb
	ldr      r0, [r4]                 ; 0208FE90 000094e5
	ldr      r0, [r0, #0x1c]          ; 0208FE94 1c0090e5
	add      r1, r0, sb               ; 0208FE98 091080e0
	add      r0, r0, #0x364           ; 0208FE9C d90f80e2
	add      r0, r0, #0x800           ; 0208FEA0 020b80e2
	ldrsb    r1, [r1, #0x66]          ; 0208FEA4 d616d1e1
	add      r0, r0, r5, lsl #2       ; 0208FEA8 050180e0
	bl       Sub_020CA930             ; 0208FEAC 9fea00eb
.loc_0208FEB0:
	add      r0, sb, #1               ; 0208FEB0 010089e2
	lsl      r0, r0, #0x10            ; 0208FEB4 0008a0e1
	asr      sb, r0, #0x10            ; 0208FEB8 4098a0e1
	cmp      sb, #3                   ; 0208FEBC 030059e3
	blt      .loc_0208FDFC            ; 0208FEC0 cdffffba
.loc_0208FEC4:
	ldr      r4, [pc, #0x2dc]         ; 0208FEC4 dc429fe5
	add      r5, sp, #0x20            ; 0208FEC8 20508de2
	ldr      r0, [r4]                 ; 0208FECC 000094e5
	mov      r6, #0                   ; 0208FED0 0060a0e3
	ldr      r0, [r0, #0x1c]          ; 0208FED4 1c0090e5
	ldr      r0, [r0, #0x14]          ; 0208FED8 140090e5
	tst      r0, #0x100               ; 0208FEDC 010c10e3
	beq      .loc_0208FF98            ; 0208FEE0 2c00000a
	mov      sb, r6                   ; 0208FEE4 0690a0e1
.loc_0208FEE8:
	ldr      r0, [r4]                 ; 0208FEE8 000094e5
	ldr      r1, [r0, #0x1c]          ; 0208FEEC 1c1090e5
	add      r1, r1, sb, lsl #2       ; 0208FEF0 091181e0
	ldr      r1, [r1, #0x30]          ; 0208FEF4 301091e5
	cmp      r1, #0                   ; 0208FEF8 000051e3
	ble      .loc_0208FF84            ; 0208FEFC 200000da
	lsl      r1, sb, #5               ; 0208FF00 8912a0e1
	add      r2, r1, #0x28            ; 0208FF04 282081e2
	str      r2, [sp, #0x24]          ; 0208FF08 24208de5
	ldr      r1, [r0, #0x1c]          ; 0208FF0C 1c1090e5
	cmp      sb, #3                   ; 0208FF10 030059e3
	ldrsh    r1, [r1, #0x12]          ; 0208FF14 f211d1e1
	add      r7, sb, #0x15            ; 0208FF18 157089e2
	lsl      r1, r1, #3               ; 0208FF1C 8111a0e1
	add      r1, r1, #0x88            ; 0208FF20 881081e2
	str      r1, [sp, #0x28]          ; 0208FF24 28108de5
	addge    r1, r2, #8               ; 0208FF28 081082a2
	strge    r1, [sp, #0x24]          ; 0208FF2C 24108da5
	ldr      r2, [r0, #0x1c]          ; 0208FF30 1c2090e5
	str      r6, [sp]                 ; 0208FF34 00608de5
	str      r5, [sp, #4]             ; 0208FF38 04508de5
	ldrsh    r1, [r2, #0xe]           ; 0208FF3C fe10d2e1
	add      r0, r2, #0x364           ; 0208FF40 d90f82e2
	add      r0, r0, #0x800           ; 0208FF44 020b80e2
	add      r3, r1, sb               ; 0208FF48 093081e0
	add      r2, r2, sb, lsl #2       ; 0208FF4C 092182e0
	ldr      r1, [r2, #0x30]          ; 0208FF50 301092e5
	mov      r2, r8                   ; 0208FF54 0820a0e1
	add      r0, r0, r7, lsl #2       ; 0208FF58 070180e0
	and      r3, r3, #0xff            ; 0208FF5C ff3003e2
	bl       Sub_020CA7D4             ; 0208FF60 1bea00eb
	ldr      r0, [r4]                 ; 0208FF64 000094e5
	ldr      r0, [r0, #0x1c]          ; 0208FF68 1c0090e5
	add      r1, r0, sb               ; 0208FF6C 091080e0
	add      r0, r0, #0x364           ; 0208FF70 d90f80e2
	add      r0, r0, #0x800           ; 0208FF74 020b80e2
	ldrsb    r1, [r1, #0x7d]          ; 0208FF78 dd17d1e1
	add      r0, r0, r7, lsl #2       ; 0208FF7C 070180e0
	bl       Sub_020CA930             ; 0208FF80 6aea00eb
.loc_0208FF84:
	add      r0, sb, #1               ; 0208FF84 010089e2
	lsl      r0, r0, #0x10            ; 0208FF88 0008a0e1
	asr      sb, r0, #0x10            ; 0208FF8C 4098a0e1
	cmp      sb, #6                   ; 0208FF90 060059e3
	blt      .loc_0208FEE8            ; 0208FF94 d3ffffba
.loc_0208FF98:
	ldr      r5, [pc, #0x208]         ; 0208FF98 08529fe5
	add      r6, sp, #0x20            ; 0208FF9C 20608de2
	ldr      r0, [r5]                 ; 0208FFA0 000095e5
	mov      r7, #0                   ; 0208FFA4 0070a0e3
	ldr      r0, [r0, #0x1c]          ; 0208FFA8 1c0090e5
	ldr      r0, [r0, #0x14]          ; 0208FFAC 140090e5
	tst      r0, #0x200               ; 0208FFB0 020c10e3
	beq      .loc_02090064            ; 0208FFB4 2a00000a
	ldr      fp, [pc, #0x1fc]         ; 0208FFB8 fcb19fe5
	mov      sl, r7                   ; 0208FFBC 07a0a0e1
	mov      r4, #0x18                ; 0208FFC0 1840a0e3
.loc_0208FFC4:
	ldr      r0, [r5]                 ; 0208FFC4 000095e5
	ldr      r1, [r0, #0x1c]          ; 0208FFC8 1c1090e5
	add      r1, r1, sl               ; 0208FFCC 0a1081e0
	ldrsb    r1, [r1, #0x89]          ; 0208FFD0 d918d1e1
	cmp      r1, #0                   ; 0208FFD4 000051e3
	blt      .loc_02090050            ; 0208FFD8 1c0000ba
	mul      r1, sl, r4               ; 0208FFDC 9a0401e0
	add      r1, r1, #0x88            ; 0208FFE0 881081e2
	str      r1, [sp, #0x24]          ; 0208FFE4 24108de5
	ldr      r1, [r0, #0x1c]          ; 0208FFE8 1c1090e5
	add      sb, sl, #0xc             ; 0208FFEC 0c908ae2
	ldrsh    r3, [r1, #0x12]          ; 0208FFF0 f231d1e1
	mov      r1, fp                   ; 0208FFF4 0b10a0e1
	mov      r2, r8                   ; 0208FFF8 0820a0e1
	lsl      r3, r3, #3               ; 0208FFFC 8331a0e1
	add      r3, r3, #0x70            ; 02090000 703083e2
	str      r3, [sp, #0x28]          ; 02090004 28308de5
	ldr      r0, [r0, #0x1c]          ; 02090008 1c0090e5
	str      r7, [sp]                 ; 0209000C 00708de5
	str      r6, [sp, #4]             ; 02090010 04608de5
	ldrsh    r3, [r0, #0xe]           ; 02090014 fe30d0e1
	add      r0, r0, #0x364           ; 02090018 d90f80e2
	add      r0, r0, #0x800           ; 0209001C 020b80e2
	add      r3, r3, #4               ; 02090020 043083e2
	add      r0, r0, sb, lsl #2       ; 02090024 090180e0
	and      r3, r3, #0xff            ; 02090028 ff3003e2
	bl       Sub_020CA7D4             ; 0209002C e8e900eb
	ldr      r0, [r5]                 ; 02090030 000095e5
	ldr      r0, [r0, #0x1c]          ; 02090034 1c0090e5
	add      r1, r0, sl               ; 02090038 0a1080e0
	add      r0, r0, #0x364           ; 0209003C d90f80e2
	add      r0, r0, #0x800           ; 02090040 020b80e2
	ldrsb    r1, [r1, #0x89]          ; 02090044 d918d1e1
	add      r0, r0, sb, lsl #2       ; 02090048 090180e0
	bl       Sub_020CA930             ; 0209004C 37ea00eb
.loc_02090050:
	add      r0, sl, #1               ; 02090050 01008ae2
	lsl      r0, r0, #0x10            ; 02090054 0008a0e1
	asr      sl, r0, #0x10            ; 02090058 40a8a0e1
	cmp      sl, #4                   ; 0209005C 04005ae3
	blt      .loc_0208FFC4            ; 02090060 d7ffffba
.loc_02090064:
	ldr      r4, [pc, #0x13c]         ; 02090064 3c419fe5
	add      r5, sp, #0x20            ; 02090068 20508de2
	ldr      r0, [r4]                 ; 0209006C 000094e5
	mov      r6, #0                   ; 02090070 0060a0e3
	ldr      r0, [r0, #0x1c]          ; 02090074 1c0090e5
	ldr      r0, [r0, #0x14]          ; 02090078 140090e5
	tst      r0, #0x400               ; 0209007C 010b10e3
	addeq    sp, sp, #0x44            ; 02090080 44d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02090084 f08fbd08
	mov      sl, r6                   ; 02090088 06a0a0e1
	mov      sb, #0x48                ; 0209008C 4890a0e3
	add      fp, sp, #8               ; 02090090 08b08de2
.loc_02090094:
	ldr      r0, [r4]                 ; 02090094 000094e5
	str      sb, [sp, #0x24]          ; 02090098 24908de5
	ldr      r1, [r0, #0x1c]          ; 0209009C 1c1090e5
	add      r7, sl, #0x1b            ; 020900A0 1b708ae2
	ldrsh    r1, [r1, #0x12]          ; 020900A4 f211d1e1
	mov      r2, r8                   ; 020900A8 0820a0e1
	lsl      r1, r1, #3               ; 020900AC 8111a0e1
	add      r1, r1, #0x40            ; 020900B0 401081e2
	str      r1, [sp, #0x28]          ; 020900B4 28108de5
	ldr      r0, [r0, #0x1c]          ; 020900B8 1c0090e5
	str      r6, [sp]                 ; 020900BC 00608de5
	str      r5, [sp, #4]             ; 020900C0 04508de5
	ldrsh    r1, [r0, #0xe]           ; 020900C4 fe10d0e1
	add      r0, r0, #0x364           ; 020900C8 d90f80e2
	add      r0, r0, #0x800           ; 020900CC 020b80e2
	add      r3, r1, #1               ; 020900D0 013081e2
	ldr      r1, [fp, sl, lsl #2]     ; 020900D4 0a119be7
	add      r0, r0, r7, lsl #2       ; 020900D8 070180e0
	and      r3, r3, #0xff            ; 020900DC ff3003e2
	bl       Sub_020CA7D4             ; 020900E0 bbe900eb
	ldr      r0, [r4]                 ; 020900E4 000094e5
	ldr      r1, [r0, #0x1c]          ; 020900E8 1c1090e5
	ldrsb    r0, [r1, #0x7c]          ; 020900EC dc07d1e1
	cmp      r0, sl                   ; 020900F0 0a0050e1
	add      r0, r1, #0x364           ; 020900F4 d90f81e2
	add      r0, r0, #0x800           ; 020900F8 020b80e2
	bne      .loc_02090108            ; 020900FC 0100001a
	mov      r1, #1                   ; 02090100 0110a0e3
	b        .loc_0209010C            ; 02090104 000000ea
.loc_02090108:
	mov      r1, r6                   ; 02090108 0610a0e1
.loc_0209010C:
	add      r0, r0, r7, lsl #2       ; 0209010C 070180e0
	bl       UiObjSetFlag2            ; 02090110 13ea00eb
	add      r0, sl, #1               ; 02090114 01008ae2
	lsl      r0, r0, #0x10            ; 02090118 0008a0e1
	asr      sl, r0, #0x10            ; 0209011C 40a8a0e1
	cmp      sl, #6                   ; 02090120 06005ae3
	ldr      r7, [pc, #0x7c]          ; 02090124 7c709fe5
	mov      r3, #0                   ; 02090128 0030a0e3
	blt      .loc_02090094            ; 0209012C d8ffffba
	mov      r0, #0xb4                ; 02090130 b400a0e3
	str      r0, [sp, #0x24]          ; 02090134 24008de5
	ldr      r5, [r7]                 ; 02090138 005097e5
	add      r0, sp, #0x20            ; 0209013C 20008de2
	ldr      r1, [r5, #0x1c]          ; 02090140 1c1095e5
	mov      r2, r8                   ; 02090144 0820a0e1
	ldrsh    r4, [r1, #0x12]          ; 02090148 f241d1e1
	ldr      r1, [pc, #0x6c]          ; 0209014C 6c109fe5
	lsl      r4, r4, #3               ; 02090150 8441a0e1
	add      r4, r4, #0x2e            ; 02090154 2e4084e2
	str      r4, [sp, #0x28]          ; 02090158 28408de5
	ldr      r4, [r5, #0x1c]          ; 0209015C 1c4095e5
	str      r3, [sp]                 ; 02090160 00308de5
	str      r0, [sp, #4]             ; 02090164 04008de5
	ldrsh    r3, [r4, #0xe]           ; 02090168 fe30d4e1
	add      r0, r4, #0x368           ; 0209016C da0f84e2
	add      r0, r0, #0x800           ; 02090170 020b80e2
	and      r3, r3, #0xff            ; 02090174 ff3003e2
	bl       Sub_020CA7D4             ; 02090178 95e900eb
	ldr      r0, [r7]                 ; 0209017C 000097e5
	ldr      r0, [r0, #0x1c]          ; 02090180 1c0090e5
	ldrsh    r1, [r0, #0xe]           ; 02090184 fe10d0e1
	ldrb     r2, [r0, #0x7a]          ; 02090188 7a20d0e5
	ldrb     r3, [r0, #0x7b]          ; 0209018C 7b30d0e5
	ldr      r0, [r0]                 ; 02090190 000090e5
	and      r1, r1, #0xff            ; 02090194 ff1001e2
	bl       Sub_02090650             ; 02090198 2c0100eb
	add      sp, sp, #0x44            ; 0209019C 44d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020901A0 f08fbde8
	.word    0x02121E0C          ; 020901A4
	.word    0x02232738          ; 020901A8
	.word    0x00000B4A          ; 020901AC
	.word    0x00000B4B          ; 020901B0
	.word    0x00000B47          ; 020901B4
	.word    0x00000B48          ; 020901B8
	.word    0x000006C7          ; 020901BC
	.word    0x000006E8          ; 020901C0


Sub_020901C4::
; Uses multiply instructions
; arm at 0x020901C4, 0x2A8 bytes
; calls: ImageLoad, Sub_02087A48, Sub_020881FC, Sub_0208F7F0, Thunk_02088E5C, Sub_0209046C, Sub_020CA888
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020901C4 f8402de9
	sub      sp, sp, #0x48            ; 020901C8 48d04de2
	ldr      r4, [pc, #0x294]         ; 020901CC 94429fe5
	mov      r6, #0                   ; 020901D0 0060a0e3
	ldr      r3, [r4]                 ; 020901D4 003094e5
	cmp      r3, #0                   ; 020901D8 000053e3
	addeq    sp, sp, #0x48            ; 020901DC 48d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020901E0 f880bd08
	ldrsh    r0, [r3, #0x20]          ; 020901E4 f002d3e1
	cmp      r0, #0x64                ; 020901E8 640050e3
	beq      .loc_02090200            ; 020901EC 0300000a
	cmp      r0, #0xc8                ; 020901F0 c80050e3
	beq      .loc_02090428            ; 020901F4 8b00000a
	add      sp, sp, #0x48            ; 020901F8 48d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020901FC f880bde8
.loc_02090200:
	mov      r2, #0x11                ; 02090200 1120a0e3
	mov      r0, #0x14                ; 02090204 1400a0e3
	mov      r1, #0x20                ; 02090208 2010a0e3
	strh     r6, [sp, #0x10]          ; 0209020C b061cde1
	strh     r2, [sp, #0x12]          ; 02090210 b221cde1
	strh     r0, [sp, #0x16]          ; 02090214 b601cde1
	mov      r5, #0x37                ; 02090218 3750a0e3
	strh     r6, [sp, #0xc]           ; 0209021C bc60cde1
	strh     r1, [sp, #0x14]          ; 02090220 b411cde1
	ldr      r1, [r3, #0x1c]          ; 02090224 1c1093e5
	mov      r0, r5                   ; 02090228 0500a0e1
	ldrsh    r1, [r1, #0x12]          ; 0209022C f211d1e1
	strh     r1, [sp, #0xe]           ; 02090230 be10cde1
	bl       ImageLoad                ; 02090234 bbdfffeb
	ldr      r0, [r4]                 ; 02090238 000094e5
	add      r1, sp, #0x10            ; 0209023C 10108de2
	ldr      ip, [r0, #0x1c]          ; 02090240 1cc090e5
	add      r0, sp, #0xc             ; 02090244 0c008de2
	ldrsh    r7, [ip, #0xc]           ; 02090248 fc70dce1
	mov      r2, r5                   ; 0209024C 0520a0e1
	mov      r3, r6                   ; 02090250 0630a0e1
	and      r7, r7, #0xff            ; 02090254 ff7007e2
	str      r7, [sp]                 ; 02090258 00708de5
	str      r1, [sp, #4]             ; 0209025C 04108de5
	str      r0, [sp, #8]             ; 02090260 08008de5
	ldm      ip, {r0, r1}             ; 02090264 03009ce8
	bl       Sub_02087A48             ; 02090268 f6ddffeb
	mov      r0, r5                   ; 0209026C 0500a0e1
	bl       Sub_020881FC             ; 02090270 e1dfffeb
	bl       Sub_0208F7F0             ; 02090274 5dfdffeb
	ldr      r1, [r4]                 ; 02090278 001094e5
	ldrsb    r0, [r1, #0x22]          ; 0209027C d202d1e1
	cmp      r0, #0                   ; 02090280 000050e3
	bne      .loc_02090410            ; 02090284 6100001a
	ldr      r2, [r1, #0x1c]          ; 02090288 1c2091e5
	mov      r7, #1                   ; 0209028C 0170a0e3
	ldmib    r2, {r0, r1}             ; 02090290 030092e9
	cmp      r1, r0                   ; 02090294 000051e1
	ldr      r0, [r2]                 ; 02090298 000092e5
	ldr      r2, [r4]                 ; 0209029C 002094e5
	str      r0, [sp, #0x18]          ; 020902A0 18008de5
	ldr      r0, [r2, #0x1c]          ; 020902A4 1c0092e5
	moveq    r7, #0x40                ; 020902A8 4070a003
	ldr      r1, [r0, #8]             ; 020902AC 081090e5
	sub      r0, r6, #1               ; 020902B0 010046e2
	str      r0, [sp, #0x24]          ; 020902B4 24008de5
	str      r6, [sp, #0x20]          ; 020902B8 20608de5
	str      r1, [sp, #0x1c]          ; 020902BC 1c108de5
	ldr      r1, [r2, #0x1c]          ; 020902C0 1c1092e5
	mov      r0, #7                   ; 020902C4 0700a0e3
	ldrsh    r1, [r1, #0xc]           ; 020902C8 fc10d1e1
	mov      r5, #0xf                 ; 020902CC 0f50a0e3
	add      r1, r1, #1               ; 020902D0 011081e2
	and      r1, r1, #0xff            ; 020902D4 ff1001e2
	str      r1, [sp, #0x28]          ; 020902D8 28108de5
	str      r7, [sp, #0x34]          ; 020902DC 34708de5
	str      r0, [sp, #0x2c]          ; 020902E0 2c008de5
	ldr      r0, [r2, #0x1c]          ; 020902E4 1c0092e5
	ldr      r2, [r4]                 ; 020902E8 002094e5
	ldr      r1, [r0, #8]             ; 020902EC 081090e5
	ldr      r0, [r0, #4]             ; 020902F0 040090e5
	cmp      r1, r0                   ; 020902F4 000051e1
	moveq    r0, #1                   ; 020902F8 0100a003
	streq    r0, [sp, #0x30]          ; 020902FC 30008d05
	mov      r1, #0x1c                ; 02090300 1c10a0e3
	mov      r0, #2                   ; 02090304 0200a0e3
	strh     r1, [sp, #0x38]          ; 02090308 b813cde1
	strne    r6, [sp, #0x30]          ; 0209030C 30608d15
	strh     r5, [sp, #0x3a]          ; 02090310 ba53cde1
	strh     r0, [sp, #0x3c]          ; 02090314 bc03cde1
	ldr      r0, [r2, #0x1c]          ; 02090318 1c0092e5
	add      r1, sp, #0x18            ; 0209031C 18108de2
	ldrsh    r0, [r0, #0x12]          ; 02090320 f201d0e1
	add      r0, r0, #4               ; 02090324 040080e2
	strh     r6, [sp, #0x40]          ; 02090328 b064cde1
	strh     r0, [sp, #0x3e]          ; 0209032C be03cde1
	ldr      r0, [r2, #0x1c]          ; 02090330 1c0092e5
	add      r0, r0, #0x3e8           ; 02090334 fa0f80e2
	add      r0, r0, #0x800           ; 02090338 020b80e2
	bl       Thunk_02088E5C           ; 0209033C c6e2ffeb
	ldr      r0, [r4]                 ; 02090340 000094e5
	ldrsh    ip, [sp, #0x38]          ; 02090344 f8c3dde1
	ldr      r1, [r0, #0x1c]          ; 02090348 1c1090e5
	ldrsh    r3, [sp, #0x3a]          ; 0209034C fa33dde1
	ldr      r1, [r1]                 ; 02090350 001091e5
	sub      r2, r6, #1               ; 02090354 012046e2
	str      r1, [sp, #0x18]          ; 02090358 18108de5
	ldr      r1, [r0, #0x1c]          ; 0209035C 1c1090e5
	smulbb   ip, ip, r3               ; 02090360 8c036ce1
	ldr      r3, [r1, #8]             ; 02090364 083091e5
	lsl      r1, ip, #0x10            ; 02090368 0c18a0e1
	add      r1, r7, r1, lsr #16      ; 0209036C 211887e0
	str      r3, [sp, #0x1c]          ; 02090370 1c308de5
	lsl      r1, r1, #0x10            ; 02090374 0118a0e1
	lsr      r3, r1, #0x10            ; 02090378 2138a0e1
	str      r6, [sp, #0x20]          ; 0209037C 20608de5
	str      r2, [sp, #0x24]          ; 02090380 24208de5
	ldr      r2, [r0, #0x1c]          ; 02090384 1c2090e5
	mov      r1, #7                   ; 02090388 0710a0e3
	ldrsh    r2, [r2, #0xc]           ; 0209038C fc20d2e1
	add      r2, r2, #1               ; 02090390 012082e2
	and      r2, r2, #0xff            ; 02090394 ff2002e2
	str      r2, [sp, #0x28]          ; 02090398 28208de5
	str      r3, [sp, #0x34]          ; 0209039C 34308de5
	str      r1, [sp, #0x2c]          ; 020903A0 2c108de5
	ldr      r0, [r0, #0x1c]          ; 020903A4 1c0090e5
	mov      r3, #0x16                ; 020903A8 1630a0e3
	ldr      r1, [r0, #8]             ; 020903AC 081090e5
	ldr      r0, [r0, #4]             ; 020903B0 040090e5
	ldr      r2, [r4]                 ; 020903B4 002094e5
	cmp      r1, r0                   ; 020903B8 000051e1
	streq    r5, [sp, #0x30]          ; 020903BC 30508d05
	mov      r1, #2                   ; 020903C0 0210a0e3
	mov      r0, #4                   ; 020903C4 0400a0e3
	strh     r1, [sp, #0x3a]          ; 020903C8 ba13cde1
	strne    r6, [sp, #0x30]          ; 020903CC 30608d15
	strh     r3, [sp, #0x38]          ; 020903D0 b833cde1
	strh     r0, [sp, #0x3c]          ; 020903D4 bc03cde1
	ldr      r0, [r2, #0x1c]          ; 020903D8 1c0092e5
	add      r1, sp, #0x18            ; 020903DC 18108de2
	ldrsh    r0, [r0, #0x12]          ; 020903E0 f201d0e1
	add      r0, r0, #1               ; 020903E4 010080e2
	strh     r6, [sp, #0x40]          ; 020903E8 b064cde1
	strh     r0, [sp, #0x3e]          ; 020903EC be03cde1
	ldr      r0, [r2, #0x1c]          ; 020903F0 1c0092e5
	add      r0, r0, #0x38            ; 020903F4 380080e2
	add      r0, r0, #0xc00           ; 020903F8 030b80e2
	bl       Thunk_02088E5C           ; 020903FC 96e2ffeb
	ldr      r1, [r4]                 ; 02090400 001094e5
	ldrsb    r0, [r1, #0x22]          ; 02090404 d202d1e1
	add      r0, r0, #1               ; 02090408 010080e2
	strb     r0, [r1, #0x22]          ; 0209040C 2200c1e5
.loc_02090410:
	bl       Sub_0209046C             ; 02090410 150000eb
	ldr      r0, [r4]                 ; 02090414 000094e5
	mov      r1, #0xc8                ; 02090418 c810a0e3
	strh     r1, [r0, #0x20]          ; 0209041C b012c0e1
	add      sp, sp, #0x48            ; 02090420 48d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02090424 f880bde8
.loc_02090428:
	ldrsb    r0, [r3, #0x23]          ; 02090428 d302d3e1
	cmp      r0, #0                   ; 0209042C 000050e3
	addeq    sp, sp, #0x48            ; 02090430 48d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 02090434 f880bd08
	strb     r6, [r3, #0x23]          ; 02090438 2360c3e5
	bl       Sub_0209046C             ; 0209043C 0a0000eb
	ldr      r1, [r4]                 ; 02090440 001094e5
	mov      r0, r6                   ; 02090444 0600a0e1
	ldr      r2, [r1, #0x1c]          ; 02090448 1c2091e5
	mov      r1, #0x20                ; 0209044C 2010a0e3
	add      r2, r2, #0x364           ; 02090450 d92f82e2
	add      r2, r2, #0x800           ; 02090454 022b82e2
	bl       Sub_020CA888             ; 02090458 0ae900eb
	bl       Sub_0208F7F0             ; 0209045C e3fcffeb
	add      sp, sp, #0x48            ; 02090460 48d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02090464 f880bde8
	.word    0x02232738          ; 02090468


Sub_0209046C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0209046C, 0x1E4 bytes
; calls: CanvasClear, Memcpy_0201AD98, CanvasDrawText, CanvasUpload
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0209046C f8432de9
	sub      sp, sp, #8               ; 02090470 08d04de2
	ldr      r4, [pc, #0x1d0]         ; 02090474 d0419fe5
	ldr      r0, [r4]                 ; 02090478 000094e5
	ldr      r0, [r0, #0x1c]          ; 0209047C 1c0090e5
	add      r0, r0, #0x38            ; 02090480 380080e2
	add      r0, r0, #0xc00           ; 02090484 030b80e2
	bl       CanvasClear              ; 02090488 90e3ffeb
	ldr      r0, [r4]                 ; 0209048C 000094e5
	ldr      r0, [r0, #0x1c]          ; 02090490 1c0090e5
	add      r0, r0, #0x3e8           ; 02090494 fa0f80e2
	add      r0, r0, #0x800           ; 02090498 020b80e2
	bl       CanvasClear              ; 0209049C 8be3ffeb
	ldr      r0, [r4]                 ; 020904A0 000094e5
	ldr      r5, [pc, #0x1a0]         ; 020904A4 a0519fe5
	ldr      r1, [r0, #0x1c]          ; 020904A8 1c1090e5
	ldr      r0, [r1, #0x14]          ; 020904AC 140091e5
	tst      r0, #0x2000              ; 020904B0 020a10e3
	movne    r0, #0xb                 ; 020904B4 0b00a013
	moveq    r0, #7                   ; 020904B8 0700a003
	strb     r0, [r1, #0xc58]         ; 020904BC 580cc1e5
	ldr      r0, [r5]                 ; 020904C0 000095e5
	ldr      r4, [r0, #0x1c]          ; 020904C4 1c4090e5
	add      r0, r4, #0x98            ; 020904C8 980084e2
	bl       Memcpy_0201AD98          ; 020904CC 312afeeb
	mov      r8, #0                   ; 020904D0 0080a0e3
	ldr      r1, [r5]                 ; 020904D4 001095e5
	lsl      r0, r0, #1               ; 020904D8 8000a0e1
	ldr      r1, [r1, #0x1c]          ; 020904DC 1c1091e5
	mvn      r7, #0                   ; 020904E0 0070e0e3
	add      r6, r1, #0x38            ; 020904E4 386081e2
	rsb      r1, r0, #0x60            ; 020904E8 601060e2
	mov      r2, r8                   ; 020904EC 0820a0e1
	mov      r3, r8                   ; 020904F0 0830a0e1
	str      r7, [sp]                 ; 020904F4 00708de5
	add      r4, r4, #0x98            ; 020904F8 984084e2
	add      r0, r6, #0xc00           ; 020904FC 030b86e2
	str      r4, [sp, #4]             ; 02090500 04408de5
	bl       CanvasDrawText           ; 02090504 5ce3ffeb
	add      r0, r6, #0xc00           ; 02090508 030b86e2
	bl       CanvasUpload             ; 0209050C 64e3ffeb
	ldr      r0, [r5]                 ; 02090510 000095e5
	ldr      r0, [r0, #0x1c]          ; 02090514 1c0090e5
	ldr      r1, [r0, #0xabc]         ; 02090518 bc1a90e5
	cmp      r1, #0                   ; 0209051C 000051e3
	ble      .loc_020905A4            ; 02090520 1f0000da
	mov      r6, r8                   ; 02090524 0860a0e1
	mov      r4, #0x38                ; 02090528 3840a0e3
.loc_0209052C:
	add      r1, r0, r8               ; 0209052C 081080e0
	add      r1, r1, #0xa00           ; 02090530 0a1c81e2
	ldrsb    r1, [r1, #0x88]          ; 02090534 d818d1e1
	mov      r3, r6                   ; 02090538 0630a0e1
	lsl      r1, r1, #1               ; 0209053C 8110a0e1
	add      r1, r1, #7               ; 02090540 071081e2
	strb     r1, [r0, #0xc08]         ; 02090544 081cc0e5
	ldr      r0, [r5]                 ; 02090548 000095e5
	ldr      r2, [r0, #0x1c]          ; 0209054C 1c2090e5
	add      r0, r2, #0xc8            ; 02090550 c80082e2
	mla      r1, r8, r4, r0           ; 02090554 980421e0
	str      r7, [sp]                 ; 02090558 00708de5
	add      r0, r2, r8, lsl #1       ; 0209055C 880082e0
	add      sb, r2, #0x3e8           ; 02090560 fa9f82e2
	str      r1, [sp, #4]             ; 02090564 04108de5
	add      r0, r0, #0xa00           ; 02090568 0a0c80e2
	ldrsh    r1, [r0, #8]             ; 0209056C f810d0e1
	ldrsh    r2, [r0, #0x48]          ; 02090570 f824d0e1
	add      r0, sb, #0x800           ; 02090574 020b89e2
	bl       CanvasDrawText           ; 02090578 3fe3ffeb
	add      r0, sb, #0x800           ; 0209057C 020b89e2
	bl       CanvasUpload             ; 02090580 47e3ffeb
	ldr      r0, [r5]                 ; 02090584 000095e5
	add      r1, r8, #1               ; 02090588 011088e2
	ldr      r0, [r0, #0x1c]          ; 0209058C 1c0090e5
	lsl      r1, r1, #0x10            ; 02090590 0118a0e1
	ldr      r2, [r0, #0xabc]         ; 02090594 bc2a90e5
	asr      r8, r1, #0x10            ; 02090598 4188a0e1
	cmp      r2, r1, asr #16          ; 0209059C 410852e1
	bgt      .loc_0209052C            ; 020905A0 e1ffffca
.loc_020905A4:
	ldr      r1, [r0, #0xac0]         ; 020905A4 c01a90e5
	mov      r8, #0                   ; 020905A8 0080a0e3
	cmp      r1, #0                   ; 020905AC 000051e3
	addle    sp, sp, #8               ; 020905B0 08d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020905B4 f883bdd8
	ldr      r5, [pc, #0x8c]          ; 020905B8 8c509fe5
	mvn      r7, #0                   ; 020905BC 0070e0e3
	mov      r6, r8                   ; 020905C0 0860a0e1
	mov      r4, #0x90                ; 020905C4 9040a0e3
.loc_020905C8:
	add      r1, r0, r8               ; 020905C8 081080e0
	add      r1, r1, #0xa00           ; 020905CC 0a1c81e2
	ldrsb    r1, [r1, #0xb8]          ; 020905D0 d81bd1e1
	mov      r3, r6                   ; 020905D4 0630a0e1
	lsl      r1, r1, #1               ; 020905D8 8110a0e1
	add      r1, r1, #7               ; 020905DC 071081e2
	strb     r1, [r0, #0xc08]         ; 020905E0 081cc0e5
	ldr      r0, [r5]                 ; 020905E4 000095e5
	ldr      r2, [r0, #0x1c]          ; 020905E8 1c2090e5
	add      r0, r2, #0x3c8           ; 020905EC f20f82e2
	add      r0, r0, #0x400           ; 020905F0 010b80e2
	mla      r1, r8, r4, r0           ; 020905F4 980421e0
	str      r7, [sp]                 ; 020905F8 00708de5
	add      r0, r2, r8, lsl #1       ; 020905FC 880082e0
	add      sb, r2, #0x3e8           ; 02090600 fa9f82e2
	str      r1, [sp, #4]             ; 02090604 04108de5
	add      r0, r0, #0xa00           ; 02090608 0a0c80e2
	ldrsh    r1, [r0, #0xa8]          ; 0209060C f81ad0e1
	ldrsh    r2, [r0, #0xb0]          ; 02090610 f02bd0e1
	add      r0, sb, #0x800           ; 02090614 020b89e2
	bl       CanvasDrawText           ; 02090618 17e3ffeb
	add      r0, sb, #0x800           ; 0209061C 020b89e2
	bl       CanvasUpload             ; 02090620 1fe3ffeb
	ldr      r0, [r5]                 ; 02090624 000095e5
	add      r1, r8, #1               ; 02090628 011088e2
	ldr      r0, [r0, #0x1c]          ; 0209062C 1c0090e5
	lsl      r1, r1, #0x10            ; 02090630 0118a0e1
	ldr      r2, [r0, #0xac0]         ; 02090634 c02a90e5
	asr      r8, r1, #0x10            ; 02090638 4188a0e1
	cmp      r2, r1, asr #16          ; 0209063C 410852e1
	bgt      .loc_020905C8            ; 02090640 e0ffffca
	add      sp, sp, #8               ; 02090644 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02090648 f883bde8
	.word    0x02232738          ; 0209064C


Sub_02090650::
; Contains a loop
; arm at 0x02090650, 0xC8 bytes
; calls: MiCpuCopy8, Sub_0207F60C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02090650 f84f2de9
	sub      sp, sp, #0x10            ; 02090654 10d04de2
	; ptr 0x02121E00
	ldr      r4, [pc, #0xb4]          ; 02090658 b4409fe5
	mov      sl, r0                   ; 0209065C 00a0a0e1
	ldrh     r7, [r4]                 ; 02090660 b070d4e1
	ldrh     r5, [r4, #2]             ; 02090664 b250d4e1
	ldrh     r6, [r4, #4]             ; 02090668 b460d4e1
	strh     r7, [sp, #4]             ; 0209066C b470cde1
	strh     r5, [sp, #6]             ; 02090670 b650cde1
	ldrh     r5, [r4, #6]             ; 02090674 b650d4e1
	mov      sb, r1                   ; 02090678 0190a0e1
	add      fp, sp, #4               ; 0209067C 04b08de2
	strh     r6, [sp, #8]             ; 02090680 b860cde1
	strh     r5, [sp, #0xa]           ; 02090684 ba50cde1
	ldrh     r1, [r4, #8]             ; 02090688 b810d4e1
	ldrh     r0, [r4, #0xa]           ; 0209068C ba00d4e1
	mov      r8, r2                   ; 02090690 0280a0e1
	mov      r7, r3                   ; 02090694 0370a0e1
	strh     r1, [sp, #0xc]           ; 02090698 bc10cde1
	strh     r0, [sp, #0xe]           ; 0209069C be00cde1
	mov      r6, #0                   ; 020906A0 0060a0e3
	add      r4, sp, #0               ; 020906A4 00408de2
	mov      r5, #1                   ; 020906A8 0150a0e3
.loc_020906AC:
	tst      r8, r5, lsl r6           ; 020906AC 150618e1
	mov      r2, #4                   ; 020906B0 0420a0e3
	beq      .loc_020906D0            ; 020906B4 0500000a
	cmp      r7, #0                   ; 020906B8 000057e3
	beq      .loc_020906C8            ; 020906BC 0100000a
	add      r0, sp, #8               ; 020906C0 08008de2
	b        .loc_020906D4            ; 020906C4 020000ea
.loc_020906C8:
	mov      r0, fp                   ; 020906C8 0b00a0e1
	b        .loc_020906D4            ; 020906CC 000000ea
.loc_020906D0:
	add      r0, sp, #0xc             ; 020906D0 0c008de2
.loc_020906D4:
	mov      r1, r4                   ; 020906D4 0410a0e1
	bl       MiCpuCopy8               ; 020906D8 88defdeb
	lsl      r1, r6, #1               ; 020906DC 8610a0e1
	add      r1, r1, #6               ; 020906E0 061081e2
	mov      r0, sl                   ; 020906E4 0a00a0e1
	add      r1, r1, sb, lsl #4       ; 020906E8 091281e0
	mov      r2, #2                   ; 020906EC 0220a0e3
	mov      r3, r4                   ; 020906F0 0430a0e1
	bl       Sub_0207F60C             ; 020906F4 c4bbffeb
	add      r0, r6, #1               ; 020906F8 010086e2
	lsl      r0, r0, #0x10            ; 020906FC 0008a0e1
	asr      r6, r0, #0x10            ; 02090700 4068a0e1
	cmp      r6, #5                   ; 02090704 050056e3
	blt      .loc_020906AC            ; 02090708 e7ffffba
	add      sp, sp, #0x10            ; 0209070C 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02090710 f88fbde8
	.word    0x02121E00          ; 02090714


Sub_02090718::
; Contains a loop
; arm at 0x02090718, 0x10C bytes
; calls: MiCpuCopy8
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02090718 f8412de9
	sub      sp, sp, #4               ; 0209071C 04d04de2
	; ptr 0x02121DFC
	ldr      r3, [pc, #0x104]         ; 02090720 04319fe5
	add      r4, sp, #0               ; 02090724 00408de2
	ldrb     r6, [r3]                 ; 02090728 0060d3e5
	ldrb     r5, [r3, #1]             ; 0209072C 0150d3e5
	mov      r7, r0                   ; 02090730 0070a0e1
	strb     r6, [sp]                 ; 02090734 0060cde5
	strb     r5, [sp, #1]             ; 02090738 0150cde5
	ldrb     r3, [r3, #2]             ; 0209073C 0230d3e5
	mov      r8, #3                   ; 02090740 0380a0e3
	mov      r5, r2                   ; 02090744 0250a0e1
	mov      r0, r4                   ; 02090748 0400a0e1
	mov      r2, r8                   ; 0209074C 0820a0e1
	mov      r6, r1                   ; 02090750 0160a0e1
	strb     r3, [sp, #2]             ; 02090754 0230cde5
	bl       MiCpuCopy8               ; 02090758 68defdeb
	mov      r0, r4                   ; 0209075C 0400a0e1
	mov      r1, r5                   ; 02090760 0510a0e1
	mov      r2, r8                   ; 02090764 0820a0e1
	bl       MiCpuCopy8               ; 02090768 64defdeb
	mov      r8, #0                   ; 0209076C 0080a0e3
	mov      r0, r8                   ; 02090770 0800a0e1
	mov      ip, r8                   ; 02090774 08c0a0e1
.loc_02090778:
	ldrsb    r4, [r7, ip]             ; 02090778 dc4097e1
	cmp      r4, #0                   ; 0209077C 000054e3
	addeq    sp, sp, #4               ; 02090780 04d08d02
	strbeq   r4, [r6, r0]             ; 02090784 0040c607
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02090788 f881bd08
	cmp      r4, #0xa                 ; 0209078C 0a0054e3
	bne      .loc_020907CC            ; 02090790 0d00001a
	add      r1, r8, #1               ; 02090794 011088e2
	lsl      r2, r1, #0x10            ; 02090798 0128a0e1
	add      r3, ip, #1               ; 0209079C 01308ce2
	asr      r8, r2, #0x10            ; 020907A0 4288a0e1
	lsl      r1, r3, #0x10            ; 020907A4 0318a0e1
	cmp      r8, #2                   ; 020907A8 020058e3
	strb     r4, [r6, r0]             ; 020907AC 0040c6e7
	moveq    r3, #0                   ; 020907B0 0030a003
	asr      ip, r1, #0x10            ; 020907B4 41c8a0e1
	strbeq   r3, [r6, r0]             ; 020907B8 0030c607
	beq      .loc_020907F0            ; 020907BC 0b00000a
	add      r0, r0, #1               ; 020907C0 010080e2
	lsl      r0, r0, #0x10            ; 020907C4 0008a0e1
	asr      r0, r0, #0x10            ; 020907C8 4008a0e1
.loc_020907CC:
	ldrsb    r3, [r7, ip]             ; 020907CC dc3097e1
	add      r1, ip, #1               ; 020907D0 01108ce2
	add      r2, r0, #1               ; 020907D4 012080e2
	lsl      r1, r1, #0x10            ; 020907D8 0118a0e1
	lsl      r2, r2, #0x10            ; 020907DC 0228a0e1
	strb     r3, [r6, r0]             ; 020907E0 0030c6e7
	asr      ip, r1, #0x10            ; 020907E4 41c8a0e1
	asr      r0, r2, #0x10            ; 020907E8 4208a0e1
	b        .loc_02090778            ; 020907EC e1ffffea
.loc_020907F0:
	ldrsb    r2, [r7, ip]             ; 020907F0 dc2097e1
	cmp      r2, #0                   ; 020907F4 000052e3
	addeq    sp, sp, #4               ; 020907F8 04d08d02
	strbeq   r2, [r5, r3]             ; 020907FC 0320c507
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02090800 f881bd08
	add      r0, ip, #1               ; 02090804 01008ce2
	add      r1, r3, #1               ; 02090808 011083e2
	lsl      r0, r0, #0x10            ; 0209080C 0008a0e1
	lsl      r1, r1, #0x10            ; 02090810 0118a0e1
	strb     r2, [r5, r3]             ; 02090814 0320c5e7
	asr      ip, r0, #0x10            ; 02090818 40c8a0e1
	asr      r3, r1, #0x10            ; 0209081C 4138a0e1
	b        .loc_020907F0            ; 02090820 f2ffffea


Sub_02090824::
; General logic (not yet identified)
; arm at 0x02090824, 0xC bytes
; called from 0 known site(s)
	.arm
	add      sp, sp, #4               ; 02090824 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02090828 f881bde8
	.word    0x02121DFC          ; 0209082C


Sub_02090830::
; Contains a loop
; arm at 0x02090830, 0x6A8 bytes
; calls: MiCpuFill8, Sub_0208F35C, MsgSetupPack4, Sub_0208F584, ItemGetRecord, MsgGetStringBank7, Sub_0208F448, Format_0210659C ...
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02090830 f04f2de9
	sub      sp, sp, #0xfc            ; 02090834 fcd04de2
	ldr      r7, [pc, #0x680]         ; 02090838 80769fe5
	movs     r6, r0                   ; 0209083C 0060b0e1
	mov      r5, r1                   ; 02090840 0150a0e1
	mov      r4, #0                   ; 02090844 0040a0e3
	addmi    sp, sp, #0xfc            ; 02090848 fcd08d42
	popmi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0209084C f08fbd48
	add      r0, sp, #0x84            ; 02090850 84008de2
	mov      r1, r4                   ; 02090854 0410a0e1
	mov      r2, #0x78                ; 02090858 7820a0e3
	bl       MiCpuFill8               ; 0209085C c9ddfdeb
	bl       Sub_0208F35C             ; 02090860 bdfaffeb
	ldr      r0, [r7]                 ; 02090864 000097e5
	mov      r1, r4                   ; 02090868 0410a0e1
	ldr      r0, [r0, #0x24]          ; 0209086C 240090e5
	bl       MsgSetupPack4            ; 02090870 37d701eb
	cmp      r5, #1                   ; 02090874 010055e3
	bgt      .loc_02090888            ; 02090878 020000ca
	ldr      r1, [r7]                 ; 0209087C 001097e5
	mov      r0, #0x27                ; 02090880 2700a0e3
	b        .loc_020908AC            ; 02090884 080000ea
.loc_02090888:
	cmp      r5, #2                   ; 02090888 020055e3
	bne      .loc_0209089C            ; 0209088C 0200001a
	ldr      r1, [r7]                 ; 02090890 001097e5
	mov      r0, #0x32                ; 02090894 3200a0e3
	b        .loc_020908AC            ; 02090898 030000ea
.loc_0209089C:
	cmp      r5, #3                   ; 0209089C 030055e3
	bne      .loc_020908B8            ; 020908A0 0400001a
	ldr      r1, [r7]                 ; 020908A4 001097e5
	mov      r0, #0x3a                ; 020908A8 3a00a0e3
.loc_020908AC:
	ldr      r1, [r1, #0x1c]          ; 020908AC 1c1091e5
	add      r1, r1, #0x98            ; 020908B0 981081e2
	bl       Sub_0208F584             ; 020908B4 32fbffeb
.loc_020908B8:
	mov      r0, r6                   ; 020908B8 0600a0e1
	bl       ItemGetRecord            ; 020908BC 087000eb
	ldrsh    r0, [r0, #4]             ; 020908C0 f400d0e1
	bl       MsgGetStringBank7        ; 020908C4 ead601eb
	mov      r3, r0                   ; 020908C8 0030a0e1
	mov      r1, r4                   ; 020908CC 0410a0e1
	mov      r0, #0x12                ; 020908D0 1200a0e3
	mov      r2, r4                   ; 020908D4 0420a0e1
	bl       Sub_0208F448             ; 020908D8 dafaffeb
	mov      r0, r6                   ; 020908DC 0600a0e1
	bl       ItemGetRecord            ; 020908E0 ff6f00eb
	ldr      r1, [r7]                 ; 020908E4 001097e5
	mov      r2, r0                   ; 020908E8 0020a0e1
	ldr      r0, [r1, #0x24]          ; 020908EC 240091e5
	ldrsh    r1, [r2, #6]             ; 020908F0 f610d2e1
	bl       Format_0210659C          ; 020908F4 28d701eb
	add      r7, sp, #0x44            ; 020908F8 44708de2
	add      r8, sp, #4               ; 020908FC 04808de2
	mov      r1, r7                   ; 02090900 0710a0e1
	mov      r2, r8                   ; 02090904 0820a0e1
	bl       Sub_02090718             ; 02090908 82ffffeb
	mov      r3, r7                   ; 0209090C 0730a0e1
	mov      r7, #0x20                ; 02090910 2070a0e3
	mov      r0, r4                   ; 02090914 0400a0e1
	mov      r1, r7                   ; 02090918 0710a0e1
	mov      r2, r4                   ; 0209091C 0420a0e1
	bl       Sub_0208F4E4             ; 02090920 effaffeb
	mov      r1, r7                   ; 02090924 0710a0e1
	mov      r3, r8                   ; 02090928 0830a0e1
	mov      r0, #0x70                ; 0209092C 7000a0e3
	mov      r2, r4                   ; 02090930 0420a0e1
	bl       Sub_0208F4E4             ; 02090934 eafaffeb
	mov      r0, r6                   ; 02090938 0600a0e1
	bl       ItemGetRecord            ; 0209093C e86f00eb
	ldr      r1, [r0, #0xc]           ; 02090940 0c1090e5
	mov      r0, r6                   ; 02090944 0600a0e1
	ldrh     r1, [r1]                 ; 02090948 b010d1e1
	strb     r1, [sp, #0xdc]          ; 0209094C dc10cde5
	bl       ItemGetRecord            ; 02090950 e36f00eb
	ldrsb    r1, [r0, #2]             ; 02090954 d210d0e1
	mov      r0, r6                   ; 02090958 0600a0e1
	strb     r1, [sp, #0xdd]          ; 0209095C dd10cde5
	bl       ItemGetRecord            ; 02090960 df6f00eb
	ldr      r0, [r0, #8]             ; 02090964 080090e5
	cmp      r5, #0                   ; 02090968 000055e3
	str      r0, [sp, #0xb4]          ; 0209096C b4008de5
	addne    r0, r0, r0, lsr #31      ; 02090970 a00f8010
	asrne    r0, r0, #1               ; 02090974 c000a011
	strne    r0, [sp, #0xb4]          ; 02090978 b4008d15
	cmp      r5, #0                   ; 0209097C 000055e3
	ldr      r7, [pc, #0x538]         ; 02090980 38759fe5
	bne      .loc_0209099C            ; 02090984 0400001a
	mov      r0, r6                   ; 02090988 0600a0e1
	bl       ItemGetRecord            ; 0209098C d46f00eb
	ldr      r0, [r0, #8]             ; 02090990 080090e5
	str      r0, [sp, #0xb4]          ; 02090994 b4008de5
	b        .loc_02090A64            ; 02090998 310000ea
.loc_0209099C:
	cmp      r5, #1                   ; 0209099C 010055e3
	bne      .loc_02090A64            ; 020909A0 2f00001a
	mov      r0, r6                   ; 020909A4 0600a0e1
	bl       ItemGetRecord            ; 020909A8 cd6f00eb
	ldr      r0, [r0, #8]             ; 020909AC 080090e5
	lsr      r0, r0, #1               ; 020909B0 a000a0e1
	str      r0, [sp, #0xb4]          ; 020909B4 b4008de5
	ldr      r1, [r7]                 ; 020909B8 001097e5
	mov      r0, #0xa                 ; 020909BC 0a00a0e3
	ldr      r1, [r1, #0x1c]          ; 020909C0 1c1091e5
	add      r1, r1, #0x2c4           ; 020909C4 b11f81e2
	add      r1, r1, #0x800           ; 020909C8 021b81e2
	bl       Sub_0208F584             ; 020909CC ecfaffeb
	ldr      r1, [r7]                 ; 020909D0 001097e5
	mov      r8, #0x10                ; 020909D4 1080a0e3
	ldr      r1, [r1, #0x1c]          ; 020909D8 1c1091e5
	mov      r0, #0x60                ; 020909DC 6000a0e3
	add      r1, r1, #0x2c4           ; 020909E0 b11f81e2
	add      r3, r1, #0x800           ; 020909E4 023b81e2
	mov      r1, r8                   ; 020909E8 0810a0e1
	mov      r2, #2                   ; 020909EC 0220a0e3
	bl       Sub_0208F448             ; 020909F0 94faffeb
	mov      r0, r6                   ; 020909F4 0600a0e1
	bl       ItemGetRecord            ; 020909F8 b96f00eb
	str      r4, [sp]                 ; 020909FC 00408de5
	ldr      r3, [r7]                 ; 02090A00 003097e5
	ldr      r0, [r0, #8]             ; 02090A04 080090e5
	ldr      r3, [r3, #0x1c]          ; 02090A08 1c3093e5
	lsr      r0, r0, #1               ; 02090A0C a000a0e1
	add      r3, r3, #0x354           ; 02090A10 d53f83e2
	mov      r2, #6                   ; 02090A14 0620a0e3
	asr      r1, r0, #0x1f            ; 02090A18 c01fa0e1
	add      r3, r3, #0x800           ; 02090A1C 023b83e2
	bl       NumberToText             ; 02090A20 e45100eb
	ldr      r0, [r7]                 ; 02090A24 000097e5
	; ptr 0x021528F8
	ldr      r1, [pc, #0x494]         ; 02090A28 94149fe5
	ldr      r2, [r0, #0x1c]          ; 02090A2C 1c2090e5
	add      r0, r2, #0x2c4           ; 02090A30 b10f82e2
	add      r2, r2, #0x354           ; 02090A34 d52f82e2
	add      r0, r0, #0x800           ; 02090A38 020b80e2
	add      r2, r2, #0x800           ; 02090A3C 022b82e2
	bl       Sprintf                  ; 02090A40 5937feeb
	ldr      r3, [r7]                 ; 02090A44 003097e5
	mov      r1, r8                   ; 02090A48 0810a0e1
	ldr      r3, [r3, #0x1c]          ; 02090A4C 1c3093e5
	mov      r2, r4                   ; 02090A50 0420a0e1
	add      r3, r3, #0x2c4           ; 02090A54 b13f83e2
	mov      r0, #0xa0                ; 02090A58 a000a0e3
	add      r3, r3, #0x800           ; 02090A5C 023b83e2
	bl       Sub_0208F448             ; 02090A60 78faffeb
.loc_02090A64:
	cmp      r5, #0                   ; 02090A64 000055e3
	ldr      r7, [pc, #0x450]         ; 02090A68 50749fe5
	bne      .loc_02090BC8            ; 02090A6C 5500001a
	ldr      r1, [r7]                 ; 02090A70 001097e5
	mov      r0, #0xc                 ; 02090A74 0c00a0e3
	ldr      r1, [r1, #0x1c]          ; 02090A78 1c1091e5
	add      r1, r1, #0x2c4           ; 02090A7C b11f81e2
	add      r1, r1, #0x800           ; 02090A80 021b81e2
	bl       Sub_0208F584             ; 02090A84 befaffeb
	ldr      r0, [r7]                 ; 02090A88 000097e5
	mov      sb, #0x10                ; 02090A8C 1090a0e3
	ldr      r0, [r0, #0x1c]          ; 02090A90 1c0090e5
	mov      r8, #2                   ; 02090A94 0280a0e3
	add      r0, r0, #0x2c4           ; 02090A98 b10f80e2
	add      r3, r0, #0x800           ; 02090A9C 023b80e2
	mov      r1, sb                   ; 02090AA0 0910a0e1
	mov      r2, r8                   ; 02090AA4 0820a0e1
	mov      r0, #0x58                ; 02090AA8 5800a0e3
	bl       Sub_0208F448             ; 02090AAC 65faffeb
	mov      r0, r6                   ; 02090AB0 0600a0e1
	bl       InventoryGetCountB       ; 02090AB4 407200eb
	mov      sl, r0                   ; 02090AB8 00a0a0e1
	mov      r0, r6                   ; 02090ABC 0600a0e1
	bl       ItemCountEquipped        ; 02090AC0 757200eb
	str      r4, [sp]                 ; 02090AC4 00408de5
	ldr      r3, [r7]                 ; 02090AC8 003097e5
	sub      r0, sl, r0               ; 02090ACC 00004ae0
	ldr      r3, [r3, #0x1c]          ; 02090AD0 1c3093e5
	asr      r1, r0, #0x1f            ; 02090AD4 c01fa0e1
	add      r3, r3, #0x354           ; 02090AD8 d53f83e2
	mov      r2, r8                   ; 02090ADC 0820a0e1
	add      r3, r3, #0x800           ; 02090AE0 023b83e2
	bl       NumberToText             ; 02090AE4 b35100eb
	ldr      r0, [r7]                 ; 02090AE8 000097e5
	; ptr 0x02152900
	ldr      r1, [pc, #0x3d4]         ; 02090AEC d4139fe5
	ldr      r2, [r0, #0x1c]          ; 02090AF0 1c2090e5
	add      r0, r2, #0x2c4           ; 02090AF4 b10f82e2
	add      r2, r2, #0x354           ; 02090AF8 d52f82e2
	add      r0, r0, #0x800           ; 02090AFC 020b80e2
	add      r2, r2, #0x800           ; 02090B00 022b82e2
	bl       Sprintf                  ; 02090B04 2837feeb
	ldr      r3, [r7]                 ; 02090B08 003097e5
	mov      r0, #0x84                ; 02090B0C 8400a0e3
	ldr      r3, [r3, #0x1c]          ; 02090B10 1c3093e5
	mov      r1, sb                   ; 02090B14 0910a0e1
	add      r3, r3, #0x2c4           ; 02090B18 b13f83e2
	mov      r2, r4                   ; 02090B1C 0420a0e1
	add      r3, r3, #0x800           ; 02090B20 023b83e2
	bl       Sub_0208F448             ; 02090B24 47faffeb
	ldr      r1, [r7]                 ; 02090B28 001097e5
	mov      r0, #0xd                 ; 02090B2C 0d00a0e3
	ldr      r1, [r1, #0x1c]          ; 02090B30 1c1091e5
	add      r1, r1, #0x2c4           ; 02090B34 b11f81e2
	add      r1, r1, #0x800           ; 02090B38 021b81e2
	bl       Sub_0208F584             ; 02090B3C 90faffeb
	ldr      r3, [r7]                 ; 02090B40 003097e5
	mov      r0, #0xa0                ; 02090B44 a000a0e3
	ldr      r3, [r3, #0x1c]          ; 02090B48 1c3093e5
	mov      r1, sb                   ; 02090B4C 0910a0e1
	add      r3, r3, #0x2c4           ; 02090B50 b13f83e2
	mov      r2, r8                   ; 02090B54 0820a0e1
	add      r3, r3, #0x800           ; 02090B58 023b83e2
	bl       Sub_0208F448             ; 02090B5C 39faffeb
	mov      r0, r6                   ; 02090B60 0600a0e1
	bl       InventoryGetCountB       ; 02090B64 147200eb
	str      r4, [sp]                 ; 02090B68 00408de5
	ldr      r3, [r7]                 ; 02090B6C 003097e5
	mov      r2, r8                   ; 02090B70 0820a0e1
	ldr      r3, [r3, #0x1c]          ; 02090B74 1c3093e5
	asr      r1, r0, #0x1f            ; 02090B78 c01fa0e1
	add      r3, r3, #0x354           ; 02090B7C d53f83e2
	add      r3, r3, #0x800           ; 02090B80 023b83e2
	bl       NumberToText             ; 02090B84 8b5100eb
	ldr      r0, [r7]                 ; 02090B88 000097e5
	; ptr 0x02152908
	ldr      r1, [pc, #0x338]         ; 02090B8C 38139fe5
	ldr      r2, [r0, #0x1c]          ; 02090B90 1c2090e5
	add      r0, r2, #0x2c4           ; 02090B94 b10f82e2
	add      r2, r2, #0x354           ; 02090B98 d52f82e2
	add      r0, r0, #0x800           ; 02090B9C 020b80e2
	add      r2, r2, #0x800           ; 02090BA0 022b82e2
	bl       Sprintf                  ; 02090BA4 0037feeb
	ldr      r3, [r7]                 ; 02090BA8 003097e5
	mov      r1, sb                   ; 02090BAC 0910a0e1
	ldr      r3, [r3, #0x1c]          ; 02090BB0 1c3093e5
	mov      r2, r4                   ; 02090BB4 0420a0e1
	add      r3, r3, #0x2c4           ; 02090BB8 b13f83e2
	mov      r0, #0xc8                ; 02090BBC c800a0e3
	add      r3, r3, #0x800           ; 02090BC0 023b83e2
	bl       Sub_0208F448             ; 02090BC4 1ffaffeb
.loc_02090BC8:
	mov      r0, r6                   ; 02090BC8 0600a0e1
	add      r6, sp, #0x84            ; 02090BCC 84608de2
	ldr      r4, [pc, #0x2e8]         ; 02090BD0 e8429fe5
	add      r7, sp, #0xd8            ; 02090BD4 d8708de2
	mov      r8, #0                   ; 02090BD8 0080a0e3
	bl       ItemGetRecord            ; 02090BDC 406f00eb
	ldr      r1, [r0, #0xc]           ; 02090BE0 0c1090e5
	ldr      r0, [pc, #0x2e4]         ; 02090BE4 e4029fe5
	ldrh     sl, [r1, #2]             ; 02090BE8 b2a0d1e1
	cmp      sl, r0                   ; 02090BEC 00005ae1
	sub      r0, r0, #0x200           ; 02090BF0 020c40e2
	bne      .loc_02090C10            ; 02090BF4 0500001a
	strb     r0, [sp, #0xdb]          ; 02090BF8 db00cde5
	ldrsb    r0, [sp, #0xdb]          ; 02090BFC db0ddde1
	strb     r0, [sp, #0xda]          ; 02090C00 da00cde5
	strb     r0, [sp, #0xd9]          ; 02090C04 d900cde5
	strb     r0, [sp, #0xd8]          ; 02090C08 d800cde5
	b        .loc_02090CF0            ; 02090C0C 370000ea
.loc_02090C10:
	strb     r0, [sp, #0xdb]          ; 02090C10 db00cde5
	ldrsb    r1, [sp, #0xdb]          ; 02090C14 db1ddde1
	mov      r0, r8                   ; 02090C18 0800a0e1
	tst      sl, #1                   ; 02090C1C 01001ae3
	addne    r0, r8, #1               ; 02090C20 01008812
	lslne    r0, r0, #0x10            ; 02090C24 0008a011
	strb     r1, [sp, #0xd8]          ; 02090C28 d810cde5
	lsrne    r0, r0, #0x10            ; 02090C2C 2008a011
	strbne   r8, [sp, #0xd8]          ; 02090C30 d880cd15
	tst      sl, #2                   ; 02090C34 02001ae3
	strb     r1, [sp, #0xda]          ; 02090C38 da10cde5
	strb     r1, [sp, #0xd9]          ; 02090C3C d910cde5
	addne    r1, r0, #1               ; 02090C40 01108012
	movne    r2, #1                   ; 02090C44 0120a013
	lslne    r1, r1, #0x10            ; 02090C48 0118a011
	strbne   r2, [r7, r0]             ; 02090C4C 0020c717
	lsrne    r0, r1, #0x10            ; 02090C50 2108a011
	tst      sl, #4                   ; 02090C54 04001ae3
	addne    r1, r0, #1               ; 02090C58 01108012
	movne    r2, #2                   ; 02090C5C 0220a013
	lslne    r1, r1, #0x10            ; 02090C60 0118a011
	strbne   r2, [r7, r0]             ; 02090C64 0020c717
	lsrne    r0, r1, #0x10            ; 02090C68 2108a011
	tst      sl, #8                   ; 02090C6C 08001ae3
	addne    r1, r0, #1               ; 02090C70 01108012
	movne    r2, #3                   ; 02090C74 0320a013
	lslne    r1, r1, #0x10            ; 02090C78 0118a011
	strbne   r2, [r7, r0]             ; 02090C7C 0020c717
	lsrne    r0, r1, #0x10            ; 02090C80 2108a011
	tst      sl, #0x10                ; 02090C84 10001ae3
	addne    r1, r0, #1               ; 02090C88 01108012
	movne    r2, #4                   ; 02090C8C 0420a013
	lslne    r1, r1, #0x10            ; 02090C90 0118a011
	strbne   r2, [r7, r0]             ; 02090C94 0020c717
	lsrne    r0, r1, #0x10            ; 02090C98 2108a011
	tst      sl, #0x20                ; 02090C9C 20001ae3
	addne    r1, r0, #1               ; 02090CA0 01108012
	movne    r2, #5                   ; 02090CA4 0520a013
	lslne    r1, r1, #0x10            ; 02090CA8 0118a011
	strbne   r2, [r7, r0]             ; 02090CAC 0020c717
	lsrne    r0, r1, #0x10            ; 02090CB0 2108a011
	tst      sl, #0x40                ; 02090CB4 40001ae3
	addne    r1, r0, #1               ; 02090CB8 01108012
	movne    r2, #6                   ; 02090CBC 0620a013
	lslne    r1, r1, #0x10            ; 02090CC0 0118a011
	strbne   r2, [r7, r0]             ; 02090CC4 0020c717
	lsrne    r0, r1, #0x10            ; 02090CC8 2108a011
	tst      sl, #0x80                ; 02090CCC 80001ae3
	addne    r1, r0, #1               ; 02090CD0 01108012
	movne    r2, #7                   ; 02090CD4 0720a013
	lslne    r1, r1, #0x10            ; 02090CD8 0118a011
	strbne   r2, [r7, r0]             ; 02090CDC 0020c717
	lsrne    r0, r1, #0x10            ; 02090CE0 2108a011
	tst      sl, #0x100               ; 02090CE4 010c1ae3
	movne    r1, #8                   ; 02090CE8 0810a013
	strbne   r1, [r7, r0]             ; 02090CEC 0010c717
.loc_02090CF0:
	ldr      r1, [r4]                 ; 02090CF0 001094e5
	mov      r0, #0xe                 ; 02090CF4 0e00a0e3
	ldr      r1, [r1, #0x1c]          ; 02090CF8 1c1091e5
	add      r1, r1, #0x2c4           ; 02090CFC b11f81e2
	add      r1, r1, #0x800           ; 02090D00 021b81e2
	bl       Sub_0208F584             ; 02090D04 1efaffeb
	ldr      r0, [r4]                 ; 02090D08 000094e5
	mov      r1, r8                   ; 02090D0C 0810a0e1
	ldr      r0, [r0, #0x1c]          ; 02090D10 1c0090e5
	mov      r2, #2                   ; 02090D14 0220a0e3
	add      r0, r0, #0x2c4           ; 02090D18 b10f80e2
	add      r3, r0, #0x800           ; 02090D1C 023b80e2
	mov      r0, #0x65                ; 02090D20 6500a0e3
	bl       Sub_0208F448             ; 02090D24 c7f9ffeb
	ldrsb    r0, [sp, #0xd8]          ; 02090D28 d80ddde1
	cmp      r0, #0                   ; 02090D2C 000050e3
	bge      .loc_02090D6C            ; 02090D30 0d0000aa
	ldr      r1, [r4]                 ; 02090D34 001094e5
	mov      r0, #0xf                 ; 02090D38 0f00a0e3
	ldr      r1, [r1, #0x1c]          ; 02090D3C 1c1091e5
	add      r1, r1, #0x2c4           ; 02090D40 b11f81e2
	add      r1, r1, #0x800           ; 02090D44 021b81e2
	bl       Sub_0208F584             ; 02090D48 0dfaffeb
	ldr      r0, [r4]                 ; 02090D4C 000094e5
	mov      r1, r8                   ; 02090D50 0810a0e1
	ldr      r0, [r0, #0x1c]          ; 02090D54 1c0090e5
	mov      r2, r8                   ; 02090D58 0820a0e1
	add      r0, r0, #0x2c4           ; 02090D5C b10f80e2
	add      r3, r0, #0x800           ; 02090D60 023b80e2
	mov      r0, #0x98                ; 02090D64 9800a0e3
	bl       Sub_0208F448             ; 02090D68 b6f9ffeb
.loc_02090D6C:
	mov      r4, #0                   ; 02090D6C 0040a0e3
	mvn      r0, #0                   ; 02090D70 0000e0e3
	mov      sb, r4                   ; 02090D74 0490a0e1
.loc_02090D78:
	add      r1, r4, #1               ; 02090D78 011084e2
	add      r3, r6, r4, lsl #2       ; 02090D7C 043186e0
	lsl      r1, r1, #0x10            ; 02090D80 0118a0e1
	add      r2, r6, r4               ; 02090D84 042086e0
	str      r0, [r3, #0x10]          ; 02090D88 100083e5
	asr      r4, r1, #0x10            ; 02090D8C 4148a0e1
	strb     sb, [r2, #0x5d]          ; 02090D90 5d90c2e5
	cmp      r4, #6                   ; 02090D94 060054e3
	blt      .loc_02090D78            ; 02090D98 f6ffffba
	cmp      r5, #0                   ; 02090D9C 000055e3
	bne      .loc_02090E64            ; 02090DA0 2f00001a
	mov      r8, sb                   ; 02090DA4 0980a0e1
	bl       PartyNext                ; 02090DA8 777500eb
	mov      r7, r0                   ; 02090DAC 0070a0e1
	mvn      r4, #0                   ; 02090DB0 0040e0e3
	cmp      r7, r4                   ; 02090DB4 040057e1
	beq      .loc_02090E64            ; 02090DB8 2900000a
	add      r6, sp, #0x84            ; 02090DBC 84608de2
	mov      r5, #1                   ; 02090DC0 0150a0e3
	mov      fp, #0                   ; 02090DC4 00b0a0e3
.loc_02090DC8:
	mov      r0, r7                   ; 02090DC8 0700a0e1
	bl       PartyGetUid              ; 02090DCC 667500eb
	bl       SaveDigimonFindSlot      ; 02090DD0 0a7400eb
	bl       SaveDigimonGet           ; 02090DD4 227400eb
	ldrsh    r0, [r0, #0xc]           ; 02090DD8 fc00d0e1
	bl       SpeciesGetInfo           ; 02090DDC 7d6e00eb
	cmp      r7, #5                   ; 02090DE0 050057e3
	ldr      r2, [r0, #4]             ; 02090DE4 042090e5
	bge      .loc_02090E20            ; 02090DE8 0c0000aa
	ldrsh    r2, [r2]                 ; 02090DEC f020d2e1
	add      r1, r6, r8, lsl #2       ; 02090DF0 081186e0
	str      r2, [r1, #0x10]          ; 02090DF4 102081e5
	ldr      r0, [r0]                 ; 02090DF8 000090e5
	ldrsb    r0, [r0, #3]             ; 02090DFC d300d0e1
	tst      sl, r5, lsl r0           ; 02090E00 15001ae1
	addne    r0, r6, r8               ; 02090E04 08008610
	strbne   fp, [r0, #0x5d]          ; 02090E08 5db0c015
	addeq    r1, r6, r8               ; 02090E0C 08108600
	moveq    r0, #6                   ; 02090E10 0600a003
	strbeq   r0, [r1, #0x5d]          ; 02090E14 5d00c105
	add      r8, r8, #1               ; 02090E18 018088e2
	b        .loc_02090E50            ; 02090E1C 0b0000ea
.loc_02090E20:
	ldrsh    r2, [r2]                 ; 02090E20 f020d2e1
	add      r1, r6, sb, lsl #2       ; 02090E24 091186e0
	str      r2, [r1, #0x1c]          ; 02090E28 1c2081e5
	ldr      r0, [r0]                 ; 02090E2C 000090e5
	ldrsb    r1, [r0, #3]             ; 02090E30 d310d0e1
	mov      r0, #1                   ; 02090E34 0100a0e3
	tst      sl, r0, lsl r1           ; 02090E38 10011ae1
	movne    r0, #0                   ; 02090E3C 0000a013
	add      r1, r6, sb               ; 02090E40 091086e0
	moveq    r0, #6                   ; 02090E44 0600a003
	strb     r0, [r1, #0x60]          ; 02090E48 6000c1e5
	add      sb, sb, #1               ; 02090E4C 019089e2
.loc_02090E50:
	mov      r0, r7                   ; 02090E50 0700a0e1
	bl       PartyNext                ; 02090E54 4c7500eb
	mov      r7, r0                   ; 02090E58 0070a0e1
	cmp      r7, r4                   ; 02090E5C 040057e1
	bne      .loc_02090DC8            ; 02090E60 d8ffff1a
.loc_02090E64:
	ldr      r4, [pc, #0x54]          ; 02090E64 54409fe5
	ldr      r1, [pc, #0x64]          ; 02090E68 64109fe5
	ldr      r0, [r4]                 ; 02090E6C 000094e5
	ldr      r0, [r0, #0x1c]          ; 02090E70 1c0090e5
	str      r1, [r0, #0x14]          ; 02090E74 141080e5
	ldr      r0, [r4]                 ; 02090E78 000094e5
	ldr      r1, [r0, #0x1c]          ; 02090E7C 1c1090e5
	ldr      r0, [r1, #0x14]          ; 02090E80 140091e5
	orr      r0, r0, #0x2000          ; 02090E84 020a80e3
	str      r0, [r1, #0x14]          ; 02090E88 140081e5
	ldr      r0, [r4]                 ; 02090E8C 000094e5
	ldrsh    r0, [r0, #0x20]          ; 02090E90 f002d0e1
	cmp      r0, #0                   ; 02090E94 000050e3
	add      r0, sp, #0x84            ; 02090E98 84008de2
	bne      .loc_02090EA8            ; 02090E9C 0100001a
	bl       Sub_0208F194             ; 02090EA0 bbf8ffeb
	b        .loc_02090EAC            ; 02090EA4 000000ea
.loc_02090EA8:
	bl       Sub_0208F32C             ; 02090EA8 1ff9ffeb
.loc_02090EAC:
	ldr      r0, [r4]                 ; 02090EAC 000094e5
	ldr      r0, [r0, #0x24]          ; 02090EB0 240090e5
	bl       MsgFreeSlot_021065F0     ; 02090EB4 cdd501eb
	add      sp, sp, #0xfc            ; 02090EB8 fcd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02090EBC f08fbde8
	.word    0x02232738          ; 02090EC0
	.word    0x021528F8          ; 02090EC4
	.word    0x02152900          ; 02090EC8
	.word    0x02152908          ; 02090ECC
	.word    0x000001FF          ; 02090ED0
	.word    0x00000119          ; 02090ED4


Sub_02090ED8::
; General logic (not yet identified)
; arm at 0x02090ED8, 0x398 bytes
; calls: MiCpuFill8, Sub_0208F35C, MsgSetupPack4, Sub_0208F584, ItemGetRecord, MsgGetStringBank7, Sub_0208F448, Format_0210659C ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 02090ED8 f0402de9
	sub      sp, sp, #0x7c            ; 02090EDC 7cd04de2
	ldr      r4, [pc, #0x37c]         ; 02090EE0 7c439fe5
	movs     r7, r0                   ; 02090EE4 0070b0e1
	mov      r5, r1                   ; 02090EE8 0150a0e1
	addmi    sp, sp, #0x7c            ; 02090EEC 7cd08d42
	popmi    {r4, r5, r6, r7, pc}     ; 02090EF0 f080bd48
	mov      r6, #0                   ; 02090EF4 0060a0e3
	add      r0, sp, #4               ; 02090EF8 04008de2
	mov      r1, r6                   ; 02090EFC 0610a0e1
	mov      r2, #0x78                ; 02090F00 7820a0e3
	bl       MiCpuFill8               ; 02090F04 1fdcfdeb
	bl       Sub_0208F35C             ; 02090F08 13f9ffeb
	ldr      r0, [r4]                 ; 02090F0C 000094e5
	mov      r1, r6                   ; 02090F10 0610a0e1
	ldr      r0, [r0, #0x24]          ; 02090F14 240090e5
	bl       MsgSetupPack4            ; 02090F18 8dd501eb
	cmp      r5, #1                   ; 02090F1C 010055e3
	bgt      .loc_02090F28            ; 02090F20 000000ca
	b        .loc_02090F30            ; 02090F24 010000ea
.loc_02090F28:
	cmp      r5, #2                   ; 02090F28 020055e3
	bne      .loc_02090F3C            ; 02090F2C 0200001a
.loc_02090F30:
	ldr      r1, [r4]                 ; 02090F30 001094e5
	mov      r0, #0x28                ; 02090F34 2800a0e3
	b        .loc_02090F4C            ; 02090F38 030000ea
.loc_02090F3C:
	cmp      r5, #3                   ; 02090F3C 030055e3
	bne      .loc_02090F58            ; 02090F40 0400001a
	ldr      r1, [r4]                 ; 02090F44 001094e5
	mov      r0, #0x3b                ; 02090F48 3b00a0e3
.loc_02090F4C:
	ldr      r1, [r1, #0x1c]          ; 02090F4C 1c1091e5
	add      r1, r1, #0x98            ; 02090F50 981081e2
	bl       Sub_0208F584             ; 02090F54 8af9ffeb
.loc_02090F58:
	mov      r0, r7                   ; 02090F58 0700a0e1
	bl       ItemGetRecord            ; 02090F5C 606e00eb
	ldrsh    r0, [r0, #4]             ; 02090F60 f400d0e1
	bl       MsgGetStringBank7        ; 02090F64 42d501eb
	mov      r6, #0                   ; 02090F68 0060a0e3
	mov      r3, r0                   ; 02090F6C 0030a0e1
	mov      r1, r6                   ; 02090F70 0610a0e1
	mov      r0, #0x10                ; 02090F74 1000a0e3
	mov      r2, r6                   ; 02090F78 0620a0e1
	bl       Sub_0208F448             ; 02090F7C 31f9ffeb
	mov      r0, r7                   ; 02090F80 0700a0e1
	bl       ItemGetRecord            ; 02090F84 566e00eb
	ldrsh    r1, [r0, #6]             ; 02090F88 f610d0e1
	ldr      r0, [r4]                 ; 02090F8C 000094e5
	ldr      r0, [r0, #0x24]          ; 02090F90 240090e5
	bl       Format_0210659C          ; 02090F94 80d501eb
	mov      r3, r0                   ; 02090F98 0030a0e1
	mov      r0, r6                   ; 02090F9C 0600a0e1
	mov      r1, #0x20                ; 02090FA0 2010a0e3
	mov      r2, r6                   ; 02090FA4 0620a0e1
	bl       Sub_0208F4E4             ; 02090FA8 4df9ffeb
	mov      r0, #0xb                 ; 02090FAC 0b00a0e3
	strb     r0, [sp, #0x5c]          ; 02090FB0 5c00cde5
	mov      r0, r7                   ; 02090FB4 0700a0e1
	bl       ItemGetRecord            ; 02090FB8 496e00eb
	ldrsb    r1, [r0, #2]             ; 02090FBC d210d0e1
	mov      r0, r7                   ; 02090FC0 0700a0e1
	strb     r1, [sp, #0x5d]          ; 02090FC4 5d10cde5
	strb     r6, [sp, #0x5e]          ; 02090FC8 5e60cde5
	bl       ItemGetRecord            ; 02090FCC 446e00eb
	ldr      r0, [r0, #0xc]           ; 02090FD0 0c0090e5
	ldrh     r0, [r0, #8]             ; 02090FD4 b800d0e1
	lsl      r0, r0, #0x10            ; 02090FD8 0008a0e1
	lsrs     r0, r0, #0x1f            ; 02090FDC a00fb0e1
	ldrbne   r0, [sp, #0x5e]          ; 02090FE0 5e00dd15
	orrne    r0, r0, #1               ; 02090FE4 01008013
	strbne   r0, [sp, #0x5e]          ; 02090FE8 5e00cd15
	mov      r0, r7                   ; 02090FEC 0700a0e1
	bl       ItemGetRecord            ; 02090FF0 3b6e00eb
	ldr      r0, [r0, #0xc]           ; 02090FF4 0c0090e5
	ldrh     r0, [r0, #8]             ; 02090FF8 b800d0e1
	lsl      r0, r0, #0x11            ; 02090FFC 8008a0e1
	lsrs     r0, r0, #0x1f            ; 02091000 a00fb0e1
	ldrbne   r0, [sp, #0x5e]          ; 02091004 5e00dd15
	orrne    r0, r0, #2               ; 02091008 02008013
	strbne   r0, [sp, #0x5e]          ; 0209100C 5e00cd15
	mov      r0, r7                   ; 02091010 0700a0e1
	bl       ItemGetRecord            ; 02091014 326e00eb
	ldr      r0, [r0, #0xc]           ; 02091018 0c0090e5
	ldrh     r0, [r0, #8]             ; 0209101C b800d0e1
	lsl      r0, r0, #0x12            ; 02091020 0009a0e1
	lsrs     r0, r0, #0x1f            ; 02091024 a00fb0e1
	ldrbne   r0, [sp, #0x5e]          ; 02091028 5e00dd15
	orrne    r0, r0, #4               ; 0209102C 04008013
	strbne   r0, [sp, #0x5e]          ; 02091030 5e00cd15
	mov      r0, r7                   ; 02091034 0700a0e1
	bl       ItemGetRecord            ; 02091038 296e00eb
	ldr      r0, [r0, #0xc]           ; 0209103C 0c0090e5
	ldrh     r0, [r0, #8]             ; 02091040 b800d0e1
	lsl      r0, r0, #0x13            ; 02091044 8009a0e1
	lsrs     r0, r0, #0x1f            ; 02091048 a00fb0e1
	ldrbne   r0, [sp, #0x5e]          ; 0209104C 5e00dd15
	orrne    r0, r0, #8               ; 02091050 08008013
	strbne   r0, [sp, #0x5e]          ; 02091054 5e00cd15
	mov      r0, r7                   ; 02091058 0700a0e1
	bl       ItemGetRecord            ; 0209105C 206e00eb
	ldr      r0, [r0, #0xc]           ; 02091060 0c0090e5
	ldrh     r0, [r0, #8]             ; 02091064 b800d0e1
	lsl      r0, r0, #0x14            ; 02091068 000aa0e1
	lsrs     r0, r0, #0x1f            ; 0209106C a00fb0e1
	ldrbne   r0, [sp, #0x5e]          ; 02091070 5e00dd15
	orrne    r0, r0, #0x10            ; 02091074 10008013
	strbne   r0, [sp, #0x5e]          ; 02091078 5e00cd15
	mov      r0, r7                   ; 0209107C 0700a0e1
	bl       ItemGetRecord            ; 02091080 176e00eb
	ldr      r0, [r0, #0xc]           ; 02091084 0c0090e5
	cmp      r5, #0                   ; 02091088 000055e3
	ldrh     r0, [r0, #8]             ; 0209108C b800d0e1
	lsl      r0, r0, #0x18            ; 02091090 000ca0e1
	lsr      r0, r0, #0x1c            ; 02091094 200ea0e1
	strb     r0, [sp, #0x5f]          ; 02091098 5f00cde5
	bne      .loc_02091140            ; 0209109C 2700001a
	ldr      r1, [r4]                 ; 020910A0 001094e5
	mov      r0, #0xb                 ; 020910A4 0b00a0e3
	ldr      r1, [r1, #0x1c]          ; 020910A8 1c1091e5
	add      r1, r1, #0x2c4           ; 020910AC b11f81e2
	add      r1, r1, #0x800           ; 020910B0 021b81e2
	bl       Sub_0208F584             ; 020910B4 32f9ffeb
	ldr      r0, [r4]                 ; 020910B8 000094e5
	mov      r6, #0x10                ; 020910BC 1060a0e3
	ldr      r0, [r0, #0x1c]          ; 020910C0 1c0090e5
	mov      r5, #2                   ; 020910C4 0250a0e3
	add      r0, r0, #0x2c4           ; 020910C8 b10f80e2
	add      r3, r0, #0x800           ; 020910CC 023b80e2
	mov      r1, r6                   ; 020910D0 0610a0e1
	mov      r2, r5                   ; 020910D4 0520a0e1
	mov      r0, #0x78                ; 020910D8 7800a0e3
	bl       Sub_0208F448             ; 020910DC d9f8ffeb
	mov      r0, r7                   ; 020910E0 0700a0e1
	bl       InventoryGetCountB       ; 020910E4 b47000eb
	mov      r2, r5                   ; 020910E8 0520a0e1
	mov      r5, #0                   ; 020910EC 0050a0e3
	str      r5, [sp]                 ; 020910F0 00508de5
	ldr      r3, [r4]                 ; 020910F4 003094e5
	asr      r1, r0, #0x1f            ; 020910F8 c01fa0e1
	ldr      r3, [r3, #0x1c]          ; 020910FC 1c3093e5
	add      r3, r3, #0x354           ; 02091100 d53f83e2
	add      r3, r3, #0x800           ; 02091104 023b83e2
	bl       NumberToText             ; 02091108 2a5000eb
	ldr      r0, [r4]                 ; 0209110C 000094e5
	; ptr 0x02152910
	ldr      r1, [pc, #0x150]         ; 02091110 50119fe5
	ldr      r2, [r0, #0x1c]          ; 02091114 1c2090e5
	add      r0, r2, #0x2c4           ; 02091118 b10f82e2
	add      r2, r2, #0x354           ; 0209111C d52f82e2
	add      r0, r0, #0x800           ; 02091120 020b80e2
	add      r2, r2, #0x800           ; 02091124 022b82e2
	bl       Sprintf                  ; 02091128 9f35feeb
	mov      r1, r6                   ; 0209112C 0610a0e1
	mov      r2, r5                   ; 02091130 0520a0e1
	ldr      r3, [r4]                 ; 02091134 003094e5
	mov      r0, #0xc0                ; 02091138 c000a0e3
	b        .loc_020911FC            ; 0209113C 2e0000ea
.loc_02091140:
	cmp      r5, #1                   ; 02091140 010055e3
	bne      .loc_0209120C            ; 02091144 3000001a
	mov      r0, r7                   ; 02091148 0700a0e1
	bl       ItemGetRecord            ; 0209114C e46d00eb
	ldr      r0, [r0, #8]             ; 02091150 080090e5
	lsr      r0, r0, #1               ; 02091154 a000a0e1
	str      r0, [sp, #0x34]          ; 02091158 34008de5
	ldr      r1, [r4]                 ; 0209115C 001094e5
	mov      r0, #0xa                 ; 02091160 0a00a0e3
	ldr      r1, [r1, #0x1c]          ; 02091164 1c1091e5
	add      r1, r1, #0x2c4           ; 02091168 b11f81e2
	add      r1, r1, #0x800           ; 0209116C 021b81e2
	bl       Sub_0208F584             ; 02091170 03f9ffeb
	ldr      r0, [r4]                 ; 02091174 000094e5
	mov      r6, #0x10                ; 02091178 1060a0e3
	ldr      r0, [r0, #0x1c]          ; 0209117C 1c0090e5
	mov      r1, r6                   ; 02091180 0610a0e1
	add      r0, r0, #0x2c4           ; 02091184 b10f80e2
	add      r3, r0, #0x800           ; 02091188 023b80e2
	mov      r0, #0x60                ; 0209118C 6000a0e3
	mov      r2, #2                   ; 02091190 0220a0e3
	bl       Sub_0208F448             ; 02091194 abf8ffeb
	mov      r0, r7                   ; 02091198 0700a0e1
	bl       ItemGetRecord            ; 0209119C d06d00eb
	mov      r5, #0                   ; 020911A0 0050a0e3
	str      r5, [sp]                 ; 020911A4 00508de5
	ldr      r3, [r4]                 ; 020911A8 003094e5
	ldr      r0, [r0, #8]             ; 020911AC 080090e5
	ldr      r3, [r3, #0x1c]          ; 020911B0 1c3093e5
	lsr      r0, r0, #1               ; 020911B4 a000a0e1
	add      r3, r3, #0x354           ; 020911B8 d53f83e2
	mov      r2, #6                   ; 020911BC 0620a0e3
	asr      r1, r0, #0x1f            ; 020911C0 c01fa0e1
	add      r3, r3, #0x800           ; 020911C4 023b83e2
	bl       NumberToText             ; 020911C8 fa4f00eb
	ldr      r0, [r4]                 ; 020911CC 000094e5
	; ptr 0x02152918
	ldr      r1, [pc, #0x94]          ; 020911D0 94109fe5
	ldr      r2, [r0, #0x1c]          ; 020911D4 1c2090e5
	add      r0, r2, #0x2c4           ; 020911D8 b10f82e2
	add      r2, r2, #0x354           ; 020911DC d52f82e2
	add      r0, r0, #0x800           ; 020911E0 020b80e2
	add      r2, r2, #0x800           ; 020911E4 022b82e2
	bl       Sprintf                  ; 020911E8 6f35feeb
	ldr      r3, [r4]                 ; 020911EC 003094e5
	mov      r1, r6                   ; 020911F0 0610a0e1
	mov      r2, r5                   ; 020911F4 0520a0e1
	mov      r0, #0xa0                ; 020911F8 a000a0e3
.loc_020911FC:
	ldr      r3, [r3, #0x1c]          ; 020911FC 1c3093e5
	add      r3, r3, #0x2c4           ; 02091200 b13f83e2
	add      r3, r3, #0x800           ; 02091204 023b83e2
	bl       Sub_0208F448             ; 02091208 8ef8ffeb
.loc_0209120C:
	ldr      r0, [r4]                 ; 0209120C 000094e5
	mov      r1, #0x15                ; 02091210 1510a0e3
	ldr      r0, [r0, #0x1c]          ; 02091214 1c0090e5
	str      r1, [r0, #0x14]          ; 02091218 141080e5
	ldr      r0, [r4]                 ; 0209121C 000094e5
	ldr      r1, [r0, #0x1c]          ; 02091220 1c1090e5
	ldr      r0, [r1, #0x14]          ; 02091224 140091e5
	orr      r0, r0, #0x2000          ; 02091228 020a80e3
	str      r0, [r1, #0x14]          ; 0209122C 140081e5
	ldr      r0, [r4]                 ; 02091230 000094e5
	ldrsh    r0, [r0, #0x20]          ; 02091234 f002d0e1
	cmp      r0, #0                   ; 02091238 000050e3
	add      r0, sp, #4               ; 0209123C 04008de2
	bne      .loc_0209124C            ; 02091240 0100001a
	bl       Sub_0208F194             ; 02091244 d2f7ffeb
	b        .loc_02091250            ; 02091248 000000ea
.loc_0209124C:
	bl       Sub_0208F32C             ; 0209124C 36f8ffeb
.loc_02091250:
	ldr      r0, [r4]                 ; 02091250 000094e5
	ldr      r0, [r0, #0x24]          ; 02091254 240090e5
	bl       MsgFreeSlot_021065F0     ; 02091258 e4d401eb
	add      sp, sp, #0x7c            ; 0209125C 7cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 02091260 f080bde8
	.word    0x02232738          ; 02091264
	.word    0x02152910          ; 02091268
	.word    0x02152918          ; 0209126C


Sub_02091270::
; General logic (not yet identified)
; arm at 0x02091270, 0x5D0 bytes
; calls: ItemGetRecord, MiCpuFill8, Sub_0208F35C, MsgSetupPack4, Sub_0208F584, Sub_0208F448, MsgGetStringBank7, MsgCopyStringPack1 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 02091270 f8472de9
	sub      sp, sp, #0x7c            ; 02091274 7cd04de2
	ldr      r6, [pc, #0x5a4]         ; 02091278 a4659fe5
	movs     r5, r0                   ; 0209127C 0050b0e1
	mov      sl, r1                   ; 02091280 01a0a0e1
	mov      r7, #0                   ; 02091284 0070a0e3
	addmi    sp, sp, #0x7c            ; 02091288 7cd08d42
	popmi    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0209128C f887bd48
	bl       ItemGetRecord            ; 02091290 936d00eb
	mov      r4, r0                   ; 02091294 0040a0e1
	add      r0, sp, #4               ; 02091298 04008de2
	mov      r1, r7                   ; 0209129C 0710a0e1
	mov      r2, #0x78                ; 020912A0 7820a0e3
	bl       MiCpuFill8               ; 020912A4 37dbfdeb
	bl       Sub_0208F35C             ; 020912A8 2bf8ffeb
	ldr      r0, [r6]                 ; 020912AC 000096e5
	mov      r1, r7                   ; 020912B0 0710a0e1
	ldr      r0, [r0, #0x24]          ; 020912B4 240090e5
	bl       MsgSetupPack4            ; 020912B8 a5d401eb
	cmp      sl, #1                   ; 020912BC 01005ae3
	ldr      r1, [r6]                 ; 020912C0 001096e5
	bgt      .loc_020912D0            ; 020912C4 010000ca
	mov      r0, #0x29                ; 020912C8 2900a0e3
	b        .loc_020912D4            ; 020912CC 000000ea
.loc_020912D0:
	mov      r0, #0x31                ; 020912D0 3100a0e3
.loc_020912D4:
	ldr      r1, [r1, #0x1c]          ; 020912D4 1c1091e5
	add      r1, r1, #0x98            ; 020912D8 981081e2
	bl       Sub_0208F584             ; 020912DC a8f8ffeb
	ldr      r0, [r4, #0xc]           ; 020912E0 0c0094e5
	ldrsh    r0, [r0]                 ; 020912E4 f000d0e1
	cmp      r0, #0                   ; 020912E8 000050e3
	bge      .loc_02091320            ; 020912EC 0b0000aa
	mvn      r0, #0                   ; 020912F0 0000e0e3
	strb     r0, [sp, #0x5c]          ; 020912F4 5c00cde5
	str      r0, [sp, #0x2c]          ; 020912F8 2c008de5
	ldr      r0, [r6]                 ; 020912FC 000096e5
	; ptr 0x02152920
	ldr      r3, [pc, #0x520]         ; 02091300 20359fe5
	ldr      r4, [r0, #0x1c]          ; 02091304 1c4090e5
	mov      r0, #0x48                ; 02091308 4800a0e3
	mov      r1, #0x20                ; 0209130C 2010a0e3
	mov      r2, #2                   ; 02091310 0220a0e3
	str      r7, [r4, #0x14]          ; 02091314 147084e5
	bl       Sub_0208F448             ; 02091318 4af8ffeb
	b        .loc_020917D8            ; 0209131C 2d0100ea
.loc_02091320:
	mov      r0, r5                   ; 02091320 0500a0e1
	bl       ItemGetRecord            ; 02091324 6e6d00eb
	ldrsh    r0, [r0, #4]             ; 02091328 f400d0e1
	bl       MsgGetStringBank7        ; 0209132C 50d401eb
	mov      r1, #0                   ; 02091330 0010a0e3
	mov      r3, r0                   ; 02091334 0030a0e1
	mov      r0, #0x10                ; 02091338 1000a0e3
	mov      r2, r1                   ; 0209133C 0120a0e1
	bl       Sub_0208F448             ; 02091340 40f8ffeb
	ldr      r0, [r4, #0xc]           ; 02091344 0c0094e5
	mov      r2, #2                   ; 02091348 0220a0e3
	ldrsb    r0, [r0, #8]             ; 0209134C d800d0e1
	cmp      r0, #0                   ; 02091350 000050e3
	bge      .loc_02091364            ; 02091354 020000aa
	ldr      r1, [pc, #0x4cc]         ; 02091358 cc149fe5
	mov      r0, #0x50                ; 0209135C 5000a0e3
	b        .loc_0209136C            ; 02091360 010000ea
.loc_02091364:
	ldr      r1, [pc, #0x4c0]         ; 02091364 c0149fe5
	add      r0, r0, #0x50            ; 02091368 500080e2
.loc_0209136C:
	bl       MsgCopyStringPack1       ; 0209136C 80e800eb
	ldr      r1, [r6]                 ; 02091370 001096e5
	mov      r0, #0x10                ; 02091374 1000a0e3
	ldr      r1, [r1, #0x1c]          ; 02091378 1c1091e5
	add      r1, r1, #0x2c4           ; 0209137C b11f81e2
	add      r1, r1, #0x800           ; 02091380 021b81e2
	bl       Sub_0208F584             ; 02091384 7ef8ffeb
	ldr      r1, [r6]                 ; 02091388 001096e5
	mov      r0, #0x48                ; 0209138C 4800a0e3
	ldr      r2, [r1, #0x1c]          ; 02091390 1c2091e5
	mov      r1, #0x20                ; 02091394 2010a0e3
	add      r2, r2, #0x2c4           ; 02091398 b12f82e2
	add      r3, r2, #0x800           ; 0209139C 023b82e2
	mov      r2, #2                   ; 020913A0 0220a0e3
	bl       Sub_0208F448             ; 020913A4 27f8ffeb
	ldr      r8, [pc, #0x47c]         ; 020913A8 7c849fe5
	mov      r0, r8                   ; 020913AC 0800a0e1
	bl       Memcpy_0201AD98          ; 020913B0 7826feeb
	lsl      r0, r0, #2               ; 020913B4 0001a0e1
	mov      r3, r8                   ; 020913B8 0830a0e1
	rsb      r0, r0, #0x98            ; 020913BC 980060e2
	mov      r1, #0x30                ; 020913C0 3010a0e3
	mov      r2, r7                   ; 020913C4 0720a0e1
	bl       Sub_0208F448             ; 020913C8 1ef8ffeb
	mov      r0, r5                   ; 020913CC 0500a0e1
	bl       ItemGetRecord            ; 020913D0 436d00eb
	ldrsh    r1, [r0, #6]             ; 020913D4 f610d0e1
	ldr      r0, [r6]                 ; 020913D8 000096e5
	ldr      r0, [r0, #0x24]          ; 020913DC 240090e5
	bl       Format_0210659C          ; 020913E0 6dd401eb
	mov      r1, r0                   ; 020913E4 0010a0e1
	ldr      r0, [r6]                 ; 020913E8 000096e5
	ldr      r0, [r0, #0x1c]          ; 020913EC 1c0090e5
	add      r0, r0, #0x2c4           ; 020913F0 b10f80e2
	add      r0, r0, #0x800           ; 020913F4 020b80e2
	bl       Strcpy                   ; 020913F8 0f26feeb
	ldr      r0, [r4, #0xc]           ; 020913FC 0c0094e5
	ldrsh    r0, [r0]                 ; 02091400 f000d0e1
	cmp      r0, #0                   ; 02091404 000050e3
	blt      .loc_02091444            ; 02091408 0d0000ba
	ldr      r0, [r6]                 ; 0209140C 000096e5
	ldr      r1, [r0, #0x1c]          ; 02091410 1c1090e5
	add      r0, r1, #0xa00           ; 02091414 0a0c81e2
	ldrsb    r0, [r0, #0xc4]          ; 02091418 d40cd0e1
	cmp      r0, #0                   ; 0209141C 000050e3
	beq      .loc_0209143C            ; 02091420 0500000a
	add      r1, r1, #0x2c4           ; 02091424 b11f81e2
	mov      r0, r7                   ; 02091428 0700a0e1
	mov      r2, r7                   ; 0209142C 0720a0e1
	add      r3, r1, #0x800           ; 02091430 023b81e2
	mov      r1, #0x68                ; 02091434 6810a0e3
	bl       Sub_0208F448             ; 02091438 02f8ffeb
.loc_0209143C:
	mov      r0, #0xc                 ; 0209143C 0c00a0e3
	b        .loc_02091448            ; 02091440 000000ea
.loc_02091444:
	sub      r0, r7, #1               ; 02091444 010047e2
.loc_02091448:
	strb     r0, [sp, #0x5c]          ; 02091448 5c00cde5
	mov      r0, r5                   ; 0209144C 0500a0e1
	mov      sb, #2                   ; 02091450 0290a0e3
	mov      r8, #0                   ; 02091454 0080a0e3
	bl       ItemGetRecord            ; 02091458 216d00eb
	ldrsb    r0, [r0, #2]             ; 0209145C d200d0e1
	cmp      sl, #0                   ; 02091460 00005ae3
	strb     r0, [sp, #0x5d]          ; 02091464 5d00cde5
	bne      .loc_020915C8            ; 02091468 5600001a
	ldr      r1, [r6]                 ; 0209146C 001096e5
	mov      r0, #0xc                 ; 02091470 0c00a0e3
	ldr      r1, [r1, #0x1c]          ; 02091474 1c1091e5
	add      r1, r1, #0x2c4           ; 02091478 b11f81e2
	add      r1, r1, #0x800           ; 0209147C 021b81e2
	bl       Sub_0208F584             ; 02091480 3ff8ffeb
	ldr      r0, [r6]                 ; 02091484 000096e5
	mov      sl, #0x10                ; 02091488 10a0a0e3
	ldr      r0, [r0, #0x1c]          ; 0209148C 1c0090e5
	mov      r1, sl                   ; 02091490 0a10a0e1
	add      r0, r0, #0x2c4           ; 02091494 b10f80e2
	add      r3, r0, #0x800           ; 02091498 023b80e2
	mov      r2, sb                   ; 0209149C 0920a0e1
	mov      r0, #0x58                ; 020914A0 5800a0e3
	bl       Sub_0208F448             ; 020914A4 e7f7ffeb
	mov      r0, r5                   ; 020914A8 0500a0e1
	bl       InventoryGetCountB       ; 020914AC c26f00eb
	mov      r7, r0                   ; 020914B0 0070a0e1
	mov      r0, r5                   ; 020914B4 0500a0e1
	bl       Sub_020AEDA8             ; 020914B8 3a7600eb
	sub      r0, r7, r0               ; 020914BC 000047e0
	str      r8, [sp]                 ; 020914C0 00808de5
	ldr      r3, [r6]                 ; 020914C4 003096e5
	mov      r7, #1                   ; 020914C8 0170a0e3
	ldr      r3, [r3, #0x1c]          ; 020914CC 1c3093e5
	asr      r1, r0, #0x1f            ; 020914D0 c01fa0e1
	add      r3, r3, #0x354           ; 020914D4 d53f83e2
	mov      r2, r7                   ; 020914D8 0720a0e1
	add      r3, r3, #0x800           ; 020914DC 023b83e2
	bl       NumberToText             ; 020914E0 344f00eb
	ldr      r0, [r6]                 ; 020914E4 000096e5
	; ptr 0x02152924
	ldr      r1, [pc, #0x340]         ; 020914E8 40139fe5
	ldr      r2, [r0, #0x1c]          ; 020914EC 1c2090e5
	add      r0, r2, #0x2c4           ; 020914F0 b10f82e2
	add      r2, r2, #0x354           ; 020914F4 d52f82e2
	add      r0, r0, #0x800           ; 020914F8 020b80e2
	add      r2, r2, #0x800           ; 020914FC 022b82e2
	bl       Sprintf                  ; 02091500 a934feeb
	ldr      r3, [r6]                 ; 02091504 003096e5
	mov      r0, #0x80                ; 02091508 8000a0e3
	ldr      r3, [r3, #0x1c]          ; 0209150C 1c3093e5
	mov      r1, sl                   ; 02091510 0a10a0e1
	add      r3, r3, #0x2c4           ; 02091514 b13f83e2
	mov      r2, r8                   ; 02091518 0820a0e1
	add      r3, r3, #0x800           ; 0209151C 023b83e2
	bl       Sub_0208F448             ; 02091520 c8f7ffeb
	ldr      r1, [r6]                 ; 02091524 001096e5
	mov      r0, #0xd                 ; 02091528 0d00a0e3
	ldr      r1, [r1, #0x1c]          ; 0209152C 1c1091e5
	add      r1, r1, #0x2c4           ; 02091530 b11f81e2
	add      r1, r1, #0x800           ; 02091534 021b81e2
	bl       Sub_0208F584             ; 02091538 11f8ffeb
	ldr      r3, [r6]                 ; 0209153C 003096e5
	mov      r2, sb                   ; 02091540 0920a0e1
	ldr      r3, [r3, #0x1c]          ; 02091544 1c3093e5
	mov      r0, #0xa0                ; 02091548 a000a0e3
	add      r3, r3, #0x2c4           ; 0209154C b13f83e2
	mov      r1, sl                   ; 02091550 0a10a0e1
	add      r3, r3, #0x800           ; 02091554 023b83e2
	bl       Sub_0208F448             ; 02091558 baf7ffeb
	mov      r0, r5                   ; 0209155C 0500a0e1
	bl       InventoryGetCountB       ; 02091560 956f00eb
	str      r8, [sp]                 ; 02091564 00808de5
	ldr      r3, [r6]                 ; 02091568 003096e5
	mov      r2, r7                   ; 0209156C 0720a0e1
	ldr      r3, [r3, #0x1c]          ; 02091570 1c3093e5
	asr      r1, r0, #0x1f            ; 02091574 c01fa0e1
	add      r3, r3, #0x354           ; 02091578 d53f83e2
	add      r3, r3, #0x800           ; 0209157C 023b83e2
	bl       NumberToText             ; 02091580 0c4f00eb
	ldr      r0, [r6]                 ; 02091584 000096e5
	; ptr 0x0215292C
	ldr      r1, [pc, #0x2a4]         ; 02091588 a4129fe5
	ldr      r2, [r0, #0x1c]          ; 0209158C 1c2090e5
	add      r0, r2, #0x2c4           ; 02091590 b10f82e2
	add      r2, r2, #0x354           ; 02091594 d52f82e2
	add      r0, r0, #0x800           ; 02091598 020b80e2
	add      r2, r2, #0x800           ; 0209159C 022b82e2
	bl       Sprintf                  ; 020915A0 8134feeb
	ldr      r3, [r6]                 ; 020915A4 003096e5
	mov      r1, sl                   ; 020915A8 0a10a0e1
	ldr      r3, [r3, #0x1c]          ; 020915AC 1c3093e5
	mov      r2, r8                   ; 020915B0 0820a0e1
	add      r3, r3, #0x2c4           ; 020915B4 b13f83e2
	mov      r0, #0xc8                ; 020915B8 c800a0e3
	add      r3, r3, #0x800           ; 020915BC 023b83e2
	bl       Sub_0208F448             ; 020915C0 a0f7ffeb
	b        .loc_02091674            ; 020915C4 2a0000ea
.loc_020915C8:
	cmp      sl, #1                   ; 020915C8 01005ae3
	bne      .loc_02091674            ; 020915CC 2800001a
	ldr      r1, [r6]                 ; 020915D0 001096e5
	mov      r0, #0xa                 ; 020915D4 0a00a0e3
	ldr      r1, [r1, #0x1c]          ; 020915D8 1c1091e5
	add      r1, r1, #0x2c4           ; 020915DC b11f81e2
	add      r1, r1, #0x800           ; 020915E0 021b81e2
	bl       Sub_0208F584             ; 020915E4 e6f7ffeb
	ldr      r0, [r6]                 ; 020915E8 000096e5
	mov      r5, #0x10                ; 020915EC 1050a0e3
	ldr      r0, [r0, #0x1c]          ; 020915F0 1c0090e5
	mov      r1, r5                   ; 020915F4 0510a0e1
	add      r0, r0, #0x2c4           ; 020915F8 b10f80e2
	add      r3, r0, #0x800           ; 020915FC 023b80e2
	mov      r0, #0x60                ; 02091600 6000a0e3
	mov      r2, sb                   ; 02091604 0920a0e1
	bl       Sub_0208F448             ; 02091608 8ef7ffeb
	str      r8, [sp]                 ; 0209160C 00808de5
	ldr      r0, [r6]                 ; 02091610 000096e5
	ldr      r2, [r4, #8]             ; 02091614 082094e5
	ldr      r1, [r0, #0x1c]          ; 02091618 1c1090e5
	lsr      r0, r2, #1               ; 0209161C a200a0e1
	add      r1, r1, #0x354           ; 02091620 d51f81e2
	add      r3, r1, #0x800           ; 02091624 023b81e2
	asr      r1, r0, #0x1f            ; 02091628 c01fa0e1
	mov      r2, #6                   ; 0209162C 0620a0e3
	bl       NumberToText             ; 02091630 e04e00eb
	ldr      r0, [r6]                 ; 02091634 000096e5
	; ptr 0x02152934
	ldr      r1, [pc, #0x1f8]         ; 02091638 f8119fe5
	ldr      r2, [r0, #0x1c]          ; 0209163C 1c2090e5
	add      r0, r2, #0x2c4           ; 02091640 b10f82e2
	add      r2, r2, #0x354           ; 02091644 d52f82e2
	add      r0, r0, #0x800           ; 02091648 020b80e2
	add      r2, r2, #0x800           ; 0209164C 022b82e2
	bl       Sprintf                  ; 02091650 5534feeb
	ldr      r3, [r6]                 ; 02091654 003096e5
	mov      r1, r5                   ; 02091658 0510a0e1
	ldr      r3, [r3, #0x1c]          ; 0209165C 1c3093e5
	mov      r2, r8                   ; 02091660 0820a0e1
	add      r3, r3, #0x2c4           ; 02091664 b13f83e2
	mov      r0, #0xa0                ; 02091668 a000a0e3
	add      r3, r3, #0x800           ; 0209166C 023b83e2
	bl       Sub_0208F448             ; 02091670 74f7ffeb
.loc_02091674:
	ldr      r0, [r4, #0xc]           ; 02091674 0c0094e5
	mov      r6, #0                   ; 02091678 0060a0e3
	ldrsh    r0, [r0, #0x10]          ; 0209167C f001d0e1
	ldr      r5, [pc, #0x19c]         ; 02091680 9c519fe5
	bl       SpeciesGetInfo           ; 02091684 536c00eb
	ldr      r1, [r4, #0xc]           ; 02091688 0c1094e5
	ldrsh    r1, [r1]                 ; 0209168C f010d1e1
	cmp      r1, #0                   ; 02091690 000051e3
	blt      .loc_020916C8            ; 02091694 0b0000ba
	cmp      r0, #0                   ; 02091698 000050e3
	beq      .loc_020916D0            ; 0209169C 0b00000a
	ldr      r0, [r0, #4]             ; 020916A0 040090e5
	ldrsh    r0, [r0]                 ; 020916A4 f000d0e1
	str      r0, [sp, #0x2c]          ; 020916A8 2c008de5
	ldr      r0, [r4, #0xc]           ; 020916AC 0c0094e5
	ldrsb    r0, [r0, #0x12]          ; 020916B0 d201d0e1
	strh     r0, [sp, #0x54]          ; 020916B4 b405cde1
	ldr      r0, [r4, #0xc]           ; 020916B8 0c0094e5
	ldrsb    r0, [r0, #0x13]          ; 020916BC d301d0e1
	strh     r0, [sp, #0x56]          ; 020916C0 b605cde1
	b        .loc_020916D0            ; 020916C4 010000ea
.loc_020916C8:
	mvn      r0, #0                   ; 020916C8 0000e0e3
	str      r0, [sp, #0x2c]          ; 020916CC 2c008de5
.loc_020916D0:
	ldr      r1, [r5]                 ; 020916D0 001095e5
	mov      r0, #0x11                ; 020916D4 1100a0e3
	ldr      r1, [r1, #0x1c]          ; 020916D8 1c1091e5
	add      r1, r1, #0x2c4           ; 020916DC b11f81e2
	add      r1, r1, #0x800           ; 020916E0 021b81e2
	bl       Sub_0208F584             ; 020916E4 a6f7ffeb
	ldr      r0, [r5]                 ; 020916E8 000095e5
	mov      r7, #0x50                ; 020916EC 5070a0e3
	ldr      r0, [r0, #0x1c]          ; 020916F0 1c0090e5
	mov      r1, r7                   ; 020916F4 0710a0e1
	add      r0, r0, #0x2c4           ; 020916F8 b10f80e2
	add      r3, r0, #0x800           ; 020916FC 023b80e2
	mov      r0, #0x48                ; 02091700 4800a0e3
	mov      r2, #2                   ; 02091704 0220a0e3
	bl       Sub_0208F448             ; 02091708 4ef7ffeb
	ldr      r0, [r4, #0xc]           ; 0209170C 0c0094e5
	ldrsh    r0, [r0, #0xe]           ; 02091710 fe00d0e1
	cmp      r0, #0                   ; 02091714 000050e3
	bgt      .loc_02091730            ; 02091718 040000ca
	; ptr 0x0215293C
	ldr      r3, [pc, #0x118]         ; 0209171C 18319fe5
	mov      r1, r7                   ; 02091720 0710a0e1
	mov      r0, #0x88                ; 02091724 8800a0e3
	mov      r2, #0                   ; 02091728 0020a0e3
	b        .loc_0209176C            ; 0209172C 0e0000ea
.loc_02091730:
	str      r6, [sp]                 ; 02091730 00608de5
	ldr      r2, [r5]                 ; 02091734 002095e5
	asr      r1, r0, #0x1f            ; 02091738 c01fa0e1
	ldr      r3, [r2, #0x1c]          ; 0209173C 1c3092e5
	mov      r2, #4                   ; 02091740 0420a0e3
	add      r3, r3, #0x2c4           ; 02091744 b13f83e2
	add      r3, r3, #0x800           ; 02091748 023b83e2
	bl       NumberToText             ; 0209174C 994e00eb
	ldr      r0, [r5]                 ; 02091750 000095e5
	mov      r1, r7                   ; 02091754 0710a0e1
	ldr      r0, [r0, #0x1c]          ; 02091758 1c0090e5
	mov      r2, r6                   ; 0209175C 0620a0e1
	add      r0, r0, #0x2c4           ; 02091760 b10f80e2
	add      r3, r0, #0x800           ; 02091764 023b80e2
	mov      r0, #0x88                ; 02091768 8800a0e3
.loc_0209176C:
	bl       Sub_0208F448             ; 0209176C 35f7ffeb
	ldr      r1, [r4, #0xc]           ; 02091770 0c1094e5
	ldrsh    r0, [r1]                 ; 02091774 f000d1e1
	cmp      r0, #0                   ; 02091778 000050e3
	mvnlt    r0, #0                   ; 0209177C 0000e0b3
	strlt    r0, [sp, #0x30]          ; 02091780 30008db5
	blt      .loc_020917A8            ; 02091784 070000ba
	cmp      r0, #0                   ; 02091788 000050e3
	ldrsh    r0, [r1, #2]             ; 0209178C f200d1e1
	bne      .loc_0209179C            ; 02091790 0100001a
	bl       Memcpy_0210FE40          ; 02091794 a9f901eb
	b        .loc_020917A0            ; 02091798 000000ea
.loc_0209179C:
	bl       Memcpy_0210FE04          ; 0209179C 98f901eb
.loc_020917A0:
	ldr      r0, [r0, #8]             ; 020917A0 080090e5
	str      r0, [sp, #0x30]          ; 020917A4 30008de5
.loc_020917A8:
	ldr      r0, [r5]                 ; 020917A8 000095e5
	mov      r1, #0x71                ; 020917AC 7110a0e3
	ldr      r0, [r0, #0x1c]          ; 020917B0 1c0090e5
	str      r1, [r0, #0x14]          ; 020917B4 141080e5
	ldr      r0, [r4, #0xc]           ; 020917B8 0c0094e5
	ldrsh    r0, [r0]                 ; 020917BC f000d0e1
	cmp      r0, #0                   ; 020917C0 000050e3
	ldrne    r0, [r5]                 ; 020917C4 00009515
	ldrne    r1, [r0, #0x1c]          ; 020917C8 1c109015
	ldrne    r0, [r1, #0x14]          ; 020917CC 14009115
	orrne    r0, r0, #0x1000          ; 020917D0 010a8013
	strne    r0, [r1, #0x14]          ; 020917D4 14008115
.loc_020917D8:
	ldr      r4, [pc, #0x44]          ; 020917D8 44409fe5
	ldr      r0, [r4]                 ; 020917DC 000094e5
	ldr      r1, [r0, #0x1c]          ; 020917E0 1c1090e5
	ldr      r0, [r1, #0x14]          ; 020917E4 140091e5
	orr      r0, r0, #0x2000          ; 020917E8 020a80e3
	str      r0, [r1, #0x14]          ; 020917EC 140081e5
	ldr      r0, [r4]                 ; 020917F0 000094e5
	ldrsh    r0, [r0, #0x20]          ; 020917F4 f002d0e1
	cmp      r0, #0                   ; 020917F8 000050e3
	add      r0, sp, #4               ; 020917FC 04008de2
	bne      .loc_0209180C            ; 02091800 0100001a
	bl       Sub_0208F194             ; 02091804 62f6ffeb
	b        .loc_02091810            ; 02091808 000000ea
.loc_0209180C:
	bl       Sub_0208F32C             ; 0209180C c6f6ffeb
.loc_02091810:
	ldr      r0, [r4]                 ; 02091810 000094e5
	ldr      r0, [r0, #0x24]          ; 02091814 240090e5
	bl       MsgFreeSlot_021065F0     ; 02091818 74d301eb
	add      sp, sp, #0x7c            ; 0209181C 7cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02091820 f887bde8
	.word    0x02232738          ; 02091824
	.word    0x02152920          ; 02091828
	.word    0x0223273C          ; 0209182C
	.word    0x02152924          ; 02091830
	.word    0x0215292C          ; 02091834
	.word    0x02152934          ; 02091838
	.word    0x0215293C          ; 0209183C


Sub_02091840::
; General logic (not yet identified)
; arm at 0x02091840, 0x4CC bytes
; calls: Sub_0210CE1C, Sub_0210CD64, ItemGetRecord, InventoryItemIsNew, MiCpuFill8, Sub_0208F35C, MsgSetupPack4, Sub_0208F584 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02091840 f04f2de9
	sub      sp, sp, #0x7c            ; 02091844 7cd04de2
	ldr      sl, [pc, #0x4a4]         ; 02091848 a4a49fe5
	movs     sb, r0                   ; 0209184C 0090b0e1
	mov      r8, r1                   ; 02091850 0180a0e1
	mov      fp, #0                   ; 02091854 00b0a0e3
	addmi    sp, sp, #0x7c            ; 02091858 7cd08d42
	popmi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0209185C f08fbd48
	mov      r6, #2                   ; 02091860 0260a0e3
	bl       Sub_0210CE1C             ; 02091864 6ced01eb
	cmp      r0, #0                   ; 02091868 000050e3
	beq      .loc_020918B8            ; 0209186C 1100000a
	mov      r0, sb                   ; 02091870 0900a0e1
	mov      r6, fp                   ; 02091874 0b60a0e1
	bl       Sub_0210CD64             ; 02091878 39ed01eb
	mov      r4, r0                   ; 0209187C 0040a0e1
	bl       ItemGetRecord            ; 02091880 176c00eb
	cmp      r0, #0                   ; 02091884 000050e3
	beq      .loc_020918B8            ; 02091888 0a00000a
	ldrsb    r1, [r0]                 ; 0209188C d010d0e1
	cmp      r1, #4                   ; 02091890 040051e3
	bne      .loc_020918B8            ; 02091894 0700001a
	ldr      r0, [r0, #0xc]           ; 02091898 0c0090e5
	ldrsh    r0, [r0]                 ; 0209189C f000d0e1
	cmp      r0, #0                   ; 020918A0 000050e3
	beq      .loc_020918B8            ; 020918A4 0300000a
	mov      r0, r4                   ; 020918A8 0400a0e1
	bl       InventoryItemIsNew       ; 020918AC 3c6f00eb
	cmp      r0, #0                   ; 020918B0 000050e3
	moveq    r6, #1                   ; 020918B4 0160a003
.loc_020918B8:
	ldr      r0, [pc, #0x438]         ; 020918B8 38049fe5
	mov      r5, #0                   ; 020918BC 0050a0e3
	cmp      sb, r0                   ; 020918C0 000059e1
	blt      .loc_020918D4            ; 020918C4 020000ba
	add      r0, r0, #0xfc            ; 020918C8 fc0080e2
	cmp      sb, r0                   ; 020918CC 000059e1
	movle    r5, #1                   ; 020918D0 0150a0d3
.loc_020918D4:
	add      r0, sp, #4               ; 020918D4 04008de2
	mov      r1, fp                   ; 020918D8 0b10a0e1
	mov      r2, #0x78                ; 020918DC 7820a0e3
	bl       MiCpuFill8               ; 020918E0 a8d9fdeb
	bl       Sub_0208F35C             ; 020918E4 9cf6ffeb
	mov      r0, sb                   ; 020918E8 0900a0e1
	bl       ItemGetRecord            ; 020918EC fc6b00eb
	ldr      r1, [sl]                 ; 020918F0 00109ae5
	mov      r7, r0                   ; 020918F4 0070a0e1
	ldr      r0, [r1, #0x24]          ; 020918F8 240091e5
	mov      r1, fp                   ; 020918FC 0b10a0e1
	bl       MsgSetupPack4            ; 02091900 13d301eb
	cmp      r8, #1                   ; 02091904 010058e3
	bgt      .loc_02091918            ; 02091908 020000ca
	ldr      r1, [sl]                 ; 0209190C 00109ae5
	mov      r0, #0x2a                ; 02091910 2a00a0e3
	b        .loc_02091928            ; 02091914 030000ea
.loc_02091918:
	cmp      r8, #3                   ; 02091918 030058e3
	bne      .loc_02091934            ; 0209191C 0400001a
	ldr      r1, [sl]                 ; 02091920 00109ae5
	mov      r0, #0x3c                ; 02091924 3c00a0e3
.loc_02091928:
	ldr      r1, [r1, #0x1c]          ; 02091928 1c1091e5
	add      r1, r1, #0x98            ; 0209192C 981081e2
	bl       Sub_0208F584             ; 02091930 13f7ffeb
.loc_02091934:
	ldr      r1, [sl]                 ; 02091934 00109ae5
	mov      r0, #0x14                ; 02091938 1400a0e3
	ldr      r1, [r1, #0x1c]          ; 0209193C 1c1091e5
	add      r1, r1, #0x2c4           ; 02091940 b11f81e2
	add      r1, r1, #0x800           ; 02091944 021b81e2
	bl       Sub_0208F584             ; 02091948 0df7ffeb
	ldr      r0, [sl]                 ; 0209194C 00009ae5
	mov      r4, #0x30                ; 02091950 3040a0e3
	ldr      r0, [r0, #0x1c]          ; 02091954 1c0090e5
	mov      r2, #2                   ; 02091958 0220a0e3
	add      r1, r0, #0x2c4           ; 0209195C b11f80e2
	add      r3, r1, #0x800           ; 02091960 023b81e2
	mov      r0, fp                   ; 02091964 0b00a0e1
	mov      r1, r4                   ; 02091968 0410a0e1
	bl       Sub_0208F448             ; 0209196C b5f6ffeb
	cmp      r6, #0                   ; 02091970 000056e3
	bne      .loc_020919F8            ; 02091974 1f00001a
	mov      r0, sb                   ; 02091978 0900a0e1
	bl       ItemGetRecord            ; 0209197C d86b00eb
	ldrsh    r0, [r0, #4]             ; 02091980 f400d0e1
	bl       MsgGetStringBank7        ; 02091984 bad201eb
	mov      r3, r0                   ; 02091988 0030a0e1
	mov      r0, #0x10                ; 0209198C 1000a0e3
	mov      r1, fp                   ; 02091990 0b10a0e1
	mov      r2, fp                   ; 02091994 0b20a0e1
	bl       Sub_0208F448             ; 02091998 aaf6ffeb
	mov      r0, sb                   ; 0209199C 0900a0e1
	bl       ItemGetRecord            ; 020919A0 cf6b00eb
	ldr      r1, [sl]                 ; 020919A4 00109ae5
	mov      r2, r0                   ; 020919A8 0020a0e1
	ldr      r0, [r1, #0x24]          ; 020919AC 240091e5
	ldrsh    r1, [r2, #6]             ; 020919B0 f610d2e1
	bl       Format_0210659C          ; 020919B4 f8d201eb
	mov      r3, r0                   ; 020919B8 0030a0e1
	mov      r0, fp                   ; 020919BC 0b00a0e1
	mov      r1, #0x40                ; 020919C0 4010a0e3
	mov      r2, fp                   ; 020919C4 0b20a0e1
	bl       Sub_0208F4E4             ; 020919C8 c5f6ffeb
	mov      r0, sb                   ; 020919CC 0900a0e1
	bl       Sub_0210CE64             ; 020919D0 23ed01eb
	cmp      r0, #0                   ; 020919D4 000050e3
	blt      .loc_02091AA8            ; 020919D8 320000ba
	bl       EvolutionGetLine         ; 020919DC d8f600eb
	ldrsh    r0, [r0, #4]             ; 020919E0 f400d0e1
	bl       MsgGetStringBank7        ; 020919E4 a2d201eb
	mov      r1, r4                   ; 020919E8 0410a0e1
	mov      r2, fp                   ; 020919EC 0b20a0e1
	mov      r3, r0                   ; 020919F0 0030a0e1
	b        .loc_02091AA0            ; 020919F4 290000ea
.loc_020919F8:
	cmp      r6, #1                   ; 020919F8 010056e3
	bne      .loc_02091A68            ; 020919FC 1900001a
	mov      r0, sb                   ; 02091A00 0900a0e1
	bl       ItemGetRecord            ; 02091A04 b66b00eb
	ldrsh    r0, [r0, #4]             ; 02091A08 f400d0e1
	bl       MsgGetStringBank7        ; 02091A0C 98d201eb
	mov      r3, r0                   ; 02091A10 0030a0e1
	mov      r0, #0x10                ; 02091A14 1000a0e3
	mov      r1, fp                   ; 02091A18 0b10a0e1
	mov      r2, fp                   ; 02091A1C 0b20a0e1
	bl       Sub_0208F448             ; 02091A20 88f6ffeb
	mov      r0, sb                   ; 02091A24 0900a0e1
	bl       ItemGetRecord            ; 02091A28 ad6b00eb
	ldr      r1, [sl]                 ; 02091A2C 00109ae5
	mov      r2, r0                   ; 02091A30 0020a0e1
	ldr      r0, [r1, #0x24]          ; 02091A34 240091e5
	ldrsh    r1, [r2, #6]             ; 02091A38 f610d2e1
	bl       Format_0210659C          ; 02091A3C d6d201eb
	mov      r3, r0                   ; 02091A40 0030a0e1
	mov      r0, fp                   ; 02091A44 0b00a0e1
	mov      r1, #0x40                ; 02091A48 4010a0e3
	mov      r2, fp                   ; 02091A4C 0b20a0e1
	bl       Sub_0208F4E4             ; 02091A50 a3f6ffeb
	mov      r1, r4                   ; 02091A54 0410a0e1
	mov      r2, fp                   ; 02091A58 0b20a0e1
	mov      r0, #0x68                ; 02091A5C 6800a0e3
	; ptr 0x02152894
	ldr      r3, [pc, #0x294]         ; 02091A60 94329fe5
	b        .loc_02091AA4            ; 02091A64 0e0000ea
.loc_02091A68:
	; ptr 0x02152894
	ldr      sl, [pc, #0x28c]         ; 02091A68 8ca29fe5
	mov      r1, fp                   ; 02091A6C 0b10a0e1
	mov      r2, fp                   ; 02091A70 0b20a0e1
	mov      r3, sl                   ; 02091A74 0a30a0e1
	mov      r0, #0x10                ; 02091A78 1000a0e3
	bl       Sub_0208F448             ; 02091A7C 71f6ffeb
	; ptr 0x021528B6
	ldr      r3, [pc, #0x278]         ; 02091A80 78329fe5
	mov      r0, fp                   ; 02091A84 0b00a0e1
	mov      r1, #0x40                ; 02091A88 4010a0e3
	mov      r2, fp                   ; 02091A8C 0b20a0e1
	bl       Sub_0208F4E4             ; 02091A90 93f6ffeb
	mov      r1, r4                   ; 02091A94 0410a0e1
	mov      r2, fp                   ; 02091A98 0b20a0e1
	mov      r3, sl                   ; 02091A9C 0a30a0e1
.loc_02091AA0:
	mov      r0, #0x68                ; 02091AA0 6800a0e3
.loc_02091AA4:
	bl       Sub_0208F448             ; 02091AA4 67f6ffeb
.loc_02091AA8:
	cmp      r6, #2                   ; 02091AA8 020056e3
	mov      r4, #0                   ; 02091AAC 0040a0e3
	ldr      sl, [pc, #0x23c]         ; 02091AB0 3ca29fe5
	bge      .loc_02091AD8            ; 02091AB4 070000aa
	mov      r0, sb                   ; 02091AB8 0900a0e1
	bl       Sub_0210CF30             ; 02091ABC 1bed01eb
	strb     r0, [sp, #0x60]          ; 02091AC0 6000cde5
	ldrsb    r0, [sp, #0x60]          ; 02091AC4 d006dde1
	cmp      r0, #0                   ; 02091AC8 000050e3
	movlt    r0, #9                   ; 02091ACC 0900a0b3
	strblt   r0, [sp, #0x60]          ; 02091AD0 6000cdb5
	b        .loc_02091AE0            ; 02091AD4 010000ea
.loc_02091AD8:
	mov      r0, #0x24                ; 02091AD8 2400a0e3
	strb     r0, [sp, #0x60]          ; 02091ADC 6000cde5
.loc_02091AE0:
	cmp      r8, #1                   ; 02091AE0 010058e3
	bne      .loc_02091B8C            ; 02091AE4 2800001a
	ldr      r1, [sl]                 ; 02091AE8 00109ae5
	mov      r0, #0xa                 ; 02091AEC 0a00a0e3
	ldr      r1, [r1, #0x1c]          ; 02091AF0 1c1091e5
	add      r1, r1, #0x2c4           ; 02091AF4 b11f81e2
	add      r1, r1, #0x800           ; 02091AF8 021b81e2
	bl       Sub_0208F584             ; 02091AFC a0f6ffeb
	ldr      r0, [sl]                 ; 02091B00 00009ae5
	mov      r8, #0x10                ; 02091B04 1080a0e3
	ldr      r0, [r0, #0x1c]          ; 02091B08 1c0090e5
	mov      r1, r8                   ; 02091B0C 0810a0e1
	add      r0, r0, #0x2c4           ; 02091B10 b10f80e2
	add      r3, r0, #0x800           ; 02091B14 023b80e2
	mov      r0, #0x60                ; 02091B18 6000a0e3
	mov      r2, #2                   ; 02091B1C 0220a0e3
	bl       Sub_0208F448             ; 02091B20 48f6ffeb
	str      r4, [sp]                 ; 02091B24 00408de5
	ldr      r3, [sl]                 ; 02091B28 00309ae5
	ldr      r0, [r7, #8]             ; 02091B2C 080097e5
	ldr      r3, [r3, #0x1c]          ; 02091B30 1c3093e5
	lsr      r0, r0, #1               ; 02091B34 a000a0e1
	add      r3, r3, #0x354           ; 02091B38 d53f83e2
	mov      r2, #6                   ; 02091B3C 0620a0e3
	asr      r1, r0, #0x1f            ; 02091B40 c01fa0e1
	add      r3, r3, #0x800           ; 02091B44 023b83e2
	bl       NumberToText             ; 02091B48 9a4d00eb
	ldr      r0, [sl]                 ; 02091B4C 00009ae5
	; ptr 0x02152948
	ldr      r1, [pc, #0x1ac]         ; 02091B50 ac119fe5
	ldr      r2, [r0, #0x1c]          ; 02091B54 1c2090e5
	add      r0, r2, #0x2c4           ; 02091B58 b10f82e2
	add      r2, r2, #0x354           ; 02091B5C d52f82e2
	add      r0, r0, #0x800           ; 02091B60 020b80e2
	add      r2, r2, #0x800           ; 02091B64 022b82e2
	bl       Sprintf                  ; 02091B68 0f33feeb
	ldr      r3, [sl]                 ; 02091B6C 00309ae5
	mov      r1, r8                   ; 02091B70 0810a0e1
	ldr      r3, [r3, #0x1c]          ; 02091B74 1c3093e5
	mov      r2, r4                   ; 02091B78 0420a0e1
	add      r3, r3, #0x2c4           ; 02091B7C b13f83e2
	mov      r0, #0xa0                ; 02091B80 a000a0e3
	add      r3, r3, #0x800           ; 02091B84 023b83e2
	bl       Sub_0208F448             ; 02091B88 2ef6ffeb
.loc_02091B8C:
	ldrsb    r1, [r7, #2]             ; 02091B8C d210d7e1
	mov      r0, #0x12                ; 02091B90 1200a0e3
	strb     r1, [sp, #0x5d]          ; 02091B94 5d10cde5
	ldr      r1, [sl]                 ; 02091B98 00109ae5
	ldr      r1, [r1, #0x1c]          ; 02091B9C 1c1091e5
	add      r1, r1, #0x2c4           ; 02091BA0 b11f81e2
	add      r1, r1, #0x800           ; 02091BA4 021b81e2
	bl       Sub_0208F584             ; 02091BA8 75f6ffeb
	ldr      r0, [sl]                 ; 02091BAC 00009ae5
	mov      r7, #0x20                ; 02091BB0 2070a0e3
	ldr      r0, [r0, #0x1c]          ; 02091BB4 1c0090e5
	mov      r1, r7                   ; 02091BB8 0710a0e1
	add      r2, r0, #0x2c4           ; 02091BBC b12f80e2
	add      r3, r2, #0x800           ; 02091BC0 023b82e2
	mov      r0, r4                   ; 02091BC4 0400a0e1
	mov      r2, #2                   ; 02091BC8 0220a0e3
	bl       Sub_0208F448             ; 02091BCC 1df6ffeb
	cmp      r6, #2                   ; 02091BD0 020056e3
	bne      .loc_02091BEC            ; 02091BD4 0400001a
	; ptr 0x02152950
	ldr      r3, [pc, #0x128]         ; 02091BD8 28319fe5
	mov      r1, r7                   ; 02091BDC 0710a0e1
	mov      r2, r4                   ; 02091BE0 0420a0e1
	mov      r0, #0x68                ; 02091BE4 6800a0e3
	b        .loc_02091C44            ; 02091BE8 150000ea
.loc_02091BEC:
	cmp      r5, #0                   ; 02091BEC 000055e3
	ldr      r5, [pc, #0xfc]          ; 02091BF0 fc509fe5
	mov      r0, sb                   ; 02091BF4 0900a0e1
	beq      .loc_02091C00            ; 02091BF8 0000000a
	b        .loc_02091C04            ; 02091BFC 000000ea
.loc_02091C00:
	bl       Sub_0210CD64             ; 02091C00 57ec01eb
.loc_02091C04:
	bl       InventoryGetCount        ; 02091C04 3f6e00eb
	str      r4, [sp]                 ; 02091C08 00408de5
	ldr      r2, [sl]                 ; 02091C0C 00209ae5
	asr      r1, r0, #0x1f            ; 02091C10 c01fa0e1
	ldr      r3, [r2, #0x1c]          ; 02091C14 1c3092e5
	mov      r2, #3                   ; 02091C18 0320a0e3
	add      r3, r3, #0x2c4           ; 02091C1C b13f83e2
	add      r3, r3, #0x800           ; 02091C20 023b83e2
	bl       NumberToText             ; 02091C24 634d00eb
	ldr      r1, [r5]                 ; 02091C28 001095e5
	mov      r0, #0x68                ; 02091C2C 6800a0e3
	ldr      r2, [r1, #0x1c]          ; 02091C30 1c2091e5
	mov      r1, #0x20                ; 02091C34 2010a0e3
	add      r2, r2, #0x2c4           ; 02091C38 b12f82e2
	add      r3, r2, #0x800           ; 02091C3C 023b82e2
	mov      r2, #0                   ; 02091C40 0020a0e3
.loc_02091C44:
	bl       Sub_0208F448             ; 02091C44 fff5ffeb
	ldr      r4, [pc, #0xa4]          ; 02091C48 a4409fe5
	mov      r0, #0x13                ; 02091C4C 1300a0e3
	ldr      r1, [r4]                 ; 02091C50 001094e5
	ldr      r1, [r1, #0x1c]          ; 02091C54 1c1091e5
	add      r1, r1, #0x2c4           ; 02091C58 b11f81e2
	add      r1, r1, #0x800           ; 02091C5C 021b81e2
	bl       Sub_0208F584             ; 02091C60 47f6ffeb
	ldr      r1, [r4]                 ; 02091C64 001094e5
	mov      r0, #0x80                ; 02091C68 8000a0e3
	ldr      r2, [r1, #0x1c]          ; 02091C6C 1c2091e5
	mov      r1, #0x20                ; 02091C70 2010a0e3
	add      r2, r2, #0x2c4           ; 02091C74 b12f82e2
	add      r3, r2, #0x800           ; 02091C78 023b82e2
	mov      r2, #0                   ; 02091C7C 0020a0e3
	bl       Sub_0208F448             ; 02091C80 f0f5ffeb
	ldr      r0, [r4]                 ; 02091C84 000094e5
	mov      r1, #0x12                ; 02091C88 1210a0e3
	ldr      r0, [r0, #0x1c]          ; 02091C8C 1c0090e5
	cmp      r6, #2                   ; 02091C90 020056e3
	str      r1, [r0, #0x14]          ; 02091C94 141080e5
	ldreq    r0, [r4]                 ; 02091C98 00009405
	ldreq    r1, [r0, #0x1c]          ; 02091C9C 1c109005
	ldreq    r0, [r1, #0x14]          ; 02091CA0 14009105
	orreq    r0, r0, #0x800           ; 02091CA4 020b8003
	streq    r0, [r1, #0x14]          ; 02091CA8 14008105
	ldr      r0, [r4]                 ; 02091CAC 000094e5
	ldr      r1, [r0, #0x1c]          ; 02091CB0 1c1090e5
	ldr      r0, [r1, #0x14]          ; 02091CB4 140091e5
	orr      r0, r0, #0x2000          ; 02091CB8 020a80e3
	str      r0, [r1, #0x14]          ; 02091CBC 140081e5
	ldr      r0, [r4]                 ; 02091CC0 000094e5
	ldrsh    r0, [r0, #0x20]          ; 02091CC4 f002d0e1
	cmp      r0, #0                   ; 02091CC8 000050e3
	add      r0, sp, #4               ; 02091CCC 04008de2
	bne      .loc_02091CDC            ; 02091CD0 0100001a
	bl       Sub_0208F194             ; 02091CD4 2ef5ffeb
	b        .loc_02091CE0            ; 02091CD8 000000ea
.loc_02091CDC:
	bl       Sub_0208F32C             ; 02091CDC 92f5ffeb
.loc_02091CE0:
	ldr      r0, [r4]                 ; 02091CE0 000094e5
	ldr      r0, [r0, #0x24]          ; 02091CE4 240090e5
	bl       MsgFreeSlot_021065F0     ; 02091CE8 40d201eb
	add      sp, sp, #0x7c            ; 02091CEC 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02091CF0 f08fbde8
	.word    0x02232738          ; 02091CF4
	.word    0x0000011E          ; 02091CF8
	.word    0x02152894          ; 02091CFC
	.word    0x021528B6          ; 02091D00
	.word    0x02152948          ; 02091D04
	.word    0x02152950          ; 02091D08


Sub_02091D0C::
; General logic (not yet identified)
; arm at 0x02091D0C, 0x3C0 bytes
; calls: MiCpuFill8, Sub_0208F35C, ItemGetRecord, MsgSetupPack4, Sub_0208F584, Sub_0208F448, MsgGetStringBank7, Format_0210659C ...
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 02091D0C f8472de9
	sub      sp, sp, #0x7c            ; 02091D10 7cd04de2
	ldr      r8, [pc, #0x39c]         ; 02091D14 9c839fe5
	movs     r7, r0                   ; 02091D18 0070b0e1
	mov      r6, r1                   ; 02091D1C 0160a0e1
	mov      sl, #0                   ; 02091D20 00a0a0e3
	addmi    sp, sp, #0x7c            ; 02091D24 7cd08d42
	popmi    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02091D28 f887bd48
	mov      r4, #0x78                ; 02091D2C 7840a0e3
	add      r0, sp, #4               ; 02091D30 04008de2
	mov      r2, r4                   ; 02091D34 0420a0e1
	mov      r1, sl                   ; 02091D38 0a10a0e1
	bl       MiCpuFill8               ; 02091D3C 91d8fdeb
	bl       Sub_0208F35C             ; 02091D40 85f5ffeb
	mov      r0, r7                   ; 02091D44 0700a0e1
	bl       ItemGetRecord            ; 02091D48 e56a00eb
	add      r1, r4, #0xa6            ; 02091D4C a61084e2
	mov      r4, r0                   ; 02091D50 0040a0e1
	cmp      r7, r1                   ; 02091D54 010057e1
	blt      .loc_02091D6C            ; 02091D58 030000ba
	ldr      r0, [pc, #0x358]         ; 02091D5C 58039fe5
	cmp      r7, r0                   ; 02091D60 000057e1
	movle    r5, #1                   ; 02091D64 0150a0d3
	ble      .loc_02091D70            ; 02091D68 000000da
.loc_02091D6C:
	mov      r5, #0                   ; 02091D6C 0050a0e3
.loc_02091D70:
	ldr      r0, [r8]                 ; 02091D70 000098e5
	mov      r1, #0                   ; 02091D74 0010a0e3
	ldr      r0, [r0, #0x24]          ; 02091D78 240090e5
	bl       MsgSetupPack4            ; 02091D7C f4d101eb
	cmp      r5, #0                   ; 02091D80 000055e3
	ldr      r1, [r8]                 ; 02091D84 001098e5
	beq      .loc_02091D94            ; 02091D88 0100000a
	mov      r0, #0x30                ; 02091D8C 3000a0e3
	b        .loc_02091D98            ; 02091D90 000000ea
.loc_02091D94:
	mov      r0, #0x2a                ; 02091D94 2a00a0e3
.loc_02091D98:
	ldr      r1, [r1, #0x1c]          ; 02091D98 1c1091e5
	add      r1, r1, #0x98            ; 02091D9C 981081e2
	bl       Sub_0208F584             ; 02091DA0 f7f5ffeb
	ldr      r1, [r8]                 ; 02091DA4 001098e5
	mov      r0, #0x14                ; 02091DA8 1400a0e3
	ldr      r1, [r1, #0x1c]          ; 02091DAC 1c1091e5
	add      r1, r1, #0x2c4           ; 02091DB0 b11f81e2
	add      r1, r1, #0x800           ; 02091DB4 021b81e2
	bl       Sub_0208F584             ; 02091DB8 f1f5ffeb
	ldr      r0, [r8]                 ; 02091DBC 000098e5
	mov      sb, #0x30                ; 02091DC0 3090a0e3
	ldr      r0, [r0, #0x1c]          ; 02091DC4 1c0090e5
	mov      r1, sb                   ; 02091DC8 0910a0e1
	add      r2, r0, #0x2c4           ; 02091DCC b12f80e2
	add      r3, r2, #0x800           ; 02091DD0 023b82e2
	mov      r0, sl                   ; 02091DD4 0a00a0e1
	mov      r2, #2                   ; 02091DD8 0220a0e3
	bl       Sub_0208F448             ; 02091DDC 99f5ffeb
	cmp      r6, #0                   ; 02091DE0 000056e3
	bne      .loc_02091E68            ; 02091DE4 1f00001a
	mov      r0, r7                   ; 02091DE8 0700a0e1
	bl       ItemGetRecord            ; 02091DEC bc6a00eb
	ldrsh    r0, [r0, #4]             ; 02091DF0 f400d0e1
	bl       MsgGetStringBank7        ; 02091DF4 9ed101eb
	mov      r3, r0                   ; 02091DF8 0030a0e1
	mov      r0, #0x10                ; 02091DFC 1000a0e3
	mov      r1, sl                   ; 02091E00 0a10a0e1
	mov      r2, sl                   ; 02091E04 0a20a0e1
	bl       Sub_0208F448             ; 02091E08 8ef5ffeb
	mov      r0, r7                   ; 02091E0C 0700a0e1
	bl       ItemGetRecord            ; 02091E10 b36a00eb
	ldr      r1, [r8]                 ; 02091E14 001098e5
	mov      r2, r0                   ; 02091E18 0020a0e1
	ldr      r0, [r1, #0x24]          ; 02091E1C 240091e5
	ldrsh    r1, [r2, #6]             ; 02091E20 f610d2e1
	bl       Format_0210659C          ; 02091E24 dcd101eb
	mov      r3, r0                   ; 02091E28 0030a0e1
	mov      r0, sl                   ; 02091E2C 0a00a0e1
	mov      r1, #0x40                ; 02091E30 4010a0e3
	mov      r2, sl                   ; 02091E34 0a20a0e1
	bl       Sub_0208F4E4             ; 02091E38 a9f5ffeb
	mov      r0, r7                   ; 02091E3C 0700a0e1
	bl       Sub_0210CE64             ; 02091E40 07ec01eb
	cmp      r0, #0                   ; 02091E44 000050e3
	blt      .loc_02091F18            ; 02091E48 320000ba
	bl       EvolutionGetLine         ; 02091E4C bcf500eb
	ldrsh    r0, [r0, #4]             ; 02091E50 f400d0e1
	bl       MsgGetStringBank7        ; 02091E54 86d101eb
	mov      r1, sb                   ; 02091E58 0910a0e1
	mov      r2, sl                   ; 02091E5C 0a20a0e1
	mov      r3, r0                   ; 02091E60 0030a0e1
	b        .loc_02091F10            ; 02091E64 290000ea
.loc_02091E68:
	cmp      r6, #1                   ; 02091E68 010056e3
	bne      .loc_02091ED8            ; 02091E6C 1900001a
	mov      r0, r7                   ; 02091E70 0700a0e1
	bl       ItemGetRecord            ; 02091E74 9a6a00eb
	ldrsh    r0, [r0, #4]             ; 02091E78 f400d0e1
	bl       MsgGetStringBank7        ; 02091E7C 7cd101eb
	mov      r3, r0                   ; 02091E80 0030a0e1
	mov      r0, #0x10                ; 02091E84 1000a0e3
	mov      r1, sl                   ; 02091E88 0a10a0e1
	mov      r2, sl                   ; 02091E8C 0a20a0e1
	bl       Sub_0208F448             ; 02091E90 6cf5ffeb
	mov      r0, r7                   ; 02091E94 0700a0e1
	bl       ItemGetRecord            ; 02091E98 916a00eb
	ldr      r1, [r8]                 ; 02091E9C 001098e5
	mov      r2, r0                   ; 02091EA0 0020a0e1
	ldr      r0, [r1, #0x24]          ; 02091EA4 240091e5
	ldrsh    r1, [r2, #6]             ; 02091EA8 f610d2e1
	bl       Format_0210659C          ; 02091EAC bad101eb
	mov      r3, r0                   ; 02091EB0 0030a0e1
	mov      r0, sl                   ; 02091EB4 0a00a0e1
	mov      r1, #0x40                ; 02091EB8 4010a0e3
	mov      r2, sl                   ; 02091EBC 0a20a0e1
	bl       Sub_0208F4E4             ; 02091EC0 87f5ffeb
	mov      r1, sb                   ; 02091EC4 0910a0e1
	mov      r2, sl                   ; 02091EC8 0a20a0e1
	mov      r0, #0x68                ; 02091ECC 6800a0e3
	; ptr 0x021528A5
	ldr      r3, [pc, #0x1e8]         ; 02091ED0 e8319fe5
	b        .loc_02091F14            ; 02091ED4 0e0000ea
.loc_02091ED8:
	; ptr 0x021528A5
	ldr      r8, [pc, #0x1e0]         ; 02091ED8 e0819fe5
	mov      r1, sl                   ; 02091EDC 0a10a0e1
	mov      r2, sl                   ; 02091EE0 0a20a0e1
	mov      r3, r8                   ; 02091EE4 0830a0e1
	mov      r0, #0x10                ; 02091EE8 1000a0e3
	bl       Sub_0208F448             ; 02091EEC 55f5ffeb
	; ptr 0x021528D7
	ldr      r3, [pc, #0x1cc]         ; 02091EF0 cc319fe5
	mov      r0, sl                   ; 02091EF4 0a00a0e1
	mov      r2, sl                   ; 02091EF8 0a20a0e1
	mov      r1, #0x40                ; 02091EFC 4010a0e3
	bl       Sub_0208F4E4             ; 02091F00 77f5ffeb
	mov      r1, sb                   ; 02091F04 0910a0e1
	mov      r2, sl                   ; 02091F08 0a20a0e1
	mov      r3, r8                   ; 02091F0C 0830a0e1
.loc_02091F10:
	mov      r0, #0x68                ; 02091F10 6800a0e3
.loc_02091F14:
	bl       Sub_0208F448             ; 02091F14 4bf5ffeb
.loc_02091F18:
	cmp      r6, #2                   ; 02091F18 020056e3
	ldr      r8, [pc, #0x194]         ; 02091F1C 94819fe5
	mov      sb, #0                   ; 02091F20 0090a0e3
	bge      .loc_02091F48            ; 02091F24 070000aa
	mov      r0, r7                   ; 02091F28 0700a0e1
	bl       Sub_0210CF30             ; 02091F2C ffeb01eb
	strb     r0, [sp, #0x60]          ; 02091F30 6000cde5
	ldrsb    r0, [sp, #0x60]          ; 02091F34 d006dde1
	cmn      r0, #1                   ; 02091F38 010070e3
	moveq    r0, #9                   ; 02091F3C 0900a003
	strbeq   r0, [sp, #0x60]          ; 02091F40 6000cd05
	b        .loc_02091F50            ; 02091F44 010000ea
.loc_02091F48:
	mov      r0, #0x24                ; 02091F48 2400a0e3
	strb     r0, [sp, #0x60]          ; 02091F4C 6000cde5
.loc_02091F50:
	ldrsb    r1, [r4, #2]             ; 02091F50 d210d4e1
	mov      r0, #0x12                ; 02091F54 1200a0e3
	strb     r1, [sp, #0x5d]          ; 02091F58 5d10cde5
	ldr      r1, [r8]                 ; 02091F5C 001098e5
	ldr      r1, [r1, #0x1c]          ; 02091F60 1c1091e5
	add      r1, r1, #0x2c4           ; 02091F64 b11f81e2
	add      r1, r1, #0x800           ; 02091F68 021b81e2
	bl       Sub_0208F584             ; 02091F6C 84f5ffeb
	ldr      r0, [r8]                 ; 02091F70 000098e5
	mov      r4, #0x20                ; 02091F74 2040a0e3
	ldr      r0, [r0, #0x1c]          ; 02091F78 1c0090e5
	mov      r1, r4                   ; 02091F7C 0410a0e1
	add      r2, r0, #0x2c4           ; 02091F80 b12f80e2
	add      r3, r2, #0x800           ; 02091F84 023b82e2
	mov      r0, sb                   ; 02091F88 0900a0e1
	mov      r2, #2                   ; 02091F8C 0220a0e3
	bl       Sub_0208F448             ; 02091F90 2cf5ffeb
	cmp      r6, #2                   ; 02091F94 020056e3
	bne      .loc_02091FB0            ; 02091F98 0400001a
	; ptr 0x02152958
	ldr      r3, [pc, #0x124]         ; 02091F9C 24319fe5
	mov      r1, r4                   ; 02091FA0 0410a0e1
	mov      r2, sb                   ; 02091FA4 0920a0e1
	mov      r0, #0x68                ; 02091FA8 6800a0e3
	b        .loc_02092008            ; 02091FAC 150000ea
.loc_02091FB0:
	cmp      r5, #0                   ; 02091FB0 000055e3
	ldr      r4, [pc, #0xfc]          ; 02091FB4 fc409fe5
	mov      r0, r7                   ; 02091FB8 0700a0e1
	beq      .loc_02091FC4            ; 02091FBC 0000000a
	b        .loc_02091FC8            ; 02091FC0 000000ea
.loc_02091FC4:
	bl       Sub_0210CD64             ; 02091FC4 66eb01eb
.loc_02091FC8:
	bl       InventoryGetCount        ; 02091FC8 4e6d00eb
	str      sb, [sp]                 ; 02091FCC 00908de5
	ldr      r2, [r8]                 ; 02091FD0 002098e5
	asr      r1, r0, #0x1f            ; 02091FD4 c01fa0e1
	ldr      r3, [r2, #0x1c]          ; 02091FD8 1c3092e5
	mov      r2, #3                   ; 02091FDC 0320a0e3
	add      r3, r3, #0x2c4           ; 02091FE0 b13f83e2
	add      r3, r3, #0x800           ; 02091FE4 023b83e2
	bl       NumberToText             ; 02091FE8 724c00eb
	ldr      r1, [r4]                 ; 02091FEC 001094e5
	mov      r0, #0x68                ; 02091FF0 6800a0e3
	ldr      r2, [r1, #0x1c]          ; 02091FF4 1c2091e5
	mov      r1, #0x20                ; 02091FF8 2010a0e3
	add      r2, r2, #0x2c4           ; 02091FFC b12f82e2
	add      r3, r2, #0x800           ; 02092000 023b82e2
	mov      r2, #0                   ; 02092004 0020a0e3
.loc_02092008:
	bl       Sub_0208F448             ; 02092008 0ef5ffeb
	ldr      r4, [pc, #0xa4]          ; 0209200C a4409fe5
	mov      r0, #0x13                ; 02092010 1300a0e3
	ldr      r1, [r4]                 ; 02092014 001094e5
	ldr      r1, [r1, #0x1c]          ; 02092018 1c1091e5
	add      r1, r1, #0x2c4           ; 0209201C b11f81e2
	add      r1, r1, #0x800           ; 02092020 021b81e2
	bl       Sub_0208F584             ; 02092024 56f5ffeb
	ldr      r1, [r4]                 ; 02092028 001094e5
	mov      r0, #0x80                ; 0209202C 8000a0e3
	ldr      r2, [r1, #0x1c]          ; 02092030 1c2091e5
	mov      r1, #0x20                ; 02092034 2010a0e3
	add      r2, r2, #0x2c4           ; 02092038 b12f82e2
	add      r3, r2, #0x800           ; 0209203C 023b82e2
	mov      r2, #0                   ; 02092040 0020a0e3
	bl       Sub_0208F448             ; 02092044 fff4ffeb
	ldr      r0, [r4]                 ; 02092048 000094e5
	mov      r1, #0x12                ; 0209204C 1210a0e3
	ldr      r0, [r0, #0x1c]          ; 02092050 1c0090e5
	cmp      r6, #2                   ; 02092054 020056e3
	str      r1, [r0, #0x14]          ; 02092058 141080e5
	ldreq    r0, [r4]                 ; 0209205C 00009405
	ldreq    r1, [r0, #0x1c]          ; 02092060 1c109005
	ldreq    r0, [r1, #0x14]          ; 02092064 14009105
	orreq    r0, r0, #0x800           ; 02092068 020b8003
	streq    r0, [r1, #0x14]          ; 0209206C 14008105
	ldr      r0, [r4]                 ; 02092070 000094e5
	ldr      r1, [r0, #0x1c]          ; 02092074 1c1090e5
	ldr      r0, [r1, #0x14]          ; 02092078 140091e5
	orr      r0, r0, #0x2000          ; 0209207C 020a80e3
	str      r0, [r1, #0x14]          ; 02092080 140081e5
	ldr      r0, [r4]                 ; 02092084 000094e5
	ldrsh    r0, [r0, #0x20]          ; 02092088 f002d0e1
	cmp      r0, #0                   ; 0209208C 000050e3
	add      r0, sp, #4               ; 02092090 04008de2
	bne      .loc_020920A0            ; 02092094 0100001a
	bl       Sub_0208F194             ; 02092098 3df4ffeb
	b        .loc_020920A4            ; 0209209C 000000ea
.loc_020920A0:
	bl       Sub_0208F32C             ; 020920A0 a1f4ffeb
.loc_020920A4:
	ldr      r0, [r4]                 ; 020920A4 000094e5
	ldr      r0, [r0, #0x24]          ; 020920A8 240090e5
	bl       MsgFreeSlot_021065F0     ; 020920AC 4fd101eb
	add      sp, sp, #0x7c            ; 020920B0 7cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020920B4 f887bde8
	.word    0x02232738          ; 020920B8
	.word    0x0000021A          ; 020920BC
	.word    0x021528A5          ; 020920C0
	.word    0x021528D7          ; 020920C4
	.word    0x02152958          ; 020920C8


Sub_020920CC::
; Contains a loop
; arm at 0x020920CC, 0x33C bytes
; calls: MiCpuFill8, Sub_0208F35C, MsgSetupPack4, Sub_0208F584, Sub_020CBBB8, Sub_020CBC10, Sub_020CBBE4, Thunk_020CBC28 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020920CC f04f2de9
	sub      sp, sp, #0x7c            ; 020920D0 7cd04de2
	movs     r8, r0                   ; 020920D4 0080b0e1
	add      sb, sp, #4               ; 020920D8 04908de2
	mov      r6, r1                   ; 020920DC 0160a0e1
	mov      r7, #0                   ; 020920E0 0070a0e3
	addmi    sp, sp, #0x7c            ; 020920E4 7cd08d42
	popmi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020920E8 f08fbd48
	mov      r5, r7                   ; 020920EC 0750a0e1
	mov      r0, sb                   ; 020920F0 0900a0e1
	mov      r1, r5                   ; 020920F4 0510a0e1
	mov      r2, #0x78                ; 020920F8 7820a0e3
	bl       MiCpuFill8               ; 020920FC a1d7fdeb
	bl       Sub_0208F35C             ; 02092100 95f4ffeb
	ldr      r4, [pc, #0x2f8]         ; 02092104 f8429fe5
	mov      r1, r5                   ; 02092108 0510a0e1
	ldr      r0, [r4]                 ; 0209210C 000094e5
	ldr      r0, [r0, #0x24]          ; 02092110 240090e5
	bl       MsgSetupPack4            ; 02092114 0ed101eb
	ldr      r1, [r4]                 ; 02092118 001094e5
	mov      r0, #0x2c                ; 0209211C 2c00a0e3
	ldr      r1, [r1, #0x1c]          ; 02092120 1c1091e5
	add      r1, r1, #0x98            ; 02092124 981081e2
	bl       Sub_0208F584             ; 02092128 15f5ffeb
	cmp      r8, #9                   ; 0209212C 090058e3
	bge      .loc_02092194            ; 02092130 170000aa
	mov      r4, sb                   ; 02092134 0940a0e1
.loc_02092138:
	mov      r0, r8                   ; 02092138 0800a0e1
	mov      r1, r6                   ; 0209213C 0610a0e1
	mov      r2, r5                   ; 02092140 0520a0e1
	bl       Sub_020CBBB8             ; 02092144 9be600eb
	add      r1, r5, #1               ; 02092148 011085e2
	add      r2, sb, r5, lsl #1       ; 0209214C 852089e0
	lsl      r1, r1, #0x10            ; 02092150 0118a0e1
	asr      r5, r1, #0x10            ; 02092154 4158a0e1
	strh     r0, [r2, #0x34]          ; 02092158 b403c2e1
	cmp      r5, #9                   ; 0209215C 090055e3
	blt      .loc_02092138            ; 02092160 f4ffffba
	mov      r5, #0                   ; 02092164 0050a0e3
.loc_02092168:
	mov      r0, r8                   ; 02092168 0800a0e1
	mov      r1, r5                   ; 0209216C 0510a0e1
	bl       Sub_020CBC10             ; 02092170 a6e600eb
	add      r1, r5, #1               ; 02092174 011085e2
	add      r2, r4, r5               ; 02092178 052084e0
	lsl      r1, r1, #0x10            ; 0209217C 0118a0e1
	asr      r5, r1, #0x10            ; 02092180 4158a0e1
	strb     r0, [r2, #0x46]          ; 02092184 4600c2e5
	cmp      r5, #3                   ; 02092188 030055e3
	blt      .loc_02092168            ; 0209218C f5ffffba
	b        .loc_020921F0            ; 02092190 160000ea
.loc_02092194:
	sub      r0, r8, #9               ; 02092194 090048e2
	lsl      r0, r0, #0x10            ; 02092198 0008a0e1
	asr      r4, r0, #0x10            ; 0209219C 4048a0e1
.loc_020921A0:
	mov      r0, r4                   ; 020921A0 0400a0e1
	mov      r1, r6                   ; 020921A4 0610a0e1
	mov      r2, r5                   ; 020921A8 0520a0e1
	bl       Sub_020CBBE4             ; 020921AC 8ce600eb
	add      r1, r5, #1               ; 020921B0 011085e2
	add      r2, sb, r5, lsl #1       ; 020921B4 852089e0
	lsl      r1, r1, #0x10            ; 020921B8 0118a0e1
	asr      r5, r1, #0x10            ; 020921BC 4158a0e1
	strh     r0, [r2, #0x34]          ; 020921C0 b403c2e1
	cmp      r5, #9                   ; 020921C4 090055e3
	blt      .loc_020921A0            ; 020921C8 f4ffffba
	sub      r0, r8, #9               ; 020921CC 090048e2
	lsl      r0, r0, #0x10            ; 020921D0 0008a0e1
	asr      r0, r0, #0x10            ; 020921D4 4008a0e1
	bl       Thunk_020CBC28           ; 020921D8 92e600eb
	mvn      r1, #0                   ; 020921DC 0010e0e3
	strb     r1, [sp, #0x4c]          ; 020921E0 4c10cde5
	ldrsb    r1, [sp, #0x4c]          ; 020921E4 dc14dde1
	strb     r0, [sp, #0x4a]          ; 020921E8 4a00cde5
	strb     r1, [sp, #0x4b]          ; 020921EC 4b10cde5
.loc_020921F0:
	mov      r6, #0                   ; 020921F0 0060a0e3
	ldr      r5, [pc, #0x208]         ; 020921F4 08529fe5
	mov      r4, r6                   ; 020921F8 0640a0e1
	mov      r8, #0x80                ; 020921FC 8080a0e3
	mov      fp, #2                   ; 02092200 02b0a0e3
.loc_02092204:
	add      r0, r4, r4, lsr #31      ; 02092204 a40f84e0
	asr      r0, r0, #1               ; 02092208 c000a0e1
	lsl      sl, r0, #4               ; 0209220C 00a2a0e1
	tst      r4, #1                   ; 02092210 010014e3
	add      r0, r4, #0x25            ; 02092214 250084e2
	beq      .loc_020922BC            ; 02092218 2700000a
	add      r0, r0, #0xa00           ; 0209221C 0a0c80e2
	bl       MsgGetStringBank7        ; 02092220 93d001eb
	mov      r3, r0                   ; 02092224 0030a0e1
	mov      r0, r8                   ; 02092228 0800a0e1
	mov      r1, sl                   ; 0209222C 0a10a0e1
	mov      r2, fp                   ; 02092230 0b20a0e1
	bl       Sub_0208F448             ; 02092234 83f4ffeb
	str      r7, [sp]                 ; 02092238 00708de5
	ldr      r3, [r5]                 ; 0209223C 003095e5
	add      r0, sb, r4, lsl #1       ; 02092240 840089e0
	ldrsh    r0, [r0, #0x34]          ; 02092244 f403d0e1
	ldr      r3, [r3, #0x1c]          ; 02092248 1c3093e5
	mov      r2, #4                   ; 0209224C 0420a0e3
	add      r3, r3, #0x2c4           ; 02092250 b13f83e2
	asr      r1, r0, #0x1f            ; 02092254 c01fa0e1
	add      r3, r3, #0x800           ; 02092258 023b83e2
	bl       NumberToText             ; 0209225C d54b00eb
	ldr      r3, [r5]                 ; 02092260 003095e5
	mov      r0, #0xa8                ; 02092264 a800a0e3
	ldr      r3, [r3, #0x1c]          ; 02092268 1c3093e5
	mov      r1, sl                   ; 0209226C 0a10a0e1
	add      r3, r3, #0x2c4           ; 02092270 b13f83e2
	mov      r2, r7                   ; 02092274 0720a0e1
	add      r3, r3, #0x800           ; 02092278 023b83e2
	bl       Sub_0208F448             ; 0209227C 71f4ffeb
	ldr      r1, [r5]                 ; 02092280 001095e5
	mov      r0, #0x15                ; 02092284 1500a0e3
	ldr      r1, [r1, #0x1c]          ; 02092288 1c1091e5
	add      r1, r1, #0x2c4           ; 0209228C b11f81e2
	add      r1, r1, #0x800           ; 02092290 021b81e2
	bl       Sub_0208F584             ; 02092294 baf4ffeb
	ldr      r3, [r5]                 ; 02092298 003095e5
	mov      r1, sl                   ; 0209229C 0a10a0e1
	ldr      r3, [r3, #0x1c]          ; 020922A0 1c3093e5
	mov      r0, #0xc8                ; 020922A4 c800a0e3
	add      r3, r3, #0x2c4           ; 020922A8 b13f83e2
	mov      r2, r7                   ; 020922AC 0720a0e1
	add      r3, r3, #0x800           ; 020922B0 023b83e2
	bl       Sub_0208F448             ; 020922B4 63f4ffeb
	b        .loc_02092358            ; 020922B8 260000ea
.loc_020922BC:
	add      r0, r0, #0xa00           ; 020922BC 0a0c80e2
	bl       MsgGetStringBank7        ; 020922C0 6bd001eb
	mov      r3, r0                   ; 020922C4 0030a0e1
	mov      r0, #0x10                ; 020922C8 1000a0e3
	mov      r1, sl                   ; 020922CC 0a10a0e1
	mov      r2, #2                   ; 020922D0 0220a0e3
	bl       Sub_0208F448             ; 020922D4 5bf4ffeb
	str      r6, [sp]                 ; 020922D8 00608de5
	ldr      r3, [r5]                 ; 020922DC 003095e5
	add      r0, sb, r4, lsl #1       ; 020922E0 840089e0
	ldrsh    r0, [r0, #0x34]          ; 020922E4 f403d0e1
	ldr      r3, [r3, #0x1c]          ; 020922E8 1c3093e5
	mov      r2, #4                   ; 020922EC 0420a0e3
	add      r3, r3, #0x2c4           ; 020922F0 b13f83e2
	asr      r1, r0, #0x1f            ; 020922F4 c01fa0e1
	add      r3, r3, #0x800           ; 020922F8 023b83e2
	bl       NumberToText             ; 020922FC ad4b00eb
	ldr      r3, [r5]                 ; 02092300 003095e5
	mov      r0, #0x38                ; 02092304 3800a0e3
	ldr      r3, [r3, #0x1c]          ; 02092308 1c3093e5
	mov      r1, sl                   ; 0209230C 0a10a0e1
	add      r3, r3, #0x2c4           ; 02092310 b13f83e2
	mov      r2, r6                   ; 02092314 0620a0e1
	add      r3, r3, #0x800           ; 02092318 023b83e2
	bl       Sub_0208F448             ; 0209231C 49f4ffeb
	ldr      r1, [r5]                 ; 02092320 001095e5
	mov      r0, #0x15                ; 02092324 1500a0e3
	ldr      r1, [r1, #0x1c]          ; 02092328 1c1091e5
	add      r1, r1, #0x2c4           ; 0209232C b11f81e2
	add      r1, r1, #0x800           ; 02092330 021b81e2
	bl       Sub_0208F584             ; 02092334 92f4ffeb
	ldr      r3, [r5]                 ; 02092338 003095e5
	mov      r1, sl                   ; 0209233C 0a10a0e1
	ldr      r3, [r3, #0x1c]          ; 02092340 1c3093e5
	mov      r0, #0x58                ; 02092344 5800a0e3
	add      r3, r3, #0x2c4           ; 02092348 b13f83e2
	mov      r2, r6                   ; 0209234C 0620a0e1
	add      r3, r3, #0x800           ; 02092350 023b83e2
	bl       Sub_0208F448             ; 02092354 3bf4ffeb
.loc_02092358:
	add      r0, r4, #1               ; 02092358 010084e2
	lsl      r0, r0, #0x10            ; 0209235C 0008a0e1
	asr      r4, r0, #0x10            ; 02092360 4048a0e1
	cmp      r4, #9                   ; 02092364 090054e3
	blt      .loc_02092204            ; 02092368 a5ffffba
	ldr      r4, [pc, #0x90]          ; 0209236C 90409fe5
	mov      r0, #0x16                ; 02092370 1600a0e3
	ldr      r1, [r4]                 ; 02092374 001094e5
	ldr      r1, [r1, #0x1c]          ; 02092378 1c1091e5
	add      r1, r1, #0x2c4           ; 0209237C b11f81e2
	add      r1, r1, #0x800           ; 02092380 021b81e2
	bl       Sub_0208F584             ; 02092384 7ef4ffeb
	ldr      r1, [r4]                 ; 02092388 001094e5
	mov      r0, #0x78                ; 0209238C 7800a0e3
	ldr      r2, [r1, #0x1c]          ; 02092390 1c2091e5
	mov      r1, #0x40                ; 02092394 4010a0e3
	add      r2, r2, #0x2c4           ; 02092398 b12f82e2
	add      r3, r2, #0x800           ; 0209239C 023b82e2
	mov      r2, #2                   ; 020923A0 0220a0e3
	bl       Sub_0208F448             ; 020923A4 27f4ffeb
	ldr      r0, [r4]                 ; 020923A8 000094e5
	mov      r1, #0x80                ; 020923AC 8010a0e3
	ldr      r0, [r0, #0x1c]          ; 020923B0 1c0090e5
	str      r1, [r0, #0x14]          ; 020923B4 141080e5
	ldr      r0, [r4]                 ; 020923B8 000094e5
	ldr      r1, [r0, #0x1c]          ; 020923BC 1c1090e5
	ldr      r0, [r1, #0x14]          ; 020923C0 140091e5
	orr      r0, r0, #0x2000          ; 020923C4 020a80e3
	str      r0, [r1, #0x14]          ; 020923C8 140081e5
	ldr      r0, [r4]                 ; 020923CC 000094e5
	ldrsh    r0, [r0, #0x20]          ; 020923D0 f002d0e1
	cmp      r0, #0                   ; 020923D4 000050e3
	add      r0, sp, #4               ; 020923D8 04008de2
	bne      .loc_020923E8            ; 020923DC 0100001a
	bl       Sub_0208F194             ; 020923E0 6bf3ffeb
	b        .loc_020923EC            ; 020923E4 000000ea
.loc_020923E8:
	bl       Sub_0208F32C             ; 020923E8 cff3ffeb
.loc_020923EC:
	ldr      r0, [pc, #0x10]          ; 020923EC 10009fe5
	ldr      r0, [r0]                 ; 020923F0 000090e5
	ldr      r0, [r0, #0x24]          ; 020923F4 240090e5
	bl       MsgFreeSlot_021065F0     ; 020923F8 7cd001eb
	add      sp, sp, #0x7c            ; 020923FC 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02092400 f08fbde8
	.word    0x02232738          ; 02092404


Sub_02092408::
; General logic (not yet identified)
; arm at 0x02092408, 0x110 bytes
; calls: MiCpuFill8, Sub_0208F35C, MsgSetupPack4, Sub_0208F584, ItemGetRecord, MsgGetStringBank7, Sub_0208F448, Format_0210659C ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02092408 f8402de9
	sub      sp, sp, #0x78            ; 0209240C 78d04de2
	movs     r7, r0                   ; 02092410 0070b0e1
	addmi    sp, sp, #0x78            ; 02092414 78d08d42
	popmi    {r3, r4, r5, r6, r7, pc} ; 02092418 f880bd48
	add      r4, sp, #0               ; 0209241C 00408de2
	mov      r6, #0                   ; 02092420 0060a0e3
	mov      r0, r4                   ; 02092424 0400a0e1
	mov      r1, r6                   ; 02092428 0610a0e1
	mov      r2, #0x78                ; 0209242C 7820a0e3
	bl       MiCpuFill8               ; 02092430 d4d6fdeb
	bl       Sub_0208F35C             ; 02092434 c8f3ffeb
	ldr      r5, [pc, #0xd4]          ; 02092438 d4509fe5
	mov      r1, r6                   ; 0209243C 0610a0e1
	ldr      r0, [r5]                 ; 02092440 000095e5
	ldr      r0, [r0, #0x24]          ; 02092444 240090e5
	bl       MsgSetupPack4            ; 02092448 41d001eb
	ldr      r1, [r5]                 ; 0209244C 001095e5
	mov      r0, #0x2d                ; 02092450 2d00a0e3
	ldr      r1, [r1, #0x1c]          ; 02092454 1c1091e5
	add      r1, r1, #0x98            ; 02092458 981081e2
	bl       Sub_0208F584             ; 0209245C 48f4ffeb
	mov      r0, r7                   ; 02092460 0700a0e1
	bl       ItemGetRecord            ; 02092464 1e6900eb
	ldrsh    r0, [r0, #4]             ; 02092468 f400d0e1
	bl       MsgGetStringBank7        ; 0209246C 00d001eb
	mov      r3, r0                   ; 02092470 0030a0e1
	mov      r0, #0x10                ; 02092474 1000a0e3
	mov      r1, r6                   ; 02092478 0610a0e1
	mov      r2, r6                   ; 0209247C 0620a0e1
	bl       Sub_0208F448             ; 02092480 f0f3ffeb
	mov      r0, r7                   ; 02092484 0700a0e1
	bl       ItemGetRecord            ; 02092488 156900eb
	ldrsh    r1, [r0, #6]             ; 0209248C f610d0e1
	ldr      r0, [r5]                 ; 02092490 000095e5
	ldr      r0, [r0, #0x24]          ; 02092494 240090e5
	bl       Format_0210659C          ; 02092498 3fd001eb
	mov      r3, r0                   ; 0209249C 0030a0e1
	mov      r0, r6                   ; 020924A0 0600a0e1
	mov      r2, r6                   ; 020924A4 0620a0e1
	mov      r1, #0x20                ; 020924A8 2010a0e3
	bl       Sub_0208F4E4             ; 020924AC 0cf4ffeb
	mov      r0, #0x12                ; 020924B0 1200a0e3
	strb     r0, [sp, #0x58]          ; 020924B4 5800cde5
	ldr      r0, [r5]                 ; 020924B8 000095e5
	mov      r1, #1                   ; 020924BC 0110a0e3
	ldr      r0, [r0, #0x1c]          ; 020924C0 1c0090e5
	str      r1, [r0, #0x14]          ; 020924C4 141080e5
	ldr      r0, [r5]                 ; 020924C8 000095e5
	ldr      r1, [r0, #0x1c]          ; 020924CC 1c1090e5
	ldr      r0, [r1, #0x14]          ; 020924D0 140091e5
	orr      r0, r0, #0x2000          ; 020924D4 020a80e3
	str      r0, [r1, #0x14]          ; 020924D8 140081e5
	ldr      r0, [r5]                 ; 020924DC 000095e5
	ldrsh    r0, [r0, #0x20]          ; 020924E0 f002d0e1
	cmp      r0, #0                   ; 020924E4 000050e3
	mov      r0, r4                   ; 020924E8 0400a0e1
	bne      .loc_020924F8            ; 020924EC 0100001a
	bl       Sub_0208F194             ; 020924F0 27f3ffeb
	b        .loc_020924FC            ; 020924F4 000000ea
.loc_020924F8:
	bl       Sub_0208F32C             ; 020924F8 8bf3ffeb
.loc_020924FC:
	ldr      r0, [pc, #0x10]          ; 020924FC 10009fe5
	ldr      r0, [r0]                 ; 02092500 000090e5
	ldr      r0, [r0, #0x24]          ; 02092504 240090e5
	bl       MsgFreeSlot_021065F0     ; 02092508 38d001eb
	add      sp, sp, #0x78            ; 0209250C 78d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02092510 f880bde8
	.word    0x02232738          ; 02092514


Sub_02092518::
; Contains a loop
; arm at 0x02092518, 0x4B4 bytes
; calls: MiCpuFill8, Sub_0208F35C, MsgSetupPack4, Sub_0208F584, Sub_020AE97C, Sub_020AEB70, Sub_020CBC38, Sub_020AEBE4 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02092518 f04f2de9
	sub      sp, sp, #0x7c            ; 0209251C 7cd04de2
	movs     sl, r0                   ; 02092520 00a0b0e1
	add      r4, sp, #4               ; 02092524 04408de2
	addmi    sp, sp, #0x7c            ; 02092528 7cd08d42
	popmi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0209252C f08fbd48
	mov      r5, #0                   ; 02092530 0050a0e3
	mov      r0, r4                   ; 02092534 0400a0e1
	mov      r1, r5                   ; 02092538 0510a0e1
	mov      r2, #0x78                ; 0209253C 7820a0e3
	bl       MiCpuFill8               ; 02092540 90d6fdeb
	bl       Sub_0208F35C             ; 02092544 84f3ffeb
	ldr      r6, [pc, #0x478]         ; 02092548 78649fe5
	mov      r1, r5                   ; 0209254C 0510a0e1
	ldr      r0, [r6]                 ; 02092550 000096e5
	ldr      r0, [r0, #0x24]          ; 02092554 240090e5
	bl       MsgSetupPack4            ; 02092558 fdcf01eb
	ldr      r1, [r6]                 ; 0209255C 001096e5
	mov      r0, #0x2e                ; 02092560 2e00a0e3
	ldr      r1, [r1, #0x1c]          ; 02092564 1c1091e5
	add      r1, r1, #0x98            ; 02092568 981081e2
	bl       Sub_0208F584             ; 0209256C 04f4ffeb
	mov      r0, sl                   ; 02092570 0a00a0e1
	bl       Sub_020AE97C             ; 02092574 007100eb
	strb     r0, [sp, #0x67]          ; 02092578 6700cde5
	mov      r0, sl                   ; 0209257C 0a00a0e1
	strb     r5, [sp, #0x68]          ; 02092580 6850cde5
	bl       Sub_020AEB70             ; 02092584 797100eb
	strb     r0, [sp, #0x69]          ; 02092588 6900cde5
	ldrsb    r2, [sp, #0x69]          ; 0209258C d926dde1
	mov      r0, sl                   ; 02092590 0a00a0e1
	mov      r1, r5                   ; 02092594 0510a0e1
	bl       Sub_020CBC38             ; 02092598 a6e500eb
	strb     r0, [sp, #0x6a]          ; 0209259C 6a00cde5
	mov      r0, sl                   ; 020925A0 0a00a0e1
	bl       Sub_020AEBE4             ; 020925A4 8e7100eb
	strb     r0, [sp, #0x6b]          ; 020925A8 6b00cde5
	ldrsb    r2, [sp, #0x6b]          ; 020925AC db26dde1
	mov      r0, sl                   ; 020925B0 0a00a0e1
	mov      r1, #1                   ; 020925B4 0110a0e3
	bl       Sub_020CBC38             ; 020925B8 9ee500eb
	strb     r0, [sp, #0x6c]          ; 020925BC 6c00cde5
	mov      r3, r5                   ; 020925C0 0530a0e1
	mvn      r2, #0                   ; 020925C4 0020e0e3
.loc_020925C8:
	add      r0, r3, #1               ; 020925C8 010083e2
	lsl      r0, r0, #0x10            ; 020925CC 0008a0e1
	add      r1, r4, r3               ; 020925D0 031084e0
	asr      r3, r0, #0x10            ; 020925D4 4038a0e1
	strb     r2, [r1, #0x69]          ; 020925D8 6920c1e5
	cmp      r3, #4                   ; 020925DC 040053e3
	blt      .loc_020925C8            ; 020925E0 f8ffffba
	mov      r6, #0                   ; 020925E4 0060a0e3
.loc_020925E8:
	ldrsb    r0, [sp, #0x69]          ; 020925E8 d906dde1
	mov      r1, r6                   ; 020925EC 0610a0e1
	bl       Sub_020CBC10             ; 020925F0 86e500eb
	add      r1, r6, #1               ; 020925F4 011086e2
	lsl      r2, r1, #0x10            ; 020925F8 0128a0e1
	add      r3, r5, #1               ; 020925FC 013085e2
	lsl      r1, r3, #0x10            ; 02092600 0318a0e1
	add      r3, r4, r5               ; 02092604 053084e0
	asr      r6, r2, #0x10            ; 02092608 4268a0e1
	strb     r0, [r3, #0x69]          ; 0209260C 6900c3e5
	cmp      r6, #3                   ; 02092610 030056e3
	asr      r5, r1, #0x10            ; 02092614 4158a0e1
	blt      .loc_020925E8            ; 02092618 f2ffffba
	ldrsb    r0, [sp, #0x6b]          ; 0209261C db06dde1
	bl       Thunk_020CBC28           ; 02092620 80e500eb
	mov      r2, #0                   ; 02092624 0020a0e3
	mov      r3, r2                   ; 02092628 0230a0e1
.loc_0209262C:
	add      r1, r4, r3               ; 0209262C 031084e0
	ldrsb    r1, [r1, #0x69]          ; 02092630 d916d1e1
	cmp      r0, r1                   ; 02092634 010050e1
	addeq    r1, r2, #1               ; 02092638 01108202
	lsleq    r1, r1, #0x10            ; 0209263C 0118a001
	asreq    r2, r1, #0x10            ; 02092640 4128a001
	add      r1, r3, #1               ; 02092644 011083e2
	lsl      r1, r1, #0x10            ; 02092648 0118a0e1
	asr      r3, r1, #0x10            ; 0209264C 4138a0e1
	cmp      r3, #3                   ; 02092650 030053e3
	blt      .loc_0209262C            ; 02092654 f4ffffba
	ldr      r4, [pc, #0x368]         ; 02092658 68439fe5
	cmp      r2, #0                   ; 0209265C 000052e3
	addeq    r1, sp, #0x6d            ; 02092660 6d108d02
	strbeq   r0, [r1, r5]             ; 02092664 0500c107
	ldr      r1, [r4]                 ; 02092668 001094e5
	mov      r0, #0x17                ; 0209266C 1700a0e3
	ldr      r1, [r1, #0x1c]          ; 02092670 1c1091e5
	add      r1, r1, #0x2c4           ; 02092674 b11f81e2
	add      r1, r1, #0x800           ; 02092678 021b81e2
	bl       Sub_0208F584             ; 0209267C c0f3ffeb
	ldr      r0, [r4]                 ; 02092680 000094e5
	mov      r8, #0                   ; 02092684 0080a0e3
	ldr      r0, [r0, #0x1c]          ; 02092688 1c0090e5
	mov      r7, #2                   ; 0209268C 0270a0e3
	add      r3, r0, #0x2c4           ; 02092690 b13f80e2
	mov      sb, #8                   ; 02092694 0890a0e3
	mov      r0, sb                   ; 02092698 0900a0e1
	mov      r1, r8                   ; 0209269C 0810a0e1
	mov      r2, r7                   ; 020926A0 0720a0e1
	add      r3, r3, #0x800           ; 020926A4 023b83e2
	bl       Sub_0208F448             ; 020926A8 66f3ffeb
	str      r8, [sp]                 ; 020926AC 00808de5
	ldr      r1, [r4]                 ; 020926B0 001094e5
	mov      r6, #3                   ; 020926B4 0360a0e3
	ldr      r1, [r1, #0x1c]          ; 020926B8 1c1091e5
	ldrsb    r0, [sp, #0x67]          ; 020926BC d706dde1
	add      r1, r1, #0x2c4           ; 020926C0 b11f81e2
	add      r3, r1, #0x800           ; 020926C4 023b81e2
	asr      r1, r0, #0x1f            ; 020926C8 c01fa0e1
	mov      r2, r6                   ; 020926CC 0620a0e1
	bl       NumberToText             ; 020926D0 b84a00eb
	ldr      r3, [r4]                 ; 020926D4 003094e5
	mov      r5, #0xb0                ; 020926D8 b050a0e3
	ldr      r3, [r3, #0x1c]          ; 020926DC 1c3093e5
	mov      r0, r5                   ; 020926E0 0500a0e1
	add      r3, r3, #0x2c4           ; 020926E4 b13f83e2
	mov      r1, r8                   ; 020926E8 0810a0e1
	mov      r2, r8                   ; 020926EC 0820a0e1
	add      r3, r3, #0x800           ; 020926F0 023b83e2
	bl       Sub_0208F448             ; 020926F4 53f3ffeb
	ldr      r1, [r4]                 ; 020926F8 001094e5
	mov      r0, #0x1b                ; 020926FC 1b00a0e3
	ldr      r1, [r1, #0x1c]          ; 02092700 1c1091e5
	add      r1, r1, #0x2c4           ; 02092704 b11f81e2
	add      r1, r1, #0x800           ; 02092708 021b81e2
	bl       Sub_0208F584             ; 0209270C 9cf3ffeb
	ldr      r3, [r4]                 ; 02092710 003094e5
	mov      fp, #0xc8                ; 02092714 c8b0a0e3
	ldr      r3, [r3, #0x1c]          ; 02092718 1c3093e5
	mov      r0, fp                   ; 0209271C 0b00a0e1
	add      r3, r3, #0x2c4           ; 02092720 b13f83e2
	mov      r1, r8                   ; 02092724 0810a0e1
	mov      r2, r8                   ; 02092728 0820a0e1
	add      r3, r3, #0x800           ; 0209272C 023b83e2
	bl       Sub_0208F448             ; 02092730 44f3ffeb
	ldr      r1, [r4]                 ; 02092734 001094e5
	mov      r0, #0x18                ; 02092738 1800a0e3
	ldr      r1, [r1, #0x1c]          ; 0209273C 1c1091e5
	add      r1, r1, #0x2c4           ; 02092740 b11f81e2
	add      r1, r1, #0x800           ; 02092744 021b81e2
	bl       Sub_0208F584             ; 02092748 8df3ffeb
	ldr      r3, [r4]                 ; 0209274C 003094e5
	mov      r0, sb                   ; 02092750 0900a0e1
	ldr      r3, [r3, #0x1c]          ; 02092754 1c3093e5
	mov      r1, #0x10                ; 02092758 1010a0e3
	add      r3, r3, #0x2c4           ; 0209275C b13f83e2
	mov      r2, r7                   ; 02092760 0720a0e1
	add      r3, r3, #0x800           ; 02092764 023b83e2
	bl       Sub_0208F448             ; 02092768 36f3ffeb
	mov      r0, sl                   ; 0209276C 0a00a0e1
	bl       Sub_020AED78             ; 02092770 807100eb
	str      r8, [sp]                 ; 02092774 00808de5
	ldr      r3, [r4]                 ; 02092778 003094e5
	mov      r2, r6                   ; 0209277C 0620a0e1
	ldr      r3, [r3, #0x1c]          ; 02092780 1c3093e5
	asr      r1, r0, #0x1f            ; 02092784 c01fa0e1
	add      r3, r3, #0x2c4           ; 02092788 b13f83e2
	add      r3, r3, #0x800           ; 0209278C 023b83e2
	bl       NumberToText             ; 02092790 884a00eb
	ldr      r3, [r4]                 ; 02092794 003094e5
	mov      r0, r5                   ; 02092798 0500a0e1
	ldr      r3, [r3, #0x1c]          ; 0209279C 1c3093e5
	mov      r1, #0x10                ; 020927A0 1010a0e3
	add      r3, r3, #0x2c4           ; 020927A4 b13f83e2
	mov      r2, r8                   ; 020927A8 0820a0e1
	add      r3, r3, #0x800           ; 020927AC 023b83e2
	bl       Sub_0208F448             ; 020927B0 24f3ffeb
	ldr      r1, [r4]                 ; 020927B4 001094e5
	mov      r0, #0x1c                ; 020927B8 1c00a0e3
	ldr      r1, [r1, #0x1c]          ; 020927BC 1c1091e5
	add      r1, r1, #0x2c4           ; 020927C0 b11f81e2
	add      r1, r1, #0x800           ; 020927C4 021b81e2
	bl       Sub_0208F584             ; 020927C8 6df3ffeb
	ldr      r1, [r4]                 ; 020927CC 001094e5
	mov      r0, fp                   ; 020927D0 0b00a0e1
	ldr      r2, [r1, #0x1c]          ; 020927D4 1c2091e5
	mov      r1, #0x10                ; 020927D8 1010a0e3
	add      r3, r2, #0x2c4           ; 020927DC b13f82e2
	mov      r2, r8                   ; 020927E0 0820a0e1
	add      r3, r3, #0x800           ; 020927E4 023b83e2
	bl       Sub_0208F448             ; 020927E8 16f3ffeb
	ldr      r1, [r4]                 ; 020927EC 001094e5
	mov      r0, #0x19                ; 020927F0 1900a0e3
	ldr      r1, [r1, #0x1c]          ; 020927F4 1c1091e5
	add      r1, r1, #0x2c4           ; 020927F8 b11f81e2
	add      r1, r1, #0x800           ; 020927FC 021b81e2
	bl       Sub_0208F584             ; 02092800 5ff3ffeb
	ldr      r3, [r4]                 ; 02092804 003094e5
	mov      r5, #0x20                ; 02092808 2050a0e3
	ldr      r3, [r3, #0x1c]          ; 0209280C 1c3093e5
	mov      r0, sb                   ; 02092810 0900a0e1
	add      r3, r3, #0x2c4           ; 02092814 b13f83e2
	mov      r1, r5                   ; 02092818 0510a0e1
	mov      r2, r7                   ; 0209281C 0720a0e1
	add      r3, r3, #0x800           ; 02092820 023b83e2
	bl       Sub_0208F448             ; 02092824 07f3ffeb
	ldrsb    r0, [sp, #0x69]          ; 02092828 d906dde1
	add      r0, r0, #0x67            ; 0209282C 670080e2
	add      r0, r0, #0xa00           ; 02092830 0a0c80e2
	bl       MsgGetStringBank7        ; 02092834 0ecf01eb
	mov      sl, #0x68                ; 02092838 68a0a0e3
	mov      r3, r0                   ; 0209283C 0030a0e1
	mov      r0, sl                   ; 02092840 0a00a0e1
	mov      r1, r5                   ; 02092844 0510a0e1
	mov      r2, r8                   ; 02092848 0820a0e1
	bl       Sub_0208F448             ; 0209284C fdf2ffeb
	ldr      r1, [r4]                 ; 02092850 001094e5
	ldrsb    r0, [sp, #0x6a]          ; 02092854 da06dde1
	ldr      r1, [r1, #0x1c]          ; 02092858 1c1091e5
	mov      r2, r7                   ; 0209285C 0720a0e1
	add      r1, r1, #0x2c4           ; 02092860 b11f81e2
	add      r0, r0, #0x38            ; 02092864 380080e2
	add      r1, r1, #0x800           ; 02092868 021b81e2
	bl       MsgCopyStringPack1       ; 0209286C 40e300eb
	ldr      r3, [r4]                 ; 02092870 003094e5
	mov      r6, #0xb8                ; 02092874 b860a0e3
	ldr      r3, [r3, #0x1c]          ; 02092878 1c3093e5
	mov      r1, r5                   ; 0209287C 0510a0e1
	add      r3, r3, #0x2c4           ; 02092880 b13f83e2
	mov      r0, r6                   ; 02092884 0600a0e1
	mov      r2, r8                   ; 02092888 0820a0e1
	add      r3, r3, #0x800           ; 0209288C 023b83e2
	bl       Sub_0208F448             ; 02092890 ecf2ffeb
	ldr      r1, [r4]                 ; 02092894 001094e5
	mov      r0, #0x1a                ; 02092898 1a00a0e3
	ldr      r1, [r1, #0x1c]          ; 0209289C 1c1091e5
	add      r1, r1, #0x2c4           ; 020928A0 b11f81e2
	add      r1, r1, #0x800           ; 020928A4 021b81e2
	bl       Sub_0208F584             ; 020928A8 35f3ffeb
	ldr      r3, [r4]                 ; 020928AC 003094e5
	mov      r5, #0x30                ; 020928B0 3050a0e3
	ldr      r3, [r3, #0x1c]          ; 020928B4 1c3093e5
	mov      r0, sb                   ; 020928B8 0900a0e1
	add      r3, r3, #0x2c4           ; 020928BC b13f83e2
	mov      r1, r5                   ; 020928C0 0510a0e1
	mov      r2, r7                   ; 020928C4 0720a0e1
	add      r3, r3, #0x800           ; 020928C8 023b83e2
	bl       Sub_0208F448             ; 020928CC ddf2ffeb
	ldrsb    r0, [sp, #0x6b]          ; 020928D0 db06dde1
	add      r0, r0, #0x5e            ; 020928D4 5e0080e2
	add      r0, r0, #0xa00           ; 020928D8 0a0c80e2
	bl       MsgGetStringBank7        ; 020928DC e4ce01eb
	mov      r3, r0                   ; 020928E0 0030a0e1
	mov      r0, sl                   ; 020928E4 0a00a0e1
	mov      r1, r5                   ; 020928E8 0510a0e1
	mov      r2, r8                   ; 020928EC 0820a0e1
	bl       Sub_0208F448             ; 020928F0 d4f2ffeb
	ldr      r0, [r4]                 ; 020928F4 000094e5
	ldrsb    r3, [sp, #0x6c]          ; 020928F8 dc36dde1
	ldr      r0, [r0, #0x1c]          ; 020928FC 1c0090e5
	mov      r2, r7                   ; 02092900 0720a0e1
	add      r1, r0, #0x2c4           ; 02092904 b11f80e2
	add      r0, r3, #0x38            ; 02092908 380083e2
	add      r1, r1, #0x800           ; 0209290C 021b81e2
	bl       MsgCopyStringPack1       ; 02092910 17e300eb
	ldr      r1, [r4]                 ; 02092914 001094e5
	mov      r0, r6                   ; 02092918 0600a0e1
	ldr      r2, [r1, #0x1c]          ; 0209291C 1c2091e5
	mov      r1, r5                   ; 02092920 0510a0e1
	add      r3, r2, #0x2c4           ; 02092924 b13f82e2
	mov      r2, r8                   ; 02092928 0820a0e1
	add      r3, r3, #0x800           ; 0209292C 023b83e2
	bl       Sub_0208F448             ; 02092930 c4f2ffeb
	ldr      r1, [r4]                 ; 02092934 001094e5
	mov      r0, #0x16                ; 02092938 1600a0e3
	ldr      r1, [r1, #0x1c]          ; 0209293C 1c1091e5
	add      r1, r1, #0x2c4           ; 02092940 b11f81e2
	add      r1, r1, #0x800           ; 02092944 021b81e2
	bl       Sub_0208F584             ; 02092948 0df3ffeb
	ldr      r3, [r4]                 ; 0209294C 003094e5
	mov      r0, sb                   ; 02092950 0900a0e1
	ldr      r3, [r3, #0x1c]          ; 02092954 1c3093e5
	mov      r2, r7                   ; 02092958 0720a0e1
	add      r3, r3, #0x2c4           ; 0209295C b13f83e2
	mov      r1, #0x40                ; 02092960 4010a0e3
	add      r3, r3, #0x800           ; 02092964 023b83e2
	bl       Sub_0208F448             ; 02092968 b6f2ffeb
	ldr      r0, [r4]                 ; 0209296C 000094e5
	mov      r1, #0x200               ; 02092970 021ca0e3
	ldr      r0, [r0, #0x1c]          ; 02092974 1c0090e5
	str      r1, [r0, #0x14]          ; 02092978 141080e5
	ldr      r0, [r4]                 ; 0209297C 000094e5
	ldr      r1, [r0, #0x1c]          ; 02092980 1c1090e5
	ldr      r0, [r1, #0x14]          ; 02092984 140091e5
	orr      r0, r0, #0x2000          ; 02092988 020a80e3
	str      r0, [r1, #0x14]          ; 0209298C 140081e5
	ldr      r0, [r4]                 ; 02092990 000094e5
	ldrsh    r0, [r0, #0x20]          ; 02092994 f002d0e1
	cmp      r0, #0                   ; 02092998 000050e3
	add      r0, sp, #4               ; 0209299C 04008de2
	bne      .loc_020929AC            ; 020929A0 0100001a
	bl       Sub_0208F194             ; 020929A4 faf1ffeb
	b        .loc_020929B0            ; 020929A8 000000ea
.loc_020929AC:
	bl       Sub_0208F32C             ; 020929AC 5ef2ffeb
.loc_020929B0:
	ldr      r0, [pc, #0x10]          ; 020929B0 10009fe5
	ldr      r0, [r0]                 ; 020929B4 000090e5
	ldr      r0, [r0, #0x24]          ; 020929B8 240090e5
	bl       MsgFreeSlot_021065F0     ; 020929BC 0bcf01eb
	add      sp, sp, #0x7c            ; 020929C0 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020929C4 f08fbde8
	.word    0x02232738          ; 020929C8


Sub_020929CC::
; General logic (not yet identified)
; arm at 0x020929CC, 0x4BC bytes
; calls: MiCpuFill8, Sub_0208F35C, MsgSetupPack4, Sub_0208F584, SkillGetRecord, MsgGetStringBank7, Sub_0208F448, NumberToText ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 020929CC f8472de9
	sub      sp, sp, #0x9c            ; 020929D0 9cd04de2
	movs     r6, r0                   ; 020929D4 0060b0e1
	addmi    sp, sp, #0x9c            ; 020929D8 9cd08d42
	popmi    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020929DC f887bd48
	mov      r4, #0                   ; 020929E0 0040a0e3
	add      r0, sp, #4               ; 020929E4 04008de2
	mov      r1, r4                   ; 020929E8 0410a0e1
	mov      r2, #0x20                ; 020929EC 2020a0e3
	bl       MiCpuFill8               ; 020929F0 64d5fdeb
	add      r0, sp, #0x24            ; 020929F4 24008de2
	mov      r1, r4                   ; 020929F8 0410a0e1
	mov      r2, #0x78                ; 020929FC 7820a0e3
	bl       MiCpuFill8               ; 02092A00 60d5fdeb
	bl       Sub_0208F35C             ; 02092A04 54f2ffeb
	ldr      r5, [pc, #0x474]         ; 02092A08 74549fe5
	mov      r1, r4                   ; 02092A0C 0410a0e1
	ldr      r0, [r5]                 ; 02092A10 000095e5
	ldr      r0, [r0, #0x24]          ; 02092A14 240090e5
	bl       MsgSetupPack4            ; 02092A18 cdce01eb
	ldr      r1, [r5]                 ; 02092A1C 001095e5
	mov      r0, #0x2f                ; 02092A20 2f00a0e3
	ldr      r1, [r1, #0x1c]          ; 02092A24 1c1091e5
	add      r1, r1, #0x98            ; 02092A28 981081e2
	bl       Sub_0208F584             ; 02092A2C d4f2ffeb
	mov      r0, r6                   ; 02092A30 0600a0e1
	bl       SkillGetRecord           ; 02092A34 7b6700eb
	mov      r5, r0                   ; 02092A38 0050a0e1
	strb     r4, [sp, #0x7e]          ; 02092A3C 7e40cde5
	ldr      r0, [r5]                 ; 02092A40 000095e5
	ldrh     r0, [r0, #0xe]           ; 02092A44 be00d0e1
	lsl      r0, r0, #0x10            ; 02092A48 0008a0e1
	lsrs     r0, r0, #0x1f            ; 02092A4C a00fb0e1
	andne    r0, r4, #0xff            ; 02092A50 ff000412
	orrne    r0, r0, #1               ; 02092A54 01008013
	strbne   r0, [sp, #0x7e]          ; 02092A58 7e00cd15
	ldr      r0, [r5]                 ; 02092A5C 000095e5
	ldrh     r0, [r0, #0xe]           ; 02092A60 be00d0e1
	lsl      r0, r0, #0x11            ; 02092A64 8008a0e1
	lsrs     r0, r0, #0x1f            ; 02092A68 a00fb0e1
	ldrbne   r0, [sp, #0x7e]          ; 02092A6C 7e00dd15
	orrne    r0, r0, #2               ; 02092A70 02008013
	strbne   r0, [sp, #0x7e]          ; 02092A74 7e00cd15
	ldr      r0, [r5]                 ; 02092A78 000095e5
	ldrh     r0, [r0, #0xe]           ; 02092A7C be00d0e1
	lsl      r0, r0, #0x12            ; 02092A80 0009a0e1
	lsrs     r0, r0, #0x1f            ; 02092A84 a00fb0e1
	ldrbne   r0, [sp, #0x7e]          ; 02092A88 7e00dd15
	orrne    r0, r0, #4               ; 02092A8C 04008013
	strbne   r0, [sp, #0x7e]          ; 02092A90 7e00cd15
	ldr      r0, [r5]                 ; 02092A94 000095e5
	ldrh     r0, [r0, #0xe]           ; 02092A98 be00d0e1
	lsl      r0, r0, #0x13            ; 02092A9C 8009a0e1
	lsrs     r0, r0, #0x1f            ; 02092AA0 a00fb0e1
	ldrbne   r0, [sp, #0x7e]          ; 02092AA4 7e00dd15
	orrne    r0, r0, #8               ; 02092AA8 08008013
	strbne   r0, [sp, #0x7e]          ; 02092AAC 7e00cd15
	ldr      r0, [r5]                 ; 02092AB0 000095e5
	ldrh     r0, [r0, #0xe]           ; 02092AB4 be00d0e1
	lsl      r0, r0, #0x14            ; 02092AB8 000aa0e1
	lsrs     r0, r0, #0x1f            ; 02092ABC a00fb0e1
	ldrbne   r0, [sp, #0x7e]          ; 02092AC0 7e00dd15
	orrne    r0, r0, #0x10            ; 02092AC4 10008013
	strbne   r0, [sp, #0x7e]          ; 02092AC8 7e00cd15
	ldr      r0, [r5]                 ; 02092ACC 000095e5
	ldrh     r0, [r0, #0xe]           ; 02092AD0 be00d0e1
	lsl      r0, r0, #0x18            ; 02092AD4 000ca0e1
	lsr      r0, r0, #0x1c            ; 02092AD8 200ea0e1
	strb     r0, [sp, #0x7f]          ; 02092ADC 7f00cde5
	ldr      r0, [r5]                 ; 02092AE0 000095e5
	ldrsb    r0, [r0, #4]             ; 02092AE4 d400d0e1
	strb     r0, [sp, #0x80]          ; 02092AE8 8000cde5
	ldr      r0, [r5]                 ; 02092AEC 000095e5
	ldrsh    r0, [r0, #0x1a]          ; 02092AF0 fa01d0e1
	bl       MsgGetStringBank7        ; 02092AF4 5ece01eb
	mov      r4, #0                   ; 02092AF8 0040a0e3
	mov      r8, #8                   ; 02092AFC 0880a0e3
	mov      r3, r0                   ; 02092B00 0030a0e1
	mov      r0, r8                   ; 02092B04 0800a0e1
	mov      r1, r4                   ; 02092B08 0410a0e1
	mov      r2, r4                   ; 02092B0C 0420a0e1
	bl       Sub_0208F448             ; 02092B10 4cf2ffeb
	ldr      r6, [pc, #0x368]         ; 02092B14 68639fe5
	mov      r0, #0x1e                ; 02092B18 1e00a0e3
	ldr      r1, [r6]                 ; 02092B1C 001096e5
	ldr      r1, [r1, #0x1c]          ; 02092B20 1c1091e5
	add      r1, r1, #0x2c4           ; 02092B24 b11f81e2
	add      r1, r1, #0x800           ; 02092B28 021b81e2
	bl       Sub_0208F584             ; 02092B2C 94f2ffeb
	ldr      r3, [r6]                 ; 02092B30 003096e5
	mov      r7, #0x10                ; 02092B34 1070a0e3
	ldr      r3, [r3, #0x1c]          ; 02092B38 1c3093e5
	mov      sl, #2                   ; 02092B3C 02a0a0e3
	add      r3, r3, #0x2c4           ; 02092B40 b13f83e2
	mov      r0, r8                   ; 02092B44 0800a0e1
	mov      r1, r7                   ; 02092B48 0710a0e1
	mov      r2, sl                   ; 02092B4C 0a20a0e1
	add      r3, r3, #0x800           ; 02092B50 023b83e2
	bl       Sub_0208F448             ; 02092B54 3bf2ffeb
	ldr      r1, [r6]                 ; 02092B58 001096e5
	mov      r0, #0x1f                ; 02092B5C 1f00a0e3
	ldr      r1, [r1, #0x1c]          ; 02092B60 1c1091e5
	add      r1, r1, #0x2c4           ; 02092B64 b11f81e2
	add      r1, r1, #0x800           ; 02092B68 021b81e2
	bl       Sub_0208F584             ; 02092B6C 84f2ffeb
	ldr      r3, [r6]                 ; 02092B70 003096e5
	mov      sb, #0x20                ; 02092B74 2090a0e3
	ldr      r3, [r3, #0x1c]          ; 02092B78 1c3093e5
	mov      r0, r8                   ; 02092B7C 0800a0e1
	add      r3, r3, #0x2c4           ; 02092B80 b13f83e2
	mov      r1, sb                   ; 02092B84 0910a0e1
	mov      r2, sl                   ; 02092B88 0a20a0e1
	add      r3, r3, #0x800           ; 02092B8C 023b83e2
	bl       Sub_0208F448             ; 02092B90 2cf2ffeb
	ldr      r1, [r6]                 ; 02092B94 001096e5
	mov      r0, sb                   ; 02092B98 0900a0e1
	ldr      r1, [r1, #0x1c]          ; 02092B9C 1c1091e5
	add      r1, r1, #0x2c4           ; 02092BA0 b11f81e2
	add      r1, r1, #0x800           ; 02092BA4 021b81e2
	bl       Sub_0208F584             ; 02092BA8 75f2ffeb
	ldr      r3, [r6]                 ; 02092BAC 003096e5
	mov      r0, r8                   ; 02092BB0 0800a0e1
	ldr      r3, [r3, #0x1c]          ; 02092BB4 1c3093e5
	mov      r8, #0x30                ; 02092BB8 3080a0e3
	add      r3, r3, #0x2c4           ; 02092BBC b13f83e2
	mov      r1, r8                   ; 02092BC0 0810a0e1
	mov      r2, sl                   ; 02092BC4 0a20a0e1
	add      r3, r3, #0x800           ; 02092BC8 023b83e2
	bl       Sub_0208F448             ; 02092BCC 1df2ffeb
	ldr      r1, [r6]                 ; 02092BD0 001096e5
	mov      r0, #0x21                ; 02092BD4 2100a0e3
	ldr      r1, [r1, #0x1c]          ; 02092BD8 1c1091e5
	add      r1, r1, #0x2c4           ; 02092BDC b11f81e2
	add      r1, r1, #0x800           ; 02092BE0 021b81e2
	bl       Sub_0208F584             ; 02092BE4 66f2ffeb
	ldr      r3, [r6]                 ; 02092BE8 003096e5
	mov      r1, r7                   ; 02092BEC 0710a0e1
	ldr      r3, [r3, #0x1c]          ; 02092BF0 1c3093e5
	mov      r7, #0x80                ; 02092BF4 8070a0e3
	add      r3, r3, #0x2c4           ; 02092BF8 b13f83e2
	mov      r0, r7                   ; 02092BFC 0700a0e1
	mov      r2, sl                   ; 02092C00 0a20a0e1
	add      r3, r3, #0x800           ; 02092C04 023b83e2
	bl       Sub_0208F448             ; 02092C08 0ef2ffeb
	ldr      r1, [r6]                 ; 02092C0C 001096e5
	mov      r0, #0x22                ; 02092C10 2200a0e3
	ldr      r1, [r1, #0x1c]          ; 02092C14 1c1091e5
	add      r1, r1, #0x2c4           ; 02092C18 b11f81e2
	add      r1, r1, #0x800           ; 02092C1C 021b81e2
	bl       Sub_0208F584             ; 02092C20 57f2ffeb
	ldr      r1, [r6]                 ; 02092C24 001096e5
	mov      r0, r7                   ; 02092C28 0700a0e1
	ldr      r2, [r1, #0x1c]          ; 02092C2C 1c2091e5
	mov      r1, sb                   ; 02092C30 0910a0e1
	add      r3, r2, #0x2c4           ; 02092C34 b13f82e2
	mov      r2, sl                   ; 02092C38 0a20a0e1
	add      r3, r3, #0x800           ; 02092C3C 023b83e2
	bl       Sub_0208F448             ; 02092C40 00f2ffeb
	ldr      r1, [r6]                 ; 02092C44 001096e5
	mov      r0, #0x23                ; 02092C48 2300a0e3
	ldr      r1, [r1, #0x1c]          ; 02092C4C 1c1091e5
	add      r1, r1, #0x2c4           ; 02092C50 b11f81e2
	add      r1, r1, #0x800           ; 02092C54 021b81e2
	bl       Sub_0208F584             ; 02092C58 49f2ffeb
	mov      r0, r7                   ; 02092C5C 0700a0e1
	mov      r1, r8                   ; 02092C60 0810a0e1
	mov      r2, sl                   ; 02092C64 0a20a0e1
	ldr      r3, [r6]                 ; 02092C68 003096e5
	ldr      r3, [r3, #0x1c]          ; 02092C6C 1c3093e5
	add      r3, r3, #0x2c4           ; 02092C70 b13f83e2
	add      r3, r3, #0x800           ; 02092C74 023b83e2
	bl       Sub_0208F448             ; 02092C78 f2f1ffeb
	str      r4, [sp]                 ; 02092C7C 00408de5
	ldr      r0, [r5]                 ; 02092C80 000095e5
	mov      r2, #4                   ; 02092C84 0420a0e3
	ldrsh    r0, [r0, #8]             ; 02092C88 f800d0e1
	ldr      r1, [r6]                 ; 02092C8C 001096e5
	ldr      r3, [r1, #0x1c]          ; 02092C90 1c3091e5
	asr      r1, r0, #0x1f            ; 02092C94 c01fa0e1
	add      r3, r3, #0x2c4           ; 02092C98 b13f83e2
	add      r3, r3, #0x800           ; 02092C9C 023b83e2
	bl       NumberToText             ; 02092CA0 444900eb
	mov      r0, #0x38                ; 02092CA4 3800a0e3
	mov      r1, sb                   ; 02092CA8 0910a0e1
	mov      r2, r4                   ; 02092CAC 0420a0e1
	ldr      r3, [r6]                 ; 02092CB0 003096e5
	ldr      r3, [r3, #0x1c]          ; 02092CB4 1c3093e5
	add      r3, r3, #0x2c4           ; 02092CB8 b13f83e2
	add      r3, r3, #0x800           ; 02092CBC 023b83e2
	bl       Sub_0208F448             ; 02092CC0 e0f1ffeb
	str      r4, [sp]                 ; 02092CC4 00408de5
	ldr      r0, [r5]                 ; 02092CC8 000095e5
	mov      r2, #3                   ; 02092CCC 0320a0e3
	ldrsh    r0, [r0, #2]             ; 02092CD0 f200d0e1
	ldr      r1, [r6]                 ; 02092CD4 001096e5
	ldr      r3, [r1, #0x1c]          ; 02092CD8 1c3091e5
	asr      r1, r0, #0x1f            ; 02092CDC c01fa0e1
	add      r3, r3, #0x2c4           ; 02092CE0 b13f83e2
	add      r3, r3, #0x800           ; 02092CE4 023b83e2
	bl       NumberToText             ; 02092CE8 324900eb
	mov      r1, sb                   ; 02092CEC 0910a0e1
	mov      r2, r4                   ; 02092CF0 0420a0e1
	mov      r0, #0xc0                ; 02092CF4 c000a0e3
	ldr      r3, [r6]                 ; 02092CF8 003096e5
	ldr      r3, [r3, #0x1c]          ; 02092CFC 1c3093e5
	add      r3, r3, #0x2c4           ; 02092D00 b13f83e2
	add      r3, r3, #0x800           ; 02092D04 023b83e2
	bl       Sub_0208F448             ; 02092D08 cef1ffeb
	ldr      r0, [r5]                 ; 02092D0C 000095e5
	ldrsb    r0, [r0, #5]             ; 02092D10 d500d0e1
	cmp      r0, #0                   ; 02092D14 000050e3
	beq      .loc_02092D30            ; 02092D18 0400000a
	cmp      r0, #1                   ; 02092D1C 010050e3
	beq      .loc_02092D3C            ; 02092D20 0500000a
	cmp      r0, #2                   ; 02092D24 020050e3
	beq      .loc_02092D48            ; 02092D28 0600000a
	b        .loc_02092D60            ; 02092D2C 0b0000ea
.loc_02092D30:
	ldr      r1, [r6]                 ; 02092D30 001096e5
	mov      r0, #0x24                ; 02092D34 2400a0e3
	b        .loc_02092D50            ; 02092D38 040000ea
.loc_02092D3C:
	ldr      r1, [r6]                 ; 02092D3C 001096e5
	mov      r0, #0x25                ; 02092D40 2500a0e3
	b        .loc_02092D50            ; 02092D44 010000ea
.loc_02092D48:
	ldr      r1, [r6]                 ; 02092D48 001096e5
	mov      r0, #0x26                ; 02092D4C 2600a0e3
.loc_02092D50:
	ldr      r1, [r1, #0x1c]          ; 02092D50 1c1091e5
	add      r1, r1, #0x2c4           ; 02092D54 b11f81e2
	add      r1, r1, #0x800           ; 02092D58 021b81e2
	bl       Sub_0208F584             ; 02092D5C 08f2ffeb
.loc_02092D60:
	ldr      r4, [pc, #0x11c]         ; 02092D60 1c419fe5
	mov      r8, #0x30                ; 02092D64 3080a0e3
	ldr      r0, [r4]                 ; 02092D68 000094e5
	mov      r7, #0                   ; 02092D6C 0070a0e3
	ldr      r0, [r0, #0x1c]          ; 02092D70 1c0090e5
	mov      r1, r8                   ; 02092D74 0810a0e1
	add      r0, r0, #0x2c4           ; 02092D78 b10f80e2
	add      r3, r0, #0x800           ; 02092D7C 023b80e2
	mov      r2, r7                   ; 02092D80 0720a0e1
	mov      r0, #0x38                ; 02092D84 3800a0e3
	bl       Sub_0208F448             ; 02092D88 aef1ffeb
	str      r7, [sp]                 ; 02092D8C 00708de5
	ldr      r0, [r5]                 ; 02092D90 000095e5
	ldr      r1, [r4]                 ; 02092D94 001094e5
	mov      r6, #2                   ; 02092D98 0260a0e3
	ldr      r1, [r1, #0x1c]          ; 02092D9C 1c1091e5
	ldrsb    r0, [r0]                 ; 02092DA0 d000d0e1
	add      r3, r1, #0x2c4           ; 02092DA4 b13f81e2
	mov      r2, r6                   ; 02092DA8 0620a0e1
	asr      r1, r0, #0x1f            ; 02092DAC c01fa0e1
	add      r3, r3, #0x800           ; 02092DB0 023b83e2
	bl       NumberToText             ; 02092DB4 ff4800eb
	ldr      r0, [r4]                 ; 02092DB8 000094e5
	mov      r1, r8                   ; 02092DBC 0810a0e1
	ldr      r2, [r0, #0x1c]          ; 02092DC0 1c2090e5
	mov      r0, #0xc8                ; 02092DC4 c800a0e3
	add      r2, r2, #0x2c4           ; 02092DC8 b12f82e2
	add      r3, r2, #0x800           ; 02092DCC 023b82e2
	mov      r2, r7                   ; 02092DD0 0720a0e1
	bl       Sub_0208F448             ; 02092DD4 9bf1ffeb
	ldr      r0, [r5]                 ; 02092DD8 000095e5
	ldr      r2, [r4]                 ; 02092DDC 002094e5
	ldrsh    r1, [r0, #0x1c]          ; 02092DE0 fc11d0e1
	ldr      r0, [r2, #0x24]          ; 02092DE4 240092e5
	bl       Format_0210659C          ; 02092DE8 ebcd01eb
	mov      r5, #0x40                ; 02092DEC 4050a0e3
	mov      r3, r0                   ; 02092DF0 0030a0e1
	mov      r0, #8                   ; 02092DF4 0800a0e3
	mov      r1, r5                   ; 02092DF8 0510a0e1
	mov      r2, r7                   ; 02092DFC 0720a0e1
	bl       Sub_0208F4E4             ; 02092E00 b7f1ffeb
	mov      r0, #1                   ; 02092E04 0100a0e3
	str      r0, [sp, #4]             ; 02092E08 04008de5
	str      r0, [sp, #8]             ; 02092E0C 08008de5
	mov      r0, #4                   ; 02092E10 0400a0e3
	strh     r0, [sp, #0x16]          ; 02092E14 b601cde1
	mov      r0, #0x400               ; 02092E18 010ba0e3
	str      r0, [sp, #0x18]          ; 02092E1C 18008de5
	add      r0, sp, #4               ; 02092E20 04008de2
	strh     r6, [sp, #0x10]          ; 02092E24 b061cde1
	strh     r5, [sp, #0x14]          ; 02092E28 b451cde1
	str      r7, [sp, #0xc]           ; 02092E2C 0c708de5
	strh     r7, [sp, #0x12]          ; 02092E30 b271cde1
	bl       Sub_0208F174             ; 02092E34 cef0ffeb
	ldr      r0, [r4]                 ; 02092E38 000094e5
	ldr      r1, [r0, #0x1c]          ; 02092E3C 1c1090e5
	ldr      r0, [r1, #0x14]          ; 02092E40 140091e5
	orr      r0, r0, #0x2000          ; 02092E44 020a80e3
	str      r0, [r1, #0x14]          ; 02092E48 140081e5
	ldr      r0, [r4]                 ; 02092E4C 000094e5
	ldrsh    r0, [r0, #0x20]          ; 02092E50 f002d0e1
	cmp      r0, #0                   ; 02092E54 000050e3
	add      r0, sp, #0x24            ; 02092E58 24008de2
	bne      .loc_02092E68            ; 02092E5C 0100001a
	bl       Sub_0208F194             ; 02092E60 cbf0ffeb
	b        .loc_02092E6C            ; 02092E64 000000ea
.loc_02092E68:
	bl       Sub_0208F32C             ; 02092E68 2ff1ffeb
.loc_02092E6C:
	ldr      r0, [pc, #0x10]          ; 02092E6C 10009fe5
	ldr      r0, [r0]                 ; 02092E70 000090e5
	ldr      r0, [r0, #0x24]          ; 02092E74 240090e5
	bl       MsgFreeSlot_021065F0     ; 02092E78 dccd01eb
	add      sp, sp, #0x9c            ; 02092E7C 9cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02092E80 f887bde8
	.word    0x02232738          ; 02092E84


Sub_02092E88::
; General logic (not yet identified)
; arm at 0x02092E88, 0x44 bytes
; calls: TaskCreate, Sub_0209407C
; called from 9 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02092E88 38402de9
	mov      r5, r0                   ; 02092E8C 0050a0e1
	; func pointer
	ldr      r0, [pc, #0x28]          ; 02092E90 28009fe5
	mov      r1, r5                   ; 02092E94 0510a0e1
	bl       TaskCreate               ; 02092E98 6398ffeb
	; func pointer
	ldr      r1, [pc, #0x20]          ; 02092E9C 20109fe5
	ldr      r4, [pc, #0x20]          ; 02092EA0 20409fe5
	str      r1, [r0, #0x10]          ; 02092EA4 101080e5
	str      r0, [r4, #4]             ; 02092EA8 040084e5
	bl       Sub_0209407C             ; 02092EAC 720400eb
	ldr      r0, [r4, #4]             ; 02092EB0 040094e5
	ldr      r0, [r0, #0x1c]          ; 02092EB4 1c0090e5
	strh     r5, [r0, #0xb0]          ; 02092EB8 b05bc0e1
	pop      {r3, r4, r5, pc}         ; 02092EBC 3880bde8
	; func pointer -> Sub_02095820
	.word    0x02095820          ; 02092EC0
	; func pointer -> Sub_02094268
	.word    0x02094268          ; 02092EC4
	.word    0x0223275C          ; 02092EC8


Sub_02092ECC::
; General logic (not yet identified)
; arm at 0x02092ECC, 0x2C bytes
; calls: MiCpuCopy8
; called from 9 known site(s)
	.arm
	push     {r3, lr}                 ; 02092ECC 08402de9
	ldr      r1, [pc, #0x1c]          ; 02092ED0 1c109fe5
	ldr      r1, [r1, #4]             ; 02092ED4 041091e5
	cmp      r1, #0                   ; 02092ED8 000051e3
	popeq    {r3, pc}                 ; 02092EDC 0880bd08
	ldr      r1, [r1, #0x1c]          ; 02092EE0 1c1091e5
	mov      r2, #0x48                ; 02092EE4 4820a0e3
	add      r1, r1, #0x98            ; 02092EE8 981081e2
	bl       MiCpuCopy8               ; 02092EEC 83d4fdeb
	pop      {r3, pc}                 ; 02092EF0 0880bde8
	.word    0x0223275C          ; 02092EF4


Sub_02092EF8::
; Leaf function (calls nothing)
; arm at 0x02092EF8, 0x44 bytes
; called from 9 known site(s)
	.arm
	ldr      r1, [pc, #0x38]          ; 02092EF8 38109fe5
	ldr      r0, [r1, #4]             ; 02092EFC 040091e5
	cmp      r0, #0                   ; 02092F00 000050e3
	bxeq     lr                       ; 02092F04 1eff2f01
	ldr      r0, [r0, #0x1c]          ; 02092F08 1c0090e5
	mov      r2, #0x64                ; 02092F0C 6420a0e3
	add      r0, r0, #0x700           ; 02092F10 070c80e2
	strh     r2, [r0, #0xba]          ; 02092F14 ba2bc0e1
	ldr      r0, [r1, #4]             ; 02092F18 040091e5
	ldr      r1, [r0, #0x1c]          ; 02092F1C 1c1090e5
	ldrsh    r0, [r1, #0xbc]          ; 02092F20 fc0bd1e1
	cmp      r0, #1                   ; 02092F24 010050e3
	addeq    r0, r1, #0x700           ; 02092F28 070c8102
	moveq    r1, #0xc8                ; 02092F2C c810a003
	strheq   r1, [r0, #0xba]          ; 02092F30 ba1bc001
	bx       lr                       ; 02092F34 1eff2fe1
	.word    0x0223275C          ; 02092F38


Sub_02092F3C::
; Leaf function (calls nothing)
; arm at 0x02092F3C, 0x50 bytes
; called from 12 known site(s)
	.arm
	ldr      r1, [pc, #0x44]          ; 02092F3C 44109fe5
	ldr      r0, [r1, #4]             ; 02092F40 040091e5
	cmp      r0, #0                   ; 02092F44 000050e3
	bxeq     lr                       ; 02092F48 1eff2f01
	ldr      r0, [r0, #0x1c]          ; 02092F4C 1c0090e5
	add      r0, r0, #0x700           ; 02092F50 070c80e2
	ldrsh    r2, [r0, #0xba]          ; 02092F54 fa2bd0e1
	cmp      r2, #0x12c               ; 02092F58 4b0f52e3
	bxne     lr                       ; 02092F5C 1eff2f11
	mov      r2, #0x190               ; 02092F60 192ea0e3
	strh     r2, [r0, #0xba]          ; 02092F64 ba2bc0e1
	ldr      r0, [r1, #4]             ; 02092F68 040091e5
	ldr      r1, [r0, #0x1c]          ; 02092F6C 1c1090e5
	ldrsh    r0, [r1, #0xbc]          ; 02092F70 fc0bd1e1
	cmp      r0, #1                   ; 02092F74 010050e3
	addeq    r0, r1, #0x700           ; 02092F78 070c8102
	moveq    r1, #0x1f4               ; 02092F7C 7d1fa003
	strheq   r1, [r0, #0xba]          ; 02092F80 ba1bc001
	bx       lr                       ; 02092F84 1eff2fe1
	.word    0x0223275C          ; 02092F88


Sub_02092F8C::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02092F8C, 0xE0 bytes
; called from 16 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02092F8C f8402de9
	cmp      r0, #0                   ; 02092F90 000050e3
	ldrge    r1, [pc, #0xcc]          ; 02092F94 cc109fa5
	ldr      r3, [pc, #0xc8]          ; 02092F98 c8309fe5
	ldrge    r1, [r1, #4]             ; 02092F9C 041091a5
	ldrge    r1, [r1, #0x1c]          ; 02092FA0 1c1091a5
	strhge   r0, [r1, #0xba]          ; 02092FA4 ba0bc1a1
	ldr      r0, [r3, #4]             ; 02092FA8 040093e5
	ldr      r0, [r0, #0x1c]          ; 02092FAC 1c0090e5
	add      r0, r0, #0x700           ; 02092FB0 070c80e2
	ldrsh    r1, [r0, #0xc4]          ; 02092FB4 f41cd0e1
	add      r1, r1, #1               ; 02092FB8 011081e2
	strh     r1, [r0, #0xc4]          ; 02092FBC b41cc0e1
	ldr      r0, [r3, #4]             ; 02092FC0 040093e5
	ldr      r2, [r0, #0x1c]          ; 02092FC4 1c2090e5
	ldrsh    r7, [r2, #0xc0]          ; 02092FC8 f07cd2e1
	ldrsh    r6, [r2, #0xc2]          ; 02092FCC f26cd2e1
	ldrsh    r0, [r2, #0xba]          ; 02092FD0 fa0bd2e1
	add      r1, r6, r7               ; 02092FD4 071086e0
	cmp      r1, r0                   ; 02092FD8 000051e1
	poplt    {r3, r4, r5, r6, r7, pc} ; 02092FDC f880bdb8
	mov      ip, #0                   ; 02092FE0 00c0a0e3
	mov      r5, ip                   ; 02092FE4 0c50a0e1
	mov      r0, #1                   ; 02092FE8 0100a0e3
.loc_02092FEC:
	mov      r1, r0                   ; 02092FEC 0010a0e1
	cmp      r6, #0                   ; 02092FF0 000056e3
	beq      .loc_02093028            ; 02092FF4 0b00000a
	ldrsh    r4, [r2, #0xc2]          ; 02092FF8 f24cd2e1
	sub      r4, r4, #1               ; 02092FFC 014044e2
	strh     r4, [r2, #0xc2]          ; 02093000 b24cc2e1
	ldr      r2, [r3, #4]             ; 02093004 042093e5
	ldr      r2, [r2, #0x1c]          ; 02093008 1c2092e5
	ldrsh    r7, [r2, #0xc0]          ; 0209300C f07cd2e1
	ldrsh    r6, [r2, #0xc2]          ; 02093010 f26cd2e1
	ldrsh    r4, [r2, #0xba]          ; 02093014 fa4bd2e1
	add      lr, r6, r7               ; 02093018 07e086e0
	cmp      lr, r4                   ; 0209301C 04005ee1
	movge    r1, r5                   ; 02093020 0510a0a1
	b        .loc_0209305C            ; 02093024 0c0000ea
.loc_02093028:
	cmp      r7, #0                   ; 02093028 000057e3
	beq      .loc_0209305C            ; 0209302C 0a00000a
	ldrsh    r4, [r2, #0xc0]          ; 02093030 f04cd2e1
	sub      r4, r4, #1               ; 02093034 014044e2
	strh     r4, [r2, #0xc0]          ; 02093038 b04cc2e1
	ldr      r2, [r3, #4]             ; 0209303C 042093e5
	ldr      r2, [r2, #0x1c]          ; 02093040 1c2092e5
	ldrsh    r7, [r2, #0xc0]          ; 02093044 f07cd2e1
	ldrsh    r6, [r2, #0xc2]          ; 02093048 f26cd2e1
	ldrsh    lr, [r2, #0xba]          ; 0209304C faebd2e1
	add      r4, r6, r7               ; 02093050 074086e0
	cmp      r4, lr                   ; 02093054 0e0054e1
	movge    r1, ip                   ; 02093058 0c10a0a1
.loc_0209305C:
	cmp      r1, #0                   ; 0209305C 000051e3
	beq      .loc_02092FEC            ; 02093060 e1ffff0a
	pop      {r3, r4, r5, r6, r7, pc} ; 02093064 f880bde8
	.word    0x0223275C          ; 02093068


Sub_0209306C::
; General logic (not yet identified)
; arm at 0x0209306C, 0x24 bytes
; calls: TaskDelete
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0209306C 08402de9
	ldr      r0, [pc, #0x14]          ; 02093070 14009fe5
	ldrsh    r1, [r0]                 ; 02093074 f010d0e1
	cmp      r1, #0                   ; 02093078 000051e3
	popeq    {r3, pc}                 ; 0209307C 0880bd08
	ldr      r0, [r0, #4]             ; 02093080 040090e5
	bl       TaskDelete               ; 02093084 2398ffeb
	pop      {r3, pc}                 ; 02093088 0880bde8
	.word    0x0223275C          ; 0209308C


Sub_02093090::
; Leaf function (calls nothing)
; arm at 0x02093090, 0x18 bytes
; called from 5 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 02093090 0c009fe5
	ldr      r0, [r0, #4]             ; 02093094 040090e5
	ldr      r0, [r0, #0x1c]          ; 02093098 1c0090e5
	add      r0, r0, #0x6d0           ; 0209309C 6d0e80e2
	bx       lr                       ; 020930A0 1eff2fe1
	.word    0x0223275C          ; 020930A4


Sub_020930A8::
; Leaf function (calls nothing)
; arm at 0x020930A8, 0x3C bytes
; called from 22 known site(s)
	.arm
	ldr      r2, [pc, #0x30]          ; 020930A8 30209fe5
	ldr      r1, [r2, #4]             ; 020930AC 041092e5
	cmp      r1, #0                   ; 020930B0 000051e3
	bxeq     lr                       ; 020930B4 1eff2f01
	ldr      r1, [r1, #0x1c]          ; 020930B8 1c1091e5
	add      r1, r1, #0x700           ; 020930BC 071c81e2
	strh     r0, [r1, #0xb6]          ; 020930C0 b60bc1e1
	ldr      r0, [r2, #4]             ; 020930C4 040092e5
	ldr      r0, [r0, #0x1c]          ; 020930C8 1c0090e5
	add      r0, r0, #0x700           ; 020930CC 070c80e2
	ldrsh    r1, [r0, #0xc4]          ; 020930D0 f41cd0e1
	add      r1, r1, #1               ; 020930D4 011081e2
	strh     r1, [r0, #0xc4]          ; 020930D8 b41cc0e1
	bx       lr                       ; 020930DC 1eff2fe1
	.word    0x0223275C          ; 020930E0


Thunk_020930E4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020930E4, 0x10 bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 020930E4 04009fe5
	ldrsh    r0, [r0]                 ; 020930E8 f000d0e1
	bx       lr                       ; 020930EC 1eff2fe1
	.word    0x0223275C          ; 020930F0


Sub_020930F4::
; Leaf function (calls nothing)
; arm at 0x020930F4, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 020930F4 0c009fe5
	ldr      r0, [r0, #4]             ; 020930F8 040090e5
	ldr      r0, [r0, #0x1c]          ; 020930FC 1c0090e5
	ldrsh    r0, [r0, #0xba]          ; 02093100 fa0bd0e1
	bx       lr                       ; 02093104 1eff2fe1
	.word    0x0223275C          ; 02093108


Sub_0209310C::
; Leaf function (calls nothing)
; arm at 0x0209310C, 0x60 bytes
; called from 24 known site(s)
	.arm
	cmp      r1, #0                   ; 0209310C 000051e3
	ldrne    r3, [pc, #0x50]          ; 02093110 50309f15
	ldrne    r3, [r3, #4]             ; 02093114 04309315
	ldrne    r3, [r3, #0x1c]          ; 02093118 1c309315
	ldrshne  r3, [r3, #0xc2]          ; 0209311C f23cd311
	strhne   r3, [r1]                 ; 02093120 b030c111
	cmp      r0, #0                   ; 02093124 000050e3
	beq      .loc_0209314C            ; 02093128 0700000a
	ldr      r1, [pc, #0x34]          ; 0209312C 34109fe5
	ldr      r1, [r1, #4]             ; 02093130 041091e5
	ldr      r1, [r1, #0x1c]          ; 02093134 1c1091e5
	ldrsh    r1, [r1, #0xba]          ; 02093138 fa1bd1e1
	cmp      r1, #6                   ; 0209313C 060051e3
	strhlt   r1, [r0]                 ; 02093140 b010c0b1
	movge    r1, #6                   ; 02093144 0610a0a3
	strhge   r1, [r0]                 ; 02093148 b010c0a1
.loc_0209314C:
	cmp      r2, #0                   ; 0209314C 000052e3
	ldrne    r0, [pc, #0x10]          ; 02093150 10009f15
	ldrne    r0, [r0, #4]             ; 02093154 04009015
	ldrne    r0, [r0, #0x1c]          ; 02093158 1c009015
	ldrshne  r0, [r0, #0xc0]          ; 0209315C f00cd011
	strhne   r0, [r2]                 ; 02093160 b000c211
	bx       lr                       ; 02093164 1eff2fe1
	.word    0x0223275C          ; 02093168


Sub_0209316C::
; Leaf function (calls nothing)
; arm at 0x0209316C, 0x2C bytes
; called from 3 known site(s)
	.arm
	ldr      r2, [pc, #0x20]          ; 0209316C 20209fe5
	ldrsh    r3, [r0]                 ; 02093170 f030d0e1
	ldr      r0, [r2, #4]             ; 02093174 040092e5
	ldr      r0, [r0, #0x1c]          ; 02093178 1c0090e5
	strh     r3, [r0, #0xc2]          ; 0209317C b23cc0e1
	ldr      r0, [r2, #4]             ; 02093180 040092e5
	ldrsh    r1, [r1]                 ; 02093184 f010d1e1
	ldr      r0, [r0, #0x1c]          ; 02093188 1c0090e5
	strh     r1, [r0, #0xc0]          ; 0209318C b01cc0e1
	bx       lr                       ; 02093190 1eff2fe1
	.word    0x0223275C          ; 02093194


Sub_02093198::
; Leaf function (calls nothing)
; arm at 0x02093198, 0x28 bytes
; called from 6 known site(s)
	.arm
	ldr      r0, [pc, #0x1c]          ; 02093198 1c009fe5
	mov      r2, #0                   ; 0209319C 0020a0e3
	ldr      r1, [r0, #4]             ; 020931A0 041090e5
	ldr      r1, [r1, #0x1c]          ; 020931A4 1c1091e5
	strh     r2, [r1, #0xc2]          ; 020931A8 b22cc1e1
	ldr      r0, [r0, #4]             ; 020931AC 040090e5
	ldr      r0, [r0, #0x1c]          ; 020931B0 1c0090e5
	strh     r2, [r0, #0xc0]          ; 020931B4 b02cc0e1
	bx       lr                       ; 020931B8 1eff2fe1
	.word    0x0223275C          ; 020931BC


Sub_020931C0::
; Leaf function (calls nothing)
; arm at 0x020931C0, 0x30 bytes
; called from 6 known site(s)
	.arm
	ldr      r0, [pc, #0x24]          ; 020931C0 24009fe5
	ldr      r0, [r0, #4]             ; 020931C4 040090e5
	ldr      r0, [r0, #0x1c]          ; 020931C8 1c0090e5
	add      r1, r0, #0x700           ; 020931CC 071c80e2
	ldrsh    r0, [r1, #0xba]          ; 020931D0 fa0bd1e1
	cmp      r0, #0                   ; 020931D4 000050e3
	mvneq    r0, #0                   ; 020931D8 0000e003
	ldrshne  r0, [r1, #0xb8]          ; 020931DC f80bd111
	mvnne    r2, #2                   ; 020931E0 0220e013
	strhne   r2, [r1, #0xb8]          ; 020931E4 b82bc111
	bx       lr                       ; 020931E8 1eff2fe1
	.word    0x0223275C          ; 020931EC


Sub_020931F0::
; Leaf function (calls nothing)
; arm at 0x020931F0, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020931F0 10009fe5
	ldr      r0, [r0, #4]             ; 020931F4 040090e5
	ldr      r0, [r0, #0x1c]          ; 020931F8 1c0090e5
	add      r0, r0, #0x700           ; 020931FC 070c80e2
	ldrsh    r0, [r0, #0xc6]          ; 02093200 f60cd0e1
	bx       lr                       ; 02093204 1eff2fe1
	.word    0x0223275C          ; 02093208


Sub_0209320C::
; General logic (not yet identified)
; arm at 0x0209320C, 0x1C bytes
; calls: Sub_02093090
; called from 13 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209320C 38402de9
	mov      r5, r0                   ; 02093210 0050a0e1
	mov      r4, r1                   ; 02093214 0140a0e1
	bl       Sub_02093090             ; 02093218 9cffffeb
	add      r0, r0, r5, lsl #5       ; 0209321C 850280e0
	strb     r4, [r0, #0x1c]          ; 02093220 1c40c0e5
	pop      {r3, r4, r5, pc}         ; 02093224 3880bde8


Sub_02093228::
; General logic (not yet identified)
; arm at 0x02093228, 0x1C bytes
; calls: Sub_02093090
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02093228 38402de9
	mov      r5, r0                   ; 0209322C 0050a0e1
	mov      r4, r1                   ; 02093230 0140a0e1
	bl       Sub_02093090             ; 02093234 95ffffeb
	add      r0, r0, r5, lsl #5       ; 02093238 850280e0
	strb     r4, [r0, #0x1d]          ; 0209323C 1d40c0e5
	pop      {r3, r4, r5, pc}         ; 02093240 3880bde8


Sub_02093244::
; General logic (not yet identified)
; arm at 0x02093244, 0x1C bytes
; calls: Sub_02093090
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02093244 38402de9
	mov      r5, r0                   ; 02093248 0050a0e1
	mov      r4, r1                   ; 0209324C 0140a0e1
	bl       Sub_02093090             ; 02093250 8effffeb
	add      r0, r0, r5, lsl #5       ; 02093254 850280e0
	strb     r4, [r0, #0x1e]          ; 02093258 1e40c0e5
	pop      {r3, r4, r5, pc}         ; 0209325C 3880bde8


Sub_02093260::
; General logic (not yet identified)
; arm at 0x02093260, 0x1C bytes
; calls: Sub_02093090
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02093260 38402de9
	mov      r5, r0                   ; 02093264 0050a0e1
	mov      r4, r1                   ; 02093268 0140a0e1
	bl       Sub_02093090             ; 0209326C 87ffffeb
	add      r0, r0, r5, lsl #5       ; 02093270 850280e0
	strb     r4, [r0, #0x1f]          ; 02093274 1f40c0e5
	pop      {r3, r4, r5, pc}         ; 02093278 3880bde8


Sub_0209327C::
; Contains a loop
; arm at 0x0209327C, 0xB4 bytes
; calls: Sub_020CA908, Sub_020CA8EC
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0209327C f84f2de9
	sub      sp, sp, #8               ; 02093280 08d04de2
	ldr      r2, [pc, #0xa0]          ; 02093284 a0209fe5
	mov      sl, r1                   ; 02093288 01a0a0e1
	ldr      r1, [r2, #4]             ; 0209328C 041092e5
	mov      r7, #0                   ; 02093290 0070a0e3
	ldr      r1, [r1, #0x1c]          ; 02093294 1c1091e5
	ldrsh    r8, [r1, #0xba]          ; 02093298 fa8bd1e1
	cmp      r8, #6                   ; 0209329C 060058e3
	movgt    r8, #6                   ; 020932A0 0680a0c3
	cmp      r0, #0                   ; 020932A4 000050e3
	moveq    sb, #3                   ; 020932A8 0390a003
	cmp      r0, #1                   ; 020932AC 010050e3
	moveq    sb, #9                   ; 020932B0 0990a003
	cmp      r0, #2                   ; 020932B4 020050e3
	moveq    sb, #0xf                 ; 020932B8 0f90a003
	cmp      r0, #3                   ; 020932BC 030050e3
	moveq    sb, #0x15                ; 020932C0 1590a003
	cmp      r8, #0                   ; 020932C4 000058e3
	addle    sp, sp, #8               ; 020932C8 08d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020932CC f88fbdd8
	ldr      r4, [pc, #0x54]          ; 020932D0 54409fe5
	add      r5, sp, #4               ; 020932D4 04508de2
	add      fp, sp, #0               ; 020932D8 00b08de2
.loc_020932DC:
	ldr      r0, [r4, #4]             ; 020932DC 040094e5
	add      r6, sb, r7               ; 020932E0 076089e0
	ldr      r0, [r0, #0x1c]          ; 020932E4 1c0090e5
	mov      r1, r5                   ; 020932E8 0510a0e1
	mov      r2, fp                   ; 020932EC 0b20a0e1
	add      r0, r0, r6, lsl #2       ; 020932F0 060180e0
	bl       Sub_020CA908             ; 020932F4 83dd00eb
	ldr      r0, [r4, #4]             ; 020932F8 040094e5
	ldr      r2, [sp]                 ; 020932FC 00209de5
	ldr      r0, [r0, #0x1c]          ; 02093300 1c0090e5
	mov      r1, sl                   ; 02093304 0a10a0e1
	add      r0, r0, r6, lsl #2       ; 02093308 060180e0
	bl       Sub_020CA8EC             ; 0209330C 76dd00eb
	add      r0, r7, #1               ; 02093310 010087e2
	lsl      r0, r0, #0x10            ; 02093314 0008a0e1
	cmp      r8, r0, asr #16          ; 02093318 400858e1
	asr      r7, r0, #0x10            ; 0209331C 4078a0e1
	bgt      .loc_020932DC            ; 02093320 edffffca
	add      sp, sp, #8               ; 02093324 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02093328 f88fbde8
	.word    0x0223275C          ; 0209332C


Sub_02093330::
; Leaf function (calls nothing)
; arm at 0x02093330, 0x34 bytes
; called from 3 known site(s)
	.arm
	ldr      r2, [pc, #0x28]          ; 02093330 28209fe5
	ldr      r1, [r2, #4]             ; 02093334 041092e5
	ldr      r1, [r1, #0x1c]          ; 02093338 1c1091e5
	add      r1, r1, #0x700           ; 0209333C 071c81e2
	strh     r0, [r1, #0xca]          ; 02093340 ba0cc1e1
	ldr      r0, [r2, #4]             ; 02093344 040092e5
	ldr      r0, [r0, #0x1c]          ; 02093348 1c0090e5
	add      r0, r0, #0x700           ; 0209334C 070c80e2
	ldrsh    r1, [r0, #0xc4]          ; 02093350 f41cd0e1
	add      r1, r1, #1               ; 02093354 011081e2
	strh     r1, [r0, #0xc4]          ; 02093358 b41cc0e1
	bx       lr                       ; 0209335C 1eff2fe1
	.word    0x0223275C          ; 02093360


Sub_02093364::
; Leaf function (calls nothing)
; arm at 0x02093364, 0x34 bytes
; called from 3 known site(s)
	.arm
	ldr      r2, [pc, #0x28]          ; 02093364 28209fe5
	ldr      r1, [r2, #4]             ; 02093368 041092e5
	ldr      r1, [r1, #0x1c]          ; 0209336C 1c1091e5
	add      r1, r1, #0x700           ; 02093370 071c81e2
	strh     r0, [r1, #0xcc]          ; 02093374 bc0cc1e1
	ldr      r0, [r2, #4]             ; 02093378 040092e5
	ldr      r0, [r0, #0x1c]          ; 0209337C 1c0090e5
	add      r0, r0, #0x700           ; 02093380 070c80e2
	ldrsh    r1, [r0, #0xc4]          ; 02093384 f41cd0e1
	add      r1, r1, #1               ; 02093388 011081e2
	strh     r1, [r0, #0xc4]          ; 0209338C b41cc0e1
	bx       lr                       ; 02093390 1eff2fe1
	.word    0x0223275C          ; 02093394


Sub_02093398::
; General logic (not yet identified)
; arm at 0x02093398, 0x88 bytes
; calls: Sub_02093090
; called from 15 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02093398 f8402de9
	mov      r7, r0                   ; 0209339C 0070a0e1
	mov      r6, r1                   ; 020933A0 0160a0e1
	mov      r5, r2                   ; 020933A4 0250a0e1
	mov      r4, r3                   ; 020933A8 0340a0e1
	bl       Sub_02093090             ; 020933AC 37ffffeb
	lsl      r2, r6, #1               ; 020933B0 8620a0e1
	add      r1, r0, r7, lsl #5       ; 020933B4 871280e0
	ldr      r3, [pc, #0x5c]          ; 020933B8 5c309fe5
	strh     r5, [r2, r1]             ; 020933BC b15082e1
	ldr      r3, [r3, #4]             ; 020933C0 043093e5
	ldr      lr, [r3, #0x1c]          ; 020933C4 1ce093e5
	ldr      r3, [lr, #0xc8]          ; 020933C8 c8309ee5
	tst      r3, #0x8000              ; 020933CC 020913e3
	beq      .loc_02093400            ; 020933D0 0a00000a
	cmp      r6, #1                   ; 020933D4 010056e3
	ldrsheq  r3, [lr, #0xce]          ; 020933D8 fe3cde01
	subeq    r3, r5, r3, lsl #3       ; 020933DC 83314500
	strheq   r3, [r2, r1]             ; 020933E0 b1308201
	beq      .loc_02093400            ; 020933E4 0500000a
	cmp      r6, #2                   ; 020933E8 020056e3
	ldrshge  ip, [lr, #0xce]          ; 020933EC feccdea1
	ldrshge  r3, [lr, #0xd0]          ; 020933F0 f03ddea1
	addge    r3, ip, r3               ; 020933F4 03308ca0
	subge    r3, r5, r3, lsl #3       ; 020933F8 833145a0
	strhge   r3, [r2, r1]             ; 020933FC b13082a1
.loc_02093400:
	add      r2, r0, r7, lsl #5       ; 02093400 872280e0
	add      r0, r2, r6               ; 02093404 060082e0
	ldr      r1, [sp, #0x18]          ; 02093408 18109de5
	strb     r4, [r0, #8]             ; 0209340C 0840c0e5
	add      r0, r2, r6, lsl #2       ; 02093410 060182e0
	str      r1, [r0, #0xc]           ; 02093414 0c1080e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02093418 f880bde8
	.word    0x0223275C          ; 0209341C


Sub_02093420::
; Uses multiply instructions
; Contains a loop
; arm at 0x02093420, 0x114 bytes
; calls: MathSdivSoft
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02093420 f04f2de9
	sub      sp, sp, #0x1c            ; 02093424 1cd04de2
	; ptr 0x02121E40
	ldr      r4, [pc, #0xf4]          ; 02093428 f4409fe5
	add      r3, sp, #0               ; 0209342C 00308de2
	mov      sl, r0                   ; 02093430 00a0a0e1
	mov      sb, r1                   ; 02093434 0190a0e1
	mov      r2, #0xc                 ; 02093438 0c20a0e3
.loc_0209343C:
	ldrb     r0, [r4, #1]             ; 0209343C 0100d4e5
	ldrb     r1, [r4], #2             ; 02093440 0210d4e4
	subs     r2, r2, #1               ; 02093444 012052e2
	strb     r0, [r3, #1]             ; 02093448 0100c3e5
	strb     r1, [r3], #2             ; 0209344C 0210c3e4
	bne      .loc_0209343C            ; 02093450 f9ffff1a
	ldrb     r1, [r4]                 ; 02093454 0010d4e5
	ldr      r0, [pc, #0xc8]          ; 02093458 c8009fe5
	ldr      r6, [pc, #0xc8]          ; 0209345C c8609fe5
	strb     r1, [r3]                 ; 02093460 0010c3e5
	ldrsb    r7, [sp, #0x14]          ; 02093464 d471dde1
	cmp      sl, r0                   ; 02093468 00005ae1
	movgt    sl, r0                   ; 0209346C 00a0a0c1
	ldrsb    r8, [sp, #0x15]          ; 02093470 d581dde1
	mov      r5, sl                   ; 02093474 0a50a0e1
	mov      r4, #0                   ; 02093478 0040a0e3
	add      fp, sp, #0               ; 0209347C 00b08de2
.loc_02093480:
	cmp      sl, r6                   ; 02093480 06005ae1
	strblt   r7, [sb, r4, lsl #1]     ; 02093484 8470c9b7
	addlt    r0, sb, r4, lsl #1       ; 02093488 840089b0
	strblt   r8, [r0, #1]             ; 0209348C 0180c0b5
	blt      .loc_020934C4            ; 02093490 0b0000ba
	mov      r0, r5                   ; 02093494 0500a0e1
	mov      r1, r6                   ; 02093498 0610a0e1
	bl       MathSdivSoft             ; 0209349C b142feeb
	mul      r1, r0, r6               ; 020934A0 900601e0
	lsl      r2, r0, #1               ; 020934A4 8020a0e1
	add      r0, fp, r0, lsl #1       ; 020934A8 80008be0
	ldrsb    r2, [fp, r2]             ; 020934AC d2209be1
	ldrsb    r0, [r0, #1]             ; 020934B0 d100d0e1
	add      r3, sb, r4, lsl #1       ; 020934B4 843089e0
	strb     r2, [sb, r4, lsl #1]     ; 020934B8 8420c9e7
	strb     r0, [r3, #1]             ; 020934BC 0100c3e5
	sub      r5, r5, r1               ; 020934C0 015045e0
.loc_020934C4:
	ldr      r0, [pc, #0x64]          ; 020934C4 64009fe5
	mov      r2, r6                   ; 020934C8 0620a0e1
	smull    r1, r6, r0, r2           ; 020934CC 9012c6e0
	add      r0, r4, #1               ; 020934D0 010084e2
	lsl      r1, r0, #0x10            ; 020934D4 0018a0e1
	lsr      r0, r2, #0x1f            ; 020934D8 a20fa0e1
	asr      r4, r1, #0x10            ; 020934DC 4148a0e1
	cmp      r4, #6                   ; 020934E0 060054e3
	add      r6, r0, r6, asr #2       ; 020934E4 466180e0
	blt      .loc_02093480            ; 020934E8 e4ffffba
	cmp      sl, #0                   ; 020934EC 00005ae3
	ldrsbeq  r1, [sp]                 ; 020934F0 d010dd01
	ldrsbeq  r0, [sp, #1]             ; 020934F4 d100dd01
	ldrsb    r2, [sp, #0x16]          ; 020934F8 d621dde1
	strbeq   r1, [sb, #0xa]           ; 020934FC 0a10c905
	ldrsb    r1, [sp, #0x17]          ; 02093500 d711dde1
	strbeq   r0, [sb, #0xb]           ; 02093504 0b00c905
	mov      r0, #0                   ; 02093508 0000a0e3
	strb     r2, [sb, #0xc]           ; 0209350C 0c20c9e5
	strb     r1, [sb, #0xd]           ; 02093510 0d10c9e5
	strb     r0, [sb, #0xe]           ; 02093514 0e00c9e5
	strb     r0, [sb, #0xf]           ; 02093518 0f00c9e5
	add      sp, sp, #0x1c            ; 0209351C 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02093520 f08fbde8
	.word    0x02121E40          ; 02093524
	.word    0x000F423F          ; 02093528
	.word    0x000186A0          ; 0209352C
	.word    0x66666667          ; 02093530


Sub_02093534::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02093534, 0x1B0 bytes
; called from 6 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 02093534 f0402de9
	sub      sp, sp, #0x1c            ; 02093538 1cd04de2
	; ptr 0x02121E24
	ldr      r7, [pc, #0x194]         ; 0209353C 94719fe5
	add      r6, sp, #0               ; 02093540 00608de2
	mov      r5, #0xc                 ; 02093544 0c50a0e3
.loc_02093548:
	ldrb     r3, [r7, #1]             ; 02093548 0130d7e5
	ldrb     r4, [r7], #2             ; 0209354C 0240d7e4
	subs     r5, r5, #1               ; 02093550 015055e2
	strb     r3, [r6, #1]             ; 02093554 0130c6e5
	strb     r4, [r6], #2             ; 02093558 0240c6e4
	bne      .loc_02093548            ; 0209355C f9ffff1a
	ldrb     r4, [r7]                 ; 02093560 0040d7e5
	mov      r3, r0                   ; 02093564 0030a0e1
	cmp      r2, #0                   ; 02093568 000052e3
	strb     r4, [r6]                 ; 0209356C 0040c6e5
	mov      r5, #0                   ; 02093570 0050a0e3
	beq      .loc_02093598            ; 02093574 0700000a
	add      r2, r5, #1               ; 02093578 012085e2
	lsl      ip, r2, #0x10            ; 0209357C 02c8a0e1
	ldrsb    r5, [sp, #0x16]          ; 02093580 d651dde1
	asr      r2, ip, #0x10            ; 02093584 4c28a0e1
	add      r2, r2, #1               ; 02093588 012082e2
	lsl      r2, r2, #0x10            ; 0209358C 0228a0e1
	ldrsb    r4, [sp, #0x17]          ; 02093590 d741dde1
	b        .loc_0209361C            ; 02093594 200000ea
.loc_02093598:
	cmp      r0, #0x63                ; 02093598 630050e3
	ble      .loc_02093600            ; 0209359C 170000da
	ldr      lr, [pc, #0x134]         ; 020935A0 34e19fe5
	lsr      r2, r0, #0x1f            ; 020935A4 a02fa0e1
	smull    ip, r4, lr, r0           ; 020935A8 9ec0c4e0
	add      r4, r2, r4, asr #5       ; 020935AC c44282e0
	add      r6, r5, #1               ; 020935B0 016085e2
	mov      r2, #0x64                ; 020935B4 6420a0e3
	mul      r2, r4, r2               ; 020935B8 940202e0
	lsl      r5, r4, #1               ; 020935BC 8450a0e1
	lsl      r2, r2, #0x10            ; 020935C0 0228a0e1
	sub      r2, r0, r2, asr #16      ; 020935C4 422840e0
	add      r7, sp, #0               ; 020935C8 00708de2
	lsl      ip, r6, #0x10            ; 020935CC 06c8a0e1
	add      r4, r5, #1               ; 020935D0 014085e2
	ldrsb    r6, [r7, r5]             ; 020935D4 d56097e1
	asr      r5, ip, #0x10            ; 020935D8 4c58a0e1
	add      r5, r5, #1               ; 020935DC 015085e2
	ldrsb    r4, [r7, r4]             ; 020935E0 d44097e1
	strb     r6, [r1]                 ; 020935E4 0060c1e5
	lsl      r0, r5, #0x10            ; 020935E8 0508a0e1
	lsl      lr, r2, #0x10            ; 020935EC 02e8a0e1
	asr      r2, r0, #0x10            ; 020935F0 4028a0e1
	strb     r4, [r1, ip, asr #16]    ; 020935F4 4c48c1e7
	asr      r0, lr, #0x10            ; 020935F8 4e08a0e1
	b        .loc_02093628            ; 020935FC 090000ea
.loc_02093600:
	add      r2, r5, #1               ; 02093600 012085e2
	lsl      ip, r2, #0x10            ; 02093604 02c8a0e1
	ldrsb    r5, [sp, #0x14]          ; 02093608 d451dde1
	asr      r2, ip, #0x10            ; 0209360C 4c28a0e1
	add      r2, r2, #1               ; 02093610 012082e2
	lsl      r2, r2, #0x10            ; 02093614 0228a0e1
	ldrsb    r4, [sp, #0x15]          ; 02093618 d541dde1
.loc_0209361C:
	strb     r5, [r1]                 ; 0209361C 0050c1e5
	asr      r2, r2, #0x10            ; 02093620 4228a0e1
	strb     r4, [r1, ip, asr #16]    ; 02093624 4c48c1e7
.loc_02093628:
	cmp      r3, #9                   ; 02093628 090053e3
	ble      .loc_02093668            ; 0209362C 0d0000da
	ldr      lr, [pc, #0xa8]          ; 02093630 a8e09fe5
	lsr      r3, r0, #0x1f            ; 02093634 a03fa0e1
	smull    ip, r4, lr, r0           ; 02093638 9ec0c4e0
	add      r4, r3, r4, asr #2       ; 0209363C 444183e0
	add      r3, r2, #1               ; 02093640 013082e2
	lsl      ip, r4, #1               ; 02093644 84c0a0e1
	add      r5, sp, #0               ; 02093648 00508de2
	add      r4, ip, #1               ; 0209364C 01408ce2
	lsl      r3, r3, #0x10            ; 02093650 0338a0e1
	ldrsb    lr, [r5, ip]             ; 02093654 dce095e1
	asr      ip, r3, #0x10            ; 02093658 43c8a0e1
	add      ip, ip, #1               ; 0209365C 01c08ce2
	ldrsb    r4, [r5, r4]             ; 02093660 d44095e1
	b        .loc_02093680            ; 02093664 050000ea
.loc_02093668:
	add      r3, r2, #1               ; 02093668 013082e2
	lsl      r3, r3, #0x10            ; 0209366C 0338a0e1
	asr      r4, r3, #0x10            ; 02093670 4348a0e1
	add      ip, r4, #1               ; 02093674 01c084e2
	ldrsb    lr, [sp, #0x14]          ; 02093678 d4e1dde1
	ldrsb    r4, [sp, #0x15]          ; 0209367C d541dde1
.loc_02093680:
	strb     lr, [r1, r2]             ; 02093680 02e0c1e7
	ldr      lr, [pc, #0x54]          ; 02093684 54e09fe5
	lsl      r2, ip, #0x10            ; 02093688 0c28a0e1
	strb     r4, [r1, r3, asr #16]    ; 0209368C 4348c1e7
	smull    ip, r4, lr, r0           ; 02093690 9ec0c4e0
	lsr      r3, r0, #0x1f            ; 02093694 a03fa0e1
	add      r4, r3, r4, asr #2       ; 02093698 444183e0
	mov      lr, #0xa                 ; 0209369C 0ae0a0e3
	smull    r3, ip, lr, r4           ; 020936A0 9e34cce0
	sub      r4, r0, r3               ; 020936A4 034040e0
	lsl      r0, r4, #1               ; 020936A8 8400a0e1
	add      lr, sp, #0               ; 020936AC 00e08de2
	add      r3, r0, #1               ; 020936B0 013080e2
	ldrsb    ip, [lr, r0]             ; 020936B4 d0c09ee1
	asr      r2, r2, #0x10            ; 020936B8 4228a0e1
	add      r0, r2, #1               ; 020936BC 010082e2
	ldrsb    r3, [lr, r3]             ; 020936C0 d3309ee1
	strb     ip, [r1, r2]             ; 020936C4 02c0c1e7
	lsl      r0, r0, #0x10            ; 020936C8 0008a0e1
	strb     r3, [r1, r0, asr #16]    ; 020936CC 4038c1e7
	add      sp, sp, #0x1c            ; 020936D0 1cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020936D4 f080bde8
	.word    0x02121E24          ; 020936D8
	.word    0x51EB851F          ; 020936DC
	.word    0x66666667          ; 020936E0


Sub_020936E4::
; Leaf function (calls nothing)
; arm at 0x020936E4, 0x2C bytes
; called from 16 known site(s)
	.arm
	ldr      r1, [pc, #0x20]          ; 020936E4 20109fe5
	mov      r0, #0                   ; 020936E8 0000a0e3
	ldr      r1, [r1, #4]             ; 020936EC 041091e5
	ldr      r1, [r1, #0x1c]          ; 020936F0 1c1091e5
	add      r1, r1, #0x700           ; 020936F4 071c81e2
	ldrsh    r2, [r1, #0xc2]          ; 020936F8 f22cd1e1
	strh     r0, [r1, #0xc2]          ; 020936FC b20cc1e1
	cmp      r2, #0                   ; 02093700 000052e3
	movne    r0, #1                   ; 02093704 0100a013
	bx       lr                       ; 02093708 1eff2fe1
	.word    0x0223275C          ; 0209370C


Sub_02093710::
; Leaf function (calls nothing)
; arm at 0x02093710, 0x28 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x1c]          ; 02093710 1c009fe5
	ldr      r0, [r0, #4]             ; 02093714 040090e5
	ldr      r0, [r0, #0x1c]          ; 02093718 1c0090e5
	ldrsh    r1, [r0, #0xc2]          ; 0209371C f21cd0e1
	ldrsh    r0, [r0, #0xc0]          ; 02093720 f00cd0e1
	add      r0, r1, r0               ; 02093724 000081e0
	lsl      r0, r0, #0x10            ; 02093728 0008a0e1
	asr      r0, r0, #0x10            ; 0209372C 4008a0e1
	bx       lr                       ; 02093730 1eff2fe1
	.word    0x0223275C          ; 02093734


Sub_02093738::
; Leaf function (calls nothing)
; arm at 0x02093738, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x10]          ; 02093738 10109fe5
	ldr      r1, [r1, #4]             ; 0209373C 041091e5
	ldr      r1, [r1, #0x1c]          ; 02093740 1c1091e5
	add      r1, r1, #0x700           ; 02093744 071c81e2
	strh     r0, [r1, #0xce]          ; 02093748 be0cc1e1
	bx       lr                       ; 0209374C 1eff2fe1
	.word    0x0223275C          ; 02093750


Sub_02093754::
; Leaf function (calls nothing)
; arm at 0x02093754, 0x18 bytes
; called from 5 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 02093754 0c009fe5
	ldr      r0, [r0, #4]             ; 02093758 040090e5
	ldr      r0, [r0, #0x1c]          ; 0209375C 1c0090e5
	ldr      r0, [r0, #0xa4]          ; 02093760 a40090e5
	bx       lr                       ; 02093764 1eff2fe1
	.word    0x0223275C          ; 02093768


Sub_0209376C::
; General logic (not yet identified)
; arm at 0x0209376C, 0x1CC bytes
; calls: Sub_020CA8EC
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209376C 70402de9
	mov      r5, r0                   ; 02093770 0050a0e1
	mov      r4, r1                   ; 02093774 0140a0e1
	tst      r5, #1                   ; 02093778 010015e3
	ldr      r6, [pc, #0x1b0]         ; 0209377C b0619fe5
	beq      .loc_020937A0            ; 02093780 0600000a
	ldr      r0, [r6, #4]             ; 02093784 040096e5
	ldr      r0, [r0, #0x1c]          ; 02093788 1c0090e5
	ldrsh    r2, [r0, #0xbe]          ; 0209378C fe2bd0e1
	add      r0, r0, #0x6c            ; 02093790 6c0080e2
	lsl      r2, r2, #3               ; 02093794 8221a0e1
	add      r2, r2, #0xa             ; 02093798 0a2082e2
	bl       Sub_020CA8EC             ; 0209379C 52dc00eb
.loc_020937A0:
	tst      r5, #2                   ; 020937A0 020015e3
	beq      .loc_020937C8            ; 020937A4 0700000a
	ldr      r0, [r6, #4]             ; 020937A8 040096e5
	mov      r1, r4                   ; 020937AC 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 020937B0 1c0090e5
	ldrsh    r2, [r0, #0xbe]          ; 020937B4 fe2bd0e1
	add      r0, r0, #0x70            ; 020937B8 700080e2
	lsl      r2, r2, #3               ; 020937BC 8221a0e1
	add      r2, r2, #0xa             ; 020937C0 0a2082e2
	bl       Sub_020CA8EC             ; 020937C4 48dc00eb
.loc_020937C8:
	tst      r5, #4                   ; 020937C8 040015e3
	beq      .loc_020937F0            ; 020937CC 0700000a
	ldr      r0, [r6, #4]             ; 020937D0 040096e5
	mov      r1, r4                   ; 020937D4 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 020937D8 1c0090e5
	ldrsh    r2, [r0, #0xbe]          ; 020937DC fe2bd0e1
	add      r0, r0, #0x74            ; 020937E0 740080e2
	lsl      r2, r2, #3               ; 020937E4 8221a0e1
	add      r2, r2, #0xa             ; 020937E8 0a2082e2
	bl       Sub_020CA8EC             ; 020937EC 3edc00eb
.loc_020937F0:
	tst      r5, #8                   ; 020937F0 080015e3
	beq      .loc_02093818            ; 020937F4 0700000a
	ldr      r0, [r6, #4]             ; 020937F8 040096e5
	mov      r1, r4                   ; 020937FC 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 02093800 1c0090e5
	ldrsh    r2, [r0, #0xbe]          ; 02093804 fe2bd0e1
	add      r0, r0, #0x78            ; 02093808 780080e2
	lsl      r2, r2, #3               ; 0209380C 8221a0e1
	add      r2, r2, #0xa             ; 02093810 0a2082e2
	bl       Sub_020CA8EC             ; 02093814 34dc00eb
.loc_02093818:
	tst      r5, #0x10                ; 02093818 100015e3
	beq      .loc_02093840            ; 0209381C 0700000a
	ldr      r0, [r6, #4]             ; 02093820 040096e5
	mov      r1, r4                   ; 02093824 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 02093828 1c0090e5
	ldrsh    r2, [r0, #0xbe]          ; 0209382C fe2bd0e1
	add      r0, r0, #0x7c            ; 02093830 7c0080e2
	lsl      r2, r2, #3               ; 02093834 8221a0e1
	add      r2, r2, #0xa             ; 02093838 0a2082e2
	bl       Sub_020CA8EC             ; 0209383C 2adc00eb
.loc_02093840:
	tst      r5, #0x20                ; 02093840 200015e3
	beq      .loc_02093868            ; 02093844 0700000a
	ldr      r0, [r6, #4]             ; 02093848 040096e5
	mov      r1, r4                   ; 0209384C 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 02093850 1c0090e5
	ldrsh    r2, [r0, #0xbe]          ; 02093854 fe2bd0e1
	add      r0, r0, #0x80            ; 02093858 800080e2
	lsl      r2, r2, #3               ; 0209385C 8221a0e1
	add      r2, r2, #0xa             ; 02093860 0a2082e2
	bl       Sub_020CA8EC             ; 02093864 20dc00eb
.loc_02093868:
	tst      r5, #0x40                ; 02093868 400015e3
	beq      .loc_02093890            ; 0209386C 0700000a
	ldr      r0, [r6, #4]             ; 02093870 040096e5
	mov      r1, r4                   ; 02093874 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 02093878 1c0090e5
	ldrsh    r2, [r0, #0xbe]          ; 0209387C fe2bd0e1
	add      r0, r0, #0x84            ; 02093880 840080e2
	lsl      r2, r2, #3               ; 02093884 8221a0e1
	add      r2, r2, #0xa             ; 02093888 0a2082e2
	bl       Sub_020CA8EC             ; 0209388C 16dc00eb
.loc_02093890:
	tst      r5, #0x80                ; 02093890 800015e3
	beq      .loc_020938B8            ; 02093894 0700000a
	ldr      r0, [r6, #4]             ; 02093898 040096e5
	mov      r1, r4                   ; 0209389C 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 020938A0 1c0090e5
	ldrsh    r2, [r0, #0xbe]          ; 020938A4 fe2bd0e1
	add      r0, r0, #0x88            ; 020938A8 880080e2
	lsl      r2, r2, #3               ; 020938AC 8221a0e1
	add      r2, r2, #0xa             ; 020938B0 0a2082e2
	bl       Sub_020CA8EC             ; 020938B4 0cdc00eb
.loc_020938B8:
	tst      r5, #0x100               ; 020938B8 010c15e3
	beq      .loc_020938E0            ; 020938BC 0700000a
	ldr      r0, [r6, #4]             ; 020938C0 040096e5
	mov      r1, r4                   ; 020938C4 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 020938C8 1c0090e5
	ldrsh    r2, [r0, #0xbe]          ; 020938CC fe2bd0e1
	add      r0, r0, #0x8c            ; 020938D0 8c0080e2
	lsl      r2, r2, #3               ; 020938D4 8221a0e1
	add      r2, r2, #0xa             ; 020938D8 0a2082e2
	bl       Sub_020CA8EC             ; 020938DC 02dc00eb
.loc_020938E0:
	tst      r5, #0x200               ; 020938E0 020c15e3
	beq      .loc_02093908            ; 020938E4 0700000a
	ldr      r0, [r6, #4]             ; 020938E8 040096e5
	mov      r1, r4                   ; 020938EC 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 020938F0 1c0090e5
	ldrsh    r2, [r0, #0xbe]          ; 020938F4 fe2bd0e1
	add      r0, r0, #0x90            ; 020938F8 900080e2
	lsl      r2, r2, #3               ; 020938FC 8221a0e1
	add      r2, r2, #0xa             ; 02093900 0a2082e2
	bl       Sub_020CA8EC             ; 02093904 f8db00eb
.loc_02093908:
	tst      r5, #0x400               ; 02093908 010b15e3
	popeq    {r4, r5, r6, pc}         ; 0209390C 7080bd08
	ldr      r0, [r6, #4]             ; 02093910 040096e5
	mov      r1, r4                   ; 02093914 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 02093918 1c0090e5
	ldrsh    r2, [r0, #0xbe]          ; 0209391C fe2bd0e1
	add      r0, r0, #0x94            ; 02093920 940080e2
	lsl      r2, r2, #3               ; 02093924 8221a0e1
	add      r2, r2, #0xa             ; 02093928 0a2082e2
	bl       Sub_020CA8EC             ; 0209392C eedb00eb
	pop      {r4, r5, r6, pc}         ; 02093930 7080bde8
	.word    0x0223275C          ; 02093934


Sub_02093938::
; General logic (not yet identified)
; arm at 0x02093938, 0x148 bytes
; calls: UiObjSetFlag2
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02093938 70402de9
	mov      r5, r0                   ; 0209393C 0050a0e1
	mov      r4, r1                   ; 02093940 0140a0e1
	tst      r5, #1                   ; 02093944 010015e3
	ldr      r6, [pc, #0x12c]         ; 02093948 2c619fe5
	beq      .loc_02093960            ; 0209394C 0300000a
	ldr      r0, [r6, #4]             ; 02093950 040096e5
	ldr      r0, [r0, #0x1c]          ; 02093954 1c0090e5
	add      r0, r0, #0x6c            ; 02093958 6c0080e2
	bl       UiObjSetFlag2            ; 0209395C 00dc00eb
.loc_02093960:
	tst      r5, #2                   ; 02093960 020015e3
	beq      .loc_0209397C            ; 02093964 0400000a
	ldr      r0, [r6, #4]             ; 02093968 040096e5
	mov      r1, r4                   ; 0209396C 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 02093970 1c0090e5
	add      r0, r0, #0x70            ; 02093974 700080e2
	bl       UiObjSetFlag2            ; 02093978 f9db00eb
.loc_0209397C:
	tst      r5, #4                   ; 0209397C 040015e3
	beq      .loc_02093998            ; 02093980 0400000a
	ldr      r0, [r6, #4]             ; 02093984 040096e5
	mov      r1, r4                   ; 02093988 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 0209398C 1c0090e5
	add      r0, r0, #0x74            ; 02093990 740080e2
	bl       UiObjSetFlag2            ; 02093994 f2db00eb
.loc_02093998:
	tst      r5, #8                   ; 02093998 080015e3
	beq      .loc_020939B4            ; 0209399C 0400000a
	ldr      r0, [r6, #4]             ; 020939A0 040096e5
	mov      r1, r4                   ; 020939A4 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 020939A8 1c0090e5
	add      r0, r0, #0x78            ; 020939AC 780080e2
	bl       UiObjSetFlag2            ; 020939B0 ebdb00eb
.loc_020939B4:
	tst      r5, #0x10                ; 020939B4 100015e3
	beq      .loc_020939D0            ; 020939B8 0400000a
	ldr      r0, [r6, #4]             ; 020939BC 040096e5
	mov      r1, r4                   ; 020939C0 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 020939C4 1c0090e5
	add      r0, r0, #0x7c            ; 020939C8 7c0080e2
	bl       UiObjSetFlag2            ; 020939CC e4db00eb
.loc_020939D0:
	tst      r5, #0x20                ; 020939D0 200015e3
	beq      .loc_020939EC            ; 020939D4 0400000a
	ldr      r0, [r6, #4]             ; 020939D8 040096e5
	mov      r1, r4                   ; 020939DC 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 020939E0 1c0090e5
	add      r0, r0, #0x80            ; 020939E4 800080e2
	bl       UiObjSetFlag2            ; 020939E8 dddb00eb
.loc_020939EC:
	tst      r5, #0x40                ; 020939EC 400015e3
	beq      .loc_02093A08            ; 020939F0 0400000a
	ldr      r0, [r6, #4]             ; 020939F4 040096e5
	mov      r1, r4                   ; 020939F8 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 020939FC 1c0090e5
	add      r0, r0, #0x84            ; 02093A00 840080e2
	bl       UiObjSetFlag2            ; 02093A04 d6db00eb
.loc_02093A08:
	tst      r5, #0x80                ; 02093A08 800015e3
	beq      .loc_02093A24            ; 02093A0C 0400000a
	ldr      r0, [r6, #4]             ; 02093A10 040096e5
	mov      r1, r4                   ; 02093A14 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 02093A18 1c0090e5
	add      r0, r0, #0x88            ; 02093A1C 880080e2
	bl       UiObjSetFlag2            ; 02093A20 cfdb00eb
.loc_02093A24:
	tst      r5, #0x100               ; 02093A24 010c15e3
	beq      .loc_02093A40            ; 02093A28 0400000a
	ldr      r0, [r6, #4]             ; 02093A2C 040096e5
	mov      r1, r4                   ; 02093A30 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 02093A34 1c0090e5
	add      r0, r0, #0x8c            ; 02093A38 8c0080e2
	bl       UiObjSetFlag2            ; 02093A3C c8db00eb
.loc_02093A40:
	tst      r5, #0x200               ; 02093A40 020c15e3
	beq      .loc_02093A5C            ; 02093A44 0400000a
	ldr      r0, [r6, #4]             ; 02093A48 040096e5
	mov      r1, r4                   ; 02093A4C 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 02093A50 1c0090e5
	add      r0, r0, #0x90            ; 02093A54 900080e2
	bl       UiObjSetFlag2            ; 02093A58 c1db00eb
.loc_02093A5C:
	tst      r5, #0x400               ; 02093A5C 010b15e3
	popeq    {r4, r5, r6, pc}         ; 02093A60 7080bd08
	ldr      r0, [r6, #4]             ; 02093A64 040096e5
	mov      r1, r4                   ; 02093A68 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 02093A6C 1c0090e5
	add      r0, r0, #0x94            ; 02093A70 940080e2
	bl       UiObjSetFlag2            ; 02093A74 badb00eb
	pop      {r4, r5, r6, pc}         ; 02093A78 7080bde8
	.word    0x0223275C          ; 02093A7C


Sub_02093A80::
; Uses multiply instructions
; Contains a loop
; arm at 0x02093A80, 0x53C bytes
; calls: Sub_02093FBC, Thunk_02088E5C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02093A80 f84f2de9
	sub      sp, sp, #0x30            ; 02093A84 30d04de2
	mov      fp, #2                   ; 02093A88 02b0a0e3
	mov      r6, #1                   ; 02093A8C 0160a0e3
	mov      r7, #0                   ; 02093A90 0070a0e3
	bl       Sub_02093FBC             ; 02093A94 480100eb
	ldr      r4, [pc, #0x518]         ; 02093A98 18459fe5
	ldr      r0, [r4, #4]             ; 02093A9C 040094e5
	ldr      r1, [r0, #0x1c]          ; 02093AA0 1c1090e5
	ldr      r1, [r1, #0xa8]          ; 02093AA4 a81091e5
	str      r1, [sp]                 ; 02093AA8 00108de5
	ldr      r1, [r0, #0x1c]          ; 02093AAC 1c1090e5
	ldr      r1, [r1, #0xac]          ; 02093AB0 ac1091e5
	str      r1, [sp, #4]             ; 02093AB4 04108de5
	ldr      r1, [r0, #0x1c]          ; 02093AB8 1c1090e5
	ldr      r1, [r1, #0xc8]          ; 02093ABC c81091e5
	tst      r1, #0x6000              ; 02093AC0 060a11e3
	beq      .loc_02093B8C            ; 02093AC4 3000000a
	tst      r1, #0x2000              ; 02093AC8 020a11e3
	movne    r1, #5                   ; 02093ACC 0510a013
	strhne   r1, [sp, #0x20]          ; 02093AD0 b012cd11
	moveq    r1, #7                   ; 02093AD4 0710a003
	strheq   r1, [sp, #0x20]          ; 02093AD8 b012cd01
	sub      r1, r7, #1               ; 02093ADC 011047e2
	ldr      r3, [r4, #4]             ; 02093AE0 043094e5
	str      r7, [sp, #8]             ; 02093AE4 08708de5
	str      r1, [sp, #0xc]           ; 02093AE8 0c108de5
	ldr      r1, [r3, #0x1c]          ; 02093AEC 1c1093e5
	ldrsh    r2, [r1, #0xb2]          ; 02093AF0 f22bd1e1
	mov      r1, #7                   ; 02093AF4 0710a0e3
	add      r2, r2, #1               ; 02093AF8 012082e2
	and      r2, r2, #0xff            ; 02093AFC ff2002e2
	str      r2, [sp, #0x10]          ; 02093B00 10208de5
	str      r6, [sp, #0x18]          ; 02093B04 18608de5
	str      r1, [sp, #0x14]          ; 02093B08 14108de5
	ldr      r1, [r3, #0x1c]          ; 02093B0C 1c1093e5
	ldr      r3, [r4, #4]             ; 02093B10 043094e5
	ldr      r1, [r1, #0xc8]          ; 02093B14 c81091e5
	tst      r1, #0x40000             ; 02093B18 010711e3
	movne    r1, #6                   ; 02093B1C 0610a013
	strne    r1, [sp, #0x18]          ; 02093B20 18108d15
	ldr      r2, [r3, #0x1c]          ; 02093B24 1c2093e5
	mov      r1, #0xc                 ; 02093B28 0c10a0e3
	ldrh     r2, [r2, #0xcc]          ; 02093B2C bc2cd2e1
	add      r2, r2, #0x24            ; 02093B30 242082e2
	str      r2, [sp, #0x1c]          ; 02093B34 1c208de5
	strh     fp, [sp, #0x22]          ; 02093B38 b2b2cde1
	strh     r1, [sp, #0x24]          ; 02093B3C b412cde1
	ldr      r1, [r3, #0x1c]          ; 02093B40 1c1093e5
	ldrsh    r1, [r1, #0xbe]          ; 02093B44 fe1bd1e1
	add      r1, r1, #0x12            ; 02093B48 121081e2
	strh     r1, [sp, #0x26]          ; 02093B4C b612cde1
	ldr      r1, [r3, #0x1c]          ; 02093B50 1c1093e5
	ldr      r1, [r1, #0xc8]          ; 02093B54 c81091e5
	tst      r1, #0x20000             ; 02093B58 020811e3
	ldrshne  r1, [sp, #0x26]          ; 02093B5C f612dd11
	strh     r7, [sp, #0x28]          ; 02093B60 b872cde1
	subne    r1, r1, #1               ; 02093B64 01104112
	strhne   r1, [sp, #0x26]          ; 02093B68 b612cd11
	ldr      r0, [r0, #0x1c]          ; 02093B6C 1c0090e5
	add      r1, sp, #0               ; 02093B70 00108de2
	add      r0, r0, #0x680           ; 02093B74 1a0d80e2
	bl       Thunk_02088E5C           ; 02093B78 b7d4ffeb
	ldr      r0, [r4, #4]             ; 02093B7C 040094e5
	ldr      r0, [r0, #0x1c]          ; 02093B80 1c0090e5
	add      r0, r0, #0x700           ; 02093B84 070c80e2
	strh     r6, [r0, #0xb4]          ; 02093B88 b46bc0e1
.loc_02093B8C:
	ldr      r0, [r4, #4]             ; 02093B8C 040094e5
	ldr      r2, [r0, #0x1c]          ; 02093B90 1c2090e5
	ldrsh    r0, [r2, #0xba]          ; 02093B94 fa0bd2e1
	cmp      r0, #0                   ; 02093B98 000050e3
	beq      .loc_02093BAC            ; 02093B9C 0200000a
	ldr      r0, [r2, #0xc8]          ; 02093BA0 c80092e5
	tst      r0, #0x8000              ; 02093BA4 020910e3
	bne      .loc_02093C90            ; 02093BA8 3800001a
.loc_02093BAC:
	mov      sb, #0                   ; 02093BAC 0090a0e3
	mvn      r8, #0                   ; 02093BB0 0080e0e3
	mov      r5, #7                   ; 02093BB4 0750a0e3
	mov      sl, #3                   ; 02093BB8 03a0a0e3
.loc_02093BBC:
	ldr      r0, [r4, #4]             ; 02093BBC 040094e5
	ldr      r1, [r0, #0x1c]          ; 02093BC0 1c1090e5
	add      r1, r1, sb, lsl #1       ; 02093BC4 891081e0
	add      r1, r1, #0x700           ; 02093BC8 071c81e2
	ldrsh    r1, [r1, #0x90]          ; 02093BCC f019d1e1
	cmp      r1, #0                   ; 02093BD0 000051e3
	bne      .loc_02093C74            ; 02093BD4 2600001a
	str      r7, [sp, #8]             ; 02093BD8 08708de5
	str      r8, [sp, #0xc]           ; 02093BDC 0c808de5
	ldr      r1, [r0, #0x1c]          ; 02093BE0 1c1090e5
	tst      sb, #1                   ; 02093BE4 010019e3
	ldrsh    r1, [r1, #0xb2]          ; 02093BE8 f21bd1e1
	add      r1, r1, #1               ; 02093BEC 011081e2
	and      r1, r1, #0xff            ; 02093BF0 ff1001e2
	str      r1, [sp, #0x10]          ; 02093BF4 10108de5
	str      r5, [sp, #0x14]          ; 02093BF8 14508de5
	ldr      r0, [r0, #0x1c]          ; 02093BFC 1c0090e5
	ldrh     r0, [r0, #0xcc]          ; 02093C00 bc0cd0e1
	add      r1, r0, #0x34            ; 02093C04 341080e2
	mov      r0, #0x38                ; 02093C08 3800a0e3
	mla      r0, sb, r0, r1           ; 02093C0C 991020e0
	str      r0, [sp, #0x1c]          ; 02093C10 1c008de5
	mov      r0, #0x1c                ; 02093C14 1c00a0e3
	strne    sl, [sp, #0x18]          ; 02093C18 18a08d15
	strh     r0, [sp, #0x20]          ; 02093C1C b002cde1
	ldr      r0, [r4, #4]             ; 02093C20 040094e5
	streq    r6, [sp, #0x18]          ; 02093C24 18608d05
	strh     fp, [sp, #0x22]          ; 02093C28 b2b2cde1
	strh     r6, [sp, #0x24]          ; 02093C2C b462cde1
	ldr      r2, [r0, #0x1c]          ; 02093C30 1c2090e5
	add      r1, sp, #0               ; 02093C34 00108de2
	ldrsh    r2, [r2, #0xbe]          ; 02093C38 fe2bd2e1
	add      r2, r2, #4               ; 02093C3C 042082e2
	add      r2, r2, sb, lsl #1       ; 02093C40 892082e0
	strh     r2, [sp, #0x26]          ; 02093C44 b622cde1
	strh     r7, [sp, #0x28]          ; 02093C48 b872cde1
	ldr      r0, [r0, #0x1c]          ; 02093C4C 1c0090e5
	add      r2, r0, #0xe0            ; 02093C50 e02080e2
	mov      r0, #0x50                ; 02093C54 5000a0e3
	mla      r0, sb, r0, r2           ; 02093C58 992020e0
	bl       Thunk_02088E5C           ; 02093C5C 7ed4ffeb
	ldr      r0, [r4, #4]             ; 02093C60 040094e5
	ldr      r0, [r0, #0x1c]          ; 02093C64 1c0090e5
	add      r0, r0, sb, lsl #1       ; 02093C68 890080e0
	add      r0, r0, #0x700           ; 02093C6C 070c80e2
	strh     r6, [r0, #0x90]          ; 02093C70 b069c0e1
.loc_02093C74:
	add      r0, sb, #1               ; 02093C74 010089e2
	lsl      r0, r0, #0x10            ; 02093C78 0008a0e1
	asr      sb, r0, #0x10            ; 02093C7C 4098a0e1
	cmp      sb, #6                   ; 02093C80 060059e3
	blt      .loc_02093BBC            ; 02093C84 ccffffba
	add      sp, sp, #0x30            ; 02093C88 30d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02093C8C f88fbde8
.loc_02093C90:
	ldrsh    r1, [r2, #0xce]          ; 02093C90 fe1cd2e1
	ldrsh    r0, [r2, #0xd0]          ; 02093C94 f00dd2e1
	mov      sl, #0                   ; 02093C98 00a0a0e3
	mvn      r5, #0                   ; 02093C9C 0050e0e3
	add      r0, r1, r0               ; 02093CA0 000081e0
	rsb      r0, r0, #0x1c            ; 02093CA4 1c0060e2
	lsl      r0, r0, #0x10            ; 02093CA8 0008a0e1
	asr      sb, r0, #0x10            ; 02093CAC 4098a0e1
	lsl      r8, sb, #1               ; 02093CB0 8980a0e1
.loc_02093CB4:
	ldr      r1, [r4, #4]             ; 02093CB4 041094e5
	ldr      r0, [r1, #0x1c]          ; 02093CB8 1c0091e5
	add      r0, r0, sl, lsl #1       ; 02093CBC 8a0080e0
	add      r0, r0, #0x700           ; 02093CC0 070c80e2
	ldrsh    r0, [r0, #0x90]          ; 02093CC4 f009d0e1
	cmp      r0, #0                   ; 02093CC8 000050e3
	bne      .loc_02093D80            ; 02093CCC 2b00001a
	str      r7, [sp, #8]             ; 02093CD0 08708de5
	str      r5, [sp, #0xc]           ; 02093CD4 0c508de5
	ldr      r0, [r1, #0x1c]          ; 02093CD8 1c0091e5
	tst      sl, #1                   ; 02093CDC 01001ae3
	ldrsh    r0, [r0, #0xb2]          ; 02093CE0 f20bd0e1
	add      r1, sp, #0               ; 02093CE4 00108de2
	add      r0, r0, #1               ; 02093CE8 010080e2
	and      r0, r0, #0xff            ; 02093CEC ff0000e2
	str      r0, [sp, #0x10]          ; 02093CF0 10008de5
	mov      r0, #7                   ; 02093CF4 0700a0e3
	str      r0, [sp, #0x14]          ; 02093CF8 14008de5
	movne    r0, #3                   ; 02093CFC 0300a013
	strne    r0, [sp, #0x18]          ; 02093D00 18008d15
	ldr      r0, [r4, #4]             ; 02093D04 040094e5
	streq    r6, [sp, #0x18]          ; 02093D08 18608d05
	ldr      r2, [r0, #0x1c]          ; 02093D0C 1c2090e5
	ldrh     r2, [r2, #0xcc]          ; 02093D10 bc2cd2e1
	add      r2, r2, #0x34            ; 02093D14 342082e2
	mla      r2, sl, r8, r2           ; 02093D18 9a2822e0
	strh     sb, [sp, #0x20]          ; 02093D1C b092cde1
	strh     fp, [sp, #0x22]          ; 02093D20 b2b2cde1
	str      r2, [sp, #0x1c]          ; 02093D24 1c208de5
	ldr      r2, [r0, #0x1c]          ; 02093D28 1c2090e5
	ldrsh    r3, [r2, #0xce]          ; 02093D2C fe3cd2e1
	ldrsh    r2, [r2, #0xd0]          ; 02093D30 f02dd2e1
	add      r2, r3, r2               ; 02093D34 022083e0
	add      r2, r2, #1               ; 02093D38 012082e2
	strh     r2, [sp, #0x24]          ; 02093D3C b422cde1
	ldr      r2, [r0, #0x1c]          ; 02093D40 1c2090e5
	ldrsh    r2, [r2, #0xbe]          ; 02093D44 fe2bd2e1
	add      r2, r2, #4               ; 02093D48 042082e2
	add      r2, r2, sl, lsl #1       ; 02093D4C 8a2082e0
	strh     r2, [sp, #0x26]          ; 02093D50 b622cde1
	strh     r7, [sp, #0x28]          ; 02093D54 b872cde1
	ldr      r0, [r0, #0x1c]          ; 02093D58 1c0090e5
	add      r2, r0, #0xe0            ; 02093D5C e02080e2
	mov      r0, #0x50                ; 02093D60 5000a0e3
	mla      r0, sl, r0, r2           ; 02093D64 9a2020e0
	bl       Thunk_02088E5C           ; 02093D68 3bd4ffeb
	ldr      r0, [r4, #4]             ; 02093D6C 040094e5
	ldr      r0, [r0, #0x1c]          ; 02093D70 1c0090e5
	add      r0, r0, sl, lsl #1       ; 02093D74 8a0080e0
	add      r0, r0, #0x700           ; 02093D78 070c80e2
	strh     r6, [r0, #0x90]          ; 02093D7C b069c0e1
.loc_02093D80:
	add      r0, sl, #1               ; 02093D80 01008ae2
	lsl      r0, r0, #0x10            ; 02093D84 0008a0e1
	asr      sl, r0, #0x10            ; 02093D88 40a8a0e1
	cmp      sl, #6                   ; 02093D8C 06005ae3
	blt      .loc_02093CB4            ; 02093D90 c7ffffba
	mov      r0, #0xc                 ; 02093D94 0c00a0e3
	mul      r8, sb, r0               ; 02093D98 990008e0
	ldr      r4, [pc, #0x214]         ; 02093D9C 14429fe5
	mov      r5, #1                   ; 02093DA0 0150a0e3
	mov      sl, #0                   ; 02093DA4 00a0a0e3
	mov      r7, #3                   ; 02093DA8 0370a0e3
	mvn      r6, #0                   ; 02093DAC 0060e0e3
	mov      fp, #4                   ; 02093DB0 04b0a0e3
.loc_02093DB4:
	ldr      r1, [r4, #4]             ; 02093DB4 041094e5
	ldr      r0, [r1, #0x1c]          ; 02093DB8 1c0091e5
	add      r0, r0, sl, lsl #1       ; 02093DBC 8a0080e0
	add      r0, r0, #0x700           ; 02093DC0 070c80e2
	ldrsh    r0, [r0, #0x9c]          ; 02093DC4 fc09d0e1
	cmp      r0, #0                   ; 02093DC8 000050e3
	bne      .loc_02093E84            ; 02093DCC 2c00001a
	str      r7, [sp, #8]             ; 02093DD0 08708de5
	str      r6, [sp, #0xc]           ; 02093DD4 0c608de5
	ldr      r0, [r1, #0x1c]          ; 02093DD8 1c0091e5
	tst      sl, #1                   ; 02093DDC 01001ae3
	ldrsh    r0, [r0, #0xb2]          ; 02093DE0 f20bd0e1
	add      r2, sl, #6               ; 02093DE4 06208ae2
	add      r1, sp, #0               ; 02093DE8 00108de2
	add      r0, r0, #2               ; 02093DEC 020080e2
	and      r0, r0, #0xff            ; 02093DF0 ff0000e2
	strne    r7, [sp, #0x18]          ; 02093DF4 18708d15
	str      r0, [sp, #0x10]          ; 02093DF8 10008de5
	str      fp, [sp, #0x14]          ; 02093DFC 14b08de5
	streq    r5, [sp, #0x18]          ; 02093E00 18508d05
	ldr      r3, [r4, #4]             ; 02093E04 043094e5
	ldr      ip, [r3, #0x1c]          ; 02093E08 1cc093e5
	ldrh     r0, [ip, #0xcc]          ; 02093E0C bc0cdce1
	ldrsh    ip, [ip, #0xce]          ; 02093E10 feccdce1
	add      r0, r0, #0x34            ; 02093E14 340080e2
	add      r0, r0, r8               ; 02093E18 080080e0
	lsl      ip, ip, #1               ; 02093E1C 8cc0a0e1
	mla      r0, sl, ip, r0           ; 02093E20 9a0c20e0
	str      r0, [sp, #0x1c]          ; 02093E24 1c008de5
	ldr      r0, [r3, #0x1c]          ; 02093E28 1c0093e5
	ldrsh    r0, [r0, #0xce]          ; 02093E2C fe0cd0e1
	strh     r0, [sp, #0x20]          ; 02093E30 b002cde1
	mov      r0, #2                   ; 02093E34 0200a0e3
	strh     r5, [sp, #0x24]          ; 02093E38 b452cde1
	strh     r0, [sp, #0x22]          ; 02093E3C b202cde1
	ldr      r0, [r3, #0x1c]          ; 02093E40 1c0093e5
	ldrsh    r0, [r0, #0xbe]          ; 02093E44 fe0bd0e1
	add      r0, r0, #4               ; 02093E48 040080e2
	add      r0, r0, sl, lsl #1       ; 02093E4C 8a0080e0
	strh     r0, [sp, #0x26]          ; 02093E50 b602cde1
	mov      r0, #0                   ; 02093E54 0000a0e3
	strh     r0, [sp, #0x28]          ; 02093E58 b802cde1
	ldr      r0, [r3, #0x1c]          ; 02093E5C 1c0093e5
	add      r3, r0, #0xe0            ; 02093E60 e03080e2
	mov      r0, #0x50                ; 02093E64 5000a0e3
	mla      r0, r2, r0, r3           ; 02093E68 923020e0
	bl       Thunk_02088E5C           ; 02093E6C fad3ffeb
	ldr      r0, [r4, #4]             ; 02093E70 040094e5
	ldr      r0, [r0, #0x1c]          ; 02093E74 1c0090e5
	add      r0, r0, sl, lsl #1       ; 02093E78 8a0080e0
	add      r0, r0, #0x700           ; 02093E7C 070c80e2
	strh     r5, [r0, #0x9c]          ; 02093E80 bc59c0e1
.loc_02093E84:
	add      r0, sl, #1               ; 02093E84 01008ae2
	lsl      r0, r0, #0x10            ; 02093E88 0008a0e1
	asr      sl, r0, #0x10            ; 02093E8C 40a8a0e1
	cmp      sl, #6                   ; 02093E90 06005ae3
	blt      .loc_02093DB4            ; 02093E94 c6ffffba
	ldr      r8, [pc, #0x118]         ; 02093E98 18819fe5
	mov      r6, #1                   ; 02093E9C 0160a0e3
	mov      r7, #0                   ; 02093EA0 0070a0e3
	mvn      r5, #0                   ; 02093EA4 0050e0e3
	mov      r4, #4                   ; 02093EA8 0440a0e3
.loc_02093EAC:
	ldr      r1, [r8, #4]             ; 02093EAC 041098e5
	ldr      r0, [r1, #0x1c]          ; 02093EB0 1c0091e5
	add      r0, r0, r7, lsl #1       ; 02093EB4 870080e0
	add      r0, r0, #0x700           ; 02093EB8 070c80e2
	ldrsh    r0, [r0, #0xa8]          ; 02093EBC f80ad0e1
	cmp      r0, #0                   ; 02093EC0 000050e3
	bne      .loc_02093F9C            ; 02093EC4 3400001a
	str      r6, [sp, #8]             ; 02093EC8 08608de5
	str      r5, [sp, #0xc]           ; 02093ECC 0c508de5
	ldr      r0, [r1, #0x1c]          ; 02093ED0 1c0091e5
	tst      r7, #1                   ; 02093ED4 010017e3
	ldrsh    r0, [r0, #0xb2]          ; 02093ED8 f20bd0e1
	add      r2, r7, #0xc             ; 02093EDC 0c2087e2
	add      r1, sp, #0               ; 02093EE0 00108de2
	add      r0, r0, #2               ; 02093EE4 020080e2
	and      r0, r0, #0xff            ; 02093EE8 ff0000e2
	str      r0, [sp, #0x10]          ; 02093EEC 10008de5
	movne    r0, #3                   ; 02093EF0 0300a013
	strne    r0, [sp, #0x18]          ; 02093EF4 18008d15
	str      r4, [sp, #0x14]          ; 02093EF8 14408de5
	streq    r6, [sp, #0x18]          ; 02093EFC 18608d05
	ldr      r0, [r8, #4]             ; 02093F00 040098e5
	ldr      sl, [r0, #0x1c]          ; 02093F04 1ca090e5
	ldrsh    r3, [sl, #0xce]          ; 02093F08 fe3cdae1
	ldrh     fp, [sl, #0xcc]          ; 02093F0C bcbcdae1
	ldrsh    sl, [sl, #0xd0]          ; 02093F10 f0addae1
	add      ip, sb, r3               ; 02093F14 03c089e0
	mov      r3, #0xc                 ; 02093F18 0c30a0e3
	mul      r3, ip, r3               ; 02093F1C 9c0303e0
	add      r3, r3, #0x34            ; 02093F20 343083e2
	add      fp, r3, fp               ; 02093F24 0bb083e0
	lsl      r3, sl, #1               ; 02093F28 8a30a0e1
	mla      r3, r7, r3, fp           ; 02093F2C 97b323e0
	str      r3, [sp, #0x1c]          ; 02093F30 1c308de5
	ldr      r3, [r0, #0x1c]          ; 02093F34 1c3090e5
	ldrsh    r3, [r3, #0xd0]          ; 02093F38 f03dd3e1
	strh     r3, [sp, #0x20]          ; 02093F3C b032cde1
	mov      r3, #2                   ; 02093F40 0230a0e3
	strh     r3, [sp, #0x22]          ; 02093F44 b232cde1
	ldr      r3, [r0, #0x1c]          ; 02093F48 1c3090e5
	ldrsh    r3, [r3, #0xce]          ; 02093F4C fe3cd3e1
	add      r3, r3, #1               ; 02093F50 013083e2
	strh     r3, [sp, #0x24]          ; 02093F54 b432cde1
	ldr      r3, [r0, #0x1c]          ; 02093F58 1c3090e5
	ldrsh    r3, [r3, #0xbe]          ; 02093F5C fe3bd3e1
	add      r3, r3, #4               ; 02093F60 043083e2
	add      r3, r3, r7, lsl #1       ; 02093F64 873083e0
	strh     r3, [sp, #0x26]          ; 02093F68 b632cde1
	mov      r3, #0                   ; 02093F6C 0030a0e3
	strh     r3, [sp, #0x28]          ; 02093F70 b832cde1
	ldr      r0, [r0, #0x1c]          ; 02093F74 1c0090e5
	add      r3, r0, #0xe0            ; 02093F78 e03080e2
	mov      r0, #0x50                ; 02093F7C 5000a0e3
	mla      r0, r2, r0, r3           ; 02093F80 923020e0
	bl       Thunk_02088E5C           ; 02093F84 b4d3ffeb
	ldr      r0, [r8, #4]             ; 02093F88 040098e5
	ldr      r0, [r0, #0x1c]          ; 02093F8C 1c0090e5
	add      r0, r0, r7, lsl #1       ; 02093F90 870080e0
	add      r0, r0, #0x700           ; 02093F94 070c80e2
	strh     r6, [r0, #0xa8]          ; 02093F98 b86ac0e1
.loc_02093F9C:
	add      r0, r7, #1               ; 02093F9C 010087e2
	lsl      r0, r0, #0x10            ; 02093FA0 0008a0e1
	asr      r7, r0, #0x10            ; 02093FA4 4078a0e1
	cmp      r7, #6                   ; 02093FA8 060057e3
	blt      .loc_02093EAC            ; 02093FAC beffffba
	add      sp, sp, #0x30            ; 02093FB0 30d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02093FB4 f88fbde8
	.word    0x0223275C          ; 02093FB8


Sub_02093FBC::
; Uses multiply instructions
; Contains a loop
; arm at 0x02093FBC, 0xC0 bytes
; calls: CanvasClear, GfxResourceFree
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02093FBC f0412de9
	mov      r5, #0                   ; 02093FC0 0050a0e3
	ldr      r8, [pc, #0xac]          ; 02093FC4 ac809fe5
	mov      r4, r5                   ; 02093FC8 0540a0e1
	mov      r7, #0x50                ; 02093FCC 5070a0e3
.loc_02093FD0:
	ldr      r0, [r8, #4]             ; 02093FD0 040098e5
	ldr      r0, [r0, #0x1c]          ; 02093FD4 1c0090e5
	add      r0, r0, r5, lsl #1       ; 02093FD8 850080e0
	add      r0, r0, #0x700           ; 02093FDC 070c80e2
	ldrsh    r1, [r0, #0x90]          ; 02093FE0 f019d0e1
	cmp      r1, #0                   ; 02093FE4 000051e3
	beq      .loc_0209401C            ; 02093FE8 0b00000a
	strh     r4, [r0, #0x90]          ; 02093FEC b049c0e1
	ldr      r0, [r8, #4]             ; 02093FF0 040098e5
	mul      r6, r5, r7               ; 02093FF4 950706e0
	ldr      r0, [r0, #0x1c]          ; 02093FF8 1c0090e5
	add      r0, r0, #0xe0            ; 02093FFC e00080e2
	add      r0, r0, r6               ; 02094000 060080e0
	bl       CanvasClear              ; 02094004 b1d4ffeb
	ldr      r0, [r8, #4]             ; 02094008 040098e5
	ldr      r0, [r0, #0x1c]          ; 0209400C 1c0090e5
	add      r0, r0, #0xe0            ; 02094010 e00080e2
	add      r0, r0, r6               ; 02094014 060080e0
	bl       GfxResourceFree          ; 02094018 7ed4ffeb
.loc_0209401C:
	add      r0, r5, #1               ; 0209401C 010085e2
	lsl      r0, r0, #0x10            ; 02094020 0008a0e1
	asr      r5, r0, #0x10            ; 02094024 4058a0e1
	cmp      r5, #0x12                ; 02094028 120055e3
	blt      .loc_02093FD0            ; 0209402C e7ffffba
	ldr      r4, [pc, #0x40]          ; 02094030 40409fe5
	ldr      r0, [r4, #4]             ; 02094034 040094e5
	ldr      r0, [r0, #0x1c]          ; 02094038 1c0090e5
	add      r0, r0, #0x700           ; 0209403C 070c80e2
	ldrsh    r1, [r0, #0xb4]          ; 02094040 f41bd0e1
	cmp      r1, #0                   ; 02094044 000051e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 02094048 f081bd08
	mov      r1, #0                   ; 0209404C 0010a0e3
	strh     r1, [r0, #0xb4]          ; 02094050 b41bc0e1
	ldr      r0, [r4, #4]             ; 02094054 040094e5
	ldr      r0, [r0, #0x1c]          ; 02094058 1c0090e5
	add      r0, r0, #0x680           ; 0209405C 1a0d80e2
	bl       CanvasClear              ; 02094060 9ad4ffeb
	ldr      r0, [r4, #4]             ; 02094064 040094e5
	ldr      r0, [r0, #0x1c]          ; 02094068 1c0090e5
	add      r0, r0, #0x680           ; 0209406C 1a0d80e2
	bl       GfxResourceFree          ; 02094070 68d4ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02094074 f081bde8
	.word    0x0223275C          ; 02094078


Sub_0209407C::
; Contains a loop
; arm at 0x0209407C, 0x1EC bytes
; calls: HeapAlloc, AllocCountInc, Memset_020CA784, MiCpuFill8, ResourceRefAcquire
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0209407C f8402de9
	ldr      r0, [pc, #0x1d8]         ; 02094080 d8019fe5
	mov      r1, #0x7d0               ; 02094084 7d1ea0e3
	ldr      r0, [r0]                 ; 02094088 000090e5
	mov      r2, #4                   ; 0209408C 0420a0e3
	bl       HeapAlloc                ; 02094090 8d51feeb
	movs     r7, r0                   ; 02094094 0070b0e1
	beq      .loc_020940A0            ; 02094098 0000000a
	bl       AllocCountInc            ; 0209409C 1d98ffeb
.loc_020940A0:
	ldr      r4, [pc, #0x1bc]         ; 020940A0 bc419fe5
	mov      r5, #0                   ; 020940A4 0050a0e3
	ldr      r0, [r4, #4]             ; 020940A8 040094e5
	sub      r6, r5, #3               ; 020940AC 036045e2
	str      r7, [r0, #0x1c]          ; 020940B0 1c7080e5
	ldr      r0, [r4, #4]             ; 020940B4 040094e5
	sub      r2, r5, #1               ; 020940B8 012045e2
	ldr      r1, [r0, #0x1c]          ; 020940BC 1c1090e5
	mov      r0, r5                   ; 020940C0 0500a0e1
	strh     r5, [r1, #0xc0]          ; 020940C4 b05cc1e1
	ldr      r3, [r4, #4]             ; 020940C8 043094e5
	mov      r1, #0x25                ; 020940CC 2510a0e3
	ldr      r3, [r3, #0x1c]          ; 020940D0 1c3093e5
	strh     r5, [r3, #0xc2]          ; 020940D4 b25cc3e1
	ldr      r3, [r4, #4]             ; 020940D8 043094e5
	ldr      r3, [r3, #0x1c]          ; 020940DC 1c3093e5
	add      r3, r3, #0x700           ; 020940E0 073c83e2
	strh     r5, [r3, #0xb6]          ; 020940E4 b65bc3e1
	ldr      r3, [r4, #4]             ; 020940E8 043094e5
	ldr      r3, [r3, #0x1c]          ; 020940EC 1c3093e5
	add      r3, r3, #0x700           ; 020940F0 073c83e2
	strh     r5, [r3, #0xba]          ; 020940F4 ba5bc3e1
	ldr      r3, [r4, #4]             ; 020940F8 043094e5
	ldr      r3, [r3, #0x1c]          ; 020940FC 1c3093e5
	add      r3, r3, #0x700           ; 02094100 073c83e2
	strh     r5, [r3, #0xbc]          ; 02094104 bc5bc3e1
	ldr      r3, [r4, #4]             ; 02094108 043094e5
	ldr      r3, [r3, #0x1c]          ; 0209410C 1c3093e5
	add      r3, r3, #0x700           ; 02094110 073c83e2
	strh     r6, [r3, #0xb8]          ; 02094114 b86bc3e1
	ldr      r3, [r4, #4]             ; 02094118 043094e5
	ldr      r3, [r3, #0x1c]          ; 0209411C 1c3093e5
	add      r3, r3, #0x700           ; 02094120 073c83e2
	strh     r5, [r3, #0xbe]          ; 02094124 be5bc3e1
	ldr      r3, [r4, #4]             ; 02094128 043094e5
	ldr      r3, [r3, #0x1c]          ; 0209412C 1c3093e5
	add      r3, r3, #0x700           ; 02094130 073c83e2
	strh     r5, [r3, #0xc2]          ; 02094134 b25cc3e1
	ldr      r3, [r4, #4]             ; 02094138 043094e5
	ldr      r3, [r3, #0x1c]          ; 0209413C 1c3093e5
	add      r3, r3, #0x700           ; 02094140 073c83e2
	strh     r5, [r3, #0xc4]          ; 02094144 b45cc3e1
	ldr      r3, [r4, #4]             ; 02094148 043094e5
	ldr      r3, [r3, #0x1c]          ; 0209414C 1c3093e5
	add      r3, r3, #0x700           ; 02094150 073c83e2
	strh     r2, [r3, #0xca]          ; 02094154 ba2cc3e1
	ldr      r3, [r4, #4]             ; 02094158 043094e5
	ldr      r3, [r3, #0x1c]          ; 0209415C 1c3093e5
	add      r3, r3, #0x700           ; 02094160 073c83e2
	strh     r2, [r3, #0xcc]          ; 02094164 bc2cc3e1
	ldr      r2, [r4, #4]             ; 02094168 042094e5
	ldr      r2, [r2, #0x1c]          ; 0209416C 1c2092e5
	bl       Memset_020CA784          ; 02094170 83d900eb
	ldr      r0, [r4, #4]             ; 02094174 040094e5
	mov      r1, r5                   ; 02094178 0510a0e1
	ldr      r0, [r0, #0x1c]          ; 0209417C 1c0090e5
	mov      r2, #0xc0                ; 02094180 c020a0e3
	add      r0, r0, #0x6d0           ; 02094184 6d0e80e2
	bl       MiCpuFill8               ; 02094188 7ecffdeb
	mov      r0, r5                   ; 0209418C 0500a0e1
	bl       ResourceRefAcquire       ; 02094190 e5d2ffeb
	mov      r0, #3                   ; 02094194 0300a0e3
	bl       ResourceRefAcquire       ; 02094198 e3d2ffeb
	mov      r6, #1                   ; 0209419C 0160a0e3
	mov      r0, r6                   ; 020941A0 0600a0e1
	bl       ResourceRefAcquire       ; 020941A4 e0d2ffeb
	strh     r6, [r4]                 ; 020941A8 b060c4e1
	mov      r0, r5                   ; 020941AC 0500a0e1
.loc_020941B0:
	ldr      r2, [r4, #4]             ; 020941B0 042094e5
	add      r1, r5, #1               ; 020941B4 011085e2
	ldr      r3, [r2, #0x1c]          ; 020941B8 1c3092e5
	lsl      r2, r1, #0x10            ; 020941BC 0128a0e1
	add      r1, r3, r5, lsl #1       ; 020941C0 851083e0
	add      r1, r1, #0x700           ; 020941C4 071c81e2
	asr      r5, r2, #0x10            ; 020941C8 4258a0e1
	strh     r0, [r1, #0x90]          ; 020941CC b009c1e1
	cmp      r5, #0x12                ; 020941D0 120055e3
	blt      .loc_020941B0            ; 020941D4 f5ffffba
	ldr      r2, [pc, #0x84]          ; 020941D8 84209fe5
	mvn      r4, #0                   ; 020941DC 0040e0e3
.loc_020941E0:
	ldr      r3, [r2, #4]             ; 020941E0 043092e5
	add      r1, r0, #1               ; 020941E4 011080e2
	ldr      r3, [r3, #0x1c]          ; 020941E8 1c3093e5
	lsl      r1, r1, #0x10            ; 020941EC 0118a0e1
	add      r3, r3, r0, lsl #5       ; 020941F0 803283e0
	strb     r4, [r3, #0x6ec]         ; 020941F4 ec46c3e5
	ldr      r3, [r2, #4]             ; 020941F8 043092e5
	ldr      r3, [r3, #0x1c]          ; 020941FC 1c3093e5
	add      r3, r3, r0, lsl #5       ; 02094200 803283e0
	strb     r4, [r3, #0x6ed]         ; 02094204 ed46c3e5
	ldr      r3, [r2, #4]             ; 02094208 043092e5
	ldr      r3, [r3, #0x1c]          ; 0209420C 1c3093e5
	add      r3, r3, r0, lsl #5       ; 02094210 803283e0
	asr      r0, r1, #0x10            ; 02094214 4108a0e1
	strb     r4, [r3, #0x6ee]         ; 02094218 ee46c3e5
	cmp      r0, #6                   ; 0209421C 060050e3
	blt      .loc_020941E0            ; 02094220 eeffffba
	ldr      r1, [pc, #0x38]          ; 02094224 38109fe5
	mov      r2, #0                   ; 02094228 0020a0e3
	ldr      r0, [r1, #4]             ; 0209422C 040091e5
	ldr      r0, [r0, #0x1c]          ; 02094230 1c0090e5
	add      r0, r0, #0x700           ; 02094234 070c80e2
	strh     r2, [r0, #0xb4]          ; 02094238 b42bc0e1
	ldr      r0, [r1, #4]             ; 0209423C 040091e5
	ldr      r0, [r0, #0x1c]          ; 02094240 1c0090e5
	add      r0, r0, #0x700           ; 02094244 070c80e2
	strh     r2, [r0, #0xc6]          ; 02094248 b62cc0e1
	ldr      r0, [r1, #4]             ; 0209424C 040091e5
	ldr      r0, [r0, #0x1c]          ; 02094250 1c0090e5
	add      r0, r0, #0x700           ; 02094254 070c80e2
	strh     r2, [r0, #0xce]          ; 02094258 be2cc0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0209425C f880bde8
	.word    0x02173614          ; 02094260
	.word    0x0223275C          ; 02094264


Sub_02094268::
; General logic (not yet identified)
; arm at 0x02094268, 0x140 bytes
; calls: Sub_020CA888, GfxDrawClipped, BgSetScroll, Sub_02093FBC, ResourceRefRelease, Display_02083B54, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 02094268 f0402de9
	sub      sp, sp, #0xc             ; 0209426C 0cd04de2
	ldr      r5, [pc, #0x128]         ; 02094270 28519fe5
	ldrsh    r0, [r5]                 ; 02094274 f000d5e1
	cmp      r0, #0                   ; 02094278 000050e3
	addeq    sp, sp, #0xc             ; 0209427C 0cd08d02
	popeq    {r4, r5, r6, r7, pc}     ; 02094280 f080bd08
	ldr      r0, [r5, #4]             ; 02094284 040095e5
	mov      r4, #0                   ; 02094288 0040a0e3
	ldr      r2, [r0, #0x1c]          ; 0209428C 1c2090e5
	mov      r0, r4                   ; 02094290 0400a0e1
	mov      r1, #0x25                ; 02094294 2510a0e3
	bl       Sub_020CA888             ; 02094298 7ad900eb
	ldr      r0, [r5, #4]             ; 0209429C 040095e5
	mov      r7, #0x20                ; 020942A0 2070a0e3
	ldr      r1, [r0, #0x1c]          ; 020942A4 1c1090e5
	mov      r6, #0x15                ; 020942A8 1560a0e3
	str      r7, [sp]                 ; 020942AC 00708de5
	str      r6, [sp, #4]             ; 020942B0 04608de5
	str      r4, [sp, #8]             ; 020942B4 08408de5
	ldrsh    r3, [r1, #0xbe]          ; 020942B8 fe3bd1e1
	ldr      r0, [r1, #0xa8]          ; 020942BC a80091e5
	ldr      r1, [r1, #0xac]          ; 020942C0 ac1091e5
	mov      r2, r4                   ; 020942C4 0420a0e1
	bl       GfxDrawClipped           ; 020942C8 89a4ffeb
	ldr      r0, [r5, #4]             ; 020942CC 040095e5
	mov      r2, r7                   ; 020942D0 0720a0e1
	ldr      r1, [r0, #0x1c]          ; 020942D4 1c1090e5
	str      r7, [sp]                 ; 020942D8 00708de5
	str      r6, [sp, #4]             ; 020942DC 04608de5
	str      r4, [sp, #8]             ; 020942E0 08408de5
	ldrsh    r3, [r1, #0xbe]          ; 020942E4 fe3bd1e1
	ldr      r0, [r1, #0xa8]          ; 020942E8 a80091e5
	ldr      r1, [r1, #0xac]          ; 020942EC ac1091e5
	bl       GfxDrawClipped           ; 020942F0 7fa4ffeb
	ldr      r0, [r5, #4]             ; 020942F4 040095e5
	mov      r2, r4                   ; 020942F8 0420a0e1
	ldr      r1, [r0, #0x1c]          ; 020942FC 1c1090e5
	mov      r3, r4                   ; 02094300 0430a0e1
	ldr      r0, [r1, #0xa8]          ; 02094304 a80091e5
	ldr      r1, [r1, #0xac]          ; 02094308 ac1091e5
	bl       BgSetScroll              ; 0209430C 0faeffeb
	ldr      r0, [r5, #4]             ; 02094310 040095e5
	ldr      r0, [r0, #0x1c]          ; 02094314 1c0090e5
	ldr      r0, [r0, #0xa0]          ; 02094318 a00090e5
	cmp      r0, #0                   ; 0209431C 000050e3
	beq      .loc_02094328            ; 02094320 0000000a
	blx      r0                       ; 02094324 30ff2fe1
.loc_02094328:
	bl       Sub_02093FBC             ; 02094328 23ffffeb
	mov      r0, #1                   ; 0209432C 0100a0e3
	bl       ResourceRefRelease       ; 02094330 9bd2ffeb
	mov      r0, #3                   ; 02094334 0300a0e3
	bl       ResourceRefRelease       ; 02094338 99d2ffeb
	mov      r0, #0                   ; 0209433C 0000a0e3
	bl       ResourceRefRelease       ; 02094340 97d2ffeb
	ldr      r0, [pc, #0x54]          ; 02094344 54009fe5
	ldr      r0, [r0, #4]             ; 02094348 040090e5
	ldr      r0, [r0, #0x1c]          ; 0209434C 1c0090e5
	ldrh     r0, [r0, #0xb0]          ; 02094350 b00bd0e1
	cmp      r0, #0                   ; 02094354 000050e3
	bne      .loc_02094360            ; 02094358 0000001a
	bl       Display_02083B54         ; 0209435C fcbdffeb
.loc_02094360:
	ldr      r0, [pc, #0x38]          ; 02094360 38009fe5
	ldr      r0, [r0, #4]             ; 02094364 040090e5
	ldr      r4, [r0, #0x1c]          ; 02094368 1c4090e5
	cmp      r4, #0                   ; 0209436C 000054e3
	beq      .loc_02094378            ; 02094370 0000000a
	bl       AllocCountDec            ; 02094374 6d97ffeb
.loc_02094378:
	ldr      r0, [pc, #0x24]          ; 02094378 24009fe5
	mov      r1, r4                   ; 0209437C 0410a0e1
	ldr      r0, [r0]                 ; 02094380 000090e5
	bl       HeapFree                 ; 02094384 dc50feeb
	ldr      r0, [pc, #0x10]          ; 02094388 10009fe5
	mov      r1, #0                   ; 0209438C 0010a0e3
	str      r1, [r0, #4]             ; 02094390 041080e5
	strh     r1, [r0]                 ; 02094394 b010c0e1
	add      sp, sp, #0xc             ; 02094398 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0209439C f080bde8
	.word    0x0223275C          ; 020943A0
	.word    0x02173614          ; 020943A4


Sub_020943A8::
; Contains a loop
; arm at 0x020943A8, 0x1478 bytes
; calls: ImageLoad, Sub_02087A48, Sub_020881FC, Sub_020CA7AC, Sub_020CA7D4, UiObjSetFlag2, Sub_020CA930, Sub_02093A80
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020943A8 f04f2de9
	sub      sp, sp, #0x54            ; 020943AC 54d04de2
	ldr      r6, [pc, #0xa2c]         ; 020943B0 2c6a9fe5
	mov      sl, r0                   ; 020943B4 00a0a0e1
	ldr      r1, [r6, #4]             ; 020943B8 041096e5
	mov      r7, #0                   ; 020943BC 0070a0e3
	ldr      r0, [r1, #0x1c]          ; 020943C0 1c0091e5
	mov      r5, #0x11                ; 020943C4 1150a0e3
	ldrsh    r0, [r0, #0xba]          ; 020943C8 fa0bd0e1
	mov      r4, #0x67                ; 020943CC 6740a0e3
	str      r0, [sp, #0xc]           ; 020943D0 0c008de5
	cmp      r0, #6                   ; 020943D4 060050e3
	movgt    r0, #6                   ; 020943D8 0600a0c3
	strgt    r0, [sp, #0xc]           ; 020943DC 0c008dc5
	mov      r0, #0x20                ; 020943E0 2000a0e3
	strh     r0, [sp, #0x2c]          ; 020943E4 bc02cde1
	strh     r7, [sp, #0x28]          ; 020943E8 b872cde1
	strh     r7, [sp, #0x2a]          ; 020943EC ba72cde1
	strh     r5, [sp, #0x2e]          ; 020943F0 be52cde1
	strh     r7, [sp, #0x24]          ; 020943F4 b472cde1
	ldr      r1, [r1, #0x1c]          ; 020943F8 1c1091e5
	mov      r0, r4                   ; 020943FC 0400a0e1
	ldrsh    r1, [r1, #0xbe]          ; 02094400 fe1bd1e1
	strh     r1, [sp, #0x26]          ; 02094404 b612cde1
	bl       ImageLoad                ; 02094408 46cfffeb
	ldr      r0, [r6, #4]             ; 0209440C 040096e5
	add      r1, sp, #0x28            ; 02094410 28108de2
	ldr      r8, [r0, #0x1c]          ; 02094414 1c8090e5
	add      r0, sp, #0x24            ; 02094418 24008de2
	ldrsh    r3, [r8, #0xb2]          ; 0209441C f23bd8e1
	mov      r2, r4                   ; 02094420 0420a0e1
	and      r3, r3, #0xff            ; 02094424 ff3003e2
	str      r3, [sp]                 ; 02094428 00308de5
	str      r1, [sp, #4]             ; 0209442C 04108de5
	str      r0, [sp, #8]             ; 02094430 08008de5
	ldrh     r3, [r8, #0xcc]          ; 02094434 bc3cd8e1
	ldr      r0, [r8, #0xa8]          ; 02094438 a80098e5
	ldr      r1, [r8, #0xac]          ; 0209443C ac1098e5
	bl       Sub_02087A48             ; 02094440 80cdffeb
	ldr      r0, [r6, #4]             ; 02094444 040096e5
	ldr      r1, [r0, #0x1c]          ; 02094448 1c1090e5
	ldr      r1, [r1, #0xc8]          ; 0209444C c81091e5
	tst      r1, #0x2000              ; 02094450 020a11e3
	beq      .loc_020944F0            ; 02094454 2500000a
	mov      r3, #7                   ; 02094458 0730a0e3
	mov      r2, #4                   ; 0209445C 0420a0e3
	mov      r1, #0xb                 ; 02094460 0b10a0e3
	strh     r7, [sp, #0x28]          ; 02094464 b872cde1
	strh     r5, [sp, #0x2a]          ; 02094468 ba52cde1
	strh     r3, [sp, #0x2c]          ; 0209446C bc32cde1
	strh     r2, [sp, #0x2e]          ; 02094470 be22cde1
	strh     r1, [sp, #0x24]          ; 02094474 b412cde1
	ldr      r1, [r0, #0x1c]          ; 02094478 1c1090e5
	ldrsh    r1, [r1, #0xbe]          ; 0209447C fe1bd1e1
	add      r1, r1, #0x11            ; 02094480 111081e2
	strh     r1, [sp, #0x26]          ; 02094484 b612cde1
	ldr      r1, [r0, #0x1c]          ; 02094488 1c1090e5
	ldr      r1, [r1, #0xc8]          ; 0209448C c81091e5
	tst      r1, #0x20000             ; 02094490 020811e3
	beq      .loc_020944BC            ; 02094494 0800000a
	mov      r1, #0x12                ; 02094498 1210a0e3
	strh     r1, [sp, #0x2a]          ; 0209449C ba12cde1
	ldr      r1, [r0, #0x1c]          ; 020944A0 1c1090e5
	ldr      r1, [r1, #0xc8]          ; 020944A4 c81091e5
	tst      r1, #0x40000             ; 020944A8 010711e3
	movne    r1, #0x16                ; 020944AC 1610a013
	strhne   r1, [sp, #0x2a]          ; 020944B0 ba12cd11
	mov      r1, #3                   ; 020944B4 0310a0e3
	strh     r1, [sp, #0x2e]          ; 020944B8 be12cde1
.loc_020944BC:
	ldr      r4, [r0, #0x1c]          ; 020944BC 1c4090e5
	add      r1, sp, #0x28            ; 020944C0 28108de2
	ldrsh    r3, [r4, #0xb2]          ; 020944C4 f23bd4e1
	add      r0, sp, #0x24            ; 020944C8 24008de2
	mov      r2, #0x67                ; 020944CC 6720a0e3
	and      r3, r3, #0xff            ; 020944D0 ff3003e2
	str      r3, [sp]                 ; 020944D4 00308de5
	str      r1, [sp, #4]             ; 020944D8 04108de5
	str      r0, [sp, #8]             ; 020944DC 08008de5
	ldrh     r3, [r4, #0xcc]          ; 020944E0 bc3cd4e1
	ldr      r0, [r4, #0xa8]          ; 020944E4 a80094e5
	ldr      r1, [r4, #0xac]          ; 020944E8 ac1094e5
	bl       Sub_02087A48             ; 020944EC 55cdffeb
.loc_020944F0:
	ldr      sb, [pc, #0x8ec]         ; 020944F0 ec989fe5
	add      r6, sp, #0x30            ; 020944F4 30608de2
	ldr      r0, [sb, #4]             ; 020944F8 040099e5
	ldr      r1, [r0, #0x1c]          ; 020944FC 1c1090e5
	ldr      r1, [r1, #0xc8]          ; 02094500 c81091e5
	tst      r1, #0x4000              ; 02094504 010911e3
	beq      .loc_020945AC            ; 02094508 2700000a
	mov      r5, #8                   ; 0209450C 0850a0e3
	mov      r4, #0x11                ; 02094510 1140a0e3
	mov      r3, #9                   ; 02094514 0930a0e3
	mov      r2, #4                   ; 02094518 0420a0e3
	mov      r1, #0xb                 ; 0209451C 0b10a0e3
	strh     r5, [sp, #0x28]          ; 02094520 b852cde1
	strh     r4, [sp, #0x2a]          ; 02094524 ba42cde1
	strh     r3, [sp, #0x2c]          ; 02094528 bc32cde1
	strh     r2, [sp, #0x2e]          ; 0209452C be22cde1
	strh     r1, [sp, #0x24]          ; 02094530 b412cde1
	ldr      r1, [r0, #0x1c]          ; 02094534 1c1090e5
	ldrsh    r1, [r1, #0xbe]          ; 02094538 fe1bd1e1
	add      r1, r1, #0x11            ; 0209453C 111081e2
	strh     r1, [sp, #0x26]          ; 02094540 b612cde1
	ldr      r1, [r0, #0x1c]          ; 02094544 1c1090e5
	ldr      r1, [r1, #0xc8]          ; 02094548 c81091e5
	tst      r1, #0x20000             ; 0209454C 020811e3
	beq      .loc_02094578            ; 02094550 0800000a
	mov      r1, #0x12                ; 02094554 1210a0e3
	strh     r1, [sp, #0x2a]          ; 02094558 ba12cde1
	ldr      r1, [r0, #0x1c]          ; 0209455C 1c1090e5
	ldr      r1, [r1, #0xc8]          ; 02094560 c81091e5
	tst      r1, #0x40000             ; 02094564 010711e3
	movne    r1, #0x16                ; 02094568 1610a013
	strhne   r1, [sp, #0x2a]          ; 0209456C ba12cd11
	mov      r1, #3                   ; 02094570 0310a0e3
	strh     r1, [sp, #0x2e]          ; 02094574 be12cde1
.loc_02094578:
	ldr      r4, [r0, #0x1c]          ; 02094578 1c4090e5
	add      r1, sp, #0x28            ; 0209457C 28108de2
	ldrsh    r3, [r4, #0xb2]          ; 02094580 f23bd4e1
	add      r0, sp, #0x24            ; 02094584 24008de2
	mov      r2, #0x67                ; 02094588 6720a0e3
	and      r3, r3, #0xff            ; 0209458C ff3003e2
	str      r3, [sp]                 ; 02094590 00308de5
	str      r1, [sp, #4]             ; 02094594 04108de5
	str      r0, [sp, #8]             ; 02094598 08008de5
	ldrh     r3, [r4, #0xcc]          ; 0209459C bc3cd4e1
	ldr      r0, [r4, #0xa8]          ; 020945A0 a80094e5
	ldr      r1, [r4, #0xac]          ; 020945A4 ac1094e5
	bl       Sub_02087A48             ; 020945A8 26cdffeb
.loc_020945AC:
	mov      r0, #0x67                ; 020945AC 6700a0e3
	bl       Sub_020881FC             ; 020945B0 11cfffeb
	ldr      r1, [sb, #4]             ; 020945B4 041099e5
	mov      r8, #0                   ; 020945B8 0080a0e3
	ldr      r0, [r1, #0x1c]          ; 020945BC 1c0091e5
	mov      r3, r7                   ; 020945C0 0730a0e1
	ldr      r0, [r0, #0xa8]          ; 020945C4 a80090e5
	cmp      r0, #1                   ; 020945C8 010050e3
	mov      r0, #0x61                ; 020945CC 6100a0e3
	str      r0, [sp, #0x30]          ; 020945D0 30008de5
	ldr      r2, [r1, #0x1c]          ; 020945D4 1c2091e5
	mov      r0, #0xe9                ; 020945D8 e900a0e3
	str      r0, [sp]                 ; 020945DC 00008de5
	ldrsh    r0, [r2, #0xbe]          ; 020945E0 fe0bd2e1
	moveq    r8, #1                   ; 020945E4 0180a003
	lsl      r0, r0, #3               ; 020945E8 8001a0e1
	str      r0, [sp, #4]             ; 020945EC 04008de5
	ldrsh    r1, [r2, #0xb6]          ; 020945F0 f61bd2e1
	ldrsh    r2, [r2, #0xb8]          ; 020945F4 f82bd2e1
	mov      r0, r6                   ; 020945F8 0600a0e1
	and      r1, r1, #0xff            ; 020945FC ff1001e2
	and      r2, r2, #0xff            ; 02094600 ff2002e2
	bl       Sub_020CA7AC             ; 02094604 68d800eb
	ldr      r0, [sb, #4]             ; 02094608 040099e5
	mov      r5, #0xb40               ; 0209460C 2d5da0e3
	ldr      r0, [r0, #0x1c]          ; 02094610 1c0090e5
	mov      r1, r5                   ; 02094614 0510a0e1
	str      r7, [sp]                 ; 02094618 00708de5
	str      r6, [sp, #4]             ; 0209461C 04608de5
	ldrsh    r3, [r0, #0xb4]          ; 02094620 f43bd0e1
	mov      r2, r8                   ; 02094624 0820a0e1
	and      r3, r3, #0xff            ; 02094628 ff3003e2
	bl       Sub_020CA7D4             ; 0209462C 68d800eb
	ldr      r0, [sb, #4]             ; 02094630 040099e5
	mov      r1, r7                   ; 02094634 0710a0e1
	ldr      r0, [r0, #0x1c]          ; 02094638 1c0090e5
	bl       UiObjSetFlag2            ; 0209463C c8d800eb
	ldr      r0, [sb, #4]             ; 02094640 040099e5
	mov      r4, #0x48                ; 02094644 4840a0e3
	ldr      r1, [r0, #0x1c]          ; 02094648 1c1090e5
	mov      r0, r6                   ; 0209464C 0600a0e1
	str      r4, [sp]                 ; 02094650 00408de5
	ldrsh    r2, [r1, #0xbe]          ; 02094654 fe2bd1e1
	mov      r3, r7                   ; 02094658 0730a0e1
	lsl      r2, r2, #3               ; 0209465C 8221a0e1
	add      r2, r2, #0x18            ; 02094660 182082e2
	str      r2, [sp, #4]             ; 02094664 04208de5
	ldrsh    r2, [r1, #0xb8]          ; 02094668 f82bd1e1
	ldrsh    fp, [r1, #0xb6]          ; 0209466C f6bbd1e1
	and      r2, r2, #0xff            ; 02094670 ff2002e2
	and      r1, fp, #0xff            ; 02094674 ff100be2
	bl       Sub_020CA7AC             ; 02094678 4bd800eb
	ldr      r0, [sb, #4]             ; 0209467C 040099e5
	add      r1, r5, #3               ; 02094680 031085e2
	ldr      r3, [r0, #0x1c]          ; 02094684 1c3090e5
	mov      r2, r8                   ; 02094688 0820a0e1
	str      r7, [sp]                 ; 0209468C 00708de5
	str      r6, [sp, #4]             ; 02094690 04608de5
	add      r0, r3, #4               ; 02094694 040083e2
	ldrsh    r3, [r3, #0xb4]          ; 02094698 f43bd3e1
	and      r3, r3, #0xff            ; 0209469C ff3003e2
	bl       Sub_020CA7D4             ; 020946A0 4bd800eb
	ldr      r0, [sb, #4]             ; 020946A4 040099e5
	mov      r1, r7                   ; 020946A8 0710a0e1
	ldr      r0, [r0, #0x1c]          ; 020946AC 1c0090e5
	add      r0, r0, #4               ; 020946B0 040080e2
	bl       UiObjSetFlag2            ; 020946B4 aad800eb
	ldr      r1, [sb, #4]             ; 020946B8 041099e5
	mov      r0, r6                   ; 020946BC 0600a0e1
	ldr      r1, [r1, #0x1c]          ; 020946C0 1c1091e5
	mov      r3, #1                   ; 020946C4 0130a0e3
	str      r4, [sp]                 ; 020946C8 00408de5
	ldrsh    r2, [r1, #0xbe]          ; 020946CC fe2bd1e1
	lsl      r2, r2, #3               ; 020946D0 8221a0e1
	add      r2, r2, #0x7c            ; 020946D4 7c2082e2
	str      r2, [sp, #4]             ; 020946D8 04208de5
	ldrsh    r2, [r1, #0xb8]          ; 020946DC f82bd1e1
	ldrsh    r4, [r1, #0xb6]          ; 020946E0 f64bd1e1
	and      r2, r2, #0xff            ; 020946E4 ff2002e2
	and      r1, r4, #0xff            ; 020946E8 ff1004e2
	bl       Sub_020CA7AC             ; 020946EC 2ed800eb
	ldr      r0, [sb, #4]             ; 020946F0 040099e5
	mov      r2, r8                   ; 020946F4 0820a0e1
	ldr      r0, [r0, #0x1c]          ; 020946F8 1c0090e5
	add      r1, r5, #3               ; 020946FC 031085e2
	str      r7, [sp]                 ; 02094700 00708de5
	str      r6, [sp, #4]             ; 02094704 04608de5
	ldrsh    r3, [r0, #0xb4]          ; 02094708 f43bd0e1
	add      r0, r0, #8               ; 0209470C 080080e2
	and      r3, r3, #0xff            ; 02094710 ff3003e2
	bl       Sub_020CA7D4             ; 02094714 2ed800eb
	ldr      r0, [sb, #4]             ; 02094718 040099e5
	mov      r1, r7                   ; 0209471C 0710a0e1
	ldr      r0, [r0, #0x1c]          ; 02094720 1c0090e5
	add      r0, r0, #8               ; 02094724 080080e2
	bl       UiObjSetFlag2            ; 02094728 8dd800eb
	ldr      r0, [sb, #4]             ; 0209472C 040099e5
	ldr      r0, [r0, #0x1c]          ; 02094730 1c0090e5
	ldr      r0, [r0, #0x98]          ; 02094734 980090e5
	cmp      r0, #0                   ; 02094738 000050e3
	beq      .loc_02094744            ; 0209473C 0000000a
	blx      r0                       ; 02094740 30ff2fe1
.loc_02094744:
	ldr      r0, [sp, #0xc]           ; 02094744 0c009de5
	mov      fp, #0                   ; 02094748 00b0a0e3
	cmp      r0, #0                   ; 0209474C 000050e3
	add      r7, sp, #0x30            ; 02094750 30708de2
	ldr      r4, [pc, #0x688]         ; 02094754 88469fe5
	mov      sb, fp                   ; 02094758 0b90a0e1
	ble      .loc_02095068            ; 0209475C 410200da
	mvn      r0, #0                   ; 02094760 0000e0e3
	str      r0, [sp, #0x20]          ; 02094764 20008de5
.loc_02094768:
	ldr      r0, [r4, #4]             ; 02094768 040094e5
	ldr      r1, [r0, #0x1c]          ; 0209476C 1c1090e5
	ldrsh    r0, [r1, #0xc4]          ; 02094770 f40cd1e1
	cmp      r0, #0                   ; 02094774 000050e3
	bne      .loc_02094938            ; 02094778 6e00001a
	mov      r0, #0x10                ; 0209477C 1000a0e3
	str      r0, [sp]                 ; 02094780 00008de5
	ldrsh    r2, [r1, #0xbe]          ; 02094784 fe2bd1e1
	mov      r0, r7                   ; 02094788 0700a0e1
	mov      r3, #0                   ; 0209478C 0030a0e3
	lsl      r2, r2, #3               ; 02094790 8221a0e1
	add      r2, r2, #0x20            ; 02094794 202082e2
	add      r2, r2, sb, lsl #4       ; 02094798 092282e0
	str      r2, [sp, #4]             ; 0209479C 04208de5
	ldrsh    r2, [r1, #0xb8]          ; 020947A0 f82bd1e1
	ldrsh    r5, [r1, #0xb6]          ; 020947A4 f65bd1e1
	and      r2, r2, #0xff            ; 020947A8 ff2002e2
	and      r1, r5, #0xff            ; 020947AC ff1005e2
	bl       Sub_020CA7AC             ; 020947B0 fdd700eb
	ldr      r0, [r4, #4]             ; 020947B4 040094e5
	add      r6, sb, #3               ; 020947B8 036089e2
	ldr      r2, [r0, #0x1c]          ; 020947BC 1c2090e5
	mov      r0, #0                   ; 020947C0 0000a0e3
	stm      sp, {r0, r7}             ; 020947C4 81008de8
	ldrsh    r3, [r2, #0xb4]          ; 020947C8 f43bd2e1
	add      r0, r2, r6, lsl #2       ; 020947CC 060182e0
	ldr      r1, [pc, #0x610]         ; 020947D0 10169fe5
	add      r3, r3, #1               ; 020947D4 013083e2
	mov      r2, r8                   ; 020947D8 0820a0e1
	and      r3, r3, #0xff            ; 020947DC ff3003e2
	bl       Sub_020CA7D4             ; 020947E0 fbd700eb
	ldr      r0, [r4, #4]             ; 020947E4 040094e5
	add      r5, sb, #9               ; 020947E8 095089e2
	ldr      r2, [r0, #0x1c]          ; 020947EC 1c2090e5
	ldr      r0, [pc, #0x5f0]         ; 020947F0 f0059fe5
	add      r1, r0, #1               ; 020947F4 011080e2
	mov      r0, #0                   ; 020947F8 0000a0e3
	stm      sp, {r0, r7}             ; 020947FC 81008de8
	ldrsh    r3, [r2, #0xb4]          ; 02094800 f43bd2e1
	add      r0, r2, r5, lsl #2       ; 02094804 050182e0
	mov      r2, r8                   ; 02094808 0820a0e1
	add      r3, r3, #2               ; 0209480C 023083e2
	and      r3, r3, #0xff            ; 02094810 ff3003e2
	bl       Sub_020CA7D4             ; 02094814 eed700eb
	cmp      sl, #0                   ; 02094818 00005ae3
	ldr      r0, [r4, #4]             ; 0209481C 040094e5
	bne      .loc_0209484C            ; 02094820 0900001a
	ldr      r0, [r0, #0x1c]          ; 02094824 1c0090e5
	mov      r1, #0                   ; 02094828 0010a0e3
	add      r0, r0, r6, lsl #2       ; 0209482C 060180e0
	bl       UiObjSetFlag2            ; 02094830 4bd800eb
	ldr      r0, [r4, #4]             ; 02094834 040094e5
	mov      r1, #0                   ; 02094838 0010a0e3
	ldr      r0, [r0, #0x1c]          ; 0209483C 1c0090e5
	add      r0, r0, r5, lsl #2       ; 02094840 050180e0
	bl       UiObjSetFlag2            ; 02094844 46d800eb
	b        .loc_020948F8            ; 02094848 2a0000ea
.loc_0209484C:
	ldr      r0, [r0, #0x1c]          ; 0209484C 1c0090e5
	add      r1, r0, sb, lsl #5       ; 02094850 891280e0
	add      r1, r1, #0x600           ; 02094854 061c81e2
	ldrsb    r1, [r1, #0xec]          ; 02094858 dc1ed1e1
	cmp      r1, #0xc                 ; 0209485C 0c0051e3
	bge      .loc_020948AC            ; 02094860 110000aa
	mov      r1, r6                   ; 02094864 0610a0e1
	str      r1, [sp, #0x10]          ; 02094868 10108de5
	add      r0, r0, r1, lsl #2       ; 0209486C 010180e0
	mov      r1, #1                   ; 02094870 0110a0e3
	bl       UiObjSetFlag2            ; 02094874 3ad800eb
	ldr      r0, [r4, #4]             ; 02094878 040094e5
	mov      r1, #0                   ; 0209487C 0010a0e3
	ldr      r0, [r0, #0x1c]          ; 02094880 1c0090e5
	add      r0, r0, r5, lsl #2       ; 02094884 050180e0
	bl       UiObjSetFlag2            ; 02094888 35d800eb
	ldr      r0, [r4, #4]             ; 0209488C 040094e5
	ldr      r1, [r0, #0x1c]          ; 02094890 1c1090e5
	ldr      r0, [sp, #0x10]          ; 02094894 10009de5
	add      r0, r1, r0, lsl #2       ; 02094898 000181e0
	add      r1, r1, sb, lsl #5       ; 0209489C 891281e0
	add      r1, r1, #0x600           ; 020948A0 061c81e2
	ldrsb    r1, [r1, #0xec]          ; 020948A4 dc1ed1e1
	b        .loc_020948F4            ; 020948A8 110000ea
.loc_020948AC:
	mov      r1, r5                   ; 020948AC 0510a0e1
	str      r1, [sp, #0x14]          ; 020948B0 14108de5
	add      r0, r0, r1, lsl #2       ; 020948B4 010180e0
	mov      r1, #1                   ; 020948B8 0110a0e3
	bl       UiObjSetFlag2            ; 020948BC 28d800eb
	ldr      r0, [r4, #4]             ; 020948C0 040094e5
	mov      r1, #0                   ; 020948C4 0010a0e3
	ldr      r0, [r0, #0x1c]          ; 020948C8 1c0090e5
	add      r0, r0, r6, lsl #2       ; 020948CC 060180e0
	bl       UiObjSetFlag2            ; 020948D0 23d800eb
	ldr      r0, [r4, #4]             ; 020948D4 040094e5
	ldr      r1, [r0, #0x1c]          ; 020948D8 1c1090e5
	ldr      r0, [sp, #0x14]          ; 020948DC 14009de5
	add      r0, r1, r0, lsl #2       ; 020948E0 000181e0
	add      r1, r1, sb, lsl #5       ; 020948E4 891281e0
	add      r1, r1, #0x600           ; 020948E8 061c81e2
	ldrsb    r1, [r1, #0xec]          ; 020948EC dc1ed1e1
	sub      r1, r1, #0xc             ; 020948F0 0c1041e2
.loc_020948F4:
	bl       Sub_020CA930             ; 020948F4 0dd800eb
.loc_020948F8:
	ldr      r0, [r4, #4]             ; 020948F8 040094e5
	ldr      r2, [r0, #0x1c]          ; 020948FC 1c2090e5
	add      r0, r2, sb, lsl #5       ; 02094900 890282e0
	add      r0, r0, #0x600           ; 02094904 060c80e2
	ldrsb    r1, [r0, #0xec]          ; 02094908 dc1ed0e1
	ldr      r0, [sp, #0x20]          ; 0209490C 20009de5
	cmp      r1, r0                   ; 02094910 000051e1
	ble      .loc_02094FD4            ; 02094914 ae0100da
	cmp      r1, #0xc                 ; 02094918 0c0051e3
	bge      .loc_0209492C            ; 0209491C 020000aa
	add      r0, r2, r6, lsl #2       ; 02094920 060182e0
.loc_02094924:
	bl       Sub_020CA930             ; 02094924 01d800eb
	b        .loc_02094FD4            ; 02094928 a90100ea
.loc_0209492C:
	add      r0, r2, r5, lsl #2       ; 0209492C 050182e0
	sub      r1, r1, #0xc             ; 02094930 0c1041e2
	b        .loc_02094924            ; 02094934 faffffea
.loc_02094938:
	cmp      r0, #1                   ; 02094938 010050e3
	bne      .loc_020949C8            ; 0209493C 2100001a
	mov      r0, #0x10                ; 02094940 1000a0e3
	str      r0, [sp]                 ; 02094944 00008de5
	ldrsh    r2, [r1, #0xbe]          ; 02094948 fe2bd1e1
	mov      r0, r7                   ; 0209494C 0700a0e1
	mov      r3, #0                   ; 02094950 0030a0e3
	lsl      r2, r2, #3               ; 02094954 8221a0e1
	add      r2, r2, #0x30            ; 02094958 302082e2
	add      r2, r2, sb, lsl #4       ; 0209495C 092282e0
	str      r2, [sp, #4]             ; 02094960 04208de5
	ldrsh    r2, [r1, #0xb8]          ; 02094964 f82bd1e1
	ldrsh    r5, [r1, #0xb6]          ; 02094968 f65bd1e1
	and      r2, r2, #0xff            ; 0209496C ff2002e2
	and      r1, r5, #0xff            ; 02094970 ff1005e2
	bl       Sub_020CA7AC             ; 02094974 8cd700eb
	ldr      r0, [r4, #4]             ; 02094978 040094e5
	add      r5, sb, #3               ; 0209497C 035089e2
	ldr      r2, [r0, #0x1c]          ; 02094980 1c2090e5
	mov      r0, #0                   ; 02094984 0000a0e3
	stm      sp, {r0, r7}             ; 02094988 81008de8
	ldrsh    r3, [r2, #0xb4]          ; 0209498C f43bd2e1
	add      r0, r2, r5, lsl #2       ; 02094990 050182e0
	mov      r1, #0x37                ; 02094994 3710a0e3
	add      r3, r3, #1               ; 02094998 013083e2
	mov      r2, r8                   ; 0209499C 0820a0e1
	and      r3, r3, #0xff            ; 020949A0 ff3003e2
	bl       Sub_020CA7D4             ; 020949A4 8ad700eb
	cmp      sl, #0                   ; 020949A8 00005ae3
	bne      .loc_02094FD4            ; 020949AC 8801001a
.loc_020949B0:
	ldr      r0, [r4, #4]             ; 020949B0 040094e5
	mov      r1, #0                   ; 020949B4 0010a0e3
	ldr      r0, [r0, #0x1c]          ; 020949B8 1c0090e5
	add      r0, r0, r5, lsl #2       ; 020949BC 050180e0
.loc_020949C0:
	bl       UiObjSetFlag2            ; 020949C0 e7d700eb
	b        .loc_02094FD4            ; 020949C4 820100ea
.loc_020949C8:
	cmp      r0, #2                   ; 020949C8 020050e3
	bne      .loc_02094B2C            ; 020949CC 5600001a
	mov      r0, #0x70                ; 020949D0 7000a0e3
	str      r0, [sp]                 ; 020949D4 00008de5
	ldrsh    r2, [r1, #0xbe]          ; 020949D8 fe2bd1e1
	mov      r0, r7                   ; 020949DC 0700a0e1
	mov      r3, #0                   ; 020949E0 0030a0e3
	lsl      r2, r2, #3               ; 020949E4 8221a0e1
	add      r2, r2, #0x20            ; 020949E8 202082e2
	add      r2, r2, sb, lsl #4       ; 020949EC 092282e0
	str      r2, [sp, #4]             ; 020949F0 04208de5
	ldrsh    r2, [r1, #0xb8]          ; 020949F4 f82bd1e1
	ldrsh    r5, [r1, #0xb6]          ; 020949F8 f65bd1e1
	and      r2, r2, #0xff            ; 020949FC ff2002e2
	and      r1, r5, #0xff            ; 02094A00 ff1005e2
	bl       Sub_020CA7AC             ; 02094A04 68d700eb
	ldr      r0, [r4, #4]             ; 02094A08 040094e5
	add      r5, sb, #3               ; 02094A0C 035089e2
	ldr      r2, [r0, #0x1c]          ; 02094A10 1c2090e5
	mov      r0, #0                   ; 02094A14 0000a0e3
	stm      sp, {r0, r7}             ; 02094A18 81008de8
	ldrsh    r3, [r2, #0xb4]          ; 02094A1C f43bd2e1
	add      r0, r2, r5, lsl #2       ; 02094A20 050182e0
	ldr      r1, [pc, #0x3bc]         ; 02094A24 bc139fe5
	add      r3, r3, #1               ; 02094A28 013083e2
	mov      r2, r8                   ; 02094A2C 0820a0e1
	and      r3, r3, #0xff            ; 02094A30 ff3003e2
	bl       Sub_020CA7D4             ; 02094A34 66d700eb
	ldr      r0, [r4, #4]             ; 02094A38 040094e5
	add      r6, sb, #9               ; 02094A3C 096089e2
	ldr      r2, [r0, #0x1c]          ; 02094A40 1c2090e5
	ldr      r0, [pc, #0x39c]         ; 02094A44 9c039fe5
	add      r1, r0, #1               ; 02094A48 011080e2
	mov      r0, #0                   ; 02094A4C 0000a0e3
	stm      sp, {r0, r7}             ; 02094A50 81008de8
	ldrsh    r3, [r2, #0xb4]          ; 02094A54 f43bd2e1
	add      r0, r2, r6, lsl #2       ; 02094A58 060182e0
	mov      r2, r8                   ; 02094A5C 0820a0e1
	add      r3, r3, #2               ; 02094A60 023083e2
	and      r3, r3, #0xff            ; 02094A64 ff3003e2
	bl       Sub_020CA7D4             ; 02094A68 59d700eb
	ldr      r1, [r4, #4]             ; 02094A6C 041094e5
	mov      r2, #0x70                ; 02094A70 7020a0e3
	ldr      r1, [r1, #0x1c]          ; 02094A74 1c1091e5
	mov      r0, r7                   ; 02094A78 0700a0e1
	str      r2, [sp]                 ; 02094A7C 00208de5
	ldrsh    r2, [r1, #0xbe]          ; 02094A80 fe2bd1e1
	mov      r3, #0                   ; 02094A84 0030a0e3
	lsl      r2, r2, #3               ; 02094A88 8221a0e1
	add      r2, r2, #0x30            ; 02094A8C 302082e2
	add      r2, r2, sb, lsl #4       ; 02094A90 092282e0
	str      r2, [sp, #4]             ; 02094A94 04208de5
	ldrsh    r2, [r1, #0xb8]          ; 02094A98 f82bd1e1
	ldrsh    ip, [r1, #0xb6]          ; 02094A9C f6cbd1e1
	and      r2, r2, #0xff            ; 02094AA0 ff2002e2
	and      r1, ip, #0xff            ; 02094AA4 ff100ce2
	bl       Sub_020CA7AC             ; 02094AA8 3fd700eb
	ldr      r1, [r4, #4]             ; 02094AAC 041094e5
	add      r0, sb, #0xf             ; 02094AB0 0f0089e2
	ldr      r2, [r1, #0x1c]          ; 02094AB4 1c2091e5
	str      r0, [sp, #0x18]          ; 02094AB8 18008de5
	mov      r0, #0                   ; 02094ABC 0000a0e3
	stm      sp, {r0, r7}             ; 02094AC0 81008de8
	ldrsh    r3, [r2, #0xb4]          ; 02094AC4 f43bd2e1
	ldr      r0, [sp, #0x18]          ; 02094AC8 18009de5
	mov      r1, #0x37                ; 02094ACC 3710a0e3
	add      r3, r3, #3               ; 02094AD0 033083e2
	add      r0, r2, r0, lsl #2       ; 02094AD4 000182e0
	mov      r2, r8                   ; 02094AD8 0820a0e1
	and      r3, r3, #0xff            ; 02094ADC ff3003e2
	bl       Sub_020CA7D4             ; 02094AE0 3bd700eb
	cmp      sl, #0                   ; 02094AE4 00005ae3
	bne      .loc_02094FD4            ; 02094AE8 3901001a
	ldr      r0, [r4, #4]             ; 02094AEC 040094e5
	mov      r1, #0                   ; 02094AF0 0010a0e3
	ldr      r0, [r0, #0x1c]          ; 02094AF4 1c0090e5
	add      r0, r0, r5, lsl #2       ; 02094AF8 050180e0
	bl       UiObjSetFlag2            ; 02094AFC 98d700eb
	ldr      r0, [r4, #4]             ; 02094B00 040094e5
	mov      r1, #0                   ; 02094B04 0010a0e3
	ldr      r0, [r0, #0x1c]          ; 02094B08 1c0090e5
	add      r0, r0, r6, lsl #2       ; 02094B0C 060180e0
	bl       UiObjSetFlag2            ; 02094B10 93d700eb
	ldr      r0, [r4, #4]             ; 02094B14 040094e5
	mov      r1, #0                   ; 02094B18 0010a0e3
	ldr      r2, [r0, #0x1c]          ; 02094B1C 1c2090e5
	ldr      r0, [sp, #0x18]          ; 02094B20 18009de5
.loc_02094B24:
	add      r0, r2, r0, lsl #2       ; 02094B24 000182e0
	b        .loc_020949C0            ; 02094B28 a4ffffea
.loc_02094B2C:
	cmp      r0, #3                   ; 02094B2C 030050e3
	bne      .loc_02094CC4            ; 02094B30 6300001a
	mov      r0, #0x60                ; 02094B34 6000a0e3
	str      r0, [sp]                 ; 02094B38 00008de5
	ldrsh    r2, [r1, #0xbe]          ; 02094B3C fe2bd1e1
	mov      r0, r7                   ; 02094B40 0700a0e1
	mov      r3, fp                   ; 02094B44 0b30a0e1
	lsl      r2, r2, #3               ; 02094B48 8221a0e1
	add      r2, r2, #0x30            ; 02094B4C 302082e2
	add      r2, r2, sb, lsl #4       ; 02094B50 092282e0
	str      r2, [sp, #4]             ; 02094B54 04208de5
	ldrsh    r2, [r1, #0xb8]          ; 02094B58 f82bd1e1
	ldrsh    r5, [r1, #0xb6]          ; 02094B5C f65bd1e1
	and      r2, r2, #0xff            ; 02094B60 ff2002e2
	and      r1, r5, #0xff            ; 02094B64 ff1005e2
	bl       Sub_020CA7AC             ; 02094B68 0fd700eb
	ldr      r0, [r4, #4]             ; 02094B6C 040094e5
	add      r5, sb, #3               ; 02094B70 035089e2
	ldr      r2, [r0, #0x1c]          ; 02094B74 1c2090e5
	mov      r1, #0x37                ; 02094B78 3710a0e3
	str      fp, [sp]                 ; 02094B7C 00b08de5
	str      r7, [sp, #4]             ; 02094B80 04708de5
	ldrsh    r3, [r2, #0xb4]          ; 02094B84 f43bd2e1
	add      r0, r2, r5, lsl #2       ; 02094B88 050182e0
	mov      r2, r8                   ; 02094B8C 0820a0e1
	add      r3, r3, #1               ; 02094B90 013083e2
	and      r3, r3, #0xff            ; 02094B94 ff3003e2
	bl       Sub_020CA7D4             ; 02094B98 0dd700eb
	ldr      r1, [r4, #4]             ; 02094B9C 041094e5
	mov      r2, #0x50                ; 02094BA0 5020a0e3
	ldr      r1, [r1, #0x1c]          ; 02094BA4 1c1091e5
	mov      r0, r7                   ; 02094BA8 0700a0e1
	str      r2, [sp]                 ; 02094BAC 00208de5
	ldrsh    r2, [r1, #0xbe]          ; 02094BB0 fe2bd1e1
	mov      r3, fp                   ; 02094BB4 0b30a0e1
	lsl      r2, r2, #3               ; 02094BB8 8221a0e1
	add      r2, r2, #0x30            ; 02094BBC 302082e2
	add      r2, r2, sb, lsl #4       ; 02094BC0 092282e0
	str      r2, [sp, #4]             ; 02094BC4 04208de5
	ldrsh    r2, [r1, #0xb8]          ; 02094BC8 f82bd1e1
	ldrsh    r6, [r1, #0xb6]          ; 02094BCC f66bd1e1
	and      r2, r2, #0xff            ; 02094BD0 ff2002e2
	and      r1, r6, #0xff            ; 02094BD4 ff1006e2
	bl       Sub_020CA7AC             ; 02094BD8 f3d600eb
	ldr      r0, [r4, #4]             ; 02094BDC 040094e5
	add      r6, sb, #9               ; 02094BE0 096089e2
	ldr      r2, [r0, #0x1c]          ; 02094BE4 1c2090e5
	mov      r1, #0x37                ; 02094BE8 3710a0e3
	str      fp, [sp]                 ; 02094BEC 00b08de5
	str      r7, [sp, #4]             ; 02094BF0 04708de5
	ldrsh    r3, [r2, #0xb4]          ; 02094BF4 f43bd2e1
	add      r0, r2, r6, lsl #2       ; 02094BF8 060182e0
	mov      r2, r8                   ; 02094BFC 0820a0e1
	add      r3, r3, #1               ; 02094C00 013083e2
	and      r3, r3, #0xff            ; 02094C04 ff3003e2
	bl       Sub_020CA7D4             ; 02094C08 f1d600eb
	ldr      r1, [r4, #4]             ; 02094C0C 041094e5
	mov      r2, #0x60                ; 02094C10 6020a0e3
	ldr      r1, [r1, #0x1c]          ; 02094C14 1c1091e5
	mov      r0, r7                   ; 02094C18 0700a0e1
	str      r2, [sp]                 ; 02094C1C 00208de5
	ldrsh    r2, [r1, #0xbe]          ; 02094C20 fe2bd1e1
	mov      r3, fp                   ; 02094C24 0b30a0e1
	lsl      r2, r2, #3               ; 02094C28 8221a0e1
	add      r2, r2, #0x30            ; 02094C2C 302082e2
	add      r2, r2, sb, lsl #4       ; 02094C30 092282e0
	str      r2, [sp, #4]             ; 02094C34 04208de5
	ldrsh    r2, [r1, #0xb8]          ; 02094C38 f82bd1e1
	ldrsh    ip, [r1, #0xb6]          ; 02094C3C f6cbd1e1
	and      r2, r2, #0xff            ; 02094C40 ff2002e2
	and      r1, ip, #0xff            ; 02094C44 ff100ce2
	bl       Sub_020CA7AC             ; 02094C48 d7d600eb
	ldr      r1, [r4, #4]             ; 02094C4C 041094e5
	add      r0, sb, #0xf             ; 02094C50 0f0089e2
	ldr      r2, [r1, #0x1c]          ; 02094C54 1c2091e5
	str      r0, [sp, #0x1c]          ; 02094C58 1c008de5
	str      fp, [sp]                 ; 02094C5C 00b08de5
	str      r7, [sp, #4]             ; 02094C60 04708de5
	ldrsh    r3, [r2, #0xb4]          ; 02094C64 f43bd2e1
	add      r0, r2, r0, lsl #2       ; 02094C68 000182e0
	mov      r1, #0x2d                ; 02094C6C 2d10a0e3
	add      r3, r3, #2               ; 02094C70 023083e2
	mov      r2, r8                   ; 02094C74 0820a0e1
	and      r3, r3, #0xff            ; 02094C78 ff3003e2
	bl       Sub_020CA7D4             ; 02094C7C d4d600eb
	cmp      sl, #0                   ; 02094C80 00005ae3
	bne      .loc_02094FD4            ; 02094C84 d200001a
	ldr      r0, [r4, #4]             ; 02094C88 040094e5
	mov      r1, fp                   ; 02094C8C 0b10a0e1
	ldr      r0, [r0, #0x1c]          ; 02094C90 1c0090e5
	add      r0, r0, r5, lsl #2       ; 02094C94 050180e0
	bl       UiObjSetFlag2            ; 02094C98 31d700eb
	ldr      r0, [r4, #4]             ; 02094C9C 040094e5
	mov      r1, fp                   ; 02094CA0 0b10a0e1
	ldr      r0, [r0, #0x1c]          ; 02094CA4 1c0090e5
	add      r0, r0, r6, lsl #2       ; 02094CA8 060180e0
	bl       UiObjSetFlag2            ; 02094CAC 2cd700eb
	ldr      r0, [r4, #4]             ; 02094CB0 040094e5
	mov      r1, fp                   ; 02094CB4 0b10a0e1
	ldr      r2, [r0, #0x1c]          ; 02094CB8 1c2090e5
	ldr      r0, [sp, #0x1c]          ; 02094CBC 1c009de5
	b        .loc_02094B24            ; 02094CC0 97ffffea
.loc_02094CC4:
	cmp      r0, #4                   ; 02094CC4 040050e3
	bne      .loc_02094D44            ; 02094CC8 1d00001a
	mov      r0, #0x58                ; 02094CCC 5800a0e3
	str      r0, [sp]                 ; 02094CD0 00008de5
	ldrsh    r2, [r1, #0xbe]          ; 02094CD4 fe2bd1e1
	mov      r0, r7                   ; 02094CD8 0700a0e1
	mov      r3, #0                   ; 02094CDC 0030a0e3
	lsl      r2, r2, #3               ; 02094CE0 8221a0e1
	add      r2, r2, #0x30            ; 02094CE4 302082e2
	add      r2, r2, sb, lsl #4       ; 02094CE8 092282e0
	str      r2, [sp, #4]             ; 02094CEC 04208de5
	ldrsh    r2, [r1, #0xb8]          ; 02094CF0 f82bd1e1
	ldrsh    r5, [r1, #0xb6]          ; 02094CF4 f65bd1e1
	and      r2, r2, #0xff            ; 02094CF8 ff2002e2
	and      r1, r5, #0xff            ; 02094CFC ff1005e2
	bl       Sub_020CA7AC             ; 02094D00 a9d600eb
	ldr      r0, [r4, #4]             ; 02094D04 040094e5
	add      r5, sb, #3               ; 02094D08 035089e2
	ldr      r2, [r0, #0x1c]          ; 02094D0C 1c2090e5
	ldr      r0, [pc, #0xd0]          ; 02094D10 d0009fe5
	add      r1, r0, #0x69            ; 02094D14 691080e2
	mov      r0, #0                   ; 02094D18 0000a0e3
	stm      sp, {r0, r7}             ; 02094D1C 81008de8
	ldrsh    r3, [r2, #0xb4]          ; 02094D20 f43bd2e1
	add      r0, r2, r5, lsl #2       ; 02094D24 050182e0
	mov      r2, r8                   ; 02094D28 0820a0e1
	add      r3, r3, #1               ; 02094D2C 013083e2
	and      r3, r3, #0xff            ; 02094D30 ff3003e2
	bl       Sub_020CA7D4             ; 02094D34 a6d600eb
	cmp      sl, #0                   ; 02094D38 00005ae3
	bne      .loc_02094FD4            ; 02094D3C a400001a
	b        .loc_020949B0            ; 02094D40 1affffea
.loc_02094D44:
	cmp      r0, #5                   ; 02094D44 050050e3
	bne      .loc_02094DF0            ; 02094D48 2800001a
	mov      r0, #0x80                ; 02094D4C 8000a0e3
	str      r0, [sp]                 ; 02094D50 00008de5
	ldrsh    r2, [r1, #0xbe]          ; 02094D54 fe2bd1e1
	mov      r0, r7                   ; 02094D58 0700a0e1
	mov      r3, #0                   ; 02094D5C 0030a0e3
	lsl      r2, r2, #3               ; 02094D60 8221a0e1
	add      r2, r2, #0x20            ; 02094D64 202082e2
	add      r2, r2, sb, lsl #4       ; 02094D68 092282e0
	str      r2, [sp, #4]             ; 02094D6C 04208de5
	ldrsh    r2, [r1, #0xb8]          ; 02094D70 f82bd1e1
	ldrsh    r5, [r1, #0xb6]          ; 02094D74 f65bd1e1
	and      r2, r2, #0xff            ; 02094D78 ff2002e2
	and      r1, r5, #0xff            ; 02094D7C ff1005e2
	bl       Sub_020CA7AC             ; 02094D80 89d600eb
	ldr      r0, [r4, #4]             ; 02094D84 040094e5
	add      r5, sb, #3               ; 02094D88 035089e2
	ldr      r2, [r0, #0x1c]          ; 02094D8C 1c2090e5
	mov      r0, #0                   ; 02094D90 0000a0e3
	stm      sp, {r0, r7}             ; 02094D94 81008de8
	ldrsh    r3, [r2, #0xb4]          ; 02094D98 f43bd2e1
	add      r0, r2, r5, lsl #2       ; 02094D9C 050182e0
	ldr      r1, [pc, #0x40]          ; 02094DA0 40109fe5
	add      r3, r3, #1               ; 02094DA4 013083e2
	mov      r2, r8                   ; 02094DA8 0820a0e1
	and      r3, r3, #0xff            ; 02094DAC ff3003e2
	bl       Sub_020CA7D4             ; 02094DB0 87d600eb
	ldr      r0, [r4, #4]             ; 02094DB4 040094e5
	mov      r1, #1                   ; 02094DB8 0110a0e3
	ldr      r0, [r0, #0x1c]          ; 02094DBC 1c0090e5
	add      r0, r0, r5, lsl #2       ; 02094DC0 050180e0
	bl       UiObjSetFlag2            ; 02094DC4 e6d600eb
	ldr      r0, [r4, #4]             ; 02094DC8 040094e5
	ldr      r1, [r0, #0x1c]          ; 02094DCC 1c1090e5
	add      r0, r1, r5, lsl #2       ; 02094DD0 050181e0
	add      r1, r1, sb, lsl #5       ; 02094DD4 891281e0
	add      r1, r1, #0x600           ; 02094DD8 061c81e2
	ldrsb    r1, [r1, #0xec]          ; 02094DDC dc1ed1e1
	b        .loc_02094924            ; 02094DE0 cffeffea
	.word    0x0223275C          ; 02094DE4
	.word    0x00000B4A          ; 02094DE8
	.word    0x00000B49          ; 02094DEC
.loc_02094DF0:
	cmp      r0, #6                   ; 02094DF0 060050e3
	bne      .loc_02094FD4            ; 02094DF4 7600001a
	mov      r0, #0x10                ; 02094DF8 1000a0e3
	str      r0, [sp]                 ; 02094DFC 00008de5
	ldrsh    r2, [r1, #0xbe]          ; 02094E00 fe2bd1e1
	mov      r0, r7                   ; 02094E04 0700a0e1
	mov      r3, #0                   ; 02094E08 0030a0e3
	lsl      r2, r2, #3               ; 02094E0C 8221a0e1
	add      r2, r2, #0x20            ; 02094E10 202082e2
	add      r2, r2, sb, lsl #4       ; 02094E14 092282e0
	str      r2, [sp, #4]             ; 02094E18 04208de5
	ldrsh    r2, [r1, #0xb8]          ; 02094E1C f82bd1e1
	ldrsh    r5, [r1, #0xb6]          ; 02094E20 f65bd1e1
	and      r2, r2, #0xff            ; 02094E24 ff2002e2
	and      r1, r5, #0xff            ; 02094E28 ff1005e2
	bl       Sub_020CA7AC             ; 02094E2C 5ed600eb
	ldr      r0, [r4, #4]             ; 02094E30 040094e5
	add      r5, sb, #3               ; 02094E34 035089e2
	ldr      r2, [r0, #0x1c]          ; 02094E38 1c2090e5
	ldr      r0, [pc, #-0x5c]         ; 02094E3C 5c001fe5
	add      r1, r0, #1               ; 02094E40 011080e2
	mov      r0, #0                   ; 02094E44 0000a0e3
	stm      sp, {r0, r7}             ; 02094E48 81008de8
	ldrsh    r3, [r2, #0xb4]          ; 02094E4C f43bd2e1
	add      r0, r2, r5, lsl #2       ; 02094E50 050182e0
	mov      r2, r8                   ; 02094E54 0820a0e1
	add      r3, r3, #1               ; 02094E58 013083e2
	and      r3, r3, #0xff            ; 02094E5C ff3003e2
	bl       Sub_020CA7D4             ; 02094E60 5bd600eb
	ldr      r0, [r4, #4]             ; 02094E64 040094e5
	ldr      r1, [r0, #0x1c]          ; 02094E68 1c1090e5
	add      r0, r1, r5, lsl #2       ; 02094E6C 050181e0
	add      r1, r1, sb, lsl #5       ; 02094E70 891281e0
	add      r1, r1, #0x600           ; 02094E74 061c81e2
	ldrsb    r1, [r1, #0xec]          ; 02094E78 dc1ed1e1
	sub      r1, r1, #0xc             ; 02094E7C 0c1041e2
	bl       Sub_020CA930             ; 02094E80 aad600eb
	ldr      r1, [r4, #4]             ; 02094E84 041094e5
	mov      r2, #0xb0                ; 02094E88 b020a0e3
	ldr      r1, [r1, #0x1c]          ; 02094E8C 1c1091e5
	mov      r0, r7                   ; 02094E90 0700a0e1
	str      r2, [sp]                 ; 02094E94 00208de5
	ldrsh    r2, [r1, #0xbe]          ; 02094E98 fe2bd1e1
	mov      r3, #0                   ; 02094E9C 0030a0e3
	lsl      r2, r2, #3               ; 02094EA0 8221a0e1
	add      r2, r2, #0x30            ; 02094EA4 302082e2
	add      r2, r2, sb, lsl #4       ; 02094EA8 092282e0
	str      r2, [sp, #4]             ; 02094EAC 04208de5
	ldrsh    r2, [r1, #0xb8]          ; 02094EB0 f82bd1e1
	ldrsh    r5, [r1, #0xb6]          ; 02094EB4 f65bd1e1
	and      r2, r2, #0xff            ; 02094EB8 ff2002e2
	and      r1, r5, #0xff            ; 02094EBC ff1005e2
	bl       Sub_020CA7AC             ; 02094EC0 39d600eb
	ldr      r1, [r4, #4]             ; 02094EC4 041094e5
	mov      r2, #0                   ; 02094EC8 0020a0e3
	ldr      r3, [r1, #0x1c]          ; 02094ECC 1c3091e5
	add      r0, sb, #9               ; 02094ED0 090089e2
	stm      sp, {r2, r7}             ; 02094ED4 84008de8
	add      r0, r3, r0, lsl #2       ; 02094ED8 000183e0
	ldrsh    r3, [r3, #0xb4]          ; 02094EDC f43bd3e1
	mov      r1, #0x37                ; 02094EE0 3710a0e3
	mov      r2, r8                   ; 02094EE4 0820a0e1
	add      r3, r3, #2               ; 02094EE8 023083e2
	and      r3, r3, #0xff            ; 02094EEC ff3003e2
	bl       Sub_020CA7D4             ; 02094EF0 37d600eb
	ldr      r1, [r4, #4]             ; 02094EF4 041094e5
	mov      r2, #0xc0                ; 02094EF8 c020a0e3
	ldr      r1, [r1, #0x1c]          ; 02094EFC 1c1091e5
	mov      r0, r7                   ; 02094F00 0700a0e1
	str      r2, [sp]                 ; 02094F04 00208de5
	ldrsh    r2, [r1, #0xbe]          ; 02094F08 fe2bd1e1
	mov      r3, #0                   ; 02094F0C 0030a0e3
	lsl      r2, r2, #3               ; 02094F10 8221a0e1
	add      r2, r2, #0x30            ; 02094F14 302082e2
	add      r2, r2, sb, lsl #4       ; 02094F18 092282e0
	str      r2, [sp, #4]             ; 02094F1C 04208de5
	ldrsh    r2, [r1, #0xb8]          ; 02094F20 f82bd1e1
	ldrsh    r5, [r1, #0xb6]          ; 02094F24 f65bd1e1
	and      r2, r2, #0xff            ; 02094F28 ff2002e2
	and      r1, r5, #0xff            ; 02094F2C ff1005e2
	bl       Sub_020CA7AC             ; 02094F30 1dd600eb
	ldr      r1, [r4, #4]             ; 02094F34 041094e5
	mov      r2, #0                   ; 02094F38 0020a0e3
	ldr      r3, [r1, #0x1c]          ; 02094F3C 1c3091e5
	add      r0, sb, #0xf             ; 02094F40 0f0089e2
	stm      sp, {r2, r7}             ; 02094F44 84008de8
	add      r0, r3, r0, lsl #2       ; 02094F48 000183e0
	ldrsh    r3, [r3, #0xb4]          ; 02094F4C f43bd3e1
	mov      r1, #0x37                ; 02094F50 3710a0e3
	mov      r2, r8                   ; 02094F54 0820a0e1
	add      r3, r3, #2               ; 02094F58 023083e2
	and      r3, r3, #0xff            ; 02094F5C ff3003e2
	bl       Sub_020CA7D4             ; 02094F60 1bd600eb
	ldr      r1, [r4, #4]             ; 02094F64 041094e5
	mov      r2, #0xd0                ; 02094F68 d020a0e3
	ldr      r1, [r1, #0x1c]          ; 02094F6C 1c1091e5
	mov      r0, r7                   ; 02094F70 0700a0e1
	str      r2, [sp]                 ; 02094F74 00208de5
	ldrsh    r2, [r1, #0xbe]          ; 02094F78 fe2bd1e1
	mov      r3, #0                   ; 02094F7C 0030a0e3
	lsl      r2, r2, #3               ; 02094F80 8221a0e1
	add      r2, r2, #0x30            ; 02094F84 302082e2
	add      r2, r2, sb, lsl #4       ; 02094F88 092282e0
	str      r2, [sp, #4]             ; 02094F8C 04208de5
	ldrsh    r2, [r1, #0xb8]          ; 02094F90 f82bd1e1
	ldrsh    r5, [r1, #0xb6]          ; 02094F94 f65bd1e1
	and      r2, r2, #0xff            ; 02094F98 ff2002e2
	and      r1, r5, #0xff            ; 02094F9C ff1005e2
	bl       Sub_020CA7AC             ; 02094FA0 01d600eb
	ldr      r1, [r4, #4]             ; 02094FA4 041094e5
	mov      r2, #0                   ; 02094FA8 0020a0e3
	ldr      r3, [r1, #0x1c]          ; 02094FAC 1c3091e5
	add      r0, sb, #0x15            ; 02094FB0 150089e2
	stm      sp, {r2, r7}             ; 02094FB4 84008de8
	add      r0, r3, r0, lsl #2       ; 02094FB8 000183e0
	ldrsh    r3, [r3, #0xb4]          ; 02094FBC f43bd3e1
	mov      r1, #0x37                ; 02094FC0 3710a0e3
	mov      r2, r8                   ; 02094FC4 0820a0e1
	add      r3, r3, #2               ; 02094FC8 023083e2
	and      r3, r3, #0xff            ; 02094FCC ff3003e2
	bl       Sub_020CA7D4             ; 02094FD0 ffd500eb
.loc_02094FD4:
	ldr      r0, [r4, #4]             ; 02094FD4 040094e5
	ldr      r1, [r0, #0x1c]          ; 02094FD8 1c1090e5
	ldr      r0, [r1, #0xc8]          ; 02094FDC c80091e5
	tst      r0, #0x800               ; 02094FE0 020b10e3
	beq      .loc_02095050            ; 02094FE4 1900000a
	ldrsh    r2, [r1, #0xdc]          ; 02094FE8 fc2dd1e1
	mov      r0, r7                   ; 02094FEC 0700a0e1
	mov      r3, #0                   ; 02094FF0 0030a0e3
	str      r2, [sp]                 ; 02094FF4 00208de5
	ldrsh    r2, [r1, #0xbe]          ; 02094FF8 fe2bd1e1
	lsl      r2, r2, #3               ; 02094FFC 8221a0e1
	add      r2, r2, #0x30            ; 02095000 302082e2
	add      r2, r2, sb, lsl #4       ; 02095004 092282e0
	str      r2, [sp, #4]             ; 02095008 04208de5
	ldrsh    r2, [r1, #0xb8]          ; 0209500C f82bd1e1
	ldrsh    r5, [r1, #0xb6]          ; 02095010 f65bd1e1
	and      r2, r2, #0xff            ; 02095014 ff2002e2
	and      r1, r5, #0xff            ; 02095018 ff1005e2
	bl       Sub_020CA7AC             ; 0209501C e2d500eb
	ldr      r1, [r4, #4]             ; 02095020 041094e5
	add      r0, sb, #0x15            ; 02095024 150089e2
	ldr      r3, [r1, #0x1c]          ; 02095028 1c3091e5
	mov      r1, #0                   ; 0209502C 0010a0e3
	stm      sp, {r1, r7}             ; 02095030 82008de8
	add      r0, r3, r0, lsl #2       ; 02095034 000183e0
	ldr      r1, [r3, #0xd8]          ; 02095038 d81093e5
	ldrsh    r3, [r3, #0xb4]          ; 0209503C f43bd3e1
	mov      r2, r8                   ; 02095040 0820a0e1
	add      r3, r3, #4               ; 02095044 043083e2
	and      r3, r3, #0xff            ; 02095048 ff3003e2
	bl       Sub_020CA7D4             ; 0209504C e0d500eb
.loc_02095050:
	add      r0, sb, #1               ; 02095050 010089e2
	lsl      r1, r0, #0x10            ; 02095054 0018a0e1
	ldr      r0, [sp, #0xc]           ; 02095058 0c009de5
	asr      sb, r1, #0x10            ; 0209505C 4198a0e1
	cmp      r0, r1, asr #16          ; 02095060 410850e1
	bgt      .loc_02094768            ; 02095064 bffdffca
.loc_02095068:
	ldr      r6, [pc, #-0x28c]        ; 02095068 8c621fe5
	mov      r4, #0                   ; 0209506C 0040a0e3
	ldr      r0, [r6, #4]             ; 02095070 040096e5
	add      r5, sp, #0x30            ; 02095074 30508de2
	ldr      r2, [r0, #0x1c]          ; 02095078 1c2090e5
	mov      r0, #0xa0                ; 0209507C a000a0e3
	str      r0, [sp]                 ; 02095080 00008de5
	ldrsh    r1, [r2, #0xbe]          ; 02095084 fe1bd2e1
	mov      r0, r5                   ; 02095088 0500a0e1
	mov      r3, r4                   ; 0209508C 0430a0e1
	lsl      r1, r1, #3               ; 02095090 8111a0e1
	add      r1, r1, #0xa             ; 02095094 0a1081e2
	str      r1, [sp, #4]             ; 02095098 04108de5
	ldrsh    r1, [r2, #0xb6]          ; 0209509C f61bd2e1
	ldrsh    r2, [r2, #0xb8]          ; 020950A0 f82bd2e1
	and      r1, r1, #0xff            ; 020950A4 ff1001e2
	and      r2, r2, #0xff            ; 020950A8 ff2002e2
	bl       Sub_020CA7AC             ; 020950AC bed500eb
	ldr      r0, [r6, #4]             ; 020950B0 040096e5
	ldr      r1, [pc, #-0x2d0]        ; 020950B4 d0121fe5
	ldr      r0, [r0, #0x1c]          ; 020950B8 1c0090e5
	mov      r2, r8                   ; 020950BC 0820a0e1
	stm      sp, {r4, r5}             ; 020950C0 30008de8
	ldrsh    r3, [r0, #0xb4]          ; 020950C4 f43bd0e1
	add      r0, r0, #0x6c            ; 020950C8 6c0080e2
	and      r3, r3, #0xff            ; 020950CC ff3003e2
	bl       Sub_020CA7D4             ; 020950D0 bfd500eb
	ldr      r0, [r6, #4]             ; 020950D4 040096e5
	mov      r1, r4                   ; 020950D8 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 020950DC 1c0090e5
	add      r0, r0, #0x6c            ; 020950E0 6c0080e2
	bl       Sub_020CA930             ; 020950E4 11d600eb
	cmp      sl, #0                   ; 020950E8 00005ae3
	beq      .loc_02095104            ; 020950EC 0400000a
	ldr      r0, [r6, #4]             ; 020950F0 040096e5
	ldr      r0, [r0, #0x1c]          ; 020950F4 1c0090e5
	ldr      r0, [r0, #0xc8]          ; 020950F8 c80090e5
	tst      r0, #1                   ; 020950FC 010010e3
	bne      .loc_0209511C            ; 02095100 0500001a
.loc_02095104:
	ldr      r0, [pc, #-0x328]        ; 02095104 28031fe5
	mov      r1, #0                   ; 02095108 0010a0e3
	ldr      r0, [r0, #4]             ; 0209510C 040090e5
	ldr      r0, [r0, #0x1c]          ; 02095110 1c0090e5
	add      r0, r0, #0x6c            ; 02095114 6c0080e2
	bl       UiObjSetFlag2            ; 02095118 11d600eb
.loc_0209511C:
	ldr      r6, [pc, #-0x340]        ; 0209511C 40631fe5
	add      r5, sp, #0x30            ; 02095120 30508de2
	ldr      r0, [r6, #4]             ; 02095124 040096e5
	mov      r3, r4                   ; 02095128 0430a0e1
	ldr      r2, [r0, #0x1c]          ; 0209512C 1c2090e5
	mov      r0, #0x90                ; 02095130 9000a0e3
	str      r0, [sp]                 ; 02095134 00008de5
	ldrsh    r1, [r2, #0xbe]          ; 02095138 fe1bd2e1
	mov      r0, r5                   ; 0209513C 0500a0e1
	lsl      r1, r1, #3               ; 02095140 8111a0e1
	add      r1, r1, #0xa             ; 02095144 0a1081e2
	str      r1, [sp, #4]             ; 02095148 04108de5
	ldrsh    r1, [r2, #0xb6]          ; 0209514C f61bd2e1
	ldrsh    r2, [r2, #0xb8]          ; 02095150 f82bd2e1
	and      r1, r1, #0xff            ; 02095154 ff1001e2
	and      r2, r2, #0xff            ; 02095158 ff2002e2
	bl       Sub_020CA7AC             ; 0209515C 92d500eb
	ldr      r0, [r6, #4]             ; 02095160 040096e5
	ldr      r1, [pc, #-0x380]        ; 02095164 80131fe5
	ldr      r0, [r0, #0x1c]          ; 02095168 1c0090e5
	mov      r2, r8                   ; 0209516C 0820a0e1
	stm      sp, {r4, r5}             ; 02095170 30008de8
	ldrsh    r3, [r0, #0xb4]          ; 02095174 f43bd0e1
	add      r0, r0, #0x70            ; 02095178 700080e2
	and      r3, r3, #0xff            ; 0209517C ff3003e2
	bl       Sub_020CA7D4             ; 02095180 93d500eb
	cmp      sl, #0                   ; 02095184 00005ae3
	beq      .loc_020951A0            ; 02095188 0400000a
	ldr      r0, [r6, #4]             ; 0209518C 040096e5
	ldr      r0, [r0, #0x1c]          ; 02095190 1c0090e5
	ldr      r0, [r0, #0xc8]          ; 02095194 c80090e5
	tst      r0, #2                   ; 02095198 020010e3
	bne      .loc_020951B8            ; 0209519C 0500001a
.loc_020951A0:
	ldr      r0, [pc, #-0x3c4]        ; 020951A0 c4031fe5
	mov      r1, #0                   ; 020951A4 0010a0e3
	ldr      r0, [r0, #4]             ; 020951A8 040090e5
	ldr      r0, [r0, #0x1c]          ; 020951AC 1c0090e5
	add      r0, r0, #0x70            ; 020951B0 700080e2
	bl       UiObjSetFlag2            ; 020951B4 ead500eb
.loc_020951B8:
	ldr      r6, [pc, #-0x3dc]        ; 020951B8 dc631fe5
	mov      r1, #1                   ; 020951BC 0110a0e3
	ldr      r0, [r6, #4]             ; 020951C0 040096e5
	ldr      r0, [r0, #0x1c]          ; 020951C4 1c0090e5
	add      r0, r0, #0x70            ; 020951C8 700080e2
	bl       Sub_020CA930             ; 020951CC d7d500eb
	ldr      r1, [r6, #4]             ; 020951D0 041096e5
	mov      r0, #0xb8                ; 020951D4 b800a0e3
	ldr      r2, [r1, #0x1c]          ; 020951D8 1c2091e5
	add      r5, sp, #0x30            ; 020951DC 30508de2
	str      r0, [sp]                 ; 020951E0 00008de5
	ldrsh    r1, [r2, #0xbe]          ; 020951E4 fe1bd2e1
	mov      r0, r5                   ; 020951E8 0500a0e1
	mov      r3, r4                   ; 020951EC 0430a0e1
	lsl      r1, r1, #3               ; 020951F0 8111a0e1
	add      r1, r1, #0xa             ; 020951F4 0a1081e2
	str      r1, [sp, #4]             ; 020951F8 04108de5
	ldrsh    r1, [r2, #0xb6]          ; 020951FC f61bd2e1
	ldrsh    r2, [r2, #0xb8]          ; 02095200 f82bd2e1
	and      r1, r1, #0xff            ; 02095204 ff1001e2
	and      r2, r2, #0xff            ; 02095208 ff2002e2
	bl       Sub_020CA7AC             ; 0209520C 66d500eb
	ldr      r0, [r6, #4]             ; 02095210 040096e5
	ldr      r1, [pc, #-0x430]        ; 02095214 30141fe5
	ldr      r3, [r0, #0x1c]          ; 02095218 1c3090e5
	mov      r2, r8                   ; 0209521C 0820a0e1
	stm      sp, {r4, r5}             ; 02095220 30008de8
	add      r0, r3, #0x74            ; 02095224 740083e2
	ldrsh    r3, [r3, #0xb4]          ; 02095228 f43bd3e1
	and      r3, r3, #0xff            ; 0209522C ff3003e2
	bl       Sub_020CA7D4             ; 02095230 67d500eb
	cmp      sl, #0                   ; 02095234 00005ae3
	beq      .loc_02095250            ; 02095238 0400000a
	ldr      r0, [r6, #4]             ; 0209523C 040096e5
	ldr      r0, [r0, #0x1c]          ; 02095240 1c0090e5
	ldr      r0, [r0, #0xc8]          ; 02095244 c80090e5
	tst      r0, #4                   ; 02095248 040010e3
	bne      .loc_02095268            ; 0209524C 0500001a
.loc_02095250:
	ldr      r0, [pc, #-0x474]        ; 02095250 74041fe5
	mov      r1, #0                   ; 02095254 0010a0e3
	ldr      r0, [r0, #4]             ; 02095258 040090e5
	ldr      r0, [r0, #0x1c]          ; 0209525C 1c0090e5
	add      r0, r0, #0x74            ; 02095260 740080e2
	bl       UiObjSetFlag2            ; 02095264 bed500eb
.loc_02095268:
	ldr      r6, [pc, #-0x48c]        ; 02095268 8c641fe5
	mov      r1, #2                   ; 0209526C 0210a0e3
	ldr      r0, [r6, #4]             ; 02095270 040096e5
	ldr      r0, [r0, #0x1c]          ; 02095274 1c0090e5
	add      r0, r0, #0x74            ; 02095278 740080e2
	bl       Sub_020CA930             ; 0209527C abd500eb
	ldr      r1, [r6, #4]             ; 02095280 041096e5
	mov      r0, #0x88                ; 02095284 8800a0e3
	ldr      r2, [r1, #0x1c]          ; 02095288 1c2091e5
	add      r5, sp, #0x30            ; 0209528C 30508de2
	str      r0, [sp]                 ; 02095290 00008de5
	ldrsh    r1, [r2, #0xbe]          ; 02095294 fe1bd2e1
	mov      r0, r5                   ; 02095298 0500a0e1
	mov      r3, r4                   ; 0209529C 0430a0e1
	lsl      r1, r1, #3               ; 020952A0 8111a0e1
	add      r1, r1, #0xa             ; 020952A4 0a1081e2
	str      r1, [sp, #4]             ; 020952A8 04108de5
	ldrsh    r1, [r2, #0xb6]          ; 020952AC f61bd2e1
	ldrsh    r2, [r2, #0xb8]          ; 020952B0 f82bd2e1
	and      r1, r1, #0xff            ; 020952B4 ff1001e2
	and      r2, r2, #0xff            ; 020952B8 ff2002e2
	bl       Sub_020CA7AC             ; 020952BC 3ad500eb
	ldr      r0, [r6, #4]             ; 020952C0 040096e5
	ldr      r1, [pc, #-0x4e0]        ; 020952C4 e0141fe5
	ldr      r3, [r0, #0x1c]          ; 020952C8 1c3090e5
	mov      r2, r8                   ; 020952CC 0820a0e1
	stm      sp, {r4, r5}             ; 020952D0 30008de8
	add      r0, r3, #0x78            ; 020952D4 780083e2
	ldrsh    r3, [r3, #0xb4]          ; 020952D8 f43bd3e1
	and      r3, r3, #0xff            ; 020952DC ff3003e2
	bl       Sub_020CA7D4             ; 020952E0 3bd500eb
	cmp      sl, #0                   ; 020952E4 00005ae3
	beq      .loc_02095300            ; 020952E8 0400000a
	ldr      r0, [r6, #4]             ; 020952EC 040096e5
	ldr      r0, [r0, #0x1c]          ; 020952F0 1c0090e5
	ldr      r0, [r0, #0xc8]          ; 020952F4 c80090e5
	tst      r0, #8                   ; 020952F8 080010e3
	bne      .loc_02095318            ; 020952FC 0500001a
.loc_02095300:
	ldr      r0, [pc, #-0x524]        ; 02095300 24051fe5
	mov      r1, #0                   ; 02095304 0010a0e3
	ldr      r0, [r0, #4]             ; 02095308 040090e5
	ldr      r0, [r0, #0x1c]          ; 0209530C 1c0090e5
	add      r0, r0, #0x78            ; 02095310 780080e2
	bl       UiObjSetFlag2            ; 02095314 92d500eb
.loc_02095318:
	ldr      r6, [pc, #-0x53c]        ; 02095318 3c651fe5
	mov      r1, #3                   ; 0209531C 0310a0e3
	ldr      r0, [r6, #4]             ; 02095320 040096e5
	ldr      r0, [r0, #0x1c]          ; 02095324 1c0090e5
	add      r0, r0, #0x78            ; 02095328 780080e2
	bl       Sub_020CA930             ; 0209532C 7fd500eb
	ldr      r1, [r6, #4]             ; 02095330 041096e5
	mov      r0, #0xb8                ; 02095334 b800a0e3
	ldr      r2, [r1, #0x1c]          ; 02095338 1c2091e5
	add      r5, sp, #0x30            ; 0209533C 30508de2
	str      r0, [sp]                 ; 02095340 00008de5
	ldrsh    r1, [r2, #0xbe]          ; 02095344 fe1bd2e1
	mov      r0, r5                   ; 02095348 0500a0e1
	mov      r3, r4                   ; 0209534C 0430a0e1
	lsl      r1, r1, #3               ; 02095350 8111a0e1
	add      r1, r1, #0xa             ; 02095354 0a1081e2
	str      r1, [sp, #4]             ; 02095358 04108de5
	ldrsh    r1, [r2, #0xb6]          ; 0209535C f61bd2e1
	ldrsh    r2, [r2, #0xb8]          ; 02095360 f82bd2e1
	and      r1, r1, #0xff            ; 02095364 ff1001e2
	and      r2, r2, #0xff            ; 02095368 ff2002e2
	bl       Sub_020CA7AC             ; 0209536C 0ed500eb
	ldr      r0, [r6, #4]             ; 02095370 040096e5
	ldr      r1, [pc, #-0x590]        ; 02095374 90151fe5
	ldr      r3, [r0, #0x1c]          ; 02095378 1c3090e5
	mov      r2, r8                   ; 0209537C 0820a0e1
	stm      sp, {r4, r5}             ; 02095380 30008de8
	add      r0, r3, #0x7c            ; 02095384 7c0083e2
	ldrsh    r3, [r3, #0xb4]          ; 02095388 f43bd3e1
	and      r3, r3, #0xff            ; 0209538C ff3003e2
	bl       Sub_020CA7D4             ; 02095390 0fd500eb
	cmp      sl, #0                   ; 02095394 00005ae3
	beq      .loc_020953B0            ; 02095398 0400000a
	ldr      r0, [r6, #4]             ; 0209539C 040096e5
	ldr      r0, [r0, #0x1c]          ; 020953A0 1c0090e5
	ldr      r0, [r0, #0xc8]          ; 020953A4 c80090e5
	tst      r0, #0x10                ; 020953A8 100010e3
	bne      .loc_020953C8            ; 020953AC 0500001a
.loc_020953B0:
	ldr      r0, [pc, #-0x5d4]        ; 020953B0 d4051fe5
	mov      r1, #0                   ; 020953B4 0010a0e3
	ldr      r0, [r0, #4]             ; 020953B8 040090e5
	ldr      r0, [r0, #0x1c]          ; 020953BC 1c0090e5
	add      r0, r0, #0x7c            ; 020953C0 7c0080e2
	bl       UiObjSetFlag2            ; 020953C4 66d500eb
.loc_020953C8:
	ldr      r6, [pc, #-0x5ec]        ; 020953C8 ec651fe5
	mov      r1, #4                   ; 020953CC 0410a0e3
	ldr      r0, [r6, #4]             ; 020953D0 040096e5
	ldr      r0, [r0, #0x1c]          ; 020953D4 1c0090e5
	add      r0, r0, #0x7c            ; 020953D8 7c0080e2
	bl       Sub_020CA930             ; 020953DC 53d500eb
	ldr      r1, [r6, #4]             ; 020953E0 041096e5
	mov      r0, #0x90                ; 020953E4 9000a0e3
	ldr      r2, [r1, #0x1c]          ; 020953E8 1c2091e5
	add      r5, sp, #0x30            ; 020953EC 30508de2
	str      r0, [sp]                 ; 020953F0 00008de5
	ldrsh    r1, [r2, #0xbe]          ; 020953F4 fe1bd2e1
	mov      r0, r5                   ; 020953F8 0500a0e1
	mov      r3, r4                   ; 020953FC 0430a0e1
	lsl      r1, r1, #3               ; 02095400 8111a0e1
	add      r1, r1, #0xa             ; 02095404 0a1081e2
	str      r1, [sp, #4]             ; 02095408 04108de5
	ldrsh    r1, [r2, #0xb6]          ; 0209540C f61bd2e1
	ldrsh    r2, [r2, #0xb8]          ; 02095410 f82bd2e1
	and      r1, r1, #0xff            ; 02095414 ff1001e2
	and      r2, r2, #0xff            ; 02095418 ff2002e2
	bl       Sub_020CA7AC             ; 0209541C e2d400eb
	ldr      r0, [r6, #4]             ; 02095420 040096e5
	ldr      r1, [pc, #-0x640]        ; 02095424 40161fe5
	ldr      r3, [r0, #0x1c]          ; 02095428 1c3090e5
	mov      r2, r8                   ; 0209542C 0820a0e1
	stm      sp, {r4, r5}             ; 02095430 30008de8
	add      r0, r3, #0x80            ; 02095434 800083e2
	ldrsh    r3, [r3, #0xb4]          ; 02095438 f43bd3e1
	and      r3, r3, #0xff            ; 0209543C ff3003e2
	bl       Sub_020CA7D4             ; 02095440 e3d400eb
	cmp      sl, #0                   ; 02095444 00005ae3
	beq      .loc_02095460            ; 02095448 0400000a
	ldr      r0, [r6, #4]             ; 0209544C 040096e5
	ldr      r0, [r0, #0x1c]          ; 02095450 1c0090e5
	ldr      r0, [r0, #0xc8]          ; 02095454 c80090e5
	tst      r0, #0x20                ; 02095458 200010e3
	bne      .loc_02095478            ; 0209545C 0500001a
.loc_02095460:
	ldr      r0, [pc, #-0x684]        ; 02095460 84061fe5
	mov      r1, #0                   ; 02095464 0010a0e3
	ldr      r0, [r0, #4]             ; 02095468 040090e5
	ldr      r0, [r0, #0x1c]          ; 0209546C 1c0090e5
	add      r0, r0, #0x80            ; 02095470 800080e2
	bl       UiObjSetFlag2            ; 02095474 3ad500eb
.loc_02095478:
	ldr      r6, [pc, #-0x69c]        ; 02095478 9c661fe5
	mov      r1, #5                   ; 0209547C 0510a0e3
	ldr      r0, [r6, #4]             ; 02095480 040096e5
	ldr      r0, [r0, #0x1c]          ; 02095484 1c0090e5
	add      r0, r0, #0x80            ; 02095488 800080e2
	bl       Sub_020CA930             ; 0209548C 27d500eb
	ldr      r1, [r6, #4]             ; 02095490 041096e5
	mov      r0, #0x80                ; 02095494 8000a0e3
	ldr      r2, [r1, #0x1c]          ; 02095498 1c2091e5
	add      r5, sp, #0x30            ; 0209549C 30508de2
	str      r0, [sp]                 ; 020954A0 00008de5
	ldrsh    r1, [r2, #0xbe]          ; 020954A4 fe1bd2e1
	mov      r0, r5                   ; 020954A8 0500a0e1
	mov      r3, r4                   ; 020954AC 0430a0e1
	lsl      r1, r1, #3               ; 020954B0 8111a0e1
	add      r1, r1, #0xa             ; 020954B4 0a1081e2
	str      r1, [sp, #4]             ; 020954B8 04108de5
	ldrsh    r1, [r2, #0xb6]          ; 020954BC f61bd2e1
	ldrsh    r2, [r2, #0xb8]          ; 020954C0 f82bd2e1
	and      r1, r1, #0xff            ; 020954C4 ff1001e2
	and      r2, r2, #0xff            ; 020954C8 ff2002e2
	bl       Sub_020CA7AC             ; 020954CC b6d400eb
	ldr      r0, [r6, #4]             ; 020954D0 040096e5
	ldr      r1, [pc, #-0x6f0]        ; 020954D4 f0161fe5
	ldr      r3, [r0, #0x1c]          ; 020954D8 1c3090e5
	mov      r2, r8                   ; 020954DC 0820a0e1
	stm      sp, {r4, r5}             ; 020954E0 30008de8
	add      r0, r3, #0x84            ; 020954E4 840083e2
	ldrsh    r3, [r3, #0xb4]          ; 020954E8 f43bd3e1
	and      r3, r3, #0xff            ; 020954EC ff3003e2
	bl       Sub_020CA7D4             ; 020954F0 b7d400eb
	cmp      sl, #0                   ; 020954F4 00005ae3
	beq      .loc_02095510            ; 020954F8 0400000a
	ldr      r0, [r6, #4]             ; 020954FC 040096e5
	ldr      r0, [r0, #0x1c]          ; 02095500 1c0090e5
	ldr      r0, [r0, #0xc8]          ; 02095504 c80090e5
	tst      r0, #0x40                ; 02095508 400010e3
	bne      .loc_02095528            ; 0209550C 0500001a
.loc_02095510:
	ldr      r0, [pc, #-0x734]        ; 02095510 34071fe5
	mov      r1, #0                   ; 02095514 0010a0e3
	ldr      r0, [r0, #4]             ; 02095518 040090e5
	ldr      r0, [r0, #0x1c]          ; 0209551C 1c0090e5
	add      r0, r0, #0x84            ; 02095520 840080e2
	bl       UiObjSetFlag2            ; 02095524 0ed500eb
.loc_02095528:
	ldr      r6, [pc, #-0x74c]        ; 02095528 4c671fe5
	mov      r1, #6                   ; 0209552C 0610a0e3
	ldr      r0, [r6, #4]             ; 02095530 040096e5
	ldr      r0, [r0, #0x1c]          ; 02095534 1c0090e5
	add      r0, r0, #0x84            ; 02095538 840080e2
	bl       Sub_020CA930             ; 0209553C fbd400eb
	ldr      r1, [r6, #4]             ; 02095540 041096e5
	mov      r0, #0x90                ; 02095544 9000a0e3
	ldr      r2, [r1, #0x1c]          ; 02095548 1c2091e5
	add      r5, sp, #0x30            ; 0209554C 30508de2
	str      r0, [sp]                 ; 02095550 00008de5
	ldrsh    r1, [r2, #0xbe]          ; 02095554 fe1bd2e1
	mov      r0, r5                   ; 02095558 0500a0e1
	mov      r3, r4                   ; 0209555C 0430a0e1
	lsl      r1, r1, #3               ; 02095560 8111a0e1
	add      r1, r1, #0xa             ; 02095564 0a1081e2
	str      r1, [sp, #4]             ; 02095568 04108de5
	ldrsh    r1, [r2, #0xb6]          ; 0209556C f61bd2e1
	ldrsh    r2, [r2, #0xb8]          ; 02095570 f82bd2e1
	and      r1, r1, #0xff            ; 02095574 ff1001e2
	and      r2, r2, #0xff            ; 02095578 ff2002e2
	bl       Sub_020CA7AC             ; 0209557C 8ad400eb
	ldr      r0, [r6, #4]             ; 02095580 040096e5
	ldr      r1, [pc, #-0x7a0]        ; 02095584 a0171fe5
	ldr      r3, [r0, #0x1c]          ; 02095588 1c3090e5
	mov      r2, r8                   ; 0209558C 0820a0e1
	stm      sp, {r4, r5}             ; 02095590 30008de8
	add      r0, r3, #0x88            ; 02095594 880083e2
	ldrsh    r3, [r3, #0xb4]          ; 02095598 f43bd3e1
	and      r3, r3, #0xff            ; 0209559C ff3003e2
	bl       Sub_020CA7D4             ; 020955A0 8bd400eb
	cmp      sl, #0                   ; 020955A4 00005ae3
	beq      .loc_020955C0            ; 020955A8 0400000a
	ldr      r0, [r6, #4]             ; 020955AC 040096e5
	ldr      r0, [r0, #0x1c]          ; 020955B0 1c0090e5
	ldr      r0, [r0, #0xc8]          ; 020955B4 c80090e5
	tst      r0, #0x80                ; 020955B8 800010e3
	bne      .loc_020955D8            ; 020955BC 0500001a
.loc_020955C0:
	ldr      r0, [pc, #-0x7e4]        ; 020955C0 e4071fe5
	mov      r1, #0                   ; 020955C4 0010a0e3
	ldr      r0, [r0, #4]             ; 020955C8 040090e5
	ldr      r0, [r0, #0x1c]          ; 020955CC 1c0090e5
	add      r0, r0, #0x88            ; 020955D0 880080e2
	bl       UiObjSetFlag2            ; 020955D4 e2d400eb
.loc_020955D8:
	ldr      r7, [pc, #-0x7fc]        ; 020955D8 fc771fe5
	mov      r6, #7                   ; 020955DC 0760a0e3
	ldr      r0, [r7, #4]             ; 020955E0 040097e5
	mov      r1, r6                   ; 020955E4 0610a0e1
	ldr      r0, [r0, #0x1c]          ; 020955E8 1c0090e5
	add      r0, r0, #0x88            ; 020955EC 880080e2
	bl       Sub_020CA930             ; 020955F0 ced400eb
	ldr      r1, [r7, #4]             ; 020955F4 041097e5
	mov      r0, #0x88                ; 020955F8 8800a0e3
	ldr      r2, [r1, #0x1c]          ; 020955FC 1c2091e5
	add      r5, sp, #0x30            ; 02095600 30508de2
	str      r0, [sp]                 ; 02095604 00008de5
	ldrsh    r1, [r2, #0xbe]          ; 02095608 fe1bd2e1
	mov      r0, r5                   ; 0209560C 0500a0e1
	mov      r3, r4                   ; 02095610 0430a0e1
	lsl      r1, r1, #3               ; 02095614 8111a0e1
	add      r1, r1, #0xa             ; 02095618 0a1081e2
	str      r1, [sp, #4]             ; 0209561C 04108de5
	ldrsh    r1, [r2, #0xb6]          ; 02095620 f61bd2e1
	ldrsh    r2, [r2, #0xb8]          ; 02095624 f82bd2e1
	and      r1, r1, #0xff            ; 02095628 ff1001e2
	and      r2, r2, #0xff            ; 0209562C ff2002e2
	bl       Sub_020CA7AC             ; 02095630 5dd400eb
	ldr      r0, [r7, #4]             ; 02095634 040097e5
	rsb      r1, r6, #0xb50           ; 02095638 b51e66e2
	ldr      r3, [r0, #0x1c]          ; 0209563C 1c3090e5
	mov      r2, r8                   ; 02095640 0820a0e1
	stm      sp, {r4, r5}             ; 02095644 30008de8
	add      r0, r3, #0x8c            ; 02095648 8c0083e2
	ldrsh    r3, [r3, #0xb4]          ; 0209564C f43bd3e1
	and      r3, r3, #0xff            ; 02095650 ff3003e2
	bl       Sub_020CA7D4             ; 02095654 5ed400eb
	cmp      sl, #0                   ; 02095658 00005ae3
	beq      .loc_02095674            ; 0209565C 0400000a
	ldr      r0, [r7, #4]             ; 02095660 040097e5
	ldr      r0, [r0, #0x1c]          ; 02095664 1c0090e5
	ldr      r0, [r0, #0xc8]          ; 02095668 c80090e5
	tst      r0, #0x100               ; 0209566C 010c10e3
	bne      .loc_0209568C            ; 02095670 0500001a
.loc_02095674:
	ldr      r0, [pc, #-0x898]        ; 02095674 98081fe5
	mov      r1, #0                   ; 02095678 0010a0e3
	ldr      r0, [r0, #4]             ; 0209567C 040090e5
	ldr      r0, [r0, #0x1c]          ; 02095680 1c0090e5
	add      r0, r0, #0x8c            ; 02095684 8c0080e2
	bl       UiObjSetFlag2            ; 02095688 b5d400eb
.loc_0209568C:
	ldr      r5, [pc, #-0x8b0]        ; 0209568C b0581fe5
	mov      r1, #8                   ; 02095690 0810a0e3
	ldr      r0, [r5, #4]             ; 02095694 040095e5
	ldr      r0, [r0, #0x1c]          ; 02095698 1c0090e5
	add      r0, r0, #0x8c            ; 0209569C 8c0080e2
	bl       Sub_020CA930             ; 020956A0 a2d400eb
	ldr      r1, [r5, #4]             ; 020956A4 041095e5
	mov      r0, #0x80                ; 020956A8 8000a0e3
	ldr      r2, [r1, #0x1c]          ; 020956AC 1c2091e5
	mov      r6, #0                   ; 020956B0 0060a0e3
	str      r0, [sp]                 ; 020956B4 00008de5
	ldrsh    r1, [r2, #0xbe]          ; 020956B8 fe1bd2e1
	add      r4, sp, #0x30            ; 020956BC 30408de2
	mov      r0, r4                   ; 020956C0 0400a0e1
	lsl      r1, r1, #3               ; 020956C4 8111a0e1
	add      r1, r1, #0xa             ; 020956C8 0a1081e2
	str      r1, [sp, #4]             ; 020956CC 04108de5
	ldrsh    r1, [r2, #0xb6]          ; 020956D0 f61bd2e1
	ldrsh    r2, [r2, #0xb8]          ; 020956D4 f82bd2e1
	mov      r3, r6                   ; 020956D8 0630a0e1
	and      r1, r1, #0xff            ; 020956DC ff1001e2
	and      r2, r2, #0xff            ; 020956E0 ff2002e2
	bl       Sub_020CA7AC             ; 020956E4 30d400eb
	ldr      r0, [r5, #4]             ; 020956E8 040095e5
	ldr      r1, [pc, #-0x908]        ; 020956EC 08191fe5
	ldr      r3, [r0, #0x1c]          ; 020956F0 1c3090e5
	mov      r2, r8                   ; 020956F4 0820a0e1
	str      r6, [sp]                 ; 020956F8 00608de5
	str      r4, [sp, #4]             ; 020956FC 04408de5
	add      r0, r3, #0x90            ; 02095700 900083e2
	ldrsh    r3, [r3, #0xb4]          ; 02095704 f43bd3e1
	and      r3, r3, #0xff            ; 02095708 ff3003e2
	bl       Sub_020CA7D4             ; 0209570C 30d400eb
	cmp      sl, #0                   ; 02095710 00005ae3
	beq      .loc_0209572C            ; 02095714 0400000a
	ldr      r0, [r5, #4]             ; 02095718 040095e5
	ldr      r0, [r0, #0x1c]          ; 0209571C 1c0090e5
	ldr      r0, [r0, #0xc8]          ; 02095720 c80090e5
	tst      r0, #0x200               ; 02095724 020c10e3
	bne      .loc_02095744            ; 02095728 0500001a
.loc_0209572C:
	ldr      r0, [pc, #-0x950]        ; 0209572C 50091fe5
	mov      r1, #0                   ; 02095730 0010a0e3
	ldr      r0, [r0, #4]             ; 02095734 040090e5
	ldr      r0, [r0, #0x1c]          ; 02095738 1c0090e5
	add      r0, r0, #0x90            ; 0209573C 900080e2
	bl       UiObjSetFlag2            ; 02095740 87d400eb
.loc_02095744:
	ldr      r7, [pc, #-0x968]        ; 02095744 68791fe5
	mov      r5, #9                   ; 02095748 0950a0e3
	ldr      r0, [r7, #4]             ; 0209574C 040097e5
	mov      r1, r5                   ; 02095750 0510a0e1
	ldr      r0, [r0, #0x1c]          ; 02095754 1c0090e5
	add      r0, r0, #0x90            ; 02095758 900080e2
	bl       Sub_020CA930             ; 0209575C 73d400eb
	ldr      r1, [r7, #4]             ; 02095760 041097e5
	mov      r0, #0x88                ; 02095764 8800a0e3
	ldr      r2, [r1, #0x1c]          ; 02095768 1c2091e5
	add      r4, sp, #0x30            ; 0209576C 30408de2
	str      r0, [sp]                 ; 02095770 00008de5
	ldrsh    r1, [r2, #0xbe]          ; 02095774 fe1bd2e1
	mov      r0, r4                   ; 02095778 0400a0e1
	mov      r3, r6                   ; 0209577C 0630a0e1
	lsl      r1, r1, #3               ; 02095780 8111a0e1
	add      r1, r1, #0xa             ; 02095784 0a1081e2
	str      r1, [sp, #4]             ; 02095788 04108de5
	ldrsh    r1, [r2, #0xb6]          ; 0209578C f61bd2e1
	ldrsh    r2, [r2, #0xb8]          ; 02095790 f82bd2e1
	and      r1, r1, #0xff            ; 02095794 ff1001e2
	and      r2, r2, #0xff            ; 02095798 ff2002e2
	bl       Sub_020CA7AC             ; 0209579C 02d400eb
	ldr      r0, [r7, #4]             ; 020957A0 040097e5
	add      r1, r5, #0xb40           ; 020957A4 2d1d85e2
	ldr      r0, [r0, #0x1c]          ; 020957A8 1c0090e5
	mov      r2, r8                   ; 020957AC 0820a0e1
	str      r6, [sp]                 ; 020957B0 00608de5
	str      r4, [sp, #4]             ; 020957B4 04408de5
	ldrsh    r3, [r0, #0xb4]          ; 020957B8 f43bd0e1
	add      r0, r0, #0x94            ; 020957BC 940080e2
	and      r3, r3, #0xff            ; 020957C0 ff3003e2
	bl       Sub_020CA7D4             ; 020957C4 02d400eb
	cmp      sl, #0                   ; 020957C8 00005ae3
	beq      .loc_020957E4            ; 020957CC 0400000a
	ldr      r0, [r7, #4]             ; 020957D0 040097e5
	ldr      r0, [r0, #0x1c]          ; 020957D4 1c0090e5
	ldr      r0, [r0, #0xc8]          ; 020957D8 c80090e5
	tst      r0, #0x400               ; 020957DC 010b10e3
	bne      .loc_020957FC            ; 020957E0 0500001a
.loc_020957E4:
	ldr      r0, [pc, #-0xa08]        ; 020957E4 080a1fe5
	mov      r1, #0                   ; 020957E8 0010a0e3
	ldr      r0, [r0, #4]             ; 020957EC 040090e5
	ldr      r0, [r0, #0x1c]          ; 020957F0 1c0090e5
	add      r0, r0, #0x94            ; 020957F4 940080e2
	bl       UiObjSetFlag2            ; 020957F8 59d400eb
.loc_020957FC:
	ldr      r0, [pc, #-0xa20]        ; 020957FC 200a1fe5
	mov      r1, #0xa                 ; 02095800 0a10a0e3
	ldr      r0, [r0, #4]             ; 02095804 040090e5
	ldr      r0, [r0, #0x1c]          ; 02095808 1c0090e5
	add      r0, r0, #0x94            ; 0209580C 940080e2
	bl       Sub_020CA930             ; 02095810 46d400eb
	bl       Sub_02093A80             ; 02095814 99f8ffeb
	add      sp, sp, #0x54            ; 02095818 54d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0209581C f08fbde8

