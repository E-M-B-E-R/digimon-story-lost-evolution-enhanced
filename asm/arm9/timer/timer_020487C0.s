; timer/timer_020487C0.s  0x020487C0-0x02049D8C  (timer)
; Hardware timers. Categories are heuristic.

	.text


Timer_020487C0::
; General logic (not yet identified)
; arm at 0x020487C0, 0x74 bytes, class: timer
; calls: Timer_020358B4, ArrayGetCount, Sub_02033C24
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020487C0 f8402de9
	sub      sp, sp, #0x10            ; 020487C4 10d04de2
	add      r5, sp, #0               ; 020487C8 00508de2
	mov      r6, #0                   ; 020487CC 0060a0e3
	mov      r7, r0                   ; 020487D0 0070a0e1
	str      r6, [r5]                 ; 020487D4 006085e5
	str      r6, [r5, #4]             ; 020487D8 046085e5
	str      r6, [r5, #8]             ; 020487DC 086085e5
	str      r6, [r5, #0xc]           ; 020487E0 0c6085e5
	ldr      r0, [r7, #0x58]          ; 020487E4 580097e5
	str      r0, [sp]                 ; 020487E8 00008de5
	str      r2, [sp, #4]             ; 020487EC 04208de5
	strh     r1, [sp, #8]             ; 020487F0 b810cde1
	bl       Timer_020358B4           ; 020487F4 2eb4ffeb
	str      r0, [sp, #0xc]           ; 020487F8 0c008de5
	ldr      r0, [r7, #0x60]          ; 020487FC 600097e5
	bl       ArrayGetCount            ; 02048800 faacffeb
	mov      r4, r0                   ; 02048804 0040a0e1
	ldr      r0, [r7, #0x60]          ; 02048808 600097e5
	mov      r1, r5                   ; 0204880C 0510a0e1
	bl       Sub_02033C24             ; 02048810 03adffeb
	ldr      r0, [r7, #0x60]          ; 02048814 600097e5
	bl       ArrayGetCount            ; 02048818 f4acffeb
	add      r1, r4, #1               ; 0204881C 011084e2
	cmp      r1, r0                   ; 02048820 000051e1
	moveq    r6, #1                   ; 02048824 0160a003
	mov      r0, r6                   ; 02048828 0600a0e1
	add      sp, sp, #0x10            ; 0204882C 10d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02048830 f880bde8


Timer_02048834::
; General logic (not yet identified)
; arm at 0x02048834, 0xF4 bytes, class: timer
; calls: Sub_0204618C, Sub_0204734C, Timer_020487C0, Sub_020461E4, Sub_0204619C, Sub_020461B4
; called from 8 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02048834 f8402de9
	mov      r4, r0                   ; 02048838 0040a0e1
	ldr      r0, [r4, #8]             ; 0204883C 080094e5
	mov      r6, r2                   ; 02048840 0260a0e1
	ldr      r2, [r0, #0x44]          ; 02048844 442090e5
	add      r0, r4, #0x50            ; 02048848 500084e2
	sub      r2, r6, r2               ; 0204884C 022046e0
	mov      r7, r1                   ; 02048850 0170a0e1
	mov      r5, r3                   ; 02048854 0350a0e1
	strh     r2, [sp]                 ; 02048858 b020cde1
	bl       Sub_0204618C             ; 0204885C 4af6ffeb
	cmp      r0, r6                   ; 02048860 060050e1
	bge      .loc_02048884            ; 02048864 060000aa
	mov      r0, r4                   ; 02048868 0400a0e1
	bl       Sub_0204734C             ; 0204886C b6faffeb
	cmp      r0, #0                   ; 02048870 000050e3
	moveq    r0, #0                   ; 02048874 0000a003
	movne    r0, #1                   ; 02048878 0100a013
	strne    r0, [r5]                 ; 0204887C 00008515
	pop      {r3, r4, r5, r6, r7, pc} ; 02048880 f880bde8
.loc_02048884:
	ldrh     r1, [r4, #0x64]          ; 02048884 b416d4e1
	mov      r0, r4                   ; 02048888 0400a0e1
	mov      r2, r6                   ; 0204888C 0620a0e1
	bl       Timer_020487C0           ; 02048890 caffffeb
	cmp      r0, #0                   ; 02048894 000050e3
	bne      .loc_020488B8            ; 02048898 0600001a
	mov      r0, r4                   ; 0204889C 0400a0e1
	bl       Sub_0204734C             ; 020488A0 a9faffeb
	cmp      r0, #0                   ; 020488A4 000050e3
	moveq    r0, #0                   ; 020488A8 0000a003
	movne    r0, #1                   ; 020488AC 0100a013
	strne    r0, [r5]                 ; 020488B0 00008515
	pop      {r3, r4, r5, r6, r7, pc} ; 020488B4 f880bde8
.loc_020488B8:
	ldr      r1, [r4, #8]             ; 020488B8 081094e5
	ldr      r0, [r1, #0x40]          ; 020488BC 400091e5
	cmp      r0, #2                   ; 020488C0 020050e3
	bne      .loc_020488D8            ; 020488C4 0300001a
	ldr      r2, [r1, #0x44]          ; 020488C8 442091e5
	add      r1, sp, #0               ; 020488CC 00108de2
	add      r0, r4, #0x50            ; 020488D0 500084e2
	bl       Sub_020461E4             ; 020488D4 42f6ffeb
.loc_020488D8:
	; ptr 0x0214E1F0
	ldr      r1, [pc, #0x44]          ; 020488D8 44109fe5
	add      r0, r4, #0x50            ; 020488DC 500084e2
	mov      r2, #2                   ; 020488E0 0220a0e3
	bl       Sub_020461E4             ; 020488E4 3ef6ffeb
	add      r0, r4, #0x50            ; 020488E8 500084e2
	and      r1, r7, #0xff            ; 020488EC ff1007e2
	bl       Sub_0204619C             ; 020488F0 29f6ffeb
	ldrh     r1, [r4, #0x64]          ; 020488F4 b416d4e1
	add      r0, r4, #0x50            ; 020488F8 500084e2
	add      r2, r1, #1               ; 020488FC 012081e2
	strh     r2, [r4, #0x64]          ; 02048900 b426c4e1
	bl       Sub_020461B4             ; 02048904 2af6ffeb
	ldrh     r1, [r4, #0x66]          ; 02048908 b616d4e1
	add      r0, r4, #0x50            ; 0204890C 500084e2
	bl       Sub_020461B4             ; 02048910 27f6ffeb
	mov      r0, #0                   ; 02048914 0000a0e3
	str      r0, [r5]                 ; 02048918 000085e5
	mov      r0, #1                   ; 0204891C 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02048920 f880bde8
	.word    0x0214E1F0          ; 02048924


Timer_02048928::
; General logic (not yet identified)
; arm at 0x02048928, 0x48 bytes, class: timer
; calls: ArrayGetCount, ArrayGetElement, Timer_02046B08
; called from 8 known site(s)
	.arm
	push     {r4, lr}                 ; 02048928 10402de9
	mov      r4, r0                   ; 0204892C 0040a0e1
	ldr      r0, [r4, #0x60]          ; 02048930 600094e5
	bl       ArrayGetCount            ; 02048934 adacffeb
	mov      r1, r0                   ; 02048938 0010a0e1
	ldr      r0, [r4, #0x60]          ; 0204893C 600094e5
	sub      r1, r1, #1               ; 02048940 011041e2
	bl       ArrayGetElement          ; 02048944 abacffeb
	ldm      r0, {r1, r2}             ; 02048948 060090e8
	ldr      r3, [r4, #0x50]          ; 0204894C 503094e5
	mov      r0, r4                   ; 02048950 0400a0e1
	add      r1, r3, r1               ; 02048954 011083e0
	bl       Timer_02046B08           ; 02048958 6af8ffeb
	cmp      r0, #0                   ; 0204895C 000050e3
	mov      r0, #0                   ; 02048960 0000a0e3
	strne    r0, [r4, #0x90]          ; 02048964 90008415
	movne    r0, #1                   ; 02048968 0100a013
	pop      {r4, pc}                 ; 0204896C 1080bde8


Timer_02048970::
; General logic (not yet identified)
; arm at 0x02048970, 0x68 bytes, class: timer
; calls: Timer_02048834, Sub_020461E4, Timer_02048928
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02048970 f8402de9
	mov      r5, r2                   ; 02048974 0250a0e1
	mov      r4, #0                   ; 02048978 0040a0e3
	mov      r6, r1                   ; 0204897C 0160a0e1
	add      r3, sp, #0               ; 02048980 00308de2
	mov      r1, r4                   ; 02048984 0410a0e1
	add      r2, r5, #7               ; 02048988 072085e2
	mov      r7, r0                   ; 0204898C 0070a0e1
	bl       Timer_02048834           ; 02048990 a7ffffeb
	cmp      r0, #0                   ; 02048994 000050e3
	moveq    r0, r4                   ; 02048998 0400a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 0204899C f880bd08
	ldr      r0, [sp]                 ; 020489A0 00009de5
	cmp      r0, #0                   ; 020489A4 000050e3
	movne    r0, #1                   ; 020489A8 0100a013
	popne    {r3, r4, r5, r6, r7, pc} ; 020489AC f880bd18
	mov      r1, r6                   ; 020489B0 0610a0e1
	mov      r2, r5                   ; 020489B4 0520a0e1
	add      r0, r7, #0x50            ; 020489B8 500087e2
	bl       Sub_020461E4             ; 020489BC 08f6ffeb
	mov      r0, r7                   ; 020489C0 0700a0e1
	bl       Timer_02048928           ; 020489C4 d7ffffeb
	cmp      r0, #0                   ; 020489C8 000050e3
	movne    r4, #1                   ; 020489CC 0140a013
	mov      r0, r4                   ; 020489D0 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020489D4 f880bde8


Timer_020489D8::
; General logic (not yet identified)
; arm at 0x020489D8, 0x7C bytes, class: timer
; calls: Timer_02048834, Sub_020461E4, Timer_02048928
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020489D8 78402de9
	sub      sp, sp, #4               ; 020489DC 04d04de2
	mov      r6, r0                   ; 020489E0 0060a0e1
	ldr      r2, [r6, #8]             ; 020489E4 082096e5
	mov      r4, #1                   ; 020489E8 0140a0e3
	ldr      r2, [r2, #0x44]          ; 020489EC 442092e5
	mov      r5, r1                   ; 020489F0 0150a0e1
	add      r3, sp, #0               ; 020489F4 00308de2
	mov      r1, r4                   ; 020489F8 0410a0e1
	add      r2, r2, #0x27            ; 020489FC 272082e2
	bl       Timer_02048834           ; 02048A00 8bffffeb
	cmp      r0, #0                   ; 02048A04 000050e3
	addeq    sp, sp, #4               ; 02048A08 04d08d02
	moveq    r0, #0                   ; 02048A0C 0000a003
	popeq    {r3, r4, r5, r6, pc}     ; 02048A10 7880bd08
	ldr      r0, [sp]                 ; 02048A14 00009de5
	cmp      r0, #0                   ; 02048A18 000050e3
	addne    sp, sp, #4               ; 02048A1C 04d08d12
	movne    r0, r4                   ; 02048A20 0400a011
	popne    {r3, r4, r5, r6, pc}     ; 02048A24 7880bd18
	mov      r1, r5                   ; 02048A28 0510a0e1
	add      r0, r6, #0x50            ; 02048A2C 500086e2
	mov      r2, #0x20                ; 02048A30 2020a0e3
	bl       Sub_020461E4             ; 02048A34 eaf5ffeb
	mov      r0, r6                   ; 02048A38 0600a0e1
	bl       Timer_02048928           ; 02048A3C b9ffffeb
	cmp      r0, #0                   ; 02048A40 000050e3
	moveq    r4, #0                   ; 02048A44 0040a003
	mov      r0, r4                   ; 02048A48 0400a0e1
	add      sp, sp, #4               ; 02048A4C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02048A50 7880bde8


Timer_02048A54::
; General logic (not yet identified)
; arm at 0x02048A54, 0x88 bytes, class: timer
; calls: Timer_02048834, Sub_020461E4, Timer_02048928
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02048A54 f8402de9
	mov      r4, r0                   ; 02048A58 0040a0e1
	ldr      r3, [r4, #8]             ; 02048A5C 083094e5
	mov      r7, r1                   ; 02048A60 0170a0e1
	ldr      r1, [r3, #0x44]          ; 02048A64 441093e5
	mov      r6, r2                   ; 02048A68 0260a0e1
	add      r2, r1, #0x47            ; 02048A6C 472081e2
	add      r3, sp, #0               ; 02048A70 00308de2
	mov      r1, #2                   ; 02048A74 0210a0e3
	bl       Timer_02048834           ; 02048A78 6dffffeb
	cmp      r0, #0                   ; 02048A7C 000050e3
	moveq    r0, #0                   ; 02048A80 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02048A84 f880bd08
	ldr      r0, [sp]                 ; 02048A88 00009de5
	cmp      r0, #0                   ; 02048A8C 000050e3
	movne    r0, #1                   ; 02048A90 0100a013
	popne    {r3, r4, r5, r6, r7, pc} ; 02048A94 f880bd18
	mov      r5, #0x20                ; 02048A98 2050a0e3
	mov      r1, r7                   ; 02048A9C 0710a0e1
	mov      r2, r5                   ; 02048AA0 0520a0e1
	add      r0, r4, #0x50            ; 02048AA4 500084e2
	bl       Sub_020461E4             ; 02048AA8 cdf5ffeb
	mov      r1, r6                   ; 02048AAC 0610a0e1
	mov      r2, r5                   ; 02048AB0 0520a0e1
	add      r0, r4, #0x50            ; 02048AB4 500084e2
	bl       Sub_020461E4             ; 02048AB8 c9f5ffeb
	mov      r0, r4                   ; 02048ABC 0400a0e1
	bl       Timer_02048928           ; 02048AC0 98ffffeb
	cmp      r0, #0                   ; 02048AC4 000050e3
	ldrne    r1, [r4, #0x88]          ; 02048AC8 88109415
	moveq    r0, #0                   ; 02048ACC 0000a003
	movne    r0, #1                   ; 02048AD0 0100a013
	strne    r1, [r4, #0x8c]          ; 02048AD4 8c108415
	pop      {r3, r4, r5, r6, r7, pc} ; 02048AD8 f880bde8


Timer_02048ADC::
; General logic (not yet identified)
; arm at 0x02048ADC, 0x84 bytes, class: timer
; calls: Timer_02048834, Sub_020461E4, Timer_02048928
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02048ADC f8402de9
	mov      r4, r0                   ; 02048AE0 0040a0e1
	ldr      ip, [r4, #8]             ; 02048AE4 08c094e5
	mov      r5, r3                   ; 02048AE8 0350a0e1
	ldr      ip, [ip, #0x44]          ; 02048AEC 44c09ce5
	add      lr, r5, #0x27            ; 02048AF0 27e085e2
	mov      r7, r1                   ; 02048AF4 0170a0e1
	mov      r6, r2                   ; 02048AF8 0260a0e1
	add      r3, sp, #0               ; 02048AFC 00308de2
	add      r2, lr, ip               ; 02048B00 0c208ee0
	mov      r1, #3                   ; 02048B04 0310a0e3
	bl       Timer_02048834           ; 02048B08 49ffffeb
	cmp      r0, #0                   ; 02048B0C 000050e3
	moveq    r0, #0                   ; 02048B10 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02048B14 f880bd08
	ldr      r0, [sp]                 ; 02048B18 00009de5
	cmp      r0, #0                   ; 02048B1C 000050e3
	movne    r0, #1                   ; 02048B20 0100a013
	popne    {r3, r4, r5, r6, r7, pc} ; 02048B24 f880bd18
	mov      r1, r7                   ; 02048B28 0710a0e1
	add      r0, r4, #0x50            ; 02048B2C 500084e2
	mov      r2, #0x20                ; 02048B30 2020a0e3
	bl       Sub_020461E4             ; 02048B34 aaf5ffeb
	mov      r1, r6                   ; 02048B38 0610a0e1
	mov      r2, r5                   ; 02048B3C 0520a0e1
	add      r0, r4, #0x50            ; 02048B40 500084e2
	bl       Sub_020461E4             ; 02048B44 a6f5ffeb
	mov      r0, r4                   ; 02048B48 0400a0e1
	bl       Timer_02048928           ; 02048B4C 75ffffeb
	cmp      r0, #0                   ; 02048B50 000050e3
	movne    r0, #1                   ; 02048B54 0100a013
	moveq    r0, #0                   ; 02048B58 0000a003
	pop      {r3, r4, r5, r6, r7, pc} ; 02048B5C f880bde8


Timer_02048B60::
; General logic (not yet identified)
; arm at 0x02048B60, 0x64 bytes, class: timer
; calls: Timer_02048834, Timer_02048928
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02048B60 18402de9
	sub      sp, sp, #4               ; 02048B64 04d04de2
	mov      r4, r0                   ; 02048B68 0040a0e1
	ldr      r1, [r4, #8]             ; 02048B6C 081094e5
	add      r3, sp, #0               ; 02048B70 00308de2
	ldr      r2, [r1, #0x44]          ; 02048B74 442091e5
	mov      r1, #4                   ; 02048B78 0410a0e3
	add      r2, r2, #7               ; 02048B7C 072082e2
	bl       Timer_02048834           ; 02048B80 2bffffeb
	cmp      r0, #0                   ; 02048B84 000050e3
	addeq    sp, sp, #4               ; 02048B88 04d08d02
	moveq    r0, #0                   ; 02048B8C 0000a003
	popeq    {r3, r4, pc}             ; 02048B90 1880bd08
	ldr      r0, [sp]                 ; 02048B94 00009de5
	cmp      r0, #0                   ; 02048B98 000050e3
	addne    sp, sp, #4               ; 02048B9C 04d08d12
	movne    r0, #1                   ; 02048BA0 0100a013
	popne    {r3, r4, pc}             ; 02048BA4 1880bd18
	mov      r0, r4                   ; 02048BA8 0400a0e1
	bl       Timer_02048928           ; 02048BAC 5dffffeb
	cmp      r0, #0                   ; 02048BB0 000050e3
	movne    r0, #1                   ; 02048BB4 0100a013
	moveq    r0, #0                   ; 02048BB8 0000a003
	add      sp, sp, #4               ; 02048BBC 04d08de2
	pop      {r3, r4, pc}             ; 02048BC0 1880bde8


Timer_02048BC4::
; General logic (not yet identified)
; arm at 0x02048BC4, 0x80 bytes, class: timer
; calls: Timer_02048834, Sub_020461E4, Timer_02048928
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02048BC4 78402de9
	sub      sp, sp, #4               ; 02048BC8 04d04de2
	mov      r6, r0                   ; 02048BCC 0060a0e1
	ldr      r3, [r6, #8]             ; 02048BD0 083096e5
	mov      r4, r2                   ; 02048BD4 0240a0e1
	ldr      r2, [r3, #0x44]          ; 02048BD8 442093e5
	add      ip, r4, #7               ; 02048BDC 07c084e2
	mov      r5, r1                   ; 02048BE0 0150a0e1
	add      r3, sp, #0               ; 02048BE4 00308de2
	add      r2, ip, r2               ; 02048BE8 02208ce0
	mov      r1, #5                   ; 02048BEC 0510a0e3
	bl       Timer_02048834           ; 02048BF0 0fffffeb
	cmp      r0, #0                   ; 02048BF4 000050e3
	addeq    sp, sp, #4               ; 02048BF8 04d08d02
	moveq    r0, #0                   ; 02048BFC 0000a003
	popeq    {r3, r4, r5, r6, pc}     ; 02048C00 7880bd08
	ldr      r0, [sp]                 ; 02048C04 00009de5
	cmp      r0, #0                   ; 02048C08 000050e3
	addne    sp, sp, #4               ; 02048C0C 04d08d12
	movne    r0, #1                   ; 02048C10 0100a013
	popne    {r3, r4, r5, r6, pc}     ; 02048C14 7880bd18
	mov      r1, r5                   ; 02048C18 0510a0e1
	mov      r2, r4                   ; 02048C1C 0420a0e1
	add      r0, r6, #0x50            ; 02048C20 500086e2
	bl       Sub_020461E4             ; 02048C24 6ef5ffeb
	mov      r0, r6                   ; 02048C28 0600a0e1
	bl       Timer_02048928           ; 02048C2C 3dffffeb
	cmp      r0, #0                   ; 02048C30 000050e3
	movne    r0, #1                   ; 02048C34 0100a013
	moveq    r0, #0                   ; 02048C38 0000a003
	add      sp, sp, #4               ; 02048C3C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02048C40 7880bde8


Timer_02048C44::
; General logic (not yet identified)
; arm at 0x02048C44, 0x64 bytes, class: timer
; calls: Timer_02048834, Timer_02048928
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02048C44 18402de9
	sub      sp, sp, #4               ; 02048C48 04d04de2
	mov      r4, r0                   ; 02048C4C 0040a0e1
	ldr      r1, [r4, #8]             ; 02048C50 081094e5
	add      r3, sp, #0               ; 02048C54 00308de2
	ldr      r2, [r1, #0x44]          ; 02048C58 442091e5
	mov      r1, #6                   ; 02048C5C 0610a0e3
	add      r2, r2, #7               ; 02048C60 072082e2
	bl       Timer_02048834           ; 02048C64 f2feffeb
	cmp      r0, #0                   ; 02048C68 000050e3
	addeq    sp, sp, #4               ; 02048C6C 04d08d02
	moveq    r0, #0                   ; 02048C70 0000a003
	popeq    {r3, r4, pc}             ; 02048C74 1880bd08
	ldr      r0, [sp]                 ; 02048C78 00009de5
	cmp      r0, #0                   ; 02048C7C 000050e3
	addne    sp, sp, #4               ; 02048C80 04d08d12
	movne    r0, #1                   ; 02048C84 0100a013
	popne    {r3, r4, pc}             ; 02048C88 1880bd18
	mov      r0, r4                   ; 02048C8C 0400a0e1
	bl       Timer_02048928           ; 02048C90 24ffffeb
	cmp      r0, #0                   ; 02048C94 000050e3
	movne    r0, #1                   ; 02048C98 0100a013
	moveq    r0, #0                   ; 02048C9C 0000a003
	add      sp, sp, #4               ; 02048CA0 04d08de2
	pop      {r3, r4, pc}             ; 02048CA4 1880bde8


Timer_02048CA8::
; General logic (not yet identified)
; arm at 0x02048CA8, 0x64 bytes, class: timer
; calls: Timer_02048834, Timer_02048928
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02048CA8 18402de9
	sub      sp, sp, #4               ; 02048CAC 04d04de2
	mov      r4, r0                   ; 02048CB0 0040a0e1
	ldr      r1, [r4, #8]             ; 02048CB4 081094e5
	add      r3, sp, #0               ; 02048CB8 00308de2
	ldr      r2, [r1, #0x44]          ; 02048CBC 442091e5
	mov      r1, #7                   ; 02048CC0 0710a0e3
	add      r2, r2, #7               ; 02048CC4 072082e2
	bl       Timer_02048834           ; 02048CC8 d9feffeb
	cmp      r0, #0                   ; 02048CCC 000050e3
	addeq    sp, sp, #4               ; 02048CD0 04d08d02
	moveq    r0, #0                   ; 02048CD4 0000a003
	popeq    {r3, r4, pc}             ; 02048CD8 1880bd08
	ldr      r0, [sp]                 ; 02048CDC 00009de5
	cmp      r0, #0                   ; 02048CE0 000050e3
	addne    sp, sp, #4               ; 02048CE4 04d08d12
	movne    r0, #1                   ; 02048CE8 0100a013
	popne    {r3, r4, pc}             ; 02048CEC 1880bd18
	mov      r0, r4                   ; 02048CF0 0400a0e1
	bl       Timer_02048928           ; 02048CF4 0bffffeb
	cmp      r0, #0                   ; 02048CF8 000050e3
	movne    r0, #1                   ; 02048CFC 0100a013
	moveq    r0, #0                   ; 02048D00 0000a003
	add      sp, sp, #4               ; 02048D04 04d08de2
	pop      {r3, r4, pc}             ; 02048D08 1880bde8


Timer_02048D0C::
; General logic (not yet identified)
; arm at 0x02048D0C, 0x100 bytes, class: timer
; calls: Strlen_0201C66C, Timer_02046B08, Sub_0204618C, Sub_020461E4, Sub_02046238
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02048D0C f0472de9
	mov      r5, r2                   ; 02048D10 0250a0e1
	mov      r7, r0                   ; 02048D14 0070a0e1
	mov      r6, r1                   ; 02048D18 0160a0e1
	cmp      r5, #2                   ; 02048D1C 020055e3
	blt      .loc_02048D48            ; 02048D20 080000ba
	ldr      r0, [r7, #8]             ; 02048D24 080097e5
	mov      r8, #2                   ; 02048D28 0280a0e3
	ldr      r0, [r0, #0x44]          ; 02048D2C 440090e5
	; ptr 0x0214E1F0
	ldr      r1, [pc, #0xd0]          ; 02048D30 d0109fe5
	mov      r2, r8                   ; 02048D34 0820a0e1
	add      r0, r6, r0               ; 02048D38 000086e0
	bl       Strlen_0201C66C          ; 02048D3C 4a4effeb
	cmp      r0, #0                   ; 02048D40 000050e3
	beq      .loc_02048D68            ; 02048D44 0700000a
.loc_02048D48:
	mov      r0, r7                   ; 02048D48 0700a0e1
	mov      r1, r6                   ; 02048D4C 0610a0e1
	mov      r2, r5                   ; 02048D50 0520a0e1
	bl       Timer_02046B08           ; 02048D54 6bf7ffeb
	cmp      r0, #0                   ; 02048D58 000050e3
	moveq    r0, #0                   ; 02048D5C 0000a003
	movne    r0, #1                   ; 02048D60 0100a013
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02048D64 f087bde8
.loc_02048D68:
	add      r4, r5, #2               ; 02048D68 024085e2
	add      r0, r7, #0x50            ; 02048D6C 500087e2
	bl       Sub_0204618C             ; 02048D70 05f5ffeb
	cmp      r0, r4                   ; 02048D74 040050e1
	movlt    r0, #1                   ; 02048D78 0100a0b3
	poplt    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02048D7C f087bdb8
	ldr      r0, [r7, #8]             ; 02048D80 080097e5
	ldr      sl, [r7, #0x50]          ; 02048D84 50a097e5
	ldr      r0, [r0, #0x40]          ; 02048D88 400090e5
	ldr      sb, [r7, #0x58]          ; 02048D8C 589097e5
	cmp      r0, #2                   ; 02048D90 020050e3
	bne      .loc_02048DA8            ; 02048D94 0300001a
	mov      r1, r6                   ; 02048D98 0610a0e1
	mov      r2, r8                   ; 02048D9C 0820a0e1
	add      r0, r7, #0x50            ; 02048DA0 500087e2
	bl       Sub_020461E4             ; 02048DA4 0ef5ffeb
.loc_02048DA8:
	mov      r8, #2                   ; 02048DA8 0280a0e3
	; ptr 0x0214E1F0
	ldr      r1, [pc, #0x54]          ; 02048DAC 54109fe5
	mov      r2, r8                   ; 02048DB0 0820a0e1
	add      r0, r7, #0x50            ; 02048DB4 500087e2
	bl       Sub_020461E4             ; 02048DB8 09f5ffeb
	ldr      r1, [r7, #8]             ; 02048DBC 081097e5
	add      r0, r7, #0x50            ; 02048DC0 500087e2
	ldr      r2, [r1, #0x44]          ; 02048DC4 442091e5
	add      r1, r6, r2               ; 02048DC8 021086e0
	sub      r2, r5, r2               ; 02048DCC 022045e0
	bl       Sub_020461E4             ; 02048DD0 03f5ffeb
	mov      r0, r7                   ; 02048DD4 0700a0e1
	mov      r2, r4                   ; 02048DD8 0420a0e1
	add      r1, sl, sb               ; 02048DDC 09108ae0
	bl       Timer_02046B08           ; 02048DE0 48f7ffeb
	cmp      r0, #0                   ; 02048DE4 000050e3
	moveq    r0, #0                   ; 02048DE8 0000a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02048DEC f087bd08
	mov      r2, r4                   ; 02048DF0 0420a0e1
	add      r0, r7, #0x50            ; 02048DF4 500087e2
	sub      r1, r8, #3               ; 02048DF8 031048e2
	bl       Sub_02046238             ; 02048DFC 0df5ffeb
	mov      r0, #1                   ; 02048E00 0100a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02048E04 f087bde8
	.word    0x0214E1F0          ; 02048E08


Timer_02048E0C::
; General logic (not yet identified)
; arm at 0x02048E0C, 0xA8 bytes, class: timer
; calls: Sub_0204727C, Timer_02046B08
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02048E0C 78402de9
	sub      sp, sp, #0xc             ; 02048E10 0cd04de2
	mov      r6, r0                   ; 02048E14 0060a0e1
	ldr      r0, [r6, #8]             ; 02048E18 080096e5
	mov      r5, #0                   ; 02048E1C 0050a0e3
	ldr      r0, [r0, #0x40]          ; 02048E20 400090e5
	cmp      r0, #2                   ; 02048E24 020050e3
	bne      .loc_02048E50            ; 02048E28 0800001a
	mov      r1, #5                   ; 02048E2C 0510a0e3
	add      r0, sp, #0               ; 02048E30 00008de2
	strh     r1, [sp]                 ; 02048E34 b010cde1
	ldrb     r1, [r0]                 ; 02048E38 0010d0e5
	add      r2, sp, #2               ; 02048E3C 02208de2
	ldrb     r0, [r0, #1]             ; 02048E40 0100d0e5
	strb     r1, [r2]                 ; 02048E44 0010c2e5
	add      r5, r5, #2               ; 02048E48 025085e2
	strb     r0, [r2, #1]             ; 02048E4C 0100c2e5
.loc_02048E50:
	; ptr 0x0214E1F0
	ldr      r0, [pc, #0x58]          ; 02048E50 58009fe5
	add      r4, sp, #2               ; 02048E54 02408de2
	ldrb     r1, [r0]                 ; 02048E58 0010d0e5
	ldrb     r0, [r0, #1]             ; 02048E5C 0100d0e5
	add      r2, r4, r5               ; 02048E60 052084e0
	strb     r1, [r4, r5]             ; 02048E64 0510c4e7
	strb     r0, [r2, #1]             ; 02048E68 0100c2e5
	add      r0, r5, #2               ; 02048E6C 020085e2
	mov      r1, #0x64                ; 02048E70 6410a0e3
	strb     r1, [r4, r0]             ; 02048E74 0010c4e7
	ldrh     r2, [r6, #0x66]          ; 02048E78 b626d6e1
	mov      r0, r4                   ; 02048E7C 0400a0e1
	add      r1, r5, #3               ; 02048E80 031085e2
	bl       Sub_0204727C             ; 02048E84 fcf8ffeb
	mov      r0, r6                   ; 02048E88 0600a0e1
	mov      r1, r4                   ; 02048E8C 0410a0e1
	add      r2, r5, #5               ; 02048E90 052085e2
	bl       Timer_02046B08           ; 02048E94 1bf7ffeb
	cmp      r0, #0                   ; 02048E98 000050e3
	mov      r0, #0                   ; 02048E9C 0000a0e3
	strne    r0, [r6, #0x90]          ; 02048EA0 90008615
	movne    r0, #1                   ; 02048EA4 0100a013
	add      sp, sp, #0xc             ; 02048EA8 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 02048EAC 7880bde8
	.word    0x0214E1F0          ; 02048EB0


Timer_02048EB4::
; General logic (not yet identified)
; arm at 0x02048EB4, 0xCC bytes, class: timer
; calls: Sub_0204727C, Timer_02046B08
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02048EB4 f8412de9
	sub      sp, sp, #0xc             ; 02048EB8 0cd04de2
	mov      r8, r0                   ; 02048EBC 0080a0e1
	ldr      r0, [r8, #8]             ; 02048EC0 080098e5
	mov      r7, r1                   ; 02048EC4 0170a0e1
	ldr      r0, [r0, #0x40]          ; 02048EC8 400090e5
	mov      r6, r2                   ; 02048ECC 0260a0e1
	cmp      r0, #2                   ; 02048ED0 020050e3
	mov      r5, #0                   ; 02048ED4 0050a0e3
	bne      .loc_02048F00            ; 02048ED8 0800001a
	mov      r1, #7                   ; 02048EDC 0710a0e3
	add      r0, sp, #0               ; 02048EE0 00008de2
	strh     r1, [sp]                 ; 02048EE4 b010cde1
	ldrb     r1, [r0]                 ; 02048EE8 0010d0e5
	add      r2, sp, #2               ; 02048EEC 02208de2
	ldrb     r0, [r0, #1]             ; 02048EF0 0100d0e5
	strb     r1, [r2]                 ; 02048EF4 0010c2e5
	add      r5, r5, #2               ; 02048EF8 025085e2
	strb     r0, [r2, #1]             ; 02048EFC 0100c2e5
.loc_02048F00:
	; ptr 0x0214E1F0
	ldr      r1, [pc, #0x74]          ; 02048F00 74109fe5
	add      r4, sp, #2               ; 02048F04 02408de2
	ldrb     r0, [r1]                 ; 02048F08 0000d1e5
	ldrb     r1, [r1, #1]             ; 02048F0C 0110d1e5
	add      r3, r4, r5               ; 02048F10 053084e0
	strb     r0, [r4, r5]             ; 02048F14 0500c4e7
	strb     r1, [r3, #1]             ; 02048F18 0110c3e5
	mov      r0, r4                   ; 02048F1C 0400a0e1
	mov      r2, r7                   ; 02048F20 0720a0e1
	add      r3, r5, #2               ; 02048F24 023085e2
	mov      ip, #0x65                ; 02048F28 65c0a0e3
	add      r1, r5, #3               ; 02048F2C 031085e2
	strb     ip, [r4, r3]             ; 02048F30 03c0c4e7
	bl       Sub_0204727C             ; 02048F34 d0f8ffeb
	cmp      r7, r6                   ; 02048F38 060057e1
	add      r5, r5, #5               ; 02048F3C 055085e2
	beq      .loc_02048F58            ; 02048F40 0400000a
	mov      r0, r4                   ; 02048F44 0400a0e1
	mov      r1, r5                   ; 02048F48 0510a0e1
	mov      r2, r6                   ; 02048F4C 0620a0e1
	bl       Sub_0204727C             ; 02048F50 c9f8ffeb
	add      r5, r5, #2               ; 02048F54 025085e2
.loc_02048F58:
	add      r1, sp, #2               ; 02048F58 02108de2
	mov      r0, r8                   ; 02048F5C 0800a0e1
	mov      r2, r5                   ; 02048F60 0520a0e1
	bl       Timer_02046B08           ; 02048F64 e7f6ffeb
	cmp      r0, #0                   ; 02048F68 000050e3
	moveq    r0, #0                   ; 02048F6C 0000a003
	movne    r0, #1                   ; 02048F70 0100a013
	add      sp, sp, #0xc             ; 02048F74 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02048F78 f881bde8
	.word    0x0214E1F0          ; 02048F7C


Sub_02048F80::
; Leaf function (calls nothing)
; arm at 0x02048F80, 0x14 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 02048F80 08c09fe5
	mov      r3, #0x67                ; 02048F84 6730a0e3
	strb     r3, [r1, #2]             ; 02048F88 0230c1e5
	bx       ip                       ; 02048F8C 1cff2fe1
	; func pointer -> Timer_02046B08
	.word    0x02046B08          ; 02048F90


Sub_02048F94::
; Leaf function (calls nothing)
; arm at 0x02048F94, 0x1C bytes
; called from 7 known site(s)
	.arm
	mov      r1, r0                   ; 02048F94 0010a0e1
	ldrh     r2, [r1, #4]             ; 02048F98 b420d1e1
	ldr      r0, [r1, #8]             ; 02048F9C 080091e5
	ldr      r1, [r1]                 ; 02048FA0 001091e5
	; func pointer
	ldr      ip, [pc]                 ; 02048FA4 00c09fe5
	bx       ip                       ; 02048FA8 1cff2fe1
	; func pointer -> Sub_02048FB0
	.word    0x02048FB0          ; 02048FAC


Sub_02048FB0::
; General logic (not yet identified)
; arm at 0x02048FB0, 0x88 bytes
; calls: Sub_02049704
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 02048FB0 30402de9
	sub      sp, sp, #0xc             ; 02048FB4 0cd04de2
	ldr      r3, [r0, #0x40]          ; 02048FB8 403090e5
	mov      ip, #0                   ; 02048FBC 00c0a0e3
	cmp      r3, #2                   ; 02048FC0 020053e3
	bne      .loc_02048FEC            ; 02048FC4 0800001a
	mov      r4, #3                   ; 02048FC8 0340a0e3
	add      r3, sp, #4               ; 02048FCC 04308de2
	strh     r4, [sp, #4]             ; 02048FD0 b440cde1
	ldrb     r4, [r3]                 ; 02048FD4 0040d3e5
	add      r5, sp, #6               ; 02048FD8 06508de2
	ldrb     r3, [r3, #1]             ; 02048FDC 0130d3e5
	strb     r4, [r5]                 ; 02048FE0 0040c5e5
	add      ip, ip, #2               ; 02048FE4 02c08ce2
	strb     r3, [r5, #1]             ; 02048FE8 0130c5e5
.loc_02048FEC:
	; ptr 0x0214E1F0
	ldr      r4, [pc, #0x40]          ; 02048FEC 40409fe5
	add      r3, sp, #6               ; 02048FF0 06308de2
	ldrb     lr, [r4]                 ; 02048FF4 00e0d4e5
	ldrb     r4, [r4, #1]             ; 02048FF8 0140d4e5
	add      r5, r3, ip               ; 02048FFC 0c5083e0
	strb     lr, [r3, ip]             ; 02049000 0ce0c3e7
	strb     r4, [r5, #1]             ; 02049004 0140c5e5
	add      lr, ip, #2               ; 02049008 02e08ce2
	mov      r4, #0x68                ; 0204900C 6840a0e3
	strb     r4, [r3, lr]             ; 02049010 0e40c3e7
	add      ip, ip, #3               ; 02049014 03c08ce2
	str      ip, [sp]                 ; 02049018 00c08de5
	bl       Sub_02049704             ; 0204901C b80100eb
	cmp      r0, #0                   ; 02049020 000050e3
	moveq    r0, #0                   ; 02049024 0000a003
	movne    r0, #1                   ; 02049028 0100a013
	add      sp, sp, #0xc             ; 0204902C 0cd08de2
	pop      {r4, r5, pc}             ; 02049030 3080bde8
	.word    0x0214E1F0          ; 02049034


Timer_02049038::
; General logic (not yet identified)
; arm at 0x02049038, 0x84 bytes, class: timer
; calls: Sub_0204727C, Timer_02046B08
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02049038 38402de9
	mov      r5, r0                   ; 0204903C 0050a0e1
	ldr      r0, [r5, #8]             ; 02049040 080095e5
	mov      r4, r1                   ; 02049044 0140a0e1
	ldr      r1, [r4]                 ; 02049048 001094e5
	ldr      r0, [r0, #0x44]          ; 0204904C 440090e5
	ldrh     r2, [r5, #0x66]          ; 02049050 b626d5e1
	add      r1, r1, r0               ; 02049054 001081e0
	ldr      r0, [r5, #0x50]          ; 02049058 500095e5
	add      r1, r1, #5               ; 0204905C 051081e2
	bl       Sub_0204727C             ; 02049060 85f8ffeb
	ldr      r3, [r5, #0x50]          ; 02049064 503095e5
	ldm      r4, {r1, r2}             ; 02049068 060094e8
	mov      r0, r5                   ; 0204906C 0500a0e1
	add      r1, r3, r1               ; 02049070 011083e0
	bl       Timer_02046B08           ; 02049074 a3f6ffeb
	cmp      r0, #0                   ; 02049078 000050e3
	moveq    r0, #0                   ; 0204907C 0000a003
	popeq    {r3, r4, r5, pc}         ; 02049080 3880bd08
	ldr      r0, [r5, #0x88]          ; 02049084 880095e5
	ldr      r1, [r4]                 ; 02049088 001094e5
	str      r0, [r4, #0xc]           ; 0204908C 0c0084e5
	ldr      r0, [r5, #8]             ; 02049090 080095e5
	ldr      r2, [r5, #0x50]          ; 02049094 502095e5
	ldr      r0, [r0, #0x44]          ; 02049098 440090e5
	add      r0, r1, r0               ; 0204909C 000081e0
	add      r0, r0, #2               ; 020490A0 020080e2
	ldrb     r0, [r2, r0]             ; 020490A4 0000d2e7
	cmp      r0, #2                   ; 020490A8 020050e3
	ldreq    r0, [r5, #0x88]          ; 020490AC 88009505
	streq    r0, [r5, #0x8c]          ; 020490B0 8c008505
	mov      r0, #1                   ; 020490B4 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020490B8 3880bde8


Timer_020490BC::
; General logic (not yet identified)
; arm at 0x020490BC, 0x1C bytes, class: timer
; calls: Timer_02048970, Timer_02048D0C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020490BC 08402de9
	cmp      r3, #0                   ; 020490C0 000053e3
	beq      .loc_020490D0            ; 020490C4 0100000a
	bl       Timer_02048970           ; 020490C8 28feffeb
	pop      {r3, pc}                 ; 020490CC 0880bde8
.loc_020490D0:
	bl       Timer_02048D0C           ; 020490D0 0dffffeb
	pop      {r3, pc}                 ; 020490D4 0880bde8


Sub_020490D8::
; Uses multiply instructions
; arm at 0x020490D8, 0x60 bytes
; calls: DivmodU32
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020490D8 08402de9
	ldr      r2, [r0]                 ; 020490DC 002090e5
	ldrh     r0, [r2, #4]             ; 020490E0 b400d2e1
	ldr      r2, [r2]                 ; 020490E4 002092e5
	mul      r0, r2, r0               ; 020490E8 920000e0
	bl       DivmodU32                ; 020490EC 206cffeb
	mov      r0, r1                   ; 020490F0 0100a0e1
	pop      {r3, pc}                 ; 020490F4 0880bde8
	.word    0xE5903000          ; 020490F8
	.word    0xE5912000          ; 020490FC
	.word    0xE5930000          ; 02049100
	.word    0xE5921000          ; 02049104
	.word    0xE1500001          ; 02049108
	.word    0x10400001          ; 0204910C
	.word    0x01D310B4          ; 02049110
	.word    0x01D200B4          ; 02049114
	.word    0x00410000          ; 02049118
	.word    0x01A00800          ; 0204911C
	.word    0x01A00840          ; 02049120
	.word    0xE12FFF1E          ; 02049124
	.word    0xE5900000          ; 02049128
	.word    0xE59FC000          ; 0204912C
	.word    0xE12FFF1C          ; 02049130
	; func pointer -> Sub_02046DE8
	.word    0x02046DE8          ; 02049134


Sub_02049138::
; General logic (not yet identified)
; arm at 0x02049138, 0x38 bytes
; calls: Sub_0203421C
; called from 5 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 02049138 00402de9
	sub      sp, sp, #0xa4            ; 0204913C a4d04de2
	add      r3, sp, #4               ; 02049140 04308de2
	str      r1, [sp, #4]             ; 02049144 04108de5
	strh     r2, [sp, #8]             ; 02049148 b820cde1
	str      r3, [sp]                 ; 0204914C 00308de5
	ldr      r0, [r0, #0xc]           ; 02049150 0c0090e5
	add      r1, sp, #0               ; 02049154 00108de2
	bl       Sub_0203421C             ; 02049158 2facffeb
	cmp      r0, #0                   ; 0204915C 000050e3
	ldrne    r0, [r0]                 ; 02049160 00009015
	moveq    r0, #0                   ; 02049164 0000a003
	add      sp, sp, #0xa4            ; 02049168 a4d08de2
	ldm      sp!, {pc}                ; 0204916C 0080bde8


Sub_02049170::
; General logic (not yet identified)
; arm at 0x02049170, 0x248 bytes
; calls: Thunk_020358AC, Sub_02049AC4, Sub_02035FB4, Sub_0201C62C, Sub_02034028, Sub_02035FE4, Sub_02033B54, Sub_020340A4 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 02049170 f8472de9
	sub      sp, sp, #0x1c            ; 02049174 1cd04de2
	mov      r4, r1                   ; 02049178 0140a0e1
	mov      r7, r3                   ; 0204917C 0370a0e1
	mov      sb, r0                   ; 02049180 0090a0e1
	mov      r8, r2                   ; 02049184 0280a0e1
	ldr      r6, [sp, #0x44]          ; 02049188 44609de5
	bl       Thunk_020358AC           ; 0204918C c6b1ffeb
	cmp      r7, #0                   ; 02049190 000057e3
	moveq    r7, #0x10000             ; 02049194 0178a003
	cmp      r8, #0                   ; 02049198 000058e3
	add      r1, sp, #0x10            ; 0204919C 10108de2
	add      r2, sp, #8               ; 020491A0 08208de2
	mov      r0, r4                   ; 020491A4 0400a0e1
	moveq    r8, #0x10000             ; 020491A8 0188a003
	bl       Sub_02049AC4             ; 020491AC 440200eb
	cmp      r0, #0                   ; 020491B0 000050e3
	addeq    sp, sp, #0x1c            ; 020491B4 1cd08d02
	moveq    r0, #4                   ; 020491B8 0400a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020491BC f887bd08
	mov      sl, #0x4c                ; 020491C0 4ca0a0e3
	mov      r0, sl                   ; 020491C4 0a00a0e1
	bl       Sub_02035FB4             ; 020491C8 79b3ffeb
	movs     r5, r0                   ; 020491CC 0050b0e1
	addeq    sp, sp, #0x1c            ; 020491D0 1cd08d02
	moveq    r0, #1                   ; 020491D4 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020491D8 f887bd08
	mov      r4, #0                   ; 020491DC 0040a0e3
	mov      r1, r4                   ; 020491E0 0410a0e1
	mov      r2, sl                   ; 020491E4 0a20a0e1
	bl       Sub_0201C62C             ; 020491E8 0f4dffeb
	sub      r0, r4, #1               ; 020491EC 010044e2
	str      r0, [r5]                 ; 020491F0 000085e5
	str      r7, [r5, #0x3c]          ; 020491F4 3c7085e5
	mov      sl, #4                   ; 020491F8 04a0a0e3
	mov      r7, #2                   ; 020491FC 0270a0e3
	ldr      r1, [sp, #0x40]          ; 02049200 40109de5
	str      r8, [r5, #0x38]          ; 02049204 388085e5
	; ptr 0x020490F8
	ldr      r0, [pc, #0x19c]         ; 02049208 9c019fe5
	str      r1, [r5, #0x24]          ; 0204920C 241085e5
	str      r0, [sp]                 ; 02049210 00008de5
	; func pointer
	ldr      r3, [pc, #0x194]         ; 02049214 94319fe5
	mov      r0, sl                   ; 02049218 0a00a0e1
	mov      r2, r7                   ; 0204921C 0720a0e1
	str      r4, [sp, #4]             ; 02049220 04408de5
	mov      r1, #0x20                ; 02049224 2010a0e3
	bl       Sub_02034028             ; 02049228 7eabffeb
	str      r0, [r5, #0xc]           ; 0204922C 0c0085e5
	cmp      r0, #0                   ; 02049230 000050e3
	bne      .loc_0204924C            ; 02049234 0400001a
	mov      r0, r5                   ; 02049238 0500a0e1
	bl       Sub_02035FE4             ; 0204923C 68b3ffeb
	add      sp, sp, #0x1c            ; 02049240 1cd08de2
	mov      r0, #1                   ; 02049244 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02049248 f887bde8
.loc_0204924C:
	; ptr 0x02049128
	ldr      r2, [pc, #0x160]         ; 0204924C 60219fe5
	mov      r0, sl                   ; 02049250 0a00a0e1
	mov      r1, sl                   ; 02049254 0a10a0e1
	bl       Sub_02033B54             ; 02049258 3daaffeb
	str      r0, [r5, #0x10]          ; 0204925C 100085e5
	cmp      r0, #0                   ; 02049260 000050e3
	bne      .loc_02049284            ; 02049264 0600001a
	ldr      r0, [r5, #0xc]           ; 02049268 0c0095e5
	bl       Sub_020340A4             ; 0204926C 8cabffeb
	mov      r0, r5                   ; 02049270 0500a0e1
	bl       Sub_02035FE4             ; 02049274 5ab3ffeb
	add      sp, sp, #0x1c            ; 02049278 1cd08de2
	mov      r0, #1                   ; 0204927C 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02049280 f887bde8
.loc_02049284:
	mov      r0, r7                   ; 02049284 0700a0e1
	mov      r1, r7                   ; 02049288 0710a0e1
	mov      r2, r4                   ; 0204928C 0420a0e1
	bl       Sub_02035304             ; 02049290 1bb0ffeb
	str      r0, [r5]                 ; 02049294 000085e5
	str      r6, [r5, #0x40]          ; 02049298 406085e5
	cmp      r6, #3                   ; 0204929C 030056e3
	streq    r4, [r5, #0x44]          ; 020492A0 44408505
	strne    r6, [r5, #0x44]          ; 020492A4 44608515
	ldr      r0, [r5]                 ; 020492A8 000095e5
	mvn      r4, #0                   ; 020492AC 0040e0e3
	cmp      r0, r4                   ; 020492B0 040050e1
	bne      .loc_020492DC            ; 020492B4 0800001a
	ldr      r0, [r5, #0xc]           ; 020492B8 0c0095e5
	bl       Sub_020340A4             ; 020492BC 78abffeb
	ldr      r0, [r5, #0x10]          ; 020492C0 100095e5
	bl       Sub_02033BA8             ; 020492C4 37aaffeb
	mov      r0, r5                   ; 020492C8 0500a0e1
	bl       Sub_02035FE4             ; 020492CC 44b3ffeb
	add      sp, sp, #0x1c            ; 020492D0 1cd08de2
	mov      r0, #3                   ; 020492D4 0300a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020492D8 f887bde8
.loc_020492DC:
	ldrh     r0, [sp, #8]             ; 020492DC b800dde1
	add      r1, sp, #0x14            ; 020492E0 14108de2
	mov      r7, #0                   ; 020492E4 0070a0e3
	asr      r2, r0, #8               ; 020492E8 4024a0e1
	lsl      r0, r0, #8               ; 020492EC 0004a0e1
	and      r2, r2, #0xff            ; 020492F0 ff2002e2
	and      r0, r0, #0xff00          ; 020492F4 ff0c00e2
	orr      r0, r2, r0               ; 020492F8 000082e1
	str      r7, [r1]                 ; 020492FC 007081e5
	mov      r2, #2                   ; 02049300 0220a0e3
	ldr      r3, [sp, #0x10]          ; 02049304 10309de5
	str      r7, [r1, #4]             ; 02049308 047081e5
	strb     r2, [sp, #0x15]          ; 0204930C 1520cde5
	str      r3, [sp, #0x18]          ; 02049310 18308de5
	strh     r0, [sp, #0x16]          ; 02049314 b601cde1
	cmp      r6, #3                   ; 02049318 030056e3
	beq      .loc_02049360            ; 0204931C 0f00000a
	ldr      r0, [r5]                 ; 02049320 000095e5
	mov      r2, #8                   ; 02049324 0820a0e3
	bl       Sub_02035340             ; 02049328 04b0ffeb
	cmp      r0, r4                   ; 0204932C 040050e1
	bne      .loc_02049360            ; 02049330 0a00001a
	ldr      r0, [r5]                 ; 02049334 000095e5
	bl       Sub_02035318             ; 02049338 f6afffeb
	ldr      r0, [r5, #0xc]           ; 0204933C 0c0095e5
	bl       Sub_020340A4             ; 02049340 57abffeb
	ldr      r0, [r5, #0x10]          ; 02049344 100095e5
	bl       Sub_02033BA8             ; 02049348 16aaffeb
	mov      r0, r5                   ; 0204934C 0500a0e1
	bl       Sub_02035FE4             ; 02049350 23b3ffeb
	add      sp, sp, #0x1c            ; 02049354 1cd08de2
	mov      r0, #3                   ; 02049358 0300a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0204935C f887bde8
.loc_02049360:
	mov      r0, #8                   ; 02049360 0800a0e3
	str      r0, [sp, #0xc]           ; 02049364 0c008de5
	ldr      r0, [r5]                 ; 02049368 000095e5
	add      r1, sp, #0x14            ; 0204936C 14108de2
	add      r2, sp, #0xc             ; 02049370 0c208de2
	bl       Sub_02035488             ; 02049374 43b0ffeb
	ldr      r1, [sp, #0x18]          ; 02049378 18109de5
	mov      r0, #0                   ; 0204937C 0000a0e3
	str      r1, [r5, #4]             ; 02049380 041085e5
	ldrh     r1, [sp, #0x16]          ; 02049384 b611dde1
	asr      r2, r1, #8               ; 02049388 4124a0e1
	lsl      r1, r1, #8               ; 0204938C 0114a0e1
	and      r2, r2, #0xff            ; 02049390 ff2002e2
	and      r1, r1, #0xff00          ; 02049394 ff1c01e2
	orr      r1, r2, r1               ; 02049398 011082e1
	strh     r1, [r5, #8]             ; 0204939C b810c5e1
	str      r5, [sb]                 ; 020493A0 005089e5
	add      sp, sp, #0x1c            ; 020493A4 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020493A8 f887bde8
	.word    0x020490F8          ; 020493AC
	; func pointer -> Sub_020490D8
	.word    0x020490D8          ; 020493B0
	.word    0x02049128          ; 020493B4


Sub_020493B8::
; General logic (not yet identified)
; arm at 0x020493B8, 0x44 bytes
; calls: Sub_02035318, Sub_020340A4, Sub_02033BA8, Sub_02035FE4, Thunk_020358B0
; called from 12 known site(s)
	.arm
	push     {r4, lr}                 ; 020493B8 10402de9
	mov      r4, r0                   ; 020493BC 0040a0e1
	ldr      r0, [r4, #0x1c]          ; 020493C0 1c0094e5
	cmp      r0, #0                   ; 020493C4 000050e3
	movne    r0, #1                   ; 020493C8 0100a013
	strne    r0, [r4, #0x14]          ; 020493CC 14008415
	popne    {r4, pc}                 ; 020493D0 1080bd18
	ldr      r0, [r4]                 ; 020493D4 000094e5
	bl       Sub_02035318             ; 020493D8 ceafffeb
	ldr      r0, [r4, #0xc]           ; 020493DC 0c0094e5
	bl       Sub_020340A4             ; 020493E0 2fabffeb
	ldr      r0, [r4, #0x10]          ; 020493E4 100094e5
	bl       Sub_02033BA8             ; 020493E8 eea9ffeb
	mov      r0, r4                   ; 020493EC 0400a0e1
	bl       Sub_02035FE4             ; 020493F0 fbb2ffeb
	bl       Thunk_020358B0           ; 020493F4 2db1ffeb
	pop      {r4, pc}                 ; 020493F8 1080bde8


Thunk_020493FC::
; Thunk/veneer: forwards control to another routine
; arm at 0x020493FC, 0x8 bytes
; called from 0 known site(s)
	.arm
	str      r1, [r0, #0x20]          ; 020493FC 201080e5
	bx       lr                       ; 02049400 1eff2fe1


Thunk_02049404::
; Thunk/veneer: forwards control to another routine
; arm at 0x02049404, 0x10 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 02049404 04c09fe5
	mov      r0, #0xa0                ; 02049408 a000a0e3
	bx       ip                       ; 0204940C 1cff2fe1
	; func pointer -> Sub_02035FB4
	.word    0x02035FB4          ; 02049410


Sub_02049414::
; General logic (not yet identified)
; arm at 0x02049414, 0x22C bytes
; calls: Sub_02049138, Thunk_02049404, Sub_0201C62C, Timer_020358B4, Sub_02046160, Sub_02033B54, Sub_0203413C, Sub_02035FE4 ...
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 02049414 f8472de9
	sub      sp, sp, #4               ; 02049418 04d04de2
	mov      r6, r2                   ; 0204941C 0260a0e1
	mov      r5, r3                   ; 02049420 0350a0e1
	mov      r7, r1                   ; 02049424 0170a0e1
	mov      r4, #0                   ; 02049428 0040a0e3
	mov      r1, r6                   ; 0204942C 0610a0e1
	mov      r2, r5                   ; 02049430 0520a0e1
	mov      r8, r0                   ; 02049434 0080a0e1
	str      r4, [sp]                 ; 02049438 00408de5
	bl       Sub_02049138             ; 0204943C 3dffffeb
	cmp      r0, #0                   ; 02049440 000050e3
	addne    sp, sp, #4               ; 02049444 04d08d12
	movne    r0, #5                   ; 02049448 0500a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0204944C f887bd18
	bl       Thunk_02049404           ; 02049450 ebffffeb
	str      r0, [sp]                 ; 02049454 00008de5
	cmp      r0, #0                   ; 02049458 000050e3
	beq      .loc_020495BC            ; 0204945C 5600000a
	mov      r1, r4                   ; 02049460 0410a0e1
	mov      r2, #0xa0                ; 02049464 a020a0e3
	bl       Sub_0201C62C             ; 02049468 6f4cffeb
	ldr      r0, [sp]                 ; 0204946C 00009de5
	str      r6, [r0]                 ; 02049470 006080e5
	ldr      r0, [sp]                 ; 02049474 00009de5
	strh     r5, [r0, #4]             ; 02049478 b450c0e1
	ldr      r0, [sp]                 ; 0204947C 00009de5
	str      r8, [r0, #8]             ; 02049480 088080e5
	bl       Timer_020358B4           ; 02049484 0ab1ffeb
	ldr      r1, [sp]                 ; 02049488 00109de5
	str      r0, [r1, #0x1c]          ; 0204948C 1c0081e5
	ldr      r1, [sp]                 ; 02049490 00109de5
	ldr      r0, [r1, #0x1c]          ; 02049494 1c0091e5
	str      r0, [r1, #0x88]          ; 02049498 880081e5
	ldr      r0, [sp]                 ; 0204949C 00009de5
	strh     r4, [r0, #0x64]          ; 020494A0 b446c0e1
	ldr      r0, [sp]                 ; 020494A4 00009de5
	strh     r4, [r0, #0x66]          ; 020494A8 b646c0e1
	ldr      r0, [sp]                 ; 020494AC 00009de5
	ldr      r1, [r8, #0x3c]          ; 020494B0 3c1098e5
	add      r0, r0, #0x44            ; 020494B4 440080e2
	bl       Sub_02046160             ; 020494B8 28f3ffeb
	cmp      r0, #0                   ; 020494BC 000050e3
	beq      .loc_020495BC            ; 020494C0 3d00000a
	ldr      r0, [sp]                 ; 020494C4 00009de5
	ldr      r1, [r8, #0x38]          ; 020494C8 381098e5
	add      r0, r0, #0x50            ; 020494CC 500080e2
	bl       Sub_02046160             ; 020494D0 22f3ffeb
	cmp      r0, #0                   ; 020494D4 000050e3
	beq      .loc_020495BC            ; 020494D8 3700000a
	mov      sl, #0x10                ; 020494DC 10a0a0e3
	mov      sb, #0x40                ; 020494E0 4090a0e3
	mov      r0, sl                   ; 020494E4 0a00a0e1
	mov      r1, sb                   ; 020494E8 0910a0e1
	mov      r2, r4                   ; 020494EC 0420a0e1
	bl       Sub_02033B54             ; 020494F0 97a9ffeb
	ldr      r1, [sp]                 ; 020494F4 00109de5
	str      r0, [r1, #0x5c]          ; 020494F8 5c0081e5
	ldr      r0, [sp]                 ; 020494FC 00009de5
	ldr      r0, [r0, #0x5c]          ; 02049500 5c0090e5
	cmp      r0, #0                   ; 02049504 000050e3
	beq      .loc_020495BC            ; 02049508 2b00000a
	mov      r0, sl                   ; 0204950C 0a00a0e1
	mov      r1, sb                   ; 02049510 0910a0e1
	mov      r2, r4                   ; 02049514 0420a0e1
	bl       Sub_02033B54             ; 02049518 8da9ffeb
	ldr      r1, [sp]                 ; 0204951C 00109de5
	str      r0, [r1, #0x60]          ; 02049520 600081e5
	ldr      r0, [sp]                 ; 02049524 00009de5
	ldr      r0, [r0, #0x60]          ; 02049528 600090e5
	cmp      r0, #0                   ; 0204952C 000050e3
	beq      .loc_020495BC            ; 02049530 2100000a
	mov      sl, #4                   ; 02049534 04a0a0e3
	mov      sb, #2                   ; 02049538 0290a0e3
	mov      r0, sl                   ; 0204953C 0a00a0e1
	mov      r1, sb                   ; 02049540 0910a0e1
	mov      r2, r4                   ; 02049544 0420a0e1
	bl       Sub_02033B54             ; 02049548 81a9ffeb
	ldr      r1, [sp]                 ; 0204954C 00109de5
	str      r0, [r1, #0x98]          ; 02049550 980081e5
	ldr      r0, [sp]                 ; 02049554 00009de5
	ldr      r0, [r0, #0x98]          ; 02049558 980090e5
	cmp      r0, #0                   ; 0204955C 000050e3
	beq      .loc_020495BC            ; 02049560 1500000a
	mov      r0, sl                   ; 02049564 0a00a0e1
	mov      r1, sb                   ; 02049568 0910a0e1
	mov      r2, r4                   ; 0204956C 0420a0e1
	bl       Sub_02033B54             ; 02049570 77a9ffeb
	ldr      r1, [sp]                 ; 02049574 00109de5
	str      r0, [r1, #0x9c]          ; 02049578 9c0081e5
	ldr      r0, [sp]                 ; 0204957C 00009de5
	ldr      r0, [r0, #0x9c]          ; 02049580 9c0090e5
	cmp      r0, #0                   ; 02049584 000050e3
	beq      .loc_020495BC            ; 02049588 0b00000a
	ldr      r0, [r8, #0xc]           ; 0204958C 0c0098e5
	add      r1, sp, #0               ; 02049590 00108de2
	bl       Sub_0203413C             ; 02049594 e8aaffeb
	mov      r0, r8                   ; 02049598 0800a0e1
	mov      r1, r6                   ; 0204959C 0610a0e1
	mov      r2, r5                   ; 020495A0 0520a0e1
	bl       Sub_02049138             ; 020495A4 e3feffeb
	cmp      r0, #0                   ; 020495A8 000050e3
	str      r0, [r7]                 ; 020495AC 000087e5
	addne    sp, sp, #4               ; 020495B0 04d08d12
	movne    r0, r4                   ; 020495B4 0400a011
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020495B8 f887bd18
.loc_020495BC:
	ldr      r0, [sp]                 ; 020495BC 00009de5
	cmp      r0, #0                   ; 020495C0 000050e3
	beq      .loc_02049634            ; 020495C4 1a00000a
	ldr      r0, [r0, #0x44]          ; 020495C8 440090e5
	bl       Sub_02035FE4             ; 020495CC 84b2ffeb
	ldr      r0, [sp]                 ; 020495D0 00009de5
	ldr      r0, [r0, #0x50]          ; 020495D4 500090e5
	bl       Sub_02035FE4             ; 020495D8 81b2ffeb
	ldr      r0, [sp]                 ; 020495DC 00009de5
	ldr      r0, [r0, #0x5c]          ; 020495E0 5c0090e5
	cmp      r0, #0                   ; 020495E4 000050e3
	beq      .loc_020495F0            ; 020495E8 0000000a
	bl       Sub_02033BA8             ; 020495EC 6da9ffeb
.loc_020495F0:
	ldr      r0, [sp]                 ; 020495F0 00009de5
	ldr      r0, [r0, #0x60]          ; 020495F4 600090e5
	cmp      r0, #0                   ; 020495F8 000050e3
	beq      .loc_02049604            ; 020495FC 0000000a
	bl       Sub_02033BA8             ; 02049600 68a9ffeb
.loc_02049604:
	ldr      r0, [sp]                 ; 02049604 00009de5
	ldr      r0, [r0, #0x98]          ; 02049608 980090e5
	cmp      r0, #0                   ; 0204960C 000050e3
	beq      .loc_02049618            ; 02049610 0000000a
	bl       Sub_02033BA8             ; 02049614 63a9ffeb
.loc_02049618:
	ldr      r0, [sp]                 ; 02049618 00009de5
	ldr      r0, [r0, #0x9c]          ; 0204961C 9c0090e5
	cmp      r0, #0                   ; 02049620 000050e3
	beq      .loc_0204962C            ; 02049624 0000000a
	bl       Sub_02033BA8             ; 02049628 5ea9ffeb
.loc_0204962C:
	ldr      r0, [sp]                 ; 0204962C 00009de5
	bl       Sub_02035FE4             ; 02049630 6bb2ffeb
.loc_02049634:
	mov      r0, #1                   ; 02049634 0100a0e3
	add      sp, sp, #4               ; 02049638 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0204963C f887bde8


Sub_02049640::
; General logic (not yet identified)
; arm at 0x02049640, 0x4 bytes
; called from 4 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02049640 0f002de9


Sub_02049644::
; Contains a loop
; arm at 0x02049644, 0xC0 bytes
; calls: ArrayGetCount, ArrayGetElement, Sub_02033D6C, Sub_020341AC
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02049644 70402de9
	ldr      r1, [sp, #0x10]          ; 02049648 10109de5
	ldr      r0, [r1, #0x14]          ; 0204964C 140091e5
	cmp      r0, #0                   ; 02049650 000050e3
	ldreq    r0, [r1, #0x24]          ; 02049654 24009105
	cmpeq    r0, #0                   ; 02049658 00005003
	popne    {r4, r5, r6, lr}         ; 0204965C 7040bd18
	addne    sp, sp, #0x10            ; 02049660 10d08d12
	bxne     lr                       ; 02049664 1eff2f11
	ldr      r0, [r1, #0xc]           ; 02049668 0c0091e5
	cmp      r0, #7                   ; 0204966C 070050e3
	ldr      r0, [r1, #8]             ; 02049670 080091e5
	bne      .loc_020496EC            ; 02049674 1c00001a
	ldr      r0, [r0, #0x10]          ; 02049678 100090e5
	bl       ArrayGetCount            ; 0204967C 5ba9ffeb
	mov      r4, r0                   ; 02049680 0040a0e1
	mov      r5, #0                   ; 02049684 0050a0e3
	cmp      r4, #0                   ; 02049688 000054e3
	pople    {r4, r5, r6, lr}         ; 0204968C 7040bdd8
	addle    sp, sp, #0x10            ; 02049690 10d08dd2
	bxle     lr                       ; 02049694 1eff2fd1
.loc_02049698:
	ldr      r6, [sp, #0x10]          ; 02049698 10609de5
	mov      r1, r5                   ; 0204969C 0510a0e1
	ldr      r0, [r6, #8]             ; 020496A0 080096e5
	ldr      r0, [r0, #0x10]          ; 020496A4 100090e5
	bl       ArrayGetElement          ; 020496A8 52a9ffeb
	ldr      r0, [r0]                 ; 020496AC 000090e5
	cmp      r6, r0                   ; 020496B0 000056e1
	bne      .loc_020496D4            ; 020496B4 0600001a
	ldr      r0, [r6, #8]             ; 020496B8 080096e5
	mov      r1, r5                   ; 020496BC 0510a0e1
	ldr      r0, [r0, #0x10]          ; 020496C0 100090e5
	bl       Sub_02033D6C             ; 020496C4 a8a9ffeb
	pop      {r4, r5, r6, lr}         ; 020496C8 7040bde8
	add      sp, sp, #0x10            ; 020496CC 10d08de2
	bx       lr                       ; 020496D0 1eff2fe1
.loc_020496D4:
	add      r5, r5, #1               ; 020496D4 015085e2
	cmp      r5, r4                   ; 020496D8 040055e1
	blt      .loc_02049698            ; 020496DC edffffba
	pop      {r4, r5, r6, lr}         ; 020496E0 7040bde8
	add      sp, sp, #0x10            ; 020496E4 10d08de2
	bx       lr                       ; 020496E8 1eff2fe1
.loc_020496EC:
	ldr      r0, [r0, #0xc]           ; 020496EC 0c0090e5
	add      r1, sp, #0x10            ; 020496F0 10108de2
	bl       Sub_020341AC             ; 020496F4 acaaffeb
	pop      {r4, r5, r6, lr}         ; 020496F8 7040bde8
	add      sp, sp, #0x10            ; 020496FC 10d08de2
	bx       lr                       ; 02049700 1eff2fe1


Sub_02049704::
; General logic (not yet identified)
; arm at 0x02049704, 0x4 bytes
; called from 2 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02049704 0f002de9


Sub_02049708::
; General logic (not yet identified)
; arm at 0x02049708, 0x210 bytes
; calls: Sub_02049C08, Sub_020356B0, Sub_02035434, Thunk_020354D0, Timer_02048498, Sub_02048598, Sub_020499E4, Sub_02049138 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02049708 f8432de9
	sub      sp, sp, #0x18            ; 0204970C 18d04de2
	mov      r8, r0                   ; 02049710 0080a0e1
	mov      r7, r1                   ; 02049714 0170a0e1
	add      r0, sp, #0x44            ; 02049718 44008de2
	add      r1, sp, #0x48            ; 0204971C 48108de2
	mov      r6, r2                   ; 02049720 0260a0e1
	mov      sb, #1                   ; 02049724 0190a0e3
	bl       Sub_02049C08             ; 02049728 360100eb
	ldr      r0, [r8, #0x40]          ; 0204972C 400098e5
	cmp      r0, #3                   ; 02049730 030050e3
	beq      .loc_02049758            ; 02049734 0700000a
	ldr      r0, [r8]                 ; 02049738 000098e5
	bl       Sub_020356B0             ; 0204973C dbafffeb
	cmp      r0, #0                   ; 02049740 000050e3
	addeq    sp, sp, #0x18            ; 02049744 18d08d02
	moveq    r0, sb                   ; 02049748 0900a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, lr} ; 0204974C f843bd08
	addeq    sp, sp, #0x10            ; 02049750 10d08d02
	bxeq     lr                       ; 02049754 1eff2f01
.loc_02049758:
	asr      r1, r6, #8               ; 02049758 4614a0e1
	lsl      r0, r6, #8               ; 0204975C 0604a0e1
	mov      r5, #0                   ; 02049760 0050a0e3
	add      r2, sp, #0x10            ; 02049764 10208de2
	str      r5, [r2, #4]             ; 02049768 045082e5
	and      r1, r1, #0xff            ; 0204976C ff1001e2
	and      r0, r0, #0xff00          ; 02049770 ff0c00e2
	orr      r0, r1, r0               ; 02049774 000081e1
	str      r5, [r2]                 ; 02049778 005082e5
	mov      r1, #2                   ; 0204977C 0210a0e3
	strb     r1, [sp, #0x11]          ; 02049780 1110cde5
	str      r7, [sp, #0x14]          ; 02049784 14708de5
	strh     r0, [sp, #0x12]          ; 02049788 b201cde1
	str      r2, [sp]                 ; 0204978C 00208de5
	mov      r4, #8                   ; 02049790 0840a0e3
	str      r4, [sp, #4]             ; 02049794 04408de5
	ldr      r0, [r8]                 ; 02049798 000098e5
	ldr      r1, [sp, #0x44]          ; 0204979C 44109de5
	ldr      r2, [sp, #0x48]          ; 020497A0 48209de5
	mov      r3, r5                   ; 020497A4 0530a0e1
	bl       Sub_02035434             ; 020497A8 21afffeb
	sub      r1, r4, #9               ; 020497AC 091044e2
	cmp      r0, r1                   ; 020497B0 010050e1
	bne      .loc_020498A4            ; 020497B4 3a00001a
	ldr      r0, [r8]                 ; 020497B8 000098e5
	bl       Thunk_020354D0           ; 020497BC 43afffeb
	sub      r1, r4, #0x17            ; 020497C0 171044e2
	cmp      r0, r1                   ; 020497C4 010050e1
	bne      .loc_020497F8            ; 020497C8 0a00001a
	mov      r0, r8                   ; 020497CC 0800a0e1
	mov      r1, r7                   ; 020497D0 0710a0e1
	mov      r2, r6                   ; 020497D4 0620a0e1
	bl       Timer_02048498           ; 020497D8 2efbffeb
	cmp      r0, #0                   ; 020497DC 000050e3
	bne      .loc_02049904            ; 020497E0 4700001a
	add      sp, sp, #0x18            ; 020497E4 18d08de2
	mov      r0, r5                   ; 020497E8 0500a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 020497EC f843bde8
	add      sp, sp, #0x10            ; 020497F0 10d08de2
	bx       lr                       ; 020497F4 1eff2fe1
.loc_020497F8:
	sub      r1, r4, #0x1f            ; 020497F8 1f1044e2
	cmp      r0, r1                   ; 020497FC 010050e1
	bne      .loc_02049834            ; 02049800 0b00001a
	mov      r0, r8                   ; 02049804 0800a0e1
	mov      r1, r7                   ; 02049808 0710a0e1
	mov      r2, r6                   ; 0204980C 0620a0e1
	mov      r3, #1                   ; 02049810 0130a0e3
	bl       Sub_02048598             ; 02049814 5ffbffeb
	cmp      r0, #0                   ; 02049818 000050e3
	bne      .loc_02049904            ; 0204981C 3800001a
	add      sp, sp, #0x18            ; 02049820 18d08de2
	mov      r0, r5                   ; 02049824 0500a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 02049828 f843bde8
	add      sp, sp, #0x10            ; 0204982C 10d08de2
	bx       lr                       ; 02049830 1eff2fe1
.loc_02049834:
	sub      r1, r4, #0x32            ; 02049834 321044e2
	cmp      r0, r1                   ; 02049838 010050e1
	subne    r1, r4, #0xe             ; 0204983C 0e104412
	cmpne    r0, r1                   ; 02049840 01005011
	addeq    sp, sp, #0x18            ; 02049844 18d08d02
	moveq    r0, #1                   ; 02049848 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, lr} ; 0204984C f843bd08
	addeq    sp, sp, #0x10            ; 02049850 10d08d02
	bxeq     lr                       ; 02049854 1eff2f01
	sub      r1, r4, #0x32            ; 02049858 321044e2
	cmp      r0, r1                   ; 0204985C 010050e1
	subne    r1, r4, #0xe             ; 02049860 0e104412
	cmpne    r0, r1                   ; 02049864 01005011
	addeq    sp, sp, #0x18            ; 02049868 18d08d02
	moveq    r0, #1                   ; 0204986C 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, lr} ; 02049870 f843bd08
	addeq    sp, sp, #0x10            ; 02049874 10d08d02
	bxeq     lr                       ; 02049878 1eff2f01
	sub      r1, r4, #0x2b            ; 0204987C 2b1044e2
	cmp      r0, r1                   ; 02049880 010050e1
	beq      .loc_02049904            ; 02049884 1e00000a
	mov      r0, r8                   ; 02049888 0800a0e1
	bl       Sub_020499E4             ; 0204988C 540000eb
	add      sp, sp, #0x18            ; 02049890 18d08de2
	mov      r0, r5                   ; 02049894 0500a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 02049898 f843bde8
	add      sp, sp, #0x10            ; 0204989C 10d08de2
	bx       lr                       ; 020498A0 1eff2fe1
.loc_020498A4:
	ldr      r0, [r8, #0x28]          ; 020498A4 280098e5
	cmp      r0, #0                   ; 020498A8 000050e3
	beq      .loc_02049904            ; 020498AC 1400000a
	mov      r0, r8                   ; 020498B0 0800a0e1
	mov      r1, r7                   ; 020498B4 0710a0e1
	mov      r2, r6                   ; 020498B8 0620a0e1
	bl       Sub_02049138             ; 020498BC 1dfeffeb
	str      r5, [sp]                 ; 020498C0 00508de5
	ldr      r2, [sp, #0x44]          ; 020498C4 44209de5
	mov      r1, r0                   ; 020498C8 0010a0e1
	str      r2, [sp, #4]             ; 020498CC 04208de5
	ldr      r0, [sp, #0x48]          ; 020498D0 48009de5
	mov      r2, r7                   ; 020498D4 0720a0e1
	str      r0, [sp, #8]             ; 020498D8 08008de5
	mov      r0, r8                   ; 020498DC 0800a0e1
	mov      r3, r6                   ; 020498E0 0630a0e1
	str      sb, [sp, #0xc]           ; 020498E4 0c908de5
	bl       Sub_020467C0             ; 020498E8 b4f3ffeb
	cmp      r0, #0                   ; 020498EC 000050e3
	addeq    sp, sp, #0x18            ; 020498F0 18d08d02
	moveq    r0, r5                   ; 020498F4 0500a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, lr} ; 020498F8 f843bd08
	addeq    sp, sp, #0x10            ; 020498FC 10d08d02
	bxeq     lr                       ; 02049900 1eff2f01
.loc_02049904:
	mov      r0, #1                   ; 02049904 0100a0e3
	add      sp, sp, #0x18            ; 02049908 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 0204990C f843bde8
	add      sp, sp, #0x10            ; 02049910 10d08de2
	bx       lr                       ; 02049914 1eff2fe1


Timer_02049918::
; General logic (not yet identified)
; arm at 0x02049918, 0x58 bytes, class: timer
; calls: Timer_02046CD0, Sub_02049640
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02049918 10402de9
	ldr      r4, [r0]                 ; 0204991C 004090e5
	ldr      r1, [r1]                 ; 02049920 001091e5
	ldr      r0, [r4, #0xc]           ; 02049924 0c0094e5
	cmp      r0, #7                   ; 02049928 070050e3
	beq      .loc_02049944            ; 0204992C 0400000a
	mov      r0, r4                   ; 02049930 0400a0e1
	bl       Timer_02046CD0           ; 02049934 e5f4ffeb
	cmp      r0, #0                   ; 02049938 000050e3
	moveq    r0, #0                   ; 0204993C 0000a003
	popeq    {r4, pc}                 ; 02049940 1080bd08
.loc_02049944:
	ldr      r0, [r4, #0xc]           ; 02049944 0c0094e5
	cmp      r0, #7                   ; 02049948 070050e3
	ldreq    r0, [r4, #0x14]          ; 0204994C 14009405
	cmpeq    r0, #0                   ; 02049950 00005003
	ldreq    r0, [r4, #0x24]          ; 02049954 24009405
	cmpeq    r0, #0                   ; 02049958 00005003
	bne      .loc_02049968            ; 0204995C 0100001a
	mov      r0, r4                   ; 02049960 0400a0e1
	bl       Sub_02049640             ; 02049964 35ffffeb
.loc_02049968:
	mov      r0, #1                   ; 02049968 0100a0e3
	pop      {r4, pc}                 ; 0204996C 1080bde8


Timer_02049970::
; General logic (not yet identified)
; arm at 0x02049970, 0x3C bytes, class: timer
; calls: Timer_020358B4, Sub_020342D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02049970 18402de9
	sub      sp, sp, #4               ; 02049974 04d04de2
	mov      r4, r0                   ; 02049978 0040a0e1
	bl       Timer_020358B4           ; 0204997C ccafffeb
	str      r0, [sp]                 ; 02049980 00008de5
	ldr      r0, [r4, #0xc]           ; 02049984 0c0094e5
	; func pointer
	ldr      r1, [pc, #0x18]          ; 02049988 18109fe5
	add      r2, sp, #0               ; 0204998C 00208de2
	bl       Sub_020342D4             ; 02049990 4faaffeb
	cmp      r0, #0                   ; 02049994 000050e3
	moveq    r0, #1                   ; 02049998 0100a003
	movne    r0, #0                   ; 0204999C 0000a013
	add      sp, sp, #4               ; 020499A0 04d08de2
	pop      {r3, r4, pc}             ; 020499A4 1880bde8
	; func pointer -> Timer_02049918
	.word    0x02049918          ; 020499A8


Sub_020499AC::
; Contains a loop
; arm at 0x020499AC, 0x38 bytes
; calls: ArrayGetCount, ArrayGetElement, Sub_02049640
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020499AC 38402de9
	mov      r5, r0                   ; 020499B0 0050a0e1
	ldr      r0, [r5, #0x10]          ; 020499B4 100095e5
	bl       ArrayGetCount            ; 020499B8 8ca8ffeb
	subs     r4, r0, #1               ; 020499BC 014050e2
	popmi    {r3, r4, r5, pc}         ; 020499C0 3880bd48
.loc_020499C4:
	ldr      r0, [r5, #0x10]          ; 020499C4 100095e5
	mov      r1, r4                   ; 020499C8 0410a0e1
	bl       ArrayGetElement          ; 020499CC 89a8ffeb
	ldr      r0, [r0]                 ; 020499D0 000090e5
	bl       Sub_02049640             ; 020499D4 19ffffeb
	subs     r4, r4, #1               ; 020499D8 014054e2
	bpl      .loc_020499C4            ; 020499DC f8ffff5a
	pop      {r3, r4, r5, pc}         ; 020499E0 3880bde8


Sub_020499E4::
; General logic (not yet identified)
; arm at 0x020499E4, 0x3C bytes
; calls: Sub_0204719C, Sub_0204627C, Sub_020493B8
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020499E4 10402de9
	mov      r4, r0                   ; 020499E8 0040a0e1
	ldr      r1, [r4, #0x18]          ; 020499EC 181094e5
	cmp      r1, #0                   ; 020499F0 000051e3
	popne    {r4, pc}                 ; 020499F4 1080bd18
	mov      r1, #1                   ; 020499F8 0110a0e3
	str      r1, [r4, #0x18]          ; 020499FC 181084e5
	bl       Sub_0204719C             ; 02049A00 e5f5ffeb
	mov      r0, r4                   ; 02049A04 0400a0e1
	bl       Sub_0204627C             ; 02049A08 1bf2ffeb
	cmp      r0, #0                   ; 02049A0C 000050e3
	popeq    {r4, pc}                 ; 02049A10 1080bd08
	mov      r0, r4                   ; 02049A14 0400a0e1
	bl       Sub_020493B8             ; 02049A18 66feffeb
	pop      {r4, pc}                 ; 02049A1C 1080bde8


Format_02049A20::
; References strings: "%s:%d"
; Uses multiply instructions
; arm at 0x02049A20, 0xA4 bytes, class: format
; calls: Sub_02073C60, Sub_02004F4C
; called from 14 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02049A20 38402de9
	movs     r4, r2                   ; 02049A24 0240b0e1
	mov      r5, r1                   ; 02049A28 0150a0e1
	bne      .loc_02049A4C            ; 02049A2C 0600001a
	ldr      r2, [pc, #0x78]          ; 02049A30 78209fe5
	ldr      r3, [pc, #0x78]          ; 02049A34 78309fe5
	ldr      ip, [r2]                 ; 02049A38 00c092e5
	mov      r1, #0x16                ; 02049A3C 1610a0e3
	eor      ip, ip, #1               ; 02049A40 01c02ce2
	mla      r4, ip, r1, r3           ; 02049A44 9c3124e0
	str      ip, [r2]                 ; 02049A48 00c082e5
.loc_02049A4C:
	cmp      r0, #0                   ; 02049A4C 000050e3
	beq      .loc_02049A88            ; 02049A50 0c00000a
	cmp      r5, #0                   ; 02049A54 000055e3
	beq      .loc_02049A74            ; 02049A58 0500000a
	bl       Sub_02073C60             ; 02049A5C 7fa800eb
	mov      r2, r0                   ; 02049A60 0020a0e1
	; string "%s:%d"
	ldr      r1, [pc, #0x4c]          ; 02049A64 4c109fe5
	mov      r0, r4                   ; 02049A68 0400a0e1
	mov      r3, r5                   ; 02049A6C 0530a0e1
	b        .loc_02049AA4            ; 02049A70 0b0000ea
.loc_02049A74:
	bl       Sub_02073C60             ; 02049A74 79a800eb
	mov      r2, r0                   ; 02049A78 0020a0e1
	; ptr 0x0214E1FC
	ldr      r1, [pc, #0x38]          ; 02049A7C 38109fe5
	mov      r0, r4                   ; 02049A80 0400a0e1
	b        .loc_02049AA4            ; 02049A84 060000ea
.loc_02049A88:
	cmp      r5, #0                   ; 02049A88 000055e3
	moveq    r0, #0                   ; 02049A8C 0000a003
	strbeq   r0, [r4]                 ; 02049A90 0000c405
	beq      .loc_02049AA8            ; 02049A94 0300000a
	; ptr 0x0214E200
	ldr      r1, [pc, #0x20]          ; 02049A98 20109fe5
	mov      r0, r4                   ; 02049A9C 0400a0e1
	mov      r2, r5                   ; 02049AA0 0520a0e1
.loc_02049AA4:
	bl       Sub_02004F4C             ; 02049AA4 28edfeeb
.loc_02049AA8:
	mov      r0, r4                   ; 02049AA8 0400a0e1
	pop      {r3, r4, r5, pc}         ; 02049AAC 3880bde8
	.word    0x0216485C          ; 02049AB0
	.word    0x02164860          ; 02049AB4
	; ptr to string "%s:%d"
	.word    0x0214E1F4          ; 02049AB8
	.word    0x0214E1FC          ; 02049ABC
	.word    0x0214E200          ; 02049AC0


Sub_02049AC4::
; Contains a loop
; arm at 0x02049AC4, 0x144 bytes
; calls: Strlen_0201ECA4, Memcpy_0201C5C0, Sub_020201C0, Sub_020354B4, Sub_02073814
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02049AC4 f04f2de9
	sub      sp, sp, #0x104           ; 02049AC8 41df4de2
	movs     sl, r0                   ; 02049ACC 00a0b0e1
	mov      sb, r1                   ; 02049AD0 0190a0e1
	ldrsbne  r1, [sl]                 ; 02049AD4 d010da11
	mov      r4, #0                   ; 02049AD8 0040a0e3
	mov      r5, r4                   ; 02049ADC 0450a0e1
	cmpne    r1, #0                   ; 02049AE0 00005113
	moveq    r5, #0                   ; 02049AE4 0050a003
	mov      r8, r2                   ; 02049AE8 0280a0e1
	moveq    r4, r5                   ; 02049AEC 0540a001
	beq      .loc_02049BE4            ; 02049AF0 3b00000a
	mov      r1, #0x3a                ; 02049AF4 3a10a0e3
	bl       Strlen_0201ECA4          ; 02049AF8 6954ffeb
	movs     r6, r0                   ; 02049AFC 0060b0e1
	beq      .loc_02049BA4            ; 02049B00 2700000a
	cmp      r6, sl                   ; 02049B04 0a0056e1
	moveq    sl, r5                   ; 02049B08 05a0a001
	beq      .loc_02049B30            ; 02049B0C 0700000a
	add      fp, sp, #0               ; 02049B10 00b08de2
	sub      r7, r6, sl               ; 02049B14 0a7046e0
	mov      r0, fp                   ; 02049B18 0b00a0e1
	mov      r1, sl                   ; 02049B1C 0a10a0e1
	mov      r2, r7                   ; 02049B20 0720a0e1
	bl       Memcpy_0201C5C0          ; 02049B24 a54affeb
	mov      sl, fp                   ; 02049B28 0ba0a0e1
	strb     r5, [fp, r7]             ; 02049B2C 0750cbe7
.loc_02049B30:
	ldrsb    r0, [r6, #1]             ; 02049B30 d100d6e1
	add      r2, r6, #1               ; 02049B34 012086e2
	cmp      r0, #0                   ; 02049B38 000050e3
	beq      .loc_02049B74            ; 02049B3C 0c00000a
	; ptr 0x0211BE08
	ldr      r1, [pc, #0xb8]          ; 02049B40 b8109fe5
.loc_02049B44:
	cmp      r0, #0x80                ; 02049B44 800050e3
	movhs    r0, r4                   ; 02049B48 0400a021
	lsllo    r0, r0, #1               ; 02049B4C 8000a031
	ldrhlo   r0, [r1, r0]             ; 02049B50 b0009131
	andlo    r0, r0, #8               ; 02049B54 08000032
	cmp      r0, #0                   ; 02049B58 000050e3
	addeq    sp, sp, #0x104           ; 02049B5C 41df8d02
	moveq    r0, #0                   ; 02049B60 0000a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02049B64 f08fbd08
	ldrsb    r0, [r2, #1]!            ; 02049B68 d100f2e1
	cmp      r0, #0                   ; 02049B6C 000050e3
	bne      .loc_02049B44            ; 02049B70 f3ffff1a
.loc_02049B74:
	add      r0, r6, #1               ; 02049B74 010086e2
	bl       Sub_020201C0             ; 02049B78 9059ffeb
	cmp      r0, #0                   ; 02049B7C 000050e3
	blt      .loc_02049B90            ; 02049B80 020000ba
	ldr      r1, [pc, #0x78]          ; 02049B84 78109fe5
	cmp      r0, r1                   ; 02049B88 010050e1
	ble      .loc_02049B9C            ; 02049B8C 020000da
.loc_02049B90:
	add      sp, sp, #0x104           ; 02049B90 41df8de2
	mov      r0, #0                   ; 02049B94 0000a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02049B98 f08fbde8
.loc_02049B9C:
	lsl      r0, r0, #0x10            ; 02049B9C 0008a0e1
	lsr      r4, r0, #0x10            ; 02049BA0 2048a0e1
.loc_02049BA4:
	cmp      sl, #0                   ; 02049BA4 00005ae3
	beq      .loc_02049BE4            ; 02049BA8 0d00000a
	mov      r0, sl                   ; 02049BAC 0a00a0e1
	bl       Sub_020354B4             ; 02049BB0 3faeffeb
	mov      r5, r0                   ; 02049BB4 0050a0e1
	cmn      r5, #1                   ; 02049BB8 010075e3
	bne      .loc_02049BE4            ; 02049BBC 0800001a
	mov      r0, sl                   ; 02049BC0 0a00a0e1
	bl       Sub_02073814             ; 02049BC4 12a700eb
	cmp      r0, #0                   ; 02049BC8 000050e3
	addeq    sp, sp, #0x104           ; 02049BCC 41df8d02
	moveq    r0, #0                   ; 02049BD0 0000a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02049BD4 f08fbd08
	ldr      r0, [r0, #0xc]           ; 02049BD8 0c0090e5
	ldr      r0, [r0]                 ; 02049BDC 000090e5
	ldr      r5, [r0]                 ; 02049BE0 005090e5
.loc_02049BE4:
	cmp      sb, #0                   ; 02049BE4 000059e3
	strne    r5, [sb]                 ; 02049BE8 00508915
	cmp      r8, #0                   ; 02049BEC 000058e3
	strhne   r4, [r8]                 ; 02049BF0 b040c811
	mov      r0, #1                   ; 02049BF4 0100a0e3
	add      sp, sp, #0x104           ; 02049BF8 41df8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02049BFC f08fbde8
	.word    0x0211BE08          ; 02049C00
	.word    0x0000FFFF          ; 02049C04


Sub_02049C08::
; General logic (not yet identified)
; arm at 0x02049C08, 0x48 bytes
; calls: Strlen
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 02049C08 10402de9
	ldr      r2, [r0]                 ; 02049C0C 002090e5
	mov      r4, r1                   ; 02049C10 0140a0e1
	cmp      r2, #0                   ; 02049C14 000052e3
	; ptr 0x0214E204
	ldreq    r2, [pc, #0x2c]          ; 02049C18 2c209f05
	moveq    r1, #0                   ; 02049C1C 0010a003
	streq    r2, [r0]                 ; 02049C20 00208005
	streq    r1, [r4]                 ; 02049C24 00108405
	popeq    {r4, pc}                 ; 02049C28 1080bd08
	ldr      r0, [r4]                 ; 02049C2C 000094e5
	cmn      r0, #1                   ; 02049C30 010070e3
	popne    {r4, pc}                 ; 02049C34 1080bd18
	mov      r0, r2                   ; 02049C38 0200a0e1
	bl       Strlen                   ; 02049C3C 6d53ffeb
	add      r0, r0, #1               ; 02049C40 010080e2
	str      r0, [r4]                 ; 02049C44 000084e5
	pop      {r4, pc}                 ; 02049C48 1080bde8
	.word    0x0214E204          ; 02049C4C


Format_02049C50::
; References strings: "%s:%d"
; Uses multiply instructions
; arm at 0x02049C50, 0xA4 bytes, class: format
; calls: Sub_02073C60, Sub_02004F4C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02049C50 38402de9
	movs     r4, r2                   ; 02049C54 0240b0e1
	mov      r5, r1                   ; 02049C58 0150a0e1
	bne      .loc_02049C7C            ; 02049C5C 0600001a
	ldr      r2, [pc, #0x78]          ; 02049C60 78209fe5
	ldr      r3, [pc, #0x78]          ; 02049C64 78309fe5
	ldr      ip, [r2, #0x1c]          ; 02049C68 1cc092e5
	mov      r1, #0x16                ; 02049C6C 1610a0e3
	eor      ip, ip, #1               ; 02049C70 01c02ce2
	mla      r4, ip, r1, r3           ; 02049C74 9c3124e0
	str      ip, [r2, #0x1c]          ; 02049C78 1cc082e5
.loc_02049C7C:
	cmp      r0, #0                   ; 02049C7C 000050e3
	beq      .loc_02049CB8            ; 02049C80 0c00000a
	cmp      r5, #0                   ; 02049C84 000055e3
	beq      .loc_02049CA4            ; 02049C88 0500000a
	bl       Sub_02073C60             ; 02049C8C f3a700eb
	mov      r2, r0                   ; 02049C90 0020a0e1
	; string "%s:%d"
	ldr      r1, [pc, #0x4c]          ; 02049C94 4c109fe5
	mov      r0, r4                   ; 02049C98 0400a0e1
	mov      r3, r5                   ; 02049C9C 0530a0e1
	b        .loc_02049CD4            ; 02049CA0 0b0000ea
.loc_02049CA4:
	bl       Sub_02073C60             ; 02049CA4 eda700eb
	mov      r2, r0                   ; 02049CA8 0020a0e1
	; ptr 0x0214E210
	ldr      r1, [pc, #0x38]          ; 02049CAC 38109fe5
	mov      r0, r4                   ; 02049CB0 0400a0e1
	b        .loc_02049CD4            ; 02049CB4 060000ea
.loc_02049CB8:
	cmp      r5, #0                   ; 02049CB8 000055e3
	moveq    r0, #0                   ; 02049CBC 0000a003
	strbeq   r0, [r4]                 ; 02049CC0 0000c405
	beq      .loc_02049CD8            ; 02049CC4 0300000a
	; ptr 0x0214E214
	ldr      r1, [pc, #0x20]          ; 02049CC8 20109fe5
	mov      r0, r4                   ; 02049CCC 0400a0e1
	mov      r2, r5                   ; 02049CD0 0520a0e1
.loc_02049CD4:
	bl       Sub_02004F4C             ; 02049CD4 9cecfeeb
.loc_02049CD8:
	mov      r0, r4                   ; 02049CD8 0400a0e1
	pop      {r3, r4, r5, pc}         ; 02049CDC 3880bde8
	.word    0x0216488C          ; 02049CE0
	.word    0x021648AC          ; 02049CE4
	; ptr to string "%s:%d"
	.word    0x0214E208          ; 02049CE8
	.word    0x0214E210          ; 02049CEC
	.word    0x0214E214          ; 02049CF0


Sub_02049CF4::
; Contains a loop
; arm at 0x02049CF4, 0x64 bytes
; calls: Socket_020356E4, Sub_02035764
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02049CF4 f8402de9
	mov      r7, #0                   ; 02049CF8 0070a0e3
	bl       Socket_020356E4          ; 02049CFC 78aeffeb
	movs     r6, r0                   ; 02049D00 0060b0e1
	moveq    r0, r7                   ; 02049D04 0700a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 02049D08 f880bd08
	ldr      r4, [pc, #0x40]          ; 02049D0C 40409fe5
	mov      r5, r7                   ; 02049D10 0750a0e1
.loc_02049D14:
	ldr      r0, [r6, #0xc]           ; 02049D14 0c0096e5
	ldr      r0, [r0, r5, lsl #2]     ; 02049D18 050190e7
	cmp      r0, #0                   ; 02049D1C 000050e3
	beq      .loc_02049D4C            ; 02049D20 0900000a
	ldr      r1, [r0]                 ; 02049D24 001090e5
	cmp      r1, r4                   ; 02049D28 040051e1
	beq      .loc_02049D44            ; 02049D2C 0400000a
	mov      r7, r1                   ; 02049D30 0170a0e1
	bl       Sub_02035764             ; 02049D34 8aaeffeb
	cmp      r0, #0                   ; 02049D38 000050e3
	movne    r0, r7                   ; 02049D3C 0700a011
	popne    {r3, r4, r5, r6, r7, pc} ; 02049D40 f880bd18
.loc_02049D44:
	add      r5, r5, #1               ; 02049D44 015085e2
	b        .loc_02049D14            ; 02049D48 f1ffffea
.loc_02049D4C:
	mov      r0, r7                   ; 02049D4C 0700a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02049D50 f880bde8
	.word    0x0100007F          ; 02049D54


Sub_02049D58::
; General logic (not yet identified)
; arm at 0x02049D58, 0x34 bytes
; calls: Sub_02035488
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02049D58 18402de9
	sub      sp, sp, #0xc             ; 02049D5C 0cd04de2
	mov      r4, #8                   ; 02049D60 0840a0e3
	add      r1, sp, #4               ; 02049D64 04108de2
	add      r2, sp, #0               ; 02049D68 00208de2
	str      r4, [sp]                 ; 02049D6C 00408de5
	bl       Sub_02035488             ; 02049D70 c4adffeb
	sub      r1, r4, #9               ; 02049D74 091044e2
	cmp      r0, r1                   ; 02049D78 010050e1
	moveq    r0, #0                   ; 02049D7C 0000a003
	ldrhne   r0, [sp, #6]             ; 02049D80 b600dd11
	add      sp, sp, #0xc             ; 02049D84 0cd08de2
	pop      {r3, r4, pc}             ; 02049D88 1880bde8

