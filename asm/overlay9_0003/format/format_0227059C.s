; format/format_0227059C.s  0x0227059C-0x02272028  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


NetSub_0227059C::
; Leaf function (calls nothing)
; arm at 0x0227059C, 0x40 bytes
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0227059C 38402de9
	mov      r5, r0                   ; 022705A0 0050a0e1
	mov      r4, r1                   ; 022705A4 0140a0e1
	; func pointer
	ldr      r0, [pc, #0x28]          ; 022705A8 28009fe5
	mov      r1, #0x200               ; 022705AC 021ca0e3
	bl       TaskCreate               ; 022705B0 9d22f8eb
	mov      r1, #0                   ; 022705B4 0010a0e3
	str      r1, [r0, #0x20]          ; 022705B8 201080e5
	str      r4, [r0, #0x1c]          ; 022705BC 1c4080e5
	str      r5, [r0, #0x24]          ; 022705C0 245080e5
	str      r1, [r5]                 ; 022705C4 001085e5
	str      r1, [r0, #0x2c]          ; 022705C8 2c1080e5
	str      r1, [r0, #0x30]          ; 022705CC 301080e5
	str      r1, [r0, #0x34]          ; 022705D0 341080e5
	pop      {r3, r4, r5, pc}         ; 022705D4 3880bde8
	; func pointer -> Sub_022705DC
	.word    0x022705DC          ; 022705D8


Sub_022705DC::
; General logic (not yet identified)
; arm at 0x022705DC, 0x220 bytes
; calls: Sub_022707FC, Sub_02266FA8, Sub_02266F0C, Sub_02266FFC, Sub_02267038, Sub_02267054, Sub_02270A60
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 022705DC 70402de9
	mov      r6, #0xfa0               ; 022705E0 fa6ea0e3
	bl       TaskGetCurrent           ; 022705E4 d522f8eb
	mov      r4, r0                   ; 022705E8 0040a0e1
	ldr      r1, [r4, #0x20]          ; 022705EC 201094e5
	cmp      r1, #0x7d0               ; 022705F0 7d0e51e3
	bgt      .loc_02270624            ; 022705F4 0a0000ca
	bge      .loc_02270718            ; 022705F8 460000aa
	cmp      r1, #0x3e8               ; 022705FC fa0f51e3
	bgt      .loc_02270614            ; 02270600 030000ca
	bge      .loc_02270694            ; 02270604 220000aa
	cmp      r1, #0                   ; 02270608 000051e3
	beq      .loc_02270664            ; 0227060C 1400000a
	pop      {r4, r5, r6, pc}         ; 02270610 7080bde8
.loc_02270614:
	ldr      r0, [pc, #0x1d4]         ; 02270614 d4019fe5
	cmp      r1, r0                   ; 02270618 000051e1
	beq      .loc_022706D8            ; 0227061C 2d00000a
	pop      {r4, r5, r6, pc}         ; 02270620 7080bde8
.loc_02270624:
	ldr      r5, [pc, #0x1c8]         ; 02270624 c8519fe5
	cmp      r1, r5                   ; 02270628 050051e1
	bgt      .loc_02270644            ; 0227062C 040000ca
	bge      .loc_02270774            ; 02270630 4f0000aa
	sub      r0, r5, #0x64            ; 02270634 640045e2
	cmp      r1, r0                   ; 02270638 000051e1
	beq      .loc_02270744            ; 0227063C 4000000a
	pop      {r4, r5, r6, pc}         ; 02270640 7080bde8
.loc_02270644:
	cmp      r1, #0xfa0               ; 02270644 fa0e51e3
	bgt      .loc_02270654            ; 02270648 010000ca
	beq      .loc_0227079C            ; 0227064C 5200000a
	pop      {r4, r5, r6, pc}         ; 02270650 7080bde8
.loc_02270654:
	add      r0, r5, #0x3e8           ; 02270654 fa0f85e2
	cmp      r1, r0                   ; 02270658 000051e1
	beq      .loc_022707BC            ; 0227065C 5600000a
	pop      {r4, r5, r6, pc}         ; 02270660 7080bde8
.loc_02270664:
	mov      r0, #0xe                 ; 02270664 0e00a0e3
	bl       ModeChange               ; 02270668 274df8eb
	mov      r0, r4                   ; 0227066C 0400a0e1
	bl       Sub_022707FC             ; 02270670 610000eb
	mov      r1, #0                   ; 02270674 0010a0e3
	mov      r2, r1                   ; 02270678 0120a0e1
	sub      r3, r1, #1               ; 0227067C 013041e2
	mov      r0, #3                   ; 02270680 0300a0e3
	bl       ScreenEffectStart        ; 02270684 5824f8eb
	mov      r0, #0x3e8               ; 02270688 fa0fa0e3
	str      r0, [r4, #0x20]          ; 0227068C 200084e5
	pop      {r4, r5, r6, pc}         ; 02270690 7080bde8
.loc_02270694:
	mov      r0, #3                   ; 02270694 0300a0e3
	bl       ScreenEffectIsIdle       ; 02270698 a024f8eb
	cmp      r0, #0                   ; 0227069C 000050e3
	popeq    {r4, r5, r6, pc}         ; 022706A0 7080bd08
	bl       Sub_02266FA8             ; 022706A4 3fdaffeb
	cmp      r0, #0                   ; 022706A8 000050e3
	strne    r6, [r4, #0x20]          ; 022706AC 20608415
	popne    {r4, r5, r6, pc}         ; 022706B0 7080bd18
	bl       Sub_02266F0C             ; 022706B4 14daffeb
	cmp      r0, #0                   ; 022706B8 000050e3
	popne    {r4, r5, r6, pc}         ; 022706BC 7080bd18
	mov      r0, #1                   ; 022706C0 0100a0e3
	bl       Sub_02266FFC             ; 022706C4 4cdaffeb
	cmp      r0, #0                   ; 022706C8 000050e3
	ldrne    r0, [pc, #0x11c]         ; 022706CC 1c019f15
	strne    r0, [r4, #0x20]          ; 022706D0 20008415
	pop      {r4, r5, r6, pc}         ; 022706D4 7080bde8
.loc_022706D8:
	bl       Sub_02266FA8             ; 022706D8 32daffeb
	cmp      r0, #0                   ; 022706DC 000050e3
	strne    r6, [r4, #0x20]          ; 022706E0 20608415
	popne    {r4, r5, r6, pc}         ; 022706E4 7080bd18
	bl       Sub_02266F0C             ; 022706E8 07daffeb
	cmp      r0, #0                   ; 022706EC 000050e3
	popne    {r4, r5, r6, pc}         ; 022706F0 7080bd18
	bl       Sub_02267038             ; 022706F4 4fdaffeb
	cmp      r0, #1                   ; 022706F8 010050e3
	popne    {r4, r5, r6, pc}         ; 022706FC 7080bd18
	bl       Sub_02267054             ; 02270700 53daffeb
	mov      r0, #0x12c               ; 02270704 4b0fa0e3
	str      r0, [r4, #0x34]          ; 02270708 340084e5
	mov      r0, #0x7d0               ; 0227070C 7d0ea0e3
	str      r0, [r4, #0x20]          ; 02270710 200084e5
	pop      {r4, r5, r6, pc}         ; 02270714 7080bde8
.loc_02270718:
	bl       Sub_02266FA8             ; 02270718 22daffeb
	cmp      r0, #0                   ; 0227071C 000050e3
	strne    r6, [r4, #0x20]          ; 02270720 20608415
	popne    {r4, r5, r6, pc}         ; 02270724 7080bd18
	ldr      r0, [r4, #0x34]          ; 02270728 340094e5
	sub      r0, r0, #1               ; 0227072C 010040e2
	str      r0, [r4, #0x34]          ; 02270730 340084e5
	cmp      r0, #0                   ; 02270734 000050e3
	ldrle    r0, [pc, #0xb8]          ; 02270738 b8009fd5
	strle    r0, [r4, #0x20]          ; 0227073C 200084d5
	pop      {r4, r5, r6, pc}         ; 02270740 7080bde8
.loc_02270744:
	bl       Sub_02266FA8             ; 02270744 17daffeb
	cmp      r0, #0                   ; 02270748 000050e3
	strne    r6, [r4, #0x20]          ; 0227074C 20608415
	popne    {r4, r5, r6, pc}         ; 02270750 7080bd18
	bl       Sub_02266F0C             ; 02270754 ecd9ffeb
	cmp      r0, #0                   ; 02270758 000050e3
	popne    {r4, r5, r6, pc}         ; 0227075C 7080bd18
	mov      r0, #2                   ; 02270760 0200a0e3
	bl       Sub_02266FFC             ; 02270764 24daffeb
	cmp      r0, #0                   ; 02270768 000050e3
	strne    r5, [r4, #0x20]          ; 0227076C 20508415
	pop      {r4, r5, r6, pc}         ; 02270770 7080bde8
.loc_02270774:
	bl       Sub_02266FA8             ; 02270774 0bdaffeb
	cmp      r0, #0                   ; 02270778 000050e3
	strne    r6, [r4, #0x20]          ; 0227077C 20608415
	popne    {r4, r5, r6, pc}         ; 02270780 7080bd18
	bl       Sub_02266F0C             ; 02270784 e0d9ffeb
	cmp      r0, #0                   ; 02270788 000050e3
	popne    {r4, r5, r6, pc}         ; 0227078C 7080bd18
	bl       Sub_02267054             ; 02270790 2fdaffeb
	str      r6, [r4, #0x20]          ; 02270794 206084e5
	pop      {r4, r5, r6, pc}         ; 02270798 7080bde8
.loc_0227079C:
	mov      r2, #0                   ; 0227079C 0020a0e3
	sub      r3, r2, #1               ; 022707A0 013042e2
	mov      r0, #3                   ; 022707A4 0300a0e3
	mov      r1, #1                   ; 022707A8 0110a0e3
	bl       ScreenEffectStart        ; 022707AC 0e24f8eb
	add      r0, r5, #0x3e8           ; 022707B0 fa0f85e2
	str      r0, [r4, #0x20]          ; 022707B4 200084e5
	pop      {r4, r5, r6, pc}         ; 022707B8 7080bde8
.loc_022707BC:
	mov      r0, #3                   ; 022707BC 0300a0e3
	bl       ScreenEffectIsIdle       ; 022707C0 5624f8eb
	cmp      r0, #0                   ; 022707C4 000050e3
	popeq    {r4, r5, r6, pc}         ; 022707C8 7080bd08
	mov      r0, r4                   ; 022707CC 0400a0e1
	bl       Sub_02270A60             ; 022707D0 a20000eb
	ldr      r0, [r4, #0x24]          ; 022707D4 240094e5
	mov      r1, #1                   ; 022707D8 0110a0e3
	str      r1, [r0]                 ; 022707DC 001080e5
	bl       Display_02083B54         ; 022707E0 db4cf8eb
	mov      r0, r4                   ; 022707E4 0400a0e1
	bl       TaskDelete               ; 022707E8 4a22f8eb
	pop      {r4, r5, r6, pc}         ; 022707EC 7080bde8
	.word    0x0000044C          ; 022707F0
	.word    0x00000C1C          ; 022707F4
	.word    0x00000BB8          ; 022707F8


Sub_022707FC::
; General logic (not yet identified)
; arm at 0x022707FC, 0x264 bytes
; calls: Sub_02269FF0, Sub_0226AFD0, Sub_0226AE7C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 022707FC f0412de9
	sub      sp, sp, #0x48            ; 02270800 48d04de2
	; ptr 0x022749D0
	ldr      r1, [pc, #0x248]         ; 02270804 48129fe5
	mov      r4, r0                   ; 02270808 0040a0e1
	add      r3, sp, #0x3c            ; 0227080C 3c308de2
	ldm      r1, {r0, r1, r2}         ; 02270810 070091e8
	stm      r3, {r0, r1, r2}         ; 02270814 070083e8
	mov      r7, #0                   ; 02270818 0070a0e3
	ldr      r1, [r4, #0x1c]          ; 0227081C 1c1094e5
	mov      r0, #0xa3                ; 02270820 a300a0e3
	cmp      r1, #0                   ; 02270824 000051e3
	moveq    r0, #0xa4                ; 02270828 a400a003
	cmp      r1, #1                   ; 0227082C 010051e3
	moveq    r0, #0xa6                ; 02270830 a600a003
	cmp      r1, #2                   ; 02270834 020051e3
	moveq    r0, #0xa7                ; 02270838 a700a003
	cmp      r1, #3                   ; 0227083C 030051e3
	moveq    r0, #0xa8                ; 02270840 a800a003
	cmp      r1, #4                   ; 02270844 040051e3
	mov      r1, #0x61                ; 02270848 6110a0e3
	mov      r5, #1                   ; 0227084C 0150a0e3
	str      r1, [sp, #0x18]          ; 02270850 18108de5
	add      r6, sp, #0x18            ; 02270854 18608de2
	str      r7, [sp, #0x1c]          ; 02270858 1c708de5
	str      r7, [sp, #0x20]          ; 0227085C 20708de5
	strb     r7, [sp, #0x30]          ; 02270860 3070cde5
	strb     r7, [sp, #0x31]          ; 02270864 3170cde5
	moveq    r0, #0xa9                ; 02270868 a900a003
	mov      r1, r5                   ; 0227086C 0510a0e1
	mov      r2, r7                   ; 02270870 0720a0e1
	mov      r3, r7                   ; 02270874 0730a0e1
	str      r6, [sp]                 ; 02270878 00608de5
	bl       ObjCreate                ; 0227087C 4a50f8eb
	str      r0, [r4, #0x28]          ; 02270880 280084e5
	add      r0, sp, #0x3c            ; 02270884 3c008de2
	mov      r1, r0                   ; 02270888 0010a0e1
	bl       Sub_021061D0             ; 0227088C 4f56faeb
	str      r0, [r4, #0x2c]          ; 02270890 2c0084e5
	sub      r1, r5, #2               ; 02270894 021045e2
	str      r7, [sp]                 ; 02270898 00708de5
	mov      r0, r5                   ; 0227089C 0500a0e1
	mov      r2, r1                   ; 022708A0 0120a0e1
	mov      r3, r5                   ; 022708A4 0530a0e1
	str      r7, [sp, #4]             ; 022708A8 04708de5
	bl       Sub_02269FF0             ; 022708AC cfe5ffeb
	add      r0, sp, #8               ; 022708B0 08008de2
	strb     r7, [r0]                 ; 022708B4 0070c0e5
	strb     r7, [r0, #1]             ; 022708B8 0170c0e5
	strb     r7, [r0, #2]             ; 022708BC 0270c0e5
	strb     r7, [r0, #3]             ; 022708C0 0370c0e5
	bl       Sub_0226AFD0             ; 022708C4 c1e9ffeb
	mov      r4, r0                   ; 022708C8 0040a0e1
	ldr      r0, [r4, #0x10]          ; 022708CC 100094e5
	add      r1, sp, #0x14            ; 022708D0 14108de2
	add      r2, sp, #0x10            ; 022708D4 10208de2
	add      r3, sp, #0xc             ; 022708D8 0c308de2
	bl       PlayTimeSplit            ; 022708DC 4ef2f8eb
	mov      r0, r7                   ; 022708E0 0700a0e1
	mov      r1, r4                   ; 022708E4 0410a0e1
	bl       MsgNameSlotSet           ; 022708E8 13d2f8eb
	ldrh     r0, [r4, #0x18]          ; 022708EC b801d4e1
	add      r0, r0, #0x55            ; 022708F0 550080e2
	add      r0, r0, #0xa00           ; 022708F4 0a0c80e2
	bl       MsgGetStringBank7        ; 022708F8 dd56faeb
	mov      r1, r0                   ; 022708FC 0010a0e1
	mov      r0, r5                   ; 02270900 0500a0e1
	bl       MsgNameSlotSet           ; 02270904 0cd2f8eb
	mov      r8, #0x20                ; 02270908 2080a0e3
	str      r8, [sp]                 ; 0227090C 00808de5
	ldr      r1, [sp, #0x14]          ; 02270910 14109de5
	mov      r6, #2                   ; 02270914 0260a0e3
	mov      r7, #3                   ; 02270918 0370a0e3
	mov      r0, r6                   ; 0227091C 0600a0e1
	asr      r2, r1, #0x1f            ; 02270920 c12fa0e1
	mov      r3, r7                   ; 02270924 0730a0e1
	bl       Sub_020A5168             ; 02270928 0ed2f8eb
	str      r5, [sp]                 ; 0227092C 00508de5
	ldr      r1, [sp, #0x10]          ; 02270930 10109de5
	mov      r0, r7                   ; 02270934 0700a0e1
	mov      r3, r6                   ; 02270938 0630a0e1
	asr      r2, r1, #0x1f            ; 0227093C c12fa0e1
	bl       Sub_020A5168             ; 02270940 08d2f8eb
	str      r5, [sp]                 ; 02270944 00508de5
	ldr      r1, [sp, #0xc]           ; 02270948 0c109de5
	mov      r3, r6                   ; 0227094C 0630a0e1
	mov      r6, #4                   ; 02270950 0460a0e3
	mov      r0, r6                   ; 02270954 0600a0e1
	asr      r2, r1, #0x1f            ; 02270958 c12fa0e1
	bl       Sub_020A5168             ; 0227095C 01d2f8eb
	str      r8, [sp]                 ; 02270960 00808de5
	ldr      r1, [r4, #0x14]          ; 02270964 141094e5
	mov      r5, #6                   ; 02270968 0650a0e3
	mov      r0, #5                   ; 0227096C 0500a0e3
	asr      r2, r1, #0x1f            ; 02270970 c12fa0e1
	mov      r3, r5                   ; 02270974 0530a0e1
	bl       Sub_020A5168             ; 02270978 fad1f8eb
	str      r8, [sp]                 ; 0227097C 00808de5
	ldrh     r1, [r4, #0x1a]          ; 02270980 ba11d4e1
	mov      r0, r5                   ; 02270984 0500a0e1
	mov      r2, #0                   ; 02270988 0020a0e3
	mov      r3, r7                   ; 0227098C 0730a0e1
	bl       Sub_020A5168             ; 02270990 f4d1f8eb
	str      r8, [sp]                 ; 02270994 00808de5
	ldrh     r1, [r4, #0x1c]          ; 02270998 bc11d4e1
	mov      r0, #7                   ; 0227099C 0700a0e3
	mov      r2, #0                   ; 022709A0 0020a0e3
	mov      r3, r7                   ; 022709A4 0730a0e1
	bl       Sub_020A5168             ; 022709A8 eed1f8eb
	str      r8, [sp]                 ; 022709AC 00808de5
	ldrh     r1, [r4, #0x1e]          ; 022709B0 be11d4e1
	mov      r3, r7                   ; 022709B4 0730a0e1
	mov      r0, #8                   ; 022709B8 0800a0e3
	mov      r2, #0                   ; 022709BC 0020a0e3
	bl       Sub_020A5168             ; 022709C0 e8d1f8eb
	ldr      r0, [pc, #0x8c]          ; 022709C4 8c009fe5
	add      r1, r5, #0x1dc           ; 022709C8 771f85e2
	ldr      r0, [r0]                 ; 022709CC 000090e5
	mov      r2, r6                   ; 022709D0 0620a0e1
	bl       HeapAlloc                ; 022709D4 3cdff6eb
	movs     r5, r0                   ; 022709D8 0050b0e1
	beq      .loc_022709E4            ; 022709DC 0000000a
	bl       AllocCountInc            ; 022709E0 cc25f8eb
.loc_022709E4:
	mov      r4, #0                   ; 022709E4 0040a0e3
	ldr      r2, [pc, #0x6c]          ; 022709E8 6c209fe5
	mov      r0, r5                   ; 022709EC 0500a0e1
	mov      r1, r4                   ; 022709F0 0410a0e1
	bl       MiCpuFill8               ; 022709F4 635df6eb
	mov      r0, #0x24                ; 022709F8 2400a0e3
	bl       Sub_0226AE7C             ; 022709FC 1ee9ffeb
	mov      r1, r5                   ; 02270A00 0510a0e1
	mov      r2, #0xf0                ; 02270A04 f020a0e3
	bl       MsgExpandEscapes         ; 02270A08 cccff8eb
	bl       Sub_02111110             ; 02270A0C bf81faeb
	add      r0, sp, #8               ; 02270A10 08008de2
	bl       Sub_02111140             ; 02270A14 c981faeb
	mov      r0, r4                   ; 02270A18 0400a0e1
	mov      r1, r4                   ; 02270A1C 0410a0e1
	mov      r3, r4                   ; 02270A20 0430a0e1
	mov      r2, #1                   ; 02270A24 0120a0e3
	str      r5, [sp]                 ; 02270A28 00508de5
	bl       Sub_021111B0             ; 02270A2C df81faeb
	cmp      r5, #0                   ; 02270A30 000055e3
	beq      .loc_02270A3C            ; 02270A34 0000000a
	bl       AllocCountDec            ; 02270A38 bc25f8eb
.loc_02270A3C:
	ldr      r0, [pc, #0x14]          ; 02270A3C 14009fe5
	mov      r1, r5                   ; 02270A40 0510a0e1
	ldr      r0, [r0]                 ; 02270A44 000090e5
	bl       HeapFree                 ; 02270A48 2bdff6eb
	add      sp, sp, #0x48            ; 02270A4C 48d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02270A50 f081bde8
	.word    0x022749D0          ; 02270A54
	.word    0x02173614          ; 02270A58
	.word    0x000001E2          ; 02270A5C


Sub_02270A60::
; General logic (not yet identified)
; arm at 0x02270A60, 0x24 bytes
; calls: Sub_0226A0C4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02270A60 10402de9
	mov      r4, r0                   ; 02270A64 0040a0e1
	bl       Sub_0211129C             ; 02270A68 0b82faeb
	ldr      r0, [r4, #0x28]          ; 02270A6C 280094e5
	bl       ObjDestroy               ; 02270A70 cb50f8eb
	bl       Sub_0226A0C4             ; 02270A74 92e5ffeb
	ldr      r0, [r4, #0x2c]          ; 02270A78 2c0094e5
	bl       Sub_02106358             ; 02270A7C 3556faeb
	pop      {r4, pc}                 ; 02270A80 1080bde8


NetSub_02270A84::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02270A84, 0x88 bytes, class: memcpy
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02270A84 70402de9
	mov      r4, r0                   ; 02270A88 0040a0e1
	mov      r6, #0                   ; 02270A8C 0060a0e3
.loc_02270A90:
	mov      r0, r6                   ; 02270A90 0600a0e1
	bl       SaveDigimonGet           ; 02270A94 f2f4f8eb
	mov      r5, r0                   ; 02270A98 0050a0e1
	bl       DigimonUidValid          ; 02270A9C f9f4f8eb
	cmp      r0, #0                   ; 02270AA0 000050e3
	beq      .loc_02270AC0            ; 02270AA4 0500000a
	ldr      r0, [r5, #0x24]          ; 02270AA8 240095e5
	cmp      r4, #0                   ; 02270AAC 000054e3
	orrne    r0, r0, #0x200           ; 02270AB0 020c8013
	strne    r0, [r5, #0x24]          ; 02270AB4 24008515
	biceq    r0, r0, #0x200           ; 02270AB8 020cc003
	streq    r0, [r5, #0x24]          ; 02270ABC 24008505
.loc_02270AC0:
	add      r6, r6, #1               ; 02270AC0 016086e2
	cmp      r6, #0x28                ; 02270AC4 280056e3
	blt      .loc_02270A90            ; 02270AC8 f0ffffba
	mov      r5, #0                   ; 02270ACC 0050a0e3
.loc_02270AD0:
	bl       FarmGetCount             ; 02270AD0 51f7f8eb
	cmp      r5, r0                   ; 02270AD4 000055e1
	bge      .loc_02270AFC            ; 02270AD8 070000aa
	mov      r0, r5                   ; 02270ADC 0500a0e1
	bl       Sub_020AE8B8             ; 02270AE0 74f7f8eb
	ldr      r1, [r0]                 ; 02270AE4 001090e5
	cmp      r4, #0                   ; 02270AE8 000054e3
	orrne    r1, r1, #2               ; 02270AEC 02108113
	strne    r1, [r0]                 ; 02270AF0 00108015
	biceq    r1, r1, #2               ; 02270AF4 0210c103
	streq    r1, [r0]                 ; 02270AF8 00108005
.loc_02270AFC:
	add      r5, r5, #1               ; 02270AFC 015085e2
	cmp      r5, #4                   ; 02270B00 040055e3
	blt      .loc_02270AD0            ; 02270B04 f1ffffba
	pop      {r4, r5, r6, pc}         ; 02270B08 7080bde8


NetSub_02270B0C::
; General logic (not yet identified)
; arm at 0x02270B0C, 0x58 bytes
; calls: NetSub_02270A84
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02270B0C 70402de9
	mov      r4, #0                   ; 02270B10 0040a0e3
	mov      r6, r0                   ; 02270B14 0060a0e1
	mov      r5, r1                   ; 02270B18 0150a0e1
	mov      r0, r4                   ; 02270B1C 0400a0e1
	bl       NetSub_02270A84          ; 02270B20 d7ffffeb
	cmp      r5, #1                   ; 02270B24 010055e3
	movls    r1, #1                   ; 02270B28 0110a093
	movls    r0, r4                   ; 02270B2C 0400a091
	strls    r1, [r6]                 ; 02270B30 00108695
	popls    {r4, r5, r6, pc}         ; 02270B34 7080bd98
	; func pointer
	ldr      r0, [pc, #0x20]          ; 02270B38 20009fe5
	mov      r1, #0x200               ; 02270B3C 021ca0e3
	bl       TaskCreate               ; 02270B40 3921f8eb
	str      r5, [r0, #0x1c]          ; 02270B44 1c5080e5
	str      r4, [r0, #0x24]          ; 02270B48 244080e5
	str      r6, [r0, #0x20]          ; 02270B4C 206080e5
	str      r4, [r6]                 ; 02270B50 004086e5
	str      r4, [r0, #0x28]          ; 02270B54 284080e5
	mov      r0, #1                   ; 02270B58 0100a0e3
	pop      {r4, r5, r6, pc}         ; 02270B5C 7080bde8
	; func pointer -> Sub_02270B64
	.word    0x02270B64          ; 02270B60


Sub_02270B64::
; Contains a loop
; arm at 0x02270B64, 0x150 bytes
; calls: Sub_02270CB4, Sub_02266FA8, Sub_02270DC4, Sub_02270E7C
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02270B64 10402de9
	sub      sp, sp, #8               ; 02270B68 08d04de2
	bl       TaskGetCurrent           ; 02270B6C 7321f8eb
	mov      r4, r0                   ; 02270B70 0040a0e1
	ldr      r2, [r4, #0x24]          ; 02270B74 242094e5
	cmp      r2, #0x7d0               ; 02270B78 7d0e52e3
	bgt      .loc_02270BA8            ; 02270B7C 090000ca
	bge      .loc_02270C1C            ; 02270B80 250000aa
	cmp      r2, #0                   ; 02270B84 000052e3
	bgt      .loc_02270B98            ; 02270B88 020000ca
	beq      .loc_02270BD0            ; 02270B8C 0f00000a
	add      sp, sp, #8               ; 02270B90 08d08de2
	pop      {r4, pc}                 ; 02270B94 1080bde8
.loc_02270B98:
	cmp      r2, #0x3e8               ; 02270B98 fa0f52e3
	beq      .loc_02270BE4            ; 02270B9C 1000000a
	add      sp, sp, #8               ; 02270BA0 08d08de2
	pop      {r4, pc}                 ; 02270BA4 1080bde8
.loc_02270BA8:
	ldr      r1, [pc, #0x100]         ; 02270BA8 00119fe5
	cmp      r2, r1                   ; 02270BAC 010052e1
	bgt      .loc_02270BC0            ; 02270BB0 020000ca
	beq      .loc_02270C7C            ; 02270BB4 3000000a
	add      sp, sp, #8               ; 02270BB8 08d08de2
	pop      {r4, pc}                 ; 02270BBC 1080bde8
.loc_02270BC0:
	cmp      r2, #0xfa0               ; 02270BC0 fa0e52e3
	beq      .loc_02270C90            ; 02270BC4 3100000a
	add      sp, sp, #8               ; 02270BC8 08d08de2
	pop      {r4, pc}                 ; 02270BCC 1080bde8
.loc_02270BD0:
	bl       Sub_02270CB4             ; 02270BD0 370000eb
	mov      r0, #0x3e8               ; 02270BD4 fa0fa0e3
	add      sp, sp, #8               ; 02270BD8 08d08de2
	str      r0, [r4, #0x24]          ; 02270BDC 240084e5
	pop      {r4, pc}                 ; 02270BE0 1080bde8
.loc_02270BE4:
	ldr      r1, [r4, #0x28]          ; 02270BE4 281094e5
	mov      r2, #0                   ; 02270BE8 0020a0e3
	add      r0, r1, #0x3c8           ; 02270BEC f20f81e2
	str      r0, [sp]                 ; 02270BF0 00008de5
	add      ip, r1, #0x3f4           ; 02270BF4 fdcf81e2
	add      r0, r1, #0x318           ; 02270BF8 c60f81e2
	mov      r3, r2                   ; 02270BFC 0230a0e1
	mov      r1, #0x2c                ; 02270C00 2c10a0e3
	str      ip, [sp, #4]             ; 02270C04 04c08de5
	bl       Sub_0205F2D8             ; 02270C08 b2b9f7eb
	mov      r0, #0x7d0               ; 02270C0C 7d0ea0e3
	add      sp, sp, #8               ; 02270C10 08d08de2
	str      r0, [r4, #0x24]          ; 02270C14 240084e5
	pop      {r4, pc}                 ; 02270C18 1080bde8
.loc_02270C1C:
	bl       Sub_02266FA8             ; 02270C1C e1d8ffeb
	cmp      r0, #0                   ; 02270C20 000050e3
	movne    r0, #0xfa0               ; 02270C24 fa0ea013
	addne    sp, sp, #8               ; 02270C28 08d08d12
	strne    r0, [r4, #0x24]          ; 02270C2C 24008415
	popne    {r4, pc}                 ; 02270C30 1080bd18
	bl       Sub_0205F310             ; 02270C34 b5b9f7eb
	cmp      r0, #1                   ; 02270C38 010050e3
	addeq    sp, sp, #8               ; 02270C3C 08d08d02
	popeq    {r4, pc}                 ; 02270C40 1080bd08
	cmp      r0, #3                   ; 02270C44 030050e3
	bne      .loc_02270C6C            ; 02270C48 0700001a
	mov      r2, #0                   ; 02270C4C 0020a0e3
	mov      r1, #1                   ; 02270C50 0110a0e3
.loc_02270C54:
	ldr      r0, [r4, #0x28]          ; 02270C54 280094e5
	add      r0, r0, r2               ; 02270C58 020080e0
	add      r2, r2, #1               ; 02270C5C 012082e2
	strb     r1, [r0, #0x3c8]         ; 02270C60 c813c0e5
	cmp      r2, #0x2c                ; 02270C64 2c0052e3
	blt      .loc_02270C54            ; 02270C68 f9ffffba
.loc_02270C6C:
	ldr      r0, [pc, #0x3c]          ; 02270C6C 3c009fe5
	add      sp, sp, #8               ; 02270C70 08d08de2
	str      r0, [r4, #0x24]          ; 02270C74 240084e5
	pop      {r4, pc}                 ; 02270C78 1080bde8
.loc_02270C7C:
	bl       Sub_02270DC4             ; 02270C7C 500000eb
	mov      r0, #0xfa0               ; 02270C80 fa0ea0e3
	add      sp, sp, #8               ; 02270C84 08d08de2
	str      r0, [r4, #0x24]          ; 02270C88 240084e5
	pop      {r4, pc}                 ; 02270C8C 1080bde8
.loc_02270C90:
	bl       Sub_02270E7C             ; 02270C90 790000eb
	ldr      r1, [r4, #0x20]          ; 02270C94 201094e5
	mov      r2, #1                   ; 02270C98 0120a0e3
	mov      r0, r4                   ; 02270C9C 0400a0e1
	str      r2, [r1]                 ; 02270CA0 002081e5
	bl       TaskDelete               ; 02270CA4 1b21f8eb
	add      sp, sp, #8               ; 02270CA8 08d08de2
	pop      {r4, pc}                 ; 02270CAC 1080bde8
	.word    0x00000BB8          ; 02270CB0


Sub_02270CB4::
; Uses multiply instructions
; Contains a loop
; arm at 0x02270CB4, 0x110 bytes
; calls: Sub_02267070, Sub_02266B00
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02270CB4 f0412de9
	mov      r5, #0x3f8               ; 02270CB8 fe5fa0e3
	mov      r4, r0                   ; 02270CBC 0040a0e1
	mov      r0, r5                   ; 02270CC0 0500a0e1
	mov      r1, #4                   ; 02270CC4 0410a0e3
	bl       Sub_02267070             ; 02270CC8 e8d8ffeb
	mov      r8, #0                   ; 02270CCC 0080a0e3
	mov      r1, r8                   ; 02270CD0 0810a0e1
	mov      r2, r5                   ; 02270CD4 0520a0e1
	str      r0, [r4, #0x28]          ; 02270CD8 280084e5
	bl       MiCpuFill8               ; 02270CDC a95cf6eb
	mov      r6, #8                   ; 02270CE0 0860a0e3
	mov      r5, #0x12                ; 02270CE4 1250a0e3
.loc_02270CE8:
	mov      r0, r8                   ; 02270CE8 0800a0e1
	bl       SaveDigimonGet           ; 02270CEC 5cf4f8eb
	mov      r7, r0                   ; 02270CF0 0070a0e1
	bl       DigimonUidValid          ; 02270CF4 63f4f8eb
	cmp      r0, #0                   ; 02270CF8 000050e3
	beq      .loc_02270D14            ; 02270CFC 0400000a
	ldr      r0, [r4, #0x28]          ; 02270D00 280094e5
	mov      r1, r6                   ; 02270D04 0610a0e1
	mla      r0, r8, r5, r0           ; 02270D08 980520e0
	add      r2, r7, #0xe             ; 02270D0C 0e2087e2
	bl       Sub_02266B00             ; 02270D10 7ad7ffeb
.loc_02270D14:
	add      r8, r8, #1               ; 02270D14 018088e2
	cmp      r8, #0x28                ; 02270D18 280058e3
	blt      .loc_02270CE8            ; 02270D1C f1ffffba
	bl       FarmGetCount             ; 02270D20 bdf6f8eb
	mov      r7, r0                   ; 02270D24 0070a0e1
	cmp      r7, #0                   ; 02270D28 000057e3
	mov      r8, #0                   ; 02270D2C 0080a0e3
	ble      .loc_02270D68            ; 02270D30 0c0000da
	mov      r6, #8                   ; 02270D34 0860a0e3
	mov      r5, #0x12                ; 02270D38 1250a0e3
.loc_02270D3C:
	mov      r0, r8                   ; 02270D3C 0800a0e1
	bl       FarmGetName              ; 02270D40 d3f6f8eb
	ldr      r1, [r4, #0x28]          ; 02270D44 281094e5
	mov      r2, r0                   ; 02270D48 0020a0e1
	add      r0, r1, #0x2d0           ; 02270D4C 2d0e81e2
	mla      r0, r8, r5, r0           ; 02270D50 980520e0
	mov      r1, r6                   ; 02270D54 0610a0e1
	bl       Sub_02266B00             ; 02270D58 68d7ffeb
	add      r8, r8, #1               ; 02270D5C 018088e2
	cmp      r8, r7                   ; 02270D60 070058e1
	blt      .loc_02270D3C            ; 02270D64 f4ffffba
.loc_02270D68:
	mov      r5, #0                   ; 02270D68 0050a0e3
	mov      r3, r5                   ; 02270D6C 0530a0e1
	mov      r0, #0x12                ; 02270D70 1200a0e3
.loc_02270D74:
	ldr      r1, [r4, #0x28]          ; 02270D74 281094e5
	mla      r2, r3, r0, r1           ; 02270D78 931022e0
	add      r1, r1, r5, lsl #2       ; 02270D7C 051181e0
	add      r3, r3, #1               ; 02270D80 013083e2
	str      r2, [r1, #0x318]         ; 02270D84 182381e5
	cmp      r3, #0x28                ; 02270D88 280053e3
	add      r5, r5, #1               ; 02270D8C 015085e2
	blt      .loc_02270D74            ; 02270D90 f7ffffba
	mov      r6, #0                   ; 02270D94 0060a0e3
	mov      r0, #0x12                ; 02270D98 1200a0e3
.loc_02270D9C:
	ldr      r3, [r4, #0x28]          ; 02270D9C 283094e5
	add      r1, r3, #0x2d0           ; 02270DA0 2d1e83e2
	mla      r2, r6, r0, r1           ; 02270DA4 961022e0
	add      r1, r3, r5, lsl #2       ; 02270DA8 051183e0
	add      r6, r6, #1               ; 02270DAC 016086e2
	str      r2, [r1, #0x318]         ; 02270DB0 182381e5
	cmp      r6, #4                   ; 02270DB4 040056e3
	add      r5, r5, #1               ; 02270DB8 015085e2
	blt      .loc_02270D9C            ; 02270DBC f6ffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 02270DC0 f081bde8


Sub_02270DC4::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02270DC4, 0xB8 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02270DC4 f8402de9
	mov      r5, #0                   ; 02270DC8 0050a0e3
	mov      r7, r0                   ; 02270DCC 0070a0e1
	mov      r6, r5                   ; 02270DD0 0560a0e1
.loc_02270DD4:
	mov      r0, r5                   ; 02270DD4 0500a0e1
	bl       SaveDigimonGet           ; 02270DD8 21f4f8eb
	mov      r4, r0                   ; 02270DDC 0040a0e1
	bl       DigimonUidValid          ; 02270DE0 28f4f8eb
	cmp      r0, #0                   ; 02270DE4 000050e3
	beq      .loc_02270E14            ; 02270DE8 0900000a
	ldr      r0, [r7, #0x28]          ; 02270DEC 280097e5
	add      r0, r0, r5               ; 02270DF0 050080e0
	add      r0, r0, #0x300           ; 02270DF4 030c80e2
	ldrsb    r0, [r0, #0xc8]          ; 02270DF8 d80cd0e1
	cmp      r0, #0                   ; 02270DFC 000050e3
	ldr      r0, [r4, #0x24]          ; 02270E00 240094e5
	biceq    r0, r0, #0x200           ; 02270E04 020cc003
	streq    r0, [r4, #0x24]          ; 02270E08 24008405
	orrne    r0, r0, #0x200           ; 02270E0C 020c8013
	strne    r0, [r4, #0x24]          ; 02270E10 24008415
.loc_02270E14:
	add      r6, r6, #1               ; 02270E14 016086e2
	cmp      r6, #0x28                ; 02270E18 280056e3
	add      r5, r5, #1               ; 02270E1C 015085e2
	blt      .loc_02270DD4            ; 02270E20 ebffffba
	bl       FarmGetCount             ; 02270E24 7cf6f8eb
	mov      r4, r0                   ; 02270E28 0040a0e1
	mov      r6, #0                   ; 02270E2C 0060a0e3
.loc_02270E30:
	cmp      r6, r4                   ; 02270E30 040056e1
	bge      .loc_02270E68            ; 02270E34 0b0000aa
	mov      r0, r6                   ; 02270E38 0600a0e1
	bl       Sub_020AE8B8             ; 02270E3C 9df6f8eb
	ldr      r1, [r7, #0x28]          ; 02270E40 281097e5
	add      r1, r1, r5               ; 02270E44 051081e0
	add      r1, r1, #0x300           ; 02270E48 031c81e2
	ldrsb    r1, [r1, #0xc8]          ; 02270E4C d81cd1e1
	cmp      r1, #0                   ; 02270E50 000051e3
	ldr      r1, [r0]                 ; 02270E54 001090e5
	biceq    r1, r1, #2               ; 02270E58 0210c103
	streq    r1, [r0]                 ; 02270E5C 00108005
	orrne    r1, r1, #2               ; 02270E60 02108113
	strne    r1, [r0]                 ; 02270E64 00108015
.loc_02270E68:
	add      r6, r6, #1               ; 02270E68 016086e2
	cmp      r6, #4                   ; 02270E6C 040056e3
	add      r5, r5, #1               ; 02270E70 015085e2
	blt      .loc_02270E30            ; 02270E74 edffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 02270E78 f880bde8


Sub_02270E7C::
; General logic (not yet identified)
; arm at 0x02270E7C, 0x24 bytes
; calls: Sub_022670C8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02270E7C 10402de9
	mov      r4, r0                   ; 02270E80 0040a0e1
	ldr      r0, [r4, #0x28]          ; 02270E84 280094e5
	cmp      r0, #0                   ; 02270E88 000050e3
	popeq    {r4, pc}                 ; 02270E8C 1080bd08
	bl       Sub_022670C8             ; 02270E90 8cd8ffeb
	mov      r0, #0                   ; 02270E94 0000a0e3
	str      r0, [r4, #0x28]          ; 02270E98 280084e5
	pop      {r4, pc}                 ; 02270E9C 1080bde8


Sub_02270EA0::
; Leaf function (calls nothing)
; arm at 0x02270EA0, 0x2C bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02270EA0 38402de9
	ldr      r4, [sp, #0x10]          ; 02270EA4 10409de5
	mov      r5, r0                   ; 02270EA8 0050a0e1
	ldr      r1, [r4, #0x40]          ; 02270EAC 401094e5
	mov      r0, r2                   ; 02270EB0 0200a0e1
	mov      r2, #0x16c               ; 02270EB4 5b2fa0e3
	bl       MiCpuCopy8               ; 02270EB8 905cf6eb
	str      r5, [r4, #0x38]          ; 02270EBC 385084e5
	mov      r0, #1                   ; 02270EC0 0100a0e3
	str      r0, [r4, #0x44]          ; 02270EC4 440084e5
	pop      {r3, r4, r5, pc}         ; 02270EC8 3880bde8


NetSub_02270ECC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02270ECC, 0x5C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02270ECC 38402de9
	mov      r4, #0                   ; 02270ED0 0040a0e3
	mov      r1, r4                   ; 02270ED4 0410a0e1
	mov      r2, #0x16c               ; 02270ED8 5b2fa0e3
	mov      r5, r0                   ; 02270EDC 0050a0e1
	bl       MiCpuFill8               ; 02270EE0 285cf6eb
	mov      ip, r4                   ; 02270EE4 04c0a0e1
	mvn      r1, #0                   ; 02270EE8 0010e0e3
	mov      r0, #0x78                ; 02270EEC 7800a0e3
.loc_02270EF0:
	mul      r3, r4, r0               ; 02270EF0 940003e0
	str      ip, [r5, r3]             ; 02270EF4 03c085e7
	add      lr, r5, r3               ; 02270EF8 03e085e0
	add      r2, r5, r4               ; 02270EFC 042085e0
	str      ip, [lr, #4]             ; 02270F00 04c08ee5
	strb     r1, [r2, #0x168]         ; 02270F04 6811c2e5
	str      ip, [r5, r3]             ; 02270F08 03c085e7
	str      ip, [lr, #4]             ; 02270F0C 04c08ee5
	add      r4, r4, #1               ; 02270F10 014084e2
	strb     r1, [r2, #0x168]         ; 02270F14 6811c2e5
	cmp      r4, #3                   ; 02270F18 030054e3
	blt      .loc_02270EF0            ; 02270F1C f3ffffba
	strb     r1, [r5, #0x16b]         ; 02270F20 6b11c5e5
	pop      {r3, r4, r5, pc}         ; 02270F24 3880bde8


NetSub_02270F28::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02270F28, 0x58 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02270F28 f0412de9
	mov      r6, #0                   ; 02270F2C 0060a0e3
	mov      r5, #0x78                ; 02270F30 7850a0e3
	mov      r8, r0                   ; 02270F34 0080a0e1
	mov      r7, r6                   ; 02270F38 0670a0e1
	mov      r4, r5                   ; 02270F3C 0540a0e1
.loc_02270F40:
	mov      r0, r7                   ; 02270F40 0700a0e1
	bl       PartyGetUid              ; 02270F44 08f5f8eb
	cmp      r1, #0                   ; 02270F48 000051e3
	cmpeq    r0, #0                   ; 02270F4C 00005003
	beq      .loc_02270F70            ; 02270F50 0600000a
	bl       DigimonFindByUid         ; 02270F54 d4f3f8eb
	mla      r1, r6, r4, r8           ; 02270F58 968421e0
	mov      r2, r5                   ; 02270F5C 0520a0e1
	bl       MiCpuCopy8               ; 02270F60 665cf6eb
	add      r0, r8, r6               ; 02270F64 060088e0
	strb     r7, [r0, #0x168]         ; 02270F68 6871c0e5
	add      r6, r6, #1               ; 02270F6C 016086e2
.loc_02270F70:
	add      r7, r7, #1               ; 02270F70 017087e2
	cmp      r7, #5                   ; 02270F74 050057e3
	blt      .loc_02270F40            ; 02270F78 f0ffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 02270F7C f081bde8


Sub_02270F80::
; Uses multiply instructions
; Contains a loop
; arm at 0x02270F80, 0x28 bytes
; calls: Sub_0226B098
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02270F80 70402de9
	mov      r6, r0                   ; 02270F84 0060a0e1
	mov      r5, #0                   ; 02270F88 0050a0e3
	mov      r4, #0x78                ; 02270F8C 7840a0e3
.loc_02270F90:
	mla      r0, r5, r4, r6           ; 02270F90 956420e0
	bl       Sub_0226B098             ; 02270F94 3fe8ffeb
	add      r5, r5, #1               ; 02270F98 015085e2
	cmp      r5, #3                   ; 02270F9C 030055e3
	blt      .loc_02270F90            ; 02270FA0 faffffba
	pop      {r4, r5, r6, pc}         ; 02270FA4 7080bde8


NetSub_02270FA8::
; General logic (not yet identified)
; arm at 0x02270FA8, 0x74 bytes
; calls: NetSub_02270ECC, NetSub_02270F28
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02270FA8 f0412de9
	mov      r8, r0                   ; 02270FAC 0080a0e1
	mov      r7, r1                   ; 02270FB0 0170a0e1
	; func pointer
	ldr      r0, [pc, #0x5c]          ; 02270FB4 5c009fe5
	mov      r1, #0x200               ; 02270FB8 021ca0e3
	mov      r6, r2                   ; 02270FBC 0260a0e1
	bl       TaskCreate               ; 02270FC0 1920f8eb
	mov      r5, r0                   ; 02270FC4 0050a0e1
	mov      r4, #0                   ; 02270FC8 0040a0e3
	str      r4, [r5, #0x1c]          ; 02270FCC 1c4085e5
	str      r8, [r5, #0x20]          ; 02270FD0 208085e5
	sub      r0, r4, #1               ; 02270FD4 010044e2
	str      r0, [r8]                 ; 02270FD8 000088e5
	str      r4, [r5, #0x28]          ; 02270FDC 284085e5
	str      r4, [r5, #0x2c]          ; 02270FE0 2c4085e5
	str      r4, [r5, #0x30]          ; 02270FE4 304085e5
	str      r0, [r5, #0x34]          ; 02270FE8 340085e5
	str      r0, [r5, #0x38]          ; 02270FEC 380085e5
	str      r7, [r5, #0x3c]          ; 02270FF0 3c7085e5
	mov      r0, r7                   ; 02270FF4 0700a0e1
	str      r6, [r5, #0x40]          ; 02270FF8 406085e5
	bl       NetSub_02270ECC          ; 02270FFC b2ffffeb
	ldr      r0, [r5, #0x40]          ; 02271000 400095e5
	bl       NetSub_02270ECC          ; 02271004 b0ffffeb
	ldr      r0, [r5, #0x3c]          ; 02271008 3c0095e5
	bl       NetSub_02270F28          ; 0227100C c5ffffeb
	str      r4, [r5, #0x44]          ; 02271010 444085e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02271014 f081bde8
	; func pointer -> Sub_0227101C
	.word    0x0227101C          ; 02271018


Sub_0227101C::
; General logic (not yet identified)
; arm at 0x0227101C, 0x450 bytes
; calls: Sub_02266F0C, Sub_02266F44, Sub_02266F80, Sub_0227146C, Sub_02266FA8, Sub_02266FFC, Sub_02267038, Sub_02267054 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0227101C 78402de9
	sub      sp, sp, #4               ; 02271020 04d04de2
	ldr      r5, [pc, #0x430]         ; 02271024 30549fe5
	bl       TaskGetCurrent           ; 02271028 4420f8eb
	mov      r6, r0                   ; 0227102C 0060a0e1
	ldr      r0, [r6, #0x38]          ; 02271030 380096e5
	mvn      r4, #0                   ; 02271034 0040e0e3
	cmp      r0, r4                   ; 02271038 040050e1
	beq      .loc_02271058            ; 0227103C 0500000a
	bl       Sub_02266F0C             ; 02271040 b1d7ffeb
	cmp      r0, #0                   ; 02271044 000050e3
	bne      .loc_02271058            ; 02271048 0200001a
	ldr      r0, [r6, #0x38]          ; 0227104C 380096e5
	bl       Sub_02266F44             ; 02271050 bbd7ffeb
	str      r4, [r6, #0x38]          ; 02271054 384086e5
.loc_02271058:
	ldr      r0, [r6, #0x1c]          ; 02271058 1c0096e5
	ldr      r4, [pc, #0x3fc]         ; 0227105C fc439fe5
	cmp      r0, r4                   ; 02271060 040050e1
	bgt      .loc_022710D4            ; 02271064 1a0000ca
	bge      .loc_022712D8            ; 02271068 9a0000aa
	sub      r1, r4, #0x4b0           ; 0227106C 4b1e44e2
	cmp      r0, r1                   ; 02271070 010050e1
	bgt      .loc_022710A0            ; 02271074 090000ca
	bge      .loc_022711D4            ; 02271078 550000aa
	cmp      r0, #0                   ; 0227107C 000050e3
	bgt      .loc_02271090            ; 02271080 020000ca
	beq      .loc_02271140            ; 02271084 2d00000a
	add      sp, sp, #4               ; 02271088 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0227108C 7880bde8
.loc_02271090:
	cmp      r0, #0x3e8               ; 02271090 fa0f50e3
	beq      .loc_02271180            ; 02271094 3900000a
	add      sp, sp, #4               ; 02271098 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0227109C 7880bde8
.loc_022710A0:
	sub      r1, r4, #0xc8            ; 022710A0 c81044e2
	cmp      r0, r1                   ; 022710A4 010050e1
	bgt      .loc_022710C0            ; 022710A8 040000ca
	bge      .loc_02271258            ; 022710AC 690000aa
	cmp      r0, #0x7d0               ; 022710B0 7d0e50e3
	beq      .loc_0227121C            ; 022710B4 5800000a
	add      sp, sp, #4               ; 022710B8 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 022710BC 7880bde8
.loc_022710C0:
	sub      r1, r4, #0x64            ; 022710C0 641044e2
	cmp      r0, r1                   ; 022710C4 010050e1
	beq      .loc_022712B0            ; 022710C8 7800000a
	add      sp, sp, #4               ; 022710CC 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 022710D0 7880bde8
.loc_022710D4:
	rsb      r1, r4, #0x1900          ; 022710D4 191c64e2
	cmp      r0, r1                   ; 022710D8 010050e1
	bgt      .loc_0227110C            ; 022710DC 0a0000ca
	bge      .loc_02271374            ; 022710E0 a30000aa
	add      r1, r4, #0x2bc           ; 022710E4 af1f84e2
	cmp      r0, r1                   ; 022710E8 010050e1
	bgt      .loc_022710FC            ; 022710EC 020000ca
	beq      .loc_02271308            ; 022710F0 8400000a
	add      sp, sp, #4               ; 022710F4 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 022710F8 7880bde8
.loc_022710FC:
	cmp      r0, #0xfa0               ; 022710FC fa0e50e3
	beq      .loc_02271334            ; 02271100 8b00000a
	add      sp, sp, #4               ; 02271104 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02271108 7880bde8
.loc_0227110C:
	cmp      r0, r5                   ; 0227110C 050050e1
	bgt      .loc_0227112C            ; 02271110 050000ca
	bge      .loc_022713F0            ; 02271114 b50000aa
	sub      r1, r5, #0x320           ; 02271118 321e45e2
	cmp      r0, r1                   ; 0227111C 010050e1
	beq      .loc_022713C4            ; 02271120 a700000a
	add      sp, sp, #4               ; 02271124 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02271128 7880bde8
.loc_0227112C:
	add      r1, r5, #0x64            ; 0227112C 641085e2
	cmp      r0, r1                   ; 02271130 010050e1
	beq      .loc_02271418            ; 02271134 b700000a
	add      sp, sp, #4               ; 02271138 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0227113C 7880bde8
.loc_02271140:
	mov      r0, #0xe                 ; 02271140 0e00a0e3
	bl       ModeChange               ; 02271144 704af8eb
	; func pointer
	ldr      r0, [pc, #0x314]         ; 02271148 14039fe5
	mov      r1, r6                   ; 0227114C 0610a0e1
	bl       Sub_02266F80             ; 02271150 8ad7ffeb
	mov      r0, r6                   ; 02271154 0600a0e1
	bl       Sub_0227146C             ; 02271158 c30000eb
	mov      r1, #0                   ; 0227115C 0010a0e3
	mov      r0, #3                   ; 02271160 0300a0e3
	mov      r2, r1                   ; 02271164 0120a0e1
	sub      r3, r1, #1               ; 02271168 013041e2
	bl       ScreenEffectStart        ; 0227116C 9e21f8eb
	mov      r0, #0x3e8               ; 02271170 fa0fa0e3
	add      sp, sp, #4               ; 02271174 04d08de2
	str      r0, [r6, #0x1c]          ; 02271178 1c0086e5
	pop      {r3, r4, r5, r6, pc}     ; 0227117C 7880bde8
.loc_02271180:
	mov      r0, #3                   ; 02271180 0300a0e3
	bl       ScreenEffectIsIdle       ; 02271184 e521f8eb
	cmp      r0, #0                   ; 02271188 000050e3
	addeq    sp, sp, #4               ; 0227118C 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 02271190 7880bd08
	bl       Sub_02266FA8             ; 02271194 83d7ffeb
	cmp      r0, #0                   ; 02271198 000050e3
	addne    sp, sp, #4               ; 0227119C 04d08d12
	strne    r5, [r6, #0x1c]          ; 022711A0 1c508615
	popne    {r3, r4, r5, r6, pc}     ; 022711A4 7880bd18
	bl       Sub_02266F0C             ; 022711A8 57d7ffeb
	cmp      r0, #0                   ; 022711AC 000050e3
	addne    sp, sp, #4               ; 022711B0 04d08d12
	popne    {r3, r4, r5, r6, pc}     ; 022711B4 7880bd18
	mov      r0, #1                   ; 022711B8 0100a0e3
	bl       Sub_02266FFC             ; 022711BC 8ed7ffeb
	cmp      r0, #0                   ; 022711C0 000050e3
	subne    r0, r4, #0x4b0           ; 022711C4 4b0e4412
	addne    sp, sp, #4               ; 022711C8 04d08d12
	strne    r0, [r6, #0x1c]          ; 022711CC 1c008615
	popne    {r3, r4, r5, r6, pc}     ; 022711D0 7880bd18
.loc_022711D4:
	bl       Sub_02266FA8             ; 022711D4 73d7ffeb
	cmp      r0, #0                   ; 022711D8 000050e3
	addne    sp, sp, #4               ; 022711DC 04d08d12
	strne    r5, [r6, #0x1c]          ; 022711E0 1c508615
	popne    {r3, r4, r5, r6, pc}     ; 022711E4 7880bd18
	bl       Sub_02266F0C             ; 022711E8 47d7ffeb
	cmp      r0, #0                   ; 022711EC 000050e3
	addne    sp, sp, #4               ; 022711F0 04d08d12
	popne    {r3, r4, r5, r6, pc}     ; 022711F4 7880bd18
	bl       Sub_02267038             ; 022711F8 8ed7ffeb
	cmp      r0, #1                   ; 022711FC 010050e3
	addne    sp, sp, #4               ; 02271200 04d08d12
	popne    {r3, r4, r5, r6, pc}     ; 02271204 7880bd18
	bl       Sub_02267054             ; 02271208 91d7ffeb
	mov      r0, #0x7d0               ; 0227120C 7d0ea0e3
	add      sp, sp, #4               ; 02271210 04d08de2
	str      r0, [r6, #0x1c]          ; 02271214 1c0086e5
	pop      {r3, r4, r5, r6, pc}     ; 02271218 7880bde8
.loc_0227121C:
	bl       Sub_02111110             ; 0227121C bb7ffaeb
	; ptr 0x022749DC
	ldr      r0, [pc, #0x240]         ; 02271220 40029fe5
	bl       Sub_02111140             ; 02271224 c57ffaeb
	mov      r0, #0x4f                ; 02271228 4f00a0e3
	bl       Sub_0226AE7C             ; 0227122C 12e7ffeb
	str      r0, [sp]                 ; 02271230 00008de5
	mov      r0, #0                   ; 02271234 0000a0e3
	mov      r1, r0                   ; 02271238 0010a0e1
	mov      r2, r0                   ; 0227123C 0020a0e1
	mov      r3, r0                   ; 02271240 0030a0e1
	bl       Sub_021111B0             ; 02271244 d97ffaeb
	sub      r0, r4, #0xc8            ; 02271248 c80044e2
	add      sp, sp, #4               ; 0227124C 04d08de2
	str      r0, [r6, #0x1c]          ; 02271250 1c0086e5
	pop      {r3, r4, r5, r6, pc}     ; 02271254 7880bde8
.loc_02271258:
	bl       Sub_02266FA8             ; 02271258 52d7ffeb
	cmp      r0, #0                   ; 0227125C 000050e3
	addne    sp, sp, #4               ; 02271260 04d08d12
	strne    r5, [r6, #0x1c]          ; 02271264 1c508615
	popne    {r3, r4, r5, r6, pc}     ; 02271268 7880bd18
	bl       SaveSub_02111320         ; 0227126C 2b80faeb
	cmp      r0, #0                   ; 02271270 000050e3
	addne    sp, sp, #4               ; 02271274 04d08d12
	popne    {r3, r4, r5, r6, pc}     ; 02271278 7880bd18
	bl       Sub_02266F0C             ; 0227127C 22d7ffeb
	cmp      r0, #0                   ; 02271280 000050e3
	addne    sp, sp, #4               ; 02271284 04d08d12
	popne    {r3, r4, r5, r6, pc}     ; 02271288 7880bd18
	ldr      r1, [r6, #0x3c]          ; 0227128C 3c1096e5
	mov      r0, #0                   ; 02271290 0000a0e3
	mov      r2, #0x16c               ; 02271294 5b2fa0e3
	bl       Sub_02266EC4             ; 02271298 09d7ffeb
	str      r0, [r6, #0x34]          ; 0227129C 340086e5
	sub      r0, r4, #0x64            ; 022712A0 640044e2
	add      sp, sp, #4               ; 022712A4 04d08de2
	str      r0, [r6, #0x1c]          ; 022712A8 1c0086e5
	pop      {r3, r4, r5, r6, pc}     ; 022712AC 7880bde8
.loc_022712B0:
	bl       Sub_02266FA8             ; 022712B0 3cd7ffeb
	cmp      r0, #0                   ; 022712B4 000050e3
	addne    sp, sp, #4               ; 022712B8 04d08d12
	strne    r5, [r6, #0x1c]          ; 022712BC 1c508615
	popne    {r3, r4, r5, r6, pc}     ; 022712C0 7880bd18
	bl       Sub_02266F0C             ; 022712C4 10d7ffeb
	cmp      r0, #0                   ; 022712C8 000050e3
	add      sp, sp, #4               ; 022712CC 04d08de2
	streq    r4, [r6, #0x1c]          ; 022712D0 1c408605
	pop      {r3, r4, r5, r6, pc}     ; 022712D4 7880bde8
.loc_022712D8:
	bl       Sub_02266FA8             ; 022712D8 32d7ffeb
	cmp      r0, #0                   ; 022712DC 000050e3
	addne    sp, sp, #4               ; 022712E0 04d08d12
	strne    r5, [r6, #0x1c]          ; 022712E4 1c508615
	popne    {r3, r4, r5, r6, pc}     ; 022712E8 7880bd18
	bl       Sub_02266FE0             ; 022712EC 3bd7ffeb
	ldr      r1, [r6, #0x34]          ; 022712F0 341096e5
	add      sp, sp, #4               ; 022712F4 04d08de2
	cmp      r1, r0                   ; 022712F8 000051e1
	addeq    r0, r4, #0x2bc           ; 022712FC af0f8402
	streq    r0, [r6, #0x1c]          ; 02271300 1c008605
	pop      {r3, r4, r5, r6, pc}     ; 02271304 7880bde8
.loc_02271308:
	bl       Sub_02266FA8             ; 02271308 26d7ffeb
	cmp      r0, #0                   ; 0227130C 000050e3
	addne    sp, sp, #4               ; 02271310 04d08d12
	strne    r5, [r6, #0x1c]          ; 02271314 1c508615
	popne    {r3, r4, r5, r6, pc}     ; 02271318 7880bd18
	ldr      r0, [r6, #0x44]          ; 0227131C 440096e5
	add      sp, sp, #4               ; 02271320 04d08de2
	cmp      r0, #0                   ; 02271324 000050e3
	movne    r0, #0xfa0               ; 02271328 fa0ea013
	strne    r0, [r6, #0x1c]          ; 0227132C 1c008615
	pop      {r3, r4, r5, r6, pc}     ; 02271330 7880bde8
.loc_02271334:
	bl       Sub_02266FA8             ; 02271334 1bd7ffeb
	cmp      r0, #0                   ; 02271338 000050e3
	addne    sp, sp, #4               ; 0227133C 04d08d12
	strne    r5, [r6, #0x1c]          ; 02271340 1c508615
	popne    {r3, r4, r5, r6, pc}     ; 02271344 7880bd18
	bl       Sub_02266F0C             ; 02271348 efd6ffeb
	cmp      r0, #0                   ; 0227134C 000050e3
	addne    sp, sp, #4               ; 02271350 04d08d12
	popne    {r3, r4, r5, r6, pc}     ; 02271354 7880bd18
	mov      r0, #2                   ; 02271358 0200a0e3
	bl       Sub_02266FFC             ; 0227135C 26d7ffeb
	cmp      r0, #0                   ; 02271360 000050e3
	rsbne    r0, r4, #0x1900          ; 02271364 190c6412
	add      sp, sp, #4               ; 02271368 04d08de2
	strne    r0, [r6, #0x1c]          ; 0227136C 1c008615
	pop      {r3, r4, r5, r6, pc}     ; 02271370 7880bde8
.loc_02271374:
	bl       Sub_02266FA8             ; 02271374 0bd7ffeb
	cmp      r0, #0                   ; 02271378 000050e3
	addne    sp, sp, #4               ; 0227137C 04d08d12
	strne    r5, [r6, #0x1c]          ; 02271380 1c508615
	popne    {r3, r4, r5, r6, pc}     ; 02271384 7880bd18
	bl       Sub_02266F0C             ; 02271388 dfd6ffeb
	cmp      r0, #0                   ; 0227138C 000050e3
	addne    sp, sp, #4               ; 02271390 04d08d12
	popne    {r3, r4, r5, r6, pc}     ; 02271394 7880bd18
	bl       Sub_02267038             ; 02271398 26d7ffeb
	cmp      r0, #2                   ; 0227139C 020050e3
	addne    sp, sp, #4               ; 022713A0 04d08d12
	popne    {r3, r4, r5, r6, pc}     ; 022713A4 7880bd18
	bl       Sub_02267054             ; 022713A8 29d7ffeb
	mov      r0, #0x78                ; 022713AC 7800a0e3
	str      r0, [r6, #0x30]          ; 022713B0 300086e5
	add      r0, r0, #0xff0           ; 022713B4 ff0e80e2
	add      sp, sp, #4               ; 022713B8 04d08de2
	str      r0, [r6, #0x1c]          ; 022713BC 1c0086e5
	pop      {r3, r4, r5, r6, pc}     ; 022713C0 7880bde8
.loc_022713C4:
	bl       Sub_02266FA8             ; 022713C4 f7d6ffeb
	cmp      r0, #0                   ; 022713C8 000050e3
	addne    sp, sp, #4               ; 022713CC 04d08d12
	strne    r5, [r6, #0x1c]          ; 022713D0 1c508615
	popne    {r3, r4, r5, r6, pc}     ; 022713D4 7880bd18
	ldr      r0, [r6, #0x30]          ; 022713D8 300096e5
	add      sp, sp, #4               ; 022713DC 04d08de2
	subs     r0, r0, #1               ; 022713E0 010050e2
	str      r0, [r6, #0x30]          ; 022713E4 300086e5
	strmi    r5, [r6, #0x1c]          ; 022713E8 1c508645
	pop      {r3, r4, r5, r6, pc}     ; 022713EC 7880bde8
.loc_022713F0:
	bl       Sub_0211129C             ; 022713F0 a97ffaeb
	mov      r2, #0                   ; 022713F4 0020a0e3
	sub      r3, r2, #1               ; 022713F8 013042e2
	mov      r0, #3                   ; 022713FC 0300a0e3
	mov      r1, #1                   ; 02271400 0110a0e3
	bl       ScreenEffectStart        ; 02271404 f820f8eb
	add      r0, r5, #0x64            ; 02271408 640085e2
	add      sp, sp, #4               ; 0227140C 04d08de2
	str      r0, [r6, #0x1c]          ; 02271410 1c0086e5
	pop      {r3, r4, r5, r6, pc}     ; 02271414 7880bde8
.loc_02271418:
	mov      r0, #3                   ; 02271418 0300a0e3
	bl       ScreenEffectIsIdle       ; 0227141C 3f21f8eb
	cmp      r0, #0                   ; 02271420 000050e3
	addeq    sp, sp, #4               ; 02271424 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 02271428 7880bd08
	mov      r0, r6                   ; 0227142C 0600a0e1
	bl       Sub_02271500             ; 02271430 320000eb
	mov      r0, #0                   ; 02271434 0000a0e3
	ldr      r2, [r6, #0x20]          ; 02271438 202096e5
	mov      r1, r0                   ; 0227143C 0010a0e1
	str      r0, [r2]                 ; 02271440 000082e5
	bl       Sub_02266F80             ; 02271444 cdd6ffeb
	bl       Display_02083B54         ; 02271448 c149f8eb
	mov      r0, r6                   ; 0227144C 0600a0e1
	bl       TaskDelete               ; 02271450 301ff8eb
	add      sp, sp, #4               ; 02271454 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02271458 7880bde8
	.word    0x00001388          ; 0227145C
	.word    0x000008FC          ; 02271460
	; func pointer -> Sub_02270EA0
	.word    0x02270EA0          ; 02271464
	.word    0x022749DC          ; 02271468


Sub_0227146C::
; General logic (not yet identified)
; arm at 0x0227146C, 0x94 bytes
; calls: Sub_02269FF0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0227146C f8402de9
	sub      sp, sp, #0x38            ; 02271470 38d04de2
	; ptr 0x022749E0
	ldr      r1, [pc, #0x80]          ; 02271474 80109fe5
	add      r6, sp, #0x2c            ; 02271478 2c608de2
	mov      r7, r0                   ; 0227147C 0070a0e1
	mov      r5, #0                   ; 02271480 0050a0e3
	ldm      r1, {r0, r1, r2}         ; 02271484 070091e8
	stm      r6, {r0, r1, r2}         ; 02271488 070086e8
	mov      r1, #0x61                ; 0227148C 6110a0e3
	mov      r4, #1                   ; 02271490 0140a0e3
	str      r1, [sp, #8]             ; 02271494 08108de5
	add      r0, sp, #8               ; 02271498 08008de2
	str      r5, [sp, #0xc]           ; 0227149C 0c508de5
	str      r5, [sp, #0x10]          ; 022714A0 10508de5
	strb     r5, [sp, #0x20]          ; 022714A4 2050cde5
	strb     r5, [sp, #0x21]          ; 022714A8 2150cde5
	str      r0, [sp]                 ; 022714AC 00008de5
	mov      r1, r4                   ; 022714B0 0410a0e1
	mov      r2, r5                   ; 022714B4 0520a0e1
	mov      r3, r5                   ; 022714B8 0530a0e1
	mov      r0, #0xa4                ; 022714BC a400a0e3
	bl       ObjCreate                ; 022714C0 394df8eb
	str      r0, [r7, #0x24]          ; 022714C4 240087e5
	mov      r0, r6                   ; 022714C8 0600a0e1
	mov      r1, r6                   ; 022714CC 0610a0e1
	bl       Sub_021061D0             ; 022714D0 3e53faeb
	str      r0, [r7, #0x28]          ; 022714D4 280087e5
	sub      r1, r4, #2               ; 022714D8 021044e2
	str      r5, [sp]                 ; 022714DC 00508de5
	mov      r0, r4                   ; 022714E0 0400a0e1
	mov      r3, r4                   ; 022714E4 0430a0e1
	mov      r2, r1                   ; 022714E8 0120a0e1
	str      r5, [sp, #4]             ; 022714EC 04508de5
	bl       Sub_02269FF0             ; 022714F0 bee2ffeb
	add      sp, sp, #0x38            ; 022714F4 38d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 022714F8 f880bde8
	.word    0x022749E0          ; 022714FC


Sub_02271500::
; General logic (not yet identified)
; arm at 0x02271500, 0x28 bytes
; calls: Sub_02270F80, Sub_0226A0C4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02271500 10402de9
	mov      r4, r0                   ; 02271504 0040a0e1
	ldr      r0, [r4, #0x40]          ; 02271508 400094e5
	bl       Sub_02270F80             ; 0227150C 9bfeffeb
	ldr      r0, [r4, #0x24]          ; 02271510 240094e5
	bl       ObjDestroy               ; 02271514 224ef8eb
	bl       Sub_0226A0C4             ; 02271518 e9e2ffeb
	ldr      r0, [r4, #0x28]          ; 0227151C 280094e5
	bl       Sub_02106358             ; 02271520 8c53faeb
	pop      {r4, pc}                 ; 02271524 1080bde8


Sub_02271528::
; Leaf function (calls nothing)
; arm at 0x02271528, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r2, [sp]                 ; 02271528 00209de5
	str      r1, [r2, #0x48]          ; 0227152C 481082e5
	str      r0, [r2, #0x54]          ; 02271530 540082e5
	bx       lr                       ; 02271534 1eff2fe1


NetSub_02271538::
; Leaf function (calls nothing)
; arm at 0x02271538, 0x7C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02271538 70402de9
	mov      r6, r0                   ; 0227153C 0060a0e1
	mov      r5, r1                   ; 02271540 0150a0e1
	; func pointer
	ldr      r0, [pc, #0x64]          ; 02271544 64009fe5
	mov      r1, #0x200               ; 02271548 021ca0e3
	mov      r4, r2                   ; 0227154C 0240a0e1
	bl       TaskCreate               ; 02271550 b51ef8eb
	mov      r2, #0                   ; 02271554 0020a0e3
	str      r2, [r0, #0x1c]          ; 02271558 1c2080e5
	str      r6, [r0, #0x24]          ; 0227155C 246080e5
	str      r5, [r0, #0x28]          ; 02271560 285080e5
	str      r4, [r0, #0x2c]          ; 02271564 2c4080e5
	str      r2, [r6]                 ; 02271568 002086e5
	sub      r1, r2, #1               ; 0227156C 011042e2
	str      r1, [r0, #0x48]          ; 02271570 481080e5
	ldr      r1, [r0, #0x28]          ; 02271574 281090e5
	ldrsb    r1, [r1]                 ; 02271578 d010d1e1
	str      r1, [r0, #0x3c]          ; 0227157C 3c1080e5
	cmp      r1, #3                   ; 02271580 030051e3
	movgt    r1, #3                   ; 02271584 0310a0c3
	strgt    r1, [r0, #0x3c]          ; 02271588 3c1080c5
	bgt      .loc_02271598            ; 0227158C 010000ca
	cmp      r1, #0                   ; 02271590 000051e3
	strlt    r2, [r0, #0x3c]          ; 02271594 3c2080b5
.loc_02271598:
	mov      r1, #0                   ; 02271598 0010a0e3
	str      r1, [r0, #0x4c]          ; 0227159C 4c1080e5
	sub      r1, r1, #1               ; 022715A0 011041e2
	str      r1, [r0, #0x50]          ; 022715A4 501080e5
	str      r1, [r0, #0x54]          ; 022715A8 541080e5
	pop      {r4, r5, r6, pc}         ; 022715AC 7080bde8
	; func pointer -> NetStepHandicap
	.word    0x022715B4          ; 022715B0


NetStepHandicap::
; References strings: "handicap step=%d"
; arm at 0x022715B4, 0x7F4 bytes, class: format
; calls: Sub_02266F0C, Sub_02266F44, NetSub_02271DA8, Sub_02266F80, Sub_02266FA8, Sub_02266FFC, Sub_02267038, Sub_02267054 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 022715B4 f0412de9
	sub      sp, sp, #0x58            ; 022715B8 58d04de2
	mov      r7, #0                   ; 022715BC 0070a0e3
	ldr      r8, [pc, #0x7bc]         ; 022715C0 bc879fe5
	mov      r6, #1                   ; 022715C4 0160a0e3
	bl       TaskGetCurrent           ; 022715C8 dc1ef8eb
	mov      r4, r0                   ; 022715CC 0040a0e1
	mov      r5, #0x13                ; 022715D0 1350a0e3
	ldr      r3, [r4, #0x1c]          ; 022715D4 1c3094e5
	; string "handicap step=%d"
	ldr      r2, [pc, #0x7a8]         ; 022715D8 a8279fe5
	mov      r1, r5                   ; 022715DC 0510a0e1
	mov      r0, r7                   ; 022715E0 0700a0e1
	bl       Thunk_0207B40C           ; 022715E4 8827f8eb
	ldr      r1, [r4, #0x54]          ; 022715E8 541094e5
	sub      r0, r5, #0x14            ; 022715EC 140045e2
	cmp      r1, r0                   ; 022715F0 000051e1
	beq      .loc_02271614            ; 022715F4 0600000a
	bl       Sub_02266F0C             ; 022715F8 43d6ffeb
	cmp      r0, #0                   ; 022715FC 000050e3
	bne      .loc_02271614            ; 02271600 0300001a
	ldr      r0, [r4, #0x54]          ; 02271604 540094e5
	bl       Sub_02266F44             ; 02271608 4dd6ffeb
	sub      r0, r5, #0x14            ; 0227160C 140045e2
	str      r0, [r4, #0x54]          ; 02271610 540084e5
.loc_02271614:
	ldr      r0, [r4, #0x1c]          ; 02271614 1c0094e5
	cmp      r0, #0xfa0               ; 02271618 fa0e50e3
	bgt      .loc_022716AC            ; 0227161C 220000ca
	bge      .loc_02271B14            ; 02271620 3b0100aa
	cmp      r0, #0x4b0               ; 02271624 4b0e50e3
	bgt      .loc_02271660            ; 02271628 0c0000ca
	bge      .loc_022717DC            ; 0227162C 6a0000aa
	cmp      r0, #0x3e8               ; 02271630 fa0f50e3
	bgt      .loc_0227164C            ; 02271634 040000ca
	bge      .loc_02271780            ; 02271638 500000aa
	cmp      r0, #0                   ; 0227163C 000050e3
	beq      .loc_02271740            ; 02271640 3e00000a
	add      sp, sp, #0x58            ; 02271644 58d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02271648 f081bde8
.loc_0227164C:
	ldr      r1, [pc, #0x738]         ; 0227164C 38179fe5
	cmp      r0, r1                   ; 02271650 010050e1
	beq      .loc_0227179C            ; 02271654 5000000a
	add      sp, sp, #0x58            ; 02271658 58d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0227165C f081bde8
.loc_02271660:
	ldr      r5, [pc, #0x728]         ; 02271660 28579fe5
	cmp      r0, r5                   ; 02271664 050050e1
	bgt      .loc_02271680            ; 02271668 040000ca
	bge      .loc_02271A08            ; 0227166C e50000aa
	cmp      r0, #0x7d0               ; 02271670 7d0e50e3
	beq      .loc_0227184C            ; 02271674 7400000a
	add      sp, sp, #0x58            ; 02271678 58d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0227167C f081bde8
.loc_02271680:
	add      r1, r5, #0x64            ; 02271680 641085e2
	cmp      r0, r1                   ; 02271684 010050e1
	bgt      .loc_02271698            ; 02271688 020000ca
	beq      .loc_02271A90            ; 0227168C ff00000a
	add      sp, sp, #0x58            ; 02271690 58d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02271694 f081bde8
.loc_02271698:
	add      r1, r5, #0x6e            ; 02271698 6e1085e2
	cmp      r0, r1                   ; 0227169C 010050e1
	beq      .loc_02271AFC            ; 022716A0 1501000a
	add      sp, sp, #0x58            ; 022716A4 58d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 022716A8 f081bde8
.loc_022716AC:
	ldr      r5, [pc, #0x6e0]         ; 022716AC e0569fe5
	cmp      r0, r5                   ; 022716B0 050050e1
	bgt      .loc_022716F4            ; 022716B4 0e0000ca
	bge      .loc_02271C0C            ; 022716B8 530100aa
	sub      r1, r5, #0x384           ; 022716BC e11f45e2
	cmp      r0, r1                   ; 022716C0 010050e1
	bgt      .loc_022716E0            ; 022716C4 050000ca
	bge      .loc_02271B90            ; 022716C8 300100aa
	sub      r1, r5, #0x3e8           ; 022716CC fa1f45e2
	cmp      r0, r1                   ; 022716D0 010050e1
	beq      .loc_02271B64            ; 022716D4 2201000a
	add      sp, sp, #0x58            ; 022716D8 58d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 022716DC f081bde8
.loc_022716E0:
	sub      r1, r5, #0x64            ; 022716E0 641045e2
	cmp      r0, r1                   ; 022716E4 010050e1
	beq      .loc_02271BC0            ; 022716E8 3401000a
	add      sp, sp, #0x58            ; 022716EC 58d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 022716F0 f081bde8
.loc_022716F4:
	add      r1, r5, #0xc8            ; 022716F4 c81085e2
	cmp      r0, r1                   ; 022716F8 010050e1
	bgt      .loc_02271718            ; 022716FC 050000ca
	bge      .loc_02271C94            ; 02271700 630100aa
	add      r1, r5, #0x64            ; 02271704 641085e2
	cmp      r0, r1                   ; 02271708 010050e1
	beq      .loc_02271C54            ; 0227170C 5001000a
	add      sp, sp, #0x58            ; 02271710 58d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02271714 f081bde8
.loc_02271718:
	cmp      r0, r8                   ; 02271718 080050e1
	bgt      .loc_0227172C            ; 0227171C 020000ca
	beq      .loc_02271CD8            ; 02271720 6c01000a
	add      sp, sp, #0x58            ; 02271724 58d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02271728 f081bde8
.loc_0227172C:
	add      r1, r8, #0x64            ; 0227172C 641088e2
	cmp      r0, r1                   ; 02271730 010050e1
	beq      .loc_02271D28            ; 02271734 7b01000a
	add      sp, sp, #0x58            ; 02271738 58d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0227173C f081bde8
.loc_02271740:
	mov      r0, #0xe                 ; 02271740 0e00a0e3
	bl       ModeChange               ; 02271744 f048f8eb
	mov      r0, r4                   ; 02271748 0400a0e1
	bl       NetSub_02271DA8          ; 0227174C 950100eb
	; func pointer
	ldr      r0, [pc, #0x640]         ; 02271750 40069fe5
	mov      r1, r4                   ; 02271754 0410a0e1
	bl       Sub_02266F80             ; 02271758 08d6ffeb
	mov      r1, #0                   ; 0227175C 0010a0e3
	mov      r0, #3                   ; 02271760 0300a0e3
	mov      r2, r1                   ; 02271764 0120a0e1
	sub      r3, r1, #1               ; 02271768 013041e2
	bl       ScreenEffectStart        ; 0227176C 1e20f8eb
	mov      r0, #0x3e8               ; 02271770 fa0fa0e3
	add      sp, sp, #0x58            ; 02271774 58d08de2
	str      r0, [r4, #0x1c]          ; 02271778 1c0084e5
	pop      {r4, r5, r6, r7, r8, pc} ; 0227177C f081bde8
.loc_02271780:
	mov      r0, #3                   ; 02271780 0300a0e3
	bl       ScreenEffectIsIdle       ; 02271784 6520f8eb
	cmp      r0, #0                   ; 02271788 000050e3
	ldrne    r0, [pc, #0x5f8]         ; 0227178C f8059f15
	add      sp, sp, #0x58            ; 02271790 58d08de2
	strne    r0, [r4, #0x1c]          ; 02271794 1c008415
	pop      {r4, r5, r6, r7, r8, pc} ; 02271798 f081bde8
.loc_0227179C:
	bl       Sub_02266FA8             ; 0227179C 01d6ffeb
	cmp      r0, #0                   ; 022717A0 000050e3
	addne    sp, sp, #0x58            ; 022717A4 58d08d12
	strne    r8, [r4, #0x1c]          ; 022717A8 1c808415
	popne    {r4, r5, r6, r7, r8, pc} ; 022717AC f081bd18
	bl       Sub_02266F0C             ; 022717B0 d5d5ffeb
	cmp      r0, #0                   ; 022717B4 000050e3
	addne    sp, sp, #0x58            ; 022717B8 58d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 022717BC f081bd18
	mov      r0, #1                   ; 022717C0 0100a0e3
	bl       Sub_02266FFC             ; 022717C4 0cd6ffeb
	cmp      r0, #0                   ; 022717C8 000050e3
	movne    r0, #0x4b0               ; 022717CC 4b0ea013
	add      sp, sp, #0x58            ; 022717D0 58d08de2
	strne    r0, [r4, #0x1c]          ; 022717D4 1c008415
	pop      {r4, r5, r6, r7, r8, pc} ; 022717D8 f081bde8
.loc_022717DC:
	bl       Sub_02266FA8             ; 022717DC f1d5ffeb
	cmp      r0, #0                   ; 022717E0 000050e3
	addne    sp, sp, #0x58            ; 022717E4 58d08d12
	strne    r8, [r4, #0x1c]          ; 022717E8 1c808415
	popne    {r4, r5, r6, r7, r8, pc} ; 022717EC f081bd18
	bl       Sub_02266F0C             ; 022717F0 c5d5ffeb
	cmp      r0, #0                   ; 022717F4 000050e3
	addne    sp, sp, #0x58            ; 022717F8 58d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 022717FC f081bd18
	bl       Sub_02267038             ; 02271800 0cd6ffeb
	cmp      r0, #1                   ; 02271804 010050e3
	addne    sp, sp, #0x58            ; 02271808 58d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 0227180C f081bd18
	bl       Sub_02267054             ; 02271810 0fd6ffeb
	bl       NetSub_0226A328          ; 02271814 c3e2ffeb
	ldr      r0, [r4, #0x34]          ; 02271818 340094e5
	ldr      r1, [r4, #0x3c]          ; 0227181C 3c1094e5
	bl       Sub_020DFF58             ; 02271820 ccb9f9eb
	ldr      r0, [r4, #0x3c]          ; 02271824 3c0094e5
	add      r0, r0, #0x50            ; 02271828 500080e2
	bl       Sub_0226AE7C             ; 0227182C 92e5ffeb
	mov      r1, r0                   ; 02271830 0010a0e1
	ldr      r0, [r4, #0x38]          ; 02271834 380094e5
	bl       Sub_02110BBC             ; 02271838 df7cfaeb
	mov      r0, #0x7d0               ; 0227183C 7d0ea0e3
	add      sp, sp, #0x58            ; 02271840 58d08de2
	str      r0, [r4, #0x1c]          ; 02271844 1c0084e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02271848 f081bde8
.loc_0227184C:
	bl       Sub_02266FA8             ; 0227184C d5d5ffeb
	cmp      r0, #0                   ; 02271850 000050e3
	addne    sp, sp, #0x58            ; 02271854 58d08d12
	strne    r8, [r4, #0x1c]          ; 02271858 1c808415
	popne    {r4, r5, r6, r7, r8, pc} ; 0227185C f081bd18
	ldr      r5, [r4, #0x3c]          ; 02271860 3c5094e5
	mov      r6, #0                   ; 02271864 0060a0e3
	bl       TouchGetFlag             ; 02271868 bc26f8eb
	cmp      r0, #0                   ; 0227186C 000050e3
	beq      .loc_022718D8            ; 02271870 1800000a
	bl       TouchGetX                ; 02271874 cd26f8eb
	mov      r8, r0                   ; 02271878 0080a0e1
	bl       TouchGetY                ; 0227187C cf26f8eb
	mov      r3, r0                   ; 02271880 0030a0e1
	mov      r2, r8                   ; 02271884 0820a0e1
	ldr      r0, [r4, #0x34]          ; 02271888 340094e5
	sub      r1, r6, #1               ; 0227188C 011046e2
	bl       CacheMpu_020E00F0        ; 02271890 16baf9eb
	cmp      r0, #3                   ; 02271894 030050e3
	bhi      .loc_02271974            ; 02271898 3500008a
	cmp      r0, #0                   ; 0227189C 000050e3
	moveq    r5, r6                   ; 022718A0 0650a001
	cmp      r0, #1                   ; 022718A4 010050e3
	moveq    r5, #1                   ; 022718A8 0150a003
	cmp      r0, #2                   ; 022718AC 020050e3
	moveq    r5, #2                   ; 022718B0 0250a003
	cmp      r0, #3                   ; 022718B4 030050e3
	moveq    r5, #3                   ; 022718B8 0350a003
	bl       Thunk_0207B370           ; 022718BC ab26f8eb
	cmp      r0, #0                   ; 022718C0 000050e3
	beq      .loc_02271974            ; 022718C4 2a00000a
	ldr      r0, [r4, #0x3c]          ; 022718C8 3c0094e5
	cmp      r5, r0                   ; 022718CC 000055e1
	moveq    r6, #1                   ; 022718D0 0160a003
	b        .loc_02271974            ; 022718D4 260000ea
.loc_022718D8:
	bl       Thunk_0207A3E0           ; 022718D8 c022f8eb
	and      r0, r0, #0x40            ; 022718DC 400000e2
	cmp      r0, #0x40                ; 022718E0 400050e3
	bne      .loc_02271908            ; 022718E4 0700001a
	cmp      r5, #0                   ; 022718E8 000055e3
	movne    r0, #1                   ; 022718EC 0100a013
	bne      .loc_0227190C            ; 022718F0 0500001a
	bl       PadGetPressed            ; 022718F4 b122f8eb
	and      r0, r0, #0x40            ; 022718F8 400000e2
	cmp      r0, #0x40                ; 022718FC 400050e3
	moveq    r0, #1                   ; 02271900 0100a003
	beq      .loc_0227190C            ; 02271904 0000000a
.loc_02271908:
	mov      r0, #0                   ; 02271908 0000a0e3
.loc_0227190C:
	cmp      r0, #0                   ; 0227190C 000050e3
	addne    r0, r5, #3               ; 02271910 03008512
	lsrne    r1, r0, #0x1f            ; 02271914 a01fa011
	rsbne    r0, r1, r0, lsl #30      ; 02271918 000f6110
	addne    r5, r1, r0, ror #30      ; 0227191C 605f8110
	bl       Thunk_0207A3E0           ; 02271920 ae22f8eb
	and      r0, r0, #0x80            ; 02271924 800000e2
	cmp      r0, #0x80                ; 02271928 800050e3
	bne      .loc_02271950            ; 0227192C 0700001a
	cmp      r5, #3                   ; 02271930 030055e3
	movne    r0, #1                   ; 02271934 0100a013
	bne      .loc_02271954            ; 02271938 0500001a
	bl       PadGetPressed            ; 0227193C 9f22f8eb
	and      r0, r0, #0x80            ; 02271940 800000e2
	cmp      r0, #0x80                ; 02271944 800050e3
	moveq    r0, #1                   ; 02271948 0100a003
	beq      .loc_02271954            ; 0227194C 0000000a
.loc_02271950:
	mov      r0, #0                   ; 02271950 0000a0e3
.loc_02271954:
	cmp      r0, #0                   ; 02271954 000050e3
	addne    r0, r5, #5               ; 02271958 05008512
	lsrne    r1, r0, #0x1f            ; 0227195C a01fa011
	rsbne    r0, r1, r0, lsl #30      ; 02271960 000f6110
	addne    r5, r1, r0, ror #30      ; 02271964 605f8110
	bl       PadGetPressed            ; 02271968 9422f8eb
	tst      r0, #1                   ; 0227196C 010010e3
	movne    r6, #1                   ; 02271970 0160a013
.loc_02271974:
	bl       NetSub_0226A3EC          ; 02271974 9ce2ffeb
	cmp      r0, #0                   ; 02271978 000050e3
	beq      .loc_02271998            ; 0227197C 0500000a
	mov      r0, #1                   ; 02271980 0100a0e3
	bl       SoundEffectPlay          ; 02271984 126af8eb
	mov      r0, #0xfa0               ; 02271988 fa0ea0e3
	add      sp, sp, #0x58            ; 0227198C 58d08de2
	str      r0, [r4, #0x1c]          ; 02271990 1c0084e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02271994 f081bde8
.loc_02271998:
	cmp      r6, #0                   ; 02271998 000056e3
	beq      .loc_022719B8            ; 0227199C 0500000a
	mov      r0, #1                   ; 022719A0 0100a0e3
	bl       SoundEffectPlay          ; 022719A4 0a6af8eb
	ldr      r0, [pc, #0x3e0]         ; 022719A8 e0039fe5
	add      sp, sp, #0x58            ; 022719AC 58d08de2
	str      r0, [r4, #0x1c]          ; 022719B0 1c0084e5
	pop      {r4, r5, r6, r7, r8, pc} ; 022719B4 f081bde8
.loc_022719B8:
	ldr      r0, [r4, #0x3c]          ; 022719B8 3c0094e5
	cmp      r5, r0                   ; 022719BC 000055e1
	addeq    sp, sp, #0x58            ; 022719C0 58d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 022719C4 f081bd08
	mov      r0, r7                   ; 022719C8 0700a0e1
	str      r5, [r4, #0x3c]          ; 022719CC 3c5084e5
	bl       SoundEffectStop          ; 022719D0 416af8eb
	mov      r0, r7                   ; 022719D4 0700a0e1
	bl       SoundEffectPlay          ; 022719D8 fd69f8eb
	ldr      r0, [r4, #0x34]          ; 022719DC 340094e5
	ldr      r1, [r4, #0x3c]          ; 022719E0 3c1094e5
	bl       Sub_020DFF58             ; 022719E4 5bb9f9eb
	ldr      r0, [r4, #0x3c]          ; 022719E8 3c0094e5
	add      r0, r0, #0x50            ; 022719EC 500080e2
	bl       Sub_0226AE7C             ; 022719F0 21e5ffeb
	mov      r1, r0                   ; 022719F4 0010a0e1
	ldr      r0, [r4, #0x38]          ; 022719F8 380094e5
	bl       Sub_02110BBC             ; 022719FC 6e7cfaeb
	add      sp, sp, #0x58            ; 02271A00 58d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02271A04 f081bde8
.loc_02271A08:
	mov      r5, #0x54                ; 02271A08 5450a0e3
	mov      r0, r5                   ; 02271A0C 0500a0e1
	bl       Sub_0226AE7C             ; 02271A10 19e5ffeb
	mov      r8, r0                   ; 02271A14 0080a0e1
	mov      r0, #0x55                ; 02271A18 5500a0e3
	bl       Sub_0226AE7C             ; 02271A1C 16e5ffeb
	str      r0, [sp, #4]             ; 02271A20 04008de5
	mov      r0, #0x56                ; 02271A24 5600a0e3
	bl       Sub_0226AE7C             ; 02271A28 13e5ffeb
	str      r0, [sp, #8]             ; 02271A2C 08008de5
	sub      r0, r7, #1               ; 02271A30 010047e2
	str      r0, [sp, #0x14]          ; 02271A34 14008de5
	add      r0, r4, #0x40            ; 02271A38 400084e2
	str      r0, [sp, #0x30]          ; 02271A3C 30008de5
	orr      r0, r6, #0x10000         ; 02271A40 010886e3
	str      r0, [sp, #0x34]          ; 02271A44 34008de5
	mov      r0, #2                   ; 02271A48 0200a0e3
	strb     r0, [sp, #0x1a]          ; 02271A4C 1a00cde5
	mov      r1, r8                   ; 02271A50 0810a0e1
	add      r0, sp, #0xc             ; 02271A54 0c008de2
	add      r2, sp, #4               ; 02271A58 04208de2
	str      r7, [sp, #0xc]           ; 02271A5C 0c708de5
	str      r7, [sp, #0x10]          ; 02271A60 10708de5
	strb     r7, [sp, #0x18]          ; 02271A64 1870cde5
	strb     r6, [sp, #0x19]          ; 02271A68 1960cde5
	str      r7, [sp, #0x1c]          ; 02271A6C 1c708de5
	str      r6, [sp, #0x20]          ; 02271A70 20608de5
	str      r7, [sp, #0x38]          ; 02271A74 38708de5
	str      r6, [sp, #0x24]          ; 02271A78 24608de5
	bl       MsgWindowOpen            ; 02271A7C 0f9df8eb
	rsb      r0, r5, #0xc70           ; 02271A80 c70e65e2
	add      sp, sp, #0x58            ; 02271A84 58d08de2
	str      r0, [r4, #0x1c]          ; 02271A88 1c0084e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02271A8C f081bde8
.loc_02271A90:
	bl       Sub_02266FA8             ; 02271A90 44d5ffeb
	cmp      r0, #0                   ; 02271A94 000050e3
	beq      .loc_02271AAC            ; 02271A98 0300000a
	bl       Thunk_0209AB34           ; 02271A9C 24a4f8eb
	add      sp, sp, #0x58            ; 02271AA0 58d08de2
	str      r8, [r4, #0x1c]          ; 02271AA4 1c8084e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02271AA8 f081bde8
.loc_02271AAC:
	bl       NetSub_0226A3EC          ; 02271AAC 4ee2ffeb
	cmp      r0, #0                   ; 02271AB0 000050e3
	beq      .loc_02271ACC            ; 02271AB4 0400000a
	bl       Thunk_0209AB34           ; 02271AB8 1da4f8eb
	add      r0, r5, #0x6e            ; 02271ABC 6e0085e2
	add      sp, sp, #0x58            ; 02271AC0 58d08de2
	str      r0, [r4, #0x1c]          ; 02271AC4 1c0084e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02271AC8 f081bde8
.loc_02271ACC:
	bl       MsgWindowIsClosed        ; 02271ACC 25a4f8eb
	cmp      r0, #0                   ; 02271AD0 000050e3
	addeq    sp, sp, #0x58            ; 02271AD4 58d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 02271AD8 f081bd08
	ldr      r0, [r4, #0x40]          ; 02271ADC 400094e5
	add      sp, sp, #0x58            ; 02271AE0 58d08de2
	cmp      r0, #0                   ; 02271AE4 000050e3
	moveq    r0, #0xfa0               ; 02271AE8 fa0ea003
	streq    r0, [r4, #0x1c]          ; 02271AEC 1c008405
	movne    r0, #0x7d0               ; 02271AF0 7d0ea013
	strne    r0, [r4, #0x1c]          ; 02271AF4 1c008415
	pop      {r4, r5, r6, r7, r8, pc} ; 02271AF8 f081bde8
.loc_02271AFC:
	bl       MsgWindowIsClosed        ; 02271AFC 19a4f8eb
	cmp      r0, #0                   ; 02271B00 000050e3
	movne    r0, #0xfa0               ; 02271B04 fa0ea013
	add      sp, sp, #0x58            ; 02271B08 58d08de2
	strne    r0, [r4, #0x1c]          ; 02271B0C 1c008415
	pop      {r4, r5, r6, r7, r8, pc} ; 02271B10 f081bde8
.loc_02271B14:
	bl       Sub_02266FA8             ; 02271B14 23d5ffeb
	cmp      r0, #0                   ; 02271B18 000050e3
	addne    sp, sp, #0x58            ; 02271B1C 58d08d12
	strne    r8, [r4, #0x1c]          ; 02271B20 1c808415
	popne    {r4, r5, r6, r7, r8, pc} ; 02271B24 f081bd18
	bl       Sub_02266F0C             ; 02271B28 f7d4ffeb
	cmp      r0, #0                   ; 02271B2C 000050e3
	addne    sp, sp, #0x58            ; 02271B30 58d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 02271B34 f081bd18
	ldr      r0, [r4, #0x3c]          ; 02271B38 3c0094e5
	mov      r1, r7                   ; 02271B3C 0710a0e1
	mov      r2, r7                   ; 02271B40 0720a0e1
	bl       Sub_02266EC4             ; 02271B44 ded4ffeb
	sub      r1, r7, #1               ; 02271B48 011047e2
	str      r0, [r4, #0x50]          ; 02271B4C 500084e5
	cmp      r0, r1                   ; 02271B50 010050e1
	ldrne    r0, [pc, #0x240]         ; 02271B54 40029f15
	add      sp, sp, #0x58            ; 02271B58 58d08de2
	strne    r0, [r4, #0x1c]          ; 02271B5C 1c008415
	pop      {r4, r5, r6, r7, r8, pc} ; 02271B60 f081bde8
.loc_02271B64:
	bl       Sub_02266FA8             ; 02271B64 0fd5ffeb
	cmp      r0, #0                   ; 02271B68 000050e3
	addne    sp, sp, #0x58            ; 02271B6C 58d08d12
	strne    r8, [r4, #0x1c]          ; 02271B70 1c808415
	popne    {r4, r5, r6, r7, r8, pc} ; 02271B74 f081bd18
	bl       Sub_02266F0C             ; 02271B78 e3d4ffeb
	cmp      r0, #0                   ; 02271B7C 000050e3
	subeq    r0, r5, #0x384           ; 02271B80 e10f4502
	add      sp, sp, #0x58            ; 02271B84 58d08de2
	streq    r0, [r4, #0x1c]          ; 02271B88 1c008405
	pop      {r4, r5, r6, r7, r8, pc} ; 02271B8C f081bde8
.loc_02271B90:
	bl       Sub_02266FA8             ; 02271B90 04d5ffeb
	cmp      r0, #0                   ; 02271B94 000050e3
	addne    sp, sp, #0x58            ; 02271B98 58d08d12
	strne    r8, [r4, #0x1c]          ; 02271B9C 1c808415
	popne    {r4, r5, r6, r7, r8, pc} ; 02271BA0 f081bd18
	bl       Sub_02266FE0             ; 02271BA4 0dd5ffeb
	ldr      r1, [r4, #0x50]          ; 02271BA8 501094e5
	add      sp, sp, #0x58            ; 02271BAC 58d08de2
	cmp      r1, r0                   ; 02271BB0 000051e1
	subeq    r0, r5, #0x64            ; 02271BB4 64004502
	streq    r0, [r4, #0x1c]          ; 02271BB8 1c008405
	pop      {r4, r5, r6, r7, r8, pc} ; 02271BBC f081bde8
.loc_02271BC0:
	ldr      r0, [r4, #0x48]          ; 02271BC0 480094e5
	mov      r5, #0x1d                ; 02271BC4 1d50a0e3
	cmp      r0, #0                   ; 02271BC8 000050e3
	movlt    r5, #0x1c                ; 02271BCC 1c50a0b3
	bl       Sub_02111110             ; 02271BD0 4e7dfaeb
	; ptr 0x022749EC
	ldr      r0, [pc, #0x1c4]         ; 02271BD4 c4019fe5
	bl       Sub_02111140             ; 02271BD8 587dfaeb
	mov      r0, r5                   ; 02271BDC 0500a0e1
	bl       Sub_0226AE7C             ; 02271BE0 a5e4ffeb
	str      r0, [sp]                 ; 02271BE4 00008de5
	mov      r0, #0                   ; 02271BE8 0000a0e3
	mov      r1, r0                   ; 02271BEC 0010a0e1
	mov      r2, r0                   ; 02271BF0 0020a0e1
	mov      r3, r0                   ; 02271BF4 0030a0e1
	bl       Sub_021111B0             ; 02271BF8 6c7dfaeb
	ldr      r0, [pc, #0x190]         ; 02271BFC 90019fe5
	add      sp, sp, #0x58            ; 02271C00 58d08de2
	str      r0, [r4, #0x1c]          ; 02271C04 1c0084e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02271C08 f081bde8
.loc_02271C0C:
	bl       Sub_02266FA8             ; 02271C0C e5d4ffeb
	cmp      r0, #0                   ; 02271C10 000050e3
	addne    sp, sp, #0x58            ; 02271C14 58d08d12
	strne    r8, [r4, #0x1c]          ; 02271C18 1c808415
	popne    {r4, r5, r6, r7, r8, pc} ; 02271C1C f081bd18
	bl       SaveSub_02111320         ; 02271C20 be7dfaeb
	cmp      r0, #0                   ; 02271C24 000050e3
	addne    sp, sp, #0x58            ; 02271C28 58d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 02271C2C f081bd18
	ldr      r0, [r4, #0x48]          ; 02271C30 480094e5
	cmp      r0, #0                   ; 02271C34 000050e3
	addlt    sp, sp, #0x58            ; 02271C38 58d08db2
	poplt    {r4, r5, r6, r7, r8, pc} ; 02271C3C f081bdb8
	bl       NetSub_0226A378          ; 02271C40 cce1ffeb
	add      r0, r5, #0x64            ; 02271C44 640085e2
	add      sp, sp, #0x58            ; 02271C48 58d08de2
	str      r0, [r4, #0x1c]          ; 02271C4C 1c0084e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02271C50 f081bde8
.loc_02271C54:
	bl       Sub_02266FA8             ; 02271C54 d3d4ffeb
	cmp      r0, #0                   ; 02271C58 000050e3
	addne    sp, sp, #0x58            ; 02271C5C 58d08d12
	strne    r8, [r4, #0x1c]          ; 02271C60 1c808415
	popne    {r4, r5, r6, r7, r8, pc} ; 02271C64 f081bd18
	bl       Sub_02266F0C             ; 02271C68 a7d4ffeb
	cmp      r0, #0                   ; 02271C6C 000050e3
	addne    sp, sp, #0x58            ; 02271C70 58d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 02271C74 f081bd18
	mov      r0, #2                   ; 02271C78 0200a0e3
	bl       Sub_02266FFC             ; 02271C7C ded4ffeb
	cmp      r0, #0                   ; 02271C80 000050e3
	addne    r0, r5, #0xc8            ; 02271C84 c8008512
	add      sp, sp, #0x58            ; 02271C88 58d08de2
	strne    r0, [r4, #0x1c]          ; 02271C8C 1c008415
	pop      {r4, r5, r6, r7, r8, pc} ; 02271C90 f081bde8
.loc_02271C94:
	bl       Sub_02266FA8             ; 02271C94 c3d4ffeb
	cmp      r0, #0                   ; 02271C98 000050e3
	addne    sp, sp, #0x58            ; 02271C9C 58d08d12
	strne    r8, [r4, #0x1c]          ; 02271CA0 1c808415
	popne    {r4, r5, r6, r7, r8, pc} ; 02271CA4 f081bd18
	bl       Sub_02266F0C             ; 02271CA8 97d4ffeb
	cmp      r0, #0                   ; 02271CAC 000050e3
	addne    sp, sp, #0x58            ; 02271CB0 58d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 02271CB4 f081bd18
	bl       Sub_02267038             ; 02271CB8 ded4ffeb
	cmp      r0, #2                   ; 02271CBC 020050e3
	addne    sp, sp, #0x58            ; 02271CC0 58d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 02271CC4 f081bd18
	bl       Sub_02267054             ; 02271CC8 e1d4ffeb
	add      sp, sp, #0x58            ; 02271CCC 58d08de2
	str      r8, [r4, #0x1c]          ; 02271CD0 1c8084e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02271CD4 f081bde8
.loc_02271CD8:
	bl       MsgWindowIsClosed        ; 02271CD8 a2a3f8eb
	cmp      r0, #0                   ; 02271CDC 000050e3
	addeq    sp, sp, #0x58            ; 02271CE0 58d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 02271CE4 f081bd08
	bl       Sub_0211129C             ; 02271CE8 6b7dfaeb
	bl       Sub_02266FA8             ; 02271CEC add4ffeb
	cmp      r0, #0                   ; 02271CF0 000050e3
	mov      r0, #3                   ; 02271CF4 0300a0e3
	mov      r1, #1                   ; 02271CF8 0110a0e3
	bne      .loc_02271D0C            ; 02271CFC 0200001a
	mov      r2, r1                   ; 02271D00 0120a0e1
	sub      r3, r1, #2               ; 02271D04 023041e2
	b        .loc_02271D14            ; 02271D08 010000ea
.loc_02271D0C:
	mov      r2, #0                   ; 02271D0C 0020a0e3
	sub      r3, r2, #1               ; 02271D10 013042e2
.loc_02271D14:
	bl       ScreenEffectStart        ; 02271D14 b41ef8eb
	ldr      r0, [pc, #0x84]          ; 02271D18 84009fe5
	add      sp, sp, #0x58            ; 02271D1C 58d08de2
	str      r0, [r4, #0x1c]          ; 02271D20 1c0084e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02271D24 f081bde8
.loc_02271D28:
	mov      r0, #3                   ; 02271D28 0300a0e3
	bl       ScreenEffectIsIdle       ; 02271D2C fb1ef8eb
	cmp      r0, #0                   ; 02271D30 000050e3
	addeq    sp, sp, #0x58            ; 02271D34 58d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 02271D38 f081bd08
	mov      r0, r4                   ; 02271D3C 0400a0e1
	bl       NetSub_02271ECC          ; 02271D40 610000eb
	bl       Display_02083B54         ; 02271D44 8247f8eb
	ldr      r1, [r4, #0x24]          ; 02271D48 241094e5
	mov      r0, #0                   ; 02271D4C 0000a0e3
	str      r6, [r1]                 ; 02271D50 006081e5
	ldr      r3, [r4, #0x3c]          ; 02271D54 3c3094e5
	ldr      r2, [r4, #0x28]          ; 02271D58 282094e5
	mov      r1, r0                   ; 02271D5C 0010a0e1
	strb     r3, [r2]                 ; 02271D60 0030c2e5
	ldr      r3, [r4, #0x48]          ; 02271D64 483094e5
	ldr      r2, [r4, #0x2c]          ; 02271D68 2c2094e5
	strb     r3, [r2]                 ; 02271D6C 0030c2e5
	bl       Sub_02266F80             ; 02271D70 82d4ffeb
	mov      r0, r4                   ; 02271D74 0400a0e1
	bl       TaskDelete               ; 02271D78 e61cf8eb
	add      sp, sp, #0x58            ; 02271D7C 58d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02271D80 f081bde8
	.word    0x00002328          ; 02271D84
	; ptr to string "handicap step=%d"
	.word    0x02275984          ; 02271D88
	.word    0x0000044C          ; 02271D8C
	.word    0x00000BB8          ; 02271D90
	.word    0x000013EC          ; 02271D94
	; func pointer -> Sub_02271528
	.word    0x02271528          ; 02271D98
	.word    0x00001004          ; 02271D9C
	.word    0x022749EC          ; 02271DA0
	.word    0x0000238C          ; 02271DA4


NetSub_02271DA8::
; General logic (not yet identified)
; arm at 0x02271DA8, 0x124 bytes
; calls: Sub_02269FF0, NetSub_0226A1B8, NetSub_0226A2E4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 02271DA8 f0402de9
	sub      sp, sp, #0x3c            ; 02271DAC 3cd04de2
	; ptr 0x022749F0
	ldr      r1, [pc, #0x108]         ; 02271DB0 08119fe5
	add      r5, sp, #0x30            ; 02271DB4 30508de2
	mov      r4, r0                   ; 02271DB8 0040a0e1
	mov      r7, #0                   ; 02271DBC 0070a0e3
	ldm      r1, {r0, r1, r2}         ; 02271DC0 070091e8
	stm      r5, {r0, r1, r2}         ; 02271DC4 070085e8
	mov      r1, #0x61                ; 02271DC8 6110a0e3
	mov      r6, #1                   ; 02271DCC 0160a0e3
	str      r1, [sp, #0xc]           ; 02271DD0 0c108de5
	add      r0, sp, #0xc             ; 02271DD4 0c008de2
	str      r7, [sp, #0x10]          ; 02271DD8 10708de5
	str      r7, [sp, #0x14]          ; 02271DDC 14708de5
	strb     r7, [sp, #0x24]          ; 02271DE0 2470cde5
	strb     r7, [sp, #0x25]          ; 02271DE4 2570cde5
	str      r0, [sp]                 ; 02271DE8 00008de5
	mov      r1, r6                   ; 02271DEC 0610a0e1
	mov      r2, r7                   ; 02271DF0 0720a0e1
	mov      r3, r7                   ; 02271DF4 0730a0e1
	mov      r0, #0xa5                ; 02271DF8 a500a0e3
	bl       ObjCreate                ; 02271DFC ea4af8eb
	str      r0, [r4, #0x30]          ; 02271E00 300084e5
	mov      r0, r5                   ; 02271E04 0500a0e1
	mov      r1, r5                   ; 02271E08 0510a0e1
	bl       Sub_021061D0             ; 02271E0C ef50faeb
	str      r0, [r4, #0x20]          ; 02271E10 200084e5
	sub      r1, r6, #2               ; 02271E14 021046e2
	str      r7, [sp]                 ; 02271E18 00708de5
	mov      r0, r6                   ; 02271E1C 0600a0e1
	mov      r2, r1                   ; 02271E20 0120a0e1
	mov      r3, r6                   ; 02271E24 0630a0e1
	str      r7, [sp, #4]             ; 02271E28 04708de5
	bl       Sub_02269FF0             ; 02271E2C 6fe0ffeb
	mov      r5, #3                   ; 02271E30 0350a0e3
	mov      r0, r7                   ; 02271E34 0700a0e1
	mov      r1, r7                   ; 02271E38 0710a0e1
	mov      r2, #0xa8                ; 02271E3C a820a0e3
	mov      r3, r5                   ; 02271E40 0530a0e1
	stm      sp, {r5, r7}             ; 02271E44 a0008de8
	bl       NetSub_0226A1B8          ; 02271E48 dae0ffeb
	mov      r0, #0x4b0               ; 02271E4C 4b0ea0e3
	mov      r1, r6                   ; 02271E50 0610a0e1
	mov      r2, #0x3c                ; 02271E54 3c20a0e3
	bl       NetSub_0226A2E4          ; 02271E58 21e1ffeb
	; ptr 0x022749FC
	ldr      r1, [pc, #0x60]          ; 02271E5C 60109fe5
	mov      r0, r7                   ; 02271E60 0700a0e1
	mov      r2, #4                   ; 02271E64 0420a0e3
	mov      r3, r7                   ; 02271E68 0730a0e1
	str      r7, [sp]                 ; 02271E6C 00708de5
	bl       Sub_020DFEAC             ; 02271E70 0db8f9eb
	; ptr 0x02274A3C
	ldr      r1, [pc, #0x4c]          ; 02271E74 4c109fe5
	str      r0, [r4, #0x34]          ; 02271E78 340084e5
	bl       Sub_020DFF38             ; 02271E7C 2db8f9eb
	mov      r1, #9                   ; 02271E80 0910a0e3
	stm      sp, {r1, r7}             ; 02271E84 82008de8
	mov      r1, #7                   ; 02271E88 0710a0e3
	str      r1, [sp, #8]             ; 02271E8C 08108de5
	mov      r0, r6                   ; 02271E90 0600a0e1
	mov      r2, r7                   ; 02271E94 0720a0e1
	mov      r1, #2                   ; 02271E98 0210a0e3
	mov      r3, r5                   ; 02271E9C 0530a0e1
	bl       Sub_021108E8             ; 02271EA0 907afaeb
	mov      r1, r5                   ; 02271EA4 0510a0e1
	str      r0, [r4, #0x38]          ; 02271EA8 380084e5
	bl       Thunk_02110CC8           ; 02271EAC 857bfaeb
	ldr      r0, [r4, #0x38]          ; 02271EB0 380094e5
	bl       Sub_02110BA0             ; 02271EB4 397bfaeb
	add      sp, sp, #0x3c            ; 02271EB8 3cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 02271EBC f080bde8
	.word    0x022749F0          ; 02271EC0
	.word    0x022749FC          ; 02271EC4
	.word    0x02274A3C          ; 02271EC8


NetSub_02271ECC::
; General logic (not yet identified)
; arm at 0x02271ECC, 0x34 bytes
; calls: NetSub_0226A290, Sub_0226A0C4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02271ECC 10402de9
	mov      r4, r0                   ; 02271ED0 0040a0e1
	ldr      r0, [r4, #0x38]          ; 02271ED4 380094e5
	bl       Sub_02110AF4             ; 02271ED8 057bfaeb
	ldr      r0, [r4, #0x34]          ; 02271EDC 340094e5
	bl       Sub_020DFFD8             ; 02271EE0 3cb8f9eb
	ldr      r0, [r4, #0x30]          ; 02271EE4 300094e5
	bl       ObjDestroy               ; 02271EE8 ad4bf8eb
	bl       NetSub_0226A290          ; 02271EEC e7e0ffeb
	bl       Sub_0226A0C4             ; 02271EF0 73e0ffeb
	ldr      r0, [r4, #0x20]          ; 02271EF4 200094e5
	bl       Sub_02106358             ; 02271EF8 1651faeb
	pop      {r4, pc}                 ; 02271EFC 1080bde8


Sub_02271F00::
; Leaf function (calls nothing)
; arm at 0x02271F00, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r2, [sp]                 ; 02271F00 00209de5
	str      r1, [r2, #0x44]          ; 02271F04 441082e5
	str      r0, [r2, #0x50]          ; 02271F08 500082e5
	bx       lr                       ; 02271F0C 1eff2fe1


NetSub_02271F10::
; Leaf function (calls nothing)
; arm at 0x02271F10, 0x118 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02271F10 f0412de9
	mov      r8, r0                   ; 02271F14 0080a0e1
	mov      r7, r1                   ; 02271F18 0170a0e1
	; func pointer
	ldr      r0, [pc, #0xf8]          ; 02271F1C f8009fe5
	mov      r1, #0x200               ; 02271F20 021ca0e3
	mov      r6, r2                   ; 02271F24 0260a0e1
	bl       TaskCreate               ; 02271F28 3f1cf8eb
	mov      r4, r0                   ; 02271F2C 0040a0e1
	mov      r5, #0                   ; 02271F30 0050a0e3
	str      r5, [r4, #0x1c]          ; 02271F34 1c5084e5
	str      r8, [r4, #0x28]          ; 02271F38 288084e5
	sub      r1, r5, #1               ; 02271F3C 011045e2
	str      r1, [r8]                 ; 02271F40 001088e5
	str      r7, [r4, #0x2c]          ; 02271F44 2c7084e5
	str      r6, [r4, #0x30]          ; 02271F48 306084e5
	str      r1, [r4, #0x24]          ; 02271F4C 241084e5
	str      r1, [r4, #0x44]          ; 02271F50 441084e5
	str      r5, [r4, #0x48]          ; 02271F54 485084e5
	str      r1, [r4, #0x4c]          ; 02271F58 4c1084e5
	mov      r0, #0x64                ; 02271F5C 6400a0e3
	str      r1, [r4, #0x50]          ; 02271F60 501084e5
	bl       EventFlagTest            ; 02271F64 5cecf8eb
	cmp      r0, #0                   ; 02271F68 000050e3
	movne    r5, #1                   ; 02271F6C 0150a013
	str      r5, [r4, #0x34]          ; 02271F70 345084e5
	cmp      r5, #0                   ; 02271F74 000055e3
	beq      .loc_02271FAC            ; 02271F78 0b00000a
	bl       Sub_020AF12C             ; 02271F7C 6af4f8eb
	ldr      r2, [r4, #0x2c]          ; 02271F80 2c2094e5
	ldr      r0, [pc, #0x94]          ; 02271F84 94009fe5
	ldr      r1, [r2]                 ; 02271F88 001092e5
	add      r1, r1, #1               ; 02271F8C 011081e2
	str      r1, [r2]                 ; 02271F90 001082e5
	ldr      r2, [r4, #0x2c]          ; 02271F94 2c2094e5
	ldr      r1, [r2]                 ; 02271F98 001092e5
	cmp      r1, r0                   ; 02271F9C 000051e1
	strgt    r0, [r2]                 ; 02271FA0 000082c5
	bgt      .loc_02271FE4            ; 02271FA4 0e0000ca
	b        .loc_02271FD8            ; 02271FA8 0a0000ea
.loc_02271FAC:
	bl       Sub_020AF150             ; 02271FAC 67f4f8eb
	ldr      r2, [r4, #0x30]          ; 02271FB0 302094e5
	ldr      r0, [pc, #0x64]          ; 02271FB4 64009fe5
	ldr      r1, [r2]                 ; 02271FB8 001092e5
	add      r1, r1, #1               ; 02271FBC 011081e2
	str      r1, [r2]                 ; 02271FC0 001082e5
	ldr      r2, [r4, #0x30]          ; 02271FC4 302094e5
	ldr      r1, [r2]                 ; 02271FC8 001092e5
	cmp      r1, r0                   ; 02271FCC 000051e1
	strgt    r0, [r2]                 ; 02271FD0 000082c5
	bgt      .loc_02271FE4            ; 02271FD4 020000ca
.loc_02271FD8:
	cmp      r1, #0                   ; 02271FD8 000051e3
	movlt    r0, #0                   ; 02271FDC 0000a0b3
	strlt    r0, [r2]                 ; 02271FE0 000082b5
.loc_02271FE4:
	ldr      r0, [pc, #0x38]          ; 02271FE4 38009fe5
	mov      r1, #0x7a                ; 02271FE8 7a10a0e3
	ldr      r0, [r0]                 ; 02271FEC 000090e5
	mov      r2, #4                   ; 02271FF0 0420a0e3
	bl       HeapAlloc                ; 02271FF4 b4d9f6eb
	movs     r5, r0                   ; 02271FF8 0050b0e1
	beq      .loc_02272004            ; 02271FFC 0000000a
	bl       AllocCountInc            ; 02272000 4420f8eb
.loc_02272004:
	mov      r0, r5                   ; 02272004 0500a0e1
	mov      r1, #0                   ; 02272008 0010a0e3
	mov      r2, #0x7a                ; 0227200C 7a20a0e3
	str      r5, [r4, #0xa4]          ; 02272010 a45084e5
	bl       MiCpuFill8               ; 02272014 db57f6eb
	pop      {r4, r5, r6, r7, r8, pc} ; 02272018 f081bde8
	; func pointer -> NetStepBattleResult
	.word    0x02272028          ; 0227201C
	.word    0x000003E7          ; 02272020
	.word    0x02173614          ; 02272024

