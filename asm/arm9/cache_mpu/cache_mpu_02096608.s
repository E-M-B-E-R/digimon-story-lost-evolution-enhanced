; cache_mpu/cache_mpu_02096608.s  0x02096608-0x0209F224  (cache_mpu)
; CP15 cache, protection unit and TCM control. Categories are heuristic.

	.text


Sub_02096608::
; Uses multiply instructions
; arm at 0x02096608, 0x24C bytes
; calls: Sub_0207EF80, UiObjSetFlag2, Sub_02096854, MathSdivSoft, Sub_020CA8EC
; called from 2 known site(s)
	.arm
	ldr      r0, [sp, #0xc]           ; 02096608 0c009de5
	mov      r8, #1                   ; 0209660C 0180a0e3
	cmp      r0, #0                   ; 02096610 000050e3
	ldr      r4, [pc, #0x1a8]         ; 02096614 a8419fe5
	mov      r5, #0                   ; 02096618 0050a0e3
	beq      .loc_020966C4            ; 0209661C 2800000a
	ldr      r0, [r4, #4]             ; 02096620 040094e5
	ldr      r0, [r0, #0x1c]          ; 02096624 1c0090e5
	add      r0, r0, #0x700           ; 02096628 070c80e2
	ldrsh    r1, [r0, #0xbe]          ; 0209662C fe1bd0e1
	add      r1, r1, #1               ; 02096630 011081e2
	strh     r1, [r0, #0xbe]          ; 02096634 be1bc0e1
	ldr      r0, [r4, #4]             ; 02096638 040094e5
	ldr      r0, [r0, #0x1c]          ; 0209663C 1c0090e5
	add      r1, r0, #0x700           ; 02096640 071c80e2
	ldrsh    r1, [r1, #0xbe]          ; 02096644 fe1bd1e1
	asr      r1, r1, #1               ; 02096648 c110a0e1
	and      r2, r1, #0xf             ; 0209664C 0f2001e2
	tst      r1, #0x10                ; 02096650 100011e3
	rsbne    r1, r2, #0xf             ; 02096654 0f106212
	lslne    r1, r1, #0x10            ; 02096658 0118a011
	asrne    r2, r1, #0x10            ; 0209665C 4128a011
	ldrsh    r1, [r0, #0xb2]          ; 02096660 f21bd0e1
	add      r2, r2, #0xf             ; 02096664 0f2082e2
	orr      r2, r2, r2, lsl #5       ; 02096668 822282e1
	orr      sb, r2, #0x7c00          ; 0209666C 1f9b82e3
	add      r1, r1, #1               ; 02096670 011081e2
	lsl      r1, r1, #0x14            ; 02096674 011aa0e1
	lsr      r1, r1, #0x10            ; 02096678 2118a0e1
	lsl      r3, sb, #0x10            ; 0209667C 0938a0e1
	ldr      r0, [r0, #0xa8]          ; 02096680 a80090e5
	mov      r2, r8                   ; 02096684 0820a0e1
	add      r1, r1, #2               ; 02096688 021081e2
	lsr      r3, r3, #0x10            ; 0209668C 2338a0e1
	bl       Sub_0207EF80             ; 02096690 3aa2ffeb
	ldr      r0, [r4, #4]             ; 02096694 040094e5
	mov      r2, r8                   ; 02096698 0820a0e1
	ldr      r1, [r0, #0x1c]          ; 0209669C 1c1090e5
	lsl      r0, sb, #0x10            ; 020966A0 0908a0e1
	lsr      r3, r0, #0x10            ; 020966A4 2038a0e1
	ldr      r0, [r1, #0xa8]          ; 020966A8 a80091e5
	ldrsh    r1, [r1, #0xb2]          ; 020966AC f21bd1e1
	add      r1, r1, #2               ; 020966B0 021081e2
	lsl      r1, r1, #0x14            ; 020966B4 011aa0e1
	lsr      r1, r1, #0x10            ; 020966B8 2118a0e1
	add      r1, r1, #2               ; 020966BC 021081e2
	bl       Sub_0207EF80             ; 020966C0 2ea2ffeb
.loc_020966C4:
	cmp      r6, #0                   ; 020966C4 000056e3
	bne      .loc_020966E4            ; 020966C8 0500001a
	ldr      r0, [r4, #4]             ; 020966CC 040094e5
	ldr      r0, [r0, #0x1c]          ; 020966D0 1c0090e5
	add      r0, r0, #0x700           ; 020966D4 070c80e2
	ldrsh    r0, [r0, #0xc4]          ; 020966D8 f40cd0e1
	cmp      r0, #0                   ; 020966DC 000050e3
	beq      Sub_020976C0             ; 020966E0 f603000a
.loc_020966E4:
	ldr      r0, [r4, #4]             ; 020966E4 040094e5
	ldr      r6, [pc, #0xe0]          ; 020966E8 e0609fe5
	ldr      r0, [r0, #0x1c]          ; 020966EC 1c0090e5
	mov      r2, r8                   ; 020966F0 0820a0e1
	ldrsh    r1, [r0, #0xb2]          ; 020966F4 f21bd0e1
	ldr      r0, [r0, #0xa8]          ; 020966F8 a80090e5
	mov      r3, r6                   ; 020966FC 0630a0e1
	add      r1, r1, #1               ; 02096700 011081e2
	lsl      r1, r1, #0x14            ; 02096704 011aa0e1
	lsr      r1, r1, #0x10            ; 02096708 2118a0e1
	add      r1, r1, #3               ; 0209670C 031081e2
	bl       Sub_0207EF80             ; 02096710 1aa2ffeb
	ldr      r0, [r4, #4]             ; 02096714 040094e5
	mov      r2, r8                   ; 02096718 0820a0e1
	ldr      r0, [r0, #0x1c]          ; 0209671C 1c0090e5
	mov      r3, r6                   ; 02096720 0630a0e1
	ldrsh    r1, [r0, #0xb2]          ; 02096724 f21bd0e1
	ldr      r0, [r0, #0xa8]          ; 02096728 a80090e5
	add      r1, r1, #2               ; 0209672C 021081e2
	lsl      r1, r1, #0x14            ; 02096730 011aa0e1
	lsr      r1, r1, #0x10            ; 02096734 2118a0e1
	add      r1, r1, #3               ; 02096738 031081e2
	bl       Sub_0207EF80             ; 0209673C 0fa2ffeb
	ldr      r0, [r4, #4]             ; 02096740 040094e5
	mov      r1, r5                   ; 02096744 0510a0e1
	ldr      r0, [r0, #0x1c]          ; 02096748 1c0090e5
	add      r0, r0, #0x700           ; 0209674C 070c80e2
	strh     r5, [r0, #0xc4]          ; 02096750 b45cc0e1
	ldr      r0, [r4, #4]             ; 02096754 040094e5
	ldr      r0, [r0, #0x1c]          ; 02096758 1c0090e5
	bl       UiObjSetFlag2            ; 0209675C 80d000eb
	ldr      r0, [r4, #4]             ; 02096760 040094e5
	mov      r1, r5                   ; 02096764 0510a0e1
	ldr      r0, [r0, #0x1c]          ; 02096768 1c0090e5
	add      r0, r0, #4               ; 0209676C 040080e2
	bl       UiObjSetFlag2            ; 02096770 7bd000eb
	ldr      r0, [r4, #4]             ; 02096774 040094e5
	mov      r1, r5                   ; 02096778 0510a0e1
	ldr      r0, [r0, #0x1c]          ; 0209677C 1c0090e5
	add      r0, r0, #8               ; 02096780 080080e2
	bl       UiObjSetFlag2            ; 02096784 76d000eb
	ldr      r0, [r4, #4]             ; 02096788 040094e5
	ldr      r2, [r0, #0x1c]          ; 0209678C 1c2090e5
	add      r0, r2, #0x700           ; 02096790 070c82e2
	ldrsh    r0, [r0, #0xba]          ; 02096794 fa0bd0e1
	cmp      r0, #0x12c               ; 02096798 4b0f50e3
	blt      Sub_02096854             ; 0209679C 2c0000ba
	ldr      r0, [sp, #0xc]           ; 020967A0 0c009de5
	ldr      r4, [pc, #0x18]          ; 020967A4 18409fe5
	cmp      r0, #6                   ; 020967A8 060050e3
	ble      Sub_02096854             ; 020967AC 280000da
	ldrsh    r0, [r2, #0xc2]          ; 020967B0 f20cd2e1
	cmp      r0, #0                   ; 020967B4 000050e3
	bne      .loc_020967D4            ; 020967B8 0500001a
	mov      r1, r5                   ; 020967BC 0510a0e1
	b        .loc_020967D8            ; 020967C0 040000ea
	.word    0x0223275C          ; 020967C4
	; func pointer -> Sub_0209770C
	.word    0x0209770C          ; 020967C8
	.word    0x964FDA6D          ; 020967CC
	.word    0x00007E65          ; 020967D0
.loc_020967D4:
	mov      r1, r8                   ; 020967D4 0810a0e1
.loc_020967D8:
	add      r0, r2, #4               ; 020967D8 040082e2
	bl       UiObjSetFlag2            ; 020967DC 60d000eb
	ldr      r0, [r4, #4]             ; 020967E0 040094e5
	ldr      r1, [r0, #0x1c]          ; 020967E4 1c1090e5
	ldrsh    r0, [r1, #0xc2]          ; 020967E8 f20cd1e1
	cmp      r0, r7                   ; 020967EC 070050e1
	add      r0, r1, #8               ; 020967F0 080081e2
	bge      .loc_02096800            ; 020967F4 010000aa
	mov      r1, #1                   ; 020967F8 0110a0e3
	b        .loc_02096804            ; 020967FC 000000ea
.loc_02096800:
	mov      r1, #0                   ; 02096800 0010a0e3
.loc_02096804:
	bl       UiObjSetFlag2            ; 02096804 56d000eb
	ldr      r1, [r4, #4]             ; 02096808 041094e5
	mov      r0, #0x6d                ; 0209680C 6d00a0e3
	ldr      r5, [r1, #0x1c]          ; 02096810 1c5091e5
	mov      r1, r7                   ; 02096814 0710a0e1
	ldrsh    r2, [r5, #0xc2]          ; 02096818 f22cd5e1
	smulbb   r0, r2, r0               ; 0209681C 820060e1
	bl       MathSdivSoft             ; 02096820 d035feeb
	ldrsh    r1, [r5, #0xbe]          ; 02096824 fe1bd5e1
	mov      r2, r0                   ; 02096828 0020a0e1
	mov      r0, r5                   ; 0209682C 0500a0e1
	lsl      r1, r1, #3               ; 02096830 8111a0e1
	add      r1, r1, #9               ; 02096834 091081e2
	add      r2, r1, r2               ; 02096838 022081e0
	mov      r1, #0xeb                ; 0209683C eb10a0e3
	bl       Sub_020CA8EC             ; 02096840 29d000eb
	ldr      r0, [r4, #4]             ; 02096844 040094e5
	mov      r1, #1                   ; 02096848 0110a0e3
	ldr      r0, [r0, #0x1c]          ; 0209684C 1c0090e5
	bl       UiObjSetFlag2            ; 02096850 43d000eb


Sub_02096854::
; General logic (not yet identified)
; arm at 0x02096854, 0x68 bytes
; calls: Sub_02093A80
; called from 1 known site(s)
	.arm
	ldr      r4, [pc, #-0x98]         ; 02096854 98401fe5
	mov      r6, #3                   ; 02096858 0360a0e3
	ldr      r0, [r4, #4]             ; 0209685C 040094e5
	mov      r5, #0                   ; 02096860 0050a0e3
	ldr      r0, [r0, #0x1c]          ; 02096864 1c0090e5
	ldr      r0, [r0, #0x9c]          ; 02096868 9c0090e5
	cmp      r0, #0                   ; 0209686C 000050e3
	beq      .loc_02096878            ; 02096870 0000000a
	blx      r0                       ; 02096874 30ff2fe1
.loc_02096878:
	ldr      r0, [r4, #4]             ; 02096878 040094e5
	ldr      r2, [r0, #0x1c]          ; 0209687C 1c2090e5
	add      r0, r2, #0x700           ; 02096880 070c82e2
	ldrsh    r1, [r0, #0xc8]          ; 02096884 f81cd0e1
	ldrsh    r0, [r2, #0xba]          ; 02096888 fa0bd2e1
	cmp      r1, r0                   ; 0209688C 000051e1
	beq      .loc_020968AC            ; 02096890 0500000a
	bl       Sub_02093A80             ; 02096894 79f4ffeb
	ldr      r0, [r4, #4]             ; 02096898 040094e5
	ldr      r0, [r0, #0x1c]          ; 0209689C 1c0090e5
	ldrsh    r1, [r0, #0xba]          ; 020968A0 fa1bd0e1
	add      r0, r0, #0x700           ; 020968A4 070c80e2
	strh     r1, [r0, #0xc8]          ; 020968A8 b81cc0e1
.loc_020968AC:
	ldr      r0, [sp, #0xc]           ; 020968AC 0c009de5
	cmp      r0, #0                   ; 020968B0 000050e3
	bne      .loc_020969A8            ; 020968B4 3b00001a
	mov      r5, #0                   ; 020968B8 0050a0e3


Sub_020968BC::
; Uses multiply instructions
; Contains a loop
; arm at 0x020968BC, 0x2F4 bytes
; calls: Sub_020892D0, Sub_020968BC, Memcpy_0201AD98, Sub_0208927C, Sub_020892A4, MsgCopyStringPack1, Sub_02096D68, Sub_02096BB0
; called from 1 known site(s)
	.arm
	ldr      r1, [r4, #4]             ; 020968BC 041094e5
	mov      r0, #0x50                ; 020968C0 5000a0e3
	smulbb   r0, r5, r0               ; 020968C4 850060e1
	ldr      r1, [r1, #0x1c]          ; 020968C8 1c1091e5
	tst      r5, #1                   ; 020968CC 010015e3
	add      r2, r1, r0               ; 020968D0 002081e0
	mov      r1, #1                   ; 020968D4 0110a0e3
	strb     r1, [r2, #0x101]         ; 020968D8 0111c2e5
	ldrne    r1, [r4, #4]             ; 020968DC 04109415
	ldrne    r1, [r1, #0x1c]          ; 020968E0 1c109115
	addne    r1, r1, r0               ; 020968E4 00108110
	strbne   r6, [r1, #0x101]         ; 020968E8 0161c115
	ldr      r1, [r4, #4]             ; 020968EC 041094e5
	ldr      r1, [r1, #0x1c]          ; 020968F0 1c1091e5
	add      r1, r1, #0xe0            ; 020968F4 e01081e2
	add      r0, r1, r0               ; 020968F8 000081e0
	bl       Sub_020892D0             ; 020968FC 73caffeb
	add      r0, r5, #1               ; 02096900 010085e2
	lsl      r0, r0, #0x10            ; 02096904 0008a0e1
	asr      r5, r0, #0x10            ; 02096908 4058a0e1
	cmp      r5, #6                   ; 0209690C 060055e3
	blt      Sub_020968BC             ; 02096910 e9ffffba
	ldr      r0, [r4, #4]             ; 02096914 040094e5
	mvn      r5, #0                   ; 02096918 0050e0e3
	ldr      r1, [r0, #0x1c]          ; 0209691C 1c1090e5
	ldr      r0, [r1, #0xc8]          ; 02096920 c80091e5
	tst      r0, #0x1000              ; 02096924 010a10e3
	beq      .loc_02096968            ; 02096928 0e00000a
	ldr      r6, [r1, #0xd4]          ; 0209692C d46091e5
	mov      r0, r6                   ; 02096930 0600a0e1
	bl       Memcpy_0201AD98          ; 02096934 1711feeb
	ldr      r1, [r4, #4]             ; 02096938 041094e5
	mov      r2, #0                   ; 0209693C 0020a0e3
	ldr      r4, [r1, #0x1c]          ; 02096940 1c4091e5
	lsl      r0, r0, #1               ; 02096944 8000a0e1
	rsb      r1, r0, #0x70            ; 02096948 701060e2
	stm      sp, {r5, r6}             ; 0209694C 60008de8
	mov      r3, r2                   ; 02096950 0230a0e1
	add      r0, r4, #0x180           ; 02096954 060d84e2
.loc_02096958:
	bl       Sub_0208927C             ; 02096958 47caffeb
	add      r0, r4, #0x180           ; 0209695C 060d84e2
	bl       Sub_020892A4             ; 02096960 4fcaffeb
	b        Sub_02096D68             ; 02096964 ff0000ea
.loc_02096968:
	add      r6, sp, #0x52            ; 02096968 52608de2
	mov      r5, #7                   ; 0209696C 0750a0e3
	mov      r1, r6                   ; 02096970 0610a0e1
	mov      r2, r5                   ; 02096974 0520a0e1
	mov      r0, #0x4c                ; 02096978 4c00a0e3
	bl       MsgCopyStringPack1       ; 0209697C fcd200eb
	ldr      r0, [r4, #4]             ; 02096980 040094e5
	mov      r2, #0                   ; 02096984 0020a0e3
	ldr      r4, [r0, #0x1c]          ; 02096988 1c4090e5
	sub      r0, r5, #8               ; 0209698C 080045e2
	str      r0, [sp]                 ; 02096990 00008de5
	mov      r3, r2                   ; 02096994 0230a0e1
	add      r0, r4, #0x180           ; 02096998 060d84e2
	mov      r1, #0x30                ; 0209699C 3010a0e3
	str      r6, [sp, #4]             ; 020969A0 04608de5
	b        .loc_02096958            ; 020969A4 ebffffea
.loc_020969A8:
	ldr      r0, [sp, #8]             ; 020969A8 08009de5
	mov      sl, #0                   ; 020969AC 00a0a0e3
	cmp      r0, #0                   ; 020969B0 000050e3
	ble      Sub_02096D68             ; 020969B4 eb0000da
.loc_020969B8:
	mov      r0, #0x50                ; 020969B8 5000a0e3
	mul      sb, sl, r0               ; 020969BC 9a0009e0
	ldr      r0, [r4, #4]             ; 020969C0 040094e5
	ands     r6, sl, #1               ; 020969C4 01601ae2
	ldr      r0, [r0, #0x1c]          ; 020969C8 1c0090e5
	add      r1, r0, sb               ; 020969CC 091080e0
	mov      r0, #1                   ; 020969D0 0100a0e3
	strb     r0, [r1, #0x101]         ; 020969D4 0101c1e5
	ldrne    r0, [r4, #4]             ; 020969D8 04009415
	movne    r1, #3                   ; 020969DC 0310a013
	ldrne    r0, [r0, #0x1c]          ; 020969E0 1c009015
	addne    r0, r0, sb               ; 020969E4 09008010
	strbne   r1, [r0, #0x101]         ; 020969E8 0111c015
	ldr      r0, [r4, #4]             ; 020969EC 040094e5
	ldr      r1, [r0, #0x1c]          ; 020969F0 1c1090e5
	ldrsh    r0, [r1, #0xc0]          ; 020969F4 f00cd1e1
	cmp      sl, r0                   ; 020969F8 00005ae1
	addeq    r1, r1, sb               ; 020969FC 09108100
	moveq    r0, #2                   ; 02096A00 0200a003
	strbeq   r0, [r1, #0x101]         ; 02096A04 0101c105
	ldr      r0, [r4, #4]             ; 02096A08 040094e5
	ldr      r0, [r0, #0x1c]          ; 02096A0C 1c0090e5
	add      r0, r0, #0xe0            ; 02096A10 e00080e2
	add      r0, r0, sb               ; 02096A14 090080e0
	bl       Sub_020892D0             ; 02096A18 2ccaffeb
	ldr      r0, [r4, #4]             ; 02096A1C 040094e5
	ldr      r1, [r0, #0x1c]          ; 02096A20 1c1090e5
	ldr      r0, [r1, #0xc8]          ; 02096A24 c80091e5
	tst      r0, #0x8000              ; 02096A28 020910e3
	beq      .loc_02096CB8            ; 02096A2C a100000a
	mov      r0, #0x50                ; 02096A30 5000a0e3
	mul      r8, sl, r0               ; 02096A34 9a0008e0
	add      r0, r1, r8               ; 02096A38 080081e0
	mov      r1, #1                   ; 02096A3C 0110a0e3
	strb     r1, [r0, #0x2e1]         ; 02096A40 e112c0e5
	ldr      r0, [r4, #4]             ; 02096A44 040094e5
	cmp      r6, #0                   ; 02096A48 000056e3
	ldr      r0, [r0, #0x1c]          ; 02096A4C 1c0090e5
	add      r0, r0, r8               ; 02096A50 080080e0
	strb     r1, [r0, #0x4c1]         ; 02096A54 c114c0e5
	beq      .loc_02096A80            ; 02096A58 0800000a
	ldr      r0, [r4, #4]             ; 02096A5C 040094e5
	mov      r1, #3                   ; 02096A60 0310a0e3
	ldr      r0, [r0, #0x1c]          ; 02096A64 1c0090e5
	add      r0, r0, r8               ; 02096A68 080080e0
	strb     r1, [r0, #0x2e1]         ; 02096A6C e112c0e5
	ldr      r0, [r4, #4]             ; 02096A70 040094e5
	ldr      r0, [r0, #0x1c]          ; 02096A74 1c0090e5
	add      r0, r0, r8               ; 02096A78 080080e0
	strb     r1, [r0, #0x4c1]         ; 02096A7C c114c0e5
.loc_02096A80:
	ldr      r0, [r4, #4]             ; 02096A80 040094e5
	mov      r1, #2                   ; 02096A84 0210a0e3
	ldr      r2, [r0, #0x1c]          ; 02096A88 1c2090e5
	ldrsh    r0, [r2, #0xc0]          ; 02096A8C f00cd2e1
	cmp      sl, r0                   ; 02096A90 00005ae1
	bne      .loc_02096AB0            ; 02096A94 0500001a
	add      r0, r2, r8               ; 02096A98 080082e0
	strb     r1, [r0, #0x2e1]         ; 02096A9C e112c0e5
	ldr      r0, [r4, #4]             ; 02096AA0 040094e5
	ldr      r0, [r0, #0x1c]          ; 02096AA4 1c0090e5
	add      r0, r0, r8               ; 02096AA8 080080e0
	strb     r1, [r0, #0x4c1]         ; 02096AAC c114c0e5
.loc_02096AB0:
	add      r1, sl, #6               ; 02096AB0 06108ae2
	mov      fp, #0x50                ; 02096AB4 50b0a0e3
	ldr      r0, [r4, #4]             ; 02096AB8 040094e5
	mul      r6, r1, fp               ; 02096ABC 910b06e0
	ldr      r0, [r0, #0x1c]          ; 02096AC0 1c0090e5
	add      r0, r0, #0xe0            ; 02096AC4 e00080e2
	add      r0, r0, r6               ; 02096AC8 060080e0
	bl       Sub_020892D0             ; 02096ACC ffc9ffeb
	add      r0, sl, #0xc             ; 02096AD0 0c008ae2
	mul      r7, r0, fp               ; 02096AD4 900b07e0
	ldr      r0, [r4, #4]             ; 02096AD8 040094e5
	ldr      r0, [r0, #0x1c]          ; 02096ADC 1c0090e5
	add      r0, r0, #0xe0            ; 02096AE0 e00080e2
	add      r0, r0, r7               ; 02096AE4 070080e0
	bl       Sub_020892D0             ; 02096AE8 f8c9ffeb
	ldr      r0, [r4, #4]             ; 02096AEC 040094e5
	ldr      r3, [r0, #0x1c]          ; 02096AF0 1c3090e5
	add      r1, r3, sl, lsl #5       ; 02096AF4 8a1283e0
	ldr      r0, [r1, #0x6dc]         ; 02096AF8 dc0691e5
	cmp      r0, #0                   ; 02096AFC 000050e3
	beq      .loc_02096B5C            ; 02096B00 1500000a
	add      r0, r1, #0x600           ; 02096B04 060c81e2
	ldrsb    r2, [r0, #0xd8]          ; 02096B08 d82dd0e1
	add      r1, r3, r8               ; 02096B0C 081083e0
	sub      r0, fp, #0x51            ; 02096B10 51004be2
	lsl      r2, r2, #2               ; 02096B14 0221a0e1
	add      r2, r2, #4               ; 02096B18 042082e2
	strb     r2, [r1, #0x2e0]         ; 02096B1C e022c1e5
	ldr      r1, [r4, #4]             ; 02096B20 041094e5
	mov      r2, #0                   ; 02096B24 0020a0e3
	ldr      r1, [r1, #0x1c]          ; 02096B28 1c1091e5
	mov      r3, r2                   ; 02096B2C 0230a0e1
	str      r0, [sp]                 ; 02096B30 00008de5
	add      fp, r1, #0xe0            ; 02096B34 e0b081e2
	add      r0, r1, sl, lsl #5       ; 02096B38 8a0281e0
	ldr      r1, [r0, #0x6dc]         ; 02096B3C dc1690e5
	add      r0, r0, #0x600           ; 02096B40 060c80e2
	str      r1, [sp, #4]             ; 02096B44 04108de5
	ldrsh    r1, [r0, #0xd0]          ; 02096B48 f01dd0e1
	add      r0, fp, r6               ; 02096B4C 06008be0
	bl       Sub_0208927C             ; 02096B50 c9c9ffeb
	add      r0, fp, r6               ; 02096B54 06008be0
	bl       Sub_020892A4             ; 02096B58 d1c9ffeb
.loc_02096B5C:
	ldr      r2, [pc, #-0x3a0]        ; 02096B5C a0231fe5
	mvn      r3, #0                   ; 02096B60 0030e0e3
	ldr      r0, [r2, #4]             ; 02096B64 040092e5
	ldr      r0, [r0, #0x1c]          ; 02096B68 1c0090e5
	ldrsh    r1, [r0, #0xc4]          ; 02096B6C f41cd0e1
	cmp      r1, #3                   ; 02096B70 030051e3
	bne      Sub_02096BB0             ; 02096B74 0d00001a
	add      r1, r0, sl, lsl #5       ; 02096B78 8a1280e0
	add      r1, r1, #0x600           ; 02096B7C 061c81e2
	ldrsb    r6, [r1, #0xec]          ; 02096B80 dc6ed1e1
	cmp      r6, #0x1f                ; 02096B84 1f0056e3
	blt      Sub_02096BB0             ; 02096B88 080000ba
	; ptr 0x02152980
	ldr      r2, [pc, #0xb5c]         ; 02096B8C 5c2b9fe5
	str      r3, [sp]                 ; 02096B90 00308de5
	str      r2, [sp, #4]             ; 02096B94 04208de5
	add      r6, r0, #0xe0            ; 02096B98 e06080e2
	ldrsh    r1, [r1, #0xd2]          ; 02096B9C f21dd1e1
	add      r0, r6, r7               ; 02096BA0 070086e0
	mov      r2, #8                   ; 02096BA4 0820a0e3
	mov      r3, #0                   ; 02096BA8 0030a0e3
	b        .loc_02096C0C            ; 02096BAC 160000ea


Sub_02096BB0::
; General logic (not yet identified)
; arm at 0x02096BB0, 0x74 bytes
; calls: Sub_0208927C, Sub_020892A4
; called from 1 known site(s)
	.arm
	add      r3, r0, sl, lsl #5       ; 02096BB0 8a3280e0
	ldr      r1, [r3, #0x6e0]         ; 02096BB4 e01693e5
	cmp      r1, #0                   ; 02096BB8 000051e3
	beq      .loc_02096C18            ; 02096BBC 1500000a
	add      r1, r0, r8               ; 02096BC0 081080e0
	add      r0, r3, #0x600           ; 02096BC4 060c83e2
	ldrsb    r3, [r0, #0xd9]          ; 02096BC8 d93dd0e1
	mvn      r0, #0                   ; 02096BCC 0000e0e3
	lsl      r3, r3, #2               ; 02096BD0 0331a0e1
	add      r3, r3, #4               ; 02096BD4 043083e2
	strb     r3, [r1, #0x4c0]         ; 02096BD8 c034c1e5
	ldr      r1, [r2, #4]             ; 02096BDC 041092e5
	mov      r2, #8                   ; 02096BE0 0820a0e3
	ldr      r1, [r1, #0x1c]          ; 02096BE4 1c1091e5
	mov      r3, #0                   ; 02096BE8 0030a0e3
	str      r0, [sp]                 ; 02096BEC 00008de5
	add      r0, r1, sl, lsl #5       ; 02096BF0 8a0281e0
	add      r6, r1, #0xe0            ; 02096BF4 e06081e2
	ldr      r1, [r0, #0x6e0]         ; 02096BF8 e01690e5
	add      r0, r0, #0x600           ; 02096BFC 060c80e2
	str      r1, [sp, #4]             ; 02096C00 04108de5
	ldrsh    r1, [r0, #0xd2]          ; 02096C04 f21dd0e1
	add      r0, r6, r7               ; 02096C08 070086e0
.loc_02096C0C:
	bl       Sub_0208927C             ; 02096C0C 9ac9ffeb
	add      r0, r6, r7               ; 02096C10 070086e0
	bl       Sub_020892A4             ; 02096C14 a2c9ffeb
.loc_02096C18:
	ldr      fp, [pc, #-0x45c]        ; 02096C18 5cb41fe5
	mvn      r6, #0                   ; 02096C1C 0060e0e3
	mov      r8, #2                   ; 02096C20 0280a0e3


Sub_02096C24::
; General logic (not yet identified)
; arm at 0x02096C24, 0x9C bytes
; calls: Sub_0208927C, Sub_020892A4, Sub_02096C24
; called from 1 known site(s)
	.arm
	ldr      r0, [fp, #4]             ; 02096C24 04009be5
	ldr      r0, [r0, #0x1c]          ; 02096C28 1c0090e5
	add      r2, r0, sl, lsl #5       ; 02096C2C 8a2280e0
	add      r1, r2, r8, lsl #2       ; 02096C30 081182e0
	ldr      r1, [r1, #0x6dc]         ; 02096C34 dc1691e5
	cmp      r1, #0                   ; 02096C38 000051e3
	beq      .loc_02096CA0            ; 02096C3C 1700000a
	add      r1, r8, r2               ; 02096C40 021088e0
	add      r1, r1, #0x600           ; 02096C44 061c81e2
	ldrsb    r1, [r1, #0xd8]          ; 02096C48 d81dd1e1
	mov      r2, #0                   ; 02096C4C 0020a0e3
	add      r0, sb, r0               ; 02096C50 000089e0
	lsl      r1, r1, #1               ; 02096C54 8110a0e1
	add      r1, r1, #7               ; 02096C58 071081e2
	strb     r1, [r0, #0x100]         ; 02096C5C 0011c0e5
	ldr      r0, [fp, #4]             ; 02096C60 04009be5
	mov      r3, r2                   ; 02096C64 0230a0e1
	ldr      r0, [r0, #0x1c]          ; 02096C68 1c0090e5
	add      ip, r0, sl, lsl #5       ; 02096C6C 8ac280e0
	add      r7, r0, #0xe0            ; 02096C70 e07080e2
	str      r6, [sp]                 ; 02096C74 00608de5
	add      r0, ip, r8, lsl #2       ; 02096C78 08018ce0
	ldr      r1, [r0, #0x6dc]         ; 02096C7C dc1690e5
	add      r0, ip, r8, lsl #1       ; 02096C80 88008ce0
	add      r0, r0, #0x600           ; 02096C84 060c80e2
	str      r1, [sp, #4]             ; 02096C88 04108de5
	ldrsh    r1, [r0, #0xd0]          ; 02096C8C f01dd0e1
	add      r0, r7, sb               ; 02096C90 090087e0
	bl       Sub_0208927C             ; 02096C94 78c9ffeb
	add      r0, r7, sb               ; 02096C98 090087e0
	bl       Sub_020892A4             ; 02096C9C 80c9ffeb
.loc_02096CA0:
	add      r0, r8, #1               ; 02096CA0 010088e2
	lsl      r0, r0, #0x10            ; 02096CA4 0008a0e1
	asr      r8, r0, #0x10            ; 02096CA8 4088a0e1
	cmp      r8, #4                   ; 02096CAC 040058e3
	blt      Sub_02096C24             ; 02096CB0 dbffffba
	b        .loc_02096D50            ; 02096CB4 250000ea
.loc_02096CB8:
	mvn      r6, #0                   ; 02096CB8 0060e0e3
	mov      r8, #0                   ; 02096CBC 0080a0e3


Sub_02096CC0::
; General logic (not yet identified)
; arm at 0x02096CC0, 0xA8 bytes
; calls: Sub_0208927C, Sub_020892A4, Sub_02096CC0
; called from 1 known site(s)
	.arm
	ldr      r0, [r4, #4]             ; 02096CC0 040094e5
	ldr      r2, [r0, #0x1c]          ; 02096CC4 1c2090e5
	add      r1, r2, sl, lsl #5       ; 02096CC8 8a1282e0
	add      r0, r1, r8, lsl #2       ; 02096CCC 080181e0
	ldr      r0, [r0, #0x6dc]         ; 02096CD0 dc0690e5
	cmp      r0, #0                   ; 02096CD4 000050e3
	beq      .loc_02096D3C            ; 02096CD8 1700000a
	add      r0, r8, r1               ; 02096CDC 010088e0
	add      r0, r0, #0x600           ; 02096CE0 060c80e2
	ldrsb    r1, [r0, #0xd8]          ; 02096CE4 d81dd0e1
	add      r0, sb, r2               ; 02096CE8 020089e0
	mov      r2, r5                   ; 02096CEC 0520a0e1
	lsl      r1, r1, #1               ; 02096CF0 8110a0e1
	add      r1, r1, #7               ; 02096CF4 071081e2
	strb     r1, [r0, #0x100]         ; 02096CF8 0011c0e5
	ldr      r0, [r4, #4]             ; 02096CFC 040094e5
	mov      r3, r5                   ; 02096D00 0530a0e1
	ldr      r0, [r0, #0x1c]          ; 02096D04 1c0090e5
	str      r6, [sp]                 ; 02096D08 00608de5
	add      r7, r0, #0xe0            ; 02096D0C e07080e2
	add      fp, r0, sl, lsl #5       ; 02096D10 8ab280e0
	add      r0, fp, r8, lsl #2       ; 02096D14 08018be0
	ldr      r1, [r0, #0x6dc]         ; 02096D18 dc1690e5
	add      r0, fp, r8, lsl #1       ; 02096D1C 88008be0
	str      r1, [sp, #4]             ; 02096D20 04108de5
	add      r0, r0, #0x600           ; 02096D24 060c80e2
	ldrsh    r1, [r0, #0xd0]          ; 02096D28 f01dd0e1
	add      r0, r7, sb               ; 02096D2C 090087e0
	bl       Sub_0208927C             ; 02096D30 51c9ffeb
	add      r0, r7, sb               ; 02096D34 090087e0
	bl       Sub_020892A4             ; 02096D38 59c9ffeb
.loc_02096D3C:
	add      r0, r8, #1               ; 02096D3C 010088e2
	lsl      r0, r0, #0x10            ; 02096D40 0008a0e1
	asr      r8, r0, #0x10            ; 02096D44 4088a0e1
	cmp      r8, #4                   ; 02096D48 040058e3
	blt      Sub_02096CC0             ; 02096D4C dbffffba
.loc_02096D50:
	add      r0, sl, #1               ; 02096D50 01008ae2
	lsl      r1, r0, #0x10            ; 02096D54 0018a0e1
	ldr      r0, [sp, #8]             ; 02096D58 08009de5
	asr      sl, r1, #0x10            ; 02096D5C 41a8a0e1
	cmp      r0, r1, asr #16          ; 02096D60 410850e1
	bgt      .loc_020969B8            ; 02096D64 13ffffca


Sub_02096D68::
; General logic (not yet identified)
; arm at 0x02096D68, 0x2D0 bytes
; calls: Sub_020892D0, Sub_020A51B8, Sprintf, Sub_0208927C, Sub_020892A4
; called from 1 known site(s)
	.arm
	ldr      r7, [pc, #-0x5ac]        ; 02096D68 ac751fe5
	mov      r5, #3                   ; 02096D6C 0350a0e3
	ldr      r0, [r7, #4]             ; 02096D70 040097e5
	mvn      r8, #0                   ; 02096D74 0080e0e3
	ldr      r1, [r0, #0x1c]          ; 02096D78 1c1090e5
	mov      sl, #1                   ; 02096D7C 01a0a0e3
	ldr      r0, [r1, #0xc8]          ; 02096D80 c80091e5
	mov      r4, #0                   ; 02096D84 0040a0e3
	tst      r0, #0x2000              ; 02096D88 020a10e3
	beq      .loc_02096EE0            ; 02096D8C 5300000a
	add      r0, r1, #0x680           ; 02096D90 1a0d81e2
	bl       Sub_020892D0             ; 02096D94 4dc9ffeb
	ldr      r0, [sp, #0xc]           ; 02096D98 0c009de5
	cmp      r0, #0                   ; 02096D9C 000050e3
	ldr      r0, [r7, #4]             ; 02096DA0 040097e5
	bne      .loc_02096E18            ; 02096DA4 1b00001a
	ldr      r0, [r0, #0x1c]          ; 02096DA8 1c0090e5
	add      r0, r0, #0x700           ; 02096DAC 070c80e2
	ldrsh    r0, [r0, #0xca]          ; 02096DB0 fa0cd0e1
	cmp      r0, r8                   ; 02096DB4 080050e1
	beq      .loc_02096DE4            ; 02096DB8 0900000a
	add      r6, sp, #0x22            ; 02096DBC 22608de2
	mov      r3, r6                   ; 02096DC0 0630a0e1
	asr      r1, r0, #0x1f            ; 02096DC4 c01fa0e1
	mov      r2, #2                   ; 02096DC8 0220a0e3
	str      r4, [sp]                 ; 02096DCC 00408de5
	bl       Sub_020A51B8             ; 02096DD0 f83800eb
	add      r0, sp, #0x42            ; 02096DD4 42008de2
	mov      r2, r6                   ; 02096DD8 0620a0e1
	; ptr 0x02152984
	ldr      r1, [pc, #0x910]         ; 02096DDC 10199fe5
	b        .loc_02096DEC            ; 02096DE0 010000ea
.loc_02096DE4:
	; ptr 0x02152990
	ldr      r1, [pc, #0x90c]         ; 02096DE4 0c199fe5
	add      r0, sp, #0x42            ; 02096DE8 42008de2
.loc_02096DEC:
	bl       Sprintf                  ; 02096DEC 6e1efeeb
	ldr      r0, [r7, #4]             ; 02096DF0 040097e5
	mov      r1, #0                   ; 02096DF4 0010a0e3
	ldr      sb, [r0, #0x1c]          ; 02096DF8 1c9090e5
	add      r6, sp, #0x42            ; 02096DFC 42608de2
	str      r8, [sp]                 ; 02096E00 00808de5
	mov      r2, r1                   ; 02096E04 0120a0e1
	mov      r3, r1                   ; 02096E08 0130a0e1
	add      r0, sb, #0x680           ; 02096E0C 1a0d89e2
	str      r6, [sp, #4]             ; 02096E10 04608de5
	b        .loc_02096ED4            ; 02096E14 2e0000ea
.loc_02096E18:
	ldr      r2, [r0, #0x1c]          ; 02096E18 1c2090e5
	add      r3, sp, #0x2a            ; 02096E1C 2a308de2
	add      r0, r2, #0x700           ; 02096E20 070c82e2
	ldrsh    r0, [r0, #0xcc]          ; 02096E24 fc0cd0e1
	cmp      r0, r8                   ; 02096E28 080050e1
	beq      .loc_02096E40            ; 02096E2C 0300000a
	asr      r1, r0, #0x1f            ; 02096E30 c01fa0e1
	str      r4, [sp]                 ; 02096E34 00408de5
	mov      r2, #2                   ; 02096E38 0220a0e3
	b        .loc_02096E5C            ; 02096E3C 060000ea
.loc_02096E40:
	str      r4, [sp]                 ; 02096E40 00408de5
	ldrsh    r1, [r2, #0xc2]          ; 02096E44 f21cd2e1
	ldrsh    r0, [r2, #0xc0]          ; 02096E48 f00cd2e1
	mov      r2, #2                   ; 02096E4C 0220a0e3
	add      r0, r1, r0               ; 02096E50 000081e0
	add      r0, r0, #1               ; 02096E54 010080e2
	asr      r1, r0, #0x1f            ; 02096E58 c01fa0e1
.loc_02096E5C:
	bl       Sub_020A51B8             ; 02096E5C d53800eb
	ldr      r0, [r7, #4]             ; 02096E60 040097e5
	add      r3, sp, #0x22            ; 02096E64 22308de2
	ldr      r1, [r0, #0x1c]          ; 02096E68 1c1090e5
	mov      r2, #2                   ; 02096E6C 0220a0e3
	add      r0, r1, #0x700           ; 02096E70 070c81e2
	ldrsh    r0, [r0, #0xca]          ; 02096E74 fa0cd0e1
	cmp      r0, r8                   ; 02096E78 080050e1
	beq      .loc_02096E8C            ; 02096E7C 0200000a
	asr      r1, r0, #0x1f            ; 02096E80 c01fa0e1
	str      r4, [sp]                 ; 02096E84 00408de5
	b        .loc_02096E98            ; 02096E88 020000ea
.loc_02096E8C:
	str      r4, [sp]                 ; 02096E8C 00408de5
	ldrsh    r0, [r1, #0xba]          ; 02096E90 fa0bd1e1
	asr      r1, r0, #0x1f            ; 02096E94 c01fa0e1
.loc_02096E98:
	bl       Sub_020A51B8             ; 02096E98 c63800eb
	add      r6, sp, #0x42            ; 02096E9C 42608de2
	; ptr 0x0215299C
	ldr      r1, [pc, #0x854]         ; 02096EA0 54189fe5
	add      r2, sp, #0x2a            ; 02096EA4 2a208de2
	add      r3, sp, #0x22            ; 02096EA8 22308de2
	mov      r0, r6                   ; 02096EAC 0600a0e1
	bl       Sprintf                  ; 02096EB0 3d1efeeb
	mov      r1, #0                   ; 02096EB4 0010a0e3
	ldr      r0, [r7, #4]             ; 02096EB8 040097e5
	mov      r2, r1                   ; 02096EBC 0120a0e1
	ldr      sb, [r0, #0x1c]          ; 02096EC0 1c9090e5
	mov      r3, r1                   ; 02096EC4 0130a0e1
	str      r8, [sp]                 ; 02096EC8 00808de5
	str      r6, [sp, #4]             ; 02096ECC 04608de5
	add      r0, sb, #0x680           ; 02096ED0 1a0d89e2
.loc_02096ED4:
	bl       Sub_0208927C             ; 02096ED4 e8c8ffeb
	add      r0, sb, #0x680           ; 02096ED8 1a0d89e2
	bl       Sub_020892A4             ; 02096EDC f0c8ffeb
.loc_02096EE0:
	ldr      r0, [r7, #4]             ; 02096EE0 040097e5
	ldr      r1, [r0, #0x1c]          ; 02096EE4 1c1090e5
	ldr      r0, [r1, #0xc8]          ; 02096EE8 c80091e5
	tst      r0, #0x4000              ; 02096EEC 010910e3
	beq      .loc_02097030            ; 02096EF0 4e00000a
	add      r0, r1, #0x680           ; 02096EF4 1a0d81e2
	bl       Sub_020892D0             ; 02096EF8 f4c8ffeb
	ldr      r0, [sp, #0xc]           ; 02096EFC 0c009de5
	cmp      r0, #0                   ; 02096F00 000050e3
	ldr      r0, [r7, #4]             ; 02096F04 040097e5
	ldr      r0, [r0, #0x1c]          ; 02096F08 1c0090e5
	bne      .loc_02096F84            ; 02096F0C 1c00001a
	add      r0, r0, #0x700           ; 02096F10 070c80e2
	ldrsh    r0, [r0, #0xca]          ; 02096F14 fa0cd0e1
	cmp      r0, r8                   ; 02096F18 080050e1
	beq      .loc_02096F48            ; 02096F1C 0900000a
	add      r5, sp, #0x12            ; 02096F20 12508de2
	mov      r3, r5                   ; 02096F24 0530a0e1
	asr      r1, r0, #0x1f            ; 02096F28 c01fa0e1
	mov      r2, #3                   ; 02096F2C 0320a0e3
	str      r4, [sp]                 ; 02096F30 00408de5
	bl       Sub_020A51B8             ; 02096F34 9f3800eb
	add      r0, sp, #0x32            ; 02096F38 32008de2
	; ptr 0x021529A4
	ldr      r1, [pc, #0x7bc]         ; 02096F3C bc179fe5
	mov      r2, r5                   ; 02096F40 0520a0e1
	b        .loc_02096F50            ; 02096F44 010000ea
.loc_02096F48:
	; ptr 0x021529B0
	ldr      r1, [pc, #0x7b4]         ; 02096F48 b4179fe5
	add      r0, sp, #0x32            ; 02096F4C 32008de2
.loc_02096F50:
	bl       Sprintf                  ; 02096F50 151efeeb
	ldr      r0, [r7, #4]             ; 02096F54 040097e5
	mov      r1, #0                   ; 02096F58 0010a0e3
	ldr      r6, [r0, #0x1c]          ; 02096F5C 1c6090e5
	add      r5, sp, #0x32            ; 02096F60 32508de2
	str      r8, [sp]                 ; 02096F64 00808de5
	mov      r2, r1                   ; 02096F68 0120a0e1
	mov      r3, r1                   ; 02096F6C 0130a0e1
	add      r0, r6, #0x680           ; 02096F70 1a0d86e2
	str      r5, [sp, #4]             ; 02096F74 04508de5
	bl       Sub_0208927C             ; 02096F78 bfc8ffeb
	add      r0, r6, #0x680           ; 02096F7C 1a0d86e2
	b        .loc_0209702C            ; 02096F80 290000ea
.loc_02096F84:
	str      r4, [sp]                 ; 02096F84 00408de5
	ldrsh    r1, [r0, #0xc2]          ; 02096F88 f21cd0e1
	ldrsh    r0, [r0, #0xc0]          ; 02096F8C f00cd0e1
	add      r3, sp, #0x1a            ; 02096F90 1a308de2
	mov      r2, r5                   ; 02096F94 0520a0e1
	add      r0, r1, r0               ; 02096F98 000081e0
	add      r0, r0, #1               ; 02096F9C 010080e2
	asr      r1, r0, #0x1f            ; 02096FA0 c01fa0e1
	bl       Sub_020A51B8             ; 02096FA4 833800eb
	ldr      r0, [r7, #4]             ; 02096FA8 040097e5
	sub      r1, r5, #4               ; 02096FAC 041045e2
	ldr      r2, [r0, #0x1c]          ; 02096FB0 1c2090e5
	add      r3, sp, #0x12            ; 02096FB4 12308de2
	add      r0, r2, #0x700           ; 02096FB8 070c82e2
	ldrsh    r0, [r0, #0xca]          ; 02096FBC fa0cd0e1
	cmp      r0, r1                   ; 02096FC0 010050e1
	beq      .loc_02096FD8            ; 02096FC4 0300000a
	mov      r2, r5                   ; 02096FC8 0520a0e1
	asr      r1, r0, #0x1f            ; 02096FCC c01fa0e1
	str      r4, [sp]                 ; 02096FD0 00408de5
	b        .loc_02096FE8            ; 02096FD4 030000ea
.loc_02096FD8:
	str      r4, [sp]                 ; 02096FD8 00408de5
	ldrsh    r0, [r2, #0xba]          ; 02096FDC fa0bd2e1
	mov      r2, r5                   ; 02096FE0 0520a0e1
	asr      r1, r0, #0x1f            ; 02096FE4 c01fa0e1
.loc_02096FE8:
	bl       Sub_020A51B8             ; 02096FE8 723800eb
	add      r6, sp, #0x32            ; 02096FEC 32608de2
	; ptr 0x021529C0
	ldr      r1, [pc, #0x710]         ; 02096FF0 10179fe5
	add      r2, sp, #0x1a            ; 02096FF4 1a208de2
	add      r3, sp, #0x12            ; 02096FF8 12308de2
	mov      r0, r6                   ; 02096FFC 0600a0e1
	bl       Sprintf                  ; 02097000 e91dfeeb
	mov      r1, #0                   ; 02097004 0010a0e3
	ldr      r0, [r7, #4]             ; 02097008 040097e5
	mov      r2, r1                   ; 0209700C 0120a0e1
	ldr      r5, [r0, #0x1c]          ; 02097010 1c5090e5
	mov      r3, r1                   ; 02097014 0130a0e1
	str      r8, [sp]                 ; 02097018 00808de5
	add      r0, r5, #0x680           ; 0209701C 1a0d85e2
	str      r6, [sp, #4]             ; 02097020 04608de5
	bl       Sub_0208927C             ; 02097024 94c8ffeb
	add      r0, r5, #0x680           ; 02097028 1a0d85e2
.loc_0209702C:
	bl       Sub_020892A4             ; 0209702C 9cc8ffeb
.loc_02097030:
	mov      r8, #0                   ; 02097030 0080a0e3
	mov      r5, r8                   ; 02097034 0850a0e1


Sub_02097038::
; Contains a loop
; arm at 0x02097038, 0x428 bytes
; calls: UiObjSetFlag2, Sub_02097038, Sub_020976C0, Sub_020CA930, Sub_020CA7AC, Sub_020CA7D4, Sub_02097460
; called from 1 known site(s)
	.arm
	ldr      r1, [r7, #4]             ; 02097038 041097e5
	add      r0, r8, #3               ; 0209703C 030088e2
	ldr      r2, [r1, #0x1c]          ; 02097040 1c2091e5
	mov      r1, r5                   ; 02097044 0510a0e1
	add      r0, r2, r0, lsl #2       ; 02097048 000182e0
	mvn      r6, #0                   ; 0209704C 0060e0e3
	bl       UiObjSetFlag2            ; 02097050 43ce00eb
	ldr      r1, [r7, #4]             ; 02097054 041097e5
	add      r0, r8, #9               ; 02097058 090088e2
	ldr      r2, [r1, #0x1c]          ; 0209705C 1c2091e5
	mov      r1, r5                   ; 02097060 0510a0e1
	add      r0, r2, r0, lsl #2       ; 02097064 000182e0
	bl       UiObjSetFlag2            ; 02097068 3dce00eb
	ldr      r1, [r7, #4]             ; 0209706C 041097e5
	add      r0, r8, #0xf             ; 02097070 0f0088e2
	ldr      r2, [r1, #0x1c]          ; 02097074 1c2091e5
	mov      r1, r5                   ; 02097078 0510a0e1
	add      r0, r2, r0, lsl #2       ; 0209707C 000182e0
	bl       UiObjSetFlag2            ; 02097080 37ce00eb
	add      r0, r8, #1               ; 02097084 010088e2
	lsl      r0, r0, #0x10            ; 02097088 0008a0e1
	asr      r8, r0, #0x10            ; 0209708C 4088a0e1
	cmp      r8, #6                   ; 02097090 060058e3
	blt      Sub_02097038             ; 02097094 e7ffffba
	ldr      r0, [sp, #8]             ; 02097098 08009de5
	cmp      r0, #0                   ; 0209709C 000050e3
	ble      Sub_020976C0             ; 020970A0 860100da
	add      r8, sp, #0x7c            ; 020970A4 7c808de2
.loc_020970A8:
	ldr      r0, [r7, #4]             ; 020970A8 040097e5
	ldr      r2, [r0, #0x1c]          ; 020970AC 1c2090e5
	ldrsh    r0, [r2, #0xc4]          ; 020970B0 f40cd2e1
	cmp      r0, #0                   ; 020970B4 000050e3
	bne      .loc_0209713C            ; 020970B8 1f00001a
	add      r0, r2, r5, lsl #5       ; 020970BC 850282e0
	add      r0, r0, #0x600           ; 020970C0 060c80e2
	ldrsb    r1, [r0, #0xec]          ; 020970C4 dc1ed0e1
	cmp      r1, r6                   ; 020970C8 060051e1
	beq      .loc_02097640            ; 020970CC 5b01000a
	cmp      r1, #0xc                 ; 020970D0 0c0051e3
	bge      .loc_02097110            ; 020970D4 0d0000aa
	add      sb, r5, #3               ; 020970D8 039085e2
	add      r0, r2, sb, lsl #2       ; 020970DC 090182e0
	bl       Sub_020CA930             ; 020970E0 12ce00eb
	ldr      r0, [r7, #4]             ; 020970E4 040097e5
	mov      r1, sl                   ; 020970E8 0a10a0e1
	ldr      r0, [r0, #0x1c]          ; 020970EC 1c0090e5
	add      r0, r0, sb, lsl #2       ; 020970F0 090180e0
	bl       UiObjSetFlag2            ; 020970F4 1ace00eb
	ldr      r1, [r7, #4]             ; 020970F8 041097e5
	add      r0, r5, #9               ; 020970FC 090085e2
	ldr      r2, [r1, #0x1c]          ; 02097100 1c2091e5
	mov      r1, r4                   ; 02097104 0410a0e1
.loc_02097108:
	add      r0, r2, r0, lsl #2       ; 02097108 000182e0
.loc_0209710C:
	b        .loc_0209763C            ; 0209710C 4a0100ea
.loc_02097110:
	add      sb, r5, #9               ; 02097110 099085e2
	add      r0, r2, sb, lsl #2       ; 02097114 090182e0
	sub      r1, r1, #0xc             ; 02097118 0c1041e2
	bl       Sub_020CA930             ; 0209711C 03ce00eb
	ldr      r1, [r7, #4]             ; 02097120 041097e5
	add      r0, r5, #3               ; 02097124 030085e2
	ldr      r2, [r1, #0x1c]          ; 02097128 1c2091e5
	mov      r1, r4                   ; 0209712C 0410a0e1
	add      r0, r2, r0, lsl #2       ; 02097130 000182e0
	bl       UiObjSetFlag2            ; 02097134 0ace00eb
	b        .loc_02097228            ; 02097138 3a0000ea
.loc_0209713C:
	cmp      r0, #1                   ; 0209713C 010050e3
	bne      .loc_0209715C            ; 02097140 0500001a
	add      sb, r5, #3               ; 02097144 039085e2
	add      r0, r2, sb, lsl #2       ; 02097148 090182e0
	add      r1, r2, r5, lsl #5       ; 0209714C 851282e0
	add      r1, r1, #0x600           ; 02097150 061c81e2
	ldrsb    r1, [r1, #0xec]          ; 02097154 dc1ed1e1
	b        .loc_02097224            ; 02097158 310000ea
.loc_0209715C:
	cmp      r0, #2                   ; 0209715C 020050e3
	bne      .loc_0209723C            ; 02097160 3500001a
	add      r0, r5, #3               ; 02097164 030085e2
	add      r0, r2, r0, lsl #2       ; 02097168 000182e0
	mov      r1, r4                   ; 0209716C 0410a0e1
	bl       UiObjSetFlag2            ; 02097170 fbcd00eb
	ldr      r1, [r7, #4]             ; 02097174 041097e5
	add      r0, r5, #9               ; 02097178 090085e2
	ldr      r2, [r1, #0x1c]          ; 0209717C 1c2091e5
	mov      r1, r4                   ; 02097180 0410a0e1
	add      r0, r2, r0, lsl #2       ; 02097184 000182e0
	bl       UiObjSetFlag2            ; 02097188 f5cd00eb
	ldr      r1, [r7, #4]             ; 0209718C 041097e5
	add      r0, r5, #0xf             ; 02097190 0f0085e2
	ldr      r2, [r1, #0x1c]          ; 02097194 1c2091e5
	mov      r1, r4                   ; 02097198 0410a0e1
	add      r0, r2, r0, lsl #2       ; 0209719C 000182e0
	bl       UiObjSetFlag2            ; 020971A0 efcd00eb
	ldr      r0, [r7, #4]             ; 020971A4 040097e5
	ldr      r0, [r0, #0x1c]          ; 020971A8 1c0090e5
	add      r1, r0, r5, lsl #5       ; 020971AC 851280e0
	add      r1, r1, #0x600           ; 020971B0 061c81e2
	ldrsb    r1, [r1, #0xec]          ; 020971B4 dc1ed1e1
	cmp      r1, r6                   ; 020971B8 060051e1
	beq      .loc_02097640            ; 020971BC 1f01000a
	sub      r2, r1, #1               ; 020971C0 012041e2
	cmp      r2, #0xc                 ; 020971C4 0c0052e3
	bge      .loc_020971D8            ; 020971C8 020000aa
	add      sb, r5, #3               ; 020971CC 039085e2
	add      r0, r0, sb, lsl #2       ; 020971D0 090180e0
	b        .loc_02097224            ; 020971D4 120000ea
.loc_020971D8:
	cmp      r1, #0x13                ; 020971D8 130051e3
	bge      .loc_020971F0            ; 020971DC 030000aa
	add      sb, r5, #9               ; 020971E0 099085e2
	add      r0, r0, sb, lsl #2       ; 020971E4 090180e0
	sub      r1, r1, #0xc             ; 020971E8 0c1041e2
	b        .loc_02097224            ; 020971EC 0c0000ea
.loc_020971F0:
	cmp      r1, #0x1d                ; 020971F0 1d0051e3
	bne      .loc_02097208            ; 020971F4 0300001a
	add      sb, r5, #0xf             ; 020971F8 0f9085e2
	add      r0, r0, sb, lsl #2       ; 020971FC 090180e0
	mov      r1, #0x24                ; 02097200 2410a0e3
	b        .loc_02097224            ; 02097204 060000ea
.loc_02097208:
	add      sb, r5, #0xf             ; 02097208 0f9085e2
	cmp      r1, #0x1c                ; 0209720C 1c0051e3
	add      r0, r0, sb, lsl #2       ; 02097210 090180e0
	bne      .loc_02097220            ; 02097214 0100001a
	mov      r1, #9                   ; 02097218 0910a0e3
	b        .loc_02097224            ; 0209721C 000000ea
.loc_02097220:
	sub      r1, r1, #0x13            ; 02097220 131041e2
.loc_02097224:
	bl       Sub_020CA930             ; 02097224 c1cd00eb
.loc_02097228:
	ldr      r0, [r7, #4]             ; 02097228 040097e5
	mov      r1, sl                   ; 0209722C 0a10a0e1
	ldr      r0, [r0, #0x1c]          ; 02097230 1c0090e5
	add      r0, r0, sb, lsl #2       ; 02097234 090180e0
	b        .loc_0209710C            ; 02097238 b3ffffea
.loc_0209723C:
	cmp      r0, #3                   ; 0209723C 030050e3
	bne      .loc_020974C8            ; 02097240 a000001a
	ldr      r0, [r2, #0xa8]          ; 02097244 a80092e5
	mov      sb, r4                   ; 02097248 0490a0e1
	cmp      r0, #1                   ; 0209724C 010050e3
	add      r0, r2, r5, lsl #2       ; 02097250 050182e0
	ldr      r0, [r0, #0xc]           ; 02097254 0c0090e5
	moveq    sb, sl                   ; 02097258 0a90a001
	cmp      r0, r6                   ; 0209725C 060050e1
	bne      .loc_020973A0            ; 02097260 4e00001a
	mov      r0, #0x60                ; 02097264 6000a0e3
	str      r0, [sp]                 ; 02097268 00008de5
	ldrsh    r1, [r2, #0xbe]          ; 0209726C fe1bd2e1
	mov      r0, r8                   ; 02097270 0800a0e1
	mov      r3, r4                   ; 02097274 0430a0e1
	lsl      r1, r1, #3               ; 02097278 8111a0e1
	add      r1, r1, #0x30            ; 0209727C 301081e2
	add      r1, r1, r5, lsl #4       ; 02097280 051281e0
	str      r1, [sp, #4]             ; 02097284 04108de5
	ldrsh    r1, [r2, #0xb6]          ; 02097288 f61bd2e1
	ldrsh    r2, [r2, #0xb8]          ; 0209728C f82bd2e1
	and      r1, r1, #0xff            ; 02097290 ff1001e2
	and      r2, r2, #0xff            ; 02097294 ff2002e2
	bl       Sub_020CA7AC             ; 02097298 43cd00eb
	ldr      r1, [r7, #4]             ; 0209729C 041097e5
	add      r0, r5, #3               ; 020972A0 030085e2
	ldr      r2, [r1, #0x1c]          ; 020972A4 1c2091e5
	mov      r1, #0x37                ; 020972A8 3710a0e3
	stm      sp, {r4, r8}             ; 020972AC 10018de8
	ldrsh    r3, [r2, #0xb4]          ; 020972B0 f43bd2e1
	add      r0, r2, r0, lsl #2       ; 020972B4 000182e0
	mov      r2, sb                   ; 020972B8 0920a0e1
	add      r3, r3, #1               ; 020972BC 013083e2
	and      r3, r3, #0xff            ; 020972C0 ff3003e2
	bl       Sub_020CA7D4             ; 020972C4 42cd00eb
	ldr      r1, [r7, #4]             ; 020972C8 041097e5
	mov      r2, #0x50                ; 020972CC 5020a0e3
	ldr      r1, [r1, #0x1c]          ; 020972D0 1c1091e5
	mov      r0, r8                   ; 020972D4 0800a0e1
	str      r2, [sp]                 ; 020972D8 00208de5
	ldrsh    r2, [r1, #0xbe]          ; 020972DC fe2bd1e1
	mov      r3, r4                   ; 020972E0 0430a0e1
	lsl      r2, r2, #3               ; 020972E4 8221a0e1
	add      r2, r2, #0x30            ; 020972E8 302082e2
	add      r2, r2, r5, lsl #4       ; 020972EC 052282e0
	str      r2, [sp, #4]             ; 020972F0 04208de5
	ldrsh    r2, [r1, #0xb8]          ; 020972F4 f82bd1e1
	ldrsh    fp, [r1, #0xb6]          ; 020972F8 f6bbd1e1
	and      r2, r2, #0xff            ; 020972FC ff2002e2
	and      r1, fp, #0xff            ; 02097300 ff100be2
	bl       Sub_020CA7AC             ; 02097304 28cd00eb
	ldr      r1, [r7, #4]             ; 02097308 041097e5
	add      r0, r5, #9               ; 0209730C 090085e2
	ldr      r2, [r1, #0x1c]          ; 02097310 1c2091e5
	mov      r1, #0x37                ; 02097314 3710a0e3
	stm      sp, {r4, r8}             ; 02097318 10018de8
	ldrsh    r3, [r2, #0xb4]          ; 0209731C f43bd2e1
	add      r0, r2, r0, lsl #2       ; 02097320 000182e0
	mov      r2, sb                   ; 02097324 0920a0e1
	add      r3, r3, #1               ; 02097328 013083e2
	and      r3, r3, #0xff            ; 0209732C ff3003e2
	bl       Sub_020CA7D4             ; 02097330 27cd00eb
	ldr      r1, [r7, #4]             ; 02097334 041097e5
	mov      r2, #0x60                ; 02097338 6020a0e3
	ldr      r1, [r1, #0x1c]          ; 0209733C 1c1091e5
	mov      r0, r8                   ; 02097340 0800a0e1
	str      r2, [sp]                 ; 02097344 00208de5
	ldrsh    r2, [r1, #0xbe]          ; 02097348 fe2bd1e1
	mov      r3, r4                   ; 0209734C 0430a0e1
	lsl      r2, r2, #3               ; 02097350 8221a0e1
	add      r2, r2, #0x30            ; 02097354 302082e2
	add      r2, r2, r5, lsl #4       ; 02097358 052282e0
	str      r2, [sp, #4]             ; 0209735C 04208de5
	ldrsh    r2, [r1, #0xb8]          ; 02097360 f82bd1e1
	ldrsh    fp, [r1, #0xb6]          ; 02097364 f6bbd1e1
	and      r2, r2, #0xff            ; 02097368 ff2002e2
	and      r1, fp, #0xff            ; 0209736C ff100be2
	bl       Sub_020CA7AC             ; 02097370 0dcd00eb
	ldr      r1, [r7, #4]             ; 02097374 041097e5
	add      r0, r5, #0xf             ; 02097378 0f0085e2
	ldr      r3, [r1, #0x1c]          ; 0209737C 1c3091e5
	mov      r2, sb                   ; 02097380 0920a0e1
	stm      sp, {r4, r8}             ; 02097384 10018de8
	add      r0, r3, r0, lsl #2       ; 02097388 000183e0
	ldrsh    r3, [r3, #0xb4]          ; 0209738C f43bd3e1
	mov      r1, #0x2d                ; 02097390 2d10a0e3
	add      r3, r3, #2               ; 02097394 023083e2
	and      r3, r3, #0xff            ; 02097398 ff3003e2
	bl       Sub_020CA7D4             ; 0209739C 0ccd00eb
.loc_020973A0:
	ldr      r0, [r7, #4]             ; 020973A0 040097e5
	ldr      r2, [r0, #0x1c]          ; 020973A4 1c2090e5
	add      r0, r2, r5, lsl #5       ; 020973A8 850282e0
	add      r0, r0, #0x600           ; 020973AC 060c80e2
	ldrsb    r1, [r0, #0xec]          ; 020973B0 dc1ed0e1
	cmp      r1, #0                   ; 020973B4 000051e3
	bge      .loc_020973F8            ; 020973B8 0e0000aa
	add      r0, r5, #3               ; 020973BC 030085e2
	add      r0, r2, r0, lsl #2       ; 020973C0 000182e0
	mov      r1, r4                   ; 020973C4 0410a0e1
	bl       UiObjSetFlag2            ; 020973C8 65cd00eb
	ldr      r1, [r7, #4]             ; 020973CC 041097e5
	add      r0, r5, #9               ; 020973D0 090085e2
	ldr      r2, [r1, #0x1c]          ; 020973D4 1c2091e5
	mov      r1, r4                   ; 020973D8 0410a0e1
	add      r0, r2, r0, lsl #2       ; 020973DC 000182e0
	bl       UiObjSetFlag2            ; 020973E0 5fcd00eb
	ldr      r1, [r7, #4]             ; 020973E4 041097e5
	add      r0, r5, #0xf             ; 020973E8 0f0085e2
	ldr      r2, [r1, #0x1c]          ; 020973EC 1c2091e5
	mov      r1, r4                   ; 020973F0 0410a0e1
	b        .loc_02097108            ; 020973F4 43ffffea
.loc_020973F8:
	cmp      r1, #0x1f                ; 020973F8 1f0051e3
	blt      Sub_02097460             ; 020973FC 170000ba
	add      r0, r5, #3               ; 02097400 030085e2
	add      r0, r2, r0, lsl #2       ; 02097404 000182e0
	mov      r1, r4                   ; 02097408 0410a0e1
	bl       UiObjSetFlag2            ; 0209740C 54cd00eb
	ldr      r1, [r7, #4]             ; 02097410 041097e5
	add      r0, r5, #0xf             ; 02097414 0f0085e2
	ldr      r2, [r1, #0x1c]          ; 02097418 1c2091e5
	mov      r1, r4                   ; 0209741C 0410a0e1
	add      r0, r2, r0, lsl #2       ; 02097420 000182e0
	bl       UiObjSetFlag2            ; 02097424 4ecd00eb
	add      sb, r5, #9               ; 02097428 099085e2
	ldr      r0, [r7, #4]             ; 0209742C 040097e5
	mov      r1, sl                   ; 02097430 0a10a0e1
	ldr      r0, [r0, #0x1c]          ; 02097434 1c0090e5
	add      r0, r0, sb, lsl #2       ; 02097438 090180e0
	bl       UiObjSetFlag2            ; 0209743C 48cd00eb
	ldr      r0, [r7, #4]             ; 02097440 040097e5
	ldr      r1, [r0, #0x1c]          ; 02097444 1c1090e5
	add      r0, r1, sb, lsl #2       ; 02097448 090181e0
	add      r1, r1, r5, lsl #5       ; 0209744C 851281e0
	add      r1, r1, #0x600           ; 02097450 061c81e2
	ldrsb    r1, [r1, #0xec]          ; 02097454 dc1ed1e1
	bl       Sub_020CA930             ; 02097458 34cd00eb
	b        .loc_02097640            ; 0209745C 770000ea


Sub_02097460::
; Contains a loop
; arm at 0x02097460, 0x150 bytes
; calls: Sub_020CA930, UiObjSetFlag2, Sub_020975B0
; called from 1 known site(s)
	.arm
	add      fp, r5, #3               ; 02097460 03b085e2
	add      r0, r2, fp, lsl #2       ; 02097464 0b0182e0
	bl       Sub_020CA930             ; 02097468 30cd00eb
	ldr      r0, [r7, #4]             ; 0209746C 040097e5
	add      sb, r5, #9               ; 02097470 099085e2
	ldr      r1, [r0, #0x1c]          ; 02097474 1c1090e5
	add      r0, r1, sb, lsl #2       ; 02097478 090181e0
	add      r1, r1, r5, lsl #5       ; 0209747C 851281e0
	add      r1, r1, #0x600           ; 02097480 061c81e2
	ldrsb    r1, [r1, #0xed]          ; 02097484 dd1ed1e1
	bl       Sub_020CA930             ; 02097488 28cd00eb
	ldr      r0, [r7, #4]             ; 0209748C 040097e5
	mov      r1, sl                   ; 02097490 0a10a0e1
	ldr      r0, [r0, #0x1c]          ; 02097494 1c0090e5
	add      r0, r0, fp, lsl #2       ; 02097498 0b0180e0
	bl       UiObjSetFlag2            ; 0209749C 30cd00eb
	ldr      r0, [r7, #4]             ; 020974A0 040097e5
	mov      r1, sl                   ; 020974A4 0a10a0e1
	ldr      r0, [r0, #0x1c]          ; 020974A8 1c0090e5
	add      r0, r0, sb, lsl #2       ; 020974AC 090180e0
	bl       UiObjSetFlag2            ; 020974B0 2bcd00eb
	ldr      r1, [r7, #4]             ; 020974B4 041097e5
	add      r0, r5, #0xf             ; 020974B8 0f0085e2
	ldr      r2, [r1, #0x1c]          ; 020974BC 1c2091e5
	mov      r1, sl                   ; 020974C0 0a10a0e1
	b        .loc_02097108            ; 020974C4 0fffffea
.loc_020974C8:
	cmp      r0, #4                   ; 020974C8 040050e3
	bne      .loc_02097514            ; 020974CC 1000001a
	add      r0, r2, r5, lsl #5       ; 020974D0 850282e0
	add      r0, r0, #0x600           ; 020974D4 060c80e2
	ldrsb    r1, [r0, #0xec]          ; 020974D8 dc1ed0e1
	cmp      r1, #0                   ; 020974DC 000051e3
	bge      .loc_020974F4            ; 020974E0 030000aa
	add      r0, r5, #3               ; 020974E4 030085e2
	add      r0, r2, r0, lsl #2       ; 020974E8 000182e0
	mov      r1, sl                   ; 020974EC 0a10a0e1
	b        .loc_0209710C            ; 020974F0 05ffffea
.loc_020974F4:
	add      sb, r5, #3               ; 020974F4 039085e2
.loc_020974F8:
	add      r0, r2, sb, lsl #2       ; 020974F8 090182e0
	bl       Sub_020CA930             ; 020974FC 0bcd00eb
	ldr      r0, [r7, #4]             ; 02097500 040097e5
	mov      r1, sl                   ; 02097504 0a10a0e1
	ldr      r0, [r0, #0x1c]          ; 02097508 1c0090e5
	add      r0, r0, sb, lsl #2       ; 0209750C 090180e0
	b        .loc_0209763C            ; 02097510 490000ea
.loc_02097514:
	cmp      r0, #5                   ; 02097514 050050e3
	bne      .loc_0209753C            ; 02097518 0700001a
	add      r0, r2, r5, lsl #5       ; 0209751C 850282e0
	add      r0, r0, #0x600           ; 02097520 060c80e2
	ldrsb    r1, [r0, #0xec]          ; 02097524 dc1ed0e1
	cmp      r1, r6                   ; 02097528 060051e1
	beq      .loc_02097534            ; 0209752C 0000000a
	b        .loc_020974F4            ; 02097530 efffffea
.loc_02097534:
	add      r0, r5, #3               ; 02097534 030085e2
	b        .loc_02097634            ; 02097538 3d0000ea
.loc_0209753C:
	cmp      r0, #6                   ; 0209753C 060050e3
	bne      .loc_02097640            ; 02097540 3e00001a
	add      sb, r5, #3               ; 02097544 039085e2
	add      r0, r2, sb, lsl #2       ; 02097548 090182e0
	mov      r1, sl                   ; 0209754C 0a10a0e1
	bl       UiObjSetFlag2            ; 02097550 03cd00eb
	ldr      r0, [r7, #4]             ; 02097554 040097e5
	ldr      r1, [r0, #0x1c]          ; 02097558 1c1090e5
	add      r0, r1, sb, lsl #2       ; 0209755C 090181e0
	add      r1, r1, r5, lsl #5       ; 02097560 851281e0
	add      r1, r1, #0x600           ; 02097564 061c81e2
	ldrsb    r1, [r1, #0xec]          ; 02097568 dc1ed1e1
	sub      r1, r1, #0xc             ; 0209756C 0c1041e2
	bl       Sub_020CA930             ; 02097570 eecc00eb
	ldr      r0, [r7, #4]             ; 02097574 040097e5
	ldr      r2, [r0, #0x1c]          ; 02097578 1c2090e5
	add      r0, r2, r5, lsl #5       ; 0209757C 850282e0
	add      r0, r0, #0x600           ; 02097580 060c80e2
	ldrsb    r1, [r0, #0xed]          ; 02097584 dd1ed0e1
	cmp      r1, #0                   ; 02097588 000051e3
	blt      Sub_020975B0             ; 0209758C 070000ba
	add      sb, r5, #9               ; 02097590 099085e2
	add      r0, r2, sb, lsl #2       ; 02097594 090182e0
	bl       Sub_020CA930             ; 02097598 e4cc00eb
	ldr      r0, [r7, #4]             ; 0209759C 040097e5
	mov      r1, sl                   ; 020975A0 0a10a0e1
	ldr      r0, [r0, #0x1c]          ; 020975A4 1c0090e5
	add      r0, r0, sb, lsl #2       ; 020975A8 090180e0
	b        .loc_020975BC            ; 020975AC 020000ea


Sub_020975B0::
; General logic (not yet identified)
; arm at 0x020975B0, 0x4C bytes
; calls: UiObjSetFlag2, Sub_020975FC, Sub_020CA930
; called from 1 known site(s)
	.arm
	add      r0, r5, #9               ; 020975B0 090085e2
	add      r0, r2, r0, lsl #2       ; 020975B4 000182e0
	mov      r1, r4                   ; 020975B8 0410a0e1
.loc_020975BC:
	bl       UiObjSetFlag2            ; 020975BC e8cc00eb
	ldr      r0, [r7, #4]             ; 020975C0 040097e5
	ldr      r2, [r0, #0x1c]          ; 020975C4 1c2090e5
	add      r0, r2, r5, lsl #5       ; 020975C8 850282e0
	add      r0, r0, #0x600           ; 020975CC 060c80e2
	ldrsb    r1, [r0, #0xee]          ; 020975D0 de1ed0e1
	cmp      r1, #0                   ; 020975D4 000051e3
	blt      Sub_020975FC             ; 020975D8 070000ba
	add      sb, r5, #0xf             ; 020975DC 0f9085e2
	add      r0, r2, sb, lsl #2       ; 020975E0 090182e0
	bl       Sub_020CA930             ; 020975E4 d1cc00eb
	ldr      r0, [r7, #4]             ; 020975E8 040097e5
	mov      r1, sl                   ; 020975EC 0a10a0e1
	ldr      r0, [r0, #0x1c]          ; 020975F0 1c0090e5
	add      r0, r0, sb, lsl #2       ; 020975F4 090180e0
	b        .loc_02097608            ; 020975F8 020000ea


Sub_020975FC::
; General logic (not yet identified)
; arm at 0x020975FC, 0x34 bytes
; calls: UiObjSetFlag2, Sub_02097630
; called from 1 known site(s)
	.arm
	add      r0, r5, #0xf             ; 020975FC 0f0085e2
	add      r0, r2, r0, lsl #2       ; 02097600 000182e0
	mov      r1, r4                   ; 02097604 0410a0e1
.loc_02097608:
	bl       UiObjSetFlag2            ; 02097608 d5cc00eb
	ldr      r0, [r7, #4]             ; 0209760C 040097e5
	ldr      r2, [r0, #0x1c]          ; 02097610 1c2090e5
	add      r0, r2, r5, lsl #5       ; 02097614 850282e0
	add      r0, r0, #0x600           ; 02097618 060c80e2
	ldrsb    r1, [r0, #0xef]          ; 0209761C df1ed0e1
	cmp      r1, #0                   ; 02097620 000051e3
	blt      Sub_02097630             ; 02097624 010000ba
	add      sb, r5, #0x15            ; 02097628 159085e2
	b        .loc_020974F8            ; 0209762C b1ffffea


Sub_02097630::
; General logic (not yet identified)
; arm at 0x02097630, 0x90 bytes
; calls: UiObjSetFlag2, Sub_020CA930
; called from 1 known site(s)
	.arm
	add      r0, r5, #0x15            ; 02097630 150085e2
.loc_02097634:
	add      r0, r2, r0, lsl #2       ; 02097634 000182e0
	mov      r1, r4                   ; 02097638 0410a0e1
.loc_0209763C:
	bl       UiObjSetFlag2            ; 0209763C c8cc00eb
.loc_02097640:
	ldr      r0, [r7, #4]             ; 02097640 040097e5
	ldr      r1, [r0, #0x1c]          ; 02097644 1c1090e5
	ldr      r0, [r1, #0xc8]          ; 02097648 c80091e5
	tst      r0, #0x800               ; 0209764C 020b10e3
	beq      .loc_020976A8            ; 02097650 1400000a
	add      r0, r1, r5, lsl #5       ; 02097654 850281e0
	add      r0, r0, #0x600           ; 02097658 060c80e2
	ldrsb    r0, [r0, #0xee]          ; 0209765C de0ed0e1
	cmp      r0, #0                   ; 02097660 000050e3
	bge      .loc_0209767C            ; 02097664 040000aa
	add      r0, r5, #0x15            ; 02097668 150085e2
	add      r0, r1, r0, lsl #2       ; 0209766C 000181e0
	mov      r1, r4                   ; 02097670 0410a0e1
	bl       UiObjSetFlag2            ; 02097674 bacc00eb
	b        .loc_020976A8            ; 02097678 0a0000ea
.loc_0209767C:
	add      sb, r5, #0x15            ; 0209767C 159085e2
	add      r0, r1, sb, lsl #2       ; 02097680 090181e0
	mov      r1, sl                   ; 02097684 0a10a0e1
	bl       UiObjSetFlag2            ; 02097688 b5cc00eb
	ldr      r0, [r7, #4]             ; 0209768C 040097e5
	ldr      r1, [r0, #0x1c]          ; 02097690 1c1090e5
	add      r0, r1, sb, lsl #2       ; 02097694 090181e0
	add      r1, r1, r5, lsl #5       ; 02097698 851281e0
	add      r1, r1, #0x600           ; 0209769C 061c81e2
	ldrsb    r1, [r1, #0xee]          ; 020976A0 de1ed1e1
	bl       Sub_020CA930             ; 020976A4 a1cc00eb
.loc_020976A8:
	add      r0, r5, #1               ; 020976A8 010085e2
	lsl      r1, r0, #0x10            ; 020976AC 0018a0e1
	ldr      r0, [sp, #8]             ; 020976B0 08009de5
	asr      r5, r1, #0x10            ; 020976B4 4158a0e1
	cmp      r0, r1, asr #16          ; 020976B8 410850e1
	bgt      .loc_020970A8            ; 020976BC 79feffca


Sub_020976C0::
; Leaf function (calls nothing)
; arm at 0x020976C0, 0x4C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #-0xf04]        ; 020976C0 040f1fe5
	mov      r1, #0                   ; 020976C4 0010a0e3
	ldr      r2, [r0, #4]             ; 020976C8 042090e5
	ldr      r3, [r2, #0x1c]          ; 020976CC 1c3092e5
	ldrsh    r2, [r3, #0xba]          ; 020976D0 fa2bd3e1
	cmp      r2, #0                   ; 020976D4 000052e3
	strheq   r1, [r3, #0xc2]          ; 020976D8 b21cc301
	ldreq    r0, [r0, #4]             ; 020976DC 04009005
	ldreq    r0, [r0, #0x1c]          ; 020976E0 1c009005
	strheq   r1, [r0, #0xc0]          ; 020976E4 b01cc001
	add      sp, sp, #0xa0            ; 020976E8 a0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020976EC f88fbde8
	.word    0x02152980          ; 020976F0
	.word    0x02152984          ; 020976F4
	.word    0x02152990          ; 020976F8
	.word    0x0215299C          ; 020976FC
	.word    0x021529A4          ; 02097700
	.word    0x021529B0          ; 02097704
	.word    0x021529C0          ; 02097708


Sub_0209770C::
; General logic (not yet identified)
; arm at 0x0209770C, 0x8 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0209770C f8402de9
	mov      r5, #0                   ; 02097710 0050a0e3


Sub_02097714::
; Leaf function (calls nothing)
; arm at 0x02097714, 0x4C bytes
; called from 1 known site(s)
	.arm
	ldr      r4, [pc, #0x114]         ; 02097714 14419fe5
	; ptr 0x02152960
	ldr      r0, [pc, #0x114]         ; 02097718 14019fe5
	ldr      r1, [r4, #4]             ; 0209771C 041094e5
	ldr      r1, [r1, #0x1c]          ; 02097720 1c1091e5
	ldr      r2, [r1, #0xac]          ; 02097724 ac2091e5
	ldr      r1, [r1, #0xa8]          ; 02097728 a81091e5
	add      r1, r2, r1, lsl #2       ; 0209772C 011182e0
	ldr      r0, [r0, r1, lsl #2]     ; 02097730 010190e7
	blx      r0                       ; 02097734 30ff2fe1
	ldr      r1, [r4, #4]             ; 02097738 041094e5
	mov      ip, #0                   ; 0209773C 00c0a0e3
	ldr      r2, [r1, #0x1c]          ; 02097740 1c2091e5
	add      r1, r2, #0x700           ; 02097744 071c82e2
	ldrsh    r1, [r1, #0xbc]          ; 02097748 fc1bd1e1
	ldrsh    r3, [r2, #0xbe]          ; 0209774C fe3bd2e1
	add      r1, r1, #1               ; 02097750 011081e2
	lsl      r1, r1, #0x10            ; 02097754 0118a0e1
	asr      r2, r1, #0x10            ; 02097758 4128a0e1
	mov      r1, ip                   ; 0209775C 0c10a0e1


Sub_02097760::
; General logic (not yet identified)
; arm at 0x02097760, 0x64 bytes
; calls: Sub_020977C4
; called from 1 known site(s)
	.arm
	cmp      r2, #0                   ; 02097760 000052e3
	blt      Sub_020977C4             ; 02097764 160000ba
	cmp      r2, #0x1f                ; 02097768 1f0052e3
	bgt      Sub_020977C4             ; 0209776C 140000ca
	ldr      r6, [r4, #4]             ; 02097770 046094e5
	ldr      r7, [r6, #0x1c]          ; 02097774 1c7096e5
	ldrsh    r6, [r7, #0xbe]          ; 02097778 fe6bd7e1
	cmp      r3, r6                   ; 0209777C 060053e1
	blt      Sub_020977C4             ; 02097780 0f0000ba
	add      r6, r6, #0x10            ; 02097784 106086e2
	cmp      r3, r6                   ; 02097788 060053e1
	bgt      Sub_020977C4             ; 0209778C 0c0000ca
	add      lr, r7, #0x700           ; 02097790 07ec87e2
	ldrsh    r6, [lr, #0xc0]          ; 02097794 f06cdee1
	cmp      r6, #0                   ; 02097798 000056e3
	addne    r6, r2, r3, lsl #5       ; 0209779C 83628210
	lslne    r6, r6, #1               ; 020977A0 8660a011
	strhne   r1, [r0, r6]             ; 020977A4 b6108011
	bne      Sub_020977C4             ; 020977A8 0500001a
	add      lr, r2, r3, lsl #5       ; 020977AC 83e282e0
	lsl      r6, lr, #1               ; 020977B0 8e60a0e1
	ldrh     r7, [r0, r6]             ; 020977B4 b67090e1
	add      r6, r0, lr, lsl #1       ; 020977B8 8e6080e0
	add      lr, r6, #0x800           ; 020977BC 02eb86e2
	strh     r7, [lr]                 ; 020977C0 b070cee1


Sub_020977C4::
; General logic (not yet identified)
; arm at 0x020977C4, 0x74 bytes
; calls: Sub_02097760, Sub_02097714
; called from 1 known site(s)
	.arm
	add      ip, ip, #1               ; 020977C4 01c08ce2
	add      r6, r3, #1               ; 020977C8 016083e2
	sub      lr, r2, #1               ; 020977CC 01e042e2
	lsl      r3, ip, #0x10            ; 020977D0 0c38a0e1
	lsl      r2, r6, #0x10            ; 020977D4 0628a0e1
	lsl      lr, lr, #0x10            ; 020977D8 0ee8a0e1
	asr      ip, r3, #0x10            ; 020977DC 43c8a0e1
	cmp      ip, #0x20                ; 020977E0 20005ce3
	asr      r3, r2, #0x10            ; 020977E4 4238a0e1
	asr      r2, lr, #0x10            ; 020977E8 4e28a0e1
	blt      Sub_02097760             ; 020977EC dbffffba
	ldr      r0, [pc, #0x38]          ; 020977F0 38009fe5
	ldr      r0, [r0, #4]             ; 020977F4 040090e5
	ldr      r0, [r0, #0x1c]          ; 020977F8 1c0090e5
	add      r0, r0, #0x700           ; 020977FC 070c80e2
	ldrsh    r1, [r0, #0xc0]          ; 02097800 f01cd0e1
	cmp      r1, #0                   ; 02097804 000051e3
	ldrsh    r1, [r0, #0xbc]          ; 02097808 fc1bd0e1
	addeq    r1, r1, #1               ; 0209780C 01108102
	subne    r1, r1, #1               ; 02097810 01104112
	strh     r1, [r0, #0xbc]          ; 02097814 bc1bc0e1
	add      r0, r5, #1               ; 02097818 010085e2
	lsl      r0, r0, #0x10            ; 0209781C 0008a0e1
	asr      r5, r0, #0x10            ; 02097820 4058a0e1
	cmp      r5, #2                   ; 02097824 020055e3
	blt      Sub_02097714             ; 02097828 b9ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 0209782C f880bde8
	.word    0x0223275C          ; 02097830
	.word    0x02152960          ; 02097834


Sub_02097838::
; General logic (not yet identified)
; arm at 0x02097838, 0xF0 bytes
; calls: Thunk_0207B3A0, Thunk_0207B390, TouchGetX, TouchGetY, Sub_02097928
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02097838 f0412de9
	ldrsh    r4, [sp, #0x1c]          ; 0209783C fc41dde1
	mov      r8, r0                   ; 02097840 0080a0e1
	mov      r7, r1                   ; 02097844 0170a0e1
	mov      r6, r2                   ; 02097848 0260a0e1
	mov      r5, r3                   ; 0209784C 0350a0e1
	cmp      r4, #0                   ; 02097850 000054e3
	mov      r4, #0                   ; 02097854 0040a0e3
	beq      .loc_02097870            ; 02097858 0400000a
	bl       Thunk_0207B3A0           ; 0209785C cf8effeb
	cmp      r0, #0                   ; 02097860 000050e3
	addne    r0, r4, #1               ; 02097864 01008412
	lslne    r0, r0, #0x10            ; 02097868 0008a011
	asrne    r4, r0, #0x10            ; 0209786C 4048a011
.loc_02097870:
	ldrsh    r0, [sp, #0x1c]          ; 02097870 fc01dde1
	cmp      r0, #0                   ; 02097874 000050e3
	bne      .loc_02097890            ; 02097878 0400001a
	bl       Thunk_0207B390           ; 0209787C c38effeb
	cmp      r0, #0                   ; 02097880 000050e3
	addne    r0, r4, #1               ; 02097884 01008412
	lslne    r0, r0, #0x10            ; 02097888 0008a011
	asrne    r4, r0, #0x10            ; 0209788C 4048a011
.loc_02097890:
	cmp      r4, #0                   ; 02097890 000054e3
	beq      Sub_02097928             ; 02097894 2300000a
	bl       TouchGetX                ; 02097898 c48effeb
	lsl      r0, r0, #0x10            ; 0209789C 0008a0e1
	asr      r4, r0, #0x10            ; 020978A0 4048a0e1
	bl       TouchGetY                ; 020978A4 c58effeb
	ldrsh    r1, [sp, #0x18]          ; 020978A8 f811dde1
	lsl      r0, r0, #0x10            ; 020978AC 0008a0e1
	asr      r0, r0, #0x10            ; 020978B0 4008a0e1
	cmp      r1, #0                   ; 020978B4 000051e3
	bne      .loc_020978FC            ; 020978B8 0f00001a
	add      r1, r6, r6, lsr #31      ; 020978BC a61f86e0
	sub      r2, r8, r1, asr #1       ; 020978C0 c12048e0
	cmp      r4, r2                   ; 020978C4 020054e1
	blt      Sub_02097928             ; 020978C8 160000ba
	add      r1, r8, r1, asr #1       ; 020978CC c11088e0
	cmp      r4, r1                   ; 020978D0 010054e1
	bge      Sub_02097928             ; 020978D4 130000aa
	add      r1, r5, r5, lsr #31      ; 020978D8 a51f85e0
	sub      r2, r7, r1, asr #1       ; 020978DC c12047e0
	cmp      r0, r2                   ; 020978E0 020050e1
	blt      Sub_02097928             ; 020978E4 0f0000ba
	add      r1, r7, r1, asr #1       ; 020978E8 c11087e0
	cmp      r0, r1                   ; 020978EC 010050e1
	bge      Sub_02097928             ; 020978F0 0c0000aa
	mov      r0, #1                   ; 020978F4 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 020978F8 f081bde8
.loc_020978FC:
	cmp      r4, r8                   ; 020978FC 080054e1
	blt      Sub_02097928             ; 02097900 080000ba
	add      r1, r8, r6               ; 02097904 061088e0
	cmp      r4, r1                   ; 02097908 010054e1
	bge      Sub_02097928             ; 0209790C 050000aa
	cmp      r0, r7                   ; 02097910 070050e1
	blt      Sub_02097928             ; 02097914 030000ba
	add      r1, r7, r5               ; 02097918 051087e0
	cmp      r0, r1                   ; 0209791C 010050e1
	movlt    r0, #1                   ; 02097920 0100a0b3
	poplt    {r4, r5, r6, r7, r8, pc} ; 02097924 f081bdb8


Sub_02097928::
; General logic (not yet identified)
; arm at 0x02097928, 0x8 bytes
; called from 1 known site(s)
	.arm
	mov      r0, #0                   ; 02097928 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0209792C f081bde8


ScriptSub_02097930::
; General logic (not yet identified)
; arm at 0x02097930, 0x4 bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02097930 0f002de9


Sub_02097934::
; Uses multiply instructions
; arm at 0x02097934, 0xF0 bytes
; calls: MathSdivSoft, Sub_02097A24
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02097934 f84f2de9
	sub      sp, sp, #8               ; 02097938 08d04de2
	mov      sl, r0                   ; 0209793C 00a0a0e1
	mul      r0, sl, sl               ; 02097940 9a0a00e0
	str      r0, [sp]                 ; 02097944 00008de5
	ldr      r0, [sp, #0x3c]          ; 02097948 3c009de5
	ldr      r4, [sp, #0x34]          ; 0209794C 34409de5
	ldr      sb, [sp, #0x4c]          ; 02097950 4c909de5
	lsl      r6, r0, #0x10            ; 02097954 0068a0e1
	lsl      r0, r6, #1               ; 02097958 8600a0e1
	rsb      r0, r0, #0               ; 0209795C 000060e2
	ldr      r5, [sp, #0x38]          ; 02097960 38509de5
	str      r4, [sb, #0x20]          ; 02097964 204089e5
	ldr      r2, [sp, #0x44]          ; 02097968 44209de5
	str      r5, [sb, #0x24]          ; 0209796C 245089e5
	add      r0, r0, r4, lsl #16      ; 02097970 040880e0
	ldr      r8, [sp, #0x48]          ; 02097974 48809de5
	str      r2, [sb, #0x28]          ; 02097978 282089e5
	add      r0, r0, r2, lsl #16      ; 0209797C 020880e0
	lsl      r2, r5, #0x10            ; 02097980 0528a0e1
	ldr      r3, [sp, #0x40]          ; 02097984 40309de5
	ldr      r1, [sp]                 ; 02097988 00109de5
	str      r8, [sb, #0x2c]          ; 0209798C 2c8089e5
	lsl      r7, r4, #0x10            ; 02097990 0478a0e1
	str      r7, [sb, #8]             ; 02097994 087089e5
	str      r2, [sp, #4]             ; 02097998 04208de5
	lsl      r7, r3, #0x10            ; 0209799C 0378a0e1
	bl       MathSdivSoft             ; 020979A0 7031feeb
	add      r1, sl, sl, lsr #31      ; 020979A4 aa1f8ae0
	asr      fp, r1, #1               ; 020979A8 c1b0a0e1
	str      r0, [sb, #0x18]          ; 020979AC 180089e5
	mov      r1, fp                   ; 020979B0 0b10a0e1
	sub      r0, r6, r4, lsl #16      ; 020979B4 040846e0
	bl       MathSdivSoft             ; 020979B8 6a31feeb
	ldr      r2, [sb, #0x18]          ; 020979BC 182099e5
	ldr      r1, [sp]                 ; 020979C0 00109de5
	sub      r0, r0, r2               ; 020979C4 020040e0
	str      r0, [sb, #0x10]          ; 020979C8 100089e5
	ldr      r0, [sp, #4]             ; 020979CC 04009de5
	lsl      r2, r7, #1               ; 020979D0 8720a0e1
	str      r0, [sb, #0xc]           ; 020979D4 0c0089e5
	rsb      r0, r2, #0               ; 020979D8 000062e2
	add      r0, r0, r5, lsl #16      ; 020979DC 050880e0
	add      r0, r0, r8, lsl #16      ; 020979E0 080880e0
	bl       MathSdivSoft             ; 020979E4 5f31feeb
	str      r0, [sb, #0x1c]          ; 020979E8 1c0089e5
	mov      r1, fp                   ; 020979EC 0b10a0e1
	sub      r0, r7, r5, lsl #16      ; 020979F0 050847e0
	bl       MathSdivSoft             ; 020979F4 5b31feeb
	ldr      r2, [sb, #0x1c]          ; 020979F8 1c2099e5
	mov      r1, #0                   ; 020979FC 0010a0e3
	sub      r0, r0, r2               ; 02097A00 020040e0
	str      r0, [sb, #0x14]          ; 02097A04 140089e5
	mov      r0, sb                   ; 02097A08 0900a0e1
	stm      sb, {r1, sl}             ; 02097A0C 020489e8
	bl       Sub_02097A24             ; 02097A10 030000eb
	add      sp, sp, #8               ; 02097A14 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02097A18 f84fbde8
	add      sp, sp, #0x10            ; 02097A1C 10d08de2
	bx       lr                       ; 02097A20 1eff2fe1


Sub_02097A24::
; General logic (not yet identified)
; arm at 0x02097A24, 0x2C bytes
; calls: Sub_02097A50
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02097A24 38402de9
	ldr      r2, [r0]                 ; 02097A28 002090e5
	ldr      r1, [r0, #4]             ; 02097A2C 041090e5
	cmp      r2, r1                   ; 02097A30 010052e1
	blt      Sub_02097A50             ; 02097A34 050000ba
	ldr      r2, [r0, #0x28]          ; 02097A38 282090e5
	ldr      r1, [r0, #0x2c]          ; 02097A3C 2c1090e5
	str      r2, [r0, #0x20]          ; 02097A40 202080e5
	str      r1, [r0, #0x24]          ; 02097A44 241080e5
	mov      r0, #0                   ; 02097A48 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02097A4C 3880bde8


Sub_02097A50::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02097A50, 0x60 bytes
; called from 1 known site(s)
	.arm
	ldr      r4, [r0, #0x10]          ; 02097A50 104090e5
	ldr      r1, [r0, #0x18]          ; 02097A54 181090e5
	ldr      ip, [r0, #0x14]          ; 02097A58 14c090e5
	ldr      r3, [r0, #0x1c]          ; 02097A5C 1c3090e5
	add      r1, r4, r1               ; 02097A60 011084e0
	ldr      lr, [r0, #8]             ; 02097A64 08e090e5
	add      r4, ip, r3               ; 02097A68 03408ce0
	ldr      r3, [r0, #0xc]           ; 02097A6C 0c3090e5
	mla      r5, r1, r2, lr           ; 02097A70 91e225e0
	mla      lr, r4, r2, r3           ; 02097A74 94322ee0
	asr      r3, r5, #0xf             ; 02097A78 c537a0e1
	asr      ip, lr, #0xf             ; 02097A7C cec7a0e1
	add      r3, r5, r3, lsr #16      ; 02097A80 233885e0
	add      ip, lr, ip, lsr #16      ; 02097A84 2cc88ee0
	asr      r5, r3, #0x10            ; 02097A88 4358a0e1
	asr      r3, ip, #0x10            ; 02097A8C 4c38a0e1
	add      r2, r2, #1               ; 02097A90 012082e2
	str      r1, [r0, #0x10]          ; 02097A94 101080e5
	str      r5, [r0, #0x20]          ; 02097A98 205080e5
	str      r4, [r0, #0x14]          ; 02097A9C 144080e5
	str      r3, [r0, #0x24]          ; 02097AA0 243080e5
	str      r2, [r0]                 ; 02097AA4 002080e5
	mov      r0, #1                   ; 02097AA8 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02097AAC 3880bde8


ScriptSub_02097AB0::
; General logic (not yet identified)
; arm at 0x02097AB0, 0x50 bytes
; calls: HeapAlloc, AllocCountInc, Sub_02007EA8, ScriptSub_02097B30
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02097AB0 f0412de9
	ldr      r3, [pc, #0x94]          ; 02097AB4 94309fe5
	mov      r6, r1                   ; 02097AB8 0160a0e1
	mov      r7, r0                   ; 02097ABC 0070a0e1
	lsl      r8, r6, #1               ; 02097AC0 8680a0e1
	mov      r5, r2                   ; 02097AC4 0250a0e1
	ldr      r0, [r3]                 ; 02097AC8 000093e5
	mov      r1, r8                   ; 02097ACC 0810a0e1
	mov      r2, #4                   ; 02097AD0 0420a0e3
	bl       HeapAlloc                ; 02097AD4 fc42feeb
	movs     r4, r0                   ; 02097AD8 0040b0e1
	beq      .loc_02097AE4            ; 02097ADC 0000000a
	bl       AllocCountInc            ; 02097AE0 8c89ffeb
.loc_02097AE4:
	mov      r0, r7                   ; 02097AE4 0700a0e1
	mov      r1, r4                   ; 02097AE8 0410a0e1
	mov      r2, r8                   ; 02097AEC 0820a0e1
	bl       Sub_02007EA8             ; 02097AF0 ecc0fdeb
	cmp      r6, #0                   ; 02097AF4 000056e3
	mov      r2, #0                   ; 02097AF8 0020a0e3
	ble      ScriptSub_02097B30       ; 02097AFC 0b0000da


Sub_02097B00::
; General logic (not yet identified)
; arm at 0x02097B00, 0x30 bytes
; calls: Sub_02097B00
; called from 1 known site(s)
	.arm
	adds     r3, r2, r5               ; 02097B00 053092e0
	addmi    r3, r3, r6               ; 02097B04 06308340
	bmi      .loc_02097B14            ; 02097B08 0100004a
	cmp      r3, r6                   ; 02097B0C 060053e1
	subge    r3, r3, r6               ; 02097B10 063043a0
.loc_02097B14:
	lsl      r0, r2, #1               ; 02097B14 8200a0e1
	ldrsh    r1, [r4, r0]             ; 02097B18 f01094e1
	lsl      r0, r3, #1               ; 02097B1C 8300a0e1
	add      r2, r2, #1               ; 02097B20 012082e2
	strh     r1, [r7, r0]             ; 02097B24 b01087e1
	cmp      r2, r6                   ; 02097B28 060052e1
	blt      Sub_02097B00             ; 02097B2C f3ffffba


ScriptSub_02097B30::
; General logic (not yet identified)
; arm at 0x02097B30, 0x24 bytes
; calls: AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	cmp      r4, #0                   ; 02097B30 000054e3
	beq      .loc_02097B3C            ; 02097B34 0000000a
	bl       AllocCountDec            ; 02097B38 7c89ffeb
.loc_02097B3C:
	ldr      r0, [pc, #0xc]           ; 02097B3C 0c009fe5
	mov      r1, r4                   ; 02097B40 0410a0e1
	ldr      r0, [r0]                 ; 02097B44 000090e5
	bl       HeapFree                 ; 02097B48 eb42feeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02097B4C f081bde8
	.word    0x02173614          ; 02097B50


Sub_02097B54::
; Uses multiply instructions
; arm at 0x02097B54, 0xCC bytes
; calls: TaskCreate, HeapAlloc, AllocCountInc, Sub_02097C40
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02097B54 f0472de9
	mov      r5, r1                   ; 02097B58 0150a0e1
	cmp      r5, #0x40                ; 02097B5C 400055e3
	mov      r6, r0                   ; 02097B60 0060a0e1
	mov      r4, r2                   ; 02097B64 0240a0e1
	mov      sb, r3                   ; 02097B68 0390a0e1
	ldr      sl, [sp, #0x20]          ; 02097B6C 20a09de5
	mov      r7, #0                   ; 02097B70 0070a0e3
	movge    r5, #0x40                ; 02097B74 4050a0a3
	bge      .loc_02097B84            ; 02097B78 010000aa
	cmp      r5, #1                   ; 02097B7C 010055e3
	movle    r5, #1                   ; 02097B80 0150a0d3
.loc_02097B84:
	; func pointer
	ldr      r0, [pc, #0x124]         ; 02097B84 24019fe5
	mov      r1, #0x200               ; 02097B88 021ca0e3
	bl       TaskCreate               ; 02097B8C 2685ffeb
	mov      r8, r0                   ; 02097B90 0080a0e1
	; func pointer
	ldr      r1, [pc, #0x118]         ; 02097B94 18119fe5
	sub      r0, r7, #1               ; 02097B98 010047e2
	str      r1, [r8, #0x10]          ; 02097B9C 101088e5
	str      r7, [r8, #0x24]          ; 02097BA0 247088e5
	str      r0, [r8, #0x28]          ; 02097BA4 280088e5
	ldr      r0, [pc, #0x108]         ; 02097BA8 08019fe5
	str      r7, [r8, #0x2c]          ; 02097BAC 2c7088e5
	str      r0, [r8, #0x1c]          ; 02097BB0 1c0088e5
	str      r6, [r8, #0x20]          ; 02097BB4 206088e5
	str      sb, [r8, #0x30]          ; 02097BB8 309088e5
	ldr      r0, [pc, #0xf8]          ; 02097BBC f8009fe5
	str      r5, [r8, #0x34]          ; 02097BC0 345088e5
	ldr      r0, [r0]                 ; 02097BC4 000090e5
	lsl      r1, r5, #2               ; 02097BC8 0511a0e1
	mov      r2, #4                   ; 02097BCC 0420a0e3
	bl       HeapAlloc                ; 02097BD0 bd42feeb
	movs     sb, r0                   ; 02097BD4 0090b0e1
	beq      .loc_02097BE0            ; 02097BD8 0000000a
	bl       AllocCountInc            ; 02097BDC 4d89ffeb
.loc_02097BE0:
	mov      r0, #0x18                ; 02097BE0 1800a0e3
	mul      r1, r5, r0               ; 02097BE4 950001e0
	ldr      r0, [pc, #0xcc]          ; 02097BE8 cc009fe5
	str      sb, [r8, #0x3c]          ; 02097BEC 3c9088e5
	ldr      r0, [r0]                 ; 02097BF0 000090e5
	mov      r2, #4                   ; 02097BF4 0420a0e3
	bl       HeapAlloc                ; 02097BF8 b342feeb
	movs     sb, r0                   ; 02097BFC 0090b0e1
	beq      .loc_02097C08            ; 02097C00 0000000a
	bl       AllocCountInc            ; 02097C04 4389ffeb
.loc_02097C08:
	str      sb, [r8, #0x38]          ; 02097C08 389088e5
	cmp      r5, #0                   ; 02097C0C 000055e3
	mov      sb, #0                   ; 02097C10 0090a0e3
	ble      Sub_02097C40             ; 02097C14 090000da
	mvn      r2, #0                   ; 02097C18 0020e0e3
	mov      r0, #0x18                ; 02097C1C 1800a0e3


Sub_02097C20::
; Uses multiply instructions
; arm at 0x02097C20, 0x20 bytes
; calls: Sub_02097C20
; called from 1 known site(s)
	.arm
	mul      r1, sb, r0               ; 02097C20 990001e0
	ldr      r3, [r8, #0x38]          ; 02097C24 383098e5
	str      r7, [r3, r1]             ; 02097C28 017083e7
	ldr      r1, [r8, #0x3c]          ; 02097C2C 3c1098e5
	str      r2, [r1, sb, lsl #2]     ; 02097C30 092181e7
	add      sb, sb, #1               ; 02097C34 019089e2
	cmp      sb, r5                   ; 02097C38 050059e1
	blt      Sub_02097C20             ; 02097C3C f7ffffba


Sub_02097C40::
; General logic (not yet identified)
; arm at 0x02097C40, 0x80 bytes
; calls: MiCpuFill8, Sub_0207B3F0
; called from 1 known site(s)
	.arm
	mov      r1, #0                   ; 02097C40 0010a0e3
	str      r1, [r8, #0x40]          ; 02097C44 401088e5
	lsl      r0, r4, #0x10            ; 02097C48 0408a0e1
	str      r1, [r8, #0x44]          ; 02097C4C 441088e5
	sub      r1, r1, #1               ; 02097C50 011041e2
	str      r1, [r8, #0x48]          ; 02097C54 481088e5
	asr      r0, r0, #0x10            ; 02097C58 4008a0e1
	str      r0, [r8, #0x4c]          ; 02097C5C 4c0088e5
	str      r1, [r8, #0x54]          ; 02097C60 541088e5
	str      r1, [r8, #0x50]          ; 02097C64 501088e5
	str      r1, [r8, #0x58]          ; 02097C68 581088e5
	str      sl, [r8, #0x6c]          ; 02097C6C 6ca088e5
	ldr      r0, [r8, #0x14]          ; 02097C70 140098e5
	tst      r6, #0x200               ; 02097C74 020c16e3
	str      r0, [r8, #0x70]          ; 02097C78 700088e5
	ldrne    r0, [r8, #0x40]          ; 02097C7C 40009815
	mov      r1, #0                   ; 02097C80 0010a0e3
	orrne    r0, r0, #1               ; 02097C84 01008013
	strne    r0, [r8, #0x40]          ; 02097C88 40008815
	cmp      sl, #0                   ; 02097C8C 00005ae3
	mvnne    r0, #0                   ; 02097C90 0000e013
	strne    r0, [sl]                 ; 02097C94 00008a15
	add      r0, r8, #0x5c            ; 02097C98 5c0088e2
	mov      r2, #0x10                ; 02097C9C 1020a0e3
	bl       MiCpuFill8               ; 02097CA0 b8c0fdeb
	bl       Sub_0207B3F0             ; 02097CA4 d18dffeb
	ldr      r0, [r8, #0x14]          ; 02097CA8 140098e5
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02097CAC f087bde8
	; func pointer -> Sub_02097CC0
	.word    0x02097CC0          ; 02097CB0
	; func pointer -> Sub_02097DDC
	.word    0x02097DDC          ; 02097CB4
	.word    0x53454C54          ; 02097CB8
	.word    0x02173614          ; 02097CBC


Sub_02097CC0::
; General logic (not yet identified)
; arm at 0x02097CC0, 0x11C bytes
; calls: TaskGetCurrent, Thunk_0207A3C0, Thunk_0207B370, Sub_0209891C, Sub_02097E30, Sub_0208C1D4, Sub_0208C3C0, Sub_02079118
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02097CC0 10402de9
	bl       TaskGetCurrent           ; 02097CC4 1d85ffeb
	mov      r4, r0                   ; 02097CC8 0040a0e1
	ldr      r0, [r4, #0x2c]          ; 02097CCC 2c0094e5
	cmp      r0, #0                   ; 02097CD0 000050e3
	subgt    r0, r0, #1               ; 02097CD4 010040c2
	strgt    r0, [r4, #0x2c]          ; 02097CD8 2c0084c5
	popgt    {r4, pc}                 ; 02097CDC 1080bdc8
	ldr      r1, [r4, #0x28]          ; 02097CE0 281094e5
	mvn      r0, #0                   ; 02097CE4 0000e0e3
	cmp      r1, r0                   ; 02097CE8 000051e1
	strne    r1, [r4, #0x24]          ; 02097CEC 24108415
	strne    r0, [r4, #0x28]          ; 02097CF0 28008415
	ldr      r2, [r4, #0x24]          ; 02097CF4 242094e5
	cmp      r2, #0xc8                ; 02097CF8 c80052e3
	bgt      .loc_02097D10            ; 02097CFC 030000ca
	bge      .loc_02097D58            ; 02097D00 140000aa
	cmp      r2, #0                   ; 02097D04 000052e3
	beq      .loc_02097D38            ; 02097D08 0a00000a
	pop      {r4, pc}                 ; 02097D0C 1080bde8
.loc_02097D10:
	ldr      r1, [pc, #0xc0]          ; 02097D10 c0109fe5
	cmp      r2, r1                   ; 02097D14 010052e1
	popgt    {r4, pc}                 ; 02097D18 1080bdc8
	sub      r0, r1, #1               ; 02097D1C 010041e2
	cmp      r2, r0                   ; 02097D20 000052e1
	poplt    {r4, pc}                 ; 02097D24 1080bdb8
	beq      .loc_02097DB0            ; 02097D28 2000000a
	cmp      r2, r1                   ; 02097D2C 010052e1
	beq      .loc_02097DBC            ; 02097D30 2100000a
	pop      {r4, pc}                 ; 02097D34 1080bde8
.loc_02097D38:
	bl       Thunk_0207A3C0           ; 02097D38 a089ffeb
	cmp      r0, #0                   ; 02097D3C 000050e3
	popne    {r4, pc}                 ; 02097D40 1080bd18
	bl       Thunk_0207B370           ; 02097D44 898dffeb
	cmp      r0, #0                   ; 02097D48 000050e3
	moveq    r0, #0xc8                ; 02097D4C c800a003
	streq    r0, [r4, #0x28]          ; 02097D50 28008405
	pop      {r4, pc}                 ; 02097D54 1080bde8
.loc_02097D58:
	ldr      r0, [r4, #0x54]          ; 02097D58 540094e5
	cmn      r0, #1                   ; 02097D5C 010070e3
	bne      .loc_02097D70            ; 02097D60 0200001a
	ldr      r0, [r4, #0x70]          ; 02097D64 700094e5
	bl       Sub_0209891C             ; 02097D68 eb0200eb
	str      r0, [r4, #0x54]          ; 02097D6C 540084e5
.loc_02097D70:
	mov      r0, r4                   ; 02097D70 0400a0e1
	bl       Sub_02097E30             ; 02097D74 2d0000eb
	ldr      r1, [r4, #0x30]          ; 02097D78 301094e5
	cmp      r1, #0                   ; 02097D7C 000051e3
	beq      .loc_02097D8C            ; 02097D80 0100000a
	add      r0, r4, #0x40            ; 02097D84 400084e2
	blx      r1                       ; 02097D88 31ff2fe1
.loc_02097D8C:
	ldr      r0, [r4, #0x20]          ; 02097D8C 200094e5
	tst      r0, #0x100               ; 02097D90 010c10e3
	popeq    {r4, pc}                 ; 02097D94 1080bd08
	mov      r0, #0                   ; 02097D98 0000a0e3
	bl       Sub_0208C1D4             ; 02097D9C 0cd1ffeb
	ldr      r0, [r4, #0x20]          ; 02097DA0 200094e5
	bic      r0, r0, #0x100           ; 02097DA4 010cc0e3
	str      r0, [r4, #0x20]          ; 02097DA8 200084e5
	pop      {r4, pc}                 ; 02097DAC 1080bde8
.loc_02097DB0:
	mvn      r0, #0                   ; 02097DB0 0000e0e3
	str      r0, [r4, #0x50]          ; 02097DB4 500084e5
	pop      {r4, pc}                 ; 02097DB8 1080bde8
.loc_02097DBC:
	mvn      r0, #0                   ; 02097DBC 0000e0e3
	bl       Sub_0208C3C0             ; 02097DC0 7ed1ffeb
	cmp      r0, #0                   ; 02097DC4 000050e3
	popne    {r4, pc}                 ; 02097DC8 1080bd18
	mov      r0, r4                   ; 02097DCC 0400a0e1
	bl       Sub_02079118             ; 02097DD0 d084ffeb
	pop      {r4, pc}                 ; 02097DD4 1080bde8
	.word    0x00002710          ; 02097DD8


Sub_02097DDC::
; General logic (not yet identified)
; arm at 0x02097DDC, 0x54 bytes
; calls: TaskGetCurrent, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02097DDC 38402de9
	bl       TaskGetCurrent           ; 02097DE0 d684ffeb
	mov      r4, r0                   ; 02097DE4 0040a0e1
	ldr      r5, [r4, #0x3c]          ; 02097DE8 3c5094e5
	cmp      r5, #0                   ; 02097DEC 000055e3
	beq      .loc_02097DF8            ; 02097DF0 0000000a
	bl       AllocCountDec            ; 02097DF4 cd88ffeb
.loc_02097DF8:
	ldr      r0, [pc, #0x2c]          ; 02097DF8 2c009fe5
	mov      r1, r5                   ; 02097DFC 0510a0e1
	ldr      r0, [r0]                 ; 02097E00 000090e5
	bl       HeapFree                 ; 02097E04 3c42feeb
	ldr      r4, [r4, #0x38]          ; 02097E08 384094e5
	cmp      r4, #0                   ; 02097E0C 000054e3
	beq      .loc_02097E18            ; 02097E10 0000000a
	bl       AllocCountDec            ; 02097E14 c588ffeb
.loc_02097E18:
	ldr      r0, [pc, #0xc]           ; 02097E18 0c009fe5
	mov      r1, r4                   ; 02097E1C 0410a0e1
	ldr      r0, [r0]                 ; 02097E20 000090e5
	bl       HeapFree                 ; 02097E24 3442feeb
	pop      {r3, r4, r5, pc}         ; 02097E28 3880bde8
	.word    0x02173614          ; 02097E2C


Sub_02097E30::
; Uses multiply instructions
; arm at 0x02097E30, 0xD8 bytes
; calls: TouchGetFlag, TouchGetX, TouchGetY, Sub_02097F08, Sub_02097FE8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02097E30 f8402de9
	mov      r6, r0                   ; 02097E34 0060a0e1
	ldr      r4, [r6, #0x38]          ; 02097E38 384096e5
	ldr      r5, [r6, #0x3c]          ; 02097E3C 3c5096e5
	bl       TouchGetFlag             ; 02097E40 468dffeb
	cmp      r0, #0                   ; 02097E44 000050e3
	beq      .loc_02097EF4            ; 02097E48 2900000a
	bl       TouchGetX                ; 02097E4C 578dffeb
	mov      r7, r0                   ; 02097E50 0070a0e1
	bl       TouchGetY                ; 02097E54 598dffeb
	mov      r2, r0                   ; 02097E58 0020a0e1
	mov      r0, r6                   ; 02097E5C 0600a0e1
	mov      r1, r7                   ; 02097E60 0710a0e1
	bl       Sub_02097F08             ; 02097E64 270000eb
	ldr      r1, [r6, #0x48]          ; 02097E68 481096e5
	str      r0, [r6, #0x58]          ; 02097E6C 580086e5
	cmp      r1, r0                   ; 02097E70 000051e1
	popeq    {r3, r4, r5, r6, r7, pc} ; 02097E74 f880bd08
	cmn      r0, #1                   ; 02097E78 010070e3
	ldrne    r1, [r6, #0x4c]          ; 02097E7C 4c109615
	cmpne    r0, r1                   ; 02097E80 01005011
	beq      .loc_02097EB0            ; 02097E84 0900000a
	ldr      r3, [r6, #0x20]          ; 02097E88 203096e5
	tst      r3, #8                   ; 02097E8C 080013e3
	bne      .loc_02097EB0            ; 02097E90 0600001a
	ldr      r2, [r5, r0, lsl #2]     ; 02097E94 002195e7
	mov      r1, #0x18                ; 02097E98 1810a0e3
	mul      r1, r2, r1               ; 02097E9C 920101e0
	ldr      r1, [r4, r1]             ; 02097EA0 011094e7
	tst      r1, #8                   ; 02097EA4 080011e3
	orreq    r1, r3, #0x100           ; 02097EA8 011c8303
	streq    r1, [r6, #0x20]          ; 02097EAC 20108605
.loc_02097EB0:
	cmn      r0, #1                   ; 02097EB0 010070e3
	beq      .loc_02097EEC            ; 02097EB4 0c00000a
	ldr      r2, [r5, r0, lsl #2]     ; 02097EB8 002195e7
	mov      r1, #0x18                ; 02097EBC 1810a0e3
	mul      r3, r2, r1               ; 02097EC0 920103e0
	ldr      r2, [r4, r3]             ; 02097EC4 032094e7
	tst      r2, #8                   ; 02097EC8 080012e3
	bne      .loc_02097EEC            ; 02097ECC 0600001a
	ldr      r2, [r6, #0x4c]          ; 02097ED0 4c2096e5
	str      r2, [r6, #0x50]          ; 02097ED4 502086e5
	str      r0, [r6, #0x4c]          ; 02097ED8 4c0086e5
	ldr      r2, [r5, r0, lsl #2]     ; 02097EDC 002195e7
	mla      r1, r2, r1, r4           ; 02097EE0 924121e0
	ldrsh    r1, [r1, #4]             ; 02097EE4 f410d1e1
	str      r1, [r6, #0x54]          ; 02097EE8 541086e5
.loc_02097EEC:
	str      r0, [r6, #0x48]          ; 02097EEC 480086e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02097EF0 f880bde8
.loc_02097EF4:
	mvn      r1, #0                   ; 02097EF4 0010e0e3
	mov      r0, r6                   ; 02097EF8 0600a0e1
	str      r1, [r6, #0x48]          ; 02097EFC 481086e5
	bl       Sub_02097FE8             ; 02097F00 380000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02097F04 f880bde8


Sub_02097F08::
; General logic (not yet identified)
; arm at 0x02097F08, 0x30 bytes
; calls: Sub_02097FE0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02097F08 f84f2de9
	mov      sl, r0                   ; 02097F0C 00a0a0e1
	ldr      r0, [sl, #0x34]          ; 02097F10 34009ae5
	mov      sb, r1                   ; 02097F14 0190a0e1
	mov      r8, r2                   ; 02097F18 0280a0e1
	cmp      r0, #0                   ; 02097F1C 000050e3
	ldr      r6, [sl, #0x38]          ; 02097F20 38609ae5
	ldr      r5, [sl, #0x3c]          ; 02097F24 3c509ae5
	mvn      r7, #0                   ; 02097F28 0070e0e3
	mov      r4, #0                   ; 02097F2C 0040a0e3
	ble      Sub_02097FE0             ; 02097F30 2a0000da
	mov      fp, #0x18                ; 02097F34 18b0a0e3


Sub_02097F38::
; Uses multiply instructions
; Contains a loop
; arm at 0x02097F38, 0xA8 bytes
; calls: Sub_02079EE4, Sub_020852CC, Sub_020AB90C, Sub_02097F38
; called from 1 known site(s)
	.arm
	ldr      r0, [r5, r4, lsl #2]     ; 02097F38 040195e7
	cmp      r0, r7                   ; 02097F3C 070050e1
	beq      .loc_02097FD0            ; 02097F40 2200000a
	mul      r1, r0, fp               ; 02097F44 900b01e0
	ldr      r0, [r6, r1]             ; 02097F48 010096e7
	add      ip, r6, r1               ; 02097F4C 01c086e0
	tst      r0, #0x20                ; 02097F50 200010e3
	bne      .loc_02097FD0            ; 02097F54 1d00001a
	tst      r0, #1                   ; 02097F58 010010e3
	beq      .loc_02097F84            ; 02097F5C 0800000a
	mov      r1, #0                   ; 02097F60 0010a0e3
	mov      r2, sb                   ; 02097F64 0920a0e1
	mov      r3, r8                   ; 02097F68 0830a0e1
	add      r0, ip, #8               ; 02097F6C 08008ce2
	bl       Sub_02079EE4             ; 02097F70 db87ffeb
	cmp      r0, #0                   ; 02097F74 000050e3
	beq      .loc_02097FD0            ; 02097F78 1400000a
.loc_02097F7C:
	mov      r7, r4                   ; 02097F7C 0470a0e1
	b        Sub_02097FE0             ; 02097F80 160000ea
.loc_02097F84:
	tst      r0, #2                   ; 02097F84 020010e3
	beq      .loc_02097FA8            ; 02097F88 0600000a
	ldr      r0, [ip, #8]             ; 02097F8C 08009ce5
	mov      r1, sb                   ; 02097F90 0910a0e1
	mov      r2, r8                   ; 02097F94 0820a0e1
	bl       Sub_020852CC             ; 02097F98 cbb4ffeb
	cmp      r0, #0                   ; 02097F9C 000050e3
	beq      .loc_02097FD0            ; 02097FA0 0a00000a
	b        .loc_02097F7C            ; 02097FA4 f4ffffea
.loc_02097FA8:
	tst      r0, #0x10                ; 02097FA8 100010e3
	beq      .loc_02097FD0            ; 02097FAC 0700000a
	ldr      r1, [ip, #8]             ; 02097FB0 08109ce5
	mov      r0, #0                   ; 02097FB4 0000a0e3
	mov      r2, sb                   ; 02097FB8 0920a0e1
	mov      r3, r8                   ; 02097FBC 0830a0e1
	bl       Sub_020AB90C             ; 02097FC0 514e00eb
	cmp      r0, r7                   ; 02097FC4 070050e1
	movne    r7, r4                   ; 02097FC8 0470a011
	bne      Sub_02097FE0             ; 02097FCC 0300001a
.loc_02097FD0:
	ldr      r0, [sl, #0x34]          ; 02097FD0 34009ae5
	add      r4, r4, #1               ; 02097FD4 014084e2
	cmp      r4, r0                   ; 02097FD8 000054e1
	blt      Sub_02097F38             ; 02097FDC d5ffffba


Sub_02097FE0::
; General logic (not yet identified)
; arm at 0x02097FE0, 0x8 bytes
; called from 1 known site(s)
	.arm
	mov      r0, r7                   ; 02097FE0 0700a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02097FE4 f88fbde8


Sub_02097FE8::
; General logic (not yet identified)
; arm at 0x02097FE8, 0x68 bytes
; calls: Sub_02098558, Sub_020980A4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02097FE8 f04f2de9
	sub      sp, sp, #4               ; 02097FEC 04d04de2
	sub      sp, sp, #0x400           ; 02097FF0 01db4de2
	mov      sl, r0                   ; 02097FF4 00a0a0e1
	add      r4, sp, #4               ; 02097FF8 04408de2
	mov      fp, #0                   ; 02097FFC 00b0a0e3
	mvn      sb, #0                   ; 02098000 0090e0e3
	bl       Sub_02098558             ; 02098004 530100eb
	ldrsh    r8, [r0]                 ; 02098008 f080d0e1
	str      r0, [sp]                 ; 0209800C 00008de5
	add      r5, r0, #2               ; 02098010 025080e2
	cmp      r8, #0                   ; 02098014 000058e3
	addeq    sp, sp, #4               ; 02098018 04d08d02
	addeq    sp, sp, #0x400           ; 0209801C 01db8d02
	streq    fp, [sl, #0x4c]          ; 02098020 4cb08a05
	streq    sb, [sl, #0x48]          ; 02098024 48908a05
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02098028 f08fbd08
	ldr      r0, [sl, #0x4c]          ; 0209802C 4c009ae5
	cmp      r8, #0                   ; 02098030 000058e3
	lsl      r1, r0, #2               ; 02098034 0011a0e1
	add      r0, r5, r0, lsl #2       ; 02098038 000185e0
	ldrsh    r6, [r5, r1]             ; 0209803C f16095e1
	ldrsh    r7, [r0, #2]             ; 02098040 f270d0e1
	mov      r2, fp                   ; 02098044 0b20a0e1
	ble      Sub_020980A4             ; 02098048 150000da
	mov      r3, #1                   ; 0209804C 0130a0e3


Sub_02098050::
; Uses multiply instructions
; arm at 0x02098050, 0x54 bytes
; calls: Sub_02098050
; called from 1 known site(s)
	.arm
	lsl      r0, r2, #2               ; 02098050 0201a0e1
	ldrsh    r1, [r5, r0]             ; 02098054 f01095e1
	cmp      r1, sb                   ; 02098058 090051e1
	addeq    r0, r4, r2, lsl #4       ; 0209805C 02028400
	streq    fp, [r0, #0xc]           ; 02098060 0cb08005
	beq      .loc_02098098            ; 02098064 0b00000a
	add      r0, r5, r0               ; 02098068 000085e0
	ldrsh    r0, [r0, #2]             ; 0209806C f200d0e1
	sub      r1, r1, r6               ; 02098070 061041e0
	str      r1, [r4, r2, lsl #4]     ; 02098074 021284e7
	sub      r0, r0, r7               ; 02098078 070040e0
	mul      ip, r0, r0               ; 0209807C 90000ce0
	add      r1, r4, r2, lsl #4       ; 02098080 021284e0
	str      r0, [r1, #4]             ; 02098084 040081e5
	ldr      r0, [r4, r2, lsl #4]     ; 02098088 020294e7
	mla      ip, r0, r0, ip           ; 0209808C 90c02ce0
	str      ip, [r1, #8]             ; 02098090 08c081e5
	str      r3, [r1, #0xc]           ; 02098094 0c3081e5
.loc_02098098:
	add      r2, r2, #1               ; 02098098 012082e2
	cmp      r2, r8                   ; 0209809C 080052e1
	blt      Sub_02098050             ; 020980A0 eaffffba


Sub_020980A4::
; General logic (not yet identified)
; arm at 0x020980A4, 0x30 bytes
; calls: Thunk_0207A3F0, Sub_0209812C
; called from 1 known site(s)
	.arm
	ldr      r0, [sl, #0x20]          ; 020980A4 20009ae5
	add      r4, sp, #4               ; 020980A8 04408de2
	tst      r0, #0x40                ; 020980AC 400010e3
	bne      .loc_020981B0            ; 020980B0 3e00001a
	bl       Thunk_0207A3F0           ; 020980B4 cd88ffeb
	tst      r0, #0x10                ; 020980B8 100010e3
	beq      .loc_020981B0            ; 020980BC 3b00000a
	cmp      r8, #0                   ; 020980C0 000058e3
	ldr      r0, [pc, #0x484]         ; 020980C4 84049fe5
	mvn      sb, #0                   ; 020980C8 0090e0e3
	mov      r1, #0                   ; 020980CC 0010a0e3
	ble      Sub_0209812C             ; 020980D0 150000da


Sub_020980D4::
; General logic (not yet identified)
; arm at 0x020980D4, 0x4C bytes
; calls: Sub_02098120
; called from 1 known site(s)
	.arm
	add      r2, r4, r1, lsl #4       ; 020980D4 012284e0
	ldr      r2, [r2, #0xc]           ; 020980D8 0c2092e5
	cmp      r2, #0                   ; 020980DC 000052e3
	ldrne    r2, [r4, r1, lsl #4]     ; 020980E0 01229417
	cmpne    r2, #0                   ; 020980E4 00005213
	ble      Sub_02098120             ; 020980E8 0c0000da
	ldr      r2, [sl, #0x20]          ; 020980EC 20209ae5
	tst      r2, #2                   ; 020980F0 020012e3
	beq      .loc_02098108            ; 020980F4 0300000a
	add      r2, r5, r1, lsl #2       ; 020980F8 012185e0
	ldrsh    r2, [r2, #2]             ; 020980FC f220d2e1
	cmp      r7, r2                   ; 02098100 020057e1
	bne      Sub_02098120             ; 02098104 0500001a
.loc_02098108:
	add      r2, r4, r1, lsl #4       ; 02098108 012284e0
	ldr      r3, [r2, #8]             ; 0209810C 083092e5
	cmp      r3, r0                   ; 02098110 000053e1
	lsllt    r2, r1, #0x10            ; 02098114 0128a0b1
	movlt    r0, r3                   ; 02098118 0300a0b1
	asrlt    sb, r2, #0x10            ; 0209811C 4298a0b1


Sub_02098120::
; General logic (not yet identified)
; arm at 0x02098120, 0xC bytes
; calls: Sub_020980D4
; called from 1 known site(s)
	.arm
	add      r1, r1, #1               ; 02098120 011081e2
	cmp      r1, r8                   ; 02098124 080051e1
	blt      Sub_020980D4             ; 02098128 e9ffffba


Sub_0209812C::
; General logic (not yet identified)
; arm at 0x0209812C, 0xB0 bytes
; calls: Sub_020984D4, Thunk_0207A3F0, Sub_02098234
; called from 1 known site(s)
	.arm
	cmn      sb, #1                   ; 0209812C 010079e3
	add      r1, sp, #4               ; 02098130 04108de2
	bne      Sub_020984D4             ; 02098134 e600001a
	ldr      r0, [sl, #0x20]          ; 02098138 20009ae5
	tst      r0, #0x11                ; 0209813C 110010e3
	bne      Sub_020984D4             ; 02098140 e300001a
	mov      r2, #0                   ; 02098144 0020a0e3
	mov      r3, r2                   ; 02098148 0230a0e1
	cmp      r8, #0                   ; 0209814C 000058e3
	ble      Sub_020984D4             ; 02098150 df0000da
	and      r0, r0, #2               ; 02098154 020000e2
	add      r4, r1, r2, lsl #4       ; 02098158 024281e0
	ldr      r4, [r4, #0xc]           ; 0209815C 0c4094e5
	cmp      r4, #0                   ; 02098160 000054e3
	.thumb
.loc_02098164:
	tst      r2, r0                   ; 02098164 0242
	asrs     r1, r2, #0x1e            ; 02098166 9117
	movs     r0, r0                   ; 02098168 0000
	asrs     r4, r2, #0xd             ; 0209816A 5413
	movs     r3, r1                   ; 0209816C 0b00
	add      r2, sp, #0               ; 0209816E 00aa
	movs     r0, r0                   ; 02098170 0000
	b        .loc_02098816            ; 02098172 50e3
	.word    0x0A000003          ; 02098174
	.word    0xE0854102          ; 02098178
	.word    0xE1D440F2          ; 0209817C
	.word    0xE1570004          ; 02098180
	.word    0x1A000005          ; 02098184
	.word    0xE0814202          ; 02098188
	.word    0xE5946008          ; 0209818C
	.word    0xE1560003          ; 02098190
	.word    0xC1A04802          ; 02098194
	.word    0xC1A03006          ; 02098198
	.word    0xC1A09844          ; 0209819C
	.word    0xE2822001          ; 020981A0
	.word    0xE1520008          ; 020981A4
	.word    0xBAFFFFEA          ; 020981A8
	.word    0xEA0000C8          ; 020981AC
	.arm
.loc_020981B0:
	ldr      r0, [sl, #0x20]          ; 020981B0 20009ae5
	tst      r0, #0x40                ; 020981B4 400010e3
	bne      .loc_020982B8            ; 020981B8 3e00001a
	bl       Thunk_0207A3F0           ; 020981BC 8b88ffeb
	tst      r0, #0x20                ; 020981C0 200010e3
	beq      .loc_020982B8            ; 020981C4 3b00000a
	cmp      r8, #0                   ; 020981C8 000058e3
	ldr      r1, [pc, #0x37c]         ; 020981CC 7c139fe5
	mvn      sb, #0                   ; 020981D0 0090e0e3
	mov      r0, #0                   ; 020981D4 0000a0e3
	ble      Sub_02098234             ; 020981D8 150000da


Sub_020981DC::
; General logic (not yet identified)
; arm at 0x020981DC, 0x58 bytes
; calls: Sub_020981DC
; called from 1 known site(s)
	.arm
	add      r2, r4, r0, lsl #4       ; 020981DC 002284e0
	ldr      r2, [r2, #0xc]           ; 020981E0 0c2092e5
	cmp      r2, #0                   ; 020981E4 000052e3
	ldrne    r2, [r4, r0, lsl #4]     ; 020981E8 00229417
	cmpne    r2, #0                   ; 020981EC 00005213
	bge      .loc_02098228            ; 020981F0 0c0000aa
	ldr      r2, [sl, #0x20]          ; 020981F4 20209ae5
	tst      r2, #2                   ; 020981F8 020012e3
	beq      .loc_02098210            ; 020981FC 0300000a
	add      r2, r5, r0, lsl #2       ; 02098200 002185e0
	ldrsh    r2, [r2, #2]             ; 02098204 f220d2e1
	cmp      r7, r2                   ; 02098208 020057e1
	bne      .loc_02098228            ; 0209820C 0500001a
.loc_02098210:
	add      r2, r4, r0, lsl #4       ; 02098210 002284e0
	ldr      r3, [r2, #8]             ; 02098214 083092e5
	cmp      r3, r1                   ; 02098218 010053e1
	lsllt    r2, r0, #0x10            ; 0209821C 0028a0b1
	movlt    r1, r3                   ; 02098220 0310a0b1
	asrlt    sb, r2, #0x10            ; 02098224 4298a0b1
.loc_02098228:
	add      r0, r0, #1               ; 02098228 010080e2
	cmp      r0, r8                   ; 0209822C 080050e1
	blt      Sub_020981DC             ; 02098230 e9ffffba


Sub_02098234::
; General logic (not yet identified)
; arm at 0x02098234, 0x2C bytes
; calls: Sub_020984D4
; called from 1 known site(s)
	.arm
	cmn      sb, #1                   ; 02098234 010079e3
	add      r1, sp, #4               ; 02098238 04108de2
	bne      Sub_020984D4             ; 0209823C a400001a
	ldr      r0, [sl, #0x20]          ; 02098240 20009ae5
	tst      r0, #0x11                ; 02098244 110010e3
	bne      Sub_020984D4             ; 02098248 a100001a
	mov      r2, #0                   ; 0209824C 0020a0e3
	mov      r3, r2                   ; 02098250 0230a0e1
	cmp      r8, #0                   ; 02098254 000058e3
	ble      Sub_020984D4             ; 02098258 9d0000da
	and      r0, r0, #2               ; 0209825C 020000e2


Sub_02098260::
; General logic (not yet identified)
; arm at 0x02098260, 0x48 bytes
; calls: Sub_020982A8
; called from 1 known site(s)
	.arm
	add      r4, r1, r2, lsl #4       ; 02098260 024281e0
	ldr      r4, [r4, #0xc]           ; 02098264 0c4094e5
	cmp      r4, #0                   ; 02098268 000054e3
	ldrne    r4, [r1, r2, lsl #4]     ; 0209826C 02429117
	cmpne    r4, #0                   ; 02098270 00005413
	ble      Sub_020982A8             ; 02098274 0b0000da
	cmp      r0, #0                   ; 02098278 000050e3
	beq      .loc_02098290            ; 0209827C 0300000a
	add      r4, r5, r2, lsl #2       ; 02098280 024185e0
	ldrsh    r4, [r4, #2]             ; 02098284 f240d4e1
	cmp      r7, r4                   ; 02098288 040057e1
	bne      Sub_020982A8             ; 0209828C 0500001a
.loc_02098290:
	add      r4, r1, r2, lsl #4       ; 02098290 024281e0
	ldr      r6, [r4, #8]             ; 02098294 086094e5
	cmp      r6, r3                   ; 02098298 030056e1
	lslgt    r4, r2, #0x10            ; 0209829C 0248a0c1
	movgt    r3, r6                   ; 020982A0 0630a0c1
	asrgt    sb, r4, #0x10            ; 020982A4 4498a0c1


Sub_020982A8::
; General logic (not yet identified)
; arm at 0x020982A8, 0x3C bytes
; calls: Sub_02098260, Thunk_0207A3F0, Sub_02098340
; called from 1 known site(s)
	.arm
	add      r2, r2, #1               ; 020982A8 012082e2
	cmp      r2, r8                   ; 020982AC 080052e1
	blt      Sub_02098260             ; 020982B0 eaffffba
	b        Sub_020984D4             ; 020982B4 860000ea
.loc_020982B8:
	ldr      r0, [sl, #0x20]          ; 020982B8 20009ae5
	tst      r0, #0x80                ; 020982BC 800010e3
	bne      .loc_020983C8            ; 020982C0 4000001a
	bl       Thunk_0207A3F0           ; 020982C4 4988ffeb
	tst      r0, #0x80                ; 020982C8 800010e3
	beq      .loc_020983C8            ; 020982CC 3d00000a
	cmp      r8, #0                   ; 020982D0 000058e3
	ldr      r1, [pc, #0x274]         ; 020982D4 74129fe5
	mvn      sb, #0                   ; 020982D8 0090e0e3
	mov      r0, #0                   ; 020982DC 0000a0e3
	ble      Sub_02098340             ; 020982E0 160000da


Sub_020982E4::
; General logic (not yet identified)
; arm at 0x020982E4, 0x50 bytes
; calls: Sub_02098334
; called from 1 known site(s)
	.arm
	add      r3, r4, r0, lsl #4       ; 020982E4 003284e0
	ldr      r2, [r3, #0xc]           ; 020982E8 0c2093e5
	cmp      r2, #0                   ; 020982EC 000052e3
	ldrne    r2, [r3, #4]             ; 020982F0 04209315
	cmpne    r2, #0                   ; 020982F4 00005213
	ble      Sub_02098334             ; 020982F8 0d0000da
	lsl      r2, r0, #2               ; 020982FC 0021a0e1
	ldrsh    r3, [r5, r2]             ; 02098300 f23095e1
	ldr      r2, [sl, #0x20]          ; 02098304 20209ae5
	tst      r2, #4                   ; 02098308 040012e3
	sub      r2, r6, r3               ; 0209830C 032046e0
	beq      .loc_0209831C            ; 02098310 0100000a
	cmp      r2, #0                   ; 02098314 000052e3
	bne      Sub_02098334             ; 02098318 0500001a
.loc_0209831C:
	add      r2, r4, r0, lsl #4       ; 0209831C 002284e0
	ldr      r3, [r2, #8]             ; 02098320 083092e5
	cmp      r3, r1                   ; 02098324 010053e1
	lsllt    r2, r0, #0x10            ; 02098328 0028a0b1
	movlt    r1, r3                   ; 0209832C 0310a0b1
	asrlt    sb, r2, #0x10            ; 02098330 4298a0b1


Sub_02098334::
; General logic (not yet identified)
; arm at 0x02098334, 0xC bytes
; calls: Sub_020982E4
; called from 1 known site(s)
	.arm
	add      r0, r0, #1               ; 02098334 010080e2
	cmp      r0, r8                   ; 02098338 080050e1
	blt      Sub_020982E4             ; 0209833C e8ffffba


Sub_02098340::
; General logic (not yet identified)
; arm at 0x02098340, 0x2C bytes
; calls: Sub_020984D4
; called from 1 known site(s)
	.arm
	cmn      sb, #1                   ; 02098340 010079e3
	add      r0, sp, #4               ; 02098344 04008de2
	bne      Sub_020984D4             ; 02098348 6100001a
	ldr      r3, [sl, #0x20]          ; 0209834C 20309ae5
	tst      r3, #0x21                ; 02098350 210013e3
	bne      Sub_020984D4             ; 02098354 5e00001a
	mov      r1, #0                   ; 02098358 0010a0e3
	mov      r2, r1                   ; 0209835C 0120a0e1
	cmp      r8, #0                   ; 02098360 000058e3
	ble      Sub_020984D4             ; 02098364 5a0000da
	and      r7, r3, #4               ; 02098368 047003e2


Sub_0209836C::
; General logic (not yet identified)
; arm at 0x0209836C, 0x88 bytes
; calls: Sub_0209836C, Thunk_0207A3F0, Sub_02098450
; called from 1 known site(s)
	.arm
	add      r4, r0, r1, lsl #4       ; 0209836C 014280e0
	ldr      r3, [r4, #0xc]           ; 02098370 0c3094e5
	cmp      r3, #0                   ; 02098374 000053e3
	ldrne    r3, [r4, #4]             ; 02098378 04309415
	cmpne    r3, #0                   ; 0209837C 00005313
	bge      .loc_020983B8            ; 02098380 0c0000aa
	lsl      r3, r1, #2               ; 02098384 0131a0e1
	ldrsh    r3, [r5, r3]             ; 02098388 f33095e1
	cmp      r7, #0                   ; 0209838C 000057e3
	sub      r3, r3, r6               ; 02098390 063043e0
	beq      .loc_020983A0            ; 02098394 0100000a
	cmp      r3, #0                   ; 02098398 000053e3
	bne      .loc_020983B8            ; 0209839C 0500001a
.loc_020983A0:
	add      r3, r0, r1, lsl #4       ; 020983A0 013280e0
	ldr      r4, [r3, #8]             ; 020983A4 084093e5
	cmp      r4, r2                   ; 020983A8 020054e1
	lslgt    r3, r1, #0x10            ; 020983AC 0138a0c1
	movgt    r2, r4                   ; 020983B0 0420a0c1
	asrgt    sb, r3, #0x10            ; 020983B4 4398a0c1
.loc_020983B8:
	add      r1, r1, #1               ; 020983B8 011081e2
	cmp      r1, r8                   ; 020983BC 080051e1
	blt      Sub_0209836C             ; 020983C0 e9ffffba
	b        Sub_020984D4             ; 020983C4 420000ea
.loc_020983C8:
	ldr      r0, [sl, #0x20]          ; 020983C8 20009ae5
	tst      r0, #0x80                ; 020983CC 800010e3
	bne      Sub_020984D4             ; 020983D0 3f00001a
	bl       Thunk_0207A3F0           ; 020983D4 0588ffeb
	tst      r0, #0x40                ; 020983D8 400010e3
	beq      Sub_020984D4             ; 020983DC 3c00000a
	cmp      r8, #0                   ; 020983E0 000058e3
	ldr      r1, [pc, #0x164]         ; 020983E4 64119fe5
	mvn      sb, #0                   ; 020983E8 0090e0e3
	mov      r0, #0                   ; 020983EC 0000a0e3
	ble      Sub_02098450             ; 020983F0 160000da


Sub_020983F4::
; General logic (not yet identified)
; arm at 0x020983F4, 0x5C bytes
; calls: Sub_020983F4
; called from 1 known site(s)
	.arm
	add      r3, r4, r0, lsl #4       ; 020983F4 003284e0
	ldr      r2, [r3, #0xc]           ; 020983F8 0c2093e5
	cmp      r2, #0                   ; 020983FC 000052e3
	ldrne    r2, [r3, #4]             ; 02098400 04209315
	cmpne    r2, #0                   ; 02098404 00005213
	bge      .loc_02098444            ; 02098408 0d0000aa
	lsl      r2, r0, #2               ; 0209840C 0021a0e1
	ldrsh    r3, [r5, r2]             ; 02098410 f23095e1
	ldr      r2, [sl, #0x20]          ; 02098414 20209ae5
	tst      r2, #4                   ; 02098418 040012e3
	sub      r2, r3, r6               ; 0209841C 062043e0
	beq      .loc_0209842C            ; 02098420 0100000a
	cmp      r2, #0                   ; 02098424 000052e3
	bne      .loc_02098444            ; 02098428 0500001a
.loc_0209842C:
	add      r2, r4, r0, lsl #4       ; 0209842C 002284e0
	ldr      r3, [r2, #8]             ; 02098430 083092e5
	cmp      r3, r1                   ; 02098434 010053e1
	lsllt    r2, r0, #0x10            ; 02098438 0028a0b1
	movlt    r1, r3                   ; 0209843C 0310a0b1
	asrlt    sb, r2, #0x10            ; 02098440 4298a0b1
.loc_02098444:
	add      r0, r0, #1               ; 02098444 010080e2
	cmp      r0, r8                   ; 02098448 080050e1
	blt      Sub_020983F4             ; 0209844C e8ffffba


Sub_02098450::
; General logic (not yet identified)
; arm at 0x02098450, 0x2C bytes
; calls: Sub_020984D4
; called from 1 known site(s)
	.arm
	cmn      sb, #1                   ; 02098450 010079e3
	add      r0, sp, #4               ; 02098454 04008de2
	bne      Sub_020984D4             ; 02098458 1d00001a
	ldr      r3, [sl, #0x20]          ; 0209845C 20309ae5
	tst      r3, #0x21                ; 02098460 210013e3
	bne      Sub_020984D4             ; 02098464 1a00001a
	mov      r1, #0                   ; 02098468 0010a0e3
	mov      r2, r1                   ; 0209846C 0120a0e1
	cmp      r8, #0                   ; 02098470 000058e3
	ble      Sub_020984D4             ; 02098474 160000da
	and      r7, r3, #4               ; 02098478 047003e2


Sub_0209847C::
; General logic (not yet identified)
; arm at 0x0209847C, 0x4C bytes
; calls: Sub_020984C8
; called from 1 known site(s)
	.arm
	add      r4, r0, r1, lsl #4       ; 0209847C 014280e0
	ldr      r3, [r4, #0xc]           ; 02098480 0c3094e5
	cmp      r3, #0                   ; 02098484 000053e3
	ldrne    r3, [r4, #4]             ; 02098488 04309415
	cmpne    r3, #0                   ; 0209848C 00005313
	ble      Sub_020984C8             ; 02098490 0c0000da
	lsl      r3, r1, #2               ; 02098494 0131a0e1
	ldrsh    r3, [r5, r3]             ; 02098498 f33095e1
	cmp      r7, #0                   ; 0209849C 000057e3
	sub      r3, r6, r3               ; 020984A0 033046e0
	beq      .loc_020984B0            ; 020984A4 0100000a
	cmp      r3, #0                   ; 020984A8 000053e3
	bne      Sub_020984C8             ; 020984AC 0500001a
.loc_020984B0:
	add      r3, r0, r1, lsl #4       ; 020984B0 013280e0
	ldr      r4, [r3, #8]             ; 020984B4 084093e5
	cmp      r4, r2                   ; 020984B8 020054e1
	lslgt    r3, r1, #0x10            ; 020984BC 0138a0c1
	movgt    r2, r4                   ; 020984C0 0420a0c1
	asrgt    sb, r3, #0x10            ; 020984C4 4398a0c1


Sub_020984C8::
; General logic (not yet identified)
; arm at 0x020984C8, 0xC bytes
; calls: Sub_0209847C
; called from 1 known site(s)
	.arm
	add      r1, r1, #1               ; 020984C8 011081e2
	cmp      r1, r8                   ; 020984CC 080051e1
	blt      Sub_0209847C             ; 020984D0 e9ffffba


Sub_020984D4::
; Uses multiply instructions
; arm at 0x020984D4, 0x84 bytes
; calls: AllocCountDec, HeapFree
; called from 4 known site(s)
	.arm
	cmn      sb, #1                   ; 020984D4 010079e3
	beq      .loc_02098524            ; 020984D8 1100000a
	ldr      r0, [sl, #0x4c]          ; 020984DC 4c009ae5
	cmp      r0, sb                   ; 020984E0 090050e1
	beq      .loc_020984F8            ; 020984E4 0300000a
	ldr      r0, [sl, #0x20]          ; 020984E8 20009ae5
	tst      r0, #8                   ; 020984EC 080010e3
	orreq    r0, r0, #0x100           ; 020984F0 010c8003
	streq    r0, [sl, #0x20]          ; 020984F4 20008a05
.loc_020984F8:
	ldr      r1, [sl, #0x4c]          ; 020984F8 4c109ae5
	ldr      r0, [sl, #0x3c]          ; 020984FC 3c009ae5
	str      r1, [sl, #0x50]          ; 02098500 50108ae5
	str      sb, [sl, #0x4c]          ; 02098504 4c908ae5
	str      sb, [sl, #0x48]          ; 02098508 48908ae5
	ldr      r2, [sl, #0x38]          ; 0209850C 38209ae5
	ldr      r1, [r0, sb, lsl #2]     ; 02098510 091190e7
	mov      r0, #0x18                ; 02098514 1800a0e3
	mla      r0, r1, r0, r2           ; 02098518 912020e0
	ldrsh    r0, [r0, #4]             ; 0209851C f400d0e1
	str      r0, [sl, #0x54]          ; 02098520 54008ae5
.loc_02098524:
	ldr      r0, [sp]                 ; 02098524 00009de5
	cmp      r0, #0                   ; 02098528 000050e3
	beq      .loc_02098534            ; 0209852C 0000000a
	bl       AllocCountDec            ; 02098530 fe86ffeb
.loc_02098534:
	ldr      r0, [pc, #0x18]          ; 02098534 18009fe5
	ldr      r1, [sp]                 ; 02098538 00109de5
	ldr      r0, [r0]                 ; 0209853C 000090e5
	bl       HeapFree                 ; 02098540 6d40feeb
	add      sp, sp, #4               ; 02098544 04d08de2
	add      sp, sp, #0x400           ; 02098548 01db8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0209854C f08fbde8
	.word    0x000186A0          ; 02098550
	.word    0x02173614          ; 02098554


Sub_02098558::
; Uses multiply instructions
; Contains a loop
; arm at 0x02098558, 0x194 bytes
; calls: HeapAlloc, AllocCountInc, Sub_020ABA78, ActorGetPos, Sub_02084E94
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02098558 f84f2de9
	sub      sp, sp, #0x18            ; 0209855C 18d04de2
	ldr      r1, [pc, #0x17c]         ; 02098560 7c119fe5
	mov      sl, r0                   ; 02098564 00a0a0e1
	ldr      r0, [r1]                 ; 02098568 000091e5
	ldr      r1, [pc, #0x174]         ; 0209856C 74119fe5
	mov      r2, #4                   ; 02098570 0420a0e3
	ldr      fp, [sl, #0x38]          ; 02098574 38b09ae5
	ldr      r6, [sl, #0x3c]          ; 02098578 3c609ae5
	bl       HeapAlloc                ; 0209857C 5240feeb
	movs     r7, r0                   ; 02098580 0070b0e1
	beq      .loc_0209858C            ; 02098584 0000000a
	bl       AllocCountInc            ; 02098588 e286ffeb
.loc_0209858C:
	mov      r8, #0                   ; 0209858C 0080a0e3
	strh     r8, [r7]                 ; 02098590 b080c7e1
	mvn      r4, #0                   ; 02098594 0040e0e3
	b        .loc_020986C0            ; 02098598 480000ea
.loc_0209859C:
	lsl      sb, r8, #1               ; 0209859C 8890a0e1
	add      r1, r7, sb, lsl #1       ; 020985A0 891087e0
	strh     r4, [r1, #2]             ; 020985A4 b240c1e1
	strh     r4, [r1, #4]             ; 020985A8 b440c1e1
	ldr      r2, [r6, r8, lsl #2]     ; 020985AC 082196e7
	mov      r0, #0x18                ; 020985B0 1800a0e3
	mul      r0, r2, r0               ; 020985B4 920000e0
	add      r5, fp, r0               ; 020985B8 00508be0
	ldr      r0, [fp, r0]             ; 020985BC 00009be7
	cmp      r0, #0                   ; 020985C0 000050e3
	beq      .loc_020986BC            ; 020985C4 3c00000a
	tst      r0, #0x28                ; 020985C8 280010e3
	bne      .loc_020986BC            ; 020985CC 3a00001a
	add      r0, r8, #1               ; 020985D0 010088e2
	strh     r0, [r7]                 ; 020985D4 b000c7e1
	ldr      r0, [r5]                 ; 020985D8 000095e5
	tst      r0, #0x10                ; 020985DC 100010e3
	beq      .loc_02098630            ; 020985E0 1200000a
	mov      r0, #0                   ; 020985E4 0000a0e3
	add      r1, sp, #0x14            ; 020985E8 14108de2
	add      r2, sp, #0x10            ; 020985EC 10208de2
	bl       Sub_020ABA78             ; 020985F0 204d00eb
	ldr      r1, [r5, #8]             ; 020985F4 081095e5
	mov      r0, #0                   ; 020985F8 0000a0e3
	add      r2, sp, #0xc             ; 020985FC 0c208de2
	add      r3, sp, #8               ; 02098600 08308de2
	bl       ActorGetPos              ; 02098604 214c00eb
	ldr      r1, [sp, #0xc]           ; 02098608 0c109de5
	ldr      r0, [sp, #0x14]          ; 0209860C 14009de5
	add      r2, r7, sb, lsl #1       ; 02098610 892087e0
	sub      r0, r1, r0               ; 02098614 000041e0
	strh     r0, [r2, #2]             ; 02098618 b200c2e1
	ldr      r1, [sp, #8]             ; 0209861C 08109de5
	ldr      r0, [sp, #0x10]          ; 02098620 10009de5
	sub      r0, r1, r0               ; 02098624 000041e0
	strh     r0, [r2, #4]             ; 02098628 b400c2e1
	b        .loc_020986BC            ; 0209862C 220000ea
.loc_02098630:
	tst      r0, #2                   ; 02098630 020010e3
	beq      .loc_0209865C            ; 02098634 0800000a
	ldr      r0, [r5, #8]             ; 02098638 080095e5
	add      r1, sp, #4               ; 0209863C 04108de2
	add      r2, sp, #0               ; 02098640 00208de2
	bl       Sub_02084E94             ; 02098644 12b2ffeb
	ldr      r0, [sp, #4]             ; 02098648 04009de5
	add      r1, r7, sb, lsl #1       ; 0209864C 891087e0
	strh     r0, [r1, #2]             ; 02098650 b200c1e1
	ldr      r0, [sp]                 ; 02098654 00009de5
	b        .loc_020986B8            ; 02098658 160000ea
.loc_0209865C:
	tst      r0, #1                   ; 0209865C 010010e3
	beq      .loc_020986BC            ; 02098660 1500000a
	ldrsh    r0, [r5, #0xe]           ; 02098664 fe00d5e1
	ldrsh    sb, [r5, #0xc]           ; 02098668 fc90d5e1
	ldrsh    r3, [r5, #8]             ; 0209866C f830d5e1
	ldrsh    r2, [r5, #0xa]           ; 02098670 fa20d5e1
	add      r2, r3, r2               ; 02098674 022083e0
	add      r2, sb, r2               ; 02098678 022089e0
	add      r2, r0, r2               ; 0209867C 022080e0
	asr      r0, r2, #1               ; 02098680 c200a0e1
	add      r0, r2, r0, lsr #30      ; 02098684 200f82e0
	asr      r0, r0, #2               ; 02098688 4001a0e1
	strh     r0, [r1, #2]             ; 0209868C b200c1e1
	ldrsh    r0, [r5, #0x16]          ; 02098690 f601d5e1
	ldrsh    sb, [r5, #0x14]          ; 02098694 f491d5e1
	ldrsh    r3, [r5, #0x10]          ; 02098698 f031d5e1
	ldrsh    r2, [r5, #0x12]          ; 0209869C f221d5e1
	add      r2, r3, r2               ; 020986A0 022083e0
	add      r2, sb, r2               ; 020986A4 022089e0
	add      r2, r0, r2               ; 020986A8 022080e0
	asr      r0, r2, #1               ; 020986AC c200a0e1
	add      r0, r2, r0, lsr #30      ; 020986B0 200f82e0
	asr      r0, r0, #2               ; 020986B4 4001a0e1
.loc_020986B8:
	strh     r0, [r1, #4]             ; 020986B8 b400c1e1
.loc_020986BC:
	add      r8, r8, #1               ; 020986BC 018088e2
.loc_020986C0:
	ldr      r0, [sl, #0x34]          ; 020986C0 34009ae5
	cmp      r8, r0                   ; 020986C4 000058e1
	bge      .loc_020986D8            ; 020986C8 020000aa
	ldr      r0, [r6, r8, lsl #2]     ; 020986CC 080196e7
	cmp      r0, r4                   ; 020986D0 040050e1
	bne      .loc_0209859C            ; 020986D4 b0ffff1a
.loc_020986D8:
	mov      r0, r7                   ; 020986D8 0700a0e1
	add      sp, sp, #0x18            ; 020986DC 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020986E0 f88fbde8
	.word    0x02173614          ; 020986E4
	.word    0x00000101          ; 020986E8


Sub_020986EC::
; General logic (not yet identified)
; arm at 0x020986EC, 0x18 bytes
; calls: TaskFindById
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020986EC 08402de9
	bl       TaskFindById             ; 020986F0 9982ffeb
	ldr      r1, [r0, #0x20]          ; 020986F4 201090e5
	orr      r1, r1, #0x100           ; 020986F8 011c81e3
	str      r1, [r0, #0x20]          ; 020986FC 201080e5
	pop      {r3, pc}                 ; 02098700 0880bde8


Sub_02098704::
; General logic (not yet identified)
; arm at 0x02098704, 0x2C bytes
; calls: Thunk_0207A3C0
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02098704 10402de9
	ldr      r0, [r0, #8]             ; 02098708 080090e5
	mov      r4, r1                   ; 0209870C 0140a0e1
	cmn      r0, #1                   ; 02098710 010070e3
	bne      .loc_02098728            ; 02098714 0300001a
	bl       Thunk_0207A3C0           ; 02098718 2887ffeb
	tst      r4, r0                   ; 0209871C 000014e1
	movne    r0, #1                   ; 02098720 0100a013
	popne    {r4, pc}                 ; 02098724 1080bd18
.loc_02098728:
	mov      r0, #0                   ; 02098728 0000a0e3
	pop      {r4, pc}                 ; 0209872C 1080bde8


Sub_02098730::
; General logic (not yet identified)
; arm at 0x02098730, 0x4C bytes
; calls: Thunk_0207B3A0
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02098730 10402de9
	mov      r4, r0                   ; 02098734 0040a0e1
	bl       Thunk_0207B3A0           ; 02098738 188bffeb
	cmp      r0, #0                   ; 0209873C 000050e3
	beq      .loc_02098774            ; 02098740 0b00000a
	ldr      r0, [r4, #0x18]          ; 02098744 180094e5
	cmn      r0, #1                   ; 02098748 010070e3
	beq      .loc_02098760            ; 0209874C 0300000a
	ldr      r1, [r4, #0xc]           ; 02098750 0c1094e5
	ldr      r0, [r4, #0x10]          ; 02098754 100094e5
	cmp      r1, r0                   ; 02098758 000051e1
	beq      .loc_0209876C            ; 0209875C 0200000a
.loc_02098760:
	ldr      r0, [r4]                 ; 02098760 000094e5
	tst      r0, #1                   ; 02098764 010010e3
	beq      .loc_02098774            ; 02098768 0100000a
.loc_0209876C:
	mov      r0, #1                   ; 0209876C 0100a0e3
	pop      {r4, pc}                 ; 02098770 1080bde8
.loc_02098774:
	mov      r0, #0                   ; 02098774 0000a0e3
	pop      {r4, pc}                 ; 02098778 1080bde8


Sub_0209877C::
; Leaf function (calls nothing)
; arm at 0x0209877C, 0x20 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [r0, #8]             ; 0209877C 081090e5
	cmn      r1, #1                   ; 02098780 010071e3
	ldrne    r1, [r0, #0xc]           ; 02098784 0c109015
	ldrne    r0, [r0, #0x10]          ; 02098788 10009015
	cmpne    r1, r0                   ; 0209878C 00005111
	movne    r0, #1                   ; 02098790 0100a013
	moveq    r0, #0                   ; 02098794 0000a003
	bx       lr                       ; 02098798 1eff2fe1


Sub_0209879C::
; General logic (not yet identified)
; arm at 0x0209879C, 0x38 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0209879C 10402de9
	mov      r4, r1                   ; 020987A0 0140a0e1
	bl       TaskFindById             ; 020987A4 6c82ffeb
	cmp      r0, #0                   ; 020987A8 000050e3
	popeq    {r4, pc}                 ; 020987AC 1080bd08
	ldr      r2, [r0, #0x1c]          ; 020987B0 1c2090e5
	ldr      r1, [pc, #0x14]          ; 020987B4 14109fe5
	cmp      r2, r1                   ; 020987B8 010052e1
	popne    {r4, pc}                 ; 020987BC 1080bd18
	ldr      r0, [r0, #0x6c]          ; 020987C0 6c0090e5
	cmp      r0, #0                   ; 020987C4 000050e3
	strne    r4, [r0]                 ; 020987C8 00408015
	pop      {r4, pc}                 ; 020987CC 1080bde8
	.word    0x53454C54          ; 020987D0


Sub_020987D4::
; General logic (not yet identified)
; arm at 0x020987D4, 0x52 bytes
; calls: TaskFindById
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020987D4 10402de9
	mov      r4, r1                   ; 020987D8 0140a0e1
	bl       TaskFindById             ; 020987DC 5e82ffeb
	cmp      r0, #0                   ; 020987E0 000050e3
	popeq    {r4, pc}                 ; 020987E4 1080bd08
	ldr      r2, [r0, #0x1c]          ; 020987E8 1c2090e5
	ldr      r1, [pc, #0x38]          ; 020987EC 38109fe5
	cmp      r2, r1                   ; 020987F0 010052e1
	popne    {r4, pc}                 ; 020987F4 1080bd18
	ldr      r2, [r0, #0x6c]          ; 020987F8 6c2090e5
	cmp      r2, #0                   ; 020987FC 000052e3
	popeq    {r4, pc}                 ; 02098800 1080bd08
	cmp      r4, #0                   ; 02098804 000054e3
	poplt    {r4, pc}                 ; 02098808 1080bdb8
	ldr      r1, [r0, #0x44]          ; 0209880C 441090e5
	cmp      r4, r1                   ; 02098810 010054e1
	ldrlt    r1, [r0, #0x38]          ; 02098814 381090b5
	.thumb
	movs     r0, r3                   ; 02098818 1800
	cbz      r0, #0x2098886           ; 0209881A a0b3
	asrs     r4, r2, #2               ; 0209881C 9410
	add      sp, #0x80                ; 0209881E 20b0
	lsls     r4, r6, #3               ; 02098820 f400
	cbz      r0, #0x209885a           ; 02098822 d0b1
	movs     r0, r0                   ; 02098824 0000


Sub_02098826::
; Leaf function (calls nothing)
; thumb at 0x02098826, 0xA bytes
; called from 0 known site(s)
	.thumb
	push     {r1, r7, lr}             ; 02098826 82b5
	strh     r0, [r2]                 ; 02098828 1080
	pop.w    {r2, r4, r6, sl, fp, lr} ; 0209882A bde8544c
	strh     r5, [r0, r5]             ; 0209882E 4553


Sub_02098830::
; General logic (not yet identified)
; thumb at 0x02098830, 0x30 bytes
; called from 2 known site(s)
	.thumb
	ands     r0, r1                   ; 02098830 0840
	.hword   0xE92D              ; 02098832
	.word    0xEBFF8248          ; 02098834
	.word    0xE3500000          ; 02098838
	.word    0x08BD8008          ; 0209883C
	.word    0xE590201C          ; 02098840
	.word    0xE59F100C          ; 02098844
	.word    0xE1520001          ; 02098848
	.word    0x059F1008          ; 0209884C
	.word    0x05801028          ; 02098850
	.word    0xE8BD8008          ; 02098854
	.word    0x53454C54          ; 02098858
	.word    0x0000270F          ; 0209885C


Sub_02098860::
; General logic (not yet identified)
; arm at 0x02098860, 0x3C bytes
; calls: TaskFindById
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02098860 08402de9
	bl       TaskFindById             ; 02098864 3c82ffeb
	cmp      r0, #0                   ; 02098868 000050e3
	popeq    {r3, pc}                 ; 0209886C 0880bd08
	ldr      r2, [r0, #0x1c]          ; 02098870 1c2090e5
	ldr      r1, [pc, #0x18]          ; 02098874 18109fe5
	cmp      r2, r1                   ; 02098878 010052e1
	ldreq    r2, [r0, #0x24]          ; 0209887C 24209005
	ldreq    r1, [pc, #0x10]          ; 02098880 10109f05
	cmpeq    r2, r1                   ; 02098884 01005201
	moveq    r1, #0xc8                ; 02098888 c810a003
	streq    r1, [r0, #0x28]          ; 0209888C 28108005
	pop      {r3, pc}                 ; 02098890 0880bde8
	.word    0x53454C54          ; 02098894
	.word    0x0000270F          ; 02098898


Sub_0209889C::
; General logic (not yet identified)
; arm at 0x0209889C, 0x18 bytes
; calls: TaskFindById, Sub_02079128
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0209889C 10402de9
	mov      r4, r0                   ; 020988A0 0040a0e1
	bl       TaskFindById             ; 020988A4 2c82ffeb
	mov      r0, r4                   ; 020988A8 0400a0e1
	bl       Sub_02079128             ; 020988AC 1d82ffeb
	pop      {r4, pc}                 ; 020988B0 1080bde8


Sub_020988B4::
; General logic (not yet identified)
; arm at 0x020988B4, 0x34 bytes
; calls: TaskFindById
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020988B4 08402de9
	bl       TaskFindById             ; 020988B8 2782ffeb
	cmp      r0, #0                   ; 020988BC 000050e3
	beq      .loc_020988D4            ; 020988C0 0300000a
	ldr      r1, [r0, #0x1c]          ; 020988C4 1c1090e5
	ldr      r0, [pc, #0x14]          ; 020988C8 14009fe5
	cmp      r1, r0                   ; 020988CC 000051e1
	beq      .loc_020988DC            ; 020988D0 0100000a
.loc_020988D4:
	mov      r0, #1                   ; 020988D4 0100a0e3
	pop      {r3, pc}                 ; 020988D8 0880bde8
.loc_020988DC:
	mov      r0, #0                   ; 020988DC 0000a0e3
	pop      {r3, pc}                 ; 020988E0 0880bde8
	.word    0x53454C54          ; 020988E4


Sub_020988E8::
; General logic (not yet identified)
; arm at 0x020988E8, 0x34 bytes
; calls: TaskFindById
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020988E8 08402de9
	bl       TaskFindById             ; 020988EC 1a82ffeb
	cmp      r0, #0                   ; 020988F0 000050e3
	beq      .loc_02098908            ; 020988F4 0300000a
	ldr      r2, [r0, #0x1c]          ; 020988F8 1c2090e5
	ldr      r1, [pc, #0x14]          ; 020988FC 14109fe5
	cmp      r2, r1                   ; 02098900 010052e1
	beq      .loc_02098910            ; 02098904 0100000a
.loc_02098908:
	mvn      r0, #0                   ; 02098908 0000e0e3
	pop      {r3, pc}                 ; 0209890C 0880bde8
.loc_02098910:
	ldr      r0, [r0, #0x4c]          ; 02098910 4c0090e5
	pop      {r3, pc}                 ; 02098914 0880bde8
	.word    0x53454C54          ; 02098918


Sub_0209891C::
; Uses multiply instructions
; arm at 0x0209891C, 0x4C bytes
; calls: TaskFindById
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0209891C 08402de9
	bl       TaskFindById             ; 02098920 0d82ffeb
	cmp      r0, #0                   ; 02098924 000050e3
	beq      .loc_0209893C            ; 02098928 0300000a
	ldr      r2, [r0, #0x1c]          ; 0209892C 1c2090e5
	ldr      r1, [pc, #0x2c]          ; 02098930 2c109fe5
	cmp      r2, r1                   ; 02098934 010052e1
	beq      .loc_02098944            ; 02098938 0100000a
.loc_0209893C:
	mvn      r0, #0                   ; 0209893C 0000e0e3
	pop      {r3, pc}                 ; 02098940 0880bde8
.loc_02098944:
	ldr      r2, [r0, #0x3c]          ; 02098944 3c2090e5
	ldr      r1, [r0, #0x4c]          ; 02098948 4c1090e5
	ldr      r3, [r0, #0x38]          ; 0209894C 383090e5
	ldr      r1, [r2, r1, lsl #2]     ; 02098950 011192e7
	mov      r0, #0x18                ; 02098954 1800a0e3
	mla      r0, r1, r0, r3           ; 02098958 913020e0
	ldrsh    r0, [r0, #4]             ; 0209895C f400d0e1
	pop      {r3, pc}                 ; 02098960 0880bde8
	.word    0x53454C54          ; 02098964


Sub_02098968::
; General logic (not yet identified)
; arm at 0x02098968, 0x40 bytes
; calls: TaskFindById
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02098968 70402de9
	mov      r4, r1                   ; 0209896C 0140a0e1
	bl       TaskFindById             ; 02098970 f981ffeb
	cmp      r0, #0                   ; 02098974 000050e3
	popeq    {r4, r5, r6, pc}         ; 02098978 7080bd08
	ldr      r2, [r0, #0x1c]          ; 0209897C 1c2090e5
	ldr      r1, [pc, #0x6c]          ; 02098980 6c109fe5
	cmp      r2, r1                   ; 02098984 010052e1
	popne    {r4, r5, r6, pc}         ; 02098988 7080bd18
	ldr      r6, [r0, #0x34]          ; 0209898C 346090e5
	mov      ip, #0                   ; 02098990 00c0a0e3
	cmp      r6, #0                   ; 02098994 000056e3
	pople    {r4, r5, r6, pc}         ; 02098998 7080bdd8
	ldr      lr, [r0, #0x38]          ; 0209899C 38e090e5
	ldr      r5, [r0, #0x3c]          ; 020989A0 3c5090e5
	mov      r1, #0x18                ; 020989A4 1810a0e3


Sub_020989A8::
; Uses multiply instructions
; arm at 0x020989A8, 0x50 bytes
; calls: Sub_020989A8
; called from 1 known site(s)
	.arm
	ldr      r3, [r5, ip, lsl #2]     ; 020989A8 0c3195e7
	mla      r2, r3, r1, lr           ; 020989AC 93e122e0
	ldrsh    r2, [r2, #4]             ; 020989B0 f420d2e1
	cmp      r4, r2                   ; 020989B4 020054e1
	bne      .loc_020989E4            ; 020989B8 0900001a
	ldr      r1, [r0, #0x4c]          ; 020989BC 4c1090e5
	cmp      r1, ip                   ; 020989C0 0c0051e1
	popeq    {r4, r5, r6, pc}         ; 020989C4 7080bd08
	str      r1, [r0, #0x50]          ; 020989C8 501080e5
	str      ip, [r0, #0x4c]          ; 020989CC 4cc080e5
	lsl      r1, r4, #0x10            ; 020989D0 0418a0e1
	str      ip, [r0, #0x48]          ; 020989D4 48c080e5
	asr      r1, r1, #0x10            ; 020989D8 4118a0e1
	str      r1, [r0, #0x54]          ; 020989DC 541080e5
	pop      {r4, r5, r6, pc}         ; 020989E0 7080bde8
.loc_020989E4:
	add      ip, ip, #1               ; 020989E4 01c08ce2
	cmp      ip, r6                   ; 020989E8 06005ce1
	blt      Sub_020989A8             ; 020989EC edffffba
	pop      {r4, r5, r6, pc}         ; 020989F0 7080bde8
	.word    0x53454C54          ; 020989F4


Sub_020989F8::
; General logic (not yet identified)
; arm at 0x020989F8, 0x48 bytes
; calls: TaskFindById, Sub_02098A64
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020989F8 38402de9
	mov      r4, r1                   ; 020989FC 0140a0e1
	bl       TaskFindById             ; 02098A00 d581ffeb
	cmp      r0, #0                   ; 02098A04 000050e3
	beq      .loc_02098A1C            ; 02098A08 0300000a
	ldr      r2, [r0, #0x1c]          ; 02098A0C 1c2090e5
	ldr      r1, [pc, #0x54]          ; 02098A10 54109fe5
	cmp      r2, r1                   ; 02098A14 010052e1
	beq      .loc_02098A24            ; 02098A18 0100000a
.loc_02098A1C:
	mov      r0, #0                   ; 02098A1C 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02098A20 3880bde8
.loc_02098A24:
	ldr      r5, [r0, #0x34]          ; 02098A24 345090e5
	mov      r3, #0                   ; 02098A28 0030a0e3
	cmp      r5, #0                   ; 02098A2C 000055e3
	ble      Sub_02098A64             ; 02098A30 0b0000da
	ldr      ip, [r0, #0x38]          ; 02098A34 38c090e5
	ldr      lr, [r0, #0x3c]          ; 02098A38 3ce090e5
	mov      r0, #0x18                ; 02098A3C 1800a0e3


Sub_02098A40::
; Uses multiply instructions
; arm at 0x02098A40, 0x24 bytes
; calls: Sub_02098A40
; called from 1 known site(s)
	.arm
	ldr      r2, [lr, r3, lsl #2]     ; 02098A40 03219ee7
	mla      r1, r2, r0, ip           ; 02098A44 92c021e0
	ldrsh    r1, [r1, #4]             ; 02098A48 f410d1e1
	cmp      r4, r1                   ; 02098A4C 010054e1
	moveq    r0, #1                   ; 02098A50 0100a003
	popeq    {r3, r4, r5, pc}         ; 02098A54 3880bd08
	add      r3, r3, #1               ; 02098A58 013083e2
	cmp      r3, r5                   ; 02098A5C 050053e1
	blt      Sub_02098A40             ; 02098A60 f6ffffba


Sub_02098A64::
; General logic (not yet identified)
; arm at 0x02098A64, 0xC bytes
; called from 1 known site(s)
	.arm
	mov      r0, #0                   ; 02098A64 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02098A68 3880bde8
	.word    0x53454C54          ; 02098A6C


Sub_02098A70::
; General logic (not yet identified)
; arm at 0x02098A70, 0x4 bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02098A70 0f002de9


Sub_02098A74::
; General logic (not yet identified)
; arm at 0x02098A74, 0x54 bytes
; calls: TaskFindById, Sub_02098AE8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02098A74 f8402de9
	mov      r5, r0                   ; 02098A78 0050a0e1
	ldr      r0, [sp, #0x30]          ; 02098A7C 30009de5
	bl       TaskFindById             ; 02098A80 b581ffeb
	cmp      r0, #0                   ; 02098A84 000050e3
	beq      .loc_02098A9C            ; 02098A88 0300000a
	ldr      r2, [r0, #0x1c]          ; 02098A8C 1c2090e5
	ldr      r1, [pc, #0xd0]          ; 02098A90 d0109fe5
	cmp      r2, r1                   ; 02098A94 010052e1
	beq      .loc_02098AAC            ; 02098A98 0300000a
.loc_02098A9C:
	mvn      r0, #0                   ; 02098A9C 0000e0e3
	pop      {r3, r4, r5, r6, r7, lr} ; 02098AA0 f840bde8
	add      sp, sp, #0x10            ; 02098AA4 10d08de2
	bx       lr                       ; 02098AA8 1eff2fe1
.loc_02098AAC:
	ldr      r7, [r0, #0x34]          ; 02098AAC 347090e5
	ldr      r6, [r0, #0x38]          ; 02098AB0 386090e5
	cmp      r7, #0                   ; 02098AB4 000057e3
	ldr      ip, [r0, #0x3c]          ; 02098AB8 3cc090e5
	mov      lr, #0                   ; 02098ABC 00e0a0e3
	ble      Sub_02098AE8             ; 02098AC0 080000da
	mov      r1, #0x18                ; 02098AC4 1810a0e3


Sub_02098AC8::
; Uses multiply instructions
; arm at 0x02098AC8, 0x20 bytes
; calls: Sub_02098AC8
; called from 1 known site(s)
	.arm
	mul      r3, lr, r1               ; 02098AC8 9e0103e0
	ldr      r2, [r6, r3]             ; 02098ACC 032096e7
	cmp      r2, #0                   ; 02098AD0 000052e3
	addeq    r4, r6, r3               ; 02098AD4 03408600
	beq      Sub_02098AE8             ; 02098AD8 0200000a
	add      lr, lr, #1               ; 02098ADC 01e08ee2
	cmp      lr, r7                   ; 02098AE0 07005ee1
	blt      Sub_02098AC8             ; 02098AE4 f7ffffba


Sub_02098AE8::
; General logic (not yet identified)
; arm at 0x02098AE8, 0x10 bytes
; calls: Sub_02098B58
; called from 1 known site(s)
	.arm
	cmp      r7, #0                   ; 02098AE8 000057e3
	mov      r1, #0                   ; 02098AEC 0010a0e3
	ble      Sub_02098B58             ; 02098AF0 180000da
	mvn      r2, #0                   ; 02098AF4 0020e0e3


Sub_02098AF8::
; Contains a loop
; arm at 0x02098AF8, 0x60 bytes
; calls: Sub_02098AF8
; called from 1 known site(s)
	.arm
	ldr      r3, [ip, r1, lsl #2]     ; 02098AF8 01319ce7
	cmp      r3, r2                   ; 02098AFC 020053e1
	bne      .loc_02098B4C            ; 02098B00 1100001a
	ldrh     r2, [sp, #0x2c]          ; 02098B04 bc22dde1
	str      lr, [ip, r1, lsl #2]     ; 02098B08 01e18ce7
	add      r6, sp, #0x1c            ; 02098B0C 1c608de2
	orr      r2, r2, #1               ; 02098B10 012082e3
	str      r2, [r4]                 ; 02098B14 002084e5
	add      lr, r4, #8               ; 02098B18 08e084e2
	mov      ip, #4                   ; 02098B1C 04c0a0e3
.loc_02098B20:
	ldrh     r2, [r6, #2]             ; 02098B20 b220d6e1
	ldrh     r3, [r6], #4             ; 02098B24 b430d6e0
	subs     ip, ip, #1               ; 02098B28 01c05ce2
	strh     r2, [lr, #2]             ; 02098B2C b220cee1
	strh     r3, [lr], #4             ; 02098B30 b430cee0
	bne      .loc_02098B20            ; 02098B34 f9ffff1a
	strh     r5, [r4, #4]             ; 02098B38 b450c4e1
	ldr      r2, [r0, #0x44]          ; 02098B3C 442090e5
	add      r2, r2, #1               ; 02098B40 012082e2
	str      r2, [r0, #0x44]          ; 02098B44 442080e5
	b        Sub_02098B58             ; 02098B48 020000ea
.loc_02098B4C:
	add      r1, r1, #1               ; 02098B4C 011081e2
	cmp      r1, r7                   ; 02098B50 070051e1
	blt      Sub_02098AF8             ; 02098B54 e7ffffba


Sub_02098B58::
; Leaf function (calls nothing)
; arm at 0x02098B58, 0x14 bytes
; called from 1 known site(s)
	.arm
	mov      r0, r1                   ; 02098B58 0100a0e1
	pop      {r3, r4, r5, r6, r7, lr} ; 02098B5C f840bde8
	add      sp, sp, #0x10            ; 02098B60 10d08de2
	bx       lr                       ; 02098B64 1eff2fe1
	.word    0x53454C54          ; 02098B68


Sub_02098B6C::
; General logic (not yet identified)
; arm at 0x02098B6C, 0x54 bytes
; calls: TaskFindById, Sub_02098BE0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02098B6C f8432de9
	mov      r7, r0                   ; 02098B70 0070a0e1
	mov      r0, r3                   ; 02098B74 0300a0e1
	mov      r6, r1                   ; 02098B78 0160a0e1
	mov      r5, r2                   ; 02098B7C 0250a0e1
	bl       TaskFindById             ; 02098B80 7581ffeb
	cmp      r0, #0                   ; 02098B84 000050e3
	beq      .loc_02098B9C            ; 02098B88 0300000a
	ldr      r2, [r0, #0x1c]          ; 02098B8C 1c2090e5
	ldr      r1, [pc, #0x9c]          ; 02098B90 9c109fe5
	cmp      r2, r1                   ; 02098B94 010052e1
	beq      .loc_02098BA4            ; 02098B98 0100000a
.loc_02098B9C:
	mvn      r0, #0                   ; 02098B9C 0000e0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02098BA0 f883bde8
.loc_02098BA4:
	ldr      r1, [r0, #0x34]          ; 02098BA4 341090e5
	ldr      lr, [r0, #0x38]          ; 02098BA8 38e090e5
	cmp      r1, #0                   ; 02098BAC 000051e3
	ldr      r8, [r0, #0x3c]          ; 02098BB0 3c8090e5
	mov      sb, #0                   ; 02098BB4 0090a0e3
	ble      Sub_02098BE0             ; 02098BB8 080000da
	mov      r2, #0x18                ; 02098BBC 1820a0e3


Sub_02098BC0::
; Uses multiply instructions
; arm at 0x02098BC0, 0x20 bytes
; calls: Sub_02098BC0
; called from 1 known site(s)
	.arm
	mul      ip, sb, r2               ; 02098BC0 99020ce0
	ldr      r3, [lr, ip]             ; 02098BC4 0c309ee7
	cmp      r3, #0                   ; 02098BC8 000053e3
	addeq    r4, lr, ip               ; 02098BCC 0c408e00
	beq      Sub_02098BE0             ; 02098BD0 0200000a
	add      sb, sb, #1               ; 02098BD4 019089e2
	cmp      sb, r1                   ; 02098BD8 010059e1
	blt      Sub_02098BC0             ; 02098BDC f7ffffba


Sub_02098BE0::
; General logic (not yet identified)
; arm at 0x02098BE0, 0x10 bytes
; calls: Sub_02098C2C
; called from 1 known site(s)
	.arm
	cmp      r1, #0                   ; 02098BE0 000051e3
	mov      ip, #0                   ; 02098BE4 00c0a0e3
	ble      Sub_02098C2C             ; 02098BE8 0f0000da
	mvn      r2, #0                   ; 02098BEC 0020e0e3


Sub_02098BF0::
; General logic (not yet identified)
; arm at 0x02098BF0, 0x3C bytes
; calls: Sub_02098BF0
; called from 1 known site(s)
	.arm
	ldr      r3, [r8, ip, lsl #2]     ; 02098BF0 0c3198e7
	cmp      r3, r2                   ; 02098BF4 020053e1
	bne      .loc_02098C20            ; 02098BF8 0800001a
	str      sb, [r8, ip, lsl #2]     ; 02098BFC 0c9188e7
	orr      r1, r5, #2               ; 02098C00 021085e3
	str      r1, [r4]                 ; 02098C04 001084e5
	str      r6, [r4, #8]             ; 02098C08 086084e5
	strh     r7, [r4, #4]             ; 02098C0C b470c4e1
	ldr      r1, [r0, #0x44]          ; 02098C10 441090e5
	add      r1, r1, #1               ; 02098C14 011081e2
	str      r1, [r0, #0x44]          ; 02098C18 441080e5
	b        Sub_02098C2C             ; 02098C1C 020000ea
.loc_02098C20:
	add      ip, ip, #1               ; 02098C20 01c08ce2
	cmp      ip, r1                   ; 02098C24 01005ce1
	blt      Sub_02098BF0             ; 02098C28 f0ffffba


Sub_02098C2C::
; General logic (not yet identified)
; arm at 0x02098C2C, 0xC bytes
; called from 1 known site(s)
	.arm
	mov      r0, ip                   ; 02098C2C 0c00a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02098C30 f883bde8
	.word    0x53454C54          ; 02098C34


Sub_02098C38::
; General logic (not yet identified)
; arm at 0x02098C38, 0x54 bytes
; calls: TaskFindById, Sub_02098CAC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02098C38 f8432de9
	mov      r7, r0                   ; 02098C3C 0070a0e1
	mov      r0, r3                   ; 02098C40 0300a0e1
	mov      r6, r1                   ; 02098C44 0160a0e1
	mov      r5, r2                   ; 02098C48 0250a0e1
	bl       TaskFindById             ; 02098C4C 4281ffeb
	cmp      r0, #0                   ; 02098C50 000050e3
	beq      .loc_02098C68            ; 02098C54 0300000a
	ldr      r2, [r0, #0x1c]          ; 02098C58 1c2090e5
	ldr      r1, [pc, #0x9c]          ; 02098C5C 9c109fe5
	cmp      r2, r1                   ; 02098C60 010052e1
	beq      .loc_02098C70            ; 02098C64 0100000a
.loc_02098C68:
	mvn      r0, #0                   ; 02098C68 0000e0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02098C6C f883bde8
.loc_02098C70:
	ldr      r1, [r0, #0x34]          ; 02098C70 341090e5
	ldr      lr, [r0, #0x38]          ; 02098C74 38e090e5
	cmp      r1, #0                   ; 02098C78 000051e3
	ldr      r8, [r0, #0x3c]          ; 02098C7C 3c8090e5
	mov      sb, #0                   ; 02098C80 0090a0e3
	ble      Sub_02098CAC             ; 02098C84 080000da
	mov      r2, #0x18                ; 02098C88 1820a0e3


Sub_02098C8C::
; Uses multiply instructions
; arm at 0x02098C8C, 0x20 bytes
; calls: Sub_02098C8C
; called from 1 known site(s)
	.arm
	mul      ip, sb, r2               ; 02098C8C 99020ce0
	ldr      r3, [lr, ip]             ; 02098C90 0c309ee7
	cmp      r3, #0                   ; 02098C94 000053e3
	addeq    r4, lr, ip               ; 02098C98 0c408e00
	beq      Sub_02098CAC             ; 02098C9C 0200000a
	add      sb, sb, #1               ; 02098CA0 019089e2
	cmp      sb, r1                   ; 02098CA4 010059e1
	blt      Sub_02098C8C             ; 02098CA8 f7ffffba


Sub_02098CAC::
; General logic (not yet identified)
; arm at 0x02098CAC, 0x10 bytes
; calls: Sub_02098CF8
; called from 1 known site(s)
	.arm
	cmp      r1, #0                   ; 02098CAC 000051e3
	mov      ip, #0                   ; 02098CB0 00c0a0e3
	ble      Sub_02098CF8             ; 02098CB4 0f0000da
	mvn      r2, #0                   ; 02098CB8 0020e0e3


Sub_02098CBC::
; General logic (not yet identified)
; arm at 0x02098CBC, 0x3C bytes
; calls: Sub_02098CBC
; called from 1 known site(s)
	.arm
	ldr      r3, [r8, ip, lsl #2]     ; 02098CBC 0c3198e7
	cmp      r3, r2                   ; 02098CC0 020053e1
	bne      .loc_02098CEC            ; 02098CC4 0800001a
	str      sb, [r8, ip, lsl #2]     ; 02098CC8 0c9188e7
	orr      r1, r5, #0x10            ; 02098CCC 101085e3
	str      r1, [r4]                 ; 02098CD0 001084e5
	str      r6, [r4, #8]             ; 02098CD4 086084e5
	strh     r7, [r4, #4]             ; 02098CD8 b470c4e1
	ldr      r1, [r0, #0x44]          ; 02098CDC 441090e5
	add      r1, r1, #1               ; 02098CE0 011081e2
	str      r1, [r0, #0x44]          ; 02098CE4 441080e5
	b        Sub_02098CF8             ; 02098CE8 020000ea
.loc_02098CEC:
	add      ip, ip, #1               ; 02098CEC 01c08ce2
	cmp      ip, r1                   ; 02098CF0 01005ce1
	blt      Sub_02098CBC             ; 02098CF4 f0ffffba


Sub_02098CF8::
; General logic (not yet identified)
; arm at 0x02098CF8, 0xC bytes
; called from 1 known site(s)
	.arm
	mov      r0, ip                   ; 02098CF8 0c00a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02098CFC f883bde8
	.word    0x53454C54          ; 02098D00


Sub_02098D04::
; General logic (not yet identified)
; arm at 0x02098D04, 0x4 bytes
; called from 2 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02098D04 0f002de9


Sub_02098D08::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02098D08, 0xAC bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02098D08 38402de9
	sub      sp, sp, #0x10            ; 02098D0C 10d04de2
	ldrsh    ip, [sp, #0x28]          ; 02098D10 f8c2dde1
	tst      r3, #1                   ; 02098D14 010013e3
	movne    r5, #8                   ; 02098D18 0850a013
	ldrsh    r2, [sp, #0x26]          ; 02098D1C f622dde1
	ldrsh    r1, [sp, #0x2a]          ; 02098D20 fa12dde1
	moveq    r5, #1                   ; 02098D24 0150a003
	ldrsh    r4, [sp, #0x24]          ; 02098D28 f442dde1
	add      r1, r2, r1               ; 02098D2C 011082e0
	mul      r3, r2, r5               ; 02098D30 920503e0
	add      r2, r4, ip               ; 02098D34 0c2084e0
	mul      ip, r5, r2               ; 02098D38 95020ce0
	mul      lr, r4, r5               ; 02098D3C 94050ee0
	mul      r2, r5, r1               ; 02098D40 950102e0
	lsl      r1, lr, #0x10            ; 02098D44 0e18a0e1
	asr      r4, r1, #0x10            ; 02098D48 4148a0e1
	lsl      r1, ip, #0x10            ; 02098D4C 0c18a0e1
	asr      lr, r1, #0x10            ; 02098D50 41e8a0e1
	lsl      r1, r3, #0x10            ; 02098D54 0318a0e1
	asr      r3, r1, #0x10            ; 02098D58 4138a0e1
	lsl      r1, r2, #0x10            ; 02098D5C 0218a0e1
	asr      r1, r1, #0x10            ; 02098D60 4118a0e1
	add      ip, sp, #0               ; 02098D64 00c08de2
	strh     r4, [sp]                 ; 02098D68 b040cde1
	strh     lr, [sp, #2]             ; 02098D6C b2e0cde1
	strh     lr, [sp, #4]             ; 02098D70 b4e0cde1
	strh     r4, [sp, #6]             ; 02098D74 b640cde1
	strh     r3, [sp, #8]             ; 02098D78 b830cde1
	strh     r3, [sp, #0xa]           ; 02098D7C ba30cde1
	strh     r1, [sp, #0xc]           ; 02098D80 bc10cde1
	strh     r1, [sp, #0xe]           ; 02098D84 be10cde1
	mov      r3, #4                   ; 02098D88 0430a0e3
.loc_02098D8C:
	ldrh     r1, [ip, #2]             ; 02098D8C b210dce1
	ldrh     r2, [ip], #4             ; 02098D90 b420dce0
	subs     r3, r3, #1               ; 02098D94 013053e2
	strh     r1, [r0, #2]             ; 02098D98 b210c0e1
	strh     r2, [r0], #4             ; 02098D9C b420c0e0
	bne      .loc_02098D8C            ; 02098DA0 f9ffff1a
	add      sp, sp, #0x10            ; 02098DA4 10d08de2
	pop      {r3, r4, r5, lr}         ; 02098DA8 3840bde8
	add      sp, sp, #0x10            ; 02098DAC 10d08de2
	bx       lr                       ; 02098DB0 1eff2fe1


Sub_02098DB4::
; General logic (not yet identified)
; arm at 0x02098DB4, 0x3C bytes
; calls: Thunk_0207B370, TouchGetX, TouchGetY, Sub_020852CC
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02098DB4 38402de9
	mov      r5, r0                   ; 02098DB8 0050a0e1
	bl       Thunk_0207B370           ; 02098DBC 6b89ffeb
	cmp      r0, #0                   ; 02098DC0 000050e3
	cmnne    r5, #1                   ; 02098DC4 01007513
	moveq    r0, #0                   ; 02098DC8 0000a003
	popeq    {r3, r4, r5, pc}         ; 02098DCC 3880bd08
	bl       TouchGetX                ; 02098DD0 7689ffeb
	mov      r4, r0                   ; 02098DD4 0040a0e1
	bl       TouchGetY                ; 02098DD8 7889ffeb
	mov      r2, r0                   ; 02098DDC 0020a0e1
	mov      r0, r5                   ; 02098DE0 0500a0e1
	mov      r1, r4                   ; 02098DE4 0410a0e1
	bl       Sub_020852CC             ; 02098DE8 37b1ffeb
	pop      {r3, r4, r5, pc}         ; 02098DEC 3880bde8


ScriptSub_02098DF0::
; General logic (not yet identified)
; arm at 0x02098DF0, 0x88 bytes
; calls: Thunk_0207B3A0, TouchGetX, TouchGetY, Sub_020852CC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02098DF0 38402de9
	mov      r5, r0                   ; 02098DF4 0050a0e1
	bl       Thunk_0207B3A0           ; 02098DF8 6889ffeb
	cmp      r0, #0                   ; 02098DFC 000050e3
	cmnne    r5, #1                   ; 02098E00 01007513
	moveq    r0, #0                   ; 02098E04 0000a003
	popeq    {r3, r4, r5, pc}         ; 02098E08 3880bd08
	bl       TouchGetX                ; 02098E0C 6789ffeb
	mov      r4, r0                   ; 02098E10 0040a0e1
	bl       TouchGetY                ; 02098E14 6989ffeb
	mov      r2, r0                   ; 02098E18 0020a0e1
	mov      r0, r5                   ; 02098E1C 0500a0e1
	mov      r1, r4                   ; 02098E20 0410a0e1
	bl       Sub_020852CC             ; 02098E24 28b1ffeb
	pop      {r3, r4, r5, pc}         ; 02098E28 3880bde8
	.word    0xE59F0004          ; 02098E2C
	.word    0xE59FC004          ; 02098E30
	.word    0xE12FFF1C          ; 02098E34
	.word    0x0000012B          ; 02098E38
	; func pointer -> EventFlagSet
	.word    0x020AD05C          ; 02098E3C
	.word    0xE59F0004          ; 02098E40
	.word    0xE59FC004          ; 02098E44
	.word    0xE12FFF1C          ; 02098E48
	.word    0x000007C7          ; 02098E4C
	; func pointer -> EventFlagSet
	.word    0x020AD05C          ; 02098E50
	.word    0xE59F0004          ; 02098E54
	.word    0xE59FC004          ; 02098E58
	.word    0xE12FFF1C          ; 02098E5C
	.word    0x00001387          ; 02098E60
	; func pointer -> EventFlagSet
	.word    0x020AD05C          ; 02098E64
	.word    0xE59FC004          ; 02098E68
	.word    0xE3A000BF          ; 02098E6C
	.word    0xE12FFF1C          ; 02098E70
	; func pointer -> EventFlagSet
	.word    0x020AD05C          ; 02098E74


Sub_02098E78::
; General logic (not yet identified)
; arm at 0x02098E78, 0x48 bytes
; calls: Sub_0209ABDC, Sub_02098EC0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02098E78 70402de9
	mov      r6, r0                   ; 02098E7C 0060a0e1
	ldr      ip, [r6, #0x28]          ; 02098E80 28c096e5
	ldr      r0, [pc, #0x30]          ; 02098E84 30009fe5
	mov      r5, r1                   ; 02098E88 0150a0e1
	and      r0, ip, r0               ; 02098E8C 00000ce0
	orr      r1, r0, #0x20            ; 02098E90 201080e3
	mov      r4, r2                   ; 02098E94 0240a0e1
	mov      r0, r3                   ; 02098E98 0300a0e1
	str      r1, [r6, #0x28]          ; 02098E9C 281086e5
	bl       Sub_0209ABDC             ; 02098EA0 4d0700eb
	str      r0, [r6, #0x10]          ; 02098EA4 100086e5
	mov      r0, r6                   ; 02098EA8 0600a0e1
	mov      r1, r5                   ; 02098EAC 0510a0e1
	mov      r2, r4                   ; 02098EB0 0420a0e1
	bl       Sub_02098EC0             ; 02098EB4 010000eb
	pop      {r4, r5, r6, pc}         ; 02098EB8 7080bde8
	.word    0xFFEFFFC0          ; 02098EBC


Sub_02098EC0::
; General logic (not yet identified)
; arm at 0x02098EC0, 0x21C bytes
; calls: TaskCreate, HeapAlloc, AllocCountInc, Sub_0209916C
; called from 25 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02098EC0 f0412de9
	ldr      r3, [pc, #0x2d0]         ; 02098EC4 d0329fe5
	mov      r8, r0                   ; 02098EC8 0080a0e1
	ldr      r0, [r3]                 ; 02098ECC 000093e5
	mov      r7, r1                   ; 02098ED0 0170a0e1
	mov      r6, r2                   ; 02098ED4 0260a0e1
	cmp      r0, #0                   ; 02098ED8 000050e3
	popne    {r4, r5, r6, r7, r8, pc} ; 02098EDC f081bd18
	; func pointer
	ldr      r0, [pc, #0x2b8]         ; 02098EE0 b8029fe5
	mov      r1, #0x200               ; 02098EE4 021ca0e3
	bl       TaskCreate               ; 02098EE8 4f80ffeb
	mov      r4, r0                   ; 02098EEC 0040a0e1
	; func pointer
	ldr      r1, [pc, #0x2ac]         ; 02098EF0 ac129fe5
	ldr      r0, [pc, #0x2ac]         ; 02098EF4 ac029fe5
	str      r1, [r4, #0x10]          ; 02098EF8 101084e5
	ldr      r0, [r0]                 ; 02098EFC 000090e5
	mov      r1, #0x8c                ; 02098F00 8c10a0e3
	mov      r2, #4                   ; 02098F04 0420a0e3
	bl       HeapAlloc                ; 02098F08 ef3dfeeb
	movs     r5, r0                   ; 02098F0C 0050b0e1
	beq      .loc_02098F18            ; 02098F10 0000000a
	bl       AllocCountInc            ; 02098F14 7f84ffeb
.loc_02098F18:
	str      r5, [r4, #0x8c]          ; 02098F18 8c5084e5
	ldr      r0, [r8]                 ; 02098F1C 000098e5
	mvn      r2, #0                   ; 02098F20 0020e0e3
	str      r0, [r4, #0x44]          ; 02098F24 440084e5
	ldr      r0, [r8, #4]             ; 02098F28 040098e5
	sub      r1, r2, #1               ; 02098F2C 011042e2
	str      r0, [r4, #0x48]          ; 02098F30 480084e5
	ldr      r0, [r8, #8]             ; 02098F34 080098e5
	str      r0, [r4, #0x4c]          ; 02098F38 4c0084e5
	ldrb     r0, [r8, #0xc]           ; 02098F3C 0c00d8e5
	strb     r0, [r4, #0x2c]          ; 02098F40 2c00c4e5
	ldrb     r0, [r8, #0xd]           ; 02098F44 0d00d8e5
	strb     r0, [r4, #0x2d]          ; 02098F48 2d00c4e5
	ldrb     r0, [r8, #0xe]           ; 02098F4C 0e00d8e5
	strb     r0, [r4, #0x2e]          ; 02098F50 2e00c4e5
	ldr      r0, [r8, #0x24]          ; 02098F54 240098e5
	str      r0, [r4, #0x50]          ; 02098F58 500084e5
	ldr      r0, [r8, #0x28]          ; 02098F5C 280098e5
	str      r0, [r4, #0x28]          ; 02098F60 280084e5
	ldr      r0, [r8, #0x14]          ; 02098F64 140098e5
	strh     r0, [r4, #0x26]          ; 02098F68 b602c4e1
	ldr      r0, [r8, #0x2c]          ; 02098F6C 2c0098e5
	str      r0, [r4, #0x58]          ; 02098F70 580084e5
	ldr      r0, [r8, #0x18]          ; 02098F74 180098e5
	str      r0, [r4, #0x60]          ; 02098F78 600084e5
	ldrb     r0, [r8, #0x1c]          ; 02098F7C 1c00d8e5
	strb     r0, [r5, #0x64]          ; 02098F80 6400c5e5
	ldrh     r3, [r8, #0x1e]          ; 02098F84 be31d8e1
	ldrh     r0, [r8, #0x20]          ; 02098F88 b002d8e1
	ldr      r5, [r4, #0x8c]          ; 02098F8C 8c5094e5
	strh     r3, [r5, #0x66]          ; 02098F90 b636c5e1
	strh     r0, [r5, #0x68]          ; 02098F94 b806c5e1
	ldr      r0, [r4, #0x8c]          ; 02098F98 8c0094e5
	str      r2, [r0, #0x6c]          ; 02098F9C 6c2080e5
	ldr      r0, [r4, #0x8c]          ; 02098FA0 8c0094e5
	str      r1, [r0, #0x70]          ; 02098FA4 701080e5
	ldr      r0, [r8, #0x30]          ; 02098FA8 300098e5
	str      r0, [r4, #0x64]          ; 02098FAC 640084e5
	ldrb     r0, [r8, #0x34]          ; 02098FB0 3400d8e5
	strb     r0, [r4, #0x68]          ; 02098FB4 6800c4e5
	ldr      r0, [r8, #0x40]          ; 02098FB8 400098e5
	str      r0, [r4, #0x6c]          ; 02098FBC 6c0084e5
	ldr      r0, [r8, #0x48]          ; 02098FC0 480098e5
	str      r0, [r4, #0x78]          ; 02098FC4 780084e5
	str      r6, [r4, #0x5c]          ; 02098FC8 5c6084e5
	ldr      r0, [r8, #0x28]          ; 02098FCC 280098e5
	tst      r0, #1                   ; 02098FD0 010010e3
	; ptr 0x02152B1C
	ldrne    r0, [pc, #0x1d0]         ; 02098FD4 d0019f15
	strne    r0, [r4, #0x54]          ; 02098FD8 54008415
	bne      .loc_0209907C            ; 02098FDC 2600001a
	tst      r0, #2                   ; 02098FE0 020010e3
	; ptr 0x02152BBC
	ldrne    r0, [pc, #0x1c4]         ; 02098FE4 c4019f15
	strne    r0, [r4, #0x54]          ; 02098FE8 54008415
	bne      .loc_0209907C            ; 02098FEC 2200001a
	tst      r0, #4                   ; 02098FF0 040010e3
	; ptr 0x02152C0C
	ldrne    r0, [pc, #0x1b8]         ; 02098FF4 b8019f15
	strne    r0, [r4, #0x54]          ; 02098FF8 54008415
	bne      .loc_0209907C            ; 02098FFC 1e00001a
	tst      r0, #8                   ; 02099000 080010e3
	; ptr 0x02152A7C
	ldrne    r0, [pc, #0x1ac]         ; 02099004 ac019f15
	strne    r0, [r4, #0x54]          ; 02099008 54008415
	bne      .loc_0209907C            ; 0209900C 1a00001a
	tst      r0, #0x10                ; 02099010 100010e3
	; ptr 0x02152A2C
	ldrne    r0, [pc, #0x1a0]         ; 02099014 a0019f15
	strne    r0, [r4, #0x54]          ; 02099018 54008415
	bne      .loc_0209907C            ; 0209901C 1600001a
	tst      r0, #0x100000            ; 02099020 010610e3
	; ptr 0x02152ACC
	ldrne    r0, [pc, #0x194]         ; 02099024 94019f15
	strne    r0, [r4, #0x54]          ; 02099028 54008415
	bne      .loc_0209907C            ; 0209902C 1200001a
	tst      r0, #0x420               ; 02099030 420e10e3
	ldrne    r0, [r8, #0x10]          ; 02099034 10009815
	strne    r0, [r4, #0x54]          ; 02099038 54008415
	bne      .loc_0209907C            ; 0209903C 0e00001a
	tst      r0, #0x40                ; 02099040 400010e3
	; ptr 0x02152DD8
	ldrne    r0, [pc, #0x178]         ; 02099044 78019f15
	strne    r0, [r4, #0x54]          ; 02099048 54008415
	bne      .loc_0209907C            ; 0209904C 0a00001a
	tst      r0, #0x80                ; 02099050 800010e3
	; ptr 0x02152E18
	ldrne    r0, [pc, #0x16c]         ; 02099054 6c019f15
	strne    r0, [r4, #0x54]          ; 02099058 54008415
	bne      .loc_0209907C            ; 0209905C 0600001a
	tst      r0, #0x100               ; 02099060 010c10e3
	; ptr 0x02152D58
	ldrne    r0, [pc, #0x160]         ; 02099064 60019f15
	strne    r0, [r4, #0x54]          ; 02099068 54008415
	bne      .loc_0209907C            ; 0209906C 0200001a
	tst      r0, #0x200               ; 02099070 020c10e3
	; ptr 0x02152D98
	ldrne    r0, [pc, #0x154]         ; 02099074 54019f15
	strne    r0, [r4, #0x54]          ; 02099078 54008415
.loc_0209907C:
	ldr      r0, [r4, #0x28]          ; 0209907C 280094e5
	ldrsh    r2, [r4, #0x26]          ; 02099080 f622d4e1
	tst      r0, #0x7c0               ; 02099084 1f0d10e3
	ldr      r0, [r4, #0x54]          ; 02099088 540094e5
	beq      .loc_02099100            ; 0209908C 1b00000a
	ldrsh    r1, [r0, #0x3a]          ; 02099090 fa13d0e1
	sub      r1, r1, #1               ; 02099094 011041e2
	lsl      r1, r1, #0x10            ; 02099098 0118a0e1
	cmp      r2, r1, asr #16          ; 0209909C 410852e1
	asr      r1, r1, #0x10            ; 020990A0 4118a0e1
	strhgt   r1, [r4, #0x26]          ; 020990A4 b612c4c1
	bgt      .loc_020990B8            ; 020990A8 020000ca
	cmp      r2, #0                   ; 020990AC 000052e3
	movlt    r1, #0                   ; 020990B0 0010a0b3
	strhlt   r1, [r4, #0x26]          ; 020990B4 b612c4b1
.loc_020990B8:
	cmp      r7, #0                   ; 020990B8 000057e3
	ldrshne  r1, [r0, #0x38]          ; 020990BC f813d011
	cmnne    r1, #1                   ; 020990C0 01007113
	strne    r7, [r4, #0x7c]          ; 020990C4 7c708415
	cmp      r6, #0                   ; 020990C8 000056e3
	ldrshne  r1, [r0, #0x3a]          ; 020990CC fa13d011
	movne    r3, #0                   ; 020990D0 0030a013
	cmpne    r1, #0                   ; 020990D4 00005113
	ble      Sub_0209916C             ; 020990D8 230000da


Sub_020990DC::
; General logic (not yet identified)
; arm at 0x020990DC, 0x70 bytes
; calls: Sub_020990DC, Sub_0209916C
; called from 1 known site(s)
	.arm
	ldr      r1, [r4, #0x8c]          ; 020990DC 8c1094e5
	ldr      r2, [r6, r3, lsl #2]     ; 020990E0 032196e7
	add      r1, r1, r3, lsl #2       ; 020990E4 031181e0
	str      r2, [r1, #4]             ; 020990E8 042081e5
	ldrsh    r1, [r0, #0x3a]          ; 020990EC fa13d0e1
	add      r3, r3, #1               ; 020990F0 013083e2
	cmp      r3, r1                   ; 020990F4 010053e1
	blt      Sub_020990DC             ; 020990F8 f7ffffba
	b        Sub_0209916C             ; 020990FC 1a0000ea
.loc_02099100:
	ldrsh    r1, [r0, #0x22]          ; 02099100 f212d0e1
	sub      r1, r1, #1               ; 02099104 011041e2
	lsl      r1, r1, #0x10            ; 02099108 0118a0e1
	cmp      r2, r1, asr #16          ; 0209910C 410852e1
	asr      r1, r1, #0x10            ; 02099110 4118a0e1
	strhgt   r1, [r4, #0x26]          ; 02099114 b612c4c1
	bgt      .loc_02099128            ; 02099118 020000ca
	cmp      r2, #0                   ; 0209911C 000052e3
	movlt    r1, #0                   ; 02099120 0010a0b3
	strhlt   r1, [r4, #0x26]          ; 02099124 b612c4b1
.loc_02099128:
	cmp      r7, #0                   ; 02099128 000057e3
	ldrshne  r1, [r0, #0x20]          ; 0209912C f012d011
	cmnne    r1, #1                   ; 02099130 01007113
	strne    r7, [r4, #0x7c]          ; 02099134 7c708415
	cmp      r6, #0                   ; 02099138 000056e3
	ldrshne  r1, [r0, #0x22]          ; 0209913C f212d011
	movne    r3, #0                   ; 02099140 0030a013
	cmpne    r1, #0                   ; 02099144 00005113
	ble      Sub_0209916C             ; 02099148 070000da


Sub_0209914C::
; General logic (not yet identified)
; arm at 0x0209914C, 0x20 bytes
; calls: Sub_0209914C
; called from 1 known site(s)
	.arm
	ldr      r1, [r4, #0x8c]          ; 0209914C 8c1094e5
	ldr      r2, [r6, r3, lsl #2]     ; 02099150 032196e7
	add      r1, r1, r3, lsl #2       ; 02099154 031181e0
	str      r2, [r1, #4]             ; 02099158 042081e5
	ldrsh    r1, [r0, #0x22]          ; 0209915C f212d0e1
	add      r3, r3, #1               ; 02099160 013083e2
	cmp      r3, r1                   ; 02099164 010053e1
	blt      Sub_0209914C             ; 02099168 f7ffffba


Sub_0209916C::
; Leaf function (calls nothing)
; arm at 0x0209916C, 0x68 bytes
; called from 2 known site(s)
	.arm
	ldrsh    r0, [r8, #0x44]          ; 0209916C f404d8e1
	strh     r0, [r4, #0x70]          ; 02099170 b007c4e1
	cmp      r0, #6                   ; 02099174 060050e3
	movgt    r0, #6                   ; 02099178 0600a0c3
	strhgt   r0, [r4, #0x70]          ; 0209917C b007c4c1
	bgt      .loc_02099190            ; 02099180 020000ca
	cmp      r0, #2                   ; 02099184 020050e3
	movlt    r0, #2                   ; 02099188 0200a0b3
	strhlt   r0, [r4, #0x70]          ; 0209918C b007c4b1
.loc_02099190:
	ldr      r0, [pc, #4]             ; 02099190 04009fe5
	str      r4, [r0]                 ; 02099194 004080e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02099198 f081bde8
	.word    0x02232764          ; 0209919C
	; func pointer -> Sub_020991D4
	.word    0x020991D4          ; 020991A0
	; func pointer -> Sub_0209A448
	.word    0x0209A448          ; 020991A4
	.word    0x02173614          ; 020991A8
	.word    0x02152B1C          ; 020991AC
	.word    0x02152BBC          ; 020991B0
	.word    0x02152C0C          ; 020991B4
	.word    0x02152A7C          ; 020991B8
	.word    0x02152A2C          ; 020991BC
	.word    0x02152ACC          ; 020991C0
	.word    0x02152DD8          ; 020991C4
	.word    0x02152E18          ; 020991C8
	.word    0x02152D58          ; 020991CC
	.word    0x02152D98          ; 020991D0


Sub_020991D4::
; General logic (not yet identified)
; arm at 0x020991D4, 0x4C bytes
; calls: TaskGetCurrent, Sub_02099220
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020991D4 18402de9
	sub      sp, sp, #0xc             ; 020991D8 0cd04de2
	bl       TaskGetCurrent           ; 020991DC d77fffeb
	mov      r4, r0                   ; 020991E0 0040a0e1
	ldr      r1, [r4, #0x20]          ; 020991E4 201094e5
	mvn      r0, #0                   ; 020991E8 0000e0e3
	cmp      r1, r0                   ; 020991EC 000051e1
	strne    r1, [r4, #0x1c]          ; 020991F0 1c108415
	strne    r0, [r4, #0x20]          ; 020991F4 20008415
	ldr      r1, [r4, #0x1c]          ; 020991F8 1c1094e5
	cmp      r1, #0xca                ; 020991FC ca0051e3
	bgt      .loc_02099258            ; 02099200 140000ca
	cmp      r1, #0xc9                ; 02099204 c90051e3
	blt      Sub_02099220             ; 02099208 040000ba
	beq      .loc_02099324            ; 0209920C 4400000a
	cmp      r1, #0xca                ; 02099210 ca0051e3
	beq      .loc_020993E4            ; 02099214 7200000a
	add      sp, sp, #0xc             ; 02099218 0cd08de2
	pop      {r3, r4, pc}             ; 0209921C 1880bde8


Sub_02099220::
; General logic (not yet identified)
; arm at 0x02099220, 0x240 bytes
; calls: Sub_02099E44, Sub_02099460, Sub_0208C1D4, Sub_0208C3C0, Sub_0208AFC0, Sub_0208AEC0, Sub_0208ACB4, Sub_0208AF4C ...
; called from 1 known site(s)
	.arm
	cmp      r1, #1                   ; 02099220 010051e3
	bgt      .loc_02099248            ; 02099224 070000ca
	cmp      r1, #0                   ; 02099228 000051e3
	addlt    sp, sp, #0xc             ; 0209922C 0cd08db2
	poplt    {r3, r4, pc}             ; 02099230 1880bdb8
	beq      .loc_02099284            ; 02099234 1200000a
	cmp      r1, #1                   ; 02099238 010051e3
	beq      .loc_020992C8            ; 0209923C 2100000a
	add      sp, sp, #0xc             ; 02099240 0cd08de2
	pop      {r3, r4, pc}             ; 02099244 1880bde8
.loc_02099248:
	cmp      r1, #0xc8                ; 02099248 c80051e3
	beq      .loc_020992E4            ; 0209924C 2400000a
	add      sp, sp, #0xc             ; 02099250 0cd08de2
	pop      {r3, r4, pc}             ; 02099254 1880bde8
.loc_02099258:
	ldr      r0, [pc, #0x1f0]         ; 02099258 f0019fe5
	cmp      r1, r0                   ; 0209925C 000051e1
	bgt      .loc_02099270            ; 02099260 020000ca
	beq      .loc_02099400            ; 02099264 6500000a
	add      sp, sp, #0xc             ; 02099268 0cd08de2
	pop      {r3, r4, pc}             ; 0209926C 1880bde8
.loc_02099270:
	add      r0, r0, #1               ; 02099270 010080e2
	cmp      r1, r0                   ; 02099274 000051e1
	beq      .loc_0209941C            ; 02099278 6700000a
	add      sp, sp, #0xc             ; 0209927C 0cd08de2
	pop      {r3, r4, pc}             ; 02099280 1880bde8
.loc_02099284:
	ldr      r0, [r4, #0x28]          ; 02099284 280094e5
	tst      r0, #0x7c0               ; 02099288 1f0d10e3
	mov      r0, r4                   ; 0209928C 0400a0e1
	beq      .loc_0209929C            ; 02099290 0100000a
	bl       Sub_02099E44             ; 02099294 ea0200eb
	b        .loc_020992A0            ; 02099298 000000ea
.loc_0209929C:
	bl       Sub_02099460             ; 0209929C 6f0000eb
.loc_020992A0:
	ldr      r0, [r4, #0x28]          ; 020992A0 280094e5
	tst      r0, #0x1000000           ; 020992A4 010410e3
	bne      .loc_020992B4            ; 020992A8 0100001a
	mov      r0, #4                   ; 020992AC 0400a0e3
	bl       Sub_0208C1D4             ; 020992B0 c7cbffeb
.loc_020992B4:
	ldr      r0, [r4, #0x1c]          ; 020992B4 1c0094e5
	add      sp, sp, #0xc             ; 020992B8 0cd08de2
	add      r0, r0, #1               ; 020992BC 010080e2
	str      r0, [r4, #0x20]          ; 020992C0 200084e5
	pop      {r3, r4, pc}             ; 020992C4 1880bde8
.loc_020992C8:
	mov      r0, #4                   ; 020992C8 0400a0e3
	bl       Sub_0208C3C0             ; 020992CC 3bccffeb
	cmp      r0, #0                   ; 020992D0 000050e3
	moveq    r0, #0xc8                ; 020992D4 c800a003
	add      sp, sp, #0xc             ; 020992D8 0cd08de2
	streq    r0, [r4, #0x20]          ; 020992DC 20008405
	pop      {r3, r4, pc}             ; 020992E0 1880bde8
.loc_020992E4:
	ldr      r0, [r4, #0x3c]          ; 020992E4 3c0094e5
	cmn      r0, #1                   ; 020992E8 010070e3
	addeq    sp, sp, #0xc             ; 020992EC 0cd08d02
	popeq    {r3, r4, pc}             ; 020992F0 1880bd08
	ldr      r0, [r4, #0x34]          ; 020992F4 340094e5
	cmp      r0, #0                   ; 020992F8 000050e3
	ldreq    r0, [pc, #0x14c]         ; 020992FC 4c019f05
	addeq    sp, sp, #0xc             ; 02099300 0cd08d02
	streq    r0, [r4, #0x20]          ; 02099304 20008405
	popeq    {r3, r4, pc}             ; 02099308 1880bd08
	bl       Sub_0208AFC0             ; 0209930C 2bc7ffeb
	ldr      r0, [r4, #0x1c]          ; 02099310 1c0094e5
	add      sp, sp, #0xc             ; 02099314 0cd08de2
	add      r0, r0, #1               ; 02099318 010080e2
	str      r0, [r4, #0x20]          ; 0209931C 200084e5
	pop      {r3, r4, pc}             ; 02099320 1880bde8
.loc_02099324:
	ldr      r1, [r4, #0x3c]          ; 02099324 3c1094e5
	ldr      r0, [pc, #0x124]         ; 02099328 24019fe5
	cmp      r1, r0                   ; 0209932C 000051e1
	addeq    r0, r0, #1               ; 02099330 01008002
	addeq    sp, sp, #0xc             ; 02099334 0cd08d02
	streq    r0, [r4, #0x20]          ; 02099338 20008405
	popeq    {r3, r4, pc}             ; 0209933C 1880bd08
	ldr      r0, [r4, #0x44]          ; 02099340 440094e5
	mov      ip, #2                   ; 02099344 02c0a0e3
	cmp      r0, #1                   ; 02099348 010050e3
	ldr      r0, [r4, #0x28]          ; 0209934C 280094e5
	movne    ip, #0                   ; 02099350 00c0a013
	tst      r0, #0x7c0               ; 02099354 1f0d10e3
	beq      .loc_0209939C            ; 02099358 0f00000a
	ldr      r2, [pc, #0xf4]          ; 0209935C f4209fe5
	ldr      r0, [pc, #0xf4]          ; 02099360 f4009fe5
	str      r2, [sp]                 ; 02099364 00208de5
	str      r0, [sp, #4]             ; 02099368 04008de5
	mov      r0, #2                   ; 0209936C 0200a0e3
	str      r0, [sp, #8]             ; 02099370 08008de5
	ldrb     r3, [r4, #0x2c]          ; 02099374 2c30d4e5
	mov      r2, #1                   ; 02099378 0120a0e3
	orr      r0, ip, #0x84            ; 0209937C 84008ce3
	lsl      r3, r3, #0x14            ; 02099380 033aa0e1
	lsr      r3, r3, #0x10            ; 02099384 2338a0e1
	add      r3, r3, #0xb             ; 02099388 0b3083e2
	add      r1, r1, r3               ; 0209938C 031081e0
	rsb      r3, r2, #0x8000          ; 02099390 023962e2
	bl       Sub_0208AEC0             ; 02099394 c9c6ffeb
	b        .loc_020993CC            ; 02099398 0b0000ea
.loc_0209939C:
	ldr      r1, [pc, #0xb8]          ; 0209939C b8109fe5
	mov      r0, #4                   ; 020993A0 0400a0e3
	str      r1, [sp]                 ; 020993A4 00108de5
	str      r0, [sp, #4]             ; 020993A8 04008de5
	ldrb     r1, [r4, #0x2c]          ; 020993AC 2c10d4e5
	orr      r0, ip, #4               ; 020993B0 04008ce3
	mov      r2, #8                   ; 020993B4 0820a0e3
	lsl      r1, r1, #0x14            ; 020993B8 011aa0e1
	lsr      r1, r1, #0x10            ; 020993BC 2118a0e1
	add      r1, r1, #8               ; 020993C0 081081e2
	mov      r3, #1                   ; 020993C4 0130a0e3
	bl       Sub_0208ACB4             ; 020993C8 39c6ffeb
.loc_020993CC:
	str      r0, [r4, #0x34]          ; 020993CC 340084e5
	ldr      r0, [r4, #0x1c]          ; 020993D0 1c0094e5
	add      sp, sp, #0xc             ; 020993D4 0cd08de2
	add      r0, r0, #1               ; 020993D8 010080e2
	str      r0, [r4, #0x20]          ; 020993DC 200084e5
	pop      {r3, r4, pc}             ; 020993E0 1880bde8
.loc_020993E4:
	ldr      r0, [r4, #0x34]          ; 020993E4 340094e5
	bl       Sub_0208AF4C             ; 020993E8 d7c6ffeb
	cmp      r0, #0                   ; 020993EC 000050e3
	ldreq    r0, [pc, #0x58]          ; 020993F0 58009f05
	add      sp, sp, #0xc             ; 020993F4 0cd08de2
	streq    r0, [r4, #0x20]          ; 020993F8 20008405
	pop      {r3, r4, pc}             ; 020993FC 1880bde8
.loc_02099400:
	ldr      r0, [r4, #0x38]          ; 02099400 380094e5
	bl       Sub_0209889C             ; 02099404 24fdffeb
	ldr      r0, [r4, #0x1c]          ; 02099408 1c0094e5
	add      sp, sp, #0xc             ; 0209940C 0cd08de2
	add      r0, r0, #1               ; 02099410 010080e2
	str      r0, [r4, #0x20]          ; 02099414 200084e5
	pop      {r3, r4, pc}             ; 02099418 1880bde8
.loc_0209941C:
	ldr      r0, [r4, #0x38]          ; 0209941C 380094e5
	bl       Sub_020988B4             ; 02099420 23fdffeb
	cmp      r0, #0                   ; 02099424 000050e3
	addeq    sp, sp, #0xc             ; 02099428 0cd08d02
	popeq    {r3, r4, pc}             ; 0209942C 1880bd08
	ldr      r1, [r4, #0x50]          ; 02099430 501094e5
	cmp      r1, #0                   ; 02099434 000051e3
	ldrne    r0, [r4, #0x3c]          ; 02099438 3c009415
	strne    r0, [r1]                 ; 0209943C 00008115
	mov      r0, r4                   ; 02099440 0400a0e1
	bl       Sub_02079118             ; 02099444 337fffeb
	add      sp, sp, #0xc             ; 02099448 0cd08de2
	pop      {r3, r4, pc}             ; 0209944C 1880bde8
	.word    0x00002710          ; 02099450
	.word    0x0000270F          ; 02099454
	.word    0x00002108          ; 02099458
	.word    0x0000099A          ; 0209945C


Sub_02099460::
; General logic (not yet identified)
; arm at 0x02099460, 0x7C bytes
; calls: Sub_02080E98, Sub_02080EAC, ResourceRefAcquire, Thunk_02088128
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02099460 f04f2de9
	sub      sp, sp, #0xdc            ; 02099464 dcd04de2
	mov      sl, r0                   ; 02099468 00a0a0e1
	ldr      r1, [sl, #0x44]          ; 0209946C 44109ae5
	ldr      r6, [sl, #0x54]          ; 02099470 54609ae5
	cmp      r1, #0                   ; 02099474 000051e3
	ldr      r0, [sl, #0x48]          ; 02099478 48009ae5
	mov      r5, #1                   ; 0209947C 0150a0e3
	mov      r7, #0                   ; 02099480 0070a0e3
	bne      .loc_02099490            ; 02099484 0100001a
	bl       Sub_02080E98             ; 02099488 829effeb
	b        .loc_020994A0            ; 0209948C 030000ea
.loc_02099490:
	cmp      r1, #1                   ; 02099490 010051e3
	movne    r0, r7                   ; 02099494 0700a011
	bne      .loc_020994A0            ; 02099498 0000001a
	bl       Sub_02080EAC             ; 0209949C 829effeb
.loc_020994A0:
	mov      r4, #0                   ; 020994A0 0040a0e3
	str      r0, [sl, #0x30]          ; 020994A4 30008ae5
	mov      r0, r4                   ; 020994A8 0400a0e1
	bl       ResourceRefAcquire       ; 020994AC 1ebeffeb
	mov      r8, #4                   ; 020994B0 0480a0e3
	mov      r0, r8                   ; 020994B4 0800a0e1
	bl       ResourceRefAcquire       ; 020994B8 1bbeffeb
	ldr      r0, [r6]                 ; 020994BC 000096e5
	bl       Thunk_02088128           ; 020994C0 18bbffeb
	ldr      r0, [sl, #0x8c]          ; 020994C4 8c009ae5
	sub      r1, r8, #5               ; 020994C8 051048e2
	str      r1, [r0]                 ; 020994CC 001080e5
	str      r4, [sl, #0x34]          ; 020994D0 34408ae5
	str      r4, [sl, #0x84]          ; 020994D4 84408ae5
	strh     r1, [sl, #0x88]          ; 020994D8 b818cae1


Sub_020994DC::
; Uses multiply instructions
; arm at 0x020994DC, 0x250 bytes
; calls: Sub_020994DC, Sub_02088154, Sub_02080DF8, Sub_02080E48, Sub_02087A8C, HeapAlloc, AllocCountInc, Sub_0209977C
; called from 1 known site(s)
	.arm
	ldr      r0, [sl, #0x8c]          ; 020994DC 8c009ae5
	add      r0, r0, r4, lsl #2       ; 020994E0 040180e0
	add      r4, r4, #1               ; 020994E4 014084e2
	str      r7, [r0, #0x34]          ; 020994E8 347080e5
	cmp      r4, #6                   ; 020994EC 060054e3
	blt      Sub_020994DC             ; 020994F0 f9ffffba
	ldr      r0, [sl, #0x4c]          ; 020994F4 4c009ae5
	mvn      r4, #0                   ; 020994F8 0040e0e3
	cmp      r0, r4                   ; 020994FC 040050e1
	bne      .loc_0209953C            ; 02099500 0d00001a
	ldr      r0, [r6]                 ; 02099504 000096e5
	bl       Sub_02088154             ; 02099508 11bbffeb
	ldr      r2, [sl, #0x44]          ; 0209950C 44209ae5
	mov      r1, r0                   ; 02099510 0010a0e1
	cmp      r2, #0                   ; 02099514 000052e3
	ldr      r0, [sl, #0x48]          ; 02099518 48009ae5
	bne      .loc_02099528            ; 0209951C 0100001a
	bl       Sub_02080DF8             ; 02099520 349effeb
	b        .loc_02099538            ; 02099524 030000ea
.loc_02099528:
	cmp      r2, #1                   ; 02099528 010052e3
	addne    r0, r4, #0x10000         ; 0209952C 01088412
	bne      .loc_02099538            ; 02099530 0000001a
	bl       Sub_02080E48             ; 02099534 439effeb
.loc_02099538:
	str      r0, [sl, #0x4c]          ; 02099538 4c008ae5
.loc_0209953C:
	ldr      r0, [sl, #0x4c]          ; 0209953C 4c009ae5
	mov      r4, #6                   ; 02099540 0640a0e3
	str      r0, [sp]                 ; 02099544 00008de5
	ldrb     r1, [sl, #0x2c]          ; 02099548 2c10dae5
	mov      r0, r4                   ; 0209954C 0400a0e1
	stmib    sp, {r1, r7}             ; 02099550 82008de9
	str      r7, [sp, #0xc]           ; 02099554 0c708de5
	ldr      r1, [sl, #0x44]          ; 02099558 44109ae5
	ldr      r2, [sl, #0x48]          ; 0209955C 48209ae5
	ldr      r3, [r6]                 ; 02099560 003096e5
	bl       Sub_02087A8C             ; 02099564 48b9ffeb
	ldrsh    r8, [r6, #0x20]          ; 02099568 f082d6e1
	sub      r0, r4, #7               ; 0209956C 070044e2
	cmp      r8, r0                   ; 02099570 000058e1
	beq      .loc_02099908            ; 02099574 e300000a
	ldr      r0, [pc, #0x8b0]         ; 02099578 b0089fe5
	ldr      r4, [r6, #0x1c]          ; 0209957C 1c4096e5
	ldr      r0, [r0]                 ; 02099580 000090e5
	mov      r3, #0x14                ; 02099584 1430a0e3
	mov      r1, #0x50                ; 02099588 5010a0e3
	mov      r2, #4                   ; 0209958C 0420a0e3
	smlabb   r4, r8, r3, r4           ; 02099590 884304e1
	bl       HeapAlloc                ; 02099594 4c3cfeeb
	movs     r8, r0                   ; 02099598 0080b0e1
	beq      .loc_020995A4            ; 0209959C 0000000a
	bl       AllocCountInc            ; 020995A0 dc82ffeb
.loc_020995A4:
	ldr      r0, [sl, #0x28]          ; 020995A4 28009ae5
	str      r8, [sl, #0x84]          ; 020995A8 84808ae5
	tst      r0, #0x8000000           ; 020995AC 020310e3
	bne      .loc_02099660            ; 020995B0 2a00001a
	ldr      r0, [sl, #0x4c]          ; 020995B4 4c009ae5
	add      r1, r6, #4               ; 020995B8 041086e2
	str      r0, [sp]                 ; 020995BC 00008de5
	ldrb     r2, [sl, #0x2c]          ; 020995C0 2c20dae5
	mov      r0, r5                   ; 020995C4 0500a0e1
	str      r2, [sp, #4]             ; 020995C8 04208de5
	str      r1, [sp, #8]             ; 020995CC 08108de5
	str      r4, [sp, #0xc]           ; 020995D0 0c408de5
	ldr      r1, [sl, #0x44]          ; 020995D4 44109ae5
	ldr      r2, [sl, #0x48]          ; 020995D8 48209ae5
	ldr      r3, [r6]                 ; 020995DC 003096e5
	bl       Sub_02087A8C             ; 020995E0 29b9ffeb
	ldr      r2, [sl, #0x44]          ; 020995E4 44209ae5
	ldrsh    r3, [r4, #8]             ; 020995E8 f830d4e1
	ldrsh    r1, [r4, #0xa]           ; 020995EC fa10d4e1
	cmp      r2, #0                   ; 020995F0 000052e3
	ldr      r0, [sl, #0x48]          ; 020995F4 48009ae5
	smulbb   r1, r3, r1               ; 020995F8 830161e1
	lsl      r1, r1, #0x10            ; 020995FC 0118a0e1
	lsr      r1, r1, #0x10            ; 02099600 2118a0e1
	bne      .loc_02099610            ; 02099604 0100001a
	bl       Sub_02080DF8             ; 02099608 fa9dffeb
	b        .loc_02099620            ; 0209960C 030000ea
.loc_02099610:
	cmp      r2, #1                   ; 02099610 010052e3
	rsbne    r0, r5, #0x10000         ; 02099614 01086512
	bne      .loc_02099620            ; 02099618 0000001a
	bl       Sub_02080E48             ; 0209961C 099effeb
.loc_02099620:
	strh     r0, [sl, #0x80]          ; 02099620 b008cae1
	ldrsh    r1, [r4]                 ; 02099624 f010d4e1
	ldrsh    r0, [r4, #4]             ; 02099628 f400d4e1
	add      r0, r1, r0               ; 0209962C 000081e0
	strh     r0, [sp, #0xd0]          ; 02099630 b00dcde1
	ldrsh    r1, [r4, #2]             ; 02099634 f210d4e1
	ldrsh    r0, [r4, #6]             ; 02099638 f600d4e1
	add      r0, r1, r0               ; 0209963C 000081e0
	strh     r0, [sp, #0xd2]          ; 02099640 b20dcde1
	ldrsh    r0, [r4, #8]             ; 02099644 f800d4e1
	strh     r0, [sp, #0xcc]          ; 02099648 bc0ccde1
	ldrsh    r0, [r4, #0xa]           ; 0209964C fa00d4e1
	strh     r0, [sp, #0xce]          ; 02099650 be0ccde1
	strh     r7, [sl, #0x74]          ; 02099654 b477cae1
	strh     r7, [sl, #0x72]          ; 02099658 b277cae1
	b        .loc_02099860            ; 0209965C 7f0000ea
.loc_02099660:
	ldrsh    r1, [r4, #2]             ; 02099660 f210d4e1
	ldrsh    r0, [sl, #0x70]          ; 02099664 f007dae1
	sub      r0, r1, r0               ; 02099668 000041e0
	strh     r0, [sl, #0x72]          ; 0209966C b207cae1
	ldrsh    r0, [sl, #0x72]          ; 02099670 f207dae1
	cmp      r0, #0x1f                ; 02099674 1f0050e3
	movgt    r0, #0x1f                ; 02099678 1f00a0c3
	strhgt   r0, [sl, #0x72]          ; 0209967C b207cac1
	bgt      .loc_0209968C            ; 02099680 010000ca
	cmp      r0, #0                   ; 02099684 000050e3
	strhlt   r7, [sl, #0x72]          ; 02099688 b277cab1
.loc_0209968C:
	ldrsh    r2, [sl, #0x72]          ; 0209968C f227dae1
	ldrsh    r1, [r4, #2]             ; 02099690 f210d4e1
	mov      r0, #1                   ; 02099694 0100a0e3
	add      r7, sp, #0x18            ; 02099698 18708de2
	sub      r1, r2, r1               ; 0209969C 011042e0
	strh     r1, [sl, #0x72]          ; 020996A0 b217cae1
	ldrh     r2, [r4]                 ; 020996A4 b020d4e1
	ldrh     r1, [r4, #2]             ; 020996A8 b210d4e1
	add      r8, sp, #0x20            ; 020996AC 20808de2
	strh     r1, [sp, #0x22]          ; 020996B0 b212cde1
	strh     r2, [sp, #0x20]          ; 020996B4 b022cde1
	ldrsh    r2, [sp, #0x22]          ; 020996B8 f222dde1
	ldrsh    r1, [sl, #0x72]          ; 020996BC f217dae1
	add      r1, r2, r1               ; 020996C0 011082e0
	strh     r1, [sp, #0x22]          ; 020996C4 b212cde1
	ldrsh    r1, [r6, #4]             ; 020996C8 f410d6e1
	strh     r1, [sp, #0x18]          ; 020996CC b811cde1
	ldrsh    r1, [r6, #6]             ; 020996D0 f610d6e1
	strh     r1, [sp, #0x1a]          ; 020996D4 ba11cde1
	ldrsh    r1, [r6, #8]             ; 020996D8 f810d6e1
	strh     r0, [sp, #0x1e]          ; 020996DC be01cde1
	strh     r1, [sp, #0x1c]          ; 020996E0 bc11cde1
	ldr      r1, [sl, #0x4c]          ; 020996E4 4c109ae5
	str      r1, [sp]                 ; 020996E8 00108de5
	ldrb     r1, [sl, #0x2c]          ; 020996EC 2c10dae5
	stmib    sp, {r1, r7}             ; 020996F0 82008de9
	str      r8, [sp, #0xc]           ; 020996F4 0c808de5
	ldr      r1, [sl, #0x44]          ; 020996F8 44109ae5
	ldr      r2, [sl, #0x48]          ; 020996FC 48209ae5
	ldr      r3, [r6]                 ; 02099700 003096e5
	bl       Sub_02087A8C             ; 02099704 e0b8ffeb
	ldrsh    r1, [r6, #6]             ; 02099708 f610d6e1
	mov      r0, #2                   ; 0209970C 0200a0e3
	mov      sb, #0                   ; 02099710 0090a0e3
	add      r1, r1, #1               ; 02099714 011081e2
	strh     r1, [sp, #0x1a]          ; 02099718 ba11cde1
	strh     r0, [sp, #0x1e]          ; 0209971C be01cde1
	ldrsh    r0, [sl, #0x70]          ; 02099720 f007dae1
	cmp      r0, #0                   ; 02099724 000050e3
	ble      Sub_0209977C             ; 02099728 130000da


Sub_0209972C::
; General logic (not yet identified)
; arm at 0x0209972C, 0x50 bytes
; calls: Sub_02087A8C, Sub_0209972C
; called from 1 known site(s)
	.arm
	ldrsh    r1, [r4, #2]             ; 0209972C f210d4e1
	ldrsh    r2, [sl, #0x72]          ; 02099730 f227dae1
	mov      r0, r5                   ; 02099734 0500a0e1
	add      r1, r1, #1               ; 02099738 011081e2
	add      r1, r1, sb, lsl #1       ; 0209973C 891081e0
	add      r1, r2, r1               ; 02099740 011082e0
	strh     r1, [sp, #0x22]          ; 02099744 b212cde1
	ldr      r1, [sl, #0x4c]          ; 02099748 4c109ae5
	str      r1, [sp]                 ; 0209974C 00108de5
	ldrb     r1, [sl, #0x2c]          ; 02099750 2c10dae5
	stmib    sp, {r1, r7}             ; 02099754 82008de9
	str      r8, [sp, #0xc]           ; 02099758 0c808de5
	ldr      r1, [sl, #0x44]          ; 0209975C 44109ae5
	ldr      r2, [sl, #0x48]          ; 02099760 48209ae5
	ldr      r3, [r6]                 ; 02099764 003096e5
	bl       Sub_02087A8C             ; 02099768 c7b8ffeb
	ldrsh    r0, [sl, #0x70]          ; 0209976C f007dae1
	add      sb, sb, #1               ; 02099770 019089e2
	cmp      sb, r0                   ; 02099774 000059e1
	blt      Sub_0209972C             ; 02099778 ebffffba


Sub_0209977C::
; Uses multiply instructions
; arm at 0x0209977C, 0x1A8 bytes
; calls: Sub_02087A8C, Sub_02080DF8, Sub_02080E48, Thunk_02088E5C, Sub_0208927C, Sub_020892A4, Sub_02099940
; called from 1 known site(s)
	.arm
	ldrsh    r0, [r6, #6]             ; 0209977C f600d6e1
	mov      r7, #1                   ; 02099780 0170a0e3
	add      r2, sp, #0x18            ; 02099784 18208de2
	add      r0, r0, #5               ; 02099788 050080e2
	strh     r0, [sp, #0x1a]          ; 0209978C ba01cde1
	strh     r7, [sp, #0x1e]          ; 02099790 be71cde1
	ldrsh    r3, [r4, #2]             ; 02099794 f230d4e1
	ldrsh    r0, [sl, #0x70]          ; 02099798 f007dae1
	ldrsh    r8, [sl, #0x72]          ; 0209979C f287dae1
	add      r1, sp, #0x20            ; 020997A0 20108de2
	add      r0, r3, r0, lsl #1       ; 020997A4 800083e0
	add      r0, r0, #1               ; 020997A8 010080e2
	add      r0, r8, r0               ; 020997AC 000088e0
	strh     r0, [sp, #0x22]          ; 020997B0 b202cde1
	ldr      r3, [sl, #0x4c]          ; 020997B4 4c309ae5
	mov      r0, r7                   ; 020997B8 0700a0e1
	str      r3, [sp]                 ; 020997BC 00308de5
	ldrb     r3, [sl, #0x2c]          ; 020997C0 2c30dae5
	str      r3, [sp, #4]             ; 020997C4 04308de5
	str      r2, [sp, #8]             ; 020997C8 08208de5
	str      r1, [sp, #0xc]           ; 020997CC 0c108de5
	ldr      r1, [sl, #0x44]          ; 020997D0 44109ae5
	ldr      r2, [sl, #0x48]          ; 020997D4 48209ae5
	ldr      r3, [r6]                 ; 020997D8 003096e5
	bl       Sub_02087A8C             ; 020997DC aab8ffeb
	ldr      r2, [sl, #0x44]          ; 020997E0 44209ae5
	ldrsh    r3, [r4, #8]             ; 020997E4 f830d4e1
	ldrsh    r1, [sl, #0x70]          ; 020997E8 f017dae1
	cmp      r2, #0                   ; 020997EC 000052e3
	ldr      r0, [sl, #0x48]          ; 020997F0 48009ae5
	smulbb   r1, r3, r1               ; 020997F4 830161e1
	lsl      r1, r1, #0x11            ; 020997F8 8118a0e1
	lsr      r1, r1, #0x10            ; 020997FC 2118a0e1
	bne      .loc_0209980C            ; 02099800 0100001a
	bl       Sub_02080DF8             ; 02099804 7b9dffeb
	b        .loc_0209981C            ; 02099808 030000ea
.loc_0209980C:
	cmp      r2, #1                   ; 0209980C 010052e3
	rsbne    r0, r7, #0x10000         ; 02099810 01086712
	bne      .loc_0209981C            ; 02099814 0000001a
	bl       Sub_02080E48             ; 02099818 8a9dffeb
.loc_0209981C:
	strh     r0, [sl, #0x80]          ; 0209981C b008cae1
	ldrsh    r1, [r4]                 ; 02099820 f010d4e1
	ldrsh    r0, [r4, #4]             ; 02099824 f400d4e1
	add      r0, r1, r0               ; 02099828 000081e0
	strh     r0, [sp, #0xd0]          ; 0209982C b00dcde1
	ldrsh    r1, [r4, #2]             ; 02099830 f210d4e1
	ldrsh    r0, [r4, #6]             ; 02099834 f600d4e1
	ldrsh    r2, [sl, #0x72]          ; 02099838 f227dae1
	add      r0, r1, r0               ; 0209983C 000081e0
	add      r0, r2, r0               ; 02099840 000082e0
	strh     r0, [sp, #0xd2]          ; 02099844 b20dcde1
	ldrsh    r0, [r4, #8]             ; 02099848 f800d4e1
	strh     r0, [sp, #0xcc]          ; 0209984C bc0ccde1
	ldrsh    r0, [sl, #0x70]          ; 02099850 f007dae1
	lsl      r1, r0, #1               ; 02099854 8010a0e1
	strh     r1, [sp, #0xce]          ; 02099858 be1ccde1
	strh     r0, [sl, #0x74]          ; 0209985C b407cae1
.loc_02099860:
	ldr      r0, [sl, #0x44]          ; 02099860 44009ae5
	mov      r1, #1                   ; 02099864 0110a0e3
	str      r0, [sp, #0xac]          ; 02099868 ac008de5
	ldr      r0, [sl, #0x48]          ; 0209986C 48009ae5
	str      r0, [sp, #0xb0]          ; 02099870 b0008de5
	ldr      r0, [r4, #0xc]           ; 02099874 0c0094e5
	str      r0, [sp, #0xb4]          ; 02099878 b4008de5
	ldr      r0, [r4, #0x10]          ; 0209987C 100094e5
	str      r0, [sp, #0xb8]          ; 02099880 b8008de5
	ldrb     r0, [sl, #0x2d]          ; 02099884 2d00dae5
	str      r0, [sp, #0xbc]          ; 02099888 bc008de5
	ldr      r0, [r4, #0xc]           ; 0209988C 0c0094e5
	cmp      r0, #4                   ; 02099890 040050e3
	moveq    r1, #5                   ; 02099894 0510a003
	moveq    r0, #0xf                 ; 02099898 0f00a003
	streq    r1, [sp, #0xc0]          ; 0209989C c0108d05
	streq    r0, [sp, #0xc4]          ; 020998A0 c4008d05
	beq      .loc_020998B8            ; 020998A4 0300000a
	cmp      r0, #0                   ; 020998A8 000050e3
	moveq    r0, #3                   ; 020998AC 0300a003
	streq    r1, [sp, #0xc0]          ; 020998B0 c0108d05
	streq    r0, [sp, #0xc4]          ; 020998B4 c4008d05
.loc_020998B8:
	ldrh     r1, [sl, #0x80]          ; 020998B8 b018dae1
	mov      r0, #0xa                 ; 020998BC 0a00a0e3
	sub      r4, r0, #0xb             ; 020998C0 0b4040e2
	str      r1, [sp, #0xc8]          ; 020998C4 c8108de5
	strh     r4, [sp, #0xda]          ; 020998C8 ba4dcde1
	strh     r0, [sp, #0xd4]          ; 020998CC b40dcde1
	ldr      r0, [sl, #0x84]          ; 020998D0 84009ae5
	add      r1, sp, #0xac            ; 020998D4 ac108de2
	bl       Thunk_02088E5C           ; 020998D8 5fbdffeb
	ldr      r7, [sl, #0x84]          ; 020998DC 84709ae5
	mov      r1, #0                   ; 020998E0 0010a0e3
	str      r4, [sp]                 ; 020998E4 00408de5
	ldr      r4, [sl, #0x7c]          ; 020998E8 7c409ae5
	mov      r0, r7                   ; 020998EC 0700a0e1
	mov      r2, r1                   ; 020998F0 0120a0e1
	mov      r3, r1                   ; 020998F4 0130a0e1
	str      r4, [sp, #4]             ; 020998F8 04408de5
	bl       Sub_0208927C             ; 020998FC 5ebeffeb
	mov      r0, r7                   ; 02099900 0700a0e1
	bl       Sub_020892A4             ; 02099904 66beffeb
.loc_02099908:
	ldr      r0, [sl, #0x5c]          ; 02099908 5c009ae5
	cmp      r0, #0                   ; 0209990C 000050e3
	beq      Sub_02099B18             ; 02099910 8000000a
	ldrsh    r1, [r6, #0x22]          ; 02099914 f212d6e1
	mov      r2, #0                   ; 02099918 0020a0e3
	cmp      r1, #0                   ; 0209991C 000051e3
	ble      Sub_02099940             ; 02099920 060000da


Sub_02099924::
; General logic (not yet identified)
; arm at 0x02099924, 0x1C bytes
; calls: Sub_02099924
; called from 1 known site(s)
	.arm
	ldr      r0, [sl, #0x8c]          ; 02099924 8c009ae5
	add      r0, r0, r2, lsl #2       ; 02099928 020180e0
	str      r2, [r0, #0x74]          ; 0209992C 742080e5
	ldrsh    r1, [r6, #0x22]          ; 02099930 f212d6e1
	add      r2, r2, #1               ; 02099934 012082e2
	cmp      r2, r1                   ; 02099938 010052e1
	blt      Sub_02099924             ; 0209993C f8ffffba


Sub_02099940::
; General logic (not yet identified)
; arm at 0x02099940, 0x18 bytes
; calls: Sub_020999D0
; called from 1 known site(s)
	.arm
	ldr      r0, [sl, #0x28]          ; 02099940 28009ae5
	tst      r0, #0x400000            ; 02099944 010510e3
	beq      Sub_020999D0             ; 02099948 2000000a
	cmp      r1, #0                   ; 0209994C 000051e3
	mov      r4, #0                   ; 02099950 0040a0e3
	ble      Sub_020999D0             ; 02099954 1d0000da


Sub_02099958::
; General logic (not yet identified)
; arm at 0x02099958, 0x78 bytes
; calls: RandRange, Sub_02099958
; called from 1 known site(s)
	.arm
	lsl      r0, r1, #0x10            ; 02099958 0108a0e1
	lsr      r0, r0, #0x10            ; 0209995C 2008a0e1
	bl       RandRange                ; 02099960 237effeb
	cmp      r0, r4                   ; 02099964 040050e1
	beq      .loc_020999C0            ; 02099968 1400000a
	ldr      r2, [sl, #0x8c]          ; 0209996C 8c209ae5
	add      r1, r2, r0, lsl #2       ; 02099970 001182e0
	add      r2, r2, r4, lsl #2       ; 02099974 042182e0
	ldr      r3, [r1, #0x74]          ; 02099978 743091e5
	ldr      r1, [r2, #0x74]          ; 0209997C 741092e5
	sub      r1, r3, r1               ; 02099980 011043e0
	str      r1, [r2, #0x74]          ; 02099984 741082e5
	ldr      r1, [sl, #0x8c]          ; 02099988 8c109ae5
	add      r3, r1, r0, lsl #2       ; 0209998C 003181e0
	add      r1, r1, r4, lsl #2       ; 02099990 041181e0
	ldr      r2, [r3, #0x74]          ; 02099994 742093e5
	ldr      r1, [r1, #0x74]          ; 02099998 741091e5
	sub      r1, r2, r1               ; 0209999C 011042e0
	str      r1, [r3, #0x74]          ; 020999A0 741083e5
	ldr      r1, [sl, #0x8c]          ; 020999A4 8c109ae5
	add      r2, r1, r4, lsl #2       ; 020999A8 042181e0
	add      r0, r1, r0, lsl #2       ; 020999AC 000181e0
	ldr      r1, [r2, #0x74]          ; 020999B0 741092e5
	ldr      r0, [r0, #0x74]          ; 020999B4 740090e5
	add      r0, r1, r0               ; 020999B8 000081e0
	str      r0, [r2, #0x74]          ; 020999BC 740082e5
.loc_020999C0:
	ldrsh    r1, [r6, #0x22]          ; 020999C0 f212d6e1
	add      r4, r4, #1               ; 020999C4 014084e2
	cmp      r4, r1                   ; 020999C8 010054e1
	blt      Sub_02099958             ; 020999CC e1ffffba


Sub_020999D0::
; General logic (not yet identified)
; arm at 0x020999D0, 0x18 bytes
; calls: Sub_02099B18
; called from 1 known site(s)
	.arm
	cmp      r1, #0                   ; 020999D0 000051e3
	mov      sb, #0                   ; 020999D4 0090a0e3
	ble      Sub_02099B18             ; 020999D8 4e0000da
	ldr      r0, [pc, #0x450]         ; 020999DC 50049fe5
	mov      fp, #3                   ; 020999E0 03b0a0e3
	sub      r4, r0, #0x10000         ; 020999E4 014840e2


Sub_020999E8::
; Uses multiply instructions
; arm at 0x020999E8, 0x130 bytes
; calls: HeapAlloc, AllocCountInc, Sub_02080DF8, Sub_02080E48, Thunk_02088E5C, Sub_020999E8
; called from 1 known site(s)
	.arm
	ldrsh    r1, [r6, #0x24]          ; 020999E8 f412d6e1
	ldr      r0, [pc, #0x43c]         ; 020999EC 3c049fe5
	ldr      r3, [r6, #0x1c]          ; 020999F0 1c3096e5
	add      r2, r1, sb               ; 020999F4 092081e0
	mov      r1, #0x14                ; 020999F8 1410a0e3
	mla      r7, r2, r1, r3           ; 020999FC 923127e0
	ldr      r0, [r0]                 ; 02099A00 000090e5
	mov      r1, #0x50                ; 02099A04 5010a0e3
	mov      r2, #4                   ; 02099A08 0420a0e3
	bl       HeapAlloc                ; 02099A0C 2e3bfeeb
	movs     r8, r0                   ; 02099A10 0080b0e1
	beq      .loc_02099A1C            ; 02099A14 0000000a
	bl       AllocCountInc            ; 02099A18 be81ffeb
.loc_02099A1C:
	ldr      r0, [sl, #0x8c]          ; 02099A1C 8c009ae5
	add      r0, r0, sb, lsl #2       ; 02099A20 090180e0
	str      r8, [r0, #0x34]          ; 02099A24 348080e5
	ldrsh    r3, [r7, #8]             ; 02099A28 f830d7e1
	ldrsh    r1, [r7, #0xa]           ; 02099A2C fa10d7e1
	ldr      r0, [sl, #0x48]          ; 02099A30 48009ae5
	ldr      r2, [sl, #0x44]          ; 02099A34 44209ae5
	smulbb   r1, r3, r1               ; 02099A38 830161e1
	lsl      r1, r1, #0x10            ; 02099A3C 0118a0e1
	lsr      r1, r1, #0x10            ; 02099A40 2118a0e1
	cmp      r2, #0                   ; 02099A44 000052e3
	bne      .loc_02099A54            ; 02099A48 0100001a
	bl       Sub_02080DF8             ; 02099A4C e99cffeb
	b        .loc_02099A64            ; 02099A50 030000ea
.loc_02099A54:
	cmp      r2, #1                   ; 02099A54 010052e3
	ldrne    r0, [pc, #0x3d4]         ; 02099A58 d4039f15
	bne      .loc_02099A64            ; 02099A5C 0000001a
	bl       Sub_02080E48             ; 02099A60 f89cffeb
.loc_02099A64:
	ldr      r2, [sl, #0x8c]          ; 02099A64 8c209ae5
	add      r1, sp, #0x7c            ; 02099A68 7c108de2
	add      r2, r2, sb, lsl #2       ; 02099A6C 092182e0
	str      r0, [r2, #0x1c]          ; 02099A70 1c0082e5
	ldr      r0, [sl, #0x44]          ; 02099A74 44009ae5
	str      r0, [sp, #0x7c]          ; 02099A78 7c008de5
	ldr      r0, [sl, #0x48]          ; 02099A7C 48009ae5
	str      r0, [sp, #0x80]          ; 02099A80 80008de5
	ldr      r0, [r7, #0xc]           ; 02099A84 0c0097e5
	str      r0, [sp, #0x84]          ; 02099A88 84008de5
	ldr      r0, [r7, #0x10]          ; 02099A8C 100097e5
	str      r0, [sp, #0x88]          ; 02099A90 88008de5
	ldrb     r0, [sl, #0x2e]          ; 02099A94 2e00dae5
	str      r0, [sp, #0x8c]          ; 02099A98 8c008de5
	mov      r0, #0xa                 ; 02099A9C 0a00a0e3
	str      r5, [sp, #0x90]          ; 02099AA0 90508de5
	str      fp, [sp, #0x94]          ; 02099AA4 94b08de5
	strh     r4, [sp, #0xaa]          ; 02099AA8 ba4acde1
	strh     r0, [sp, #0xa4]          ; 02099AAC b40acde1
	ldr      r0, [sl, #0x8c]          ; 02099AB0 8c009ae5
	add      r3, r0, sb, lsl #2       ; 02099AB4 093180e0
	ldr      r0, [r3, #0x1c]          ; 02099AB8 1c0093e5
	str      r0, [sp, #0x98]          ; 02099ABC 98008de5
	ldrsh    r2, [r7]                 ; 02099AC0 f020d7e1
	ldrsh    r0, [r7, #4]             ; 02099AC4 f400d7e1
	add      r0, r2, r0               ; 02099AC8 000082e0
	strh     r0, [sp, #0xa0]          ; 02099ACC b00acde1
	ldrsh    ip, [r7, #2]             ; 02099AD0 f2c0d7e1
	ldrsh    r8, [r7, #6]             ; 02099AD4 f680d7e1
	ldrsh    r0, [sl, #0x74]          ; 02099AD8 f407dae1
	ldrsh    r2, [sl, #0x72]          ; 02099ADC f227dae1
	add      r8, ip, r8               ; 02099AE0 08808ce0
	add      r0, r0, r8               ; 02099AE4 080080e0
	add      r0, r2, r0               ; 02099AE8 000082e0
	strh     r0, [sp, #0xa2]          ; 02099AEC b20acde1
	ldrsh    r0, [r7, #8]             ; 02099AF0 f800d7e1
	strh     r0, [sp, #0x9c]          ; 02099AF4 bc09cde1
	ldrsh    r0, [r7, #0xa]           ; 02099AF8 fa00d7e1
	strh     r0, [sp, #0x9e]          ; 02099AFC be09cde1
	ldr      r0, [r3, #0x34]          ; 02099B00 340093e5
	bl       Thunk_02088E5C           ; 02099B04 d4bcffeb
	ldrsh    r0, [r6, #0x22]          ; 02099B08 f202d6e1
	add      sb, sb, #1               ; 02099B0C 019089e2
	cmp      sb, r0                   ; 02099B10 000059e1
	blt      Sub_020999E8             ; 02099B14 b3ffffba


Sub_02099B18::
; Uses multiply instructions
; arm at 0x02099B18, 0x178 bytes
; calls: Sub_0209A958, Sub_02097B54, Sub_02099C90
; called from 1 known site(s)
	.arm
	ldrsh    r1, [sl, #0x26]          ; 02099B18 f612dae1
	mov      r0, sl                   ; 02099B1C 0a00a0e1
	mov      r5, #0                   ; 02099B20 0050a0e3
	bl       Sub_0209A958             ; 02099B24 8b0300eb
	ldrsh    r4, [r6, #0x22]          ; 02099B28 f242d6e1
	add      r1, sl, #0x3c            ; 02099B2C 3c108ae2
	mov      r0, #3                   ; 02099B30 0300a0e3
	str      r1, [sp]                 ; 02099B34 00108de5
	cmp      r4, #1                   ; 02099B38 010054e3
	ldrsh    r2, [sl, #0x26]          ; 02099B3C f622dae1
	; func pointer
	ldr      r3, [pc, #0x2f0]         ; 02099B40 f0329fe5
	orreq    r0, r0, #0x200           ; 02099B44 020c8003
	add      r1, r4, #1               ; 02099B48 011084e2
	bl       Sub_02097B54             ; 02099B4C 00f8ffeb
	str      r0, [sl, #0x38]          ; 02099B50 38008ae5
	ldrsh    r0, [r6, #0x22]          ; 02099B54 f202d6e1
	mov      r8, #0                   ; 02099B58 0080a0e3
	cmp      r0, #0                   ; 02099B5C 000050e3
	ble      Sub_02099C90             ; 02099B60 4a0000da
	ldr      r2, [sl, #0x28]          ; 02099B64 28209ae5
	mov      r1, #0x800               ; 02099B68 021ba0e3
	tst      r2, r1, lsl r8           ; 02099B6C 110812e1
	beq      .loc_02099B80            ; 02099B70 0200000a
	tst      r2, #0x20000             ; 02099B74 020812e3
	movne    r7, #8                   ; 02099B78 0870a013
	bne      .loc_02099B84            ; 02099B7C 0000001a
.loc_02099B80:
	mov      r7, #0                   ; 02099B80 0070a0e3
.loc_02099B84:
	ldrsh    r1, [r6, #0x24]          ; 02099B84 f412d6e1
	ldrsh    r3, [r6, #0x10]          ; 02099B88 f031d6e1
	ldrsh    r2, [r6, #0x12]          ; 02099B8C f221d6e1
	add      r4, r1, r8               ; 02099B90 084081e0
	mov      r1, #0x14                ; 02099B94 1410a0e3
	mul      sb, r4, r1               ; 02099B98 940109e0
	ldr      r4, [r6, #0x1c]          ; 02099B9C 1c4096e5
	ldrsh    r1, [sl, #0x74]          ; 02099BA0 f417dae1
	ldrsh    fp, [r4, sb]             ; 02099BA4 f9b094e1
	.thumb
.loc_02099BA8:
	stm      r0!, {r0, r3}            ; 02099BA8 09c0
	b        .loc_02099CB6            ; 02099BAA 84e0
	.word    0xE1DC40F2          ; 02099BAC
	.word    0xE1DA97F2          ; 02099BB0
	.word    0xE1CDB1B0          ; 02099BB4
	.word    0xE0841001          ; 02099BB8
	.word    0xE0891001          ; 02099BBC
	.word    0xE1CD11B2          ; 02099BC0
	.word    0xE1CD31B4          ; 02099BC4
	.word    0xE1CD21B6          ; 02099BC8
	.word    0xE3500001          ; 02099BCC
	.word    0x1A000005          ; 02099BD0
	.word    0xE3A01C01          ; 02099BD4
	.word    0xE3A000C0          ; 02099BD8
	.word    0xE1CD51B0          ; 02099BDC
	.word    0xE1CD51B2          ; 02099BE0
	.word    0xE1CD11B4          ; 02099BE4
	.word    0xE1CD01B6          ; 02099BE8
	.word    0xE1DD01B0          ; 02099BEC
	.word    0xE1DD11B2          ; 02099BF0
	.word    0xE24D2008          ; 02099BF4
	.word    0xE1C200B0          ; 02099BF8
	.word    0xE1C210B2          ; 02099BFC
	.word    0xE1DD01B4          ; 02099C00
	.word    0xE1DD11B6          ; 02099C04
	.word    0xE28D4024          ; 02099C08
	.word    0xE1C200B4          ; 02099C0C
	.word    0xE1C210B6          ; 02099C10
	.word    0xE8920006          ; 02099C14
	.word    0xE1A00004          ; 02099C18
	.word    0xE3A03001          ; 02099C1C
	.word    0xEBFFFC37          ; 02099C20
	.word    0xE58D7004          ; 02099C24
	.word    0xE59A0038          ; 02099C28
	.word    0xE24D700C          ; 02099C2C
	.word    0xE1A03007          ; 02099C30
	.word    0xE58D0008          ; 02099C34
	.word    0xE3A02004          ; 02099C38
	.word    0xE1D410B0          ; 02099C3C
	.word    0xE1D400B2          ; 02099C40
	.word    0xE2844004          ; 02099C44
	.word    0xE2522001          ; 02099C48
	.word    0xE1C300B2          ; 02099C4C
	.word    0xE0C310B4          ; 02099C50
	.word    0x1AFFFFF8          ; 02099C54
	.word    0xE59A008C          ; 02099C58
	.word    0xE897000E          ; 02099C5C
	.word    0xE0800108          ; 02099C60
	.word    0xE5900074          ; 02099C64
	.word    0xE1A00800          ; 02099C68
	.word    0xE1A00840          ; 02099C6C
	.word    0xEBFFFB7E          ; 02099C70
	.word    0xE59A108C          ; 02099C74
	.word    0xE0811108          ; 02099C78
	.word    0xE581004C          ; 02099C7C
	.word    0xE1D602F2          ; 02099C80
	.word    0xE2888001          ; 02099C84
	.word    0xE1580000          ; 02099C88
	.word    0xBAFFFFB4          ; 02099C8C


Sub_02099C90::
; Uses multiply instructions
; arm at 0x02099C90, 0x1B4 bytes
; calls: ObjCreate, Sub_02098B6C, ObjFlagsSet, Sub_0208AC90
; called from 1 known site(s)
	.arm
	ldr      r0, [sl, #0x28]          ; 02099C90 28009ae5
	tst      r0, #0x40000             ; 02099C94 010710e3
	beq      .loc_02099D00            ; 02099C98 1800000a
	ldr      r0, [pc, #0x198]         ; 02099C9C 98019fe5
	add      r1, sp, #0x58            ; 02099CA0 58108de2
	str      r0, [sp, #0x58]          ; 02099CA4 58008de5
	ldr      r4, [sl, #0x8c]          ; 02099CA8 8c409ae5
	ldr      r0, [pc, #0x18c]         ; 02099CAC 8c019fe5
	ldrsh    r2, [r4, #0x66]          ; 02099CB0 f626d4e1
	mov      r3, r5                   ; 02099CB4 0530a0e1
	str      r2, [sp, #0x5c]          ; 02099CB8 5c208de5
	ldrsh    r2, [r4, #0x68]          ; 02099CBC f826d4e1
	str      r2, [sp, #0x60]          ; 02099CC0 60208de5
	strb     r5, [sp, #0x70]          ; 02099CC4 7050cde5
	strb     r5, [sp, #0x71]          ; 02099CC8 7150cde5
	str      r1, [sp]                 ; 02099CCC 00108de5
	ldr      r2, [sl, #0x8c]          ; 02099CD0 8c209ae5
	ldr      r1, [sl, #0x44]          ; 02099CD4 44109ae5
	ldrb     r2, [r2, #0x64]          ; 02099CD8 6420d2e5
	bl       ObjCreate                ; 02099CDC 32abffeb
	ldr      r1, [sl, #0x8c]          ; 02099CE0 8c109ae5
	mov      r2, #8                   ; 02099CE4 0820a0e3
	str      r0, [r1, #0x6c]          ; 02099CE8 6c0081e5
	ldr      r0, [sl, #0x8c]          ; 02099CEC 8c009ae5
	ldr      r3, [sl, #0x38]          ; 02099CF0 38309ae5
	ldr      r1, [r0, #0x6c]          ; 02099CF4 6c1090e5
	mov      r0, r5                   ; 02099CF8 0500a0e1
	b        .loc_02099D28            ; 02099CFC 090000ea
.loc_02099D00:
	tst      r0, #0x800000            ; 02099D00 020510e3
	beq      .loc_02099D34            ; 02099D04 0a00000a
	ldr      r2, [sl, #0x6c]          ; 02099D08 6c209ae5
	ldr      r1, [sl, #0x8c]          ; 02099D0C 8c109ae5
	mov      r0, #0                   ; 02099D10 0000a0e3
	str      r2, [r1, #0x6c]          ; 02099D14 6c2081e5
	ldr      r1, [sl, #0x8c]          ; 02099D18 8c109ae5
	ldr      r3, [sl, #0x38]          ; 02099D1C 38309ae5
	ldr      r1, [r1, #0x6c]          ; 02099D20 6c1091e5
	mov      r2, #8                   ; 02099D24 0820a0e3
.loc_02099D28:
	bl       Sub_02098B6C             ; 02099D28 8ffbffeb
	ldr      r1, [sl, #0x8c]          ; 02099D2C 8c109ae5
	str      r0, [r1, #0x70]          ; 02099D30 700081e5
.loc_02099D34:
	ldr      r0, [sl, #0x8c]          ; 02099D34 8c009ae5
	ldr      r0, [r0, #0x6c]          ; 02099D38 6c0090e5
	cmn      r0, #1                   ; 02099D3C 010070e3
	beq      .loc_02099D4C            ; 02099D40 0100000a
	mov      r1, #2                   ; 02099D44 0210a0e3
	bl       ObjFlagsSet              ; 02099D48 cdacffeb
.loc_02099D4C:
	ldrsh    r0, [r6, #0x22]          ; 02099D4C f202d6e1
	cmp      r0, #1                   ; 02099D50 010050e3
	bne      .loc_02099DEC            ; 02099D54 2400001a
	ldrsh    r2, [r6, #0x24]          ; 02099D58 f422d6e1
	mov      r0, #0x14                ; 02099D5C 1400a0e3
	ldr      r3, [r6, #0x1c]          ; 02099D60 1c3096e5
	ldr      r1, [pc, #0xd0]          ; 02099D64 d0109fe5
	smulbb   r2, r2, r0               ; 02099D68 820062e1
	str      r1, [sp, #0x34]          ; 02099D6C 34108de5
	ldrsh    r1, [r3, r2]             ; 02099D70 f21093e1
	ldrsh    r0, [r6, #0x10]          ; 02099D74 f001d6e1
	add      r2, r3, r2               ; 02099D78 022083e0
	mov      r3, #0                   ; 02099D7C 0030a0e3
	add      r0, r1, r0               ; 02099D80 000081e0
	lsl      r0, r0, #3               ; 02099D84 8001a0e1
	sub      r0, r0, #0x18            ; 02099D88 180040e2
	str      r0, [sp, #0x38]          ; 02099D8C 38008de5
	ldrsh    r1, [r2, #2]             ; 02099D90 f210d2e1
	ldrsh    r0, [r6, #0x12]          ; 02099D94 f201d6e1
	add      r0, r1, r0               ; 02099D98 000081e0
	lsl      r0, r0, #3               ; 02099D9C 8001a0e1
	sub      r0, r0, #0x18            ; 02099DA0 180040e2
	str      r0, [sp, #0x3c]          ; 02099DA4 3c008de5
	strb     r5, [sp, #0x4c]          ; 02099DA8 4c50cde5
	strb     r5, [sp, #0x4d]          ; 02099DAC 4d50cde5
	ldr      r1, [sl, #0x28]          ; 02099DB0 28109ae5
	tst      r1, #0x80000             ; 02099DB4 020711e3
	ldrne    r0, [sl, #0x64]          ; 02099DB8 64009a15
	moveq    r0, #0x10                ; 02099DBC 1000a003
	tst      r1, #0x200000            ; 02099DC0 020611e3
	ldrbne   r2, [sl, #0x68]          ; 02099DC4 6820da15
	add      r1, sp, #0x34            ; 02099DC8 34108de2
	str      r1, [sp]                 ; 02099DCC 00108de5
	ldr      r1, [sl, #0x44]          ; 02099DD0 44109ae5
	moveq    r2, #0xf                 ; 02099DD4 0f20a003
	bl       ObjCreate                ; 02099DD8 f3aaffeb
	ldr      r1, [sl, #0x8c]          ; 02099DDC 8c109ae5
	add      sp, sp, #0xdc            ; 02099DE0 dcd08de2
	str      r0, [r1]                 ; 02099DE4 000081e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02099DE8 f08fbde8
.loc_02099DEC:
	ldr      r0, [sl, #0x44]          ; 02099DEC 44009ae5
	mov      r2, #2                   ; 02099DF0 0220a0e3
	cmp      r0, #1                   ; 02099DF4 010050e3
	mov      r0, #0x4000              ; 02099DF8 0109a0e3
	str      r0, [sp]                 ; 02099DFC 00008de5
	ldrb     r1, [sl, #0x2c]          ; 02099E00 2c10dae5
	movne    r2, #0                   ; 02099E04 0020a013
	orr      r0, r2, #4               ; 02099E08 040082e3
	lsl      r1, r1, #0x14            ; 02099E0C 011aa0e1
	lsr      r1, r1, #0x10            ; 02099E10 2118a0e1
	mov      r2, #8                   ; 02099E14 0820a0e3
	add      r1, r1, #8               ; 02099E18 081081e2
	mov      r3, #1                   ; 02099E1C 0130a0e3
	bl       Sub_0208AC90             ; 02099E20 9ac3ffeb
	str      r0, [sl, #0x34]          ; 02099E24 34008ae5
	add      sp, sp, #0xdc            ; 02099E28 dcd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02099E2C f08fbde8
	.word    0x02173614          ; 02099E30
	.word    0x0000FFFF          ; 02099E34
	; func pointer -> Sub_0209A5DC
	.word    0x0209A5DC          ; 02099E38
	.word    0x00020061          ; 02099E3C
	.word    0x0000070F          ; 02099E40


Sub_02099E44::
; General logic (not yet identified)
; arm at 0x02099E44, 0x78 bytes
; calls: Sub_02080E98, Sub_02080EAC, ResourceRefAcquire, Thunk_02088128
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02099E44 f04f2de9
	sub      sp, sp, #0xac            ; 02099E48 acd04de2
	mov      sl, r0                   ; 02099E4C 00a0a0e1
	ldr      r1, [sl, #0x44]          ; 02099E50 44109ae5
	ldr      r6, [sl, #0x54]          ; 02099E54 54609ae5
	cmp      r1, #0                   ; 02099E58 000051e3
	ldr      r0, [sl, #0x48]          ; 02099E5C 48009ae5
	mov      r5, #0                   ; 02099E60 0050a0e3
	bne      .loc_02099E70            ; 02099E64 0100001a
	bl       Sub_02080E98             ; 02099E68 0a9cffeb
	b        .loc_02099E80            ; 02099E6C 030000ea
.loc_02099E70:
	cmp      r1, #1                   ; 02099E70 010051e3
	movne    r0, r5                   ; 02099E74 0500a011
	bne      .loc_02099E80            ; 02099E78 0000001a
	bl       Sub_02080EAC             ; 02099E7C 0a9cffeb
.loc_02099E80:
	mov      r4, #0                   ; 02099E80 0040a0e3
	str      r0, [sl, #0x30]          ; 02099E84 30008ae5
	mov      r0, r4                   ; 02099E88 0400a0e1
	bl       ResourceRefAcquire       ; 02099E8C a6bbffeb
	mov      r0, #4                   ; 02099E90 0400a0e3
	bl       ResourceRefAcquire       ; 02099E94 a4bbffeb
	ldr      r0, [r6]                 ; 02099E98 000096e5
	bl       Thunk_02088128           ; 02099E9C a1b8ffeb
	mov      r0, #4                   ; 02099EA0 0400a0e3
	ldr      r1, [sl, #0x8c]          ; 02099EA4 8c109ae5
	sub      r0, r0, #5               ; 02099EA8 050040e2
	str      r0, [r1]                 ; 02099EAC 000081e5
	str      r4, [sl, #0x34]          ; 02099EB0 34408ae5
	str      r4, [sl, #0x84]          ; 02099EB4 84408ae5
	strh     r0, [sl, #0x88]          ; 02099EB8 b808cae1


Sub_02099EBC::
; Uses multiply instructions
; arm at 0x02099EBC, 0x20C bytes
; calls: Sub_02099EBC, Sub_02088154, Sub_02080DF8, Sub_02080E48, Sub_02087A8C, HeapAlloc, AllocCountInc, Thunk_02088E5C ...
; called from 1 known site(s)
	.arm
	ldr      r0, [sl, #0x8c]          ; 02099EBC 8c009ae5
	add      r0, r0, r4, lsl #2       ; 02099EC0 040180e0
	add      r4, r4, #1               ; 02099EC4 014084e2
	str      r5, [r0, #0x34]          ; 02099EC8 345080e5
	cmp      r4, #6                   ; 02099ECC 060054e3
	blt      Sub_02099EBC             ; 02099ED0 f9ffffba
	ldr      r0, [sl, #0x4c]          ; 02099ED4 4c009ae5
	mvn      r4, #0                   ; 02099ED8 0040e0e3
	cmp      r0, r4                   ; 02099EDC 040050e1
	bne      .loc_02099F1C            ; 02099EE0 0d00001a
	ldr      r0, [r6]                 ; 02099EE4 000096e5
	bl       Sub_02088154             ; 02099EE8 99b8ffeb
	ldr      r2, [sl, #0x44]          ; 02099EEC 44209ae5
	mov      r1, r0                   ; 02099EF0 0010a0e1
	cmp      r2, #0                   ; 02099EF4 000052e3
	ldr      r0, [sl, #0x48]          ; 02099EF8 48009ae5
	bne      .loc_02099F08            ; 02099EFC 0100001a
	bl       Sub_02080DF8             ; 02099F00 bc9bffeb
	b        .loc_02099F18            ; 02099F04 030000ea
.loc_02099F08:
	cmp      r2, #1                   ; 02099F08 010052e3
	addne    r0, r4, #0x10000         ; 02099F0C 01088412
	bne      .loc_02099F18            ; 02099F10 0000001a
	bl       Sub_02080E48             ; 02099F14 cb9bffeb
.loc_02099F18:
	str      r0, [sl, #0x4c]          ; 02099F18 4c008ae5
.loc_02099F1C:
	ldr      r0, [sl, #0x4c]          ; 02099F1C 4c009ae5
	mov      r4, #6                   ; 02099F20 0640a0e3
	str      r0, [sp]                 ; 02099F24 00008de5
	ldrb     r1, [sl, #0x2c]          ; 02099F28 2c10dae5
	mov      r0, r4                   ; 02099F2C 0400a0e1
	stmib    sp, {r1, r5}             ; 02099F30 22008de9
	str      r5, [sp, #0xc]           ; 02099F34 0c508de5
	ldr      r1, [sl, #0x44]          ; 02099F38 44109ae5
	ldr      r2, [sl, #0x48]          ; 02099F3C 48209ae5
	ldr      r3, [r6]                 ; 02099F40 003096e5
	bl       Sub_02087A8C             ; 02099F44 d0b6ffeb
	ldrsh    r7, [r6, #0x38]          ; 02099F48 f873d6e1
	sub      r0, r4, #7               ; 02099F4C 070044e2
	cmp      r7, r0                   ; 02099F50 000057e1
	beq      .loc_0209A0AC            ; 02099F54 5400000a
	ldr      r0, [pc, #0x4d4]         ; 02099F58 d4049fe5
	ldr      r4, [r6, #0x34]          ; 02099F5C 344096e5
	ldr      r0, [r0]                 ; 02099F60 000090e5
	mov      r3, #0x14                ; 02099F64 1430a0e3
	mov      r1, #0x50                ; 02099F68 5010a0e3
	mov      r2, #4                   ; 02099F6C 0420a0e3
	smlabb   r7, r7, r3, r4           ; 02099F70 874307e1
	bl       HeapAlloc                ; 02099F74 d439feeb
	movs     r4, r0                   ; 02099F78 0040b0e1
	beq      .loc_02099F84            ; 02099F7C 0000000a
	bl       AllocCountInc            ; 02099F80 6480ffeb
.loc_02099F84:
	str      r4, [sl, #0x84]          ; 02099F84 84408ae5
	ldrsh    r3, [r7, #8]             ; 02099F88 f830d7e1
	ldrsh    r1, [r7, #0xa]           ; 02099F8C fa10d7e1
	ldr      r2, [sl, #0x44]          ; 02099F90 44209ae5
	ldr      r0, [sl, #0x48]          ; 02099F94 48009ae5
	smulbb   r1, r3, r1               ; 02099F98 830161e1
	lsl      r1, r1, #0x10            ; 02099F9C 0118a0e1
	cmp      r2, #0                   ; 02099FA0 000052e3
	lsr      r1, r1, #0x10            ; 02099FA4 2118a0e1
	bne      .loc_02099FB4            ; 02099FA8 0100001a
	bl       Sub_02080DF8             ; 02099FAC 919bffeb
	b        .loc_02099FC4            ; 02099FB0 030000ea
.loc_02099FB4:
	cmp      r2, #1                   ; 02099FB4 010052e3
	ldrne    r0, [pc, #0x478]         ; 02099FB8 78049f15
	bne      .loc_02099FC4            ; 02099FBC 0000001a
	bl       Sub_02080E48             ; 02099FC0 a09bffeb
.loc_02099FC4:
	ldr      r1, [sl, #0x4c]          ; 02099FC4 4c109ae5
	strh     r0, [sl, #0x80]          ; 02099FC8 b008cae1
	str      r1, [sp]                 ; 02099FCC 00108de5
	ldrb     r1, [sl, #0x2c]          ; 02099FD0 2c10dae5
	add      r0, r6, #4               ; 02099FD4 040086e2
	mov      r4, #1                   ; 02099FD8 0140a0e3
	str      r1, [sp, #4]             ; 02099FDC 04108de5
	str      r0, [sp, #8]             ; 02099FE0 08008de5
	str      r7, [sp, #0xc]           ; 02099FE4 0c708de5
	ldr      r1, [sl, #0x44]          ; 02099FE8 44109ae5
	ldr      r2, [sl, #0x48]          ; 02099FEC 48209ae5
	ldr      r3, [r6]                 ; 02099FF0 003096e5
	mov      r0, r4                   ; 02099FF4 0400a0e1
	bl       Sub_02087A8C             ; 02099FF8 a3b6ffeb
	ldr      r1, [sl, #0x44]          ; 02099FFC 44109ae5
	mov      r0, #0xa                 ; 0209A000 0a00a0e3
	str      r1, [sp, #0x7c]          ; 0209A004 7c108de5
	ldr      r1, [sl, #0x48]          ; 0209A008 48109ae5
	sub      r8, r0, #0xb             ; 0209A00C 0b8040e2
	str      r1, [sp, #0x80]          ; 0209A010 80108de5
	ldr      r2, [r7, #0xc]           ; 0209A014 0c2097e5
	add      r1, sp, #0x7c            ; 0209A018 7c108de2
	str      r2, [sp, #0x84]          ; 0209A01C 84208de5
	ldr      r2, [r7, #0x10]          ; 0209A020 102097e5
	str      r2, [sp, #0x88]          ; 0209A024 88208de5
	ldrb     r2, [sl, #0x2c]          ; 0209A028 2c20dae5
	str      r4, [sp, #0x90]          ; 0209A02C 90408de5
	str      r0, [sp, #0x94]          ; 0209A030 94008de5
	str      r2, [sp, #0x8c]          ; 0209A034 8c208de5
	ldrh     r2, [sl, #0x80]          ; 0209A038 b028dae1
	str      r2, [sp, #0x98]          ; 0209A03C 98208de5
	ldrsh    r3, [r7]                 ; 0209A040 f030d7e1
	ldrsh    r2, [r7, #4]             ; 0209A044 f420d7e1
	add      r2, r3, r2               ; 0209A048 022083e0
	strh     r2, [sp, #0xa0]          ; 0209A04C b02acde1
	ldrsh    r3, [r7, #2]             ; 0209A050 f230d7e1
	ldrsh    r2, [r7, #6]             ; 0209A054 f620d7e1
	add      r2, r3, r2               ; 0209A058 022083e0
	strh     r2, [sp, #0xa2]          ; 0209A05C b22acde1
	ldrsh    r2, [r7, #8]             ; 0209A060 f820d7e1
	strh     r2, [sp, #0x9c]          ; 0209A064 bc29cde1
	ldrsh    r2, [r7, #0xa]           ; 0209A068 fa20d7e1
	strh     r2, [sp, #0x9e]          ; 0209A06C be29cde1
	strh     r8, [sp, #0xaa]          ; 0209A070 ba8acde1
	strh     r0, [sp, #0xa4]          ; 0209A074 b40acde1
	ldr      r0, [sl, #0x84]          ; 0209A078 84009ae5
	bl       Thunk_02088E5C           ; 0209A07C 76bbffeb
	ldr      r4, [sl, #0x84]          ; 0209A080 84409ae5
	mov      r1, #0                   ; 0209A084 0010a0e3
	str      r8, [sp]                 ; 0209A088 00808de5
	ldr      r2, [sl, #0x7c]          ; 0209A08C 7c209ae5
	mov      r0, r4                   ; 0209A090 0400a0e1
	str      r2, [sp, #4]             ; 0209A094 04208de5
	mov      r2, r1                   ; 0209A098 0120a0e1
	mov      r3, r1                   ; 0209A09C 0130a0e1
	bl       Sub_0208927C             ; 0209A0A0 75bcffeb
	mov      r0, r4                   ; 0209A0A4 0400a0e1
	bl       Sub_020892A4             ; 0209A0A8 7dbcffeb
.loc_0209A0AC:
	ldrsh    r0, [r6, #0x3a]          ; 0209A0AC fa03d6e1
	mov      sb, #0                   ; 0209A0B0 0090a0e3
	cmp      r0, #0                   ; 0209A0B4 000050e3
	ble      Sub_0209A268             ; 0209A0B8 6a0000da
	ldr      r0, [pc, #0x374]         ; 0209A0BC 74039fe5
	add      fp, r6, #0xc             ; 0209A0C0 0cb086e2
	sub      r4, r0, #0x10000         ; 0209A0C4 014840e2


Sub_0209A0C8::
; Uses multiply instructions
; arm at 0x0209A0C8, 0x1A0 bytes
; calls: HeapAlloc, AllocCountInc, Sub_02080DF8, Sub_02080E48, Sub_02087A8C, Thunk_02088E5C, Sub_0208927C, Sub_020892A4 ...
; called from 1 known site(s)
	.arm
	ldrsh    r2, [r6, #0x3c]          ; 0209A0C8 fc23d6e1
	ldr      r0, [pc, #0x360]         ; 0209A0CC 60039fe5
	ldr      r7, [r6, #0x34]          ; 0209A0D0 347096e5
	add      r3, r2, sb               ; 0209A0D4 093082e0
	mov      r2, #0x14                ; 0209A0D8 1420a0e3
	mla      r7, r3, r2, r7           ; 0209A0DC 937227e0
	ldr      r0, [r0]                 ; 0209A0E0 000090e5
	mov      r1, #0x50                ; 0209A0E4 5010a0e3
	mov      r2, #4                   ; 0209A0E8 0420a0e3
	bl       HeapAlloc                ; 0209A0EC 7639feeb
	movs     r8, r0                   ; 0209A0F0 0080b0e1
	beq      .loc_0209A0FC            ; 0209A0F4 0000000a
	bl       AllocCountInc            ; 0209A0F8 0680ffeb
.loc_0209A0FC:
	ldr      r0, [sl, #0x8c]          ; 0209A0FC 8c009ae5
	add      r0, r0, sb, lsl #2       ; 0209A100 090180e0
	str      r8, [r0, #0x34]          ; 0209A104 348080e5
	ldrsh    r3, [r7, #8]             ; 0209A108 f830d7e1
	ldrsh    r1, [r7, #0xa]           ; 0209A10C fa10d7e1
	ldr      r0, [sl, #0x48]          ; 0209A110 48009ae5
	ldr      r2, [sl, #0x44]          ; 0209A114 44209ae5
	smulbb   r1, r3, r1               ; 0209A118 830161e1
	lsl      r1, r1, #0x10            ; 0209A11C 0118a0e1
	lsr      r1, r1, #0x10            ; 0209A120 2118a0e1
	cmp      r2, #0                   ; 0209A124 000052e3
	bne      .loc_0209A134            ; 0209A128 0100001a
	bl       Sub_02080DF8             ; 0209A12C 319bffeb
	b        .loc_0209A144            ; 0209A130 030000ea
.loc_0209A134:
	cmp      r2, #1                   ; 0209A134 010052e3
	ldrne    r0, [pc, #0x2f8]         ; 0209A138 f8029f15
	bne      .loc_0209A144            ; 0209A13C 0000001a
	bl       Sub_02080E48             ; 0209A140 409bffeb
.loc_0209A144:
	ldr      r2, [sl, #0x8c]          ; 0209A144 8c209ae5
	add      r1, fp, sb, lsl #3       ; 0209A148 89118be0
	add      r2, r2, sb, lsl #2       ; 0209A14C 092182e0
	str      r0, [r2, #0x1c]          ; 0209A150 1c0082e5
	ldr      r2, [sl, #0x4c]          ; 0209A154 4c209ae5
	mov      r0, #1                   ; 0209A158 0100a0e3
	str      r2, [sp]                 ; 0209A15C 00208de5
	ldrb     r2, [sl, #0x2c]          ; 0209A160 2c20dae5
	str      r2, [sp, #4]             ; 0209A164 04208de5
	str      r1, [sp, #8]             ; 0209A168 08108de5
	str      r7, [sp, #0xc]           ; 0209A16C 0c708de5
	ldr      r1, [sl, #0x44]          ; 0209A170 44109ae5
	ldr      r2, [sl, #0x48]          ; 0209A174 48209ae5
	ldr      r3, [r6]                 ; 0209A178 003096e5
	bl       Sub_02087A8C             ; 0209A17C 42b6ffeb
	ldr      r0, [sl, #0x44]          ; 0209A180 44009ae5
	str      r0, [sp, #0x4c]          ; 0209A184 4c008de5
	ldr      r0, [sl, #0x48]          ; 0209A188 48009ae5
	str      r0, [sp, #0x50]          ; 0209A18C 50008de5
	ldr      r0, [r7, #0xc]           ; 0209A190 0c0097e5
	str      r0, [sp, #0x54]          ; 0209A194 54008de5
	ldr      r0, [r7, #0x10]          ; 0209A198 100097e5
	str      r0, [sp, #0x58]          ; 0209A19C 58008de5
	ldrb     r0, [sl, #0x2c]          ; 0209A1A0 2c00dae5
	str      r0, [sp, #0x5c]          ; 0209A1A4 5c008de5
	ldr      r1, [sl, #0x28]          ; 0209A1A8 28109ae5
	mov      r0, #0x800               ; 0209A1AC 020ba0e3
	tst      r1, r0, lsl sb           ; 0209A1B0 100911e1
	movne    r0, #4                   ; 0209A1B4 0400a013
	strne    r0, [sp, #0x60]          ; 0209A1B8 60008d15
	moveq    r0, #1                   ; 0209A1BC 0100a003
	streq    r0, [sp, #0x60]          ; 0209A1C0 60008d05
	mov      r0, #0xa                 ; 0209A1C4 0a00a0e3
	strh     r0, [sp, #0x74]          ; 0209A1C8 b407cde1
	add      r0, sb, #0xb             ; 0209A1CC 0b0089e2
	strh     r4, [sp, #0x7a]          ; 0209A1D0 ba47cde1
	str      r0, [sp, #0x64]          ; 0209A1D4 64008de5
	ldr      r0, [sl, #0x8c]          ; 0209A1D8 8c009ae5
	add      r1, sp, #0x4c            ; 0209A1DC 4c108de2
	add      r0, r0, sb, lsl #2       ; 0209A1E0 090180e0
	ldr      r2, [r0, #0x1c]          ; 0209A1E4 1c2090e5
	str      r2, [sp, #0x68]          ; 0209A1E8 68208de5
	ldrsh    r3, [r7]                 ; 0209A1EC f030d7e1
	ldrsh    r2, [r7, #4]             ; 0209A1F0 f420d7e1
	add      r2, r3, r2               ; 0209A1F4 022083e0
	strh     r2, [sp, #0x70]          ; 0209A1F8 b027cde1
	ldrsh    r3, [r7, #2]             ; 0209A1FC f230d7e1
	ldrsh    r2, [r7, #6]             ; 0209A200 f620d7e1
	add      r2, r3, r2               ; 0209A204 022083e0
	strh     r2, [sp, #0x72]          ; 0209A208 b227cde1
	ldrsh    r2, [r7, #8]             ; 0209A20C f820d7e1
	strh     r2, [sp, #0x6c]          ; 0209A210 bc26cde1
	ldrsh    r2, [r7, #0xa]           ; 0209A214 fa20d7e1
	strh     r2, [sp, #0x6e]          ; 0209A218 be26cde1
	ldr      r0, [r0, #0x34]          ; 0209A21C 340090e5
	bl       Thunk_02088E5C           ; 0209A220 0dbbffeb
	ldr      r0, [sl, #0x8c]          ; 0209A224 8c009ae5
	mov      r1, r5                   ; 0209A228 0510a0e1
	add      r0, r0, sb, lsl #2       ; 0209A22C 090180e0
	ldr      r7, [r0, #0x34]          ; 0209A230 347090e5
	mov      r2, r5                   ; 0209A234 0520a0e1
	str      r4, [sp]                 ; 0209A238 00408de5
	ldr      r3, [r0, #4]             ; 0209A23C 043090e5
	mov      r0, r7                   ; 0209A240 0700a0e1
	str      r3, [sp, #4]             ; 0209A244 04308de5
	mov      r3, r5                   ; 0209A248 0530a0e1
	bl       Sub_0208927C             ; 0209A24C 0abcffeb
	mov      r0, r7                   ; 0209A250 0700a0e1
	bl       Sub_020892A4             ; 0209A254 12bcffeb
	ldrsh    r0, [r6, #0x3a]          ; 0209A258 fa03d6e1
	add      sb, sb, #1               ; 0209A25C 019089e2
	cmp      sb, r0                   ; 0209A260 000059e1
	blt      Sub_0209A0C8             ; 0209A264 97ffffba


Sub_0209A268::
; General logic (not yet identified)
; arm at 0x0209A268, 0x3C bytes
; calls: Sub_0209AAC0, Sub_02097B54, Sub_0209A3A4
; called from 1 known site(s)
	.arm
	ldrsh    r1, [sl, #0x26]          ; 0209A268 f612dae1
	mov      r0, sl                   ; 0209A26C 0a00a0e1
	bl       Sub_0209AAC0             ; 0209A270 120200eb
	add      r0, sl, #0x3c            ; 0209A274 3c008ae2
	str      r0, [sp]                 ; 0209A278 00008de5
	ldrsh    r1, [r6, #0x3a]          ; 0209A27C fa13d6e1
	ldrsh    r2, [sl, #0x26]          ; 0209A280 f622dae1
	; func pointer
	ldr      r3, [pc, #0x1b0]         ; 0209A284 b0319fe5
	mov      r0, #3                   ; 0209A288 0300a0e3
	bl       Sub_02097B54             ; 0209A28C 30f6ffeb
	str      r0, [sl, #0x38]          ; 0209A290 38008ae5
	ldrsh    r0, [r6, #0x3a]          ; 0209A294 fa03d6e1
	mov      r7, #0                   ; 0209A298 0070a0e3
	cmp      r0, #0                   ; 0209A29C 000050e3
	ble      Sub_0209A3A4             ; 0209A2A0 3f0000da


Sub_0209A2A4::
; Uses multiply instructions
; Contains a loop
; arm at 0x0209A2A4, 0x100 bytes
; calls: Sub_02098D04, Sub_02098A70, Sub_0209A2A4
; called from 1 known site(s)
	.arm
	ldr      r1, [sl, #0x28]          ; 0209A2A4 28109ae5
	mov      r0, #0x800               ; 0209A2A8 020ba0e3
	tst      r1, r0, lsl r7           ; 0209A2AC 100711e1
	beq      .loc_0209A2C0            ; 0209A2B0 0200000a
	tst      r1, #0x20000             ; 0209A2B4 020811e3
	movne    r5, #8                   ; 0209A2B8 0850a013
	bne      .loc_0209A2C4            ; 0209A2BC 0000001a
.loc_0209A2C0:
	mov      r5, #0                   ; 0209A2C0 0050a0e3
.loc_0209A2C4:
	ldrsh    r1, [r6, #0x3c]          ; 0209A2C4 fc13d6e1
	mov      r0, #0x14                ; 0209A2C8 1400a0e3
	sub      r3, sp, #8               ; 0209A2CC 08304de2
	add      r1, r1, r7               ; 0209A2D0 071081e0
	mul      r2, r1, r0               ; 0209A2D4 910002e0
	ldr      r1, [r6, #0x34]          ; 0209A2D8 341096e5
	add      r4, sp, #0x18            ; 0209A2DC 18408de2
	add      r0, r1, r2               ; 0209A2E0 020081e0
	ldrsh    sb, [r1, r2]             ; 0209A2E4 f29091e1
	ldrsh    r8, [r0, #4]             ; 0209A2E8 f480d0e1
	ldrsh    r2, [r0, #8]             ; 0209A2EC f820d0e1
	ldrsh    r1, [r0, #0xa]           ; 0209A2F0 fa10d0e1
	add      r8, sb, r8               ; 0209A2F4 088089e0
	strh     r8, [sp, #0x10]          ; 0209A2F8 b081cde1
	strh     r2, [sp, #0x14]          ; 0209A2FC b421cde1
	strh     r1, [sp, #0x16]          ; 0209A300 b611cde1
	ldrsh    r8, [r0, #2]             ; 0209A304 f280d0e1
	ldrsh    r2, [r0, #6]             ; 0209A308 f620d0e1
	ldrh     r0, [sp, #0x10]          ; 0209A30C b001dde1
	ldrh     r1, [sp, #0x14]          ; 0209A310 b411dde1
	add      r2, r8, r2               ; 0209A314 022088e0
	strh     r2, [sp, #0x12]          ; 0209A318 b221cde1
	strh     r0, [r3]                 ; 0209A31C b000c3e1
	ldrh     r2, [sp, #0x12]          ; 0209A320 b221dde1
	ldrh     r0, [sp, #0x16]          ; 0209A324 b601dde1
	strh     r2, [r3, #2]             ; 0209A328 b220c3e1
	strh     r1, [r3, #4]             ; 0209A32C b410c3e1
	strh     r0, [r3, #6]             ; 0209A330 b600c3e1
	ldm      r3, {r1, r2}             ; 0209A334 060093e8
	mov      r0, r4                   ; 0209A338 0400a0e1
	mov      r3, #1                   ; 0209A33C 0130a0e3
	bl       Sub_02098D04             ; 0209A340 6ffaffeb
	str      r5, [sp, #4]             ; 0209A344 04508de5
	ldr      r0, [sl, #0x38]          ; 0209A348 38009ae5
	sub      r5, sp, #0xc             ; 0209A34C 0c504de2
	mov      r3, r5                   ; 0209A350 0530a0e1
	str      r0, [sp, #8]             ; 0209A354 08008de5
	mov      r2, #4                   ; 0209A358 0420a0e3
.loc_0209A35C:
	ldrh     r1, [r4]                 ; 0209A35C b010d4e1
	ldrh     r0, [r4, #2]             ; 0209A360 b200d4e1
	add      r4, r4, #4               ; 0209A364 044084e2
	subs     r2, r2, #1               ; 0209A368 012052e2
	strh     r0, [r3, #2]             ; 0209A36C b200c3e1
	strh     r1, [r3], #4             ; 0209A370 b410c3e0
	bne      .loc_0209A35C            ; 0209A374 f8ffff1a
	lsl      r0, r7, #0x10            ; 0209A378 0708a0e1
	asr      r0, r0, #0x10            ; 0209A37C 4008a0e1
	ldm      r5, {r1, r2, r3}         ; 0209A380 0e0095e8
	bl       Sub_02098A70             ; 0209A384 b9f9ffeb
	ldr      r1, [sl, #0x8c]          ; 0209A388 8c109ae5
	add      r1, r1, r7, lsl #2       ; 0209A38C 071181e0
	str      r0, [r1, #0x4c]          ; 0209A390 4c0081e5
	ldrsh    r0, [r6, #0x3a]          ; 0209A394 fa03d6e1
	add      r7, r7, #1               ; 0209A398 017087e2
	cmp      r7, r0                   ; 0209A39C 000057e1
	blt      Sub_0209A2A4             ; 0209A3A0 bfffffba


Sub_0209A3A4::
; General logic (not yet identified)
; arm at 0x0209A3A4, 0xA4 bytes
; calls: ObjCreate, ObjFlagsSet
; called from 1 known site(s)
	.arm
	ldr      r0, [sl, #0x28]          ; 0209A3A4 28009ae5
	tst      r0, #0x40000             ; 0209A3A8 010710e3
	beq      .loc_0209A400            ; 0209A3AC 1300000a
	ldr      r0, [pc, #0x88]          ; 0209A3B0 88009fe5
	mov      r3, #0                   ; 0209A3B4 0030a0e3
	str      r0, [sp, #0x28]          ; 0209A3B8 28008de5
	ldr      r4, [sl, #0x8c]          ; 0209A3BC 8c409ae5
	add      r1, sp, #0x28            ; 0209A3C0 28108de2
	ldrsh    r2, [r4, #0x66]          ; 0209A3C4 f626d4e1
	ldr      r0, [pc, #0x74]          ; 0209A3C8 74009fe5
	str      r2, [sp, #0x2c]          ; 0209A3CC 2c208de5
	ldrsh    r2, [r4, #0x68]          ; 0209A3D0 f826d4e1
	str      r2, [sp, #0x30]          ; 0209A3D4 30208de5
	strb     r3, [sp, #0x40]          ; 0209A3D8 4030cde5
	strb     r3, [sp, #0x41]          ; 0209A3DC 4130cde5
	str      r1, [sp]                 ; 0209A3E0 00108de5
	ldr      r2, [sl, #0x8c]          ; 0209A3E4 8c209ae5
	ldr      r1, [sl, #0x44]          ; 0209A3E8 44109ae5
	ldrb     r2, [r2, #0x64]          ; 0209A3EC 6420d2e5
	bl       ObjCreate                ; 0209A3F0 6da9ffeb
	ldr      r1, [sl, #0x8c]          ; 0209A3F4 8c109ae5
	str      r0, [r1, #0x6c]          ; 0209A3F8 6c0081e5
	b        .loc_0209A410            ; 0209A3FC 030000ea
.loc_0209A400:
	tst      r0, #0x800000            ; 0209A400 020510e3
	ldrne    r1, [sl, #0x6c]          ; 0209A404 6c109a15
	ldrne    r0, [sl, #0x8c]          ; 0209A408 8c009a15
	strne    r1, [r0, #0x6c]          ; 0209A40C 6c108015
.loc_0209A410:
	ldr      r0, [sl, #0x8c]          ; 0209A410 8c009ae5
	ldr      r0, [r0, #0x6c]          ; 0209A414 6c0090e5
	cmn      r0, #1                   ; 0209A418 010070e3
	addeq    sp, sp, #0xac            ; 0209A41C acd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0209A420 f08fbd08
	mov      r1, #2                   ; 0209A424 0210a0e3
	bl       ObjFlagsSet              ; 0209A428 15abffeb
	add      sp, sp, #0xac            ; 0209A42C acd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0209A430 f08fbde8
	.word    0x02173614          ; 0209A434
	.word    0x0000FFFF          ; 0209A438
	; func pointer -> Sub_0209A7C0
	.word    0x0209A7C0          ; 0209A43C
	.word    0x00020061          ; 0209A440
	.word    0x0000070F          ; 0209A444


Sub_0209A448::
; General logic (not yet identified)
; arm at 0x0209A448, 0xB4 bytes
; calls: TaskGetCurrent, GfxDrawClipped, ObjDestroy, GfxResourceFree, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0209A448 f8412de9
	sub      sp, sp, #0xc             ; 0209A44C 0cd04de2
	bl       TaskGetCurrent           ; 0209A450 3a7bffeb
	mov      r4, r0                   ; 0209A454 0040a0e1
	mov      r6, #0                   ; 0209A458 0060a0e3
	ldr      r5, [r4, #0x54]          ; 0209A45C 545094e5
	mov      r0, #0x20                ; 0209A460 2000a0e3
	str      r0, [sp]                 ; 0209A464 00008de5
	stmib    sp, {r0, r6}             ; 0209A468 41008de9
	ldr      r0, [r4, #0x44]          ; 0209A46C 440094e5
	ldr      r1, [r4, #0x48]          ; 0209A470 481094e5
	mov      r2, r6                   ; 0209A474 0620a0e1
	mov      r3, r6                   ; 0209A478 0630a0e1
	bl       GfxDrawClipped           ; 0209A47C 1c8cffeb
	ldr      r0, [r4, #0x8c]          ; 0209A480 8c0094e5
	sub      r1, r6, #1               ; 0209A484 011046e2
	ldr      r0, [r0]                 ; 0209A488 000090e5
	cmp      r0, r1                   ; 0209A48C 010050e1
	beq      .loc_0209A498            ; 0209A490 0000000a
	bl       ObjDestroy               ; 0209A494 42aaffeb
.loc_0209A498:
	ldr      r0, [r4, #0x28]          ; 0209A498 280094e5
	tst      r0, #0x800000            ; 0209A49C 020510e3
	bne      .loc_0209A4B8            ; 0209A4A0 0400001a
	ldr      r0, [r4, #0x8c]          ; 0209A4A4 8c0094e5
	ldr      r0, [r0, #0x6c]          ; 0209A4A8 6c0090e5
	cmn      r0, #1                   ; 0209A4AC 010070e3
	beq      .loc_0209A4B8            ; 0209A4B0 0000000a
	bl       ObjDestroy               ; 0209A4B4 3aaaffeb
.loc_0209A4B8:
	ldr      r0, [r4, #0x84]          ; 0209A4B8 840094e5
	cmp      r0, #0                   ; 0209A4BC 000050e3
	beq      .loc_0209A4E8            ; 0209A4C0 0800000a
	bl       GfxResourceFree          ; 0209A4C4 53bbffeb
	ldr      r6, [r4, #0x84]          ; 0209A4C8 846094e5
	cmp      r6, #0                   ; 0209A4CC 000056e3
	beq      .loc_0209A4D8            ; 0209A4D0 0000000a
	bl       AllocCountDec            ; 0209A4D4 157fffeb
.loc_0209A4D8:
	ldr      r0, [pc, #0xf4]          ; 0209A4D8 f4009fe5
	mov      r1, r6                   ; 0209A4DC 0610a0e1
	ldr      r0, [r0]                 ; 0209A4E0 000090e5
	bl       HeapFree                 ; 0209A4E4 8438feeb
.loc_0209A4E8:
	ldr      r0, [r4, #0x5c]          ; 0209A4E8 5c0094e5
	cmp      r0, #0                   ; 0209A4EC 000050e3
	beq      .loc_0209A544            ; 0209A4F0 1300000a
	ldr      r7, [pc, #0xd8]          ; 0209A4F4 d8709fe5
	mov      r6, #0                   ; 0209A4F8 0060a0e3


Sub_0209A4FC::
; General logic (not yet identified)
; arm at 0x0209A4FC, 0xE0 bytes
; calls: GfxResourceFree, AllocCountDec, HeapFree, Sub_0209A4FC, ResourceRefRelease, Thunk_02088148, Sub_0208AFC0, Sub_02080EC0 ...
; called from 1 known site(s)
	.arm
	ldr      r0, [r4, #0x8c]          ; 0209A4FC 8c0094e5
	add      r0, r0, r6, lsl #2       ; 0209A500 060180e0
	ldr      r0, [r0, #0x34]          ; 0209A504 340090e5
	cmp      r0, #0                   ; 0209A508 000050e3
	beq      .loc_0209A538            ; 0209A50C 0900000a
	bl       GfxResourceFree          ; 0209A510 40bbffeb
	ldr      r0, [r4, #0x8c]          ; 0209A514 8c0094e5
	add      r0, r0, r6, lsl #2       ; 0209A518 060180e0
	ldr      r8, [r0, #0x34]          ; 0209A51C 348090e5
	cmp      r8, #0                   ; 0209A520 000058e3
	beq      .loc_0209A52C            ; 0209A524 0000000a
	bl       AllocCountDec            ; 0209A528 007fffeb
.loc_0209A52C:
	ldr      r0, [r7]                 ; 0209A52C 000097e5
	mov      r1, r8                   ; 0209A530 0810a0e1
	bl       HeapFree                 ; 0209A534 7038feeb
.loc_0209A538:
	add      r6, r6, #1               ; 0209A538 016086e2
	cmp      r6, #6                   ; 0209A53C 060056e3
	blt      Sub_0209A4FC             ; 0209A540 edffffba
.loc_0209A544:
	mov      r0, #0                   ; 0209A544 0000a0e3
	bl       ResourceRefRelease       ; 0209A548 15baffeb
	mov      r0, #4                   ; 0209A54C 0400a0e3
	bl       ResourceRefRelease       ; 0209A550 13baffeb
	ldr      r0, [r5]                 ; 0209A554 000095e5
	bl       Thunk_02088148           ; 0209A558 fab6ffeb
	ldr      r0, [r4, #0x34]          ; 0209A55C 340094e5
	bl       Sub_0208AFC0             ; 0209A560 96c2ffeb
	ldr      r2, [r4, #0x44]          ; 0209A564 442094e5
	ldr      r1, [r4, #0x30]          ; 0209A568 301094e5
	cmp      r2, #0                   ; 0209A56C 000052e3
	ldr      r0, [r4, #0x48]          ; 0209A570 480094e5
	bne      .loc_0209A580            ; 0209A574 0100001a
	bl       Sub_02080EC0             ; 0209A578 509affeb
	b        .loc_0209A58C            ; 0209A57C 020000ea
.loc_0209A580:
	cmp      r2, #1                   ; 0209A580 010052e3
	bne      .loc_0209A58C            ; 0209A584 0000001a
	bl       Sub_02080ED8             ; 0209A588 529affeb
.loc_0209A58C:
	ldr      r0, [r4, #0x28]          ; 0209A58C 280094e5
	tst      r0, #0x40000000          ; 0209A590 010110e3
	beq      .loc_0209A5A0            ; 0209A594 0100000a
	ldr      r0, [r4, #0x58]          ; 0209A598 580094e5
	bl       Sub_020A5530             ; 0209A59C e32b00eb
.loc_0209A5A0:
	ldr      r4, [r4, #0x8c]          ; 0209A5A0 8c4094e5
	cmp      r4, #0                   ; 0209A5A4 000054e3
	beq      .loc_0209A5B0            ; 0209A5A8 0000000a
	bl       AllocCountDec            ; 0209A5AC df7effeb
.loc_0209A5B0:
	ldr      r0, [pc, #0x1c]          ; 0209A5B0 1c009fe5
	mov      r1, r4                   ; 0209A5B4 0410a0e1
	ldr      r0, [r0]                 ; 0209A5B8 000090e5
	bl       HeapFree                 ; 0209A5BC 4e38feeb
	ldr      r0, [pc, #0x10]          ; 0209A5C0 10009fe5
	mov      r1, #0                   ; 0209A5C4 0010a0e3
	str      r1, [r0]                 ; 0209A5C8 001080e5
	add      sp, sp, #0xc             ; 0209A5CC 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0209A5D0 f881bde8
	.word    0x02173614          ; 0209A5D4
	.word    0x02232764          ; 0209A5D8


Sub_0209A5DC::
; General logic (not yet identified)
; arm at 0x0209A5DC, 0x1E4 bytes
; calls: ObjFlagsSet, ObjFlagsClear, Sub_02098830, Sub_0209879C, Sub_02098704, Sub_02098730, Sub_02098DB4, Sub_0208C1D4 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209A5DC 70402de9
	ldr      r1, [pc, #0x1d0]         ; 0209A5E0 d0119fe5
	mov      r6, r0                   ; 0209A5E4 0060a0e1
	ldr      r4, [r1]                 ; 0209A5E8 004091e5
	ldr      r0, [r4, #0x28]          ; 0209A5EC 280094e5
	tst      r0, #0x4000000           ; 0209A5F0 010310e3
	ldr      r0, [r4, #0x8c]          ; 0209A5F4 8c0094e5
	ldr      r0, [r0, #0x6c]          ; 0209A5F8 6c0090e5
	beq      .loc_0209A614            ; 0209A5FC 0400000a
	cmn      r0, #1                   ; 0209A600 010070e3
	popeq    {r4, r5, r6, pc}         ; 0209A604 7080bd08
	mov      r1, #2                   ; 0209A608 0210a0e3
	bl       ObjFlagsSet              ; 0209A60C 9caaffeb
	pop      {r4, r5, r6, pc}         ; 0209A610 7080bde8
.loc_0209A614:
	cmn      r0, #1                   ; 0209A614 010070e3
	beq      .loc_0209A624            ; 0209A618 0100000a
	mov      r1, #2                   ; 0209A61C 0210a0e3
	bl       ObjFlagsClear            ; 0209A620 a1aaffeb
.loc_0209A624:
	ldr      r0, [r4, #0x28]          ; 0209A624 280094e5
	tst      r0, #0x2000000           ; 0209A628 020410e3
	beq      .loc_0209A644            ; 0209A62C 0400000a
	ldr      r0, [r6, #0x30]          ; 0209A630 300096e5
	bl       Sub_02098830             ; 0209A634 7df8ffeb
	ldr      r0, [r6, #0x30]          ; 0209A638 300096e5
	ldr      r1, [r4, #0x60]          ; 0209A63C 601094e5
	bl       Sub_0209879C             ; 0209A640 55f8ffeb
.loc_0209A644:
	ldr      r0, [r6, #4]             ; 0209A644 040096e5
	cmp      r0, #2                   ; 0209A648 020050e3
	mov      r0, r6                   ; 0209A64C 0600a0e1
	bge      .loc_0209A684            ; 0209A650 0b0000aa
	mov      r1, #3                   ; 0209A654 0310a0e3
	bl       Sub_02098704             ; 0209A658 29f8ffeb
	cmp      r0, #0                   ; 0209A65C 000050e3
	bne      .loc_0209A674            ; 0209A660 0300001a
	mov      r0, r6                   ; 0209A664 0600a0e1
	bl       Sub_02098730             ; 0209A668 30f8ffeb
	cmp      r0, #0                   ; 0209A66C 000050e3
	beq      .loc_0209A67C            ; 0209A670 0100000a
.loc_0209A674:
	mov      r5, #1                   ; 0209A674 0150a0e3
	b        .loc_0209A680            ; 0209A678 000000ea
.loc_0209A67C:
	mov      r5, #0                   ; 0209A67C 0050a0e3
.loc_0209A680:
	b        .loc_0209A6EC            ; 0209A680 190000ea
.loc_0209A684:
	mov      r1, #1                   ; 0209A684 0110a0e3
	bl       Sub_02098704             ; 0209A688 1df8ffeb
	cmp      r0, #0                   ; 0209A68C 000050e3
	bne      .loc_0209A6A4            ; 0209A690 0300001a
	mov      r0, r6                   ; 0209A694 0600a0e1
	bl       Sub_02098730             ; 0209A698 24f8ffeb
	cmp      r0, #0                   ; 0209A69C 000050e3
	beq      .loc_0209A6AC            ; 0209A6A0 0100000a
.loc_0209A6A4:
	mov      r5, #1                   ; 0209A6A4 0150a0e3
	b        .loc_0209A6B0            ; 0209A6A8 000000ea
.loc_0209A6AC:
	mov      r5, #0                   ; 0209A6AC 0050a0e3
.loc_0209A6B0:
	ldr      r0, [r4, #0x28]          ; 0209A6B0 280094e5
	tst      r0, #0x10000             ; 0209A6B4 010810e3
	beq      .loc_0209A6EC            ; 0209A6B8 0b00000a
	mov      r0, r6                   ; 0209A6BC 0600a0e1
	mov      r1, #2                   ; 0209A6C0 0210a0e3
	bl       Sub_02098704             ; 0209A6C4 0ef8ffeb
	cmp      r0, #0                   ; 0209A6C8 000050e3
	bne      .loc_0209A6E4            ; 0209A6CC 0400001a
	ldr      r0, [r4, #0x8c]          ; 0209A6D0 8c0094e5
	ldr      r0, [r0, #0x6c]          ; 0209A6D4 6c0090e5
	bl       Sub_02098DB4             ; 0209A6D8 b5f9ffeb
	cmp      r0, #0                   ; 0209A6DC 000050e3
	beq      .loc_0209A6EC            ; 0209A6E0 0100000a
.loc_0209A6E4:
	mov      r0, #1                   ; 0209A6E4 0100a0e3
	b        .loc_0209A6F0            ; 0209A6E8 000000ea
.loc_0209A6EC:
	mov      r0, #0                   ; 0209A6EC 0000a0e3
.loc_0209A6F0:
	cmp      r0, #0                   ; 0209A6F0 000050e3
	bne      .loc_0209A70C            ; 0209A6F4 0400001a
	ldr      r0, [r4, #0x8c]          ; 0209A6F8 8c0094e5
	ldr      r1, [r6, #8]             ; 0209A6FC 081096e5
	ldr      r0, [r0, #0x70]          ; 0209A700 700090e5
	cmp      r1, r0                   ; 0209A704 000051e1
	bne      .loc_0209A744            ; 0209A708 0d00001a
.loc_0209A70C:
	mov      r0, #2                   ; 0209A70C 0200a0e3
	bl       Sub_0208C1D4             ; 0209A710 afc6ffeb
	ldr      r0, [r6, #0x30]          ; 0209A714 300096e5
	bl       Sub_02098830             ; 0209A718 44f8ffeb
	ldr      r0, [r6, #0x30]          ; 0209A71C 300096e5
	ldr      r1, [r4, #0x60]          ; 0209A720 601094e5
	bl       Sub_0209879C             ; 0209A724 1cf8ffeb
	ldr      r1, [r4, #0x60]          ; 0209A728 601094e5
	ldr      r0, [pc, #0x88]          ; 0209A72C 88009fe5
	cmp      r1, r0                   ; 0209A730 000051e1
	popeq    {r4, r5, r6, pc}         ; 0209A734 7080bd08
	mov      r0, r4                   ; 0209A738 0400a0e1
	bl       Sub_0209A958             ; 0209A73C 850000eb
	pop      {r4, r5, r6, pc}         ; 0209A740 7080bde8
.loc_0209A744:
	cmp      r5, #0                   ; 0209A744 000055e3
	beq      .loc_0209A780            ; 0209A748 0c00000a
	mov      r0, #1                   ; 0209A74C 0100a0e3
	bl       Sub_0208C1D4             ; 0209A750 9fc6ffeb
	ldr      r0, [r4, #0x28]          ; 0209A754 280094e5
	ldr      r1, [r6, #0xc]           ; 0209A758 0c1096e5
	tst      r0, #0x400000            ; 0209A75C 010510e3
	ldr      r0, [r6, #0x30]          ; 0209A760 300096e5
	beq      .loc_0209A770            ; 0209A764 0100000a
	bl       Sub_020987D4             ; 0209A768 19f8ffeb
	b        .loc_0209A774            ; 0209A76C 000000ea
.loc_0209A770:
	bl       Sub_0209879C             ; 0209A770 09f8ffeb
.loc_0209A774:
	ldr      r0, [r6, #0x30]          ; 0209A774 300096e5
	bl       Sub_02098830             ; 0209A778 2cf8ffeb
	pop      {r4, r5, r6, pc}         ; 0209A77C 7080bde8
.loc_0209A780:
	mov      r0, r6                   ; 0209A780 0600a0e1
	bl       Sub_0209877C             ; 0209A784 fcf7ffeb
	cmp      r0, #0                   ; 0209A788 000050e3
	popeq    {r4, r5, r6, pc}         ; 0209A78C 7080bd08
	ldr      r0, [r4, #0x28]          ; 0209A790 280094e5
	tst      r0, #0x10000000          ; 0209A794 010210e3
	beq      .loc_0209A7A8            ; 0209A798 0200000a
	ldr      r0, [r6, #8]             ; 0209A79C 080096e5
	ldr      r1, [r4, #0x78]          ; 0209A7A0 781094e5
	blx      r1                       ; 0209A7A4 31ff2fe1
.loc_0209A7A8:
	ldr      r1, [r6, #8]             ; 0209A7A8 081096e5
	mov      r0, r4                   ; 0209A7AC 0400a0e1
	bl       Sub_0209A958             ; 0209A7B0 680000eb
	pop      {r4, r5, r6, pc}         ; 0209A7B4 7080bde8
	.word    0x02232764          ; 0209A7B8
	.word    0x0000270F          ; 0209A7BC


Sub_0209A7C0::
; General logic (not yet identified)
; arm at 0x0209A7C0, 0x198 bytes
; calls: ObjFlagsSet, ObjFlagsClear, Sub_02098830, Sub_0209879C, Sub_02098704, Sub_02098DB4, Sub_0208C1D4, Sub_0209AAC0 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209A7C0 38402de9
	ldr      r1, [pc, #0x184]         ; 0209A7C4 84119fe5
	mov      r5, r0                   ; 0209A7C8 0050a0e1
	ldr      r4, [r1]                 ; 0209A7CC 004091e5
	ldr      r0, [r4, #0x28]          ; 0209A7D0 280094e5
	tst      r0, #0x4000000           ; 0209A7D4 010310e3
	ldr      r0, [r4, #0x8c]          ; 0209A7D8 8c0094e5
	ldr      r0, [r0, #0x6c]          ; 0209A7DC 6c0090e5
	beq      .loc_0209A7F8            ; 0209A7E0 0400000a
	cmn      r0, #1                   ; 0209A7E4 010070e3
	popeq    {r3, r4, r5, pc}         ; 0209A7E8 3880bd08
	mov      r1, #2                   ; 0209A7EC 0210a0e3
	bl       ObjFlagsSet              ; 0209A7F0 23aaffeb
	pop      {r3, r4, r5, pc}         ; 0209A7F4 3880bde8
.loc_0209A7F8:
	cmn      r0, #1                   ; 0209A7F8 010070e3
	beq      .loc_0209A808            ; 0209A7FC 0100000a
	mov      r1, #2                   ; 0209A800 0210a0e3
	bl       ObjFlagsClear            ; 0209A804 28aaffeb
.loc_0209A808:
	ldr      r0, [r4, #0x28]          ; 0209A808 280094e5
	tst      r0, #0x2000000           ; 0209A80C 020410e3
	beq      .loc_0209A82C            ; 0209A810 0500000a
	ldr      r0, [r5, #0x30]          ; 0209A814 300095e5
	bl       Sub_02098830             ; 0209A818 04f8ffeb
	ldr      r0, [r5, #0x30]          ; 0209A81C 300095e5
	ldr      r1, [r4, #0x60]          ; 0209A820 601094e5
	bl       Sub_0209879C             ; 0209A824 dcf7ffeb
	pop      {r3, r4, r5, pc}         ; 0209A828 3880bde8
.loc_0209A82C:
	tst      r0, #0x10000             ; 0209A82C 010810e3
	beq      .loc_0209A894            ; 0209A830 1700000a
	mov      r0, r5                   ; 0209A834 0500a0e1
	mov      r1, #2                   ; 0209A838 0210a0e3
	bl       Sub_02098704             ; 0209A83C b0f7ffeb
	cmp      r0, #0                   ; 0209A840 000050e3
	bne      .loc_0209A85C            ; 0209A844 0400001a
	ldr      r0, [r4, #0x8c]          ; 0209A848 8c0094e5
	ldr      r0, [r0, #0x6c]          ; 0209A84C 6c0090e5
	bl       Sub_02098DB4             ; 0209A850 57f9ffeb
	cmp      r0, #0                   ; 0209A854 000050e3
	beq      .loc_0209A894            ; 0209A858 0d00000a
.loc_0209A85C:
	mov      r0, #2                   ; 0209A85C 0200a0e3
	bl       Sub_0208C1D4             ; 0209A860 5bc6ffeb
	ldr      r0, [r5, #0x30]          ; 0209A864 300095e5
	bl       Sub_02098830             ; 0209A868 f0f7ffeb
	ldr      r0, [r5, #0x30]          ; 0209A86C 300095e5
	ldr      r1, [r4, #0x60]          ; 0209A870 601094e5
	bl       Sub_0209879C             ; 0209A874 c8f7ffeb
	ldr      r1, [r4, #0x60]          ; 0209A878 601094e5
	ldr      r0, [pc, #0xd0]          ; 0209A87C d0009fe5
	cmp      r1, r0                   ; 0209A880 000051e1
	popeq    {r3, r4, r5, pc}         ; 0209A884 3880bd08
	mov      r0, r4                   ; 0209A888 0400a0e1
	bl       Sub_0209AAC0             ; 0209A88C 8b0000eb
	pop      {r3, r4, r5, pc}         ; 0209A890 3880bde8
.loc_0209A894:
	mov      r0, r5                   ; 0209A894 0500a0e1
	mov      r1, #1                   ; 0209A898 0110a0e3
	bl       Sub_02098704             ; 0209A89C 98f7ffeb
	cmp      r0, #0                   ; 0209A8A0 000050e3
	bne      .loc_0209A8B8            ; 0209A8A4 0300001a
	mov      r0, r5                   ; 0209A8A8 0500a0e1
	bl       Sub_02098730             ; 0209A8AC 9ff7ffeb
	cmp      r0, #0                   ; 0209A8B0 000050e3
	beq      .loc_0209A904            ; 0209A8B4 1200000a
.loc_0209A8B8:
	ldr      r2, [r4, #0x28]          ; 0209A8B8 282094e5
	ldr      r0, [r5, #0xc]           ; 0209A8BC 0c0095e5
	mov      r1, #0x800               ; 0209A8C0 021ba0e3
	tst      r2, r1, lsl r0           ; 0209A8C4 110012e1
	bne      .loc_0209A8EC            ; 0209A8C8 0700001a
	mov      r0, #1                   ; 0209A8CC 0100a0e3
	bl       Sub_0208C1D4             ; 0209A8D0 3fc6ffeb
	ldr      r0, [r5, #0x30]          ; 0209A8D4 300095e5
	ldr      r1, [r5, #0xc]           ; 0209A8D8 0c1095e5
	bl       Sub_0209879C             ; 0209A8DC aef7ffeb
	ldr      r0, [r5, #0x30]          ; 0209A8E0 300095e5
	bl       Sub_02098830             ; 0209A8E4 d1f7ffeb
	pop      {r3, r4, r5, pc}         ; 0209A8E8 3880bde8
.loc_0209A8EC:
	mov      r4, #3                   ; 0209A8EC 0340a0e3
	mov      r0, r4                   ; 0209A8F0 0400a0e1
	bl       Sub_0208C2DC             ; 0209A8F4 78c6ffeb
	mov      r0, r4                   ; 0209A8F8 0400a0e1
	bl       Sub_0208C1D4             ; 0209A8FC 34c6ffeb
	pop      {r3, r4, r5, pc}         ; 0209A900 3880bde8
.loc_0209A904:
	mov      r0, r5                   ; 0209A904 0500a0e1
	bl       Sub_0209877C             ; 0209A908 9bf7ffeb
	cmp      r0, #0                   ; 0209A90C 000050e3
	ldrshne  r1, [r4, #0x88]          ; 0209A910 f818d411
	ldrne    r0, [r5, #0xc]           ; 0209A914 0c009515
	cmpne    r1, r0                   ; 0209A918 00005111
	popeq    {r3, r4, r5, pc}         ; 0209A91C 3880bd08
	ldr      r0, [r4, #0x28]          ; 0209A920 280094e5
	tst      r0, #0x10000000          ; 0209A924 010210e3
	beq      .loc_0209A938            ; 0209A928 0200000a
	ldr      r0, [r5, #8]             ; 0209A92C 080095e5
	ldr      r1, [r4, #0x78]          ; 0209A930 781094e5
	blx      r1                       ; 0209A934 31ff2fe1
.loc_0209A938:
	ldr      r1, [r5, #8]             ; 0209A938 081095e5
	mov      r0, r4                   ; 0209A93C 0400a0e1
	bl       Sub_0209AAC0             ; 0209A940 5e0000eb
	ldr      r0, [r5, #0xc]           ; 0209A944 0c0095e5
	strh     r0, [r4, #0x88]          ; 0209A948 b808c4e1
	pop      {r3, r4, r5, pc}         ; 0209A94C 3880bde8
	.word    0x02232764          ; 0209A950
	.word    0x0000270F          ; 0209A954


Sub_0209A958::
; Leaf function (calls nothing)
; arm at 0x0209A958, 0x34 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0209A958 f04f2de9
	sub      sp, sp, #0x1c            ; 0209A95C 1cd04de2
	mov      sl, r0                   ; 0209A960 00a0a0e1
	ldr      r6, [sl, #0x54]          ; 0209A964 54609ae5
	mov      sb, r1                   ; 0209A968 0190a0e1
	ldrsh    r0, [r6, #0x22]          ; 0209A96C f202d6e1
	mov      r7, #0                   ; 0209A970 0070a0e3
	cmp      r0, #0                   ; 0209A974 000050e3
	addle    sp, sp, #0x1c            ; 0209A978 1cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0209A97C f08fbdd8
	mvn      r5, #0                   ; 0209A980 0050e0e3
	mov      r4, r7                   ; 0209A984 0740a0e1
	add      fp, sp, #0x14            ; 0209A988 14b08de2


Sub_0209A98C::
; Uses multiply instructions
; arm at 0x0209A98C, 0x134 bytes
; calls: Sub_02087A8C, Sub_020892E4, Sub_0208927C, Sub_020892A4, Sub_0209A98C
; called from 1 known site(s)
	.arm
	ldrsh    r0, [r6, #0x24]          ; 0209A98C f402d6e1
	ldr      r3, [r6, #0x1c]          ; 0209A990 1c3096e5
	add      r1, r0, r7               ; 0209A994 071080e0
	mov      r0, #0x14                ; 0209A998 1400a0e3
	mul      r2, r1, r0               ; 0209A99C 910002e0
	add      r0, r3, r2               ; 0209A9A0 020083e0
	ldrh     r1, [r3, r2]             ; 0209A9A4 b21093e1
	ldrh     r0, [r0, #2]             ; 0209A9A8 b200d0e1
	strh     r1, [sp, #0x10]          ; 0209A9AC b011cde1
	strh     r0, [sp, #0x12]          ; 0209A9B0 b201cde1
	ldr      r0, [sl, #0x28]          ; 0209A9B4 28009ae5
	tst      r0, #0x8000000           ; 0209A9B8 020310e3
	beq      .loc_0209A9DC            ; 0209A9BC 0600000a
	ldrsh    r1, [sl, #0x74]          ; 0209A9C0 f417dae1
	ldrsh    r0, [sl, #0x72]          ; 0209A9C4 f207dae1
	ldrsh    r2, [sp, #0x12]          ; 0209A9C8 f221dde1
	add      r0, r1, r0               ; 0209A9CC 000081e0
	lsl      r0, r0, #0x10            ; 0209A9D0 0008a0e1
	add      r0, r2, r0, asr #16      ; 0209A9D4 400882e0
	strh     r0, [sp, #0x12]          ; 0209A9D8 b201cde1
.loc_0209A9DC:
	cmp      sb, r7                   ; 0209A9DC 070059e1
	bne      .loc_0209AA04            ; 0209A9E0 0700001a
	ldrsh    r0, [r6, #0x14]          ; 0209A9E4 f401d6e1
	strh     r0, [sp, #0x14]          ; 0209A9E8 b401cde1
	ldrsh    r0, [r6, #0x16]          ; 0209A9EC f601d6e1
	strh     r0, [sp, #0x16]          ; 0209A9F0 b601cde1
	ldrsh    r0, [r6, #0x18]          ; 0209A9F4 f801d6e1
	strh     r0, [sp, #0x18]          ; 0209A9F8 b801cde1
	ldrsh    r0, [r6, #0x1a]          ; 0209A9FC fa01d6e1
	.thumb
.loc_0209AA00:
	movs     r6, r0                   ; 0209AA00 0600
	and.w    r0, r0, ip, ror #3       ; 0209AA02 00eafc00
	b        .loc_0209ADB6            ; 0209AA06 d6e1
	.arm
	strh     r0, [sp, #0x14]          ; 0209AA08 b401cde1
	ldrsh    r0, [r6, #0xe]           ; 0209AA0C fe00d6e1
	strh     r0, [sp, #0x16]          ; 0209AA10 b601cde1
	ldrsh    r0, [r6, #0x10]          ; 0209AA14 f001d6e1
	strh     r0, [sp, #0x18]          ; 0209AA18 b801cde1
	ldrsh    r0, [r6, #0x12]          ; 0209AA1C f201d6e1
	strh     r0, [sp, #0x1a]          ; 0209AA20 ba01cde1
	ldr      r1, [sl, #0x4c]          ; 0209AA24 4c109ae5
	mov      r0, #1                   ; 0209AA28 0100a0e3
	str      r1, [sp]                 ; 0209AA2C 00108de5
	ldrb     r1, [sl, #0x2c]          ; 0209AA30 2c10dae5
	stmib    sp, {r1, fp}             ; 0209AA34 02088de9
	add      r1, sp, #0x10            ; 0209AA38 10108de2
	str      r1, [sp, #0xc]           ; 0209AA3C 0c108de5
	ldr      r1, [sl, #0x44]          ; 0209AA40 44109ae5
	ldr      r2, [sl, #0x48]          ; 0209AA44 48209ae5
	ldr      r3, [r6]                 ; 0209AA48 003096e5
	bl       Sub_02087A8C             ; 0209AA4C 0eb4ffeb
	ldr      r0, [sl, #0x5c]          ; 0209AA50 5c009ae5
	cmp      r0, #0                   ; 0209AA54 000050e3
	beq      .loc_0209AAA8            ; 0209AA58 1200000a
	ldr      r0, [sl, #0x8c]          ; 0209AA5C 8c009ae5
	add      r0, r0, r7, lsl #2       ; 0209AA60 070180e0
	ldr      r0, [r0, #0x34]          ; 0209AA64 340090e5
	bl       Sub_020892E4             ; 0209AA68 1dbaffeb
	ldr      r3, [sl, #0x8c]          ; 0209AA6C 8c309ae5
	mov      r1, r4                   ; 0209AA70 0410a0e1
	add      r0, r3, r7, lsl #2       ; 0209AA74 070183e0
	ldr      r8, [r0, #0x34]          ; 0209AA78 348090e5
	mov      r2, r4                   ; 0209AA7C 0420a0e1
	str      r5, [sp]                 ; 0209AA80 00508de5
	ldr      ip, [r0, #0x74]          ; 0209AA84 74c090e5
	mov      r0, r8                   ; 0209AA88 0800a0e1
	add      r3, r3, ip, lsl #2       ; 0209AA8C 0c3183e0
	ldr      ip, [r3, #4]             ; 0209AA90 04c093e5
	mov      r3, r4                   ; 0209AA94 0430a0e1
	str      ip, [sp, #4]             ; 0209AA98 04c08de5
	bl       Sub_0208927C             ; 0209AA9C f6b9ffeb
	mov      r0, r8                   ; 0209AAA0 0800a0e1
	bl       Sub_020892A4             ; 0209AAA4 feb9ffeb
.loc_0209AAA8:
	ldrsh    r0, [r6, #0x22]          ; 0209AAA8 f202d6e1
	add      r7, r7, #1               ; 0209AAAC 017087e2
	cmp      r7, r0                   ; 0209AAB0 000057e1
	blt      Sub_0209A98C             ; 0209AAB4 b4ffffba
	add      sp, sp, #0x1c            ; 0209AAB8 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0209AABC f08fbde8


Sub_0209AAC0::
; General logic (not yet identified)
; arm at 0x0209AAC0, 0x74 bytes
; calls: Sub_0208AFC0, Sub_0208AE98
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209AAC0 38402de9
	sub      sp, sp, #8               ; 0209AAC4 08d04de2
	mov      r5, r0                   ; 0209AAC8 0050a0e1
	ldr      r0, [r5, #0x34]          ; 0209AACC 340095e5
	mov      r4, r1                   ; 0209AAD0 0140a0e1
	cmp      r0, #0                   ; 0209AAD4 000050e3
	beq      .loc_0209AAE0            ; 0209AAD8 0000000a
	bl       Sub_0208AFC0             ; 0209AADC 37c1ffeb
.loc_0209AAE0:
	ldr      r0, [r5, #0x44]          ; 0209AAE0 440095e5
	mov      r3, #2                   ; 0209AAE4 0230a0e3
	cmp      r0, #1                   ; 0209AAE8 010050e3
	ldr      r0, [pc, #0x3c]          ; 0209AAEC 3c009fe5
	movne    r3, #0                   ; 0209AAF0 0030a013
	str      r0, [sp]                 ; 0209AAF4 00008de5
	mov      r0, #0x2000              ; 0209AAF8 020aa0e3
	str      r0, [sp, #4]             ; 0209AAFC 04008de5
	ldrb     r1, [r5, #0x2c]          ; 0209AB00 2c10d5e5
	mov      r2, #1                   ; 0209AB04 0120a0e3
	orr      r0, r3, #0x84            ; 0209AB08 840083e3
	lsl      r1, r1, #0x14            ; 0209AB0C 011aa0e1
	lsr      r1, r1, #0x10            ; 0209AB10 2118a0e1
	add      r1, r1, #0xb             ; 0209AB14 0b1081e2
	rsb      r3, r2, #0x8000          ; 0209AB18 023962e2
	add      r1, r4, r1               ; 0209AB1C 011084e0
	bl       Sub_0208AE98             ; 0209AB20 dcc0ffeb
	str      r0, [r5, #0x34]          ; 0209AB24 340085e5
	add      sp, sp, #8               ; 0209AB28 08d08de2
	pop      {r3, r4, r5, pc}         ; 0209AB2C 3880bde8
	.word    0x00000842          ; 0209AB30


Thunk_0209AB34::
; Thunk/veneer: forwards control to another routine
; arm at 0x0209AB34, 0x34 bytes
; called from 5 known site(s)
	.arm
	; ptr 0x0209AB44
	ldr      ip, [pc, #4]             ; 0209AB34 04c09fe5
	mov      r0, #0x2000000           ; 0209AB38 0204a0e3
	bx       ip                       ; 0209AB3C 1cff2fe1
	.word    0x0209AB44          ; 0209AB40
	.word    0xE59F1018          ; 0209AB44
	.word    0xE5912000          ; 0209AB48
	.word    0xE3520000          ; 0209AB4C
	.word    0x15921028          ; 0209AB50
	.word    0x12000406          ; 0209AB54
	.word    0x11810000          ; 0209AB58
	.word    0x15820028          ; 0209AB5C
	.word    0xE12FFF1E          ; 0209AB60
	.word    0x02232764          ; 0209AB64


Sub_0209AB68::
; Leaf function (calls nothing)
; arm at 0x0209AB68, 0x1C bytes
; called from 37 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0209AB68 10009fe5
	ldr      r0, [r0]                 ; 0209AB6C 000090e5
	cmp      r0, #0                   ; 0209AB70 000050e3
	moveq    r0, #1                   ; 0209AB74 0100a003
	movne    r0, #0                   ; 0209AB78 0000a013
	bx       lr                       ; 0209AB7C 1eff2fe1
	.word    0x02232764          ; 0209AB80


Sub_0209AB84::
; General logic (not yet identified)
; arm at 0x0209AB84, 0x58 bytes
; calls: Sub_02098EC0
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0209AB84 10402de9
	sub      sp, sp, #0x50            ; 0209AB88 50d04de2
	ldr      r4, [sp, #0x58]          ; 0209AB8C 58409de5
	str      r0, [sp, #4]             ; 0209AB90 04008de5
	strb     r2, [sp, #0x10]          ; 0209AB94 1020cde5
	str      r1, [sp, #8]             ; 0209AB98 08108de5
	mov      r1, #0                   ; 0209AB9C 0010a0e3
	mvn      lr, #0                   ; 0209ABA0 00e0e0e3
	mov      ip, #0x10                ; 0209ABA4 10c0a0e3
	add      r0, sp, #4               ; 0209ABA8 04008de2
	add      r2, sp, #0               ; 0209ABAC 00208de2
	str      r4, [sp]                 ; 0209ABB0 00408de5
	str      lr, [sp, #0xc]           ; 0209ABB4 0ce08de5
	strb     r3, [sp, #0x11]          ; 0209ABB8 1130cde5
	strb     r3, [sp, #0x12]          ; 0209ABBC 1230cde5
	str      r1, [sp, #0x14]          ; 0209ABC0 14108de5
	str      r1, [sp, #0x18]          ; 0209ABC4 18108de5
	str      r1, [sp, #0x28]          ; 0209ABC8 28108de5
	str      ip, [sp, #0x2c]          ; 0209ABCC 2cc08de5
	bl       Sub_02098EC0             ; 0209ABD0 baf8ffeb
	add      sp, sp, #0x50            ; 0209ABD4 50d08de2
	pop      {r4, pc}                 ; 0209ABD8 1080bde8


Sub_0209ABDC::
; Leaf function (calls nothing)
; arm at 0x0209ABDC, 0x24 bytes
; called from 2 known site(s)
	.arm
	cmp      r0, #0xc                 ; 0209ABDC 0c0050e3
	movgt    r0, #0xc                 ; 0209ABE0 0c00a0c3
	bgt      .loc_0209ABF0            ; 0209ABE4 010000ca
	cmp      r0, #0                   ; 0209ABE8 000050e3
	movlt    r0, #0                   ; 0209ABEC 0000a0b3
.loc_0209ABF0:
	; ptr 0x02152C34
	ldr      r1, [pc, #4]             ; 0209ABF0 04109fe5
	ldr      r0, [r1, r0, lsl #2]     ; 0209ABF4 000191e7
	bx       lr                       ; 0209ABF8 1eff2fe1
	.word    0x02152C34          ; 0209ABFC


Sub_0209AC00::
; General logic (not yet identified)
; arm at 0x0209AC00, 0x2C bytes
; calls: TaskFindById
; called from 7 known site(s)
	.arm
	push     {r3, lr}                 ; 0209AC00 08402de9
	bl       TaskFindById             ; 0209AC04 5479ffeb
	cmp      r0, #0                   ; 0209AC08 000050e3
	moveq    r0, #0                   ; 0209AC0C 0000a003
	popeq    {r3, pc}                 ; 0209AC10 0880bd08
	ldr      r2, [r0, #0x1c]          ; 0209AC14 1c2090e5
	ldr      r1, [pc, #8]             ; 0209AC18 08109fe5
	cmp      r2, r1                   ; 0209AC1C 010052e1
	movne    r0, #0                   ; 0209AC20 0000a013
	pop      {r3, pc}                 ; 0209AC24 0880bde8
	.word    0x4241525F          ; 0209AC28


Sub_0209AC2C::
; General logic (not yet identified)
; arm at 0x0209AC2C, 0x3C bytes
; calls: TaskCreate, Sub_0209AE98
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209AC2C 38402de9
	mov      r5, r0                   ; 0209AC30 0050a0e1
	; func pointer
	ldr      r0, [pc, #0x24]          ; 0209AC34 24009fe5
	mov      r1, #0x220               ; 0209AC38 221ea0e3
	bl       TaskCreate               ; 0209AC3C fa78ffeb
	mov      r4, r0                   ; 0209AC40 0040a0e1
	ldr      r2, [pc, #0x18]          ; 0209AC44 18209fe5
	mov      r1, r5                   ; 0209AC48 0510a0e1
	add      r0, r4, #0x20            ; 0209AC4C 200084e2
	str      r2, [r4, #0x1c]          ; 0209AC50 1c2084e5
	bl       Sub_0209AE98             ; 0209AC54 8f0000eb
	ldr      r0, [r4, #0x14]          ; 0209AC58 140094e5
	pop      {r3, r4, r5, pc}         ; 0209AC5C 3880bde8
	; func pointer -> Sub_0209AE7C
	.word    0x0209AE7C          ; 0209AC60
	.word    0x4241525F          ; 0209AC64


Sub_0209AC68::
; General logic (not yet identified)
; arm at 0x0209AC68, 0x2C bytes
; calls: Sub_0209AC00, Thunk_0209B12C, Sub_02079118
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0209AC68 10402de9
	bl       Sub_0209AC00             ; 0209AC6C e3ffffeb
	movs     r4, r0                   ; 0209AC70 0040b0e1
	moveq    r0, #0                   ; 0209AC74 0000a003
	popeq    {r4, pc}                 ; 0209AC78 1080bd08
	add      r0, r4, #0x20            ; 0209AC7C 200084e2
	bl       Thunk_0209B12C           ; 0209AC80 290100eb
	mov      r0, r4                   ; 0209AC84 0400a0e1
	bl       Sub_02079118             ; 0209AC88 2279ffeb
	mov      r0, #1                   ; 0209AC8C 0100a0e3
	pop      {r4, pc}                 ; 0209AC90 1080bde8


Sub_0209AC94::
; General logic (not yet identified)
; arm at 0x0209AC94, 0x74 bytes
; calls: Sub_0209AC00, Sub_0209AD08
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209AC94 38402de9
	mov      r5, r1                   ; 0209AC98 0150a0e1
	mov      r4, r2                   ; 0209AC9C 0240a0e1
	bl       Sub_0209AC00             ; 0209ACA0 d6ffffeb
	cmp      r0, #0                   ; 0209ACA4 000050e3
	moveq    r0, #0                   ; 0209ACA8 0000a003
	popeq    {r3, r4, r5, pc}         ; 0209ACAC 3880bd08
	cmp      r4, #0                   ; 0209ACB0 000054e3
	movlt    r4, #0                   ; 0209ACB4 0040a0b3
	cmp      r4, #0                   ; 0209ACB8 000054e3
	ldrgt    r1, [r0, #0x34]          ; 0209ACBC 341090c5
	cmpgt    r5, r1                   ; 0209ACC0 010055c1
	ble      Sub_0209AD08             ; 0209ACC4 0f0000da
	mov      r1, #1                   ; 0209ACC8 0110a0e3
	str      r1, [r0, #0x24]          ; 0209ACCC 241080e5
	ldr      r3, [r0, #0x34]          ; 0209ACD0 343090e5
	asr      r1, r5, #0x1f            ; 0209ACD4 c51fa0e1
	asr      r2, r3, #0x1f            ; 0209ACD8 c32fa0e1
	lsl      r2, r2, #0xc             ; 0209ACDC 0226a0e1
	lsl      ip, r3, #0xc             ; 0209ACE0 03c6a0e1
	lsl      r1, r1, #0xc             ; 0209ACE4 0116a0e1
	str      ip, [r0, #0x40]          ; 0209ACE8 40c080e5
	orr      r2, r2, r3, lsr #20      ; 0209ACEC 232a82e1
	str      r2, [r0, #0x44]          ; 0209ACF0 442080e5
	lsl      r2, r5, #0xc             ; 0209ACF4 0526a0e1
	str      r2, [r0, #0x48]          ; 0209ACF8 482080e5
	orr      r1, r1, r5, lsr #20      ; 0209ACFC 251a81e1
.loc_0209AD00:
	str      r1, [r0, #0x4c]          ; 0209AD00 4c1080e5
	b        .loc_0209AD8C            ; 0209AD04 200000ea


Sub_0209AD08::
; General logic (not yet identified)
; arm at 0x0209AD08, 0x50 bytes
; calls: Sub_0209AD58
; called from 1 known site(s)
	.arm
	cmp      r4, #0                   ; 0209AD08 000054e3
	ble      Sub_0209AD58             ; 0209AD0C 110000da
	ldr      r1, [r0, #0x34]          ; 0209AD10 341090e5
	cmp      r5, r1                   ; 0209AD14 010055e1
	bge      Sub_0209AD58             ; 0209AD18 0e0000aa
	asr      r1, r5, #0x1f            ; 0209AD1C c51fa0e1
	mov      r2, #2                   ; 0209AD20 0220a0e3
	lsl      r1, r1, #0xc             ; 0209AD24 0116a0e1
	str      r2, [r0, #0x24]          ; 0209AD28 242080e5
	lsl      r2, r5, #0xc             ; 0209AD2C 0526a0e1
	str      r2, [r0, #0x40]          ; 0209AD30 402080e5
	orr      r1, r1, r5, lsr #20      ; 0209AD34 251a81e1
	str      r1, [r0, #0x44]          ; 0209AD38 441080e5
	ldr      r2, [r0, #0x34]          ; 0209AD3C 342090e5
	asr      r1, r2, #0x1f            ; 0209AD40 c21fa0e1
	lsl      r1, r1, #0xc             ; 0209AD44 0116a0e1
	lsl      ip, r2, #0xc             ; 0209AD48 02c6a0e1
	str      ip, [r0, #0x48]          ; 0209AD4C 48c080e5
	orr      r1, r1, r2, lsr #20      ; 0209AD50 221a81e1
	b        .loc_0209AD00            ; 0209AD54 e9ffffea


Sub_0209AD58::
; Leaf function (calls nothing)
; arm at 0x0209AD58, 0x44 bytes
; called from 1 known site(s)
	.arm
	asr      r1, r5, #0x1f            ; 0209AD58 c51fa0e1
	mov      r2, #0                   ; 0209AD5C 0020a0e3
	lsl      r3, r1, #0xc             ; 0209AD60 0136a0e1
	str      r2, [r0, #0x24]          ; 0209AD64 242080e5
	lsl      r2, r5, #0xc             ; 0209AD68 0526a0e1
	str      r2, [r0, #0x40]          ; 0209AD6C 402080e5
	orr      r3, r3, r5, lsr #20      ; 0209AD70 253a83e1
	str      r3, [r0, #0x44]          ; 0209AD74 443080e5
	str      r2, [r0, #0x48]          ; 0209AD78 482080e5
	str      r3, [r0, #0x4c]          ; 0209AD7C 4c3080e5
	ldr      r1, [r0, #0x20]          ; 0209AD80 201090e5
	orr      r1, r1, #1               ; 0209AD84 011081e3
	str      r1, [r0, #0x20]          ; 0209AD88 201080e5
.loc_0209AD8C:
	str      r5, [r0, #0x34]          ; 0209AD8C 345080e5
	str      r4, [r0, #0x3c]          ; 0209AD90 3c4080e5
	mov      r0, #1                   ; 0209AD94 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0209AD98 3880bde8


Sub_0209AD9C::
; General logic (not yet identified)
; arm at 0x0209AD9C, 0x18 bytes
; calls: Sub_0209AC00
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0209AD9C 08402de9
	bl       Sub_0209AC00             ; 0209ADA0 96ffffeb
	cmp      r0, #0                   ; 0209ADA4 000050e3
	ldrne    r0, [r0, #0x34]          ; 0209ADA8 34009015
	moveq    r0, #0                   ; 0209ADAC 0000a003
	pop      {r3, pc}                 ; 0209ADB0 0880bde8


Sub_0209ADB4::
; General logic (not yet identified)
; arm at 0x0209ADB4, 0x20 bytes
; calls: Sub_0209AC00
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0209ADB4 10402de9
	mov      r4, r1                   ; 0209ADB8 0140a0e1
	bl       Sub_0209AC00             ; 0209ADBC 8fffffeb
	cmp      r0, #0                   ; 0209ADC0 000050e3
	moveq    r0, #0                   ; 0209ADC4 0000a003
	strne    r4, [r0, #0x38]          ; 0209ADC8 38408015
	movne    r0, #1                   ; 0209ADCC 0100a013
	pop      {r4, pc}                 ; 0209ADD0 1080bde8


Sub_0209ADD4::
; General logic (not yet identified)
; arm at 0x0209ADD4, 0x30 bytes
; calls: Sub_0209AC00, ObjSetPosition
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209ADD4 38402de9
	mov      r5, r1                   ; 0209ADD8 0150a0e1
	mov      r4, r2                   ; 0209ADDC 0240a0e1
	bl       Sub_0209AC00             ; 0209ADE0 86ffffeb
	cmp      r0, #0                   ; 0209ADE4 000050e3
	moveq    r0, #0                   ; 0209ADE8 0000a003
	popeq    {r3, r4, r5, pc}         ; 0209ADEC 3880bd08
	ldr      r0, [r0, #0x54]          ; 0209ADF0 540090e5
	mov      r1, r5                   ; 0209ADF4 0510a0e1
	mov      r2, r4                   ; 0209ADF8 0420a0e1
	bl       ObjSetPosition           ; 0209ADFC 18a8ffeb
	pop      {r3, r4, r5, pc}         ; 0209AE00 3880bde8


Sub_0209AE04::
; General logic (not yet identified)
; arm at 0x0209AE04, 0x3C bytes
; calls: Sub_0209AC00, ObjFlagsClear, ObjFlagsSet
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0209AE04 10402de9
	mov      r4, r1                   ; 0209AE08 0140a0e1
	bl       Sub_0209AC00             ; 0209AE0C 7bffffeb
	cmp      r0, #0                   ; 0209AE10 000050e3
	moveq    r0, #0                   ; 0209AE14 0000a003
	popeq    {r4, pc}                 ; 0209AE18 1080bd08
	cmp      r4, #0                   ; 0209AE1C 000054e3
	ldr      r0, [r0, #0x54]          ; 0209AE20 540090e5
	mov      r1, #2                   ; 0209AE24 0210a0e3
	beq      .loc_0209AE34            ; 0209AE28 0100000a
	bl       ObjFlagsClear            ; 0209AE2C 9ea8ffeb
	b        .loc_0209AE38            ; 0209AE30 000000ea
.loc_0209AE34:
	bl       ObjFlagsSet              ; 0209AE34 92a8ffeb
.loc_0209AE38:
	mov      r0, #1                   ; 0209AE38 0100a0e3
	pop      {r4, pc}                 ; 0209AE3C 1080bde8


Sub_0209AE40::
; General logic (not yet identified)
; arm at 0x0209AE40, 0x3C bytes
; calls: Sub_0209AC00, ObjFlagsSet, ObjFlagsClear
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0209AE40 10402de9
	mov      r4, r1                   ; 0209AE44 0140a0e1
	bl       Sub_0209AC00             ; 0209AE48 6cffffeb
	cmp      r0, #0                   ; 0209AE4C 000050e3
	moveq    r0, #0                   ; 0209AE50 0000a003
	popeq    {r4, pc}                 ; 0209AE54 1080bd08
	cmp      r4, #0                   ; 0209AE58 000054e3
	ldr      r0, [r0, #0x54]          ; 0209AE5C 540090e5
	mov      r1, #0x10                ; 0209AE60 1010a0e3
	beq      .loc_0209AE70            ; 0209AE64 0100000a
	bl       ObjFlagsSet              ; 0209AE68 85a8ffeb
	b        .loc_0209AE74            ; 0209AE6C 000000ea
.loc_0209AE70:
	bl       ObjFlagsClear            ; 0209AE70 8da8ffeb
.loc_0209AE74:
	mov      r0, #1                   ; 0209AE74 0100a0e3
	pop      {r4, pc}                 ; 0209AE78 1080bde8


Sub_0209AE7C::
; General logic (not yet identified)
; arm at 0x0209AE7C, 0x1C bytes
; calls: TaskGetCurrent, Sub_0209B030
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0209AE7C 08402de9
	bl       TaskGetCurrent           ; 0209AE80 ae78ffeb
	cmp      r0, #0                   ; 0209AE84 000050e3
	popeq    {r3, pc}                 ; 0209AE88 0880bd08
	add      r0, r0, #0x20            ; 0209AE8C 200080e2
	bl       Sub_0209B030             ; 0209AE90 660000eb
	pop      {r3, pc}                 ; 0209AE94 0880bde8


Sub_0209AE98::
; Leaf function (calls nothing)
; arm at 0x0209AE98, 0x5A bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0209AE98 f8402de9
	sub      sp, sp, #0x28            ; 0209AE9C 28d04de2
	mov      r5, r1                   ; 0209AEA0 0150a0e1
	ldr      r1, [r5, #4]             ; 0209AEA4 041095e5
	mov      r6, r0                   ; 0209AEA8 0060a0e1
	mov      r0, #0                   ; 0209AEAC 0000a0e3
	str      r0, [r6]                 ; 0209AEB0 000086e5
	cmp      r1, #4                   ; 0209AEB4 040051e3
	str      r1, [r6, #8]             ; 0209AEB8 081086e5
	movgt    r0, #4                   ; 0209AEBC 0400a0c3
	strgt    r0, [r6, #8]             ; 0209AEC0 080086c5
	bgt      .loc_0209AED0            ; 0209AEC4 010000ca
	cmp      r1, #0                   ; 0209AEC8 000051e3
	strlt    r0, [r6, #8]             ; 0209AECC 080086b5
	.thumb
.loc_0209AED0:
	movs     r4, r1                   ; 0209AED0 0c00
	b        .loc_0209AA00            ; 0209AED2 95e5
	.word    0xE586000C          ; 0209AED4
	.word    0xE3500020          ; 0209AED8
	.word    0xC3A00020          ; 0209AEDC
	.word    0xC586000C          ; 0209AEE0
	.word    0xCA000002          ; 0209AEE4
	.word    0xE3500001          ; 0209AEE8
	.word    0xB3A00001          ; 0209AEEC
	.hword   0x000C              ; 0209AEF0


Thunk_0209AEF2::
; Thunk/veneer: forwards control to another routine
; thumb at 0x0209AEF2, 0x13E bytes
; called from 0 known site(s)
	.thumb
	push     {r1, r2, r7, lr}         ; 0209AEF2 86b5
	movs     r4, r1                   ; 0209AEF4 0c00
	b        .loc_0209AA26            ; 0209AEF6 96e5
	.word    0xE5953020          ; 0209AEF8
	.word    0xE2801003          ; 0209AEFC
	.word    0xE1A000C1          ; 0209AF00
	.word    0xE0810F20          ; 0209AF04
	.word    0xE5951000          ; 0209AF08
	.word    0xE1A00140          ; 0209AF0C
	.word    0xE3510001          ; 0209AF10
	.word    0xE5860030          ; 0209AF14
	.word    0x05960000          ; 0209AF18
	.word    0xE595401C          ; 0209AF1C
	.word    0xE3A02000          ; 0209AF20
	.word    0xE5863018          ; 0209AF24
	.word    0xE586201C          ; 0209AF28
	.word    0x03800004          ; 0209AF2C
	.word    0xE59F10EC          ; 0209AF30
	.word    0xE5864014          ; 0209AF34
	.word    0x05860000          ; 0209AF38
	.word    0xE5D53018          ; 0209AF3C
	.word    0xE5D52019          ; 0209AF40
	.word    0xE5957010          ; 0209AF44
	.word    0xE5954014          ; 0209AF48
	.word    0xE5950000          ; 0209AF4C
	.word    0xE3811102          ; 0209AF50
	.word    0xE58D400C          ; 0209AF54
	.word    0xE58D1004          ; 0209AF58
	.word    0xE3500000          ; 0209AF5C
	.word    0xE3A01000          ; 0209AF60
	.word    0xE58D7008          ; 0209AF64
	.word    0xE5CD301C          ; 0209AF68
	.word    0xE3A04000          ; 0209AF6C
	.word    0xE5CD201D          ; 0209AF70
	.word    0xE28D0004          ; 0209AF74
	.word    0xE58D0000          ; 0209AF78
	.word    0xE5962030          ; 0209AF7C
	.word    0xE59F00A0          ; 0209AF80
	.word    0xE1A02102          ; 0209AF84
	.word    0xE19000F2          ; 0209AF88
	.word    0xE5D52008          ; 0209AF8C
	.word    0x13A01001          ; 0209AF90
	.word    0xE1A03004          ; 0209AF94
	.word    0xEBFFA683          ; 0209AF98
	.word    0xE5860034          ; 0209AF9C
	.word    0xEBFFAC43          ; 0209AFA0
	.word    0xE5901014          ; 0209AFA4
	.word    0xE5960008          ; 0209AFA8
	.word    0xE3A07014          ; 0209AFAC
	.word    0xE0020790          ; 0209AFB0
	.word    0xE5861038          ; 0209AFB4
	.word    0xE59F106C          ; 0209AFB8
	.word    0xE5D5C008          ; 0209AFBC
	.word    0xE7913002          ; 0209AFC0
	.word    0xE5950000          ; 0209AFC4
	.word    0xE1A0120C          ; 0209AFC8
	.word    0xE3A02010          ; 0209AFCC
	.word    0xEBFF918D          ; 0209AFD0
	.word    0xE5962014          ; 0209AFD4
	.word    0xE2470015          ; 0209AFD8
	.word    0xE1A01FC2          ; 0209AFDC
	.word    0xE1A01601          ; 0209AFE0
	.word    0xE1811A22          ; 0209AFE4
	.word    0xE586102C          ; 0209AFE8
	.word    0xE1A02602          ; 0209AFEC
	.word    0xE2861028          ; 0209AFF0
	.word    0xE5862028          ; 0209AFF4
	.word    0xE891000C          ; 0209AFF8
	.word    0xE2861020          ; 0209AFFC
	.word    0xE881000C          ; 0209B000
	.word    0xE5860040          ; 0209B004
	.word    0xE586003C          ; 0209B008
	.word    0xE1A00006          ; 0209B00C
	.word    0xEB000049          ; 0209B010
	.word    0xE5864000          ; 0209B014
	.word    0xE5864004          ; 0209B018
	.word    0xE28DD028          ; 0209B01C
	.word    0xE8BD80F8          ; 0209B020
	.word    0x40010061          ; 0209B024
	.word    0x02121E5C          ; 0209B028
	.word    0x02121ECC          ; 0209B02C


Sub_0209B030::
; Contains a loop
; arm at 0x0209B030, 0xFC bytes
; calls: Sub_0209B13C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209B030 38402de9
	mov      r4, r0                   ; 0209B034 0040a0e1
	ldr      r0, [r4, #4]             ; 0209B038 040094e5
	cmp      r0, #0                   ; 0209B03C 000050e3
	beq      .loc_0209B108            ; 0209B040 3000000a
	cmp      r0, #1                   ; 0209B044 010050e3
	bne      .loc_0209B0A8            ; 0209B048 1600001a
	ldr      r5, [r4, #0x1c]          ; 0209B04C 1c5094e5
	ldr      r2, [r4, #0x20]          ; 0209B050 202094e5
	ldr      ip, [r4, #0x28]          ; 0209B054 28c094e5
	ldr      r0, [r4, #0x24]          ; 0209B058 240094e5
	adds     r3, r2, r5               ; 0209B05C 053092e0
	adc      r1, r0, r5, asr #31      ; 0209B060 c51fa0e0
	ldr      lr, [r4, #0x2c]          ; 0209B064 2ce094e5
	subs     r0, r3, ip               ; 0209B068 0c0053e0
	sbcs     r0, r1, lr               ; 0209B06C 0e00d1e0
	movge    r0, #0                   ; 0209B070 0000a0a3
	strge    ip, [r4, #0x20]          ; 0209B074 20c084a5
	strge    lr, [r4, #0x24]          ; 0209B078 24e084a5
	strge    r0, [r4, #4]             ; 0209B07C 040084a5
	bge      .loc_0209B098            ; 0209B080 040000aa
	ldr      r0, [r4, #0x24]          ; 0209B084 240094e5
	adds     r2, r2, r5               ; 0209B088 052092e0
	adc      r3, r0, r5, asr #31      ; 0209B08C c53fa0e0
	str      r2, [r4, #0x20]          ; 0209B090 202084e5
	str      r3, [r4, #0x24]          ; 0209B094 243084e5
.loc_0209B098:
	ldr      r0, [r4]                 ; 0209B098 000094e5
	orr      r0, r0, #1               ; 0209B09C 010080e3
	str      r0, [r4]                 ; 0209B0A0 000084e5
	b        .loc_0209B108            ; 0209B0A4 170000ea
.loc_0209B0A8:
	cmp      r0, #2                   ; 0209B0A8 020050e3
	bne      .loc_0209B100            ; 0209B0AC 1300001a
	ldr      r5, [r4, #0x1c]          ; 0209B0B0 1c5094e5
	ldr      r2, [r4, #0x28]          ; 0209B0B4 282094e5
	ldr      ip, [r4, #0x20]          ; 0209B0B8 20c094e5
	ldr      r0, [r4, #0x2c]          ; 0209B0BC 2c0094e5
	subs     r3, r2, r5               ; 0209B0C0 053052e0
	sbc      r1, r0, r5, asr #31      ; 0209B0C4 c51fc0e0
	ldr      lr, [r4, #0x24]          ; 0209B0C8 24e094e5
	subs     r0, ip, r3               ; 0209B0CC 03005ce0
	sbcs     r0, lr, r1               ; 0209B0D0 0100dee0
	movge    r0, #0                   ; 0209B0D4 0000a0a3
	strge    ip, [r4, #0x28]          ; 0209B0D8 28c084a5
	strge    lr, [r4, #0x2c]          ; 0209B0DC 2ce084a5
	strge    r0, [r4, #4]             ; 0209B0E0 040084a5
	bge      .loc_0209B0FC            ; 0209B0E4 040000aa
	ldr      r0, [r4, #0x2c]          ; 0209B0E8 2c0094e5
	subs     r2, r2, r5               ; 0209B0EC 052052e0
	sbc      r3, r0, r5, asr #31      ; 0209B0F0 c53fc0e0
	str      r2, [r4, #0x28]          ; 0209B0F4 282084e5
	str      r3, [r4, #0x2c]          ; 0209B0F8 2c3084e5
.loc_0209B0FC:
	b        .loc_0209B098            ; 0209B0FC e5ffffea
.loc_0209B100:
	mov      r0, #0                   ; 0209B100 0000a0e3
	str      r0, [r4, #4]             ; 0209B104 040084e5
.loc_0209B108:
	ldr      r0, [r4]                 ; 0209B108 000094e5
	tst      r0, #1                   ; 0209B10C 010010e3
	popeq    {r3, r4, r5, pc}         ; 0209B110 3880bd08
	mov      r0, r4                   ; 0209B114 0400a0e1
	bl       Sub_0209B13C             ; 0209B118 070000eb
	ldr      r0, [r4]                 ; 0209B11C 000094e5
	bic      r0, r0, #1               ; 0209B120 0100c0e3
	str      r0, [r4]                 ; 0209B124 000084e5
	pop      {r3, r4, r5, pc}         ; 0209B128 3880bde8


Thunk_0209B12C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0209B12C, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [r0, #0x34]          ; 0209B12C 340090e5
	; func pointer
	ldr      ip, [pc]                 ; 0209B130 00c09fe5
	bx       ip                       ; 0209B134 1cff2fe1
	; func pointer -> ObjDestroy
	.word    0x02084DA4          ; 0209B138


Sub_0209B13C::
; Uses multiply instructions
; arm at 0x0209B13C, 0x10C bytes
; calls: MathSdivSoft, Thunk_0209B38C, Sub_0209B2C0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0209B13C f04f2de9
	sub      sp, sp, #0x2c            ; 0209B140 2cd04de2
	mov      sl, r0                   ; 0209B144 00a0a0e1
	ldr      r0, [sl, #0x20]          ; 0209B148 20009ae5
	ldr      r2, [sl, #0xc]           ; 0209B14C 0c209ae5
	str      r0, [sp, #4]             ; 0209B150 04008de5
	ldr      r0, [sl, #0x24]          ; 0209B154 24009ae5
	lsl      r4, r2, #3               ; 0209B158 8241a0e1
	str      r0, [sp, #8]             ; 0209B15C 08008de5
	ldr      r0, [sp, #4]             ; 0209B160 04009de5
	ldr      r5, [sl, #0x18]          ; 0209B164 18509ae5
	lsr      r1, r0, #0xc             ; 0209B168 2016a0e1
	ldr      r0, [sp, #8]             ; 0209B16C 08009de5
	mov      fp, #0                   ; 0209B170 00b0a0e3
	orr      r1, r1, r0, lsl #20      ; 0209B174 001a81e1
	mul      r0, r1, r4               ; 0209B178 910400e0
	mov      r1, r5                   ; 0209B17C 0510a0e1
	bl       MathSdivSoft             ; 0209B180 7823feeb
	ldr      r8, [sl, #0x28]          ; 0209B184 28809ae5
	ldr      sb, [sl, #0x2c]          ; 0209B188 2c909ae5
	lsr      r2, r8, #0xc             ; 0209B18C 2826a0e1
	orr      r2, r2, sb, lsl #20      ; 0209B190 092a82e1
	mov      r6, r0                   ; 0209B194 0060a0e1
	mul      r0, r2, r4               ; 0209B198 920400e0
	mov      r1, r5                   ; 0209B19C 0510a0e1
	bl       MathSdivSoft             ; 0209B1A0 7023feeb
	mov      r7, r0                   ; 0209B1A4 0070a0e1
	cmp      r6, #0                   ; 0209B1A8 000056e3
	bne      .loc_0209B1C8            ; 0209B1AC 0500001a
	ldr      r0, [sp, #4]             ; 0209B1B0 04009de5
	mov      r1, fp                   ; 0209B1B4 0b10a0e1
	subs     r0, r1, r0               ; 0209B1B8 000051e0
	ldr      r0, [sp, #8]             ; 0209B1BC 08009de5
	sbcs     r0, r1, r0               ; 0209B1C0 0000d1e0
	movlt    r6, #1                   ; 0209B1C4 0160a0b3
.loc_0209B1C8:
	cmp      r7, #0                   ; 0209B1C8 000057e3
	bne      .loc_0209B1DC            ; 0209B1CC 0200001a
	subs     r0, fp, r8               ; 0209B1D0 08005be0
	sbcs     r0, fp, sb               ; 0209B1D4 0900dbe0
	movlt    r7, #1                   ; 0209B1D8 0170a0b3
.loc_0209B1DC:
	cmp      r6, r4                   ; 0209B1DC 040056e1
	movgt    r6, r4                   ; 0209B1E0 0460a0c1
	bgt      .loc_0209B1F0            ; 0209B1E4 010000ca
	cmp      r6, #0                   ; 0209B1E8 000056e3
	movlt    r6, #0                   ; 0209B1EC 0060a0b3
.loc_0209B1F0:
	cmp      r7, r4                   ; 0209B1F0 040057e1
	movgt    r7, r4                   ; 0209B1F4 0470a0c1
	bgt      .loc_0209B204            ; 0209B1F8 010000ca
	cmp      r7, #0                   ; 0209B1FC 000057e3
	movlt    r7, #0                   ; 0209B200 0070a0b3
.loc_0209B204:
	ldr      r1, [sl, #0x40]          ; 0209B204 40109ae5
	mov      r0, r4                   ; 0209B208 0400a0e1
	str      r1, [sp]                 ; 0209B20C 00108de5
	ldr      r3, [sl, #0x3c]          ; 0209B210 3c309ae5
	mov      r1, r6                   ; 0209B214 0610a0e1
	mov      r2, r7                   ; 0209B218 0720a0e1
	bl       Thunk_0209B38C           ; 0209B21C 5a0000eb
	ldr      r2, [sl, #0x30]          ; 0209B220 30209ae5
	; ptr 0x02121E5E
	ldr      r1, [pc, #0xa4]          ; 0209B224 a4109fe5
	lsl      r2, r2, #2               ; 0209B228 0221a0e1
	ldrsb    r1, [r1, r2]             ; 0209B22C d21091e1
	mov      r5, r0                   ; 0209B230 0050a0e1
	str      r6, [sl, #0x3c]          ; 0209B234 3c608ae5
	str      r7, [sl, #0x40]          ; 0209B238 40708ae5
	cmp      r1, #0                   ; 0209B23C 000051e3
	mov      r4, #0                   ; 0209B240 0040a0e3
	ble      Sub_0209B2C0             ; 0209B244 1d0000da


Sub_0209B248::
; General logic (not yet identified)
; arm at 0x0209B248, 0x78 bytes
; calls: Sub_0209B2D8, MiCpuCopy8, Sub_0209B248
; called from 1 known site(s)
	.arm
	mov      r8, #8                   ; 0209B248 0880a0e3
	cmp      r6, #8                   ; 0209B24C 080056e3
	movlt    r8, r6                   ; 0209B250 0680a0b1
	mov      sb, #8                   ; 0209B254 0890a0e3
	cmp      r7, #8                   ; 0209B258 080057e3
	mov      r0, #1                   ; 0209B25C 0100a0e3
	movlt    sb, r7                   ; 0209B260 0790a0b1
	tst      r5, r0, lsl r4           ; 0209B264 100415e1
	beq      .loc_0209B294            ; 0209B268 0900000a
	ldr      r3, [sl, #8]             ; 0209B26C 08309ae5
	add      r0, sp, #0xc             ; 0209B270 0c008de2
	mov      r1, r8                   ; 0209B274 0810a0e1
	mov      r2, sb                   ; 0209B278 0920a0e1
	bl       Sub_0209B2D8             ; 0209B27C 150000eb
	ldr      r1, [sl, #0x38]          ; 0209B280 38109ae5
	add      r0, sp, #0xc             ; 0209B284 0c008de2
	mov      r2, #0x20                ; 0209B288 2020a0e3
	add      r1, r1, r4, lsl #5       ; 0209B28C 841281e0
	bl       MiCpuCopy8               ; 0209B290 9ab3fdeb
.loc_0209B294:
	ldr      r1, [sl, #0x30]          ; 0209B294 30109ae5
	; ptr 0x02121E5C
	ldr      r0, [pc, #0x34]          ; 0209B298 34009fe5
	subs     r6, r6, r8               ; 0209B29C 086056e0
	add      r0, r0, r1, lsl #2       ; 0209B2A0 010180e0
	ldrsb    r0, [r0, #2]             ; 0209B2A4 d200d0e1
	movmi    r6, fp                   ; 0209B2A8 0b60a041
	subs     r7, r7, sb               ; 0209B2AC 097057e0
	add      r4, r4, #1               ; 0209B2B0 014084e2
	movmi    r7, fp                   ; 0209B2B4 0b70a041
	cmp      r4, r0                   ; 0209B2B8 000054e1
	blt      Sub_0209B248             ; 0209B2BC e1ffffba


Sub_0209B2C0::
; General logic (not yet identified)
; arm at 0x0209B2C0, 0x18 bytes
; calls: Sub_020852AC
; called from 1 known site(s)
	.arm
	ldr      r0, [sl, #0x34]          ; 0209B2C0 34009ae5
	bl       Sub_020852AC             ; 0209B2C4 f8a7ffeb
	add      sp, sp, #0x2c            ; 0209B2C8 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0209B2CC f08fbde8
	.word    0x02121E5E          ; 0209B2D0
	.word    0x02121E5C          ; 0209B2D4


Sub_0209B2D8::
; Uses multiply instructions
; arm at 0x0209B2D8, 0x48 bytes
; calls: Sub_02007EC4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0209B2D8 f0412de9
	mov      r6, r0                   ; 0209B2DC 0060a0e1
	mov      r5, r1                   ; 0209B2E0 0150a0e1
	mov      r4, r2                   ; 0209B2E4 0240a0e1
	mov      r1, r6                   ; 0209B2E8 0610a0e1
	mov      r0, #0                   ; 0209B2EC 0000a0e3
	mov      r2, #0x20                ; 0209B2F0 2020a0e3
	mov      r7, r3                   ; 0209B2F4 0370a0e1
	bl       Sub_02007EC4             ; 0209B2F8 f1b2fdeb
	cmp      r5, #0                   ; 0209B2FC 000055e3
	bne      .loc_0209B30C            ; 0209B300 0100001a
	cmp      r4, #0                   ; 0209B304 000054e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 0209B308 f081bd08
.loc_0209B30C:
	; ptr 0x02121EBC
	ldr      r1, [pc, #0x74]          ; 0209B30C 74109fe5
	mov      r0, #0x14                ; 0209B310 1400a0e3
	mla      lr, r7, r0, r1           ; 0209B314 97102ee0
	mov      r0, #0                   ; 0209B318 0000a0e3
	mov      r2, r0                   ; 0209B31C 0020a0e1


Sub_0209B320::
; Leaf function (calls nothing)
; arm at 0x0209B320, 0x2C bytes
; called from 1 known site(s)
	.arm
	add      r1, lr, r0               ; 0209B320 00108ee0
	ldrb     r3, [lr, r0]             ; 0209B324 0030dee7
	ldrb     r1, [r1, #8]             ; 0209B328 0810d1e5
	and      r3, r3, #0xf             ; 0209B32C 0f3003e2
	and      r8, r1, #0xf             ; 0209B330 0f8001e2
	ands     r7, r3, #0xff            ; 0209B334 ff7013e2
	bne      .loc_0209B344            ; 0209B338 0100001a
	cmp      r8, #0                   ; 0209B33C 000058e3
	beq      .loc_0209B378            ; 0209B340 0c00000a
.loc_0209B344:
	mov      ip, r2                   ; 0209B344 02c0a0e1
	mov      r3, r2                   ; 0209B348 0230a0e1


Sub_0209B34C::
; General logic (not yet identified)
; arm at 0x0209B34C, 0x1C bytes
; calls: Sub_0209B368
; called from 1 known site(s)
	.arm
	cmp      r3, r5                   ; 0209B34C 050053e1
	lsllt    r1, r3, #2               ; 0209B350 0311a0b1
	orrlt    ip, ip, r7, lsl r1       ; 0209B354 17c18cb1
	blt      Sub_0209B368             ; 0209B358 020000ba
	cmp      r3, r4                   ; 0209B35C 040053e1
	lsllt    r1, r3, #2               ; 0209B360 0311a0b1
	orrlt    ip, ip, r8, lsl r1       ; 0209B364 18c18cb1


Sub_0209B368::
; General logic (not yet identified)
; arm at 0x0209B368, 0x24 bytes
; calls: Sub_0209B34C, Sub_0209B320
; called from 1 known site(s)
	.arm
	add      r3, r3, #1               ; 0209B368 013083e2
	cmp      r3, #8                   ; 0209B36C 080053e3
	blt      Sub_0209B34C             ; 0209B370 f5ffffba
	str      ip, [r6, r0, lsl #2]     ; 0209B374 00c186e7
.loc_0209B378:
	add      r0, r0, #1               ; 0209B378 010080e2
	cmp      r0, #8                   ; 0209B37C 080050e3
	blt      Sub_0209B320             ; 0209B380 e6ffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 0209B384 f081bde8
	.word    0x02121EBC          ; 0209B388


Thunk_0209B38C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0209B38C, 0x8 bytes
; called from 1 known site(s)
	.arm
	mvn      r0, #0                   ; 0209B38C 0000e0e3
	bx       lr                       ; 0209B390 1eff2fe1


Memcpy_0209B394::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0209B394, 0x44 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0209B394 08402de9
	mov      r0, #0                   ; 0209B398 0000a0e3
	ldr      lr, [pc, #0x30]          ; 0209B39C 30e09fe5
	mov      r1, r0                   ; 0209B3A0 0010a0e1
	mov      r2, r0                   ; 0209B3A4 0020a0e1
	mov      r3, r0                   ; 0209B3A8 0030a0e1
	mov      ip, #5                   ; 0209B3AC 05c0a0e3
.loc_0209B3B0:
	stm      lr!, {r0, r1, r2, r3}    ; 0209B3B0 0f00aee8
	stm      lr!, {r0, r1, r2, r3}    ; 0209B3B4 0f00aee8
	subs     ip, ip, #1               ; 0209B3B8 01c05ce2
	bne      .loc_0209B3B0            ; 0209B3BC fbffff1a
	stm      lr, {r0, r1}             ; 0209B3C0 03008ee8
	ldr      r0, [pc, #8]             ; 0209B3C4 08009fe5
	mvn      r1, #0                   ; 0209B3C8 0010e0e3
	strh     r1, [r0, #8]             ; 0209B3CC b810c0e1
	pop      {r3, pc}                 ; 0209B3D0 0880bde8
	.word    0x02232780          ; 0209B3D4


Sub_0209B3D8::
; General logic (not yet identified)
; arm at 0x0209B3D8, 0x8C bytes
; calls: Thunk_0209B98C, HeapAlloc, AllocCountInc, Sub_0201C62C, Sub_0209BCA8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209B3D8 70402de9
	ldr      r2, [pc, #0x70]          ; 0209B3DC 70209fe5
	mov      r1, #0                   ; 0209B3E0 0010a0e3
	mov      r6, r0                   ; 0209B3E4 0060a0e1
	str      r1, [r2]                 ; 0209B3E8 001082e5
	str      r1, [r2, #4]             ; 0209B3EC 041082e5
	str      r1, [r2, #8]             ; 0209B3F0 081082e5
	str      r1, [r2, #0xc]           ; 0209B3F4 0c1082e5
	str      r1, [r2, #0x10]          ; 0209B3F8 101082e5
	bl       Thunk_0209B98C           ; 0209B3FC 620100eb
	ldr      r0, [pc, #0x50]          ; 0209B400 50009fe5
	mov      r1, #0x8000              ; 0209B404 0219a0e3
	ldr      r0, [r0]                 ; 0209B408 000090e5
	mov      r2, #4                   ; 0209B40C 0420a0e3
	bl       HeapAlloc                ; 0209B410 ad34feeb
	movs     r5, r0                   ; 0209B414 0050b0e1
	beq      .loc_0209B420            ; 0209B418 0000000a
	bl       AllocCountInc            ; 0209B41C 3d7bffeb
.loc_0209B420:
	ldr      r4, [pc, #0x34]          ; 0209B420 34409fe5
	mov      r0, r5                   ; 0209B424 0500a0e1
	mov      r1, #0                   ; 0209B428 0010a0e3
	mov      r2, #0x8000              ; 0209B42C 0229a0e3
	str      r5, [r4]                 ; 0209B430 005084e5
	bl       Sub_0201C62C             ; 0209B434 7c04feeb
	; ptr 0x0215304C
	ldr      r1, [pc, #0x20]          ; 0209B438 20109fe5
	ldr      r0, [r4]                 ; 0209B43C 000094e5
	ldr      r1, [r1, r6, lsl #2]     ; 0209B440 061191e7
	mov      r2, r6                   ; 0209B444 0620a0e1
	mov      r3, #1                   ; 0209B448 0130a0e3
	bl       Sub_0209BCA8             ; 0209B44C 150200eb
	pop      {r4, r5, r6, pc}         ; 0209B450 7080bde8
	.word    0x0223276C          ; 0209B454
	.word    0x02173614          ; 0209B458
	.word    0x02232768          ; 0209B45C
	.word    0x0215304C          ; 0209B460


Sub_0209B464::
; General logic (not yet identified)
; arm at 0x0209B464, 0x44 bytes
; calls: AllocCountDec, HeapFree
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0209B464 10402de9
	ldr      r0, [pc, #0x30]          ; 0209B468 30009fe5
	ldr      r4, [r0]                 ; 0209B46C 004090e5
	cmp      r4, #0                   ; 0209B470 000054e3
	popeq    {r4, pc}                 ; 0209B474 1080bd08
	beq      .loc_0209B480            ; 0209B478 0000000a
	bl       AllocCountDec            ; 0209B47C 2b7bffeb
.loc_0209B480:
	ldr      r0, [pc, #0x1c]          ; 0209B480 1c009fe5
	mov      r1, r4                   ; 0209B484 0410a0e1
	ldr      r0, [r0]                 ; 0209B488 000090e5
	bl       HeapFree                 ; 0209B48C 9a34feeb
	ldr      r0, [pc, #8]             ; 0209B490 08009fe5
	mov      r1, #0                   ; 0209B494 0010a0e3
	str      r1, [r0]                 ; 0209B498 001080e5
	pop      {r4, pc}                 ; 0209B49C 1080bde8
	.word    0x02232768          ; 0209B4A0
	.word    0x02173614          ; 0209B4A4


Sub_0209B4A8::
; General logic (not yet identified)
; arm at 0x0209B4A8, 0x30 bytes
; calls: Sub_0209C8C4
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209B4A8 10402de9
	ldr      r0, [pc, #0x1c]          ; 0209B4AC 1c009fe5
	mov      r1, #2                   ; 0209B4B0 0210a0e3
	strb     r1, [r0, #9]             ; 0209B4B4 0910c0e5
	ldr      r4, [pc, #0x14]          ; 0209B4B8 14409fe5
	bl       Sub_0209C8C4             ; 0209B4BC 000500eb
	cmp      r0, #0                   ; 0209B4C0 000050e3
	movne    r0, #1                   ; 0209B4C4 0100a013
	strbne   r0, [r4, #7]             ; 0209B4C8 0700c415
	pop      {r4, pc}                 ; 0209B4CC 1080bde8
	.word    0x02232768          ; 0209B4D0
	.word    0x0223276C          ; 0209B4D4


Sub_0209B4D8::
; Leaf function (calls nothing)
; arm at 0x0209B4D8, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0209B4D8 0c009fe5
	mov      r1, #1                   ; 0209B4DC 0110a0e3
	; ptr 0x0209C8E0
	ldr      ip, [pc, #8]             ; 0209B4E0 08c09fe5
	strb     r1, [r0, #8]             ; 0209B4E4 0810c0e5
	bx       ip                       ; 0209B4E8 1cff2fe1
	.word    0x02232768          ; 0209B4EC
	.word    0x0209C8E0          ; 0209B4F0


Sub_0209B4F4::
; Leaf function (calls nothing)
; arm at 0x0209B4F4, 0x44 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x34]          ; 0209B4F4 34009fe5
	ldr      r1, [pc, #0x34]          ; 0209B4F8 34109fe5
	ldrh     r0, [r0, #4]             ; 0209B4FC b400d0e1
	cmp      r0, #0                   ; 0209B500 000050e3
	ldrbeq   r0, [r1, #4]             ; 0209B504 0400d105
	cmpeq    r0, #0                   ; 0209B508 00005003
	ldrbeq   r0, [r1, #5]             ; 0209B50C 0500d105
	cmpeq    r0, #0                   ; 0209B510 00005003
	ldrbeq   r0, [r1, #6]             ; 0209B514 0600d105
	cmpeq    r0, #0                   ; 0209B518 00005003
	ldrbeq   r0, [r1, #7]             ; 0209B51C 0700d105
	cmpeq    r0, #0                   ; 0209B520 00005003
	movne    r0, #0                   ; 0209B524 0000a013
	moveq    r0, #1                   ; 0209B528 0100a003
	bx       lr                       ; 0209B52C 1eff2fe1
	.word    0x02232768          ; 0209B530
	.word    0x0223276C          ; 0209B534


Sub_0209B538::
; General logic (not yet identified)
; arm at 0x0209B538, 0x80 bytes
; calls: CacheMpu_0209BE58, Sub_0209BFD8, HeapAlloc, AllocCountInc, Sub_0209BFFC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0209B538 f8402de9
	ldr      r5, [pc, #0x6c]          ; 0209B53C 6c509fe5
	bl       CacheMpu_0209BE58        ; 0209B540 440200eb
	cmp      r0, #0                   ; 0209B544 000050e3
	mvneq    r0, #0                   ; 0209B548 0000e003
	popeq    {r3, r4, r5, r6, r7, pc} ; 0209B54C f880bd08
	bl       Sub_0209BFD8             ; 0209B550 a00200eb
	sub      r1, r0, #1               ; 0209B554 011040e2
	tst      r1, #0x8000              ; 0209B558 020911e3
	movne    r7, r0                   ; 0209B55C 0070a011
	sub      r1, r0, #1               ; 0209B560 011040e2
	ldr      r0, [pc, #0x48]          ; 0209B564 48009fe5
	mvn      r1, r1                   ; 0209B568 0110e0e1
	moveq    r7, #0                   ; 0209B56C 0070a003
	and      r4, r1, #0x8000          ; 0209B570 024901e2
	ldr      r0, [r0]                 ; 0209B574 000090e5
	add      r1, r4, r7               ; 0209B578 071084e0
	mov      r2, #4                   ; 0209B57C 0420a0e3
	bl       HeapAlloc                ; 0209B580 5134feeb
	movs     r6, r0                   ; 0209B584 0060b0e1
	beq      .loc_0209B590            ; 0209B588 0000000a
	bl       AllocCountInc            ; 0209B58C e17affeb
.loc_0209B590:
	mov      r0, r6                   ; 0209B590 0600a0e1
	add      r1, r4, r7               ; 0209B594 071084e0
	str      r6, [r5, #0xc]           ; 0209B598 0c6085e5
	bl       Sub_0209BFFC             ; 0209B59C 960200eb
	cmp      r0, #0                   ; 0209B5A0 000050e3
	moveq    r0, #0                   ; 0209B5A4 0000a003
	movne    r0, #1                   ; 0209B5A8 0100a013
	pop      {r3, r4, r5, r6, r7, pc} ; 0209B5AC f880bde8
	.word    0x0223276C          ; 0209B5B0
	.word    0x02173614          ; 0209B5B4


Sub_0209B5B8::
; General logic (not yet identified)
; arm at 0x0209B5B8, 0x50 bytes
; calls: AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209B5B8 38402de9
	ldr      r0, [pc, #0x38]          ; 0209B5BC 38009fe5
	ldr      r4, [pc, #0x38]          ; 0209B5C0 38409fe5
	ldr      r0, [r0, #0x10]          ; 0209B5C4 100090e5
	cmp      r0, #0                   ; 0209B5C8 000050e3
	popeq    {r3, r4, r5, pc}         ; 0209B5CC 3880bd08
	ldr      r5, [r4, #0xc]           ; 0209B5D0 0c5094e5
	cmp      r5, #0                   ; 0209B5D4 000055e3
	beq      .loc_0209B5E0            ; 0209B5D8 0000000a
	bl       AllocCountDec            ; 0209B5DC d37affeb
.loc_0209B5E0:
	ldr      r0, [pc, #0x1c]          ; 0209B5E0 1c009fe5
	mov      r1, r5                   ; 0209B5E4 0510a0e1
	ldr      r0, [r0]                 ; 0209B5E8 000090e5
	bl       HeapFree                 ; 0209B5EC 4234feeb
	mov      r0, #0                   ; 0209B5F0 0000a0e3
	str      r0, [r4, #0xc]           ; 0209B5F4 0c0084e5
	pop      {r3, r4, r5, pc}         ; 0209B5F8 3880bde8
	.word    0x02232768          ; 0209B5FC
	.word    0x0223276C          ; 0209B600
	.word    0x02173614          ; 0209B604


Sub_0209B608::
; Contains a loop
; arm at 0x0209B608, 0x370 bytes
; calls: Sub_0209BF88, Sub_0209B538, Sub_0209C160, Sub_0209C230, Memcpy_0201C5C0, Sub_0209C1CC, Sub_0209C17C, Thunk_0209C0E0 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0209B608 f0412de9
	ldr      r4, [pc, #0x358]         ; 0209B60C 58439fe5
	mov      r6, #1                   ; 0209B610 0160a0e3
	mov      r5, #0                   ; 0209B614 0050a0e3
	ldr      r7, [pc, #0x350]         ; 0209B618 50739fe5
	bl       Sub_0209BF88             ; 0209B61C 590200eb
	ldr      r0, [pc, #0x34c]         ; 0209B620 4c039fe5
	ldrh     r0, [r0, #4]             ; 0209B624 b400d0e1
	cmp      r0, #0                   ; 0209B628 000050e3
	beq      .loc_0209B640            ; 0209B62C 0300000a
	cmp      r0, #1                   ; 0209B630 010050e3
	beq      .loc_0209B7AC            ; 0209B634 5c00000a
	cmp      r0, r4                   ; 0209B638 040050e1
	beq      .loc_0209B81C            ; 0209B63C 7600000a
.loc_0209B640:
	ldrb     r0, [r7, #6]             ; 0209B640 0600d7e5
	cmp      r0, #0                   ; 0209B644 000050e3
	beq      .loc_0209B68C            ; 0209B648 0f00000a
	strb     r6, [r7, #0xa]           ; 0209B64C 0a60c7e5
	strb     r5, [r7, #6]             ; 0209B650 0650c7e5
	bl       Sub_0209B538             ; 0209B654 b7ffffeb
	cmp      r0, #1                   ; 0209B658 010050e3
	popne    {r4, r5, r6, r7, r8, pc} ; 0209B65C f081bd18
	bl       Sub_0209C160             ; 0209B660 be0200eb
	cmp      r0, #0                   ; 0209B664 000050e3
	beq      .loc_0209B678            ; 0209B668 0200000a
	bl       Sub_0209C230             ; 0209B66C ef0200eb
	cmp      r0, #0                   ; 0209B670 000050e3
	bne      .loc_0209B684            ; 0209B674 0200001a
.loc_0209B678:
	strh     r4, [r7]                 ; 0209B678 b040c7e1
	mov      r0, #1                   ; 0209B67C 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0209B680 f081bde8
.loc_0209B684:
	strh     r6, [r7]                 ; 0209B684 b060c7e1
	b        .loc_0209B964            ; 0209B688 b50000ea
.loc_0209B68C:
	ldrb     r0, [r7, #7]             ; 0209B68C 0700d7e5
	cmp      r0, #0                   ; 0209B690 000050e3
	beq      .loc_0209B6DC            ; 0209B694 1000000a
	ldrb     r0, [r7, #0xb]           ; 0209B698 0b00d7e5
	strb     r5, [r7, #7]             ; 0209B69C 0750c7e5
	add      r0, r0, #1               ; 0209B6A0 010080e2
	strb     r0, [r7, #0xb]           ; 0209B6A4 0b00c7e5
	bl       Sub_0209B538             ; 0209B6A8 a2ffffeb
	cmp      r0, #1                   ; 0209B6AC 010050e3
	popne    {r4, r5, r6, r7, r8, pc} ; 0209B6B0 f081bd18
	bl       Sub_0209C160             ; 0209B6B4 a90200eb
	cmp      r0, #0                   ; 0209B6B8 000050e3
	beq      .loc_0209B6CC            ; 0209B6BC 0200000a
	bl       Sub_0209C230             ; 0209B6C0 da0200eb
	cmp      r0, #0                   ; 0209B6C4 000050e3
	bne      .loc_0209B6D8            ; 0209B6C8 0200001a
.loc_0209B6CC:
	strh     r4, [r7]                 ; 0209B6CC b040c7e1
	mov      r0, #1                   ; 0209B6D0 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0209B6D4 f081bde8
.loc_0209B6D8:
	b        .loc_0209B684            ; 0209B6D8 e9ffffea
.loc_0209B6DC:
	ldrb     r0, [r7, #5]             ; 0209B6DC 0500d7e5
	cmp      r0, #0                   ; 0209B6E0 000050e3
	beq      .loc_0209B750            ; 0209B6E4 1900000a
	sub      r0, r0, #1               ; 0209B6E8 010040e2
	strb     r0, [r7, #5]             ; 0209B6EC 0500c7e5
	tst      r0, #0xff                ; 0209B6F0 ff0010e3
	strb     r6, [r7, #9]             ; 0209B6F4 0960c7e5
	strbeq   r5, [r7, #5]             ; 0209B6F8 0550c705
	bl       Sub_0209B538             ; 0209B6FC 8dffffeb
	cmp      r0, #1                   ; 0209B700 010050e3
	popne    {r4, r5, r6, r7, r8, pc} ; 0209B704 f081bd18
	ldr      r5, [pc, #0x264]         ; 0209B708 64529fe5
	mov      r8, #0x8000              ; 0209B70C 0289a0e3
	ldr      r0, [r7, #0xc]           ; 0209B710 0c0097e5
	ldr      r1, [r5]                 ; 0209B714 001095e5
	mov      r2, r8                   ; 0209B718 0820a0e1
	bl       Memcpy_0201C5C0          ; 0209B71C a703feeb
	bl       Sub_0209C160             ; 0209B720 8e0200eb
	cmp      r0, #0                   ; 0209B724 000050e3
	beq      .loc_0209B740            ; 0209B728 0400000a
	ldr      r0, [r5]                 ; 0209B72C 000095e5
	mov      r1, r8                   ; 0209B730 0810a0e1
	bl       Sub_0209C1CC             ; 0209B734 a40200eb
	cmp      r0, #0                   ; 0209B738 000050e3
	bne      .loc_0209B74C            ; 0209B73C 0200001a
.loc_0209B740:
	strh     r4, [r7]                 ; 0209B740 b040c7e1
	mov      r0, #1                   ; 0209B744 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0209B748 f081bde8
.loc_0209B74C:
	b        .loc_0209B684            ; 0209B74C ccffffea
.loc_0209B750:
	ldrb     r0, [r7, #4]             ; 0209B750 0400d7e5
	cmp      r0, #0                   ; 0209B754 000050e3
	beq      .loc_0209B964            ; 0209B758 8100000a
	ldrb     r0, [r7, #8]             ; 0209B75C 0800d7e5
	strb     r5, [r7, #4]             ; 0209B760 0450c7e5
	add      r0, r0, #1               ; 0209B764 010080e2
	strb     r0, [r7, #8]             ; 0209B768 0800c7e5
	bl       Sub_0209B538             ; 0209B76C 71ffffeb
	cmp      r0, #1                   ; 0209B770 010050e3
	popne    {r4, r5, r6, r7, r8, pc} ; 0209B774 f081bd18
	bl       Sub_0209C160             ; 0209B778 780200eb
	cmp      r0, #0                   ; 0209B77C 000050e3
	beq      .loc_0209B79C            ; 0209B780 0500000a
	ldr      r0, [pc, #0x1e8]         ; 0209B784 e8019fe5
	mov      r1, #0x8000              ; 0209B788 0219a0e3
	ldr      r0, [r0]                 ; 0209B78C 000090e5
	bl       Sub_0209C17C             ; 0209B790 790200eb
	cmp      r0, #0                   ; 0209B794 000050e3
	bne      .loc_0209B7A8            ; 0209B798 0200001a
.loc_0209B79C:
	strh     r4, [r7]                 ; 0209B79C b040c7e1
	mov      r0, #1                   ; 0209B7A0 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0209B7A4 f081bde8
.loc_0209B7A8:
	b        .loc_0209B684            ; 0209B7A8 b5ffffea
.loc_0209B7AC:
	bl       Thunk_0209C0E0           ; 0209B7AC 4b0200eb
	cmp      r0, #0                   ; 0209B7B0 000050e3
	strhne   r4, [r7]                 ; 0209B7B4 b040c711
	bne      .loc_0209B964            ; 0209B7B8 6900001a
	bl       Sub_0209C27C             ; 0209B7BC ae0200eb
	cmp      r0, #0                   ; 0209B7C0 000050e3
	beq      .loc_0209B964            ; 0209B7C4 6600000a
	bl       Sub_0209B5B8             ; 0209B7C8 7affffeb
	ldrb     r0, [r7, #0xb]           ; 0209B7CC 0b00d7e5
	cmp      r0, #1                   ; 0209B7D0 010050e3
	strheq   r5, [r7]                 ; 0209B7D4 b050c701
	strbeq   r6, [r7, #7]             ; 0209B7D8 0760c705
	beq      .loc_0209B964            ; 0209B7DC 6000000a
	ldrb     r0, [r7, #4]             ; 0209B7E0 0400d7e5
	strh     r5, [r7]                 ; 0209B7E4 b050c7e1
	strh     r5, [r7, #0x12]          ; 0209B7E8 b251c7e1
	cmp      r0, #0                   ; 0209B7EC 000050e3
	ldrb     r0, [r7, #5]             ; 0209B7F0 0500d7e5
	strbeq   r5, [r7, #8]             ; 0209B7F4 0850c705
	cmp      r0, #0                   ; 0209B7F8 000050e3
	ldrb     r0, [r7, #6]             ; 0209B7FC 0600d7e5
	strbeq   r5, [r7, #9]             ; 0209B800 0950c705
	cmp      r0, #0                   ; 0209B804 000050e3
	ldrb     r0, [r7, #7]             ; 0209B808 0700d7e5
	strbeq   r5, [r7, #0xa]           ; 0209B80C 0a50c705
	cmp      r0, #0                   ; 0209B810 000050e3
	strbeq   r5, [r7, #0xb]           ; 0209B814 0b50c705
	b        .loc_0209B964            ; 0209B818 510000ea
.loc_0209B81C:
	bl       Thunk_0209C0E0           ; 0209B81C 2f0200eb
	cmp      r0, #0xb                 ; 0209B820 0b0050e3
	addls    pc, pc, r0, lsl #2       ; 0209B824 00f18f90
	b        .loc_0209B930            ; 0209B828 400000ea
	.word    0xEA00003F          ; 0209B82C
	.word    0xEA000009          ; 0209B830
	.word    0xEA000008          ; 0209B834
	.word    0xEA000007          ; 0209B838
	.word    0xEA000006          ; 0209B83C
	.word    0xEA000005          ; 0209B840
	.word    0xEA00002C          ; 0209B844
	.word    0xEA000010          ; 0209B848
	.word    0xEA000037          ; 0209B84C
	.word    0xEA000036          ; 0209B850
	.word    0xEA000035          ; 0209B854
	.word    0xEA000034          ; 0209B858
	.word    0xE1C750B0          ; 0209B85C
	.word    0xE5C75004          ; 0209B860
	.word    0xE5C75005          ; 0209B864
	.word    0xE5C75006          ; 0209B868
	.word    0xE5C75007          ; 0209B86C
	.word    0xE5C75008          ; 0209B870
	.word    0xE5C75009          ; 0209B874
	.word    0xE5C7500A          ; 0209B878
	.word    0xE5C7500B          ; 0209B87C
	.word    0xEBFFFF4C          ; 0209B880
	.word    0xEB000219          ; 0209B884
	.word    0xE1A00005          ; 0209B888
	.word    0xE8BD81F0          ; 0209B88C
	.word    0xE5D70008          ; 0209B890
	.word    0xE1C750B0          ; 0209B894
	.word    0xE3500002          ; 0209B898
	.word    0x3A00000B          ; 0209B89C
	.word    0xE5C75004          ; 0209B8A0
	.word    0xE5C75005          ; 0209B8A4
	.word    0xE5C75006          ; 0209B8A8
	.word    0xE5C75007          ; 0209B8AC
	.word    0xE5C75008          ; 0209B8B0
	.word    0xE5C75009          ; 0209B8B4
	.word    0xE5C7500A          ; 0209B8B8
	.word    0xE5C7500B          ; 0209B8BC
	.word    0xEBFFFF3C          ; 0209B8C0
	.word    0xEB000209          ; 0209B8C4
	.word    0xE1A00005          ; 0209B8C8
	.word    0xE8BD81F0          ; 0209B8CC
	.word    0xE5C76004          ; 0209B8D0
	.word    0xE5C75005          ; 0209B8D4
	.word    0xE5C76006          ; 0209B8D8
	.word    0xE5C75007          ; 0209B8DC
	.word    0xE5C75009          ; 0209B8E0
	.word    0xE5C7500A          ; 0209B8E4
	.word    0xE5C7500B          ; 0209B8E8
	.word    0xE1C761B2          ; 0209B8EC
	.word    0xEBFFFF30          ; 0209B8F0
	.word    0xEB0001FD          ; 0209B8F4
	.word    0xEA000019          ; 0209B8F8
	.word    0xE1C750B0          ; 0209B8FC
	.word    0xE5C75004          ; 0209B900
	.word    0xE5C75005          ; 0209B904
	.word    0xE5C75006          ; 0209B908
	.word    0xE5C75007          ; 0209B90C
	.word    0xE5C75008          ; 0209B910
	.word    0xE5C75009          ; 0209B914
	.word    0xE5C7500A          ; 0209B918
	.word    0xE5C7500B          ; 0209B91C
	.word    0xEBFFFF24          ; 0209B920
	.word    0xEB0001F1          ; 0209B924
	.word    0xE1A00005          ; 0209B928
	.word    0xE8BD81F0          ; 0209B92C
.loc_0209B930:
	strh     r5, [r7]                 ; 0209B930 b050c7e1
	strb     r5, [r7, #4]             ; 0209B934 0450c7e5
	strb     r5, [r7, #5]             ; 0209B938 0550c7e5
	strb     r5, [r7, #6]             ; 0209B93C 0650c7e5
	strb     r5, [r7, #7]             ; 0209B940 0750c7e5
	strb     r5, [r7, #8]             ; 0209B944 0850c7e5
	strb     r5, [r7, #9]             ; 0209B948 0950c7e5
	strb     r5, [r7, #0xa]           ; 0209B94C 0a50c7e5
	strb     r5, [r7, #0xb]           ; 0209B950 0b50c7e5
	bl       Sub_0209B5B8             ; 0209B954 17ffffeb
	bl       Sub_0209C0F0             ; 0209B958 e40100eb
	sub      r0, r5, #1               ; 0209B95C 010045e2
	pop      {r4, r5, r6, r7, r8, pc} ; 0209B960 f081bde8
.loc_0209B964:
	mov      r0, #1                   ; 0209B964 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0209B968 f081bde8
	.word    0x0000270F          ; 0209B96C
	.word    0x0223276C          ; 0209B970
	.word    0x02232768          ; 0209B974


Sub_0209B978::
; Leaf function (calls nothing)
; arm at 0x0209B978, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 0209B978 08009fe5
	ldr      r0, [r0]                 ; 0209B97C 000090e5
	add      r0, r0, #0x20            ; 0209B980 200080e2
	bx       lr                       ; 0209B984 1eff2fe1
	.word    0x02232768          ; 0209B988


Thunk_0209B98C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0209B98C, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 0209B98C 04109fe5
	strh     r0, [r1, #0x14]          ; 0209B990 b401c1e1
	bx       lr                       ; 0209B994 1eff2fe1
	.word    0x02232768          ; 0209B998
	.word    0xE59F0004          ; 0209B99C
	.word    0xE1D001F4          ; 0209B9A0
	.word    0xE12FFF1E          ; 0209B9A4
	.word    0x02232768          ; 0209B9A8


Sub_0209B9AC::
; General logic (not yet identified)
; arm at 0x0209B9AC, 0x64 bytes
; calls: CacheMpu_0209BE58
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209B9AC 70402de9
	mov      r4, r0                   ; 0209B9B0 0040a0e1
	mov      r6, #0                   ; 0209B9B4 0060a0e3
	mov      r0, #0xc8                ; 0209B9B8 c800a0e3
	stm      r4, {r0, r6}             ; 0209B9BC 410084e8
	mov      r5, #1                   ; 0209B9C0 0150a0e3
	str      r5, [r4, #8]             ; 0209B9C4 085084e5
	str      r6, [r4, #0xc]           ; 0209B9C8 0c6084e5
	bl       CacheMpu_0209BE58        ; 0209B9CC 210100eb
	cmp      r0, #0                   ; 0209B9D0 000050e3
	popne    {r4, r5, r6, pc}         ; 0209B9D4 7080bd18
	ldr      r2, [pc, #0x28]          ; 0209B9D8 28209fe5
	sub      r1, r5, #3               ; 0209B9DC 031045e2
	mov      r0, #8                   ; 0209B9E0 0800a0e3
	strh     r1, [r2, #8]             ; 0209B9E4 b810c2e1
	strh     r0, [r2, #0xa]           ; 0209B9E8 ba00c2e1
	str      r6, [r2, #4]             ; 0209B9EC 046082e5
	ldr      r1, [r4, #0xc]           ; 0209B9F0 0c1094e5
	ldr      r0, [pc, #0x10]          ; 0209B9F4 10009fe5
	orr      r1, r1, #1               ; 0209B9F8 011081e3
	str      r1, [r4, #0xc]           ; 0209B9FC 0c1084e5
	str      r0, [r4]                 ; 0209BA00 000084e5
	pop      {r4, r5, r6, pc}         ; 0209BA04 7080bde8
	.word    0x02232780          ; 0209BA08
	.word    0x00002710          ; 0209BA0C


Sub_0209BA10::
; Uses multiply instructions
; Contains a loop
; arm at 0x0209BA10, 0x220 bytes
; calls: Sub_0209BC30, Sub_0209B3D8, Sub_0209B4D8, Sub_0209B608, Thunk_0209C0E0, Sub_0209B4F4, Sub_0209B978, Thunk_020AD12C ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0209BA10 f84f2de9
	mov      sl, r0                   ; 0209BA14 00a0a0e1
	ldr      r1, [sl]                 ; 0209BA18 00109ae5
	ldr      r6, [pc, #0x214]         ; 0209BA1C 14629fe5
	cmp      r1, #0xca                ; 0209BA20 ca0051e3
	ldr      r7, [pc, #0x210]         ; 0209BA24 10729fe5
	ldr      r8, [pc, #0x210]         ; 0209BA28 10829fe5
	mov      r4, #0xa8                ; 0209BA2C a840a0e3
	bgt      .loc_0209BA54            ; 0209BA30 070000ca
	cmp      r1, #0xc8                ; 0209BA34 c80051e3
	blt      Sub_0209BC30             ; 0209BA38 7c0000ba
	beq      .loc_0209BA68            ; 0209BA3C 0900000a
	cmp      r1, #0xc9                ; 0209BA40 c90051e3
	beq      .loc_0209BA9C            ; 0209BA44 1400000a
	cmp      r1, #0xca                ; 0209BA48 ca0051e3
	beq      .loc_0209BC1C            ; 0209BA4C 7200000a
	b        Sub_0209BC30             ; 0209BA50 760000ea
.loc_0209BA54:
	ldr      r0, [pc, #0x1e8]         ; 0209BA54 e8019fe5
	cmp      r1, r0                   ; 0209BA58 000051e1
	moveq    r0, #0                   ; 0209BA5C 0000a003
	streq    r0, [sl, #8]             ; 0209BA60 08008a05
	b        Sub_0209BC30             ; 0209BA64 710000ea
.loc_0209BA68:
	ldr      r0, [sl, #4]             ; 0209BA68 04009ae5
	cmp      r0, #1                   ; 0209BA6C 010050e3
	ldrge    r0, [pc, #0x1cc]         ; 0209BA70 cc019fa5
	strge    r0, [sl]                 ; 0209BA74 00008aa5
	bge      Sub_0209BC30             ; 0209BA78 6c0000aa
	bl       Sub_0209B3D8             ; 0209BA7C 55feffeb
	bl       Sub_0209B4D8             ; 0209BA80 94feffeb
	ldr      r0, [sl, #0xc]           ; 0209BA84 0c009ae5
	mov      r1, #0xc9                ; 0209BA88 c910a0e3
	bic      r0, r0, #0xe             ; 0209BA8C 0e00c0e3
	str      r1, [sl]                 ; 0209BA90 00108ae5
	str      r0, [sl, #0xc]           ; 0209BA94 0c008ae5
	b        Sub_0209BC30             ; 0209BA98 640000ea
.loc_0209BA9C:
	bl       Sub_0209B608             ; 0209BA9C d9feffeb
	mvn      r5, #0                   ; 0209BAA0 0050e0e3
	cmp      r0, r5                   ; 0209BAA4 050050e1
	beq      .loc_0209BBF0            ; 0209BAA8 5000000a
	cmp      r0, #0                   ; 0209BAAC 000050e3
	beq      .loc_0209BAC0            ; 0209BAB0 0200000a
	cmp      r0, #1                   ; 0209BAB4 010050e3
	beq      .loc_0209BB3C            ; 0209BAB8 1f00000a
	b        Sub_0209BC30             ; 0209BABC 5b0000ea
.loc_0209BAC0:
	bl       Thunk_0209C0E0           ; 0209BAC0 860100eb
	cmp      r0, #0                   ; 0209BAC4 000050e3
	ldr      r1, [pc, #0x178]         ; 0209BAC8 78119fe5
	beq      .loc_0209BAD8            ; 0209BACC 0100000a
	cmp      r0, #6                   ; 0209BAD0 060050e3
	bne      .loc_0209BB04            ; 0209BAD4 0a00001a
.loc_0209BAD8:
	ldrh     r0, [r1, #0x12]          ; 0209BAD8 b201d1e1
	ldr      r1, [sl, #4]             ; 0209BADC 04109ae5
	mul      r2, r1, r4               ; 0209BAE0 910402e0
	cmp      r0, #0                   ; 0209BAE4 000050e3
	bne      .loc_0209BAFC            ; 0209BAE8 0300001a
	mvn      r0, #0                   ; 0209BAEC 0000e0e3
	strh     r0, [r8, r2]             ; 0209BAF0 b20088e1
	mov      r0, #0                   ; 0209BAF4 0000a0e3
	b        .loc_0209BB18            ; 0209BAF8 060000ea
.loc_0209BAFC:
	mvn      r0, #1                   ; 0209BAFC 0100e0e3
	b        .loc_0209BB10            ; 0209BB00 020000ea
.loc_0209BB04:
	ldr      r1, [sl, #4]             ; 0209BB04 04109ae5
	sub      r0, r5, #1               ; 0209BB08 010045e2
	mul      r2, r1, r4               ; 0209BB0C 910402e0
.loc_0209BB10:
	strh     r0, [r8, r2]             ; 0209BB10 b20088e1
	mov      r0, #8                   ; 0209BB14 0800a0e3
.loc_0209BB18:
	strh     r0, [r7, r2]             ; 0209BB18 b20087e1
	str      r1, [r6, r2]             ; 0209BB1C 021086e7
	ldr      r1, [sl, #0xc]           ; 0209BB20 0c109ae5
	ldr      r0, [sl]                 ; 0209BB24 00009ae5
	orr      r1, r1, #8               ; 0209BB28 081081e3
.loc_0209BB2C:
	add      r0, r0, #1               ; 0209BB2C 010080e2
	str      r1, [sl, #0xc]           ; 0209BB30 0c108ae5
.loc_0209BB34:
	str      r0, [sl]                 ; 0209BB34 00008ae5
	b        Sub_0209BC30             ; 0209BB38 3c0000ea
.loc_0209BB3C:
	bl       Sub_0209B4F4             ; 0209BB3C 6cfeffeb
	cmp      r0, #0                   ; 0209BB40 000050e3
	beq      Sub_0209BC30             ; 0209BB44 3900000a
	bl       Sub_0209B978             ; 0209BB48 8affffeb
	mov      r5, r0                   ; 0209BB4C 0050a0e1
	bl       Thunk_020AD12C           ; 0209BB50 754500eb
	mov      sb, r0                   ; 0209BB54 0090a0e1
	mov      r0, r5                   ; 0209BB58 0500a0e1
	bl       Thunk_020AD31C           ; 0209BB5C ee4500eb
	mov      fp, r0                   ; 0209BB60 00b0a0e1
	mov      r0, r5                   ; 0209BB64 0500a0e1
	bl       Sub_020AD30C             ; 0209BB68 e74500eb
	ldr      r1, [pc, #0xd8]          ; 0209BB6C d8109fe5
	mov      r0, r5                   ; 0209BB70 0500a0e1
	bl       Sub_020AD328             ; 0209BB74 eb4500eb
	cmp      fp, r0                   ; 0209BB78 00005be1
	ldreq    r1, [sb]                 ; 0209BB7C 00109905
	ldreq    r0, [pc, #0xc8]          ; 0209BB80 c8009f05
	cmpeq    r1, r0                   ; 0209BB84 00005101
	bne      .loc_0209BBB8            ; 0209BB88 0a00001a
	ldr      r1, [sl, #4]             ; 0209BB8C 04109ae5
	ldr      r0, [pc, #0xbc]          ; 0209BB90 bc009fe5
	mla      r5, r1, r4, r0           ; 0209BB94 910425e0
	mov      r4, #0xa                 ; 0209BB98 0a40a0e3
.loc_0209BB9C:
	ldm      sb!, {r0, r1, r2, r3}    ; 0209BB9C 0f00b9e8
	stm      r5!, {r0, r1, r2, r3}    ; 0209BBA0 0f00a5e8
	subs     r4, r4, #1               ; 0209BBA4 014054e2
	bne      .loc_0209BB9C            ; 0209BBA8 fbffff1a
	ldm      sb, {r0, r1}             ; 0209BBAC 030099e8
	stm      r5, {r0, r1}             ; 0209BBB0 030085e8
	b        .loc_0209BBE4            ; 0209BBB4 0a0000ea
.loc_0209BBB8:
	ldr      r0, [sl, #4]             ; 0209BBB8 04009ae5
	mul      r1, r0, r4               ; 0209BBBC 900401e0
	mvn      r0, #0                   ; 0209BBC0 0000e0e3
	strh     r0, [r8, r1]             ; 0209BBC4 b10088e1
	mov      r0, #0                   ; 0209BBC8 0000a0e3
	strh     r0, [r7, r1]             ; 0209BBCC b10087e1
	ldr      r0, [sb, #4]             ; 0209BBD0 040099e5
	str      r0, [r6, r1]             ; 0209BBD4 010086e7
	ldr      r0, [sl, #0xc]           ; 0209BBD8 0c009ae5
	orr      r0, r0, #2               ; 0209BBDC 020080e3
	str      r0, [sl, #0xc]           ; 0209BBE0 0c008ae5
.loc_0209BBE4:
	ldr      r0, [sl]                 ; 0209BBE4 00009ae5
	add      r0, r0, #1               ; 0209BBE8 010080e2
	b        .loc_0209BB34            ; 0209BBEC d0ffffea
.loc_0209BBF0:
	ldr      r1, [sl, #4]             ; 0209BBF0 04109ae5
	sub      r0, r5, #1               ; 0209BBF4 010045e2
	mul      r2, r1, r4               ; 0209BBF8 910402e0
	strh     r0, [r8, r2]             ; 0209BBFC b20088e1
	mov      r0, #8                   ; 0209BC00 0800a0e3
	strh     r0, [r7, r2]             ; 0209BC04 b20087e1
	str      r1, [r6, r2]             ; 0209BC08 021086e7
	ldr      r1, [sl, #0xc]           ; 0209BC0C 0c109ae5
	ldr      r0, [sl]                 ; 0209BC10 00009ae5
	orr      r1, r1, #4               ; 0209BC14 041081e3
	b        .loc_0209BB2C            ; 0209BC18 c3ffffea
.loc_0209BC1C:
	bl       Sub_0209B464             ; 0209BC1C 10feffeb
	ldr      r1, [sl, #4]             ; 0209BC20 04109ae5
	mov      r0, #0xc8                ; 0209BC24 c800a0e3
	add      r1, r1, #1               ; 0209BC28 011081e2
	stm      sl, {r0, r1}             ; 0209BC2C 03008ae8


Sub_0209BC30::
; General logic (not yet identified)
; arm at 0x0209BC30, 0x28 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [sl, #8]             ; 0209BC30 08009ae5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0209BC34 f88fbde8
	.word    0x02232784          ; 0209BC38
	.word    0x0223278A          ; 0209BC3C
	.word    0x02232788          ; 0209BC40
	.word    0x00002710          ; 0209BC44
	.word    0x0223276C          ; 0209BC48
	.word    0x00007FE0          ; 0209BC4C
	.word    0x00002717          ; 0209BC50
	.word    0x02232780          ; 0209BC54


Sub_0209BC58::
; Leaf function (calls nothing)
; arm at 0x0209BC58, 0x50 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x18]          ; 0209BC58 18209fe5
	mov      r0, #0                   ; 0209BC5C 0000a0e3
	ldrsh    r1, [r2, #8]             ; 0209BC60 f810d2e1
	ldr      r2, [r2, #0x24]          ; 0209BC64 242092e5
	cmp      r1, #0                   ; 0209BC68 000051e3
	cmpge    r2, #0                   ; 0209BC6C 000052a3
	movgt    r0, r2                   ; 0209BC70 0200a0c1
	bx       lr                       ; 0209BC74 1eff2fe1
	.word    0x02232780          ; 0209BC78
	.word    0xE59F101C          ; 0209BC7C
	.word    0xE59F201C          ; 0209BC80
	.word    0xE5D1100E          ; 0209BC84
	.word    0xE3A00000          ; 0209BC88
	.word    0xE3510001          ; 0209BC8C
	.word    0x15D2100A          ; 0209BC90
	.word    0x13510001          ; 0209BC94
	.word    0x03A00001          ; 0209BC98
	.word    0xE12FFF1E          ; 0209BC9C
	.word    0x02232768          ; 0209BCA0
	.word    0x0223276C          ; 0209BCA4


Sub_0209BCA8::
; General logic (not yet identified)
; arm at 0x0209BCA8, 0x4C bytes
; calls: Strlen, MiCpuFill8, Sub_0209BCF4, Memcpy_0201EADC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0209BCA8 f0412de9
	mov      r7, r1                   ; 0209BCAC 0170a0e1
	mov      r8, r0                   ; 0209BCB0 0080a0e1
	mov      r0, r7                   ; 0209BCB4 0700a0e1
	mov      r6, r2                   ; 0209BCB8 0260a0e1
	mov      r5, r3                   ; 0209BCBC 0350a0e1
	bl       Strlen                   ; 0209BCC0 4c0bfeeb
	mov      r4, r0                   ; 0209BCC4 0040a0e1
	add      r0, r8, #0x10            ; 0209BCC8 100088e2
	mov      r1, #0                   ; 0209BCCC 0010a0e3
	mov      r2, #8                   ; 0209BCD0 0820a0e3
	bl       MiCpuFill8               ; 0209BCD4 abb0fdeb
	cmp      r4, #7                   ; 0209BCD8 070054e3
	mov      r1, r7                   ; 0209BCDC 0710a0e1
	add      r0, r8, #0x10            ; 0209BCE0 100088e2
	bls      Sub_0209BCF4             ; 0209BCE4 0200009a
	mov      r2, #7                   ; 0209BCE8 0720a0e3
	bl       Memcpy_0201EADC          ; 0209BCEC 7a0bfeeb
	b        .loc_0209BCF8            ; 0209BCF0 000000ea


Sub_0209BCF4::
; General logic (not yet identified)
; arm at 0x0209BCF4, 0x28 bytes
; calls: Sub_0201EA14
; called from 1 known site(s)
	.arm
	bl       Sub_0201EA14             ; 0209BCF4 460bfeeb
.loc_0209BCF8:
	ldr      r2, [r8, #0x10]          ; 0209BCF8 102098e5
	ldr      r1, [r8, #0x14]          ; 0209BCFC 141098e5
	ldr      r0, [pc, #0x10]          ; 0209BD00 10009fe5
	str      r2, [r0, #0x2c]          ; 0209BD04 2c2080e5
	str      r1, [r0, #0x30]          ; 0209BD08 301080e5
	str      r5, [r0, #0xc0]          ; 0209BD0C c05080e5
	str      r6, [r0, #0xc4]          ; 0209BD10 c46080e5
	pop      {r4, r5, r6, r7, r8, pc} ; 0209BD14 f081bde8
	.word    0x02232828          ; 0209BD18


Sub_0209BD1C::
; General logic (not yet identified)
; arm at 0x0209BD1C, 0x100 bytes
; calls: Sub_0209C2A4, Sub_0200FBBC, Sub_0200FAC8, Sub_0209C2F0, Thunk_0200FCC8, Backup_020108D8, Sub_0200FC10, CacheMpu_0209BE1C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209BD1C 38402de9
	mov      r5, r0                   ; 0209BD20 0050a0e1
	ldr      r4, [pc, #0x114]         ; 0209BD24 14419fe5
	bl       Sub_0209C2A4             ; 0209BD28 5d0100eb
	bl       Sub_0200FBBC             ; 0209BD2C a2cffdeb
	cmp      r0, #0                   ; 0209BD30 000050e3
	bne      .loc_0209BD3C            ; 0209BD34 0000001a
	bl       Sub_0200FAC8             ; 0209BD38 62cffdeb
.loc_0209BD3C:
	bl       Sub_0209C2F0             ; 0209BD3C 6b0100eb
	cmp      r0, #0                   ; 0209BD40 000050e3
	bne      .loc_0209BD60            ; 0209BD44 0500001a
	mvn      r0, #0                   ; 0209BD48 0000e0e3
	str      r0, [r4]                 ; 0209BD4C 000084e5
	mov      r0, #1                   ; 0209BD50 0100a0e3
	str      r0, [r4, #4]             ; 0209BD54 040084e5
	mov      r0, #0                   ; 0209BD58 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0209BD5C 3880bde8
.loc_0209BD60:
	ldr      r0, [r4, #0x10]          ; 0209BD60 100094e5
	lsl      r0, r0, #0x10            ; 0209BD64 0008a0e1
	lsr      r0, r0, #0x10            ; 0209BD68 2008a0e1
	bl       Thunk_0200FCC8           ; 0209BD6C d5cffdeb
	mov      r0, r5                   ; 0209BD70 0500a0e1
	str      r5, [r4, #0xc]           ; 0209BD74 0c5084e5
	bl       Backup_020108D8          ; 0209BD78 d6d2fdeb
	movs     r5, r0                   ; 0209BD7C 0050b0e1
	bne      .loc_0209BDA0            ; 0209BD80 0600001a
	mvn      r0, #0                   ; 0209BD84 0000e0e3
	str      r0, [r4]                 ; 0209BD88 000084e5
	mov      r0, #2                   ; 0209BD8C 0200a0e3
	str      r0, [r4, #4]             ; 0209BD90 040084e5
	bl       Sub_0200FC10             ; 0209BD94 9dcffdeb
	str      r0, [r4, #8]             ; 0209BD98 080084e5
	b        .loc_0209BE28            ; 0209BD9C 210000ea
.loc_0209BDA0:
	mov      r2, #1                   ; 0209BDA0 0120a0e3
	str      r2, [r4]                 ; 0209BDA4 002084e5
	mov      r0, #0                   ; 0209BDA8 0000a0e3
	str      r0, [r4, #4]             ; 0209BDAC 040084e5
	ldr      r1, [r4, #0xc]           ; 0209BDB0 0c1094e5
	add      r0, r2, #0xd00           ; 0209BDB4 0d0c82e2
	cmp      r1, r0                   ; 0209BDB8 000051e1
	bgt      .loc_0209BDDC            ; 0209BDBC 060000ca
	bge      .loc_0209BE00            ; 0209BDC0 0e0000aa
	cmp      r1, #0                   ; 0209BDC4 000051e3
	ble      CacheMpu_0209BE1C        ; 0209BDC8 130000da
	add      r0, r2, #0x900           ; 0209BDCC 090c82e2
	cmp      r1, r0                   ; 0209BDD0 000051e1
	beq      .loc_0209BE00            ; 0209BDD4 0900000a
	b        CacheMpu_0209BE1C        ; 0209BDD8 0f0000ea
.loc_0209BDDC:
	add      r0, r2, #0x1000          ; 0209BDDC 010a82e2
	cmp      r1, r0                   ; 0209BDE0 000051e1
	bgt      .loc_0209BDF0            ; 0209BDE4 010000ca
	beq      .loc_0209BE00            ; 0209BDE8 0400000a
	b        CacheMpu_0209BE1C        ; 0209BDEC 0a0000ea
.loc_0209BDF0:
	ldr      r0, [pc, #0x4c]          ; 0209BDF0 4c009fe5
	cmp      r1, r0                   ; 0209BDF4 000051e1
	beq      .loc_0209BE0C            ; 0209BDF8 0300000a
	b        CacheMpu_0209BE1C        ; 0209BDFC 060000ea
.loc_0209BE00:
	; func pointer
	ldr      r1, [pc, #0x40]          ; 0209BE00 40109fe5
	; func pointer
	ldr      r0, [pc, #0x40]          ; 0209BE04 40009fe5
	b        .loc_0209BE14            ; 0209BE08 010000ea
.loc_0209BE0C:
	; func pointer
	ldr      r1, [pc, #0x3c]          ; 0209BE0C 3c109fe5
	; func pointer
	ldr      r0, [pc, #0x3c]          ; 0209BE10 3c009fe5
.loc_0209BE14:
	str      r1, [r4, #0x14]          ; 0209BE14 141084e5
	b        .loc_0209BE24            ; 0209BE18 010000ea


CacheMpu_0209BE1C::
; General logic (not yet identified)
; arm at 0x0209BE1C, 0x3C bytes, class: cache_mpu
; calls: CacheMpu_0200FCD8
; called from 1 known site(s)
	.arm
	mov      r0, #0                   ; 0209BE1C 0000a0e3
	str      r0, [r4, #0x14]          ; 0209BE20 140084e5
.loc_0209BE24:
	str      r0, [r4, #0x18]          ; 0209BE24 180084e5
.loc_0209BE28:
	ldr      r0, [r4, #0x10]          ; 0209BE28 100094e5
	lsl      r0, r0, #0x10            ; 0209BE2C 0008a0e1
	lsr      r0, r0, #0x10            ; 0209BE30 2008a0e1
	bl       CacheMpu_0200FCD8        ; 0209BE34 a7cffdeb
	mov      r0, r5                   ; 0209BE38 0500a0e1
	pop      {r3, r4, r5, pc}         ; 0209BE3C 3880bde8
	.word    0x02232828          ; 0209BE40
	.word    0x00001202          ; 0209BE44
	; func pointer -> Backup_0209C900
	.word    0x0209C900          ; 0209BE48
	; func pointer -> Backup_0209C974
	.word    0x0209C974          ; 0209BE4C
	; func pointer -> Backup_020F92F0
	.word    0x020F92F0          ; 0209BE50
	; func pointer -> Backup_020F9364
	.word    0x020F9364          ; 0209BE54


CacheMpu_0209BE58::
; General logic (not yet identified)
; arm at 0x0209BE58, 0xEC bytes, class: cache_mpu
; calls: Sub_0200FBBC, Sub_0200FAC8, Sub_0209C2F0, Thunk_0200FCC8, Backup_020108D8, Sub_0200FC10, CacheMpu_0209BF44
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209BE58 38402de9
	bl       Sub_0200FBBC             ; 0209BE5C 56cffdeb
	cmp      r0, #0                   ; 0209BE60 000050e3
	bne      .loc_0209BE6C            ; 0209BE64 0000001a
	bl       Sub_0200FAC8             ; 0209BE68 16cffdeb
.loc_0209BE6C:
	bl       Sub_0209C2F0             ; 0209BE6C 1f0100eb
	cmp      r0, #0                   ; 0209BE70 000050e3
	moveq    r0, #0                   ; 0209BE74 0000a003
	popeq    {r3, r4, r5, pc}         ; 0209BE78 3880bd08
	ldr      r5, [pc, #0xec]          ; 0209BE7C ec509fe5
	ldr      r0, [r5, #0x10]          ; 0209BE80 100095e5
	lsl      r0, r0, #0x10            ; 0209BE84 0008a0e1
	lsr      r0, r0, #0x10            ; 0209BE88 2008a0e1
	bl       Thunk_0200FCC8           ; 0209BE8C 8dcffdeb
	ldr      r0, [r5, #0xc]           ; 0209BE90 0c0095e5
	bl       Backup_020108D8          ; 0209BE94 8fd2fdeb
	movs     r4, r0                   ; 0209BE98 0040b0e1
	bne      .loc_0209BEBC            ; 0209BE9C 0600001a
	mvn      r0, #0                   ; 0209BEA0 0000e0e3
	str      r0, [r5]                 ; 0209BEA4 000085e5
	mov      r0, #2                   ; 0209BEA8 0200a0e3
	str      r0, [r5, #4]             ; 0209BEAC 040085e5
	bl       Sub_0200FC10             ; 0209BEB0 56cffdeb
	str      r0, [r5, #8]             ; 0209BEB4 080085e5
	b        .loc_0209BF54            ; 0209BEB8 250000ea
.loc_0209BEBC:
	mov      r2, #1                   ; 0209BEBC 0120a0e3
	str      r2, [r5]                 ; 0209BEC0 002085e5
	mov      r0, #0                   ; 0209BEC4 0000a0e3
	str      r0, [r5, #4]             ; 0209BEC8 040085e5
	ldr      r1, [r5, #0xc]           ; 0209BECC 0c1095e5
	add      r0, r2, #0xd00           ; 0209BED0 0d0c82e2
	cmp      r1, r0                   ; 0209BED4 000051e1
	bgt      .loc_0209BEF8            ; 0209BED8 060000ca
	bge      .loc_0209BF1C            ; 0209BEDC 0e0000aa
	cmp      r1, #0                   ; 0209BEE0 000051e3
	ble      CacheMpu_0209BF44        ; 0209BEE4 160000da
	add      r0, r2, #0x900           ; 0209BEE8 090c82e2
	cmp      r1, r0                   ; 0209BEEC 000051e1
	beq      .loc_0209BF1C            ; 0209BEF0 0900000a
	b        CacheMpu_0209BF44        ; 0209BEF4 120000ea
.loc_0209BEF8:
	add      r0, r2, #0x1000          ; 0209BEF8 010a82e2
	cmp      r1, r0                   ; 0209BEFC 000051e1
	bgt      .loc_0209BF0C            ; 0209BF00 010000ca
	beq      .loc_0209BF1C            ; 0209BF04 0400000a
	b        CacheMpu_0209BF44        ; 0209BF08 0d0000ea
.loc_0209BF0C:
	ldr      r0, [pc, #0x60]          ; 0209BF0C 60009fe5
	cmp      r1, r0                   ; 0209BF10 000051e1
	beq      .loc_0209BF30            ; 0209BF14 0500000a
	b        CacheMpu_0209BF44        ; 0209BF18 090000ea
.loc_0209BF1C:
	; func pointer
	ldr      r2, [pc, #0x54]          ; 0209BF1C 54209fe5
	ldr      r0, [pc, #0x48]          ; 0209BF20 48009fe5
	; func pointer
	ldr      r1, [pc, #0x50]          ; 0209BF24 50109fe5
	str      r2, [r0, #0x14]          ; 0209BF28 142080e5
	b        .loc_0209BF50            ; 0209BF2C 070000ea
.loc_0209BF30:
	; func pointer
	ldr      r1, [pc, #0x48]          ; 0209BF30 48109fe5
	; func pointer
	ldr      r0, [pc, #0x48]          ; 0209BF34 48009fe5
	str      r1, [r5, #0x14]          ; 0209BF38 141085e5
	str      r0, [r5, #0x18]          ; 0209BF3C 180085e5
	b        .loc_0209BF54            ; 0209BF40 030000ea


CacheMpu_0209BF44::
; General logic (not yet identified)
; arm at 0x0209BF44, 0x44 bytes, class: cache_mpu
; calls: CacheMpu_0200FCD8
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x24]          ; 0209BF44 24009fe5
	mov      r1, #0                   ; 0209BF48 0010a0e3
	str      r1, [r0, #0x14]          ; 0209BF4C 141080e5
.loc_0209BF50:
	str      r1, [r0, #0x18]          ; 0209BF50 181080e5
.loc_0209BF54:
	ldr      r0, [pc, #0x14]          ; 0209BF54 14009fe5
	ldr      r0, [r0, #0x10]          ; 0209BF58 100090e5
	lsl      r0, r0, #0x10            ; 0209BF5C 0008a0e1
	lsr      r0, r0, #0x10            ; 0209BF60 2008a0e1
	bl       CacheMpu_0200FCD8        ; 0209BF64 5bcffdeb
	mov      r0, r4                   ; 0209BF68 0400a0e1
	pop      {r3, r4, r5, pc}         ; 0209BF6C 3880bde8
	.word    0x02232828          ; 0209BF70
	.word    0x00001202          ; 0209BF74
	; func pointer -> Backup_0209C900
	.word    0x0209C900          ; 0209BF78
	; func pointer -> Backup_0209C974
	.word    0x0209C974          ; 0209BF7C
	; func pointer -> Backup_020F92F0
	.word    0x020F92F0          ; 0209BF80
	; func pointer -> Backup_020F9364
	.word    0x020F9364          ; 0209BF84


Sub_0209BF88::
; General logic (not yet identified)
; arm at 0x0209BF88, 0x50 bytes
; calls: Sub_0209C3FC, Sub_0209C670
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0209BF88 08402de9
	ldr      r0, [pc, #0x40]          ; 0209BF8C 40009fe5
	ldr      r1, [r0]                 ; 0209BF90 001090e5
	cmp      r1, #2                   ; 0209BF94 020051e3
	pople    {r3, pc}                 ; 0209BF98 0880bdd8
	cmp      r1, #3                   ; 0209BF9C 030051e3
	beq      .loc_0209BFB0            ; 0209BFA0 0200000a
	cmp      r1, #4                   ; 0209BFA4 040051e3
	beq      .loc_0209BFB8            ; 0209BFA8 0200000a
	b        .loc_0209BFC0            ; 0209BFAC 030000ea
.loc_0209BFB0:
	bl       Sub_0209C3FC             ; 0209BFB0 110100eb
	pop      {r3, pc}                 ; 0209BFB4 0880bde8
.loc_0209BFB8:
	bl       Sub_0209C670             ; 0209BFB8 ac0100eb
	pop      {r3, pc}                 ; 0209BFBC 0880bde8
.loc_0209BFC0:
	mvn      r1, #0                   ; 0209BFC0 0010e0e3
	str      r1, [r0]                 ; 0209BFC4 001080e5
	mov      r1, #0xb                 ; 0209BFC8 0b10a0e3
	str      r1, [r0, #4]             ; 0209BFCC 041080e5
	pop      {r3, pc}                 ; 0209BFD0 0880bde8
	.word    0x02232828          ; 0209BFD4


Sub_0209BFD8::
; General logic (not yet identified)
; arm at 0x0209BFD8, 0x24 bytes
; calls: Sub_02010954
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0209BFD8 08402de9
	ldr      r0, [pc, #0x14]          ; 0209BFDC 14009fe5
	ldr      r0, [r0]                 ; 0209BFE0 000090e5
	cmp      r0, #1                   ; 0209BFE4 010050e3
	movne    r0, #0                   ; 0209BFE8 0000a013
	popne    {r3, pc}                 ; 0209BFEC 0880bd18
	bl       Sub_02010954             ; 0209BFF0 57d2fdeb
	pop      {r3, pc}                 ; 0209BFF4 0880bde8
	.word    0x02232828          ; 0209BFF8


Sub_0209BFFC::
; General logic (not yet identified)
; arm at 0x0209BFFC, 0xBC bytes
; calls: Sub_0201092C, Sub_02010954, DivmodU32, Sub_0209C0B8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0209BFFC f8432de9
	ldr      r8, [pc, #0xd4]          ; 0209C000 d4809fe5
	mov      r7, r0                   ; 0209C004 0070a0e1
	ldr      r0, [r8]                 ; 0209C008 000098e5
	mov      r6, r1                   ; 0209C00C 0160a0e1
	mov      sb, #0                   ; 0209C010 0090a0e3
	cmp      r0, #1                   ; 0209C014 010050e3
	movne    r0, sb                   ; 0209C018 0900a011
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0209C01C f883bd18
	bl       Sub_0201092C             ; 0209C020 41d2fdeb
	mov      r5, r0                   ; 0209C024 0050a0e1
	bl       Sub_02010954             ; 0209C028 49d2fdeb
	mov      r4, r0                   ; 0209C02C 0040a0e1
	tst      r7, #3                   ; 0209C030 030017e3
	beq      .loc_0209C050            ; 0209C034 0500000a
	mvn      r0, #0                   ; 0209C038 0000e0e3
	str      r0, [r8]                 ; 0209C03C 000088e5
	mov      r0, #3                   ; 0209C040 0300a0e3
	str      r0, [r8, #4]             ; 0209C044 040088e5
	mov      r0, sb                   ; 0209C048 0900a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0209C04C f883bde8
.loc_0209C050:
	sub      r0, r4, #1               ; 0209C050 010044e2
	tst      r6, r0                   ; 0209C054 000016e1
	beq      .loc_0209C074            ; 0209C058 0500000a
	mvn      r0, #0                   ; 0209C05C 0000e0e3
	str      r0, [r8]                 ; 0209C060 000088e5
	mov      r0, #3                   ; 0209C064 0300a0e3
	str      r0, [r8, #4]             ; 0209C068 040088e5
	mov      r0, sb                   ; 0209C06C 0900a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0209C070 f883bde8
.loc_0209C074:
	str      r7, [r8, #0x1c]          ; 0209C074 1c7088e5
	mov      r0, r6                   ; 0209C078 0600a0e1
	mov      r1, r4                   ; 0209C07C 0410a0e1
	str      r6, [r8, #0x20]          ; 0209C080 206088e5
	bl       DivmodU32                ; 0209C084 3a20feeb
	mov      r6, r0                   ; 0209C088 0060a0e1
	mov      r0, r5                   ; 0209C08C 0500a0e1
	mov      r1, r4                   ; 0209C090 0410a0e1
	bl       DivmodU32                ; 0209C094 3620feeb
	cmp      r6, r0                   ; 0209C098 000056e1
	bls      Sub_0209C0B8             ; 0209C09C 0500009a
	mvn      r0, #0                   ; 0209C0A0 0000e0e3
	str      r0, [r8]                 ; 0209C0A4 000088e5
	mov      r0, #8                   ; 0209C0A8 0800a0e3
	str      r0, [r8, #4]             ; 0209C0AC 040088e5
	mov      r0, sb                   ; 0209C0B0 0900a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0209C0B4 f883bde8


Sub_0209C0B8::
; General logic (not yet identified)
; arm at 0x0209C0B8, 0x28 bytes
; calls: DivmodU32
; called from 1 known site(s)
	.arm
	ldr      r1, [r8, #0xc0]          ; 0209C0B8 c01098e5
	bl       DivmodU32                ; 0209C0BC 2c20feeb
	mov      r1, r6                   ; 0209C0C0 0610a0e1
	bl       DivmodU32                ; 0209C0C4 2a20feeb
	str      r0, [r8, #0x34]          ; 0209C0C8 340088e5
	mov      r0, #2                   ; 0209C0CC 0200a0e3
	stm      r8, {r0, sb}             ; 0209C0D0 010288e8
	mov      r0, #1                   ; 0209C0D4 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0209C0D8 f883bde8
	.word    0x02232828          ; 0209C0DC


Thunk_0209C0E0::
; Thunk/veneer: forwards control to another routine
; arm at 0x0209C0E0, 0x10 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0209C0E0 04009fe5
	ldr      r0, [r0, #4]             ; 0209C0E4 040090e5
	bx       lr                       ; 0209C0E8 1eff2fe1
	.word    0x02232828          ; 0209C0EC


Sub_0209C0F0::
; Leaf function (calls nothing)
; arm at 0x0209C0F0, 0x70 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x64]          ; 0209C0F0 64009fe5
	ldr      r1, [r0, #4]             ; 0209C0F4 041090e5
	cmp      r1, #0xb                 ; 0209C0F8 0b0051e3
	addls    pc, pc, r1, lsl #2       ; 0209C0FC 01f18f90
	b        .loc_0209C150            ; 0209C100 120000ea
	.word    0xEA000011          ; 0209C104
	.word    0xEA000009          ; 0209C108
	.word    0xEA000008          ; 0209C10C
	.word    0xEA000007          ; 0209C110
	.word    0xEA000006          ; 0209C114
	.word    0xEA000005          ; 0209C118
	.word    0xEA000007          ; 0209C11C
	.word    0xEA000006          ; 0209C120
	.word    0xEA000009          ; 0209C124
	.word    0xEA000008          ; 0209C128
	.word    0xEA000007          ; 0209C12C
	.word    0xEA000006          ; 0209C130
	.word    0xE3A01000          ; 0209C134
	.word    0xE5801000          ; 0209C138
	.word    0xEA000002          ; 0209C13C
	.word    0xE3A01002          ; 0209C140
	.word    0xE5801000          ; 0209C144
	.word    0xE3A01000          ; 0209C148
	.word    0xE5801004          ; 0209C14C
.loc_0209C150:
	ldr      r0, [pc, #4]             ; 0209C150 04009fe5
	ldr      r0, [r0]                 ; 0209C154 000090e5
	bx       lr                       ; 0209C158 1eff2fe1
	.word    0x02232828          ; 0209C15C


Sub_0209C160::
; Leaf function (calls nothing)
; arm at 0x0209C160, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0209C160 10009fe5
	ldr      r0, [r0]                 ; 0209C164 000090e5
	cmp      r0, #2                   ; 0209C168 020050e3
	moveq    r0, #1                   ; 0209C16C 0100a003
	movne    r0, #0                   ; 0209C170 0000a013
	bx       lr                       ; 0209C174 1eff2fe1
	.word    0x02232828          ; 0209C178


Sub_0209C17C::
; General logic (not yet identified)
; arm at 0x0209C17C, 0x50 bytes
; calls: Sub_02007EC4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0209C17C 08402de9
	ldr      r2, [pc, #0x40]          ; 0209C180 40209fe5
	ldr      r3, [r2]                 ; 0209C184 003092e5
	cmp      r3, #2                   ; 0209C188 020053e3
	movne    r0, #0                   ; 0209C18C 0000a013
	popne    {r3, pc}                 ; 0209C190 0880bd18
	mov      r3, #3                   ; 0209C194 0330a0e3
	str      r3, [r2]                 ; 0209C198 003082e5
	str      r0, [r2, #0x24]          ; 0209C19C 240082e5
	str      r1, [r2, #0x28]          ; 0209C1A0 281082e5
	mov      r0, #2                   ; 0209C1A4 0200a0e3
	str      r0, [r2, #0x50]          ; 0209C1A8 500082e5
	mov      r0, #0                   ; 0209C1AC 0000a0e3
	str      r0, [r2, #0x54]          ; 0209C1B0 540082e5
	ldr      r1, [r2, #0x1c]          ; 0209C1B4 1c1092e5
	ldr      r2, [r2, #0x20]          ; 0209C1B8 202092e5
	bl       Sub_02007EC4             ; 0209C1BC 40affdeb
	mov      r0, #1                   ; 0209C1C0 0100a0e3
	pop      {r3, pc}                 ; 0209C1C4 0880bde8
	.word    0x02232828          ; 0209C1C8


Sub_0209C1CC::
; General logic (not yet identified)
; arm at 0x0209C1CC, 0x64 bytes
; calls: Sub_02007EC4, Sub_02007ED8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209C1CC 38402de9
	ldr      r4, [pc, #0x54]          ; 0209C1D0 54409fe5
	mov      r5, r1                   ; 0209C1D4 0150a0e1
	ldr      r1, [r4]                 ; 0209C1D8 001094e5
	cmp      r1, #2                   ; 0209C1DC 020051e3
	movne    r0, #0                   ; 0209C1E0 0000a013
	popne    {r3, r4, r5, pc}         ; 0209C1E4 3880bd18
	mov      r1, #4                   ; 0209C1E8 0410a0e3
	str      r1, [r4]                 ; 0209C1EC 001084e5
	str      r0, [r4, #0x24]          ; 0209C1F0 240084e5
	str      r5, [r4, #0x28]          ; 0209C1F4 285084e5
	mov      r0, #7                   ; 0209C1F8 0700a0e3
	str      r0, [r4, #0x50]          ; 0209C1FC 500084e5
	mov      r0, #0                   ; 0209C200 0000a0e3
	str      r0, [r4, #0x54]          ; 0209C204 540084e5
	ldr      r1, [r4, #0x1c]          ; 0209C208 1c1094e5
	ldr      r2, [r4, #0x20]          ; 0209C20C 202094e5
	bl       Sub_02007EC4             ; 0209C210 2baffdeb
	ldr      r0, [r4, #0x24]          ; 0209C214 240094e5
	ldr      r1, [r4, #0x1c]          ; 0209C218 1c1094e5
	mov      r2, r5                   ; 0209C21C 0520a0e1
	bl       Sub_02007ED8             ; 0209C220 2caffdeb
	mov      r0, #1                   ; 0209C224 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0209C228 3880bde8
	.word    0x02232828          ; 0209C22C


Sub_0209C230::
; General logic (not yet identified)
; arm at 0x0209C230, 0x4C bytes
; calls: Sub_02007EC4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0209C230 08402de9
	ldr      r0, [pc, #0x3c]          ; 0209C234 3c009fe5
	ldr      r1, [r0]                 ; 0209C238 001090e5
	cmp      r1, #2                   ; 0209C23C 020051e3
	movne    r0, #0                   ; 0209C240 0000a013
	popne    {r3, pc}                 ; 0209C244 0880bd18
	mov      r1, #4                   ; 0209C248 0410a0e3
	str      r1, [r0]                 ; 0209C24C 001080e5
	mov      r1, #0xa                 ; 0209C250 0a10a0e3
	mov      r3, #0                   ; 0209C254 0030a0e3
	str      r1, [r0, #0x50]          ; 0209C258 501080e5
	str      r3, [r0, #0x54]          ; 0209C25C 543080e5
	ldr      r1, [r0, #0x1c]          ; 0209C260 1c1090e5
	ldr      r2, [r0, #0x20]          ; 0209C264 202090e5
	sub      r0, r3, #1               ; 0209C268 010043e2
	bl       Sub_02007EC4             ; 0209C26C 14affdeb
	mov      r0, #1                   ; 0209C270 0100a0e3
	pop      {r3, pc}                 ; 0209C274 0880bde8
	.word    0x02232828          ; 0209C278


Sub_0209C27C::
; Leaf function (calls nothing)
; arm at 0x0209C27C, 0x28 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x1c]          ; 0209C27C 1c009fe5
	ldr      r0, [r0]                 ; 0209C280 000090e5
	cmp      r0, #2                   ; 0209C284 020050e3
	moveq    r0, #1                   ; 0209C288 0100a003
	bxeq     lr                       ; 0209C28C 1eff2f01
	cmn      r0, #1                   ; 0209C290 010070e3
	moveq    r0, #1                   ; 0209C294 0100a003
	movne    r0, #0                   ; 0209C298 0000a013
	bx       lr                       ; 0209C29C 1eff2fe1
	.word    0x02232828          ; 0209C2A0


Sub_0209C2A4::
; Leaf function (calls nothing)
; arm at 0x0209C2A4, 0x4C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x40]          ; 0209C2A4 40009fe5
	mov      r2, #0                   ; 0209C2A8 0020a0e3
	str      r2, [r0]                 ; 0209C2AC 002080e5
	str      r2, [r0, #4]             ; 0209C2B0 042080e5
	str      r2, [r0, #8]             ; 0209C2B4 082080e5
	str      r2, [r0, #0xc]           ; 0209C2B8 0c2080e5
	str      r2, [r0, #0x10]          ; 0209C2BC 102080e5
	str      r2, [r0, #0x14]          ; 0209C2C0 142080e5
	str      r2, [r0, #0x18]          ; 0209C2C4 182080e5
	str      r2, [r0, #0x1c]          ; 0209C2C8 1c2080e5
	str      r2, [r0, #0x20]          ; 0209C2CC 202080e5
	str      r2, [r0, #0x24]          ; 0209C2D0 242080e5
	str      r2, [r0, #0x28]          ; 0209C2D4 282080e5
	sub      r1, r2, #1               ; 0209C2D8 011042e2
	str      r1, [r0, #0x38]          ; 0209C2DC 381080e5
	str      r2, [r0, #0x50]          ; 0209C2E0 502080e5
	str      r2, [r0, #0x54]          ; 0209C2E4 542080e5
	bx       lr                       ; 0209C2E8 1eff2fe1
	.word    0x02232828          ; 0209C2EC


Sub_0209C2F0::
; General logic (not yet identified)
; arm at 0x0209C2F0, 0x30 bytes
; calls: Sub_0209C320, Sub_02004EC4
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0209C2F0 08402de9
	bl       Sub_0209C320             ; 0209C2F4 090000eb
	bl       Sub_02004EC4             ; 0209C2F8 f1a2fdeb
	cmn      r0, #3                   ; 0209C2FC 030070e3
	ldreq    r1, [pc, #0x14]          ; 0209C300 14109f05
	moveq    r0, #0                   ; 0209C304 0000a003
	streq    r0, [r1, #0x10]          ; 0209C308 10008105
	ldrne    r1, [pc, #8]             ; 0209C30C 08109f15
	strne    r0, [r1, #0x10]          ; 0209C310 10008115
	movne    r0, #1                   ; 0209C314 0100a013
	pop      {r3, pc}                 ; 0209C318 0880bde8
	.word    0x02232828          ; 0209C31C


Sub_0209C320::
; General logic (not yet identified)
; arm at 0x0209C320, 0x38 bytes
; calls: Sub_02004F1C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0209C320 08402de9
	ldr      r0, [pc, #0x28]          ; 0209C324 28009fe5
	ldr      r0, [r0, #0x10]          ; 0209C328 100090e5
	cmn      r0, #3                   ; 0209C32C 030070e3
	cmpne    r0, #0                   ; 0209C330 00005013
	beq      .loc_0209C344            ; 0209C334 0200000a
	lsl      r0, r0, #0x10            ; 0209C338 0008a0e1
	lsr      r0, r0, #0x10            ; 0209C33C 2008a0e1
	bl       Sub_02004F1C             ; 0209C340 f5a2fdeb
.loc_0209C344:
	ldr      r0, [pc, #8]             ; 0209C344 08009fe5
	mov      r1, #0                   ; 0209C348 0010a0e3
	str      r1, [r0, #0x10]          ; 0209C34C 101080e5
	pop      {r3, pc}                 ; 0209C350 0880bde8
	.word    0x02232828          ; 0209C354


Sub_0209C358::
; Leaf function (calls nothing)
; arm at 0x0209C358, 0x18 bytes
; called from 4 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0209C358 0c009fe5
	ldr      r0, [r0, #0x10]          ; 0209C35C 100090e5
	lsl      r0, r0, #0x10            ; 0209C360 0008a0e1
	lsr      r0, r0, #0x10            ; 0209C364 2008a0e1
	bx       lr                       ; 0209C368 1eff2fe1
	.word    0x02232828          ; 0209C36C


CacheMpu_0209C370::
; General logic (not yet identified)
; arm at 0x0209C370, 0x8C bytes, class: cache_mpu
; calls: Thunk_02010974, Sub_0200FC10, CacheMpu_0200FCD8
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209C370 10402de9
	bl       Thunk_02010974           ; 0209C374 7ed1fdeb
	movs     r4, r0                   ; 0209C378 0040b0e1
	beq      .loc_0209C39C            ; 0209C37C 0600000a
	bl       Sub_0200FC10             ; 0209C380 22cefdeb
	ldr      r1, [pc, #0x18]          ; 0209C384 18109fe5
	str      r0, [r1, #8]             ; 0209C388 080081e5
	ldr      r0, [r1, #0x10]          ; 0209C38C 100091e5
	lsl      r0, r0, #0x10            ; 0209C390 0008a0e1
	lsr      r0, r0, #0x10            ; 0209C394 2008a0e1
	bl       CacheMpu_0200FCD8        ; 0209C398 4ecefdeb
.loc_0209C39C:
	mov      r0, r4                   ; 0209C39C 0400a0e1
	pop      {r4, pc}                 ; 0209C3A0 1080bde8
	.word    0x02232828          ; 0209C3A4
	.word    0xE59F0048          ; 0209C3A8
	.word    0xE3E01000          ; 0209C3AC
	.word    0xE5801000          ; 0209C3B0
	.word    0xE5901004          ; 0209C3B4
	.word    0xE3510005          ; 0209C3B8
	.word    0x908FF101          ; 0209C3BC
	.word    0xEA000008          ; 0209C3C0
	.word    0xEA000007          ; 0209C3C4
	.word    0xEA000006          ; 0209C3C8
	.word    0xEA000005          ; 0209C3CC
	.word    0xEA000004          ; 0209C3D0
	.word    0xEA000000          ; 0209C3D4
	.word    0xEA000002          ; 0209C3D8
	.word    0xE3A0100A          ; 0209C3DC
	.word    0xE5801004          ; 0209C3E0
	.word    0xE12FFF1E          ; 0209C3E4
	.word    0xE59F0008          ; 0209C3E8
	.word    0xE3A0100B          ; 0209C3EC
	.word    0xE5801004          ; 0209C3F0
	.word    0xE12FFF1E          ; 0209C3F4
	.word    0x02232828          ; 0209C3F8


Sub_0209C3FC::
; Leaf function (calls nothing)
; arm at 0x0209C3FC, 0x274 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0209C3FC f8432de9
	ldr      r5, [pc, #0x25c]         ; 0209C400 5c529fe5
	mov      r4, #0                   ; 0209C404 0040a0e3
	ldr      r0, [r5, #0x50]          ; 0209C408 500095e5
	cmp      r0, #6                   ; 0209C40C 060050e3
	addls    pc, pc, r0, lsl #2       ; 0209C410 00f18f90
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0209C414 f883bde8
	.word    0xE8BD83F8          ; 0209C418
	.word    0xEA00008B          ; 0209C41C
	.word    0xEA000003          ; 0209C420
	.word    0xEA000009          ; 0209C424
	.word    0xE8BD83F8          ; 0209C428
	.word    0xEA00003C          ; 0209C42C
	.word    0xEA000051          ; 0209C430
	.word    0xE5950038          ; 0209C434
	.word    0xE3700001          ; 0209C438
	.word    0x13A00005          ; 0209C43C
	.word    0x15850050          ; 0209C440
	.word    0x18BD83F8          ; 0209C444
	.word    0xEB0000F4          ; 0209C448
	.word    0xE8BD83F8          ; 0209C44C
	.word    0xE5950008          ; 0209C450
	.word    0xE3500000          ; 0209C454
	.word    0x1A00002F          ; 0209C458
	.word    0xE595401C          ; 0209C45C
	.word    0xE3A03001          ; 0209C460
	.word    0xE3A02000          ; 0209C464
	.word    0xE0841102          ; 0209C468
	.word    0xE0850102          ; 0209C46C
	.word    0xE5911010          ; 0209C470
	.word    0xE590002C          ; 0209C474
	.word    0xE1510000          ; 0209C478
	.word    0x13A03000          ; 0209C47C
	.word    0x1A000002          ; 0209C480
	.word    0xE2822001          ; 0209C484
	.word    0xE3520002          ; 0209C488
	.word    0xBAFFFFF5          ; 0209C48C
	.word    0xE3530000          ; 0209C490
	.word    0x15941018          ; 0209C494
	.word    0x15950044          ; 0209C498
	.word    0x11500001          ; 0209C49C
	.word    0xAA000006          ; 0209C4A0
	.word    0xE595004C          ; 0209C4A4
	.word    0xE1500001          ; 0209C4A8
	.word    0xC595003C          ; 0209C4AC
	.word    0xC2400001          ; 0209C4B0
	.word    0xC5850040          ; 0209C4B4
	.word    0xC5940018          ; 0209C4B8
	.word    0xC5850044          ; 0209C4BC
	.word    0xEB0000E0          ; 0209C4C0
	.word    0xE3E01000          ; 0209C4C4
	.word    0xE1500001          ; 0209C4C8
	.word    0x0A000002          ; 0209C4CC
	.word    0xE3500000          ; 0209C4D0
	.word    0x0A000004          ; 0209C4D4
	.word    0xE8BD83F8          ; 0209C4D8
	.word    0xE5851000          ; 0209C4DC
	.word    0xE3A00009          ; 0209C4E0
	.word    0xE5850004          ; 0209C4E4
	.word    0xE8BD83F8          ; 0209C4E8
	.word    0xE5950040          ; 0209C4EC
	.word    0xE1500001          ; 0209C4F0
	.word    0xD5851000          ; 0209C4F4
	.word    0xD3A00006          ; 0209C4F8
	.word    0xD5850004          ; 0209C4FC
	.word    0xD8BD83F8          ; 0209C500
	.word    0xE3A00002          ; 0209C504
	.word    0xE5850050          ; 0209C508
	.word    0xE5950044          ; 0209C50C
	.word    0xE5850038          ; 0209C510
	.word    0xE585004C          ; 0209C514
	.word    0xE8BD83F8          ; 0209C518
	.word    0xEBFFFFA1          ; 0209C51C
	.word    0xE8BD83F8          ; 0209C520
	.word    0xE5950038          ; 0209C524
	.word    0xE5951034          ; 0209C528
	.word    0xE5956020          ; 0209C52C
	.word    0xEBFE1F0F          ; 0209C530
	.word    0xE59520C4          ; 0209C534
	.word    0xE59500C0          ; 0209C538
	.word    0xE5953014          ; 0209C53C
	.word    0xE0202091          ; 0209C540
	.word    0xE0000096          ; 0209C544
	.word    0xE595101C          ; 0209C548
	.word    0xE1A02006          ; 0209C54C
	.word    0xE12FFF33          ; 0209C550
	.word    0xE5850004          ; 0209C554
	.word    0xE3500000          ; 0209C558
	.word    0x13E00000          ; 0209C55C
	.word    0x15850000          ; 0209C560
	.word    0x15854050          ; 0209C564
	.word    0x03A00001          ; 0209C568
	.word    0x05850050          ; 0209C56C
	.word    0x03A00006          ; 0209C570
	.word    0x05850054          ; 0209C574
	.word    0xE8BD83F8          ; 0209C578
	.word    0xE5950008          ; 0209C57C
	.word    0xE3500000          ; 0209C580
	.word    0x1A00002A          ; 0209C584
	.word    0xE595601C          ; 0209C588
	.word    0xE59F80D4          ; 0209C58C
	.word    0xE896000F          ; 0209C590
	.word    0xE888000F          ; 0209C594
	.word    0xE1A07004          ; 0209C598
	.word    0xE1A00007          ; 0209C59C
	.word    0xE1A08004          ; 0209C5A0
	.word    0xE7868100          ; 0209C5A4
	.word    0xE2800001          ; 0209C5A8
	.word    0xE3500004          ; 0209C5AC
	.word    0xBAFFFFFB          ; 0209C5B0
	.word    0xE59F90B0          ; 0209C5B4
	.word    0xE1A00009          ; 0209C5B8
	.word    0xEBFDF595          ; 0209C5BC
	.word    0xE595101C          ; 0209C5C0
	.word    0xE5952028          ; 0209C5C4
	.word    0xE1A00009          ; 0209C5C8
	.word    0xEBFDF5A2          ; 0209C5CC
	.word    0xE1A00009          ; 0209C5D0
	.word    0xE1A01006          ; 0209C5D4
	.word    0xEBFDF5D1          ; 0209C5D8
	.word    0xE0850108          ; 0209C5DC
	.word    0xE7961108          ; 0209C5E0
	.word    0xE59000B0          ; 0209C5E4
	.word    0xE1510000          ; 0209C5E8
	.word    0x13A07001          ; 0209C5EC
	.word    0x1A000002          ; 0209C5F0
	.word    0xE2888001          ; 0209C5F4
	.word    0xE3580004          ; 0209C5F8
	.word    0xBAFFFFF6          ; 0209C5FC
	.word    0xE3570000          ; 0209C600
	.word    0x13E00000          ; 0209C604
	.word    0x15850000          ; 0209C608
	.word    0x13A00007          ; 0209C60C
	.word    0x15850004          ; 0209C610
	.word    0x1A000007          ; 0209C614
	.word    0xE595001C          ; 0209C618
	.word    0xE5951024          ; 0209C61C
	.word    0xE5952028          ; 0209C620
	.word    0xEBFDAE2B          ; 0209C624
	.word    0xE3A00002          ; 0209C628
	.word    0xE8850011          ; 0209C62C
	.word    0xEA000000          ; 0209C630
	.word    0xEBFFFF5B          ; 0209C634
	.word    0xE3A00000          ; 0209C638
	.word    0xE5850050          ; 0209C63C
	.word    0xE5850054          ; 0209C640
	.word    0xE5850024          ; 0209C644
	.word    0xE5850028          ; 0209C648
	.word    0xE8BD83F8          ; 0209C64C
	.word    0xEBFFFF46          ; 0209C650
	.word    0xE3500000          ; 0209C654
	.word    0x15950054          ; 0209C658
	.word    0x15850050          ; 0209C65C
	.word    0xE8BD83F8          ; 0209C660
	.word    0x02232828          ; 0209C664
	.word    0x022328D8          ; 0209C668
	.word    0x02232880          ; 0209C66C


Sub_0209C670::
; Leaf function (calls nothing)
; arm at 0x0209C670, 0x1D8 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0209C670 f0412de9
	ldr      r6, [pc, #0x19c]         ; 0209C674 9c619fe5
	mov      r4, #0                   ; 0209C678 0040a0e3
	ldr      r0, [r6, #0x50]          ; 0209C67C 500096e5
	cmp      r0, #0xa                 ; 0209C680 0a0050e3
	addls    pc, pc, r0, lsl #2       ; 0209C684 00f18f90
	pop      {r4, r5, r6, r7, r8, pc} ; 0209C688 f081bde8
	.word    0xE8BD81F0          ; 0209C68C
	.word    0xEA00005B          ; 0209C690
	.word    0xE8BD81F0          ; 0209C694
	.word    0xE8BD81F0          ; 0209C698
	.word    0xE8BD81F0          ; 0209C69C
	.word    0xE8BD81F0          ; 0209C6A0
	.word    0xE8BD81F0          ; 0209C6A4
	.word    0xEA00001C          ; 0209C6A8
	.word    0xEA00001B          ; 0209C6AC
	.word    0xEA000048          ; 0209C6B0
	.word    0xEAFFFFFF          ; 0209C6B4
	.word    0xE5960038          ; 0209C6B8
	.word    0xE5961034          ; 0209C6BC
	.word    0xE5965020          ; 0209C6C0
	.word    0xEBFE1EAA          ; 0209C6C4
	.word    0xE59620C4          ; 0209C6C8
	.word    0xE59600C0          ; 0209C6CC
	.word    0xE5963018          ; 0209C6D0
	.word    0xE0202091          ; 0209C6D4
	.word    0xE0000095          ; 0209C6D8
	.word    0xE596101C          ; 0209C6DC
	.word    0xE1A02005          ; 0209C6E0
	.word    0xE12FFF33          ; 0209C6E4
	.word    0xE5860004          ; 0209C6E8
	.word    0xE3500000          ; 0209C6EC
	.word    0x13E00000          ; 0209C6F0
	.word    0x15860000          ; 0209C6F4
	.word    0x15864050          ; 0209C6F8
	.word    0x03A00001          ; 0209C6FC
	.word    0x05860050          ; 0209C700
	.word    0x03A00009          ; 0209C704
	.word    0x05860054          ; 0209C708
	.word    0xE5960038          ; 0209C70C
	.word    0xE3700001          ; 0209C710
	.word    0xC2400001          ; 0209C714
	.word    0xC5860038          ; 0209C718
	.word    0xE8BD81F0          ; 0209C71C
	.word    0xE5960038          ; 0209C720
	.word    0xE596501C          ; 0209C724
	.word    0xE3700001          ; 0209C728
	.word    0x05950018          ; 0209C72C
	.word    0x05860038          ; 0209C730
	.word    0x12800001          ; 0209C734
	.word    0x15860038          ; 0209C738
	.word    0x15850018          ; 0209C73C
	.word    0xE5960038          ; 0209C740
	.word    0xE5961034          ; 0209C744
	.word    0xEBFE1E89          ; 0209C748
	.word    0xE59620C4          ; 0209C74C
	.word    0xE59600C0          ; 0209C750
	.word    0xE5963020          ; 0209C754
	.word    0xE0202091          ; 0209C758
	.word    0xE0080093          ; 0209C75C
	.word    0xE3A00000          ; 0209C760
	.word    0xE7854100          ; 0209C764
	.word    0xE2800001          ; 0209C768
	.word    0xE3500004          ; 0209C76C
	.word    0xBAFFFFFB          ; 0209C770
	.word    0xE59F70A0          ; 0209C774
	.word    0xE1A00007          ; 0209C778
	.word    0xEBFDF525          ; 0209C77C
	.word    0xE596101C          ; 0209C780
	.word    0xE5962028          ; 0209C784
	.word    0xE1A00007          ; 0209C788
	.word    0xEBFDF532          ; 0209C78C
	.word    0xE1A00007          ; 0209C790
	.word    0xE1A01005          ; 0209C794
	.word    0xEBFDF561          ; 0209C798
	.word    0xE596101C          ; 0209C79C
	.word    0xE5962020          ; 0209C7A0
	.word    0xE5963018          ; 0209C7A4
	.word    0xE1A00008          ; 0209C7A8
	.word    0xE12FFF33          ; 0209C7AC
	.word    0xE5860004          ; 0209C7B0
	.word    0xE3500000          ; 0209C7B4
	.word    0x13E00000          ; 0209C7B8
	.word    0x15860000          ; 0209C7BC
	.word    0x15864050          ; 0209C7C0
	.word    0x03A00001          ; 0209C7C4
	.word    0x05860050          ; 0209C7C8
	.word    0x03A00009          ; 0209C7CC
	.word    0x05860054          ; 0209C7D0
	.word    0xE8BD81F0          ; 0209C7D4
	.word    0xE5960008          ; 0209C7D8
	.word    0xE3500000          ; 0209C7DC
	.word    0x03A00002          ; 0209C7E0
	.word    0x08860011          ; 0209C7E4
	.word    0x0A000000          ; 0209C7E8
	.word    0xEBFFFEED          ; 0209C7EC
	.word    0xE5864050          ; 0209C7F0
	.word    0xE5864054          ; 0209C7F4
	.word    0xE5864024          ; 0209C7F8
	.word    0xE5864028          ; 0209C7FC
	.word    0xE8BD81F0          ; 0209C800
	.word    0xEBFFFED9          ; 0209C804
	.word    0xE3500000          ; 0209C808
	.word    0x15960054          ; 0209C80C
	.word    0x15860050          ; 0209C810
	.word    0xE8BD81F0          ; 0209C814
	.word    0x02232828          ; 0209C818
	.word    0x02232880          ; 0209C81C
	.word    0xE59F0018          ; 0209C820
	.word    0xE3A01000          ; 0209C824
	.word    0xE580103C          ; 0209C828
	.word    0xE2411001          ; 0209C82C
	.word    0xE5801040          ; 0209C830
	.word    0xE59FC008          ; 0209C834
	.word    0xE5801044          ; 0209C838
	.word    0xE12FFF1C          ; 0209C83C
	.word    0x02232828          ; 0209C840
	; func pointer -> Sub_0209C848
	.word    0x0209C848          ; 0209C844


Sub_0209C848::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0209C848, 0x7C bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209C848 38402de9
	ldr      r4, [pc, #0x6c]          ; 0209C84C 6c409fe5
	ldr      r3, [r4, #0x3c]          ; 0209C850 3c3094e5
	ldr      r0, [r4, #0x34]          ; 0209C854 340094e5
	cmp      r3, r0                   ; 0209C858 000053e1
	bhs      .loc_0209C8B8            ; 0209C85C 1500002a
	ldr      r1, [r4, #0xc4]          ; 0209C860 c41094e5
	ldr      r0, [r4, #0xc0]          ; 0209C864 c00094e5
	ldr      r2, [r4, #0x20]          ; 0209C868 202094e5
	mla      r0, r3, r0, r1           ; 0209C86C 931020e0
	mul      r0, r2, r0               ; 0209C870 920000e0
	add      r1, r3, #1               ; 0209C874 011083e2
	str      r0, [r4, #0x48]          ; 0209C878 480084e5
	str      r1, [r4, #0x3c]          ; 0209C87C 3c1084e5
	mov      r5, #0x20                ; 0209C880 2050a0e3
	ldr      r1, [r4, #0x1c]          ; 0209C884 1c1094e5
	ldr      r3, [r4, #0x14]          ; 0209C888 143094e5
	mov      r2, r5                   ; 0209C88C 0520a0e1
	blx      r3                       ; 0209C890 33ff2fe1
	cmp      r0, #0                   ; 0209C894 000050e3
	str      r0, [r4, #4]             ; 0209C898 040084e5
	subne    r0, r5, #0x21            ; 0209C89C 21004512
	strne    r0, [r4]                 ; 0209C8A0 00008415
	moveq    r0, #1                   ; 0209C8A4 0100a003
	streq    r0, [r4, #0x50]          ; 0209C8A8 50008405
	moveq    r1, #3                   ; 0209C8AC 0310a003
	streq    r1, [r4, #0x54]          ; 0209C8B0 54108405
	pop      {r3, r4, r5, pc}         ; 0209C8B4 3880bde8
.loc_0209C8B8:
	mov      r0, #0                   ; 0209C8B8 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0209C8BC 3880bde8
	.word    0x02232828          ; 0209C8C0


Sub_0209C8C4::
; Leaf function (calls nothing)
; arm at 0x0209C8C4, 0x3C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0209C8C4 10009fe5
	ldr      r0, [r0, #0x38]          ; 0209C8C8 380090e5
	cmn      r0, #1                   ; 0209C8CC 010070e3
	moveq    r0, #1                   ; 0209C8D0 0100a003
	movne    r0, #0                   ; 0209C8D4 0000a013
	bx       lr                       ; 0209C8D8 1eff2fe1
	.word    0x02232828          ; 0209C8DC
	.word    0xE59F0010          ; 0209C8E0
	.word    0xE3E02000          ; 0209C8E4
	.word    0xE59F100C          ; 0209C8E8
	.word    0xE5802038          ; 0209C8EC
	.word    0xE580104C          ; 0209C8F0
	.word    0xE12FFF1E          ; 0209C8F4
	.word    0x02232828          ; 0209C8F8
	.word    0x00989680          ; 0209C8FC


Backup_0209C900::
; General logic (not yet identified)
; arm at 0x0209C900, 0x74 bytes, class: backup
; calls: Sub_02010918, Sub_0209C358, Thunk_0200FCC8, Backup_0201086C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0209C900 f0402de9
	sub      sp, sp, #0x14            ; 0209C904 14d04de2
	mov      r7, r0                   ; 0209C908 0070a0e1
	mov      r6, r1                   ; 0209C90C 0160a0e1
	mov      r5, r2                   ; 0209C910 0250a0e1
	bl       Sub_02010918             ; 0209C914 ffcffdeb
	and      r0, r0, #0xff            ; 0209C918 ff0000e2
	cmp      r0, #1                   ; 0209C91C 010050e3
	addne    sp, sp, #0x14            ; 0209C920 14d08d12
	movne    r0, #4                   ; 0209C924 0400a013
	popne    {r4, r5, r6, r7, pc}     ; 0209C928 f080bd18
	bl       Sub_0209C358             ; 0209C92C 89feffeb
	bl       Thunk_0200FCC8           ; 0209C930 e4ccfdeb
	mov      r4, #0                   ; 0209C934 0040a0e3
	str      r4, [sp]                 ; 0209C938 00408de5
	mov      r1, #1                   ; 0209C93C 0110a0e3
	str      r1, [sp, #4]             ; 0209C940 04108de5
	mov      r0, #6                   ; 0209C944 0600a0e3
	str      r0, [sp, #8]             ; 0209C948 08008de5
	str      r1, [sp, #0xc]           ; 0209C94C 0c108de5
	mov      r0, r7                   ; 0209C950 0700a0e1
	mov      r1, r6                   ; 0209C954 0610a0e1
	mov      r2, r5                   ; 0209C958 0520a0e1
	mov      r3, r4                   ; 0209C95C 0430a0e1
	str      r4, [sp, #0x10]          ; 0209C960 10408de5
	bl       Backup_0201086C          ; 0209C964 c0cffdeb
	mov      r0, r4                   ; 0209C968 0400a0e1
	add      sp, sp, #0x14            ; 0209C96C 14d08de2
	pop      {r4, r5, r6, r7, pc}     ; 0209C970 f080bde8


Backup_0209C974::
; General logic (not yet identified)
; arm at 0x0209C974, 0x7C bytes, class: backup
; calls: Sub_02010918, Sub_0209C358, Thunk_0200FCC8, Backup_0201086C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0209C974 f0402de9
	sub      sp, sp, #0x14            ; 0209C978 14d04de2
	mov      r7, r0                   ; 0209C97C 0070a0e1
	mov      r6, r1                   ; 0209C980 0160a0e1
	mov      r5, r2                   ; 0209C984 0250a0e1
	bl       Sub_02010918             ; 0209C988 e2cffdeb
	and      r0, r0, #0xff            ; 0209C98C ff0000e2
	cmp      r0, #1                   ; 0209C990 010050e3
	addne    sp, sp, #0x14            ; 0209C994 14d08d12
	movne    r0, #4                   ; 0209C998 0400a013
	popne    {r4, r5, r6, r7, pc}     ; 0209C99C f080bd18
	bl       Sub_0209C358             ; 0209C9A0 6cfeffeb
	bl       Thunk_0200FCC8           ; 0209C9A4 c7ccfdeb
	mov      r4, #0                   ; 0209C9A8 0040a0e3
	str      r4, [sp]                 ; 0209C9AC 00408de5
	mov      r0, #1                   ; 0209C9B0 0100a0e3
	str      r0, [sp, #4]             ; 0209C9B4 04008de5
	mov      r0, #8                   ; 0209C9B8 0800a0e3
	str      r0, [sp, #8]             ; 0209C9BC 08008de5
	mov      ip, #0xa                 ; 0209C9C0 0ac0a0e3
	mov      r0, r6                   ; 0209C9C4 0600a0e1
	mov      r1, r7                   ; 0209C9C8 0710a0e1
	mov      r2, r5                   ; 0209C9CC 0520a0e1
	mov      r3, r4                   ; 0209C9D0 0430a0e1
	str      ip, [sp, #0xc]           ; 0209C9D4 0cc08de5
	mov      r5, #2                   ; 0209C9D8 0250a0e3
	str      r5, [sp, #0x10]          ; 0209C9DC 10508de5
	bl       Backup_0201086C          ; 0209C9E0 a1cffdeb
	mov      r0, r4                   ; 0209C9E4 0400a0e1
	add      sp, sp, #0x14            ; 0209C9E8 14d08de2
	pop      {r4, r5, r6, r7, pc}     ; 0209C9EC f080bde8


Sub_0209C9F0::
; Leaf function (calls nothing)
; arm at 0x0209C9F0, 0x1C bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0209C9F0 08402de9
	cmp      r0, #0                   ; 0209C9F4 000050e3
	beq      .loc_0209CA00            ; 0209C9F8 0000000a
	blx      r0                       ; 0209C9FC 30ff2fe1
.loc_0209CA00:
	ldr      r0, [pc]                 ; 0209CA00 00009fe5
	pop      {r3, pc}                 ; 0209CA04 0880bde8
	.word    0xFFE41136          ; 0209CA08


Sub_0209CA0C::
; Leaf function (calls nothing)
; arm at 0x0209CA0C, 0x1C bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0209CA0C 08402de9
	cmp      r0, #0                   ; 0209CA10 000050e3
	beq      .loc_0209CA1C            ; 0209CA14 0000000a
	blx      r0                       ; 0209CA18 30ff2fe1
.loc_0209CA1C:
	ldr      r0, [pc]                 ; 0209CA1C 00009fe5
	pop      {r3, pc}                 ; 0209CA20 0880bde8
	.word    0xFFE412C4          ; 0209CA24


Sub_0209CA28::
; Leaf function (calls nothing)
; arm at 0x0209CA28, 0x1C bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0209CA28 08402de9
	cmp      r0, #0                   ; 0209CA2C 000050e3
	beq      .loc_0209CA38            ; 0209CA30 0000000a
	blx      r0                       ; 0209CA34 30ff2fe1
.loc_0209CA38:
	ldr      r0, [pc]                 ; 0209CA38 00009fe5
	pop      {r3, pc}                 ; 0209CA3C 0880bde8
	.word    0xFFE412C4          ; 0209CA40


Sub_0209CA44::
; Leaf function (calls nothing)
; arm at 0x0209CA44, 0x1C bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0209CA44 08402de9
	cmp      r0, #0                   ; 0209CA48 000050e3
	beq      .loc_0209CA54            ; 0209CA4C 0000000a
	blx      r0                       ; 0209CA50 30ff2fe1
.loc_0209CA54:
	ldr      r0, [pc]                 ; 0209CA54 00009fe5
	pop      {r3, pc}                 ; 0209CA58 0880bde8
	.word    0x001BF27F          ; 0209CA5C


Sub_0209CA60::
; Leaf function (calls nothing)
; arm at 0x0209CA60, 0x1C bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0209CA60 08402de9
	cmp      r0, #0                   ; 0209CA64 000050e3
	beq      .loc_0209CA70            ; 0209CA68 0000000a
	blx      r0                       ; 0209CA6C 30ff2fe1
.loc_0209CA70:
	ldr      r0, [pc]                 ; 0209CA70 00009fe5
	pop      {r3, pc}                 ; 0209CA74 0880bde8
	.word    0x001BEFCB          ; 0209CA78


Sub_0209CA7C::
; Leaf function (calls nothing)
; arm at 0x0209CA7C, 0x1C bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0209CA7C 08402de9
	cmp      r0, #0                   ; 0209CA80 000050e3
	beq      .loc_0209CA8C            ; 0209CA84 0000000a
	blx      r0                       ; 0209CA88 30ff2fe1
.loc_0209CA8C:
	ldr      r0, [pc]                 ; 0209CA8C 00009fe5
	pop      {r3, pc}                 ; 0209CA90 0880bde8
	.word    0x001BEB10          ; 0209CA94


ScriptSub_0209CA98::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0209CA98, 0x2C bytes, class: memcpy
; called from 2 known site(s)
	.arm
	mov      ip, #7                   ; 0209CA98 07c0a0e3
.loc_0209CA9C:
	add      r3, r0, ip, lsl #2       ; 0209CA9C 0c3180e0
	ldr      r2, [r3, #0x54]          ; 0209CAA0 542093e5
	sub      ip, ip, #1               ; 0209CAA4 01c04ce2
	str      r2, [r3, #0x58]          ; 0209CAA8 582083e5
	cmp      ip, #0                   ; 0209CAAC 00005ce3
	bgt      .loc_0209CA9C            ; 0209CAB0 f9ffffca
	ldr      r2, [r0, #0x54]          ; 0209CAB4 542090e5
	str      r2, [r0, #0x58]          ; 0209CAB8 582080e5
	str      r1, [r0, #0x54]          ; 0209CABC 541080e5
	bx       lr                       ; 0209CAC0 1eff2fe1


ScriptReadArg::
; General logic (not yet identified)
; arm at 0x0209CAC4, 0x3C bytes
; calls: ScriptGetContext
; called from 151 known site(s)
	.arm
	push     {r3, lr}                 ; 0209CAC4 08402de9
	bl       ScriptGetContext         ; 0209CAC8 0c0000eb
	ldr      r2, [r0, #0x50]          ; 0209CACC 502090e5
	ldr      r1, [r0, #0x54]          ; 0209CAD0 541090e5
	ldr      r2, [r2, r1]             ; 0209CAD4 012092e7
	cmp      r2, #0x80000007          ; 0209CAD8 1e0152e3
	bgt      .loc_0209CAEC            ; 0209CADC 020000ca
	adds     r1, r2, #0x80000000      ; 0209CAE0 021192e2
	add      r1, r0, r1, lsl #2       ; 0209CAE4 011180e0
	ldr      r2, [r1, #0x78]          ; 0209CAE8 782091e5
.loc_0209CAEC:
	ldr      r1, [r0, #0x54]          ; 0209CAEC 541090e5
	add      r1, r1, #4               ; 0209CAF0 041081e2
	str      r1, [r0, #0x54]          ; 0209CAF4 541080e5
	mov      r0, r2                   ; 0209CAF8 0200a0e1
	pop      {r3, pc}                 ; 0209CAFC 0880bde8


ScriptGetContext::
; Thunk/veneer: forwards control to another routine
; arm at 0x0209CB00, 0x10 bytes
; called from 126 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0209CB00 04009fe5
	ldr      r0, [r0, #0x14]          ; 0209CB04 140090e5
	bx       lr                       ; 0209CB08 1eff2fe1
	.word    0x022328F0          ; 0209CB0C


ScriptClearRunFlag::
; Clears bit 4 (0x10) of the script context flags at +0x20.  Called after a
; wait op rewinds the pc.
; arm at 0x0209CB10, 0x18 bytes
; calls: ScriptGetContext
; called from 49 known site(s)
	.arm
	push     {r3, lr}                 ; 0209CB10 08402de9
	bl       ScriptGetContext         ; 0209CB14 f9ffffeb
	ldr      r1, [r0, #0x20]          ; 0209CB18 201090e5
	bic      r1, r1, #0x10            ; 0209CB1C 1010c1e3
	str      r1, [r0, #0x20]          ; 0209CB20 201080e5
	pop      {r3, pc}                 ; 0209CB24 0880bde8


Sub_0209CB28::
; General logic (not yet identified)
; arm at 0x0209CB28, 0x24 bytes
; calls: ScriptGetContext
; called from 13 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209CB28 38402de9
	mov      r5, r0                   ; 0209CB2C 0050a0e1
	mov      r4, r1                   ; 0209CB30 0140a0e1
	bl       ScriptGetContext         ; 0209CB34 f1ffffeb
	str      r5, [r0, #0x98]          ; 0209CB38 985080e5
	str      r4, [r0, #0x9c]          ; 0209CB3C 9c4080e5
	mov      r1, #0x190               ; 0209CB40 191ea0e3
	str      r1, [r0, #0x24]          ; 0209CB44 241080e5
	pop      {r3, r4, r5, pc}         ; 0209CB48 3880bde8


Sub_0209CB4C::
; General logic (not yet identified)
; arm at 0x0209CB4C, 0x64 bytes
; calls: TaskCreate
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0209CB4C 08402de9
	; func pointer
	ldr      r0, [pc, #0x44]          ; 0209CB50 44009fe5
	ldr      r1, [pc, #0x44]          ; 0209CB54 44109fe5
	bl       TaskCreate               ; 0209CB58 3371ffeb
	mov      r3, #0                   ; 0209CB5C 0030a0e3
	ldr      r2, [r0, #0x14]          ; 0209CB60 142090e5
	ldr      r1, [pc, #0x38]          ; 0209CB64 38109fe5
	; ptr 0x0209CBF8
	ldr      ip, [pc, #0x38]          ; 0209CB68 38c09fe5
	str      r2, [r1, #4]             ; 0209CB6C 042081e5
	ldr      r2, [pc, #0x34]          ; 0209CB70 34209fe5
	str      ip, [r0, #0x10]          ; 0209CB74 10c080e5
	str      r2, [r0, #0x1c]          ; 0209CB78 1c2080e5
	str      r3, [r0, #0x24]          ; 0209CB7C 243080e5
	sub      r2, r3, #1               ; 0209CB80 012043e2
	str      r2, [r0, #0x28]          ; 0209CB84 282080e5
	str      r3, [r0, #0x2c]          ; 0209CB88 2c3080e5
	str      r3, [r0, #0x20]          ; 0209CB8C 203080e5
	str      r3, [r0, #0x30]          ; 0209CB90 303080e5
	str      r0, [r1, #8]             ; 0209CB94 080081e5
	pop      {r3, pc}                 ; 0209CB98 0880bde8
	; func pointer -> Sub_0209CBB0
	.word    0x0209CBB0          ; 0209CB9C
	.word    0x00000206          ; 0209CBA0
	.word    0x022328F0          ; 0209CBA4
	.word    0x0209CBF8          ; 0209CBA8
	.word    0x45535953          ; 0209CBAC


Sub_0209CBB0::
; General logic (not yet identified)
; arm at 0x0209CBB0, 0x4C bytes
; calls: TaskGetCurrent, Sub_020AD130
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0209CBB0 08402de9
	bl       TaskGetCurrent           ; 0209CBB4 6171ffeb
	ldr      r2, [r0, #0x28]          ; 0209CBB8 282090e5
	mvn      r1, #0                   ; 0209CBBC 0010e0e3
	cmp      r2, r1                   ; 0209CBC0 010052e1
	strne    r2, [r0, #0x24]          ; 0209CBC4 24208015
	strne    r1, [r0, #0x28]          ; 0209CBC8 28108015
	ldr      r1, [r0, #0x24]          ; 0209CBCC 241090e5
	cmp      r1, #0                   ; 0209CBD0 000051e3
	beq      .loc_0209CBE4            ; 0209CBD4 0200000a
	cmp      r1, #0xc8                ; 0209CBD8 c80051e3
	beq      .loc_0209CBF0            ; 0209CBDC 0300000a
	pop      {r3, pc}                 ; 0209CBE0 0880bde8
.loc_0209CBE4:
	mov      r1, #0xc8                ; 0209CBE4 c810a0e3
	str      r1, [r0, #0x24]          ; 0209CBE8 241080e5
	pop      {r3, pc}                 ; 0209CBEC 0880bde8
.loc_0209CBF0:
	bl       Sub_020AD130             ; 0209CBF0 4e4100eb
	pop      {r3, pc}                 ; 0209CBF4 0880bde8
	.word    0xE12FFF1E          ; 0209CBF8


Filesys_0209CBFC::
; References strings: "/SCRIPT_DATA_ROM.PAK"
; Contains a loop
; arm at 0x0209CBFC, 0x160 bytes, class: filesys
; calls: HeapAlloc, AllocCountInc, EventFlagTest, Sub_020ADDE8, Memcpy_020B35FC, Sub_0208A1C0, FsReadFileRange, Sub_0209CDAC ...
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0209CBFC f8402de9
	mov      r6, r2                   ; 0209CC00 0260a0e1
	mov      r7, r0                   ; 0209CC04 0070a0e1
	mov      r5, r1                   ; 0209CC08 0150a0e1
	tst      r6, #0x1000000           ; 0209CC0C 010416e3
	mov      r4, #0                   ; 0209CC10 0040a0e3
	bne      .loc_0209CC38            ; 0209CC14 0700001a
	ldr      r0, [pc, #0x120]         ; 0209CC18 20019fe5
	ldr      r1, [pc, #0x120]         ; 0209CC1C 20119fe5
	ldr      r0, [r0]                 ; 0209CC20 000090e5
	mov      r2, #4                   ; 0209CC24 0420a0e3
	bl       HeapAlloc                ; 0209CC28 a72efeeb
	movs     r4, r0                   ; 0209CC2C 0040b0e1
	beq      .loc_0209CC38            ; 0209CC30 0000000a
	bl       AllocCountInc            ; 0209CC34 3775ffeb
.loc_0209CC38:
	mov      r0, #0x75                ; 0209CC38 7500a0e3
	bl       EventFlagTest            ; 0209CC3C 264100eb
	cmp      r0, #0                   ; 0209CC40 000050e3
	beq      .loc_0209CC50            ; 0209CC44 0100000a
	bl       Sub_020ADDE8             ; 0209CC48 664400eb
	b        .loc_0209CC5C            ; 0209CC4C 020000ea
.loc_0209CC50:
	tst      r6, #0x20000000          ; 0209CC50 020216e3
	beq      .loc_0209CC68            ; 0209CC54 0300000a
	mov      r0, r7                   ; 0209CC58 0700a0e1
.loc_0209CC5C:
	bl       Memcpy_020B35FC          ; 0209CC5C 665a00eb
	lsl      r0, r0, #0x10            ; 0209CC60 0008a0e1
	lsr      r7, r0, #0x10            ; 0209CC64 2078a0e1
.loc_0209CC68:
	cmp      r4, #0                   ; 0209CC68 000054e3
	bne      .loc_0209CC88            ; 0209CC6C 0500001a
	; string "/SCRIPT_DATA_ROM.PAK"
	ldr      r0, [pc, #0xd0]          ; 0209CC70 d0009fe5
	mov      r1, r7                   ; 0209CC74 0710a0e1
	mov      r2, #4                   ; 0209CC78 0420a0e3
	bl       Sub_0208A1C0             ; 0209CC7C 4fb5ffeb
	mov      r4, r0                   ; 0209CC80 0040a0e1
	b        .loc_0209CC9C            ; 0209CC84 040000ea
.loc_0209CC88:
	; string "/SCRIPT_DATA_ROM.PAK"
	ldr      r0, [pc, #0xbc]          ; 0209CC88 bc009fe5
	ldr      r3, [pc, #0xb0]          ; 0209CC8C b0309fe5
	mov      r1, r7                   ; 0209CC90 0710a0e1
	mov      r2, r4                   ; 0209CC94 0420a0e1
	bl       FsReadFileRange          ; 0209CC98 81b5ffeb
.loc_0209CC9C:
	ldr      r1, [r4]                 ; 0209CC9C 001094e5
	ldr      r0, [pc, #0xa8]          ; 0209CCA0 a8009fe5
	cmp      r1, r0                   ; 0209CCA4 000051e1
	bne      .loc_0209CCCC            ; 0209CCA8 0700001a
	ldr      r1, [r4, #0x14]          ; 0209CCAC 141094e5
	ldr      r0, [pc, #0x9c]          ; 0209CCB0 9c009fe5
	cmp      r1, r0                   ; 0209CCB4 000051e1
	beq      .loc_0209CCC0            ; 0209CCB8 0000000a
.loc_0209CCBC:
	b        .loc_0209CCBC            ; 0209CCBC feffffea
.loc_0209CCC0:
	orr      r6, r6, #0x40000000      ; 0209CCC0 016186e3
	ldr      r1, [r4, #4]             ; 0209CCC4 041094e5
	b        .loc_0209CCD0            ; 0209CCC8 000000ea
.loc_0209CCCC:
	mov      r1, #0                   ; 0209CCCC 0010a0e3
.loc_0209CCD0:
	mov      r0, r4                   ; 0209CCD0 0400a0e1
	mov      r2, r5                   ; 0209CCD4 0520a0e1
	bl       Sub_0209CDAC             ; 0209CCD8 330000eb
	mov      r4, r0                   ; 0209CCDC 0040a0e1
	bl       TaskFindById             ; 0209CCE0 1d71ffeb
	mov      r5, r0                   ; 0209CCE4 0050a0e1
	ldr      r2, [r5, #0x20]          ; 0209CCE8 202095e5
	orr      r1, r6, #0x40            ; 0209CCEC 401086e3
	orr      r1, r2, r1               ; 0209CCF0 011082e1
	str      r1, [r5, #0x20]          ; 0209CCF4 201085e5
	tst      r1, #0x10000000          ; 0209CCF8 010211e3
	beq      .loc_0209CD04            ; 0209CCFC 0000000a
	bl       Thunk_02113F98           ; 0209CD00 a4dc01eb
.loc_0209CD04:
	ldr      r0, [r5, #0x20]          ; 0209CD04 200095e5
	tst      r0, #0x8000000           ; 0209CD08 020310e3
	beq      .loc_0209CD38            ; 0209CD0C 0900000a
	ldr      r0, [pc, #0x40]          ; 0209CD10 40009fe5
	str      r5, [r0]                 ; 0209CD14 005080e5
	bl       Sub_020B32D4             ; 0209CD18 6d5900eb
	bl       Sub_02111E38             ; 0209CD1C 45d401eb
	mov      r0, r7                   ; 0209CD20 0700a0e1
	bl       Memcpy_020B365C          ; 0209CD24 4c5a00eb
	mvn      r1, #0                   ; 0209CD28 0010e0e3
	bl       Sub_0209EE00             ; 0209CD2C 330800eb
	mov      r0, #0x98                ; 0209CD30 9800a0e3
	bl       EventFlagSet             ; 0209CD34 c84000eb
.loc_0209CD38:
	mov      r0, r4                   ; 0209CD38 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0209CD3C f880bde8
	.word    0x02173614          ; 0209CD40
	.word    0x0000FA74          ; 0209CD44
	; ptr to string "/SCRIPT_DATA_ROM.PAK"
	.word    0x02153390          ; 0209CD48
	; ptr to string "/SCRIPT_DATA_ROM.PAK"
	.word    0x021533A8          ; 0209CD4C
	.word    0x68656164          ; 0209CD50
	.word    0x000003E9          ; 0209CD54
	.word    0x022328F0          ; 0209CD58


ScriptSub_0209CD5C::
; References strings: "/SCRIPT_DATA_ROM.PAK"
; arm at 0x0209CD5C, 0x20 bytes, class: filesys
; calls: TaskFindById
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209CD5C 38402de9
	mov      r5, r1                   ; 0209CD60 0150a0e1
	bl       TaskFindById             ; 0209CD64 fc70ffeb
	mov      r4, r0                   ; 0209CD68 0040a0e1
	ldr      r2, [r4, #0x50]          ; 0209CD6C 502094e5
	; string "/SCRIPT_DATA_ROM.PAK"
	ldr      r0, [pc, #0x28]          ; 0209CD70 28009fe5
	ldr      r3, [pc, #0x28]          ; 0209CD74 28309fe5
	mov      r1, r5                   ; 0209CD78 0510a0e1


Sub_0209CD7C::
; General logic (not yet identified)
; thumb at 0x0209CD7C, 0x30 bytes
; called from 0 known site(s)
	.thumb
	push     {r3, r6, lr}             ; 0209CD7C 48b5
	.hword   0xEBFF              ; 0209CD7E
	.word    0xE5942050          ; 0209CD80
	.word    0xE59F001C          ; 0209CD84
	.word    0xE5921000          ; 0209CD88
	.word    0xE1510000          ; 0209CD8C
	.word    0x05920004          ; 0209CD90
	.word    0x13A00000          ; 0209CD94
	.word    0xE5840054          ; 0209CD98
	.word    0xE8BD8038          ; 0209CD9C
	; ptr to string "/SCRIPT_DATA_ROM.PAK"
	.word    0x021533C0          ; 0209CDA0
	.word    0x0000FA74          ; 0209CDA4
	.word    0x68656164          ; 0209CDA8


Sub_0209CDAC::
; General logic (not yet identified)
; arm at 0x0209CDAC, 0x5C bytes
; calls: TaskCreate, Sub_0209CE08
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209CDAC 70402de9
	mov      r6, r0                   ; 0209CDB0 0060a0e1
	cmp      r2, #0                   ; 0209CDB4 000052e3
	ldreq    r2, [pc, #0x38]          ; 0209CDB8 38209f05
	ldr      r0, [pc, #0x38]          ; 0209CDBC 38009fe5
	mov      r5, r1                   ; 0209CDC0 0150a0e1
	cmp      r2, r0                   ; 0209CDC4 000052e1
	movhi    r2, r0                   ; 0209CDC8 0020a081
	; func pointer
	ldr      r0, [pc, #0x2c]          ; 0209CDCC 2c009fe5
	mov      r1, r2                   ; 0209CDD0 0210a0e1
	bl       TaskCreate               ; 0209CDD4 9470ffeb
	; func pointer
	ldr      r3, [pc, #0x24]          ; 0209CDD8 24309fe5
	mov      r4, r0                   ; 0209CDDC 0040a0e1
	mov      r1, r6                   ; 0209CDE0 0610a0e1
	mov      r2, r5                   ; 0209CDE4 0520a0e1
	str      r3, [r4, #0x10]          ; 0209CDE8 103084e5
	bl       Sub_0209CE08             ; 0209CDEC 050000eb
	ldr      r0, [r4, #0x14]          ; 0209CDF0 140094e5
	pop      {r4, r5, r6, pc}         ; 0209CDF4 7080bde8
	.word    0x00000207          ; 0209CDF8
	.word    0x0000021B          ; 0209CDFC
	; func pointer -> ScriptRun
	.word    0x0209CFC0          ; 0209CE00
	; func pointer -> Sub_0209D064
	.word    0x0209D064          ; 0209CE04


Sub_0209CE08::
; Leaf function (calls nothing)
; arm at 0x0209CE08, 0x68 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209CE08 70402de9
	mov      r3, #0xc8                ; 0209CE0C c830a0e3
	mov      r4, r0                   ; 0209CE10 0040a0e1
	mov      ip, #0                   ; 0209CE14 00c0a0e3
	sub      r0, r3, #0xc9            ; 0209CE18 c90043e2
	ldr      r5, [pc, #0x88]          ; 0209CE1C 88509fe5
	str      ip, [r4, #0x20]          ; 0209CE20 20c084e5
	str      r5, [r4, #0x1c]          ; 0209CE24 1c5084e5
	str      r3, [r4, #0x24]          ; 0209CE28 243084e5
	str      ip, [r4, #0x2c]          ; 0209CE2C 2cc084e5
	str      r1, [r4, #0x50]          ; 0209CE30 501084e5
	str      r2, [r4, #0x54]          ; 0209CE34 542084e5
	str      ip, [r4, #0xa0]          ; 0209CE38 a0c084e5
	str      ip, [r4, #0x28]          ; 0209CE3C 28c084e5
	str      r0, [r4, #0xa4]          ; 0209CE40 a40084e5
	str      ip, [r4, #0xa8]          ; 0209CE44 a8c084e5
	str      ip, [r4, #0xac]          ; 0209CE48 acc084e5
	str      ip, [r4, #0xb8]          ; 0209CE4C b8c084e5
	str      ip, [r4, #0xbc]          ; 0209CE50 bcc084e5
	str      ip, [r4, #0xc8]          ; 0209CE54 c8c084e5
	str      r0, [r4, #0xc0]          ; 0209CE58 c00084e5
	strh     r0, [r4, #0xc4]          ; 0209CE5C b40cc4e1
	strh     r0, [r4, #0xb4]          ; 0209CE60 b40bc4e1
	strh     r0, [r4, #0xb2]          ; 0209CE64 b20bc4e1
	strh     r0, [r4, #0xb0]          ; 0209CE68 b00bc4e1
	mov      r6, ip                   ; 0209CE6C 0c60a0e1


Sub_0209CE70::
; General logic (not yet identified)
; arm at 0x0209CE70, 0x40 bytes
; calls: Sub_0209CE70, MiCpuFill8
; called from 1 known site(s)
	.arm
	add      r0, r4, ip, lsl #2       ; 0209CE70 0c0184e0
	add      ip, ip, #1               ; 0209CE74 01c08ce2
	str      r6, [r0, #0xcc]          ; 0209CE78 cc6080e5
	cmp      ip, #3                   ; 0209CE7C 03005ce3
	blt      Sub_0209CE70             ; 0209CE80 faffffba
	mov      r5, #0x20                ; 0209CE84 2050a0e3
	mov      r1, r6                   ; 0209CE88 0610a0e1
	mov      r2, r5                   ; 0209CE8C 0520a0e1
	add      r0, r4, #0x78            ; 0209CE90 780084e2
	bl       MiCpuFill8               ; 0209CE94 3bacfdeb
	mov      r1, r6                   ; 0209CE98 0610a0e1
	mov      r2, r5                   ; 0209CE9C 0520a0e1
	add      r0, r4, #0x30            ; 0209CEA0 300084e2
	bl       MiCpuFill8               ; 0209CEA4 37acfdeb
	pop      {r4, r5, r6, pc}         ; 0209CEA8 7080bde8
	.word    0x4553544B          ; 0209CEAC


Sub_0209CEB0::
; General logic (not yet identified)
; arm at 0x0209CEB0, 0xB4 bytes
; calls: ObjDestroy, AllocCountDec, HeapFree
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209CEB0 70402de9
	mov      r5, r0                   ; 0209CEB4 0050a0e1
	ldr      r0, [r5, #0xa4]          ; 0209CEB8 a40095e5
	mvn      r6, #0                   ; 0209CEBC 0060e0e3
	cmp      r0, r6                   ; 0209CEC0 060050e1
	mov      r4, #0                   ; 0209CEC4 0040a0e3
	beq      .loc_0209CEE8            ; 0209CEC8 0600000a
	ldr      r1, [r5, #0x20]          ; 0209CECC 201095e5
	tst      r1, #0x2000              ; 0209CED0 020a11e3
	bne      .loc_0209CEE8            ; 0209CED4 0300001a
	tst      r1, #2                   ; 0209CED8 020011e3
	bne      .loc_0209CEE8            ; 0209CEDC 0100001a
	bl       ObjDestroy               ; 0209CEE0 af9fffeb
	str      r6, [r5, #0xa4]          ; 0209CEE4 a46085e5
.loc_0209CEE8:
	ldr      r6, [r5, #0xb8]          ; 0209CEE8 b86095e5
	cmp      r6, #0                   ; 0209CEEC 000056e3
	beq      .loc_0209CF10            ; 0209CEF0 0600000a
	beq      .loc_0209CEFC            ; 0209CEF4 0000000a
	bl       AllocCountDec            ; 0209CEF8 8c74ffeb
.loc_0209CEFC:
	ldr      r0, [pc, #0xb4]          ; 0209CEFC b4009fe5
	mov      r1, r6                   ; 0209CF00 0610a0e1
	ldr      r0, [r0]                 ; 0209CF04 000090e5
	bl       HeapFree                 ; 0209CF08 fb2dfeeb
	str      r4, [r5, #0xb8]          ; 0209CF0C b84085e5
.loc_0209CF10:
	ldr      r6, [r5, #0xc8]          ; 0209CF10 c86095e5
	cmp      r6, #0                   ; 0209CF14 000056e3
	beq      .loc_0209CF38            ; 0209CF18 0600000a
	beq      .loc_0209CF24            ; 0209CF1C 0000000a
	bl       AllocCountDec            ; 0209CF20 8274ffeb
.loc_0209CF24:
	ldr      r0, [pc, #0x8c]          ; 0209CF24 8c009fe5
	mov      r1, r6                   ; 0209CF28 0610a0e1
	ldr      r0, [r0]                 ; 0209CF2C 000090e5
	bl       HeapFree                 ; 0209CF30 f12dfeeb
	str      r4, [r5, #0xc8]          ; 0209CF34 c84085e5
.loc_0209CF38:
	ldr      r6, [r5, #0xbc]          ; 0209CF38 bc6095e5
	cmp      r6, #0                   ; 0209CF3C 000056e3
	beq      .loc_0209CF60            ; 0209CF40 0600000a
	beq      .loc_0209CF4C            ; 0209CF44 0000000a
	bl       AllocCountDec            ; 0209CF48 7874ffeb
.loc_0209CF4C:
	ldr      r0, [pc, #0x64]          ; 0209CF4C 64009fe5
	mov      r1, r6                   ; 0209CF50 0610a0e1
	ldr      r0, [r0]                 ; 0209CF54 000090e5
	bl       HeapFree                 ; 0209CF58 e72dfeeb
	str      r4, [r5, #0xbc]          ; 0209CF5C bc4085e5
.loc_0209CF60:
	mov      r6, #0                   ; 0209CF60 0060a0e3


Sub_0209CF64::
; General logic (not yet identified)
; arm at 0x0209CF64, 0x5C bytes
; calls: Sub_0208AFC0, Sub_0209CF64, Sub_02112578, Sub_02113FC4
; called from 1 known site(s)
	.arm
	add      r0, r5, r6, lsl #2       ; 0209CF64 060185e0
	ldr      r0, [r0, #0xcc]          ; 0209CF68 cc0090e5
	cmp      r0, #0                   ; 0209CF6C 000050e3
	beq      .loc_0209CF80            ; 0209CF70 0200000a
	bl       Sub_0208AFC0             ; 0209CF74 11b8ffeb
	add      r0, r5, r6, lsl #2       ; 0209CF78 060185e0
	str      r4, [r0, #0xcc]          ; 0209CF7C cc4080e5
.loc_0209CF80:
	add      r6, r6, #1               ; 0209CF80 016086e2
	cmp      r6, #3                   ; 0209CF84 030056e3
	blt      Sub_0209CF64             ; 0209CF88 f5ffffba
	ldr      r0, [r5, #0x20]          ; 0209CF8C 200095e5
	tst      r0, #0x8000000           ; 0209CF90 020310e3
	beq      .loc_0209CFA4            ; 0209CF94 0200000a
	bl       Sub_02112578             ; 0209CF98 76d501eb
	ldr      r0, [pc, #0x18]          ; 0209CF9C 18009fe5
	str      r4, [r0]                 ; 0209CFA0 004080e5
.loc_0209CFA4:
	ldr      r0, [r5, #0x20]          ; 0209CFA4 200095e5
	tst      r0, #0x10000000          ; 0209CFA8 010210e3
	popeq    {r4, r5, r6, pc}         ; 0209CFAC 7080bd08
	bl       Sub_02113FC4             ; 0209CFB0 03dc01eb
	pop      {r4, r5, r6, pc}         ; 0209CFB4 7080bde8
	.word    0x02173614          ; 0209CFB8
	.word    0x022328F0          ; 0209CFBC


ScriptRun::
; Contains a loop
; arm at 0x0209CFC0, 0xA4 bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209CFC0 38402de9
	bl       TaskGetCurrent           ; 0209CFC4 5d70ffeb
	ldr      r5, [pc, #0x8c]          ; 0209CFC8 8c509fe5
	mov      r4, r0                   ; 0209CFCC 0040a0e1
	str      r4, [r5, #0x14]          ; 0209CFD0 144085e5
	ldr      r0, [r4, #0x24]          ; 0209CFD4 240094e5
	cmp      r0, #0xc8                ; 0209CFD8 c80050e3
	beq      .loc_0209CFEC            ; 0209CFDC 0200000a
	cmp      r0, #0x190               ; 0209CFE0 190e50e3
	beq      .loc_0209D040            ; 0209CFE4 1500000a
	pop      {r3, r4, r5, pc}         ; 0209CFE8 3880bde8
.loc_0209CFEC:
	ldr      r0, [r4, #0x20]          ; 0209CFEC 200094e5
	orr      r0, r0, #0x10            ; 0209CFF0 100080e3
	str      r0, [r4, #0x20]          ; 0209CFF4 200084e5
	ldr      r0, [r5, #0x14]          ; 0209CFF8 140095e5
	ldr      r0, [r0, #0x20]          ; 0209CFFC 200090e5
	tst      r0, #0x10                ; 0209D000 100010e3
	popeq    {r3, r4, r5, pc}         ; 0209D004 3880bd08
	; ptr 0x02153074
	ldr      r4, [pc, #0x50]          ; 0209D008 50409fe5
.loc_0209D00C:
	ldr      r3, [r5, #0x14]          ; 0209D00C 143095e5
	ldr      r1, [r3, #0x54]          ; 0209D010 541093e5
	ldr      r2, [r3, #0x50]          ; 0209D014 502093e5
	add      r0, r1, #4               ; 0209D018 040081e2
	ldr      r1, [r2, r1]             ; 0209D01C 011092e7
	str      r0, [r3, #0x54]          ; 0209D020 540083e5
	ldr      r0, [r4, r1, lsl #2]     ; 0209D024 010194e7
	blx      r0                       ; 0209D028 30ff2fe1
	ldr      r0, [r5, #0x14]          ; 0209D02C 140095e5
	ldr      r0, [r0, #0x20]          ; 0209D030 200090e5
	tst      r0, #0x10                ; 0209D034 100010e3
	bne      .loc_0209D00C            ; 0209D038 f3ffff1a
	pop      {r3, r4, r5, pc}         ; 0209D03C 3880bde8
.loc_0209D040:
	ldr      r0, [r4, #0x98]          ; 0209D040 980094e5
	blx      r0                       ; 0209D044 30ff2fe1
	ldr      r1, [r4, #0x9c]          ; 0209D048 9c1094e5
	cmp      r1, r0                   ; 0209D04C 000051e1
	moveq    r0, #0xc8                ; 0209D050 c800a003
	streq    r0, [r4, #0x24]          ; 0209D054 24008405
	pop      {r3, r4, r5, pc}         ; 0209D058 3880bde8
	.word    0x022328F0          ; 0209D05C
	.word    0x02153074          ; 0209D060


Sub_0209D064::
; General logic (not yet identified)
; arm at 0x0209D064, 0x44 bytes
; calls: TaskGetCurrent, Sub_0209CEB0, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209D064 10402de9
	bl       TaskGetCurrent           ; 0209D068 3470ffeb
	mov      r4, r0                   ; 0209D06C 0040a0e1
	bl       Sub_0209CEB0             ; 0209D070 8effffeb
	ldr      r0, [r4, #0x20]          ; 0209D074 200094e5
	tst      r0, #0x40                ; 0209D078 400010e3
	popeq    {r4, pc}                 ; 0209D07C 1080bd08
	ldr      r4, [r4, #0x50]          ; 0209D080 504094e5
	cmp      r4, #0                   ; 0209D084 000054e3
	beq      .loc_0209D090            ; 0209D088 0000000a
	bl       AllocCountDec            ; 0209D08C 2774ffeb
.loc_0209D090:
	ldr      r0, [pc, #0xc]           ; 0209D090 0c009fe5
	mov      r1, r4                   ; 0209D094 0410a0e1
	ldr      r0, [r0]                 ; 0209D098 000090e5
	bl       HeapFree                 ; 0209D09C 962dfeeb
	pop      {r4, pc}                 ; 0209D0A0 1080bde8
	.word    0x02173614          ; 0209D0A4


Sub_0209D0A8::
; General logic (not yet identified)
; arm at 0x0209D0A8, 0x4 bytes
; called from 1 known site(s)
	.arm
	mov      r2, #0                   ; 0209D0A8 0020a0e3


Sub_0209D0AC::
; General logic (not yet identified)
; arm at 0x0209D0AC, 0x28 bytes
; calls: Sub_0209D0AC
; called from 1 known site(s)
	.arm
	add      r1, r0, r2, lsl #2       ; 0209D0AC 021180e0
	ldr      r1, [r1, #0x30]          ; 0209D0B0 301091e5
	cmp      r1, #0                   ; 0209D0B4 000051e3
	moveq    r0, r2                   ; 0209D0B8 0200a001
	bxeq     lr                       ; 0209D0BC 1eff2f01
	add      r2, r2, #1               ; 0209D0C0 012082e2
	cmp      r2, #8                   ; 0209D0C4 080052e3
	blt      Sub_0209D0AC             ; 0209D0C8 f7ffffba
	mvn      r0, #0                   ; 0209D0CC 0000e0e3
	bx       lr                       ; 0209D0D0 1eff2fe1


Sub_0209D0D4::
; General logic (not yet identified)
; arm at 0x0209D0D4, 0x3C bytes
; calls: TaskFindById
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209D0D4 70402de9
	mov      r5, r0                   ; 0209D0D8 0050a0e1
	bl       TaskFindById             ; 0209D0DC 1e70ffeb
	movs     r4, r0                   ; 0209D0E0 0040b0e1
	popeq    {r4, r5, r6, pc}         ; 0209D0E4 7080bd08
	ldr      r1, [r4, #0x1c]          ; 0209D0E8 1c1094e5
	ldr      r0, [pc, #0x6c]          ; 0209D0EC 6c009fe5
	cmp      r1, r0                   ; 0209D0F0 000051e1
	popne    {r4, r5, r6, pc}         ; 0209D0F4 7080bd18
	ldr      r0, [r4, #0x2c]          ; 0209D0F8 2c0094e5
	cmp      r0, #0                   ; 0209D0FC 000050e3
	beq      .loc_0209D130            ; 0209D100 0a00000a
	bl       TaskFindById             ; 0209D104 1470ffeb
	mov      lr, #0                   ; 0209D108 00e0a0e3
	mov      r1, lr                   ; 0209D10C 0e10a0e1


Sub_0209D110::
; General logic (not yet identified)
; arm at 0x0209D110, 0x24 bytes
; calls: Sub_0209D110
; called from 1 known site(s)
	.arm
	add      r3, r0, lr, lsl #2       ; 0209D110 0e3180e0
	ldr      ip, [r4, #0x14]          ; 0209D114 14c094e5
	ldr      r2, [r3, #0x30]          ; 0209D118 302093e5
	add      lr, lr, #1               ; 0209D11C 01e08ee2
	cmp      ip, r2                   ; 0209D120 02005ce1
	streq    r1, [r3, #0x30]          ; 0209D124 30108305
	cmp      lr, #8                   ; 0209D128 08005ee3
	blt      Sub_0209D110             ; 0209D12C f7ffffba
.loc_0209D130:
	mov      r6, #0                   ; 0209D130 0060a0e3


Sub_0209D134::
; General logic (not yet identified)
; arm at 0x0209D134, 0x30 bytes
; calls: Sub_0209D0D4, Sub_0209D134, Sub_02079128
; called from 1 known site(s)
	.arm
	add      r0, r4, r6, lsl #2       ; 0209D134 060184e0
	ldr      r0, [r0, #0x30]          ; 0209D138 300090e5
	cmp      r0, #0                   ; 0209D13C 000050e3
	beq      .loc_0209D148            ; 0209D140 0000000a
	bl       Sub_0209D0D4             ; 0209D144 e2ffffeb
.loc_0209D148:
	add      r6, r6, #1               ; 0209D148 016086e2
	cmp      r6, #8                   ; 0209D14C 080056e3
	blt      Sub_0209D134             ; 0209D150 f7ffffba
	mov      r0, r5                   ; 0209D154 0500a0e1
	bl       Sub_02079128             ; 0209D158 f26fffeb
	pop      {r4, r5, r6, pc}         ; 0209D15C 7080bde8
	.word    0x4553544B          ; 0209D160


Sub_0209D164::
; General logic (not yet identified)
; arm at 0x0209D164, 0x34 bytes
; calls: TaskFindById
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0209D164 08402de9
	bl       TaskFindById             ; 0209D168 fb6fffeb
	cmp      r0, #0                   ; 0209D16C 000050e3
	beq      .loc_0209D184            ; 0209D170 0300000a
	ldr      r1, [r0, #0x1c]          ; 0209D174 1c1090e5
	ldr      r0, [pc, #0x14]          ; 0209D178 14009fe5
	cmp      r1, r0                   ; 0209D17C 000051e1
	beq      .loc_0209D18C            ; 0209D180 0100000a
.loc_0209D184:
	mov      r0, #0                   ; 0209D184 0000a0e3
	pop      {r3, pc}                 ; 0209D188 0880bde8
.loc_0209D18C:
	mov      r0, #1                   ; 0209D18C 0100a0e3
	pop      {r3, pc}                 ; 0209D190 0880bde8
	.word    0x4553544B          ; 0209D194


Sub_0209D198::
; General logic (not yet identified)
; arm at 0x0209D198, 0x2C bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209D198 38402de9
	bl       TaskFindById             ; 0209D19C ee6fffeb
	movs     r4, r0                   ; 0209D1A0 0040b0e1
	popeq    {r3, r4, r5, pc}         ; 0209D1A4 3880bd08
	ldr      r1, [r4, #0x1c]          ; 0209D1A8 1c1094e5
	ldr      r0, [pc, #0x34]          ; 0209D1AC 34009fe5
	cmp      r1, r0                   ; 0209D1B0 000051e1
	popne    {r3, r4, r5, pc}         ; 0209D1B4 3880bd18
	mov      r0, #0x190               ; 0209D1B8 190ea0e3
	str      r0, [r4, #0x24]          ; 0209D1BC 240084e5
	mov      r5, #0                   ; 0209D1C0 0050a0e3


Sub_0209D1C4::
; General logic (not yet identified)
; arm at 0x0209D1C4, 0x28 bytes
; calls: Sub_0209D198, Sub_0209D1C4
; called from 1 known site(s)
	.arm
	add      r0, r4, r5, lsl #2       ; 0209D1C4 050184e0
	ldr      r0, [r0, #0x30]          ; 0209D1C8 300090e5
	cmp      r0, #0                   ; 0209D1CC 000050e3
	beq      .loc_0209D1D8            ; 0209D1D0 0000000a
	bl       Sub_0209D198             ; 0209D1D4 efffffeb
.loc_0209D1D8:
	add      r5, r5, #1               ; 0209D1D8 015085e2
	cmp      r5, #8                   ; 0209D1DC 080055e3
	blt      Sub_0209D1C4             ; 0209D1E0 f7ffffba
	pop      {r3, r4, r5, pc}         ; 0209D1E4 3880bde8
	.word    0x4553544B          ; 0209D1E8


Sub_0209D1EC::
; General logic (not yet identified)
; arm at 0x0209D1EC, 0x2C bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209D1EC 38402de9
	bl       TaskFindById             ; 0209D1F0 d96fffeb
	movs     r4, r0                   ; 0209D1F4 0040b0e1
	popeq    {r3, r4, r5, pc}         ; 0209D1F8 3880bd08
	ldr      r1, [r4, #0x1c]          ; 0209D1FC 1c1094e5
	ldr      r0, [pc, #0x34]          ; 0209D200 34009fe5
	cmp      r1, r0                   ; 0209D204 000051e1
	popne    {r3, r4, r5, pc}         ; 0209D208 3880bd18
	mov      r0, #0xc8                ; 0209D20C c800a0e3
	str      r0, [r4, #0x24]          ; 0209D210 240084e5
	mov      r5, #0                   ; 0209D214 0050a0e3


Sub_0209D218::
; General logic (not yet identified)
; arm at 0x0209D218, 0x28 bytes
; calls: Sub_0209D1EC, Sub_0209D218
; called from 1 known site(s)
	.arm
	add      r0, r4, r5, lsl #2       ; 0209D218 050184e0
	ldr      r0, [r0, #0x30]          ; 0209D21C 300090e5
	cmp      r0, #0                   ; 0209D220 000050e3
	beq      .loc_0209D22C            ; 0209D224 0000000a
	bl       Sub_0209D1EC             ; 0209D228 efffffeb
.loc_0209D22C:
	add      r5, r5, #1               ; 0209D22C 015085e2
	cmp      r5, #8                   ; 0209D230 080055e3
	blt      Sub_0209D218             ; 0209D234 f7ffffba
	pop      {r3, r4, r5, pc}         ; 0209D238 3880bde8
	.word    0x4553544B          ; 0209D23C


Sub_0209D240::
; Contains a loop
; arm at 0x0209D240, 0xF8 bytes
; calls: HeapAlloc, AllocCountInc, MiCpuFill8, Sub_0209CE08, Sub_0209CEB0, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209D240 70402de9
	ldr      r2, [pc, #0xe0]          ; 0209D244 e0209fe5
	mov      r5, r0                   ; 0209D248 0050a0e1
	ldr      r0, [r2]                 ; 0209D24C 000092e5
	mov      r4, r1                   ; 0209D250 0140a0e1
	mov      r1, #0xd8                ; 0209D254 d810a0e3
	mov      r2, #4                   ; 0209D258 0420a0e3
	bl       HeapAlloc                ; 0209D25C 1a2dfeeb
	movs     r6, r0                   ; 0209D260 0060b0e1
	beq      .loc_0209D26C            ; 0209D264 0000000a
	bl       AllocCountInc            ; 0209D268 aa73ffeb
.loc_0209D26C:
	mov      r0, r6                   ; 0209D26C 0600a0e1
	mov      r1, #0                   ; 0209D270 0010a0e3
	mov      r2, #0xd8                ; 0209D274 d820a0e3
	bl       MiCpuFill8               ; 0209D278 42abfdeb
	mov      r0, r6                   ; 0209D27C 0600a0e1
	mov      r1, r5                   ; 0209D280 0510a0e1
	mov      r2, r4                   ; 0209D284 0420a0e1
	bl       Sub_0209CE08             ; 0209D288 defeffeb
	ldr      r5, [pc, #0x9c]          ; 0209D28C 9c509fe5
	ldr      r4, [r5, #0x14]          ; 0209D290 144095e5
	str      r6, [r5, #0x14]          ; 0209D294 146085e5
	ldr      r0, [r6, #0x20]          ; 0209D298 200096e5
	orr      r0, r0, #0x10            ; 0209D29C 100080e3
	orr      r0, r0, #0x1000          ; 0209D2A0 010a80e3
	str      r0, [r6, #0x20]          ; 0209D2A4 200086e5
	ldr      r0, [r5, #0x14]          ; 0209D2A8 140095e5
	ldr      r0, [r0, #0x20]          ; 0209D2AC 200090e5
	tst      r0, #0x10                ; 0209D2B0 100010e3
	beq      .loc_0209D2EC            ; 0209D2B4 0c00000a
	; ptr 0x02153074
	ldr      r6, [pc, #0x74]          ; 0209D2B8 74609fe5
.loc_0209D2BC:
	ldr      r3, [r5, #0x14]          ; 0209D2BC 143095e5
	ldr      r1, [r3, #0x54]          ; 0209D2C0 541093e5
	ldr      r2, [r3, #0x50]          ; 0209D2C4 502093e5
	add      r0, r1, #4               ; 0209D2C8 040081e2
	ldr      r1, [r2, r1]             ; 0209D2CC 011092e7
	str      r0, [r3, #0x54]          ; 0209D2D0 540083e5
	ldr      r0, [r6, r1, lsl #2]     ; 0209D2D4 010196e7
	blx      r0                       ; 0209D2D8 30ff2fe1
	ldr      r0, [r5, #0x14]          ; 0209D2DC 140095e5
	ldr      r0, [r0, #0x20]          ; 0209D2E0 200090e5
	tst      r0, #0x10                ; 0209D2E4 100010e3
	bne      .loc_0209D2BC            ; 0209D2E8 f3ffff1a
.loc_0209D2EC:
	ldr      r5, [pc, #0x3c]          ; 0209D2EC 3c509fe5
	ldr      r0, [r5, #0x14]          ; 0209D2F0 140095e5
	ldr      r6, [r0, #0xa8]          ; 0209D2F4 a86090e5
	bl       Sub_0209CEB0             ; 0209D2F8 ecfeffeb
	ldr      r5, [r5, #0x14]          ; 0209D2FC 145095e5
	cmp      r5, #0                   ; 0209D300 000055e3
	beq      .loc_0209D30C            ; 0209D304 0000000a
	bl       AllocCountDec            ; 0209D308 8873ffeb
.loc_0209D30C:
	ldr      r0, [pc, #0x18]          ; 0209D30C 18009fe5
	mov      r1, r5                   ; 0209D310 0510a0e1
	ldr      r0, [r0]                 ; 0209D314 000090e5
	bl       HeapFree                 ; 0209D318 f72cfeeb
	ldr      r1, [pc, #0xc]           ; 0209D31C 0c109fe5
	mov      r0, r6                   ; 0209D320 0600a0e1
	str      r4, [r1, #0x14]          ; 0209D324 144081e5
	pop      {r4, r5, r6, pc}         ; 0209D328 7080bde8
	.word    0x02173614          ; 0209D32C
	.word    0x022328F0          ; 0209D330
	.word    0x02153074          ; 0209D334


Sub_0209D338::
; Leaf function (calls nothing)
; arm at 0x0209D338, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x10]          ; 0209D338 10209fe5
	mov      r1, r0                   ; 0209D33C 0010a0e1
	ldr      r0, [r2]                 ; 0209D340 000092e5
	; func pointer
	ldr      ip, [pc, #8]             ; 0209D344 08c09fe5
	ldr      r0, [r0, #0x50]          ; 0209D348 500090e5
	bx       ip                       ; 0209D34C 1cff2fe1
	.word    0x022328F0          ; 0209D350
	; func pointer -> Sub_0209D240
	.word    0x0209D240          ; 0209D354


Sub_0209D358::
; Leaf function (calls nothing)
; arm at 0x0209D358, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 0209D358 08109fe5
	ldr      r1, [r1]                 ; 0209D35C 001091e5
	str      r0, [r1, #0xac]          ; 0209D360 ac0081e5
	bx       lr                       ; 0209D364 1eff2fe1
	.word    0x022328F0          ; 0209D368


Sub_0209D36C::
; Leaf function (calls nothing)
; arm at 0x0209D36C, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0209D36C 10009fe5
	ldr      r0, [r0]                 ; 0209D370 000090e5
	cmp      r0, #0                   ; 0209D374 000050e3
	movne    r0, #1                   ; 0209D378 0100a013
	moveq    r0, #0                   ; 0209D37C 0000a003
	bx       lr                       ; 0209D380 1eff2fe1
	.word    0x022328F0          ; 0209D384


Sub_0209D388::
; General logic (not yet identified)
; arm at 0x0209D388, 0x1C bytes
; calls: TaskFindById
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209D388 38402de9
	mov      r5, r1                   ; 0209D38C 0150a0e1
	mov      r4, r2                   ; 0209D390 0240a0e1
	bl       TaskFindById             ; 0209D394 706fffeb
	add      r0, r0, r5, lsl #2       ; 0209D398 050180e0
	str      r4, [r0, #0x78]          ; 0209D39C 784080e5
	pop      {r3, r4, r5, pc}         ; 0209D3A0 3880bde8


Sub_0209D3A4::
; General logic (not yet identified)
; arm at 0x0209D3A4, 0x20 bytes
; calls: TaskFindById
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209D3A4 10402de9
	mov      r4, r1                   ; 0209D3A8 0140a0e1
	bl       TaskFindById             ; 0209D3AC 6a6fffeb
	str      r4, [r0, #0xa4]          ; 0209D3B0 a44080e5
	ldr      r1, [r0, #0x20]          ; 0209D3B4 201090e5
	orr      r1, r1, #0x2000          ; 0209D3B8 021a81e3
	str      r1, [r0, #0x20]          ; 0209D3BC 201080e5
	pop      {r4, pc}                 ; 0209D3C0 1080bde8


ScriptOp000Exit::
; General logic (not yet identified)
; arm at 0x0209D3C4, 0x28 bytes
; calls: ScriptGetContext, ScriptClearRunFlag, Sub_0209D0D4
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209D3C4 10402de9
	bl       ScriptGetContext         ; 0209D3C8 ccfdffeb
	mov      r4, r0                   ; 0209D3CC 0040a0e1
	bl       ScriptClearRunFlag       ; 0209D3D0 cefdffeb
	ldr      r0, [r4, #0x20]          ; 0209D3D4 200094e5
	tst      r0, #0x1000              ; 0209D3D8 010a10e3
	popne    {r4, pc}                 ; 0209D3DC 1080bd18
	ldr      r0, [r4, #0x14]          ; 0209D3E0 140094e5
	bl       Sub_0209D0D4             ; 0209D3E4 3affffeb
	pop      {r4, pc}                 ; 0209D3E8 1080bde8


ScriptOp011WaitFrames::
; General logic (not yet identified)
; arm at 0x0209D3EC, 0x54 bytes
; calls: ScriptGetContext, ScriptReadArg, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209D3EC 10402de9
	bl       ScriptGetContext         ; 0209D3F0 c2fdffeb
	mov      r4, r0                   ; 0209D3F4 0040a0e1
	bl       ScriptReadArg            ; 0209D3F8 b1fdffeb
	cmp      r0, #0                   ; 0209D3FC 000050e3
	ldr      r1, [r4, #0x28]          ; 0209D400 281094e5
	mvnlt    r0, #0                   ; 0209D404 0000e0b3
	cmp      r1, #1                   ; 0209D408 010051e3
	bge      .loc_0209D41C            ; 0209D40C 020000aa
	cmp      r0, #0                   ; 0209D410 000050e3
	strne    r0, [r4, #0x28]          ; 0209D414 28008415
	b        .loc_0209D424            ; 0209D418 010000ea
.loc_0209D41C:
	sub      r0, r1, #1               ; 0209D41C 010041e2
	str      r0, [r4, #0x28]          ; 0209D420 280084e5
.loc_0209D424:
	ldr      r0, [r4, #0x28]          ; 0209D424 280094e5
	cmp      r0, #0                   ; 0209D428 000050e3
	ldrne    r0, [r4, #0x54]          ; 0209D42C 54009415
	subne    r0, r0, #8               ; 0209D430 08004012
	strne    r0, [r4, #0x54]          ; 0209D434 54008415
	bl       ScriptClearRunFlag       ; 0209D438 b4fdffeb
	pop      {r4, pc}                 ; 0209D43C 1080bde8


ScriptOp001Jump::
; General logic (not yet identified)
; arm at 0x0209D440, 0x18 bytes
; calls: ScriptGetContext, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209D440 10402de9
	bl       ScriptGetContext         ; 0209D444 adfdffeb
	mov      r4, r0                   ; 0209D448 0040a0e1
	bl       ScriptReadArg            ; 0209D44C 9cfdffeb
	str      r0, [r4, #0x54]          ; 0209D450 540084e5
	pop      {r4, pc}                 ; 0209D454 1080bde8


ScriptOp002Branch2::
; General logic (not yet identified)
; arm at 0x0209D458, 0x18 bytes
; calls: ScriptGetContext, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209D458 10402de9
	bl       ScriptGetContext         ; 0209D45C a7fdffeb
	mov      r4, r0                   ; 0209D460 0040a0e1
	bl       ScriptReadArg            ; 0209D464 96fdffeb
	str      r0, [r4, #0x54]          ; 0209D468 540084e5
	pop      {r4, pc}                 ; 0209D46C 1080bde8


ScriptOp003Branch3::
; General logic (not yet identified)
; arm at 0x0209D470, 0x18 bytes
; calls: ScriptGetContext, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209D470 10402de9
	bl       ScriptGetContext         ; 0209D474 a1fdffeb
	mov      r4, r0                   ; 0209D478 0040a0e1
	bl       ScriptReadArg            ; 0209D47C 90fdffeb
	str      r0, [r4, #0x54]          ; 0209D480 540084e5
	pop      {r4, pc}                 ; 0209D484 1080bde8


ScriptOp004Branch4::
; General logic (not yet identified)
; arm at 0x0209D488, 0x34 bytes
; calls: ScriptGetContext, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209D488 70402de9
	bl       ScriptGetContext         ; 0209D48C 9bfdffeb
	mov      r6, r0                   ; 0209D490 0060a0e1
	bl       ScriptReadArg            ; 0209D494 8afdffeb
	mov      r5, r0                   ; 0209D498 0050a0e1
	bl       ScriptReadArg            ; 0209D49C 88fdffeb
	mov      r4, r0                   ; 0209D4A0 0040a0e1
	bl       ScriptReadArg            ; 0209D4A4 86fdffeb
	add      r1, r6, r4, lsl #2       ; 0209D4A8 041186e0
	ldr      r1, [r1, #0x78]          ; 0209D4AC 781091e5
	cmp      r0, r1                   ; 0209D4B0 010050e1
	streq    r5, [r6, #0x54]          ; 0209D4B4 54508605
	pop      {r4, r5, r6, pc}         ; 0209D4B8 7080bde8


ScriptOp005Branch5::
; General logic (not yet identified)
; arm at 0x0209D4BC, 0x18 bytes
; calls: ScriptGetContext, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209D4BC 10402de9
	bl       ScriptGetContext         ; 0209D4C0 8efdffeb
	mov      r4, r0                   ; 0209D4C4 0040a0e1
	bl       ScriptReadArg            ; 0209D4C8 7dfdffeb
	str      r0, [r4, #0x54]          ; 0209D4CC 540084e5
	pop      {r4, pc}                 ; 0209D4D0 1080bde8


ScriptOp006Call::
; General logic (not yet identified)
; arm at 0x0209D4D4, 0x20 bytes
; calls: ScriptGetContext, ScriptReadArg, ScriptSub_0209CA98
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209D4D4 10402de9
	bl       ScriptGetContext         ; 0209D4D8 88fdffeb
	mov      r4, r0                   ; 0209D4DC 0040a0e1
	bl       ScriptReadArg            ; 0209D4E0 77fdffeb
	mov      r1, r0                   ; 0209D4E4 0010a0e1
	mov      r0, r4                   ; 0209D4E8 0400a0e1
	bl       ScriptSub_0209CA98       ; 0209D4EC 69fdffeb
	pop      {r4, pc}                 ; 0209D4F0 1080bde8


ScriptOp007Ret::
; General logic (not yet identified)
; arm at 0x0209D4F4, 0x14 bytes
; calls: ScriptGetContext
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0209D4F4 08402de9
	bl       ScriptGetContext         ; 0209D4F8 80fdffeb
	ldr      r1, [r0, #0x58]          ; 0209D4FC 581090e5
	mov      r3, #0                   ; 0209D500 0030a0e3
	str      r1, [r0, #0x54]          ; 0209D504 541080e5


Sub_0209D508::
; General logic (not yet identified)
; arm at 0x0209D508, 0x1C bytes
; calls: Sub_0209D508
; called from 1 known site(s)
	.arm
	add      r2, r0, r3, lsl #2       ; 0209D508 032180e0
	ldr      r1, [r2, #0x5c]          ; 0209D50C 5c1092e5
	add      r3, r3, #1               ; 0209D510 013083e2
	str      r1, [r2, #0x58]          ; 0209D514 581082e5
	cmp      r3, #7                   ; 0209D518 070053e3
	blt      Sub_0209D508             ; 0209D51C f9ffffba
	pop      {r3, pc}                 ; 0209D520 0880bde8


ScriptOp008Spawn::
; General logic (not yet identified)
; arm at 0x0209D524, 0x24 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_0209CDAC
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209D524 10402de9
	bl       ScriptGetContext         ; 0209D528 74fdffeb
	mov      r4, r0                   ; 0209D52C 0040a0e1
	bl       ScriptReadArg            ; 0209D530 63fdffeb
	mov      r1, r0                   ; 0209D534 0010a0e1
	ldr      r0, [r4, #0x50]          ; 0209D538 500094e5
	mov      r2, #0                   ; 0209D53C 0020a0e3
	bl       Sub_0209CDAC             ; 0209D540 19feffeb
	pop      {r4, pc}                 ; 0209D544 1080bde8


ScriptOp009::
; General logic (not yet identified)
; arm at 0x0209D548, 0x24 bytes, class: filesys
; calls: ScriptReadArg, Filesys_0209CBFC
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209D548 10402de9
	bl       ScriptReadArg            ; 0209D54C 5cfdffeb
	mov      r4, r0                   ; 0209D550 0040a0e1
	bl       ScriptReadArg            ; 0209D554 5afdffeb
	mov      r2, r0                   ; 0209D558 0020a0e1
	mov      r0, r4                   ; 0209D55C 0400a0e1
	mov      r1, #0                   ; 0209D560 0010a0e3
	bl       Filesys_0209CBFC         ; 0209D564 a4fdffeb
	pop      {r4, pc}                 ; 0209D568 1080bde8


ScriptOp010Goto::
; General logic (not yet identified)
; arm at 0x0209D56C, 0x18 bytes
; calls: ScriptGetContext, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209D56C 10402de9
	bl       ScriptGetContext         ; 0209D570 62fdffeb
	mov      r4, r0                   ; 0209D574 0040a0e1
	bl       ScriptReadArg            ; 0209D578 51fdffeb
	str      r0, [r4, #0x54]          ; 0209D57C 540084e5
	pop      {r4, pc}                 ; 0209D580 1080bde8


ScriptOp012::
; General logic (not yet identified)
; arm at 0x0209D584, 0x34 bytes
; calls: ScriptGetContext, ScriptReadArg, RandRange
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209D584 38402de9
	bl       ScriptGetContext         ; 0209D588 5cfdffeb
	mov      r5, r0                   ; 0209D58C 0050a0e1
	bl       ScriptReadArg            ; 0209D590 4bfdffeb
	mov      r4, r0                   ; 0209D594 0040a0e1
	bl       ScriptReadArg            ; 0209D598 49fdffeb
	lsl      r0, r0, #0x10            ; 0209D59C 0008a0e1
	lsr      r0, r0, #0x10            ; 0209D5A0 2008a0e1
	bl       RandRange                ; 0209D5A4 126fffeb
	str      r0, [r5, #0xa0]          ; 0209D5A8 a00085e5
	add      r1, r5, r4, lsl #2       ; 0209D5AC 041185e0
	str      r0, [r1, #0x78]          ; 0209D5B0 780081e5
	pop      {r3, r4, r5, pc}         ; 0209D5B4 3880bde8


ScriptOp013::
; General logic (not yet identified)
; arm at 0x0209D5B8, 0xD8 bytes
; calls: ScriptGetContext, Thunk_0207A3B0, ScriptReadArg, Thunk_0207A3C0, Thunk_0207A3E0, ScriptSub_0207A400, Thunk_0207A3D0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0209D5B8 f8402de9
	bl       ScriptGetContext         ; 0209D5BC 4ffdffeb
	mov      r4, r0                   ; 0209D5C0 0040a0e1
	mov      r5, #0                   ; 0209D5C4 0050a0e3
	bl       Thunk_0207A3B0           ; 0209D5C8 7873ffeb
	mov      r7, r0                   ; 0209D5CC 0070a0e1
	bl       ScriptReadArg            ; 0209D5D0 3bfdffeb
	mov      r6, r0                   ; 0209D5D4 0060a0e1
	bl       ScriptReadArg            ; 0209D5D8 39fdffeb
	lsl      r0, r0, #0x10            ; 0209D5DC 0008a0e1
	lsr      r2, r0, #0x10            ; 0209D5E0 2028a0e1
	tst      r2, #0x8000              ; 0209D5E4 020912e3
	ldrne    r0, [pc, #0x9c]          ; 0209D5E8 9c009f15
	andne    r0, r2, r0               ; 0209D5EC 00000210
	cmpne    r7, r0                   ; 0209D5F0 00005711
	strne    r6, [r4, #0x54]          ; 0209D5F4 54608415
	popne    {r3, r4, r5, r6, r7, pc} ; 0209D5F8 f880bd18
	ldr      r0, [pc, #0x88]          ; 0209D5FC 88009fe5
	and      r1, r2, #0x7000          ; 0209D600 071a02e2
	and      r0, r2, r0               ; 0209D604 000002e0
	cmp      r1, #0x2000              ; 0209D608 020a51e3
	lsl      r7, r0, #0x10            ; 0209D60C 0078a0e1
	bgt      .loc_0209D638            ; 0209D610 080000ca
	cmp      r1, #0x2000              ; 0209D614 020a51e3
	bge      .loc_0209D664            ; 0209D618 110000aa
	cmp      r1, #0                   ; 0209D61C 000051e3
	bgt      .loc_0209D62C            ; 0209D620 010000ca
	beq      .loc_0209D654            ; 0209D624 0a00000a
	b        .loc_0209D680            ; 0209D628 140000ea
.loc_0209D62C:
	cmp      r1, #0x1000              ; 0209D62C 010a51e3
	beq      .loc_0209D65C            ; 0209D630 0900000a
	b        .loc_0209D680            ; 0209D634 110000ea
.loc_0209D638:
	cmp      r1, #0x3000              ; 0209D638 030a51e3
	bgt      .loc_0209D648            ; 0209D63C 010000ca
	beq      .loc_0209D66C            ; 0209D640 0900000a
	b        .loc_0209D680            ; 0209D644 0d0000ea
.loc_0209D648:
	cmp      r1, #0x4000              ; 0209D648 010951e3
	beq      .loc_0209D674            ; 0209D64C 0800000a
	b        .loc_0209D680            ; 0209D650 0a0000ea
.loc_0209D654:
	bl       Thunk_0207A3B0           ; 0209D654 5573ffeb
	b        .loc_0209D678            ; 0209D658 060000ea
.loc_0209D65C:
	bl       Thunk_0207A3C0           ; 0209D65C 5773ffeb
	b        .loc_0209D678            ; 0209D660 040000ea
.loc_0209D664:
	bl       Thunk_0207A3E0           ; 0209D664 5d73ffeb
	b        .loc_0209D678            ; 0209D668 020000ea
.loc_0209D66C:
	bl       ScriptSub_0207A400       ; 0209D66C 6373ffeb
	b        .loc_0209D678            ; 0209D670 000000ea
.loc_0209D674:
	bl       Thunk_0207A3D0           ; 0209D674 5573ffeb
.loc_0209D678:
	tst      r0, r7, lsr #16          ; 0209D678 270810e1
	movne    r5, #1                   ; 0209D67C 0150a013
.loc_0209D680:
	cmp      r5, #0                   ; 0209D680 000055e3
	streq    r6, [r4, #0x54]          ; 0209D684 54608405
	pop      {r3, r4, r5, r6, r7, pc} ; 0209D688 f880bde8
	.word    0x00002FFF          ; 0209D68C


ScriptOp014::
; General logic (not yet identified)
; arm at 0x0209D690, 0x7C bytes
; calls: ScriptGetContext, ScriptReadArg, Thunk_0207A3C0, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209D690 70402de9
	bl       ScriptGetContext         ; 0209D694 19fdffeb
	mov      r4, r0                   ; 0209D698 0040a0e1
	bl       ScriptReadArg            ; 0209D69C 08fdffeb
	mov      r5, r0                   ; 0209D6A0 0050a0e1
	bl       ScriptReadArg            ; 0209D6A4 06fdffeb
	mov      r6, r0                   ; 0209D6A8 0060a0e1
	cmp      r5, #0                   ; 0209D6AC 000055e3
	ldr      r0, [r4, #0x28]          ; 0209D6B0 280094e5
	mvnlt    r5, #0                   ; 0209D6B4 0050e0b3
	cmp      r0, #0                   ; 0209D6B8 000050e3
	streq    r5, [r4, #0x28]          ; 0209D6BC 28508405
	beq      .loc_0209D6CC            ; 0209D6C0 0100000a
	subgt    r0, r0, #1               ; 0209D6C4 010040c2
	strgt    r0, [r4, #0x28]          ; 0209D6C8 280084c5
.loc_0209D6CC:
	cmp      r6, #0                   ; 0209D6CC 000056e3
	beq      .loc_0209D700            ; 0209D6D0 0a00000a
	bl       Thunk_0207A3C0           ; 0209D6D4 3973ffeb
	tst      r6, r0                   ; 0209D6D8 000016e1
	bne      .loc_0209D700            ; 0209D6DC 0700001a
	ldr      r0, [r4, #0x28]          ; 0209D6E0 280094e5
	cmp      r0, #0                   ; 0209D6E4 000050e3
	beq      .loc_0209D700            ; 0209D6E8 0400000a
	ldr      r0, [r4, #0x54]          ; 0209D6EC 540094e5
	sub      r0, r0, #0xc             ; 0209D6F0 0c0040e2
	str      r0, [r4, #0x54]          ; 0209D6F4 540084e5
	bl       ScriptClearRunFlag       ; 0209D6F8 04fdffeb
	pop      {r4, r5, r6, pc}         ; 0209D6FC 7080bde8
.loc_0209D700:
	mov      r0, #0                   ; 0209D700 0000a0e3
	str      r0, [r4, #0x28]          ; 0209D704 280084e5
	pop      {r4, r5, r6, pc}         ; 0209D708 7080bde8


ScriptOp015::
; General logic (not yet identified)
; arm at 0x0209D70C, 0x24 bytes
; calls: ScriptGetContext, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209D70C 10402de9
	bl       ScriptGetContext         ; 0209D710 fafcffeb
	mov      r4, r0                   ; 0209D714 0040a0e1
	bl       ScriptReadArg            ; 0209D718 e9fcffeb
	add      r2, r4, #0x78            ; 0209D71C 782084e2
	ldr      r1, [r2, r0, lsl #2]     ; 0209D720 001192e7
	add      r1, r1, #1               ; 0209D724 011081e2
	str      r1, [r2, r0, lsl #2]     ; 0209D728 001182e7
	pop      {r4, pc}                 ; 0209D72C 1080bde8


ScriptOp016::
; General logic (not yet identified)
; arm at 0x0209D730, 0x24 bytes
; calls: ScriptGetContext, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209D730 10402de9
	bl       ScriptGetContext         ; 0209D734 f1fcffeb
	mov      r4, r0                   ; 0209D738 0040a0e1
	bl       ScriptReadArg            ; 0209D73C e0fcffeb
	add      r2, r4, #0x78            ; 0209D740 782084e2
	ldr      r1, [r2, r0, lsl #2]     ; 0209D744 001192e7
	sub      r1, r1, #1               ; 0209D748 011041e2
	str      r1, [r2, r0, lsl #2]     ; 0209D74C 001182e7
	pop      {r4, pc}                 ; 0209D750 1080bde8


ScriptOp017::
; General logic (not yet identified)
; arm at 0x0209D754, 0x2C bytes
; calls: ScriptGetContext, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209D754 38402de9
	bl       ScriptGetContext         ; 0209D758 e8fcffeb
	mov      r5, r0                   ; 0209D75C 0050a0e1
	bl       ScriptReadArg            ; 0209D760 d7fcffeb
	mov      r4, r0                   ; 0209D764 0040a0e1
	bl       ScriptReadArg            ; 0209D768 d5fcffeb
	add      r2, r5, #0x78            ; 0209D76C 782085e2
	ldr      r1, [r2, r4, lsl #2]     ; 0209D770 041192e7
	add      r0, r1, r0               ; 0209D774 000081e0
	str      r0, [r2, r4, lsl #2]     ; 0209D778 040182e7
	pop      {r3, r4, r5, pc}         ; 0209D77C 3880bde8


ScriptOp018::
; General logic (not yet identified)
; arm at 0x0209D780, 0x2C bytes
; calls: ScriptGetContext, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209D780 38402de9
	bl       ScriptGetContext         ; 0209D784 ddfcffeb
	mov      r5, r0                   ; 0209D788 0050a0e1
	bl       ScriptReadArg            ; 0209D78C ccfcffeb
	mov      r4, r0                   ; 0209D790 0040a0e1
	bl       ScriptReadArg            ; 0209D794 cafcffeb
	add      r2, r5, #0x78            ; 0209D798 782085e2
	ldr      r1, [r2, r4, lsl #2]     ; 0209D79C 041192e7
	sub      r0, r1, r0               ; 0209D7A0 000041e0
	str      r0, [r2, r4, lsl #2]     ; 0209D7A4 040182e7
	pop      {r3, r4, r5, pc}         ; 0209D7A8 3880bde8


ScriptOp019::
; General logic (not yet identified)
; arm at 0x0209D7AC, 0x24 bytes
; calls: ScriptGetContext, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209D7AC 38402de9
	bl       ScriptGetContext         ; 0209D7B0 d2fcffeb
	mov      r5, r0                   ; 0209D7B4 0050a0e1
	bl       ScriptReadArg            ; 0209D7B8 c1fcffeb
	mov      r4, r0                   ; 0209D7BC 0040a0e1
	bl       ScriptReadArg            ; 0209D7C0 bffcffeb
	add      r1, r5, r4, lsl #2       ; 0209D7C4 041185e0
	str      r0, [r1, #0x78]          ; 0209D7C8 780081e5
	pop      {r3, r4, r5, pc}         ; 0209D7CC 3880bde8


ScriptOp020::
; General logic (not yet identified)
; arm at 0x0209D7D0, 0x3C bytes
; calls: ScriptGetContext, ScriptReadArg, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209D7D0 38402de9
	bl       ScriptGetContext         ; 0209D7D4 c9fcffeb
	mov      r5, r0                   ; 0209D7D8 0050a0e1
	bl       ScriptReadArg            ; 0209D7DC b8fcffeb
	mov      r4, r0                   ; 0209D7E0 0040a0e1
	bl       ScriptReadArg            ; 0209D7E4 b6fcffeb
	add      r1, r5, r4, lsl #2       ; 0209D7E8 041185e0
	ldr      r1, [r1, #0x78]          ; 0209D7EC 781091e5
	cmp      r0, r1                   ; 0209D7F0 010050e1
	popeq    {r3, r4, r5, pc}         ; 0209D7F4 3880bd08
	ldr      r0, [r5, #0x54]          ; 0209D7F8 540095e5
	sub      r0, r0, #0xc             ; 0209D7FC 0c0040e2
	str      r0, [r5, #0x54]          ; 0209D800 540085e5
	bl       ScriptClearRunFlag       ; 0209D804 c1fcffeb
	pop      {r3, r4, r5, pc}         ; 0209D808 3880bde8


ScriptOp021IfVarGoto::
; General logic (not yet identified)
; arm at 0x0209D80C, 0xFC bytes
; calls: ScriptGetContext, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209D80C 70402de9
	bl       ScriptGetContext         ; 0209D810 bafcffeb
	mov      r4, r0                   ; 0209D814 0040a0e1
	bl       ScriptReadArg            ; 0209D818 a9fcffeb
	mov      r5, r0                   ; 0209D81C 0050a0e1
	bl       ScriptReadArg            ; 0209D820 a7fcffeb
	mov      r6, r0                   ; 0209D824 0060a0e1
	bl       ScriptReadArg            ; 0209D828 a5fcffeb
	and      r2, r6, #0xf000          ; 0209D82C 0f2a06e2
	cmp      r2, #0x2000              ; 0209D830 020a52e3
	and      r3, r6, #0xff            ; 0209D834 ff3006e2
	mov      r1, #0                   ; 0209D838 0010a0e3
	bgt      .loc_0209D864            ; 0209D83C 080000ca
	cmp      r2, #0x2000              ; 0209D840 020a52e3
	bge      .loc_0209D8B0            ; 0209D844 190000aa
	cmp      r2, #0                   ; 0209D848 000052e3
	bgt      .loc_0209D858            ; 0209D84C 010000ca
	beq      .loc_0209D888            ; 0209D850 0c00000a
	b        .loc_0209D8FC            ; 0209D854 280000ea
.loc_0209D858:
	cmp      r2, #0x1000              ; 0209D858 010a52e3
	beq      .loc_0209D89C            ; 0209D85C 0e00000a
	b        .loc_0209D8FC            ; 0209D860 250000ea
.loc_0209D864:
	cmp      r2, #0x4000              ; 0209D864 010952e3
	bgt      .loc_0209D87C            ; 0209D868 030000ca
	bge      .loc_0209D8D8            ; 0209D86C 190000aa
	cmp      r2, #0x3000              ; 0209D870 030a52e3
	beq      .loc_0209D8C4            ; 0209D874 1200000a
	b        .loc_0209D8FC            ; 0209D878 1f0000ea
.loc_0209D87C:
	cmp      r2, #0x5000              ; 0209D87C 050a52e3
	beq      .loc_0209D8EC            ; 0209D880 1900000a
	b        .loc_0209D8FC            ; 0209D884 1c0000ea
.loc_0209D888:
	add      r2, r4, r3, lsl #2       ; 0209D888 032184e0
	ldr      r2, [r2, #0x78]          ; 0209D88C 782092e5
	cmp      r0, r2                   ; 0209D890 020050e1
	moveq    r1, #1                   ; 0209D894 0110a003
	b        .loc_0209D8FC            ; 0209D898 170000ea
.loc_0209D89C:
	add      r2, r4, r3, lsl #2       ; 0209D89C 032184e0
	ldr      r2, [r2, #0x78]          ; 0209D8A0 782092e5
	cmp      r2, r0                   ; 0209D8A4 000052e1
	movlt    r1, #1                   ; 0209D8A8 0110a0b3
	b        .loc_0209D8FC            ; 0209D8AC 120000ea
.loc_0209D8B0:
	add      r2, r4, r3, lsl #2       ; 0209D8B0 032184e0
	ldr      r2, [r2, #0x78]          ; 0209D8B4 782092e5
	cmp      r2, r0                   ; 0209D8B8 000052e1
	movgt    r1, #1                   ; 0209D8BC 0110a0c3
	b        .loc_0209D8FC            ; 0209D8C0 0d0000ea
.loc_0209D8C4:
	add      r2, r4, r3, lsl #2       ; 0209D8C4 032184e0
	ldr      r2, [r2, #0x78]          ; 0209D8C8 782092e5
	cmp      r2, r0                   ; 0209D8CC 000052e1
	movle    r1, #1                   ; 0209D8D0 0110a0d3
	b        .loc_0209D8FC            ; 0209D8D4 080000ea
.loc_0209D8D8:
	add      r2, r4, r3, lsl #2       ; 0209D8D8 032184e0
	ldr      r2, [r2, #0x78]          ; 0209D8DC 782092e5
	cmp      r2, r0                   ; 0209D8E0 000052e1
	movge    r1, #1                   ; 0209D8E4 0110a0a3
	b        .loc_0209D8FC            ; 0209D8E8 030000ea
.loc_0209D8EC:
	add      r2, r4, r3, lsl #2       ; 0209D8EC 032184e0
	ldr      r2, [r2, #0x78]          ; 0209D8F0 782092e5
	cmp      r0, r2                   ; 0209D8F4 020050e1
	movne    r1, #1                   ; 0209D8F8 0110a013
.loc_0209D8FC:
	cmp      r1, #0                   ; 0209D8FC 000051e3
	streq    r5, [r4, #0x54]          ; 0209D900 54508405
	pop      {r4, r5, r6, pc}         ; 0209D904 7080bde8


ScriptOp022SpawnSlot::
; General logic (not yet identified)
; arm at 0x0209D908, 0x6C bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_0209CDAC, TaskFindById
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209D908 38402de9
	bl       ScriptGetContext         ; 0209D90C 7bfcffeb
	mov      r4, r0                   ; 0209D910 0040a0e1
	bl       ScriptReadArg            ; 0209D914 6afcffeb
	mov      r5, r0                   ; 0209D918 0050a0e1
	bl       ScriptReadArg            ; 0209D91C 68fcffeb
	mov      r1, r0                   ; 0209D920 0010a0e1
	cmp      r5, #0                   ; 0209D924 000055e3
	poplt    {r3, r4, r5, pc}         ; 0209D928 3880bdb8
	cmp      r5, #8                   ; 0209D92C 080055e3
	popge    {r3, r4, r5, pc}         ; 0209D930 3880bda8
	add      r0, r4, r5, lsl #2       ; 0209D934 050184e0
	ldr      r0, [r0, #0x30]          ; 0209D938 300090e5
	cmp      r0, #0                   ; 0209D93C 000050e3
	popne    {r3, r4, r5, pc}         ; 0209D940 3880bd18
	ldrh     r2, [r4, #0x18]          ; 0209D944 b821d4e1
	ldr      r0, [r4, #0x50]          ; 0209D948 500094e5
	add      r2, r2, #1               ; 0209D94C 012082e2
	lsl      r2, r2, #0x10            ; 0209D950 0228a0e1
	lsr      r2, r2, #0x10            ; 0209D954 2228a0e1
	bl       Sub_0209CDAC             ; 0209D958 13fdffeb
	add      r1, r4, r5, lsl #2       ; 0209D95C 051184e0
	str      r0, [r1, #0x30]          ; 0209D960 300081e5
	bl       TaskFindById             ; 0209D964 fc6dffeb
	ldr      r1, [r4, #0x14]          ; 0209D968 141094e5
	str      r1, [r0, #0x2c]          ; 0209D96C 2c1080e5
	pop      {r3, r4, r5, pc}         ; 0209D970 3880bde8


ScriptOp023SpawnFileSlot::
; General logic (not yet identified)
; arm at 0x0209D974, 0x74 bytes, class: filesys
; calls: ScriptGetContext, ScriptReadArg, Filesys_0209CBFC, TaskFindById
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209D974 70402de9
	bl       ScriptGetContext         ; 0209D978 60fcffeb
	mov      r5, r0                   ; 0209D97C 0050a0e1
	bl       ScriptReadArg            ; 0209D980 4ffcffeb
	mov      r4, r0                   ; 0209D984 0040a0e1
	bl       ScriptReadArg            ; 0209D988 4dfcffeb
	mov      r6, r0                   ; 0209D98C 0060a0e1
	bl       ScriptReadArg            ; 0209D990 4bfcffeb
	mov      r2, r0                   ; 0209D994 0020a0e1
	cmp      r4, #0                   ; 0209D998 000054e3
	poplt    {r4, r5, r6, pc}         ; 0209D99C 7080bdb8
	cmp      r4, #8                   ; 0209D9A0 080054e3
	popge    {r4, r5, r6, pc}         ; 0209D9A4 7080bda8
	add      r0, r5, r4, lsl #2       ; 0209D9A8 040185e0
	ldr      r0, [r0, #0x30]          ; 0209D9AC 300090e5
	cmp      r0, #0                   ; 0209D9B0 000050e3
	popne    {r4, r5, r6, pc}         ; 0209D9B4 7080bd18
	ldrh     r1, [r5, #0x18]          ; 0209D9B8 b811d5e1
	mov      r0, r6                   ; 0209D9BC 0600a0e1
	add      r1, r1, #1               ; 0209D9C0 011081e2
	lsl      r1, r1, #0x10            ; 0209D9C4 0118a0e1
	lsr      r1, r1, #0x10            ; 0209D9C8 2118a0e1
	bl       Filesys_0209CBFC         ; 0209D9CC 8afcffeb
	add      r1, r5, r4, lsl #2       ; 0209D9D0 041185e0
	str      r0, [r1, #0x30]          ; 0209D9D4 300081e5
	bl       TaskFindById             ; 0209D9D8 df6dffeb
	ldr      r1, [r5, #0x14]          ; 0209D9DC 141095e5
	str      r1, [r0, #0x2c]          ; 0209D9E0 2c1080e5
	pop      {r4, r5, r6, pc}         ; 0209D9E4 7080bde8


ScriptOp024::
; General logic (not yet identified)
; arm at 0x0209D9E8, 0x20 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_0209D198
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209D9E8 10402de9
	bl       ScriptGetContext         ; 0209D9EC 43fcffeb
	mov      r4, r0                   ; 0209D9F0 0040a0e1
	bl       ScriptReadArg            ; 0209D9F4 32fcffeb
	add      r0, r4, r0, lsl #2       ; 0209D9F8 000184e0
	ldr      r0, [r0, #0x30]          ; 0209D9FC 300090e5
	bl       Sub_0209D198             ; 0209DA00 e4fdffeb
	pop      {r4, pc}                 ; 0209DA04 1080bde8


ScriptOp025::
; General logic (not yet identified)
; arm at 0x0209DA08, 0x20 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_0209D1EC
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209DA08 10402de9
	bl       ScriptGetContext         ; 0209DA0C 3bfcffeb
	mov      r4, r0                   ; 0209DA10 0040a0e1
	bl       ScriptReadArg            ; 0209DA14 2afcffeb
	add      r0, r4, r0, lsl #2       ; 0209DA18 000184e0
	ldr      r0, [r0, #0x30]          ; 0209DA1C 300090e5
	bl       Sub_0209D1EC             ; 0209DA20 f1fdffeb
	pop      {r4, pc}                 ; 0209DA24 1080bde8


ScriptOp026::
; General logic (not yet identified)
; arm at 0x0209DA28, 0x28 bytes
; calls: ScriptGetContext, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0209DA28 f8402de9
	bl       ScriptGetContext         ; 0209DA2C 33fcffeb
	mov      r6, r0                   ; 0209DA30 0060a0e1
	bl       ScriptReadArg            ; 0209DA34 22fcffeb
	mov      r4, r0                   ; 0209DA38 0040a0e1
	cmn      r4, #1                   ; 0209DA3C 010074e3
	bne      .loc_0209DA78            ; 0209DA40 0c00001a
	mov      r7, #0                   ; 0209DA44 0070a0e3
	add      r4, r6, r4, lsl #2       ; 0209DA48 044186e0
	mov      r5, r7                   ; 0209DA4C 0750a0e1


Sub_0209DA50::
; General logic (not yet identified)
; arm at 0x0209DA50, 0x44 bytes
; calls: Sub_0209D0D4, Sub_0209DA50
; called from 1 known site(s)
	.arm
	add      r0, r6, r7, lsl #2       ; 0209DA50 070186e0
	ldr      r0, [r0, #0x30]          ; 0209DA54 300090e5
	cmp      r0, #0                   ; 0209DA58 000050e3
	beq      .loc_0209DA68            ; 0209DA5C 0100000a
	bl       Sub_0209D0D4             ; 0209DA60 9bfdffeb
	str      r5, [r4, #0x30]          ; 0209DA64 305084e5
.loc_0209DA68:
	add      r7, r7, #1               ; 0209DA68 017087e2
	cmp      r7, #8                   ; 0209DA6C 080057e3
	blt      Sub_0209DA50             ; 0209DA70 f6ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 0209DA74 f880bde8
.loc_0209DA78:
	add      r0, r6, r4, lsl #2       ; 0209DA78 040186e0
	ldr      r0, [r0, #0x30]          ; 0209DA7C 300090e5
	bl       Sub_0209D0D4             ; 0209DA80 93fdffeb
	add      r0, r6, r4, lsl #2       ; 0209DA84 040186e0
	mov      r1, #0                   ; 0209DA88 0010a0e3
	str      r1, [r0, #0x30]          ; 0209DA8C 301080e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0209DA90 f880bde8


ScriptOp027::
; General logic (not yet identified)
; arm at 0x0209DA94, 0x1C bytes
; calls: ScriptGetContext, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209DA94 10402de9
	bl       ScriptGetContext         ; 0209DA98 18fcffeb
	mov      r4, r0                   ; 0209DA9C 0040a0e1
	bl       ScriptReadArg            ; 0209DAA0 07fcffeb
	cmn      r0, #1                   ; 0209DAA4 010070e3
	bne      .loc_0209DAE4            ; 0209DAA8 0d00001a
	mov      r1, #0                   ; 0209DAAC 0010a0e3


Sub_0209DAB0::
; General logic (not yet identified)
; arm at 0x0209DAB0, 0x58 bytes
; calls: ScriptClearRunFlag, Sub_0209DAB0
; called from 1 known site(s)
	.arm
	add      r0, r4, r1, lsl #2       ; 0209DAB0 010184e0
	ldr      r0, [r0, #0x30]          ; 0209DAB4 300090e5
	cmp      r0, #0                   ; 0209DAB8 000050e3
	beq      .loc_0209DAD4            ; 0209DABC 0400000a
	ldr      r0, [r4, #0x54]          ; 0209DAC0 540094e5
	sub      r0, r0, #8               ; 0209DAC4 080040e2
	str      r0, [r4, #0x54]          ; 0209DAC8 540084e5
	bl       ScriptClearRunFlag       ; 0209DACC 0ffcffeb
	pop      {r4, pc}                 ; 0209DAD0 1080bde8
.loc_0209DAD4:
	add      r1, r1, #1               ; 0209DAD4 011081e2
	cmp      r1, #8                   ; 0209DAD8 080051e3
	blt      Sub_0209DAB0             ; 0209DADC f3ffffba
	pop      {r4, pc}                 ; 0209DAE0 1080bde8
.loc_0209DAE4:
	add      r0, r4, r0, lsl #2       ; 0209DAE4 000184e0
	ldr      r0, [r0, #0x30]          ; 0209DAE8 300090e5
	cmp      r0, #0                   ; 0209DAEC 000050e3
	popeq    {r4, pc}                 ; 0209DAF0 1080bd08
	ldr      r0, [r4, #0x54]          ; 0209DAF4 540094e5
	sub      r0, r0, #8               ; 0209DAF8 080040e2
	str      r0, [r4, #0x54]          ; 0209DAFC 540084e5
	bl       ScriptClearRunFlag       ; 0209DB00 02fcffeb
	pop      {r4, pc}                 ; 0209DB04 1080bde8


ScriptOp028::
; General logic (not yet identified)
; arm at 0x0209DB08, 0x2C bytes
; calls: ScriptGetContext, TaskFindById, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209DB08 38402de9
	bl       ScriptGetContext         ; 0209DB0C fbfbffeb
	ldr      r0, [r0, #0x2c]          ; 0209DB10 2c0090e5
	bl       TaskFindById             ; 0209DB14 906dffeb
	mov      r5, r0                   ; 0209DB18 0050a0e1
	bl       ScriptReadArg            ; 0209DB1C e8fbffeb
	mov      r4, r0                   ; 0209DB20 0040a0e1
	bl       ScriptReadArg            ; 0209DB24 e6fbffeb
	add      r1, r5, r4, lsl #2       ; 0209DB28 041185e0
	str      r0, [r1, #0x78]          ; 0209DB2C 780081e5
	pop      {r3, r4, r5, pc}         ; 0209DB30 3880bde8


ScriptOp029::
; General logic (not yet identified)
; arm at 0x0209DB34, 0x40 bytes
; calls: ScriptGetContext, TaskFindById, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209DB34 70402de9
	bl       ScriptGetContext         ; 0209DB38 f0fbffeb
	mov      r6, r0                   ; 0209DB3C 0060a0e1
	ldr      r0, [r6, #0x2c]          ; 0209DB40 2c0096e5
	bl       TaskFindById             ; 0209DB44 846dffeb
	mov      r5, r0                   ; 0209DB48 0050a0e1
	bl       ScriptReadArg            ; 0209DB4C dcfbffeb
	mov      r4, r0                   ; 0209DB50 0040a0e1
	bl       ScriptReadArg            ; 0209DB54 dafbffeb
	add      r1, r5, r4, lsl #2       ; 0209DB58 041185e0
	ldr      r1, [r1, #0x78]          ; 0209DB5C 781091e5
	add      r0, r6, r0, lsl #2       ; 0209DB60 000186e0
	str      r1, [r0, #0x78]          ; 0209DB64 781080e5
	pop      {r4, r5, r6, pc}         ; 0209DB68 7080bde8
	.word    0xE12FFF1E          ; 0209DB6C
	.word    0xE12FFF1E          ; 0209DB70


ScriptOp032ModeChange::
; General logic (not yet identified)
; arm at 0x0209DB74, 0x1C bytes, class: display
; calls: ScriptReadArg, Display_02083B54, ModeChange
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209DB74 10402de9
	bl       ScriptReadArg            ; 0209DB78 d1fbffeb
	mov      r4, r0                   ; 0209DB7C 0040a0e1
	bl       Display_02083B54         ; 0209DB80 f397ffeb
	mov      r0, r4                   ; 0209DB84 0400a0e1
	bl       ModeChange               ; 0209DB88 df97ffeb
	pop      {r4, pc}                 ; 0209DB8C 1080bde8


ScriptOp033::
; General logic (not yet identified)
; arm at 0x0209DB90, 0x24 bytes
; calls: ScriptGetContext, ScriptReadArg, ScriptSub_0208C638
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209DB90 38402de9
	bl       ScriptGetContext         ; 0209DB94 d9fbffeb
	mov      r5, r0                   ; 0209DB98 0050a0e1
	bl       ScriptReadArg            ; 0209DB9C c8fbffeb
	mov      r4, r0                   ; 0209DBA0 0040a0e1
	bl       ScriptSub_0208C638       ; 0209DBA4 a3baffeb
	cmp      r0, #0                   ; 0209DBA8 000050e3
	strne    r4, [r5, #0x54]          ; 0209DBAC 54408515
	pop      {r3, r4, r5, pc}         ; 0209DBB0 3880bde8


ScriptOp034::
; General logic (not yet identified)
; arm at 0x0209DBB4, 0x44 bytes
; calls: ScriptReadArg, Sub_0207FEC4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0209DBB4 f8402de9
	bl       ScriptReadArg            ; 0209DBB8 c1fbffeb
	mov      r7, r0                   ; 0209DBBC 0070a0e1
	bl       ScriptReadArg            ; 0209DBC0 bffbffeb
	mov      r6, r0                   ; 0209DBC4 0060a0e1
	bl       ScriptReadArg            ; 0209DBC8 bdfbffeb
	mov      r5, r0                   ; 0209DBCC 0050a0e1
	bl       ScriptReadArg            ; 0209DBD0 bbfbffeb
	mov      r4, r0                   ; 0209DBD4 0040a0e1
	bl       ScriptReadArg            ; 0209DBD8 b9fbffeb
	mov      r1, r6                   ; 0209DBDC 0610a0e1
	mov      r2, r5                   ; 0209DBE0 0520a0e1
	mov      r3, r4                   ; 0209DBE4 0430a0e1
	str      r0, [sp]                 ; 0209DBE8 00008de5
	mov      r0, r7                   ; 0209DBEC 0700a0e1
	bl       Sub_0207FEC4             ; 0209DBF0 b388ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 0209DBF4 f880bde8


ScriptOp035::
; General logic (not yet identified)
; arm at 0x0209DBF8, 0x10 bytes
; calls: ScriptReadArg, Sub_0207FF4C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0209DBF8 08402de9
	bl       ScriptReadArg            ; 0209DBFC b0fbffeb
	bl       Sub_0207FF4C             ; 0209DC00 d188ffeb
	pop      {r3, pc}                 ; 0209DC04 0880bde8


ScriptOp036::
; General logic (not yet identified)
; arm at 0x0209DC08, 0x34 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_0200F054
; called from 0 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0209DC08 30402de9
	sub      sp, sp, #0xc             ; 0209DC0C 0cd04de2
	bl       ScriptGetContext         ; 0209DC10 bafbffeb
	mov      r5, r0                   ; 0209DC14 0050a0e1
	bl       ScriptReadArg            ; 0209DC18 a9fbffeb
	mov      r4, r0                   ; 0209DC1C 0040a0e1
	add      r0, sp, #0               ; 0209DC20 00008de2
	bl       Sub_0200F054             ; 0209DC24 0ac5fdeb
	ldr      r1, [sp]                 ; 0209DC28 00109de5
	add      r0, r5, r4, lsl #2       ; 0209DC2C 040185e0
	str      r1, [r0, #0x78]          ; 0209DC30 781080e5
	add      sp, sp, #0xc             ; 0209DC34 0cd08de2
	pop      {r4, r5, pc}             ; 0209DC38 3080bde8


ScriptOp037::
; General logic (not yet identified)
; arm at 0x0209DC3C, 0x28 bytes
; calls: ScriptGetContext, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0209DC3C 08402de9
	bl       ScriptGetContext         ; 0209DC40 aefbffeb
	bl       ScriptReadArg            ; 0209DC44 9efbffeb
	pop      {r3, pc}                 ; 0209DC48 0880bde8
	.word    0xE59FC000          ; 0209DC4C
	.word    0xE12FFF1C          ; 0209DC50
	; func pointer -> Sub_0208C648
	.word    0x0208C648          ; 0209DC54
	.word    0xE59FC000          ; 0209DC58
	.word    0xE12FFF1C          ; 0209DC5C
	; func pointer -> Sub_0208C660
	.word    0x0208C660          ; 0209DC60


Sub_0209DC64::
; General logic (not yet identified)
; arm at 0x0209DC64, 0x10 bytes
; calls: ScriptGetContext, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0209DC64 08402de9
	bl       ScriptGetContext         ; 0209DC68 a4fbffeb
	bl       ScriptReadArg            ; 0209DC6C 94fbffeb
	pop      {r3, pc}                 ; 0209DC70 0880bde8


ScriptOp041::
; General logic (not yet identified)
; arm at 0x0209DC74, 0x6C bytes
; calls: ScriptReadArg, Sub_0208C0D0, StageDataOpen, StageMapRecordGet, Sub_0208BFE0, StageDataClose
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209DC74 10402de9
	bl       ScriptReadArg            ; 0209DC78 91fbffeb
	mvn      r2, #0                   ; 0209DC7C 0020e0e3
	cmp      r0, r2                   ; 0209DC80 020050e1
	bne      .loc_0209DC94            ; 0209DC84 0200001a
	mov      r0, r2                   ; 0209DC88 0200a0e1
	bl       Sub_0208C0D0             ; 0209DC8C 0fb9ffeb
	pop      {r4, pc}                 ; 0209DC90 1080bde8
.loc_0209DC94:
	sub      r1, r2, #1               ; 0209DC94 011042e2
	cmp      r0, r1                   ; 0209DC98 010050e1
	bne      .loc_0209DCD4            ; 0209DC9C 0c00001a
	ldr      r4, [pc, #0x34]          ; 0209DCA0 34409fe5
	ldr      r0, [r4]                 ; 0209DCA4 000094e5
	ldrsh    r0, [r0, #0xb0]          ; 0209DCA8 f00bd0e1
	cmp      r0, r2                   ; 0209DCAC 020050e1
	popeq    {r4, pc}                 ; 0209DCB0 1080bd08
	bl       StageDataOpen            ; 0209DCB4 8f5500eb
	ldr      r0, [r4]                 ; 0209DCB8 000094e5
	ldrsh    r0, [r0, #0xb0]          ; 0209DCBC f00bd0e1
	bl       StageMapRecordGet        ; 0209DCC0 b25500eb
	ldr      r0, [r0, #0x18]          ; 0209DCC4 180090e5
	bl       Sub_0208BFE0             ; 0209DCC8 c4b8ffeb
	bl       StageDataClose           ; 0209DCCC 995500eb
	pop      {r4, pc}                 ; 0209DCD0 1080bde8
.loc_0209DCD4:
	bl       Sub_0208BFE0             ; 0209DCD4 c1b8ffeb
	pop      {r4, pc}                 ; 0209DCD8 1080bde8
	.word    0x022328F0          ; 0209DCDC


ScriptOp042::
; General logic (not yet identified)
; arm at 0x0209DCE0, 0x2C bytes
; calls: ScriptGetContext, Sub_0208C15C, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209DCE0 10402de9
	bl       ScriptGetContext         ; 0209DCE4 85fbffeb
	mov      r4, r0                   ; 0209DCE8 0040a0e1
	bl       Sub_0208C15C             ; 0209DCEC 1ab9ffeb
	cmp      r0, #0                   ; 0209DCF0 000050e3
	popeq    {r4, pc}                 ; 0209DCF4 1080bd08
	ldr      r0, [r4, #0x54]          ; 0209DCF8 540094e5
	sub      r0, r0, #4               ; 0209DCFC 040040e2
	str      r0, [r4, #0x54]          ; 0209DD00 540084e5
	bl       ScriptClearRunFlag       ; 0209DD04 81fbffeb
	pop      {r4, pc}                 ; 0209DD08 1080bde8


ScriptOp043SoundPlay::
; General logic (not yet identified)
; arm at 0x0209DD0C, 0x2C bytes
; calls: ScriptGetContext, ScriptReadArg, ScriptSub_0209DD38, Sub_0208C2DC
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209DD0C 10402de9
	bl       ScriptGetContext         ; 0209DD10 7afbffeb
	bl       ScriptReadArg            ; 0209DD14 6afbffeb
	ldr      r1, [pc, #0x2c]          ; 0209DD18 2c109fe5
	mov      r4, r0                   ; 0209DD1C 0040a0e1
	cmp      r4, r1                   ; 0209DD20 010054e1
	blt      ScriptSub_0209DD38       ; 0209DD24 030000ba
	rsb      r0, r1, #0               ; 0209DD28 000061e2
	add      r0, r4, r0               ; 0209DD2C 000084e0
	bl       Sub_0208C2DC             ; 0209DD30 69b9ffeb
	pop      {r4, pc}                 ; 0209DD34 1080bde8


ScriptSub_0209DD38::
; General logic (not yet identified)
; arm at 0x0209DD38, 0x18 bytes
; calls: Sub_0208BE88, Sub_0208BEB4, Sub_0208C1D4
; called from 1 known site(s)
	.arm
	bl       Sub_0208BE88             ; 0209DD38 52b8ffeb
	bl       Sub_0208BEB4             ; 0209DD3C 5cb8ffeb
	mov      r0, r4                   ; 0209DD40 0400a0e1
	bl       Sub_0208C1D4             ; 0209DD44 22b9ffeb
	pop      {r4, pc}                 ; 0209DD48 1080bde8
	.word    0x00002710          ; 0209DD4C


ScriptOp044SoundWait::
; General logic (not yet identified)
; arm at 0x0209DD50, 0x30 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_0208C3C0, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209DD50 10402de9
	bl       ScriptGetContext         ; 0209DD54 69fbffeb
	mov      r4, r0                   ; 0209DD58 0040a0e1
	bl       ScriptReadArg            ; 0209DD5C 58fbffeb
	bl       Sub_0208C3C0             ; 0209DD60 96b9ffeb
	cmp      r0, #0                   ; 0209DD64 000050e3
	popeq    {r4, pc}                 ; 0209DD68 1080bd08
	ldr      r0, [r4, #0x54]          ; 0209DD6C 540094e5
	sub      r0, r0, #8               ; 0209DD70 080040e2
	str      r0, [r4, #0x54]          ; 0209DD74 540084e5
	bl       ScriptClearRunFlag       ; 0209DD78 64fbffeb
	pop      {r4, pc}                 ; 0209DD7C 1080bde8


ScriptOp045FlagSet::
; General logic (not yet identified)
; arm at 0x0209DD80, 0x10 bytes
; calls: ScriptReadArg, EventFlagSet
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0209DD80 08402de9
	bl       ScriptReadArg            ; 0209DD84 4efbffeb
	bl       EventFlagSet             ; 0209DD88 b33c00eb
	pop      {r3, pc}                 ; 0209DD8C 0880bde8


ScriptOp046FlagClear::
; General logic (not yet identified)
; arm at 0x0209DD90, 0x10 bytes
; calls: ScriptReadArg, EventFlagClear
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0209DD90 08402de9
	bl       ScriptReadArg            ; 0209DD94 4afbffeb
	bl       EventFlagClear           ; 0209DD98 bf3c00eb
	pop      {r3, pc}                 ; 0209DD9C 0880bde8


ScriptOp192FlagTest::
; General logic (not yet identified)
; arm at 0x0209DDA0, 0x40 bytes
; calls: ScriptGetContext, ScriptReadArg, EventFlagTest, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209DDA0 70402de9
	bl       ScriptGetContext         ; 0209DDA4 55fbffeb
	mov      r6, r0                   ; 0209DDA8 0060a0e1
	bl       ScriptReadArg            ; 0209DDAC 44fbffeb
	mov      r5, r0                   ; 0209DDB0 0050a0e1
	bl       ScriptReadArg            ; 0209DDB4 42fbffeb
	mov      r4, r0                   ; 0209DDB8 0040a0e1
	mov      r0, r5                   ; 0209DDBC 0500a0e1
	bl       EventFlagTest            ; 0209DDC0 c53c00eb
	cmp      r4, r0                   ; 0209DDC4 000054e1
	popeq    {r4, r5, r6, pc}         ; 0209DDC8 7080bd08
	ldr      r0, [r6, #0x54]          ; 0209DDCC 540096e5
	sub      r0, r0, #0xc             ; 0209DDD0 0c0040e2
	str      r0, [r6, #0x54]          ; 0209DDD4 540086e5
	bl       ScriptClearRunFlag       ; 0209DDD8 4cfbffeb
	pop      {r4, r5, r6, pc}         ; 0209DDDC 7080bde8


ScriptOp047FlagGoto::
; General logic (not yet identified)
; arm at 0x0209DDE0, 0x40 bytes
; calls: ScriptGetContext, ScriptReadArg, EventFlagTest
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0209DDE0 f8402de9
	bl       ScriptGetContext         ; 0209DDE4 45fbffeb
	mov      r4, r0                   ; 0209DDE8 0040a0e1
	bl       ScriptReadArg            ; 0209DDEC 34fbffeb
	mov      r5, r0                   ; 0209DDF0 0050a0e1
	bl       ScriptReadArg            ; 0209DDF4 32fbffeb
	mov      r6, r0                   ; 0209DDF8 0060a0e1
	bl       ScriptReadArg            ; 0209DDFC 30fbffeb
	cmp      r0, #0                   ; 0209DE00 000050e3
	mov      r7, #1                   ; 0209DE04 0170a0e3
	mov      r0, r6                   ; 0209DE08 0600a0e1
	moveq    r7, #0                   ; 0209DE0C 0070a003
	bl       EventFlagTest            ; 0209DE10 b13c00eb
	cmp      r7, r0                   ; 0209DE14 000057e1
	strne    r5, [r4, #0x54]          ; 0209DE18 54508415
	pop      {r3, r4, r5, r6, r7, pc} ; 0209DE1C f880bde8


ScriptOp048FlagsAllGoto::
; General logic (not yet identified)
; arm at 0x0209DE20, 0x28 bytes
; calls: ScriptGetContext, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0209DE20 f8432de9
	bl       ScriptGetContext         ; 0209DE24 35fbffeb
	mov      r7, r0                   ; 0209DE28 0070a0e1
	bl       ScriptReadArg            ; 0209DE2C 24fbffeb
	mov      r8, r0                   ; 0209DE30 0080a0e1
	bl       ScriptReadArg            ; 0209DE34 22fbffeb
	mov      sb, r0                   ; 0209DE38 0090a0e1
	mov      r6, #0                   ; 0209DE3C 0060a0e3
	cmp      sb, #0                   ; 0209DE40 000059e3
	pople    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0209DE44 f883bdd8


Sub_0209DE48::
; General logic (not yet identified)
; arm at 0x0209DE48, 0x34 bytes
; calls: ScriptReadArg, EventFlagTest, Sub_0209DE48
; called from 1 known site(s)
	.arm
	bl       ScriptReadArg            ; 0209DE48 1dfbffeb
	mov      r5, r0                   ; 0209DE4C 0050a0e1
	bl       ScriptReadArg            ; 0209DE50 1bfbffeb
	mov      r4, r0                   ; 0209DE54 0040a0e1
	mov      r0, r5                   ; 0209DE58 0500a0e1
	bl       EventFlagTest            ; 0209DE5C 9e3c00eb
	cmp      r4, r0                   ; 0209DE60 000054e1
	strne    r8, [r7, #0x54]          ; 0209DE64 54808715
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0209DE68 f883bd18
	add      r6, r6, #1               ; 0209DE6C 016086e2
	cmp      r6, sb                   ; 0209DE70 090056e1
	blt      Sub_0209DE48             ; 0209DE74 f3ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0209DE78 f883bde8


ScriptOp049FlagsAnyGoto::
; General logic (not yet identified)
; arm at 0x0209DE7C, 0x30 bytes
; calls: ScriptGetContext, ScriptReadArg, ScriptSub_0209DED8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0209DE7C f84f2de9
	mov      r8, #0                   ; 0209DE80 0080a0e3
	bl       ScriptGetContext         ; 0209DE84 1dfbffeb
	mov      fp, r0                   ; 0209DE88 00b0a0e1
	bl       ScriptReadArg            ; 0209DE8C 0cfbffeb
	mov      sb, r0                   ; 0209DE90 0090a0e1
	bl       ScriptReadArg            ; 0209DE94 0afbffeb
	mov      sl, r0                   ; 0209DE98 00a0a0e1
	mov      r7, r8                   ; 0209DE9C 0870a0e1
	cmp      sl, #0                   ; 0209DEA0 00005ae3
	ble      ScriptSub_0209DED8       ; 0209DEA4 0b0000da
	mov      r4, #1                   ; 0209DEA8 0140a0e3


Sub_0209DEAC::
; General logic (not yet identified)
; arm at 0x0209DEAC, 0x2C bytes
; calls: ScriptReadArg, EventFlagTest, Sub_0209DEAC
; called from 1 known site(s)
	.arm
	bl       ScriptReadArg            ; 0209DEAC 04fbffeb
	mov      r6, r0                   ; 0209DEB0 0060a0e1
	bl       ScriptReadArg            ; 0209DEB4 02fbffeb
	mov      r5, r0                   ; 0209DEB8 0050a0e1
	mov      r0, r6                   ; 0209DEBC 0600a0e1
	bl       EventFlagTest            ; 0209DEC0 853c00eb
	cmp      r5, r0                   ; 0209DEC4 000055e1
	add      r7, r7, #1               ; 0209DEC8 017087e2
	moveq    r8, r4                   ; 0209DECC 0480a001
	cmp      r7, sl                   ; 0209DED0 0a0057e1
	blt      Sub_0209DEAC             ; 0209DED4 f4ffffba


ScriptSub_0209DED8::
; General logic (not yet identified)
; arm at 0x0209DED8, 0xC bytes
; called from 1 known site(s)
	.arm
	cmp      r8, #0                   ; 0209DED8 000058e3
	streq    sb, [fp, #0x54]          ; 0209DEDC 54908b05
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0209DEE0 f88fbde8


ScriptOp050::
; General logic (not yet identified)
; arm at 0x0209DEE4, 0x74 bytes
; calls: ScriptReadArg, EventFlagTest, Sub_020AD004, CacheMpu_020AAF10, CacheMpu_020AACFC, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0209DEE4 f8402de9
	bl       ScriptReadArg            ; 0209DEE8 f5faffeb
	mov      r7, r0                   ; 0209DEEC 0070a0e1
	bl       ScriptReadArg            ; 0209DEF0 f3faffeb
	mov      r6, r0                   ; 0209DEF4 0060a0e1
	bl       ScriptReadArg            ; 0209DEF8 f1faffeb
	mov      r5, r0                   ; 0209DEFC 0050a0e1
	bl       ScriptReadArg            ; 0209DF00 effaffeb
	; ptr 0x02153058
	ldr      r1, [pc, #0x48]          ; 0209DF04 48109fe5
	mov      r4, r0                   ; 0209DF08 0040a0e1
	ldr      r0, [r1, #4]             ; 0209DF0C 040091e5
	blx      r0                       ; 0209DF10 30ff2fe1
	mov      r0, #0x75                ; 0209DF14 7500a0e3
	bl       EventFlagTest            ; 0209DF18 6f3c00eb
	cmp      r0, #0                   ; 0209DF1C 000050e3
	beq      .loc_0209DF38            ; 0209DF20 0400000a
	bl       Sub_020AD004             ; 0209DF24 363c00eb
	mov      r1, r0                   ; 0209DF28 0010a0e1
	mov      r0, r7                   ; 0209DF2C 0700a0e1
	bl       CacheMpu_020AAF10        ; 0209DF30 f63300eb
	b        .loc_0209DF4C            ; 0209DF34 040000ea
.loc_0209DF38:
	mov      r0, r7                   ; 0209DF38 0700a0e1
	mov      r1, r6                   ; 0209DF3C 0610a0e1
	mov      r2, r5                   ; 0209DF40 0520a0e1
	mov      r3, r4                   ; 0209DF44 0430a0e1
	bl       CacheMpu_020AACFC        ; 0209DF48 6b3300eb
.loc_0209DF4C:
	bl       ScriptClearRunFlag       ; 0209DF4C effaffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 0209DF50 f880bde8
	.word    0x02153058          ; 0209DF54


Sub_0209DF58::
; General logic (not yet identified)
; arm at 0x0209DF58, 0xC0 bytes
; calls: Sub_0208AA18
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209DF58 38402de9
	mov      r0, #4                   ; 0209DF5C 0400a0e3
	bl       Sub_0208AA18             ; 0209DF60 acb2ffeb
	mov      r5, #0                   ; 0209DF64 0050a0e3
	; func pointer
	ldr      r0, [pc, #0x74]          ; 0209DF68 74009fe5
	; ptr 0x02098E2C
	ldr      r1, [pc, #0x74]          ; 0209DF6C 74109fe5
	mov      r2, r5                   ; 0209DF70 0520a0e1
	bl       #0x22644dc               ; 0209DF74 581907eb
	; ptr 0x02098E68
	ldr      r4, [pc, #0x6c]          ; 0209DF78 6c409fe5
	; func pointer
	ldr      r0, [pc, #0x6c]          ; 0209DF7C 6c009fe5
	mov      r1, r4                   ; 0209DF80 0410a0e1
	mov      r2, r5                   ; 0209DF84 0520a0e1
	bl       #0x2264644               ; 0209DF88 ad1907eb
	; func pointer
	ldr      r0, [pc, #0x60]          ; 0209DF8C 60009fe5
	mov      r1, r4                   ; 0209DF90 0410a0e1
	mov      r2, r5                   ; 0209DF94 0520a0e1
	bl       #0x2264734               ; 0209DF98 e51907eb
	; func pointer
	ldr      r0, [pc, #0x54]          ; 0209DF9C 54009fe5
	; ptr 0x02098E40
	ldr      r1, [pc, #0x54]          ; 0209DFA0 54109fe5
	mov      r2, r5                   ; 0209DFA4 0520a0e1
	bl       #0x22645cc               ; 0209DFA8 871907eb
	mov      r1, r4                   ; 0209DFAC 0410a0e1
	; func pointer
	ldr      r0, [pc, #0x48]          ; 0209DFB0 48009fe5
	mov      r2, r5                   ; 0209DFB4 0520a0e1
	bl       #0x2264554               ; 0209DFB8 651907eb
	mov      r2, r5                   ; 0209DFBC 0520a0e1
	; func pointer
	ldr      r0, [pc, #0x3c]          ; 0209DFC0 3c009fe5
	; ptr 0x02098E54
	ldr      r1, [pc, #0x3c]          ; 0209DFC4 3c109fe5
	bl       #0x22646bc               ; 0209DFC8 bb1907eb
	mov      r0, #5                   ; 0209DFCC 0500a0e3
	bl       Sub_0208AA18             ; 0209DFD0 90b2ffeb
	; ptr 0x0209E014
	ldr      r1, [pc, #0x30]          ; 0209DFD4 30109fe5
	; ptr 0x02153058
	ldr      r0, [pc, #0x30]          ; 0209DFD8 30009fe5
	str      r1, [r0, #4]             ; 0209DFDC 041080e5
	pop      {r3, r4, r5, pc}         ; 0209DFE0 3880bde8
	; func pointer -> Sub_0209C9F0
	.word    0x0209C9F0          ; 0209DFE4
	.word    0x02098E2C          ; 0209DFE8
	.word    0x02098E68          ; 0209DFEC
	; func pointer -> Sub_0209CA60
	.word    0x0209CA60          ; 0209DFF0
	; func pointer -> Sub_0209CA7C
	.word    0x0209CA7C          ; 0209DFF4
	; func pointer -> Sub_0209CA0C
	.word    0x0209CA0C          ; 0209DFF8
	.word    0x02098E40          ; 0209DFFC
	; func pointer -> Sub_0209CA44
	.word    0x0209CA44          ; 0209E000
	; func pointer -> Sub_0209CA28
	.word    0x0209CA28          ; 0209E004
	.word    0x02098E54          ; 0209E008
	.word    0x0209E014          ; 0209E00C
	.word    0x02153058          ; 0209E010
	.word    0xE12FFF1E          ; 0209E014


ScriptOp051ObjDestroy::
; General logic (not yet identified)
; arm at 0x0209E018, 0x30 bytes
; calls: ScriptReadArg, ScriptGetContext, ScriptSub_020A0B5C, Sub_020AB088, Sub_020A1EE0
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209E018 70402de9
	bl       ScriptReadArg            ; 0209E01C a8faffeb
	movs     r5, r0                   ; 0209E020 0050b0e1
	bne      .loc_0209E0A0            ; 0209E024 1d00001a
	bl       ScriptGetContext         ; 0209E028 b4faffeb
	mov      r6, r0                   ; 0209E02C 0060a0e1
	bl       ScriptSub_020A0B5C       ; 0209E030 c90a00eb
	mov      r0, r5                   ; 0209E034 0500a0e1
	bl       Sub_020AB088             ; 0209E038 123400eb
	mov      r0, r5                   ; 0209E03C 0500a0e1
	bl       Sub_020A1EE0             ; 0209E040 a60f00eb
	mov      r4, #8                   ; 0209E044 0840a0e3


Sub_0209E048::
; General logic (not yet identified)
; arm at 0x0209E048, 0x7C bytes
; calls: ActorExists, Sub_020AB2C0, Sub_0209E048, ObjDestroy, Sub_020AAD7C, Sub_0209CB28, ScriptClearRunFlag
; called from 1 known site(s)
	.arm
	mov      r0, r5                   ; 0209E048 0500a0e1
	mov      r1, r4                   ; 0209E04C 0410a0e1
	bl       ActorExists              ; 0209E050 ba3400eb
	cmp      r0, #0                   ; 0209E054 000050e3
	beq      .loc_0209E068            ; 0209E058 0200000a
	mov      r0, r5                   ; 0209E05C 0500a0e1
	mov      r1, r4                   ; 0209E060 0410a0e1
	bl       Sub_020AB2C0             ; 0209E064 953400eb
.loc_0209E068:
	add      r4, r4, #1               ; 0209E068 014084e2
	cmp      r4, #0x1b                ; 0209E06C 1b0054e3
	ble      Sub_0209E048             ; 0209E070 f4ffffda
	ldr      r0, [r6, #0xa4]          ; 0209E074 a40096e5
	mvn      r4, #0                   ; 0209E078 0040e0e3
	cmp      r0, r4                   ; 0209E07C 040050e1
	beq      .loc_0209E08C            ; 0209E080 0100000a
	bl       ObjDestroy               ; 0209E084 469bffeb
	str      r4, [r6, #0xa4]          ; 0209E088 a44086e5
.loc_0209E08C:
	ldr      r0, [pc, #0x28]          ; 0209E08C 28009fe5
	ldr      r1, [r0]                 ; 0209E090 001090e5
	cmp      r1, #0                   ; 0209E094 000051e3
	mvnne    r0, #0                   ; 0209E098 0000e013
	strhne   r0, [r1, #0xb0]          ; 0209E09C b00bc111
.loc_0209E0A0:
	mov      r0, r5                   ; 0209E0A0 0500a0e1
	bl       Sub_020AAD7C             ; 0209E0A4 343300eb
	; func pointer
	ldr      r0, [pc, #0x10]          ; 0209E0A8 10009fe5
	mov      r1, #1                   ; 0209E0AC 0110a0e3
	bl       Sub_0209CB28             ; 0209E0B0 9cfaffeb
	bl       ScriptClearRunFlag       ; 0209E0B4 95faffeb
	pop      {r4, r5, r6, pc}         ; 0209E0B8 7080bde8
	.word    0x022328F0          ; 0209E0BC
	; func pointer -> Sub_020AAE68
	.word    0x020AAE68          ; 0209E0C0


ScriptOp052::
; General logic (not yet identified)
; arm at 0x0209E0C4, 0x120 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_0208AA18, EventFlagTest, ScriptSub_020ABD98, ScriptSub_0209E560, ScriptSub_020ABC60
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0209E0C4 f8412de9
	sub      sp, sp, #0x14            ; 0209E0C8 14d04de2
	bl       ScriptGetContext         ; 0209E0CC 8bfaffeb
	mov      r8, r0                   ; 0209E0D0 0080a0e1
	bl       ScriptReadArg            ; 0209E0D4 7afaffeb
	mov      r4, r0                   ; 0209E0D8 0040a0e1
	bl       ScriptReadArg            ; 0209E0DC 78faffeb
	mov      r5, r0                   ; 0209E0E0 0050a0e1
	bl       ScriptReadArg            ; 0209E0E4 76faffeb
	mov      r6, r0                   ; 0209E0E8 0060a0e1
	bl       ScriptReadArg            ; 0209E0EC 74faffeb
	mov      r7, #5                   ; 0209E0F0 0570a0e3
	mov      r0, r7                   ; 0209E0F4 0700a0e1
	bl       Sub_0208AA18             ; 0209E0F8 46b2ffeb
	rsb      r0, r7, #0x130           ; 0209E0FC 130e67e2
	bl       EventFlagTest            ; 0209E100 f53b00eb
	cmp      r0, #0                   ; 0209E104 000050e3
	bne      .loc_0209E130            ; 0209E108 0800001a
	ldr      r7, [pc, #0xcc]          ; 0209E10C cc709fe5
	mov      r0, r7                   ; 0209E110 0700a0e1
	bl       EventFlagTest            ; 0209E114 f03b00eb
	cmp      r0, #0                   ; 0209E118 000050e3
	bne      .loc_0209E130            ; 0209E11C 0300001a
	add      r0, r7, #0xbc0           ; 0209E120 2f0d87e2
	bl       EventFlagTest            ; 0209E124 ec3b00eb
	cmp      r0, #0                   ; 0209E128 000050e3
	beq      .loc_0209E138            ; 0209E12C 0100000a
.loc_0209E130:
	mov      r0, #0                   ; 0209E130 0000a0e3
	b        .loc_0209E13C            ; 0209E134 000000ea
.loc_0209E138:
	mov      r0, #1                   ; 0209E138 0100a0e3
.loc_0209E13C:
	cmp      r0, #0                   ; 0209E13C 000050e3
	mov      r0, #0x75                ; 0209E140 7500a0e3
	moveq    r5, #0                   ; 0209E144 0050a003
	bl       EventFlagTest            ; 0209E148 e33b00eb
	cmp      r0, #0                   ; 0209E14C 000050e3
	beq      .loc_0209E16C            ; 0209E150 0500000a
	mov      r1, r4                   ; 0209E154 0410a0e1
	mov      r2, r5                   ; 0209E158 0520a0e1
	mov      r0, #0                   ; 0209E15C 0000a0e3
	bl       ScriptSub_020ABD98       ; 0209E160 0c3700eb
	add      sp, sp, #0x14            ; 0209E164 14d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0209E168 f881bde8
.loc_0209E16C:
	ldr      r2, [r8, #0x50]          ; 0209E16C 502098e5
	mov      r0, r4                   ; 0209E170 0400a0e1
	ldr      r1, [r2, #0xc]           ; 0209E174 0c1092e5
	add      r1, r1, r2               ; 0209E178 021081e0
	bl       ScriptSub_0209E560       ; 0209E17C f70000eb
	ldrsh    ip, [r0, #2]             ; 0209E180 f2c0d0e1
	ldrsh    r2, [r0]                 ; 0209E184 f020d0e1
	mov      r1, r4                   ; 0209E188 0410a0e1
	add      r3, sp, #4               ; 0209E18C 04308de2
	strh     r2, [sp, #4]             ; 0209E190 b420cde1
	strh     ip, [sp, #0xc]           ; 0209E194 bcc0cde1
	ldrsh    ip, [r0, #6]             ; 0209E198 f6c0d0e1
	ldrsh    r4, [r0, #4]             ; 0209E19C f440d0e1
	mov      r2, r5                   ; 0209E1A0 0520a0e1
	strh     r4, [sp, #6]             ; 0209E1A4 b640cde1
	strh     ip, [sp, #0xe]           ; 0209E1A8 bec0cde1
	ldrsh    r5, [r0, #0xa]           ; 0209E1AC fa50d0e1
	ldrsh    r4, [r0, #8]             ; 0209E1B0 f840d0e1
	strh     r4, [sp, #8]             ; 0209E1B4 b840cde1
	strh     r5, [sp, #0x10]          ; 0209E1B8 b051cde1
	ldrsh    r5, [r0, #0xe]           ; 0209E1BC fe50d0e1
	ldrsh    r4, [r0, #0xc]           ; 0209E1C0 fc40d0e1
	mov      r0, #0                   ; 0209E1C4 0000a0e3
	strh     r4, [sp, #0xa]           ; 0209E1C8 ba40cde1
	strh     r5, [sp, #0x12]          ; 0209E1CC b251cde1
	str      r6, [sp]                 ; 0209E1D0 00608de5
	bl       ScriptSub_020ABC60       ; 0209E1D4 a13600eb
	add      sp, sp, #0x14            ; 0209E1D8 14d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0209E1DC f881bde8
	.word    0x000007C7          ; 0209E1E0


ScriptOp053ActorSpawn::
; General logic (not yet identified)
; arm at 0x0209E1E4, 0x1A8 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_0208AA18, EventFlagTest, ScriptSub_020ABDE0, DigimonFindByUid, Sub_0209E4BC, Sub_020AB25C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0209E1E4 f84f2de9
	sub      sp, sp, #0x38            ; 0209E1E8 38d04de2
	bl       ScriptGetContext         ; 0209E1EC 43faffeb
	str      r0, [sp, #0xc]           ; 0209E1F0 0c008de5
	bl       ScriptReadArg            ; 0209E1F4 32faffeb
	str      r0, [sp, #8]             ; 0209E1F8 08008de5
	bl       ScriptReadArg            ; 0209E1FC 30faffeb
	mov      r4, r0                   ; 0209E200 0040a0e1
	bl       ScriptReadArg            ; 0209E204 2efaffeb
	str      r0, [sp, #4]             ; 0209E208 04008de5
	bl       ScriptReadArg            ; 0209E20C 2cfaffeb
	mov      r5, r0                   ; 0209E210 0050a0e1
	bl       ScriptReadArg            ; 0209E214 2afaffeb
	str      r0, [sp]                 ; 0209E218 00008de5
	bl       ScriptReadArg            ; 0209E21C 28faffeb
	mov      r6, r0                   ; 0209E220 0060a0e1
	bl       ScriptReadArg            ; 0209E224 26faffeb
	mov      fp, r0                   ; 0209E228 00b0a0e1
	bl       ScriptReadArg            ; 0209E22C 24faffeb
	mov      r7, r0                   ; 0209E230 0070a0e1
	bl       ScriptReadArg            ; 0209E234 22faffeb
	mov      r8, r0                   ; 0209E238 0080a0e1
	bl       ScriptReadArg            ; 0209E23C 20faffeb
	mov      sb, r0                   ; 0209E240 0090a0e1
	bl       ScriptReadArg            ; 0209E244 1efaffeb
	mov      sl, r0                   ; 0209E248 00a0a0e1
	mov      r0, #5                   ; 0209E24C 0500a0e3
	bl       Sub_0208AA18             ; 0209E250 f0b1ffeb
	mov      r0, #5                   ; 0209E254 0500a0e3
	rsb      r0, r0, #0x130           ; 0209E258 130e60e2
	bl       EventFlagTest            ; 0209E25C 9e3b00eb
	cmp      r0, #0                   ; 0209E260 000050e3
	bne      .loc_0209E28C            ; 0209E264 0800001a
	ldr      r0, [pc, #0x114]         ; 0209E268 14019fe5
	bl       EventFlagTest            ; 0209E26C 9a3b00eb
	cmp      r0, #0                   ; 0209E270 000050e3
	bne      .loc_0209E28C            ; 0209E274 0400001a
	ldr      r0, [pc, #0x104]         ; 0209E278 04019fe5
	add      r0, r0, #0xbc0           ; 0209E27C 2f0d80e2
	bl       EventFlagTest            ; 0209E280 953b00eb
	cmp      r0, #0                   ; 0209E284 000050e3
	beq      .loc_0209E294            ; 0209E288 0100000a
.loc_0209E28C:
	mov      r0, #0                   ; 0209E28C 0000a0e3
	b        .loc_0209E298            ; 0209E290 000000ea
.loc_0209E294:
	mov      r0, #1                   ; 0209E294 0100a0e3
.loc_0209E298:
	cmp      r0, #0                   ; 0209E298 000050e3
	mov      r0, #0x75                ; 0209E29C 7500a0e3
	moveq    r4, #0                   ; 0209E2A0 0040a003
	bl       EventFlagTest            ; 0209E2A4 8c3b00eb
	cmp      r0, #0                   ; 0209E2A8 000050e3
	beq      .loc_0209E2C8            ; 0209E2AC 0500000a
	ldr      r1, [sp, #4]             ; 0209E2B0 04109de5
	mov      r0, r8                   ; 0209E2B4 0800a0e1
	mov      r2, r4                   ; 0209E2B8 0420a0e1
	bl       ScriptSub_020ABDE0       ; 0209E2BC c73600eb
	add      sp, sp, #0x38            ; 0209E2C0 38d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0209E2C4 f88fbde8
.loc_0209E2C8:
	ldr      r0, [pc, #0xb8]          ; 0209E2C8 b8009fe5
	cmp      r5, r0                   ; 0209E2CC 000055e1
	bne      .loc_0209E2E0            ; 0209E2D0 0200001a
	bl       #0x223ed40               ; 0209E2D4 998206eb
	bl       DigimonFindByUid         ; 0209E2D8 f33e00eb
	ldrsh    r5, [r0, #0xc]           ; 0209E2DC fc50d0e1
.loc_0209E2E0:
	ldr      r0, [sp, #0xc]           ; 0209E2E0 0c009de5
	mov      r2, r8                   ; 0209E2E4 0820a0e1
	ldr      r1, [r0, #0x50]          ; 0209E2E8 501090e5
	ldr      r0, [sp, #8]             ; 0209E2EC 08009de5
	bl       Sub_0209E4BC             ; 0209E2F0 710000eb
	mov      r1, #0                   ; 0209E2F4 0010a0e3
	str      r1, [sp, #0x14]          ; 0209E2F8 14108de5
	str      r5, [sp, #0x10]          ; 0209E2FC 10508de5
	ldrsh    r2, [r0]                 ; 0209E300 f020d0e1
	cmp      r4, #0                   ; 0209E304 000054e3
	add      r2, r2, sb               ; 0209E308 092082e0
	str      r2, [sp, #0x18]          ; 0209E30C 18208de5
	ldrsh    r0, [r0, #2]             ; 0209E310 f200d0e1
	add      r0, r0, sl               ; 0209E314 0a0080e0
	str      r0, [sp, #0x1c]          ; 0209E318 1c008de5
	ldr      r0, [sp]                 ; 0209E31C 00009de5
	str      fp, [sp, #0x24]          ; 0209E320 24b08de5
	str      r0, [sp, #0x20]          ; 0209E324 20008de5
	str      r7, [sp, #0x28]          ; 0209E328 28708de5
	beq      .loc_0209E34C            ; 0209E32C 0600000a
	orr      r0, r1, #0x10            ; 0209E330 100081e3
	mov      r2, #0x14                ; 0209E334 1420a0e3
	strh     r1, [sp, #0x2c]          ; 0209E338 bc12cde1
	strh     r1, [sp, #0x2e]          ; 0209E33C be12cde1
	strh     r2, [sp, #0x30]          ; 0209E340 b023cde1
	str      r0, [sp, #0x14]          ; 0209E344 14008de5
	str      r4, [sp, #0x34]          ; 0209E348 34408de5
.loc_0209E34C:
	tst      r6, #1                   ; 0209E34C 010016e3
	ldrne    r0, [sp, #0x14]          ; 0209E350 14009d15
	ldr      r1, [sp, #4]             ; 0209E354 04109de5
	orrne    r0, r0, #8               ; 0209E358 08008013
	strne    r0, [sp, #0x14]          ; 0209E35C 14008d15
	tst      r6, #2                   ; 0209E360 020016e3
	ldrne    r0, [sp, #0x14]          ; 0209E364 14009d15
	add      r2, sp, #0x10            ; 0209E368 10208de2
	orrne    r0, r0, #0x20            ; 0209E36C 20008013
	strne    r0, [sp, #0x14]          ; 0209E370 14008d15
	mov      r0, r8                   ; 0209E374 0800a0e1
	bl       Sub_020AB25C             ; 0209E378 b73300eb
	add      sp, sp, #0x38            ; 0209E37C 38d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0209E380 f88fbde8
	.word    0x000007C7          ; 0209E384
	.word    0x000002E6          ; 0209E388


Sub_0209E38C::
; General logic (not yet identified)
; arm at 0x0209E38C, 0x1C bytes
; calls: ScriptReadArg, Sub_020AB2C0
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209E38C 10402de9
	bl       ScriptReadArg            ; 0209E390 cbf9ffeb
	mov      r4, r0                   ; 0209E394 0040a0e1
	bl       ScriptReadArg            ; 0209E398 c9f9ffeb
	mov      r1, r4                   ; 0209E39C 0410a0e1
	bl       Sub_020AB2C0             ; 0209E3A0 c63300eb
	pop      {r4, pc}                 ; 0209E3A4 1080bde8


ScriptOp054::
; General logic (not yet identified)
; arm at 0x0209E3A8, 0x2C bytes
; calls: ScriptGetContext, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0209E3A8 f0412de9
	sub      sp, sp, #8               ; 0209E3AC 08d04de2
	bl       ScriptGetContext         ; 0209E3B0 d2f9ffeb
	mov      r5, r0                   ; 0209E3B4 0050a0e1
	bl       ScriptReadArg            ; 0209E3B8 c1f9ffeb
	mov      r6, r0                   ; 0209E3BC 0060a0e1
	bl       ScriptReadArg            ; 0209E3C0 bff9ffeb
	mov      r7, r0                   ; 0209E3C4 0070a0e1
	bl       ScriptReadArg            ; 0209E3C8 bdf9ffeb
	mov      r4, #0x12                ; 0209E3CC 1240a0e3
	mov      r8, #0                   ; 0209E3D0 0080a0e3


Sub_0209E3D4::
; General logic (not yet identified)
; arm at 0x0209E3D4, 0xE8 bytes
; calls: Sub_020AB300, Sub_0209E3D4, EventFlagTest, Sub_0209E4BC, Sub_020AAFDC, Sub_020A1F0C, CameraSet, Sub_020A1EE0 ...
; called from 1 known site(s)
	.arm
	mov      r0, r8                   ; 0209E3D4 0800a0e1
	mov      r1, r4                   ; 0209E3D8 0410a0e1
	bl       Sub_020AB300             ; 0209E3DC c73300eb
	add      r4, r4, #1               ; 0209E3E0 014084e2
	cmp      r4, #0x1b                ; 0209E3E4 1b0054e3
	ble      Sub_0209E3D4             ; 0209E3E8 f9ffffda
	mov      r4, #0x75                ; 0209E3EC 7540a0e3
	mov      r0, r4                   ; 0209E3F0 0400a0e1
	bl       EventFlagTest            ; 0209E3F4 383b00eb
	cmp      r0, #0                   ; 0209E3F8 000050e3
	bne      .loc_0209E47C            ; 0209E3FC 1e00001a
	ldr      r1, [pc, #0xb0]          ; 0209E400 b0109fe5
	sub      r0, r4, #0x76            ; 0209E404 760044e2
	ldr      r2, [r1]                 ; 0209E408 002091e5
	mov      r8, #0                   ; 0209E40C 0080a0e3
	ldrsh    r1, [r2, #0xb2]          ; 0209E410 f21bd2e1
	cmp      r1, r0                   ; 0209E414 000051e1
	strhne   r0, [r2, #0xb2]          ; 0209E418 b20bc211
	movne    r7, r1                   ; 0209E41C 0170a011
	ldr      r1, [r5, #0x50]          ; 0209E420 501095e5
	mov      r0, r7                   ; 0209E424 0700a0e1
	mov      r2, r8                   ; 0209E428 0820a0e1
	bl       Sub_0209E4BC             ; 0209E42C 220000eb
	mov      r4, r0                   ; 0209E430 0040a0e1
	ldrsh    r1, [r4]                 ; 0209E434 f010d4e1
	ldrsh    r2, [r4, #2]             ; 0209E438 f220d4e1
	mov      r0, r8                   ; 0209E43C 0800a0e1
	mov      r3, r6                   ; 0209E440 0630a0e1
	bl       Sub_020AAFDC             ; 0209E444 e43200eb
	ldrsh    r1, [r4]                 ; 0209E448 f010d4e1
	ldrsh    r2, [r4, #2]             ; 0209E44C f220d4e1
	mov      r0, r8                   ; 0209E450 0800a0e1
	bl       Sub_020A1F0C             ; 0209E454 ac0e00eb
	ldrsh    r1, [r4]                 ; 0209E458 f010d4e1
	ldrsh    r2, [r4, #2]             ; 0209E45C f220d4e1
	mov      r0, r8                   ; 0209E460 0800a0e1
	mov      r3, r8                   ; 0209E464 0830a0e1
	sub      r1, r1, #0x80            ; 0209E468 801041e2
	sub      r2, r2, #0x60            ; 0209E46C 602042e2
	bl       CameraSet                ; 0209E470 ae3500eb
	add      sp, sp, #8               ; 0209E474 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0209E478 f081bde8
.loc_0209E47C:
	mov      r0, r8                   ; 0209E47C 0800a0e1
	bl       Sub_020A1EE0             ; 0209E480 960e00eb
	add      r2, sp, #4               ; 0209E484 04208de2
	add      r3, sp, #0               ; 0209E488 00308de2
	mov      r0, r8                   ; 0209E48C 0800a0e1
	mov      r1, r8                   ; 0209E490 0810a0e1
	bl       ActorGetPos              ; 0209E494 7d3400eb
	mov      r0, r8                   ; 0209E498 0800a0e1
	bl       Sub_020AB0CC             ; 0209E49C 0a3300eb
	ldr      r1, [sp, #4]             ; 0209E4A0 04109de5
	ldr      r2, [sp]                 ; 0209E4A4 00209de5
	mov      r0, r8                   ; 0209E4A8 0800a0e1
	bl       Sub_020A1F0C             ; 0209E4AC 960e00eb
	add      sp, sp, #8               ; 0209E4B0 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0209E4B4 f081bde8
	.word    0x022328F0          ; 0209E4B8


Sub_0209E4BC::
; General logic (not yet identified)
; arm at 0x0209E4BC, 0x30 bytes
; calls: Memcpy_0209E4EC
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 0209E4BC 08402de9
	ldr      r3, [r1]                 ; 0209E4C0 003091e5
	ldr      r2, [pc, #0x18]          ; 0209E4C4 18209fe5
	cmp      r3, r2                   ; 0209E4C8 020053e1
	ldrne    r0, [pc, #0x14]          ; 0209E4CC 14009f15
	popne    {r3, pc}                 ; 0209E4D0 0880bd18
	ldr      r2, [r1, #8]             ; 0209E4D4 082091e5
	add      r1, r2, r1               ; 0209E4D8 011082e0
	bl       Memcpy_0209E4EC          ; 0209E4DC 020000eb
	pop      {r3, pc}                 ; 0209E4E0 0880bde8
	.word    0x68656164          ; 0209E4E4
	.word    0x02232900          ; 0209E4E8


Memcpy_0209E4EC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0209E4EC, 0x74 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209E4EC 38402de9
	mov      r4, #0                   ; 0209E4F0 0040a0e3
	sub      r2, r4, #1               ; 0209E4F4 012044e2
	mov      r5, r1                   ; 0209E4F8 0150a0e1
	cmp      r0, r2                   ; 0209E4FC 020050e1
	bne      .loc_0209E508            ; 0209E500 0000001a
	bl       #0x223ed84               ; 0209E504 1e8206eb
.loc_0209E508:
	ldrsh    r2, [r5]                 ; 0209E508 f020d5e1
	mov      lr, #0                   ; 0209E50C 00e0a0e3
	sub      r1, lr, #1               ; 0209E510 01104ee2
	cmp      r2, r1                   ; 0209E514 010052e1
	beq      .loc_0209E558            ; 0209E518 0e00000a
	mov      r1, #6                   ; 0209E51C 0610a0e3
	mvn      r2, #0                   ; 0209E520 0020e0e3
	mov      r3, r1                   ; 0209E524 0130a0e1
.loc_0209E528:
	mul      ip, lr, r3               ; 0209E528 9e030ce0
	ldrsh    ip, [r5, ip]             ; 0209E52C fcc095e1
	cmp      r0, ip                   ; 0209E530 0c0050e1
	addeq    r0, lr, lr, lsl #1       ; 0209E534 8e008e00
	addeq    r0, r0, #1               ; 0209E538 01008002
	addeq    r4, r5, r0, lsl #1       ; 0209E53C 80408500
	beq      .loc_0209E558            ; 0209E540 0400000a
	add      lr, lr, #1               ; 0209E544 01e08ee2
	mul      ip, lr, r1               ; 0209E548 9e010ce0
	ldrsh    ip, [r5, ip]             ; 0209E54C fcc095e1
	cmp      ip, r2                   ; 0209E550 02005ce1
	bne      .loc_0209E528            ; 0209E554 f3ffff1a
.loc_0209E558:
	mov      r0, r4                   ; 0209E558 0400a0e1
	pop      {r3, r4, r5, pc}         ; 0209E55C 3880bde8


ScriptSub_0209E560::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0209E560, 0x60 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209E560 38402de9
	ldrsh    r3, [r1]                 ; 0209E564 f030d1e1
	mov      r5, #0                   ; 0209E568 0050a0e3
	sub      r2, r5, #1               ; 0209E56C 012045e2
	mov      r4, r5                   ; 0209E570 0540a0e1
	cmp      r3, r2                   ; 0209E574 020053e1
	beq      .loc_0209E5B8            ; 0209E578 0e00000a
	mov      r2, #0x12                ; 0209E57C 1220a0e3
	mvn      r3, #0                   ; 0209E580 0030e0e3
	mov      ip, r2                   ; 0209E584 02c0a0e1
.loc_0209E588:
	mul      lr, r4, ip               ; 0209E588 940c0ee0
	ldrsh    lr, [r1, lr]             ; 0209E58C fee091e1
	cmp      r0, lr                   ; 0209E590 0e0050e1
	addeq    r0, r4, r4, lsl #3       ; 0209E594 84018400
	addeq    r0, r0, #1               ; 0209E598 01008002
	addeq    r5, r1, r0, lsl #1       ; 0209E59C 80508100
	beq      .loc_0209E5B8            ; 0209E5A0 0400000a
	add      r4, r4, #1               ; 0209E5A4 014084e2
	mul      lr, r4, r2               ; 0209E5A8 94020ee0
	ldrsh    lr, [r1, lr]             ; 0209E5AC fee091e1
	cmp      lr, r3                   ; 0209E5B0 03005ee1
	bne      .loc_0209E588            ; 0209E5B4 f3ffff1a
.loc_0209E5B8:
	mov      r0, r5                   ; 0209E5B8 0500a0e1
	pop      {r3, r4, r5, pc}         ; 0209E5BC 3880bde8


ScriptOp057::
; General logic (not yet identified)
; arm at 0x0209E5C0, 0x18 bytes
; calls: ScriptSub_020A0B5C, Sub_020AE81C, ScriptSub_0209E5D8, ScriptSub_021125B8
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209E5C0 10402de9
	bl       ScriptSub_020A0B5C       ; 0209E5C4 640900eb
	bl       Sub_020AE81C             ; 0209E5C8 934000eb
	cmp      r0, #0                   ; 0209E5CC 000050e3
	ble      ScriptSub_0209E5D8       ; 0209E5D0 000000da
	bl       ScriptSub_021125B8       ; 0209E5D4 f7cf01eb


ScriptSub_0209E5D8::
; General logic (not yet identified)
; arm at 0x0209E5D8, 0x34 bytes
; calls: Sub_020ABBCC, ScriptSub_020AAF88
; called from 1 known site(s)
	.arm
	mov      r4, #0                   ; 0209E5D8 0040a0e3
	mov      r0, r4                   ; 0209E5DC 0400a0e1
	mov      r1, r4                   ; 0209E5E0 0410a0e1
	bl       Sub_020ABBCC             ; 0209E5E4 783500eb
	mov      r0, r4                   ; 0209E5E8 0400a0e1
	mov      r1, #1                   ; 0209E5EC 0110a0e3
	bl       ScriptSub_020AAF88       ; 0209E5F0 643200eb
	pop      {r4, pc}                 ; 0209E5F4 1080bde8
	.word    0xE3A00000          ; 0209E5F8
	.word    0xE59FC004          ; 0209E5FC
	.word    0xE1A01000          ; 0209E600
	.word    0xE12FFF1C          ; 0209E604
	; func pointer -> ScriptSub_020AAF88
	.word    0x020AAF88          ; 0209E608


Sub_0209E60C::
; General logic (not yet identified)
; arm at 0x0209E60C, 0x18 bytes
; calls: ScriptGetContext, ScriptReadArg
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209E60C 10402de9
	bl       ScriptGetContext         ; 0209E610 3af9ffeb
	mov      r4, r0                   ; 0209E614 0040a0e1
	bl       ScriptReadArg            ; 0209E618 29f9ffeb
	str      r0, [r4, #0xa8]          ; 0209E61C a80084e5
	pop      {r4, pc}                 ; 0209E620 1080bde8


ScriptOp056RunHandler::
; General logic (not yet identified)
; arm at 0x0209E624, 0x3C bytes
; calls: ScriptGetContext, EncounterStructInit, ScriptSub_0209CA98
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209E624 10402de9
	bl       ScriptGetContext         ; 0209E628 34f9ffeb
	mov      r4, r0                   ; 0209E62C 0040a0e1
	ldr      r0, [r4, #0xac]          ; 0209E630 ac0094e5
	cmp      r0, #0                   ; 0209E634 000050e3
	popeq    {r4, pc}                 ; 0209E638 1080bd08
	ldrsh    r0, [r4, #0xb0]          ; 0209E63C f00bd4e1
	ldrsh    r1, [r4, #0xc4]          ; 0209E640 f41cd4e1
	bl       EncounterStructInit      ; 0209E644 ee0800eb
	ldr      r1, [r4, #0xac]          ; 0209E648 ac1094e5
	mov      r0, r4                   ; 0209E64C 0400a0e1
	bl       ScriptSub_0209CA98       ; 0209E650 10f9ffeb
	mov      r0, #0                   ; 0209E654 0000a0e3
	str      r0, [r4, #0xac]          ; 0209E658 ac0084e5
	pop      {r4, pc}                 ; 0209E65C 1080bde8


ScriptOp059ObjCreate::
; General logic (not yet identified)
; arm at 0x0209E660, 0xBC bytes
; calls: ScriptGetContext, ScriptReadArg, ObjDestroy, ObjCreate
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0209E660 f84f2de9
	sub      sp, sp, #0x30            ; 0209E664 30d04de2
	bl       ScriptGetContext         ; 0209E668 24f9ffeb
	mov      r8, r0                   ; 0209E66C 0080a0e1
	bl       ScriptReadArg            ; 0209E670 13f9ffeb
	str      r0, [sp, #8]             ; 0209E674 08008de5
	bl       ScriptReadArg            ; 0209E678 11f9ffeb
	str      r0, [sp, #4]             ; 0209E67C 04008de5
	bl       ScriptReadArg            ; 0209E680 0ff9ffeb
	mov      r7, r0                   ; 0209E684 0070a0e1
	bl       ScriptReadArg            ; 0209E688 0df9ffeb
	mov      r6, r0                   ; 0209E68C 0060a0e1
	bl       ScriptReadArg            ; 0209E690 0bf9ffeb
	mov      r5, r0                   ; 0209E694 0050a0e1
	bl       ScriptReadArg            ; 0209E698 09f9ffeb
	and      sb, r0, #0xff            ; 0209E69C ff9000e2
	bl       ScriptReadArg            ; 0209E6A0 07f9ffeb
	and      sl, r0, #0xff            ; 0209E6A4 ffa000e2
	bl       ScriptReadArg            ; 0209E6A8 05f9ffeb
	mov      r4, r0                   ; 0209E6AC 0040a0e1
	bl       ScriptReadArg            ; 0209E6B0 03f9ffeb
	mov      fp, r0                   ; 0209E6B4 00b0a0e1
	bl       ScriptReadArg            ; 0209E6B8 01f9ffeb
	tst      r0, #1                   ; 0209E6BC 010010e3
	mov      r0, #0x65                ; 0209E6C0 6500a0e3
	str      r0, [sp, #0xc]           ; 0209E6C4 0c008de5
	orrne    r0, r0, #0x20000         ; 0209E6C8 02088013
	str      r7, [sp, #0x1c]          ; 0209E6CC 1c708de5
	str      r6, [sp, #0x10]          ; 0209E6D0 10608de5
	str      r5, [sp, #0x14]          ; 0209E6D4 14508de5
	strb     r4, [sp, #0x24]          ; 0209E6D8 2440cde5
	strb     fp, [sp, #0x25]          ; 0209E6DC 25b0cde5
	strne    r0, [sp, #0xc]           ; 0209E6E0 0c008d15
	ldr      r0, [r8, #0xa4]          ; 0209E6E4 a40098e5
	cmn      r0, #1                   ; 0209E6E8 010070e3
	beq      .loc_0209E6F4            ; 0209E6EC 0000000a
	bl       ObjDestroy               ; 0209E6F0 ab99ffeb
.loc_0209E6F4:
	ldr      r0, [sp, #4]             ; 0209E6F4 04009de5
	add      r4, sp, #0xc             ; 0209E6F8 0c408de2
	ldr      r1, [sp, #8]             ; 0209E6FC 08109de5
	mov      r2, sb                   ; 0209E700 0920a0e1
	mov      r3, sl                   ; 0209E704 0a30a0e1
	str      r4, [sp]                 ; 0209E708 00408de5
	bl       ObjCreate                ; 0209E70C a698ffeb
	str      r0, [r8, #0xa4]          ; 0209E710 a40088e5
	add      sp, sp, #0x30            ; 0209E714 30d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0209E718 f88fbde8


ScriptOp128ObjCreate::
; General logic (not yet identified)
; arm at 0x0209E71C, 0xD0 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_0209E4BC, ObjDestroy, ObjCreate
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0209E71C f84f2de9
	sub      sp, sp, #0x30            ; 0209E720 30d04de2
	bl       ScriptGetContext         ; 0209E724 f5f8ffeb
	mov      r7, r0                   ; 0209E728 0070a0e1
	bl       ScriptReadArg            ; 0209E72C e4f8ffeb
	mov      r8, r0                   ; 0209E730 0080a0e1
	bl       ScriptReadArg            ; 0209E734 e2f8ffeb
	str      r0, [sp, #4]             ; 0209E738 04008de5
	bl       ScriptReadArg            ; 0209E73C e0f8ffeb
	mov      r6, r0                   ; 0209E740 0060a0e1
	bl       ScriptReadArg            ; 0209E744 def8ffeb
	str      r0, [sp, #8]             ; 0209E748 08008de5
	bl       ScriptReadArg            ; 0209E74C dcf8ffeb
	and      sb, r0, #0xff            ; 0209E750 ff9000e2
	bl       ScriptReadArg            ; 0209E754 daf8ffeb
	and      sl, r0, #0xff            ; 0209E758 ffa000e2
	bl       ScriptReadArg            ; 0209E75C d8f8ffeb
	mov      r5, r0                   ; 0209E760 0050a0e1
	bl       ScriptReadArg            ; 0209E764 d6f8ffeb
	mov      r4, r0                   ; 0209E768 0040a0e1
	bl       ScriptReadArg            ; 0209E76C d4f8ffeb
	mov      fp, r0                   ; 0209E770 00b0a0e1
	ldr      r0, [sp, #8]             ; 0209E774 08009de5
	ldr      r1, [r7, #0x50]          ; 0209E778 501097e5
	mov      r2, r8                   ; 0209E77C 0820a0e1
	bl       Sub_0209E4BC             ; 0209E780 4dffffeb
	mov      r2, #0x65                ; 0209E784 6520a0e3
	str      r6, [sp, #0x1c]          ; 0209E788 1c608de5
	str      r2, [sp, #0xc]           ; 0209E78C 0c208de5
	ldrsh    r1, [r0]                 ; 0209E790 f010d0e1
	tst      fp, #1                   ; 0209E794 01001be3
	str      r1, [sp, #0x10]          ; 0209E798 10108de5
	ldrsh    r0, [r0, #2]             ; 0209E79C f200d0e1
	str      r0, [sp, #0x14]          ; 0209E7A0 14008de5
	orrne    r0, r2, #0x20000         ; 0209E7A4 02088213
	strb     r5, [sp, #0x24]          ; 0209E7A8 2450cde5
	strb     r4, [sp, #0x25]          ; 0209E7AC 2540cde5
	strne    r0, [sp, #0xc]           ; 0209E7B0 0c008d15
	ldr      r0, [r7, #0xa4]          ; 0209E7B4 a40097e5
	cmn      r0, #1                   ; 0209E7B8 010070e3
	beq      .loc_0209E7C4            ; 0209E7BC 0000000a
	bl       ObjDestroy               ; 0209E7C0 7799ffeb
.loc_0209E7C4:
	ldr      r0, [sp, #4]             ; 0209E7C4 04009de5
	add      r4, sp, #0xc             ; 0209E7C8 0c408de2
	mov      r1, r8                   ; 0209E7CC 0810a0e1
	mov      r2, sb                   ; 0209E7D0 0920a0e1
	mov      r3, sl                   ; 0209E7D4 0a30a0e1
	str      r4, [sp]                 ; 0209E7D8 00408de5
	bl       ObjCreate                ; 0209E7DC 7298ffeb
	str      r0, [r7, #0xa4]          ; 0209E7E0 a40087e5
	add      sp, sp, #0x30            ; 0209E7E4 30d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0209E7E8 f88fbde8


ScriptOp100::
; General logic (not yet identified)
; arm at 0x0209E7EC, 0x28 bytes
; calls: ScriptGetContext, ObjDestroy
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209E7EC 38402de9
	bl       ScriptGetContext         ; 0209E7F0 c2f8ffeb
	mov      r5, r0                   ; 0209E7F4 0050a0e1
	ldr      r0, [r5, #0xa4]          ; 0209E7F8 a40095e5
	mvn      r4, #0                   ; 0209E7FC 0040e0e3
	cmp      r0, r4                   ; 0209E800 040050e1
	popeq    {r3, r4, r5, pc}         ; 0209E804 3880bd08
	bl       ObjDestroy               ; 0209E808 6599ffeb
	str      r4, [r5, #0xa4]          ; 0209E80C a44085e5
	pop      {r3, r4, r5, pc}         ; 0209E810 3880bde8


ScriptOp060::
; General logic (not yet identified)
; arm at 0x0209E814, 0x38 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_02084F14
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209E814 38402de9
	bl       ScriptGetContext         ; 0209E818 b8f8ffeb
	mov      r5, r0                   ; 0209E81C 0050a0e1
	bl       ScriptReadArg            ; 0209E820 a7f8ffeb
	mov      r4, r0                   ; 0209E824 0040a0e1
	bl       ScriptReadArg            ; 0209E828 a5f8ffeb
	mov      r2, r0                   ; 0209E82C 0020a0e1
	ldr      r0, [r5, #0xa4]          ; 0209E830 a40095e5
	cmn      r0, #1                   ; 0209E834 010070e3
	popeq    {r3, r4, r5, pc}         ; 0209E838 3880bd08
	mov      r1, r4                   ; 0209E83C 0410a0e1
	mov      r3, #0                   ; 0209E840 0030a0e3
	bl       Sub_02084F14             ; 0209E844 b299ffeb
	pop      {r3, r4, r5, pc}         ; 0209E848 3880bde8


ScriptOp061::
; General logic (not yet identified)
; arm at 0x0209E84C, 0x38 bytes
; calls: ScriptGetContext, Sub_020850D8, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209E84C 10402de9
	bl       ScriptGetContext         ; 0209E850 aaf8ffeb
	mov      r4, r0                   ; 0209E854 0040a0e1
	ldr      r0, [r4, #0xa4]          ; 0209E858 a40094e5
	cmn      r0, #1                   ; 0209E85C 010070e3
	popeq    {r4, pc}                 ; 0209E860 1080bd08
	bl       Sub_020850D8             ; 0209E864 1b9affeb
	tst      r0, #0x40                ; 0209E868 400010e3
	popne    {r4, pc}                 ; 0209E86C 1080bd18
	ldr      r0, [r4, #0x54]          ; 0209E870 540094e5
	sub      r0, r0, #4               ; 0209E874 040040e2
	str      r0, [r4, #0x54]          ; 0209E878 540084e5
	bl       ScriptClearRunFlag       ; 0209E87C a3f8ffeb
	pop      {r4, pc}                 ; 0209E880 1080bde8


ScriptOp062ObjSetPosition::
; General logic (not yet identified)
; arm at 0x0209E884, 0x34 bytes
; calls: ScriptGetContext, ScriptReadArg, ObjSetPosition
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209E884 38402de9
	bl       ScriptGetContext         ; 0209E888 9cf8ffeb
	mov      r5, r0                   ; 0209E88C 0050a0e1
	bl       ScriptReadArg            ; 0209E890 8bf8ffeb
	mov      r4, r0                   ; 0209E894 0040a0e1
	bl       ScriptReadArg            ; 0209E898 89f8ffeb
	mov      r2, r0                   ; 0209E89C 0020a0e1
	ldr      r0, [r5, #0xa4]          ; 0209E8A0 a40095e5
	cmn      r0, #1                   ; 0209E8A4 010070e3
	popeq    {r3, r4, r5, pc}         ; 0209E8A8 3880bd08
	mov      r1, r4                   ; 0209E8AC 0410a0e1
	bl       ObjSetPosition           ; 0209E8B0 6b99ffeb
	pop      {r3, r4, r5, pc}         ; 0209E8B4 3880bde8


ScriptOp063::
; General logic (not yet identified)
; arm at 0x0209E8B8, 0x40 bytes, class: math
; calls: ScriptGetContext, ScriptReadArg, ScriptSub_0208511C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209E8B8 70402de9
	bl       ScriptGetContext         ; 0209E8BC 8ff8ffeb
	mov      r6, r0                   ; 0209E8C0 0060a0e1
	bl       ScriptReadArg            ; 0209E8C4 7ef8ffeb
	mov      r5, r0                   ; 0209E8C8 0050a0e1
	bl       ScriptReadArg            ; 0209E8CC 7cf8ffeb
	mov      r4, r0                   ; 0209E8D0 0040a0e1
	bl       ScriptReadArg            ; 0209E8D4 7af8ffeb
	mov      r3, r0                   ; 0209E8D8 0030a0e1
	ldr      r0, [r6, #0xa4]          ; 0209E8DC a40096e5
	cmn      r0, #1                   ; 0209E8E0 010070e3
	popeq    {r4, r5, r6, pc}         ; 0209E8E4 7080bd08
	mov      r1, r5                   ; 0209E8E8 0510a0e1
	mov      r2, r4                   ; 0209E8EC 0420a0e1
	bl       ScriptSub_0208511C       ; 0209E8F0 099affeb
	pop      {r4, r5, r6, pc}         ; 0209E8F4 7080bde8


ScriptOp065::
; General logic (not yet identified)
; arm at 0x0209E8F8, 0x38 bytes
; calls: ScriptGetContext, Sub_020850D8, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209E8F8 10402de9
	bl       ScriptGetContext         ; 0209E8FC 7ff8ffeb
	mov      r4, r0                   ; 0209E900 0040a0e1
	ldr      r0, [r4, #0xa4]          ; 0209E904 a40094e5
	cmn      r0, #1                   ; 0209E908 010070e3
	popeq    {r4, pc}                 ; 0209E90C 1080bd08
	bl       Sub_020850D8             ; 0209E910 f099ffeb
	tst      r0, #0x30                ; 0209E914 300010e3
	popeq    {r4, pc}                 ; 0209E918 1080bd08
	ldr      r0, [r4, #0x54]          ; 0209E91C 540094e5
	sub      r0, r0, #4               ; 0209E920 040040e2
	str      r0, [r4, #0x54]          ; 0209E924 540084e5
	bl       ScriptClearRunFlag       ; 0209E928 78f8ffeb
	pop      {r4, pc}                 ; 0209E92C 1080bde8


ScriptOp064::
; General logic (not yet identified)
; arm at 0x0209E930, 0x134 bytes
; calls: ScriptGetContext, ScriptReadArg, Sub_02084E94, HeapAlloc, AllocCountInc, ScriptSub_02097930, Sub_0209CB28, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209E930 70402de9
	sub      sp, sp, #0x30            ; 0209E934 30d04de2
	bl       ScriptGetContext         ; 0209E938 70f8ffeb
	mov      r4, r0                   ; 0209E93C 0040a0e1
	bl       ScriptReadArg            ; 0209E940 5ff8ffeb
	mov      r5, r0                   ; 0209E944 0050a0e1
	bl       ScriptReadArg            ; 0209E948 5df8ffeb
	lsl      r0, r0, #0x10            ; 0209E94C 0008a0e1
	asr      r0, r0, #0x10            ; 0209E950 4008a0e1
	str      r0, [sp, #0x20]          ; 0209E954 20008de5
	bl       ScriptReadArg            ; 0209E958 59f8ffeb
	lsl      r0, r0, #0x10            ; 0209E95C 0008a0e1
	asr      r0, r0, #0x10            ; 0209E960 4008a0e1
	str      r0, [sp, #0x24]          ; 0209E964 24008de5
	bl       ScriptReadArg            ; 0209E968 55f8ffeb
	lsl      r0, r0, #0x10            ; 0209E96C 0008a0e1
	asr      r0, r0, #0x10            ; 0209E970 4008a0e1
	str      r0, [sp, #0x28]          ; 0209E974 28008de5
	bl       ScriptReadArg            ; 0209E978 51f8ffeb
	lsl      r0, r0, #0x10            ; 0209E97C 0008a0e1
	asr      r0, r0, #0x10            ; 0209E980 4008a0e1
	str      r0, [sp, #0x2c]          ; 0209E984 2c008de5
	ldr      r0, [r4, #0xa4]          ; 0209E988 a40094e5
	add      r1, sp, #0x10            ; 0209E98C 10108de2
	add      r2, sp, #0x14            ; 0209E990 14208de2
	bl       Sub_02084E94             ; 0209E994 3e99ffeb
	ldr      r0, [sp, #0x10]          ; 0209E998 10009de5
	ldr      r1, [sp, #0x14]          ; 0209E99C 14109de5
	lsl      r0, r0, #0x10            ; 0209E9A0 0008a0e1
	asr      lr, r0, #0x10            ; 0209E9A4 40e8a0e1
	lsl      r0, r1, #0x10            ; 0209E9A8 0108a0e1
	asr      ip, r0, #0x10            ; 0209E9AC 40c8a0e1
	tst      r5, #0x40000000          ; 0209E9B0 010115e3
	str      lr, [sp, #0x18]          ; 0209E9B4 18e08de5
	str      ip, [sp, #0x1c]          ; 0209E9B8 1cc08de5
	bne      .loc_0209E9F0            ; 0209E9BC 0b00001a
	ldr      r3, [sp, #0x20]          ; 0209E9C0 20309de5
	ldr      r2, [sp, #0x24]          ; 0209E9C4 24209de5
	ldr      r1, [sp, #0x28]          ; 0209E9C8 28109de5
	ldr      r0, [sp, #0x2c]          ; 0209E9CC 2c009de5
	add      r3, r3, lr               ; 0209E9D0 0e3083e0
	add      r2, r2, ip               ; 0209E9D4 0c2082e0
	add      r1, r1, lr               ; 0209E9D8 0e1081e0
	add      r0, r0, ip               ; 0209E9DC 0c0080e0
	str      r3, [sp, #0x20]          ; 0209E9E0 20308de5
	str      r2, [sp, #0x24]          ; 0209E9E4 24208de5
	str      r1, [sp, #0x28]          ; 0209E9E8 28108de5
	str      r0, [sp, #0x2c]          ; 0209E9EC 2c008de5
.loc_0209E9F0:
	ldr      r0, [pc, #0x64]          ; 0209E9F0 64009fe5
	mov      r1, #0x30                ; 0209E9F4 3010a0e3
	ldr      r0, [r0]                 ; 0209E9F8 000090e5
	mov      r2, #4                   ; 0209E9FC 0420a0e3
	bl       HeapAlloc                ; 0209EA00 3127feeb
	movs     r6, r0                   ; 0209EA04 0060b0e1
	beq      .loc_0209EA10            ; 0209EA08 0000000a
	bl       AllocCountInc            ; 0209EA0C c16dffeb
.loc_0209EA10:
	str      r6, [r4, #0xc8]          ; 0209EA10 c86084e5
	sub      lr, sp, #0xc             ; 0209EA14 0ce04de2
	add      ip, sp, #0x18            ; 0209EA18 18c08de2
	mov      r4, lr                   ; 0209EA1C 0e40a0e1
	str      r6, [sp, #0xc]           ; 0209EA20 0c608de5
	ldm      ip!, {r0, r1, r2, r3}    ; 0209EA24 0f00bce8
	stm      r4!, {r0, r1, r2, r3}    ; 0209EA28 0f00a4e8
	ldm      ip, {r0, r1}             ; 0209EA2C 03009ce8
	stm      r4, {r0, r1}             ; 0209EA30 030084e8
	lsl      r0, r5, #0x10            ; 0209EA34 0508a0e1
	lsr      r0, r0, #0x10            ; 0209EA38 2008a0e1
	ldm      lr, {r1, r2, r3}         ; 0209EA3C 0e009ee8
	bl       ScriptSub_02097930       ; 0209EA40 bae3ffeb
	; func pointer
	ldr      r0, [pc, #0x14]          ; 0209EA44 14009fe5
	mov      r1, #1                   ; 0209EA48 0110a0e3
	bl       Sub_0209CB28             ; 0209EA4C 35f8ffeb
	bl       ScriptClearRunFlag       ; 0209EA50 2ef8ffeb
	add      sp, sp, #0x30            ; 0209EA54 30d08de2
	pop      {r4, r5, r6, pc}         ; 0209EA58 7080bde8
	.word    0x02173614          ; 0209EA5C
	; func pointer -> Sub_0209EA64
	.word    0x0209EA64          ; 0209EA60


Sub_0209EA64::
; General logic (not yet identified)
; arm at 0x0209EA64, 0x6C bytes
; calls: ScriptGetContext, Sub_02097A24, ObjSetPosition, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209EA64 70402de9
	bl       ScriptGetContext         ; 0209EA68 24f8ffeb
	mov      r5, r0                   ; 0209EA6C 0050a0e1
	ldr      r6, [r5, #0xc8]          ; 0209EA70 c86095e5
	mov      r0, r6                   ; 0209EA74 0600a0e1
	bl       Sub_02097A24             ; 0209EA78 e9e3ffeb
	mov      r4, r0                   ; 0209EA7C 0040a0e1
	ldr      r0, [r5, #0xa4]          ; 0209EA80 a40095e5
	ldr      r1, [r6, #0x20]          ; 0209EA84 201096e5
	ldr      r2, [r6, #0x24]          ; 0209EA88 242096e5
	bl       ObjSetPosition           ; 0209EA8C f498ffeb
	cmp      r4, #0                   ; 0209EA90 000054e3
	bne      .loc_0209EAC4            ; 0209EA94 0a00001a
	cmp      r6, #0                   ; 0209EA98 000056e3
	beq      .loc_0209EAA4            ; 0209EA9C 0000000a
	bl       AllocCountDec            ; 0209EAA0 a26dffeb
.loc_0209EAA4:
	ldr      r0, [pc, #0x20]          ; 0209EAA4 20009fe5
	mov      r1, r6                   ; 0209EAA8 0610a0e1
	ldr      r0, [r0]                 ; 0209EAAC 000090e5
	bl       HeapFree                 ; 0209EAB0 1127feeb
	mov      r0, #0                   ; 0209EAB4 0000a0e3
	str      r0, [r5, #0xc8]          ; 0209EAB8 c80085e5
	mov      r0, #1                   ; 0209EABC 0100a0e3
	pop      {r4, r5, r6, pc}         ; 0209EAC0 7080bde8
.loc_0209EAC4:
	mov      r0, #0                   ; 0209EAC4 0000a0e3
	pop      {r4, r5, r6, pc}         ; 0209EAC8 7080bde8
	.word    0x02173614          ; 0209EACC


ScriptOp066ObjFlagsSet::
; General logic (not yet identified)
; arm at 0x0209EAD0, 0x28 bytes
; calls: ScriptGetContext, ScriptReadArg, ObjFlagsSet
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209EAD0 10402de9
	bl       ScriptGetContext         ; 0209EAD4 09f8ffeb
	mov      r4, r0                   ; 0209EAD8 0040a0e1
	bl       ScriptReadArg            ; 0209EADC f8f7ffeb
	mov      r1, r0                   ; 0209EAE0 0010a0e1
	ldr      r0, [r4, #0xa4]          ; 0209EAE4 a40094e5
	cmn      r0, #1                   ; 0209EAE8 010070e3
	popeq    {r4, pc}                 ; 0209EAEC 1080bd08
	bl       ObjFlagsSet              ; 0209EAF0 6399ffeb
	pop      {r4, pc}                 ; 0209EAF4 1080bde8


ScriptOp067ObjFlagsClear::
; General logic (not yet identified)
; arm at 0x0209EAF8, 0x28 bytes
; calls: ScriptGetContext, ScriptReadArg, ObjFlagsClear
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209EAF8 10402de9
	bl       ScriptGetContext         ; 0209EAFC fff7ffeb
	mov      r4, r0                   ; 0209EB00 0040a0e1
	bl       ScriptReadArg            ; 0209EB04 eef7ffeb
	mov      r1, r0                   ; 0209EB08 0010a0e1
	ldr      r0, [r4, #0xa4]          ; 0209EB0C a40094e5
	cmn      r0, #1                   ; 0209EB10 010070e3
	popeq    {r4, pc}                 ; 0209EB14 1080bd08
	bl       ObjFlagsClear            ; 0209EB18 6399ffeb
	pop      {r4, pc}                 ; 0209EB1C 1080bde8


ScriptOp191::
; General logic (not yet identified)
; arm at 0x0209EB20, 0x44 bytes
; calls: ScriptGetContext, ScriptReadArg, TaskFindById
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209EB20 10402de9
	bl       ScriptGetContext         ; 0209EB24 f5f7ffeb
	mov      r4, r0                   ; 0209EB28 0040a0e1
	bl       ScriptReadArg            ; 0209EB2C e4f7ffeb
	ldr      r1, [r4, #0xa4]          ; 0209EB30 a41094e5
	cmn      r1, #1                   ; 0209EB34 010071e3
	addne    r0, r4, r0, lsl #2       ; 0209EB38 00018410
	ldrne    r0, [r0, #0x30]          ; 0209EB3C 30009015
	cmpne    r0, #0                   ; 0209EB40 00005013
	popeq    {r4, pc}                 ; 0209EB44 1080bd08
	bl       TaskFindById             ; 0209EB48 8369ffeb
	ldr      r1, [r4, #0xa4]          ; 0209EB4C a41094e5
	str      r1, [r0, #0xa4]          ; 0209EB50 a41080e5
	ldr      r1, [r0, #0x20]          ; 0209EB54 201090e5
	orr      r1, r1, #2               ; 0209EB58 021081e3
	str      r1, [r0, #0x20]          ; 0209EB5C 201080e5
	pop      {r4, pc}                 ; 0209EB60 1080bde8


ScriptOp068Draw::
; General logic (not yet identified)
; arm at 0x0209EB64, 0x94 bytes
; calls: ScriptReadArg, Thunk_02088128, Sub_02087A48, Sub_020881FC, GfxDrawClipped
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0209EB64 f0402de9
	sub      sp, sp, #0xc             ; 0209EB68 0cd04de2
	bl       ScriptReadArg            ; 0209EB6C d4f7ffeb
	mov      r6, r0                   ; 0209EB70 0060a0e1
	bl       ScriptReadArg            ; 0209EB74 d2f7ffeb
	mov      r5, r0                   ; 0209EB78 0050a0e1
	bl       ScriptReadArg            ; 0209EB7C d0f7ffeb
	mov      r4, r0                   ; 0209EB80 0040a0e1
	bl       ScriptReadArg            ; 0209EB84 cef7ffeb
	cmn      r4, #1                   ; 0209EB88 010074e3
	and      r7, r0, #0xff            ; 0209EB8C ff7000e2
	beq      .loc_0209EBCC            ; 0209EB90 0d00000a
	mov      r0, r4                   ; 0209EB94 0400a0e1
	bl       Thunk_02088128           ; 0209EB98 62a5ffeb
	str      r7, [sp]                 ; 0209EB9C 00708de5
	mov      r3, #0                   ; 0209EBA0 0030a0e3
	str      r3, [sp, #4]             ; 0209EBA4 04308de5
	mov      r0, r6                   ; 0209EBA8 0600a0e1
	mov      r1, r5                   ; 0209EBAC 0510a0e1
	mov      r2, r4                   ; 0209EBB0 0420a0e1
	str      r3, [sp, #8]             ; 0209EBB4 08308de5
	bl       Sub_02087A48             ; 0209EBB8 a2a3ffeb
	mov      r0, r4                   ; 0209EBBC 0400a0e1
	bl       Sub_020881FC             ; 0209EBC0 8da5ffeb
	add      sp, sp, #0xc             ; 0209EBC4 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0209EBC8 f080bde8
.loc_0209EBCC:
	mov      r0, #0x20                ; 0209EBCC 2000a0e3
	str      r0, [sp]                 ; 0209EBD0 00008de5
	mov      r2, #0                   ; 0209EBD4 0020a0e3
	str      r0, [sp, #4]             ; 0209EBD8 04008de5
	mov      r0, r6                   ; 0209EBDC 0600a0e1
	mov      r1, r5                   ; 0209EBE0 0510a0e1
	mov      r3, r2                   ; 0209EBE4 0230a0e1
	str      r2, [sp, #8]             ; 0209EBE8 08208de5
	bl       GfxDrawClipped           ; 0209EBEC 407affeb
	add      sp, sp, #0xc             ; 0209EBF0 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0209EBF4 f080bde8


ScriptOp089Draw::
; General logic (not yet identified)
; arm at 0x0209EBF8, 0xCC bytes
; calls: ScriptReadArg, Sub_02088154, Sub_02087A48, GfxDrawClipped
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0209EBF8 f8402de9
	sub      sp, sp, #0x18            ; 0209EBFC 18d04de2
	bl       ScriptReadArg            ; 0209EC00 aff7ffeb
	mov      r6, r0                   ; 0209EC04 0060a0e1
	bl       ScriptReadArg            ; 0209EC08 adf7ffeb
	mov      r5, r0                   ; 0209EC0C 0050a0e1
	bl       ScriptReadArg            ; 0209EC10 abf7ffeb
	mov      r4, r0                   ; 0209EC14 0040a0e1
	bl       ScriptReadArg            ; 0209EC18 a9f7ffeb
	and      r7, r0, #0xff            ; 0209EC1C ff7000e2
	bl       ScriptReadArg            ; 0209EC20 a7f7ffeb
	strh     r0, [sp, #0x10]          ; 0209EC24 b001cde1
	bl       ScriptReadArg            ; 0209EC28 a5f7ffeb
	strh     r0, [sp, #0x12]          ; 0209EC2C b201cde1
	bl       ScriptReadArg            ; 0209EC30 a3f7ffeb
	strh     r0, [sp, #0x14]          ; 0209EC34 b401cde1
	bl       ScriptReadArg            ; 0209EC38 a1f7ffeb
	strh     r0, [sp, #0x16]          ; 0209EC3C b601cde1
	bl       ScriptReadArg            ; 0209EC40 9ff7ffeb
	strh     r0, [sp, #0xc]           ; 0209EC44 bc00cde1
	bl       ScriptReadArg            ; 0209EC48 9df7ffeb
	strh     r0, [sp, #0xe]           ; 0209EC4C be00cde1
	cmn      r4, #1                   ; 0209EC50 010074e3
	beq      .loc_0209EC90            ; 0209EC54 0d00000a
	mov      r0, r4                   ; 0209EC58 0400a0e1
	bl       Sub_02088154             ; 0209EC5C 3ca5ffeb
	add      r0, sp, #0x10            ; 0209EC60 10008de2
	str      r7, [sp]                 ; 0209EC64 00708de5
	str      r0, [sp, #4]             ; 0209EC68 04008de5
	add      ip, sp, #0xc             ; 0209EC6C 0cc08de2
	mov      r0, r6                   ; 0209EC70 0600a0e1
	mov      r1, r5                   ; 0209EC74 0510a0e1
	mov      r2, r4                   ; 0209EC78 0420a0e1
	mov      r3, #1                   ; 0209EC7C 0130a0e3
	str      ip, [sp, #8]             ; 0209EC80 08c08de5
	bl       Sub_02087A48             ; 0209EC84 6fa3ffeb
	add      sp, sp, #0x18            ; 0209EC88 18d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0209EC8C f880bde8
.loc_0209EC90:
	ldrsh    r1, [sp, #0x14]          ; 0209EC90 f411dde1
	mov      r2, #0                   ; 0209EC94 0020a0e3
	mov      r0, r6                   ; 0209EC98 0600a0e1
	str      r1, [sp]                 ; 0209EC9C 00108de5
	ldrsh    r3, [sp, #0x16]          ; 0209ECA0 f631dde1
	mov      r1, r5                   ; 0209ECA4 0510a0e1
	str      r3, [sp, #4]             ; 0209ECA8 04308de5
	str      r2, [sp, #8]             ; 0209ECAC 08208de5
	ldrsh    r2, [sp, #0xc]           ; 0209ECB0 fc20dde1
	ldrsh    r3, [sp, #0xe]           ; 0209ECB4 fe30dde1
	bl       GfxDrawClipped           ; 0209ECB8 0d7affeb
	add      sp, sp, #0x18            ; 0209ECBC 18d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0209ECC0 f880bde8


ScriptOp107::
; General logic (not yet identified)
; arm at 0x0209ECC4, 0x10 bytes
; calls: ScriptReadArg, Thunk_02088128
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0209ECC4 08402de9
	bl       ScriptReadArg            ; 0209ECC8 7df7ffeb
	bl       Thunk_02088128           ; 0209ECCC 15a5ffeb
	pop      {r3, pc}                 ; 0209ECD0 0880bde8


ScriptOp108::
; General logic (not yet identified)
; arm at 0x0209ECD4, 0x10 bytes
; calls: ScriptReadArg, Thunk_02088148
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0209ECD4 08402de9
	bl       ScriptReadArg            ; 0209ECD8 79f7ffeb
	bl       Thunk_02088148           ; 0209ECDC 19a5ffeb
	pop      {r3, pc}                 ; 0209ECE0 0880bde8


ScriptOp069::
; General logic (not yet identified)
; arm at 0x0209ECE4, 0x74 bytes
; calls: ScriptReadArg, Sub_0208AA18, EventFlagTest, ScriptSub_020ABD58
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209ECE4 38402de9
	bl       ScriptReadArg            ; 0209ECE8 75f7ffeb
	mov      r4, #5                   ; 0209ECEC 0540a0e3
	mov      r5, r0                   ; 0209ECF0 0050a0e1
	mov      r0, r4                   ; 0209ECF4 0400a0e1
	bl       Sub_0208AA18             ; 0209ECF8 46afffeb
	rsb      r0, r4, #0x130           ; 0209ECFC 130e64e2
	bl       EventFlagTest            ; 0209ED00 f53800eb
	cmp      r0, #0                   ; 0209ED04 000050e3
	bne      .loc_0209ED30            ; 0209ED08 0800001a
	ldr      r4, [pc, #0x40]          ; 0209ED0C 40409fe5
	mov      r0, r4                   ; 0209ED10 0400a0e1
	bl       EventFlagTest            ; 0209ED14 f03800eb
	cmp      r0, #0                   ; 0209ED18 000050e3
	bne      .loc_0209ED30            ; 0209ED1C 0300001a
	add      r0, r4, #0xbc0           ; 0209ED20 2f0d84e2
	bl       EventFlagTest            ; 0209ED24 ec3800eb
	cmp      r0, #0                   ; 0209ED28 000050e3
	beq      .loc_0209ED38            ; 0209ED2C 0100000a
.loc_0209ED30:
	mov      r0, #0                   ; 0209ED30 0000a0e3
	b        .loc_0209ED3C            ; 0209ED34 000000ea
.loc_0209ED38:
	mov      r0, #1                   ; 0209ED38 0100a0e3
.loc_0209ED3C:
	cmp      r0, #0                   ; 0209ED3C 000050e3
	moveq    r5, #0                   ; 0209ED40 0050a003
	mov      r1, r5                   ; 0209ED44 0510a0e1
	mov      r0, #0                   ; 0209ED48 0000a0e3
	bl       ScriptSub_020ABD58       ; 0209ED4C 013400eb
	pop      {r3, r4, r5, pc}         ; 0209ED50 3880bde8
	.word    0x000007C7          ; 0209ED54


ScriptOp135::
; General logic (not yet identified)
; arm at 0x0209ED58, 0x30 bytes, class: filesys
; calls: ScriptReadArg, Memcpy_020B35FC, Filesys_0209CBFC, Sub_0209EE00
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0209ED58 38402de9
	bl       ScriptReadArg            ; 0209ED5C 58f7ffeb
	mov      r5, r0                   ; 0209ED60 0050a0e1
	bl       Memcpy_020B35FC          ; 0209ED64 245200eb
	mov      r4, #0x8000000           ; 0209ED68 0243a0e3
	mov      r2, r4                   ; 0209ED6C 0420a0e1
	mov      r1, #0                   ; 0209ED70 0010a0e3
	bl       Filesys_0209CBFC         ; 0209ED74 a0f7ffeb
	mov      r0, r5                   ; 0209ED78 0500a0e1
	sub      r1, r4, #0x8000001       ; 0209ED7C 421344e2
	bl       Sub_0209EE00             ; 0209ED80 1e0000eb
	pop      {r3, r4, r5, pc}         ; 0209ED84 3880bde8


ScriptOp070Warp::
; General logic (not yet identified)
; arm at 0x0209ED88, 0x78 bytes
; calls: ScriptReadArg, ScriptSub_020A0B5C, ScriptSub_020ABD14, StageDataOpen, Memcpy_020B365C, ScriptSub_0209CD5C, Sub_0209EE00, StageDataClose ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209ED88 70402de9
	bl       ScriptReadArg            ; 0209ED8C 4cf7ffeb
	mov      r6, r0                   ; 0209ED90 0060a0e1
	bl       ScriptReadArg            ; 0209ED94 4af7ffeb
	mov      r5, r0                   ; 0209ED98 0050a0e1
	bl       ScriptReadArg            ; 0209ED9C 48f7ffeb
	ldr      r4, [pc, #0x54]          ; 0209EDA0 54409fe5
	ldr      r0, [r4]                 ; 0209EDA4 000094e5
	cmp      r0, #0                   ; 0209EDA8 000050e3
	popeq    {r4, r5, r6, pc}         ; 0209EDAC 7080bd08
	bl       ScriptSub_020A0B5C       ; 0209EDB0 690700eb
	ldr      r1, [r4]                 ; 0209EDB4 001094e5
	mov      r0, #0                   ; 0209EDB8 0000a0e3
	strh     r5, [r1, #0xb2]          ; 0209EDBC b25bc1e1
	bl       ScriptSub_020ABD14       ; 0209EDC0 d33300eb
	bl       StageDataOpen            ; 0209EDC4 4b5100eb
	mov      r0, r6                   ; 0209EDC8 0600a0e1
	bl       Memcpy_020B365C          ; 0209EDCC 225200eb
	ldr      r1, [r4]                 ; 0209EDD0 001094e5
	mov      r4, r0                   ; 0209EDD4 0040a0e1
	ldr      r0, [r1, #0x14]          ; 0209EDD8 140091e5
	mov      r1, r6                   ; 0209EDDC 0610a0e1
	bl       ScriptSub_0209CD5C       ; 0209EDE0 ddf7ffeb
	mov      r0, r4                   ; 0209EDE4 0400a0e1
	mov      r1, r5                   ; 0209EDE8 0510a0e1
	bl       Sub_0209EE00             ; 0209EDEC 030000eb
	bl       StageDataClose           ; 0209EDF0 505100eb
	bl       Sub_0208BF10             ; 0209EDF4 45b4ffeb
	pop      {r4, r5, r6, pc}         ; 0209EDF8 7080bde8
	.word    0x022328F0          ; 0209EDFC


Sub_0209EE00::
; General logic (not yet identified)
; arm at 0x0209EE00, 0x70 bytes
; calls: Sub_020ADDD0, Sub_020ADDA8, Sub_020B38D4, EventFlagSet
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209EE00 70402de9
	mov      r6, r0                   ; 0209EE04 0060a0e1
	mov      r5, r1                   ; 0209EE08 0150a0e1
	cmn      r6, #1                   ; 0209EE0C 010076e3
	beq      .loc_0209EE68            ; 0209EE10 1400000a
	lsl      r0, r6, #0x10            ; 0209EE14 0608a0e1
	asr      r0, r0, #0x10            ; 0209EE18 4008a0e1
	bl       Sub_020ADDD0             ; 0209EE1C eb3b00eb
	mov      r0, r6                   ; 0209EE20 0600a0e1
	bl       Sub_020ADDA8             ; 0209EE24 df3b00eb
	ldr      r4, [pc, #0x58]          ; 0209EE28 58409fe5
	mov      r1, #0                   ; 0209EE2C 0010a0e3
	ldr      r0, [r4]                 ; 0209EE30 000094e5
	strh     r5, [r0, #0xb2]          ; 0209EE34 b25bc0e1
	ldr      r0, [r4]                 ; 0209EE38 000094e5
	strh     r6, [r0, #0xb0]          ; 0209EE3C b06bc0e1
	ldr      r0, [r4]                 ; 0209EE40 000094e5
	str      r1, [r0, #0xa8]          ; 0209EE44 a81080e5
	bl       Sub_020B38D4             ; 0209EE48 a15200eb
	ldr      r2, [r4]                 ; 0209EE4C 002094e5
	ldrsh    r1, [r2, #0xb4]          ; 0209EE50 f41bd2e1
	cmp      r1, r0                   ; 0209EE54 000051e1
	beq      .loc_0209EE68            ; 0209EE58 0200000a
	strh     r0, [r2, #0xb4]          ; 0209EE5C b40bc2e1
	mov      r0, #0x76                ; 0209EE60 7600a0e3
	bl       EventFlagSet             ; 0209EE64 7c3800eb
.loc_0209EE68:
	ldr      r4, [pc, #0x1c]          ; 0209EE68 1c409fe5
	mov      r5, #0x3e8               ; 0209EE6C fa5fa0e3


Sub_0209EE70::
; General logic (not yet identified)
; arm at 0x0209EE70, 0x20 bytes
; calls: EventFlagClear, Sub_0209EE70
; called from 1 known site(s)
	.arm
	mov      r0, r5                   ; 0209EE70 0500a0e1
	bl       EventFlagClear           ; 0209EE74 883800eb
	add      r5, r5, #1               ; 0209EE78 015085e2
	cmp      r5, r4                   ; 0209EE7C 040055e1
	ble      Sub_0209EE70             ; 0209EE80 faffffda
	pop      {r4, r5, r6, pc}         ; 0209EE84 7080bde8
	.word    0x022328F0          ; 0209EE88
	.word    0x00000407          ; 0209EE8C


Sub_0209EE90::
; General logic (not yet identified)
; arm at 0x0209EE90, 0x1C bytes
; calls: ScriptReadArg, Sub_020ABBCC
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0209EE90 10402de9
	bl       ScriptReadArg            ; 0209EE94 0af7ffeb
	mov      r4, r0                   ; 0209EE98 0040a0e1
	bl       ScriptReadArg            ; 0209EE9C 08f7ffeb
	mov      r1, r4                   ; 0209EEA0 0410a0e1
	bl       Sub_020ABBCC             ; 0209EEA4 483300eb
	pop      {r4, pc}                 ; 0209EEA8 1080bde8


ScriptOp072CameraSet::
; General logic (not yet identified)
; arm at 0x0209EEAC, 0x34 bytes
; calls: ScriptReadArg, CameraSet
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0209EEAC 70402de9
	bl       ScriptReadArg            ; 0209EEB0 03f7ffeb
	mov      r6, r0                   ; 0209EEB4 0060a0e1
	bl       ScriptReadArg            ; 0209EEB8 01f7ffeb
	mov      r5, r0                   ; 0209EEBC 0050a0e1
	bl       ScriptReadArg            ; 0209EEC0 fff6ffeb
	mov      r4, r0                   ; 0209EEC4 0040a0e1
	bl       ScriptReadArg            ; 0209EEC8 fdf6ffeb
	mov      r1, r6                   ; 0209EECC 0610a0e1
	mov      r2, r5                   ; 0209EED0 0520a0e1
	mov      r3, r4                   ; 0209EED4 0430a0e1
	bl       CameraSet                ; 0209EED8 143300eb
	pop      {r4, r5, r6, pc}         ; 0209EEDC 7080bde8


ScriptOp074CameraLookAt::
; General logic (not yet identified)
; arm at 0x0209EEE0, 0x6C bytes
; calls: ScriptReadArg, ActorGetPos, CameraSet
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0209EEE0 f8402de9
	sub      sp, sp, #8               ; 0209EEE4 08d04de2
	bl       ScriptReadArg            ; 0209EEE8 f5f6ffeb
	mov      r4, r0                   ; 0209EEEC 0040a0e1
	bl       ScriptReadArg            ; 0209EEF0 f3f6ffeb
	mov      r7, r0                   ; 0209EEF4 0070a0e1
	bl       ScriptReadArg            ; 0209EEF8 f1f6ffeb
	mov      r6, r0                   ; 0209EEFC 0060a0e1
	bl       ScriptReadArg            ; 0209EF00 eff6ffeb
	mov      r5, r0                   ; 0209EF04 0050a0e1
	bl       ScriptReadArg            ; 0209EF08 edf6ffeb
	mov      r1, r4                   ; 0209EF0C 0410a0e1
	add      r2, sp, #4               ; 0209EF10 04208de2
	add      r3, sp, #0               ; 0209EF14 00308de2
	mov      r4, r0                   ; 0209EF18 0040a0e1
	bl       ActorGetPos              ; 0209EF1C db3100eb
	ldr      lr, [sp, #4]             ; 0209EF20 04e09de5
	add      r1, r7, #0x80            ; 0209EF24 801087e2
	ldr      ip, [sp]                 ; 0209EF28 00c09de5
	add      r2, r6, #0x60            ; 0209EF2C 602086e2
	mov      r0, r4                   ; 0209EF30 0400a0e1
	mov      r3, r5                   ; 0209EF34 0530a0e1
	sub      r1, lr, r1               ; 0209EF38 01104ee0
	sub      r2, ip, r2               ; 0209EF3C 02204ce0
	bl       CameraSet                ; 0209EF40 fa3200eb
	add      sp, sp, #8               ; 0209EF44 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0209EF48 f880bde8


ScriptOp167::
; General logic (not yet identified)
; arm at 0x0209EF4C, 0x70 bytes
; calls: ScriptReadArg, ScriptGetContext, Sub_0209E4BC, CameraSet
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0209EF4C f0412de9
	bl       ScriptReadArg            ; 0209EF50 dbf6ffeb
	mov      r4, r0                   ; 0209EF54 0040a0e1
	bl       ScriptReadArg            ; 0209EF58 d9f6ffeb
	mov      r8, r0                   ; 0209EF5C 0080a0e1
	bl       ScriptReadArg            ; 0209EF60 d7f6ffeb
	mov      r7, r0                   ; 0209EF64 0070a0e1
	bl       ScriptReadArg            ; 0209EF68 d5f6ffeb
	mov      r6, r0                   ; 0209EF6C 0060a0e1
	bl       ScriptReadArg            ; 0209EF70 d3f6ffeb
	mov      r5, r0                   ; 0209EF74 0050a0e1
	bl       ScriptGetContext         ; 0209EF78 e0f6ffeb
	mov      r1, r0                   ; 0209EF7C 0010a0e1
	mov      r0, r8                   ; 0209EF80 0800a0e1
	ldr      r1, [r1, #0x50]          ; 0209EF84 501091e5
	mov      r2, r4                   ; 0209EF88 0420a0e1
	bl       Sub_0209E4BC             ; 0209EF8C 4afdffeb
	add      r1, r7, #0x80            ; 0209EF90 801087e2
	add      r2, r6, #0x60            ; 0209EF94 602086e2
	mov      r3, r5                   ; 0209EF98 0530a0e1
	mov      lr, r0                   ; 0209EF9C 00e0a0e1
	mov      r0, r4                   ; 0209EFA0 0400a0e1
	ldrsh    ip, [lr]                 ; 0209EFA4 f0c0dee1
	ldrsh    r4, [lr, #2]             ; 0209EFA8 f240dee1
	sub      r1, ip, r1               ; 0209EFAC 01104ce0
	sub      r2, r4, r2               ; 0209EFB0 022044e0
	bl       CameraSet                ; 0209EFB4 dd3200eb
	pop      {r4, r5, r6, r7, r8, pc} ; 0209EFB8 f081bde8


ScriptOp073WaitCamera::
; General logic (not yet identified)
; arm at 0x0209EFBC, 0x2C bytes
; calls: ScriptReadArg, Sub_020ABB94, ScriptGetContext, ScriptClearRunFlag
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0209EFBC 08402de9
	bl       ScriptReadArg            ; 0209EFC0 bff6ffeb
	bl       Sub_020ABB94             ; 0209EFC4 f23200eb
	cmp      r0, #0                   ; 0209EFC8 000050e3
	popeq    {r3, pc}                 ; 0209EFCC 0880bd08
	bl       ScriptGetContext         ; 0209EFD0 caf6ffeb
	ldr      r1, [r0, #0x54]          ; 0209EFD4 541090e5
	sub      r1, r1, #8               ; 0209EFD8 081041e2
	str      r1, [r0, #0x54]          ; 0209EFDC 541080e5
	bl       ScriptClearRunFlag       ; 0209EFE0 caf6ffeb
	pop      {r3, pc}                 ; 0209EFE4 0880bde8


ScriptOp075::
; General logic (not yet identified)
; arm at 0x0209EFE8, 0x54 bytes, class: math
; calls: ScriptReadArg, ScriptSub_0209F0AC
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0209EFE8 f0412de9
	sub      sp, sp, #8               ; 0209EFEC 08d04de2
	bl       ScriptReadArg            ; 0209EFF0 b3f6ffeb
	mov      r8, r0                   ; 0209EFF4 0080a0e1
	bl       ScriptReadArg            ; 0209EFF8 b1f6ffeb
	mov      r7, r0                   ; 0209EFFC 0070a0e1
	bl       ScriptReadArg            ; 0209F000 aff6ffeb
	mov      r6, r0                   ; 0209F004 0060a0e1
	bl       ScriptReadArg            ; 0209F008 adf6ffeb
	mov      r5, r0                   ; 0209F00C 0050a0e1
	bl       ScriptReadArg            ; 0209F010 abf6ffeb
	mov      r4, r0                   ; 0209F014 0040a0e1
	bl       ScriptReadArg            ; 0209F018 a9f6ffeb
	str      r5, [sp]                 ; 0209F01C 00508de5
	str      r4, [sp, #4]             ; 0209F020 04408de5
	mov      r1, r8                   ; 0209F024 0810a0e1
	mov      r2, r7                   ; 0209F028 0720a0e1
	mov      r3, r6                   ; 0209F02C 0630a0e1
	bl       ScriptSub_0209F0AC       ; 0209F030 1d0000eb
	add      sp, sp, #8               ; 0209F034 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0209F038 f081bde8


ScriptOp127ActorMoveToPart::
; General logic (not yet identified)
; arm at 0x0209F03C, 0x70 bytes, class: math
; calls: ScriptReadArg, ActorGetPos, ScriptSub_0209F0AC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0209F03C f8402de9
	sub      sp, sp, #0x10            ; 0209F040 10d04de2
	bl       ScriptReadArg            ; 0209F044 9ef6ffeb
	mov      r7, r0                   ; 0209F048 0070a0e1
	bl       ScriptReadArg            ; 0209F04C 9cf6ffeb
	mov      r6, r0                   ; 0209F050 0060a0e1
	bl       ScriptReadArg            ; 0209F054 9af6ffeb
	mov      r4, r0                   ; 0209F058 0040a0e1
	bl       ScriptReadArg            ; 0209F05C 98f6ffeb
	mov      r5, r0                   ; 0209F060 0050a0e1
	bl       ScriptReadArg            ; 0209F064 96f6ffeb
	mov      r1, r4                   ; 0209F068 0410a0e1
	add      r2, sp, #0xc             ; 0209F06C 0c208de2
	add      r3, sp, #8               ; 0209F070 08308de2
	mov      r4, r0                   ; 0209F074 0040a0e1
	bl       ActorGetPos              ; 0209F078 843100eb
	cmp      r0, #0                   ; 0209F07C 000050e3
	addeq    sp, sp, #0x10            ; 0209F080 10d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 0209F084 f880bd08
	ldr      r1, [sp, #8]             ; 0209F088 08109de5
	mov      r0, r4                   ; 0209F08C 0400a0e1
	stm      sp, {r1, r5}             ; 0209F090 22008de8
	ldr      r3, [sp, #0xc]           ; 0209F094 0c309de5
	mov      r1, r7                   ; 0209F098 0710a0e1
	mov      r2, r6                   ; 0209F09C 0620a0e1
	bl       ScriptSub_0209F0AC       ; 0209F0A0 010000eb
	add      sp, sp, #0x10            ; 0209F0A4 10d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0209F0A8 f880bde8


ScriptSub_0209F0AC::
; General logic (not yet identified)
; arm at 0x0209F0AC, 0x60 bytes, class: math
; calls: ActorExists, ScriptSub_020AB380, ScriptSub_020AB480, ActorSetPos
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0209F0AC f8402de9
	mov      r7, r0                   ; 0209F0B0 0070a0e1
	mov      r6, r1                   ; 0209F0B4 0160a0e1
	mov      r5, r2                   ; 0209F0B8 0250a0e1
	mov      r4, r3                   ; 0209F0BC 0340a0e1
	bl       ActorExists              ; 0209F0C0 9e3000eb
	cmp      r0, #0                   ; 0209F0C4 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 0209F0C8 f880bd08
	cmn      r5, #1                   ; 0209F0CC 010075e3
	mov      r0, r7                   ; 0209F0D0 0700a0e1
	mov      r1, r6                   ; 0209F0D4 0610a0e1
	beq      .loc_0209F0E8            ; 0209F0D8 0200000a
	mov      r2, r5                   ; 0209F0DC 0520a0e1
	bl       ScriptSub_020AB380       ; 0209F0E0 a63000eb
	b        .loc_0209F0EC            ; 0209F0E4 000000ea
.loc_0209F0E8:
	bl       ScriptSub_020AB480       ; 0209F0E8 e43000eb
.loc_0209F0EC:
	ldr      ip, [sp, #0x1c]          ; 0209F0EC 1cc09de5
	ldr      r3, [sp, #0x18]          ; 0209F0F0 18309de5
	mov      r0, r7                   ; 0209F0F4 0700a0e1
	mov      r1, r6                   ; 0209F0F8 0610a0e1
	mov      r2, r4                   ; 0209F0FC 0420a0e1
	str      ip, [sp]                 ; 0209F100 00c08de5
	bl       ActorSetPos              ; 0209F104 273100eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0209F108 f880bde8


ScriptOp076ActorMoveRel::
; General logic (not yet identified)
; arm at 0x0209F10C, 0xA8 bytes, class: math
; calls: ScriptReadArg, ActorExists, ScriptSub_020AB380, ScriptSub_020AB480, ActorGetPos, ActorSetPos
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 0209F10C f0432de9
	sub      sp, sp, #0xc             ; 0209F110 0cd04de2
	bl       ScriptReadArg            ; 0209F114 6af6ffeb
	mov      r6, r0                   ; 0209F118 0060a0e1
	bl       ScriptReadArg            ; 0209F11C 68f6ffeb
	mov      r5, r0                   ; 0209F120 0050a0e1
	bl       ScriptReadArg            ; 0209F124 66f6ffeb
	mov      r7, r0                   ; 0209F128 0070a0e1
	bl       ScriptReadArg            ; 0209F12C 64f6ffeb
	mov      r8, r0                   ; 0209F130 0080a0e1
	bl       ScriptReadArg            ; 0209F134 62f6ffeb
	mov      sb, r0                   ; 0209F138 0090a0e1
	bl       ScriptReadArg            ; 0209F13C 60f6ffeb
	mov      r1, r6                   ; 0209F140 0610a0e1
	mov      r4, r0                   ; 0209F144 0040a0e1
	bl       ActorExists              ; 0209F148 7c3000eb
	cmp      r0, #0                   ; 0209F14C 000050e3
	addeq    sp, sp, #0xc             ; 0209F150 0cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 0209F154 f083bd08
	cmn      r5, #1                   ; 0209F158 010075e3
	mov      r0, r4                   ; 0209F15C 0400a0e1
	mov      r1, r6                   ; 0209F160 0610a0e1
	beq      .loc_0209F174            ; 0209F164 0200000a
	mov      r2, r5                   ; 0209F168 0520a0e1
	bl       ScriptSub_020AB380       ; 0209F16C 833000eb
	b        .loc_0209F178            ; 0209F170 000000ea
.loc_0209F174:
	bl       ScriptSub_020AB480       ; 0209F174 c13000eb
.loc_0209F178:
	add      r2, sp, #8               ; 0209F178 08208de2
	add      r3, sp, #4               ; 0209F17C 04308de2
	mov      r0, r4                   ; 0209F180 0400a0e1
	mov      r1, r6                   ; 0209F184 0610a0e1
	bl       ActorGetPos              ; 0209F188 403100eb
	str      sb, [sp]                 ; 0209F18C 00908de5
	ldr      r2, [sp, #8]             ; 0209F190 08209de5
	ldr      r3, [sp, #4]             ; 0209F194 04309de5
	mov      r0, r4                   ; 0209F198 0400a0e1
	mov      r1, r6                   ; 0209F19C 0610a0e1
	add      r2, r2, r7               ; 0209F1A0 072082e0
	add      r3, r3, r8               ; 0209F1A4 083083e0
	bl       ActorSetPos              ; 0209F1A8 fe3000eb
	add      sp, sp, #0xc             ; 0209F1AC 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0209F1B0 f083bde8


ScriptOp077ActorPlace::
; General logic (not yet identified)
; arm at 0x0209F1B4, 0x70 bytes, class: math
; calls: ScriptGetContext, ScriptReadArg, Sub_0209E4BC, ScriptSub_0209F0AC
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0209F1B4 f0412de9
	sub      sp, sp, #8               ; 0209F1B8 08d04de2
	bl       ScriptGetContext         ; 0209F1BC 4ff6ffeb
	mov      r4, r0                   ; 0209F1C0 0040a0e1
	bl       ScriptReadArg            ; 0209F1C4 3ef6ffeb
	mov      r8, r0                   ; 0209F1C8 0080a0e1
	bl       ScriptReadArg            ; 0209F1CC 3cf6ffeb
	mov      r7, r0                   ; 0209F1D0 0070a0e1
	bl       ScriptReadArg            ; 0209F1D4 3af6ffeb
	mov      r6, r0                   ; 0209F1D8 0060a0e1
	bl       ScriptReadArg            ; 0209F1DC 38f6ffeb
	mov      r5, r0                   ; 0209F1E0 0050a0e1
	bl       ScriptReadArg            ; 0209F1E4 36f6ffeb
	ldr      r1, [r4, #0x50]          ; 0209F1E8 501094e5
	mov      r4, r0                   ; 0209F1EC 0040a0e1
	mov      r0, r6                   ; 0209F1F0 0600a0e1
	mov      r2, r4                   ; 0209F1F4 0420a0e1
	bl       Sub_0209E4BC             ; 0209F1F8 affcffeb
	mov      ip, r0                   ; 0209F1FC 00c0a0e1
	ldrsh    r3, [ip, #2]             ; 0209F200 f230dce1
	mov      r1, r8                   ; 0209F204 0810a0e1
	mov      r2, r7                   ; 0209F208 0720a0e1
	stm      sp, {r3, r5}             ; 0209F20C 28008de8
	ldrsh    r3, [ip]                 ; 0209F210 f030dce1
	mov      r0, r4                   ; 0209F214 0400a0e1
	bl       ScriptSub_0209F0AC       ; 0209F218 a3ffffeb
	add      sp, sp, #8               ; 0209F21C 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0209F220 f081bde8

