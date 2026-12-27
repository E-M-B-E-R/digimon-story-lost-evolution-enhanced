; display/display_0224D718.s  0x0224D718-0x022542A8  (display)
; Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. Categories are heuristic.

	.text


Display_0224D718::
; General logic (not yet identified)
; arm at 0x0224D718, 0x1C bytes, class: display
; calls: UiJb4Error_0224D734, Display_0224D7B4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224D718 08402de9
	bl       UiJb4Error_0224D734      ; 0224D71C 040000eb
	bl       Display_0224D7B4         ; 0224D720 230000eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224D724 04009fe5
	bl       Thunk_02246874           ; 0224D728 51e4ffeb
	pop      {r3, pc}                 ; 0224D72C 0880bde8
	; func pointer -> Display_0224DAEC
	.word    0x0224DAEC          ; 0224D730


UiJb4Error_0224D734::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/jb4Error.nsc.l"
; arm at 0x0224D734, 0x80 bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0224D734 08402de9
	; string "char/jb4Error.nsc.l"
	ldr      r0, [pc, #0x64]          ; 0224D738 64009fe5
	; func pointer
	ldr      r1, [pc, #0x64]          ; 0224D73C 64109fe5
	bl       UiSub_02242C24           ; 0224D740 37d5ffeb
	; HW: Engine B display regs
	ldr      r3, [pc, #0x60]          ; 0224D744 60309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x60]          ; 0224D748 60109fe5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 0224D74C b000d3e1
	sub      r2, r3, #0x1000          ; 0224D750 012a43e2
	bic      r0, r0, #3               ; 0224D754 0300c0e3
	orr      r0, r0, #3               ; 0224D758 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 0224D75C b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 0224D760 b200d3e1
	bic      r0, r0, #3               ; 0224D764 0300c0e3
	orr      r0, r0, #3               ; 0224D768 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 0224D76C b200c3e1
	ldrh     r0, [r2]                 ; 0224D770 b000d2e1
	bic      r0, r0, #3               ; 0224D774 0300c0e3
	orr      r0, r0, #3               ; 0224D778 030080e3
	strh     r0, [r2]                 ; 0224D77C b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 0224D780 b000d1e1
	bic      r0, r0, #3               ; 0224D784 0300c0e3
	orr      r0, r0, #3               ; 0224D788 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 0224D78C b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 0224D790 b200d1e1
	bic      r0, r0, #3               ; 0224D794 0300c0e3
	orr      r0, r0, #3               ; 0224D798 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 0224D79C b200c1e1
	pop      {r3, pc}                 ; 0224D7A0 0880bde8
	; ptr to string "char/jb4Error.nsc.l"
	.word    0x02260F78          ; 0224D7A4
	.word    0x02002900          ; 0224D7A8
	; HW: Engine B display regs
	.word    0x04001008          ; 0224D7AC
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 0224D7B0


Display_0224D7B4::
; General logic (not yet identified)
; arm at 0x0224D7B4, 0x338 bytes, class: display
; calls: Sub_022468D4, Thunk_022468FC, Display_0225B48C, Sub_02246A64, Memcpy_0225CC60, Sub_0225B7E4, Sub_02242E1C, Sub_0225B890 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 0224D7B4 f0432de9
	sub      sp, sp, #0x2c            ; 0224D7B8 2cd04de2
	mov      r5, #0                   ; 0224D7BC 0050a0e3
	add      r1, sp, #0x18            ; 0224D7C0 18108de2
	mov      r0, r5                   ; 0224D7C4 0500a0e1
	mov      r4, #2                   ; 0224D7C8 0240a0e3
	bl       Sub_022468D4             ; 0224D7CC 40e4ffeb
	ldr      r0, [pc, #0x2e8]         ; 0224D7D0 e8029fe5
	ldr      r2, [pc, #0x2e8]         ; 0224D7D4 e8229fe5
	ldr      r1, [r0]                 ; 0224D7D8 001090e5
	cmp      r1, r2                   ; 0224D7DC 020051e1
	bge      .loc_0224D9E8            ; 0224D7E0 800000aa
	sub      r0, r2, #1               ; 0224D7E4 010042e2
	cmp      r1, r0                   ; 0224D7E8 000051e1
	movge    r5, r4                   ; 0224D7EC 0450a0a1
	bge      .loc_0224D9E8            ; 0224D7F0 7c0000aa
	sub      r0, r2, #2               ; 0224D7F4 020042e2
	cmp      r1, r0                   ; 0224D7F8 000051e1
	movge    r5, #0x13                ; 0224D7FC 1350a0a3
	bge      .loc_0224D9E8            ; 0224D800 780000aa
	sub      r0, r2, #8               ; 0224D804 080042e2
	cmp      r1, r0                   ; 0224D808 000051e1
	movge    r5, r4                   ; 0224D80C 0450a0a1
	bge      .loc_0224D9E8            ; 0224D810 740000aa
	sub      r0, r2, #9               ; 0224D814 090042e2
	cmp      r1, r0                   ; 0224D818 000051e1
	movge    r5, #0x12                ; 0224D81C 1250a0a3
	bge      .loc_0224D9E8            ; 0224D820 700000aa
	sub      r0, r2, #0xa             ; 0224D824 0a0042e2
	cmp      r1, r0                   ; 0224D828 000051e1
	movge    r5, r4                   ; 0224D82C 0450a0a1
	bge      .loc_0224D9E8            ; 0224D830 6c0000aa
	sub      r0, r2, #0xb             ; 0224D834 0b0042e2
	cmp      r1, r0                   ; 0224D838 000051e1
	movge    r5, #3                   ; 0224D83C 0350a0a3
	bge      .loc_0224D9E8            ; 0224D840 680000aa
	sub      r0, r2, #0x384           ; 0224D844 e10f42e2
	cmp      r1, r0                   ; 0224D848 000051e1
	movge    r5, r4                   ; 0224D84C 0450a0a1
	bge      .loc_0224D9E8            ; 0224D850 640000aa
	ldr      r0, [pc, #0x26c]         ; 0224D854 6c029fe5
	cmp      r1, r0                   ; 0224D858 000051e1
	bge      .loc_0224D9E8            ; 0224D85C 610000aa
	sub      r0, r0, #0x3e8           ; 0224D860 fa0f40e2
	cmp      r1, r0                   ; 0224D864 000051e1
	movge    r5, #0x13                ; 0224D868 1350a0a3
	bge      .loc_0224D9E8            ; 0224D86C 5d0000aa
	ldr      r0, [pc, #0x254]         ; 0224D870 54029fe5
	cmp      r1, r0                   ; 0224D874 000051e1
	bge      .loc_0224D9E8            ; 0224D878 5a0000aa
	sub      r2, r0, #3               ; 0224D87C 032040e2
	cmp      r1, r2                   ; 0224D880 020051e1
	movge    r5, #7                   ; 0224D884 0750a0a3
	bge      .loc_0224D9E8            ; 0224D888 560000aa
	sub      r2, r0, #4               ; 0224D88C 042040e2
	cmp      r1, r2                   ; 0224D890 020051e1
	movge    r5, #5                   ; 0224D894 0550a0a3
	bge      .loc_0224D9E8            ; 0224D898 520000aa
	sub      r2, r0, #0x63            ; 0224D89C 632040e2
	cmp      r1, r2                   ; 0224D8A0 020051e1
	bge      .loc_0224D9E8            ; 0224D8A4 4f0000aa
	sub      r2, r0, #0x64            ; 0224D8A8 642040e2
	cmp      r1, r2                   ; 0224D8AC 020051e1
	blt      .loc_0224D8C8            ; 0224D8B0 040000ba
	ldr      r0, [sp, #0x18]          ; 0224D8B4 18009de5
	cmp      r0, #2                   ; 0224D8B8 020050e3
	moveq    r5, #5                   ; 0224D8BC 0550a003
	movne    r5, #7                   ; 0224D8C0 0750a013
	b        .loc_0224D9E8            ; 0224D8C4 470000ea
.loc_0224D8C8:
	ldr      r3, [pc, #0x200]         ; 0224D8C8 00329fe5
	cmp      r1, r3                   ; 0224D8CC 030051e1
	bge      .loc_0224D9E8            ; 0224D8D0 440000aa
	sub      r2, r3, #1               ; 0224D8D4 012043e2
	cmp      r1, r2                   ; 0224D8D8 020051e1
	blt      .loc_0224D8F4            ; 0224D8DC 040000ba
	ldr      r0, [sp, #0x18]          ; 0224D8E0 18009de5
	cmp      r0, #2                   ; 0224D8E4 020050e3
	moveq    r5, #5                   ; 0224D8E8 0550a003
	movne    r5, #8                   ; 0224D8EC 0850a013
	b        .loc_0224D9E8            ; 0224D8F0 3c0000ea
.loc_0224D8F4:
	sub      r2, r3, #4               ; 0224D8F4 042043e2
	cmp      r1, r2                   ; 0224D8F8 020051e1
	movge    r5, #9                   ; 0224D8FC 0950a0a3
	bge      .loc_0224D9E8            ; 0224D900 380000aa
	sub      r2, r3, #5               ; 0224D904 052043e2
	cmp      r1, r2                   ; 0224D908 020051e1
	movge    r5, #5                   ; 0224D90C 0550a0a3
	bge      .loc_0224D9E8            ; 0224D910 340000aa
	sub      r2, r3, #0x65            ; 0224D914 652043e2
	cmp      r1, r2                   ; 0224D918 020051e1
	bge      .loc_0224D9E8            ; 0224D91C 310000aa
	sub      r2, r3, #0xc9            ; 0224D920 c92043e2
	cmp      r1, r2                   ; 0224D924 020051e1
	movge    r5, #0x14                ; 0224D928 1450a0a3
	bge      .loc_0224D9E8            ; 0224D92C 2d0000aa
	sub      r2, r3, #0xcc            ; 0224D930 cc2043e2
	cmp      r1, r2                   ; 0224D934 020051e1
	movge    r5, #0x15                ; 0224D938 1550a0a3
	bge      .loc_0224D9E8            ; 0224D93C 290000aa
	sub      r2, r3, #0xcd            ; 0224D940 cd2043e2
	cmp      r1, r2                   ; 0224D944 020051e1
	movge    r5, #4                   ; 0224D948 0450a0a3
	bge      .loc_0224D9E8            ; 0224D94C 250000aa
	sub      r0, r0, #0x7d0           ; 0224D950 7d0e40e2
	cmp      r1, r0                   ; 0224D954 000051e1
	bge      .loc_0224D9E8            ; 0224D958 220000aa
	sub      r0, r3, #0x388           ; 0224D95C e20f43e2
	cmp      r1, r0                   ; 0224D960 000051e1
	movge    r5, #0xa                 ; 0224D964 0a50a0a3
	bge      .loc_0224D9E8            ; 0224D968 1e0000aa
	ldr      r2, [pc, #0x160]         ; 0224D96C 60219fe5
	cmp      r1, r2                   ; 0224D970 020051e1
	movge    r5, #0x16                ; 0224D974 1650a0a3
	bge      .loc_0224D9E8            ; 0224D978 1a0000aa
	sub      r0, r2, #0x60            ; 0224D97C 600042e2
	cmp      r1, r0                   ; 0224D980 000051e1
	bge      .loc_0224D9E8            ; 0224D984 170000aa
	sub      r0, r2, #0x64            ; 0224D988 640042e2
	cmp      r1, r0                   ; 0224D98C 000051e1
	movge    r5, #0xb                 ; 0224D990 0b50a0a3
	bge      .loc_0224D9E8            ; 0224D994 130000aa
	sub      r0, r2, #0xc4            ; 0224D998 c40042e2
	cmp      r1, r0                   ; 0224D99C 000051e1
	bge      .loc_0224D9E8            ; 0224D9A0 100000aa
	sub      r0, r2, #0xc8            ; 0224D9A4 c80042e2
	cmp      r1, r0                   ; 0224D9A8 000051e1
	movge    r5, #0xb                 ; 0224D9AC 0b50a0a3
	bge      .loc_0224D9E8            ; 0224D9B0 0c0000aa
	sub      r0, r2, #0x128           ; 0224D9B4 4a0f42e2
	cmp      r1, r0                   ; 0224D9B8 000051e1
	bge      .loc_0224D9E8            ; 0224D9BC 090000aa
	sub      r0, r2, #0x18c           ; 0224D9C0 630f42e2
	cmp      r1, r0                   ; 0224D9C4 000051e1
	movge    r5, r4                   ; 0224D9C8 0450a0a1
	bge      .loc_0224D9E8            ; 0224D9CC 050000aa
	sub      r0, r2, #0x3e4           ; 0224D9D0 f90f42e2
	cmp      r1, r0                   ; 0224D9D4 000051e1
	bge      .loc_0224D9E8            ; 0224D9D8 020000aa
	sub      r0, r2, #0x510           ; 0224D9DC 510e42e2
	cmp      r1, r0                   ; 0224D9E0 000051e1
	movge    r5, r4                   ; 0224D9E4 0450a0a1
.loc_0224D9E8:
	bl       Thunk_022468FC           ; 0224D9E8 c3e3ffeb
	; ptr 0x0226000C
	ldr      r1, [pc, #0xe4]          ; 0224D9EC e4109fe5
	mov      sb, #0                   ; 0224D9F0 0090a0e3
	ldrb     r1, [r1, r0]             ; 0224D9F4 0010d1e7
	mov      r0, sb                   ; 0224D9F8 0900a0e1
	bl       Display_0225B48C         ; 0224D9FC a23600eb
	ldr      r1, [pc, #0xd4]          ; 0224DA00 d4109fe5
	mov      r8, r0                   ; 0224DA04 0080a0e1
	ldr      r0, [r1]                 ; 0224DA08 000091e5
	mov      r1, r5                   ; 0224DA0C 0510a0e1
	bl       Sub_02246A64             ; 0224DA10 13e4ffeb
	ldr      r3, [pc, #0xa4]          ; 0224DA14 a4309fe5
	mov      r5, #8                   ; 0224DA18 0850a0e3
	ldr      r3, [r3]                 ; 0224DA1C 003093e5
	add      r6, sp, #0x10            ; 0224DA20 10608de2
	mov      r7, r0                   ; 0224DA24 0070a0e1
	; ptr 0x02260F8C
	ldr      r2, [pc, #0xb0]          ; 0224DA28 b0209fe5
	mov      r0, r6                   ; 0224DA2C 0600a0e1
	mov      r1, r5                   ; 0224DA30 0510a0e1
	rsb      r3, r3, #0               ; 0224DA34 003063e2
	bl       Sub_02004F8C             ; 0224DA38 53ddf6eb
	mov      r2, r5                   ; 0224DA3C 0520a0e1
	add      r5, sp, #0x1c            ; 0224DA40 1c508de2
	mov      r1, r6                   ; 0224DA44 0610a0e1
	mov      r0, r5                   ; 0224DA48 0500a0e1
	bl       Memcpy_0225CC60          ; 0224DA4C 833c00eb
	bl       Thunk_022468FC           ; 0224DA50 a9e3ffeb
	lsl      r1, r0, #2               ; 0224DA54 0011a0e1
	; ptr 0x0226001E
	ldr      r0, [pc, #0x84]          ; 0224DA58 84009fe5
	ldrh     r6, [r0, r1]             ; 0224DA5C b16090e1
	bl       Thunk_022468FC           ; 0224DA60 a5e3ffeb
	lsl      r3, r0, #2               ; 0224DA64 0031a0e1
	; ptr 0x0226001C
	ldr      r1, [pc, #0x78]          ; 0224DA68 78109fe5
	mov      r0, #0xa                 ; 0224DA6C 0a00a0e3
	ldrh     r1, [r1, r3]             ; 0224DA70 b31091e1
	stm      sp, {r0, r5, sb}         ; 0224DA74 21028de8
	mov      r2, r6                   ; 0224DA78 0620a0e1
	mov      r0, r8                   ; 0224DA7C 0800a0e1
	mov      r3, r4                   ; 0224DA80 0430a0e1
	bl       Sub_0225B7E4             ; 0224DA84 563700eb
	bl       Sub_02242E1C             ; 0224DA88 e3d4ffeb
	mov      r1, #0x5e                ; 0224DA8C 5e10a0e3
	stm      sp, {r1, r4}             ; 0224DA90 12008de8
	str      r0, [sp, #8]             ; 0224DA94 08008de5
	mov      r0, r8                   ; 0224DA98 0800a0e1
	mov      r1, #0xd                 ; 0224DA9C 0d10a0e3
	mov      r2, #0x3c                ; 0224DAA0 3c20a0e3
	mov      r3, #0xe6                ; 0224DAA4 e630a0e3
	str      r7, [sp, #0xc]           ; 0224DAA8 0c708de5
	bl       Sub_0225B890             ; 0224DAAC 773700eb
	mov      r0, r8                   ; 0224DAB0 0800a0e1
	bl       Sub_0225B9F8             ; 0224DAB4 cf3700eb
	add      sp, sp, #0x2c            ; 0224DAB8 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0224DABC f083bde8
	.word    0x02263FE8          ; 0224DAC0
	.word    0xFFFFB17D          ; 0224DAC4
	.word    0xFFFFA629          ; 0224DAC8
	.word    0xFFFF3CB1          ; 0224DACC
	.word    0xFFFF3866          ; 0224DAD0
	.word    0xFFFF34DD          ; 0224DAD4
	.word    0x0226000C          ; 0224DAD8
	.word    0x02263F98          ; 0224DADC
	.word    0x02260F8C          ; 0224DAE0
	.word    0x0226001E          ; 0224DAE4
	.word    0x0226001C          ; 0224DAE8


Display_0224DAEC::
; General logic (not yet identified)
; arm at 0x0224DAEC, 0x3C bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224DAEC 38402de9
	mov      r5, #0                   ; 0224DAF0 0050a0e3
	mov      r4, #0x15                ; 0224DAF4 1540a0e3
	mov      r1, r5                   ; 0224DAF8 0510a0e1
	mov      r2, r4                   ; 0224DAFC 0420a0e1
	mov      r0, #2                   ; 0224DB00 0200a0e3
	mov      r3, #8                   ; 0224DB04 0830a0e3
	bl       Display_0225AFD8         ; 0224DB08 323500eb
	mov      r0, r5                   ; 0224DB0C 0500a0e1
	mov      r1, r4                   ; 0224DB10 0410a0e1
	bl       GxDispLayersOn           ; 0224DB14 d53700eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224DB18 04009fe5
	bl       Thunk_02246874           ; 0224DB1C 54e3ffeb
	pop      {r3, r4, r5, pc}         ; 0224DB20 3880bde8
	; func pointer -> Sub_0224DB28
	.word    0x0224DB28          ; 0224DB24


Sub_0224DB28::
; General logic (not yet identified)
; arm at 0x0224DB28, 0x3C bytes
; calls: Sub_0225AFB4, Sub_02242CB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224DB28 08402de9
	mov      r0, #1                   ; 0224DB2C 0100a0e3
	bl       Sub_0225AFB4             ; 0224DB30 1f3500eb
	cmp      r0, #0                   ; 0224DB34 000050e3
	popne    {r3, pc}                 ; 0224DB38 0880bd18
	mov      r0, #0                   ; 0224DB3C 0000a0e3
	bl       Sub_0225AFB4             ; 0224DB40 1b3500eb
	cmp      r0, #0                   ; 0224DB44 000050e3
	popne    {r3, pc}                 ; 0224DB48 0880bd18
	mov      r0, #4                   ; 0224DB4C 0400a0e3
	bl       Sub_02242CB4             ; 0224DB50 57d4ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224DB54 04009fe5
	bl       Thunk_02246874           ; 0224DB58 45e3ffeb
	pop      {r3, pc}                 ; 0224DB5C 0880bde8
	; func pointer -> Sub_0224DB64
	.word    0x0224DB64          ; 0224DB60


Sub_0224DB64::
; General logic (not yet identified)
; arm at 0x0224DB64, 0x24 bytes
; calls: Sub_02242564, Sub_022425D4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224DB64 08402de9
	bl       Sub_02242564             ; 0224DB68 7dd2ffeb
	cmn      r0, #2                   ; 0224DB6C 020070e3
	popeq    {r3, pc}                 ; 0224DB70 0880bd08
	bl       Sub_022425D4             ; 0224DB74 96d2ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224DB78 04009fe5
	bl       Thunk_02246874           ; 0224DB7C 3ce3ffeb
	pop      {r3, pc}                 ; 0224DB80 0880bde8
	; func pointer -> Sub_0224DB88
	.word    0x0224DB88          ; 0224DB84


Sub_0224DB88::
; General logic (not yet identified)
; arm at 0x0224DB88, 0x14 bytes
; calls: Sub_0224DB9C, Thunk_0224DBBC, Sub_0224DBC0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224DB88 08402de9
	bl       Sub_0224DB9C             ; 0224DB8C 020000eb
	bl       Thunk_0224DBBC           ; 0224DB90 090000eb
	bl       Sub_0224DBC0             ; 0224DB94 090000eb
	pop      {r3, pc}                 ; 0224DB98 0880bde8


Sub_0224DB9C::
; General logic (not yet identified)
; arm at 0x0224DB9C, 0x20 bytes
; calls: Sub_0225C258, Sub_02242578
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0224DB9C 08402de9
	mov      r0, #1                   ; 0224DBA0 0100a0e3
	bl       Sub_0225C258             ; 0224DBA4 ab3900eb
	cmp      r0, #0                   ; 0224DBA8 000050e3
	popeq    {r3, pc}                 ; 0224DBAC 0880bd08
	mov      r0, #0                   ; 0224DBB0 0000a0e3
	bl       Sub_02242578             ; 0224DBB4 6fd2ffeb
	pop      {r3, pc}                 ; 0224DBB8 0880bde8


Thunk_0224DBBC::
; Thunk/veneer: forwards control to another routine
; arm at 0x0224DBBC, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 0224DBBC 1eff2fe1


Sub_0224DBC0::
; General logic (not yet identified)
; arm at 0x0224DBC0, 0x28 bytes
; calls: Sub_02242564, Sub_022559E0, Thunk_02246874
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0224DBC0 08402de9
	bl       Sub_02242564             ; 0224DBC4 66d2ffeb
	cmp      r0, #0                   ; 0224DBC8 000050e3
	popne    {r3, pc}                 ; 0224DBCC 0880bd18
	mov      r0, #6                   ; 0224DBD0 0600a0e3
	bl       Sub_022559E0             ; 0224DBD4 811f00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224DBD8 04009fe5
	bl       Thunk_02246874           ; 0224DBDC 24e3ffeb
	pop      {r3, pc}                 ; 0224DBE0 0880bde8
	; func pointer -> Sub_0224DBE8
	.word    0x0224DBE8          ; 0224DBE4


Sub_0224DBE8::
; General logic (not yet identified)
; arm at 0x0224DBE8, 0x20 bytes
; calls: Sub_022425EC, Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224DBE8 08402de9
	bl       Sub_022425EC             ; 0224DBEC 7ed2ffeb
	mov      r0, #8                   ; 0224DBF0 0800a0e3
	bl       Sub_0225B1C4             ; 0224DBF4 723500eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224DBF8 04009fe5
	bl       Thunk_02246874           ; 0224DBFC 1ce3ffeb
	pop      {r3, pc}                 ; 0224DC00 0880bde8
	; func pointer -> Display_0224DC08
	.word    0x0224DC08          ; 0224DC04


Display_0224DC08::
; General logic (not yet identified)
; arm at 0x0224DC08, 0x5C bytes, class: display
; calls: Sub_0225AFB4, Sub_02242534, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0224DC08 70402de9
	mov      r6, #1                   ; 0224DC0C 0160a0e3
	mov      r0, r6                   ; 0224DC10 0600a0e1
	bl       Sub_0225AFB4             ; 0224DC14 e63400eb
	cmp      r0, #0                   ; 0224DC18 000050e3
	popne    {r4, r5, r6, pc}         ; 0224DC1C 7080bd18
	bl       Sub_02242534             ; 0224DC20 43d2ffeb
	mov      r5, #3                   ; 0224DC24 0350a0e3
	mov      r4, #8                   ; 0224DC28 0840a0e3
	mov      r0, r5                   ; 0224DC2C 0500a0e1
	mov      r1, r6                   ; 0224DC30 0610a0e1
	mov      r2, r6                   ; 0224DC34 0620a0e1
	mov      r3, r4                   ; 0224DC38 0430a0e1
	bl       Display_0225AFD8         ; 0224DC3C e53400eb
	mov      r0, r5                   ; 0224DC40 0500a0e1
	mov      r3, r4                   ; 0224DC44 0430a0e1
	mov      r1, #0                   ; 0224DC48 0010a0e3
	mov      r2, #0x15                ; 0224DC4C 1520a0e3
	bl       Display_0225AFD8         ; 0224DC50 e03400eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224DC54 04009fe5
	bl       Thunk_02246874           ; 0224DC58 05e3ffeb
	pop      {r4, r5, r6, pc}         ; 0224DC5C 7080bde8
	; func pointer -> Sub_0224DC64
	.word    0x0224DC64          ; 0224DC60


Sub_0224DC64::
; General logic (not yet identified)
; arm at 0x0224DC64, 0xBC bytes
; calls: Sub_0225AFB4, Sub_022425A8, Sub_0225B6DC, Sub_02242B88, GxDispLayersOff, Sub_022468D4, Sub_02246884, Thunk_02246874 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224DC64 38402de9
	mov      r5, #1                   ; 0224DC68 0150a0e3
	mov      r0, r5                   ; 0224DC6C 0500a0e1
	bl       Sub_0225AFB4             ; 0224DC70 cf3400eb
	cmp      r0, #0                   ; 0224DC74 000050e3
	popne    {r3, r4, r5, pc}         ; 0224DC78 3880bd18
	mov      r4, #0                   ; 0224DC7C 0040a0e3
	mov      r0, r4                   ; 0224DC80 0400a0e1
	bl       Sub_0225AFB4             ; 0224DC84 ca3400eb
	cmp      r0, #0                   ; 0224DC88 000050e3
	popne    {r3, r4, r5, pc}         ; 0224DC8C 3880bd18
	bl       Sub_022425A8             ; 0224DC90 44d2ffeb
	cmp      r0, #0                   ; 0224DC94 000050e3
	popeq    {r3, r4, r5, pc}         ; 0224DC98 3880bd08
	mov      r0, r4                   ; 0224DC9C 0400a0e1
	bl       Sub_0225B6DC             ; 0224DCA0 8d3600eb
	bl       Sub_02242B88             ; 0224DCA4 b7d3ffeb
	mov      r0, r5                   ; 0224DCA8 0500a0e1
	mov      r1, r5                   ; 0224DCAC 0510a0e1
	bl       GxDispLayersOff          ; 0224DCB0 833700eb
	mov      r0, r4                   ; 0224DCB4 0400a0e1
	mov      r1, #0x15                ; 0224DCB8 1510a0e3
	bl       GxDispLayersOff          ; 0224DCBC 803700eb
	add      r1, sp, #0               ; 0224DCC0 00108de2
	mov      r0, r4                   ; 0224DCC4 0400a0e1
	bl       Sub_022468D4             ; 0224DCC8 01e3ffeb
	ldr      r0, [sp]                 ; 0224DCCC 00009de5
	cmp      r0, #0                   ; 0224DCD0 000050e3
	mov      r0, #2                   ; 0224DCD4 0200a0e3
	beq      .loc_0224DCF0            ; 0224DCD8 0400000a
	mov      r1, r5                   ; 0224DCDC 0510a0e1
	bl       Sub_02246884             ; 0224DCE0 e7e2ffeb
	; func pointer
	ldr      r0, [pc, #0x2c]          ; 0224DCE4 2c009fe5
	bl       Thunk_02246874           ; 0224DCE8 e1e2ffeb
	pop      {r3, r4, r5, pc}         ; 0224DCEC 3880bde8
.loc_0224DCF0:
	mov      r1, r4                   ; 0224DCF0 0410a0e1
	bl       Sub_02246884             ; 0224DCF4 e2e2ffeb
	mov      r0, r4                   ; 0224DCF8 0400a0e1
	mov      r1, r4                   ; 0224DCFC 0410a0e1
	bl       Sub_022468C0             ; 0224DD00 eee2ffeb
	mov      r0, r4                   ; 0224DD04 0400a0e1
	bl       Thunk_0224FFF4           ; 0224DD08 b90800eb
	; func pointer
	ldr      r0, [pc, #8]             ; 0224DD0C 08009fe5
	bl       Thunk_02246874           ; 0224DD10 d7e2ffeb
	pop      {r3, r4, r5, pc}         ; 0224DD14 3880bde8
	; func pointer -> Sub_022516C4
	.word    0x022516C4          ; 0224DD18
	; func pointer -> Sub_0224DD30
	.word    0x0224DD30          ; 0224DD1C


Thunk_0224DD20::
; Thunk/veneer: forwards control to another routine
; arm at 0x0224DD20, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 0224DD20 04109fe5
	str      r0, [r1]                 ; 0224DD24 000081e5
	bx       lr                       ; 0224DD28 1eff2fe1
	.word    0x02263FE8          ; 0224DD2C


Sub_0224DD30::
; Uses multiply instructions
; Contains a loop
; arm at 0x0224DD30, 0x1C0 bytes
; calls: Sub_02254E38, Sub_0225BE48, Display_0224E0EC, UiJb3ListBack_0224DEF0, Thunk_022468FC, UiJtNull_02242AB0, Sub_02242C64, Sub_0224313C ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0224DD30 f8412de9
	sub      sp, sp, #4               ; 0224DD34 04d04de2
	bl       Sub_02254E38             ; 0224DD38 3e1c00eb
	mov      r6, r0                   ; 0224DD3C 0060a0e1
	mov      r0, #0x48                ; 0224DD40 4800a0e3
	mov      r1, #4                   ; 0224DD44 0410a0e3
	bl       Sub_0225BE48             ; 0224DD48 3e3800eb
	ldr      r4, [pc, #0x184]         ; 0224DD4C 84419fe5
	mov      r1, #0xc                 ; 0224DD50 0c10a0e3
	str      r0, [r4, #8]             ; 0224DD54 080084e5
	ldrb     r2, [r6, #0xf6]          ; 0224DD58 f620d6e5
	strb     r2, [r0, #0x43]          ; 0224DD5C 4320c0e5
	ldr      r0, [r4, #8]             ; 0224DD60 080094e5
	strb     r1, [r0, #0x42]          ; 0224DD64 4210c0e5
	bl       Display_0224E0EC         ; 0224DD68 df0000eb
	bl       UiJb3ListBack_0224DEF0   ; 0224DD6C 5f0000eb
	ldrb     r0, [r4, #1]             ; 0224DD70 0100d4e5
	cmp      r0, #0                   ; 0224DD74 000050e3
	bne      .loc_0224DD98            ; 0224DD78 0600001a
	bl       Thunk_022468FC           ; 0224DD7C dee2ffeb
	ldrb     r2, [r6, #0xf4]          ; 0224DD80 f420d6e5
	; ptr 0x0226003B
	ldr      r1, [pc, #0x150]         ; 0224DD84 50119fe5
	ldrsb    r1, [r1, r0]             ; 0224DD88 d01091e1
	mov      r0, #0x30                ; 0224DD8C 3000a0e3
	add      r2, r2, #1               ; 0224DD90 012082e2
	b        .loc_0224DDA4            ; 0224DD94 020000ea
.loc_0224DD98:
	mov      r0, #0x45                ; 0224DD98 4500a0e3
	sub      r1, r0, #0x46            ; 0224DD9C 461040e2
	mov      r2, #0                   ; 0224DDA0 0020a0e3
.loc_0224DDA4:
	bl       UiJtNull_02242AB0        ; 0224DDA4 41d3ffeb
	mov      r5, #1                   ; 0224DDA8 0150a0e3
	mov      r0, r5                   ; 0224DDAC 0500a0e1
	bl       Sub_02242C64             ; 0224DDB0 abd3ffeb
	bl       Sub_0224313C             ; 0224DDB4 e0d4ffeb
	ldrh     r2, [r4, #4]             ; 0224DDB8 b420d4e1
	mov      r0, #0x37                ; 0224DDBC 3700a0e3
	ldr      r1, [pc, #0x118]         ; 0224DDC0 18119fe5
	mul      r3, r2, r0               ; 0224DDC4 920003e0
	smull    r0, r2, r1, r3           ; 0224DDC8 9103c2e0
	add      r2, r3, r2               ; 0224DDCC 022083e0
	lsr      r0, r3, #0x1f            ; 0224DDD0 a30fa0e1
	add      r2, r0, r2, asr #7       ; 0224DDD4 c22380e0
	str      r2, [sp]                 ; 0224DDD8 00208de5
	mov      r0, #2                   ; 0224DDDC 0200a0e3
	mov      r1, #0x55                ; 0224DDE0 5510a0e3
	mov      r2, #0xf1                ; 0224DDE4 f120a0e3
	mov      r3, #0x41                ; 0224DDE8 4130a0e3
	bl       Sub_022542A8             ; 0224DDEC 2d1900eb
	mov      r7, #0                   ; 0224DDF0 0070a0e3
	mov      r1, r5                   ; 0224DDF4 0510a0e1
	mov      r0, r7                   ; 0224DDF8 0700a0e1
	bl       Display_0225B48C         ; 0224DDFC a23500eb
	ldr      r1, [r4, #8]             ; 0224DE00 081094e5
	mov      r5, r7                   ; 0224DE04 0750a0e1
	str      r0, [r1, #0x14]          ; 0224DE08 140081e5
	mov      r8, #0x29                ; 0224DE0C 2980a0e3
.loc_0224DE10:
	mov      r0, r5                   ; 0224DE10 0500a0e1
	mov      r1, r8                   ; 0224DE14 0810a0e1
	bl       Sub_0225AD9C             ; 0224DE18 df3300eb
	ldr      r1, [r4, #8]             ; 0224DE1C 081094e5
	add      r1, r1, r7, lsl #2       ; 0224DE20 071181e0
	add      r7, r7, #1               ; 0224DE24 017087e2
	str      r0, [r1, #0x18]          ; 0224DE28 180081e5
	cmp      r7, #7                   ; 0224DE2C 070057e3
	blt      .loc_0224DE10            ; 0224DE30 f6ffffba
	ldrb     r0, [r6, #0xe7]          ; 0224DE34 e700d6e5
	cmp      r0, #1                   ; 0224DE38 010050e3
	beq      .loc_0224DE4C            ; 0224DE3C 0200000a
	cmp      r0, #2                   ; 0224DE40 020050e3
	beq      .loc_0224DE58            ; 0224DE44 0300000a
	b        .loc_0224DE84            ; 0224DE48 0d0000ea
.loc_0224DE4C:
	mov      r0, r5                   ; 0224DE4C 0500a0e1
	mov      r1, #0x50                ; 0224DE50 5010a0e3
	b        .loc_0224DE60            ; 0224DE54 010000ea
.loc_0224DE58:
	mov      r0, r5                   ; 0224DE58 0500a0e1
	mov      r1, #0x51                ; 0224DE5C 5110a0e3
.loc_0224DE60:
	bl       Sub_0225AD9C             ; 0224DE60 cd3300eb
	ldr      r1, [r4, #8]             ; 0224DE64 081094e5
	str      r0, [r1, #0x34]          ; 0224DE68 340081e5
	ldr      r0, [r4, #8]             ; 0224DE6C 080094e5
	ldr      r1, [r0, #0x34]          ; 0224DE70 341090e5
	ldrh     r0, [r1, #4]             ; 0224DE74 b400d1e1
	bic      r0, r0, #0xc00           ; 0224DE78 030bc0e3
	orr      r0, r0, #0xc00           ; 0224DE7C 030b80e3
	strh     r0, [r1, #4]             ; 0224DE80 b400c1e1
.loc_0224DE84:
	mov      r5, #0                   ; 0224DE84 0050a0e3
	; func pointer
	ldr      r1, [pc, #0x54]          ; 0224DE88 54109fe5
	mov      r2, r5                   ; 0224DE8C 0520a0e1
	mov      r0, #1                   ; 0224DE90 0100a0e3
	mov      r3, #0x6e                ; 0224DE94 6e30a0e3
	bl       Sub_0225D0B4             ; 0224DE98 853c00eb
	ldr      r2, [r4, #8]             ; 0224DE9C 082094e5
	; func pointer
	ldr      r1, [pc, #0x40]          ; 0224DEA0 40109fe5
	str      r0, [r2, #0x3c]          ; 0224DEA4 3c0082e5
	mov      r0, r5                   ; 0224DEA8 0500a0e1
	mov      r2, r5                   ; 0224DEAC 0520a0e1
	mov      r3, #0x78                ; 0224DEB0 7830a0e3
	bl       Sub_0225D0B4             ; 0224DEB4 7e3c00eb
	ldr      r1, [r4, #8]             ; 0224DEB8 081094e5
	str      r0, [r1]                 ; 0224DEBC 000081e5
	bl       Sub_0224EC28             ; 0224DEC0 580300eb
	bl       Sub_0224F98C             ; 0224DEC4 b00600eb
	; func pointer
	ldr      r0, [pc, #0x1c]          ; 0224DEC8 1c009fe5
	bl       Thunk_02246874           ; 0224DECC 68e2ffeb
	add      sp, sp, #4               ; 0224DED0 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0224DED4 f881bde8
	.word    0x02263FEC          ; 0224DED8
	.word    0x0226003B          ; 0224DEDC
	.word    0xE1FC780F          ; 0224DEE0
	; func pointer -> Display_0224F90C
	.word    0x0224F90C          ; 0224DEE4
	; func pointer -> Sub_0224FDF8
	.word    0x0224FDF8          ; 0224DEE8
	; func pointer -> Display_0224E12C
	.word    0x0224E12C          ; 0224DEEC


UiJb3ListBack_0224DEF0::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/jb3ListBack.nsc.l" | "char/ybBgStep2.ncl.l" | "char/ybBgStep21.ncl.l"
; Contains a loop
; arm at 0x0224DEF0, 0x1FC bytes, class: display
; calls: UiSub_02242C24, Sub_02242BC0, Sub_0225A59C, UiSub_0225409C, Sub_02254124
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0224DEF0 f8412de9
	sub      sp, sp, #0x44            ; 0224DEF4 44d04de2
	; string "char/jb3ListBack.nsc.l"
	ldr      r3, [pc, #0x1b0]         ; 0224DEF8 b0319fe5
	add      r4, sp, #0x2b            ; 0224DEFC 2b408de2
	mov      r2, #0xb                 ; 0224DF00 0b20a0e3
.loc_0224DF04:
	ldrb     r0, [r3, #1]             ; 0224DF04 0100d3e5
	ldrb     r1, [r3], #2             ; 0224DF08 0210d3e4
	subs     r2, r2, #1               ; 0224DF0C 012052e2
	strb     r0, [r4, #1]             ; 0224DF10 0100c4e5
	strb     r1, [r4], #2             ; 0224DF14 0210c4e4
	bne      .loc_0224DF04            ; 0224DF18 f9ffff1a
	ldrb     r0, [r3]                 ; 0224DF1C 0000d3e5
	; string "char/ybBgStep2.ncl.l"
	ldr      r3, [pc, #0x18c]         ; 0224DF20 8c319fe5
	add      r5, sp, #0x16            ; 0224DF24 16508de2
	strb     r0, [r4]                 ; 0224DF28 0000c4e5
	mov      r2, #0xa                 ; 0224DF2C 0a20a0e3
.loc_0224DF30:
	ldrb     r0, [r3, #1]             ; 0224DF30 0100d3e5
	ldrb     r1, [r3], #2             ; 0224DF34 0210d3e4
	subs     r2, r2, #1               ; 0224DF38 012052e2
	strb     r0, [r5, #1]             ; 0224DF3C 0100c5e5
	strb     r1, [r5], #2             ; 0224DF40 0210c5e4
	bne      .loc_0224DF30            ; 0224DF44 f9ffff1a
	ldrb     r0, [r3]                 ; 0224DF48 0000d3e5
	; string "char/ybBgStep21.ncl.l"
	ldr      r4, [pc, #0x164]         ; 0224DF4C 64419fe5
	add      r3, sp, #0               ; 0224DF50 00308de2
	strb     r0, [r5]                 ; 0224DF54 0000c5e5
	mov      r2, #0xb                 ; 0224DF58 0b20a0e3
.loc_0224DF5C:
	ldrb     r0, [r4, #1]             ; 0224DF5C 0100d4e5
	ldrb     r1, [r4], #2             ; 0224DF60 0210d4e4
	subs     r2, r2, #1               ; 0224DF64 012052e2
	strb     r0, [r3, #1]             ; 0224DF68 0100c3e5
	strb     r1, [r3], #2             ; 0224DF6C 0210c3e4
	bne      .loc_0224DF5C            ; 0224DF70 f9ffff1a
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r4, [pc, #0x140]         ; 0224DF74 40419fe5
	; string "char/ybObjKb.ncl.l"
	ldr      r0, [pc, #0x140]         ; 0224DF78 40019fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r2, [r4]                 ; 0224DF7C b020d4e1
	; func pointer
	ldr      r1, [pc, #0x13c]         ; 0224DF80 3c119fe5
	and      r2, r2, #0x43            ; 0224DF84 432002e2
	orr      r2, r2, #0x218           ; 0224DF88 862f82e3
	orr      r2, r2, #0xc00           ; 0224DF8C 032b82e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r2, [r4]                 ; 0224DF90 b020c4e1
	bl       UiSub_02242C24           ; 0224DF94 22d3ffeb
	; string "char/jbBgStep2.ncg.l"
	ldr      r0, [pc, #0x128]         ; 0224DF98 28019fe5
	; func pointer
	ldr      r1, [pc, #0x128]         ; 0224DF9C 28119fe5
	bl       UiSub_02242C24           ; 0224DFA0 1fd3ffeb
	; string "char/jbBgStep21.ncg.l"
	ldr      r0, [pc, #0x124]         ; 0224DFA4 24019fe5
	; func pointer
	ldr      r1, [pc, #0x124]         ; 0224DFA8 24119fe5
	bl       UiSub_02242C24           ; 0224DFAC 1cd3ffeb
	add      r8, sp, #0x16            ; 0224DFB0 16808de2
	; func pointer
	ldr      r1, [pc, #0x11c]         ; 0224DFB4 1c119fe5
	mov      r0, r8                   ; 0224DFB8 0800a0e1
	bl       UiSub_02242C24           ; 0224DFBC 18d3ffeb
	; string "char/jb3List.nsc.l"
	ldr      r0, [pc, #0x114]         ; 0224DFC0 14019fe5
	; func pointer
	ldr      r1, [pc, #0x114]         ; 0224DFC4 14119fe5
	bl       UiSub_02242C24           ; 0224DFC8 15d3ffeb
	add      r0, sp, #0x2b            ; 0224DFCC 2b008de2
	bl       Sub_02242BC0             ; 0224DFD0 fad2ffeb
	mov      r7, #0                   ; 0224DFD4 0070a0e3
	mov      r6, #4                   ; 0224DFD8 0460a0e3
	mov      r1, r7                   ; 0224DFDC 0710a0e1
	mov      r2, r6                   ; 0224DFE0 0620a0e1
	bl       Sub_0225A59C             ; 0224DFE4 6c3100eb
	ldr      r5, [pc, #0xf4]          ; 0224DFE8 f4509fe5
	ldr      r1, [r5, #8]             ; 0224DFEC 081095e5
	str      r0, [r1, #8]             ; 0224DFF0 080081e5
	ldr      r0, [r5, #8]             ; 0224DFF4 080095e5
	ldr      r0, [r0, #8]             ; 0224DFF8 080090e5
	bl       UiSub_0225409C           ; 0224DFFC 261800eb
	bl       Sub_02254124             ; 0224E000 471800eb
	mov      r0, r8                   ; 0224E004 0800a0e1
	bl       Sub_02242BC0             ; 0224E008 ecd2ffeb
	mov      r1, r7                   ; 0224E00C 0710a0e1
	mov      r2, r6                   ; 0224E010 0620a0e1
	bl       Sub_0225A59C             ; 0224E014 603100eb
	ldr      r1, [r5, #8]             ; 0224E018 081095e5
	str      r0, [r1, #0xc]           ; 0224E01C 0c0081e5
	add      r0, sp, #0               ; 0224E020 00008de2
	bl       Sub_02242BC0             ; 0224E024 e5d2ffeb
	mov      r1, r7                   ; 0224E028 0710a0e1
	mov      r2, r6                   ; 0224E02C 0620a0e1
	bl       Sub_0225A59C             ; 0224E030 593100eb
	ldr      r2, [r5, #8]             ; 0224E034 082095e5
	; HW: Engine B display regs
	ldr      r1, [pc, #0xa8]          ; 0224E038 a8109fe5
	str      r0, [r2, #0x10]          ; 0224E03C 100082e5
	; HW: Engine B display regs
	ldrh     r0, [r1]                 ; 0224E040 b000d1e1
	bic      r0, r0, #3               ; 0224E044 0300c0e3
	orr      r0, r0, #3               ; 0224E048 030080e3
	; HW: Engine B display regs
	strh     r0, [r1]                 ; 0224E04C b000c1e1
	; HW: Engine B display regs
	ldrh     r0, [r1, #2]             ; 0224E050 b200d1e1
	bic      r0, r0, #3               ; 0224E054 0300c0e3
	orr      r0, r0, #3               ; 0224E058 030080e3
	; HW: Engine B display regs
	strh     r0, [r1, #2]             ; 0224E05C b200c1e1
	sub      r2, r1, #0x1000          ; 0224E060 012a41e2
	ldrh     r0, [r2]                 ; 0224E064 b000d2e1
	sub      r1, r4, #2               ; 0224E068 021044e2
	bic      r0, r0, #3               ; 0224E06C 0300c0e3
	orr      r0, r0, #3               ; 0224E070 030080e3
	strh     r0, [r2]                 ; 0224E074 b000c2e1
	ldrh     r0, [r1]                 ; 0224E078 b000d1e1
	bic      r0, r0, #3               ; 0224E07C 0300c0e3
	orr      r0, r0, #2               ; 0224E080 020080e3
	strh     r0, [r1]                 ; 0224E084 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r4]                 ; 0224E088 b000d4e1
	bic      r0, r0, #3               ; 0224E08C 0300c0e3
	orr      r0, r0, #3               ; 0224E090 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r4]                 ; 0224E094 b000c4e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r4, #2]             ; 0224E098 b200d4e1
	bic      r0, r0, #3               ; 0224E09C 0300c0e3
	orr      r0, r0, #2               ; 0224E0A0 020080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r4, #2]             ; 0224E0A4 b200c4e1
	add      sp, sp, #0x44            ; 0224E0A8 44d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0224E0AC f881bde8
	; ptr to string "char/jb3ListBack.nsc.l"
	.word    0x02260124          ; 0224E0B0
	; ptr to string "char/ybBgStep2.ncl.l"
	.word    0x022600F4          ; 0224E0B4
	; ptr to string "char/ybBgStep21.ncl.l"
	.word    0x0226010C          ; 0224E0B8
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000C          ; 0224E0BC
	; ptr to string "char/ybObjKb.ncl.l"
	.word    0x02260F90          ; 0224E0C0
	.word    0x02002500          ; 0224E0C4
	; ptr to string "char/jbBgStep2.ncg.l"
	.word    0x02260FA4          ; 0224E0C8
	.word    0x02002D60          ; 0224E0CC
	; ptr to string "char/jbBgStep21.ncg.l"
	.word    0x02260FBC          ; 0224E0D0
	.word    0x02002C80          ; 0224E0D4
	.word    0x02002440          ; 0224E0D8
	; ptr to string "char/jb3List.nsc.l"
	.word    0x02260FD4          ; 0224E0DC
	.word    0x020029E0          ; 0224E0E0
	.word    0x02263FEC          ; 0224E0E4
	; HW: Engine B display regs
	.word    0x04001008          ; 0224E0E8


Display_0224E0EC::
; General logic (not yet identified)
; arm at 0x0224E0EC, 0x40 bytes, class: display
; calls: Sub_02254E38, Sub_022468D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0224E0EC 18402de9
	sub      sp, sp, #4               ; 0224E0F0 04d04de2
	bl       Sub_02254E38             ; 0224E0F4 4f1b00eb
	mov      r4, #0                   ; 0224E0F8 0040a0e3
	add      r1, sp, #0               ; 0224E0FC 00108de2
	mov      r0, r4                   ; 0224E100 0400a0e1
	bl       Sub_022468D4             ; 0224E104 f2e1ffeb
	ldr      r0, [sp]                 ; 0224E108 00009de5
	cmp      r0, #0                   ; 0224E10C 000050e3
	ldreq    r0, [pc, #0x10]          ; 0224E110 10009f05
	strheq   r4, [r0, #4]             ; 0224E114 b440c001
	strbeq   r4, [r0]                 ; 0224E118 0040c005
	strbeq   r4, [r0, #2]             ; 0224E11C 0240c005
	add      sp, sp, #4               ; 0224E120 04d08de2
	pop      {r3, r4, pc}             ; 0224E124 1880bde8
	.word    0x02263FEC          ; 0224E128


Display_0224E12C::
; General logic (not yet identified)
; arm at 0x0224E12C, 0x68 bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0224E12C f0412de9
	mov      r7, #1                   ; 0224E130 0170a0e3
	mov      r8, #2                   ; 0224E134 0280a0e3
	mov      r6, #8                   ; 0224E138 0860a0e3
	mov      r0, r8                   ; 0224E13C 0800a0e1
	mov      r1, r7                   ; 0224E140 0710a0e1
	mov      r2, r7                   ; 0224E144 0720a0e1
	mov      r3, r6                   ; 0224E148 0630a0e1
	bl       Display_0225AFD8         ; 0224E14C a13300eb
	mov      r5, #0                   ; 0224E150 0050a0e3
	mov      r4, #0x1d                ; 0224E154 1d40a0e3
	mov      r0, r8                   ; 0224E158 0800a0e1
	mov      r1, r5                   ; 0224E15C 0510a0e1
	mov      r2, r4                   ; 0224E160 0420a0e1
	mov      r3, r6                   ; 0224E164 0630a0e1
	bl       Display_0225AFD8         ; 0224E168 9a3300eb
	mov      r0, r7                   ; 0224E16C 0700a0e1
	mov      r1, r7                   ; 0224E170 0710a0e1
	bl       GxDispLayersOn           ; 0224E174 3d3600eb
	mov      r0, r5                   ; 0224E178 0500a0e1
	mov      r1, r4                   ; 0224E17C 0410a0e1
	bl       GxDispLayersOn           ; 0224E180 3a3600eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224E184 04009fe5
	bl       Thunk_02246874           ; 0224E188 b9e1ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 0224E18C f081bde8
	; func pointer -> Sub_0224E194
	.word    0x0224E194          ; 0224E190


Sub_0224E194::
; General logic (not yet identified)
; arm at 0x0224E194, 0x34 bytes
; calls: Sub_0225AFB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224E194 08402de9
	mov      r0, #1                   ; 0224E198 0100a0e3
	bl       Sub_0225AFB4             ; 0224E19C 843300eb
	cmp      r0, #0                   ; 0224E1A0 000050e3
	popne    {r3, pc}                 ; 0224E1A4 0880bd18
	mov      r0, #0                   ; 0224E1A8 0000a0e3
	bl       Sub_0225AFB4             ; 0224E1AC 803300eb
	cmp      r0, #0                   ; 0224E1B0 000050e3
	popne    {r3, pc}                 ; 0224E1B4 0880bd18
	; func pointer
	ldr      r0, [pc, #4]             ; 0224E1B8 04009fe5
	bl       Thunk_02246874           ; 0224E1BC ace1ffeb
	pop      {r3, pc}                 ; 0224E1C0 0880bde8
	; func pointer -> Sub_0224E1C8
	.word    0x0224E1C8          ; 0224E1C4


Sub_0224E1C8::
; General logic (not yet identified)
; arm at 0x0224E1C8, 0x10 bytes
; calls: Sub_0224E1D8, Sub_0224E6BC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224E1C8 08402de9
	bl       Sub_0224E1D8             ; 0224E1CC 010000eb
	bl       Sub_0224E6BC             ; 0224E1D0 390100eb
	pop      {r3, pc}                 ; 0224E1D4 0880bde8


Sub_0224E1D8::
; General logic (not yet identified)
; arm at 0x0224E1D8, 0x244 bytes
; calls: Sub_0224E41C, Sub_0225C258, Sub_0224E4A0, Sub_022559E0, Thunk_02246874, Sub_0225C298, Sub_0225D0B4, Sub_0225C2D8 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0224E1D8 f0412de9
	ldr      r7, [pc, #0x228]         ; 0224E1DC 28729fe5
	mov      r4, #0                   ; 0224E1E0 0040a0e3
	ldr      r1, [r7, #8]             ; 0224E1E4 081097e5
	ldr      r0, [r1, #0x38]          ; 0224E1E8 380091e5
	cmp      r0, #0                   ; 0224E1EC 000050e3
	ldrbeq   r0, [r1, #0x45]          ; 0224E1F0 4500d105
	cmpeq    r0, #0                   ; 0224E1F4 00005003
	popne    {r4, r5, r6, r7, r8, pc} ; 0224E1F8 f081bd18
	bl       Sub_0224E41C             ; 0224E1FC 860000eb
	cmp      r0, #0                   ; 0224E200 000050e3
	popne    {r4, r5, r6, r7, r8, pc} ; 0224E204 f081bd18
	mov      r6, #1                   ; 0224E208 0160a0e3
	mov      r0, r6                   ; 0224E20C 0600a0e1
	bl       Sub_0225C258             ; 0224E210 103800eb
	cmp      r0, #0                   ; 0224E214 000050e3
	beq      .loc_0224E228            ; 0224E218 0200000a
	ldrb     r0, [r7]                 ; 0224E21C 0000d7e5
	bl       Sub_0224E4A0             ; 0224E220 9e0000eb
	pop      {r4, r5, r6, r7, r8, pc} ; 0224E224 f081bde8
.loc_0224E228:
	mov      r5, #2                   ; 0224E228 0250a0e3
	mov      r0, r5                   ; 0224E22C 0500a0e1
	bl       Sub_0225C258             ; 0224E230 083800eb
	cmp      r0, #0                   ; 0224E234 000050e3
	beq      .loc_0224E25C            ; 0224E238 0700000a
	mov      r0, #7                   ; 0224E23C 0700a0e3
	bl       Sub_022559E0             ; 0224E240 e61d00eb
	ldr      r1, [r7, #8]             ; 0224E244 081097e5
	mov      r2, #0xd                 ; 0224E248 0d20a0e3
	; func pointer
	ldr      r0, [pc, #0x1bc]         ; 0224E24C bc019fe5
	strb     r2, [r1, #0x40]          ; 0224E250 4020c1e5
	bl       Thunk_02246874           ; 0224E254 86e1ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 0224E258 f081bde8
.loc_0224E25C:
	mov      r8, #0x200               ; 0224E25C 028ca0e3
	mov      r0, r8                   ; 0224E260 0800a0e1
	bl       Sub_0225C298             ; 0224E264 0b3800eb
	cmp      r0, #0                   ; 0224E268 000050e3
	beq      .loc_0224E2C8            ; 0224E26C 1500000a
	ldrh     r0, [r7, #4]             ; 0224E270 b400d7e1
	cmp      r0, #0x91                ; 0224E274 910050e3
	bne      .loc_0224E2A0            ; 0224E278 0800001a
	ldr      r0, [r7, #8]             ; 0224E27C 080097e5
	ldrb     r0, [r0, #0x47]          ; 0224E280 4700d0e5
	cmp      r0, #0                   ; 0224E284 000050e3
	popne    {r4, r5, r6, r7, r8, pc} ; 0224E288 f081bd18
	mov      r0, #9                   ; 0224E28C 0900a0e3
	bl       Sub_022559E0             ; 0224E290 d21d00eb
	ldr      r0, [r7, #8]             ; 0224E294 080097e5
	strb     r6, [r0, #0x47]          ; 0224E298 4760c0e5
	pop      {r4, r5, r6, r7, r8, pc} ; 0224E29C f081bde8
.loc_0224E2A0:
	mov      r0, #0x13                ; 0224E2A0 1300a0e3
	bl       Sub_022559E0             ; 0224E2A4 cd1d00eb
	mov      r0, r4                   ; 0224E2A8 0400a0e1
	; func pointer
	ldr      r1, [pc, #0x160]         ; 0224E2AC 60119fe5
	mov      r2, r0                   ; 0224E2B0 0020a0e1
	mov      r3, #0x78                ; 0224E2B4 7830a0e3
	bl       Sub_0225D0B4             ; 0224E2B8 7d3b00eb
	ldr      r1, [r7, #8]             ; 0224E2BC 081097e5
	str      r0, [r1, #0x38]          ; 0224E2C0 380081e5
	pop      {r4, r5, r6, r7, r8, pc} ; 0224E2C4 f081bde8
.loc_0224E2C8:
	mov      r0, r8                   ; 0224E2C8 0800a0e1
	bl       Sub_0225C2D8             ; 0224E2CC 013800eb
	cmp      r0, #0                   ; 0224E2D0 000050e3
	ldrne    r0, [r7, #8]             ; 0224E2D4 08009715
	strbne   r4, [r0, #0x47]          ; 0224E2D8 4740c015
	popne    {r4, r5, r6, r7, r8, pc} ; 0224E2DC f081bd18
	mov      r8, #0x100               ; 0224E2E0 018ca0e3
	mov      r0, r8                   ; 0224E2E4 0800a0e1
	bl       Sub_0225C298             ; 0224E2E8 ea3700eb
	cmp      r0, #0                   ; 0224E2EC 000050e3
	beq      .loc_0224E34C            ; 0224E2F0 1500000a
	ldrh     r0, [r7, #4]             ; 0224E2F4 b400d7e1
	cmp      r0, #0                   ; 0224E2F8 000050e3
	bne      .loc_0224E324            ; 0224E2FC 0800001a
	ldr      r0, [r7, #8]             ; 0224E300 080097e5
	ldrb     r0, [r0, #0x47]          ; 0224E304 4700d0e5
	cmp      r0, #0                   ; 0224E308 000050e3
	popne    {r4, r5, r6, r7, r8, pc} ; 0224E30C f081bd18
	mov      r0, #9                   ; 0224E310 0900a0e3
	bl       Sub_022559E0             ; 0224E314 b11d00eb
	ldr      r0, [r7, #8]             ; 0224E318 080097e5
	strb     r6, [r0, #0x47]          ; 0224E31C 4760c0e5
	pop      {r4, r5, r6, r7, r8, pc} ; 0224E320 f081bde8
.loc_0224E324:
	mov      r0, #0x13                ; 0224E324 1300a0e3
	bl       Sub_022559E0             ; 0224E328 ac1d00eb
	mov      r0, r4                   ; 0224E32C 0400a0e1
	; func pointer
	ldr      r1, [pc, #0xe0]          ; 0224E330 e0109fe5
	mov      r2, r0                   ; 0224E334 0020a0e1
	mov      r3, #0x78                ; 0224E338 7830a0e3
	bl       Sub_0225D0B4             ; 0224E33C 5c3b00eb
	ldr      r1, [r7, #8]             ; 0224E340 081097e5
	str      r0, [r1, #0x38]          ; 0224E344 380081e5
	pop      {r4, r5, r6, r7, r8, pc} ; 0224E348 f081bde8
.loc_0224E34C:
	mov      r0, r8                   ; 0224E34C 0800a0e1
	bl       Sub_0225C2D8             ; 0224E350 e03700eb
	cmp      r0, #0                   ; 0224E354 000050e3
	ldrne    r0, [r7, #8]             ; 0224E358 08009715
	strbne   r4, [r0, #0x47]          ; 0224E35C 4740c015
	popne    {r4, r5, r6, r7, r8, pc} ; 0224E360 f081bd18
	mov      r8, #0x40                ; 0224E364 4080a0e3
	mov      r0, r8                   ; 0224E368 0800a0e1
	bl       Sub_0225C298             ; 0224E36C c93700eb
	cmp      r0, #0                   ; 0224E370 000050e3
	beq      .loc_0224E384            ; 0224E374 0200000a
	mov      r0, r6                   ; 0224E378 0600a0e1
	bl       Sub_0224FB34             ; 0224E37C ec0500eb
	pop      {r4, r5, r6, r7, r8, pc} ; 0224E380 f081bde8
.loc_0224E384:
	mov      r0, r8                   ; 0224E384 0800a0e1
	bl       Sub_0225C2D8             ; 0224E388 d23700eb
	cmp      r0, #0                   ; 0224E38C 000050e3
	ldrne    r0, [r7, #8]             ; 0224E390 08009715
	strbne   r4, [r0, #0x47]          ; 0224E394 4740c015
	popne    {r4, r5, r6, r7, r8, pc} ; 0224E398 f081bd18
	mov      r6, #0x80                ; 0224E39C 8060a0e3
	mov      r0, r6                   ; 0224E3A0 0600a0e1
	bl       Sub_0225C298             ; 0224E3A4 bb3700eb
	cmp      r0, #0                   ; 0224E3A8 000050e3
	beq      .loc_0224E3BC            ; 0224E3AC 0200000a
	mov      r0, #3                   ; 0224E3B0 0300a0e3
	bl       Sub_0224FB34             ; 0224E3B4 de0500eb
	pop      {r4, r5, r6, r7, r8, pc} ; 0224E3B8 f081bde8
.loc_0224E3BC:
	mov      r0, r6                   ; 0224E3BC 0600a0e1
	bl       Sub_0225C2D8             ; 0224E3C0 c43700eb
	cmp      r0, #0                   ; 0224E3C4 000050e3
	ldrne    r0, [r7, #8]             ; 0224E3C8 08009715
	strbne   r4, [r0, #0x47]          ; 0224E3CC 4740c015
	popne    {r4, r5, r6, r7, r8, pc} ; 0224E3D0 f081bd18
	mov      r0, #0x20                ; 0224E3D4 2000a0e3
	bl       Sub_0225C298             ; 0224E3D8 ae3700eb
	cmp      r0, #0                   ; 0224E3DC 000050e3
	beq      .loc_0224E3F0            ; 0224E3E0 0200000a
	mov      r0, r4                   ; 0224E3E4 0400a0e1
	bl       Sub_0224FB34             ; 0224E3E8 d10500eb
	pop      {r4, r5, r6, r7, r8, pc} ; 0224E3EC f081bde8
.loc_0224E3F0:
	mov      r0, #0x10                ; 0224E3F0 1000a0e3
	bl       Sub_0225C298             ; 0224E3F4 a73700eb
	cmp      r0, #0                   ; 0224E3F8 000050e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 0224E3FC f081bd08
	mov      r0, r5                   ; 0224E400 0500a0e1
	bl       Sub_0224FB34             ; 0224E404 ca0500eb
	pop      {r4, r5, r6, r7, r8, pc} ; 0224E408 f081bde8
	.word    0x02263FEC          ; 0224E40C
	; func pointer -> Sub_0224E8DC
	.word    0x0224E8DC          ; 0224E410
	; func pointer -> Sub_0224F870
	.word    0x0224F870          ; 0224E414
	; func pointer -> Sub_0224F7AC
	.word    0x0224F7AC          ; 0224E418


Sub_0224E41C::
; General logic (not yet identified)
; arm at 0x0224E41C, 0x84 bytes
; calls: Sub_02254E38, Sub_0224F4C8, Sub_0224EFB8, Sub_022559E0, Sub_0224FB08, Memcpy_0224FE4C, Sub_0224E4A0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0224E41C 10402de9
	bl       Sub_02254E38             ; 0224E420 841a00eb
	bl       Sub_0224F4C8             ; 0224E424 270400eb
	mov      r4, r0                   ; 0224E428 0040a0e1
	cmp      r4, #0xe                 ; 0224E42C 0e0054e3
	moveq    r0, #0                   ; 0224E430 0000a003
	popeq    {r4, pc}                 ; 0224E434 1080bd08
	bl       Sub_0224EFB8             ; 0224E438 de0200eb
	cmp      r0, #0                   ; 0224E43C 000050e3
	bne      .loc_0224E454            ; 0224E440 0300001a
	mov      r0, #9                   ; 0224E444 0900a0e3
	bl       Sub_022559E0             ; 0224E448 641d00eb
	mov      r0, #1                   ; 0224E44C 0100a0e3
	pop      {r4, pc}                 ; 0224E450 1080bde8
.loc_0224E454:
	mov      r0, r4                   ; 0224E454 0400a0e1
	bl       Sub_0224FB08             ; 0224E458 aa0500eb
	cmp      r4, #8                   ; 0224E45C 080054e3
	addls    pc, pc, r4, lsl #2       ; 0224E460 04f18f90
	b        .loc_0224E490            ; 0224E464 090000ea
.loc_0224E468:
	b        .loc_0224E490            ; 0224E468 080000ea
.loc_0224E46C:
	b        .loc_0224E490            ; 0224E46C 070000ea
.loc_0224E470:
	b        .loc_0224E48C            ; 0224E470 050000ea
.loc_0224E474:
	b        .loc_0224E48C            ; 0224E474 040000ea
.loc_0224E478:
	b        .loc_0224E490            ; 0224E478 040000ea
.loc_0224E47C:
	b        .loc_0224E490            ; 0224E47C 030000ea
.loc_0224E480:
	b        .loc_0224E490            ; 0224E480 020000ea
.loc_0224E484:
	b        .loc_0224E48C            ; 0224E484 000000ea
.loc_0224E488:
	b        .loc_0224E48C            ; 0224E488 ffffffea
.loc_0224E48C:
	bl       Memcpy_0224FE4C          ; 0224E48C 6e0600eb
.loc_0224E490:
	mov      r0, r4                   ; 0224E490 0400a0e1
	bl       Sub_0224E4A0             ; 0224E494 010000eb
	mov      r0, #1                   ; 0224E498 0100a0e3
	pop      {r4, pc}                 ; 0224E49C 1080bde8


Sub_0224E4A0::
; Contains a loop
; arm at 0x0224E4A0, 0x178 bytes
; calls: Sub_0224EFB8, Sub_022559E0, Sub_0224E618, Sub_0224E684, Sub_0224FDC4, Sub_0224FEF4, Display_02256C3C, Thunk_02246874 ...
; called from 2 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0224E4A0 18402de9
	sub      sp, sp, #4               ; 0224E4A4 04d04de2
	mov      r4, r0                   ; 0224E4A8 0040a0e1
	bl       Sub_0224EFB8             ; 0224E4AC c10200eb
	cmp      r0, #0                   ; 0224E4B0 000050e3
	bne      .loc_0224E4C8            ; 0224E4B4 0300001a
	mov      r0, #9                   ; 0224E4B8 0900a0e3
	bl       Sub_022559E0             ; 0224E4BC 471d00eb
	add      sp, sp, #4               ; 0224E4C0 04d08de2
	pop      {r3, r4, pc}             ; 0224E4C4 1880bde8
.loc_0224E4C8:
	cmp      r4, #8                   ; 0224E4C8 080054e3
	addls    pc, pc, r4, lsl #2       ; 0224E4CC 04f18f90
	b        .loc_0224E540            ; 0224E4D0 1a0000ea
.loc_0224E4D4:
	b        .loc_0224E540            ; 0224E4D4 190000ea
.loc_0224E4D8:
	b        .loc_0224E540            ; 0224E4D8 180000ea
.loc_0224E4DC:
	b        .loc_0224E4F8            ; 0224E4DC 050000ea
.loc_0224E4E0:
	b        .loc_0224E4F8            ; 0224E4E0 040000ea
.loc_0224E4E4:
	b        .loc_0224E540            ; 0224E4E4 150000ea
.loc_0224E4E8:
	b        .loc_0224E540            ; 0224E4E8 140000ea
.loc_0224E4EC:
	b        .loc_0224E540            ; 0224E4EC 130000ea
.loc_0224E4F0:
	b        .loc_0224E51C            ; 0224E4F0 090000ea
.loc_0224E4F4:
	b        .loc_0224E51C            ; 0224E4F4 080000ea
.loc_0224E4F8:
	mov      r0, #6                   ; 0224E4F8 0600a0e3
	bl       Sub_022559E0             ; 0224E4FC 371d00eb
	sub      r0, r4, #2               ; 0224E500 020044e2
	teq      r0, #1                   ; 0224E504 010030e3
	movne    r0, #1                   ; 0224E508 0100a013
	moveq    r0, #0                   ; 0224E50C 0000a003
	bl       Sub_0224E618             ; 0224E510 400000eb
	add      sp, sp, #4               ; 0224E514 04d08de2
	pop      {r3, r4, pc}             ; 0224E518 1880bde8
.loc_0224E51C:
	mov      r0, #6                   ; 0224E51C 0600a0e3
	bl       Sub_022559E0             ; 0224E520 2e1d00eb
	sub      r0, r4, #7               ; 0224E524 070044e2
	teq      r0, #1                   ; 0224E528 010030e3
	movne    r0, #1                   ; 0224E52C 0100a013
	moveq    r0, #0                   ; 0224E530 0000a003
	bl       Sub_0224E684             ; 0224E534 520000eb
	add      sp, sp, #4               ; 0224E538 04d08de2
	pop      {r3, r4, pc}             ; 0224E53C 1880bde8
.loc_0224E540:
	ldr      r0, [pc, #0xc0]          ; 0224E540 c0009fe5
	sub      r1, r4, #0xb             ; 0224E544 0b1044e2
	ldr      r0, [r0, #8]             ; 0224E548 080090e5
	cmp      r1, #1                   ; 0224E54C 010051e3
	strb     r4, [r0, #0x40]          ; 0224E550 4040c0e5
	bhi      .loc_0224E5B8            ; 0224E554 1700008a
	bl       Sub_0224FDC4             ; 0224E558 190600eb
	bl       Sub_0224FEF4             ; 0224E55C 640600eb
	cmp      r0, #0                   ; 0224E560 000050e3
	bne      .loc_0224E59C            ; 0224E564 0c00001a
	mov      r0, #9                   ; 0224E568 0900a0e3
	bl       Sub_022559E0             ; 0224E56C 1b1d00eb
	mov      r1, #1                   ; 0224E570 0110a0e3
	mov      ip, #0                   ; 0224E574 00c0a0e3
	mov      r2, r1                   ; 0224E578 0120a0e1
	sub      r3, r1, #2               ; 0224E57C 023041e2
	mov      r0, #6                   ; 0224E580 0600a0e3
	str      ip, [sp]                 ; 0224E584 00c08de5
	bl       Display_02256C3C         ; 0224E588 ab2100eb
	; func pointer
	ldr      r0, [pc, #0x78]          ; 0224E58C 78009fe5
	bl       Thunk_02246874           ; 0224E590 b7e0ffeb
	add      sp, sp, #4               ; 0224E594 04d08de2
	pop      {r3, r4, pc}             ; 0224E598 1880bde8
.loc_0224E59C:
	cmp      r4, #0xb                 ; 0224E59C 0b0054e3
	bne      .loc_0224E5B0            ; 0224E5A0 0200001a
	mov      r0, #6                   ; 0224E5A4 0600a0e3
.loc_0224E5A8:
	bl       Sub_022559E0             ; 0224E5A8 0c1d00eb
	b        .loc_0224E5F4            ; 0224E5AC 100000ea
.loc_0224E5B0:
	mov      r0, #0xe                 ; 0224E5B0 0e00a0e3
	b        .loc_0224E5A8            ; 0224E5B4 fbffffea
.loc_0224E5B8:
	cmp      r4, #0xd                 ; 0224E5B8 0d0054e3
	bne      .loc_0224E5CC            ; 0224E5BC 0200001a
	bl       Sub_0224FDC4             ; 0224E5C0 ff0500eb
	mov      r0, #7                   ; 0224E5C4 0700a0e3
	b        .loc_0224E5A8            ; 0224E5C8 f6ffffea
.loc_0224E5CC:
	mov      r0, #6                   ; 0224E5CC 0600a0e3
	bl       Sub_022559E0             ; 0224E5D0 021d00eb
	; ptr 0x0226006C
	ldr      r0, [pc, #0x34]          ; 0224E5D4 34009fe5
	ldrb     r0, [r0, r4]             ; 0224E5D8 0400d0e7
	bl       Memcpy_0224F744          ; 0224E5DC 580400eb
	mov      r2, r0                   ; 0224E5E0 0020a0e1
	mov      r0, #0                   ; 0224E5E4 0000a0e3
	mov      r1, #1                   ; 0224E5E8 0110a0e3
	bl       Sub_0224F044             ; 0224E5EC 940200eb
	bl       Sub_0224F318             ; 0224E5F0 480300eb
.loc_0224E5F4:
	bl       Sub_02254404             ; 0224E5F4 821700eb
	; func pointer
	ldr      r0, [pc, #0x14]          ; 0224E5F8 14009fe5
	bl       Thunk_02246874           ; 0224E5FC 9ce0ffeb
	add      sp, sp, #4               ; 0224E600 04d08de2
	pop      {r3, r4, pc}             ; 0224E604 1880bde8
	.word    0x02263FEC          ; 0224E608
	; func pointer -> Sub_0224FF94
	.word    0x0224FF94          ; 0224E60C
	.word    0x0226006C          ; 0224E610
	; func pointer -> Sub_0224E8DC
	.word    0x0224E8DC          ; 0224E614


Sub_0224E618::
; General logic (not yet identified)
; arm at 0x0224E618, 0x6C bytes
; calls: Sub_02254E38, Sub_02254E4C, Sub_02254E60, Sub_0224EC28
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224E618 38402de9
	mov      r4, r0                   ; 0224E61C 0040a0e1
	bl       Sub_02254E38             ; 0224E620 041a00eb
	ldrb     r1, [r0, #0xf5]          ; 0224E624 f510d0e5
	cmp      r1, r4                   ; 0224E628 040051e1
	popeq    {r3, r4, r5, pc}         ; 0224E62C 3880bd08
	cmp      r4, #0                   ; 0224E630 000054e3
	beq      .loc_0224E654            ; 0224E634 0600000a
	ldr      r0, [pc, #0x40]          ; 0224E638 40009fe5
	mov      r5, #1                   ; 0224E63C 0150a0e3
	ldr      r0, [r0, #8]             ; 0224E640 080090e5
	ldrb     r0, [r0, #0x43]          ; 0224E644 4300d0e5
	cmp      r0, #0                   ; 0224E648 000050e3
	moveq    r5, #0                   ; 0224E64C 0050a003
	b        .loc_0224E668            ; 0224E650 040000ea
.loc_0224E654:
	ldr      r1, [pc, #0x24]          ; 0224E654 24109fe5
	ldrb     r2, [r0, #0xf6]          ; 0224E658 f620d0e5
	ldr      r0, [r1, #8]             ; 0224E65C 080091e5
	mov      r5, #0                   ; 0224E660 0050a0e3
	strb     r2, [r0, #0x43]          ; 0224E664 4320c0e5
.loc_0224E668:
	mov      r0, r4                   ; 0224E668 0400a0e1
	bl       Sub_02254E4C             ; 0224E66C f61900eb
	mov      r0, r5                   ; 0224E670 0500a0e1
	bl       Sub_02254E60             ; 0224E674 f91900eb
	bl       Sub_0224EC28             ; 0224E678 6a0100eb
	pop      {r3, r4, r5, pc}         ; 0224E67C 3880bde8
	.word    0x02263FEC          ; 0224E680


Sub_0224E684::
; General logic (not yet identified)
; arm at 0x0224E684, 0x38 bytes
; calls: Sub_02254E38, Sub_02254E60, Sub_0224EC28
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0224E684 10402de9
	mov      r4, r0                   ; 0224E688 0040a0e1
	bl       Sub_02254E38             ; 0224E68C e91900eb
	ldrb     r0, [r0, #0xf6]          ; 0224E690 f600d0e5
	cmp      r0, r4                   ; 0224E694 040050e1
	popeq    {r4, pc}                 ; 0224E698 1080bd08
	ldr      r1, [pc, #0x14]          ; 0224E69C 14109fe5
	mov      r0, r4                   ; 0224E6A0 0400a0e1
	ldr      r1, [r1, #8]             ; 0224E6A4 081091e5
	strb     r4, [r1, #0x43]          ; 0224E6A8 4340c1e5
	bl       Sub_02254E60             ; 0224E6AC eb1900eb
	bl       Sub_0224EC28             ; 0224E6B0 5c0100eb
	pop      {r4, pc}                 ; 0224E6B4 1080bde8
	.word    0x02263FEC          ; 0224E6B8


Sub_0224E6BC::
; Uses multiply instructions
; arm at 0x0224E6BC, 0x220 bytes
; calls: Sub_022543CC, Sub_02242FF8, Sub_022543B8, Sub_0224EC28, Sub_022559E0, Sub_0224FA64, Sub_0225D0B4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224E6BC 38402de9
	ldr      r4, [pc, #0x204]         ; 0224E6C0 04429fe5
	ldr      r1, [r4, #8]             ; 0224E6C4 081094e5
	ldr      r0, [r1, #0x38]          ; 0224E6C8 380091e5
	cmp      r0, #0                   ; 0224E6CC 000050e3
	popne    {r3, r4, r5, pc}         ; 0224E6D0 3880bd18
	ldrb     r0, [r1, #0x41]          ; 0224E6D4 4100d1e5
	cmp      r0, #0                   ; 0224E6D8 000050e3
	subne    r0, r0, #1               ; 0224E6DC 01004012
	strbne   r0, [r1, #0x41]          ; 0224E6E0 4100c115
	bl       Sub_022543CC             ; 0224E6E4 381700eb
	cmp      r0, #7                   ; 0224E6E8 070050e3
	addls    pc, pc, r0, lsl #2       ; 0224E6EC 00f18f90
	pop      {r3, r4, r5, pc}         ; 0224E6F0 3880bde8
.loc_0224E6F4:
	pop      {r3, r4, r5, pc}         ; 0224E6F4 3880bde8
.loc_0224E6F8:
	b        .loc_0224E714            ; 0224E6F8 050000ea
.loc_0224E6FC:
	b        .loc_0224E724            ; 0224E6FC 080000ea
.loc_0224E700:
	b        .loc_0224E76C            ; 0224E700 190000ea
.loc_0224E704:
	b        .loc_0224E804            ; 0224E704 3e0000ea
.loc_0224E708:
	b        .loc_0224E8BC            ; 0224E708 6b0000ea
.loc_0224E70C:
	b        .loc_0224E860            ; 0224E70C 530000ea
.loc_0224E710:
	b        .loc_0224E8BC            ; 0224E710 690000ea
.loc_0224E714:
	ldr      r0, [r4, #8]             ; 0224E714 080094e5
	mov      r1, #1                   ; 0224E718 0110a0e3
	strb     r1, [r0, #0x45]          ; 0224E71C 4510c0e5
	pop      {r3, r4, r5, pc}         ; 0224E720 3880bde8
.loc_0224E724:
	ldr      r0, [r4, #8]             ; 0224E724 080094e5
	ldrb     r0, [r0, #0x41]          ; 0224E728 4100d0e5
	cmp      r0, #0                   ; 0224E72C 000050e3
	popne    {r3, r4, r5, pc}         ; 0224E730 3880bd18
	bl       Sub_02242FF8             ; 0224E734 2fd2ffeb
	bl       Sub_022543B8             ; 0224E738 1e1700eb
	mov      r1, #0x91                ; 0224E73C 9110a0e3
	mul      r1, r0, r1               ; 0224E740 900101e0
	ldr      r2, [pc, #0x184]         ; 0224E744 84219fe5
	lsr      r0, r1, #0x1f            ; 0224E748 a10fa0e1
	smull    r1, r3, r2, r1           ; 0224E74C 9211c3e0
	add      r3, r0, r3, asr #1       ; 0224E750 c33080e0
	strh     r3, [r4, #4]             ; 0224E754 b430c4e1
	bl       Sub_0224EC28             ; 0224E758 320100eb
	ldr      r0, [r4, #8]             ; 0224E75C 080094e5
	mov      r1, #4                   ; 0224E760 0410a0e3
	strb     r1, [r0, #0x41]          ; 0224E764 4110c0e5
	pop      {r3, r4, r5, pc}         ; 0224E768 3880bde8
.loc_0224E76C:
	ldr      r0, [r4, #8]             ; 0224E76C 080094e5
	mov      r5, #0                   ; 0224E770 0050a0e3
	strb     r5, [r0, #0x45]          ; 0224E774 4550c0e5
	bl       Sub_022543B8             ; 0224E778 0e1700eb
	mov      r1, #0x91                ; 0224E77C 9110a0e3
	mul      r1, r0, r1               ; 0224E780 900101e0
	ldr      r2, [pc, #0x144]         ; 0224E784 44219fe5
	lsr      r0, r1, #0x1f            ; 0224E788 a10fa0e1
	smull    r1, r3, r2, r1           ; 0224E78C 9211c3e0
	add      r3, r0, r3, asr #1       ; 0224E790 c33080e0
	strh     r3, [r4, #4]             ; 0224E794 b430c4e1
	mov      r0, #0x13                ; 0224E798 1300a0e3
	bl       Sub_022559E0             ; 0224E79C 8f1c00eb
	bl       Sub_0224EC28             ; 0224E7A0 200100eb
	ldrh     r0, [r4, #4]             ; 0224E7A4 b400d4e1
	mov      r1, #0x1d                ; 0224E7A8 1d10a0e3
	bl       Math_020012F4            ; 0224E7AC d0caf6eb
	cmp      r0, #0                   ; 0224E7B0 000050e3
	bne      .loc_0224E7C0            ; 0224E7B4 0100001a
	bl       Sub_0224FA64             ; 0224E7B8 a90400eb
	pop      {r3, r4, r5, pc}         ; 0224E7BC 3880bde8
.loc_0224E7C0:
	cmp      r0, #0x10                ; 0224E7C0 100050e3
	mov      r3, #0x78                ; 0224E7C4 7830a0e3
	bge      .loc_0224E7E8            ; 0224E7C8 060000aa
	; func pointer
	ldr      r1, [pc, #0x100]         ; 0224E7CC 00119fe5
	mov      r0, r5                   ; 0224E7D0 0500a0e1
	mov      r2, r5                   ; 0224E7D4 0520a0e1
	bl       Sub_0225D0B4             ; 0224E7D8 353a00eb
	ldr      r1, [r4, #8]             ; 0224E7DC 081094e5
	str      r0, [r1, #0x38]          ; 0224E7E0 380081e5
	pop      {r3, r4, r5, pc}         ; 0224E7E4 3880bde8
.loc_0224E7E8:
	; func pointer
	ldr      r1, [pc, #0xe8]          ; 0224E7E8 e8109fe5
	mov      r0, r5                   ; 0224E7EC 0500a0e1
	mov      r2, r5                   ; 0224E7F0 0520a0e1
	bl       Sub_0225D0B4             ; 0224E7F4 2e3a00eb
	ldr      r1, [r4, #8]             ; 0224E7F8 081094e5
	str      r0, [r1, #0x38]          ; 0224E7FC 380081e5
	pop      {r3, r4, r5, pc}         ; 0224E800 3880bde8
.loc_0224E804:
	ldrh     r0, [r4, #4]             ; 0224E804 b400d4e1
	cmp      r0, #0                   ; 0224E808 000050e3
	bne      .loc_0224E838            ; 0224E80C 0900001a
	ldr      r0, [r4, #8]             ; 0224E810 080094e5
	ldrb     r0, [r0, #0x46]          ; 0224E814 4600d0e5
	cmp      r0, #0                   ; 0224E818 000050e3
	popne    {r3, r4, r5, pc}         ; 0224E81C 3880bd18
	mov      r0, #9                   ; 0224E820 0900a0e3
	bl       Sub_022559E0             ; 0224E824 6d1c00eb
	ldr      r0, [r4, #8]             ; 0224E828 080094e5
	mov      r1, #1                   ; 0224E82C 0110a0e3
	strb     r1, [r0, #0x46]          ; 0224E830 4610c0e5
	pop      {r3, r4, r5, pc}         ; 0224E834 3880bde8
.loc_0224E838:
	mov      r0, #0x13                ; 0224E838 1300a0e3
	bl       Sub_022559E0             ; 0224E83C 671c00eb
	mov      r0, #0                   ; 0224E840 0000a0e3
	; func pointer
	ldr      r1, [pc, #0x88]          ; 0224E844 88109fe5
	mov      r2, r0                   ; 0224E848 0020a0e1
	mov      r3, #0x78                ; 0224E84C 7830a0e3
	bl       Sub_0225D0B4             ; 0224E850 173a00eb
	ldr      r1, [r4, #8]             ; 0224E854 081094e5
	str      r0, [r1, #0x38]          ; 0224E858 380081e5
	pop      {r3, r4, r5, pc}         ; 0224E85C 3880bde8
.loc_0224E860:
	ldrh     r0, [r4, #4]             ; 0224E860 b400d4e1
	cmp      r0, #0x91                ; 0224E864 910050e3
	bne      .loc_0224E894            ; 0224E868 0900001a
	ldr      r0, [r4, #8]             ; 0224E86C 080094e5
	ldrb     r0, [r0, #0x46]          ; 0224E870 4600d0e5
	cmp      r0, #0                   ; 0224E874 000050e3
	popne    {r3, r4, r5, pc}         ; 0224E878 3880bd18
	mov      r0, #9                   ; 0224E87C 0900a0e3
	bl       Sub_022559E0             ; 0224E880 561c00eb
	ldr      r0, [r4, #8]             ; 0224E884 080094e5
	mov      r1, #1                   ; 0224E888 0110a0e3
	strb     r1, [r0, #0x46]          ; 0224E88C 4610c0e5
	pop      {r3, r4, r5, pc}         ; 0224E890 3880bde8
.loc_0224E894:
	mov      r0, #0x13                ; 0224E894 1300a0e3
	bl       Sub_022559E0             ; 0224E898 501c00eb
	mov      r0, #0                   ; 0224E89C 0000a0e3
	; func pointer
	ldr      r1, [pc, #0x30]          ; 0224E8A0 30109fe5
	mov      r2, r0                   ; 0224E8A4 0020a0e1
	mov      r3, #0x78                ; 0224E8A8 7830a0e3
	bl       Sub_0225D0B4             ; 0224E8AC 003a00eb
	ldr      r1, [r4, #8]             ; 0224E8B0 081094e5
	str      r0, [r1, #0x38]          ; 0224E8B4 380081e5
	pop      {r3, r4, r5, pc}         ; 0224E8B8 3880bde8
.loc_0224E8BC:
	ldr      r0, [r4, #8]             ; 0224E8BC 080094e5
	mov      r1, #0                   ; 0224E8C0 0010a0e3
	strb     r1, [r0, #0x46]          ; 0224E8C4 4610c0e5
	pop      {r3, r4, r5, pc}         ; 0224E8C8 3880bde8
	.word    0x02263FEC          ; 0224E8CC
	.word    0x094F2095          ; 0224E8D0
	; func pointer -> Sub_0224F7AC
	.word    0x0224F7AC          ; 0224E8D4
	; func pointer -> Sub_0224F870
	.word    0x0224F870          ; 0224E8D8


Sub_0224E8DC::
; General logic (not yet identified)
; arm at 0x0224E8DC, 0x20 bytes
; calls: Sub_02254404, Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224E8DC 08402de9
	bl       Sub_02254404             ; 0224E8E0 c71600eb
	mov      r0, #8                   ; 0224E8E4 0800a0e3
	bl       Sub_0225B1C4             ; 0224E8E8 353200eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224E8EC 04009fe5
	bl       Thunk_02246874           ; 0224E8F0 dfdfffeb
	pop      {r3, pc}                 ; 0224E8F4 0880bde8
	; func pointer -> Display_0224E8FC
	.word    0x0224E8FC          ; 0224E8F8


Display_0224E8FC::
; General logic (not yet identified)
; arm at 0x0224E8FC, 0x58 bytes, class: display
; calls: Sub_0225AFB4, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0224E8FC 70402de9
	mov      r6, #1                   ; 0224E900 0160a0e3
	mov      r0, r6                   ; 0224E904 0600a0e1
	bl       Sub_0225AFB4             ; 0224E908 a93100eb
	cmp      r0, #0                   ; 0224E90C 000050e3
	popne    {r4, r5, r6, pc}         ; 0224E910 7080bd18
	mov      r5, #3                   ; 0224E914 0350a0e3
	mov      r4, #8                   ; 0224E918 0840a0e3
	mov      r0, r5                   ; 0224E91C 0500a0e1
	mov      r1, r6                   ; 0224E920 0610a0e1
	mov      r2, r6                   ; 0224E924 0620a0e1
	mov      r3, r4                   ; 0224E928 0430a0e1
	bl       Display_0225AFD8         ; 0224E92C a93100eb
	mov      r0, r5                   ; 0224E930 0500a0e1
	mov      r3, r4                   ; 0224E934 0430a0e1
	mov      r1, #0                   ; 0224E938 0010a0e3
	mov      r2, #0x1d                ; 0224E93C 1d20a0e3
	bl       Display_0225AFD8         ; 0224E940 a43100eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224E944 04009fe5
	bl       Thunk_02246874           ; 0224E948 c9dfffeb
	pop      {r4, r5, r6, pc}         ; 0224E94C 7080bde8
	; func pointer -> UiYbObjMain_0224E954
	.word    0x0224E954          ; 0224E950


UiYbObjMain_0224E954::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; References strings: "char/ybObjMain.ncl.l"
; Contains a loop
; arm at 0x0224E954, 0x2D4 bytes, class: display
; calls: Sub_0225AFB4, Thunk_0225D178, Sub_0225C96C, Sub_02254380, Sub_0225B6DC, Sub_02242FF8, Sub_02242B88, Sub_022540F8 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0224E954 f8402de9
	mov      r7, #1                   ; 0224E958 0170a0e3
	ldr      r6, [pc, #0x298]         ; 0224E95C 98629fe5
	mov      r0, r7                   ; 0224E960 0700a0e1
	mov      r4, #0                   ; 0224E964 0040a0e3
	bl       Sub_0225AFB4             ; 0224E968 913100eb
	cmp      r0, #0                   ; 0224E96C 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 0224E970 f880bd18
	mov      r5, r4                   ; 0224E974 0450a0e1
	mov      r0, r5                   ; 0224E978 0500a0e1
	bl       Sub_0225AFB4             ; 0224E97C 8c3100eb
	cmp      r0, #0                   ; 0224E980 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 0224E984 f880bd18
	ldr      r1, [r6, #8]             ; 0224E988 081096e5
	mov      r0, r5                   ; 0224E98C 0500a0e1
	ldr      r1, [r1]                 ; 0224E990 001091e5
	bl       Thunk_0225D178           ; 0224E994 f73900eb
	ldr      r1, [r6, #8]             ; 0224E998 081096e5
	mov      r0, r7                   ; 0224E99C 0700a0e1
	ldr      r1, [r1, #0x3c]          ; 0224E9A0 3c1091e5
	bl       Thunk_0225D178           ; 0224E9A4 f33900eb
.loc_0224E9A8:
	ldr      r0, [r6, #8]             ; 0224E9A8 080096e5
	add      r0, r0, r5, lsl #2       ; 0224E9AC 050180e0
	ldr      r0, [r0, #0x18]          ; 0224E9B0 180090e5
	bl       Sub_0225C96C             ; 0224E9B4 ec3700eb
	add      r5, r5, #1               ; 0224E9B8 015085e2
	cmp      r5, #7                   ; 0224E9BC 070055e3
	blt      .loc_0224E9A8            ; 0224E9C0 f8ffffba
	ldr      r0, [r6, #8]             ; 0224E9C4 080096e5
	ldr      r0, [r0, #0x34]          ; 0224E9C8 340090e5
	cmp      r0, #0                   ; 0224E9CC 000050e3
	beq      .loc_0224E9D8            ; 0224E9D0 0000000a
	bl       Sub_0225C96C             ; 0224E9D4 e43700eb
.loc_0224E9D8:
	bl       Sub_02254380             ; 0224E9D8 681600eb
	mov      r0, #0                   ; 0224E9DC 0000a0e3
	bl       Sub_0225B6DC             ; 0224E9E0 3d3300eb
	bl       Sub_02242FF8             ; 0224E9E4 83d1ffeb
	ldr      r0, [r6, #8]             ; 0224E9E8 080096e5
	ldrb     r0, [r0, #0x40]          ; 0224E9EC 4000d0e5
	cmp      r0, #0xc                 ; 0224E9F0 0c0050e3
	beq      .loc_0224E9FC            ; 0224E9F4 0000000a
	bl       Sub_02242B88             ; 0224E9F8 62d0ffeb
.loc_0224E9FC:
	bl       Sub_022540F8             ; 0224E9FC bd1500eb
	ldr      r0, [r6, #8]             ; 0224EA00 080096e5
	ldr      r0, [r0, #8]             ; 0224EA04 080090e5
	bl       Sub_0225A69C             ; 0224EA08 232f00eb
	mov      r5, #0                   ; 0224EA0C 0050a0e3
.loc_0224EA10:
	ldr      r0, [r6, #8]             ; 0224EA10 080096e5
	add      r0, r0, r5, lsl #2       ; 0224EA14 050180e0
	ldr      r0, [r0, #0xc]           ; 0224EA18 0c0090e5
	bl       Sub_0225A69C             ; 0224EA1C 1e2f00eb
	add      r5, r5, #1               ; 0224EA20 015085e2
	cmp      r5, #2                   ; 0224EA24 020055e3
	blt      .loc_0224EA10            ; 0224EA28 f8ffffba
	; string "char/ybObjMain.ncl.l"
	ldr      r0, [pc, #0x1cc]         ; 0224EA2C cc019fe5
	; func pointer
	ldr      r1, [pc, #0x1cc]         ; 0224EA30 cc119fe5
	bl       UiSub_02242C24           ; 0224EA34 7ad0ffeb
	mov      r5, #1                   ; 0224EA38 0150a0e3
	mov      r0, r5                   ; 0224EA3C 0500a0e1
	mov      r1, r5                   ; 0224EA40 0510a0e1
	bl       GxDispLayersOff          ; 0224EA44 1e3400eb
	mov      r0, r4                   ; 0224EA48 0400a0e1
	mov      r1, #0x1d                ; 0224EA4C 1d10a0e3
	bl       GxDispLayersOff          ; 0224EA50 1b3400eb
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x1ac]         ; 0224EA54 ac019fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r4, [r0]                 ; 0224EA58 004080e5
	sub      r1, r0, #4               ; 0224EA5C 041040e2
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r4, [r0, #8]             ; 0224EA60 084080e5
	ldrh     r0, [r1]                 ; 0224EA64 b000d1e1
	and      r0, r0, #0x43            ; 0224EA68 430000e2
	orr      r0, r0, #0xe10           ; 0224EA6C e10e80e3
	strh     r0, [r1]                 ; 0224EA70 b000c1e1
	ldr      r0, [r6, #8]             ; 0224EA74 080096e5
	ldrb     r0, [r0, #0x40]          ; 0224EA78 4000d0e5
	cmp      r0, #0xd                 ; 0224EA7C 0d0050e3
	addls    pc, pc, r0, lsl #2       ; 0224EA80 00f18f90
	b        .loc_0224EBF0            ; 0224EA84 590000ea
.loc_0224EA88:
	b        .loc_0224EAC0            ; 0224EA88 0c0000ea
.loc_0224EA8C:
	b        .loc_0224EAC0            ; 0224EA8C 0b0000ea
.loc_0224EA90:
	b        .loc_0224EBF0            ; 0224EA90 560000ea
.loc_0224EA94:
	b        .loc_0224EBF0            ; 0224EA94 550000ea
.loc_0224EA98:
	b        .loc_0224EADC            ; 0224EA98 0f0000ea
.loc_0224EA9C:
	b        .loc_0224EADC            ; 0224EA9C 0e0000ea
.loc_0224EAA0:
	b        .loc_0224EADC            ; 0224EAA0 0d0000ea
.loc_0224EAA4:
	b        .loc_0224EBF0            ; 0224EAA4 510000ea
.loc_0224EAA8:
	b        .loc_0224EBF0            ; 0224EAA8 500000ea
.loc_0224EAAC:
	b        .loc_0224EADC            ; 0224EAAC 0a0000ea
.loc_0224EAB0:
	b        .loc_0224EADC            ; 0224EAB0 090000ea
.loc_0224EAB4:
	b        .loc_0224EB08            ; 0224EAB4 130000ea
.loc_0224EAB8:
	b        .loc_0224EB9C            ; 0224EAB8 370000ea
.loc_0224EABC:
	b        .loc_0224EBB0            ; 0224EABC 3b0000ea
.loc_0224EAC0:
	mov      r1, r4                   ; 0224EAC0 0410a0e1
	bl       Sub_022468C0             ; 0224EAC4 7ddfffeb
	mov      r1, r4                   ; 0224EAC8 0410a0e1
	mov      r0, #2                   ; 0224EACC 0200a0e3
	bl       Sub_02246884             ; 0224EAD0 6bdfffeb
	; func pointer
	ldr      r0, [pc, #0x130]         ; 0224EAD4 30019fe5
	b        .loc_0224EBEC            ; 0224EAD8 430000ea
.loc_0224EADC:
	sub      r5, r0, #4               ; 0224EADC 045040e2
	cmp      r0, #9                   ; 0224EAE0 090050e3
	subhs    r5, r5, #2               ; 0224EAE4 02504522
	mov      r1, r4                   ; 0224EAE8 0410a0e1
	mov      r0, #2                   ; 0224EAEC 0200a0e3
	bl       Sub_02246884             ; 0224EAF0 63dfffeb
	mov      r0, r5                   ; 0224EAF4 0500a0e1
	mov      r1, r4                   ; 0224EAF8 0410a0e1
	bl       Sub_022468C0             ; 0224EAFC 6fdfffeb
	; func pointer
	ldr      r0, [pc, #0x108]         ; 0224EB00 08019fe5
	b        .loc_0224EBEC            ; 0224EB04 380000ea
.loc_0224EB08:
	bl       Sub_02254E38             ; 0224EB08 ca1800eb
	mov      r6, r0                   ; 0224EB0C 0060a0e1
	add      r0, r6, #0xf0            ; 0224EB10 f00086e2
	bl       Memcpy_0205FA14          ; 0224EB14 be43f8eb
	strb     r0, [r6, #0xd0]          ; 0224EB18 d000c6e5
	ldrb     r0, [r6, #0xf5]          ; 0224EB1C f500d6e5
	cmp      r0, #0                   ; 0224EB20 000050e3
	beq      .loc_0224EB60            ; 0224EB24 0d00000a
	mov      r5, #4                   ; 0224EB28 0450a0e3
	mov      r1, r4                   ; 0224EB2C 0410a0e1
	mov      r2, r5                   ; 0224EB30 0520a0e1
	add      r0, r6, #0xc0            ; 0224EB34 c00086e2
	bl       MiCpuFill8               ; 0224EB38 12e5f6eb
	mov      r1, r4                   ; 0224EB3C 0410a0e1
	mov      r2, r5                   ; 0224EB40 0520a0e1
	add      r0, r6, #0xc4            ; 0224EB44 c40086e2
	bl       MiCpuFill8               ; 0224EB48 0ee5f6eb
	mov      r1, r4                   ; 0224EB4C 0410a0e1
	mov      r2, r5                   ; 0224EB50 0520a0e1
	add      r0, r6, #0xf0            ; 0224EB54 f00086e2
	bl       MiCpuFill8               ; 0224EB58 0ae5f6eb
	strb     r4, [r6, #0xd0]          ; 0224EB5C d040c6e5
.loc_0224EB60:
	ldrb     r0, [r6, #0xf6]          ; 0224EB60 f600d6e5
	cmp      r0, #0                   ; 0224EB64 000050e3
	beq      .loc_0224EB7C            ; 0224EB68 0300000a
	add      r0, r6, #0xc8            ; 0224EB6C c80086e2
	mov      r1, #0                   ; 0224EB70 0010a0e3
	mov      r2, #8                   ; 0224EB74 0820a0e3
	bl       MiCpuFill8               ; 0224EB78 02e5f6eb
.loc_0224EB7C:
	mov      r1, r4                   ; 0224EB7C 0410a0e1
	mov      r0, #2                   ; 0224EB80 0200a0e3
	bl       Sub_02246884             ; 0224EB84 3edfffeb
	mov      r0, r4                   ; 0224EB88 0400a0e1
	mov      r1, r4                   ; 0224EB8C 0410a0e1
	bl       Sub_022468C0             ; 0224EB90 4adfffeb
	; func pointer
	ldr      r0, [pc, #0x78]          ; 0224EB94 78009fe5
	b        .loc_0224EBEC            ; 0224EB98 130000ea
.loc_0224EB9C:
	mov      r0, r4                   ; 0224EB9C 0400a0e1
	mov      r1, r4                   ; 0224EBA0 0410a0e1
	bl       Sub_02246884             ; 0224EBA4 36dfffeb
	; func pointer
	ldr      r0, [pc, #0x68]          ; 0224EBA8 68009fe5
	b        .loc_0224EBEC            ; 0224EBAC 0e0000ea
.loc_0224EBB0:
	ldrb     r0, [r6, #1]             ; 0224EBB0 0100d6e5
	cmp      r0, #0                   ; 0224EBB4 000050e3
	bne      .loc_0224EBD0            ; 0224EBB8 0400001a
	mov      r1, r5                   ; 0224EBBC 0510a0e1
	mov      r0, #2                   ; 0224EBC0 0200a0e3
	bl       Sub_02246884             ; 0224EBC4 2edfffeb
	; func pointer
	ldr      r0, [pc, #0x4c]          ; 0224EBC8 4c009fe5
	b        .loc_0224EBEC            ; 0224EBCC 060000ea
.loc_0224EBD0:
	bl       Sub_02254E38             ; 0224EBD0 981800eb
	ldrb     r0, [r0, #0xf4]          ; 0224EBD4 f400d0e5
	bl       Sub_02255240             ; 0224EBD8 981900eb
	mov      r0, r4                   ; 0224EBDC 0400a0e1
	mov      r1, r5                   ; 0224EBE0 0510a0e1
	bl       Sub_02246884             ; 0224EBE4 26dfffeb
	; func pointer
	ldr      r0, [pc, #0x30]          ; 0224EBE8 30009fe5
.loc_0224EBEC:
	bl       Thunk_02246874           ; 0224EBEC 20dfffeb
.loc_0224EBF0:
	ldr      r0, [pc, #0x2c]          ; 0224EBF0 2c009fe5
	bl       Sub_0225BE6C             ; 0224EBF4 9c3400eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0224EBF8 f880bde8
	.word    0x02263FEC          ; 0224EBFC
	; ptr to string "char/ybObjMain.ncl.l"
	.word    0x02260FE8          ; 0224EC00
	.word    0x02002500          ; 0224EC04
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000010          ; 0224EC08
	; func pointer -> Sub_0224BFBC
	.word    0x0224BFBC          ; 0224EC0C
	; func pointer -> WifiSetup_0224CABC
	.word    0x0224CABC          ; 0224EC10
	; func pointer -> Sub_02252B94
	.word    0x02252B94          ; 0224EC14
	; func pointer -> Display_02250004
	.word    0x02250004          ; 0224EC18
	; func pointer -> Sub_022516C4
	.word    0x022516C4          ; 0224EC1C
	; func pointer -> Sub_022523CC
	.word    0x022523CC          ; 0224EC20
	.word    0x02263FF4          ; 0224EC24


Sub_0224EC28::
; Contains a loop
; arm at 0x0224EC28, 0xBC bytes
; calls: Sub_0225B948, Sub_0224ECE4, Memcpy_0225413C, Sub_0224EE84, Sub_02254124, Sub_0225B9F8, Sub_0224F318
; called from 8 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0224EC28 70402de9
	ldr      r4, [pc, #0xa8]          ; 0224EC2C a8409fe5
	mov      r1, #0x1d                ; 0224EC30 1d10a0e3
	ldrh     r0, [r4, #4]             ; 0224EC34 b400d4e1
	bl       Math_020012B8            ; 0224EC38 9ec9f6eb
	ldr      r1, [r4, #8]             ; 0224EC3C 081094e5
	mov      r4, r0                   ; 0224EC40 0040a0e1
	mov      r6, #0                   ; 0224EC44 0060a0e3
	ldr      r0, [r1, #0x14]          ; 0224EC48 140091e5
	mov      r1, r6                   ; 0224EC4C 0610a0e1
	bl       Sub_0225B948             ; 0224EC50 3c3300eb
	mov      r5, r4                   ; 0224EC54 0450a0e1
.loc_0224EC58:
	mov      r0, r5                   ; 0224EC58 0500a0e1
	mov      r1, r6                   ; 0224EC5C 0610a0e1
	bl       Sub_0224ECE4             ; 0224EC60 1f0000eb
	add      r6, r6, #1               ; 0224EC64 016086e2
	cmp      r6, #5                   ; 0224EC68 050056e3
	add      r5, r5, #1               ; 0224EC6C 015085e2
	blt      .loc_0224EC58            ; 0224EC70 f8ffffba
	ldr      r0, [pc, #0x60]          ; 0224EC74 60009fe5
	; ptr 0x02260086
	ldr      r1, [pc, #0x60]          ; 0224EC78 60109fe5
	lsl      r2, r4, #1               ; 0224EC7C 8420a0e1
	ldr      r3, [r0, #8]             ; 0224EC80 083090e5
	ldrh     r0, [r1, r2]             ; 0224EC84 b20091e1
	ldr      r2, [r3, #8]             ; 0224EC88 082093e5
	mov      r5, #0                   ; 0224EC8C 0050a0e3
	mov      r1, r5                   ; 0224EC90 0510a0e1
	add      r0, r2, r0, lsl #1       ; 0224EC94 800082e0
	mov      r2, #0x1e                ; 0224EC98 1e20a0e3
	mov      r3, #0x13                ; 0224EC9C 1330a0e3
	bl       Memcpy_0225413C          ; 0224ECA0 251500eb
.loc_0224ECA4:
	mov      r0, r4                   ; 0224ECA4 0400a0e1
	mov      r1, r5                   ; 0224ECA8 0510a0e1
	bl       Sub_0224EE84             ; 0224ECAC 740000eb
	add      r5, r5, #1               ; 0224ECB0 015085e2
	cmp      r5, #5                   ; 0224ECB4 050055e3
	add      r4, r4, #1               ; 0224ECB8 014084e2
	blt      .loc_0224ECA4            ; 0224ECBC f8ffffba
	bl       Sub_02254124             ; 0224ECC0 171500eb
	ldr      r0, [pc, #0x10]          ; 0224ECC4 10009fe5
	ldr      r0, [r0, #8]             ; 0224ECC8 080090e5
	ldr      r0, [r0, #0x14]          ; 0224ECCC 140090e5
	bl       Sub_0225B9F8             ; 0224ECD0 483300eb
	bl       Sub_0224F318             ; 0224ECD4 8f0100eb
	pop      {r4, r5, r6, pc}         ; 0224ECD8 7080bde8
	.word    0x02263FEC          ; 0224ECDC
	.word    0x02260086          ; 0224ECE0


Sub_0224ECE4::
; General logic (not yet identified)
; arm at 0x0224ECE4, 0x1A0 bytes
; calls: Sub_02254E38, Sub_0224F134, UiFormatIpAddress
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0224ECE4 78402de9
	sub      sp, sp, #0x24            ; 0224ECE8 24d04de2
	mov      r6, r0                   ; 0224ECEC 0060a0e1
	mov      r5, r1                   ; 0224ECF0 0150a0e1
	bl       Sub_02254E38             ; 0224ECF4 4f1800eb
	cmp      r6, #8                   ; 0224ECF8 080056e3
	addls    pc, pc, r6, lsl #2       ; 0224ECFC 06f18f90
	b        .loc_0224EE7C            ; 0224ED00 5d0000ea
.loc_0224ED04:
	b        .loc_0224ED28            ; 0224ED04 070000ea
.loc_0224ED08:
	b        .loc_0224ED3C            ; 0224ED08 0b0000ea
.loc_0224ED0C:
	b        .loc_0224EE7C            ; 0224ED0C 5a0000ea
.loc_0224ED10:
	b        .loc_0224EDD0            ; 0224ED10 2e0000ea
.loc_0224ED14:
	b        .loc_0224EDF4            ; 0224ED14 360000ea
.loc_0224ED18:
	b        .loc_0224EE18            ; 0224ED18 3e0000ea
.loc_0224ED1C:
	b        .loc_0224EE7C            ; 0224ED1C 560000ea
.loc_0224ED20:
	b        .loc_0224EE3C            ; 0224ED20 450000ea
.loc_0224ED24:
	b        .loc_0224EE60            ; 0224ED24 4d0000ea
.loc_0224ED28:
	mov      r1, r5                   ; 0224ED28 0510a0e1
	add      r0, r0, #0x40            ; 0224ED2C 400080e2
	bl       Sub_0224F134             ; 0224ED30 ff0000eb
	add      sp, sp, #0x24            ; 0224ED34 24d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0224ED38 7880bde8
.loc_0224ED3C:
	ldrb     r1, [r0, #0xe6]          ; 0224ED3C e610d0e5
	lsl      r1, r1, #0x1e            ; 0224ED40 011fa0e1
	lsr      r1, r1, #0x1e            ; 0224ED44 211fa0e1
	cmp      r1, #3                   ; 0224ED48 030051e3
	addls    pc, pc, r1, lsl #2       ; 0224ED4C 01f18f90
	b        .loc_0224ED80            ; 0224ED50 0a0000ea
.loc_0224ED54:
	b        .loc_0224ED64            ; 0224ED54 020000ea
.loc_0224ED58:
	b        .loc_0224ED6C            ; 0224ED58 030000ea
.loc_0224ED5C:
	b        .loc_0224ED74            ; 0224ED5C 040000ea
.loc_0224ED60:
	b        .loc_0224ED7C            ; 0224ED60 050000ea
.loc_0224ED64:
	add      sp, sp, #0x24            ; 0224ED64 24d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0224ED68 7880bde8
.loc_0224ED6C:
	mov      r4, #0xa                 ; 0224ED6C 0a40a0e3
	b        .loc_0224ED80            ; 0224ED70 020000ea
.loc_0224ED74:
	mov      r4, #0x1a                ; 0224ED74 1a40a0e3
	b        .loc_0224ED80            ; 0224ED78 000000ea
.loc_0224ED7C:
	mov      r4, #0x20                ; 0224ED7C 2040a0e3
.loc_0224ED80:
	ldrb     r0, [r0, #0xe6]          ; 0224ED80 e600d0e5
	add      r6, sp, #0               ; 0224ED84 00608de2
	mov      r1, #0                   ; 0224ED88 0010a0e3
	lsl      r0, r0, #0x18            ; 0224ED8C 000ca0e1
	lsr      r0, r0, #0x1a            ; 0224ED90 200da0e1
	cmp      r0, #1                   ; 0224ED94 010050e3
	addeq    r0, r4, r4, lsr #31      ; 0224ED98 a40f8400
	asreq    r4, r0, #1               ; 0224ED9C c040a001
	mov      r0, r6                   ; 0224EDA0 0600a0e1
	mov      r2, #0x21                ; 0224EDA4 2120a0e3
	bl       MiCpuFill8               ; 0224EDA8 76e4f6eb
	mov      r0, r6                   ; 0224EDAC 0600a0e1
	mov      r2, r4                   ; 0224EDB0 0420a0e1
	mov      r1, #0x2a                ; 0224EDB4 2a10a0e3
	bl       Sub_0201C62C             ; 0224EDB8 1b36f7eb
	mov      r0, r6                   ; 0224EDBC 0600a0e1
	mov      r1, r5                   ; 0224EDC0 0510a0e1
	bl       Sub_0224F134             ; 0224EDC4 da0000eb
	add      sp, sp, #0x24            ; 0224EDC8 24d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0224EDCC 7880bde8
.loc_0224EDD0:
	ldrb     r1, [r0, #0xf5]          ; 0224EDD0 f510d0e5
	cmp      r1, #0                   ; 0224EDD4 000051e3
	addne    sp, sp, #0x24            ; 0224EDD8 24d08d12
	popne    {r3, r4, r5, r6, pc}     ; 0224EDDC 7880bd18
	mov      r1, r5                   ; 0224EDE0 0510a0e1
	add      r0, r0, #0xc0            ; 0224EDE4 c00080e2
	bl       UiFormatIpAddress        ; 0224EDE8 240100eb
	add      sp, sp, #0x24            ; 0224EDEC 24d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0224EDF0 7880bde8
.loc_0224EDF4:
	ldrb     r1, [r0, #0xf5]          ; 0224EDF4 f510d0e5
	cmp      r1, #0                   ; 0224EDF8 000051e3
	addne    sp, sp, #0x24            ; 0224EDFC 24d08d12
	popne    {r3, r4, r5, r6, pc}     ; 0224EE00 7880bd18
	mov      r1, r5                   ; 0224EE04 0510a0e1
	add      r0, r0, #0xf0            ; 0224EE08 f00080e2
	bl       UiFormatIpAddress        ; 0224EE0C 1b0100eb
	add      sp, sp, #0x24            ; 0224EE10 24d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0224EE14 7880bde8
.loc_0224EE18:
	ldrb     r1, [r0, #0xf5]          ; 0224EE18 f510d0e5
	cmp      r1, #0                   ; 0224EE1C 000051e3
	addne    sp, sp, #0x24            ; 0224EE20 24d08d12
	popne    {r3, r4, r5, r6, pc}     ; 0224EE24 7880bd18
	mov      r1, r5                   ; 0224EE28 0510a0e1
	add      r0, r0, #0xc4            ; 0224EE2C c40080e2
	bl       UiFormatIpAddress        ; 0224EE30 120100eb
	add      sp, sp, #0x24            ; 0224EE34 24d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0224EE38 7880bde8
.loc_0224EE3C:
	ldrb     r1, [r0, #0xf6]          ; 0224EE3C f610d0e5
	cmp      r1, #0                   ; 0224EE40 000051e3
	addne    sp, sp, #0x24            ; 0224EE44 24d08d12
	popne    {r3, r4, r5, r6, pc}     ; 0224EE48 7880bd18
	mov      r1, r5                   ; 0224EE4C 0510a0e1
	add      r0, r0, #0xc8            ; 0224EE50 c80080e2
	bl       UiFormatIpAddress        ; 0224EE54 090100eb
	add      sp, sp, #0x24            ; 0224EE58 24d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0224EE5C 7880bde8
.loc_0224EE60:
	ldrb     r1, [r0, #0xf6]          ; 0224EE60 f610d0e5
	cmp      r1, #0                   ; 0224EE64 000051e3
	addne    sp, sp, #0x24            ; 0224EE68 24d08d12
	popne    {r3, r4, r5, r6, pc}     ; 0224EE6C 7880bd18
	mov      r1, r5                   ; 0224EE70 0510a0e1
	add      r0, r0, #0xcc            ; 0224EE74 cc0080e2
	bl       UiFormatIpAddress        ; 0224EE78 000100eb
.loc_0224EE7C:
	add      sp, sp, #0x24            ; 0224EE7C 24d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0224EE80 7880bde8


Sub_0224EE84::
; Contains a loop
; arm at 0x0224EE84, 0x134 bytes
; calls: Sub_02254E38, Sub_0224EFB8, Sub_0224F044
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0224EE84 70402de9
	mov      r4, r0                   ; 0224EE88 0040a0e1
	mov      r6, r1                   ; 0224EE8C 0160a0e1
	bl       Sub_02254E38             ; 0224EE90 e81700eb
	cmp      r4, #8                   ; 0224EE94 080054e3
	addls    pc, pc, r4, lsl #2       ; 0224EE98 04f18f90
	b        .loc_0224EF98            ; 0224EE9C 3d0000ea
.loc_0224EEA0:
	b        .loc_0224EEC4            ; 0224EEA0 070000ea
.loc_0224EEA4:
	b        .loc_0224EEC4            ; 0224EEA4 060000ea
.loc_0224EEA8:
	b        .loc_0224EEE0            ; 0224EEA8 0c0000ea
.loc_0224EEAC:
	b        .loc_0224EF2C            ; 0224EEAC 1e0000ea
.loc_0224EEB0:
	b        .loc_0224EF2C            ; 0224EEB0 1d0000ea
.loc_0224EEB4:
	b        .loc_0224EF2C            ; 0224EEB4 1c0000ea
.loc_0224EEB8:
	b        .loc_0224EF34            ; 0224EEB8 1d0000ea
.loc_0224EEBC:
	b        .loc_0224EF80            ; 0224EEBC 2f0000ea
.loc_0224EEC0:
	b        .loc_0224EF80            ; 0224EEC0 2e0000ea
.loc_0224EEC4:
	mov      r4, #0                   ; 0224EEC4 0040a0e3
	mov      r0, r4                   ; 0224EEC8 0400a0e1
	mov      r5, r4                   ; 0224EECC 0450a0e1
	bl       Sub_0224EFB8             ; 0224EED0 380000eb
	cmp      r0, #0                   ; 0224EED4 000050e3
	moveq    r5, #2                   ; 0224EED8 0250a003
	b        .loc_0224EFA0            ; 0224EEDC 2f0000ea
.loc_0224EEE0:
	ldr      r2, [pc, #0xcc]          ; 0224EEE0 cc209fe5
	ldrb     r0, [r0, #0xf5]          ; 0224EEE4 f500d0e5
	ldr      r3, [r2, #8]             ; 0224EEE8 083092e5
	mov      r1, #0                   ; 0224EEEC 0010a0e3
	ldrb     r2, [r3, #4]             ; 0224EEF0 0420d3e5
	cmp      r0, #0                   ; 0224EEF4 000050e3
	movne    r4, #1                   ; 0224EEF8 0140a013
	movne    r0, #4                   ; 0224EEFC 0400a013
	moveq    r4, #2                   ; 0224EF00 0240a003
	moveq    r0, #3                   ; 0224EF04 0300a003
	cmp      r2, #0                   ; 0224EF08 000052e3
	mov      r5, r1                   ; 0224EF0C 0150a0e1
	ldrb     r2, [r3, #5]             ; 0224EF10 0520d3e5
	movne    r5, #1                   ; 0224EF14 0150a013
.loc_0224EF18:
	cmp      r2, #0                   ; 0224EF18 000052e3
	movne    r1, #1                   ; 0224EF1C 0110a013
	mov      r2, r6                   ; 0224EF20 0620a0e1
	bl       Sub_0224F044             ; 0224EF24 460000eb
	b        .loc_0224EFA0            ; 0224EF28 1c0000ea
.loc_0224EF2C:
	ldrb     r0, [r0, #0xf5]          ; 0224EF2C f500d0e5
	b        .loc_0224EF84            ; 0224EF30 130000ea
.loc_0224EF34:
	ldrb     r2, [r0, #0xf6]          ; 0224EF34 f620d0e5
	mov      r1, #0                   ; 0224EF38 0010a0e3
	mov      r5, r1                   ; 0224EF3C 0150a0e1
	cmp      r2, #0                   ; 0224EF40 000052e3
	movne    r4, #1                   ; 0224EF44 0140a013
	movne    r0, #4                   ; 0224EF48 0400a013
	bne      .loc_0224EF64            ; 0224EF4C 0400001a
	ldrb     r0, [r0, #0xf5]          ; 0224EF50 f500d0e5
	mov      r4, #2                   ; 0224EF54 0240a0e3
	cmp      r0, #0                   ; 0224EF58 000050e3
	moveq    r5, #2                   ; 0224EF5C 0250a003
	mov      r0, #3                   ; 0224EF60 0300a0e3
.loc_0224EF64:
	ldr      r2, [pc, #0x48]          ; 0224EF64 48209fe5
	ldr      r3, [r2, #8]             ; 0224EF68 083092e5
	ldrb     r2, [r3, #6]             ; 0224EF6C 0620d3e5
	cmp      r2, #0                   ; 0224EF70 000052e3
	movne    r5, #1                   ; 0224EF74 0150a013
	ldrb     r2, [r3, #7]             ; 0224EF78 0720d3e5
	b        .loc_0224EF18            ; 0224EF7C e5ffffea
.loc_0224EF80:
	ldrb     r0, [r0, #0xf6]          ; 0224EF80 f600d0e5
.loc_0224EF84:
	cmp      r0, #0                   ; 0224EF84 000050e3
	mov      r4, #0                   ; 0224EF88 0040a0e3
	movne    r5, #2                   ; 0224EF8C 0250a013
	moveq    r5, r4                   ; 0224EF90 0450a001
	b        .loc_0224EFA0            ; 0224EF94 010000ea
.loc_0224EF98:
	mov      r4, #0                   ; 0224EF98 0040a0e3
	mov      r5, #2                   ; 0224EF9C 0250a0e3
.loc_0224EFA0:
	mov      r0, r4                   ; 0224EFA0 0400a0e1
	mov      r1, r5                   ; 0224EFA4 0510a0e1
	mov      r2, r6                   ; 0224EFA8 0620a0e1
	bl       Sub_0224F044             ; 0224EFAC 240000eb
	pop      {r4, r5, r6, pc}         ; 0224EFB0 7080bde8
	.word    0x02263FEC          ; 0224EFB4


Sub_0224EFB8::
; General logic (not yet identified)
; arm at 0x0224EFB8, 0x8C bytes
; calls: Sub_02254E38
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 0224EFB8 10402de9
	mov      r4, r0                   ; 0224EFBC 0040a0e1
	bl       Sub_02254E38             ; 0224EFC0 9c1700eb
	cmp      r4, #0xa                 ; 0224EFC4 0a0054e3
	mov      r1, #1                   ; 0224EFC8 0110a0e3
	addls    pc, pc, r4, lsl #2       ; 0224EFCC 04f18f90
	b        .loc_0224F03C            ; 0224EFD0 190000ea
.loc_0224EFD4:
	b        .loc_0224F010            ; 0224EFD4 0d0000ea
.loc_0224EFD8:
	b        .loc_0224F010            ; 0224EFD8 0c0000ea
.loc_0224EFDC:
	b        .loc_0224F03C            ; 0224EFDC 160000ea
.loc_0224EFE0:
	b        .loc_0224F03C            ; 0224EFE0 150000ea
.loc_0224EFE4:
	b        .loc_0224F028            ; 0224EFE4 0f0000ea
.loc_0224EFE8:
	b        .loc_0224F028            ; 0224EFE8 0e0000ea
.loc_0224EFEC:
	b        .loc_0224F028            ; 0224EFEC 0d0000ea
.loc_0224EFF0:
	b        .loc_0224F000            ; 0224EFF0 020000ea
.loc_0224EFF4:
	b        .loc_0224F03C            ; 0224EFF4 100000ea
.loc_0224EFF8:
	b        .loc_0224F030            ; 0224EFF8 0c0000ea
.loc_0224EFFC:
	b        .loc_0224F030            ; 0224EFFC 0b0000ea
.loc_0224F000:
	ldrb     r0, [r0, #0xf5]          ; 0224F000 f500d0e5
	cmp      r0, #0                   ; 0224F004 000050e3
	moveq    r1, #0                   ; 0224F008 0010a003
	b        .loc_0224F03C            ; 0224F00C 0a0000ea
.loc_0224F010:
	ldrb     r0, [r0, #0xe7]          ; 0224F010 e700d0e5
	add      r0, r0, #0xff            ; 0224F014 ff0080e2
	and      r0, r0, #0xff            ; 0224F018 ff0000e2
	cmp      r0, #1                   ; 0224F01C 010050e3
	movls    r1, #0                   ; 0224F020 0010a093
	b        .loc_0224F03C            ; 0224F024 040000ea
.loc_0224F028:
	ldrb     r0, [r0, #0xf5]          ; 0224F028 f500d0e5
	b        .loc_0224F034            ; 0224F02C 000000ea
.loc_0224F030:
	ldrb     r0, [r0, #0xf6]          ; 0224F030 f600d0e5
.loc_0224F034:
	cmp      r0, #0                   ; 0224F034 000050e3
	movne    r1, #0                   ; 0224F038 0010a013
.loc_0224F03C:
	mov      r0, r1                   ; 0224F03C 0100a0e1
	pop      {r4, pc}                 ; 0224F040 1080bde8


Sub_0224F044::
; General logic (not yet identified)
; arm at 0x0224F044, 0xF0 bytes
; calls: Sub_0224F788, Memcpy_0225AD08
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0224F044 f0402de9
	sub      sp, sp, #0xc             ; 0224F048 0cd04de2
	ldr      r7, [pc, #0xd4]          ; 0224F04C d4709fe5
	mov      ip, #0xc0                ; 0224F050 c0c0a0e3
	ldr      r3, [r7, #8]             ; 0224F054 083097e5
	mov      r6, r0                   ; 0224F058 0060a0e1
	mov      r4, #0x8f                ; 0224F05C 8f40a0e3
	add      r3, r3, #0x18            ; 0224F060 183083e2
	sub      r0, r6, #1               ; 0224F064 010046e2
	mov      lr, #0xcc                ; 0224F068 cce0a0e3
	mov      r5, r1                   ; 0224F06C 0150a0e1
	strh     lr, [sp]                 ; 0224F070 b0e0cde1
	strh     ip, [sp, #2]             ; 0224F074 b2c0cde1
	strh     ip, [sp, #4]             ; 0224F078 b4c0cde1
	strh     r4, [sp, #6]             ; 0224F07C b640cde1
	strh     r4, [sp, #8]             ; 0224F080 b840cde1
	cmp      r0, #1                   ; 0224F084 010050e3
	add      r4, r3, r2, lsl #2       ; 0224F088 024183e0
	bhi      .loc_0224F0A8            ; 0224F08C 0500008a
	mov      r0, r2                   ; 0224F090 0200a0e1
	bl       Sub_0224F788             ; 0224F094 bb0100eb
	cmp      r0, #2                   ; 0224F098 020050e3
	ldr      r0, [r7, #8]             ; 0224F09C 080097e5
	addeq    r4, r0, #0x2c            ; 0224F0A0 2c408002
	addne    r4, r0, #0x30            ; 0224F0A4 30408012
.loc_0224F0A8:
	; ptr 0x02260077
	ldr      r0, [pc, #0x7c]          ; 0224F0A8 7c009fe5
	add      r1, r6, r6, lsl #1       ; 0224F0AC 861086e0
	add      r0, r0, r1               ; 0224F0B0 010080e0
	ldrb     r1, [r5, r0]             ; 0224F0B4 0010d5e7
	ldr      r2, [r4]                 ; 0224F0B8 002094e5
	cmp      r1, #0                   ; 0224F0BC 000051e3
	ldreq    r0, [pc, #0x68]          ; 0224F0C0 68009f05
	ldreq    r1, [r2]                 ; 0224F0C4 00109205
	addeq    sp, sp, #0xc             ; 0224F0C8 0cd08d02
	andeq    r0, r1, r0               ; 0224F0CC 00000100
	orreq    r0, r0, #0x1000000       ; 0224F0D0 01048003
	streq    r0, [r2]                 ; 0224F0D4 00008205
	popeq    {r4, r5, r6, r7, pc}     ; 0224F0D8 f080bd08
	mov      r0, #0                   ; 0224F0DC 0000a0e3
	bl       Memcpy_0225AD08          ; 0224F0E0 082f00eb
	ldr      r3, [r4]                 ; 0224F0E4 003094e5
	add      r0, sp, #0               ; 0224F0E8 00008de2
	lsl      r1, r6, #1               ; 0224F0EC 8610a0e1
	ldrh     r2, [r0, r1]             ; 0224F0F0 b12090e1
	ldr      r1, [r3]                 ; 0224F0F4 001093e5
	ldr      r0, [pc, #0x30]          ; 0224F0F8 30009fe5
	lsl      r2, r2, #0x17            ; 0224F0FC 822ba0e1
	and      r0, r1, r0               ; 0224F100 000001e0
	orr      r0, r0, r2, lsr #7       ; 0224F104 a20380e1
	str      r0, [r3]                 ; 0224F108 000083e5
	ldr      r1, [r4]                 ; 0224F10C 001094e5
	ldrh     r0, [r1, #4]             ; 0224F110 b400d1e1
	bic      r0, r0, #0xc00           ; 0224F114 030bc0e3
	orr      r0, r0, #0xc00           ; 0224F118 030b80e3
	strh     r0, [r1, #4]             ; 0224F11C b400c1e1
	add      sp, sp, #0xc             ; 0224F120 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0224F124 f080bde8
	.word    0x02263FEC          ; 0224F128
	.word    0x02260077          ; 0224F12C
	.word    0xFE00FF00          ; 0224F130


Sub_0224F134::
; Uses multiply instructions
; Contains a loop
; arm at 0x0224F134, 0x14C bytes
; calls: Strlen_0225CC34, Sub_0225B7E4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0224F134 f0412de9
	sub      sp, sp, #0x30            ; 0224F138 30d04de2
	mov      r8, r0                   ; 0224F13C 0080a0e1
	mov      r4, r1                   ; 0224F140 0140a0e1
	add      r0, sp, #0xc             ; 0224F144 0c008de2
	mov      r1, #0                   ; 0224F148 0010a0e3
	mov      r2, #0x22                ; 0224F14C 2220a0e3
	bl       MiCpuFill8               ; 0224F150 8ce3f6eb
	mov      r0, r8                   ; 0224F154 0800a0e1
	mov      r1, #0x20                ; 0224F158 2010a0e3
	bl       Strlen_0225CC34          ; 0224F15C b43600eb
	mov      r5, r0                   ; 0224F160 0050a0e1
	mov      r7, r5                   ; 0224F164 0570a0e1
	cmp      r5, #0x10                ; 0224F168 100055e3
	movgt    r7, #0x10                ; 0224F16C 1070a0c3
	cmp      r7, #0                   ; 0224F170 000057e3
	mov      r6, #0                   ; 0224F174 0060a0e3
	ble      .loc_0224F1A4            ; 0224F178 090000da
	ldr      r2, [pc, #0xf4]          ; 0224F17C f4209fe5
	add      r1, sp, #0xc             ; 0224F180 0c108de2
.loc_0224F184:
	ldrb     r3, [r8, r6]             ; 0224F184 0630d8e7
	lsl      r0, r6, #1               ; 0224F188 8600a0e1
	add      r6, r6, #1               ; 0224F18C 016086e2
	cmp      r3, #0x20                ; 0224F190 200053e3
	strheq   r2, [r1, r0]             ; 0224F194 b0208101
	strhne   r3, [r1, r0]             ; 0224F198 b0308111
	cmp      r6, r7                   ; 0224F19C 070056e1
	blt      .loc_0224F184            ; 0224F1A0 f7ffffba
.loc_0224F1A4:
	mov      r0, #0x1d                ; 0224F1A4 1d00a0e3
	mul      r0, r4, r0               ; 0224F1A8 940000e0
	add      r6, r0, #2               ; 0224F1AC 026080e2
	mov      r0, #8                   ; 0224F1B0 0800a0e3
	add      r4, sp, #0xc             ; 0224F1B4 0c408de2
	stm      sp, {r0, r4}             ; 0224F1B8 11008de8
	mov      r1, #1                   ; 0224F1BC 0110a0e3
	str      r1, [sp, #8]             ; 0224F1C0 08108de5
	ldr      r0, [pc, #0xb0]          ; 0224F1C4 b0009fe5
	cmp      r5, #0x10                ; 0224F1C8 100055e3
	ldr      r0, [r0, #8]             ; 0224F1CC 080090e5
	addle    r6, r6, #5               ; 0224F1D0 056086d2
	ldr      r0, [r0, #0x14]          ; 0224F1D4 140090e5
	mov      r2, r6                   ; 0224F1D8 0620a0e1
	mov      r1, #0x48                ; 0224F1DC 4810a0e3
	mov      r3, #2                   ; 0224F1E0 0230a0e3
	bl       Sub_0225B7E4             ; 0224F1E4 7e3100eb
	cmp      r5, #0x10                ; 0224F1E8 100055e3
	addle    sp, sp, #0x30            ; 0224F1EC 30d08dd2
	pople    {r4, r5, r6, r7, r8, pc} ; 0224F1F0 f081bdd8
	mov      r7, #0                   ; 0224F1F4 0070a0e3
	mov      r0, r4                   ; 0224F1F8 0400a0e1
	mov      r1, r7                   ; 0224F1FC 0710a0e1
	mov      r2, #0x22                ; 0224F200 2220a0e3
	bl       MiCpuFill8               ; 0224F204 5fe3f6eb
	sub      r3, r5, #0x10            ; 0224F208 103045e2
	cmp      r3, #0                   ; 0224F20C 000053e3
	ble      .loc_0224F23C            ; 0224F210 090000da
	ldr      r1, [pc, #0x5c]          ; 0224F214 5c109fe5
.loc_0224F218:
	add      r0, r8, r7               ; 0224F218 070088e0
	ldrb     r2, [r0, #0x10]          ; 0224F21C 1020d0e5
	lsl      r0, r7, #1               ; 0224F220 8700a0e1
	add      r7, r7, #1               ; 0224F224 017087e2
	cmp      r2, #0x20                ; 0224F228 200052e3
	strheq   r1, [r4, r0]             ; 0224F22C b0108401
	strhne   r2, [r4, r0]             ; 0224F230 b0208411
	cmp      r7, r3                   ; 0224F234 030057e1
	blt      .loc_0224F218            ; 0224F238 f6ffffba
.loc_0224F23C:
	mov      r1, #8                   ; 0224F23C 0810a0e3
	str      r1, [sp]                 ; 0224F240 00108de5
	add      r0, sp, #0xc             ; 0224F244 0c008de2
	str      r0, [sp, #4]             ; 0224F248 04008de5
	mov      r1, #1                   ; 0224F24C 0110a0e3
	str      r1, [sp, #8]             ; 0224F250 08108de5
	ldr      r0, [pc, #0x20]          ; 0224F254 20009fe5
	add      r2, r6, #0xc             ; 0224F258 0c2086e2
	ldr      r0, [r0, #8]             ; 0224F25C 080090e5
	mov      r1, #0x48                ; 0224F260 4810a0e3
	ldr      r0, [r0, #0x14]          ; 0224F264 140090e5
	mov      r3, #2                   ; 0224F268 0230a0e3
	bl       Sub_0225B7E4             ; 0224F26C 5c3100eb
	add      sp, sp, #0x30            ; 0224F270 30d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0224F274 f081bde8
	.word    0x0000E01D          ; 0224F278
	.word    0x02263FEC          ; 0224F27C


UiFormatIpAddress::
; References strings: "%3d.%3d.%3d.%3d"
; Uses multiply instructions
; arm at 0x0224F280, 0x98 bytes
; calls: Memcpy_0225CC60, Sub_0225B7E4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0224F280 f0402de9
	sub      sp, sp, #0x3c            ; 0224F284 3cd04de2
	ldrb     r3, [r0, #1]             ; 0224F288 0130d0e5
	ldrb     r2, [r0, #2]             ; 0224F28C 0220d0e5
	ldrb     r5, [r0, #3]             ; 0224F290 0350d0e5
	str      r3, [sp]                 ; 0224F294 00308de5
	str      r2, [sp, #4]             ; 0224F298 04208de5
	ldrb     r3, [r0]                 ; 0224F29C 0030d0e5
	add      r7, sp, #0xc             ; 0224F2A0 0c708de2
	mov      r6, #0x10                ; 0224F2A4 1060a0e3
	mov      r4, r1                   ; 0224F2A8 0140a0e1
	; string "%3d.%3d.%3d.%3d"
	ldr      r2, [pc, #0x5c]          ; 0224F2AC 5c209fe5
	mov      r0, r7                   ; 0224F2B0 0700a0e1
	mov      r1, r6                   ; 0224F2B4 0610a0e1
	str      r5, [sp, #8]             ; 0224F2B8 08508de5
	bl       Sub_02004F8C             ; 0224F2BC 32d7f6eb
	add      r5, sp, #0x1c            ; 0224F2C0 1c508de2
	mov      r1, r7                   ; 0224F2C4 0710a0e1
	mov      r0, r5                   ; 0224F2C8 0500a0e1
	mov      r2, r6                   ; 0224F2CC 0620a0e1
	bl       Memcpy_0225CC60          ; 0224F2D0 623600eb
	mov      r2, #7                   ; 0224F2D4 0720a0e3
	mov      r0, #0x1d                ; 0224F2D8 1d00a0e3
	mul      r1, r4, r0               ; 0224F2DC 940001e0
	stm      sp, {r2, r5}             ; 0224F2E0 24008de8
	mov      r2, #1                   ; 0224F2E4 0120a0e3
	str      r2, [sp, #8]             ; 0224F2E8 08208de5
	ldr      r0, [pc, #0x20]          ; 0224F2EC 20009fe5
	add      r2, r1, #8               ; 0224F2F0 082081e2
	ldr      r0, [r0, #8]             ; 0224F2F4 080090e5
	mov      r1, #0x5f                ; 0224F2F8 5f10a0e3
	ldr      r0, [r0, #0x14]          ; 0224F2FC 140090e5
	mov      r3, #2                   ; 0224F300 0230a0e3
	bl       Sub_0225B7E4             ; 0224F304 363100eb
	add      sp, sp, #0x3c            ; 0224F308 3cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0224F30C f080bde8
	; ptr to string "%3d.%3d.%3d.%3d"
	.word    0x02261000          ; 0224F310
	.word    0x02263FEC          ; 0224F314


Sub_0224F318::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224F318, 0x1B0 bytes
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0224F318 f0412de9
	sub      sp, sp, #8               ; 0224F31C 08d04de2
	ldr      r5, [pc, #0x194]         ; 0224F320 94519fe5
	mov      r7, #0x1d                ; 0224F324 1d70a0e3
	ldrh     r0, [r5, #4]             ; 0224F328 b400d5e1
	mov      r1, r7                   ; 0224F32C 0710a0e1
	ldr      r4, [pc, #0x188]         ; 0224F330 88419fe5
	bl       Math_020012B8            ; 0224F334 dfc7f6eb
	mov      r6, r0                   ; 0224F338 0060a0e1
	ldrh     r0, [r5, #4]             ; 0224F33C b400d5e1
	mov      r1, r7                   ; 0224F340 0710a0e1
	bl       Math_020012F4            ; 0224F344 eac7f6eb
	ldr      r2, [r5, #8]             ; 0224F348 082095e5
	rsb      r1, r0, #0x34            ; 0224F34C 341060e2
	ldr      r0, [r2, #0x34]          ; 0224F350 340092e5
	cmp      r0, #0                   ; 0224F354 000050e3
	beq      .loc_0224F388            ; 0224F358 0a00000a
	ldr      r7, [r2, #0x34]          ; 0224F35C 347092e5
	mov      r3, #0x26                ; 0224F360 2630a0e3
	ldr      r2, [r7]                 ; 0224F364 002097e5
	cmp      r6, #0                   ; 0224F368 000056e3
	movne    r3, #0x100               ; 0224F36C 013ca013
	and      r0, r1, #0xff            ; 0224F370 ff0001e2
	and      r2, r2, r4               ; 0224F374 042002e0
	lsl      r3, r3, #0x17            ; 0224F378 833ba0e1
	orr      r0, r2, r0               ; 0224F37C 000082e1
	orr      r0, r0, r3, lsr #7       ; 0224F380 a30380e1
	str      r0, [r7]                 ; 0224F384 000087e5
.loc_0224F388:
	ldr      ip, [pc, #0x134]         ; 0224F388 34c19fe5
	mov      r2, r1                   ; 0224F38C 0120a0e1
	mov      r3, #0                   ; 0224F390 0030a0e3
.loc_0224F394:
	ldr      r0, [r5, #8]             ; 0224F394 080095e5
	and      lr, r2, #0xff            ; 0224F398 ffe002e2
	add      r0, r0, r3, lsl #2       ; 0224F39C 030180e0
	ldr      r0, [r0, #0x18]          ; 0224F3A0 180090e5
	add      r3, r3, #1               ; 0224F3A4 013083e2
	ldr      r8, [r0]                 ; 0224F3A8 008090e5
	cmp      r3, #5                   ; 0224F3AC 050053e3
	mov      r7, r8                   ; 0224F3B0 0870a0e1
	and      r8, r8, ip               ; 0224F3B4 0c8008e0
	lsr      r8, r8, #0x10            ; 0224F3B8 2888a0e1
	and      r7, r7, r4               ; 0224F3BC 047007e0
	lsl      r8, r8, #0x17            ; 0224F3C0 888ba0e1
	orr      r7, r7, lr               ; 0224F3C4 0e7087e1
	orr      r7, r7, r8, lsr #7       ; 0224F3C8 a87387e1
	str      r7, [r0]                 ; 0224F3CC 007080e5
	add      r2, r2, #0x1d            ; 0224F3D0 1d2082e2
	blt      .loc_0224F394            ; 0224F3D4 eeffffba
	ldr      r4, [pc, #0xdc]          ; 0224F3D8 dc409fe5
	cmp      r6, #2                   ; 0224F3DC 020056e3
	ldr      r0, [r4, #8]             ; 0224F3E0 080094e5
	ldr      r3, [pc, #0xd4]          ; 0224F3E4 d4309fe5
	ldrgt    r2, [r0, #0x2c]          ; 0224F3E8 2c2090c5
	ldrgt    r0, [r2]                 ; 0224F3EC 000092c5
	andgt    r0, r0, r3               ; 0224F3F0 030000c0
	orrgt    r0, r0, #0x1000000       ; 0224F3F4 010480c3
	strgt    r0, [r2]                 ; 0224F3F8 000082c5
	bgt      .loc_0224F43C            ; 0224F3FC 0e0000ca
	rsb      r5, r6, #2               ; 0224F400 025066e2
	mov      r2, #0x1d                ; 0224F404 1d20a0e3
	mla      ip, r5, r2, r1           ; 0224F408 95122ce0
	ldr      r0, [r0, #0x2c]          ; 0224F40C 2c0090e5
	ldr      r2, [pc, #0xac]          ; 0224F410 ac209fe5
	ldr      lr, [r0]                 ; 0224F414 00e090e5
	mov      r5, lr                   ; 0224F418 0e50a0e1
	and      r2, lr, r2               ; 0224F41C 02200ee0
	lsr      lr, r2, #0x10            ; 0224F420 22e8a0e1
	and      r2, ip, #0xff            ; 0224F424 ff200ce2
	and      r5, r5, r3               ; 0224F428 035005e0
	lsl      ip, lr, #0x17            ; 0224F42C 8ecba0e1
	orr      r2, r5, r2               ; 0224F430 022085e1
	orr      r2, r2, ip, lsr #7       ; 0224F434 ac2382e1
	str      r2, [r0]                 ; 0224F438 002080e5
.loc_0224F43C:
	cmp      r6, #2                   ; 0224F43C 020056e3
	blt      .loc_0224F490            ; 0224F440 120000ba
	cmp      r6, #6                   ; 0224F444 060056e3
	bgt      .loc_0224F490            ; 0224F448 100000ca
	ldr      r0, [r4, #8]             ; 0224F44C 080094e5
	rsb      r5, r6, #6               ; 0224F450 065066e2
	mov      r2, #0x1d                ; 0224F454 1d20a0e3
	mla      r2, r5, r2, r1           ; 0224F458 951222e0
	ldr      r0, [r0, #0x30]          ; 0224F45C 300090e5
	ldr      r1, [pc, #0x5c]          ; 0224F460 5c109fe5
	ldr      r6, [r0]                 ; 0224F464 006090e5
	mov      r5, r6                   ; 0224F468 0650a0e1
	and      r1, r6, r1               ; 0224F46C 011006e0
	lsr      r6, r1, #0x10            ; 0224F470 2168a0e1
	and      r1, r2, #0xff            ; 0224F474 ff1002e2
	and      r3, r5, r3               ; 0224F478 033005e0
	lsl      r2, r6, #0x17            ; 0224F47C 862ba0e1
	orr      r1, r3, r1               ; 0224F480 011083e1
	orr      r1, r1, r2, lsr #7       ; 0224F484 a21381e1
	str      r1, [r0]                 ; 0224F488 001080e5
	b        .loc_0224F4A8            ; 0224F48C 050000ea
.loc_0224F490:
	ldr      r0, [r4, #8]             ; 0224F490 080094e5
	ldr      r1, [r0, #0x30]          ; 0224F494 301090e5
	ldr      r0, [r1]                 ; 0224F498 000091e5
	and      r0, r0, r3               ; 0224F49C 030000e0
	orr      r0, r0, #0x1000000       ; 0224F4A0 010480e3
	str      r0, [r1]                 ; 0224F4A4 000081e5
.loc_0224F4A8:
	ldr      r0, [r4, #8]             ; 0224F4A8 080094e5
	mov      r1, #1                   ; 0224F4AC 0110a0e3
	strb     r1, [r0, #0x44]          ; 0224F4B0 4410c0e5
	add      sp, sp, #8               ; 0224F4B4 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0224F4B8 f081bde8
	.word    0x02263FEC          ; 0224F4BC
	.word    0xFE00FF00          ; 0224F4C0
	.word    0x01FF0000          ; 0224F4C4


Sub_0224F4C8::
; Uses multiply instructions
; Contains a loop
; arm at 0x0224F4C8, 0x27C bytes
; calls: Sub_0225C3A0, Sub_0225C538
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0224F4C8 f8402de9
	sub      sp, sp, #8               ; 0224F4CC 08d04de2
	; ptr 0x02260498
	ldr      r0, [pc, #0x258]         ; 0224F4D0 58029fe5
	mov      r7, #0x1d                ; 0224F4D4 1d70a0e3
	bl       Sub_0225C3A0             ; 0224F4D8 b03300eb
	cmp      r0, #0                   ; 0224F4DC 000050e3
	addeq    sp, sp, #8               ; 0224F4E0 08d08d02
	moveq    r0, #0xe                 ; 0224F4E4 0e00a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 0224F4E8 f880bd08
	ldr      r0, [pc, #0x240]         ; 0224F4EC 40029fe5
	mov      r1, r7                   ; 0224F4F0 0710a0e1
	ldrh     r0, [r0, #4]             ; 0224F4F4 b400d0e1
	bl       Math_020012B8            ; 0224F4F8 6ec7f6eb
	; ptr 0x02260038
	ldr      r1, [pc, #0x234]         ; 0224F4FC 34129fe5
	mov      r5, r0                   ; 0224F500 0050a0e1
	ldrh     r3, [r1, #0xa]           ; 0224F504 ba30d1e1
	ldrh     r2, [r1, #0xc]           ; 0224F508 bc20d1e1
	add      r4, sp, #0               ; 0224F50C 00408de2
	strh     r3, [sp]                 ; 0224F510 b030cde1
	strh     r2, [sp, #2]             ; 0224F514 b220cde1
	ldrh     r2, [r1, #0xe]           ; 0224F518 be20d1e1
	ldrh     r0, [r1, #0x10]          ; 0224F51C b001d1e1
	mov      r6, #0                   ; 0224F520 0060a0e3
	strh     r2, [sp, #4]             ; 0224F524 b420cde1
	strh     r0, [sp, #6]             ; 0224F528 b600cde1
.loc_0224F52C:
	cmp      r5, #2                   ; 0224F52C 020055e3
	cmpne    r5, #6                   ; 0224F530 06005513
	beq      .loc_0224F554            ; 0224F534 0600000a
	mov      r0, r4                   ; 0224F538 0400a0e1
	bl       Sub_0225C538             ; 0224F53C fd3300eb
	cmp      r0, #0                   ; 0224F540 000050e3
	; ptr 0x0226005A
	ldrne    r0, [pc, #0x1f0]         ; 0224F544 f0019f15
	addne    sp, sp, #8               ; 0224F548 08d08d12
	ldrbne   r0, [r0, r5]             ; 0224F54C 0500d017
	popne    {r3, r4, r5, r6, r7, pc} ; 0224F550 f880bd18
.loc_0224F554:
	ldrh     r0, [sp, #2]             ; 0224F554 b200dde1
	add      r6, r6, #1               ; 0224F558 016086e2
	cmp      r6, #4                   ; 0224F55C 040056e3
	add      r0, r0, #0x1d            ; 0224F560 1d0080e2
	strh     r0, [sp, #2]             ; 0224F564 b200cde1
	add      r5, r5, #1               ; 0224F568 015085e2
	blt      .loc_0224F52C            ; 0224F56C eeffffba
	ldr      r0, [pc, #0x1bc]         ; 0224F570 bc019fe5
	mov      r1, #0x1d                ; 0224F574 1d10a0e3
	ldrh     r0, [r0, #4]             ; 0224F578 b400d0e1
	bl       Math_020012B8            ; 0224F57C 4dc7f6eb
	mov      r2, #0                   ; 0224F580 0020a0e3
.loc_0224F584:
	cmp      r0, #2                   ; 0224F584 020050e3
	bne      .loc_0224F624            ; 0224F588 2500001a
	; ptr 0x02260038
	ldr      r6, [pc, #0x1a4]         ; 0224F58C a4619fe5
	mul      r5, r2, r7               ; 0224F590 920705e0
	ldrh     r1, [r6, #0x1c]          ; 0224F594 bc11d6e1
	ldrh     r0, [r6, #0x1a]          ; 0224F598 ba01d6e1
	add      r4, sp, #0               ; 0224F59C 00408de2
	strh     r1, [sp, #2]             ; 0224F5A0 b210cde1
	strh     r0, [sp]                 ; 0224F5A4 b000cde1
	lsl      r0, r5, #0x10            ; 0224F5A8 0508a0e1
	add      r1, r1, r0, lsr #16      ; 0224F5AC 201881e0
	ldrh     r3, [r6, #0x1e]          ; 0224F5B0 be31d6e1
	ldrh     r2, [r6, #0x20]          ; 0224F5B4 b022d6e1
	mov      r0, r4                   ; 0224F5B8 0400a0e1
	strh     r3, [sp, #4]             ; 0224F5BC b430cde1
	strh     r2, [sp, #6]             ; 0224F5C0 b620cde1
	strh     r1, [sp, #2]             ; 0224F5C4 b210cde1
	bl       Sub_0225C538             ; 0224F5C8 da3300eb
	cmp      r0, #0                   ; 0224F5CC 000050e3
	addne    sp, sp, #8               ; 0224F5D0 08d08d12
	movne    r0, #2                   ; 0224F5D4 0200a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0224F5D8 f880bd18
	ldrh     r1, [r6, #0x14]          ; 0224F5DC b411d6e1
	ldrh     r2, [r6, #0x12]          ; 0224F5E0 b221d6e1
	lsl      r0, r5, #0x10            ; 0224F5E4 0508a0e1
	strh     r1, [sp, #2]             ; 0224F5E8 b210cde1
	strh     r2, [sp]                 ; 0224F5EC b020cde1
	add      r1, r1, r0, lsr #16      ; 0224F5F0 201881e0
	ldrh     r3, [r6, #0x16]          ; 0224F5F4 b631d6e1
	ldrh     r2, [r6, #0x18]          ; 0224F5F8 b821d6e1
	mov      r0, r4                   ; 0224F5FC 0400a0e1
	strh     r3, [sp, #4]             ; 0224F600 b430cde1
	strh     r2, [sp, #6]             ; 0224F604 b620cde1
	strh     r1, [sp, #2]             ; 0224F608 b210cde1
	bl       Sub_0225C538             ; 0224F60C c93300eb
	cmp      r0, #0                   ; 0224F610 000050e3
	beq      .loc_0224F634            ; 0224F614 0600000a
	add      sp, sp, #8               ; 0224F618 08d08de2
	mov      r0, #3                   ; 0224F61C 0300a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0224F620 f880bde8
.loc_0224F624:
	add      r2, r2, #1               ; 0224F624 012082e2
	cmp      r2, #4                   ; 0224F628 040052e3
	add      r0, r0, #1               ; 0224F62C 010080e2
	blt      .loc_0224F584            ; 0224F630 d3ffffba
.loc_0224F634:
	ldr      r0, [pc, #0xf8]          ; 0224F634 f8009fe5
	mov      r1, #0x1d                ; 0224F638 1d10a0e3
	ldrh     r0, [r0, #4]             ; 0224F63C b400d0e1
	bl       Math_020012B8            ; 0224F640 1cc7f6eb
	mov      r2, #0                   ; 0224F644 0020a0e3
.loc_0224F648:
	cmp      r0, #6                   ; 0224F648 060050e3
	bne      .loc_0224F6E8            ; 0224F64C 2500001a
	; ptr 0x02260038
	ldr      r6, [pc, #0xe0]          ; 0224F650 e0609fe5
	mul      r5, r2, r7               ; 0224F654 920705e0
	ldrh     r1, [r6, #0x1c]          ; 0224F658 bc11d6e1
	ldrh     r0, [r6, #0x1a]          ; 0224F65C ba01d6e1
	add      r4, sp, #0               ; 0224F660 00408de2
	strh     r1, [sp, #2]             ; 0224F664 b210cde1
	strh     r0, [sp]                 ; 0224F668 b000cde1
	lsl      r0, r5, #0x10            ; 0224F66C 0508a0e1
	add      r1, r1, r0, lsr #16      ; 0224F670 201881e0
	ldrh     r3, [r6, #0x1e]          ; 0224F674 be31d6e1
	ldrh     r2, [r6, #0x20]          ; 0224F678 b022d6e1
	mov      r0, r4                   ; 0224F67C 0400a0e1
	strh     r3, [sp, #4]             ; 0224F680 b430cde1
	strh     r2, [sp, #6]             ; 0224F684 b620cde1
	strh     r1, [sp, #2]             ; 0224F688 b210cde1
	bl       Sub_0225C538             ; 0224F68C a93300eb
	cmp      r0, #0                   ; 0224F690 000050e3
	addne    sp, sp, #8               ; 0224F694 08d08d12
	movne    r0, #7                   ; 0224F698 0700a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0224F69C f880bd18
	ldrh     r1, [r6, #0x14]          ; 0224F6A0 b411d6e1
	ldrh     r2, [r6, #0x12]          ; 0224F6A4 b221d6e1
	lsl      r0, r5, #0x10            ; 0224F6A8 0508a0e1
	strh     r1, [sp, #2]             ; 0224F6AC b210cde1
	strh     r2, [sp]                 ; 0224F6B0 b020cde1
	add      r1, r1, r0, lsr #16      ; 0224F6B4 201881e0
	ldrh     r3, [r6, #0x16]          ; 0224F6B8 b631d6e1
	ldrh     r2, [r6, #0x18]          ; 0224F6BC b821d6e1
	mov      r0, r4                   ; 0224F6C0 0400a0e1
	strh     r3, [sp, #4]             ; 0224F6C4 b430cde1
	strh     r2, [sp, #6]             ; 0224F6C8 b620cde1
	strh     r1, [sp, #2]             ; 0224F6CC b210cde1
	bl       Sub_0225C538             ; 0224F6D0 983300eb
	cmp      r0, #0                   ; 0224F6D4 000050e3
	beq      .loc_0224F6F8            ; 0224F6D8 0600000a
	add      sp, sp, #8               ; 0224F6DC 08d08de2
	mov      r0, #8                   ; 0224F6E0 0800a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0224F6E4 f880bde8
.loc_0224F6E8:
	add      r2, r2, #1               ; 0224F6E8 012082e2
	cmp      r2, #4                   ; 0224F6EC 040052e3
	add      r0, r0, #1               ; 0224F6F0 010080e2
	blt      .loc_0224F648            ; 0224F6F4 d3ffffba
.loc_0224F6F8:
	; ptr 0x02260098
	ldr      r4, [pc, #0x40]          ; 0224F6F8 40409fe5
	mov      r5, #0                   ; 0224F6FC 0050a0e3
.loc_0224F700:
	add      r0, r4, r5, lsl #3       ; 0224F700 850184e0
	bl       Sub_0225C3A0             ; 0224F704 253300eb
	cmp      r0, #0                   ; 0224F708 000050e3
	addne    sp, sp, #8               ; 0224F70C 08d08d12
	addne    r0, r5, #0xb             ; 0224F710 0b008512
	popne    {r3, r4, r5, r6, r7, pc} ; 0224F714 f880bd18
	add      r5, r5, #1               ; 0224F718 015085e2
	cmp      r5, #3                   ; 0224F71C 030055e3
	blt      .loc_0224F700            ; 0224F720 f6ffffba
	mov      r0, #0xe                 ; 0224F724 0e00a0e3
	add      sp, sp, #8               ; 0224F728 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0224F72C f880bde8
	.word    0x02260498          ; 0224F730
	.word    0x02263FEC          ; 0224F734
	.word    0x02260038          ; 0224F738
	.word    0x0226005A          ; 0224F73C
	.word    0x02260098          ; 0224F740


Memcpy_0224F744::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224F744, 0x44 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0224F744 10402de9
	ldr      r1, [pc, #0x34]          ; 0224F748 34109fe5
	mov      r4, r0                   ; 0224F74C 0040a0e1
	ldrh     r0, [r1, #4]             ; 0224F750 b400d1e1
	mov      r1, #0x1d                ; 0224F754 1d10a0e3
	bl       Math_020012B8            ; 0224F758 d6c6f6eb
	mov      r1, #0                   ; 0224F75C 0010a0e3
.loc_0224F760:
	cmp      r0, r4                   ; 0224F760 040050e1
	moveq    r0, r1                   ; 0224F764 0100a001
	popeq    {r4, pc}                 ; 0224F768 1080bd08
	add      r1, r1, #1               ; 0224F76C 011081e2
	cmp      r1, #4                   ; 0224F770 040051e3
	add      r0, r0, #1               ; 0224F774 010080e2
	blt      .loc_0224F760            ; 0224F778 f8ffffba
	mvn      r0, #0                   ; 0224F77C 0000e0e3
	pop      {r4, pc}                 ; 0224F780 1080bde8
	.word    0x02263FEC          ; 0224F784


Sub_0224F788::
; Leaf function (calls nothing)
; arm at 0x0224F788, 0x24 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0224F788 10402de9
	ldr      r1, [pc, #0x14]          ; 0224F78C 14109fe5
	mov      r4, r0                   ; 0224F790 0040a0e1
	ldrh     r0, [r1, #4]             ; 0224F794 b400d1e1
	mov      r1, #0x1d                ; 0224F798 1d10a0e3
	bl       Math_020012B8            ; 0224F79C c5c6f6eb
	add      r0, r0, r4               ; 0224F7A0 040080e0
	pop      {r4, pc}                 ; 0224F7A4 1080bde8
	.word    0x02263FEC          ; 0224F7A8


Sub_0224F7AC::
; Uses multiply instructions
; arm at 0x0224F7AC, 0xC4 bytes
; calls: Sub_02254404, Sub_02242FF8, Sub_0224EC28, Sub_0224F318, Thunk_022543E0, Sub_022543EC, Sub_0224FA64, Sub_0225D158
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0224F7AC 70402de9
	mov      r4, r0                   ; 0224F7B0 0040a0e1
	bl       Sub_02254404             ; 0224F7B4 121300eb
	bl       Sub_02242FF8             ; 0224F7B8 0eceffeb
	ldr      r0, [pc, #0xa4]          ; 0224F7BC a4009fe5
	ldr      r5, [pc, #0xa0]          ; 0224F7C0 a0509fe5
	ldrh     r1, [r0, #4]             ; 0224F7C4 b410d0e1
	cmp      r1, #6                   ; 0224F7C8 060051e3
	subhi    r1, r1, #6               ; 0224F7CC 06104182
	movls    r1, #0                   ; 0224F7D0 0010a093
	strh     r1, [r0, #4]             ; 0224F7D4 b410c0e1
	ldrh     r0, [r5, #4]             ; 0224F7D8 b400d5e1
	mov      r1, #0x1d                ; 0224F7DC 1d10a0e3
	bl       Math_020012F4            ; 0224F7E0 c3c6f6eb
	mov      r6, r0                   ; 0224F7E4 0060a0e1
	cmp      r6, #0x17                ; 0224F7E8 170056e3
	bne      .loc_0224F7F8            ; 0224F7EC 0100001a
	bl       Sub_0224EC28             ; 0224F7F0 0cfdffeb
	pop      {r4, r5, r6, pc}         ; 0224F7F4 7080bde8
.loc_0224F7F8:
	ble      .loc_0224F814            ; 0224F7F8 050000da
	ldrh     r1, [r5, #4]             ; 0224F7FC b410d5e1
	rsb      r0, r6, #0x1d            ; 0224F800 1d0066e2
	lsl      r0, r0, #0x10            ; 0224F804 0008a0e1
	add      r0, r1, r0, lsr #16      ; 0224F808 200881e0
	strh     r0, [r5, #4]             ; 0224F80C b400c5e1
	mov      r6, #0                   ; 0224F810 0060a0e3
.loc_0224F814:
	bl       Sub_0224F318             ; 0224F814 bffeffeb
	cmp      r6, #0                   ; 0224F818 000056e3
	popne    {r4, r5, r6, pc}         ; 0224F81C 7080bd18
	ldr      r5, [pc, #0x40]          ; 0224F820 40509fe5
	mov      r0, #0x37                ; 0224F824 3700a0e3
	ldrh     r1, [r5, #4]             ; 0224F828 b410d5e1
	ldr      r2, [pc, #0x38]          ; 0224F82C 38209fe5
	mul      r3, r1, r0               ; 0224F830 910003e0
	smull    r1, r0, r2, r3           ; 0224F834 9213c0e0
	add      r0, r3, r0               ; 0224F838 000083e0
	lsr      r1, r3, #0x1f            ; 0224F83C a31fa0e1
	add      r0, r1, r0, asr #7       ; 0224F840 c00381e0
	bl       Thunk_022543E0           ; 0224F844 e51200eb
	bl       Sub_022543EC             ; 0224F848 e71200eb
	bl       Sub_0224FA64             ; 0224F84C 840000eb
	ldr      r2, [r5, #8]             ; 0224F850 082095e5
	mov      r0, #0                   ; 0224F854 0000a0e3
	mov      r1, r4                   ; 0224F858 0410a0e1
	str      r0, [r2, #0x38]          ; 0224F85C 380082e5
	bl       Sub_0225D158             ; 0224F860 3c3600eb
	pop      {r4, r5, r6, pc}         ; 0224F864 7080bde8
	.word    0x02263FEC          ; 0224F868
	.word    0xE1FC780F          ; 0224F86C


Sub_0224F870::
; Uses multiply instructions
; arm at 0x0224F870, 0x9C bytes
; calls: Sub_02254404, Sub_02242FF8, Sub_0224F318, Sub_0224EC28, Thunk_022543E0, Sub_022543EC, Sub_0224FA64, Sub_0225D158
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224F870 38402de9
	mov      r4, r0                   ; 0224F874 0040a0e1
	bl       Sub_02254404             ; 0224F878 e11200eb
	bl       Sub_02242FF8             ; 0224F87C ddcdffeb
	ldr      r5, [pc, #0x7c]          ; 0224F880 7c509fe5
	mov      r1, #0x1d                ; 0224F884 1d10a0e3
	ldrh     r0, [r5, #4]             ; 0224F888 b400d5e1
	add      r0, r0, #6               ; 0224F88C 060080e2
	strh     r0, [r5, #4]             ; 0224F890 b400c5e1
	ldrh     r0, [r5, #4]             ; 0224F894 b400d5e1
	bl       Math_020012F4            ; 0224F898 95c6f6eb
	cmp      r0, #6                   ; 0224F89C 060050e3
	blt      .loc_0224F8AC            ; 0224F8A0 010000ba
	bl       Sub_0224F318             ; 0224F8A4 9bfeffeb
	pop      {r3, r4, r5, pc}         ; 0224F8A8 3880bde8
.loc_0224F8AC:
	ldrh     r1, [r5, #4]             ; 0224F8AC b410d5e1
	lsl      r0, r0, #0x10            ; 0224F8B0 0008a0e1
	sub      r0, r1, r0, lsr #16      ; 0224F8B4 200841e0
	strh     r0, [r5, #4]             ; 0224F8B8 b400c5e1
	bl       Sub_0224EC28             ; 0224F8BC d9fcffeb
	ldrh     r1, [r5, #4]             ; 0224F8C0 b410d5e1
	mov      r0, #0x37                ; 0224F8C4 3700a0e3
	ldr      r2, [pc, #0x38]          ; 0224F8C8 38209fe5
	mul      r3, r1, r0               ; 0224F8CC 910003e0
	smull    r1, r0, r2, r3           ; 0224F8D0 9213c0e0
	add      r0, r3, r0               ; 0224F8D4 000083e0
	lsr      r1, r3, #0x1f            ; 0224F8D8 a31fa0e1
	add      r0, r1, r0, asr #7       ; 0224F8DC c00381e0
	bl       Thunk_022543E0           ; 0224F8E0 be1200eb
	bl       Sub_022543EC             ; 0224F8E4 c01200eb
	bl       Sub_0224FA64             ; 0224F8E8 5d0000eb
	ldr      r1, [r5, #8]             ; 0224F8EC 081095e5
	mov      r0, #0                   ; 0224F8F0 0000a0e3
	str      r0, [r1, #0x38]          ; 0224F8F4 380081e5
	mov      r1, r4                   ; 0224F8F8 0410a0e1
	bl       Sub_0225D158             ; 0224F8FC 153600eb
	pop      {r3, r4, r5, pc}         ; 0224F900 3880bde8
	.word    0x02263FEC          ; 0224F904
	.word    0xE1FC780F          ; 0224F908


Display_0224F90C::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Leaf function (calls nothing)
; arm at 0x0224F90C, 0x80 bytes, class: display
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0224F90C 70402de9
	ldr      r4, [pc, #0x64]          ; 0224F910 64409fe5
	ldr      r0, [r4, #8]             ; 0224F914 080094e5
	ldrb     r0, [r0, #0x44]          ; 0224F918 4400d0e5
	cmp      r0, #0                   ; 0224F91C 000050e3
	popeq    {r4, r5, r6, pc}         ; 0224F920 7080bd08
	ldrh     r0, [r4, #4]             ; 0224F924 b400d4e1
	mov      r6, #0x1d                ; 0224F928 1d60a0e3
	mov      r1, r6                   ; 0224F92C 0610a0e1
	bl       Math_020012B8            ; 0224F930 60c6f6eb
	mov      r5, r0                   ; 0224F934 0050a0e1
	ldrh     r0, [r4, #4]             ; 0224F938 b400d4e1
	mov      r1, r6                   ; 0224F93C 0610a0e1
	bl       Math_020012F4            ; 0224F940 6bc6f6eb
	; ptr 0x02260063
	ldr      r2, [pc, #0x34]          ; 0224F944 34209fe5
	ldr      r1, [pc, #0x34]          ; 0224F948 34109fe5
	sub      ip, r0, #0x33            ; 0224F94C 33c040e2
	ldrb     r0, [r2, r5]             ; 0224F950 0500d2e7
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r2, [pc, #0x2c]          ; 0224F954 2c209fe5
	and      r3, r1, ip, lsl #16      ; 0224F958 0c3801e0
	add      r0, ip, r0               ; 0224F95C 00008ce0
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r3, [r2]                 ; 0224F960 003082e5
	and      r0, r1, r0, lsl #16      ; 0224F964 000801e0
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r0, [r2, #8]             ; 0224F968 080082e5
	ldr      r0, [r4, #8]             ; 0224F96C 080094e5
	mov      r1, #0                   ; 0224F970 0010a0e3
	strb     r1, [r0, #0x44]          ; 0224F974 4410c0e5
	pop      {r4, r5, r6, pc}         ; 0224F978 7080bde8
	.word    0x02263FEC          ; 0224F97C
	.word    0x02260063          ; 0224F980
	.word    0x01FF0000          ; 0224F984
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000010          ; 0224F988


Sub_0224F98C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0224F98C, 0xD8 bytes
; calls: Sub_02242E6C
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 0224F98C 08402de9
	sub      sp, sp, #0x18            ; 0224F990 18d04de2
	; ptr 0x022600E4
	ldr      ip, [pc, #0xb4]          ; 0224F994 b4c09fe5
	add      r3, sp, #8               ; 0224F998 08308de2
	mov      r2, #7                   ; 0224F99C 0720a0e3
.loc_0224F9A0:
	ldrb     r0, [ip, #1]             ; 0224F9A0 0100dce5
	ldrb     r1, [ip], #2             ; 0224F9A4 0210dce4
	subs     r2, r2, #1               ; 0224F9A8 012052e2
	strb     r0, [r3, #1]             ; 0224F9AC 0100c3e5
	strb     r1, [r3], #2             ; 0224F9B0 0210c3e4
	bne      .loc_0224F9A0            ; 0224F9B4 f9ffff1a
	ldr      r0, [pc, #0x94]          ; 0224F9B8 94009fe5
	add      r1, sp, #8               ; 0224F9BC 08108de2
	ldrb     r2, [r0]                 ; 0224F9C0 0020d0e5
	ldrb     lr, [r1, r2]             ; 0224F9C4 02e0d1e7
	cmp      lr, #3                   ; 0224F9C8 03005ee3
	blt      .loc_0224F9FC            ; 0224F9CC 0a0000ba
	; ptr 0x022600B0
	ldr      r1, [pc, #0x80]          ; 0224F9D0 80109fe5
	lsl      r3, lr, #3               ; 0224F9D4 8e31a0e1
	; ptr 0x022600B4
	ldr      r2, [pc, #0x7c]          ; 0224F9D8 7c209fe5
	; ptr 0x022600B2
	ldr      r0, [pc, #0x7c]          ; 0224F9DC 7c009fe5
	ldrh     r1, [r1, r3]             ; 0224F9E0 b31091e1
	ldrh     r2, [r2, r3]             ; 0224F9E4 b32092e1
	ldrh     r3, [r0, r3]             ; 0224F9E8 b33090e1
	mov      r0, #3                   ; 0224F9EC 0300a0e3
	bl       Sub_02242E6C             ; 0224F9F0 1dcdffeb
	add      sp, sp, #0x18            ; 0224F9F4 18d08de2
	pop      {r3, pc}                 ; 0224F9F8 0880bde8
.loc_0224F9FC:
	; ptr 0x022600B0
	ldr      r2, [pc, #0x54]          ; 0224F9FC 54209fe5
	ldrb     r1, [r0, #2]             ; 0224FA00 0210d0e5
	add      ip, r2, lr, lsl #3       ; 0224FA04 8ec182e0
	mov      r0, #0x1d                ; 0224FA08 1d00a0e3
	smulbb   r0, r1, r0               ; 0224FA0C 810060e1
	ldrh     r3, [ip, #2]             ; 0224FA10 b230dce1
	lsl      r0, r0, #0x10            ; 0224FA14 0008a0e1
	lsl      r1, lr, #3               ; 0224FA18 8e11a0e1
	ldrh     r1, [r2, r1]             ; 0224FA1C b11092e1
	ldrh     r2, [ip, #4]             ; 0224FA20 b420dce1
	add      r0, r3, r0, lsr #16      ; 0224FA24 200883e0
	strh     r0, [sp, #2]             ; 0224FA28 b200cde1
	ldrh     ip, [ip, #6]             ; 0224FA2C b6c0dce1
	ldrh     r3, [sp, #2]             ; 0224FA30 b230dde1
	mov      r0, #1                   ; 0224FA34 0100a0e3
	strh     r1, [sp]                 ; 0224FA38 b010cde1
	strh     r2, [sp, #4]             ; 0224FA3C b420cde1
	strh     ip, [sp, #6]             ; 0224FA40 b6c0cde1
	bl       Sub_02242E6C             ; 0224FA44 08cdffeb
	add      sp, sp, #0x18            ; 0224FA48 18d08de2
	pop      {r3, pc}                 ; 0224FA4C 0880bde8
	.word    0x022600E4          ; 0224FA50
	.word    0x02263FEC          ; 0224FA54
	.word    0x022600B0          ; 0224FA58
	.word    0x022600B4          ; 0224FA5C
	.word    0x022600B2          ; 0224FA60


Sub_0224FA64::
; General logic (not yet identified)
; arm at 0x0224FA64, 0xA4 bytes
; calls: Sub_0224F98C, Sub_02254E38
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224FA64 38402de9
	ldr      r4, [pc, #0x90]          ; 0224FA68 90409fe5
	ldrb     r0, [r4]                 ; 0224FA6C 0000d4e5
	add      r0, r0, #0xf5            ; 0224FA70 f50080e2
	and      r0, r0, #0xff            ; 0224FA74 ff0000e2
	cmp      r0, #2                   ; 0224FA78 020050e3
	bhi      .loc_0224FA88            ; 0224FA7C 0100008a
	bl       Sub_0224F98C             ; 0224FA80 c1ffffeb
	pop      {r3, r4, r5, pc}         ; 0224FA84 3880bde8
.loc_0224FA88:
	bl       Sub_02254E38             ; 0224FA88 ea1400eb
	mov      r5, r0                   ; 0224FA8C 0050a0e1
	ldrh     r0, [r4, #4]             ; 0224FA90 b400d4e1
	mov      r1, #0x1d                ; 0224FA94 1d10a0e3
	bl       Math_020012B8            ; 0224FA98 06c6f6eb
	ldrb     r1, [r4, #2]             ; 0224FA9C 0210d4e5
	add      r1, r1, r0               ; 0224FAA0 001081e0
	cmp      r1, #2                   ; 0224FAA4 020051e3
	beq      .loc_0224FAB8            ; 0224FAA8 0200000a
	cmp      r1, #6                   ; 0224FAAC 060051e3
	beq      .loc_0224FAD0            ; 0224FAB0 0600000a
	b        .loc_0224FAEC            ; 0224FAB4 0c0000ea
.loc_0224FAB8:
	ldrb     r0, [r5, #0xf5]          ; 0224FAB8 f500d5e5
	cmp      r0, #0                   ; 0224FABC 000050e3
	movne    r0, #2                   ; 0224FAC0 0200a013
	strbne   r0, [r4]                 ; 0224FAC4 0000c415
	moveq    r0, #3                   ; 0224FAC8 0300a003
	b        .loc_0224FAE4            ; 0224FACC 040000ea
.loc_0224FAD0:
	ldrb     r0, [r5, #0xf6]          ; 0224FAD0 f600d5e5
	cmp      r0, #0                   ; 0224FAD4 000050e3
	movne    r0, #7                   ; 0224FAD8 0700a013
	strbne   r0, [r4]                 ; 0224FADC 0000c415
	moveq    r0, #8                   ; 0224FAE0 0800a003
.loc_0224FAE4:
	strbeq   r0, [r4]                 ; 0224FAE4 0000c405
	b        .loc_0224FAF8            ; 0224FAE8 020000ea
.loc_0224FAEC:
	; ptr 0x0226005A
	ldr      r0, [pc, #0x10]          ; 0224FAEC 10009fe5
	ldrb     r0, [r0, r1]             ; 0224FAF0 0100d0e7
	strb     r0, [r4]                 ; 0224FAF4 0000c4e5
.loc_0224FAF8:
	bl       Sub_0224F98C             ; 0224FAF8 a3ffffeb
	pop      {r3, r4, r5, pc}         ; 0224FAFC 3880bde8
	.word    0x02263FEC          ; 0224FB00
	.word    0x0226005A          ; 0224FB04


Sub_0224FB08::
; General logic (not yet identified)
; arm at 0x0224FB08, 0x2C bytes
; calls: Memcpy_0224F744, Sub_0224F98C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0224FB08 10402de9
	ldr      r4, [pc, #0x18]          ; 0224FB0C 18409fe5
	; ptr 0x0226006C
	ldr      r1, [pc, #0x18]          ; 0224FB10 18109fe5
	strb     r0, [r4]                 ; 0224FB14 0000c4e5
	ldrb     r0, [r1, r0]             ; 0224FB18 0000d1e7
	bl       Memcpy_0224F744          ; 0224FB1C 08ffffeb
	strb     r0, [r4, #2]             ; 0224FB20 0200c4e5
	bl       Sub_0224F98C             ; 0224FB24 98ffffeb
	pop      {r4, pc}                 ; 0224FB28 1080bde8
	.word    0x02263FEC          ; 0224FB2C
	.word    0x0226006C          ; 0224FB30


Sub_0224FB34::
; General logic (not yet identified)
; arm at 0x0224FB34, 0x290 bytes
; calls: Sub_02254E38, Sub_022559E0, Sub_0224EC28, Thunk_022543E0, Sub_0225D0B4, Sub_0224F98C, Sub_0224FA64
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0224FB34 70402de9
	mov      r5, r0                   ; 0224FB38 0050a0e1
	bl       Sub_02254E38             ; 0224FB3C bd1400eb
	ldr      r6, [pc, #0x270]         ; 0224FB40 70629fe5
	mov      r4, #0                   ; 0224FB44 0040a0e3
	ldrb     r1, [r6]                 ; 0224FB48 0010d6e5
	cmp      r1, #8                   ; 0224FB4C 080051e3
	ldrbeq   r0, [r0, #0xf5]          ; 0224FB50 f500d005
	cmpeq    r0, #0                   ; 0224FB54 00005003
	bne      .loc_0224FB68            ; 0224FB58 0200001a
	cmp      r5, #0                   ; 0224FB5C 000055e3
	cmpne    r5, #2                   ; 0224FB60 02005513
	popeq    {r4, r5, r6, pc}         ; 0224FB64 7080bd08
.loc_0224FB68:
	cmp      r1, #0                   ; 0224FB68 000051e3
	bgt      .loc_0224FB78            ; 0224FB6C 010000ca
	beq      .loc_0224FB98            ; 0224FB70 0800000a
	b        .loc_0224FCC4            ; 0224FB74 520000ea
.loc_0224FB78:
	sub      r0, r1, #0xa             ; 0224FB78 0a0041e2
	cmp      r0, #3                   ; 0224FB7C 030050e3
	addls    pc, pc, r0, lsl #2       ; 0224FB80 00f18f90
	b        .loc_0224FCC4            ; 0224FB84 4e0000ea
.loc_0224FB88:
	b        .loc_0224FBBC            ; 0224FB88 0b0000ea
.loc_0224FB8C:
	b        .loc_0224FBE8            ; 0224FB8C 150000ea
.loc_0224FB90:
	b        .loc_0224FC44            ; 0224FB90 2b0000ea
.loc_0224FB94:
	b        .loc_0224FC44            ; 0224FB94 2a0000ea
.loc_0224FB98:
	cmp      r5, #1                   ; 0224FB98 010055e3
	moveq    r0, #0xb                 ; 0224FB9C 0b00a003
	strbeq   r0, [r6]                 ; 0224FBA0 0000c605
	beq      .loc_0224FD98            ; 0224FBA4 7b00000a
	cmp      r5, #3                   ; 0224FBA8 030055e3
	ldrbeq   r0, [r6, #2]             ; 0224FBAC 0200d605
	addeq    r0, r0, #1               ; 0224FBB0 01008002
	strbeq   r0, [r6, #2]             ; 0224FBB4 0200c605
	b        .loc_0224FBE0            ; 0224FBB8 080000ea
.loc_0224FBBC:
	cmp      r5, #1                   ; 0224FBBC 010055e3
	ldrbeq   r0, [r6, #2]             ; 0224FBC0 0200d605
	subeq    r0, r0, #1               ; 0224FBC4 01004002
	strbeq   r0, [r6, #2]             ; 0224FBC8 0200c605
	beq      .loc_0224FD98            ; 0224FBCC 7100000a
	cmp      r5, #3                   ; 0224FBD0 030055e3
	ldreq    r0, [r6, #8]             ; 0224FBD4 08009605
	ldrbeq   r0, [r0, #0x42]          ; 0224FBD8 4200d005
	strbeq   r0, [r6]                 ; 0224FBDC 0000c605
.loc_0224FBE0:
	movne    r4, #2                   ; 0224FBE0 0240a013
	b        .loc_0224FD98            ; 0224FBE4 6b0000ea
.loc_0224FBE8:
	cmp      r5, #1                   ; 0224FBE8 010055e3
	bne      .loc_0224FC18            ; 0224FBEC 0900001a
	ldr      r0, [r6, #8]             ; 0224FBF0 080096e5
	ldrb     r0, [r0, #0x47]          ; 0224FBF4 4700d0e5
	cmp      r0, #0                   ; 0224FBF8 000050e3
	popne    {r4, r5, r6, pc}         ; 0224FBFC 7080bd18
	mov      r0, #9                   ; 0224FC00 0900a0e3
	bl       Sub_022559E0             ; 0224FC04 751700eb
	ldr      r0, [r6, #8]             ; 0224FC08 080096e5
	mov      r1, #1                   ; 0224FC0C 0110a0e3
	strb     r1, [r0, #0x47]          ; 0224FC10 4710c0e5
	pop      {r4, r5, r6, pc}         ; 0224FC14 7080bde8
.loc_0224FC18:
	cmp      r5, #3                   ; 0224FC18 030055e3
	movne    r4, #2                   ; 0224FC1C 0240a013
	bne      .loc_0224FD98            ; 0224FC20 5c00001a
	mov      r5, #0                   ; 0224FC24 0050a0e3
	strb     r5, [r6]                 ; 0224FC28 0050c6e5
	strb     r5, [r6, #2]             ; 0224FC2C 0250c6e5
	strh     r5, [r6, #4]             ; 0224FC30 b450c6e1
	bl       Sub_0224EC28             ; 0224FC34 fbfbffeb
	mov      r0, r5                   ; 0224FC38 0500a0e1
	bl       Thunk_022543E0           ; 0224FC3C e71100eb
	b        .loc_0224FD98            ; 0224FC40 540000ea
.loc_0224FC44:
	ldr      r0, [r6, #8]             ; 0224FC44 080096e5
	cmp      r5, #1                   ; 0224FC48 010055e3
	strb     r1, [r0, #0x42]          ; 0224FC4C 4210c0e5
	bne      .loc_0224FC7C            ; 0224FC50 0900001a
	mov      r0, #0xa                 ; 0224FC54 0a00a0e3
	strb     r0, [r6]                 ; 0224FC58 0000c6e5
	mov      r0, #3                   ; 0224FC5C 0300a0e3
	strb     r0, [r6, #2]             ; 0224FC60 0200c6e5
	mov      r0, #0x91                ; 0224FC64 9100a0e3
	strh     r0, [r6, #4]             ; 0224FC68 b400c6e1
	bl       Sub_0224EC28             ; 0224FC6C edfbffeb
	mov      r0, #0x37                ; 0224FC70 3700a0e3
	bl       Thunk_022543E0           ; 0224FC74 d91100eb
	b        .loc_0224FD98            ; 0224FC78 460000ea
.loc_0224FC7C:
	cmp      r5, #3                   ; 0224FC7C 030055e3
	bne      .loc_0224FCAC            ; 0224FC80 0900001a
	ldr      r0, [r6, #8]             ; 0224FC84 080096e5
	ldrb     r0, [r0, #0x47]          ; 0224FC88 4700d0e5
	cmp      r0, #0                   ; 0224FC8C 000050e3
	popne    {r4, r5, r6, pc}         ; 0224FC90 7080bd18
	mov      r0, #9                   ; 0224FC94 0900a0e3
	bl       Sub_022559E0             ; 0224FC98 501700eb
	ldr      r0, [r6, #8]             ; 0224FC9C 080096e5
	mov      r1, #1                   ; 0224FCA0 0110a0e3
	strb     r1, [r0, #0x47]          ; 0224FCA4 4710c0e5
	pop      {r4, r5, r6, pc}         ; 0224FCA8 7080bde8
.loc_0224FCAC:
	cmp      r1, #0xc                 ; 0224FCAC 0c0051e3
	moveq    r0, #0xd                 ; 0224FCB0 0d00a003
	strbeq   r0, [r6]                 ; 0224FCB4 0000c605
	movne    r0, #0xc                 ; 0224FCB8 0c00a013
	strbne   r0, [r6]                 ; 0224FCBC 0000c615
	b        .loc_0224FD98            ; 0224FCC0 340000ea
.loc_0224FCC4:
	cmp      r5, #1                   ; 0224FCC4 010055e3
	bne      .loc_0224FD08            ; 0224FCC8 0e00001a
	ldrb     r0, [r6, #2]             ; 0224FCCC 0200d6e5
	cmp      r0, #0                   ; 0224FCD0 000050e3
	subne    r0, r0, #1               ; 0224FCD4 01004012
	strbne   r0, [r6, #2]             ; 0224FCD8 0200c615
	bne      .loc_0224FD98            ; 0224FCDC 2d00001a
	mov      r0, #0x13                ; 0224FCE0 1300a0e3
	bl       Sub_022559E0             ; 0224FCE4 3d1700eb
	mov      r0, #0                   ; 0224FCE8 0000a0e3
	; func pointer
	ldr      r1, [pc, #0xc8]          ; 0224FCEC c8109fe5
	mov      r2, r0                   ; 0224FCF0 0020a0e1
	mov      r3, #0x78                ; 0224FCF4 7830a0e3
	bl       Sub_0225D0B4             ; 0224FCF8 ed3400eb
	ldr      r1, [r6, #8]             ; 0224FCFC 081096e5
	str      r0, [r1, #0x38]          ; 0224FD00 380081e5
	pop      {r4, r5, r6, pc}         ; 0224FD04 7080bde8
.loc_0224FD08:
	cmp      r5, #3                   ; 0224FD08 030055e3
	bne      .loc_0224FD4C            ; 0224FD0C 0e00001a
	ldrb     r0, [r6, #2]             ; 0224FD10 0200d6e5
	cmp      r0, #3                   ; 0224FD14 030050e3
	addlo    r0, r0, #1               ; 0224FD18 01008032
	strblo   r0, [r6, #2]             ; 0224FD1C 0200c635
	blo      .loc_0224FD98            ; 0224FD20 1c00003a
	mov      r0, #0x13                ; 0224FD24 1300a0e3
	bl       Sub_022559E0             ; 0224FD28 2c1700eb
	mov      r0, #0                   ; 0224FD2C 0000a0e3
	; func pointer
	ldr      r1, [pc, #0x88]          ; 0224FD30 88109fe5
	mov      r2, r0                   ; 0224FD34 0020a0e1
	mov      r3, #0x78                ; 0224FD38 7830a0e3
	bl       Sub_0225D0B4             ; 0224FD3C dc3400eb
	ldr      r1, [r6, #8]             ; 0224FD40 081096e5
	str      r0, [r1, #0x38]          ; 0224FD44 380081e5
	pop      {r4, r5, r6, pc}         ; 0224FD48 7080bde8
.loc_0224FD4C:
	cmp      r1, #2                   ; 0224FD4C 020051e3
	moveq    r0, #3                   ; 0224FD50 0300a003
	mov      r4, #2                   ; 0224FD54 0240a0e3
	strbeq   r0, [r6]                 ; 0224FD58 0000c605
	beq      .loc_0224FD8C            ; 0224FD5C 0a00000a
	cmp      r1, #3                   ; 0224FD60 030051e3
	strbeq   r4, [r6]                 ; 0224FD64 0040c605
	beq      .loc_0224FD8C            ; 0224FD68 0700000a
	cmp      r1, #7                   ; 0224FD6C 070051e3
	moveq    r0, #8                   ; 0224FD70 0800a003
	strbeq   r0, [r6]                 ; 0224FD74 0000c605
	beq      .loc_0224FD8C            ; 0224FD78 0300000a
	cmp      r1, #8                   ; 0224FD7C 080051e3
	bne      .loc_0224FD98            ; 0224FD80 0400001a
	mov      r0, #7                   ; 0224FD84 0700a0e3
	strb     r0, [r6]                 ; 0224FD88 0000c6e5
.loc_0224FD8C:
	mov      r0, #8                   ; 0224FD8C 0800a0e3
	bl       Sub_022559E0             ; 0224FD90 121700eb
	bl       Sub_0224F98C             ; 0224FD94 fcfeffeb
.loc_0224FD98:
	cmp      r4, #2                   ; 0224FD98 020054e3
	popeq    {r4, r5, r6, pc}         ; 0224FD9C 7080bd08
	mov      r0, #8                   ; 0224FDA0 0800a0e3
	bl       Sub_022559E0             ; 0224FDA4 0d1700eb
	cmp      r4, #0                   ; 0224FDA8 000054e3
	popne    {r4, r5, r6, pc}         ; 0224FDAC 7080bd18
	bl       Sub_0224FA64             ; 0224FDB0 2bffffeb
	pop      {r4, r5, r6, pc}         ; 0224FDB4 7080bde8
	.word    0x02263FEC          ; 0224FDB8
	; func pointer -> Sub_0224F7AC
	.word    0x0224F7AC          ; 0224FDBC
	; func pointer -> Sub_0224F870
	.word    0x0224F870          ; 0224FDC0


Sub_0224FDC4::
; Leaf function (calls nothing)
; arm at 0x0224FDC4, 0x34 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x20]          ; 0224FDC4 20009fe5
	; ptr 0x02260038
	ldr      r1, [pc, #0x20]          ; 0224FDC8 20109fe5
	ldrb     r2, [r0]                 ; 0224FDCC 0020d0e5
	ldr      r0, [r0, #8]             ; 0224FDD0 080090e5
	; func pointer
	ldr      ip, [pc, #0x18]          ; 0224FDD4 18c09fe5
	sub      r2, r2, #0xb             ; 0224FDD8 0b2042e2
	ldrb     r1, [r1, r2]             ; 0224FDDC 0210d1e7
	ldr      r0, [r0, #0x10]          ; 0224FDE0 100090e5
	mov      r2, r1                   ; 0224FDE4 0120a0e1
	bx       ip                       ; 0224FDE8 1cff2fe1
	.word    0x02263FEC          ; 0224FDEC
	.word    0x02260038          ; 0224FDF0
	; func pointer -> Sub_022541E4
	.word    0x022541E4          ; 0224FDF4


Sub_0224FDF8::
; Contains a loop
; arm at 0x0224FDF8, 0x54 bytes
; calls: Sub_0224EC28
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224FDF8 38402de9
	ldr      r5, [pc, #0x44]          ; 0224FDFC 44509fe5
	mov      r4, #0                   ; 0224FE00 0040a0e3
.loc_0224FE04:
	ldr      r0, [r5, #8]             ; 0224FE04 080095e5
	add      r1, r0, r4               ; 0224FE08 041080e0
	ldrb     r0, [r1, #4]             ; 0224FE0C 0400d1e5
	cmp      r0, #0                   ; 0224FE10 000050e3
	beq      .loc_0224FE38            ; 0224FE14 0700000a
	sub      r0, r0, #1               ; 0224FE18 010040e2
	strb     r0, [r1, #4]             ; 0224FE1C 0400c1e5
	ldr      r0, [r5, #8]             ; 0224FE20 080095e5
	add      r0, r0, r4               ; 0224FE24 040080e0
	ldrb     r0, [r0, #4]             ; 0224FE28 0400d0e5
	cmp      r0, #0                   ; 0224FE2C 000050e3
	bne      .loc_0224FE38            ; 0224FE30 0000001a
	bl       Sub_0224EC28             ; 0224FE34 7bfbffeb
.loc_0224FE38:
	add      r4, r4, #1               ; 0224FE38 014084e2
	cmp      r4, #4                   ; 0224FE3C 040054e3
	blt      .loc_0224FE04            ; 0224FE40 efffffba
	pop      {r3, r4, r5, pc}         ; 0224FE44 3880bde8
	.word    0x02263FEC          ; 0224FE48


Memcpy_0224FE4C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224FE4C, 0xA8 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0224FE4C 18402de9
	sub      sp, sp, #4               ; 0224FE50 04d04de2
	; ptr 0x022600E0
	ldr      r1, [pc, #0x90]          ; 0224FE54 90109fe5
	ldr      r0, [pc, #0x90]          ; 0224FE58 90009fe5
	ldrb     ip, [r1]                 ; 0224FE5C 00c0d1e5
	ldrb     r3, [r1, #1]             ; 0224FE60 0130d1e5
	ldrb     r2, [r1, #2]             ; 0224FE64 0220d1e5
	ldrb     r1, [r1, #3]             ; 0224FE68 0310d1e5
	strb     r3, [sp, #1]             ; 0224FE6C 0130cde5
	ldrb     r4, [r0]                 ; 0224FE70 0040d0e5
	add      lr, sp, #0               ; 0224FE74 00e08de2
	strb     ip, [sp]                 ; 0224FE78 00c0cde5
	strb     r2, [sp, #2]             ; 0224FE7C 0220cde5
	strb     r1, [sp, #3]             ; 0224FE80 0310cde5
	mov      r3, #0                   ; 0224FE84 0030a0e3
.loc_0224FE88:
	ldrb     r0, [lr, r3]             ; 0224FE88 0300dee7
	cmp      r4, r0                   ; 0224FE8C 000054e1
	bne      .loc_0224FED8            ; 0224FE90 1000001a
	ldr      r0, [pc, #0x54]          ; 0224FE94 54009fe5
	mov      r2, #0x14                ; 0224FE98 1420a0e3
	ldr      r1, [r0, #8]             ; 0224FE9C 081090e5
	tst      r3, #1                   ; 0224FEA0 010013e3
	add      r1, r1, r3               ; 0224FEA4 031081e0
	strb     r2, [r1, #4]             ; 0224FEA8 0420c1e5
	ldr      r1, [r0, #8]             ; 0224FEAC 081090e5
	subne    r0, r3, #1               ; 0224FEB0 01004312
	addne    r0, r1, r0               ; 0224FEB4 00008110
	movne    r1, #0                   ; 0224FEB8 0010a013
	strbne   r1, [r0, #4]             ; 0224FEBC 0410c015
	addeq    r0, r3, #1               ; 0224FEC0 01008302
	addeq    r0, r1, r0               ; 0224FEC4 00008100
	moveq    r1, #0                   ; 0224FEC8 0010a003
	strbeq   r1, [r0, #4]             ; 0224FECC 0410c005
	add      sp, sp, #4               ; 0224FED0 04d08de2
	pop      {r3, r4, pc}             ; 0224FED4 1880bde8
.loc_0224FED8:
	add      r3, r3, #1               ; 0224FED8 013083e2
	cmp      r3, #4                   ; 0224FEDC 040053e3
	blt      .loc_0224FE88            ; 0224FEE0 e8ffffba
	add      sp, sp, #4               ; 0224FEE4 04d08de2
	pop      {r3, r4, pc}             ; 0224FEE8 1880bde8
	.word    0x022600E0          ; 0224FEEC
	.word    0x02263FEC          ; 0224FEF0


Sub_0224FEF4::
; General logic (not yet identified)
; arm at 0x0224FEF4, 0xA0 bytes
; calls: Sub_02254E38
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0224FEF4 10402de9
	bl       Sub_02254E38             ; 0224FEF8 ce1300eb
	mov      r4, r0                   ; 0224FEFC 0040a0e1
	ldrb     r0, [r4, #0x40]          ; 0224FF00 4000d4e5
	cmp      r0, #0                   ; 0224FF04 000050e3
	moveq    r0, #0                   ; 0224FF08 0000a003
	popeq    {r4, pc}                 ; 0224FF0C 1080bd08
	ldrb     r0, [r4, #0xf6]          ; 0224FF10 f600d4e5
	cmp      r0, #0                   ; 0224FF14 000050e3
	bne      .loc_0224FF40            ; 0224FF18 0800001a
	add      r0, r4, #0xc8            ; 0224FF1C c80084e2
	bl       GamespySub_0205FB14      ; 0224FF20 fb3ef8eb
	cmp      r0, #0                   ; 0224FF24 000050e3
	bne      .loc_0224FF40            ; 0224FF28 0400001a
	add      r0, r4, #0xcc            ; 0224FF2C cc0084e2
	bl       GamespySub_0205FB14      ; 0224FF30 f73ef8eb
	cmp      r0, #0                   ; 0224FF34 000050e3
	moveq    r0, #0                   ; 0224FF38 0000a003
	popeq    {r4, pc}                 ; 0224FF3C 1080bd08
.loc_0224FF40:
	ldrb     r0, [r4, #0xf5]          ; 0224FF40 f500d4e5
	cmp      r0, #0                   ; 0224FF44 000050e3
	bne      .loc_0224FF8C            ; 0224FF48 0f00001a
	add      r0, r4, #0xc0            ; 0224FF4C c00084e2
	bl       GamespySub_0205FB14      ; 0224FF50 ef3ef8eb
	cmp      r0, #0                   ; 0224FF54 000050e3
	moveq    r0, #0                   ; 0224FF58 0000a003
	popeq    {r4, pc}                 ; 0224FF5C 1080bd08
	add      r0, r4, #0xc4            ; 0224FF60 c40084e2
	bl       GamespySub_0205FB14      ; 0224FF64 ea3ef8eb
	cmp      r0, #0                   ; 0224FF68 000050e3
	moveq    r0, #0                   ; 0224FF6C 0000a003
	popeq    {r4, pc}                 ; 0224FF70 1080bd08
	add      r0, r4, #0xc0            ; 0224FF74 c00084e2
	add      r1, r4, #0xf0            ; 0224FF78 f01084e2
	bl       GamespySub_0205FAAC      ; 0224FF7C ca3ef8eb
	cmp      r0, #0                   ; 0224FF80 000050e3
	moveq    r0, #0                   ; 0224FF84 0000a003
	popeq    {r4, pc}                 ; 0224FF88 1080bd08
.loc_0224FF8C:
	mov      r0, #1                   ; 0224FF8C 0100a0e3
	pop      {r4, pc}                 ; 0224FF90 1080bde8


Sub_0224FF94::
; General logic (not yet identified)
; arm at 0x0224FF94, 0x40 bytes
; calls: Sub_02256F9C, Sub_022559E0, Sub_02256F58, Sub_0225424C, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224FF94 08402de9
	bl       Sub_02256F9C             ; 0224FF98 ff1b00eb
	cmp      r0, #0                   ; 0224FF9C 000050e3
	popne    {r3, pc}                 ; 0224FFA0 0880bd18
	mov      r0, #6                   ; 0224FFA4 0600a0e3
	bl       Sub_022559E0             ; 0224FFA8 8c1600eb
	bl       Sub_02256F58             ; 0224FFAC e91b00eb
	ldr      r0, [pc, #0x14]          ; 0224FFB0 14009fe5
	ldr      r0, [r0, #8]             ; 0224FFB4 080090e5
	ldr      r0, [r0, #0xc]           ; 0224FFB8 0c0090e5
	bl       Sub_0225424C             ; 0224FFBC a21000eb
	; func pointer
	ldr      r0, [pc, #8]             ; 0224FFC0 08009fe5
	bl       Thunk_02246874           ; 0224FFC4 2adaffeb
	pop      {r3, pc}                 ; 0224FFC8 0880bde8
	.word    0x02263FEC          ; 0224FFCC
	; func pointer -> Sub_0224FFD4
	.word    0x0224FFD4          ; 0224FFD0


Sub_0224FFD4::
; General logic (not yet identified)
; arm at 0x0224FFD4, 0x20 bytes
; calls: Sub_02256FB0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224FFD4 08402de9
	bl       Sub_02256FB0             ; 0224FFD8 f41b00eb
	cmp      r0, #0                   ; 0224FFDC 000050e3
	popne    {r3, pc}                 ; 0224FFE0 0880bd18
	; func pointer
	ldr      r0, [pc, #4]             ; 0224FFE4 04009fe5
	bl       Thunk_02246874           ; 0224FFE8 21daffeb
	pop      {r3, pc}                 ; 0224FFEC 0880bde8
	; func pointer -> Sub_0224E1C8
	.word    0x0224E1C8          ; 0224FFF0


Thunk_0224FFF4::
; Thunk/veneer: forwards control to another routine
; arm at 0x0224FFF4, 0x10 bytes
; called from 3 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 0224FFF4 04109fe5
	strb     r0, [r1, #1]             ; 0224FFF8 0100c1e5
	bx       lr                       ; 0224FFFC 1eff2fe1
	.word    0x02263FEC          ; 02250000


Display_02250004::
; General logic (not yet identified)
; arm at 0x02250004, 0x20 bytes, class: display
; calls: UiJbBgStep3_02250024, Sub_02243124, Sub_0225530C, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02250004 08402de9
	bl       UiJbBgStep3_02250024     ; 02250008 050000eb
	bl       Sub_02243124             ; 0225000C 44ccffeb
	bl       Sub_0225530C             ; 02250010 bd1400eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02250014 04009fe5
	bl       Thunk_02246874           ; 02250018 15daffeb
	pop      {r3, pc}                 ; 0225001C 0880bde8
	; func pointer -> Display_022500B8
	.word    0x022500B8          ; 02250020


UiJbBgStep3_02250024::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/jbBgStep3.ncg.l" | "char/ybBgStep3.ncl.l" | "char/xb4None.nsc.l"
; arm at 0x02250024, 0x94 bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02250024 08402de9
	; string "char/jbBgStep3.ncg.l"
	ldr      r0, [pc, #0x68]          ; 02250028 68009fe5
	; func pointer
	ldr      r1, [pc, #0x68]          ; 0225002C 68109fe5
	bl       UiSub_02242C24           ; 02250030 fbcaffeb
	; string "char/ybBgStep3.ncl.l"
	ldr      r0, [pc, #0x64]          ; 02250034 64009fe5
	; func pointer
	ldr      r1, [pc, #0x64]          ; 02250038 64109fe5
	bl       UiSub_02242C24           ; 0225003C f8caffeb
	; string "char/xb4None.nsc.l"
	ldr      r0, [pc, #0x60]          ; 02250040 60009fe5
	; func pointer
	ldr      r1, [pc, #0x60]          ; 02250044 60109fe5
	bl       UiSub_02242C24           ; 02250048 f5caffeb
	; HW: Engine B display regs
	ldr      r2, [pc, #0x5c]          ; 0225004C 5c209fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x5c]          ; 02250050 5c109fe5
	; HW: Engine B display regs
	ldrh     r0, [r2]                 ; 02250054 b000d2e1
	bic      r0, r0, #3               ; 02250058 0300c0e3
	orr      r0, r0, #3               ; 0225005C 030080e3
	; HW: Engine B display regs
	strh     r0, [r2]                 ; 02250060 b000c2e1
	; HW: Engine B display regs
	ldrh     r0, [r2, #2]             ; 02250064 b200d2e1
	bic      r0, r0, #3               ; 02250068 0300c0e3
	orr      r0, r0, #3               ; 0225006C 030080e3
	; HW: Engine B display regs
	strh     r0, [r2, #2]             ; 02250070 b200c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 02250074 b000d1e1
	bic      r0, r0, #3               ; 02250078 0300c0e3
	orr      r0, r0, #3               ; 0225007C 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 02250080 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 02250084 b200d1e1
	bic      r0, r0, #3               ; 02250088 0300c0e3
	orr      r0, r0, #3               ; 0225008C 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 02250090 b200c1e1
	pop      {r3, pc}                 ; 02250094 0880bde8
	; ptr to string "char/jbBgStep3.ncg.l"
	.word    0x02261010          ; 02250098
	.word    0x02002C80          ; 0225009C
	; ptr to string "char/ybBgStep3.ncl.l"
	.word    0x02261028          ; 022500A0
	.word    0x02002440          ; 022500A4
	; ptr to string "char/xb4None.nsc.l"
	.word    0x02261040          ; 022500A8
	.word    0x02002900          ; 022500AC
	; HW: Engine B display regs
	.word    0x04001008          ; 022500B0
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 022500B4


Display_022500B8::
; General logic (not yet identified)
; arm at 0x022500B8, 0x68 bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 022500B8 f0412de9
	mov      r7, #1                   ; 022500BC 0170a0e3
	mov      r8, #2                   ; 022500C0 0280a0e3
	mov      r6, #8                   ; 022500C4 0860a0e3
	mov      r0, r8                   ; 022500C8 0800a0e1
	mov      r1, r7                   ; 022500CC 0710a0e1
	mov      r2, r7                   ; 022500D0 0720a0e1
	mov      r3, r6                   ; 022500D4 0630a0e1
	bl       Display_0225AFD8         ; 022500D8 be2b00eb
	mov      r5, #0                   ; 022500DC 0050a0e3
	mov      r4, #0x14                ; 022500E0 1440a0e3
	mov      r0, r8                   ; 022500E4 0800a0e1
	mov      r1, r5                   ; 022500E8 0510a0e1
	mov      r2, r4                   ; 022500EC 0420a0e1
	mov      r3, r6                   ; 022500F0 0630a0e1
	bl       Display_0225AFD8         ; 022500F4 b72b00eb
	mov      r0, r7                   ; 022500F8 0700a0e1
	mov      r1, r7                   ; 022500FC 0710a0e1
	bl       GxDispLayersOn           ; 02250100 5a2e00eb
	mov      r0, r5                   ; 02250104 0500a0e1
	mov      r1, r4                   ; 02250108 0410a0e1
	bl       GxDispLayersOn           ; 0225010C 572e00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02250110 04009fe5
	bl       Thunk_02246874           ; 02250114 d6d9ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02250118 f081bde8
	; func pointer -> Display_02250120
	.word    0x02250120          ; 0225011C


Display_02250120::
; General logic (not yet identified)
; arm at 0x02250120, 0x54 bytes, class: display
; calls: Sub_0225AFB4, Display_02256C3C, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02250120 38402de9
	mov      r5, #1                   ; 02250124 0150a0e3
	mov      r0, r5                   ; 02250128 0500a0e1
	bl       Sub_0225AFB4             ; 0225012C a02b00eb
	cmp      r0, #0                   ; 02250130 000050e3
	popne    {r3, r4, r5, pc}         ; 02250134 3880bd18
	mov      r4, #0                   ; 02250138 0040a0e3
	mov      r0, r4                   ; 0225013C 0400a0e1
	bl       Sub_0225AFB4             ; 02250140 9b2b00eb
	cmp      r0, #0                   ; 02250144 000050e3
	popne    {r3, r4, r5, pc}         ; 02250148 3880bd18
	mov      r1, #5                   ; 0225014C 0510a0e3
	mov      r2, r5                   ; 02250150 0520a0e1
	sub      r3, r1, #6               ; 02250154 063041e2
	mov      r0, #0x44                ; 02250158 4400a0e3
	str      r4, [sp]                 ; 0225015C 00408de5
	bl       Display_02256C3C         ; 02250160 b51a00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02250164 04009fe5
	bl       Thunk_02246874           ; 02250168 c1d9ffeb
	pop      {r3, r4, r5, pc}         ; 0225016C 3880bde8
	; func pointer -> Sub_02250174
	.word    0x02250174          ; 02250170


Sub_02250174::
; General logic (not yet identified)
; arm at 0x02250174, 0x28 bytes
; calls: Thunk_0225019C, Thunk_022501A0, Sub_02256FB0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02250174 08402de9
	bl       Thunk_0225019C           ; 02250178 070000eb
	bl       Thunk_022501A0           ; 0225017C 070000eb
	bl       Sub_02256FB0             ; 02250180 8a1b00eb
	cmp      r0, #0                   ; 02250184 000050e3
	popne    {r3, pc}                 ; 02250188 0880bd18
	; func pointer
	ldr      r0, [pc, #4]             ; 0225018C 04009fe5
	bl       Thunk_02246874           ; 02250190 b7d9ffeb
	pop      {r3, pc}                 ; 02250194 0880bde8
	; func pointer -> Display_022501A4
	.word    0x022501A4          ; 02250198


Thunk_0225019C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0225019C, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 0225019C 1eff2fe1


Thunk_022501A0::
; Thunk/veneer: forwards control to another routine
; arm at 0x022501A0, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 022501A0 1eff2fe1


Display_022501A4::
; General logic (not yet identified)
; arm at 0x022501A4, 0x44 bytes, class: display
; calls: Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022501A4 38402de9
	mov      r5, #3                   ; 022501A8 0350a0e3
	mov      r1, #1                   ; 022501AC 0110a0e3
	mov      r4, #8                   ; 022501B0 0840a0e3
	mov      r0, r5                   ; 022501B4 0500a0e1
	mov      r2, r1                   ; 022501B8 0120a0e1
	mov      r3, r4                   ; 022501BC 0430a0e1
	bl       Display_0225AFD8         ; 022501C0 842b00eb
	mov      r0, r5                   ; 022501C4 0500a0e1
	mov      r3, r4                   ; 022501C8 0430a0e1
	mov      r1, #0                   ; 022501CC 0010a0e3
	mov      r2, #0x14                ; 022501D0 1420a0e3
	bl       Display_0225AFD8         ; 022501D4 7f2b00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 022501D8 04009fe5
	bl       Thunk_02246874           ; 022501DC a4d9ffeb
	pop      {r3, r4, r5, pc}         ; 022501E0 3880bde8
	; func pointer -> Sub_022501E8
	.word    0x022501E8          ; 022501E4


Sub_022501E8::
; General logic (not yet identified)
; arm at 0x022501E8, 0x64 bytes
; calls: Sub_0225AFB4, Sub_02242B88, GxDispLayersOff, Sub_02246884, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022501E8 38402de9
	mov      r5, #1                   ; 022501EC 0150a0e3
	mov      r0, r5                   ; 022501F0 0500a0e1
	bl       Sub_0225AFB4             ; 022501F4 6e2b00eb
	cmp      r0, #0                   ; 022501F8 000050e3
	popne    {r3, r4, r5, pc}         ; 022501FC 3880bd18
	mov      r4, #0                   ; 02250200 0040a0e3
	mov      r0, r4                   ; 02250204 0400a0e1
	bl       Sub_0225AFB4             ; 02250208 692b00eb
	cmp      r0, #0                   ; 0225020C 000050e3
	popne    {r3, r4, r5, pc}         ; 02250210 3880bd18
	bl       Sub_02242B88             ; 02250214 5bcaffeb
	mov      r0, r5                   ; 02250218 0500a0e1
	mov      r1, r5                   ; 0225021C 0510a0e1
	bl       GxDispLayersOff          ; 02250220 272e00eb
	mov      r0, r4                   ; 02250224 0400a0e1
	mov      r1, #0x14                ; 02250228 1410a0e3
	bl       GxDispLayersOff          ; 0225022C 242e00eb
	mov      r1, r5                   ; 02250230 0510a0e1
	mov      r0, #2                   ; 02250234 0200a0e3
	bl       Sub_02246884             ; 02250238 91d9ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 0225023C 04009fe5
	bl       Thunk_02246874           ; 02250240 8bd9ffeb
	pop      {r3, r4, r5, pc}         ; 02250244 3880bde8
	; func pointer -> Sub_022516C4
	.word    0x022516C4          ; 02250248


Sub_0225024C::
; Leaf function (calls nothing)
; arm at 0x0225024C, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 0225024C 14009fe5
	ldrh     r0, [r0]                 ; 02250250 b000d0e1
	and      r0, r0, #0x8000          ; 02250254 020900e2
	asrs     r0, r0, #0xf             ; 02250258 c007b0e1
	movne    r0, #1                   ; 0225025C 0100a013
	moveq    r0, #0                   ; 02250260 0000a003
	bx       lr                       ; 02250264 1eff2fe1
	.word    0x02FFFFA8          ; 02250268


Sub_0225026C::
; General logic (not yet identified)
; arm at 0x0225026C, 0x3C bytes
; calls: UiXb4Multi_022502A8, Sub_02243124, Sub_02242CEC, Sub_02242270, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225026C 08402de9
	ldr      r0, [pc, #0x28]          ; 02250270 28009fe5
	mov      r1, #0                   ; 02250274 0010a0e3
	strb     r1, [r0]                 ; 02250278 0010c0e5
	bl       UiXb4Multi_022502A8      ; 0225027C 090000eb
	bl       Sub_02243124             ; 02250280 a7cbffeb
	mov      r0, #0x25                ; 02250284 2500a0e3
	bl       Sub_02242CEC             ; 02250288 97caffeb
	mov      r0, #1                   ; 0225028C 0100a0e3
	bl       Sub_02242270             ; 02250290 f6c7ffeb
	; func pointer
	ldr      r0, [pc, #8]             ; 02250294 08009fe5
	bl       Thunk_02246874           ; 02250298 75d9ffeb
	pop      {r3, pc}                 ; 0225029C 0880bde8
	.word    0x02263FF8          ; 022502A0
	; func pointer -> Display_02250328
	.word    0x02250328          ; 022502A4


UiXb4Multi_022502A8::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/xb4Multi.nsc.l"
; arm at 0x022502A8, 0x80 bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022502A8 08402de9
	; string "char/xb4Multi.nsc.l"
	ldr      r0, [pc, #0x64]          ; 022502AC 64009fe5
	; func pointer
	ldr      r1, [pc, #0x64]          ; 022502B0 64109fe5
	bl       UiSub_02242C24           ; 022502B4 5acaffeb
	; HW: Engine B display regs
	ldr      r3, [pc, #0x60]          ; 022502B8 60309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x60]          ; 022502BC 60109fe5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 022502C0 b000d3e1
	sub      r2, r3, #0x1000          ; 022502C4 012a43e2
	bic      r0, r0, #3               ; 022502C8 0300c0e3
	orr      r0, r0, #3               ; 022502CC 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 022502D0 b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 022502D4 b200d3e1
	bic      r0, r0, #3               ; 022502D8 0300c0e3
	orr      r0, r0, #3               ; 022502DC 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 022502E0 b200c3e1
	ldrh     r0, [r2]                 ; 022502E4 b000d2e1
	bic      r0, r0, #3               ; 022502E8 0300c0e3
	orr      r0, r0, #3               ; 022502EC 030080e3
	strh     r0, [r2]                 ; 022502F0 b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 022502F4 b000d1e1
	bic      r0, r0, #3               ; 022502F8 0300c0e3
	orr      r0, r0, #3               ; 022502FC 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 02250300 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 02250304 b200d1e1
	bic      r0, r0, #3               ; 02250308 0300c0e3
	orr      r0, r0, #3               ; 0225030C 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 02250310 b200c1e1
	pop      {r3, pc}                 ; 02250314 0880bde8
	; ptr to string "char/xb4Multi.nsc.l"
	.word    0x02261054          ; 02250318
	.word    0x02002900          ; 0225031C
	; HW: Engine B display regs
	.word    0x04001008          ; 02250320
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 02250324


Display_02250328::
; General logic (not yet identified)
; arm at 0x02250328, 0x3C bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02250328 38402de9
	mov      r5, #0                   ; 0225032C 0050a0e3
	mov      r4, #0x15                ; 02250330 1540a0e3
	mov      r1, r5                   ; 02250334 0510a0e1
	mov      r2, r4                   ; 02250338 0420a0e1
	mov      r0, #2                   ; 0225033C 0200a0e3
	mov      r3, #8                   ; 02250340 0830a0e3
	bl       Display_0225AFD8         ; 02250344 232b00eb
	mov      r0, r5                   ; 02250348 0500a0e1
	mov      r1, r4                   ; 0225034C 0410a0e1
	bl       GxDispLayersOn           ; 02250350 c62d00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02250354 04009fe5
	bl       Thunk_02246874           ; 02250358 45d9ffeb
	pop      {r3, r4, r5, pc}         ; 0225035C 3880bde8
	; func pointer -> Sub_02250364
	.word    0x02250364          ; 02250360


Sub_02250364::
; General logic (not yet identified)
; arm at 0x02250364, 0x2C bytes
; calls: Sub_0225AFB4, Sub_02242CB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02250364 08402de9
	mov      r0, #0                   ; 02250368 0000a0e3
	bl       Sub_0225AFB4             ; 0225036C 102b00eb
	cmp      r0, #0                   ; 02250370 000050e3
	popne    {r3, pc}                 ; 02250374 0880bd18
	mov      r0, #1                   ; 02250378 0100a0e3
	bl       Sub_02242CB4             ; 0225037C 4ccaffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02250380 04009fe5
	bl       Thunk_02246874           ; 02250384 3ad9ffeb
	pop      {r3, pc}                 ; 02250388 0880bde8
	; func pointer -> Sub_02250390
	.word    0x02250390          ; 0225038C


Sub_02250390::
; General logic (not yet identified)
; arm at 0x02250390, 0x24 bytes
; calls: Sub_02242564, Sub_022425D4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02250390 08402de9
	bl       Sub_02242564             ; 02250394 72c8ffeb
	cmn      r0, #2                   ; 02250398 020070e3
	popeq    {r3, pc}                 ; 0225039C 0880bd08
	bl       Sub_022425D4             ; 022503A0 8bc8ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 022503A4 04009fe5
	bl       Thunk_02246874           ; 022503A8 31d9ffeb
	pop      {r3, pc}                 ; 022503AC 0880bde8
	; func pointer -> Sub_022503B4
	.word    0x022503B4          ; 022503B0


Sub_022503B4::
; General logic (not yet identified)
; arm at 0x022503B4, 0x20 bytes
; calls: Sub_0225059C, Sub_022503D4, Thunk_0225040C, Sub_02250410
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022503B4 08402de9
	mov      r0, #0xa                 ; 022503B8 0a00a0e3
	bl       Sub_02005934             ; 022503BC 5cd5f6eb
	bl       Sub_0225059C             ; 022503C0 750000eb
	bl       Sub_022503D4             ; 022503C4 020000eb
	bl       Thunk_0225040C           ; 022503C8 0f0000eb
	bl       Sub_02250410             ; 022503CC 0f0000eb
	pop      {r3, pc}                 ; 022503D0 0880bde8


Sub_022503D4::
; General logic (not yet identified)
; arm at 0x022503D4, 0x38 bytes
; calls: Sub_0225C258, Sub_02242578, Sub_0225024C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022503D4 08402de9
	mov      r0, #2                   ; 022503D8 0200a0e3
	bl       Sub_0225C258             ; 022503DC 9d2f00eb
	cmp      r0, #0                   ; 022503E0 000050e3
	beq      .loc_022503F4            ; 022503E4 0200000a
	mov      r0, #0                   ; 022503E8 0000a0e3
	bl       Sub_02242578             ; 022503EC 61c8ffeb
	pop      {r3, pc}                 ; 022503F0 0880bde8
.loc_022503F4:
	bl       Sub_0225024C             ; 022503F4 94ffffeb
	cmp      r0, #0                   ; 022503F8 000050e3
	popeq    {r3, pc}                 ; 022503FC 0880bd08
	mov      r0, #0                   ; 02250400 0000a0e3
	bl       Sub_02242578             ; 02250404 5bc8ffeb
	pop      {r3, pc}                 ; 02250408 0880bde8


Thunk_0225040C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0225040C, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 0225040C 1eff2fe1


Sub_02250410::
; General logic (not yet identified)
; arm at 0x02250410, 0x2C bytes
; calls: Sub_02242564, Sub_02255A48, Sub_022559E0, Thunk_02246874
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02250410 08402de9
	bl       Sub_02242564             ; 02250414 52c8ffeb
	cmp      r0, #0                   ; 02250418 000050e3
	popne    {r3, pc}                 ; 0225041C 0880bd18
	bl       Sub_02255A48             ; 02250420 881500eb
	mov      r0, #7                   ; 02250424 0700a0e3
	bl       Sub_022559E0             ; 02250428 6c1500eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0225042C 04009fe5
	bl       Thunk_02246874           ; 02250430 0fd9ffeb
	pop      {r3, pc}                 ; 02250434 0880bde8
	; func pointer -> Sub_0225043C
	.word    0x0225043C          ; 02250438


Sub_0225043C::
; General logic (not yet identified)
; arm at 0x0225043C, 0x20 bytes
; calls: Sub_022425EC, Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225043C 08402de9
	bl       Sub_022425EC             ; 02250440 69c8ffeb
	mov      r0, #8                   ; 02250444 0800a0e3
	bl       Sub_0225B1C4             ; 02250448 5d2b00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0225044C 04009fe5
	bl       Thunk_02246874           ; 02250450 07d9ffeb
	pop      {r3, pc}                 ; 02250454 0880bde8
	; func pointer -> Display_0225045C
	.word    0x0225045C          ; 02250458


Display_0225045C::
; General logic (not yet identified)
; arm at 0x0225045C, 0x74 bytes, class: display
; calls: Sub_0225AFB4, Sub_02242534, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225045C 08402de9
	mov      r0, #1                   ; 02250460 0100a0e3
	bl       Sub_0225AFB4             ; 02250464 d22a00eb
	cmp      r0, #0                   ; 02250468 000050e3
	popne    {r3, pc}                 ; 0225046C 0880bd18
	ldr      r0, [pc, #0x50]          ; 02250470 50009fe5
	ldrb     r0, [r0]                 ; 02250474 0000d0e5
	cmp      r0, #0                   ; 02250478 000050e3
	bne      .loc_02250484            ; 0225047C 0000001a
	bl       Sub_02242534             ; 02250480 2bc8ffeb
.loc_02250484:
	ldr      r0, [pc, #0x3c]          ; 02250484 3c009fe5
	ldrb     r0, [r0]                 ; 02250488 0000d0e5
	cmp      r0, #0                   ; 0225048C 000050e3
	bne      .loc_022504A8            ; 02250490 0400001a
	mov      r1, #1                   ; 02250494 0110a0e3
	mov      r2, r1                   ; 02250498 0120a0e1
	mov      r0, #3                   ; 0225049C 0300a0e3
	mov      r3, #8                   ; 022504A0 0830a0e3
	bl       Display_0225AFD8         ; 022504A4 cb2a00eb
.loc_022504A8:
	mov      r0, #3                   ; 022504A8 0300a0e3
	mov      r1, #0                   ; 022504AC 0010a0e3
	mov      r2, #0x15                ; 022504B0 1520a0e3
	mov      r3, #8                   ; 022504B4 0830a0e3
	bl       Display_0225AFD8         ; 022504B8 c62a00eb
	; func pointer
	ldr      r0, [pc, #8]             ; 022504BC 08009fe5
	bl       Thunk_02246874           ; 022504C0 ebd8ffeb
	pop      {r3, pc}                 ; 022504C4 0880bde8
	.word    0x02263FF8          ; 022504C8
	; func pointer -> Sub_022504D0
	.word    0x022504D0          ; 022504CC


Sub_022504D0::
; General logic (not yet identified)
; arm at 0x022504D0, 0xCC bytes
; calls: Sub_0225AFB4, Sub_022425A8, Sub_0224233C, Sub_0225B6DC, Sub_02242B88, GxDispLayersOff, Sub_02246F28, Sub_02246884 ...
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 022504D0 10402de9
	mov      r0, #0                   ; 022504D4 0000a0e3
	bl       Sub_0225AFB4             ; 022504D8 b52a00eb
	cmp      r0, #0                   ; 022504DC 000050e3
	popne    {r4, pc}                 ; 022504E0 1080bd18
	ldr      r0, [pc, #0xa4]          ; 022504E4 a4009fe5
	ldrb     r0, [r0]                 ; 022504E8 0000d0e5
	cmp      r0, #0                   ; 022504EC 000050e3
	bne      .loc_02250504            ; 022504F0 0300001a
	mov      r0, #1                   ; 022504F4 0100a0e3
	bl       Sub_0225AFB4             ; 022504F8 ad2a00eb
	cmp      r0, #0                   ; 022504FC 000050e3
	popne    {r4, pc}                 ; 02250500 1080bd18
.loc_02250504:
	bl       Sub_022425A8             ; 02250504 27c8ffeb
	cmp      r0, #0                   ; 02250508 000050e3
	popeq    {r4, pc}                 ; 0225050C 1080bd08
	bl       Sub_0224233C             ; 02250510 89c7ffeb
	mov      r0, #0                   ; 02250514 0000a0e3
	bl       Sub_0225B6DC             ; 02250518 6f2c00eb
	ldr      r0, [pc, #0x6c]          ; 0225051C 6c009fe5
	ldrb     r0, [r0]                 ; 02250520 0000d0e5
	cmp      r0, #0                   ; 02250524 000050e3
	bne      .loc_0225053C            ; 02250528 0300001a
	bl       Sub_02242B88             ; 0225052C 95c9ffeb
	mov      r0, #1                   ; 02250530 0100a0e3
	mov      r1, r0                   ; 02250534 0010a0e1
	bl       GxDispLayersOff          ; 02250538 612d00eb
.loc_0225053C:
	mov      r4, #0                   ; 0225053C 0040a0e3
	mov      r0, r4                   ; 02250540 0400a0e1
	mov      r1, #0x15                ; 02250544 1510a0e3
	bl       GxDispLayersOff          ; 02250548 5d2d00eb
	ldr      r0, [pc, #0x3c]          ; 0225054C 3c009fe5
	ldrb     r0, [r0]                 ; 02250550 0000d0e5
	cmp      r0, #0                   ; 02250554 000050e3
	bne      .loc_02250578            ; 02250558 0600001a
	bl       Sub_02246F28             ; 0225055C 71daffeb
	mov      r0, #2                   ; 02250560 0200a0e3
	mov      r1, #1                   ; 02250564 0110a0e3
	bl       Sub_02246884             ; 02250568 c5d8ffeb
	; func pointer
	ldr      r0, [pc, #0x20]          ; 0225056C 20009fe5
	bl       Thunk_02246874           ; 02250570 bfd8ffeb
	pop      {r4, pc}                 ; 02250574 1080bde8
.loc_02250578:
	mov      r0, r4                   ; 02250578 0400a0e1
	mov      r1, r4                   ; 0225057C 0410a0e1
	bl       Sub_02246884             ; 02250580 bfd8ffeb
	; func pointer
	ldr      r0, [pc, #0xc]           ; 02250584 0c009fe5
	bl       Thunk_02246874           ; 02250588 b9d8ffeb
	pop      {r4, pc}                 ; 0225058C 1080bde8
	.word    0x02263FF8          ; 02250590
	; func pointer -> Sub_022523CC
	.word    0x022523CC          ; 02250594
	; func pointer -> Sub_02250698
	.word    0x02250698          ; 02250598


Sub_0225059C::
; General logic (not yet identified)
; arm at 0x0225059C, 0x90 bytes
; calls: Sub_02246F4C, Thunk_02246874, Sub_02255A48, Sub_022559E0, Display_02256C3C, Sub_022425EC
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0225059C 18402de9
	sub      sp, sp, #4               ; 022505A0 04d04de2
	bl       Sub_02246F4C             ; 022505A4 68daffeb
	cmp      r0, #2                   ; 022505A8 020050e3
	beq      .loc_022505C0            ; 022505AC 0300000a
	cmp      r0, #4                   ; 022505B0 040050e3
	beq      .loc_022505DC            ; 022505B4 0800000a
	add      sp, sp, #4               ; 022505B8 04d08de2
	pop      {r3, r4, pc}             ; 022505BC 1880bde8
.loc_022505C0:
	ldr      r1, [pc, #0x58]          ; 022505C0 58109fe5
	mov      r2, #1                   ; 022505C4 0120a0e3
	; func pointer
	ldr      r0, [pc, #0x54]          ; 022505C8 54009fe5
	strb     r2, [r1]                 ; 022505CC 0020c1e5
	bl       Thunk_02246874           ; 022505D0 a7d8ffeb
	add      sp, sp, #4               ; 022505D4 04d08de2
	pop      {r3, r4, pc}             ; 022505D8 1880bde8
.loc_022505DC:
	ldr      r0, [pc, #0x3c]          ; 022505DC 3c009fe5
	mov      r4, #0                   ; 022505E0 0040a0e3
	strb     r4, [r0]                 ; 022505E4 0040c0e5
	bl       Sub_02255A48             ; 022505E8 161500eb
	mov      r0, #9                   ; 022505EC 0900a0e3
	bl       Sub_022559E0             ; 022505F0 fa1400eb
	mov      r1, #1                   ; 022505F4 0110a0e3
	mov      r2, r1                   ; 022505F8 0120a0e1
	sub      r3, r1, #2               ; 022505FC 023041e2
	mov      r0, #0xd                 ; 02250600 0d00a0e3
	str      r4, [sp]                 ; 02250604 00408de5
	bl       Display_02256C3C         ; 02250608 8b1900eb
	bl       Sub_022425EC             ; 0225060C f6c7ffeb
	; func pointer
	ldr      r0, [pc, #0x10]          ; 02250610 10009fe5
	bl       Thunk_02246874           ; 02250614 96d8ffeb
	add      sp, sp, #4               ; 02250618 04d08de2
	pop      {r3, r4, pc}             ; 0225061C 1880bde8
	.word    0x02263FF8          ; 02250620
	; func pointer -> Sub_0225043C
	.word    0x0225043C          ; 02250624
	; func pointer -> Sub_0225062C
	.word    0x0225062C          ; 02250628


Sub_0225062C::
; General logic (not yet identified)
; arm at 0x0225062C, 0x2C bytes
; calls: Sub_02256F9C, Sub_022559E0, Sub_02256F58, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225062C 08402de9
	bl       Sub_02256F9C             ; 02250630 591a00eb
	cmp      r0, #0                   ; 02250634 000050e3
	popne    {r3, pc}                 ; 02250638 0880bd18
	mov      r0, #6                   ; 0225063C 0600a0e3
	bl       Sub_022559E0             ; 02250640 e61400eb
	bl       Sub_02256F58             ; 02250644 431a00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02250648 04009fe5
	bl       Thunk_02246874           ; 0225064C 88d8ffeb
	pop      {r3, pc}                 ; 02250650 0880bde8
	; func pointer -> Sub_02250658
	.word    0x02250658          ; 02250654


Sub_02250658::
; General logic (not yet identified)
; arm at 0x02250658, 0x20 bytes
; calls: Sub_02256FB0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02250658 08402de9
	bl       Sub_02256FB0             ; 0225065C 531a00eb
	cmp      r0, #0                   ; 02250660 000050e3
	popne    {r3, pc}                 ; 02250664 0880bd18
	; func pointer
	ldr      r0, [pc, #4]             ; 02250668 04009fe5
	bl       Thunk_02246874           ; 0225066C 80d8ffeb
	pop      {r3, pc}                 ; 02250670 0880bde8
	; func pointer -> Sub_0225043C
	.word    0x0225043C          ; 02250674


Sub_02250678::
; Leaf function (calls nothing)
; arm at 0x02250678, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 02250678 14009fe5
	ldrh     r0, [r0]                 ; 0225067C b000d0e1
	and      r0, r0, #0x8000          ; 02250680 020900e2
	asrs     r0, r0, #0xf             ; 02250684 c007b0e1
	movne    r0, #1                   ; 02250688 0100a013
	moveq    r0, #0                   ; 0225068C 0000a003
	bx       lr                       ; 02250690 1eff2fe1
	.word    0x02FFFFA8          ; 02250694


Sub_02250698::
; General logic (not yet identified)
; arm at 0x02250698, 0x3C bytes
; calls: UiXb4Multi_022506D4, Sub_02243124, Sub_02242CEC, Sub_02242270, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02250698 08402de9
	ldr      r0, [pc, #0x28]          ; 0225069C 28009fe5
	mov      r1, #0                   ; 022506A0 0010a0e3
	strb     r1, [r0]                 ; 022506A4 0010c0e5
	bl       UiXb4Multi_022506D4      ; 022506A8 090000eb
	bl       Sub_02243124             ; 022506AC 9ccaffeb
	mov      r0, #0x2a                ; 022506B0 2a00a0e3
	bl       Sub_02242CEC             ; 022506B4 8cc9ffeb
	mov      r0, #2                   ; 022506B8 0200a0e3
	bl       Sub_02242270             ; 022506BC ebc6ffeb
	; func pointer
	ldr      r0, [pc, #8]             ; 022506C0 08009fe5
	bl       Thunk_02246874           ; 022506C4 6ad8ffeb
	pop      {r3, pc}                 ; 022506C8 0880bde8
	.word    0x02263FFC          ; 022506CC
	; func pointer -> Display_02250754
	.word    0x02250754          ; 022506D0


UiXb4Multi_022506D4::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/xb4Multi.nsc.l"
; arm at 0x022506D4, 0x80 bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022506D4 08402de9
	; string "char/xb4Multi.nsc.l"
	ldr      r0, [pc, #0x64]          ; 022506D8 64009fe5
	; func pointer
	ldr      r1, [pc, #0x64]          ; 022506DC 64109fe5
	bl       UiSub_02242C24           ; 022506E0 4fc9ffeb
	; HW: Engine B display regs
	ldr      r3, [pc, #0x60]          ; 022506E4 60309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x60]          ; 022506E8 60109fe5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 022506EC b000d3e1
	sub      r2, r3, #0x1000          ; 022506F0 012a43e2
	bic      r0, r0, #3               ; 022506F4 0300c0e3
	orr      r0, r0, #3               ; 022506F8 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 022506FC b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 02250700 b200d3e1
	bic      r0, r0, #3               ; 02250704 0300c0e3
	orr      r0, r0, #3               ; 02250708 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 0225070C b200c3e1
	ldrh     r0, [r2]                 ; 02250710 b000d2e1
	bic      r0, r0, #3               ; 02250714 0300c0e3
	orr      r0, r0, #3               ; 02250718 030080e3
	strh     r0, [r2]                 ; 0225071C b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 02250720 b000d1e1
	bic      r0, r0, #3               ; 02250724 0300c0e3
	orr      r0, r0, #3               ; 02250728 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 0225072C b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 02250730 b200d1e1
	bic      r0, r0, #3               ; 02250734 0300c0e3
	orr      r0, r0, #3               ; 02250738 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 0225073C b200c1e1
	pop      {r3, pc}                 ; 02250740 0880bde8
	; ptr to string "char/xb4Multi.nsc.l"
	.word    0x02261068          ; 02250744
	.word    0x02002900          ; 02250748
	; HW: Engine B display regs
	.word    0x04001008          ; 0225074C
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 02250750


Display_02250754::
; General logic (not yet identified)
; arm at 0x02250754, 0x3C bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02250754 38402de9
	mov      r5, #0                   ; 02250758 0050a0e3
	mov      r4, #0x15                ; 0225075C 1540a0e3
	mov      r1, r5                   ; 02250760 0510a0e1
	mov      r2, r4                   ; 02250764 0420a0e1
	mov      r0, #2                   ; 02250768 0200a0e3
	mov      r3, #8                   ; 0225076C 0830a0e3
	bl       Display_0225AFD8         ; 02250770 182a00eb
	mov      r0, r5                   ; 02250774 0500a0e1
	mov      r1, r4                   ; 02250778 0410a0e1
	bl       GxDispLayersOn           ; 0225077C bb2c00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02250780 04009fe5
	bl       Thunk_02246874           ; 02250784 3ad8ffeb
	pop      {r3, r4, r5, pc}         ; 02250788 3880bde8
	; func pointer -> Sub_02250790
	.word    0x02250790          ; 0225078C


Sub_02250790::
; General logic (not yet identified)
; arm at 0x02250790, 0x2C bytes
; calls: Sub_0225AFB4, Sub_02242CB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02250790 08402de9
	mov      r0, #0                   ; 02250794 0000a0e3
	bl       Sub_0225AFB4             ; 02250798 052a00eb
	cmp      r0, #0                   ; 0225079C 000050e3
	popne    {r3, pc}                 ; 022507A0 0880bd18
	mov      r0, #1                   ; 022507A4 0100a0e3
	bl       Sub_02242CB4             ; 022507A8 41c9ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 022507AC 04009fe5
	bl       Thunk_02246874           ; 022507B0 2fd8ffeb
	pop      {r3, pc}                 ; 022507B4 0880bde8
	; func pointer -> Sub_022507BC
	.word    0x022507BC          ; 022507B8


Sub_022507BC::
; General logic (not yet identified)
; arm at 0x022507BC, 0x24 bytes
; calls: Sub_02242564, Sub_022425D4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022507BC 08402de9
	bl       Sub_02242564             ; 022507C0 67c7ffeb
	cmn      r0, #2                   ; 022507C4 020070e3
	popeq    {r3, pc}                 ; 022507C8 0880bd08
	bl       Sub_022425D4             ; 022507CC 80c7ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 022507D0 04009fe5
	bl       Thunk_02246874           ; 022507D4 26d8ffeb
	pop      {r3, pc}                 ; 022507D8 0880bde8
	; func pointer -> Sub_022507E0
	.word    0x022507E0          ; 022507DC


Sub_022507E0::
; General logic (not yet identified)
; arm at 0x022507E0, 0x20 bytes
; calls: Sub_022509AC, Sub_02250800, Thunk_02250838, Sub_0225083C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022507E0 08402de9
	mov      r0, #0xa                 ; 022507E4 0a00a0e3
	bl       Sub_02005934             ; 022507E8 51d4f6eb
	bl       Sub_022509AC             ; 022507EC 6e0000eb
	bl       Sub_02250800             ; 022507F0 020000eb
	bl       Thunk_02250838           ; 022507F4 0f0000eb
	bl       Sub_0225083C             ; 022507F8 0f0000eb
	pop      {r3, pc}                 ; 022507FC 0880bde8


Sub_02250800::
; General logic (not yet identified)
; arm at 0x02250800, 0x38 bytes
; calls: Sub_0225C258, Sub_02242578, Sub_02250678
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02250800 08402de9
	mov      r0, #2                   ; 02250804 0200a0e3
	bl       Sub_0225C258             ; 02250808 922e00eb
	cmp      r0, #0                   ; 0225080C 000050e3
	beq      .loc_02250820            ; 02250810 0200000a
	mov      r0, #0                   ; 02250814 0000a0e3
	bl       Sub_02242578             ; 02250818 56c7ffeb
	pop      {r3, pc}                 ; 0225081C 0880bde8
.loc_02250820:
	bl       Sub_02250678             ; 02250820 94ffffeb
	cmp      r0, #0                   ; 02250824 000050e3
	popeq    {r3, pc}                 ; 02250828 0880bd08
	mov      r0, #0                   ; 0225082C 0000a0e3
	bl       Sub_02242578             ; 02250830 50c7ffeb
	pop      {r3, pc}                 ; 02250834 0880bde8


Thunk_02250838::
; Thunk/veneer: forwards control to another routine
; arm at 0x02250838, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02250838 1eff2fe1


Sub_0225083C::
; General logic (not yet identified)
; arm at 0x0225083C, 0x2C bytes
; calls: Sub_02242564, Sub_02255A48, Sub_022559E0, Thunk_02246874
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0225083C 08402de9
	bl       Sub_02242564             ; 02250840 47c7ffeb
	cmp      r0, #0                   ; 02250844 000050e3
	popne    {r3, pc}                 ; 02250848 0880bd18
	bl       Sub_02255A48             ; 0225084C 7d1400eb
	mov      r0, #7                   ; 02250850 0700a0e3
	bl       Sub_022559E0             ; 02250854 611400eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02250858 04009fe5
	bl       Thunk_02246874           ; 0225085C 04d8ffeb
	pop      {r3, pc}                 ; 02250860 0880bde8
	; func pointer -> Sub_02250868
	.word    0x02250868          ; 02250864


Sub_02250868::
; General logic (not yet identified)
; arm at 0x02250868, 0x20 bytes
; calls: Sub_022425EC, Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02250868 08402de9
	bl       Sub_022425EC             ; 0225086C 5ec7ffeb
	mov      r0, #8                   ; 02250870 0800a0e3
	bl       Sub_0225B1C4             ; 02250874 522a00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02250878 04009fe5
	bl       Thunk_02246874           ; 0225087C fcd7ffeb
	pop      {r3, pc}                 ; 02250880 0880bde8
	; func pointer -> Display_02250888
	.word    0x02250888          ; 02250884


Display_02250888::
; General logic (not yet identified)
; arm at 0x02250888, 0x68 bytes, class: display
; calls: Sub_0225AFB4, Sub_02242534, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02250888 10402de9
	mov      r4, #1                   ; 0225088C 0140a0e3
	mov      r0, r4                   ; 02250890 0400a0e1
	bl       Sub_0225AFB4             ; 02250894 c62900eb
	cmp      r0, #0                   ; 02250898 000050e3
	popne    {r4, pc}                 ; 0225089C 1080bd18
	bl       Sub_02242534             ; 022508A0 23c7ffeb
	ldr      r0, [pc, #0x3c]          ; 022508A4 3c009fe5
	ldrb     r0, [r0]                 ; 022508A8 0000d0e5
	cmp      r0, #0                   ; 022508AC 000050e3
	bne      .loc_022508C8            ; 022508B0 0400001a
	mov      r1, r4                   ; 022508B4 0410a0e1
	mov      r2, r4                   ; 022508B8 0420a0e1
	mov      r0, #3                   ; 022508BC 0300a0e3
	mov      r3, #8                   ; 022508C0 0830a0e3
	bl       Display_0225AFD8         ; 022508C4 c32900eb
.loc_022508C8:
	mov      r0, #3                   ; 022508C8 0300a0e3
	mov      r1, #0                   ; 022508CC 0010a0e3
	mov      r2, #0x15                ; 022508D0 1520a0e3
	mov      r3, #8                   ; 022508D4 0830a0e3
	bl       Display_0225AFD8         ; 022508D8 be2900eb
	; func pointer
	ldr      r0, [pc, #8]             ; 022508DC 08009fe5
	bl       Thunk_02246874           ; 022508E0 e3d7ffeb
	pop      {r4, pc}                 ; 022508E4 1080bde8
	.word    0x02263FFC          ; 022508E8
	; func pointer -> Sub_022508F0
	.word    0x022508F0          ; 022508EC


Sub_022508F0::
; General logic (not yet identified)
; arm at 0x022508F0, 0xBC bytes
; calls: Sub_0225AFB4, Sub_022425A8, Sub_0224233C, Sub_0225B6DC, Sub_02242B88, GxDispLayersOff, Sub_02246F28, Sub_02246884 ...
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022508F0 08402de9
	mov      r0, #0                   ; 022508F4 0000a0e3
	bl       Sub_0225AFB4             ; 022508F8 ad2900eb
	cmp      r0, #0                   ; 022508FC 000050e3
	popne    {r3, pc}                 ; 02250900 0880bd18
	ldr      r0, [pc, #0x94]          ; 02250904 94009fe5
	ldrb     r0, [r0]                 ; 02250908 0000d0e5
	cmp      r0, #0                   ; 0225090C 000050e3
	bne      .loc_02250924            ; 02250910 0300001a
	mov      r0, #1                   ; 02250914 0100a0e3
	bl       Sub_0225AFB4             ; 02250918 a52900eb
	cmp      r0, #0                   ; 0225091C 000050e3
	popne    {r3, pc}                 ; 02250920 0880bd18
.loc_02250924:
	bl       Sub_022425A8             ; 02250924 1fc7ffeb
	cmp      r0, #0                   ; 02250928 000050e3
	popeq    {r3, pc}                 ; 0225092C 0880bd08
	bl       Sub_0224233C             ; 02250930 81c6ffeb
	mov      r0, #0                   ; 02250934 0000a0e3
	bl       Sub_0225B6DC             ; 02250938 672b00eb
	ldr      r0, [pc, #0x5c]          ; 0225093C 5c009fe5
	ldrb     r0, [r0]                 ; 02250940 0000d0e5
	cmp      r0, #0                   ; 02250944 000050e3
	bne      .loc_0225095C            ; 02250948 0300001a
	bl       Sub_02242B88             ; 0225094C 8dc8ffeb
	mov      r0, #1                   ; 02250950 0100a0e3
	mov      r1, r0                   ; 02250954 0010a0e1
	bl       GxDispLayersOff          ; 02250958 592c00eb
.loc_0225095C:
	bl       Sub_02246F28             ; 0225095C 71d9ffeb
	ldr      r0, [pc, #0x38]          ; 02250960 38009fe5
	ldrb     r0, [r0]                 ; 02250964 0000d0e5
	cmp      r0, #0                   ; 02250968 000050e3
	bne      .loc_02250988            ; 0225096C 0500001a
	mov      r0, #2                   ; 02250970 0200a0e3
	mov      r1, #1                   ; 02250974 0110a0e3
	bl       Sub_02246884             ; 02250978 c1d7ffeb
	; func pointer
	ldr      r0, [pc, #0x20]          ; 0225097C 20009fe5
	bl       Thunk_02246874           ; 02250980 bbd7ffeb
	pop      {r3, pc}                 ; 02250984 0880bde8
.loc_02250988:
	mov      r0, #0                   ; 02250988 0000a0e3
	mov      r1, r0                   ; 0225098C 0010a0e1
	bl       Sub_02246884             ; 02250990 bbd7ffeb
	; func pointer
	ldr      r0, [pc, #0xc]           ; 02250994 0c009fe5
	bl       Thunk_02246874           ; 02250998 b5d7ffeb
	pop      {r3, pc}                 ; 0225099C 0880bde8
	.word    0x02263FFC          ; 022509A0
	; func pointer -> Sub_022523CC
	.word    0x022523CC          ; 022509A4
	; func pointer -> Sub_02250ADC
	.word    0x02250ADC          ; 022509A8


Sub_022509AC::
; General logic (not yet identified)
; arm at 0x022509AC, 0xE4 bytes
; calls: Sub_02246F4C, Sub_02255A48, Sub_02247004, Thunk_02246874, Sub_022559E0, Display_02256C3C, Sub_022425EC
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 022509AC 18402de9
	sub      sp, sp, #4               ; 022509B0 04d04de2
	bl       Sub_02246F4C             ; 022509B4 64d9ffeb
	cmp      r0, #3                   ; 022509B8 030050e3
	beq      .loc_022509D8            ; 022509BC 0500000a
	cmp      r0, #4                   ; 022509C0 040050e3
	beq      .loc_022509FC            ; 022509C4 0c00000a
	cmp      r0, #5                   ; 022509C8 050050e3
	beq      .loc_02250A40            ; 022509CC 1b00000a
	add      sp, sp, #4               ; 022509D0 04d08de2
	pop      {r3, r4, pc}             ; 022509D4 1880bde8
.loc_022509D8:
	ldr      r0, [pc, #0xa4]          ; 022509D8 a4009fe5
	mov      r1, #1                   ; 022509DC 0110a0e3
	strb     r1, [r0]                 ; 022509E0 0010c0e5
	bl       Sub_02255A48             ; 022509E4 171400eb
	bl       Sub_02247004             ; 022509E8 85d9ffeb
	; func pointer
	ldr      r0, [pc, #0x94]          ; 022509EC 94009fe5
	bl       Thunk_02246874           ; 022509F0 9fd7ffeb
	add      sp, sp, #4               ; 022509F4 04d08de2
	pop      {r3, r4, pc}             ; 022509F8 1880bde8
.loc_022509FC:
	ldr      r0, [pc, #0x80]          ; 022509FC 80009fe5
	mov      r4, #0                   ; 02250A00 0040a0e3
	strb     r4, [r0]                 ; 02250A04 0040c0e5
	bl       Sub_02255A48             ; 02250A08 0e1400eb
	mov      r0, #9                   ; 02250A0C 0900a0e3
	bl       Sub_022559E0             ; 02250A10 f21300eb
	mov      r1, #1                   ; 02250A14 0110a0e3
	mov      r2, r1                   ; 02250A18 0120a0e1
	sub      r3, r1, #2               ; 02250A1C 023041e2
	mov      r0, #0xd                 ; 02250A20 0d00a0e3
	str      r4, [sp]                 ; 02250A24 00408de5
	bl       Display_02256C3C         ; 02250A28 831800eb
	bl       Sub_022425EC             ; 02250A2C eec6ffeb
	; func pointer
	ldr      r0, [pc, #0x54]          ; 02250A30 54009fe5
	bl       Thunk_02246874           ; 02250A34 8ed7ffeb
	add      sp, sp, #4               ; 02250A38 04d08de2
	pop      {r3, r4, pc}             ; 02250A3C 1880bde8
.loc_02250A40:
	ldr      r0, [pc, #0x3c]          ; 02250A40 3c009fe5
	mov      r4, #0                   ; 02250A44 0040a0e3
	strb     r4, [r0]                 ; 02250A48 0040c0e5
	bl       Sub_02255A48             ; 02250A4C fd1300eb
	mov      r0, #0x12                ; 02250A50 1200a0e3
	bl       Sub_022559E0             ; 02250A54 e11300eb
	mov      r1, #1                   ; 02250A58 0110a0e3
	mov      r2, r1                   ; 02250A5C 0120a0e1
	sub      r3, r1, #2               ; 02250A60 023041e2
	mov      r0, #0xe                 ; 02250A64 0e00a0e3
	str      r4, [sp]                 ; 02250A68 00408de5
	bl       Display_02256C3C         ; 02250A6C 721800eb
	bl       Sub_022425EC             ; 02250A70 ddc6ffeb
	; func pointer
	ldr      r0, [pc, #0x10]          ; 02250A74 10009fe5
	bl       Thunk_02246874           ; 02250A78 7dd7ffeb
	add      sp, sp, #4               ; 02250A7C 04d08de2
	pop      {r3, r4, pc}             ; 02250A80 1880bde8
	.word    0x02263FFC          ; 02250A84
	; func pointer -> Sub_02250868
	.word    0x02250868          ; 02250A88
	; func pointer -> Sub_02250A90
	.word    0x02250A90          ; 02250A8C


Sub_02250A90::
; General logic (not yet identified)
; arm at 0x02250A90, 0x2C bytes
; calls: Sub_02256F9C, Sub_022559E0, Sub_02256F58, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02250A90 08402de9
	bl       Sub_02256F9C             ; 02250A94 401900eb
	cmp      r0, #0                   ; 02250A98 000050e3
	popne    {r3, pc}                 ; 02250A9C 0880bd18
	mov      r0, #6                   ; 02250AA0 0600a0e3
	bl       Sub_022559E0             ; 02250AA4 cd1300eb
	bl       Sub_02256F58             ; 02250AA8 2a1900eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02250AAC 04009fe5
	bl       Thunk_02246874           ; 02250AB0 6fd7ffeb
	pop      {r3, pc}                 ; 02250AB4 0880bde8
	; func pointer -> Sub_02250ABC
	.word    0x02250ABC          ; 02250AB8


Sub_02250ABC::
; General logic (not yet identified)
; arm at 0x02250ABC, 0x20 bytes
; calls: Sub_02256FB0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02250ABC 08402de9
	bl       Sub_02256FB0             ; 02250AC0 3a1900eb
	cmp      r0, #0                   ; 02250AC4 000050e3
	popne    {r3, pc}                 ; 02250AC8 0880bd18
	; func pointer
	ldr      r0, [pc, #4]             ; 02250ACC 04009fe5
	bl       Thunk_02246874           ; 02250AD0 67d7ffeb
	pop      {r3, pc}                 ; 02250AD4 0880bde8
	; func pointer -> Sub_02250868
	.word    0x02250868          ; 02250AD8


Sub_02250ADC::
; General logic (not yet identified)
; arm at 0x02250ADC, 0x3C bytes
; calls: UiXb4Multi_02250B18, Sub_02243124, Sub_02242CEC, Sub_022559E0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02250ADC 08402de9
	ldr      r0, [pc, #0x28]          ; 02250AE0 28009fe5
	mov      r1, #0                   ; 02250AE4 0010a0e3
	strb     r1, [r0]                 ; 02250AE8 0010c0e5
	bl       UiXb4Multi_02250B18      ; 02250AEC 090000eb
	bl       Sub_02243124             ; 02250AF0 8bc9ffeb
	mov      r0, #0x26                ; 02250AF4 2600a0e3
	bl       Sub_02242CEC             ; 02250AF8 7bc8ffeb
	mov      r0, #0x10                ; 02250AFC 1000a0e3
	bl       Sub_022559E0             ; 02250B00 b61300eb
	; func pointer
	ldr      r0, [pc, #8]             ; 02250B04 08009fe5
	bl       Thunk_02246874           ; 02250B08 59d7ffeb
	pop      {r3, pc}                 ; 02250B0C 0880bde8
	.word    0x02264000          ; 02250B10
	; func pointer -> Display_02250B98
	.word    0x02250B98          ; 02250B14


UiXb4Multi_02250B18::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/xb4Multi.nsc.l"
; arm at 0x02250B18, 0x80 bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02250B18 08402de9
	; string "char/xb4Multi.nsc.l"
	ldr      r0, [pc, #0x64]          ; 02250B1C 64009fe5
	; func pointer
	ldr      r1, [pc, #0x64]          ; 02250B20 64109fe5
	bl       UiSub_02242C24           ; 02250B24 3ec8ffeb
	; HW: Engine B display regs
	ldr      r3, [pc, #0x60]          ; 02250B28 60309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x60]          ; 02250B2C 60109fe5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 02250B30 b000d3e1
	sub      r2, r3, #0x1000          ; 02250B34 012a43e2
	bic      r0, r0, #3               ; 02250B38 0300c0e3
	orr      r0, r0, #3               ; 02250B3C 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 02250B40 b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 02250B44 b200d3e1
	bic      r0, r0, #3               ; 02250B48 0300c0e3
	orr      r0, r0, #3               ; 02250B4C 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 02250B50 b200c3e1
	ldrh     r0, [r2]                 ; 02250B54 b000d2e1
	bic      r0, r0, #3               ; 02250B58 0300c0e3
	orr      r0, r0, #3               ; 02250B5C 030080e3
	strh     r0, [r2]                 ; 02250B60 b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 02250B64 b000d1e1
	bic      r0, r0, #3               ; 02250B68 0300c0e3
	orr      r0, r0, #3               ; 02250B6C 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 02250B70 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 02250B74 b200d1e1
	bic      r0, r0, #3               ; 02250B78 0300c0e3
	orr      r0, r0, #3               ; 02250B7C 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 02250B80 b200c1e1
	pop      {r3, pc}                 ; 02250B84 0880bde8
	; ptr to string "char/xb4Multi.nsc.l"
	.word    0x0226107C          ; 02250B88
	.word    0x02002900          ; 02250B8C
	; HW: Engine B display regs
	.word    0x04001008          ; 02250B90
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 02250B94


Display_02250B98::
; General logic (not yet identified)
; arm at 0x02250B98, 0x3C bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02250B98 38402de9
	mov      r5, #0                   ; 02250B9C 0050a0e3
	mov      r4, #0x15                ; 02250BA0 1540a0e3
	mov      r1, r5                   ; 02250BA4 0510a0e1
	mov      r2, r4                   ; 02250BA8 0420a0e1
	mov      r0, #2                   ; 02250BAC 0200a0e3
	mov      r3, #8                   ; 02250BB0 0830a0e3
	bl       Display_0225AFD8         ; 02250BB4 072900eb
	mov      r0, r5                   ; 02250BB8 0500a0e1
	mov      r1, r4                   ; 02250BBC 0410a0e1
	bl       GxDispLayersOn           ; 02250BC0 aa2b00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02250BC4 04009fe5
	bl       Thunk_02246874           ; 02250BC8 29d7ffeb
	pop      {r3, r4, r5, pc}         ; 02250BCC 3880bde8
	; func pointer -> Sub_02250BD4
	.word    0x02250BD4          ; 02250BD0


Sub_02250BD4::
; General logic (not yet identified)
; arm at 0x02250BD4, 0x24 bytes
; calls: Sub_0225AFB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02250BD4 08402de9
	mov      r0, #0                   ; 02250BD8 0000a0e3
	bl       Sub_0225AFB4             ; 02250BDC f42800eb
	cmp      r0, #0                   ; 02250BE0 000050e3
	popne    {r3, pc}                 ; 02250BE4 0880bd18
	; func pointer
	ldr      r0, [pc, #4]             ; 02250BE8 04009fe5
	bl       Thunk_02246874           ; 02250BEC 20d7ffeb
	pop      {r3, pc}                 ; 02250BF0 0880bde8
	; func pointer -> Sub_02250BF8
	.word    0x02250BF8          ; 02250BF4


Sub_02250BF8::
; General logic (not yet identified)
; arm at 0x02250BF8, 0x10 bytes
; calls: Sub_02250CC8, Thunk_02250C08
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02250BF8 08402de9
	bl       Sub_02250CC8             ; 02250BFC 310000eb
	bl       Thunk_02250C08           ; 02250C00 000000eb
	pop      {r3, pc}                 ; 02250C04 0880bde8


Thunk_02250C08::
; Thunk/veneer: forwards control to another routine
; arm at 0x02250C08, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02250C08 1eff2fe1


Display_02250C0C::
; General logic (not yet identified)
; arm at 0x02250C0C, 0x44 bytes, class: display
; calls: Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02250C0C 38402de9
	mov      r5, #3                   ; 02250C10 0350a0e3
	mov      r1, #1                   ; 02250C14 0110a0e3
	mov      r4, #8                   ; 02250C18 0840a0e3
	mov      r0, r5                   ; 02250C1C 0500a0e1
	mov      r2, r1                   ; 02250C20 0120a0e1
	mov      r3, r4                   ; 02250C24 0430a0e1
	bl       Display_0225AFD8         ; 02250C28 ea2800eb
	mov      r0, r5                   ; 02250C2C 0500a0e1
	mov      r3, r4                   ; 02250C30 0430a0e1
	mov      r1, #0                   ; 02250C34 0010a0e3
	mov      r2, #0x15                ; 02250C38 1520a0e3
	bl       Display_0225AFD8         ; 02250C3C e52800eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02250C40 04009fe5
	bl       Thunk_02246874           ; 02250C44 0ad7ffeb
	pop      {r3, r4, r5, pc}         ; 02250C48 3880bde8
	; func pointer -> Sub_02250C50
	.word    0x02250C50          ; 02250C4C


Sub_02250C50::
; General logic (not yet identified)
; arm at 0x02250C50, 0x78 bytes
; calls: Sub_0225AFB4, Sub_0225B6DC, Sub_02242B88, GxDispLayersOff, Sub_02246884, Sub_022468C0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02250C50 38402de9
	mov      r5, #1                   ; 02250C54 0150a0e3
	mov      r0, r5                   ; 02250C58 0500a0e1
	bl       Sub_0225AFB4             ; 02250C5C d42800eb
	cmp      r0, #0                   ; 02250C60 000050e3
	popne    {r3, r4, r5, pc}         ; 02250C64 3880bd18
	mov      r4, #0                   ; 02250C68 0040a0e3
	mov      r0, r4                   ; 02250C6C 0400a0e1
	bl       Sub_0225AFB4             ; 02250C70 cf2800eb
	cmp      r0, #0                   ; 02250C74 000050e3
	popne    {r3, r4, r5, pc}         ; 02250C78 3880bd18
	mov      r0, r4                   ; 02250C7C 0400a0e1
	bl       Sub_0225B6DC             ; 02250C80 952a00eb
	bl       Sub_02242B88             ; 02250C84 bfc7ffeb
	mov      r0, r5                   ; 02250C88 0500a0e1
	mov      r1, r5                   ; 02250C8C 0510a0e1
	bl       GxDispLayersOff          ; 02250C90 8b2b00eb
	mov      r0, r4                   ; 02250C94 0400a0e1
	mov      r1, #0x15                ; 02250C98 1510a0e3
	bl       GxDispLayersOff          ; 02250C9C 882b00eb
	mov      r0, r4                   ; 02250CA0 0400a0e1
	mov      r1, r4                   ; 02250CA4 0410a0e1
	bl       Sub_02246884             ; 02250CA8 f5d6ffeb
	mov      r0, r4                   ; 02250CAC 0400a0e1
	mov      r1, r5                   ; 02250CB0 0510a0e1
	bl       Sub_022468C0             ; 02250CB4 01d7ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02250CB8 04009fe5
	bl       Thunk_02246874           ; 02250CBC ecd6ffeb
	pop      {r3, r4, r5, pc}         ; 02250CC0 3880bde8
	; func pointer -> Sub_02253240
	.word    0x02253240          ; 02250CC4


Sub_02250CC8::
; General logic (not yet identified)
; arm at 0x02250CC8, 0x34 bytes
; calls: Thunk_02246874
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02250CC8 08402de9
	ldr      r1, [pc, #0x20]          ; 02250CCC 20109fe5
	ldrb     r0, [r1]                 ; 02250CD0 0000d1e5
	add      r0, r0, #1               ; 02250CD4 010080e2
	and      r2, r0, #0xff            ; 02250CD8 ff2000e2
	strb     r0, [r1]                 ; 02250CDC 0000c1e5
	cmp      r2, #0x78                ; 02250CE0 780052e3
	poplo    {r3, pc}                 ; 02250CE4 0880bd38
	; func pointer
	ldr      r0, [pc, #8]             ; 02250CE8 08009fe5
	bl       Thunk_02246874           ; 02250CEC e0d6ffeb
	pop      {r3, pc}                 ; 02250CF0 0880bde8
	.word    0x02264000          ; 02250CF4
	; func pointer -> Display_02250C0C
	.word    0x02250C0C          ; 02250CF8


Sub_02250CFC::
; Leaf function (calls nothing)
; arm at 0x02250CFC, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 02250CFC 14009fe5
	ldrh     r0, [r0]                 ; 02250D00 b000d0e1
	and      r0, r0, #0x8000          ; 02250D04 020900e2
	asrs     r0, r0, #0xf             ; 02250D08 c007b0e1
	movne    r0, #1                   ; 02250D0C 0100a013
	moveq    r0, #0                   ; 02250D10 0000a003
	bx       lr                       ; 02250D14 1eff2fe1
	.word    0x02FFFFA8          ; 02250D18


Sub_02250D1C::
; General logic (not yet identified)
; arm at 0x02250D1C, 0x5C bytes
; calls: UiJbBgStep3_02250D78, Sub_02243124, UiJtNull_02242AB0, Sub_02242C64, Sub_02242CEC, Sub_02242270, Sub_022559E0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02250D1C 10402de9
	ldr      r0, [pc, #0x48]          ; 02250D20 48009fe5
	mov      r4, #0                   ; 02250D24 0040a0e3
	strb     r4, [r0]                 ; 02250D28 0040c0e5
	bl       UiJbBgStep3_02250D78     ; 02250D2C 110000eb
	bl       Sub_02243124             ; 02250D30 fbc8ffeb
	mov      r0, #0x37                ; 02250D34 3700a0e3
	mov      r2, r4                   ; 02250D38 0420a0e1
	sub      r1, r0, #0x38            ; 02250D3C 381040e2
	bl       UiJtNull_02242AB0        ; 02250D40 5ac7ffeb
	mov      r0, #2                   ; 02250D44 0200a0e3
	bl       Sub_02242C64             ; 02250D48 c5c7ffeb
	mov      r0, #0x24                ; 02250D4C 2400a0e3
	bl       Sub_02242CEC             ; 02250D50 e5c7ffeb
	mov      r0, r4                   ; 02250D54 0400a0e1
	bl       Sub_02242270             ; 02250D58 44c5ffeb
	mov      r0, #0xb                 ; 02250D5C 0b00a0e3
	bl       Sub_022559E0             ; 02250D60 1e1300eb
	; func pointer
	ldr      r0, [pc, #8]             ; 02250D64 08009fe5
	bl       Thunk_02246874           ; 02250D68 c1d6ffeb
	pop      {r4, pc}                 ; 02250D6C 1080bde8
	.word    0x02264004          ; 02250D70
	; func pointer -> Display_02250E20
	.word    0x02250E20          ; 02250D74


UiJbBgStep3_02250D78::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/jbBgStep3.ncg.l" | "char/ybBgStep3.ncl.l" | "char/xb4Multi.nsc.l"
; arm at 0x02250D78, 0xA8 bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02250D78 08402de9
	; string "char/jbBgStep3.ncg.l"
	ldr      r0, [pc, #0x7c]          ; 02250D7C 7c009fe5
	; func pointer
	ldr      r1, [pc, #0x7c]          ; 02250D80 7c109fe5
	bl       UiSub_02242C24           ; 02250D84 a6c7ffeb
	; string "char/ybBgStep3.ncl.l"
	ldr      r0, [pc, #0x78]          ; 02250D88 78009fe5
	; func pointer
	ldr      r1, [pc, #0x78]          ; 02250D8C 78109fe5
	bl       UiSub_02242C24           ; 02250D90 a3c7ffeb
	; string "char/xb4Multi.nsc.l"
	ldr      r0, [pc, #0x74]          ; 02250D94 74009fe5
	; func pointer
	ldr      r1, [pc, #0x74]          ; 02250D98 74109fe5
	bl       UiSub_02242C24           ; 02250D9C a0c7ffeb
	; HW: Engine B display regs
	ldr      r3, [pc, #0x70]          ; 02250DA0 70309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x70]          ; 02250DA4 70109fe5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 02250DA8 b000d3e1
	sub      r2, r3, #0x1000          ; 02250DAC 012a43e2
	bic      r0, r0, #3               ; 02250DB0 0300c0e3
	orr      r0, r0, #3               ; 02250DB4 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 02250DB8 b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 02250DBC b200d3e1
	bic      r0, r0, #3               ; 02250DC0 0300c0e3
	orr      r0, r0, #3               ; 02250DC4 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 02250DC8 b200c3e1
	ldrh     r0, [r2]                 ; 02250DCC b000d2e1
	bic      r0, r0, #3               ; 02250DD0 0300c0e3
	orr      r0, r0, #3               ; 02250DD4 030080e3
	strh     r0, [r2]                 ; 02250DD8 b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 02250DDC b000d1e1
	bic      r0, r0, #3               ; 02250DE0 0300c0e3
	orr      r0, r0, #3               ; 02250DE4 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 02250DE8 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 02250DEC b200d1e1
	bic      r0, r0, #3               ; 02250DF0 0300c0e3
	orr      r0, r0, #3               ; 02250DF4 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 02250DF8 b200c1e1
	pop      {r3, pc}                 ; 02250DFC 0880bde8
	; ptr to string "char/jbBgStep3.ncg.l"
	.word    0x02261090          ; 02250E00
	.word    0x02002C80          ; 02250E04
	; ptr to string "char/ybBgStep3.ncl.l"
	.word    0x022610A8          ; 02250E08
	.word    0x02002440          ; 02250E0C
	; ptr to string "char/xb4Multi.nsc.l"
	.word    0x022610C0          ; 02250E10
	.word    0x02002900          ; 02250E14
	; HW: Engine B display regs
	.word    0x04001008          ; 02250E18
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 02250E1C


Display_02250E20::
; General logic (not yet identified)
; arm at 0x02250E20, 0x68 bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02250E20 f0412de9
	mov      r7, #1                   ; 02250E24 0170a0e3
	mov      r8, #2                   ; 02250E28 0280a0e3
	mov      r6, #8                   ; 02250E2C 0860a0e3
	mov      r0, r8                   ; 02250E30 0800a0e1
	mov      r1, r7                   ; 02250E34 0710a0e1
	mov      r2, r7                   ; 02250E38 0720a0e1
	mov      r3, r6                   ; 02250E3C 0630a0e1
	bl       Display_0225AFD8         ; 02250E40 642800eb
	mov      r5, #0                   ; 02250E44 0050a0e3
	mov      r4, #0x15                ; 02250E48 1540a0e3
	mov      r0, r8                   ; 02250E4C 0800a0e1
	mov      r1, r5                   ; 02250E50 0510a0e1
	mov      r2, r4                   ; 02250E54 0420a0e1
	mov      r3, r6                   ; 02250E58 0630a0e1
	bl       Display_0225AFD8         ; 02250E5C 5d2800eb
	mov      r0, r7                   ; 02250E60 0700a0e1
	mov      r1, r7                   ; 02250E64 0710a0e1
	bl       GxDispLayersOn           ; 02250E68 002b00eb
	mov      r0, r5                   ; 02250E6C 0500a0e1
	mov      r1, r4                   ; 02250E70 0410a0e1
	bl       GxDispLayersOn           ; 02250E74 fd2a00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02250E78 04009fe5
	bl       Thunk_02246874           ; 02250E7C 7cd6ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02250E80 f081bde8
	; func pointer -> Sub_02250E88
	.word    0x02250E88          ; 02250E84


Sub_02250E88::
; General logic (not yet identified)
; arm at 0x02250E88, 0x44 bytes
; calls: Sub_0225AFB4, Sub_02246EBC, Sub_02242CB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02250E88 10402de9
	mov      r4, #1                   ; 02250E8C 0140a0e3
	mov      r0, r4                   ; 02250E90 0400a0e1
	bl       Sub_0225AFB4             ; 02250E94 462800eb
	cmp      r0, #0                   ; 02250E98 000050e3
	popne    {r4, pc}                 ; 02250E9C 1080bd18
	mov      r0, #0                   ; 02250EA0 0000a0e3
	bl       Sub_0225AFB4             ; 02250EA4 422800eb
	cmp      r0, #0                   ; 02250EA8 000050e3
	popne    {r4, pc}                 ; 02250EAC 1080bd18
	bl       Sub_02246EBC             ; 02250EB0 01d8ffeb
	mov      r0, r4                   ; 02250EB4 0400a0e1
	bl       Sub_02242CB4             ; 02250EB8 7dc7ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02250EBC 04009fe5
	bl       Thunk_02246874           ; 02250EC0 6bd6ffeb
	pop      {r4, pc}                 ; 02250EC4 1080bde8
	; func pointer -> Sub_02250ECC
	.word    0x02250ECC          ; 02250EC8


Sub_02250ECC::
; General logic (not yet identified)
; arm at 0x02250ECC, 0x24 bytes
; calls: Sub_02242564, Sub_022425D4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02250ECC 08402de9
	bl       Sub_02242564             ; 02250ED0 a3c5ffeb
	cmn      r0, #2                   ; 02250ED4 020070e3
	popeq    {r3, pc}                 ; 02250ED8 0880bd08
	bl       Sub_022425D4             ; 02250EDC bcc5ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02250EE0 04009fe5
	bl       Thunk_02246874           ; 02250EE4 62d6ffeb
	pop      {r3, pc}                 ; 02250EE8 0880bde8
	; func pointer -> Sub_02250EF0
	.word    0x02250EF0          ; 02250EEC


Sub_02250EF0::
; General logic (not yet identified)
; arm at 0x02250EF0, 0x20 bytes
; calls: Sub_022510D8, Sub_02250F10, Thunk_02250F48, Sub_02250F4C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02250EF0 08402de9
	mov      r0, #0xa                 ; 02250EF4 0a00a0e3
	bl       Sub_02005934             ; 02250EF8 8dd2f6eb
	bl       Sub_022510D8             ; 02250EFC 750000eb
	bl       Sub_02250F10             ; 02250F00 020000eb
	bl       Thunk_02250F48           ; 02250F04 0f0000eb
	bl       Sub_02250F4C             ; 02250F08 0f0000eb
	pop      {r3, pc}                 ; 02250F0C 0880bde8


Sub_02250F10::
; General logic (not yet identified)
; arm at 0x02250F10, 0x38 bytes
; calls: Sub_0225C258, Sub_02242578, Sub_02250CFC
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02250F10 08402de9
	mov      r0, #2                   ; 02250F14 0200a0e3
	bl       Sub_0225C258             ; 02250F18 ce2c00eb
	cmp      r0, #0                   ; 02250F1C 000050e3
	beq      .loc_02250F30            ; 02250F20 0200000a
	mov      r0, #0                   ; 02250F24 0000a0e3
	bl       Sub_02242578             ; 02250F28 92c5ffeb
	pop      {r3, pc}                 ; 02250F2C 0880bde8
.loc_02250F30:
	bl       Sub_02250CFC             ; 02250F30 71ffffeb
	cmp      r0, #0                   ; 02250F34 000050e3
	popeq    {r3, pc}                 ; 02250F38 0880bd08
	mov      r0, #0                   ; 02250F3C 0000a0e3
	bl       Sub_02242578             ; 02250F40 8cc5ffeb
	pop      {r3, pc}                 ; 02250F44 0880bde8


Thunk_02250F48::
; Thunk/veneer: forwards control to another routine
; arm at 0x02250F48, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02250F48 1eff2fe1


Sub_02250F4C::
; General logic (not yet identified)
; arm at 0x02250F4C, 0x2C bytes
; calls: Sub_02242564, Sub_02255A48, Sub_022559E0, Thunk_02246874
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02250F4C 08402de9
	bl       Sub_02242564             ; 02250F50 83c5ffeb
	cmp      r0, #0                   ; 02250F54 000050e3
	popne    {r3, pc}                 ; 02250F58 0880bd18
	bl       Sub_02255A48             ; 02250F5C b91200eb
	mov      r0, #7                   ; 02250F60 0700a0e3
	bl       Sub_022559E0             ; 02250F64 9d1200eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02250F68 04009fe5
	bl       Thunk_02246874           ; 02250F6C 40d6ffeb
	pop      {r3, pc}                 ; 02250F70 0880bde8
	; func pointer -> Sub_02250F78
	.word    0x02250F78          ; 02250F74


Sub_02250F78::
; General logic (not yet identified)
; arm at 0x02250F78, 0x20 bytes
; calls: Sub_022425EC, Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02250F78 08402de9
	bl       Sub_022425EC             ; 02250F7C 9ac5ffeb
	mov      r0, #8                   ; 02250F80 0800a0e3
	bl       Sub_0225B1C4             ; 02250F84 8e2800eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02250F88 04009fe5
	bl       Thunk_02246874           ; 02250F8C 38d6ffeb
	pop      {r3, pc}                 ; 02250F90 0880bde8
	; func pointer -> Display_02250F98
	.word    0x02250F98          ; 02250F94


Display_02250F98::
; General logic (not yet identified)
; arm at 0x02250F98, 0x74 bytes, class: display
; calls: Sub_0225AFB4, Sub_02242534, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02250F98 08402de9
	mov      r0, #1                   ; 02250F9C 0100a0e3
	bl       Sub_0225AFB4             ; 02250FA0 032800eb
	cmp      r0, #0                   ; 02250FA4 000050e3
	popne    {r3, pc}                 ; 02250FA8 0880bd18
	ldr      r0, [pc, #0x50]          ; 02250FAC 50009fe5
	ldrb     r0, [r0]                 ; 02250FB0 0000d0e5
	cmp      r0, #0                   ; 02250FB4 000050e3
	bne      .loc_02250FC0            ; 02250FB8 0000001a
	bl       Sub_02242534             ; 02250FBC 5cc5ffeb
.loc_02250FC0:
	ldr      r0, [pc, #0x3c]          ; 02250FC0 3c009fe5
	ldrb     r0, [r0]                 ; 02250FC4 0000d0e5
	cmp      r0, #0                   ; 02250FC8 000050e3
	bne      .loc_02250FE4            ; 02250FCC 0400001a
	mov      r1, #1                   ; 02250FD0 0110a0e3
	mov      r2, r1                   ; 02250FD4 0120a0e1
	mov      r0, #3                   ; 02250FD8 0300a0e3
	mov      r3, #8                   ; 02250FDC 0830a0e3
	bl       Display_0225AFD8         ; 02250FE0 fc2700eb
.loc_02250FE4:
	mov      r0, #3                   ; 02250FE4 0300a0e3
	mov      r1, #0                   ; 02250FE8 0010a0e3
	mov      r2, #0x14                ; 02250FEC 1420a0e3
	mov      r3, #8                   ; 02250FF0 0830a0e3
	bl       Display_0225AFD8         ; 02250FF4 f72700eb
	; func pointer
	ldr      r0, [pc, #8]             ; 02250FF8 08009fe5
	bl       Thunk_02246874           ; 02250FFC 1cd6ffeb
	pop      {r3, pc}                 ; 02251000 0880bde8
	.word    0x02264004          ; 02251004
	; func pointer -> Sub_0225100C
	.word    0x0225100C          ; 02251008


Sub_0225100C::
; General logic (not yet identified)
; arm at 0x0225100C, 0xCC bytes
; calls: Sub_0225AFB4, Sub_022425A8, Sub_0224233C, Sub_0225B6DC, Sub_02242B88, GxDispLayersOff, Sub_02246F28, Sub_02246884 ...
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0225100C 10402de9
	mov      r0, #0                   ; 02251010 0000a0e3
	bl       Sub_0225AFB4             ; 02251014 e62700eb
	cmp      r0, #0                   ; 02251018 000050e3
	popne    {r4, pc}                 ; 0225101C 1080bd18
	ldr      r0, [pc, #0xa4]          ; 02251020 a4009fe5
	ldrb     r0, [r0]                 ; 02251024 0000d0e5
	cmp      r0, #0                   ; 02251028 000050e3
	bne      .loc_02251040            ; 0225102C 0300001a
	mov      r0, #1                   ; 02251030 0100a0e3
	bl       Sub_0225AFB4             ; 02251034 de2700eb
	cmp      r0, #0                   ; 02251038 000050e3
	popne    {r4, pc}                 ; 0225103C 1080bd18
.loc_02251040:
	bl       Sub_022425A8             ; 02251040 58c5ffeb
	cmp      r0, #0                   ; 02251044 000050e3
	popeq    {r4, pc}                 ; 02251048 1080bd08
	bl       Sub_0224233C             ; 0225104C bac4ffeb
	mov      r0, #0                   ; 02251050 0000a0e3
	bl       Sub_0225B6DC             ; 02251054 a02900eb
	ldr      r0, [pc, #0x6c]          ; 02251058 6c009fe5
	ldrb     r0, [r0]                 ; 0225105C 0000d0e5
	cmp      r0, #0                   ; 02251060 000050e3
	bne      .loc_02251078            ; 02251064 0300001a
	bl       Sub_02242B88             ; 02251068 c6c6ffeb
	mov      r0, #1                   ; 0225106C 0100a0e3
	mov      r1, r0                   ; 02251070 0010a0e1
	bl       GxDispLayersOff          ; 02251074 922a00eb
.loc_02251078:
	mov      r4, #0                   ; 02251078 0040a0e3
	mov      r0, r4                   ; 0225107C 0400a0e1
	mov      r1, #0x15                ; 02251080 1510a0e3
	bl       GxDispLayersOff          ; 02251084 8e2a00eb
	ldr      r0, [pc, #0x3c]          ; 02251088 3c009fe5
	ldrb     r0, [r0]                 ; 0225108C 0000d0e5
	cmp      r0, #0                   ; 02251090 000050e3
	bne      .loc_022510B4            ; 02251094 0600001a
	bl       Sub_02246F28             ; 02251098 a2d7ffeb
	mov      r0, #2                   ; 0225109C 0200a0e3
	mov      r1, #1                   ; 022510A0 0110a0e3
	bl       Sub_02246884             ; 022510A4 f6d5ffeb
	; func pointer
	ldr      r0, [pc, #0x20]          ; 022510A8 20009fe5
	bl       Thunk_02246874           ; 022510AC f0d5ffeb
	pop      {r4, pc}                 ; 022510B0 1080bde8
.loc_022510B4:
	mov      r0, r4                   ; 022510B4 0400a0e1
	mov      r1, r4                   ; 022510B8 0410a0e1
	bl       Sub_02246884             ; 022510BC f0d5ffeb
	; func pointer
	ldr      r0, [pc, #0xc]           ; 022510C0 0c009fe5
	bl       Thunk_02246874           ; 022510C4 ead5ffeb
	pop      {r4, pc}                 ; 022510C8 1080bde8
	.word    0x02264004          ; 022510CC
	; func pointer -> Sub_022523CC
	.word    0x022523CC          ; 022510D0
	; func pointer -> Sub_0225026C
	.word    0x0225026C          ; 022510D4


Sub_022510D8::
; General logic (not yet identified)
; arm at 0x022510D8, 0x90 bytes
; calls: Sub_02246F4C, Thunk_02246874, Sub_02255A48, Sub_022559E0, Display_02256C3C, Sub_022425EC
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 022510D8 18402de9
	sub      sp, sp, #4               ; 022510DC 04d04de2
	bl       Sub_02246F4C             ; 022510E0 99d7ffeb
	cmp      r0, #1                   ; 022510E4 010050e3
	beq      .loc_022510FC            ; 022510E8 0300000a
	cmp      r0, #4                   ; 022510EC 040050e3
	beq      .loc_02251118            ; 022510F0 0800000a
	add      sp, sp, #4               ; 022510F4 04d08de2
	pop      {r3, r4, pc}             ; 022510F8 1880bde8
.loc_022510FC:
	ldr      r1, [pc, #0x58]          ; 022510FC 58109fe5
	mov      r2, #1                   ; 02251100 0120a0e3
	; func pointer
	ldr      r0, [pc, #0x54]          ; 02251104 54009fe5
	strb     r2, [r1]                 ; 02251108 0020c1e5
	bl       Thunk_02246874           ; 0225110C d8d5ffeb
	add      sp, sp, #4               ; 02251110 04d08de2
	pop      {r3, r4, pc}             ; 02251114 1880bde8
.loc_02251118:
	ldr      r0, [pc, #0x3c]          ; 02251118 3c009fe5
	mov      r4, #0                   ; 0225111C 0040a0e3
	strb     r4, [r0]                 ; 02251120 0040c0e5
	bl       Sub_02255A48             ; 02251124 471200eb
	mov      r0, #9                   ; 02251128 0900a0e3
	bl       Sub_022559E0             ; 0225112C 2b1200eb
	mov      r1, #1                   ; 02251130 0110a0e3
	mov      r2, r1                   ; 02251134 0120a0e1
	sub      r3, r1, #2               ; 02251138 023041e2
	mov      r0, #0xd                 ; 0225113C 0d00a0e3
	str      r4, [sp]                 ; 02251140 00408de5
	bl       Display_02256C3C         ; 02251144 bc1600eb
	bl       Sub_022425EC             ; 02251148 27c5ffeb
	; func pointer
	ldr      r0, [pc, #0x10]          ; 0225114C 10009fe5
	bl       Thunk_02246874           ; 02251150 c7d5ffeb
	add      sp, sp, #4               ; 02251154 04d08de2
	pop      {r3, r4, pc}             ; 02251158 1880bde8
	.word    0x02264004          ; 0225115C
	; func pointer -> Sub_02250F78
	.word    0x02250F78          ; 02251160
	; func pointer -> Sub_02251168
	.word    0x02251168          ; 02251164


Sub_02251168::
; General logic (not yet identified)
; arm at 0x02251168, 0x2C bytes
; calls: Sub_02256F9C, Sub_022559E0, Sub_02256F58, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02251168 08402de9
	bl       Sub_02256F9C             ; 0225116C 8a1700eb
	cmp      r0, #0                   ; 02251170 000050e3
	popne    {r3, pc}                 ; 02251174 0880bd18
	mov      r0, #6                   ; 02251178 0600a0e3
	bl       Sub_022559E0             ; 0225117C 171200eb
	bl       Sub_02256F58             ; 02251180 741700eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02251184 04009fe5
	bl       Thunk_02246874           ; 02251188 b9d5ffeb
	pop      {r3, pc}                 ; 0225118C 0880bde8
	; func pointer -> Sub_02251194
	.word    0x02251194          ; 02251190


Sub_02251194::
; General logic (not yet identified)
; arm at 0x02251194, 0x20 bytes
; calls: Sub_02256FB0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02251194 08402de9
	bl       Sub_02256FB0             ; 02251198 841700eb
	cmp      r0, #0                   ; 0225119C 000050e3
	popne    {r3, pc}                 ; 022511A0 0880bd18
	; func pointer
	ldr      r0, [pc, #4]             ; 022511A4 04009fe5
	bl       Thunk_02246874           ; 022511A8 b1d5ffeb
	pop      {r3, pc}                 ; 022511AC 0880bde8
	; func pointer -> Sub_02250F78
	.word    0x02250F78          ; 022511B0


Sub_022511B4::
; General logic (not yet identified)
; arm at 0x022511B4, 0x6C bytes
; calls: UiJbBgStep3_02251220, UiJtNull_02242AB0, Sub_02243124, Sub_02242C64, Sub_02242CEC, Sub_02242270, Sub_02254954, Sub_022549B8 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022511B4 38402de9
	ldr      r0, [pc, #0x58]          ; 022511B8 58009fe5
	mov      r5, #0                   ; 022511BC 0050a0e3
	strh     r5, [r0, #2]             ; 022511C0 b250c0e1
	strb     r5, [r0]                 ; 022511C4 0050c0e5
	bl       UiJbBgStep3_02251220     ; 022511C8 140000eb
	mov      r4, #0x33                ; 022511CC 3340a0e3
	mov      r0, r4                   ; 022511D0 0400a0e1
	mov      r2, r5                   ; 022511D4 0520a0e1
	sub      r1, r4, #0x34            ; 022511D8 341044e2
	bl       UiJtNull_02242AB0        ; 022511DC 33c6ffeb
	bl       Sub_02243124             ; 022511E0 cfc7ffeb
	mov      r0, #2                   ; 022511E4 0200a0e3
	bl       Sub_02242C64             ; 022511E8 9dc6ffeb
	mov      r0, r4                   ; 022511EC 0400a0e1
	bl       Sub_02242CEC             ; 022511F0 bdc6ffeb
	mov      r0, r5                   ; 022511F4 0500a0e1
	bl       Sub_02242270             ; 022511F8 1cc4ffeb
	bl       Sub_02254954             ; 022511FC d40d00eb
	bl       Sub_022549B8             ; 02251200 ec0d00eb
	mov      r0, #0xa                 ; 02251204 0a00a0e3
	bl       Sub_022559E0             ; 02251208 f41100eb
	; func pointer
	ldr      r0, [pc, #8]             ; 0225120C 08009fe5
	bl       Thunk_02246874           ; 02251210 97d5ffeb
	pop      {r3, r4, r5, pc}         ; 02251214 3880bde8
	.word    0x02264008          ; 02251218
	; func pointer -> Display_022512C8
	.word    0x022512C8          ; 0225121C


UiJbBgStep3_02251220::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/jbBgStep3.ncg.l" | "char/ybBgStep3.ncl.l" | "char/xb4Multi.nsc.l"
; arm at 0x02251220, 0xA8 bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02251220 08402de9
	; string "char/jbBgStep3.ncg.l"
	ldr      r0, [pc, #0x7c]          ; 02251224 7c009fe5
	; func pointer
	ldr      r1, [pc, #0x7c]          ; 02251228 7c109fe5
	bl       UiSub_02242C24           ; 0225122C 7cc6ffeb
	; string "char/ybBgStep3.ncl.l"
	ldr      r0, [pc, #0x78]          ; 02251230 78009fe5
	; func pointer
	ldr      r1, [pc, #0x78]          ; 02251234 78109fe5
	bl       UiSub_02242C24           ; 02251238 79c6ffeb
	; string "char/xb4Multi.nsc.l"
	ldr      r0, [pc, #0x74]          ; 0225123C 74009fe5
	; func pointer
	ldr      r1, [pc, #0x74]          ; 02251240 74109fe5
	bl       UiSub_02242C24           ; 02251244 76c6ffeb
	; HW: Engine B display regs
	ldr      r3, [pc, #0x70]          ; 02251248 70309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x70]          ; 0225124C 70109fe5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 02251250 b000d3e1
	sub      r2, r3, #0x1000          ; 02251254 012a43e2
	bic      r0, r0, #3               ; 02251258 0300c0e3
	orr      r0, r0, #3               ; 0225125C 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 02251260 b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 02251264 b200d3e1
	bic      r0, r0, #3               ; 02251268 0300c0e3
	orr      r0, r0, #3               ; 0225126C 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 02251270 b200c3e1
	ldrh     r0, [r2]                 ; 02251274 b000d2e1
	bic      r0, r0, #3               ; 02251278 0300c0e3
	orr      r0, r0, #3               ; 0225127C 030080e3
	strh     r0, [r2]                 ; 02251280 b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 02251284 b000d1e1
	bic      r0, r0, #3               ; 02251288 0300c0e3
	orr      r0, r0, #3               ; 0225128C 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 02251290 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 02251294 b200d1e1
	bic      r0, r0, #3               ; 02251298 0300c0e3
	orr      r0, r0, #3               ; 0225129C 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 022512A0 b200c1e1
	pop      {r3, pc}                 ; 022512A4 0880bde8
	; ptr to string "char/jbBgStep3.ncg.l"
	.word    0x022610D4          ; 022512A8
	.word    0x02002C80          ; 022512AC
	; ptr to string "char/ybBgStep3.ncl.l"
	.word    0x022610EC          ; 022512B0
	.word    0x02002440          ; 022512B4
	; ptr to string "char/xb4Multi.nsc.l"
	.word    0x02261104          ; 022512B8
	.word    0x02002900          ; 022512BC
	; HW: Engine B display regs
	.word    0x04001008          ; 022512C0
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 022512C4


Display_022512C8::
; General logic (not yet identified)
; arm at 0x022512C8, 0x68 bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 022512C8 f0412de9
	mov      r7, #1                   ; 022512CC 0170a0e3
	mov      r8, #2                   ; 022512D0 0280a0e3
	mov      r6, #8                   ; 022512D4 0860a0e3
	mov      r0, r8                   ; 022512D8 0800a0e1
	mov      r1, r7                   ; 022512DC 0710a0e1
	mov      r2, r7                   ; 022512E0 0720a0e1
	mov      r3, r6                   ; 022512E4 0630a0e1
	bl       Display_0225AFD8         ; 022512E8 3a2700eb
	mov      r5, #0                   ; 022512EC 0050a0e3
	mov      r4, #0x15                ; 022512F0 1540a0e3
	mov      r0, r8                   ; 022512F4 0800a0e1
	mov      r1, r5                   ; 022512F8 0510a0e1
	mov      r2, r4                   ; 022512FC 0420a0e1
	mov      r3, r6                   ; 02251300 0630a0e1
	bl       Display_0225AFD8         ; 02251304 332700eb
	mov      r0, r7                   ; 02251308 0700a0e1
	mov      r1, r7                   ; 0225130C 0710a0e1
	bl       GxDispLayersOn           ; 02251310 d62900eb
	mov      r0, r5                   ; 02251314 0500a0e1
	mov      r1, r4                   ; 02251318 0410a0e1
	bl       GxDispLayersOn           ; 0225131C d32900eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02251320 04009fe5
	bl       Thunk_02246874           ; 02251324 52d5ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02251328 f081bde8
	; func pointer -> Sub_02251330
	.word    0x02251330          ; 0225132C


Sub_02251330::
; General logic (not yet identified)
; arm at 0x02251330, 0x40 bytes
; calls: Sub_0225AFB4, Sub_02242CB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02251330 10402de9
	mov      r4, #1                   ; 02251334 0140a0e3
	mov      r0, r4                   ; 02251338 0400a0e1
	bl       Sub_0225AFB4             ; 0225133C 1c2700eb
	cmp      r0, #0                   ; 02251340 000050e3
	popne    {r4, pc}                 ; 02251344 1080bd18
	mov      r0, #0                   ; 02251348 0000a0e3
	bl       Sub_0225AFB4             ; 0225134C 182700eb
	cmp      r0, #0                   ; 02251350 000050e3
	popne    {r4, pc}                 ; 02251354 1080bd18
	mov      r0, r4                   ; 02251358 0400a0e1
	bl       Sub_02242CB4             ; 0225135C 54c6ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02251360 04009fe5
	bl       Thunk_02246874           ; 02251364 42d5ffeb
	pop      {r4, pc}                 ; 02251368 1080bde8
	; func pointer -> Sub_02251370
	.word    0x02251370          ; 0225136C


Sub_02251370::
; General logic (not yet identified)
; arm at 0x02251370, 0x24 bytes
; calls: Sub_02242564, Sub_022425D4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02251370 08402de9
	bl       Sub_02242564             ; 02251374 7ac4ffeb
	cmn      r0, #2                   ; 02251378 020070e3
	popeq    {r3, pc}                 ; 0225137C 0880bd08
	bl       Sub_022425D4             ; 02251380 93c4ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02251384 04009fe5
	bl       Thunk_02246874           ; 02251388 39d5ffeb
	pop      {r3, pc}                 ; 0225138C 0880bde8
	; func pointer -> Sub_02251394
	.word    0x02251394          ; 02251390


Sub_02251394::
; General logic (not yet identified)
; arm at 0x02251394, 0x18 bytes
; calls: Sub_022514D4, Thunk_022514F8, Sub_022514FC, Sub_022513AC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02251394 08402de9
	bl       Sub_022514D4             ; 02251398 4d0000eb
	bl       Thunk_022514F8           ; 0225139C 550000eb
	bl       Sub_022514FC             ; 022513A0 550000eb
	bl       Sub_022513AC             ; 022513A4 000000eb
	pop      {r3, pc}                 ; 022513A8 0880bde8


Sub_022513AC::
; Uses multiply instructions
; Contains a loop
; arm at 0x022513AC, 0x128 bytes
; calls: Sub_02255A48, Memcpy_02254B48, Display_02256C3C, Sub_022559E0, Sub_022425EC, Thunk_02246874
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 022513AC 10402de9
	sub      sp, sp, #8               ; 022513B0 08d04de2
	ldr      r4, [pc, #0x10c]         ; 022513B4 0c419fe5
	ldrh     r0, [r4, #2]             ; 022513B8 b200d4e1
	add      r0, r0, #1               ; 022513BC 010080e2
	strh     r0, [r4, #2]             ; 022513C0 b200c4e1
	ldrh     r0, [r4, #2]             ; 022513C4 b200d4e1
	cmp      r0, #0x12c               ; 022513C8 4b0f50e3
	addlo    sp, sp, #8               ; 022513CC 08d08d32
	poplo    {r4, pc}                 ; 022513D0 1080bd38
	bl       Sub_02255A48             ; 022513D4 9b1100eb
	add      r0, sp, #4               ; 022513D8 04008de2
	bl       Memcpy_02254B48          ; 022513DC d90d00eb
	cmp      r0, #0                   ; 022513E0 000050e3
	bne      .loc_02251428            ; 022513E4 0f00001a
	mov      r1, #1                   ; 022513E8 0110a0e3
	mov      r0, #2                   ; 022513EC 0200a0e3
	strb     r0, [r4]                 ; 022513F0 0000c4e5
	mov      r4, #0                   ; 022513F4 0040a0e3
	mov      r2, r1                   ; 022513F8 0120a0e1
	sub      r3, r1, #2               ; 022513FC 023041e2
	mov      r0, #0xf                 ; 02251400 0f00a0e3
	str      r4, [sp]                 ; 02251404 00408de5
	bl       Display_02256C3C         ; 02251408 0b1600eb
	mov      r0, #0x12                ; 0225140C 1200a0e3
	bl       Sub_022559E0             ; 02251410 721100eb
	bl       Sub_022425EC             ; 02251414 74c4ffeb
	; func pointer
	ldr      r0, [pc, #0xac]          ; 02251418 ac009fe5
	bl       Thunk_02246874           ; 0225141C 14d5ffeb
	add      sp, sp, #8               ; 02251420 08d08de2
	pop      {r4, pc}                 ; 02251424 1080bde8
.loc_02251428:
	cmp      r0, #0                   ; 02251428 000050e3
	mov      r3, #0                   ; 0225142C 0030a0e3
	ble      .loc_02251458            ; 02251430 080000da
	ldr      r4, [sp, #4]             ; 02251434 04409de5
	mov      r1, #0x2a                ; 02251438 2a10a0e3
.loc_0225143C:
	mla      r2, r3, r1, r4           ; 0225143C 934122e0
	ldrb     r2, [r2, #0x28]          ; 02251440 2820d2e5
	cmp      r2, #2                   ; 02251444 020052e3
	bne      .loc_02251458            ; 02251448 0200001a
	add      r3, r3, #1               ; 0225144C 013083e2
	cmp      r3, r0                   ; 02251450 000053e1
	blt      .loc_0225143C            ; 02251454 f8ffffba
.loc_02251458:
	cmp      r3, r0                   ; 02251458 000053e1
	bne      .loc_022514A4            ; 0225145C 1000001a
	ldr      r0, [pc, #0x60]          ; 02251460 60009fe5
	mov      r1, #1                   ; 02251464 0110a0e3
	mov      r3, #3                   ; 02251468 0330a0e3
	strb     r3, [r0]                 ; 0225146C 0030c0e5
	mov      r4, #0                   ; 02251470 0040a0e3
	mov      r2, r1                   ; 02251474 0120a0e1
	sub      r3, r1, #2               ; 02251478 023041e2
	mov      r0, #0xe                 ; 0225147C 0e00a0e3
	str      r4, [sp]                 ; 02251480 00408de5
	bl       Display_02256C3C         ; 02251484 ec1500eb
	mov      r0, #0x12                ; 02251488 1200a0e3
	bl       Sub_022559E0             ; 0225148C 531100eb
	bl       Sub_022425EC             ; 02251490 55c4ffeb
	; func pointer
	ldr      r0, [pc, #0x30]          ; 02251494 30009fe5
	bl       Thunk_02246874           ; 02251498 f5d4ffeb
	add      sp, sp, #8               ; 0225149C 08d08de2
	pop      {r4, pc}                 ; 022514A0 1080bde8
.loc_022514A4:
	ldr      r1, [pc, #0x1c]          ; 022514A4 1c109fe5
	mov      r2, #1                   ; 022514A8 0120a0e3
	mov      r0, #0xf                 ; 022514AC 0f00a0e3
	strb     r2, [r1]                 ; 022514B0 0020c1e5
	bl       Sub_022559E0             ; 022514B4 491100eb
	; func pointer
	ldr      r0, [pc, #0x10]          ; 022514B8 10009fe5
	bl       Thunk_02246874           ; 022514BC ecd4ffeb
	add      sp, sp, #8               ; 022514C0 08d08de2
	pop      {r4, pc}                 ; 022514C4 1080bde8
	.word    0x02264008          ; 022514C8
	; func pointer -> Sub_02251678
	.word    0x02251678          ; 022514CC
	; func pointer -> Sub_02251528
	.word    0x02251528          ; 022514D0


Sub_022514D4::
; General logic (not yet identified)
; arm at 0x022514D4, 0x24 bytes
; calls: Sub_0225C258, Sub_02255A48, Sub_02242578
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022514D4 08402de9
	mov      r0, #2                   ; 022514D8 0200a0e3
	bl       Sub_0225C258             ; 022514DC 5d2b00eb
	cmp      r0, #0                   ; 022514E0 000050e3
	popeq    {r3, pc}                 ; 022514E4 0880bd08
	bl       Sub_02255A48             ; 022514E8 561100eb
	mov      r0, #0                   ; 022514EC 0000a0e3
	bl       Sub_02242578             ; 022514F0 20c4ffeb
	pop      {r3, pc}                 ; 022514F4 0880bde8


Thunk_022514F8::
; Thunk/veneer: forwards control to another routine
; arm at 0x022514F8, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 022514F8 1eff2fe1


Sub_022514FC::
; General logic (not yet identified)
; arm at 0x022514FC, 0x2C bytes
; calls: Sub_02242564, Sub_02255A48, Sub_022559E0, Thunk_02246874
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022514FC 08402de9
	bl       Sub_02242564             ; 02251500 17c4ffeb
	cmp      r0, #0                   ; 02251504 000050e3
	popne    {r3, pc}                 ; 02251508 0880bd18
	bl       Sub_02255A48             ; 0225150C 4d1100eb
	mov      r0, #7                   ; 02251510 0700a0e3
	bl       Sub_022559E0             ; 02251514 311100eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02251518 04009fe5
	bl       Thunk_02246874           ; 0225151C d4d4ffeb
	pop      {r3, pc}                 ; 02251520 0880bde8
	; func pointer -> Sub_02251528
	.word    0x02251528          ; 02251524


Sub_02251528::
; General logic (not yet identified)
; arm at 0x02251528, 0x20 bytes
; calls: Sub_022425EC, Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02251528 08402de9
	bl       Sub_022425EC             ; 0225152C 2ec4ffeb
	mov      r0, #8                   ; 02251530 0800a0e3
	bl       Sub_0225B1C4             ; 02251534 222700eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02251538 04009fe5
	bl       Thunk_02246874           ; 0225153C ccd4ffeb
	pop      {r3, pc}                 ; 02251540 0880bde8
	; func pointer -> Display_02251548
	.word    0x02251548          ; 02251544


Display_02251548::
; General logic (not yet identified)
; arm at 0x02251548, 0x5C bytes, class: display
; calls: Sub_0225AFB4, Sub_02242534, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02251548 70402de9
	mov      r6, #1                   ; 0225154C 0160a0e3
	mov      r0, r6                   ; 02251550 0600a0e1
	bl       Sub_0225AFB4             ; 02251554 962600eb
	cmp      r0, #0                   ; 02251558 000050e3
	popne    {r4, r5, r6, pc}         ; 0225155C 7080bd18
	bl       Sub_02242534             ; 02251560 f3c3ffeb
	mov      r5, #3                   ; 02251564 0350a0e3
	mov      r4, #8                   ; 02251568 0840a0e3
	mov      r0, r5                   ; 0225156C 0500a0e1
	mov      r1, r6                   ; 02251570 0610a0e1
	mov      r2, r6                   ; 02251574 0620a0e1
	mov      r3, r4                   ; 02251578 0430a0e1
	bl       Display_0225AFD8         ; 0225157C 952600eb
	mov      r0, r5                   ; 02251580 0500a0e1
	mov      r3, r4                   ; 02251584 0430a0e1
	mov      r1, #0                   ; 02251588 0010a0e3
	mov      r2, #0x15                ; 0225158C 1520a0e3
	bl       Display_0225AFD8         ; 02251590 902600eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02251594 04009fe5
	bl       Thunk_02246874           ; 02251598 b5d4ffeb
	pop      {r4, r5, r6, pc}         ; 0225159C 7080bde8
	; func pointer -> Sub_022515A4
	.word    0x022515A4          ; 022515A0


Sub_022515A4::
; Contains a loop
; arm at 0x022515A4, 0xD4 bytes
; calls: Sub_0225AFB4, Sub_022425A8, Memcpy_02254AB4, Sub_0224233C, Sub_0225B6DC, Sub_02242B88, GxDispLayersOff, Sub_02254984 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022515A4 38402de9
	mov      r0, #1                   ; 022515A8 0100a0e3
	bl       Sub_0225AFB4             ; 022515AC 802600eb
	cmp      r0, #0                   ; 022515B0 000050e3
	popne    {r3, r4, r5, pc}         ; 022515B4 3880bd18
	mov      r0, #0                   ; 022515B8 0000a0e3
	bl       Sub_0225AFB4             ; 022515BC 7c2600eb
	cmp      r0, #0                   ; 022515C0 000050e3
	popne    {r3, r4, r5, pc}         ; 022515C4 3880bd18
	bl       Sub_022425A8             ; 022515C8 f6c3ffeb
	cmp      r0, #0                   ; 022515CC 000050e3
	popeq    {r3, r4, r5, pc}         ; 022515D0 3880bd08
.loc_022515D4:
	bl       Memcpy_02254AB4          ; 022515D4 360d00eb
	cmp      r0, #0                   ; 022515D8 000050e3
	beq      .loc_022515D4            ; 022515DC fcffff0a
	bl       Sub_0224233C             ; 022515E0 55c3ffeb
	mov      r5, #0                   ; 022515E4 0050a0e3
	mov      r0, r5                   ; 022515E8 0500a0e1
	bl       Sub_0225B6DC             ; 022515EC 3a2800eb
	bl       Sub_02242B88             ; 022515F0 64c5ffeb
	mov      r4, #1                   ; 022515F4 0140a0e3
	mov      r0, r4                   ; 022515F8 0400a0e1
	mov      r1, r4                   ; 022515FC 0410a0e1
	bl       GxDispLayersOff          ; 02251600 2f2900eb
	mov      r0, r5                   ; 02251604 0500a0e1
	mov      r1, #0x15                ; 02251608 1510a0e3
	bl       GxDispLayersOff          ; 0225160C 2c2900eb
	ldr      r0, [pc, #0x54]          ; 02251610 54009fe5
	ldrb     r0, [r0]                 ; 02251614 0000d0e5
	cmp      r0, #1                   ; 02251618 010050e3
	beq      .loc_02251648            ; 0225161C 0900000a
	bl       Sub_02254984             ; 02251620 d70c00eb
	bl       Sub_02254E38             ; 02251624 030e00eb
	ldrb     r0, [r0, #0xf4]          ; 02251628 f400d0e5
	bl       Sub_02255240             ; 0225162C 030f00eb
	mov      r1, r4                   ; 02251630 0410a0e1
	mov      r0, #2                   ; 02251634 0200a0e3
	bl       Sub_02246884             ; 02251638 91d4ffeb
	; func pointer
	ldr      r0, [pc, #0x2c]          ; 0225163C 2c009fe5
	bl       Thunk_02246874           ; 02251640 8bd4ffeb
	pop      {r3, r4, r5, pc}         ; 02251644 3880bde8
.loc_02251648:
	mov      r0, r5                   ; 02251648 0500a0e1
	mov      r1, r4                   ; 0225164C 0410a0e1
	bl       Sub_02246884             ; 02251650 8bd4ffeb
	mov      r0, r5                   ; 02251654 0500a0e1
	mov      r1, r5                   ; 02251658 0510a0e1
	bl       Sub_022468C0             ; 0225165C 97d4ffeb
	; func pointer
	ldr      r0, [pc, #0xc]           ; 02251660 0c009fe5
	bl       Thunk_02246874           ; 02251664 82d4ffeb
	pop      {r3, r4, r5, pc}         ; 02251668 3880bde8
	.word    0x02264008          ; 0225166C
	; func pointer -> Sub_022523CC
	.word    0x022523CC          ; 02251670
	; func pointer -> Sub_0224AB08
	.word    0x0224AB08          ; 02251674


Sub_02251678::
; General logic (not yet identified)
; arm at 0x02251678, 0x2C bytes
; calls: Sub_02256F9C, Sub_022559E0, Sub_02256F58, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02251678 08402de9
	bl       Sub_02256F9C             ; 0225167C 461600eb
	cmp      r0, #0                   ; 02251680 000050e3
	popne    {r3, pc}                 ; 02251684 0880bd18
	mov      r0, #6                   ; 02251688 0600a0e3
	bl       Sub_022559E0             ; 0225168C d31000eb
	bl       Sub_02256F58             ; 02251690 301600eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02251694 04009fe5
	bl       Thunk_02246874           ; 02251698 75d4ffeb
	pop      {r3, pc}                 ; 0225169C 0880bde8
	; func pointer -> Sub_022516A4
	.word    0x022516A4          ; 022516A0


Sub_022516A4::
; General logic (not yet identified)
; arm at 0x022516A4, 0x20 bytes
; calls: Sub_02256FB0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022516A4 08402de9
	bl       Sub_02256FB0             ; 022516A8 401600eb
	cmp      r0, #0                   ; 022516AC 000050e3
	popne    {r3, pc}                 ; 022516B0 0880bd18
	; func pointer
	ldr      r0, [pc, #4]             ; 022516B4 04009fe5
	bl       Thunk_02246874           ; 022516B8 6dd4ffeb
	pop      {r3, pc}                 ; 022516BC 0880bde8
	; func pointer -> Sub_02251528
	.word    0x02251528          ; 022516C0


Sub_022516C4::
; General logic (not yet identified)
; arm at 0x022516C4, 0x60 bytes
; calls: Sub_0225BE48, UiYbBgStep11_02251724, Sub_022430C4, UiJtNull_02242AB0, Sub_02242C64, Display_0225182C, Sub_02251EA0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 022516C4 10402de9
	mov      r0, #0x20                ; 022516C8 2000a0e3
	mov      r1, #4                   ; 022516CC 0410a0e3
	bl       Sub_0225BE48             ; 022516D0 dc2900eb
	ldr      r1, [pc, #0x40]          ; 022516D4 40109fe5
	mov      r4, #0                   ; 022516D8 0040a0e3
	str      r0, [r1, #4]             ; 022516DC 040081e5
	strb     r4, [r0, #0x1d]          ; 022516E0 1d40c0e5
	bl       UiYbBgStep11_02251724    ; 022516E4 0e0000eb
	mov      r0, #1                   ; 022516E8 0100a0e3
	bl       Sub_022430C4             ; 022516EC 74c6ffeb
	mov      r0, #0x2f                ; 022516F0 2f00a0e3
	mov      r2, r4                   ; 022516F4 0420a0e1
	sub      r1, r0, #0x30            ; 022516F8 301040e2
	bl       UiJtNull_02242AB0        ; 022516FC ebc4ffeb
	mov      r0, r4                   ; 02251700 0400a0e1
	bl       Sub_02242C64             ; 02251704 56c5ffeb
	bl       Display_0225182C         ; 02251708 470000eb
	bl       Sub_02251EA0             ; 0225170C e30100eb
	; func pointer
	ldr      r0, [pc, #8]             ; 02251710 08009fe5
	bl       Thunk_02246874           ; 02251714 56d4ffeb
	pop      {r4, pc}                 ; 02251718 1080bde8
	.word    0x0226400C          ; 0225171C
	; func pointer -> Display_02251934
	.word    0x02251934          ; 02251720


UiYbBgStep11_02251724::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/ybBgStep11.ncl.l" | "char/ybObjWay.ncl.l" | "char/jbBgStep1.ncg.l"
; Contains a loop
; arm at 0x02251724, 0x108 bytes, class: display
; calls: UiSub_02242C24, Sub_02242BC0, Sub_0225A59C, GxDispLayersOn
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02251724 08402de9
	sub      sp, sp, #0x18            ; 02251728 18d04de2
	; string "char/ybBgStep11.ncl.l"
	ldr      ip, [pc, #0xc8]          ; 0225172C c8c09fe5
	add      r3, sp, #0               ; 02251730 00308de2
	mov      r2, #0xb                 ; 02251734 0b20a0e3
.loc_02251738:
	ldrb     r0, [ip, #1]             ; 02251738 0100dce5
	ldrb     r1, [ip], #2             ; 0225173C 0210dce4
	subs     r2, r2, #1               ; 02251740 012052e2
	strb     r0, [r3, #1]             ; 02251744 0100c3e5
	strb     r1, [r3], #2             ; 02251748 0210c3e4
	bne      .loc_02251738            ; 0225174C f9ffff1a
	; string "char/ybObjWay.ncl.l"
	ldr      r0, [pc, #0xa8]          ; 02251750 a8009fe5
	; func pointer
	ldr      r1, [pc, #0xa8]          ; 02251754 a8109fe5
	bl       UiSub_02242C24           ; 02251758 31c5ffeb
	; string "char/jbBgStep1.ncg.l"
	ldr      r0, [pc, #0xa4]          ; 0225175C a4009fe5
	; func pointer
	ldr      r1, [pc, #0xa4]          ; 02251760 a4109fe5
	bl       UiSub_02242C24           ; 02251764 2ec5ffeb
	; string "char/jbBgStep1.ncl.l"
	ldr      r0, [pc, #0xa0]          ; 02251768 a0009fe5
	; func pointer
	ldr      r1, [pc, #0xa0]          ; 0225176C a0109fe5
	bl       UiSub_02242C24           ; 02251770 2bc5ffeb
	; string "char/jb2Ap.nsc.l"
	ldr      r0, [pc, #0x9c]          ; 02251774 9c009fe5
	; func pointer
	ldr      r1, [pc, #0x9c]          ; 02251778 9c109fe5
	bl       UiSub_02242C24           ; 0225177C 28c5ffeb
	add      r0, sp, #0               ; 02251780 00008de2
	bl       Sub_02242BC0             ; 02251784 0dc5ffeb
	mov      r1, #0                   ; 02251788 0010a0e3
	mov      r2, #4                   ; 0225178C 0420a0e3
	bl       Sub_0225A59C             ; 02251790 812300eb
	ldr      r2, [pc, #0x84]          ; 02251794 84209fe5
	mov      r1, #0x10                ; 02251798 1010a0e3
	ldr      r2, [r2, #4]             ; 0225179C 042092e5
	str      r0, [r2]                 ; 022517A0 000082e5
	mov      r0, #1                   ; 022517A4 0100a0e3
	bl       GxDispLayersOn           ; 022517A8 b02800eb
	; HW: Engine B display regs
	ldr      r2, [pc, #0x70]          ; 022517AC 70209fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x70]          ; 022517B0 70109fe5
	; HW: Engine B display regs
	ldrh     r0, [r2]                 ; 022517B4 b000d2e1
	bic      r0, r0, #3               ; 022517B8 0300c0e3
	orr      r0, r0, #3               ; 022517BC 030080e3
	; HW: Engine B display regs
	strh     r0, [r2]                 ; 022517C0 b000c2e1
	; HW: Engine B display regs
	ldrh     r0, [r2, #2]             ; 022517C4 b200d2e1
	bic      r0, r0, #3               ; 022517C8 0300c0e3
	orr      r0, r0, #3               ; 022517CC 030080e3
	; HW: Engine B display regs
	strh     r0, [r2, #2]             ; 022517D0 b200c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 022517D4 b000d1e1
	bic      r0, r0, #3               ; 022517D8 0300c0e3
	orr      r0, r0, #3               ; 022517DC 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 022517E0 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 022517E4 b200d1e1
	bic      r0, r0, #3               ; 022517E8 0300c0e3
	orr      r0, r0, #3               ; 022517EC 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 022517F0 b200c1e1
	add      sp, sp, #0x18            ; 022517F4 18d08de2
	pop      {r3, pc}                 ; 022517F8 0880bde8
	; ptr to string "char/ybBgStep11.ncl.l"
	.word    0x022601D8          ; 022517FC
	; ptr to string "char/ybObjWay.ncl.l"
	.word    0x02261118          ; 02251800
	.word    0x02002500          ; 02251804
	; ptr to string "char/jbBgStep1.ncg.l"
	.word    0x0226112C          ; 02251808
	.word    0x02002C80          ; 0225180C
	; ptr to string "char/jbBgStep1.ncl.l"
	.word    0x02261144          ; 02251810
	.word    0x02002440          ; 02251814
	; ptr to string "char/jb2Ap.nsc.l"
	.word    0x0226115C          ; 02251818
	.word    0x02002900          ; 0225181C
	.word    0x0226400C          ; 02251820
	; HW: Engine B display regs
	.word    0x04001008          ; 02251824
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 02251828


Display_0225182C::
; Contains a loop
; arm at 0x0225182C, 0x108 bytes, class: display
; calls: Sub_02255228, Sub_0225ADC8, Sub_0225AB4C, Memcpy_0225AC24
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225182C f84f2de9
	mov      sl, #0                   ; 02251830 00a0a0e3
	; ptr 0x02260148
	ldr      r6, [pc, #0xec]          ; 02251834 ec609fe5
	; ptr 0x0226013C
	ldr      r5, [pc, #0xec]          ; 02251838 ec509fe5
	ldr      r4, [pc, #0xec]          ; 0225183C ec409fe5
	mov      fp, sl                   ; 02251840 0ab0a0e1
	mvn      r7, #0                   ; 02251844 0070e0e3
	mov      r8, #3                   ; 02251848 0380a0e3
.loc_0225184C:
	mov      r0, sl                   ; 0225184C 0a00a0e1
	bl       Sub_02255228             ; 02251850 740e00eb
	mov      sb, r0                   ; 02251854 0090a0e1
	cmp      sb, #0xff                ; 02251858 ff0059e3
	moveq    sb, r8                   ; 0225185C 0890a001
	beq      .loc_022518C0            ; 02251860 1600000a
	mov      r0, fp                   ; 02251864 0b00a0e1
	mov      r1, #0x11                ; 02251868 1110a0e3
	mov      r2, #1                   ; 0225186C 0120a0e3
	bl       Sub_0225ADC8             ; 02251870 542500eb
	ldr      r1, [r4, #4]             ; 02251874 041094e5
	add      r3, sl, #3               ; 02251878 03308ae2
	lsl      r2, r3, #2               ; 0225187C 0321a0e1
	add      r1, r1, sl, lsl #2       ; 02251880 0a1181e0
	str      r0, [r1, #0x10]          ; 02251884 100081e5
	ldr      r0, [r4, #4]             ; 02251888 040094e5
	add      r3, r6, r3, lsl #2       ; 0225188C 033186e0
	add      r0, r0, sl, lsl #2       ; 02251890 0a0180e0
	ldrh     r2, [r6, r2]             ; 02251894 b22096e1
	ldrh     r3, [r3, #2]             ; 02251898 b230d3e1
	ldr      r0, [r0, #0x10]          ; 0225189C 100090e5
	mov      r1, r7                   ; 022518A0 0710a0e1
	bl       Sub_0225AB4C             ; 022518A4 a82400eb
	ldr      r0, [r4, #4]             ; 022518A8 040094e5
	mov      r1, r7                   ; 022518AC 0710a0e1
	add      r0, r0, sl, lsl #2       ; 022518B0 0a0180e0
	ldr      r0, [r0, #0x10]          ; 022518B4 100090e5
	mov      r2, #3                   ; 022518B8 0320a0e3
	bl       Memcpy_0225AC24          ; 022518BC d82400eb
.loc_022518C0:
	ldrb     r1, [r5, sb]             ; 022518C0 0910d5e7
	mov      r0, #0                   ; 022518C4 0000a0e3
	mov      r2, #1                   ; 022518C8 0120a0e3
	bl       Sub_0225ADC8             ; 022518CC 3d2500eb
	ldr      r1, [r4, #4]             ; 022518D0 041094e5
	lsl      r2, sl, #2               ; 022518D4 0a21a0e1
	add      r1, r1, sl, lsl #2       ; 022518D8 0a1181e0
	str      r0, [r1, #4]             ; 022518DC 040081e5
	ldr      r0, [r4, #4]             ; 022518E0 040094e5
	add      r3, r6, sl, lsl #2       ; 022518E4 0a3186e0
	add      r0, r0, sl, lsl #2       ; 022518E8 0a0180e0
	ldrh     r2, [r6, r2]             ; 022518EC b22096e1
	ldrh     r3, [r3, #2]             ; 022518F0 b230d3e1
	ldr      r0, [r0, #4]             ; 022518F4 040090e5
	mov      r1, r7                   ; 022518F8 0710a0e1
	bl       Sub_0225AB4C             ; 022518FC 922400eb
	ldr      r0, [r4, #4]             ; 02251900 040094e5
	mov      r1, r7                   ; 02251904 0710a0e1
	add      r0, r0, sl, lsl #2       ; 02251908 0a0180e0
	ldr      r0, [r0, #4]             ; 0225190C 040090e5
	mov      r2, #3                   ; 02251910 0320a0e3
	bl       Memcpy_0225AC24          ; 02251914 c22400eb
	add      sl, sl, #1               ; 02251918 01a08ae2
	cmp      sl, #3                   ; 0225191C 03005ae3
	blt      .loc_0225184C            ; 02251920 c9ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02251924 f88fbde8
	.word    0x02260148          ; 02251928
	.word    0x0226013C          ; 0225192C
	.word    0x0226400C          ; 02251930


Display_02251934::
; General logic (not yet identified)
; arm at 0x02251934, 0x68 bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02251934 f0412de9
	mov      r7, #1                   ; 02251938 0170a0e3
	mov      r8, #2                   ; 0225193C 0280a0e3
	mov      r6, #8                   ; 02251940 0860a0e3
	mov      r0, r8                   ; 02251944 0800a0e1
	mov      r1, r7                   ; 02251948 0710a0e1
	mov      r2, r7                   ; 0225194C 0720a0e1
	mov      r3, r6                   ; 02251950 0630a0e1
	bl       Display_0225AFD8         ; 02251954 9f2500eb
	mov      r5, #0                   ; 02251958 0050a0e3
	mov      r4, #0x14                ; 0225195C 1440a0e3
	mov      r0, r8                   ; 02251960 0800a0e1
	mov      r1, r5                   ; 02251964 0510a0e1
	mov      r2, r4                   ; 02251968 0420a0e1
	mov      r3, r6                   ; 0225196C 0630a0e1
	bl       Display_0225AFD8         ; 02251970 982500eb
	mov      r0, r7                   ; 02251974 0700a0e1
	mov      r1, r7                   ; 02251978 0710a0e1
	bl       GxDispLayersOn           ; 0225197C 3b2800eb
	mov      r0, r5                   ; 02251980 0500a0e1
	mov      r1, r4                   ; 02251984 0410a0e1
	bl       GxDispLayersOn           ; 02251988 382800eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0225198C 04009fe5
	bl       Thunk_02246874           ; 02251990 b7d3ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02251994 f081bde8
	; func pointer -> Sub_0225199C
	.word    0x0225199C          ; 02251998


Sub_0225199C::
; General logic (not yet identified)
; arm at 0x0225199C, 0x40 bytes
; calls: Sub_0225AFB4, Sub_02242CB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0225199C 10402de9
	mov      r0, #1                   ; 022519A0 0100a0e3
	bl       Sub_0225AFB4             ; 022519A4 822500eb
	cmp      r0, #0                   ; 022519A8 000050e3
	popne    {r4, pc}                 ; 022519AC 1080bd18
	mov      r4, #0                   ; 022519B0 0040a0e3
	mov      r0, r4                   ; 022519B4 0400a0e1
	bl       Sub_0225AFB4             ; 022519B8 7d2500eb
	cmp      r0, #0                   ; 022519BC 000050e3
	popne    {r4, pc}                 ; 022519C0 1080bd18
	mov      r0, r4                   ; 022519C4 0400a0e1
	bl       Sub_02242CB4             ; 022519C8 b9c4ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 022519CC 04009fe5
	bl       Thunk_02246874           ; 022519D0 a7d3ffeb
	pop      {r4, pc}                 ; 022519D4 1080bde8
	; func pointer -> Sub_022519DC
	.word    0x022519DC          ; 022519D8


Sub_022519DC::
; General logic (not yet identified)
; arm at 0x022519DC, 0x30 bytes
; calls: Sub_02242564, Sub_022560B8, Sub_022425D4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022519DC 08402de9
	bl       Sub_02242564             ; 022519E0 dfc2ffeb
	cmn      r0, #2                   ; 022519E4 020070e3
	popeq    {r3, pc}                 ; 022519E8 0880bd08
	bl       Sub_022560B8             ; 022519EC b11100eb
	cmp      r0, #1                   ; 022519F0 010050e3
	popeq    {r3, pc}                 ; 022519F4 0880bd08
	bl       Sub_022425D4             ; 022519F8 f5c2ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 022519FC 04009fe5
	bl       Thunk_02246874           ; 02251A00 9bd3ffeb
	pop      {r3, pc}                 ; 02251A04 0880bde8
	; func pointer -> Sub_02251A0C
	.word    0x02251A0C          ; 02251A08


Sub_02251A0C::
; General logic (not yet identified)
; arm at 0x02251A0C, 0x14 bytes
; calls: Sub_02251A20, Thunk_02251B18, Sub_02251B1C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02251A0C 08402de9
	bl       Sub_02251A20             ; 02251A10 020000eb
	bl       Thunk_02251B18           ; 02251A14 3f0000eb
	bl       Sub_02251B1C             ; 02251A18 3f0000eb
	pop      {r3, pc}                 ; 02251A1C 0880bde8


Sub_02251A20::
; Contains a loop
; arm at 0x02251A20, 0xF8 bytes
; calls: Sub_0225C3A0, Sub_02242578, Sub_02251EA0, Sub_0225C258, Sub_0225C298, Sub_02251F1C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02251A20 38402de9
	; ptr 0x02260160
	ldr      r4, [pc, #0xe4]          ; 02251A24 e4409fe5
	mov      r5, #0                   ; 02251A28 0050a0e3
.loc_02251A2C:
	add      r0, r4, r5, lsl #3       ; 02251A2C 850184e0
	bl       Sub_0225C3A0             ; 02251A30 5a2a00eb
	cmp      r0, #0                   ; 02251A34 000050e3
	beq      .loc_02251A54            ; 02251A38 0500000a
	mov      r0, #1                   ; 02251A3C 0100a0e3
	bl       Sub_02242578             ; 02251A40 ccc2ffeb
	ldr      r0, [pc, #0xc8]          ; 02251A44 c8009fe5
	strb     r5, [r0]                 ; 02251A48 0050c0e5
	bl       Sub_02251EA0             ; 02251A4C 130100eb
	pop      {r3, r4, r5, pc}         ; 02251A50 3880bde8
.loc_02251A54:
	add      r5, r5, #1               ; 02251A54 015085e2
	cmp      r5, #7                   ; 02251A58 070055e3
	blo      .loc_02251A2C            ; 02251A5C f2ffff3a
	mov      r5, #1                   ; 02251A60 0150a0e3
	mov      r0, r5                   ; 02251A64 0500a0e1
	bl       Sub_0225C258             ; 02251A68 fa2900eb
	cmp      r0, #0                   ; 02251A6C 000050e3
	beq      .loc_02251A80            ; 02251A70 0200000a
	mov      r0, r5                   ; 02251A74 0500a0e1
	bl       Sub_02242578             ; 02251A78 bec2ffeb
	pop      {r3, r4, r5, pc}         ; 02251A7C 3880bde8
.loc_02251A80:
	mov      r4, #2                   ; 02251A80 0240a0e3
	mov      r0, r4                   ; 02251A84 0400a0e1
	bl       Sub_0225C258             ; 02251A88 f22900eb
	cmp      r0, #0                   ; 02251A8C 000050e3
	beq      .loc_02251AA0            ; 02251A90 0200000a
	mov      r0, #0                   ; 02251A94 0000a0e3
	bl       Sub_02242578             ; 02251A98 b6c2ffeb
	pop      {r3, r4, r5, pc}         ; 02251A9C 3880bde8
.loc_02251AA0:
	mov      r0, #0x40                ; 02251AA0 4000a0e3
	bl       Sub_0225C298             ; 02251AA4 fb2900eb
	cmp      r0, #0                   ; 02251AA8 000050e3
	beq      .loc_02251ABC            ; 02251AAC 0200000a
	mov      r0, r5                   ; 02251AB0 0500a0e1
	bl       Sub_02251F1C             ; 02251AB4 180100eb
	pop      {r3, r4, r5, pc}         ; 02251AB8 3880bde8
.loc_02251ABC:
	mov      r0, #0x80                ; 02251ABC 8000a0e3
	bl       Sub_0225C298             ; 02251AC0 f42900eb
	cmp      r0, #0                   ; 02251AC4 000050e3
	beq      .loc_02251AD8            ; 02251AC8 0200000a
	mov      r0, #3                   ; 02251ACC 0300a0e3
	bl       Sub_02251F1C             ; 02251AD0 110100eb
	pop      {r3, r4, r5, pc}         ; 02251AD4 3880bde8
.loc_02251AD8:
	mov      r0, #0x20                ; 02251AD8 2000a0e3
	bl       Sub_0225C298             ; 02251ADC ed2900eb
	cmp      r0, #0                   ; 02251AE0 000050e3
	beq      .loc_02251AF4            ; 02251AE4 0200000a
	mov      r0, #0                   ; 02251AE8 0000a0e3
	bl       Sub_02251F1C             ; 02251AEC 0a0100eb
	pop      {r3, r4, r5, pc}         ; 02251AF0 3880bde8
.loc_02251AF4:
	mov      r0, #0x10                ; 02251AF4 1000a0e3
	bl       Sub_0225C298             ; 02251AF8 e62900eb
	cmp      r0, #0                   ; 02251AFC 000050e3
	popeq    {r3, r4, r5, pc}         ; 02251B00 3880bd08
	mov      r0, r4                   ; 02251B04 0400a0e1
	bl       Sub_02251F1C             ; 02251B08 030100eb
	pop      {r3, r4, r5, pc}         ; 02251B0C 3880bde8
	.word    0x02260160          ; 02251B10
	.word    0x0226400C          ; 02251B14


Thunk_02251B18::
; Thunk/veneer: forwards control to another routine
; arm at 0x02251B18, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02251B18 1eff2fe1


Sub_02251B1C::
; General logic (not yet identified)
; arm at 0x02251B1C, 0x120 bytes
; calls: Sub_02242564, Sub_0224690C, Sub_022559E0, Sub_022425EC, Thunk_02246874, Sub_02255228, Sub_02242594, Thunk_022468FC ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02251B1C 38402de9
	bl       Sub_02242564             ; 02251B20 8fc2ffeb
	cmp      r0, #0                   ; 02251B24 000050e3
	beq      .loc_02251B38            ; 02251B28 0200000a
	cmp      r0, #1                   ; 02251B2C 010050e3
	beq      .loc_02251B7C            ; 02251B30 1100000a
	pop      {r3, r4, r5, pc}         ; 02251B34 3880bde8
.loc_02251B38:
	bl       Sub_0224690C             ; 02251B38 73d3ffeb
	cmp      r0, #0                   ; 02251B3C 000050e3
	beq      .loc_02251B50            ; 02251B40 0200000a
	cmp      r0, #1                   ; 02251B44 010050e3
	beq      .loc_02251B6C            ; 02251B48 0700000a
	b        .loc_02251C1C            ; 02251B4C 320000ea
.loc_02251B50:
	mov      r0, #7                   ; 02251B50 0700a0e3
	bl       Sub_022559E0             ; 02251B54 a10f00eb
	ldr      r0, [pc, #0xc8]          ; 02251B58 c8009fe5
	mov      r1, #2                   ; 02251B5C 0210a0e3
	ldr      r0, [r0, #4]             ; 02251B60 040090e5
	strb     r1, [r0, #0x1d]          ; 02251B64 1d10c0e5
	b        .loc_02251C1C            ; 02251B68 2b0000ea
.loc_02251B6C:
	bl       Sub_022425EC             ; 02251B6C 9ec2ffeb
	; func pointer
	ldr      r0, [pc, #0xb4]          ; 02251B70 b4009fe5
	bl       Thunk_02246874           ; 02251B74 3ed3ffeb
	pop      {r3, r4, r5, pc}         ; 02251B78 3880bde8
.loc_02251B7C:
	ldr      r0, [pc, #0xa4]          ; 02251B7C a4009fe5
	mov      r4, #1                   ; 02251B80 0140a0e3
	ldr      r1, [r0, #4]             ; 02251B84 041090e5
	strb     r4, [r1, #0x1d]          ; 02251B88 1d40c1e5
	ldrb     r0, [r0]                 ; 02251B8C 0000d0e5
	cmp      r0, #4                   ; 02251B90 040050e3
	blo      .loc_02251C04            ; 02251B94 1a00003a
	sub      r5, r0, #4               ; 02251B98 045040e2
	mov      r0, r5                   ; 02251B9C 0500a0e1
	bl       Sub_02255228             ; 02251BA0 a00d00eb
	cmp      r0, #0xff                ; 02251BA4 ff0050e3
	bne      .loc_02251BC4            ; 02251BA8 0500001a
	mov      r4, #9                   ; 02251BAC 0940a0e3
	mov      r0, r4                   ; 02251BB0 0400a0e1
	bl       Sub_022559E0             ; 02251BB4 890f00eb
	sub      r0, r4, #0xa             ; 02251BB8 0a0044e2
	bl       Sub_02242594             ; 02251BBC 74c2ffeb
	pop      {r3, r4, r5, pc}         ; 02251BC0 3880bde8
.loc_02251BC4:
	mov      r0, #6                   ; 02251BC4 0600a0e3
	bl       Sub_022559E0             ; 02251BC8 840f00eb
	bl       Thunk_022468FC           ; 02251BCC 4ad3ffeb
	; ptr 0x02260140
	ldr      r1, [pc, #0x58]          ; 02251BD0 58109fe5
	add      ip, r5, #1               ; 02251BD4 01c085e2
	ldrsb    r3, [r1, r0]             ; 02251BD8 d03091e1
	mov      r2, r4                   ; 02251BDC 0420a0e1
	mov      r0, #0x46                ; 02251BE0 4600a0e3
	mov      r1, #0                   ; 02251BE4 0010a0e3
	str      ip, [sp]                 ; 02251BE8 00c08de5
	bl       Display_02256C3C         ; 02251BEC 121400eb
	bl       Sub_022520E0             ; 02251BF0 3a0100eb
	bl       Sub_022425EC             ; 02251BF4 7cc2ffeb
	; func pointer
	ldr      r0, [pc, #0x34]          ; 02251BF8 34009fe5
	bl       Thunk_02246874           ; 02251BFC 1cd3ffeb
	pop      {r3, r4, r5, pc}         ; 02251C00 3880bde8
.loc_02251C04:
	cmp      r0, #2                   ; 02251C04 020050e3
	bhi      .loc_02251C10            ; 02251C08 0000008a
	bl       Sub_02255240             ; 02251C0C 8b0d00eb
.loc_02251C10:
	mov      r0, #6                   ; 02251C10 0600a0e3
	bl       Sub_022559E0             ; 02251C14 710f00eb
	bl       Sub_022522F8             ; 02251C18 b60100eb
.loc_02251C1C:
	; func pointer
	ldr      r0, [pc, #0x14]          ; 02251C1C 14009fe5
	bl       Thunk_02246874           ; 02251C20 13d3ffeb
	pop      {r3, r4, r5, pc}         ; 02251C24 3880bde8
	.word    0x0226400C          ; 02251C28
	; func pointer -> Display_02247064
	.word    0x02247064          ; 02251C2C
	.word    0x02260140          ; 02251C30
	; func pointer -> Sub_02252174
	.word    0x02252174          ; 02251C34
	; func pointer -> Sub_02251C3C
	.word    0x02251C3C          ; 02251C38


Sub_02251C3C::
; General logic (not yet identified)
; arm at 0x02251C3C, 0x3C bytes
; calls: Sub_02255FB4, Sub_022425EC, Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02251C3C 08402de9
	ldr      r0, [pc, #0x28]          ; 02251C40 28009fe5
	ldr      r0, [r0, #4]             ; 02251C44 040090e5
	ldrb     r0, [r0, #0x1d]          ; 02251C48 1d00d0e5
	cmp      r0, #2                   ; 02251C4C 020050e3
	bne      .loc_02251C58            ; 02251C50 0000001a
	bl       Sub_02255FB4             ; 02251C54 d61000eb
.loc_02251C58:
	bl       Sub_022425EC             ; 02251C58 63c2ffeb
	mov      r0, #8                   ; 02251C5C 0800a0e3
	bl       Sub_0225B1C4             ; 02251C60 572500eb
	; func pointer
	ldr      r0, [pc, #8]             ; 02251C64 08009fe5
	bl       Thunk_02246874           ; 02251C68 01d3ffeb
	pop      {r3, pc}                 ; 02251C6C 0880bde8
	.word    0x0226400C          ; 02251C70
	; func pointer -> Sub_02251C78
	.word    0x02251C78          ; 02251C74


Sub_02251C78::
; General logic (not yet identified)
; arm at 0x02251C78, 0x8C bytes
; calls: Sub_0225AFB4, Sub_02254E38, Sub_02242534, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02251C78 38402de9
	mov      r0, #1                   ; 02251C7C 0100a0e3
	bl       Sub_0225AFB4             ; 02251C80 cb2400eb
	cmp      r0, #0                   ; 02251C84 000050e3
	popne    {r3, r4, r5, pc}         ; 02251C88 3880bd18
	ldr      r0, [pc, #0x68]          ; 02251C8C 68009fe5
	ldr      r1, [r0, #4]             ; 02251C90 041090e5
	ldrb     r1, [r1, #0x1d]          ; 02251C94 1d10d1e5
	cmp      r1, #1                   ; 02251C98 010051e3
	bne      .loc_02251CC0            ; 02251C9C 0700001a
	ldrb     r0, [r0]                 ; 02251CA0 0000d0e5
	cmp      r0, #3                   ; 02251CA4 030050e3
	beq      .loc_02251CBC            ; 02251CA8 0300000a
	bl       Sub_02254E38             ; 02251CAC 610c00eb
	ldrb     r0, [r0, #0xe7]          ; 02251CB0 e700d0e5
	cmp      r0, #0xff                ; 02251CB4 ff0050e3
	beq      .loc_02251CC0            ; 02251CB8 0000000a
.loc_02251CBC:
	bl       Sub_02242534             ; 02251CBC 1cc2ffeb
.loc_02251CC0:
	mov      r5, #3                   ; 02251CC0 0350a0e3
	mov      r1, #1                   ; 02251CC4 0110a0e3
	mov      r4, #8                   ; 02251CC8 0840a0e3
	mov      r0, r5                   ; 02251CCC 0500a0e1
	mov      r2, r1                   ; 02251CD0 0120a0e1
	mov      r3, r4                   ; 02251CD4 0430a0e1
	bl       Display_0225AFD8         ; 02251CD8 be2400eb
	mov      r0, r5                   ; 02251CDC 0500a0e1
	mov      r3, r4                   ; 02251CE0 0430a0e1
	mov      r1, #0                   ; 02251CE4 0010a0e3
	mov      r2, #0x14                ; 02251CE8 1420a0e3
	bl       Display_0225AFD8         ; 02251CEC b92400eb
	; func pointer
	ldr      r0, [pc, #8]             ; 02251CF0 08009fe5
	bl       Thunk_02246874           ; 02251CF4 ded2ffeb
	pop      {r3, r4, r5, pc}         ; 02251CF8 3880bde8
	.word    0x0226400C          ; 02251CFC
	; func pointer -> UiYbObjMain_02251D04
	.word    0x02251D04          ; 02251D00


UiYbObjMain_02251D04::
; References strings: "char/ybObjMain.ncl.l"
; Contains a loop
; arm at 0x02251D04, 0x19C bytes
; calls: Sub_0225AFB4, Sub_022564B8, Sub_022425A8, Sub_0225A994, Sub_02242FF8, Sub_02242B88, Sub_0225A69C, UiSub_02242C24 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02251D04 70402de9
	mov      r0, #1                   ; 02251D08 0100a0e3
	bl       Sub_0225AFB4             ; 02251D0C a82400eb
	cmp      r0, #0                   ; 02251D10 000050e3
	popne    {r4, r5, r6, pc}         ; 02251D14 7080bd18
	mov      r5, #0                   ; 02251D18 0050a0e3
	mov      r0, r5                   ; 02251D1C 0500a0e1
	bl       Sub_0225AFB4             ; 02251D20 a32400eb
	cmp      r0, #0                   ; 02251D24 000050e3
	popne    {r4, r5, r6, pc}         ; 02251D28 7080bd18
	bl       Sub_022564B8             ; 02251D2C e11100eb
	cmp      r0, #0                   ; 02251D30 000050e3
	popeq    {r4, r5, r6, pc}         ; 02251D34 7080bd08
	bl       Sub_022425A8             ; 02251D38 1ac2ffeb
	cmp      r0, #0                   ; 02251D3C 000050e3
	popeq    {r4, r5, r6, pc}         ; 02251D40 7080bd08
	ldr      r4, [pc, #0x134]         ; 02251D44 34419fe5
.loc_02251D48:
	ldr      r0, [r4, #4]             ; 02251D48 040094e5
	add      r0, r0, r5, lsl #2       ; 02251D4C 050180e0
	ldr      r0, [r0, #4]             ; 02251D50 040090e5
	cmp      r0, #0                   ; 02251D54 000050e3
	beq      .loc_02251D60            ; 02251D58 0000000a
	bl       Sub_0225A994             ; 02251D5C 0c2300eb
.loc_02251D60:
	add      r5, r5, #1               ; 02251D60 015085e2
	cmp      r5, #3                   ; 02251D64 030055e3
	blo      .loc_02251D48            ; 02251D68 f6ffff3a
	ldr      r4, [pc, #0x10c]         ; 02251D6C 0c419fe5
	mov      r5, #0                   ; 02251D70 0050a0e3
.loc_02251D74:
	ldr      r0, [r4, #4]             ; 02251D74 040094e5
	add      r0, r0, r5, lsl #2       ; 02251D78 050180e0
	ldr      r0, [r0, #0x10]          ; 02251D7C 100090e5
	cmp      r0, #0                   ; 02251D80 000050e3
	beq      .loc_02251D8C            ; 02251D84 0000000a
	bl       Sub_0225A994             ; 02251D88 012300eb
.loc_02251D8C:
	add      r5, r5, #1               ; 02251D8C 015085e2
	cmp      r5, #3                   ; 02251D90 030055e3
	blo      .loc_02251D74            ; 02251D94 f6ffff3a
	bl       Sub_02242FF8             ; 02251D98 96c4ffeb
	bl       Sub_02242B88             ; 02251D9C 79c3ffeb
	ldr      r4, [pc, #0xd8]          ; 02251DA0 d8409fe5
	ldr      r0, [r4, #4]             ; 02251DA4 040094e5
	ldr      r0, [r0]                 ; 02251DA8 000090e5
	bl       Sub_0225A69C             ; 02251DAC 3a2200eb
	; string "char/ybObjMain.ncl.l"
	ldr      r0, [pc, #0xcc]          ; 02251DB0 cc009fe5
	; func pointer
	ldr      r1, [pc, #0xcc]          ; 02251DB4 cc109fe5
	bl       UiSub_02242C24           ; 02251DB8 99c3ffeb
	mov      r6, #1                   ; 02251DBC 0160a0e3
	mov      r0, r6                   ; 02251DC0 0600a0e1
	mov      r1, r6                   ; 02251DC4 0610a0e1
	bl       GxDispLayersOff          ; 02251DC8 3d2700eb
	mov      r5, #0                   ; 02251DCC 0050a0e3
	mov      r0, r5                   ; 02251DD0 0500a0e1
	mov      r1, #0x14                ; 02251DD4 1410a0e3
	bl       GxDispLayersOff          ; 02251DD8 392700eb
	ldr      r0, [r4, #4]             ; 02251DDC 040094e5
	ldrb     r0, [r0, #0x1d]          ; 02251DE0 1d00d0e5
	cmp      r0, #2                   ; 02251DE4 020050e3
	bne      .loc_02251E00            ; 02251DE8 0400001a
	mov      r0, r5                   ; 02251DEC 0500a0e1
	mov      r1, r5                   ; 02251DF0 0510a0e1
	bl       Sub_02246884             ; 02251DF4 a2d2ffeb
	; func pointer
	ldr      r0, [pc, #0x8c]          ; 02251DF8 8c009fe5
	b        .loc_02251E70            ; 02251DFC 1b0000ea
.loc_02251E00:
	ldrb     r0, [r4]                 ; 02251E00 0000d4e5
	cmp      r0, #3                   ; 02251E04 030050e3
	addls    pc, pc, r0, lsl #2       ; 02251E08 00f18f90
	b        .loc_02251E74            ; 02251E0C 180000ea
.loc_02251E10:
	b        .loc_02251E20            ; 02251E10 020000ea
.loc_02251E14:
	b        .loc_02251E20            ; 02251E14 010000ea
.loc_02251E18:
	b        .loc_02251E20            ; 02251E18 000000ea
.loc_02251E1C:
	b        .loc_02251E60            ; 02251E1C 0f0000ea
.loc_02251E20:
	mov      r1, r5                   ; 02251E20 0510a0e1
	mov      r0, #2                   ; 02251E24 0200a0e3
	bl       Sub_02246884             ; 02251E28 95d2ffeb
	bl       Sub_02254E38             ; 02251E2C 010c00eb
	ldrb     r0, [r0, #0xe7]          ; 02251E30 e700d0e5
	cmp      r0, #0xff                ; 02251E34 ff0050e3
	bne      .loc_02251E44            ; 02251E38 0100001a
	; func pointer
	ldr      r0, [pc, #0x4c]          ; 02251E3C 4c009fe5
	b        .loc_02251E70            ; 02251E40 0a0000ea
.loc_02251E44:
	mov      r0, r5                   ; 02251E44 0500a0e1
	mov      r1, r5                   ; 02251E48 0510a0e1
	bl       Sub_022468C0             ; 02251E4C 9bd2ffeb
	mov      r0, r5                   ; 02251E50 0500a0e1
	bl       Thunk_0224FFF4           ; 02251E54 66f8ffeb
	; func pointer
	ldr      r0, [pc, #0x34]          ; 02251E58 34009fe5
	b        .loc_02251E70            ; 02251E5C 030000ea
.loc_02251E60:
	mov      r1, r6                   ; 02251E60 0610a0e1
	mov      r0, #2                   ; 02251E64 0200a0e3
	bl       Sub_02246884             ; 02251E68 85d2ffeb
	; func pointer
	ldr      r0, [pc, #0x24]          ; 02251E6C 24009fe5
.loc_02251E70:
	bl       Thunk_02246874           ; 02251E70 7fd2ffeb
.loc_02251E74:
	ldr      r0, [pc, #0x20]          ; 02251E74 20009fe5
	bl       Sub_0225BE6C             ; 02251E78 fb2700eb
	pop      {r4, r5, r6, pc}         ; 02251E7C 7080bde8
	.word    0x0226400C          ; 02251E80
	; ptr to string "char/ybObjMain.ncl.l"
	.word    0x02261170          ; 02251E84
	.word    0x02002500          ; 02251E88
	; func pointer -> Sub_022473B8
	.word    0x022473B8          ; 02251E8C
	; func pointer -> Sub_022523CC
	.word    0x022523CC          ; 02251E90
	; func pointer -> Sub_0224DD30
	.word    0x0224DD30          ; 02251E94
	; func pointer -> Sub_022536E0
	.word    0x022536E0          ; 02251E98
	.word    0x02264010          ; 02251E9C


Sub_02251EA0::
; General logic (not yet identified)
; arm at 0x02251EA0, 0x7C bytes
; calls: Sub_02242F18, Sub_02242E6C
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 02251EA0 08402de9
	ldr      r0, [pc, #0x5c]          ; 02251EA4 5c009fe5
	ldrb     r2, [r0]                 ; 02251EA8 0020d0e5
	cmp      r2, #4                   ; 02251EAC 040052e3
	bhs      .loc_02251EE0            ; 02251EB0 0a00002a
	lsl      ip, r2, #3               ; 02251EB4 82c1a0e1
	; ptr 0x02260198
	ldr      r0, [pc, #0x4c]          ; 02251EB8 4c009fe5
	; ptr 0x0226019C
	ldr      r1, [pc, #0x4c]          ; 02251EBC 4c109fe5
	; ptr 0x0226019A
	ldr      r2, [pc, #0x4c]          ; 02251EC0 4c209fe5
	; ptr 0x0226019E
	ldr      r3, [pc, #0x4c]          ; 02251EC4 4c309fe5
	ldrh     r0, [r0, ip]             ; 02251EC8 bc0090e1
	ldrh     r1, [r1, ip]             ; 02251ECC bc1091e1
	ldrh     r2, [r2, ip]             ; 02251ED0 bc2092e1
	ldrh     r3, [r3, ip]             ; 02251ED4 bc3093e1
	bl       Sub_02242F18             ; 02251ED8 0ec4ffeb
	pop      {r3, pc}                 ; 02251EDC 0880bde8
.loc_02251EE0:
	; ptr 0x02260198
	ldr      r1, [pc, #0x24]          ; 02251EE0 24109fe5
	lsl      r3, r2, #3               ; 02251EE4 8231a0e1
	; ptr 0x0226019C
	ldr      r2, [pc, #0x20]          ; 02251EE8 20209fe5
	; ptr 0x0226019A
	ldr      r0, [pc, #0x20]          ; 02251EEC 20009fe5
	ldrh     r1, [r1, r3]             ; 02251EF0 b31091e1
	ldrh     r2, [r2, r3]             ; 02251EF4 b32092e1
	ldrh     r3, [r0, r3]             ; 02251EF8 b33090e1
	mov      r0, #0                   ; 02251EFC 0000a0e3
	bl       Sub_02242E6C             ; 02251F00 d9c3ffeb
	pop      {r3, pc}                 ; 02251F04 0880bde8
	.word    0x0226400C          ; 02251F08
	.word    0x02260198          ; 02251F0C
	.word    0x0226019C          ; 02251F10
	.word    0x0226019A          ; 02251F14
	.word    0x0226019E          ; 02251F18


Sub_02251F1C::
; General logic (not yet identified)
; arm at 0x02251F1C, 0x1C4 bytes
; calls: Sub_022559E0, Sub_02251EA0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02251F1C 10402de9
	ldr      r2, [pc, #0x1b4]         ; 02251F20 b4219fe5
	mov      r4, #0                   ; 02251F24 0040a0e3
	ldrb     r3, [r2]                 ; 02251F28 0030d2e5
	mov      lr, #3                   ; 02251F2C 03e0a0e3
	mov      r1, #1                   ; 02251F30 0110a0e3
	cmp      r3, #6                   ; 02251F34 060053e3
	addls    pc, pc, r3, lsl #2       ; 02251F38 03f18f90
	b        .loc_022520C4            ; 02251F3C 600000ea
.loc_02251F40:
	b        .loc_02251F5C            ; 02251F40 050000ea
.loc_02251F44:
	b        .loc_02251F90            ; 02251F44 110000ea
.loc_02251F48:
	b        .loc_02251FC4            ; 02251F48 1d0000ea
.loc_02251F4C:
	b        .loc_02251FFC            ; 02251F4C 2a0000ea
.loc_02251F50:
	b        .loc_02252024            ; 02251F50 330000ea
.loc_02251F54:
	b        .loc_02252058            ; 02251F54 3f0000ea
.loc_02251F58:
	b        .loc_0225208C            ; 02251F58 4b0000ea
.loc_02251F5C:
	ldr      r3, [r2, #4]             ; 02251F5C 043092e5
	cmp      r0, #0                   ; 02251F60 000050e3
	strb     r4, [r3, #0x1c]          ; 02251F64 1c40c3e5
	moveq    r0, #2                   ; 02251F68 0200a003
	strbeq   r0, [r2]                 ; 02251F6C 0000c205
	beq      .loc_022520C4            ; 02251F70 5300000a
	cmp      r0, #2                   ; 02251F74 020050e3
	strbeq   r1, [r2]                 ; 02251F78 0010c205
	beq      .loc_022520C4            ; 02251F7C 5000000a
	cmp      r0, #1                   ; 02251F80 010050e3
	strbeq   lr, [r2]                 ; 02251F84 00e0c205
	movne    r0, #4                   ; 02251F88 0400a013
	b        .loc_02251FF4            ; 02251F8C 180000ea
.loc_02251F90:
	ldr      r3, [r2, #4]             ; 02251F90 043092e5
	cmp      r0, #0                   ; 02251F94 000050e3
	strb     r1, [r3, #0x1c]          ; 02251F98 1c10c3e5
	strbeq   r4, [r2]                 ; 02251F9C 0040c205
	beq      .loc_022520C4            ; 02251FA0 4700000a
	cmp      r0, #2                   ; 02251FA4 020050e3
	moveq    r0, #2                   ; 02251FA8 0200a003
	strbeq   r0, [r2]                 ; 02251FAC 0000c205
	beq      .loc_022520C4            ; 02251FB0 4300000a
	cmp      r0, #1                   ; 02251FB4 010050e3
	strbeq   lr, [r2]                 ; 02251FB8 00e0c205
	movne    r0, #5                   ; 02251FBC 0500a013
	b        .loc_02251FF4            ; 02251FC0 0b0000ea
.loc_02251FC4:
	ldr      r3, [r2, #4]             ; 02251FC4 043092e5
	mov      ip, #2                   ; 02251FC8 02c0a0e3
	strb     ip, [r3, #0x1c]          ; 02251FCC 1cc0c3e5
	cmp      r0, #0                   ; 02251FD0 000050e3
	strbeq   r1, [r2]                 ; 02251FD4 0010c205
	beq      .loc_022520C4            ; 02251FD8 3900000a
	cmp      r0, #2                   ; 02251FDC 020050e3
	strbeq   r4, [r2]                 ; 02251FE0 0040c205
	beq      .loc_022520C4            ; 02251FE4 3600000a
	cmp      r0, #1                   ; 02251FE8 010050e3
	strbeq   lr, [r2]                 ; 02251FEC 00e0c205
	movne    r0, #6                   ; 02251FF0 0600a013
.loc_02251FF4:
	strbne   r0, [r2]                 ; 02251FF4 0000c215
	b        .loc_022520C4            ; 02251FF8 310000ea
.loc_02251FFC:
	ldr      r3, [r2, #4]             ; 02251FFC 043092e5
	cmp      r0, #1                   ; 02252000 010050e3
	ldrb     ip, [r3, #0x1c]          ; 02252004 1cc0d3e5
	add      r3, ip, #4               ; 02252008 04308ce2
	strbeq   r3, [r2]                 ; 0225200C 0030c205
	beq      .loc_022520C4            ; 02252010 2b00000a
	cmp      r0, #3                   ; 02252014 030050e3
	strbeq   ip, [r2]                 ; 02252018 00c0c205
	movne    r1, r4                   ; 0225201C 0410a011
	b        .loc_022520C4            ; 02252020 270000ea
.loc_02252024:
	ldr      r3, [r2, #4]             ; 02252024 043092e5
	cmp      r0, #0                   ; 02252028 000050e3
	strb     r4, [r3, #0x1c]          ; 0225202C 1c40c3e5
	moveq    r0, #6                   ; 02252030 0600a003
	strbeq   r0, [r2]                 ; 02252034 0000c205
	beq      .loc_022520C4            ; 02252038 2100000a
	cmp      r0, #2                   ; 0225203C 020050e3
	moveq    r0, #5                   ; 02252040 0500a003
	strbeq   r0, [r2]                 ; 02252044 0000c205
	beq      .loc_022520C4            ; 02252048 1d00000a
	cmp      r0, #1                   ; 0225204C 010050e3
	strbeq   r4, [r2]                 ; 02252050 0040c205
	b        .loc_022520C0            ; 02252054 190000ea
.loc_02252058:
	ldr      r3, [r2, #4]             ; 02252058 043092e5
	cmp      r0, #0                   ; 0225205C 000050e3
	strb     r1, [r3, #0x1c]          ; 02252060 1c10c3e5
	moveq    r0, #4                   ; 02252064 0400a003
	strbeq   r0, [r2]                 ; 02252068 0000c205
	beq      .loc_022520C4            ; 0225206C 1400000a
	cmp      r0, #2                   ; 02252070 020050e3
	moveq    r0, #6                   ; 02252074 0600a003
	strbeq   r0, [r2]                 ; 02252078 0000c205
	beq      .loc_022520C4            ; 0225207C 1000000a
	cmp      r0, #1                   ; 02252080 010050e3
	strbeq   r1, [r2]                 ; 02252084 0010c205
	b        .loc_022520C0            ; 02252088 0c0000ea
.loc_0225208C:
	ldr      r3, [r2, #4]             ; 0225208C 043092e5
	mov      ip, #2                   ; 02252090 02c0a0e3
	cmp      r0, #0                   ; 02252094 000050e3
	strb     ip, [r3, #0x1c]          ; 02252098 1cc0c3e5
	moveq    r0, #5                   ; 0225209C 0500a003
	strbeq   r0, [r2]                 ; 022520A0 0000c205
	beq      .loc_022520C4            ; 022520A4 0600000a
	cmp      r0, #2                   ; 022520A8 020050e3
	moveq    r0, #4                   ; 022520AC 0400a003
	strbeq   r0, [r2]                 ; 022520B0 0000c205
	beq      .loc_022520C4            ; 022520B4 0200000a
	cmp      r0, #1                   ; 022520B8 010050e3
	strbeq   ip, [r2]                 ; 022520BC 00c0c205
.loc_022520C0:
	strbne   lr, [r2]                 ; 022520C0 00e0c215
.loc_022520C4:
	cmp      r1, #0                   ; 022520C4 000051e3
	popeq    {r4, pc}                 ; 022520C8 1080bd08
	mov      r0, #8                   ; 022520CC 0800a0e3
	bl       Sub_022559E0             ; 022520D0 420e00eb
	bl       Sub_02251EA0             ; 022520D4 71ffffeb
	pop      {r4, pc}                 ; 022520D8 1080bde8
	.word    0x0226400C          ; 022520DC


Sub_022520E0::
; General logic (not yet identified)
; arm at 0x022520E0, 0x94 bytes
; calls: Thunk_0225AA14, Memcpy_0225AD08, Sub_0225AB4C, Memcpy_0225AC24
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 022520E0 f8402de9
	ldr      r5, [pc, #0x7c]          ; 022520E4 7c509fe5
	mov      r7, #0                   ; 022520E8 0070a0e3
	ldrb     r2, [r5]                 ; 022520EC 0020d5e5
	ldr      r0, [r5, #4]             ; 022520F0 040095e5
	mov      r1, r7                   ; 022520F4 0710a0e1
	sub      r4, r2, #4               ; 022520F8 044042e2
	add      r0, r0, r4, lsl #2       ; 022520FC 040180e0
	ldr      r0, [r0, #0x10]          ; 02252100 100090e5
	bl       Thunk_0225AA14           ; 02252104 422200eb
	mov      r6, #0x32                ; 02252108 3260a0e3
	mov      r2, r0                   ; 0225210C 0020a0e1
	mov      r0, r7                   ; 02252110 0700a0e1
	mov      r1, r6                   ; 02252114 0610a0e1
	bl       Memcpy_0225AD08          ; 02252118 fa2200eb
	add      r2, r4, #3               ; 0225211C 032084e2
	ldr      r0, [r5, #4]             ; 02252120 040095e5
	sub      r6, r6, #0x33            ; 02252124 336046e2
	add      r0, r0, r4, lsl #2       ; 02252128 040180e0
	; ptr 0x02260148
	ldr      r1, [pc, #0x38]          ; 0225212C 38109fe5
	ldr      r0, [r0, #0x10]          ; 02252130 100090e5
	lsl      ip, r2, #2               ; 02252134 02c1a0e1
	ldrh     r2, [r1, ip]             ; 02252138 bc2091e1
	mov      r1, r6                   ; 0225213C 0610a0e1
	; ptr 0x0226014A
	ldr      r3, [pc, #0x28]          ; 02252140 28309fe5
	ldrh     r3, [r3, ip]             ; 02252144 bc3093e1
	bl       Sub_0225AB4C             ; 02252148 7f2200eb
	ldr      r0, [r5, #4]             ; 0225214C 040095e5
	mov      r1, r6                   ; 02252150 0610a0e1
	add      r0, r0, r4, lsl #2       ; 02252154 040180e0
	ldr      r0, [r0, #0x10]          ; 02252158 100090e5
	mov      r2, #3                   ; 0225215C 0320a0e3
	bl       Memcpy_0225AC24          ; 02252160 af2200eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02252164 f880bde8
	.word    0x0226400C          ; 02252168
	.word    0x02260148          ; 0225216C
	.word    0x0226014A          ; 02252170


Sub_02252174::
; General logic (not yet identified)
; arm at 0x02252174, 0x160 bytes
; calls: Sub_02256F9C, Sub_022559E0, Sub_02255618, Thunk_0225AA14, Memcpy_0225AD08, Sub_0225AB4C, Memcpy_0225AC24, Sub_0225A994 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02252174 f8402de9
	ldr      r6, [pc, #0x144]         ; 02252178 44619fe5
	ldrb     r0, [r6]                 ; 0225217C 0000d6e5
	sub      r5, r0, #4               ; 02252180 045040e2
	bl       Sub_02256F9C             ; 02252184 841300eb
	cmp      r0, #0                   ; 02252188 000050e3
	beq      .loc_02252238            ; 0225218C 2900000a
	cmp      r0, #1                   ; 02252190 010050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02252194 f880bd18
	mov      r0, #0xe                 ; 02252198 0e00a0e3
	bl       Sub_022559E0             ; 0225219C 0f0e00eb
	mov      r0, r5                   ; 022521A0 0500a0e1
	bl       Sub_02255618             ; 022521A4 1b0d00eb
	ldr      r0, [r6, #4]             ; 022521A8 040096e5
	mov      r4, #0                   ; 022521AC 0040a0e3
	add      r0, r0, r5, lsl #2       ; 022521B0 050180e0
	ldr      r0, [r0, #4]             ; 022521B4 040090e5
	mov      r1, r4                   ; 022521B8 0410a0e1
	bl       Thunk_0225AA14           ; 022521BC 142200eb
	mov      r2, r0                   ; 022521C0 0020a0e1
	mov      r0, r4                   ; 022521C4 0400a0e1
	mov      r7, #0x56                ; 022521C8 5670a0e3
	mov      r1, r7                   ; 022521CC 0710a0e1
	bl       Memcpy_0225AD08          ; 022521D0 cc2200eb
	sub      r7, r7, #0x57            ; 022521D4 577047e2
	ldr      r0, [r6, #4]             ; 022521D8 040096e5
	lsl      ip, r5, #2               ; 022521DC 05c1a0e1
	add      r0, r0, r5, lsl #2       ; 022521E0 050180e0
	ldr      r0, [r0, #4]             ; 022521E4 040090e5
	mov      r1, r7                   ; 022521E8 0710a0e1
	; ptr 0x02260148
	ldr      r2, [pc, #0xd4]          ; 022521EC d4209fe5
	; ptr 0x0226014A
	ldr      r3, [pc, #0xd4]          ; 022521F0 d4309fe5
	ldrh     r2, [r2, ip]             ; 022521F4 bc2092e1
	ldrh     r3, [r3, ip]             ; 022521F8 bc3093e1
	bl       Sub_0225AB4C             ; 022521FC 522200eb
	mov      r1, r7                   ; 02252200 0710a0e1
	ldr      r0, [r6, #4]             ; 02252204 040096e5
	mov      r2, #3                   ; 02252208 0320a0e3
	add      r0, r0, r5, lsl #2       ; 0225220C 050180e0
	ldr      r0, [r0, #4]             ; 02252210 040090e5
	bl       Memcpy_0225AC24          ; 02252214 822200eb
	ldr      r0, [r6, #4]             ; 02252218 040096e5
	add      r0, r0, r5, lsl #2       ; 0225221C 050180e0
	ldr      r0, [r0, #0x10]          ; 02252220 100090e5
	bl       Sub_0225A994             ; 02252224 da2100eb
	ldr      r0, [r6, #4]             ; 02252228 040096e5
	add      r0, r0, r5, lsl #2       ; 0225222C 050180e0
	str      r4, [r0, #0x10]          ; 02252230 104080e5
	b        .loc_022522B4            ; 02252234 1e0000ea
.loc_02252238:
	mov      r0, #7                   ; 02252238 0700a0e3
	bl       Sub_022559E0             ; 0225223C e70d00eb
	ldr      r0, [r6, #4]             ; 02252240 040096e5
	mov      r7, #0                   ; 02252244 0070a0e3
	add      r0, r0, r5, lsl #2       ; 02252248 050180e0
	ldr      r0, [r0, #0x10]          ; 0225224C 100090e5
	mov      r1, r7                   ; 02252250 0710a0e1
	bl       Thunk_0225AA14           ; 02252254 ee2100eb
	mov      r4, #0x11                ; 02252258 1140a0e3
	mov      r2, r0                   ; 0225225C 0020a0e1
	mov      r0, r7                   ; 02252260 0700a0e1
	mov      r1, r4                   ; 02252264 0410a0e1
	bl       Memcpy_0225AD08          ; 02252268 a62200eb
	sub      r7, r4, #0x12            ; 0225226C 127044e2
	add      r0, r5, #3               ; 02252270 030085e2
	lsl      r4, r0, #2               ; 02252274 0041a0e1
	ldr      r0, [r6, #4]             ; 02252278 040096e5
	; ptr 0x02260148
	ldr      r2, [pc, #0x44]          ; 0225227C 44209fe5
	; ptr 0x0226014A
	ldr      r3, [pc, #0x44]          ; 02252280 44309fe5
	add      r0, r0, r5, lsl #2       ; 02252284 050180e0
	ldrh     r2, [r2, r4]             ; 02252288 b42092e1
	ldrh     r3, [r3, r4]             ; 0225228C b43093e1
	ldr      r0, [r0, #0x10]          ; 02252290 100090e5
	mov      r1, r7                   ; 02252294 0710a0e1
	bl       Sub_0225AB4C             ; 02252298 2b2200eb
	ldr      r0, [r6, #4]             ; 0225229C 040096e5
	mov      r1, r7                   ; 022522A0 0710a0e1
	add      r0, r0, r5, lsl #2       ; 022522A4 050180e0
	ldr      r0, [r0, #0x10]          ; 022522A8 100090e5
	mov      r2, #3                   ; 022522AC 0320a0e3
	bl       Memcpy_0225AC24          ; 022522B0 5b2200eb
.loc_022522B4:
	bl       Sub_02256F58             ; 022522B4 271300eb
	; func pointer
	ldr      r0, [pc, #0x10]          ; 022522B8 10009fe5
	bl       Thunk_02246874           ; 022522BC 6cd1ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 022522C0 f880bde8
	.word    0x0226400C          ; 022522C4
	.word    0x02260148          ; 022522C8
	.word    0x0226014A          ; 022522CC
	; func pointer -> Sub_022522D4
	.word    0x022522D4          ; 022522D0


Sub_022522D4::
; General logic (not yet identified)
; arm at 0x022522D4, 0x24 bytes
; calls: Sub_02256FB0, Sub_022425D4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022522D4 08402de9
	bl       Sub_02256FB0             ; 022522D8 341300eb
	cmp      r0, #0                   ; 022522DC 000050e3
	popne    {r3, pc}                 ; 022522E0 0880bd18
	bl       Sub_022425D4             ; 022522E4 bac0ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 022522E8 04009fe5
	bl       Thunk_02246874           ; 022522EC 60d1ffeb
	pop      {r3, pc}                 ; 022522F0 0880bde8
	; func pointer -> Sub_02251A0C
	.word    0x02251A0C          ; 022522F4


Sub_022522F8::
; General logic (not yet identified)
; arm at 0x022522F8, 0xD4 bytes
; calls: Sub_022541E4, Sub_02255228, Memcpy_0225AACC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 022522F8 f8402de9
	sub      sp, sp, #8               ; 022522FC 08d04de2
	; ptr 0x022601D0
	ldr      r1, [pc, #0xb8]          ; 02252300 b8109fe5
	; ptr 0x022601D4
	ldr      r0, [pc, #0xb8]          ; 02252304 b8009fe5
	ldrb     r7, [r1]                 ; 02252308 0070d1e5
	ldrb     r6, [r1, #1]             ; 0225230C 0160d1e5
	ldrb     r5, [r1, #2]             ; 02252310 0250d1e5
	ldrb     lr, [r1, #3]             ; 02252314 03e0d1e5
	ldrb     ip, [r0]                 ; 02252318 00c0d0e5
	ldrb     r3, [r0, #1]             ; 0225231C 0130d0e5
	ldrb     r2, [r0, #2]             ; 02252320 0220d0e5
	ldrb     r1, [r0, #3]             ; 02252324 0310d0e5
	ldr      r4, [pc, #0x98]          ; 02252328 98409fe5
	strb     r7, [sp, #4]             ; 0225232C 0470cde5
	ldrb     r0, [r4]                 ; 02252330 0000d4e5
	strb     r1, [sp, #3]             ; 02252334 0310cde5
	strb     r6, [sp, #5]             ; 02252338 0560cde5
	strb     r5, [sp, #6]             ; 0225233C 0650cde5
	strb     lr, [sp, #7]             ; 02252340 07e0cde5
	strb     ip, [sp]                 ; 02252344 00c0cde5
	strb     r3, [sp, #1]             ; 02252348 0130cde5
	strb     r2, [sp, #2]             ; 0225234C 0220cde5
	cmp      r0, #3                   ; 02252350 030050e3
	add      r1, sp, #4               ; 02252354 04108de2
	addhi    sp, sp, #8               ; 02252358 08d08d82
	pophi    {r3, r4, r5, r6, r7, pc} ; 0225235C f880bd88
	ldrb     r1, [r1, r0]             ; 02252360 0010d1e7
	ldr      r0, [r4, #4]             ; 02252364 040094e5
	ldr      r0, [r0]                 ; 02252368 000090e5
	mov      r2, r1                   ; 0225236C 0120a0e1
	bl       Sub_022541E4             ; 02252370 9b0700eb
	ldrb     r0, [r4]                 ; 02252374 0000d4e5
	cmp      r0, #3                   ; 02252378 030050e3
	addeq    sp, sp, #8               ; 0225237C 08d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 02252380 f880bd08
	bl       Sub_02255228             ; 02252384 a70b00eb
	ldr      r1, [pc, #0x38]          ; 02252388 38109fe5
	cmp      r0, #2                   ; 0225238C 020050e3
	ldrb     r4, [r1]                 ; 02252390 0040d1e5
	ldr      r1, [r1, #4]             ; 02252394 041091e5
	movgt    r0, #3                   ; 02252398 0300a0c3
	add      r2, sp, #0               ; 0225239C 00208de2
	ldrb     r3, [r2, r0]             ; 022523A0 0030d2e7
	add      r0, r1, r4, lsl #2       ; 022523A4 040181e0
	ldr      r0, [r0, #4]             ; 022523A8 040090e5
	mvn      r1, #0                   ; 022523AC 0010e0e3
	mov      r2, #0                   ; 022523B0 0020a0e3
	bl       Memcpy_0225AACC          ; 022523B4 c42100eb
	add      sp, sp, #8               ; 022523B8 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 022523BC f880bde8
	.word    0x022601D0          ; 022523C0
	.word    0x022601D4          ; 022523C4
	.word    0x0226400C          ; 022523C8


Sub_022523CC::
; General logic (not yet identified)
; arm at 0x022523CC, 0x128 bytes
; calls: Sub_02254E38, Thunk_022468FC, UiYbBgStep21_022524F4, Sub_02243124, UiJtNull_02242AB0, Sub_02242C64, Sub_02246924, Sub_02242F18 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 022523CC f8402de9
	bl       Sub_02254E38             ; 022523D0 980a00eb
	ldr      r1, [pc, #0xfc]          ; 022523D4 fc109fe5
	mov      r2, #0                   ; 022523D8 0020a0e3
	strb     r2, [r1, #2]             ; 022523DC 0220c1e5
	ldrsb    r2, [r1]                 ; 022523E0 d020d1e1
	mov      r4, r0                   ; 022523E4 0040a0e1
	cmp      r2, #0                   ; 022523E8 000052e3
	moveq    r0, #1                   ; 022523EC 0100a003
	strbeq   r0, [r1]                 ; 022523F0 0000c105
	bl       Thunk_022468FC           ; 022523F4 40d1ffeb
	cmp      r0, #0                   ; 022523F8 000050e3
	beq      .loc_02252428            ; 022523FC 0900000a
	ldr      r0, [pc, #0xd0]          ; 02252400 d0009fe5
	ldrsb    r1, [r0, #1]             ; 02252404 d110d0e1
	cmp      r1, #2                   ; 02252408 020051e3
	moveq    r1, #0                   ; 0225240C 0010a003
	strbeq   r1, [r0, #1]             ; 02252410 0110c005
	ldr      r0, [pc, #0xbc]          ; 02252414 bc009fe5
	ldrsb    r1, [r0]                 ; 02252418 d010d0e1
	cmp      r1, #2                   ; 0225241C 020051e3
	moveq    r1, #1                   ; 02252420 0110a003
	strbeq   r1, [r0]                 ; 02252424 0010c005
.loc_02252428:
	bl       UiYbBgStep21_022524F4    ; 02252428 310000eb
	bl       Sub_02243124             ; 0225242C 3cc3ffeb
	bl       Thunk_022468FC           ; 02252430 31d1ffeb
	mov      r5, r0                   ; 02252434 0050a0e1
	ldrb     r1, [r4, #0xf4]          ; 02252438 f410d4e5
	mov      r0, #0x32                ; 0225243C 3200a0e3
	; ptr 0x022601F4
	ldr      r3, [pc, #0x94]          ; 02252440 94309fe5
	add      r2, r1, #1               ; 02252444 012081e2
	ldrsb    r1, [r3, r5]             ; 02252448 d51093e1
	bl       UiJtNull_02242AB0        ; 0225244C 97c1ffeb
	mov      r7, #1                   ; 02252450 0170a0e3
	mov      r0, r7                   ; 02252454 0700a0e1
	bl       Sub_02242C64             ; 02252458 01c2ffeb
	mov      r0, r7                   ; 0225245C 0700a0e1
	bl       Sub_02246924             ; 02252460 2fd1ffeb
	mov      r6, r0                   ; 02252464 0060a0e1
	mov      r0, r7                   ; 02252468 0700a0e1
	bl       Sub_02246924             ; 0225246C 2cd1ffeb
	mov      r5, r0                   ; 02252470 0050a0e1
	mov      r0, r7                   ; 02252474 0700a0e1
	bl       Sub_02246924             ; 02252478 29d1ffeb
	mov      r4, r0                   ; 0225247C 0040a0e1
	mov      r0, r7                   ; 02252480 0700a0e1
	bl       Sub_02246924             ; 02252484 26d1ffeb
	mov      r3, r0                   ; 02252488 0030a0e1
	; ptr 0x02260274
	ldr      r1, [pc, #0x4c]          ; 0225248C 4c109fe5
	ldr      r0, [pc, #0x40]          ; 02252490 40009fe5
	add      ip, r1, r6, lsl #5       ; 02252494 86c281e0
	ldrsb    lr, [r0, #1]             ; 02252498 d1e0d0e1
	; ptr 0x02260278
	ldr      r1, [pc, #0x40]          ; 0225249C 40109fe5
	; ptr 0x02260276
	ldr      r0, [pc, #0x40]          ; 022524A0 40009fe5
	add      r1, r1, r5, lsl #5       ; 022524A4 851281e0
	add      r2, r0, r4, lsl #5       ; 022524A8 842280e0
	lsl      r5, lr, #3               ; 022524AC 8e51a0e1
	ldrh     r0, [r5, ip]             ; 022524B0 bc0095e1
	ldrh     r1, [r5, r1]             ; 022524B4 b11095e1
	ldrh     r2, [r5, r2]             ; 022524B8 b22095e1
	; ptr 0x0226027A
	ldr      r4, [pc, #0x28]          ; 022524BC 28409fe5
	add      r3, r4, r3, lsl #5       ; 022524C0 833284e0
	ldrh     r3, [r5, r3]             ; 022524C4 b33095e1
	bl       Sub_02242F18             ; 022524C8 92c2ffeb
	; func pointer
	ldr      r0, [pc, #0x1c]          ; 022524CC 1c009fe5
	bl       Thunk_02246874           ; 022524D0 e7d0ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 022524D4 f880bde8
	.word    0x02264014          ; 022524D8
	.word    0x022601F4          ; 022524DC
	.word    0x02260274          ; 022524E0
	.word    0x02260278          ; 022524E4
	.word    0x02260276          ; 022524E8
	.word    0x0226027A          ; 022524EC
	; func pointer -> Display_022525D8
	.word    0x022525D8          ; 022524F0


UiYbBgStep21_022524F4::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/ybBgStep21.ncl.l" | "char/jbBgStep2.ncg.l" | "char/ybBgStep2.ncl.l"
; Contains a loop
; arm at 0x022524F4, 0xE4 bytes, class: display
; calls: UiSub_02242C24, Sub_02242BC0, Sub_0225A59C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022524F4 08402de9
	sub      sp, sp, #0x18            ; 022524F8 18d04de2
	; string "char/ybBgStep21.ncl.l"
	ldr      ip, [pc, #0xac]          ; 022524FC acc09fe5
	add      r3, sp, #0               ; 02252500 00308de2
	mov      r2, #0xb                 ; 02252504 0b20a0e3
.loc_02252508:
	ldrb     r0, [ip, #1]             ; 02252508 0100dce5
	ldrb     r1, [ip], #2             ; 0225250C 0210dce4
	subs     r2, r2, #1               ; 02252510 012052e2
	strb     r0, [r3, #1]             ; 02252514 0100c3e5
	strb     r1, [r3], #2             ; 02252518 0210c3e4
	bne      .loc_02252508            ; 0225251C f9ffff1a
	; string "char/jbBgStep2.ncg.l"
	ldr      r0, [pc, #0x8c]          ; 02252520 8c009fe5
	; func pointer
	ldr      r1, [pc, #0x8c]          ; 02252524 8c109fe5
	bl       UiSub_02242C24           ; 02252528 bdc1ffeb
	; string "char/ybBgStep2.ncl.l"
	ldr      r0, [pc, #0x88]          ; 0225252C 88009fe5
	; func pointer
	ldr      r1, [pc, #0x88]          ; 02252530 88109fe5
	bl       UiSub_02242C24           ; 02252534 bac1ffeb
	; string "char/jb3Way.nsc.l"
	ldr      r0, [pc, #0x84]          ; 02252538 84009fe5
	; func pointer
	ldr      r1, [pc, #0x84]          ; 0225253C 84109fe5
	bl       UiSub_02242C24           ; 02252540 b7c1ffeb
	add      r0, sp, #0               ; 02252544 00008de2
	bl       Sub_02242BC0             ; 02252548 9cc1ffeb
	mov      r1, #0                   ; 0225254C 0010a0e3
	mov      r2, #4                   ; 02252550 0420a0e3
	bl       Sub_0225A59C             ; 02252554 102000eb
	ldr      r1, [pc, #0x6c]          ; 02252558 6c109fe5
	; HW: Engine B display regs
	ldr      r2, [pc, #0x6c]          ; 0225255C 6c209fe5
	str      r0, [r1, #4]             ; 02252560 040081e5
	; HW: Engine B display regs
	ldrh     r0, [r2]                 ; 02252564 b000d2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x64]          ; 02252568 64109fe5
	bic      r0, r0, #3               ; 0225256C 0300c0e3
	orr      r0, r0, #3               ; 02252570 030080e3
	; HW: Engine B display regs
	strh     r0, [r2]                 ; 02252574 b000c2e1
	; HW: Engine B display regs
	ldrh     r0, [r2, #2]             ; 02252578 b200d2e1
	bic      r0, r0, #3               ; 0225257C 0300c0e3
	orr      r0, r0, #3               ; 02252580 030080e3
	; HW: Engine B display regs
	strh     r0, [r2, #2]             ; 02252584 b200c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 02252588 b000d1e1
	bic      r0, r0, #3               ; 0225258C 0300c0e3
	orr      r0, r0, #3               ; 02252590 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 02252594 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 02252598 b200d1e1
	bic      r0, r0, #3               ; 0225259C 0300c0e3
	orr      r0, r0, #3               ; 022525A0 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 022525A4 b200c1e1
	add      sp, sp, #0x18            ; 022525A8 18d08de2
	pop      {r3, pc}                 ; 022525AC 0880bde8
	; ptr to string "char/ybBgStep21.ncl.l"
	.word    0x0226021C          ; 022525B0
	; ptr to string "char/jbBgStep2.ncg.l"
	.word    0x02261188          ; 022525B4
	.word    0x02002C80          ; 022525B8
	; ptr to string "char/ybBgStep2.ncl.l"
	.word    0x022611A0          ; 022525BC
	.word    0x02002440          ; 022525C0
	; ptr to string "char/jb3Way.nsc.l"
	.word    0x022611B8          ; 022525C4
	.word    0x02002900          ; 022525C8
	.word    0x02264014          ; 022525CC
	; HW: Engine B display regs
	.word    0x04001008          ; 022525D0
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 022525D4


Display_022525D8::
; General logic (not yet identified)
; arm at 0x022525D8, 0x68 bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 022525D8 f0412de9
	mov      r7, #1                   ; 022525DC 0170a0e3
	mov      r8, #2                   ; 022525E0 0280a0e3
	mov      r6, #8                   ; 022525E4 0860a0e3
	mov      r0, r8                   ; 022525E8 0800a0e1
	mov      r1, r7                   ; 022525EC 0710a0e1
	mov      r2, r7                   ; 022525F0 0720a0e1
	mov      r3, r6                   ; 022525F4 0630a0e1
	bl       Display_0225AFD8         ; 022525F8 762200eb
	mov      r5, #0                   ; 022525FC 0050a0e3
	mov      r4, #0x14                ; 02252600 1440a0e3
	mov      r0, r8                   ; 02252604 0800a0e1
	mov      r1, r5                   ; 02252608 0510a0e1
	mov      r2, r4                   ; 0225260C 0420a0e1
	mov      r3, r6                   ; 02252610 0630a0e1
	bl       Display_0225AFD8         ; 02252614 6f2200eb
	mov      r0, r7                   ; 02252618 0700a0e1
	mov      r1, r7                   ; 0225261C 0710a0e1
	bl       GxDispLayersOn           ; 02252620 122500eb
	mov      r0, r5                   ; 02252624 0500a0e1
	mov      r1, r4                   ; 02252628 0410a0e1
	bl       GxDispLayersOn           ; 0225262C 0f2500eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02252630 04009fe5
	bl       Thunk_02246874           ; 02252634 8ed0ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02252638 f081bde8
	; func pointer -> Sub_02252640
	.word    0x02252640          ; 0225263C


Sub_02252640::
; General logic (not yet identified)
; arm at 0x02252640, 0x40 bytes
; calls: Sub_0225AFB4, Sub_02242CB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02252640 10402de9
	mov      r0, #1                   ; 02252644 0100a0e3
	bl       Sub_0225AFB4             ; 02252648 592200eb
	cmp      r0, #0                   ; 0225264C 000050e3
	popne    {r4, pc}                 ; 02252650 1080bd18
	mov      r4, #0                   ; 02252654 0040a0e3
	mov      r0, r4                   ; 02252658 0400a0e1
	bl       Sub_0225AFB4             ; 0225265C 542200eb
	cmp      r0, #0                   ; 02252660 000050e3
	popne    {r4, pc}                 ; 02252664 1080bd18
	mov      r0, r4                   ; 02252668 0400a0e1
	bl       Sub_02242CB4             ; 0225266C 90c1ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02252670 04009fe5
	bl       Thunk_02246874           ; 02252674 7ed0ffeb
	pop      {r4, pc}                 ; 02252678 1080bde8
	; func pointer -> Sub_02252680
	.word    0x02252680          ; 0225267C


Sub_02252680::
; General logic (not yet identified)
; arm at 0x02252680, 0x24 bytes
; calls: Sub_02242564, Sub_022425D4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02252680 08402de9
	bl       Sub_02242564             ; 02252684 b6bfffeb
	cmn      r0, #2                   ; 02252688 020070e3
	popeq    {r3, pc}                 ; 0225268C 0880bd08
	bl       Sub_022425D4             ; 02252690 cfbfffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02252694 04009fe5
	bl       Thunk_02246874           ; 02252698 75d0ffeb
	pop      {r3, pc}                 ; 0225269C 0880bde8
	; func pointer -> Sub_022526A4
	.word    0x022526A4          ; 022526A0


Sub_022526A4::
; General logic (not yet identified)
; arm at 0x022526A4, 0x14 bytes
; calls: Sub_022526B8, Thunk_02252834, Sub_02252838
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022526A4 08402de9
	bl       Sub_022526B8             ; 022526A8 020000eb
	bl       Thunk_02252834           ; 022526AC 600000eb
	bl       Sub_02252838             ; 022526B0 600000eb
	pop      {r3, pc}                 ; 022526B4 0880bde8


Sub_022526B8::
; Contains a loop
; arm at 0x022526B8, 0x17C bytes
; calls: Sub_02246924, Sub_0225C3A0, Sub_02242578, Sub_02242F18, Sub_0225C258, Sub_0225C298, Sub_02252A4C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 022526B8 f0412de9
	; ptr 0x02260234
	ldr      r4, [pc, #0x158]         ; 022526BC 58419fe5
	mov      r5, #0                   ; 022526C0 0050a0e3
	mov      r7, #1                   ; 022526C4 0170a0e3
.loc_022526C8:
	mov      r0, r7                   ; 022526C8 0700a0e1
	bl       Sub_02246924             ; 022526CC 94d0ffeb
	add      r0, r4, r0, lsl #5       ; 022526D0 800284e0
	add      r0, r0, r5, lsl #3       ; 022526D4 850180e0
	bl       Sub_0225C3A0             ; 022526D8 302700eb
	cmp      r0, #0                   ; 022526DC 000050e3
	beq      .loc_02252764            ; 022526E0 1f00000a
	mov      r0, r7                   ; 022526E4 0700a0e1
	bl       Sub_02242578             ; 022526E8 a2bfffeb
	ldr      r8, [pc, #0x12c]         ; 022526EC 2c819fe5
	mov      r0, r7                   ; 022526F0 0700a0e1
	strb     r5, [r8, #1]             ; 022526F4 0150c8e5
	bl       Sub_02246924             ; 022526F8 89d0ffeb
	mov      r6, r0                   ; 022526FC 0060a0e1
	mov      r0, r7                   ; 02252700 0700a0e1
	bl       Sub_02246924             ; 02252704 86d0ffeb
	mov      r5, r0                   ; 02252708 0050a0e1
	mov      r0, r7                   ; 0225270C 0700a0e1
	bl       Sub_02246924             ; 02252710 83d0ffeb
	mov      r4, r0                   ; 02252714 0040a0e1
	mov      r0, r7                   ; 02252718 0700a0e1
	bl       Sub_02246924             ; 0225271C 80d0ffeb
	ldrsb    r1, [r8, #1]             ; 02252720 d110d8e1
	; ptr 0x02260278
	ldr      r2, [pc, #0xf8]          ; 02252724 f8209fe5
	mov      ip, r0                   ; 02252728 00c0a0e1
	lsl      r3, r1, #3               ; 0225272C 8131a0e1
	; ptr 0x02260274
	ldr      r0, [pc, #0xf0]          ; 02252730 f0009fe5
	; ptr 0x02260276
	ldr      r1, [pc, #0xf0]          ; 02252734 f0109fe5
	add      r5, r2, r5, lsl #5       ; 02252738 855282e0
	add      r2, r1, r4, lsl #5       ; 0225273C 842281e0
	; ptr 0x0226027A
	ldr      r4, [pc, #0xe8]          ; 02252740 e8409fe5
	add      r0, r0, r6, lsl #5       ; 02252744 860280e0
	add      r4, r4, ip, lsl #5       ; 02252748 8c4284e0
	ldrh     r0, [r3, r0]             ; 0225274C b00093e1
	ldrh     r1, [r3, r5]             ; 02252750 b51093e1
	ldrh     r2, [r3, r2]             ; 02252754 b22093e1
	ldrh     r3, [r3, r4]             ; 02252758 b43093e1
	bl       Sub_02242F18             ; 0225275C edc1ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02252760 f081bde8
.loc_02252764:
	add      r5, r5, #1               ; 02252764 015085e2
	cmp      r5, #4                   ; 02252768 040055e3
	blo      .loc_022526C8            ; 0225276C d5ffff3a
	mov      r0, r7                   ; 02252770 0700a0e1
	bl       Sub_0225C258             ; 02252774 b72600eb
	cmp      r0, #0                   ; 02252778 000050e3
	beq      .loc_0225278C            ; 0225277C 0200000a
	mov      r0, r7                   ; 02252780 0700a0e1
	bl       Sub_02242578             ; 02252784 7bbfffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02252788 f081bde8
.loc_0225278C:
	mov      r4, #2                   ; 0225278C 0240a0e3
	mov      r0, r4                   ; 02252790 0400a0e1
	bl       Sub_0225C258             ; 02252794 af2600eb
	cmp      r0, #0                   ; 02252798 000050e3
	beq      .loc_022527AC            ; 0225279C 0200000a
	mov      r0, #0                   ; 022527A0 0000a0e3
	bl       Sub_02242578             ; 022527A4 73bfffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 022527A8 f081bde8
.loc_022527AC:
	mov      r0, #0x40                ; 022527AC 4000a0e3
	bl       Sub_0225C298             ; 022527B0 b82600eb
	cmp      r0, #0                   ; 022527B4 000050e3
	beq      .loc_022527C8            ; 022527B8 0200000a
	mov      r0, r7                   ; 022527BC 0700a0e1
	bl       Sub_02252A4C             ; 022527C0 a10000eb
	pop      {r4, r5, r6, r7, r8, pc} ; 022527C4 f081bde8
.loc_022527C8:
	mov      r0, #0x80                ; 022527C8 8000a0e3
	bl       Sub_0225C298             ; 022527CC b12600eb
	cmp      r0, #0                   ; 022527D0 000050e3
	beq      .loc_022527E4            ; 022527D4 0200000a
	mov      r0, #3                   ; 022527D8 0300a0e3
	bl       Sub_02252A4C             ; 022527DC 9a0000eb
	pop      {r4, r5, r6, r7, r8, pc} ; 022527E0 f081bde8
.loc_022527E4:
	mov      r0, #0x20                ; 022527E4 2000a0e3
	bl       Sub_0225C298             ; 022527E8 aa2600eb
	cmp      r0, #0                   ; 022527EC 000050e3
	beq      .loc_02252800            ; 022527F0 0200000a
	mov      r0, #0                   ; 022527F4 0000a0e3
	bl       Sub_02252A4C             ; 022527F8 930000eb
	pop      {r4, r5, r6, r7, r8, pc} ; 022527FC f081bde8
.loc_02252800:
	mov      r0, #0x10                ; 02252800 1000a0e3
	bl       Sub_0225C298             ; 02252804 a32600eb
	cmp      r0, #0                   ; 02252808 000050e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 0225280C f081bd08
	mov      r0, r4                   ; 02252810 0400a0e1
	bl       Sub_02252A4C             ; 02252814 8c0000eb
	pop      {r4, r5, r6, r7, r8, pc} ; 02252818 f081bde8
	.word    0x02260234          ; 0225281C
	.word    0x02264014          ; 02252820
	.word    0x02260278          ; 02252824
	.word    0x02260274          ; 02252828
	.word    0x02260276          ; 0225282C
	.word    0x0226027A          ; 02252830


Thunk_02252834::
; Thunk/veneer: forwards control to another routine
; arm at 0x02252834, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02252834 1eff2fe1


Sub_02252838::
; General logic (not yet identified)
; arm at 0x02252838, 0x54 bytes
; calls: Sub_02242564, Sub_022559E0, Sub_02252B3C, Thunk_02246874
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02252838 08402de9
	bl       Sub_02242564             ; 0225283C 48bfffeb
	cmp      r0, #0                   ; 02252840 000050e3
	beq      .loc_02252854            ; 02252844 0200000a
	cmp      r0, #1                   ; 02252848 010050e3
	beq      .loc_02252860            ; 0225284C 0300000a
	pop      {r3, pc}                 ; 02252850 0880bde8
.loc_02252854:
	mov      r0, #7                   ; 02252854 0700a0e3
	bl       Sub_022559E0             ; 02252858 600c00eb
	b        .loc_02252878            ; 0225285C 050000ea
.loc_02252860:
	mov      r0, #6                   ; 02252860 0600a0e3
	bl       Sub_022559E0             ; 02252864 5d0c00eb
	bl       Sub_02252B3C             ; 02252868 b30000eb
	ldr      r0, [pc, #0x10]          ; 0225286C 10009fe5
	mov      r1, #1                   ; 02252870 0110a0e3
	strb     r1, [r0, #2]             ; 02252874 0210c0e5
.loc_02252878:
	; func pointer
	ldr      r0, [pc, #8]             ; 02252878 08009fe5
	bl       Thunk_02246874           ; 0225287C fccfffeb
	pop      {r3, pc}                 ; 02252880 0880bde8
	.word    0x02264014          ; 02252884
	; func pointer -> Sub_0225288C
	.word    0x0225288C          ; 02252888


Sub_0225288C::
; General logic (not yet identified)
; arm at 0x0225288C, 0x20 bytes
; calls: Sub_022425EC, Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225288C 08402de9
	bl       Sub_022425EC             ; 02252890 55bfffeb
	mov      r0, #8                   ; 02252894 0800a0e3
	bl       Sub_0225B1C4             ; 02252898 492200eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0225289C 04009fe5
	bl       Thunk_02246874           ; 022528A0 f3cfffeb
	pop      {r3, pc}                 ; 022528A4 0880bde8
	; func pointer -> Display_022528AC
	.word    0x022528AC          ; 022528A8


Display_022528AC::
; General logic (not yet identified)
; arm at 0x022528AC, 0x6C bytes, class: display
; calls: Sub_0225AFB4, Sub_02242534, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022528AC 38402de9
	mov      r0, #1                   ; 022528B0 0100a0e3
	bl       Sub_0225AFB4             ; 022528B4 be2100eb
	cmp      r0, #0                   ; 022528B8 000050e3
	popne    {r3, r4, r5, pc}         ; 022528BC 3880bd18
	ldr      r0, [pc, #0x48]          ; 022528C0 48009fe5
	ldrb     r0, [r0, #2]             ; 022528C4 0200d0e5
	cmp      r0, #0                   ; 022528C8 000050e3
	beq      .loc_022528D4            ; 022528CC 0000000a
	bl       Sub_02242534             ; 022528D0 17bfffeb
.loc_022528D4:
	mov      r5, #3                   ; 022528D4 0350a0e3
	mov      r1, #1                   ; 022528D8 0110a0e3
	mov      r4, #8                   ; 022528DC 0840a0e3
	mov      r0, r5                   ; 022528E0 0500a0e1
	mov      r2, r1                   ; 022528E4 0120a0e1
	mov      r3, r4                   ; 022528E8 0430a0e1
	bl       Display_0225AFD8         ; 022528EC b92100eb
	mov      r0, r5                   ; 022528F0 0500a0e1
	mov      r3, r4                   ; 022528F4 0430a0e1
	mov      r1, #0                   ; 022528F8 0010a0e3
	mov      r2, #0x14                ; 022528FC 1420a0e3
	bl       Display_0225AFD8         ; 02252900 b42100eb
	; func pointer
	ldr      r0, [pc, #8]             ; 02252904 08009fe5
	bl       Thunk_02246874           ; 02252908 d9cfffeb
	pop      {r3, r4, r5, pc}         ; 0225290C 3880bde8
	.word    0x02264014          ; 02252910
	; func pointer -> Sub_02252918
	.word    0x02252918          ; 02252914


Sub_02252918::
; General logic (not yet identified)
; arm at 0x02252918, 0x134 bytes
; calls: Sub_0225AFB4, Sub_022425A8, Sub_02242FF8, Sub_02242B88, Sub_0225A69C, GxDispLayersOff, Sub_02246884, Thunk_02246874 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02252918 70402de9
	mov      r6, #1                   ; 0225291C 0160a0e3
	mov      r0, r6                   ; 02252920 0600a0e1
	bl       Sub_0225AFB4             ; 02252924 a22100eb
	cmp      r0, #0                   ; 02252928 000050e3
	popne    {r4, r5, r6, pc}         ; 0225292C 7080bd18
	mov      r5, #0                   ; 02252930 0050a0e3
	mov      r0, r5                   ; 02252934 0500a0e1
	bl       Sub_0225AFB4             ; 02252938 9d2100eb
	cmp      r0, #0                   ; 0225293C 000050e3
	popne    {r4, r5, r6, pc}         ; 02252940 7080bd18
	bl       Sub_022425A8             ; 02252944 17bfffeb
	cmp      r0, #0                   ; 02252948 000050e3
	popeq    {r4, r5, r6, pc}         ; 0225294C 7080bd08
	bl       Sub_02242FF8             ; 02252950 a8c1ffeb
	bl       Sub_02242B88             ; 02252954 8bc0ffeb
	ldr      r4, [pc, #0xd4]          ; 02252958 d4409fe5
	ldr      r0, [r4, #4]             ; 0225295C 040094e5
	bl       Sub_0225A69C             ; 02252960 4d1f00eb
	mov      r0, r6                   ; 02252964 0600a0e1
	mov      r1, r6                   ; 02252968 0610a0e1
	bl       GxDispLayersOff          ; 0225296C 542400eb
	mov      r0, r5                   ; 02252970 0500a0e1
	mov      r1, #0x14                ; 02252974 1410a0e3
	bl       GxDispLayersOff          ; 02252978 512400eb
	ldrb     r0, [r4, #2]             ; 0225297C 0200d4e5
	cmp      r0, #0                   ; 02252980 000050e3
	bne      .loc_022529A0            ; 02252984 0500001a
	mov      r1, r5                   ; 02252988 0510a0e1
	mov      r0, #2                   ; 0225298C 0200a0e3
	bl       Sub_02246884             ; 02252990 bbcfffeb
	; func pointer
	ldr      r0, [pc, #0x9c]          ; 02252994 9c009fe5
	bl       Thunk_02246874           ; 02252998 b5cfffeb
	pop      {r4, r5, r6, pc}         ; 0225299C 7080bde8
.loc_022529A0:
	ldrsb    r0, [r4, #1]             ; 022529A0 d100d4e1
	cmp      r0, #3                   ; 022529A4 030050e3
	addls    pc, pc, r0, lsl #2       ; 022529A8 00f18f90
	pop      {r4, r5, r6, pc}         ; 022529AC 7080bde8
.loc_022529B0:
	b        .loc_022529C0            ; 022529B0 020000ea
.loc_022529B4:
	b        .loc_022529D8            ; 022529B4 070000ea
.loc_022529B8:
	b        .loc_022529F0            ; 022529B8 0c0000ea
.loc_022529BC:
	b        .loc_02252A08            ; 022529BC 110000ea
.loc_022529C0:
	mov      r1, r6                   ; 022529C0 0610a0e1
	mov      r0, #2                   ; 022529C4 0200a0e3
	bl       Sub_02246884             ; 022529C8 adcfffeb
	; func pointer
	ldr      r0, [pc, #0x68]          ; 022529CC 68009fe5
	bl       Thunk_02246874           ; 022529D0 a7cfffeb
	pop      {r4, r5, r6, pc}         ; 022529D4 7080bde8
.loc_022529D8:
	mov      r1, r6                   ; 022529D8 0610a0e1
	mov      r0, #2                   ; 022529DC 0200a0e3
	bl       Sub_02246884             ; 022529E0 a7cfffeb
	; func pointer
	ldr      r0, [pc, #0x54]          ; 022529E4 54009fe5
	bl       Thunk_02246874           ; 022529E8 a1cfffeb
	pop      {r4, r5, r6, pc}         ; 022529EC 7080bde8
.loc_022529F0:
	mov      r1, r6                   ; 022529F0 0610a0e1
	mov      r0, #2                   ; 022529F4 0200a0e3
	bl       Sub_02246884             ; 022529F8 a1cfffeb
	; func pointer
	ldr      r0, [pc, #0x40]          ; 022529FC 40009fe5
	bl       Thunk_02246874           ; 02252A00 9bcfffeb
	pop      {r4, r5, r6, pc}         ; 02252A04 7080bde8
.loc_02252A08:
	mov      r1, r5                   ; 02252A08 0510a0e1
	mov      r0, #2                   ; 02252A0C 0200a0e3
	bl       Sub_02246884             ; 02252A10 9bcfffeb
	mov      r0, r5                   ; 02252A14 0500a0e1
	mov      r1, r5                   ; 02252A18 0510a0e1
	bl       Sub_022468C0             ; 02252A1C a7cfffeb
	mov      r0, r6                   ; 02252A20 0600a0e1
	bl       Thunk_0224FFF4           ; 02252A24 72f5ffeb
	; func pointer
	ldr      r0, [pc, #0x18]          ; 02252A28 18009fe5
	bl       Thunk_02246874           ; 02252A2C 90cfffeb
	pop      {r4, r5, r6, pc}         ; 02252A30 7080bde8
	.word    0x02264014          ; 02252A34
	; func pointer -> Sub_022516C4
	.word    0x022516C4          ; 02252A38
	; func pointer -> Sub_022511B4
	.word    0x022511B4          ; 02252A3C
	; func pointer -> Sub_0224A338
	.word    0x0224A338          ; 02252A40
	; func pointer -> Sub_02250D1C
	.word    0x02250D1C          ; 02252A44
	; func pointer -> Sub_0224DD30
	.word    0x0224DD30          ; 02252A48


Sub_02252A4C::
; General logic (not yet identified)
; arm at 0x02252A4C, 0xF0 bytes
; calls: Sub_02246924, Sub_022559E0, Sub_02242F18
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02252A4C f8402de9
	ldr      r6, [pc, #0xcc]          ; 02252A50 cc609fe5
	mov      r7, #1                   ; 02252A54 0170a0e3
	mov      r5, r0                   ; 02252A58 0050a0e1
	mov      r0, r7                   ; 02252A5C 0700a0e1
	ldrsb    r4, [r6, #1]             ; 02252A60 d140d6e1
	bl       Sub_02246924             ; 02252A64 aecfffeb
	; ptr 0x022601FB
	ldr      r2, [pc, #0xb8]          ; 02252A68 b8209fe5
	sub      r1, r7, #2               ; 02252A6C 021047e2
	add      r0, r2, r0, lsl #4       ; 02252A70 000282e0
	add      r0, r0, r4, lsl #2       ; 02252A74 040180e0
	ldrsb    r2, [r5, r0]             ; 02252A78 d02095e1
	cmp      r2, r1                   ; 02252A7C 010052e1
	popeq    {r3, r4, r5, r6, r7, pc} ; 02252A80 f880bd08
	cmp      r2, #0                   ; 02252A84 000052e3
	strbeq   r4, [r6]                 ; 02252A88 0040c605
	cmn      r2, #2                   ; 02252A8C 020072e3
	ldreq    r0, [pc, #0x8c]          ; 02252A90 8c009f05
	ldrsbeq  r1, [r0]                 ; 02252A94 d010d001
	strbeq   r1, [r0, #1]             ; 02252A98 0110c005
	ldrne    r0, [pc, #0x80]          ; 02252A9C 80009f15
	strbne   r2, [r0, #1]             ; 02252AA0 0120c015
	mov      r0, #8                   ; 02252AA4 0800a0e3
	bl       Sub_022559E0             ; 02252AA8 cc0b00eb
	mov      r7, #1                   ; 02252AAC 0170a0e3
	mov      r0, r7                   ; 02252AB0 0700a0e1
	bl       Sub_02246924             ; 02252AB4 9acfffeb
	mov      r6, r0                   ; 02252AB8 0060a0e1
	mov      r0, r7                   ; 02252ABC 0700a0e1
	bl       Sub_02246924             ; 02252AC0 97cfffeb
	mov      r5, r0                   ; 02252AC4 0050a0e1
	mov      r0, r7                   ; 02252AC8 0700a0e1
	bl       Sub_02246924             ; 02252ACC 94cfffeb
	mov      r4, r0                   ; 02252AD0 0040a0e1
	mov      r0, r7                   ; 02252AD4 0700a0e1
	bl       Sub_02246924             ; 02252AD8 91cfffeb
	mov      r3, r0                   ; 02252ADC 0030a0e1
	ldr      r0, [pc, #0x3c]          ; 02252AE0 3c009fe5
	; ptr 0x02260274
	ldr      r1, [pc, #0x40]          ; 02252AE4 40109fe5
	ldrsb    ip, [r0, #1]             ; 02252AE8 d1c0d0e1
	; ptr 0x02260276
	ldr      r0, [pc, #0x3c]          ; 02252AEC 3c009fe5
	add      r6, r1, r6, lsl #5       ; 02252AF0 866281e0
	; ptr 0x02260278
	ldr      r1, [pc, #0x38]          ; 02252AF4 38109fe5
	add      r2, r0, r4, lsl #5       ; 02252AF8 842280e0
	; ptr 0x0226027A
	ldr      r4, [pc, #0x34]          ; 02252AFC 34409fe5
	add      r1, r1, r5, lsl #5       ; 02252B00 851281e0
	lsl      r5, ip, #3               ; 02252B04 8c51a0e1
	add      r3, r4, r3, lsl #5       ; 02252B08 833284e0
	ldrh     r0, [r5, r6]             ; 02252B0C b60095e1
	ldrh     r1, [r5, r1]             ; 02252B10 b11095e1
	ldrh     r2, [r5, r2]             ; 02252B14 b22095e1
	ldrh     r3, [r5, r3]             ; 02252B18 b33095e1
	bl       Sub_02242F18             ; 02252B1C fdc0ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 02252B20 f880bde8
	.word    0x02264014          ; 02252B24
	.word    0x022601FB          ; 02252B28
	.word    0x02260274          ; 02252B2C
	.word    0x02260276          ; 02252B30
	.word    0x02260278          ; 02252B34
	.word    0x0226027A          ; 02252B38


Sub_02252B3C::
; General logic (not yet identified)
; arm at 0x02252B3C, 0x58 bytes
; calls: Sub_022541E4
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02252B3C 18402de9
	sub      sp, sp, #4               ; 02252B40 04d04de2
	; ptr 0x022601F0
	ldr      r1, [pc, #0x40]          ; 02252B44 40109fe5
	ldr      r0, [pc, #0x40]          ; 02252B48 40009fe5
	ldrb     lr, [r1]                 ; 02252B4C 00e0d1e5
	ldrb     ip, [r1, #1]             ; 02252B50 01c0d1e5
	ldrb     r3, [r1, #2]             ; 02252B54 0230d1e5
	ldrb     r2, [r1, #3]             ; 02252B58 0320d1e5
	ldrsb    r1, [r0, #1]             ; 02252B5C d110d0e1
	add      r4, sp, #0               ; 02252B60 00408de2
	strb     lr, [sp]                 ; 02252B64 00e0cde5
	strb     ip, [sp, #1]             ; 02252B68 01c0cde5
	strb     r3, [sp, #2]             ; 02252B6C 0230cde5
	strb     r2, [sp, #3]             ; 02252B70 0320cde5
	ldrb     r1, [r4, r1]             ; 02252B74 0110d4e7
	ldr      r0, [r0, #4]             ; 02252B78 040090e5
	mov      r2, r1                   ; 02252B7C 0120a0e1
	bl       Sub_022541E4             ; 02252B80 970500eb
	add      sp, sp, #4               ; 02252B84 04d08de2
	pop      {r3, r4, pc}             ; 02252B88 1880bde8
	.word    0x022601F0          ; 02252B8C
	.word    0x02264014          ; 02252B90


Sub_02252B94::
; General logic (not yet identified)
; arm at 0x02252B94, 0x98 bytes
; calls: UiJbBgStep3_02252C2C, Sub_022468D4, UiJtNull_02242AB0, Sub_02242C64, Sub_02243124, Sub_02242CEC, Sub_02242270, Display_02252CD4 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02252B94 18402de9
	sub      sp, sp, #4               ; 02252B98 04d04de2
	ldr      r0, [pc, #0x80]          ; 02252B9C 80009fe5
	mov      r4, #0                   ; 02252BA0 0040a0e3
	strb     r4, [r0]                 ; 02252BA4 0040c0e5
	bl       UiJbBgStep3_02252C2C     ; 02252BA8 1f0000eb
	add      r1, sp, #0               ; 02252BAC 00108de2
	mov      r0, r4                   ; 02252BB0 0400a0e1
	bl       Sub_022468D4             ; 02252BB4 46cfffeb
	ldr      r0, [sp]                 ; 02252BB8 00009de5
	cmp      r0, #0                   ; 02252BBC 000050e3
	bne      .loc_02252BD4            ; 02252BC0 0300001a
	mov      r0, #0x31                ; 02252BC4 3100a0e3
	mov      r2, r4                   ; 02252BC8 0420a0e1
	sub      r1, r0, #0x32            ; 02252BCC 321040e2
	bl       UiJtNull_02242AB0        ; 02252BD0 b6bfffeb
.loc_02252BD4:
	mov      r0, #2                   ; 02252BD4 0200a0e3
	bl       Sub_02242C64             ; 02252BD8 21c0ffeb
	ldr      r0, [sp]                 ; 02252BDC 00009de5
	cmp      r0, #0                   ; 02252BE0 000050e3
	bne      .loc_02252BEC            ; 02252BE4 0000001a
	bl       Sub_02243124             ; 02252BE8 4dc1ffeb
.loc_02252BEC:
	mov      r0, #0x2c                ; 02252BEC 2c00a0e3
	bl       Sub_02242CEC             ; 02252BF0 3dc0ffeb
	mov      r4, #0                   ; 02252BF4 0040a0e3
	mov      r0, r4                   ; 02252BF8 0400a0e1
	bl       Sub_02242270             ; 02252BFC 9bbdffeb
	bl       Display_02252CD4         ; 02252C00 330000eb
	mov      r0, r4                   ; 02252C04 0400a0e1
	bl       Sub_02243194             ; 02252C08 61c1ffeb
	mov      r0, #0xc                 ; 02252C0C 0c00a0e3
	bl       Sub_022559E0             ; 02252C10 720b00eb
	; func pointer
	ldr      r0, [pc, #0xc]           ; 02252C14 0c009fe5
	bl       Thunk_02246874           ; 02252C18 15cfffeb
	add      sp, sp, #4               ; 02252C1C 04d08de2
	pop      {r3, r4, pc}             ; 02252C20 1880bde8
	.word    0x0226401C          ; 02252C24
	; func pointer -> Display_02252D6C
	.word    0x02252D6C          ; 02252C28


UiJbBgStep3_02252C2C::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/jbBgStep3.ncg.l" | "char/ybBgStep3.ncl.l" | "char/xb4Multi.nsc.l"
; arm at 0x02252C2C, 0xA8 bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02252C2C 08402de9
	; string "char/jbBgStep3.ncg.l"
	ldr      r0, [pc, #0x7c]          ; 02252C30 7c009fe5
	; func pointer
	ldr      r1, [pc, #0x7c]          ; 02252C34 7c109fe5
	bl       UiSub_02242C24           ; 02252C38 f9bfffeb
	; string "char/ybBgStep3.ncl.l"
	ldr      r0, [pc, #0x78]          ; 02252C3C 78009fe5
	; func pointer
	ldr      r1, [pc, #0x78]          ; 02252C40 78109fe5
	bl       UiSub_02242C24           ; 02252C44 f6bfffeb
	; string "char/xb4Multi.nsc.l"
	ldr      r0, [pc, #0x74]          ; 02252C48 74009fe5
	; func pointer
	ldr      r1, [pc, #0x74]          ; 02252C4C 74109fe5
	bl       UiSub_02242C24           ; 02252C50 f3bfffeb
	; HW: Engine B display regs
	ldr      r3, [pc, #0x70]          ; 02252C54 70309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x70]          ; 02252C58 70109fe5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 02252C5C b000d3e1
	sub      r2, r3, #0x1000          ; 02252C60 012a43e2
	bic      r0, r0, #3               ; 02252C64 0300c0e3
	orr      r0, r0, #3               ; 02252C68 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 02252C6C b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 02252C70 b200d3e1
	bic      r0, r0, #3               ; 02252C74 0300c0e3
	orr      r0, r0, #3               ; 02252C78 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 02252C7C b200c3e1
	ldrh     r0, [r2]                 ; 02252C80 b000d2e1
	bic      r0, r0, #3               ; 02252C84 0300c0e3
	orr      r0, r0, #3               ; 02252C88 030080e3
	strh     r0, [r2]                 ; 02252C8C b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 02252C90 b000d1e1
	bic      r0, r0, #3               ; 02252C94 0300c0e3
	orr      r0, r0, #3               ; 02252C98 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 02252C9C b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 02252CA0 b200d1e1
	bic      r0, r0, #3               ; 02252CA4 0300c0e3
	orr      r0, r0, #3               ; 02252CA8 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 02252CAC b200c1e1
	pop      {r3, pc}                 ; 02252CB0 0880bde8
	; ptr to string "char/jbBgStep3.ncg.l"
	.word    0x022611CC          ; 02252CB4
	.word    0x02002C80          ; 02252CB8
	; ptr to string "char/ybBgStep3.ncl.l"
	.word    0x022611E4          ; 02252CBC
	.word    0x02002440          ; 02252CC0
	; ptr to string "char/xb4Multi.nsc.l"
	.word    0x022611FC          ; 02252CC4
	.word    0x02002900          ; 02252CC8
	; HW: Engine B display regs
	.word    0x04001008          ; 02252CCC
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 02252CD0


Display_02252CD4::
; General logic (not yet identified)
; arm at 0x02252CD4, 0x98 bytes, class: display
; calls: Sub_02254E38, Sub_022468D4, Sub_0225D0B4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02252CD4 10402de9
	sub      sp, sp, #0x18            ; 02252CD8 18d04de2
	bl       Sub_02254E38             ; 02252CDC 550800eb
	mov      r4, r0                   ; 02252CE0 0040a0e1
	; ptr 0x022602B4
	ldr      r0, [pc, #0x78]          ; 02252CE4 78009fe5
	add      r1, sp, #4               ; 02252CE8 04108de2
	mov      r2, #0x14                ; 02252CEC 1420a0e3
	bl       Memcpy_02007ED8          ; 02252CF0 78d4f6eb
	add      r1, sp, #0               ; 02252CF4 00108de2
	mov      r0, #0                   ; 02252CF8 0000a0e3
	bl       Sub_022468D4             ; 02252CFC f4ceffeb
	ldr      r0, [sp]                 ; 02252D00 00009de5
	cmp      r0, #2                   ; 02252D04 020050e3
	moveq    r0, #4                   ; 02252D08 0400a003
	strbeq   r0, [sp, #0xe]           ; 02252D0C 0e00cd05
	ldrbne   r0, [r4, #0xf4]          ; 02252D10 f400d415
	addne    r0, r0, #1               ; 02252D14 01008012
	strbne   r0, [sp, #0xe]           ; 02252D18 0e00cd15
	add      r0, sp, #4               ; 02252D1C 04008de2
	bl       Sub_020576DC             ; 02252D20 6d12f8eb
	cmp      r0, #0                   ; 02252D24 000050e3
	bne      .loc_02252D30            ; 02252D28 0000001a
	bl       CacheMpu_020076A4        ; 02252D2C 5cd2f6eb
.loc_02252D30:
	ldr      r0, [sp]                 ; 02252D30 00009de5
	cmp      r0, #0                   ; 02252D34 000050e3
	bne      .loc_02252D48            ; 02252D38 0200001a
	ldrb     r0, [r4, #0xf4]          ; 02252D3C f400d4e5
	mov      r1, r4                   ; 02252D40 0410a0e1
	bl       Sub_02057BDC             ; 02252D44 a413f8eb
.loc_02252D48:
	mov      r0, #0                   ; 02252D48 0000a0e3
	; func pointer
	ldr      r1, [pc, #0x14]          ; 02252D4C 14109fe5
	mov      r2, r0                   ; 02252D50 0020a0e1
	mov      r3, #0x78                ; 02252D54 7830a0e3
	bl       Sub_0225D0B4             ; 02252D58 d52800eb
	add      sp, sp, #0x18            ; 02252D5C 18d08de2
	pop      {r4, pc}                 ; 02252D60 1080bde8
	.word    0x022602B4          ; 02252D64
	; func pointer -> Sub_02252F28
	.word    0x02252F28          ; 02252D68


Display_02252D6C::
; General logic (not yet identified)
; arm at 0x02252D6C, 0x80 bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Sub_022468D4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02252D6C f8402de9
	mov      r7, #2                   ; 02252D70 0270a0e3
	mov      r6, #0                   ; 02252D74 0060a0e3
	mov      r4, #0x15                ; 02252D78 1540a0e3
	mov      r5, #8                   ; 02252D7C 0850a0e3
	mov      r0, r7                   ; 02252D80 0700a0e1
	mov      r1, r6                   ; 02252D84 0610a0e1
	mov      r2, r4                   ; 02252D88 0420a0e1
	mov      r3, r5                   ; 02252D8C 0530a0e1
	bl       Display_0225AFD8         ; 02252D90 902000eb
	mov      r0, r6                   ; 02252D94 0600a0e1
	mov      r1, r4                   ; 02252D98 0410a0e1
	bl       GxDispLayersOn           ; 02252D9C 332300eb
	add      r1, sp, #0               ; 02252DA0 00108de2
	mov      r0, r6                   ; 02252DA4 0600a0e1
	bl       Sub_022468D4             ; 02252DA8 c9ceffeb
	ldr      r0, [sp]                 ; 02252DAC 00009de5
	cmp      r0, #0                   ; 02252DB0 000050e3
	bne      .loc_02252DDC            ; 02252DB4 0800001a
	mov      r4, #1                   ; 02252DB8 0140a0e3
	mov      r0, r7                   ; 02252DBC 0700a0e1
	mov      r1, r4                   ; 02252DC0 0410a0e1
	mov      r2, r4                   ; 02252DC4 0420a0e1
	mov      r3, r5                   ; 02252DC8 0530a0e1
	bl       Display_0225AFD8         ; 02252DCC 812000eb
	mov      r0, r4                   ; 02252DD0 0400a0e1
	mov      r1, r4                   ; 02252DD4 0410a0e1
	bl       GxDispLayersOn           ; 02252DD8 242300eb
.loc_02252DDC:
	; func pointer
	ldr      r0, [pc, #4]             ; 02252DDC 04009fe5
	bl       Thunk_02246874           ; 02252DE0 a3ceffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 02252DE4 f880bde8
	; func pointer -> Sub_02252DEC
	.word    0x02252DEC          ; 02252DE8


Sub_02252DEC::
; General logic (not yet identified)
; arm at 0x02252DEC, 0x34 bytes
; calls: Sub_0225AFB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02252DEC 08402de9
	mov      r0, #1                   ; 02252DF0 0100a0e3
	bl       Sub_0225AFB4             ; 02252DF4 6e2000eb
	cmp      r0, #0                   ; 02252DF8 000050e3
	popne    {r3, pc}                 ; 02252DFC 0880bd18
	mov      r0, #0                   ; 02252E00 0000a0e3
	bl       Sub_0225AFB4             ; 02252E04 6a2000eb
	cmp      r0, #0                   ; 02252E08 000050e3
	popne    {r3, pc}                 ; 02252E0C 0880bd18
	; func pointer
	ldr      r0, [pc, #4]             ; 02252E10 04009fe5
	bl       Thunk_02246874           ; 02252E14 96ceffeb
	pop      {r3, pc}                 ; 02252E18 0880bde8
	; func pointer -> Sub_02252E20
	.word    0x02252E20          ; 02252E1C


Sub_02252E20::
; General logic (not yet identified)
; arm at 0x02252E20, 0x14 bytes
; calls: Thunk_02252E34, Thunk_02252E38, Thunk_02252E3C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02252E20 08402de9
	bl       Thunk_02252E34           ; 02252E24 020000eb
	bl       Thunk_02252E38           ; 02252E28 020000eb
	bl       Thunk_02252E3C           ; 02252E2C 020000eb
	pop      {r3, pc}                 ; 02252E30 0880bde8


Thunk_02252E34::
; Thunk/veneer: forwards control to another routine
; arm at 0x02252E34, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02252E34 1eff2fe1


Thunk_02252E38::
; Thunk/veneer: forwards control to another routine
; arm at 0x02252E38, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02252E38 1eff2fe1


Thunk_02252E3C::
; Thunk/veneer: forwards control to another routine
; arm at 0x02252E3C, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02252E3C 1eff2fe1


Display_02252E40::
; General logic (not yet identified)
; arm at 0x02252E40, 0x28 bytes, class: display
; calls: Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02252E40 08402de9
	mov      r0, #3                   ; 02252E44 0300a0e3
	mov      r1, #0                   ; 02252E48 0010a0e3
	mov      r2, #0x15                ; 02252E4C 1520a0e3
	mov      r3, #8                   ; 02252E50 0830a0e3
	bl       Display_0225AFD8         ; 02252E54 5f2000eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02252E58 04009fe5
	bl       Thunk_02246874           ; 02252E5C 84ceffeb
	pop      {r3, pc}                 ; 02252E60 0880bde8
	; func pointer -> Sub_02252E68
	.word    0x02252E68          ; 02252E64


Sub_02252E68::
; General logic (not yet identified)
; arm at 0x02252E68, 0x24 bytes
; calls: Sub_0225AFB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02252E68 08402de9
	mov      r0, #0                   ; 02252E6C 0000a0e3
	bl       Sub_0225AFB4             ; 02252E70 4f2000eb
	cmp      r0, #0                   ; 02252E74 000050e3
	popne    {r3, pc}                 ; 02252E78 0880bd18
	; func pointer
	ldr      r0, [pc, #4]             ; 02252E7C 04009fe5
	bl       Thunk_02246874           ; 02252E80 7bceffeb
	pop      {r3, pc}                 ; 02252E84 0880bde8
	; func pointer -> Sub_02252E8C
	.word    0x02252E8C          ; 02252E88


Sub_02252E8C::
; General logic (not yet identified)
; arm at 0x02252E8C, 0x9C bytes
; calls: Thunk_02255608, Sub_0224233C, Sub_0225B6DC, GxDispLayersOff, Sub_02246884, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02252E8C 38402de9
	bl       Thunk_02255608           ; 02252E90 dc0900eb
	mov      r5, r0                   ; 02252E94 0050a0e1
	bl       Sub_02057A84             ; 02252E98 f912f8eb
	cmp      r0, #0                   ; 02252E9C 000050e3
	popeq    {r3, r4, r5, pc}         ; 02252EA0 3880bd08
	bl       Thunk_02060210           ; 02252EA4 d934f8eb
	mov      r4, #0xe                 ; 02252EA8 0e40a0e3
	mov      r2, r4                   ; 02252EAC 0420a0e1
	add      r1, r5, #0xf0            ; 02252EB0 f01085e2
	bl       MiCpuCopy8               ; 02252EB4 91d4f6eb
	bl       Thunk_02060210           ; 02252EB8 d434f8eb
	mov      r2, r4                   ; 02252EBC 0420a0e1
	add      r1, r5, #0x1f0           ; 02252EC0 1f1e85e2
	bl       MiCpuCopy8               ; 02252EC4 8dd4f6eb
	bl       Sub_0224233C             ; 02252EC8 1bbdffeb
	mov      r4, #0                   ; 02252ECC 0040a0e3
	mov      r0, r4                   ; 02252ED0 0400a0e1
	bl       Sub_0225B6DC             ; 02252ED4 002200eb
	mov      r0, r4                   ; 02252ED8 0400a0e1
	mov      r1, #0x15                ; 02252EDC 1510a0e3
	bl       GxDispLayersOff          ; 02252EE0 f72200eb
	ldr      r0, [pc, #0x30]          ; 02252EE4 30009fe5
	mov      r1, #1                   ; 02252EE8 0110a0e3
	ldrb     r0, [r0]                 ; 02252EEC 0000d0e5
	cmp      r0, #0                   ; 02252EF0 000050e3
	mov      r0, r4                   ; 02252EF4 0400a0e1
	bne      .loc_02252F0C            ; 02252EF8 0300001a
	bl       Sub_02246884             ; 02252EFC 60ceffeb
	; func pointer
	ldr      r0, [pc, #0x18]          ; 02252F00 18009fe5
	bl       Thunk_02246874           ; 02252F04 5aceffeb
	pop      {r3, r4, r5, pc}         ; 02252F08 3880bde8
.loc_02252F0C:
	bl       Sub_02246884             ; 02252F0C 5cceffeb
	; func pointer
	ldr      r0, [pc, #0xc]           ; 02252F10 0c009fe5
	bl       Thunk_02246874           ; 02252F14 56ceffeb
	pop      {r3, r4, r5, pc}         ; 02252F18 3880bde8
	.word    0x0226401C          ; 02252F1C
	; func pointer -> Display_0224D718
	.word    0x0224D718          ; 02252F20
	; func pointer -> Display_02252FB4
	.word    0x02252FB4          ; 02252F24


Sub_02252F28::
; General logic (not yet identified)
; arm at 0x02252F28, 0x68 bytes
; calls: Sub_02243244, Sub_02255A48, Thunk_0224DD20, Sub_022559E0, Thunk_02246874, Sub_0225D158
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02252F28 38402de9
	mov      r5, r0                   ; 02252F2C 0050a0e1
	bl       Sub_020578A4             ; 02252F30 5b12f8eb
	movs     r4, r0                   ; 02252F34 0040b0e1
	popeq    {r3, r4, r5, pc}         ; 02252F38 3880bd08
	bl       Sub_02243244             ; 02252F3C c0c0ffeb
	bl       Sub_02255A48             ; 02252F40 c00a00eb
	cmp      r4, #0                   ; 02252F44 000054e3
	ble      .loc_02252F60            ; 02252F48 040000da
	ldr      r1, [pc, #0x34]          ; 02252F4C 34109fe5
	mov      r2, #1                   ; 02252F50 0120a0e3
	mov      r0, #0x11                ; 02252F54 1100a0e3
	strb     r2, [r1]                 ; 02252F58 0020c1e5
	b        .loc_02252F6C            ; 02252F5C 020000ea
.loc_02252F60:
	bl       Sub_02057990             ; 02252F60 8a12f8eb
	bl       Thunk_0224DD20           ; 02252F64 6debffeb
	mov      r0, #0x12                ; 02252F68 1200a0e3
.loc_02252F6C:
	bl       Sub_022559E0             ; 02252F6C 9b0a00eb
	; func pointer
	ldr      r0, [pc, #0x14]          ; 02252F70 14009fe5
	bl       Thunk_02246874           ; 02252F74 3eceffeb
	mov      r1, r5                   ; 02252F78 0510a0e1
	mov      r0, #0                   ; 02252F7C 0000a0e3
	bl       Sub_0225D158             ; 02252F80 742800eb
	pop      {r3, r4, r5, pc}         ; 02252F84 3880bde8
	.word    0x0226401C          ; 02252F88
	; func pointer -> Display_02252E40
	.word    0x02252E40          ; 02252F8C


Sub_02252F90::
; Leaf function (calls nothing)
; arm at 0x02252F90, 0x14 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 02252F90 08c09fe5
	mov      r0, r1                   ; 02252F94 0100a0e1
	mov      r1, #0x20                ; 02252F98 2010a0e3
	bx       ip                       ; 02252F9C 1cff2fe1
	; func pointer -> Sub_0225BE48
	.word    0x0225BE48          ; 02252FA0


Thunk_02252FA4::
; Thunk/veneer: forwards control to another routine
; arm at 0x02252FA4, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 02252FA4 04c09fe5
	mov      r0, r1                   ; 02252FA8 0100a0e1
	bx       ip                       ; 02252FAC 1cff2fe1
	; func pointer -> Sub_0225BEB0
	.word    0x0225BEB0          ; 02252FB0


Display_02252FB4::
; General logic (not yet identified)
; arm at 0x02252FB4, 0x30 bytes, class: display
; calls: UiXb4Multi_02252FE4, Sub_02242CEC, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02252FB4 08402de9
	ldr      r0, [pc, #0x1c]          ; 02252FB8 1c009fe5
	mov      r1, #0                   ; 02252FBC 0010a0e3
	strb     r1, [r0]                 ; 02252FC0 0010c0e5
	bl       UiXb4Multi_02252FE4      ; 02252FC4 060000eb
	mov      r0, #0x2d                ; 02252FC8 2d00a0e3
	bl       Sub_02242CEC             ; 02252FCC 46bfffeb
	; func pointer
	ldr      r0, [pc, #8]             ; 02252FD0 08009fe5
	bl       Thunk_02246874           ; 02252FD4 26ceffeb
	pop      {r3, pc}                 ; 02252FD8 0880bde8
	.word    0x02264020          ; 02252FDC
	; func pointer -> Display_02253050
	.word    0x02253050          ; 02252FE0


UiXb4Multi_02252FE4::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/xb4Multi.nsc.l"
; arm at 0x02252FE4, 0x6C bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02252FE4 08402de9
	; string "char/xb4Multi.nsc.l"
	ldr      r0, [pc, #0x50]          ; 02252FE8 50009fe5
	; func pointer
	ldr      r1, [pc, #0x50]          ; 02252FEC 50109fe5
	bl       UiSub_02242C24           ; 02252FF0 0bbfffeb
	; HW: Engine B display regs
	ldr      r2, [pc, #0x4c]          ; 02252FF4 4c209fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x4c]          ; 02252FF8 4c109fe5
	; HW: Engine B display regs
	ldrh     r0, [r2]                 ; 02252FFC b000d2e1
	bic      r0, r0, #3               ; 02253000 0300c0e3
	orr      r0, r0, #3               ; 02253004 030080e3
	; HW: Engine B display regs
	strh     r0, [r2]                 ; 02253008 b000c2e1
	; HW: Engine B display regs
	ldrh     r0, [r2, #2]             ; 0225300C b200d2e1
	bic      r0, r0, #3               ; 02253010 0300c0e3
	orr      r0, r0, #3               ; 02253014 030080e3
	; HW: Engine B display regs
	strh     r0, [r2, #2]             ; 02253018 b200c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 0225301C b000d1e1
	bic      r0, r0, #3               ; 02253020 0300c0e3
	orr      r0, r0, #3               ; 02253024 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 02253028 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 0225302C b200d1e1
	bic      r0, r0, #3               ; 02253030 0300c0e3
	orr      r0, r0, #3               ; 02253034 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 02253038 b200c1e1
	pop      {r3, pc}                 ; 0225303C 0880bde8
	; ptr to string "char/xb4Multi.nsc.l"
	.word    0x02261210          ; 02253040
	.word    0x02002900          ; 02253044
	; HW: Engine B display regs
	.word    0x04001008          ; 02253048
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 0225304C


Display_02253050::
; General logic (not yet identified)
; arm at 0x02253050, 0x3C bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02253050 38402de9
	mov      r5, #0                   ; 02253054 0050a0e3
	mov      r4, #0x15                ; 02253058 1540a0e3
	mov      r1, r5                   ; 0225305C 0510a0e1
	mov      r2, r4                   ; 02253060 0420a0e1
	mov      r0, #2                   ; 02253064 0200a0e3
	mov      r3, #8                   ; 02253068 0830a0e3
	bl       Display_0225AFD8         ; 0225306C d91f00eb
	mov      r0, r5                   ; 02253070 0500a0e1
	mov      r1, r4                   ; 02253074 0410a0e1
	bl       GxDispLayersOn           ; 02253078 7c2200eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0225307C 04009fe5
	bl       Thunk_02246874           ; 02253080 fbcdffeb
	pop      {r3, r4, r5, pc}         ; 02253084 3880bde8
	; func pointer -> Sub_0225308C
	.word    0x0225308C          ; 02253088


Sub_0225308C::
; General logic (not yet identified)
; arm at 0x0225308C, 0x24 bytes
; calls: Sub_0225AFB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225308C 08402de9
	mov      r0, #0                   ; 02253090 0000a0e3
	bl       Sub_0225AFB4             ; 02253094 c61f00eb
	cmp      r0, #0                   ; 02253098 000050e3
	popne    {r3, pc}                 ; 0225309C 0880bd18
	; func pointer
	ldr      r0, [pc, #4]             ; 022530A0 04009fe5
	bl       Thunk_02246874           ; 022530A4 f2cdffeb
	pop      {r3, pc}                 ; 022530A8 0880bde8
	; func pointer -> Sub_022530B0
	.word    0x022530B0          ; 022530AC


Sub_022530B0::
; General logic (not yet identified)
; arm at 0x022530B0, 0x10 bytes
; calls: Sub_022531D0, Thunk_022530C0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022530B0 08402de9
	bl       Sub_022531D0             ; 022530B4 450000eb
	bl       Thunk_022530C0           ; 022530B8 000000eb
	pop      {r3, pc}                 ; 022530BC 0880bde8


Thunk_022530C0::
; Thunk/veneer: forwards control to another routine
; arm at 0x022530C0, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 022530C0 1eff2fe1


Display_022530C4::
; General logic (not yet identified)
; arm at 0x022530C4, 0x60 bytes, class: display
; calls: Sub_022468D4, Sub_02255FB4, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022530C4 38402de9
	add      r1, sp, #0               ; 022530C8 00108de2
	mov      r0, #0                   ; 022530CC 0000a0e3
	bl       Sub_022468D4             ; 022530D0 ffcdffeb
	ldr      r0, [sp]                 ; 022530D4 00009de5
	cmp      r0, #0                   ; 022530D8 000050e3
	beq      .loc_022530E4            ; 022530DC 0000000a
	bl       Sub_02255FB4             ; 022530E0 b30b00eb
.loc_022530E4:
	mov      r5, #3                   ; 022530E4 0350a0e3
	mov      r1, #1                   ; 022530E8 0110a0e3
	mov      r4, #8                   ; 022530EC 0840a0e3
	mov      r0, r5                   ; 022530F0 0500a0e1
	mov      r2, r1                   ; 022530F4 0120a0e1
	mov      r3, r4                   ; 022530F8 0430a0e1
	bl       Display_0225AFD8         ; 022530FC b51f00eb
	mov      r0, r5                   ; 02253100 0500a0e1
	mov      r3, r4                   ; 02253104 0430a0e1
	mov      r1, #0                   ; 02253108 0010a0e3
	mov      r2, #0x15                ; 0225310C 1520a0e3
	bl       Display_0225AFD8         ; 02253110 b01f00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02253114 04009fe5
	bl       Thunk_02246874           ; 02253118 d5cdffeb
	pop      {r3, r4, r5, pc}         ; 0225311C 3880bde8
	; func pointer -> Sub_02253124
	.word    0x02253124          ; 02253120


Sub_02253124::
; General logic (not yet identified)
; arm at 0x02253124, 0xAC bytes
; calls: Sub_0225AFB4, Sub_022564B8, Sub_0225B6DC, Sub_02242B88, GxDispLayersOff, Sub_02246884, Sub_022468D4, Sub_022468C0 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02253124 38402de9
	mov      r5, #1                   ; 02253128 0150a0e3
	mov      r0, r5                   ; 0225312C 0500a0e1
	bl       Sub_0225AFB4             ; 02253130 9f1f00eb
	cmp      r0, #0                   ; 02253134 000050e3
	popne    {r3, r4, r5, pc}         ; 02253138 3880bd18
	mov      r4, #0                   ; 0225313C 0040a0e3
	mov      r0, r4                   ; 02253140 0400a0e1
	bl       Sub_0225AFB4             ; 02253144 9a1f00eb
	cmp      r0, #0                   ; 02253148 000050e3
	popne    {r3, r4, r5, pc}         ; 0225314C 3880bd18
	bl       Sub_022564B8             ; 02253150 d80c00eb
	cmp      r0, #0                   ; 02253154 000050e3
	popeq    {r3, r4, r5, pc}         ; 02253158 3880bd08
	mov      r0, r4                   ; 0225315C 0400a0e1
	bl       Sub_0225B6DC             ; 02253160 5d2100eb
	bl       Sub_02242B88             ; 02253164 87beffeb
	mov      r0, r5                   ; 02253168 0500a0e1
	mov      r1, r5                   ; 0225316C 0510a0e1
	bl       GxDispLayersOff          ; 02253170 532200eb
	mov      r0, r4                   ; 02253174 0400a0e1
	mov      r1, #0x15                ; 02253178 1510a0e3
	bl       GxDispLayersOff          ; 0225317C 502200eb
	mov      r1, r5                   ; 02253180 0510a0e1
	mov      r0, #2                   ; 02253184 0200a0e3
	bl       Sub_02246884             ; 02253188 bdcdffeb
	add      r1, sp, #0               ; 0225318C 00108de2
	mov      r0, r4                   ; 02253190 0400a0e1
	bl       Sub_022468D4             ; 02253194 cecdffeb
	ldr      r0, [sp]                 ; 02253198 00009de5
	cmp      r0, #0                   ; 0225319C 000050e3
	bne      .loc_022531BC            ; 022531A0 0500001a
	mov      r0, r4                   ; 022531A4 0400a0e1
	mov      r1, r4                   ; 022531A8 0410a0e1
	bl       Sub_022468C0             ; 022531AC c3cdffeb
	; func pointer
	ldr      r0, [pc, #0x10]          ; 022531B0 10009fe5
	bl       Thunk_02246874           ; 022531B4 aecdffeb
	pop      {r3, r4, r5, pc}         ; 022531B8 3880bde8
.loc_022531BC:
	; func pointer
	ldr      r0, [pc, #8]             ; 022531BC 08009fe5
	bl       Thunk_02246874           ; 022531C0 abcdffeb
	pop      {r3, r4, r5, pc}         ; 022531C4 3880bde8
	; func pointer -> Sub_0224DD30
	.word    0x0224DD30          ; 022531C8
	; func pointer -> Sub_022473B8
	.word    0x022473B8          ; 022531CC


Sub_022531D0::
; General logic (not yet identified)
; arm at 0x022531D0, 0x70 bytes
; calls: Sub_022468D4, Sub_0224690C, Thunk_02246874
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022531D0 08402de9
	ldr      r1, [pc, #0x58]          ; 022531D4 58109fe5
	ldrb     r0, [r1]                 ; 022531D8 0000d1e5
	add      r0, r0, #1               ; 022531DC 010080e2
	and      r2, r0, #0xff            ; 022531E0 ff2000e2
	strb     r0, [r1]                 ; 022531E4 0000c1e5
	cmp      r2, #0xb4                ; 022531E8 b40052e3
	poplo    {r3, pc}                 ; 022531EC 0880bd38
	add      r1, sp, #0               ; 022531F0 00108de2
	mov      r0, #0                   ; 022531F4 0000a0e3
	bl       Sub_022468D4             ; 022531F8 b5cdffeb
	bl       Sub_0224690C             ; 022531FC c2cdffeb
	cmp      r0, #0                   ; 02253200 000050e3
	beq      .loc_02253228            ; 02253204 0700000a
	cmp      r0, #1                   ; 02253208 010050e3
	bne      .loc_02253228            ; 0225320C 0500001a
	ldr      r0, [sp]                 ; 02253210 00009de5
	cmp      r0, #0                   ; 02253214 000050e3
	beq      .loc_02253228            ; 02253218 0200000a
	; func pointer
	ldr      r0, [pc, #0x14]          ; 0225321C 14009fe5
	bl       Thunk_02246874           ; 02253220 93cdffeb
	pop      {r3, pc}                 ; 02253224 0880bde8
.loc_02253228:
	; func pointer
	ldr      r0, [pc, #0xc]           ; 02253228 0c009fe5
	bl       Thunk_02246874           ; 0225322C 90cdffeb
	pop      {r3, pc}                 ; 02253230 0880bde8
	.word    0x02264020          ; 02253234
	; func pointer -> Display_02247064
	.word    0x02247064          ; 02253238
	; func pointer -> Display_022530C4
	.word    0x022530C4          ; 0225323C


Sub_02253240::
; General logic (not yet identified)
; arm at 0x02253240, 0x64 bytes
; calls: Sub_02254984, Sub_022468D4, UiXb4None_022532A4, UiJtNull_02242AB0, Sub_02243124, Sub_0225530C, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02253240 18402de9
	sub      sp, sp, #4               ; 02253244 04d04de2
	bl       Sub_02254984             ; 02253248 cd0500eb
	mov      r4, #0                   ; 0225324C 0040a0e3
	add      r1, sp, #0               ; 02253250 00108de2
	mov      r0, r4                   ; 02253254 0400a0e1
	bl       Sub_022468D4             ; 02253258 9dcdffeb
	bl       UiXb4None_022532A4       ; 0225325C 100000eb
	mov      r0, #0x31                ; 02253260 3100a0e3
	mov      r2, r4                   ; 02253264 0420a0e1
	sub      r1, r0, #0x32            ; 02253268 321040e2
	bl       UiJtNull_02242AB0        ; 0225326C 0fbeffeb
	ldr      r0, [sp]                 ; 02253270 00009de5
	cmp      r0, #2                   ; 02253274 020050e3
	beq      .loc_02253280            ; 02253278 0000000a
	bl       Sub_02243124             ; 0225327C a8bfffeb
.loc_02253280:
	ldr      r0, [sp]                 ; 02253280 00009de5
	cmp      r0, #1                   ; 02253284 010050e3
	bne      .loc_02253290            ; 02253288 0000001a
	bl       Sub_0225530C             ; 0225328C 1e0800eb
.loc_02253290:
	; func pointer
	ldr      r0, [pc, #8]             ; 02253290 08009fe5
	bl       Thunk_02246874           ; 02253294 76cdffeb
	add      sp, sp, #4               ; 02253298 04d08de2
	pop      {r3, r4, pc}             ; 0225329C 1880bde8
	; func pointer -> Display_02253310
	.word    0x02253310          ; 022532A0


UiXb4None_022532A4::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/xb4None.nsc.l"
; arm at 0x022532A4, 0x6C bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022532A4 08402de9
	; string "char/xb4None.nsc.l"
	ldr      r0, [pc, #0x50]          ; 022532A8 50009fe5
	; func pointer
	ldr      r1, [pc, #0x50]          ; 022532AC 50109fe5
	bl       UiSub_02242C24           ; 022532B0 5bbeffeb
	; HW: Engine B display regs
	ldr      r2, [pc, #0x4c]          ; 022532B4 4c209fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x4c]          ; 022532B8 4c109fe5
	; HW: Engine B display regs
	ldrh     r0, [r2]                 ; 022532BC b000d2e1
	bic      r0, r0, #3               ; 022532C0 0300c0e3
	orr      r0, r0, #3               ; 022532C4 030080e3
	; HW: Engine B display regs
	strh     r0, [r2]                 ; 022532C8 b000c2e1
	; HW: Engine B display regs
	ldrh     r0, [r2, #2]             ; 022532CC b200d2e1
	bic      r0, r0, #3               ; 022532D0 0300c0e3
	orr      r0, r0, #3               ; 022532D4 030080e3
	; HW: Engine B display regs
	strh     r0, [r2, #2]             ; 022532D8 b200c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 022532DC b000d1e1
	bic      r0, r0, #3               ; 022532E0 0300c0e3
	orr      r0, r0, #3               ; 022532E4 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 022532E8 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 022532EC b200d1e1
	bic      r0, r0, #3               ; 022532F0 0300c0e3
	orr      r0, r0, #3               ; 022532F4 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 022532F8 b200c1e1
	pop      {r3, pc}                 ; 022532FC 0880bde8
	; ptr to string "char/xb4None.nsc.l"
	.word    0x02261224          ; 02253300
	.word    0x02002900          ; 02253304
	; HW: Engine B display regs
	.word    0x04001008          ; 02253308
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 0225330C


Display_02253310::
; General logic (not yet identified)
; arm at 0x02253310, 0x68 bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02253310 f0412de9
	mov      r7, #1                   ; 02253314 0170a0e3
	mov      r8, #2                   ; 02253318 0280a0e3
	mov      r6, #8                   ; 0225331C 0860a0e3
	mov      r0, r8                   ; 02253320 0800a0e1
	mov      r1, r7                   ; 02253324 0710a0e1
	mov      r2, r7                   ; 02253328 0720a0e1
	mov      r3, r6                   ; 0225332C 0630a0e1
	bl       Display_0225AFD8         ; 02253330 281f00eb
	mov      r5, #0                   ; 02253334 0050a0e3
	mov      r4, #0x14                ; 02253338 1440a0e3
	mov      r0, r8                   ; 0225333C 0800a0e1
	mov      r1, r5                   ; 02253340 0510a0e1
	mov      r2, r4                   ; 02253344 0420a0e1
	mov      r3, r6                   ; 02253348 0630a0e1
	bl       Display_0225AFD8         ; 0225334C 211f00eb
	mov      r0, r7                   ; 02253350 0700a0e1
	mov      r1, r7                   ; 02253354 0710a0e1
	bl       GxDispLayersOn           ; 02253358 c42100eb
	mov      r0, r5                   ; 0225335C 0500a0e1
	mov      r1, r4                   ; 02253360 0410a0e1
	bl       GxDispLayersOn           ; 02253364 c12100eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02253368 04009fe5
	bl       Thunk_02246874           ; 0225336C 40cdffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02253370 f081bde8
	; func pointer -> Display_02253378
	.word    0x02253378          ; 02253374


Display_02253378::
; General logic (not yet identified)
; arm at 0x02253378, 0x88 bytes, class: display
; calls: Sub_0225AFB4, Sub_022468D4, Display_02256C3C, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02253378 78402de9
	sub      sp, sp, #0x14            ; 0225337C 14d04de2
	; ptr 0x022602C8
	ldr      r0, [pc, #0x70]          ; 02253380 70009fe5
	add      r6, sp, #8               ; 02253384 08608de2
	ldm      r0, {r0, r1, r2}         ; 02253388 070090e8
	mov      r5, #1                   ; 0225338C 0150a0e3
	stm      r6, {r0, r1, r2}         ; 02253390 070086e8
	mov      r0, r5                   ; 02253394 0500a0e1
	bl       Sub_0225AFB4             ; 02253398 051f00eb
	cmp      r0, #0                   ; 0225339C 000050e3
	addne    sp, sp, #0x14            ; 022533A0 14d08d12
	popne    {r3, r4, r5, r6, pc}     ; 022533A4 7880bd18
	mov      r4, #0                   ; 022533A8 0040a0e3
	mov      r0, r4                   ; 022533AC 0400a0e1
	bl       Sub_0225AFB4             ; 022533B0 ff1e00eb
	cmp      r0, #0                   ; 022533B4 000050e3
	addne    sp, sp, #0x14            ; 022533B8 14d08d12
	popne    {r3, r4, r5, r6, pc}     ; 022533BC 7880bd18
	add      r1, sp, #4               ; 022533C0 04108de2
	mov      r0, r4                   ; 022533C4 0400a0e1
	bl       Sub_022468D4             ; 022533C8 41cdffeb
	str      r4, [sp]                 ; 022533CC 00408de5
	ldr      r0, [sp, #4]             ; 022533D0 04009de5
	mov      r1, r5                   ; 022533D4 0510a0e1
	ldr      r0, [r6, r0, lsl #2]     ; 022533D8 000196e7
	mov      r2, r5                   ; 022533DC 0520a0e1
	sub      r3, r4, #1               ; 022533E0 013044e2
	bl       Display_02256C3C         ; 022533E4 140e00eb
	; func pointer
	ldr      r0, [pc, #0xc]           ; 022533E8 0c009fe5
	bl       Thunk_02246874           ; 022533EC 20cdffeb
	add      sp, sp, #0x14            ; 022533F0 14d08de2
	pop      {r3, r4, r5, r6, pc}     ; 022533F4 7880bde8
	.word    0x022602C8          ; 022533F8
	; func pointer -> Sub_02253400
	.word    0x02253400          ; 022533FC


Sub_02253400::
; General logic (not yet identified)
; arm at 0x02253400, 0x40 bytes
; calls: Thunk_02253440, Thunk_02253444, Sub_02256F9C, Sub_022559E0, Sub_02256F58, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02253400 10402de9
	bl       Thunk_02253440           ; 02253404 0d0000eb
	bl       Thunk_02253444           ; 02253408 0d0000eb
	bl       Sub_02256F9C             ; 0225340C e20e00eb
	cmp      r0, #0                   ; 02253410 000050e3
	popne    {r4, pc}                 ; 02253414 1080bd18
	mov      r4, #6                   ; 02253418 0640a0e3
	mov      r0, r4                   ; 0225341C 0400a0e1
	bl       Sub_022559E0             ; 02253420 6e0900eb
	bl       Sub_02256F58             ; 02253424 cb0e00eb
	mov      r0, r4                   ; 02253428 0400a0e1
	bl       Sub_022559E0             ; 0225342C 6b0900eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02253430 04009fe5
	bl       Thunk_02246874           ; 02253434 0ecdffeb
	pop      {r4, pc}                 ; 02253438 1080bde8
	; func pointer -> Display_02253448
	.word    0x02253448          ; 0225343C


Thunk_02253440::
; Thunk/veneer: forwards control to another routine
; arm at 0x02253440, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02253440 1eff2fe1


Thunk_02253444::
; Thunk/veneer: forwards control to another routine
; arm at 0x02253444, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02253444 1eff2fe1


Display_02253448::
; General logic (not yet identified)
; arm at 0x02253448, 0x34 bytes, class: display
; calls: Sub_02256FB0, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02253448 08402de9
	bl       Sub_02256FB0             ; 0225344C d70e00eb
	cmp      r0, #0                   ; 02253450 000050e3
	popne    {r3, pc}                 ; 02253454 0880bd18
	mov      r0, #3                   ; 02253458 0300a0e3
	mov      r1, #0                   ; 0225345C 0010a0e3
	mov      r2, #0x14                ; 02253460 1420a0e3
	mov      r3, #8                   ; 02253464 0830a0e3
	bl       Display_0225AFD8         ; 02253468 da1e00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0225346C 04009fe5
	bl       Thunk_02246874           ; 02253470 ffccffeb
	pop      {r3, pc}                 ; 02253474 0880bde8
	; func pointer -> Display_0225347C
	.word    0x0225347C          ; 02253478


Display_0225347C::
; General logic (not yet identified)
; arm at 0x0225347C, 0x40 bytes, class: display
; calls: Sub_0225AFB4, GxDispLayersOff, Sub_02246884, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0225347C 10402de9
	mov      r4, #0                   ; 02253480 0040a0e3
	mov      r0, r4                   ; 02253484 0400a0e1
	bl       Sub_0225AFB4             ; 02253488 c91e00eb
	cmp      r0, #0                   ; 0225348C 000050e3
	popne    {r4, pc}                 ; 02253490 1080bd18
	mov      r0, r4                   ; 02253494 0400a0e1
	mov      r1, #0x14                ; 02253498 1410a0e3
	bl       GxDispLayersOff          ; 0225349C 882100eb
	mov      r0, r4                   ; 022534A0 0400a0e1
	mov      r1, #1                   ; 022534A4 0110a0e3
	bl       Sub_02246884             ; 022534A8 f5ccffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 022534AC 04009fe5
	bl       Thunk_02246874           ; 022534B0 efccffeb
	pop      {r4, pc}                 ; 022534B4 1080bde8
	; func pointer -> Sub_02252B94
	.word    0x02252B94          ; 022534B8


Display_022534BC::
; General logic (not yet identified)
; arm at 0x022534BC, 0x40 bytes, class: display
; calls: UiXb4Multi_022534FC, Sub_022430C4, Sub_02242CEC, Sub_022559E0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022534BC 08402de9
	ldr      r0, [pc, #0x2c]          ; 022534C0 2c009fe5
	mov      r1, #0                   ; 022534C4 0010a0e3
	strb     r1, [r0]                 ; 022534C8 0010c0e5
	bl       UiXb4Multi_022534FC      ; 022534CC 0a0000eb
	mov      r0, #8                   ; 022534D0 0800a0e3
	bl       Sub_022430C4             ; 022534D4 fabeffeb
	mov      r0, #0x29                ; 022534D8 2900a0e3
	bl       Sub_02242CEC             ; 022534DC 02beffeb
	mov      r0, #0x10                ; 022534E0 1000a0e3
	bl       Sub_022559E0             ; 022534E4 3d0900eb
	; func pointer
	ldr      r0, [pc, #8]             ; 022534E8 08009fe5
	bl       Thunk_02246874           ; 022534EC e0ccffeb
	pop      {r3, pc}                 ; 022534F0 0880bde8
	.word    0x02264024          ; 022534F4
	; func pointer -> Display_0225357C
	.word    0x0225357C          ; 022534F8


UiXb4Multi_022534FC::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/xb4Multi.nsc.l"
; arm at 0x022534FC, 0x80 bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022534FC 08402de9
	; string "char/xb4Multi.nsc.l"
	ldr      r0, [pc, #0x64]          ; 02253500 64009fe5
	; func pointer
	ldr      r1, [pc, #0x64]          ; 02253504 64109fe5
	bl       UiSub_02242C24           ; 02253508 c5bdffeb
	; HW: Engine B display regs
	ldr      r3, [pc, #0x60]          ; 0225350C 60309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x60]          ; 02253510 60109fe5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 02253514 b000d3e1
	sub      r2, r3, #0x1000          ; 02253518 012a43e2
	bic      r0, r0, #3               ; 0225351C 0300c0e3
	orr      r0, r0, #3               ; 02253520 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 02253524 b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 02253528 b200d3e1
	bic      r0, r0, #3               ; 0225352C 0300c0e3
	orr      r0, r0, #3               ; 02253530 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 02253534 b200c3e1
	ldrh     r0, [r2]                 ; 02253538 b000d2e1
	bic      r0, r0, #3               ; 0225353C 0300c0e3
	orr      r0, r0, #3               ; 02253540 030080e3
	strh     r0, [r2]                 ; 02253544 b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 02253548 b000d1e1
	bic      r0, r0, #3               ; 0225354C 0300c0e3
	orr      r0, r0, #3               ; 02253550 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 02253554 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 02253558 b200d1e1
	bic      r0, r0, #3               ; 0225355C 0300c0e3
	orr      r0, r0, #3               ; 02253560 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 02253564 b200c1e1
	pop      {r3, pc}                 ; 02253568 0880bde8
	; ptr to string "char/xb4Multi.nsc.l"
	.word    0x02261238          ; 0225356C
	.word    0x02002900          ; 02253570
	; HW: Engine B display regs
	.word    0x04001008          ; 02253574
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 02253578


Display_0225357C::
; General logic (not yet identified)
; arm at 0x0225357C, 0x3C bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225357C 38402de9
	mov      r5, #0                   ; 02253580 0050a0e3
	mov      r4, #0x15                ; 02253584 1540a0e3
	mov      r1, r5                   ; 02253588 0510a0e1
	mov      r2, r4                   ; 0225358C 0420a0e1
	mov      r0, #2                   ; 02253590 0200a0e3
	mov      r3, #8                   ; 02253594 0830a0e3
	bl       Display_0225AFD8         ; 02253598 8e1e00eb
	mov      r0, r5                   ; 0225359C 0500a0e1
	mov      r1, r4                   ; 022535A0 0410a0e1
	bl       GxDispLayersOn           ; 022535A4 312100eb
	; func pointer
	ldr      r0, [pc, #4]             ; 022535A8 04009fe5
	bl       Thunk_02246874           ; 022535AC b0ccffeb
	pop      {r3, r4, r5, pc}         ; 022535B0 3880bde8
	; func pointer -> Sub_022535B8
	.word    0x022535B8          ; 022535B4


Sub_022535B8::
; General logic (not yet identified)
; arm at 0x022535B8, 0x24 bytes
; calls: Sub_0225AFB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022535B8 08402de9
	mov      r0, #0                   ; 022535BC 0000a0e3
	bl       Sub_0225AFB4             ; 022535C0 7b1e00eb
	cmp      r0, #0                   ; 022535C4 000050e3
	popne    {r3, pc}                 ; 022535C8 0880bd18
	; func pointer
	ldr      r0, [pc, #4]             ; 022535CC 04009fe5
	bl       Thunk_02246874           ; 022535D0 a7ccffeb
	pop      {r3, pc}                 ; 022535D4 0880bde8
	; func pointer -> Sub_022535DC
	.word    0x022535DC          ; 022535D8


Sub_022535DC::
; General logic (not yet identified)
; arm at 0x022535DC, 0x10 bytes
; calls: Sub_022536AC, Thunk_022535EC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022535DC 08402de9
	bl       Sub_022536AC             ; 022535E0 310000eb
	bl       Thunk_022535EC           ; 022535E4 000000eb
	pop      {r3, pc}                 ; 022535E8 0880bde8


Thunk_022535EC::
; Thunk/veneer: forwards control to another routine
; arm at 0x022535EC, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 022535EC 1eff2fe1


Display_022535F0::
; General logic (not yet identified)
; arm at 0x022535F0, 0x44 bytes, class: display
; calls: Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022535F0 38402de9
	mov      r5, #3                   ; 022535F4 0350a0e3
	mov      r1, #1                   ; 022535F8 0110a0e3
	mov      r4, #8                   ; 022535FC 0840a0e3
	mov      r0, r5                   ; 02253600 0500a0e1
	mov      r2, r1                   ; 02253604 0120a0e1
	mov      r3, r4                   ; 02253608 0430a0e1
	bl       Display_0225AFD8         ; 0225360C 711e00eb
	mov      r0, r5                   ; 02253610 0500a0e1
	mov      r3, r4                   ; 02253614 0430a0e1
	mov      r1, #0                   ; 02253618 0010a0e3
	mov      r2, #0x15                ; 0225361C 1520a0e3
	bl       Display_0225AFD8         ; 02253620 6c1e00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02253624 04009fe5
	bl       Thunk_02246874           ; 02253628 91ccffeb
	pop      {r3, r4, r5, pc}         ; 0225362C 3880bde8
	; func pointer -> Sub_02253634
	.word    0x02253634          ; 02253630


Sub_02253634::
; General logic (not yet identified)
; arm at 0x02253634, 0x78 bytes
; calls: Sub_0225AFB4, Sub_0225B6DC, Sub_02242B88, GxDispLayersOff, Sub_02246884, Sub_022468C0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02253634 38402de9
	mov      r5, #1                   ; 02253638 0150a0e3
	mov      r0, r5                   ; 0225363C 0500a0e1
	bl       Sub_0225AFB4             ; 02253640 5b1e00eb
	cmp      r0, #0                   ; 02253644 000050e3
	popne    {r3, r4, r5, pc}         ; 02253648 3880bd18
	mov      r4, #0                   ; 0225364C 0040a0e3
	mov      r0, r4                   ; 02253650 0400a0e1
	bl       Sub_0225AFB4             ; 02253654 561e00eb
	cmp      r0, #0                   ; 02253658 000050e3
	popne    {r3, r4, r5, pc}         ; 0225365C 3880bd18
	mov      r0, r4                   ; 02253660 0400a0e1
	bl       Sub_0225B6DC             ; 02253664 1c2000eb
	bl       Sub_02242B88             ; 02253668 46bdffeb
	mov      r0, r5                   ; 0225366C 0500a0e1
	mov      r1, r5                   ; 02253670 0510a0e1
	bl       GxDispLayersOff          ; 02253674 122100eb
	mov      r0, r4                   ; 02253678 0400a0e1
	mov      r1, #0x15                ; 0225367C 1510a0e3
	bl       GxDispLayersOff          ; 02253680 0f2100eb
	mov      r0, r4                   ; 02253684 0400a0e1
	mov      r1, r4                   ; 02253688 0410a0e1
	bl       Sub_02246884             ; 0225368C 7cccffeb
	mov      r0, r4                   ; 02253690 0400a0e1
	mov      r1, #2                   ; 02253694 0210a0e3
	bl       Sub_022468C0             ; 02253698 88ccffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 0225369C 04009fe5
	bl       Thunk_02246874           ; 022536A0 73ccffeb
	pop      {r3, r4, r5, pc}         ; 022536A4 3880bde8
	; func pointer -> Sub_02253240
	.word    0x02253240          ; 022536A8


Sub_022536AC::
; General logic (not yet identified)
; arm at 0x022536AC, 0x34 bytes
; calls: Thunk_02246874
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022536AC 08402de9
	ldr      r1, [pc, #0x20]          ; 022536B0 20109fe5
	ldrb     r0, [r1]                 ; 022536B4 0000d1e5
	add      r0, r0, #1               ; 022536B8 010080e2
	and      r2, r0, #0xff            ; 022536BC ff2000e2
	strb     r0, [r1]                 ; 022536C0 0000c1e5
	cmp      r2, #0x78                ; 022536C4 780052e3
	poplo    {r3, pc}                 ; 022536C8 0880bd38
	; func pointer
	ldr      r0, [pc, #8]             ; 022536CC 08009fe5
	bl       Thunk_02246874           ; 022536D0 67ccffeb
	pop      {r3, pc}                 ; 022536D4 0880bde8
	.word    0x02264024          ; 022536D8
	; func pointer -> Display_022535F0
	.word    0x022535F0          ; 022536DC


Sub_022536E0::
; General logic (not yet identified)
; arm at 0x022536E0, 0x50 bytes
; calls: UiJbBgStep2_02253730, Sub_022430C4, UiJtNull_02242AB0, Sub_02242C64, Sub_02242CEC, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 022536E0 10402de9
	ldr      r0, [pc, #0x3c]          ; 022536E4 3c009fe5
	mov      r4, #0                   ; 022536E8 0040a0e3
	strb     r4, [r0]                 ; 022536EC 0040c0e5
	bl       UiJbBgStep2_02253730     ; 022536F0 0e0000eb
	mov      r0, #8                   ; 022536F4 0800a0e3
	bl       Sub_022430C4             ; 022536F8 71beffeb
	mov      r0, #0x38                ; 022536FC 3800a0e3
	mov      r2, r4                   ; 02253700 0420a0e1
	sub      r1, r0, #0x39            ; 02253704 391040e2
	bl       UiJtNull_02242AB0        ; 02253708 e8bcffeb
	mov      r0, #1                   ; 0225370C 0100a0e3
	bl       Sub_02242C64             ; 02253710 53bdffeb
	mov      r0, #0x27                ; 02253714 2700a0e3
	bl       Sub_02242CEC             ; 02253718 73bdffeb
	; func pointer
	ldr      r0, [pc, #8]             ; 0225371C 08009fe5
	bl       Thunk_02246874           ; 02253720 53ccffeb
	pop      {r4, pc}                 ; 02253724 1080bde8
	.word    0x02264028          ; 02253728
	; func pointer -> Display_022537D8
	.word    0x022537D8          ; 0225372C


UiJbBgStep2_02253730::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/jbBgStep2.ncg.l" | "char/ybBgStep2.ncl.l" | "char/xb3Multi.nsc.l"
; arm at 0x02253730, 0xA8 bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02253730 08402de9
	; string "char/jbBgStep2.ncg.l"
	ldr      r0, [pc, #0x7c]          ; 02253734 7c009fe5
	; func pointer
	ldr      r1, [pc, #0x7c]          ; 02253738 7c109fe5
	bl       UiSub_02242C24           ; 0225373C 38bdffeb
	; string "char/ybBgStep2.ncl.l"
	ldr      r0, [pc, #0x78]          ; 02253740 78009fe5
	; func pointer
	ldr      r1, [pc, #0x78]          ; 02253744 78109fe5
	bl       UiSub_02242C24           ; 02253748 35bdffeb
	; string "char/xb3Multi.nsc.l"
	ldr      r0, [pc, #0x74]          ; 0225374C 74009fe5
	; func pointer
	ldr      r1, [pc, #0x74]          ; 02253750 74109fe5
	bl       UiSub_02242C24           ; 02253754 32bdffeb
	; HW: Engine B display regs
	ldr      r3, [pc, #0x70]          ; 02253758 70309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x70]          ; 0225375C 70109fe5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 02253760 b000d3e1
	sub      r2, r3, #0x1000          ; 02253764 012a43e2
	bic      r0, r0, #3               ; 02253768 0300c0e3
	orr      r0, r0, #3               ; 0225376C 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 02253770 b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 02253774 b200d3e1
	bic      r0, r0, #3               ; 02253778 0300c0e3
	orr      r0, r0, #3               ; 0225377C 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 02253780 b200c3e1
	ldrh     r0, [r2]                 ; 02253784 b000d2e1
	bic      r0, r0, #3               ; 02253788 0300c0e3
	orr      r0, r0, #3               ; 0225378C 030080e3
	strh     r0, [r2]                 ; 02253790 b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 02253794 b000d1e1
	bic      r0, r0, #3               ; 02253798 0300c0e3
	orr      r0, r0, #3               ; 0225379C 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 022537A0 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 022537A4 b200d1e1
	bic      r0, r0, #3               ; 022537A8 0300c0e3
	orr      r0, r0, #3               ; 022537AC 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 022537B0 b200c1e1
	pop      {r3, pc}                 ; 022537B4 0880bde8
	; ptr to string "char/jbBgStep2.ncg.l"
	.word    0x0226124C          ; 022537B8
	.word    0x02002C80          ; 022537BC
	; ptr to string "char/ybBgStep2.ncl.l"
	.word    0x02261264          ; 022537C0
	.word    0x02002440          ; 022537C4
	; ptr to string "char/xb3Multi.nsc.l"
	.word    0x0226127C          ; 022537C8
	.word    0x02002900          ; 022537CC
	; HW: Engine B display regs
	.word    0x04001008          ; 022537D0
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 022537D4


Display_022537D8::
; General logic (not yet identified)
; arm at 0x022537D8, 0x68 bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 022537D8 f0412de9
	mov      r7, #1                   ; 022537DC 0170a0e3
	mov      r8, #2                   ; 022537E0 0280a0e3
	mov      r6, #8                   ; 022537E4 0860a0e3
	mov      r0, r8                   ; 022537E8 0800a0e1
	mov      r1, r7                   ; 022537EC 0710a0e1
	mov      r2, r7                   ; 022537F0 0720a0e1
	mov      r3, r6                   ; 022537F4 0630a0e1
	bl       Display_0225AFD8         ; 022537F8 f61d00eb
	mov      r5, #0                   ; 022537FC 0050a0e3
	mov      r4, #0x15                ; 02253800 1540a0e3
	mov      r0, r8                   ; 02253804 0800a0e1
	mov      r1, r5                   ; 02253808 0510a0e1
	mov      r2, r4                   ; 0225380C 0420a0e1
	mov      r3, r6                   ; 02253810 0630a0e1
	bl       Display_0225AFD8         ; 02253814 ef1d00eb
	mov      r0, r7                   ; 02253818 0700a0e1
	mov      r1, r7                   ; 0225381C 0710a0e1
	bl       GxDispLayersOn           ; 02253820 922000eb
	mov      r0, r5                   ; 02253824 0500a0e1
	mov      r1, r4                   ; 02253828 0410a0e1
	bl       GxDispLayersOn           ; 0225382C 8f2000eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02253830 04009fe5
	bl       Thunk_02246874           ; 02253834 0eccffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02253838 f081bde8
	; func pointer -> Sub_02253840
	.word    0x02253840          ; 0225383C


Sub_02253840::
; General logic (not yet identified)
; arm at 0x02253840, 0x3C bytes
; calls: Sub_0225AFB4, Sub_02242CB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02253840 08402de9
	mov      r0, #1                   ; 02253844 0100a0e3
	bl       Sub_0225AFB4             ; 02253848 d91d00eb
	cmp      r0, #0                   ; 0225384C 000050e3
	popne    {r3, pc}                 ; 02253850 0880bd18
	mov      r0, #0                   ; 02253854 0000a0e3
	bl       Sub_0225AFB4             ; 02253858 d51d00eb
	cmp      r0, #0                   ; 0225385C 000050e3
	popne    {r3, pc}                 ; 02253860 0880bd18
	mov      r0, #6                   ; 02253864 0600a0e3
	bl       Sub_02242CB4             ; 02253868 11bdffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 0225386C 04009fe5
	bl       Thunk_02246874           ; 02253870 ffcbffeb
	pop      {r3, pc}                 ; 02253874 0880bde8
	; func pointer -> Sub_0225387C
	.word    0x0225387C          ; 02253878


Sub_0225387C::
; General logic (not yet identified)
; arm at 0x0225387C, 0x24 bytes
; calls: Sub_02242564, Sub_022425D4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225387C 08402de9
	bl       Sub_02242564             ; 02253880 37bbffeb
	cmn      r0, #2                   ; 02253884 020070e3
	popeq    {r3, pc}                 ; 02253888 0880bd08
	bl       Sub_022425D4             ; 0225388C 50bbffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02253890 04009fe5
	bl       Thunk_02246874           ; 02253894 f6cbffeb
	pop      {r3, pc}                 ; 02253898 0880bde8
	; func pointer -> Sub_022538A0
	.word    0x022538A0          ; 0225389C


Sub_022538A0::
; General logic (not yet identified)
; arm at 0x022538A0, 0x14 bytes
; calls: Sub_022538B4, Thunk_022538F0, Sub_022538F4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022538A0 08402de9
	bl       Sub_022538B4             ; 022538A4 020000eb
	bl       Thunk_022538F0           ; 022538A8 100000eb
	bl       Sub_022538F4             ; 022538AC 100000eb
	pop      {r3, pc}                 ; 022538B0 0880bde8


Sub_022538B4::
; General logic (not yet identified)
; arm at 0x022538B4, 0x3C bytes
; calls: Sub_0225C258, Sub_02242578
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 022538B4 10402de9
	mov      r4, #1                   ; 022538B8 0140a0e3
	mov      r0, r4                   ; 022538BC 0400a0e1
	bl       Sub_0225C258             ; 022538C0 642200eb
	cmp      r0, #0                   ; 022538C4 000050e3
	beq      .loc_022538D4            ; 022538C8 0100000a
	mov      r0, r4                   ; 022538CC 0400a0e1
	bl       Sub_02242578             ; 022538D0 28bbffeb
.loc_022538D4:
	mov      r0, #2                   ; 022538D4 0200a0e3
	bl       Sub_0225C258             ; 022538D8 5e2200eb
	cmp      r0, #0                   ; 022538DC 000050e3
	popeq    {r4, pc}                 ; 022538E0 1080bd08
	mov      r0, #0                   ; 022538E4 0000a0e3
	bl       Sub_02242578             ; 022538E8 22bbffeb
	pop      {r4, pc}                 ; 022538EC 1080bde8


Thunk_022538F0::
; Thunk/veneer: forwards control to another routine
; arm at 0x022538F0, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 022538F0 1eff2fe1


Sub_022538F4::
; General logic (not yet identified)
; arm at 0x022538F4, 0x50 bytes
; calls: Sub_02242564, Sub_022559E0, Thunk_02246874
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022538F4 08402de9
	bl       Sub_02242564             ; 022538F8 19bbffeb
	cmp      r0, #0                   ; 022538FC 000050e3
	beq      .loc_02253910            ; 02253900 0200000a
	cmp      r0, #1                   ; 02253904 010050e3
	beq      .loc_0225391C            ; 02253908 0300000a
	pop      {r3, pc}                 ; 0225390C 0880bde8
.loc_02253910:
	mov      r0, #7                   ; 02253910 0700a0e3
	bl       Sub_022559E0             ; 02253914 310800eb
	b        .loc_02253930            ; 02253918 040000ea
.loc_0225391C:
	mov      r0, #6                   ; 0225391C 0600a0e3
	bl       Sub_022559E0             ; 02253920 2e0800eb
	ldr      r0, [pc, #0x10]          ; 02253924 10009fe5
	mov      r1, #1                   ; 02253928 0110a0e3
	strb     r1, [r0]                 ; 0225392C 0010c0e5
.loc_02253930:
	; func pointer
	ldr      r0, [pc, #8]             ; 02253930 08009fe5
	bl       Thunk_02246874           ; 02253934 cecbffeb
	pop      {r3, pc}                 ; 02253938 0880bde8
	.word    0x02264028          ; 0225393C
	; func pointer -> Sub_02253944
	.word    0x02253944          ; 02253940


Sub_02253944::
; General logic (not yet identified)
; arm at 0x02253944, 0x20 bytes
; calls: Sub_022425EC, Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02253944 08402de9
	bl       Sub_022425EC             ; 02253948 27bbffeb
	mov      r0, #8                   ; 0225394C 0800a0e3
	bl       Sub_0225B1C4             ; 02253950 1b1e00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02253954 04009fe5
	bl       Thunk_02246874           ; 02253958 c5cbffeb
	pop      {r3, pc}                 ; 0225395C 0880bde8
	; func pointer -> Display_02253964
	.word    0x02253964          ; 02253960


Display_02253964::
; General logic (not yet identified)
; arm at 0x02253964, 0x68 bytes, class: display
; calls: Sub_0225AFB4, Sub_02242534, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02253964 10402de9
	mov      r4, #1                   ; 02253968 0140a0e3
	mov      r0, r4                   ; 0225396C 0400a0e1
	bl       Sub_0225AFB4             ; 02253970 8f1d00eb
	cmp      r0, #0                   ; 02253974 000050e3
	popne    {r4, pc}                 ; 02253978 1080bd18
	bl       Sub_02242534             ; 0225397C ecbaffeb
	ldr      r0, [pc, #0x3c]          ; 02253980 3c009fe5
	ldrb     r0, [r0]                 ; 02253984 0000d0e5
	cmp      r0, #0                   ; 02253988 000050e3
	bne      .loc_022539A4            ; 0225398C 0400001a
	mov      r1, r4                   ; 02253990 0410a0e1
	mov      r2, r4                   ; 02253994 0420a0e1
	mov      r0, #3                   ; 02253998 0300a0e3
	mov      r3, #8                   ; 0225399C 0830a0e3
	bl       Display_0225AFD8         ; 022539A0 8c1d00eb
.loc_022539A4:
	mov      r0, #3                   ; 022539A4 0300a0e3
	mov      r1, #0                   ; 022539A8 0010a0e3
	mov      r2, #0x15                ; 022539AC 1520a0e3
	mov      r3, #8                   ; 022539B0 0830a0e3
	bl       Display_0225AFD8         ; 022539B4 871d00eb
	; func pointer
	ldr      r0, [pc, #8]             ; 022539B8 08009fe5
	bl       Thunk_02246874           ; 022539BC accbffeb
	pop      {r4, pc}                 ; 022539C0 1080bde8
	.word    0x02264028          ; 022539C4
	; func pointer -> Sub_022539CC
	.word    0x022539CC          ; 022539C8


Sub_022539CC::
; General logic (not yet identified)
; arm at 0x022539CC, 0xB8 bytes
; calls: Sub_0225AFB4, Sub_022425A8, Sub_0225B6DC, Sub_02242B88, GxDispLayersOff, Sub_02246884, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022539CC 08402de9
	mov      r0, #0                   ; 022539D0 0000a0e3
	bl       Sub_0225AFB4             ; 022539D4 761d00eb
	cmp      r0, #0                   ; 022539D8 000050e3
	popne    {r3, pc}                 ; 022539DC 0880bd18
	ldr      r0, [pc, #0x90]          ; 022539E0 90009fe5
	ldrb     r0, [r0]                 ; 022539E4 0000d0e5
	cmp      r0, #0                   ; 022539E8 000050e3
	bne      .loc_02253A00            ; 022539EC 0300001a
	mov      r0, #1                   ; 022539F0 0100a0e3
	bl       Sub_0225AFB4             ; 022539F4 6e1d00eb
	cmp      r0, #0                   ; 022539F8 000050e3
	popne    {r3, pc}                 ; 022539FC 0880bd18
.loc_02253A00:
	bl       Sub_022425A8             ; 02253A00 e8baffeb
	cmp      r0, #0                   ; 02253A04 000050e3
	popeq    {r3, pc}                 ; 02253A08 0880bd08
	mov      r0, #0                   ; 02253A0C 0000a0e3
	bl       Sub_0225B6DC             ; 02253A10 311f00eb
	ldr      r0, [pc, #0x5c]          ; 02253A14 5c009fe5
	ldrb     r0, [r0]                 ; 02253A18 0000d0e5
	cmp      r0, #0                   ; 02253A1C 000050e3
	bne      .loc_02253A34            ; 02253A20 0300001a
	bl       Sub_02242B88             ; 02253A24 57bcffeb
	mov      r0, #1                   ; 02253A28 0100a0e3
	mov      r1, r0                   ; 02253A2C 0010a0e1
	bl       GxDispLayersOff          ; 02253A30 232000eb
.loc_02253A34:
	mov      r0, #0                   ; 02253A34 0000a0e3
	mov      r1, #0x15                ; 02253A38 1510a0e3
	bl       GxDispLayersOff          ; 02253A3C 202000eb
	ldr      r0, [pc, #0x30]          ; 02253A40 30009fe5
	mov      r1, #1                   ; 02253A44 0110a0e3
	ldrb     r0, [r0]                 ; 02253A48 0000d0e5
	cmp      r0, #0                   ; 02253A4C 000050e3
	mov      r0, #2                   ; 02253A50 0200a0e3
	bne      .loc_02253A68            ; 02253A54 0300001a
	bl       Sub_02246884             ; 02253A58 89cbffeb
	; func pointer
	ldr      r0, [pc, #0x18]          ; 02253A5C 18009fe5
	bl       Thunk_02246874           ; 02253A60 83cbffeb
	pop      {r3, pc}                 ; 02253A64 0880bde8
.loc_02253A68:
	bl       Sub_02246884             ; 02253A68 85cbffeb
	; func pointer
	ldr      r0, [pc, #0xc]           ; 02253A6C 0c009fe5
	bl       Thunk_02246874           ; 02253A70 7fcbffeb
	pop      {r3, pc}                 ; 02253A74 0880bde8
	.word    0x02264028          ; 02253A78
	; func pointer -> Sub_022516C4
	.word    0x022516C4          ; 02253A7C
	; func pointer -> Sub_02253AA4
	.word    0x02253AA4          ; 02253A80


Sub_02253A84::
; Leaf function (calls nothing)
; arm at 0x02253A84, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 02253A84 14009fe5
	ldrh     r0, [r0]                 ; 02253A88 b000d0e1
	and      r0, r0, #0x8000          ; 02253A8C 020900e2
	asrs     r0, r0, #0xf             ; 02253A90 c007b0e1
	movne    r0, #1                   ; 02253A94 0100a013
	moveq    r0, #0                   ; 02253A98 0000a003
	bx       lr                       ; 02253A9C 1eff2fe1
	.word    0x02FFFFA8          ; 02253AA0


Sub_02253AA4::
; General logic (not yet identified)
; arm at 0x02253AA4, 0x98 bytes
; calls: UiJbBgStep3_02253B3C, Sub_022430C4, Sub_02242C64, Sub_02242D60, Sub_02242270, Sub_02256578, Sub_022559E0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, lr}             ; 02253AA4 30402de9
	sub      sp, sp, #0x6c            ; 02253AA8 6cd04de2
	ldr      r0, [pc, #0x7c]          ; 02253AAC 7c009fe5
	mov      r5, #0                   ; 02253AB0 0050a0e3
	strb     r5, [r0]                 ; 02253AB4 0050c0e5
	bl       UiJbBgStep3_02253B3C     ; 02253AB8 1f0000eb
	mov      r0, #8                   ; 02253ABC 0800a0e3
	bl       Sub_022430C4             ; 02253AC0 7fbdffeb
	mov      r0, #2                   ; 02253AC4 0200a0e3
	bl       Sub_02242C64             ; 02253AC8 65bcffeb
	add      r0, sp, #0x16            ; 02253ACC 16008de2
	bl       Sub_02007498             ; 02253AD0 70cef6eb
	add      r4, sp, #0               ; 02253AD4 00408de2
	mov      r0, r5                   ; 02253AD8 0500a0e1
	mov      r1, r4                   ; 02253ADC 0410a0e1
	mov      r2, #0x16                ; 02253AE0 1620a0e3
	bl       Memset_02007E90          ; 02253AE4 e9d0f6eb
	ldrh     r2, [sp, #0x30]          ; 02253AE8 b023dde1
	add      r0, sp, #0x1a            ; 02253AEC 1a008de2
	mov      r1, r4                   ; 02253AF0 0410a0e1
	lsl      r2, r2, #1               ; 02253AF4 8220a0e1
	bl       Memcpy_02007EA8          ; 02253AF8 ead0f6eb
	mov      r0, r4                   ; 02253AFC 0400a0e1
	mov      r1, #0x28                ; 02253B00 2810a0e3
	bl       Sub_02242D60             ; 02253B04 95bcffeb
	mov      r0, r5                   ; 02253B08 0500a0e1
	bl       Sub_02242270             ; 02253B0C d7b9ffeb
	; func pointer
	ldr      r0, [pc, #0x1c]          ; 02253B10 1c009fe5
	bl       Sub_02256578             ; 02253B14 970a00eb
	mov      r0, #0xb                 ; 02253B18 0b00a0e3
	bl       Sub_022559E0             ; 02253B1C af0700eb
	; func pointer
	ldr      r0, [pc, #0x10]          ; 02253B20 10009fe5
	bl       Thunk_02246874           ; 02253B24 52cbffeb
	add      sp, sp, #0x6c            ; 02253B28 6cd08de2
	pop      {r4, r5, pc}             ; 02253B2C 3080bde8
	.word    0x0226402C          ; 02253B30
	; func pointer -> Sub_02253E90
	.word    0x02253E90          ; 02253B34
	; func pointer -> Display_02253BE4
	.word    0x02253BE4          ; 02253B38


UiJbBgStep3_02253B3C::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/jbBgStep3.ncg.l" | "char/ybBgStep3.ncl.l" | "char/jb4Usb.nsc.l"
; arm at 0x02253B3C, 0xA8 bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02253B3C 08402de9
	; string "char/jbBgStep3.ncg.l"
	ldr      r0, [pc, #0x7c]          ; 02253B40 7c009fe5
	; func pointer
	ldr      r1, [pc, #0x7c]          ; 02253B44 7c109fe5
	bl       UiSub_02242C24           ; 02253B48 35bcffeb
	; string "char/ybBgStep3.ncl.l"
	ldr      r0, [pc, #0x78]          ; 02253B4C 78009fe5
	; func pointer
	ldr      r1, [pc, #0x78]          ; 02253B50 78109fe5
	bl       UiSub_02242C24           ; 02253B54 32bcffeb
	; string "char/jb4Usb.nsc.l"
	ldr      r0, [pc, #0x74]          ; 02253B58 74009fe5
	; func pointer
	ldr      r1, [pc, #0x74]          ; 02253B5C 74109fe5
	bl       UiSub_02242C24           ; 02253B60 2fbcffeb
	; HW: Engine B display regs
	ldr      r3, [pc, #0x70]          ; 02253B64 70309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x70]          ; 02253B68 70109fe5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 02253B6C b000d3e1
	sub      r2, r3, #0x1000          ; 02253B70 012a43e2
	bic      r0, r0, #3               ; 02253B74 0300c0e3
	orr      r0, r0, #3               ; 02253B78 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 02253B7C b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 02253B80 b200d3e1
	bic      r0, r0, #3               ; 02253B84 0300c0e3
	orr      r0, r0, #3               ; 02253B88 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 02253B8C b200c3e1
	ldrh     r0, [r2]                 ; 02253B90 b000d2e1
	bic      r0, r0, #3               ; 02253B94 0300c0e3
	orr      r0, r0, #3               ; 02253B98 030080e3
	strh     r0, [r2]                 ; 02253B9C b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 02253BA0 b000d1e1
	bic      r0, r0, #3               ; 02253BA4 0300c0e3
	orr      r0, r0, #3               ; 02253BA8 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 02253BAC b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 02253BB0 b200d1e1
	bic      r0, r0, #3               ; 02253BB4 0300c0e3
	orr      r0, r0, #3               ; 02253BB8 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 02253BBC b200c1e1
	pop      {r3, pc}                 ; 02253BC0 0880bde8
	; ptr to string "char/jbBgStep3.ncg.l"
	.word    0x02261290          ; 02253BC4
	.word    0x02002C80          ; 02253BC8
	; ptr to string "char/ybBgStep3.ncl.l"
	.word    0x022612A8          ; 02253BCC
	.word    0x02002440          ; 02253BD0
	; ptr to string "char/jb4Usb.nsc.l"
	.word    0x022612C0          ; 02253BD4
	.word    0x02002900          ; 02253BD8
	; HW: Engine B display regs
	.word    0x04001008          ; 02253BDC
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 02253BE0


Display_02253BE4::
; General logic (not yet identified)
; arm at 0x02253BE4, 0x3C bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02253BE4 38402de9
	mov      r5, #0                   ; 02253BE8 0050a0e3
	mov      r4, #0x15                ; 02253BEC 1540a0e3
	mov      r1, r5                   ; 02253BF0 0510a0e1
	mov      r2, r4                   ; 02253BF4 0420a0e1
	mov      r0, #2                   ; 02253BF8 0200a0e3
	mov      r3, #8                   ; 02253BFC 0830a0e3
	bl       Display_0225AFD8         ; 02253C00 f41c00eb
	mov      r0, r5                   ; 02253C04 0500a0e1
	mov      r1, r4                   ; 02253C08 0410a0e1
	bl       GxDispLayersOn           ; 02253C0C 971f00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02253C10 04009fe5
	bl       Thunk_02246874           ; 02253C14 16cbffeb
	pop      {r3, r4, r5, pc}         ; 02253C18 3880bde8
	; func pointer -> Sub_02253C20
	.word    0x02253C20          ; 02253C1C


Sub_02253C20::
; General logic (not yet identified)
; arm at 0x02253C20, 0x2C bytes
; calls: Sub_0225AFB4, Sub_02242CB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02253C20 08402de9
	mov      r0, #0                   ; 02253C24 0000a0e3
	bl       Sub_0225AFB4             ; 02253C28 e11c00eb
	cmp      r0, #0                   ; 02253C2C 000050e3
	popne    {r3, pc}                 ; 02253C30 0880bd18
	mov      r0, #2                   ; 02253C34 0200a0e3
	bl       Sub_02242CB4             ; 02253C38 1dbcffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02253C3C 04009fe5
	bl       Thunk_02246874           ; 02253C40 0bcbffeb
	pop      {r3, pc}                 ; 02253C44 0880bde8
	; func pointer -> Sub_02253C4C
	.word    0x02253C4C          ; 02253C48


Sub_02253C4C::
; General logic (not yet identified)
; arm at 0x02253C4C, 0x24 bytes
; calls: Sub_02242564, Sub_022425D4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02253C4C 08402de9
	bl       Sub_02242564             ; 02253C50 43baffeb
	cmn      r0, #2                   ; 02253C54 020070e3
	popeq    {r3, pc}                 ; 02253C58 0880bd08
	bl       Sub_022425D4             ; 02253C5C 5cbaffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02253C60 04009fe5
	bl       Thunk_02246874           ; 02253C64 02cbffeb
	pop      {r3, pc}                 ; 02253C68 0880bde8
	; func pointer -> Sub_02253C70
	.word    0x02253C70          ; 02253C6C


Sub_02253C70::
; General logic (not yet identified)
; arm at 0x02253C70, 0x14 bytes
; calls: Sub_02253C84, Thunk_02253CBC, Sub_02253CC0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02253C70 08402de9
	bl       Sub_02253C84             ; 02253C74 020000eb
	bl       Thunk_02253CBC           ; 02253C78 0f0000eb
	bl       Sub_02253CC0             ; 02253C7C 0f0000eb
	pop      {r3, pc}                 ; 02253C80 0880bde8


Sub_02253C84::
; General logic (not yet identified)
; arm at 0x02253C84, 0x38 bytes
; calls: Sub_0225C258, Sub_02242578, Sub_02253A84
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02253C84 08402de9
	mov      r0, #2                   ; 02253C88 0200a0e3
	bl       Sub_0225C258             ; 02253C8C 712100eb
	cmp      r0, #0                   ; 02253C90 000050e3
	beq      .loc_02253CA4            ; 02253C94 0200000a
	mov      r0, #0                   ; 02253C98 0000a0e3
	bl       Sub_02242578             ; 02253C9C 35baffeb
	pop      {r3, pc}                 ; 02253CA0 0880bde8
.loc_02253CA4:
	bl       Sub_02253A84             ; 02253CA4 76ffffeb
	cmp      r0, #0                   ; 02253CA8 000050e3
	popeq    {r3, pc}                 ; 02253CAC 0880bd08
	mov      r0, #0                   ; 02253CB0 0000a0e3
	bl       Sub_02242578             ; 02253CB4 2fbaffeb
	pop      {r3, pc}                 ; 02253CB8 0880bde8


Thunk_02253CBC::
; Thunk/veneer: forwards control to another routine
; arm at 0x02253CBC, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02253CBC 1eff2fe1


Sub_02253CC0::
; General logic (not yet identified)
; arm at 0x02253CC0, 0x48 bytes
; calls: Sub_02242564, Sub_02255A48, Sub_022559E0, Thunk_02246874
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02253CC0 10402de9
	ldr      r4, [pc, #0x34]          ; 02253CC4 34409fe5
	ldrb     r0, [r4]                 ; 02253CC8 0000d4e5
	cmp      r0, #0                   ; 02253CCC 000050e3
	popne    {r4, pc}                 ; 02253CD0 1080bd18
	bl       Sub_02242564             ; 02253CD4 22baffeb
	cmp      r0, #0                   ; 02253CD8 000050e3
	popne    {r4, pc}                 ; 02253CDC 1080bd18
	mov      r0, #2                   ; 02253CE0 0200a0e3
	strb     r0, [r4]                 ; 02253CE4 0000c4e5
	bl       Sub_02255A48             ; 02253CE8 560700eb
	mov      r0, #7                   ; 02253CEC 0700a0e3
	bl       Sub_022559E0             ; 02253CF0 3a0700eb
	; func pointer
	ldr      r0, [pc, #8]             ; 02253CF4 08009fe5
	bl       Thunk_02246874           ; 02253CF8 ddcaffeb
	pop      {r4, pc}                 ; 02253CFC 1080bde8
	.word    0x0226402C          ; 02253D00
	; func pointer -> Sub_02253D08
	.word    0x02253D08          ; 02253D04


Sub_02253D08::
; General logic (not yet identified)
; arm at 0x02253D08, 0x20 bytes
; calls: Sub_022425EC, Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02253D08 08402de9
	bl       Sub_022425EC             ; 02253D0C 36baffeb
	mov      r0, #8                   ; 02253D10 0800a0e3
	bl       Sub_0225B1C4             ; 02253D14 2a1d00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02253D18 04009fe5
	bl       Thunk_02246874           ; 02253D1C d4caffeb
	pop      {r3, pc}                 ; 02253D20 0880bde8
	; func pointer -> Display_02253D28
	.word    0x02253D28          ; 02253D24


Display_02253D28::
; General logic (not yet identified)
; arm at 0x02253D28, 0x70 bytes, class: display
; calls: Sub_0225AFB4, Sub_02242534, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02253D28 10402de9
	mov      r4, #1                   ; 02253D2C 0140a0e3
	mov      r0, r4                   ; 02253D30 0400a0e1
	bl       Sub_0225AFB4             ; 02253D34 9e1c00eb
	cmp      r0, #0                   ; 02253D38 000050e3
	popne    {r4, pc}                 ; 02253D3C 1080bd18
	bl       Sub_02242534             ; 02253D40 fbb9ffeb
	ldr      r0, [pc, #0x44]          ; 02253D44 44009fe5
	ldrb     r0, [r0]                 ; 02253D48 0000d0e5
	add      r0, r0, #0xfe            ; 02253D4C fe0080e2
	and      r0, r0, #0xff            ; 02253D50 ff0000e2
	cmp      r0, #1                   ; 02253D54 010050e3
	bhi      .loc_02253D70            ; 02253D58 0400008a
	mov      r1, r4                   ; 02253D5C 0410a0e1
	mov      r2, r4                   ; 02253D60 0420a0e1
	mov      r0, #3                   ; 02253D64 0300a0e3
	mov      r3, #8                   ; 02253D68 0830a0e3
	bl       Display_0225AFD8         ; 02253D6C 991c00eb
.loc_02253D70:
	mov      r0, #3                   ; 02253D70 0300a0e3
	mov      r1, #0                   ; 02253D74 0010a0e3
	mov      r2, #0x15                ; 02253D78 1520a0e3
	mov      r3, #8                   ; 02253D7C 0830a0e3
	bl       Display_0225AFD8         ; 02253D80 941c00eb
	; func pointer
	ldr      r0, [pc, #8]             ; 02253D84 08009fe5
	bl       Thunk_02246874           ; 02253D88 b9caffeb
	pop      {r4, pc}                 ; 02253D8C 1080bde8
	.word    0x0226402C          ; 02253D90
	; func pointer -> Sub_02253D98
	.word    0x02253D98          ; 02253D94


Sub_02253D98::
; General logic (not yet identified)
; arm at 0x02253D98, 0xF8 bytes
; calls: Sub_0225AFB4, Sub_022425A8, Sub_02256720, Sub_0224233C, Sub_0225B6DC, Sub_02242B88, GxDispLayersOff, Sub_02246884 ...
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02253D98 10402de9
	mov      r0, #0                   ; 02253D9C 0000a0e3
	bl       Sub_0225AFB4             ; 02253DA0 831c00eb
	cmp      r0, #0                   ; 02253DA4 000050e3
	popne    {r4, pc}                 ; 02253DA8 1080bd18
	ldr      r0, [pc, #0xcc]          ; 02253DAC cc009fe5
	ldrb     r0, [r0]                 ; 02253DB0 0000d0e5
	cmp      r0, #2                   ; 02253DB4 020050e3
	bne      .loc_02253DCC            ; 02253DB8 0300001a
	mov      r0, #1                   ; 02253DBC 0100a0e3
	bl       Sub_0225AFB4             ; 02253DC0 7b1c00eb
	cmp      r0, #0                   ; 02253DC4 000050e3
	popne    {r4, pc}                 ; 02253DC8 1080bd18
.loc_02253DCC:
	bl       Sub_022425A8             ; 02253DCC f5b9ffeb
	cmp      r0, #0                   ; 02253DD0 000050e3
	popeq    {r4, pc}                 ; 02253DD4 1080bd08
	bl       Sub_02256720             ; 02253DD8 500a00eb
	bl       Sub_0224233C             ; 02253DDC 56b9ffeb
	mov      r0, #0                   ; 02253DE0 0000a0e3
	bl       Sub_0225B6DC             ; 02253DE4 3c1e00eb
	ldr      r0, [pc, #0x90]          ; 02253DE8 90009fe5
	ldrb     r0, [r0]                 ; 02253DEC 0000d0e5
	add      r0, r0, #0xfe            ; 02253DF0 fe0080e2
	and      r0, r0, #0xff            ; 02253DF4 ff0000e2
	cmp      r0, #1                   ; 02253DF8 010050e3
	bhi      .loc_02253E10            ; 02253DFC 0300008a
	bl       Sub_02242B88             ; 02253E00 60bbffeb
	mov      r0, #1                   ; 02253E04 0100a0e3
	mov      r1, r0                   ; 02253E08 0010a0e1
	bl       GxDispLayersOff          ; 02253E0C 2c1f00eb
.loc_02253E10:
	mov      r4, #0                   ; 02253E10 0040a0e3
	mov      r0, r4                   ; 02253E14 0400a0e1
	mov      r1, #0x15                ; 02253E18 1510a0e3
	bl       GxDispLayersOff          ; 02253E1C 281f00eb
	ldr      r0, [pc, #0x58]          ; 02253E20 58009fe5
	ldrb     r0, [r0]                 ; 02253E24 0000d0e5
	cmp      r0, #2                   ; 02253E28 020050e3
	bne      .loc_02253E48            ; 02253E2C 0500001a
	mov      r0, #2                   ; 02253E30 0200a0e3
	mov      r1, #1                   ; 02253E34 0110a0e3
	bl       Sub_02246884             ; 02253E38 91caffeb
	; func pointer
	ldr      r0, [pc, #0x40]          ; 02253E3C 40009fe5
	bl       Thunk_02246874           ; 02253E40 8bcaffeb
	pop      {r4, pc}                 ; 02253E44 1080bde8
.loc_02253E48:
	cmp      r0, #3                   ; 02253E48 030050e3
	bne      .loc_02253E68            ; 02253E4C 0500001a
	mov      r0, #2                   ; 02253E50 0200a0e3
	mov      r1, #1                   ; 02253E54 0110a0e3
	bl       Sub_02246884             ; 02253E58 89caffeb
	; func pointer
	ldr      r0, [pc, #0x24]          ; 02253E5C 24009fe5
	bl       Thunk_02246874           ; 02253E60 83caffeb
	pop      {r4, pc}                 ; 02253E64 1080bde8
.loc_02253E68:
	mov      r0, r4                   ; 02253E68 0400a0e1
	mov      r1, r4                   ; 02253E6C 0410a0e1
	bl       Sub_02246884             ; 02253E70 83caffeb
	; func pointer
	ldr      r0, [pc, #0x10]          ; 02253E74 10009fe5
	bl       Thunk_02246874           ; 02253E78 7dcaffeb
	pop      {r4, pc}                 ; 02253E7C 1080bde8
	.word    0x0226402C          ; 02253E80
	; func pointer -> Sub_022516C4
	.word    0x022516C4          ; 02253E84
	; func pointer -> Sub_022536E0
	.word    0x022536E0          ; 02253E88
	; func pointer -> Display_022534BC
	.word    0x022534BC          ; 02253E8C


Sub_02253E90::
; General logic (not yet identified)
; arm at 0x02253E90, 0x108 bytes
; calls: Sub_02255A48, Sub_022559E0, Display_02256C3C, Sub_022425EC, Thunk_02246874, Sub_022567FC
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02253E90 18402de9
	sub      sp, sp, #4               ; 02253E94 04d04de2
	ldr      r1, [pc, #0xe8]          ; 02253E98 e8109fe5
	ldrb     r2, [r1]                 ; 02253E9C 0020d1e5
	cmp      r2, #0                   ; 02253EA0 000052e3
	addne    sp, sp, #4               ; 02253EA4 04d08d12
	popne    {r3, r4, pc}             ; 02253EA8 1880bd18
	cmp      r0, #3                   ; 02253EAC 030050e3
	addls    pc, pc, r0, lsl #2       ; 02253EB0 00f18f90
	b        .loc_02253F80            ; 02253EB4 310000ea
.loc_02253EB8:
	b        .loc_02253EC8            ; 02253EB8 020000ea
.loc_02253EBC:
	b        .loc_02253F0C            ; 02253EBC 120000ea
.loc_02253EC0:
	b        .loc_02253F28            ; 02253EC0 180000ea
.loc_02253EC4:
	b        .loc_02253F64            ; 02253EC4 260000ea
.loc_02253EC8:
	mov      r0, #3                   ; 02253EC8 0300a0e3
	strb     r0, [r1]                 ; 02253ECC 0000c1e5
	bl       Sub_02255A48             ; 02253ED0 dc0600eb
	mov      r0, #0x12                ; 02253ED4 1200a0e3
	bl       Sub_022559E0             ; 02253ED8 c00600eb
	mov      r1, #1                   ; 02253EDC 0110a0e3
	mov      r4, #0                   ; 02253EE0 0040a0e3
	mov      r2, r1                   ; 02253EE4 0120a0e1
	sub      r3, r1, #2               ; 02253EE8 023041e2
	mov      r0, #0x10                ; 02253EEC 1000a0e3
	str      r4, [sp]                 ; 02253EF0 00408de5
	bl       Display_02256C3C         ; 02253EF4 500b00eb
	bl       Sub_022425EC             ; 02253EF8 bbb9ffeb
	; func pointer
	ldr      r0, [pc, #0x88]          ; 02253EFC 88009fe5
	bl       Thunk_02246874           ; 02253F00 5bcaffeb
	add      sp, sp, #4               ; 02253F04 04d08de2
	pop      {r3, r4, pc}             ; 02253F08 1880bde8
.loc_02253F0C:
	mov      r0, #1                   ; 02253F0C 0100a0e3
	strb     r0, [r1]                 ; 02253F10 0000c1e5
	bl       Sub_02255A48             ; 02253F14 cb0600eb
	; func pointer
	ldr      r0, [pc, #0x70]          ; 02253F18 70009fe5
	bl       Thunk_02246874           ; 02253F1C 54caffeb
	add      sp, sp, #4               ; 02253F20 04d08de2
	pop      {r3, r4, pc}             ; 02253F24 1880bde8
.loc_02253F28:
	bl       Sub_02255A48             ; 02253F28 c60600eb
	mov      r4, #0                   ; 02253F2C 0040a0e3
	mov      r0, r4                   ; 02253F30 0400a0e1
	bl       Sub_022567FC             ; 02253F34 300a00eb
	mov      r2, #1                   ; 02253F38 0120a0e3
	mov      r1, r4                   ; 02253F3C 0410a0e1
	sub      r3, r2, #2               ; 02253F40 023042e2
	mov      r0, #0x11                ; 02253F44 1100a0e3
	str      r4, [sp]                 ; 02253F48 00408de5
	bl       Display_02256C3C         ; 02253F4C 3a0b00eb
	bl       Sub_022425EC             ; 02253F50 a5b9ffeb
	; func pointer
	ldr      r0, [pc, #0x38]          ; 02253F54 38009fe5
	bl       Thunk_02246874           ; 02253F58 45caffeb
	add      sp, sp, #4               ; 02253F5C 04d08de2
	pop      {r3, r4, pc}             ; 02253F60 1880bde8
.loc_02253F64:
	mov      r0, #2                   ; 02253F64 0200a0e3
	strb     r0, [r1]                 ; 02253F68 0000c1e5
	bl       Sub_02255A48             ; 02253F6C b50600eb
	mov      r0, #9                   ; 02253F70 0900a0e3
	bl       Sub_022559E0             ; 02253F74 990600eb
	; func pointer
	ldr      r0, [pc, #0x10]          ; 02253F78 10009fe5
	bl       Thunk_02246874           ; 02253F7C 3ccaffeb
.loc_02253F80:
	add      sp, sp, #4               ; 02253F80 04d08de2
	pop      {r3, r4, pc}             ; 02253F84 1880bde8
	.word    0x0226402C          ; 02253F88
	; func pointer -> Sub_02253F98
	.word    0x02253F98          ; 02253F8C
	; func pointer -> Sub_02253D08
	.word    0x02253D08          ; 02253F90
	; func pointer -> Sub_02253FE4
	.word    0x02253FE4          ; 02253F94


Sub_02253F98::
; General logic (not yet identified)
; arm at 0x02253F98, 0x2C bytes
; calls: Sub_02256F9C, Sub_022559E0, Sub_02256F58, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02253F98 08402de9
	bl       Sub_02256F9C             ; 02253F9C fe0b00eb
	cmp      r0, #0                   ; 02253FA0 000050e3
	popne    {r3, pc}                 ; 02253FA4 0880bd18
	mov      r0, #6                   ; 02253FA8 0600a0e3
	bl       Sub_022559E0             ; 02253FAC 8b0600eb
	bl       Sub_02256F58             ; 02253FB0 e80b00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02253FB4 04009fe5
	bl       Thunk_02246874           ; 02253FB8 2dcaffeb
	pop      {r3, pc}                 ; 02253FBC 0880bde8
	; func pointer -> Sub_02253FC4
	.word    0x02253FC4          ; 02253FC0


Sub_02253FC4::
; General logic (not yet identified)
; arm at 0x02253FC4, 0x20 bytes
; calls: Sub_02256FB0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02253FC4 08402de9
	bl       Sub_02256FB0             ; 02253FC8 f80b00eb
	cmp      r0, #0                   ; 02253FCC 000050e3
	popne    {r3, pc}                 ; 02253FD0 0880bd18
	; func pointer
	ldr      r0, [pc, #4]             ; 02253FD4 04009fe5
	bl       Thunk_02246874           ; 02253FD8 25caffeb
	pop      {r3, pc}                 ; 02253FDC 0880bde8
	; func pointer -> Sub_02253D08
	.word    0x02253D08          ; 02253FE0


Sub_02253FE4::
; General logic (not yet identified)
; arm at 0x02253FE4, 0x54 bytes
; calls: Sub_02256F9C, Sub_022559E0, Sub_02256F58, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02253FE4 08402de9
	bl       Sub_02256F9C             ; 02253FE8 eb0b00eb
	cmp      r0, #0                   ; 02253FEC 000050e3
	beq      .loc_0225400C            ; 02253FF0 0500000a
	cmp      r0, #1                   ; 02253FF4 010050e3
	popne    {r3, pc}                 ; 02253FF8 0880bd18
	ldr      r1, [pc, #0x2c]          ; 02253FFC 2c109fe5
	mov      r2, #3                   ; 02254000 0320a0e3
	mov      r0, #6                   ; 02254004 0600a0e3
	b        .loc_02254018            ; 02254008 020000ea
.loc_0225400C:
	ldr      r1, [pc, #0x1c]          ; 0225400C 1c109fe5
	mov      r2, #1                   ; 02254010 0120a0e3
	mov      r0, #7                   ; 02254014 0700a0e3
.loc_02254018:
	strb     r2, [r1]                 ; 02254018 0020c1e5
	bl       Sub_022559E0             ; 0225401C 6f0600eb
	bl       Sub_02256F58             ; 02254020 cc0b00eb
	; func pointer
	ldr      r0, [pc, #8]             ; 02254024 08009fe5
	bl       Thunk_02246874           ; 02254028 11caffeb
	pop      {r3, pc}                 ; 0225402C 0880bde8
	.word    0x0226402C          ; 02254030
	; func pointer -> Sub_02254038
	.word    0x02254038          ; 02254034


Sub_02254038::
; General logic (not yet identified)
; arm at 0x02254038, 0x64 bytes
; calls: Sub_02256FB0, Thunk_02246874, Sub_022559E0, Sub_022425D4, Sub_022567FC
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02254038 10402de9
	bl       Sub_02256FB0             ; 0225403C db0b00eb
	cmp      r0, #0                   ; 02254040 000050e3
	popne    {r4, pc}                 ; 02254044 1080bd18
	ldr      r4, [pc, #0x3c]          ; 02254048 3c409fe5
	ldrb     r0, [r4]                 ; 0225404C 0000d4e5
	cmp      r0, #1                   ; 02254050 010050e3
	bne      .loc_02254064            ; 02254054 0200001a
	; func pointer
	ldr      r0, [pc, #0x30]          ; 02254058 30009fe5
	bl       Thunk_02246874           ; 0225405C 04caffeb
	pop      {r4, pc}                 ; 02254060 1080bde8
.loc_02254064:
	mov      r0, #0xb                 ; 02254064 0b00a0e3
	bl       Sub_022559E0             ; 02254068 5c0600eb
	bl       Sub_022425D4             ; 0225406C 58b9ffeb
	mov      r1, #0                   ; 02254070 0010a0e3
	; func pointer
	ldr      r0, [pc, #0x18]          ; 02254074 18009fe5
	strb     r1, [r4]                 ; 02254078 0010c4e5
	bl       Sub_022567FC             ; 0225407C de0900eb
	; func pointer
	ldr      r0, [pc, #0x10]          ; 02254080 10009fe5
	bl       Thunk_02246874           ; 02254084 fac9ffeb
	pop      {r4, pc}                 ; 02254088 1080bde8
	.word    0x0226402C          ; 0225408C
	; func pointer -> Sub_02253D08
	.word    0x02253D08          ; 02254090
	; func pointer -> Sub_02253E90
	.word    0x02253E90          ; 02254094
	; func pointer -> Sub_02253C70
	.word    0x02253C70          ; 02254098


UiSub_0225409C::
; General logic (not yet identified)
; arm at 0x0225409C, 0x5C bytes
; calls: Sub_0225BE48, Sub_0225D0B4
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225409C 38402de9
	mov      r5, r0                   ; 022540A0 0050a0e1
	ldr      r0, [pc, #0x40]          ; 022540A4 40009fe5
	mov      r1, #4                   ; 022540A8 0410a0e3
	bl       Sub_0225BE48             ; 022540AC 651f00eb
	mov      r3, r0                   ; 022540B0 0030a0e1
	ldr      r4, [pc, #0x34]          ; 022540B4 34409fe5
	mov      r0, r5                   ; 022540B8 0500a0e1
	add      r1, r3, #4               ; 022540BC 041083e2
	mov      r2, #0x600               ; 022540C0 062ca0e3
	str      r3, [r4]                 ; 022540C4 003084e5
	bl       Memcpy_02007F3C          ; 022540C8 9bcff6eb
	; func pointer
	ldr      r1, [pc, #0x20]          ; 022540CC 20109fe5
	mov      r0, #1                   ; 022540D0 0100a0e3
	mov      r2, #0                   ; 022540D4 0020a0e3
	mov      r3, #0x78                ; 022540D8 7830a0e3
	bl       Sub_0225D0B4             ; 022540DC f42300eb
	ldr      r1, [r4]                 ; 022540E0 001094e5
	str      r0, [r1]                 ; 022540E4 000081e5
	pop      {r3, r4, r5, pc}         ; 022540E8 3880bde8
	.word    0x00000608          ; 022540EC
	.word    0x02264030          ; 022540F0
	; func pointer -> Sub_02254194
	.word    0x02254194          ; 022540F4


Sub_022540F8::
; General logic (not yet identified)
; arm at 0x022540F8, 0x2C bytes
; calls: Thunk_0225D178, Sub_0225BE6C
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 022540F8 08402de9
	ldr      r1, [pc, #0x18]          ; 022540FC 18109fe5
	mov      r0, #1                   ; 02254100 0100a0e3
	ldr      r1, [r1]                 ; 02254104 001091e5
	ldr      r1, [r1]                 ; 02254108 001091e5
	bl       Thunk_0225D178           ; 0225410C 192400eb
	ldr      r0, [pc, #8]             ; 02254110 08009fe5
	bl       Sub_0225BE6C             ; 02254114 541f00eb
	pop      {r3, pc}                 ; 02254118 0880bde8
	.word    0x02264030          ; 0225411C
	.word    0x02264030          ; 02254120


Sub_02254124::
; Leaf function (calls nothing)
; arm at 0x02254124, 0x18 bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 02254124 0c009fe5
	mov      r1, #1                   ; 02254128 0110a0e3
	ldr      r0, [r0]                 ; 0225412C 000090e5
	strb     r1, [r0, #0x604]         ; 02254130 0416c0e5
	bx       lr                       ; 02254134 1eff2fe1
	.word    0x02264030          ; 02254138


Memcpy_0225413C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225413C, 0x58 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0225413C f0412de9
	ldr      ip, [pc, #0x48]          ; 02254140 48c09fe5
	mov      r7, r3                   ; 02254144 0370a0e1
	ldr      r3, [ip]                 ; 02254148 00309ce5
	mov      r8, r0                   ; 0225414C 0080a0e1
	add      r0, r3, #4               ; 02254150 040083e2
	add      r4, r0, r1, lsl #1       ; 02254154 814080e0
	mov      r5, #0                   ; 02254158 0050a0e3
	cmp      r7, #0                   ; 0225415C 000057e3
	pople    {r4, r5, r6, r7, r8, pc} ; 02254160 f081bdd8
	lsl      r6, r2, #1               ; 02254164 8260a0e1
.loc_02254168:
	mov      r0, r8                   ; 02254168 0800a0e1
	mov      r1, r4                   ; 0225416C 0410a0e1
	mov      r2, r6                   ; 02254170 0620a0e1
	bl       Memcpy_02007EA8          ; 02254174 4bcff6eb
	add      r5, r5, #1               ; 02254178 015085e2
	cmp      r5, r7                   ; 0225417C 070055e1
	add      r8, r8, #0x40            ; 02254180 408088e2
	add      r4, r4, #0x40            ; 02254184 404084e2
	blt      .loc_02254168            ; 02254188 f6ffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 0225418C f081bde8
	.word    0x02264030          ; 02254190


Sub_02254194::
; Leaf function (calls nothing)
; arm at 0x02254194, 0x50 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02254194 70402de9
	ldr      r4, [pc, #0x40]          ; 02254198 40409fe5
	ldr      r2, [r4]                 ; 0225419C 002094e5
	ldrb     r0, [r2, #0x604]         ; 022541A0 0406d2e5
	cmp      r0, #0                   ; 022541A4 000050e3
	popeq    {r4, r5, r6, pc}         ; 022541A8 7080bd08
	mov      r6, #0x600               ; 022541AC 066ca0e3
	mov      r1, r6                   ; 022541B0 0610a0e1
	add      r0, r2, #4               ; 022541B4 040082e2
	bl       CacheMpu_02006154        ; 022541B8 e5c7f6eb
	ldr      r0, [r4]                 ; 022541BC 000094e5
	mov      r5, #0                   ; 022541C0 0050a0e3
	mov      r1, r5                   ; 022541C4 0510a0e1
	mov      r2, r6                   ; 022541C8 0620a0e1
	add      r0, r0, #4               ; 022541CC 040080e2
	bl       Display_02002900         ; 022541D0 cab9f6eb
	ldr      r0, [r4]                 ; 022541D4 000094e5
	strb     r5, [r0, #0x604]         ; 022541D8 0456c0e5
	pop      {r4, r5, r6, pc}         ; 022541DC 7080bde8
	.word    0x02264030          ; 022541E0


Sub_022541E4::
; General logic (not yet identified)
; arm at 0x022541E4, 0x3C bytes
; calls: Sub_0225D0B4
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 022541E4 08402de9
	ldr      ip, [pc, #0x28]          ; 022541E8 28c09fe5
	add      r3, r0, r1, lsl #5       ; 022541EC 813280e0
	lsl      r0, r2, #5               ; 022541F0 8202a0e1
	; func pointer
	ldr      r1, [pc, #0x20]          ; 022541F4 20109fe5
	str      r3, [ip, #4]             ; 022541F8 04308ce5
	add      lr, r0, #0x5000000       ; 022541FC 05e480e2
	mov      r0, #1                   ; 02254200 0100a0e3
	mov      r2, #0                   ; 02254204 0020a0e3
	mov      r3, #0x78                ; 02254208 7830a0e3
	str      lr, [ip, #8]             ; 0225420C 08e08ce5
	bl       Sub_0225D0B4             ; 02254210 a72300eb
	pop      {r3, pc}                 ; 02254214 0880bde8
	.word    0x02264030          ; 02254218
	; func pointer -> Sub_02254220
	.word    0x02254220          ; 0225421C


Sub_02254220::
; General logic (not yet identified)
; arm at 0x02254220, 0x2C bytes
; calls: Sub_0225D158
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02254220 10402de9
	ldr      r1, [pc, #0x1c]          ; 02254224 1c109fe5
	mov      r4, r0                   ; 02254228 0040a0e1
	mov      r2, #0x20                ; 0225422C 2020a0e3
	ldmib    r1, {r0, r1}             ; 02254230 030091e9
	bl       Memcpy_02007EA8          ; 02254234 1bcff6eb
	mov      r1, r4                   ; 02254238 0410a0e1
	mov      r0, #1                   ; 0225423C 0100a0e3
	bl       Sub_0225D158             ; 02254240 c42300eb
	pop      {r4, pc}                 ; 02254244 1080bde8
	.word    0x02264030          ; 02254248


Sub_0225424C::
; Leaf function (calls nothing)
; arm at 0x0225424C, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x18]          ; 0225424C 18209fe5
	; func pointer
	ldr      r1, [pc, #0x18]          ; 02254250 18109fe5
	str      r0, [r2, #4]             ; 02254254 040082e5
	; func pointer
	ldr      ip, [pc, #0x14]          ; 02254258 14c09fe5
	mov      r0, #1                   ; 0225425C 0100a0e3
	mov      r2, #0                   ; 02254260 0020a0e3
	mov      r3, #0x78                ; 02254264 7830a0e3
	bx       ip                       ; 02254268 1cff2fe1
	.word    0x02264030          ; 0225426C
	; func pointer -> GfxMem_02254278
	.word    0x02254278          ; 02254270
	; func pointer -> Sub_0225D0B4
	.word    0x0225D0B4          ; 02254274


GfxMem_02254278::
; Accesses hardware: Palette RAM
; arm at 0x02254278, 0x30 bytes, class: gfx_mem
; calls: Sub_0225D158
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02254278 10402de9
	ldr      r1, [pc, #0x20]          ; 0225427C 20109fe5
	mov      r4, r0                   ; 02254280 0040a0e1
	ldr      r0, [r1, #4]             ; 02254284 040091e5
	; HW: Palette RAM
	mov      r1, #0x5000000           ; 02254288 0514a0e3
	mov      r2, #0x200               ; 0225428C 022ca0e3
	bl       Memcpy_02007EA8          ; 02254290 04cff6eb
	mov      r1, r4                   ; 02254294 0410a0e1
	mov      r0, #1                   ; 02254298 0100a0e3
	bl       Sub_0225D158             ; 0225429C ad2300eb
	pop      {r4, pc}                 ; 022542A0 1080bde8
	.word    0x02264030          ; 022542A4

