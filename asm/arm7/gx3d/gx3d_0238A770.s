; gx3d/gx3d_0238A770.s  0x0238A770-0x0238C0C0  (gx3d)
; 3D geometry/rendering engine setup and command submission. Categories are heuristic.

	.text


Gx3d_0238A770::
; Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
; Contains a loop
; arm at 0x0238A770, 0x66C bytes, class: gx3d
; calls: Sub_02388C7C, Sub_02388CAC, Sub_02388A3C, Sub_02388C5C, Sub_02388D08, Sub_02388D80, Sub_0238900C, Sub_02389050 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0238A770 f04f2de9
	sub      sp, sp, #0x34            ; 0238A774 34d04de2
	b        .loc_0238ADA4            ; 0238A778 890100ea
.loc_0238A77C:
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      sl, [pc, #0x644]         ; 0238A77C 44a69fe5
	ldr      r6, [sp, #0x18]          ; 0238A780 18609de5
	sub      r4, sl, #1               ; 0238A784 01404ae2
	b        .loc_0238AD88            ; 0238A788 7e0100ea
.loc_0238A78C:
	add      r5, sp, #0x1c            ; 0238A78C 1c508de2
	ldm      r6!, {r0, r1, r2, r3}    ; 0238A790 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 0238A794 0f00a5e8
	ldm      r6, {r0, r1}             ; 0238A798 030096e8
	stm      r5, {r0, r1}             ; 0238A79C 030085e8
	ldr      r0, [sp, #0x20]          ; 0238A7A0 20009de5
	cmp      r0, #0x21                ; 0238A7A4 210050e3
	bhi      .loc_0238AD84            ; 0238A7A8 7501008a
	add      r0, pc, r0, lsl #1       ; 0238A7AC 80008fe0
	ldrh     r0, [r0, #4]             ; 0238A7B0 b400d0e1
	add      pc, pc, r0               ; 0238A7B4 00f08fe0
	.word    0x00580040          ; 0238A7B8
	.word    0x007C0064          ; 0238A7BC
	.word    0x00980088          ; 0238A7C0
	.word    0x00C000A8          ; 0238A7C4
	.word    0x00FC00E8          ; 0238A7C8
	.word    0x012C0110          ; 0238A7CC
	.word    0x02040144          ; 0238A7D0
	.word    0x046003E0          ; 0238A7D4
	.word    0x02A80498          ; 0238A7D8
	.word    0x031802F0          ; 0238A7DC
	.word    0x03A00358          ; 0238A7E0
	.word    0x04D404C8          ; 0238A7E4
	.word    0x04EC04E0          ; 0238A7E8
	.word    0x05140504          ; 0238A7EC
	.word    0x05640524          ; 0238A7F0
	.word    0x05440534          ; 0238A7F4
	.word    0x05740554          ; 0238A7F8
.loc_0238A7FC:
	ldr      r0, [sp, #0x24]          ; 0238A7FC 24009de5
	ldr      r1, [sp, #0x28]          ; 0238A800 28109de5
	ldr      r2, [sp, #0x2c]          ; 0238A804 2c209de5
	ldr      r3, [sp, #0x30]          ; 0238A808 30309de5
	bl       Sub_02388C7C             ; 0238A80C 1af9ffeb
	b        .loc_0238AD84            ; 0238A810 5b0100ea
.loc_0238A814:
	ldr      r0, [sp, #0x24]          ; 0238A814 24009de5
	bl       Sub_02388CAC             ; 0238A818 23f9ffeb
	b        .loc_0238AD84            ; 0238A81C 580100ea
.loc_0238A820:
	ldr      r0, [sp, #0x24]          ; 0238A820 24009de5
	ldr      r1, [sp, #0x28]          ; 0238A824 28109de5
	ldr      r2, [sp, #0x2c]          ; 0238A828 2c209de5
	ldr      r3, [sp, #0x30]          ; 0238A82C 30309de5
	bl       Sub_02388A3C             ; 0238A830 81f8ffeb
	b        .loc_0238AD84            ; 0238A834 520100ea
.loc_0238A838:
	ldr      r0, [sp, #0x24]          ; 0238A838 24009de5
	bl       Sub_02388C5C             ; 0238A83C 06f9ffeb
	b        .loc_0238AD84            ; 0238A840 4f0100ea
.loc_0238A844:
	ldr      r0, [sp, #0x24]          ; 0238A844 24009de5
	ldr      r1, [sp, #0x28]          ; 0238A848 28109de5
	bl       Sub_02388D08             ; 0238A84C 2df9ffeb
	b        .loc_0238AD84            ; 0238A850 4b0100ea
.loc_0238A854:
	ldr      r0, [sp, #0x24]          ; 0238A854 24009de5
	ldr      r1, [sp, #0x28]          ; 0238A858 28109de5
	bl       Sub_02388D80             ; 0238A85C 47f9ffeb
	b        .loc_0238AD84            ; 0238A860 470100ea
.loc_0238A864:
	ldr      r0, [sp, #0x24]          ; 0238A864 24009de5
	ldr      r1, [sp, #0x28]          ; 0238A868 28109de5
	ldr      r2, [sp, #0x2c]          ; 0238A86C 2c209de5
	ldr      r3, [sp, #0x30]          ; 0238A870 30309de5
	bl       Sub_0238900C             ; 0238A874 e4f9ffeb
	b        .loc_0238AD84            ; 0238A878 410100ea
.loc_0238A87C:
	ldr      r1, [sp, #0x24]          ; 0238A87C 24109de5
	lsr      r0, r1, #0x18            ; 0238A880 210ca0e1
	and      r0, r0, #0xff            ; 0238A884 ff0000e2
	str      r0, [sp]                 ; 0238A888 00008de5
	bic      r0, r1, #0xff000000      ; 0238A88C ff04c1e3
	ldr      r1, [sp, #0x28]          ; 0238A890 28109de5
	ldr      r2, [sp, #0x2c]          ; 0238A894 2c209de5
	ldr      r3, [sp, #0x30]          ; 0238A898 30309de5
	bl       Sub_02389050             ; 0238A89C ebf9ffeb
	b        .loc_0238AD84            ; 0238A8A0 370100ea
.loc_0238A8A4:
	ldr      r0, [sp, #0x24]          ; 0238A8A4 24009de5
	ldr      r1, [sp, #0x28]          ; 0238A8A8 28109de5
	ldr      r2, [sp, #0x2c]          ; 0238A8AC 2c209de5
	bl       Sub_02388E48             ; 0238A8B0 64f9ffeb
	b        .loc_0238AD84            ; 0238A8B4 320100ea
.loc_0238A8B8:
	ldr      r0, [sp, #0x24]          ; 0238A8B8 24009de5
	ldr      r1, [sp, #0x28]          ; 0238A8BC 28109de5
	ldr      r2, [sp, #0x2c]          ; 0238A8C0 2c209de5
	bl       Sub_02388EB4             ; 0238A8C4 7af9ffeb
	b        .loc_0238AD84            ; 0238A8C8 2d0100ea
.loc_0238A8CC:
	ldr      r0, [sp, #0x24]          ; 0238A8CC 24009de5
	ldr      r1, [sp, #0x28]          ; 0238A8D0 28109de5
	ldr      r2, [sp, #0x2c]          ; 0238A8D4 2c209de5
	lsl      r2, r2, #0x10            ; 0238A8D8 0228a0e1
	asr      r2, r2, #0x10            ; 0238A8DC 4228a0e1
	bl       Sub_0238A464             ; 0238A8E0 dffeffeb
	b        .loc_0238AD84            ; 0238A8E4 260100ea
.loc_0238A8E8:
	ldr      r0, [sp, #0x24]          ; 0238A8E8 24009de5
	ldr      r1, [sp, #0x28]          ; 0238A8EC 28109de5
	lsl      r1, r1, #0x10            ; 0238A8F0 0118a0e1
	asr      r1, r1, #0x10            ; 0238A8F4 4118a0e1
	bl       Sub_0238A484             ; 0238A8F8 e1feffeb
	b        .loc_0238AD84            ; 0238A8FC 200100ea
.loc_0238A900:
	ldr      r7, [sp, #0x2c]          ; 0238A900 2c709de5
	ldr      r6, [sp, #0x28]          ; 0238A904 28609de5
	ldr      r5, [sp, #0x24]          ; 0238A908 24509de5
	bl       OsDisableIrq             ; 0238A90C b3efffeb
	mov      r8, r0                   ; 0238A910 0080a0e1
	mov      r2, #0                   ; 0238A914 0020a0e3
	b        .loc_0238A93C            ; 0238A918 070000ea
.loc_0238A91C:
	tst      r5, #1                   ; 0238A91C 010015e3
	lslne    r0, r2, #4               ; 0238A920 0202a011
	addne    r0, r0, #0x4000000       ; 0238A924 01038012
	ldrbne   r1, [r0, #0x403]         ; 0238A928 0314d015
	add      r2, r2, #1               ; 0238A92C 012082e2
	orrne    r1, r1, #0x80            ; 0238A930 80108113
	strbne   r1, [r0, #0x403]         ; 0238A934 0314c015
	lsr      r5, r5, #1               ; 0238A938 a550a0e1
.loc_0238A93C:
	cmp      r2, #0x10                ; 0238A93C 100052e3
	bge      .loc_0238A94C            ; 0238A940 010000aa
	cmp      r5, #0                   ; 0238A944 000055e3
	bne      .loc_0238A91C            ; 0238A948 f3ffff1a
.loc_0238A94C:
	tst      r6, #1                   ; 0238A94C 010016e3
	beq      .loc_0238A978            ; 0238A950 0800000a
	tst      r6, #2                   ; 0238A954 020016e3
	ldrhne   r1, [r4]                 ; 0238A958 b010d411
	orrne    r0, r1, #0x80            ; 0238A95C 80008113
	orrne    r0, r0, #0x8000          ; 0238A960 02098013
	strhne   r0, [r4]                 ; 0238A964 b000c411
	ldrbeq   r0, [r4]                 ; 0238A968 0000d405
	orreq    r0, r0, #0x80            ; 0238A96C 80008003
	strbeq   r0, [r4]                 ; 0238A970 0000c405
	b        .loc_0238A988            ; 0238A974 030000ea
.loc_0238A978:
	tst      r6, #2                   ; 0238A978 020016e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldrbne   r0, [sl]                 ; 0238A97C 0000da15
	orrne    r0, r0, #0x80            ; 0238A980 80008013
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	strbne   r0, [sl]                 ; 0238A984 0000ca15
.loc_0238A988:
	mov      r5, #0                   ; 0238A988 0050a0e3
	b        .loc_0238A9A8            ; 0238A98C 050000ea
.loc_0238A990:
	tst      r7, #1                   ; 0238A990 010017e3
	beq      .loc_0238A9A0            ; 0238A994 0100000a
	mov      r0, r5                   ; 0238A998 0500a0e1
	bl       Timer_0238A5B8           ; 0238A99C 05ffffeb
.loc_0238A9A0:
	add      r5, r5, #1               ; 0238A9A0 015085e2
	lsr      r7, r7, #1               ; 0238A9A4 a770a0e1
.loc_0238A9A8:
	cmp      r5, #8                   ; 0238A9A8 080055e3
	bge      .loc_0238A9B8            ; 0238A9AC 010000aa
	cmp      r7, #0                   ; 0238A9B0 000057e3
	bne      .loc_0238A990            ; 0238A9B4 f5ffff1a
.loc_0238A9B8:
	mov      r0, r8                   ; 0238A9B8 0800a0e1
	b        .loc_0238AA58            ; 0238A9BC 250000ea
.loc_0238A9C0:
	ldr      sb, [sp, #0x30]          ; 0238A9C0 30909de5
	ldr      r7, [sp, #0x2c]          ; 0238A9C4 2c709de5
	ldr      r6, [sp, #0x28]          ; 0238A9C8 28609de5
	ldr      r5, [sp, #0x24]          ; 0238A9CC 24509de5
	bl       OsDisableIrq             ; 0238A9D0 82efffeb
	mov      fp, r0                   ; 0238A9D4 00b0a0e1
	mov      r8, #0                   ; 0238A9D8 0080a0e3
	b        .loc_0238A9F8            ; 0238A9DC 050000ea
.loc_0238A9E0:
	tst      r7, #1                   ; 0238A9E0 010017e3
	beq      .loc_0238A9F0            ; 0238A9E4 0100000a
	mov      r0, r8                   ; 0238A9E8 0800a0e1
	bl       Timer_0238A66C           ; 0238A9EC 1effffeb
.loc_0238A9F0:
	add      r8, r8, #1               ; 0238A9F0 018088e2
	lsr      r7, r7, #1               ; 0238A9F4 a770a0e1
.loc_0238A9F8:
	cmp      r8, #8                   ; 0238A9F8 080058e3
	bge      .loc_0238AA08            ; 0238A9FC 010000aa
	cmp      r7, #0                   ; 0238AA00 000057e3
	bne      .loc_0238A9E0            ; 0238AA04 f5ffff1a
.loc_0238AA08:
	mov      r7, #0                   ; 0238AA08 0070a0e3
	b        .loc_0238AA2C            ; 0238AA0C 060000ea
.loc_0238AA10:
	tst      r5, #1                   ; 0238AA10 010015e3
	beq      .loc_0238AA24            ; 0238AA14 0200000a
	mov      r0, r7                   ; 0238AA18 0700a0e1
	mov      r1, sb                   ; 0238AA1C 0910a0e1
	bl       Sub_02387430             ; 0238AA20 82f2ffeb
.loc_0238AA24:
	add      r7, r7, #1               ; 0238AA24 017087e2
	lsr      r5, r5, #1               ; 0238AA28 a550a0e1
.loc_0238AA2C:
	cmp      r7, #0x10                ; 0238AA2C 100057e3
	bge      .loc_0238AA3C            ; 0238AA30 010000aa
	cmp      r5, #0                   ; 0238AA34 000055e3
	bne      .loc_0238AA10            ; 0238AA38 f4ffff1a
.loc_0238AA3C:
	tst      r6, #1                   ; 0238AA3C 010016e3
	movne    r0, #0                   ; 0238AA40 0000a013
	strbne   r0, [r4]                 ; 0238AA44 0000c415
	tst      r6, #2                   ; 0238AA48 020016e3
	movne    r0, #0                   ; 0238AA4C 0000a013
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	strbne   r0, [sl]                 ; 0238AA50 0000ca15
	mov      r0, fp                   ; 0238AA54 0b00a0e1
.loc_0238AA58:
	bl       OsRestoreIrq             ; 0238AA58 65efffeb
	bl       Sub_0238A4A0             ; 0238AA5C 8ffeffeb
	b        .loc_0238AD84            ; 0238AA60 c70000ea
.loc_0238AA64:
	ldr      r1, [sp, #0x2c]          ; 0238AA64 2c109de5
	lsr      r0, r1, #0x1d            ; 0238AA68 a10ea0e1
	and      r0, r0, #1               ; 0238AA6C 010000e2
	str      r0, [sp]                 ; 0238AA70 00008de5
	lsr      r0, r1, #0x1c            ; 0238AA74 210ea0e1
	and      r0, r0, #1               ; 0238AA78 010000e2
	str      r0, [sp, #4]             ; 0238AA7C 04008de5
	lsr      r0, r1, #0x1b            ; 0238AA80 a10da0e1
	and      r0, r0, #1               ; 0238AA84 010000e2
	str      r0, [sp, #8]             ; 0238AA88 08008de5
	lsr      r0, r1, #0x1f            ; 0238AA8C a10fa0e1
	and      r0, r0, #1               ; 0238AA90 010000e2
	lsr      r1, r1, #0x1e            ; 0238AA94 211fa0e1
	and      r1, r1, #1               ; 0238AA98 011001e2
	ldr      r2, [sp, #0x24]          ; 0238AA9C 24209de5
	ldr      r3, [sp, #0x28]          ; 0238AAA0 28309de5
	bl       Sub_02387AD4             ; 0238AAA4 0af4ffeb
	b        .loc_0238AD84            ; 0238AAA8 b50000ea
.loc_0238AAAC:
	ldr      r0, [sp, #0x30]          ; 0238AAAC 30009de5
	mov      r2, #0                   ; 0238AAB0 0020a0e3
	str      r0, [sp, #4]             ; 0238AAB4 04008de5
	ldr      r3, [sp, #0x2c]          ; 0238AAB8 2c309de5
	mov      r0, #0                   ; 0238AABC 0000a0e3
	str      r0, [sp]                 ; 0238AAC0 00008de5
	ldr      r0, [sp, #0x24]          ; 0238AAC4 24009de5
	ldr      r1, [sp, #0x28]          ; 0238AAC8 28109de5
	bl       Timer_0238A554           ; 0238AACC a0feffeb
	b        .loc_0238AD84            ; 0238AAD0 ab0000ea
.loc_0238AAD4:
	ldr      r6, [sp, #0x28]          ; 0238AAD4 28609de5
	ldr      r5, [sp, #0x24]          ; 0238AAD8 24509de5
	mov      r7, #0                   ; 0238AADC 0070a0e3
	b        .loc_0238AB00            ; 0238AAE0 060000ea
.loc_0238AAE4:
	tst      r5, #1                   ; 0238AAE4 010015e3
	beq      .loc_0238AAF8            ; 0238AAE8 0200000a
	mov      r0, r7                   ; 0238AAEC 0700a0e1
	mov      r1, r6                   ; 0238AAF0 0610a0e1
	bl       Sub_023874D0             ; 0238AAF4 75f2ffeb
.loc_0238AAF8:
	add      r7, r7, #1               ; 0238AAF8 017087e2
	lsr      r5, r5, #1               ; 0238AAFC a550a0e1
.loc_0238AB00:
	cmp      r7, #0x10                ; 0238AB00 100057e3
	bge      .loc_0238AD84            ; 0238AB04 9e0000aa
	cmp      r5, #0                   ; 0238AB08 000055e3
	bne      .loc_0238AAE4            ; 0238AB0C f4ffff1a
	b        .loc_0238AD84            ; 0238AB10 9b0000ea
.loc_0238AB14:
	ldr      r7, [sp, #0x2c]          ; 0238AB14 2c709de5
	ldr      r6, [sp, #0x28]          ; 0238AB18 28609de5
	ldr      r5, [sp, #0x24]          ; 0238AB1C 24509de5
	mov      r8, #0                   ; 0238AB20 0080a0e3
	b        .loc_0238AB48            ; 0238AB24 070000ea
.loc_0238AB28:
	tst      r5, #1                   ; 0238AB28 010015e3
	beq      .loc_0238AB40            ; 0238AB2C 0300000a
	mov      r0, r8                   ; 0238AB30 0800a0e1
	mov      r1, r6                   ; 0238AB34 0610a0e1
	mov      r2, r7                   ; 0238AB38 0720a0e1
	bl       Sub_02387458             ; 0238AB3C 45f2ffeb
.loc_0238AB40:
	add      r8, r8, #1               ; 0238AB40 018088e2
	lsr      r5, r5, #1               ; 0238AB44 a550a0e1
.loc_0238AB48:
	cmp      r8, #0x10                ; 0238AB48 100058e3
	bge      .loc_0238AD84            ; 0238AB4C 8c0000aa
	cmp      r5, #0                   ; 0238AB50 000055e3
	bne      .loc_0238AB28            ; 0238AB54 f3ffff1a
	b        .loc_0238AD84            ; 0238AB58 890000ea
.loc_0238AB5C:
	ldr      r6, [sp, #0x28]          ; 0238AB5C 28609de5
	ldr      r5, [sp, #0x24]          ; 0238AB60 24509de5
	mov      r7, #0                   ; 0238AB64 0070a0e3
	b        .loc_0238AB88            ; 0238AB68 060000ea
.loc_0238AB6C:
	tst      r5, #1                   ; 0238AB6C 010015e3
	beq      .loc_0238AB80            ; 0238AB70 0200000a
	mov      r0, r7                   ; 0238AB74 0700a0e1
	mov      r1, r6                   ; 0238AB78 0610a0e1
	bl       Sub_023874E8             ; 0238AB7C 59f2ffeb
.loc_0238AB80:
	add      r7, r7, #1               ; 0238AB80 017087e2
	lsr      r5, r5, #1               ; 0238AB84 a550a0e1
.loc_0238AB88:
	cmp      r7, #0x10                ; 0238AB88 100057e3
	bge      .loc_0238AD84            ; 0238AB8C 7c0000aa
	cmp      r5, #0                   ; 0238AB90 000055e3
	bne      .loc_0238AB6C            ; 0238AB94 f4ffff1a
	b        .loc_0238AD84            ; 0238AB98 790000ea
.loc_0238AB9C:
	ldr      r3, [sp, #0x30]          ; 0238AB9C 30309de5
	ldr      r0, [sp, #0x24]          ; 0238ABA0 24009de5
	lsl      r1, r3, #0x10            ; 0238ABA4 0318a0e1
	ldr      r2, [sp, #0x2c]          ; 0238ABA8 2c209de5
	lsr      r1, r1, #0x10            ; 0238ABAC 2118a0e1
	str      r1, [sp]                 ; 0238ABB0 00108de5
	ldr      r1, [pc, #0x210]         ; 0238ABB4 10129fe5
	and      r1, r2, r1               ; 0238ABB8 011002e0
	str      r1, [sp, #4]             ; 0238ABBC 04108de5
	lsr      r1, r2, #0x18            ; 0238ABC0 221ca0e1
	and      r1, r1, #0x7f            ; 0238ABC4 7f1001e2
	str      r1, [sp, #8]             ; 0238ABC8 08108de5
	lsr      r1, r2, #0x16            ; 0238ABCC 221ba0e1
	and      r1, r1, #3               ; 0238ABD0 031001e2
	str      r1, [sp, #0xc]           ; 0238ABD4 0c108de5
	lsr      r1, r0, #0x10            ; 0238ABD8 2018a0e1
	lsl      r1, r1, #0x10            ; 0238ABDC 0118a0e1
	lsr      r1, r1, #0x10            ; 0238ABE0 2118a0e1
	str      r1, [sp, #0x10]          ; 0238ABE4 10108de5
	lsr      r1, r3, #0x10            ; 0238ABE8 2318a0e1
	lsr      r2, r3, #0x18            ; 0238ABEC 232ca0e1
	and      r1, r1, #0x7f            ; 0238ABF0 7f1001e2
	str      r1, [sp, #0x14]          ; 0238ABF4 14108de5
	ldr      r1, [sp, #0x28]          ; 0238ABF8 28109de5
	lsl      r0, r0, #0x10            ; 0238ABFC 0008a0e1
	lsr      r3, r3, #0x1a            ; 0238AC00 233da0e1
	lsr      r0, r0, #0x10            ; 0238AC04 2008a0e1
	bic      r1, r1, #0xf8000000      ; 0238AC08 3e13c1e3
	and      r2, r2, #3               ; 0238AC0C 032002e2
	and      r3, r3, #3               ; 0238AC10 033003e2
	bl       Sub_02387214             ; 0238AC14 7ef1ffeb
	b        .loc_0238AD84            ; 0238AC18 590000ea
.loc_0238AC1C:
	ldr      r1, [sp, #0x2c]          ; 0238AC1C 2c109de5
	ldr      r3, [sp, #0x28]          ; 0238AC20 28309de5
	lsl      r0, r1, #8               ; 0238AC24 0104a0e1
	lsr      r0, r0, #0x10            ; 0238AC28 2008a0e1
	str      r0, [sp]                 ; 0238AC2C 00008de5
	and      r0, r1, #0x7f            ; 0238AC30 7f0001e2
	str      r0, [sp, #4]             ; 0238AC34 04008de5
	ldr      r0, [sp, #0x24]          ; 0238AC38 24009de5
	ldr      r1, [sp, #0x30]          ; 0238AC3C 30109de5
	and      r2, r3, #0x7f            ; 0238AC40 7f2003e2
	lsr      r3, r3, #8               ; 0238AC44 2334a0e1
	and      r3, r3, #3               ; 0238AC48 033003e2
	bl       Sub_023872E0             ; 0238AC4C a3f1ffeb
	b        .loc_0238AD84            ; 0238AC50 4b0000ea
.loc_0238AC54:
	ldr      r1, [sp, #0x2c]          ; 0238AC54 2c109de5
	ldr      r2, [sp, #0x28]          ; 0238AC58 28209de5
	and      r0, r1, #0x7f            ; 0238AC5C 7f0001e2
	str      r0, [sp]                 ; 0238AC60 00008de5
	lsl      r0, r1, #8               ; 0238AC64 0104a0e1
	lsr      r3, r0, #0x10            ; 0238AC68 2038a0e1
	ldr      r0, [sp, #0x24]          ; 0238AC6C 24009de5
	and      r1, r2, #0x7f            ; 0238AC70 7f1002e2
	lsr      r2, r2, #8               ; 0238AC74 2224a0e1
	and      r2, r2, #3               ; 0238AC78 032002e2
	bl       Sub_0238738C             ; 0238AC7C c2f1ffeb
	b        .loc_0238AD84            ; 0238AC80 3f0000ea
.loc_0238AC84:
	ldr      r0, [sp, #0x24]          ; 0238AC84 24009de5
	bl       Sub_023875F0             ; 0238AC88 58f2ffeb
	b        .loc_0238AD84            ; 0238AC8C 3c0000ea
.loc_0238AC90:
	ldr      r0, [sp, #0x24]          ; 0238AC90 24009de5
	bl       Thunk_023871CC           ; 0238AC94 4cf1ffeb
	b        .loc_0238AD84            ; 0238AC98 390000ea
.loc_0238AC9C:
	ldr      r0, [sp, #0x24]          ; 0238AC9C 24009de5
	bl       Memcpy_0238757C          ; 0238ACA0 35f2ffeb
	b        .loc_0238AD84            ; 0238ACA4 360000ea
.loc_0238ACA8:
	ldr      r0, [sp, #0x24]          ; 0238ACA8 24009de5
	ldr      r1, [sp, #0x28]          ; 0238ACAC 28109de5
	ldr      r2, [sp, #0x2c]          ; 0238ACB0 2c209de5
	ldr      r3, [sp, #0x30]          ; 0238ACB4 30309de5
	bl       Gx3d_023871DC            ; 0238ACB8 47f1ffeb
	b        .loc_0238AD84            ; 0238ACBC 300000ea
.loc_0238ACC0:
	ldr      r0, [sp, #0x24]          ; 0238ACC0 24009de5
	ldr      r1, [sp, #0x28]          ; 0238ACC4 28109de5
	bl       Sub_02388574             ; 0238ACC8 29f6ffeb
	b        .loc_0238AD84            ; 0238ACCC 2c0000ea
.loc_0238ACD0:
	ldr      r0, [sp, #0x24]          ; 0238ACD0 24009de5
	ldr      r1, [sp, #0x28]          ; 0238ACD4 28109de5
	bl       Sub_02388648             ; 0238ACD8 5af6ffeb
	b        .loc_0238AD84            ; 0238ACDC 280000ea
.loc_0238ACE0:
	ldr      r0, [sp, #0x24]          ; 0238ACE0 24009de5
	ldr      r1, [sp, #0x28]          ; 0238ACE4 28109de5
	bl       Sub_023884C4             ; 0238ACE8 f5f5ffeb
	b        .loc_0238AD84            ; 0238ACEC 240000ea
.loc_0238ACF0:
	ldr      r0, [sp, #0x24]          ; 0238ACF0 24009de5
	ldr      r1, [sp, #0x28]          ; 0238ACF4 28109de5
	bl       Sub_02388F24             ; 0238ACF8 89f8ffeb
	b        .loc_0238AD84            ; 0238ACFC 200000ea
.loc_0238AD00:
	ldr      r0, [sp, #0x24]          ; 0238AD00 24009de5
	ldr      r1, [sp, #0x28]          ; 0238AD04 28109de5
	bl       Sub_02388FB0             ; 0238AD08 a8f8ffeb
	b        .loc_0238AD84            ; 0238AD0C 1c0000ea
.loc_0238AD10:
	ldr      r0, [sp, #0x24]          ; 0238AD10 24009de5
	ldr      r1, [sp, #0x28]          ; 0238AD14 28109de5
	bl       Sub_02388698             ; 0238AD18 5ef6ffeb
	b        .loc_0238AD84            ; 0238AD1C 180000ea
.loc_0238AD20:
	ldr      r1, [sp, #0x24]          ; 0238AD20 24109de5
	ldr      r0, [pc, #0xa4]          ; 0238AD24 a4009fe5
	str      r1, [r0]                 ; 0238AD28 001080e5
	b        .loc_0238AD84            ; 0238AD2C 140000ea
.loc_0238AD30:
	ldr      r5, [sp, #0x24]          ; 0238AD30 24509de5
	ldr      r0, [pc, #0x98]          ; 0238AD34 98009fe5
	mov      r1, r5                   ; 0238AD38 0510a0e1
	mov      r2, #0x1180              ; 0238AD3C 462da0e3
	bl       Memcpy_02386A64          ; 0238AD40 47efffeb
	ldr      r0, [pc, #0x88]          ; 0238AD44 88009fe5
	add      r1, r5, #0x1000          ; 0238AD48 011a85e2
	str      r0, [r1, #0x1c0]         ; 0238AD4C c00181e5
	mov      r6, #0                   ; 0238AD50 0060a0e3
.loc_0238AD54:
	mov      r0, r6                   ; 0238AD54 0600a0e1
	bl       Sub_023875E0             ; 0238AD58 20f2ffeb
	add      r1, r5, r6, lsl #2       ; 0238AD5C 061185e0
	add      r1, r1, #0x1000          ; 0238AD60 011a81e2
	str      r0, [r1, #0x180]         ; 0238AD64 800181e5
	add      r6, r6, #1               ; 0238AD68 016086e2
	cmp      r6, #0x10                ; 0238AD6C 100056e3
	blt      .loc_0238AD54            ; 0238AD70 f7ffffba
	mov      r0, #0                   ; 0238AD74 0000a0e3
	bl       Sub_0238867C             ; 0238AD78 3ff6ffeb
	add      r1, r5, #0x1000          ; 0238AD7C 011a85e2
	str      r0, [r1, #0x1c4]         ; 0238AD80 c40181e5
.loc_0238AD84:
	ldr      r6, [sp, #0x1c]          ; 0238AD84 1c609de5
.loc_0238AD88:
	cmp      r6, #0                   ; 0238AD88 000056e3
	bne      .loc_0238A78C            ; 0238AD8C 7efeff1a
	ldr      r0, [pc, #0x38]          ; 0238AD90 38009fe5
	ldr      r1, [r0]                 ; 0238AD94 001090e5
	ldr      r0, [r1]                 ; 0238AD98 000091e5
	add      r0, r0, #1               ; 0238AD9C 010080e2
	str      r0, [r1]                 ; 0238ADA0 000081e5
.loc_0238ADA4:
	ldr      r0, [pc, #0x2c]          ; 0238ADA4 2c009fe5
	add      r1, sp, #0x18            ; 0238ADA8 18108de2
	mov      r2, #0                   ; 0238ADAC 0020a0e3
	bl       Sub_02384FA0             ; 0238ADB0 7ae8ffeb
	cmp      r0, #0                   ; 0238ADB4 000050e3
	bne      .loc_0238A77C            ; 0238ADB8 6ffeff1a
	add      sp, sp, #0x34            ; 0238ADBC 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0238ADC0 f04fbde8
	bx       lr                       ; 0238ADC4 1eff2fe1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x04000509          ; 0238ADC8
	.word    0x003FFFFF          ; 0238ADCC
	.word    0x03808538          ; 0238ADD0
	.word    0x0380853C          ; 0238ADD4
	.word    0x038096BC          ; 0238ADD8


Sub_0238ADDC::
; General logic (not yet identified)
; arm at 0x0238ADDC, 0x4C bytes
; calls: OsDisableIrq, Sub_02384F14, Sub_023879B0, OsRestoreIrq
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0238ADDC 38402de9
	mov      r5, r1                   ; 0238ADE0 0150a0e1
	bl       OsDisableIrq             ; 0238ADE4 7deeffeb
	mov      r4, r0                   ; 0238ADE8 0040a0e1
	cmp      r5, #0x2000000           ; 0238ADEC 020455e3
	blo      .loc_0238AE08            ; 0238ADF0 0400003a
	ldr      r0, [pc, #0x28]          ; 0238ADF4 28009fe5
	mov      r1, r5                   ; 0238ADF8 0510a0e1
	mov      r2, #0                   ; 0238ADFC 0020a0e3
	bl       Sub_02384F14             ; 0238AE00 43e8ffeb
	b        .loc_0238AE14            ; 0238AE04 020000ea
.loc_0238AE08:
	cmp      r5, #0                   ; 0238AE08 000055e3
	bne      .loc_0238AE14            ; 0238AE0C 0000001a
	bl       Sub_023879B0             ; 0238AE10 e6f2ffeb
.loc_0238AE14:
	mov      r0, r4                   ; 0238AE14 0400a0e1
	bl       OsRestoreIrq             ; 0238AE18 75eeffeb
	pop      {r3, r4, r5, lr}         ; 0238AE1C 3840bde8
	bx       lr                       ; 0238AE20 1eff2fe1
	.word    0x038096BC          ; 0238AE24


Arm7Sub_0238AE28::
; Uses multiply instructions
; Contains a loop
; arm at 0x0238AE28, 0x11C bytes
; calls: Arm7Sub_0238C8BC, Arm7Sub_0238BD18, Arm7Sub_0238D324, Arm7Sub_0238B2F4, Thunk_02386D70, Sub_02386E58, Sub_02384EEC, Arm7Sub_02386AC8 ...
; called from 1 known site(s)
	.arm
	push     {r1, r2, r3, r4, r5, r6, r7, r8, sb, lr} ; 0238AE28 fe432de9
	ldr      r1, [pc, #0xf0]          ; 0238AE2C f0109fe5
	mov      r6, r0                   ; 0238AE30 0060a0e1
	ldrh     r0, [r1]                 ; 0238AE34 b000d1e1
	cmp      r0, #0                   ; 0238AE38 000050e3
	bne      .loc_0238AF1C            ; 0238AE3C 3600001a
	ldr      r0, [pc, #0xe0]          ; 0238AE40 e0009fe5
	mov      r5, #0                   ; 0238AE44 0050a0e3
	str      r5, [r0]                 ; 0238AE48 005080e5
	mov      r3, #1                   ; 0238AE4C 0130a0e3
	mov      r2, #5                   ; 0238AE50 0520a0e3
	strh     r3, [r1]                 ; 0238AE54 b030c1e1
	str      r2, [r0, #4]             ; 0238AE58 042080e5
	bl       Arm7Sub_0238C8BC         ; 0238AE5C 960600eb
	bl       Arm7Sub_0238BD18         ; 0238AE60 ac0300eb
	bl       Arm7Sub_0238D324         ; 0238AE64 2e0900eb
	bl       Arm7Sub_0238B2F4         ; 0238AE68 210100eb
	bl       Thunk_02386D70           ; 0238AE6C bfefffeb
	mov      r0, #6                   ; 0238AE70 0600a0e3
	ldr      r4, [pc, #0xb0]          ; 0238AE74 b0409fe5
	mov      r1, r4                   ; 0238AE78 0410a0e1
	bl       Sub_02386E58             ; 0238AE7C f5efffeb
	mov      r0, #9                   ; 0238AE80 0900a0e3
	mov      r1, r4                   ; 0238AE84 0410a0e1
	bl       Sub_02386E58             ; 0238AE88 f2efffeb
	mov      r0, #8                   ; 0238AE8C 0800a0e3
	mov      r1, r4                   ; 0238AE90 0410a0e1
	bl       Sub_02386E58             ; 0238AE94 efefffeb
	mov      r1, r4                   ; 0238AE98 0410a0e1
	mov      r0, #4                   ; 0238AE9C 0400a0e3
	bl       Sub_02386E58             ; 0238AEA0 ecefffeb
	ldr      r0, [pc, #0x84]          ; 0238AEA4 84009fe5
	ldr      r1, [pc, #0x84]          ; 0238AEA8 84109fe5
	mov      r2, #0x10                ; 0238AEAC 1020a0e3
	bl       Sub_02384EEC             ; 0238AEB0 0de8ffeb
	ldr      sb, [pc, #0x7c]          ; 0238AEB4 7c909fe5
	mov      r8, #0x18                ; 0238AEB8 1880a0e3
	mov      r4, r5                   ; 0238AEBC 0540a0e1
	mov      r7, r8                   ; 0238AEC0 0870a0e1
.loc_0238AEC4:
	mla      r0, r5, r7, sb           ; 0238AEC4 959720e0
	mov      r1, r4                   ; 0238AEC8 0410a0e1
	mov      r2, r8                   ; 0238AECC 0820a0e1
	bl       Arm7Sub_02386AC8         ; 0238AED0 fceeffeb
	add      r5, r5, #1               ; 0238AED4 015085e2
	cmp      r5, #0x10                ; 0238AED8 100055e3
	blt      .loc_0238AEC4            ; 0238AEDC f8ffffba
	ldr      r0, [pc, #0x40]          ; 0238AEE0 40009fe5
	ldr      r5, [pc, #0x50]          ; 0238AEE4 50509fe5
	str      r4, [r0, #0x48c]         ; 0238AEE8 8c4480e5
	str      r4, [r0, #0x494]         ; 0238AEEC 944480e5
	str      r4, [r0, #0x490]         ; 0238AEF0 904480e5
	mov      r0, #0x200               ; 0238AEF4 020ca0e3
	str      r0, [sp]                 ; 0238AEF8 00008de5
	ldr      r1, [pc, #0x3c]          ; 0238AEFC 3c109fe5
	ldr      r3, [pc, #0x28]          ; 0238AF00 28309fe5
	mov      r0, r5                   ; 0238AF04 0500a0e1
	mov      r2, r4                   ; 0238AF08 0420a0e1
	str      r6, [sp, #4]             ; 0238AF0C 04608de5
	bl       Sub_023848B4             ; 0238AF10 67e6ffeb
	mov      r0, r5                   ; 0238AF14 0500a0e1
	bl       Sub_02384BB0             ; 0238AF18 24e7ffeb
.loc_0238AF1C:
	pop      {r1, r2, r3, r4, r5, r6, r7, r8, sb, lr} ; 0238AF1C fe43bde8
	bx       lr                       ; 0238AF20 1eff2fe1
	.word    0x038096FC          ; 0238AF24
	.word    0x03809700          ; 0238AF28
	.word    0x03802FAC          ; 0238AF2C
	.word    0x038099AC          ; 0238AF30
	.word    0x038099CC          ; 0238AF34
	.word    0x03809A0C          ; 0238AF38
	.word    0x03809708          ; 0238AF3C
	.word    0x03802F44          ; 0238AF40


Sub_0238AF44::
; Contains a loop
; arm at 0x0238AF44, 0x64 bytes
; calls: OsDisableIrq, Sub_02384AE0, OsRestoreIrq
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0238AF44 f8402de9
	ldr      r6, [pc, #0x50]          ; 0238AF48 50609fe5
	ldr      r5, [pc, #0x50]          ; 0238AF4C 50509fe5
	mov      r4, r0                   ; 0238AF50 0040a0e1
.loc_0238AF54:
	bl       OsDisableIrq             ; 0238AF54 21eeffeb
	ldr      r1, [r5]                 ; 0238AF58 001095e5
	mov      r7, r0                   ; 0238AF5C 0070a0e1
	cmp      r1, #0                   ; 0238AF60 000051e3
	beq      .loc_0238AF7C            ; 0238AF64 0400000a
	mov      r0, r6                   ; 0238AF68 0600a0e1
	bl       Sub_02384AE0             ; 0238AF6C dbe6ffeb
	mov      r0, r7                   ; 0238AF70 0700a0e1
	bl       OsRestoreIrq             ; 0238AF74 1eeeffeb
	b        .loc_0238AF54            ; 0238AF78 f5ffffea
.loc_0238AF7C:
	ldr      r1, [pc, #0x20]          ; 0238AF7C 20109fe5
	mov      r2, #1                   ; 0238AF80 0120a0e3
	str      r2, [r1]                 ; 0238AF84 002081e5
	mov      r2, #4                   ; 0238AF88 0420a0e3
	str      r2, [r1, #4]             ; 0238AF8C 042081e5
	str      r4, [r1, #0x498]         ; 0238AF90 984481e5
	bl       OsRestoreIrq             ; 0238AF94 16eeffeb
	pop      {r3, r4, r5, r6, r7, lr} ; 0238AF98 f840bde8
	bx       lr                       ; 0238AF9C 1eff2fe1
	.word    0x03809B90          ; 0238AFA0
	.word    0x03809700          ; 0238AFA4


Sub_0238AFA8::
; General logic (not yet identified)
; arm at 0x0238AFA8, 0x5C bytes
; calls: OsDisableIrq, OsRestoreIrq, Sub_02384B34
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0238AFA8 10402de9
	ldr      r4, [pc, #0x48]          ; 0238AFAC 48409fe5
	ldr      r1, [r4]                 ; 0238AFB0 001094e5
	cmp      r1, #0                   ; 0238AFB4 000051e3
	beq      .loc_0238AFF4            ; 0238AFB8 0d00000a
	ldr      r1, [r4, #4]             ; 0238AFBC 041094e5
	cmp      r1, #4                   ; 0238AFC0 040051e3
	ldreq    r1, [r4, #0x498]         ; 0238AFC4 98149405
	cmpeq    r1, r0                   ; 0238AFC8 00005101
	bne      .loc_0238AFF4            ; 0238AFCC 0800001a
	bl       OsDisableIrq             ; 0238AFD0 02eeffeb
	mov      r1, #5                   ; 0238AFD4 0510a0e3
	str      r1, [r4, #4]             ; 0238AFD8 041084e5
	mov      r1, #0                   ; 0238AFDC 0010a0e3
	str      r1, [r4]                 ; 0238AFE0 001084e5
	str      r1, [r4, #0x498]         ; 0238AFE4 981484e5
	bl       OsRestoreIrq             ; 0238AFE8 01eeffeb
	ldr      r0, [pc, #0xc]           ; 0238AFEC 0c009fe5
	bl       Sub_02384B34             ; 0238AFF0 cfe6ffeb
.loc_0238AFF4:
	pop      {r4, lr}                 ; 0238AFF4 1040bde8
	bx       lr                       ; 0238AFF8 1eff2fe1
	.word    0x03809700          ; 0238AFFC
	.word    0x03809B90          ; 0238B000


Ipc_0238B004::
; Contains a loop
; arm at 0x0238B004, 0xC4 bytes, class: ipc
; calls: Ipc_02386EC8
; called from 8 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0238B004 70402de9
	and      r2, r0, #0x70            ; 0238B008 702000e2
	cmp      r2, #0x30                ; 0238B00C 300052e3
	bgt      .loc_0238B03C            ; 0238B010 090000ca
	bge      .loc_0238B088            ; 0238B014 1b0000aa
	cmp      r2, #0x10                ; 0238B018 100052e3
	bgt      .loc_0238B030            ; 0238B01C 030000ca
	bge      .loc_0238B070            ; 0238B020 120000aa
	cmp      r2, #0                   ; 0238B024 000052e3
	beq      .loc_0238B070            ; 0238B028 1000000a
	b        .loc_0238B08C            ; 0238B02C 160000ea
.loc_0238B030:
	cmp      r2, #0x20                ; 0238B030 200052e3
	beq      .loc_0238B088            ; 0238B034 1300000a
	b        .loc_0238B08C            ; 0238B038 130000ea
.loc_0238B03C:
	cmp      r2, #0x50                ; 0238B03C 500052e3
	bgt      .loc_0238B054            ; 0238B040 030000ca
	bge      .loc_0238B078            ; 0238B044 0b0000aa
	cmp      r2, #0x40                ; 0238B048 400052e3
	beq      .loc_0238B078            ; 0238B04C 0900000a
	b        .loc_0238B08C            ; 0238B050 0d0000ea
.loc_0238B054:
	cmp      r2, #0x60                ; 0238B054 600052e3
	bgt      .loc_0238B064            ; 0238B058 010000ca
	beq      .loc_0238B080            ; 0238B05C 0700000a
	b        .loc_0238B08C            ; 0238B060 090000ea
.loc_0238B064:
	cmp      r2, #0x70                ; 0238B064 700052e3
	beq      .loc_0238B080            ; 0238B068 0400000a
	b        .loc_0238B08C            ; 0238B06C 060000ea
.loc_0238B070:
	mov      r4, #6                   ; 0238B070 0640a0e3
	b        .loc_0238B08C            ; 0238B074 040000ea
.loc_0238B078:
	mov      r4, #9                   ; 0238B078 0940a0e3
	b        .loc_0238B08C            ; 0238B07C 020000ea
.loc_0238B080:
	mov      r4, #8                   ; 0238B080 0840a0e3
	b        .loc_0238B08C            ; 0238B084 000000ea
.loc_0238B088:
	mov      r4, #4                   ; 0238B088 0440a0e3
.loc_0238B08C:
	and      r0, r0, #0xff            ; 0238B08C ff0000e2
	orr      r0, r0, #0x80            ; 0238B090 800080e3
	lsl      r0, r0, #8               ; 0238B094 0004a0e1
	orr      r2, r0, #0x3000000       ; 0238B098 032480e3
	and      r0, r1, #0xff            ; 0238B09C ff0001e2
	orr      r6, r2, r0               ; 0238B0A0 006082e1
	mov      r5, #0                   ; 0238B0A4 0050a0e3
.loc_0238B0A8:
	mov      r0, r4                   ; 0238B0A8 0400a0e1
	mov      r1, r6                   ; 0238B0AC 0610a0e1
	mov      r2, r5                   ; 0238B0B0 0520a0e1
	bl       Ipc_02386EC8             ; 0238B0B4 83efffeb
	cmp      r0, #0                   ; 0238B0B8 000050e3
	blt      .loc_0238B0A8            ; 0238B0BC f9ffffba
	pop      {r4, r5, r6, lr}         ; 0238B0C0 7040bde8
	bx       lr                       ; 0238B0C4 1eff2fe1


Sub_0238B0C8::
; Leaf function (calls nothing)
; arm at 0x0238B0C8, 0x1C bytes
; called from 5 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0238B0C8 10009fe5
	ldr      r0, [r0]                 ; 0238B0CC 000090e5
	cmp      r0, #0                   ; 0238B0D0 000050e3
	moveq    r0, #1                   ; 0238B0D4 0100a003
	movne    r0, #0                   ; 0238B0D8 0000a013
	bx       lr                       ; 0238B0DC 1eff2fe1
	.word    0x03809700          ; 0238B0E0


Sub_0238B0E4::
; Leaf function (calls nothing)
; arm at 0x0238B0E4, 0x18 bytes
; called from 4 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 0238B0E4 0c109fe5
	mov      r2, #1                   ; 0238B0E8 0120a0e3
	str      r2, [r1]                 ; 0238B0EC 002081e5
	str      r0, [r1, #4]             ; 0238B0F0 040081e5
	bx       lr                       ; 0238B0F4 1eff2fe1
	.word    0x03809700          ; 0238B0F8


Sub_0238B0FC::
; General logic (not yet identified)
; arm at 0x0238B0FC, 0x3C bytes
; calls: Sub_02384B34
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 0238B0FC 08402de9
	ldr      r1, [pc, #0x28]          ; 0238B100 28109fe5
	ldr      r2, [r1, #4]             ; 0238B104 042091e5
	cmp      r2, r0                   ; 0238B108 000052e1
	bne      .loc_0238B128            ; 0238B10C 0500001a
	ldr      r0, [pc, #0x1c]          ; 0238B110 1c009fe5
	mov      r2, #5                   ; 0238B114 0520a0e3
	str      r2, [r1, #4]             ; 0238B118 042081e5
	mov      r2, #0                   ; 0238B11C 0020a0e3
	str      r2, [r1]                 ; 0238B120 002081e5
	bl       Sub_02384B34             ; 0238B124 82e6ffeb
.loc_0238B128:
	pop      {r3, lr}                 ; 0238B128 0840bde8
	bx       lr                       ; 0238B12C 1eff2fe1
	.word    0x03809700          ; 0238B130
	.word    0x03809B90          ; 0238B134


Sub_0238B138::
; General logic (not yet identified)
; arm at 0x0238B138, 0x4 bytes
; called from 7 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 0238B138 0f002de9


Sub_0238B13C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0238B13C, 0xCC bytes
; calls: OsDisableIrq, OsRestoreIrq, Sub_02384F14
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0238B13C 70402de9
	ldrh     r2, [sp, #0x18]          ; 0238B140 b821dde1
	mov      r5, r0                   ; 0238B144 0050a0e1
	cmp      r2, #4                   ; 0238B148 040052e3
	mov      r4, r1                   ; 0238B14C 0140a0e1
	mov      r6, #0x18                ; 0238B150 1860a0e3
	movhi    r0, #0                   ; 0238B154 0000a083
	bhi      .loc_0238B1EC            ; 0238B158 2300008a
	bl       OsDisableIrq             ; 0238B15C 9fedffeb
	ldr      r3, [pc, #0x90]          ; 0238B160 90309fe5
	ldr      ip, [pc, #0x90]          ; 0238B164 90c09fe5
	ldr      r2, [r3, #0x48c]         ; 0238B168 8c2493e5
	add      r1, sp, #0x18            ; 0238B16C 18108de2
	mul      lr, r2, r6               ; 0238B170 92060ee0
	ldr      r2, [pc, #0x84]          ; 0238B174 84209fe5
	str      r5, [r2, lr]             ; 0238B178 0e5082e7
	ldr      r5, [r3, #0x48c]         ; 0238B17C 8c5493e5
	bic      r2, r1, #3               ; 0238B180 0320c1e3
	mul      lr, r5, r6               ; 0238B184 95060ee0
	str      r4, [ip, lr]             ; 0238B188 0e408ce7
	ldrh     r1, [sp, #0x18]          ; 0238B18C b811dde1
	add      r5, r2, #4               ; 0238B190 045082e2
	mov      ip, #0                   ; 0238B194 00c0a0e3
	b        .loc_0238B1B8            ; 0238B198 060000ea
.loc_0238B19C:
	ldr      r4, [r3, #0x48c]         ; 0238B19C 8c4493e5
	add      r5, r5, #4               ; 0238B1A0 045085e2
	mla      r2, r4, r6, r3           ; 0238B1A4 943622e0
	add      r2, r2, ip, lsl #2       ; 0238B1A8 0c2182e0
	ldr      r4, [r5, #-4]            ; 0238B1AC 044015e5
	add      ip, ip, #1               ; 0238B1B0 01c08ce2
	str      r4, [r2, #0x314]         ; 0238B1B4 144382e5
.loc_0238B1B8:
	cmp      ip, r1                   ; 0238B1B8 01005ce1
	blt      .loc_0238B19C            ; 0238B1BC f6ffffba
	ldr      r1, [pc, #0x30]          ; 0238B1C0 30109fe5
	ldr      r4, [r1, #0x48c]         ; 0238B1C4 8c4491e5
	add      r2, r4, #1               ; 0238B1C8 012084e2
	and      r2, r2, #0xf             ; 0238B1CC 0f2002e2
	str      r2, [r1, #0x48c]         ; 0238B1D0 8c2481e5
	bl       OsRestoreIrq             ; 0238B1D4 86edffeb
	ldr      r0, [pc, #0x20]          ; 0238B1D8 20009fe5
	mov      r2, #0                   ; 0238B1DC 0020a0e3
	mla      r1, r4, r6, r0           ; 0238B1E0 940621e0
	ldr      r0, [pc, #0x18]          ; 0238B1E4 18009fe5
	bl       Sub_02384F14             ; 0238B1E8 49e7ffeb
.loc_0238B1EC:
	pop      {r4, r5, r6, lr}         ; 0238B1EC 7040bde8
	add      sp, sp, #0x10            ; 0238B1F0 10d08de2
	bx       lr                       ; 0238B1F4 1eff2fe1
	.word    0x03809700          ; 0238B1F8
	.word    0x03809A10          ; 0238B1FC
	.word    0x03809A0C          ; 0238B200
	.word    0x038099AC          ; 0238B204


Sub_0238B208::
; General logic (not yet identified)
; arm at 0x0238B208, 0x20 bytes
; calls: Sub_0238503C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0238B208 08402de9
	ldr      r0, [pc, #0x10]          ; 0238B20C 10009fe5
	add      r1, sp, #0               ; 0238B210 00108de2
	mov      r2, #0                   ; 0238B214 0020a0e3
	bl       Sub_0238503C             ; 0238B218 87e7ffeb
	pop      {r3, lr}                 ; 0238B21C 0840bde8
	bx       lr                       ; 0238B220 1eff2fe1
	.word    0x038099AC          ; 0238B224


Sub_0238B228::
; Contains a loop
; arm at 0x0238B228, 0x68 bytes
; calls: Sub_02384FA0, Ipc_0238CB60, Timer_0238D668, Ipc_0238B450, Sub_0238BEB4
; called from 0 known site(s)
	.arm
	push     {r2, r3, r4, r5, r6, lr} ; 0238B228 7c402de9
	ldr      r6, [pc, #0x58]          ; 0238B22C 58609fe5
	add      r5, sp, #0               ; 0238B230 00508de2
	mov      r4, #1                   ; 0238B234 0140a0e3
.loc_0238B238:
	mov      r0, r6                   ; 0238B238 0600a0e1
	mov      r1, r5                   ; 0238B23C 0510a0e1
	mov      r2, r4                   ; 0238B240 0420a0e1
	bl       Sub_02384FA0             ; 0238B244 55e7ffeb
	ldr      r0, [sp]                 ; 0238B248 00009de5
	ldr      r1, [r0]                 ; 0238B24C 001090e5
	cmp      r1, #3                   ; 0238B250 030051e3
	bhi      .loc_0238B238            ; 0238B254 f7ffff8a
	add      r1, pc, r1, lsl #1       ; 0238B258 81108fe0
	ldrh     r1, [r1, #4]             ; 0238B25C b410d1e1
	add      pc, pc, r1               ; 0238B260 01f08fe0
	.word    0x001C0004          ; 0238B264
	.word    0x0014000C          ; 0238B268
.loc_0238B26C:
	bl       Ipc_0238CB60             ; 0238B26C 3b0600eb
	b        .loc_0238B238            ; 0238B270 f0ffffea
.loc_0238B274:
	bl       Timer_0238D668           ; 0238B274 fb0800eb
	b        .loc_0238B238            ; 0238B278 eeffffea
.loc_0238B27C:
	bl       Ipc_0238B450             ; 0238B27C 730000eb
	b        .loc_0238B238            ; 0238B280 ecffffea
.loc_0238B284:
	bl       Sub_0238BEB4             ; 0238B284 0a0300eb
	b        .loc_0238B238            ; 0238B288 eaffffea
	.word    0x038099AC          ; 0238B28C


Timer_0238B290::
; General logic (not yet identified)
; arm at 0x0238B290, 0x64 bytes, class: timer
; calls: Ipc_0238C9C0, Timer_0238D374, Ipc_0238B330, Ipc_0238BD40
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0238B290 08402de9
	cmp      r2, #0                   ; 0238B294 000052e3
	bne      .loc_0238B2EC            ; 0238B298 1300001a
	sub      r0, r0, #4               ; 0238B29C 040040e2
	cmp      r0, #5                   ; 0238B2A0 050050e3
	bhi      .loc_0238B2EC            ; 0238B2A4 1000008a
	add      r0, pc, r0, lsl #1       ; 0238B2A8 80008fe0
	ldrh     r0, [r0, #4]             ; 0238B2AC b400d0e1
	add      pc, pc, r0               ; 0238B2B0 00f08fe0
	.word    0x0034002C          ; 0238B2B4
	.word    0x00340008          ; 0238B2B8
	.word    0x00140020          ; 0238B2BC
.loc_0238B2C0:
	mov      r0, r1                   ; 0238B2C0 0100a0e1
	bl       Ipc_0238C9C0             ; 0238B2C4 bd0500eb
	b        .loc_0238B2EC            ; 0238B2C8 070000ea
.loc_0238B2CC:
	mov      r0, r1                   ; 0238B2CC 0100a0e1
	bl       Timer_0238D374           ; 0238B2D0 270800eb
	b        .loc_0238B2EC            ; 0238B2D4 040000ea
.loc_0238B2D8:
	mov      r0, r1                   ; 0238B2D8 0100a0e1
	bl       Ipc_0238B330             ; 0238B2DC 130000eb
	b        .loc_0238B2EC            ; 0238B2E0 010000ea
.loc_0238B2E4:
	mov      r0, r1                   ; 0238B2E4 0100a0e1
	bl       Ipc_0238BD40             ; 0238B2E8 940200eb
.loc_0238B2EC:
	pop      {r3, lr}                 ; 0238B2EC 0840bde8
	bx       lr                       ; 0238B2F0 1eff2fe1


Arm7Sub_0238B2F4::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238B2F4, 0x3C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x2c]          ; 0238B2F4 2c009fe5
	mov      r1, #1                   ; 0238B2F8 0110a0e3
	str      r1, [r0]                 ; 0238B2FC 001080e5
	mov      r3, #0                   ; 0238B300 0030a0e3
	str      r3, [r0, #0x24]          ; 0238B304 243080e5
	ldr      r0, [pc, #0x1c]          ; 0238B308 1c009fe5
	mov      r2, r3                   ; 0238B30C 0320a0e1
.loc_0238B310:
	lsl      r1, r3, #1               ; 0238B310 8310a0e1
	add      r3, r3, #1               ; 0238B314 013083e2
	strh     r2, [r0, r1]             ; 0238B318 b12080e1
	cmp      r3, #0x10                ; 0238B31C 100053e3
	blt      .loc_0238B310            ; 0238B320 faffffba
	bx       lr                       ; 0238B324 1eff2fe1
	.word    0x03809B9C          ; 0238B328
	.word    0x03809BA0          ; 0238B32C


Ipc_0238B330::
; Contains a loop
; arm at 0x0238B330, 0x120 bytes, class: ipc
; calls: Ipc_02386EC8, Sub_0238B138, Ipc_0238B5AC
; called from 1 known site(s)
	.arm
	push     {r2, r3, r4, r5, r6, lr} ; 0238B330 7c402de9
	tst      r0, #0x2000000           ; 0238B334 020410e3
	mov      r4, #0                   ; 0238B338 0040a0e3
	beq      .loc_0238B35C            ; 0238B33C 0600000a
	ldr      r1, [pc, #0xf8]          ; 0238B340 f8109fe5
	mov      r3, r4                   ; 0238B344 0430a0e1
.loc_0238B348:
	lsl      r2, r3, #1               ; 0238B348 8320a0e1
	add      r3, r3, #1               ; 0238B34C 013083e2
	strh     r4, [r1, r2]             ; 0238B350 b24081e1
	cmp      r3, #0x10                ; 0238B354 100053e3
	blt      .loc_0238B348            ; 0238B358 faffffba
.loc_0238B35C:
	ldr      r1, [pc, #0xdc]          ; 0238B35C dc109fe5
	and      r2, r0, #0xf0000         ; 0238B360 0f2800e2
	lsr      r2, r2, #0x10            ; 0238B364 2228a0e1
	lsl      r2, r2, #1               ; 0238B368 8220a0e1
	strh     r0, [r1, r2]             ; 0238B36C b20081e1
	tst      r0, #0x1000000           ; 0238B370 010410e3
	beq      .loc_0238B438            ; 0238B374 2f00000a
	ldr      r1, [pc, #0xc4]          ; 0238B378 c4109fe5
	ldrh     r2, [r1, #4]             ; 0238B37C b420d1e1
	and      r0, r2, #0xff00          ; 0238B380 ff0c02e2
	lsl      r0, r0, #8               ; 0238B384 0004a0e1
	lsr      r5, r0, #0x10            ; 0238B388 2058a0e1
	cmp      r5, #0x60                ; 0238B38C 600055e3
	beq      .loc_0238B3A8            ; 0238B390 0400000a
	cmp      r5, #0x61                ; 0238B394 610055e3
	beq      .loc_0238B3F4            ; 0238B398 1500000a
	cmp      r5, #0x62                ; 0238B39C 620055e3
	beq      .loc_0238B3CC            ; 0238B3A0 0900000a
	b        .loc_0238B428            ; 0238B3A4 1f0000ea
.loc_0238B3A8:
	ldr      r5, [pc, #0x98]          ; 0238B3A8 98509fe5
	mov      r6, #8                   ; 0238B3AC 0860a0e3
.loc_0238B3B0:
	mov      r0, r6                   ; 0238B3B0 0600a0e1
	mov      r1, r5                   ; 0238B3B4 0510a0e1
	mov      r2, r4                   ; 0238B3B8 0420a0e1
	bl       Ipc_02386EC8             ; 0238B3BC c1eeffeb
	cmp      r0, #0                   ; 0238B3C0 000050e3
	blt      .loc_0238B3B0            ; 0238B3C4 f9ffffba
	b        .loc_0238B438            ; 0238B3C8 1a0000ea
.loc_0238B3CC:
	ldrh     r4, [r1, #6]             ; 0238B3CC b640d1e1
	mov      r1, r5                   ; 0238B3D0 0510a0e1
	and      r3, r2, #0xff            ; 0238B3D4 ff3002e2
	mov      r0, #3                   ; 0238B3D8 0300a0e3
	mov      r2, #2                   ; 0238B3DC 0220a0e3
	str      r4, [sp]                 ; 0238B3E0 00408de5
	bl       Sub_0238B138             ; 0238B3E4 53ffffeb
	cmp      r0, #0                   ; 0238B3E8 000050e3
	bne      .loc_0238B438            ; 0238B3EC 1100001a
	b        .loc_0238B418            ; 0238B3F0 080000ea
.loc_0238B3F4:
	ldrh     r4, [r1, #6]             ; 0238B3F4 b640d1e1
	mov      r1, r5                   ; 0238B3F8 0510a0e1
	and      r3, r2, #0xff            ; 0238B3FC ff3002e2
	mov      r0, #3                   ; 0238B400 0300a0e3
	mov      r2, #2                   ; 0238B404 0220a0e3
	str      r4, [sp]                 ; 0238B408 00408de5
	bl       Sub_0238B138             ; 0238B40C 49ffffeb
	cmp      r0, #0                   ; 0238B410 000050e3
	bne      .loc_0238B438            ; 0238B414 0700001a
.loc_0238B418:
	ldr      r1, [pc, #0x2c]          ; 0238B418 2c109fe5
	mov      r0, r5                   ; 0238B41C 0500a0e1
	mov      r2, #1                   ; 0238B420 0120a0e3
	b        .loc_0238B434            ; 0238B424 020000ea
.loc_0238B428:
	mov      r0, r5                   ; 0238B428 0500a0e1
	mov      r1, #1                   ; 0238B42C 0110a0e3
	mov      r2, #0                   ; 0238B430 0020a0e3
.loc_0238B434:
	bl       Ipc_0238B5AC             ; 0238B434 5c0000eb
.loc_0238B438:
	pop      {r2, r3, r4, r5, r6, lr} ; 0238B438 7c40bde8
	bx       lr                       ; 0238B43C 1eff2fe1
	.word    0x03809BA0          ; 0238B440
	.word    0x03809B9C          ; 0238B444
	.word    0x0300E000          ; 0238B448
	.word    0x0000FFFF          ; 0238B44C


Ipc_0238B450::
; Contains a loop
; arm at 0x0238B450, 0x15C bytes, class: ipc
; calls: OsDisableIrq, Sub_0238B0C8, OsRestoreIrq, Ipc_0238B5AC, Sub_0238B0E4, Ipc_02386EC8, Irq_0238BA34, Spi_0238B774 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0238B450 f0412de9
	mov      r4, r0                   ; 0238B454 0040a0e1
	mov      r5, #1                   ; 0238B458 0150a0e3
	mov      r6, #0                   ; 0238B45C 0060a0e3
	bl       OsDisableIrq             ; 0238B460 deecffeb
	mov      r7, #3                   ; 0238B464 0370a0e3
	mov      r8, r0                   ; 0238B468 0080a0e1
	mov      r0, r7                   ; 0238B46C 0700a0e1
	bl       Sub_0238B0C8             ; 0238B470 14ffffeb
	cmp      r0, #0                   ; 0238B474 000050e3
	bne      .loc_0238B4A0            ; 0238B478 0800001a
	mov      r0, r8                   ; 0238B47C 0800a0e1
	bl       OsRestoreIrq             ; 0238B480 dbecffeb
	ldr      r0, [r4, #4]             ; 0238B484 040094e5
	ldr      r1, [pc, #0x10c]         ; 0238B488 0c119fe5
	lsl      r0, r0, #0x10            ; 0238B48C 0008a0e1
	lsr      r0, r0, #0x10            ; 0238B490 2008a0e1
	mov      r2, r5                   ; 0238B494 0520a0e1
	bl       Ipc_0238B5AC             ; 0238B498 430000eb
	b        .loc_0238B594            ; 0238B49C 3c0000ea
.loc_0238B4A0:
	mov      r0, r7                   ; 0238B4A0 0700a0e1
	bl       Sub_0238B0E4             ; 0238B4A4 0effffeb
	mov      r0, r8                   ; 0238B4A8 0800a0e1
	bl       OsRestoreIrq             ; 0238B4AC d0ecffeb
	ldr      r0, [r4, #4]             ; 0238B4B0 040094e5
	cmp      r0, #0x61                ; 0238B4B4 610050e3
	beq      .loc_0238B510            ; 0238B4B8 1400000a
	cmp      r0, #0x62                ; 0238B4BC 620050e3
	beq      .loc_0238B4D0            ; 0238B4C0 0200000a
	cmp      r0, #0x64                ; 0238B4C4 640050e3
	beq      .loc_0238B56C            ; 0238B4C8 2700000a
	b        .loc_0238B578            ; 0238B4CC 290000ea
.loc_0238B4D0:
	ldr      r7, [pc, #0xc8]          ; 0238B4D0 c8709fe5
	mov      r8, #8                   ; 0238B4D4 0880a0e3
.loc_0238B4D8:
	mov      r0, r8                   ; 0238B4D8 0800a0e1
	mov      r1, r7                   ; 0238B4DC 0710a0e1
	mov      r2, r6                   ; 0238B4E0 0620a0e1
	bl       Ipc_02386EC8             ; 0238B4E4 77eeffeb
	cmp      r0, #0                   ; 0238B4E8 000050e3
	blt      .loc_0238B4D8            ; 0238B4EC f9ffffba
	ldr      r0, [pc, #0xac]          ; 0238B4F0 ac009fe5
	str      r5, [r0, #0x24]          ; 0238B4F4 245080e5
	ldr      r2, [r4, #8]             ; 0238B4F8 082094e5
	ldr      r1, [r4, #0xc]           ; 0238B4FC 0c1094e5
	and      r0, r2, #0x1f            ; 0238B500 1f0002e2
	and      r2, r2, #0xc0            ; 0238B504 c02002e2
	bl       Irq_0238BA34             ; 0238B508 490100eb
	b        .loc_0238B58C            ; 0238B50C 1e0000ea
.loc_0238B510:
	ldr      r0, [pc, #0x8c]          ; 0238B510 8c009fe5
	mov      r1, #2                   ; 0238B514 0210a0e3
	str      r1, [r0, #0x24]          ; 0238B518 241080e5
	ldr      r7, [r4, #8]             ; 0238B51C 087094e5
	ldr      r8, [r4, #0xc]           ; 0238B520 0c8094e5
	cmp      r7, #0xe                 ; 0238B524 0e0057e3
	bne      .loc_0238B54C            ; 0238B528 0700001a
	ldr      r4, [pc, #0x74]          ; 0238B52C 74409fe5
	mov      r5, #8                   ; 0238B530 0850a0e3
.loc_0238B534:
	mov      r0, r5                   ; 0238B534 0500a0e1
	mov      r1, r4                   ; 0238B538 0410a0e1
	mov      r2, r6                   ; 0238B53C 0620a0e1
	bl       Ipc_02386EC8             ; 0238B540 60eeffeb
	cmp      r0, #0                   ; 0238B544 000050e3
	blt      .loc_0238B534            ; 0238B548 f9ffffba
.loc_0238B54C:
	lsl      r1, r8, #0x10            ; 0238B54C 0818a0e1
	mov      r0, r7                   ; 0238B550 0700a0e1
	lsr      r1, r1, #0x10            ; 0238B554 2118a0e1
	bl       Spi_0238B774             ; 0238B558 850000eb
	mov      r1, r0                   ; 0238B55C 0010a0e1
	mov      r0, #0x61                ; 0238B560 6100a0e3
	mov      r2, #0                   ; 0238B564 0020a0e3
	b        .loc_0238B588            ; 0238B568 060000ea
.loc_0238B56C:
	ldr      r0, [r4, #8]             ; 0238B56C 080094e5
	bl       Spi_0238B928             ; 0238B570 ec0000eb
	b        .loc_0238B58C            ; 0238B574 040000ea
.loc_0238B578:
	lsl      r0, r0, #0x10            ; 0238B578 0008a0e1
	lsr      r0, r0, #0x10            ; 0238B57C 2008a0e1
	mov      r1, r5                   ; 0238B580 0510a0e1
	mov      r2, r6                   ; 0238B584 0620a0e1
.loc_0238B588:
	bl       Ipc_0238B5AC             ; 0238B588 070000eb
.loc_0238B58C:
	mov      r0, #3                   ; 0238B58C 0300a0e3
	bl       Sub_0238B0FC             ; 0238B590 d9feffeb
.loc_0238B594:
	pop      {r4, r5, r6, r7, r8, lr} ; 0238B594 f041bde8
	bx       lr                       ; 0238B598 1eff2fe1
	.word    0x0000FFFF          ; 0238B59C
	.word    0x0300E200          ; 0238B5A0
	.word    0x03809B9C          ; 0238B5A4
	.word    0x0300E100          ; 0238B5A8


Ipc_0238B5AC::
; Contains a loop
; arm at 0x0238B5AC, 0x44 bytes, class: ipc
; calls: Ipc_02386EC8
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0238B5AC 70402de9
	and      r0, r0, #0xff            ; 0238B5B0 ff0000e2
	orr      r0, r0, #0x80            ; 0238B5B4 800080e3
	lsl      r0, r0, #8               ; 0238B5B8 0004a0e1
	orr      r3, r0, #0x3000000       ; 0238B5BC 033480e3
	and      r0, r1, #0xff            ; 0238B5C0 ff0001e2
	mov      r6, r2                   ; 0238B5C4 0260a0e1
	orr      r5, r3, r0               ; 0238B5C8 005083e1
	mov      r4, #8                   ; 0238B5CC 0840a0e3
.loc_0238B5D0:
	mov      r0, r4                   ; 0238B5D0 0400a0e1
	mov      r1, r5                   ; 0238B5D4 0510a0e1
	mov      r2, r6                   ; 0238B5D8 0620a0e1
	bl       Ipc_02386EC8             ; 0238B5DC 39eeffeb
	cmp      r0, #0                   ; 0238B5E0 000050e3
	blt      .loc_0238B5D0            ; 0238B5E4 f9ffffba
	pop      {r4, r5, r6, lr}         ; 0238B5E8 7040bde8
	bx       lr                       ; 0238B5EC 1eff2fe1


Ipc_0238B5F0::
; Contains a loop
; arm at 0x0238B5F0, 0x3C bytes, class: ipc
; calls: Ipc_02386EC8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0238B5F0 70402de9
	lsl      r0, r0, #8               ; 0238B5F4 0004a0e1
	and      r2, r0, #0x7f00          ; 0238B5F8 7f2c00e2
	and      r0, r1, #0xff            ; 0238B5FC ff0001e2
	orr      r6, r2, r0               ; 0238B600 006082e1
	mov      r5, #8                   ; 0238B604 0850a0e3
	mov      r4, #0                   ; 0238B608 0040a0e3
.loc_0238B60C:
	mov      r0, r5                   ; 0238B60C 0500a0e1
	mov      r1, r6                   ; 0238B610 0610a0e1
	mov      r2, r4                   ; 0238B614 0420a0e1
	bl       Ipc_02386EC8             ; 0238B618 2aeeffeb
	cmp      r0, #0                   ; 0238B61C 000050e3
	bne      .loc_0238B60C            ; 0238B620 f9ffff1a
	pop      {r4, r5, r6, lr}         ; 0238B624 7040bde8
	bx       lr                       ; 0238B628 1eff2fe1


Spi_0238B62C::
; Accesses hardware: SPI bus (touch/firmware/power)
; Contains a loop
; arm at 0x0238B62C, 0x58 bytes, class: spi
; calls: Spi_0238B684
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0238B62C 70402de9
	; HW: SPI bus (touch/firmware/power)
	ldr      r5, [pc, #0x40]          ; 0238B630 40509fe5
	mov      r6, r1                   ; 0238B634 0160a0e1
.loc_0238B638:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r1, [r5]                 ; 0238B638 b010d5e1
	tst      r1, #0x80                ; 0238B63C 800011e3
	bne      .loc_0238B638            ; 0238B640 fcffff1a
	ldr      r4, [pc, #0x30]          ; 0238B644 30409fe5
	and      r0, r0, #0xff            ; 0238B648 ff0000e2
	; HW: SPI bus (touch/firmware/power)
	strh     r4, [r5]                 ; 0238B64C b040c5e1
	add      r1, r4, #0x600           ; 0238B650 061c84e2
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r5]                 ; 0238B654 b010c5e1
	bl       Spi_0238B684             ; 0238B658 090000eb
	sub      r1, r4, #0x200           ; 0238B65C 021c44e2
	; HW: SPI bus (touch/firmware/power)
	ldr      r0, [pc, #0x18]          ; 0238B660 18009fe5
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r5]                 ; 0238B664 b010c5e1
	and      r1, r6, #0xff            ; 0238B668 ff1006e2
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r0]                 ; 0238B66C b010c0e1
	pop      {r4, r5, r6, lr}         ; 0238B670 7040bde8
	bx       lr                       ; 0238B674 1eff2fe1
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C0          ; 0238B678
	.word    0x00008202          ; 0238B67C
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238B680


Spi_0238B684::
; Accesses hardware: SPI bus (touch/firmware/power)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238B684, 0x24 bytes, class: spi
; called from 2 known site(s)
	.arm
	; HW: SPI bus (touch/firmware/power)
	ldr      r1, [pc, #0x18]          ; 0238B684 18109fe5
	and      r0, r0, #0xff            ; 0238B688 ff0000e2
	; HW: SPI bus (touch/firmware/power)
	strh     r0, [r1]                 ; 0238B68C b000c1e1
	sub      r1, r1, #2               ; 0238B690 021041e2
.loc_0238B694:
	ldrh     r0, [r1]                 ; 0238B694 b000d1e1
	tst      r0, #0x80                ; 0238B698 800010e3
	bne      .loc_0238B694            ; 0238B69C fcffff1a
	bx       lr                       ; 0238B6A0 1eff2fe1
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238B6A4


TscReadReg::
; Accesses hardware: SPI bus (touch/firmware/power)
; Contains a loop
; arm at 0x0238B6A8, 0x74 bytes, class: spi
; calls: Spi_0238B684
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0238B6A8 38402de9
	; HW: SPI bus (touch/firmware/power)
	ldr      r5, [pc, #0x5c]          ; 0238B6AC 5c509fe5
.loc_0238B6B0:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r1, [r5]                 ; 0238B6B0 b010d5e1
	tst      r1, #0x80                ; 0238B6B4 800011e3
	bne      .loc_0238B6B0            ; 0238B6B8 fcffff1a
	ldr      r4, [pc, #0x50]          ; 0238B6BC 50409fe5
	orr      r0, r0, #0x80            ; 0238B6C0 800080e3
	; HW: SPI bus (touch/firmware/power)
	strh     r4, [r5]                 ; 0238B6C4 b040c5e1
	add      r1, r4, #0x600           ; 0238B6C8 061c84e2
	and      r0, r0, #0xff            ; 0238B6CC ff0000e2
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r5]                 ; 0238B6D0 b010c5e1
	bl       Spi_0238B684             ; 0238B6D4 eaffffeb
	sub      r1, r4, #0x200           ; 0238B6D8 021c44e2
	; HW: SPI bus (touch/firmware/power)
	ldr      r0, [pc, #0x34]          ; 0238B6DC 34009fe5
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r5]                 ; 0238B6E0 b010c5e1
	mov      r1, #0                   ; 0238B6E4 0010a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r0]                 ; 0238B6E8 b010c0e1
	sub      r1, r0, #2               ; 0238B6EC 021040e2
.loc_0238B6F0:
	ldrh     r0, [r1]                 ; 0238B6F0 b000d1e1
	tst      r0, #0x80                ; 0238B6F4 800010e3
	bne      .loc_0238B6F0            ; 0238B6F8 fcffff1a
	; HW: SPI bus (touch/firmware/power)
	ldr      r0, [pc, #0x14]          ; 0238B6FC 14009fe5
	ldrh     r0, [r0]                 ; 0238B700 b000d0e1
	and      r0, r0, #0xff            ; 0238B704 ff0000e2
	pop      {r3, r4, r5, lr}         ; 0238B708 3840bde8
	bx       lr                       ; 0238B70C 1eff2fe1
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C0          ; 0238B710
	.word    0x00008202          ; 0238B714
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238B718


Spi_0238B71C::
; General logic (not yet identified)
; arm at 0x0238B71C, 0x28 bytes, class: spi
; calls: TscReadReg, Spi_0238B62C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0238B71C 38402de9
	mov      r4, #0                   ; 0238B720 0040a0e3
	mov      r5, r0                   ; 0238B724 0050a0e1
	mov      r0, r4                   ; 0238B728 0400a0e1
	bl       TscReadReg               ; 0238B72C ddffffeb
	orr      r1, r0, r5               ; 0238B730 051080e1
	mov      r0, r4                   ; 0238B734 0400a0e1
	bl       Spi_0238B62C             ; 0238B738 bbffffeb
	pop      {r3, r4, r5, lr}         ; 0238B73C 3840bde8
	bx       lr                       ; 0238B740 1eff2fe1


Spi_0238B744::
; General logic (not yet identified)
; arm at 0x0238B744, 0x30 bytes, class: spi
; calls: TscReadReg, Spi_0238B62C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0238B744 38402de9
	mov      r4, #0                   ; 0238B748 0040a0e3
	mov      r5, r0                   ; 0238B74C 0050a0e1
	mov      r0, r4                   ; 0238B750 0400a0e1
	bl       TscReadReg               ; 0238B754 d3ffffeb
	mvn      r1, r5                   ; 0238B758 0510e0e1
	and      r1, r1, #0xff            ; 0238B75C ff1001e2
	and      r1, r0, r1               ; 0238B760 011000e0
	mov      r0, r4                   ; 0238B764 0400a0e1
	bl       Spi_0238B62C             ; 0238B768 afffffeb
	pop      {r3, r4, r5, lr}         ; 0238B76C 3840bde8
	bx       lr                       ; 0238B770 1eff2fe1


Spi_0238B774::
; Leaf function (calls nothing)
; arm at 0x0238B774, 0x1B4 bytes, class: spi
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0238B774 70402de9
	cmp      r0, #0x14                ; 0238B778 140050e3
	mov      r5, #3                   ; 0238B77C 0350a0e3
	mov      r4, #2                   ; 0238B780 0240a0e3
	mov      r6, #1                   ; 0238B784 0160a0e3
	bhi      .loc_0238B91C            ; 0238B788 6300008a
	add      r0, pc, r0, lsl #1       ; 0238B78C 80008fe0
	ldrh     r0, [r0, #4]             ; 0238B790 b400d0e1
	add      pc, pc, r0               ; 0238B794 00f08fe0
	.word    0x00280180          ; 0238B798
	.word    0x004C003C          ; 0238B79C
	.word    0x0068005C          ; 0238B7A0
	.word    0x007C0074          ; 0238B7A4
	.word    0x008C0084          ; 0238B7A8
	.word    0x009C0094          ; 0238B7AC
	.word    0x01800180          ; 0238B7B0
	.word    0x00BC00A4          ; 0238B7B4
	.word    0x014C0140          ; 0238B7B8
	.word    0x01640158          ; 0238B7BC
	.word    0x016E0170          ; 0238B7C0
	.word    0xE1A00006          ; 0238B7C4
	.word    0xEB000147          ; 0238B7C8
	.word    0xE1A00006          ; 0238B7CC
	.word    0xEB000054          ; 0238B7D0
	.word    0xEA000050          ; 0238B7D4
	.word    0xE1A00005          ; 0238B7D8
	.word    0xEB000142          ; 0238B7DC
	.word    0xE1A00005          ; 0238B7E0
	.word    0xEAFFFFF9          ; 0238B7E4
	.word    0xE1A00004          ; 0238B7E8
	.word    0xEB00013E          ; 0238B7EC
	.word    0xE1A00004          ; 0238B7F0
	.word    0xEAFFFFF5          ; 0238B7F4
	.word    0xE3A00004          ; 0238B7F8
	.word    0xEBFFFFC6          ; 0238B7FC
	.word    0xEA000045          ; 0238B800
	.word    0xE3A00004          ; 0238B804
	.word    0xEBFFFFCD          ; 0238B808
	.word    0xEA000042          ; 0238B80C
	.word    0xE3A00008          ; 0238B810
	.word    0xEAFFFFF8          ; 0238B814
	.word    0xE3A00008          ; 0238B818
	.word    0xEAFFFFF9          ; 0238B81C
	.word    0xE3A0000C          ; 0238B820
	.word    0xEAFFFFF4          ; 0238B824
	.word    0xE3A0000C          ; 0238B828
	.word    0xEAFFFFF5          ; 0238B82C
	.word    0xE1A00006          ; 0238B830
	.word    0xEAFFFFF0          ; 0238B834
	.word    0xE1A00006          ; 0238B838
	.word    0xEAFFFFF1          ; 0238B83C
	.word    0xEBFFEE32          ; 0238B840
	.word    0xEBFFEBE5          ; 0238B844
	.word    0xE3A00040          ; 0238B848
	.word    0xEBFFFFB2          ; 0238B84C
	.word    0xEBFFEC32          ; 0238B850
	.word    0xEA000030          ; 0238B854
	.word    0xE3510008          ; 0238B858
	.word    0x8A00001C          ; 0238B85C
	.word    0xE08F0081          ; 0238B860
	.word    0xE1D000B4          ; 0238B864
	.word    0xE08FF000          ; 0238B868
	.word    0x00640010          ; 0238B86C
	.word    0x00200064          ; 0238B870
	.word    0x00380030          ; 0238B874
	.word    0x0044003C          ; 0238B878
	.word    0x00520054          ; 0238B87C
	.word    0xE1A00006          ; 0238B880
	.word    0xEBFFFF87          ; 0238B884
	.word    0xE2000001          ; 0238B888
	.word    0xEA000023          ; 0238B88C
	.word    0xE3A00000          ; 0238B890
	.word    0xEBFFFF83          ; 0238B894
	.word    0xE200000C          ; 0238B898
	.word    0xEA00001F          ; 0238B89C
	.word    0xE3A00000          ; 0238B8A0
	.word    0xEAFFFFF6          ; 0238B8A4
	.word    0xEA00001B          ; 0238B8A8
	.word    0xE1A00004          ; 0238B8AC
	.word    0xEAFFFFF3          ; 0238B8B0
	.word    0xE1A00005          ; 0238B8B4
	.word    0xEBFFFF7A          ; 0238B8B8
	.word    0xE2000003          ; 0238B8BC
	.word    0xEA000016          ; 0238B8C0
	.word    0xEB00010F          ; 0238B8C4
	.word    0xE1A00800          ; 0238B8C8
	.word    0xE1A00820          ; 0238B8CC
	.word    0xEA000012          ; 0238B8D0
	.word    0xE3A00002          ; 0238B8D4
	.word    0xEA000010          ; 0238B8D8
	.word    0xE2011001          ; 0238B8DC
	.word    0xE1A00004          ; 0238B8E0
	.word    0xEA00000B          ; 0238B8E4
	.word    0xE2011003          ; 0238B8E8
	.word    0xE1A00005          ; 0238B8EC
	.word    0xEA000008          ; 0238B8F0
	.word    0xE1A00001          ; 0238B8F4
	.word    0xEB0000FB          ; 0238B8F8
	.word    0xEA000006          ; 0238B8FC
	.word    0xE1A00001          ; 0238B900
	.word    0xEBFFFF67          ; 0238B904
	.word    0xEA000004          ; 0238B908
	.word    0xE1A00441          ; 0238B90C
	.word    0xE20000FF          ; 0238B910
	.word    0xE20110FF          ; 0238B914
	.word    0xEBFFFF43          ; 0238B918
.loc_0238B91C:
	mov      r0, #0                   ; 0238B91C 0000a0e3
	pop      {r4, r5, r6, lr}         ; 0238B920 7040bde8
	bx       lr                       ; 0238B924 1eff2fe1


Spi_0238B928::
; Contains a loop
; arm at 0x0238B928, 0x64 bytes, class: spi
; calls: Spi_0238B744, Spi_0238B71C, OsHaltForever
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0238B928 10402de9
	mov      r4, r0                   ; 0238B92C 0040a0e1
	cmp      r4, #1                   ; 0238B930 010054e3
	beq      .loc_0238B94C            ; 0238B934 0400000a
	cmp      r4, #2                   ; 0238B938 020054e3
	beq      .loc_0238B964            ; 0238B93C 0800000a
	cmp      r4, #3                   ; 0238B940 030054e3
	beq      .loc_0238B958            ; 0238B944 0300000a
	b        .loc_0238B974            ; 0238B948 090000ea
.loc_0238B94C:
	mov      r0, #0x10                ; 0238B94C 1000a0e3
	bl       Spi_0238B744             ; 0238B950 7bffffeb
	b        .loc_0238B978            ; 0238B954 070000ea
.loc_0238B958:
	mov      r0, #0x30                ; 0238B958 3000a0e3
.loc_0238B95C:
	bl       Spi_0238B71C             ; 0238B95C 6effffeb
	b        .loc_0238B978            ; 0238B960 040000ea
.loc_0238B964:
	mov      r0, #0x20                ; 0238B964 2000a0e3
	bl       Spi_0238B744             ; 0238B968 75ffffeb
	mov      r0, #0x10                ; 0238B96C 1000a0e3
	b        .loc_0238B95C            ; 0238B970 f9ffffea
.loc_0238B974:
	bl       OsHaltForever            ; 0238B974 dbebffeb
.loc_0238B978:
	ldr      r0, [pc, #8]             ; 0238B978 08009fe5
	str      r4, [r0]                 ; 0238B97C 004080e5
	pop      {r4, lr}                 ; 0238B980 1040bde8
	bx       lr                       ; 0238B984 1eff2fe1
	.word    0x03807B44          ; 0238B988


Spi_0238B98C::
; General logic (not yet identified)
; arm at 0x0238B98C, 0x24 bytes, class: spi
; calls: Spi_0238B71C, Spi_0238B744
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0238B98C 08402de9
	cmp      r0, #0                   ; 0238B990 000050e3
	mov      r0, #1                   ; 0238B994 0100a0e3
	beq      .loc_0238B9A4            ; 0238B998 0100000a
	bl       Spi_0238B71C             ; 0238B99C 5effffeb
	b        .loc_0238B9A8            ; 0238B9A0 000000ea
.loc_0238B9A4:
	bl       Spi_0238B744             ; 0238B9A4 66ffffeb
.loc_0238B9A8:
	pop      {r3, lr}                 ; 0238B9A8 0840bde8
	bx       lr                       ; 0238B9AC 1eff2fe1


Card_0238B9B0::
; Accesses hardware: Game card bus (AUXSPICNT/ROMCTRL/commands)
; Uses multiply instructions
; Contains a loop
; arm at 0x0238B9B0, 0x84 bytes, class: card
; calls: Sub_0238692C, Sub_02386988
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0238B9B0 f8402de9
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r4, [pc, #0x70]          ; 0238B9B4 70409fe5
	ldr      r5, [pc, #0x70]          ; 0238B9B8 70509fe5
	mov      r6, #0                   ; 0238B9BC 0060a0e3
	mov      r7, #0xc                 ; 0238B9C0 0c70a0e3
.loc_0238B9C4:
	mul      r0, r6, r7               ; 0238B9C4 960700e0
	add      r1, r0, #0x4000000       ; 0238B9C8 011380e2
	ldr      r2, [r1, #0xb8]          ; 0238B9CC b82091e5
	add      r0, r0, #0xb8            ; 0238B9D0 b80080e2
	str      r2, [r5, r6, lsl #2]     ; 0238B9D4 062185e7
	ldr      r1, [r1, #0xb8]          ; 0238B9D8 b81091e5
	add      r2, r0, #0x4000000       ; 0238B9DC 012380e2
	and      r0, r1, #0x30000000      ; 0238B9E0 030201e2
	cmp      r0, #0x20000000          ; 0238B9E4 020250e3
	bne      .loc_0238B9FC            ; 0238B9E8 0300001a
.loc_0238B9EC:
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r0, [r4]                 ; 0238B9EC 000094e5
	tst      r0, #0x80000000          ; 0238B9F0 020110e3
	bne      .loc_0238B9EC            ; 0238B9F4 fcffff1a
	b        .loc_0238BA18            ; 0238B9F8 060000ea
.loc_0238B9FC:
	ldr      r0, [r2]                 ; 0238B9FC 000092e5
	tst      r0, #0x2000000           ; 0238BA00 020410e3
	mov      r0, r6                   ; 0238BA04 0600a0e1
	bne      .loc_0238BA14            ; 0238BA08 0100001a
	bl       Sub_0238692C             ; 0238BA0C c6ebffeb
	b        .loc_0238BA18            ; 0238BA10 000000ea
.loc_0238BA14:
	bl       Sub_02386988             ; 0238BA14 dbebffeb
.loc_0238BA18:
	add      r6, r6, #1               ; 0238BA18 016086e2
	cmp      r6, #3                   ; 0238BA1C 030056e3
	bls      .loc_0238B9C4            ; 0238BA20 e7ffff9a
	pop      {r3, r4, r5, r6, r7, lr} ; 0238BA24 f840bde8
	bx       lr                       ; 0238BA28 1eff2fe1
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	.word    0x040001A4          ; 0238BA2C
	.word    0x03809BCC          ; 0238BA30


Irq_0238BA34::
; Accesses hardware: IME/IE/IF interrupt regs; KEYINPUT/KEYCNT
; arm at 0x0238BA34, 0x188 bytes, class: irq
; calls: OsDisableIrq, IrqDisableMask, TscReadReg, Sub_0238BCEC, Spi_0238B928, Gx3d_02387110, IrqEnableMask, Sub_0238708C ...
; called from 1 known site(s)
	.arm
	push     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0238BA34 fe4f2de9
	; HW: IME/IE/IF interrupt regs
	ldr      r4, [pc, #0x170]         ; 0238BA38 70419fe5
	mov      r6, #0                   ; 0238BA3C 0060a0e3
	; HW: IME/IE/IF interrupt regs
	ldrh     r7, [r4]                 ; 0238BA40 b070d4e1
	mov      sl, r0                   ; 0238BA44 00a0a0e1
	mov      sb, r1                   ; 0238BA48 0190a0e1
	mov      r8, r2                   ; 0238BA4C 0280a0e1
	; HW: IME/IE/IF interrupt regs
	strh     r6, [r4]                 ; 0238BA50 b060c4e1
	bl       OsDisableIrq             ; 0238BA54 61ebffeb
	mov      fp, r0                   ; 0238BA58 00b0a0e1
	mvn      r0, #0xfe000000          ; 0238BA5C fe04e0e3
	bl       IrqDisableMask           ; 0238BA60 8ce1ffeb
	str      r0, [sp, #4]             ; 0238BA64 04008de5
	mov      r0, r6                   ; 0238BA68 0600a0e1
	bl       TscReadReg               ; 0238BA6C 0dffffeb
	str      r0, [sp]                 ; 0238BA70 00008de5
	mov      r0, #2                   ; 0238BA74 0200a0e3
	bl       Sub_0238BCEC             ; 0238BA78 9b0000eb
	mov      r0, #2                   ; 0238BA7C 0200a0e3
	bl       Spi_0238B928             ; 0238BA80 a8ffffeb
	mov      r0, #2                   ; 0238BA84 0200a0e3
	bl       Spi_0238B928             ; 0238BA88 a6ffffeb
	bl       Gx3d_02387110            ; 0238BA8C 9fedffeb
	tst      sl, #1                   ; 0238BA90 01001ae3
	beq      .loc_0238BAA8            ; 0238BA94 0300000a
	orr      r1, sb, #0x4000          ; 0238BA98 011989e3
	mov      r0, #0x1000              ; 0238BA9C 010aa0e3
	; HW: KEYINPUT/KEYCNT
	strh     r1, [r4, #-0xd6]         ; 0238BAA0 b61d44e1
	bl       IrqEnableMask            ; 0238BAA4 6de1ffeb
.loc_0238BAA8:
	tst      sl, #4                   ; 0238BAA8 04001ae3
	beq      .loc_0238BAB8            ; 0238BAAC 0100000a
	mov      r0, #0x400000            ; 0238BAB0 0105a0e3
	bl       IrqEnableMask            ; 0238BAB4 69e1ffeb
.loc_0238BAB8:
	tst      sl, #2                   ; 0238BAB8 02001ae3
	beq      .loc_0238BAF4            ; 0238BABC 0c00000a
	; HW: KEYINPUT/KEYCNT
	ldr      r1, [pc, #0xec]          ; 0238BAC0 ec109fe5
	mov      r0, #0x8000              ; 0238BAC4 0209a0e3
	; HW: KEYINPUT/KEYCNT
	ldrh     r5, [r1]                 ; 0238BAC8 b050d1e1
	mov      r6, #1                   ; 0238BACC 0160a0e3
	bl       Sub_0238708C             ; 0238BAD0 6dedffeb
	mov      r0, #0x40                ; 0238BAD4 4000a0e3
	mov      r1, #0                   ; 0238BAD8 0010a0e3
	bl       Input_0238706C           ; 0238BADC 62edffeb
	mov      r0, #0x100               ; 0238BAE0 010ca0e3
	mov      r1, r0                   ; 0238BAE4 0010a0e1
	bl       Input_0238706C           ; 0238BAE8 5fedffeb
	mov      r0, #0x80                ; 0238BAEC 8000a0e3
	bl       IrqEnableMask            ; 0238BAF0 5ae1ffeb
.loc_0238BAF4:
	tst      sl, #8                   ; 0238BAF4 08001ae3
	beq      .loc_0238BB04            ; 0238BAF8 0100000a
	mov      r0, #0x100000            ; 0238BAFC 0106a0e3
	bl       IrqEnableMask            ; 0238BB00 56e1ffeb
.loc_0238BB04:
	tst      sl, #0x10                ; 0238BB04 10001ae3
	beq      .loc_0238BB14            ; 0238BB08 0100000a
	mov      r0, #0x2000              ; 0238BB0C 020aa0e3
	bl       IrqEnableMask            ; 0238BB10 52e1ffeb
.loc_0238BB14:
	bl       Card_0238B9B0            ; 0238BB14 a5ffffeb
	mov      r0, fp                   ; 0238BB18 0b00a0e1
	bl       OsRestoreIrq             ; 0238BB1C 34ebffeb
	; HW: IME/IE/IF interrupt regs
	ldrh     r0, [r4]                 ; 0238BB20 b000d4e1
	mov      r0, #1                   ; 0238BB24 0100a0e3
	; HW: IME/IE/IF interrupt regs
	strh     r0, [r4]                 ; 0238BB28 b000c4e1
	bl       Thunk_0238BBBC           ; 0238BB2C 220000eb
	ldr      r1, [sp]                 ; 0238BB30 00109de5
	mov      r0, #0                   ; 0238BB34 0000a0e3
	bl       Spi_0238B62C             ; 0238BB38 bbfeffeb
	tst      r8, #0x40                ; 0238BB3C 400018e3
	movne    r0, #6                   ; 0238BB40 0600a013
	moveq    r0, #7                   ; 0238BB44 0700a003
	tst      r8, #0x80                ; 0238BB48 800018e3
	movne    r8, #4                   ; 0238BB4C 0480a013
	moveq    r8, #5                   ; 0238BB50 0580a003
	mov      r1, #0                   ; 0238BB54 0010a0e3
	bl       Spi_0238B774             ; 0238BB58 05ffffeb
	mov      r0, r8                   ; 0238BB5C 0800a0e1
	mov      r1, #0                   ; 0238BB60 0010a0e3
	bl       Spi_0238B774             ; 0238BB64 02ffffeb
	cmp      r6, #0                   ; 0238BB68 000056e3
	; HW: KEYINPUT/KEYCNT
	ldrne    r0, [pc, #0x40]          ; 0238BB6C 40009f15
	; HW: KEYINPUT/KEYCNT
	strhne   r5, [r0]                 ; 0238BB70 b050c011
	bl       Power_02387170           ; 0238BB74 7dedffeb
	ldr      r2, [pc, #0x38]          ; 0238BB78 38209fe5
	mov      r1, #0                   ; 0238BB7C 0010a0e3
	mov      r0, #0x63                ; 0238BB80 6300a0e3
	str      r1, [r2, #0x20]          ; 0238BB84 201082e5
	bl       Ipc_0238B5F0             ; 0238BB88 98feffeb
	bl       OsDisableIrq             ; 0238BB8C 13ebffeb
	ldr      r0, [sp, #4]             ; 0238BB90 04009de5
	bl       Irq_02384014             ; 0238BB94 1ee1ffeb
	mov      r0, fp                   ; 0238BB98 0b00a0e1
	bl       OsRestoreIrq             ; 0238BB9C 14ebffeb
	; HW: IME/IE/IF interrupt regs
	ldrh     r0, [r4]                 ; 0238BBA0 b000d4e1
	; HW: IME/IE/IF interrupt regs
	strh     r7, [r4]                 ; 0238BBA4 b070c4e1
	pop      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0238BBA8 fe4fbde8
	bx       lr                       ; 0238BBAC 1eff2fe1
	; HW: IME/IE/IF interrupt regs
	.word    0x04000208          ; 0238BBB0
	; HW: KEYINPUT/KEYCNT
	.word    0x04000134          ; 0238BBB4
	.word    0x03809BA0          ; 0238BBB8


Thunk_0238BBBC::
; Thunk/veneer: forwards control to another routine
; arm at 0x0238BBBC, 0xC bytes
; called from 1 known site(s)
	.arm
	ldr      ip, [pc]                 ; 0238BBBC 00c09fe5
	bx       ip                       ; 0238BBC0 1cff2fe1
	.word    0x037FB2DF          ; 0238BBC4


Sub_0238BBC8::
; Uses multiply instructions
; arm at 0x0238BBC8, 0x124 bytes
; calls: Sub_0238B138, Sub_0238BCEC, Sub_02383A4C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0238BBC8 70402de9
	ldr      r1, [pc, #0x10c]         ; 0238BBCC 0c119fe5
	mov      r4, #1                   ; 0238BBD0 0140a0e3
	ldr      r3, [r1, #4]             ; 0238BBD4 043091e5
	cmp      r3, #0                   ; 0238BBD8 000053e3
	bne      .loc_0238BC08            ; 0238BBDC 0900001a
	mov      r2, r4                   ; 0238BBE0 0420a0e1
	mov      r3, r4                   ; 0238BBE4 0430a0e1
	mov      r0, #3                   ; 0238BBE8 0300a0e3
	mov      r1, #0x64                ; 0238BBEC 6410a0e3
	bl       Sub_0238B138             ; 0238BBF0 50fdffeb
	cmp      r0, #0                   ; 0238BBF4 000050e3
	beq      .loc_0238BCD8            ; 0238BBF8 3600000a
	mov      r0, r4                   ; 0238BBFC 0400a0e1
	bl       Sub_0238BCEC             ; 0238BC00 390000eb
	b        .loc_0238BCD8            ; 0238BC04 330000ea
.loc_0238BC08:
	cmp      r3, #4                   ; 0238BC08 040053e3
	bge      .loc_0238BC34            ; 0238BC0C 080000aa
	ldr      r0, [pc, #0xcc]          ; 0238BC10 cc009fe5
	ldr      r0, [r0]                 ; 0238BC14 000090e5
	cmp      r3, r0                   ; 0238BC18 000053e1
	beq      .loc_0238BCD8            ; 0238BC1C 2d00000a
	mov      r0, #3                   ; 0238BC20 0300a0e3
	mov      r1, #0x64                ; 0238BC24 6410a0e3
	mov      r2, r4                   ; 0238BC28 0420a0e1
	bl       Sub_0238B138             ; 0238BC2C 41fdffeb
	b        .loc_0238BCD8            ; 0238BC30 280000ea
.loc_0238BC34:
	sub      r2, r3, #4               ; 0238BC34 042043e2
	mov      r0, #0xc                 ; 0238BC38 0c00a0e3
	mul      r4, r2, r0               ; 0238BC3C 920004e0
	ldr      r5, [pc, #0xa0]          ; 0238BC40 a0509fe5
	ldr      r0, [r1]                 ; 0238BC44 000091e5
	add      r6, r5, r4               ; 0238BC48 046085e0
	ldrh     r1, [r6, #0xa]           ; 0238BC4C ba10d6e1
	bl       Sub_02383A4C             ; 0238BC50 7ddfffeb
	mov      r1, #0                   ; 0238BC54 0010a0e3
	lsr      r3, r1, r0               ; 0238BC58 3130a0e1
	ldr      ip, [r6, #4]             ; 0238BC5C 04c096e5
	mov      r2, #0x80000000          ; 0238BC60 0221a0e3
	rsb      r1, r0, #0x20            ; 0238BC64 201060e2
	orr      r3, r3, r2, lsl r1       ; 0238BC68 123183e1
	sub      r1, r0, #0x20            ; 0238BC6C 201040e2
	and      ip, ip, r2, lsr r0       ; 0238BC70 32c00ce0
	orr      r3, r3, r2, lsr r1       ; 0238BC74 323183e1
	ldr      r0, [r5, r4]             ; 0238BC78 040095e7
	cmp      ip, #0                   ; 0238BC7C 00005ce3
	and      r0, r0, r3               ; 0238BC80 030000e0
	cmpeq    r0, #0                   ; 0238BC84 00005003
	movne    r3, #1                   ; 0238BC88 0130a013
	ldrh     r2, [r6, #8]             ; 0238BC8C b820d6e1
	ldrh     r1, [r6, #0xa]           ; 0238BC90 ba10d6e1
	ldr      r0, [pc, #0x44]          ; 0238BC94 44009fe5
	mul      r1, r2, r1               ; 0238BC98 920101e0
	ldr      r2, [r0]                 ; 0238BC9C 002090e5
	moveq    r3, #2                   ; 0238BCA0 0230a003
	add      r2, r2, #1               ; 0238BCA4 012082e2
	cmp      r2, r1                   ; 0238BCA8 010052e1
	str      r2, [r0]                 ; 0238BCAC 002080e5
	movhs    r1, #0                   ; 0238BCB0 0010a023
	strhs    r1, [r0]                 ; 0238BCB4 00108025
	ldr      r0, [pc, #0x24]          ; 0238BCB8 24009fe5
	ldr      r0, [r0]                 ; 0238BCBC 000090e5
	cmp      r3, r0                   ; 0238BCC0 000053e1
	beq      .loc_0238BCD8            ; 0238BCC4 0300000a
	mov      r0, #3                   ; 0238BCC8 0300a0e3
	mov      r1, #0x64                ; 0238BCCC 6410a0e3
	mov      r2, #1                   ; 0238BCD0 0120a0e3
	bl       Sub_0238B138             ; 0238BCD4 17fdffeb
.loc_0238BCD8:
	pop      {r4, r5, r6, lr}         ; 0238BCD8 7040bde8
	bx       lr                       ; 0238BCDC 1eff2fe1
	.word    0x03809BDC          ; 0238BCE0
	.word    0x03807B44          ; 0238BCE4
	.word    0x03807B48          ; 0238BCE8


Sub_0238BCEC::
; Leaf function (calls nothing)
; arm at 0x0238BCEC, 0x1C bytes
; called from 2 known site(s)
	.arm
	cmp      r0, #0xf                 ; 0238BCEC 0f0050e3
	ldrle    r1, [pc, #0xc]           ; 0238BCF0 0c109fd5
	movle    r2, #0                   ; 0238BCF4 0020a0d3
	strle    r0, [r1, #4]             ; 0238BCF8 040081d5
	strle    r2, [r1]                 ; 0238BCFC 002081d5
	bx       lr                       ; 0238BD00 1eff2fe1
	.word    0x03809BDC          ; 0238BD04


Thunk_0238BD08::
; Thunk/veneer: forwards control to another routine
; arm at 0x0238BD08, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0238BD08 04009fe5
	ldr      r0, [r0, #4]             ; 0238BD0C 040090e5
	bx       lr                       ; 0238BD10 1eff2fe1
	.word    0x03809BDC          ; 0238BD14


Arm7Sub_0238BD18::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238BD18, 0x28 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x1c]          ; 0238BD18 1c009fe5
	mov      r3, #0                   ; 0238BD1C 0030a0e3
	mov      r2, r3                   ; 0238BD20 0320a0e1
.loc_0238BD24:
	lsl      r1, r3, #1               ; 0238BD24 8310a0e1
	add      r3, r3, #1               ; 0238BD28 013083e2
	strh     r2, [r0, r1]             ; 0238BD2C b12080e1
	cmp      r3, #0x10                ; 0238BD30 100053e3
	blt      .loc_0238BD24            ; 0238BD34 faffffba
	bx       lr                       ; 0238BD38 1eff2fe1
	.word    0x03809BE4          ; 0238BD3C


Ipc_0238BD40::
; Contains a loop
; arm at 0x0238BD40, 0x174 bytes, class: ipc
; calls: Sub_0238B138, Ipc_0238B004
; called from 1 known site(s)
	.arm
	push     {r1, r2, r3, r4, r5, lr} ; 0238BD40 3e402de9
	tst      r0, #0x2000000           ; 0238BD44 020410e3
	beq      .loc_0238BD6C            ; 0238BD48 0700000a
	ldr      r2, [pc, #0x158]         ; 0238BD4C 58219fe5
	mov      r5, #0                   ; 0238BD50 0050a0e3
	mov      lr, r5                   ; 0238BD54 05e0a0e1
.loc_0238BD58:
	lsl      r4, r5, #1               ; 0238BD58 8540a0e1
	add      r5, r5, #1               ; 0238BD5C 015085e2
	strh     lr, [r2, r4]             ; 0238BD60 b4e082e1
	cmp      r5, #0x10                ; 0238BD64 100055e3
	blt      .loc_0238BD58            ; 0238BD68 faffffba
.loc_0238BD6C:
	ldr      r2, [pc, #0x138]         ; 0238BD6C 38219fe5
	and      r4, r0, #0xf0000         ; 0238BD70 0f4800e2
	lsr      r4, r4, #0x10            ; 0238BD74 2448a0e1
	lsl      r4, r4, #1               ; 0238BD78 8440a0e1
	strh     r0, [r2, r4]             ; 0238BD7C b40082e1
	tst      r0, #0x1000000           ; 0238BD80 010410e3
	beq      .loc_0238BEA4            ; 0238BD84 4600000a
	ldr      lr, [pc, #0x120]         ; 0238BD88 20e19fe5
	ldrh     r0, [lr]                 ; 0238BD8C b000dee1
	and      r2, r0, #0xff00          ; 0238BD90 ff2c00e2
	lsl      r2, r2, #8               ; 0238BD94 0224a0e1
	lsr      r4, r2, #0x10            ; 0238BD98 2248a0e1
	sub      r2, r4, #0x22            ; 0238BD9C 222044e2
	cmp      r2, #0xa                 ; 0238BDA0 0a0052e3
	bhi      .loc_0238BE78            ; 0238BDA4 3300008a
	add      r2, pc, r2, lsl #1       ; 0238BDA8 82208fe0
	ldrh     r2, [r2, #4]             ; 0238BDAC b420d2e1
	add      pc, pc, r2               ; 0238BDB0 02f08fe0
	.word    0x00400014          ; 0238BDB4
	.word    0x007C0040          ; 0238BDB8
	.word    0x00B4007C          ; 0238BDBC
	.word    0x00C000B4          ; 0238BDC0
	.word    0x00C000C0          ; 0238BDC4
	.word    0x00120014          ; 0238BDC8
.loc_0238BDCC:
	ldrh     ip, [lr, #4]             ; 0238BDCC b4c0dee1
	ldrh     r2, [lr, #2]             ; 0238BDD0 b220dee1
	lsl      r0, r0, #0x18            ; 0238BDD4 000ca0e1
	and      ip, ip, #0xff00          ; 0238BDD8 ffcc0ce2
	orr      r0, r0, r2, lsl #8       ; 0238BDDC 020480e1
	orr      ip, r0, ip, lsr #8       ; 0238BDE0 2cc480e1
	cmp      ip, #0x2000000           ; 0238BDE4 02045ce3
	blo      .loc_0238BDF4            ; 0238BDE8 0100003a
	cmp      ip, #0x3000000           ; 0238BDEC 03045ce3
	blo      .loc_0238BE78            ; 0238BDF0 2000003a
.loc_0238BDF4:
	b        .loc_0238BE50            ; 0238BDF4 150000ea
.loc_0238BDF8:
	ldrh     r2, [lr, #8]             ; 0238BDF8 b820dee1
	ldrh     r1, [lr, #0xa]           ; 0238BDFC ba10dee1
	orr      ip, r1, r2, lsl #16      ; 0238BE00 02c881e1
	cmp      ip, #0x2000000           ; 0238BE04 02045ce3
	blo      .loc_0238BE14            ; 0238BE08 0100003a
	cmp      ip, #0x3000000           ; 0238BE0C 03045ce3
	blo      .loc_0238BE18            ; 0238BE10 0000003a
.loc_0238BE14:
	b        .loc_0238BE50            ; 0238BE14 0d0000ea
.loc_0238BE18:
	ldrh     r2, [lr, #2]             ; 0238BE18 b220dee1
	lsl      r3, r0, #0x18            ; 0238BE1C 003ca0e1
	ldrh     r1, [lr, #4]             ; 0238BE20 b410dee1
	ldrh     r0, [lr, #6]             ; 0238BE24 b600dee1
	orr      r3, r2, r3, lsr #8       ; 0238BE28 233482e1
	orr      r1, r0, r1, lsl #16      ; 0238BE2C 011880e1
	b        .loc_0238BE78            ; 0238BE30 100000ea
.loc_0238BE34:
	ldrh     r2, [lr, #6]             ; 0238BE34 b620dee1
	ldrh     r1, [lr, #8]             ; 0238BE38 b810dee1
	orr      ip, r1, r2, lsl #16      ; 0238BE3C 02c881e1
	cmp      ip, #0x2000000           ; 0238BE40 02045ce3
	blo      .loc_0238BE50            ; 0238BE44 0100003a
	cmp      ip, #0x3000000           ; 0238BE48 03045ce3
	blo      .loc_0238BE5C            ; 0238BE4C 0200003a
.loc_0238BE50:
	mov      r0, r4                   ; 0238BE50 0400a0e1
	mov      r1, #2                   ; 0238BE54 0210a0e3
	b        .loc_0238BEA0            ; 0238BE58 100000ea
.loc_0238BE5C:
	ldrh     r2, [lr, #2]             ; 0238BE5C b220dee1
	lsl      r0, r0, #0x18            ; 0238BE60 000ca0e1
	ldrh     r1, [lr, #4]             ; 0238BE64 b410dee1
	b        .loc_0238BE74            ; 0238BE68 010000ea
.loc_0238BE6C:
	ldrh     r2, [lr, #2]             ; 0238BE6C b220dee1
	lsl      r0, r0, #0x18            ; 0238BE70 000ca0e1
.loc_0238BE74:
	orr      r3, r2, r0, lsr #8       ; 0238BE74 203482e1
.loc_0238BE78:
	str      r1, [sp]                 ; 0238BE78 00108de5
	mov      r1, r4                   ; 0238BE7C 0410a0e1
	mov      r0, #1                   ; 0238BE80 0100a0e3
	mov      r2, #3                   ; 0238BE84 0320a0e3
	str      ip, [sp, #4]             ; 0238BE88 04c08de5
	bl       Sub_0238B138             ; 0238BE8C a9fcffeb
	cmp      r0, #0                   ; 0238BE90 000050e3
	bne      .loc_0238BEA4            ; 0238BE94 0200001a
	mov      r0, r4                   ; 0238BE98 0400a0e1
	mov      r1, #4                   ; 0238BE9C 0410a0e3
.loc_0238BEA0:
	bl       Ipc_0238B004             ; 0238BEA0 57fcffeb
.loc_0238BEA4:
	pop      {r1, r2, r3, r4, r5, lr} ; 0238BEA4 3e40bde8
	bx       lr                       ; 0238BEA8 1eff2fe1
	.word    0x03809BE4          ; 0238BEAC
	.word    0x03809BE4          ; 0238BEB0


Sub_0238BEB4::
; Contains a loop
; arm at 0x0238BEB4, 0x20C bytes
; calls: OsDisableIrq, Sub_0238B0C8, OsRestoreIrq, Ipc_0238B004, Sub_0238B0E4, Spi_0238C114, Spi_0238C178, Spi_0238C1B8 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0238BEB4 70402de9
	mov      r5, r0                   ; 0238BEB8 0050a0e1
	bl       OsDisableIrq             ; 0238BEBC 47eaffeb
	mov      r4, #1                   ; 0238BEC0 0140a0e3
	mov      r6, r0                   ; 0238BEC4 0060a0e1
	mov      r0, r4                   ; 0238BEC8 0400a0e1
	bl       Sub_0238B0C8             ; 0238BECC 7dfcffeb
	cmp      r0, #0                   ; 0238BED0 000050e3
	bne      .loc_0238BEF8            ; 0238BED4 0700001a
	mov      r0, r6                   ; 0238BED8 0600a0e1
	bl       OsRestoreIrq             ; 0238BEDC 44eaffeb
	ldr      r0, [r5, #4]             ; 0238BEE0 040095e5
	mov      r1, #4                   ; 0238BEE4 0410a0e3
.loc_0238BEE8:
	lsl      r0, r0, #0x10            ; 0238BEE8 0008a0e1
	lsr      r0, r0, #0x10            ; 0238BEEC 2008a0e1
	bl       Ipc_0238B004             ; 0238BEF0 43fcffeb
	b        .loc_0238C0B8            ; 0238BEF4 6f0000ea
.loc_0238BEF8:
	mov      r0, r4                   ; 0238BEF8 0400a0e1
	bl       Sub_0238B0E4             ; 0238BEFC 78fcffeb
	mov      r0, r6                   ; 0238BF00 0600a0e1
	bl       OsRestoreIrq             ; 0238BF04 3aeaffeb
	ldr      r0, [r5, #4]             ; 0238BF08 040095e5
	sub      r0, r0, #0x20            ; 0238BF0C 200040e2
	cmp      r0, #0xd                 ; 0238BF10 0d0050e3
	bhi      .loc_0238C088            ; 0238BF14 5b00008a
	add      r0, pc, r0, lsl #1       ; 0238BF18 80008fe0
	ldrh     r0, [r0, #4]             ; 0238BF1C b400d0e1
	add      pc, pc, r0               ; 0238BF20 00f08fe0
	.word    0x00200018          ; 0238BF24
	.word    0x00340028          ; 0238BF28
	.word    0x007C0058          ; 0238BF2C
	.word    0x00D400A8          ; 0238BF30
	.word    0x010C00F0          ; 0238BF34
	.word    0x011C0114          ; 0238BF38
	.word    0x0158014C          ; 0238BF3C
.loc_0238BF40:
	bl       Spi_0238C114             ; 0238BF40 730000eb
	b        .loc_0238C09C            ; 0238BF44 540000ea
.loc_0238BF48:
	bl       Spi_0238C178             ; 0238BF48 8a0000eb
	b        .loc_0238C09C            ; 0238BF4C 520000ea
.loc_0238BF50:
	ldr      r0, [r5, #0x10]          ; 0238BF50 100095e5
	bl       Spi_0238C1B8             ; 0238BF54 970000eb
	b        .loc_0238C09C            ; 0238BF58 4f0000ea
.loc_0238BF5C:
	bl       Spi_0238C0C0             ; 0238BF5C 570000eb
	cmp      r0, #0                   ; 0238BF60 000050e3
	bne      .loc_0238BF6C            ; 0238BF64 0000001a
	b        .loc_0238C050            ; 0238BF68 380000ea
.loc_0238BF6C:
	ldr      r0, [r5, #8]             ; 0238BF6C 080095e5
	ldr      r1, [r5, #0xc]           ; 0238BF70 0c1095e5
	ldr      r2, [r5, #0x10]          ; 0238BF74 102095e5
	bl       FirmwareRead             ; 0238BF78 a80000eb
	b        .loc_0238C09C            ; 0238BF7C 460000ea
.loc_0238BF80:
	bl       Spi_0238C0C0             ; 0238BF80 4e0000eb
	cmp      r0, #0                   ; 0238BF84 000050e3
	bne      .loc_0238BF90            ; 0238BF88 0000001a
	b        .loc_0238C050            ; 0238BF8C 2f0000ea
.loc_0238BF90:
	ldr      r0, [r5, #8]             ; 0238BF90 080095e5
	ldr      r1, [r5, #0xc]           ; 0238BF94 0c1095e5
	ldr      r2, [r5, #0x10]          ; 0238BF98 102095e5
	bl       Spi_0238C330             ; 0238BF9C e30000eb
	b        .loc_0238C09C            ; 0238BFA0 3d0000ea
.loc_0238BFA4:
	bl       Spi_0238C0E4             ; 0238BFA4 4e0000eb
	cmp      r0, #0                   ; 0238BFA8 000050e3
	bne      .loc_0238BFB4            ; 0238BFAC 0000001a
	b        .loc_0238C050            ; 0238BFB0 260000ea
.loc_0238BFB4:
	ldr      r1, [r5, #0xc]           ; 0238BFB4 0c1095e5
	ldr      r0, [r5, #8]             ; 0238BFB8 080095e5
	lsl      r1, r1, #0x10            ; 0238BFBC 0118a0e1
	ldr      r2, [r5, #0x10]          ; 0238BFC0 102095e5
	lsr      r1, r1, #0x10            ; 0238BFC4 2118a0e1
	bl       Spi_0238C434             ; 0238BFC8 190100eb
	b        .loc_0238C09C            ; 0238BFCC 320000ea
.loc_0238BFD0:
	bl       Spi_0238C0E4             ; 0238BFD0 430000eb
	cmp      r0, #0                   ; 0238BFD4 000050e3
	bne      .loc_0238BFE0            ; 0238BFD8 0000001a
	b        .loc_0238C050            ; 0238BFDC 1b0000ea
.loc_0238BFE0:
	ldr      r1, [r5, #0xc]           ; 0238BFE0 0c1095e5
	ldr      r0, [r5, #8]             ; 0238BFE4 080095e5
	lsl      r1, r1, #0x10            ; 0238BFE8 0118a0e1
	ldr      r2, [r5, #0x10]          ; 0238BFEC 102095e5
	lsr      r1, r1, #0x10            ; 0238BFF0 2118a0e1
	bl       Spi_0238C530             ; 0238BFF4 4d0100eb
	b        .loc_0238C09C            ; 0238BFF8 270000ea
.loc_0238BFFC:
	bl       Spi_0238C0E4             ; 0238BFFC 380000eb
	cmp      r0, #0                   ; 0238C000 000050e3
	bne      .loc_0238C00C            ; 0238C004 0000001a
	b        .loc_0238C050            ; 0238C008 100000ea
.loc_0238C00C:
	ldr      r0, [r5, #8]             ; 0238C00C 080095e5
	bl       Spi_0238C62C             ; 0238C010 850100eb
	b        .loc_0238C09C            ; 0238C014 200000ea
.loc_0238C018:
	bl       Spi_0238C0E4             ; 0238C018 310000eb
	cmp      r0, #0                   ; 0238C01C 000050e3
	bne      .loc_0238C028            ; 0238C020 0000001a
	b        .loc_0238C050            ; 0238C024 090000ea
.loc_0238C028:
	ldr      r0, [r5, #8]             ; 0238C028 080095e5
	bl       Spi_0238C6B0             ; 0238C02C 9f0100eb
	b        .loc_0238C09C            ; 0238C030 190000ea
.loc_0238C034:
	bl       Spi_0238C734             ; 0238C034 be0100eb
	b        .loc_0238C09C            ; 0238C038 170000ea
.loc_0238C03C:
	bl       Spi_0238C774             ; 0238C03C cc0100eb
	b        .loc_0238C09C            ; 0238C040 150000ea
.loc_0238C044:
	bl       Spi_0238C0E4             ; 0238C044 260000eb
	cmp      r0, #0                   ; 0238C048 000050e3
	bne      .loc_0238C06C            ; 0238C04C 0600001a
.loc_0238C050:
	ldr      r0, [r5, #4]             ; 0238C050 040095e5
	mov      r1, #3                   ; 0238C054 0310a0e3
	lsl      r0, r0, #0x10            ; 0238C058 0008a0e1
	lsr      r0, r0, #0x10            ; 0238C05C 2008a0e1
	bl       Ipc_0238B004             ; 0238C060 e7fbffeb
	mov      r0, r4                   ; 0238C064 0400a0e1
	b        .loc_0238C0B4            ; 0238C068 110000ea
.loc_0238C06C:
	bl       Spi_0238C7B4             ; 0238C06C d00100eb
	b        .loc_0238C09C            ; 0238C070 090000ea
.loc_0238C074:
	ldr      r0, [r5, #0x10]          ; 0238C074 100095e5
	bl       Spi_0238C7F4             ; 0238C078 dd0100eb
	b        .loc_0238C09C            ; 0238C07C 060000ea
.loc_0238C080:
	bl       Spi_0238C87C             ; 0238C080 fd0100eb
	b        .loc_0238C09C            ; 0238C084 040000ea
.loc_0238C088:
	mov      r0, r4                   ; 0238C088 0400a0e1
	bl       Sub_0238B0FC             ; 0238C08C 1afcffeb
	ldr      r0, [r5, #4]             ; 0238C090 040095e5
	mov      r1, r4                   ; 0238C094 0410a0e1
	b        .loc_0238BEE8            ; 0238C098 92ffffea
.loc_0238C09C:
	ldr      r0, [r5, #4]             ; 0238C09C 040095e5
	mov      r1, #0                   ; 0238C0A0 0010a0e3
	lsl      r0, r0, #0x10            ; 0238C0A4 0008a0e1
	lsr      r0, r0, #0x10            ; 0238C0A8 2008a0e1
	bl       Ipc_0238B004             ; 0238C0AC d4fbffeb
	mov      r0, #1                   ; 0238C0B0 0100a0e3
.loc_0238C0B4:
	bl       Sub_0238B0FC             ; 0238C0B4 10fcffeb
.loc_0238C0B8:
	pop      {r4, r5, r6, lr}         ; 0238C0B8 7040bde8
	bx       lr                       ; 0238C0BC 1eff2fe1

