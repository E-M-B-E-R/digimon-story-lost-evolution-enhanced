; display/display_020861E4.s  0x020861E4-0x02086E14  (display)
; Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. Categories are heuristic.

	.text


ObjSub_020861E4::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; Uses multiply instructions
; arm at 0x020861E4, 0x200 bytes, class: display
; calls: ObjSub_02086124, ObjSub_0208617C, DivmodU32, ObjSub_02081430, ObjSub_02081488, ObjSub_02080BA4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020861E4 f8432de9
	mov      r8, r1                   ; 020861E8 0180a0e1
	ldr      r1, [r8, #0xc]           ; 020861EC 0c1098e5
	mov      sb, r0                   ; 020861F0 0090a0e1
	ldr      r0, [r1, #0xc]           ; 020861F4 0c0091e5
	mov      r1, #1                   ; 020861F8 0110a0e3
	cmp      r0, #0                   ; 020861FC 000050e3
	moveq    r1, #0                   ; 02086200 0010a003
	cmp      r1, #0                   ; 02086204 000051e3
	ldrne    r6, [r0]                 ; 02086208 00609015
	mov      r5, r2                   ; 0208620C 0250a0e1
	moveq    r6, #0                   ; 02086210 0060a003
	cmp      r6, #0                   ; 02086214 000056e3
	ldrbeq   r0, [sb, #5]             ; 02086218 0500d905
	mov      r4, r3                   ; 0208621C 0340a0e1
	cmpeq    r0, #1                   ; 02086220 01005003
	ldreq    r0, [sb, #0x14]          ; 02086224 14009905
	ldreq    r6, [r0, #0x10]          ; 02086228 10609005
	cmp      r6, #0                   ; 0208622C 000056e3
	movne    r7, #0                   ; 02086230 0070a013
	bne      .loc_02086250            ; 02086234 0500001a
	mov      r0, sb                   ; 02086238 0900a0e1
	mov      r1, r8                   ; 0208623C 0810a0e1
	mov      r2, r5                   ; 02086240 0520a0e1
	mov      r3, r4                   ; 02086244 0430a0e1
	bl       ObjSub_02086124          ; 02086248 b5ffffeb
	mov      r7, r0                   ; 0208624C 0070a0e1
.loc_02086250:
	cmp      r7, #0                   ; 02086250 000057e3
	bne      .loc_020863C0            ; 02086254 5900001a
	bl       ObjSub_0208617C          ; 02086258 c7ffffeb
	mov      r7, r0                   ; 0208625C 0070a0e1
	str      sb, [r7]                 ; 02086260 009087e5
	str      r8, [r7, #4]             ; 02086264 048087e5
	str      r5, [r7, #8]             ; 02086268 085087e5
	str      r4, [r7, #0x10]          ; 0208626C 104087e5
	mov      r4, #0                   ; 02086270 0040a0e3
	str      r4, [r7, #0xc]           ; 02086274 0c4087e5
	cmp      r5, #1                   ; 02086278 010055e3
	bhi      .loc_02086390            ; 0208627C 4300008a
	cmp      r5, #0                   ; 02086280 000055e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	moveq    r0, #0x4000000           ; 02086284 0103a003
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldreq    r1, [r0]                 ; 02086288 00109005
	ldreq    r0, [pc, #0x140]         ; 0208628C 40019f05
	; HW: Engine B display regs
	ldrne    r1, [pc, #0x140]         ; 02086290 40119f15
	ldrne    r0, [pc, #0x138]         ; 02086294 38019f15
	ldrne    r1, [r1]                 ; 02086298 00109115
	movne    r4, #1                   ; 0208629C 0140a013
	and      r2, r1, r0               ; 020862A0 002001e0
	ldr      r1, [pc, #0x130]         ; 020862A4 30119fe5
	cmp      r2, r1                   ; 020862A8 010052e1
	bgt      .loc_020862C0            ; 020862AC 030000ca
	bge      .loc_020862EC            ; 020862B0 0d0000aa
	cmp      r2, #0x10                ; 020862B4 100052e3
	beq      .loc_020862E4            ; 020862B8 0900000a
	b        .loc_02086304            ; 020862BC 100000ea
.loc_020862C0:
	add      r0, r1, #0x100000        ; 020862C0 010681e2
	cmp      r2, r0                   ; 020862C4 000052e1
	bgt      .loc_020862D4            ; 020862C8 010000ca
	beq      .loc_020862F4            ; 020862CC 0800000a
	b        .loc_02086304            ; 020862D0 0b0000ea
.loc_020862D4:
	add      r0, r1, #0x200000        ; 020862D4 020681e2
	cmp      r2, r0                   ; 020862D8 000052e1
	beq      .loc_020862FC            ; 020862DC 0600000a
	b        .loc_02086304            ; 020862E0 070000ea
.loc_020862E4:
	mov      r5, #0x20                ; 020862E4 2050a0e3
	b        .loc_02086308            ; 020862E8 060000ea
.loc_020862EC:
	mov      r5, #0x40                ; 020862EC 4050a0e3
	b        .loc_02086308            ; 020862F0 040000ea
.loc_020862F4:
	mov      r5, #0x80                ; 020862F4 8050a0e3
	b        .loc_02086308            ; 020862F8 020000ea
.loc_020862FC:
	mov      r5, #0x100               ; 020862FC 015ca0e3
	b        .loc_02086308            ; 02086300 000000ea
.loc_02086304:
	mov      r5, #0                   ; 02086304 0050a0e3
.loc_02086308:
	cmp      r6, #0                   ; 02086308 000056e3
	beq      .loc_02086328            ; 0208630C 0500000a
	mov      r0, r6                   ; 02086310 0600a0e1
	mov      r1, r5                   ; 02086314 0510a0e1
	bl       DivmodU32                ; 02086318 9577feeb
	strh     r0, [r7, #0x18]          ; 0208631C b801c7e1
	str      r6, [r7, #0x14]          ; 02086320 146087e5
	b        .loc_02086350            ; 02086324 090000ea
.loc_02086328:
	ldr      r0, [r7]                 ; 02086328 000097e5
	mov      r1, r5                   ; 0208632C 0510a0e1
	ldr      r0, [r0, #0x14]          ; 02086330 140090e5
	ldr      r0, [r0, #0x10]          ; 02086334 100090e5
	bl       DivmodU32                ; 02086338 8d77feeb
	strh     r0, [r7, #0x18]          ; 0208633C b801c7e1
	ldr      r0, [r7]                 ; 02086340 000097e5
	ldr      r0, [r0, #0x14]          ; 02086344 140090e5
	ldr      r0, [r0, #0x10]          ; 02086348 100090e5
	str      r0, [r7, #0x14]          ; 0208634C 140087e5
.loc_02086350:
	ldrh     r0, [r7, #0x18]          ; 02086350 b801d7e1
	cmp      r0, #0                   ; 02086354 000050e3
	moveq    r0, #1                   ; 02086358 0100a003
	strheq   r0, [r7, #0x18]          ; 0208635C b801c701
	cmp      r4, #0                   ; 02086360 000054e3
	ldrh     r1, [r7, #0x18]          ; 02086364 b811d7e1
	ldr      r0, [r7, #0x10]          ; 02086368 100097e5
	bne      .loc_02086378            ; 0208636C 0100001a
	bl       ObjSub_02081430          ; 02086370 2eecffeb
	b        .loc_0208637C            ; 02086374 000000ea
.loc_02086378:
	bl       ObjSub_02081488          ; 02086378 42ecffeb
.loc_0208637C:
	strh     r0, [r7, #0x1a]          ; 0208637C ba01c7e1
	ldrh     r0, [r7, #0x1a]          ; 02086380 ba01d7e1
	mul      r1, r0, r5               ; 02086384 900501e0
	str      r1, [r7, #0x1c]          ; 02086388 1c1087e5
	b        .loc_020863C0            ; 0208638C 0b0000ea
.loc_02086390:
	strh     r4, [r7, #0x18]          ; 02086390 b841c7e1
	cmp      r6, #0                   ; 02086394 000056e3
	strne    r6, [r7, #0x14]          ; 02086398 14608715
	ldreq    r0, [r7]                 ; 0208639C 00009705
	ldreq    r0, [r0, #0x14]          ; 020863A0 14009005
	ldreq    r0, [r0, #0x10]          ; 020863A4 10009005
	streq    r0, [r7, #0x14]          ; 020863A8 14008705
	ldr      r0, [pc, #0x2c]          ; 020863AC 2c009fe5
	strh     r0, [r7, #0x1a]          ; 020863B0 ba01c7e1
	ldr      r0, [r7, #0x14]          ; 020863B4 140097e5
	bl       ObjSub_02080BA4          ; 020863B8 f9e9ffeb
	str      r0, [r7, #0x1c]          ; 020863BC 1c0087e5
.loc_020863C0:
	ldr      r1, [r7, #0xc]           ; 020863C0 0c1097e5
	mov      r0, r7                   ; 020863C4 0700a0e1
	add      r1, r1, #1               ; 020863C8 011081e2
	str      r1, [r7, #0xc]           ; 020863CC 0c1087e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020863D0 f883bde8
	.word    0x00300010          ; 020863D4
	; HW: Engine B display regs
	.word    0x04001000          ; 020863D8
	.word    0x00100010          ; 020863DC
	.word    0x0000FFFF          ; 020863E0


ObjSub_020863E4::
; General logic (not yet identified)
; arm at 0x020863E4, 0x7C bytes, class: display
; calls: ObjSub_020814E0, ObjSub_02086460, ObjSub_0208151C, ObjSub_0208655C, ObjSub_02080BE0, ObjSub_0208665C, ObjSub_020860D4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020863E4 10402de9
	mov      r4, r0                   ; 020863E8 0040a0e1
	ldr      r0, [r4, #0xc]           ; 020863EC 0c0094e5
	subs     r0, r0, #1               ; 020863F0 010050e2
	str      r0, [r4, #0xc]           ; 020863F4 0c0084e5
	bne      .loc_02086458            ; 020863F8 1600001a
	ldr      r0, [r4, #8]             ; 020863FC 080094e5
	cmp      r0, #1                   ; 02086400 010050e3
	bhi      .loc_02086440            ; 02086404 0d00008a
	cmp      r0, #0                   ; 02086408 000050e3
	ldrh     r1, [r4, #0x1a]          ; 0208640C ba11d4e1
	ldr      r0, [r4, #0x10]          ; 02086410 100094e5
	bne      .loc_0208642C            ; 02086414 0400001a
	bl       ObjSub_020814E0          ; 02086418 30ecffeb
	ldrh     r1, [r4, #0x1a]          ; 0208641C ba11d4e1
	ldr      r0, [r4, #0x10]          ; 02086420 100094e5
	bl       ObjSub_02086460          ; 02086424 0d0000eb
	b        .loc_02086450            ; 02086428 080000ea
.loc_0208642C:
	bl       ObjSub_0208151C          ; 0208642C 3aecffeb
	ldrh     r1, [r4, #0x1a]          ; 02086430 ba11d4e1
	ldr      r0, [r4, #0x10]          ; 02086434 100094e5
	bl       ObjSub_0208655C          ; 02086438 470000eb
	b        .loc_02086450            ; 0208643C 030000ea
.loc_02086440:
	ldr      r0, [r4, #0x1c]          ; 02086440 1c0094e5
	bl       ObjSub_02080BE0          ; 02086444 e5e9ffeb
	ldr      r0, [r4, #0x1c]          ; 02086448 1c0094e5
	bl       ObjSub_0208665C          ; 0208644C 820000eb
.loc_02086450:
	mov      r0, r4                   ; 02086450 0400a0e1
	bl       ObjSub_020860D4          ; 02086454 1effffeb
.loc_02086458:
	mov      r0, #1                   ; 02086458 0100a0e3
	pop      {r4, pc}                 ; 0208645C 1080bde8


ObjSub_02086460::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Uses multiply instructions
; Contains a loop
; arm at 0x02086460, 0xFC bytes, class: display
; calls: ObjSub_02081430
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02086460 f84f2de9
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r3, #0x4000000           ; 02086464 0133a0e3
	ldr      r2, [pc, #0xe4]          ; 02086468 e4209fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r4, [r3]                 ; 0208646C 004093e5
	sub      r3, r2, #0x200000        ; 02086470 023642e2
	and      r4, r4, r2               ; 02086474 024004e0
	mov      sl, r0                   ; 02086478 00a0a0e1
	mov      sb, r1                   ; 0208647C 0190a0e1
	cmp      r4, r3                   ; 02086480 030054e1
	bgt      .loc_020864A0            ; 02086484 050000ca
	mov      r0, r3                   ; 02086488 0300a0e1
	cmp      r4, r0                   ; 0208648C 000054e1
	bge      .loc_020864C8            ; 02086490 0c0000aa
	cmp      r4, #0x10                ; 02086494 100054e3
	beq      .loc_020864C0            ; 02086498 0800000a
	b        .loc_020864E0            ; 0208649C 0f0000ea
.loc_020864A0:
	sub      r0, r2, #0x100000        ; 020864A0 010642e2
	cmp      r4, r0                   ; 020864A4 000054e1
	bgt      .loc_020864B4            ; 020864A8 010000ca
	beq      .loc_020864D0            ; 020864AC 0700000a
	b        .loc_020864E0            ; 020864B0 0a0000ea
.loc_020864B4:
	cmp      r4, r2                   ; 020864B4 020054e1
	beq      .loc_020864D8            ; 020864B8 0600000a
	b        .loc_020864E0            ; 020864BC 070000ea
.loc_020864C0:
	mov      r8, #0x20                ; 020864C0 2080a0e3
	b        .loc_020864E4            ; 020864C4 060000ea
.loc_020864C8:
	mov      r8, #0x40                ; 020864C8 4080a0e3
	b        .loc_020864E4            ; 020864CC 040000ea
.loc_020864D0:
	mov      r8, #0x80                ; 020864D0 8080a0e3
	b        .loc_020864E4            ; 020864D4 020000ea
.loc_020864D8:
	mov      r8, #0x100               ; 020864D8 018ca0e3
	b        .loc_020864E4            ; 020864DC 000000ea
.loc_020864E0:
	mov      r8, #0                   ; 020864E0 0080a0e3
.loc_020864E4:
	ldr      r5, [pc, #0x6c]          ; 020864E4 6c509fe5
	mov      r6, #0                   ; 020864E8 0060a0e3
	mov      r4, #1                   ; 020864EC 0140a0e3
	mov      fp, #0x24                ; 020864F0 24b0a0e3
.loc_020864F4:
	mla      r7, r6, fp, r5           ; 020864F4 965b27e0
	ldr      r0, [r7, #8]             ; 020864F8 080097e5
	cmp      r0, #0                   ; 020864FC 000050e3
	bne      .loc_02086544            ; 02086500 0f00001a
	ldrh     r1, [r7, #0x1a]          ; 02086504 ba11d7e1
	cmp      r1, #0                   ; 02086508 000051e3
	beq      .loc_02086544            ; 0208650C 0c00000a
	ldr      r0, [r7, #0x10]          ; 02086510 100097e5
	cmp      r0, sl                   ; 02086514 0a0050e1
	bne      .loc_02086544            ; 02086518 0900001a
	cmp      r1, sb                   ; 0208651C 090051e1
	bls      .loc_02086544            ; 02086520 0700009a
	ldrh     r1, [r7, #0x18]          ; 02086524 b811d7e1
	mov      r0, sl                   ; 02086528 0a00a0e1
	bl       ObjSub_02081430          ; 0208652C bfebffeb
	strh     r0, [r7, #0x1a]          ; 02086530 ba01c7e1
	ldrh     r0, [r7, #0x1a]          ; 02086534 ba01d7e1
	mul      r1, r0, r8               ; 02086538 900801e0
	str      r1, [r7, #0x1c]          ; 0208653C 1c1087e5
	str      r4, [r7, #0x20]          ; 02086540 204087e5
.loc_02086544:
	add      r6, r6, #1               ; 02086544 016086e2
	cmp      r6, #0x80                ; 02086548 800056e3
	blt      .loc_020864F4            ; 0208654C e8ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02086550 f88fbde8
	.word    0x00300010          ; 02086554
	.word    0x0222EFFC          ; 02086558


ObjSub_0208655C::
; Accesses hardware: Engine B display regs
; Uses multiply instructions
; Contains a loop
; arm at 0x0208655C, 0x100 bytes, class: display
; calls: ObjSub_02081488
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0208655C f84f2de9
	; HW: Engine B display regs
	ldr      r3, [pc, #0xe8]          ; 02086560 e8309fe5
	ldr      r2, [pc, #0xe8]          ; 02086564 e8209fe5
	; HW: Engine B display regs
	ldr      r4, [r3]                 ; 02086568 004093e5
	sub      r3, r2, #0x200000        ; 0208656C 023642e2
	and      r4, r4, r2               ; 02086570 024004e0
	mov      sl, r0                   ; 02086574 00a0a0e1
	mov      sb, r1                   ; 02086578 0190a0e1
	cmp      r4, r3                   ; 0208657C 030054e1
	bgt      .loc_0208659C            ; 02086580 050000ca
	mov      r0, r3                   ; 02086584 0300a0e1
	cmp      r4, r0                   ; 02086588 000054e1
	bge      .loc_020865C4            ; 0208658C 0c0000aa
	cmp      r4, #0x10                ; 02086590 100054e3
	beq      .loc_020865BC            ; 02086594 0800000a
	b        .loc_020865DC            ; 02086598 0f0000ea
.loc_0208659C:
	sub      r0, r2, #0x100000        ; 0208659C 010642e2
	cmp      r4, r0                   ; 020865A0 000054e1
	bgt      .loc_020865B0            ; 020865A4 010000ca
	beq      .loc_020865CC            ; 020865A8 0700000a
	b        .loc_020865DC            ; 020865AC 0a0000ea
.loc_020865B0:
	cmp      r4, r2                   ; 020865B0 020054e1
	beq      .loc_020865D4            ; 020865B4 0600000a
	b        .loc_020865DC            ; 020865B8 070000ea
.loc_020865BC:
	mov      r8, #0x20                ; 020865BC 2080a0e3
	b        .loc_020865E0            ; 020865C0 060000ea
.loc_020865C4:
	mov      r8, #0x40                ; 020865C4 4080a0e3
	b        .loc_020865E0            ; 020865C8 040000ea
.loc_020865CC:
	mov      r8, #0x80                ; 020865CC 8080a0e3
	b        .loc_020865E0            ; 020865D0 020000ea
.loc_020865D4:
	mov      r8, #0x100               ; 020865D4 018ca0e3
	b        .loc_020865E0            ; 020865D8 000000ea
.loc_020865DC:
	mov      r8, #0                   ; 020865DC 0080a0e3
.loc_020865E0:
	ldr      r5, [pc, #0x70]          ; 020865E0 70509fe5
	mov      r6, #0                   ; 020865E4 0060a0e3
	mov      r4, #1                   ; 020865E8 0140a0e3
	mov      fp, #0x24                ; 020865EC 24b0a0e3
.loc_020865F0:
	mla      r7, r6, fp, r5           ; 020865F0 965b27e0
	ldr      r0, [r7, #8]             ; 020865F4 080097e5
	cmp      r0, #1                   ; 020865F8 010050e3
	bne      .loc_02086640            ; 020865FC 0f00001a
	ldrh     r1, [r7, #0x1a]          ; 02086600 ba11d7e1
	cmp      r1, #0                   ; 02086604 000051e3
	beq      .loc_02086640            ; 02086608 0c00000a
	ldr      r0, [r7, #0x10]          ; 0208660C 100097e5
	cmp      r0, sl                   ; 02086610 0a0050e1
	bne      .loc_02086640            ; 02086614 0900001a
	cmp      r1, sb                   ; 02086618 090051e1
	bls      .loc_02086640            ; 0208661C 0700009a
	ldrh     r1, [r7, #0x18]          ; 02086620 b811d7e1
	mov      r0, sl                   ; 02086624 0a00a0e1
	bl       ObjSub_02081488          ; 02086628 96ebffeb
	strh     r0, [r7, #0x1a]          ; 0208662C ba01c7e1
	ldrh     r0, [r7, #0x1a]          ; 02086630 ba01d7e1
	mul      r1, r0, r8               ; 02086634 900801e0
	str      r1, [r7, #0x1c]          ; 02086638 1c1087e5
	str      r4, [r7, #0x20]          ; 0208663C 204087e5
.loc_02086640:
	add      r6, r6, #1               ; 02086640 016086e2
	cmp      r6, #0x80                ; 02086644 800056e3
	blt      .loc_020865F0            ; 02086648 e8ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0208664C f88fbde8
	; HW: Engine B display regs
	.word    0x04001000          ; 02086650
	.word    0x00300010          ; 02086654
	.word    0x0222EFFC          ; 02086658


ObjSub_0208665C::
; Accesses hardware: Engine B display regs
; Uses multiply instructions
; Contains a loop
; arm at 0x0208665C, 0x6C bytes, class: display
; calls: ObjSub_02080BA4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208665C f8432de9
	; HW: Engine B display regs
	ldr      r1, [pc, #0x58]          ; 02086660 58109fe5
	mov      r7, r0                   ; 02086664 0070a0e1
	; HW: Engine B display regs
	ldr      r0, [r1]                 ; 02086668 000091e5
	ldr      r4, [pc, #0x50]          ; 0208666C 50409fe5
	mov      r5, #0                   ; 02086670 0050a0e3
	mov      sb, #1                   ; 02086674 0190a0e3
	mov      r8, #0x24                ; 02086678 2480a0e3
.loc_0208667C:
	mla      r6, r5, r8, r4           ; 0208667C 954826e0
	ldr      r0, [r6, #8]             ; 02086680 080096e5
	cmp      r0, #2                   ; 02086684 020050e3
	bne      .loc_020866B0            ; 02086688 0800001a
	ldr      r0, [r6, #0x1c]          ; 0208668C 1c0096e5
	cmp      r0, #0                   ; 02086690 000050e3
	beq      .loc_020866B0            ; 02086694 0500000a
	cmp      r0, r7                   ; 02086698 070050e1
	bls      .loc_020866B0            ; 0208669C 0300009a
	ldr      r0, [r6, #0x14]          ; 020866A0 140096e5
	bl       ObjSub_02080BA4          ; 020866A4 3ee9ffeb
	str      r0, [r6, #0x1c]          ; 020866A8 1c0086e5
	str      sb, [r6, #0x20]          ; 020866AC 209086e5
.loc_020866B0:
	add      r5, r5, #1               ; 020866B0 015085e2
	cmp      r5, #0x80                ; 020866B4 800055e3
	blt      .loc_0208667C            ; 020866B8 efffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020866BC f883bde8
	; HW: Engine B display regs
	.word    0x04001000          ; 020866C0
	.word    0x0222EFFC          ; 020866C4


Sub_020866C8::
; Leaf function (calls nothing)
; arm at 0x020866C8, 0x80 bytes
; called from 1 known site(s)
	.arm
	ldrh     r1, [r0, #0x1c]          ; 020866C8 bc11d0e1
	cmp      r1, #0x40                ; 020866CC 400051e3
	bgt      .loc_020866FC            ; 020866D0 090000ca
	bge      .loc_02086738            ; 020866D4 170000aa
	cmp      r1, #0x10                ; 020866D8 100051e3
	bgt      .loc_020866F0            ; 020866DC 030000ca
	bge      .loc_02086730            ; 020866E0 120000aa
	cmp      r1, #8                   ; 020866E4 080051e3
	moveq    r0, #0                   ; 020866E8 0000a003
	bx       lr                       ; 020866EC 1eff2fe1
.loc_020866F0:
	cmp      r1, #0x20                ; 020866F0 200051e3
	moveq    r0, #2                   ; 020866F4 0200a003
	bx       lr                       ; 020866F8 1eff2fe1
.loc_020866FC:
	cmp      r1, #0x100               ; 020866FC 010c51e3
	bgt      .loc_02086714            ; 02086700 030000ca
	bge      .loc_02086740            ; 02086704 0d0000aa
	cmp      r1, #0x80                ; 02086708 800051e3
	moveq    r0, #4                   ; 0208670C 0400a003
	bx       lr                       ; 02086710 1eff2fe1
.loc_02086714:
	cmp      r1, #0x200               ; 02086714 020c51e3
	bgt      .loc_02086724            ; 02086718 010000ca
	moveq    r0, #6                   ; 0208671C 0600a003
	bx       lr                       ; 02086720 1eff2fe1
.loc_02086724:
	cmp      r1, #0x400               ; 02086724 010b51e3
	moveq    r0, #7                   ; 02086728 0700a003
	bx       lr                       ; 0208672C 1eff2fe1
.loc_02086730:
	mov      r0, #1                   ; 02086730 0100a0e3
	bx       lr                       ; 02086734 1eff2fe1
.loc_02086738:
	mov      r0, #3                   ; 02086738 0300a0e3
	bx       lr                       ; 0208673C 1eff2fe1
.loc_02086740:
	mov      r0, #5                   ; 02086740 0500a0e3
	bx       lr                       ; 02086744 1eff2fe1


Sub_02086748::
; Leaf function (calls nothing)
; arm at 0x02086748, 0x80 bytes
; called from 1 known site(s)
	.arm
	ldrh     r1, [r0, #0x1e]          ; 02086748 be11d0e1
	cmp      r1, #0x40                ; 0208674C 400051e3
	bgt      .loc_0208677C            ; 02086750 090000ca
	bge      .loc_020867B8            ; 02086754 170000aa
	cmp      r1, #0x10                ; 02086758 100051e3
	bgt      .loc_02086770            ; 0208675C 030000ca
	bge      .loc_020867B0            ; 02086760 120000aa
	cmp      r1, #8                   ; 02086764 080051e3
	moveq    r0, #0                   ; 02086768 0000a003
	bx       lr                       ; 0208676C 1eff2fe1
.loc_02086770:
	cmp      r1, #0x20                ; 02086770 200051e3
	moveq    r0, #2                   ; 02086774 0200a003
	bx       lr                       ; 02086778 1eff2fe1
.loc_0208677C:
	cmp      r1, #0x100               ; 0208677C 010c51e3
	bgt      .loc_02086794            ; 02086780 030000ca
	bge      .loc_020867C0            ; 02086784 0d0000aa
	cmp      r1, #0x80                ; 02086788 800051e3
	moveq    r0, #4                   ; 0208678C 0400a003
	bx       lr                       ; 02086790 1eff2fe1
.loc_02086794:
	cmp      r1, #0x200               ; 02086794 020c51e3
	bgt      .loc_020867A4            ; 02086798 010000ca
	moveq    r0, #6                   ; 0208679C 0600a003
	bx       lr                       ; 020867A0 1eff2fe1
.loc_020867A4:
	cmp      r1, #0x400               ; 020867A4 010b51e3
	moveq    r0, #7                   ; 020867A8 0700a003
	bx       lr                       ; 020867AC 1eff2fe1
.loc_020867B0:
	mov      r0, #1                   ; 020867B0 0100a0e3
	bx       lr                       ; 020867B4 1eff2fe1
.loc_020867B8:
	mov      r0, #3                   ; 020867B8 0300a0e3
	bx       lr                       ; 020867BC 1eff2fe1
.loc_020867C0:
	mov      r0, #5                   ; 020867C0 0500a0e3
	bx       lr                       ; 020867C4 1eff2fe1


Sub_020867C8::
; Leaf function (calls nothing)
; arm at 0x020867C8, 0x80 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [r0, #0x14]          ; 020867C8 140090e5
	cmp      r0, #6                   ; 020867CC 060050e3
	addls    pc, pc, r0, lsl #2       ; 020867D0 00f18f90
	b        .loc_020867F4            ; 020867D4 060000ea
.loc_020867D8:
	b        .loc_02086800            ; 020867D8 080000ea
.loc_020867DC:
	b        .loc_02086808            ; 020867DC 090000ea
.loc_020867E0:
	b        .loc_02086810            ; 020867E0 0a0000ea
.loc_020867E4:
	b        .loc_02086818            ; 020867E4 0b0000ea
.loc_020867E8:
	b        .loc_02086820            ; 020867E8 0c0000ea
.loc_020867EC:
	b        .loc_02086828            ; 020867EC 0d0000ea
.loc_020867F0:
	b        .loc_02086830            ; 020867F0 0e0000ea
.loc_020867F4:
	cmp      r0, #0xff                ; 020867F4 ff0050e3
	beq      .loc_02086838            ; 020867F8 0e00000a
	b        .loc_02086840            ; 020867FC 0f0000ea
.loc_02086800:
	mov      r0, #2                   ; 02086800 0200a0e3
	bx       lr                       ; 02086804 1eff2fe1
.loc_02086808:
	mov      r0, #6                   ; 02086808 0600a0e3
	bx       lr                       ; 0208680C 1eff2fe1
.loc_02086810:
	mov      r0, #3                   ; 02086810 0300a0e3
	bx       lr                       ; 02086814 1eff2fe1
.loc_02086818:
	mov      r0, #1                   ; 02086818 0100a0e3
	bx       lr                       ; 0208681C 1eff2fe1
.loc_02086820:
	mov      r0, #4                   ; 02086820 0400a0e3
	bx       lr                       ; 02086824 1eff2fe1
.loc_02086828:
	mov      r0, #5                   ; 02086828 0500a0e3
	bx       lr                       ; 0208682C 1eff2fe1
.loc_02086830:
	mov      r0, #7                   ; 02086830 0700a0e3
	bx       lr                       ; 02086834 1eff2fe1
.loc_02086838:
	mov      r0, #0                   ; 02086838 0000a0e3
	bx       lr                       ; 0208683C 1eff2fe1
.loc_02086840:
	mov      r0, #0                   ; 02086840 0000a0e3
	bx       lr                       ; 02086844 1eff2fe1


Sub_02086848::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02086848, 0x34 bytes
; called from 7 known site(s)
	.arm
	ldr      r1, [pc, #0x24]          ; 02086848 24109fe5
	ldr      r1, [r1]                 ; 0208684C 001091e5
	cmp      r1, #0                   ; 02086850 000051e3
	moveq    r0, #0                   ; 02086854 0000a003
	bxeq     lr                       ; 02086858 1eff2f01
	cmp      r0, #8                   ; 0208685C 080050e3
	ldrlo    r2, [pc, #0x10]          ; 02086860 10209f35
	movhs    r0, #0                   ; 02086864 0000a023
	movlo    r1, #0xb4                ; 02086868 b410a033
	mlalo    r0, r1, r0, r2           ; 0208686C 91202030
	bx       lr                       ; 02086870 1eff2fe1
	.word    0x022301FC          ; 02086874
	.word    0x0223020C          ; 02086878


Strlen_0208687C::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0208687C, 0x38 bytes, class: strlen
; called from 1 known site(s)
	.arm
	ldr      r3, [pc, #0x2c]          ; 0208687C 2c309fe5
	mov      ip, #0                   ; 02086880 00c0a0e3
	mov      r0, #0xb4                ; 02086884 b400a0e3
.loc_02086888:
	mul      r2, ip, r0               ; 02086888 9c0002e0
	ldr      r1, [r3, r2]             ; 0208688C 021093e7
	cmp      r1, #0                   ; 02086890 000051e3
	addeq    r0, r3, r2               ; 02086894 02008300
	bxeq     lr                       ; 02086898 1eff2f01
	add      ip, ip, #1               ; 0208689C 01c08ce2
	cmp      ip, #8                   ; 020868A0 08005ce3
	blt      .loc_02086888            ; 020868A4 f7ffffba
	mov      r0, #0                   ; 020868A8 0000a0e3
	bx       lr                       ; 020868AC 1eff2fe1
	.word    0x0223020C          ; 020868B0


Sub_020868B4::
; Leaf function (calls nothing)
; arm at 0x020868B4, 0x14 bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 020868B4 08c09fe5
	mov      r1, #0                   ; 020868B8 0010a0e3
	mov      r2, #0xb4                ; 020868BC b420a0e3
	bx       ip                       ; 020868C0 1cff2fe1
	; func pointer -> MiCpuFill8
	.word    0x02007F88          ; 020868C4


Sub_020868C8::
; References strings: "P2D_DATA.PAK"
; arm at 0x020868C8, 0x90 bytes
; calls: Sub_02004604, Sub_0200461C, FsLookupPath, MiCpuFill8, TaskCreate
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020868C8 10402de9
	ldr      r4, [pc, #0x68]          ; 020868CC 68409fe5
	ldr      r0, [r4]                 ; 020868D0 000094e5
	cmp      r0, #0                   ; 020868D4 000050e3
	popne    {r4, pc}                 ; 020868D8 1080bd18
	bl       Sub_02004604             ; 020868DC 48f7fdeb
	cmp      r0, #0                   ; 020868E0 000050e3
	popeq    {r4, pc}                 ; 020868E4 1080bd08
	bl       Sub_0200461C             ; 020868E8 4bf7fdeb
	cmp      r0, #0                   ; 020868EC 000050e3
	popeq    {r4, pc}                 ; 020868F0 1080bd08
	; string "P2D_DATA.PAK"
	ldr      r0, [pc, #0x44]          ; 020868F4 44009fe5
	ldr      r1, [pc, #0x44]          ; 020868F8 44109fe5
	bl       FsLookupPath             ; 020868FC 090e00eb
	ldr      r0, [pc, #0x40]          ; 02086900 40009fe5
	mov      r1, #0                   ; 02086904 0010a0e3
	mov      r2, #0x5a0               ; 02086908 5a2ea0e3
	bl       MiCpuFill8               ; 0208690C 9d05feeb
	; func pointer
	ldr      r0, [pc, #0x34]          ; 02086910 34009fe5
	ldr      r1, [pc, #0x34]          ; 02086914 34109fe5
	bl       TaskCreate               ; 02086918 c3c9ffeb
	ldr      r1, [r0, #0x14]          ; 0208691C 141090e5
	; func pointer
	ldr      r0, [pc, #0x2c]          ; 02086920 2c009fe5
	str      r1, [r4]                 ; 02086924 001084e5
	mov      r1, #0x500               ; 02086928 051ca0e3
	bl       TaskCreate               ; 0208692C bec9ffeb
	ldr      r0, [r0, #0x14]          ; 02086930 140090e5
	str      r0, [r4, #4]             ; 02086934 040084e5
	pop      {r4, pc}                 ; 02086938 1080bde8
	.word    0x022301FC          ; 0208693C
	; ptr to string "P2D_DATA.PAK"
	.word    0x02151BE4          ; 02086940
	.word    0x02230204          ; 02086944
	.word    0x0223020C          ; 02086948
	; func pointer -> Thunk_02086E10
	.word    0x02086E10          ; 0208694C
	.word    0x00000223          ; 02086950
	; func pointer -> Gx3d_02086E14
	.word    0x02086E14          ; 02086954


Sub_02086958::
; General logic (not yet identified)
; arm at 0x02086958, 0x48 bytes
; calls: TaskDeleteById, MiCpuFill8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02086958 38402de9
	ldr      r4, [pc, #0x34]          ; 0208695C 34409fe5
	ldr      r0, [r4]                 ; 02086960 000094e5
	cmp      r0, #0                   ; 02086964 000050e3
	popeq    {r3, r4, r5, pc}         ; 02086968 3880bd08
	bl       TaskDeleteById           ; 0208696C edc9ffeb
	mov      r5, #0                   ; 02086970 0050a0e3
	str      r5, [r4]                 ; 02086974 005084e5
	ldr      r0, [r4, #4]             ; 02086978 040094e5
	bl       TaskDeleteById           ; 0208697C e9c9ffeb
	ldr      r0, [pc, #0x14]          ; 02086980 14009fe5
	mov      r1, r5                   ; 02086984 0510a0e1
	mov      r2, #0x5a0               ; 02086988 5a2ea0e3
	str      r5, [r4, #4]             ; 0208698C 045084e5
	bl       MiCpuFill8               ; 02086990 7c05feeb
	pop      {r3, r4, r5, pc}         ; 02086994 3880bde8
	.word    0x022301FC          ; 02086998
	.word    0x0223020C          ; 0208699C


Sub_020869A0::
; General logic (not yet identified)
; arm at 0x020869A0, 0x54 bytes
; calls: Sub_0208A23C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020869A0 08402de9
	ldr      r1, [pc, #0x3c]          ; 020869A4 3c109fe5
	mov      r2, r0                   ; 020869A8 0020a0e1
	ldr      r0, [r1]                 ; 020869AC 000091e5
	cmp      r0, #0                   ; 020869B0 000050e3
	moveq    r0, #0                   ; 020869B4 0000a003
	popeq    {r3, pc}                 ; 020869B8 0880bd08
	cmp      r2, #0                   ; 020869BC 000052e3
	blt      .loc_020869D0            ; 020869C0 020000ba
	ldr      r0, [pc, #0x20]          ; 020869C4 20009fe5
	cmp      r2, r0                   ; 020869C8 000052e1
	blt      .loc_020869D8            ; 020869CC 010000ba
.loc_020869D0:
	mov      r0, #0                   ; 020869D0 0000a0e3
	pop      {r3, pc}                 ; 020869D4 0880bde8
.loc_020869D8:
	ldr      r0, [pc, #0x10]          ; 020869D8 10009fe5
	ldm      r0, {r0, r1}             ; 020869DC 030090e8
	bl       Sub_0208A23C             ; 020869E0 150e00eb
	pop      {r3, pc}                 ; 020869E4 0880bde8
	.word    0x022301FC          ; 020869E8
	.word    0x000002ED          ; 020869EC
	.word    0x02230204          ; 020869F0


Sub_020869F4::
; General logic (not yet identified)
; arm at 0x020869F4, 0x48 bytes
; calls: AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020869F4 10402de9
	ldr      r1, [pc, #0x34]          ; 020869F8 34109fe5
	mov      r4, r0                   ; 020869FC 0040a0e1
	ldr      r0, [r1]                 ; 02086A00 000091e5
	cmp      r0, #0                   ; 02086A04 000050e3
	moveq    r0, #0                   ; 02086A08 0000a003
	popeq    {r4, pc}                 ; 02086A0C 1080bd08
	cmp      r4, #0                   ; 02086A10 000054e3
	beq      .loc_02086A1C            ; 02086A14 0000000a
	bl       AllocCountDec            ; 02086A18 c4cdffeb
.loc_02086A1C:
	ldr      r0, [pc, #0x14]          ; 02086A1C 14009fe5
	mov      r1, r4                   ; 02086A20 0410a0e1
	ldr      r0, [r0]                 ; 02086A24 000090e5
	bl       HeapFree                 ; 02086A28 3387feeb
	mov      r0, #1                   ; 02086A2C 0100a0e3
	pop      {r4, pc}                 ; 02086A30 1080bde8
	.word    0x022301FC          ; 02086A34
	.word    0x02173614          ; 02086A38


Sub_02086A3C::
; Uses multiply instructions
; arm at 0x02086A3C, 0x23C bytes
; calls: Strlen_0208687C, Sub_02079380, Sub_020289E0, RectClip, Gx3d_02086EF8, Sub_020871CC, Sub_020868B4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02086A3C 38402de9
	sub      sp, sp, #8               ; 02086A40 08d04de2
	ldr      r1, [pc, #0x220]         ; 02086A44 20129fe5
	mov      r5, r0                   ; 02086A48 0050a0e1
	ldr      r0, [r1]                 ; 02086A4C 000091e5
	cmp      r0, #0                   ; 02086A50 000050e3
	addeq    sp, sp, #8               ; 02086A54 08d08d02
	mvneq    r0, #0                   ; 02086A58 0000e003
	popeq    {r3, r4, r5, pc}         ; 02086A5C 3880bd08
	cmp      r5, #0                   ; 02086A60 000055e3
	addeq    sp, sp, #8               ; 02086A64 08d08d02
	mvneq    r0, #0                   ; 02086A68 0000e003
	popeq    {r3, r4, r5, pc}         ; 02086A6C 3880bd08
	bl       Strlen_0208687C          ; 02086A70 81ffffeb
	movs     r4, r0                   ; 02086A74 0040b0e1
	addeq    sp, sp, #8               ; 02086A78 08d08d02
	mvneq    r0, #0                   ; 02086A7C 0000e003
	popeq    {r3, r4, r5, pc}         ; 02086A80 3880bd08
	ldr      r1, [r4]                 ; 02086A84 001094e5
	ldrb     r0, [r5, #0x18]          ; 02086A88 1800d5e5
	orr      r3, r1, #1               ; 02086A8C 013081e3
	ldr      r2, [r5, #0x10]          ; 02086A90 102095e5
	and      r0, r0, #0x3f            ; 02086A94 3f0000e2
	str      r3, [r4]                 ; 02086A98 003084e5
	lsl      r2, r2, #0xc             ; 02086A9C 0226a0e1
	lsl      r0, r0, #0xc             ; 02086AA0 0006a0e1
	ldr      r1, [r5, #0x14]          ; 02086AA4 141095e5
	str      r2, [r4, #4]             ; 02086AA8 042084e5
	lsl      r2, r1, #0xc             ; 02086AAC 0126a0e1
	str      r2, [r4, #8]             ; 02086AB0 082084e5
	rsb      r0, r0, #0               ; 02086AB4 000060e2
	str      r0, [r4, #0xc]           ; 02086AB8 0c0084e5
	ldrh     r3, [r5, #0xc]           ; 02086ABC bc30d5e1
	ldrb     r1, [r5, #0x1c]          ; 02086AC0 1c10d5e5
	ldrh     r2, [r5, #0xe]           ; 02086AC4 be20d5e1
	strh     r3, [r4, #0x10]          ; 02086AC8 b031c4e1
	ldrsh    r0, [r5, #4]             ; 02086ACC f400d5e1
	strh     r2, [r4, #0x12]          ; 02086AD0 b221c4e1
	ldrsh    r2, [r5, #6]             ; 02086AD4 f620d5e1
	strh     r0, [r4, #0x14]          ; 02086AD8 b401c4e1
	ldrsh    r0, [r5, #8]             ; 02086ADC f800d5e1
	strh     r2, [r4, #0x16]          ; 02086AE0 b621c4e1
	ldrsh    r2, [r5, #0xa]           ; 02086AE4 fa20d5e1
	strh     r0, [r4, #0x18]          ; 02086AE8 b801c4e1
	ldrh     r0, [r5, #0x1a]          ; 02086AEC ba01d5e1
	strh     r2, [r4, #0x1a]          ; 02086AF0 ba21c4e1
	cmp      r1, #0x1f                ; 02086AF4 1f0051e3
	strh     r0, [r4, #0x1c]          ; 02086AF8 bc01c4e1
	strb     r1, [r4, #0x1e]          ; 02086AFC 1e10c4e5
	movhs    r0, #0x1f                ; 02086B00 1f00a023
	strbhs   r0, [r4, #0x1e]          ; 02086B04 1e00c425
	bhs      .loc_02086B18            ; 02086B08 0200002a
	cmp      r1, #0                   ; 02086B0C 000051e3
	moveq    r0, #0                   ; 02086B10 0000a003
	strbeq   r0, [r4, #0x1e]          ; 02086B14 1e00c405
.loc_02086B18:
	ldr      r1, [r5]                 ; 02086B18 001095e5
	add      r0, r4, #0x28            ; 02086B1C 280084e2
	str      r1, [r4, #0x24]          ; 02086B20 241084e5
	bl       Sub_02079380             ; 02086B24 15caffeb
	mov      r5, #0                   ; 02086B28 0050a0e3
	mov      r1, r5                   ; 02086B2C 0510a0e1
	add      r0, r4, #0x28            ; 02086B30 280084e2
	bl       Sub_020289E0             ; 02086B34 a987feeb
	str      r0, [r4, #0x90]          ; 02086B38 900084e5
	add      r0, r4, #0x28            ; 02086B3C 280084e2
	mov      r1, #1                   ; 02086B40 0110a0e3
	bl       Sub_020289E0             ; 02086B44 a587feeb
	str      r0, [r4, #0x94]          ; 02086B48 940084e5
	add      r0, r4, #0x28            ; 02086B4C 280084e2
	mov      r1, #2                   ; 02086B50 0210a0e3
	bl       Sub_020289E0             ; 02086B54 a187feeb
	add      r3, sp, #0               ; 02086B58 00308de2
	str      r0, [r4, #0x98]          ; 02086B5C 980084e5
	ldr      r1, [r4, #0x90]          ; 02086B60 901094e5
	ldrsh    r0, [r4, #0x18]          ; 02086B64 f801d4e1
	ldrsh    r2, [r1, #0x1c]          ; 02086B68 fc21d1e1
	strh     r5, [r3, #4]             ; 02086B6C b450c3e1
	ldrh     r1, [r1, #0x1e]          ; 02086B70 be11d1e1
	cmp      r0, #0                   ; 02086B74 000050e3
	strh     r5, [r3, #6]             ; 02086B78 b650c3e1
	strhle   r2, [r4, #0x18]          ; 02086B7C b821c4d1
	ldrsh    r0, [r4, #0x1a]          ; 02086B80 fa01d4e1
	strh     r2, [sp, #4]             ; 02086B84 b420cde1
	strh     r5, [r3]                 ; 02086B88 b050c3e1
	cmp      r0, #0                   ; 02086B8C 000050e3
	ldrle    r0, [r4, #0x90]          ; 02086B90 900094d5
	strh     r5, [r3, #2]             ; 02086B94 b250c3e1
	ldrhle   r0, [r0, #0x1e]          ; 02086B98 be01d0d1
	strh     r1, [sp, #6]             ; 02086B9C b610cde1
	ldrh     r1, [sp, #2]             ; 02086BA0 b210dde1
	strhle   r0, [r4, #0x1a]          ; 02086BA4 ba01c4d1
	ldrh     r0, [sp]                 ; 02086BA8 b000dde1
	sub      r2, sp, #8               ; 02086BAC 08204de2
	strh     r0, [r2]                 ; 02086BB0 b000c2e1
	strh     r1, [r2, #2]             ; 02086BB4 b210c2e1
	ldrh     r0, [sp, #4]             ; 02086BB8 b400dde1
	ldrh     r1, [sp, #6]             ; 02086BBC b610dde1
	strh     r0, [r2, #4]             ; 02086BC0 b400c2e1
	strh     r1, [r2, #6]             ; 02086BC4 b610c2e1
	add      r0, r4, #0x14            ; 02086BC8 140084e2
	ldm      r2, {r1, r2}             ; 02086BCC 060092e8
	bl       RectClip                 ; 02086BD0 dacbffeb
	ldrh     r0, [r4, #0x10]          ; 02086BD4 b001d4e1
	mov      r5, #0                   ; 02086BD8 0050a0e3
	cmp      r0, #0                   ; 02086BDC 000050e3
	ldrsheq  r0, [r4, #0x18]          ; 02086BE0 f801d401
	strheq   r0, [r4, #0x10]          ; 02086BE4 b001c401
	ldrh     r0, [r4, #0x12]          ; 02086BE8 b201d4e1
	cmp      r0, #0                   ; 02086BEC 000050e3
	ldrsheq  r0, [r4, #0x1a]          ; 02086BF0 fa01d401
	strheq   r0, [r4, #0x12]          ; 02086BF4 b201c401
	str      r5, [r4, #0x9c]          ; 02086BF8 9c5084e5
	str      r5, [r4, #0xa0]          ; 02086BFC a05084e5
	str      r5, [r4, #0xa4]          ; 02086C00 a45084e5
	str      r5, [r4, #0xa8]          ; 02086C04 a85084e5
	str      r5, [r4, #0xac]          ; 02086C08 ac5084e5
	mov      r0, r4                   ; 02086C0C 0400a0e1
	str      r5, [r4, #0xb0]          ; 02086C10 b05084e5
	bl       Gx3d_02086EF8            ; 02086C14 b70000eb
	cmp      r0, #0                   ; 02086C18 000050e3
	bne      .loc_02086C3C            ; 02086C1C 0600001a
	mov      r0, r4                   ; 02086C20 0400a0e1
	bl       Sub_020871CC             ; 02086C24 680100eb
	mov      r0, r4                   ; 02086C28 0400a0e1
	bl       Sub_020868B4             ; 02086C2C 20ffffeb
	add      sp, sp, #8               ; 02086C30 08d08de2
	sub      r0, r5, #1               ; 02086C34 010045e2
	pop      {r3, r4, r5, pc}         ; 02086C38 3880bde8
.loc_02086C3C:
	ldr      r1, [pc, #0x2c]          ; 02086C3C 2c109fe5
	ldr      r0, [pc, #0x2c]          ; 02086C40 2c009fe5
	sub      r2, r4, r1               ; 02086C44 012044e0
	umull    r1, r0, r2, r0           ; 02086C48 921080e0
	ldr      r3, [r4]                 ; 02086C4C 003094e5
	sub      r1, r2, r0               ; 02086C50 001042e0
	orr      r2, r3, #2               ; 02086C54 022083e3
	add      r0, r0, r1, lsr #1       ; 02086C58 a10080e0
	str      r2, [r4]                 ; 02086C5C 002084e5
	lsr      r0, r0, #7               ; 02086C60 a003a0e1
	add      sp, sp, #8               ; 02086C64 08d08de2
	pop      {r3, r4, r5, pc}         ; 02086C68 3880bde8
	.word    0x022301FC          ; 02086C6C
	.word    0x0223020C          ; 02086C70
	.word    0x6C16C16D          ; 02086C74


Sub_02086C78::
; General logic (not yet identified)
; arm at 0x02086C78, 0x38 bytes
; calls: Sub_02086848, Sub_020871CC, Sub_020868B4
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02086C78 10402de9
	bl       Sub_02086848             ; 02086C7C f1feffeb
	movs     r4, r0                   ; 02086C80 0040b0e1
	moveq    r0, #0                   ; 02086C84 0000a003
	popeq    {r4, pc}                 ; 02086C88 1080bd08
	ldr      r1, [r4]                 ; 02086C8C 001094e5
	tst      r1, #1                   ; 02086C90 010011e3
	moveq    r0, #0                   ; 02086C94 0000a003
	popeq    {r4, pc}                 ; 02086C98 1080bd08
	bl       Sub_020871CC             ; 02086C9C 4a0100eb
	mov      r0, r4                   ; 02086CA0 0400a0e1
	bl       Sub_020868B4             ; 02086CA4 02ffffeb
	mov      r0, #1                   ; 02086CA8 0100a0e3
	pop      {r4, pc}                 ; 02086CAC 1080bde8


Sub_02086CB0::
; General logic (not yet identified)
; arm at 0x02086CB0, 0x40 bytes
; calls: Sub_02086848
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02086CB0 38402de9
	mov      r5, r1                   ; 02086CB4 0150a0e1
	mov      r4, r2                   ; 02086CB8 0240a0e1
	bl       Sub_02086848             ; 02086CBC e1feffeb
	cmp      r0, #0                   ; 02086CC0 000050e3
	moveq    r0, #0                   ; 02086CC4 0000a003
	popeq    {r3, r4, r5, pc}         ; 02086CC8 3880bd08
	ldr      r1, [r0]                 ; 02086CCC 001090e5
	tst      r1, #1                   ; 02086CD0 010011e3
	moveq    r0, #0                   ; 02086CD4 0000a003
	lslne    r1, r5, #0xc             ; 02086CD8 0516a011
	strne    r1, [r0, #4]             ; 02086CDC 04108015
	lslne    r1, r4, #0xc             ; 02086CE0 0416a011
	strne    r1, [r0, #8]             ; 02086CE4 08108015
	movne    r0, #1                   ; 02086CE8 0100a013
	pop      {r3, r4, r5, pc}         ; 02086CEC 3880bde8


Sub_02086CF0::
; General logic (not yet identified)
; arm at 0x02086CF0, 0x30 bytes
; calls: Sub_02086848
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02086CF0 10402de9
	mov      r4, r1                   ; 02086CF4 0140a0e1
	bl       Sub_02086848             ; 02086CF8 d2feffeb
	cmp      r0, #0                   ; 02086CFC 000050e3
	moveq    r0, #0                   ; 02086D00 0000a003
	popeq    {r4, pc}                 ; 02086D04 1080bd08
	ldr      r1, [r0]                 ; 02086D08 001090e5
	tst      r1, #1                   ; 02086D0C 010011e3
	moveq    r0, #0                   ; 02086D10 0000a003
	strhne   r4, [r0, #0x1c]          ; 02086D14 bc41c011
	movne    r0, #1                   ; 02086D18 0100a013
	pop      {r4, pc}                 ; 02086D1C 1080bde8


Sub_02086D20::
; General logic (not yet identified)
; arm at 0x02086D20, 0x28 bytes
; calls: Sub_02086848
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02086D20 08402de9
	bl       Sub_02086848             ; 02086D24 c7feffeb
	cmp      r0, #0                   ; 02086D28 000050e3
	moveq    r0, #0                   ; 02086D2C 0000a003
	popeq    {r3, pc}                 ; 02086D30 0880bd08
	ldr      r1, [r0]                 ; 02086D34 001090e5
	tst      r1, #1                   ; 02086D38 010011e3
	ldrne    r0, [r0, #0x94]          ; 02086D3C 94009015
	moveq    r0, #0                   ; 02086D40 0000a003
	pop      {r3, pc}                 ; 02086D44 0880bde8


Sub_02086D48::
; General logic (not yet identified)
; arm at 0x02086D48, 0x2C bytes
; calls: Sub_02086848
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02086D48 08402de9
	bl       Sub_02086848             ; 02086D4C bdfeffeb
	cmp      r0, #0                   ; 02086D50 000050e3
	moveq    r0, #0                   ; 02086D54 0000a003
	popeq    {r3, pc}                 ; 02086D58 0880bd08
	ldr      r1, [r0]                 ; 02086D5C 001090e5
	tst      r1, #1                   ; 02086D60 010011e3
	ldrne    r0, [r0, #0x90]          ; 02086D64 90009015
	ldrhne   r0, [r0, #0x1c]          ; 02086D68 bc01d011
	moveq    r0, #0                   ; 02086D6C 0000a003
	pop      {r3, pc}                 ; 02086D70 0880bde8


Sub_02086D74::
; General logic (not yet identified)
; arm at 0x02086D74, 0x2C bytes
; calls: Sub_02086848
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02086D74 08402de9
	bl       Sub_02086848             ; 02086D78 b2feffeb
	cmp      r0, #0                   ; 02086D7C 000050e3
	moveq    r0, #0                   ; 02086D80 0000a003
	popeq    {r3, pc}                 ; 02086D84 0880bd08
	ldr      r1, [r0]                 ; 02086D88 001090e5
	tst      r1, #1                   ; 02086D8C 010011e3
	ldrne    r0, [r0, #0x90]          ; 02086D90 90009015
	ldrhne   r0, [r0, #0x1e]          ; 02086D94 be01d011
	moveq    r0, #0                   ; 02086D98 0000a003
	pop      {r3, pc}                 ; 02086D9C 0880bde8


Sub_02086DA0::
; General logic (not yet identified)
; arm at 0x02086DA0, 0x70 bytes
; calls: Sub_02086848, Sub_0207B4D4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02086DA0 38402de9
	mov      r5, r1                   ; 02086DA4 0150a0e1
	mov      r4, r2                   ; 02086DA8 0240a0e1
	bl       Sub_02086848             ; 02086DAC a5feffeb
	cmp      r0, #0                   ; 02086DB0 000050e3
	moveq    r0, #0                   ; 02086DB4 0000a003
	popeq    {r3, r4, r5, pc}         ; 02086DB8 3880bd08
	ldr      r1, [r0]                 ; 02086DBC 001090e5
	tst      r1, #1                   ; 02086DC0 010011e3
	moveq    r0, #0                   ; 02086DC4 0000a003
	popeq    {r3, r4, r5, pc}         ; 02086DC8 3880bd08
	ldr      r2, [r0, #0xa4]          ; 02086DCC a42090e5
	cmp      r5, r2                   ; 02086DD0 020055e1
	movhi    r0, #0                   ; 02086DD4 0000a083
	pophi    {r3, r4, r5, pc}         ; 02086DD8 3880bd88
	add      r1, r5, r4               ; 02086DDC 041085e0
	cmp      r1, r2                   ; 02086DE0 020051e1
	movhi    r0, #0                   ; 02086DE4 0000a083
	pophi    {r3, r4, r5, pc}         ; 02086DE8 3880bd88
	ldr      r1, [r0, #0xa0]          ; 02086DEC a01090e5
	ldr      r0, [r0, #0x94]          ; 02086DF0 940090e5
	mov      r3, r4                   ; 02086DF4 0430a0e1
	add      r1, r1, r5               ; 02086DF8 051081e0
	add      r2, r0, r5               ; 02086DFC 052080e0
	mov      r0, #0                   ; 02086E00 0000a0e3
	bl       Sub_0207B4D4             ; 02086E04 b2d1ffeb
	mov      r0, #1                   ; 02086E08 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02086E0C 3880bde8


Thunk_02086E10::
; Thunk/veneer: forwards control to another routine
; arm at 0x02086E10, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 02086E10 1eff2fe1

