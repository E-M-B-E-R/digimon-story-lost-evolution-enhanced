; format/format_0226050C.s  0x0226050C-0x02260980  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


Ov0TouchUpdate::
; References strings: "Level %d"
; Uses multiply instructions
; Contains a loop
; arm at 0x0226050C, 0x400 bytes, class: format
; calls: Sub_022538E8, Sub_022559D4, Sub_02256FAC, Sub_022562E8, Sub_022588F0, Sub_02259898, Sub_02258F74, Ov0Sub_022598DC ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0226050C f84f2de9
	sub      sp, sp, #0x28            ; 02260510 28d04de2
	mov      sl, r0                   ; 02260514 00a0a0e1
	mov      r6, #0                   ; 02260518 0060a0e3
	bl       TouchGetX                ; 0226051C a36bf8eb
	mov      r5, r0                   ; 02260520 0050a0e1
	bl       TouchGetY                ; 02260524 a56bf8eb
	mov      r4, r0                   ; 02260528 0040a0e1
	bl       TouchGetFlag             ; 0226052C 8b6bf8eb
	cmp      r0, #0                   ; 02260530 000050e3
	beq      .loc_02260544            ; 02260534 0200000a
	bl       Sub_022538E8             ; 02260538 eaccffeb
	cmp      r0, #0                   ; 0226053C 000050e3
	beq      .loc_02260580            ; 02260540 0e00000a
