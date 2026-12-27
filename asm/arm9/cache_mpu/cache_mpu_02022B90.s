; cache_mpu/cache_mpu_02022B90.s  0x02022B90-0x02026F58  (cache_mpu)
; CP15 cache, protection unit and TCM control. Categories are heuristic.

	.text


Sub_02022B90::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02022B90, 0x2E4 bytes
; called from 5 known site(s)
	.arm
	push     {r4, lr}                 ; 02022B90 10402de9
	eors     ip, r1, r3               ; 02022B94 03c031e0
	eormi    r3, r3, #0x80000000      ; 02022B98 02312342
	bmi      .loc_02022ED0            ; 02022B9C cb00004a
.loc_02022BA0:
	subs     ip, r0, r2               ; 02022BA0 02c050e0
	sbcs     lr, r1, r3               ; 02022BA4 03e0d1e0
	bhs      .loc_02022BBC            ; 02022BA8 0300002a
	adds     r2, r2, ip               ; 02022BAC 0c2092e0
	adc      r3, r3, lr               ; 02022BB0 0e30a3e0
	subs     r0, r0, ip               ; 02022BB4 0c0050e0
	sbc      r1, r1, lr               ; 02022BB8 0e10c1e0
.loc_02022BBC:
	mov      lr, #0x80000000          ; 02022BBC 02e1a0e3
	lsr      ip, r1, #0x14            ; 02022BC0 21caa0e1
	orr      r1, lr, r1, lsl #11      ; 02022BC4 81158ee1
	orr      r1, r1, r0, lsr #21      ; 02022BC8 a01a81e1
	lsl      r0, r0, #0xb             ; 02022BCC 8005a0e1
	lsls     r4, ip, #0x15            ; 02022BD0 8c4ab0e1
	cmnne    r4, #0x200000            ; 02022BD4 02067413
	beq      .loc_02022CB8            ; 02022BD8 3600000a
	lsr      r4, r3, #0x14            ; 02022BDC 234aa0e1
	orr      r3, lr, r3, lsl #11      ; 02022BE0 83358ee1
	orr      r3, r3, r2, lsr #21      ; 02022BE4 a23a83e1
	lsl      r2, r2, #0xb             ; 02022BE8 8225a0e1
	lsls     lr, r4, #0x15            ; 02022BEC 84eab0e1
	beq      .loc_02022D00            ; 02022BF0 4200000a
.loc_02022BF4:
	subs     r4, ip, r4               ; 02022BF4 04405ce0
	beq      .loc_02022C4C            ; 02022BF8 1300000a
	cmp      r4, #0x20                ; 02022BFC 200054e3
	ble      .loc_02022C30            ; 02022C00 0a0000da
	cmp      r4, #0x38                ; 02022C04 380054e3
	movge    r4, #0x3f                ; 02022C08 3f40a0a3
	sub      r4, r4, #0x20            ; 02022C0C 204044e2
	rsb      lr, r4, #0x20            ; 02022C10 20e064e2
	orrs     lr, r2, r3, lsl lr       ; 02022C14 13ee92e1
	lsr      r2, r3, r4               ; 02022C18 3324a0e1
	orrne    r2, r2, #1               ; 02022C1C 01208213
	adds     r0, r0, r2               ; 02022C20 020090e0
	adcs     r1, r1, #0               ; 02022C24 0010b1e2
	blo      .loc_02022C74            ; 02022C28 1100003a
	b        .loc_02022C58            ; 02022C2C 090000ea
.loc_02022C30:
	rsb      lr, r4, #0x20            ; 02022C30 20e064e2
	lsls     lr, r2, lr               ; 02022C34 12eeb0e1
	rsb      lr, r4, #0x20            ; 02022C38 20e064e2
	lsr      r2, r2, r4               ; 02022C3C 3224a0e1
	orr      r2, r2, r3, lsl lr       ; 02022C40 132e82e1
	lsr      r3, r3, r4               ; 02022C44 3334a0e1
	orrne    r2, r2, #1               ; 02022C48 01208213
.loc_02022C4C:
	adds     r0, r0, r2               ; 02022C4C 020090e0
	adcs     r1, r1, r3               ; 02022C50 0310b1e0
	blo      .loc_02022C74            ; 02022C54 0600003a
.loc_02022C58:
	add      ip, ip, #1               ; 02022C58 01c08ce2
	and      r4, r0, #1               ; 02022C5C 014000e2
	rrxs     r1, r1                   ; 02022C60 6110b0e1
	orr      r0, r4, r0, rrx          ; 02022C64 600084e1
	lsl      lr, ip, #0x15            ; 02022C68 8ceaa0e1
	cmn      lr, #0x200000            ; 02022C6C 02067ee3
	beq      .loc_02022E84            ; 02022C70 8300000a
.loc_02022C74:
	lsls     r2, r0, #0x15            ; 02022C74 802ab0e1
	lsr      r0, r0, #0xb             ; 02022C78 a005a0e1
	orr      r0, r0, r1, lsl #21      ; 02022C7C 810a80e1
	add      r1, r1, r1               ; 02022C80 011081e0
	lsr      r1, r1, #0xc             ; 02022C84 2116a0e1
	orr      r1, r1, ip, lsl #20      ; 02022C88 0c1a81e1
	tst      r2, #0x80000000          ; 02022C8C 020112e3
	popeq    {r4, lr}                 ; 02022C90 1040bd08
	bxeq     lr                       ; 02022C94 1eff2f01
	lsls     r2, r2, #1               ; 02022C98 8220b0e1
	andseq   r2, r0, #1               ; 02022C9C 01201002
	popeq    {r4, lr}                 ; 02022CA0 1040bd08
	bxeq     lr                       ; 02022CA4 1eff2f01
	adds     r0, r0, #1               ; 02022CA8 010090e2
	adc      r1, r1, #0               ; 02022CAC 0010a1e2
	pop      {r4, lr}                 ; 02022CB0 1040bde8
	bx       lr                       ; 02022CB4 1eff2fe1
.loc_02022CB8:
	cmp      ip, #0x800               ; 02022CB8 020b5ce3
	movge    lr, #0x80000000          ; 02022CBC 02e1a0a3
	movlt    lr, #0                   ; 02022CC0 00e0a0b3
	bics     ip, ip, #0x800           ; 02022CC4 02cbdce3
	beq      .loc_02022D24            ; 02022CC8 1500000a
	orrs     r4, r0, r1, lsl #1       ; 02022CCC 814090e1
	bne      .loc_02022E60            ; 02022CD0 6200001a
	lsr      r4, r3, #0x14            ; 02022CD4 234aa0e1
	lsl      r3, r3, #0xb             ; 02022CD8 8335a0e1
	orr      r3, r3, r2, lsr #21      ; 02022CDC a23a83e1
	lsl      r2, r2, #0xb             ; 02022CE0 8225a0e1
	lsls     r4, r4, #0x15            ; 02022CE4 844ab0e1
	beq      .loc_02022E4C            ; 02022CE8 5700000a
	cmn      r4, #0x200000            ; 02022CEC 020674e3
	bne      .loc_02022E4C            ; 02022CF0 5500001a
	orrs     r4, r2, r3, lsl #1       ; 02022CF4 834092e1
	beq      .loc_02022E4C            ; 02022CF8 5300000a
	b        .loc_02022E60            ; 02022CFC 570000ea
.loc_02022D00:
	cmp      r4, #0x800               ; 02022D00 020b54e3
	movge    lr, #0x80000000          ; 02022D04 02e1a0a3
	movlt    lr, #0                   ; 02022D08 00e0a0b3
	bic      ip, ip, #0x800           ; 02022D0C 02cbcce3
	bics     r4, r4, #0x800           ; 02022D10 024bd4e3
	beq      .loc_02022D90            ; 02022D14 1d00000a
	orrs     r4, r2, r3, lsl #1       ; 02022D18 834092e1
	bne      .loc_02022E60            ; 02022D1C 4f00001a
	b        .loc_02022E4C            ; 02022D20 490000ea
.loc_02022D24:
	orrs     r4, r0, r1, lsl #1       ; 02022D24 814090e1
	beq      .loc_02022D64            ; 02022D28 0d00000a
	mov      ip, #1                   ; 02022D2C 01c0a0e3
	bic      r1, r1, #0x80000000      ; 02022D30 0211c1e3
	lsr      r4, r3, #0x14            ; 02022D34 234aa0e1
	lsl      r3, r3, #0xb             ; 02022D38 8335a0e1
	orr      r3, r3, r2, lsr #21      ; 02022D3C a23a83e1
	lsl      r2, r2, #0xb             ; 02022D40 8225a0e1
	lsls     r4, r4, #0x15            ; 02022D44 844ab0e1
	cmnne    r4, #0x200000            ; 02022D48 02067413
	lsr      r4, r4, #0x15            ; 02022D4C a44aa0e1
	orr      r4, r4, lr, lsr #20      ; 02022D50 2e4a84e1
	beq      .loc_02022D00            ; 02022D54 e9ffff0a
	orr      r3, r3, #0x80000000      ; 02022D58 023183e3
	orr      ip, ip, lr, lsr #20      ; 02022D5C 2eca8ce1
	b        .loc_02022BF4            ; 02022D60 a3ffffea
.loc_02022D64:
	lsr      ip, r3, #0x14            ; 02022D64 23caa0e1
	lsl      r1, r3, #0xb             ; 02022D68 8315a0e1
	orr      r1, r1, r2, lsr #21      ; 02022D6C a21a81e1
	lsl      r0, r2, #0xb             ; 02022D70 8205a0e1
	lsls     r4, ip, #0x15            ; 02022D74 8c4ab0e1
	beq      .loc_02022E18            ; 02022D78 2600000a
	cmn      r4, #0x200000            ; 02022D7C 020674e3
	bne      .loc_02022E18            ; 02022D80 2400001a
	orrs     r4, r0, r1, lsl #1       ; 02022D84 814090e1
	beq      .loc_02022E4C            ; 02022D88 2f00000a
	b        .loc_02022E64            ; 02022D8C 340000ea
.loc_02022D90:
	orrs     r4, r2, r3, lsl #1       ; 02022D90 834092e1
	beq      .loc_02022E28            ; 02022D94 2300000a
	mov      r4, #1                   ; 02022D98 0140a0e3
	bic      r3, r3, #0x80000000      ; 02022D9C 0231c3e3
	cmp      r1, #0                   ; 02022DA0 000051e3
	bpl      .loc_02022DB4            ; 02022DA4 0200005a
	orr      ip, ip, lr, lsr #20      ; 02022DA8 2eca8ce1
	orr      r4, r4, lr, lsr #20      ; 02022DAC 2e4a84e1
	b        .loc_02022BF4            ; 02022DB0 8fffffea
.loc_02022DB4:
	adds     r0, r0, r2               ; 02022DB4 020090e0
	adcs     r1, r1, r3               ; 02022DB8 0310b1e0
	blo      .loc_02022DD4            ; 02022DBC 0400003a
	add      ip, ip, #1               ; 02022DC0 01c08ce2
	and      r4, r0, #1               ; 02022DC4 014000e2
	rrxs     r1, r1                   ; 02022DC8 6110b0e1
	rrx      r0, r0                   ; 02022DCC 6000a0e1
	orr      r0, r0, r4               ; 02022DD0 040080e1
.loc_02022DD4:
	cmp      r1, #0                   ; 02022DD4 000051e3
	subsge   ip, ip, #1               ; 02022DD8 01c05ca2
	lsls     r2, r0, #0x15            ; 02022DDC 802ab0e1
	lsr      r0, r0, #0xb             ; 02022DE0 a005a0e1
	orr      r0, r0, r1, lsl #21      ; 02022DE4 810a80e1
	add      r1, r1, r1               ; 02022DE8 011081e0
	orr      r1, lr, r1, lsr #12      ; 02022DEC 21168ee1
	orr      r1, r1, ip, lsl #20      ; 02022DF0 0c1a81e1
	popeq    {r4, lr}                 ; 02022DF4 1040bd08
	bxeq     lr                       ; 02022DF8 1eff2f01
	tst      r2, #0x80000000          ; 02022DFC 020112e3
	popeq    {r4, lr}                 ; 02022E00 1040bd08
	bxeq     lr                       ; 02022E04 1eff2f01
	lsls     r2, r2, #1               ; 02022E08 8220b0e1
	andseq   r2, r0, #1               ; 02022E0C 01201002
	popeq    {r4, lr}                 ; 02022E10 1040bd08
	bxeq     lr                       ; 02022E14 1eff2f01
.loc_02022E18:
	mov      r1, r3                   ; 02022E18 0310a0e1
	mov      r0, r2                   ; 02022E1C 0200a0e1
	pop      {r4, lr}                 ; 02022E20 1040bde8
	bx       lr                       ; 02022E24 1eff2fe1
.loc_02022E28:
	cmp      r1, #0                   ; 02022E28 000051e3
	subsge   ip, ip, #1               ; 02022E2C 01c05ca2
	lsr      r0, r0, #0xb             ; 02022E30 a005a0e1
	orr      r0, r0, r1, lsl #21      ; 02022E34 810a80e1
	add      r1, r1, r1               ; 02022E38 011081e0
	orr      r1, lr, r1, lsr #12      ; 02022E3C 21168ee1
	orr      r1, r1, ip, lsl #20      ; 02022E40 0c1a81e1
	pop      {r4, lr}                 ; 02022E44 1040bde8
	bx       lr                       ; 02022E48 1eff2fe1
