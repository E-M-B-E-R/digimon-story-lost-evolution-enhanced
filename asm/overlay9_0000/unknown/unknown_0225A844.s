; unknown/unknown_0225A844.s  0x0225A844-0x0225C888  (unknown)
; Game/library logic not yet identified; grouped by address proximity. Categories are heuristic.

	.text


Sub_0225A844::
; Contains a loop
; arm at 0x0225A844, 0xC4 bytes
; calls: Memcpy_0225A7FC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225A844 70402de9
	mov      r4, r0                   ; 0225A848 0040a0e1
	mov      r6, #0                   ; 0225A84C 0060a0e3
	mvn      r5, #0                   ; 0225A850 0050e0e3
.loc_0225A854:
	ldr      r0, [r4, #0x58]          ; 0225A854 580094e5
	add      r0, r0, r6, lsl #2       ; 0225A858 060180e0
	ldr      r0, [r0, #0x14]          ; 0225A85C 140090e5
	cmp      r0, r5                   ; 0225A860 050050e1
	beq      .loc_0225A878            ; 0225A864 0300000a
	bl       ObjDestroy               ; 0225A868 4da9f8eb
	ldr      r0, [r4, #0x58]          ; 0225A86C 580094e5
	add      r0, r0, r6, lsl #2       ; 0225A870 060180e0
	str      r5, [r0, #0x14]          ; 0225A874 145080e5
.loc_0225A878:
	add      r6, r6, #1               ; 0225A878 016086e2
	cmp      r6, #3                   ; 0225A87C 030056e3
	blt      .loc_0225A854            ; 0225A880 f3ffffba
	mov      r6, #0                   ; 0225A884 0060a0e3
	mvn      r5, #0                   ; 0225A888 0050e0e3
.loc_0225A88C:
	ldr      r0, [r4, #0x58]          ; 0225A88C 580094e5
	add      r0, r0, r6, lsl #2       ; 0225A890 060180e0
	ldr      r0, [r0, #0x20]          ; 0225A894 200090e5
	cmp      r0, r5                   ; 0225A898 050050e1
	beq      .loc_0225A8B0            ; 0225A89C 0300000a
	bl       ObjDestroy               ; 0225A8A0 3fa9f8eb
	ldr      r0, [r4, #0x58]          ; 0225A8A4 580094e5
	add      r0, r0, r6, lsl #2       ; 0225A8A8 060180e0
	str      r5, [r0, #0x20]          ; 0225A8AC 205080e5
.loc_0225A8B0:
	add      r6, r6, #1               ; 0225A8B0 016086e2
	cmp      r6, #3                   ; 0225A8B4 030056e3
	blt      .loc_0225A88C            ; 0225A8B8 f3ffffba
	mov      r6, #0                   ; 0225A8BC 0060a0e3
	mvn      r5, #0                   ; 0225A8C0 0050e0e3
.loc_0225A8C4:
	ldr      r0, [r4, #0x58]          ; 0225A8C4 580094e5
	add      r0, r0, r6, lsl #2       ; 0225A8C8 060180e0
	ldr      r0, [r0, #0x2c]          ; 0225A8CC 2c0090e5
	cmp      r0, r5                   ; 0225A8D0 050050e1
	beq      .loc_0225A8E8            ; 0225A8D4 0300000a
	bl       ObjDestroy               ; 0225A8D8 31a9f8eb
	ldr      r0, [r4, #0x58]          ; 0225A8DC 580094e5
	add      r0, r0, r6, lsl #2       ; 0225A8E0 060180e0
	str      r5, [r0, #0x2c]          ; 0225A8E4 2c5080e5
.loc_0225A8E8:
	add      r6, r6, #1               ; 0225A8E8 016086e2
	cmp      r6, #6                   ; 0225A8EC 060056e3
	blt      .loc_0225A8C4            ; 0225A8F0 f3ffffba
	mov      r0, r4                   ; 0225A8F4 0400a0e1
	bl       Memcpy_0225A7FC          ; 0225A8F8 bfffffeb
	mov      r0, #0x6d                ; 0225A8FC 6d00a0e3
	bl       ImageFree                ; 0225A900 10b6f8eb
	pop      {r4, r5, r6, pc}         ; 0225A904 7080bde8


Sub_0225A908::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225A908, 0xC4 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225A908 f84f2de9
	sub      sp, sp, #0x40            ; 0225A90C 40d04de2
	; ptr 0x02260AD0
	ldr      r7, [pc, #0xac]          ; 0225A910 ac709fe5
	add      r5, sp, #0x28            ; 0225A914 28508de2
	mov      r4, r1                   ; 0225A918 0140a0e1
	mov      sb, r0                   ; 0225A91C 0090a0e1
	mov      r6, r5                   ; 0225A920 0560a0e1
	ldm      r7!, {r0, r1, r2, r3}    ; 0225A924 0f00b7e8
	stm      r5!, {r0, r1, r2, r3}    ; 0225A928 0f00a5e8
	ldm      r7, {r0, r1}             ; 0225A92C 030097e8
	; ptr 0x02260AE8
	ldr      fp, [pc, #0x90]          ; 0225A930 90b09fe5
	stm      r5, {r0, r1}             ; 0225A934 030085e8
	add      sl, sp, #0x10            ; 0225A938 10a08de2
	mov      r5, sl                   ; 0225A93C 0a50a0e1
	ldm      fp!, {r0, r1, r2, r3}    ; 0225A940 0f00bbe8
	stm      sl!, {r0, r1, r2, r3}    ; 0225A944 0f00aae8
	ldm      fp, {r0, r1}             ; 0225A948 03009be8
	stm      sl, {r0, r1}             ; 0225A94C 03008ae8
	mov      r7, #0                   ; 0225A950 0070a0e3
	and      r8, r4, #1               ; 0225A954 018004e2
	str      r4, [sb, #0x3c]          ; 0225A958 3c4089e5
	sub      r4, sp, #0xc             ; 0225A95C 0c404de2
	mov      fp, #0x3c                ; 0225A960 3cb0a0e3
	mov      sl, #0x44                ; 0225A964 44a0a0e3
.loc_0225A968:
	mul      r1, r7, sl               ; 0225A968 970a01e0
	ldr      r2, [sb, #0x38]          ; 0225A96C 382099e5
	rsb      r0, r7, r7, lsl #3       ; 0225A970 870167e0
	str      r0, [r2, r1]             ; 0225A974 010082e7
	add      r0, r2, r1               ; 0225A978 010082e0
	add      r0, r0, #0x14            ; 0225A97C 140080e2
	mov      lr, r5                   ; 0225A980 05e0a0e1
	cmp      r8, #0                   ; 0225A984 000058e3
	moveq    lr, r6                   ; 0225A988 06e0a001
	str      r0, [sp, #0xc]           ; 0225A98C 0c008de5
	mov      ip, r4                   ; 0225A990 04c0a0e1
	ldm      lr!, {r0, r1, r2, r3}    ; 0225A994 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 0225A998 0f00ace8
	ldm      lr, {r0, r1}             ; 0225A99C 03009ee8
	stm      ip, {r0, r1}             ; 0225A9A0 03008ce8
	mov      r0, fp                   ; 0225A9A4 0b00a0e1
	ldm      r4, {r1, r2, r3}         ; 0225A9A8 0e0094e8
	bl       CurveInit                ; 0225A9AC dff3f8eb
	add      r7, r7, #1               ; 0225A9B0 017087e2
	cmp      r7, #4                   ; 0225A9B4 040057e3
	blt      .loc_0225A968            ; 0225A9B8 eaffffba
	add      sp, sp, #0x40            ; 0225A9BC 40d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225A9C0 f88fbde8
	.word    0x02260AD0          ; 0225A9C4
	.word    0x02260AE8          ; 0225A9C8


Sub_0225A9CC::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225A9CC, 0x1EC bytes
; calls: Sub_0225AC0C
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225A9CC f04f2de9
	sub      sp, sp, #0x14            ; 0225A9D0 14d04de2
	mov      fp, r0                   ; 0225A9D4 00b0a0e1
	mov      r2, #0                   ; 0225A9D8 0020a0e3
	mov      r4, r1                   ; 0225A9DC 0140a0e1
	mov      r1, r2                   ; 0225A9E0 0210a0e1
	ldr      r0, [fp, #0x5c]          ; 0225A9E4 5c009be5
	str      r2, [sp, #0x10]          ; 0225A9E8 10208de5
	str      r1, [sp, #0xc]           ; 0225A9EC 0c108de5
	bl       Sub_0208D6EC             ; 0225A9F0 3dcbf8eb
	mov      r7, r0                   ; 0225A9F4 0070a0e1
	and      r0, r4, #8               ; 0225A9F8 080004e2
	str      r0, [sp, #8]             ; 0225A9FC 08008de5
	and      r0, r4, #0x100           ; 0225AA00 010c04e2
	str      r0, [sp, #4]             ; 0225AA04 04008de5
	and      r0, r4, #0x200           ; 0225AA08 020c04e2
	ldr      r5, [sp, #0x10]          ; 0225AA0C 10509de5
	and      r8, r4, #0x400           ; 0225AA10 018b04e2
	str      r0, [sp]                 ; 0225AA14 00008de5
.loc_0225AA18:
	ldr      r1, [fp, #0x38]          ; 0225AA18 38109be5
	mov      r0, #0x44                ; 0225AA1C 4400a0e3
	mla      r6, r5, r0, r1           ; 0225AA20 951026e0
	ldr      r0, [sp, #8]             ; 0225AA24 08009de5
	cmp      r0, #0                   ; 0225AA28 000050e3
	beq      .loc_0225AAD0            ; 0225AA2C 2700000a
	ldr      r0, [r6]                 ; 0225AA30 000096e5
	cmp      r0, #0                   ; 0225AA34 000050e3
	subgt    r0, r0, #1               ; 0225AA38 010040c2
	strgt    r0, [r6]                 ; 0225AA3C 000086c5
	bgt      .loc_0225AAD0            ; 0225AA40 220000ca
	bne      .loc_0225AA78            ; 0225AA44 0b00001a
	ldr      r0, [sp, #4]             ; 0225AA48 04009de5
	cmp      r0, #0                   ; 0225AA4C 000050e3
	bne      .loc_0225AA70            ; 0225AA50 0600001a
	cmp      r8, #0                   ; 0225AA54 000058e3
	beq      .loc_0225AA68            ; 0225AA58 0200000a
	beq      .loc_0225AA70            ; 0225AA5C 0300000a
	cmp      r5, #3                   ; 0225AA60 030055e3
	bne      .loc_0225AA70            ; 0225AA64 0100001a
.loc_0225AA68:
	mov      r0, #9                   ; 0225AA68 0900a0e3
	bl       SoundEffectPlay          ; 0225AA6C d8c5f8eb
.loc_0225AA70:
	mvn      r0, #0                   ; 0225AA70 0000e0e3
	str      r0, [r6]                 ; 0225AA74 000086e5
.loc_0225AA78:
	add      r0, r6, #0x14            ; 0225AA78 140086e2
	bl       CurveStep                ; 0225AA7C e8f3f8eb
	cmp      r0, #0                   ; 0225AA80 000050e3
	bne      .loc_0225AAD0            ; 0225AA84 1100001a
	ldr      r0, [r6]                 ; 0225AA88 000096e5
	cmn      r0, #1                   ; 0225AA8C 010070e3
	bne      .loc_0225AAC4            ; 0225AA90 0b00001a
	ldr      r0, [sp]                 ; 0225AA94 00009de5
	cmp      r0, #0                   ; 0225AA98 000050e3
	bne      .loc_0225AABC            ; 0225AA9C 0600001a
	cmp      r8, #0                   ; 0225AAA0 000058e3
	beq      .loc_0225AAB4            ; 0225AAA4 0200000a
	beq      .loc_0225AABC            ; 0225AAA8 0300000a
	cmp      r5, #3                   ; 0225AAAC 030055e3
	bne      .loc_0225AABC            ; 0225AAB0 0100001a
.loc_0225AAB4:
	ldr      r0, [pc, #0xf8]          ; 0225AAB4 f8009fe5
	bl       SoundEffectPlay          ; 0225AAB8 c5c5f8eb
.loc_0225AABC:
	mvn      r0, #1                   ; 0225AABC 0100e0e3
	str      r0, [r6]                 ; 0225AAC0 000086e5
.loc_0225AAC4:
	ldr      r0, [sp, #0x10]          ; 0225AAC4 10009de5
	add      r0, r0, #1               ; 0225AAC8 010080e2
	str      r0, [sp, #0x10]          ; 0225AACC 10008de5
.loc_0225AAD0:
	ldr      r0, [fp, #0x3c]          ; 0225AAD0 3c009be5
	tst      r0, #4                   ; 0225AAD4 040010e3
	beq      .loc_0225AB20            ; 0225AAD8 1000000a
	cmp      r5, #3                   ; 0225AADC 030055e3
	bne      .loc_0225AB00            ; 0225AAE0 0600001a
	ldr      r1, [r6, #0x34]          ; 0225AAE4 341096e5
	ldr      r2, [r6, #0x38]          ; 0225AAE8 382096e5
	mov      r0, fp                   ; 0225AAEC 0b00a0e1
	rsb      r1, r1, #0               ; 0225AAF0 001061e2
	rsb      r2, r2, #0               ; 0225AAF4 002062e2
	mov      r3, #1                   ; 0225AAF8 0130a0e3
	bl       Sub_0225AC0C             ; 0225AAFC 420000eb
.loc_0225AB00:
	mov      r2, #1                   ; 0225AB00 0120a0e3
.loc_0225AB04:
	ldr      r1, [r6, #0x34]          ; 0225AB04 341096e5
	add      r0, r7, r2, lsl #1       ; 0225AB08 820087e0
	add      r2, r2, #1               ; 0225AB0C 012082e2
	strh     r1, [r0, #-2]            ; 0225AB10 b21040e1
	cmp      r2, #0xc0                ; 0225AB14 c00052e3
	blt      .loc_0225AB04            ; 0225AB18 f9ffffba
	b        .loc_0225AB84            ; 0225AB1C 180000ea
.loc_0225AB20:
	lsl      sb, r5, #5               ; 0225AB20 8592a0e1
	mov      sl, #0                   ; 0225AB24 00a0a0e3
	mvn      r4, #0                   ; 0225AB28 0040e0e3
.loc_0225AB2C:
	add      r0, r6, sl, lsl #2       ; 0225AB2C 0a0186e0
	ldr      r0, [r0, #8]             ; 0225AB30 080090e5
	cmp      r0, r4                   ; 0225AB34 040050e1
	beq      .loc_0225AB58            ; 0225AB38 0600000a
	ldr      r1, [r6, #0x34]          ; 0225AB3C 341096e5
	ldr      r2, [r6, #0x38]          ; 0225AB40 382096e5
	rsb      r1, r1, #0xa0            ; 0225AB44 a01061e2
	add      r1, r1, sl, lsl #3       ; 0225AB48 8a1181e0
	rsb      r2, r2, #0x19            ; 0225AB4C 192062e2
	add      r2, r2, sb               ; 0225AB50 092082e0
	bl       ObjSetPosition           ; 0225AB54 c2a8f8eb
.loc_0225AB58:
	add      sl, sl, #1               ; 0225AB58 01a08ae2
	cmp      sl, #3                   ; 0225AB5C 03005ae3
	blt      .loc_0225AB2C            ; 0225AB60 f1ffffba
	mov      r3, #0                   ; 0225AB64 0030a0e3
	add      r1, r7, sb, lsl #1       ; 0225AB68 891087e0
.loc_0225AB6C:
	ldr      r2, [r6, #0x34]          ; 0225AB6C 342096e5
	add      r0, r1, r3, lsl #1       ; 0225AB70 830081e0
	strh     r2, [r0, #0x2e]          ; 0225AB74 be22c0e1
	add      r3, r3, #1               ; 0225AB78 013083e2
	cmp      r3, #0x20                ; 0225AB7C 200053e3
	blt      .loc_0225AB6C            ; 0225AB80 f9ffffba
.loc_0225AB84:
	add      r5, r5, #1               ; 0225AB84 015085e2
	cmp      r5, #4                   ; 0225AB88 040055e3
	blt      .loc_0225AA18            ; 0225AB8C a1ffffba
	ldr      r0, [fp, #0x5c]          ; 0225AB90 5c009be5
	bl       Sub_0208D72C             ; 0225AB94 e4caf8eb
	ldr      r0, [sp, #0x10]          ; 0225AB98 10009de5
	cmp      r0, #4                   ; 0225AB9C 040050e3
	moveq    r0, #1                   ; 0225ABA0 0100a003
	streq    r0, [sp, #0xc]           ; 0225ABA4 0c008d05
	ldr      r0, [sp, #0xc]           ; 0225ABA8 0c009de5
	add      sp, sp, #0x14            ; 0225ABAC 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225ABB0 f08fbde8
	.word    0x00000106          ; 0225ABB4


Sub_0225ABB8::
; Leaf function (calls nothing)
; arm at 0x0225ABB8, 0x54 bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [r0, #0x58]          ; 0225ABB8 583090e5
	ldr      r1, [r3, #8]             ; 0225ABBC 081093e5
	ldr      r2, [r3, #0xc]           ; 0225ABC0 0c2093e5
	cmp      r2, r1                   ; 0225ABC4 010052e1
	moveq    r0, #1                   ; 0225ABC8 0100a003
	bxeq     lr                       ; 0225ABCC 1eff2f01
	bge      .loc_0225AC04            ; 0225ABD0 0b0000aa
	ldr      r1, [r3, #0x10]          ; 0225ABD4 101093e5
	add      r1, r2, r1               ; 0225ABD8 011082e0
	str      r1, [r3, #0xc]           ; 0225ABDC 0c1083e5
	ldr      r2, [r0, #0x58]          ; 0225ABE0 582090e5
	ldr      r1, [r2, #8]             ; 0225ABE4 081092e5
	ldr      r0, [r2, #0xc]           ; 0225ABE8 0c0092e5
	cmp      r0, r1                   ; 0225ABEC 010050e1
	strgt    r1, [r2, #0xc]           ; 0225ABF0 0c1082c5
	bgt      .loc_0225AC04            ; 0225ABF4 020000ca
	cmp      r0, #0                   ; 0225ABF8 000050e3
	movlt    r0, #0                   ; 0225ABFC 0000a0b3
	strlt    r0, [r2, #0xc]           ; 0225AC00 0c0082b5
.loc_0225AC04:
	mov      r0, #0                   ; 0225AC04 0000a0e3
	bx       lr                       ; 0225AC08 1eff2fe1


Sub_0225AC0C::
; Contains a loop
; arm at 0x0225AC0C, 0xC0 bytes
; calls: Memcpy_0225AEEC
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225AC0C f04f2de9
	sub      sp, sp, #0xc             ; 0225AC10 0cd04de2
	mov      sl, r0                   ; 0225AC14 00a0a0e1
	ldr      r0, [sl, #0x58]          ; 0225AC18 58009ae5
	mov      r4, r1                   ; 0225AC1C 0140a0e1
	add      r6, sp, #0               ; 0225AC20 00608de2
	mov      sb, r2                   ; 0225AC24 0290a0e1
	ldr      r0, [r0, #0xc]           ; 0225AC28 0c0090e5
	mov      r2, r6                   ; 0225AC2C 0620a0e1
	mov      r1, #6                   ; 0225AC30 0610a0e3
	mov      r8, r3                   ; 0225AC34 0380a0e1
	bl       Memcpy_0225AEEC          ; 0225AC38 ab0000eb
	add      r5, r4, #0x91            ; 0225AC3C 915084e2
	mov      r7, #0                   ; 0225AC40 0070a0e3
	mov      fp, #2                   ; 0225AC44 02b0a0e3
	mvn      r4, #0                   ; 0225AC48 0040e0e3
.loc_0225AC4C:
	ldr      r0, [sl, #0x58]          ; 0225AC4C 58009ae5
	add      r0, r0, r7, lsl #2       ; 0225AC50 070180e0
	ldr      r0, [r0, #0x2c]          ; 0225AC54 2c0090e5
	cmp      r0, r4                   ; 0225AC58 040050e1
	beq      .loc_0225ACB8            ; 0225AC5C 1500000a
	lsl      r1, r7, #1               ; 0225AC60 8710a0e1
	ldrsh    r1, [r6, r1]             ; 0225AC64 f11096e1
	cmp      r1, r4                   ; 0225AC68 040051e1
	cmpne    r8, #0                   ; 0225AC6C 00005813
	beq      .loc_0225ACB0            ; 0225AC70 0e00000a
	mov      r1, fp                   ; 0225AC74 0b10a0e1
	bl       ObjFlagsClear            ; 0225AC78 0ba9f8eb
	ldr      r0, [sl, #0x58]          ; 0225AC7C 58009ae5
	lsl      r1, r7, #1               ; 0225AC80 8710a0e1
	add      r0, r0, r7, lsl #2       ; 0225AC84 070180e0
	ldr      r0, [r0, #0x2c]          ; 0225AC88 2c0090e5
	ldrsh    r1, [r6, r1]             ; 0225AC8C f11096e1
	bl       ObjSetAnim               ; 0225AC90 9aa8f8eb
	ldr      r0, [sl, #0x58]          ; 0225AC94 58009ae5
	add      r1, r5, r7, lsl #4       ; 0225AC98 071285e0
	add      r0, r0, r7, lsl #2       ; 0225AC9C 070180e0
	ldr      r0, [r0, #0x2c]          ; 0225ACA0 2c0090e5
	add      r2, sb, #0x8c            ; 0225ACA4 8c2089e2
	bl       ObjSetPosition           ; 0225ACA8 6da8f8eb
	b        .loc_0225ACB8            ; 0225ACAC 010000ea
.loc_0225ACB0:
	mov      r1, #2                   ; 0225ACB0 0210a0e3
	bl       ObjFlagsSet              ; 0225ACB4 f2a8f8eb
.loc_0225ACB8:
	add      r7, r7, #1               ; 0225ACB8 017087e2
	cmp      r7, #6                   ; 0225ACBC 060057e3
	blt      .loc_0225AC4C            ; 0225ACC0 e1ffffba
	add      sp, sp, #0xc             ; 0225ACC4 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225ACC8 f08fbde8


Memcpy_0225ACCC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225ACCC, 0x7C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225ACCC f84f2de9
	mov      fp, #2                   ; 0225ACD0 02b0a0e3
	mov      sl, r0                   ; 0225ACD4 00a0a0e1
	mov      sb, r2                   ; 0225ACD8 0290a0e1
	mov      r8, r3                   ; 0225ACDC 0380a0e1
	mov      r7, #0                   ; 0225ACE0 0070a0e3
	add      r5, r1, #0xc1            ; 0225ACE4 c15081e2
	mov      r6, fp                   ; 0225ACE8 0b60a0e1
	mvn      r4, #0                   ; 0225ACEC 0040e0e3
.loc_0225ACF0:
	ldr      r0, [sl, #0x58]          ; 0225ACF0 58009ae5
	add      r0, r0, r7, lsl #2       ; 0225ACF4 070180e0
	ldr      r0, [r0, #0x14]          ; 0225ACF8 140090e5
	cmp      r0, r4                   ; 0225ACFC 040050e1
	beq      .loc_0225AD38            ; 0225AD00 0c00000a
	cmp      r8, #0                   ; 0225AD04 000058e3
	beq      .loc_0225AD30            ; 0225AD08 0800000a
	mov      r1, r6                   ; 0225AD0C 0610a0e1
	bl       ObjFlagsClear            ; 0225AD10 e5a8f8eb
	ldr      r0, [sl, #0x58]          ; 0225AD14 58009ae5
	add      r1, r5, r7, lsl #4       ; 0225AD18 071285e0
	add      r0, r0, r7, lsl #2       ; 0225AD1C 070180e0
	ldr      r0, [r0, #0x14]          ; 0225AD20 140090e5
	add      r2, sb, #0x34            ; 0225AD24 342089e2
	bl       ObjSetPosition           ; 0225AD28 4da8f8eb
	b        .loc_0225AD38            ; 0225AD2C 010000ea
.loc_0225AD30:
	mov      r1, fp                   ; 0225AD30 0b10a0e1
	bl       ObjFlagsSet              ; 0225AD34 d2a8f8eb
.loc_0225AD38:
	add      r7, r7, #1               ; 0225AD38 017087e2
	cmp      r7, #3                   ; 0225AD3C 030057e3
	blt      .loc_0225ACF0            ; 0225AD40 eaffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225AD44 f88fbde8


Memcpy_0225AD48::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225AD48, 0x7C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225AD48 f84f2de9
	mov      fp, #2                   ; 0225AD4C 02b0a0e3
	mov      sl, r0                   ; 0225AD50 00a0a0e1
	mov      sb, r2                   ; 0225AD54 0290a0e1
	mov      r8, r3                   ; 0225AD58 0380a0e1
	mov      r7, #0                   ; 0225AD5C 0070a0e3
	add      r5, r1, #0xc1            ; 0225AD60 c15081e2
	mov      r6, fp                   ; 0225AD64 0b60a0e1
	mvn      r4, #0                   ; 0225AD68 0040e0e3
.loc_0225AD6C:
	ldr      r0, [sl, #0x58]          ; 0225AD6C 58009ae5
	add      r0, r0, r7, lsl #2       ; 0225AD70 070180e0
	ldr      r0, [r0, #0x20]          ; 0225AD74 200090e5
	cmp      r0, r4                   ; 0225AD78 040050e1
	beq      .loc_0225ADB4            ; 0225AD7C 0c00000a
	cmp      r8, #0                   ; 0225AD80 000058e3
	beq      .loc_0225ADAC            ; 0225AD84 0800000a
	mov      r1, r6                   ; 0225AD88 0610a0e1
	bl       ObjFlagsClear            ; 0225AD8C c6a8f8eb
	ldr      r0, [sl, #0x58]          ; 0225AD90 58009ae5
	add      r1, r5, r7, lsl #4       ; 0225AD94 071285e0
	add      r0, r0, r7, lsl #2       ; 0225AD98 070180e0
	ldr      r0, [r0, #0x20]          ; 0225AD9C 200090e5
	add      r2, sb, #0x5c            ; 0225ADA0 5c2089e2
	bl       ObjSetPosition           ; 0225ADA4 2ea8f8eb
	b        .loc_0225ADB4            ; 0225ADA8 010000ea
.loc_0225ADAC:
	mov      r1, fp                   ; 0225ADAC 0b10a0e1
	bl       ObjFlagsSet              ; 0225ADB0 b3a8f8eb
.loc_0225ADB4:
	add      r7, r7, #1               ; 0225ADB4 017087e2
	cmp      r7, #3                   ; 0225ADB8 030057e3
	blt      .loc_0225AD6C            ; 0225ADBC eaffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225ADC0 f88fbde8


Sub_0225ADC4::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225ADC4, 0xAC bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0225ADC4 f8402de9
	mov      r4, r0                   ; 0225ADC8 0040a0e1
	cmp      r1, #0                   ; 0225ADCC 000051e3
	mov      r7, #0                   ; 0225ADD0 0070a0e3
	mov      r6, #2                   ; 0225ADD4 0260a0e3
	mvn      r5, #0                   ; 0225ADD8 0050e0e3
	beq      .loc_0225AE2C            ; 0225ADDC 1200000a
.loc_0225ADE0:
	add      r0, r4, r7, lsl #2       ; 0225ADE0 070184e0
	ldr      r0, [r0, #0x44]          ; 0225ADE4 440090e5
	cmp      r0, r5                   ; 0225ADE8 050050e1
	beq      .loc_0225ADF8            ; 0225ADEC 0100000a
	mov      r1, r6                   ; 0225ADF0 0610a0e1
	bl       ObjFlagsClear            ; 0225ADF4 aca8f8eb
.loc_0225ADF8:
	add      r7, r7, #1               ; 0225ADF8 017087e2
	cmp      r7, #3                   ; 0225ADFC 030057e3
	blt      .loc_0225ADE0            ; 0225AE00 f6ffffba
	mov      r5, #2                   ; 0225AE04 0250a0e3
	ldr      r0, [r4, #0x50]          ; 0225AE08 500094e5
	mov      r1, r5                   ; 0225AE0C 0510a0e1
	bl       ObjFlagsClear            ; 0225AE10 a5a8f8eb
	ldr      r0, [r4, #0x54]          ; 0225AE14 540094e5
	mov      r1, r5                   ; 0225AE18 0510a0e1
	bl       ObjFlagsClear            ; 0225AE1C a2a8f8eb
	add      r0, r5, #0x100           ; 0225AE20 010c85e2
	bl       SoundEffectPlay          ; 0225AE24 eac4f8eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0225AE28 f880bde8
.loc_0225AE2C:
	add      r0, r4, r7, lsl #2       ; 0225AE2C 070184e0
	ldr      r0, [r0, #0x44]          ; 0225AE30 440090e5
	cmp      r0, r5                   ; 0225AE34 050050e1
	beq      .loc_0225AE44            ; 0225AE38 0100000a
	mov      r1, r6                   ; 0225AE3C 0610a0e1
	bl       ObjFlagsSet              ; 0225AE40 8fa8f8eb
.loc_0225AE44:
	add      r7, r7, #1               ; 0225AE44 017087e2
	cmp      r7, #3                   ; 0225AE48 030057e3
	blt      .loc_0225AE2C            ; 0225AE4C f6ffffba
	mov      r5, #2                   ; 0225AE50 0250a0e3
	ldr      r0, [r4, #0x50]          ; 0225AE54 500094e5
	mov      r1, r5                   ; 0225AE58 0510a0e1
	bl       ObjFlagsSet              ; 0225AE5C 88a8f8eb
	ldr      r0, [r4, #0x54]          ; 0225AE60 540094e5
	mov      r1, r5                   ; 0225AE64 0510a0e1
	bl       ObjFlagsSet              ; 0225AE68 85a8f8eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0225AE6C f880bde8


Sub_0225AE70::
; General logic (not yet identified)
; arm at 0x0225AE70, 0x7C bytes
; calls: Sub_0225A844
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225AE70 38402de9
	bl       TaskGetCurrent           ; 0225AE74 b178f8eb
	mov      r4, r0                   ; 0225AE78 0040a0e1
	bl       Sub_0225A844             ; 0225AE7C 70feffeb
	mov      r2, #0                   ; 0225AE80 0020a0e3
	ldr      r0, [r4, #0x2c]          ; 0225AE84 2c0094e5
	ldr      r1, [r4, #0x30]          ; 0225AE88 301094e5
	mov      r3, r2                   ; 0225AE8C 0230a0e1
	bl       BgSetScroll              ; 0225AE90 2e93f8eb
	ldr      r5, [r4, #0x38]          ; 0225AE94 385094e5
	cmp      r5, #0                   ; 0225AE98 000055e3
	beq      .loc_0225AEA4            ; 0225AE9C 0000000a
	bl       AllocCountDec            ; 0225AEA0 a27cf8eb
.loc_0225AEA4:
	ldr      r0, [pc, #0x38]          ; 0225AEA4 38009fe5
	mov      r1, r5                   ; 0225AEA8 0510a0e1
	ldr      r0, [r0]                 ; 0225AEAC 000090e5
	bl       HeapFree                 ; 0225AEB0 1136f7eb
	ldr      r4, [r4, #0x58]          ; 0225AEB4 584094e5
	cmp      r4, #0                   ; 0225AEB8 000054e3
	beq      .loc_0225AEC4            ; 0225AEBC 0000000a
	bl       AllocCountDec            ; 0225AEC0 9a7cf8eb
.loc_0225AEC4:
	ldr      r0, [pc, #0x18]          ; 0225AEC4 18009fe5
	mov      r1, r4                   ; 0225AEC8 0410a0e1
	ldr      r0, [r0]                 ; 0225AECC 000090e5
	bl       HeapFree                 ; 0225AED0 0936f7eb
	ldr      r0, [pc, #0xc]           ; 0225AED4 0c009fe5
	mov      r1, #0                   ; 0225AED8 0010a0e3
	str      r1, [r0]                 ; 0225AEDC 001080e5
	pop      {r3, r4, r5, pc}         ; 0225AEE0 3880bde8
	.word    0x02173614          ; 0225AEE4
	.word    0x02263EA0          ; 0225AEE8


Memcpy_0225AEEC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225AEEC, 0x74 bytes, class: memcpy
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0225AEEC f0412de9
	subs     ip, r1, #1               ; 0225AEF0 01c051e2
	bmi      .loc_0225AF44            ; 0225AEF4 1200004a
	ldr      r6, [pc, #0x5c]          ; 0225AEF8 5c609fe5
	mvn      r3, #0                   ; 0225AEFC 0030e0e3
	mov      r5, #0xa                 ; 0225AF00 0a50a0e3
.loc_0225AF04:
	smull    lr, r8, r6, r0           ; 0225AF04 96e0c8e0
	lsr      r4, r0, #0x1f            ; 0225AF08 a04fa0e1
	add      r8, r4, r8, asr #2       ; 0225AF0C 488184e0
	smull    lr, r4, r5, r8           ; 0225AF10 95e8c4e0
	mov      r7, r0                   ; 0225AF14 0070a0e1
	sub      r8, r0, lr               ; 0225AF18 0e8040e0
	smull    r4, r0, r6, r7           ; 0225AF1C 9647c0e0
	lsr      r4, r7, #0x1f            ; 0225AF20 a74fa0e1
	adds     r0, r4, r0, asr #2       ; 0225AF24 400194e0
	cmpeq    r8, #0                   ; 0225AF28 00005803
	lslne    r4, ip, #1               ; 0225AF2C 8c40a011
	strhne   r8, [r2, r4]             ; 0225AF30 b4808211
	lsleq    r4, ip, #1               ; 0225AF34 8c40a001
	strheq   r3, [r2, r4]             ; 0225AF38 b4308201
	subs     ip, ip, #1               ; 0225AF3C 01c05ce2
	bpl      .loc_0225AF04            ; 0225AF40 efffff5a
.loc_0225AF44:
	add      r1, r2, r1, lsl #1       ; 0225AF44 811082e0
	ldrsh    r0, [r1, #-2]            ; 0225AF48 f20051e1
	cmn      r0, #1                   ; 0225AF4C 010070e3
	moveq    r0, #0                   ; 0225AF50 0000a003
	strheq   r0, [r1, #-2]            ; 0225AF54 b2004101
	pop      {r4, r5, r6, r7, r8, pc} ; 0225AF58 f081bde8
	.word    0x66666667          ; 0225AF5C


Sub_0225AF60::
; Leaf function (calls nothing)
; arm at 0x0225AF60, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0225AF60 10009fe5
	ldr      r0, [r0]                 ; 0225AF64 000090e5
	cmp      r0, #0                   ; 0225AF68 000050e3
	moveq    r0, #1                   ; 0225AF6C 0100a003
	movne    r0, #0                   ; 0225AF70 0000a013
	bx       lr                       ; 0225AF74 1eff2fe1
	.word    0x02263EA0          ; 0225AF78


Sub_0225AF7C::
; Leaf function (calls nothing)
; arm at 0x0225AF7C, 0x30 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x24]          ; 0225AF7C 24009fe5
	ldr      r0, [r0]                 ; 0225AF80 000090e5
	cmp      r0, #0                   ; 0225AF84 000050e3
	beq      .loc_0225AF98            ; 0225AF88 0200000a
	ldr      r0, [r0, #0x1c]          ; 0225AF8C 1c0090e5
	tst      r0, #0x80                ; 0225AF90 800010e3
	beq      .loc_0225AFA0            ; 0225AF94 0100000a
.loc_0225AF98:
	mov      r0, #1                   ; 0225AF98 0100a0e3
	bx       lr                       ; 0225AF9C 1eff2fe1
.loc_0225AFA0:
	mov      r0, #0                   ; 0225AFA0 0000a0e3
	bx       lr                       ; 0225AFA4 1eff2fe1
	.word    0x02263EA0          ; 0225AFA8


Sub_0225AFAC::
; Leaf function (calls nothing)
; arm at 0x0225AFAC, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0225AFAC 10009fe5
	ldr      r1, [r0]                 ; 0225AFB0 001090e5
	cmp      r1, #0                   ; 0225AFB4 000051e3
	movne    r0, #0x190               ; 0225AFB8 190ea013
	strne    r0, [r1, #0x24]          ; 0225AFBC 24008115
	bx       lr                       ; 0225AFC0 1eff2fe1
	.word    0x02263EA0          ; 0225AFC4


Sub_0225AFC8::
; Uses multiply instructions
; arm at 0x0225AFC8, 0x1A0 bytes
; calls: Thunk_02256558, Sub_022565A0, Sub_0225E998
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0225AFC8 f0472de9
	mov      r5, r0                   ; 0225AFCC 0050a0e1
	bl       Thunk_02256558           ; 0225AFD0 60edffeb
	ldr      r0, [r0, #0x38]          ; 0225AFD4 380090e5
	bl       Sub_020E27AC             ; 0225AFD8 f31dfaeb
	mov      r7, r0                   ; 0225AFDC 0070a0e1
	mov      r0, #0x10                ; 0225AFE0 1000a0e3
	bl       Sub_022565A0             ; 0225AFE4 6dedffeb
	mov      r6, r0                   ; 0225AFE8 0060a0e1
	mov      r0, #0x40                ; 0225AFEC 4000a0e3
	bl       Sub_022565A0             ; 0225AFF0 6aedffeb
	mov      r8, r0                   ; 0225AFF4 0080a0e1
	mov      r0, #0x80                ; 0225AFF8 8000a0e3
	bl       Sub_022565A0             ; 0225AFFC 67edffeb
	mov      sb, r0                   ; 0225B000 0090a0e1
	mov      r0, #0x100               ; 0225B004 010ca0e3
	bl       Sub_022565A0             ; 0225B008 64edffeb
	mov      r4, #0                   ; 0225B00C 0040a0e3
	mov      r1, #1                   ; 0225B010 0110a0e3
	str      r1, [r5]                 ; 0225B014 001085e5
	mov      r1, #3                   ; 0225B018 0310a0e3
	str      r1, [r5, #0xc]           ; 0225B01C 0c1085e5
	str      r4, [r5, #8]             ; 0225B020 084085e5
	strh     r4, [r5, #0x10]          ; 0225B024 b041c5e1
	strh     r4, [r5, #0x12]          ; 0225B028 b241c5e1
	mov      sl, r0                   ; 0225B02C 00a0a0e1
	ldr      r0, [r7, #8]             ; 0225B030 080097e5
	bl       Sub_0210CD64             ; 0225B034 4ac7faeb
	str      r0, [r5, #4]             ; 0225B038 040085e5
	cmp      r6, #0                   ; 0225B03C 000056e3
	ldrshne  r0, [r6, #0xe]           ; 0225B040 fe00d611
	mov      r7, #0x64                ; 0225B044 6470a0e3
	strhne   r0, [r5, #0x14]          ; 0225B048 b401c511
	ldrshne  r4, [r6, #0xc]           ; 0225B04C fc40d611
	ldrshne  r0, [r6, #0x10]          ; 0225B050 f001d611
	strheq   r4, [r5, #0x14]          ; 0225B054 b441c501
	moveq    r0, r4                   ; 0225B058 0400a001
	cmp      sl, #0                   ; 0225B05C 00005ae3
	ldrshne  r1, [sl, #0xe]           ; 0225B060 fe10da11
	strhne   r1, [r5, #0x18]          ; 0225B064 b811c511
	ldrshne  r2, [sl, #0x12]          ; 0225B068 f221da11
	ldrshne  r3, [sl, #0x10]          ; 0225B06C f031da11
	moveq    r2, #0                   ; 0225B070 0020a003
	strheq   r2, [r5, #0x18]          ; 0225B074 b821c501
	ldrsh    r1, [r8, #0xe]           ; 0225B078 fe10d8e1
	moveq    r3, r2                   ; 0225B07C 0230a001
	strh     r1, [r5, #0x1a]          ; 0225B080 ba11c5e1
	ldrsh    r1, [r8, #0x10]          ; 0225B084 f011d8e1
	ldrsh    sl, [r8, #0xc]           ; 0225B088 fca0d8e1
	ldrsh    r8, [r8, #0x12]          ; 0225B08C f281d8e1
	ldrsh    r6, [sb, #0xe]           ; 0225B090 fe60d9e1
	add      r0, r0, r1               ; 0225B094 010080e0
	add      r1, sl, r8               ; 0225B098 08108ae0
	strh     r6, [r5, #0x16]          ; 0225B09C b661c5e1
	ldrsh    r6, [sb, #0x10]          ; 0225B0A0 f061d9e1
	ldrsh    sl, [sb, #0x12]          ; 0225B0A4 f2a1d9e1
	ldrsh    r8, [sb, #0xc]           ; 0225B0A8 fc80d9e1
	add      r0, r6, r0               ; 0225B0AC 000086e0
	add      r6, r3, r0               ; 0225B0B0 006083e0
	mul      r0, r6, r7               ; 0225B0B4 960700e0
	add      r3, sl, r8               ; 0225B0B8 08308ae0
	add      r1, r4, r1               ; 0225B0BC 011084e0
	add      r1, r3, r1               ; 0225B0C0 011083e0
	add      r1, r2, r1               ; 0225B0C4 011082e0
	bl       MathSdivSoft             ; 0225B0C8 a623f7eb
	strh     r0, [r5, #0x1c]          ; 0225B0CC bc01c5e1
	ldrsh    r0, [r5, #0x1c]          ; 0225B0D0 fc01d5e1
	cmp      r0, #0                   ; 0225B0D4 000050e3
	bne      .loc_0225B0E8            ; 0225B0D8 0200001a
	cmp      r6, #0                   ; 0225B0DC 000056e3
	movgt    r0, #1                   ; 0225B0E0 0100a0c3
	strhgt   r0, [r5, #0x1c]          ; 0225B0E4 bc01c5c1
.loc_0225B0E8:
	ldrsh    r0, [r5, #0x1c]          ; 0225B0E8 fc01d5e1
	cmp      r0, #0x64                ; 0225B0EC 640050e3
	movge    r0, #0x64                ; 0225B0F0 6400a0a3
	strhge   r0, [r5, #0x1c]          ; 0225B0F4 bc01c5a1
	bge      .loc_0225B108            ; 0225B0F8 020000aa
	cmp      r0, #0                   ; 0225B0FC 000050e3
	movle    r0, #0                   ; 0225B100 0000a0d3
	strhle   r0, [r5, #0x1c]          ; 0225B104 bc01c5d1
.loc_0225B108:
	bl       Sub_0225E998             ; 0225B108 220e00eb
	ldr      r3, [pc, #0x4c]          ; 0225B10C 4c309fe5
	lsr      r1, r0, #0x1f            ; 0225B110 a01fa0e1
	smull    r2, r4, r3, r0           ; 0225B114 9320c4e0
	add      r4, r0, r4               ; 0225B118 044080e0
	add      r4, r1, r4, asr #5       ; 0225B11C c44281e0
	strh     r4, [r5, #0x1e]          ; 0225B120 be41c5e1
	bl       TamerPointsGet           ; 0225B124 d649f9eb
	ldrsh    r3, [r5, #0x1c]          ; 0225B128 fc31d5e1
	ldrsh    r2, [r5, #0x1e]          ; 0225B12C fe21d5e1
	ldr      r1, [pc, #0x2c]          ; 0225B130 2c109fe5
	str      r0, [r5, #0x24]          ; 0225B134 240085e5
	add      r2, r3, r2               ; 0225B138 022083e0
	add      r0, r0, r2               ; 0225B13C 020080e0
	str      r0, [r5, #0x28]          ; 0225B140 280085e5
	cmp      r0, r1                   ; 0225B144 010050e1
	strgt    r1, [r5, #0x28]          ; 0225B148 281085c5
	popgt    {r4, r5, r6, r7, r8, sb, sl, pc} ; 0225B14C f087bdc8
	cmp      r0, #0                   ; 0225B150 000050e3
	movlt    r0, #0                   ; 0225B154 0000a0b3
	strlt    r0, [r5, #0x28]          ; 0225B158 280085b5
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0225B15C f087bde8
	.word    0x88888889          ; 0225B160
	.word    0x000F423F          ; 0225B164


Sub_0225B168::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225B168, 0x2B8 bytes
; calls: Sub_022565A0, Thunk_02256558, Sub_0225B420
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225B168 f84f2de9
	sub      sp, sp, #0x18            ; 0225B16C 18d04de2
	mov      r6, #0                   ; 0225B170 0060a0e3
	mov      r1, r6                   ; 0225B174 0610a0e1
	mov      r2, #0x30                ; 0225B178 3020a0e3
	mov      sl, r0                   ; 0225B17C 00a0a0e1
	bl       MiCpuFill8               ; 0225B180 80b3f6eb
	bl       Sub_020E2718             ; 0225B184 631dfaeb
	mov      r0, #0x40                ; 0225B188 4000a0e3
	bl       Sub_022565A0             ; 0225B18C 03edffeb
	mov      r4, r0                   ; 0225B190 0040a0e1
	mov      r0, #0x80                ; 0225B194 8000a0e3
	bl       Sub_022565A0             ; 0225B198 00edffeb
	mov      fp, r0                   ; 0225B19C 00b0a0e1
	mov      r0, #0x10                ; 0225B1A0 1000a0e3
	bl       Sub_022565A0             ; 0225B1A4 fdecffeb
	mov      r7, r0                   ; 0225B1A8 0070a0e1
	bl       Thunk_02256558           ; 0225B1AC e9ecffeb
	ldr      r0, [r0, #0x38]          ; 0225B1B0 380090e5
	bl       Sub_020E27AC             ; 0225B1B4 7c1dfaeb
	str      r0, [sp, #0x14]          ; 0225B1B8 14008de5
	ldr      r0, [r0, #8]             ; 0225B1BC 080090e5
	bl       Sub_0210CD64             ; 0225B1C0 e7c6faeb
	str      r0, [sp, #0x10]          ; 0225B1C4 10008de5
	bl       TamerPointsGet           ; 0225B1C8 ad49f9eb
	ldr      r0, [sp, #0x10]          ; 0225B1CC 10009de5
	bl       Sub_0225B420             ; 0225B1D0 920000eb
	mov      r5, r0                   ; 0225B1D4 0050a0e1
	cmp      r5, #0x64                ; 0225B1D8 640055e3
	bne      .loc_0225B230            ; 0225B1DC 1300001a
	ldr      r0, [sp, #0x14]          ; 0225B1E0 14009de5
	strh     r6, [sl, #0x1a]          ; 0225B1E4 ba61cae1
	strh     r6, [sl, #0x16]          ; 0225B1E8 b661cae1
	strh     r6, [sl, #0x14]          ; 0225B1EC b461cae1
	strh     r6, [sl, #0x18]          ; 0225B1F0 b861cae1
	ldr      r4, [r0, #0x1c]          ; 0225B1F4 1c4090e5
	mov      r0, #0xb                 ; 0225B1F8 0b00a0e3
	bl       RandRange                ; 0225B1FC fc77f8eb
	mov      r1, #0x50                ; 0225B200 5010a0e3
	mul      r2, r4, r1               ; 0225B204 940102e0
	ldr      r3, [pc, #0x200]         ; 0225B208 00329fe5
	lsr      r1, r2, #0x1f            ; 0225B20C a21fa0e1
	smull    r2, r6, r3, r2           ; 0225B210 9322c6e0
	add      r6, r1, r6, asr #5       ; 0225B214 c66281e0
	sub      r1, r4, r6               ; 0225B218 061044e0
	sub      r0, r0, #5               ; 0225B21C 050040e2
	add      r0, r1, r0               ; 0225B220 000081e0
	strh     r0, [sl, #0x1e]          ; 0225B224 be01cae1
	mov      r6, #1                   ; 0225B228 0160a0e3
	b        .loc_0225B33C            ; 0225B22C 420000ea
.loc_0225B230:
	strh     r6, [sl, #0x1e]          ; 0225B230 be61cae1
	cmp      r7, #0                   ; 0225B234 000057e3
	ldrshne  sb, [r7, #0xc]           ; 0225B238 fc90d711
	ldrsh    r7, [fp, #0xc]           ; 0225B23C fc70dbe1
	mov      r0, #0x64                ; 0225B240 6400a0e3
	moveq    sb, r6                   ; 0225B244 0690a001
	add      r1, sb, r7, lsl #1       ; 0225B248 871089e0
	mul      r0, r1, r0               ; 0225B24C 910000e0
	ldrsh    r8, [r4, #0xc]           ; 0225B250 fc80d4e1
	str      r1, [sp, #4]             ; 0225B254 04108de5
	add      r1, r8, sb               ; 0225B258 091088e0
	str      r1, [sp, #0xc]           ; 0225B25C 0c108de5
	add      r1, r1, r7, lsl #1       ; 0225B260 871081e0
	str      r1, [sp, #8]             ; 0225B264 08108de5
	bl       MathSdivSoft             ; 0225B268 3e23f7eb
	cmp      r5, r0                   ; 0225B26C 000055e1
	ble      .loc_0225B2B0            ; 0225B270 0e0000da
	ldr      r0, [sp, #8]             ; 0225B274 08009de5
	ldr      r2, [pc, #0x190]         ; 0225B278 90219fe5
	mul      r1, r5, r0               ; 0225B27C 950001e0
	lsr      r0, r1, #0x1f            ; 0225B280 a10fa0e1
	smull    r1, r3, r2, r1           ; 0225B284 9211c3e0
	add      r3, r0, r3, asr #5       ; 0225B288 c33280e0
	add      r0, sb, r7, lsl #1       ; 0225B28C 870089e0
	sub      r0, r3, r0               ; 0225B290 000043e0
	mov      r1, #0                   ; 0225B294 0010a0e3
	sub      r0, r8, r0               ; 0225B298 000048e0
	strh     r0, [sl, #0x1a]          ; 0225B29C ba01cae1
	strh     r1, [sl, #0x16]          ; 0225B2A0 b611cae1
.loc_0225B2A4:
	strh     r1, [sl, #0x14]          ; 0225B2A4 b411cae1
	strh     r1, [sl, #0x18]          ; 0225B2A8 b811cae1
	b        .loc_0225B33C            ; 0225B2AC 220000ea
.loc_0225B2B0:
	mov      r0, #0x64                ; 0225B2B0 6400a0e3
	mul      r0, sb, r0               ; 0225B2B4 990000e0
	ldr      r1, [sp, #4]             ; 0225B2B8 04109de5
	add      r1, r1, r8               ; 0225B2BC 081081e0
	str      r1, [sp]                 ; 0225B2C0 00108de5
	bl       MathSdivSoft             ; 0225B2C4 2723f7eb
	cmp      r5, r0                   ; 0225B2C8 000055e1
	ldr      r1, [pc, #0x13c]         ; 0225B2CC 3c119fe5
	ble      .loc_0225B30C            ; 0225B2D0 0d0000da
	add      r0, sb, r7, lsl #1       ; 0225B2D4 870089e0
	mul      r2, r5, r0               ; 0225B2D8 950002e0
	smull    r0, r3, r1, r2           ; 0225B2DC 9102c3e0
	lsr      r0, r2, #0x1f            ; 0225B2E0 a20fa0e1
	strh     r8, [sl, #0x1a]          ; 0225B2E4 ba81cae1
	add      r3, r0, r3, asr #5       ; 0225B2E8 c33280e0
	ldr      r0, [sp, #0xc]           ; 0225B2EC 0c009de5
	ldrsh    r2, [r4, #0xc]           ; 0225B2F0 fc20d4e1
	add      r0, r7, r0               ; 0225B2F4 000087e0
	sub      r0, r3, r0               ; 0225B2F8 000043e0
	sub      r0, r2, r0               ; 0225B2FC 000042e0
	mov      r1, #0                   ; 0225B300 0010a0e3
	strh     r0, [sl, #0x16]          ; 0225B304 b601cae1
	b        .loc_0225B2A4            ; 0225B308 e5ffffea
.loc_0225B30C:
	ldr      r0, [sp]                 ; 0225B30C 00009de5
	strh     r8, [sl, #0x1a]          ; 0225B310 ba81cae1
	mul      r2, r5, r0               ; 0225B314 950002e0
	smull    r0, r3, r1, r2           ; 0225B318 9102c3e0
	lsr      r0, r2, #0x1f            ; 0225B31C a20fa0e1
	add      r3, r0, r3, asr #5       ; 0225B320 c33280e0
	ldrsh    r2, [fp, #0xc]           ; 0225B324 fc20dbe1
	sub      r1, sb, r3               ; 0225B328 031049e0
	mov      r0, #0                   ; 0225B32C 0000a0e3
	strh     r2, [sl, #0x16]          ; 0225B330 b621cae1
	strh     r1, [sl, #0x14]          ; 0225B334 b411cae1
	strh     r0, [sl, #0x18]          ; 0225B338 b801cae1
.loc_0225B33C:
	mov      r0, #0                   ; 0225B33C 0000a0e3
	ldr      r1, [pc, #0xcc]          ; 0225B340 cc109fe5
	mov      r7, r0                   ; 0225B344 0070a0e1
.loc_0225B348:
	add      r3, sl, r7, lsl #1       ; 0225B348 87308ae0
	ldrsh    r2, [r3, #0x14]          ; 0225B34C f421d3e1
	cmp      r2, r1                   ; 0225B350 010052e1
	strhgt   r1, [r3, #0x14]          ; 0225B354 b411c3c1
	bgt      .loc_0225B364            ; 0225B358 010000ca
	cmp      r2, #0                   ; 0225B35C 000052e3
	strhlt   r0, [r3, #0x14]          ; 0225B360 b401c3b1
.loc_0225B364:
	add      r7, r7, #1               ; 0225B364 017087e2
	cmp      r7, #4                   ; 0225B368 040057e3
	mov      r4, #0                   ; 0225B36C 0040a0e3
	blt      .loc_0225B348            ; 0225B370 f4ffffba
	ldr      r0, [sp, #0x14]          ; 0225B374 14009de5
	ldrsh    r1, [sl, #0x1e]          ; 0225B378 fe11dae1
	ldr      r0, [r0, #0x1c]          ; 0225B37C 1c0090e5
	lsl      r0, r0, #0x10            ; 0225B380 0008a0e1
	cmp      r1, r0, asr #16          ; 0225B384 400851e1
	asr      r0, r0, #0x10            ; 0225B388 4008a0e1
	strhgt   r0, [sl, #0x1e]          ; 0225B38C be01cac1
	bgt      .loc_0225B39C            ; 0225B390 010000ca
	cmp      r1, #0                   ; 0225B394 000051e3
	strhlt   r4, [sl, #0x1e]          ; 0225B398 be41cab1
.loc_0225B39C:
	strh     r5, [sl, #0x1c]          ; 0225B39C bc51cae1
	bl       TamerPointsGet           ; 0225B3A0 3749f9eb
	ldrsh    r3, [sl, #0x1c]          ; 0225B3A4 fc31dae1
	ldrsh    r2, [sl, #0x1e]          ; 0225B3A8 fe21dae1
	ldr      r1, [pc, #0x64]          ; 0225B3AC 64109fe5
	str      r0, [sl, #0x24]          ; 0225B3B0 24008ae5
	add      r2, r3, r2               ; 0225B3B4 022083e0
	add      r0, r0, r2               ; 0225B3B8 020080e0
	str      r0, [sl, #0x28]          ; 0225B3BC 28008ae5
	cmp      r0, r1                   ; 0225B3C0 010050e1
	strgt    r1, [sl, #0x28]          ; 0225B3C4 28108ac5
	bgt      .loc_0225B3D4            ; 0225B3C8 010000ca
	cmp      r0, #0                   ; 0225B3CC 000050e3
	strlt    r4, [sl, #0x28]          ; 0225B3D0 28408ab5
.loc_0225B3D4:
	ldr      r0, [pc, #0x40]          ; 0225B3D4 40009fe5
	mov      r2, #1                   ; 0225B3D8 0120a0e3
	str      r0, [sl, #0x2c]          ; 0225B3DC 2c008ae5
	ldr      r0, [sp, #0x10]          ; 0225B3E0 10009de5
	mov      r1, #3                   ; 0225B3E4 0310a0e3
	str      r2, [sl]                 ; 0225B3E8 00208ae5
	str      r4, [sl, #8]             ; 0225B3EC 08408ae5
	str      r1, [sl, #0xc]           ; 0225B3F0 0c108ae5
	strh     r4, [sl, #0x10]          ; 0225B3F4 b041cae1
	strh     r4, [sl, #0x12]          ; 0225B3F8 b241cae1
	str      r0, [sl, #4]             ; 0225B3FC 04008ae5
	bl       Sub_020E2754             ; 0225B400 d31cfaeb
	mov      r0, r6                   ; 0225B404 0600a0e1
	add      sp, sp, #0x18            ; 0225B408 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225B40C f88fbde8
	.word    0x51EB851F          ; 0225B410
	.word    0x000003E7          ; 0225B414
	.word    0x000F423F          ; 0225B418
	.word    0x0000270F          ; 0225B41C


Sub_0225B420::
; General logic (not yet identified)
; arm at 0x0225B420, 0x70 bytes
; calls: Sub_0225B490
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225B420 38402de9
	bl       InventoryGetCount        ; 0225B424 3748f9eb
	mov      r5, r0                   ; 0225B428 0050a0e1
	cmp      r5, #0x64                ; 0225B42C 640055e3
	movge    r0, #0x64                ; 0225B430 6400a0a3
	bge      .loc_0225B478            ; 0225B434 0f0000aa
	bl       Sub_0225B490             ; 0225B438 140000eb
	mov      r4, r0                   ; 0225B43C 0040a0e1
	mov      r0, #0x3e8               ; 0225B440 fa0fa0e3
	bl       RandRange                ; 0225B444 6a77f8eb
	cmp      r0, r4                   ; 0225B448 040050e1
	bge      .loc_0225B468            ; 0225B44C 050000aa
	rsb      r1, r5, #0x64            ; 0225B450 641065e2
	asr      r0, r1, #1               ; 0225B454 c100a0e1
	add      r0, r1, r0, lsr #30      ; 0225B458 200f81e0
	add      r0, r5, r0, asr #2       ; 0225B45C 400185e0
	add      r0, r0, #1               ; 0225B460 010080e2
	b        .loc_0225B478            ; 0225B464 030000ea
.loc_0225B468:
	mov      r0, #5                   ; 0225B468 0500a0e3
	bl       RandRange                ; 0225B46C 6077f8eb
	add      r0, r0, #1               ; 0225B470 010080e2
	sub      r0, r5, r0               ; 0225B474 000045e0
.loc_0225B478:
	cmp      r0, #0x64                ; 0225B478 640050e3
	movgt    r0, #0x64                ; 0225B47C 6400a0c3
	popgt    {r3, r4, r5, pc}         ; 0225B480 3880bdc8
	cmp      r0, #0                   ; 0225B484 000050e3
	movlt    r0, #0                   ; 0225B488 0000a0b3
	pop      {r3, r4, r5, pc}         ; 0225B48C 3880bde8


Sub_0225B490::
; Leaf function (calls nothing)
; arm at 0x0225B490, 0x3C bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225B490 10402de9
	bl       MenuSub_020AF270         ; 0225B494 754ff9eb
	mov      r4, r0                   ; 0225B498 0040a0e1
	bl       MenuSub_020AF2DC         ; 0225B49C 8e4ff9eb
	add      r1, r4, #0x26            ; 0225B4A0 261084e2
	add      r2, r1, #0x200           ; 0225B4A4 022c81e2
	ldr      r1, [pc, #0x18]          ; 0225B4A8 18109fe5
	add      r0, r2, r0               ; 0225B4AC 000082e0
	cmp      r0, r1                   ; 0225B4B0 010050e1
	movgt    r0, r1                   ; 0225B4B4 0100a0c1
	popgt    {r4, pc}                 ; 0225B4B8 1080bdc8
	cmp      r0, #0                   ; 0225B4BC 000050e3
	movlt    r0, #0                   ; 0225B4C0 0000a0b3
	pop      {r4, pc}                 ; 0225B4C4 1080bde8
	.word    0x000003DE          ; 0225B4C8


Sub_0225B4CC::
; General logic (not yet identified)
; arm at 0x0225B4CC, 0x24 bytes
; calls: Sub_022565A0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225B4CC 08402de9
	mov      r0, #0x10                ; 0225B4D0 1000a0e3
	bl       Sub_022565A0             ; 0225B4D4 31ecffeb
	cmp      r0, #0                   ; 0225B4D8 000050e3
	ldrshne  r0, [r0, #0xe]           ; 0225B4DC fe00d011
	cmpne    r0, #0                   ; 0225B4E0 00005013
	movne    r0, #1                   ; 0225B4E4 0100a013
	moveq    r0, #0                   ; 0225B4E8 0000a003
	pop      {r3, pc}                 ; 0225B4EC 0880bde8


Sub_0225B4F0::
; General logic (not yet identified)
; arm at 0x0225B4F0, 0x2C bytes
; calls: Thunk_02256558
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225B4F0 08402de9
	bl       Thunk_02256558           ; 0225B4F4 17ecffeb
	ldr      r0, [r0, #0x38]          ; 0225B4F8 380090e5
	bl       Sub_020E27AC             ; 0225B4FC aa1cfaeb
	ldr      r0, [r0, #8]             ; 0225B500 080090e5
	bl       Sub_0210CD64             ; 0225B504 16c6faeb
	bl       InventoryItemIsNew       ; 0225B508 2548f9eb
	cmp      r0, #0                   ; 0225B50C 000050e3
	movne    r0, #1                   ; 0225B510 0100a013
	moveq    r0, #0                   ; 0225B514 0000a003
	pop      {r3, pc}                 ; 0225B518 0880bde8


Sub_0225B51C::
; General logic (not yet identified)
; arm at 0x0225B51C, 0x44 bytes
; calls: Thunk_02256558
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0225B51C 10402de9
	bl       Thunk_02256558           ; 0225B520 0cecffeb
	ldr      r0, [r0, #0x38]          ; 0225B524 380090e5
	bl       Sub_020E27AC             ; 0225B528 9f1cfaeb
	ldr      r0, [r0, #8]             ; 0225B52C 080090e5
	bl       Sub_0210CD64             ; 0225B530 0bc6faeb
	mov      r4, r0                   ; 0225B534 0040a0e1
	bl       InventoryItemIsNew       ; 0225B538 1948f9eb
	cmp      r0, #0                   ; 0225B53C 000050e3
	bne      .loc_0225B558            ; 0225B540 0400001a
	mov      r0, r4                   ; 0225B544 0400a0e1
	bl       InventoryGetCount        ; 0225B548 ee47f9eb
	cmp      r0, #0                   ; 0225B54C 000050e3
	moveq    r0, #1                   ; 0225B550 0100a003
	popeq    {r4, pc}                 ; 0225B554 1080bd08
.loc_0225B558:
	mov      r0, #0                   ; 0225B558 0000a0e3
	pop      {r4, pc}                 ; 0225B55C 1080bde8


Sub_0225B560::
; General logic (not yet identified)
; arm at 0x0225B560, 0x38 bytes
; calls: Thunk_02256558
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0225B560 10402de9
	bl       Thunk_02256558           ; 0225B564 fbebffeb
	mov      r4, r0                   ; 0225B568 0040a0e1
	ldr      r0, [r4, #0x38]          ; 0225B56C 380094e5
	bl       Sub_020E27AC             ; 0225B570 8d1cfaeb
	ldr      r4, [r4, #0x64]          ; 0225B574 644094e5
	ldr      r0, [r0, #8]             ; 0225B578 080090e5
	bl       Sub_0210CD64             ; 0225B57C f8c5faeb
	bl       InventoryGetCount        ; 0225B580 e047f9eb
	ldrsh    r1, [r4, #0x1c]          ; 0225B584 fc11d4e1
	cmp      r1, r0                   ; 0225B588 000051e1
	movgt    r0, #1                   ; 0225B58C 0100a0c3
	movle    r0, #0                   ; 0225B590 0000a0d3
	pop      {r4, pc}                 ; 0225B594 1080bde8


Sub_0225B598::
; General logic (not yet identified)
; arm at 0x0225B598, 0x38 bytes
; calls: Thunk_02256558
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0225B598 10402de9
	bl       Thunk_02256558           ; 0225B59C edebffeb
	mov      r4, r0                   ; 0225B5A0 0040a0e1
	ldr      r0, [r4, #0x38]          ; 0225B5A4 380094e5
	bl       Sub_020E27AC             ; 0225B5A8 7f1cfaeb
	ldr      r4, [r4, #0x64]          ; 0225B5AC 644094e5
	ldr      r0, [r0, #8]             ; 0225B5B0 080090e5
	bl       Sub_0210CD64             ; 0225B5B4 eac5faeb
	bl       InventoryGetCount        ; 0225B5B8 d247f9eb
	ldrsh    r1, [r4, #0x1c]          ; 0225B5BC fc11d4e1
	cmp      r1, r0                   ; 0225B5C0 000051e1
	movgt    r0, #1                   ; 0225B5C4 0100a0c3
	movle    r0, #0                   ; 0225B5C8 0000a0d3
	pop      {r4, pc}                 ; 0225B5CC 1080bde8


Sub_0225B5D0::
; General logic (not yet identified)
; arm at 0x0225B5D0, 0x78 bytes
; calls: Thunk_02256558, Sub_0225B648
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0225B5D0 f8402de9
	bl       Thunk_02256558           ; 0225B5D4 dfebffeb
	mov      r4, r0                   ; 0225B5D8 0040a0e1
	ldr      r0, [r4, #0x38]          ; 0225B5DC 380094e5
	bl       Sub_020E27AC             ; 0225B5E0 711cfaeb
	ldr      r0, [r0, #8]             ; 0225B5E4 080090e5
	ldr      r7, [r4, #0x64]          ; 0225B5E8 647094e5
	bl       Sub_0210CD64             ; 0225B5EC dcc5faeb
	mov      r4, r0                   ; 0225B5F0 0040a0e1
	bl       Sub_0210CF30             ; 0225B5F4 4dc6faeb
	cmn      r0, #1                   ; 0225B5F8 010070e3
	beq      .loc_0225B640            ; 0225B5FC 0f00000a
	mov      r0, r4                   ; 0225B600 0400a0e1
	bl       Sub_0210CCC8             ; 0225B604 afc5faeb
	mov      r6, r0                   ; 0225B608 0060a0e1
	mov      r0, r4                   ; 0225B60C 0400a0e1
	bl       InventoryGetCount        ; 0225B610 bc47f9eb
	mov      r5, r0                   ; 0225B614 0050a0e1
	ldrsh    r0, [r7, #0x1c]          ; 0225B618 fc01d7e1
	mov      r1, r6                   ; 0225B61C 0610a0e1
	bl       Sub_0225B648             ; 0225B620 080000eb
	mov      r4, r0                   ; 0225B624 0040a0e1
	mov      r0, r5                   ; 0225B628 0500a0e1
	mov      r1, r6                   ; 0225B62C 0610a0e1
	bl       Sub_0225B648             ; 0225B630 040000eb
	cmp      r4, r0                   ; 0225B634 000054e1
	movgt    r0, #1                   ; 0225B638 0100a0c3
	popgt    {r3, r4, r5, r6, r7, pc} ; 0225B63C f880bdc8
.loc_0225B640:
	mov      r0, #0                   ; 0225B640 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0225B644 f880bde8


Sub_0225B648::
; Leaf function (calls nothing)
; arm at 0x0225B648, 0x70 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225B648 10402de9
	mov      r4, r0                   ; 0225B64C 0040a0e1
	mov      r0, r1                   ; 0225B650 0100a0e1
	bl       SpeciesGetInfo           ; 0225B654 5f44f9eb
	ldr      r3, [r0]                 ; 0225B658 003090e5
	mov      r0, #1                   ; 0225B65C 0100a0e3
	ldrsh    r2, [r3, #0x20]          ; 0225B660 f022d3e1
	sub      r1, r0, #2               ; 0225B664 021040e2
	cmp      r2, r1                   ; 0225B668 010052e1
	beq      .loc_0225B678            ; 0225B66C 0100000a
	cmp      r4, #0x32                ; 0225B670 320054e3
	addge    r0, r0, #1               ; 0225B674 010080a2
.loc_0225B678:
	ldrsh    r1, [r3, #0x22]          ; 0225B678 f212d3e1
	cmn      r1, #1                   ; 0225B67C 010071e3
	beq      .loc_0225B68C            ; 0225B680 0100000a
	cmp      r4, #0x50                ; 0225B684 500054e3
	addge    r0, r0, #1               ; 0225B688 010080a2
.loc_0225B68C:
	ldrsh    r1, [r3, #0x24]          ; 0225B68C f412d3e1
	cmn      r1, #1                   ; 0225B690 010071e3
	beq      .loc_0225B6A0            ; 0225B694 0100000a
	cmp      r4, #0x64                ; 0225B698 640054e3
	addeq    r0, r0, #1               ; 0225B69C 01008002
.loc_0225B6A0:
	cmp      r0, #4                   ; 0225B6A0 040050e3
	movgt    r0, #4                   ; 0225B6A4 0400a0c3
	popgt    {r4, pc}                 ; 0225B6A8 1080bdc8
	cmp      r0, #1                   ; 0225B6AC 010050e3
	movlt    r0, #1                   ; 0225B6B0 0100a0b3
	pop      {r4, pc}                 ; 0225B6B4 1080bde8


Sub_0225B6B8::
; General logic (not yet identified)
; arm at 0x0225B6B8, 0x44 bytes
; calls: Thunk_02256558
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225B6B8 38402de9
	mov      r4, #0                   ; 0225B6BC 0040a0e3
	bl       Thunk_02256558           ; 0225B6C0 a4ebffeb
	ldr      r5, [r0, #0x64]          ; 0225B6C4 645090e5
	ldr      r0, [r5, #4]             ; 0225B6C8 040095e5
	bl       Sub_0210CF30             ; 0225B6CC 17c6faeb
	sub      r1, r4, #1               ; 0225B6D0 011044e2
	cmp      r0, r1                   ; 0225B6D4 010050e1
	ldrsh    r0, [r5, #0x1c]          ; 0225B6D8 fc01d5e1
	bne      .loc_0225B6EC            ; 0225B6DC 0200001a
	cmp      r0, #0x64                ; 0225B6E0 640050e3
	moveq    r4, #1                   ; 0225B6E4 0140a003
	b        .loc_0225B6F4            ; 0225B6E8 010000ea
.loc_0225B6EC:
	cmp      r0, #0                   ; 0225B6EC 000050e3
	movgt    r4, #1                   ; 0225B6F0 0140a0c3
.loc_0225B6F4:
	mov      r0, r4                   ; 0225B6F4 0400a0e1
	pop      {r3, r4, r5, pc}         ; 0225B6F8 3880bde8


Sub_0225B6FC::
; General logic (not yet identified)
; arm at 0x0225B6FC, 0x2C bytes
; calls: Thunk_02256558
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0225B6FC 10402de9
	mov      r4, #0                   ; 0225B700 0040a0e3
	bl       Thunk_02256558           ; 0225B704 93ebffeb
	ldr      r0, [r0, #0x64]          ; 0225B708 640090e5
	ldr      r0, [r0, #4]             ; 0225B70C 040090e5
	bl       Sub_0210CF30             ; 0225B710 06c6faeb
	sub      r1, r4, #1               ; 0225B714 011044e2
	cmp      r0, r1                   ; 0225B718 010050e1
	moveq    r4, #1                   ; 0225B71C 0140a003
	mov      r0, r4                   ; 0225B720 0400a0e1
	pop      {r4, pc}                 ; 0225B724 1080bde8


Sub_0225B728::
; Contains a loop
; arm at 0x0225B728, 0x14C bytes
; calls: Sub_0225C66C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0225B728 f0412de9
	sub      sp, sp, #0x10            ; 0225B72C 10d04de2
	mov      r6, #0x66                ; 0225B730 6660a0e3
	mov      r8, r0                   ; 0225B734 0080a0e1
	mov      r0, r6                   ; 0225B738 0600a0e1
	bl       ImageLoad                ; 0225B73C 79b2f8eb
	mov      r5, #1                   ; 0225B740 0150a0e3
	str      r5, [sp]                 ; 0225B744 00508de5
	mov      r4, #0xa                 ; 0225B748 0a40a0e3
	str      r4, [sp, #4]             ; 0225B74C 04408de5
	mov      r7, #0                   ; 0225B750 0070a0e3
	str      r7, [sp, #8]             ; 0225B754 08708de5
	mov      r1, r5                   ; 0225B758 0510a0e1
	mov      r2, r5                   ; 0225B75C 0520a0e1
	mov      r3, r6                   ; 0225B760 0630a0e1
	str      r7, [sp, #0xc]           ; 0225B764 0c708de5
	mov      r0, #6                   ; 0225B768 0600a0e3
	bl       Sub_02087A8C             ; 0225B76C c6b0f8eb
	str      r5, [sp]                 ; 0225B770 00508de5
	mov      r0, #2                   ; 0225B774 0200a0e3
	stmib    sp, {r4, r7}             ; 0225B778 90008de9
	mov      r3, r6                   ; 0225B77C 0630a0e1
	mov      r1, r5                   ; 0225B780 0510a0e1
	mov      r2, r0                   ; 0225B784 0020a0e1
	str      r7, [sp, #0xc]           ; 0225B788 0c708de5
	bl       Sub_02087A8C             ; 0225B78C beb0f8eb
	mov      r0, r5                   ; 0225B790 0500a0e1
	mov      r1, #0xa0                ; 0225B794 a010a0e3
	bl       Sub_0207F010             ; 0225B798 1c8ef8eb
	add      r1, r8, #0xf0            ; 0225B79C f01088e2
	mov      r2, #0x60                ; 0225B7A0 6020a0e3
	bl       MiCpuCopy8               ; 0225B7A4 55b2f6eb
	mov      r0, r8                   ; 0225B7A8 0800a0e1
	mov      r1, r7                   ; 0225B7AC 0710a0e1
	bl       Sub_0225C66C             ; 0225B7B0 ad0300eb
	mvn      r1, #0                   ; 0225B7B4 0010e0e3
.loc_0225B7B8:
	add      r0, r8, r7, lsl #2       ; 0225B7B8 070188e0
	add      r7, r7, #1               ; 0225B7BC 017087e2
	str      r1, [r0, #0x154]         ; 0225B7C0 541180e5
	cmp      r7, #4                   ; 0225B7C4 040057e3
	blt      .loc_0225B7B8            ; 0225B7C8 faffffba
	mov      r0, #0                   ; 0225B7CC 0000a0e3
	str      r0, [r8, #0x150]         ; 0225B7D0 500188e5
.loc_0225B7D4:
	str      r0, [r8, r0, lsl #2]     ; 0225B7D4 000188e7
	add      r0, r0, #1               ; 0225B7D8 010080e2
	cmp      r0, #0x3c                ; 0225B7DC 3c0050e3
	blt      .loc_0225B7D4            ; 0225B7E0 fbffffba
	mov      r7, #0x3b                ; 0225B7E4 3b70a0e3
	mov      r4, #0x1c                ; 0225B7E8 1c40a0e3
	mov      r5, #0x16                ; 0225B7EC 1650a0e3
	mov      r6, #0xa                 ; 0225B7F0 0a60a0e3
.loc_0225B7F4:
	mov      r0, r6                   ; 0225B7F4 0600a0e1
	bl       RandRange                ; 0225B7F8 7d76f8eb
	cmp      r0, #1                   ; 0225B7FC 010050e3
	bge      .loc_0225B814            ; 0225B800 030000aa
	mov      r0, r6                   ; 0225B804 0600a0e1
	bl       RandRange                ; 0225B808 7976f8eb
	add      r0, r0, #0x32            ; 0225B80C 320080e2
	b        .loc_0225B834            ; 0225B810 070000ea
.loc_0225B814:
	cmp      r0, #4                   ; 0225B814 040050e3
	bge      .loc_0225B82C            ; 0225B818 030000aa
	mov      r0, r5                   ; 0225B81C 0500a0e1
	bl       RandRange                ; 0225B820 7376f8eb
	add      r0, r0, #0x1c            ; 0225B824 1c0080e2
	b        .loc_0225B834            ; 0225B828 010000ea
.loc_0225B82C:
	mov      r0, r4                   ; 0225B82C 0400a0e1
	bl       RandRange                ; 0225B830 6f76f8eb
.loc_0225B834:
	cmp      r0, r7                   ; 0225B834 070050e1
	beq      .loc_0225B864            ; 0225B838 0900000a
	ldr      r2, [r8, r0, lsl #2]     ; 0225B83C 002198e7
	ldr      r1, [r8, r7, lsl #2]     ; 0225B840 071198e7
	sub      r2, r2, r1               ; 0225B844 012042e0
	str      r2, [r8, r7, lsl #2]     ; 0225B848 072188e7
	ldr      r1, [r8, r0, lsl #2]     ; 0225B84C 001198e7
	sub      r1, r1, r2               ; 0225B850 021041e0
	str      r1, [r8, r0, lsl #2]     ; 0225B854 001188e7
	ldr      r0, [r8, r7, lsl #2]     ; 0225B858 070198e7
	add      r0, r0, r1               ; 0225B85C 010080e0
	str      r0, [r8, r7, lsl #2]     ; 0225B860 070188e7
.loc_0225B864:
	subs     r7, r7, #1               ; 0225B864 017057e2
	bpl      .loc_0225B7F4            ; 0225B868 e1ffff5a
	add      sp, sp, #0x10            ; 0225B86C 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0225B870 f081bde8


Sub_0225B874::
; General logic (not yet identified)
; arm at 0x0225B874, 0x24 bytes
; calls: Memcpy_0225B8AC
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0225B874 08402de9
	ldr      r0, [pc, #0x14]          ; 0225B878 14009fe5
	ldr      r0, [r0]                 ; 0225B87C 000090e5
	cmp      r0, #0                   ; 0225B880 000050e3
	popeq    {r3, pc}                 ; 0225B884 0880bd08
	ldr      r0, [r0, #0x78]          ; 0225B888 780090e5
	bl       Memcpy_0225B8AC          ; 0225B88C 060000eb
	pop      {r3, pc}                 ; 0225B890 0880bde8
	.word    0x02263EA4          ; 0225B894


Sub_0225B898::
; General logic (not yet identified)
; arm at 0x0225B898, 0x14 bytes
; calls: Memcpy_0225B8AC
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0225B898 08402de9
	bl       Memcpy_0225B8AC          ; 0225B89C 020000eb
	mov      r0, #0x66                ; 0225B8A0 6600a0e3
	bl       ImageFree                ; 0225B8A4 27b2f8eb
	pop      {r3, pc}                 ; 0225B8A8 0880bde8


Memcpy_0225B8AC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225B8AC, 0x3C bytes, class: memcpy
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225B8AC 70402de9
	mov      r6, r0                   ; 0225B8B0 0060a0e1
	mov      r5, #0                   ; 0225B8B4 0050a0e3
	mvn      r4, #0                   ; 0225B8B8 0040e0e3
.loc_0225B8BC:
	add      r0, r6, r5, lsl #2       ; 0225B8BC 050186e0
	ldr      r0, [r0, #0x154]         ; 0225B8C0 540190e5
	cmp      r0, r4                   ; 0225B8C4 040050e1
	beq      .loc_0225B8D8            ; 0225B8C8 0200000a
	bl       ObjDestroy               ; 0225B8CC 34a5f8eb
	add      r0, r6, r5, lsl #2       ; 0225B8D0 050186e0
	str      r4, [r0, #0x154]         ; 0225B8D4 544180e5
.loc_0225B8D8:
	add      r5, r5, #1               ; 0225B8D8 015085e2
	cmp      r5, #4                   ; 0225B8DC 040055e3
	blt      .loc_0225B8BC            ; 0225B8E0 f5ffffba
	pop      {r4, r5, r6, pc}         ; 0225B8E4 7080bde8


Sub_0225B8E8::
; Leaf function (calls nothing)
; arm at 0x0225B8E8, 0xF0 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0225B8E8 f0412de9
	sub      sp, sp, #0x28            ; 0225B8EC 28d04de2
	mov      r8, r0                   ; 0225B8F0 0080a0e1
	ldr      r0, [r8, #0x150]         ; 0225B8F4 500198e5
	; ptr 0x02262AAC
	ldr      r3, [pc, #0xcc]          ; 0225B8F8 cc309fe5
	add      r0, r8, r0, lsl #2       ; 0225B8FC 000188e0
	ldr      r0, [r0, #0x154]         ; 0225B900 540190e5
	lsl      r4, r1, #1               ; 0225B904 8140a0e1
	; ptr 0x02262AAD
	ldr      r1, [pc, #0xc0]          ; 0225B908 c0109fe5
	mov      r7, r2                   ; 0225B90C 0270a0e1
	cmn      r0, #1                   ; 0225B910 010070e3
	ldrsb    r5, [r3, r4]             ; 0225B914 d45093e1
	ldrsb    r6, [r1, r4]             ; 0225B918 d46091e1
	beq      .loc_0225B924            ; 0225B91C 0000000a
	bl       ObjDestroy               ; 0225B920 1fa5f8eb
.loc_0225B924:
	mov      r4, #0                   ; 0225B924 0040a0e3
	lsl      r3, r5, #3               ; 0225B928 8531a0e1
	lsl      r2, r6, #3               ; 0225B92C 8621a0e1
	mov      ip, #0x65                ; 0225B930 65c0a0e3
	mov      r1, #1                   ; 0225B934 0110a0e3
	mov      r0, #0x7f                ; 0225B938 7f00a0e3
	str      ip, [sp, #4]             ; 0225B93C 04c08de5
	str      r3, [sp, #8]             ; 0225B940 08308de5
	str      r4, [sp, #0x14]          ; 0225B944 14408de5
	str      r2, [sp, #0xc]           ; 0225B948 0c208de5
	strb     r1, [sp, #0x1d]          ; 0225B94C 1d10cde5
	strb     r0, [sp, #0x1c]          ; 0225B950 1c00cde5
	ldr      r0, [r8, #0x150]         ; 0225B954 500198e5
	add      ip, sp, #4               ; 0225B958 04c08de2
	add      r0, r8, r0, lsl #2       ; 0225B95C 000188e0
	add      r0, r0, #0x100           ; 0225B960 010c80e2
	strh     r5, [r0, #0x64]          ; 0225B964 b456c0e1
	ldr      r2, [r8, #0x150]         ; 0225B968 502198e5
	ldr      r0, [pc, #0x60]          ; 0225B96C 60009fe5
	add      r2, r8, r2, lsl #2       ; 0225B970 022188e0
	add      r2, r2, #0x100           ; 0225B974 012c82e2
	strh     r6, [r2, #0x66]          ; 0225B978 b666c2e1
	mov      r3, r4                   ; 0225B97C 0430a0e1
	str      ip, [sp]                 ; 0225B980 00c08de5
	mov      r2, #0xc                 ; 0225B984 0c20a0e3
	bl       ObjCreate                ; 0225B988 07a4f8eb
	ldr      r2, [r8, #0x150]         ; 0225B98C 502198e5
	add      r1, r7, #0xc             ; 0225B990 0c1087e2
	add      r2, r8, r2, lsl #2       ; 0225B994 022188e0
	str      r0, [r2, #0x154]         ; 0225B998 540182e5
	ldr      r0, [r8, #0x150]         ; 0225B99C 500198e5
	and      r1, r1, #0xff            ; 0225B9A0 ff1001e2
	add      r0, r8, r0, lsl #2       ; 0225B9A4 000188e0
	ldr      r0, [r0, #0x154]         ; 0225B9A8 540190e5
	bl       Sub_020850F0             ; 0225B9AC cfa5f8eb
	ldr      r0, [r8, #0x150]         ; 0225B9B0 500198e5
	add      r0, r0, #1               ; 0225B9B4 010080e2
	str      r0, [r8, #0x150]         ; 0225B9B8 500188e5
	cmp      r0, #4                   ; 0225B9BC 040050e3
	strge    r4, [r8, #0x150]         ; 0225B9C0 504188a5
	add      sp, sp, #0x28            ; 0225B9C4 28d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0225B9C8 f081bde8
	.word    0x02262AAC          ; 0225B9CC
	.word    0x02262AAD          ; 0225B9D0
	.word    0x000009B7          ; 0225B9D4


Sub_0225B9D8::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225B9D8, 0x1E4 bytes
; calls: Sub_022559BC, Sub_0225B8E8, Sub_0225C66C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225B9D8 f84f2de9
	sub      sp, sp, #0x20            ; 0225B9DC 20d04de2
	mov      sl, r0                   ; 0225B9E0 00a0a0e1
	ldr      r7, [sl, #0x50]          ; 0225B9E4 50709ae5
	mov      r4, #0x3c                ; 0225B9E8 3c40a0e3
	mul      r0, r7, r4               ; 0225B9EC 970400e0
	ldr      r6, [sl, #0x54]          ; 0225B9F0 54609ae5
	mov      r8, r1                   ; 0225B9F4 0180a0e1
	mov      r1, r6                   ; 0225B9F8 0610a0e1
	bl       MathSdivSoft             ; 0225B9FC 5921f7eb
	ldr      r1, [sl, #0x58]          ; 0225BA00 58109ae5
	rsb      r5, r0, #0x3c            ; 0225BA04 3c5060e2
	mul      r0, r1, r4               ; 0225BA08 910400e0
	mov      r1, r6                   ; 0225BA0C 0610a0e1
	bl       MathSdivSoft             ; 0225BA10 5421f7eb
	ldr      r3, [pc, #0x198]         ; 0225BA14 98319fe5
	lsr      r1, r7, #0x1f            ; 0225BA18 a71fa0e1
	smull    r2, sb, r3, r7           ; 0225BA1C 9327c9e0
	add      sb, r7, sb               ; 0225BA20 099087e0
	rsb      r6, r0, #0x3c            ; 0225BA24 3c6060e2
	add      sb, r1, sb, asr #5       ; 0225BA28 c99281e0
	cmp      sb, #0                   ; 0225BA2C 000059e3
	ble      .loc_0225BA5C            ; 0225BA30 090000da
	cmp      sb, #0xa                 ; 0225BA34 0a0059e3
	bgt      .loc_0225BA5C            ; 0225BA38 070000ca
	smull    r0, r2, r3, r7           ; 0225BA3C 9307c2e0
	add      r2, r7, r2               ; 0225BA40 022087e0
	add      r2, r1, r2, asr #5       ; 0225BA44 c22281e0
	smull    r0, r1, r4, r2           ; 0225BA48 9402c1e0
	subs     r2, r7, r0               ; 0225BA4C 002057e0
	bne      .loc_0225BA5C            ; 0225BA50 0100001a
	mov      r0, #0x20000             ; 0225BA54 0208a0e3
	bl       Sub_022559BC             ; 0225BA58 d7e7ffeb
.loc_0225BA5C:
	cmp      r5, r6                   ; 0225BA5C 060055e1
	cmpne    r5, #0                   ; 0225BA60 00005513
	ble      .loc_0225BAB8            ; 0225BA64 130000da
	ldr      r0, [sl, #0x78]          ; 0225BA68 78009ae5
	mov      r2, r8                   ; 0225BA6C 0820a0e1
	add      r1, r0, r5, lsl #2       ; 0225BA70 051180e0
	ldr      r1, [r1, #-4]            ; 0225BA74 041011e5
	bl       Sub_0225B8E8             ; 0225BA78 9affffeb
	ldr      r0, [sl, #0x5c]          ; 0225BA7C 5c009ae5
	cmp      r8, r0                   ; 0225BA80 000058e1
	beq      .loc_0225BAB8            ; 0225BA84 0b00000a
	ble      .loc_0225BA94            ; 0225BA88 010000da
	mov      r0, #0x8000              ; 0225BA8C 0209a0e3
	bl       Sub_022559BC             ; 0225BA90 c9e7ffeb
.loc_0225BA94:
	ldr      r0, [sl, #0x5c]          ; 0225BA94 5c009ae5
	cmp      r8, r0                   ; 0225BA98 000058e1
	bge      .loc_0225BAA8            ; 0225BA9C 010000aa
	mov      r0, #0x10000             ; 0225BAA0 0108a0e3
	bl       Sub_022559BC             ; 0225BAA4 c4e7ffeb
.loc_0225BAA8:
	ldr      r0, [sl, #0x78]          ; 0225BAA8 78009ae5
	mov      r1, r8                   ; 0225BAAC 0810a0e1
	bl       Sub_0225C66C             ; 0225BAB0 ed0200eb
	str      r8, [sl, #0x5c]          ; 0225BAB4 5c808ae5
.loc_0225BAB8:
	; ptr 0x02260B08
	ldr      r0, [pc, #0xf8]          ; 0225BAB8 f8009fe5
	mov      sb, #0                   ; 0225BABC 0090a0e3
	ldrh     r3, [r0]                 ; 0225BAC0 b030d0e1
	ldrh     r2, [r0, #2]             ; 0225BAC4 b220d0e1
	ldrh     r1, [r0, #4]             ; 0225BAC8 b410d0e1
	ldrh     r0, [r0, #6]             ; 0225BACC b600d0e1
	strh     r3, [sp, #0x10]          ; 0225BAD0 b031cde1
	strh     r2, [sp, #0x12]          ; 0225BAD4 b221cde1
	strh     r1, [sp, #0x14]          ; 0225BAD8 b411cde1
	strh     r0, [sp, #0x16]          ; 0225BADC b601cde1
	mov      r8, r3                   ; 0225BAE0 0380a0e1
	mov      r7, r2                   ; 0225BAE4 0270a0e1
	mov      r6, r1                   ; 0225BAE8 0160a0e1
	mov      r5, r0                   ; 0225BAEC 0050a0e1
	mov      fp, #1                   ; 0225BAF0 01b0a0e3
	mvn      r4, #0                   ; 0225BAF4 0040e0e3
.loc_0225BAF8:
	ldr      r0, [sl, #0x78]          ; 0225BAF8 78009ae5
	add      r0, r0, sb, lsl #2       ; 0225BAFC 090180e0
	ldr      r0, [r0, #0x154]         ; 0225BB00 540190e5
	cmp      r0, r4                   ; 0225BB04 040050e1
	beq      .loc_0225BBA0            ; 0225BB08 2400000a
	bl       ObjGetFlags              ; 0225BB0C 71a5f8eb
	tst      r0, #0x40                ; 0225BB10 400010e3
	beq      .loc_0225BBA0            ; 0225BB14 2100000a
	strh     r8, [sp, #0x18]          ; 0225BB18 b881cde1
	strh     r7, [sp, #0x1a]          ; 0225BB1C ba71cde1
	strh     r6, [sp, #0x1c]          ; 0225BB20 bc61cde1
	strh     r5, [sp, #0x1e]          ; 0225BB24 be51cde1
	ldr      r0, [sl, #0x78]          ; 0225BB28 78009ae5
	mov      r3, #0x66                ; 0225BB2C 6630a0e3
	add      r1, r0, sb, lsl #2       ; 0225BB30 091180e0
	add      r1, r1, #0x100           ; 0225BB34 011c81e2
	ldrsh    r1, [r1, #0x64]          ; 0225BB38 f416d1e1
	add      r0, r0, #0x164           ; 0225BB3C 590f80e2
	lsr      r2, r1, #0x1f            ; 0225BB40 a12fa0e1
	rsb      r1, r2, r1, lsl #31      ; 0225BB44 811f62e0
	adds     r1, r2, r1, ror #31      ; 0225BB48 e11f92e0
	add      r1, r0, sb, lsl #2       ; 0225BB4C 091180e0
	movne    r2, #1                   ; 0225BB50 0120a013
	str      fp, [sp]                 ; 0225BB54 00b08de5
	mov      r0, #0xa                 ; 0225BB58 0a00a0e3
	str      r0, [sp, #4]             ; 0225BB5C 04008de5
	add      r0, sp, #0x18            ; 0225BB60 18008de2
	str      r0, [sp, #8]             ; 0225BB64 08008de5
	str      r1, [sp, #0xc]           ; 0225BB68 0c108de5
	moveq    r2, #2                   ; 0225BB6C 0220a003
	mov      r0, fp                   ; 0225BB70 0b00a0e1
	mov      r1, fp                   ; 0225BB74 0b10a0e1
	bl       Sub_02087A8C             ; 0225BB78 c3aff8eb
	ldr      r0, [sl, #0x78]          ; 0225BB7C 78009ae5
	add      r0, r0, sb, lsl #2       ; 0225BB80 090180e0
	ldr      r0, [r0, #0x154]         ; 0225BB84 540190e5
	bl       ObjDestroy               ; 0225BB88 85a4f8eb
	mov      r0, #0x4000              ; 0225BB8C 0109a0e3
	bl       Sub_022559BC             ; 0225BB90 89e7ffeb
	ldr      r0, [sl, #0x78]          ; 0225BB94 78009ae5
	add      r0, r0, sb, lsl #2       ; 0225BB98 090180e0
	str      r4, [r0, #0x154]         ; 0225BB9C 544180e5
.loc_0225BBA0:
	add      sb, sb, #1               ; 0225BBA0 019089e2
	cmp      sb, #4                   ; 0225BBA4 040059e3
	blt      .loc_0225BAF8            ; 0225BBA8 d2ffffba
	add      sp, sp, #0x20            ; 0225BBAC 20d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225BBB0 f88fbde8
	.word    0x88888889          ; 0225BBB4
	.word    0x02260B08          ; 0225BBB8


Strlen_0225BBBC::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225BBBC, 0x34 bytes, class: strlen
; called from 1 known site(s)
	.arm
	ldr      r3, [r0, #0x78]          ; 0225BBBC 783090e5
	mov      r2, #0                   ; 0225BBC0 0020a0e3
	mvn      r0, #0                   ; 0225BBC4 0000e0e3
.loc_0225BBC8:
	add      r1, r3, r2, lsl #2       ; 0225BBC8 021183e0
	ldr      r1, [r1, #0x154]         ; 0225BBCC 541191e5
	cmp      r1, r0                   ; 0225BBD0 000051e1
	movne    r0, #0                   ; 0225BBD4 0000a013
	bxne     lr                       ; 0225BBD8 1eff2f11
	add      r2, r2, #1               ; 0225BBDC 012082e2
	cmp      r2, #4                   ; 0225BBE0 040052e3
	blt      .loc_0225BBC8            ; 0225BBE4 f7ffffba
	mov      r0, #1                   ; 0225BBE8 0100a0e3
	bx       lr                       ; 0225BBEC 1eff2fe1


Sub_0225BBF0::
; Uses multiply instructions
; arm at 0x0225BBF0, 0x190 bytes
; calls: Sub_0225C4A4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225BBF0 38402de9
	ldr      r2, [r0, #0x54]          ; 0225BBF4 542090e5
	ldr      ip, [pc, #0x17c]         ; 0225BBF8 7cc19fe5
	lsr      r1, r2, #0x1f            ; 0225BBFC a21fa0e1
	smull    r3, r5, ip, r2           ; 0225BC00 9c32c5e0
	add      r5, r2, r5               ; 0225BC04 055082e0
	add      r5, r1, r5, asr #5       ; 0225BC08 c55281e0
	mov      r4, #0x3c                ; 0225BC0C 3c40a0e3
	smull    r1, r3, r4, r5           ; 0225BC10 9415c3e0
	subs     r5, r2, r1               ; 0225BC14 015052e0
	mvn      r1, #0                   ; 0225BC18 0010e0e3
	popne    {r3, r4, r5, pc}         ; 0225BC1C 3880bd18
	ldr      r5, [r0, #0x50]          ; 0225BC20 505090e5
	smull    r4, r3, ip, r5           ; 0225BC24 9c45c3e0
	add      r3, r5, r3               ; 0225BC28 033085e0
	lsr      r4, r5, #0x1f            ; 0225BC2C a54fa0e1
	add      r3, r4, r3, asr #5       ; 0225BC30 c33284e0
	cmp      r3, #0xa                 ; 0225BC34 0a0053e3
	bne      .loc_0225BC54            ; 0225BC38 0500001a
	ldr      r4, [r0, #0x1c]          ; 0225BC3C 1c4090e5
	tst      r4, #0x80000             ; 0225BC40 020714e3
	orreq    r1, r4, #0x80000         ; 0225BC44 02178403
	streq    r1, [r0, #0x1c]          ; 0225BC48 1c108005
	moveq    r1, #0x18                ; 0225BC4C 1810a003
	beq      .loc_0225BD60            ; 0225BC50 4200000a
.loc_0225BC54:
	ldr      r4, [pc, #0x120]         ; 0225BC54 20419fe5
	lsr      ip, r2, #0x1f            ; 0225BC58 a2cfa0e1
	smull    lr, r5, r4, r2           ; 0225BC5C 94e2c5e0
	add      r5, r2, r5               ; 0225BC60 055082e0
	add      r5, ip, r5, asr #5       ; 0225BC64 c5528ce0
	cmp      r5, #0x3c                ; 0225BC68 3c0055e3
	bgt      .loc_0225BC80            ; 0225BC6C 030000ca
	bge      .loc_0225BD18            ; 0225BC70 280000aa
	cmp      r5, #0x1e                ; 0225BC74 1e0055e3
	beq      .loc_0225BD44            ; 0225BC78 3100000a
	b        .loc_0225BD60            ; 0225BC7C 370000ea
.loc_0225BC80:
	cmp      r5, #0x5a                ; 0225BC80 5a0055e3
	bgt      .loc_0225BC90            ; 0225BC84 010000ca
	beq      .loc_0225BCD8            ; 0225BC88 1200000a
	b        .loc_0225BD60            ; 0225BC8C 330000ea
.loc_0225BC90:
	cmp      r5, #0x78                ; 0225BC90 780055e3
	bne      .loc_0225BD60            ; 0225BC94 3100001a
	cmp      r3, #0x50                ; 0225BC98 500053e3
	bne      .loc_0225BCB8            ; 0225BC9C 0500001a
	ldr      r2, [r0, #0x1c]          ; 0225BCA0 1c2090e5
	tst      r2, #0x4000              ; 0225BCA4 010912e3
	orreq    r1, r2, #0x4000          ; 0225BCA8 01198203
	streq    r1, [r0, #0x1c]          ; 0225BCAC 1c108005
	moveq    r1, #0x13                ; 0225BCB0 1310a003
	beq      .loc_0225BD60            ; 0225BCB4 2900000a
.loc_0225BCB8:
	cmp      r3, #0x28                ; 0225BCB8 280053e3
	bne      .loc_0225BD60            ; 0225BCBC 2700001a
	ldr      r2, [r0, #0x1c]          ; 0225BCC0 1c2090e5
	tst      r2, #0x10000             ; 0225BCC4 010812e3
	orreq    r1, r2, #0x10000         ; 0225BCC8 01188203
	streq    r1, [r0, #0x1c]          ; 0225BCCC 1c108005
	moveq    r1, #0x15                ; 0225BCD0 1510a003
	b        .loc_0225BD60            ; 0225BCD4 210000ea
.loc_0225BCD8:
	cmp      r3, #0x3c                ; 0225BCD8 3c0053e3
	bne      .loc_0225BCF8            ; 0225BCDC 0500001a
	ldr      r2, [r0, #0x1c]          ; 0225BCE0 1c2090e5
	tst      r2, #0x8000              ; 0225BCE4 020912e3
	orreq    r1, r2, #0x8000          ; 0225BCE8 02198203
	streq    r1, [r0, #0x1c]          ; 0225BCEC 1c108005
	moveq    r1, #0x14                ; 0225BCF0 1410a003
	beq      .loc_0225BD60            ; 0225BCF4 1900000a
.loc_0225BCF8:
	cmp      r3, #0x1e                ; 0225BCF8 1e0053e3
	bne      .loc_0225BD60            ; 0225BCFC 1700001a
	ldr      r2, [r0, #0x1c]          ; 0225BD00 1c2090e5
	tst      r2, #0x20000             ; 0225BD04 020812e3
	orreq    r1, r2, #0x20000         ; 0225BD08 02188203
	streq    r1, [r0, #0x1c]          ; 0225BD0C 1c108005
	moveq    r1, #0x16                ; 0225BD10 1610a003
	b        .loc_0225BD60            ; 0225BD14 110000ea
.loc_0225BD18:
	cmp      r3, #0x28                ; 0225BD18 280053e3
	bne      .loc_0225BD38            ; 0225BD1C 0500001a
	ldr      r2, [r0, #0x1c]          ; 0225BD20 1c2090e5
	tst      r2, #0x10000             ; 0225BD24 010812e3
	orreq    r1, r2, #0x10000         ; 0225BD28 01188203
	streq    r1, [r0, #0x1c]          ; 0225BD2C 1c108005
	moveq    r1, #0x15                ; 0225BD30 1510a003
	beq      .loc_0225BD60            ; 0225BD34 0900000a
.loc_0225BD38:
	cmp      r3, #0x14                ; 0225BD38 140053e3
	bne      .loc_0225BD60            ; 0225BD3C 0700001a
	b        .loc_0225BD4C            ; 0225BD40 010000ea
.loc_0225BD44:
	cmp      r3, #0x14                ; 0225BD44 140053e3
	bne      .loc_0225BD60            ; 0225BD48 0400001a
.loc_0225BD4C:
	ldr      r2, [r0, #0x1c]          ; 0225BD4C 1c2090e5
	tst      r2, #0x40000             ; 0225BD50 010712e3
	orreq    r1, r2, #0x40000         ; 0225BD54 01178203
	streq    r1, [r0, #0x1c]          ; 0225BD58 1c108005
	moveq    r1, #0x17                ; 0225BD5C 1710a003
.loc_0225BD60:
	cmn      r1, #1                   ; 0225BD60 010071e3
	popeq    {r3, r4, r5, pc}         ; 0225BD64 3880bd08
	mov      r0, r1                   ; 0225BD68 0100a0e1
	mov      r1, #0x78                ; 0225BD6C 7810a0e3
	mov      r2, #0                   ; 0225BD70 0020a0e3
	bl       Sub_0225C4A4             ; 0225BD74 ca0100eb
	pop      {r3, r4, r5, pc}         ; 0225BD78 3880bde8
	.word    0x88888889          ; 0225BD7C


Sub_0225BD80::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0225BD80, 0x38 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0225BD80 08402de9
	ldr      r0, [pc, #0x28]          ; 0225BD84 28009fe5
	ldr      r2, [r0]                 ; 0225BD88 002090e5
	cmp      r2, #0                   ; 0225BD8C 000052e3
	moveq    r0, #0                   ; 0225BD90 0000a003
	popeq    {r3, pc}                 ; 0225BD94 0880bd08
	ldr      r1, [r2, #0x50]          ; 0225BD98 501092e5
	mov      r0, #0x3c                ; 0225BD9C 3c00a0e3
	mul      r0, r1, r0               ; 0225BDA0 910000e0
	ldr      r1, [r2, #0x54]          ; 0225BDA4 541092e5
	bl       MathSdivSoft             ; 0225BDA8 6e20f7eb
	rsb      r0, r0, #0x3c            ; 0225BDAC 3c0060e2
	pop      {r3, pc}                 ; 0225BDB0 0880bde8
	.word    0x02263EA4          ; 0225BDB4


Sub_0225BDB8::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225BDB8, 0xF8 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225BDB8 f04f2de9
	sub      sp, sp, #0x1c            ; 0225BDBC 1cd04de2
	; ptr 0x02260B00
	ldr      r1, [pc, #0xdc]          ; 0225BDC0 dc109fe5
	mov      sl, r0                   ; 0225BDC4 00a0a0e1
	ldrh     r3, [r1]                 ; 0225BDC8 b030d1e1
	ldrh     r2, [r1, #2]             ; 0225BDCC b220d1e1
	; ptr 0x02262AAC
	ldr      r7, [pc, #0xd0]          ; 0225BDD0 d0709fe5
	strh     r3, [sp, #0x14]          ; 0225BDD4 b431cde1
	strh     r2, [sp, #0x16]          ; 0225BDD8 b621cde1
	ldrh     r2, [r1, #4]             ; 0225BDDC b420d1e1
	ldrh     r0, [r1, #6]             ; 0225BDE0 b600d1e1
	add      r8, sp, #0x14            ; 0225BDE4 14808de2
	mov      sb, #0                   ; 0225BDE8 0090a0e3
	strh     r2, [sp, #0x18]          ; 0225BDEC b821cde1
	strh     r0, [sp, #0x1a]          ; 0225BDF0 ba01cde1
	mov      r4, #4                   ; 0225BDF4 0440a0e3
	mov      fp, #2                   ; 0225BDF8 02b0a0e3
	mov      r6, #0xa                 ; 0225BDFC 0a60a0e3
	add      r5, sp, #0x10            ; 0225BE00 10508de2
.loc_0225BE04:
	ldr      r0, [pc, #0xa0]          ; 0225BE04 a0009fe5
	ldr      r1, [r0]                 ; 0225BE08 001090e5
	ldr      r0, [r1, #0x78]          ; 0225BE0C 780091e5
	ldr      r0, [r0, sb, lsl #2]     ; 0225BE10 090190e7
	lsl      r0, r0, #1               ; 0225BE14 8000a0e1
	ldrsb    r0, [r7, r0]             ; 0225BE18 d00097e1
	strh     r0, [sp, #0x10]          ; 0225BE1C b001cde1
	ldr      r0, [r1, #0x78]          ; 0225BE20 780091e5
	ldrsh    r3, [sp, #0x10]          ; 0225BE24 f031dde1
	ldr      r0, [r0, sb, lsl #2]     ; 0225BE28 090190e7
	add      r0, r7, r0, lsl #1       ; 0225BE2C 800087e0
	ldrsb    r2, [r0, #1]             ; 0225BE30 d120d0e1
	lsr      r1, r3, #0x1f            ; 0225BE34 a31fa0e1
	rsb      r0, r1, r3, lsl #31      ; 0225BE38 830f61e0
	adds     r0, r1, r0, ror #31      ; 0225BE3C e00f91e0
	strh     r2, [sp, #0x12]          ; 0225BE40 b221cde1
	movne    r2, #1                   ; 0225BE44 0120a013
	moveq    r2, #2                   ; 0225BE48 0220a003
	cmp      sb, sl                   ; 0225BE4C 0a0059e1
	bge      .loc_0225BE70            ; 0225BE50 060000aa
	mov      r0, #1                   ; 0225BE54 0100a0e3
	stm      sp, {r0, r6, r8}         ; 0225BE58 41018de8
	mov      r1, r0                   ; 0225BE5C 0010a0e1
	mov      r3, #0x66                ; 0225BE60 6630a0e3
	str      r5, [sp, #0xc]           ; 0225BE64 0c508de5
	bl       Sub_02087A8C             ; 0225BE68 07aff8eb
	b        .loc_0225BE90            ; 0225BE6C 070000ea
.loc_0225BE70:
	stm      sp, {r4, fp}             ; 0225BE70 10088de8
	mov      r0, #0                   ; 0225BE74 0000a0e3
	str      r0, [sp, #8]             ; 0225BE78 08008de5
	mov      r1, r2                   ; 0225BE7C 0210a0e1
	mov      r2, r3                   ; 0225BE80 0320a0e1
	ldrsh    r3, [sp, #0x12]          ; 0225BE84 f231dde1
	mov      r0, #1                   ; 0225BE88 0100a0e3
	bl       GfxDrawClipped           ; 0225BE8C 9885f8eb
.loc_0225BE90:
	add      sb, sb, #1               ; 0225BE90 019089e2
	cmp      sb, #0x3c                ; 0225BE94 3c0059e3
	blt      .loc_0225BE04            ; 0225BE98 d9ffffba
	add      sp, sp, #0x1c            ; 0225BE9C 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225BEA0 f08fbde8
	.word    0x02260B00          ; 0225BEA4
	.word    0x02262AAC          ; 0225BEA8
	.word    0x02263EA4          ; 0225BEAC


Sub_0225BEB0::
; Uses multiply instructions
; arm at 0x0225BEB0, 0x64 bytes
; calls: Sub_0225C66C, Sub_0225BDB8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225BEB0 38402de9
	ldr      r4, [r0, #0x54]          ; 0225BEB4 544090e5
	ldr      r2, [pc, #0x50]          ; 0225BEB8 50209fe5
	lsl      r3, r4, #1               ; 0225BEBC 8430a0e1
	smull    r1, ip, r2, r3           ; 0225BEC0 9213cce0
	ldr      r5, [r0, #0x50]          ; 0225BEC4 505090e5
	add      ip, ip, r3, lsr #31      ; 0225BEC8 a3cf8ce0
	cmp      r5, ip                   ; 0225BECC 0c0055e1
	movge    r1, #0                   ; 0225BED0 0010a0a3
	bge      .loc_0225BEEC            ; 0225BED4 040000aa
	smull    r1, r3, r2, r4           ; 0225BED8 9214c3e0
	add      r3, r3, r4, lsr #31      ; 0225BEDC a43f83e0
	mov      r1, #1                   ; 0225BEE0 0110a0e3
	cmp      r5, r3                   ; 0225BEE4 030055e1
	movle    r1, #2                   ; 0225BEE8 0210a0d3
.loc_0225BEEC:
	ldr      r0, [r0, #0x78]          ; 0225BEEC 780090e5
	bl       Sub_0225C66C             ; 0225BEF0 dd0100eb
	mov      r0, #0x3c                ; 0225BEF4 3c00a0e3
	mul      r0, r5, r0               ; 0225BEF8 950000e0
	mov      r1, r4                   ; 0225BEFC 0410a0e1
	bl       MathSdivSoft             ; 0225BF00 1820f7eb
	rsb      r0, r0, #0x3c            ; 0225BF04 3c0060e2
	bl       Sub_0225BDB8             ; 0225BF08 aaffffeb
	pop      {r3, r4, r5, pc}         ; 0225BF0C 3880bde8
	.word    0x55555556          ; 0225BF10


Sub_0225BF14::
; Leaf function (calls nothing)
; arm at 0x0225BF14, 0x168 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0225BF14 f0472de9
	sub      sp, sp, #0x58            ; 0225BF18 58d04de2
	mov      sl, r0                   ; 0225BF1C 00a0a0e1
	ldr      r0, [sl, #0x74]          ; 0225BF20 74009ae5
	mov      sb, #0                   ; 0225BF24 0090a0e3
	str      sb, [r0]                 ; 0225BF28 009080e5
	ldr      r0, [sl, #0x74]          ; 0225BF2C 74009ae5
	mov      r1, #0x64                ; 0225BF30 6410a0e3
	str      r1, [r0, #0x28]          ; 0225BF34 281080e5
	ldr      r0, [sl, #0x74]          ; 0225BF38 74009ae5
	mov      r8, #1                   ; 0225BF3C 0180a0e3
	str      sb, [r0, #0x2c]          ; 0225BF40 2c9080e5
	ldr      r1, [sl, #0x74]          ; 0225BF44 74109ae5
	mov      r0, r8                   ; 0225BF48 0800a0e1
	str      sb, [r1, #0x24]          ; 0225BF4C 249081e5
	ldr      r3, [sl, #0x74]          ; 0225BF50 74309ae5
	mov      r1, sb                   ; 0225BF54 0910a0e1
	ldr      r2, [r3, #0x28]          ; 0225BF58 282093e5
	ldr      r3, [r3, #0x2c]          ; 0225BF5C 2c3093e5
	bl       Sub_0207FEA8             ; 0225BF60 d08ff8eb
	mov      r7, #0x65                ; 0225BF64 6570a0e3
	mov      r0, #0x78                ; 0225BF68 7800a0e3
	mov      r4, #0xa                 ; 0225BF6C 0a40a0e3
	ldr      r5, [pc, #0x100]         ; 0225BF70 00519fe5
	str      r0, [sp, #0x3c]          ; 0225BF74 3c008de5
	add      r6, sp, #0x34            ; 0225BF78 34608de2
	str      r7, [sp, #0x34]          ; 0225BF7C 34708de5
	str      r8, [sp, #0x44]          ; 0225BF80 44808de5
	str      sb, [sp, #0x38]          ; 0225BF84 38908de5
	strb     sb, [sp, #0x4c]          ; 0225BF88 4c90cde5
	strb     sb, [sp, #0x4d]          ; 0225BF8C 4d90cde5
	mov      r0, r5                   ; 0225BF90 0500a0e1
	mov      r1, r8                   ; 0225BF94 0810a0e1
	str      r6, [sp]                 ; 0225BF98 00608de5
	mov      r2, r4                   ; 0225BF9C 0420a0e1
	mov      r3, sb                   ; 0225BFA0 0930a0e1
	bl       ObjCreate                ; 0225BFA4 80a2f8eb
	ldr      r2, [sl, #0x74]          ; 0225BFA8 74209ae5
	mov      r1, #2                   ; 0225BFAC 0210a0e3
	str      r0, [r2, #4]             ; 0225BFB0 040082e5
	ldr      r0, [sl, #0x74]          ; 0225BFB4 74009ae5
	ldr      r0, [r0, #4]             ; 0225BFB8 040090e5
	bl       ObjFlagsSet              ; 0225BFBC 30a4f8eb
	mov      r1, #0x80                ; 0225BFC0 8010a0e3
	str      r1, [sp, #0x38]          ; 0225BFC4 38108de5
	mov      r1, #0x60                ; 0225BFC8 6010a0e3
	str      r1, [sp, #0x3c]          ; 0225BFCC 3c108de5
	str      r7, [sp, #0x34]          ; 0225BFD0 34708de5
	str      sb, [sp, #0x44]          ; 0225BFD4 44908de5
	strb     r8, [sp, #0x4c]          ; 0225BFD8 4c80cde5
	strb     r8, [sp, #0x4d]          ; 0225BFDC 4d80cde5
	mov      r0, r5                   ; 0225BFE0 0500a0e1
	str      r6, [sp]                 ; 0225BFE4 00608de5
	mov      r1, r8                   ; 0225BFE8 0810a0e1
	mov      r2, r4                   ; 0225BFEC 0420a0e1
	mov      r3, sb                   ; 0225BFF0 0930a0e1
	bl       ObjCreate                ; 0225BFF4 6ca2f8eb
	ldr      r1, [sl, #0x74]          ; 0225BFF8 74109ae5
	mov      r5, #0x12                ; 0225BFFC 1250a0e3
	str      r0, [r1, #8]             ; 0225C000 080081e5
	ldr      r0, [sl, #0x74]          ; 0225C004 74009ae5
	mov      r1, r5                   ; 0225C008 0510a0e1
	ldr      r0, [r0, #8]             ; 0225C00C 080090e5
	bl       ObjFlagsSet              ; 0225C010 1ba4f8eb
	mov      r0, #4                   ; 0225C014 0400a0e3
	str      r0, [sp, #0xc]           ; 0225C018 0c008de5
	strh     r0, [sp, #0x26]          ; 0225C01C b602cde1
	mov      r0, #0xf                 ; 0225C020 0f00a0e3
	str      r0, [sp, #0x14]          ; 0225C024 14008de5
	mov      r0, #3                   ; 0225C028 0300a0e3
	str      r0, [sp, #0x18]          ; 0225C02C 18008de5
	mov      r0, #0x16                ; 0225C030 1600a0e3
	strh     r0, [sp, #0x24]          ; 0225C034 b402cde1
	sub      r0, r0, #0x17            ; 0225C038 170040e2
	strh     r4, [sp, #0x28]          ; 0225C03C b842cde1
	strh     r5, [sp, #0x2a]          ; 0225C040 ba52cde1
	str      r8, [sp, #4]             ; 0225C044 04808de5
	str      sb, [sp, #8]             ; 0225C048 08908de5
	str      r8, [sp, #0x10]          ; 0225C04C 10808de5
	str      r8, [sp, #0x20]          ; 0225C050 20808de5
	str      sb, [sp, #0x1c]          ; 0225C054 1c908de5
	strh     sb, [sp, #0x2c]          ; 0225C058 bc92cde1
	strh     r0, [sp, #0x32]          ; 0225C05C b203cde1
	ldr      r0, [sl, #0x74]          ; 0225C060 74009ae5
	add      r1, sp, #4               ; 0225C064 04108de2
	add      r0, r0, #0x30            ; 0225C068 300080e2
	bl       Thunk_02088E5C           ; 0225C06C 7ab3f8eb
	add      sp, sp, #0x58            ; 0225C070 58d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0225C074 f087bde8
	.word    0x000009C2          ; 0225C078


Sub_0225C07C::
; General logic (not yet identified)
; arm at 0x0225C07C, 0x40 bytes
; calls: Sub_0225C468
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225C07C 10402de9
	mov      r4, r0                   ; 0225C080 0040a0e1
	ldr      r0, [r4, #0x74]          ; 0225C084 740094e5
	add      r0, r0, #0x30            ; 0225C088 300080e2
	bl       GfxResourceFree          ; 0225C08C 61b4f8eb
	ldr      r0, [r4, #0x74]          ; 0225C090 740094e5
	ldr      r0, [r0, #4]             ; 0225C094 040090e5
	bl       ObjDestroy               ; 0225C098 41a3f8eb
	ldr      r0, [r4, #0x74]          ; 0225C09C 740094e5
	ldr      r0, [r0, #8]             ; 0225C0A0 080090e5
	bl       ObjDestroy               ; 0225C0A4 3ea3f8eb
	mov      r0, r4                   ; 0225C0A8 0400a0e1
	bl       Sub_0225C468             ; 0225C0AC ed0000eb
	mov      r0, #1                   ; 0225C0B0 0100a0e3
	bl       BlendOff                 ; 0225C0B4 a48ff8eb
	pop      {r4, pc}                 ; 0225C0B8 1080bde8


Sub_0225C0BC::
; Contains a loop
; arm at 0x0225C0BC, 0x1EC bytes
; calls: Sub_0225C420, Sub_0225C468, Sub_0225C2A8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225C0BC 10402de9
	mov      r4, r0                   ; 0225C0C0 0040a0e1
	ldr      r1, [r4, #0x1c]          ; 0225C0C4 1c1094e5
	tst      r1, #0x80                ; 0225C0C8 800011e3
	beq      .loc_0225C0E4            ; 0225C0CC 0400000a
	bl       Sub_0225C420             ; 0225C0D0 d20000eb
	ldr      r0, [r4, #0x1c]          ; 0225C0D4 1c0094e5
	bic      r0, r0, #0xc0            ; 0225C0D8 c000c0e3
.loc_0225C0DC:
	str      r0, [r4, #0x1c]          ; 0225C0DC 1c0084e5
	b        .loc_0225C1DC            ; 0225C0E0 3d0000ea
.loc_0225C0E4:
	tst      r1, #0x40                ; 0225C0E4 400011e3
	beq      .loc_0225C168            ; 0225C0E8 1e00000a
	ldr      r3, [r4, #0x74]          ; 0225C0EC 743094e5
	ldr      r2, [r3, #0x1c]          ; 0225C0F0 1c2093e5
	cmn      r2, #1                   ; 0225C0F4 010072e3
	bne      .loc_0225C104            ; 0225C0F8 0100001a
	bl       Sub_0225C468             ; 0225C0FC d90000eb
	b        .loc_0225C15C            ; 0225C100 150000ea
.loc_0225C104:
	ldr      r1, [r3, #0xc]           ; 0225C104 0c1093e5
	ldr      r0, [r3, #0x18]          ; 0225C108 180093e5
	cmp      r1, r0                   ; 0225C10C 000051e1
	ldreq    r0, [r3, #0x10]          ; 0225C110 10009305
	cmpeq    r0, r2                   ; 0225C114 02005001
	beq      .loc_0225C124            ; 0225C118 0100000a
	mov      r0, #0xf3                ; 0225C11C f300a0e3
	bl       SoundEffectPlay          ; 0225C120 2bc0f8eb
.loc_0225C124:
	ldr      r2, [r4, #0x74]          ; 0225C124 742094e5
	mov      r0, r4                   ; 0225C128 0400a0e1
	ldr      r1, [r2, #0x1c]          ; 0225C12C 1c1092e5
	ldr      r2, [r2, #0x18]          ; 0225C130 182092e5
	bl       Sub_0225C2A8             ; 0225C134 5b0000eb
	ldr      r1, [r4, #0x74]          ; 0225C138 741094e5
	ldr      r0, [r1, #0x1c]          ; 0225C13C 1c0091e5
	str      r0, [r1, #0x10]          ; 0225C140 100081e5
	ldr      r1, [r4, #0x74]          ; 0225C144 741094e5
	ldr      r0, [r1, #0x18]          ; 0225C148 180091e5
	str      r0, [r1, #0xc]           ; 0225C14C 0c0081e5
	ldr      r1, [r4, #0x74]          ; 0225C150 741094e5
	ldr      r0, [r1, #0x20]          ; 0225C154 200091e5
	str      r0, [r1, #0x14]          ; 0225C158 140081e5
.loc_0225C15C:
	ldr      r0, [r4, #0x1c]          ; 0225C15C 1c0094e5
	bic      r0, r0, #0x40            ; 0225C160 4000c0e3
	b        .loc_0225C0DC            ; 0225C164 dcffffea
.loc_0225C168:
	ldr      r0, [r4, #0x74]          ; 0225C168 740094e5
	ldr      r0, [r0]                 ; 0225C16C 000090e5
	tst      r0, #1                   ; 0225C170 010010e3
	beq      .loc_0225C184            ; 0225C174 0200000a
	bl       Thunk_0207B370           ; 0225C178 7c7cf8eb
	cmp      r0, #0                   ; 0225C17C 000050e3
	bne      .loc_0225C1A4            ; 0225C180 0700001a
.loc_0225C184:
	ldr      r0, [r4, #0x74]          ; 0225C184 740094e5
	ldr      r0, [r0]                 ; 0225C188 000090e5
	tst      r0, #2                   ; 0225C18C 020010e3
	beq      .loc_0225C1AC            ; 0225C190 0500000a
	bl       PadGetPressed            ; 0225C194 8978f8eb
	ldr      r1, [pc, #0x104]         ; 0225C198 04119fe5
	tst      r0, r1                   ; 0225C19C 010010e1
	beq      .loc_0225C1AC            ; 0225C1A0 0100000a
.loc_0225C1A4:
	mov      r0, r4                   ; 0225C1A4 0400a0e1
	bl       Sub_0225C420             ; 0225C1A8 9c0000eb
.loc_0225C1AC:
	ldr      r1, [r4, #0x74]          ; 0225C1AC 741094e5
	ldr      r0, [r1, #0x14]          ; 0225C1B0 140091e5
	cmp      r0, #0                   ; 0225C1B4 000050e3
	ble      .loc_0225C1DC            ; 0225C1B8 070000da
	sub      r0, r0, #1               ; 0225C1BC 010040e2
	str      r0, [r1, #0x14]          ; 0225C1C0 140081e5
	ldr      r0, [r4, #0x74]          ; 0225C1C4 740094e5
	ldr      r0, [r0, #0x14]          ; 0225C1C8 140090e5
	cmp      r0, #1                   ; 0225C1CC 010050e3
	bge      .loc_0225C1DC            ; 0225C1D0 010000aa
	mov      r0, r4                   ; 0225C1D4 0400a0e1
	bl       Sub_0225C420             ; 0225C1D8 900000eb
.loc_0225C1DC:
	ldr      r1, [r4, #0x74]          ; 0225C1DC 741094e5
	ldr      r0, [r1, #0x24]          ; 0225C1E0 240091e5
	cmp      r0, #0                   ; 0225C1E4 000050e3
	beq      .loc_0225C230            ; 0225C1E8 1000000a
	sub      r0, r0, #1               ; 0225C1EC 010040e2
	str      r0, [r1, #0x24]          ; 0225C1F0 240081e5
	ldr      r0, [r4, #0x74]          ; 0225C1F4 740094e5
	ldr      r0, [r0, #0x24]          ; 0225C1F8 240090e5
	cmp      r0, #0                   ; 0225C1FC 000050e3
	ble      .loc_0225C21C            ; 0225C200 050000da
	mov      r0, #8                   ; 0225C204 0800a0e3
	bl       RandRange                ; 0225C208 f973f8eb
	mov      r1, #0                   ; 0225C20C 0010a0e3
	mov      r3, r1                   ; 0225C210 0130a0e1
	sub      r2, r0, #2               ; 0225C214 022040e2
	b        .loc_0225C228            ; 0225C218 020000ea
.loc_0225C21C:
	mov      r1, #0                   ; 0225C21C 0010a0e3
	mov      r2, r1                   ; 0225C220 0120a0e1
	mov      r3, r1                   ; 0225C224 0130a0e1
.loc_0225C228:
	mov      r0, #1                   ; 0225C228 0100a0e3
	bl       BgSetScroll              ; 0225C22C 478ef8eb
.loc_0225C230:
	ldr      r1, [r4, #0x74]          ; 0225C230 741094e5
	ldr      r0, [r1, #0x28]          ; 0225C234 280091e5
	cmp      r0, #0x32                ; 0225C238 320050e3
	ble      .loc_0225C25C            ; 0225C23C 060000da
	sub      r0, r0, #2               ; 0225C240 020040e2
	str      r0, [r1, #0x28]          ; 0225C244 280081e5
	ldr      r1, [r4, #0x74]          ; 0225C248 741094e5
	ldr      r0, [r1, #0x28]          ; 0225C24C 280091e5
	cmp      r0, #0x32                ; 0225C250 320050e3
	movlt    r0, #0x32                ; 0225C254 3200a0b3
	strlt    r0, [r1, #0x28]          ; 0225C258 280081b5
.loc_0225C25C:
	ldr      r1, [r4, #0x74]          ; 0225C25C 741094e5
	ldr      r0, [r1, #0x2c]          ; 0225C260 2c0091e5
	cmp      r0, #0x14                ; 0225C264 140050e3
	bge      .loc_0225C288            ; 0225C268 060000aa
	add      r0, r0, #1               ; 0225C26C 010080e2
	str      r0, [r1, #0x2c]          ; 0225C270 2c0081e5
	ldr      r1, [r4, #0x74]          ; 0225C274 741094e5
	ldr      r0, [r1, #0x2c]          ; 0225C278 2c0091e5
	cmp      r0, #0x14                ; 0225C27C 140050e3
	movgt    r0, #0x14                ; 0225C280 1400a0c3
	strgt    r0, [r1, #0x2c]          ; 0225C284 2c0081c5
.loc_0225C288:
	ldr      r1, [r4, #0x74]          ; 0225C288 741094e5
	mov      r0, #1                   ; 0225C28C 0100a0e3
	ldr      r2, [r1, #0x28]          ; 0225C290 282091e5
	ldr      r3, [r1, #0x2c]          ; 0225C294 2c3091e5
	mov      r1, #0                   ; 0225C298 0010a0e3
	bl       Sub_0207FEA8             ; 0225C29C 018ff8eb
	pop      {r4, pc}                 ; 0225C2A0 1080bde8
	.word    0x00002F0F          ; 0225C2A4


Sub_0225C2A8::
; General logic (not yet identified)
; arm at 0x0225C2A8, 0x178 bytes
; calls: Sub_0225C468
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0225C2A8 f0402de9
	sub      sp, sp, #0x2c            ; 0225C2AC 2cd04de2
	mov      r7, r1                   ; 0225C2B0 0170a0e1
	mvn      r6, #0                   ; 0225C2B4 0060e0e3
	mov      r5, r0                   ; 0225C2B8 0050a0e1
	mov      r4, r2                   ; 0225C2BC 0240a0e1
	cmp      r7, r6                   ; 0225C2C0 060057e1
	bne      .loc_0225C2D0            ; 0225C2C4 0100001a
	bl       Sub_0225C468             ; 0225C2C8 660000eb
	b        .loc_0225C32C            ; 0225C2CC 160000ea
.loc_0225C2D0:
	ldr      r0, [r5, #0x74]          ; 0225C2D0 740095e5
	add      r0, r0, #0x30            ; 0225C2D4 300080e2
	bl       CanvasClear              ; 0225C2D8 fcb3f8eb
	mov      r0, r7                   ; 0225C2DC 0700a0e1
	bl       MsgSetupPack3Slot6       ; 0225C2E0 6aa8faeb
	mov      r0, r7                   ; 0225C2E4 0700a0e1
	bl       Format_021064D8          ; 0225C2E8 7aa8faeb
	ldr      r1, [r5, #0x74]          ; 0225C2EC 741095e5
	mov      r2, #0x40                ; 0225C2F0 4020a0e3
	add      r1, r1, #0x80            ; 0225C2F4 801081e2
	bl       MsgExpandEscapes         ; 0225C2F8 9021f9eb
	ldr      r7, [r5, #0x74]          ; 0225C2FC 747095e5
	mov      r1, #0                   ; 0225C300 0010a0e3
	str      r6, [sp]                 ; 0225C304 00608de5
	add      r0, r7, #0x80            ; 0225C308 800087e2
	str      r0, [sp, #4]             ; 0225C30C 04008de5
	add      r0, r7, #0x30            ; 0225C310 300087e2
	mov      r2, r1                   ; 0225C314 0120a0e1
	mov      r3, r1                   ; 0225C318 0130a0e1
	bl       CanvasDrawText           ; 0225C31C d6b3f8eb
	add      r0, r7, #0x30            ; 0225C320 300087e2
	bl       CanvasUpload             ; 0225C324 deb3f8eb
	bl       Thunk_02106530           ; 0225C328 80a8faeb
.loc_0225C32C:
	ands     r6, r4, #0x1000          ; 0225C32C 016a14e2
	bne      .loc_0225C340            ; 0225C330 0200001a
	ldr      r0, [r5, #0x1c]          ; 0225C334 1c0095e5
	tst      r0, #0x400               ; 0225C338 010b10e3
	bne      .loc_0225C354            ; 0225C33C 0400001a
.loc_0225C340:
	cmp      r6, #0                   ; 0225C340 000056e3
	beq      .loc_0225C3C0            ; 0225C344 1d00000a
	ldr      r0, [r5, #0x1c]          ; 0225C348 1c0095e5
	tst      r0, #0x400               ; 0225C34C 010b10e3
	bne      .loc_0225C3C0            ; 0225C350 1a00001a
.loc_0225C354:
	ldr      r0, [r5, #0x74]          ; 0225C354 740095e5
	ldr      r0, [r0, #4]             ; 0225C358 040090e5
	bl       ObjDestroy               ; 0225C35C 90a2f8eb
	mov      r3, #0                   ; 0225C360 0030a0e3
	bic      r4, r4, #0x1000          ; 0225C364 014ac4e3
	mov      ip, #0x65                ; 0225C368 65c0a0e3
	mov      r2, #0x78                ; 0225C36C 7820a0e3
	str      r2, [sp, #0x10]          ; 0225C370 10208de5
	ldr      r0, [pc, #0x9c]          ; 0225C374 9c009fe5
	cmp      r6, #0                   ; 0225C378 000056e3
	ldreq    r0, [pc, #0x98]          ; 0225C37C 98009f05
	add      r1, sp, #8               ; 0225C380 08108de2
	str      ip, [sp, #8]             ; 0225C384 08c08de5
	str      r4, [sp, #0x18]          ; 0225C388 18408de5
	str      r3, [sp, #0xc]           ; 0225C38C 0c308de5
	strb     r3, [sp, #0x20]          ; 0225C390 2030cde5
	strb     r3, [sp, #0x21]          ; 0225C394 2130cde5
	str      r1, [sp]                 ; 0225C398 00108de5
	mov      r1, #1                   ; 0225C39C 0110a0e3
	mov      r2, #0xa                 ; 0225C3A0 0a20a0e3
	bl       ObjCreate                ; 0225C3A4 80a1f8eb
	ldr      r1, [r5, #0x74]          ; 0225C3A8 741095e5
	str      r0, [r1, #4]             ; 0225C3AC 040081e5
	ldr      r0, [r5, #0x1c]          ; 0225C3B0 1c0095e5
	eor      r0, r0, #0x400           ; 0225C3B4 010b20e2
	str      r0, [r5, #0x1c]          ; 0225C3B8 1c0085e5
	b        .loc_0225C3D0            ; 0225C3BC 030000ea
.loc_0225C3C0:
	ldr      r0, [r5, #0x74]          ; 0225C3C0 740095e5
	bic      r1, r4, #0x1000          ; 0225C3C4 011ac4e3
	ldr      r0, [r0, #4]             ; 0225C3C8 040090e5
	bl       ObjSetAnim               ; 0225C3CC cba2f8eb
.loc_0225C3D0:
	ldr      r0, [r5, #0x74]          ; 0225C3D0 740095e5
	mov      r4, #2                   ; 0225C3D4 0240a0e3
	ldr      r0, [r0, #4]             ; 0225C3D8 040090e5
	mov      r1, r4                   ; 0225C3DC 0410a0e1
	bl       ObjFlagsClear            ; 0225C3E0 31a3f8eb
	ldr      r0, [r5, #0x74]          ; 0225C3E4 740095e5
	mov      r1, r4                   ; 0225C3E8 0410a0e1
	ldr      r0, [r0, #8]             ; 0225C3EC 080090e5
	bl       ObjFlagsClear            ; 0225C3F0 2da3f8eb
	mov      r1, #0                   ; 0225C3F4 0010a0e3
	ldr      r4, [r5, #0x74]          ; 0225C3F8 744095e5
	mov      r2, r1                   ; 0225C3FC 0120a0e1
	mov      r3, r1                   ; 0225C400 0130a0e1
	mov      r0, #1                   ; 0225C404 0100a0e3
	str      r1, [r4, #0x24]          ; 0225C408 241084e5
	bl       BgSetScroll              ; 0225C40C cf8df8eb
	add      sp, sp, #0x2c            ; 0225C410 2cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0225C414 f080bde8
	.word    0x000009CA          ; 0225C418
	.word    0x000009C2          ; 0225C41C


Sub_0225C420::
; General logic (not yet identified)
; arm at 0x0225C420, 0x48 bytes
; calls: Sub_0225C468
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225C420 38402de9
	mov      r5, r0                   ; 0225C424 0050a0e1
	bl       Sub_0225C468             ; 0225C428 0e0000eb
	ldr      r0, [r5, #0x74]          ; 0225C42C 740095e5
	mov      r4, #2                   ; 0225C430 0240a0e3
	ldr      r0, [r0, #4]             ; 0225C434 040090e5
	mov      r1, r4                   ; 0225C438 0410a0e1
	bl       ObjFlagsSet              ; 0225C43C 10a3f8eb
	ldr      r0, [r5, #0x74]          ; 0225C440 740095e5
	mov      r1, r4                   ; 0225C444 0410a0e1
	ldr      r0, [r0, #8]             ; 0225C448 080090e5
	bl       ObjFlagsSet              ; 0225C44C 0ca3f8eb
	ldr      r0, [r5, #0x74]          ; 0225C450 740095e5
	sub      r1, r4, #3               ; 0225C454 031044e2
	str      r1, [r0, #0xc]           ; 0225C458 0c1080e5
	ldr      r0, [r5, #0x74]          ; 0225C45C 740095e5
	str      r1, [r0, #0x14]          ; 0225C460 141080e5
	pop      {r3, r4, r5, pc}         ; 0225C464 3880bde8


Sub_0225C468::
; Leaf function (calls nothing)
; arm at 0x0225C468, 0x3C bytes
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225C468 38402de9
	mov      r5, r0                   ; 0225C46C 0050a0e1
	ldr      r1, [r5, #0x74]          ; 0225C470 741095e5
	mvn      r4, #0                   ; 0225C474 0040e0e3
	ldr      r0, [r1, #0x10]          ; 0225C478 100091e5
	cmp      r0, r4                   ; 0225C47C 040050e1
	popeq    {r3, r4, r5, pc}         ; 0225C480 3880bd08
	add      r0, r1, #0x30            ; 0225C484 300081e2
	bl       CanvasClear              ; 0225C488 90b3f8eb
	ldr      r0, [r5, #0x74]          ; 0225C48C 740095e5
	add      r0, r0, #0x30            ; 0225C490 300080e2
	bl       CanvasUpload             ; 0225C494 82b3f8eb
	ldr      r0, [r5, #0x74]          ; 0225C498 740095e5
	str      r4, [r0, #0x10]          ; 0225C49C 104080e5
	pop      {r3, r4, r5, pc}         ; 0225C4A0 3880bde8


Sub_0225C4A4::
; General logic (not yet identified)
; arm at 0x0225C4A4, 0x34 bytes
; calls: Sub_0225C4D8
; called from 8 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225C4A4 38402de9
	; ptr 0x02262D76
	ldr      lr, [pc, #0x20]          ; 0225C4A8 20e09fe5
	lsl      r4, r0, #2               ; 0225C4AC 0041a0e1
	; ptr 0x02262D74
	ldr      ip, [pc, #0x1c]          ; 0225C4B0 1cc09fe5
	mov      r5, r1                   ; 0225C4B4 0150a0e1
	mov      r3, r2                   ; 0225C4B8 0230a0e1
	ldrsh    r0, [lr, r4]             ; 0225C4BC f4009ee1
	ldrsh    r1, [ip, r4]             ; 0225C4C0 f4109ce1
	mov      r2, r5                   ; 0225C4C4 0520a0e1
	bl       Sub_0225C4D8             ; 0225C4C8 020000eb
	pop      {r3, r4, r5, pc}         ; 0225C4CC 3880bde8
	.word    0x02262D76          ; 0225C4D0
	.word    0x02262D74          ; 0225C4D4


Sub_0225C4D8::
; General logic (not yet identified)
; arm at 0x0225C4D8, 0xE0 bytes
; calls: Strlen_0225C5B8
; called from 8 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0225C4D8 f8432de9
	ldr      r4, [pc, #0xd0]          ; 0225C4DC d0409fe5
	mov      sb, r0                   ; 0225C4E0 0090a0e1
	ldr      r5, [r4]                 ; 0225C4E4 005094e5
	mov      r8, r1                   ; 0225C4E8 0180a0e1
	mov      r7, r2                   ; 0225C4EC 0270a0e1
	mov      r6, r3                   ; 0225C4F0 0360a0e1
	cmp      r5, #0                   ; 0225C4F4 000055e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225C4F8 f883bd08
	ldr      r4, [r5, #0x74]          ; 0225C4FC 744095e5
	ldr      r0, [r4, #0xc]           ; 0225C500 0c0094e5
	cmp      sb, r0                   ; 0225C504 000059e1
	bne      .loc_0225C518            ; 0225C508 0200001a
	ldr      r0, [r4, #0x10]          ; 0225C50C 100094e5
	cmp      r8, r0                   ; 0225C510 000058e1
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225C514 f883bd08
.loc_0225C518:
	tst      r6, #0x20                ; 0225C518 200016e3
	bne      .loc_0225C55C            ; 0225C51C 0e00001a
	ldr      r0, [r5, #0x1c]          ; 0225C520 1c0095e5
	tst      r0, #0x40                ; 0225C524 400010e3
	beq      .loc_0225C534            ; 0225C528 0100000a
	ldr      r0, [r4, #0x1c]          ; 0225C52C 1c0094e5
	b        .loc_0225C538            ; 0225C530 000000ea
.loc_0225C534:
	ldr      r0, [r4, #0x10]          ; 0225C534 100094e5
.loc_0225C538:
	lsl      r0, r0, #0x10            ; 0225C538 0008a0e1
	asr      r0, r0, #0x10            ; 0225C53C 4008a0e1
	bl       Strlen_0225C5B8          ; 0225C540 1c0000eb
	lsl      r1, r8, #0x10            ; 0225C544 0818a0e1
	mov      r5, r0                   ; 0225C548 0050a0e1
	asr      r0, r1, #0x10            ; 0225C54C 4108a0e1
	bl       Strlen_0225C5B8          ; 0225C550 180000eb
	cmp      r0, r5                   ; 0225C554 050050e1
	popge    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225C558 f883bda8
.loc_0225C55C:
	str      r6, [r4]                 ; 0225C55C 006084e5
	str      sb, [r4, #0x18]          ; 0225C560 189084e5
	str      r8, [r4, #0x1c]          ; 0225C564 1c8084e5
	tst      r6, #4                   ; 0225C568 040016e3
	str      r7, [r4, #0x20]          ; 0225C56C 207084e5
	moveq    r0, #0x64                ; 0225C570 6400a003
	streq    r0, [r4, #0x28]          ; 0225C574 28008405
	moveq    r0, #0                   ; 0225C578 0000a003
	movne    r0, #0x32                ; 0225C57C 3200a013
	strne    r0, [r4, #0x28]          ; 0225C580 28008415
	movne    r0, #0x14                ; 0225C584 1400a013
	str      r0, [r4, #0x2c]          ; 0225C588 2c0084e5
	ldr      r0, [pc, #0x20]          ; 0225C58C 20009fe5
	ldr      r2, [r0]                 ; 0225C590 002090e5
	ldr      r1, [r2, #0x1c]          ; 0225C594 1c1092e5
	bic      r1, r1, #0xc0            ; 0225C598 c010c1e3
	str      r1, [r2, #0x1c]          ; 0225C59C 1c1082e5
	ldr      r1, [r0]                 ; 0225C5A0 001090e5
	ldr      r0, [r1, #0x1c]          ; 0225C5A4 1c0091e5
	orr      r0, r0, #0x40            ; 0225C5A8 400080e3
	str      r0, [r1, #0x1c]          ; 0225C5AC 1c0081e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225C5B0 f883bde8
	.word    0x02263EA4          ; 0225C5B4


Strlen_0225C5B8::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225C5B8, 0x3C bytes, class: strlen
; called from 1 known site(s)
	.arm
	; ptr 0x02262770
	ldr      r2, [pc, #0x30]          ; 0225C5B8 30209fe5
	mov      r3, #0                   ; 0225C5BC 0030a0e3
.loc_0225C5C0:
	lsl      r1, r3, #1               ; 0225C5C0 8310a0e1
	ldrsh    r1, [r2, r1]             ; 0225C5C4 f11092e1
	cmp      r0, r1                   ; 0225C5C8 010050e1
	moveq    r0, r3                   ; 0225C5CC 0300a001
	bxeq     lr                       ; 0225C5D0 1eff2f01
	add      r3, r3, #1               ; 0225C5D4 013083e2
	cmp      r3, #0xe                 ; 0225C5D8 0e0053e3
	blo      .loc_0225C5C0            ; 0225C5DC f7ffff3a
	cmn      r0, #1                   ; 0225C5E0 010070e3
	addeq    r3, r3, #1               ; 0225C5E4 01308302
	mov      r0, r3                   ; 0225C5E8 0300a0e1
	bx       lr                       ; 0225C5EC 1eff2fe1
	.word    0x02262770          ; 0225C5F0


Sub_0225C5F4::
; Leaf function (calls nothing)
; arm at 0x0225C5F4, 0x28 bytes
; called from 3 known site(s)
	.arm
	ldr      r1, [pc, #0x1c]          ; 0225C5F4 1c109fe5
	ldr      r1, [r1]                 ; 0225C5F8 001091e5
	cmp      r1, #0                   ; 0225C5FC 000051e3
	bxeq     lr                       ; 0225C600 1eff2f01
	ldr      r1, [r1, #0x74]          ; 0225C604 741091e5
	cmn      r0, #1                   ; 0225C608 010070e3
	moveq    r0, #0x14                ; 0225C60C 1400a003
	str      r0, [r1, #0x24]          ; 0225C610 240081e5
	bx       lr                       ; 0225C614 1eff2fe1
	.word    0x02263EA4          ; 0225C618


Sub_0225C61C::
; Leaf function (calls nothing)
; arm at 0x0225C61C, 0x24 bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 0225C61C 18009fe5
	ldr      r1, [r0]                 ; 0225C620 001090e5
	cmp      r1, #0                   ; 0225C624 000051e3
	ldrne    r0, [r1, #0x1c]          ; 0225C628 1c009115
	bicne    r0, r0, #0xc0            ; 0225C62C c000c013
	orrne    r0, r0, #0x80            ; 0225C630 80008013
	strne    r0, [r1, #0x1c]          ; 0225C634 1c008115
	bx       lr                       ; 0225C638 1eff2fe1
	.word    0x02263EA4          ; 0225C63C


Sub_0225C640::
; Leaf function (calls nothing)
; arm at 0x0225C640, 0x2C bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x20]          ; 0225C640 20109fe5
	mov      r0, #0                   ; 0225C644 0000a0e3
	ldr      r1, [r1]                 ; 0225C648 001091e5
	cmp      r1, #0                   ; 0225C64C 000051e3
	ldrne    r2, [r1, #0x74]          ; 0225C650 74209115
	subne    r1, r0, #1               ; 0225C654 01104012
	ldrne    r2, [r2, #0x10]          ; 0225C658 10209215
	cmpne    r2, r1                   ; 0225C65C 01005211
	movne    r0, #1                   ; 0225C660 0100a013
	bx       lr                       ; 0225C664 1eff2fe1
	.word    0x02263EA4          ; 0225C668


Sub_0225C66C::
; Leaf function (calls nothing)
; arm at 0x0225C66C, 0x20 bytes
; called from 3 known site(s)
	.arm
	add      r0, r0, #0xf0            ; 0225C66C f00080e2
	add      r3, r0, r1, lsl #5       ; 0225C670 813280e0
	; func pointer
	ldr      ip, [pc, #0xc]           ; 0225C674 0cc09fe5
	mov      r0, #1                   ; 0225C678 0100a0e3
	mov      r1, #0xa0                ; 0225C67C a010a0e3
	mov      r2, #0x10                ; 0225C680 1020a0e3
	bx       ip                       ; 0225C684 1cff2fe1
	.word    0x0207EFDC          ; 0225C688


Sub_0225C68C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0225C68C, 0x14C bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225C68C 70402de9
	mov      r6, r0                   ; 0225C690 0060a0e1
	ldr      r0, [r6, #0x1c]          ; 0225C694 1c0096e5
	tst      r0, #0x800               ; 0225C698 020b10e3
	popne    {r4, r5, r6, pc}         ; 0225C69C 7080bd18
	ldr      r1, [r6, #0x60]          ; 0225C6A0 601096e5
	mov      r0, #0x64                ; 0225C6A4 6400a0e3
	mul      r0, r1, r0               ; 0225C6A8 910000e0
	ldr      r1, [r6, #0x64]          ; 0225C6AC 641096e5
	bl       MathSdivSoft             ; 0225C6B0 2c1ef7eb
	cmp      r0, #0x3c                ; 0225C6B4 3c0050e3
	movgt    r4, #0                   ; 0225C6B8 0040a0c3
	movgt    r5, r4                   ; 0225C6BC 0450a0c1
	bgt      .loc_0225C6F8            ; 0225C6C0 0c0000ca
	cmp      r0, #0x1e                ; 0225C6C4 1e0050e3
	movgt    r4, #1                   ; 0225C6C8 0140a0c3
	movgt    r5, r4                   ; 0225C6CC 0450a0c1
	bgt      .loc_0225C6F8            ; 0225C6D0 080000ca
	cmp      r0, #0xa                 ; 0225C6D4 0a0050e3
	movgt    r4, #2                   ; 0225C6D8 0240a0c3
	movgt    r5, r4                   ; 0225C6DC 0450a0c1
	bgt      .loc_0225C6F8            ; 0225C6E0 040000ca
	cmp      r0, #0                   ; 0225C6E4 000050e3
	movgt    r4, #3                   ; 0225C6E8 0340a0c3
	movgt    r5, #4                   ; 0225C6EC 0450a0c3
	movle    r4, #4                   ; 0225C6F0 0440a0d3
	movle    r5, #5                   ; 0225C6F4 0550a0d3
.loc_0225C6F8:
	ldr      r0, [r6, #0x68]          ; 0225C6F8 680096e5
	cmp      r0, r5                   ; 0225C6FC 050050e1
	beq      .loc_0225C71C            ; 0225C700 0500000a
	ldr      r0, [r6, #0x30]          ; 0225C704 300096e5
	mov      r1, r5                   ; 0225C708 0510a0e1
	mvn      r2, #0                   ; 0225C70C 0020e0e3
	mov      r3, #0                   ; 0225C710 0030a0e3
	bl       ObjSetAnimEx             ; 0225C714 fea1f8eb
	str      r5, [r6, #0x68]          ; 0225C718 685086e5
.loc_0225C71C:
	ldr      r0, [r6, #0x70]          ; 0225C71C 700096e5
	cmp      r4, r0                   ; 0225C720 000054e1
	popeq    {r4, r5, r6, pc}         ; 0225C724 7080bd08
	mvn      r5, #0                   ; 0225C728 0050e0e3
	cmp      r4, r0                   ; 0225C72C 000054e1
	movlt    r5, #0xfa                ; 0225C730 fa50a0b3
	cmp      r4, #4                   ; 0225C734 040054e3
	addls    pc, pc, r4, lsl #2       ; 0225C738 04f18f90
	b        .loc_0225C78C            ; 0225C73C 120000ea
.loc_0225C740:
	b        .loc_0225C78C            ; 0225C740 110000ea
.loc_0225C744:
	b        .loc_0225C754            ; 0225C744 020000ea
.loc_0225C748:
	b        .loc_0225C760            ; 0225C748 040000ea
.loc_0225C74C:
	b        .loc_0225C76C            ; 0225C74C 060000ea
.loc_0225C750:
	b        .loc_0225C78C            ; 0225C750 0d0000ea
.loc_0225C754:
	cmp      r4, r0                   ; 0225C754 000054e1
	movgt    r5, #0xd4                ; 0225C758 d450a0c3
	b        .loc_0225C78C            ; 0225C75C 0a0000ea
.loc_0225C760:
	cmp      r4, r0                   ; 0225C760 000054e1
	movgt    r5, #0xd5                ; 0225C764 d550a0c3
	b        .loc_0225C78C            ; 0225C768 070000ea
.loc_0225C76C:
	cmp      r4, r0                   ; 0225C76C 000054e1
	ldr      r0, [r6, #0x2c]          ; 0225C770 2c0096e5
	mov      r1, #2                   ; 0225C774 0210a0e3
	movgt    r5, #0xe7                ; 0225C778 e750a0c3
	bl       ObjFlagsClear            ; 0225C77C 4aa2f8eb
	ldr      r0, [r6, #0x1c]          ; 0225C780 1c0096e5
	orr      r0, r0, #0x100           ; 0225C784 010c80e3
	str      r0, [r6, #0x1c]          ; 0225C788 1c0086e5
.loc_0225C78C:
	cmp      r4, #3                   ; 0225C78C 030054e3
	beq      .loc_0225C7B4            ; 0225C790 0700000a
	mov      r0, #0xe7                ; 0225C794 e700a0e3
	bl       SoundEffectStop          ; 0225C798 cfbef8eb
	ldr      r0, [r6, #0x2c]          ; 0225C79C 2c0096e5
	mov      r1, #2                   ; 0225C7A0 0210a0e3
	bl       ObjFlagsSet              ; 0225C7A4 36a2f8eb
	ldr      r0, [r6, #0x1c]          ; 0225C7A8 1c0096e5
	bic      r0, r0, #0x100           ; 0225C7AC 010cc0e3
	str      r0, [r6, #0x1c]          ; 0225C7B0 1c0086e5
.loc_0225C7B4:
	ldr      r0, [r6, #0x1c]          ; 0225C7B4 1c0096e5
	tst      r0, #0x1000              ; 0225C7B8 010a10e3
	bne      .loc_0225C7D0            ; 0225C7BC 0300001a
	cmn      r5, #1                   ; 0225C7C0 010075e3
	beq      .loc_0225C7D0            ; 0225C7C4 0100000a
	mov      r0, r5                   ; 0225C7C8 0500a0e1
	bl       SoundEffectPlay          ; 0225C7CC 80bef8eb
.loc_0225C7D0:
	str      r4, [r6, #0x70]          ; 0225C7D0 704086e5
	pop      {r4, r5, r6, pc}         ; 0225C7D4 7080bde8


Sub_0225C7D8::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225C7D8, 0xB0 bytes
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225C7D8 38402de9
	movs     r4, r1                   ; 0225C7DC 0140b0e1
	mov      r5, r0                   ; 0225C7E0 0050a0e1
	bne      .loc_0225C810            ; 0225C7E4 0900001a
	ldr      r0, [pc, #0x90]          ; 0225C7E8 90009fe5
	mov      r1, #0xb8                ; 0225C7EC b810a0e3
	ldr      r0, [r0]                 ; 0225C7F0 000090e5
	mov      r2, #4                   ; 0225C7F4 0420a0e3
	bl       HeapAlloc                ; 0225C7F8 b32ff7eb
	movs     r4, r0                   ; 0225C7FC 0040b0e1
	beq      .loc_0225C808            ; 0225C800 0000000a
	bl       AllocCountInc            ; 0225C804 4376f8eb
.loc_0225C808:
	mov      r0, #2                   ; 0225C808 0200a0e3
	b        .loc_0225C814            ; 0225C80C 000000ea
.loc_0225C810:
	mov      r0, #0                   ; 0225C810 0000a0e3
.loc_0225C814:
	str      r0, [r4, #4]             ; 0225C814 040084e5
	ldr      r0, [pc, #0x64]          ; 0225C818 64009fe5
	mov      r2, #0                   ; 0225C81C 0020a0e3
	str      r0, [r4]                 ; 0225C820 000084e5
	str      r2, [r4, #8]             ; 0225C824 082084e5
	str      r2, [r4, #0x10]          ; 0225C828 102084e5
	str      r5, [r4, #0xc]           ; 0225C82C 0c5084e5
	mvn      r1, #0                   ; 0225C830 0010e0e3
.loc_0225C834:
	add      r0, r4, r2, lsl #2       ; 0225C834 020184e0
	add      r2, r2, #1               ; 0225C838 012082e2
	str      r1, [r0, #0x20]          ; 0225C83C 201080e5
	cmp      r2, #3                   ; 0225C840 030052e3
	blt      .loc_0225C834            ; 0225C844 faffffba
	mov      r2, #0                   ; 0225C848 0020a0e3
	mov      r1, r2                   ; 0225C84C 0210a0e1
.loc_0225C850:
	add      r0, r4, r2, lsl #2       ; 0225C850 020184e0
	add      r2, r2, #1               ; 0225C854 012082e2
	str      r1, [r0, #0x60]          ; 0225C858 601080e5
	cmp      r2, #2                   ; 0225C85C 020052e3
	blt      .loc_0225C850            ; 0225C860 faffffba
	mvn      r1, #0                   ; 0225C864 0010e0e3
	str      r1, [r4, #0x18]          ; 0225C868 181084e5
	str      r1, [r4, #0x1c]          ; 0225C86C 1c1084e5
	str      r1, [r4, #0x6c]          ; 0225C870 6c1084e5
	mov      r0, r4                   ; 0225C874 0400a0e1
	str      r1, [r4, #0x70]          ; 0225C878 701084e5
	pop      {r3, r4, r5, pc}         ; 0225C87C 3880bde8
	.word    0x02173614          ; 0225C880
	.word    0x52535054          ; 0225C884