.loc_02260544:
	ldr      r0, [sl, #0x44]          ; 02260544 44009ae5
	cmp      r0, #0                   ; 02260548 000050e3
	addeq    sp, sp, #0x28            ; 0226054C 28d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02260550 f88fbd08
	bl       Sub_022559D4             ; 02260554 1ed5ffeb
	ldr      r1, [pc, #0x3a0]         ; 02260558 a0139fe5
	ldr      r0, [sl, #0x90]          ; 0226055C 90009ae5
	mov      r2, r1                   ; 02260560 0120a0e1
	bl       ObjSetPosition           ; 02260564 3e92f8eb
	mov      r0, #0xc8                ; 02260568 c800a0e3
	add      sp, sp, #0x28            ; 0226056C 28d08de2
	str      r0, [sl, #0x40]          ; 02260570 40008ae5
	str      r6, [sl, #0x44]          ; 02260574 44608ae5
	str      r6, [sl, #0x58]          ; 02260578 58608ae5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0226057C f88fbde8
.loc_02260580:
	ldr      r1, [sl, #0x40]          ; 02260580 40109ae5
	cmp      r1, #0xc8                ; 02260584 c80051e3
	beq      .loc_0226059C            ; 02260588 0300000a
	cmp      r1, #0x190               ; 0226058C 190e51e3
	beq      .loc_022605E4            ; 02260590 1300000a
	add      sp, sp, #0x28            ; 02260594 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02260598 f88fbde8
.loc_0226059C:
	ldr      r0, [sl, #0x1c]          ; 0226059C 1c009ae5
	tst      r0, #8                   ; 022605A0 080010e3
	addne    sp, sp, #0x28            ; 022605A4 28d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022605A8 f88fbd18
	ldr      r0, [sl, #0x90]          ; 022605AC 90009ae5
	mov      r1, r5                   ; 022605B0 0510a0e1
	mov      r2, r4                   ; 022605B4 0420a0e1
	bl       ObjSetPosition           ; 022605B8 2992f8eb
	mov      r1, #1                   ; 022605BC 0110a0e3
	mov      r0, #0x190               ; 022605C0 190ea0e3
	add      sp, sp, #0x28            ; 022605C4 28d08de2
	str      r1, [sl, #0x44]          ; 022605C8 44108ae5
	str      r5, [sl, #0x50]          ; 022605CC 50508ae5
	str      r4, [sl, #0x54]          ; 022605D0 54408ae5
	str      r5, [sl, #0x48]          ; 022605D4 48508ae5
	str      r4, [sl, #0x4c]          ; 022605D8 4c408ae5
	str      r0, [sl, #0x40]          ; 022605DC 40008ae5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022605E0 f88fbde8
.loc_022605E4:
	ldr      r1, [sl, #0x48]          ; 022605E4 48109ae5
	ldr      r0, [sl, #0x4c]          ; 022605E8 4c009ae5
	add      r2, r5, r1               ; 022605EC 012085e0
	add      r1, r4, r0               ; 022605F0 001084e0
	add      r0, r2, r2, lsr #31      ; 022605F4 a20f82e0
	add      r1, r1, r1, lsr #31      ; 022605F8 a11f81e0
	asr      r0, r0, #1               ; 022605FC c000a0e1
	asr      r1, r1, #1               ; 02260600 c110a0e1
	mov      r8, r6                   ; 02260604 0680a0e1
	add      r2, sp, #0x24            ; 02260608 24208de2
	add      r3, sp, #0x20            ; 0226060C 20308de2
	str      r0, [sl, #0x48]          ; 02260610 48008ae5
	str      r1, [sl, #0x4c]          ; 02260614 4c108ae5
	mov      sb, r8                   ; 02260618 0890a0e1
	bl       Sub_02256FAC             ; 0226061C 62daffeb
	ldr      r0, [sl, #0x90]          ; 02260620 90009ae5
	ldr      r1, [sl, #0x48]          ; 02260624 48109ae5
	ldr      r2, [sl, #0x4c]          ; 02260628 4c209ae5
	bl       ObjSetPosition           ; 0226062C 0c92f8eb
	ldr      r0, [sl, #0x58]          ; 02260630 58009ae5
	add      r2, r0, #1               ; 02260634 012080e2
	lsr      r1, r2, #0x1f            ; 02260638 a21fa0e1
	rsb      r0, r1, r2, lsl #31      ; 0226063C 820f61e0
	adds     r0, r1, r0, ror #31      ; 02260640 e00f91e0
	addne    sp, sp, #0x28            ; 02260644 28d08d12
	str      r2, [sl, #0x58]          ; 02260648 58208ae5
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0226064C f88fbd18
	ldr      r1, [sl, #0x4c]          ; 02260650 4c109ae5
	ldr      r0, [sl, #0x54]          ; 02260654 54009ae5
	ldr      r2, [sl, #0x48]          ; 02260658 48209ae5
	sub      r1, r1, r0               ; 0226065C 001041e0
	mul      r0, r1, r1               ; 02260660 910100e0
	ldr      r1, [sl, #0x50]          ; 02260664 50109ae5
	sub      r1, r2, r1               ; 02260668 011042e0
	mla      r0, r1, r1, r0           ; 0226066C 910120e0
	cmp      r0, #4                   ; 02260670 040050e3
	movge    r0, #1                   ; 02260674 0100a0a3
	strge    r0, [sp, #0xc]           ; 02260678 0c008da5
	strlt    r8, [sp, #0xc]           ; 0226067C 0c808db5
	ldr      r0, [sp, #0xc]           ; 02260680 0c009de5
	ldr      r1, [sp, #0x20]          ; 02260684 20109de5
	cmp      r0, #0                   ; 02260688 000050e3
	ldr      r0, [sl, #0x30]          ; 0226068C 30009ae5
	mov      r2, #7                   ; 02260690 0720a0e3
	ldr      r0, [r0, #0x10]          ; 02260694 100090e5
	mov      r3, r2                   ; 02260698 0230a0e1
	ldrsheq  r5, [r0, #2]             ; 0226069C f250d001
	ldrsheq  r6, [r0, #6]             ; 022606A0 f660d001
	sub      r1, r1, #3               ; 022606A4 031041e2
	ldrshne  r5, [r0, #0xc]           ; 022606A8 fc50d011
	ldrshne  r6, [r0, #0x10]          ; 022606AC f061d011
	ldr      r0, [sp, #0x24]          ; 022606B0 24009de5
	sub      r0, r0, #3               ; 022606B4 030040e2
	bl       Sub_022562E8             ; 022606B8 0ad7ffeb
	bl       Sub_022588F0             ; 022606BC 8be0ffeb
	mov      r7, #0                   ; 022606C0 0070a0e3
	add      r4, sp, #0x18            ; 022606C4 18408de2
	mov      fp, #6                   ; 022606C8 06b0a0e3
.loc_022606CC:
	str      r4, [sp]                 ; 022606CC 00408de5
	ldr      r0, [sp, #0x24]          ; 022606D0 24009de5
	ldr      r1, [sp, #0x20]          ; 022606D4 20109de5
	mov      r2, r7                   ; 022606D8 0720a0e1
	add      r3, sp, #0x1c            ; 022606DC 1c308de2
	bl       Sub_02259898             ; 022606E0 6ce4ffeb
	ldr      r1, [sp, #0x1c]          ; 022606E4 1c109de5
	cmp      r1, #2                   ; 022606E8 020051e3
	blt      .loc_02260744            ; 022606EC 140000ba
	cmp      r1, #0x1b                ; 022606F0 1b0051e3
	bge      .loc_02260744            ; 022606F4 120000aa
	ldr      r2, [sp, #0x18]          ; 022606F8 18209de5
	cmp      r2, #2                   ; 022606FC 020052e3
	blt      .loc_02260744            ; 02260700 0f0000ba
	cmp      r2, #0x14                ; 02260704 140052e3
	bge      .loc_02260744            ; 02260708 0d0000aa
	mov      r0, #0x1b                ; 0226070C 1b00a0e3
	mla      r3, r2, r0, r1           ; 02260710 921023e0
	ldr      ip, [sl, #0x38]          ; 02260714 38c09ae5
	ldr      r0, [ip, #0x20]          ; 02260718 20009ce5
	mla      r0, r3, fp, r0           ; 0226071C 930b20e0
	ldrh     r0, [r0, #4]             ; 02260720 b400d0e1
	lsl      r0, r0, #0x1f            ; 02260724 800fa0e1
	lsrs     r0, r0, #0x1f            ; 02260728 a00fb0e1
	beq      .loc_02260744            ; 0226072C 0400000a
	mov      r0, r6                   ; 02260730 0600a0e1
	mov      sb, #1                   ; 02260734 0190a0e3
	bl       Sub_02258F74             ; 02260738 0de2ffeb
	cmp      r0, #0                   ; 0226073C 000050e3
	addne    r8, r8, #1               ; 02260740 01808812
.loc_02260744:
	add      r7, r7, #1               ; 02260744 017087e2
	cmp      r7, #7                   ; 02260748 070057e3
	blt      .loc_022606CC            ; 0226074C deffffba
	mov      r7, #0                   ; 02260750 0070a0e3
	add      r6, sp, #0x18            ; 02260754 18608de2
	mov      fp, #0x1b                ; 02260758 1bb0a0e3
	mov      r4, #6                   ; 0226075C 0640a0e3
.loc_02260760:
	str      r6, [sp]                 ; 02260760 00608de5
	ldr      r0, [sp, #0x24]          ; 02260764 24009de5
	ldr      r1, [sp, #0x20]          ; 02260768 20109de5
	mov      r2, r7                   ; 0226076C 0720a0e1
	add      r3, sp, #0x1c            ; 02260770 1c308de2
	bl       Ov0Sub_022598DC          ; 02260774 58e4ffeb
	ldr      r1, [sp, #0x1c]          ; 02260778 1c109de5
	cmp      r1, #2                   ; 0226077C 020051e3
	blt      .loc_022607D4            ; 02260780 130000ba
	cmp      r1, #0x1b                ; 02260784 1b0051e3
	bge      .loc_022607D4            ; 02260788 110000aa
	ldr      r2, [sp, #0x18]          ; 0226078C 18209de5
	cmp      r2, #2                   ; 02260790 020052e3
	blt      .loc_022607D4            ; 02260794 0e0000ba
	cmp      r2, #0x14                ; 02260798 140052e3
	bge      .loc_022607D4            ; 0226079C 0c0000aa
	mla      r3, r2, fp, r1           ; 022607A0 921b23e0
	ldr      r0, [sl, #0x38]          ; 022607A4 38009ae5
	ldr      r0, [r0, #0x20]          ; 022607A8 200090e5
	mla      r0, r3, r4, r0           ; 022607AC 930420e0
	ldrh     r0, [r0, #4]             ; 022607B0 b400d0e1
	lsl      r0, r0, #0x1f            ; 022607B4 800fa0e1
	lsrs     r0, r0, #0x1f            ; 022607B8 a00fb0e1
	beq      .loc_022607D4            ; 022607BC 0400000a
	mov      r0, r5                   ; 022607C0 0500a0e1
	mov      sb, #1                   ; 022607C4 0190a0e3
	bl       Sub_02258F74             ; 022607C8 e9e1ffeb
	cmp      r0, #0                   ; 022607CC 000050e3
	addne    r8, r8, #1               ; 022607D0 01808812
.loc_022607D4:
	add      r7, r7, #1               ; 022607D4 017087e2
	cmp      r7, #0xc                 ; 022607D8 0c0057e3
	blt      .loc_02260760            ; 022607DC dfffffba
	cmp      r8, #0                   ; 022607E0 000058e3
	mov      r5, #0                   ; 022607E4 0050a0e3
	ble      .loc_02260870            ; 022607E8 200000da
	bl       Thunk_02256558           ; 022607EC 59d7ffeb
	mov      r6, r0                   ; 022607F0 0060a0e1
	ldr      r0, [sp, #0x24]          ; 022607F4 24009de5
	ldr      r1, [sp, #0x20]          ; 022607F8 20109de5
	add      r2, sp, #0x14            ; 022607FC 14208de2
	add      r3, sp, #0x10            ; 02260800 10308de2
	bl       Sub_02256F70             ; 02260804 d9d9ffeb
	mov      r4, #3                   ; 02260808 0340a0e3
	mov      r0, r4                   ; 0226080C 0400a0e1
	bl       RandRange                ; 02260810 7762f8eb
	add      r0, r0, #1               ; 02260814 010080e2
	str      r0, [sp]                 ; 02260818 00008de5
	sub      r0, r4, #4               ; 0226081C 040044e2
	str      r0, [sp, #4]             ; 02260820 04008de5
	mov      r0, #0x10                ; 02260824 1000a0e3
	str      r0, [sp, #8]             ; 02260828 08008de5
	ldr      r1, [sp, #0x14]          ; 0226082C 14109de5
	ldr      r2, [sp, #0x10]          ; 02260830 10209de5
	ldr      r0, [r6, #0x30]          ; 02260834 300096e5
	add      r1, r1, #5               ; 02260838 051081e2
	add      r2, r2, #4               ; 0226083C 042082e2
	mov      r3, #8                   ; 02260840 0830a0e3
	bl       Sub_02254FF0             ; 02260844 e9d1ffeb
	ldr      r1, [sl, #0x30]          ; 02260848 30109ae5
	add      r0, r4, #0x378           ; 0226084C de0f84e2
	ldrsh    r1, [r1]                 ; 02260850 f010d1e1
	cmp      r1, r0                   ; 02260854 000051e1
	bne      .loc_02260868            ; 02260858 0200001a
	mov      r0, #0x400000            ; 0226085C 0105a0e3
.loc_02260860:
	bl       Sub_022559BC             ; 02260860 55d4ffeb
	b        .loc_02260888            ; 02260864 070000ea
.loc_02260868:
	mov      r0, #0x1000              ; 02260868 010aa0e3
	b        .loc_02260860            ; 0226086C fbffffea
.loc_02260870:
	cmp      sb, #0                   ; 02260870 000059e3
	bne      .loc_02260888            ; 02260874 0300001a
	mov      r0, #9                   ; 02260878 0900a0e3
	mov      r1, #0x78                ; 0226087C 7810a0e3
	mov      r2, r5                   ; 02260880 0520a0e1
	bl       Sub_0225C4A4             ; 02260884 06efffeb
.loc_02260888:
	ldr      r1, [sl, #0x30]          ; 02260888 30109ae5
	ldr      r0, [pc, #0x70]          ; 0226088C 70009fe5
	ldrsh    r1, [r1]                 ; 02260890 f010d1e1
	cmp      r1, r0                   ; 02260894 000051e1
	bne      .loc_022608A4            ; 02260898 0100001a
	mov      r0, #0x200000            ; 0226089C 0206a0e3
	b        .loc_022608A8            ; 022608A0 000000ea
.loc_022608A4:
	mov      r0, #0x800               ; 022608A4 020ba0e3
.loc_022608A8:
	bl       Sub_022559BC             ; 022608A8 43d4ffeb
	mov      r0, #0x40                ; 022608AC 4000a0e3
	bl       Sub_022565A0             ; 022608B0 3ad7ffeb
	mov      r4, r0                   ; 022608B4 0040a0e1
	mov      r0, #0x100               ; 022608B8 010ca0e3
	bl       Sub_022565A0             ; 022608BC 37d7ffeb
	mov      r1, r0                   ; 022608C0 0010a0e1
	mov      r0, r4                   ; 022608C4 0400a0e1
	mov      r2, r5                   ; 022608C8 0520a0e1
	bl       Sub_02259060             ; 022608CC e3e1ffeb
	mov      r0, r4                   ; 022608D0 0400a0e1
	bl       Sub_0225921C             ; 022608D4 50e2ffeb
	ldr      r0, [r4, #8]             ; 022608D8 080094e5
	ldr      r1, [r4, #0x1c]          ; 022608DC 1c1094e5
	bl       Memcpy_0225981C          ; 022608E0 cde3ffeb
	ldr      r3, [sp, #0xc]           ; 022608E4 0c309de5
	; string "Level %d"
	ldr      r2, [pc, #0x18]          ; 022608E8 18209fe5
	mov      r0, r5                   ; 022608EC 0500a0e1
	mov      r1, #0xa                 ; 022608F0 0a10a0e3
	bl       Thunk_0207B40C           ; 022608F4 c46af8eb
	add      sp, sp, #0x28            ; 022608F8 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022608FC f88fbde8
	.word    0x000003E7          ; 02260900
	.word    0x0000037B          ; 02260904
	; ptr to string "Level %d"
	.word    0x02263900          ; 02260908


Sub_0226090C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0226090C, 0x14 bytes
; called from 6 known site(s)
	.arm
	; ptr 0x02263860
	ldr      r2, [pc, #8]             ; 0226090C 08209fe5
	mov      r1, #0x14                ; 02260910 1410a0e3
	mla      r0, r1, r0, r2           ; 02260914 912020e0
	bx       lr                       ; 02260918 1eff2fe1
	.word    0x02263860          ; 0226091C


Sub_02260920::
; Contains a loop
; arm at 0x02260920, 0x60 bytes
; calls: Sub_0226090C
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02260920 70402de9
	mvn      r6, #0                   ; 02260924 0060e0e3
	cmp      r0, r6                   ; 02260928 060050e1
	beq      .loc_02260970            ; 0226092C 0f00000a
	; ptr 0x022637FE
	ldr      r1, [pc, #0x40]          ; 02260930 40109fe5
	lsl      r2, r0, #2               ; 02260934 0021a0e1
	ldrsh    r0, [r1, r2]             ; 02260938 f20091e1
	; ptr 0x022637FC
	ldr      r1, [pc, #0x38]          ; 0226093C 38109fe5
	subs     r5, r0, #1               ; 02260940 015050e2
	ldrsh    r4, [r1, r2]             ; 02260944 f24091e1
	bmi      .loc_02260970            ; 02260948 0800004a
.loc_0226094C:
	add      r0, r4, r5               ; 0226094C 050084e0
	bl       Sub_0226090C             ; 02260950 edffffeb
	ldrsh    r0, [r0]                 ; 02260954 f000d0e1
	bl       InventoryGetCountB       ; 02260958 9732f9eb
	cmp      r0, #0                   ; 0226095C 000050e3
	addgt    r6, r4, r5               ; 02260960 056084c0
	bgt      .loc_02260970            ; 02260964 010000ca
	subs     r5, r5, #1               ; 02260968 015055e2
	bpl      .loc_0226094C            ; 0226096C f6ffff5a
.loc_02260970:
	mov      r0, r6                   ; 02260970 0600a0e1
	pop      {r4, r5, r6, pc}         ; 02260974 7080bde8
	.word    0x022637FE          ; 02260978
	.word    0x022637FC          ; 0226097C

