; format/format_02265608.s  0x02265608-0x02266000  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


Thunk_02265608::
; Thunk/veneer: forwards control to another routine
; arm at 0x02265608, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 02265608 04109fe5
	str      r0, [r1, #8]             ; 0226560C 080081e5
	bx       lr                       ; 02265610 1eff2fe1
	.word    0x02275A60          ; 02265614


Thunk_02265618::
; Thunk/veneer: forwards control to another routine
; arm at 0x02265618, 0x10 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 02265618 04009fe5
	ldrh     r0, [r0, #0xa]           ; 0226561C ba00d0e1
	bx       lr                       ; 02265620 1eff2fe1
	.word    0x022759C0          ; 02265624


Thunk_02265628::
; Thunk/veneer: forwards control to another routine
; arm at 0x02265628, 0x10 bytes
; called from 8 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 02265628 04009fe5
	ldr      r0, [r0, #0x4c]          ; 0226562C 4c0090e5
	bx       lr                       ; 02265630 1eff2fe1
	.word    0x022759C0          ; 02265634


Thunk_02265638::
; Thunk/veneer: forwards control to another routine
; arm at 0x02265638, 0x10 bytes
; called from 4 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 02265638 04009fe5
	ldr      r0, [r0, #0x34]          ; 0226563C 340090e5
	bx       lr                       ; 02265640 1eff2fe1
	.word    0x022759C0          ; 02265644


NetSub_02265648::
; Thunk/veneer: forwards control to another routine
; arm at 0x02265648, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 02265648 04009fe5
	ldr      r0, [r0, #0x44]          ; 0226564C 440090e5
	bx       lr                       ; 02265650 1eff2fe1
	.word    0x022759C0          ; 02265654


NetSub_02265658::
; Thunk/veneer: forwards control to another routine
; arm at 0x02265658, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02265658 1eff2fe1


NetSub_0226565C::
; Uses multiply instructions
; arm at 0x0226565C, 0xC4 bytes, class: format
; calls: WhLogStateTransition, Format_02265720, Format_022641C4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226565C 38402de9
	sub      sp, sp, #8               ; 02265660 08d04de2
	add      r0, sp, #0               ; 02265664 00008de2
	bl       Sub_0200747C             ; 02265668 8387f6eb
	ldr      r1, [pc, #0xa0]          ; 0226566C a0109fe5
	ldrh     r0, [sp]                 ; 02265670 b000dde1
	ldr      r2, [r1]                 ; 02265674 002091e5
	ldrh     r1, [sp, #2]             ; 02265678 b210dde1
	add      r0, r0, r2               ; 0226567C 020080e0
	ldrh     r2, [sp, #4]             ; 02265680 b420dde1
	add      r1, r1, r0               ; 02265684 001081e0
	ldr      r0, [pc, #0x88]          ; 02265688 88009fe5
	add      r1, r2, r1               ; 0226568C 011082e0
	mul      r0, r1, r0               ; 02265690 910000e0
	add      r0, r0, #0x39            ; 02265694 390080e2
	ldr      r1, [pc, #0x7c]          ; 02265698 7c109fe5
	add      r0, r0, #0x3000          ; 0226569C 030a80e2
	str      r0, [r1, #0x20]          ; 022656A0 200081e5
	mov      r5, #0                   ; 022656A4 0050a0e3
	strh     r5, [r1, #0xc]           ; 022656A8 bc50c1e1
	mov      r2, #0x65                ; 022656AC 6520a0e3
	mov      r0, #3                   ; 022656B0 0300a0e3
	strh     r2, [r1, #2]             ; 022656B4 b220c1e1
	bl       WhLogStateTransition     ; 022656B8 a1faffeb
	mov      r4, #1                   ; 022656BC 0140a0e3
	mov      r0, r4                   ; 022656C0 0400a0e1
	bl       Format_02265720          ; 022656C4 150000eb
	cmp      r0, #0x18                ; 022656C8 180050e3
	bne      .loc_022656EC            ; 022656CC 0600001a
	mov      r0, #0x18                ; 022656D0 1800a0e3
	bl       Format_022641C4          ; 022656D4 bafaffeb
	mov      r0, #9                   ; 022656D8 0900a0e3
	bl       WhLogStateTransition     ; 022656DC 98faffeb
	add      sp, sp, #8               ; 022656E0 08d08de2
	mov      r0, r5                   ; 022656E4 0500a0e1
	pop      {r3, r4, r5, pc}         ; 022656E8 3880bde8
.loc_022656EC:
	cmp      r0, #2                   ; 022656EC 020050e3
	addeq    sp, sp, #8               ; 022656F0 08d08d02
	moveq    r0, r4                   ; 022656F4 0400a001
	popeq    {r3, r4, r5, pc}         ; 022656F8 3880bd08
	bl       Format_022641C4          ; 022656FC b0faffeb
	mov      r0, #9                   ; 02265700 0900a0e3
	bl       WhLogStateTransition     ; 02265704 8efaffeb
	mov      r0, r5                   ; 02265708 0500a0e1
	add      sp, sp, #8               ; 0226570C 08d08de2
	pop      {r3, r4, r5, pc}         ; 02265710 3880bde8
	.word    0x02FFFC3C          ; 02265714
	.word    0x00010DCD          ; 02265718
	.word    0x022759C0          ; 0226571C


Format_02265720::
; Contains a loop
; arm at 0x02265720, 0xA0 bytes, class: format
; calls: Format_022641C4, WhLogStateTransition, Format_02265890
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02265720 10402de9
	mov      r4, r0                   ; 02265724 0040a0e1
	bl       CacheMpu_020120A0        ; 02265728 5cb2f6eb
	cmp      r0, #0x8000              ; 0226572C 020950e3
	bne      .loc_02265750            ; 02265730 0600001a
	mov      r4, #3                   ; 02265734 0340a0e3
	mov      r0, r4                   ; 02265738 0400a0e1
	bl       Format_022641C4          ; 0226573C a0faffeb
	mov      r0, #9                   ; 02265740 0900a0e3
	bl       WhLogStateTransition     ; 02265744 7efaffeb
	mov      r0, r4                   ; 02265748 0400a0e1
	pop      {r4, pc}                 ; 0226574C 1080bde8
.loc_02265750:
	cmp      r0, #0                   ; 02265750 000050e3
	bne      .loc_02265770            ; 02265754 0500001a
	mov      r0, #0x16                ; 02265758 1600a0e3
	bl       Format_022641C4          ; 0226575C 98faffeb
	mov      r0, #9                   ; 02265760 0900a0e3
	bl       WhLogStateTransition     ; 02265764 76faffeb
	mov      r0, #0x18                ; 02265768 1800a0e3
	pop      {r4, pc}                 ; 0226576C 1080bde8
.loc_02265770:
	sub      r1, r4, #1               ; 02265770 011044e2
	mov      r2, #1                   ; 02265774 0120a0e3
	tst      r0, r2, lsl r1           ; 02265778 120110e1
	bne      .loc_022657A4            ; 0226577C 0800001a
.loc_02265780:
	add      r1, r4, #1               ; 02265780 011084e2
	lsl      r1, r1, #0x10            ; 02265784 0118a0e1
	lsr      r4, r1, #0x10            ; 02265788 2148a0e1
	cmp      r4, #0x10                ; 0226578C 100054e3
	movhi    r0, #0x18                ; 02265790 1800a083
	pophi    {r4, pc}                 ; 02265794 1080bd88
	sub      r1, r4, #1               ; 02265798 011044e2
	tst      r0, r2, lsl r1           ; 0226579C 120110e1
	beq      .loc_02265780            ; 022657A0 f6ffff0a
.loc_022657A4:
	; func pointer
	ldr      r0, [pc, #0x10]          ; 022657A4 10009fe5
	mov      r1, r4                   ; 022657A8 0410a0e1
	bl       Format_02265890          ; 022657AC 370000eb
	lsl      r0, r0, #0x10            ; 022657B0 0008a0e1
	lsr      r0, r0, #0x10            ; 022657B4 2008a0e1
	pop      {r4, pc}                 ; 022657B8 1080bde8
	; func pointer -> WhMeasureChannel
	.word    0x022657C0          ; 022657BC


WhMeasureChannel::
; References strings: "channel %d bratio = 0x%x\n"
; arm at 0x022657C0, 0xD0 bytes, class: format
; calls: Format_022641C4, WhLogStateTransition, Format_02265720
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 022657C0 10402de9
	mov      r4, r0                   ; 022657C4 0040a0e1
	ldrh     r0, [r4, #2]             ; 022657C8 b200d4e1
	cmp      r0, #0                   ; 022657CC 000050e3
	beq      .loc_022657E4            ; 022657D0 0300000a
	bl       Format_022641C4          ; 022657D4 7afaffeb
	mov      r0, #9                   ; 022657D8 0900a0e3
	bl       WhLogStateTransition     ; 022657DC 58faffeb
	pop      {r4, pc}                 ; 022657E0 1080bde8
.loc_022657E4:
	ldr      r0, [pc, #0x9c]          ; 022657E4 9c009fe5
	ldr      r3, [r0, #0x24]          ; 022657E8 243090e5
	cmp      r3, #0                   ; 022657EC 000053e3
	beq      .loc_02265804            ; 022657F0 0300000a
	ldrh     r1, [r4, #8]             ; 022657F4 b810d4e1
	ldrh     r2, [r4, #0xa]           ; 022657F8 ba20d4e1
	; string "channel %d bratio = 0x%x\n"
	ldr      r0, [pc, #0x88]          ; 022657FC 88009fe5
	blx      r3                       ; 02265800 33ff2fe1
.loc_02265804:
	ldr      r1, [pc, #0x7c]          ; 02265804 7c109fe5
	ldrh     r3, [r4, #0xa]           ; 02265808 ba30d4e1
	ldrh     r0, [r1, #2]             ; 0226580C b200d1e1
	ldrh     ip, [r4, #8]             ; 02265810 b8c0d4e1
	cmp      r0, r3                   ; 02265814 030050e1
	bls      .loc_02265830            ; 02265818 0400009a
	sub      r0, ip, #1               ; 0226581C 01004ce2
	mov      r2, #1                   ; 02265820 0120a0e3
	lsl      r0, r2, r0               ; 02265824 1200a0e1
	strh     r3, [r1, #2]             ; 02265828 b230c1e1
	b        .loc_0226584C            ; 0226582C 060000ea
.loc_02265830:
	bne      .loc_02265850            ; 02265830 0600001a
	sub      r0, ip, #1               ; 02265834 01004ce2
	mov      r2, #1                   ; 02265838 0120a0e3
	lsl      r0, r2, r0               ; 0226583C 1200a0e1
	ldrh     r2, [r1, #6]             ; 02265840 b620d1e1
	lsl      r0, r0, #0x10            ; 02265844 0008a0e1
	orr      r0, r2, r0, lsr #16      ; 02265848 200882e1
.loc_0226584C:
	strh     r0, [r1, #6]             ; 0226584C b600c1e1
.loc_02265850:
	add      r0, ip, #1               ; 02265850 01008ce2
	lsl      r0, r0, #0x10            ; 02265854 0008a0e1
	lsr      r0, r0, #0x10            ; 02265858 2008a0e1
	bl       Format_02265720          ; 0226585C afffffeb
	cmp      r0, #0x18                ; 02265860 180050e3
	bne      .loc_02265874            ; 02265864 0200001a
	mov      r0, #7                   ; 02265868 0700a0e3
	bl       WhLogStateTransition     ; 0226586C 34faffeb
	pop      {r4, pc}                 ; 02265870 1080bde8
.loc_02265874:
	cmp      r0, #2                   ; 02265874 020050e3
	popeq    {r4, pc}                 ; 02265878 1080bd08
	mov      r0, #9                   ; 0226587C 0900a0e3
	bl       WhLogStateTransition     ; 02265880 2ffaffeb
	pop      {r4, pc}                 ; 02265884 1080bde8
	.word    0x022759C0          ; 02265888
	; ptr to string "channel %d bratio = 0x%x\n"
	.word    0x022755F8          ; 0226588C


Format_02265890::
; Leaf function (calls nothing)
; arm at 0x02265890, 0x20 bytes, class: format
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02265890 08402de9
	mov      r3, r1                   ; 02265894 0130a0e1
	mov      ip, #0x1e                ; 02265898 1ec0a0e3
	mov      r1, #3                   ; 0226589C 0310a0e3
	mov      r2, #0x11                ; 022658A0 1120a0e3
	str      ip, [sp]                 ; 022658A4 00c08de5
	bl       Sub_02013FEC             ; 022658A8 cfb9f6eb
	pop      {r3, pc}                 ; 022658AC 0880bde8


WhDecideChannel::
; References strings: "decided channel = %d\n"
; arm at 0x022658B0, 0x5C bytes, class: format
; calls: WhLogStateTransition, WhSub_0226590C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 022658B0 10402de9
	ldr      r0, [pc, #0x48]          ; 022658B4 48009fe5
	ldr      r0, [r0, #0x4c]          ; 022658B8 4c0090e5
	cmp      r0, #7                   ; 022658BC 070050e3
	beq      .loc_022658C8            ; 022658C0 0000000a
	bl       CacheMpu_020076A4        ; 022658C4 7687f6eb
.loc_022658C8:
	mov      r0, #1                   ; 022658C8 0100a0e3
	bl       WhLogStateTransition     ; 022658CC 1cfaffeb
	ldr      r4, [pc, #0x2c]          ; 022658D0 2c409fe5
	ldrh     r0, [r4, #6]             ; 022658D4 b600d4e1
	bl       WhSub_0226590C           ; 022658D8 0b0000eb
	strh     r0, [r4, #0xc]           ; 022658DC bc00c4e1
	ldr      r2, [r4, #0x24]          ; 022658E0 242094e5
	cmp      r2, #0                   ; 022658E4 000052e3
	beq      .loc_022658F8            ; 022658E8 0200000a
	ldrh     r1, [r4, #0xc]           ; 022658EC bc10d4e1
	; string "decided channel = %d\n"
	ldr      r0, [pc, #0x10]          ; 022658F0 10009fe5
	blx      r2                       ; 022658F4 32ff2fe1
.loc_022658F8:
	ldr      r0, [pc, #4]             ; 022658F8 04009fe5
	ldrh     r0, [r0, #0xc]           ; 022658FC bc00d0e1
	pop      {r4, pc}                 ; 02265900 1080bde8
	.word    0x022759C0          ; 02265904
	; ptr to string "decided channel = %d\n"
	.word    0x02275614          ; 02265908


WhSub_0226590C::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0226590C, 0xD8 bytes, class: format
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0226590C 08402de9
	mov      r3, #0                   ; 02265910 0030a0e3
	mov      r1, r3                   ; 02265914 0310a0e1
	mov      lr, r3                   ; 02265918 03e0a0e1
	mov      ip, #1                   ; 0226591C 01c0a0e3
.loc_02265920:
	tst      r0, ip, lsl lr           ; 02265920 1c0e10e1
	beq      .loc_02265940            ; 02265924 0500000a
	add      r3, lr, #1               ; 02265928 01308ee2
	add      r2, r1, #1               ; 0226592C 012081e2
	lsl      r1, r3, #0x10            ; 02265930 0318a0e1
	lsl      r2, r2, #0x10            ; 02265934 0228a0e1
	asr      r3, r1, #0x10            ; 02265938 4138a0e1
	lsr      r1, r2, #0x10            ; 0226593C 2218a0e1
.loc_02265940:
	add      r2, lr, #1               ; 02265940 01208ee2
	lsl      r2, r2, #0x10            ; 02265944 0228a0e1
	asr      lr, r2, #0x10            ; 02265948 42e8a0e1
	cmp      lr, #0x10                ; 0226594C 10005ee3
	blt      .loc_02265920            ; 02265950 f2ffffba
	cmp      r1, #1                   ; 02265954 010051e3
	movls    r0, r3                   ; 02265958 0300a091
	popls    {r3, pc}                 ; 0226595C 0880bd98
	ldr      ip, [pc, #0x74]          ; 02265960 74c09fe5
	ldr      r3, [pc, #0x74]          ; 02265964 74309fe5
	ldr      lr, [ip, #0x20]          ; 02265968 20e09ce5
	mov      r2, #0                   ; 0226596C 0020a0e3
	mul      r3, lr, r3               ; 02265970 9e0303e0
	add      r3, r3, #0x39            ; 02265974 393083e2
	add      lr, r3, #0x3000          ; 02265978 03ea83e2
	and      r3, lr, #0xff            ; 0226597C ff300ee2
	mul      r3, r1, r3               ; 02265980 910303e0
	lsl      r1, r3, #8               ; 02265984 0314a0e1
	str      lr, [ip, #0x20]          ; 02265988 20e08ce5
	lsr      r3, r1, #0x10            ; 0226598C 2138a0e1
.loc_02265990:
	tst      r0, #1                   ; 02265990 010010e3
	beq      .loc_022659B8            ; 02265994 0700000a
	cmp      r3, #0                   ; 02265998 000053e3
	addeq    r0, r2, #1               ; 0226599C 01008202
	lsleq    r0, r0, #0x10            ; 022659A0 0008a001
	asreq    r0, r0, #0x10            ; 022659A4 4008a001
	popeq    {r3, pc}                 ; 022659A8 0880bd08
	sub      r1, r3, #1               ; 022659AC 011043e2
	lsl      r1, r1, #0x10            ; 022659B0 0118a0e1
	lsr      r3, r1, #0x10            ; 022659B4 2138a0e1
.loc_022659B8:
	add      r1, r2, #1               ; 022659B8 011082e2
	lsl      r1, r1, #0x10            ; 022659BC 0118a0e1
	lsl      r0, r0, #0xf             ; 022659C0 8007a0e1
	asr      r2, r1, #0x10            ; 022659C4 4128a0e1
	cmp      r2, #0x10                ; 022659C8 100052e3
	lsr      r0, r0, #0x10            ; 022659CC 2008a0e1
	blt      .loc_02265990            ; 022659D0 eeffffba
	mov      r0, #0                   ; 022659D4 0000a0e3
	pop      {r3, pc}                 ; 022659D8 0880bde8
	.word    0x022759C0          ; 022659DC
	.word    0x00010DCD          ; 022659E0


Format_022659E4::
; General logic (not yet identified)
; arm at 0x022659E4, 0xBC bytes, class: format
; calls: Format_02265AC4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 022659E4 70402de9
	ldr      r0, [pc, #0x98]          ; 022659E8 98009fe5
	ldrh     r1, [r0, #8]             ; 022659EC b810d0e1
	cmp      r1, #0                   ; 022659F0 000051e3
	movne    r0, #0                   ; 022659F4 0000a013
	popne    {r4, r5, r6, pc}         ; 022659F8 7080bd18
	ldr      r1, [r0, #0x38]          ; 022659FC 381090e5
	ldr      r4, [pc, #0x80]          ; 02265A00 80409fe5
	cmp      r1, #0                   ; 02265A04 000051e3
	; func pointer
	ldreq    r1, [pc, #0x7c]          ; 02265A08 7c109f05
	mov      r6, #0                   ; 02265A0C 0060a0e3
	streq    r1, [r0, #0x38]          ; 02265A10 38108005
	str      r6, [r4, #0x10]          ; 02265A14 106084e5
	str      r6, [r4, #0x18]          ; 02265A18 186084e5
	str      r6, [r4, #0x40]          ; 02265A1C 406084e5
	strh     r6, [r4]                 ; 02265A20 b060c4e1
	mov      r5, #1                   ; 02265A24 0150a0e3
	strh     r5, [r4, #0xa]           ; 02265A28 ba50c4e1
	ldr      r3, [pc, #0x5c]          ; 02265A2C 5c309fe5
	str      r6, [r4, #0x44]          ; 02265A30 446084e5
	str      r6, [r3]                 ; 02265A34 006083e5
	ldr      r0, [pc, #0x54]          ; 02265A38 54009fe5
	mov      r1, r6                   ; 02265A3C 0610a0e1
	mov      r2, #0x400               ; 02265A40 012ba0e3
	strh     r6, [r3, #4]             ; 02265A44 b460c3e1
	bl       MiCpuFill8               ; 02265A48 4e89f6eb
	ldr      r0, [pc, #0x44]          ; 02265A4C 44009fe5
	mov      r1, r6                   ; 02265A50 0610a0e1
	mov      r2, #0xc0                ; 02265A54 c020a0e3
	bl       MiCpuFill8               ; 02265A58 4a89f6eb
	ldr      r0, [pc, #0x38]          ; 02265A5C 38009fe5
	mov      r1, r6                   ; 02265A60 0610a0e1
	mov      r2, #0x18                ; 02265A64 1820a0e3
	bl       MiCpuFill8               ; 02265A68 4689f6eb
	str      r6, [r4, #0x14]          ; 02265A6C 146084e5
	bl       Format_02265AC4          ; 02265A70 130000eb
	cmp      r0, #0                   ; 02265A74 000050e3
	moveq    r0, r6                   ; 02265A78 0600a001
	movne    r0, r5                   ; 02265A7C 0500a011
	strhne   r5, [r4, #8]             ; 02265A80 b850c411
	pop      {r4, r5, r6, pc}         ; 02265A84 7080bde8
	.word    0x022759C0          ; 02265A88
	; func pointer -> Format_02265AA0
	.word    0x02265AA0          ; 02265A8C
	.word    0x02275A60          ; 02265A90
	.word    0x02275F60          ; 02265A94
	.word    0x02275B00          ; 02265A98
	.word    0x02275A34          ; 02265A9C


Format_02265AA0::
; General logic (not yet identified)
; arm at 0x02265AA0, 0x24 bytes, class: format
; calls: Format_022641C4, WhLogStateTransition
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02265AA0 08402de9
	ldrh     r0, [r0, #2]             ; 02265AA4 b200d0e1
	cmp      r0, #8                   ; 02265AA8 080050e3
	popne    {r3, pc}                 ; 02265AAC 0880bd18
	mov      r0, #8                   ; 02265AB0 0800a0e3
	bl       Format_022641C4          ; 02265AB4 c2f9ffeb
	mov      r0, #0xa                 ; 02265AB8 0a00a0e3
	bl       WhLogStateTransition     ; 02265ABC a0f9ffeb
	pop      {r3, pc}                 ; 02265AC0 0880bde8


Format_02265AC4::
; General logic (not yet identified)
; arm at 0x02265AC4, 0x44 bytes, class: format
; calls: WhLogStateTransition, Format_022641C4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02265AC4 08402de9
	mov      r0, #3                   ; 02265AC8 0300a0e3
	bl       WhLogStateTransition     ; 02265ACC 9cf9ffeb
	ldr      r0, [pc, #0x28]          ; 02265AD0 28009fe5
	; func pointer
	ldr      r1, [pc, #0x28]          ; 02265AD4 28109fe5
	mov      r2, #2                   ; 02265AD8 0220a0e3
	bl       Thunk_02012594           ; 02265ADC acb2f6eb
	cmp      r0, #2                   ; 02265AE0 020050e3
	moveq    r0, #1                   ; 02265AE4 0100a003
	popeq    {r3, pc}                 ; 02265AE8 0880bd08
	bl       Format_022641C4          ; 02265AEC b4f9ffeb
	mov      r0, #0xa                 ; 02265AF0 0a00a0e3
	bl       WhLogStateTransition     ; 02265AF4 92f9ffeb
	mov      r0, #0                   ; 02265AF8 0000a0e3
	pop      {r3, pc}                 ; 02265AFC 0880bde8
	.word    0x022773A0          ; 02265B00
	; func pointer -> Format_02265B08
	.word    0x02265B08          ; 02265B04


Format_02265B08::
; General logic (not yet identified)
; arm at 0x02265B08, 0x54 bytes, class: format
; calls: Format_022641C4, WhLogStateTransition
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02265B08 08402de9
	ldrh     r0, [r0, #2]             ; 02265B0C b200d0e1
	cmp      r0, #0                   ; 02265B10 000050e3
	beq      .loc_02265B28            ; 02265B14 0300000a
	bl       Format_022641C4          ; 02265B18 a9f9ffeb
	mov      r0, #0xa                 ; 02265B1C 0a00a0e3
	bl       WhLogStateTransition     ; 02265B20 87f9ffeb
	pop      {r3, pc}                 ; 02265B24 0880bde8
.loc_02265B28:
	ldr      r0, [pc, #0x28]          ; 02265B28 28009fe5
	ldr      r0, [r0, #0x38]          ; 02265B2C 380090e5
	bl       Sub_02011D08             ; 02265B30 74b0f6eb
	cmp      r0, #0                   ; 02265B34 000050e3
	beq      .loc_02265B4C            ; 02265B38 0300000a
	bl       Format_022641C4          ; 02265B3C a0f9ffeb
	mov      r0, #0xa                 ; 02265B40 0a00a0e3
	bl       WhLogStateTransition     ; 02265B44 7ef9ffeb
	pop      {r3, pc}                 ; 02265B48 0880bde8
.loc_02265B4C:
	mov      r0, #1                   ; 02265B4C 0100a0e3
	bl       WhLogStateTransition     ; 02265B50 7bf9ffeb
	pop      {r3, pc}                 ; 02265B54 0880bde8
	.word    0x022759C0          ; 02265B58


WhSetupConnectionA::
; References strings: "recv buffer size = %d\n" | "send buffer size = %d\n" | "unknown connect mode %d\n"
; arm at 0x02265B5C, 0x104 bytes, class: format
; calls: WhLogStateTransition, WhSub_022641E0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02265B5C f0412de9
	ldr      r8, [pc, #0xe4]          ; 02265B60 e4809fe5
	mov      r6, r0                   ; 02265B64 0060a0e1
	ldr      r0, [r8, #0x4c]          ; 02265B68 4c0098e5
	mov      r5, r1                   ; 02265B6C 0150a0e1
	mov      r4, r2                   ; 02265B70 0240a0e1
	cmp      r0, #1                   ; 02265B74 010050e3
	beq      .loc_02265B80            ; 02265B78 0000000a
	bl       CacheMpu_020076A4        ; 02265B7C c886f6eb
.loc_02265B80:
	mov      r1, #0x140               ; 02265B80 051da0e3
	str      r1, [r8, #0x10]          ; 02265B84 101088e5
	mov      r0, #0x120               ; 02265B88 120ea0e3
	str      r0, [r8, #0x18]          ; 02265B8C 180088e5
	ldr      r2, [r8, #0x24]          ; 02265B90 242098e5
	cmp      r2, #0                   ; 02265B94 000052e3
	beq      .loc_02265BA4            ; 02265B98 0100000a
	; string "recv buffer size = %d\n"
	ldr      r0, [pc, #0xac]          ; 02265B9C ac009fe5
	blx      r2                       ; 02265BA0 32ff2fe1
.loc_02265BA4:
	ldr      r2, [r8, #0x24]          ; 02265BA4 242098e5
	cmp      r2, #0                   ; 02265BA8 000052e3
	beq      .loc_02265BBC            ; 02265BAC 0200000a
	ldr      r1, [r8, #0x18]          ; 02265BB0 181098e5
	; string "send buffer size = %d\n"
	ldr      r0, [pc, #0x98]          ; 02265BB4 98009fe5
	blx      r2                       ; 02265BB8 32ff2fe1
.loc_02265BBC:
	mov      r0, #3                   ; 02265BBC 0300a0e3
	str      r6, [r8, #0x34]          ; 02265BC0 346088e5
	bl       WhLogStateTransition     ; 02265BC4 5ef9ffeb
	ldr      r7, [pc, #0x88]          ; 02265BC8 88709fe5
	strh     r5, [r7, #0xc]           ; 02265BCC bc50c7e1
	strh     r4, [r7, #0x32]          ; 02265BD0 b243c7e1
	bl       Sub_02012154             ; 02265BD4 5eb1f6eb
	strh     r0, [r7, #0x18]          ; 02265BD8 b801c7e1
	mov      r0, #0x104               ; 02265BDC 410fa0e3
	strh     r0, [r7, #0x34]          ; 02265BE0 b403c7e1
	mov      r0, #0x80                ; 02265BE4 8000a0e3
	strh     r0, [r7, #0x36]          ; 02265BE8 b603c7e1
	mov      r1, #1                   ; 02265BEC 0110a0e3
	strh     r1, [r7, #0x10]          ; 02265BF0 b011c7e1
	mov      r0, #0                   ; 02265BF4 0000a0e3
	strh     r0, [r7, #0x16]          ; 02265BF8 b601c7e1
	strh     r0, [r7, #0x12]          ; 02265BFC b201c7e1
	strh     r1, [r7, #0xe]           ; 02265C00 be10c7e1
	cmp      r6, #2                   ; 02265C04 020056e3
	movne    r1, r0                   ; 02265C08 0010a011
	ldr      r0, [pc, #0x44]          ; 02265C0C 44009fe5
	cmp      r6, #0                   ; 02265C10 000056e3
	cmpne    r6, #2                   ; 02265C14 02005613
	strh     r1, [r0, #0x14]          ; 02265C18 b411c0e1
	cmpne    r6, #4                   ; 02265C1C 04005613
	bne      .loc_02265C2C            ; 02265C20 0100001a
	bl       WhSub_022641E0           ; 02265C24 6df9ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02265C28 f081bde8
.loc_02265C2C:
	ldr      r2, [r8, #0x24]          ; 02265C2C 242098e5
	cmp      r2, #0                   ; 02265C30 000052e3
	beq      .loc_02265C44            ; 02265C34 0200000a
	; string "unknown connect mode %d\n"
	ldr      r0, [pc, #0x1c]          ; 02265C38 1c009fe5
	mov      r1, r6                   ; 02265C3C 0610a0e1
	blx      r2                       ; 02265C40 32ff2fe1
.loc_02265C44:
	mov      r0, #0                   ; 02265C44 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02265C48 f081bde8
	.word    0x022759C0          ; 02265C4C
	; ptr to string "recv buffer size = %d\n"
	.word    0x0227562C          ; 02265C50
	; ptr to string "send buffer size = %d\n"
	.word    0x02275644          ; 02265C54
	.word    0x02275A60          ; 02265C58
	; ptr to string "unknown connect mode %d\n"
	.word    0x0227565C          ; 02265C5C


WhSetupConnectionB::
; References strings: "recv buffer size = %d\n" | "send buffer size = %d\n" | "unknown connect mode %d\n"
; arm at 0x02265C60, 0xDC bytes, class: format
; calls: WhLogStateTransition, WhSub_02264DE0, WHStateInStartChild
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02265C60 70402de9
	ldr      r6, [pc, #0xbc]          ; 02265C64 bc609fe5
	mov      r5, r0                   ; 02265C68 0050a0e1
	ldr      r0, [r6, #0x4c]          ; 02265C6C 4c0096e5
	mov      r4, r1                   ; 02265C70 0140a0e1
	cmp      r0, #1                   ; 02265C74 010050e3
	beq      .loc_02265C80            ; 02265C78 0000000a
	bl       CacheMpu_020076A4        ; 02265C7C 8886f6eb
.loc_02265C80:
	mov      r1, #0x280               ; 02265C80 0a1da0e3
	str      r1, [r6, #0x10]          ; 02265C84 101086e5
	mov      r0, #0xa0                ; 02265C88 a000a0e3
	str      r0, [r6, #0x18]          ; 02265C8C 180086e5
	ldr      r2, [r6, #0x24]          ; 02265C90 242096e5
	cmp      r2, #0                   ; 02265C94 000052e3
	beq      .loc_02265CA4            ; 02265C98 0100000a
	; string "recv buffer size = %d\n"
	ldr      r0, [pc, #0x88]          ; 02265C9C 88009fe5
	blx      r2                       ; 02265CA0 32ff2fe1
.loc_02265CA4:
	ldr      r2, [r6, #0x24]          ; 02265CA4 242096e5
	cmp      r2, #0                   ; 02265CA8 000052e3
	beq      .loc_02265CBC            ; 02265CAC 0200000a
	ldr      r1, [r6, #0x18]          ; 02265CB0 181096e5
	; string "send buffer size = %d\n"
	ldr      r0, [pc, #0x74]          ; 02265CB4 74009fe5
	blx      r2                       ; 02265CB8 32ff2fe1
.loc_02265CBC:
	mov      r0, #3                   ; 02265CBC 0300a0e3
	str      r5, [r6, #0x34]          ; 02265CC0 345086e5
	bl       WhLogStateTransition     ; 02265CC4 1ef9ffeb
	cmp      r5, #1                   ; 02265CC8 010055e3
	cmpne    r5, #3                   ; 02265CCC 03005513
	beq      .loc_02265CDC            ; 02265CD0 0100000a
	cmp      r5, #5                   ; 02265CD4 050055e3
	bne      .loc_02265D08            ; 02265CD8 0a00001a
.loc_02265CDC:
	ldr      r1, [pc, #0x50]          ; 02265CDC 50109fe5
	mov      r0, r4                   ; 02265CE0 0400a0e1
	mov      r2, #0xc0                ; 02265CE4 c020a0e3
	bl       MiCpuCopy8               ; 02265CE8 0489f6eb
	ldr      r0, [r6, #0x1c]          ; 02265CEC 1c0096e5
	cmp      r0, #0                   ; 02265CF0 000050e3
	beq      .loc_02265D00            ; 02265CF4 0100000a
	bl       WhSub_02264DE0           ; 02265CF8 38fcffeb
	pop      {r4, r5, r6, pc}         ; 02265CFC 7080bde8
.loc_02265D00:
	bl       WHStateInStartChild      ; 02265D00 65fcffeb
	pop      {r4, r5, r6, pc}         ; 02265D04 7080bde8
.loc_02265D08:
	ldr      r2, [r6, #0x24]          ; 02265D08 242096e5
	cmp      r2, #0                   ; 02265D0C 000052e3
	beq      .loc_02265D20            ; 02265D10 0200000a
	; string "unknown connect mode %d\n"
	ldr      r0, [pc, #0x1c]          ; 02265D14 1c009fe5
	mov      r1, r5                   ; 02265D18 0510a0e1
	blx      r2                       ; 02265D1C 32ff2fe1
.loc_02265D20:
	mov      r0, #0                   ; 02265D20 0000a0e3
	pop      {r4, r5, r6, pc}         ; 02265D24 7080bde8
	.word    0x022759C0          ; 02265D28
	; ptr to string "recv buffer size = %d\n"
	.word    0x02275678          ; 02265D2C
	; ptr to string "send buffer size = %d\n"
	.word    0x02275690          ; 02265D30
	.word    0x02275B00          ; 02265D34
	; ptr to string "unknown connect mode %d\n"
	.word    0x022756A8          ; 02265D38


WhCheckInitialized::
; References strings: "WM not Initialized\n"
; arm at 0x02265D3C, 0x50 bytes, class: format
; calls: WhLogStateTransition
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02265D3C 10402de9
	ldr      r4, [pc, #0x38]          ; 02265D40 38409fe5
	; func pointer
	ldr      r1, [pc, #0x38]          ; 02265D44 38109fe5
	str      r0, [r4, #0x40]          ; 02265D48 400084e5
	mov      r0, #0xe                 ; 02265D4C 0e00a0e3
	mov      r2, #0                   ; 02265D50 0020a0e3
	bl       Sub_02011D4C             ; 02265D54 fcaff6eb
	cmp      r0, #0                   ; 02265D58 000050e3
	popeq    {r4, pc}                 ; 02265D5C 1080bd08
	mov      r0, #9                   ; 02265D60 0900a0e3
	bl       WhLogStateTransition     ; 02265D64 f6f8ffeb
	ldr      r1, [r4, #0x24]          ; 02265D68 241094e5
	cmp      r1, #0                   ; 02265D6C 000051e3
	popeq    {r4, pc}                 ; 02265D70 1080bd08
	; string "WM not Initialized\n"
	ldr      r0, [pc, #0xc]           ; 02265D74 0c009fe5
	blx      r1                       ; 02265D78 31ff2fe1
	pop      {r4, pc}                 ; 02265D7C 1080bde8
	.word    0x022759C0          ; 02265D80
	; func pointer -> Sub_02265574
	.word    0x02265574          ; 02265D84
	; ptr to string "WM not Initialized\n"
	.word    0x022756C4          ; 02265D88


Thunk_02265D8C::
; Thunk/veneer: forwards control to another routine
; arm at 0x02265D8C, 0xC bytes, class: format
; called from 6 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02265D8C 00c09fe5
	bx       ip                       ; 02265D90 1cff2fe1
	; func pointer -> Format_02265478
	.word    0x02265478          ; 02265D94


Format_02265D98::
; General logic (not yet identified)
; arm at 0x02265D98, 0x48 bytes, class: format
; calls: Format_022641C4, Format_022653FC, WhLogStateTransition
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 02265D98 08402de9
	ldr      r0, [pc, #0x34]          ; 02265D9C 34009fe5
	ldr      r0, [r0, #0x4c]          ; 02265DA0 4c0090e5
	cmp      r0, #5                   ; 02265DA4 050050e3
	bne      .loc_02265DC0            ; 02265DA8 0400001a
	ldr      r0, [pc, #0x28]          ; 02265DAC 28009fe5
	bl       Sub_02013428             ; 02265DB0 9cb5f6eb
	cmp      r0, #0                   ; 02265DB4 000050e3
	beq      .loc_02265DC0            ; 02265DB8 0000000a
	bl       Format_022641C4          ; 02265DBC 00f9ffeb
.loc_02265DC0:
	bl       Format_022653FC          ; 02265DC0 8dfdffeb
	cmp      r0, #0                   ; 02265DC4 000050e3
	popne    {r3, pc}                 ; 02265DC8 0880bd18
	mov      r0, #0xa                 ; 02265DCC 0a00a0e3
	bl       WhLogStateTransition     ; 02265DD0 dbf8ffeb
	pop      {r3, pc}                 ; 02265DD4 0880bde8
	.word    0x022759C0          ; 02265DD8
	.word    0x02276B80          ; 02265DDC


WHFinalize::
; References strings: "already WH_SYSSTATE_IDLE\n" | "WH_Finalize, state = %d\n"
; arm at 0x02265DE0, 0x144 bytes, class: format
; calls: Format_02264CF4, Format_02265D98, WhLogStateTransition, WhSub_022652E0, WhSub_02265338, WHStateInEndParentMP, WhSub_02264788
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 02265DE0 08402de9
	ldr      r0, [pc, #0x128]         ; 02265DE4 28019fe5
	ldr      r1, [r0, #0x4c]          ; 02265DE8 4c1090e5
	cmp      r1, #1                   ; 02265DEC 010051e3
	bne      .loc_02265E0C            ; 02265DF0 0500001a
	ldr      r1, [r0, #0x24]          ; 02265DF4 241090e5
	cmp      r1, #0                   ; 02265DF8 000051e3
	popeq    {r3, pc}                 ; 02265DFC 0880bd08
	; string "already WH_SYSSTATE_IDLE\n"
	ldr      r0, [pc, #0x110]         ; 02265E00 10019fe5
	blx      r1                       ; 02265E04 31ff2fe1
	pop      {r3, pc}                 ; 02265E08 0880bde8
.loc_02265E0C:
	ldr      r2, [r0, #0x24]          ; 02265E0C 242090e5
	cmp      r2, #0                   ; 02265E10 000052e3
	beq      .loc_02265E20            ; 02265E14 0100000a
	; string "WH_Finalize, state = %d\n"
	ldr      r0, [pc, #0xfc]          ; 02265E18 fc009fe5
	blx      r2                       ; 02265E1C 32ff2fe1
.loc_02265E20:
	ldr      r0, [pc, #0xec]          ; 02265E20 ec009fe5
	ldr      r0, [r0, #0x4c]          ; 02265E24 4c0090e5
	cmp      r0, #2                   ; 02265E28 020050e3
	bne      .loc_02265E44            ; 02265E2C 0400001a
	bl       Format_02264CF4          ; 02265E30 affbffeb
	cmp      r0, #0                   ; 02265E34 000050e3
	popne    {r3, pc}                 ; 02265E38 0880bd18
	bl       Format_02265D98          ; 02265E3C d5ffffeb
	pop      {r3, pc}                 ; 02265E40 0880bde8
.loc_02265E44:
	cmp      r0, #6                   ; 02265E44 060050e3
	cmpne    r0, #5                   ; 02265E48 05005013
	cmpne    r0, #4                   ; 02265E4C 04005013
	mov      r0, #3                   ; 02265E50 0300a0e3
	beq      .loc_02265E64            ; 02265E54 0200000a
	bl       WhLogStateTransition     ; 02265E58 b9f8ffeb
	bl       Format_02265D98          ; 02265E5C cdffffeb
	pop      {r3, pc}                 ; 02265E60 0880bde8
.loc_02265E64:
	bl       WhLogStateTransition     ; 02265E64 b6f8ffeb
	ldr      r0, [pc, #0xa4]          ; 02265E68 a4009fe5
	ldr      r0, [r0, #0x34]          ; 02265E6C 340090e5
	cmp      r0, #5                   ; 02265E70 050050e3
	addls    pc, pc, r0, lsl #2       ; 02265E74 00f18f90
	pop      {r3, pc}                 ; 02265E78 0880bde8
.loc_02265E7C:
	b        .loc_02265F00            ; 02265E7C 1f0000ea
.loc_02265E80:
	b        .loc_02265EC0            ; 02265E80 0e0000ea
.loc_02265E84:
	b        .loc_02265ED4            ; 02265E84 120000ea
.loc_02265E88:
	b        .loc_02265E94            ; 02265E88 010000ea
.loc_02265E8C:
	b        .loc_02265EE8            ; 02265E8C 150000ea
.loc_02265E90:
	b        .loc_02265EA8            ; 02265E90 040000ea
.loc_02265E94:
	bl       WhSub_022652E0           ; 02265E94 11fdffeb
	cmp      r0, #0                   ; 02265E98 000050e3
	popne    {r3, pc}                 ; 02265E9C 0880bd18
	bl       Format_02265D98          ; 02265EA0 bcffffeb
	pop      {r3, pc}                 ; 02265EA4 0880bde8
.loc_02265EA8:
	ldr      r0, [pc, #0x70]          ; 02265EA8 70009fe5
	bl       Sub_02013428             ; 02265EAC 5db5f6eb
	cmp      r0, #0                   ; 02265EB0 000050e3
	beq      .loc_02265EC0            ; 02265EB4 0100000a
	bl       Format_02265D98          ; 02265EB8 b6ffffeb
	pop      {r3, pc}                 ; 02265EBC 0880bde8
.loc_02265EC0:
	bl       WhSub_02265338           ; 02265EC0 1cfdffeb
	cmp      r0, #0                   ; 02265EC4 000050e3
	popne    {r3, pc}                 ; 02265EC8 0880bd18
	bl       Format_02265D98          ; 02265ECC b1ffffeb
	pop      {r3, pc}                 ; 02265ED0 0880bde8
.loc_02265ED4:
	bl       WHStateInEndParentMP     ; 02265ED4 12faffeb
	cmp      r0, #0                   ; 02265ED8 000050e3
	popne    {r3, pc}                 ; 02265EDC 0880bd18
	bl       Format_02265D98          ; 02265EE0 acffffeb
	pop      {r3, pc}                 ; 02265EE4 0880bde8
.loc_02265EE8:
	ldr      r0, [pc, #0x30]          ; 02265EE8 30009fe5
	bl       Sub_02013428             ; 02265EEC 4db5f6eb
	cmp      r0, #0                   ; 02265EF0 000050e3
	beq      .loc_02265F00            ; 02265EF4 0100000a
	bl       Format_02265D98          ; 02265EF8 a6ffffeb
	pop      {r3, pc}                 ; 02265EFC 0880bde8
.loc_02265F00:
	bl       WhSub_02264788           ; 02265F00 20faffeb
	cmp      r0, #0                   ; 02265F04 000050e3
	popne    {r3, pc}                 ; 02265F08 0880bd18
	bl       Format_02265D98          ; 02265F0C a1ffffeb
	pop      {r3, pc}                 ; 02265F10 0880bde8
	.word    0x022759C0          ; 02265F14
	; ptr to string "already WH_SYSSTATE_IDLE\n"
	.word    0x022756D8          ; 02265F18
	; ptr to string "WH_Finalize, state = %d\n"
	.word    0x022756F4          ; 02265F1C
	.word    0x02276B80          ; 02265F20


NetSub_02265F24::
; General logic (not yet identified)
; arm at 0x02265F24, 0x58 bytes, class: format
; calls: WhLogStateTransition
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02265F24 08402de9
	ldr      r0, [pc, #0x44]          ; 02265F28 44009fe5
	ldr      r0, [r0, #0x4c]          ; 02265F2C 4c0090e5
	cmp      r0, #1                   ; 02265F30 010050e3
	beq      .loc_02265F3C            ; 02265F34 0000000a
	bl       CacheMpu_020076A4        ; 02265F38 d985f6eb
.loc_02265F3C:
	mov      r0, #3                   ; 02265F3C 0300a0e3
	bl       WhLogStateTransition     ; 02265F40 7ff8ffeb
	; func pointer
	ldr      r0, [pc, #0x2c]          ; 02265F44 2c009fe5
	bl       Sub_02012648             ; 02265F48 beb1f6eb
	cmp      r0, #2                   ; 02265F4C 020050e3
	ldreq    r0, [pc, #0x1c]          ; 02265F50 1c009f05
	moveq    r1, #0                   ; 02265F54 0010a003
	strheq   r1, [r0, #8]             ; 02265F58 b810c001
	moveq    r0, #1                   ; 02265F5C 0100a003
	popeq    {r3, pc}                 ; 02265F60 0880bd08
	mov      r0, #9                   ; 02265F64 0900a0e3
	bl       WhLogStateTransition     ; 02265F68 75f8ffeb
	mov      r0, #0                   ; 02265F6C 0000a0e3
	pop      {r3, pc}                 ; 02265F70 0880bde8
	.word    0x022759C0          ; 02265F74
	; func pointer -> Format_022655E0
	.word    0x022655E0          ; 02265F78


Sub_02265F7C::
; General logic (not yet identified)
; arm at 0x02265F7C, 0x68 bytes
; calls: Sub_02267070
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02265F7C 38402de9
	; func pointer
	ldr      r0, [pc, #0x50]          ; 02265F80 50009fe5
	; func pointer
	ldr      r1, [pc, #0x50]          ; 02265F84 50109fe5
	mov      r2, #0x200               ; 02265F88 022ca0e3
	bl       CacheMpu_02079040        ; 02265F8C 2b4cf8eb
	mov      r5, r0                   ; 02265F90 0050a0e1
	ldr      r2, [r5, #0x14]          ; 02265F94 142095e5
	ldr      r1, [pc, #0x40]          ; 02265F98 40109fe5
	mov      r0, #0x40000             ; 02265F9C 0107a0e3
	str      r2, [r1]                 ; 02265FA0 002081e5
	mov      r1, #0x20                ; 02265FA4 2010a0e3
	bl       Sub_02267070             ; 02265FA8 300400eb
	str      r0, [r5, #0x24]          ; 02265FAC 240085e5
	mov      r4, #0                   ; 02265FB0 0040a0e3
	str      r4, [r5, #0x1c]          ; 02265FB4 1c4085e5
	bl       MusicGetCurrent          ; 02265FB8 5698f8eb
	str      r0, [r5, #0x34]          ; 02265FBC 340085e5
	bl       Sub_0208C0BC             ; 02265FC0 3d98f8eb
	sub      r0, r4, #1               ; 02265FC4 010044e2
	bl       SoundEffectStop          ; 02265FC8 c398f8eb
	mov      r0, #0x1e                ; 02265FCC 1e00a0e3
	str      r0, [r5, #0x20]          ; 02265FD0 200085e5
	pop      {r3, r4, r5, pc}         ; 02265FD4 3880bde8
	; func pointer -> Display_02266000
	.word    0x02266000          ; 02265FD8
	; func pointer -> Sub_022660F4
	.word    0x022660F4          ; 02265FDC
	.word    0x022782A0          ; 02265FE0


Sub_02265FE4::
; Leaf function (calls nothing)
; arm at 0x02265FE4, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02265FE4 10009fe5
	ldr      r0, [r0]                 ; 02265FE8 000090e5
	cmp      r0, #0                   ; 02265FEC 000050e3
	moveq    r0, #1                   ; 02265FF0 0100a003
	movne    r0, #0                   ; 02265FF4 0000a013
	bx       lr                       ; 02265FF8 1eff2fe1
	.word    0x022782A0          ; 02265FFC

