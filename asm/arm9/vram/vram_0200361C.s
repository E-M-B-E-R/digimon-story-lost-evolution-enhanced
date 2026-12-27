; vram/vram_0200361C.s  0x0200361C-0x02003A24  (vram)
; VRAM/WRAM bank mapping. Categories are heuristic.

	.text


Vram_0200361C::
; General logic (not yet identified)
; arm at 0x0200361C, 0x3C bytes, class: vram
; calls: Sub_02007C50, Vram_02003E0C
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0200361C 10402de9
	; ptr 0x021460E4
	ldr      r0, [pc, #0x28]          ; 02003620 28009fe5
	ldr      r0, [r0]                 ; 02003624 000090e5
	cmn      r0, #1                   ; 02003628 010070e3
	beq      .loc_02003634            ; 0200362C 0000000a
	bl       Sub_02007C50             ; 02003630 861100eb
.loc_02003634:
	; ptr 0x0215C120
	ldr      r4, [pc, #0x18]          ; 02003634 18409fe5
	ldr      r0, [r4]                 ; 02003638 000094e5
	bl       Vram_02003E0C            ; 0200363C f20100eb
	mov      r0, #0                   ; 02003640 0000a0e3
	str      r0, [r4]                 ; 02003644 000084e5
	str      r0, [r4, #0x10]          ; 02003648 100084e5
	pop      {r4, pc}                 ; 0200364C 1080bde8
	.word    0x021460E4          ; 02003650
	.word    0x0215C120          ; 02003654


Vram_02003658::
; Accesses hardware: VRAMCNT/WRAMCNT
; Leaf function (calls nothing)
; arm at 0x02003658, 0x98 bytes, class: vram
; called from 13 known site(s)
	.arm
	tst      r0, #1                   ; 02003658 010010e3
	; HW: VRAMCNT/WRAMCNT
	ldrne    r1, [pc, #0x68]          ; 0200365C 68109f15
	mov      r2, #0x80                ; 02003660 8020a0e3
	; HW: VRAMCNT/WRAMCNT
	strbne   r2, [r1]                 ; 02003664 0020c115
	tst      r0, #2                   ; 02003668 020010e3
	; HW: VRAMCNT/WRAMCNT
	ldrne    r1, [pc, #0x5c]          ; 0200366C 5c109f15
	; HW: VRAMCNT/WRAMCNT
	strbne   r2, [r1]                 ; 02003670 0020c115
	tst      r0, #4                   ; 02003674 040010e3
	; HW: VRAMCNT/WRAMCNT
	ldrne    r1, [pc, #0x54]          ; 02003678 54109f15
	; HW: VRAMCNT/WRAMCNT
	strbne   r2, [r1]                 ; 0200367C 0020c115
	tst      r0, #8                   ; 02003680 080010e3
	; HW: VRAMCNT/WRAMCNT
	ldrne    r1, [pc, #0x4c]          ; 02003684 4c109f15
	; HW: VRAMCNT/WRAMCNT
	strbne   r2, [r1]                 ; 02003688 0020c115
	tst      r0, #0x10                ; 0200368C 100010e3
	; HW: VRAMCNT/WRAMCNT
	ldrne    r1, [pc, #0x44]          ; 02003690 44109f15
	; HW: VRAMCNT/WRAMCNT
	strbne   r2, [r1]                 ; 02003694 0020c115
	tst      r0, #0x20                ; 02003698 200010e3
	; HW: VRAMCNT/WRAMCNT
	ldrne    r1, [pc, #0x3c]          ; 0200369C 3c109f15
	; HW: VRAMCNT/WRAMCNT
	strbne   r2, [r1]                 ; 020036A0 0020c115
	tst      r0, #0x40                ; 020036A4 400010e3
	; HW: VRAMCNT/WRAMCNT
	ldrne    r1, [pc, #0x34]          ; 020036A8 34109f15
	; HW: VRAMCNT/WRAMCNT
	strbne   r2, [r1]                 ; 020036AC 0020c115
	tst      r0, #0x80                ; 020036B0 800010e3
	; HW: VRAMCNT/WRAMCNT
	ldrne    r1, [pc, #0x2c]          ; 020036B4 2c109f15
	; HW: VRAMCNT/WRAMCNT
	strbne   r2, [r1]                 ; 020036B8 0020c115
	tst      r0, #0x100               ; 020036BC 010c10e3
	; HW: VRAMCNT/WRAMCNT
	ldrne    r0, [pc, #0x24]          ; 020036C0 24009f15
	; HW: VRAMCNT/WRAMCNT
	strbne   r2, [r0]                 ; 020036C4 0020c015
	bx       lr                       ; 020036C8 1eff2fe1
	; HW: VRAMCNT/WRAMCNT
	.word    0x04000240          ; 020036CC
	; HW: VRAMCNT/WRAMCNT
	.word    0x04000241          ; 020036D0
	; HW: VRAMCNT/WRAMCNT
	.word    0x04000242          ; 020036D4
	; HW: VRAMCNT/WRAMCNT
	.word    0x04000243          ; 020036D8
	; HW: VRAMCNT/WRAMCNT
	.word    0x04000244          ; 020036DC
	; HW: VRAMCNT/WRAMCNT
	.word    0x04000245          ; 020036E0
	; HW: VRAMCNT/WRAMCNT
	.word    0x04000246          ; 020036E4
	; HW: VRAMCNT/WRAMCNT
	.word    0x04000248          ; 020036E8
	; HW: VRAMCNT/WRAMCNT
	.word    0x04000249          ; 020036EC


Vram_020036F0::
; Accesses hardware: VRAMCNT/WRAMCNT
; Contains a loop
; arm at 0x020036F0, 0x204 bytes, class: vram
; calls: Vram_02003658
; called from 16 known site(s)
	.arm
	push     {r3, lr}                 ; 020036F0 08402de9
	; ptr 0x0215C140
	ldr      r1, [pc, #0x1d8]         ; 020036F4 d8119fe5
	mvn      lr, r0                   ; 020036F8 00e0e0e1
	ldrh     r3, [r1]                 ; 020036FC b030d1e1
	ldrh     r2, [r1, #2]             ; 02003700 b220d1e1
	cmp      r0, #0x40                ; 02003704 400050e3
	; HW: VRAMCNT/WRAMCNT
	ldr      ip, [pc, #0x1c8]         ; 02003708 c8c19fe5
	orr      r2, r3, r2               ; 0200370C 022083e1
	and      r2, lr, r2               ; 02003710 02200ee0
	strh     r2, [r1]                 ; 02003714 b020c1e1
	strh     r0, [r1, #2]             ; 02003718 b200c1e1
	mov      r3, #0x91                ; 0200371C 9130a0e3
	mov      r1, #0x89                ; 02003720 8910a0e3
	mov      r2, #0x81                ; 02003724 8120a0e3
	bgt      .loc_020037D8            ; 02003728 2a0000ca
	cmp      r0, #0x40                ; 0200372C 400050e3
	bge      .loc_020038BC            ; 02003730 610000aa
	cmp      r0, #0x20                ; 02003734 200050e3
	bgt      .loc_020037CC            ; 02003738 230000ca
	cmp      r0, #0                   ; 0200373C 000050e3
	addge    pc, pc, r0, lsl #2       ; 02003740 00f18fa0
	b        .loc_020038C4            ; 02003744 5e0000ea
.loc_02003748:
	b        .loc_020038C4            ; 02003748 5d0000ea
.loc_0200374C:
	b        .loc_02003844            ; 0200374C 3c0000ea
.loc_02003750:
	b        .loc_02003824            ; 02003750 330000ea
.loc_02003754:
	b        .loc_0200383C            ; 02003754 380000ea
.loc_02003758:
	b        .loc_02003810            ; 02003758 2c0000ea
.loc_0200375C:
	b        .loc_02003864            ; 0200375C 400000ea
.loc_02003760:
	b        .loc_0200381C            ; 02003760 2d0000ea
.loc_02003764:
	b        .loc_02003834            ; 02003764 320000ea
.loc_02003768:
	b        .loc_02003804            ; 02003768 250000ea
.loc_0200376C:
	b        .loc_02003874            ; 0200376C 400000ea
.loc_02003770:
	b        .loc_02003884            ; 02003770 430000ea
.loc_02003774:
	b        .loc_0200384C            ; 02003774 340000ea
.loc_02003778:
	b        .loc_0200380C            ; 02003778 230000ea
.loc_0200377C:
	b        .loc_02003860            ; 0200377C 370000ea
.loc_02003780:
	b        .loc_02003818            ; 02003780 240000ea
.loc_02003784:
	b        .loc_0200382C            ; 02003784 280000ea
.loc_02003788:
	b        .loc_020038A0            ; 02003788 440000ea
.loc_0200378C:
	b        .loc_020038C4            ; 0200378C 4c0000ea
.loc_02003790:
	b        .loc_020038C4            ; 02003790 4b0000ea
.loc_02003794:
	b        .loc_020038C4            ; 02003794 4a0000ea
.loc_02003798:
	b        .loc_020038C4            ; 02003798 490000ea
.loc_0200379C:
	b        .loc_020038C4            ; 0200379C 480000ea
.loc_020037A0:
	b        .loc_020038C4            ; 020037A0 470000ea
.loc_020037A4:
	b        .loc_020038C4            ; 020037A4 460000ea
.loc_020037A8:
	b        .loc_020038C4            ; 020037A8 450000ea
.loc_020037AC:
	b        .loc_020038C4            ; 020037AC 440000ea
.loc_020037B0:
	b        .loc_020038C4            ; 020037B0 430000ea
.loc_020037B4:
	b        .loc_020038C4            ; 020037B4 420000ea
.loc_020037B8:
	b        .loc_020038C4            ; 020037B8 410000ea
.loc_020037BC:
	b        .loc_020038C4            ; 020037BC 400000ea
.loc_020037C0:
	b        .loc_020038C4            ; 020037C0 3f0000ea
.loc_020037C4:
	b        .loc_020038C4            ; 020037C4 3e0000ea
.loc_020037C8:
	b        .loc_020038B4            ; 020037C8 390000ea
.loc_020037CC:
	cmp      r0, #0x30                ; 020037CC 300050e3
	beq      .loc_02003898            ; 020037D0 3000000a
	b        .loc_020038C4            ; 020037D4 3a0000ea
.loc_020037D8:
	cmp      r0, #0x60                ; 020037D8 600050e3
	bgt      .loc_020037F8            ; 020037DC 050000ca
	bge      .loc_020038AC            ; 020037E0 310000aa
	cmp      r0, #0x50                ; 020037E4 500050e3
	; HW: VRAMCNT/WRAMCNT
	ldreq    r0, [pc, #0xec]          ; 020037E8 ec009f05
	; HW: VRAMCNT/WRAMCNT
	strbeq   r3, [r0]                 ; 020037EC 0030c005
	; HW: VRAMCNT/WRAMCNT
	strbeq   r2, [r0, #-2]            ; 020037F0 02204005
	b        .loc_020038C4            ; 020037F4 320000ea
.loc_020037F8:
	cmp      r0, #0x70                ; 020037F8 700050e3
	beq      .loc_0200388C            ; 020037FC 2200000a
	b        .loc_020038C4            ; 02003800 2f0000ea
.loc_02003804:
	; HW: VRAMCNT/WRAMCNT
	strb     r2, [ip]                 ; 02003804 0020cce5
	b        .loc_020038C4            ; 02003808 2d0000ea
.loc_0200380C:
	; HW: VRAMCNT/WRAMCNT
	strb     r1, [ip]                 ; 0200380C 0010cce5
.loc_02003810:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0xc8]          ; 02003810 c8009fe5
	b        .loc_020038C0            ; 02003814 290000ea
.loc_02003818:
	; HW: VRAMCNT/WRAMCNT
	strb     r3, [ip]                 ; 02003818 0030cce5
.loc_0200381C:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0xbc]          ; 0200381C bc009fe5
	; HW: VRAMCNT/WRAMCNT
	strb     r1, [r0]                 ; 02003820 0010c0e5
.loc_02003824:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0xb8]          ; 02003824 b8009fe5
	b        .loc_020038C0            ; 02003828 240000ea
.loc_0200382C:
	mov      r0, #0x99                ; 0200382C 9900a0e3
	; HW: VRAMCNT/WRAMCNT
	strb     r0, [ip]                 ; 02003830 0000cce5
.loc_02003834:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0xa4]          ; 02003834 a4009fe5
	; HW: VRAMCNT/WRAMCNT
	strb     r3, [r0]                 ; 02003838 0030c0e5
.loc_0200383C:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0xa0]          ; 0200383C a0009fe5
	; HW: VRAMCNT/WRAMCNT
	strb     r1, [r0]                 ; 02003840 0010c0e5
.loc_02003844:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0x9c]          ; 02003844 9c009fe5
	b        .loc_020038C0            ; 02003848 1c0000ea
.loc_0200384C:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0x94]          ; 0200384C 94009fe5
	; HW: VRAMCNT/WRAMCNT
	strb     r2, [r0]                 ; 02003850 0020c0e5
	; HW: VRAMCNT/WRAMCNT
	strb     r1, [r0, #1]             ; 02003854 0110c0e5
	; HW: VRAMCNT/WRAMCNT
	strb     r3, [r0, #3]             ; 02003858 0330c0e5
	b        .loc_020038C4            ; 0200385C 180000ea
.loc_02003860:
	; HW: VRAMCNT/WRAMCNT
	strb     r3, [ip]                 ; 02003860 0030cce5
.loc_02003864:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0x7c]          ; 02003864 7c009fe5
.loc_02003868:
	; HW: VRAMCNT/WRAMCNT
	strb     r2, [r0]                 ; 02003868 0020c0e5
	; HW: VRAMCNT/WRAMCNT
	strb     r1, [r0, #2]             ; 0200386C 0210c0e5
	b        .loc_020038C4            ; 02003870 130000ea
.loc_02003874:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0x6c]          ; 02003874 6c009fe5
	; HW: VRAMCNT/WRAMCNT
	strb     r2, [r0]                 ; 02003878 0020c0e5
	; HW: VRAMCNT/WRAMCNT
	strb     r1, [r0, #3]             ; 0200387C 0310c0e5
	b        .loc_020038C4            ; 02003880 0f0000ea
.loc_02003884:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0x58]          ; 02003884 58009fe5
	b        .loc_02003868            ; 02003888 f6ffffea
.loc_0200388C:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0x48]          ; 0200388C 48009fe5
	mov      r1, #0x99                ; 02003890 9910a0e3
	; HW: VRAMCNT/WRAMCNT
	strb     r1, [r0]                 ; 02003894 0010c0e5
.loc_02003898:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0x4c]          ; 02003898 4c009fe5
	; HW: VRAMCNT/WRAMCNT
	strb     r3, [r0]                 ; 0200389C 0030c0e5
.loc_020038A0:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0x48]          ; 020038A0 48009fe5
	; HW: VRAMCNT/WRAMCNT
	strb     r2, [r0]                 ; 020038A4 0020c0e5
	b        .loc_020038C4            ; 020038A8 050000ea
.loc_020038AC:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0x28]          ; 020038AC 28009fe5
	; HW: VRAMCNT/WRAMCNT
	strb     r1, [r0]                 ; 020038B0 0010c0e5
.loc_020038B4:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0x30]          ; 020038B4 30009fe5
	b        .loc_020038C0            ; 020038B8 000000ea
.loc_020038BC:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0x18]          ; 020038BC 18009fe5
.loc_020038C0:
	; HW: VRAMCNT/WRAMCNT
	strb     r2, [r0]                 ; 020038C0 0020c0e5
.loc_020038C4:
	; ptr 0x0215C140
	ldr      r0, [pc, #8]             ; 020038C4 08009fe5
	ldrh     r0, [r0]                 ; 020038C8 b000d0e1
	bl       Vram_02003658            ; 020038CC 61ffffeb
	pop      {r3, pc}                 ; 020038D0 0880bde8
	.word    0x0215C140          ; 020038D4
	; HW: VRAMCNT/WRAMCNT
	.word    0x04000243          ; 020038D8
	; HW: VRAMCNT/WRAMCNT
	.word    0x04000246          ; 020038DC
	; HW: VRAMCNT/WRAMCNT
	.word    0x04000242          ; 020038E0
	; HW: VRAMCNT/WRAMCNT
	.word    0x04000241          ; 020038E4
	; HW: VRAMCNT/WRAMCNT
	.word    0x04000240          ; 020038E8
	; HW: VRAMCNT/WRAMCNT
	.word    0x04000245          ; 020038EC
	; HW: VRAMCNT/WRAMCNT
	.word    0x04000244          ; 020038F0


Vram_020038F4::
; Accesses hardware: VRAMCNT/WRAMCNT
; arm at 0x020038F4, 0x130 bytes, class: vram
; calls: Vram_02003658
; called from 16 known site(s)
	.arm
	push     {r3, lr}                 ; 020038F4 08402de9
	; ptr 0x0215C140
	ldr      r2, [pc, #0x10c]         ; 020038F8 0c219fe5
	mvn      lr, r0                   ; 020038FC 00e0e0e1
	ldrh     ip, [r2]                 ; 02003900 b0c0d2e1
	ldrh     r3, [r2, #4]             ; 02003904 b430d2e1
	cmp      r0, #0x30                ; 02003908 300050e3
	mov      r1, #0x82                ; 0200390C 8210a0e3
	orr      r3, ip, r3               ; 02003910 03308ce1
	and      r3, lr, r3               ; 02003914 03300ee0
	strh     r3, [r2]                 ; 02003918 b030c2e1
	strh     r0, [r2, #4]             ; 0200391C b400c2e1
	bgt      .loc_02003960            ; 02003920 0e0000ca
	cmp      r0, #0x30                ; 02003924 300050e3
	bge      .loc_020039C0            ; 02003928 240000aa
	cmp      r0, #0x10                ; 0200392C 100050e3
	bgt      .loc_02003954            ; 02003930 070000ca
	bge      .loc_020039CC            ; 02003934 240000aa
	cmp      r0, #3                   ; 02003938 030050e3
	addls    pc, pc, r0, lsl #2       ; 0200393C 00f18f90
	b        .loc_020039FC            ; 02003940 2d0000ea
.loc_02003944:
	b        .loc_020039FC            ; 02003944 2c0000ea
.loc_02003948:
	b        .loc_020039A4            ; 02003948 150000ea
.loc_0200394C:
	b        .loc_020039AC            ; 0200394C 160000ea
.loc_02003950:
	b        .loc_02003998            ; 02003950 100000ea
.loc_02003954:
	cmp      r0, #0x20                ; 02003954 200050e3
	beq      .loc_020039F4            ; 02003958 2500000a
	b        .loc_020039FC            ; 0200395C 260000ea
.loc_02003960:
	cmp      r0, #0x50                ; 02003960 500050e3
	bgt      .loc_0200397C            ; 02003964 040000ca
	bge      .loc_020039D4            ; 02003968 190000aa
	cmp      r0, #0x40                ; 0200396C 400050e3
	; HW: VRAMCNT/WRAMCNT
	ldreq    r0, [pc, #0x98]          ; 02003970 98009f05
	; HW: VRAMCNT/WRAMCNT
	strbeq   r1, [r0]                 ; 02003974 0010c005
	b        .loc_020039FC            ; 02003978 1f0000ea
.loc_0200397C:
	cmp      r0, #0x60                ; 0200397C 600050e3
	bgt      .loc_0200398C            ; 02003980 010000ca
	beq      .loc_020039E8            ; 02003984 1700000a
	b        .loc_020039FC            ; 02003988 1b0000ea
.loc_0200398C:
	cmp      r0, #0x70                ; 0200398C 700050e3
	beq      .loc_020039B4            ; 02003990 0700000a
	b        .loc_020039FC            ; 02003994 180000ea
.loc_02003998:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0x74]          ; 02003998 74009fe5
	mov      r2, #0x8a                ; 0200399C 8a20a0e3
	; HW: VRAMCNT/WRAMCNT
	strb     r2, [r0]                 ; 020039A0 0020c0e5
.loc_020039A4:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0x6c]          ; 020039A4 6c009fe5
	b        .loc_020039F8            ; 020039A8 120000ea
.loc_020039AC:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0x60]          ; 020039AC 60009fe5
	b        .loc_020039F8            ; 020039B0 100000ea
.loc_020039B4:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0x54]          ; 020039B4 54009fe5
	mov      r2, #0x9a                ; 020039B8 9a20a0e3
	; HW: VRAMCNT/WRAMCNT
	strb     r2, [r0]                 ; 020039BC 0020c0e5
.loc_020039C0:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0x54]          ; 020039C0 54009fe5
	mov      r2, #0x92                ; 020039C4 9220a0e3
	; HW: VRAMCNT/WRAMCNT
	strb     r2, [r0]                 ; 020039C8 0020c0e5
.loc_020039CC:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0x4c]          ; 020039CC 4c009fe5
	b        .loc_020039F8            ; 020039D0 080000ea
.loc_020039D4:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0x34]          ; 020039D4 34009fe5
	mov      r2, #0x92                ; 020039D8 9220a0e3
	; HW: VRAMCNT/WRAMCNT
	strb     r2, [r0]                 ; 020039DC 0020c0e5
	; HW: VRAMCNT/WRAMCNT
	strb     r1, [r0, #-2]            ; 020039E0 021040e5
	b        .loc_020039FC            ; 020039E4 040000ea
.loc_020039E8:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0x20]          ; 020039E8 20009fe5
	mov      r2, #0x8a                ; 020039EC 8a20a0e3
	; HW: VRAMCNT/WRAMCNT
	strb     r2, [r0]                 ; 020039F0 0020c0e5
.loc_020039F4:
	; HW: VRAMCNT/WRAMCNT
	ldr      r0, [pc, #0x20]          ; 020039F4 20009fe5
.loc_020039F8:
	; HW: VRAMCNT/WRAMCNT
	strb     r1, [r0]                 ; 020039F8 0010c0e5
.loc_020039FC:
	; ptr 0x0215C140
	ldr      r0, [pc, #8]             ; 020039FC 08009fe5
	ldrh     r0, [r0]                 ; 02003A00 b000d0e1
	bl       Vram_02003658            ; 02003A04 13ffffeb
	pop      {r3, pc}                 ; 02003A08 0880bde8
	.word    0x0215C140          ; 02003A0C
	; HW: VRAMCNT/WRAMCNT
	.word    0x04000246          ; 02003A10
	; HW: VRAMCNT/WRAMCNT
	.word    0x04000241          ; 02003A14
	; HW: VRAMCNT/WRAMCNT
	.word    0x04000240          ; 02003A18
	; HW: VRAMCNT/WRAMCNT
	.word    0x04000245          ; 02003A1C
	; HW: VRAMCNT/WRAMCNT
	.word    0x04000244          ; 02003A20

