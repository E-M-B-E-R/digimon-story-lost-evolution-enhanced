; cache_mpu/cache_mpu_0208D574.s  0x0208D574-0x02091E30  (cache_mpu)
; CP15 cache, protection unit and TCM control. Categories are heuristic.

	.text


CacheMpu_0208D574::
; General logic (not yet identified)
; arm at 0x0208D574, 0x54 bytes, class: cache_mpu
; calls: Sub_02007CAC, CacheMpu_02007E1C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208D574 38402de9
	mov      r5, r0                   ; 0208D578 0050a0e1
	ldr      r0, [r5, #0x38]          ; 0208D57C 380095e5
	tst      r0, #2                   ; 0208D580 020010e3
	ldrne    r1, [r5, #0x54]          ; 0208D584 54109515
	bicne    r0, r0, #2               ; 0208D588 0200c013
	eorne    r1, r1, #1               ; 0208D58C 01102112
	strne    r1, [r5, #0x54]          ; 0208D590 54108515
	strne    r0, [r5, #0x38]          ; 0208D594 38008515
	ldr      r0, [r5, #0x54]          ; 0208D598 540095e5
	cmp      r0, #0                   ; 0208D59C 000050e3
	ldrne    r4, [r5, #0x5c]          ; 0208D5A0 5c409515
	ldr      r0, [r5, #0x50]          ; 0208D5A4 500095e5
	ldreq    r4, [r5, #0x58]          ; 0208D5A8 58409505
	bl       Sub_02007CAC             ; 0208D5AC bee9fdeb
	ldr      r0, [r5, #0x50]          ; 0208D5B0 500095e5
	ldr      r2, [r5, #0x34]          ; 0208D5B4 342095e5
	mov      r1, r4                   ; 0208D5B8 0410a0e1
	mov      r3, #2                   ; 0208D5BC 0230a0e3
	bl       CacheMpu_02007E1C        ; 0208D5C0 15eafdeb
	pop      {r3, r4, r5, pc}         ; 0208D5C4 3880bde8


CacheMpu_0208D5C8::
; General logic (not yet identified)
; arm at 0x0208D5C8, 0x80 bytes, class: cache_mpu
; calls: Sub_02007CAC, CacheMpu_02007E1C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208D5C8 38402de9
	mov      r5, r0                   ; 0208D5CC 0050a0e1
	ldr      r0, [r5, #0x38]          ; 0208D5D0 380095e5
	ldr      r2, [r5, #0x2c]          ; 0208D5D4 2c2095e5
	tst      r0, #2                   ; 0208D5D8 020010e3
	ldrne    r1, [r5, #0x54]          ; 0208D5DC 54109515
	bicne    r0, r0, #2               ; 0208D5E0 0200c013
	eorne    r1, r1, #1               ; 0208D5E4 01102112
	strne    r1, [r5, #0x54]          ; 0208D5E8 54108515
	strne    r0, [r5, #0x38]          ; 0208D5EC 38008515
	ldr      r0, [r5, #0x54]          ; 0208D5F0 540095e5
	ldr      r1, [r5, #0x28]          ; 0208D5F4 281095e5
	cmp      r0, #0                   ; 0208D5F8 000050e3
	ldrne    r4, [r5, #0x5c]          ; 0208D5FC 5c409515
	add      r1, r2, r1               ; 0208D600 011082e0
	ldr      r0, [r5, #0x30]          ; 0208D604 300095e5
	ldreq    r4, [r5, #0x58]          ; 0208D608 58409505
	cmp      r1, r0                   ; 0208D60C 000051e1
	str      r1, [r5, #0x2c]          ; 0208D610 2c1085e5
	subge    r0, r1, r0               ; 0208D614 000041a0
	strge    r0, [r5, #0x2c]          ; 0208D618 2c0085a5
	ldr      r0, [r5, #0x50]          ; 0208D61C 500095e5
	bl       Sub_02007CAC             ; 0208D620 a1e9fdeb
	ldr      r1, [r5, #0x2c]          ; 0208D624 2c1095e5
	ldr      r0, [r5, #0x50]          ; 0208D628 500095e5
	asr      r1, r1, #0xc             ; 0208D62C 4116a0e1
	add      r1, r1, #1               ; 0208D630 011081e2
	ldr      r2, [r5, #0x34]          ; 0208D634 342095e5
	add      r1, r4, r1, lsl #1       ; 0208D638 811084e0
	mov      r3, #2                   ; 0208D63C 0230a0e3
	bl       CacheMpu_02007E1C        ; 0208D640 f5e9fdeb
	pop      {r3, r4, r5, pc}         ; 0208D644 3880bde8


Sub_0208D648::
; General logic (not yet identified)
; arm at 0x0208D648, 0x30 bytes
; calls: TaskFindById
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 0208D648 08402de9
	bl       TaskFindById             ; 0208D64C c2aeffeb
	cmp      r0, #0                   ; 0208D650 000050e3
	popeq    {r3, pc}                 ; 0208D654 0880bd08
	ldr      r2, [r0, #0x1c]          ; 0208D658 1c2090e5
	ldr      r1, [pc, #0xc]           ; 0208D65C 0c109fe5
	cmp      r2, r1                   ; 0208D660 010052e1
	ldreq    r1, [pc, #8]             ; 0208D664 08109f05
	streq    r1, [r0, #0x20]          ; 0208D668 20108005
	pop      {r3, pc}                 ; 0208D66C 0880bde8
	.word    0x52415348          ; 0208D670
	.word    0x00002710          ; 0208D674


Sub_0208D678::
; General logic (not yet identified)
; arm at 0x0208D678, 0x34 bytes
; calls: TaskFindById
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0208D678 08402de9
	bl       TaskFindById             ; 0208D67C b6aeffeb
	cmp      r0, #0                   ; 0208D680 000050e3
	beq      .loc_0208D698            ; 0208D684 0300000a
	ldr      r1, [r0, #0x1c]          ; 0208D688 1c1090e5
	ldr      r0, [pc, #0x14]          ; 0208D68C 14009fe5
	cmp      r1, r0                   ; 0208D690 000051e1
	beq      .loc_0208D6A0            ; 0208D694 0100000a
.loc_0208D698:
	mov      r0, #0                   ; 0208D698 0000a0e3
	pop      {r3, pc}                 ; 0208D69C 0880bde8
.loc_0208D6A0:
	mov      r0, #1                   ; 0208D6A0 0100a0e3
	pop      {r3, pc}                 ; 0208D6A4 0880bde8
	.word    0x52415348          ; 0208D6A8


Sub_0208D6AC::
; General logic (not yet identified)
; arm at 0x0208D6AC, 0x40 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0208D6AC 08402de9
	bl       TaskFindById             ; 0208D6B0 a9aeffeb
	cmp      r0, #0                   ; 0208D6B4 000050e3
	beq      .loc_0208D6CC            ; 0208D6B8 0300000a
	ldr      r2, [r0, #0x1c]          ; 0208D6BC 1c2090e5
	ldr      r1, [pc, #0x20]          ; 0208D6C0 20109fe5
	cmp      r2, r1                   ; 0208D6C4 010052e1
	beq      .loc_0208D6D4            ; 0208D6C8 0100000a
.loc_0208D6CC:
	mov      r0, #0                   ; 0208D6CC 0000a0e3
	pop      {r3, pc}                 ; 0208D6D0 0880bde8
.loc_0208D6D4:
	ldr      r1, [r0, #0x54]          ; 0208D6D4 541090e5
	cmp      r1, #0                   ; 0208D6D8 000051e3
	ldrne    r0, [r0, #0x5c]          ; 0208D6DC 5c009015
	ldreq    r0, [r0, #0x58]          ; 0208D6E0 58009005
	pop      {r3, pc}                 ; 0208D6E4 0880bde8
	.word    0x52415348          ; 0208D6E8


Sub_0208D6EC::
; General logic (not yet identified)
; arm at 0x0208D6EC, 0x40 bytes
; calls: TaskFindById
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0208D6EC 08402de9
	bl       TaskFindById             ; 0208D6F0 99aeffeb
	cmp      r0, #0                   ; 0208D6F4 000050e3
	beq      .loc_0208D70C            ; 0208D6F8 0300000a
	ldr      r2, [r0, #0x1c]          ; 0208D6FC 1c2090e5
	ldr      r1, [pc, #0x20]          ; 0208D700 20109fe5
	cmp      r2, r1                   ; 0208D704 010052e1
	beq      .loc_0208D714            ; 0208D708 0100000a
.loc_0208D70C:
	mov      r0, #0                   ; 0208D70C 0000a0e3
	pop      {r3, pc}                 ; 0208D710 0880bde8
.loc_0208D714:
	ldr      r1, [r0, #0x54]          ; 0208D714 541090e5
	cmp      r1, #0                   ; 0208D718 000051e3
	ldrne    r0, [r0, #0x58]          ; 0208D71C 58009015
	ldreq    r0, [r0, #0x5c]          ; 0208D720 5c009005
	pop      {r3, pc}                 ; 0208D724 0880bde8
	.word    0x52415348          ; 0208D728


Sub_0208D72C::
; General logic (not yet identified)
; arm at 0x0208D72C, 0x30 bytes
; calls: TaskFindById
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0208D72C 08402de9
	bl       TaskFindById             ; 0208D730 89aeffeb
	cmp      r0, #0                   ; 0208D734 000050e3
	popeq    {r3, pc}                 ; 0208D738 0880bd08
	ldr      r2, [r0, #0x1c]          ; 0208D73C 1c2090e5
	ldr      r1, [pc, #0x10]          ; 0208D740 10109fe5
	cmp      r2, r1                   ; 0208D744 010052e1
	ldreq    r1, [r0, #0x38]          ; 0208D748 38109005
	orreq    r1, r1, #2               ; 0208D74C 02108103
	streq    r1, [r0, #0x38]          ; 0208D750 38108005
	pop      {r3, pc}                 ; 0208D754 0880bde8
	.word    0x52415348          ; 0208D758


Sub_0208D75C::
; Leaf function (calls nothing)
; arm at 0x0208D75C, 0x24 bytes
; called from 9 known site(s)
	.arm
	cmp      r0, #0                   ; 0208D75C 000050e3
	beq      .loc_0208D774            ; 0208D760 0300000a
	ldr      r2, [r0]                 ; 0208D764 002090e5
	ldr      r1, [pc, #0xc]           ; 0208D768 0c109fe5
	cmp      r2, r1                   ; 0208D76C 010052e1
	bxeq     lr                       ; 0208D770 1eff2f01
.loc_0208D774:
	mov      r0, #0                   ; 0208D774 0000a0e3
	bx       lr                       ; 0208D778 1eff2fe1
	.word    0x4D535452          ; 0208D77C


Sub_0208D780::
; General logic (not yet identified)
; arm at 0x0208D780, 0x54 bytes
; calls: HeapAlloc, AllocCountInc, Sub_0208DA1C
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208D780 38402de9
	ldr      r1, [pc, #0x40]          ; 0208D784 40109fe5
	mov      r5, r0                   ; 0208D788 0050a0e1
	ldr      r0, [r1]                 ; 0208D78C 000091e5
	mov      r1, #0x10                ; 0208D790 1010a0e3
	mov      r2, #4                   ; 0208D794 0420a0e3
	bl       HeapAlloc                ; 0208D798 cb6bfeeb
	movs     r4, r0                   ; 0208D79C 0040b0e1
	beq      .loc_0208D7A8            ; 0208D7A0 0000000a
	bl       AllocCountInc            ; 0208D7A4 5bb2ffeb
.loc_0208D7A8:
	ldr      r2, [pc, #0x20]          ; 0208D7A8 20209fe5
	mov      r0, r4                   ; 0208D7AC 0400a0e1
	mov      r1, r5                   ; 0208D7B0 0510a0e1
	str      r2, [r4]                 ; 0208D7B4 002084e5
	bl       Sub_0208DA1C             ; 0208D7B8 970000eb
	cmp      r0, #0                   ; 0208D7BC 000050e3
	moveq    r0, #0                   ; 0208D7C0 0000a003
	movne    r0, r4                   ; 0208D7C4 0400a011
	pop      {r3, r4, r5, pc}         ; 0208D7C8 3880bde8
	.word    0x02173614          ; 0208D7CC
	.word    0x4D535452          ; 0208D7D0


Sub_0208D7D4::
; General logic (not yet identified)
; arm at 0x0208D7D4, 0x40 bytes
; calls: Sub_0208D75C, Sub_0208DBC4, AllocCountDec, HeapFree
; called from 8 known site(s)
	.arm
	push     {r4, lr}                 ; 0208D7D4 10402de9
	bl       Sub_0208D75C             ; 0208D7D8 dfffffeb
	movs     r4, r0                   ; 0208D7DC 0040b0e1
	moveq    r0, #0                   ; 0208D7E0 0000a003
	popeq    {r4, pc}                 ; 0208D7E4 1080bd08
	bl       Sub_0208DBC4             ; 0208D7E8 f50000eb
	cmp      r4, #0                   ; 0208D7EC 000054e3
	beq      .loc_0208D7F8            ; 0208D7F0 0000000a
	bl       AllocCountDec            ; 0208D7F4 4db2ffeb
.loc_0208D7F8:
	ldr      r0, [pc, #0x10]          ; 0208D7F8 10009fe5
	mov      r1, r4                   ; 0208D7FC 0410a0e1
	ldr      r0, [r0]                 ; 0208D800 000090e5
	bl       HeapFree                 ; 0208D804 bc6bfeeb
	mov      r0, #1                   ; 0208D808 0100a0e3
	pop      {r4, pc}                 ; 0208D80C 1080bde8
	.word    0x02173614          ; 0208D810


Sub_0208D814::
; General logic (not yet identified)
; arm at 0x0208D814, 0x34 bytes
; calls: Sub_0208D75C, ObjSetPosition
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208D814 38402de9
	mov      r5, r1                   ; 0208D818 0150a0e1
	mov      r4, r2                   ; 0208D81C 0240a0e1
	bl       Sub_0208D75C             ; 0208D820 cdffffeb
	cmp      r0, #0                   ; 0208D824 000050e3
	moveq    r0, #0                   ; 0208D828 0000a003
	popeq    {r3, r4, r5, pc}         ; 0208D82C 3880bd08
	ldr      r0, [r0, #0xc]           ; 0208D830 0c0090e5
	mov      r1, r5                   ; 0208D834 0510a0e1
	mov      r2, r4                   ; 0208D838 0420a0e1
	bl       ObjSetPosition           ; 0208D83C 88ddffeb
	mov      r0, #1                   ; 0208D840 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0208D844 3880bde8


Sub_0208D848::
; General logic (not yet identified)
; arm at 0x0208D848, 0x28 bytes
; calls: Sub_0208D75C, Sub_0208DBF0
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0208D848 08402de9
	bl       Sub_0208D75C             ; 0208D84C c2ffffeb
	cmp      r0, #0                   ; 0208D850 000050e3
	moveq    r0, #0                   ; 0208D854 0000a003
	popeq    {r3, pc}                 ; 0208D858 0880bd08
	mvn      r1, #0                   ; 0208D85C 0010e0e3
	mov      r2, #0                   ; 0208D860 0020a0e3
	bl       Sub_0208DBF0             ; 0208D864 e10000eb
	mov      r0, #1                   ; 0208D868 0100a0e3
	pop      {r3, pc}                 ; 0208D86C 0880bde8


Sub_0208D870::
; General logic (not yet identified)
; arm at 0x0208D870, 0x70 bytes
; calls: Sub_0208D75C, SpeciesGetInfo, MsgGetStringBank7, Memcpy_0201AD98, Sub_0208DBF0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208D870 38402de9
	mov      r5, r1                   ; 0208D874 0150a0e1
	bl       Sub_0208D75C             ; 0208D878 b7ffffeb
	movs     r4, r0                   ; 0208D87C 0040b0e1
	moveq    r0, #0                   ; 0208D880 0000a003
	popeq    {r3, r4, r5, pc}         ; 0208D884 3880bd08
	mov      r0, r5                   ; 0208D888 0500a0e1
	bl       SpeciesGetInfo           ; 0208D88C d17b00eb
	cmp      r0, #0                   ; 0208D890 000050e3
	ldrne    r0, [r0, #4]             ; 0208D894 04009015
	cmpne    r0, #0                   ; 0208D898 00005013
	bne      .loc_0208D8A4            ; 0208D89C 0000001a
	b        .loc_0208D8C0            ; 0208D8A0 060000ea
.loc_0208D8A4:
	ldrsh    r0, [r0, #0xe]           ; 0208D8A4 fe00d0e1
	bl       MsgGetStringBank7        ; 0208D8A8 f1e201eb
	movs     r5, r0                   ; 0208D8AC 0050b0e1
	beq      .loc_0208D8C0            ; 0208D8B0 0200000a
	bl       Memcpy_0201AD98          ; 0208D8B4 3735feeb
	cmp      r0, #0                   ; 0208D8B8 000050e3
	bne      .loc_0208D8CC            ; 0208D8BC 0200001a
.loc_0208D8C0:
	mov      r0, #0                   ; 0208D8C0 0000a0e3
	bl       MsgGetStringBank7        ; 0208D8C4 eae201eb
	mov      r5, r0                   ; 0208D8C8 0050a0e1
.loc_0208D8CC:
	mov      r0, r4                   ; 0208D8CC 0400a0e1
	mov      r2, r5                   ; 0208D8D0 0520a0e1
	mvn      r1, #0                   ; 0208D8D4 0010e0e3
	bl       Sub_0208DBF0             ; 0208D8D8 c40000eb
	pop      {r3, r4, r5, pc}         ; 0208D8DC 3880bde8


Sub_0208D8E0::
; General logic (not yet identified)
; arm at 0x0208D8E0, 0x4 bytes
; called from 3 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 0208D8E0 0f002de9


Sub_0208D8E4::
; General logic (not yet identified)
; arm at 0x0208D8E4, 0x6C bytes
; calls: Sub_0208D75C, Sub_0201B818, Sub_0208DBF0
; called from 0 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0208D8E4 30402de9
	sub      sp, sp, #0x44            ; 0208D8E8 44d04de2
	bl       Sub_0208D75C             ; 0208D8EC 9affffeb
	movs     r5, r0                   ; 0208D8F0 0050b0e1
	addeq    sp, sp, #0x44            ; 0208D8F4 44d08d02
	moveq    r0, #0                   ; 0208D8F8 0000a003
	popeq    {r4, r5, lr}             ; 0208D8FC 3040bd08
	addeq    sp, sp, #0x10            ; 0208D900 10d08d02
	bxeq     lr                       ; 0208D904 1eff2f01
	add      r0, sp, #0x54            ; 0208D908 54008de2
	bic      r1, r0, #3               ; 0208D90C 0310c0e3
	add      r4, sp, #0               ; 0208D910 00408de2
	add      r3, r1, #4               ; 0208D914 043081e2
	ldr      r2, [sp, #0x54]          ; 0208D918 54209de5
	mov      r0, r4                   ; 0208D91C 0400a0e1
	mov      r1, #0x40                ; 0208D920 4010a0e3
	bl       Sub_0201B818             ; 0208D924 bb37feeb
	mov      r3, #0                   ; 0208D928 0030a0e3
	mov      r0, r5                   ; 0208D92C 0500a0e1
	mov      r2, r4                   ; 0208D930 0420a0e1
	sub      r1, r3, #1               ; 0208D934 011043e2
	strb     r3, [sp, #0x40]          ; 0208D938 4030cde5
	bl       Sub_0208DBF0             ; 0208D93C ab0000eb
	add      sp, sp, #0x44            ; 0208D940 44d08de2
	pop      {r4, r5, lr}             ; 0208D944 3040bde8
	add      sp, sp, #0x10            ; 0208D948 10d08de2
	bx       lr                       ; 0208D94C 1eff2fe1


Sub_0208D950::
; General logic (not yet identified)
; arm at 0x0208D950, 0x28 bytes
; calls: Sub_0208D75C, Sub_0208DBF0
; called from 6 known site(s)
	.arm
	push     {r4, lr}                 ; 0208D950 10402de9
	mov      r4, r1                   ; 0208D954 0140a0e1
	bl       Sub_0208D75C             ; 0208D958 7fffffeb
	cmp      r0, #0                   ; 0208D95C 000050e3
	moveq    r0, #0                   ; 0208D960 0000a003
	popeq    {r4, pc}                 ; 0208D964 1080bd08
	mov      r2, r4                   ; 0208D968 0420a0e1
	mvn      r1, #0                   ; 0208D96C 0010e0e3
	bl       Sub_0208DBF0             ; 0208D970 9e0000eb
	pop      {r4, pc}                 ; 0208D974 1080bde8


Sub_0208D978::
; General logic (not yet identified)
; arm at 0x0208D978, 0x2C bytes
; calls: Sub_0208D75C, Sub_0208DBF0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208D978 38402de9
	mov      r5, r1                   ; 0208D97C 0150a0e1
	mov      r4, r2                   ; 0208D980 0240a0e1
	bl       Sub_0208D75C             ; 0208D984 74ffffeb
	cmp      r0, #0                   ; 0208D988 000050e3
	moveq    r0, #0                   ; 0208D98C 0000a003
	popeq    {r3, r4, r5, pc}         ; 0208D990 3880bd08
	mov      r1, r5                   ; 0208D994 0510a0e1
	mov      r2, r4                   ; 0208D998 0420a0e1
	bl       Sub_0208DBF0             ; 0208D99C 930000eb
	pop      {r3, r4, r5, pc}         ; 0208D9A0 3880bde8


Sub_0208D9A4::
; General logic (not yet identified)
; arm at 0x0208D9A4, 0x3C bytes
; calls: Sub_0208D75C, ObjFlagsClear, ObjFlagsSet
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0208D9A4 10402de9
	mov      r4, r1                   ; 0208D9A8 0140a0e1
	bl       Sub_0208D75C             ; 0208D9AC 6affffeb
	cmp      r0, #0                   ; 0208D9B0 000050e3
	moveq    r0, #0                   ; 0208D9B4 0000a003
	popeq    {r4, pc}                 ; 0208D9B8 1080bd08
	cmp      r4, #0                   ; 0208D9BC 000054e3
	ldr      r0, [r0, #0xc]           ; 0208D9C0 0c0090e5
	mov      r1, #2                   ; 0208D9C4 0210a0e3
	beq      .loc_0208D9D4            ; 0208D9C8 0100000a
	bl       ObjFlagsClear            ; 0208D9CC b6ddffeb
	b        .loc_0208D9D8            ; 0208D9D0 000000ea
.loc_0208D9D4:
	bl       ObjFlagsSet              ; 0208D9D4 aaddffeb
.loc_0208D9D8:
	mov      r0, #1                   ; 0208D9D8 0100a0e3
	pop      {r4, pc}                 ; 0208D9DC 1080bde8


Sub_0208D9E0::
; General logic (not yet identified)
; arm at 0x0208D9E0, 0x3C bytes
; calls: Sub_0208D75C, ObjFlagsSet, ObjFlagsClear
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0208D9E0 10402de9
	mov      r4, r1                   ; 0208D9E4 0140a0e1
	bl       Sub_0208D75C             ; 0208D9E8 5bffffeb
	cmp      r0, #0                   ; 0208D9EC 000050e3
	moveq    r0, #0                   ; 0208D9F0 0000a003
	popeq    {r4, pc}                 ; 0208D9F4 1080bd08
	cmp      r4, #0                   ; 0208D9F8 000054e3
	ldr      r0, [r0, #0xc]           ; 0208D9FC 0c0090e5
	mov      r1, #0x10                ; 0208DA00 1010a0e3
	beq      .loc_0208DA10            ; 0208DA04 0100000a
	bl       ObjFlagsSet              ; 0208DA08 9dddffeb
	b        .loc_0208DA14            ; 0208DA0C 000000ea
.loc_0208DA10:
	bl       ObjFlagsClear            ; 0208DA10 a5ddffeb
.loc_0208DA14:
	mov      r0, #1                   ; 0208DA14 0100a0e3
	pop      {r4, pc}                 ; 0208DA18 1080bde8


Sub_0208DA1C::
; General logic (not yet identified)
; arm at 0x0208DA1C, 0x1A8 bytes
; calls: ResourceRefAcquire, ObjCreate, Sub_02088E44, Sub_0207F60C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0208DA1C f8402de9
	sub      sp, sp, #0x28            ; 0208DA20 28d04de2
	mov      r6, r1                   ; 0208DA24 0160a0e1
	ldr      r1, [r6, #8]             ; 0208DA28 081096e5
	mov      r7, r0                   ; 0208DA2C 0070a0e1
	strh     r1, [r7, #6]             ; 0208DA30 b610c7e1
	ldrsh    r0, [r7, #6]             ; 0208DA34 f600d7e1
	ldr      r1, [r6, #4]             ; 0208DA38 041096e5
	mov      r4, #0                   ; 0208DA3C 0040a0e3
	cmp      r0, #5                   ; 0208DA40 050050e3
	movgt    r0, #5                   ; 0208DA44 0500a0c3
	strh     r1, [r7, #4]             ; 0208DA48 b410c7e1
	strhgt   r0, [r7, #6]             ; 0208DA4C b600c7c1
	bgt      .loc_0208DA5C            ; 0208DA50 010000ca
	cmp      r0, #0                   ; 0208DA54 000050e3
	strhlt   r4, [r7, #6]             ; 0208DA58 b640c7b1
.loc_0208DA5C:
	ldr      r0, [r6, #0xc]           ; 0208DA5C 0c0096e5
	strh     r0, [r7, #8]             ; 0208DA60 b800c7e1
	ldrsh    r0, [r7, #8]             ; 0208DA64 f800d7e1
	cmp      r0, #6                   ; 0208DA68 060050e3
	movgt    r0, #6                   ; 0208DA6C 0600a0c3
	strhgt   r0, [r7, #8]             ; 0208DA70 b800c7c1
	bgt      .loc_0208DA80            ; 0208DA74 010000ca
	cmp      r0, #0                   ; 0208DA78 000050e3
	strhlt   r4, [r7, #8]             ; 0208DA7C b840c7b1
.loc_0208DA80:
	ldrsh    r1, [r7, #6]             ; 0208DA80 f610d7e1
	; ptr 0x02121CFC
	ldr      r0, [pc, #0x128]         ; 0208DA84 28019fe5
	ldr      r0, [r0, r1, lsl #3]     ; 0208DA88 810190e7
	bl       ResourceRefAcquire       ; 0208DA8C a6ecffeb
	ldr      r1, [r6, #0x18]          ; 0208DA90 181096e5
	ldr      r3, [r6, #0x10]          ; 0208DA94 103096e5
	ldr      r2, [r6, #0x14]          ; 0208DA98 142096e5
	ldr      r5, [pc, #0x114]         ; 0208DA9C 14519fe5
	and      r0, r1, #0xff            ; 0208DAA0 ff0001e2
	cmp      r0, #0x7f                ; 0208DAA4 7f0050e3
	strb     r1, [sp, #0x1c]          ; 0208DAA8 1c10cde5
	movhs    r0, #0x7f                ; 0208DAAC 7f00a023
	str      r5, [sp, #4]             ; 0208DAB0 04508de5
	str      r3, [sp, #8]             ; 0208DAB4 08308de5
	str      r2, [sp, #0xc]           ; 0208DAB8 0c208de5
	strbhs   r0, [sp, #0x1c]          ; 0208DABC 1c00cd25
	bhs      .loc_0208DACC            ; 0208DAC0 0100002a
	cmp      r0, #0                   ; 0208DAC4 000050e3
	strbeq   r4, [sp, #0x1c]          ; 0208DAC8 1c40cd05
.loc_0208DACC:
	ldr      r1, [r6, #0x1c]          ; 0208DACC 1c1096e5
	and      r0, r1, #0xff            ; 0208DAD0 ff0001e2
	cmp      r0, #3                   ; 0208DAD4 030050e3
	strb     r1, [sp, #0x1d]          ; 0208DAD8 1d10cde5
	movhs    r0, #3                   ; 0208DADC 0300a023
	strbhs   r0, [sp, #0x1d]          ; 0208DAE0 1d00cd25
	bhs      .loc_0208DAF0            ; 0208DAE4 0100002a
	cmp      r0, #0                   ; 0208DAE8 000050e3
	strbeq   r4, [sp, #0x1d]          ; 0208DAEC 1d40cd05
.loc_0208DAF0:
	ldr      r0, [r6, #0x20]          ; 0208DAF0 200096e5
	and      r5, r0, #0xff            ; 0208DAF4 ff5000e2
	cmp      r5, #0xf                 ; 0208DAF8 0f0055e3
	movhs    r5, #0xf                 ; 0208DAFC 0f50a023
	bhs      .loc_0208DB0C            ; 0208DB00 0100002a
	cmp      r5, #0                   ; 0208DB04 000055e3
	moveq    r5, #0                   ; 0208DB08 0050a003
.loc_0208DB0C:
	ldr      r0, [r6, #4]             ; 0208DB0C 040096e5
	mov      r2, r5                   ; 0208DB10 0520a0e1
	tst      r0, #2                   ; 0208DB14 020010e3
	ldrne    r0, [sp, #4]             ; 0208DB18 04009d15
	orrne    r0, r0, #0x20000         ; 0208DB1C 02088013
	strne    r0, [sp, #4]             ; 0208DB20 04008d15
	ldr      r1, [sp, #4]             ; 0208DB24 04109de5
	ldr      r0, [r6]                 ; 0208DB28 000096e5
	orr      r1, r1, #0x80000000      ; 0208DB2C 021181e3
	str      r1, [sp, #4]             ; 0208DB30 04108de5
	cmp      r0, #0                   ; 0208DB34 000050e3
	add      r0, sp, #4               ; 0208DB38 04008de2
	str      r0, [sp]                 ; 0208DB3C 00008de5
	mov      r1, #0                   ; 0208DB40 0010a0e3
	ldrsh    r3, [r7, #8]             ; 0208DB44 f830d7e1
	; ptr 0x02121D2C
	ldr      r0, [pc, #0x6c]          ; 0208DB48 6c009fe5
	movne    r1, #1                   ; 0208DB4C 0110a013
	ldr      r0, [r0, r3, lsl #3]     ; 0208DB50 830190e7
	mov      r3, r4                   ; 0208DB54 0430a0e1
	bl       ObjCreate                ; 0208DB58 93dbffeb
	sub      r1, r4, #1               ; 0208DB5C 011044e2
	cmp      r0, r1                   ; 0208DB60 010050e1
	str      r0, [r7, #0xc]           ; 0208DB64 0c0087e5
	addeq    sp, sp, #0x28            ; 0208DB68 28d08d02
	moveq    r0, r4                   ; 0208DB6C 0400a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 0208DB70 f880bd08
	ldrsh    r1, [r7, #6]             ; 0208DB74 f610d7e1
	; ptr 0x02121D00
	ldr      r0, [pc, #0x40]          ; 0208DB78 40009fe5
	lsl      r1, r1, #3               ; 0208DB7C 8111a0e1
	ldrsb    r0, [r0, r1]             ; 0208DB80 d10090e1
	bl       Sub_02088E44             ; 0208DB84 aeecffeb
	movs     r3, r0                   ; 0208DB88 0030b0e1
	addeq    sp, sp, #0x28            ; 0208DB8C 28d08d02
	moveq    r0, r4                   ; 0208DB90 0400a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 0208DB94 f880bd08
	ldr      r0, [r6]                 ; 0208DB98 000096e5
	lsl      r1, r5, #4               ; 0208DB9C 0512a0e1
	mov      r2, #0x10                ; 0208DBA0 1020a0e3
	bl       Sub_0207F60C             ; 0208DBA4 98c6ffeb
	mov      r0, #1                   ; 0208DBA8 0100a0e3
	add      sp, sp, #0x28            ; 0208DBAC 28d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0208DBB0 f880bde8
	.word    0x02121CFC          ; 0208DBB4
	.word    0x40010061          ; 0208DBB8
	.word    0x02121D2C          ; 0208DBBC
	.word    0x02121D00          ; 0208DBC0


Sub_0208DBC4::
; General logic (not yet identified)
; arm at 0x0208DBC4, 0x2C bytes
; calls: ObjDestroy, ResourceRefRelease
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0208DBC4 10402de9
	mov      r4, r0                   ; 0208DBC8 0040a0e1
	ldr      r0, [r4, #0xc]           ; 0208DBCC 0c0094e5
	bl       ObjDestroy               ; 0208DBD0 73dcffeb
	ldrsh    r1, [r4, #6]             ; 0208DBD4 f610d4e1
	; ptr 0x02121CFC
	ldr      r0, [pc, #0xc]           ; 0208DBD8 0c009fe5
	ldr      r0, [r0, r1, lsl #3]     ; 0208DBDC 810190e7
	bl       ResourceRefRelease       ; 0208DBE0 6fecffeb
	mov      r0, #1                   ; 0208DBE4 0100a0e3
	pop      {r4, pc}                 ; 0208DBE8 1080bde8
	.word    0x02121CFC          ; 0208DBEC


Sub_0208DBF0::
; General logic (not yet identified)
; arm at 0x0208DBF0, 0x8C bytes
; calls: Sub_0208DC7C
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0208DBF0 f0402de9
	sub      sp, sp, #0x2c            ; 0208DBF4 2cd04de2
	mov      r3, #5                   ; 0208DBF8 0530a0e3
	str      r3, [sp, #8]             ; 0208DBFC 08308de5
	ldr      r3, [r0, #0xc]           ; 0208DC00 0c3090e5
	; ptr 0x02121D30
	ldr      r5, [pc, #0xbc]          ; 0208DC04 bc509fe5
	str      r3, [sp, #0xc]           ; 0208DC08 0c308de5
	ldrsh    r6, [r0, #8]             ; 0208DC0C f860d0e1
	; ptr 0x02121D32
	ldr      r3, [pc, #0xb4]          ; 0208DC10 b4309fe5
	; ptr 0x02121D01
	ldr      r4, [pc, #0xb4]          ; 0208DC14 b4409fe5
	lsl      r6, r6, #3               ; 0208DC18 8661a0e1
	ldrsh    r5, [r5, r6]             ; 0208DC1C f65095e1
	ldrsh    r3, [r3, r6]             ; 0208DC20 f63093e1
	; ptr 0x02121D02
	ldr      ip, [pc, #0xa8]          ; 0208DC24 a8c09fe5
	str      r5, [sp, #0x10]          ; 0208DC28 10508de5
	str      r3, [sp, #0x14]          ; 0208DC2C 14308de5
	ldrsh    r6, [r0, #6]             ; 0208DC30 f660d0e1
	; ptr 0x02121D03
	ldr      r3, [pc, #0x9c]          ; 0208DC34 9c309fe5
	; ptr 0x02121CFC
	ldr      r5, [pc, #0x9c]          ; 0208DC38 9c509fe5
	lsl      r7, r6, #3               ; 0208DC3C 8671a0e1
	ldrsb    r4, [r4, r7]             ; 0208DC40 d74094e1
	ldrsb    lr, [ip, r7]             ; 0208DC44 d7e09ce1
	ldrsb    r3, [r3, r7]             ; 0208DC48 d73093e1
	ldr      r5, [r5, r6, lsl #3]     ; 0208DC4C 865195e7
	mov      ip, #0x8800              ; 0208DC50 22cba0e3
	str      r5, [sp, #0x18]          ; 0208DC54 18508de5
	str      r4, [sp, #0x1c]          ; 0208DC58 1c408de5
	str      lr, [sp, #0x20]          ; 0208DC5C 20e08de5
	strh     ip, [sp, #0x24]          ; 0208DC60 b4c2cde1
	strh     r3, [sp, #0x2a]          ; 0208DC64 ba32cde1
	cmp      r1, #0                   ; 0208DC68 000051e3
	blt      Sub_0208DC7C             ; 0208DC6C 020000ba
	cmp      r1, #0xf                 ; 0208DC70 0f0051e3
	andle    r1, r1, #0xff            ; 0208DC74 ff1001d2
	strle    r1, [sp, #0x1c]          ; 0208DC78 1c108dd5


Sub_0208DC7C::
; General logic (not yet identified)
; arm at 0x0208DC7C, 0x64 bytes
; calls: Sub_02088448
; called from 1 known site(s)
	.arm
	ldrh     r0, [r0, #4]             ; 0208DC7C b400d0e1
	mov      r1, #0                   ; 0208DC80 0010a0e3
	mov      r3, r1                   ; 0208DC84 0130a0e1
	tst      r0, #1                   ; 0208DC88 010010e3
	ldrhne   r0, [sp, #0x24]          ; 0208DC8C b402dd11
	orrne    r0, r0, #1               ; 0208DC90 01008013
	strhne   r0, [sp, #0x24]          ; 0208DC94 b402cd11
	cmp      r2, #0                   ; 0208DC98 000052e3
	ldreq    r0, [sp, #8]             ; 0208DC9C 08009d05
	orreq    r0, r0, #2               ; 0208DCA0 02008003
	streq    r0, [sp, #8]             ; 0208DCA4 08008d05
	mvn      r0, #0                   ; 0208DCA8 0000e0e3
	stm      sp, {r0, r2}             ; 0208DCAC 05008de8
	add      r0, sp, #8               ; 0208DCB0 08008de2
	mov      r2, r1                   ; 0208DCB4 0120a0e1
	bl       Sub_02088448             ; 0208DCB8 e2e9ffeb
	mov      r0, #1                   ; 0208DCBC 0100a0e3
	add      sp, sp, #0x2c            ; 0208DCC0 2cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0208DCC4 f080bde8
	.word    0x02121D30          ; 0208DCC8
	.word    0x02121D32          ; 0208DCCC
	.word    0x02121D01          ; 0208DCD0
	.word    0x02121D02          ; 0208DCD4
	.word    0x02121D03          ; 0208DCD8
	.word    0x02121CFC          ; 0208DCDC


Sub_0208DCE0::
; General logic (not yet identified)
; arm at 0x0208DCE0, 0x64 bytes
; calls: Strcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0208DCE0 10402de9
	ldr      r4, [pc, #0x40]          ; 0208DCE4 40409fe5
	ldrb     ip, [sp, #8]             ; 0208DCE8 08c0dde5
	str      r0, [r4, #0x44]          ; 0208DCEC 440084e5
	str      r1, [r4, #0x48]          ; 0208DCF0 481084e5
	str      r2, [r4, #0x4c]          ; 0208DCF4 4c2084e5
	ldrb     r0, [sp, #0xc]           ; 0208DCF8 0c00dde5
	strb     ip, [r4, #0x40]          ; 0208DCFC 40c0c4e5
	ldrb     r2, [sp, #0x10]          ; 0208DD00 1020dde5
	strb     r0, [r4, #0x41]          ; 0208DD04 4100c4e5
	mov      r0, r4                   ; 0208DD08 0400a0e1
	mov      r1, r3                   ; 0208DD0C 0310a0e1
	strb     r2, [r4, #0x42]          ; 0208DD10 4220c4e5
	bl       Strcpy                   ; 0208DD14 c833feeb
	ldr      r1, [sp, #0x18]          ; 0208DD18 18109de5
	ldrsh    r0, [sp, #0x14]          ; 0208DD1C f401dde1
	str      r1, [r4, #0x50]          ; 0208DD20 501084e5
	strh     r0, [r4, #0x54]          ; 0208DD24 b405c4e1
	pop      {r4, pc}                 ; 0208DD28 1080bde8
	.word    0x022312A8          ; 0208DD2C
	.word    0xE59F2008          ; 0208DD30
	.word    0xE5820428          ; 0208DD34
	.word    0xE582142C          ; 0208DD38
	.word    0xE12FFF1E          ; 0208DD3C
	.word    0x02232300          ; 0208DD40


BtleffSlotStart::
; Starts a BTLEFFPK FRMD effect in a slot: copies the pack entry header (0x14
; bytes) and its 12-byte frame table into the slot.
; arm at 0x0208DD44, 0x140 bytes
; calls: Sub_0208DE84, FsLoadFile, MiCpuCopy8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208DD44 f8432de9
	mov      r4, #0x274               ; 0208DD48 9d4fa0e3
	mul      r7, r1, r4               ; 0208DD4C 910407e0
	ldr      r4, [pc, #0xf4]          ; 0208DD50 f4409fe5
	mov      r6, r0                   ; 0208DD54 0060a0e1
	ldr      r0, [r4, r7]             ; 0208DD58 070094e7
	mov      sb, r2                   ; 0208DD5C 0290a0e1
	mov      r8, r3                   ; 0208DD60 0380a0e1
	cmp      r0, #0                   ; 0208DD64 000050e3
	beq      .loc_0208DD74            ; 0208DD68 0100000a
	mov      r0, r1                   ; 0208DD6C 0100a0e1
	bl       Sub_0208DE84             ; 0208DD70 430000eb
.loc_0208DD74:
	ldr      r4, [pc, #0xd4]          ; 0208DD74 d4409fe5
	ldr      r5, [pc, #0xcc]          ; 0208DD78 cc509fe5
	mov      r1, r6                   ; 0208DD7C 0610a0e1
	mov      r0, r4                   ; 0208DD80 0400a0e1
	add      r6, r5, r7               ; 0208DD84 076085e0
	bl       FsLoadFile               ; 0208DD88 08f1ffeb
	str      r0, [r5, r7]             ; 0208DD8C 070085e7
	add      r0, r0, #4               ; 0208DD90 040080e2
	add      r1, r6, #4               ; 0208DD94 041086e2
	mov      r2, #0x14                ; 0208DD98 1420a0e3
	bl       MiCpuCopy8               ; 0208DD9C d7e8fdeb
	ldr      r0, [pc, #0xac]          ; 0208DDA0 ac009fe5
	ldr      r3, [r5, r7]             ; 0208DDA4 073095e7
	ldr      r1, [r0, r7]             ; 0208DDA8 071090e7
	mov      r0, #0xc                 ; 0208DDAC 0c00a0e3
	mul      r2, r1, r0               ; 0208DDB0 910002e0
	add      r0, r3, #0x18            ; 0208DDB4 180083e2
	add      r1, r6, #0x18            ; 0208DDB8 181086e2
	bl       MiCpuCopy8               ; 0208DDBC cfe8fdeb
	ldr      r0, [pc, #0x90]          ; 0208DDC0 90009fe5
	ldr      r2, [pc, #0x90]          ; 0208DDC4 90209fe5
	ldr      r1, [r0, r7]             ; 0208DDC8 071090e7
	ldr      r0, [sp, #0x20]          ; 0208DDCC 20009de5
	add      r5, sb, r1               ; 0208DDD0 015089e0
	str      r5, [r2, r7]             ; 0208DDD4 075082e7
	ldr      r1, [pc, #0x80]          ; 0208DDD8 80109fe5
	ldr      r2, [pc, #0x80]          ; 0208DDDC 80209fe5
	ldr      r1, [r1, r7]             ; 0208DDE0 071091e7
	mov      r3, #0                   ; 0208DDE4 0030a0e3
	add      r5, r8, r1               ; 0208DDE8 015088e0
	str      r5, [r2, r7]             ; 0208DDEC 075082e7
	ldr      r1, [pc, #0x70]          ; 0208DDF0 70109fe5
	mov      r5, #1                   ; 0208DDF4 0150a0e3
	strh     r5, [r1, r7]             ; 0208DDF8 b75081e1
	ldr      r2, [pc, #0x68]          ; 0208DDFC 68209fe5
	ldr      r1, [pc, #0x68]          ; 0208DE00 68109fe5
	strh     r3, [r2, r7]             ; 0208DE04 b73082e1
	strh     r3, [r1, r7]             ; 0208DE08 b73081e1
	sub      r1, r3, #1               ; 0208DE0C 011043e2
	ldr      r2, [pc, #0x5c]          ; 0208DE10 5c209fe5
	ldr      r3, [pc, #0x5c]          ; 0208DE14 5c309fe5
	strh     r1, [r2, r7]             ; 0208DE18 b71082e1
	ldrsh    r2, [r2, r7]             ; 0208DE1C f72092e1
	ldr      r1, [pc, #0x54]          ; 0208DE20 54109fe5
	cmp      r0, #0                   ; 0208DE24 000050e3
	strh     r2, [r3, r7]             ; 0208DE28 b72083e1
	strh     r2, [r1, r7]             ; 0208DE2C b72081e1
	ldr      r1, [r4, #0x48]          ; 0208DE30 481094e5
	ldr      r2, [pc, #0x44]          ; 0208DE34 44209fe5
	str      r1, [r2, r7]             ; 0208DE38 071082e7
	ldrne    r0, [r4, #0x4c]          ; 0208DE3C 4c009415
	strne    r0, [r2, r7]             ; 0208DE40 07008217
	mov      r0, #1                   ; 0208DE44 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208DE48 f883bde8
	.word    0x02231300          ; 0208DE4C
	.word    0x022312A8          ; 0208DE50
	.word    0x02231304          ; 0208DE54
	.word    0x02231308          ; 0208DE58
	.word    0x02231560          ; 0208DE5C
	.word    0x0223130C          ; 0208DE60
	.word    0x02231564          ; 0208DE64
	.word    0x02231558          ; 0208DE68
	.word    0x0223155A          ; 0208DE6C
	.word    0x0223155C          ; 0208DE70
	.word    0x0223156C          ; 0208DE74
	.word    0x0223156A          ; 0208DE78
	.word    0x02231568          ; 0208DE7C
	.word    0x02231570          ; 0208DE80


Sub_0208DE84::
; Uses multiply instructions
; arm at 0x0208DE84, 0x48 bytes
; calls: AllocCountDec, HeapFree
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0208DE84 70402de9
	mov      r1, #0x274               ; 0208DE88 9d1fa0e3
	mul      r4, r0, r1               ; 0208DE8C 900104e0
	ldr      r5, [pc, #0x2c]          ; 0208DE90 2c509fe5
	ldr      r6, [r5, r4]             ; 0208DE94 046095e7
	cmp      r6, #0                   ; 0208DE98 000056e3
	popeq    {r4, r5, r6, pc}         ; 0208DE9C 7080bd08
	beq      .loc_0208DEA8            ; 0208DEA0 0000000a
	bl       AllocCountDec            ; 0208DEA4 a1b0ffeb
.loc_0208DEA8:
	ldr      r0, [pc, #0x18]          ; 0208DEA8 18009fe5
	mov      r1, r6                   ; 0208DEAC 0610a0e1
	ldr      r0, [r0]                 ; 0208DEB0 000090e5
	bl       HeapFree                 ; 0208DEB4 106afeeb
	mov      r0, #0                   ; 0208DEB8 0000a0e3
	str      r0, [r5, r4]             ; 0208DEBC 040085e7
	pop      {r4, r5, r6, pc}         ; 0208DEC0 7080bde8
	.word    0x02231300          ; 0208DEC4
	.word    0x02173614          ; 0208DEC8


BtleffSlotsBusy::
; Returns 1 while any effect slot is playing (BTLEFF op 7 waits on this).
; arm at 0x0208DECC, 0xC bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x50]          ; 0208DECC 50209fe5
	mov      r3, #0                   ; 0208DED0 0030a0e3
	mov      r1, #0x274               ; 0208DED4 9d1fa0e3


Sub_0208DED8::
; Uses multiply instructions
; arm at 0x0208DED8, 0x50 bytes
; calls: Sub_0208DED8
; called from 1 known site(s)
	.arm
	mla      r0, r3, r1, r2           ; 0208DED8 932120e0
	add      r0, r0, #0x200           ; 0208DEDC 020c80e2
	ldrsh    r0, [r0, #0x58]          ; 0208DEE0 f805d0e1
	cmp      r0, #0                   ; 0208DEE4 000050e3
	movne    r0, #1                   ; 0208DEE8 0100a013
	bxne     lr                       ; 0208DEEC 1eff2f11
	add      r0, r2, r3, lsl #1       ; 0208DEF0 830082e0
	add      r0, r0, #0x1300          ; 0208DEF4 130c80e2
	ldrsh    r0, [r0, #0xa0]          ; 0208DEF8 f00ad0e1
	cmp      r0, #0                   ; 0208DEFC 000050e3
	movne    r0, #1                   ; 0208DF00 0100a013
	bxne     lr                       ; 0208DF04 1eff2f11
	add      r0, r3, #1               ; 0208DF08 010083e2
	lsl      r0, r0, #0x10            ; 0208DF0C 0008a0e1
	asr      r3, r0, #0x10            ; 0208DF10 4038a0e1
	cmp      r3, #8                   ; 0208DF14 080053e3
	blt      Sub_0208DED8             ; 0208DF18 eeffffba
	mov      r0, #0                   ; 0208DF1C 0000a0e3
	bx       lr                       ; 0208DF20 1eff2fe1
	.word    0x02231300          ; 0208DF24


Sub_0208DF28::
; General logic (not yet identified)
; arm at 0x0208DF28, 0x24 bytes
; calls: BtleffSpawnSprite
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0208DF28 10402de9
	mov      r4, r1                   ; 0208DF2C 0140a0e1
	bl       BtleffSpawnSprite        ; 0208DF30 f10200eb
	ldr      r0, [pc, #0xc]           ; 0208DF34 0c009fe5
	lsl      r1, r4, #1               ; 0208DF38 8410a0e1
	mov      r2, #1                   ; 0208DF3C 0120a0e3
	strh     r2, [r0, r1]             ; 0208DF40 b12080e1
	pop      {r4, pc}                 ; 0208DF44 1080bde8
	.word    0x022326A0          ; 0208DF48


Sub_0208DF4C::
; Leaf function (calls nothing)
; arm at 0x0208DF4C, 0x18 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0208DF4C f8402de9
	mov      r7, #0                   ; 0208DF50 0070a0e3
	ldr      r6, [pc, #0x6c]          ; 0208DF54 6c609fe5
	mov      r4, r7                   ; 0208DF58 0740a0e1
	mvn      ip, #0                   ; 0208DF5C 00c0e0e3
	mov      r0, #0x274               ; 0208DF60 9d0fa0e3


Sub_0208DF64::
; Uses multiply instructions
; arm at 0x0208DF64, 0x68 bytes
; calls: Sub_0208DF64
; called from 1 known site(s)
	.arm
	mul      r5, r7, r0               ; 0208DF64 970005e0
	add      r2, r6, r5               ; 0208DF68 052086e0
	add      r1, r2, #0x200           ; 0208DF6C 021c82e2
	strh     r4, [r1, #0x58]          ; 0208DF70 b845c1e1
	str      r4, [r2, #0x264]         ; 0208DF74 644282e5
	str      r4, [r2, #0x260]         ; 0208DF78 604282e5
	strh     r4, [r1, #0x5a]          ; 0208DF7C ba45c1e1
	strh     r4, [r1, #0x5c]          ; 0208DF80 bc45c1e1
	strh     r4, [r1, #0x6c]          ; 0208DF84 bc46c1e1
	ldrsh    r3, [r1, #0x6c]          ; 0208DF88 fc36d1e1
	add      r2, r7, #1               ; 0208DF8C 012087e2
	add      lr, r6, r7, lsl #1       ; 0208DF90 87e086e0
	strh     r3, [r1, #0x6a]          ; 0208DF94 ba36c1e1
	strh     r3, [r1, #0x68]          ; 0208DF98 b836c1e1
	lsl      r1, r2, #0x10            ; 0208DF9C 0218a0e1
	add      r3, r6, r7, lsl #2       ; 0208DFA0 073186e0
	asr      r7, r1, #0x10            ; 0208DFA4 4178a0e1
	str      r4, [r6, r5]             ; 0208DFA8 054086e7
	add      r1, lr, #0x1300          ; 0208DFAC 131c8ee2
	strh     r4, [r1, #0xa0]          ; 0208DFB0 b04ac1e1
	add      r1, r3, #0x1000          ; 0208DFB4 011a83e2
	str      ip, [r1, #0x3b0]         ; 0208DFB8 b0c381e5
	cmp      r7, #8                   ; 0208DFBC 080057e3
	blt      Sub_0208DF64             ; 0208DFC0 e7ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 0208DFC4 f880bde8
	.word    0x02231300          ; 0208DFC8


Sub_0208DFCC::
; General logic (not yet identified)
; arm at 0x0208DFCC, 0x8 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0208DFCC 10402de9
	mov      r4, #0                   ; 0208DFD0 0040a0e3


Sub_0208DFD4::
; General logic (not yet identified)
; arm at 0x0208DFD4, 0x2C bytes
; calls: Sub_0208EBB8, Sub_0208DE84, Sub_0208DFD4, Sub_0208DF4C
; called from 1 known site(s)
	.arm
	mov      r0, r4                   ; 0208DFD4 0400a0e1
	bl       Sub_0208EBB8             ; 0208DFD8 f60200eb
	mov      r0, r4                   ; 0208DFDC 0400a0e1
	bl       Sub_0208DE84             ; 0208DFE0 a7ffffeb
	add      r0, r4, #1               ; 0208DFE4 010084e2
	lsl      r0, r0, #0x10            ; 0208DFE8 0008a0e1
	lsr      r4, r0, #0x10            ; 0208DFEC 2048a0e1
	cmp      r4, #8                   ; 0208DFF0 080054e3
	blo      Sub_0208DFD4             ; 0208DFF4 f6ffff3a
	bl       Sub_0208DF4C             ; 0208DFF8 d3ffffeb
	pop      {r4, pc}                 ; 0208DFFC 1080bde8


BtleffSlotsTick::
; Per-frame tick of the 8 BTLEFFPK effect slots (0x274 bytes each at
; 0x02231300). The frame timer at 0x0208E104 (add r0,r0,#1) advances a frame
; when duration < ticks>>1.
; arm at 0x0208E000, 0x50 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0208E000 f04f2de9
	sub      sp, sp, #0x34            ; 0208E004 34d04de2
	; ptr 0x02121DD4
	ldr      r6, [pc, #0x25c]         ; 0208E008 5c629fe5
	add      r4, sp, #0xc             ; 0208E00C 0c408de2
	ldm      r6!, {r0, r1, r2, r3}    ; 0208E010 0f00b6e8
	mov      r5, r4                   ; 0208E014 0450a0e1
	stm      r4!, {r0, r1, r2, r3}    ; 0208E018 0f00a4e8
	ldm      r6!, {r0, r1, r2, r3}    ; 0208E01C 0f00b6e8
	mov      r8, #0                   ; 0208E020 0080a0e3
	stm      r4!, {r0, r1, r2, r3}    ; 0208E024 0f00a4e8
	ldm      r6, {r0, r1}             ; 0208E028 030096e8
	stm      r4, {r0, r1}             ; 0208E02C 030084e8
	ldr      r0, [sp, #0x30]          ; 0208E030 30009de5
	ldr      r4, [pc, #0x234]         ; 0208E034 34429fe5
	str      r0, [sp, #8]             ; 0208E038 08008de5
	ldr      r0, [sp, #0x2c]          ; 0208E03C 2c009de5
	ldr      fp, [pc, #0x22c]         ; 0208E040 2cb29fe5
	str      r0, [sp, #4]             ; 0208E044 04008de5
	mov      sl, r8                   ; 0208E048 08a0a0e1
	mov      sb, r8                   ; 0208E04C 0890a0e1


Sub_0208E050::
; Uses multiply instructions
; arm at 0x0208E050, 0x138 bytes
; calls: CacheMpu_02079258, Sub_0207FEC4, Sub_0208E188, Sub_0208E3C8, Sub_0208DE84
; called from 1 known site(s)
	.arm
	mov      r0, #0x274               ; 0208E050 9d0fa0e3
	mla      r6, r8, r0, r4           ; 0208E054 984026e0
	add      r0, r6, #0x200           ; 0208E058 020c86e2
	ldrsh    r0, [r0, #0x58]          ; 0208E05C f805d0e1
	cmp      r0, #1                   ; 0208E060 010050e3
	beq      .loc_0208E074            ; 0208E064 0200000a
	cmp      r0, #2                   ; 0208E068 020050e3
	beq      .loc_0208E0F0            ; 0208E06C 1f00000a
	b        Sub_0208E188             ; 0208E070 440000ea
.loc_0208E074:
	; func pointer
	ldr      r0, [pc, #0x1fc]         ; 0208E074 fc019fe5
	mov      r1, #0                   ; 0208E078 0010a0e3
	bl       CacheMpu_02079258        ; 0208E07C 75acffeb
	mov      r0, #0x274               ; 0208E080 9d0fa0e3
	mla      r7, r8, r0, r4           ; 0208E084 984027e0
	add      r0, r7, #0x200           ; 0208E088 020c87e2
	ldrh     ip, [r0, #0x5c]          ; 0208E08C bcc5d0e1
	mov      r1, #0xc                 ; 0208E090 0c10a0e3
	ldr      r2, [fp, #0x48]          ; 0208E094 48209be5
	mla      r3, ip, r1, r7           ; 0208E098 9c7123e0
	ldrsh    lr, [r3, #0x22]          ; 0208E09C f2e2d3e1
	mov      ip, #0x64                ; 0208E0A0 64c0a0e3
	mov      r0, #0                   ; 0208E0A4 0000a0e3
	smulbb   lr, lr, ip               ; 0208E0A8 8e0c6ee1
	asr      ip, lr, #3               ; 0208E0AC cec1a0e1
	add      ip, lr, ip, lsr #28      ; 0208E0B0 2cce8ee0
	asr      ip, ip, #4               ; 0208E0B4 4cc2a0e1
	str      ip, [sp]                 ; 0208E0B8 00c08de5
	ldrsh    ip, [r3, #0x20]          ; 0208E0BC f0c2d3e1
	mov      r3, #0x64                ; 0208E0C0 6430a0e3
	add      r2, r5, r2, lsl #3       ; 0208E0C4 822185e0
	smulbb   ip, ip, r3               ; 0208E0C8 8c036ce1
	asr      r3, ip, #3               ; 0208E0CC cc31a0e1
	add      r3, ip, r3, lsr #28      ; 0208E0D0 233e8ce0
	asr      r3, r3, #4               ; 0208E0D4 4332a0e1
	ldm      r2, {r1, r2}             ; 0208E0D8 060092e8
	bl       Sub_0207FEC4             ; 0208E0DC 78c7ffeb
	add      r0, r7, #0x200           ; 0208E0E0 020c87e2
	ldrsh    r1, [r0, #0x58]          ; 0208E0E4 f815d0e1
	add      r1, r1, #1               ; 0208E0E8 011081e2
	strh     r1, [r0, #0x58]          ; 0208E0EC b815c0e1
.loc_0208E0F0:
	mov      r0, #0x274               ; 0208E0F0 9d0fa0e3
	mla      r1, r8, r0, r4           ; 0208E0F4 984021e0
	add      r3, r1, #0x200           ; 0208E0F8 023c81e2
	ldrh     r0, [r3, #0x5a]          ; 0208E0FC ba05d3e1
	mov      r2, #0xc                 ; 0208E100 0c20a0e3
	add      r0, r0, #1               ; 0208E104 010080e2
	strh     r0, [r3, #0x5a]          ; 0208E108 ba05c3e1
	ldrh     r7, [r3, #0x5c]          ; 0208E10C bc75d3e1
	ldrh     r0, [r3, #0x5a]          ; 0208E110 ba05d3e1
	mla      r2, r7, r2, r1           ; 0208E114 971222e0
	ldrsh    r2, [r2, #0x18]          ; 0208E118 f821d2e1
	cmp      r2, r0, asr #1           ; 0208E11C c00052e1
	bge      Sub_0208E188             ; 0208E120 180000aa
	strh     sl, [r3, #0x5a]          ; 0208E124 baa5c3e1
	mov      r0, #1                   ; 0208E128 0100a0e3
	strh     r0, [r3, #0x58]          ; 0208E12C b805c3e1
	ldrh     r0, [r3, #0x5c]          ; 0208E130 bc05d3e1
	add      r0, r0, #1               ; 0208E134 010080e2
	strh     r0, [r3, #0x5c]          ; 0208E138 bc05c3e1
	ldrh     r2, [r3, #0x5c]          ; 0208E13C bc25d3e1
	ldr      r0, [r1, #4]             ; 0208E140 040091e5
	cmp      r2, r0                   ; 0208E144 000052e1
	blo      Sub_0208E188             ; 0208E148 0e00003a
	add      r0, r6, #0x200           ; 0208E14C 020c86e2
	strh     sl, [r0, #0x58]          ; 0208E150 b8a5c0e1
	mov      r0, r8                   ; 0208E154 0800a0e1
	bl       Sub_0208E3C8             ; 0208E158 9a0000eb
	mov      r0, r8                   ; 0208E15C 0800a0e1
	bl       Sub_0208DE84             ; 0208E160 47ffffeb
	ldr      r1, [fp, #0x48]          ; 0208E164 48109be5
	mov      r0, sl                   ; 0208E168 0a00a0e1
	lsl      r2, r1, #1               ; 0208E16C 8120a0e1
	str      sl, [sp]                 ; 0208E170 00a08de5
	ldr      r1, [r5, r2, lsl #2]     ; 0208E174 021195e7
	add      r2, r5, r2, lsl #2       ; 0208E178 022185e0
	ldr      r2, [r2, #4]             ; 0208E17C 042092e5
	mov      r3, #0x64                ; 0208E180 6430a0e3
	bl       Sub_0207FEC4             ; 0208E184 4ec7ffeb


Sub_0208E188::
; General logic (not yet identified)
; arm at 0x0208E188, 0xF8 bytes
; calls: ObjSetPosition, ObjFlagsSet, Sub_0207FEC4, Sub_020850D8, Sub_0208EBB8, Sub_0208E050
; called from 1 known site(s)
	.arm
	add      r0, r4, r8, lsl #1       ; 0208E188 880084e0
	add      r0, r0, #0x1300          ; 0208E18C 130c80e2
	ldrsh    r0, [r0, #0xa0]          ; 0208E190 f00ad0e1
	cmp      r0, #1                   ; 0208E194 010050e3
	bne      .loc_0208E250            ; 0208E198 2c00001a
	add      r1, r4, r8, lsl #3       ; 0208E19C 881184e0
	add      r2, r1, #0x1000          ; 0208E1A0 012a81e2
	ldr      r1, [r2, #0x3d0]         ; 0208E1A4 d01392e5
	ldr      r3, [r2, #0x3d4]         ; 0208E1A8 d43392e5
	ldr      r2, [pc, #0xc8]          ; 0208E1AC c8209fe5
	add      r0, r4, r8, lsl #2       ; 0208E1B0 080184e0
	ldr      r6, [r2, #0x428]         ; 0208E1B4 286492e5
	add      r0, r0, #0x1000          ; 0208E1B8 010a80e2
	ldr      r2, [r2, #0x42c]         ; 0208E1BC 2c2492e5
	ldr      r0, [r0, #0x3b0]         ; 0208E1C0 b00390e5
	sub      r1, r1, r6               ; 0208E1C4 061041e0
	sub      r2, r3, r2               ; 0208E1C8 022043e0
	bl       ObjSetPosition           ; 0208E1CC 24dbffeb
	add      r0, r4, r8, lsl #2       ; 0208E1D0 080184e0
	add      r0, r0, #0x1000          ; 0208E1D4 010a80e2
	ldr      r0, [r0, #0x3b0]         ; 0208E1D8 b00390e5
	mov      r1, #0x10                ; 0208E1DC 1010a0e3
	bl       ObjFlagsSet              ; 0208E1E0 a7dbffeb
	mov      r0, #0x64                ; 0208E1E4 6400a0e3
	str      r0, [sp]                 ; 0208E1E8 00008de5
	ldr      r1, [sp, #4]             ; 0208E1EC 04109de5
	ldr      r2, [sp, #8]             ; 0208E1F0 08209de5
	mov      r0, sb                   ; 0208E1F4 0900a0e1
	mov      r3, #0x32                ; 0208E1F8 3230a0e3
	bl       Sub_0207FEC4             ; 0208E1FC 30c7ffeb
	add      r0, r4, r8, lsl #2       ; 0208E200 080184e0
	add      r0, r0, #0x1000          ; 0208E204 010a80e2
	ldr      r0, [r0, #0x3b0]         ; 0208E208 b00390e5
	bl       Sub_020850D8             ; 0208E20C b1dbffeb
	tst      r0, #0x40                ; 0208E210 400010e3
	beq      .loc_0208E250            ; 0208E214 0d00000a
	mov      r0, r8                   ; 0208E218 0800a0e1
	bl       Sub_0208EBB8             ; 0208E21C 650200eb
	add      r0, r4, r8, lsl #1       ; 0208E220 880084e0
	add      r0, r0, #0x1300          ; 0208E224 130c80e2
	strh     sb, [r0, #0xa0]          ; 0208E228 b09ac0e1
	ldr      r1, [fp, #0x48]          ; 0208E22C 48109be5
	mov      r0, sb                   ; 0208E230 0900a0e1
	lsl      r2, r1, #1               ; 0208E234 8120a0e1
	str      sb, [sp]                 ; 0208E238 00908de5
	ldr      r1, [r5, r2, lsl #2]     ; 0208E23C 021195e7
	add      r2, r5, r2, lsl #2       ; 0208E240 022185e0
	ldr      r2, [r2, #4]             ; 0208E244 042092e5
	mov      r3, #0x64                ; 0208E248 6430a0e3
	bl       Sub_0207FEC4             ; 0208E24C 1cc7ffeb
.loc_0208E250:
	add      r0, r8, #1               ; 0208E250 010088e2
	lsl      r0, r0, #0x10            ; 0208E254 0008a0e1
	lsr      r8, r0, #0x10            ; 0208E258 2088a0e1
	cmp      r8, #8                   ; 0208E25C 080058e3
	blo      Sub_0208E050             ; 0208E260 7affff3a
	add      sp, sp, #0x34            ; 0208E264 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0208E268 f08fbde8
	.word    0x02121DD4          ; 0208E26C
	.word    0x02231300          ; 0208E270
	.word    0x022312A8          ; 0208E274
	; func pointer -> Sub_0208E9EC
	.word    0x0208E9EC          ; 0208E278
	.word    0x02232300          ; 0208E27C


Sub_0208E280::
; Uses multiply instructions
; arm at 0x0208E280, 0xB4 bytes
; calls: Sub_0208E354, Sub_0208E334
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208E280 f8432de9
	mov      r4, #0x274               ; 0208E284 9d4fa0e3
	mul      lr, r0, r4               ; 0208E288 90040ee0
	ldr      r5, [sp, #0x24]          ; 0208E28C 24509de5
	mov      r4, #0                   ; 0208E290 0040a0e3
	ldr      ip, [pc, #0x124]         ; 0208E294 24c19fe5
	str      r4, [r5]                 ; 0208E298 004085e5
	ldr      r0, [pc, #0x120]         ; 0208E29C 20019fe5
	ldr      sb, [ip, lr]             ; 0208E2A0 0e909ce7
	ldr      r8, [r0, lr]             ; 0208E2A4 0e8090e7
	ldr      r6, [sp, #0x20]          ; 0208E2A8 20609de5
	add      r7, r8, sb               ; 0208E2AC 097088e0
	cmp      r7, #0x20                ; 0208E2B0 200057e3
	bhs      .loc_0208E300            ; 0208E2B4 1100002a
	cmp      r8, #0                   ; 0208E2B8 000058e3
	bge      .loc_0208E2E8            ; 0208E2BC 090000aa
	rsb      r7, r8, #0               ; 0208E2C0 007068e2
	str      r7, [r5]                 ; 0208E2C4 007085e5
	ldr      r5, [ip, lr]             ; 0208E2C8 0e509ce7
	ldr      r0, [r0, lr]             ; 0208E2CC 0e0090e7
	add      r0, r5, r0               ; 0208E2D0 000085e0
	str      r0, [r1]                 ; 0208E2D4 000081e5
	str      r4, [r2]                 ; 0208E2D8 004082e5
	str      r4, [r3]                 ; 0208E2DC 004083e5
	str      r4, [r6]                 ; 0208E2E0 004086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208E2E4 f883bde8
.loc_0208E2E8:
	str      sb, [r1]                 ; 0208E2E8 009081e5
	str      r4, [r2]                 ; 0208E2EC 004082e5
	ldr      r0, [r0, lr]             ; 0208E2F0 0e0090e7
	str      r0, [r3]                 ; 0208E2F4 000083e5
	str      r4, [r6]                 ; 0208E2F8 004086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208E2FC f883bde8
.loc_0208E300:
	cmp      r8, #0x20                ; 0208E300 200058e3
	blt      Sub_0208E354             ; 0208E304 120000ba
	cmp      r7, #0x3f                ; 0208E308 3f0057e3
	bls      Sub_0208E334             ; 0208E30C 0800009a
	str      r4, [r3]                 ; 0208E310 004083e5
	ldr      r3, [r0, lr]             ; 0208E314 0e3090e7
	sub      r3, r3, #0x20            ; 0208E318 203043e2
	str      r3, [r6]                 ; 0208E31C 003086e5
	str      r4, [r1]                 ; 0208E320 004081e5
	ldr      r0, [r0, lr]             ; 0208E324 0e0090e7
	rsb      r0, r0, #0x40            ; 0208E328 400060e2
	str      r0, [r2]                 ; 0208E32C 000082e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208E330 f883bde8


Sub_0208E334::
; Leaf function (calls nothing)
; arm at 0x0208E334, 0x20 bytes
; called from 1 known site(s)
	.arm
	str      r4, [r1]                 ; 0208E334 004081e5
	ldr      r1, [ip, lr]             ; 0208E338 0e109ce7
	str      r1, [r2]                 ; 0208E33C 001082e5
	str      r4, [r3]                 ; 0208E340 004083e5
	ldr      r0, [r0, lr]             ; 0208E344 0e0090e7
	sub      r0, r0, #0x20            ; 0208E348 200040e2
	str      r0, [r6]                 ; 0208E34C 000086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208E350 f883bde8


Sub_0208E354::
; Leaf function (calls nothing)
; arm at 0x0208E354, 0x74 bytes
; called from 1 known site(s)
	.arm
	cmp      r8, #0                   ; 0208E354 000058e3
	bge      .loc_0208E39C            ; 0208E358 0f0000aa
	cmp      r7, #0                   ; 0208E35C 000057e3
	strle    r4, [r1]                 ; 0208E360 004081d5
	strle    r4, [r2]                 ; 0208E364 004082d5
	strle    r4, [r3]                 ; 0208E368 004083d5
	strle    r4, [r6]                 ; 0208E36C 004086d5
	pople    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208E370 f883bdd8
	rsb      r7, r8, #0               ; 0208E374 007068e2
	str      r7, [r5]                 ; 0208E378 007085e5
	ldr      r5, [ip, lr]             ; 0208E37C 0e509ce7
	ldr      r0, [r0, lr]             ; 0208E380 0e0090e7
	add      r0, r5, r0               ; 0208E384 000085e0
	str      r0, [r1]                 ; 0208E388 000081e5
	str      r4, [r2]                 ; 0208E38C 004082e5
	str      r4, [r3]                 ; 0208E390 004083e5
	str      r4, [r6]                 ; 0208E394 004086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208E398 f883bde8
.loc_0208E39C:
	sub      r5, r7, #0x20            ; 0208E39C 205047e2
	str      r5, [r2]                 ; 0208E3A0 005082e5
	ldr      r2, [ip, lr]             ; 0208E3A4 0e209ce7
	sub      r2, r2, r5               ; 0208E3A8 052042e0
	str      r2, [r1]                 ; 0208E3AC 002081e5
	ldr      r0, [r0, lr]             ; 0208E3B0 0e0090e7
	str      r0, [r3]                 ; 0208E3B4 000083e5
	str      r4, [r6]                 ; 0208E3B8 004086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208E3BC f883bde8
	.word    0x02231310          ; 0208E3C0
	.word    0x02231560          ; 0208E3C4


Sub_0208E3C8::
; Uses multiply instructions
; arm at 0x0208E3C8, 0xD0 bytes
; calls: HeapAlloc, AllocCountInc, MiCpuFill8, Sub_0208E280, Sub_0208E544
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 0208E3C8 f0432de9
	sub      sp, sp, #0x3c            ; 0208E3CC 3cd04de2
	mov      r6, r0                   ; 0208E3D0 0060a0e1
	mov      r0, #0x274               ; 0208E3D4 9d0fa0e3
	; ptr 0x02121D94
	ldr      r8, [pc, #0x188]         ; 0208E3D8 88819fe5
	mul      r5, r6, r0               ; 0208E3DC 960005e0
	add      r4, sp, #0x1c            ; 0208E3E0 1c408de2
	ldm      r8!, {r0, r1, r2, r3}    ; 0208E3E4 0f00b8e8
	stm      r4!, {r0, r1, r2, r3}    ; 0208E3E8 0f00a4e8
	ldm      r8, {r0, r1, r2, r3}     ; 0208E3EC 0f0098e8
	stm      r4, {r0, r1, r2, r3}     ; 0208E3F0 0f0084e8
	ldr      r7, [pc, #0x170]         ; 0208E3F4 70719fe5
	ldr      r0, [pc, #0x170]         ; 0208E3F8 70019fe5
	ldr      r1, [r7, r5]             ; 0208E3FC 051097e7
	ldr      r0, [r0]                 ; 0208E400 000090e5
	lsl      r1, r1, #1               ; 0208E404 8110a0e1
	mov      r2, #4                   ; 0208E408 0420a0e3
	mov      r4, #0                   ; 0208E40C 0040a0e3
	bl       HeapAlloc                ; 0208E410 ad68feeb
	movs     r8, r0                   ; 0208E414 0080b0e1
	beq      .loc_0208E420            ; 0208E418 0000000a
	bl       AllocCountInc            ; 0208E41C 3dafffeb
.loc_0208E420:
	ldr      r1, [r7, r5]             ; 0208E420 051097e7
	mov      r0, r8                   ; 0208E424 0800a0e1
	lsl      r2, r1, #1               ; 0208E428 8120a0e1
	mov      r1, #0                   ; 0208E42C 0010a0e3
	bl       MiCpuFill8               ; 0208E430 d4e6fdeb
	add      r0, sp, #0xc             ; 0208E434 0c008de2
	str      r0, [sp]                 ; 0208E438 00008de5
	add      r7, sp, #8               ; 0208E43C 08708de2
	add      r1, sp, #0x18            ; 0208E440 18108de2
	add      r2, sp, #0x14            ; 0208E444 14208de2
	add      r3, sp, #0x10            ; 0208E448 10308de2
	mov      r0, r6                   ; 0208E44C 0600a0e1
	str      r7, [sp, #4]             ; 0208E450 04708de5
	bl       Sub_0208E280             ; 0208E454 89ffffeb
	mov      r0, #0x274               ; 0208E458 9d0fa0e3
	mul      r2, r6, r0               ; 0208E45C 960002e0
	ldr      r1, [pc, #0x10c]         ; 0208E460 0c119fe5
	mov      r6, #0                   ; 0208E464 0060a0e3
	ldr      r0, [r1, #0x44]          ; 0208E468 440091e5
	ldr      r1, [pc, #0x104]         ; 0208E46C 04119fe5
	cmp      r0, #1                   ; 0208E470 010050e3
	ldr      r0, [pc, #0x100]         ; 0208E474 00019fe5
	ldr      r7, [r1, r2]             ; 0208E478 027091e7
	ldr      r0, [r0, r5]             ; 0208E47C 050090e7
	addeq    r7, r7, #4               ; 0208E480 04708702
	cmp      r0, #0                   ; 0208E484 000050e3
	bls      Sub_0208E544             ; 0208E488 2d00009a
	ldr      r0, [pc, #0xec]          ; 0208E48C ec009fe5
	add      sb, r0, r5               ; 0208E490 059080e0
	add      r5, sp, #0x1c            ; 0208E494 1c508de2


Sub_0208E498::
; General logic (not yet identified)
; arm at 0x0208E498, 0xAC bytes
; calls: Sub_0207B4D4, Sub_0208E498
; called from 1 known site(s)
	.arm
	ldr      r0, [sb, #0x264]         ; 0208E498 640299e5
	adds     r2, r6, r0               ; 0208E49C 002096e0
	bmi      .loc_0208E534            ; 0208E4A0 2300004a
	ldr      r3, [sp, #0x18]          ; 0208E4A4 18309de5
	cmp      r3, #0                   ; 0208E4A8 000053e3
	beq      .loc_0208E4CC            ; 0208E4AC 0600000a
	ldr      r1, [sp, #0x10]          ; 0208E4B0 10109de5
	ldr      r0, [r5, r7, lsl #2]     ; 0208E4B4 070195e7
	add      r1, r1, r2, lsl #5       ; 0208E4B8 821281e0
	mov      r2, r4                   ; 0208E4BC 0420a0e1
	lsl      r1, r1, #1               ; 0208E4C0 8110a0e1
	lsl      r3, r3, #1               ; 0208E4C4 8330a0e1
	bl       Sub_0207B4D4             ; 0208E4C8 01b4ffeb
.loc_0208E4CC:
	ldr      r3, [sp, #0x18]          ; 0208E4CC 18309de5
	cmp      r3, #0x20                ; 0208E4D0 200053e3
	bne      .loc_0208E500            ; 0208E4D4 0900001a
	ldr      r0, [sb, #0x264]         ; 0208E4D8 640299e5
	ldr      r1, [sp, #0x10]          ; 0208E4DC 10109de5
	add      r0, r6, r0               ; 0208E4E0 000086e0
	add      r0, r1, r0, lsl #5       ; 0208E4E4 800281e0
	add      r1, r0, #0x400           ; 0208E4E8 011b80e2
	ldr      r0, [r5, r7, lsl #2]     ; 0208E4EC 070195e7
	mov      r2, r4                   ; 0208E4F0 0420a0e1
	lsl      r1, r1, #1               ; 0208E4F4 8110a0e1
	lsl      r3, r3, #1               ; 0208E4F8 8330a0e1
	bl       Sub_0207B4D4             ; 0208E4FC f4b3ffeb
.loc_0208E500:
	ldr      r3, [sp, #0x14]          ; 0208E500 14309de5
	cmp      r3, #0                   ; 0208E504 000053e3
	beq      .loc_0208E534            ; 0208E508 0900000a
	ldr      r0, [sb, #0x264]         ; 0208E50C 640299e5
	ldr      r1, [sp, #0xc]           ; 0208E510 0c109de5
	add      r0, r6, r0               ; 0208E514 000086e0
	add      r0, r1, r0, lsl #5       ; 0208E518 800281e0
	add      r1, r0, #0x400           ; 0208E51C 011b80e2
	ldr      r0, [r5, r7, lsl #2]     ; 0208E520 070195e7
	mov      r2, r4                   ; 0208E524 0420a0e1
	lsl      r1, r1, #1               ; 0208E528 8110a0e1
	lsl      r3, r3, #1               ; 0208E52C 8330a0e1
	bl       Sub_0207B4D4             ; 0208E530 e7b3ffeb
.loc_0208E534:
	ldr      r0, [sb, #0x14]          ; 0208E534 140099e5
	add      r6, r6, #1               ; 0208E538 016086e2
	cmp      r6, r0                   ; 0208E53C 000056e1
	blo      Sub_0208E498             ; 0208E540 d4ffff3a


Sub_0208E544::
; General logic (not yet identified)
; arm at 0x0208E544, 0x40 bytes
; calls: AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	cmp      r8, #0                   ; 0208E544 000058e3
	beq      .loc_0208E550            ; 0208E548 0000000a
	bl       AllocCountDec            ; 0208E54C f7aeffeb
.loc_0208E550:
	ldr      r0, [pc, #0x18]          ; 0208E550 18009fe5
	mov      r1, r8                   ; 0208E554 0810a0e1
	ldr      r0, [r0]                 ; 0208E558 000090e5
	bl       HeapFree                 ; 0208E55C 6668feeb
	add      sp, sp, #0x3c            ; 0208E560 3cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0208E564 f083bde8
	.word    0x02121D94          ; 0208E568
	.word    0x02231310          ; 0208E56C
	.word    0x02173614          ; 0208E570
	.word    0x022312A8          ; 0208E574
	.word    0x02231570          ; 0208E578
	.word    0x02231314          ; 0208E57C
	.word    0x02231300          ; 0208E580


Sub_0208E584::
; References strings: "[SCRN%02d]"
; Uses multiply instructions
; arm at 0x0208E584, 0x70 bytes
; calls: Sprintf, Sub_0208E634
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 0208E584 f8472de9
	sub      sp, sp, #0x3c            ; 0208E588 3cd04de2
	mov      r4, r1                   ; 0208E58C 0140a0e1
	mov      r1, #0x274               ; 0208E590 9d1fa0e3
	mul      r7, r4, r1               ; 0208E594 940107e0
	ldr      r1, [pc, #0x240]         ; 0208E598 40129fe5
	; ptr 0x02121DB4
	ldr      r6, [pc, #0x240]         ; 0208E59C 40629fe5
	ldr      r8, [r1, r7]             ; 0208E5A0 078091e7
	mov      sb, r0                   ; 0208E5A4 0090a0e1
	add      r5, sp, #0x1c            ; 0208E5A8 1c508de2
	ldm      r6!, {r0, r1, r2, r3}    ; 0208E5AC 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 0208E5B0 0f00a5e8
	cmp      r8, #0                   ; 0208E5B4 000058e3
	ldm      r6, {r0, r1, r2, r3}     ; 0208E5B8 0f0096e8
	addeq    sp, sp, #0x3c            ; 0208E5BC 3cd08d02
	stm      r5, {r0, r1, r2, r3}     ; 0208E5C0 0f0085e8
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0208E5C4 f887bd08
	ldr      r6, [pc, #0x218]         ; 0208E5C8 18629fe5
	; string "[SCRN%02d]"
	ldr      r1, [pc, #0x218]         ; 0208E5CC 18129fe5
	mov      r0, r6                   ; 0208E5D0 0600a0e1
	mov      r2, sb                   ; 0208E5D4 0920a0e1
	bl       Sprintf                  ; 0208E5D8 7340feeb
	ldr      sl, [pc, #0x20c]         ; 0208E5DC 0ca29fe5
	mov      sb, #0                   ; 0208E5E0 0090a0e3
	ldr      r0, [sl, #0x50]          ; 0208E5E4 50009ae5
	cmp      r0, #0                   ; 0208E5E8 000050e3
	bls      Sub_0208E634             ; 0208E5EC 1000009a
	mov      r5, #8                   ; 0208E5F0 0850a0e3


Sub_0208E5F4::
; General logic (not yet identified)
; arm at 0x0208E5F4, 0x40 bytes
; calls: Sub_0201AE1C, MiCpuCopy8, Sub_0208E5F4
; called from 1 known site(s)
	.arm
	mov      r1, r6                   ; 0208E5F4 0610a0e1
	mov      r2, r5                   ; 0208E5F8 0520a0e1
	add      r0, r8, sb               ; 0208E5FC 090088e0
	bl       Sub_0201AE1C             ; 0208E600 0532feeb
	cmp      r0, #0                   ; 0208E604 000050e3
	bne      .loc_0208E624            ; 0208E608 0500001a
	ldr      r1, [pc, #0x1e0]         ; 0208E60C e0119fe5
	add      r0, r8, sb               ; 0208E610 090088e0
	mov      r2, #0xc                 ; 0208E614 0c20a0e3
	bl       MiCpuCopy8               ; 0208E618 b8e6fdeb
	add      sb, sb, #0xc             ; 0208E61C 0c9089e2
	b        Sub_0208E634             ; 0208E620 030000ea
.loc_0208E624:
	ldr      r0, [sl, #0x50]          ; 0208E624 50009ae5
	add      sb, sb, #1               ; 0208E628 019089e2
	cmp      sb, r0                   ; 0208E62C 000059e1
	blo      Sub_0208E5F4             ; 0208E630 efffff3a


Sub_0208E634::
; Leaf function (calls nothing)
; arm at 0x0208E634, 0x4C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x1b4]         ; 0208E634 b4019fe5
	ldr      r5, [pc, #0x1b8]         ; 0208E638 b8519fe5
	ldr      r2, [r0, #0x4c]          ; 0208E63C 4c2090e5
	ldr      r1, [r5, r7]             ; 0208E640 071095e7
	add      r6, r8, sb               ; 0208E644 096088e0
	cmp      r2, r1                   ; 0208E648 010052e1
	ldrb     r2, [r0, #0x41]          ; 0208E64C 4120d0e5
	ldrbeq   r2, [r0, #0x42]          ; 0208E650 4220d005
	cmp      r2, #0                   ; 0208E654 000052e3
	beq      .loc_0208E6AC            ; 0208E658 1300000a
	ldr      r3, [pc, #0x198]         ; 0208E65C 98319fe5
	mov      r0, #0                   ; 0208E660 0000a0e3
	ldr      r1, [r3, #8]             ; 0208E664 081093e5
	lsrs     r1, r1, #1               ; 0208E668 a110b0e1
	beq      .loc_0208E6AC            ; 0208E66C 0e00000a
	lsl      r1, r2, #0x1c            ; 0208E670 021ea0e1
	lsr      r1, r1, #0x10            ; 0208E674 2118a0e1
	lsl      r2, r1, #0x10            ; 0208E678 0128a0e1
	ldr      r1, [pc, #0x17c]         ; 0208E67C 7c119fe5


Sub_0208E680::
; General logic (not yet identified)
; arm at 0x0208E680, 0x88 bytes
; calls: Sub_0208E680, Sub_0208E280
; called from 1 known site(s)
	.arm
	lsl      sb, r0, #1               ; 0208E680 8090a0e1
	ldrh     r8, [r6, sb]             ; 0208E684 b98096e1
	add      r0, r0, #1               ; 0208E688 010080e2
	and      r8, r8, r1               ; 0208E68C 018008e0
	strh     r8, [r6, sb]             ; 0208E690 b98086e1
	ldrh     r8, [r6, sb]             ; 0208E694 b98096e1
	orr      r8, r8, r2, lsr #16      ; 0208E698 228888e1
	strh     r8, [r6, sb]             ; 0208E69C b98086e1
	ldr      r8, [r3, #8]             ; 0208E6A0 088093e5
	cmp      r0, r8, lsr #1           ; 0208E6A4 a80050e1
	blo      Sub_0208E680             ; 0208E6A8 f4ffff3a
.loc_0208E6AC:
	add      r0, sp, #0xc             ; 0208E6AC 0c008de2
	str      r0, [sp]                 ; 0208E6B0 00008de5
	add      r8, sp, #8               ; 0208E6B4 08808de2
	add      r1, sp, #0x18            ; 0208E6B8 18108de2
	add      r2, sp, #0x14            ; 0208E6BC 14208de2
	add      r3, sp, #0x10            ; 0208E6C0 10308de2
	mov      r0, r4                   ; 0208E6C4 0400a0e1
	str      r8, [sp, #4]             ; 0208E6C8 04808de5
	bl       Sub_0208E280             ; 0208E6CC ebfeffeb
	ldr      r0, [pc, #0x118]         ; 0208E6D0 18019fe5
	ldr      r4, [r5, r7]             ; 0208E6D4 074095e7
	ldr      r0, [r0, #0x44]          ; 0208E6D8 440090e5
	mov      r5, #0                   ; 0208E6DC 0050a0e3
	cmp      r0, #1                   ; 0208E6E0 010050e3
	ldr      r0, [pc, #0x118]         ; 0208E6E4 18019fe5
	addeq    r4, r4, #4               ; 0208E6E8 04408402
	ldr      r0, [r0, r7]             ; 0208E6EC 070090e7
	cmp      r0, #0                   ; 0208E6F0 000050e3
	addls    sp, sp, #0x3c            ; 0208E6F4 3cd08d92
	popls    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0208E6F8 f887bd98
	ldr      r0, [pc, #0xdc]          ; 0208E6FC dc009fe5
	add      r8, sp, #0x1c            ; 0208E700 1c808de2
	add      r7, r0, r7               ; 0208E704 077080e0


Sub_0208E708::
; Uses multiply instructions
; arm at 0x0208E708, 0x100 bytes
; calls: Sub_0207B4D4, Sub_0208E708
; called from 1 known site(s)
	.arm
	ldr      r0, [r7, #0x264]         ; 0208E708 640297e5
	adds     sl, r5, r0               ; 0208E70C 00a095e0
	bmi      .loc_0208E7C8            ; 0208E710 2c00004a
	ldr      r3, [sp, #0x18]          ; 0208E714 18309de5
	cmp      r3, #0                   ; 0208E718 000053e3
	beq      .loc_0208E748            ; 0208E71C 0900000a
	ldr      r1, [sp, #8]             ; 0208E720 08109de5
	ldr      r0, [r7, #0x10]          ; 0208E724 100097e5
	ldr      sb, [sp, #0x10]          ; 0208E728 10909de5
	mla      r2, r5, r0, r1           ; 0208E72C 951022e0
	add      r1, sb, sl, lsl #5       ; 0208E730 8a1289e0
	ldr      r0, [r8, r4, lsl #2]     ; 0208E734 040198e7
	lsl      r1, r1, #1               ; 0208E738 8110a0e1
	add      r2, r6, r2, lsl #1       ; 0208E73C 822086e0
	lsl      r3, r3, #1               ; 0208E740 8330a0e1
	bl       Sub_0207B4D4             ; 0208E744 62b3ffeb
.loc_0208E748:
	ldr      r3, [sp, #0x18]          ; 0208E748 18309de5
	cmp      r3, #0x20                ; 0208E74C 200053e3
	bne      .loc_0208E788            ; 0208E750 0c00001a
	ldr      r1, [sp, #8]             ; 0208E754 08109de5
	ldr      r0, [r7, #0x10]          ; 0208E758 100097e5
	ldr      sb, [r7, #0x264]         ; 0208E75C 649297e5
	mla      r2, r5, r0, r1           ; 0208E760 951022e0
	ldr      r1, [sp, #0x10]          ; 0208E764 10109de5
	add      r0, r5, sb               ; 0208E768 090085e0
	add      r0, r1, r0, lsl #5       ; 0208E76C 800281e0
	add      r1, r0, #0x400           ; 0208E770 011b80e2
	ldr      r0, [r8, r4, lsl #2]     ; 0208E774 040198e7
	lsl      r1, r1, #1               ; 0208E778 8110a0e1
	add      r2, r6, r2, lsl #1       ; 0208E77C 822086e0
	lsl      r3, r3, #1               ; 0208E780 8330a0e1
	bl       Sub_0207B4D4             ; 0208E784 52b3ffeb
.loc_0208E788:
	ldr      r3, [sp, #0x14]          ; 0208E788 14309de5
	cmp      r3, #0                   ; 0208E78C 000053e3
	beq      .loc_0208E7C8            ; 0208E790 0c00000a
	ldr      r1, [sp, #0x18]          ; 0208E794 18109de5
	ldr      r0, [r7, #0x10]          ; 0208E798 100097e5
	ldr      sb, [r7, #0x264]         ; 0208E79C 649297e5
	mla      r2, r5, r0, r1           ; 0208E7A0 951022e0
	ldr      r1, [sp, #0xc]           ; 0208E7A4 0c109de5
	add      r0, r5, sb               ; 0208E7A8 090085e0
	add      r0, r1, r0, lsl #5       ; 0208E7AC 800281e0
	add      r1, r0, #0x400           ; 0208E7B0 011b80e2
	ldr      r0, [r8, r4, lsl #2]     ; 0208E7B4 040198e7
	lsl      r1, r1, #1               ; 0208E7B8 8110a0e1
	add      r2, r6, r2, lsl #1       ; 0208E7BC 822086e0
	lsl      r3, r3, #1               ; 0208E7C0 8330a0e1
	bl       Sub_0207B4D4             ; 0208E7C4 42b3ffeb
.loc_0208E7C8:
	ldr      r0, [r7, #0x14]          ; 0208E7C8 140097e5
	add      r5, r5, #1               ; 0208E7CC 015085e2
	cmp      r5, r0                   ; 0208E7D0 000055e1
	blo      Sub_0208E708             ; 0208E7D4 cbffff3a
	add      sp, sp, #0x3c            ; 0208E7D8 3cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0208E7DC f887bde8
	.word    0x02231300          ; 0208E7E0
	.word    0x02121DB4          ; 0208E7E4
	.word    0x02231298          ; 0208E7E8
	; ptr to string "[SCRN%02d]"
	.word    0x02152870          ; 0208E7EC
	.word    0x022312A8          ; 0208E7F0
	.word    0x0223128C          ; 0208E7F4
	.word    0x02231570          ; 0208E7F8
	.word    0x0223128C          ; 0208E7FC
	.word    0x00000FFF          ; 0208E800
	.word    0x02231314          ; 0208E804


Sub_0208E808::
; References strings: "[NCGD%02d]"
; Uses multiply instructions
; arm at 0x0208E808, 0x6C bytes
; calls: Sprintf, Sub_0208E8B4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208E808 f8432de9
	sub      sp, sp, #0x20            ; 0208E80C 20d04de2
	mov      r2, #0x274               ; 0208E810 9d2fa0e3
	mul      r7, r1, r2               ; 0208E814 910207e0
	ldr      r1, [pc, #0xd0]          ; 0208E818 d0109fe5
	; ptr 0x02121D74
	ldr      r6, [pc, #0xd0]          ; 0208E81C d0609fe5
	ldr      r5, [r1, r7]             ; 0208E820 075091e7
	mov      r8, r0                   ; 0208E824 0080a0e1
	add      r4, sp, #0               ; 0208E828 00408de2
	ldm      r6!, {r0, r1, r2, r3}    ; 0208E82C 0f00b6e8
	stm      r4!, {r0, r1, r2, r3}    ; 0208E830 0f00a4e8
	cmp      r5, #0                   ; 0208E834 000055e3
	ldm      r6, {r0, r1, r2, r3}     ; 0208E838 0f0096e8
	addeq    sp, sp, #0x20            ; 0208E83C 20d08d02
	stm      r4, {r0, r1, r2, r3}     ; 0208E840 0f0084e8
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208E844 f883bd08
	ldr      r4, [pc, #0xa8]          ; 0208E848 a8409fe5
	; string "[NCGD%02d]"
	ldr      r1, [pc, #0xa8]          ; 0208E84C a8109fe5
	mov      r0, r4                   ; 0208E850 0400a0e1
	mov      r2, r8                   ; 0208E854 0820a0e1
	bl       Sprintf                  ; 0208E858 d33ffeeb
	ldr      r8, [pc, #0x9c]          ; 0208E85C 9c809fe5
	mov      r6, #0                   ; 0208E860 0060a0e3
	ldr      r0, [r8, #0x50]          ; 0208E864 500098e5
	cmp      r0, #0                   ; 0208E868 000050e3
	bls      Sub_0208E8B4             ; 0208E86C 1000009a
	mov      sb, #8                   ; 0208E870 0890a0e3


Sub_0208E874::
; General logic (not yet identified)
; arm at 0x0208E874, 0x40 bytes
; calls: Sub_0201AE1C, MiCpuCopy8, Sub_0208E874
; called from 1 known site(s)
	.arm
	mov      r1, r4                   ; 0208E874 0410a0e1
	mov      r2, sb                   ; 0208E878 0920a0e1
	add      r0, r5, r6               ; 0208E87C 060085e0
	bl       Sub_0201AE1C             ; 0208E880 6531feeb
	cmp      r0, #0                   ; 0208E884 000050e3
	bne      .loc_0208E8A4            ; 0208E888 0500001a
	ldr      r1, [pc, #0x70]          ; 0208E88C 70109fe5
	add      r0, r5, r6               ; 0208E890 060085e0
	mov      r2, #0xc                 ; 0208E894 0c20a0e3
	bl       MiCpuCopy8               ; 0208E898 18e6fdeb
	add      r6, r6, #0xc             ; 0208E89C 0c6086e2
	b        Sub_0208E8B4             ; 0208E8A0 030000ea
.loc_0208E8A4:
	ldr      r0, [r8, #0x50]          ; 0208E8A4 500098e5
	add      r6, r6, #1               ; 0208E8A8 016086e2
	cmp      r6, r0                   ; 0208E8AC 000056e1
	blo      Sub_0208E874             ; 0208E8B0 efffff3a


Sub_0208E8B4::
; General logic (not yet identified)
; arm at 0x0208E8B4, 0x5C bytes
; calls: Sub_0207B4D4
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x44]          ; 0208E8B4 44009fe5
	ldr      r1, [pc, #0x48]          ; 0208E8B8 48109fe5
	ldr      r0, [r0, #0x44]          ; 0208E8BC 440090e5
	ldr      r2, [r1, r7]             ; 0208E8C0 072091e7
	cmp      r0, #1                   ; 0208E8C4 010050e3
	ldr      r1, [pc, #0x3c]          ; 0208E8C8 3c109fe5
	addeq    r2, r2, #4               ; 0208E8CC 04208202
	add      r0, sp, #0               ; 0208E8D0 00008de2
	ldr      r0, [r0, r2, lsl #2]     ; 0208E8D4 020190e7
	ldr      r3, [r1, #8]             ; 0208E8D8 083091e5
	add      r2, r5, r6               ; 0208E8DC 062085e0
	mov      r1, #0                   ; 0208E8E0 0010a0e3
	bl       Sub_0207B4D4             ; 0208E8E4 fab2ffeb
	add      sp, sp, #0x20            ; 0208E8E8 20d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208E8EC f883bde8
	.word    0x02231300          ; 0208E8F0
	.word    0x02121D74          ; 0208E8F4
	.word    0x02231298          ; 0208E8F8
	; ptr to string "[NCGD%02d]"
	.word    0x0215287C          ; 0208E8FC
	.word    0x022312A8          ; 0208E900
	.word    0x0223128C          ; 0208E904
	.word    0x02231570          ; 0208E908
	.word    0x0223128C          ; 0208E90C


Sub_0208E910::
; References strings: "[NCLD%02d]"
; Uses multiply instructions
; arm at 0x0208E910, 0x48 bytes
; calls: Sprintf, Sub_0208E998
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0208E910 f8432de9
	mov      r2, #0x274               ; 0208E914 9d2fa0e3
	mul      r7, r1, r2               ; 0208E918 910207e0
	ldr      r1, [pc, #0xb0]          ; 0208E91C b0109fe5
	mov      r2, r0                   ; 0208E920 0020a0e1
	ldr      r5, [r1, r7]             ; 0208E924 075091e7
	cmp      r5, #0                   ; 0208E928 000055e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208E92C f883bd08
	ldr      r4, [pc, #0xa0]          ; 0208E930 a0409fe5
	; string "[NCLD%02d]"
	ldr      r1, [pc, #0xa0]          ; 0208E934 a0109fe5
	mov      r0, r4                   ; 0208E938 0400a0e1
	bl       Sprintf                  ; 0208E93C 9a3ffeeb
	ldr      r8, [pc, #0x98]          ; 0208E940 98809fe5
	mov      r6, #0                   ; 0208E944 0060a0e3
	ldr      r0, [r8, #0x50]          ; 0208E948 500098e5
	cmp      r0, #0                   ; 0208E94C 000050e3
	bls      Sub_0208E998             ; 0208E950 1000009a
	mov      sb, #8                   ; 0208E954 0890a0e3


Sub_0208E958::
; General logic (not yet identified)
; arm at 0x0208E958, 0x40 bytes
; calls: Sub_0201AE1C, MiCpuCopy8, Sub_0208E958
; called from 1 known site(s)
	.arm
	mov      r1, r4                   ; 0208E958 0410a0e1
	mov      r2, sb                   ; 0208E95C 0920a0e1
	add      r0, r5, r6               ; 0208E960 060085e0
	bl       Sub_0201AE1C             ; 0208E964 2c31feeb
	cmp      r0, #0                   ; 0208E968 000050e3
	bne      .loc_0208E988            ; 0208E96C 0500001a
	ldr      r1, [pc, #0x6c]          ; 0208E970 6c109fe5
	add      r0, r5, r6               ; 0208E974 060085e0
	mov      r2, #0xc                 ; 0208E978 0c20a0e3
	bl       MiCpuCopy8               ; 0208E97C dfe5fdeb
	add      r6, r6, #0xc             ; 0208E980 0c6086e2
	b        Sub_0208E998             ; 0208E984 030000ea
.loc_0208E988:
	ldr      r0, [r8, #0x50]          ; 0208E988 500098e5
	add      r6, r6, #1               ; 0208E98C 016086e2
	cmp      r6, r0                   ; 0208E990 000056e1
	blo      Sub_0208E958             ; 0208E994 efffff3a


Sub_0208E998::
; General logic (not yet identified)
; arm at 0x0208E998, 0x54 bytes
; calls: Sub_0207EFDC
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x40]          ; 0208E998 40009fe5
	ldr      r1, [pc, #0x44]          ; 0208E99C 44109fe5
	ldrb     r3, [r0, #0x41]          ; 0208E9A0 4130d0e5
	ldr      r2, [r0, #0x4c]          ; 0208E9A4 4c2090e5
	ldr      r1, [r1, r7]             ; 0208E9A8 071091e7
	cmp      r2, r1                   ; 0208E9AC 010052e1
	ldrbeq   r3, [r0, #0x42]          ; 0208E9B0 4230d005
	ldr      r0, [pc, #0x24]          ; 0208E9B4 24009fe5
	mov      r2, #0x10                ; 0208E9B8 1020a0e3
	lsl      r1, r3, #0x14            ; 0208E9BC 031aa0e1
	ldr      r0, [r0, #0x44]          ; 0208E9C0 440090e5
	lsr      r1, r1, #0x10            ; 0208E9C4 2118a0e1
	add      r3, r5, r6               ; 0208E9C8 063085e0
	bl       Sub_0207EFDC             ; 0208E9CC 82c1ffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208E9D0 f883bde8
	.word    0x02231300          ; 0208E9D4
	.word    0x02231298          ; 0208E9D8
	; ptr to string "[NCLD%02d]"
	.word    0x02152888          ; 0208E9DC
	.word    0x022312A8          ; 0208E9E0
	.word    0x0223128C          ; 0208E9E4
	.word    0x02231570          ; 0208E9E8


Sub_0208E9EC::
; Leaf function (calls nothing)
; arm at 0x0208E9EC, 0x14 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0208E9EC f0412de9
	ldr      r6, [pc, #0x100]         ; 0208E9F0 00619fe5
	mov      r4, #0xc                 ; 0208E9F4 0c40a0e3
	mov      r7, #0                   ; 0208E9F8 0070a0e3
	mov      r5, #0x274               ; 0208E9FC 9d5fa0e3


Sub_0208EA00::
; Uses multiply instructions
; arm at 0x0208EA00, 0x44 bytes
; calls: Sub_0208EA44, Sub_0208E910
; called from 1 known site(s)
	.arm
	mla      r8, r7, r5, r6           ; 0208EA00 976528e0
	add      r0, r8, #0x200           ; 0208EA04 020c88e2
	ldrsh    r1, [r0, #0x58]          ; 0208EA08 f815d0e1
	cmp      r1, #0                   ; 0208EA0C 000051e3
	beq      .loc_0208EAE0            ; 0208EA10 3200000a
	ldrh     r2, [r0, #0x5c]          ; 0208EA14 bc25d0e1
	mla      r1, r2, r4, r8           ; 0208EA18 928421e0
	ldrsh    r1, [r1, #0x1e]          ; 0208EA1C fe11d1e1
	cmp      r1, #0                   ; 0208EA20 000051e3
	blt      Sub_0208EA44             ; 0208EA24 060000ba
	ldrsh    r0, [r0, #0x68]          ; 0208EA28 f806d0e1
	cmp      r0, r1                   ; 0208EA2C 010050e1
	beq      Sub_0208EA44             ; 0208EA30 0300000a
	lsl      r0, r1, #0x10            ; 0208EA34 0108a0e1
	mov      r1, r7                   ; 0208EA38 0710a0e1
	lsr      r0, r0, #0x10            ; 0208EA3C 2008a0e1
	bl       Sub_0208E910             ; 0208EA40 b2ffffeb


Sub_0208EA44::
; Uses multiply instructions
; arm at 0x0208EA44, 0x34 bytes
; calls: Sub_0208EA78, Sub_0208E808
; called from 1 known site(s)
	.arm
	add      r0, r8, #0x200           ; 0208EA44 020c88e2
	ldrh     r2, [r0, #0x5c]          ; 0208EA48 bc25d0e1
	mla      r1, r2, r4, r8           ; 0208EA4C 928421e0
	ldrsh    r1, [r1, #0x1c]          ; 0208EA50 fc11d1e1
	cmp      r1, #0                   ; 0208EA54 000051e3
	blt      Sub_0208EA78             ; 0208EA58 060000ba
	ldrsh    r0, [r0, #0x6a]          ; 0208EA5C fa06d0e1
	cmp      r0, r1                   ; 0208EA60 010050e1
	beq      Sub_0208EA78             ; 0208EA64 0300000a
	lsl      r0, r1, #0x10            ; 0208EA68 0108a0e1
	mov      r1, r7                   ; 0208EA6C 0710a0e1
	lsr      r0, r0, #0x10            ; 0208EA70 2008a0e1
	bl       Sub_0208E808             ; 0208EA74 63ffffeb


Sub_0208EA78::
; Uses multiply instructions
; arm at 0x0208EA78, 0x34 bytes
; calls: Sub_0208EAAC, Sub_0208E584
; called from 1 known site(s)
	.arm
	add      r0, r8, #0x200           ; 0208EA78 020c88e2
	ldrh     r2, [r0, #0x5c]          ; 0208EA7C bc25d0e1
	mla      r1, r2, r4, r8           ; 0208EA80 928421e0
	ldrsh    r1, [r1, #0x1a]          ; 0208EA84 fa11d1e1
	cmp      r1, #0                   ; 0208EA88 000051e3
	blt      Sub_0208EAAC             ; 0208EA8C 060000ba
	ldrsh    r0, [r0, #0x6c]          ; 0208EA90 fc06d0e1
	cmp      r0, r1                   ; 0208EA94 010050e1
	beq      Sub_0208EAAC             ; 0208EA98 0300000a
	lsl      r0, r1, #0x10            ; 0208EA9C 0108a0e1
	mov      r1, r7                   ; 0208EAA0 0710a0e1
	lsr      r0, r0, #0x10            ; 0208EAA4 2008a0e1
	bl       Sub_0208E584             ; 0208EAA8 b5feffeb


Sub_0208EAAC::
; Uses multiply instructions
; arm at 0x0208EAAC, 0x50 bytes
; calls: Sub_0208EA00
; called from 1 known site(s)
	.arm
	add      r0, r8, #0x200           ; 0208EAAC 020c88e2
	ldrh     r2, [r0, #0x5c]          ; 0208EAB0 bc25d0e1
	mla      r1, r2, r4, r8           ; 0208EAB4 928421e0
	ldrsh    r1, [r1, #0x1e]          ; 0208EAB8 fe11d1e1
	strh     r1, [r0, #0x68]          ; 0208EABC b816c0e1
	ldrh     r2, [r0, #0x5c]          ; 0208EAC0 bc25d0e1
	mla      r1, r2, r4, r8           ; 0208EAC4 928421e0
	ldrsh    r1, [r1, #0x1c]          ; 0208EAC8 fc11d1e1
	strh     r1, [r0, #0x6a]          ; 0208EACC ba16c0e1
	ldrh     r2, [r0, #0x5c]          ; 0208EAD0 bc25d0e1
	mla      r1, r2, r4, r8           ; 0208EAD4 928421e0
	ldrsh    r1, [r1, #0x1a]          ; 0208EAD8 fa11d1e1
	strh     r1, [r0, #0x6c]          ; 0208EADC bc16c0e1
.loc_0208EAE0:
	add      r0, r7, #1               ; 0208EAE0 010087e2
	lsl      r0, r0, #0x10            ; 0208EAE4 0008a0e1
	lsr      r7, r0, #0x10            ; 0208EAE8 2078a0e1
	cmp      r7, #8                   ; 0208EAEC 080057e3
	blo      Sub_0208EA00             ; 0208EAF0 c2ffff3a
	pop      {r4, r5, r6, r7, r8, pc} ; 0208EAF4 f081bde8
	.word    0x02231300          ; 0208EAF8


BtleffSpawnSprite::
; btleff_spawn_sprite: BTLEFF script op 4 handler (called from
; btleff_script_run); creates the effect's sprite object with ObjCreate
; (0x020849AC) and stores the handle in the table at 0x022326B0 indexed by
; effect id. 0x0208EB94 is the hook point used by
; patches/50_fast_battle_moves.py to set the sprite's animation speed.
; arm at 0x0208EAFC, 0xBC bytes
; calls: Sub_0208EBB8, ObjCreate
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0208EAFC f8402de9
	sub      sp, sp, #0x28            ; 0208EB00 28d04de2
	ldr      r4, [pc, #0x98]          ; 0208EB04 98409fe5
	mov      r6, r1                   ; 0208EB08 0160a0e1
	ldr      r1, [r4, r6, lsl #2]     ; 0208EB0C 061194e7
	mov      r7, r0                   ; 0208EB10 0070a0e1
	mov      r5, r2                   ; 0208EB14 0250a0e1
	mov      r4, r3                   ; 0208EB18 0340a0e1
	cmn      r1, #1                   ; 0208EB1C 010071e3
	beq      .loc_0208EB2C            ; 0208EB20 0100000a
	mov      r0, r6                   ; 0208EB24 0600a0e1
	bl       Sub_0208EBB8             ; 0208EB28 220000eb
.loc_0208EB2C:
	ldr      r0, [pc, #0x74]          ; 0208EB2C 74009fe5
	ldr      r1, [pc, #0x74]          ; 0208EB30 74109fe5
	str      r5, [r0, r6, lsl #3]     ; 0208EB34 865180e7
	mov      r2, #0x69                ; 0208EB38 6920a0e3
	str      r4, [r1, r6, lsl #3]     ; 0208EB3C 864181e7
	ldr      r0, [pc, #0x68]          ; 0208EB40 68009fe5
	str      r2, [sp, #4]             ; 0208EB44 04208de5
	ldr      r2, [r0, #0x428]         ; 0208EB48 282490e5
	mov      r1, #0                   ; 0208EB4C 0010a0e3
	sub      r2, r5, r2               ; 0208EB50 022045e0
	str      r2, [sp, #8]             ; 0208EB54 08208de5
	ldr      r2, [r0, #0x42c]         ; 0208EB58 2c2490e5
	ldr      r0, [pc, #0x50]          ; 0208EB5C 50009fe5
	sub      r2, r4, r2               ; 0208EB60 022044e0
	str      r2, [sp, #0xc]           ; 0208EB64 0c208de5
	strb     r1, [sp, #0x1d]          ; 0208EB68 1d10cde5
	ldrsh    r4, [r0, #0x54]          ; 0208EB6C f445d0e1
	mov      r3, #1                   ; 0208EB70 0130a0e3
	add      r2, sp, #4               ; 0208EB74 04208de2
	strh     r3, [sp, #0x18]          ; 0208EB78 b831cde1
	strb     r4, [sp, #0x1c]          ; 0208EB7C 1c40cde5
	str      r2, [sp]                 ; 0208EB80 00208de5
	ldrb     r2, [r0, #0x40]          ; 0208EB84 4020d0e5
	mov      r0, r7                   ; 0208EB88 0700a0e1
	mov      r3, r1                   ; 0208EB8C 0130a0e1
	bl       ObjCreate                ; 0208EB90 85d7ffeb
	ldr      r1, [pc, #8]             ; 0208EB94 08109fe5
	str      r0, [r1, r6, lsl #2]     ; 0208EB98 060181e7
	add      sp, sp, #0x28            ; 0208EB9C 28d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0208EBA0 f880bde8
	.word    0x022326B0          ; 0208EBA4
	.word    0x022326D0          ; 0208EBA8
	.word    0x022326D4          ; 0208EBAC
	.word    0x02232300          ; 0208EBB0
	.word    0x022312A8          ; 0208EBB4


Sub_0208EBB8::
; General logic (not yet identified)
; arm at 0x0208EBB8, 0x2C bytes
; calls: ObjDestroy
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0208EBB8 70402de9
	ldr      r5, [pc, #0x1c]          ; 0208EBBC 1c509fe5
	mov      r6, r0                   ; 0208EBC0 0060a0e1
	ldr      r0, [r5, r6, lsl #2]     ; 0208EBC4 060195e7
	mvn      r4, #0                   ; 0208EBC8 0040e0e3
	cmp      r0, r4                   ; 0208EBCC 040050e1
	popeq    {r4, r5, r6, pc}         ; 0208EBD0 7080bd08
	bl       ObjDestroy               ; 0208EBD4 72d8ffeb
	str      r4, [r5, r6, lsl #2]     ; 0208EBD8 064185e7
	pop      {r4, r5, r6, pc}         ; 0208EBDC 7080bde8
	.word    0x022326B0          ; 0208EBE0


Sub_0208EBE4::
; Leaf function (calls nothing)
; arm at 0x0208EBE4, 0x60 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0208EBE4 08402de9
	ldr      ip, [pc, #0x4c]          ; 0208EBE8 4cc09fe5
	mov      lr, #1                   ; 0208EBEC 01e0a0e3
	ldr      r3, [pc, #0x48]          ; 0208EBF0 48309fe5
	strh     lr, [ip, #0x18]          ; 0208EBF4 b8e1cce1
	ldr      ip, [r3, #0x414]         ; 0208EBF8 14c493e5
	cmp      ip, #0                   ; 0208EBFC 00005ce3
	ldrne    r0, [ip, r0, lsl #2]     ; 0208EC00 00019c17
	addne    r0, r0, r0, lsr #31      ; 0208EC04 a00f8010
	asrne    r0, r0, #1               ; 0208EC08 c000a011
	addne    r0, ip, r0, lsl #1       ; 0208EC0C 80008c10
	strne    r0, [r3, #0x41c]         ; 0208EC10 1c048315
	ldr      r3, [pc, #0x20]          ; 0208EC14 20309fe5
	mov      ip, #0                   ; 0208EC18 00c0a0e3
	ldr      r0, [pc, #0x1c]          ; 0208EC1C 1c009fe5
	strh     ip, [r3, #0x1a]          ; 0208EC20 bac1c3e1
	str      r1, [r0, #0x420]         ; 0208EC24 201480e5
	str      r2, [r0, #0x424]         ; 0208EC28 242480e5
	strb     ip, [r0, #0x436]         ; 0208EC2C 36c4c0e5
	sub      r0, ip, #1               ; 0208EC30 01004ce2
	strh     r0, [r3, #0x34]          ; 0208EC34 b403c3e1
	pop      {r3, pc}                 ; 0208EC38 0880bde8
	.word    0x02232700          ; 0208EC3C
	.word    0x02232300          ; 0208EC40


Sub_0208EC44::
; Leaf function (calls nothing)
; arm at 0x0208EC44, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0208EC44 10009fe5
	ldrsh    r0, [r0, #0x18]          ; 0208EC48 f801d0e1
	cmp      r0, #0                   ; 0208EC4C 000050e3
	movne    r0, #1                   ; 0208EC50 0100a013
	moveq    r0, #0                   ; 0208EC54 0000a003
	bx       lr                       ; 0208EC58 1eff2fe1
	.word    0x02232700          ; 0208EC5C


Sub_0208EC60::
; General logic (not yet identified)
; arm at 0x0208EC60, 0x48 bytes
; calls: Thunk_0208A154, Sub_0208DF4C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0208EC60 08402de9
	bl       Thunk_0208A154           ; 0208EC64 3aedffeb
	ldr      r2, [pc, #0x30]          ; 0208EC68 30209fe5
	mov      r3, #0x1f                ; 0208EC6C 1f30a0e3
	ldr      r1, [pc, #0x2c]          ; 0208EC70 2c109fe5
	str      r0, [r2, #0x414]         ; 0208EC74 140482e5
	mov      r0, #0                   ; 0208EC78 0000a0e3
	strh     r0, [r1, #0x18]          ; 0208EC7C b801c1e1
	strh     r0, [r1, #0x1a]          ; 0208EC80 ba01c1e1
	strh     r3, [r1, #0x30]          ; 0208EC84 b033c1e1
	strh     r3, [r1, #0x32]          ; 0208EC88 b233c1e1
	sub      r0, r3, #0x20            ; 0208EC8C 200043e2
	str      r0, [r2, #0x410]         ; 0208EC90 100482e5
	strh     r0, [r1, #0x34]          ; 0208EC94 b403c1e1
	bl       Sub_0208DF4C             ; 0208EC98 abfcffeb
	pop      {r3, pc}                 ; 0208EC9C 0880bde8
	.word    0x02232300          ; 0208ECA0
	.word    0x02232700          ; 0208ECA4


Sub_0208ECA8::
; General logic (not yet identified)
; arm at 0x0208ECA8, 0x74 bytes
; calls: Sub_0208D648, Sub_0208DFCC, AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208ECA8 38402de9
	ldr      r4, [pc, #0x40]          ; 0208ECAC 40409fe5
	mvn      r5, #0                   ; 0208ECB0 0050e0e3
	ldr      r0, [r4, #0x410]         ; 0208ECB4 100494e5
	cmp      r0, r5                   ; 0208ECB8 050050e1
	beq      .loc_0208ECC8            ; 0208ECBC 0100000a
	bl       Sub_0208D648             ; 0208ECC0 60faffeb
	str      r5, [r4, #0x410]         ; 0208ECC4 105484e5
.loc_0208ECC8:
	bl       Sub_0208DFCC             ; 0208ECC8 bffcffeb
	ldr      r0, [pc, #0x20]          ; 0208ECCC 20009fe5
	ldr      r4, [r0, #0x414]         ; 0208ECD0 144490e5
	cmp      r4, #0                   ; 0208ECD4 000054e3
	beq      .loc_0208ECE0            ; 0208ECD8 0000000a
	bl       AllocCountDec            ; 0208ECDC 13adffeb
.loc_0208ECE0:
	ldr      r0, [pc, #0x10]          ; 0208ECE0 10009fe5
	mov      r1, r4                   ; 0208ECE4 0410a0e1
	ldr      r0, [r0]                 ; 0208ECE8 000090e5
	bl       HeapFree                 ; 0208ECEC 8266feeb
	pop      {r3, r4, r5, pc}         ; 0208ECF0 3880bde8
	.word    0x02232300          ; 0208ECF4
	.word    0x02173614          ; 0208ECF8
	.word    0xE59F0004          ; 0208ECFC
	.word    0xE1D003F0          ; 0208ED00
	.word    0xE12FFF1E          ; 0208ED04
	.word    0x02232700          ; 0208ED08
	.word    0xE59F0004          ; 0208ED0C
	.word    0xE5D00436          ; 0208ED10
	.word    0xE12FFF1E          ; 0208ED14
	.word    0x02232300          ; 0208ED18


Sub_0208ED1C::
; Leaf function (calls nothing)
; arm at 0x0208ED1C, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 0208ED1C 0c109fe5
	mvn      r2, #0                   ; 0208ED20 0020e0e3
	ldrsh    r0, [r1, #0x34]          ; 0208ED24 f403d1e1
	strh     r2, [r1, #0x34]          ; 0208ED28 b423c1e1
	bx       lr                       ; 0208ED2C 1eff2fe1
	.word    0x02232700          ; 0208ED30


BtleffScriptRun::
; BTLEFF.BIN script interpreter: 8-byte commands (s16 op,a,b,c) at
; [0x02232300+0x41C]; see tools/btleff.py and docs/battle_animation.md.
; arm at 0x0208ED34, 0x400 bytes
; calls: GfxDrawClipped, Sub_0208D648, BtleffSlotsBusy, BtleffSlotsTick
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0208ED34 f04f2de9
	sub      sp, sp, #0x1c            ; 0208ED38 1cd04de2
	; ptr 0x02121D64
	ldr      r0, [pc, #0x3d8]         ; 0208ED3C d8039fe5
	ldr      r5, [pc, #0x3d8]         ; 0208ED40 d8539fe5
	add      r4, sp, #0xc             ; 0208ED44 0c408de2
	ldm      r0, {r0, r1, r2, r3}     ; 0208ED48 0f0090e8
	stm      r4, {r0, r1, r2, r3}     ; 0208ED4C 0f0084e8
	ldrsh    r0, [r5, #0x18]          ; 0208ED50 f801d5e1
	mov      sl, #0                   ; 0208ED54 00a0a0e3
	cmp      r0, #1                   ; 0208ED58 010050e3
	bne      .loc_0208F054            ; 0208ED5C bc00001a
	ldr      r4, [pc, #0x3bc]         ; 0208ED60 bc439fe5
	mvn      r6, #0                   ; 0208ED64 0060e0e3
.loc_0208ED68:
	ldr      r0, [r4, #0x41c]         ; 0208ED68 1c0494e5
	ldrsh    fp, [r0]                 ; 0208ED6C f0b0d0e1
	ldrsh    r7, [r0, #2]             ; 0208ED70 f270d0e1
	ldrsh    r8, [r0, #4]             ; 0208ED74 f480d0e1
	ldrsh    sb, [r0, #6]             ; 0208ED78 f690d0e1
	cmp      fp, #0                   ; 0208ED7C 00005be3
	bge      .loc_0208EE00            ; 0208ED80 1e0000aa
	strh     sl, [r5, #0x18]          ; 0208ED84 b8a1c5e1
	strh     sl, [r5, #0x1a]          ; 0208ED88 baa1c5e1
	mov      r0, #0x40                ; 0208ED8C 4000a0e3
	str      r0, [sp]                 ; 0208ED90 00008de5
	mov      r0, #0x20                ; 0208ED94 2000a0e3
	stmib    sp, {r0, sl}             ; 0208ED98 01048de9
	ldr      r0, [pc, #0x384]         ; 0208ED9C 84039fe5
	ldr      r1, [pc, #0x380]         ; 0208EDA0 80139fe5
	ldr      r0, [r0, #0x44]          ; 0208EDA4 440090e5
	ldr      r1, [r1, #0x48]          ; 0208EDA8 481091e5
	mov      r2, sl                   ; 0208EDAC 0a20a0e1
	mov      r3, sl                   ; 0208EDB0 0a30a0e1
	bl       GfxDrawClipped           ; 0208EDB4 ceb9ffeb
	mov      r0, #0x40                ; 0208EDB8 4000a0e3
	str      r0, [sp]                 ; 0208EDBC 00008de5
	mov      r0, #0x20                ; 0208EDC0 2000a0e3
	stmib    sp, {r0, sl}             ; 0208EDC4 01048de9
	ldr      r0, [pc, #0x358]         ; 0208EDC8 58039fe5
	ldr      r1, [pc, #0x354]         ; 0208EDCC 54139fe5
	ldr      r0, [r0, #0x44]          ; 0208EDD0 440090e5
	ldr      r1, [r1, #0x4c]          ; 0208EDD4 4c1091e5
	mov      r2, sl                   ; 0208EDD8 0a20a0e1
	mov      r3, sl                   ; 0208EDDC 0a30a0e1
	bl       GfxDrawClipped           ; 0208EDE0 c3b9ffeb
	strb     sl, [r4, #0x436]         ; 0208EDE4 36a4c4e5
	strh     r6, [r5, #0x34]          ; 0208EDE8 b463c5e1
	ldr      r0, [r4, #0x410]         ; 0208EDEC 100494e5
	cmp      r0, r6                   ; 0208EDF0 060050e1
	beq      .loc_0208EE00            ; 0208EDF4 0100000a
	bl       Sub_0208D648             ; 0208EDF8 12faffeb
	str      r6, [r4, #0x410]         ; 0208EDFC 106484e5
.loc_0208EE00:
	cmp      fp, #0xb                 ; 0208EE00 0b005be3
	addls    pc, pc, fp, lsl #2       ; 0208EE04 0bf18f90
	b        .loc_0208F044            ; 0208EE08 8d0000ea
	.word    0xEA00000A          ; 0208EE0C
	.word    0xEA00000C          ; 0208EE10
	.word    0xEA00008A          ; 0208EE14
	.word    0xEA000089          ; 0208EE18
	.word    0xEA00000B          ; 0208EE1C
	.word    0xEA000015          ; 0208EE20
	.word    0xEA000029          ; 0208EE24
	.word    0xEA00002A          ; 0208EE28
	.word    0xEA00002B          ; 0208EE2C
	.word    0xEA000043          ; 0208EE30
	.word    0xEA00004F          ; 0208EE34
	.word    0xEA000079          ; 0208EE38
	.word    0xE287001F          ; 0208EE3C
	.word    0xE1C503B2          ; 0208EE40
	.word    0xEA00007B          ; 0208EE44
	.word    0xE3A00003          ; 0208EE48
	.word    0xEA000047          ; 0208EE4C
	.word    0xE2470FFA          ; 0208EE50
	.word    0xE2800023          ; 0208EE54
	.word    0xE2800C09          ; 0208EE58
	.word    0xE1D511BA          ; 0208EE5C
	.word    0xE5943420          ; 0208EE60
	.word    0xE5942424          ; 0208EE64
	.word    0xE0887003          ; 0208EE68
	.word    0xE0893002          ; 0208EE6C
	.word    0xE2872002          ; 0208EE70
	.word    0xEBFFFC2B          ; 0208EE74
	.word    0xEA00002D          ; 0208EE78
	.word    0xE5D40436          ; 0208EE7C
	.word    0xE3100001          ; 0208EE80
	.word    0xE1A00007          ; 0208EE84
	.word    0x0A000004          ; 0208EE88
	.word    0xE58DA000          ; 0208EE8C
	.word    0xE1A02008          ; 0208EE90
	.word    0xE1A03009          ; 0208EE94
	.word    0xE1D511BA          ; 0208EE98
	.word    0xEA000009          ; 0208EE9C
	.word    0xE58DA000          ; 0208EEA0
	.word    0xE5947420          ; 0208EEA4
	.word    0xE5943424          ; 0208EEA8
	.word    0xE1A02147          ; 0208EEAC
	.word    0xE0872EA2          ; 0208EEB0
	.word    0xE1A07143          ; 0208EEB4
	.word    0xE0833EA7          ; 0208EEB8
	.word    0xE1D511BA          ; 0208EEBC
	.word    0xE08821C2          ; 0208EEC0
	.word    0xE08931C3          ; 0208EEC4
	.word    0xEBFFFB9D          ; 0208EEC8
	.word    0xEA000018          ; 0208EECC
	.word    0xE1C573B4          ; 0208EED0
	.word    0xEA000057          ; 0208EED4
	.word    0xE3A00002          ; 0208EED8
	.word    0xEA000023          ; 0208EEDC
	.word    0xE5D40436          ; 0208EEE0
	.word    0xE3A01001          ; 0208EEE4
	.word    0xE3100002          ; 0208EEE8
	.word    0xE1A00007          ; 0208EEEC
	.word    0x0A000004          ; 0208EEF0
	.word    0xE58D1000          ; 0208EEF4
	.word    0xE1A02008          ; 0208EEF8
	.word    0xE1A03009          ; 0208EEFC
	.word    0xE1D511BA          ; 0208EF00
	.word    0xEA000009          ; 0208EF04
	.word    0xE58D1000          ; 0208EF08
	.word    0xE5947420          ; 0208EF0C
	.word    0xE5943424          ; 0208EF10
	.word    0xE1A02147          ; 0208EF14
	.word    0xE0872EA2          ; 0208EF18
	.word    0xE1A07143          ; 0208EF1C
	.word    0xE0833EA7          ; 0208EF20
	.word    0xE1D511BA          ; 0208EF24
	.word    0xE08821C2          ; 0208EF28
	.word    0xE08931C3          ; 0208EF2C
	.word    0xEBFFFB83          ; 0208EF30
	.word    0xE1D501FA          ; 0208EF34
	.word    0xE2800001          ; 0208EF38
	.word    0xE1C501BA          ; 0208EF3C
	.word    0xEA00003C          ; 0208EF40
	.word    0xE5D40436          ; 0208EF44
	.word    0xE3570000          ; 0208EF48
	.word    0x13800001          ; 0208EF4C
	.word    0x020000FE          ; 0208EF50
	.word    0xE5C40436          ; 0208EF54
	.word    0xE20000FF          ; 0208EF58
	.word    0xE3580000          ; 0208EF5C
	.word    0x13800002          ; 0208EF60
	.word    0x020000FD          ; 0208EF64
	.word    0xE5C40436          ; 0208EF68
	.word    0xE3A00004          ; 0208EF6C
	.word    0xE1C501B8          ; 0208EF70
	.word    0xEA000032          ; 0208EF74
	.word    0xE5940410          ; 0208EF78
	.word    0xE1500006          ; 0208EF7C
	.word    0x1A000026          ; 0208EF80
	.word    0xE1A00009          ; 0208EF84
	.word    0xEBFE5348          ; 0208EF88
	.word    0xE1A01000          ; 0208EF8C
	.word    0xE59F0194          ; 0208EF90
	.word    0xEBFE55CF          ; 0208EF94
	.word    0xE1A0100A          ; 0208EF98
	.word    0xEBFE52C0          ; 0208EF9C
	.word    0xE1A00009          ; 0208EFA0
	.word    0x9A00000A          ; 0208EFA4
	.word    0xEBFE5340          ; 0208EFA8
	.word    0xE1A01000          ; 0208EFAC
	.word    0xE59F0174          ; 0208EFB0
	.word    0xEBFE55C7          ; 0208EFB4
	.word    0xE1A01000          ; 0208EFB8
	.word    0xE59F016C          ; 0208EFBC
	.word    0xEBFE55C4          ; 0208EFC0
	.word    0xE1A01000          ; 0208EFC4
	.word    0xE3A0043F          ; 0208EFC8
	.word    0xEBFE5639          ; 0208EFCC
	.word    0xEA000008          ; 0208EFD0
	.word    0xEBFE5335          ; 0208EFD4
	.word    0xE1A01000          ; 0208EFD8
	.word    0xE59F0148          ; 0208EFDC
	.word    0xEBFE55BC          ; 0208EFE0
	.word    0xE1A01000          ; 0208EFE4
	.word    0xE59F0140          ; 0208EFE8
	.word    0xEBFE55B9          ; 0208EFEC
	.word    0xE3A0143F          ; 0208EFF0
	.word    0xEBFE56BB          ; 0208EFF4
	.word    0xEBFE54D6          ; 0208EFF8
	.word    0xE58DA000          ; 0208EFFC
	.word    0xE1A02000          ; 0208F000
	.word    0xE58DA004          ; 0208F004
	.word    0xE28D100C          ; 0208F008
	.word    0xE7913107          ; 0208F00C
	.word    0xE1A00008          ; 0208F010
	.word    0xE3A01078          ; 0208F014
	.word    0xEBFFF836          ; 0208F018
	.word    0xE5840410          ; 0208F01C
	.word    0xEA000004          ; 0208F020
	.word    0xE5940410          ; 0208F024
	.word    0xE1500006          ; 0208F028
	.word    0x0A000001          ; 0208F02C
	.word    0xEBFFF984          ; 0208F030
	.word    0xE5846410          ; 0208F034
	.word    0xE594041C          ; 0208F038
	.word    0xE2800008          ; 0208F03C
	.word    0xE584041C          ; 0208F040
.loc_0208F044:
	ldrsh    r0, [r5, #0x18]          ; 0208F044 f801d5e1
	cmp      r0, #1                   ; 0208F048 010050e3
	beq      .loc_0208ED68            ; 0208F04C 45ffff0a
	b        .loc_0208F110            ; 0208F050 2e0000ea
.loc_0208F054:
	cmp      r0, #2                   ; 0208F054 020050e3
	bne      .loc_0208F088            ; 0208F058 0a00001a
	bl       BtleffSlotsBusy          ; 0208F05C 9afbffeb
	cmp      r0, #0                   ; 0208F060 000050e3
	bne      .loc_0208F110            ; 0208F064 2900001a
	ldr      r1, [pc, #0xb4]          ; 0208F068 b4109fe5
	mov      r0, #1                   ; 0208F06C 0100a0e3
	strh     r0, [r5, #0x18]          ; 0208F070 b801c5e1
	ldr      r0, [r1, #0x41c]         ; 0208F074 1c0491e5
	add      r0, r0, #8               ; 0208F078 080080e2
	str      r0, [r1, #0x41c]         ; 0208F07C 1c0481e5
	strh     sl, [r5, #0x1a]          ; 0208F080 baa1c5e1
	b        .loc_0208F110            ; 0208F084 210000ea
.loc_0208F088:
	cmp      r0, #3                   ; 0208F088 030050e3
	bne      .loc_0208F0F0            ; 0208F08C 1700001a
	ldrsh    r1, [r5, #0x30]          ; 0208F090 f013d5e1
	ldrsh    r0, [r5, #0x32]          ; 0208F094 f203d5e1
	cmp      r1, r0                   ; 0208F098 000051e1
	addlt    r0, r1, #1               ; 0208F09C 010081b2
	strhlt   r0, [r5, #0x30]          ; 0208F0A0 b003c5b1
	ldr      r0, [pc, #0x74]          ; 0208F0A4 74009fe5
	ldrsh    r2, [r0, #0x30]          ; 0208F0A8 f023d0e1
	ldrsh    r1, [r0, #0x32]          ; 0208F0AC f213d0e1
	cmp      r2, r1                   ; 0208F0B0 010052e1
	subgt    r1, r2, #1               ; 0208F0B4 011042c2
	ldr      r2, [pc, #0x60]          ; 0208F0B8 60209fe5
	strhgt   r1, [r0, #0x30]          ; 0208F0BC b013c0c1
	ldrsh    r1, [r2, #0x30]          ; 0208F0C0 f013d2e1
	ldrsh    r0, [r2, #0x32]          ; 0208F0C4 f203d2e1
	cmp      r1, r0                   ; 0208F0C8 000051e1
	bne      .loc_0208F110            ; 0208F0CC 0f00001a
	ldr      r1, [pc, #0x4c]          ; 0208F0D0 4c109fe5
	mov      r0, #1                   ; 0208F0D4 0100a0e3
	strh     r0, [r2, #0x18]          ; 0208F0D8 b801c2e1
	ldr      r0, [r1, #0x41c]         ; 0208F0DC 1c0491e5
	add      r0, r0, #8               ; 0208F0E0 080080e2
	str      r0, [r1, #0x41c]         ; 0208F0E4 1c0481e5
	strh     sl, [r2, #0x1a]          ; 0208F0E8 baa1c2e1
	b        .loc_0208F110            ; 0208F0EC 070000ea
.loc_0208F0F0:
	cmp      r0, #4                   ; 0208F0F0 040050e3
	bne      .loc_0208F110            ; 0208F0F4 0500001a
	ldr      r0, [pc, #0x24]          ; 0208F0F8 24009fe5
	ldr      r1, [r0, #0x41c]         ; 0208F0FC 1c1490e5
	add      r1, r1, #8               ; 0208F100 081081e2
	str      r1, [r0, #0x41c]         ; 0208F104 1c1480e5
	mov      r0, #1                   ; 0208F108 0100a0e3
	strh     r0, [r5, #0x18]          ; 0208F10C b801c5e1
.loc_0208F110:
	bl       BtleffSlotsTick          ; 0208F110 bafbffeb
	add      sp, sp, #0x1c            ; 0208F114 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0208F118 f08fbde8
	.word    0x02121D64          ; 0208F11C
	.word    0x02232700          ; 0208F120
	.word    0x02232300          ; 0208F124
	.word    0x022312A8          ; 0208F128
	.word    0x3DCCCCCD          ; 0208F12C
	.word    0x45800000          ; 0208F130


Sub_0208F134::
; General logic (not yet identified)
; arm at 0x0208F134, 0x60 bytes
; calls: TaskCreate, Sub_0208F5CC
; called from 5 known site(s)
	.arm
	push     {r4, lr}                 ; 0208F134 10402de9
	mov      r2, r0                   ; 0208F138 0020a0e1
	mov      r4, r1                   ; 0208F13C 0140a0e1
	; func pointer
	ldr      r0, [pc, #0x20]          ; 0208F140 20009fe5
	mov      r1, r2                   ; 0208F144 0210a0e1
	bl       TaskCreate               ; 0208F148 b7a7ffeb
	; func pointer
	ldr      r2, [pc, #0x18]          ; 0208F14C 18209fe5
	ldr      r1, [pc, #0x18]          ; 0208F150 18109fe5
	str      r2, [r0, #0x10]          ; 0208F154 102080e5
	str      r0, [r1]                 ; 0208F158 000081e5
	str      r4, [r0, #0x24]          ; 0208F15C 244080e5
	bl       Sub_0208F5CC             ; 0208F160 190100eb
	pop      {r4, pc}                 ; 0208F164 1080bde8
	; func pointer -> Sub_020901C4
	.word    0x020901C4          ; 0208F168
	; func pointer -> Sub_0208F6B4
	.word    0x0208F6B4          ; 0208F16C
	.word    0x02232738          ; 0208F170
	.word    0xE59F1010          ; 0208F174
	.word    0xE59FC010          ; 0208F178
	.word    0xE5911000          ; 0208F17C
	.word    0xE3A02020          ; 0208F180
	.word    0xE591101C          ; 0208F184
	.word    0xE12FFF1C          ; 0208F188
	.word    0x02232738          ; 0208F18C
	; func pointer -> MiCpuCopy8
	.word    0x02008100          ; 0208F190


Sub_0208F194::
; General logic (not yet identified)
; arm at 0x0208F194, 0x164 bytes
; calls: Sub_020892D0, GfxResourceFree, Sub_020CA888, GfxDrawClipped, MiCpuCopy8
; called from 6 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0208F194 f0402de9
	sub      sp, sp, #0xc             ; 0208F198 0cd04de2
	cmp      r0, #0                   ; 0208F19C 000050e3
	bne      .loc_0208F2B4            ; 0208F1A0 4300001a
	ldr      r4, [pc, #0x148]         ; 0208F1A4 48419fe5
	ldr      r1, [r4]                 ; 0208F1A8 001094e5
	ldrsb    r0, [r1, #0x22]          ; 0208F1AC d202d1e1
	cmp      r0, #0                   ; 0208F1B0 000050e3
	beq      .loc_0208F210            ; 0208F1B4 1500000a
	ldr      r0, [r1, #0x1c]          ; 0208F1B8 1c0091e5
	add      r0, r0, #0x3e8           ; 0208F1BC fa0f80e2
	add      r0, r0, #0x800           ; 0208F1C0 020b80e2
	bl       Sub_020892D0             ; 0208F1C4 41e8ffeb
	ldr      r0, [r4]                 ; 0208F1C8 000094e5
	ldr      r0, [r0, #0x1c]          ; 0208F1CC 1c0090e5
	add      r0, r0, #0x3e8           ; 0208F1D0 fa0f80e2
	add      r0, r0, #0x800           ; 0208F1D4 020b80e2
	bl       GfxResourceFree          ; 0208F1D8 0ee8ffeb
	ldr      r0, [r4]                 ; 0208F1DC 000094e5
	ldr      r0, [r0, #0x1c]          ; 0208F1E0 1c0090e5
	add      r0, r0, #0x38            ; 0208F1E4 380080e2
	add      r0, r0, #0xc00           ; 0208F1E8 030b80e2
	bl       Sub_020892D0             ; 0208F1EC 37e8ffeb
	ldr      r0, [r4]                 ; 0208F1F0 000094e5
	ldr      r0, [r0, #0x1c]          ; 0208F1F4 1c0090e5
	add      r0, r0, #0x38            ; 0208F1F8 380080e2
	add      r0, r0, #0xc00           ; 0208F1FC 030b80e2
	bl       GfxResourceFree          ; 0208F200 04e8ffeb
	ldr      r0, [r4]                 ; 0208F204 000094e5
	mov      r1, #0                   ; 0208F208 0010a0e3
	strb     r1, [r0, #0x22]          ; 0208F20C 2210c0e5
.loc_0208F210:
	ldr      r7, [pc, #0xdc]          ; 0208F210 dc709fe5
	mov      r6, #0                   ; 0208F214 0060a0e3
	ldr      r0, [r7]                 ; 0208F218 000097e5
	mov      r5, #0x20                ; 0208F21C 2050a0e3
	ldr      r1, [r0, #0x1c]          ; 0208F220 1c1090e5
	mov      r0, r6                   ; 0208F224 0600a0e1
	add      r2, r1, #0x364           ; 0208F228 d92f81e2
	mov      r1, r5                   ; 0208F22C 0510a0e1
	add      r2, r2, #0x800           ; 0208F230 022b82e2
	bl       Sub_020CA888             ; 0208F234 93ed00eb
	ldr      r0, [r7]                 ; 0208F238 000097e5
	mov      r4, #0x18                ; 0208F23C 1840a0e3
	ldr      r1, [r0, #0x1c]          ; 0208F240 1c1090e5
	mov      r2, r6                   ; 0208F244 0620a0e1
	str      r5, [sp]                 ; 0208F248 00508de5
	stmib    sp, {r4, r6}             ; 0208F24C 50008de9
	ldrsh    r3, [r1, #0x12]          ; 0208F250 f231d1e1
	ldm      r1, {r0, r1}             ; 0208F254 030091e8
	bl       GfxDrawClipped           ; 0208F258 a5b8ffeb
	ldr      r0, [r7]                 ; 0208F25C 000097e5
	ldr      r2, [r0, #0x1c]          ; 0208F260 1c2090e5
	ldmib    r2, {r0, r1}             ; 0208F264 030092e9
	cmp      r1, r0                   ; 0208F268 000051e1
	beq      .loc_0208F28C            ; 0208F26C 0600000a
	str      r5, [sp]                 ; 0208F270 00508de5
	stmib    sp, {r4, r6}             ; 0208F274 50008de9
	ldrsh    r3, [r2, #0x12]          ; 0208F278 f231d2e1
	ldr      r0, [r2]                 ; 0208F27C 000092e5
	ldr      r1, [r2, #8]             ; 0208F280 081092e5
	mov      r2, r6                   ; 0208F284 0620a0e1
	bl       GfxDrawClipped           ; 0208F288 99b8ffeb
.loc_0208F28C:
	ldr      r1, [pc, #0x60]          ; 0208F28C 60109fe5
	mov      r2, #0                   ; 0208F290 0020a0e3
	ldr      r0, [r1]                 ; 0208F294 000091e5
	add      sp, sp, #0xc             ; 0208F298 0cd08de2
	ldr      r0, [r0, #0x1c]          ; 0208F29C 1c0090e5
	add      r0, r0, #0xc00           ; 0208F2A0 030b80e2
	strh     r2, [r0, #0x88]          ; 0208F2A4 b828c0e1
	ldr      r0, [r1]                 ; 0208F2A8 000091e5
	strh     r2, [r0, #0x20]          ; 0208F2AC b022c0e1
	pop      {r4, r5, r6, r7, pc}     ; 0208F2B0 f080bde8
.loc_0208F2B4:
	ldr      r4, [pc, #0x38]          ; 0208F2B4 38409fe5
	mov      r3, #0x64                ; 0208F2B8 6430a0e3
	ldr      r1, [r4]                 ; 0208F2BC 001094e5
	mov      r2, #0x78                ; 0208F2C0 7820a0e3
	strh     r3, [r1, #0x20]          ; 0208F2C4 b032c1e1
	ldr      r1, [r4]                 ; 0208F2C8 001094e5
	ldr      r1, [r1, #0x1c]          ; 0208F2CC 1c1091e5
	add      r1, r1, #0x20            ; 0208F2D0 201081e2
	bl       MiCpuCopy8               ; 0208F2D4 89e3fdeb
	ldr      r0, [r4]                 ; 0208F2D8 000094e5
	mov      r1, #1                   ; 0208F2DC 0110a0e3
	ldr      r0, [r0, #0x1c]          ; 0208F2E0 1c0090e5
	add      r0, r0, #0xc00           ; 0208F2E4 030b80e2
	strh     r1, [r0, #0x88]          ; 0208F2E8 b818c0e1
	add      sp, sp, #0xc             ; 0208F2EC 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0208F2F0 f080bde8
	.word    0x02232738          ; 0208F2F4


Sub_0208F2F8::
; General logic (not yet identified)
; arm at 0x0208F2F8, 0x34 bytes
; calls: Sub_02079118
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 0208F2F8 08402de9
	ldr      r1, [pc, #0x24]          ; 0208F2FC 24109fe5
	ldr      r0, [r1]                 ; 0208F300 000091e5
	cmp      r0, #0                   ; 0208F304 000050e3
	popeq    {r3, pc}                 ; 0208F308 0880bd08
	ldr      r0, [r0, #0x1c]          ; 0208F30C 1c0090e5
	mov      r2, #0                   ; 0208F310 0020a0e3
	add      r0, r0, #0xc00           ; 0208F314 030b80e2
	strh     r2, [r0, #0x88]          ; 0208F318 b828c0e1
	ldr      r0, [r1]                 ; 0208F31C 000091e5
	bl       Sub_02079118             ; 0208F320 7ca7ffeb
	pop      {r3, pc}                 ; 0208F324 0880bde8
	.word    0x02232738          ; 0208F328


Sub_0208F32C::
; General logic (not yet identified)
; arm at 0x0208F32C, 0x30 bytes
; calls: MiCpuCopy8
; called from 6 known site(s)
	.arm
	push     {r4, lr}                 ; 0208F32C 10402de9
	ldr      r4, [pc, #0x20]          ; 0208F330 20409fe5
	mov      r2, #0x78                ; 0208F334 7820a0e3
	ldr      r1, [r4]                 ; 0208F338 001094e5
	ldr      r1, [r1, #0x1c]          ; 0208F33C 1c1091e5
	add      r1, r1, #0x20            ; 0208F340 201081e2
	bl       MiCpuCopy8               ; 0208F344 6de3fdeb
	ldr      r0, [r4]                 ; 0208F348 000094e5
	mov      r1, #1                   ; 0208F34C 0110a0e3
	strb     r1, [r0, #0x23]          ; 0208F350 2310c0e5
	pop      {r4, pc}                 ; 0208F354 1080bde8
	.word    0x02232738          ; 0208F358


Sub_0208F35C::
; General logic (not yet identified)
; arm at 0x0208F35C, 0xEC bytes
; calls: MiCpuFill8
; called from 9 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0208F35C 70402de9
	ldr      r5, [pc, #0xdc]          ; 0208F360 dc509fe5
	mov      r4, #0                   ; 0208F364 0040a0e3
	ldr      r0, [r5]                 ; 0208F368 000095e5
	mov      r1, r4                   ; 0208F36C 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 0208F370 1c0090e5
	mov      r2, #0x30                ; 0208F374 3020a0e3
	add      r0, r0, #0x98            ; 0208F378 980080e2
	bl       MiCpuFill8               ; 0208F37C 01e3fdeb
	ldr      r0, [r5]                 ; 0208F380 000095e5
	mov      r1, r4                   ; 0208F384 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 0208F388 1c0090e5
	mov      r2, #0x700               ; 0208F38C 072ca0e3
	add      r0, r0, #0xc8            ; 0208F390 c80080e2
	bl       MiCpuFill8               ; 0208F394 fbe2fdeb
	ldr      r0, [r5]                 ; 0208F398 000095e5
	mov      r1, r4                   ; 0208F39C 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 0208F3A0 1c0090e5
	mov      r2, #0x240               ; 0208F3A4 092da0e3
	add      r0, r0, #0x3c8           ; 0208F3A8 f20f80e2
	add      r0, r0, #0x400           ; 0208F3AC 010b80e2
	bl       MiCpuFill8               ; 0208F3B0 f4e2fdeb
	ldr      r0, [r5]                 ; 0208F3B4 000095e5
	mov      r6, #0x40                ; 0208F3B8 4060a0e3
	ldr      r0, [r0, #0x1c]          ; 0208F3BC 1c0090e5
	mov      r1, r4                   ; 0208F3C0 0410a0e1
	add      r0, r0, #0x208           ; 0208F3C4 820f80e2
	add      r0, r0, #0x800           ; 0208F3C8 020b80e2
	mov      r2, r6                   ; 0208F3CC 0620a0e1
	bl       MiCpuFill8               ; 0208F3D0 ece2fdeb
	mov      r2, r6                   ; 0208F3D4 0620a0e1
	ldr      r0, [r5]                 ; 0208F3D8 000095e5
	mov      r1, r4                   ; 0208F3DC 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 0208F3E0 1c0090e5
	add      r0, r0, #0x248           ; 0208F3E4 920f80e2
	add      r0, r0, #0x800           ; 0208F3E8 020b80e2
	bl       MiCpuFill8               ; 0208F3EC e5e2fdeb
	ldr      r0, [r5]                 ; 0208F3F0 000095e5
	mov      r1, r4                   ; 0208F3F4 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 0208F3F8 1c0090e5
	mov      r6, #8                   ; 0208F3FC 0860a0e3
	add      r0, r0, #0x2a8           ; 0208F400 aa0f80e2
	add      r0, r0, #0x800           ; 0208F404 020b80e2
	mov      r2, r6                   ; 0208F408 0620a0e1
	bl       MiCpuFill8               ; 0208F40C dde2fdeb
	mov      r2, r6                   ; 0208F410 0620a0e1
	ldr      r0, [r5]                 ; 0208F414 000095e5
	mov      r1, r4                   ; 0208F418 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 0208F41C 1c0090e5
	add      r0, r0, #0xab0           ; 0208F420 ab0e80e2
	bl       MiCpuFill8               ; 0208F424 d7e2fdeb
	ldr      r0, [r5]                 ; 0208F428 000095e5
	ldr      r0, [r0, #0x1c]          ; 0208F42C 1c0090e5
	str      r4, [r0, #0xabc]         ; 0208F430 bc4a80e5
	ldr      r0, [r5]                 ; 0208F434 000095e5
	ldr      r0, [r0, #0x1c]          ; 0208F438 1c0090e5
	str      r4, [r0, #0xac0]         ; 0208F43C c04a80e5
	pop      {r4, r5, r6, pc}         ; 0208F440 7080bde8
	.word    0x02232738          ; 0208F444


Sub_0208F448::
; Uses multiply instructions
; arm at 0x0208F448, 0x9C bytes
; calls: Strcpy
; called from 9 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0208F448 f8402de9
	ldr      r7, [pc, #0x8c]          ; 0208F44C 8c709fe5
	mov      r6, r0                   ; 0208F450 0060a0e1
	ldr      r0, [r7]                 ; 0208F454 000097e5
	mov      r4, r2                   ; 0208F458 0240a0e1
	ldr      r0, [r0, #0x1c]          ; 0208F45C 1c0090e5
	mov      r5, r1                   ; 0208F460 0150a0e1
	ldr      r2, [r0, #0xabc]         ; 0208F464 bc2a90e5
	cmp      r2, #0x20                ; 0208F468 200052e3
	popge    {r3, r4, r5, r6, r7, pc} ; 0208F46C f880bda8
	add      r1, r0, #0xc8            ; 0208F470 c81080e2
	mov      r0, #0x38                ; 0208F474 3800a0e3
	mla      r0, r2, r0, r1           ; 0208F478 921020e0
	mov      r1, r3                   ; 0208F47C 0310a0e1
	bl       Strcpy                   ; 0208F480 ed2dfeeb
	ldr      r0, [r7]                 ; 0208F484 000097e5
	ldr      r1, [r0, #0x1c]          ; 0208F488 1c1090e5
	ldr      r0, [r1, #0xabc]         ; 0208F48C bc0a91e5
	add      r0, r1, r0, lsl #1       ; 0208F490 800081e0
	add      r0, r0, #0xa00           ; 0208F494 0a0c80e2
	strh     r6, [r0, #8]             ; 0208F498 b860c0e1
	ldr      r0, [r7]                 ; 0208F49C 000097e5
	ldr      r1, [r0, #0x1c]          ; 0208F4A0 1c1090e5
	ldr      r0, [r1, #0xabc]         ; 0208F4A4 bc0a91e5
	add      r0, r1, r0, lsl #1       ; 0208F4A8 800081e0
	add      r0, r0, #0xa00           ; 0208F4AC 0a0c80e2
	strh     r5, [r0, #0x48]          ; 0208F4B0 b854c0e1
	ldr      r0, [r7]                 ; 0208F4B4 000097e5
	ldr      r1, [r0, #0x1c]          ; 0208F4B8 1c1090e5
	ldr      r0, [r1, #0xabc]         ; 0208F4BC bc0a91e5
	add      r0, r1, r0               ; 0208F4C0 000081e0
	strb     r4, [r0, #0xa88]         ; 0208F4C4 884ac0e5
	ldr      r0, [r7]                 ; 0208F4C8 000097e5
	ldr      r1, [r0, #0x1c]          ; 0208F4CC 1c1090e5
	ldr      r0, [r1, #0xabc]         ; 0208F4D0 bc0a91e5
	add      r0, r0, #1               ; 0208F4D4 010080e2
	str      r0, [r1, #0xabc]         ; 0208F4D8 bc0a81e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0208F4DC f880bde8
	.word    0x02232738          ; 0208F4E0


Sub_0208F4E4::
; Uses multiply instructions
; arm at 0x0208F4E4, 0xA0 bytes
; calls: Strcpy
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0208F4E4 f8402de9
	ldr      r4, [pc, #0x90]          ; 0208F4E8 90409fe5
	mov      r7, r0                   ; 0208F4EC 0070a0e1
	ldr      r0, [r4]                 ; 0208F4F0 000094e5
	mov      r5, r2                   ; 0208F4F4 0250a0e1
	ldr      r0, [r0, #0x1c]          ; 0208F4F8 1c0090e5
	mov      r6, r1                   ; 0208F4FC 0160a0e1
	ldr      r2, [r0, #0xac0]         ; 0208F500 c02a90e5
	cmp      r2, #4                   ; 0208F504 040052e3
	popge    {r3, r4, r5, r6, r7, pc} ; 0208F508 f880bda8
	add      r0, r0, #0x3c8           ; 0208F50C f20f80e2
	add      r1, r0, #0x400           ; 0208F510 011b80e2
	mov      r0, #0x90                ; 0208F514 9000a0e3
	mla      r0, r2, r0, r1           ; 0208F518 921020e0
	mov      r1, r3                   ; 0208F51C 0310a0e1
	bl       Strcpy                   ; 0208F520 c52dfeeb
	ldr      r0, [r4]                 ; 0208F524 000094e5
	ldr      r1, [r0, #0x1c]          ; 0208F528 1c1090e5
	ldr      r0, [r1, #0xac0]         ; 0208F52C c00a91e5
	add      r0, r1, r0, lsl #1       ; 0208F530 800081e0
	add      r0, r0, #0xa00           ; 0208F534 0a0c80e2
	strh     r7, [r0, #0xa8]          ; 0208F538 b87ac0e1
	ldr      r0, [r4]                 ; 0208F53C 000094e5
	ldr      r1, [r0, #0x1c]          ; 0208F540 1c1090e5
	ldr      r0, [r1, #0xac0]         ; 0208F544 c00a91e5
	add      r0, r1, r0, lsl #1       ; 0208F548 800081e0
	add      r0, r0, #0xa00           ; 0208F54C 0a0c80e2
	strh     r6, [r0, #0xb0]          ; 0208F550 b06bc0e1
	ldr      r0, [r4]                 ; 0208F554 000094e5
	ldr      r1, [r0, #0x1c]          ; 0208F558 1c1090e5
	ldr      r0, [r1, #0xac0]         ; 0208F55C c00a91e5
	add      r0, r1, r0               ; 0208F560 000081e0
	strb     r5, [r0, #0xab8]         ; 0208F564 b85ac0e5
	ldr      r0, [r4]                 ; 0208F568 000094e5
	ldr      r1, [r0, #0x1c]          ; 0208F56C 1c1090e5
	ldr      r0, [r1, #0xac0]         ; 0208F570 c00a91e5
	add      r0, r0, #1               ; 0208F574 010080e2
	str      r0, [r1, #0xac0]         ; 0208F578 c00a81e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0208F57C f880bde8
	.word    0x02232738          ; 0208F580


Sub_0208F584::
; General logic (not yet identified)
; arm at 0x0208F584, 0x48 bytes
; calls: MsgAllocSlot, MsgLoadPack, MsgGetString, Strcpy, MsgFreeSlot
; called from 13 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0208F584 70402de9
	mov      r6, r0                   ; 0208F588 0060a0e1
	mov      r5, r1                   ; 0208F58C 0150a0e1
	bl       MsgAllocSlot             ; 0208F590 0c5900eb
	mov      r4, r0                   ; 0208F594 0040a0e1
	mov      r1, #1                   ; 0208F598 0110a0e3
	mov      r2, #7                   ; 0208F59C 0720a0e3
	mov      r3, #0                   ; 0208F5A0 0030a0e3
	bl       MsgLoadPack              ; 0208F5A4 2b5800eb
	mov      r0, r4                   ; 0208F5A8 0400a0e1
	mov      r1, r6                   ; 0208F5AC 0610a0e1
	bl       MsgGetString             ; 0208F5B0 ad5800eb
	mov      r1, r0                   ; 0208F5B4 0010a0e1
	mov      r0, r5                   ; 0208F5B8 0500a0e1
	bl       Strcpy                   ; 0208F5BC 9e2dfeeb
	mov      r0, r4                   ; 0208F5C0 0400a0e1
	bl       MsgFreeSlot              ; 0208F5C4 935800eb
	pop      {r4, r5, r6, pc}         ; 0208F5C8 7080bde8


Sub_0208F5CC::
; General logic (not yet identified)
; arm at 0x0208F5CC, 0xE8 bytes
; calls: ResourceRefAcquire, HeapAlloc, AllocCountInc, MiCpuFill8, Sub_020CA784
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0208F5CC 70402de9
	mov      r0, #0                   ; 0208F5D0 0000a0e3
	bl       ResourceRefAcquire       ; 0208F5D4 d4e5ffeb
	ldr      r0, [pc, #0xc8]          ; 0208F5D8 c8009fe5
	ldr      r1, [pc, #0xc8]          ; 0208F5DC c8109fe5
	ldr      r0, [r0]                 ; 0208F5E0 000090e5
	mov      r2, #4                   ; 0208F5E4 0420a0e3
	bl       HeapAlloc                ; 0208F5E8 3764feeb
	movs     r6, r0                   ; 0208F5EC 0060b0e1
	beq      .loc_0208F5F8            ; 0208F5F0 0000000a
	bl       AllocCountInc            ; 0208F5F4 c7aaffeb
.loc_0208F5F8:
	ldr      r5, [pc, #0xb0]          ; 0208F5F8 b0509fe5
	mov      r4, #0                   ; 0208F5FC 0040a0e3
	ldr      r0, [r5]                 ; 0208F600 000095e5
	ldr      r2, [pc, #0xa0]          ; 0208F604 a0209fe5
	str      r6, [r0, #0x1c]          ; 0208F608 1c6080e5
	ldr      r0, [r5]                 ; 0208F60C 000095e5
	mov      r1, r4                   ; 0208F610 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 0208F614 1c0090e5
	bl       MiCpuFill8               ; 0208F618 5ae2fdeb
	ldr      r0, [r5]                 ; 0208F61C 000095e5
	mov      r2, #1                   ; 0208F620 0120a0e3
	strh     r4, [r0, #0x20]          ; 0208F624 b042c0e1
	ldr      r0, [r5]                 ; 0208F628 000095e5
	mov      lr, #2                   ; 0208F62C 02e0a0e3
	ldr      r0, [r0, #0x1c]          ; 0208F630 1c0090e5
	mov      ip, #0x40                ; 0208F634 40c0a0e3
	str      r2, [r0]                 ; 0208F638 002080e5
	ldr      r0, [r5]                 ; 0208F63C 000095e5
	mov      r3, #4                   ; 0208F640 0430a0e3
	ldr      r1, [r0, #0x1c]          ; 0208F644 1c1090e5
	mov      r0, r4                   ; 0208F648 0400a0e1
	str      lr, [r1, #4]             ; 0208F64C 04e081e5
	ldr      lr, [r5]                 ; 0208F650 00e095e5
	mov      r1, #0x20                ; 0208F654 2010a0e3
	ldr      lr, [lr, #0x1c]          ; 0208F658 1ce09ee5
	str      r2, [lr, #8]             ; 0208F65C 08208ee5
	ldr      r2, [r5]                 ; 0208F660 002095e5
	ldr      r2, [r2, #0x1c]          ; 0208F664 1c2092e5
	strh     r4, [r2, #0xc]           ; 0208F668 bc40c2e1
	ldr      r2, [r5]                 ; 0208F66C 002095e5
	ldr      r2, [r2, #0x1c]          ; 0208F670 1c2092e5
	strh     r4, [r2, #0xe]           ; 0208F674 be40c2e1
	ldr      r2, [r5]                 ; 0208F678 002095e5
	ldr      r2, [r2, #0x1c]          ; 0208F67C 1c2092e5
	strh     ip, [r2, #0x10]          ; 0208F680 b0c1c2e1
	ldr      r2, [r5]                 ; 0208F684 002095e5
	ldr      r2, [r2, #0x1c]          ; 0208F688 1c2092e5
	strh     r3, [r2, #0x12]          ; 0208F68C b231c2e1
	ldr      r2, [r5]                 ; 0208F690 002095e5
	ldr      r2, [r2, #0x1c]          ; 0208F694 1c2092e5
	add      r2, r2, #0x364           ; 0208F698 d92f82e2
	add      r2, r2, #0x800           ; 0208F69C 022b82e2
	bl       Sub_020CA784             ; 0208F6A0 37ec00eb
	pop      {r4, r5, r6, pc}         ; 0208F6A4 7080bde8
	.word    0x02173614          ; 0208F6A8
	.word    0x00000C8C          ; 0208F6AC
	.word    0x02232738          ; 0208F6B0


Sub_0208F6B4::
; General logic (not yet identified)
; arm at 0x0208F6B4, 0x13C bytes
; calls: Sub_020892D0, GfxResourceFree, Sub_020CA888, GfxDrawClipped, AllocCountDec, HeapFree, ResourceRefRelease
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0208F6B4 f0402de9
	sub      sp, sp, #0xc             ; 0208F6B8 0cd04de2
	ldr      r4, [pc, #0x124]         ; 0208F6BC 24419fe5
	ldr      r1, [r4]                 ; 0208F6C0 001094e5
	ldrsb    r0, [r1, #0x22]          ; 0208F6C4 d202d1e1
	cmp      r0, #0                   ; 0208F6C8 000050e3
	beq      .loc_0208F728            ; 0208F6CC 1500000a
	ldr      r0, [r1, #0x1c]          ; 0208F6D0 1c0091e5
	add      r0, r0, #0x3e8           ; 0208F6D4 fa0f80e2
	add      r0, r0, #0x800           ; 0208F6D8 020b80e2
	bl       Sub_020892D0             ; 0208F6DC fbe6ffeb
	ldr      r0, [r4]                 ; 0208F6E0 000094e5
	ldr      r0, [r0, #0x1c]          ; 0208F6E4 1c0090e5
	add      r0, r0, #0x3e8           ; 0208F6E8 fa0f80e2
	add      r0, r0, #0x800           ; 0208F6EC 020b80e2
	bl       GfxResourceFree          ; 0208F6F0 c8e6ffeb
	ldr      r0, [r4]                 ; 0208F6F4 000094e5
	ldr      r0, [r0, #0x1c]          ; 0208F6F8 1c0090e5
	add      r0, r0, #0x38            ; 0208F6FC 380080e2
	add      r0, r0, #0xc00           ; 0208F700 030b80e2
	bl       Sub_020892D0             ; 0208F704 f1e6ffeb
	ldr      r0, [r4]                 ; 0208F708 000094e5
	ldr      r0, [r0, #0x1c]          ; 0208F70C 1c0090e5
	add      r0, r0, #0x38            ; 0208F710 380080e2
	add      r0, r0, #0xc00           ; 0208F714 030b80e2
	bl       GfxResourceFree          ; 0208F718 bee6ffeb
	ldr      r0, [r4]                 ; 0208F71C 000094e5
	mov      r1, #0                   ; 0208F720 0010a0e3
	strb     r1, [r0, #0x22]          ; 0208F724 2210c0e5
.loc_0208F728:
	ldr      r7, [pc, #0xb8]          ; 0208F728 b8709fe5
	mov      r6, #0                   ; 0208F72C 0060a0e3
	ldr      r0, [r7]                 ; 0208F730 000097e5
	mov      r5, #0x20                ; 0208F734 2050a0e3
	ldr      r1, [r0, #0x1c]          ; 0208F738 1c1090e5
	mov      r0, r6                   ; 0208F73C 0600a0e1
	add      r2, r1, #0x364           ; 0208F740 d92f81e2
	mov      r1, r5                   ; 0208F744 0510a0e1
	add      r2, r2, #0x800           ; 0208F748 022b82e2
	bl       Sub_020CA888             ; 0208F74C 4dec00eb
	ldr      r0, [r7]                 ; 0208F750 000097e5
	mov      r4, #0x18                ; 0208F754 1840a0e3
	ldr      r1, [r0, #0x1c]          ; 0208F758 1c1090e5
	mov      r2, r6                   ; 0208F75C 0620a0e1
	str      r5, [sp]                 ; 0208F760 00508de5
	stmib    sp, {r4, r6}             ; 0208F764 50008de9
	ldrsh    r3, [r1, #0x12]          ; 0208F768 f231d1e1
	ldm      r1, {r0, r1}             ; 0208F76C 030091e8
	bl       GfxDrawClipped           ; 0208F770 5fb7ffeb
	ldr      r0, [r7]                 ; 0208F774 000097e5
	ldr      r2, [r0, #0x1c]          ; 0208F778 1c2090e5
	ldmib    r2, {r0, r1}             ; 0208F77C 030092e9
	cmp      r1, r0                   ; 0208F780 000051e1
	beq      .loc_0208F7A4            ; 0208F784 0600000a
	str      r5, [sp]                 ; 0208F788 00508de5
	stmib    sp, {r4, r6}             ; 0208F78C 50008de9
	ldrsh    r3, [r2, #0x12]          ; 0208F790 f231d2e1
	ldr      r0, [r2]                 ; 0208F794 000092e5
	ldr      r1, [r2, #8]             ; 0208F798 081092e5
	mov      r2, r6                   ; 0208F79C 0620a0e1
	bl       GfxDrawClipped           ; 0208F7A0 53b7ffeb
.loc_0208F7A4:
	ldr      r0, [pc, #0x3c]          ; 0208F7A4 3c009fe5
	ldr      r0, [r0]                 ; 0208F7A8 000090e5
	ldr      r4, [r0, #0x1c]          ; 0208F7AC 1c4090e5
	cmp      r4, #0                   ; 0208F7B0 000054e3
	beq      .loc_0208F7BC            ; 0208F7B4 0000000a
	bl       AllocCountDec            ; 0208F7B8 5caaffeb
.loc_0208F7BC:
	ldr      r0, [pc, #0x28]          ; 0208F7BC 28009fe5
	mov      r1, r4                   ; 0208F7C0 0410a0e1
	ldr      r0, [r0]                 ; 0208F7C4 000090e5
	bl       HeapFree                 ; 0208F7C8 cb63feeb
	mov      r4, #0                   ; 0208F7CC 0040a0e3
	mov      r0, r4                   ; 0208F7D0 0400a0e1
	bl       ResourceRefRelease       ; 0208F7D4 72e5ffeb
	ldr      r0, [pc, #8]             ; 0208F7D8 08009fe5
	str      r4, [r0]                 ; 0208F7DC 004080e5
	add      sp, sp, #0xc             ; 0208F7E0 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0208F7E4 f080bde8
	.word    0x02232738          ; 0208F7E8
	.word    0x02173614          ; 0208F7EC


Sub_0208F7F0::
; General logic (not yet identified)
; arm at 0x0208F7F0, 0x124 bytes
; calls: Sub_0208F914, Sub_020CA7D4, Sub_020CA930
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0208F7F0 f04f2de9
	sub      sp, sp, #0x44            ; 0208F7F4 44d04de2
	; ptr 0x02121E0C
	ldr      r5, [pc, #0x9a4]         ; 0208F7F8 a4599fe5
	add      r4, sp, #8               ; 0208F7FC 08408de2
	ldm      r5!, {r0, r1, r2, r3}    ; 0208F800 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 0208F804 0f00a4e8
	ldm      r5, {r0, r1}             ; 0208F808 030095e8
	stm      r4, {r0, r1}             ; 0208F80C 030084e8
	ldr      r7, [pc, #0x990]         ; 0208F810 90799fe5
	mov      r1, #0x61                ; 0208F814 6110a0e3
	ldr      r0, [r7]                 ; 0208F818 000097e5
	mov      r5, #0                   ; 0208F81C 0050a0e3
	ldr      r0, [r0, #0x1c]          ; 0208F820 1c0090e5
	mov      fp, #1                   ; 0208F824 01b0a0e3
	ldr      r0, [r0]                 ; 0208F828 000090e5
	mov      r8, r5                   ; 0208F82C 0580a0e1
	cmp      r0, #1                   ; 0208F830 010050e3
	ldr      r0, [r7]                 ; 0208F834 000097e5
	str      r1, [sp, #0x20]          ; 0208F838 20108de5
	ldr      r1, [r0, #0x1c]          ; 0208F83C 1c1090e5
	add      r4, sp, #0x20            ; 0208F840 20408de2
	ldrsh    r1, [r1, #0x10]          ; 0208F844 f011d1e1
	moveq    r8, fp                   ; 0208F848 0b80a001
	strb     r1, [sp, #0x38]          ; 0208F84C 3810cde5
	ldr      r1, [r0, #0x1c]          ; 0208F850 1c1090e5
	ldr      r1, [r1, #4]             ; 0208F854 041091e5
	strb     r1, [sp, #0x39]          ; 0208F858 3910cde5
	ldr      r1, [r0, #0x1c]          ; 0208F85C 1c1090e5
	ldr      r1, [r1, #0x14]          ; 0208F860 141091e5
	tst      r1, #1                   ; 0208F864 010011e3
	beq      Sub_0208F914             ; 0208F868 2900000a
	mov      r1, #0x10                ; 0208F86C 1010a0e3
	str      r1, [sp, #0x24]          ; 0208F870 24108de5
	ldr      r1, [r0, #0x1c]          ; 0208F874 1c1090e5
	ldrsh    r1, [r1, #0x12]          ; 0208F878 f211d1e1
	lsl      r1, r1, #3               ; 0208F87C 8111a0e1
	add      r1, r1, #0x20            ; 0208F880 201081e2
	str      r1, [sp, #0x28]          ; 0208F884 28108de5
	ldr      r1, [r0, #0x1c]          ; 0208F888 1c1090e5
	ldrsb    r0, [r1, #0x78]          ; 0208F88C d807d1e1
	cmp      r0, #0                   ; 0208F890 000050e3
	blt      Sub_0208F914             ; 0208F894 1e0000ba
	str      r5, [sp]                 ; 0208F898 00508de5
	str      r4, [sp, #4]             ; 0208F89C 04408de5
	cmp      r0, #0xc                 ; 0208F8A0 0c0050e3
	ldrsh    r2, [r1, #0xe]           ; 0208F8A4 fe20d1e1
	add      r0, r1, #0x364           ; 0208F8A8 d90f81e2
	bge      .loc_0208F8E0            ; 0208F8AC 0b0000aa
	add      r3, r2, #1               ; 0208F8B0 013082e2
	ldr      r1, [pc, #0x8f0]         ; 0208F8B4 f0189fe5
	mov      r2, r8                   ; 0208F8B8 0820a0e1
	add      r0, r0, #0x800           ; 0208F8BC 020b80e2
	and      r3, r3, #0xff            ; 0208F8C0 ff3003e2
	bl       Sub_020CA7D4             ; 0208F8C4 c2eb00eb
	ldr      r0, [r7]                 ; 0208F8C8 000097e5
	ldr      r1, [r0, #0x1c]          ; 0208F8CC 1c1090e5
	add      r0, r1, #0x364           ; 0208F8D0 d90f81e2
	ldrsb    r1, [r1, #0x78]          ; 0208F8D4 d817d1e1
	add      r0, r0, #0x800           ; 0208F8D8 020b80e2
	b        .loc_0208F910            ; 0208F8DC 0b0000ea
.loc_0208F8E0:
	add      r3, r2, #1               ; 0208F8E0 013082e2
	ldr      r1, [pc, #0x8c4]         ; 0208F8E4 c4189fe5
	mov      r2, r8                   ; 0208F8E8 0820a0e1
	add      r0, r0, #0x800           ; 0208F8EC 020b80e2
	and      r3, r3, #0xff            ; 0208F8F0 ff3003e2
	bl       Sub_020CA7D4             ; 0208F8F4 b6eb00eb
	ldr      r0, [r7]                 ; 0208F8F8 000097e5
	ldr      r0, [r0, #0x1c]          ; 0208F8FC 1c0090e5
	ldrsb    r1, [r0, #0x78]          ; 0208F900 d817d0e1
	add      r0, r0, #0x364           ; 0208F904 d90f80e2
	add      r0, r0, #0x800           ; 0208F908 020b80e2
	sub      r1, r1, #0xc             ; 0208F90C 0c1041e2
.loc_0208F910:
	bl       Sub_020CA930             ; 0208F910 06ec00eb


Sub_0208F914::
; General logic (not yet identified)
; arm at 0x0208F914, 0x164 bytes
; calls: Sub_020CA7D4, Sub_02090650, Sub_020CA930
; called from 1 known site(s)
	.arm
	ldr      r0, [r7]                 ; 0208F914 000097e5
	ldr      r1, [r0, #0x1c]          ; 0208F918 1c1090e5
	ldr      r1, [r1, #0x14]          ; 0208F91C 141091e5
	tst      r1, #4                   ; 0208F920 040011e3
	beq      .loc_0208F9D8            ; 0208F924 2b00000a
	mov      r3, #0xc8                ; 0208F928 c830a0e3
	str      r3, [sp, #0x24]          ; 0208F92C 24308de5
	ldr      r1, [r0, #0x1c]          ; 0208F930 1c1090e5
	mov      r2, r8                   ; 0208F934 0820a0e1
	ldrsh    r1, [r1, #0x12]          ; 0208F938 f211d1e1
	lsl      r1, r1, #3               ; 0208F93C 8111a0e1
	add      r1, r1, #0x1e            ; 0208F940 1e1081e2
	str      r1, [sp, #0x28]          ; 0208F944 28108de5
	ldr      r0, [r0, #0x1c]          ; 0208F948 1c0090e5
	add      r1, r3, #0x620           ; 0208F94C 621e83e2
	str      r5, [sp]                 ; 0208F950 00508de5
	str      r4, [sp, #4]             ; 0208F954 04408de5
	ldrsh    r3, [r0, #0xe]           ; 0208F958 fe30d0e1
	add      r0, r0, #0x368           ; 0208F95C da0f80e2
	add      r0, r0, #0x800           ; 0208F960 020b80e2
	and      r3, r3, #0xff            ; 0208F964 ff3003e2
	bl       Sub_020CA7D4             ; 0208F968 99eb00eb
	mov      r0, #0xab                ; 0208F96C ab00a0e3
	ldr      r3, [r7]                 ; 0208F970 003097e5
	str      r0, [sp, #0x24]          ; 0208F974 24008de5
	ldr      r0, [r3, #0x1c]          ; 0208F978 1c0093e5
	ldr      r1, [pc, #0x830]         ; 0208F97C 30189fe5
	ldrsh    r0, [r0, #0x12]          ; 0208F980 f201d0e1
	mov      r2, r8                   ; 0208F984 0820a0e1
	lsl      r0, r0, #3               ; 0208F988 8001a0e1
	add      r0, r0, #0x20            ; 0208F98C 200080e2
	str      r0, [sp, #0x28]          ; 0208F990 28008de5
	ldr      r0, [r3, #0x1c]          ; 0208F994 1c0093e5
	str      r5, [sp]                 ; 0208F998 00508de5
	str      r4, [sp, #4]             ; 0208F99C 04408de5
	ldrsh    r3, [r0, #0xe]           ; 0208F9A0 fe30d0e1
	add      r0, r0, #0x36c           ; 0208F9A4 db0f80e2
	add      r0, r0, #0x800           ; 0208F9A8 020b80e2
	add      r3, r3, #2               ; 0208F9AC 023083e2
	and      r3, r3, #0xff            ; 0208F9B0 ff3003e2
	bl       Sub_020CA7D4             ; 0208F9B4 86eb00eb
	ldr      r0, [r7]                 ; 0208F9B8 000097e5
	ldr      r3, [r0, #0x1c]          ; 0208F9BC 1c3090e5
	ldrsh    r1, [r3, #0xe]           ; 0208F9C0 fe10d3e1
	ldr      r0, [r3]                 ; 0208F9C4 000093e5
	ldrb     r2, [r3, #0x7a]          ; 0208F9C8 7a20d3e5
	ldrb     r3, [r3, #0x7b]          ; 0208F9CC 7b30d3e5
	and      r1, r1, #0xff            ; 0208F9D0 ff1001e2
	bl       Sub_02090650             ; 0208F9D4 1d0300eb
.loc_0208F9D8:
	ldr      r0, [r7]                 ; 0208F9D8 000097e5
	ldr      r1, [r0, #0x1c]          ; 0208F9DC 1c1090e5
	ldr      r1, [r1, #0x14]          ; 0208F9E0 141091e5
	tst      r1, #0x10                ; 0208F9E4 100011e3
	beq      .loc_0208FA5C            ; 0208F9E8 1b00000a
	mov      r1, #0x10                ; 0208F9EC 1010a0e3
	str      r1, [sp, #0x24]          ; 0208F9F0 24108de5
	ldr      r1, [r0, #0x1c]          ; 0208F9F4 1c1090e5
	ldrsh    r2, [r1, #0x12]          ; 0208F9F8 f221d1e1
	ldr      r1, [pc, #0x7b4]         ; 0208F9FC b4179fe5
	lsl      r2, r2, #3               ; 0208FA00 8221a0e1
	add      r2, r2, #0x30            ; 0208FA04 302082e2
	str      r2, [sp, #0x28]          ; 0208FA08 28208de5
	ldr      r0, [r0, #0x1c]          ; 0208FA0C 1c0090e5
	mov      r2, r8                   ; 0208FA10 0820a0e1
	str      r5, [sp]                 ; 0208FA14 00508de5
	str      r4, [sp, #4]             ; 0208FA18 04408de5
	ldrsh    r3, [r0, #0xe]           ; 0208FA1C fe30d0e1
	add      r0, r0, #0xb70           ; 0208FA20 b70e80e2
	add      r3, r3, #3               ; 0208FA24 033083e2
	and      r3, r3, #0xff            ; 0208FA28 ff3003e2
	bl       Sub_020CA7D4             ; 0208FA2C 68eb00eb
	ldr      r0, [r7]                 ; 0208FA30 000097e5
	ldr      r2, [r0, #0x1c]          ; 0208FA34 1c2090e5
	ldr      r0, [r2, #0x14]          ; 0208FA38 140092e5
	tst      r0, #0x800               ; 0208FA3C 020b10e3
	beq      .loc_0208FA50            ; 0208FA40 0200000a
	add      r0, r2, #0xb70           ; 0208FA44 b70e82e2
	mov      r1, #7                   ; 0208FA48 0710a0e3
	b        .loc_0208FA58            ; 0208FA4C 010000ea
.loc_0208FA50:
	ldrsb    r1, [r2, #0x79]          ; 0208FA50 d917d2e1
	add      r0, r2, #0xb70           ; 0208FA54 b70e82e2
.loc_0208FA58:
	bl       Sub_020CA930             ; 0208FA58 b4eb00eb
.loc_0208FA5C:
	ldr      r0, [r7]                 ; 0208FA5C 000097e5
	ldr      r0, [r0, #0x1c]          ; 0208FA60 1c0090e5
	ldr      r0, [r0, #0x14]          ; 0208FA64 140090e5
	tst      r0, #8                   ; 0208FA68 080010e3
	beq      .loc_0208FB40            ; 0208FA6C 3300000a
	ldr      sl, [pc, #0x744]         ; 0208FA70 44a79fe5
	mov      r6, #0                   ; 0208FA74 0060a0e3


Sub_0208FA78::
; General logic (not yet identified)
; arm at 0x0208FA78, 0x1BC bytes
; calls: Sub_020CA7D4, UiObjSetFlag2, Sub_020CA930, Sub_0208FA78, Sub_0208FC34
; called from 1 known site(s)
	.arm
	lsl      r0, r6, #4               ; 0208FA78 0602a0e1
	add      r1, r0, #0xa8            ; 0208FA7C a81080e2
	ldr      r0, [r7]                 ; 0208FA80 000097e5
	str      r1, [sp, #0x24]          ; 0208FA84 24108de5
	ldr      r1, [r0, #0x1c]          ; 0208FA88 1c1090e5
	add      sb, r6, #4               ; 0208FA8C 049086e2
	ldrsh    r3, [r1, #0x12]          ; 0208FA90 f231d1e1
	mov      r1, sl                   ; 0208FA94 0a10a0e1
	mov      r2, r8                   ; 0208FA98 0820a0e1
	lsl      r3, r3, #3               ; 0208FA9C 8331a0e1
	add      r3, r3, #0x30            ; 0208FAA0 303083e2
	str      r3, [sp, #0x28]          ; 0208FAA4 28308de5
	ldr      r0, [r0, #0x1c]          ; 0208FAA8 1c0090e5
	str      r5, [sp]                 ; 0208FAAC 00508de5
	str      r4, [sp, #4]             ; 0208FAB0 04408de5
	ldrsh    r3, [r0, #0xe]           ; 0208FAB4 fe30d0e1
	add      r0, r0, #0x364           ; 0208FAB8 d90f80e2
	add      r0, r0, #0x800           ; 0208FABC 020b80e2
	add      r3, r3, #4               ; 0208FAC0 043083e2
	add      r0, r0, sb, lsl #2       ; 0208FAC4 090180e0
	and      r3, r3, #0xff            ; 0208FAC8 ff3003e2
	bl       Sub_020CA7D4             ; 0208FACC 40eb00eb
	ldr      r0, [r7]                 ; 0208FAD0 000097e5
	ldr      r1, [r0, #0x1c]          ; 0208FAD4 1c1090e5
	add      r0, r1, r6               ; 0208FAD8 060081e0
	ldrsb    r0, [r0, #0x74]          ; 0208FADC d407d0e1
	cmp      r0, #0                   ; 0208FAE0 000050e3
	add      r0, r1, #0x364           ; 0208FAE4 d90f81e2
	add      r0, r0, #0x800           ; 0208FAE8 020b80e2
	bge      .loc_0208FB00            ; 0208FAEC 030000aa
	mov      r1, r5                   ; 0208FAF0 0510a0e1
	add      r0, r0, sb, lsl #2       ; 0208FAF4 090180e0
	bl       UiObjSetFlag2            ; 0208FAF8 99eb00eb
	b        .loc_0208FB2C            ; 0208FAFC 0a0000ea
.loc_0208FB00:
	mov      r1, fp                   ; 0208FB00 0b10a0e1
	add      r0, r0, sb, lsl #2       ; 0208FB04 090180e0
	bl       UiObjSetFlag2            ; 0208FB08 95eb00eb
	ldr      r0, [r7]                 ; 0208FB0C 000097e5
	ldr      r0, [r0, #0x1c]          ; 0208FB10 1c0090e5
	add      r1, r0, r6               ; 0208FB14 061080e0
	add      r0, r0, #0x364           ; 0208FB18 d90f80e2
	add      r0, r0, #0x800           ; 0208FB1C 020b80e2
	ldrsb    r1, [r1, #0x74]          ; 0208FB20 d417d1e1
	add      r0, r0, sb, lsl #2       ; 0208FB24 090180e0
	bl       Sub_020CA930             ; 0208FB28 80eb00eb
.loc_0208FB2C:
	add      r0, r6, #1               ; 0208FB2C 010086e2
	lsl      r0, r0, #0x10            ; 0208FB30 0008a0e1
	asr      r6, r0, #0x10            ; 0208FB34 4068a0e1
	cmp      r6, #4                   ; 0208FB38 040056e3
	blt      Sub_0208FA78             ; 0208FB3C cdffffba
.loc_0208FB40:
	ldr      r4, [pc, #0x660]         ; 0208FB40 60469fe5
	add      r7, sp, #0x20            ; 0208FB44 20708de2
	ldr      r0, [r4]                 ; 0208FB48 000094e5
	mov      r5, #0                   ; 0208FB4C 0050a0e3
	ldr      r2, [r0, #0x1c]          ; 0208FB50 1c2090e5
	ldr      r1, [r2, #0x14]          ; 0208FB54 141092e5
	tst      r1, #0x40                ; 0208FB58 400011e3
	beq      Sub_0208FC34             ; 0208FB5C 3400000a
	ldr      r1, [r2, #0x4c]          ; 0208FB60 4c1092e5
	cmp      r1, #0                   ; 0208FB64 000051e3
	blt      Sub_0208FC34             ; 0208FB68 310000ba
	mov      r1, #0xd4                ; 0208FB6C d410a0e3
	str      r1, [sp, #0x24]          ; 0208FB70 24108de5
	ldr      r1, [r0, #0x1c]          ; 0208FB74 1c1090e5
	mov      r2, r8                   ; 0208FB78 0820a0e1
	ldrsh    r1, [r1, #0x12]          ; 0208FB7C f211d1e1
	lsl      r1, r1, #3               ; 0208FB80 8111a0e1
	add      r1, r1, #0x68            ; 0208FB84 681081e2
	str      r1, [sp, #0x28]          ; 0208FB88 28108de5
	ldr      r1, [r0, #0x1c]          ; 0208FB8C 1c1090e5
	stm      sp, {r5, r7}             ; 0208FB90 a0008de8
	ldrsh    r3, [r1, #0xe]           ; 0208FB94 fe30d1e1
	add      r0, r1, #0x384           ; 0208FB98 e10f81e2
	ldr      r1, [r1, #0x4c]          ; 0208FB9C 4c1091e5
	add      r3, r3, #5               ; 0208FBA0 053083e2
	add      r0, r0, #0x800           ; 0208FBA4 020b80e2
	and      r3, r3, #0xff            ; 0208FBA8 ff3003e2
	bl       Sub_020CA7D4             ; 0208FBAC 08eb00eb
	mov      r1, #0xbc                ; 0208FBB0 bc10a0e3
	ldr      r0, [r4]                 ; 0208FBB4 000094e5
	str      r1, [sp, #0x24]          ; 0208FBB8 24108de5
	ldr      r1, [r0, #0x1c]          ; 0208FBBC 1c1090e5
	mov      r2, r8                   ; 0208FBC0 0820a0e1
	ldrsh    r3, [r1, #0x12]          ; 0208FBC4 f231d1e1
	mov      r1, #0x4d                ; 0208FBC8 4d10a0e3
	lsl      r3, r3, #3               ; 0208FBCC 8331a0e1
	add      r3, r3, #0x40            ; 0208FBD0 403083e2
	str      r3, [sp, #0x28]          ; 0208FBD4 28308de5
	ldr      r3, [r0, #0x1c]          ; 0208FBD8 1c3090e5
	ldrsh    r3, [r3, #0x10]          ; 0208FBDC f031d3e1
	add      r3, r3, #1               ; 0208FBE0 013083e2
	strb     r3, [sp, #0x38]          ; 0208FBE4 3830cde5
	ldr      r0, [r0, #0x1c]          ; 0208FBE8 1c0090e5
	stm      sp, {r5, r7}             ; 0208FBEC a0008de8
	ldrsh    r3, [r0, #0xe]           ; 0208FBF0 fe30d0e1
	add      r0, r0, #0x388           ; 0208FBF4 e20f80e2
	add      r0, r0, #0x800           ; 0208FBF8 020b80e2
	add      r3, r3, #4               ; 0208FBFC 043083e2
	and      r3, r3, #0xff            ; 0208FC00 ff3003e2
	bl       Sub_020CA7D4             ; 0208FC04 f2ea00eb
	ldr      r0, [r4]                 ; 0208FC08 000094e5
	ldr      r1, [r0, #0x1c]          ; 0208FC0C 1c1090e5
	ldr      r0, [r1, #0x14]          ; 0208FC10 140091e5
	tst      r0, #0x1000              ; 0208FC14 010a10e3
	add      r0, r1, #0x388           ; 0208FC18 e20f81e2
	add      r0, r0, #0x800           ; 0208FC1C 020b80e2
	beq      .loc_0208FC2C            ; 0208FC20 0100000a
	mov      r1, #3                   ; 0208FC24 0310a0e3
	b        .loc_0208FC30            ; 0208FC28 000000ea
.loc_0208FC2C:
	mov      r1, #1                   ; 0208FC2C 0110a0e3
.loc_0208FC30:
	bl       Sub_020CA930             ; 0208FC30 3eeb00eb


Sub_0208FC34::
; General logic (not yet identified)
; arm at 0x0208FC34, 0x64 bytes
; calls: Sub_0208FC98, Sub_020CA7D4
; called from 1 known site(s)
	.arm
	ldr      r0, [r4]                 ; 0208FC34 000094e5
	ldr      r2, [r0, #0x1c]          ; 0208FC38 1c2090e5
	ldr      r1, [r2, #0x14]          ; 0208FC3C 141092e5
	tst      r1, #0x20                ; 0208FC40 200011e3
	beq      Sub_0208FC98             ; 0208FC44 1300000a
	ldr      r1, [r2, #0x48]          ; 0208FC48 481092e5
	cmp      r1, #0                   ; 0208FC4C 000051e3
	blt      Sub_0208FC98             ; 0208FC50 100000ba
	mov      r1, #0x30                ; 0208FC54 3010a0e3
	str      r1, [sp, #0x24]          ; 0208FC58 24108de5
	ldr      r1, [r0, #0x1c]          ; 0208FC5C 1c1090e5
	mov      r2, r8                   ; 0208FC60 0820a0e1
	ldrsh    r1, [r1, #0x12]          ; 0208FC64 f211d1e1
	lsl      r1, r1, #3               ; 0208FC68 8111a0e1
	add      r1, r1, #0x78            ; 0208FC6C 781081e2
	str      r1, [sp, #0x28]          ; 0208FC70 28108de5
	ldr      r1, [r0, #0x1c]          ; 0208FC74 1c1090e5
	stm      sp, {r5, r7}             ; 0208FC78 a0008de8
	ldrsh    r3, [r1, #0xe]           ; 0208FC7C fe30d1e1
	add      r0, r1, #0x38c           ; 0208FC80 e30f81e2
	ldr      r1, [r1, #0x48]          ; 0208FC84 481091e5
	add      r3, r3, #6               ; 0208FC88 063083e2
	add      r0, r0, #0x800           ; 0208FC8C 020b80e2
	and      r3, r3, #0xff            ; 0208FC90 ff3003e2
	bl       Sub_020CA7D4             ; 0208FC94 ceea00eb


Sub_0208FC98::
; General logic (not yet identified)
; arm at 0x0208FC98, 0xBC bytes
; calls: Sub_020CA7D4, UiObjSetFlag2, Sub_020CA930
; called from 1 known site(s)
	.arm
	ldr      r1, [r4]                 ; 0208FC98 001094e5
	ldr      r0, [r1, #0x1c]          ; 0208FC9C 1c0091e5
	ldr      r0, [r0, #0x14]          ; 0208FCA0 140090e5
	tst      r0, #2                   ; 0208FCA4 020010e3
	beq      .loc_0208FD30            ; 0208FCA8 2000000a
	mov      r0, #0x10                ; 0208FCAC 1000a0e3
	str      r0, [sp, #0x24]          ; 0208FCB0 24008de5
	ldr      r0, [r1, #0x1c]          ; 0208FCB4 1c0091e5
	mov      r2, r8                   ; 0208FCB8 0820a0e1
	ldrsh    r0, [r0, #0x12]          ; 0208FCBC f201d0e1
	lsl      r0, r0, #3               ; 0208FCC0 8001a0e1
	add      r0, r0, #0x30            ; 0208FCC4 300080e2
	str      r0, [sp, #0x28]          ; 0208FCC8 28008de5
	ldr      r0, [r1, #0x1c]          ; 0208FCCC 1c0091e5
	mov      r1, #0x37                ; 0208FCD0 3710a0e3
	stm      sp, {r5, r7}             ; 0208FCD4 a0008de8
	ldrsh    r3, [r0, #0xe]           ; 0208FCD8 fe30d0e1
	add      r0, r0, #0xb90           ; 0208FCDC b90e80e2
	add      r3, r3, #4               ; 0208FCE0 043083e2
	and      r3, r3, #0xff            ; 0208FCE4 ff3003e2
	bl       Sub_020CA7D4             ; 0208FCE8 b9ea00eb
	ldr      r0, [r4]                 ; 0208FCEC 000094e5
	ldr      r2, [r0, #0x1c]          ; 0208FCF0 1c2090e5
	ldrsb    r0, [r2, #0x7c]          ; 0208FCF4 dc07d2e1
	cmp      r0, #0                   ; 0208FCF8 000050e3
	bge      .loc_0208FD10            ; 0208FCFC 030000aa
	mov      r1, r5                   ; 0208FD00 0510a0e1
	add      r0, r2, #0xb90           ; 0208FD04 b90e82e2
	bl       UiObjSetFlag2            ; 0208FD08 15eb00eb
	b        .loc_0208FD30            ; 0208FD0C 070000ea
.loc_0208FD10:
	add      r0, r2, #0xb90           ; 0208FD10 b90e82e2
	mov      r1, #1                   ; 0208FD14 0110a0e3
	bl       UiObjSetFlag2            ; 0208FD18 11eb00eb
	ldr      r0, [r4]                 ; 0208FD1C 000094e5
	ldr      r0, [r0, #0x1c]          ; 0208FD20 1c0090e5
	ldrsb    r1, [r0, #0x7c]          ; 0208FD24 dc17d0e1
	add      r0, r0, #0xb90           ; 0208FD28 b90e80e2
	bl       Sub_020CA930             ; 0208FD2C ffea00eb
.loc_0208FD30:
	ldr      r0, [r4]                 ; 0208FD30 000094e5
	ldr      r0, [r0, #0x1c]          ; 0208FD34 1c0090e5
	ldr      r0, [r0, #0x14]          ; 0208FD38 140090e5
	tst      r0, #0x80                ; 0208FD3C 800010e3
	beq      .loc_0208FEC4            ; 0208FD40 5f00000a
	mov      sl, #0                   ; 0208FD44 00a0a0e3
	mov      fp, #0x10                ; 0208FD48 10b0a0e3
	mov      r6, #0x80                ; 0208FD4C 8060a0e3
	mov      sb, sl                   ; 0208FD50 0a90a0e1


Sub_0208FD54::
; General logic (not yet identified)
; arm at 0x0208FD54, 0xA8 bytes
; calls: Sub_020CA7D4, Sub_020CA930, Sub_0208FD54
; called from 1 known site(s)
	.arm
	tst      sl, #1                   ; 0208FD54 01001ae3
	strne    r6, [sp, #0x24]          ; 0208FD58 24608d15
	ldr      r0, [r4]                 ; 0208FD5C 000094e5
	streq    fp, [sp, #0x24]          ; 0208FD60 24b08d05
	ldr      r3, [r0, #0x1c]          ; 0208FD64 1c3090e5
	add      r1, sl, sl, lsr #31      ; 0208FD68 aa1f8ae0
	ldrsh    r3, [r3, #0x12]          ; 0208FD6C f231d3e1
	asr      r2, r1, #1               ; 0208FD70 c120a0e1
	add      r5, sl, #0xc             ; 0208FD74 0c508ae2
	lsl      r3, r3, #3               ; 0208FD78 8331a0e1
	add      r3, r3, #0x30            ; 0208FD7C 303083e2
	add      r2, r3, r2, lsl #4       ; 0208FD80 022283e0
	str      r2, [sp, #0x28]          ; 0208FD84 28208de5
	ldr      r0, [r0, #0x1c]          ; 0208FD88 1c0090e5
	ldr      r1, [pc, #0x428]         ; 0208FD8C 28149fe5
	str      sb, [sp]                 ; 0208FD90 00908de5
	str      r7, [sp, #4]             ; 0208FD94 04708de5
	ldrsh    r3, [r0, #0xe]           ; 0208FD98 fe30d0e1
	add      r0, r0, #0x364           ; 0208FD9C d90f80e2
	add      r0, r0, #0x800           ; 0208FDA0 020b80e2
	add      r3, r3, #4               ; 0208FDA4 043083e2
	mov      r2, r8                   ; 0208FDA8 0820a0e1
	add      r0, r0, r5, lsl #2       ; 0208FDAC 050180e0
	and      r3, r3, #0xff            ; 0208FDB0 ff3003e2
	bl       Sub_020CA7D4             ; 0208FDB4 86ea00eb
	ldr      r0, [r4]                 ; 0208FDB8 000094e5
	mov      r1, sl                   ; 0208FDBC 0a10a0e1
	ldr      r0, [r0, #0x1c]          ; 0208FDC0 1c0090e5
	add      r0, r0, #0x364           ; 0208FDC4 d90f80e2
	add      r0, r0, #0x800           ; 0208FDC8 020b80e2
	add      r0, r0, r5, lsl #2       ; 0208FDCC 050180e0
	bl       Sub_020CA930             ; 0208FDD0 d6ea00eb
	add      r0, sl, #1               ; 0208FDD4 01008ae2
	lsl      r0, r0, #0x10            ; 0208FDD8 0008a0e1
	asr      sl, r0, #0x10            ; 0208FDDC 40a8a0e1
	cmp      sl, #9                   ; 0208FDE0 09005ae3
	blt      Sub_0208FD54             ; 0208FDE4 daffffba
	ldr      r6, [pc, #0x3cc]         ; 0208FDE8 cc639fe5
	ldr      r4, [pc, #0x3b4]         ; 0208FDEC b4439fe5
	mov      fp, #1                   ; 0208FDF0 01b0a0e3
	mov      sl, #0                   ; 0208FDF4 00a0a0e3
	add      r7, sp, #0x20            ; 0208FDF8 20708de2


Sub_0208FDFC::
; General logic (not yet identified)
; arm at 0x0208FDFC, 0xEC bytes
; calls: Sub_020CA7D4, UiObjSetFlag2, Sub_020CA930, Sub_0208FDFC
; called from 1 known site(s)
	.arm
	lsl      r0, sb, #4               ; 0208FDFC 0902a0e1
	add      r1, r0, #0xb8            ; 0208FE00 b81080e2
	ldr      r0, [r4]                 ; 0208FE04 000094e5
	str      r1, [sp, #0x24]          ; 0208FE08 24108de5
	ldr      r1, [r0, #0x1c]          ; 0208FE0C 1c1090e5
	add      r5, sb, #4               ; 0208FE10 045089e2
	ldrsh    r3, [r1, #0x12]          ; 0208FE14 f231d1e1
	mov      r1, r6                   ; 0208FE18 0610a0e1
	mov      r2, r8                   ; 0208FE1C 0820a0e1
	lsl      r3, r3, #3               ; 0208FE20 8331a0e1
	add      r3, r3, #0x70            ; 0208FE24 703083e2
	str      r3, [sp, #0x28]          ; 0208FE28 28308de5
	ldr      r0, [r0, #0x1c]          ; 0208FE2C 1c0090e5
	str      sl, [sp]                 ; 0208FE30 00a08de5
	str      r7, [sp, #4]             ; 0208FE34 04708de5
	ldrsh    r3, [r0, #0xe]           ; 0208FE38 fe30d0e1
	add      r0, r0, #0x364           ; 0208FE3C d90f80e2
	add      r0, r0, #0x800           ; 0208FE40 020b80e2
	add      r3, r3, #4               ; 0208FE44 043083e2
	add      r0, r0, r5, lsl #2       ; 0208FE48 050180e0
	and      r3, r3, #0xff            ; 0208FE4C ff3003e2
	bl       Sub_020CA7D4             ; 0208FE50 5fea00eb
	ldr      r0, [r4]                 ; 0208FE54 000094e5
	ldr      r1, [r0, #0x1c]          ; 0208FE58 1c1090e5
	add      r0, r1, sb               ; 0208FE5C 090081e0
	ldrsb    r0, [r0, #0x66]          ; 0208FE60 d606d0e1
	cmp      r0, #0                   ; 0208FE64 000050e3
	add      r0, r1, #0x364           ; 0208FE68 d90f81e2
	add      r0, r0, #0x800           ; 0208FE6C 020b80e2
	bge      .loc_0208FE84            ; 0208FE70 030000aa
	mov      r1, sl                   ; 0208FE74 0a10a0e1
	add      r0, r0, r5, lsl #2       ; 0208FE78 050180e0
	bl       UiObjSetFlag2            ; 0208FE7C b8ea00eb
	b        .loc_0208FEB0            ; 0208FE80 0a0000ea
.loc_0208FE84:
	mov      r1, fp                   ; 0208FE84 0b10a0e1
	add      r0, r0, r5, lsl #2       ; 0208FE88 050180e0
	bl       UiObjSetFlag2            ; 0208FE8C b4ea00eb
	ldr      r0, [r4]                 ; 0208FE90 000094e5
	ldr      r0, [r0, #0x1c]          ; 0208FE94 1c0090e5
	add      r1, r0, sb               ; 0208FE98 091080e0
	add      r0, r0, #0x364           ; 0208FE9C d90f80e2
	add      r0, r0, #0x800           ; 0208FEA0 020b80e2
	ldrsb    r1, [r1, #0x66]          ; 0208FEA4 d616d1e1
	add      r0, r0, r5, lsl #2       ; 0208FEA8 050180e0
	bl       Sub_020CA930             ; 0208FEAC 9fea00eb
.loc_0208FEB0:
	add      r0, sb, #1               ; 0208FEB0 010089e2
	lsl      r0, r0, #0x10            ; 0208FEB4 0008a0e1
	asr      sb, r0, #0x10            ; 0208FEB8 4098a0e1
	cmp      sb, #3                   ; 0208FEBC 030059e3
	blt      Sub_0208FDFC             ; 0208FEC0 cdffffba
.loc_0208FEC4:
	ldr      r4, [pc, #0x2dc]         ; 0208FEC4 dc429fe5
	add      r5, sp, #0x20            ; 0208FEC8 20508de2
	ldr      r0, [r4]                 ; 0208FECC 000094e5
	mov      r6, #0                   ; 0208FED0 0060a0e3
	ldr      r0, [r0, #0x1c]          ; 0208FED4 1c0090e5
	ldr      r0, [r0, #0x14]          ; 0208FED8 140090e5
	tst      r0, #0x100               ; 0208FEDC 010c10e3
	beq      .loc_0208FF98            ; 0208FEE0 2c00000a
	mov      sb, r6                   ; 0208FEE4 0690a0e1


Sub_0208FEE8::
; General logic (not yet identified)
; arm at 0x0208FEE8, 0x9C bytes
; calls: Sub_0208FF84, Sub_020CA7D4, Sub_020CA930
; called from 1 known site(s)
	.arm
	ldr      r0, [r4]                 ; 0208FEE8 000094e5
	ldr      r1, [r0, #0x1c]          ; 0208FEEC 1c1090e5
	add      r1, r1, sb, lsl #2       ; 0208FEF0 091181e0
	ldr      r1, [r1, #0x30]          ; 0208FEF4 301091e5
	cmp      r1, #0                   ; 0208FEF8 000051e3
	ble      Sub_0208FF84             ; 0208FEFC 200000da
	lsl      r1, sb, #5               ; 0208FF00 8912a0e1
	add      r2, r1, #0x28            ; 0208FF04 282081e2
	str      r2, [sp, #0x24]          ; 0208FF08 24208de5
	ldr      r1, [r0, #0x1c]          ; 0208FF0C 1c1090e5
	cmp      sb, #3                   ; 0208FF10 030059e3
	ldrsh    r1, [r1, #0x12]          ; 0208FF14 f211d1e1
	add      r7, sb, #0x15            ; 0208FF18 157089e2
	lsl      r1, r1, #3               ; 0208FF1C 8111a0e1
	add      r1, r1, #0x88            ; 0208FF20 881081e2
	str      r1, [sp, #0x28]          ; 0208FF24 28108de5
	addge    r1, r2, #8               ; 0208FF28 081082a2
	strge    r1, [sp, #0x24]          ; 0208FF2C 24108da5
	ldr      r2, [r0, #0x1c]          ; 0208FF30 1c2090e5
	str      r6, [sp]                 ; 0208FF34 00608de5
	str      r5, [sp, #4]             ; 0208FF38 04508de5
	ldrsh    r1, [r2, #0xe]           ; 0208FF3C fe10d2e1
	add      r0, r2, #0x364           ; 0208FF40 d90f82e2
	add      r0, r0, #0x800           ; 0208FF44 020b80e2
	add      r3, r1, sb               ; 0208FF48 093081e0
	add      r2, r2, sb, lsl #2       ; 0208FF4C 092182e0
	ldr      r1, [r2, #0x30]          ; 0208FF50 301092e5
	mov      r2, r8                   ; 0208FF54 0820a0e1
	add      r0, r0, r7, lsl #2       ; 0208FF58 070180e0
	and      r3, r3, #0xff            ; 0208FF5C ff3003e2
	bl       Sub_020CA7D4             ; 0208FF60 1bea00eb
	ldr      r0, [r4]                 ; 0208FF64 000094e5
	ldr      r0, [r0, #0x1c]          ; 0208FF68 1c0090e5
	add      r1, r0, sb               ; 0208FF6C 091080e0
	add      r0, r0, #0x364           ; 0208FF70 d90f80e2
	add      r0, r0, #0x800           ; 0208FF74 020b80e2
	ldrsb    r1, [r1, #0x7d]          ; 0208FF78 dd17d1e1
	add      r0, r0, r7, lsl #2       ; 0208FF7C 070180e0
	bl       Sub_020CA930             ; 0208FF80 6aea00eb


Sub_0208FF84::
; General logic (not yet identified)
; arm at 0x0208FF84, 0x40 bytes
; calls: Sub_0208FEE8
; called from 1 known site(s)
	.arm
	add      r0, sb, #1               ; 0208FF84 010089e2
	lsl      r0, r0, #0x10            ; 0208FF88 0008a0e1
	asr      sb, r0, #0x10            ; 0208FF8C 4098a0e1
	cmp      sb, #6                   ; 0208FF90 060059e3
	blt      Sub_0208FEE8             ; 0208FF94 d3ffffba
.loc_0208FF98:
	ldr      r5, [pc, #0x208]         ; 0208FF98 08529fe5
	add      r6, sp, #0x20            ; 0208FF9C 20608de2
	ldr      r0, [r5]                 ; 0208FFA0 000095e5
	mov      r7, #0                   ; 0208FFA4 0070a0e3
	ldr      r0, [r0, #0x1c]          ; 0208FFA8 1c0090e5
	ldr      r0, [r0, #0x14]          ; 0208FFAC 140090e5
	tst      r0, #0x200               ; 0208FFB0 020c10e3
	beq      .loc_02090064            ; 0208FFB4 2a00000a
	ldr      fp, [pc, #0x1fc]         ; 0208FFB8 fcb19fe5
	mov      sl, r7                   ; 0208FFBC 07a0a0e1
	mov      r4, #0x18                ; 0208FFC0 1840a0e3


Sub_0208FFC4::
; Uses multiply instructions
; arm at 0x0208FFC4, 0x8C bytes
; calls: Sub_02090050, Sub_020CA7D4, Sub_020CA930
; called from 1 known site(s)
	.arm
	ldr      r0, [r5]                 ; 0208FFC4 000095e5
	ldr      r1, [r0, #0x1c]          ; 0208FFC8 1c1090e5
	add      r1, r1, sl               ; 0208FFCC 0a1081e0
	ldrsb    r1, [r1, #0x89]          ; 0208FFD0 d918d1e1
	cmp      r1, #0                   ; 0208FFD4 000051e3
	blt      Sub_02090050             ; 0208FFD8 1c0000ba
	mul      r1, sl, r4               ; 0208FFDC 9a0401e0
	add      r1, r1, #0x88            ; 0208FFE0 881081e2
	str      r1, [sp, #0x24]          ; 0208FFE4 24108de5
	ldr      r1, [r0, #0x1c]          ; 0208FFE8 1c1090e5
	add      sb, sl, #0xc             ; 0208FFEC 0c908ae2
	ldrsh    r3, [r1, #0x12]          ; 0208FFF0 f231d1e1
	mov      r1, fp                   ; 0208FFF4 0b10a0e1
	mov      r2, r8                   ; 0208FFF8 0820a0e1
	lsl      r3, r3, #3               ; 0208FFFC 8331a0e1
	add      r3, r3, #0x70            ; 02090000 703083e2
	str      r3, [sp, #0x28]          ; 02090004 28308de5
	ldr      r0, [r0, #0x1c]          ; 02090008 1c0090e5
	str      r7, [sp]                 ; 0209000C 00708de5
	str      r6, [sp, #4]             ; 02090010 04608de5
	ldrsh    r3, [r0, #0xe]           ; 02090014 fe30d0e1
	add      r0, r0, #0x364           ; 02090018 d90f80e2
	add      r0, r0, #0x800           ; 0209001C 020b80e2
	add      r3, r3, #4               ; 02090020 043083e2
	add      r0, r0, sb, lsl #2       ; 02090024 090180e0
	and      r3, r3, #0xff            ; 02090028 ff3003e2
	bl       Sub_020CA7D4             ; 0209002C e8e900eb
	ldr      r0, [r5]                 ; 02090030 000095e5
	ldr      r0, [r0, #0x1c]          ; 02090034 1c0090e5
	add      r1, r0, sl               ; 02090038 0a1080e0
	add      r0, r0, #0x364           ; 0209003C d90f80e2
	add      r0, r0, #0x800           ; 02090040 020b80e2
	ldrsb    r1, [r1, #0x89]          ; 02090044 d918d1e1
	add      r0, r0, sb, lsl #2       ; 02090048 090180e0
	bl       Sub_020CA930             ; 0209004C 37ea00eb


Sub_02090050::
; General logic (not yet identified)
; arm at 0x02090050, 0x44 bytes
; calls: Sub_0208FFC4
; called from 1 known site(s)
	.arm
	add      r0, sl, #1               ; 02090050 01008ae2
	lsl      r0, r0, #0x10            ; 02090054 0008a0e1
	asr      sl, r0, #0x10            ; 02090058 40a8a0e1
	cmp      sl, #4                   ; 0209005C 04005ae3
	blt      Sub_0208FFC4             ; 02090060 d7ffffba
.loc_02090064:
	ldr      r4, [pc, #0x13c]         ; 02090064 3c419fe5
	add      r5, sp, #0x20            ; 02090068 20508de2
	ldr      r0, [r4]                 ; 0209006C 000094e5
	mov      r6, #0                   ; 02090070 0060a0e3
	ldr      r0, [r0, #0x1c]          ; 02090074 1c0090e5
	ldr      r0, [r0, #0x14]          ; 02090078 140090e5
	tst      r0, #0x400               ; 0209007C 010b10e3
	addeq    sp, sp, #0x44            ; 02090080 44d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02090084 f08fbd08
	mov      sl, r6                   ; 02090088 06a0a0e1
	mov      sb, #0x48                ; 0209008C 4890a0e3
	add      fp, sp, #8               ; 02090090 08b08de2


Sub_02090094::
; General logic (not yet identified)
; arm at 0x02090094, 0x130 bytes
; calls: Sub_020CA7D4, UiObjSetFlag2, Sub_02090094, Sub_02090650
; called from 1 known site(s)
	.arm
	ldr      r0, [r4]                 ; 02090094 000094e5
	str      sb, [sp, #0x24]          ; 02090098 24908de5
	ldr      r1, [r0, #0x1c]          ; 0209009C 1c1090e5
	add      r7, sl, #0x1b            ; 020900A0 1b708ae2
	ldrsh    r1, [r1, #0x12]          ; 020900A4 f211d1e1
	mov      r2, r8                   ; 020900A8 0820a0e1
	lsl      r1, r1, #3               ; 020900AC 8111a0e1
	add      r1, r1, #0x40            ; 020900B0 401081e2
	str      r1, [sp, #0x28]          ; 020900B4 28108de5
	ldr      r0, [r0, #0x1c]          ; 020900B8 1c0090e5
	str      r6, [sp]                 ; 020900BC 00608de5
	str      r5, [sp, #4]             ; 020900C0 04508de5
	ldrsh    r1, [r0, #0xe]           ; 020900C4 fe10d0e1
	add      r0, r0, #0x364           ; 020900C8 d90f80e2
	add      r0, r0, #0x800           ; 020900CC 020b80e2
	add      r3, r1, #1               ; 020900D0 013081e2
	ldr      r1, [fp, sl, lsl #2]     ; 020900D4 0a119be7
	add      r0, r0, r7, lsl #2       ; 020900D8 070180e0
	and      r3, r3, #0xff            ; 020900DC ff3003e2
	bl       Sub_020CA7D4             ; 020900E0 bbe900eb
	ldr      r0, [r4]                 ; 020900E4 000094e5
	ldr      r1, [r0, #0x1c]          ; 020900E8 1c1090e5
	ldrsb    r0, [r1, #0x7c]          ; 020900EC dc07d1e1
	cmp      r0, sl                   ; 020900F0 0a0050e1
	add      r0, r1, #0x364           ; 020900F4 d90f81e2
	add      r0, r0, #0x800           ; 020900F8 020b80e2
	bne      .loc_02090108            ; 020900FC 0100001a
	mov      r1, #1                   ; 02090100 0110a0e3
	b        .loc_0209010C            ; 02090104 000000ea
.loc_02090108:
	mov      r1, r6                   ; 02090108 0610a0e1
.loc_0209010C:
	add      r0, r0, r7, lsl #2       ; 0209010C 070180e0
	bl       UiObjSetFlag2            ; 02090110 13ea00eb
	add      r0, sl, #1               ; 02090114 01008ae2
	lsl      r0, r0, #0x10            ; 02090118 0008a0e1
	asr      sl, r0, #0x10            ; 0209011C 40a8a0e1
	cmp      sl, #6                   ; 02090120 06005ae3
	ldr      r7, [pc, #0x7c]          ; 02090124 7c709fe5
	mov      r3, #0                   ; 02090128 0030a0e3
	blt      Sub_02090094             ; 0209012C d8ffffba
	mov      r0, #0xb4                ; 02090130 b400a0e3
	str      r0, [sp, #0x24]          ; 02090134 24008de5
	ldr      r5, [r7]                 ; 02090138 005097e5
	add      r0, sp, #0x20            ; 0209013C 20008de2
	ldr      r1, [r5, #0x1c]          ; 02090140 1c1095e5
	mov      r2, r8                   ; 02090144 0820a0e1
	ldrsh    r4, [r1, #0x12]          ; 02090148 f241d1e1
	ldr      r1, [pc, #0x6c]          ; 0209014C 6c109fe5
	lsl      r4, r4, #3               ; 02090150 8441a0e1
	add      r4, r4, #0x2e            ; 02090154 2e4084e2
	str      r4, [sp, #0x28]          ; 02090158 28408de5
	ldr      r4, [r5, #0x1c]          ; 0209015C 1c4095e5
	str      r3, [sp]                 ; 02090160 00308de5
	str      r0, [sp, #4]             ; 02090164 04008de5
	ldrsh    r3, [r4, #0xe]           ; 02090168 fe30d4e1
	add      r0, r4, #0x368           ; 0209016C da0f84e2
	add      r0, r0, #0x800           ; 02090170 020b80e2
	and      r3, r3, #0xff            ; 02090174 ff3003e2
	bl       Sub_020CA7D4             ; 02090178 95e900eb
	ldr      r0, [r7]                 ; 0209017C 000097e5
	ldr      r0, [r0, #0x1c]          ; 02090180 1c0090e5
	ldrsh    r1, [r0, #0xe]           ; 02090184 fe10d0e1
	ldrb     r2, [r0, #0x7a]          ; 02090188 7a20d0e5
	ldrb     r3, [r0, #0x7b]          ; 0209018C 7b30d0e5
	ldr      r0, [r0]                 ; 02090190 000090e5
	and      r1, r1, #0xff            ; 02090194 ff1001e2
	bl       Sub_02090650             ; 02090198 2c0100eb
	add      sp, sp, #0x44            ; 0209019C 44d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020901A0 f08fbde8
	.word    0x02121E0C          ; 020901A4
	.word    0x02232738          ; 020901A8
	.word    0x00000B4A          ; 020901AC
	.word    0x00000B4B          ; 020901B0
	.word    0x00000B47          ; 020901B4
	.word    0x00000B48          ; 020901B8
	.word    0x000006C7          ; 020901BC
	.word    0x000006E8          ; 020901C0


Sub_020901C4::
; Uses multiply instructions
; arm at 0x020901C4, 0x2A8 bytes
; calls: Thunk_02088128, Sub_02087A48, Sub_020881FC, Sub_0208F7F0, Thunk_02088E5C, Sub_0209046C, Sub_020CA888
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020901C4 f8402de9
	sub      sp, sp, #0x48            ; 020901C8 48d04de2
	ldr      r4, [pc, #0x294]         ; 020901CC 94429fe5
	mov      r6, #0                   ; 020901D0 0060a0e3
	ldr      r3, [r4]                 ; 020901D4 003094e5
	cmp      r3, #0                   ; 020901D8 000053e3
	addeq    sp, sp, #0x48            ; 020901DC 48d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020901E0 f880bd08
	ldrsh    r0, [r3, #0x20]          ; 020901E4 f002d3e1
	cmp      r0, #0x64                ; 020901E8 640050e3
	beq      .loc_02090200            ; 020901EC 0300000a
	cmp      r0, #0xc8                ; 020901F0 c80050e3
	beq      .loc_02090428            ; 020901F4 8b00000a
	add      sp, sp, #0x48            ; 020901F8 48d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020901FC f880bde8
.loc_02090200:
	mov      r2, #0x11                ; 02090200 1120a0e3
	mov      r0, #0x14                ; 02090204 1400a0e3
	mov      r1, #0x20                ; 02090208 2010a0e3
	strh     r6, [sp, #0x10]          ; 0209020C b061cde1
	strh     r2, [sp, #0x12]          ; 02090210 b221cde1
	strh     r0, [sp, #0x16]          ; 02090214 b601cde1
	mov      r5, #0x37                ; 02090218 3750a0e3
	strh     r6, [sp, #0xc]           ; 0209021C bc60cde1
	strh     r1, [sp, #0x14]          ; 02090220 b411cde1
	ldr      r1, [r3, #0x1c]          ; 02090224 1c1093e5
	mov      r0, r5                   ; 02090228 0500a0e1
	ldrsh    r1, [r1, #0x12]          ; 0209022C f211d1e1
	strh     r1, [sp, #0xe]           ; 02090230 be10cde1
	bl       Thunk_02088128           ; 02090234 bbdfffeb
	ldr      r0, [r4]                 ; 02090238 000094e5
	add      r1, sp, #0x10            ; 0209023C 10108de2
	ldr      ip, [r0, #0x1c]          ; 02090240 1cc090e5
	add      r0, sp, #0xc             ; 02090244 0c008de2
	ldrsh    r7, [ip, #0xc]           ; 02090248 fc70dce1
	mov      r2, r5                   ; 0209024C 0520a0e1
	mov      r3, r6                   ; 02090250 0630a0e1
	and      r7, r7, #0xff            ; 02090254 ff7007e2
	str      r7, [sp]                 ; 02090258 00708de5
	str      r1, [sp, #4]             ; 0209025C 04108de5
	str      r0, [sp, #8]             ; 02090260 08008de5
	ldm      ip, {r0, r1}             ; 02090264 03009ce8
	bl       Sub_02087A48             ; 02090268 f6ddffeb
	mov      r0, r5                   ; 0209026C 0500a0e1
	bl       Sub_020881FC             ; 02090270 e1dfffeb
	bl       Sub_0208F7F0             ; 02090274 5dfdffeb
	ldr      r1, [r4]                 ; 02090278 001094e5
	ldrsb    r0, [r1, #0x22]          ; 0209027C d202d1e1
	cmp      r0, #0                   ; 02090280 000050e3
	bne      .loc_02090410            ; 02090284 6100001a
	ldr      r2, [r1, #0x1c]          ; 02090288 1c2091e5
	mov      r7, #1                   ; 0209028C 0170a0e3
	ldmib    r2, {r0, r1}             ; 02090290 030092e9
	cmp      r1, r0                   ; 02090294 000051e1
	ldr      r0, [r2]                 ; 02090298 000092e5
	ldr      r2, [r4]                 ; 0209029C 002094e5
	str      r0, [sp, #0x18]          ; 020902A0 18008de5
	ldr      r0, [r2, #0x1c]          ; 020902A4 1c0092e5
	moveq    r7, #0x40                ; 020902A8 4070a003
	ldr      r1, [r0, #8]             ; 020902AC 081090e5
	sub      r0, r6, #1               ; 020902B0 010046e2
	str      r0, [sp, #0x24]          ; 020902B4 24008de5
	str      r6, [sp, #0x20]          ; 020902B8 20608de5
	str      r1, [sp, #0x1c]          ; 020902BC 1c108de5
	ldr      r1, [r2, #0x1c]          ; 020902C0 1c1092e5
	mov      r0, #7                   ; 020902C4 0700a0e3
	ldrsh    r1, [r1, #0xc]           ; 020902C8 fc10d1e1
	mov      r5, #0xf                 ; 020902CC 0f50a0e3
	add      r1, r1, #1               ; 020902D0 011081e2
	and      r1, r1, #0xff            ; 020902D4 ff1001e2
	str      r1, [sp, #0x28]          ; 020902D8 28108de5
	str      r7, [sp, #0x34]          ; 020902DC 34708de5
	str      r0, [sp, #0x2c]          ; 020902E0 2c008de5
	ldr      r0, [r2, #0x1c]          ; 020902E4 1c0092e5
	ldr      r2, [r4]                 ; 020902E8 002094e5
	ldr      r1, [r0, #8]             ; 020902EC 081090e5
	ldr      r0, [r0, #4]             ; 020902F0 040090e5
	cmp      r1, r0                   ; 020902F4 000051e1
	moveq    r0, #1                   ; 020902F8 0100a003
	streq    r0, [sp, #0x30]          ; 020902FC 30008d05
	mov      r1, #0x1c                ; 02090300 1c10a0e3
	mov      r0, #2                   ; 02090304 0200a0e3
	strh     r1, [sp, #0x38]          ; 02090308 b813cde1
	strne    r6, [sp, #0x30]          ; 0209030C 30608d15
	strh     r5, [sp, #0x3a]          ; 02090310 ba53cde1
	strh     r0, [sp, #0x3c]          ; 02090314 bc03cde1
	ldr      r0, [r2, #0x1c]          ; 02090318 1c0092e5
	add      r1, sp, #0x18            ; 0209031C 18108de2
	ldrsh    r0, [r0, #0x12]          ; 02090320 f201d0e1
	add      r0, r0, #4               ; 02090324 040080e2
	strh     r6, [sp, #0x40]          ; 02090328 b064cde1
	strh     r0, [sp, #0x3e]          ; 0209032C be03cde1
	ldr      r0, [r2, #0x1c]          ; 02090330 1c0092e5
	add      r0, r0, #0x3e8           ; 02090334 fa0f80e2
	add      r0, r0, #0x800           ; 02090338 020b80e2
	bl       Thunk_02088E5C           ; 0209033C c6e2ffeb
	ldr      r0, [r4]                 ; 02090340 000094e5
	ldrsh    ip, [sp, #0x38]          ; 02090344 f8c3dde1
	ldr      r1, [r0, #0x1c]          ; 02090348 1c1090e5
	ldrsh    r3, [sp, #0x3a]          ; 0209034C fa33dde1
	ldr      r1, [r1]                 ; 02090350 001091e5
	sub      r2, r6, #1               ; 02090354 012046e2
	str      r1, [sp, #0x18]          ; 02090358 18108de5
	ldr      r1, [r0, #0x1c]          ; 0209035C 1c1090e5
	smulbb   ip, ip, r3               ; 02090360 8c036ce1
	ldr      r3, [r1, #8]             ; 02090364 083091e5
	lsl      r1, ip, #0x10            ; 02090368 0c18a0e1
	add      r1, r7, r1, lsr #16      ; 0209036C 211887e0
	str      r3, [sp, #0x1c]          ; 02090370 1c308de5
	lsl      r1, r1, #0x10            ; 02090374 0118a0e1
	lsr      r3, r1, #0x10            ; 02090378 2138a0e1
	str      r6, [sp, #0x20]          ; 0209037C 20608de5
	str      r2, [sp, #0x24]          ; 02090380 24208de5
	ldr      r2, [r0, #0x1c]          ; 02090384 1c2090e5
	mov      r1, #7                   ; 02090388 0710a0e3
	ldrsh    r2, [r2, #0xc]           ; 0209038C fc20d2e1
	add      r2, r2, #1               ; 02090390 012082e2
	and      r2, r2, #0xff            ; 02090394 ff2002e2
	str      r2, [sp, #0x28]          ; 02090398 28208de5
	str      r3, [sp, #0x34]          ; 0209039C 34308de5
	str      r1, [sp, #0x2c]          ; 020903A0 2c108de5
	ldr      r0, [r0, #0x1c]          ; 020903A4 1c0090e5
	mov      r3, #0x16                ; 020903A8 1630a0e3
	ldr      r1, [r0, #8]             ; 020903AC 081090e5
	ldr      r0, [r0, #4]             ; 020903B0 040090e5
	ldr      r2, [r4]                 ; 020903B4 002094e5
	cmp      r1, r0                   ; 020903B8 000051e1
	streq    r5, [sp, #0x30]          ; 020903BC 30508d05
	mov      r1, #2                   ; 020903C0 0210a0e3
	mov      r0, #4                   ; 020903C4 0400a0e3
	strh     r1, [sp, #0x3a]          ; 020903C8 ba13cde1
	strne    r6, [sp, #0x30]          ; 020903CC 30608d15
	strh     r3, [sp, #0x38]          ; 020903D0 b833cde1
	strh     r0, [sp, #0x3c]          ; 020903D4 bc03cde1
	ldr      r0, [r2, #0x1c]          ; 020903D8 1c0092e5
	add      r1, sp, #0x18            ; 020903DC 18108de2
	ldrsh    r0, [r0, #0x12]          ; 020903E0 f201d0e1
	add      r0, r0, #1               ; 020903E4 010080e2
	strh     r6, [sp, #0x40]          ; 020903E8 b064cde1
	strh     r0, [sp, #0x3e]          ; 020903EC be03cde1
	ldr      r0, [r2, #0x1c]          ; 020903F0 1c0092e5
	add      r0, r0, #0x38            ; 020903F4 380080e2
	add      r0, r0, #0xc00           ; 020903F8 030b80e2
	bl       Thunk_02088E5C           ; 020903FC 96e2ffeb
	ldr      r1, [r4]                 ; 02090400 001094e5
	ldrsb    r0, [r1, #0x22]          ; 02090404 d202d1e1
	add      r0, r0, #1               ; 02090408 010080e2
	strb     r0, [r1, #0x22]          ; 0209040C 2200c1e5
.loc_02090410:
	bl       Sub_0209046C             ; 02090410 150000eb
	ldr      r0, [r4]                 ; 02090414 000094e5
	mov      r1, #0xc8                ; 02090418 c810a0e3
	strh     r1, [r0, #0x20]          ; 0209041C b012c0e1
	add      sp, sp, #0x48            ; 02090420 48d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02090424 f880bde8
.loc_02090428:
	ldrsb    r0, [r3, #0x23]          ; 02090428 d302d3e1
	cmp      r0, #0                   ; 0209042C 000050e3
	addeq    sp, sp, #0x48            ; 02090430 48d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 02090434 f880bd08
	strb     r6, [r3, #0x23]          ; 02090438 2360c3e5
	bl       Sub_0209046C             ; 0209043C 0a0000eb
	ldr      r1, [r4]                 ; 02090440 001094e5
	mov      r0, r6                   ; 02090444 0600a0e1
	ldr      r2, [r1, #0x1c]          ; 02090448 1c2091e5
	mov      r1, #0x20                ; 0209044C 2010a0e3
	add      r2, r2, #0x364           ; 02090450 d92f82e2
	add      r2, r2, #0x800           ; 02090454 022b82e2
	bl       Sub_020CA888             ; 02090458 0ae900eb
	bl       Sub_0208F7F0             ; 0209045C e3fcffeb
	add      sp, sp, #0x48            ; 02090460 48d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02090464 f880bde8
	.word    0x02232738          ; 02090468


Sub_0209046C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0209046C, 0x138 bytes
; calls: Sub_020892D0, Memcpy_0201AD98, Sub_0208927C, Sub_020892A4, Sub_020905A4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0209046C f8432de9
	sub      sp, sp, #8               ; 02090470 08d04de2
	ldr      r4, [pc, #0x1d0]         ; 02090474 d0419fe5
	ldr      r0, [r4]                 ; 02090478 000094e5
	ldr      r0, [r0, #0x1c]          ; 0209047C 1c0090e5
	add      r0, r0, #0x38            ; 02090480 380080e2
	add      r0, r0, #0xc00           ; 02090484 030b80e2
	bl       Sub_020892D0             ; 02090488 90e3ffeb
	ldr      r0, [r4]                 ; 0209048C 000094e5
	ldr      r0, [r0, #0x1c]          ; 02090490 1c0090e5
	add      r0, r0, #0x3e8           ; 02090494 fa0f80e2
	add      r0, r0, #0x800           ; 02090498 020b80e2
	bl       Sub_020892D0             ; 0209049C 8be3ffeb
	ldr      r0, [r4]                 ; 020904A0 000094e5
	ldr      r5, [pc, #0x1a0]         ; 020904A4 a0519fe5
	ldr      r1, [r0, #0x1c]          ; 020904A8 1c1090e5
	ldr      r0, [r1, #0x14]          ; 020904AC 140091e5
	tst      r0, #0x2000              ; 020904B0 020a10e3
	movne    r0, #0xb                 ; 020904B4 0b00a013
	moveq    r0, #7                   ; 020904B8 0700a003
	strb     r0, [r1, #0xc58]         ; 020904BC 580cc1e5
	ldr      r0, [r5]                 ; 020904C0 000095e5
	ldr      r4, [r0, #0x1c]          ; 020904C4 1c4090e5
	add      r0, r4, #0x98            ; 020904C8 980084e2
	bl       Memcpy_0201AD98          ; 020904CC 312afeeb
	mov      r8, #0                   ; 020904D0 0080a0e3
	ldr      r1, [r5]                 ; 020904D4 001095e5
	lsl      r0, r0, #1               ; 020904D8 8000a0e1
	ldr      r1, [r1, #0x1c]          ; 020904DC 1c1091e5
	mvn      r7, #0                   ; 020904E0 0070e0e3
	add      r6, r1, #0x38            ; 020904E4 386081e2
	rsb      r1, r0, #0x60            ; 020904E8 601060e2
	mov      r2, r8                   ; 020904EC 0820a0e1
	mov      r3, r8                   ; 020904F0 0830a0e1
	str      r7, [sp]                 ; 020904F4 00708de5
	add      r4, r4, #0x98            ; 020904F8 984084e2
	add      r0, r6, #0xc00           ; 020904FC 030b86e2
	str      r4, [sp, #4]             ; 02090500 04408de5
	bl       Sub_0208927C             ; 02090504 5ce3ffeb
	add      r0, r6, #0xc00           ; 02090508 030b86e2
	bl       Sub_020892A4             ; 0209050C 64e3ffeb
	ldr      r0, [r5]                 ; 02090510 000095e5
	ldr      r0, [r0, #0x1c]          ; 02090514 1c0090e5
	ldr      r1, [r0, #0xabc]         ; 02090518 bc1a90e5
	cmp      r1, #0                   ; 0209051C 000051e3
	ble      Sub_020905A4             ; 02090520 1f0000da
	mov      r6, r8                   ; 02090524 0860a0e1
	mov      r4, #0x38                ; 02090528 3840a0e3
.loc_0209052C:
	add      r1, r0, r8               ; 0209052C 081080e0
	add      r1, r1, #0xa00           ; 02090530 0a1c81e2
	ldrsb    r1, [r1, #0x88]          ; 02090534 d818d1e1
	mov      r3, r6                   ; 02090538 0630a0e1
	lsl      r1, r1, #1               ; 0209053C 8110a0e1
	add      r1, r1, #7               ; 02090540 071081e2
	strb     r1, [r0, #0xc08]         ; 02090544 081cc0e5
	ldr      r0, [r5]                 ; 02090548 000095e5
	ldr      r2, [r0, #0x1c]          ; 0209054C 1c2090e5
	add      r0, r2, #0xc8            ; 02090550 c80082e2
	mla      r1, r8, r4, r0           ; 02090554 980421e0
	str      r7, [sp]                 ; 02090558 00708de5
	add      r0, r2, r8, lsl #1       ; 0209055C 880082e0
	add      sb, r2, #0x3e8           ; 02090560 fa9f82e2
	str      r1, [sp, #4]             ; 02090564 04108de5
	add      r0, r0, #0xa00           ; 02090568 0a0c80e2
	ldrsh    r1, [r0, #8]             ; 0209056C f810d0e1
	ldrsh    r2, [r0, #0x48]          ; 02090570 f824d0e1
	add      r0, sb, #0x800           ; 02090574 020b89e2
	bl       Sub_0208927C             ; 02090578 3fe3ffeb
	add      r0, sb, #0x800           ; 0209057C 020b89e2
	bl       Sub_020892A4             ; 02090580 47e3ffeb
	ldr      r0, [r5]                 ; 02090584 000095e5
	add      r1, r8, #1               ; 02090588 011088e2
	ldr      r0, [r0, #0x1c]          ; 0209058C 1c0090e5
	lsl      r1, r1, #0x10            ; 02090590 0118a0e1
	ldr      r2, [r0, #0xabc]         ; 02090594 bc2a90e5
	asr      r8, r1, #0x10            ; 02090598 4188a0e1
	cmp      r2, r1, asr #16          ; 0209059C 410852e1
	bgt      .loc_0209052C            ; 020905A0 e1ffffca


Sub_020905A4::
; Uses multiply instructions
; Contains a loop
; arm at 0x020905A4, 0xAC bytes
; calls: Sub_0208927C, Sub_020892A4
; called from 1 known site(s)
	.arm
	ldr      r1, [r0, #0xac0]         ; 020905A4 c01a90e5
	mov      r8, #0                   ; 020905A8 0080a0e3
	cmp      r1, #0                   ; 020905AC 000051e3
	addle    sp, sp, #8               ; 020905B0 08d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020905B4 f883bdd8
	ldr      r5, [pc, #0x8c]          ; 020905B8 8c509fe5
	mvn      r7, #0                   ; 020905BC 0070e0e3
	mov      r6, r8                   ; 020905C0 0860a0e1
	mov      r4, #0x90                ; 020905C4 9040a0e3
.loc_020905C8:
	add      r1, r0, r8               ; 020905C8 081080e0
	add      r1, r1, #0xa00           ; 020905CC 0a1c81e2
	ldrsb    r1, [r1, #0xb8]          ; 020905D0 d81bd1e1
	mov      r3, r6                   ; 020905D4 0630a0e1
	lsl      r1, r1, #1               ; 020905D8 8110a0e1
	add      r1, r1, #7               ; 020905DC 071081e2
	strb     r1, [r0, #0xc08]         ; 020905E0 081cc0e5
	ldr      r0, [r5]                 ; 020905E4 000095e5
	ldr      r2, [r0, #0x1c]          ; 020905E8 1c2090e5
	add      r0, r2, #0x3c8           ; 020905EC f20f82e2
	add      r0, r0, #0x400           ; 020905F0 010b80e2
	mla      r1, r8, r4, r0           ; 020905F4 980421e0
	str      r7, [sp]                 ; 020905F8 00708de5
	add      r0, r2, r8, lsl #1       ; 020905FC 880082e0
	add      sb, r2, #0x3e8           ; 02090600 fa9f82e2
	str      r1, [sp, #4]             ; 02090604 04108de5
	add      r0, r0, #0xa00           ; 02090608 0a0c80e2
	ldrsh    r1, [r0, #0xa8]          ; 0209060C f81ad0e1
	ldrsh    r2, [r0, #0xb0]          ; 02090610 f02bd0e1
	add      r0, sb, #0x800           ; 02090614 020b89e2
	bl       Sub_0208927C             ; 02090618 17e3ffeb
	add      r0, sb, #0x800           ; 0209061C 020b89e2
	bl       Sub_020892A4             ; 02090620 1fe3ffeb
	ldr      r0, [r5]                 ; 02090624 000095e5
	add      r1, r8, #1               ; 02090628 011088e2
	ldr      r0, [r0, #0x1c]          ; 0209062C 1c0090e5
	lsl      r1, r1, #0x10            ; 02090630 0118a0e1
	ldr      r2, [r0, #0xac0]         ; 02090634 c02a90e5
	asr      r8, r1, #0x10            ; 02090638 4188a0e1
	cmp      r2, r1, asr #16          ; 0209063C 410852e1
	bgt      .loc_020905C8            ; 02090640 e0ffffca
	add      sp, sp, #8               ; 02090644 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02090648 f883bde8
	.word    0x02232738          ; 0209064C


Sub_02090650::
; Leaf function (calls nothing)
; arm at 0x02090650, 0x5C bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02090650 f84f2de9
	sub      sp, sp, #0x10            ; 02090654 10d04de2
	; ptr 0x02121E00
	ldr      r4, [pc, #0xb4]          ; 02090658 b4409fe5
	mov      sl, r0                   ; 0209065C 00a0a0e1
	ldrh     r7, [r4]                 ; 02090660 b070d4e1
	ldrh     r5, [r4, #2]             ; 02090664 b250d4e1
	ldrh     r6, [r4, #4]             ; 02090668 b460d4e1
	strh     r7, [sp, #4]             ; 0209066C b470cde1
	strh     r5, [sp, #6]             ; 02090670 b650cde1
	ldrh     r5, [r4, #6]             ; 02090674 b650d4e1
	mov      sb, r1                   ; 02090678 0190a0e1
	add      fp, sp, #4               ; 0209067C 04b08de2
	strh     r6, [sp, #8]             ; 02090680 b860cde1
	strh     r5, [sp, #0xa]           ; 02090684 ba50cde1
	ldrh     r1, [r4, #8]             ; 02090688 b810d4e1
	ldrh     r0, [r4, #0xa]           ; 0209068C ba00d4e1
	mov      r8, r2                   ; 02090690 0280a0e1
	mov      r7, r3                   ; 02090694 0370a0e1
	strh     r1, [sp, #0xc]           ; 02090698 bc10cde1
	strh     r0, [sp, #0xe]           ; 0209069C be00cde1
	mov      r6, #0                   ; 020906A0 0060a0e3
	add      r4, sp, #0               ; 020906A4 00408de2
	mov      r5, #1                   ; 020906A8 0150a0e3


Sub_020906AC::
; General logic (not yet identified)
; arm at 0x020906AC, 0x6C bytes
; calls: MiCpuCopy8, Sub_0207F60C, Sub_020906AC
; called from 1 known site(s)
	.arm
	tst      r8, r5, lsl r6           ; 020906AC 150618e1
	mov      r2, #4                   ; 020906B0 0420a0e3
	beq      .loc_020906D0            ; 020906B4 0500000a
	cmp      r7, #0                   ; 020906B8 000057e3
	beq      .loc_020906C8            ; 020906BC 0100000a
	add      r0, sp, #8               ; 020906C0 08008de2
	b        .loc_020906D4            ; 020906C4 020000ea
.loc_020906C8:
	mov      r0, fp                   ; 020906C8 0b00a0e1
	b        .loc_020906D4            ; 020906CC 000000ea
.loc_020906D0:
	add      r0, sp, #0xc             ; 020906D0 0c008de2
.loc_020906D4:
	mov      r1, r4                   ; 020906D4 0410a0e1
	bl       MiCpuCopy8               ; 020906D8 88defdeb
	lsl      r1, r6, #1               ; 020906DC 8610a0e1
	add      r1, r1, #6               ; 020906E0 061081e2
	mov      r0, sl                   ; 020906E4 0a00a0e1
	add      r1, r1, sb, lsl #4       ; 020906E8 091281e0
	mov      r2, #2                   ; 020906EC 0220a0e3
	mov      r3, r4                   ; 020906F0 0430a0e1
	bl       Sub_0207F60C             ; 020906F4 c4bbffeb
	add      r0, r6, #1               ; 020906F8 010086e2
	lsl      r0, r0, #0x10            ; 020906FC 0008a0e1
	asr      r6, r0, #0x10            ; 02090700 4068a0e1
	cmp      r6, #5                   ; 02090704 050056e3
	blt      Sub_020906AC             ; 02090708 e7ffffba
	add      sp, sp, #0x10            ; 0209070C 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02090710 f88fbde8
	.word    0x02121E00          ; 02090714


Sub_02090718::
; Contains a loop
; arm at 0x02090718, 0x118 bytes
; calls: MiCpuCopy8
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02090718 f8412de9
	sub      sp, sp, #4               ; 0209071C 04d04de2
	; ptr 0x02121DFC
	ldr      r3, [pc, #0x104]         ; 02090720 04319fe5
	add      r4, sp, #0               ; 02090724 00408de2
	ldrb     r6, [r3]                 ; 02090728 0060d3e5
	ldrb     r5, [r3, #1]             ; 0209072C 0150d3e5
	mov      r7, r0                   ; 02090730 0070a0e1
	strb     r6, [sp]                 ; 02090734 0060cde5
	strb     r5, [sp, #1]             ; 02090738 0150cde5
	ldrb     r3, [r3, #2]             ; 0209073C 0230d3e5
	mov      r8, #3                   ; 02090740 0380a0e3
	mov      r5, r2                   ; 02090744 0250a0e1
	mov      r0, r4                   ; 02090748 0400a0e1
	mov      r2, r8                   ; 0209074C 0820a0e1
	mov      r6, r1                   ; 02090750 0160a0e1
	strb     r3, [sp, #2]             ; 02090754 0230cde5
	bl       MiCpuCopy8               ; 02090758 68defdeb
	mov      r0, r4                   ; 0209075C 0400a0e1
	mov      r1, r5                   ; 02090760 0510a0e1
	mov      r2, r8                   ; 02090764 0820a0e1
	bl       MiCpuCopy8               ; 02090768 64defdeb
	mov      r8, #0                   ; 0209076C 0080a0e3
	mov      r0, r8                   ; 02090770 0800a0e1
	mov      ip, r8                   ; 02090774 08c0a0e1
.loc_02090778:
	ldrsb    r4, [r7, ip]             ; 02090778 dc4097e1
	cmp      r4, #0                   ; 0209077C 000054e3
	addeq    sp, sp, #4               ; 02090780 04d08d02
	strbeq   r4, [r6, r0]             ; 02090784 0040c607
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02090788 f881bd08
	cmp      r4, #0xa                 ; 0209078C 0a0054e3
	bne      .loc_020907CC            ; 02090790 0d00001a
	add      r1, r8, #1               ; 02090794 011088e2
	lsl      r2, r1, #0x10            ; 02090798 0128a0e1
	add      r3, ip, #1               ; 0209079C 01308ce2
	asr      r8, r2, #0x10            ; 020907A0 4288a0e1
	lsl      r1, r3, #0x10            ; 020907A4 0318a0e1
	cmp      r8, #2                   ; 020907A8 020058e3
	strb     r4, [r6, r0]             ; 020907AC 0040c6e7
	moveq    r3, #0                   ; 020907B0 0030a003
	asr      ip, r1, #0x10            ; 020907B4 41c8a0e1
	strbeq   r3, [r6, r0]             ; 020907B8 0030c607
	beq      .loc_020907F0            ; 020907BC 0b00000a
	add      r0, r0, #1               ; 020907C0 010080e2
	lsl      r0, r0, #0x10            ; 020907C4 0008a0e1
	asr      r0, r0, #0x10            ; 020907C8 4008a0e1
.loc_020907CC:
	ldrsb    r3, [r7, ip]             ; 020907CC dc3097e1
	add      r1, ip, #1               ; 020907D0 01108ce2
	add      r2, r0, #1               ; 020907D4 012080e2
	lsl      r1, r1, #0x10            ; 020907D8 0118a0e1
	lsl      r2, r2, #0x10            ; 020907DC 0228a0e1
	strb     r3, [r6, r0]             ; 020907E0 0030c6e7
	asr      ip, r1, #0x10            ; 020907E4 41c8a0e1
	asr      r0, r2, #0x10            ; 020907E8 4208a0e1
	b        .loc_02090778            ; 020907EC e1ffffea
.loc_020907F0:
	ldrsb    r2, [r7, ip]             ; 020907F0 dc2097e1
	cmp      r2, #0                   ; 020907F4 000052e3
	addeq    sp, sp, #4               ; 020907F8 04d08d02
	strbeq   r2, [r5, r3]             ; 020907FC 0320c507
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02090800 f881bd08
	add      r0, ip, #1               ; 02090804 01008ce2
	add      r1, r3, #1               ; 02090808 011083e2
	lsl      r0, r0, #0x10            ; 0209080C 0008a0e1
	lsl      r1, r1, #0x10            ; 02090810 0118a0e1
	strb     r2, [r5, r3]             ; 02090814 0320c5e7
	asr      ip, r0, #0x10            ; 02090818 40c8a0e1
	asr      r3, r1, #0x10            ; 0209081C 4138a0e1
	b        .loc_020907F0            ; 02090820 f2ffffea
	.word    0xE28DD004          ; 02090824
	.word    0xE8BD81F8          ; 02090828
	.word    0x02121DFC          ; 0209082C


Sub_02090830::
; General logic (not yet identified)
; arm at 0x02090830, 0x548 bytes
; calls: MiCpuFill8, Sub_0208F35C, MsgSetupPack4, Sub_0208F584, Sub_020AC8E4, MsgGetStringBank7, Sub_0208F448, Format_0210659C ...
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02090830 f04f2de9
	sub      sp, sp, #0xfc            ; 02090834 fcd04de2
	ldr      r7, [pc, #0x680]         ; 02090838 80769fe5
	movs     r6, r0                   ; 0209083C 0060b0e1
	mov      r5, r1                   ; 02090840 0150a0e1
	mov      r4, #0                   ; 02090844 0040a0e3
	addmi    sp, sp, #0xfc            ; 02090848 fcd08d42
	popmi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0209084C f08fbd48
	add      r0, sp, #0x84            ; 02090850 84008de2
	mov      r1, r4                   ; 02090854 0410a0e1
	mov      r2, #0x78                ; 02090858 7820a0e3
	bl       MiCpuFill8               ; 0209085C c9ddfdeb
	bl       Sub_0208F35C             ; 02090860 bdfaffeb
	ldr      r0, [r7]                 ; 02090864 000097e5
	mov      r1, r4                   ; 02090868 0410a0e1
	ldr      r0, [r0, #0x24]          ; 0209086C 240090e5
	bl       MsgSetupPack4            ; 02090870 37d701eb
	cmp      r5, #1                   ; 02090874 010055e3
	bgt      .loc_02090888            ; 02090878 020000ca
	ldr      r1, [r7]                 ; 0209087C 001097e5
	mov      r0, #0x27                ; 02090880 2700a0e3
	b        .loc_020908AC            ; 02090884 080000ea
.loc_02090888:
	cmp      r5, #2                   ; 02090888 020055e3
	bne      .loc_0209089C            ; 0209088C 0200001a
	ldr      r1, [r7]                 ; 02090890 001097e5
	mov      r0, #0x32                ; 02090894 3200a0e3
	b        .loc_020908AC            ; 02090898 030000ea
.loc_0209089C:
	cmp      r5, #3                   ; 0209089C 030055e3
	bne      .loc_020908B8            ; 020908A0 0400001a
	ldr      r1, [r7]                 ; 020908A4 001097e5
	mov      r0, #0x3a                ; 020908A8 3a00a0e3
.loc_020908AC:
	ldr      r1, [r1, #0x1c]          ; 020908AC 1c1091e5
	add      r1, r1, #0x98            ; 020908B0 981081e2
	bl       Sub_0208F584             ; 020908B4 32fbffeb
.loc_020908B8:
	mov      r0, r6                   ; 020908B8 0600a0e1
	bl       Sub_020AC8E4             ; 020908BC 087000eb
	ldrsh    r0, [r0, #4]             ; 020908C0 f400d0e1
	bl       MsgGetStringBank7        ; 020908C4 ead601eb
	mov      r3, r0                   ; 020908C8 0030a0e1
	mov      r1, r4                   ; 020908CC 0410a0e1
	mov      r0, #0x12                ; 020908D0 1200a0e3
	mov      r2, r4                   ; 020908D4 0420a0e1
	bl       Sub_0208F448             ; 020908D8 dafaffeb
	mov      r0, r6                   ; 020908DC 0600a0e1
	bl       Sub_020AC8E4             ; 020908E0 ff6f00eb
	ldr      r1, [r7]                 ; 020908E4 001097e5
	mov      r2, r0                   ; 020908E8 0020a0e1
	ldr      r0, [r1, #0x24]          ; 020908EC 240091e5
	ldrsh    r1, [r2, #6]             ; 020908F0 f610d2e1
	bl       Format_0210659C          ; 020908F4 28d701eb
	add      r7, sp, #0x44            ; 020908F8 44708de2
	add      r8, sp, #4               ; 020908FC 04808de2
	mov      r1, r7                   ; 02090900 0710a0e1
	mov      r2, r8                   ; 02090904 0820a0e1
	bl       Sub_02090718             ; 02090908 82ffffeb
	mov      r3, r7                   ; 0209090C 0730a0e1
	mov      r7, #0x20                ; 02090910 2070a0e3
	mov      r0, r4                   ; 02090914 0400a0e1
	mov      r1, r7                   ; 02090918 0710a0e1
	mov      r2, r4                   ; 0209091C 0420a0e1
	bl       Sub_0208F4E4             ; 02090920 effaffeb
	mov      r1, r7                   ; 02090924 0710a0e1
	mov      r3, r8                   ; 02090928 0830a0e1
	mov      r0, #0x70                ; 0209092C 7000a0e3
	mov      r2, r4                   ; 02090930 0420a0e1
	bl       Sub_0208F4E4             ; 02090934 eafaffeb
	mov      r0, r6                   ; 02090938 0600a0e1
	bl       Sub_020AC8E4             ; 0209093C e86f00eb
	ldr      r1, [r0, #0xc]           ; 02090940 0c1090e5
	mov      r0, r6                   ; 02090944 0600a0e1
	ldrh     r1, [r1]                 ; 02090948 b010d1e1
	strb     r1, [sp, #0xdc]          ; 0209094C dc10cde5
	bl       Sub_020AC8E4             ; 02090950 e36f00eb
	ldrsb    r1, [r0, #2]             ; 02090954 d210d0e1
	mov      r0, r6                   ; 02090958 0600a0e1
	strb     r1, [sp, #0xdd]          ; 0209095C dd10cde5
	bl       Sub_020AC8E4             ; 02090960 df6f00eb
	ldr      r0, [r0, #8]             ; 02090964 080090e5
	cmp      r5, #0                   ; 02090968 000055e3
	str      r0, [sp, #0xb4]          ; 0209096C b4008de5
	addne    r0, r0, r0, lsr #31      ; 02090970 a00f8010
	asrne    r0, r0, #1               ; 02090974 c000a011
	strne    r0, [sp, #0xb4]          ; 02090978 b4008d15
	cmp      r5, #0                   ; 0209097C 000055e3
	ldr      r7, [pc, #0x538]         ; 02090980 38759fe5
	bne      .loc_0209099C            ; 02090984 0400001a
	mov      r0, r6                   ; 02090988 0600a0e1
	bl       Sub_020AC8E4             ; 0209098C d46f00eb
	ldr      r0, [r0, #8]             ; 02090990 080090e5
	str      r0, [sp, #0xb4]          ; 02090994 b4008de5
	b        .loc_02090A64            ; 02090998 310000ea
.loc_0209099C:
	cmp      r5, #1                   ; 0209099C 010055e3
	bne      .loc_02090A64            ; 020909A0 2f00001a
	mov      r0, r6                   ; 020909A4 0600a0e1
	bl       Sub_020AC8E4             ; 020909A8 cd6f00eb
	ldr      r0, [r0, #8]             ; 020909AC 080090e5
	lsr      r0, r0, #1               ; 020909B0 a000a0e1
	str      r0, [sp, #0xb4]          ; 020909B4 b4008de5
	ldr      r1, [r7]                 ; 020909B8 001097e5
	mov      r0, #0xa                 ; 020909BC 0a00a0e3
	ldr      r1, [r1, #0x1c]          ; 020909C0 1c1091e5
	add      r1, r1, #0x2c4           ; 020909C4 b11f81e2
	add      r1, r1, #0x800           ; 020909C8 021b81e2
	bl       Sub_0208F584             ; 020909CC ecfaffeb
	ldr      r1, [r7]                 ; 020909D0 001097e5
	mov      r8, #0x10                ; 020909D4 1080a0e3
	ldr      r1, [r1, #0x1c]          ; 020909D8 1c1091e5
	mov      r0, #0x60                ; 020909DC 6000a0e3
	add      r1, r1, #0x2c4           ; 020909E0 b11f81e2
	add      r3, r1, #0x800           ; 020909E4 023b81e2
	mov      r1, r8                   ; 020909E8 0810a0e1
	mov      r2, #2                   ; 020909EC 0220a0e3
	bl       Sub_0208F448             ; 020909F0 94faffeb
	mov      r0, r6                   ; 020909F4 0600a0e1
	bl       Sub_020AC8E4             ; 020909F8 b96f00eb
	str      r4, [sp]                 ; 020909FC 00408de5
	ldr      r3, [r7]                 ; 02090A00 003097e5
	ldr      r0, [r0, #8]             ; 02090A04 080090e5
	ldr      r3, [r3, #0x1c]          ; 02090A08 1c3093e5
	lsr      r0, r0, #1               ; 02090A0C a000a0e1
	add      r3, r3, #0x354           ; 02090A10 d53f83e2
	mov      r2, #6                   ; 02090A14 0620a0e3
	asr      r1, r0, #0x1f            ; 02090A18 c01fa0e1
	add      r3, r3, #0x800           ; 02090A1C 023b83e2
	bl       Sub_020A51B8             ; 02090A20 e45100eb
	ldr      r0, [r7]                 ; 02090A24 000097e5
	; ptr 0x021528F8
	ldr      r1, [pc, #0x494]         ; 02090A28 94149fe5
	ldr      r2, [r0, #0x1c]          ; 02090A2C 1c2090e5
	add      r0, r2, #0x2c4           ; 02090A30 b10f82e2
	add      r2, r2, #0x354           ; 02090A34 d52f82e2
	add      r0, r0, #0x800           ; 02090A38 020b80e2
	add      r2, r2, #0x800           ; 02090A3C 022b82e2
	bl       Sprintf                  ; 02090A40 5937feeb
	ldr      r3, [r7]                 ; 02090A44 003097e5
	mov      r1, r8                   ; 02090A48 0810a0e1
	ldr      r3, [r3, #0x1c]          ; 02090A4C 1c3093e5
	mov      r2, r4                   ; 02090A50 0420a0e1
	add      r3, r3, #0x2c4           ; 02090A54 b13f83e2
	mov      r0, #0xa0                ; 02090A58 a000a0e3
	add      r3, r3, #0x800           ; 02090A5C 023b83e2
	bl       Sub_0208F448             ; 02090A60 78faffeb
.loc_02090A64:
	cmp      r5, #0                   ; 02090A64 000055e3
	ldr      r7, [pc, #0x450]         ; 02090A68 50749fe5
	bne      .loc_02090BC8            ; 02090A6C 5500001a
	ldr      r1, [r7]                 ; 02090A70 001097e5
	mov      r0, #0xc                 ; 02090A74 0c00a0e3
	ldr      r1, [r1, #0x1c]          ; 02090A78 1c1091e5
	add      r1, r1, #0x2c4           ; 02090A7C b11f81e2
	add      r1, r1, #0x800           ; 02090A80 021b81e2
	bl       Sub_0208F584             ; 02090A84 befaffeb
	ldr      r0, [r7]                 ; 02090A88 000097e5
	mov      sb, #0x10                ; 02090A8C 1090a0e3
	ldr      r0, [r0, #0x1c]          ; 02090A90 1c0090e5
	mov      r8, #2                   ; 02090A94 0280a0e3
	add      r0, r0, #0x2c4           ; 02090A98 b10f80e2
	add      r3, r0, #0x800           ; 02090A9C 023b80e2
	mov      r1, sb                   ; 02090AA0 0910a0e1
	mov      r2, r8                   ; 02090AA4 0820a0e1
	mov      r0, #0x58                ; 02090AA8 5800a0e3
	bl       Sub_0208F448             ; 02090AAC 65faffeb
	mov      r0, r6                   ; 02090AB0 0600a0e1
	bl       Sub_020AD3BC             ; 02090AB4 407200eb
	mov      sl, r0                   ; 02090AB8 00a0a0e1
	mov      r0, r6                   ; 02090ABC 0600a0e1
	bl       Sub_020AD49C             ; 02090AC0 757200eb
	str      r4, [sp]                 ; 02090AC4 00408de5
	ldr      r3, [r7]                 ; 02090AC8 003097e5
	sub      r0, sl, r0               ; 02090ACC 00004ae0
	ldr      r3, [r3, #0x1c]          ; 02090AD0 1c3093e5
	asr      r1, r0, #0x1f            ; 02090AD4 c01fa0e1
	add      r3, r3, #0x354           ; 02090AD8 d53f83e2
	mov      r2, r8                   ; 02090ADC 0820a0e1
	add      r3, r3, #0x800           ; 02090AE0 023b83e2
	bl       Sub_020A51B8             ; 02090AE4 b35100eb
	ldr      r0, [r7]                 ; 02090AE8 000097e5
	; ptr 0x02152900
	ldr      r1, [pc, #0x3d4]         ; 02090AEC d4139fe5
	ldr      r2, [r0, #0x1c]          ; 02090AF0 1c2090e5
	add      r0, r2, #0x2c4           ; 02090AF4 b10f82e2
	add      r2, r2, #0x354           ; 02090AF8 d52f82e2
	add      r0, r0, #0x800           ; 02090AFC 020b80e2
	add      r2, r2, #0x800           ; 02090B00 022b82e2
	bl       Sprintf                  ; 02090B04 2837feeb
	ldr      r3, [r7]                 ; 02090B08 003097e5
	mov      r0, #0x84                ; 02090B0C 8400a0e3
	ldr      r3, [r3, #0x1c]          ; 02090B10 1c3093e5
	mov      r1, sb                   ; 02090B14 0910a0e1
	add      r3, r3, #0x2c4           ; 02090B18 b13f83e2
	mov      r2, r4                   ; 02090B1C 0420a0e1
	add      r3, r3, #0x800           ; 02090B20 023b83e2
	bl       Sub_0208F448             ; 02090B24 47faffeb
	ldr      r1, [r7]                 ; 02090B28 001097e5
	mov      r0, #0xd                 ; 02090B2C 0d00a0e3
	ldr      r1, [r1, #0x1c]          ; 02090B30 1c1091e5
	add      r1, r1, #0x2c4           ; 02090B34 b11f81e2
	add      r1, r1, #0x800           ; 02090B38 021b81e2
	bl       Sub_0208F584             ; 02090B3C 90faffeb
	ldr      r3, [r7]                 ; 02090B40 003097e5
	mov      r0, #0xa0                ; 02090B44 a000a0e3
	ldr      r3, [r3, #0x1c]          ; 02090B48 1c3093e5
	mov      r1, sb                   ; 02090B4C 0910a0e1
	add      r3, r3, #0x2c4           ; 02090B50 b13f83e2
	mov      r2, r8                   ; 02090B54 0820a0e1
	add      r3, r3, #0x800           ; 02090B58 023b83e2
	bl       Sub_0208F448             ; 02090B5C 39faffeb
	mov      r0, r6                   ; 02090B60 0600a0e1
	bl       Sub_020AD3BC             ; 02090B64 147200eb
	str      r4, [sp]                 ; 02090B68 00408de5
	ldr      r3, [r7]                 ; 02090B6C 003097e5
	mov      r2, r8                   ; 02090B70 0820a0e1
	ldr      r3, [r3, #0x1c]          ; 02090B74 1c3093e5
	asr      r1, r0, #0x1f            ; 02090B78 c01fa0e1
	add      r3, r3, #0x354           ; 02090B7C d53f83e2
	add      r3, r3, #0x800           ; 02090B80 023b83e2
	bl       Sub_020A51B8             ; 02090B84 8b5100eb
	ldr      r0, [r7]                 ; 02090B88 000097e5
	; ptr 0x02152908
	ldr      r1, [pc, #0x338]         ; 02090B8C 38139fe5
	ldr      r2, [r0, #0x1c]          ; 02090B90 1c2090e5
	add      r0, r2, #0x2c4           ; 02090B94 b10f82e2
	add      r2, r2, #0x354           ; 02090B98 d52f82e2
	add      r0, r0, #0x800           ; 02090B9C 020b80e2
	add      r2, r2, #0x800           ; 02090BA0 022b82e2
	bl       Sprintf                  ; 02090BA4 0037feeb
	ldr      r3, [r7]                 ; 02090BA8 003097e5
	mov      r1, sb                   ; 02090BAC 0910a0e1
	ldr      r3, [r3, #0x1c]          ; 02090BB0 1c3093e5
	mov      r2, r4                   ; 02090BB4 0420a0e1
	add      r3, r3, #0x2c4           ; 02090BB8 b13f83e2
	mov      r0, #0xc8                ; 02090BBC c800a0e3
	add      r3, r3, #0x800           ; 02090BC0 023b83e2
	bl       Sub_0208F448             ; 02090BC4 1ffaffeb
.loc_02090BC8:
	mov      r0, r6                   ; 02090BC8 0600a0e1
	add      r6, sp, #0x84            ; 02090BCC 84608de2
	ldr      r4, [pc, #0x2e8]         ; 02090BD0 e8429fe5
	add      r7, sp, #0xd8            ; 02090BD4 d8708de2
	mov      r8, #0                   ; 02090BD8 0080a0e3
	bl       Sub_020AC8E4             ; 02090BDC 406f00eb
	ldr      r1, [r0, #0xc]           ; 02090BE0 0c1090e5
	ldr      r0, [pc, #0x2e4]         ; 02090BE4 e4029fe5
	ldrh     sl, [r1, #2]             ; 02090BE8 b2a0d1e1
	cmp      sl, r0                   ; 02090BEC 00005ae1
	sub      r0, r0, #0x200           ; 02090BF0 020c40e2
	bne      .loc_02090C10            ; 02090BF4 0500001a
	strb     r0, [sp, #0xdb]          ; 02090BF8 db00cde5
	ldrsb    r0, [sp, #0xdb]          ; 02090BFC db0ddde1
	strb     r0, [sp, #0xda]          ; 02090C00 da00cde5
	strb     r0, [sp, #0xd9]          ; 02090C04 d900cde5
	strb     r0, [sp, #0xd8]          ; 02090C08 d800cde5
	b        .loc_02090CF0            ; 02090C0C 370000ea
.loc_02090C10:
	strb     r0, [sp, #0xdb]          ; 02090C10 db00cde5
	ldrsb    r1, [sp, #0xdb]          ; 02090C14 db1ddde1
	mov      r0, r8                   ; 02090C18 0800a0e1
	tst      sl, #1                   ; 02090C1C 01001ae3
	addne    r0, r8, #1               ; 02090C20 01008812
	lslne    r0, r0, #0x10            ; 02090C24 0008a011
	strb     r1, [sp, #0xd8]          ; 02090C28 d810cde5
	lsrne    r0, r0, #0x10            ; 02090C2C 2008a011
	strbne   r8, [sp, #0xd8]          ; 02090C30 d880cd15
	tst      sl, #2                   ; 02090C34 02001ae3
	strb     r1, [sp, #0xda]          ; 02090C38 da10cde5
	strb     r1, [sp, #0xd9]          ; 02090C3C d910cde5
	addne    r1, r0, #1               ; 02090C40 01108012
	movne    r2, #1                   ; 02090C44 0120a013
	lslne    r1, r1, #0x10            ; 02090C48 0118a011
	strbne   r2, [r7, r0]             ; 02090C4C 0020c717
	lsrne    r0, r1, #0x10            ; 02090C50 2108a011
	tst      sl, #4                   ; 02090C54 04001ae3
	addne    r1, r0, #1               ; 02090C58 01108012
	movne    r2, #2                   ; 02090C5C 0220a013
	lslne    r1, r1, #0x10            ; 02090C60 0118a011
	strbne   r2, [r7, r0]             ; 02090C64 0020c717
	lsrne    r0, r1, #0x10            ; 02090C68 2108a011
	tst      sl, #8                   ; 02090C6C 08001ae3
	addne    r1, r0, #1               ; 02090C70 01108012
	movne    r2, #3                   ; 02090C74 0320a013
	lslne    r1, r1, #0x10            ; 02090C78 0118a011
	strbne   r2, [r7, r0]             ; 02090C7C 0020c717
	lsrne    r0, r1, #0x10            ; 02090C80 2108a011
	tst      sl, #0x10                ; 02090C84 10001ae3
	addne    r1, r0, #1               ; 02090C88 01108012
	movne    r2, #4                   ; 02090C8C 0420a013
	lslne    r1, r1, #0x10            ; 02090C90 0118a011
	strbne   r2, [r7, r0]             ; 02090C94 0020c717
	lsrne    r0, r1, #0x10            ; 02090C98 2108a011
	tst      sl, #0x20                ; 02090C9C 20001ae3
	addne    r1, r0, #1               ; 02090CA0 01108012
	movne    r2, #5                   ; 02090CA4 0520a013
	lslne    r1, r1, #0x10            ; 02090CA8 0118a011
	strbne   r2, [r7, r0]             ; 02090CAC 0020c717
	lsrne    r0, r1, #0x10            ; 02090CB0 2108a011
	tst      sl, #0x40                ; 02090CB4 40001ae3
	addne    r1, r0, #1               ; 02090CB8 01108012
	movne    r2, #6                   ; 02090CBC 0620a013
	lslne    r1, r1, #0x10            ; 02090CC0 0118a011
	strbne   r2, [r7, r0]             ; 02090CC4 0020c717
	lsrne    r0, r1, #0x10            ; 02090CC8 2108a011
	tst      sl, #0x80                ; 02090CCC 80001ae3
	addne    r1, r0, #1               ; 02090CD0 01108012
	movne    r2, #7                   ; 02090CD4 0720a013
	lslne    r1, r1, #0x10            ; 02090CD8 0118a011
	strbne   r2, [r7, r0]             ; 02090CDC 0020c717
	lsrne    r0, r1, #0x10            ; 02090CE0 2108a011
	tst      sl, #0x100               ; 02090CE4 010c1ae3
	movne    r1, #8                   ; 02090CE8 0810a013
	strbne   r1, [r7, r0]             ; 02090CEC 0010c717
.loc_02090CF0:
	ldr      r1, [r4]                 ; 02090CF0 001094e5
	mov      r0, #0xe                 ; 02090CF4 0e00a0e3
	ldr      r1, [r1, #0x1c]          ; 02090CF8 1c1091e5
	add      r1, r1, #0x2c4           ; 02090CFC b11f81e2
	add      r1, r1, #0x800           ; 02090D00 021b81e2
	bl       Sub_0208F584             ; 02090D04 1efaffeb
	ldr      r0, [r4]                 ; 02090D08 000094e5
	mov      r1, r8                   ; 02090D0C 0810a0e1
	ldr      r0, [r0, #0x1c]          ; 02090D10 1c0090e5
	mov      r2, #2                   ; 02090D14 0220a0e3
	add      r0, r0, #0x2c4           ; 02090D18 b10f80e2
	add      r3, r0, #0x800           ; 02090D1C 023b80e2
	mov      r0, #0x65                ; 02090D20 6500a0e3
	bl       Sub_0208F448             ; 02090D24 c7f9ffeb
	ldrsb    r0, [sp, #0xd8]          ; 02090D28 d80ddde1
	cmp      r0, #0                   ; 02090D2C 000050e3
	bge      .loc_02090D6C            ; 02090D30 0d0000aa
	ldr      r1, [r4]                 ; 02090D34 001094e5
	mov      r0, #0xf                 ; 02090D38 0f00a0e3
	ldr      r1, [r1, #0x1c]          ; 02090D3C 1c1091e5
	add      r1, r1, #0x2c4           ; 02090D40 b11f81e2
	add      r1, r1, #0x800           ; 02090D44 021b81e2
	bl       Sub_0208F584             ; 02090D48 0dfaffeb
	ldr      r0, [r4]                 ; 02090D4C 000094e5
	mov      r1, r8                   ; 02090D50 0810a0e1
	ldr      r0, [r0, #0x1c]          ; 02090D54 1c0090e5
	mov      r2, r8                   ; 02090D58 0820a0e1
	add      r0, r0, #0x2c4           ; 02090D5C b10f80e2
	add      r3, r0, #0x800           ; 02090D60 023b80e2
	mov      r0, #0x98                ; 02090D64 9800a0e3
	bl       Sub_0208F448             ; 02090D68 b6f9ffeb
.loc_02090D6C:
	mov      r4, #0                   ; 02090D6C 0040a0e3
	mvn      r0, #0                   ; 02090D70 0000e0e3
	mov      sb, r4                   ; 02090D74 0490a0e1


Sub_02090D78::
; Contains a loop
; arm at 0x02090D78, 0x160 bytes
; calls: Sub_02090D78, Sub_020AE38C, Sub_020AE36C, SaveDigimonFindSlot, SaveDigimonGet, SpeciesGetInfo, Sub_0208F194, Sub_0208F32C ...
; called from 1 known site(s)
	.arm
	add      r1, r4, #1               ; 02090D78 011084e2
	add      r3, r6, r4, lsl #2       ; 02090D7C 043186e0
	lsl      r1, r1, #0x10            ; 02090D80 0118a0e1
	add      r2, r6, r4               ; 02090D84 042086e0
	str      r0, [r3, #0x10]          ; 02090D88 100083e5
	asr      r4, r1, #0x10            ; 02090D8C 4148a0e1
	strb     sb, [r2, #0x5d]          ; 02090D90 5d90c2e5
	cmp      r4, #6                   ; 02090D94 060054e3
	blt      Sub_02090D78             ; 02090D98 f6ffffba
	cmp      r5, #0                   ; 02090D9C 000055e3
	bne      .loc_02090E64            ; 02090DA0 2f00001a
	mov      r8, sb                   ; 02090DA4 0980a0e1
	bl       Sub_020AE38C             ; 02090DA8 777500eb
	mov      r7, r0                   ; 02090DAC 0070a0e1
	mvn      r4, #0                   ; 02090DB0 0040e0e3
	cmp      r7, r4                   ; 02090DB4 040057e1
	beq      .loc_02090E64            ; 02090DB8 2900000a
	add      r6, sp, #0x84            ; 02090DBC 84608de2
	mov      r5, #1                   ; 02090DC0 0150a0e3
	mov      fp, #0                   ; 02090DC4 00b0a0e3
.loc_02090DC8:
	mov      r0, r7                   ; 02090DC8 0700a0e1
	bl       Sub_020AE36C             ; 02090DCC 667500eb
	bl       SaveDigimonFindSlot      ; 02090DD0 0a7400eb
	bl       SaveDigimonGet           ; 02090DD4 227400eb
	ldrsh    r0, [r0, #0xc]           ; 02090DD8 fc00d0e1
	bl       SpeciesGetInfo           ; 02090DDC 7d6e00eb
	cmp      r7, #5                   ; 02090DE0 050057e3
	ldr      r2, [r0, #4]             ; 02090DE4 042090e5
	bge      .loc_02090E20            ; 02090DE8 0c0000aa
	ldrsh    r2, [r2]                 ; 02090DEC f020d2e1
	add      r1, r6, r8, lsl #2       ; 02090DF0 081186e0
	str      r2, [r1, #0x10]          ; 02090DF4 102081e5
	ldr      r0, [r0]                 ; 02090DF8 000090e5
	ldrsb    r0, [r0, #3]             ; 02090DFC d300d0e1
	tst      sl, r5, lsl r0           ; 02090E00 15001ae1
	addne    r0, r6, r8               ; 02090E04 08008610
	strbne   fp, [r0, #0x5d]          ; 02090E08 5db0c015
	addeq    r1, r6, r8               ; 02090E0C 08108600
	moveq    r0, #6                   ; 02090E10 0600a003
	strbeq   r0, [r1, #0x5d]          ; 02090E14 5d00c105
	add      r8, r8, #1               ; 02090E18 018088e2
	b        .loc_02090E50            ; 02090E1C 0b0000ea
.loc_02090E20:
	ldrsh    r2, [r2]                 ; 02090E20 f020d2e1
	add      r1, r6, sb, lsl #2       ; 02090E24 091186e0
	str      r2, [r1, #0x1c]          ; 02090E28 1c2081e5
	ldr      r0, [r0]                 ; 02090E2C 000090e5
	ldrsb    r1, [r0, #3]             ; 02090E30 d310d0e1
	mov      r0, #1                   ; 02090E34 0100a0e3
	tst      sl, r0, lsl r1           ; 02090E38 10011ae1
	movne    r0, #0                   ; 02090E3C 0000a013
	add      r1, r6, sb               ; 02090E40 091086e0
	moveq    r0, #6                   ; 02090E44 0600a003
	strb     r0, [r1, #0x60]          ; 02090E48 6000c1e5
	add      sb, sb, #1               ; 02090E4C 019089e2
.loc_02090E50:
	mov      r0, r7                   ; 02090E50 0700a0e1
	bl       Sub_020AE38C             ; 02090E54 4c7500eb
	mov      r7, r0                   ; 02090E58 0070a0e1
	cmp      r7, r4                   ; 02090E5C 040057e1
	bne      .loc_02090DC8            ; 02090E60 d8ffff1a
.loc_02090E64:
	ldr      r4, [pc, #0x54]          ; 02090E64 54409fe5
	ldr      r1, [pc, #0x64]          ; 02090E68 64109fe5
	ldr      r0, [r4]                 ; 02090E6C 000094e5
	ldr      r0, [r0, #0x1c]          ; 02090E70 1c0090e5
	str      r1, [r0, #0x14]          ; 02090E74 141080e5
	ldr      r0, [r4]                 ; 02090E78 000094e5
	ldr      r1, [r0, #0x1c]          ; 02090E7C 1c1090e5
	ldr      r0, [r1, #0x14]          ; 02090E80 140091e5
	orr      r0, r0, #0x2000          ; 02090E84 020a80e3
	str      r0, [r1, #0x14]          ; 02090E88 140081e5
	ldr      r0, [r4]                 ; 02090E8C 000094e5
	ldrsh    r0, [r0, #0x20]          ; 02090E90 f002d0e1
	cmp      r0, #0                   ; 02090E94 000050e3
	add      r0, sp, #0x84            ; 02090E98 84008de2
	bne      .loc_02090EA8            ; 02090E9C 0100001a
	bl       Sub_0208F194             ; 02090EA0 bbf8ffeb
	b        .loc_02090EAC            ; 02090EA4 000000ea
.loc_02090EA8:
	bl       Sub_0208F32C             ; 02090EA8 1ff9ffeb
.loc_02090EAC:
	ldr      r0, [r4]                 ; 02090EAC 000094e5
	ldr      r0, [r0, #0x24]          ; 02090EB0 240090e5
	bl       MsgFreeSlot_021065F0     ; 02090EB4 cdd501eb
	add      sp, sp, #0xfc            ; 02090EB8 fcd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02090EBC f08fbde8
	.word    0x02232738          ; 02090EC0
	.word    0x021528F8          ; 02090EC4
	.word    0x02152900          ; 02090EC8
	.word    0x02152908          ; 02090ECC
	.word    0x000001FF          ; 02090ED0
	.word    0x00000119          ; 02090ED4


Sub_02090ED8::
; General logic (not yet identified)
; arm at 0x02090ED8, 0x398 bytes
; calls: MiCpuFill8, Sub_0208F35C, MsgSetupPack4, Sub_0208F584, Sub_020AC8E4, MsgGetStringBank7, Sub_0208F448, Format_0210659C ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 02090ED8 f0402de9
	sub      sp, sp, #0x7c            ; 02090EDC 7cd04de2
	ldr      r4, [pc, #0x37c]         ; 02090EE0 7c439fe5
	movs     r7, r0                   ; 02090EE4 0070b0e1
	mov      r5, r1                   ; 02090EE8 0150a0e1
	addmi    sp, sp, #0x7c            ; 02090EEC 7cd08d42
	popmi    {r4, r5, r6, r7, pc}     ; 02090EF0 f080bd48
	mov      r6, #0                   ; 02090EF4 0060a0e3
	add      r0, sp, #4               ; 02090EF8 04008de2
	mov      r1, r6                   ; 02090EFC 0610a0e1
	mov      r2, #0x78                ; 02090F00 7820a0e3
	bl       MiCpuFill8               ; 02090F04 1fdcfdeb
	bl       Sub_0208F35C             ; 02090F08 13f9ffeb
	ldr      r0, [r4]                 ; 02090F0C 000094e5
	mov      r1, r6                   ; 02090F10 0610a0e1
	ldr      r0, [r0, #0x24]          ; 02090F14 240090e5
	bl       MsgSetupPack4            ; 02090F18 8dd501eb
	cmp      r5, #1                   ; 02090F1C 010055e3
	bgt      .loc_02090F28            ; 02090F20 000000ca
	b        .loc_02090F30            ; 02090F24 010000ea
.loc_02090F28:
	cmp      r5, #2                   ; 02090F28 020055e3
	bne      .loc_02090F3C            ; 02090F2C 0200001a
.loc_02090F30:
	ldr      r1, [r4]                 ; 02090F30 001094e5
	mov      r0, #0x28                ; 02090F34 2800a0e3
	b        .loc_02090F4C            ; 02090F38 030000ea
.loc_02090F3C:
	cmp      r5, #3                   ; 02090F3C 030055e3
	bne      .loc_02090F58            ; 02090F40 0400001a
	ldr      r1, [r4]                 ; 02090F44 001094e5
	mov      r0, #0x3b                ; 02090F48 3b00a0e3
.loc_02090F4C:
	ldr      r1, [r1, #0x1c]          ; 02090F4C 1c1091e5
	add      r1, r1, #0x98            ; 02090F50 981081e2
	bl       Sub_0208F584             ; 02090F54 8af9ffeb
.loc_02090F58:
	mov      r0, r7                   ; 02090F58 0700a0e1
	bl       Sub_020AC8E4             ; 02090F5C 606e00eb
	ldrsh    r0, [r0, #4]             ; 02090F60 f400d0e1
	bl       MsgGetStringBank7        ; 02090F64 42d501eb
	mov      r6, #0                   ; 02090F68 0060a0e3
	mov      r3, r0                   ; 02090F6C 0030a0e1
	mov      r1, r6                   ; 02090F70 0610a0e1
	mov      r0, #0x10                ; 02090F74 1000a0e3
	mov      r2, r6                   ; 02090F78 0620a0e1
	bl       Sub_0208F448             ; 02090F7C 31f9ffeb
	mov      r0, r7                   ; 02090F80 0700a0e1
	bl       Sub_020AC8E4             ; 02090F84 566e00eb
	ldrsh    r1, [r0, #6]             ; 02090F88 f610d0e1
	ldr      r0, [r4]                 ; 02090F8C 000094e5
	ldr      r0, [r0, #0x24]          ; 02090F90 240090e5
	bl       Format_0210659C          ; 02090F94 80d501eb
	mov      r3, r0                   ; 02090F98 0030a0e1
	mov      r0, r6                   ; 02090F9C 0600a0e1
	mov      r1, #0x20                ; 02090FA0 2010a0e3
	mov      r2, r6                   ; 02090FA4 0620a0e1
	bl       Sub_0208F4E4             ; 02090FA8 4df9ffeb
	mov      r0, #0xb                 ; 02090FAC 0b00a0e3
	strb     r0, [sp, #0x5c]          ; 02090FB0 5c00cde5
	mov      r0, r7                   ; 02090FB4 0700a0e1
	bl       Sub_020AC8E4             ; 02090FB8 496e00eb
	ldrsb    r1, [r0, #2]             ; 02090FBC d210d0e1
	mov      r0, r7                   ; 02090FC0 0700a0e1
	strb     r1, [sp, #0x5d]          ; 02090FC4 5d10cde5
	strb     r6, [sp, #0x5e]          ; 02090FC8 5e60cde5
	bl       Sub_020AC8E4             ; 02090FCC 446e00eb
	ldr      r0, [r0, #0xc]           ; 02090FD0 0c0090e5
	ldrh     r0, [r0, #8]             ; 02090FD4 b800d0e1
	lsl      r0, r0, #0x10            ; 02090FD8 0008a0e1
	lsrs     r0, r0, #0x1f            ; 02090FDC a00fb0e1
	ldrbne   r0, [sp, #0x5e]          ; 02090FE0 5e00dd15
	orrne    r0, r0, #1               ; 02090FE4 01008013
	strbne   r0, [sp, #0x5e]          ; 02090FE8 5e00cd15
	mov      r0, r7                   ; 02090FEC 0700a0e1
	bl       Sub_020AC8E4             ; 02090FF0 3b6e00eb
	ldr      r0, [r0, #0xc]           ; 02090FF4 0c0090e5
	ldrh     r0, [r0, #8]             ; 02090FF8 b800d0e1
	lsl      r0, r0, #0x11            ; 02090FFC 8008a0e1
	lsrs     r0, r0, #0x1f            ; 02091000 a00fb0e1
	ldrbne   r0, [sp, #0x5e]          ; 02091004 5e00dd15
	orrne    r0, r0, #2               ; 02091008 02008013
	strbne   r0, [sp, #0x5e]          ; 0209100C 5e00cd15
	mov      r0, r7                   ; 02091010 0700a0e1
	bl       Sub_020AC8E4             ; 02091014 326e00eb
	ldr      r0, [r0, #0xc]           ; 02091018 0c0090e5
	ldrh     r0, [r0, #8]             ; 0209101C b800d0e1
	lsl      r0, r0, #0x12            ; 02091020 0009a0e1
	lsrs     r0, r0, #0x1f            ; 02091024 a00fb0e1
	ldrbne   r0, [sp, #0x5e]          ; 02091028 5e00dd15
	orrne    r0, r0, #4               ; 0209102C 04008013
	strbne   r0, [sp, #0x5e]          ; 02091030 5e00cd15
	mov      r0, r7                   ; 02091034 0700a0e1
	bl       Sub_020AC8E4             ; 02091038 296e00eb
	ldr      r0, [r0, #0xc]           ; 0209103C 0c0090e5
	ldrh     r0, [r0, #8]             ; 02091040 b800d0e1
	lsl      r0, r0, #0x13            ; 02091044 8009a0e1
	lsrs     r0, r0, #0x1f            ; 02091048 a00fb0e1
	ldrbne   r0, [sp, #0x5e]          ; 0209104C 5e00dd15
	orrne    r0, r0, #8               ; 02091050 08008013
	strbne   r0, [sp, #0x5e]          ; 02091054 5e00cd15
	mov      r0, r7                   ; 02091058 0700a0e1
	bl       Sub_020AC8E4             ; 0209105C 206e00eb
	ldr      r0, [r0, #0xc]           ; 02091060 0c0090e5
	ldrh     r0, [r0, #8]             ; 02091064 b800d0e1
	lsl      r0, r0, #0x14            ; 02091068 000aa0e1
	lsrs     r0, r0, #0x1f            ; 0209106C a00fb0e1
	ldrbne   r0, [sp, #0x5e]          ; 02091070 5e00dd15
	orrne    r0, r0, #0x10            ; 02091074 10008013
	strbne   r0, [sp, #0x5e]          ; 02091078 5e00cd15
	mov      r0, r7                   ; 0209107C 0700a0e1
	bl       Sub_020AC8E4             ; 02091080 176e00eb
	ldr      r0, [r0, #0xc]           ; 02091084 0c0090e5
	cmp      r5, #0                   ; 02091088 000055e3
	ldrh     r0, [r0, #8]             ; 0209108C b800d0e1
	lsl      r0, r0, #0x18            ; 02091090 000ca0e1
	lsr      r0, r0, #0x1c            ; 02091094 200ea0e1
	strb     r0, [sp, #0x5f]          ; 02091098 5f00cde5
	bne      .loc_02091140            ; 0209109C 2700001a
	ldr      r1, [r4]                 ; 020910A0 001094e5
	mov      r0, #0xb                 ; 020910A4 0b00a0e3
	ldr      r1, [r1, #0x1c]          ; 020910A8 1c1091e5
	add      r1, r1, #0x2c4           ; 020910AC b11f81e2
	add      r1, r1, #0x800           ; 020910B0 021b81e2
	bl       Sub_0208F584             ; 020910B4 32f9ffeb
	ldr      r0, [r4]                 ; 020910B8 000094e5
	mov      r6, #0x10                ; 020910BC 1060a0e3
	ldr      r0, [r0, #0x1c]          ; 020910C0 1c0090e5
	mov      r5, #2                   ; 020910C4 0250a0e3
	add      r0, r0, #0x2c4           ; 020910C8 b10f80e2
	add      r3, r0, #0x800           ; 020910CC 023b80e2
	mov      r1, r6                   ; 020910D0 0610a0e1
	mov      r2, r5                   ; 020910D4 0520a0e1
	mov      r0, #0x78                ; 020910D8 7800a0e3
	bl       Sub_0208F448             ; 020910DC d9f8ffeb
	mov      r0, r7                   ; 020910E0 0700a0e1
	bl       Sub_020AD3BC             ; 020910E4 b47000eb
	mov      r2, r5                   ; 020910E8 0520a0e1
	mov      r5, #0                   ; 020910EC 0050a0e3
	str      r5, [sp]                 ; 020910F0 00508de5
	ldr      r3, [r4]                 ; 020910F4 003094e5
	asr      r1, r0, #0x1f            ; 020910F8 c01fa0e1
	ldr      r3, [r3, #0x1c]          ; 020910FC 1c3093e5
	add      r3, r3, #0x354           ; 02091100 d53f83e2
	add      r3, r3, #0x800           ; 02091104 023b83e2
	bl       Sub_020A51B8             ; 02091108 2a5000eb
	ldr      r0, [r4]                 ; 0209110C 000094e5
	; ptr 0x02152910
	ldr      r1, [pc, #0x150]         ; 02091110 50119fe5
	ldr      r2, [r0, #0x1c]          ; 02091114 1c2090e5
	add      r0, r2, #0x2c4           ; 02091118 b10f82e2
	add      r2, r2, #0x354           ; 0209111C d52f82e2
	add      r0, r0, #0x800           ; 02091120 020b80e2
	add      r2, r2, #0x800           ; 02091124 022b82e2
	bl       Sprintf                  ; 02091128 9f35feeb
	mov      r1, r6                   ; 0209112C 0610a0e1
	mov      r2, r5                   ; 02091130 0520a0e1
	ldr      r3, [r4]                 ; 02091134 003094e5
	mov      r0, #0xc0                ; 02091138 c000a0e3
	b        .loc_020911FC            ; 0209113C 2e0000ea
.loc_02091140:
	cmp      r5, #1                   ; 02091140 010055e3
	bne      .loc_0209120C            ; 02091144 3000001a
	mov      r0, r7                   ; 02091148 0700a0e1
	bl       Sub_020AC8E4             ; 0209114C e46d00eb
	ldr      r0, [r0, #8]             ; 02091150 080090e5
	lsr      r0, r0, #1               ; 02091154 a000a0e1
	str      r0, [sp, #0x34]          ; 02091158 34008de5
	ldr      r1, [r4]                 ; 0209115C 001094e5
	mov      r0, #0xa                 ; 02091160 0a00a0e3
	ldr      r1, [r1, #0x1c]          ; 02091164 1c1091e5
	add      r1, r1, #0x2c4           ; 02091168 b11f81e2
	add      r1, r1, #0x800           ; 0209116C 021b81e2
	bl       Sub_0208F584             ; 02091170 03f9ffeb
	ldr      r0, [r4]                 ; 02091174 000094e5
	mov      r6, #0x10                ; 02091178 1060a0e3
	ldr      r0, [r0, #0x1c]          ; 0209117C 1c0090e5
	mov      r1, r6                   ; 02091180 0610a0e1
	add      r0, r0, #0x2c4           ; 02091184 b10f80e2
	add      r3, r0, #0x800           ; 02091188 023b80e2
	mov      r0, #0x60                ; 0209118C 6000a0e3
	mov      r2, #2                   ; 02091190 0220a0e3
	bl       Sub_0208F448             ; 02091194 abf8ffeb
	mov      r0, r7                   ; 02091198 0700a0e1
	bl       Sub_020AC8E4             ; 0209119C d06d00eb
	mov      r5, #0                   ; 020911A0 0050a0e3
	str      r5, [sp]                 ; 020911A4 00508de5
	ldr      r3, [r4]                 ; 020911A8 003094e5
	ldr      r0, [r0, #8]             ; 020911AC 080090e5
	ldr      r3, [r3, #0x1c]          ; 020911B0 1c3093e5
	lsr      r0, r0, #1               ; 020911B4 a000a0e1
	add      r3, r3, #0x354           ; 020911B8 d53f83e2
	mov      r2, #6                   ; 020911BC 0620a0e3
	asr      r1, r0, #0x1f            ; 020911C0 c01fa0e1
	add      r3, r3, #0x800           ; 020911C4 023b83e2
	bl       Sub_020A51B8             ; 020911C8 fa4f00eb
	ldr      r0, [r4]                 ; 020911CC 000094e5
	; ptr 0x02152918
	ldr      r1, [pc, #0x94]          ; 020911D0 94109fe5
	ldr      r2, [r0, #0x1c]          ; 020911D4 1c2090e5
	add      r0, r2, #0x2c4           ; 020911D8 b10f82e2
	add      r2, r2, #0x354           ; 020911DC d52f82e2
	add      r0, r0, #0x800           ; 020911E0 020b80e2
	add      r2, r2, #0x800           ; 020911E4 022b82e2
	bl       Sprintf                  ; 020911E8 6f35feeb
	ldr      r3, [r4]                 ; 020911EC 003094e5
	mov      r1, r6                   ; 020911F0 0610a0e1
	mov      r2, r5                   ; 020911F4 0520a0e1
	mov      r0, #0xa0                ; 020911F8 a000a0e3
.loc_020911FC:
	ldr      r3, [r3, #0x1c]          ; 020911FC 1c3093e5
	add      r3, r3, #0x2c4           ; 02091200 b13f83e2
	add      r3, r3, #0x800           ; 02091204 023b83e2
	bl       Sub_0208F448             ; 02091208 8ef8ffeb
.loc_0209120C:
	ldr      r0, [r4]                 ; 0209120C 000094e5
	mov      r1, #0x15                ; 02091210 1510a0e3
	ldr      r0, [r0, #0x1c]          ; 02091214 1c0090e5
	str      r1, [r0, #0x14]          ; 02091218 141080e5
	ldr      r0, [r4]                 ; 0209121C 000094e5
	ldr      r1, [r0, #0x1c]          ; 02091220 1c1090e5
	ldr      r0, [r1, #0x14]          ; 02091224 140091e5
	orr      r0, r0, #0x2000          ; 02091228 020a80e3
	str      r0, [r1, #0x14]          ; 0209122C 140081e5
	ldr      r0, [r4]                 ; 02091230 000094e5
	ldrsh    r0, [r0, #0x20]          ; 02091234 f002d0e1
	cmp      r0, #0                   ; 02091238 000050e3
	add      r0, sp, #4               ; 0209123C 04008de2
	bne      .loc_0209124C            ; 02091240 0100001a
	bl       Sub_0208F194             ; 02091244 d2f7ffeb
	b        .loc_02091250            ; 02091248 000000ea
.loc_0209124C:
	bl       Sub_0208F32C             ; 0209124C 36f8ffeb
.loc_02091250:
	ldr      r0, [r4]                 ; 02091250 000094e5
	ldr      r0, [r0, #0x24]          ; 02091254 240090e5
	bl       MsgFreeSlot_021065F0     ; 02091258 e4d401eb
	add      sp, sp, #0x7c            ; 0209125C 7cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 02091260 f080bde8
	.word    0x02232738          ; 02091264
	.word    0x02152910          ; 02091268
	.word    0x02152918          ; 0209126C


Sub_02091270::
; General logic (not yet identified)
; arm at 0x02091270, 0x1D4 bytes
; calls: Sub_020AC8E4, MiCpuFill8, Sub_0208F35C, MsgSetupPack4, Sub_0208F584, Sub_0208F448, MsgGetStringBank7, MsgCopyStringPack1 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 02091270 f8472de9
	sub      sp, sp, #0x7c            ; 02091274 7cd04de2
	ldr      r6, [pc, #0x5a4]         ; 02091278 a4659fe5
	movs     r5, r0                   ; 0209127C 0050b0e1
	mov      sl, r1                   ; 02091280 01a0a0e1
	mov      r7, #0                   ; 02091284 0070a0e3
	addmi    sp, sp, #0x7c            ; 02091288 7cd08d42
	popmi    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0209128C f887bd48
	bl       Sub_020AC8E4             ; 02091290 936d00eb
	mov      r4, r0                   ; 02091294 0040a0e1
	add      r0, sp, #4               ; 02091298 04008de2
	mov      r1, r7                   ; 0209129C 0710a0e1
	mov      r2, #0x78                ; 020912A0 7820a0e3
	bl       MiCpuFill8               ; 020912A4 37dbfdeb
	bl       Sub_0208F35C             ; 020912A8 2bf8ffeb
	ldr      r0, [r6]                 ; 020912AC 000096e5
	mov      r1, r7                   ; 020912B0 0710a0e1
	ldr      r0, [r0, #0x24]          ; 020912B4 240090e5
	bl       MsgSetupPack4            ; 020912B8 a5d401eb
	cmp      sl, #1                   ; 020912BC 01005ae3
	ldr      r1, [r6]                 ; 020912C0 001096e5
	bgt      .loc_020912D0            ; 020912C4 010000ca
	mov      r0, #0x29                ; 020912C8 2900a0e3
	b        .loc_020912D4            ; 020912CC 000000ea
.loc_020912D0:
	mov      r0, #0x31                ; 020912D0 3100a0e3
.loc_020912D4:
	ldr      r1, [r1, #0x1c]          ; 020912D4 1c1091e5
	add      r1, r1, #0x98            ; 020912D8 981081e2
	bl       Sub_0208F584             ; 020912DC a8f8ffeb
	ldr      r0, [r4, #0xc]           ; 020912E0 0c0094e5
	ldrsh    r0, [r0]                 ; 020912E4 f000d0e1
	cmp      r0, #0                   ; 020912E8 000050e3
	bge      .loc_02091320            ; 020912EC 0b0000aa
	mvn      r0, #0                   ; 020912F0 0000e0e3
	strb     r0, [sp, #0x5c]          ; 020912F4 5c00cde5
	str      r0, [sp, #0x2c]          ; 020912F8 2c008de5
	ldr      r0, [r6]                 ; 020912FC 000096e5
	; ptr 0x02152920
	ldr      r3, [pc, #0x520]         ; 02091300 20359fe5
	ldr      r4, [r0, #0x1c]          ; 02091304 1c4090e5
	mov      r0, #0x48                ; 02091308 4800a0e3
	mov      r1, #0x20                ; 0209130C 2010a0e3
	mov      r2, #2                   ; 02091310 0220a0e3
	str      r7, [r4, #0x14]          ; 02091314 147084e5
	bl       Sub_0208F448             ; 02091318 4af8ffeb
	b        .loc_020917D8            ; 0209131C 2d0100ea
.loc_02091320:
	mov      r0, r5                   ; 02091320 0500a0e1
	bl       Sub_020AC8E4             ; 02091324 6e6d00eb
	ldrsh    r0, [r0, #4]             ; 02091328 f400d0e1
	bl       MsgGetStringBank7        ; 0209132C 50d401eb
	mov      r1, #0                   ; 02091330 0010a0e3
	mov      r3, r0                   ; 02091334 0030a0e1
	mov      r0, #0x10                ; 02091338 1000a0e3
	mov      r2, r1                   ; 0209133C 0120a0e1
	bl       Sub_0208F448             ; 02091340 40f8ffeb
	ldr      r0, [r4, #0xc]           ; 02091344 0c0094e5
	mov      r2, #2                   ; 02091348 0220a0e3
	ldrsb    r0, [r0, #8]             ; 0209134C d800d0e1
	cmp      r0, #0                   ; 02091350 000050e3
	bge      .loc_02091364            ; 02091354 020000aa
	ldr      r1, [pc, #0x4cc]         ; 02091358 cc149fe5
	mov      r0, #0x50                ; 0209135C 5000a0e3
	b        .loc_0209136C            ; 02091360 010000ea
.loc_02091364:
	ldr      r1, [pc, #0x4c0]         ; 02091364 c0149fe5
	add      r0, r0, #0x50            ; 02091368 500080e2
.loc_0209136C:
	bl       MsgCopyStringPack1       ; 0209136C 80e800eb
	ldr      r1, [r6]                 ; 02091370 001096e5
	mov      r0, #0x10                ; 02091374 1000a0e3
	ldr      r1, [r1, #0x1c]          ; 02091378 1c1091e5
	add      r1, r1, #0x2c4           ; 0209137C b11f81e2
	add      r1, r1, #0x800           ; 02091380 021b81e2
	bl       Sub_0208F584             ; 02091384 7ef8ffeb
	ldr      r1, [r6]                 ; 02091388 001096e5
	mov      r0, #0x48                ; 0209138C 4800a0e3
	ldr      r2, [r1, #0x1c]          ; 02091390 1c2091e5
	mov      r1, #0x20                ; 02091394 2010a0e3
	add      r2, r2, #0x2c4           ; 02091398 b12f82e2
	add      r3, r2, #0x800           ; 0209139C 023b82e2
	mov      r2, #2                   ; 020913A0 0220a0e3
	bl       Sub_0208F448             ; 020913A4 27f8ffeb
	ldr      r8, [pc, #0x47c]         ; 020913A8 7c849fe5
	mov      r0, r8                   ; 020913AC 0800a0e1
	bl       Memcpy_0201AD98          ; 020913B0 7826feeb
	lsl      r0, r0, #2               ; 020913B4 0001a0e1
	mov      r3, r8                   ; 020913B8 0830a0e1
	rsb      r0, r0, #0x98            ; 020913BC 980060e2
	mov      r1, #0x30                ; 020913C0 3010a0e3
	mov      r2, r7                   ; 020913C4 0720a0e1
	bl       Sub_0208F448             ; 020913C8 1ef8ffeb
	mov      r0, r5                   ; 020913CC 0500a0e1
	bl       Sub_020AC8E4             ; 020913D0 436d00eb
	ldrsh    r1, [r0, #6]             ; 020913D4 f610d0e1
	ldr      r0, [r6]                 ; 020913D8 000096e5
	ldr      r0, [r0, #0x24]          ; 020913DC 240090e5
	bl       Format_0210659C          ; 020913E0 6dd401eb
	mov      r1, r0                   ; 020913E4 0010a0e1
	ldr      r0, [r6]                 ; 020913E8 000096e5
	ldr      r0, [r0, #0x1c]          ; 020913EC 1c0090e5
	add      r0, r0, #0x2c4           ; 020913F0 b10f80e2
	add      r0, r0, #0x800           ; 020913F4 020b80e2
	bl       Strcpy                   ; 020913F8 0f26feeb
	ldr      r0, [r4, #0xc]           ; 020913FC 0c0094e5
	ldrsh    r0, [r0]                 ; 02091400 f000d0e1
	cmp      r0, #0                   ; 02091404 000050e3
	blt      Sub_02091444             ; 02091408 0d0000ba
	ldr      r0, [r6]                 ; 0209140C 000096e5
	ldr      r1, [r0, #0x1c]          ; 02091410 1c1090e5
	add      r0, r1, #0xa00           ; 02091414 0a0c81e2
	ldrsb    r0, [r0, #0xc4]          ; 02091418 d40cd0e1
	cmp      r0, #0                   ; 0209141C 000050e3
	beq      .loc_0209143C            ; 02091420 0500000a
	add      r1, r1, #0x2c4           ; 02091424 b11f81e2
	mov      r0, r7                   ; 02091428 0700a0e1
	mov      r2, r7                   ; 0209142C 0720a0e1
	add      r3, r1, #0x800           ; 02091430 023b81e2
	mov      r1, #0x68                ; 02091434 6810a0e3
	bl       Sub_0208F448             ; 02091438 02f8ffeb
.loc_0209143C:
	mov      r0, #0xc                 ; 0209143C 0c00a0e3
	b        .loc_02091448            ; 02091440 000000ea


Sub_02091444::
; General logic (not yet identified)
; arm at 0x02091444, 0x284 bytes
; calls: Sub_020AC8E4, Sub_0208F584, Sub_0208F448, Sub_020AD3BC, Sub_020AEDA8, Sub_020A51B8, Sprintf, SpeciesGetInfo ...
; called from 1 known site(s)
	.arm
	sub      r0, r7, #1               ; 02091444 010047e2
.loc_02091448:
	strb     r0, [sp, #0x5c]          ; 02091448 5c00cde5
	mov      r0, r5                   ; 0209144C 0500a0e1
	mov      sb, #2                   ; 02091450 0290a0e3
	mov      r8, #0                   ; 02091454 0080a0e3
	bl       Sub_020AC8E4             ; 02091458 216d00eb
	ldrsb    r0, [r0, #2]             ; 0209145C d200d0e1
	cmp      sl, #0                   ; 02091460 00005ae3
	strb     r0, [sp, #0x5d]          ; 02091464 5d00cde5
	bne      .loc_020915C8            ; 02091468 5600001a
	ldr      r1, [r6]                 ; 0209146C 001096e5
	mov      r0, #0xc                 ; 02091470 0c00a0e3
	ldr      r1, [r1, #0x1c]          ; 02091474 1c1091e5
	add      r1, r1, #0x2c4           ; 02091478 b11f81e2
	add      r1, r1, #0x800           ; 0209147C 021b81e2
	bl       Sub_0208F584             ; 02091480 3ff8ffeb
	ldr      r0, [r6]                 ; 02091484 000096e5
	mov      sl, #0x10                ; 02091488 10a0a0e3
	ldr      r0, [r0, #0x1c]          ; 0209148C 1c0090e5
	mov      r1, sl                   ; 02091490 0a10a0e1
	add      r0, r0, #0x2c4           ; 02091494 b10f80e2
	add      r3, r0, #0x800           ; 02091498 023b80e2
	mov      r2, sb                   ; 0209149C 0920a0e1
	mov      r0, #0x58                ; 020914A0 5800a0e3
	bl       Sub_0208F448             ; 020914A4 e7f7ffeb
	mov      r0, r5                   ; 020914A8 0500a0e1
	bl       Sub_020AD3BC             ; 020914AC c26f00eb
	mov      r7, r0                   ; 020914B0 0070a0e1
	mov      r0, r5                   ; 020914B4 0500a0e1
	bl       Sub_020AEDA8             ; 020914B8 3a7600eb
	sub      r0, r7, r0               ; 020914BC 000047e0
	str      r8, [sp]                 ; 020914C0 00808de5
	ldr      r3, [r6]                 ; 020914C4 003096e5
	mov      r7, #1                   ; 020914C8 0170a0e3
	ldr      r3, [r3, #0x1c]          ; 020914CC 1c3093e5
	asr      r1, r0, #0x1f            ; 020914D0 c01fa0e1
	add      r3, r3, #0x354           ; 020914D4 d53f83e2
	mov      r2, r7                   ; 020914D8 0720a0e1
	add      r3, r3, #0x800           ; 020914DC 023b83e2
	bl       Sub_020A51B8             ; 020914E0 344f00eb
	ldr      r0, [r6]                 ; 020914E4 000096e5
	; ptr 0x02152924
	ldr      r1, [pc, #0x340]         ; 020914E8 40139fe5
	ldr      r2, [r0, #0x1c]          ; 020914EC 1c2090e5
	add      r0, r2, #0x2c4           ; 020914F0 b10f82e2
	add      r2, r2, #0x354           ; 020914F4 d52f82e2
	add      r0, r0, #0x800           ; 020914F8 020b80e2
	add      r2, r2, #0x800           ; 020914FC 022b82e2
	bl       Sprintf                  ; 02091500 a934feeb
	ldr      r3, [r6]                 ; 02091504 003096e5
	mov      r0, #0x80                ; 02091508 8000a0e3
	ldr      r3, [r3, #0x1c]          ; 0209150C 1c3093e5
	mov      r1, sl                   ; 02091510 0a10a0e1
	add      r3, r3, #0x2c4           ; 02091514 b13f83e2
	mov      r2, r8                   ; 02091518 0820a0e1
	add      r3, r3, #0x800           ; 0209151C 023b83e2
	bl       Sub_0208F448             ; 02091520 c8f7ffeb
	ldr      r1, [r6]                 ; 02091524 001096e5
	mov      r0, #0xd                 ; 02091528 0d00a0e3
	ldr      r1, [r1, #0x1c]          ; 0209152C 1c1091e5
	add      r1, r1, #0x2c4           ; 02091530 b11f81e2
	add      r1, r1, #0x800           ; 02091534 021b81e2
	bl       Sub_0208F584             ; 02091538 11f8ffeb
	ldr      r3, [r6]                 ; 0209153C 003096e5
	mov      r2, sb                   ; 02091540 0920a0e1
	ldr      r3, [r3, #0x1c]          ; 02091544 1c3093e5
	mov      r0, #0xa0                ; 02091548 a000a0e3
	add      r3, r3, #0x2c4           ; 0209154C b13f83e2
	mov      r1, sl                   ; 02091550 0a10a0e1
	add      r3, r3, #0x800           ; 02091554 023b83e2
	bl       Sub_0208F448             ; 02091558 baf7ffeb
	mov      r0, r5                   ; 0209155C 0500a0e1
	bl       Sub_020AD3BC             ; 02091560 956f00eb
	str      r8, [sp]                 ; 02091564 00808de5
	ldr      r3, [r6]                 ; 02091568 003096e5
	mov      r2, r7                   ; 0209156C 0720a0e1
	ldr      r3, [r3, #0x1c]          ; 02091570 1c3093e5
	asr      r1, r0, #0x1f            ; 02091574 c01fa0e1
	add      r3, r3, #0x354           ; 02091578 d53f83e2
	add      r3, r3, #0x800           ; 0209157C 023b83e2
	bl       Sub_020A51B8             ; 02091580 0c4f00eb
	ldr      r0, [r6]                 ; 02091584 000096e5
	; ptr 0x0215292C
	ldr      r1, [pc, #0x2a4]         ; 02091588 a4129fe5
	ldr      r2, [r0, #0x1c]          ; 0209158C 1c2090e5
	add      r0, r2, #0x2c4           ; 02091590 b10f82e2
	add      r2, r2, #0x354           ; 02091594 d52f82e2
	add      r0, r0, #0x800           ; 02091598 020b80e2
	add      r2, r2, #0x800           ; 0209159C 022b82e2
	bl       Sprintf                  ; 020915A0 8134feeb
	ldr      r3, [r6]                 ; 020915A4 003096e5
	mov      r1, sl                   ; 020915A8 0a10a0e1
	ldr      r3, [r3, #0x1c]          ; 020915AC 1c3093e5
	mov      r2, r8                   ; 020915B0 0820a0e1
	add      r3, r3, #0x2c4           ; 020915B4 b13f83e2
	mov      r0, #0xc8                ; 020915B8 c800a0e3
	add      r3, r3, #0x800           ; 020915BC 023b83e2
	bl       Sub_0208F448             ; 020915C0 a0f7ffeb
	b        .loc_02091674            ; 020915C4 2a0000ea
.loc_020915C8:
	cmp      sl, #1                   ; 020915C8 01005ae3
	bne      .loc_02091674            ; 020915CC 2800001a
	ldr      r1, [r6]                 ; 020915D0 001096e5
	mov      r0, #0xa                 ; 020915D4 0a00a0e3
	ldr      r1, [r1, #0x1c]          ; 020915D8 1c1091e5
	add      r1, r1, #0x2c4           ; 020915DC b11f81e2
	add      r1, r1, #0x800           ; 020915E0 021b81e2
	bl       Sub_0208F584             ; 020915E4 e6f7ffeb
	ldr      r0, [r6]                 ; 020915E8 000096e5
	mov      r5, #0x10                ; 020915EC 1050a0e3
	ldr      r0, [r0, #0x1c]          ; 020915F0 1c0090e5
	mov      r1, r5                   ; 020915F4 0510a0e1
	add      r0, r0, #0x2c4           ; 020915F8 b10f80e2
	add      r3, r0, #0x800           ; 020915FC 023b80e2
	mov      r0, #0x60                ; 02091600 6000a0e3
	mov      r2, sb                   ; 02091604 0920a0e1
	bl       Sub_0208F448             ; 02091608 8ef7ffeb
	str      r8, [sp]                 ; 0209160C 00808de5
	ldr      r0, [r6]                 ; 02091610 000096e5
	ldr      r2, [r4, #8]             ; 02091614 082094e5
	ldr      r1, [r0, #0x1c]          ; 02091618 1c1090e5
	lsr      r0, r2, #1               ; 0209161C a200a0e1
	add      r1, r1, #0x354           ; 02091620 d51f81e2
	add      r3, r1, #0x800           ; 02091624 023b81e2
	asr      r1, r0, #0x1f            ; 02091628 c01fa0e1
	mov      r2, #6                   ; 0209162C 0620a0e3
	bl       Sub_020A51B8             ; 02091630 e04e00eb
	ldr      r0, [r6]                 ; 02091634 000096e5
	; ptr 0x02152934
	ldr      r1, [pc, #0x1f8]         ; 02091638 f8119fe5
	ldr      r2, [r0, #0x1c]          ; 0209163C 1c2090e5
	add      r0, r2, #0x2c4           ; 02091640 b10f82e2
	add      r2, r2, #0x354           ; 02091644 d52f82e2
	add      r0, r0, #0x800           ; 02091648 020b80e2
	add      r2, r2, #0x800           ; 0209164C 022b82e2
	bl       Sprintf                  ; 02091650 5534feeb
	ldr      r3, [r6]                 ; 02091654 003096e5
	mov      r1, r5                   ; 02091658 0510a0e1
	ldr      r3, [r3, #0x1c]          ; 0209165C 1c3093e5
	mov      r2, r8                   ; 02091660 0820a0e1
	add      r3, r3, #0x2c4           ; 02091664 b13f83e2
	mov      r0, #0xa0                ; 02091668 a000a0e3
	add      r3, r3, #0x800           ; 0209166C 023b83e2
	bl       Sub_0208F448             ; 02091670 74f7ffeb
.loc_02091674:
	ldr      r0, [r4, #0xc]           ; 02091674 0c0094e5
	mov      r6, #0                   ; 02091678 0060a0e3
	ldrsh    r0, [r0, #0x10]          ; 0209167C f001d0e1
	ldr      r5, [pc, #0x19c]         ; 02091680 9c519fe5
	bl       SpeciesGetInfo           ; 02091684 536c00eb
	ldr      r1, [r4, #0xc]           ; 02091688 0c1094e5
	ldrsh    r1, [r1]                 ; 0209168C f010d1e1
	cmp      r1, #0                   ; 02091690 000051e3
	blt      Sub_020916C8             ; 02091694 0b0000ba
	cmp      r0, #0                   ; 02091698 000050e3
	beq      .loc_020916D0            ; 0209169C 0b00000a
	ldr      r0, [r0, #4]             ; 020916A0 040090e5
	ldrsh    r0, [r0]                 ; 020916A4 f000d0e1
	str      r0, [sp, #0x2c]          ; 020916A8 2c008de5
	ldr      r0, [r4, #0xc]           ; 020916AC 0c0094e5
	ldrsb    r0, [r0, #0x12]          ; 020916B0 d201d0e1
	strh     r0, [sp, #0x54]          ; 020916B4 b405cde1
	ldr      r0, [r4, #0xc]           ; 020916B8 0c0094e5
	ldrsb    r0, [r0, #0x13]          ; 020916BC d301d0e1
	strh     r0, [sp, #0x56]          ; 020916C0 b605cde1
	b        .loc_020916D0            ; 020916C4 010000ea


Sub_020916C8::
; General logic (not yet identified)
; arm at 0x020916C8, 0x178 bytes
; calls: Sub_0208F584, Sub_0208F448, Sub_020A51B8, Sub_0208F194, Sub_0208F32C, MsgFreeSlot_021065F0
; called from 1 known site(s)
	.arm
	mvn      r0, #0                   ; 020916C8 0000e0e3
	str      r0, [sp, #0x2c]          ; 020916CC 2c008de5
.loc_020916D0:
	ldr      r1, [r5]                 ; 020916D0 001095e5
	mov      r0, #0x11                ; 020916D4 1100a0e3
	ldr      r1, [r1, #0x1c]          ; 020916D8 1c1091e5
	add      r1, r1, #0x2c4           ; 020916DC b11f81e2
	add      r1, r1, #0x800           ; 020916E0 021b81e2
	bl       Sub_0208F584             ; 020916E4 a6f7ffeb
	ldr      r0, [r5]                 ; 020916E8 000095e5
	mov      r7, #0x50                ; 020916EC 5070a0e3
	ldr      r0, [r0, #0x1c]          ; 020916F0 1c0090e5
	mov      r1, r7                   ; 020916F4 0710a0e1
	add      r0, r0, #0x2c4           ; 020916F8 b10f80e2
	add      r3, r0, #0x800           ; 020916FC 023b80e2
	mov      r0, #0x48                ; 02091700 4800a0e3
	mov      r2, #2                   ; 02091704 0220a0e3
	bl       Sub_0208F448             ; 02091708 4ef7ffeb
	ldr      r0, [r4, #0xc]           ; 0209170C 0c0094e5
	ldrsh    r0, [r0, #0xe]           ; 02091710 fe00d0e1
	cmp      r0, #0                   ; 02091714 000050e3
	bgt      .loc_02091730            ; 02091718 040000ca
	; ptr 0x0215293C
	ldr      r3, [pc, #0x118]         ; 0209171C 18319fe5
	mov      r1, r7                   ; 02091720 0710a0e1
	mov      r0, #0x88                ; 02091724 8800a0e3
	mov      r2, #0                   ; 02091728 0020a0e3
	b        .loc_0209176C            ; 0209172C 0e0000ea
.loc_02091730:
	str      r6, [sp]                 ; 02091730 00608de5
	ldr      r2, [r5]                 ; 02091734 002095e5
	asr      r1, r0, #0x1f            ; 02091738 c01fa0e1
	ldr      r3, [r2, #0x1c]          ; 0209173C 1c3092e5
	mov      r2, #4                   ; 02091740 0420a0e3
	add      r3, r3, #0x2c4           ; 02091744 b13f83e2
	add      r3, r3, #0x800           ; 02091748 023b83e2
	bl       Sub_020A51B8             ; 0209174C 994e00eb
	ldr      r0, [r5]                 ; 02091750 000095e5
	mov      r1, r7                   ; 02091754 0710a0e1
	ldr      r0, [r0, #0x1c]          ; 02091758 1c0090e5
	mov      r2, r6                   ; 0209175C 0620a0e1
	add      r0, r0, #0x2c4           ; 02091760 b10f80e2
	add      r3, r0, #0x800           ; 02091764 023b80e2
	mov      r0, #0x88                ; 02091768 8800a0e3
.loc_0209176C:
	bl       Sub_0208F448             ; 0209176C 35f7ffeb
	ldr      r1, [r4, #0xc]           ; 02091770 0c1094e5
	ldrsh    r0, [r1]                 ; 02091774 f000d1e1
	cmp      r0, #0                   ; 02091778 000050e3
	mvnlt    r0, #0                   ; 0209177C 0000e0b3
	strlt    r0, [sp, #0x30]          ; 02091780 30008db5
	.thumb
	movs     r7, r0                   ; 02091784 0700
	rev      r0, r0                   ; 02091786 00ba
	movs     r0, r0                   ; 02091788 0000
	b        .loc_02091E2E            ; 0209178A 50e3
	.word    0xE1D100F2          ; 0209178C
	.word    0x1A000001          ; 02091790
	.word    0xEB01F9A9          ; 02091794
	.word    0xEA000000          ; 02091798
	.word    0xEB01F998          ; 0209179C
	.word    0xE5900008          ; 020917A0
	.word    0xE58D0030          ; 020917A4
	.word    0xE5950000          ; 020917A8
	.word    0xE3A01071          ; 020917AC
	.word    0xE590001C          ; 020917B0
	.word    0xE5801014          ; 020917B4
	.word    0xE594000C          ; 020917B8
	.word    0xE1D000F0          ; 020917BC
	.word    0xE3500000          ; 020917C0
	.word    0x15950000          ; 020917C4
	.word    0x1590101C          ; 020917C8
	.word    0x15910014          ; 020917CC
	.word    0x13800A01          ; 020917D0
	.word    0x15810014          ; 020917D4
	.arm
.loc_020917D8:
	ldr      r4, [pc, #0x44]          ; 020917D8 44409fe5
	ldr      r0, [r4]                 ; 020917DC 000094e5
	ldr      r1, [r0, #0x1c]          ; 020917E0 1c1090e5
	ldr      r0, [r1, #0x14]          ; 020917E4 140091e5
	orr      r0, r0, #0x2000          ; 020917E8 020a80e3
	str      r0, [r1, #0x14]          ; 020917EC 140081e5
	ldr      r0, [r4]                 ; 020917F0 000094e5
	ldrsh    r0, [r0, #0x20]          ; 020917F4 f002d0e1
	cmp      r0, #0                   ; 020917F8 000050e3
	add      r0, sp, #4               ; 020917FC 04008de2
	bne      .loc_0209180C            ; 02091800 0100001a
	bl       Sub_0208F194             ; 02091804 62f6ffeb
	b        .loc_02091810            ; 02091808 000000ea
.loc_0209180C:
	bl       Sub_0208F32C             ; 0209180C c6f6ffeb
.loc_02091810:
	ldr      r0, [r4]                 ; 02091810 000094e5
	ldr      r0, [r0, #0x24]          ; 02091814 240090e5
	bl       MsgFreeSlot_021065F0     ; 02091818 74d301eb
	add      sp, sp, #0x7c            ; 0209181C 7cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02091820 f887bde8
	.word    0x02232738          ; 02091824
	.word    0x02152920          ; 02091828
	.word    0x0223273C          ; 0209182C
	.word    0x02152924          ; 02091830
	.word    0x0215292C          ; 02091834
	.word    0x02152934          ; 02091838
	.word    0x0215293C          ; 0209183C


Sub_02091840::
; General logic (not yet identified)
; arm at 0x02091840, 0x94 bytes
; calls: Sub_0210CE1C, Sub_0210CD64, Sub_020AC8E4, Sub_020AD5A4, Sub_020918D4
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02091840 f04f2de9
	sub      sp, sp, #0x7c            ; 02091844 7cd04de2
	ldr      sl, [pc, #0x4a4]         ; 02091848 a4a49fe5
	movs     sb, r0                   ; 0209184C 0090b0e1
	mov      r8, r1                   ; 02091850 0180a0e1
	mov      fp, #0                   ; 02091854 00b0a0e3
	addmi    sp, sp, #0x7c            ; 02091858 7cd08d42
	popmi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0209185C f08fbd48
	mov      r6, #2                   ; 02091860 0260a0e3
	bl       Sub_0210CE1C             ; 02091864 6ced01eb
	cmp      r0, #0                   ; 02091868 000050e3
	beq      .loc_020918B8            ; 0209186C 1100000a
	mov      r0, sb                   ; 02091870 0900a0e1
	mov      r6, fp                   ; 02091874 0b60a0e1
	bl       Sub_0210CD64             ; 02091878 39ed01eb
	mov      r4, r0                   ; 0209187C 0040a0e1
	bl       Sub_020AC8E4             ; 02091880 176c00eb
	cmp      r0, #0                   ; 02091884 000050e3
	beq      .loc_020918B8            ; 02091888 0a00000a
	ldrsb    r1, [r0]                 ; 0209188C d010d0e1
	cmp      r1, #4                   ; 02091890 040051e3
	bne      .loc_020918B8            ; 02091894 0700001a
	ldr      r0, [r0, #0xc]           ; 02091898 0c0090e5
	ldrsh    r0, [r0]                 ; 0209189C f000d0e1
	cmp      r0, #0                   ; 020918A0 000050e3
	beq      .loc_020918B8            ; 020918A4 0300000a
	mov      r0, r4                   ; 020918A8 0400a0e1
	bl       Sub_020AD5A4             ; 020918AC 3c6f00eb
	cmp      r0, #0                   ; 020918B0 000050e3
	moveq    r6, #1                   ; 020918B4 0160a003
.loc_020918B8:
	ldr      r0, [pc, #0x438]         ; 020918B8 38049fe5
	mov      r5, #0                   ; 020918BC 0050a0e3
	cmp      sb, r0                   ; 020918C0 000059e1
	blt      Sub_020918D4             ; 020918C4 020000ba
	add      r0, r0, #0xfc            ; 020918C8 fc0080e2
	cmp      sb, r0                   ; 020918CC 000059e1
	movle    r5, #1                   ; 020918D0 0150a0d3


Sub_020918D4::
; General logic (not yet identified)
; arm at 0x020918D4, 0x1D4 bytes
; calls: MiCpuFill8, Sub_0208F35C, Sub_020AC8E4, MsgSetupPack4, Sub_0208F584, Sub_0208F448, MsgGetStringBank7, Format_0210659C ...
; called from 1 known site(s)
	.arm
	add      r0, sp, #4               ; 020918D4 04008de2
	mov      r1, fp                   ; 020918D8 0b10a0e1
	mov      r2, #0x78                ; 020918DC 7820a0e3
	bl       MiCpuFill8               ; 020918E0 a8d9fdeb
	bl       Sub_0208F35C             ; 020918E4 9cf6ffeb
	mov      r0, sb                   ; 020918E8 0900a0e1
	bl       Sub_020AC8E4             ; 020918EC fc6b00eb
	ldr      r1, [sl]                 ; 020918F0 00109ae5
	mov      r7, r0                   ; 020918F4 0070a0e1
	ldr      r0, [r1, #0x24]          ; 020918F8 240091e5
	mov      r1, fp                   ; 020918FC 0b10a0e1
	bl       MsgSetupPack4            ; 02091900 13d301eb
	cmp      r8, #1                   ; 02091904 010058e3
	bgt      .loc_02091918            ; 02091908 020000ca
	ldr      r1, [sl]                 ; 0209190C 00109ae5
	mov      r0, #0x2a                ; 02091910 2a00a0e3
	b        .loc_02091928            ; 02091914 030000ea
.loc_02091918:
	cmp      r8, #3                   ; 02091918 030058e3
	bne      .loc_02091934            ; 0209191C 0400001a
	ldr      r1, [sl]                 ; 02091920 00109ae5
	mov      r0, #0x3c                ; 02091924 3c00a0e3
.loc_02091928:
	ldr      r1, [r1, #0x1c]          ; 02091928 1c1091e5
	add      r1, r1, #0x98            ; 0209192C 981081e2
	bl       Sub_0208F584             ; 02091930 13f7ffeb
.loc_02091934:
	ldr      r1, [sl]                 ; 02091934 00109ae5
	mov      r0, #0x14                ; 02091938 1400a0e3
	ldr      r1, [r1, #0x1c]          ; 0209193C 1c1091e5
	add      r1, r1, #0x2c4           ; 02091940 b11f81e2
	add      r1, r1, #0x800           ; 02091944 021b81e2
	bl       Sub_0208F584             ; 02091948 0df7ffeb
	ldr      r0, [sl]                 ; 0209194C 00009ae5
	mov      r4, #0x30                ; 02091950 3040a0e3
	ldr      r0, [r0, #0x1c]          ; 02091954 1c0090e5
	mov      r2, #2                   ; 02091958 0220a0e3
	add      r1, r0, #0x2c4           ; 0209195C b11f80e2
	add      r3, r1, #0x800           ; 02091960 023b81e2
	mov      r0, fp                   ; 02091964 0b00a0e1
	mov      r1, r4                   ; 02091968 0410a0e1
	bl       Sub_0208F448             ; 0209196C b5f6ffeb
	cmp      r6, #0                   ; 02091970 000056e3
	bne      .loc_020919F8            ; 02091974 1f00001a
	mov      r0, sb                   ; 02091978 0900a0e1
	bl       Sub_020AC8E4             ; 0209197C d86b00eb
	ldrsh    r0, [r0, #4]             ; 02091980 f400d0e1
	bl       MsgGetStringBank7        ; 02091984 bad201eb
	mov      r3, r0                   ; 02091988 0030a0e1
	mov      r0, #0x10                ; 0209198C 1000a0e3
	mov      r1, fp                   ; 02091990 0b10a0e1
	mov      r2, fp                   ; 02091994 0b20a0e1
	bl       Sub_0208F448             ; 02091998 aaf6ffeb
	mov      r0, sb                   ; 0209199C 0900a0e1
	bl       Sub_020AC8E4             ; 020919A0 cf6b00eb
	ldr      r1, [sl]                 ; 020919A4 00109ae5
	mov      r2, r0                   ; 020919A8 0020a0e1
	ldr      r0, [r1, #0x24]          ; 020919AC 240091e5
	ldrsh    r1, [r2, #6]             ; 020919B0 f610d2e1
	bl       Format_0210659C          ; 020919B4 f8d201eb
	mov      r3, r0                   ; 020919B8 0030a0e1
	mov      r0, fp                   ; 020919BC 0b00a0e1
	mov      r1, #0x40                ; 020919C0 4010a0e3
	mov      r2, fp                   ; 020919C4 0b20a0e1
	bl       Sub_0208F4E4             ; 020919C8 c5f6ffeb
	mov      r0, sb                   ; 020919CC 0900a0e1
	bl       Sub_0210CE64             ; 020919D0 23ed01eb
	cmp      r0, #0                   ; 020919D4 000050e3
	blt      Sub_02091AA8             ; 020919D8 320000ba
	bl       Sub_020CF544             ; 020919DC d8f600eb
	ldrsh    r0, [r0, #4]             ; 020919E0 f400d0e1
	bl       MsgGetStringBank7        ; 020919E4 a2d201eb
	mov      r1, r4                   ; 020919E8 0410a0e1
	mov      r2, fp                   ; 020919EC 0b20a0e1
	mov      r3, r0                   ; 020919F0 0030a0e1
	b        .loc_02091AA0            ; 020919F4 290000ea
.loc_020919F8:
	cmp      r6, #1                   ; 020919F8 010056e3
	bne      .loc_02091A68            ; 020919FC 1900001a
	mov      r0, sb                   ; 02091A00 0900a0e1
	bl       Sub_020AC8E4             ; 02091A04 b66b00eb
	ldrsh    r0, [r0, #4]             ; 02091A08 f400d0e1
	bl       MsgGetStringBank7        ; 02091A0C 98d201eb
	mov      r3, r0                   ; 02091A10 0030a0e1
	mov      r0, #0x10                ; 02091A14 1000a0e3
	mov      r1, fp                   ; 02091A18 0b10a0e1
	mov      r2, fp                   ; 02091A1C 0b20a0e1
	bl       Sub_0208F448             ; 02091A20 88f6ffeb
	mov      r0, sb                   ; 02091A24 0900a0e1
	bl       Sub_020AC8E4             ; 02091A28 ad6b00eb
	ldr      r1, [sl]                 ; 02091A2C 00109ae5
	mov      r2, r0                   ; 02091A30 0020a0e1
	ldr      r0, [r1, #0x24]          ; 02091A34 240091e5
	ldrsh    r1, [r2, #6]             ; 02091A38 f610d2e1
	bl       Format_0210659C          ; 02091A3C d6d201eb
	mov      r3, r0                   ; 02091A40 0030a0e1
	mov      r0, fp                   ; 02091A44 0b00a0e1
	mov      r1, #0x40                ; 02091A48 4010a0e3
	mov      r2, fp                   ; 02091A4C 0b20a0e1
	bl       Sub_0208F4E4             ; 02091A50 a3f6ffeb
	mov      r1, r4                   ; 02091A54 0410a0e1
	mov      r2, fp                   ; 02091A58 0b20a0e1
	mov      r0, #0x68                ; 02091A5C 6800a0e3
	; ptr 0x02152894
	ldr      r3, [pc, #0x294]         ; 02091A60 94329fe5
	b        .loc_02091AA4            ; 02091A64 0e0000ea
.loc_02091A68:
	; ptr 0x02152894
	ldr      sl, [pc, #0x28c]         ; 02091A68 8ca29fe5
	mov      r1, fp                   ; 02091A6C 0b10a0e1
	mov      r2, fp                   ; 02091A70 0b20a0e1
	mov      r3, sl                   ; 02091A74 0a30a0e1
	mov      r0, #0x10                ; 02091A78 1000a0e3
	bl       Sub_0208F448             ; 02091A7C 71f6ffeb
	; ptr 0x021528B6
	ldr      r3, [pc, #0x278]         ; 02091A80 78329fe5
	mov      r0, fp                   ; 02091A84 0b00a0e1
	mov      r1, #0x40                ; 02091A88 4010a0e3
	mov      r2, fp                   ; 02091A8C 0b20a0e1
	bl       Sub_0208F4E4             ; 02091A90 93f6ffeb
	mov      r1, r4                   ; 02091A94 0410a0e1
	mov      r2, fp                   ; 02091A98 0b20a0e1
	mov      r3, sl                   ; 02091A9C 0a30a0e1
.loc_02091AA0:
	mov      r0, #0x68                ; 02091AA0 6800a0e3
.loc_02091AA4:
	bl       Sub_0208F448             ; 02091AA4 67f6ffeb


Sub_02091AA8::
; General logic (not yet identified)
; arm at 0x02091AA8, 0x264 bytes
; calls: Sub_0210CF30, Sub_0208F584, Sub_0208F448, Sub_020A51B8, Sprintf, Sub_0210CD64, Sub_020AD508, Sub_0208F194 ...
; called from 1 known site(s)
	.arm
	cmp      r6, #2                   ; 02091AA8 020056e3
	mov      r4, #0                   ; 02091AAC 0040a0e3
	ldr      sl, [pc, #0x23c]         ; 02091AB0 3ca29fe5
	bge      .loc_02091AD8            ; 02091AB4 070000aa
	mov      r0, sb                   ; 02091AB8 0900a0e1
	bl       Sub_0210CF30             ; 02091ABC 1bed01eb
	strb     r0, [sp, #0x60]          ; 02091AC0 6000cde5
	ldrsb    r0, [sp, #0x60]          ; 02091AC4 d006dde1
	cmp      r0, #0                   ; 02091AC8 000050e3
	movlt    r0, #9                   ; 02091ACC 0900a0b3
	strblt   r0, [sp, #0x60]          ; 02091AD0 6000cdb5
	.thumb
	movs     r1, r0                   ; 02091AD4 0100
	and.w    r0, r0, r4, asr #32      ; 02091AD6 00ea2400
	b        .loc_0209221E            ; 02091ADA a0e3
	.arm
	strb     r0, [sp, #0x60]          ; 02091ADC 6000cde5
	cmp      r8, #1                   ; 02091AE0 010058e3
	bne      .loc_02091B8C            ; 02091AE4 2800001a
	ldr      r1, [sl]                 ; 02091AE8 00109ae5
	mov      r0, #0xa                 ; 02091AEC 0a00a0e3
	ldr      r1, [r1, #0x1c]          ; 02091AF0 1c1091e5
	add      r1, r1, #0x2c4           ; 02091AF4 b11f81e2
	add      r1, r1, #0x800           ; 02091AF8 021b81e2
	bl       Sub_0208F584             ; 02091AFC a0f6ffeb
	ldr      r0, [sl]                 ; 02091B00 00009ae5
	mov      r8, #0x10                ; 02091B04 1080a0e3
	ldr      r0, [r0, #0x1c]          ; 02091B08 1c0090e5
	mov      r1, r8                   ; 02091B0C 0810a0e1
	add      r0, r0, #0x2c4           ; 02091B10 b10f80e2
	add      r3, r0, #0x800           ; 02091B14 023b80e2
	mov      r0, #0x60                ; 02091B18 6000a0e3
	mov      r2, #2                   ; 02091B1C 0220a0e3
	bl       Sub_0208F448             ; 02091B20 48f6ffeb
	str      r4, [sp]                 ; 02091B24 00408de5
	ldr      r3, [sl]                 ; 02091B28 00309ae5
	ldr      r0, [r7, #8]             ; 02091B2C 080097e5
	ldr      r3, [r3, #0x1c]          ; 02091B30 1c3093e5
	lsr      r0, r0, #1               ; 02091B34 a000a0e1
	add      r3, r3, #0x354           ; 02091B38 d53f83e2
	mov      r2, #6                   ; 02091B3C 0620a0e3
	asr      r1, r0, #0x1f            ; 02091B40 c01fa0e1
	add      r3, r3, #0x800           ; 02091B44 023b83e2
	bl       Sub_020A51B8             ; 02091B48 9a4d00eb
	ldr      r0, [sl]                 ; 02091B4C 00009ae5
	; ptr 0x02152948
	ldr      r1, [pc, #0x1ac]         ; 02091B50 ac119fe5
	ldr      r2, [r0, #0x1c]          ; 02091B54 1c2090e5
	add      r0, r2, #0x2c4           ; 02091B58 b10f82e2
	add      r2, r2, #0x354           ; 02091B5C d52f82e2
	add      r0, r0, #0x800           ; 02091B60 020b80e2
	add      r2, r2, #0x800           ; 02091B64 022b82e2
	bl       Sprintf                  ; 02091B68 0f33feeb
	ldr      r3, [sl]                 ; 02091B6C 00309ae5
	mov      r1, r8                   ; 02091B70 0810a0e1
	ldr      r3, [r3, #0x1c]          ; 02091B74 1c3093e5
	mov      r2, r4                   ; 02091B78 0420a0e1
	add      r3, r3, #0x2c4           ; 02091B7C b13f83e2
	mov      r0, #0xa0                ; 02091B80 a000a0e3
	add      r3, r3, #0x800           ; 02091B84 023b83e2
	bl       Sub_0208F448             ; 02091B88 2ef6ffeb
.loc_02091B8C:
	ldrsb    r1, [r7, #2]             ; 02091B8C d210d7e1
	mov      r0, #0x12                ; 02091B90 1200a0e3
	strb     r1, [sp, #0x5d]          ; 02091B94 5d10cde5
	ldr      r1, [sl]                 ; 02091B98 00109ae5
	ldr      r1, [r1, #0x1c]          ; 02091B9C 1c1091e5
	add      r1, r1, #0x2c4           ; 02091BA0 b11f81e2
	add      r1, r1, #0x800           ; 02091BA4 021b81e2
	bl       Sub_0208F584             ; 02091BA8 75f6ffeb
	ldr      r0, [sl]                 ; 02091BAC 00009ae5
	mov      r7, #0x20                ; 02091BB0 2070a0e3
	ldr      r0, [r0, #0x1c]          ; 02091BB4 1c0090e5
	mov      r1, r7                   ; 02091BB8 0710a0e1
	add      r2, r0, #0x2c4           ; 02091BBC b12f80e2
	add      r3, r2, #0x800           ; 02091BC0 023b82e2
	mov      r0, r4                   ; 02091BC4 0400a0e1
	mov      r2, #2                   ; 02091BC8 0220a0e3
	bl       Sub_0208F448             ; 02091BCC 1df6ffeb
	cmp      r6, #2                   ; 02091BD0 020056e3
	bne      .loc_02091BEC            ; 02091BD4 0400001a
	; ptr 0x02152950
	ldr      r3, [pc, #0x128]         ; 02091BD8 28319fe5
	mov      r1, r7                   ; 02091BDC 0710a0e1
	mov      r2, r4                   ; 02091BE0 0420a0e1
	mov      r0, #0x68                ; 02091BE4 6800a0e3
	b        .loc_02091C44            ; 02091BE8 150000ea
.loc_02091BEC:
	cmp      r5, #0                   ; 02091BEC 000055e3
	ldr      r5, [pc, #0xfc]          ; 02091BF0 fc509fe5
	mov      r0, sb                   ; 02091BF4 0900a0e1
	beq      .loc_02091C00            ; 02091BF8 0000000a
	b        .loc_02091C04            ; 02091BFC 000000ea
.loc_02091C00:
	bl       Sub_0210CD64             ; 02091C00 57ec01eb
.loc_02091C04:
	bl       Sub_020AD508             ; 02091C04 3f6e00eb
	str      r4, [sp]                 ; 02091C08 00408de5
	ldr      r2, [sl]                 ; 02091C0C 00209ae5
	asr      r1, r0, #0x1f            ; 02091C10 c01fa0e1
	ldr      r3, [r2, #0x1c]          ; 02091C14 1c3092e5
	mov      r2, #3                   ; 02091C18 0320a0e3
	add      r3, r3, #0x2c4           ; 02091C1C b13f83e2
	add      r3, r3, #0x800           ; 02091C20 023b83e2
	bl       Sub_020A51B8             ; 02091C24 634d00eb
	ldr      r1, [r5]                 ; 02091C28 001095e5
	mov      r0, #0x68                ; 02091C2C 6800a0e3
	ldr      r2, [r1, #0x1c]          ; 02091C30 1c2091e5
	mov      r1, #0x20                ; 02091C34 2010a0e3
	add      r2, r2, #0x2c4           ; 02091C38 b12f82e2
	add      r3, r2, #0x800           ; 02091C3C 023b82e2
	mov      r2, #0                   ; 02091C40 0020a0e3
.loc_02091C44:
	bl       Sub_0208F448             ; 02091C44 fff5ffeb
	ldr      r4, [pc, #0xa4]          ; 02091C48 a4409fe5
	mov      r0, #0x13                ; 02091C4C 1300a0e3
	ldr      r1, [r4]                 ; 02091C50 001094e5
	ldr      r1, [r1, #0x1c]          ; 02091C54 1c1091e5
	add      r1, r1, #0x2c4           ; 02091C58 b11f81e2
	add      r1, r1, #0x800           ; 02091C5C 021b81e2
	bl       Sub_0208F584             ; 02091C60 47f6ffeb
	ldr      r1, [r4]                 ; 02091C64 001094e5
	mov      r0, #0x80                ; 02091C68 8000a0e3
	ldr      r2, [r1, #0x1c]          ; 02091C6C 1c2091e5
	mov      r1, #0x20                ; 02091C70 2010a0e3
	add      r2, r2, #0x2c4           ; 02091C74 b12f82e2
	add      r3, r2, #0x800           ; 02091C78 023b82e2
	mov      r2, #0                   ; 02091C7C 0020a0e3
	bl       Sub_0208F448             ; 02091C80 f0f5ffeb
	ldr      r0, [r4]                 ; 02091C84 000094e5
	mov      r1, #0x12                ; 02091C88 1210a0e3
	ldr      r0, [r0, #0x1c]          ; 02091C8C 1c0090e5
	cmp      r6, #2                   ; 02091C90 020056e3
	str      r1, [r0, #0x14]          ; 02091C94 141080e5
	ldreq    r0, [r4]                 ; 02091C98 00009405
	ldreq    r1, [r0, #0x1c]          ; 02091C9C 1c109005
	ldreq    r0, [r1, #0x14]          ; 02091CA0 14009105
	orreq    r0, r0, #0x800           ; 02091CA4 020b8003
	streq    r0, [r1, #0x14]          ; 02091CA8 14008105
	ldr      r0, [r4]                 ; 02091CAC 000094e5
	ldr      r1, [r0, #0x1c]          ; 02091CB0 1c1090e5
	ldr      r0, [r1, #0x14]          ; 02091CB4 140091e5
	orr      r0, r0, #0x2000          ; 02091CB8 020a80e3
	str      r0, [r1, #0x14]          ; 02091CBC 140081e5
	ldr      r0, [r4]                 ; 02091CC0 000094e5
	ldrsh    r0, [r0, #0x20]          ; 02091CC4 f002d0e1
	cmp      r0, #0                   ; 02091CC8 000050e3
	add      r0, sp, #4               ; 02091CCC 04008de2
	bne      .loc_02091CDC            ; 02091CD0 0100001a
	bl       Sub_0208F194             ; 02091CD4 2ef5ffeb
	b        .loc_02091CE0            ; 02091CD8 000000ea
.loc_02091CDC:
	bl       Sub_0208F32C             ; 02091CDC 92f5ffeb
.loc_02091CE0:
	ldr      r0, [r4]                 ; 02091CE0 000094e5
	ldr      r0, [r0, #0x24]          ; 02091CE4 240090e5
	bl       MsgFreeSlot_021065F0     ; 02091CE8 40d201eb
	add      sp, sp, #0x7c            ; 02091CEC 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02091CF0 f08fbde8
	.word    0x02232738          ; 02091CF4
	.word    0x0000011E          ; 02091CF8
	.word    0x02152894          ; 02091CFC
	.word    0x021528B6          ; 02091D00
	.word    0x02152948          ; 02091D04
	.word    0x02152950          ; 02091D08


Sub_02091D0C::
; General logic (not yet identified)
; arm at 0x02091D0C, 0x60 bytes
; calls: MiCpuFill8, Sub_0208F35C, Sub_020AC8E4, Sub_02091D6C, Format_02091D70
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 02091D0C f8472de9
	sub      sp, sp, #0x7c            ; 02091D10 7cd04de2
	ldr      r8, [pc, #0x39c]         ; 02091D14 9c839fe5
	movs     r7, r0                   ; 02091D18 0070b0e1
	mov      r6, r1                   ; 02091D1C 0160a0e1
	mov      sl, #0                   ; 02091D20 00a0a0e3
	addmi    sp, sp, #0x7c            ; 02091D24 7cd08d42
	popmi    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02091D28 f887bd48
	mov      r4, #0x78                ; 02091D2C 7840a0e3
	add      r0, sp, #4               ; 02091D30 04008de2
	mov      r2, r4                   ; 02091D34 0420a0e1
	mov      r1, sl                   ; 02091D38 0a10a0e1
	bl       MiCpuFill8               ; 02091D3C 91d8fdeb
	bl       Sub_0208F35C             ; 02091D40 85f5ffeb
	mov      r0, r7                   ; 02091D44 0700a0e1
	bl       Sub_020AC8E4             ; 02091D48 e56a00eb
	add      r1, r4, #0xa6            ; 02091D4C a61084e2
	mov      r4, r0                   ; 02091D50 0040a0e1
	cmp      r7, r1                   ; 02091D54 010057e1
	blt      Sub_02091D6C             ; 02091D58 030000ba
	ldr      r0, [pc, #0x358]         ; 02091D5C 58039fe5
	cmp      r7, r0                   ; 02091D60 000057e1
	movle    r5, #1                   ; 02091D64 0150a0d3
	ble      Format_02091D70          ; 02091D68 000000da


Sub_02091D6C::
; General logic (not yet identified)
; arm at 0x02091D6C, 0x4 bytes
; called from 1 known site(s)
	.arm
	mov      r5, #0                   ; 02091D6C 0050a0e3


Format_02091D70::
; General logic (not yet identified)
; arm at 0x02091D70, 0xC0 bytes, class: format
; calls: MsgSetupPack4, Sub_0208F584
; called from 1 known site(s)
	.arm
	ldr      r0, [r8]                 ; 02091D70 000098e5
	mov      r1, #0                   ; 02091D74 0010a0e3
	ldr      r0, [r0, #0x24]          ; 02091D78 240090e5
	bl       MsgSetupPack4            ; 02091D7C f4d101eb
	cmp      r5, #0                   ; 02091D80 000055e3
	ldr      r1, [r8]                 ; 02091D84 001098e5
	beq      .loc_02091D94            ; 02091D88 0100000a
	mov      r0, #0x30                ; 02091D8C 3000a0e3
	b        .loc_02091D98            ; 02091D90 000000ea
.loc_02091D94:
	mov      r0, #0x2a                ; 02091D94 2a00a0e3
.loc_02091D98:
	ldr      r1, [r1, #0x1c]          ; 02091D98 1c1091e5
	add      r1, r1, #0x98            ; 02091D9C 981081e2
	bl       Sub_0208F584             ; 02091DA0 f7f5ffeb
	ldr      r1, [r8]                 ; 02091DA4 001098e5
	mov      r0, #0x14                ; 02091DA8 1400a0e3
	ldr      r1, [r1, #0x1c]          ; 02091DAC 1c1091e5
	.thumb
.loc_02091DB0:
	subs     r1, r6, #6               ; 02091DB0 b11f
	b        .loc_020922B8            ; 02091DB2 81e2
	.word    0xE2811B02          ; 02091DB4
	.word    0xEBFFF5F1          ; 02091DB8
	.word    0xE5980000          ; 02091DBC
	.word    0xE3A09030          ; 02091DC0
	.word    0xE590001C          ; 02091DC4
	.word    0xE1A01009          ; 02091DC8
	.word    0xE2802FB1          ; 02091DCC
	.word    0xE2823B02          ; 02091DD0
	.word    0xE1A0000A          ; 02091DD4
	.word    0xE3A02002          ; 02091DD8
	.word    0xEBFFF599          ; 02091DDC
	.word    0xE3560000          ; 02091DE0
	.word    0x1A00001F          ; 02091DE4
	.word    0xE1A00007          ; 02091DE8
	.word    0xEB006ABC          ; 02091DEC
	.word    0xE1D000F4          ; 02091DF0
	.word    0xEB01D19E          ; 02091DF4
	.word    0xE1A03000          ; 02091DF8
	.word    0xE3A00010          ; 02091DFC
	.word    0xE1A0100A          ; 02091E00
	.word    0xE1A0200A          ; 02091E04
	.word    0xEBFFF58E          ; 02091E08
	.word    0xE1A00007          ; 02091E0C
	.word    0xEB006AB3          ; 02091E10
	.word    0xE5981000          ; 02091E14
	.word    0xE1A02000          ; 02091E18
	.word    0xE5910024          ; 02091E1C
	.word    0xE1D210F6          ; 02091E20
	.word    0xEB01D1DC          ; 02091E24
	.word    0xE1A03000          ; 02091E28
	.hword   0x000A              ; 02091E2C
.loc_02091E2E:
	b        .loc_02092172            ; 02091E2E a0e1