.loc_02022E4C:
	ldr      r1, [pc, #0x50]          ; 02022E4C 50109fe5
	orr      r1, lr, r1               ; 02022E50 01108ee1
	mov      r0, #0                   ; 02022E54 0000a0e3
	pop      {r4, lr}                 ; 02022E58 1040bde8
	bx       lr                       ; 02022E5C 1eff2fe1
.loc_02022E60:
	mov      r1, r3                   ; 02022E60 0310a0e1
.loc_02022E64:
	mvn      r0, #0                   ; 02022E64 0000e0e3
	bic      r1, r0, #0x80000000      ; 02022E68 0211c0e3
	pop      {r4, lr}                 ; 02022E6C 1040bde8
	bx       lr                       ; 02022E70 1eff2fe1


Sub_02022E74::
; Leaf function (calls nothing)
; arm at 0x02022E74, 0x34 bytes
; called from 0 known site(s)
	.arm
	mvn      r0, #0                   ; 02022E74 0000e0e3
	bic      r1, r0, #0x80000000      ; 02022E78 0211c0e3
	pop      {r4, lr}                 ; 02022E7C 1040bde8
	bx       lr                       ; 02022E80 1eff2fe1
.loc_02022E84:
	cmp      ip, #0x800               ; 02022E84 020b5ce3
	movge    lr, #0x80000000          ; 02022E88 02e1a0a3
	movlt    lr, #0                   ; 02022E8C 00e0a0b3
	ldr      r1, [pc, #0xc]           ; 02022E90 0c109fe5
	orr      r1, lr, r1               ; 02022E94 01108ee1
	mov      r0, #0                   ; 02022E98 0000a0e3
	pop      {r4, lr}                 ; 02022E9C 1040bde8
	bx       lr                       ; 02022EA0 1eff2fe1
	.word    0x7FF00000          ; 02022EA4


Sub_02022EA8::
; Leaf function (calls nothing)
; arm at 0x02022EA8, 0x18 bytes
; called from 0 known site(s)
	.arm
	eor      r1, r1, r3               ; 02022EA8 031021e0
	eor      r3, r1, r3               ; 02022EAC 033021e0
	eor      r1, r1, r3               ; 02022EB0 031021e0
	eor      r0, r0, r2               ; 02022EB4 020020e0
	eor      r2, r0, r2               ; 02022EB8 022020e0
	eor      r0, r0, r2               ; 02022EBC 020020e0


Sub_02022EC0::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02022EC0, 0x3B4 bytes
; called from 7 known site(s)
	.arm
	push     {r4, lr}                 ; 02022EC0 10402de9
	eors     ip, r1, r3               ; 02022EC4 03c031e0
	eormi    r3, r3, #0x80000000      ; 02022EC8 02312342
	bmi      .loc_02022BA0            ; 02022ECC 33ffff4a
.loc_02022ED0:
	subs     ip, r0, r2               ; 02022ED0 02c050e0
	sbcs     lr, r1, r3               ; 02022ED4 03e0d1e0
	bhs      .loc_02022EF0            ; 02022ED8 0400002a
	eor      lr, lr, #0x80000000      ; 02022EDC 02e12ee2
	adds     r2, r2, ip               ; 02022EE0 0c2092e0
	adc      r3, r3, lr               ; 02022EE4 0e30a3e0
	subs     r0, r0, ip               ; 02022EE8 0c0050e0
	sbc      r1, r1, lr               ; 02022EEC 0e10c1e0
.loc_02022EF0:
	mov      lr, #0x80000000          ; 02022EF0 02e1a0e3
	lsr      ip, r1, #0x14            ; 02022EF4 21caa0e1
	orr      r1, lr, r1, lsl #11      ; 02022EF8 81158ee1
	orr      r1, r1, r0, lsr #21      ; 02022EFC a01a81e1
	lsl      r0, r0, #0xb             ; 02022F00 8005a0e1
	lsls     r4, ip, #0x15            ; 02022F04 8c4ab0e1
	cmnne    r4, #0x200000            ; 02022F08 02067413
	beq      .loc_020230F4            ; 02022F0C 7800000a
	lsr      r4, r3, #0x14            ; 02022F10 234aa0e1
	orr      r3, lr, r3, lsl #11      ; 02022F14 83358ee1
	orr      r3, r3, r2, lsr #21      ; 02022F18 a23a83e1
	lsl      r2, r2, #0xb             ; 02022F1C 8225a0e1
	lsls     lr, r4, #0x15            ; 02022F20 84eab0e1
	beq      .loc_0202313C            ; 02022F24 8400000a
.loc_02022F28:
	subs     r4, ip, r4               ; 02022F28 04405ce0
	beq      .loc_02022FD0            ; 02022F2C 2700000a
	cmp      r4, #0x20                ; 02022F30 200054e3
	ble      .loc_02022F64            ; 02022F34 0a0000da
	cmp      r4, #0x38                ; 02022F38 380054e3
	movge    r4, #0x3f                ; 02022F3C 3f40a0a3
	sub      r4, r4, #0x20            ; 02022F40 204044e2
	rsb      lr, r4, #0x20            ; 02022F44 20e064e2
	orrs     lr, r2, r3, lsl lr       ; 02022F48 13ee92e1
	lsr      r2, r3, r4               ; 02022F4C 3324a0e1
	orrne    r2, r2, #1               ; 02022F50 01208213
	subs     r0, r0, r2               ; 02022F54 020050e0
	sbcs     r1, r1, #0               ; 02022F58 0010d1e2
	bmi      .loc_02022F8C            ; 02022F5C 0a00004a
	b        .loc_0202307C            ; 02022F60 450000ea
.loc_02022F64:
	rsb      lr, r4, #0x20            ; 02022F64 20e064e2
	lsls     lr, r2, lr               ; 02022F68 12eeb0e1
	rsb      lr, r4, #0x20            ; 02022F6C 20e064e2
	lsr      r2, r2, r4               ; 02022F70 3224a0e1
	orr      r2, r2, r3, lsl lr       ; 02022F74 132e82e1
	lsr      r3, r3, r4               ; 02022F78 3334a0e1
	orrne    r2, r2, #1               ; 02022F7C 01208213
	subs     r0, r0, r2               ; 02022F80 020050e0
	sbcs     r1, r1, r3               ; 02022F84 0310d1e0
	bpl      .loc_0202307C            ; 02022F88 3b00005a
.loc_02022F8C:
	lsls     r2, r0, #0x15            ; 02022F8C 802ab0e1
	lsr      r0, r0, #0xb             ; 02022F90 a005a0e1
	orr      r0, r0, r1, lsl #21      ; 02022F94 810a80e1
	add      r1, r1, r1               ; 02022F98 011081e0
	lsr      r1, r1, #0xc             ; 02022F9C 2116a0e1
	orr      r1, r1, ip, lsl #20      ; 02022FA0 0c1a81e1
	tst      r2, #0x80000000          ; 02022FA4 020112e3
	popeq    {r4, lr}                 ; 02022FA8 1040bd08
	bxeq     lr                       ; 02022FAC 1eff2f01
	lsls     r2, r2, #1               ; 02022FB0 8220b0e1
	andseq   r2, r0, #1               ; 02022FB4 01201002
	popeq    {r4, lr}                 ; 02022FB8 1040bd08
	bxeq     lr                       ; 02022FBC 1eff2f01
	adds     r0, r0, #1               ; 02022FC0 010090e2
	adc      r1, r1, #0               ; 02022FC4 0010a1e2
	pop      {r4, lr}                 ; 02022FC8 1040bde8
	bx       lr                       ; 02022FCC 1eff2fe1
.loc_02022FD0:
	subs     r0, r0, r2               ; 02022FD0 020050e0
	sbc      r1, r1, r3               ; 02022FD4 0310c1e0
	orrs     lr, r1, r0               ; 02022FD8 00e091e1
	beq      .loc_02023260            ; 02022FDC 9f00000a
	lsl      lr, ip, #0x14            ; 02022FE0 0ceaa0e1
	and      lr, lr, #0x80000000      ; 02022FE4 02e10ee2
	bic      ip, ip, #0x800           ; 02022FE8 02cbcce3
	cmp      r1, #0                   ; 02022FEC 000051e3
	bmi      .loc_02023058            ; 02022FF0 1800004a
	bne      .loc_02023008            ; 02022FF4 0300001a
	sub      ip, ip, #0x20            ; 02022FF8 20c04ce2
	movs     r1, r0                   ; 02022FFC 0010b0e1
	mov      r0, #0                   ; 02023000 0000a0e3
	bmi      .loc_02023024            ; 02023004 0600004a
.loc_02023008:
	clz      r4, r1                   ; 02023008 114f6fe1
	lsls     r1, r1, r4               ; 0202300C 1114b0e1
	rsb      r4, r4, #0x20            ; 02023010 204064e2
	orr      r1, r1, r0, lsr r4       ; 02023014 301481e1
	rsb      r4, r4, #0x20            ; 02023018 204064e2
	lsl      r0, r0, r4               ; 0202301C 1004a0e1
	sub      ip, ip, r4               ; 02023020 04c04ce0
.loc_02023024:
	cmp      ip, #0                   ; 02023024 00005ce3
	bgt      .loc_02023060            ; 02023028 0c0000ca
	rsb      ip, ip, #0xc             ; 0202302C 0cc06ce2
	cmp      ip, #0x20                ; 02023030 20005ce3
	movge    r0, r1                   ; 02023034 0100a0a1
	movge    r1, #0                   ; 02023038 0010a0a3
	subge    ip, ip, #0x20            ; 0202303C 20c04ca2
	rsb      r4, ip, #0x20            ; 02023040 20406ce2
	lsr      r0, r0, ip               ; 02023044 300ca0e1
	orr      r0, r0, r1, lsl r4       ; 02023048 110480e1
	orr      r1, lr, r1, lsr ip       ; 0202304C 311c8ee1
	pop      {r4, lr}                 ; 02023050 1040bde8
	bx       lr                       ; 02023054 1eff2fe1
.loc_02023058:
	cmp      r1, #0                   ; 02023058 000051e3
	subsge   ip, ip, #1               ; 0202305C 01c05ca2
.loc_02023060:
	lsr      r0, r0, #0xb             ; 02023060 a005a0e1
	orr      r0, r0, r1, lsl #21      ; 02023064 810a80e1
	add      r1, r1, r1               ; 02023068 011081e0
	orr      r1, lr, r1, lsr #12      ; 0202306C 21168ee1
	orr      r1, r1, ip, lsl #20      ; 02023070 0c1a81e1
	pop      {r4, lr}                 ; 02023074 1040bde8
	bx       lr                       ; 02023078 1eff2fe1
.loc_0202307C:
	lsl      lr, ip, #0x14            ; 0202307C 0ceaa0e1
	and      lr, lr, #0x80000000      ; 02023080 02e10ee2
	bic      ip, ip, #0x800           ; 02023084 02cbcce3
	cmp      r1, #0                   ; 02023088 000051e3
	bne      .loc_020230A0            ; 0202308C 0300001a
	sub      ip, ip, #0x20            ; 02023090 20c04ce2
	movs     r1, r0                   ; 02023094 0010b0e1
	mov      r0, #0                   ; 02023098 0000a0e3
	bmi      .loc_020230BC            ; 0202309C 0600004a
.loc_020230A0:
	clz      r4, r1                   ; 020230A0 114f6fe1
	lsls     r1, r1, r4               ; 020230A4 1114b0e1
	rsb      r4, r4, #0x20            ; 020230A8 204064e2
	orr      r1, r1, r0, lsr r4       ; 020230AC 301481e1
	rsb      r4, r4, #0x20            ; 020230B0 204064e2
	lsl      r0, r0, r4               ; 020230B4 1004a0e1
	sub      ip, ip, r4               ; 020230B8 04c04ce0
.loc_020230BC:
	cmp      ip, #0                   ; 020230BC 00005ce3
	orrgt    ip, ip, lr, lsr #20      ; 020230C0 2eca8cc1
	bgt      .loc_02022F8C            ; 020230C4 b0ffffca
	rsb      ip, ip, #0xc             ; 020230C8 0cc06ce2
	cmp      ip, #0x20                ; 020230CC 20005ce3
	movge    r0, r1                   ; 020230D0 0100a0a1
	movge    r1, #0                   ; 020230D4 0010a0a3
	subge    ip, ip, #0x20            ; 020230D8 20c04ca2
	rsb      r4, ip, #0x20            ; 020230DC 20406ce2
	lsr      r0, r0, ip               ; 020230E0 300ca0e1
	orr      r0, r0, r1, lsl r4       ; 020230E4 110480e1
	orr      r1, lr, r1, lsr ip       ; 020230E8 311c8ee1
	pop      {r4, lr}                 ; 020230EC 1040bde8
	bx       lr                       ; 020230F0 1eff2fe1
.loc_020230F4:
	cmp      ip, #0x800               ; 020230F4 020b5ce3
	movge    lr, #0x80000000          ; 020230F8 02e1a0a3
	movlt    lr, #0                   ; 020230FC 00e0a0b3
	bics     ip, ip, #0x800           ; 02023100 02cbdce3
	beq      .loc_02023160            ; 02023104 1500000a
	orrs     r4, r0, r1, lsl #1       ; 02023108 814090e1
	bne      .loc_0202323C            ; 0202310C 4a00001a
	lsr      r4, r3, #0x14            ; 02023110 234aa0e1
	lsl      r3, r3, #0xb             ; 02023114 8335a0e1
	orr      r3, r3, r2, lsr #21      ; 02023118 a23a83e1
	lsl      r2, r2, #0xb             ; 0202311C 8225a0e1
	lsls     r4, r4, #0x15            ; 02023120 844ab0e1
	beq      .loc_02023228            ; 02023124 3f00000a
	cmn      r4, #0x200000            ; 02023128 020674e3
	bne      .loc_02023228            ; 0202312C 3d00001a
	orrs     r4, r2, r3, lsl #1       ; 02023130 834092e1
	beq      .loc_02023250            ; 02023134 4500000a
	b        .loc_0202323C            ; 02023138 3f0000ea
.loc_0202313C:
	cmp      r4, #0x800               ; 0202313C 020b54e3
	movge    lr, #0x80000000          ; 02023140 02e1a0a3
	movlt    lr, #0                   ; 02023144 00e0a0b3
	bic      ip, ip, #0x800           ; 02023148 02cbcce3
	bics     r4, r4, #0x800           ; 0202314C 024bd4e3
	beq      .loc_020231D8            ; 02023150 2000000a
	orrs     r4, r2, r3, lsl #1       ; 02023154 834092e1
	bne      .loc_0202323C            ; 02023158 3700001a
	b        .loc_02023228            ; 0202315C 310000ea
.loc_02023160:
	orrs     r4, r0, r1, lsl #1       ; 02023160 814090e1
	beq      .loc_020231A0            ; 02023164 0d00000a
	mov      ip, #1                   ; 02023168 01c0a0e3
	bic      r1, r1, #0x80000000      ; 0202316C 0211c1e3
	lsr      r4, r3, #0x14            ; 02023170 234aa0e1
	lsl      r3, r3, #0xb             ; 02023174 8335a0e1
	orr      r3, r3, r2, lsr #21      ; 02023178 a23a83e1
	lsl      r2, r2, #0xb             ; 0202317C 8225a0e1
	lsls     r4, r4, #0x15            ; 02023180 844ab0e1
	cmnne    r4, #0x200000            ; 02023184 02067413
	lsr      r4, r4, #0x15            ; 02023188 a44aa0e1
	orr      r4, r4, lr, lsr #20      ; 0202318C 2e4a84e1
	beq      .loc_0202313C            ; 02023190 e9ffff0a
	orr      r3, r3, #0x80000000      ; 02023194 023183e3
	orr      ip, ip, lr, lsr #20      ; 02023198 2eca8ce1
	b        .loc_02022F28            ; 0202319C 61ffffea
.loc_020231A0:
	lsr      ip, r3, #0x14            ; 020231A0 23caa0e1
	lsl      r1, r3, #0xb             ; 020231A4 8315a0e1
	orr      r1, r1, r2, lsr #21      ; 020231A8 a21a81e1
	lsl      r0, r2, #0xb             ; 020231AC 8205a0e1
	lsls     r4, ip, #0x15            ; 020231B0 8c4ab0e1
	beq      .loc_020231CC            ; 020231B4 0400000a
	cmn      r4, #0x200000            ; 020231B8 020674e3
	bne      .loc_020231F4            ; 020231BC 0c00001a
	orrs     r4, r0, r1, lsl #1       ; 020231C0 814090e1
	bne      .loc_02023240            ; 020231C4 1d00001a
	b        .loc_02023228            ; 020231C8 160000ea
.loc_020231CC:
	orrs     r4, r0, r1, lsl #1       ; 020231CC 814090e1
	beq      .loc_02023260            ; 020231D0 2200000a
	b        .loc_020231F4            ; 020231D4 060000ea
.loc_020231D8:
	orrs     r4, r2, r3, lsl #1       ; 020231D8 834092e1
	beq      .loc_02023204            ; 020231DC 0800000a
	mov      r4, #1                   ; 020231E0 0140a0e3
	bic      r3, r3, #0x80000000      ; 020231E4 0231c3e3
	orr      ip, ip, lr, lsr #20      ; 020231E8 2eca8ce1
	orr      r4, r4, lr, lsr #20      ; 020231EC 2e4a84e1
	b        .loc_02022F28            ; 020231F0 4cffffea
.loc_020231F4:
	mov      r1, r3                   ; 020231F4 0310a0e1
	mov      r0, r2                   ; 020231F8 0200a0e1
	pop      {r4, lr}                 ; 020231FC 1040bde8
	bx       lr                       ; 02023200 1eff2fe1
.loc_02023204:
	cmp      r1, #0                   ; 02023204 000051e3
	subsge   ip, ip, #1               ; 02023208 01c05ca2
	lsr      r0, r0, #0xb             ; 0202320C a005a0e1
	orr      r0, r0, r1, lsl #21      ; 02023210 810a80e1
	add      r1, r1, r1               ; 02023214 011081e0
	orr      r1, lr, r1, lsr #12      ; 02023218 21168ee1
	orr      r1, r1, ip, lsl #20      ; 0202321C 0c1a81e1
	pop      {r4, lr}                 ; 02023220 1040bde8
	bx       lr                       ; 02023224 1eff2fe1
.loc_02023228:
	ldr      r1, [pc, #0x40]          ; 02023228 40109fe5
	orr      r1, lr, r1               ; 0202322C 01108ee1
	mov      r0, #0                   ; 02023230 0000a0e3
	pop      {r4, lr}                 ; 02023234 1040bde8
	bx       lr                       ; 02023238 1eff2fe1
.loc_0202323C:
	mov      r1, r3                   ; 0202323C 0310a0e1
.loc_02023240:
	mvn      r0, #0                   ; 02023240 0000e0e3
	bic      r1, r0, #0x80000000      ; 02023244 0211c0e3
	pop      {r4, lr}                 ; 02023248 1040bde8
	bx       lr                       ; 0202324C 1eff2fe1
.loc_02023250:
	mvn      r0, #0                   ; 02023250 0000e0e3
	bic      r1, r0, #0x80000000      ; 02023254 0211c0e3
	pop      {r4, lr}                 ; 02023258 1040bde8
	bx       lr                       ; 0202325C 1eff2fe1
.loc_02023260:
	mov      r1, #0                   ; 02023260 0010a0e3
	mov      r0, #0                   ; 02023264 0000a0e3
	pop      {r4, lr}                 ; 02023268 1040bde8
	bx       lr                       ; 0202326C 1eff2fe1
	.word    0x7FF00000          ; 02023270


Sub_02023274::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02023274, 0x364 bytes
; called from 6 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 02023274 f0402de9
	eor      lr, r1, r3               ; 02023278 03e021e0
	and      lr, lr, #0x80000000      ; 0202327C 02e10ee2
	lsr      ip, r1, #0x14            ; 02023280 21caa0e1
	lsl      r1, r1, #0xb             ; 02023284 8115a0e1
	orr      r1, r1, r0, lsr #21      ; 02023288 a01a81e1
	lsl      r0, r0, #0xb             ; 0202328C 8005a0e1
	lsls     r6, ip, #0x15            ; 02023290 8c6ab0e1
	cmnne    r6, #0x200000            ; 02023294 02067613
	beq      .loc_0202337C            ; 02023298 3700000a
	orr      r1, r1, #0x80000000      ; 0202329C 021181e3
	bic      ip, ip, #0x800           ; 020232A0 02cbcce3
	lsr      r4, r3, #0x14            ; 020232A4 234aa0e1
	lsl      r3, r3, #0xb             ; 020232A8 8335a0e1
	orr      r3, r3, r2, lsr #21      ; 020232AC a23a83e1
	lsl      r2, r2, #0xb             ; 020232B0 8225a0e1
	lsls     r5, r4, #0x15            ; 020232B4 845ab0e1
	cmnne    r5, #0x200000            ; 020232B8 02067513
	beq      .loc_020233C4            ; 020232BC 4000000a
	orr      r3, r3, #0x80000000      ; 020232C0 023183e3
	bic      r4, r4, #0x800           ; 020232C4 024bc4e3
.loc_020232C8:
	add      ip, r4, ip               ; 020232C8 0cc084e0
	umull    r5, r4, r0, r2           ; 020232CC 905284e0
	umull    r7, r6, r0, r3           ; 020232D0 907386e0
	adds     r4, r7, r4               ; 020232D4 044097e0
	adc      r6, r6, #0               ; 020232D8 0060a6e2
	umull    r7, r0, r1, r2           ; 020232DC 917280e0
	adds     r4, r7, r4               ; 020232E0 044097e0
	adcs     r0, r0, r6               ; 020232E4 0600b0e0
	umull    r7, r2, r1, r3           ; 020232E8 917382e0
	adc      r1, r2, #0               ; 020232EC 0010a2e2
	adds     r0, r0, r7               ; 020232F0 070090e0
	adc      r1, r1, #0               ; 020232F4 0010a1e2
	orrs     r4, r4, r5               ; 020232F8 054094e1
	orrne    r0, r0, #1               ; 020232FC 01008013
	cmp      r1, #0                   ; 02023300 000051e3
	blt      .loc_02023314            ; 02023304 020000ba
	sub      ip, ip, #1               ; 02023308 01c04ce2
	adds     r0, r0, r0               ; 0202330C 000090e0
	adc      r1, r1, r1               ; 02023310 0110a1e0
.loc_02023314:
	add      ip, ip, #2               ; 02023314 02c08ce2
	subs     ip, ip, #0x400           ; 02023318 01cb5ce2
	bmi      .loc_020234B0            ; 0202331C 6300004a
	beq      .loc_020234B0            ; 02023320 6200000a
	lsl      r6, ip, #0x14            ; 02023324 0c6aa0e1
	cmn      r6, #0x100000            ; 02023328 010676e3
	bmi      .loc_020235B0            ; 0202332C 9f00004a
	lsls     r2, r0, #0x15            ; 02023330 802ab0e1
	lsr      r0, r0, #0xb             ; 02023334 a005a0e1
	orr      r0, r0, r1, lsl #21      ; 02023338 810a80e1
	add      r1, r1, r1               ; 0202333C 011081e0
	orr      r1, lr, r1, lsr #12      ; 02023340 21168ee1
	orr      r1, r1, ip, lsl #20      ; 02023344 0c1a81e1
	popeq    {r4, r5, r6, r7, lr}     ; 02023348 f040bd08
	bxeq     lr                       ; 0202334C 1eff2f01
	tst      r2, #0x80000000          ; 02023350 020112e3
	popeq    {r4, r5, r6, r7, lr}     ; 02023354 f040bd08
	bxeq     lr                       ; 02023358 1eff2f01
	lsls     r2, r2, #1               ; 0202335C 8220b0e1
	andseq   r2, r0, #1               ; 02023360 01201002
	popeq    {r4, r5, r6, r7, lr}     ; 02023364 f040bd08
	bxeq     lr                       ; 02023368 1eff2f01
	adds     r0, r0, #1               ; 0202336C 010090e2
	adc      r1, r1, #0               ; 02023370 0010a1e2
	pop      {r4, r5, r6, r7, lr}     ; 02023374 f040bde8
	bx       lr                       ; 02023378 1eff2fe1
.loc_0202337C:
	bics     ip, ip, #0x800           ; 0202337C 02cbdce3
	beq      .loc_020233D8            ; 02023380 1400000a
	orrs     r6, r0, r1, lsl #1       ; 02023384 816090e1
	bne      .loc_02023564            ; 02023388 7500001a
	lsr      r4, r3, #0x14            ; 0202338C 234aa0e1
	lsl      r3, r3, #0xb             ; 02023390 8335a0e1
	orr      r3, r3, r2, lsr #21      ; 02023394 a23a83e1
	lsl      r2, r2, #0xb             ; 02023398 8225a0e1
	lsls     r5, r4, #0x15            ; 0202339C 845ab0e1
	beq      .loc_020233B8            ; 020233A0 0400000a
	cmn      r5, #0x200000            ; 020233A4 020675e3
	bne      .loc_02023550            ; 020233A8 6800001a
	orrs     r5, r2, r3, lsl #1       ; 020233AC 835092e1
	beq      .loc_02023550            ; 020233B0 6600000a
	b        .loc_02023564            ; 020233B4 6a0000ea
.loc_020233B8:
	orrs     r5, r3, r2               ; 020233B8 025093e1
	beq      .loc_02023578            ; 020233BC 6d00000a
	b        .loc_02023550            ; 020233C0 620000ea
.loc_020233C4:
	bics     r4, r4, #0x800           ; 020233C4 024bd4e3
	beq      .loc_0202346C            ; 020233C8 2700000a
	orrs     r6, r2, r3, lsl #1       ; 020233CC 836092e1
	bne      .loc_02023564            ; 020233D0 6300001a
	b        .loc_02023550            ; 020233D4 5d0000ea
.loc_020233D8:
	orrs     r6, r0, r1, lsl #1       ; 020233D8 816090e1
	beq      .loc_02023440            ; 020233DC 1700000a
	mov      ip, #1                   ; 020233E0 01c0a0e3
	cmp      r1, #0                   ; 020233E4 000051e3
	bne      .loc_020233FC            ; 020233E8 0300001a
	sub      ip, ip, #0x20            ; 020233EC 20c04ce2
	movs     r1, r0                   ; 020233F0 0010b0e1
	mov      r0, #0                   ; 020233F4 0000a0e3
	bmi      .loc_02023418            ; 020233F8 0600004a
.loc_020233FC:
	clz      r6, r1                   ; 020233FC 116f6fe1
	lsls     r1, r1, r6               ; 02023400 1116b0e1
	rsb      r6, r6, #0x20            ; 02023404 206066e2
	orr      r1, r1, r0, lsr r6       ; 02023408 301681e1
	rsb      r6, r6, #0x20            ; 0202340C 206066e2
	lsl      r0, r0, r6               ; 02023410 1006a0e1
	sub      ip, ip, r6               ; 02023414 06c04ce0
.loc_02023418:
	lsr      r4, r3, #0x14            ; 02023418 234aa0e1
	lsl      r3, r3, #0xb             ; 0202341C 8335a0e1
	orr      r3, r3, r2, lsr #21      ; 02023420 a23a83e1
	lsl      r2, r2, #0xb             ; 02023424 8225a0e1
	lsls     r5, r4, #0x15            ; 02023428 845ab0e1
	cmnne    r5, #0x200000            ; 0202342C 02067513
	beq      .loc_020233C4            ; 02023430 e3ffff0a
	orr      r3, r3, #0x80000000      ; 02023434 023183e3
	bic      r4, r4, #0x800           ; 02023438 024bc4e3
	b        .loc_020232C8            ; 0202343C a1ffffea
.loc_02023440:
	lsr      r4, r3, #0x14            ; 02023440 234aa0e1
	lsl      r3, r3, #0xb             ; 02023444 8335a0e1
	orr      r3, r3, r2, lsr #21      ; 02023448 a23a83e1
	lsl      r2, r2, #0xb             ; 0202344C 8225a0e1
	lsls     r5, r4, #0x15            ; 02023450 845ab0e1
	beq      .loc_020235C4            ; 02023454 5a00000a
	cmn      r5, #0x200000            ; 02023458 020675e3
	bne      .loc_020235C4            ; 0202345C 5800001a
	orrs     r6, r2, r3, lsl #1       ; 02023460 836092e1
	beq      .loc_02023578            ; 02023464 4300000a
	b        .loc_02023564            ; 02023468 3d0000ea
.loc_0202346C:
	orrs     r5, r2, r3, lsl #1       ; 0202346C 835092e1
	beq      .loc_020235C4            ; 02023470 5300000a
	mov      r4, #1                   ; 02023474 0140a0e3
	cmp      r3, #0                   ; 02023478 000053e3
	bne      .loc_02023490            ; 0202347C 0300001a
	sub      r4, r4, #0x20            ; 02023480 204044e2
	movs     r3, r2                   ; 02023484 0230b0e1
	mov      r2, #0                   ; 02023488 0020a0e3
	bmi      .loc_020232C8            ; 0202348C 8dffff4a
.loc_02023490:
	clz      r6, r3                   ; 02023490 136f6fe1
	lsls     r3, r3, r6               ; 02023494 1336b0e1
	rsb      r6, r6, #0x20            ; 02023498 206066e2
	orr      r3, r3, r2, lsr r6       ; 0202349C 323683e1
	rsb      r6, r6, #0x20            ; 020234A0 206066e2
	lsl      r2, r2, r6               ; 020234A4 1226a0e1
	sub      r4, r4, r6               ; 020234A8 064044e0
	b        .loc_020232C8            ; 020234AC 85ffffea
.loc_020234B0:
	cmn      ip, #0x34                ; 020234B0 34007ce3
	beq      .loc_02023548            ; 020234B4 2300000a
	bmi      .loc_020235A0            ; 020234B8 3800004a
	mov      r2, r1                   ; 020234BC 0120a0e1
	mov      r3, r0                   ; 020234C0 0030a0e1
	add      r4, ip, #0x34            ; 020234C4 34408ce2
	cmp      r4, #0x20                ; 020234C8 200054e3
	movge    r2, r3                   ; 020234CC 0320a0a1
	movge    r3, #0                   ; 020234D0 0030a0a3
	subge    r4, r4, #0x20            ; 020234D4 204044a2
	rsb      r5, r4, #0x20            ; 020234D8 205064e2
	lsl      r2, r2, r4               ; 020234DC 1224a0e1
	orr      r2, r2, r3, lsr r5       ; 020234E0 332582e1
	lsls     r3, r3, r4               ; 020234E4 1334b0e1
	orrne    r2, r2, #1               ; 020234E8 01208213
	rsb      ip, ip, #0xc             ; 020234EC 0cc06ce2
	cmp      ip, #0x20                ; 020234F0 20005ce3
	movge    r0, r1                   ; 020234F4 0100a0a1
	movge    r1, #0                   ; 020234F8 0010a0a3
	subge    ip, ip, #0x20            ; 020234FC 20c04ca2
	rsb      r4, ip, #0x20            ; 02023500 20406ce2
	lsr      r0, r0, ip               ; 02023504 300ca0e1
	orr      r0, r0, r1, lsl r4       ; 02023508 110480e1
	orr      r1, lr, r1, lsr ip       ; 0202350C 311c8ee1
	cmp      r2, #0                   ; 02023510 000052e3
	popeq    {r4, r5, r6, r7, lr}     ; 02023514 f040bd08
	bxeq     lr                       ; 02023518 1eff2f01
	tst      r2, #0x80000000          ; 0202351C 020112e3
	popeq    {r4, r5, r6, r7, lr}     ; 02023520 f040bd08
	bxeq     lr                       ; 02023524 1eff2f01
	lsls     r2, r2, #1               ; 02023528 8220b0e1
	andseq   r2, r0, #1               ; 0202352C 01201002
	popeq    {r4, r5, r6, r7, lr}     ; 02023530 f040bd08
	bxeq     lr                       ; 02023534 1eff2f01
	adds     r0, r0, #1               ; 02023538 010090e2
	adc      r1, r1, #0               ; 0202353C 0010a1e2
	pop      {r4, r5, r6, r7, lr}     ; 02023540 f040bde8
	bx       lr                       ; 02023544 1eff2fe1
.loc_02023548:
	orr      r0, r0, r1, lsl #1       ; 02023548 810080e1
	b        .loc_02023588            ; 0202354C 0d0000ea
.loc_02023550:
	ldr      r1, [pc, #0x7c]          ; 02023550 7c109fe5
	orr      r1, lr, r1               ; 02023554 01108ee1
	mov      r0, #0                   ; 02023558 0000a0e3
	pop      {r4, r5, r6, r7, lr}     ; 0202355C f040bde8
	bx       lr                       ; 02023560 1eff2fe1
.loc_02023564:
	mov      r1, r3                   ; 02023564 0310a0e1
	mvn      r0, #0                   ; 02023568 0000e0e3
	bic      r1, r0, #0x80000000      ; 0202356C 0211c0e3
	pop      {r4, r5, r6, r7, lr}     ; 02023570 f040bde8
	bx       lr                       ; 02023574 1eff2fe1
.loc_02023578:
	mvn      r0, #0                   ; 02023578 0000e0e3
	bic      r1, r0, #0x80000000      ; 0202357C 0211c0e3
	pop      {r4, r5, r6, r7, lr}     ; 02023580 f040bde8
	bx       lr                       ; 02023584 1eff2fe1
.loc_02023588:
	movs     r2, r0                   ; 02023588 0020b0e1
	mov      r1, lr                   ; 0202358C 0e10a0e1
	mov      r0, #0                   ; 02023590 0000a0e3
	addne    r0, r0, #1               ; 02023594 01008012
	pop      {r4, r5, r6, r7, lr}     ; 02023598 f040bde8
	bx       lr                       ; 0202359C 1eff2fe1
.loc_020235A0:
	mov      r1, lr                   ; 020235A0 0e10a0e1
	mov      r0, #0                   ; 020235A4 0000a0e3
	pop      {r4, r5, r6, r7, lr}     ; 020235A8 f040bde8
	bx       lr                       ; 020235AC 1eff2fe1
.loc_020235B0:
	ldr      r1, [pc, #0x1c]          ; 020235B0 1c109fe5
	orr      r1, lr, r1               ; 020235B4 01108ee1
	mov      r0, #0                   ; 020235B8 0000a0e3
	pop      {r4, r5, r6, r7, lr}     ; 020235BC f040bde8
	bx       lr                       ; 020235C0 1eff2fe1
.loc_020235C4:
	mov      r1, lr                   ; 020235C4 0e10a0e1
	mov      r0, #0                   ; 020235C8 0000a0e3
	pop      {r4, r5, r6, r7, lr}     ; 020235CC f040bde8
	bx       lr                       ; 020235D0 1eff2fe1
	.word    0x7FF00000          ; 020235D4


DoubleToFloat::
; Leaf function (calls nothing)
; arm at 0x020235D8, 0x104 bytes
; called from 3 known site(s)
	.arm
	and      r2, r1, #0x80000000      ; 020235D8 022101e2
	lsr      ip, r1, #0x14            ; 020235DC 21caa0e1
	bics     ip, ip, #0x800           ; 020235E0 02cbdce3
	beq      .loc_02023650            ; 020235E4 1900000a
	lsl      r3, ip, #0x15            ; 020235E8 8c3aa0e1
	cmn      r3, #0x200000            ; 020235EC 020673e3
	bhs      .loc_02023634            ; 020235F0 0f00002a
	subs     ip, ip, #0x380           ; 020235F4 0ecd5ce2
	bls      .loc_02023660            ; 020235F8 1800009a
	cmp      ip, #0xff                ; 020235FC ff005ce3
	bge      .loc_020236D0            ; 02023600 320000aa
	lsl      r1, r1, #0xc             ; 02023604 0116a0e1
	orr      r3, r2, r1, lsr #9       ; 02023608 a13482e1
	orr      r3, r3, r0, lsr #29      ; 0202360C a03e83e1
	lsls     r1, r0, #3               ; 02023610 8011b0e1
	orr      r0, r3, ip, lsl #23      ; 02023614 8c0b83e1
	bxeq     lr                       ; 02023618 1eff2f01
	tst      r1, #0x80000000          ; 0202361C 020111e3
	bxeq     lr                       ; 02023620 1eff2f01
	lsls     r1, r1, #1               ; 02023624 8110b0e1
	andseq   r1, r0, #1               ; 02023628 01101002
	addne    r0, r0, #1               ; 0202362C 01008012
	bx       lr                       ; 02023630 1eff2fe1
.loc_02023634:
	orrs     r3, r0, r1, lsl #12      ; 02023634 013690e1
	bne      .loc_02023648            ; 02023638 0200001a
	mov      r0, #0xff000000          ; 0202363C ff04a0e3
	orr      r0, r2, r0, lsr #1       ; 02023640 a00082e1
	bx       lr                       ; 02023644 1eff2fe1
.loc_02023648:
	mvn      r0, #0x80000000          ; 02023648 0201e0e3
	bx       lr                       ; 0202364C 1eff2fe1
.loc_02023650:
	orrs     r3, r0, r1, lsl #12      ; 02023650 013690e1
	bne      .loc_020236C8            ; 02023654 1b00001a
	mov      r0, r2                   ; 02023658 0200a0e1
	bx       lr                       ; 0202365C 1eff2fe1
.loc_02023660:
	cmn      ip, #0x17                ; 02023660 17007ce3
	beq      .loc_020236B4            ; 02023664 1200000a
	bmi      .loc_020236C8            ; 02023668 1600004a
	lsl      r1, r1, #0xb             ; 0202366C 8115a0e1
	orr      r1, r1, #0x80000000      ; 02023670 021181e3
	lsr      r3, r1, #8               ; 02023674 2134a0e1
	orr      r3, r3, r0, lsr #29      ; 02023678 a03e83e1
	rsb      ip, ip, #1               ; 0202367C 01c06ce2
	lsls     r1, r0, #3               ; 02023680 8011b0e1
	orr      r0, r2, r3, lsr ip       ; 02023684 330c82e1
	rsb      ip, ip, #0x20            ; 02023688 20c06ce2
	lsl      r3, r3, ip               ; 0202368C 133ca0e1
	orrne    r3, r3, #1               ; 02023690 01308313
	movs     r1, r3                   ; 02023694 0310b0e1
	bxeq     lr                       ; 02023698 1eff2f01
	tst      r1, #0x80000000          ; 0202369C 020111e3
	bxeq     lr                       ; 020236A0 1eff2f01
	lsls     r1, r1, #1               ; 020236A4 8110b0e1
	andseq   r1, r0, #1               ; 020236A8 01101002
	addne    r0, r0, #1               ; 020236AC 01008012
	bx       lr                       ; 020236B0 1eff2fe1
.loc_020236B4:
	orr      r0, r0, r1, lsl #12      ; 020236B4 010680e1
	movs     r1, r0                   ; 020236B8 0010b0e1
	mov      r0, r2                   ; 020236BC 0200a0e1
	addne    r0, r0, #1               ; 020236C0 01008012
	bx       lr                       ; 020236C4 1eff2fe1
.loc_020236C8:
	mov      r0, r2                   ; 020236C8 0200a0e1
	bx       lr                       ; 020236CC 1eff2fe1
.loc_020236D0:
	mov      r0, #0xff000000          ; 020236D0 ff04a0e3
	orr      r0, r2, r0, lsr #1       ; 020236D4 a00082e1
	bx       lr                       ; 020236D8 1eff2fe1


Sub_020236DC::
; Leaf function (calls nothing)
; arm at 0x020236DC, 0x40 bytes
; called from 3 known site(s)
	.arm
	ands     r2, r0, #0x80000000      ; 020236DC 022110e2
	rsbmi    r0, r0, #0               ; 020236E0 00006042
	cmp      r0, #0                   ; 020236E4 000050e3
	mov      r1, #0                   ; 020236E8 0010a0e3
	bxeq     lr                       ; 020236EC 1eff2f01
	mov      r3, #0x400               ; 020236F0 013ba0e3
	add      r3, r3, #0x1e            ; 020236F4 1e3083e2
	clz      ip, r0                   ; 020236F8 10cf6fe1
	lsls     r0, r0, ip               ; 020236FC 100cb0e1
	sub      r3, r3, ip               ; 02023700 0c3043e0
	movs     r1, r0                   ; 02023704 0010b0e1
	lsl      r0, r1, #0x15            ; 02023708 810aa0e1
	add      r1, r1, r1               ; 0202370C 011081e0
	orr      r1, r2, r1, lsr #12      ; 02023710 211682e1
	orr      r1, r1, r3, lsl #20      ; 02023714 031a81e1
	bx       lr                       ; 02023718 1eff2fe1


FloatSub_0202371C::
; Leaf function (calls nothing)
; arm at 0x0202371C, 0x3C bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0                   ; 0202371C 000050e3
	mov      r1, #0                   ; 02023720 0010a0e3
	bxeq     lr                       ; 02023724 1eff2f01
	mov      r3, #0x400               ; 02023728 013ba0e3
	add      r3, r3, #0x1e            ; 0202372C 1e3083e2
	bmi      .loc_02023740            ; 02023730 0200004a
	clz      ip, r0                   ; 02023734 10cf6fe1
	lsls     r0, r0, ip               ; 02023738 100cb0e1
	sub      r3, r3, ip               ; 0202373C 0c3043e0
.loc_02023740:
	mov      r1, r0                   ; 02023740 0010a0e1
	lsl      r0, r1, #0x15            ; 02023744 810aa0e1
	add      r1, r1, r1               ; 02023748 011081e0
	lsr      r1, r1, #0xc             ; 0202374C 2116a0e1
	orr      r1, r1, r3, lsl #20      ; 02023750 031a81e1
	bx       lr                       ; 02023754 1eff2fe1


Sub_02023758::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02023758, 0x98 bytes
; called from 2 known site(s)
	.arm
	mov      ip, #0x200000            ; 02023758 02c6a0e3
	cmn      ip, r1, lsl #1           ; 0202375C 81007ce1
	bhs      .loc_020237CC            ; 02023760 1900002a
	cmn      ip, r3, lsl #1           ; 02023764 83007ce1
	bhs      .loc_020237E0            ; 02023768 1c00002a
.loc_0202376C:
	orrs     ip, r3, r1               ; 0202376C 01c093e1
	bmi      .loc_0202379C            ; 02023770 0900004a
	cmp      r1, r3                   ; 02023774 030051e1
	cmpeq    r0, r2                   ; 02023778 02005001
	movhi    r0, #1                   ; 0202377C 0100a083
	movls    r0, #0                   ; 02023780 0000a093
	bx       lr                       ; 02023784 1eff2fe1
.loc_02023788:
	mov      r0, #0                   ; 02023788 0000a0e3
	mrs      ip, apsr                 ; 0202378C 00c00fe1
	bic      ip, ip, #0x20000000      ; 02023790 02c2cce3
	msr      apsr_nzcvq, ip           ; 02023794 0cf028e1
	bx       lr                       ; 02023798 1eff2fe1
.loc_0202379C:
	orr      ip, r0, ip, lsl #1       ; 0202379C 8cc080e1
	orrs     ip, ip, r2               ; 020237A0 02c09ce1
	moveq    r0, #0                   ; 020237A4 0000a003
	mrs      ip, apsr                 ; 020237A8 00c00fe1
	bic      ip, ip, #0x20000000      ; 020237AC 02c2cce3
	msr      apsr_nzcvq, ip           ; 020237B0 0cf028e1
	bxeq     lr                       ; 020237B4 1eff2f01
	cmp      r3, r1                   ; 020237B8 010053e1
	cmpeq    r2, r0                   ; 020237BC 00005201
	movhi    r0, #1                   ; 020237C0 0100a083
	movls    r0, #0                   ; 020237C4 0000a093
	bx       lr                       ; 020237C8 1eff2fe1
.loc_020237CC:
	bne      .loc_02023788            ; 020237CC edffff1a
	cmp      r0, #0                   ; 020237D0 000050e3
	bhi      .loc_02023788            ; 020237D4 ebffff8a
	cmn      ip, r3, lsl #1           ; 020237D8 83007ce1
	blo      .loc_0202376C            ; 020237DC e2ffff3a
.loc_020237E0:
	bne      .loc_02023788            ; 020237E0 e8ffff1a
	cmp      r2, #0                   ; 020237E4 000052e3
	bhi      .loc_02023788            ; 020237E8 e6ffff8a
	b        .loc_0202376C            ; 020237EC deffffea


Sub_020237F0::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020237F0, 0xA4 bytes
; called from 1 known site(s)
	.arm
	mov      ip, #0x200000            ; 020237F0 02c6a0e3
	cmn      ip, r1, lsl #1           ; 020237F4 81007ce1
	bhs      .loc_02023870            ; 020237F8 1c00002a
	cmn      ip, r3, lsl #1           ; 020237FC 83007ce1
	bhs      .loc_02023884            ; 02023800 1f00002a
.loc_02023804:
	orrs     ip, r3, r1               ; 02023804 01c093e1
	bmi      .loc_02023838            ; 02023808 0a00004a
	cmp      r1, r3                   ; 0202380C 030051e1
	cmpeq    r0, r2                   ; 02023810 02005001
	movls    r0, #1                   ; 02023814 0100a093
	movhi    r0, #0                   ; 02023818 0000a083
	bx       lr                       ; 0202381C 1eff2fe1
.loc_02023820:
	mov      r0, #0                   ; 02023820 0000a0e3
	mrs      ip, apsr                 ; 02023824 00c00fe1
	bic      ip, ip, #0x40000000      ; 02023828 01c1cce3
	orr      ip, ip, #0x20000000      ; 0202382C 02c28ce3
	msr      apsr_nzcvq, ip           ; 02023830 0cf028e1
	bx       lr                       ; 02023834 1eff2fe1
.loc_02023838:
	orr      ip, r0, ip, lsl #1       ; 02023838 8cc080e1
	orrs     ip, ip, r2               ; 0202383C 02c09ce1
	moveq    r0, #1                   ; 02023840 0100a003
	bne      .loc_0202385C            ; 02023844 0400001a
	mrs      ip, apsr                 ; 02023848 00c00fe1
	bic      ip, ip, #0x20000000      ; 0202384C 02c2cce3
	orr      ip, ip, #0x40000000      ; 02023850 01c18ce3
	msr      apsr_nzcvq, ip           ; 02023854 0cf028e1
	bxeq     lr                       ; 02023858 1eff2f01
.loc_0202385C:
	cmp      r3, r1                   ; 0202385C 010053e1
	cmpeq    r2, r0                   ; 02023860 00005201
	movls    r0, #1                   ; 02023864 0100a093
	movhi    r0, #0                   ; 02023868 0000a083
	bx       lr                       ; 0202386C 1eff2fe1
.loc_02023870:
	bne      .loc_02023820            ; 02023870 eaffff1a
	cmp      r0, #0                   ; 02023874 000050e3
	bhi      .loc_02023820            ; 02023878 e8ffff8a
	cmn      ip, r3, lsl #1           ; 0202387C 83007ce1
	blo      .loc_02023804            ; 02023880 dfffff3a
.loc_02023884:
	bne      .loc_02023820            ; 02023884 e5ffff1a
	cmp      r2, #0                   ; 02023888 000052e3
	bhi      .loc_02023820            ; 0202388C e3ffff8a
	b        .loc_02023804            ; 02023890 dbffffea


FloatSub_02023894::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02023894, 0x9C bytes
; called from 2 known site(s)
	.arm
	mov      ip, #0x200000            ; 02023894 02c6a0e3
	cmn      ip, r1, lsl #1           ; 02023898 81007ce1
	bhs      .loc_0202390C            ; 0202389C 1a00002a
	cmn      ip, r3, lsl #1           ; 020238A0 83007ce1
	bhs      .loc_02023920            ; 020238A4 1d00002a
.loc_020238A8:
	orrs     ip, r3, r1               ; 020238A8 01c093e1
	bmi      .loc_020238D8            ; 020238AC 0900004a
	cmp      r1, r3                   ; 020238B0 030051e1
	cmpeq    r0, r2                   ; 020238B4 02005001
	movlo    r0, #1                   ; 020238B8 0100a033
	movhs    r0, #0                   ; 020238BC 0000a023
	bx       lr                       ; 020238C0 1eff2fe1
.loc_020238C4:
	mov      r0, #0                   ; 020238C4 0000a0e3
	mrs      ip, apsr                 ; 020238C8 00c00fe1
	orr      ip, ip, #0x20000000      ; 020238CC 02c28ce3
	msr      apsr_nzcvq, ip           ; 020238D0 0cf028e1
	bx       lr                       ; 020238D4 1eff2fe1
.loc_020238D8:
	orr      ip, r0, ip, lsl #1       ; 020238D8 8cc080e1
	orrs     ip, ip, r2               ; 020238DC 02c09ce1
	moveq    r0, #0                   ; 020238E0 0000a003
	bne      .loc_020238F8            ; 020238E4 0300001a
	mrs      ip, apsr                 ; 020238E8 00c00fe1
	orr      ip, ip, #0x20000000      ; 020238EC 02c28ce3
	msr      apsr_nzcvq, ip           ; 020238F0 0cf028e1
	bxeq     lr                       ; 020238F4 1eff2f01
.loc_020238F8:
	cmp      r3, r1                   ; 020238F8 010053e1
	cmpeq    r2, r0                   ; 020238FC 00005201
	movlo    r0, #1                   ; 02023900 0100a033
	movhs    r0, #0                   ; 02023904 0000a023
	bx       lr                       ; 02023908 1eff2fe1
.loc_0202390C:
	bne      .loc_020238C4            ; 0202390C ecffff1a
	cmp      r0, #0                   ; 02023910 000050e3
	bhi      .loc_020238C4            ; 02023914 eaffff8a
	cmn      ip, r3, lsl #1           ; 02023918 83007ce1
	blo      .loc_020238A8            ; 0202391C e1ffff3a
.loc_02023920:
	bne      .loc_020238C4            ; 02023920 e7ffff1a
	cmp      r2, #0                   ; 02023924 000052e3
	bhi      .loc_020238C4            ; 02023928 e5ffff8a
	b        .loc_020238A8            ; 0202392C ddffffea


Sub_02023930::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02023930, 0x8C bytes
; called from 3 known site(s)
	.arm
	mov      ip, #0x200000            ; 02023930 02c6a0e3
	cmn      ip, r1, lsl #1           ; 02023934 81007ce1
	bhs      .loc_02023998            ; 02023938 1600002a
	cmn      ip, r3, lsl #1           ; 0202393C 83007ce1
	bhs      .loc_020239AC            ; 02023940 1900002a
.loc_02023944:
	orrs     ip, r3, r1               ; 02023944 01c093e1
	bmi      .loc_02023974            ; 02023948 0900004a
	cmp      r1, r3                   ; 0202394C 030051e1
	cmpeq    r0, r2                   ; 02023950 02005001
	moveq    r0, #1                   ; 02023954 0100a003
	movne    r0, #0                   ; 02023958 0000a013
	bx       lr                       ; 0202395C 1eff2fe1
.loc_02023960:
	mov      r0, #0                   ; 02023960 0000a0e3
	mrs      ip, apsr                 ; 02023964 00c00fe1
	bic      ip, ip, #0x40000000      ; 02023968 01c1cce3
	msr      apsr_nzcvq, ip           ; 0202396C 0cf028e1
	bx       lr                       ; 02023970 1eff2fe1
.loc_02023974:
	orr      ip, r0, ip, lsl #1       ; 02023974 8cc080e1
	orrs     ip, ip, r2               ; 02023978 02c09ce1
	moveq    r0, #1                   ; 0202397C 0100a003
	bxeq     lr                       ; 02023980 1eff2f01
	cmp      r3, r1                   ; 02023984 010053e1
	cmpeq    r2, r0                   ; 02023988 00005201
	moveq    r0, #1                   ; 0202398C 0100a003
	movne    r0, #0                   ; 02023990 0000a013
	bx       lr                       ; 02023994 1eff2fe1
.loc_02023998:
	bne      .loc_02023960            ; 02023998 f0ffff1a
	cmp      r0, #0                   ; 0202399C 000050e3
	bhi      .loc_02023960            ; 020239A0 eeffff8a
	cmn      ip, r3, lsl #1           ; 020239A4 83007ce1
	blo      .loc_02023944            ; 020239A8 e5ffff3a
.loc_020239AC:
	bne      .loc_02023960            ; 020239AC ebffff1a
	cmp      r2, #0                   ; 020239B0 000052e3
	bhi      .loc_02023960            ; 020239B4 e9ffff8a
	b        .loc_02023944            ; 020239B8 e1ffffea


FloatSub_020239BC::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020239BC, 0x8C bytes
; called from 2 known site(s)
	.arm
	mov      ip, #0x200000            ; 020239BC 02c6a0e3
	cmn      ip, r1, lsl #1           ; 020239C0 81007ce1
	bhs      .loc_02023A24            ; 020239C4 1600002a
	cmn      ip, r3, lsl #1           ; 020239C8 83007ce1
	bhs      .loc_02023A38            ; 020239CC 1900002a
.loc_020239D0:
	orrs     ip, r3, r1               ; 020239D0 01c093e1
	bmi      .loc_02023A00            ; 020239D4 0900004a
	cmp      r1, r3                   ; 020239D8 030051e1
	cmpeq    r0, r2                   ; 020239DC 02005001
	movne    r0, #1                   ; 020239E0 0100a013
	moveq    r0, #0                   ; 020239E4 0000a003
	bx       lr                       ; 020239E8 1eff2fe1
.loc_020239EC:
	mov      r0, #1                   ; 020239EC 0100a0e3
	mrs      ip, apsr                 ; 020239F0 00c00fe1
	bic      ip, ip, #0x40000000      ; 020239F4 01c1cce3
	msr      apsr_nzcvq, ip           ; 020239F8 0cf028e1
	bx       lr                       ; 020239FC 1eff2fe1
.loc_02023A00:
	orr      ip, r0, ip, lsl #1       ; 02023A00 8cc080e1
	orrs     ip, ip, r2               ; 02023A04 02c09ce1
	moveq    r0, #0                   ; 02023A08 0000a003
	bxeq     lr                       ; 02023A0C 1eff2f01
	cmp      r3, r1                   ; 02023A10 010053e1
	cmpeq    r2, r0                   ; 02023A14 00005201
	movne    r0, #1                   ; 02023A18 0100a013
	moveq    r0, #0                   ; 02023A1C 0000a003
	bx       lr                       ; 02023A20 1eff2fe1
.loc_02023A24:
	bne      .loc_020239EC            ; 02023A24 f0ffff1a
	cmp      r0, #0                   ; 02023A28 000050e3
	bhi      .loc_020239EC            ; 02023A2C eeffff8a
	cmn      ip, r3, lsl #1           ; 02023A30 83007ce1
	blo      .loc_020239D0            ; 02023A34 e5ffff3a
.loc_02023A38:
	bne      .loc_020239EC            ; 02023A38 ebffff1a
	cmp      r2, #0                   ; 02023A3C 000052e3
	bhi      .loc_020239EC            ; 02023A40 e9ffff8a
	b        .loc_020239D0            ; 02023A44 e1ffffea


FloatGe::
; Leaf function (calls nothing)
; arm at 0x02023A48, 0x5C bytes
; called from 0 known site(s)
	.arm
	mov      r3, #0xff000000          ; 02023A48 ff34a0e3
	cmp      r3, r0, lsl #1           ; 02023A4C 800053e1
	cmphs    r3, r1, lsl #1           ; 02023A50 81005321
	blo      .loc_02023A90            ; 02023A54 0d00003a
	cmp      r0, #0                   ; 02023A58 000050e3
	bicmi    r0, r0, #0x80000000      ; 02023A5C 0201c043
	rsbmi    r0, r0, #0               ; 02023A60 00006042
	cmp      r1, #0                   ; 02023A64 000051e3
	bicmi    r1, r1, #0x80000000      ; 02023A68 0211c143
	rsbmi    r1, r1, #0               ; 02023A6C 00106142
	cmp      r0, r1                   ; 02023A70 010050e1
	movge    r0, #1                   ; 02023A74 0100a0a3
	movlt    r0, #0                   ; 02023A78 0000a0b3
	mrs      ip, apsr                 ; 02023A7C 00c00fe1
	biclt    ip, ip, #0x20000000      ; 02023A80 02c2ccb3
	orrge    ip, ip, #0x20000000      ; 02023A84 02c28ca3
	msr      apsr_nzcvq, ip           ; 02023A88 0cf028e1
	bx       lr                       ; 02023A8C 1eff2fe1
.loc_02023A90:
	mov      r0, #0                   ; 02023A90 0000a0e3
	mrs      ip, apsr                 ; 02023A94 00c00fe1
	bic      ip, ip, #0x20000000      ; 02023A98 02c2cce3
	msr      apsr_nzcvq, ip           ; 02023A9C 0cf028e1
	bx       lr                       ; 02023AA0 1eff2fe1


FloatGt::
; Leaf function (calls nothing)
; arm at 0x02023AA4, 0x5C bytes
; called from 4 known site(s)
	.arm
	mov      r3, #0xff000000          ; 02023AA4 ff34a0e3
	cmp      r3, r0, lsl #1           ; 02023AA8 800053e1
	cmphs    r3, r1, lsl #1           ; 02023AAC 81005321
	blo      .loc_02023AEC            ; 02023AB0 0d00003a
	cmp      r0, #0                   ; 02023AB4 000050e3
	bicmi    r0, r0, #0x80000000      ; 02023AB8 0201c043
	rsbmi    r0, r0, #0               ; 02023ABC 00006042
	cmp      r1, #0                   ; 02023AC0 000051e3
	bicmi    r1, r1, #0x80000000      ; 02023AC4 0211c143
	rsbmi    r1, r1, #0               ; 02023AC8 00106142
	cmp      r0, r1                   ; 02023ACC 010050e1
	movgt    r0, #1                   ; 02023AD0 0100a0c3
	movle    r0, #0                   ; 02023AD4 0000a0d3
	mrs      ip, apsr                 ; 02023AD8 00c00fe1
	bicle    ip, ip, #0x20000000      ; 02023ADC 02c2ccd3
	orrgt    ip, ip, #0x20000000      ; 02023AE0 02c28cc3
	msr      apsr_nzcvq, ip           ; 02023AE4 0cf028e1
	bx       lr                       ; 02023AE8 1eff2fe1
.loc_02023AEC:
	mov      r0, #0                   ; 02023AEC 0000a0e3
	mrs      ip, apsr                 ; 02023AF0 00c00fe1
	bic      ip, ip, #0x20000000      ; 02023AF4 02c2cce3
	msr      apsr_nzcvq, ip           ; 02023AF8 0cf028e1
	bx       lr                       ; 02023AFC 1eff2fe1


FloatLe::
; Leaf function (calls nothing)
; arm at 0x02023B00, 0x68 bytes
; called from 0 known site(s)
	.arm
	mov      r3, #0xff000000          ; 02023B00 ff34a0e3
	cmp      r3, r0, lsl #1           ; 02023B04 800053e1
	cmphs    r3, r1, lsl #1           ; 02023B08 81005321
	blo      .loc_02023B50            ; 02023B0C 0f00003a
	cmp      r0, #0                   ; 02023B10 000050e3
	bicmi    r0, r0, #0x80000000      ; 02023B14 0201c043
	rsbmi    r0, r0, #0               ; 02023B18 00006042
	cmp      r1, #0                   ; 02023B1C 000051e3
	bicmi    r1, r1, #0x80000000      ; 02023B20 0211c143
	rsbmi    r1, r1, #0               ; 02023B24 00106142
	cmp      r0, r1                   ; 02023B28 010050e1
	movle    r0, #1                   ; 02023B2C 0100a0d3
	movgt    r0, #0                   ; 02023B30 0000a0c3
	mrs      ip, apsr                 ; 02023B34 00c00fe1
	orrgt    ip, ip, #0x20000000      ; 02023B38 02c28cc3
	bicgt    ip, ip, #0x40000000      ; 02023B3C 01c1ccc3
	bicle    ip, ip, #0x20000000      ; 02023B40 02c2ccd3
	orrle    ip, ip, #0x40000000      ; 02023B44 01c18cd3
	msr      apsr_nzcvq, ip           ; 02023B48 0cf028e1
	bx       lr                       ; 02023B4C 1eff2fe1
.loc_02023B50:
	mov      r0, #0                   ; 02023B50 0000a0e3
	mrs      ip, apsr                 ; 02023B54 00c00fe1
	bic      ip, ip, #0x40000000      ; 02023B58 01c1cce3
	orr      ip, ip, #0x20000000      ; 02023B5C 02c28ce3
	msr      apsr_nzcvq, ip           ; 02023B60 0cf028e1
	bx       lr                       ; 02023B64 1eff2fe1


FloatLt::
; Leaf function (calls nothing)
; arm at 0x02023B68, 0x5C bytes
; called from 2 known site(s)
	.arm
	mov      r3, #0xff000000          ; 02023B68 ff34a0e3
	cmp      r3, r0, lsl #1           ; 02023B6C 800053e1
	cmphs    r3, r1, lsl #1           ; 02023B70 81005321
	blo      .loc_02023BB0            ; 02023B74 0d00003a
	cmp      r0, #0                   ; 02023B78 000050e3
	bicmi    r0, r0, #0x80000000      ; 02023B7C 0201c043
	rsbmi    r0, r0, #0               ; 02023B80 00006042
	cmp      r1, #0                   ; 02023B84 000051e3
	bicmi    r1, r1, #0x80000000      ; 02023B88 0211c143
	rsbmi    r1, r1, #0               ; 02023B8C 00106142
	cmp      r0, r1                   ; 02023B90 010050e1
	movlt    r0, #1                   ; 02023B94 0100a0b3
	movge    r0, #0                   ; 02023B98 0000a0a3
	mrs      ip, apsr                 ; 02023B9C 00c00fe1
	orrge    ip, ip, #0x20000000      ; 02023BA0 02c28ca3
	biclt    ip, ip, #0x20000000      ; 02023BA4 02c2ccb3
	msr      apsr_nzcvq, ip           ; 02023BA8 0cf028e1
	bx       lr                       ; 02023BAC 1eff2fe1
.loc_02023BB0:
	mov      r0, #0                   ; 02023BB0 0000a0e3
	mrs      ip, apsr                 ; 02023BB4 00c00fe1
	orr      ip, ip, #0x20000000      ; 02023BB8 02c28ce3
	msr      apsr_nzcvq, ip           ; 02023BBC 0cf028e1
	bx       lr                       ; 02023BC0 1eff2fe1


FloatEq::
; Leaf function (calls nothing)
; arm at 0x02023BC4, 0x68 bytes
; called from 0 known site(s)
	.arm
	mov      r3, #0xff000000          ; 02023BC4 ff34a0e3
	cmp      r3, r0, lsl #1           ; 02023BC8 800053e1
	blo      .loc_02023C18            ; 02023BCC 1100003a
	cmp      r3, r1, lsl #1           ; 02023BD0 810053e1
	blo      .loc_02023C18            ; 02023BD4 0f00003a
	orr      r3, r0, r1               ; 02023BD8 013080e1
	lsls     r3, r3, #1               ; 02023BDC 8330b0e1
	moveq    r0, #1                   ; 02023BE0 0100a003
	bne      .loc_02023BF8            ; 02023BE4 0300001a
	mrs      ip, apsr                 ; 02023BE8 00c00fe1
	orr      ip, ip, #0x40000000      ; 02023BEC 01c18ce3
	msr      apsr_nzcvq, ip           ; 02023BF0 0cf028e1
	bx       lr                       ; 02023BF4 1eff2fe1
.loc_02023BF8:
	cmp      r0, r1                   ; 02023BF8 010050e1
	moveq    r0, #1                   ; 02023BFC 0100a003
	movne    r0, #0                   ; 02023C00 0000a013
	mrs      ip, apsr                 ; 02023C04 00c00fe1
	orreq    ip, ip, #0x40000000      ; 02023C08 01c18c03
	bicne    ip, ip, #0x40000000      ; 02023C0C 01c1cc13
	msr      apsr_nzcvq, ip           ; 02023C10 0cf028e1
	bx       lr                       ; 02023C14 1eff2fe1
.loc_02023C18:
	mov      r0, #0                   ; 02023C18 0000a0e3
	mrs      ip, apsr                 ; 02023C1C 00c00fe1
	bic      ip, ip, #0x40000000      ; 02023C20 01c1cce3
	msr      apsr_nzcvq, ip           ; 02023C24 0cf028e1
	bx       lr                       ; 02023C28 1eff2fe1


FloatToDouble::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02023C2C, 0x84 bytes, class: strlen
; called from 3 known site(s)
	.arm
	and      r2, r0, #0x80000000      ; 02023C2C 022100e2
	lsr      ip, r0, #0x17            ; 02023C30 a0cba0e1
	lsl      r3, r0, #9               ; 02023C34 8034a0e1
	ands     ip, ip, #0xff            ; 02023C38 ffc01ce2
	beq      .loc_02023C5C            ; 02023C3C 0600000a
	cmp      ip, #0xff                ; 02023C40 ff005ce3
	beq      .loc_02023C88            ; 02023C44 0f00000a
.loc_02023C48:
	add      ip, ip, #0x380           ; 02023C48 0ecd8ce2
	lsl      r0, r3, #0x14            ; 02023C4C 030aa0e1
	orr      r1, r2, r3, lsr #12      ; 02023C50 231682e1
	orr      r1, r1, ip, lsl #20      ; 02023C54 0c1a81e1
	bx       lr                       ; 02023C58 1eff2fe1
.loc_02023C5C:
	cmp      r3, #0                   ; 02023C5C 000053e3
	bne      .loc_02023C70            ; 02023C60 0200001a
	mov      r1, r2                   ; 02023C64 0210a0e1
	mov      r0, #0                   ; 02023C68 0000a0e3
	bx       lr                       ; 02023C6C 1eff2fe1
.loc_02023C70:
	lsr      r3, r3, #1               ; 02023C70 a330a0e1
	clz      ip, r3                   ; 02023C74 13cf6fe1
	lsls     r3, r3, ip               ; 02023C78 133cb0e1
	rsb      ip, ip, #1               ; 02023C7C 01c06ce2
	add      r3, r3, r3               ; 02023C80 033083e0
	b        .loc_02023C48            ; 02023C84 efffffea
.loc_02023C88:
	cmp      r3, #0                   ; 02023C88 000053e3
	bhi      .loc_02023CA0            ; 02023C8C 0300008a
	ldr      r1, [pc, #0x14]          ; 02023C90 14109fe5
	orr      r1, r1, r2               ; 02023C94 021081e1
	mov      r0, #0                   ; 02023C98 0000a0e3
	bx       lr                       ; 02023C9C 1eff2fe1
.loc_02023CA0:
	mvn      r0, #0                   ; 02023CA0 0000e0e3
	bic      r1, r0, #0x80000000      ; 02023CA4 0211c0e3
	bx       lr                       ; 02023CA8 1eff2fe1
	.word    0x7FF00000          ; 02023CAC


FloatFromS32::
; Leaf function (calls nothing)
; arm at 0x02023CB0, 0x48 bytes
; called from 2 known site(s)
	.arm
	ands     r2, r0, #0x80000000      ; 02023CB0 022110e2
	rsbmi    r0, r0, #0               ; 02023CB4 00006042
	cmp      r0, #0                   ; 02023CB8 000050e3
	bxeq     lr                       ; 02023CBC 1eff2f01
	clz      r3, r0                   ; 02023CC0 103f6fe1
	lsls     r0, r0, r3               ; 02023CC4 1003b0e1
	rsb      r3, r3, #0x9e            ; 02023CC8 9e3063e2
	ands     r1, r0, #0xff            ; 02023CCC ff1010e2
	add      r0, r0, r0               ; 02023CD0 000080e0
	orr      r0, r2, r0, lsr #9       ; 02023CD4 a00482e1
	orr      r0, r0, r3, lsl #23      ; 02023CD8 830b80e1
	bxeq     lr                       ; 02023CDC 1eff2f01
	tst      r1, #0x80                ; 02023CE0 800011e3
	bxeq     lr                       ; 02023CE4 1eff2f01
	ands     r3, r1, #0x7f            ; 02023CE8 7f3011e2
	andseq   r3, r0, #1               ; 02023CEC 01301002
	addne    r0, r0, #1               ; 02023CF0 01008012
	bx       lr                       ; 02023CF4 1eff2fe1


FloatFromU32::
; Leaf function (calls nothing)
; arm at 0x02023CF8, 0x48 bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0                   ; 02023CF8 000050e3
	bxeq     lr                       ; 02023CFC 1eff2f01
	mov      r3, #0x9e                ; 02023D00 9e30a0e3
	bmi      .loc_02023D14            ; 02023D04 0200004a
	clz      ip, r0                   ; 02023D08 10cf6fe1
	lsls     r0, r0, ip               ; 02023D0C 100cb0e1
	sub      r3, r3, ip               ; 02023D10 0c3043e0
.loc_02023D14:
	ands     r2, r0, #0xff            ; 02023D14 ff2010e2
	add      r0, r0, r0               ; 02023D18 000080e0
	lsr      r0, r0, #9               ; 02023D1C a004a0e1
	orr      r0, r0, r3, lsl #23      ; 02023D20 830b80e1
	bxeq     lr                       ; 02023D24 1eff2f01
	tst      r2, #0x80                ; 02023D28 800012e3
	bxeq     lr                       ; 02023D2C 1eff2f01
	ands     r1, r2, #0x7f            ; 02023D30 7f1012e2
	andseq   r1, r0, #1               ; 02023D34 01101002
	addne    r0, r0, #1               ; 02023D38 01008012
	bx       lr                       ; 02023D3C 1eff2fe1


Sub_02023D40::
; Leaf function (calls nothing)
; arm at 0x02023D40, 0x10 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, fp, ip, lr} ; 02023D40 f0582de9
	mov      r4, r1                   ; 02023D44 0140a0e1
	orr      r4, r4, #1               ; 02023D48 014084e3
	b        .loc_02023D60            ; 02023D4C 030000ea


Sub_02023D50::
; Contains a loop
; arm at 0x02023D50, 0x170 bytes
; calls: MathSdivSoft
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, fp, ip, lr} ; 02023D50 f0582de9
	eor      r4, r1, r3               ; 02023D54 034021e0
	asr      r4, r4, #1               ; 02023D58 c440a0e1
	lsl      r4, r4, #1               ; 02023D5C 8440a0e1
.loc_02023D60:
	orrs     r5, r3, r2               ; 02023D60 025093e1
	bne      .loc_02023D70            ; 02023D64 0100001a
	pop      {r4, r5, r6, r7, fp, ip, lr} ; 02023D68 f058bde8
	bx       lr                       ; 02023D6C 1eff2fe1
.loc_02023D70:
	lsr      r5, r0, #0x1f            ; 02023D70 a05fa0e1
	add      r5, r5, r1               ; 02023D74 015085e0
	lsr      r6, r2, #0x1f            ; 02023D78 a26fa0e1
	add      r6, r6, r3               ; 02023D7C 036086e0
	orrs     r6, r5, r6               ; 02023D80 066095e1
	bne      .loc_02023DA4            ; 02023D84 0600001a
	mov      r1, r2                   ; 02023D88 0210a0e1
	bl       MathSdivSoft             ; 02023D8C 750000eb
	ands     r4, r4, #1               ; 02023D90 014014e2
	movne    r0, r1                   ; 02023D94 0100a011
	asr      r1, r0, #0x1f            ; 02023D98 c01fa0e1
	pop      {r4, r5, r6, r7, fp, ip, lr} ; 02023D9C f058bde8
	bx       lr                       ; 02023DA0 1eff2fe1
.loc_02023DA4:
	cmp      r1, #0                   ; 02023DA4 000051e3
	bge      .loc_02023DB4            ; 02023DA8 010000aa
	rsbs     r0, r0, #0               ; 02023DAC 000070e2
	rsc      r1, r1, #0               ; 02023DB0 0010e1e2
.loc_02023DB4:
	cmp      r3, #0                   ; 02023DB4 000053e3
	bge      .loc_02023DC4            ; 02023DB8 010000aa
	rsbs     r2, r2, #0               ; 02023DBC 002072e2
	rsc      r3, r3, #0               ; 02023DC0 0030e3e2
.loc_02023DC4:
	orrs     r5, r1, r0               ; 02023DC4 005091e1
	beq      .loc_02023EE8            ; 02023DC8 4600000a
	mov      r5, #0                   ; 02023DCC 0050a0e3
	mov      r6, #1                   ; 02023DD0 0160a0e3
	cmp      r3, #0                   ; 02023DD4 000053e3
	bmi      .loc_02023DF0            ; 02023DD8 0400004a
.loc_02023DDC:
	add      r5, r5, #1               ; 02023DDC 015085e2
	adds     r2, r2, r2               ; 02023DE0 022092e0
	adcs     r3, r3, r3               ; 02023DE4 0330b3e0
	bpl      .loc_02023DDC            ; 02023DE8 fbffff5a
	add      r6, r6, r5               ; 02023DEC 056086e0
.loc_02023DF0:
	cmp      r1, #0                   ; 02023DF0 000051e3
	blt      .loc_02023E10            ; 02023DF4 050000ba
.loc_02023DF8:
	cmp      r6, #1                   ; 02023DF8 010056e3
	beq      .loc_02023E10            ; 02023DFC 0300000a
	sub      r6, r6, #1               ; 02023E00 016046e2
	adds     r0, r0, r0               ; 02023E04 000090e0
	adcs     r1, r1, r1               ; 02023E08 0110b1e0
	bpl      .loc_02023DF8            ; 02023E0C f9ffff5a
.loc_02023E10:
	mov      r7, #0                   ; 02023E10 0070a0e3
	mov      ip, #0                   ; 02023E14 00c0a0e3
	mov      fp, #0                   ; 02023E18 00b0a0e3
	b        .loc_02023E38            ; 02023E1C 050000ea
.loc_02023E20:
	orr      ip, ip, #1               ; 02023E20 01c08ce3
	subs     r6, r6, #1               ; 02023E24 016056e2
	beq      .loc_02023E90            ; 02023E28 1800000a
	adds     r0, r0, r0               ; 02023E2C 000090e0
	adcs     r1, r1, r1               ; 02023E30 0110b1e0
	adcs     r7, r7, r7               ; 02023E34 0770b7e0
.loc_02023E38:
	subs     r0, r0, r2               ; 02023E38 020050e0
	sbcs     r1, r1, r3               ; 02023E3C 0310d1e0
	sbcs     r7, r7, #0               ; 02023E40 0070d7e2
	adds     ip, ip, ip               ; 02023E44 0cc09ce0
	adc      fp, fp, fp               ; 02023E48 0bb0abe0
	cmp      r7, #0                   ; 02023E4C 000057e3
	bge      .loc_02023E20            ; 02023E50 f2ffffaa
.loc_02023E54:
	subs     r6, r6, #1               ; 02023E54 016056e2
	beq      .loc_02023E88            ; 02023E58 0a00000a
	adds     r0, r0, r0               ; 02023E5C 000090e0
	adcs     r1, r1, r1               ; 02023E60 0110b1e0
	adc      r7, r7, r7               ; 02023E64 0770a7e0
	adds     r0, r0, r2               ; 02023E68 020090e0
	adcs     r1, r1, r3               ; 02023E6C 0310b1e0
	adc      r7, r7, #0               ; 02023E70 0070a7e2
	adds     ip, ip, ip               ; 02023E74 0cc09ce0
	adc      fp, fp, fp               ; 02023E78 0bb0abe0
	cmp      r7, #0                   ; 02023E7C 000057e3
	bge      .loc_02023E20            ; 02023E80 e6ffffaa
	b        .loc_02023E54            ; 02023E84 f2ffffea
.loc_02023E88:
	adds     r0, r0, r2               ; 02023E88 020090e0
	adc      r1, r1, r3               ; 02023E8C 0310a1e0
.loc_02023E90:
	ands     r7, r4, #1               ; 02023E90 017014e2
	moveq    r0, ip                   ; 02023E94 0c00a001
	moveq    r1, fp                   ; 02023E98 0b10a001
	beq      .loc_02023EC8            ; 02023E9C 0900000a
	subs     r7, r5, #0x20            ; 02023EA0 207055e2
	lsrge    r0, r1, r7               ; 02023EA4 3107a0a1
	bge      .loc_02023EEC            ; 02023EA8 0f0000aa
	rsb      r7, r5, #0x20            ; 02023EAC 207065e2
	lsr      r0, r0, r5               ; 02023EB0 3005a0e1
	orr      r0, r0, r1, lsl r7       ; 02023EB4 110780e1
	lsr      r1, r1, r5               ; 02023EB8 3115a0e1
	b        .loc_02023EC8            ; 02023EBC 010000ea


Strlen_02023EC0::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02023EC0, 0x40 bytes, class: strlen
; called from 0 known site(s)
	.arm
	lsr      r0, r1, r7               ; 02023EC0 3107a0e1
	mov      r1, #0                   ; 02023EC4 0010a0e3
.loc_02023EC8:
	cmp      r4, #0                   ; 02023EC8 000054e3
	blt      .loc_02023ED8            ; 02023ECC 010000ba
	pop      {r4, r5, r6, r7, fp, ip, lr} ; 02023ED0 f058bde8
	bx       lr                       ; 02023ED4 1eff2fe1
.loc_02023ED8:
	rsbs     r0, r0, #0               ; 02023ED8 000070e2
	rsc      r1, r1, #0               ; 02023EDC 0010e1e2
	pop      {r4, r5, r6, r7, fp, ip, lr} ; 02023EE0 f058bde8
	bx       lr                       ; 02023EE4 1eff2fe1
.loc_02023EE8:
	mov      r0, #0                   ; 02023EE8 0000a0e3
.loc_02023EEC:
	mov      r1, #0                   ; 02023EEC 0010a0e3
	cmp      r4, #0                   ; 02023EF0 000054e3
	blt      .loc_02023ED8            ; 02023EF4 f7ffffba
	pop      {r4, r5, r6, r7, fp, ip, lr} ; 02023EF8 f058bde8
	bx       lr                       ; 02023EFC 1eff2fe1


Thunk_02023F00::
; Thunk/veneer: forwards control to another routine
; arm at 0x02023F00, 0xC bytes
; called from 24 known site(s)
	.arm
	push     {r4, r5, r6, r7, fp, ip, lr} ; 02023F00 f0582de9
	mov      r4, #0                   ; 02023F04 0040a0e3
	b        .loc_02023F14            ; 02023F08 010000ea


Sub_02023F0C::
; General logic (not yet identified)
; arm at 0x02023F0C, 0x3C bytes
; calls: Sub_0202417C
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, fp, ip, lr} ; 02023F0C f0582de9
	mov      r4, #1                   ; 02023F10 0140a0e3
.loc_02023F14:
	orrs     r5, r3, r2               ; 02023F14 025093e1
	bne      .loc_02023F24            ; 02023F18 0100001a
	pop      {r4, r5, r6, r7, fp, ip, lr} ; 02023F1C f058bde8
	bx       lr                       ; 02023F20 1eff2fe1
.loc_02023F24:
	orrs     r5, r1, r3               ; 02023F24 035091e1
	bne      .loc_02023DC4            ; 02023F28 a5ffff1a
	mov      r1, r2                   ; 02023F2C 0210a0e1
	bl       Sub_0202417C             ; 02023F30 910000eb
	cmp      r4, #0                   ; 02023F34 000054e3
	movne    r0, r1                   ; 02023F38 0100a011
	mov      r1, #0                   ; 02023F3C 0010a0e3
	pop      {r4, r5, r6, r7, fp, ip, lr} ; 02023F40 f058bde8
	bx       lr                       ; 02023F44 1eff2fe1


Sub_02023F48::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02023F48, 0x20 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, lr}             ; 02023F48 30402de9
	umull    r5, r4, r0, r2           ; 02023F4C 905284e0
	mla      r4, r0, r3, r4           ; 02023F50 904324e0
	mla      r4, r2, r1, r4           ; 02023F54 924124e0
	mov      r1, r4                   ; 02023F58 0410a0e1
	mov      r0, r5                   ; 02023F5C 0500a0e1
	pop      {r4, r5, lr}             ; 02023F60 3040bde8
	bx       lr                       ; 02023F64 1eff2fe1


MathSdivSoft::
; Software signed 32-bit divide (shift/subtract loop), used where the hardware
; divider is not.
; arm at 0x02023F68, 0x70 bytes
; called from 30 known site(s)
	.arm
	eor      ip, r0, r1               ; 02023F68 01c020e0
	and      ip, ip, #0x80000000      ; 02023F6C 02c10ce2
	cmp      r0, #0                   ; 02023F70 000050e3
	rsblt    r0, r0, #0               ; 02023F74 000060b2
	addlt    ip, ip, #1               ; 02023F78 01c08cb2
	cmp      r1, #0                   ; 02023F7C 000051e3
	rsblt    r1, r1, #0               ; 02023F80 001061b2
	beq      .loc_02024160            ; 02023F84 7500000a
	cmp      r0, r1                   ; 02023F88 010050e1
	movlo    r1, r0                   ; 02023F8C 0010a031
	movlo    r0, #0                   ; 02023F90 0000a033
	blo      .loc_02024160            ; 02023F94 7100003a
	mov      r2, #0x1c                ; 02023F98 1c20a0e3
	lsr      r3, r0, #4               ; 02023F9C 2032a0e1
	cmp      r1, r3, lsr #12          ; 02023FA0 230651e1
	suble    r2, r2, #0x10            ; 02023FA4 102042d2
	lsrle    r3, r3, #0x10            ; 02023FA8 2338a0d1
	cmp      r1, r3, lsr #4           ; 02023FAC 230251e1
	suble    r2, r2, #8               ; 02023FB0 082042d2
	lsrle    r3, r3, #8               ; 02023FB4 2334a0d1
	cmp      r1, r3                   ; 02023FB8 030051e1
	suble    r2, r2, #4               ; 02023FBC 042042d2
	lsrle    r3, r3, #4               ; 02023FC0 2332a0d1
	lsl      r0, r0, r2               ; 02023FC4 1002a0e1
	rsb      r1, r1, #0               ; 02023FC8 001061e2
	adds     r0, r0, r0               ; 02023FCC 000090e0
	add      r2, r2, r2, lsl #1       ; 02023FD0 822082e0
	add      pc, pc, r2, lsl #2       ; 02023FD4 02f18fe0


Sub_02023FD8::
; Leaf function (calls nothing)
; arm at 0x02023FD8, 0x19C bytes
; called from 0 known site(s)
	.arm
	mov      r0, r0                   ; 02023FD8 0000a0e1
	adcs     r3, r1, r3, lsl #1       ; 02023FDC 8330b1e0
	sublo    r3, r3, r1               ; 02023FE0 01304330
	adcs     r0, r0, r0               ; 02023FE4 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02023FE8 8330b1e0
	sublo    r3, r3, r1               ; 02023FEC 01304330
	adcs     r0, r0, r0               ; 02023FF0 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02023FF4 8330b1e0
	sublo    r3, r3, r1               ; 02023FF8 01304330
	adcs     r0, r0, r0               ; 02023FFC 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024000 8330b1e0
	sublo    r3, r3, r1               ; 02024004 01304330
	adcs     r0, r0, r0               ; 02024008 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 0202400C 8330b1e0
	sublo    r3, r3, r1               ; 02024010 01304330
	adcs     r0, r0, r0               ; 02024014 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024018 8330b1e0
	sublo    r3, r3, r1               ; 0202401C 01304330
	adcs     r0, r0, r0               ; 02024020 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024024 8330b1e0
	sublo    r3, r3, r1               ; 02024028 01304330
	adcs     r0, r0, r0               ; 0202402C 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024030 8330b1e0
	sublo    r3, r3, r1               ; 02024034 01304330
	adcs     r0, r0, r0               ; 02024038 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 0202403C 8330b1e0
	sublo    r3, r3, r1               ; 02024040 01304330
	adcs     r0, r0, r0               ; 02024044 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024048 8330b1e0
	sublo    r3, r3, r1               ; 0202404C 01304330
	adcs     r0, r0, r0               ; 02024050 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024054 8330b1e0
	sublo    r3, r3, r1               ; 02024058 01304330
	adcs     r0, r0, r0               ; 0202405C 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024060 8330b1e0
	sublo    r3, r3, r1               ; 02024064 01304330
	adcs     r0, r0, r0               ; 02024068 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 0202406C 8330b1e0
	sublo    r3, r3, r1               ; 02024070 01304330
	adcs     r0, r0, r0               ; 02024074 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024078 8330b1e0
	sublo    r3, r3, r1               ; 0202407C 01304330
	adcs     r0, r0, r0               ; 02024080 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024084 8330b1e0
	sublo    r3, r3, r1               ; 02024088 01304330
	adcs     r0, r0, r0               ; 0202408C 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024090 8330b1e0
	sublo    r3, r3, r1               ; 02024094 01304330
	adcs     r0, r0, r0               ; 02024098 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 0202409C 8330b1e0
	sublo    r3, r3, r1               ; 020240A0 01304330
	adcs     r0, r0, r0               ; 020240A4 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 020240A8 8330b1e0
	sublo    r3, r3, r1               ; 020240AC 01304330
	adcs     r0, r0, r0               ; 020240B0 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 020240B4 8330b1e0
	sublo    r3, r3, r1               ; 020240B8 01304330
	adcs     r0, r0, r0               ; 020240BC 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 020240C0 8330b1e0
	sublo    r3, r3, r1               ; 020240C4 01304330
	adcs     r0, r0, r0               ; 020240C8 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 020240CC 8330b1e0
	sublo    r3, r3, r1               ; 020240D0 01304330
	adcs     r0, r0, r0               ; 020240D4 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 020240D8 8330b1e0
	sublo    r3, r3, r1               ; 020240DC 01304330
	adcs     r0, r0, r0               ; 020240E0 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 020240E4 8330b1e0
	sublo    r3, r3, r1               ; 020240E8 01304330
	adcs     r0, r0, r0               ; 020240EC 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 020240F0 8330b1e0
	sublo    r3, r3, r1               ; 020240F4 01304330
	adcs     r0, r0, r0               ; 020240F8 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 020240FC 8330b1e0
	sublo    r3, r3, r1               ; 02024100 01304330
	adcs     r0, r0, r0               ; 02024104 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024108 8330b1e0
	sublo    r3, r3, r1               ; 0202410C 01304330
	adcs     r0, r0, r0               ; 02024110 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024114 8330b1e0
	sublo    r3, r3, r1               ; 02024118 01304330
	adcs     r0, r0, r0               ; 0202411C 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024120 8330b1e0
	sublo    r3, r3, r1               ; 02024124 01304330
	adcs     r0, r0, r0               ; 02024128 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 0202412C 8330b1e0
	sublo    r3, r3, r1               ; 02024130 01304330
	adcs     r0, r0, r0               ; 02024134 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024138 8330b1e0
	sublo    r3, r3, r1               ; 0202413C 01304330
	adcs     r0, r0, r0               ; 02024140 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024144 8330b1e0
	sublo    r3, r3, r1               ; 02024148 01304330
	adcs     r0, r0, r0               ; 0202414C 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024150 8330b1e0
	sublo    r3, r3, r1               ; 02024154 01304330
	adcs     r0, r0, r0               ; 02024158 0000b0e0
	mov      r1, r3                   ; 0202415C 0310a0e1
.loc_02024160:
	ands     r3, ip, #0x80000000      ; 02024160 02311ce2
	rsbne    r0, r0, #0               ; 02024164 00006012
	ands     r3, ip, #1               ; 02024168 01301ce2
	rsbne    r1, r1, #0               ; 0202416C 00106112
	bx       lr                       ; 02024170 1eff2fe1


DivmodU32::
; General logic (not yet identified)
; arm at 0x02024174, 0x8 bytes
; called from 17 known site(s)
	.arm
	cmp      r1, #0                   ; 02024174 000051e3
	bxeq     lr                       ; 02024178 1eff2f01


Sub_0202417C::
; Leaf function (calls nothing)
; arm at 0x0202417C, 0x50 bytes
; called from 1 known site(s)
	.arm
	cmp      r0, r1                   ; 0202417C 010050e1
	movlo    r1, r0                   ; 02024180 0010a031
	movlo    r0, #0                   ; 02024184 0000a033
	bxlo     lr                       ; 02024188 1eff2f31
	mov      r2, #0x1c                ; 0202418C 1c20a0e3
	lsr      r3, r0, #4               ; 02024190 2032a0e1
	cmp      r1, r3, lsr #12          ; 02024194 230651e1
	suble    r2, r2, #0x10            ; 02024198 102042d2
	lsrle    r3, r3, #0x10            ; 0202419C 2338a0d1
	cmp      r1, r3, lsr #4           ; 020241A0 230251e1
	suble    r2, r2, #8               ; 020241A4 082042d2
	lsrle    r3, r3, #8               ; 020241A8 2334a0d1
	cmp      r1, r3                   ; 020241AC 030051e1
	suble    r2, r2, #4               ; 020241B0 042042d2
	lsrle    r3, r3, #4               ; 020241B4 2332a0d1
	lsl      r0, r0, r2               ; 020241B8 1002a0e1
	rsb      r1, r1, #0               ; 020241BC 001061e2
	adds     r0, r0, r0               ; 020241C0 000090e0
	add      r2, r2, r2, lsl #1       ; 020241C4 822082e0
	add      pc, pc, r2, lsl #2       ; 020241C8 02f18fe0


Sub_020241CC::
; Leaf function (calls nothing)
; arm at 0x020241CC, 0x18C bytes
; called from 0 known site(s)
	.arm
	mov      r0, r0                   ; 020241CC 0000a0e1
	adcs     r3, r1, r3, lsl #1       ; 020241D0 8330b1e0
	sublo    r3, r3, r1               ; 020241D4 01304330
	adcs     r0, r0, r0               ; 020241D8 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 020241DC 8330b1e0
	sublo    r3, r3, r1               ; 020241E0 01304330
	adcs     r0, r0, r0               ; 020241E4 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 020241E8 8330b1e0
	sublo    r3, r3, r1               ; 020241EC 01304330
	adcs     r0, r0, r0               ; 020241F0 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 020241F4 8330b1e0
	sublo    r3, r3, r1               ; 020241F8 01304330
	adcs     r0, r0, r0               ; 020241FC 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024200 8330b1e0
	sublo    r3, r3, r1               ; 02024204 01304330
	adcs     r0, r0, r0               ; 02024208 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 0202420C 8330b1e0
	sublo    r3, r3, r1               ; 02024210 01304330
	adcs     r0, r0, r0               ; 02024214 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024218 8330b1e0
	sublo    r3, r3, r1               ; 0202421C 01304330
	adcs     r0, r0, r0               ; 02024220 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024224 8330b1e0
	sublo    r3, r3, r1               ; 02024228 01304330
	adcs     r0, r0, r0               ; 0202422C 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024230 8330b1e0
	sublo    r3, r3, r1               ; 02024234 01304330
	adcs     r0, r0, r0               ; 02024238 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 0202423C 8330b1e0
	sublo    r3, r3, r1               ; 02024240 01304330
	adcs     r0, r0, r0               ; 02024244 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024248 8330b1e0
	sublo    r3, r3, r1               ; 0202424C 01304330
	adcs     r0, r0, r0               ; 02024250 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024254 8330b1e0
	sublo    r3, r3, r1               ; 02024258 01304330
	adcs     r0, r0, r0               ; 0202425C 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024260 8330b1e0
	sublo    r3, r3, r1               ; 02024264 01304330
	adcs     r0, r0, r0               ; 02024268 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 0202426C 8330b1e0
	sublo    r3, r3, r1               ; 02024270 01304330
	adcs     r0, r0, r0               ; 02024274 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024278 8330b1e0
	sublo    r3, r3, r1               ; 0202427C 01304330
	adcs     r0, r0, r0               ; 02024280 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024284 8330b1e0
	sublo    r3, r3, r1               ; 02024288 01304330
	adcs     r0, r0, r0               ; 0202428C 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024290 8330b1e0
	sublo    r3, r3, r1               ; 02024294 01304330
	adcs     r0, r0, r0               ; 02024298 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 0202429C 8330b1e0
	sublo    r3, r3, r1               ; 020242A0 01304330
	adcs     r0, r0, r0               ; 020242A4 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 020242A8 8330b1e0
	sublo    r3, r3, r1               ; 020242AC 01304330
	adcs     r0, r0, r0               ; 020242B0 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 020242B4 8330b1e0
	sublo    r3, r3, r1               ; 020242B8 01304330
	adcs     r0, r0, r0               ; 020242BC 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 020242C0 8330b1e0
	sublo    r3, r3, r1               ; 020242C4 01304330
	adcs     r0, r0, r0               ; 020242C8 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 020242CC 8330b1e0
	sublo    r3, r3, r1               ; 020242D0 01304330
	adcs     r0, r0, r0               ; 020242D4 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 020242D8 8330b1e0
	sublo    r3, r3, r1               ; 020242DC 01304330
	adcs     r0, r0, r0               ; 020242E0 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 020242E4 8330b1e0
	sublo    r3, r3, r1               ; 020242E8 01304330
	adcs     r0, r0, r0               ; 020242EC 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 020242F0 8330b1e0
	sublo    r3, r3, r1               ; 020242F4 01304330
	adcs     r0, r0, r0               ; 020242F8 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 020242FC 8330b1e0
	sublo    r3, r3, r1               ; 02024300 01304330
	adcs     r0, r0, r0               ; 02024304 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024308 8330b1e0
	sublo    r3, r3, r1               ; 0202430C 01304330
	adcs     r0, r0, r0               ; 02024310 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024314 8330b1e0
	sublo    r3, r3, r1               ; 02024318 01304330
	adcs     r0, r0, r0               ; 0202431C 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024320 8330b1e0
	sublo    r3, r3, r1               ; 02024324 01304330
	adcs     r0, r0, r0               ; 02024328 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 0202432C 8330b1e0
	sublo    r3, r3, r1               ; 02024330 01304330
	adcs     r0, r0, r0               ; 02024334 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024338 8330b1e0
	sublo    r3, r3, r1               ; 0202433C 01304330
	adcs     r0, r0, r0               ; 02024340 0000b0e0
	adcs     r3, r1, r3, lsl #1       ; 02024344 8330b1e0
	sublo    r3, r3, r1               ; 02024348 01304330
	adcs     r0, r0, r0               ; 0202434C 0000b0e0
	mov      r1, r3                   ; 02024350 0310a0e1
	bx       lr                       ; 02024354 1eff2fe1


FloatToS32::
; Leaf function (calls nothing)
; arm at 0x02024358, 0x34 bytes
; called from 2 known site(s)
	.arm
	bic      r1, r0, #0x80000000      ; 02024358 0211c0e3
	mov      r2, #0x9e                ; 0202435C 9e20a0e3
	subs     r2, r2, r1, lsr #23      ; 02024360 a12b52e0
	ble      .loc_02024380            ; 02024364 050000da
	lsl      r1, r1, #8               ; 02024368 0114a0e1
	orr      r1, r1, #0x80000000      ; 0202436C 021181e3
	cmp      r0, #0                   ; 02024370 000050e3
	lsr      r0, r1, r2               ; 02024374 3102a0e1
	rsbmi    r0, r0, #0               ; 02024378 00006042
	bx       lr                       ; 0202437C 1eff2fe1
.loc_02024380:
	mvn      r0, r0, asr #31          ; 02024380 c00fe0e1
	add      r0, r0, #0x80000000      ; 02024384 020180e2
	bx       lr                       ; 02024388 1eff2fe1


Sub_0202438C::
; Leaf function (calls nothing)
; arm at 0x0202438C, 0x40 bytes
; called from 1 known site(s)
	.arm
	tst      r0, #0x80000000          ; 0202438C 020110e3
	bne      .loc_020243B0            ; 02024390 0600001a
	mov      r1, #0x9e                ; 02024394 9e10a0e3
	subs     r1, r1, r0, lsr #23      ; 02024398 a01b51e0
	blt      .loc_020243C4            ; 0202439C 080000ba
	lsl      r2, r0, #8               ; 020243A0 0024a0e1
	orr      r0, r2, #0x80000000      ; 020243A4 020182e3
	lsr      r0, r0, r1               ; 020243A8 3001a0e1
	bx       lr                       ; 020243AC 1eff2fe1
.loc_020243B0:
	mov      r2, #0xff000000          ; 020243B0 ff24a0e3
	cmp      r2, r0, lsl #1           ; 020243B4 800052e1
	movhs    r0, #0                   ; 020243B8 0000a023
	mvnlo    r0, #0                   ; 020243BC 0000e033
	bx       lr                       ; 020243C0 1eff2fe1
.loc_020243C4:
	mvn      r0, #0                   ; 020243C4 0000e0e3
	bx       lr                       ; 020243C8 1eff2fe1


FloatSub_020243CC::
; Leaf function (calls nothing)
; arm at 0x020243CC, 0x8C bytes
; called from 1 known site(s)
	.arm
	tst      r1, #0x80000000          ; 020243CC 020111e3
	bne      .loc_02024430            ; 020243D0 1600001a
	ldr      r2, [pc, #0x78]          ; 020243D4 78209fe5
	subs     r2, r2, r1, lsr #20      ; 020243D8 212a52e0
	blt      .loc_02024448            ; 020243DC 190000ba
	cmp      r2, #0x40                ; 020243E0 400052e3
	bge      .loc_02024424            ; 020243E4 0e0000aa
	lsl      ip, r1, #0xb             ; 020243E8 81c5a0e1
	orr      ip, ip, #0x80000000      ; 020243EC 02c18ce3
	orr      ip, ip, r0, lsr #21      ; 020243F0 a0ca8ce1
	cmp      r2, #0x20                ; 020243F4 200052e3
	ble      .loc_0202440C            ; 020243F8 030000da
	sub      r2, r2, #0x20            ; 020243FC 202042e2
	mov      r1, #0                   ; 02024400 0010a0e3
	lsr      r0, ip, r2               ; 02024404 3c02a0e1
	bx       lr                       ; 02024408 1eff2fe1
.loc_0202440C:
	lsl      r3, r0, #0xb             ; 0202440C 8035a0e1
	lsr      r1, ip, r2               ; 02024410 3c12a0e1
	lsr      r0, r3, r2               ; 02024414 3302a0e1
	rsb      r2, r2, #0x20            ; 02024418 202062e2
	orr      r0, r0, ip, lsl r2       ; 0202441C 1c0280e1
	bx       lr                       ; 02024420 1eff2fe1
.loc_02024424:
	mov      r1, #0                   ; 02024424 0010a0e3
	mov      r0, #0                   ; 02024428 0000a0e3
	bx       lr                       ; 0202442C 1eff2fe1
.loc_02024430:
	cmn      r1, #0x100000            ; 02024430 010671e3
	cmpeq    r0, #0                   ; 02024434 00005003
	bhi      .loc_02024448            ; 02024438 0200008a
	mov      r1, #0                   ; 0202443C 0010a0e3
	mov      r0, #0                   ; 02024440 0000a0e3
	bx       lr                       ; 02024444 1eff2fe1
.loc_02024448:
	mvn      r1, #0                   ; 02024448 0010e0e3
	mvn      r0, #0                   ; 0202444C 0000e0e3
	bx       lr                       ; 02024450 1eff2fe1
	.word    0x0000043E          ; 02024454


Sub_02024458::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02024458, 0x19C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02024458 70402de9
	ldr      r2, [pc, #0x184]         ; 0202445C 84219fe5
	cmp      r1, r2                   ; 02024460 020051e1
	bhs      .loc_020245A4            ; 02024464 4e00002a
	lsrs     ip, r1, #0x14            ; 02024468 21cab0e1
	beq      .loc_02024550            ; 0202446C 3700000a
	bic      r1, r1, r2               ; 02024470 0210c1e1
	orr      r1, r1, #0x100000        ; 02024474 011681e3
.loc_02024478:
	asrs     ip, ip, #1               ; 02024478 ccc0b0e1
	bhs      .loc_0202448C            ; 0202447C 0200002a
	sub      ip, ip, #1               ; 02024480 01c04ce2
	lsls     r0, r0, #1               ; 02024484 8000b0e1
	adc      r1, r1, r1               ; 02024488 0110a1e0
.loc_0202448C:
	lsls     r3, r0, #1               ; 0202448C 8030b0e1
	adc      r1, r1, r1               ; 02024490 0110a1e0
	mov      r2, #0                   ; 02024494 0020a0e3
	mov      r4, #0                   ; 02024498 0040a0e3
	mov      lr, #0x200000            ; 0202449C 02e6a0e3
.loc_020244A0:
	add      r6, r4, lr               ; 020244A0 0e6084e0
	cmp      r6, r1                   ; 020244A4 010056e1
	addle    r4, r6, lr               ; 020244A8 0e4086d0
	suble    r1, r1, r6               ; 020244AC 061041d0
	addle    r2, r2, lr               ; 020244B0 0e2082d0
	lsls     r3, r3, #1               ; 020244B4 8330b0e1
	adc      r1, r1, r1               ; 020244B8 0110a1e0
	lsrs     lr, lr, #1               ; 020244BC aee0b0e1
	bne      .loc_020244A0            ; 020244C0 f6ffff1a
	mov      r0, #0                   ; 020244C4 0000a0e3
	mov      r5, #0                   ; 020244C8 0050a0e3
	cmp      r1, r4                   ; 020244CC 040051e1
	cmpeq    r3, #0x80000000          ; 020244D0 02015303
	blo      .loc_020244E8            ; 020244D4 0300003a
	subs     r3, r3, #0x80000000      ; 020244D8 023153e2
	sbc      r1, r1, r4               ; 020244DC 0410c1e0
	add      r4, r4, #1               ; 020244E0 014084e2
	mov      r0, #0x80000000          ; 020244E4 0201a0e3
.loc_020244E8:
	lsls     r3, r3, #1               ; 020244E8 8330b0e1
	adc      r1, r1, r1               ; 020244EC 0110a1e0
	mov      lr, #0x40000000          ; 020244F0 01e1a0e3
.loc_020244F4:
	add      r6, r5, lr               ; 020244F4 0e6085e0
	cmp      r4, r1                   ; 020244F8 010054e1
	cmpeq    r6, r3                   ; 020244FC 03005601
	bhi      .loc_02024514            ; 02024500 0300008a
	add      r5, r6, lr               ; 02024504 0e5086e0
	subs     r3, r3, r6               ; 02024508 063053e0
	sbc      r1, r1, r4               ; 0202450C 0410c1e0
	add      r0, r0, lr               ; 02024510 0e0080e0
.loc_02024514:
	lsls     r3, r3, #1               ; 02024514 8330b0e1
	adc      r1, r1, r1               ; 02024518 0110a1e0
	lsrs     lr, lr, #1               ; 0202451C aee0b0e1
	bne      .loc_020244F4            ; 02024520 f3ffff1a
	orrs     r1, r1, r3               ; 02024524 031091e1
	biceq    r0, r0, #1               ; 02024528 0100c003
	lsrs     r1, r2, #1               ; 0202452C a210b0e1
	rrxs     r0, r0                   ; 02024530 6000b0e1
	adcs     r0, r0, #0               ; 02024534 0000b0e2
	adc      r1, r1, #0               ; 02024538 0010a1e2
	add      r1, r1, #0x20000000      ; 0202453C 021281e2
	sub      r1, r1, #0x100000        ; 02024540 011641e2
	add      r1, r1, ip, lsl #20      ; 02024544 0c1a81e0
	pop      {r4, r5, r6, lr}         ; 02024548 7040bde8
	bx       lr                       ; 0202454C 1eff2fe1
.loc_02024550:
	cmp      r1, #0                   ; 02024550 000051e3
	bne      .loc_02024580            ; 02024554 0900001a
	cmp      r0, #0                   ; 02024558 000050e3
	popeq    {r4, r5, r6, lr}         ; 0202455C 7040bd08
	bxeq     lr                       ; 02024560 1eff2f01
	mvn      ip, #0x13                ; 02024564 13c0e0e3
	clz      r5, r0                   ; 02024568 105f6fe1
	lsls     r0, r0, r5               ; 0202456C 1005b0e1
	sub      ip, ip, r5               ; 02024570 05c04ce0
	lsr      r1, r0, #0xb             ; 02024574 a015a0e1
	lsl      r0, r0, #0x15            ; 02024578 800aa0e1
	b        .loc_02024478            ; 0202457C bdffffea
.loc_02024580:
	clz      r2, r1                   ; 02024580 112f6fe1
	lsls     r1, r1, r2               ; 02024584 1112b0e1
	rsb      r2, r2, #0x2b            ; 02024588 2b2062e2
	lsr      r1, r1, #0xb             ; 0202458C a115a0e1
	orr      r1, r1, r0, lsr r2       ; 02024590 301281e1
	rsb      r2, r2, #0x20            ; 02024594 202062e2
	lsl      r0, r0, r2               ; 02024598 1002a0e1
	rsb      ip, r2, #1               ; 0202459C 01c062e2
	b        .loc_02024478            ; 020245A0 b4ffffea
.loc_020245A4:
	tst      r1, #0x80000000          ; 020245A4 020111e3
	beq      .loc_020245C0            ; 020245A8 0400000a
	bics     r3, r1, #0x80000000      ; 020245AC 0231d1e3
	cmpeq    r0, #0                   ; 020245B0 00005003
	popeq    {r4, r5, r6, lr}         ; 020245B4 7040bd08
	bxeq     lr                       ; 020245B8 1eff2f01
	b        .loc_020245CC            ; 020245BC 020000ea
.loc_020245C0:
	orrs     r2, r0, r1, lsl #12      ; 020245C0 012690e1
	popeq    {r4, r5, r6, lr}         ; 020245C4 7040bd08
	bxeq     lr                       ; 020245C8 1eff2f01
.loc_020245CC:
	ldr      r2, [pc, #0x18]          ; 020245CC 18209fe5
	orr      r1, r1, r2               ; 020245D0 021081e1
	ldr      r3, [pc, #0x14]          ; 020245D4 14309fe5
	mov      r4, #0x21                ; 020245D8 2140a0e3
	str      r4, [r3]                 ; 020245DC 004083e5
	pop      {r4, r5, r6, lr}         ; 020245E0 7040bde8
	bx       lr                       ; 020245E4 1eff2fe1
	.word    0x7FF00000          ; 020245E8
	.word    0x7FF80000          ; 020245EC
	.word    0x02160034          ; 020245F0


Sub_020245F4::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020245F4, 0xE4 bytes
; called from 1 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 020245F4 00402de9
	mov      r2, #0xff                ; 020245F8 ff20a0e3
	cmp      r0, r2, lsl #23          ; 020245FC 820b50e1
	bhs      .loc_02024698            ; 02024600 2400002a
	lsrs     ip, r0, #0x17            ; 02024604 a0cbb0e1
	beq      .loc_02024678            ; 02024608 1a00000a
	bic      r0, r0, r2, lsl #23      ; 0202460C 820bc0e1
	orr      r0, r0, #0x800000        ; 02024610 020580e3
.loc_02024614:
	asrs     ip, ip, #1               ; 02024614 ccc0b0e1
	bhs      .loc_02024624            ; 02024618 0100002a
	sub      ip, ip, #1               ; 0202461C 01c04ce2
	lsl      r0, r0, #1               ; 02024620 8000a0e1
.loc_02024624:
	lsls     r1, r0, #1               ; 02024624 8010b0e1
	mov      r0, #0                   ; 02024628 0000a0e3
	mov      r2, #0                   ; 0202462C 0020a0e3
	mov      lr, #0x1000000           ; 02024630 01e4a0e3
.loc_02024634:
	add      r3, r2, lr               ; 02024634 0e3082e0
	cmp      r3, r1                   ; 02024638 010053e1
	addle    r2, r3, lr               ; 0202463C 0e2083d0
	suble    r1, r1, r3               ; 02024640 031041d0
	addle    r0, r0, lr               ; 02024644 0e0080d0
	lsl      r1, r1, #1               ; 02024648 8110a0e1
	lsrs     lr, lr, #1               ; 0202464C aee0b0e1
	bne      .loc_02024634            ; 02024650 f7ffff1a
	cmp      r1, #0                   ; 02024654 000051e3
	biceq    r0, r0, #1               ; 02024658 0100c003
	lsrs     r0, r0, #1               ; 0202465C a000b0e1
	adc      r0, r0, #0               ; 02024660 0000a0e2
	add      r0, r0, #0x20000000      ; 02024664 020280e2
	sub      r0, r0, #0x800000        ; 02024668 020540e2
	add      r0, r0, ip, lsl #23      ; 0202466C 8c0b80e0
	ldm      sp!, {lr}                ; 02024670 0040bde8
	bx       lr                       ; 02024674 1eff2fe1
.loc_02024678:
	cmp      r0, #0                   ; 02024678 000050e3
	ldmeq    sp!, {lr}                ; 0202467C 0040bd08
	bxeq     lr                       ; 02024680 1eff2f01
	clz      ip, r0                   ; 02024684 10cf6fe1
	lsls     r0, r0, ip               ; 02024688 100cb0e1
	rsb      ip, ip, #9               ; 0202468C 09c06ce2
	lsr      r0, r0, #8               ; 02024690 2004a0e1
	b        .loc_02024614            ; 02024694 deffffea
.loc_02024698:
	ldmeq    sp!, {lr}                ; 02024698 0040bd08
	bxeq     lr                       ; 0202469C 1eff2f01
	tst      r0, #0x80000000          ; 020246A0 020110e3
	beq      .loc_020246B4            ; 020246A4 0200000a
	bics     r3, r0, #0x80000000      ; 020246A8 0231d0e3
	ldmeq    sp!, {lr}                ; 020246AC 0040bd08
	bxeq     lr                       ; 020246B0 1eff2f01
.loc_020246B4:
	ldr      r2, [pc, #0x14]          ; 020246B4 14209fe5
	orr      r0, r0, r2               ; 020246B8 020080e1
	ldr      r3, [pc, #0x10]          ; 020246BC 10309fe5
	mov      r4, #0x21                ; 020246C0 2140a0e3
	str      r4, [r3]                 ; 020246C4 004083e5
	ldm      sp!, {lr}                ; 020246C8 0040bde8
	bx       lr                       ; 020246CC 1eff2fe1
	.word    0x7FC00000          ; 020246D0
	.word    0x02160034          ; 020246D4


FloatMul::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020246D8, 0x1E0 bytes
; called from 3 known site(s)
	.arm
	eor      r2, r0, r1               ; 020246D8 012020e0
	and      r2, r2, #0x80000000      ; 020246DC 022102e2
	mov      ip, #0xff                ; 020246E0 ffc0a0e3
	ands     r3, ip, r0, lsr #23      ; 020246E4 a03b1ce0
	lsl      r0, r0, #8               ; 020246E8 0004a0e1
	cmpne    r3, #0xff                ; 020246EC ff005313
	beq      .loc_02024754            ; 020246F0 1700000a
	orr      r0, r0, #0x80000000      ; 020246F4 020180e3
	ands     ip, ip, r1, lsr #23      ; 020246F8 a1cb1ce0
	lsl      r1, r1, #8               ; 020246FC 0114a0e1
	cmpne    ip, #0xff                ; 02024700 ff005c13
	beq      .loc_02024794            ; 02024704 2200000a
	orr      r1, r1, #0x80000000      ; 02024708 021181e3
.loc_0202470C:
	add      ip, r3, ip               ; 0202470C 0cc083e0
	umull    r1, r3, r0, r1           ; 02024710 901183e0
	movs     r0, r3                   ; 02024714 0300b0e1
	addpl    r0, r0, r0               ; 02024718 00008050
	subpl    ip, ip, #1               ; 0202471C 01c04c52
	subs     ip, ip, #0x7f            ; 02024720 7fc05ce2
	bmi      .loc_02024820            ; 02024724 3d00004a
	cmp      ip, #0xfe                ; 02024728 fe005ce3
	bge      .loc_0202488C            ; 0202472C 560000aa
	ands     r3, r0, #0xff            ; 02024730 ff3010e2
	orr      r0, r2, r0, lsr #8       ; 02024734 200482e1
	add      r0, r0, ip, lsl #23      ; 02024738 8c0b80e0
	tst      r3, #0x80                ; 0202473C 800013e3
	bxeq     lr                       ; 02024740 1eff2f01
	orrs     r1, r1, r3, lsl #25      ; 02024744 831c91e1
	andseq   r3, r0, #1               ; 02024748 01301002
	addne    r0, r0, #1               ; 0202474C 01008012
	bx       lr                       ; 02024750 1eff2fe1
.loc_02024754:
	cmp      r3, #0                   ; 02024754 000053e3
	beq      .loc_020247A8            ; 02024758 1200000a
	lsls     r0, r0, #1               ; 0202475C 8000b0e1
	bne      .loc_0202487C            ; 02024760 4500001a
	lsr      ip, r1, #0x17            ; 02024764 a1cba0e1
	lsl      r1, r1, #9               ; 02024768 8114a0e1
	ands     ip, ip, #0xff            ; 0202476C ffc01ce2
	beq      .loc_02024788            ; 02024770 0400000a
	cmp      ip, #0xff                ; 02024774 ff005ce3
	blt      .loc_02024870            ; 02024778 3c0000ba
	cmp      r1, #0                   ; 0202477C 000051e3
	beq      .loc_02024870            ; 02024780 3a00000a
	b        .loc_0202487C            ; 02024784 3c0000ea
.loc_02024788:
	cmp      r1, #0                   ; 02024788 000051e3
	beq      .loc_02024884            ; 0202478C 3c00000a
	b        .loc_02024870            ; 02024790 360000ea
.loc_02024794:
	cmp      ip, #0                   ; 02024794 00005ce3
	beq      .loc_02024804            ; 02024798 1900000a
.loc_0202479C:
	lsls     r1, r1, #1               ; 0202479C 8110b0e1
	bne      .loc_0202487C            ; 020247A0 3500001a
	b        .loc_02024870            ; 020247A4 310000ea
.loc_020247A8:
	lsls     r0, r0, #1               ; 020247A8 8000b0e1
	beq      .loc_020247E0            ; 020247AC 0b00000a
	lsr      r0, r0, #1               ; 020247B0 a000a0e1
	clz      r3, r0                   ; 020247B4 103f6fe1
	lsls     r0, r0, r3               ; 020247B8 1003b0e1
	rsb      r3, r3, #1               ; 020247BC 013063e2
	lsr      ip, r1, #0x17            ; 020247C0 a1cba0e1
	lsl      r1, r1, #8               ; 020247C4 0114a0e1
	ands     ip, ip, #0xff            ; 020247C8 ffc01ce2
	beq      .loc_02024804            ; 020247CC 0c00000a
	cmp      ip, #0xff                ; 020247D0 ff005ce3
	beq      .loc_0202479C            ; 020247D4 f0ffff0a
	orr      r1, r1, #0x80000000      ; 020247D8 021181e3
	b        .loc_0202470C            ; 020247DC caffffea
.loc_020247E0:
	lsr      ip, r1, #0x17            ; 020247E0 a1cba0e1
	lsl      r1, r1, #9               ; 020247E4 8114a0e1
	ands     ip, ip, #0xff            ; 020247E8 ffc01ce2
	beq      .loc_020248B0            ; 020247EC 2f00000a
	cmp      ip, #0xff                ; 020247F0 ff005ce3
	blt      .loc_020248B0            ; 020247F4 2d0000ba
	cmp      r1, #0                   ; 020247F8 000051e3
	beq      .loc_02024884            ; 020247FC 2000000a
	b        .loc_0202487C            ; 02024800 1d0000ea
.loc_02024804:
	lsls     r1, r1, #1               ; 02024804 8110b0e1
	beq      .loc_020248B0            ; 02024808 2800000a
	lsr      r1, r1, #1               ; 0202480C a110a0e1
	clz      ip, r1                   ; 02024810 11cf6fe1
	lsls     r1, r1, ip               ; 02024814 111cb0e1
	rsb      ip, ip, #1               ; 02024818 01c06ce2
	b        .loc_0202470C            ; 0202481C baffffea
.loc_02024820:
	cmn      ip, #0x18                ; 02024820 18007ce3
	beq      .loc_02024868            ; 02024824 0f00000a
	bmi      .loc_020248A8            ; 02024828 1e00004a
	cmp      r1, #0                   ; 0202482C 000051e3
	orrne    r0, r0, #1               ; 02024830 01008013
	mov      r3, r0                   ; 02024834 0030a0e1
	lsr      r0, r0, #8               ; 02024838 2004a0e1
	rsb      ip, ip, #0               ; 0202483C 00c06ce2
	orr      r0, r2, r0, lsr ip       ; 02024840 300c82e1
	rsb      ip, ip, #0x18            ; 02024844 18c06ce2
	lsls     r1, r3, ip               ; 02024848 131cb0e1
	bxeq     lr                       ; 0202484C 1eff2f01
	tst      r1, #0x80000000          ; 02024850 020111e3
	bxeq     lr                       ; 02024854 1eff2f01
	lsls     r1, r1, #1               ; 02024858 8110b0e1
	andseq   r1, r0, #1               ; 0202485C 01101002
	addne    r0, r0, #1               ; 02024860 01008012
	bx       lr                       ; 02024864 1eff2fe1
.loc_02024868:
	lsl      r0, r0, #1               ; 02024868 8000a0e1
	b        .loc_02024898            ; 0202486C 090000ea
.loc_02024870:
	mov      r0, #0xff000000          ; 02024870 ff04a0e3
	orr      r0, r2, r0, lsr #1       ; 02024874 a00082e1
	bx       lr                       ; 02024878 1eff2fe1
.loc_0202487C:
	mvn      r0, #0x80000000          ; 0202487C 0201e0e3
	bx       lr                       ; 02024880 1eff2fe1
.loc_02024884:
	mvn      r0, #0x80000000          ; 02024884 0201e0e3
	bx       lr                       ; 02024888 1eff2fe1
.loc_0202488C:
	mov      r0, #0xff000000          ; 0202488C ff04a0e3
	orr      r0, r2, r0, lsr #1       ; 02024890 a00082e1
	bx       lr                       ; 02024894 1eff2fe1
.loc_02024898:
	movs     r1, r0                   ; 02024898 0010b0e1
	mov      r0, r2                   ; 0202489C 0200a0e1
	addne    r0, r0, #1               ; 020248A0 01008012
	bx       lr                       ; 020248A4 1eff2fe1
.loc_020248A8:
	mov      r0, r2                   ; 020248A8 0200a0e1
	bx       lr                       ; 020248AC 1eff2fe1
.loc_020248B0:
	mov      r0, r2                   ; 020248B0 0200a0e1
	bx       lr                       ; 020248B4 1eff2fe1


FloatAdd::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020248B8, 0x21C bytes
; called from 3 known site(s)
	.arm
	eors     r2, r0, r1               ; 020248B8 012030e0
	eormi    r1, r1, #0x80000000      ; 020248BC 02112142
	bmi      .loc_02024AF4            ; 020248C0 8b00004a
.loc_020248C4:
	subs     ip, r0, r1               ; 020248C4 01c050e0
	sublo    r0, r0, ip               ; 020248C8 0c004030
	addlo    r1, r1, ip               ; 020248CC 0c108130
	mov      r2, #0x80000000          ; 020248D0 0221a0e3
	lsr      r3, r0, #0x17            ; 020248D4 a03ba0e1
	orr      r0, r2, r0, lsl #8       ; 020248D8 000482e1
	ands     ip, r3, #0xff            ; 020248DC ffc013e2
	cmpne    ip, #0xff                ; 020248E0 ff005c13
	beq      .loc_02024958            ; 020248E4 1b00000a
	lsr      ip, r1, #0x17            ; 020248E8 a1cba0e1
	orr      r1, r2, r1, lsl #8       ; 020248EC 011482e1
	ands     r2, ip, #0xff            ; 020248F0 ff201ce2
	beq      .loc_02024998            ; 020248F4 2700000a
.loc_020248F8:
	subs     ip, r3, ip               ; 020248F8 0cc053e0
	beq      .loc_02024910            ; 020248FC 0300000a
	rsb      r2, ip, #0x20            ; 02024900 20206ce2
	lsls     r2, r1, r2               ; 02024904 1122b0e1
	lsr      r1, r1, ip               ; 02024908 311ca0e1
	orrne    r1, r1, #1               ; 0202490C 01108113
.loc_02024910:
	adds     r0, r0, r1               ; 02024910 010090e0
	blo      .loc_02024930            ; 02024914 0500003a
	and      r1, r0, #1               ; 02024918 011000e2
	orr      r0, r1, r0, rrx          ; 0202491C 600081e1
	add      r3, r3, #1               ; 02024920 013083e2
	and      r2, r3, #0xff            ; 02024924 ff2003e2
	cmp      r2, #0xff                ; 02024928 ff0052e3
	beq      .loc_02024AA0            ; 0202492C 5b00000a
.loc_02024930:
	ands     r1, r0, #0xff            ; 02024930 ff1010e2
	add      r0, r0, r0               ; 02024934 000080e0
	lsr      r0, r0, #9               ; 02024938 a004a0e1
	orr      r0, r0, r3, lsl #23      ; 0202493C 830b80e1
	tst      r1, #0x80                ; 02024940 800011e3
	bxeq     lr                       ; 02024944 1eff2f01
	ands     r1, r1, #0x7f            ; 02024948 7f1011e2
	andseq   r1, r0, #1               ; 0202494C 01101002
	addne    r0, r0, #1               ; 02024950 01008012
	bx       lr                       ; 02024954 1eff2fe1
.loc_02024958:
	cmp      r3, #0x100               ; 02024958 010c53e3
	movge    r2, #0x80000000          ; 0202495C 0221a0a3
	movlt    r2, #0                   ; 02024960 0020a0b3
	ands     r3, r3, #0xff            ; 02024964 ff3013e2
	beq      .loc_020249BC            ; 02024968 1300000a
	lsls     r0, r0, #1               ; 0202496C 8000b0e1
	bne      .loc_02024ACC            ; 02024970 5500001a
	lsr      ip, r1, #0x17            ; 02024974 a1cba0e1
	lsl      r1, r1, #9               ; 02024978 8114a0e1
	ands     ip, ip, #0xff            ; 0202497C ffc01ce2
	beq      .loc_02024AC0            ; 02024980 4e00000a
	cmp      ip, #0xff                ; 02024984 ff005ce3
	blt      .loc_02024AC0            ; 02024988 4c0000ba
	cmp      r1, #0                   ; 0202498C 000051e3
	beq      .loc_02024AC0            ; 02024990 4a00000a
	b        .loc_02024ACC            ; 02024994 4c0000ea
.loc_02024998:
	cmp      r3, #0x100               ; 02024998 010c53e3
	movge    r2, #0x80000000          ; 0202499C 0221a0a3
	movlt    r2, #0                   ; 020249A0 0020a0b3
	and      r3, r3, #0xff            ; 020249A4 ff3003e2
	ands     ip, ip, #0xff            ; 020249A8 ffc01ce2
	beq      .loc_02024A18            ; 020249AC 1900000a
.loc_020249B0:
	lsls     r1, r1, #1               ; 020249B0 8110b0e1
	bne      .loc_02024ACC            ; 020249B4 4400001a
	b        .loc_02024AC0            ; 020249B8 400000ea
.loc_020249BC:
	lsls     r0, r0, #1               ; 020249BC 8000b0e1
	beq      .loc_020249F4            ; 020249C0 0b00000a
	mov      r3, #1                   ; 020249C4 0130a0e3
	lsr      r0, r0, #1               ; 020249C8 a000a0e1
	lsr      ip, r1, #0x17            ; 020249CC a1cba0e1
	lsl      r1, r1, #8               ; 020249D0 0114a0e1
	ands     ip, ip, #0xff            ; 020249D4 ffc01ce2
	beq      .loc_02024A18            ; 020249D8 0e00000a
	cmp      ip, #0xff                ; 020249DC ff005ce3
	beq      .loc_020249B0            ; 020249E0 f2ffff0a
	orr      r1, r1, #0x80000000      ; 020249E4 021181e3
	orr      r3, r3, r2, lsr #23      ; 020249E8 a23b83e1
	orr      ip, ip, r2, lsr #23      ; 020249EC a2cb8ce1
	b        .loc_020248F8            ; 020249F0 c0ffffea
.loc_020249F4:
	lsr      r3, r1, #0x17            ; 020249F4 a13ba0e1
	lsl      r0, r1, #9               ; 020249F8 8104a0e1
	ands     r3, r3, #0xff            ; 020249FC ff3013e2
	beq      .loc_02024A80            ; 02024A00 1e00000a
	cmp      r3, #0xff                ; 02024A04 ff0053e3
	blt      .loc_02024A80            ; 02024A08 1c0000ba
	cmp      r0, #0                   ; 02024A0C 000050e3
	beq      .loc_02024AC0            ; 02024A10 2a00000a
	b        .loc_02024AB8            ; 02024A14 270000ea
.loc_02024A18:
	lsls     r1, r1, #1               ; 02024A18 8110b0e1
	beq      .loc_02024A88            ; 02024A1C 1900000a
	lsr      r1, r1, #1               ; 02024A20 a110a0e1
	mov      ip, #1                   ; 02024A24 01c0a0e3
	orr      r3, r3, r2, lsr #23      ; 02024A28 a23b83e1
	orr      ip, ip, r2, lsr #23      ; 02024A2C a2cb8ce1
	cmp      r0, #0                   ; 02024A30 000050e3
	bmi      .loc_020248F8            ; 02024A34 afffff4a
	adds     r0, r0, r1               ; 02024A38 010090e0
	blo      .loc_02024A4C            ; 02024A3C 0200003a
	and      r1, r0, #1               ; 02024A40 011000e2
	orr      r0, r1, r0, rrx          ; 02024A44 600081e1
	add      ip, ip, #1               ; 02024A48 01c08ce2
.loc_02024A4C:
	cmp      r0, #0                   ; 02024A4C 000050e3
	subge    ip, ip, #1               ; 02024A50 01c04ca2
	ands     r1, r0, #0xff            ; 02024A54 ff1010e2
	add      r0, r0, r0               ; 02024A58 000080e0
	lsr      r0, r0, #9               ; 02024A5C a004a0e1
	orr      r0, r0, ip, lsl #23      ; 02024A60 8c0b80e1
	bxeq     lr                       ; 02024A64 1eff2f01
	tst      r1, #0x80                ; 02024A68 800011e3
	bxeq     lr                       ; 02024A6C 1eff2f01
	ands     r1, r1, #0x7f            ; 02024A70 7f1011e2
	andseq   r1, r0, #1               ; 02024A74 01101002
	addne    r0, r0, #1               ; 02024A78 01008012
	bx       lr                       ; 02024A7C 1eff2fe1
.loc_02024A80:
	mov      r0, r1                   ; 02024A80 0100a0e1
	bx       lr                       ; 02024A84 1eff2fe1
.loc_02024A88:
	cmp      r0, #0                   ; 02024A88 000050e3
	subsge   r3, r3, #1               ; 02024A8C 013053a2
	add      r0, r0, r0               ; 02024A90 000080e0
	orr      r0, r2, r0, lsr #9       ; 02024A94 a00482e1
	orr      r0, r0, r3, lsl #23      ; 02024A98 830b80e1
	bx       lr                       ; 02024A9C 1eff2fe1
.loc_02024AA0:
	cmp      r3, #0x100               ; 02024AA0 010c53e3
	movge    r2, #0x80000000          ; 02024AA4 0221a0a3
	movlt    r2, #0                   ; 02024AA8 0020a0b3
	mov      r0, #0xff000000          ; 02024AAC ff04a0e3
	orr      r0, r2, r0, lsr #1       ; 02024AB0 a00082e1
	bx       lr                       ; 02024AB4 1eff2fe1
.loc_02024AB8:
	mvn      r0, #0x80000000          ; 02024AB8 0201e0e3
	bx       lr                       ; 02024ABC 1eff2fe1
.loc_02024AC0:
	mov      r0, #0xff000000          ; 02024AC0 ff04a0e3
	orr      r0, r2, r0, lsr #1       ; 02024AC4 a00082e1
	bx       lr                       ; 02024AC8 1eff2fe1
.loc_02024ACC:
	mvn      r0, #0x80000000          ; 02024ACC 0201e0e3
	bx       lr                       ; 02024AD0 1eff2fe1


Thunk_02024AD4::
; Thunk/veneer: forwards control to another routine
; arm at 0x02024AD4, 0x8 bytes
; called from 0 known site(s)
	.arm
	mvn      r0, #0x80000000          ; 02024AD4 0201e0e3
	bx       lr                       ; 02024AD8 1eff2fe1


Sub_02024ADC::
; General logic (not yet identified)
; arm at 0x02024ADC, 0xC bytes
; called from 0 known site(s)
	.arm
	eor      r0, r0, r1               ; 02024ADC 010020e0
	eor      r1, r0, r1               ; 02024AE0 011020e0
	eor      r0, r0, r1               ; 02024AE4 010020e0


FloatSub::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02024AE8, 0x23C bytes
; called from 4 known site(s)
	.arm
	eors     r2, r0, r1               ; 02024AE8 012030e0
	eormi    r1, r1, #0x80000000      ; 02024AEC 02112142
	bmi      .loc_020248C4            ; 02024AF0 73ffff4a
.loc_02024AF4:
	subs     ip, r0, r1               ; 02024AF4 01c050e0
	eorlo    ip, ip, #0x80000000      ; 02024AF8 02c12c32
	sublo    r0, r0, ip               ; 02024AFC 0c004030
	addlo    r1, r1, ip               ; 02024B00 0c108130
	mov      r2, #0x80000000          ; 02024B04 0221a0e3
	lsr      r3, r0, #0x17            ; 02024B08 a03ba0e1
	orr      r0, r2, r0, lsl #8       ; 02024B0C 000482e1
	ands     ip, r3, #0xff            ; 02024B10 ffc013e2
	cmpne    ip, #0xff                ; 02024B14 ff005c13
	beq      .loc_02024C10            ; 02024B18 3c00000a
	lsr      ip, r1, #0x17            ; 02024B1C a1cba0e1
	orr      r1, r2, r1, lsl #8       ; 02024B20 011482e1
	ands     r2, ip, #0xff            ; 02024B24 ff201ce2
	beq      .loc_02024C50            ; 02024B28 4800000a
.loc_02024B2C:
	subs     ip, r3, ip               ; 02024B2C 0cc053e0
	beq      .loc_02024B74            ; 02024B30 0f00000a
	rsb      r2, ip, #0x20            ; 02024B34 20206ce2
	lsls     r2, r1, r2               ; 02024B38 1122b0e1
	lsr      r1, r1, ip               ; 02024B3C 311ca0e1
	orrne    r1, r1, #1               ; 02024B40 01108113
	subs     r0, r0, r1               ; 02024B44 010050e0
	bpl      .loc_02024BB8            ; 02024B48 1a00005a
	ands     r1, r0, #0xff            ; 02024B4C ff1010e2
	add      r0, r0, r0               ; 02024B50 000080e0
	lsr      r0, r0, #9               ; 02024B54 a004a0e1
	orr      r0, r0, r3, lsl #23      ; 02024B58 830b80e1
	tst      r1, #0x80                ; 02024B5C 800011e3
	bxeq     lr                       ; 02024B60 1eff2f01
	ands     r1, r1, #0x7f            ; 02024B64 7f1011e2
	andseq   r1, r0, #1               ; 02024B68 01101002
	addne    r0, r0, #1               ; 02024B6C 01008012
	bx       lr                       ; 02024B70 1eff2fe1
.loc_02024B74:
	subs     r0, r0, r1               ; 02024B74 010050e0
	beq      .loc_02024D1C            ; 02024B78 6700000a
	lsl      r2, r3, #0x17            ; 02024B7C 832ba0e1
	and      r2, r2, #0x80000000      ; 02024B80 022102e2
	bic      r3, r3, #0x100           ; 02024B84 013cc3e3
	clz      ip, r0                   ; 02024B88 10cf6fe1
	lsls     r0, r0, ip               ; 02024B8C 100cb0e1
	sub      r3, r3, ip               ; 02024B90 0c3043e0
	cmp      r3, #0                   ; 02024B94 000053e3
	bgt      .loc_02024BA8            ; 02024B98 020000ca
	rsb      r3, r3, #9               ; 02024B9C 093063e2
	orr      r0, r2, r0, lsr r3       ; 02024BA0 300382e1
	bx       lr                       ; 02024BA4 1eff2fe1
.loc_02024BA8:
	add      r0, r0, r0               ; 02024BA8 000080e0
	orr      r0, r2, r0, lsr #9       ; 02024BAC a00482e1
	orr      r0, r0, r3, lsl #23      ; 02024BB0 830b80e1
	bx       lr                       ; 02024BB4 1eff2fe1
.loc_02024BB8:
	lsl      r2, r3, #0x17            ; 02024BB8 832ba0e1
	and      r2, r2, #0x80000000      ; 02024BBC 022102e2
	bic      r3, r3, #0x100           ; 02024BC0 013cc3e3
	clz      ip, r0                   ; 02024BC4 10cf6fe1
	lsls     r0, r0, ip               ; 02024BC8 100cb0e1
	sub      r3, r3, ip               ; 02024BCC 0c3043e0
	cmp      r3, #0                   ; 02024BD0 000053e3
	bgt      .loc_02024BE4            ; 02024BD4 020000ca
	rsb      r3, r3, #9               ; 02024BD8 093063e2
	orr      r0, r2, r0, lsr r3       ; 02024BDC 300382e1
	bx       lr                       ; 02024BE0 1eff2fe1
.loc_02024BE4:
	ands     r1, r0, #0xff            ; 02024BE4 ff1010e2
	add      r0, r0, r0               ; 02024BE8 000080e0
	orr      r0, r2, r0, lsr #9       ; 02024BEC a00482e1
	orr      r0, r0, r3, lsl #23      ; 02024BF0 830b80e1
	bxeq     lr                       ; 02024BF4 1eff2f01
	tst      r1, #0x80                ; 02024BF8 800011e3
	bxeq     lr                       ; 02024BFC 1eff2f01
	ands     r1, r1, #0x7f            ; 02024C00 7f1011e2
	andseq   r1, r0, #1               ; 02024C04 01101002
	addne    r0, r0, #1               ; 02024C08 01008012
	bx       lr                       ; 02024C0C 1eff2fe1
.loc_02024C10:
	cmp      r3, #0x100               ; 02024C10 010c53e3
	movge    r2, #0x80000000          ; 02024C14 0221a0a3
	movlt    r2, #0                   ; 02024C18 0020a0b3
	ands     r3, r3, #0xff            ; 02024C1C ff3013e2
	beq      .loc_02024C78            ; 02024C20 1400000a
	lsls     r0, r0, #1               ; 02024C24 8000b0e1
	bne      .loc_02024D50            ; 02024C28 4800001a
	lsr      ip, r1, #0x17            ; 02024C2C a1cba0e1
	lsl      r1, r1, #9               ; 02024C30 8114a0e1
	ands     ip, ip, #0xff            ; 02024C34 ffc01ce2
	beq      .loc_02024D44            ; 02024C38 4100000a
	cmp      ip, #0xff                ; 02024C3C ff005ce3
	blt      .loc_02024D44            ; 02024C40 3f0000ba
	cmp      r1, #0                   ; 02024C44 000051e3
	beq      .loc_02024D58            ; 02024C48 4200000a
	b        .loc_02024D50            ; 02024C4C 3f0000ea
.loc_02024C50:
	cmp      ip, #0x100               ; 02024C50 010c5ce3
	movge    r2, #0x80000000          ; 02024C54 0221a0a3
	movlt    r2, #0                   ; 02024C58 0020a0b3
	and      r3, r3, #0xff            ; 02024C5C ff3003e2
	ands     ip, ip, #0xff            ; 02024C60 ffc01ce2
	beq      .loc_02024CE0            ; 02024C64 1d00000a
.loc_02024C68:
	eor      r2, r2, #0x80000000      ; 02024C68 022122e2
	lsls     r1, r1, #1               ; 02024C6C 8110b0e1
	bne      .loc_02024D50            ; 02024C70 3600001a
	b        .loc_02024D44            ; 02024C74 320000ea
.loc_02024C78:
	lsls     r0, r0, #1               ; 02024C78 8000b0e1
	beq      .loc_02024CB0            ; 02024C7C 0b00000a
	lsr      r0, r0, #1               ; 02024C80 a000a0e1
	mov      r3, #1                   ; 02024C84 0130a0e3
	lsr      ip, r1, #0x17            ; 02024C88 a1cba0e1
	lsl      r1, r1, #8               ; 02024C8C 0114a0e1
	ands     ip, ip, #0xff            ; 02024C90 ffc01ce2
	beq      .loc_02024CE0            ; 02024C94 1100000a
	cmp      ip, #0xff                ; 02024C98 ff005ce3
	beq      .loc_02024C68            ; 02024C9C f1ffff0a
	orr      r1, r1, #0x80000000      ; 02024CA0 021181e3
	orr      r3, r3, r2, lsr #23      ; 02024CA4 a23b83e1
	orr      ip, ip, r2, lsr #23      ; 02024CA8 a2cb8ce1
	b        .loc_02024B2C            ; 02024CAC 9effffea
.loc_02024CB0:
	lsr      r3, r1, #0x17            ; 02024CB0 a13ba0e1
	lsl      r0, r1, #9               ; 02024CB4 8104a0e1
	ands     r2, r3, #0xff            ; 02024CB8 ff2013e2
	beq      .loc_02024CD4            ; 02024CBC 0400000a
	cmp      r2, #0xff                ; 02024CC0 ff0052e3
	blt      .loc_02024CFC            ; 02024CC4 0c0000ba
	cmp      r0, #0                   ; 02024CC8 000050e3
	bne      .loc_02024D3C            ; 02024CCC 1a00001a
	b        .loc_02024D44            ; 02024CD0 1b0000ea
.loc_02024CD4:
	cmp      r0, #0                   ; 02024CD4 000050e3
	beq      .loc_02024D1C            ; 02024CD8 0f00000a
	b        .loc_02024CFC            ; 02024CDC 060000ea
.loc_02024CE0:
	lsls     r1, r1, #1               ; 02024CE0 8110b0e1
	beq      .loc_02024D04            ; 02024CE4 0600000a
	lsr      r1, r1, #1               ; 02024CE8 a110a0e1
	mov      ip, #1                   ; 02024CEC 01c0a0e3
	orr      ip, ip, r2, lsr #23      ; 02024CF0 a2cb8ce1
	orr      r3, r3, r2, lsr #23      ; 02024CF4 a23b83e1
	b        .loc_02024B2C            ; 02024CF8 8bffffea
.loc_02024CFC:
	mov      r0, r1                   ; 02024CFC 0100a0e1
	bx       lr                       ; 02024D00 1eff2fe1
.loc_02024D04:
	cmp      r0, #0                   ; 02024D04 000050e3
	subsge   r3, r3, #1               ; 02024D08 013053a2
	add      r0, r0, r0               ; 02024D0C 000080e0
	orr      r0, r2, r0, lsr #9       ; 02024D10 a00482e1
	orr      r0, r0, r3, lsl #23      ; 02024D14 830b80e1
	bx       lr                       ; 02024D18 1eff2fe1
.loc_02024D1C:
	mov      r0, #0                   ; 02024D1C 0000a0e3
	bx       lr                       ; 02024D20 1eff2fe1


Sub_02024D24::
; Leaf function (calls nothing)
; arm at 0x02024D24, 0x3C bytes
; called from 0 known site(s)
	.arm
	cmp      r0, #0                   ; 02024D24 000050e3
	subsge   r3, r3, #1               ; 02024D28 013053a2
	add      r0, r0, r0               ; 02024D2C 000080e0
	lsr      r0, r0, #9               ; 02024D30 a004a0e1
	orr      r0, r0, r3, lsl #23      ; 02024D34 830b80e1
	bx       lr                       ; 02024D38 1eff2fe1
.loc_02024D3C:
	mvn      r0, #0x80000000          ; 02024D3C 0201e0e3
	bx       lr                       ; 02024D40 1eff2fe1
.loc_02024D44:
	mov      r0, #0xff000000          ; 02024D44 ff04a0e3
	orr      r0, r2, r0, lsr #1       ; 02024D48 a00082e1
	bx       lr                       ; 02024D4C 1eff2fe1
.loc_02024D50:
	mvn      r0, #0x80000000          ; 02024D50 0201e0e3
	bx       lr                       ; 02024D54 1eff2fe1
.loc_02024D58:
	mvn      r0, #0x80000000          ; 02024D58 0201e0e3
	bx       lr                       ; 02024D5C 1eff2fe1


Sub_02024D60::
; General logic (not yet identified)
; arm at 0x02024D60, 0xC bytes
; called from 0 known site(s)
	.arm
	eor      r0, r0, r1               ; 02024D60 010020e0
	eor      r1, r0, r1               ; 02024D64 011020e0
	eor      r0, r0, r1               ; 02024D68 010020e0


FloatDiv::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02024D6C, 0x3B8 bytes
; called from 0 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 02024D6C 00402de9
	mov      ip, #0xff                ; 02024D70 ffc0a0e3
	ands     r3, ip, r0, lsr #23      ; 02024D74 a03b1ce0
	cmpne    r3, #0xff                ; 02024D78 ff005313
	beq      .loc_02024F40            ; 02024D7C 6f00000a
	ands     ip, ip, r1, lsr #23      ; 02024D80 a1cb1ce0
	cmpne    ip, #0xff                ; 02024D84 ff005c13
	beq      .loc_02024F7C            ; 02024D88 7b00000a
	orr      r1, r1, #0x800000        ; 02024D8C 021581e3
	orr      r0, r0, #0x800000        ; 02024D90 020580e3
	bic      r2, r0, #0xff000000      ; 02024D94 ff24c0e3
	bic      lr, r1, #0xff000000      ; 02024D98 ffe4c1e3
.loc_02024D9C:
	cmp      r2, lr                   ; 02024D9C 0e0052e1
	lsllo    r2, r2, #1               ; 02024DA0 8220a031
	sublo    r3, r3, #1               ; 02024DA4 01304332
	teq      r0, r1                   ; 02024DA8 010030e1
	sub      r0, pc, #0x94            ; 02024DAC 94004fe2
	ldrb     r1, [r0, lr, lsr #15]    ; 02024DB0 ae17d0e7
	rsb      lr, lr, #0               ; 02024DB4 00e06ee2
	asr      r0, lr, #1               ; 02024DB8 ce00a0e1
	mul      r0, r1, r0               ; 02024DBC 910000e0
	add      r0, r0, #0x80000000      ; 02024DC0 020180e2
	lsr      r0, r0, #6               ; 02024DC4 2003a0e1
	mul      r0, r1, r0               ; 02024DC8 910000e0
	lsr      r0, r0, #0xe             ; 02024DCC 2007a0e1
	mul      r1, lr, r0               ; 02024DD0 9e0001e0
	sub      ip, r3, ip               ; 02024DD4 0cc043e0
	lsr      r1, r1, #0xc             ; 02024DD8 2116a0e1
	mul      r1, r0, r1               ; 02024DDC 900101e0
	lsl      r0, r0, #0xe             ; 02024DE0 0007a0e1
	add      r0, r0, r1, lsr #15      ; 02024DE4 a10780e0
	umull    r1, r0, r2, r0           ; 02024DE8 921080e0
	mov      r3, r0                   ; 02024DEC 0030a0e1
	orrmi    r0, r0, #0x80000000      ; 02024DF0 02018043
	adds     ip, ip, #0x7e            ; 02024DF4 7ec09ce2
	bmi      .loc_02025044            ; 02024DF8 9100004a
	cmp      ip, #0xfe                ; 02024DFC fe005ce3
	bge      .loc_020250F8            ; 02024E00 bc0000aa
	add      r0, r0, ip, lsl #23      ; 02024E04 8c0b80e0
	lsr      ip, r1, #0x1c            ; 02024E08 21cea0e1
	cmp      ip, #7                   ; 02024E0C 07005ce3
	beq      .loc_02024F20            ; 02024E10 4200000a
	add      r0, r0, r1, lsr #31      ; 02024E14 a10f80e0
	ldm      sp!, {lr}                ; 02024E18 0040bde8
	bx       lr                       ; 02024E1C 1eff2fe1
	.word    0xFDFEFFFF          ; 02024E20
	.word    0xF9FAFBFC          ; 02024E24
	.word    0xF5F6F7F8          ; 02024E28
	.word    0xF1F2F3F4          ; 02024E2C
	.word    0xEEEFF0F0          ; 02024E30
	.word    0xEAEBECED          ; 02024E34
	.word    0xE7E8E9EA          ; 02024E38
	.word    0xE4E5E6E6          ; 02024E3C
	.word    0xE1E2E2E3          ; 02024E40
	.word    0xDEDFDFE0          ; 02024E44
	.word    0xDBDCDCDD          ; 02024E48
	.word    0xD8D9D9DA          ; 02024E4C
	.word    0xD5D6D7D7          ; 02024E50
	.word    0xD2D3D4D4          ; 02024E54
	.word    0xD0D0D1D2          ; 02024E58
	.word    0xCDCECECF          ; 02024E5C
	.word    0xCBCBCCCC          ; 02024E60
	.word    0xC8C9C9CA          ; 02024E64
	.word    0xC6C6C7C8          ; 02024E68
	.word    0xC3C4C5C5          ; 02024E6C
	.word    0xC1C2C2C3          ; 02024E70
	.word    0xBFBFC0C0          ; 02024E74
	.word    0xBDBDBEBE          ; 02024E78
	.word    0xBABBBCBC          ; 02024E7C
	.word    0xB8B9B9BA          ; 02024E80
	.word    0xB6B7B7B8          ; 02024E84
	.word    0xB4B5B5B6          ; 02024E88
	.word    0xB2B3B3B4          ; 02024E8C
	.word    0xB0B1B1B2          ; 02024E90
	.word    0xAFAFAFB0          ; 02024E94
	.word    0xADADAEAE          ; 02024E98
	.word    0xABABACAC          ; 02024E9C
	.word    0xA9AAAAAA          ; 02024EA0
	.word    0xA7A8A8A9          ; 02024EA4
	.word    0xA6A6A7A7          ; 02024EA8
	.word    0xA4A4A5A5          ; 02024EAC
	.word    0xA2A3A3A4          ; 02024EB0
	.word    0xA1A1A2A2          ; 02024EB4
	.word    0x9FA0A0A0          ; 02024EB8
	.word    0x9E9E9E9F          ; 02024EBC
	.word    0x9C9D9D9D          ; 02024EC0
	.word    0x9B9B9B9C          ; 02024EC4
	.word    0x999A9A9A          ; 02024EC8
	.word    0x98989999          ; 02024ECC
	.word    0x96979798          ; 02024ED0
	.word    0x95959696          ; 02024ED4
	.word    0x94949495          ; 02024ED8
	.word    0x92939393          ; 02024EDC
	.word    0x91919292          ; 02024EE0
	.word    0x90909191          ; 02024EE4
	.word    0x8F8F8F90          ; 02024EE8
	.word    0x8D8E8E8E          ; 02024EEC
	.word    0x8C8C8D8D          ; 02024EF0
	.word    0x8B8B8C8C          ; 02024EF4
	.word    0x8A8A8A8B          ; 02024EF8
	.word    0x8989898A          ; 02024EFC
	.word    0x88888888          ; 02024F00
	.word    0x86878787          ; 02024F04
	.word    0x85868686          ; 02024F08
	.word    0x84858585          ; 02024F0C
	.word    0x83838484          ; 02024F10
	.word    0x82828383          ; 02024F14
	.word    0x81818282          ; 02024F18
	.word    0x80808181          ; 02024F1C
.loc_02024F20:
	lsl      r1, r3, #1               ; 02024F20 8310a0e1
	add      r1, r1, #1               ; 02024F24 011081e2
	rsb      lr, lr, #0               ; 02024F28 00e06ee2
	mul      r1, lr, r1               ; 02024F2C 9e0101e0
	cmp      r1, r2, lsl #24          ; 02024F30 020c51e1
	addmi    r0, r0, #1               ; 02024F34 01008042
	ldm      sp!, {lr}                ; 02024F38 0040bde8
	bx       lr                       ; 02024F3C 1eff2fe1
.loc_02024F40:
	eor      lr, r0, r1               ; 02024F40 01e020e0
	and      lr, lr, #0x80000000      ; 02024F44 02e10ee2
	cmp      r3, #0                   ; 02024F48 000053e3
	beq      .loc_02024F98            ; 02024F4C 1100000a
	lsls     r0, r0, #9               ; 02024F50 8004b0e1
	bne      .loc_020250E0            ; 02024F54 6100001a
	lsr      ip, r1, #0x17            ; 02024F58 a1cba0e1
	lsl      r1, r1, #9               ; 02024F5C 8114a0e1
	ands     ip, ip, #0xff            ; 02024F60 ffc01ce2
	beq      .loc_020250D0            ; 02024F64 5900000a
	cmp      ip, #0xff                ; 02024F68 ff005ce3
	blt      .loc_020250D0            ; 02024F6C 570000ba
	cmp      r1, #0                   ; 02024F70 000051e3
	beq      .loc_020250EC            ; 02024F74 5c00000a
	b        .loc_020250C8            ; 02024F78 520000ea
.loc_02024F7C:
	eor      lr, r0, r1               ; 02024F7C 01e020e0
	and      lr, lr, #0x80000000      ; 02024F80 02e10ee2
	cmp      ip, #0                   ; 02024F84 00005ce3
	beq      .loc_02024FFC            ; 02024F88 1b00000a
.loc_02024F8C:
	lsls     r1, r1, #9               ; 02024F8C 8114b0e1
	bne      .loc_020250C8            ; 02024F90 4c00001a
	b        .loc_02025118            ; 02024F94 5f0000ea
.loc_02024F98:
	lsls     r2, r0, #9               ; 02024F98 8024b0e1
	beq      .loc_02024FCC            ; 02024F9C 0a00000a
	clz      r3, r2                   ; 02024FA0 123f6fe1
	lsls     r2, r2, r3               ; 02024FA4 1223b0e1
	rsb      r3, r3, #0               ; 02024FA8 003063e2
	lsr      r2, r2, #8               ; 02024FAC 2224a0e1
	ands     ip, ip, r1, lsr #23      ; 02024FB0 a1cb1ce0
	beq      .loc_02025024            ; 02024FB4 1a00000a
	cmp      ip, #0xff                ; 02024FB8 ff005ce3
	beq      .loc_02024F8C            ; 02024FBC f2ffff0a
	orr      r1, r1, #0x800000        ; 02024FC0 021581e3
	bic      lr, r1, #0xff000000      ; 02024FC4 ffe4c1e3
	b        .loc_02024D9C            ; 02024FC8 73ffffea
.loc_02024FCC:
	lsr      ip, r1, #0x17            ; 02024FCC a1cba0e1
	lsl      r1, r1, #9               ; 02024FD0 8114a0e1
	ands     ip, ip, #0xff            ; 02024FD4 ffc01ce2
	beq      .loc_02024FF0            ; 02024FD8 0400000a
	cmp      ip, #0xff                ; 02024FDC ff005ce3
	blt      .loc_02025118            ; 02024FE0 4c0000ba
	cmp      r1, #0                   ; 02024FE4 000051e3
	beq      .loc_02025118            ; 02024FE8 4a00000a
	b        .loc_020250C8            ; 02024FEC 350000ea
.loc_02024FF0:
	cmp      r1, #0                   ; 02024FF0 000051e3
	beq      .loc_020250EC            ; 02024FF4 3c00000a
	b        .loc_02025118            ; 02024FF8 460000ea
.loc_02024FFC:
	lsls     ip, r1, #9               ; 02024FFC 81c4b0e1
	beq      .loc_020250D0            ; 02025000 3200000a
	mov      lr, ip                   ; 02025004 0ce0a0e1
	clz      ip, lr                   ; 02025008 1ecf6fe1
	lsls     lr, lr, ip               ; 0202500C 1eecb0e1
	rsb      ip, ip, #0               ; 02025010 00c06ce2
	lsr      lr, lr, #8               ; 02025014 2ee4a0e1
	orr      r0, r0, #0x800000        ; 02025018 020580e3
	bic      r2, r0, #0xff000000      ; 0202501C ff24c0e3
	b        .loc_02024D9C            ; 02025020 5dffffea
.loc_02025024:
	lsls     ip, r1, #9               ; 02025024 81c4b0e1
	beq      .loc_020250D0            ; 02025028 2800000a
	mov      lr, ip                   ; 0202502C 0ce0a0e1
	clz      ip, lr                   ; 02025030 1ecf6fe1
	lsls     lr, lr, ip               ; 02025034 1eecb0e1
	rsb      ip, ip, #0               ; 02025038 00c06ce2
	lsr      lr, lr, #8               ; 0202503C 2ee4a0e1
	b        .loc_02024D9C            ; 02025040 55ffffea
.loc_02025044:
	and      r0, r0, #0x80000000      ; 02025044 020100e2
	cmn      ip, #0x18                ; 02025048 18007ce3
	beq      .loc_020250B8            ; 0202504C 1900000a
	bmi      .loc_02025110            ; 02025050 2e00004a
	add      r1, ip, #0x17            ; 02025054 17108ce2
	lsl      r2, r2, r1               ; 02025058 1221a0e1
	rsb      ip, ip, #0               ; 0202505C 00c06ce2
	lsr      r3, r3, ip               ; 02025060 333ca0e1
	orr      r0, r0, r3               ; 02025064 030080e1
	rsb      lr, lr, #0               ; 02025068 00e06ee2
	mul      r1, lr, r3               ; 0202506C 9e0301e0
	cmp      r1, r2                   ; 02025070 020051e1
	ldmeq    sp!, {lr}                ; 02025074 0040bd08
	bxeq     lr                       ; 02025078 1eff2f01
	add      r1, r1, lr               ; 0202507C 0e1081e0
	cmp      r1, r2                   ; 02025080 020051e1
	beq      .loc_020250AC            ; 02025084 0800000a
	addmi    r0, r0, #1               ; 02025088 01008042
	subpl    r1, r1, lr               ; 0202508C 0e104150
	add      r1, lr, r1, lsl #1       ; 02025090 81108ee0
	cmp      r1, r2, lsl #1           ; 02025094 820051e1
	and      r3, r0, #1               ; 02025098 013000e2
	addmi    r0, r0, #1               ; 0202509C 01008042
	addeq    r0, r0, r3               ; 020250A0 03008000
	ldm      sp!, {lr}                ; 020250A4 0040bde8
	bx       lr                       ; 020250A8 1eff2fe1
.loc_020250AC:
	add      r0, r0, #1               ; 020250AC 010080e2
	ldm      sp!, {lr}                ; 020250B0 0040bde8
	bx       lr                       ; 020250B4 1eff2fe1
.loc_020250B8:
	cmn      r2, lr                   ; 020250B8 0e0072e1
	addne    r0, r0, #1               ; 020250BC 01008012
	ldm      sp!, {lr}                ; 020250C0 0040bde8
	bx       lr                       ; 020250C4 1eff2fe1
.loc_020250C8:
	mov      r0, r1                   ; 020250C8 0100a0e1
	b        .loc_020250E0            ; 020250CC 030000ea
.loc_020250D0:
	mov      r0, #0xff000000          ; 020250D0 ff04a0e3
	orr      r0, lr, r0, lsr #1       ; 020250D4 a0008ee1
	ldm      sp!, {lr}                ; 020250D8 0040bde8
	bx       lr                       ; 020250DC 1eff2fe1
.loc_020250E0:
	mvn      r0, #0x80000000          ; 020250E0 0201e0e3
	ldm      sp!, {lr}                ; 020250E4 0040bde8
	bx       lr                       ; 020250E8 1eff2fe1
.loc_020250EC:
	mvn      r0, #0x80000000          ; 020250EC 0201e0e3
	ldm      sp!, {lr}                ; 020250F0 0040bde8
	bx       lr                       ; 020250F4 1eff2fe1
.loc_020250F8:
	tst      r0, #0x80000000          ; 020250F8 020110e3
	mov      r0, #0xff000000          ; 020250FC ff04a0e3
	asrne    r0, r0, #1               ; 02025100 c000a011
	lsreq    r0, r0, #1               ; 02025104 a000a001
	ldm      sp!, {lr}                ; 02025108 0040bde8
	bx       lr                       ; 0202510C 1eff2fe1
.loc_02025110:
	ldm      sp!, {lr}                ; 02025110 0040bde8
	bx       lr                       ; 02025114 1eff2fe1
.loc_02025118:
	mov      r0, lr                   ; 02025118 0e00a0e1
	ldm      sp!, {lr}                ; 0202511C 0040bde8
	bx       lr                       ; 02025120 1eff2fe1


Sub_02025124::
; Leaf function (calls nothing)
; arm at 0x02025124, 0x18 bytes
; called from 0 known site(s)
	.arm
	eor      r1, r1, r3               ; 02025124 031021e0
	eor      r3, r1, r3               ; 02025128 033021e0
	eor      r1, r1, r3               ; 0202512C 031021e0
	eor      r0, r0, r2               ; 02025130 020020e0
	eor      r2, r0, r2               ; 02025134 022020e0
	eor      r0, r0, r2               ; 02025138 020020e0


Sub_0202513C::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0202513C, 0x544 bytes
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0202513C 70402de9
	ldr      lr, [pc, #0x534]         ; 02025140 34e59fe5
	eor      r4, r1, r3               ; 02025144 034021e0
	ands     ip, lr, r1, lsr #19      ; 02025148 a1c91ee0
	cmpne    ip, lr                   ; 0202514C 0e005c11
	beq      .loc_020254E8            ; 02025150 e400000a
	bic      r1, r1, lr, lsl #20      ; 02025154 0e1ac1e1
	orr      r1, r1, #0x100000        ; 02025158 011681e3
	add      ip, ip, r4, lsr #31      ; 0202515C a4cf8ce0
.loc_02025160:
	ands     r4, lr, r3, lsr #19      ; 02025160 a3491ee0
	cmpne    r4, lr                   ; 02025164 0e005411
	beq      .loc_02025580            ; 02025168 0401000a
	bic      r3, r3, lr, lsl #20      ; 0202516C 0e3ac3e1
	orr      r3, r3, #0x100000        ; 02025170 013683e3
.loc_02025174:
	sub      ip, ip, r4               ; 02025174 04c04ce0
	cmp      r1, r3                   ; 02025178 030051e1
	cmpeq    r0, r2                   ; 0202517C 02005001
	bhs      .loc_02025190            ; 02025180 0200002a
	adds     r0, r0, r0               ; 02025184 000090e0
	adc      r1, r1, r1               ; 02025188 0110a1e0
	sub      ip, ip, #2               ; 0202518C 02c04ce2
.loc_02025190:
	sub      r4, pc, #0x24            ; 02025190 24404fe2
	ldrb     lr, [r4, r3, lsr #12]    ; 02025194 23e6d4e7
	rsbs     r2, r2, #0               ; 02025198 002072e2
	rsc      r3, r3, #0               ; 0202519C 0030e3e2
	mov      r4, #0x20000000          ; 020251A0 0242a0e3
	mla      r5, lr, r3, r4           ; 020251A4 9e4325e0
	lsl      r6, r3, #0xa             ; 020251A8 0365a0e1
	lsr      r5, r5, #7               ; 020251AC a553a0e1
	mul      lr, r5, lr               ; 020251B0 950e0ee0
	orr      r6, r6, r2, lsr #22      ; 020251B4 226b86e1
	lsr      lr, lr, #0xd             ; 020251B8 aee6a0e1
	mul      r5, lr, r6               ; 020251BC 9e0605e0
	lsl      r6, r1, #0xa             ; 020251C0 0165a0e1
	orr      r6, r6, r0, lsr #22      ; 020251C4 206b86e1
	lsr      r5, r5, #0x10            ; 020251C8 2558a0e1
	mul      r5, lr, r5               ; 020251CC 9e0505e0
	lsl      lr, lr, #0xe             ; 020251D0 0ee7a0e1
	add      lr, lr, r5, lsr #16      ; 020251D4 25e88ee0
	umull    r5, r6, lr, r6           ; 020251D8 9e5686e0
	umull    r4, r5, r6, r2           ; 020251DC 964285e0
	mla      r5, r3, r6, r5           ; 020251E0 935625e0
	lsr      r4, r4, #0x1a            ; 020251E4 244da0e1
	orr      r4, r4, r5, lsl #6       ; 020251E8 054384e1
	add      r4, r4, r0, lsl #2       ; 020251EC 004184e0
	umull    lr, r5, r4, lr           ; 020251F0 94ee85e0
	mov      r4, #0                   ; 020251F4 0040a0e3
	adds     r5, r5, r6, lsl #24      ; 020251F8 065c95e0
	adc      r4, r4, r6, lsr #8       ; 020251FC 2644a4e0
	cmp      ip, #0x800               ; 02025200 020b5ce3
	bge      .loc_02025374            ; 02025204 5a0000aa
	add      ip, ip, #0x7f0           ; 02025208 7fce8ce2
	adds     ip, ip, #0xc             ; 0202520C 0cc09ce2
	bmi      .loc_0202538C            ; 02025210 5d00004a
	orr      r1, r4, ip, lsl #31      ; 02025214 8c1f84e1
	bic      ip, ip, #1               ; 02025218 01c0cce3
	add      r1, r1, ip, lsl #19      ; 0202521C 8c1981e0
	tst      lr, #0x80000000          ; 02025220 02011ee3
	bne      .loc_02025264            ; 02025224 0e00001a
	rsbs     r2, r2, #0               ; 02025228 002072e2
	lsl      r4, r4, #1               ; 0202522C 8440a0e1
	add      r4, r4, r5, lsr #31      ; 02025230 a54f84e0
	mul      lr, r2, r4               ; 02025234 92040ee0
	mov      r6, #0                   ; 02025238 0060a0e3
	lsl      r4, r5, #1               ; 0202523C 8540a0e1
	orr      r4, r4, #1               ; 02025240 014084e3
	umlal    r6, lr, r4, r2           ; 02025244 9462aee0
	rsc      r3, r3, #0               ; 02025248 0030e3e2
	mla      lr, r4, r3, lr           ; 0202524C 94e32ee0
	cmp      lr, r0, lsl #21          ; 02025250 800a5ee1
	bmi      .loc_02025264            ; 02025254 0200004a
	mov      r0, r5                   ; 02025258 0500a0e1
	pop      {r4, r5, r6, lr}         ; 0202525C 7040bde8
	bx       lr                       ; 02025260 1eff2fe1
.loc_02025264:
	adds     r0, r5, #1               ; 02025264 010095e2
	adc      r1, r1, #0               ; 02025268 0010a1e2
	pop      {r4, r5, r6, lr}         ; 0202526C 7040bde8
	bx       lr                       ; 02025270 1eff2fe1
	.word    0xFDFEFFFF          ; 02025274
	.word    0xF9FAFBFC          ; 02025278
	.word    0xF5F6F7F8          ; 0202527C
	.word    0xF1F2F3F4          ; 02025280
	.word    0xEEEFF0F0          ; 02025284
	.word    0xEAEBECED          ; 02025288
	.word    0xE7E8E9EA          ; 0202528C
	.word    0xE4E5E6E6          ; 02025290
	.word    0xE1E2E2E3          ; 02025294
	.word    0xDEDFDFE0          ; 02025298
	.word    0xDBDCDCDD          ; 0202529C
	.word    0xD8D9D9DA          ; 020252A0
	.word    0xD5D6D7D7          ; 020252A4
	.word    0xD2D3D4D4          ; 020252A8
	.word    0xD0D0D1D2          ; 020252AC
	.word    0xCDCECECF          ; 020252B0
	.word    0xCBCBCCCC          ; 020252B4
	.word    0xC8C9C9CA          ; 020252B8
	.word    0xC6C6C7C8          ; 020252BC
	.word    0xC3C4C5C5          ; 020252C0
	.word    0xC1C2C2C3          ; 020252C4
	.word    0xBFBFC0C0          ; 020252C8
	.word    0xBDBDBEBE          ; 020252CC
	.word    0xBABBBCBC          ; 020252D0
	.word    0xB8B9B9BA          ; 020252D4
	.word    0xB6B7B7B8          ; 020252D8
	.word    0xB4B5B5B6          ; 020252DC
	.word    0xB2B3B3B4          ; 020252E0
	.word    0xB0B1B1B2          ; 020252E4
	.word    0xAFAFAFB0          ; 020252E8
	.word    0xADADAEAE          ; 020252EC
	.word    0xABABACAC          ; 020252F0
	.word    0xA9AAAAAA          ; 020252F4
	.word    0xA7A8A8A9          ; 020252F8
	.word    0xA6A6A7A7          ; 020252FC
	.word    0xA4A4A5A5          ; 02025300
	.word    0xA2A3A3A4          ; 02025304
	.word    0xA1A1A2A2          ; 02025308
	.word    0x9FA0A0A0          ; 0202530C
	.word    0x9E9E9E9F          ; 02025310
	.word    0x9C9D9D9D          ; 02025314
	.word    0x9B9B9B9C          ; 02025318
	.word    0x999A9A9A          ; 0202531C
	.word    0x98989999          ; 02025320
	.word    0x96979798          ; 02025324
	.word    0x95959696          ; 02025328
	.word    0x94949495          ; 0202532C
	.word    0x92939393          ; 02025330
	.word    0x91919292          ; 02025334
	.word    0x90909191          ; 02025338
	.word    0x8F8F8F90          ; 0202533C
	.word    0x8D8E8E8E          ; 02025340
	.word    0x8C8C8D8D          ; 02025344
	.word    0x8B8B8C8C          ; 02025348
	.word    0x8A8A8A8B          ; 0202534C
	.word    0x8989898A          ; 02025350
	.word    0x88888888          ; 02025354
	.word    0x86878787          ; 02025358
	.word    0x85868686          ; 0202535C
	.word    0x84858585          ; 02025360
	.word    0x83838484          ; 02025364
	.word    0x82828383          ; 02025368
	.word    0x81818282          ; 0202536C
	.word    0x80808181          ; 02025370
.loc_02025374:
	lsls     r1, ip, #0x1f            ; 02025374 8c1fb0e1
	orr      r1, r1, #0x7f000000      ; 02025378 7f1481e3
	orr      r1, r1, #0xf00000        ; 0202537C 0f1681e3
	mov      r0, #0                   ; 02025380 0000a0e3
	pop      {r4, r5, r6, lr}         ; 02025384 7040bde8
	bx       lr                       ; 02025388 1eff2fe1
.loc_0202538C:
	mvn      r6, ip, asr #1           ; 0202538C cc60e0e1
	cmp      r6, #0x34                ; 02025390 340056e3
	bgt      .loc_020254D8            ; 02025394 4f0000ca
	beq      .loc_020254B4            ; 02025398 4500000a
	cmp      r6, #0x14                ; 0202539C 140056e3
	bge      .loc_020253D4            ; 020253A0 0b0000aa
	rsb      r6, r6, #0x13            ; 020253A4 136066e2
	lsl      lr, r0, r6               ; 020253A8 10e6a0e1
	rsb      r6, r6, #0x14            ; 020253AC 146066e2
	lsr      r0, r5, r6               ; 020253B0 3506a0e1
	rsb      r6, r6, #0x20            ; 020253B4 206066e2
	orr      r0, r0, r4, lsl r6       ; 020253B8 140680e1
	rsb      r6, r6, #0x20            ; 020253BC 206066e2
	lsr      r4, r4, r6               ; 020253C0 3446a0e1
	orr      r1, r4, ip, lsl #31      ; 020253C4 8c1f84e1
	mov      ip, lr                   ; 020253C8 0ec0a0e1
	mov      lr, #0                   ; 020253CC 00e0a0e3
	b        .loc_02025404            ; 020253D0 0b0000ea
.loc_020253D4:
	rsb      r6, r6, #0x33            ; 020253D4 336066e2
	lsl      lr, r1, r6               ; 020253D8 11e6a0e1
	lsl      r1, ip, #0x1f            ; 020253DC 8c1fa0e1
	rsb      r6, r6, #0x20            ; 020253E0 206066e2
	orr      ip, lr, r0, lsr r6       ; 020253E4 30c68ee1
	rsb      r6, r6, #0x20            ; 020253E8 206066e2
	lsl      lr, r0, r6               ; 020253EC 10e6a0e1
	lsr      r5, r5, #0x15            ; 020253F0 a55aa0e1
	orr      r5, r5, r4, lsl #11      ; 020253F4 845585e1
	rsb      r6, r6, #0x1f            ; 020253F8 1f6066e2
	lsr      r0, r5, r6               ; 020253FC 3506a0e1
	mov      r4, #0                   ; 02025400 0040a0e3
.loc_02025404:
	rsbs     r2, r2, #0               ; 02025404 002072e2
	mul      r4, r2, r4               ; 02025408 920404e0
	mov      r5, #0                   ; 0202540C 0050a0e3
	umlal    r5, r4, r2, r0           ; 02025410 9250a4e0
	rsc      r3, r3, #0               ; 02025414 0030e3e2
	mla      r4, r0, r3, r4           ; 02025418 904324e0
	cmp      r4, ip                   ; 0202541C 0c0054e1
	cmpeq    r5, lr                   ; 02025420 0e005501
	popeq    {r4, r5, r6, lr}         ; 02025424 7040bd08
	bxeq     lr                       ; 02025428 1eff2f01
	adds     r5, r5, r2               ; 0202542C 025095e0
	adc      r4, r4, r3               ; 02025430 0340a4e0
	cmp      r4, ip                   ; 02025434 0c0054e1
	bmi      .loc_020254A8            ; 02025438 1a00004a
	bne      .loc_0202544C            ; 0202543C 0200001a
	cmp      r5, lr                   ; 02025440 0e0055e1
	beq      .loc_02025498            ; 02025444 1300000a
	blo      .loc_020254A8            ; 02025448 1600003a
.loc_0202544C:
	subs     r5, r5, r2               ; 0202544C 025055e0
	sbc      r4, r4, r3               ; 02025450 0340c4e0
.loc_02025454:
	adds     r5, r5, r5               ; 02025454 055095e0
	adc      r4, r4, r4               ; 02025458 0440a4e0
	adds     r5, r5, r2               ; 0202545C 025095e0
	adc      r4, r4, r3               ; 02025460 0340a4e0
	adds     lr, lr, lr               ; 02025464 0ee09ee0
	adc      ip, ip, ip               ; 02025468 0cc0ace0
	cmp      r4, ip                   ; 0202546C 0c0054e1
	bmi      .loc_02025498            ; 02025470 0800004a
	popne    {r4, r5, r6, lr}         ; 02025474 7040bd18
	bxne     lr                       ; 02025478 1eff2f11
	cmp      r5, lr                   ; 0202547C 0e0055e1
	blo      .loc_02025498            ; 02025480 0400003a
	popne    {r4, r5, r6, lr}         ; 02025484 7040bd18
	bxne     lr                       ; 02025488 1eff2f11
	tst      r0, #1                   ; 0202548C 010010e3
	popeq    {r4, r5, r6, lr}         ; 02025490 7040bd08
	bxeq     lr                       ; 02025494 1eff2f01
.loc_02025498:
	adds     r0, r0, #1               ; 02025498 010090e2
	adc      r1, r1, #0               ; 0202549C 0010a1e2
	pop      {r4, r5, r6, lr}         ; 020254A0 7040bde8
	bx       lr                       ; 020254A4 1eff2fe1
.loc_020254A8:
	adds     r0, r0, #1               ; 020254A8 010090e2
	adc      r1, r1, #0               ; 020254AC 0010a1e2
	b        .loc_02025454            ; 020254B0 e7ffffea
.loc_020254B4:
	rsbs     r2, r2, #0               ; 020254B4 002072e2
	rsc      r3, r3, #0               ; 020254B8 0030e3e2
	cmp      r1, r3                   ; 020254BC 030051e1
	cmpeq    r0, r2                   ; 020254C0 02005001
	lsl      r1, ip, #0x1f            ; 020254C4 8c1fa0e1
	mov      r0, #0                   ; 020254C8 0000a0e3
	movne    r0, #1                   ; 020254CC 0100a013
	pop      {r4, r5, r6, lr}         ; 020254D0 7040bde8
	bx       lr                       ; 020254D4 1eff2fe1
.loc_020254D8:
	lsl      r1, ip, #0x1f            ; 020254D8 8c1fa0e1
	mov      r0, #0                   ; 020254DC 0000a0e3
	pop      {r4, r5, r6, lr}         ; 020254E0 7040bde8
	bx       lr                       ; 020254E4 1eff2fe1
.loc_020254E8:
	orrs     r5, r0, r1, lsl #1       ; 020254E8 815090e1
	beq      .loc_0202560C            ; 020254EC 4600000a
	cmp      ip, lr                   ; 020254F0 0e005ce1
	beq      .loc_02025550            ; 020254F4 1500000a
	lsls     r1, r1, #0xc             ; 020254F8 0116b0e1
	beq      .loc_0202552C            ; 020254FC 0a00000a
	clz      r5, r1                   ; 02025500 115f6fe1
	lsls     r1, r1, r5               ; 02025504 1115b0e1
	sub      ip, ip, r5               ; 02025508 05c04ce0
	add      r5, ip, #0x1f            ; 0202550C 1f508ce2
	lsr      r1, r1, #0xb             ; 02025510 a115a0e1
	orr      r1, r1, r0, lsr r5       ; 02025514 301581e1
	rsb      r5, r5, #0x20            ; 02025518 205065e2
	lsl      r0, r0, r5               ; 0202551C 1005a0e1
	lsl      ip, ip, #1               ; 02025520 8cc0a0e1
	orr      ip, ip, r4, lsr #31      ; 02025524 a4cf8ce1
	b        .loc_02025160            ; 02025528 0cffffea
.loc_0202552C:
	mvn      ip, #0x13                ; 0202552C 13c0e0e3
	clz      r5, r0                   ; 02025530 105f6fe1
	lsls     r0, r0, r5               ; 02025534 1005b0e1
	sub      ip, ip, r5               ; 02025538 05c04ce0
	lsr      r1, r0, #0xb             ; 0202553C a015a0e1
	lsl      r0, r0, #0x15            ; 02025540 800aa0e1
	lsl      ip, ip, #1               ; 02025544 8cc0a0e1
	orr      ip, ip, r4, lsr #31      ; 02025548 a4cf8ce1
	b        .loc_02025160            ; 0202554C 03ffffea
.loc_02025550:
	orrs     r5, r0, r1, lsl #12      ; 02025550 015690e1
	bne      .loc_02025634            ; 02025554 3600001a
	bic      r5, r3, #0x80000000      ; 02025558 0251c3e3
	cmp      r5, lr, lsl #19          ; 0202555C 8e0955e1
	bhs      .loc_02025574            ; 02025560 0300002a
	and      r5, r3, #0x80000000      ; 02025564 025103e2
	eor      r1, r5, r1               ; 02025568 011025e0
	pop      {r4, r5, r6, lr}         ; 0202556C 7040bde8
	bx       lr                       ; 02025570 1eff2fe1
.loc_02025574:
	orrs     r5, r2, r3, lsl #12      ; 02025574 035692e1
	bne      .loc_02025654            ; 02025578 3500001a
	b        .loc_0202566C            ; 0202557C 3a0000ea
.loc_02025580:
	orrs     r5, r2, r3, lsl #1       ; 02025580 835092e1
	beq      .loc_020255F8            ; 02025584 1b00000a
	cmp      r4, lr                   ; 02025588 0e0054e1
	beq      .loc_020255E0            ; 0202558C 1300000a
	lsls     r3, r3, #0xc             ; 02025590 0336b0e1
	beq      .loc_020255C0            ; 02025594 0900000a
	clz      r5, r3                   ; 02025598 135f6fe1
	lsls     r3, r3, r5               ; 0202559C 1335b0e1
	sub      r4, r4, r5               ; 020255A0 054044e0
	add      r5, r4, #0x1f            ; 020255A4 1f5084e2
	lsr      r3, r3, #0xb             ; 020255A8 a335a0e1
	orr      r3, r3, r2, lsr r5       ; 020255AC 323583e1
	rsb      r5, r5, #0x20            ; 020255B0 205065e2
	lsl      r2, r2, r5               ; 020255B4 1225a0e1
	lsl      r4, r4, #1               ; 020255B8 8440a0e1
	b        .loc_02025174            ; 020255BC ecfeffea
.loc_020255C0:
	mvn      r4, #0x13                ; 020255C0 1340e0e3
	clz      r5, r2                   ; 020255C4 125f6fe1
	lsls     r2, r2, r5               ; 020255C8 1225b0e1
	sub      r4, r4, r5               ; 020255CC 054044e0
	lsr      r3, r2, #0xb             ; 020255D0 a235a0e1
	lsl      r2, r2, #0x15            ; 020255D4 822aa0e1
	lsl      r4, r4, #1               ; 020255D8 8440a0e1
	b        .loc_02025174            ; 020255DC e4feffea
.loc_020255E0:
	orrs     r5, r2, r3, lsl #12      ; 020255E0 035692e1
	bne      .loc_02025654            ; 020255E4 1a00001a
	lsl      r1, ip, #0x1f            ; 020255E8 8c1fa0e1
	mov      r0, #0                   ; 020255EC 0000a0e3
	pop      {r4, r5, r6, lr}         ; 020255F0 7040bde8
	bx       lr                       ; 020255F4 1eff2fe1
.loc_020255F8:
	lsl      r1, ip, #0x1f            ; 020255F8 8c1fa0e1
	orr      r1, r1, lr, lsl #19      ; 020255FC 8e1981e1
	mov      r0, #0                   ; 02025600 0000a0e3
	pop      {r4, r5, r6, lr}         ; 02025604 7040bde8
	bx       lr                       ; 02025608 1eff2fe1
.loc_0202560C:
	orrs     r5, r2, r3, lsl #1       ; 0202560C 835092e1
	beq      .loc_0202566C            ; 02025610 1500000a
	bic      r5, r3, #0x80000000      ; 02025614 0251c3e3
	cmp      r5, lr, lsl #19          ; 02025618 8e0955e1
	cmpeq    r2, #0                   ; 0202561C 00005203
	bhi      .loc_02025654            ; 02025620 0b00008a
	eor      r1, r1, r3               ; 02025624 031021e0
	and      r1, r1, #0x80000000      ; 02025628 021101e2
	pop      {r4, r5, r6, lr}         ; 0202562C 7040bde8
	bx       lr                       ; 02025630 1eff2fe1
.loc_02025634:
	tst      r1, #0x80000             ; 02025634 020711e3
	beq      .loc_0202566C            ; 02025638 0b00000a
	bic      r5, r3, #0x80000000      ; 0202563C 0251c3e3
	cmp      r5, lr, lsl #19          ; 02025640 8e0955e1
	cmpeq    r2, #0                   ; 02025644 00005203
	bhi      .loc_02025654            ; 02025648 0100008a
	pop      {r4, r5, r6, lr}         ; 0202564C 7040bde8
	bx       lr                       ; 02025650 1eff2fe1
.loc_02025654:
	tst      r3, #0x80000             ; 02025654 020713e3
	beq      .loc_0202566C            ; 02025658 0300000a
	mov      r1, r3                   ; 0202565C 0310a0e1
	mov      r0, r2                   ; 02025660 0200a0e1
	pop      {r4, r5, r6, lr}         ; 02025664 7040bde8
	bx       lr                       ; 02025668 1eff2fe1
.loc_0202566C:
	orr      r1, r1, #0x7f000000      ; 0202566C 7f1481e3
	orr      r1, r1, #0xf80000        ; 02025670 3e1781e3
	pop      {r4, r5, r6, lr}         ; 02025674 7040bde8
	bx       lr                       ; 02025678 1eff2fe1
	.word    0x00000FFE          ; 0202567C


Thunk_02025680::
; Thunk/veneer: forwards control to another routine
; arm at 0x02025680, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02025680 1eff2fe1


Memcpy_02025684::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02025684, 0x30 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02025684 10402de9
	; ptr 0x021460D8
	ldr      r4, [pc, #0x20]          ; 02025688 20409fe5
	b        .loc_02025698            ; 0202568C 010000ea
.loc_02025690:
	blx      r0                       ; 02025690 30ff2fe1
	add      r4, r4, #4               ; 02025694 044084e2
.loc_02025698:
	cmp      r4, #0                   ; 02025698 000054e3
	popeq    {r4, pc}                 ; 0202569C 1080bd08
	ldr      r0, [r4]                 ; 020256A0 000094e5
	cmp      r0, #0                   ; 020256A4 000050e3
	bne      .loc_02025690            ; 020256A8 f8ffff1a
	pop      {r4, pc}                 ; 020256AC 1080bde8
	.word    0x021460D8          ; 020256B0


Sub_020256B4::
; General logic (not yet identified)
; arm at 0x020256B4, 0x88 bytes
; calls: Sub_02008FD8, Sub_0200ED78, Sub_0200ED98, Sub_02025828, Sub_020262D0, Sub_02025A94
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020256B4 08402de9
	ldr      r0, [pc, #0x68]          ; 020256B8 68009fe5
	ldr      r1, [r0, #0xc]           ; 020256BC 0c1090e5
	cmp      r1, #0                   ; 020256C0 000051e3
	popne    {r3, pc}                 ; 020256C4 0880bd18
	mov      r1, #1                   ; 020256C8 0110a0e3
	str      r1, [r0, #0xc]           ; 020256CC 0c1080e5
	bl       Sub_02008FD8             ; 020256D0 408effeb
	; func pointer
	ldr      r0, [pc, #0x50]          ; 020256D4 50009fe5
	ldr      r1, [pc, #0x48]          ; 020256D8 48109fe5
	mov      r2, #0                   ; 020256DC 0020a0e3
	str      r0, [r1, #0x10]          ; 020256E0 100081e5
	; func pointer
	ldr      r0, [pc, #0x44]          ; 020256E4 44009fe5
	str      r2, [r1, #0x14]          ; 020256E8 142081e5
	str      r0, [r1, #0x20]          ; 020256EC 200081e5
	ldr      r0, [pc, #0x3c]          ; 020256F0 3c009fe5
	str      r2, [r1, #0x24]          ; 020256F4 242081e5
	bl       Sub_0200ED78             ; 020256F8 9ea5ffeb
	ldr      r0, [pc, #0x34]          ; 020256FC 34009fe5
	bl       Sub_0200ED98             ; 02025700 a4a5ffeb
	bl       Sub_02025828             ; 02025704 470000eb
	bl       Sub_020262D0             ; 02025708 f00200eb
	bl       Sub_02025A94             ; 0202570C e00000eb
	ldr      r0, [pc, #0x10]          ; 02025710 10009fe5
	mvn      r1, #0                   ; 02025714 0010e0e3
	strb     r1, [r0]                 ; 02025718 0010c0e5
	mov      r1, #1                   ; 0202571C 0110a0e3
	str      r1, [r0, #4]             ; 02025720 041080e5
	pop      {r3, pc}                 ; 02025724 0880bde8
	.word    0x02160040          ; 02025728
	; func pointer -> Sub_02025778
	.word    0x02025778          ; 0202572C
	; func pointer -> Thunk_020257B0
	.word    0x020257B0          ; 02025730
	.word    0x02160050          ; 02025734
	.word    0x02160060          ; 02025738


Sub_0202573C::
; Contains a loop
; arm at 0x0202573C, 0x30 bytes
; calls: CacheMpu_02009108, Sub_02025B48, Sub_020262F0, Sub_02027AB4, Sub_020092C8
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0202573C 10402de9
	mov      r4, #0                   ; 02025740 0040a0e3
.loc_02025744:
	mov      r0, r4                   ; 02025744 0400a0e1
	bl       CacheMpu_02009108        ; 02025748 6e8effeb
	cmp      r0, #0                   ; 0202574C 000050e3
	bne      .loc_02025744            ; 02025750 fbffff1a
	bl       Sub_02025B48             ; 02025754 fb0000eb
	bl       Sub_020262F0             ; 02025758 e40200eb
	bl       Sub_02027AB4             ; 0202575C d40800eb
	mov      r0, #0                   ; 02025760 0000a0e3
	bl       Sub_020092C8             ; 02025764 d78effeb
	pop      {r4, pc}                 ; 02025768 1080bde8


Thunk_0202576C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0202576C, 0xC bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0202576C 00c09fe5
	bx       ip                       ; 02025770 1cff2fe1
	; func pointer -> Sub_02008EFC
	.word    0x02008EFC          ; 02025774


Sub_02025778::
; General logic (not yet identified)
; arm at 0x02025778, 0x38 bytes
; calls: Sub_02026458, Sub_02008DF0, Sub_020094D0, Sub_020092C8, Sub_02009464
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02025778 10402de9
	bl       Sub_02026458             ; 0202577C 350300eb
	mov      r0, #0                   ; 02025780 0000a0e3
	mov      r1, r0                   ; 02025784 0010a0e1
	mov      r2, r0                   ; 02025788 0020a0e1
	mov      r3, r0                   ; 0202578C 0030a0e1
	bl       Sub_02008DF0             ; 02025790 968dffeb
	bl       Sub_020094D0             ; 02025794 4d8fffeb
	mov      r4, r0                   ; 02025798 0040a0e1
	mov      r0, #1                   ; 0202579C 0100a0e3
	bl       Sub_020092C8             ; 020257A0 c88effeb
	mov      r0, r4                   ; 020257A4 0400a0e1
	bl       Sub_02009464             ; 020257A8 2d8fffeb
	pop      {r4, pc}                 ; 020257AC 1080bde8


Thunk_020257B0::
; Thunk/veneer: forwards control to another routine
; arm at 0x020257B0, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020257B0 00c09fe5
	bx       ip                       ; 020257B4 1cff2fe1
	; func pointer -> CacheMpu_020264B0
	.word    0x020264B0          ; 020257B8


Sub_020257BC::
; General logic (not yet identified)
; arm at 0x020257BC, 0x30 bytes
; calls: Sub_02008E54
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020257BC 10402de9
	movs     r4, r0                   ; 020257C0 0040b0e1
	popeq    {r4, pc}                 ; 020257C4 1080bd08
	mov      r1, #0                   ; 020257C8 0010a0e3
	bl       Sub_02008E54             ; 020257CC a08dffeb
	ldr      r0, [pc, #0x10]          ; 020257D0 10009fe5
	mvn      r1, r4                   ; 020257D4 0410e0e1
	ldr      r2, [r0, #8]             ; 020257D8 082090e5
	and      r1, r2, r1               ; 020257DC 011002e0
	str      r1, [r0, #8]             ; 020257E0 081080e5
	pop      {r4, pc}                 ; 020257E4 1080bde8
	.word    0x02160070          ; 020257E8


Sub_020257EC::
; Leaf function (calls nothing)
; arm at 0x020257EC, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x10]          ; 020257EC 10109fe5
	mvn      r0, r0                   ; 020257F0 0000e0e1
	ldr      r2, [r1]                 ; 020257F4 002091e5
	and      r0, r2, r0               ; 020257F8 000002e0
	str      r0, [r1]                 ; 020257FC 000081e5
	bx       lr                       ; 02025800 1eff2fe1
	.word    0x02160070          ; 02025804


Sub_02025808::
; Leaf function (calls nothing)
; arm at 0x02025808, 0x20 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x14]          ; 02025808 14109fe5
	mov      r2, #1                   ; 0202580C 0120a0e3
	mvn      r0, r2, lsl r0           ; 02025810 1200e0e1
	ldr      r2, [r1, #4]             ; 02025814 042091e5
	and      r0, r2, r0               ; 02025818 000002e0
	str      r0, [r1, #4]             ; 0202581C 040081e5
	bx       lr                       ; 02025820 1eff2fe1
	.word    0x02160070          ; 02025824


Sub_02025828::
; Leaf function (calls nothing)
; arm at 0x02025828, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02025828 10009fe5
	mov      r1, #0                   ; 0202582C 0010a0e3
	str      r1, [r0, #8]             ; 02025830 081080e5
	str      r1, [r0]                 ; 02025834 001080e5
	str      r1, [r0, #4]             ; 02025838 041080e5
	bx       lr                       ; 0202583C 1eff2fe1
	.word    0x02160070          ; 02025840


SoundSub_02025844::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02025844, 0x18 bytes
; called from 1 known site(s)
	.arm
	mov      r2, #0x24                ; 02025844 2420a0e3
	mul      r2, r0, r2               ; 02025848 900202e0
	ldr      r0, [pc, #4]             ; 0202584C 04009fe5
	strb     r1, [r0, r2]             ; 02025850 0210c0e7
	bx       lr                       ; 02025854 1eff2fe1
	.word    0x021604F4          ; 02025858


Sub_0202585C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0202585C, 0x20 bytes
; called from 2 known site(s)
	.arm
	mov      r2, #0x24                ; 0202585C 2420a0e3
	mul      r2, r0, r2               ; 02025860 900202e0
	lsl      r0, r1, #0x10            ; 02025864 0108a0e1
	ldr      r1, [pc, #8]             ; 02025868 08109fe5
	lsr      r0, r0, #0x10            ; 0202586C 2008a0e1
	str      r0, [r1, r2]             ; 02025870 020081e7
	bx       lr                       ; 02025874 1eff2fe1
	.word    0x021604EC          ; 02025878


Sub_0202587C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0202587C, 0x18 bytes
; called from 1 known site(s)
	.arm
	mov      r2, #0x24                ; 0202587C 2420a0e3
	mul      r2, r0, r2               ; 02025880 900202e0
	ldr      r0, [pc, #4]             ; 02025884 04009fe5
	str      r1, [r0, r2]             ; 02025888 021080e7
	bx       lr                       ; 0202588C 1eff2fe1
	.word    0x021604F0          ; 02025890


Sub_02025894::
; Uses multiply instructions
; arm at 0x02025894, 0x94 bytes
; calls: Sub_02026D30, Sub_02026BEC, Sub_02027ED8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02025894 78402de9
	sub      sp, sp, #4               ; 02025898 04d04de2
	mov      r5, r2                   ; 0202589C 0250a0e1
	mov      r6, r0                   ; 020258A0 0060a0e1
	mov      r0, r1                   ; 020258A4 0100a0e1
	mov      r3, #0                   ; 020258A8 0030a0e3
	; func pointer
	ldr      r2, [pc, #0x6c]          ; 020258AC 6c209fe5
	add      r1, r5, #0x14            ; 020258B0 141085e2
	str      r3, [sp]                 ; 020258B4 00308de5
	bl       Sub_02026D30             ; 020258B8 1c0500eb
	movs     r4, r0                   ; 020258BC 0040b0e1
	addeq    sp, sp, #4               ; 020258C0 04d08d02
	moveq    r0, #0                   ; 020258C4 0000a003
	popeq    {r3, r4, r5, r6, pc}     ; 020258C8 7880bd08
	mov      r2, #0                   ; 020258CC 0020a0e3
	str      r2, [r4, #0xc]           ; 020258D0 0c2084e5
	str      r6, [r4, #0x10]          ; 020258D4 106084e5
	mov      r1, r5                   ; 020258D8 0510a0e1
	add      r0, r4, #0x14            ; 020258DC 140084e2
	str      r2, [r4, #8]             ; 020258E0 082084e5
	bl       Sub_02026BEC             ; 020258E4 c00400eb
	cmp      r0, #0                   ; 020258E8 000050e3
	addeq    sp, sp, #4               ; 020258EC 04d08d02
	moveq    r0, #0                   ; 020258F0 0000a003
	popeq    {r3, r4, r5, r6, pc}     ; 020258F4 7880bd08
	ldr      r2, [pc, #0x24]          ; 020258F8 24209fe5
	mov      r1, #0x24                ; 020258FC 2410a0e3
	mla      r2, r6, r1, r2           ; 02025900 962122e0
	str      r0, [r4, #8]             ; 02025904 080084e5
	mov      r1, r4                   ; 02025908 0410a0e1
	add      r0, r2, #0xc             ; 0202590C 0c0082e2
	bl       Sub_02027ED8             ; 02025910 700900eb
	mov      r0, #1                   ; 02025914 0100a0e3
	add      sp, sp, #4               ; 02025918 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0202591C 7880bde8
	; func pointer -> Sub_02026078
	.word    0x02026078          ; 02025920
	.word    0x021604D4          ; 02025924


Thunk_02025928::
; Thunk/veneer: forwards control to another routine
; arm at 0x02025928, 0x10 bytes
; called from 3 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 02025928 04c09fe5
	ldr      r0, [r0]                 ; 0202592C 000090e5
	bx       ip                       ; 02025930 1cff2fe1
	; func pointer -> Sub_02025DA0
	.word    0x02025DA0          ; 02025934


Sub_02025938::
; Contains a loop
; arm at 0x02025938, 0x50 bytes
; calls: Sub_02028040, Sub_02025DEC
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02025938 f8402de9
	mov      r7, r0                   ; 0202593C 0070a0e1
	ldr      r0, [pc, #0x3c]          ; 02025940 3c009fe5
	mov      r1, #0                   ; 02025944 0010a0e3
	bl       Sub_02028040             ; 02025948 bc0900eb
	movs     r6, r0                   ; 0202594C 0060b0e1
	popeq    {r3, r4, r5, r6, r7, pc} ; 02025950 f880bd08
	ldr      r5, [pc, #0x28]          ; 02025954 28509fe5
.loc_02025958:
	mov      r0, r5                   ; 02025958 0500a0e1
	mov      r1, r6                   ; 0202595C 0610a0e1
	bl       Sub_02028040             ; 02025960 b60900eb
	mov      r4, r0                   ; 02025964 0040a0e1
	mov      r0, r6                   ; 02025968 0600a0e1
	mov      r1, r7                   ; 0202596C 0710a0e1
	bl       Sub_02025DEC             ; 02025970 1d0100eb
	mov      r6, r4                   ; 02025974 0460a0e1
	cmp      r4, #0                   ; 02025978 000054e3
	bne      .loc_02025958            ; 0202597C f5ffff1a
	pop      {r3, r4, r5, r6, r7, pc} ; 02025980 f880bde8
	.word    0x02160088          ; 02025984


Thunk_02025988::
; Thunk/veneer: forwards control to another routine
; arm at 0x02025988, 0xC bytes
; called from 1 known site(s)
	.arm
	mov      r1, #0                   ; 02025988 0010a0e3
	str      r1, [r0]                 ; 0202598C 001080e5
	bx       lr                       ; 02025990 1eff2fe1


Sub_02025994::
; Leaf function (calls nothing)
; arm at 0x02025994, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [r0]                 ; 02025994 001090e5
	cmp      r1, #0                   ; 02025998 000051e3
	bxeq     lr                       ; 0202599C 1eff2f01
	ldr      r1, [r0]                 ; 020259A0 001090e5
	mov      r2, #0                   ; 020259A4 0020a0e3
	str      r2, [r1]                 ; 020259A8 002081e5
	str      r2, [r0]                 ; 020259AC 002080e5
	bx       lr                       ; 020259B0 1eff2fe1


Sub_020259B4::
; Leaf function (calls nothing)
; arm at 0x020259B4, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r2, [r0]                 ; 020259B4 002090e5
	cmp      r2, #0                   ; 020259B8 000052e3
	ldrne    r0, [r0]                 ; 020259BC 00009015
	strbne   r1, [r0, #0x41]          ; 020259C0 4110c015
	bx       lr                       ; 020259C4 1eff2fe1


Sub_020259C8::
; Leaf function (calls nothing)
; arm at 0x020259C8, 0x14 bytes
; called from 2 known site(s)
	.arm
	ldr      r2, [r0]                 ; 020259C8 002090e5
	cmp      r2, #0                   ; 020259CC 000052e3
	ldrne    r0, [r0]                 ; 020259D0 00009015
	strbne   r1, [r0, #0x40]          ; 020259D4 4010c015
	bx       lr                       ; 020259D8 1eff2fe1


Sub_020259DC::
; General logic (not yet identified)
; arm at 0x020259DC, 0x20 bytes
; calls: Sub_02008D6C
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020259DC 08402de9
	ldr      r2, [r0]                 ; 020259E0 002090e5
	cmp      r2, #0                   ; 020259E4 000052e3
	popeq    {r3, pc}                 ; 020259E8 0880bd08
	ldr      r0, [r0]                 ; 020259EC 000090e5
	ldrb     r0, [r0, #0x3c]          ; 020259F0 3c00d0e5
	bl       Sub_02008D6C             ; 020259F4 dc8cffeb
	pop      {r3, pc}                 ; 020259F8 0880bde8


Sub_020259FC::
; General logic (not yet identified)
; arm at 0x020259FC, 0x20 bytes
; calls: Sub_02008D84
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020259FC 08402de9
	ldr      r3, [r0]                 ; 02025A00 003090e5
	cmp      r3, #0                   ; 02025A04 000053e3
	popeq    {r3, pc}                 ; 02025A08 0880bd08
	ldr      r0, [r0]                 ; 02025A0C 000090e5
	ldrb     r0, [r0, #0x3c]          ; 02025A10 3c00d0e5
	bl       Sub_02008D84             ; 02025A14 da8cffeb
	pop      {r3, pc}                 ; 02025A18 0880bde8


Sub_02025A1C::
; Leaf function (calls nothing)
; arm at 0x02025A1C, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [r0]                 ; 02025A1C 002090e5
	cmp      r2, #0                   ; 02025A20 000052e3
	bxeq     lr                       ; 02025A24 1eff2f01
	ldr      r2, [r0]                 ; 02025A28 002090e5
	mov      r3, #1                   ; 02025A2C 0130a0e3
	strh     r3, [r2, #0x34]          ; 02025A30 b433c2e1
	ldr      r0, [r0]                 ; 02025A34 000090e5
	strh     r1, [r0, #0x38]          ; 02025A38 b813c0e1
	bx       lr                       ; 02025A3C 1eff2fe1


Sub_02025A40::
; Leaf function (calls nothing)
; arm at 0x02025A40, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [r0]                 ; 02025A40 003090e5
	cmp      r3, #0                   ; 02025A44 000053e3
	bxeq     lr                       ; 02025A48 1eff2f01
	ldr      r3, [r0]                 ; 02025A4C 003090e5
	mov      ip, #2                   ; 02025A50 02c0a0e3
	strh     ip, [r3, #0x34]          ; 02025A54 b4c3c3e1
	ldr      r3, [r0]                 ; 02025A58 003090e5
	strh     r1, [r3, #0x38]          ; 02025A5C b813c3e1
	ldr      r0, [r0]                 ; 02025A60 000090e5
	strh     r2, [r0, #0x3a]          ; 02025A64 ba23c0e1
	bx       lr                       ; 02025A68 1eff2fe1


Sub_02025A6C::
; Leaf function (calls nothing)
; arm at 0x02025A6C, 0x28 bytes
; called from 4 known site(s)
	.arm
	ldr      r1, [r0]                 ; 02025A6C 001090e5
	cmp      r1, #0                   ; 02025A70 000051e3
	mvneq    r0, #0                   ; 02025A74 0000e003
	bxeq     lr                       ; 02025A78 1eff2f01
	ldr      r1, [r0]                 ; 02025A7C 001090e5
	ldrh     r0, [r1, #0x34]          ; 02025A80 b403d1e1
	cmp      r0, #1                   ; 02025A84 010050e3
	mvnne    r0, #0                   ; 02025A88 0000e013
	ldrheq   r0, [r1, #0x38]          ; 02025A8C b803d101
	bx       lr                       ; 02025A90 1eff2fe1


Sub_02025A94::
; Contains a loop
; arm at 0x02025A94, 0xB4 bytes
; calls: Sub_02027E94, Sub_02027ED8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02025A94 f0472de9
	ldr      r0, [pc, #0x98]          ; 02025A98 98009fe5
	mov      r1, #0x14                ; 02025A9C 1410a0e3
	bl       Sub_02027E94             ; 02025AA0 fb0800eb
	ldr      r0, [pc, #0x90]          ; 02025AA4 90009fe5
	mov      r1, #0x14                ; 02025AA8 1410a0e3
	bl       Sub_02027E94             ; 02025AAC f80800eb
	mov      r6, #0                   ; 02025AB0 0060a0e3
	ldr      r7, [pc, #0x84]          ; 02025AB4 84709fe5
	ldr      r4, [pc, #0x7c]          ; 02025AB8 7c409fe5
	mov      r5, r6                   ; 02025ABC 0650a0e1
.loc_02025AC0:
	strb     r5, [r7, #0x2c]          ; 02025AC0 2c50c7e5
	mov      r0, r4                   ; 02025AC4 0400a0e1
	mov      r1, r7                   ; 02025AC8 0710a0e1
	strb     r6, [r7, #0x3c]          ; 02025ACC 3c60c7e5
	bl       Sub_02027ED8             ; 02025AD0 000900eb
	add      r6, r6, #1               ; 02025AD4 016086e2
	cmp      r6, #0x10                ; 02025AD8 100056e3
	add      r7, r7, #0x44            ; 02025ADC 447087e2
	blt      .loc_02025AC0            ; 02025AE0 f6ffffba
	mov      sl, #0                   ; 02025AE4 00a0a0e3
	ldr      sb, [pc, #0x54]          ; 02025AE8 54909fe5
	mov      r8, #0xc                 ; 02025AEC 0c80a0e3
	mov      r7, sl                   ; 02025AF0 0a70a0e1
	mov      r6, #0x7f                ; 02025AF4 7f60a0e3
	mov      r5, #1                   ; 02025AF8 0150a0e3
	mov      r4, sl                   ; 02025AFC 0a40a0e1
.loc_02025B00:
	mov      r0, sb                   ; 02025B00 0900a0e1
	mov      r1, r8                   ; 02025B04 0810a0e1
	bl       Sub_02027E94             ; 02025B08 e10800eb
	mov      r1, r7                   ; 02025B0C 0710a0e1
	add      r0, sb, #0xc             ; 02025B10 0c0089e2
	bl       Sub_02027E94             ; 02025B14 de0800eb
	strb     r6, [sb, #0x20]          ; 02025B18 2060c9e5
	str      r5, [sb, #0x18]          ; 02025B1C 185089e5
	add      sl, sl, #1               ; 02025B20 01a08ae2
	str      r4, [sb, #0x1c]          ; 02025B24 1c4089e5
	cmp      sl, #0x20                ; 02025B28 20005ae3
	add      sb, sb, #0x24            ; 02025B2C 249089e2
	blt      .loc_02025B00            ; 02025B30 f2ffffba
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02025B34 f087bde8
	.word    0x02160088          ; 02025B38
	.word    0x0216007C          ; 02025B3C
	.word    0x02160094          ; 02025B40
	.word    0x021604D4          ; 02025B44


Sub_02025B48::
; Contains a loop
; arm at 0x02025B48, 0x164 bytes
; calls: CacheMpu_020097B4, Sub_02028040, Sub_020094FC, Sub_02025FF4, Sub_02027E64, Sub_02027E30, Sub_02008D54, Sub_02027E7C ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02025B48 f84f2de9
	bl       CacheMpu_020097B4        ; 02025B4C 188fffeb
	mov      fp, r0                   ; 02025B50 00b0a0e1
	ldr      r0, [pc, #0x144]         ; 02025B54 44019fe5
	mov      r1, #0                   ; 02025B58 0010a0e3
	bl       Sub_02028040             ; 02025B5C 370900eb
	movs     r6, r0                   ; 02025B60 0060b0e1
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02025B64 f88fbd08
	mov      r4, #0x8000              ; 02025B68 0249a0e3
	; ptr 0x0211B754
	ldr      r5, [pc, #0x130]         ; 02025B6C 30519fe5
	rsb      r4, r4, #0               ; 02025B70 004064e2
.loc_02025B74:
	ldr      r0, [pc, #0x124]         ; 02025B74 24019fe5
	mov      r1, r6                   ; 02025B78 0610a0e1
	bl       Sub_02028040             ; 02025B7C 2f0900eb
	ldrb     r1, [r6, #0x2d]          ; 02025B80 2d10d6e5
	mov      r7, r0                   ; 02025B84 0070a0e1
	cmp      r1, #0                   ; 02025B88 000051e3
	bne      .loc_02025BA4            ; 02025B8C 0400001a
	ldr      r0, [r6, #0x30]          ; 02025B90 300096e5
	bl       Sub_020094FC             ; 02025B94 588effeb
	cmp      r0, #0                   ; 02025B98 000050e3
	movne    r0, #1                   ; 02025B9C 0100a013
	strbne   r0, [r6, #0x2d]          ; 02025BA0 2d00c615
.loc_02025BA4:
	ldrb     r0, [r6, #0x2d]          ; 02025BA4 2d00d6e5
	cmp      r0, #0                   ; 02025BA8 000050e3
	beq      .loc_02025BCC            ; 02025BAC 0600000a
	ldrb     r1, [r6, #0x3c]          ; 02025BB0 3c10d6e5
	mov      r0, #1                   ; 02025BB4 0100a0e3
	tst      fp, r0, lsl r1           ; 02025BB8 10011be1
	bne      .loc_02025BCC            ; 02025BBC 0200001a
	mov      r0, r6                   ; 02025BC0 0600a0e1
	bl       Sub_02025FF4             ; 02025BC4 0a0100eb
	b        .loc_02025C90            ; 02025BC8 300000ea
.loc_02025BCC:
	add      r0, r6, #0x1c            ; 02025BCC 1c0086e2
	bl       Sub_02027E64             ; 02025BD0 a30800eb
	ldr      r0, [r6, #4]             ; 02025BD4 040096e5
	ldrb     r2, [r6, #0x41]          ; 02025BD8 4120d6e5
	ldrb     r0, [r0, #0x20]          ; 02025BDC 2000d0e5
	ldrb     r1, [r6, #0x40]          ; 02025BE0 4010d6e5
	lsl      r2, r2, #1               ; 02025BE4 8220a0e1
	lsl      r0, r0, #1               ; 02025BE8 8000a0e1
	lsl      r1, r1, #1               ; 02025BEC 8110a0e1
	ldrsh    sl, [r5, r0]             ; 02025BF0 f0a095e1
	add      r0, r6, #0x1c            ; 02025BF4 1c0086e2
	ldrsh    r8, [r5, r2]             ; 02025BF8 f28095e1
	ldrsh    sb, [r5, r1]             ; 02025BFC f19095e1
	bl       Sub_02027E30             ; 02025C00 8a0800eb
	asr      r0, r0, #8               ; 02025C04 4004a0e1
	lsl      r0, r0, #1               ; 02025C08 8000a0e1
	add      r1, sb, r8               ; 02025C0C 081089e0
	ldrsh    r0, [r5, r0]             ; 02025C10 f00095e1
	add      r1, sl, r1               ; 02025C14 01108ae0
	add      r8, r0, r1               ; 02025C18 018080e0
	cmp      r8, r4                   ; 02025C1C 040058e1
	movlt    r8, r4                   ; 02025C20 0480a0b1
	blt      .loc_02025C34            ; 02025C24 020000ba
	ldr      r0, [pc, #0x78]          ; 02025C28 78009fe5
	cmp      r8, r0                   ; 02025C2C 000058e1
	movgt    r8, r0                   ; 02025C30 0080a0c1
.loc_02025C34:
	ldrsh    r0, [r6, #0x3e]          ; 02025C34 fe03d6e1
	cmp      r8, r0                   ; 02025C38 000058e1
	beq      .loc_02025C50            ; 02025C3C 0300000a
	ldrb     r0, [r6, #0x3c]          ; 02025C40 3c00d6e5
	mov      r1, r8                   ; 02025C44 0810a0e1
	bl       Sub_02008D54             ; 02025C48 418cffeb
	strh     r8, [r6, #0x3e]          ; 02025C4C be83c6e1
.loc_02025C50:
	ldrb     r0, [r6, #0x2c]          ; 02025C50 2c00d6e5
	cmp      r0, #2                   ; 02025C54 020050e3
	bne      .loc_02025C74            ; 02025C58 0500001a
	add      r0, r6, #0x1c            ; 02025C5C 1c0086e2
	bl       Sub_02027E7C             ; 02025C60 850800eb
	cmp      r0, #0                   ; 02025C64 000050e3
	beq      .loc_02025C74            ; 02025C68 0100000a
	mov      r0, r6                   ; 02025C6C 0600a0e1
	bl       Sub_02025F54             ; 02025C70 b70000eb
.loc_02025C74:
	ldrb     r0, [r6, #0x2f]          ; 02025C74 2f00d6e5
	cmp      r0, #0                   ; 02025C78 000050e3
	beq      .loc_02025C90            ; 02025C7C 0300000a
	ldrb     r0, [r6, #0x3c]          ; 02025C80 3c00d6e5
	bl       Sub_02008D14             ; 02025C84 228cffeb
	mov      r0, #0                   ; 02025C88 0000a0e3
	strb     r0, [r6, #0x2f]          ; 02025C8C 2f00c6e5
.loc_02025C90:
	mov      r6, r7                   ; 02025C90 0760a0e1
	cmp      r7, #0                   ; 02025C94 000057e3
	bne      .loc_02025B74            ; 02025C98 b5ffff1a
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02025C9C f88fbde8
	.word    0x02160088          ; 02025CA0
	.word    0x0211B754          ; 02025CA4
	.word    0x00007FFF          ; 02025CA8


Sub_02025CAC::
; Uses multiply instructions
; arm at 0x02025CAC, 0x98 bytes
; calls: Sub_02025994, Sub_02028040, Sub_02025F54, Sub_02025F8C, Sub_02025EB0
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02025CAC f8402de9
	ldr      ip, [pc, #0x88]          ; 02025CB0 88c09fe5
	mov      r3, #0x24                ; 02025CB4 2430a0e3
	mov      r4, r0                   ; 02025CB8 0040a0e1
	ldr      r5, [r4]                 ; 02025CBC 005094e5
	mla      r6, r1, r3, ip           ; 02025CC0 91c326e0
	mov      r7, r2                   ; 02025CC4 0270a0e1
	cmp      r5, #0                   ; 02025CC8 000055e3
	beq      .loc_02025CD4            ; 02025CCC 0000000a
	bl       Sub_02025994             ; 02025CD0 2fffffeb
.loc_02025CD4:
	ldrh     r1, [r6, #8]             ; 02025CD4 b810d6e1
	ldr      r0, [r6, #0x18]          ; 02025CD8 180096e5
	cmp      r1, r0                   ; 02025CDC 000051e1
	blo      .loc_02025D10            ; 02025CE0 0a00003a
	mov      r0, r6                   ; 02025CE4 0600a0e1
	mov      r1, #0                   ; 02025CE8 0010a0e3
	bl       Sub_02028040             ; 02025CEC d30800eb
	cmp      r0, #0                   ; 02025CF0 000050e3
	moveq    r0, #0                   ; 02025CF4 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02025CF8 f880bd08
	ldrb     r1, [r0, #0x3d]          ; 02025CFC 3d10d0e5
	cmp      r7, r1                   ; 02025D00 010057e1
	movlt    r0, #0                   ; 02025D04 0000a0b3
	poplt    {r3, r4, r5, r6, r7, pc} ; 02025D08 f880bdb8
	bl       Sub_02025F54             ; 02025D0C 900000eb
.loc_02025D10:
	mov      r0, r7                   ; 02025D10 0700a0e1
	bl       Sub_02025F8C             ; 02025D14 9c0000eb
	movs     r5, r0                   ; 02025D18 0050b0e1
	moveq    r0, #0                   ; 02025D1C 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02025D20 f880bd08
	mov      r0, r6                   ; 02025D24 0600a0e1
	mov      r1, r5                   ; 02025D28 0510a0e1
	bl       Sub_02025EB0             ; 02025D2C 5f0000eb
	str      r4, [r5]                 ; 02025D30 004085e5
	mov      r0, r5                   ; 02025D34 0500a0e1
	str      r5, [r4]                 ; 02025D38 005084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02025D3C f880bde8
	.word    0x021604D4          ; 02025D40


Thunk_02025D44::
; Thunk/veneer: forwards control to another routine
; arm at 0x02025D44, 0xC bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02025D44 00c09fe5
	bx       ip                       ; 02025D48 1cff2fe1
	; func pointer -> Sub_02025FF4
	.word    0x02025FF4          ; 02025D4C


Sub_02025D50::
; General logic (not yet identified)
; arm at 0x02025D50, 0x50 bytes
; calls: Sub_02008CEC, Sub_02008DA0, Sub_02025E68, Sub_020094D0
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02025D50 38402de9
	mov      r5, r0                   ; 02025D54 0050a0e1
	ldrb     r0, [r5, #0x3c]          ; 02025D58 3c00d5e5
	ldr      r4, [r5, #4]             ; 02025D5C 044095e5
	bl       Sub_02008CEC             ; 02025D60 e18bffeb
	ldr      r2, [r4, #0x1c]          ; 02025D64 1c2094e5
	cmp      r2, #0                   ; 02025D68 000052e3
	beq      .loc_02025D7C            ; 02025D6C 0200000a
	ldrb     r0, [r5, #0x3c]          ; 02025D70 3c00d5e5
	ldr      r1, [pc, #0x20]          ; 02025D74 20109fe5
	bl       Sub_02008DA0             ; 02025D78 088cffeb
.loc_02025D7C:
	mov      r0, r5                   ; 02025D7C 0500a0e1
	bl       Sub_02025E68             ; 02025D80 380000eb
	bl       Sub_020094D0             ; 02025D84 d18dffeb
	str      r0, [r5, #0x30]          ; 02025D88 300085e5
	mov      r0, #1                   ; 02025D8C 0100a0e3
	strb     r0, [r5, #0x2f]          ; 02025D90 2f00c5e5
	strb     r0, [r5, #0x2c]          ; 02025D94 2c00c5e5
	pop      {r3, r4, r5, pc}         ; 02025D98 3880bde8
	.word    0x0000FFFF          ; 02025D9C


Sub_02025DA0::
; General logic (not yet identified)
; arm at 0x02025DA0, 0x4C bytes
; calls: Sub_02025F54, Sub_02027E08, Sub_020260C8
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02025DA0 10402de9
	movs     r4, r0                   ; 02025DA4 0040b0e1
	mov      r2, r1                   ; 02025DA8 0120a0e1
	ldrbne   r1, [r4, #0x2c]          ; 02025DAC 2c10d415
	cmpne    r1, #0                   ; 02025DB0 00005113
	popeq    {r4, pc}                 ; 02025DB4 1080bd08
	cmp      r2, #0                   ; 02025DB8 000052e3
	bne      .loc_02025DC8            ; 02025DBC 0100001a
	bl       Sub_02025F54             ; 02025DC0 630000eb
	pop      {r4, pc}                 ; 02025DC4 1080bde8
.loc_02025DC8:
	add      r0, r4, #0x1c            ; 02025DC8 1c0084e2
	mov      r1, #0                   ; 02025DCC 0010a0e3
	bl       Sub_02027E08             ; 02025DD0 0c0800eb
	mov      r0, r4                   ; 02025DD4 0400a0e1
	mov      r1, #0                   ; 02025DD8 0010a0e3
	bl       Sub_020260C8             ; 02025DDC b90000eb
	mov      r0, #2                   ; 02025DE0 0200a0e3
	strb     r0, [r4, #0x2c]          ; 02025DE4 2c00c4e5
	pop      {r4, pc}                 ; 02025DE8 1080bde8


Sub_02025DEC::
; General logic (not yet identified)
; arm at 0x02025DEC, 0x28 bytes
; calls: Sub_02008D34
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02025DEC 38402de9
	movs     r5, r0                   ; 02025DF0 0050b0e1
	ldrbne   r0, [r5, #0x2e]          ; 02025DF4 2e00d515
	mov      r4, r1                   ; 02025DF8 0140a0e1
	cmpne    r4, r0                   ; 02025DFC 00005411
	popeq    {r3, r4, r5, pc}         ; 02025E00 3880bd08
	ldrb     r0, [r5, #0x3c]          ; 02025E04 3c00d5e5
	bl       Sub_02008D34             ; 02025E08 c98bffeb
	strb     r4, [r5, #0x2e]          ; 02025E0C 2e40c5e5
	pop      {r3, r4, r5, pc}         ; 02025E10 3880bde8


Sub_02025E14::
; Uses multiply instructions
; arm at 0x02025E14, 0x54 bytes
; calls: Sub_02028040, Sub_02027FE0, Sub_02026C74
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02025E14 70402de9
	ldr      r3, [pc, #0x44]          ; 02025E18 44309fe5
	mov      r2, #0x24                ; 02025E1C 2420a0e3
	mla      r5, r0, r2, r3           ; 02025E20 903225e0
	mov      r6, r1                   ; 02025E24 0160a0e1
	add      r0, r5, #0xc             ; 02025E28 0c0085e2
	mov      r1, #0                   ; 02025E2C 0010a0e3
	bl       Sub_02028040             ; 02025E30 820800eb
	movs     r4, r0                   ; 02025E34 0040b0e1
	moveq    r0, #0                   ; 02025E38 0000a003
	popeq    {r4, r5, r6, pc}         ; 02025E3C 7080bd08
	mov      r1, r4                   ; 02025E40 0410a0e1
	add      r0, r5, #0xc             ; 02025E44 0c0085e2
	bl       Sub_02027FE0             ; 02025E48 640800eb
	str      r6, [r4, #0xc]           ; 02025E4C 0c6084e5
	str      r4, [r6, #8]             ; 02025E50 084086e5
	ldr      r0, [r4, #8]             ; 02025E54 080094e5
	bl       Sub_02026C74             ; 02025E58 850300eb
	ldr      r0, [r4, #8]             ; 02025E5C 080094e5
	pop      {r4, r5, r6, pc}         ; 02025E60 7080bde8
	.word    0x021604D4          ; 02025E64


Sub_02025E68::
; General logic (not yet identified)
; arm at 0x02025E68, 0x48 bytes
; calls: Sub_02027DF0, Sub_02027E08
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02025E68 10402de9
	mov      r4, r0                   ; 02025E6C 0040a0e1
	mov      r0, #0                   ; 02025E70 0000a0e3
	strb     r0, [r4, #0x2e]          ; 02025E74 2e00c4e5
	strb     r0, [r4, #0x2d]          ; 02025E78 2d00c4e5
	strb     r0, [r4, #0x2f]          ; 02025E7C 2f00c4e5
	strh     r0, [r4, #0x34]          ; 02025E80 b403c4e1
	strh     r0, [r4, #0x3e]          ; 02025E84 be03c4e1
	mov      r1, #0x7f                ; 02025E88 7f10a0e3
	strb     r1, [r4, #0x40]          ; 02025E8C 4010c4e5
	add      r0, r4, #0x1c            ; 02025E90 1c0084e2
	strb     r1, [r4, #0x41]          ; 02025E94 4110c4e5
	bl       Sub_02027DF0             ; 02025E98 d40700eb
	add      r0, r4, #0x1c            ; 02025E9C 1c0084e2
	mov      r1, #0x7f00              ; 02025EA0 7f1ca0e3
	mov      r2, #1                   ; 02025EA4 0120a0e3
	bl       Sub_02027E08             ; 02025EA8 d60700eb
	pop      {r4, pc}                 ; 02025EAC 1080bde8


Sub_02025EB0::
; Contains a loop
; arm at 0x02025EB0, 0x50 bytes
; calls: Sub_02028040, Sub_02027F7C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02025EB0 38402de9
	mov      r4, r1                   ; 02025EB4 0140a0e1
	mov      r1, #0                   ; 02025EB8 0010a0e3
	mov      r5, r0                   ; 02025EBC 0050a0e1
	bl       Sub_02028040             ; 02025EC0 5e0800eb
	movs     r1, r0                   ; 02025EC4 0010b0e1
	beq      .loc_02025EEC            ; 02025EC8 0700000a
.loc_02025ECC:
	ldrb     r2, [r4, #0x3d]          ; 02025ECC 3d20d4e5
	ldrb     r0, [r1, #0x3d]          ; 02025ED0 3d00d1e5
	cmp      r2, r0                   ; 02025ED4 000052e1
	blo      .loc_02025EEC            ; 02025ED8 0300003a
	mov      r0, r5                   ; 02025EDC 0500a0e1
	bl       Sub_02028040             ; 02025EE0 560800eb
	movs     r1, r0                   ; 02025EE4 0010b0e1
	bne      .loc_02025ECC            ; 02025EE8 f7ffff1a
.loc_02025EEC:
	mov      r0, r5                   ; 02025EEC 0500a0e1
	mov      r2, r4                   ; 02025EF0 0420a0e1
	bl       Sub_02027F7C             ; 02025EF4 200800eb
	str      r5, [r4, #4]             ; 02025EF8 045084e5
	pop      {r3, r4, r5, pc}         ; 02025EFC 3880bde8


Sub_02025F00::
; Contains a loop
; arm at 0x02025F00, 0x54 bytes
; calls: Sub_02028040, Sub_02027F7C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02025F00 38402de9
	mov      r5, r0                   ; 02025F04 0050a0e1
	ldr      r0, [pc, #0x40]          ; 02025F08 40009fe5
	mov      r1, #0                   ; 02025F0C 0010a0e3
	bl       Sub_02028040             ; 02025F10 4a0800eb
	movs     r1, r0                   ; 02025F14 0010b0e1
	beq      .loc_02025F40            ; 02025F18 0800000a
	ldr      r4, [pc, #0x2c]          ; 02025F1C 2c409fe5
.loc_02025F20:
	ldrb     r2, [r5, #0x3d]          ; 02025F20 3d20d5e5
	ldrb     r0, [r1, #0x3d]          ; 02025F24 3d00d1e5
	cmp      r2, r0                   ; 02025F28 000052e1
	blo      .loc_02025F40            ; 02025F2C 0300003a
	mov      r0, r4                   ; 02025F30 0400a0e1
	bl       Sub_02028040             ; 02025F34 410800eb
	movs     r1, r0                   ; 02025F38 0010b0e1
	bne      .loc_02025F20            ; 02025F3C f7ffff1a
.loc_02025F40:
	ldr      r0, [pc, #8]             ; 02025F40 08009fe5
	mov      r2, r5                   ; 02025F44 0520a0e1
	bl       Sub_02027F7C             ; 02025F48 0b0800eb
	pop      {r3, r4, r5, pc}         ; 02025F4C 3880bde8
	.word    0x02160088          ; 02025F50


Sub_02025F54::
; General logic (not yet identified)
; arm at 0x02025F54, 0x38 bytes
; calls: Sub_02008D54, Sub_02008CCC, Sub_02025FF4
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 02025F54 10402de9
	mov      r4, r0                   ; 02025F58 0040a0e1
	ldrb     r0, [r4, #0x2c]          ; 02025F5C 2c00d4e5
	cmp      r0, #2                   ; 02025F60 020050e3
	bne      .loc_02025F74            ; 02025F64 0200001a
	ldrb     r0, [r4, #0x3c]          ; 02025F68 3c00d4e5
	ldr      r1, [pc, #0x14]          ; 02025F6C 14109fe5
	bl       Sub_02008D54             ; 02025F70 778bffeb
.loc_02025F74:
	ldrb     r0, [r4, #0x3c]          ; 02025F74 3c00d4e5
	bl       Sub_02008CCC             ; 02025F78 538bffeb
	mov      r0, r4                   ; 02025F7C 0400a0e1
	bl       Sub_02025FF4             ; 02025F80 1b0000eb
	pop      {r4, pc}                 ; 02025F84 1080bde8
	.word    0xFFFFFD2D          ; 02025F88


Sub_02025F8C::
; General logic (not yet identified)
; arm at 0x02025F8C, 0x68 bytes
; calls: Sub_02028040, Sub_02025F54, Sub_02027FE0, Sub_02025F00
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02025F8C 38402de9
	mov      r5, r0                   ; 02025F90 0050a0e1
	ldr      r0, [pc, #0x50]          ; 02025F94 50009fe5
	mov      r1, #0                   ; 02025F98 0010a0e3
	bl       Sub_02028040             ; 02025F9C 270800eb
	movs     r4, r0                   ; 02025FA0 0040b0e1
	bne      .loc_02025FCC            ; 02025FA4 0800001a
	ldr      r0, [pc, #0x40]          ; 02025FA8 40009fe5
	mov      r1, #0                   ; 02025FAC 0010a0e3
	bl       Sub_02028040             ; 02025FB0 220800eb
	mov      r4, r0                   ; 02025FB4 0040a0e1
	ldrb     r1, [r4, #0x3d]          ; 02025FB8 3d10d4e5
	cmp      r5, r1                   ; 02025FBC 010055e1
	movlt    r0, #0                   ; 02025FC0 0000a0b3
	poplt    {r3, r4, r5, pc}         ; 02025FC4 3880bdb8
	bl       Sub_02025F54             ; 02025FC8 e1ffffeb
.loc_02025FCC:
	ldr      r0, [pc, #0x18]          ; 02025FCC 18009fe5
	mov      r1, r4                   ; 02025FD0 0410a0e1
	bl       Sub_02027FE0             ; 02025FD4 010800eb
	mov      r0, r4                   ; 02025FD8 0400a0e1
	strb     r5, [r4, #0x3d]          ; 02025FDC 3d50c4e5
	bl       Sub_02025F00             ; 02025FE0 c6ffffeb
	mov      r0, r4                   ; 02025FE4 0400a0e1
	pop      {r3, r4, r5, pc}         ; 02025FE8 3880bde8
	.word    0x0216007C          ; 02025FEC
	.word    0x02160088          ; 02025FF0


Sub_02025FF4::
; General logic (not yet identified)
; arm at 0x02025FF4, 0x84 bytes
; calls: Sub_02027FE0, Sub_02027ED8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02025FF4 38402de9
	mov      r4, r0                   ; 02025FF8 0040a0e1
	ldr      r1, [r4]                 ; 02025FFC 001094e5
	cmp      r1, #0                   ; 02026000 000051e3
	movne    r0, #0                   ; 02026004 0000a013
	strne    r0, [r1]                 ; 02026008 00008115
	strne    r0, [r4]                 ; 0202600C 00008415
	ldr      r5, [r4, #4]             ; 02026010 045094e5
	mov      r1, r4                   ; 02026014 0410a0e1
	mov      r0, r5                   ; 02026018 0500a0e1
	bl       Sub_02027FE0             ; 0202601C ef0700eb
	mov      r0, #0                   ; 02026020 0000a0e3
	str      r0, [r4, #4]             ; 02026024 040084e5
	ldr      r1, [r4, #8]             ; 02026028 081094e5
	cmp      r1, #0                   ; 0202602C 000051e3
	beq      .loc_0202604C            ; 02026030 0500000a
	add      r0, r5, #0xc             ; 02026034 0c0085e2
	bl       Sub_02027ED8             ; 02026038 a60700eb
	ldr      r0, [r4, #8]             ; 0202603C 080094e5
	mov      r1, #0                   ; 02026040 0010a0e3
	str      r1, [r0, #0xc]           ; 02026044 0c1080e5
	str      r1, [r4, #8]             ; 02026048 081084e5
.loc_0202604C:
	ldr      r0, [pc, #0x1c]          ; 0202604C 1c009fe5
	mov      r1, r4                   ; 02026050 0410a0e1
	bl       Sub_02027FE0             ; 02026054 e10700eb
	ldr      r0, [pc, #0x14]          ; 02026058 14009fe5
	mov      r1, r4                   ; 0202605C 0410a0e1
	bl       Sub_02027ED8             ; 02026060 9c0700eb
	mov      r0, #0                   ; 02026064 0000a0e3
	strb     r0, [r4, #0x2c]          ; 02026068 2c00c4e5
	pop      {r3, r4, r5, pc}         ; 0202606C 3880bde8
	.word    0x02160088          ; 02026070
	.word    0x0216007C          ; 02026074


Sub_02026078::
; Uses multiply instructions
; arm at 0x02026078, 0x50 bytes
; calls: Sub_02026C5C, Sub_02027FE0
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02026078 10402de9
	mov      r4, r0                   ; 0202607C 0040a0e1
	ldr      r0, [r4, #8]             ; 02026080 080094e5
	cmp      r0, #0                   ; 02026084 000050e3
	popeq    {r4, pc}                 ; 02026088 1080bd08
	bl       Sub_02026C5C             ; 0202608C f20200eb
	ldr      r1, [r4, #0xc]           ; 02026090 0c1094e5
	cmp      r1, #0                   ; 02026094 000051e3
	movne    r0, #0                   ; 02026098 0000a013
	strne    r0, [r1, #8]             ; 0202609C 08008115
	popne    {r4, pc}                 ; 020260A0 1080bd18
	ldr      r1, [r4, #0x10]          ; 020260A4 101094e5
	ldr      r2, [pc, #0x14]          ; 020260A8 14209fe5
	mov      r0, #0x24                ; 020260AC 2400a0e3
	mla      r0, r1, r0, r2           ; 020260B0 912020e0
	mov      r1, r4                   ; 020260B4 0410a0e1
	add      r0, r0, #0xc             ; 020260B8 0c0080e2
	bl       Sub_02027FE0             ; 020260BC c70700eb
	pop      {r4, pc}                 ; 020260C0 1080bde8
	.word    0x021604D4          ; 020260C4


Sub_020260C8::
; General logic (not yet identified)
; arm at 0x020260C8, 0x60 bytes
; calls: Sub_02027FE0, Sub_02025EB0, Sub_02025F00
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020260C8 70402de9
	mov      r6, r0                   ; 020260CC 0060a0e1
	ldr      r4, [r6, #4]             ; 020260D0 044096e5
	mov      r5, r1                   ; 020260D4 0150a0e1
	cmp      r4, #0                   ; 020260D8 000054e3
	beq      .loc_020260F4            ; 020260DC 0400000a
	mov      r0, r4                   ; 020260E0 0400a0e1
	mov      r1, r6                   ; 020260E4 0610a0e1
	bl       Sub_02027FE0             ; 020260E8 bc0700eb
	mov      r0, #0                   ; 020260EC 0000a0e3
	str      r0, [r6, #4]             ; 020260F0 040086e5
.loc_020260F4:
	ldr      r0, [pc, #0x28]          ; 020260F4 28009fe5
	mov      r1, r6                   ; 020260F8 0610a0e1
	bl       Sub_02027FE0             ; 020260FC b70700eb
	strb     r5, [r6, #0x3d]          ; 02026100 3d50c6e5
	cmp      r4, #0                   ; 02026104 000054e3
	beq      .loc_02026118            ; 02026108 0200000a
	mov      r0, r4                   ; 0202610C 0400a0e1
	mov      r1, r6                   ; 02026110 0610a0e1
	bl       Sub_02025EB0             ; 02026114 65ffffeb
.loc_02026118:
	mov      r0, r6                   ; 02026118 0600a0e1
	bl       Sub_02025F00             ; 0202611C 77ffffeb
	pop      {r4, r5, r6, pc}         ; 02026120 7080bde8
	.word    0x02160088          ; 02026124


Sub_02026128::
; General logic (not yet identified)
; arm at 0x02026128, 0x28 bytes
; calls: Sub_020257BC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02026128 10402de9
	mov      r4, r0                   ; 0202612C 0040a0e1
	ldr      r0, [r4, #0x4c]          ; 02026130 4c0094e5
	cmp      r0, #0                   ; 02026134 000050e3
	popeq    {r4, pc}                 ; 02026138 1080bd08
	bl       Sub_020257BC             ; 0202613C 9efdffeb
	mov      r0, #0                   ; 02026140 0000a0e3
	str      r0, [r4, #0x4c]          ; 02026144 4c0084e5
	str      r0, [r4, #0x50]          ; 02026148 500084e5
	pop      {r4, pc}                 ; 0202614C 1080bde8


Sub_02026150::
; General logic (not yet identified)
; arm at 0x02026150, 0x54 bytes
; calls: Sub_02008DC8, Sub_0200ED78, Sub_0200ED98
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02026150 10402de9
	mov      r4, r0                   ; 02026154 0040a0e1
	ldr      r0, [r4, #0x48]          ; 02026158 480094e5
	mov      r2, #1                   ; 0202615C 0120a0e3
	mov      r1, #0                   ; 02026160 0010a0e3
	lsl      r2, r2, r0               ; 02026164 1220a0e1
	ldr      r0, [r4, #0x4c]          ; 02026168 4c0094e5
	mov      r3, r1                   ; 0202616C 0130a0e1
	bl       Sub_02008DC8             ; 02026170 148bffeb
	ldr      r0, [r4, #0x2c]          ; 02026174 2c0094e5
	lsl      r0, r0, #0x1e            ; 02026178 000fa0e1
	asrs     r0, r0, #0x1f            ; 0202617C c00fb0e1
	popne    {r4, pc}                 ; 02026180 1080bd18
	add      r0, r4, #8               ; 02026184 080084e2
	bl       Sub_0200ED78             ; 02026188 faa2ffeb
	add      r0, r4, #0x18            ; 0202618C 180084e2
	bl       Sub_0200ED98             ; 02026190 00a3ffeb
	ldr      r0, [r4, #0x2c]          ; 02026194 2c0094e5
	orr      r0, r0, #2               ; 02026198 020080e3
	str      r0, [r4, #0x2c]          ; 0202619C 2c0084e5
	pop      {r4, pc}                 ; 020261A0 1080bde8


Sub_020261A4::
; General logic (not yet identified)
; arm at 0x020261A4, 0x1C bytes
; calls: Sub_0202622C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020261A4 08402de9
	ldr      r1, [r0, #0x2c]          ; 020261A8 2c1090e5
	lsl      r1, r1, #0x1f            ; 020261AC 811fa0e1
	asrs     r1, r1, #0x1f            ; 020261B0 c11fb0e1
	popeq    {r3, pc}                 ; 020261B4 0880bd08
	bl       Sub_0202622C             ; 020261B8 1b0000eb
	pop      {r3, pc}                 ; 020261BC 0880bde8


Sub_020261C0::
; Contains a loop
; arm at 0x020261C0, 0x6C bytes
; calls: CacheMpu_0200987C, Sub_02008E74
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020261C0 f0412de9
	mov      r7, r0                   ; 020261C4 0070a0e1
	str      r1, [r7, #0x44]          ; 020261C8 441087e5
	ldr      r0, [r7, #0x50]          ; 020261CC 500097e5
	mov      r6, #0                   ; 020261D0 0060a0e3
	cmp      r0, #0                   ; 020261D4 000050e3
	pople    {r4, r5, r6, r7, r8, pc} ; 020261D8 f081bdd8
	ldr      r4, [pc, #0x44]          ; 020261DC 44409fe5
	mov      r8, #1                   ; 020261E0 0180a0e3
.loc_020261E4:
	add      r0, r7, r6               ; 020261E4 060087e0
	ldrb     r5, [r0, #0x54]          ; 020261E8 5450d0e5
	ldr      r1, [r7, #0x44]          ; 020261EC 441097e5
	add      r0, r4, r5, lsl #3       ; 020261F0 850184e0
	ldr      r0, [r0, #4]             ; 020261F4 040090e5
	add      r0, r1, r0               ; 020261F8 000081e0
	bl       CacheMpu_0200987C        ; 020261FC 9e8dffeb
	mov      r2, r0                   ; 02026200 0020a0e1
	lsl      r0, r8, r5               ; 02026204 1805a0e1
	and      r1, r2, #0xff            ; 02026208 ff1002e2
	asr      r2, r2, #8               ; 0202620C 4224a0e1
	bl       Sub_02008E74             ; 02026210 178bffeb
	ldr      r0, [r7, #0x50]          ; 02026214 500097e5
	add      r6, r6, #1               ; 02026218 016086e2
	cmp      r6, r0                   ; 0202621C 000056e1
	blt      .loc_020261E4            ; 02026220 efffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 02026224 f081bde8
	.word    0x02160964          ; 02026228


Sub_0202622C::
; General logic (not yet identified)
; arm at 0x0202622C, 0x74 bytes
; calls: Sub_02008DF0, Sub_0200EDDC, Sub_0200EDF4, Sub_020094D0, Sub_020092C8, Sub_02009464, Sub_020262A0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0202622C 38402de9
	mov      r4, r0                   ; 02026230 0040a0e1
	ldr      r0, [r4, #0x2c]          ; 02026234 2c0094e5
	lsl      r0, r0, #0x1e            ; 02026238 000fa0e1
	asrs     r0, r0, #0x1f            ; 0202623C c00fb0e1
	beq      .loc_02026294            ; 02026240 1300000a
	ldr      r0, [r4, #0x48]          ; 02026244 480094e5
	mov      r2, #1                   ; 02026248 0120a0e3
	mov      r1, #0                   ; 0202624C 0010a0e3
	lsl      r2, r2, r0               ; 02026250 1220a0e1
	ldr      r0, [r4, #0x4c]          ; 02026254 4c0094e5
	mov      r3, r1                   ; 02026258 0130a0e1
	bl       Sub_02008DF0             ; 0202625C e38affeb
	add      r0, r4, #8               ; 02026260 080084e2
	bl       Sub_0200EDDC             ; 02026264 dca2ffeb
	add      r0, r4, #0x18            ; 02026268 180084e2
	bl       Sub_0200EDF4             ; 0202626C e0a2ffeb
	ldr      r0, [r4, #0x2c]          ; 02026270 2c0094e5
	bic      r0, r0, #2               ; 02026274 0200c0e3
	str      r0, [r4, #0x2c]          ; 02026278 2c0084e5
	bl       Sub_020094D0             ; 0202627C 938cffeb
	mov      r5, r0                   ; 02026280 0050a0e1
	mov      r0, #1                   ; 02026284 0100a0e3
	bl       Sub_020092C8             ; 02026288 0e8cffeb
	mov      r0, r5                   ; 0202628C 0500a0e1
	bl       Sub_02009464             ; 02026290 738cffeb
.loc_02026294:
	mov      r0, r4                   ; 02026294 0400a0e1
	bl       Sub_020262A0             ; 02026298 000000eb
	pop      {r3, r4, r5, pc}         ; 0202629C 3880bde8


Sub_020262A0::
; General logic (not yet identified)
; arm at 0x020262A0, 0x30 bytes
; calls: Sub_02025808, Sub_02027FE0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020262A0 10402de9
	mov      r4, r0                   ; 020262A4 0040a0e1
	ldr      r0, [r4, #0x48]          ; 020262A8 480094e5
	bl       Sub_02025808             ; 020262AC 55fdffeb
	ldr      r0, [pc, #0x14]          ; 020262B0 14009fe5
	mov      r1, r4                   ; 020262B4 0410a0e1
	bl       Sub_02027FE0             ; 020262B8 480700eb
	ldr      r0, [r4, #0x2c]          ; 020262BC 2c0094e5
	bic      r0, r0, #1               ; 020262C0 0100c0e3
	str      r0, [r4, #0x2c]          ; 020262C4 2c0084e5
	pop      {r4, pc}                 ; 020262C8 1080bde8
	.word    0x02160958          ; 020262CC


Sub_020262D0::
; Leaf function (calls nothing)
; arm at 0x020262D0, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x10]          ; 020262D0 10109fe5
	mov      r2, #0                   ; 020262D4 0020a0e3
	ldr      r0, [pc, #0xc]           ; 020262D8 0c009fe5
	str      r2, [r1]                 ; 020262DC 002081e5
	str      r2, [r0]                 ; 020262E0 002080e5
	bx       lr                       ; 020262E4 1eff2fe1
	.word    0x021609E4          ; 020262E8
	.word    0x02160A2C          ; 020262EC


Sub_020262F0::
; General logic (not yet identified)
; arm at 0x020262F0, 0x80 bytes
; calls: Sub_02027E64, Sub_02027E7C, Sub_02026370, Sub_02027E30, Sub_02008E74
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020262F0 38402de9
	ldr      r4, [pc, #0x70]          ; 020262F4 70409fe5
	ldr      r0, [r4]                 ; 020262F8 000094e5
	cmp      r0, #0                   ; 020262FC 000050e3
	popeq    {r3, r4, r5, pc}         ; 02026300 3880bd08
	ldr      r0, [r4, #4]             ; 02026304 040094e5
	cmp      r0, #0                   ; 02026308 000050e3
	popne    {r3, r4, r5, pc}         ; 0202630C 3880bd18
	add      r0, r4, #0x3c            ; 02026310 3c0084e2
	bl       Sub_02027E64             ; 02026314 d20600eb
	ldr      r0, [r4, #0x4c]          ; 02026318 4c0094e5
	cmp      r0, #0                   ; 0202631C 000050e3
	beq      .loc_0202633C            ; 02026320 0500000a
	add      r0, r4, #0x3c            ; 02026324 3c0084e2
	bl       Sub_02027E7C             ; 02026328 d30600eb
	cmp      r0, #0                   ; 0202632C 000050e3
	beq      .loc_0202633C            ; 02026330 0100000a
	bl       Sub_02026370             ; 02026334 0d0000eb
	pop      {r3, r4, r5, pc}         ; 02026338 3880bde8
.loc_0202633C:
	add      r0, r4, #0x3c            ; 0202633C 3c0084e2
	bl       Sub_02027E30             ; 02026340 ba0600eb
	ldr      r1, [r4, #0x50]          ; 02026344 501094e5
	asr      r5, r0, #8               ; 02026348 4054a0e1
	cmp      r5, r1                   ; 0202634C 010055e1
	popeq    {r3, r4, r5, pc}         ; 02026350 3880bd08
	ldr      r0, [r4, #0x24]          ; 02026354 240094e5
	mov      r1, r5                   ; 02026358 0510a0e1
	mov      r2, #0                   ; 0202635C 0020a0e3
	bl       Sub_02008E74             ; 02026360 c38affeb
	str      r5, [r4, #0x50]          ; 02026364 505084e5
	pop      {r3, r4, r5, pc}         ; 02026368 3880bde8
	.word    0x02160A2C          ; 0202636C


Sub_02026370::
; Contains a loop
; arm at 0x02026370, 0xE8 bytes
; calls: Sub_02008DF0, Sub_020094D0, Sub_020092C8, Sub_02009464, Sub_02005CB4, Sub_020257EC, Sub_020257BC, Sub_02025808 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02026370 f8402de9
	ldr      r4, [pc, #0xd4]          ; 02026374 d4409fe5
	ldr      r0, [r4]                 ; 02026378 000094e5
	cmp      r0, #0                   ; 0202637C 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02026380 f880bd08
	ldr      r1, [r4, #0x2c]          ; 02026384 2c1094e5
	mov      r3, #0                   ; 02026388 0030a0e3
	cmp      r1, #0                   ; 0202638C 000051e3
	movge    r7, #1                   ; 02026390 0170a0a3
	movlt    r7, #0                   ; 02026394 0070a0b3
	cmp      r7, #0                   ; 02026398 000057e3
	movne    r0, #1                   ; 0202639C 0100a013
	lslne    r2, r0, r1               ; 020263A0 1021a011
	ldr      r0, [r4, #0x24]          ; 020263A4 240094e5
	ldr      r1, [r4, #0x28]          ; 020263A8 281094e5
	moveq    r2, #0                   ; 020263AC 0020a003
	bl       Sub_02008DF0             ; 020263B0 8e8affeb
	cmp      r7, #0                   ; 020263B4 000057e3
	beq      .loc_020263F4            ; 020263B8 0d00000a
	bl       Sub_020094D0             ; 020263BC 438cffeb
	mov      r5, r0                   ; 020263C0 0050a0e1
	mov      r0, #1                   ; 020263C4 0100a0e3
	bl       Sub_020092C8             ; 020263C8 be8bffeb
	mov      r0, r5                   ; 020263CC 0500a0e1
	bl       Sub_02009464             ; 020263D0 238cffeb
	ldr      r6, [pc, #0x78]          ; 020263D4 78609fe5
	mov      r5, #0                   ; 020263D8 0050a0e3
.loc_020263DC:
	mov      r0, r6                   ; 020263DC 0600a0e1
	mov      r1, r5                   ; 020263E0 0510a0e1
	mov      r2, r5                   ; 020263E4 0520a0e1
	bl       Sub_02005CB4             ; 020263E8 317effeb
	cmp      r0, #0                   ; 020263EC 000050e3
	bne      .loc_020263DC            ; 020263F0 f9ffff1a
.loc_020263F4:
	ldr      r0, [r4, #0x28]          ; 020263F4 280094e5
	cmp      r0, #0                   ; 020263F8 000050e3
	beq      .loc_02026404            ; 020263FC 0000000a
	bl       Sub_020257EC             ; 02026400 f9fcffeb
.loc_02026404:
	ldr      r0, [r4, #0x20]          ; 02026404 200094e5
	cmp      r0, #0                   ; 02026408 000050e3
	beq      .loc_02026414            ; 0202640C 0000000a
	bl       Sub_020257BC             ; 02026410 e9fcffeb
.loc_02026414:
	cmp      r7, #0                   ; 02026414 000057e3
	beq      .loc_02026424            ; 02026418 0100000a
	ldr      r0, [r4, #0x2c]          ; 0202641C 2c0094e5
	bl       Sub_02025808             ; 02026420 f8fcffeb
.loc_02026424:
	ldr      r0, [r4, #4]             ; 02026424 040094e5
	cmp      r0, #1                   ; 02026428 010050e3
	bne      .loc_02026444            ; 0202642C 0400001a
	mov      r0, #0                   ; 02026430 0000a0e3
	mov      r1, r0                   ; 02026434 0010a0e1
	mov      r2, r0                   ; 02026438 0020a0e1
	mov      r3, r0                   ; 0202643C 0030a0e1
	bl       Sub_02008F1C             ; 02026440 b58affeb
.loc_02026444:
	mov      r0, #0                   ; 02026444 0000a0e3
	str      r0, [r4]                 ; 02026448 000084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0202644C f880bde8
	.word    0x02160A2C          ; 02026450
	.word    0x021609EC          ; 02026454


Sub_02026458::
; General logic (not yet identified)
; arm at 0x02026458, 0x58 bytes
; calls: Sub_02008DF0, Sub_020094D0, Sub_020092C8, Sub_02009464
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02026458 10402de9
	ldr      r3, [pc, #0x48]          ; 0202645C 48309fe5
	ldr      r0, [r3]                 ; 02026460 000093e5
	cmp      r0, #0                   ; 02026464 000050e3
	popeq    {r4, pc}                 ; 02026468 1080bd08
	ldr      r1, [r3, #0x2c]          ; 0202646C 2c1093e5
	cmp      r1, #0                   ; 02026470 000051e3
	movge    r0, #1                   ; 02026474 0100a0a3
	lslge    r2, r0, r1               ; 02026478 1021a0a1
	ldr      r0, [r3, #0x24]          ; 0202647C 240093e5
	ldr      r1, [r3, #0x28]          ; 02026480 281093e5
	movlt    r2, #0                   ; 02026484 0020a0b3
	mov      r3, #0                   ; 02026488 0030a0e3
	bl       Sub_02008DF0             ; 0202648C 578affeb
	bl       Sub_020094D0             ; 02026490 0e8cffeb
	mov      r4, r0                   ; 02026494 0040a0e1
	mov      r0, #1                   ; 02026498 0100a0e3
	bl       Sub_020092C8             ; 0202649C 898bffeb
	mov      r0, r4                   ; 020264A0 0400a0e1
	bl       Sub_02009464             ; 020264A4 ee8bffeb
	pop      {r4, pc}                 ; 020264A8 1080bde8
	.word    0x02160A2C          ; 020264AC


CacheMpu_020264B0::
; General logic (not yet identified)
; arm at 0x020264B0, 0x7C bytes, class: cache_mpu
; calls: Memset_02007EC4, CacheMpu_02006154, Sub_02008DC8
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020264B0 10402de9
	ldr      r4, [pc, #0x6c]          ; 020264B4 6c409fe5
	ldr      r0, [r4]                 ; 020264B8 000094e5
	cmp      r0, #0                   ; 020264BC 000050e3
	popeq    {r4, pc}                 ; 020264C0 1080bd08
	ldr      r1, [r4, #0xc]           ; 020264C4 0c1094e5
	mov      r0, #0                   ; 020264C8 0000a0e3
	ldr      r2, [r4, #0x14]          ; 020264CC 142094e5
	str      r0, [r4, #0x1c]          ; 020264D0 1c0084e5
	bl       Memset_02007EC4          ; 020264D4 7a86ffeb
	ldr      r1, [r4, #0x10]          ; 020264D8 101094e5
	ldr      r2, [r4, #0x14]          ; 020264DC 142094e5
	mov      r0, #0                   ; 020264E0 0000a0e3
	bl       Memset_02007EC4          ; 020264E4 7686ffeb
	ldr      r0, [r4, #0xc]           ; 020264E8 0c0094e5
	ldr      r1, [r4, #0x14]          ; 020264EC 141094e5
	bl       CacheMpu_02006154        ; 020264F0 177fffeb
	ldr      r0, [r4, #0x10]          ; 020264F4 100094e5
	ldr      r1, [r4, #0x14]          ; 020264F8 141094e5
	bl       CacheMpu_02006154        ; 020264FC 147fffeb
	ldr      r1, [r4, #0x2c]          ; 02026500 2c1094e5
	mov      r3, #0                   ; 02026504 0030a0e3
	cmp      r1, #0                   ; 02026508 000051e3
	movge    r0, #1                   ; 0202650C 0100a0a3
	lslge    r2, r0, r1               ; 02026510 1021a0a1
	ldr      r0, [r4, #0x24]          ; 02026514 240094e5
	ldr      r1, [r4, #0x28]          ; 02026518 281094e5
	movlt    r2, #0                   ; 0202651C 0020a0b3
	bl       Sub_02008DC8             ; 02026520 288affeb
	pop      {r4, pc}                 ; 02026524 1080bde8
	.word    0x02160A2C          ; 02026528


Sub_0202652C::
; General logic (not yet identified)
; arm at 0x0202652C, 0xB0 bytes
; calls: Sub_0200B318, Sub_0200B2EC, Sub_0200B3E4, Sub_0200B43C, Sub_020265DC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0202652C f8402de9
	mov      r6, r0                   ; 02026530 0060a0e1
	mov      ip, #0                   ; 02026534 00c0a0e3
	str      ip, [r6, #0x90]          ; 02026538 90c086e5
	str      ip, [r6, #0x88]          ; 0202653C 88c086e5
	str      ip, [r6, #0x8c]          ; 02026540 8cc086e5
	add      r0, r6, #0x7c            ; 02026544 7c0086e2
	mov      r7, r1                   ; 02026548 0170a0e1
	mov      r5, r2                   ; 0202654C 0250a0e1
	mov      r4, r3                   ; 02026550 0340a0e1
	str      ip, [r6, #0x94]          ; 02026554 94c086e5
	bl       Sub_0200B318             ; 02026558 6e93ffeb
	cmp      r0, #0                   ; 0202655C 000050e3
	beq      .loc_02026588            ; 02026560 0800000a
	add      r0, r6, #0x34            ; 02026564 340086e2
	bl       Sub_0200B2EC             ; 02026568 5f93ffeb
	add      r1, r6, #0x7c            ; 0202656C 7c1086e2
	add      r0, r6, #0x34            ; 02026570 340086e2
	ldm      r1, {r1, r2}             ; 02026574 060091e8
	bl       Sub_0200B3E4             ; 02026578 9993ffeb
	cmp      r0, #0                   ; 0202657C 000050e3
	bne      .loc_020265B0            ; 02026580 0a00001a
	pop      {r3, r4, r5, r6, r7, pc} ; 02026584 f880bde8
.loc_02026588:
	mov      r0, #0                   ; 02026588 0000a0e3
	mov      r1, r7                   ; 0202658C 0710a0e1
	str      r0, [r6, #0x7c]          ; 02026590 7c0086e5
	sub      r3, r0, #1               ; 02026594 013040e2
	add      r0, r6, #0x34            ; 02026598 340086e2
	mov      r2, #1                   ; 0202659C 0120a0e3
	str      r3, [r6, #0x80]          ; 020265A0 803086e5
	bl       Sub_0200B43C             ; 020265A4 a493ffeb
	cmp      r0, #0                   ; 020265A8 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020265AC f880bd08
.loc_020265B0:
	mov      r3, #1                   ; 020265B0 0130a0e3
	mov      r0, r6                   ; 020265B4 0600a0e1
	mov      r1, r5                   ; 020265B8 0510a0e1
	mov      r2, r4                   ; 020265BC 0420a0e1
	str      r3, [r6, #0x30]          ; 020265C0 303086e5
	bl       Sub_020265DC             ; 020265C4 040000eb
	cmp      r0, #0                   ; 020265C8 000050e3
	ldrne    r0, [pc, #4]             ; 020265CC 04009f15
	strne    r6, [r0]                 ; 020265D0 00608015
	pop      {r3, r4, r5, r6, r7, pc} ; 020265D4 f880bde8
	.word    0x02160A80          ; 020265D8


Sub_020265DC::
; General logic (not yet identified)
; arm at 0x020265DC, 0x1D8 bytes
; calls: Sub_0200B584, Sub_0200B5B0, Sub_02026D30
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020265DC 78402de9
	sub      sp, sp, #4               ; 020265E0 04d04de2
	mov      r5, r0                   ; 020265E4 0050a0e1
	mov      r4, r1                   ; 020265E8 0140a0e1
	mov      r1, #0                   ; 020265EC 0010a0e3
	mov      r6, r2                   ; 020265F0 0260a0e1
	mov      r2, r1                   ; 020265F4 0120a0e1
	add      r0, r5, #0x34            ; 020265F8 340085e2
	bl       Sub_0200B584             ; 020265FC e093ffeb
	cmp      r0, #0                   ; 02026600 000050e3
	addeq    sp, sp, #4               ; 02026604 04d08d02
	moveq    r0, #0                   ; 02026608 0000a003
	popeq    {r3, r4, r5, r6, pc}     ; 0202660C 7880bd08
	mov      r1, r5                   ; 02026610 0510a0e1
	add      r0, r5, #0x34            ; 02026614 340085e2
	mov      r2, #0x30                ; 02026618 3020a0e3
	bl       Sub_0200B5B0             ; 0202661C e393ffeb
	cmp      r0, #0x30                ; 02026620 300050e3
	addne    sp, sp, #4               ; 02026624 04d08d12
	movne    r0, #0                   ; 02026628 0000a013
	popne    {r3, r4, r5, r6, pc}     ; 0202662C 7880bd18
	cmp      r4, #0                   ; 02026630 000054e3
	beq      .loc_0202679C            ; 02026634 5800000a
	mov      r0, #0                   ; 02026638 0000a0e3
	str      r0, [sp]                 ; 0202663C 00008de5
	ldr      r1, [r5, #0x1c]          ; 02026640 1c1095e5
	; func pointer
	ldr      r2, [pc, #0x15c]         ; 02026644 5c219fe5
	mov      r0, r4                   ; 02026648 0400a0e1
	mov      r3, r5                   ; 0202664C 0530a0e1
	bl       Sub_02026D30             ; 02026650 b60100eb
	cmp      r0, #0                   ; 02026654 000050e3
	str      r0, [r5, #0x90]          ; 02026658 900085e5
	addeq    sp, sp, #4               ; 0202665C 04d08d02
	moveq    r0, #0                   ; 02026660 0000a003
	popeq    {r3, r4, r5, r6, pc}     ; 02026664 7880bd08
	ldr      r1, [r5, #0x18]          ; 02026668 181095e5
	add      r0, r5, #0x34            ; 0202666C 340085e2
	mov      r2, #0                   ; 02026670 0020a0e3
	bl       Sub_0200B584             ; 02026674 c293ffeb
	cmp      r0, #0                   ; 02026678 000050e3
	addeq    sp, sp, #4               ; 0202667C 04d08d02
	moveq    r0, #0                   ; 02026680 0000a003
	popeq    {r3, r4, r5, r6, pc}     ; 02026684 7880bd08
	ldr      r1, [r5, #0x90]          ; 02026688 901095e5
	ldr      r2, [r5, #0x1c]          ; 0202668C 1c2095e5
	add      r0, r5, #0x34            ; 02026690 340085e2
	bl       Sub_0200B5B0             ; 02026694 c593ffeb
	ldr      r1, [r5, #0x1c]          ; 02026698 1c1095e5
	cmp      r0, r1                   ; 0202669C 010050e1
	addne    sp, sp, #4               ; 020266A0 04d08d12
	mov      r0, #0                   ; 020266A4 0000a0e3
	popne    {r3, r4, r5, r6, pc}     ; 020266A8 7880bd18
	str      r0, [sp]                 ; 020266AC 00008de5
	ldr      r1, [r5, #0x24]          ; 020266B0 241095e5
	; func pointer
	ldr      r2, [pc, #0xf0]          ; 020266B4 f0209fe5
	mov      r0, r4                   ; 020266B8 0400a0e1
	mov      r3, r5                   ; 020266BC 0530a0e1
	bl       Sub_02026D30             ; 020266C0 9a0100eb
	cmp      r0, #0                   ; 020266C4 000050e3
	str      r0, [r5, #0x88]          ; 020266C8 880085e5
	addeq    sp, sp, #4               ; 020266CC 04d08d02
	moveq    r0, #0                   ; 020266D0 0000a003
	popeq    {r3, r4, r5, r6, pc}     ; 020266D4 7880bd08
	ldr      r1, [r5, #0x20]          ; 020266D8 201095e5
	add      r0, r5, #0x34            ; 020266DC 340085e2
	mov      r2, #0                   ; 020266E0 0020a0e3
	bl       Sub_0200B584             ; 020266E4 a693ffeb
	cmp      r0, #0                   ; 020266E8 000050e3
	addeq    sp, sp, #4               ; 020266EC 04d08d02
	moveq    r0, #0                   ; 020266F0 0000a003
	popeq    {r3, r4, r5, r6, pc}     ; 020266F4 7880bd08
	ldr      r1, [r5, #0x88]          ; 020266F8 881095e5
	ldr      r2, [r5, #0x24]          ; 020266FC 242095e5
	add      r0, r5, #0x34            ; 02026700 340085e2
	bl       Sub_0200B5B0             ; 02026704 a993ffeb
	ldr      r1, [r5, #0x24]          ; 02026708 241095e5
	cmp      r0, r1                   ; 0202670C 010050e1
	addne    sp, sp, #4               ; 02026710 04d08d12
	movne    r0, #0                   ; 02026714 0000a013
	popne    {r3, r4, r5, r6, pc}     ; 02026718 7880bd18
	cmp      r6, #0                   ; 0202671C 000056e3
	ldrne    r1, [r5, #0x14]          ; 02026720 14109515
	cmpne    r1, #0                   ; 02026724 00005113
	beq      .loc_0202679C            ; 02026728 1b00000a
	; func pointer
	ldr      r2, [pc, #0x7c]          ; 0202672C 7c209fe5
	mov      ip, #0                   ; 02026730 00c0a0e3
	mov      r0, r4                   ; 02026734 0400a0e1
	mov      r3, r5                   ; 02026738 0530a0e1
	str      ip, [sp]                 ; 0202673C 00c08de5
	bl       Sub_02026D30             ; 02026740 7a0100eb
	cmp      r0, #0                   ; 02026744 000050e3
	str      r0, [r5, #0x8c]          ; 02026748 8c0085e5
	addeq    sp, sp, #4               ; 0202674C 04d08d02
	moveq    r0, #0                   ; 02026750 0000a003
	popeq    {r3, r4, r5, r6, pc}     ; 02026754 7880bd08
	ldr      r1, [r5, #0x10]          ; 02026758 101095e5
	add      r0, r5, #0x34            ; 0202675C 340085e2
	mov      r2, #0                   ; 02026760 0020a0e3
	bl       Sub_0200B584             ; 02026764 8693ffeb
	cmp      r0, #0                   ; 02026768 000050e3
	addeq    sp, sp, #4               ; 0202676C 04d08d02
	moveq    r0, #0                   ; 02026770 0000a003
	popeq    {r3, r4, r5, r6, pc}     ; 02026774 7880bd08
	ldr      r1, [r5, #0x8c]          ; 02026778 8c1095e5
	ldr      r2, [r5, #0x14]          ; 0202677C 142095e5
	add      r0, r5, #0x34            ; 02026780 340085e2
	bl       Sub_0200B5B0             ; 02026784 8993ffeb
	ldr      r1, [r5, #0x14]          ; 02026788 141095e5
	cmp      r0, r1                   ; 0202678C 010050e1
	addne    sp, sp, #4               ; 02026790 04d08d12
	movne    r0, #0                   ; 02026794 0000a013
	popne    {r3, r4, r5, r6, pc}     ; 02026798 7880bd18
.loc_0202679C:
	mov      r0, #1                   ; 0202679C 0100a0e3
	add      sp, sp, #4               ; 020267A0 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020267A4 7880bde8
	; func pointer -> Thunk_02026BC8
	.word    0x02026BC8          ; 020267A8
	; func pointer -> Thunk_02026BD4
	.word    0x02026BD4          ; 020267AC
	; func pointer -> Thunk_02026BE0
	.word    0x02026BE0          ; 020267B0


Sub_020267B4::
; Contains a loop
; arm at 0x020267B4, 0xC4 bytes
; calls: Memcpy_02007ED8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020267B4 38402de9
	mov      r5, r0                   ; 020267B8 0050a0e1
	mov      r4, r1                   ; 020267BC 0140a0e1
	mov      r0, r4                   ; 020267C0 0400a0e1
	mov      r1, r5                   ; 020267C4 0510a0e1
	mov      r2, #0x30                ; 020267C8 3020a0e3
	bl       Memcpy_02007ED8          ; 020267CC c185ffeb
	ldr      r0, [r5, #0x18]          ; 020267D0 180095e5
	mov      r3, #0                   ; 020267D4 0030a0e3
	cmp      r0, #0                   ; 020267D8 000050e3
	moveq    r0, #0                   ; 020267DC 0000a003
	addne    r0, r4, r0               ; 020267E0 00008410
	str      r0, [r5, #0x90]          ; 020267E4 900085e5
	ldr      r0, [r5, #0x20]          ; 020267E8 200095e5
	cmp      r0, #0                   ; 020267EC 000050e3
	moveq    r0, #0                   ; 020267F0 0000a003
	addne    r0, r4, r0               ; 020267F4 00008410
	str      r0, [r5, #0x88]          ; 020267F8 880085e5
	ldr      r0, [r5, #0x10]          ; 020267FC 100095e5
	cmp      r0, #0                   ; 02026800 000050e3
	moveq    r0, #0                   ; 02026804 0000a003
	addne    r0, r4, r0               ; 02026808 00008410
	str      r0, [r5, #0x8c]          ; 0202680C 8c0085e5
	str      r3, [r5, #0x94]          ; 02026810 943085e5
	ldr      r2, [r5, #0x88]          ; 02026814 882095e5
	ldr      r0, [r2, #8]             ; 02026818 080092e5
	cmp      r0, #0                   ; 0202681C 000050e3
	bls      .loc_02026860            ; 02026820 0e00009a
	mov      ip, r3                   ; 02026824 03c0a0e1
	mov      r1, r3                   ; 02026828 0310a0e1
.loc_0202682C:
	add      r2, r2, #0xc             ; 0202682C 0c2082e2
	ldr      r0, [r2, ip]             ; 02026830 0c0092e7
	add      r2, r2, ip               ; 02026834 0c2082e0
	cmp      r0, #0                   ; 02026838 000050e3
	moveq    r0, r1                   ; 0202683C 0100a001
	addne    r0, r4, r0               ; 02026840 00008410
	str      r0, [r2, #8]             ; 02026844 080082e5
	ldr      r2, [r5, #0x88]          ; 02026848 882095e5
	add      r3, r3, #1               ; 0202684C 013083e2
	ldr      r0, [r2, #8]             ; 02026850 080092e5
	add      ip, ip, #0x10            ; 02026854 10c08ce2
	cmp      r3, r0                   ; 02026858 000053e1
	blo      .loc_0202682C            ; 0202685C f2ffff3a
.loc_02026860:
	mov      r1, #0                   ; 02026860 0010a0e3
	ldr      r0, [pc, #8]             ; 02026864 08009fe5
	str      r1, [r5, #0x30]          ; 02026868 301085e5
	str      r5, [r0]                 ; 0202686C 005080e5
	pop      {r3, r4, r5, pc}         ; 02026870 3880bde8
	.word    0x02160A80          ; 02026874


Sub_02026878::
; Leaf function (calls nothing)
; arm at 0x02026878, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 02026878 0c109fe5
	ldr      r2, [r1]                 ; 0202687C 002091e5
	str      r0, [r1]                 ; 02026880 000081e5
	mov      r0, r2                   ; 02026884 0200a0e1
	bx       lr                       ; 02026888 1eff2fe1
	.word    0x02160A80          ; 0202688C


Thunk_02026890::
; Thunk/veneer: forwards control to another routine
; arm at 0x02026890, 0x10 bytes
; called from 5 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 02026890 04009fe5
	ldr      r0, [r0]                 ; 02026894 000090e5
	bx       lr                       ; 02026898 1eff2fe1
	.word    0x02160A80          ; 0202689C


Sub_020268A0::
; Leaf function (calls nothing)
; arm at 0x020268A0, 0x64 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x58]          ; 020268A0 58109fe5
	ldr      r3, [r1]                 ; 020268A4 003091e5
	ldr      r2, [r3, #0x90]          ; 020268A8 902093e5
	ldr      r1, [r2, #8]             ; 020268AC 081092e5
	cmp      r1, #0                   ; 020268B0 000051e3
	moveq    r2, #0                   ; 020268B4 0020a003
	addne    r2, r2, r1               ; 020268B8 01208210
	cmp      r2, #0                   ; 020268BC 000052e3
	moveq    r0, #0                   ; 020268C0 0000a003
	bxeq     lr                       ; 020268C4 1eff2f01
	cmp      r0, #0                   ; 020268C8 000050e3
	movlt    r0, #0                   ; 020268CC 0000a0b3
	bxlt     lr                       ; 020268D0 1eff2fb1
	ldr      r1, [r2]                 ; 020268D4 001092e5
	cmp      r0, r1                   ; 020268D8 010050e1
	movhs    r0, #0                   ; 020268DC 0000a023
	bxhs     lr                       ; 020268E0 1eff2f21
	add      r0, r2, r0, lsl #2       ; 020268E4 000182e0
	ldr      r1, [r0, #4]             ; 020268E8 041090e5
	ldr      r0, [r3, #0x90]          ; 020268EC 900093e5
	cmp      r1, #0                   ; 020268F0 000051e3
	moveq    r0, #0                   ; 020268F4 0000a003
	addne    r0, r0, r1               ; 020268F8 01008010
	bx       lr                       ; 020268FC 1eff2fe1
	.word    0x02160A80          ; 02026900


Sub_02026904::
; Leaf function (calls nothing)
; arm at 0x02026904, 0x64 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x58]          ; 02026904 58109fe5
	ldr      r3, [r1]                 ; 02026908 003091e5
	ldr      r2, [r3, #0x90]          ; 0202690C 902093e5
	ldr      r1, [r2, #0xc]           ; 02026910 0c1092e5
	cmp      r1, #0                   ; 02026914 000051e3
	moveq    r2, #0                   ; 02026918 0020a003
	addne    r2, r2, r1               ; 0202691C 01208210
	cmp      r2, #0                   ; 02026920 000052e3
	moveq    r0, #0                   ; 02026924 0000a003
	bxeq     lr                       ; 02026928 1eff2f01
	cmp      r0, #0                   ; 0202692C 000050e3
	movlt    r0, #0                   ; 02026930 0000a0b3
	bxlt     lr                       ; 02026934 1eff2fb1
	ldr      r1, [r2]                 ; 02026938 001092e5
	cmp      r0, r1                   ; 0202693C 010050e1
	movhs    r0, #0                   ; 02026940 0000a023
	bxhs     lr                       ; 02026944 1eff2f21
	add      r0, r2, r0, lsl #2       ; 02026948 000182e0
	ldr      r1, [r0, #4]             ; 0202694C 041090e5
	ldr      r0, [r3, #0x90]          ; 02026950 900093e5
	cmp      r1, #0                   ; 02026954 000051e3
	moveq    r0, #0                   ; 02026958 0000a003
	addne    r0, r0, r1               ; 0202695C 01008010
	bx       lr                       ; 02026960 1eff2fe1
	.word    0x02160A80          ; 02026964


Sub_02026968::
; Leaf function (calls nothing)
; arm at 0x02026968, 0x64 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x58]          ; 02026968 58109fe5
	ldr      r3, [r1]                 ; 0202696C 003091e5
	ldr      r2, [r3, #0x90]          ; 02026970 902093e5
	ldr      r1, [r2, #0x10]          ; 02026974 101092e5
	cmp      r1, #0                   ; 02026978 000051e3
	moveq    r2, #0                   ; 0202697C 0020a003
	addne    r2, r2, r1               ; 02026980 01208210
	cmp      r2, #0                   ; 02026984 000052e3
	moveq    r0, #0                   ; 02026988 0000a003
	bxeq     lr                       ; 0202698C 1eff2f01
	cmp      r0, #0                   ; 02026990 000050e3
	movlt    r0, #0                   ; 02026994 0000a0b3
	bxlt     lr                       ; 02026998 1eff2fb1
	ldr      r1, [r2]                 ; 0202699C 001092e5
	cmp      r0, r1                   ; 020269A0 010050e1
	movhs    r0, #0                   ; 020269A4 0000a023
	bxhs     lr                       ; 020269A8 1eff2f21
	add      r0, r2, r0, lsl #2       ; 020269AC 000182e0
	ldr      r1, [r0, #4]             ; 020269B0 041090e5
	ldr      r0, [r3, #0x90]          ; 020269B4 900093e5
	cmp      r1, #0                   ; 020269B8 000051e3
	moveq    r0, #0                   ; 020269BC 0000a003
	addne    r0, r0, r1               ; 020269C0 01008010
	bx       lr                       ; 020269C4 1eff2fe1
	.word    0x02160A80          ; 020269C8


Sub_020269CC::
; Leaf function (calls nothing)
; arm at 0x020269CC, 0x64 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x58]          ; 020269CC 58109fe5
	ldr      r3, [r1]                 ; 020269D0 003091e5
	ldr      r2, [r3, #0x90]          ; 020269D4 902093e5
	ldr      r1, [r2, #0x14]          ; 020269D8 141092e5
	cmp      r1, #0                   ; 020269DC 000051e3
	moveq    r2, #0                   ; 020269E0 0020a003
	addne    r2, r2, r1               ; 020269E4 01208210
	cmp      r2, #0                   ; 020269E8 000052e3
	moveq    r0, #0                   ; 020269EC 0000a003
	bxeq     lr                       ; 020269F0 1eff2f01
	cmp      r0, #0                   ; 020269F4 000050e3
	movlt    r0, #0                   ; 020269F8 0000a0b3
	bxlt     lr                       ; 020269FC 1eff2fb1
	ldr      r1, [r2]                 ; 02026A00 001092e5
	cmp      r0, r1                   ; 02026A04 010050e1
	movhs    r0, #0                   ; 02026A08 0000a023
	bxhs     lr                       ; 02026A0C 1eff2f21
	add      r0, r2, r0, lsl #2       ; 02026A10 000182e0
	ldr      r1, [r0, #4]             ; 02026A14 041090e5
	ldr      r0, [r3, #0x90]          ; 02026A18 900093e5
	cmp      r1, #0                   ; 02026A1C 000051e3
	moveq    r0, #0                   ; 02026A20 0000a003
	addne    r0, r0, r1               ; 02026A24 01008010
	bx       lr                       ; 02026A28 1eff2fe1
	.word    0x02160A80          ; 02026A2C


Sub_02026A30::
; Leaf function (calls nothing)
; arm at 0x02026A30, 0x64 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x58]          ; 02026A30 58109fe5
	ldr      r3, [r1]                 ; 02026A34 003091e5
	ldr      r2, [r3, #0x90]          ; 02026A38 902093e5
	ldr      r1, [r2, #0x18]          ; 02026A3C 181092e5
	cmp      r1, #0                   ; 02026A40 000051e3
	moveq    r2, #0                   ; 02026A44 0020a003
	addne    r2, r2, r1               ; 02026A48 01208210
	cmp      r2, #0                   ; 02026A4C 000052e3
	moveq    r0, #0                   ; 02026A50 0000a003
	bxeq     lr                       ; 02026A54 1eff2f01
	cmp      r0, #0                   ; 02026A58 000050e3
	movlt    r0, #0                   ; 02026A5C 0000a0b3
	bxlt     lr                       ; 02026A60 1eff2fb1
	ldr      r1, [r2]                 ; 02026A64 001092e5
	cmp      r0, r1                   ; 02026A68 010050e1
	movhs    r0, #0                   ; 02026A6C 0000a023
	bxhs     lr                       ; 02026A70 1eff2f21
	add      r0, r2, r0, lsl #2       ; 02026A74 000182e0
	ldr      r1, [r0, #4]             ; 02026A78 041090e5
	ldr      r0, [r3, #0x90]          ; 02026A7C 900093e5
	cmp      r1, #0                   ; 02026A80 000051e3
	moveq    r0, #0                   ; 02026A84 0000a003
	addne    r0, r0, r1               ; 02026A88 01008010
	bx       lr                       ; 02026A8C 1eff2fe1
	.word    0x02160A80          ; 02026A90


Sub_02026A94::
; Leaf function (calls nothing)
; arm at 0x02026A94, 0x28 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x1c]          ; 02026A94 1c109fe5
	ldr      r1, [r1]                 ; 02026A98 001091e5
	ldr      r2, [r1, #0x88]          ; 02026A9C 882091e5
	ldr      r1, [r2, #8]             ; 02026AA0 081092e5
	cmp      r0, r1                   ; 02026AA4 010050e1
	movhs    r0, #0                   ; 02026AA8 0000a023
	addlo    r0, r2, r0, lsl #4       ; 02026AAC 00028230
	ldrlo    r0, [r0, #0x10]          ; 02026AB0 10009035
	bx       lr                       ; 02026AB4 1eff2fe1
	.word    0x02160A80          ; 02026AB8


Sub_02026ABC::
; Contains a loop
; arm at 0x02026ABC, 0xC8 bytes
; calls: Sub_0200B584, Sub_0200B5B0
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02026ABC f84f2de9
	ldr      r4, [pc, #0xb8]          ; 02026AC0 b8409fe5
	mov      sb, r2                   ; 02026AC4 0290a0e1
	ldr      r7, [r4]                 ; 02026AC8 007094e5
	mov      sl, r1                   ; 02026ACC 01a0a0e1
	ldr      r2, [r7, #0x88]          ; 02026AD0 882097e5
	mov      r8, r3                   ; 02026AD4 0380a0e1
	ldr      r1, [r2, #8]             ; 02026AD8 081092e5
	cmp      r0, r1                   ; 02026ADC 010050e1
	mvnhs    r0, #0                   ; 02026AE0 0000e023
	pophs    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02026AE4 f88fbd28
	ldr      r5, [r7, #0x94]          ; 02026AE8 945097e5
	add      r1, r2, #0xc             ; 02026AEC 0c1082e2
	cmp      r5, #0                   ; 02026AF0 000055e3
	moveq    r5, sb                   ; 02026AF4 0950a001
	add      fp, r1, r0, lsl #4       ; 02026AF8 00b281e0
	cmp      sb, #0                   ; 02026AFC 000059e3
	mov      r4, #0                   ; 02026B00 0040a0e3
	ble      .loc_02026B78            ; 02026B04 1b0000da
.loc_02026B08:
	ldr      r0, [fp, #4]             ; 02026B08 04009be5
	sub      r6, sb, r4               ; 02026B0C 046049e0
	cmp      r6, r5                   ; 02026B10 050056e1
	movgt    r6, r5                   ; 02026B14 0560a0c1
	sub      r0, r0, r8               ; 02026B18 080040e0
	cmp      r6, r0                   ; 02026B1C 000056e1
	movhi    r6, r0                   ; 02026B20 0060a081
	cmp      r6, #0                   ; 02026B24 000056e3
	beq      .loc_02026B78            ; 02026B28 1200000a
	ldr      r1, [fp]                 ; 02026B2C 00109be5
	mov      r2, #0                   ; 02026B30 0020a0e3
	add      r0, r7, #0x34            ; 02026B34 340087e2
	add      r1, r1, r8               ; 02026B38 081081e0
	bl       Sub_0200B584             ; 02026B3C 9092ffeb
	cmp      r0, #0                   ; 02026B40 000050e3
	mvneq    r0, #0                   ; 02026B44 0000e003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02026B48 f88fbd08
	mov      r1, sl                   ; 02026B4C 0a10a0e1
	mov      r2, r6                   ; 02026B50 0620a0e1
	add      r0, r7, #0x34            ; 02026B54 340087e2
	bl       Sub_0200B5B0             ; 02026B58 9492ffeb
	cmp      r0, #0                   ; 02026B5C 000050e3
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02026B60 f88fbdb8
	add      r4, r4, r0               ; 02026B64 004084e0
	cmp      r4, sb                   ; 02026B68 090054e1
	add      r8, r8, r0               ; 02026B6C 008088e0
	add      sl, sl, r0               ; 02026B70 00a08ae0
	blt      .loc_02026B08            ; 02026B74 e3ffffba
.loc_02026B78:
	mov      r0, r4                   ; 02026B78 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02026B7C f88fbde8
	.word    0x02160A80          ; 02026B80


Sub_02026B84::
; Leaf function (calls nothing)
; arm at 0x02026B84, 0x28 bytes
; called from 9 known site(s)
	.arm
	ldr      r1, [pc, #0x1c]          ; 02026B84 1c109fe5
	ldr      r1, [r1]                 ; 02026B88 001091e5
	ldr      r2, [r1, #0x88]          ; 02026B8C 882091e5
	ldr      r1, [r2, #8]             ; 02026B90 081092e5
	cmp      r0, r1                   ; 02026B94 010050e1
	movhs    r0, #0                   ; 02026B98 0000a023
	addlo    r0, r2, r0, lsl #4       ; 02026B9C 00028230
	ldrlo    r0, [r0, #0x14]          ; 02026BA0 14009035
	bx       lr                       ; 02026BA4 1eff2fe1
	.word    0x02160A80          ; 02026BA8


Sub_02026BAC::
; Leaf function (calls nothing)
; arm at 0x02026BAC, 0x1C bytes
; called from 5 known site(s)
	.arm
	ldr      r2, [pc, #0x10]          ; 02026BAC 10209fe5
	ldr      r2, [r2]                 ; 02026BB0 002092e5
	ldr      r2, [r2, #0x88]          ; 02026BB4 882092e5
	add      r0, r2, r0, lsl #4       ; 02026BB8 000282e0
	str      r1, [r0, #0x14]          ; 02026BBC 141080e5
	bx       lr                       ; 02026BC0 1eff2fe1
	.word    0x02160A80          ; 02026BC4


Thunk_02026BC8::
; Thunk/veneer: forwards control to another routine
; arm at 0x02026BC8, 0xC bytes
; called from 0 known site(s)
	.arm
	mov      r0, #0                   ; 02026BC8 0000a0e3
	str      r0, [r2, #0x90]          ; 02026BCC 900082e5
	bx       lr                       ; 02026BD0 1eff2fe1


Thunk_02026BD4::
; Thunk/veneer: forwards control to another routine
; arm at 0x02026BD4, 0xC bytes
; called from 0 known site(s)
	.arm
	mov      r0, #0                   ; 02026BD4 0000a0e3
	str      r0, [r2, #0x88]          ; 02026BD8 880082e5
	bx       lr                       ; 02026BDC 1eff2fe1


Thunk_02026BE0::
; Thunk/veneer: forwards control to another routine
; arm at 0x02026BE0, 0xC bytes
; called from 0 known site(s)
	.arm
	mov      r0, #0                   ; 02026BE0 0000a0e3
	str      r0, [r2, #0x8c]          ; 02026BE4 8c0082e5
	bx       lr                       ; 02026BE8 1eff2fe1


Sub_02026BEC::
; General logic (not yet identified)
; arm at 0x02026BEC, 0x70 bytes
; calls: Sub_0202889C, Sub_02026EC8, Thunk_020288D4
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02026BEC 38402de9
	add      r2, r0, #3               ; 02026BF0 032080e2
	add      r0, r0, r1               ; 02026BF4 010080e0
	bic      r5, r2, #3               ; 02026BF8 0350c2e3
	cmp      r5, r0                   ; 02026BFC 000055e1
	movhi    r0, #0                   ; 02026C00 0000a083
	pophi    {r3, r4, r5, pc}         ; 02026C04 3880bd88
	sub      r1, r0, r5               ; 02026C08 051040e0
	cmp      r1, #0x10                ; 02026C0C 100051e3
	movlo    r0, #0                   ; 02026C10 0000a033
	poplo    {r3, r4, r5, pc}         ; 02026C14 3880bd38
	add      r0, r5, #0x10            ; 02026C18 100085e2
	sub      r1, r1, #0x10            ; 02026C1C 101041e2
	mov      r2, #0                   ; 02026C20 0020a0e3
	bl       Sub_0202889C             ; 02026C24 1c0700eb
	movs     r4, r0                   ; 02026C28 0040b0e1
	moveq    r0, #0                   ; 02026C2C 0000a003
	popeq    {r3, r4, r5, pc}         ; 02026C30 3880bd08
	mov      r0, r5                   ; 02026C34 0500a0e1
	mov      r1, r4                   ; 02026C38 0410a0e1
	bl       Sub_02026EC8             ; 02026C3C a10000eb
	cmp      r0, #0                   ; 02026C40 000050e3
	movne    r0, r5                   ; 02026C44 0500a011
	popne    {r3, r4, r5, pc}         ; 02026C48 3880bd18
	mov      r0, r4                   ; 02026C4C 0400a0e1
	bl       Thunk_020288D4           ; 02026C50 1f0700eb
	mov      r0, #0                   ; 02026C54 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02026C58 3880bde8


Sub_02026C5C::
; General logic (not yet identified)
; arm at 0x02026C5C, 0x18 bytes
; calls: Sub_02026C74, Thunk_020288D4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02026C5C 10402de9
	mov      r4, r0                   ; 02026C60 0040a0e1
	bl       Sub_02026C74             ; 02026C64 020000eb
	ldr      r0, [r4]                 ; 02026C68 000094e5
	bl       Thunk_020288D4           ; 02026C6C 180700eb
	pop      {r4, pc}                 ; 02026C70 1080bde8


Sub_02026C74::
; Contains a loop
; arm at 0x02026C74, 0xBC bytes
; calls: Sub_02028058, Sub_02027FE0, Sub_02028914, Sub_02026F38, Sub_02026EFC
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02026C74 f0472de9
	mov      r8, r0                   ; 02026C78 0080a0e1
	mov      r6, #0                   ; 02026C7C 0060a0e3
	mov      r1, r6                   ; 02026C80 0610a0e1
	add      r0, r8, #4               ; 02026C84 040088e2
	bl       Sub_02028058             ; 02026C88 f20400eb
	movs     r5, r0                   ; 02026C8C 0050b0e1
	beq      .loc_02026D0C            ; 02026C90 1d00000a
	mov      sl, #1                   ; 02026C94 01a0a0e3
	mov      sb, r6                   ; 02026C98 0690a0e1
	mov      r4, r6                   ; 02026C9C 0640a0e1
.loc_02026CA0:
	mov      r0, r5                   ; 02026CA0 0500a0e1
	mov      r1, r4                   ; 02026CA4 0410a0e1
	bl       Sub_02028058             ; 02026CA8 ea0400eb
	movs     r7, r0                   ; 02026CAC 0070b0e1
	beq      .loc_02026CEC            ; 02026CB0 0d00000a
.loc_02026CB4:
	ldr      ip, [r7, #0xc]           ; 02026CB4 0cc097e5
	cmp      ip, #0                   ; 02026CB8 00005ce3
	beq      .loc_02026CD8            ; 02026CBC 0500000a
	ldr      r1, [r7, #8]             ; 02026CC0 081097e5
	ldr      r2, [r7, #0x10]          ; 02026CC4 102097e5
	ldr      r3, [r7, #0x14]          ; 02026CC8 143097e5
	add      r0, r7, #0x20            ; 02026CCC 200087e2
	blx      ip                       ; 02026CD0 3cff2fe1
	mov      r6, sl                   ; 02026CD4 0a60a0e1
.loc_02026CD8:
	mov      r0, r5                   ; 02026CD8 0500a0e1
	mov      r1, r7                   ; 02026CDC 0710a0e1
	bl       Sub_02028058             ; 02026CE0 dc0400eb
	movs     r7, r0                   ; 02026CE4 0070b0e1
	bne      .loc_02026CB4            ; 02026CE8 f1ffff1a
.loc_02026CEC:
	mov      r1, r5                   ; 02026CEC 0510a0e1
	add      r0, r8, #4               ; 02026CF0 040088e2
	bl       Sub_02027FE0             ; 02026CF4 b90400eb
	mov      r1, sb                   ; 02026CF8 0910a0e1
	add      r0, r8, #4               ; 02026CFC 040088e2
	bl       Sub_02028058             ; 02026D00 d40400eb
	movs     r5, r0                   ; 02026D04 0050b0e1
	bne      .loc_02026CA0            ; 02026D08 e4ffff1a
.loc_02026D0C:
	ldr      r0, [r8]                 ; 02026D0C 000098e5
	mov      r1, #3                   ; 02026D10 0310a0e3
	bl       Sub_02028914             ; 02026D14 fe0600eb
	cmp      r6, #0                   ; 02026D18 000056e3
	beq      .loc_02026D24            ; 02026D1C 0000000a
	bl       Sub_02026F38             ; 02026D20 840000eb
.loc_02026D24:
	mov      r0, r8                   ; 02026D24 0800a0e1
	bl       Sub_02026EFC             ; 02026D28 730000eb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02026D2C f087bde8


Sub_02026D30::
; General logic (not yet identified)
; arm at 0x02026D30, 0x68 bytes
; calls: Sub_020288E0, Sub_02028058, Sub_02027ED8
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02026D30 f0412de9
	mov      r7, r1                   ; 02026D34 0170a0e1
	mov      r8, r0                   ; 02026D38 0080a0e1
	add      r0, r7, #0x1f            ; 02026D3C 1f0087e2
	bic      r1, r0, #0x1f            ; 02026D40 1f10c0e3
	mov      r6, r2                   ; 02026D44 0260a0e1
	ldr      r0, [r8]                 ; 02026D48 000098e5
	add      r1, r1, #0x20            ; 02026D4C 201081e2
	mov      r2, #0x20                ; 02026D50 2020a0e3
	mov      r5, r3                   ; 02026D54 0350a0e1
	bl       Sub_020288E0             ; 02026D58 e00600eb
	movs     r4, r0                   ; 02026D5C 0040b0e1
	moveq    r0, #0                   ; 02026D60 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 02026D64 f081bd08
	add      r0, r8, #4               ; 02026D68 040088e2
	mov      r1, #0                   ; 02026D6C 0010a0e3
	bl       Sub_02028058             ; 02026D70 b80400eb
	str      r7, [r4, #8]             ; 02026D74 087084e5
	str      r6, [r4, #0xc]           ; 02026D78 0c6084e5
	ldr      r2, [sp, #0x18]          ; 02026D7C 18209de5
	str      r5, [r4, #0x10]          ; 02026D80 105084e5
	mov      r1, r4                   ; 02026D84 0410a0e1
	str      r2, [r4, #0x14]          ; 02026D88 142084e5
	bl       Sub_02027ED8             ; 02026D8C 510400eb
	add      r0, r4, #0x20            ; 02026D90 200084e2
	pop      {r4, r5, r6, r7, r8, pc} ; 02026D94 f081bde8


Sub_02026D98::
; General logic (not yet identified)
; arm at 0x02026D98, 0x4C bytes
; calls: Sub_02028940, Sub_02026EFC, Memcpy_02028990
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02026D98 10402de9
	mov      r4, r0                   ; 02026D9C 0040a0e1
	ldrh     r1, [r4, #0xc]           ; 02026DA0 bc10d4e1
	ldr      r0, [r4]                 ; 02026DA4 000094e5
	bl       Sub_02028940             ; 02026DA8 e40600eb
	cmp      r0, #0                   ; 02026DAC 000050e3
	mvneq    r0, #0                   ; 02026DB0 0000e003
	popeq    {r4, pc}                 ; 02026DB4 1080bd08
	mov      r0, r4                   ; 02026DB8 0400a0e1
	bl       Sub_02026EFC             ; 02026DBC 4e0000eb
	cmp      r0, #0                   ; 02026DC0 000050e3
	ldrhne   r0, [r4, #0xc]           ; 02026DC4 bc00d411
	subne    r0, r0, #1               ; 02026DC8 01004012
	popne    {r4, pc}                 ; 02026DCC 1080bd18
	ldr      r0, [r4]                 ; 02026DD0 000094e5
	mov      r1, #0                   ; 02026DD4 0010a0e3
	bl       Memcpy_02028990          ; 02026DD8 ec0600eb
	mvn      r0, #0                   ; 02026DDC 0000e0e3
	pop      {r4, pc}                 ; 02026DE0 1080bde8


Sub_02026DE4::
; Contains a loop
; arm at 0x02026DE4, 0xD4 bytes
; calls: Sub_02026C74, Sub_02028058, Sub_02027FE0, Memcpy_02028990, Sub_02026F38, Sub_02028940, Sub_02026EFC
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02026DE4 f0472de9
	mov      r8, #0                   ; 02026DE8 0080a0e3
	movs     sb, r1                   ; 02026DEC 0190b0e1
	mov      sl, r0                   ; 02026DF0 00a0a0e1
	mov      r7, r8                   ; 02026DF4 0870a0e1
	bne      .loc_02026E04            ; 02026DF8 0100001a
	bl       Sub_02026C74             ; 02026DFC 9cffffeb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02026E00 f087bde8
.loc_02026E04:
	ldrh     r0, [sl, #0xc]           ; 02026E04 bc00dae1
	cmp      sb, r0                   ; 02026E08 000059e1
	bge      .loc_02026E88            ; 02026E0C 1d0000aa
	mov      r4, #1                   ; 02026E10 0140a0e3
	mov      r5, r8                   ; 02026E14 0850a0e1
.loc_02026E18:
	mov      r1, r5                   ; 02026E18 0510a0e1
	add      r0, sl, #4               ; 02026E1C 04008ae2
	bl       Sub_02028058             ; 02026E20 8c0400eb
	mov      r1, r8                   ; 02026E24 0810a0e1
	mov      r6, r0                   ; 02026E28 0060a0e1
	bl       Sub_02028058             ; 02026E2C 890400eb
	movs     r8, r0                   ; 02026E30 0080b0e1
	beq      .loc_02026E70            ; 02026E34 0d00000a
.loc_02026E38:
	ldr      ip, [r8, #0xc]           ; 02026E38 0cc098e5
	cmp      ip, #0                   ; 02026E3C 00005ce3
	beq      .loc_02026E5C            ; 02026E40 0500000a
	ldr      r1, [r8, #8]             ; 02026E44 081098e5
	ldr      r2, [r8, #0x10]          ; 02026E48 102098e5
	ldr      r3, [r8, #0x14]          ; 02026E4C 143098e5
	add      r0, r8, #0x20            ; 02026E50 200088e2
	blx      ip                       ; 02026E54 3cff2fe1
	mov      r7, r4                   ; 02026E58 0470a0e1
.loc_02026E5C:
	mov      r0, r6                   ; 02026E5C 0600a0e1
	mov      r1, r8                   ; 02026E60 0810a0e1
	bl       Sub_02028058             ; 02026E64 7b0400eb
	movs     r8, r0                   ; 02026E68 0080b0e1
	bne      .loc_02026E38            ; 02026E6C f1ffff1a
.loc_02026E70:
	mov      r1, r6                   ; 02026E70 0610a0e1
	add      r0, sl, #4               ; 02026E74 04008ae2
	bl       Sub_02027FE0             ; 02026E78 580400eb
	ldrh     r0, [sl, #0xc]           ; 02026E7C bc00dae1
	cmp      sb, r0                   ; 02026E80 000059e1
	blt      .loc_02026E18            ; 02026E84 e3ffffba
.loc_02026E88:
	ldr      r0, [sl]                 ; 02026E88 00009ae5
	mov      r1, sb                   ; 02026E8C 0910a0e1
	bl       Memcpy_02028990          ; 02026E90 be0600eb
	cmp      r7, #0                   ; 02026E94 000057e3
	beq      .loc_02026EA0            ; 02026E98 0000000a
	bl       Sub_02026F38             ; 02026E9C 250000eb
.loc_02026EA0:
	ldrh     r1, [sl, #0xc]           ; 02026EA0 bc10dae1
	ldr      r0, [sl]                 ; 02026EA4 00009ae5
	bl       Sub_02028940             ; 02026EA8 a40600eb
	mov      r0, sl                   ; 02026EAC 0a00a0e1
	bl       Sub_02026EFC             ; 02026EB0 110000eb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02026EB4 f087bde8


Thunk_02026EB8::
; Thunk/veneer: forwards control to another routine
; arm at 0x02026EB8, 0x10 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 02026EB8 04c09fe5
	mov      r1, #0                   ; 02026EBC 0010a0e3
	bx       ip                       ; 02026EC0 1cff2fe1
	; func pointer -> Sub_02027E94
	.word    0x02027E94          ; 02026EC4


Sub_02026EC8::
; General logic (not yet identified)
; arm at 0x02026EC8, 0x34 bytes
; calls: Sub_02027E94, Sub_02026EFC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02026EC8 38402de9
	mov      r5, r0                   ; 02026ECC 0050a0e1
	mov      r4, r1                   ; 02026ED0 0140a0e1
	add      r0, r5, #4               ; 02026ED4 040085e2
	mov      r1, #0xc                 ; 02026ED8 0c10a0e3
	bl       Sub_02027E94             ; 02026EDC ec0300eb
	mov      r0, r5                   ; 02026EE0 0500a0e1
	str      r4, [r5]                 ; 02026EE4 004085e5
	bl       Sub_02026EFC             ; 02026EE8 030000eb
	cmp      r0, #0                   ; 02026EEC 000050e3
	movne    r0, #1                   ; 02026EF0 0100a013
	moveq    r0, #0                   ; 02026EF4 0000a003
	pop      {r3, r4, r5, pc}         ; 02026EF8 3880bde8


Sub_02026EFC::
; General logic (not yet identified)
; arm at 0x02026EFC, 0x3C bytes
; calls: Sub_020288E0, Thunk_02026EB8, Sub_02027ED8
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02026EFC 38402de9
	mov      r5, r0                   ; 02026F00 0050a0e1
	ldr      r0, [r5]                 ; 02026F04 000095e5
	mov      r1, #0x14                ; 02026F08 1410a0e3
	mov      r2, #4                   ; 02026F0C 0420a0e3
	bl       Sub_020288E0             ; 02026F10 720600eb
	movs     r4, r0                   ; 02026F14 0040b0e1
	moveq    r0, #0                   ; 02026F18 0000a003
	popeq    {r3, r4, r5, pc}         ; 02026F1C 3880bd08
	bl       Thunk_02026EB8           ; 02026F20 e4ffffeb
	mov      r1, r4                   ; 02026F24 0410a0e1
	add      r0, r5, #4               ; 02026F28 040085e2
	bl       Sub_02027ED8             ; 02026F2C e90300eb
	mov      r0, #1                   ; 02026F30 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02026F34 3880bde8


Sub_02026F38::
; General logic (not yet identified)
; arm at 0x02026F38, 0x20 bytes
; calls: Sub_020094D0, Sub_020092C8, Sub_02009464
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02026F38 10402de9
	bl       Sub_020094D0             ; 02026F3C 6389ffeb
	mov      r4, r0                   ; 02026F40 0040a0e1
	mov      r0, #1                   ; 02026F44 0100a0e3
	bl       Sub_020092C8             ; 02026F48 de88ffeb
	mov      r0, r4                   ; 02026F4C 0400a0e1
	bl       Sub_02009464             ; 02026F50 4389ffeb
	pop      {r4, pc}                 ; 02026F54 1080bde8

