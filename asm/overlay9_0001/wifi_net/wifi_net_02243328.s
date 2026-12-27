; wifi_net/wifi_net_02243328.s  0x02243328-0x0224D718  (wifi_net)
; Nintendo WiFi / networking library code (identified by HTTP/UDP/DWC strings). Categories are heuristic.

	.text


Sub_02243328::
; References strings: ":;59"
; Uses multiply instructions
; Contains a loop
; arm at 0x02243328, 0x34C bytes
; calls: Sub_0225BE48, Sub_0225AD9C, Sub_0225ADC8, Memcpy_0225AA28, Memcpy_0225AC24, GfxMem_0225B384, Sub_0225B890, Sub_0225A850 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02243328 f84f2de9
	sub      sp, sp, #0x20            ; 0224332C 20d04de2
	add      r4, sp, #0x18            ; 02243330 18408de2
	mov      r5, #0                   ; 02243334 0050a0e3
	strh     r5, [r4, #4]             ; 02243338 b450c4e1
	mov      r3, #0x11                ; 0224333C 1130a0e3
	strh     r5, [r4, #6]             ; 02243340 b650c4e1
	mov      r2, #0x12                ; 02243344 1220a0e3
	mov      r0, #0x128               ; 02243348 4a0fa0e3
	mov      r1, #4                   ; 0224334C 0410a0e3
	strh     r5, [r4]                 ; 02243350 b050c4e1
	strh     r5, [r4, #2]             ; 02243354 b250c4e1
	strh     r3, [sp, #0x1c]          ; 02243358 bc31cde1
	strh     r2, [sp, #0x1e]          ; 0224335C be21cde1
	bl       Sub_0225BE48             ; 02243360 b86200eb
	ldr      r8, [pc, #0x2f0]         ; 02243364 f0829fe5
	mov      r1, #0xff                ; 02243368 ff10a0e3
	str      r0, [r8]                 ; 0224336C 000088e5
	strb     r1, [r0, #0x11c]         ; 02243370 1c11c0e5
	ldr      r0, [r8]                 ; 02243374 000098e5
	mov      r1, #1                   ; 02243378 0110a0e3
	strb     r5, [r0, #0x121]         ; 0224337C 2151c0e5
	ldr      r0, [r8]                 ; 02243380 000098e5
	ldr      r7, [pc, #0x2d4]         ; 02243384 d4729fe5
	strb     r1, [r0, #0x123]         ; 02243388 2311c0e5
	ldr      r0, [r8]                 ; 0224338C 000098e5
	mov      r6, r5                   ; 02243390 0560a0e1
	strb     r1, [r0, #0x124]         ; 02243394 2411c0e5
	mov      r4, #0x34                ; 02243398 3440a0e3
.loc_0224339C:
	mov      r0, r6                   ; 0224339C 0600a0e1
	mov      r1, r4                   ; 022433A0 0410a0e1
	bl       Sub_0225AD9C             ; 022433A4 7c5e00eb
	ldr      r1, [r8]                 ; 022433A8 001098e5
	add      r1, r1, r5, lsl #2       ; 022433AC 051181e0
	str      r0, [r1, #0x30]          ; 022433B0 300081e5
	ldr      r0, [r8]                 ; 022433B4 000098e5
	add      r0, r0, r5, lsl #2       ; 022433B8 050180e0
	ldr      r1, [r0, #0x30]          ; 022433BC 301090e5
	ldr      r0, [r1]                 ; 022433C0 000091e5
	and      r0, r0, r7               ; 022433C4 070000e0
	orr      r0, r0, #0x200           ; 022433C8 020c80e3
	str      r0, [r1]                 ; 022433CC 000081e5
	ldr      r0, [r8]                 ; 022433D0 000098e5
	add      r0, r0, r5, lsl #2       ; 022433D4 050180e0
	ldr      r1, [r0, #0x30]          ; 022433D8 301090e5
	add      r5, r5, #1               ; 022433DC 015085e2
	ldrh     r0, [r1, #4]             ; 022433E0 b400d1e1
	cmp      r5, #0x2f                ; 022433E4 2f0055e3
	bic      r0, r0, #0xc00           ; 022433E8 030bc0e3
	orr      r0, r0, #0xc00           ; 022433EC 030b80e3
	strh     r0, [r1, #4]             ; 022433F0 b400c1e1
	blt      .loc_0224339C            ; 022433F4 e8ffffba
	; string ":;59"
	ldr      r4, [pc, #0x264]         ; 022433F8 64429fe5
	ldr      r7, [pc, #0x258]         ; 022433FC 58729fe5
	ldr      r5, [pc, #0x258]         ; 02243400 58529fe5
	mov      sb, #0                   ; 02243404 0090a0e3
.loc_02243408:
	ldrb     r1, [r4, r6]             ; 02243408 0610d4e7
	mov      r0, sb                   ; 0224340C 0900a0e1
	bl       Sub_0225AD9C             ; 02243410 615e00eb
	ldr      r1, [r7]                 ; 02243414 001097e5
	add      r1, r1, r6, lsl #2       ; 02243418 061181e0
	str      r0, [r1, #0xec]          ; 0224341C ec0081e5
	ldr      r0, [r7]                 ; 02243420 000097e5
	add      r0, r0, r6, lsl #2       ; 02243424 060180e0
	ldr      r1, [r0, #0xec]          ; 02243428 ec1090e5
	ldr      r0, [r1]                 ; 0224342C 000091e5
	and      r0, r0, r5               ; 02243430 050000e0
	orr      r0, r0, #0x200           ; 02243434 020c80e3
	str      r0, [r1]                 ; 02243438 000081e5
	ldr      r0, [r7]                 ; 0224343C 000097e5
	add      r0, r0, r6, lsl #2       ; 02243440 060180e0
	ldr      r1, [r0, #0xec]          ; 02243444 ec1090e5
	add      r6, r6, #1               ; 02243448 016086e2
	ldrh     r0, [r1, #4]             ; 0224344C b400d1e1
	cmp      r6, #4                   ; 02243450 040056e3
	bic      r0, r0, #0xc00           ; 02243454 030bc0e3
	orr      r0, r0, #0xc00           ; 02243458 030b80e3
	strh     r0, [r1, #4]             ; 0224345C b400c1e1
	blt      .loc_02243408            ; 02243460 e8ffffba
	; ptr 0x0225FAB8
	ldr      r8, [pc, #0x1fc]         ; 02243464 fc819fe5
	ldr      r4, [pc, #0x1ec]         ; 02243468 ec419fe5
	mov      sl, #0                   ; 0224346C 00a0a0e3
	mov      r7, #1                   ; 02243470 0170a0e3
	mvn      r6, #0                   ; 02243474 0060e0e3
	mov      r5, #0x200               ; 02243478 025ca0e3
	mov      fp, #3                   ; 0224347C 03b0a0e3
.loc_02243480:
	ldrb     r1, [r8, sb]             ; 02243480 0910d8e7
	mov      r0, sl                   ; 02243484 0a00a0e1
	mov      r2, r7                   ; 02243488 0720a0e1
	bl       Sub_0225ADC8             ; 0224348C 4d5e00eb
	ldr      r2, [r4]                 ; 02243490 002094e5
	mov      r1, r6                   ; 02243494 0610a0e1
	add      r2, r2, sb, lsl #2       ; 02243498 092182e0
	str      r0, [r2, #0xfc]          ; 0224349C fc0082e5
	ldr      r0, [r4]                 ; 022434A0 000094e5
	mov      r2, r5                   ; 022434A4 0520a0e1
	add      r0, r0, sb, lsl #2       ; 022434A8 090180e0
	ldr      r0, [r0, #0xfc]          ; 022434AC fc0090e5
	mov      r3, sl                   ; 022434B0 0a30a0e1
	bl       Memcpy_0225AA28          ; 022434B4 5b5d00eb
	ldr      r0, [r4]                 ; 022434B8 000094e5
	mov      r1, r6                   ; 022434BC 0610a0e1
	add      r0, r0, sb, lsl #2       ; 022434C0 090180e0
	ldr      r0, [r0, #0xfc]          ; 022434C4 fc0090e5
	mov      r2, fp                   ; 022434C8 0b20a0e1
	bl       Memcpy_0225AC24          ; 022434CC d45d00eb
	add      sb, sb, #1               ; 022434D0 019089e2
	cmp      sb, #2                   ; 022434D4 020059e3
	blt      .loc_02243480            ; 022434D8 e8ffffba
	ldr      r4, [pc, #0x178]         ; 022434DC 78419fe5
	strh     sl, [sp, #0x12]          ; 022434E0 b2a1cde1
.loc_022434E4:
	; ptr 0x02260884
	ldr      r6, [pc, #0x180]         ; 022434E4 80619fe5
	mov      sb, #0                   ; 022434E8 0090a0e3
	mov      fp, #2                   ; 022434EC 02b0a0e3
.loc_022434F0:
	add      r0, sp, #0x14            ; 022434F0 14008de2
	str      r0, [sp]                 ; 022434F4 00008de5
	mov      r0, #0                   ; 022434F8 0000a0e3
	mov      r1, #0x1c                ; 022434FC 1c10a0e3
	mov      r2, #2                   ; 02243500 0220a0e3
	mov      r3, r0                   ; 02243504 0030a0e1
	str      r0, [sp, #4]             ; 02243508 04008de5
	bl       GfxMem_0225B384          ; 0224350C 9c5f00eb
	mov      r1, #0                   ; 02243510 0010a0e3
	strh     r1, [sp, #0x18]          ; 02243514 b811cde1
	ldr      r1, [r4]                 ; 02243518 001094e5
	lsl      r2, sb, #2               ; 0224351C 0921a0e1
	add      r1, r1, sl, lsl #4       ; 02243520 0a1281e0
	str      r0, [r1, sb, lsl #2]     ; 02243524 090181e7
	mov      r0, #0xc                 ; 02243528 0c00a0e3
	mul      r7, sb, r0               ; 0224352C 990007e0
	mov      r8, #0                   ; 02243530 0080a0e3
	add      r5, r2, sl, lsl #4       ; 02243534 0a5282e0
.loc_02243538:
	ldr      r1, [r6, sl, lsl #2]     ; 02243538 0a1196e7
	lsl      r0, r7, #1               ; 0224353C 8700a0e1
	ldrh     r2, [r1, r0]             ; 02243540 b02091e1
	ldrh     r0, [sp, #0x1e]          ; 02243544 be01dde1
	ldrh     r1, [sp, #0x18]          ; 02243548 b811dde1
	strh     r2, [sp, #0x10]          ; 0224354C b021cde1
	stm      sp, {r0, fp}             ; 02243550 01088de8
	mov      r0, #0x480               ; 02243554 120da0e3
	str      r0, [sp, #8]             ; 02243558 08008de5
	add      r0, sp, #0x10            ; 0224355C 10008de2
	str      r0, [sp, #0xc]           ; 02243560 0c008de5
	ldr      r0, [r4]                 ; 02243564 000094e5
	ldrh     r2, [sp, #0x1a]          ; 02243568 ba21dde1
	ldrh     r3, [sp, #0x1c]          ; 0224356C bc31dde1
	ldr      r0, [r0, r5]             ; 02243570 050090e7
	bl       Sub_0225B890             ; 02243574 c56000eb
	ldrh     r0, [sp, #0x18]          ; 02243578 b801dde1
	add      r8, r8, #1               ; 0224357C 018088e2
	cmp      r8, #0xc                 ; 02243580 0c0058e3
	add      r0, r0, #0x12            ; 02243584 120080e2
	add      r7, r7, #1               ; 02243588 017087e2
	strh     r0, [sp, #0x18]          ; 0224358C b801cde1
	blt      .loc_02243538            ; 02243590 e8ffffba
	cmp      sl, #0                   ; 02243594 00005ae3
	bne      .loc_022435B8            ; 02243598 0600001a
	ldr      r1, [sp, #0x14]          ; 0224359C 14109de5
	mov      r0, #0                   ; 022435A0 0000a0e3
	mov      r2, #1                   ; 022435A4 0120a0e3
	bl       Sub_0225A850             ; 022435A8 a85c00eb
	ldr      r1, [r4]                 ; 022435AC 001094e5
	add      r1, r1, sb, lsl #2       ; 022435B0 091181e0
	str      r0, [r1, #0x104]         ; 022435B4 040181e5
.loc_022435B8:
	add      sb, sb, #1               ; 022435B8 019089e2
	cmp      sb, #4                   ; 022435BC 040059e3
	blt      .loc_022434F0            ; 022435C0 caffffba
	add      sl, sl, #1               ; 022435C4 01a08ae2
	cmp      sl, #3                   ; 022435C8 03005ae3
	ldr      r6, [pc, #0x88]          ; 022435CC 88609fe5
	mov      r5, #0                   ; 022435D0 0050a0e3
	blt      .loc_022434E4            ; 022435D4 c2ffffba
	mov      r4, #1                   ; 022435D8 0140a0e3
	mov      r0, r5                   ; 022435DC 0500a0e1
	mov      r2, r4                   ; 022435E0 0420a0e1
	mov      r1, #0x40                ; 022435E4 4010a0e3
	bl       Sub_0225ADC8             ; 022435E8 f65d00eb
	ldr      r1, [r6]                 ; 022435EC 001096e5
	sub      r4, r4, #2               ; 022435F0 024044e2
	str      r0, [r1, #0x114]         ; 022435F4 140181e5
	ldr      r0, [r6]                 ; 022435F8 000096e5
	mov      r1, r4                   ; 022435FC 0410a0e1
	ldr      r0, [r0, #0x114]         ; 02243600 140190e5
	mov      r3, r5                   ; 02243604 0530a0e1
	mov      r2, #0x200               ; 02243608 022ca0e3
	bl       Memcpy_0225AA28          ; 0224360C 055d00eb
	ldr      r0, [r6]                 ; 02243610 000096e5
	mov      r1, r4                   ; 02243614 0410a0e1
	ldr      r0, [r0, #0x114]         ; 02243618 140190e5
	mov      r2, #2                   ; 0224361C 0220a0e3
	bl       Memcpy_0225AC24          ; 02243620 7f5d00eb
	; func pointer
	ldr      r1, [pc, #0x44]          ; 02243624 44109fe5
	mov      r0, r5                   ; 02243628 0500a0e1
	mov      r2, r5                   ; 0224362C 0520a0e1
	mov      r3, #0x78                ; 02243630 7830a0e3
	bl       Sub_0225D0B4             ; 02243634 9e6600eb
	ldr      r3, [r6]                 ; 02243638 003096e5
	mov      r1, r5                   ; 0224363C 0510a0e1
	str      r0, [r3, #0x118]         ; 02243640 180183e5
	ldr      r0, [r6]                 ; 02243644 000096e5
	mov      r2, #0xc0                ; 02243648 c020a0e3
	ldrb     r0, [r0, #0x11d]         ; 0224364C 1d01d0e5
	bl       Sub_02244294             ; 02243650 0f0300eb
	add      sp, sp, #0x20            ; 02243654 20d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02243658 f88fbde8
	.word    0x02263F5C          ; 0224365C
	.word    0xC1FFFCFF          ; 02243660
	; ptr to string ":;59"
	.word    0x0225FABD          ; 02243664
	.word    0x0225FAB8          ; 02243668
	.word    0x02260884          ; 0224366C
	; func pointer -> Sub_022436FC
	.word    0x022436FC          ; 02243670


Sub_02243674::
; General logic (not yet identified)
; arm at 0x02243674, 0x30 bytes
; calls: Sub_0225A994, Thunk_0225D150
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02243674 10402de9
	ldr      r4, [pc, #0x1c]          ; 02243678 1c409fe5
	ldr      r0, [r4]                 ; 0224367C 000094e5
	ldr      r0, [r0, #0x114]         ; 02243680 140190e5
	bl       Sub_0225A994             ; 02243684 c25c00eb
	ldr      r0, [r4]                 ; 02243688 000094e5
	; func pointer
	ldr      r1, [pc, #0xc]           ; 0224368C 0c109fe5
	ldr      r0, [r0, #0x118]         ; 02243690 180190e5
	bl       Thunk_0225D150           ; 02243694 ad6600eb
	pop      {r4, pc}                 ; 02243698 1080bde8
	.word    0x02263F5C          ; 0224369C
	; func pointer -> Sub_02244B28
	.word    0x02244B28          ; 022436A0


Sub_022436A4::
; Leaf function (calls nothing)
; arm at 0x022436A4, 0x14 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 022436A4 08009fe5
	ldr      r0, [r0]                 ; 022436A8 000090e5
	ldrb     r0, [r0, #0x11c]         ; 022436AC 1c01d0e5
	bx       lr                       ; 022436B0 1eff2fe1
	.word    0x02263F5C          ; 022436B4


Sub_022436B8::
; Leaf function (calls nothing)
; arm at 0x022436B8, 0x14 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 022436B8 08109fe5
	ldr      r1, [r1]                 ; 022436BC 001091e5
	strb     r0, [r1, #0x123]         ; 022436C0 2301c1e5
	bx       lr                       ; 022436C4 1eff2fe1
	.word    0x02263F5C          ; 022436C8


Sub_022436CC::
; Leaf function (calls nothing)
; arm at 0x022436CC, 0x14 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 022436CC 08109fe5
	ldr      r1, [r1]                 ; 022436D0 001091e5
	strb     r0, [r1, #0x124]         ; 022436D4 2401c1e5
	bx       lr                       ; 022436D8 1eff2fe1
	.word    0x02263F5C          ; 022436DC


Sub_022436E0::
; Leaf function (calls nothing)
; arm at 0x022436E0, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 022436E0 10009fe5
	ldr      r0, [r0]                 ; 022436E4 000090e5
	cmp      r0, #0                   ; 022436E8 000050e3
	movne    r0, #1                   ; 022436EC 0100a013
	moveq    r0, #0                   ; 022436F0 0000a003
	bx       lr                       ; 022436F4 1eff2fe1
	.word    0x02263F5C          ; 022436F8


Sub_022436FC::
; General logic (not yet identified)
; arm at 0x022436FC, 0x78 bytes
; calls: Sub_02244294, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022436FC 38402de9
	sub      sp, sp, #8               ; 02243700 08d04de2
	ldr      r4, [pc, #0x60]          ; 02243704 60409fe5
	mov      r5, r0                   ; 02243708 0050a0e1
	ldr      r1, [r4]                 ; 0224370C 001094e5
	ldr      r0, [r1, #0x30]          ; 02243710 300091e5
	ldr      r0, [r0]                 ; 02243714 000090e5
	and      r0, r0, #0xff            ; 02243718 ff0000e2
	sub      r2, r0, #0xc             ; 0224371C 0c2040e2
	ldrb     r0, [r1, #0x11d]         ; 02243720 1d01d1e5
	cmp      r2, #0x51                ; 02243724 510052e3
	mov      r1, #0                   ; 02243728 0010a0e3
	ble      .loc_0224373C            ; 0224372C 020000da
	bl       Sub_02244294             ; 02243730 d70200eb
	add      sp, sp, #8               ; 02243734 08d08de2
	pop      {r3, r4, r5, pc}         ; 02243738 3880bde8
.loc_0224373C:
	mov      r2, #0x51                ; 0224373C 5120a0e3
	bl       Sub_02244294             ; 02243740 d30200eb
	ldr      r0, [r4]                 ; 02243744 000094e5
	mov      r1, #1                   ; 02243748 0110a0e3
	ldrb     r0, [r0, #0x11d]         ; 0224374C 1d01d0e5
	mov      r2, #0xc0                ; 02243750 c020a0e3
	bl       Sub_02244294             ; 02243754 ce0200eb
	; func pointer
	ldr      r1, [pc, #0x10]          ; 02243758 10109fe5
	mov      r0, r5                   ; 0224375C 0500a0e1
	bl       Thunk_0225D150           ; 02243760 7a6600eb
	add      sp, sp, #8               ; 02243764 08d08de2
	pop      {r3, r4, r5, pc}         ; 02243768 3880bde8
	.word    0x02263F5C          ; 0224376C
	; func pointer -> Sub_02243774
	.word    0x02243774          ; 02243770


Sub_02243774::
; General logic (not yet identified)
; arm at 0x02243774, 0x78 bytes
; calls: Sub_02244294, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02243774 38402de9
	sub      sp, sp, #8               ; 02243778 08d04de2
	ldr      r4, [pc, #0x60]          ; 0224377C 60409fe5
	mov      r5, r0                   ; 02243780 0050a0e1
	ldr      r1, [r4]                 ; 02243784 001094e5
	ldr      r0, [r1, #0x60]          ; 02243788 600091e5
	ldr      r0, [r0]                 ; 0224378C 000090e5
	and      r0, r0, #0xff            ; 02243790 ff0000e2
	sub      r2, r0, #0xc             ; 02243794 0c2040e2
	ldrb     r0, [r1, #0x11d]         ; 02243798 1d01d1e5
	cmp      r2, #0x67                ; 0224379C 670052e3
	mov      r1, #1                   ; 022437A0 0110a0e3
	ble      .loc_022437B4            ; 022437A4 020000da
	bl       Sub_02244294             ; 022437A8 b90200eb
	add      sp, sp, #8               ; 022437AC 08d08de2
	pop      {r3, r4, r5, pc}         ; 022437B0 3880bde8
.loc_022437B4:
	mov      r2, #0x67                ; 022437B4 6720a0e3
	bl       Sub_02244294             ; 022437B8 b50200eb
	ldr      r0, [r4]                 ; 022437BC 000094e5
	mov      r1, #2                   ; 022437C0 0210a0e3
	ldrb     r0, [r0, #0x11d]         ; 022437C4 1d01d0e5
	mov      r2, #0xc0                ; 022437C8 c020a0e3
	bl       Sub_02244294             ; 022437CC b00200eb
	; func pointer
	ldr      r1, [pc, #0x10]          ; 022437D0 10109fe5
	mov      r0, r5                   ; 022437D4 0500a0e1
	bl       Thunk_0225D150           ; 022437D8 5c6600eb
	add      sp, sp, #8               ; 022437DC 08d08de2
	pop      {r3, r4, r5, pc}         ; 022437E0 3880bde8
	.word    0x02263F5C          ; 022437E4
	; func pointer -> Sub_022437EC
	.word    0x022437EC          ; 022437E8


Sub_022437EC::
; General logic (not yet identified)
; arm at 0x022437EC, 0x78 bytes
; calls: Sub_02244294, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022437EC 38402de9
	sub      sp, sp, #8               ; 022437F0 08d04de2
	ldr      r4, [pc, #0x60]          ; 022437F4 60409fe5
	mov      r5, r0                   ; 022437F8 0050a0e1
	ldr      r1, [r4]                 ; 022437FC 001094e5
	ldr      r0, [r1, #0x90]          ; 02243800 900091e5
	ldr      r0, [r0]                 ; 02243804 000090e5
	and      r0, r0, #0xff            ; 02243808 ff0000e2
	sub      r2, r0, #0xc             ; 0224380C 0c2040e2
	ldrb     r0, [r1, #0x11d]         ; 02243810 1d01d1e5
	cmp      r2, #0x7d                ; 02243814 7d0052e3
	mov      r1, #2                   ; 02243818 0210a0e3
	ble      .loc_0224382C            ; 0224381C 020000da
	bl       Sub_02244294             ; 02243820 9b0200eb
	add      sp, sp, #8               ; 02243824 08d08de2
	pop      {r3, r4, r5, pc}         ; 02243828 3880bde8
.loc_0224382C:
	mov      r2, #0x7d                ; 0224382C 7d20a0e3
	bl       Sub_02244294             ; 02243830 970200eb
	ldr      r0, [r4]                 ; 02243834 000094e5
	mov      r1, #3                   ; 02243838 0310a0e3
	ldrb     r0, [r0, #0x11d]         ; 0224383C 1d01d0e5
	mov      r2, #0xc0                ; 02243840 c020a0e3
	bl       Sub_02244294             ; 02243844 920200eb
	; func pointer
	ldr      r1, [pc, #0x10]          ; 02243848 10109fe5
	mov      r0, r5                   ; 0224384C 0500a0e1
	bl       Thunk_0225D150           ; 02243850 3e6600eb
	add      sp, sp, #8               ; 02243854 08d08de2
	pop      {r3, r4, r5, pc}         ; 02243858 3880bde8
	.word    0x02263F5C          ; 0224385C
	; func pointer -> Sub_02243864
	.word    0x02243864          ; 02243860


Sub_02243864::
; General logic (not yet identified)
; arm at 0x02243864, 0x78 bytes
; calls: Sub_02244294, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02243864 38402de9
	sub      sp, sp, #8               ; 02243868 08d04de2
	ldr      r4, [pc, #0x60]          ; 0224386C 60409fe5
	mov      r5, r0                   ; 02243870 0050a0e1
	ldr      r1, [r4]                 ; 02243874 001094e5
	ldr      r0, [r1, #0xc0]          ; 02243878 c00091e5
	ldr      r0, [r0]                 ; 0224387C 000090e5
	and      r0, r0, #0xff            ; 02243880 ff0000e2
	sub      r2, r0, #0xc             ; 02243884 0c2040e2
	ldrb     r0, [r1, #0x11d]         ; 02243888 1d01d1e5
	cmp      r2, #0x93                ; 0224388C 930052e3
	mov      r1, #3                   ; 02243890 0310a0e3
	ble      .loc_022438A4            ; 02243894 020000da
	bl       Sub_02244294             ; 02243898 7d0200eb
	add      sp, sp, #8               ; 0224389C 08d08de2
	pop      {r3, r4, r5, pc}         ; 022438A0 3880bde8
.loc_022438A4:
	mov      r2, #0x93                ; 022438A4 9320a0e3
	bl       Sub_02244294             ; 022438A8 790200eb
	ldr      r0, [r4]                 ; 022438AC 000094e5
	mov      r1, #4                   ; 022438B0 0410a0e3
	ldrb     r0, [r0, #0x11d]         ; 022438B4 1d01d0e5
	mov      r2, #0xc0                ; 022438B8 c020a0e3
	bl       Sub_02244294             ; 022438BC 740200eb
	; func pointer
	ldr      r1, [pc, #0x10]          ; 022438C0 10109fe5
	mov      r0, r5                   ; 022438C4 0500a0e1
	bl       Thunk_0225D150           ; 022438C8 206600eb
	add      sp, sp, #8               ; 022438CC 08d08de2
	pop      {r3, r4, r5, pc}         ; 022438D0 3880bde8
	.word    0x02263F5C          ; 022438D4
	; func pointer -> Sub_022438DC
	.word    0x022438DC          ; 022438D8


Sub_022438DC::
; General logic (not yet identified)
; arm at 0x022438DC, 0x7C bytes
; calls: Sub_0225AC84, Sub_02244294, Sub_02244670, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022438DC 38402de9
	sub      sp, sp, #8               ; 022438E0 08d04de2
	ldr      r4, [pc, #0x64]          ; 022438E4 64409fe5
	mov      r5, r0                   ; 022438E8 0050a0e1
	ldr      r0, [r4]                 ; 022438EC 000094e5
	add      r2, sp, #4               ; 022438F0 04208de2
	ldr      r0, [r0, #0xfc]          ; 022438F4 fc0090e5
	add      r3, sp, #0               ; 022438F8 00308de2
	mov      r1, #0                   ; 022438FC 0010a0e3
	bl       Sub_0225AC84             ; 02243900 df5c00eb
	ldr      r0, [sp]                 ; 02243904 00009de5
	mov      r1, #4                   ; 02243908 0410a0e3
	sub      r2, r0, #0xc             ; 0224390C 0c2040e2
	ldr      r0, [r4]                 ; 02243910 000094e5
	str      r2, [sp]                 ; 02243914 00208de5
	cmp      r2, #0xaa                ; 02243918 aa0052e3
	ldrb     r0, [r0, #0x11d]         ; 0224391C 1d01d0e5
	ble      .loc_02243930            ; 02243920 020000da
	bl       Sub_02244294             ; 02243924 5a0200eb
	add      sp, sp, #8               ; 02243928 08d08de2
	pop      {r3, r4, r5, pc}         ; 0224392C 3880bde8
.loc_02243930:
	mov      r2, #0xaa                ; 02243930 aa20a0e3
	bl       Sub_02244294             ; 02243934 560200eb
	bl       Sub_02244670             ; 02243938 4c0300eb
	; func pointer
	ldr      r1, [pc, #0x10]          ; 0224393C 10109fe5
	mov      r0, r5                   ; 02243940 0500a0e1
	bl       Thunk_0225D150           ; 02243944 016600eb
	add      sp, sp, #8               ; 02243948 08d08de2
	pop      {r3, r4, r5, pc}         ; 0224394C 3880bde8
	.word    0x02263F5C          ; 02243950
	; func pointer -> Sub_02243958
	.word    0x02243958          ; 02243954


Sub_02243958::
; General logic (not yet identified)
; arm at 0x02243958, 0x18 bytes
; calls: Sub_02243970, Sub_02243B28, Sub_02243E34, Sub_02244068
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02243958 08402de9
	bl       Sub_02243970             ; 0224395C 030000eb
	bl       Sub_02243B28             ; 02243960 700000eb
	bl       Sub_02243E34             ; 02243964 320100eb
	bl       Sub_02244068             ; 02243968 be0100eb
	pop      {r3, pc}                 ; 0224396C 0880bde8


Sub_02243970::
; Contains a loop
; arm at 0x02243970, 0x1B8 bytes
; calls: Sub_0225C3A0, Sub_0225BA40, Sub_022559E0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02243970 f0412de9
	sub      sp, sp, #8               ; 02243974 08d04de2
	; ptr 0x02260498
	ldr      r0, [pc, #0x184]         ; 02243978 84019fe5
	ldr      r5, [pc, #0x184]         ; 0224397C 84519fe5
	bl       Sub_0225C3A0             ; 02243980 866200eb
	cmp      r0, #0                   ; 02243984 000050e3
	addeq    sp, sp, #8               ; 02243988 08d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 0224398C f081bd08
	ldr      r0, [r5]                 ; 02243990 000095e5
	mvn      r1, #0                   ; 02243994 0010e0e3
	; ptr 0x0225FB14
	ldr      r8, [pc, #0x16c]         ; 02243998 6c819fe5
	; ptr 0x0225FACA
	ldr      r7, [pc, #0x16c]         ; 0224399C 6c719fe5
	strb     r1, [r0, #0x11e]         ; 022439A0 1e11c0e5
	mov      r4, #0                   ; 022439A4 0040a0e3
	add      r6, sp, #0               ; 022439A8 00608de2
.loc_022439AC:
	mov      r1, r7                   ; 022439AC 0710a0e1
	mov      r2, r6                   ; 022439B0 0620a0e1
	add      r0, r8, r4, lsl #2       ; 022439B4 040188e0
	bl       Sub_0225BA40             ; 022439B8 206000eb
	mov      r0, r6                   ; 022439BC 0600a0e1
	bl       Sub_0225C3A0             ; 022439C0 766200eb
	cmp      r0, #0                   ; 022439C4 000050e3
	beq      .loc_02243A04            ; 022439C8 0d00000a
	ldr      r0, [r5]                 ; 022439CC 000095e5
	ldrb     r0, [r0, #0x124]         ; 022439D0 2401d0e5
	cmp      r0, #0                   ; 022439D4 000050e3
	bne      .loc_022439EC            ; 022439D8 0300001a
	mov      r0, #9                   ; 022439DC 0900a0e3
	bl       Sub_022559E0             ; 022439E0 fe4700eb
	add      sp, sp, #8               ; 022439E4 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 022439E8 f081bde8
.loc_022439EC:
	mov      r0, #0                   ; 022439EC 0000a0e3
	bl       Sub_022559E0             ; 022439F0 fa4700eb
	ldr      r0, [r5]                 ; 022439F4 000095e5
	add      sp, sp, #8               ; 022439F8 08d08de2
	strb     r4, [r0, #0x11e]         ; 022439FC 1e41c0e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02243A00 f081bde8
.loc_02243A04:
	add      r4, r4, #1               ; 02243A04 014084e2
	cmp      r4, #0x2f                ; 02243A08 2f0054e3
	blt      .loc_022439AC            ; 02243A0C e6ffffba
	; ptr 0x0225FADC
	ldr      r8, [pc, #0xfc]          ; 02243A10 fc809fe5
	; ptr 0x0225FAEC
	ldr      r7, [pc, #0xfc]          ; 02243A14 fc709fe5
	mov      r4, #0                   ; 02243A18 0040a0e3
	add      r6, sp, #0               ; 02243A1C 00608de2
.loc_02243A20:
	mov      r2, r6                   ; 02243A20 0620a0e1
	add      r0, r8, r4, lsl #2       ; 02243A24 040188e0
	add      r1, r7, r4, lsl #2       ; 02243A28 041187e0
	bl       Sub_0225BA40             ; 02243A2C 036000eb
	mov      r0, r6                   ; 02243A30 0600a0e1
	bl       Sub_0225C3A0             ; 02243A34 596200eb
	cmp      r0, #0                   ; 02243A38 000050e3
	beq      .loc_02243A98            ; 02243A3C 1500000a
	cmp      r4, #3                   ; 02243A40 030054e3
	ldreq    r0, [r5]                 ; 02243A44 00009505
	ldrbeq   r0, [r0, #0x123]         ; 02243A48 2301d005
	cmpeq    r0, #0                   ; 02243A4C 00005003
	beq      .loc_02243A68            ; 02243A50 0400000a
	cmp      r4, #2                   ; 02243A54 020054e3
	ldreq    r0, [r5]                 ; 02243A58 00009505
	ldrbeq   r0, [r0, #0x124]         ; 02243A5C 2401d005
	cmpeq    r0, #0                   ; 02243A60 00005003
	bne      .loc_02243A78            ; 02243A64 0300001a
.loc_02243A68:
	mov      r0, #9                   ; 02243A68 0900a0e3
	bl       Sub_022559E0             ; 02243A6C db4700eb
	add      sp, sp, #8               ; 02243A70 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02243A74 f081bde8
.loc_02243A78:
	; ptr 0x02260890
	ldr      r0, [pc, #0x9c]          ; 02243A78 9c009fe5
	ldr      r0, [r0, r4, lsl #2]     ; 02243A7C 040190e7
	bl       Sub_022559E0             ; 02243A80 d64700eb
	ldr      r0, [r5]                 ; 02243A84 000095e5
	add      r1, r4, #0x2f            ; 02243A88 2f1084e2
	strb     r1, [r0, #0x11e]         ; 02243A8C 1e11c0e5
	add      sp, sp, #8               ; 02243A90 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02243A94 f081bde8
.loc_02243A98:
	add      r4, r4, #1               ; 02243A98 014084e2
	cmp      r4, #4                   ; 02243A9C 040054e3
	blt      .loc_02243A20            ; 02243AA0 deffffba
	; ptr 0x0225FAD4
	ldr      r7, [pc, #0x74]          ; 02243AA4 74709fe5
	; ptr 0x0225FAC6
	ldr      r6, [pc, #0x74]          ; 02243AA8 74609fe5
	mov      r8, #0                   ; 02243AAC 0080a0e3
	add      r4, sp, #0               ; 02243AB0 00408de2
.loc_02243AB4:
	mov      r1, r6                   ; 02243AB4 0610a0e1
	mov      r2, r4                   ; 02243AB8 0420a0e1
	add      r0, r7, r8, lsl #2       ; 02243ABC 080187e0
	bl       Sub_0225BA40             ; 02243AC0 de5f00eb
	mov      r0, r4                   ; 02243AC4 0400a0e1
	bl       Sub_0225C3A0             ; 02243AC8 346200eb
	cmp      r0, #0                   ; 02243ACC 000050e3
	beq      .loc_02243AF0            ; 02243AD0 0600000a
	mov      r0, #0                   ; 02243AD4 0000a0e3
	bl       Sub_022559E0             ; 02243AD8 c04700eb
	ldr      r0, [r5]                 ; 02243ADC 000095e5
	add      r1, r8, #0x33            ; 02243AE0 331088e2
	strb     r1, [r0, #0x11e]         ; 02243AE4 1e11c0e5
	add      sp, sp, #8               ; 02243AE8 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02243AEC f081bde8
.loc_02243AF0:
	add      r8, r8, #1               ; 02243AF0 018088e2
	cmp      r8, #2                   ; 02243AF4 020058e3
	blt      .loc_02243AB4            ; 02243AF8 edffffba
	add      sp, sp, #8               ; 02243AFC 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02243B00 f081bde8
	.word    0x02260498          ; 02243B04
	.word    0x02263F5C          ; 02243B08
	.word    0x0225FB14          ; 02243B0C
	.word    0x0225FACA          ; 02243B10
	.word    0x0225FADC          ; 02243B14
	.word    0x0225FAEC          ; 02243B18
	.word    0x02260890          ; 02243B1C
	.word    0x0225FAD4          ; 02243B20
	.word    0x0225FAC6          ; 02243B24


Sub_02243B28::
; Contains a loop
; arm at 0x02243B28, 0x2AC bytes
; calls: Sub_0225C4B0, Sub_0225BA40, Sub_02244524, Sub_02244670, Sub_02243DD4, Sub_02243E04
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02243B28 f0412de9
	sub      sp, sp, #8               ; 02243B2C 08d04de2
	ldr      r1, [pc, #0x268]         ; 02243B30 68129fe5
	; ptr 0x02260498
	ldr      r0, [pc, #0x268]         ; 02243B34 68029fe5
	ldr      r1, [r1]                 ; 02243B38 001091e5
	mov      r5, #0                   ; 02243B3C 0050a0e3
	strb     r5, [r1, #0x11c]         ; 02243B40 1c51c1e5
	bl       Sub_0225C4B0             ; 02243B44 596200eb
	cmp      r0, #0                   ; 02243B48 000050e3
	addeq    sp, sp, #8               ; 02243B4C 08d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 02243B50 f081bd08
	ldr      r4, [pc, #0x244]         ; 02243B54 44429fe5
	; ptr 0x0225FB14
	ldr      r8, [pc, #0x248]         ; 02243B58 48829fe5
	; ptr 0x0225FACA
	ldr      r7, [pc, #0x248]         ; 02243B5C 48729fe5
	add      r6, sp, #0               ; 02243B60 00608de2
.loc_02243B64:
	mov      r1, r7                   ; 02243B64 0710a0e1
	mov      r2, r6                   ; 02243B68 0620a0e1
	add      r0, r8, r5, lsl #2       ; 02243B6C 050188e0
	bl       Sub_0225BA40             ; 02243B70 b25f00eb
	mov      r0, r6                   ; 02243B74 0600a0e1
	bl       Sub_0225C4B0             ; 02243B78 4c6200eb
	cmp      r0, #0                   ; 02243B7C 000050e3
	beq      .loc_02243BDC            ; 02243B80 1500000a
	ldr      r2, [r4]                 ; 02243B84 002094e5
	add      r0, r2, #0x100           ; 02243B88 010c82e2
	ldrsb    r0, [r0, #0x1e]          ; 02243B8C de01d0e1
	cmp      r0, r5                   ; 02243B90 050050e1
	addne    sp, sp, #8               ; 02243B94 08d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 02243B98 f081bd18
	ldrb     r1, [r2, #0x11d]         ; 02243B9C 1d11d2e5
	; ptr 0x02260878
	ldr      r0, [pc, #0x208]         ; 02243BA0 08029fe5
	ldr      r0, [r0, r1, lsl #2]     ; 02243BA4 010190e7
	ldrb     r0, [r0, r5]             ; 02243BA8 0500d0e7
	strb     r0, [r2, #0x11c]         ; 02243BAC 1c01c2e5
	ldr      r0, [r4]                 ; 02243BB0 000094e5
	ldrb     r0, [r0, #0x11d]         ; 02243BB4 1d01d0e5
	cmp      r0, #1                   ; 02243BB8 010050e3
	bne      .loc_02243BC8            ; 02243BBC 0100001a
	mov      r0, #0                   ; 02243BC0 0000a0e3
	bl       Sub_02244524             ; 02243BC4 560200eb
.loc_02243BC8:
	ldr      r0, [r4]                 ; 02243BC8 000094e5
	strb     r5, [r0, #0x121]         ; 02243BCC 2151c0e5
	bl       Sub_02244670             ; 02243BD0 a60200eb
	add      sp, sp, #8               ; 02243BD4 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02243BD8 f081bde8
.loc_02243BDC:
	add      r5, r5, #1               ; 02243BDC 015085e2
	cmp      r5, #0x2f                ; 02243BE0 2f0055e3
	blt      .loc_02243B64            ; 02243BE4 deffffba
	; ptr 0x0225FADC
	ldr      r8, [pc, #0x1c4]         ; 02243BE8 c4819fe5
	; ptr 0x0225FAEC
	ldr      r7, [pc, #0x1c4]         ; 02243BEC c4719fe5
	mov      r5, #2                   ; 02243BF0 0250a0e3
	add      r6, sp, #0               ; 02243BF4 00608de2
.loc_02243BF8:
	mov      r2, r6                   ; 02243BF8 0620a0e1
	add      r0, r8, r5, lsl #2       ; 02243BFC 050188e0
	add      r1, r7, r5, lsl #2       ; 02243C00 051187e0
	bl       Sub_0225BA40             ; 02243C04 8d5f00eb
	mov      r0, r6                   ; 02243C08 0600a0e1
	bl       Sub_0225C4B0             ; 02243C0C 276200eb
	cmp      r0, #0                   ; 02243C10 000050e3
	beq      .loc_02243C70            ; 02243C14 1500000a
	ldr      r2, [r4]                 ; 02243C18 002094e5
	add      r1, r5, #0x2f            ; 02243C1C 2f1085e2
	add      r0, r2, #0x100           ; 02243C20 010c82e2
	ldrsb    r0, [r0, #0x1e]          ; 02243C24 de01d0e1
	cmp      r0, r1                   ; 02243C28 010050e1
	addne    sp, sp, #8               ; 02243C2C 08d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 02243C30 f081bd18
	; ptr 0x0225FACE
	ldr      r0, [pc, #0x180]         ; 02243C34 80019fe5
	ldrb     r0, [r0, r5]             ; 02243C38 0500d0e7
	strb     r0, [r2, #0x11c]         ; 02243C3C 1c01c2e5
	ldr      r0, [r4]                 ; 02243C40 000094e5
	ldrb     r0, [r0, #0x11d]         ; 02243C44 1d01d0e5
	cmp      r0, #1                   ; 02243C48 010050e3
	bne      .loc_02243C58            ; 02243C4C 0100001a
	mov      r0, #0                   ; 02243C50 0000a0e3
	bl       Sub_02244524             ; 02243C54 320200eb
.loc_02243C58:
	ldr      r0, [r4]                 ; 02243C58 000094e5
	add      r1, r5, #0x2f            ; 02243C5C 2f1085e2
	strb     r1, [r0, #0x121]         ; 02243C60 2111c0e5
	bl       Sub_02244670             ; 02243C64 810200eb
	add      sp, sp, #8               ; 02243C68 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02243C6C f081bde8
.loc_02243C70:
	add      r5, r5, #1               ; 02243C70 015085e2
	cmp      r5, #4                   ; 02243C74 040055e3
	blt      .loc_02243BF8            ; 02243C78 deffffba
	; ptr 0x0225FAD4
	ldr      r8, [pc, #0x13c]         ; 02243C7C 3c819fe5
	; ptr 0x0225FAC6
	ldr      r7, [pc, #0x13c]         ; 02243C80 3c719fe5
	mov      r5, #0                   ; 02243C84 0050a0e3
	add      r6, sp, #0               ; 02243C88 00608de2
.loc_02243C8C:
	mov      r1, r7                   ; 02243C8C 0710a0e1
	mov      r2, r6                   ; 02243C90 0620a0e1
	add      r0, r8, r5, lsl #2       ; 02243C94 050188e0
	bl       Sub_0225BA40             ; 02243C98 685f00eb
	mov      r0, r6                   ; 02243C9C 0600a0e1
	bl       Sub_0225C4B0             ; 02243CA0 026200eb
	cmp      r0, #0                   ; 02243CA4 000050e3
	beq      .loc_02243CE8            ; 02243CA8 0e00000a
	ldr      r2, [r4]                 ; 02243CAC 002094e5
	add      r1, r5, #0x33            ; 02243CB0 331085e2
	add      r0, r2, #0x100           ; 02243CB4 010c82e2
	ldrsb    r0, [r0, #0x1e]          ; 02243CB8 de01d0e1
	cmp      r0, r1                   ; 02243CBC 010050e1
	addne    sp, sp, #8               ; 02243CC0 08d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 02243CC4 f081bd18
	; ptr 0x0225FABA
	ldr      r0, [pc, #0xf8]          ; 02243CC8 f8009fe5
	ldrb     r0, [r0, r5]             ; 02243CCC 0500d0e7
	strb     r0, [r2, #0x11c]         ; 02243CD0 1c01c2e5
	ldr      r0, [r4]                 ; 02243CD4 000094e5
	strb     r1, [r0, #0x121]         ; 02243CD8 2111c0e5
	bl       Sub_02244670             ; 02243CDC 630200eb
	add      sp, sp, #8               ; 02243CE0 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02243CE4 f081bde8
.loc_02243CE8:
	add      r5, r5, #1               ; 02243CE8 015085e2
	cmp      r5, #2                   ; 02243CEC 020055e3
	blt      .loc_02243C8C            ; 02243CF0 e5ffffba
	; ptr 0x0225FADC
	ldr      r0, [pc, #0xb8]          ; 02243CF4 b8009fe5
	; ptr 0x0225FAEC
	ldr      r1, [pc, #0xb8]          ; 02243CF8 b8109fe5
	mov      r2, r6                   ; 02243CFC 0620a0e1
	bl       Sub_0225BA40             ; 02243D00 4e5f00eb
	mov      r0, r6                   ; 02243D04 0600a0e1
	bl       Sub_0225C4B0             ; 02243D08 e86100eb
	cmp      r0, #0                   ; 02243D0C 000050e3
	beq      .loc_02243D48            ; 02243D10 0c00000a
	ldr      r0, [r4]                 ; 02243D14 000094e5
	add      r0, r0, #0x100           ; 02243D18 010c80e2
	ldrsb    r0, [r0, #0x1e]          ; 02243D1C de01d0e1
	cmp      r0, #0x2f                ; 02243D20 2f0050e3
	addne    sp, sp, #8               ; 02243D24 08d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 02243D28 f081bd18
	bl       Sub_02243DD4             ; 02243D2C 280000eb
	ldr      r0, [r4]                 ; 02243D30 000094e5
	mov      r1, #0x2f                ; 02243D34 2f10a0e3
	strb     r1, [r0, #0x121]         ; 02243D38 2111c0e5
	bl       Sub_02244670             ; 02243D3C 4b0200eb
	add      sp, sp, #8               ; 02243D40 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02243D44 f081bde8
.loc_02243D48:
	; ptr 0x0225FAE0
	ldr      r0, [pc, #0x7c]          ; 02243D48 7c009fe5
	; ptr 0x0225FAF0
	ldr      r1, [pc, #0x7c]          ; 02243D4C 7c109fe5
	mov      r2, r6                   ; 02243D50 0620a0e1
	bl       Sub_0225BA40             ; 02243D54 395f00eb
	mov      r0, r6                   ; 02243D58 0600a0e1
	bl       Sub_0225C4B0             ; 02243D5C d36100eb
	cmp      r0, #0                   ; 02243D60 000050e3
	addeq    sp, sp, #8               ; 02243D64 08d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 02243D68 f081bd08
	ldr      r0, [r4]                 ; 02243D6C 000094e5
	add      r0, r0, #0x100           ; 02243D70 010c80e2
	ldrsb    r0, [r0, #0x1e]          ; 02243D74 de01d0e1
	cmp      r0, #0x30                ; 02243D78 300050e3
	addne    sp, sp, #8               ; 02243D7C 08d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 02243D80 f081bd18
	bl       Sub_02243E04             ; 02243D84 1e0000eb
	ldr      r0, [r4]                 ; 02243D88 000094e5
	mov      r1, #0x30                ; 02243D8C 3010a0e3
	strb     r1, [r0, #0x121]         ; 02243D90 2111c0e5
	bl       Sub_02244670             ; 02243D94 350200eb
	add      sp, sp, #8               ; 02243D98 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02243D9C f081bde8
	.word    0x02263F5C          ; 02243DA0
	.word    0x02260498          ; 02243DA4
	.word    0x0225FB14          ; 02243DA8
	.word    0x0225FACA          ; 02243DAC
	.word    0x02260878          ; 02243DB0
	.word    0x0225FADC          ; 02243DB4
	.word    0x0225FAEC          ; 02243DB8
	.word    0x0225FACE          ; 02243DBC
	.word    0x0225FAD4          ; 02243DC0
	.word    0x0225FAC6          ; 02243DC4
	.word    0x0225FABA          ; 02243DC8
	.word    0x0225FAE0          ; 02243DCC
	.word    0x0225FAF0          ; 02243DD0


Sub_02243DD4::
; General logic (not yet identified)
; arm at 0x02243DD4, 0x30 bytes
; calls: Sub_02244524, Sub_022559E0
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02243DD4 08402de9
	ldr      r0, [pc, #0x20]          ; 02243DD8 20009fe5
	ldr      r0, [r0]                 ; 02243DDC 000090e5
	ldrb     r0, [r0, #0x11d]         ; 02243DE0 1d01d0e5
	cmp      r0, #2                   ; 02243DE4 020050e3
	moveq    r0, #0                   ; 02243DE8 0000a003
	movne    r0, #2                   ; 02243DEC 0200a013
	bl       Sub_02244524             ; 02243DF0 cb0100eb
	mov      r0, #1                   ; 02243DF4 0100a0e3
	bl       Sub_022559E0             ; 02243DF8 f84600eb
	pop      {r3, pc}                 ; 02243DFC 0880bde8
	.word    0x02263F5C          ; 02243E00


Sub_02243E04::
; General logic (not yet identified)
; arm at 0x02243E04, 0x30 bytes
; calls: Sub_02244524, Sub_022559E0
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02243E04 08402de9
	ldr      r0, [pc, #0x20]          ; 02243E08 20009fe5
	ldr      r0, [r0]                 ; 02243E0C 000090e5
	ldrb     r0, [r0, #0x11d]         ; 02243E10 1d01d0e5
	cmp      r0, #1                   ; 02243E14 010050e3
	movne    r0, #1                   ; 02243E18 0100a013
	moveq    r0, #0                   ; 02243E1C 0000a003
	bl       Sub_02244524             ; 02243E20 bf0100eb
	mov      r0, #1                   ; 02243E24 0100a0e3
	bl       Sub_022559E0             ; 02243E28 ec4600eb
	pop      {r3, pc}                 ; 02243E2C 0880bde8
	.word    0x02263F5C          ; 02243E30


Sub_02243E34::
; Contains a loop
; arm at 0x02243E34, 0x1E8 bytes
; calls: Sub_0225C318, Sub_0225BA40, Sub_0224401C, Sub_022559E0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02243E34 f8402de9
	sub      sp, sp, #8               ; 02243E38 08d04de2
	; ptr 0x02260498
	ldr      r0, [pc, #0x1b8]         ; 02243E3C b8019fe5
	bl       Sub_0225C318             ; 02243E40 346100eb
	cmp      r0, #0                   ; 02243E44 000050e3
	beq      .loc_02243FDC            ; 02243E48 6300000a
	; ptr 0x0225FB14
	ldr      r7, [pc, #0x1ac]         ; 02243E4C ac719fe5
	; ptr 0x0225FACA
	ldr      r6, [pc, #0x1ac]         ; 02243E50 ac619fe5
	mov      r4, #0                   ; 02243E54 0040a0e3
	add      r5, sp, #0               ; 02243E58 00508de2
.loc_02243E5C:
	mov      r1, r6                   ; 02243E5C 0610a0e1
	mov      r2, r5                   ; 02243E60 0520a0e1
	add      r0, r7, r4, lsl #2       ; 02243E64 040187e0
	bl       Sub_0225BA40             ; 02243E68 f45e00eb
	mov      r0, r5                   ; 02243E6C 0500a0e1
	bl       Sub_0225C318             ; 02243E70 286100eb
	cmp      r0, #0                   ; 02243E74 000050e3
	beq      .loc_02243E9C            ; 02243E78 0700000a
	ldr      r0, [pc, #0x184]         ; 02243E7C 84019fe5
	ldr      r0, [r0]                 ; 02243E80 000090e5
	add      r0, r0, #0x100           ; 02243E84 010c80e2
	ldrsb    r0, [r0, #0x1e]          ; 02243E88 de01d0e1
	cmp      r0, r4                   ; 02243E8C 040050e1
	bne      .loc_02243FDC            ; 02243E90 5100001a
	mov      r0, r4                   ; 02243E94 0400a0e1
	b        .loc_02243FE0            ; 02243E98 500000ea
.loc_02243E9C:
	add      r4, r4, #1               ; 02243E9C 014084e2
	cmp      r4, #0x2f                ; 02243EA0 2f0054e3
	blt      .loc_02243E5C            ; 02243EA4 ecffffba
	; ptr 0x0225FADC
	ldr      r7, [pc, #0x15c]         ; 02243EA8 5c719fe5
	; ptr 0x0225FAEC
	ldr      r6, [pc, #0x15c]         ; 02243EAC 5c619fe5
	mov      r4, #2                   ; 02243EB0 0240a0e3
	add      r5, sp, #0               ; 02243EB4 00508de2
.loc_02243EB8:
	mov      r2, r5                   ; 02243EB8 0520a0e1
	add      r0, r7, r4, lsl #2       ; 02243EBC 040187e0
	add      r1, r6, r4, lsl #2       ; 02243EC0 041186e0
	bl       Sub_0225BA40             ; 02243EC4 dd5e00eb
	mov      r0, r5                   ; 02243EC8 0500a0e1
	bl       Sub_0225C318             ; 02243ECC 116100eb
	cmp      r0, #0                   ; 02243ED0 000050e3
	beq      .loc_02243F74            ; 02243ED4 2600000a
	ldr      r5, [pc, #0x128]         ; 02243ED8 28519fe5
	add      r0, r4, #0x2f            ; 02243EDC 2f0084e2
	ldr      r1, [r5]                 ; 02243EE0 001095e5
	add      r1, r1, #0x100           ; 02243EE4 011c81e2
	ldrsb    r1, [r1, #0x1e]          ; 02243EE8 de11d1e1
	cmp      r1, r0                   ; 02243EEC 000051e1
	bne      .loc_02243FDC            ; 02243EF0 3900001a
	bl       Sub_0224401C             ; 02243EF4 480000eb
	cmp      r4, #3                   ; 02243EF8 030054e3
	addne    sp, sp, #8               ; 02243EFC 08d08d12
	popne    {r3, r4, r5, r6, r7, pc} ; 02243F00 f880bd18
	ldr      r1, [r5]                 ; 02243F04 001095e5
	ldrb     r0, [r1, #0x122]         ; 02243F08 2201d1e5
	add      r0, r0, #1               ; 02243F0C 010080e2
	strb     r0, [r1, #0x122]         ; 02243F10 2201c1e5
	ldr      r1, [r5]                 ; 02243F14 001095e5
	ldrb     r0, [r1, #0x122]         ; 02243F18 2201d1e5
	cmp      r0, #0x28                ; 02243F1C 280050e3
	addlo    sp, sp, #8               ; 02243F20 08d08d32
	poplo    {r3, r4, r5, r6, r7, pc} ; 02243F24 f880bd38
	ldrb     r0, [r1, #0x123]         ; 02243F28 2301d1e5
	cmp      r0, #0                   ; 02243F2C 000050e3
	bne      .loc_02243F54            ; 02243F30 0700001a
	mov      r4, #9                   ; 02243F34 0940a0e3
	mov      r0, r4                   ; 02243F38 0400a0e1
	bl       Sub_022559E0             ; 02243F3C a74600eb
	ldr      r0, [r5]                 ; 02243F40 000095e5
	sub      r1, r4, #0xa             ; 02243F44 0a1044e2
	strb     r1, [r0, #0x11e]         ; 02243F48 1e11c0e5
	add      sp, sp, #8               ; 02243F4C 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02243F50 f880bde8
.loc_02243F54:
	mov      r0, #0x80                ; 02243F54 8000a0e3
	strb     r0, [r1, #0x11c]         ; 02243F58 1c01c1e5
	ldr      r1, [r5]                 ; 02243F5C 001095e5
	add      sp, sp, #8               ; 02243F60 08d08de2
	ldrb     r0, [r1, #0x122]         ; 02243F64 2201d1e5
	sub      r0, r0, #7               ; 02243F68 070040e2
	strb     r0, [r1, #0x122]         ; 02243F6C 2201c1e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02243F70 f880bde8
.loc_02243F74:
	add      r4, r4, #1               ; 02243F74 014084e2
	cmp      r4, #4                   ; 02243F78 040054e3
	blt      .loc_02243EB8            ; 02243F7C cdffffba
	; ptr 0x0225FAD4
	ldr      r6, [pc, #0x8c]          ; 02243F80 8c609fe5
	; ptr 0x0225FAC6
	ldr      r5, [pc, #0x8c]          ; 02243F84 8c509fe5
	mov      r7, #0                   ; 02243F88 0070a0e3
	add      r4, sp, #0               ; 02243F8C 00408de2
.loc_02243F90:
	mov      r1, r5                   ; 02243F90 0510a0e1
	mov      r2, r4                   ; 02243F94 0420a0e1
	add      r0, r6, r7, lsl #2       ; 02243F98 070186e0
	bl       Sub_0225BA40             ; 02243F9C a75e00eb
	mov      r0, r4                   ; 02243FA0 0400a0e1
	bl       Sub_0225C318             ; 02243FA4 db6000eb
	cmp      r0, #0                   ; 02243FA8 000050e3
	beq      .loc_02243FD0            ; 02243FAC 0700000a
	ldr      r1, [pc, #0x50]          ; 02243FB0 50109fe5
	add      r0, r7, #0x33            ; 02243FB4 330087e2
	ldr      r1, [r1]                 ; 02243FB8 001091e5
	add      r1, r1, #0x100           ; 02243FBC 011c81e2
	ldrsb    r1, [r1, #0x1e]          ; 02243FC0 de11d1e1
	cmp      r1, r0                   ; 02243FC4 000051e1
	bne      .loc_02243FDC            ; 02243FC8 0300001a
	b        .loc_02243FE0            ; 02243FCC 030000ea
.loc_02243FD0:
	add      r7, r7, #1               ; 02243FD0 017087e2
	cmp      r7, #2                   ; 02243FD4 020057e3
	blt      .loc_02243F90            ; 02243FD8 ecffffba
.loc_02243FDC:
	mvn      r0, #0                   ; 02243FDC 0000e0e3
.loc_02243FE0:
	bl       Sub_0224401C             ; 02243FE0 0d0000eb
	ldr      r0, [pc, #0x1c]          ; 02243FE4 1c009fe5
	mov      r1, #0                   ; 02243FE8 0010a0e3
	ldr      r0, [r0]                 ; 02243FEC 000090e5
	strb     r1, [r0, #0x122]         ; 02243FF0 2211c0e5
	add      sp, sp, #8               ; 02243FF4 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02243FF8 f880bde8
	.word    0x02260498          ; 02243FFC
	.word    0x0225FB14          ; 02244000
	.word    0x0225FACA          ; 02244004
	.word    0x02263F5C          ; 02244008
	.word    0x0225FADC          ; 0224400C
	.word    0x0225FAEC          ; 02244010
	.word    0x0225FAD4          ; 02244014
	.word    0x0225FAC6          ; 02244018


Sub_0224401C::
; General logic (not yet identified)
; arm at 0x0224401C, 0x4C bytes
; calls: Sub_022445A8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224401C 38402de9
	ldr      r5, [pc, #0x3c]          ; 02244020 3c509fe5
	mov      r4, r0                   ; 02244024 0040a0e1
	ldr      r1, [r5]                 ; 02244028 001095e5
	add      r1, r1, #0x100           ; 0224402C 011c81e2
	ldrsb    r1, [r1, #0x1f]          ; 02244030 df11d1e1
	cmp      r4, r1                   ; 02244034 010054e1
	popeq    {r3, r4, r5, pc}         ; 02244038 3880bd08
	mov      r1, #1                   ; 0224403C 0110a0e3
	bl       Sub_022445A8             ; 02244040 580100eb
	ldr      r0, [r5]                 ; 02244044 000095e5
	mov      r1, #0                   ; 02244048 0010a0e3
	add      r0, r0, #0x100           ; 0224404C 010c80e2
	ldrsb    r0, [r0, #0x1f]          ; 02244050 df01d0e1
	bl       Sub_022445A8             ; 02244054 530100eb
	ldr      r0, [r5]                 ; 02244058 000095e5
	strb     r4, [r0, #0x11f]         ; 0224405C 1f41c0e5
	pop      {r3, r4, r5, pc}         ; 02244060 3880bde8
	.word    0x02263F5C          ; 02244064


Sub_02244068::
; General logic (not yet identified)
; arm at 0x02244068, 0x22C bytes
; calls: Sub_0225C298, Sub_0224474C, Sub_0225C258, Sub_022559E0, Sub_02244524, Sub_02243DD4, Sub_02243E04, Sub_0225C2D8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02244068 10402de9
	mov      r0, #0x20                ; 0224406C 2000a0e3
	bl       Sub_0225C298             ; 02244070 886000eb
	cmp      r0, #0                   ; 02244074 000050e3
	beq      .loc_02244084            ; 02244078 0100000a
	mov      r0, #0                   ; 0224407C 0000a0e3
	bl       Sub_0224474C             ; 02244080 b10100eb
.loc_02244084:
	mov      r0, #0x40                ; 02244084 4000a0e3
	bl       Sub_0225C298             ; 02244088 826000eb
	cmp      r0, #0                   ; 0224408C 000050e3
	beq      .loc_0224409C            ; 02244090 0100000a
	mov      r0, #1                   ; 02244094 0100a0e3
	bl       Sub_0224474C             ; 02244098 ab0100eb
.loc_0224409C:
	mov      r0, #0x10                ; 0224409C 1000a0e3
	bl       Sub_0225C298             ; 022440A0 7c6000eb
	cmp      r0, #0                   ; 022440A4 000050e3
	beq      .loc_022440B4            ; 022440A8 0100000a
	mov      r0, #2                   ; 022440AC 0200a0e3
	bl       Sub_0224474C             ; 022440B0 a50100eb
.loc_022440B4:
	mov      r0, #0x80                ; 022440B4 8000a0e3
	bl       Sub_0225C298             ; 022440B8 766000eb
	cmp      r0, #0                   ; 022440BC 000050e3
	beq      .loc_022440CC            ; 022440C0 0100000a
	mov      r0, #3                   ; 022440C4 0300a0e3
	bl       Sub_0224474C             ; 022440C8 9f0100eb
.loc_022440CC:
	mov      r0, #1                   ; 022440CC 0100a0e3
	bl       Sub_0225C258             ; 022440D0 606000eb
	cmp      r0, #0                   ; 022440D4 000050e3
	beq      .loc_022441E4            ; 022440D8 4100000a
	ldr      r2, [pc, #0x1a0]         ; 022440DC a0219fe5
	ldr      r0, [r2]                 ; 022440E0 000092e5
	add      r1, r0, #0x100           ; 022440E4 011c80e2
	ldrsb    r4, [r1, #0x21]          ; 022440E8 d142d1e1
	cmp      r4, #0x2f                ; 022440EC 2f0054e3
	bge      .loc_0224413C            ; 022440F0 110000aa
	ldrb     r1, [r0, #0x124]         ; 022440F4 2411d0e5
	cmp      r1, #0                   ; 022440F8 000051e3
	bne      .loc_0224410C            ; 022440FC 0200001a
	mov      r0, #9                   ; 02244100 0900a0e3
	bl       Sub_022559E0             ; 02244104 354600eb
	pop      {r4, pc}                 ; 02244108 1080bde8
.loc_0224410C:
	ldrb     r3, [r0, #0x11d]         ; 0224410C 1d31d0e5
	; ptr 0x02260878
	ldr      r1, [pc, #0x170]         ; 02244110 70119fe5
	ldr      r1, [r1, r3, lsl #2]     ; 02244114 031191e7
	ldrb     r1, [r1, r4]             ; 02244118 0410d1e7
	strb     r1, [r0, #0x11c]         ; 0224411C 1c11c0e5
	ldr      r0, [r2]                 ; 02244120 000092e5
	ldrb     r0, [r0, #0x11d]         ; 02244124 1d01d0e5
	cmp      r0, #1                   ; 02244128 010050e3
	popne    {r4, pc}                 ; 0224412C 1080bd18
	mov      r0, #0                   ; 02244130 0000a0e3
	bl       Sub_02244524             ; 02244134 fa0000eb
	pop      {r4, pc}                 ; 02244138 1080bde8
.loc_0224413C:
	sub      r1, r4, #0x2f            ; 0224413C 2f1044e2
	cmp      r1, #4                   ; 02244140 040051e3
	bge      .loc_022441D4            ; 02244144 220000aa
	cmp      r1, #3                   ; 02244148 030051e3
	addls    pc, pc, r1, lsl #2       ; 0224414C 01f18f90
	b        .loc_022441A4            ; 02244150 130000ea
.loc_02244154:
	b        .loc_02244164            ; 02244154 020000ea
.loc_02244158:
	b        .loc_0224416C            ; 02244158 030000ea
.loc_0224415C:
	b        .loc_02244174            ; 0224415C 040000ea
.loc_02244160:
	b        .loc_0224418C            ; 02244160 090000ea
.loc_02244164:
	bl       Sub_02243DD4             ; 02244164 1affffeb
	pop      {r4, pc}                 ; 02244168 1080bde8
.loc_0224416C:
	bl       Sub_02243E04             ; 0224416C 24ffffeb
	pop      {r4, pc}                 ; 02244170 1080bde8
.loc_02244174:
	ldrb     r1, [r0, #0x124]         ; 02244174 2411d0e5
	cmp      r1, #0                   ; 02244178 000051e3
	bne      .loc_022441A4            ; 0224417C 0800001a
	mov      r0, #9                   ; 02244180 0900a0e3
	bl       Sub_022559E0             ; 02244184 154600eb
	pop      {r4, pc}                 ; 02244188 1080bde8
.loc_0224418C:
	ldrb     r1, [r0, #0x123]         ; 0224418C 2311d0e5
	cmp      r1, #0                   ; 02244190 000051e3
	bne      .loc_022441A4            ; 02244194 0200001a
	mov      r0, #9                   ; 02244198 0900a0e3
	bl       Sub_022559E0             ; 0224419C 0f4600eb
	pop      {r4, pc}                 ; 022441A0 1080bde8
.loc_022441A4:
	ldrb     r0, [r0, #0x11d]         ; 022441A4 1d01d0e5
	cmp      r0, #1                   ; 022441A8 010050e3
	bne      .loc_022441B8            ; 022441AC 0100001a
	mov      r0, #0                   ; 022441B0 0000a0e3
	bl       Sub_02244524             ; 022441B4 da0000eb
.loc_022441B8:
	; ptr 0x0225FACE
	ldr      r1, [pc, #0xcc]          ; 022441B8 cc109fe5
	sub      r2, r4, #0x2f            ; 022441BC 2f2044e2
	ldr      r0, [pc, #0xbc]          ; 022441C0 bc009fe5
	ldrb     r1, [r1, r2]             ; 022441C4 0210d1e7
	ldr      r0, [r0]                 ; 022441C8 000090e5
	strb     r1, [r0, #0x11c]         ; 022441CC 1c11c0e5
	pop      {r4, pc}                 ; 022441D0 1080bde8
.loc_022441D4:
	; ptr 0x0225FABA
	ldr      r1, [pc, #0xb4]          ; 022441D4 b4109fe5
	sub      r2, r4, #0x33            ; 022441D8 332044e2
	ldrb     r1, [r1, r2]             ; 022441DC 0210d1e7
	strb     r1, [r0, #0x11c]         ; 022441E0 1c11c0e5
.loc_022441E4:
	mov      r4, #2                   ; 022441E4 0240a0e3
	mov      r0, r4                   ; 022441E8 0400a0e1
	bl       Sub_0225C298             ; 022441EC 296000eb
	cmp      r0, #0                   ; 022441F0 000050e3
	beq      .loc_0224423C            ; 022441F4 1000000a
	ldr      r4, [pc, #0x84]          ; 022441F8 84409fe5
	ldr      r1, [r4]                 ; 022441FC 001094e5
	ldrb     r0, [r1, #0x123]         ; 02244200 2301d1e5
	cmp      r0, #0                   ; 02244204 000050e3
	bne      .loc_02244230            ; 02244208 0800001a
	ldrb     r0, [r1, #0x125]         ; 0224420C 2501d1e5
	cmp      r0, #0                   ; 02244210 000050e3
	popne    {r4, pc}                 ; 02244214 1080bd18
	mov      r0, #9                   ; 02244218 0900a0e3
	bl       Sub_022559E0             ; 0224421C ef4500eb
	ldr      r0, [r4]                 ; 02244220 000094e5
	mov      r1, #1                   ; 02244224 0110a0e3
	strb     r1, [r0, #0x125]         ; 02244228 2511c0e5
	pop      {r4, pc}                 ; 0224422C 1080bde8
.loc_02244230:
	mov      r0, #0x80                ; 02244230 8000a0e3
	strb     r0, [r1, #0x11c]         ; 02244234 1c01c1e5
	b        .loc_02244258            ; 02244238 060000ea
.loc_0224423C:
	mov      r0, r4                   ; 0224423C 0400a0e1
	bl       Sub_0225C2D8             ; 02244240 246000eb
	cmp      r0, #0                   ; 02244244 000050e3
	ldrne    r0, [pc, #0x34]          ; 02244248 34009f15
	movne    r1, #0                   ; 0224424C 0010a013
	ldrne    r0, [r0]                 ; 02244250 00009015
	strbne   r1, [r0, #0x125]         ; 02244254 2511c015
.loc_02244258:
	mov      r0, #0x400               ; 02244258 010ba0e3
	bl       Sub_0225C258             ; 0224425C fd5f00eb
	cmp      r0, #0                   ; 02244260 000050e3
	beq      .loc_0224426C            ; 02244264 0000000a
	bl       Sub_02243DD4             ; 02244268 d9feffeb
.loc_0224426C:
	mov      r0, #0x800               ; 0224426C 020ba0e3
	bl       Sub_0225C258             ; 02244270 f85f00eb
	cmp      r0, #0                   ; 02244274 000050e3
	popeq    {r4, pc}                 ; 02244278 1080bd08
	bl       Sub_02243E04             ; 0224427C e0feffeb
	pop      {r4, pc}                 ; 02244280 1080bde8
	.word    0x02263F5C          ; 02244284
	.word    0x02260878          ; 02244288
	.word    0x0225FACE          ; 0224428C
	.word    0x0225FABA          ; 02244290


Sub_02244294::
; Uses multiply instructions
; Contains a loop
; arm at 0x02244294, 0x290 bytes
; calls: Sub_0225B95C, Memcpy_0225AA28, Sub_0225AB4C
; called from 12 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02244294 f84f2de9
	sub      sp, sp, #0x18            ; 02244298 18d04de2
	; ptr 0x0225FB04
	ldr      r4, [pc, #0x25c]         ; 0224429C 5c429fe5
	; ptr 0x0225FB0C
	ldr      lr, [pc, #0x25c]         ; 022442A0 5ce29fe5
	ldrb     r5, [r4, #4]             ; 022442A4 0450d4e5
	ldrb     sb, [r4]                 ; 022442A8 0090d4e5
	ldrb     r8, [r4, #1]             ; 022442AC 0180d4e5
	strb     r5, [sp, #0x16]          ; 022442B0 1650cde5
	mov      r5, r1                   ; 022442B4 0150a0e1
	mov      r1, #0xc                 ; 022442B8 0c10a0e3
	mul      r1, r5, r1               ; 022442BC 950101e0
	ldrb     r7, [r4, #2]             ; 022442C0 0270d4e5
	ldrb     r6, [r4, #3]             ; 022442C4 0360d4e5
	strb     sb, [sp, #0x12]          ; 022442C8 1290cde5
	str      r1, [sp, #4]             ; 022442CC 04108de5
	ldrb     ip, [lr]                 ; 022442D0 00c0dee5
	ldrb     fp, [lr, #1]             ; 022442D4 01b0dee5
	ldrb     r4, [lr, #2]             ; 022442D8 0240dee5
	ldrb     sl, [lr, #3]             ; 022442DC 03a0dee5
	ldrb     sb, [lr, #4]             ; 022442E0 0490dee5
	; ptr 0x0225FAFC
	ldr      r3, [pc, #0x21c]         ; 022442E4 1c329fe5
	strb     r8, [sp, #0x13]          ; 022442E8 1380cde5
	strb     r7, [sp, #0x14]          ; 022442EC 1470cde5
	strb     r6, [sp, #0x15]          ; 022442F0 1560cde5
	add      r1, sp, #0x12            ; 022442F4 12108de2
	ldrb     lr, [r3]                 ; 022442F8 00e0d3e5
	ldrb     r8, [r3, #1]             ; 022442FC 0180d3e5
	ldrb     r7, [r3, #2]             ; 02244300 0270d3e5
	ldrb     r6, [r3, #3]             ; 02244304 0360d3e5
	ldrb     r3, [r3, #4]             ; 02244308 0430d3e5
	ldrb     r1, [r1, r5]             ; 0224430C 0510d1e7
	strb     ip, [sp, #0xd]           ; 02244310 0dc0cde5
	strb     r4, [sp, #0xf]           ; 02244314 0f40cde5
	strb     lr, [sp, #8]             ; 02244318 08e0cde5
	strb     fp, [sp, #0xe]           ; 0224431C 0eb0cde5
	mov      r4, r2                   ; 02244320 0240a0e1
	ldr      ip, [sp, #4]             ; 02244324 04c09de5
	strb     sl, [sp, #0x10]          ; 02244328 10a0cde5
	strb     sb, [sp, #0x11]          ; 0224432C 1190cde5
	strb     r8, [sp, #9]             ; 02244330 0980cde5
	strb     r7, [sp, #0xa]           ; 02244334 0a70cde5
	strb     r6, [sp, #0xb]           ; 02244338 0b60cde5
	strb     r3, [sp, #0xc]           ; 0224433C 0c30cde5
	cmp      r1, #0                   ; 02244340 000051e3
	mov      lr, #0                   ; 02244344 00e0a0e3
	ble      .loc_022443BC            ; 02244348 1b0000da
	add      r1, sp, #0x12            ; 0224434C 12108de2
	ldrb     sb, [r1, r5]             ; 02244350 0590d1e7
	; ptr 0x0225FB14
	ldr      r1, [pc, #0x1b0]         ; 02244354 b0119fe5
	ldr      r8, [pc, #0x1b0]         ; 02244358 b0819fe5
	ldr      fp, [pc, #0x1b0]         ; 0224435C b0b19fe5
	ldr      r7, [pc, #0x1b0]         ; 02244360 b0719fe5
	and      r6, r4, #0xff            ; 02244364 ff6004e2
.loc_02244368:
	ldr      r2, [r8]                 ; 02244368 002098e5
	lsl      r3, ip, #2               ; 0224436C 0c31a0e1
	add      r2, r2, ip, lsl #2       ; 02244370 0c2182e0
	ldr      r2, [r2, #0x30]          ; 02244374 302092e5
	ldrh     r3, [r1, r3]             ; 02244378 b33091e1
	ldr      sl, [r2]                 ; 0224437C 00a092e5
	add      lr, lr, #1               ; 02244380 01e08ee2
	and      sl, sl, fp               ; 02244384 0ba00ae0
	str      sl, [r2]                 ; 02244388 00a082e5
	lsl      r2, r3, #0x17            ; 0224438C 832ba0e1
	cmp      lr, sb                   ; 02244390 09005ee1
	ldr      r3, [r8]                 ; 02244394 003098e5
	add      r3, r3, ip, lsl #2       ; 02244398 0c3183e0
	ldr      r3, [r3, #0x30]          ; 0224439C 303093e5
	add      ip, ip, #1               ; 022443A0 01c08ce2
	ldr      sl, [r3]                 ; 022443A4 00a093e5
	and      sl, sl, r7               ; 022443A8 07a00ae0
	orr      sl, sl, r6               ; 022443AC 06a08ae1
	orr      r2, sl, r2, lsr #7       ; 022443B0 a2238ae1
	str      r2, [r3]                 ; 022443B4 002083e5
	blt      .loc_02244368            ; 022443B8 eaffffba
.loc_022443BC:
	cmp      r5, #4                   ; 022443BC 040055e3
	bge      .loc_022443FC            ; 022443C0 0d0000aa
	ldr      r1, [pc, #0x144]         ; 022443C4 44119fe5
	; ptr 0x0225FB14
	ldr      r3, [pc, #0x13c]         ; 022443C8 3c319fe5
	ldr      r6, [r1]                 ; 022443CC 006091e5
	ldr      r1, [sp, #4]             ; 022443D0 04109de5
	mov      r2, #2                   ; 022443D4 0220a0e3
	lsl      r1, r1, #2               ; 022443D8 0111a0e1
	str      r2, [sp]                 ; 022443DC 00208de5
	add      r0, r6, r0, lsl #4       ; 022443E0 000286e0
	add      r2, r6, r5, lsl #2       ; 022443E4 052186e0
	ldrh     r1, [r3, r1]             ; 022443E8 b11093e1
	ldr      r3, [r2, #0x104]         ; 022443EC 043192e5
	ldr      r0, [r0, r5, lsl #2]     ; 022443F0 050190e7
	mov      r2, r4                   ; 022443F4 0420a0e1
	bl       Sub_0225B95C             ; 022443F8 575d00eb
.loc_022443FC:
	add      r0, r5, #3               ; 022443FC 030085e2
	mov      r1, #4                   ; 02244400 0410a0e3
	bl       Math_020012F4            ; 02244404 baf3f6eb
	add      r7, sp, #0xd             ; 02244408 0d708de2
	ldrb     r1, [r7, r5]             ; 0224440C 0510d7e7
	mov      r6, #0                   ; 02244410 0060a0e3
	cmp      r1, #0                   ; 02244414 000051e3
	ble      .loc_02244484            ; 02244418 190000da
	; ptr 0x0225FADC
	ldr      r2, [pc, #0xf8]          ; 0224441C f8209fe5
	lsl      r1, r0, #2               ; 02244420 0011a0e1
	ldrh     r0, [r2, r1]             ; 02244424 b10092e1
	ldrb     sl, [r7, r5]             ; 02244428 05a0d7e7
	ldr      sb, [pc, #0xdc]          ; 0224442C dc909fe5
	ldr      r7, [pc, #0xdc]          ; 02244430 dc709fe5
	ldr      r8, [pc, #0xdc]          ; 02244434 dc809fe5
	and      r3, r4, #0xff            ; 02244438 ff3004e2
	lsl      r2, r0, #0x17            ; 0224443C 802ba0e1
.loc_02244440:
	ldr      r0, [sb]                 ; 02244440 000099e5
	add      r6, r6, #1               ; 02244444 016086e2
	add      r0, r1, r0               ; 02244448 000081e0
	ldr      fp, [r0, #0xec]          ; 0224444C ecb090e5
	cmp      r6, sl                   ; 02244450 0a0056e1
	ldr      r0, [fp]                 ; 02244454 00009be5
	and      r0, r0, r7               ; 02244458 070000e0
	str      r0, [fp]                 ; 0224445C 00008be5
	ldr      r0, [sb]                 ; 02244460 000099e5
	add      r0, r1, r0               ; 02244464 000081e0
	ldr      r0, [r0, #0xec]          ; 02244468 ec0090e5
	ldr      fp, [r0]                 ; 0224446C 00b090e5
	and      fp, fp, r8               ; 02244470 08b00be0
	orr      fp, fp, r3               ; 02244474 03b08be1
	orr      fp, fp, r2, lsr #7       ; 02244478 a2b38be1
	str      fp, [r0]                 ; 0224447C 00b080e5
	blt      .loc_02244440            ; 02244480 eeffffba
.loc_02244484:
	add      r1, sp, #8               ; 02244484 08108de2
	ldrb     r0, [r1, r5]             ; 02244488 0500d1e7
	mov      r7, #0                   ; 0224448C 0070a0e3
	cmp      r0, #0                   ; 02244490 000050e3
	addle    sp, sp, #0x18            ; 02244494 18d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02244498 f88fbdd8
	; ptr 0x0225FAD4
	ldr      sl, [pc, #0x7c]          ; 0224449C 7ca09fe5
	ldr      r8, [pc, #0x68]          ; 022444A0 68809fe5
	mov      sb, r0                   ; 022444A4 0090a0e1
	mvn      r6, #0                   ; 022444A8 0060e0e3
	mov      r5, r7                   ; 022444AC 0750a0e1
.loc_022444B0:
	ldr      r0, [r8]                 ; 022444B0 000098e5
	mov      r1, r6                   ; 022444B4 0610a0e1
	add      r0, r0, r7, lsl #2       ; 022444B8 070180e0
	ldr      r0, [r0, #0xfc]          ; 022444BC fc0090e5
	mov      r2, r5                   ; 022444C0 0520a0e1
	mov      r3, r5                   ; 022444C4 0530a0e1
	bl       Memcpy_0225AA28          ; 022444C8 565900eb
	ldr      r0, [r8]                 ; 022444CC 000098e5
	lsl      r1, r7, #2               ; 022444D0 0711a0e1
	add      r0, r0, r7, lsl #2       ; 022444D4 070180e0
	ldrh     r2, [sl, r1]             ; 022444D8 b1209ae1
	ldr      r0, [r0, #0xfc]          ; 022444DC fc0090e5
	mov      r1, r6                   ; 022444E0 0610a0e1
	mov      r3, r4                   ; 022444E4 0430a0e1
	bl       Sub_0225AB4C             ; 022444E8 975900eb
	add      r7, r7, #1               ; 022444EC 017087e2
	cmp      r7, sb                   ; 022444F0 090057e1
	blt      .loc_022444B0            ; 022444F4 edffffba
	add      sp, sp, #0x18            ; 022444F8 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022444FC f88fbde8
	.word    0x0225FB04          ; 02244500
	.word    0x0225FB0C          ; 02244504
	.word    0x0225FAFC          ; 02244508
	.word    0x0225FB14          ; 0224450C
	.word    0x02263F5C          ; 02244510
	.word    0xC1FFFCFF          ; 02244514
	.word    0xFE00FF00          ; 02244518
	.word    0x0225FADC          ; 0224451C
	.word    0x0225FAD4          ; 02244520


Sub_02244524::
; Uses multiply instructions
; Contains a loop
; arm at 0x02244524, 0x84 bytes
; calls: Sub_02244294, Sub_022445A8
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02244524 f8432de9
	ldr      r1, [pc, #0x70]          ; 02244528 70109fe5
	mov      r5, #0                   ; 0224452C 0050a0e3
	ldr      r1, [r1]                 ; 02244530 001091e5
	mov      r7, r0                   ; 02244534 0070a0e1
	; ptr 0x0225FB14
	ldr      sb, [pc, #0x64]          ; 02244538 64909fe5
	mov      r6, r5                   ; 0224453C 0560a0e1
	mov      r4, r5                   ; 02244540 0540a0e1
	strb     r7, [r1, #0x11d]         ; 02244544 1d71c1e5
	mov      r8, #0xc                 ; 02244548 0c80a0e3
.loc_0224454C:
	mul      r0, r4, r8               ; 0224454C 940800e0
	add      r0, sb, r0, lsl #2       ; 02244550 000189e0
	ldrh     r2, [r0, #2]             ; 02244554 b220d0e1
	mov      r0, r7                   ; 02244558 0700a0e1
	mov      r1, r4                   ; 0224455C 0410a0e1
	bl       Sub_02244294             ; 02244560 4bffffeb
	add      r4, r4, #1               ; 02244564 014084e2
	cmp      r4, #4                   ; 02244568 040054e3
	blt      .loc_0224454C            ; 0224456C f6ffffba
	cmp      r7, #2                   ; 02244570 020057e3
	moveq    r5, #1                   ; 02244574 0150a003
	beq      .loc_02244584            ; 02244578 0100000a
	cmp      r7, #1                   ; 0224457C 010057e3
	moveq    r6, #1                   ; 02244580 0160a003
.loc_02244584:
	mov      r1, r5                   ; 02244584 0510a0e1
	mov      r0, #0x2f                ; 02244588 2f00a0e3
	bl       Sub_022445A8             ; 0224458C 050000eb
	mov      r1, r6                   ; 02244590 0610a0e1
	mov      r0, #0x30                ; 02244594 3000a0e3
	bl       Sub_022445A8             ; 02244598 020000eb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0224459C f883bde8
	.word    0x02263F5C          ; 022445A0
	.word    0x0225FB14          ; 022445A4


Sub_022445A8::
; General logic (not yet identified)
; arm at 0x022445A8, 0xC8 bytes
; calls: Memcpy_0225AACC
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 022445A8 08402de9
	cmp      r0, #0                   ; 022445AC 000050e3
	poplt    {r3, pc}                 ; 022445B0 0880bdb8
	cmp      r0, #0x2f                ; 022445B4 2f0050e3
	bge      .loc_022445F4            ; 022445B8 0d0000aa
	ldr      r2, [pc, #0xa0]          ; 022445BC a0209fe5
	; ptr 0x0225FAB4
	ldr      r3, [pc, #0xa0]          ; 022445C0 a0309fe5
	ldr      r2, [r2]                 ; 022445C4 002092e5
	ldrb     r1, [r3, r1]             ; 022445C8 0110d3e7
	add      r0, r2, r0, lsl #2       ; 022445CC 000182e0
	ldr      r2, [r0, #0x30]          ; 022445D0 302090e5
	ldr      r0, [r2]                 ; 022445D4 000092e5
	bic      r0, r0, #0xc00           ; 022445D8 030bc0e3
	str      r0, [r2]                 ; 022445DC 000082e5
	ldrh     r0, [r2, #4]             ; 022445E0 b400d2e1
	bic      r0, r0, #0xf000          ; 022445E4 0f0ac0e3
	orr      r0, r0, r1, lsl #12      ; 022445E8 010680e1
	strh     r0, [r2, #4]             ; 022445EC b400c2e1
	pop      {r3, pc}                 ; 022445F0 0880bde8
.loc_022445F4:
	sub      ip, r0, #0x2f            ; 022445F4 2fc040e2
	cmp      ip, #4                   ; 022445F8 04005ce3
	bge      .loc_02244638            ; 022445FC 0d0000aa
	ldr      r0, [pc, #0x5c]          ; 02244600 5c009fe5
	; ptr 0x0225FAB4
	ldr      r2, [pc, #0x5c]          ; 02244604 5c209fe5
	ldr      r3, [r0]                 ; 02244608 003090e5
	ldrb     r0, [r2, r1]             ; 0224460C 0100d2e7
	add      r1, r3, ip, lsl #2       ; 02244610 0c1183e0
	ldr      r2, [r1, #0xec]          ; 02244614 ec2091e5
	ldr      r1, [r2]                 ; 02244618 001092e5
	bic      r1, r1, #0xc00           ; 0224461C 031bc1e3
	str      r1, [r2]                 ; 02244620 001082e5
	ldrh     r1, [r2, #4]             ; 02244624 b410d2e1
	bic      r1, r1, #0xf000          ; 02244628 0f1ac1e3
	orr      r0, r1, r0, lsl #12      ; 0224462C 000681e1
	strh     r0, [r2, #4]             ; 02244630 b400c2e1
	pop      {r3, pc}                 ; 02244634 0880bde8
.loc_02244638:
	ldr      r2, [pc, #0x24]          ; 02244638 24209fe5
	; ptr 0x0225FAB6
	ldr      r3, [pc, #0x28]          ; 0224463C 28309fe5
	ldr      r2, [r2]                 ; 02244640 002092e5
	sub      r0, r0, #0x33            ; 02244644 330040e2
	add      r0, r2, r0, lsl #2       ; 02244648 000182e0
	ldrb     r3, [r3, r1]             ; 0224464C 0130d3e7
	ldr      r0, [r0, #0xfc]          ; 02244650 fc0090e5
	mvn      r1, #0                   ; 02244654 0010e0e3
	mov      r2, #0                   ; 02244658 0020a0e3
	bl       Memcpy_0225AACC          ; 0224465C 1a5900eb
	pop      {r3, pc}                 ; 02244660 0880bde8
	.word    0x02263F5C          ; 02244664
	.word    0x0225FAB4          ; 02244668
	.word    0x0225FAB6          ; 0224466C


Sub_02244670::
; Contains a loop
; arm at 0x02244670, 0xDC bytes
; calls: Thunk_0225AA14, Memcpy_0225AD08, Memcpy_0225AC24, Sub_0225AB4C
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02244670 38402de9
	ldr      r0, [pc, #0xc4]          ; 02244674 c4009fe5
	ldr      r1, [r0]                 ; 02244678 001090e5
	add      r0, r1, #0x100           ; 0224467C 010c81e2
	ldrsb    r0, [r0, #0x21]          ; 02244680 d102d0e1
	sub      r0, r0, #0x2f            ; 02244684 2f0040e2
	cmp      r0, #5                   ; 02244688 050050e3
	addls    pc, pc, r0, lsl #2       ; 0224468C 00f18f90
	b        .loc_022446D0            ; 02244690 0e0000ea
.loc_02244694:
	b        .loc_022446AC            ; 02244694 040000ea
.loc_02244698:
	b        .loc_022446B4            ; 02244698 050000ea
.loc_0224469C:
	b        .loc_022446BC            ; 0224469C 060000ea
.loc_022446A0:
	b        .loc_022446C4            ; 022446A0 070000ea
.loc_022446A4:
	b        .loc_022446C8            ; 022446A4 070000ea
.loc_022446A8:
	b        .loc_022446C8            ; 022446A8 060000ea
.loc_022446AC:
	mov      r4, #0x42                ; 022446AC 4240a0e3
	b        .loc_022446D4            ; 022446B0 070000ea
.loc_022446B4:
	mov      r4, #0x41                ; 022446B4 4140a0e3
	b        .loc_022446D4            ; 022446B8 050000ea
.loc_022446BC:
	mov      r4, #0x43                ; 022446BC 4340a0e3
	b        .loc_022446D4            ; 022446C0 030000ea
.loc_022446C4:
	b        .loc_022446B4            ; 022446C4 faffffea
.loc_022446C8:
	mov      r4, #0x45                ; 022446C8 4540a0e3
	b        .loc_022446D4            ; 022446CC 000000ea
.loc_022446D0:
	mov      r4, #0x40                ; 022446D0 4040a0e3
.loc_022446D4:
	mov      r5, #0                   ; 022446D4 0050a0e3
	ldr      r0, [r1, #0x114]         ; 022446D8 140191e5
	mov      r1, r5                   ; 022446DC 0510a0e1
	bl       Thunk_0225AA14           ; 022446E0 cb5800eb
	mov      r2, r0                   ; 022446E4 0020a0e1
	mov      r0, r5                   ; 022446E8 0500a0e1
	mov      r1, r4                   ; 022446EC 0410a0e1
	bl       Memcpy_0225AD08          ; 022446F0 845900eb
	ldr      r4, [pc, #0x44]          ; 022446F4 44409fe5
	sub      r5, r5, #1               ; 022446F8 015045e2
	ldr      r0, [r4]                 ; 022446FC 000094e5
	mov      r1, r5                   ; 02244700 0510a0e1
	ldr      r0, [r0, #0x114]         ; 02244704 140190e5
	mov      r2, #2                   ; 02244708 0220a0e3
	bl       Memcpy_0225AC24          ; 0224470C 445900eb
	ldr      r2, [r4]                 ; 02244710 002094e5
	mov      r1, r5                   ; 02244714 0510a0e1
	add      r0, r2, #0x100           ; 02244718 010c82e2
	ldrsb    r3, [r0, #0x21]          ; 0224471C d132d0e1
	ldr      r0, [r2, #0x114]         ; 02244720 140192e5
	; ptr 0x0225FBD0
	ldr      r2, [pc, #0x18]          ; 02244724 18209fe5
	lsl      r4, r3, #2               ; 02244728 0341a0e1
	ldrh     r2, [r2, r4]             ; 0224472C b42092e1
	; ptr 0x0225FBD2
	ldr      r3, [pc, #0x10]          ; 02244730 10309fe5
	ldrh     r3, [r3, r4]             ; 02244734 b43093e1
	bl       Sub_0225AB4C             ; 02244738 035900eb
	pop      {r3, r4, r5, pc}         ; 0224473C 3880bde8
	.word    0x02263F5C          ; 02244740
	.word    0x0225FBD0          ; 02244744
	.word    0x0225FBD2          ; 02244748


Sub_0224474C::
; General logic (not yet identified)
; arm at 0x0224474C, 0x3DC bytes
; calls: Sub_02244670, Sub_022559E0
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0224474C 08402de9
	ldr      r2, [pc, #0x3c8]         ; 02244750 c8239fe5
	; ptr 0x0225FCA4
	ldr      r3, [pc, #0x3c8]         ; 02244754 c8339fe5
	ldr      ip, [r2]                 ; 02244758 00c092e5
	add      r1, ip, #0x100           ; 0224475C 011c8ce2
	ldrsb    lr, [r1, #0x21]          ; 02244760 d1e2d1e1
	add      r1, r3, lr, lsl #2       ; 02244764 0e1183e0
	ldrsb    r1, [r0, r1]             ; 02244768 d11090e1
	strb     r1, [ip, #0x121]         ; 0224476C 2111cce5
	ldr      r1, [r2]                 ; 02244770 001092e5
	add      r2, r1, #0x100           ; 02244774 012c81e2
	ldrsb    r3, [r2, #0x21]          ; 02244778 d132d2e1
	cmp      r3, #0x2e                ; 0224477C 2e0053e3
	cmpeq    r0, #3                   ; 02244780 03005003
	strbeq   lr, [r1, #0x120]         ; 02244784 20e1c105
	beq      .loc_02244B10            ; 02244788 e000000a
	cmp      r3, #0x33                ; 0224478C 330053e3
	bne      .loc_022447A4            ; 02244790 0300001a
	cmp      r0, #1                   ; 02244794 010050e3
	cmpne    r0, #3                   ; 02244798 03005013
	strbeq   lr, [r1, #0x120]         ; 0224479C 20e1c105
	beq      .loc_02244B10            ; 022447A0 da00000a
.loc_022447A4:
	cmp      r3, #0x34                ; 022447A4 340053e3
	bne      .loc_022447C8            ; 022447A8 0600001a
	cmp      r0, #1                   ; 022447AC 010050e3
	beq      .loc_022447BC            ; 022447B0 0100000a
	cmp      r0, #3                   ; 022447B4 030050e3
	bne      .loc_022447C8            ; 022447B8 0200001a
.loc_022447BC:
	cmp      lr, #0x2e                ; 022447BC 2e005ee3
	strbne   lr, [r1, #0x120]         ; 022447C0 20e1c115
	b        .loc_02244B10            ; 022447C4 d10000ea
.loc_022447C8:
	mvn      r2, #0                   ; 022447C8 0020e0e3
	cmp      r3, r2                   ; 022447CC 020053e1
	bne      .loc_022447F8            ; 022447D0 0800001a
	add      r0, r1, #0x100           ; 022447D4 010c81e2
	ldrsb    r0, [r0, #0x20]          ; 022447D8 d002d0e1
	cmp      r0, #0x23                ; 022447DC 230050e3
	cmpne    r0, #0x32                ; 022447E0 32005013
	moveq    r0, #0x23                ; 022447E4 2300a003
	strbeq   r0, [r1, #0x121]         ; 022447E8 2101c105
	movne    r0, #0x22                ; 022447EC 2200a013
	strbne   r0, [r1, #0x121]         ; 022447F0 2101c115
	b        .loc_02244B10            ; 022447F4 c50000ea
.loc_022447F8:
	sub      r0, r2, #1               ; 022447F8 010042e2
	cmp      r3, r0                   ; 022447FC 000053e1
	bne      .loc_022448A0            ; 02244800 2600001a
	add      r0, r1, #0x100           ; 02244804 010c81e2
	ldrsb    r0, [r0, #0x20]          ; 02244808 d002d0e1
	cmp      r0, #0x26                ; 0224480C 260050e3
	bgt      .loc_02244850            ; 02244810 0e0000ca
	bge      .loc_02244880            ; 02244814 190000aa
	cmp      r0, #5                   ; 02244818 050050e3
	bgt      .loc_02244844            ; 0224481C 080000ca
	cmp      r0, #0                   ; 02244820 000050e3
	addge    pc, pc, r0, lsl #2       ; 02244824 00f18fa0
	b        .loc_02244898            ; 02244828 1a0000ea
.loc_0224482C:
	b        .loc_02244870            ; 0224482C 0f0000ea
.loc_02244830:
	b        .loc_02244878            ; 02244830 100000ea
.loc_02244834:
	b        .loc_02244898            ; 02244834 170000ea
.loc_02244838:
	b        .loc_02244880            ; 02244838 100000ea
.loc_0224483C:
	b        .loc_02244888            ; 0224483C 110000ea
.loc_02244840:
	b        .loc_02244890            ; 02244840 120000ea
.loc_02244844:
	cmp      r0, #0x24                ; 02244844 240050e3
	beq      .loc_02244878            ; 02244848 0a00000a
	b        .loc_02244898            ; 0224484C 110000ea
.loc_02244850:
	cmp      r0, #0x28                ; 02244850 280050e3
	bgt      .loc_02244868            ; 02244854 030000ca
	bge      .loc_02244890            ; 02244858 0c0000aa
	cmp      r0, #0x27                ; 0224485C 270050e3
	beq      .loc_02244888            ; 02244860 0800000a
	b        .loc_02244898            ; 02244864 0b0000ea
.loc_02244868:
	cmp      r0, #0x31                ; 02244868 310050e3
	bne      .loc_02244898            ; 0224486C 0900001a
.loc_02244870:
	mov      r0, #0x31                ; 02244870 3100a0e3
	b        .loc_02244B0C            ; 02244874 a40000ea
.loc_02244878:
	mov      r0, #0x24                ; 02244878 2400a0e3
	b        .loc_02244B0C            ; 0224487C a20000ea
.loc_02244880:
	mov      r0, #0x26                ; 02244880 2600a0e3
	b        .loc_02244B0C            ; 02244884 a00000ea
.loc_02244888:
	mov      r0, #0x27                ; 02244888 2700a0e3
	b        .loc_02244B0C            ; 0224488C 9e0000ea
.loc_02244890:
	mov      r0, #0x28                ; 02244890 2800a0e3
	b        .loc_02244B0C            ; 02244894 9c0000ea
.loc_02244898:
	mov      r0, #0x25                ; 02244898 2500a0e3
	b        .loc_02244B0C            ; 0224489C 9a0000ea
.loc_022448A0:
	sub      r0, r2, #2               ; 022448A0 020042e2
	cmp      r3, r0                   ; 022448A4 000053e1
	bne      .loc_02244980            ; 022448A8 3400001a
	add      r0, r1, #0x100           ; 022448AC 010c81e2
	ldrsb    r0, [r0, #0x20]          ; 022448B0 d002d0e1
	cmp      r0, #0x23                ; 022448B4 230050e3
	bgt      .loc_02244910            ; 022448B8 140000ca
	bge      .loc_02244970            ; 022448BC 2b0000aa
	cmp      r0, #0xb                 ; 022448C0 0b0050e3
	bgt      .loc_02244904            ; 022448C4 0e0000ca
	cmp      r0, #0                   ; 022448C8 000050e3
	addge    pc, pc, r0, lsl #2       ; 022448CC 00f18fa0
	b        .loc_02244978            ; 022448D0 280000ea
.loc_022448D4:
	b        .loc_02244978            ; 022448D4 270000ea
.loc_022448D8:
	b        .loc_02244978            ; 022448D8 260000ea
.loc_022448DC:
	b        .loc_02244978            ; 022448DC 250000ea
.loc_022448E0:
	b        .loc_02244978            ; 022448E0 240000ea
.loc_022448E4:
	b        .loc_02244978            ; 022448E4 230000ea
.loc_022448E8:
	b        .loc_02244978            ; 022448E8 220000ea
.loc_022448EC:
	b        .loc_02244950            ; 022448EC 170000ea
.loc_022448F0:
	b        .loc_02244958            ; 022448F0 180000ea
.loc_022448F4:
	b        .loc_02244978            ; 022448F4 1f0000ea
.loc_022448F8:
	b        .loc_02244960            ; 022448F8 180000ea
.loc_022448FC:
	b        .loc_02244968            ; 022448FC 190000ea
.loc_02244900:
	b        .loc_02244970            ; 02244900 1a0000ea
.loc_02244904:
	cmp      r0, #0x22                ; 02244904 220050e3
	beq      .loc_02244970            ; 02244908 1800000a
	b        .loc_02244978            ; 0224490C 190000ea
.loc_02244910:
	cmp      r0, #0x2a                ; 02244910 2a0050e3
	bgt      .loc_02244928            ; 02244914 030000ca
	bge      .loc_02244958            ; 02244918 0e0000aa
	cmp      r0, #0x29                ; 0224491C 290050e3
	beq      .loc_02244950            ; 02244920 0a00000a
	b        .loc_02244978            ; 02244924 130000ea
.loc_02244928:
	cmp      r0, #0x32                ; 02244928 320050e3
	bgt      .loc_02244978            ; 0224492C 110000ca
	cmp      r0, #0x2c                ; 02244930 2c0050e3
	blt      .loc_02244978            ; 02244934 0f0000ba
	beq      .loc_02244960            ; 02244938 0800000a
	cmp      r0, #0x2d                ; 0224493C 2d0050e3
	beq      .loc_02244968            ; 02244940 0800000a
	cmp      r0, #0x32                ; 02244944 320050e3
	beq      .loc_02244970            ; 02244948 0800000a
	b        .loc_02244978            ; 0224494C 090000ea
.loc_02244950:
	mov      r0, #0x29                ; 02244950 2900a0e3
	b        .loc_02244B0C            ; 02244954 6c0000ea
.loc_02244958:
	mov      r0, #0x2a                ; 02244958 2a00a0e3
	b        .loc_02244B0C            ; 0224495C 6a0000ea
.loc_02244960:
	mov      r0, #0x2c                ; 02244960 2c00a0e3
	b        .loc_02244B0C            ; 02244964 680000ea
.loc_02244968:
	mov      r0, #0x2d                ; 02244968 2d00a0e3
	b        .loc_02244B0C            ; 0224496C 660000ea
.loc_02244970:
	mov      r0, #0x2e                ; 02244970 2e00a0e3
	b        .loc_02244B0C            ; 02244974 640000ea
.loc_02244978:
	mov      r0, #0x2b                ; 02244978 2b00a0e3
	b        .loc_02244B0C            ; 0224497C 620000ea
.loc_02244980:
	sub      r0, r2, #3               ; 02244980 030042e2
	cmp      r3, r0                   ; 02244984 000053e1
	bne      .loc_02244A28            ; 02244988 2600001a
	add      r0, r1, #0x100           ; 0224498C 010c81e2
	ldrsb    r0, [r0, #0x20]          ; 02244990 d002d0e1
	cmp      r0, #0x26                ; 02244994 260050e3
	bgt      .loc_022449D8            ; 02244998 0e0000ca
	bge      .loc_02244A08            ; 0224499C 190000aa
	cmp      r0, #5                   ; 022449A0 050050e3
	bgt      .loc_022449CC            ; 022449A4 080000ca
	cmp      r0, #0                   ; 022449A8 000050e3
	addge    pc, pc, r0, lsl #2       ; 022449AC 00f18fa0
	b        .loc_02244A20            ; 022449B0 1a0000ea
.loc_022449B4:
	b        .loc_022449F8            ; 022449B4 0f0000ea
.loc_022449B8:
	b        .loc_02244A00            ; 022449B8 100000ea
.loc_022449BC:
	b        .loc_02244A20            ; 022449BC 170000ea
.loc_022449C0:
	b        .loc_02244A08            ; 022449C0 100000ea
.loc_022449C4:
	b        .loc_02244A10            ; 022449C4 110000ea
.loc_022449C8:
	b        .loc_02244A18            ; 022449C8 120000ea
.loc_022449CC:
	cmp      r0, #0x24                ; 022449CC 240050e3
	beq      .loc_02244A00            ; 022449D0 0a00000a
	b        .loc_02244A20            ; 022449D4 110000ea
.loc_022449D8:
	cmp      r0, #0x28                ; 022449D8 280050e3
	bgt      .loc_022449F0            ; 022449DC 030000ca
	bge      .loc_02244A18            ; 022449E0 0c0000aa
	cmp      r0, #0x27                ; 022449E4 270050e3
	beq      .loc_02244A10            ; 022449E8 0800000a
	b        .loc_02244A20            ; 022449EC 0b0000ea
.loc_022449F0:
	cmp      r0, #0x31                ; 022449F0 310050e3
	bne      .loc_02244A20            ; 022449F4 0900001a
.loc_022449F8:
	mov      r0, #0                   ; 022449F8 0000a0e3
	b        .loc_02244B0C            ; 022449FC 420000ea
.loc_02244A00:
	mov      r0, #1                   ; 02244A00 0100a0e3
	b        .loc_02244B0C            ; 02244A04 400000ea
.loc_02244A08:
	mov      r0, #3                   ; 02244A08 0300a0e3
	b        .loc_02244B0C            ; 02244A0C 3e0000ea
.loc_02244A10:
	mov      r0, #4                   ; 02244A10 0400a0e3
	b        .loc_02244B0C            ; 02244A14 3c0000ea
.loc_02244A18:
	mov      r0, #5                   ; 02244A18 0500a0e3
	b        .loc_02244B0C            ; 02244A1C 3a0000ea
.loc_02244A20:
	mov      r0, #2                   ; 02244A20 0200a0e3
	b        .loc_02244B0C            ; 02244A24 380000ea
.loc_02244A28:
	sub      r0, r2, #4               ; 02244A28 040042e2
	cmp      r3, r0                   ; 02244A2C 000053e1
	bne      .loc_02244B10            ; 02244A30 3600001a
	add      r0, r1, #0x100           ; 02244A34 010c81e2
	ldrsb    r0, [r0, #0x20]          ; 02244A38 d002d0e1
	cmp      r0, #0x23                ; 02244A3C 230050e3
	bgt      .loc_02244A98            ; 02244A40 140000ca
	bge      .loc_02244B00            ; 02244A44 2d0000aa
	cmp      r0, #0xb                 ; 02244A48 0b0050e3
	bgt      .loc_02244A8C            ; 02244A4C 0e0000ca
	cmp      r0, #0                   ; 02244A50 000050e3
	addge    pc, pc, r0, lsl #2       ; 02244A54 00f18fa0
	b        .loc_02244B08            ; 02244A58 2a0000ea
.loc_02244A5C:
	b        .loc_02244B08            ; 02244A5C 290000ea
.loc_02244A60:
	b        .loc_02244B08            ; 02244A60 280000ea
.loc_02244A64:
	b        .loc_02244B08            ; 02244A64 270000ea
.loc_02244A68:
	b        .loc_02244B08            ; 02244A68 260000ea
.loc_02244A6C:
	b        .loc_02244B08            ; 02244A6C 250000ea
.loc_02244A70:
	b        .loc_02244B08            ; 02244A70 240000ea
.loc_02244A74:
	b        .loc_02244AD8            ; 02244A74 170000ea
.loc_02244A78:
	b        .loc_02244AE0            ; 02244A78 180000ea
.loc_02244A7C:
	b        .loc_02244B08            ; 02244A7C 210000ea
.loc_02244A80:
	b        .loc_02244AE8            ; 02244A80 180000ea
.loc_02244A84:
	b        .loc_02244AF0            ; 02244A84 190000ea
.loc_02244A88:
	b        .loc_02244AF8            ; 02244A88 1a0000ea
.loc_02244A8C:
	cmp      r0, #0x22                ; 02244A8C 220050e3
	beq      .loc_02244AF8            ; 02244A90 1800000a
	b        .loc_02244B08            ; 02244A94 1b0000ea
.loc_02244A98:
	cmp      r0, #0x2a                ; 02244A98 2a0050e3
	bgt      .loc_02244AB0            ; 02244A9C 030000ca
	bge      .loc_02244AE0            ; 02244AA0 0e0000aa
	cmp      r0, #0x29                ; 02244AA4 290050e3
	beq      .loc_02244AD8            ; 02244AA8 0a00000a
	b        .loc_02244B08            ; 02244AAC 150000ea
.loc_02244AB0:
	cmp      r0, #0x32                ; 02244AB0 320050e3
	bgt      .loc_02244B08            ; 02244AB4 130000ca
	cmp      r0, #0x2c                ; 02244AB8 2c0050e3
	blt      .loc_02244B08            ; 02244ABC 110000ba
	beq      .loc_02244AE8            ; 02244AC0 0800000a
	cmp      r0, #0x2d                ; 02244AC4 2d0050e3
	beq      .loc_02244AF0            ; 02244AC8 0800000a
	cmp      r0, #0x32                ; 02244ACC 320050e3
	beq      .loc_02244B00            ; 02244AD0 0a00000a
	b        .loc_02244B08            ; 02244AD4 0b0000ea
.loc_02244AD8:
	mov      r0, #6                   ; 02244AD8 0600a0e3
	b        .loc_02244B0C            ; 02244ADC 0a0000ea
.loc_02244AE0:
	mov      r0, #7                   ; 02244AE0 0700a0e3
	b        .loc_02244B0C            ; 02244AE4 080000ea
.loc_02244AE8:
	mov      r0, #9                   ; 02244AE8 0900a0e3
	b        .loc_02244B0C            ; 02244AEC 060000ea
.loc_02244AF0:
	mov      r0, #0xa                 ; 02244AF0 0a00a0e3
	b        .loc_02244B0C            ; 02244AF4 040000ea
.loc_02244AF8:
	mov      r0, #0xb                 ; 02244AF8 0b00a0e3
	b        .loc_02244B0C            ; 02244AFC 020000ea
.loc_02244B00:
	mov      r0, #0x32                ; 02244B00 3200a0e3
	b        .loc_02244B0C            ; 02244B04 000000ea
.loc_02244B08:
	mov      r0, #8                   ; 02244B08 0800a0e3
.loc_02244B0C:
	strb     r0, [r1, #0x121]         ; 02244B0C 2101c1e5
.loc_02244B10:
	bl       Sub_02244670             ; 02244B10 d6feffeb
	mov      r0, #8                   ; 02244B14 0800a0e3
	bl       Sub_022559E0             ; 02244B18 b04300eb
	pop      {r3, pc}                 ; 02244B1C 0880bde8
	.word    0x02263F5C          ; 02244B20
	.word    0x0225FCA4          ; 02244B24


Sub_02244B28::
; General logic (not yet identified)
; arm at 0x02244B28, 0x68 bytes
; calls: Thunk_0225AA14, Sub_02244294, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02244B28 38402de9
	sub      sp, sp, #8               ; 02244B2C 08d04de2
	ldr      r4, [pc, #0x50]          ; 02244B30 50409fe5
	mov      r5, r0                   ; 02244B34 0050a0e1
	ldr      r0, [r4]                 ; 02244B38 000094e5
	mov      r1, #0                   ; 02244B3C 0010a0e3
	ldr      r0, [r0, #0xfc]          ; 02244B40 fc0090e5
	bl       Thunk_0225AA14           ; 02244B44 b25700eb
	ldr      r1, [r0]                 ; 02244B48 001090e5
	ldr      r0, [r4]                 ; 02244B4C 000094e5
	and      r1, r1, #0xff            ; 02244B50 ff1001e2
	add      r4, r1, #0xc             ; 02244B54 0c4081e2
	ldrb     r0, [r0, #0x11d]         ; 02244B58 1d01d0e5
	mov      r2, r4                   ; 02244B5C 0420a0e1
	mov      r1, #4                   ; 02244B60 0410a0e3
	bl       Sub_02244294             ; 02244B64 cafdffeb
	cmp      r4, #0xc0                ; 02244B68 c00054e3
	addlt    sp, sp, #8               ; 02244B6C 08d08db2
	poplt    {r3, r4, r5, pc}         ; 02244B70 3880bdb8
	; func pointer
	ldr      r1, [pc, #0x10]          ; 02244B74 10109fe5
	mov      r0, r5                   ; 02244B78 0500a0e1
	bl       Thunk_0225D150           ; 02244B7C 736100eb
	add      sp, sp, #8               ; 02244B80 08d08de2
	pop      {r3, r4, r5, pc}         ; 02244B84 3880bde8
	.word    0x02263F5C          ; 02244B88
	; func pointer -> Sub_02244B90
	.word    0x02244B90          ; 02244B8C


Sub_02244B90::
; General logic (not yet identified)
; arm at 0x02244B90, 0x5C bytes
; calls: Sub_02244294, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02244B90 38402de9
	sub      sp, sp, #8               ; 02244B94 08d04de2
	ldr      r1, [pc, #0x44]          ; 02244B98 44109fe5
	mov      r5, r0                   ; 02244B9C 0050a0e1
	ldr      r0, [r1]                 ; 02244BA0 000091e5
	mov      r1, #3                   ; 02244BA4 0310a0e3
	ldr      r2, [r0, #0xc0]          ; 02244BA8 c02090e5
	ldrb     r0, [r0, #0x11d]         ; 02244BAC 1d01d0e5
	ldr      r2, [r2]                 ; 02244BB0 002092e5
	and      r2, r2, #0xff            ; 02244BB4 ff2002e2
	add      r4, r2, #0xc             ; 02244BB8 0c4082e2
	mov      r2, r4                   ; 02244BBC 0420a0e1
	bl       Sub_02244294             ; 02244BC0 b3fdffeb
	cmp      r4, #0xc0                ; 02244BC4 c00054e3
	addlt    sp, sp, #8               ; 02244BC8 08d08db2
	poplt    {r3, r4, r5, pc}         ; 02244BCC 3880bdb8
	; func pointer
	ldr      r1, [pc, #0x10]          ; 02244BD0 10109fe5
	mov      r0, r5                   ; 02244BD4 0500a0e1
	bl       Thunk_0225D150           ; 02244BD8 5c6100eb
	add      sp, sp, #8               ; 02244BDC 08d08de2
	pop      {r3, r4, r5, pc}         ; 02244BE0 3880bde8
	.word    0x02263F5C          ; 02244BE4
	; func pointer -> Sub_02244BEC
	.word    0x02244BEC          ; 02244BE8


Sub_02244BEC::
; General logic (not yet identified)
; arm at 0x02244BEC, 0x5C bytes
; calls: Sub_02244294, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02244BEC 38402de9
	sub      sp, sp, #8               ; 02244BF0 08d04de2
	ldr      r1, [pc, #0x44]          ; 02244BF4 44109fe5
	mov      r5, r0                   ; 02244BF8 0050a0e1
	ldr      r0, [r1]                 ; 02244BFC 000091e5
	mov      r1, #2                   ; 02244C00 0210a0e3
	ldr      r2, [r0, #0x90]          ; 02244C04 902090e5
	ldrb     r0, [r0, #0x11d]         ; 02244C08 1d01d0e5
	ldr      r2, [r2]                 ; 02244C0C 002092e5
	and      r2, r2, #0xff            ; 02244C10 ff2002e2
	add      r4, r2, #0xc             ; 02244C14 0c4082e2
	mov      r2, r4                   ; 02244C18 0420a0e1
	bl       Sub_02244294             ; 02244C1C 9cfdffeb
	cmp      r4, #0xc0                ; 02244C20 c00054e3
	addlt    sp, sp, #8               ; 02244C24 08d08db2
	poplt    {r3, r4, r5, pc}         ; 02244C28 3880bdb8
	; func pointer
	ldr      r1, [pc, #0x10]          ; 02244C2C 10109fe5
	mov      r0, r5                   ; 02244C30 0500a0e1
	bl       Thunk_0225D150           ; 02244C34 456100eb
	add      sp, sp, #8               ; 02244C38 08d08de2
	pop      {r3, r4, r5, pc}         ; 02244C3C 3880bde8
	.word    0x02263F5C          ; 02244C40
	; func pointer -> Sub_02244C48
	.word    0x02244C48          ; 02244C44


Sub_02244C48::
; General logic (not yet identified)
; arm at 0x02244C48, 0x5C bytes
; calls: Sub_02244294, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02244C48 38402de9
	sub      sp, sp, #8               ; 02244C4C 08d04de2
	ldr      r1, [pc, #0x44]          ; 02244C50 44109fe5
	mov      r5, r0                   ; 02244C54 0050a0e1
	ldr      r0, [r1]                 ; 02244C58 000091e5
	mov      r1, #1                   ; 02244C5C 0110a0e3
	ldr      r2, [r0, #0x60]          ; 02244C60 602090e5
	ldrb     r0, [r0, #0x11d]         ; 02244C64 1d01d0e5
	ldr      r2, [r2]                 ; 02244C68 002092e5
	and      r2, r2, #0xff            ; 02244C6C ff2002e2
	add      r4, r2, #0xc             ; 02244C70 0c4082e2
	mov      r2, r4                   ; 02244C74 0420a0e1
	bl       Sub_02244294             ; 02244C78 85fdffeb
	cmp      r4, #0xc0                ; 02244C7C c00054e3
	addlt    sp, sp, #8               ; 02244C80 08d08db2
	poplt    {r3, r4, r5, pc}         ; 02244C84 3880bdb8
	; func pointer
	ldr      r1, [pc, #0x10]          ; 02244C88 10109fe5
	mov      r0, r5                   ; 02244C8C 0500a0e1
	bl       Thunk_0225D150           ; 02244C90 2e6100eb
	add      sp, sp, #8               ; 02244C94 08d08de2
	pop      {r3, r4, r5, pc}         ; 02244C98 3880bde8
	.word    0x02263F5C          ; 02244C9C
	; func pointer -> Sub_02244CA4
	.word    0x02244CA4          ; 02244CA0


Sub_02244CA4::
; General logic (not yet identified)
; arm at 0x02244CA4, 0x5C bytes
; calls: Sub_02244294, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02244CA4 38402de9
	sub      sp, sp, #8               ; 02244CA8 08d04de2
	ldr      r1, [pc, #0x44]          ; 02244CAC 44109fe5
	mov      r5, r0                   ; 02244CB0 0050a0e1
	ldr      r0, [r1]                 ; 02244CB4 000091e5
	mov      r1, #0                   ; 02244CB8 0010a0e3
	ldr      r2, [r0, #0x30]          ; 02244CBC 302090e5
	ldrb     r0, [r0, #0x11d]         ; 02244CC0 1d01d0e5
	ldr      r2, [r2]                 ; 02244CC4 002092e5
	and      r2, r2, #0xff            ; 02244CC8 ff2002e2
	add      r4, r2, #0xc             ; 02244CCC 0c4082e2
	mov      r2, r4                   ; 02244CD0 0420a0e1
	bl       Sub_02244294             ; 02244CD4 6efdffeb
	cmp      r4, #0xc0                ; 02244CD8 c00054e3
	addlt    sp, sp, #8               ; 02244CDC 08d08db2
	poplt    {r3, r4, r5, pc}         ; 02244CE0 3880bdb8
	; func pointer
	ldr      r1, [pc, #0x10]          ; 02244CE4 10109fe5
	mov      r0, r5                   ; 02244CE8 0500a0e1
	bl       Thunk_0225D150           ; 02244CEC 176100eb
	add      sp, sp, #8               ; 02244CF0 08d08de2
	pop      {r3, r4, r5, pc}         ; 02244CF4 3880bde8
	.word    0x02263F5C          ; 02244CF8
	; func pointer -> Sub_02244D00
	.word    0x02244D00          ; 02244CFC


Sub_02244D00::
; Contains a loop
; arm at 0x02244D00, 0xE0 bytes
; calls: Sub_0225D158, Sub_0225B460, Sub_0225A994, Sub_0225C96C, Sub_0225BE6C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02244D00 f8402de9
	mov      r5, #0                   ; 02244D04 0050a0e3
	mov      r1, r0                   ; 02244D08 0010a0e1
	mov      r0, r5                   ; 02244D0C 0500a0e1
	mov      r4, r5                   ; 02244D10 0540a0e1
	bl       Sub_0225D158             ; 02244D14 0f6100eb
	ldr      r7, [pc, #0xb8]          ; 02244D18 b8709fe5
.loc_02244D1C:
	mov      r6, r4                   ; 02244D1C 0460a0e1
.loc_02244D20:
	ldr      r0, [r7]                 ; 02244D20 000097e5
	add      r0, r0, r5, lsl #4       ; 02244D24 050280e0
	ldr      r0, [r0, r6, lsl #2]     ; 02244D28 060190e7
	bl       Sub_0225B460             ; 02244D2C cb5900eb
	cmp      r5, #0                   ; 02244D30 000055e3
	bne      .loc_02244D48            ; 02244D34 0300001a
	ldr      r0, [r7]                 ; 02244D38 000097e5
	add      r0, r0, r6, lsl #2       ; 02244D3C 060180e0
	ldr      r0, [r0, #0x104]         ; 02244D40 040190e5
	bl       Sub_0225A994             ; 02244D44 125700eb
.loc_02244D48:
	add      r6, r6, #1               ; 02244D48 016086e2
	cmp      r6, #4                   ; 02244D4C 040056e3
	blt      .loc_02244D20            ; 02244D50 f2ffffba
	add      r5, r5, #1               ; 02244D54 015085e2
	cmp      r5, #3                   ; 02244D58 030055e3
	blt      .loc_02244D1C            ; 02244D5C eeffffba
	ldr      r4, [pc, #0x70]          ; 02244D60 70409fe5
	mov      r5, #0                   ; 02244D64 0050a0e3
.loc_02244D68:
	ldr      r0, [r4]                 ; 02244D68 000094e5
	add      r0, r0, r5, lsl #2       ; 02244D6C 050180e0
	ldr      r0, [r0, #0xfc]          ; 02244D70 fc0090e5
	bl       Sub_0225A994             ; 02244D74 065700eb
	add      r5, r5, #1               ; 02244D78 015085e2
	cmp      r5, #2                   ; 02244D7C 020055e3
	blt      .loc_02244D68            ; 02244D80 f8ffffba
	ldr      r4, [pc, #0x4c]          ; 02244D84 4c409fe5
	mov      r5, #0                   ; 02244D88 0050a0e3
.loc_02244D8C:
	ldr      r0, [r4]                 ; 02244D8C 000094e5
	add      r0, r0, r5, lsl #2       ; 02244D90 050180e0
	ldr      r0, [r0, #0xec]          ; 02244D94 ec0090e5
	bl       Sub_0225C96C             ; 02244D98 f35e00eb
	add      r5, r5, #1               ; 02244D9C 015085e2
	cmp      r5, #4                   ; 02244DA0 040055e3
	blt      .loc_02244D8C            ; 02244DA4 f8ffffba
	ldr      r4, [pc, #0x28]          ; 02244DA8 28409fe5
	mov      r5, #0                   ; 02244DAC 0050a0e3
.loc_02244DB0:
	ldr      r0, [r4]                 ; 02244DB0 000094e5
	add      r0, r0, r5, lsl #2       ; 02244DB4 050180e0
	ldr      r0, [r0, #0x30]          ; 02244DB8 300090e5
	bl       Sub_0225C96C             ; 02244DBC ea5e00eb
	add      r5, r5, #1               ; 02244DC0 015085e2
	cmp      r5, #0x2f                ; 02244DC4 2f0055e3
	blt      .loc_02244DB0            ; 02244DC8 f8ffffba
	ldr      r0, [pc, #8]             ; 02244DCC 08009fe5
	bl       Sub_0225BE6C             ; 02244DD0 255c00eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02244DD4 f880bde8
	.word    0x02263F5C          ; 02244DD8
	.word    0x02263F5C          ; 02244DDC


Sub_02244DE0::
; Contains a loop
; arm at 0x02244DE0, 0x320 bytes
; calls: Sub_0225BE48, Sub_0225AD9C, Sub_0225ADC8, Memcpy_0225AA28, Memcpy_0225AC24, GfxMem_0225B384, Sub_0225B890, Sub_0225A850 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02244DE0 f84f2de9
	sub      sp, sp, #0x20            ; 02244DE4 20d04de2
	; ptr 0x0225FE7C
	ldr      r0, [pc, #0x2f4]         ; 02244DE8 f4029fe5
	mov      r3, #0x1c                ; 02244DEC 1c30a0e3
	ldrh     r5, [r0]                 ; 02244DF0 b050d0e1
	ldrh     r4, [r0, #2]             ; 02244DF4 b240d0e1
	mov      r2, #0x14                ; 02244DF8 1420a0e3
	mov      r0, #0x6c                ; 02244DFC 6c00a0e3
	mov      r1, #4                   ; 02244E00 0410a0e3
	strh     r5, [sp, #0x18]          ; 02244E04 b851cde1
	strh     r4, [sp, #0x1a]          ; 02244E08 ba41cde1
	strh     r3, [sp, #0x1c]          ; 02244E0C bc31cde1
	strh     r2, [sp, #0x1e]          ; 02244E10 be21cde1
	bl       Sub_0225BE48             ; 02244E14 0b5c00eb
	ldr      r8, [pc, #0x2c8]         ; 02244E18 c8829fe5
	mov      r5, #0                   ; 02244E1C 0050a0e3
	mov      r1, #0x1f                ; 02244E20 1f10a0e3
	str      r0, [r8]                 ; 02244E24 000088e5
	strb     r1, [r0, #0x60]          ; 02244E28 6010c0e5
	ldr      r0, [r8]                 ; 02244E2C 000098e5
	mov      r1, #1                   ; 02244E30 0110a0e3
	strb     r5, [r0, #0x63]          ; 02244E34 6350c0e5
	ldr      r0, [r8]                 ; 02244E38 000098e5
	ldr      r7, [pc, #0x2a8]         ; 02244E3C a8729fe5
	strb     r1, [r0, #0x66]          ; 02244E40 6610c0e5
	ldr      r0, [r8]                 ; 02244E44 000098e5
	mov      r6, r5                   ; 02244E48 0560a0e1
	strb     r1, [r0, #0x67]          ; 02244E4C 6710c0e5
	ldr      r0, [r8]                 ; 02244E50 000098e5
	mov      r4, #0x36                ; 02244E54 3640a0e3
	strb     r1, [r0, #0x68]          ; 02244E58 6810c0e5
.loc_02244E5C:
	mov      r0, r6                   ; 02244E5C 0600a0e1
	mov      r1, r4                   ; 02244E60 0410a0e1
	bl       Sub_0225AD9C             ; 02244E64 cc5700eb
	ldr      r1, [r8]                 ; 02244E68 001098e5
	add      r1, r1, r5, lsl #2       ; 02244E6C 051181e0
	str      r0, [r1, #0x10]          ; 02244E70 100081e5
	ldr      r0, [r8]                 ; 02244E74 000098e5
	add      r0, r0, r5, lsl #2       ; 02244E78 050180e0
	ldr      r1, [r0, #0x10]          ; 02244E7C 101090e5
	ldr      r0, [r1]                 ; 02244E80 000091e5
	and      r0, r0, r7               ; 02244E84 070000e0
	orr      r0, r0, #0x200           ; 02244E88 020c80e3
	str      r0, [r1]                 ; 02244E8C 000081e5
	ldr      r0, [r8]                 ; 02244E90 000098e5
	add      r0, r0, r5, lsl #2       ; 02244E94 050180e0
	ldr      r1, [r0, #0x10]          ; 02244E98 101090e5
	add      r5, r5, #1               ; 02244E9C 015085e2
	ldrh     r0, [r1, #4]             ; 02244EA0 b400d1e1
	cmp      r5, #0xa                 ; 02244EA4 0a0055e3
	bic      r0, r0, #0xc00           ; 02244EA8 030bc0e3
	orr      r0, r0, #0xc00           ; 02244EAC 030b80e3
	strh     r0, [r1, #4]             ; 02244EB0 b400c1e1
	blt      .loc_02244E5C            ; 02244EB4 e8ffffba
	; ptr 0x0225FD7A
	ldr      r4, [pc, #0x230]         ; 02244EB8 30429fe5
	ldr      r7, [pc, #0x224]         ; 02244EBC 24729fe5
	ldr      r5, [pc, #0x224]         ; 02244EC0 24529fe5
	mov      sb, #0                   ; 02244EC4 0090a0e3
.loc_02244EC8:
	ldrb     r1, [r4, r6]             ; 02244EC8 0610d4e7
	mov      r0, sb                   ; 02244ECC 0900a0e1
	bl       Sub_0225AD9C             ; 02244ED0 b15700eb
	ldr      r1, [r7]                 ; 02244ED4 001097e5
	add      r1, r1, r6, lsl #2       ; 02244ED8 061181e0
	str      r0, [r1, #0x38]          ; 02244EDC 380081e5
	ldr      r0, [r7]                 ; 02244EE0 000097e5
	add      r0, r0, r6, lsl #2       ; 02244EE4 060180e0
	ldr      r1, [r0, #0x38]          ; 02244EE8 381090e5
	ldr      r0, [r1]                 ; 02244EEC 000091e5
	and      r0, r0, r5               ; 02244EF0 050000e0
	orr      r0, r0, #0x200           ; 02244EF4 020c80e3
	str      r0, [r1]                 ; 02244EF8 000081e5
	ldr      r0, [r7]                 ; 02244EFC 000097e5
	add      r0, r0, r6, lsl #2       ; 02244F00 060180e0
	ldr      r1, [r0, #0x38]          ; 02244F04 381090e5
	add      r6, r6, #1               ; 02244F08 016086e2
	ldrh     r0, [r1, #4]             ; 02244F0C b400d1e1
	cmp      r6, #2                   ; 02244F10 020056e3
	bic      r0, r0, #0xc00           ; 02244F14 030bc0e3
	orr      r0, r0, #0xc00           ; 02244F18 030b80e3
	strh     r0, [r1, #4]             ; 02244F1C b400c1e1
	blt      .loc_02244EC8            ; 02244F20 e8ffffba
	; ptr 0x0225FD7C
	ldr      r8, [pc, #0x1c8]         ; 02244F24 c8819fe5
	ldr      r4, [pc, #0x1b8]         ; 02244F28 b8419fe5
	mov      sl, #0                   ; 02244F2C 00a0a0e3
	mov      r7, #1                   ; 02244F30 0170a0e3
	mvn      r6, #0                   ; 02244F34 0060e0e3
	mov      r5, #0x200               ; 02244F38 025ca0e3
	mov      fp, #3                   ; 02244F3C 03b0a0e3
.loc_02244F40:
	ldrb     r1, [r8, sb]             ; 02244F40 0910d8e7
	mov      r0, sl                   ; 02244F44 0a00a0e1
	mov      r2, r7                   ; 02244F48 0720a0e1
	bl       Sub_0225ADC8             ; 02244F4C 9d5700eb
	ldr      r2, [r4]                 ; 02244F50 002094e5
	mov      r1, r6                   ; 02244F54 0610a0e1
	add      r2, r2, sb, lsl #2       ; 02244F58 092182e0
	str      r0, [r2, #0x40]          ; 02244F5C 400082e5
	ldr      r0, [r4]                 ; 02244F60 000094e5
	mov      r2, r5                   ; 02244F64 0520a0e1
	add      r0, r0, sb, lsl #2       ; 02244F68 090180e0
	ldr      r0, [r0, #0x40]          ; 02244F6C 400090e5
	mov      r3, sl                   ; 02244F70 0a30a0e1
	bl       Memcpy_0225AA28          ; 02244F74 ab5600eb
	ldr      r0, [r4]                 ; 02244F78 000094e5
	mov      r1, r6                   ; 02244F7C 0610a0e1
	add      r0, r0, sb, lsl #2       ; 02244F80 090180e0
	ldr      r0, [r0, #0x40]          ; 02244F84 400090e5
	mov      r2, fp                   ; 02244F88 0b20a0e1
	bl       Memcpy_0225AC24          ; 02244F8C 245700eb
	add      sb, sb, #1               ; 02244F90 019089e2
	cmp      sb, #2                   ; 02244F94 020059e3
	blt      .loc_02244F40            ; 02244F98 e8ffffba
	ldr      r4, [pc, #0x144]         ; 02244F9C 44419fe5
	strh     sl, [sp, #0x12]          ; 02244FA0 b2a1cde1
.loc_02244FA4:
	add      r0, sp, #0x14            ; 02244FA4 14008de2
	mov      sb, #0                   ; 02244FA8 0090a0e3
	str      r0, [sp]                 ; 02244FAC 00008de5
	mov      r0, sb                   ; 02244FB0 0900a0e1
	mov      r3, sb                   ; 02244FB4 0930a0e1
	mov      r1, #0xc                 ; 02244FB8 0c10a0e3
	mov      r2, #4                   ; 02244FBC 0420a0e3
	str      sb, [sp, #4]             ; 02244FC0 04908de5
	bl       GfxMem_0225B384          ; 02244FC4 ee5800eb
	ldr      r1, [r4]                 ; 02244FC8 001094e5
	; ptr 0x0225FDB2
	ldr      r7, [pc, #0x124]         ; 02244FCC 24719fe5
	strh     sb, [sp, #0x18]          ; 02244FD0 b891cde1
	str      r0, [r1, sl, lsl #2]     ; 02244FD4 0a0181e7
	add      r8, sl, sl, lsl #1       ; 02244FD8 8a808ae0
	mov      r6, #2                   ; 02244FDC 0260a0e3
	mov      r5, #0x480               ; 02244FE0 125da0e3
	add      fp, sp, #0x10            ; 02244FE4 10b08de2
.loc_02244FE8:
	lsl      r0, r8, #1               ; 02244FE8 8800a0e1
	ldrh     r2, [r7, r0]             ; 02244FEC b02097e1
	ldrh     r0, [sp, #0x1e]          ; 02244FF0 be01dde1
	ldrh     r1, [sp, #0x18]          ; 02244FF4 b811dde1
	strh     r2, [sp, #0x10]          ; 02244FF8 b021cde1
	stm      sp, {r0, r6}             ; 02244FFC 41008de8
	str      r5, [sp, #8]             ; 02245000 08508de5
	str      fp, [sp, #0xc]           ; 02245004 0cb08de5
	ldr      r0, [r4]                 ; 02245008 000094e5
	ldrh     r2, [sp, #0x1a]          ; 0224500C ba21dde1
	ldrh     r3, [sp, #0x1c]          ; 02245010 bc31dde1
	ldr      r0, [r0, sl, lsl #2]     ; 02245014 0a0190e7
	bl       Sub_0225B890             ; 02245018 1c5a00eb
	ldrh     r0, [sp, #0x18]          ; 0224501C b801dde1
	add      sb, sb, #1               ; 02245020 019089e2
	cmp      sb, #3                   ; 02245024 030059e3
	add      r0, r0, #0x20            ; 02245028 200080e2
	strh     r0, [sp, #0x18]          ; 0224502C b801cde1
	add      r8, r8, #1               ; 02245030 018088e2
	blt      .loc_02244FE8            ; 02245034 ebffffba
	mov      r5, #0                   ; 02245038 0050a0e3
	ldr      r1, [sp, #0x14]          ; 0224503C 14109de5
	mov      r0, r5                   ; 02245040 0500a0e1
	mov      r2, r5                   ; 02245044 0520a0e1
	bl       Sub_0225A850             ; 02245048 005600eb
	ldr      r7, [pc, #0x94]          ; 0224504C 94709fe5
	ldr      r1, [r7]                 ; 02245050 001097e5
	add      r1, r1, sl, lsl #2       ; 02245054 0a1181e0
	add      sl, sl, #1               ; 02245058 01a08ae2
	str      r0, [r1, #0x48]          ; 0224505C 480081e5
	cmp      sl, #4                   ; 02245060 04005ae3
	blt      .loc_02244FA4            ; 02245064 ceffffba
	mov      r4, #1                   ; 02245068 0140a0e3
	mov      r0, r5                   ; 0224506C 0500a0e1
	mov      r2, r4                   ; 02245070 0420a0e1
	mov      r1, #0x44                ; 02245074 4410a0e3
	bl       Sub_0225ADC8             ; 02245078 525700eb
	ldr      r1, [r7]                 ; 0224507C 001097e5
	sub      r4, r4, #2               ; 02245080 024044e2
	str      r0, [r1, #0x58]          ; 02245084 580081e5
	ldr      r0, [r7]                 ; 02245088 000097e5
	mov      r1, r4                   ; 0224508C 0410a0e1
	ldr      r0, [r0, #0x58]          ; 02245090 580090e5
	mov      r3, r5                   ; 02245094 0530a0e1
	mov      r2, #0x200               ; 02245098 022ca0e3
	bl       Memcpy_0225AA28          ; 0224509C 615600eb
	ldr      r0, [r7]                 ; 022450A0 000097e5
	mov      r1, r4                   ; 022450A4 0410a0e1
	ldr      r0, [r0, #0x58]          ; 022450A8 580090e5
	mov      r2, r6                   ; 022450AC 0620a0e1
	bl       Memcpy_0225AC24          ; 022450B0 db5600eb
	mov      r0, r5                   ; 022450B4 0500a0e1
	; func pointer
	ldr      r1, [pc, #0x3c]          ; 022450B8 3c109fe5
	mov      r2, r5                   ; 022450BC 0520a0e1
	mov      r3, #0x78                ; 022450C0 7830a0e3
	bl       Sub_0225D0B4             ; 022450C4 fa5f00eb
	ldr      r2, [r7]                 ; 022450C8 002097e5
	mov      r1, #0xc0                ; 022450CC c010a0e3
	str      r0, [r2, #0x5c]          ; 022450D0 5c0082e5
	mov      r0, r5                   ; 022450D4 0500a0e1
	bl       Sub_02245AF8             ; 022450D8 860200eb
	add      sp, sp, #0x20            ; 022450DC 20d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022450E0 f88fbde8
	.word    0x0225FE7C          ; 022450E4
	.word    0x02263F60          ; 022450E8
	.word    0xC1FFFCFF          ; 022450EC
	.word    0x0225FD7A          ; 022450F0
	.word    0x0225FD7C          ; 022450F4
	.word    0x0225FDB2          ; 022450F8
	; func pointer -> Sub_0224519C
	.word    0x0224519C          ; 022450FC


Sub_02245100::
; General logic (not yet identified)
; arm at 0x02245100, 0x30 bytes
; calls: Sub_0225A994, Thunk_0225D150
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02245100 10402de9
	ldr      r4, [pc, #0x1c]          ; 02245104 1c409fe5
	ldr      r0, [r4]                 ; 02245108 000094e5
	ldr      r0, [r0, #0x58]          ; 0224510C 580090e5
	bl       Sub_0225A994             ; 02245110 1f5600eb
	ldr      r0, [r4]                 ; 02245114 000094e5
	; func pointer
	ldr      r1, [pc, #0xc]           ; 02245118 0c109fe5
	ldr      r0, [r0, #0x5c]          ; 0224511C 5c0090e5
	bl       Thunk_0225D150           ; 02245120 0a6000eb
	pop      {r4, pc}                 ; 02245124 1080bde8
	.word    0x02263F60          ; 02245128
	; func pointer -> Sub_02245F78
	.word    0x02245F78          ; 0224512C


Sub_02245130::
; Leaf function (calls nothing)
; arm at 0x02245130, 0x14 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02245130 08009fe5
	ldr      r0, [r0]                 ; 02245134 000090e5
	ldrb     r0, [r0, #0x60]          ; 02245138 6000d0e5
	bx       lr                       ; 0224513C 1eff2fe1
	.word    0x02263F60          ; 02245140


Sub_02245144::
; Leaf function (calls nothing)
; arm at 0x02245144, 0x14 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 02245144 08109fe5
	ldr      r1, [r1]                 ; 02245148 001091e5
	strb     r0, [r1, #0x66]          ; 0224514C 6600c1e5
	bx       lr                       ; 02245150 1eff2fe1
	.word    0x02263F60          ; 02245154


Sub_02245158::
; Leaf function (calls nothing)
; arm at 0x02245158, 0x14 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 02245158 08109fe5
	ldr      r1, [r1]                 ; 0224515C 001091e5
	strb     r0, [r1, #0x67]          ; 02245160 6700c1e5
	bx       lr                       ; 02245164 1eff2fe1
	.word    0x02263F60          ; 02245168


Sub_0224516C::
; Leaf function (calls nothing)
; arm at 0x0224516C, 0x14 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 0224516C 08109fe5
	ldr      r1, [r1]                 ; 02245170 001091e5
	strb     r0, [r1, #0x68]          ; 02245174 6800c1e5
	bx       lr                       ; 02245178 1eff2fe1
	.word    0x02263F60          ; 0224517C


Sub_02245180::
; Leaf function (calls nothing)
; arm at 0x02245180, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02245180 10009fe5
	ldr      r0, [r0]                 ; 02245184 000090e5
	cmp      r0, #0                   ; 02245188 000050e3
	movne    r0, #1                   ; 0224518C 0100a013
	moveq    r0, #0                   ; 02245190 0000a003
	bx       lr                       ; 02245194 1eff2fe1
	.word    0x02263F60          ; 02245198


Sub_0224519C::
; General logic (not yet identified)
; arm at 0x0224519C, 0x6C bytes
; calls: Sub_02245AF8, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0224519C 10402de9
	sub      sp, sp, #8               ; 022451A0 08d04de2
	ldr      r1, [pc, #0x54]          ; 022451A4 54109fe5
	mov      r4, r0                   ; 022451A8 0040a0e1
	ldr      r0, [r1]                 ; 022451AC 000091e5
	ldr      r0, [r0, #0x10]          ; 022451B0 100090e5
	ldr      r0, [r0]                 ; 022451B4 000090e5
	and      r0, r0, #0xff            ; 022451B8 ff0000e2
	sub      r1, r0, #0xc             ; 022451BC 0c1040e2
	cmp      r1, #0x4c                ; 022451C0 4c0051e3
	mov      r0, #0                   ; 022451C4 0000a0e3
	ble      .loc_022451D8            ; 022451C8 020000da
	bl       Sub_02245AF8             ; 022451CC 490200eb
	add      sp, sp, #8               ; 022451D0 08d08de2
	pop      {r4, pc}                 ; 022451D4 1080bde8
.loc_022451D8:
	mov      r1, #0x4c                ; 022451D8 4c10a0e3
	bl       Sub_02245AF8             ; 022451DC 450200eb
	mov      r0, #1                   ; 022451E0 0100a0e3
	mov      r1, #0xc0                ; 022451E4 c010a0e3
	bl       Sub_02245AF8             ; 022451E8 420200eb
	; func pointer
	ldr      r1, [pc, #0x10]          ; 022451EC 10109fe5
	mov      r0, r4                   ; 022451F0 0400a0e1
	bl       Thunk_0225D150           ; 022451F4 d55f00eb
	add      sp, sp, #8               ; 022451F8 08d08de2
	pop      {r4, pc}                 ; 022451FC 1080bde8
	.word    0x02263F60          ; 02245200
	; func pointer -> Sub_02245208
	.word    0x02245208          ; 02245204


Sub_02245208::
; General logic (not yet identified)
; arm at 0x02245208, 0x6C bytes
; calls: Sub_02245AF8, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02245208 10402de9
	sub      sp, sp, #8               ; 0224520C 08d04de2
	ldr      r1, [pc, #0x54]          ; 02245210 54109fe5
	mov      r4, r0                   ; 02245214 0040a0e1
	ldr      r0, [r1]                 ; 02245218 000091e5
	ldr      r0, [r0, #0x1c]          ; 0224521C 1c0090e5
	ldr      r0, [r0]                 ; 02245220 000090e5
	and      r0, r0, #0xff            ; 02245224 ff0000e2
	sub      r1, r0, #0xc             ; 02245228 0c1040e2
	cmp      r1, #0x63                ; 0224522C 630051e3
	mov      r0, #1                   ; 02245230 0100a0e3
	ble      .loc_02245244            ; 02245234 020000da
	bl       Sub_02245AF8             ; 02245238 2e0200eb
	add      sp, sp, #8               ; 0224523C 08d08de2
	pop      {r4, pc}                 ; 02245240 1080bde8
.loc_02245244:
	mov      r1, #0x63                ; 02245244 6310a0e3
	bl       Sub_02245AF8             ; 02245248 2a0200eb
	mov      r0, #2                   ; 0224524C 0200a0e3
	mov      r1, #0xc0                ; 02245250 c010a0e3
	bl       Sub_02245AF8             ; 02245254 270200eb
	; func pointer
	ldr      r1, [pc, #0x10]          ; 02245258 10109fe5
	mov      r0, r4                   ; 0224525C 0400a0e1
	bl       Thunk_0225D150           ; 02245260 ba5f00eb
	add      sp, sp, #8               ; 02245264 08d08de2
	pop      {r4, pc}                 ; 02245268 1080bde8
	.word    0x02263F60          ; 0224526C
	; func pointer -> Sub_02245274
	.word    0x02245274          ; 02245270


Sub_02245274::
; General logic (not yet identified)
; arm at 0x02245274, 0x6C bytes
; calls: Sub_02245AF8, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02245274 10402de9
	sub      sp, sp, #8               ; 02245278 08d04de2
	ldr      r1, [pc, #0x54]          ; 0224527C 54109fe5
	mov      r4, r0                   ; 02245280 0040a0e1
	ldr      r0, [r1]                 ; 02245284 000091e5
	ldr      r0, [r0, #0x28]          ; 02245288 280090e5
	ldr      r0, [r0]                 ; 0224528C 000090e5
	and      r0, r0, #0xff            ; 02245290 ff0000e2
	sub      r1, r0, #0xc             ; 02245294 0c1040e2
	cmp      r1, #0x7a                ; 02245298 7a0051e3
	mov      r0, #2                   ; 0224529C 0200a0e3
	ble      .loc_022452B0            ; 022452A0 020000da
	bl       Sub_02245AF8             ; 022452A4 130200eb
	add      sp, sp, #8               ; 022452A8 08d08de2
	pop      {r4, pc}                 ; 022452AC 1080bde8
.loc_022452B0:
	mov      r1, #0x7a                ; 022452B0 7a10a0e3
	bl       Sub_02245AF8             ; 022452B4 0f0200eb
	mov      r0, #3                   ; 022452B8 0300a0e3
	mov      r1, #0xc0                ; 022452BC c010a0e3
	bl       Sub_02245AF8             ; 022452C0 0c0200eb
	; func pointer
	ldr      r1, [pc, #0x10]          ; 022452C4 10109fe5
	mov      r0, r4                   ; 022452C8 0400a0e1
	bl       Thunk_0225D150           ; 022452CC 9f5f00eb
	add      sp, sp, #8               ; 022452D0 08d08de2
	pop      {r4, pc}                 ; 022452D4 1080bde8
	.word    0x02263F60          ; 022452D8
	; func pointer -> Sub_022452E0
	.word    0x022452E0          ; 022452DC


Sub_022452E0::
; General logic (not yet identified)
; arm at 0x022452E0, 0x6C bytes
; calls: Sub_02245AF8, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 022452E0 10402de9
	sub      sp, sp, #8               ; 022452E4 08d04de2
	ldr      r1, [pc, #0x54]          ; 022452E8 54109fe5
	mov      r4, r0                   ; 022452EC 0040a0e1
	ldr      r0, [r1]                 ; 022452F0 000091e5
	ldr      r0, [r0, #0x34]          ; 022452F4 340090e5
	ldr      r0, [r0]                 ; 022452F8 000090e5
	and      r0, r0, #0xff            ; 022452FC ff0000e2
	sub      r1, r0, #0xc             ; 02245300 0c1040e2
	cmp      r1, #0x91                ; 02245304 910051e3
	mov      r0, #3                   ; 02245308 0300a0e3
	ble      .loc_0224531C            ; 0224530C 020000da
	bl       Sub_02245AF8             ; 02245310 f80100eb
	add      sp, sp, #8               ; 02245314 08d08de2
	pop      {r4, pc}                 ; 02245318 1080bde8
.loc_0224531C:
	mov      r1, #0x91                ; 0224531C 9110a0e3
	bl       Sub_02245AF8             ; 02245320 f40100eb
	mov      r0, #4                   ; 02245324 0400a0e3
	mov      r1, #0xc0                ; 02245328 c010a0e3
	bl       Sub_02245AF8             ; 0224532C f10100eb
	; func pointer
	ldr      r1, [pc, #0x10]          ; 02245330 10109fe5
	mov      r0, r4                   ; 02245334 0400a0e1
	bl       Thunk_0225D150           ; 02245338 845f00eb
	add      sp, sp, #8               ; 0224533C 08d08de2
	pop      {r4, pc}                 ; 02245340 1080bde8
	.word    0x02263F60          ; 02245344
	; func pointer -> Sub_0224534C
	.word    0x0224534C          ; 02245348


Sub_0224534C::
; General logic (not yet identified)
; arm at 0x0224534C, 0x74 bytes
; calls: Sub_0225AC84, Sub_02245AF8, Sub_02245E40, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0224534C 10402de9
	sub      sp, sp, #8               ; 02245350 08d04de2
	ldr      r1, [pc, #0x5c]          ; 02245354 5c109fe5
	mov      r4, r0                   ; 02245358 0040a0e1
	ldr      r0, [r1]                 ; 0224535C 000091e5
	add      r2, sp, #4               ; 02245360 04208de2
	ldr      r0, [r0, #0x40]          ; 02245364 400090e5
	add      r3, sp, #0               ; 02245368 00308de2
	mov      r1, #0                   ; 0224536C 0010a0e3
	bl       Sub_0225AC84             ; 02245370 435600eb
	ldr      r0, [sp]                 ; 02245374 00009de5
	sub      r1, r0, #0xc             ; 02245378 0c1040e2
	str      r1, [sp]                 ; 0224537C 00108de5
	cmp      r1, #0xaa                ; 02245380 aa0051e3
	mov      r0, #4                   ; 02245384 0400a0e3
	ble      .loc_02245398            ; 02245388 020000da
	bl       Sub_02245AF8             ; 0224538C d90100eb
	add      sp, sp, #8               ; 02245390 08d08de2
	pop      {r4, pc}                 ; 02245394 1080bde8
.loc_02245398:
	mov      r1, #0xaa                ; 02245398 aa10a0e3
	bl       Sub_02245AF8             ; 0224539C d50100eb
	bl       Sub_02245E40             ; 022453A0 a60200eb
	; func pointer
	ldr      r1, [pc, #0x10]          ; 022453A4 10109fe5
	mov      r0, r4                   ; 022453A8 0400a0e1
	bl       Thunk_0225D150           ; 022453AC 675f00eb
	add      sp, sp, #8               ; 022453B0 08d08de2
	pop      {r4, pc}                 ; 022453B4 1080bde8
	.word    0x02263F60          ; 022453B8
	; func pointer -> Sub_022453C0
	.word    0x022453C0          ; 022453BC


Sub_022453C0::
; General logic (not yet identified)
; arm at 0x022453C0, 0x18 bytes
; calls: Sub_022453D8, WifiSetup_02245588, Sub_02245748, WifiSetup_02245964
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022453C0 08402de9
	bl       Sub_022453D8             ; 022453C4 030000eb
	bl       WifiSetup_02245588       ; 022453C8 6e0000eb
	bl       Sub_02245748             ; 022453CC dd0000eb
	bl       WifiSetup_02245964       ; 022453D0 630100eb
	pop      {r3, pc}                 ; 022453D4 0880bde8


Sub_022453D8::
; Contains a loop
; arm at 0x022453D8, 0x1B0 bytes
; calls: Sub_0225C3A0, Sub_0225BA40, Sub_022559E0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 022453D8 f0412de9
	sub      sp, sp, #8               ; 022453DC 08d04de2
	; ptr 0x02260498
	ldr      r0, [pc, #0x180]         ; 022453E0 80019fe5
	ldr      r5, [pc, #0x180]         ; 022453E4 80519fe5
	bl       Sub_0225C3A0             ; 022453E8 ec5b00eb
	cmp      r0, #0                   ; 022453EC 000050e3
	addeq    sp, sp, #8               ; 022453F0 08d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 022453F4 f081bd08
	ldr      r0, [r5]                 ; 022453F8 000095e5
	mvn      r1, #0                   ; 022453FC 0010e0e3
	; ptr 0x0225FDCC
	ldr      r8, [pc, #0x168]         ; 02245400 68819fe5
	; ptr 0x0225FD86
	ldr      r7, [pc, #0x168]         ; 02245404 68719fe5
	strb     r1, [r0, #0x61]          ; 02245408 6110c0e5
	mov      r4, #0                   ; 0224540C 0040a0e3
	add      r6, sp, #0               ; 02245410 00608de2
.loc_02245414:
	mov      r1, r7                   ; 02245414 0710a0e1
	mov      r2, r6                   ; 02245418 0620a0e1
	add      r0, r8, r4, lsl #2       ; 0224541C 040188e0
	bl       Sub_0225BA40             ; 02245420 865900eb
	mov      r0, r6                   ; 02245424 0600a0e1
	bl       Sub_0225C3A0             ; 02245428 dc5b00eb
	cmp      r0, #0                   ; 0224542C 000050e3
	beq      .loc_0224546C            ; 02245430 0d00000a
	ldr      r0, [r5]                 ; 02245434 000095e5
	ldrb     r0, [r0, #0x67]          ; 02245438 6700d0e5
	cmp      r0, #0                   ; 0224543C 000050e3
	bne      .loc_02245454            ; 02245440 0300001a
	mov      r0, #9                   ; 02245444 0900a0e3
	bl       Sub_022559E0             ; 02245448 644100eb
	add      sp, sp, #8               ; 0224544C 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02245450 f081bde8
.loc_02245454:
	mov      r0, #0                   ; 02245454 0000a0e3
	bl       Sub_022559E0             ; 02245458 604100eb
	ldr      r0, [r5]                 ; 0224545C 000095e5
	add      sp, sp, #8               ; 02245460 08d08de2
	strb     r4, [r0, #0x61]          ; 02245464 6140c0e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02245468 f081bde8
.loc_0224546C:
	add      r4, r4, #1               ; 0224546C 014084e2
	cmp      r4, #0xa                 ; 02245470 0a0054e3
	blt      .loc_02245414            ; 02245474 e6ffffba
	; ptr 0x0225FD96
	ldr      r8, [pc, #0xf8]          ; 02245478 f8809fe5
	; ptr 0x0225FD8E
	ldr      r7, [pc, #0xf8]          ; 0224547C f8709fe5
	mov      r4, #0                   ; 02245480 0040a0e3
	add      r6, sp, #0               ; 02245484 00608de2
.loc_02245488:
	mov      r1, r7                   ; 02245488 0710a0e1
	mov      r2, r6                   ; 0224548C 0620a0e1
	add      r0, r8, r4, lsl #2       ; 02245490 040188e0
	bl       Sub_0225BA40             ; 02245494 695900eb
	mov      r0, r6                   ; 02245498 0600a0e1
	bl       Sub_0225C3A0             ; 0224549C bf5b00eb
	cmp      r0, #0                   ; 022454A0 000050e3
	beq      .loc_022454FC            ; 022454A4 1400000a
	cmp      r4, #0                   ; 022454A8 000054e3
	ldreq    r0, [r5]                 ; 022454AC 00009505
	ldrbeq   r0, [r0, #0x66]          ; 022454B0 6600d005
	cmpeq    r0, #0                   ; 022454B4 00005003
	beq      .loc_022454D0            ; 022454B8 0400000a
	cmp      r4, #1                   ; 022454BC 010054e3
	ldreq    r0, [r5]                 ; 022454C0 00009505
	ldrbeq   r0, [r0, #0x68]          ; 022454C4 6800d005
	cmpeq    r0, #0                   ; 022454C8 00005003
	bne      .loc_022454E0            ; 022454CC 0300001a
.loc_022454D0:
	mov      r0, #9                   ; 022454D0 0900a0e3
	bl       Sub_022559E0             ; 022454D4 414100eb
	add      sp, sp, #8               ; 022454D8 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 022454DC f081bde8
.loc_022454E0:
	mov      r0, #0                   ; 022454E0 0000a0e3
	bl       Sub_022559E0             ; 022454E4 3d4100eb
	ldr      r0, [r5]                 ; 022454E8 000095e5
	add      r1, r4, #0xa             ; 022454EC 0a1084e2
	strb     r1, [r0, #0x61]          ; 022454F0 6110c0e5
	add      sp, sp, #8               ; 022454F4 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 022454F8 f081bde8
.loc_022454FC:
	add      r4, r4, #1               ; 022454FC 014084e2
	cmp      r4, #2                   ; 02245500 020054e3
	blt      .loc_02245488            ; 02245504 dfffffba
	; ptr 0x0225FD9E
	ldr      r7, [pc, #0x70]          ; 02245508 70709fe5
	; ptr 0x0225FD92
	ldr      r6, [pc, #0x70]          ; 0224550C 70609fe5
	mov      r8, #0                   ; 02245510 0080a0e3
	add      r4, sp, #0               ; 02245514 00408de2
.loc_02245518:
	mov      r1, r6                   ; 02245518 0610a0e1
	mov      r2, r4                   ; 0224551C 0420a0e1
	add      r0, r7, r8, lsl #2       ; 02245520 080187e0
	bl       Sub_0225BA40             ; 02245524 455900eb
	mov      r0, r4                   ; 02245528 0400a0e1
	bl       Sub_0225C3A0             ; 0224552C 9b5b00eb
	cmp      r0, #0                   ; 02245530 000050e3
	beq      .loc_02245554            ; 02245534 0600000a
	mov      r0, #0                   ; 02245538 0000a0e3
	bl       Sub_022559E0             ; 0224553C 274100eb
	ldr      r0, [r5]                 ; 02245540 000095e5
	add      r1, r8, #0xc             ; 02245544 0c1088e2
	strb     r1, [r0, #0x61]          ; 02245548 6110c0e5
	add      sp, sp, #8               ; 0224554C 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02245550 f081bde8
.loc_02245554:
	add      r8, r8, #1               ; 02245554 018088e2
	cmp      r8, #2                   ; 02245558 020058e3
	blt      .loc_02245518            ; 0224555C edffffba
	add      sp, sp, #8               ; 02245560 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02245564 f081bde8
	.word    0x02260498          ; 02245568
	.word    0x02263F60          ; 0224556C
	.word    0x0225FDCC          ; 02245570
	.word    0x0225FD86          ; 02245574
	.word    0x0225FD96          ; 02245578
	.word    0x0225FD8E          ; 0224557C
	.word    0x0225FD9E          ; 02245580
	.word    0x0225FD92          ; 02245584


WifiSetup_02245588::
; References strings: "7894561230"
; Contains a loop
; arm at 0x02245588, 0x1C0 bytes
; calls: Sub_0225C4B0, Sub_0225BA40, Sub_02245E40
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02245588 f8402de9
	sub      sp, sp, #8               ; 0224558C 08d04de2
	ldr      r1, [pc, #0x184]         ; 02245590 84119fe5
	; ptr 0x02260498
	ldr      r0, [pc, #0x184]         ; 02245594 84019fe5
	ldr      r1, [r1]                 ; 02245598 001091e5
	mov      r4, #0                   ; 0224559C 0040a0e3
	strb     r4, [r1, #0x60]          ; 022455A0 6040c1e5
	bl       Sub_0225C4B0             ; 022455A4 c15b00eb
	cmp      r0, #0                   ; 022455A8 000050e3
	addeq    sp, sp, #8               ; 022455AC 08d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 022455B0 f880bd08
	; ptr 0x0225FDCC
	ldr      r7, [pc, #0x168]         ; 022455B4 68719fe5
	; ptr 0x0225FD86
	ldr      r6, [pc, #0x168]         ; 022455B8 68619fe5
	add      r5, sp, #0               ; 022455BC 00508de2
.loc_022455C0:
	mov      r1, r6                   ; 022455C0 0610a0e1
	mov      r2, r5                   ; 022455C4 0520a0e1
	add      r0, r7, r4, lsl #2       ; 022455C8 040187e0
	bl       Sub_0225BA40             ; 022455CC 1b5900eb
	mov      r0, r5                   ; 022455D0 0500a0e1
	bl       Sub_0225C4B0             ; 022455D4 b55b00eb
	cmp      r0, #0                   ; 022455D8 000050e3
	beq      .loc_02245618            ; 022455DC 0d00000a
	ldr      r0, [pc, #0x134]         ; 022455E0 34019fe5
	ldr      r2, [r0]                 ; 022455E4 002090e5
	ldrsb    r1, [r2, #0x61]          ; 022455E8 d116d2e1
	cmp      r1, r4                   ; 022455EC 040051e1
	addne    sp, sp, #8               ; 022455F0 08d08d12
	popne    {r3, r4, r5, r6, r7, pc} ; 022455F4 f880bd18
	; string "7894561230"
	ldr      r1, [pc, #0x12c]         ; 022455F8 2c119fe5
	ldrb     r1, [r1, r4]             ; 022455FC 0410d1e7
	strb     r1, [r2, #0x60]          ; 02245600 6010c2e5
	ldr      r0, [r0]                 ; 02245604 000090e5
	strb     r4, [r0, #0x63]          ; 02245608 6340c0e5
	bl       Sub_02245E40             ; 0224560C 0b0200eb
	add      sp, sp, #8               ; 02245610 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02245614 f880bde8
.loc_02245618:
	add      r4, r4, #1               ; 02245618 014084e2
	cmp      r4, #0xa                 ; 0224561C 0a0054e3
	blt      .loc_022455C0            ; 02245620 e6ffffba
	; ptr 0x0225FD96
	ldr      r7, [pc, #0x104]         ; 02245624 04719fe5
	; ptr 0x0225FD8E
	ldr      r6, [pc, #0x104]         ; 02245628 04619fe5
	mov      r4, #0                   ; 0224562C 0040a0e3
	add      r5, sp, #0               ; 02245630 00508de2
.loc_02245634:
	mov      r1, r6                   ; 02245634 0610a0e1
	mov      r2, r5                   ; 02245638 0520a0e1
	add      r0, r7, r4, lsl #2       ; 0224563C 040187e0
	bl       Sub_0225BA40             ; 02245640 fe5800eb
	mov      r0, r5                   ; 02245644 0500a0e1
	bl       Sub_0225C4B0             ; 02245648 985b00eb
	cmp      r0, #0                   ; 0224564C 000050e3
	beq      .loc_02245690            ; 02245650 0e00000a
	ldr      r0, [pc, #0xc0]          ; 02245654 c0009fe5
	add      r2, r4, #0xa             ; 02245658 0a2084e2
	ldr      r3, [r0]                 ; 0224565C 003090e5
	ldrsb    r1, [r3, #0x61]          ; 02245660 d116d3e1
	cmp      r1, r2                   ; 02245664 020051e1
	addne    sp, sp, #8               ; 02245668 08d08d12
	popne    {r3, r4, r5, r6, r7, pc} ; 0224566C f880bd18
	; ptr 0x0225FD83
	ldr      r1, [pc, #0xc0]          ; 02245670 c0109fe5
	ldrb     r1, [r1, r4]             ; 02245674 0410d1e7
	strb     r1, [r3, #0x60]          ; 02245678 6010c3e5
	ldr      r0, [r0]                 ; 0224567C 000090e5
	strb     r2, [r0, #0x63]          ; 02245680 6320c0e5
	bl       Sub_02245E40             ; 02245684 ed0100eb
	add      sp, sp, #8               ; 02245688 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0224568C f880bde8
.loc_02245690:
	add      r4, r4, #1               ; 02245690 014084e2
	cmp      r4, #2                   ; 02245694 020054e3
	blt      .loc_02245634            ; 02245698 e5ffffba
	; ptr 0x0225FD9E
	ldr      r7, [pc, #0x98]          ; 0224569C 98709fe5
	; ptr 0x0225FD92
	ldr      r6, [pc, #0x98]          ; 022456A0 98609fe5
	mov      r4, #0                   ; 022456A4 0040a0e3
	add      r5, sp, #0               ; 022456A8 00508de2
.loc_022456AC:
	mov      r1, r6                   ; 022456AC 0610a0e1
	mov      r2, r5                   ; 022456B0 0520a0e1
	add      r0, r7, r4, lsl #2       ; 022456B4 040187e0
	bl       Sub_0225BA40             ; 022456B8 e05800eb
	mov      r0, r5                   ; 022456BC 0500a0e1
	bl       Sub_0225C4B0             ; 022456C0 7a5b00eb
	cmp      r0, #0                   ; 022456C4 000050e3
	beq      .loc_02245708            ; 022456C8 0e00000a
	ldr      r0, [pc, #0x48]          ; 022456CC 48009fe5
	add      r2, r4, #0xc             ; 022456D0 0c2084e2
	ldr      r3, [r0]                 ; 022456D4 003090e5
	ldrsb    r1, [r3, #0x61]          ; 022456D8 d116d3e1
	cmp      r1, r2                   ; 022456DC 020051e1
	addne    sp, sp, #8               ; 022456E0 08d08d12
	popne    {r3, r4, r5, r6, r7, pc} ; 022456E4 f880bd18
	; ptr 0x0225FD80
	ldr      r1, [pc, #0x54]          ; 022456E8 54109fe5
	ldrb     r1, [r1, r4]             ; 022456EC 0410d1e7
	strb     r1, [r3, #0x60]          ; 022456F0 6010c3e5
	ldr      r0, [r0]                 ; 022456F4 000090e5
	strb     r2, [r0, #0x63]          ; 022456F8 6320c0e5
	bl       Sub_02245E40             ; 022456FC cf0100eb
	add      sp, sp, #8               ; 02245700 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02245704 f880bde8
.loc_02245708:
	add      r4, r4, #1               ; 02245708 014084e2
	cmp      r4, #2                   ; 0224570C 020054e3
	blt      .loc_022456AC            ; 02245710 e5ffffba
	add      sp, sp, #8               ; 02245714 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02245718 f880bde8
	.word    0x02263F60          ; 0224571C
	.word    0x02260498          ; 02245720
	.word    0x0225FDCC          ; 02245724
	.word    0x0225FD86          ; 02245728
	; ptr to string "7894561230"
	.word    0x0225FDA6          ; 0224572C
	.word    0x0225FD96          ; 02245730
	.word    0x0225FD8E          ; 02245734
	.word    0x0225FD83          ; 02245738
	.word    0x0225FD9E          ; 0224573C
	.word    0x0225FD92          ; 02245740
	.word    0x0225FD80          ; 02245744


Sub_02245748::
; Contains a loop
; arm at 0x02245748, 0x1D8 bytes
; calls: Sub_0225C318, Sub_0225BA40, Sub_02245920, Sub_022559E0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02245748 f8402de9
	sub      sp, sp, #8               ; 0224574C 08d04de2
	; ptr 0x02260498
	ldr      r0, [pc, #0x1a8]         ; 02245750 a8019fe5
	bl       Sub_0225C318             ; 02245754 ef5a00eb
	cmp      r0, #0                   ; 02245758 000050e3
	beq      .loc_022458E0            ; 0224575C 5f00000a
	; ptr 0x0225FDCC
	ldr      r6, [pc, #0x19c]         ; 02245760 9c619fe5
	; ptr 0x0225FD86
	ldr      r5, [pc, #0x19c]         ; 02245764 9c519fe5
	mov      r7, #0                   ; 02245768 0070a0e3
	add      r4, sp, #0               ; 0224576C 00408de2
.loc_02245770:
	mov      r1, r5                   ; 02245770 0510a0e1
	mov      r2, r4                   ; 02245774 0420a0e1
	add      r0, r6, r7, lsl #2       ; 02245778 070186e0
	bl       Sub_0225BA40             ; 0224577C af5800eb
	mov      r0, r4                   ; 02245780 0400a0e1
	bl       Sub_0225C318             ; 02245784 e35a00eb
	cmp      r0, #0                   ; 02245788 000050e3
	beq      .loc_022457AC            ; 0224578C 0600000a
	ldr      r0, [pc, #0x174]         ; 02245790 74019fe5
	ldr      r0, [r0]                 ; 02245794 000090e5
	ldrsb    r0, [r0, #0x61]          ; 02245798 d106d0e1
	cmp      r0, r7                   ; 0224579C 070050e1
	bne      .loc_022458E0            ; 022457A0 4e00001a
	mov      r0, r7                   ; 022457A4 0700a0e1
	b        .loc_022458E4            ; 022457A8 4d0000ea
.loc_022457AC:
	add      r7, r7, #1               ; 022457AC 017087e2
	cmp      r7, #0xa                 ; 022457B0 0a0057e3
	blt      .loc_02245770            ; 022457B4 edffffba
	; ptr 0x0225FD96
	ldr      r6, [pc, #0x150]         ; 022457B8 50619fe5
	; ptr 0x0225FD8E
	ldr      r5, [pc, #0x150]         ; 022457BC 50519fe5
	mov      r7, #0                   ; 022457C0 0070a0e3
	add      r4, sp, #0               ; 022457C4 00408de2
.loc_022457C8:
	mov      r1, r5                   ; 022457C8 0510a0e1
	mov      r2, r4                   ; 022457CC 0420a0e1
	add      r0, r6, r7, lsl #2       ; 022457D0 070186e0
	bl       Sub_0225BA40             ; 022457D4 995800eb
	mov      r0, r4                   ; 022457D8 0400a0e1
	bl       Sub_0225C318             ; 022457DC cd5a00eb
	cmp      r0, #0                   ; 022457E0 000050e3
	beq      .loc_0224587C            ; 022457E4 2400000a
	ldr      r4, [pc, #0x11c]         ; 022457E8 1c419fe5
	add      r0, r7, #0xa             ; 022457EC 0a0087e2
	ldr      r1, [r4]                 ; 022457F0 001094e5
	ldrsb    r1, [r1, #0x61]          ; 022457F4 d116d1e1
	cmp      r1, r0                   ; 022457F8 000051e1
	bne      .loc_022458E0            ; 022457FC 3700001a
	bl       Sub_02245920             ; 02245800 460000eb
	cmp      r7, #0                   ; 02245804 000057e3
	bne      .loc_022458E8            ; 02245808 3600001a
	ldr      r1, [r4]                 ; 0224580C 001094e5
	ldrb     r0, [r1, #0x65]          ; 02245810 6500d1e5
	add      r0, r0, #1               ; 02245814 010080e2
	strb     r0, [r1, #0x65]          ; 02245818 6500c1e5
	ldr      r1, [r4]                 ; 0224581C 001094e5
	ldrb     r0, [r1, #0x65]          ; 02245820 6500d1e5
	cmp      r0, #0x28                ; 02245824 280050e3
	addlo    sp, sp, #8               ; 02245828 08d08d32
	poplo    {r3, r4, r5, r6, r7, pc} ; 0224582C f880bd38
	ldrb     r0, [r1, #0x66]          ; 02245830 6600d1e5
	cmp      r0, #0                   ; 02245834 000050e3
	bne      .loc_0224585C            ; 02245838 0700001a
	mov      r5, #9                   ; 0224583C 0950a0e3
	mov      r0, r5                   ; 02245840 0500a0e1
	bl       Sub_022559E0             ; 02245844 654000eb
	ldr      r0, [r4]                 ; 02245848 000094e5
	sub      r1, r5, #0xa             ; 0224584C 0a1045e2
	strb     r1, [r0, #0x61]          ; 02245850 6110c0e5
	add      sp, sp, #8               ; 02245854 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02245858 f880bde8
.loc_0224585C:
	mov      r0, #0x10                ; 0224585C 1000a0e3
	strb     r0, [r1, #0x60]          ; 02245860 6000c1e5
	ldr      r1, [r4]                 ; 02245864 001094e5
	add      sp, sp, #8               ; 02245868 08d08de2
	ldrb     r0, [r1, #0x65]          ; 0224586C 6500d1e5
	sub      r0, r0, #7               ; 02245870 070040e2
	strb     r0, [r1, #0x65]          ; 02245874 6500c1e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02245878 f880bde8
.loc_0224587C:
	add      r7, r7, #1               ; 0224587C 017087e2
	cmp      r7, #2                   ; 02245880 020057e3
	blt      .loc_022457C8            ; 02245884 cfffffba
	; ptr 0x0225FD9E
	ldr      r6, [pc, #0x88]          ; 02245888 88609fe5
	; ptr 0x0225FD92
	ldr      r5, [pc, #0x88]          ; 0224588C 88509fe5
	mov      r7, #0                   ; 02245890 0070a0e3
	add      r4, sp, #0               ; 02245894 00408de2
.loc_02245898:
	mov      r1, r5                   ; 02245898 0510a0e1
	mov      r2, r4                   ; 0224589C 0420a0e1
	add      r0, r6, r7, lsl #2       ; 022458A0 070186e0
	bl       Sub_0225BA40             ; 022458A4 655800eb
	mov      r0, r4                   ; 022458A8 0400a0e1
	bl       Sub_0225C318             ; 022458AC 995a00eb
	cmp      r0, #0                   ; 022458B0 000050e3
	beq      .loc_022458D4            ; 022458B4 0600000a
	ldr      r1, [pc, #0x4c]          ; 022458B8 4c109fe5
	add      r0, r7, #0xc             ; 022458BC 0c0087e2
	ldr      r1, [r1]                 ; 022458C0 001091e5
	ldrsb    r1, [r1, #0x61]          ; 022458C4 d116d1e1
	cmp      r1, r0                   ; 022458C8 000051e1
	bne      .loc_022458E0            ; 022458CC 0300001a
	b        .loc_022458E4            ; 022458D0 030000ea
.loc_022458D4:
	add      r7, r7, #1               ; 022458D4 017087e2
	cmp      r7, #2                   ; 022458D8 020057e3
	blt      .loc_02245898            ; 022458DC edffffba
.loc_022458E0:
	mvn      r0, #0                   ; 022458E0 0000e0e3
.loc_022458E4:
	bl       Sub_02245920             ; 022458E4 0d0000eb
.loc_022458E8:
	ldr      r0, [pc, #0x1c]          ; 022458E8 1c009fe5
	mov      r1, #0                   ; 022458EC 0010a0e3
	ldr      r0, [r0]                 ; 022458F0 000090e5
	strb     r1, [r0, #0x65]          ; 022458F4 6510c0e5
	add      sp, sp, #8               ; 022458F8 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 022458FC f880bde8
	.word    0x02260498          ; 02245900
	.word    0x0225FDCC          ; 02245904
	.word    0x0225FD86          ; 02245908
	.word    0x02263F60          ; 0224590C
	.word    0x0225FD96          ; 02245910
	.word    0x0225FD8E          ; 02245914
	.word    0x0225FD9E          ; 02245918
	.word    0x0225FD92          ; 0224591C


Sub_02245920::
; General logic (not yet identified)
; arm at 0x02245920, 0x44 bytes
; calls: Sub_02245D78
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02245920 38402de9
	ldr      r4, [pc, #0x34]          ; 02245924 34409fe5
	mov      r5, r0                   ; 02245928 0050a0e1
	ldr      r1, [r4]                 ; 0224592C 001094e5
	ldrsb    r1, [r1, #0x62]          ; 02245930 d216d1e1
	cmp      r5, r1                   ; 02245934 010055e1
	popeq    {r3, r4, r5, pc}         ; 02245938 3880bd08
	mov      r1, #1                   ; 0224593C 0110a0e3
	bl       Sub_02245D78             ; 02245940 0c0100eb
	ldr      r0, [r4]                 ; 02245944 000094e5
	mov      r1, #0                   ; 02245948 0010a0e3
	ldrsb    r0, [r0, #0x62]          ; 0224594C d206d0e1
	bl       Sub_02245D78             ; 02245950 080100eb
	ldr      r0, [r4]                 ; 02245954 000094e5
	strb     r5, [r0, #0x62]          ; 02245958 6250c0e5
	pop      {r3, r4, r5, pc}         ; 0224595C 3880bde8
	.word    0x02263F60          ; 02245960


WifiSetup_02245964::
; References strings: "7894561230"
; arm at 0x02245964, 0x194 bytes
; calls: Sub_0225C298, WifiSub_02245ED0, Sub_0225C258, Sub_022559E0, Sub_0225C2D8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02245964 10402de9
	mov      r0, #0x20                ; 02245968 2000a0e3
	bl       Sub_0225C298             ; 0224596C 495a00eb
	cmp      r0, #0                   ; 02245970 000050e3
	beq      .loc_02245980            ; 02245974 0100000a
	mov      r0, #0                   ; 02245978 0000a0e3
	bl       WifiSub_02245ED0         ; 0224597C 530100eb
.loc_02245980:
	mov      r0, #0x40                ; 02245980 4000a0e3
	bl       Sub_0225C298             ; 02245984 435a00eb
	cmp      r0, #0                   ; 02245988 000050e3
	beq      .loc_02245998            ; 0224598C 0100000a
	mov      r0, #1                   ; 02245990 0100a0e3
	bl       WifiSub_02245ED0         ; 02245994 4d0100eb
.loc_02245998:
	mov      r0, #0x10                ; 02245998 1000a0e3
	bl       Sub_0225C298             ; 0224599C 3d5a00eb
	cmp      r0, #0                   ; 022459A0 000050e3
	beq      .loc_022459B0            ; 022459A4 0100000a
	mov      r0, #2                   ; 022459A8 0200a0e3
	bl       WifiSub_02245ED0         ; 022459AC 470100eb
.loc_022459B0:
	mov      r0, #0x80                ; 022459B0 8000a0e3
	bl       Sub_0225C298             ; 022459B4 375a00eb
	cmp      r0, #0                   ; 022459B8 000050e3
	beq      .loc_022459C8            ; 022459BC 0100000a
	mov      r0, #3                   ; 022459C0 0300a0e3
	bl       WifiSub_02245ED0         ; 022459C4 410100eb
.loc_022459C8:
	mov      r0, #1                   ; 022459C8 0100a0e3
	bl       Sub_0225C258             ; 022459CC 215a00eb
	cmp      r0, #0                   ; 022459D0 000050e3
	beq      .loc_02245A70            ; 022459D4 2500000a
	ldr      r0, [pc, #0x108]         ; 022459D8 08019fe5
	ldr      r0, [r0]                 ; 022459DC 000090e5
	ldrsb    r2, [r0, #0x63]          ; 022459E0 d326d0e1
	cmp      r2, #0xa                 ; 022459E4 0a0052e3
	bge      .loc_02245A10            ; 022459E8 080000aa
	ldrb     r1, [r0, #0x67]          ; 022459EC 6710d0e5
	cmp      r1, #0                   ; 022459F0 000051e3
	; string "7894561230"
	ldrne    r1, [pc, #0xf0]          ; 022459F4 f0109f15
	ldrbne   r1, [r1, r2]             ; 022459F8 0210d117
	strbne   r1, [r0, #0x60]          ; 022459FC 6010c015
	popne    {r4, pc}                 ; 02245A00 1080bd18
	mov      r0, #9                   ; 02245A04 0900a0e3
	bl       Sub_022559E0             ; 02245A08 f43f00eb
	pop      {r4, pc}                 ; 02245A0C 1080bde8
.loc_02245A10:
	sub      r1, r2, #0xa             ; 02245A10 0a1042e2
	cmp      r1, #2                   ; 02245A14 020051e3
	bge      .loc_02245A60            ; 02245A18 100000aa
	cmp      r1, #0                   ; 02245A1C 000051e3
	ldrbeq   r1, [r0, #0x66]          ; 02245A20 6610d005
	cmpeq    r1, #0                   ; 02245A24 00005103
	beq      .loc_02245A40            ; 02245A28 0400000a
	sub      r1, r2, #0xa             ; 02245A2C 0a1042e2
	cmp      r1, #1                   ; 02245A30 010051e3
	ldrbeq   r1, [r0, #0x68]          ; 02245A34 6810d005
	cmpeq    r1, #0                   ; 02245A38 00005103
	bne      .loc_02245A4C            ; 02245A3C 0200001a
.loc_02245A40:
	mov      r0, #9                   ; 02245A40 0900a0e3
	bl       Sub_022559E0             ; 02245A44 e53f00eb
	pop      {r4, pc}                 ; 02245A48 1080bde8
.loc_02245A4C:
	; ptr 0x0225FD83
	ldr      r1, [pc, #0x9c]          ; 02245A4C 9c109fe5
	sub      r2, r2, #0xa             ; 02245A50 0a2042e2
	ldrb     r1, [r1, r2]             ; 02245A54 0210d1e7
	strb     r1, [r0, #0x60]          ; 02245A58 6010c0e5
	pop      {r4, pc}                 ; 02245A5C 1080bde8
.loc_02245A60:
	; ptr 0x0225FD80
	ldr      r1, [pc, #0x8c]          ; 02245A60 8c109fe5
	sub      r2, r2, #0xc             ; 02245A64 0c2042e2
	ldrb     r1, [r1, r2]             ; 02245A68 0210d1e7
	strb     r1, [r0, #0x60]          ; 02245A6C 6010c0e5
.loc_02245A70:
	mov      r4, #2                   ; 02245A70 0240a0e3
	mov      r0, r4                   ; 02245A74 0400a0e1
	bl       Sub_0225C298             ; 02245A78 065a00eb
	cmp      r0, #0                   ; 02245A7C 000050e3
	beq      .loc_02245AC8            ; 02245A80 1000000a
	ldr      r4, [pc, #0x5c]          ; 02245A84 5c409fe5
	ldr      r1, [r4]                 ; 02245A88 001094e5
	ldrb     r0, [r1, #0x66]          ; 02245A8C 6600d1e5
	cmp      r0, #0                   ; 02245A90 000050e3
	bne      .loc_02245ABC            ; 02245A94 0800001a
	ldrb     r0, [r1, #0x69]          ; 02245A98 6900d1e5
	cmp      r0, #0                   ; 02245A9C 000050e3
	popne    {r4, pc}                 ; 02245AA0 1080bd18
	mov      r0, #9                   ; 02245AA4 0900a0e3
	bl       Sub_022559E0             ; 02245AA8 cc3f00eb
	ldr      r0, [r4]                 ; 02245AAC 000094e5
	mov      r1, #1                   ; 02245AB0 0110a0e3
	strb     r1, [r0, #0x69]          ; 02245AB4 6910c0e5
	pop      {r4, pc}                 ; 02245AB8 1080bde8
.loc_02245ABC:
	mov      r0, #0x10                ; 02245ABC 1000a0e3
	strb     r0, [r1, #0x60]          ; 02245AC0 6000c1e5
	pop      {r4, pc}                 ; 02245AC4 1080bde8
.loc_02245AC8:
	mov      r0, r4                   ; 02245AC8 0400a0e1
	bl       Sub_0225C2D8             ; 02245ACC 015a00eb
	cmp      r0, #0                   ; 02245AD0 000050e3
	ldrne    r0, [pc, #0xc]           ; 02245AD4 0c009f15
	movne    r1, #0                   ; 02245AD8 0010a013
	ldrne    r0, [r0]                 ; 02245ADC 00009015
	strbne   r1, [r0, #0x69]          ; 02245AE0 6910c015
	pop      {r4, pc}                 ; 02245AE4 1080bde8
	.word    0x02263F60          ; 02245AE8
	; ptr to string "7894561230"
	.word    0x0225FDA6          ; 02245AEC
	.word    0x0225FD83          ; 02245AF0
	.word    0x0225FD80          ; 02245AF4


Sub_02245AF8::
; Contains a loop
; arm at 0x02245AF8, 0x280 bytes
; calls: Sub_0225B95C, Memcpy_0225AA28, Sub_0225AB4C
; called from 11 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02245AF8 f04f2de9
	sub      sp, sp, #0x1c            ; 02245AFC 1cd04de2
	; ptr 0x0225FE6C
	ldr      r3, [pc, #0x24c]         ; 02245B00 4c329fe5
	; ptr 0x0225FE64
	ldr      r2, [pc, #0x24c]         ; 02245B04 4c229fe5
	; ptr 0x0225FE74
	ldr      fp, [pc, #0x24c]         ; 02245B08 4cb29fe5
	ldrb     sl, [r3]                 ; 02245B0C 00a0d3e5
	ldrb     sb, [r3, #1]             ; 02245B10 0190d3e5
	ldrb     r8, [r3, #2]             ; 02245B14 0280d3e5
	ldrb     r7, [r3, #3]             ; 02245B18 0370d3e5
	ldrb     r6, [r3, #4]             ; 02245B1C 0460d3e5
	mov      r4, r0                   ; 02245B20 0040a0e1
	ldrb     r0, [r2]                 ; 02245B24 0000d2e5
	ldrb     r3, [fp, #3]             ; 02245B28 0330dbe5
	strb     sb, [sp, #0x17]          ; 02245B2C 1790cde5
	strb     r8, [sp, #0x18]          ; 02245B30 1880cde5
	strb     r7, [sp, #0x19]          ; 02245B34 1970cde5
	add      r7, r4, r4, lsl #1       ; 02245B38 847084e0
	strb     r6, [sp, #0x1a]          ; 02245B3C 1a60cde5
	ldrb     r5, [fp]                 ; 02245B40 0050dbe5
	ldrb     lr, [fp, #1]             ; 02245B44 01e0dbe5
	ldrb     ip, [fp, #2]             ; 02245B48 02c0dbe5
	ldrb     fp, [fp, #4]             ; 02245B4C 04b0dbe5
	str      r0, [sp, #8]             ; 02245B50 08008de5
	ldrb     r0, [r2, #1]             ; 02245B54 0100d2e5
	ldrb     sb, [r2, #2]             ; 02245B58 0290d2e5
	ldrb     r8, [r2, #3]             ; 02245B5C 0380d2e5
	ldrb     r2, [r2, #4]             ; 02245B60 0420d2e5
	strb     r3, [sp, #0x14]          ; 02245B64 1430cde5
	ldr      r3, [sp, #8]             ; 02245B68 08309de5
	strb     r5, [sp, #0x11]          ; 02245B6C 1150cde5
	strb     sl, [sp, #0x16]          ; 02245B70 16a0cde5
	add      r6, sp, #0x16            ; 02245B74 16608de2
	str      r7, [sp, #4]             ; 02245B78 04708de5
	ldrb     r7, [r6, r4]             ; 02245B7C 0470d6e7
	mov      r5, r1                   ; 02245B80 0150a0e1
	strb     lr, [sp, #0x12]          ; 02245B84 12e0cde5
	cmp      r7, #0                   ; 02245B88 000057e3
	ldr      r1, [sp, #4]             ; 02245B8C 04109de5
	strb     ip, [sp, #0x13]          ; 02245B90 13c0cde5
	strb     fp, [sp, #0x15]          ; 02245B94 15b0cde5
	strb     r3, [sp, #0xc]           ; 02245B98 0c30cde5
	strb     r0, [sp, #0xd]           ; 02245B9C 0d00cde5
	strb     sb, [sp, #0xe]           ; 02245BA0 0e90cde5
	strb     r8, [sp, #0xf]           ; 02245BA4 0f80cde5
	strb     r2, [sp, #0x10]          ; 02245BA8 1020cde5
	mov      r7, #0                   ; 02245BAC 0070a0e3
	ble      .loc_02245C20            ; 02245BB0 1a0000da
	ldrb     fp, [r6, r4]             ; 02245BB4 04b0d6e7
	; ptr 0x0225FDCC
	ldr      r0, [pc, #0x1a0]         ; 02245BB8 a0019fe5
	ldr      sl, [pc, #0x1a0]         ; 02245BBC a0a19fe5
	ldr      r6, [pc, #0x1a0]         ; 02245BC0 a0619fe5
	ldr      sb, [pc, #0x1a0]         ; 02245BC4 a0919fe5
	and      r8, r5, #0xff            ; 02245BC8 ff8005e2
.loc_02245BCC:
	ldr      r2, [sl]                 ; 02245BCC 00209ae5
	lsl      r3, r1, #2               ; 02245BD0 0131a0e1
	add      r2, r2, r1, lsl #2       ; 02245BD4 012182e0
	ldr      r2, [r2, #0x10]          ; 02245BD8 102092e5
	ldrh     r3, [r0, r3]             ; 02245BDC b33090e1
	ldr      ip, [r2]                 ; 02245BE0 00c092e5
	add      r7, r7, #1               ; 02245BE4 017087e2
	and      ip, ip, r6               ; 02245BE8 06c00ce0
	str      ip, [r2]                 ; 02245BEC 00c082e5
	ldr      ip, [sl]                 ; 02245BF0 00c09ae5
	lsl      r2, r3, #0x17            ; 02245BF4 832ba0e1
	add      r3, ip, r1, lsl #2       ; 02245BF8 01318ce0
	ldr      r3, [r3, #0x10]          ; 02245BFC 103093e5
	cmp      r7, fp                   ; 02245C00 0b0057e1
	ldr      ip, [r3]                 ; 02245C04 00c093e5
	add      r1, r1, #1               ; 02245C08 011081e2
	and      ip, ip, sb               ; 02245C0C 09c00ce0
	orr      ip, ip, r8               ; 02245C10 08c08ce1
	orr      r2, ip, r2, lsr #7       ; 02245C14 a2238ce1
	str      r2, [r3]                 ; 02245C18 002083e5
	blt      .loc_02245BCC            ; 02245C1C eaffffba
.loc_02245C20:
	cmp      r4, #4                   ; 02245C20 040054e3
	bge      .loc_02245C5C            ; 02245C24 0c0000aa
	ldr      r0, [pc, #0x134]         ; 02245C28 34019fe5
	; ptr 0x0225FDCC
	ldr      r1, [pc, #0x12c]         ; 02245C2C 2c119fe5
	ldr      r3, [r0]                 ; 02245C30 003090e5
	ldr      r0, [sp, #4]             ; 02245C34 04009de5
	mov      r2, #2                   ; 02245C38 0220a0e3
	lsl      r0, r0, #2               ; 02245C3C 0001a0e1
	str      r2, [sp]                 ; 02245C40 00208de5
	ldrh     r1, [r1, r0]             ; 02245C44 b01091e1
	add      r2, r3, r4, lsl #2       ; 02245C48 042183e0
	ldr      r0, [r3, r4, lsl #2]     ; 02245C4C 040193e7
	ldr      r3, [r2, #0x48]          ; 02245C50 483092e5
	mov      r2, r5                   ; 02245C54 0520a0e1
	bl       Sub_0225B95C             ; 02245C58 3f5700eb
.loc_02245C5C:
	add      r1, sp, #0x11            ; 02245C5C 11108de2
	ldrb     r0, [r1, r4]             ; 02245C60 0400d1e7
	mov      r6, #0                   ; 02245C64 0060a0e3
	cmp      r0, #0                   ; 02245C68 000050e3
	ble      .loc_02245CD8            ; 02245C6C 190000da
	mov      sl, r0                   ; 02245C70 00a0a0e1
	; ptr 0x0225FD96
	ldr      r0, [pc, #0xf4]          ; 02245C74 f4009fe5
	ldr      sb, [pc, #0xe4]          ; 02245C78 e4909fe5
	ldr      r7, [pc, #0xe4]          ; 02245C7C e4709fe5
	ldr      r8, [pc, #0xe4]          ; 02245C80 e4809fe5
	and      r3, r5, #0xff            ; 02245C84 ff3005e2
.loc_02245C88:
	ldr      r1, [sb]                 ; 02245C88 001099e5
	lsl      r2, r6, #2               ; 02245C8C 0621a0e1
	add      r1, r1, r6, lsl #2       ; 02245C90 061181e0
	ldr      fp, [r1, #0x38]          ; 02245C94 38b091e5
	ldrh     r1, [r0, r2]             ; 02245C98 b21090e1
	ldr      r2, [fp]                 ; 02245C9C 00209be5
	and      r2, r2, r7               ; 02245CA0 072002e0
	str      r2, [fp]                 ; 02245CA4 00208be5
	ldr      r2, [sb]                 ; 02245CA8 002099e5
	lsl      r1, r1, #0x17            ; 02245CAC 811ba0e1
	add      r2, r2, r6, lsl #2       ; 02245CB0 062182e0
	ldr      r2, [r2, #0x38]          ; 02245CB4 382092e5
	add      r6, r6, #1               ; 02245CB8 016086e2
	ldr      fp, [r2]                 ; 02245CBC 00b092e5
	cmp      r6, sl                   ; 02245CC0 0a0056e1
	and      fp, fp, r8               ; 02245CC4 08b00be0
	orr      fp, fp, r3               ; 02245CC8 03b08be1
	orr      r1, fp, r1, lsr #7       ; 02245CCC a1138be1
	str      r1, [r2]                 ; 02245CD0 001082e5
	blt      .loc_02245C88            ; 02245CD4 ebffffba
.loc_02245CD8:
	add      r1, sp, #0xc             ; 02245CD8 0c108de2
	ldrb     r0, [r1, r4]             ; 02245CDC 0400d1e7
	mov      r7, #0                   ; 02245CE0 0070a0e3
	cmp      r0, #0                   ; 02245CE4 000050e3
	addle    sp, sp, #0x1c            ; 02245CE8 1cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02245CEC f08fbdd8
	; ptr 0x0225FD9E
	ldr      sl, [pc, #0x7c]          ; 02245CF0 7ca09fe5
	ldr      r8, [pc, #0x68]          ; 02245CF4 68809fe5
	mov      sb, r0                   ; 02245CF8 0090a0e1
	mvn      r6, #0                   ; 02245CFC 0060e0e3
	mov      r4, r7                   ; 02245D00 0740a0e1
.loc_02245D04:
	ldr      r0, [r8]                 ; 02245D04 000098e5
	mov      r1, r6                   ; 02245D08 0610a0e1
	add      r0, r0, r7, lsl #2       ; 02245D0C 070180e0
	ldr      r0, [r0, #0x40]          ; 02245D10 400090e5
	mov      r2, r4                   ; 02245D14 0420a0e1
	mov      r3, r4                   ; 02245D18 0430a0e1
	bl       Memcpy_0225AA28          ; 02245D1C 415300eb
	ldr      r0, [r8]                 ; 02245D20 000098e5
	lsl      r1, r7, #2               ; 02245D24 0711a0e1
	add      r0, r0, r7, lsl #2       ; 02245D28 070180e0
	ldrh     r2, [sl, r1]             ; 02245D2C b1209ae1
	ldr      r0, [r0, #0x40]          ; 02245D30 400090e5
	mov      r1, r6                   ; 02245D34 0610a0e1
	mov      r3, r5                   ; 02245D38 0530a0e1
	bl       Sub_0225AB4C             ; 02245D3C 825300eb
	add      r7, r7, #1               ; 02245D40 017087e2
	cmp      r7, sb                   ; 02245D44 090057e1
	blt      .loc_02245D04            ; 02245D48 edffffba
	add      sp, sp, #0x1c            ; 02245D4C 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02245D50 f08fbde8
	.word    0x0225FE6C          ; 02245D54
	.word    0x0225FE64          ; 02245D58
	.word    0x0225FE74          ; 02245D5C
	.word    0x0225FDCC          ; 02245D60
	.word    0x02263F60          ; 02245D64
	.word    0xC1FFFCFF          ; 02245D68
	.word    0xFE00FF00          ; 02245D6C
	.word    0x0225FD96          ; 02245D70
	.word    0x0225FD9E          ; 02245D74


Sub_02245D78::
; General logic (not yet identified)
; arm at 0x02245D78, 0xC8 bytes
; calls: Memcpy_0225AACC
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02245D78 08402de9
	cmp      r0, #0                   ; 02245D7C 000050e3
	poplt    {r3, pc}                 ; 02245D80 0880bdb8
	cmp      r0, #0xa                 ; 02245D84 0a0050e3
	bge      .loc_02245DC4            ; 02245D88 0d0000aa
	ldr      r2, [pc, #0xa0]          ; 02245D8C a0209fe5
	; ptr 0x0225FD7E
	ldr      r3, [pc, #0xa0]          ; 02245D90 a0309fe5
	ldr      r2, [r2]                 ; 02245D94 002092e5
	ldrb     r1, [r3, r1]             ; 02245D98 0110d3e7
	add      r0, r2, r0, lsl #2       ; 02245D9C 000182e0
	ldr      r2, [r0, #0x10]          ; 02245DA0 102090e5
	ldr      r0, [r2]                 ; 02245DA4 000092e5
	bic      r0, r0, #0xc00           ; 02245DA8 030bc0e3
	str      r0, [r2]                 ; 02245DAC 000082e5
	ldrh     r0, [r2, #4]             ; 02245DB0 b400d2e1
	bic      r0, r0, #0xf000          ; 02245DB4 0f0ac0e3
	orr      r0, r0, r1, lsl #12      ; 02245DB8 010680e1
	strh     r0, [r2, #4]             ; 02245DBC b400c2e1
	pop      {r3, pc}                 ; 02245DC0 0880bde8
.loc_02245DC4:
	sub      ip, r0, #0xa             ; 02245DC4 0ac040e2
	cmp      ip, #2                   ; 02245DC8 02005ce3
	bge      .loc_02245E08            ; 02245DCC 0d0000aa
	ldr      r0, [pc, #0x5c]          ; 02245DD0 5c009fe5
	; ptr 0x0225FD7E
	ldr      r2, [pc, #0x5c]          ; 02245DD4 5c209fe5
	ldr      r3, [r0]                 ; 02245DD8 003090e5
	ldrb     r0, [r2, r1]             ; 02245DDC 0100d2e7
	add      r1, r3, ip, lsl #2       ; 02245DE0 0c1183e0
	ldr      r2, [r1, #0x38]          ; 02245DE4 382091e5
	ldr      r1, [r2]                 ; 02245DE8 001092e5
	bic      r1, r1, #0xc00           ; 02245DEC 031bc1e3
	str      r1, [r2]                 ; 02245DF0 001082e5
	ldrh     r1, [r2, #4]             ; 02245DF4 b410d2e1
	bic      r1, r1, #0xf000          ; 02245DF8 0f1ac1e3
	orr      r0, r1, r0, lsl #12      ; 02245DFC 000681e1
	strh     r0, [r2, #4]             ; 02245E00 b400c2e1
	pop      {r3, pc}                 ; 02245E04 0880bde8
.loc_02245E08:
	ldr      r2, [pc, #0x24]          ; 02245E08 24209fe5
	; ptr 0x0225FD78
	ldr      r3, [pc, #0x28]          ; 02245E0C 28309fe5
	ldr      r2, [r2]                 ; 02245E10 002092e5
	sub      r0, r0, #0xc             ; 02245E14 0c0040e2
	add      r0, r2, r0, lsl #2       ; 02245E18 000182e0
	ldrb     r3, [r3, r1]             ; 02245E1C 0130d3e7
	ldr      r0, [r0, #0x40]          ; 02245E20 400090e5
	mvn      r1, #0                   ; 02245E24 0010e0e3
	mov      r2, #0                   ; 02245E28 0020a0e3
	bl       Memcpy_0225AACC          ; 02245E2C 265300eb
	pop      {r3, pc}                 ; 02245E30 0880bde8
	.word    0x02263F60          ; 02245E34
	.word    0x0225FD7E          ; 02245E38
	.word    0x0225FD78          ; 02245E3C


Sub_02245E40::
; General logic (not yet identified)
; arm at 0x02245E40, 0x90 bytes
; calls: Thunk_0225AA14, Memcpy_0225AD08, Memcpy_0225AC24, Sub_0225AB4C
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02245E40 38402de9
	ldr      r0, [pc, #0x78]          ; 02245E44 78009fe5
	mov      r4, #0x44                ; 02245E48 4440a0e3
	ldr      r1, [r0]                 ; 02245E4C 001090e5
	mov      r5, #0                   ; 02245E50 0050a0e3
	ldrsb    r0, [r1, #0x63]          ; 02245E54 d306d1e1
	cmp      r0, #0xb                 ; 02245E58 0b0050e3
	ldr      r0, [r1, #0x58]          ; 02245E5C 580091e5
	movgt    r4, #0x45                ; 02245E60 4540a0c3
	mov      r1, r5                   ; 02245E64 0510a0e1
	bl       Thunk_0225AA14           ; 02245E68 e95200eb
	mov      r2, r0                   ; 02245E6C 0020a0e1
	mov      r0, r5                   ; 02245E70 0500a0e1
	mov      r1, r4                   ; 02245E74 0410a0e1
	bl       Memcpy_0225AD08          ; 02245E78 a25300eb
	ldr      r4, [pc, #0x40]          ; 02245E7C 40409fe5
	sub      r5, r5, #1               ; 02245E80 015045e2
	ldr      r0, [r4]                 ; 02245E84 000094e5
	mov      r1, r5                   ; 02245E88 0510a0e1
	ldr      r0, [r0, #0x58]          ; 02245E8C 580090e5
	mov      r2, #2                   ; 02245E90 0220a0e3
	bl       Memcpy_0225AC24          ; 02245E94 625300eb
	ldr      r0, [r4]                 ; 02245E98 000094e5
	; ptr 0x0225FDF4
	ldr      r2, [pc, #0x24]          ; 02245E9C 24209fe5
	ldrsb    r3, [r0, #0x63]          ; 02245EA0 d336d0e1
	ldr      r0, [r0, #0x58]          ; 02245EA4 580090e5
	mov      r1, r5                   ; 02245EA8 0510a0e1
	lsl      r4, r3, #2               ; 02245EAC 0341a0e1
	; ptr 0x0225FDF6
	ldr      r3, [pc, #0x14]          ; 02245EB0 14309fe5
	ldrh     r2, [r2, r4]             ; 02245EB4 b42092e1
	ldrh     r3, [r3, r4]             ; 02245EB8 b43093e1
	bl       Sub_0225AB4C             ; 02245EBC 225300eb
	pop      {r3, r4, r5, pc}         ; 02245EC0 3880bde8
	.word    0x02263F60          ; 02245EC4
	.word    0x0225FDF4          ; 02245EC8
	.word    0x0225FDF6          ; 02245ECC


WifiSub_02245ED0::
; General logic (not yet identified)
; arm at 0x02245ED0, 0xA8 bytes
; calls: Sub_02245E40, Sub_022559E0
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02245ED0 08402de9
	ldr      r1, [pc, #0x94]          ; 02245ED4 94109fe5
	; ptr 0x0225FE2C
	ldr      r2, [pc, #0x94]          ; 02245ED8 94209fe5
	ldr      r3, [r1]                 ; 02245EDC 003091e5
	ldrsb    ip, [r3, #0x63]          ; 02245EE0 d3c6d3e1
	add      r2, r2, ip, lsl #2       ; 02245EE4 0c2182e0
	ldrsb    r2, [r0, r2]             ; 02245EE8 d22090e1
	strb     r2, [r3, #0x63]          ; 02245EEC 6320c3e5
	ldr      r2, [r1]                 ; 02245EF0 002091e5
	ldrsb    r1, [r2, #0x63]          ; 02245EF4 d316d2e1
	cmp      r1, #0xd                 ; 02245EF8 0d0051e3
	bne      .loc_02245F10            ; 02245EFC 0300001a
	cmp      r0, #1                   ; 02245F00 010050e3
	cmpne    r0, #3                   ; 02245F04 03005013
	strbeq   ip, [r2, #0x64]          ; 02245F08 64c0c205
	beq      .loc_02245F60            ; 02245F0C 1300000a
.loc_02245F10:
	mvn      r0, #0                   ; 02245F10 0000e0e3
	cmp      r1, r0                   ; 02245F14 000051e1
	bne      .loc_02245F38            ; 02245F18 0600001a
	ldrsb    r0, [r2, #0x64]          ; 02245F1C d406d2e1
	cmp      r0, #1                   ; 02245F20 010050e3
	cmpne    r0, #0xa                 ; 02245F24 0a005013
	moveq    r0, #0xa                 ; 02245F28 0a00a003
	strbeq   r0, [r2, #0x63]          ; 02245F2C 6300c205
	movne    r0, #0xb                 ; 02245F30 0b00a013
	b        .loc_02245F5C            ; 02245F34 080000ea
.loc_02245F38:
	sub      r0, r0, #1               ; 02245F38 010040e2
	cmp      r1, r0                   ; 02245F3C 000051e1
	bne      .loc_02245F60            ; 02245F40 0600001a
	ldrsb    r0, [r2, #0x64]          ; 02245F44 d406d2e1
	cmp      r0, #1                   ; 02245F48 010050e3
	cmpne    r0, #0xa                 ; 02245F4C 0a005013
	moveq    r0, #1                   ; 02245F50 0100a003
	strbeq   r0, [r2, #0x63]          ; 02245F54 6300c205
	movne    r0, #2                   ; 02245F58 0200a013
.loc_02245F5C:
	strbne   r0, [r2, #0x63]          ; 02245F5C 6300c215
.loc_02245F60:
	bl       Sub_02245E40             ; 02245F60 b6ffffeb
	mov      r0, #8                   ; 02245F64 0800a0e3
	bl       Sub_022559E0             ; 02245F68 9c3e00eb
	pop      {r3, pc}                 ; 02245F6C 0880bde8
	.word    0x02263F60          ; 02245F70
	.word    0x0225FE2C          ; 02245F74


Sub_02245F78::
; General logic (not yet identified)
; arm at 0x02245F78, 0x60 bytes
; calls: Thunk_0225AA14, Sub_02245AF8, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02245F78 38402de9
	sub      sp, sp, #8               ; 02245F7C 08d04de2
	ldr      r1, [pc, #0x48]          ; 02245F80 48109fe5
	mov      r5, r0                   ; 02245F84 0050a0e1
	ldr      r0, [r1]                 ; 02245F88 000091e5
	mov      r1, #0                   ; 02245F8C 0010a0e3
	ldr      r0, [r0, #0x40]          ; 02245F90 400090e5
	bl       Thunk_0225AA14           ; 02245F94 9e5200eb
	ldr      r1, [r0]                 ; 02245F98 001090e5
	mov      r0, #4                   ; 02245F9C 0400a0e3
	and      r1, r1, #0xff            ; 02245FA0 ff1001e2
	add      r4, r1, #0xc             ; 02245FA4 0c4081e2
	mov      r1, r4                   ; 02245FA8 0410a0e1
	bl       Sub_02245AF8             ; 02245FAC d1feffeb
	cmp      r4, #0xc0                ; 02245FB0 c00054e3
	addlt    sp, sp, #8               ; 02245FB4 08d08db2
	poplt    {r3, r4, r5, pc}         ; 02245FB8 3880bdb8
	; func pointer
	ldr      r1, [pc, #0x10]          ; 02245FBC 10109fe5
	mov      r0, r5                   ; 02245FC0 0500a0e1
	bl       Thunk_0225D150           ; 02245FC4 615c00eb
	add      sp, sp, #8               ; 02245FC8 08d08de2
	pop      {r3, r4, r5, pc}         ; 02245FCC 3880bde8
	.word    0x02263F60          ; 02245FD0
	; func pointer -> Sub_02245FD8
	.word    0x02245FD8          ; 02245FD4


Sub_02245FD8::
; General logic (not yet identified)
; arm at 0x02245FD8, 0x58 bytes
; calls: Sub_02245AF8, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02245FD8 38402de9
	sub      sp, sp, #8               ; 02245FDC 08d04de2
	ldr      r1, [pc, #0x40]          ; 02245FE0 40109fe5
	mov      r5, r0                   ; 02245FE4 0050a0e1
	ldr      r1, [r1]                 ; 02245FE8 001091e5
	mov      r0, #3                   ; 02245FEC 0300a0e3
	ldr      r1, [r1, #0x34]          ; 02245FF0 341091e5
	ldr      r1, [r1]                 ; 02245FF4 001091e5
	and      r1, r1, #0xff            ; 02245FF8 ff1001e2
	add      r4, r1, #0xc             ; 02245FFC 0c4081e2
	mov      r1, r4                   ; 02246000 0410a0e1
	bl       Sub_02245AF8             ; 02246004 bbfeffeb
	cmp      r4, #0xc0                ; 02246008 c00054e3
	addlt    sp, sp, #8               ; 0224600C 08d08db2
	poplt    {r3, r4, r5, pc}         ; 02246010 3880bdb8
	; func pointer
	ldr      r1, [pc, #0x10]          ; 02246014 10109fe5
	mov      r0, r5                   ; 02246018 0500a0e1
	bl       Thunk_0225D150           ; 0224601C 4b5c00eb
	add      sp, sp, #8               ; 02246020 08d08de2
	pop      {r3, r4, r5, pc}         ; 02246024 3880bde8
	.word    0x02263F60          ; 02246028
	; func pointer -> Sub_02246030
	.word    0x02246030          ; 0224602C


Sub_02246030::
; General logic (not yet identified)
; arm at 0x02246030, 0x58 bytes
; calls: Sub_02245AF8, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02246030 38402de9
	sub      sp, sp, #8               ; 02246034 08d04de2
	ldr      r1, [pc, #0x40]          ; 02246038 40109fe5
	mov      r5, r0                   ; 0224603C 0050a0e1
	ldr      r1, [r1]                 ; 02246040 001091e5
	mov      r0, #2                   ; 02246044 0200a0e3
	ldr      r1, [r1, #0x28]          ; 02246048 281091e5
	ldr      r1, [r1]                 ; 0224604C 001091e5
	and      r1, r1, #0xff            ; 02246050 ff1001e2
	add      r4, r1, #0xc             ; 02246054 0c4081e2
	mov      r1, r4                   ; 02246058 0410a0e1
	bl       Sub_02245AF8             ; 0224605C a5feffeb
	cmp      r4, #0xc0                ; 02246060 c00054e3
	addlt    sp, sp, #8               ; 02246064 08d08db2
	poplt    {r3, r4, r5, pc}         ; 02246068 3880bdb8
	; func pointer
	ldr      r1, [pc, #0x10]          ; 0224606C 10109fe5
	mov      r0, r5                   ; 02246070 0500a0e1
	bl       Thunk_0225D150           ; 02246074 355c00eb
	add      sp, sp, #8               ; 02246078 08d08de2
	pop      {r3, r4, r5, pc}         ; 0224607C 3880bde8
	.word    0x02263F60          ; 02246080
	; func pointer -> Sub_02246088
	.word    0x02246088          ; 02246084


Sub_02246088::
; General logic (not yet identified)
; arm at 0x02246088, 0x58 bytes
; calls: Sub_02245AF8, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02246088 38402de9
	sub      sp, sp, #8               ; 0224608C 08d04de2
	ldr      r1, [pc, #0x40]          ; 02246090 40109fe5
	mov      r5, r0                   ; 02246094 0050a0e1
	ldr      r1, [r1]                 ; 02246098 001091e5
	mov      r0, #1                   ; 0224609C 0100a0e3
	ldr      r1, [r1, #0x1c]          ; 022460A0 1c1091e5
	ldr      r1, [r1]                 ; 022460A4 001091e5
	and      r1, r1, #0xff            ; 022460A8 ff1001e2
	add      r4, r1, #0xc             ; 022460AC 0c4081e2
	mov      r1, r4                   ; 022460B0 0410a0e1
	bl       Sub_02245AF8             ; 022460B4 8ffeffeb
	cmp      r4, #0xc0                ; 022460B8 c00054e3
	addlt    sp, sp, #8               ; 022460BC 08d08db2
	poplt    {r3, r4, r5, pc}         ; 022460C0 3880bdb8
	; func pointer
	ldr      r1, [pc, #0x10]          ; 022460C4 10109fe5
	mov      r0, r5                   ; 022460C8 0500a0e1
	bl       Thunk_0225D150           ; 022460CC 1f5c00eb
	add      sp, sp, #8               ; 022460D0 08d08de2
	pop      {r3, r4, r5, pc}         ; 022460D4 3880bde8
	.word    0x02263F60          ; 022460D8
	; func pointer -> Sub_022460E0
	.word    0x022460E0          ; 022460DC


Sub_022460E0::
; General logic (not yet identified)
; arm at 0x022460E0, 0x58 bytes
; calls: Sub_02245AF8, Thunk_0225D150
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022460E0 38402de9
	sub      sp, sp, #8               ; 022460E4 08d04de2
	ldr      r1, [pc, #0x40]          ; 022460E8 40109fe5
	mov      r5, r0                   ; 022460EC 0050a0e1
	ldr      r1, [r1]                 ; 022460F0 001091e5
	mov      r0, #0                   ; 022460F4 0000a0e3
	ldr      r1, [r1, #0x10]          ; 022460F8 101091e5
	ldr      r1, [r1]                 ; 022460FC 001091e5
	and      r1, r1, #0xff            ; 02246100 ff1001e2
	add      r4, r1, #0xc             ; 02246104 0c4081e2
	mov      r1, r4                   ; 02246108 0410a0e1
	bl       Sub_02245AF8             ; 0224610C 79feffeb
	cmp      r4, #0xc0                ; 02246110 c00054e3
	addlt    sp, sp, #8               ; 02246114 08d08db2
	poplt    {r3, r4, r5, pc}         ; 02246118 3880bdb8
	; func pointer
	ldr      r1, [pc, #0x10]          ; 0224611C 10109fe5
	mov      r0, r5                   ; 02246120 0500a0e1
	bl       Thunk_0225D150           ; 02246124 095c00eb
	add      sp, sp, #8               ; 02246128 08d08de2
	pop      {r3, r4, r5, pc}         ; 0224612C 3880bde8
	.word    0x02263F60          ; 02246130
	; func pointer -> Sub_02246138
	.word    0x02246138          ; 02246134


Sub_02246138::
; Contains a loop
; arm at 0x02246138, 0xC0 bytes
; calls: Sub_0225D158, Sub_0225A994, Sub_0225B460, Sub_0225C96C, Sub_0225BE6C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02246138 38402de9
	mov      r5, #0                   ; 0224613C 0050a0e3
	mov      r1, r0                   ; 02246140 0010a0e1
	mov      r0, r5                   ; 02246144 0500a0e1
	bl       Sub_0225D158             ; 02246148 025c00eb
	ldr      r4, [pc, #0x9c]          ; 0224614C 9c409fe5
.loc_02246150:
	ldr      r0, [r4]                 ; 02246150 000094e5
	add      r0, r0, r5, lsl #2       ; 02246154 050180e0
	ldr      r0, [r0, #0x48]          ; 02246158 480090e5
	bl       Sub_0225A994             ; 0224615C 0c5200eb
	ldr      r0, [r4]                 ; 02246160 000094e5
	ldr      r0, [r0, r5, lsl #2]     ; 02246164 050190e7
	bl       Sub_0225B460             ; 02246168 bc5400eb
	add      r5, r5, #1               ; 0224616C 015085e2
	cmp      r5, #4                   ; 02246170 040055e3
	blt      .loc_02246150            ; 02246174 f5ffffba
	ldr      r4, [pc, #0x70]          ; 02246178 70409fe5
	mov      r5, #0                   ; 0224617C 0050a0e3
.loc_02246180:
	ldr      r0, [r4]                 ; 02246180 000094e5
	add      r0, r0, r5, lsl #2       ; 02246184 050180e0
	ldr      r0, [r0, #0x40]          ; 02246188 400090e5
	bl       Sub_0225A994             ; 0224618C 005200eb
	add      r5, r5, #1               ; 02246190 015085e2
	cmp      r5, #2                   ; 02246194 020055e3
	blt      .loc_02246180            ; 02246198 f8ffffba
	ldr      r4, [pc, #0x4c]          ; 0224619C 4c409fe5
	mov      r5, #0                   ; 022461A0 0050a0e3
.loc_022461A4:
	ldr      r0, [r4]                 ; 022461A4 000094e5
	add      r0, r0, r5, lsl #2       ; 022461A8 050180e0
	ldr      r0, [r0, #0x38]          ; 022461AC 380090e5
	bl       Sub_0225C96C             ; 022461B0 ed5900eb
	add      r5, r5, #1               ; 022461B4 015085e2
	cmp      r5, #2                   ; 022461B8 020055e3
	blt      .loc_022461A4            ; 022461BC f8ffffba
	ldr      r4, [pc, #0x28]          ; 022461C0 28409fe5
	mov      r5, #0                   ; 022461C4 0050a0e3
.loc_022461C8:
	ldr      r0, [r4]                 ; 022461C8 000094e5
	add      r0, r0, r5, lsl #2       ; 022461CC 050180e0
	ldr      r0, [r0, #0x10]          ; 022461D0 100090e5
	bl       Sub_0225C96C             ; 022461D4 e45900eb
	add      r5, r5, #1               ; 022461D8 015085e2
	cmp      r5, #0xa                 ; 022461DC 0a0055e3
	blt      .loc_022461C8            ; 022461E0 f8ffffba
	ldr      r0, [pc, #8]             ; 022461E4 08009fe5
	bl       Sub_0225BE6C             ; 022461E8 1f5700eb
	pop      {r3, r4, r5, pc}         ; 022461EC 3880bde8
	.word    0x02263F60          ; 022461F0
	.word    0x02263F60          ; 022461F4


WifiSetup_022461F8::
; References strings: "NINTENDO-DS"
; Contains a loop
; arm at 0x022461F8, 0x108 bytes
; calls: Sub_0225BE48, WifiSub_0223DF34
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 022461F8 30402de9
	sub      sp, sp, #0x104           ; 022461FC 41df4de2
	mov      r0, #0x26c               ; 02246200 9b0fa0e3
	mov      r1, #4                   ; 02246204 0410a0e3
	bl       Sub_0225BE48             ; 02246208 0e5700eb
	ldr      r5, [pc, #0xdc]          ; 0224620C dc509fe5
	add      r4, sp, #0               ; 02246210 00408de2
	str      r0, [r5, #4]             ; 02246214 040085e5
	mov      r0, #0                   ; 02246218 0000a0e3
	mov      r1, r4                   ; 0224621C 0410a0e1
	mov      r2, #0x104               ; 02246220 412fa0e3
	strb     r0, [r5]                 ; 02246224 0000c5e5
	bl       Memset_02007E90          ; 02246228 1807f7eb
	mov      r3, #0x50                ; 0224622C 5030a0e3
	mov      r2, #0xc                 ; 02246230 0c20a0e3
	; string "NINTENDO-DS"
	ldr      r0, [pc, #0xb8]          ; 02246234 b8009fe5
	add      r1, sp, #4               ; 02246238 04108de2
	strb     r3, [sp]                 ; 0224623C 0030cde5
	strh     r2, [sp, #2]             ; 02246240 b220cde1
	bl       MiCpuCopy8               ; 02246244 ad07f7eb
	ldr      r0, [r5, #4]             ; 02246248 040095e5
	mov      r1, #3                   ; 0224624C 0310a0e3
	strh     r1, [r0]                 ; 02246250 b010c0e1
	ldr      r5, [r5, #4]             ; 02246254 045095e5
	mov      r2, #0x41                ; 02246258 4120a0e3
	add      r3, r5, #2               ; 0224625C 023085e2
.loc_02246260:
	ldrh     r1, [r4]                 ; 02246260 b010d4e1
	ldrh     r0, [r4, #2]             ; 02246264 b200d4e1
	add      r4, r4, #4               ; 02246268 044084e2
	subs     r2, r2, #1               ; 0224626C 012052e2
	strh     r0, [r3, #2]             ; 02246270 b200c3e1
	strh     r1, [r3], #4             ; 02246274 b410c3e0
	bne      .loc_02246260            ; 02246278 f8ffff1a
	ldr      r1, [pc, #0x6c]          ; 0224627C 6c109fe5
	mov      r3, #1                   ; 02246280 0130a0e3
	add      r0, r5, #0x100           ; 02246284 010c85e2
	strh     r3, [r0, #6]             ; 02246288 b630c0e1
	ldr      r0, [r1, #4]             ; 0224628C 040091e5
	sub      r2, r3, #2               ; 02246290 022043e2
	add      r0, r0, #0x100           ; 02246294 010c80e2
	strh     r2, [r0, #8]             ; 02246298 b820c0e1
	ldr      r0, [r1, #4]             ; 0224629C 040091e5
	add      r0, r0, #0x100           ; 022462A0 010c80e2
	strh     r3, [r0, #0xa]           ; 022462A4 ba30c0e1
	ldr      r0, [r1, #4]             ; 022462A8 040091e5
	add      r0, r0, #0x100           ; 022462AC 010c80e2
	strh     r2, [r0, #0xc]           ; 022462B0 bc20c0e1
	ldr      r0, [r1, #4]             ; 022462B4 040091e5
	add      r0, r0, #0x100           ; 022462B8 010c80e2
	strh     r2, [r0, #0xe]           ; 022462BC be20c0e1
	ldr      r0, [r1, #4]             ; 022462C0 040091e5
	add      r0, r0, #0x110           ; 022462C4 110e80e2
	bl       Sub_0200747C             ; 022462C8 6b04f7eb
	; func pointer
	ldr      r0, [pc, #0x24]          ; 022462CC 24009fe5
	; func pointer
	ldr      r1, [pc, #0x24]          ; 022462D0 24109fe5
	blx      WifiSub_0223DF34         ; 022462D4 16dffffa
	cmp      r0, #0                   ; 022462D8 000050e3
	addeq    sp, sp, #0x104           ; 022462DC 41df8d02
	popeq    {r4, r5, pc}             ; 022462E0 3080bd08
	bl       CacheMpu_020076A4        ; 022462E4 ee04f7eb
	add      sp, sp, #0x104           ; 022462E8 41df8de2
	pop      {r4, r5, pc}             ; 022462EC 3080bde8
	.word    0x02263F64          ; 022462F0
	; ptr to string "NINTENDO-DS"
	.word    0x0225FE84          ; 022462F4
	; func pointer -> Thunk_022463A4
	.word    0x022463A4          ; 022462F8
	; func pointer -> Thunk_022463B4
	.word    0x022463B4          ; 022462FC


Sub_02246300::
; General logic (not yet identified)
; arm at 0x02246300, 0x50 bytes
; calls: Sub_0223DFF8, Sub_022554F0, Sub_0225BE6C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02246300 10402de9
	mov      r4, r0                   ; 02246304 0040a0e1
	blx      Sub_0223DFF8             ; 02246308 3adffffa
	cmp      r4, #0                   ; 0224630C 000054e3
	beq      .loc_0224633C            ; 02246310 0900000a
	ldr      r0, [pc, #0x2c]          ; 02246314 2c009fe5
	ldr      r2, [r0, #4]             ; 02246318 042090e5
	ldrb     r1, [r2, #0x116]         ; 0224631C 1611d2e5
	cmp      r1, #0                   ; 02246320 000051e3
	ldrbeq   r0, [r0]                 ; 02246324 0000d005
	cmpeq    r0, #1                   ; 02246328 01005003
	bne      .loc_0224633C            ; 0224632C 0200001a
	add      r0, r2, #0x17            ; 02246330 170082e2
	add      r0, r0, #0x100           ; 02246334 010c80e2
	bl       Sub_022554F0             ; 02246338 6c3c00eb
.loc_0224633C:
	ldr      r0, [pc, #8]             ; 0224633C 08009fe5
	bl       Sub_0225BE6C             ; 02246340 c95600eb
	pop      {r4, pc}                 ; 02246344 1080bde8
	.word    0x02263F64          ; 02246348
	.word    0x02263F68          ; 0224634C


Sub_02246350::
; General logic (not yet identified)
; arm at 0x02246350, 0x54 bytes
; calls: Sub_0223BC20
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02246350 10402de9
	ldr      r4, [pc, #0x44]          ; 02246354 44409fe5
	ldr      r0, [r4, #4]             ; 02246358 040094e5
	blx      Sub_0223BC20             ; 0224635C 2fd6fffa
	cmp      r0, #0                   ; 02246360 000050e3
	moveq    r0, #1                   ; 02246364 0100a003
	strbeq   r0, [r4]                 ; 02246368 0000c405
	popeq    {r4, pc}                 ; 0224636C 1080bd08
	ldr      r0, [r4, #4]             ; 02246370 040094e5
	ldrb     r0, [r0, #0x116]         ; 02246374 1601d0e5
	cmp      r0, #1                   ; 02246378 010050e3
	beq      .loc_02246390            ; 0224637C 0300000a
	add      r0, r0, #0xfd            ; 02246380 fd0080e2
	and      r0, r0, #0xff            ; 02246384 ff0000e2
	cmp      r0, #2                   ; 02246388 020050e3
	bhi      .loc_02246398            ; 0224638C 0100008a
.loc_02246390:
	mov      r0, #0                   ; 02246390 0000a0e3
	pop      {r4, pc}                 ; 02246394 1080bde8
.loc_02246398:
	mov      r0, #2                   ; 02246398 0200a0e3
	pop      {r4, pc}                 ; 0224639C 1080bde8
	.word    0x02263F64          ; 022463A0


Thunk_022463A4::
; Thunk/veneer: forwards control to another routine
; arm at 0x022463A4, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 022463A4 04c09fe5
	mov      r1, #0x20                ; 022463A8 2010a0e3
	bx       ip                       ; 022463AC 1cff2fe1
	; func pointer -> Sub_0225BE48
	.word    0x0225BE48          ; 022463B0


Thunk_022463B4::
; Thunk/veneer: forwards control to another routine
; arm at 0x022463B4, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 022463B4 00c09fe5
	bx       ip                       ; 022463B8 1cff2fe1
	; func pointer -> Sub_0225BEB0
	.word    0x0225BEB0          ; 022463BC


DwcMoveNasRequest::
; References strings: "https://nas.nintendowifi.net/ac"
; Contains a loop
; arm at 0x022463C0, 0xA0 bytes, class: wifi_net
; calls: DwcSub_02246460, DwcSub_022464DC, DwcSub_022465B0, DwcSub_022558F0, Thunk_02246874, Input_0225BFA0, Sub_0225D004, DwcSub_0225C5FC ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 022463C0 70402de9
	ldr      r4, [pc, #0x88]          ; 022463C4 88409fe5
	str      r0, [r4, #4]             ; 022463C8 040084e5
	mov      r0, r1                   ; 022463CC 0100a0e1
	mov      r1, r2                   ; 022463D0 0210a0e1
	bl       DwcSub_02246460          ; 022463D4 210000eb
	cmp      r0, #0                   ; 022463D8 000050e3
	mvneq    r0, #0                   ; 022463DC 0000e003
	popeq    {r4, r5, r6, pc}         ; 022463E0 7080bd08
	bl       Thunk_0205B56C           ; 022463E4 6054f8eb
	mov      r6, r0                   ; 022463E8 0060a0e1
	; string "https://nas.nintendowifi.net/ac"
	ldr      r0, [pc, #0x64]          ; 022463EC 64009fe5
	bl       GamespySub_0205B55C      ; 022463F0 5954f8eb
	mov      r0, #0                   ; 022463F4 0000a0e3
	strb     r0, [r4, #1]             ; 022463F8 0100c4e5
	bl       DwcSub_022464DC          ; 022463FC 360000eb
	bl       DwcSub_022465B0          ; 02246400 6a0000eb
	bl       DwcSub_022558F0          ; 02246404 393d00eb
	; func pointer
	ldr      r0, [pc, #0x4c]          ; 02246408 4c009fe5
	bl       Thunk_02246874           ; 0224640C 180100eb
	mov      r5, #0                   ; 02246410 0050a0e3
.loc_02246414:
	bl       Input_0225BFA0           ; 02246414 e15600eb
	ldr      r0, [r4, #0xc]           ; 02246418 0c0094e5
	blx      r0                       ; 0224641C 30ff2fe1
	mov      r0, r5                   ; 02246420 0500a0e1
	bl       Sub_0225D004             ; 02246424 f65a00eb
	bl       DwcSub_0225C5FC          ; 02246428 735800eb
	bl       DwcSub_0225CE7C          ; 0224642C 925a00eb
	bl       Timing_0200738C          ; 02246430 d503f7eb
	ldrb     r0, [r4, #1]             ; 02246434 0100d4e5
	cmp      r0, #0                   ; 02246438 000050e3
	beq      .loc_02246414            ; 0224643C f4ffff0a
	bl       DwcSub_0224681C          ; 02246440 f50000eb
	mov      r0, r6                   ; 02246444 0600a0e1
	bl       GamespySub_0205B55C      ; 02246448 4354f8eb
	mov      r0, r5                   ; 0224644C 0500a0e1
	pop      {r4, r5, r6, pc}         ; 02246450 7080bde8
	.word    0x02263F6C          ; 02246454
	; ptr to string "https://nas.nintendowifi.net/ac"
	.word    0x02260A5C          ; 02246458
	; func pointer -> UiUsa_02247128
	.word    0x02247128          ; 0224645C


DwcSub_02246460::
; Leaf function (calls nothing)
; arm at 0x02246460, 0x7C bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x70]          ; 02246460 70209fe5
	cmp      r0, #0                   ; 02246464 000050e3
	strb     r0, [r2]                 ; 02246468 0000c2e5
	str      r1, [r2, #8]             ; 0224646C 081082e5
	blt      .loc_0224647C            ; 02246470 010000ba
	cmp      r0, #6                   ; 02246474 060050e3
	ble      .loc_02246484            ; 02246478 010000da
.loc_0224647C:
	mov      r0, #0                   ; 0224647C 0000a0e3
	bx       lr                       ; 02246480 1eff2fe1
.loc_02246484:
	lsl      r2, r1, #0x1c            ; 02246484 012ea0e1
	lsr      r2, r2, #0x1c            ; 02246488 222ea0e1
	cmp      r2, #1                   ; 0224648C 010052e3
	movhi    r0, #0                   ; 02246490 0000a083
	bxhi     lr                       ; 02246494 1eff2f81
	lsr      r1, r1, #4               ; 02246498 2112a0e1
	tst      r1, #2                   ; 0224649C 020011e3
	movne    r0, #0                   ; 022464A0 0000a013
	bxne     lr                       ; 022464A4 1eff2f11
	cmp      r0, #0                   ; 022464A8 000050e3
	beq      .loc_022464BC            ; 022464AC 0200000a
	tst      r1, #1                   ; 022464B0 010011e3
	movne    r0, #0                   ; 022464B4 0000a013
	bxne     lr                       ; 022464B8 1eff2f11
.loc_022464BC:
	cmp      r0, #0                   ; 022464BC 000050e3
	bne      .loc_022464D0            ; 022464C0 0200001a
	tst      r1, #1                   ; 022464C4 010011e3
	moveq    r0, #0                   ; 022464C8 0000a003
	bxeq     lr                       ; 022464CC 1eff2f01
.loc_022464D0:
	mov      r0, #1                   ; 022464D0 0100a0e3
	bx       lr                       ; 022464D4 1eff2fe1
	.word    0x02263F6C          ; 022464D8


DwcSub_022464DC::
; Accesses hardware: Engine B display regs; IME/IE/IF interrupt regs
; arm at 0x022464DC, 0xD4 bytes, class: display
; calls: DwcSub_0225CCA8, DwcSub_0225BD94, DwcSub_0225C6AC, DwcSub_0225CEB8, DwcUtilityLoad, DwcSub_0225BEEC, DwcSub_0225AF50, Sub_0225BE48 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 022464DC 18402de9
	sub      sp, sp, #4               ; 022464E0 04d04de2
	; HW: IME/IE/IF interrupt regs
	ldr      r2, [pc, #0xb8]          ; 022464E4 b8209fe5
	mov      r0, #0                   ; 022464E8 0000a0e3
	; HW: IME/IE/IF interrupt regs
	ldrh     r1, [r2]                 ; 022464EC b010d2e1
	; HW: IME/IE/IF interrupt regs
	strh     r0, [r2]                 ; 022464F0 b000c2e1
	bl       Display_02001934         ; 022464F4 0eedf6eb
	; HW: Engine B display regs
	ldr      r1, [pc, #0xa8]          ; 022464F8 a8109fe5
	; HW: Engine B display regs
	ldr      r0, [r1]                 ; 022464FC 000091e5
	bic      r0, r0, #0x10000         ; 02246500 0108c0e3
	; HW: Engine B display regs
	str      r0, [r1]                 ; 02246504 000081e5
	bl       Thunk_020069C4           ; 02246508 2d01f7eb
	cmp      r0, #0                   ; 0224650C 000050e3
	bne      .loc_02246518            ; 02246510 0000001a
	bl       CacheMpu_020076A4        ; 02246514 6204f7eb
.loc_02246518:
	bl       Thunk_02006BB0           ; 02246518 a401f7eb
	cmp      r0, #0                   ; 0224651C 000050e3
	bne      .loc_02246528            ; 02246520 0000001a
	bl       CacheMpu_020076A4        ; 02246524 5e04f7eb
.loc_02246528:
	mov      r4, #0                   ; 02246528 0040a0e3
	mov      r0, r4                   ; 0224652C 0400a0e1
	bl       Display_020018EC         ; 02246530 edecf6eb
	bl       Thunk_020016F8           ; 02246534 6fecf6eb
	sub      r0, r4, #1               ; 02246538 010044e2
	bl       Filesys_0200D43C         ; 0224653C be1bf7eb
	bl       Sub_0200D758             ; 02246540 841cf7eb
	bl       Sub_0200EED0             ; 02246544 6122f7eb
	bl       Display_02001934         ; 02246548 f9ecf6eb
	; HW: Engine B display regs
	ldr      r1, [pc, #0x54]          ; 0224654C 54109fe5
	; HW: Engine B display regs
	ldr      r0, [r1]                 ; 02246550 000091e5
	bic      r0, r0, #0x10000         ; 02246554 0108c0e3
	; HW: Engine B display regs
	str      r0, [r1]                 ; 02246558 000081e5
	bl       DwcSub_0225CCA8          ; 0224655C d15900eb
	ldr      r0, [pc, #0x44]          ; 02246560 44009fe5
	ldr      r0, [r0, #4]             ; 02246564 040090e5
	bl       DwcSub_0225BD94          ; 02246568 095600eb
	bl       DwcSub_0225C6AC          ; 0224656C 4e5800eb
	bl       DwcSub_0225CEB8          ; 02246570 505a00eb
	bl       DwcUtilityLoad           ; 02246574 494f00eb
	bl       DwcSub_0225BEEC          ; 02246578 5b5600eb
	bl       DwcSub_0225AF50          ; 0224657C 735200eb
	mov      r0, #0x700               ; 02246580 070ca0e3
	mov      r1, #0x20                ; 02246584 2010a0e3
	bl       Sub_0225BE48             ; 02246588 2e5600eb
	str      r0, [sp]                 ; 0224658C 00008de5
	bl       GamespySub_0206021C      ; 02246590 2167f8eb
	add      r0, sp, #0               ; 02246594 00008de2
	bl       Sub_0225BE6C             ; 02246598 335600eb
	add      sp, sp, #4               ; 0224659C 04d08de2
	pop      {r3, r4, pc}             ; 022465A0 1880bde8
	; HW: IME/IE/IF interrupt regs
	.word    0x04000208          ; 022465A4
	; HW: Engine B display regs
	.word    0x04001000          ; 022465A8
	.word    0x02263F6C          ; 022465AC


DwcSub_022465B0::
; Accesses hardware: 3D render regs (DISP3DCNT/capture/master bright); Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs; POSTFLG/POWCNT
; arm at 0x022465B0, 0x26C bytes, class: display
; calls: DwcSub_0225B258, DwcSub_0225C848, DwcSub_0225C9D0, DwcSub_0225A728
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 022465B0 f84f2de9
	mov      r0, #0                   ; 022465B4 0000a0e3
	bl       Display_020018EC         ; 022465B8 cbecf6eb
	mov      r0, #1                   ; 022465BC 0100a0e3
	bl       Vram_020036F0            ; 022465C0 4af4f6eb
	mov      r0, #2                   ; 022465C4 0200a0e3
	bl       Vram_020038F4            ; 022465C8 c9f4f6eb
	mov      r1, #0                   ; 022465CC 0010a0e3
	mov      r0, #1                   ; 022465D0 0100a0e3
	mov      r2, r1                   ; 022465D4 0120a0e1
	bl       Display_020019B8         ; 022465D8 f6ecf6eb
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      sl, #0x4000000           ; 022465DC 01a3a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [sl]                 ; 022465E0 00109ae5
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	add      r0, sl, #0x6c            ; 022465E4 6c008ae2
	bic      r1, r1, #0x1f00          ; 022465E8 1f1cc1e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r1, [sl]                 ; 022465EC 00108ae5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r2, [sl]                 ; 022465F0 00209ae5
	mov      r1, #0                   ; 022465F4 0010a0e3
	bic      r2, r2, #0xe000          ; 022465F8 0e2ac2e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r2, [sl]                 ; 022465FC 00208ae5
	bl       Sub_02001A3C             ; 02246600 0dedf6eb
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [sl]                 ; 02246604 00109ae5
	ldr      r4, [pc, #0x1fc]         ; 02246608 fc419fe5
	ldr      fp, [pc, #0x1fc]         ; 0224660C fcb19fe5
	and      r1, r1, r4               ; 02246610 041001e0
	orr      r1, r1, #0x10            ; 02246614 101081e3
	orr      r1, r1, #0x200000        ; 02246618 021681e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r1, [sl]                 ; 0224661C 00108ae5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r1, [sl, #8]             ; 02246620 b810dae1
	ldr      r0, [pc, #0x1e8]         ; 02246624 e8019fe5
	and      r1, r1, fp               ; 02246628 0b1001e0
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r1, [sl, #8]             ; 0224662C b810cae1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r2, [sl, #0xa]           ; 02246630 ba20dae1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	add      r5, r0, #0x3e00000       ; 02246634 3e5680e2
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	add      r0, sl, #0x50            ; 02246638 50008ae2
	and      r2, r2, fp               ; 0224663C 0b2002e0
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r2, [sl, #0xa]           ; 02246640 ba20cae1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r3, [sl, #0xc]           ; 02246644 bc30dae1
	mov      r1, #0x3f                ; 02246648 3f10a0e3
	mov      r2, #0x10                ; 0224664C 1020a0e3
	and      r3, r3, fp               ; 02246650 0b3003e0
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r3, [sl, #0xc]           ; 02246654 bc30cae1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r3, [sl, #0xe]           ; 02246658 be30dae1
	and      r3, r3, fp               ; 0224665C 0b3003e0
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r3, [sl, #0xe]           ; 02246660 be30cae1
	mov      r3, #0                   ; 02246664 0030a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r3, [r5]                 ; 02246668 003085e5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r3, [sl, #0x14]          ; 0224666C 14308ae5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r3, [sl, #0x18]          ; 02246670 18308ae5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r3, [sl, #0x1c]          ; 02246674 1c308ae5
	bl       #0x2001b20               ; 02246678 28edf6eb
	mov      r0, #0x80                ; 0224667C 8000a0e3
	bl       Vram_02003FD4            ; 02246680 53f6f6eb
	mov      r0, #0x100               ; 02246684 010ca0e3
	bl       Vram_02004070            ; 02246688 78f6f6eb
	mov      r0, #0                   ; 0224668C 0000a0e3
	bl       Display_02001A20         ; 02246690 e2ecf6eb
	; HW: Engine B display regs
	add      sb, sl, #0x1000          ; 02246694 019a8ae2
	; HW: Engine B display regs
	ldr      r0, [sb]                 ; 02246698 000099e5
	ldr      r8, [pc, #0x174]         ; 0224669C 74819fe5
	bic      r0, r0, #0x1f00          ; 022466A0 1f0cc0e3
	; HW: Engine B display regs
	str      r0, [sb]                 ; 022466A4 000089e5
	; HW: Engine B display regs
	ldr      r1, [sb]                 ; 022466A8 001099e5
	mov      r0, r8                   ; 022466AC 0800a0e1
	bic      r1, r1, #0xe000          ; 022466B0 0e1ac1e3
	; HW: Engine B display regs
	str      r1, [sb]                 ; 022466B4 001089e5
	mov      r1, #0                   ; 022466B8 0010a0e3
	bl       Sub_02001A3C             ; 022466BC deecf6eb
	; HW: Engine B display regs
	ldr      r0, [sb]                 ; 022466C0 000099e5
	sub      r7, r8, #0x64            ; 022466C4 647048e2
	and      r0, r0, r4               ; 022466C8 040000e0
	orr      r0, r0, #0x10            ; 022466CC 100080e3
	; HW: Engine B display regs
	str      r0, [sb]                 ; 022466D0 000089e5
	ldrh     r0, [r7]                 ; 022466D4 b000d7e1
	sub      r6, r8, #0x62            ; 022466D8 626048e2
	sub      r5, r8, #0x60            ; 022466DC 605048e2
	and      r0, r0, fp               ; 022466E0 0b0000e0
	strh     r0, [r7]                 ; 022466E4 b000c7e1
	ldrh     r0, [r6]                 ; 022466E8 b000d6e1
	sub      r4, r8, #0x5e            ; 022466EC 5e4048e2
	mov      r1, #0x3f                ; 022466F0 3f10a0e3
	and      r0, r0, fp               ; 022466F4 0b0000e0
	strh     r0, [r6]                 ; 022466F8 b000c6e1
	ldrh     r3, [r5]                 ; 022466FC b030d5e1
	mov      r2, #0x10                ; 02246700 1020a0e3
	sub      r0, r8, #0x1c            ; 02246704 1c0048e2
	and      r3, r3, fp               ; 02246708 0b3003e0
	strh     r3, [r5]                 ; 0224670C b030c5e1
	ldrh     r3, [r4]                 ; 02246710 b030d4e1
	and      r3, r3, fp               ; 02246714 0b3003e0
	strh     r3, [r4]                 ; 02246718 b030c4e1
	mov      r3, #0                   ; 0224671C 0030a0e3
	; HW: Engine B display regs
	str      r3, [r8, #-0x5c]         ; 02246720 5c3008e5
	; HW: Engine B display regs
	str      r3, [r8, #-0x58]         ; 02246724 583008e5
	; HW: Engine B display regs
	str      r3, [r8, #-0x54]         ; 02246728 543008e5
	; HW: Engine B display regs
	str      r3, [r8, #-0x50]         ; 0224672C 503008e5
	bl       #0x2001b20               ; 02246730 faecf6eb
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [sl, #8]             ; 02246734 b800dae1
	and      r0, r0, #0x43            ; 02246738 430000e2
	orr      r0, r0, #0xc00           ; 0224673C 030b80e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [sl, #8]             ; 02246740 b800cae1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [sl, #0xa]           ; 02246744 ba00dae1
	and      r0, r0, #0x43            ; 02246748 430000e2
	orr      r0, r0, #0x108           ; 0224674C 420f80e3
	orr      r0, r0, #0xc00           ; 02246750 030b80e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [sl, #0xa]           ; 02246754 ba00cae1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [sl, #0xc]           ; 02246758 bc00dae1
	and      r0, r0, #0x43            ; 0224675C 430000e2
	orr      r0, r0, #0xe10           ; 02246760 e10e80e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [sl, #0xc]           ; 02246764 bc00cae1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [sl, #0xe]           ; 02246768 be00dae1
	and      r0, r0, #0x43            ; 0224676C 430000e2
	orr      r0, r0, #0xf10           ; 02246770 f10e80e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [sl, #0xe]           ; 02246774 be00cae1
	ldrh     r0, [r7]                 ; 02246778 b000d7e1
	and      r0, r0, #0x43            ; 0224677C 430000e2
	orr      r0, r0, #0xc00           ; 02246780 030b80e3
	strh     r0, [r7]                 ; 02246784 b000c7e1
	ldrh     r0, [r6]                 ; 02246788 b000d6e1
	and      r0, r0, #0x43            ; 0224678C 430000e2
	orr      r0, r0, #0xd00           ; 02246790 0d0c80e3
	strh     r0, [r6]                 ; 02246794 b000c6e1
	ldrh     r0, [r5]                 ; 02246798 b000d5e1
	and      r0, r0, #0x43            ; 0224679C 430000e2
	orr      r0, r0, #0xe00           ; 022467A0 0e0c80e3
	strh     r0, [r5]                 ; 022467A4 b000c5e1
	ldrh     r0, [r4]                 ; 022467A8 b000d4e1
	and      r0, r0, #0x43            ; 022467AC 430000e2
	orr      r0, r0, #0xf00           ; 022467B0 0f0c80e3
	strh     r0, [r4]                 ; 022467B4 b000c4e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [sl]                 ; 022467B8 00009ae5
	; HW: POSTFLG/POWCNT
	add      r1, sl, #0x304           ; 022467BC c11f8ae2
	bic      r0, r0, #0x38000000      ; 022467C0 0e03c0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r0, [sl]                 ; 022467C4 00008ae5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [sl]                 ; 022467C8 00009ae5
	bic      r0, r0, #0x7000000       ; 022467CC 0704c0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r0, [sl]                 ; 022467D0 00008ae5
	; HW: POSTFLG/POWCNT
	ldrh     r0, [r1]                 ; 022467D4 b000d1e1
	bic      r0, r0, #0x8000          ; 022467D8 0209c0e3
	; HW: POSTFLG/POWCNT
	strh     r0, [r1]                 ; 022467DC b000c1e1
	bl       DwcSub_0225B258          ; 022467E0 9c5200eb
	bl       DwcSub_0225C848          ; 022467E4 175800eb
	bl       DwcSub_0225C9D0          ; 022467E8 785800eb
	bl       DwcSub_0225A728          ; 022467EC cd4f00eb
	bl       Display_02001974         ; 022467F0 5fecf6eb
	; HW: Engine B display regs
	ldr      r1, [sb]                 ; 022467F4 001099e5
	mov      r0, #1                   ; 022467F8 0100a0e3
	orr      r1, r1, #0x10000         ; 022467FC 011881e3
	; HW: Engine B display regs
	str      r1, [sb]                 ; 02246800 001089e5
	bl       Display_020018EC         ; 02246804 38ecf6eb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02246808 f88fbde8
	.word    0xFFCFFFEF          ; 0224680C
	.word    0x0000FFBF          ; 02246810
	.word    0x00200010          ; 02246814
	.word    0x0400106C          ; 02246818


DwcSub_0224681C::
; Accesses hardware: Engine B display regs
; arm at 0x0224681C, 0x58 bytes, class: display
; calls: DwcSub_0225CEA8, DwcSub_0225BF6C, DwcSub_0225C718, DwcSub_022559B4, DwcSub_0225A7FC, DwcSub_0225C920, DwcSub_0225B338, DwcSub_0225AFA0 ...
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0224681C 08402de9
	bl       Display_02001934         ; 02246820 43ecf6eb
	; HW: Engine B display regs
	ldr      r1, [pc, #0x44]          ; 02246824 44109fe5
	; HW: Engine B display regs
	ldr      r0, [r1]                 ; 02246828 000091e5
	bic      r0, r0, #0x10000         ; 0224682C 0108c0e3
	; HW: Engine B display regs
	str      r0, [r1]                 ; 02246830 000081e5
	bl       DwcSub_0225CEA8          ; 02246834 9b5900eb
	mov      r0, #1                   ; 02246838 0100a0e3
	bl       Power_0200EBBC           ; 0224683C de20f7eb
	bl       DwcSub_0225BF6C          ; 02246840 c95500eb
	bl       DwcSub_0225C718          ; 02246844 b35700eb
	bl       DwcSub_022559B4          ; 02246848 593c00eb
	bl       DwcSub_0225A7FC          ; 0224684C ea4f00eb
	bl       DwcSub_0225C920          ; 02246850 325800eb
	bl       DwcSub_0225B338          ; 02246854 b75200eb
	bl       DwcSub_0225AFA0          ; 02246858 d05100eb
	bl       DwcSub_0225A454          ; 0224685C fc4e00eb
	bl       DwcSub_0225CFBC          ; 02246860 d55900eb
	bl       DwcSub_0225BDDC          ; 02246864 5c5500eb
	bl       DwcSub_0225CD2C          ; 02246868 2f5900eb
	pop      {r3, pc}                 ; 0224686C 0880bde8
	; HW: Engine B display regs
	.word    0x04001000          ; 02246870


Thunk_02246874::
; Thunk/veneer: forwards control to another routine
; arm at 0x02246874, 0x10 bytes
; called from 299 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 02246874 04109fe5
	str      r0, [r1, #0xc]           ; 02246878 0c0081e5
	bx       lr                       ; 0224687C 1eff2fe1
	.word    0x02263F6C          ; 02246880


Sub_02246884::
; Leaf function (calls nothing)
; arm at 0x02246884, 0x14 bytes
; called from 33 known site(s)
	.arm
	ldr      r2, [pc, #8]             ; 02246884 08209fe5
	str      r0, [r2, #0x10]          ; 02246888 100082e5
	str      r1, [r2, #0x14]          ; 0224688C 141082e5
	bx       lr                       ; 02246890 1eff2fe1
	.word    0x02263F6C          ; 02246894


Sub_02246898::
; Leaf function (calls nothing)
; arm at 0x02246898, 0x28 bytes
; called from 2 known site(s)
	.arm
	cmp      r0, #0                   ; 02246898 000050e3
	ldrne    r2, [pc, #0x18]          ; 0224689C 18209f15
	ldrne    r2, [r2, #0x10]          ; 022468A0 10209215
	strne    r2, [r0]                 ; 022468A4 00208015
	cmp      r1, #0                   ; 022468A8 000051e3
	ldrne    r0, [pc, #8]             ; 022468AC 08009f15
	ldrne    r0, [r0, #0x14]          ; 022468B0 14009015
	strne    r0, [r1]                 ; 022468B4 00008115
	bx       lr                       ; 022468B8 1eff2fe1
	.word    0x02263F6C          ; 022468BC


Sub_022468C0::
; Leaf function (calls nothing)
; arm at 0x022468C0, 0x14 bytes
; called from 12 known site(s)
	.arm
	ldr      r2, [pc, #8]             ; 022468C0 08209fe5
	str      r0, [r2, #0x18]          ; 022468C4 180082e5
	str      r1, [r2, #0x1c]          ; 022468C8 1c1082e5
	bx       lr                       ; 022468CC 1eff2fe1
	.word    0x02263F6C          ; 022468D0


Sub_022468D4::
; Leaf function (calls nothing)
; arm at 0x022468D4, 0x28 bytes
; called from 21 known site(s)
	.arm
	cmp      r0, #0                   ; 022468D4 000050e3
	ldrne    r2, [pc, #0x18]          ; 022468D8 18209f15
	ldrne    r2, [r2, #0x18]          ; 022468DC 18209215
	strne    r2, [r0]                 ; 022468E0 00208015
	cmp      r1, #0                   ; 022468E4 000051e3
	ldrne    r0, [pc, #8]             ; 022468E8 08009f15
	ldrne    r0, [r0, #0x1c]          ; 022468EC 1c009015
	strne    r0, [r1]                 ; 022468F0 00008115
	bx       lr                       ; 022468F4 1eff2fe1
	.word    0x02263F6C          ; 022468F8


Thunk_022468FC::
; Thunk/veneer: forwards control to another routine
; arm at 0x022468FC, 0x10 bytes
; called from 9 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 022468FC 04009fe5
	ldrb     r0, [r0]                 ; 02246900 0000d0e5
	bx       lr                       ; 02246904 1eff2fe1
	.word    0x02263F6C          ; 02246908


Sub_0224690C::
; Leaf function (calls nothing)
; arm at 0x0224690C, 0x18 bytes
; called from 5 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0224690C 0c009fe5
	ldr      r0, [r0, #8]             ; 02246910 080090e5
	lsl      r0, r0, #0x1c            ; 02246914 000ea0e1
	lsr      r0, r0, #0x1c            ; 02246918 200ea0e1
	bx       lr                       ; 0224691C 1eff2fe1
	.word    0x02263F6C          ; 02246920


Sub_02246924::
; Leaf function (calls nothing)
; arm at 0x02246924, 0x1C bytes
; called from 4 known site(s)
	.arm
	ldr      r1, [pc, #0x10]          ; 02246924 10109fe5
	ldr      r1, [r1, #8]             ; 02246928 081091e5
	tst      r0, r1, lsr #4           ; 0224692C 210210e1
	movne    r0, #1                   ; 02246930 0100a013
	moveq    r0, #0                   ; 02246934 0000a003
	bx       lr                       ; 02246938 1eff2fe1
	.word    0x02263F6C          ; 0224693C


Sub_02246940::
; Leaf function (calls nothing)
; arm at 0x02246940, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02246940 08009fe5
	mov      r1, #1                   ; 02246944 0110a0e3
	strb     r1, [r0, #1]             ; 02246948 0110c0e5
	bx       lr                       ; 0224694C 1eff2fe1
	.word    0x02263F6C          ; 02246950


Sub_02246954::
; Leaf function (calls nothing)
; arm at 0x02246954, 0x40 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x34]          ; 02246954 34009fe5
	ldrb     r1, [r0]                 ; 02246958 0010d0e5
	cmp      r1, #6                   ; 0224695C 060051e3
	moveq    r0, #0x38                ; 02246960 3800a003
	bxeq     lr                       ; 02246964 1eff2f01
	cmp      r1, #1                   ; 02246968 010051e3
	bne      .loc_02246984            ; 0224696C 0400001a
	ldr      r0, [r0, #8]             ; 02246970 080090e5
	lsr      r0, r0, #4               ; 02246974 2002a0e1
	tst      r0, #2                   ; 02246978 020010e3
	moveq    r0, #0x37                ; 0224697C 3700a003
	bxeq     lr                       ; 02246980 1eff2f01
.loc_02246984:
	add      r0, r1, #0x31            ; 02246984 310081e2
	and      r0, r0, #0xff            ; 02246988 ff0000e2
	bx       lr                       ; 0224698C 1eff2fe1
	.word    0x02263F6C          ; 02246990


UiSub_02246994::
; General logic (not yet identified)
; arm at 0x02246994, 0x38 bytes
; calls: Sub_0225BE48, Sub_0225AE44
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02246994 10402de9
	mov      r0, #0x64                ; 02246998 6400a0e3
	mov      r1, #4                   ; 0224699C 0410a0e3
	bl       Sub_0225BE48             ; 022469A0 285500eb
	mov      r1, r0                   ; 022469A4 0010a0e1
	ldr      r4, [pc, #0x18]          ; 022469A8 18409fe5
	mov      r0, #8                   ; 022469AC 0800a0e3
	str      r1, [r4]                 ; 022469B0 001084e5
	mov      r2, #0xc                 ; 022469B4 0c20a0e3
	bl       Sub_0225AE44             ; 022469B8 215100eb
	ldr      r1, [r4]                 ; 022469BC 001094e5
	str      r0, [r1, #0x60]          ; 022469C0 600081e5
	pop      {r4, pc}                 ; 022469C4 1080bde8
	.word    0x02263F8C          ; 022469C8


Thunk_022469CC::
; Thunk/veneer: forwards control to another routine
; arm at 0x022469CC, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 022469CC 04009fe5
	; func pointer
	ldr      ip, [pc, #4]             ; 022469D0 04c09fe5
	bx       ip                       ; 022469D4 1cff2fe1
	.word    0x02263F8C          ; 022469D8
	; func pointer -> Sub_0225BE6C
	.word    0x0225BE6C          ; 022469DC


UiSub_022469E0::
; General logic (not yet identified)
; arm at 0x022469E0, 0x58 bytes
; calls: Sub_0225AEF8, Sub_0225A59C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022469E0 38402de9
	ldr      r1, [pc, #0x48]          ; 022469E4 48109fe5
	mov      r5, r0                   ; 022469E8 0050a0e1
	ldr      r0, [r1]                 ; 022469EC 000091e5
	ldr      r0, [r0, #0x60]          ; 022469F0 600090e5
	bl       Sub_0225AEF8             ; 022469F4 3f5100eb
	mov      r4, r0                   ; 022469F8 0040a0e1
	add      r1, sp, #0               ; 022469FC 00108de2
	mov      r0, r5                   ; 02246A00 0500a0e1
	mov      r2, #4                   ; 02246A04 0420a0e3
	bl       Sub_0225A59C             ; 02246A08 e34e00eb
	add      r2, r0, #0x20            ; 02246A0C 202080e2
	str      r0, [r4, #8]             ; 02246A10 080084e5
	add      r0, r2, #0x10            ; 02246A14 100082e2
	str      r0, [r4]                 ; 02246A18 000084e5
	ldr      r1, [r2, #4]             ; 02246A1C 041092e5
	mov      r0, r4                   ; 02246A20 0400a0e1
	add      r1, r2, r1               ; 02246A24 011082e0
	add      r1, r1, #8               ; 02246A28 081081e2
	str      r1, [r4, #4]             ; 02246A2C 041084e5
	pop      {r3, r4, r5, pc}         ; 02246A30 3880bde8
	.word    0x02263F8C          ; 02246A34


Sub_02246A38::
; General logic (not yet identified)
; arm at 0x02246A38, 0x2C bytes
; calls: Sub_0225A69C, Sub_0225AEA0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02246A38 10402de9
	mov      r4, r0                   ; 02246A3C 0040a0e1
	ldr      r0, [r4, #8]             ; 02246A40 080094e5
	bl       Sub_0225A69C             ; 02246A44 144f00eb
	ldr      r0, [pc, #0x10]          ; 02246A48 10009fe5
	mov      r1, r4                   ; 02246A4C 0410a0e1
	ldr      r0, [r0]                 ; 02246A50 000090e5
	ldr      r0, [r0, #0x60]          ; 02246A54 600090e5
	bl       Sub_0225AEA0             ; 02246A58 105100eb
	pop      {r4, pc}                 ; 02246A5C 1080bde8
	.word    0x02263F8C          ; 02246A60


Sub_02246A64::
; Leaf function (calls nothing)
; arm at 0x02246A64, 0x18 bytes
; called from 4 known site(s)
	.arm
	lsl      r1, r1, #0x10            ; 02246A64 0118a0e1
	lsr      r1, r1, #0x10            ; 02246A68 2118a0e1
	ldm      r0, {r2, r3}             ; 02246A6C 0c0090e8
	ldr      r0, [r2, r1, lsl #2]     ; 02246A70 010192e7
	add      r0, r3, r0               ; 02246A74 000083e0
	bx       lr                       ; 02246A78 1eff2fe1


Sub_02246A7C::
; Leaf function (calls nothing)
; arm at 0x02246A7C, 0x2C bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02246A7C 08402de9
	lsl      r1, r1, #0x10            ; 02246A80 0118a0e1
	lsr      r1, r1, #0x10            ; 02246A84 2118a0e1
	ldm      r0, {ip, lr}             ; 02246A88 005090e8
	ldr      r0, [ip, r1, lsl #2]     ; 02246A8C 01019ce7
	cmp      r2, #0                   ; 02246A90 000052e3
	add      r0, lr, r0               ; 02246A94 00008ee0
	addge    r3, r3, #0x30            ; 02246A98 303083a2
	lslge    r1, r2, #1               ; 02246A9C 8210a0a1
	strhge   r3, [r0, r1]             ; 02246AA0 b13080a1
	pop      {r3, pc}                 ; 02246AA4 0880bde8


Sub_02246AA8::
; General logic (not yet identified)
; arm at 0x02246AA8, 0xE8 bytes
; calls: Sub_0225BE48, Sub_02246A64, Sub_02246954, Sub_0225954C, Format_02259778, Sub_0225D0B4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02246AA8 78402de9
	sub      sp, sp, #0x1c            ; 02246AAC 1cd04de2
	mov      r4, r0                   ; 02246AB0 0040a0e1
	ldr      r0, [pc, #0xc0]          ; 02246AB4 c0009fe5
	mov      r1, #0x20                ; 02246AB8 2010a0e3
	bl       Sub_0225BE48             ; 02246ABC e15400eb
	ldr      r5, [pc, #0xb8]          ; 02246AC0 b8509fe5
	add      r1, r0, #0x1e000         ; 02246AC4 1e1a80e2
	str      r0, [r5]                 ; 02246AC8 000085e5
	str      r4, [r1, #0x298]         ; 02246ACC 984281e5
	ldr      r0, [r5]                 ; 02246AD0 000095e5
	mov      ip, #0                   ; 02246AD4 00c0a0e3
	add      r0, r0, #0x1e000         ; 02246AD8 1e0a80e2
	strb     ip, [r0, #0x2a0]         ; 02246ADC a0c2c0e5
	ldr      r0, [r5]                 ; 02246AE0 000095e5
	add      r4, sp, #0               ; 02246AE4 00408de2
	add      r0, r0, #0x1e000         ; 02246AE8 1e0a80e2
	; ptr 0x02260AC0
	ldr      lr, [pc, #0x90]          ; 02246AEC 90e09fe5
	strb     ip, [r0, #0x2a1]         ; 02246AF0 a1c2c0e5
	mov      r6, r4                   ; 02246AF4 0460a0e1
	ldm      lr!, {r0, r1, r2, r3}    ; 02246AF8 0f00bee8
	stm      r4!, {r0, r1, r2, r3}    ; 02246AFC 0f00a4e8
	ldm      lr, {r0, r1, r2}         ; 02246B00 07009ee8
	stm      r4, {r0, r1, r2}         ; 02246B04 070084e8
	ldr      r4, [pc, #0x78]          ; 02246B08 78409fe5
	mov      r1, ip                   ; 02246B0C 0c10a0e1
	ldr      r0, [r4]                 ; 02246B10 000094e5
	bl       Sub_02246A64             ; 02246B14 d2ffffeb
	str      r0, [sp, #4]             ; 02246B18 04008de5
	ldr      r0, [r4]                 ; 02246B1C 000094e5
	mov      r1, #1                   ; 02246B20 0110a0e3
	bl       Sub_02246A64             ; 02246B24 ceffffeb
	str      r0, [sp, #8]             ; 02246B28 08008de5
	bl       Sub_02246954             ; 02246B2C 88ffffeb
	strb     r0, [sp, #0x18]          ; 02246B30 1800cde5
	ldr      r0, [r5]                 ; 02246B34 000095e5
	mov      r1, r6                   ; 02246B38 0610a0e1
	bl       Sub_0225954C             ; 02246B3C 824a00eb
	bl       Format_02259778          ; 02246B40 0c4b00eb
	cmp      r0, #0                   ; 02246B44 000050e3
	bne      .loc_02246B50            ; 02246B48 0000001a
	bl       CacheMpu_020076A4        ; 02246B4C d402f7eb
.loc_02246B50:
	mov      r0, #0                   ; 02246B50 0000a0e3
	; func pointer
	ldr      r1, [pc, #0x30]          ; 02246B54 30109fe5
	mov      r2, r0                   ; 02246B58 0020a0e1
	mov      r3, #0x78                ; 02246B5C 7830a0e3
	bl       Sub_0225D0B4             ; 02246B60 535900eb
	ldr      r1, [pc, #0x14]          ; 02246B64 14109fe5
	ldr      r1, [r1]                 ; 02246B68 001091e5
	add      r1, r1, #0x1e000         ; 02246B6C 1e1a81e2
	str      r0, [r1, #0x29c]         ; 02246B70 9c0281e5
	add      sp, sp, #0x1c            ; 02246B74 1cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 02246B78 7880bde8
	.word    0x0001E2A4          ; 02246B7C
	.word    0x02263F90          ; 02246B80
	.word    0x02260AC0          ; 02246B84
	.word    0x02263F98          ; 02246B88
	; func pointer -> Sub_02246C44
	.word    0x02246C44          ; 02246B8C


Sub_02246B90::
; Leaf function (calls nothing)
; arm at 0x02246B90, 0x20 bytes
; called from 3 known site(s)
	.arm
	mov      r0, #0                   ; 02246B90 0000a0e3
	; func pointer
	ldr      r1, [pc, #0xc]           ; 02246B94 0c109fe5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 02246B98 0cc09fe5
	mov      r2, r0                   ; 02246B9C 0020a0e1
	mov      r3, #0x78                ; 02246BA0 7830a0e3
	bx       ip                       ; 02246BA4 1cff2fe1
	; func pointer -> Sub_02246BB0
	.word    0x02246BB0          ; 02246BA8
	; func pointer -> Sub_0225D0B4
	.word    0x0225D0B4          ; 02246BAC


Sub_02246BB0::
; General logic (not yet identified)
; arm at 0x02246BB0, 0x3C bytes
; calls: Sub_0225962C, Sub_0225D158
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02246BB0 10402de9
	mov      r4, r0                   ; 02246BB4 0040a0e1
	bl       Sub_0225962C             ; 02246BB8 9b4a00eb
	cmp      r0, #0                   ; 02246BBC 000050e3
	popeq    {r4, pc}                 ; 02246BC0 1080bd08
	ldr      r0, [pc, #0x1c]          ; 02246BC4 1c009fe5
	mov      r1, r4                   ; 02246BC8 0410a0e1
	ldr      r0, [r0]                 ; 02246BCC 000090e5
	mov      r3, #1                   ; 02246BD0 0130a0e3
	add      r2, r0, #0x1e000         ; 02246BD4 1e2a80e2
	mov      r0, #0                   ; 02246BD8 0000a0e3
	strb     r3, [r2, #0x2a1]         ; 02246BDC a132c2e5
	bl       Sub_0225D158             ; 02246BE0 5c5900eb
	pop      {r4, pc}                 ; 02246BE4 1080bde8
	.word    0x02263F90          ; 02246BE8


Sub_02246BEC::
; Leaf function (calls nothing)
; arm at 0x02246BEC, 0x1C bytes
; called from 6 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02246BEC 10009fe5
	ldr      r0, [r0]                 ; 02246BF0 000090e5
	cmp      r0, #0                   ; 02246BF4 000050e3
	moveq    r0, #1                   ; 02246BF8 0100a003
	movne    r0, #0                   ; 02246BFC 0000a013
	bx       lr                       ; 02246C00 1eff2fe1
	.word    0x02263F90          ; 02246C04


Sub_02246C08::
; Leaf function (calls nothing)
; arm at 0x02246C08, 0x18 bytes
; called from 5 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 02246C08 0c109fe5
	ldr      r1, [r1]                 ; 02246C0C 001091e5
	add      r1, r1, #0x1e000         ; 02246C10 1e1a81e2
	str      r0, [r1, #0x298]         ; 02246C14 980281e5
	bx       lr                       ; 02246C18 1eff2fe1
	.word    0x02263F90          ; 02246C1C


Thunk_02246C20::
; Thunk/veneer: forwards control to another routine
; arm at 0x02246C20, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02246C20 00c09fe5
	bx       ip                       ; 02246C24 1cff2fe1
	; func pointer -> Sub_022597C0
	.word    0x022597C0          ; 02246C28


Sub_02246C2C::
; Leaf function (calls nothing)
; arm at 0x02246C2C, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 02246C2C 0c009fe5
	ldr      r0, [r0]                 ; 02246C30 000090e5
	add      r0, r0, #0x2280          ; 02246C34 8a0d80e2
	add      r0, r0, #0x1c000         ; 02246C38 070980e2
	bx       lr                       ; 02246C3C 1eff2fe1
	.word    0x02263F90          ; 02246C40


Sub_02246C44::
; General logic (not yet identified)
; arm at 0x02246C44, 0x278 bytes
; calls: Sub_022597F4, Sub_02259B28, Thunk_02259B6C, Sub_0225D158, Sub_0225BE6C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02246C44 78402de9
	sub      sp, sp, #4               ; 02246C48 04d04de2
	mov      r5, r0                   ; 02246C4C 0050a0e1
	mov      r4, #1                   ; 02246C50 0140a0e3
	bl       Sub_022597F4             ; 02246C54 e64a00eb
	ldr      r6, [pc, #0x254]         ; 02246C58 54629fe5
	ldr      r0, [r6]                 ; 02246C5C 000096e5
	add      r0, r0, #0x1e000         ; 02246C60 1e0a80e2
	ldrb     r1, [r0, #0x2a0]         ; 02246C64 a012d0e5
	cmp      r1, #0                   ; 02246C68 000051e3
	beq      .loc_02246C9C            ; 02246C6C 0a00000a
	ldrb     r1, [r0, #0x2a1]         ; 02246C70 a112d0e5
	cmp      r1, #0                   ; 02246C74 000051e3
	bne      .loc_02246C9C            ; 02246C78 0700001a
	ldr      r1, [r0, #0x298]         ; 02246C7C 981290e5
	cmp      r1, #0                   ; 02246C80 000051e3
	addeq    sp, sp, #4               ; 02246C84 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 02246C88 7880bd08
	mov      r0, #0                   ; 02246C8C 0000a0e3
	blx      r1                       ; 02246C90 31ff2fe1
	add      sp, sp, #4               ; 02246C94 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02246C98 7880bde8
.loc_02246C9C:
	add      r0, sp, #1               ; 02246C9C 01008de2
	add      r1, sp, #0               ; 02246CA0 00108de2
	bl       Sub_02259B28             ; 02246CA4 9f4b00eb
	ldrb     r0, [sp, #1]             ; 02246CA8 0100dde5
	cmp      r0, #0x1a                ; 02246CAC 1a0050e3
	bgt      .loc_02246D30            ; 02246CB0 1e0000ca
	bge      .loc_02246E20            ; 02246CB4 590000aa
	cmp      r0, #0x14                ; 02246CB8 140050e3
	bgt      .loc_02246D20            ; 02246CBC 170000ca
	cmp      r0, #0                   ; 02246CC0 000050e3
	addge    pc, pc, r0, lsl #2       ; 02246CC4 00f18fa0
	b        .loc_02246EAC            ; 02246CC8 770000ea
.loc_02246CCC:
	b        .loc_02246EAC            ; 02246CCC 760000ea
.loc_02246CD0:
	b        .loc_02246EAC            ; 02246CD0 750000ea
.loc_02246CD4:
	b        .loc_02246EAC            ; 02246CD4 740000ea
.loc_02246CD8:
	b        .loc_02246EAC            ; 02246CD8 730000ea
.loc_02246CDC:
	b        .loc_02246EAC            ; 02246CDC 720000ea
.loc_02246CE0:
	b        .loc_02246D54            ; 02246CE0 1b0000ea
.loc_02246CE4:
	b        .loc_02246EAC            ; 02246CE4 700000ea
.loc_02246CE8:
	b        .loc_02246EAC            ; 02246CE8 6f0000ea
.loc_02246CEC:
	b        .loc_02246EAC            ; 02246CEC 6e0000ea
.loc_02246CF0:
	b        .loc_02246EAC            ; 02246CF0 6d0000ea
.loc_02246CF4:
	b        .loc_02246EAC            ; 02246CF4 6c0000ea
.loc_02246CF8:
	b        .loc_02246EAC            ; 02246CF8 6b0000ea
.loc_02246CFC:
	b        .loc_02246E5C            ; 02246CFC 560000ea
.loc_02246D00:
	b        .loc_02246DA8            ; 02246D00 280000ea
.loc_02246D04:
	b        .loc_02246EAC            ; 02246D04 680000ea
.loc_02246D08:
	b        .loc_02246EAC            ; 02246D08 670000ea
.loc_02246D0C:
	b        .loc_02246EAC            ; 02246D0C 660000ea
.loc_02246D10:
	b        .loc_02246EAC            ; 02246D10 650000ea
.loc_02246D14:
	b        .loc_02246EAC            ; 02246D14 640000ea
.loc_02246D18:
	b        .loc_02246EAC            ; 02246D18 630000ea
.loc_02246D1C:
	b        .loc_02246DE4            ; 02246D1C 300000ea
.loc_02246D20:
	cmp      r0, #0x17                ; 02246D20 170050e3
	beq      .loc_02246DE4            ; 02246D24 2e00000a
	add      sp, sp, #4               ; 02246D28 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02246D2C 7880bde8
.loc_02246D30:
	cmp      r0, #0x1d                ; 02246D30 1d0050e3
	bgt      .loc_02246D44            ; 02246D34 020000ca
	beq      .loc_02246E20            ; 02246D38 3800000a
	add      sp, sp, #4               ; 02246D3C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02246D40 7880bde8
.loc_02246D44:
	cmp      r0, #0x22                ; 02246D44 220050e3
	beq      .loc_02246E98            ; 02246D48 5200000a
	add      sp, sp, #4               ; 02246D4C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02246D50 7880bde8
.loc_02246D54:
	ldrb     r0, [sp]                 ; 02246D54 0000dde5
	cmp      r0, #0                   ; 02246D58 000050e3
	addeq    sp, sp, #4               ; 02246D5C 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 02246D60 7880bd08
	ldr      r0, [r6]                 ; 02246D64 000096e5
	add      r5, r0, #0x2280          ; 02246D68 8a5d80e2
	bl       Thunk_02259B6C           ; 02246D6C 7e4b00eb
	add      r1, r5, #0x1c000         ; 02246D70 071985e2
	mov      r2, #0x16                ; 02246D74 1620a0e3
	bl       Memcpy_02007EA8          ; 02246D78 4a04f7eb
	ldr      r0, [r6]                 ; 02246D7C 000096e5
	add      r0, r0, #0x1e000         ; 02246D80 1e0a80e2
	ldr      r1, [r0, #0x298]         ; 02246D84 981290e5
	cmp      r1, #0                   ; 02246D88 000051e3
	addeq    sp, sp, #4               ; 02246D8C 04d08d02
	strbeq   r4, [r0, #0x2a0]         ; 02246D90 a042c005
	popeq    {r3, r4, r5, r6, pc}     ; 02246D94 7880bd08
	mov      r0, #0                   ; 02246D98 0000a0e3
	blx      r1                       ; 02246D9C 31ff2fe1
	add      sp, sp, #4               ; 02246DA0 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02246DA4 7880bde8
.loc_02246DA8:
	ldrb     r0, [sp]                 ; 02246DA8 0000dde5
	cmp      r0, #0                   ; 02246DAC 000050e3
	addeq    sp, sp, #4               ; 02246DB0 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 02246DB4 7880bd08
	ldr      r0, [r6]                 ; 02246DB8 000096e5
	add      r0, r0, #0x1e000         ; 02246DBC 1e0a80e2
	ldr      r1, [r0, #0x298]         ; 02246DC0 981290e5
	cmp      r1, #0                   ; 02246DC4 000051e3
	addeq    sp, sp, #4               ; 02246DC8 04d08d02
	strbeq   r4, [r0, #0x2a0]         ; 02246DCC a042c005
	popeq    {r3, r4, r5, r6, pc}     ; 02246DD0 7880bd08
	mov      r0, #1                   ; 02246DD4 0100a0e3
	blx      r1                       ; 02246DD8 31ff2fe1
	add      sp, sp, #4               ; 02246DDC 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02246DE0 7880bde8
.loc_02246DE4:
	ldrb     r0, [sp]                 ; 02246DE4 0000dde5
	cmp      r0, #0                   ; 02246DE8 000050e3
	addeq    sp, sp, #4               ; 02246DEC 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 02246DF0 7880bd08
	ldr      r0, [r6]                 ; 02246DF4 000096e5
	add      r0, r0, #0x1e000         ; 02246DF8 1e0a80e2
	ldr      r1, [r0, #0x298]         ; 02246DFC 981290e5
	cmp      r1, #0                   ; 02246E00 000051e3
	addeq    sp, sp, #4               ; 02246E04 04d08d02
	strbeq   r4, [r0, #0x2a0]         ; 02246E08 a042c005
	popeq    {r3, r4, r5, r6, pc}     ; 02246E0C 7880bd08
	mov      r0, #3                   ; 02246E10 0300a0e3
	blx      r1                       ; 02246E14 31ff2fe1
	add      sp, sp, #4               ; 02246E18 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02246E1C 7880bde8
.loc_02246E20:
	ldrb     r0, [sp]                 ; 02246E20 0000dde5
	cmp      r0, #0                   ; 02246E24 000050e3
	addeq    sp, sp, #4               ; 02246E28 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 02246E2C 7880bd08
	ldr      r0, [r6]                 ; 02246E30 000096e5
	add      r0, r0, #0x1e000         ; 02246E34 1e0a80e2
	ldr      r1, [r0, #0x298]         ; 02246E38 981290e5
	cmp      r1, #0                   ; 02246E3C 000051e3
	addeq    sp, sp, #4               ; 02246E40 04d08d02
	strbeq   r4, [r0, #0x2a0]         ; 02246E44 a042c005
	popeq    {r3, r4, r5, r6, pc}     ; 02246E48 7880bd08
	mov      r0, #4                   ; 02246E4C 0400a0e3
	blx      r1                       ; 02246E50 31ff2fe1
	add      sp, sp, #4               ; 02246E54 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02246E58 7880bde8
.loc_02246E5C:
	ldrb     r0, [sp]                 ; 02246E5C 0000dde5
	cmp      r0, #0                   ; 02246E60 000050e3
	addeq    sp, sp, #4               ; 02246E64 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 02246E68 7880bd08
	ldr      r0, [r6]                 ; 02246E6C 000096e5
	add      r0, r0, #0x1e000         ; 02246E70 1e0a80e2
	ldr      r1, [r0, #0x298]         ; 02246E74 981290e5
	cmp      r1, #0                   ; 02246E78 000051e3
	addeq    sp, sp, #4               ; 02246E7C 04d08d02
	strbeq   r4, [r0, #0x2a0]         ; 02246E80 a042c005
	popeq    {r3, r4, r5, r6, pc}     ; 02246E84 7880bd08
	mov      r0, #2                   ; 02246E88 0200a0e3
	blx      r1                       ; 02246E8C 31ff2fe1
	add      sp, sp, #4               ; 02246E90 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02246E94 7880bde8
.loc_02246E98:
	mov      r1, r5                   ; 02246E98 0510a0e1
	mov      r0, #0                   ; 02246E9C 0000a0e3
	bl       Sub_0225D158             ; 02246EA0 ac5800eb
	ldr      r0, [pc, #0xc]           ; 02246EA4 0c009fe5
	bl       Sub_0225BE6C             ; 02246EA8 ef5300eb
.loc_02246EAC:
	add      sp, sp, #4               ; 02246EAC 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02246EB0 7880bde8
	.word    0x02263F90          ; 02246EB4
	.word    0x02263F90          ; 02246EB8


Sub_02246EBC::
; General logic (not yet identified)
; arm at 0x02246EBC, 0x6C bytes
; calls: Sub_0225BE48, Sub_0224208C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02246EBC 08402de9
	sub      sp, sp, #8               ; 02246EC0 08d04de2
	mov      r0, #0xc                 ; 02246EC4 0c00a0e3
	sub      r1, r0, #0x10            ; 02246EC8 101040e2
	bl       Sub_0225BE48             ; 02246ECC dd5300eb
	ldr      r1, [pc, #0x40]          ; 02246ED0 40109fe5
	; func pointer
	ldr      ip, [pc, #0x40]          ; 02246ED4 40c09fe5
	str      r0, [r1]                 ; 02246ED8 000081e5
	; func pointer
	ldr      r2, [pc, #0x3c]          ; 02246EDC 3c209fe5
	; func pointer
	ldr      r3, [pc, #0x3c]          ; 02246EE0 3c309fe5
	str      ip, [sp]                 ; 02246EE4 00c08de5
	mov      ip, #0x800               ; 02246EE8 02cba0e3
	mov      r0, #0xf                 ; 02246EEC 0f00a0e3
	mov      r1, #0x40                ; 02246EF0 4010a0e3
	str      ip, [sp, #4]             ; 02246EF4 04c08de5
	blx      Sub_0224208C             ; 02246EF8 63ecfffa
	cmp      r0, #1                   ; 02246EFC 010050e3
	beq      .loc_02246F08            ; 02246F00 0000000a
	bl       CacheMpu_020076A4        ; 02246F04 e601f7eb
.loc_02246F08:
	mov      r0, #0xa                 ; 02246F08 0a00a0e3
	bl       Sub_02005934             ; 02246F0C 88faf6eb
	add      sp, sp, #8               ; 02246F10 08d08de2
	pop      {r3, pc}                 ; 02246F14 0880bde8
	.word    0x02263F94          ; 02246F18
	; func pointer -> Thunk_02247058
	.word    0x02247058          ; 02246F1C
	; func pointer -> Sub_02247030
	.word    0x02247030          ; 02246F20
	; func pointer -> Thunk_02247048
	.word    0x02247048          ; 02246F24


Sub_02246F28::
; General logic (not yet identified)
; arm at 0x02246F28, 0x24 bytes
; calls: Sub_02242174, Sub_0225BE6C
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 02246F28 08402de9
	blx      Sub_02242174             ; 02246F2C 90ecfffa
	cmp      r0, #1                   ; 02246F30 010050e3
	beq      .loc_02246F3C            ; 02246F34 0000000a
	bl       CacheMpu_020076A4        ; 02246F38 d901f7eb
.loc_02246F3C:
	ldr      r0, [pc, #4]             ; 02246F3C 04009fe5
	bl       Sub_0225BE6C             ; 02246F40 c95300eb
	pop      {r3, pc}                 ; 02246F44 0880bde8
	.word    0x02263F94          ; 02246F48


Sub_02246F4C::
; General logic (not yet identified)
; arm at 0x02246F4C, 0xB8 bytes
; calls: Sub_02242240
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 02246F4C 08402de9
	sub      sp, sp, #0xe8            ; 02246F50 e8d04de2
	ldr      r1, [pc, #0xa4]          ; 02246F54 a4109fe5
	ldr      r1, [r1]                 ; 02246F58 001091e5
	ldr      r1, [r1]                 ; 02246F5C 001091e5
	cmp      r1, #7                   ; 02246F60 070051e3
	addls    pc, pc, r1, lsl #2       ; 02246F64 01f18f90
	b        .loc_02246FF8            ; 02246F68 220000ea
.loc_02246F6C:
	b        .loc_02246F8C            ; 02246F6C 060000ea
.loc_02246F70:
	b        .loc_02246F8C            ; 02246F70 050000ea
.loc_02246F74:
	b        .loc_02246F98            ; 02246F74 070000ea
.loc_02246F78:
	b        .loc_02246F8C            ; 02246F78 030000ea
.loc_02246F7C:
	b        .loc_02246FA4            ; 02246F7C 080000ea
.loc_02246F80:
	b        .loc_02246F8C            ; 02246F80 010000ea
.loc_02246F84:
	b        .loc_02246FB0            ; 02246F84 090000ea
.loc_02246F88:
	b        .loc_02246FF4            ; 02246F88 190000ea
.loc_02246F8C:
	add      sp, sp, #0xe8            ; 02246F8C e8d08de2
	mov      r0, #0                   ; 02246F90 0000a0e3
	pop      {r3, pc}                 ; 02246F94 0880bde8
.loc_02246F98:
	add      sp, sp, #0xe8            ; 02246F98 e8d08de2
	mov      r0, #1                   ; 02246F9C 0100a0e3
	pop      {r3, pc}                 ; 02246FA0 0880bde8
.loc_02246FA4:
	add      sp, sp, #0xe8            ; 02246FA4 e8d08de2
	mov      r0, #2                   ; 02246FA8 0200a0e3
	pop      {r3, pc}                 ; 02246FAC 0880bde8
.loc_02246FB0:
	add      r0, sp, #0               ; 02246FB0 00008de2
	blx      Sub_02242240             ; 02246FB4 a1ecfffa
	cmp      r0, #1                   ; 02246FB8 010050e3
	beq      .loc_02246FC4            ; 02246FBC 0000000a
	bl       CacheMpu_020076A4        ; 02246FC0 b701f7eb
.loc_02246FC4:
	ldr      r0, [sp, #0x20]          ; 02246FC4 20009de5
	cmp      r0, #0                   ; 02246FC8 000050e3
	blt      .loc_02246FE8            ; 02246FCC 050000ba
	cmp      r0, #3                   ; 02246FD0 030050e3
	ldrle    r0, [sp, #0x24]          ; 02246FD4 24009dd5
	cmple    r0, #1                   ; 02246FD8 010050d3
	addeq    sp, sp, #0xe8            ; 02246FDC e8d08d02
	moveq    r0, #3                   ; 02246FE0 0300a003
	popeq    {r3, pc}                 ; 02246FE4 0880bd08
.loc_02246FE8:
	add      sp, sp, #0xe8            ; 02246FE8 e8d08de2
	mov      r0, #5                   ; 02246FEC 0500a0e3
	pop      {r3, pc}                 ; 02246FF0 0880bde8
.loc_02246FF4:
	mov      r0, #4                   ; 02246FF4 0400a0e3
.loc_02246FF8:
	add      sp, sp, #0xe8            ; 02246FF8 e8d08de2
	pop      {r3, pc}                 ; 02246FFC 0880bde8
	.word    0x02263F94          ; 02247000


Sub_02247004::
; General logic (not yet identified)
; arm at 0x02247004, 0x2C bytes
; calls: Sub_02242240, Sub_022553F0
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02247004 08402de9
	sub      sp, sp, #0xe8            ; 02247008 e8d04de2
	add      r0, sp, #0               ; 0224700C 00008de2
	blx      Sub_02242240             ; 02247010 8aecfffa
	cmp      r0, #1                   ; 02247014 010050e3
	beq      .loc_02247020            ; 02247018 0000000a
	bl       CacheMpu_020076A4        ; 0224701C a001f7eb
.loc_02247020:
	add      r0, sp, #0               ; 02247020 00008de2
	bl       Sub_022553F0             ; 02247024 f13800eb
	add      sp, sp, #0xe8            ; 02247028 e8d08de2
	pop      {r3, pc}                 ; 0224702C 0880bde8


Sub_02247030::
; Leaf function (calls nothing)
; arm at 0x02247030, 0x18 bytes
; called from 0 known site(s)
	.arm
	ldr      r3, [pc, #0xc]           ; 02247030 0c309fe5
	ldm      r0, {r0, r1, r2}         ; 02247034 070090e8
	ldr      r3, [r3]                 ; 02247038 003093e5
	stm      r3, {r0, r1, r2}         ; 0224703C 070083e8
	bx       lr                       ; 02247040 1eff2fe1
	.word    0x02263F94          ; 02247044


Thunk_02247048::
; Thunk/veneer: forwards control to another routine
; arm at 0x02247048, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 02247048 04c09fe5
	mov      r1, #0x20                ; 0224704C 2010a0e3
	bx       ip                       ; 02247050 1cff2fe1
	; func pointer -> Sub_0225BE48
	.word    0x0225BE48          ; 02247054


Thunk_02247058::
; Thunk/veneer: forwards control to another routine
; arm at 0x02247058, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02247058 00c09fe5
	bx       ip                       ; 0224705C 1cff2fe1
	; func pointer -> Sub_0225BEB0
	.word    0x0225BEB0          ; 02247060


Display_02247064::
; General logic (not yet identified)
; arm at 0x02247064, 0x48 bytes, class: display
; calls: Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02247064 70402de9
	mov      r6, #3                   ; 02247068 0360a0e3
	mov      r5, #0x3f                ; 0224706C 3f50a0e3
	mov      r4, #0x14                ; 02247070 1440a0e3
	mov      r0, r6                   ; 02247074 0600a0e1
	mov      r2, r5                   ; 02247078 0520a0e1
	mov      r3, r4                   ; 0224707C 0430a0e1
	mov      r1, #1                   ; 02247080 0110a0e3
	bl       Display_0225AFD8         ; 02247084 d34f00eb
	mov      r0, r6                   ; 02247088 0600a0e1
	mov      r2, r5                   ; 0224708C 0520a0e1
	mov      r3, r4                   ; 02247090 0430a0e1
	mov      r1, #0                   ; 02247094 0010a0e3
	bl       Display_0225AFD8         ; 02247098 ce4f00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224709C 04009fe5
	bl       Thunk_02246874           ; 022470A0 f3fdffeb
	pop      {r4, r5, r6, pc}         ; 022470A4 7080bde8
	; func pointer -> Display_022470AC
	.word    0x022470AC          ; 022470A8


Display_022470AC::
; General logic (not yet identified)
; arm at 0x022470AC, 0x7C bytes, class: display
; calls: Sub_0225AFB4, Sub_0225D1C8, Sub_0225ACE4, Thunk_022430B0, Sub_02242E54, Sub_02246A38, Thunk_022469CC, Thunk_02254E24 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022470AC 38402de9
	mov      r5, #1                   ; 022470B0 0150a0e3
	mov      r0, r5                   ; 022470B4 0500a0e1
	bl       Sub_0225AFB4             ; 022470B8 bd4f00eb
	cmp      r0, #0                   ; 022470BC 000050e3
	popne    {r3, r4, r5, pc}         ; 022470C0 3880bd18
	mov      r4, #0                   ; 022470C4 0040a0e3
	mov      r0, r4                   ; 022470C8 0400a0e1
	bl       Sub_0225AFB4             ; 022470CC b84f00eb
	cmp      r0, #0                   ; 022470D0 000050e3
	popne    {r3, r4, r5, pc}         ; 022470D4 3880bd18
	mov      r0, r4                   ; 022470D8 0400a0e1
	mov      r1, r4                   ; 022470DC 0410a0e1
	bl       Sub_0225D1C8             ; 022470E0 385800eb
	mov      r0, r5                   ; 022470E4 0500a0e1
	mov      r1, r4                   ; 022470E8 0410a0e1
	bl       Sub_0225D1C8             ; 022470EC 355800eb
	mov      r0, r5                   ; 022470F0 0500a0e1
	bl       Sub_0225ACE4             ; 022470F4 fa4e00eb
	mov      r0, r4                   ; 022470F8 0400a0e1
	bl       Sub_0225ACE4             ; 022470FC f84e00eb
	bl       Thunk_022430B0           ; 02247100 eaefffeb
	bl       Sub_02242E54             ; 02247104 52efffeb
	ldr      r0, [pc, #0x14]          ; 02247108 14009fe5
	ldr      r0, [r0]                 ; 0224710C 000090e5
	bl       Sub_02246A38             ; 02247110 48feffeb
	bl       Thunk_022469CC           ; 02247114 2cfeffeb
	bl       Thunk_02254E24           ; 02247118 413700eb
	bl       Sub_02246940             ; 0224711C 07feffeb
	pop      {r3, r4, r5, pc}         ; 02247120 3880bde8
	.word    0x02263F98          ; 02247124


UiUsa_02247128::
; Accesses hardware: Engine B display regs
; References strings: "msg/usa.bmg.l" | "char/jtMain.nce.l" | "char/jbMain.nce.l"
; arm at 0x02247128, 0x1D0 bytes, class: display
; calls: UiSub_02254DE4, UiSub_02246994, UiSub_02242E34, UiJbBgHl_02243038, UiSub_02242A9C, Thunk_022468FC, Sub_02246924, UiSub_022469E0 ...
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02247128 10402de9
	bl       UiSub_02254DE4           ; 0224712C 2c3700eb
	bl       UiSub_02246994           ; 02247130 17feffeb
	bl       UiSub_02242E34           ; 02247134 3eefffeb
	bl       UiJbBgHl_02243038        ; 02247138 beefffeb
	bl       UiSub_02242A9C           ; 0224713C 56eeffeb
	bl       Thunk_022468FC           ; 02247140 edfdffeb
	cmp      r0, #1                   ; 02247144 010050e3
	bne      .loc_02247164            ; 02247148 0500001a
	mov      r0, #2                   ; 0224714C 0200a0e3
	bl       Sub_02246924             ; 02247150 f3fdffeb
	cmp      r0, #0                   ; 02247154 000050e3
	beq      .loc_02247164            ; 02247158 0100000a
	; string "msg/usa.bmg.l"
	ldr      r0, [pc, #0x12c]         ; 0224715C 2c019fe5
	b        .loc_02247170            ; 02247160 020000ea
.loc_02247164:
	bl       Thunk_022468FC           ; 02247164 e4fdffeb
	; ptr 0x02260B4C
	ldr      r1, [pc, #0x124]         ; 02247168 24119fe5
	ldr      r0, [r1, r0, lsl #2]     ; 0224716C 000191e7
.loc_02247170:
	bl       UiSub_022469E0           ; 02247170 1afeffeb
	ldr      r1, [pc, #0x11c]         ; 02247174 1c119fe5
	str      r0, [r1]                 ; 02247178 000081e5
	; string "char/jtMain.nce.l"
	ldr      r0, [pc, #0x118]         ; 0224717C 18019fe5
	bl       Sub_02242BC0             ; 02247180 8eeeffeb
	mov      r1, r0                   ; 02247184 0010a0e1
	mov      r0, #1                   ; 02247188 0100a0e3
	bl       UiSub_0225ACB4           ; 0224718C c84e00eb
	; string "char/jbMain.nce.l"
	ldr      r0, [pc, #0x108]         ; 02247190 08019fe5
	bl       Sub_02242BC0             ; 02247194 89eeffeb
	mov      r1, r0                   ; 02247198 0010a0e1
	mov      r0, #0                   ; 0224719C 0000a0e3
	bl       UiSub_0225ACB4           ; 022471A0 c34e00eb
	; string "char/jtBgMain.ncg.l"
	ldr      r0, [pc, #0xf8]          ; 022471A4 f8009fe5
	; func pointer
	ldr      r1, [pc, #0xf8]          ; 022471A8 f8109fe5
	bl       UiSub_02242C24           ; 022471AC 9ceeffeb
	; string "char/jtBgMain.ncl.l"
	ldr      r0, [pc, #0xf4]          ; 022471B0 f4009fe5
	; func pointer
	ldr      r1, [pc, #0xf4]          ; 022471B4 f4109fe5
	bl       UiSub_02242C24           ; 022471B8 99eeffeb
	; string "char/jtObjMain.ncg.l"
	ldr      r0, [pc, #0xf0]          ; 022471BC f0009fe5
	; func pointer
	ldr      r1, [pc, #0xf0]          ; 022471C0 f0109fe5
	bl       UiSub_02242C24           ; 022471C4 96eeffeb
	; string "char/xtObjMain.ncl.l"
	ldr      r0, [pc, #0xec]          ; 022471C8 ec009fe5
	; func pointer
	ldr      r1, [pc, #0xec]          ; 022471CC ec109fe5
	bl       UiSub_02242C24           ; 022471D0 93eeffeb
	; string "char/jbBgStep1.ncg.l"
	ldr      r0, [pc, #0xe8]          ; 022471D4 e8009fe5
	; func pointer
	ldr      r1, [pc, #0xe8]          ; 022471D8 e8109fe5
	bl       UiSub_02242C24           ; 022471DC 90eeffeb
	; string "char/jbBgStep1.ncl.l"
	ldr      r0, [pc, #0xe4]          ; 022471E0 e4009fe5
	; func pointer
	ldr      r1, [pc, #0xe4]          ; 022471E4 e4109fe5
	bl       UiSub_02242C24           ; 022471E8 8deeffeb
	; string "char/jbObjMain.ncg.l"
	ldr      r0, [pc, #0xe0]          ; 022471EC e0009fe5
	; func pointer
	ldr      r1, [pc, #0xe0]          ; 022471F0 e0109fe5
	bl       UiSub_02242C24           ; 022471F4 8aeeffeb
	; string "char/ybObjMain.ncl.l"
	ldr      r0, [pc, #0xdc]          ; 022471F8 dc009fe5
	; func pointer
	ldr      r1, [pc, #0xdc]          ; 022471FC dc109fe5
	bl       UiSub_02242C24           ; 02247200 87eeffeb
	bl       Sub_0224690C             ; 02247204 c0fdffeb
	cmp      r0, #0                   ; 02247208 000050e3
	beq      .loc_0224721C            ; 0224720C 0200000a
	cmp      r0, #1                   ; 02247210 010050e3
	beq      .loc_02247224            ; 02247214 0200000a
	b        .loc_02247230            ; 02247218 040000ea
.loc_0224721C:
	; string "char/jtTop.nsc.l"
	ldr      r0, [pc, #0xc0]          ; 0224721C c0009fe5
	b        .loc_02247228            ; 02247220 000000ea
.loc_02247224:
	; string "char/jtStep1.nsc.l"
	ldr      r0, [pc, #0xbc]          ; 02247224 bc009fe5
.loc_02247228:
	; func pointer
	ldr      r1, [pc, #0xbc]          ; 02247228 bc109fe5
	bl       UiSub_02242C24           ; 0224722C 7ceeffeb
.loc_02247230:
	; HW: Engine B display regs
	ldr      r2, [pc, #0xb8]          ; 02247230 b8209fe5
	mov      r4, #2                   ; 02247234 0240a0e3
	; HW: Engine B display regs
	ldrh     r0, [r2]                 ; 02247238 b000d2e1
	sub      r3, r2, #0x1000          ; 0224723C 013a42e2
	mov      r1, r4                   ; 02247240 0410a0e1
	bic      r0, r0, #3               ; 02247244 0300c0e3
	orr      r0, r0, #3               ; 02247248 030080e3
	; HW: Engine B display regs
	strh     r0, [r2]                 ; 0224724C b000c2e1
	ldrh     r2, [r3]                 ; 02247250 b020d3e1
	mov      r0, #1                   ; 02247254 0100a0e3
	bic      r2, r2, #3               ; 02247258 0320c2e3
	orr      r2, r2, #3               ; 0224725C 032082e3
	strh     r2, [r3]                 ; 02247260 b020c3e1
	ldrh     r2, [r3]                 ; 02247264 b020d3e1
	bic      r2, r2, #3               ; 02247268 0320c2e3
	orr      r2, r2, #3               ; 0224726C 032082e3
	strh     r2, [r3]                 ; 02247270 b020c3e1
	bl       GxDispLayersOn           ; 02247274 fd5100eb
	mov      r1, r4                   ; 02247278 0410a0e1
	mov      r0, #0                   ; 0224727C 0000a0e3
	bl       GxDispLayersOn           ; 02247280 fa5100eb
	; func pointer
	ldr      r0, [pc, #0x68]          ; 02247284 68009fe5
	bl       Thunk_02246874           ; 02247288 79fdffeb
	pop      {r4, pc}                 ; 0224728C 1080bde8
	; ptr to string "msg/usa.bmg.l"
	.word    0x02260B68          ; 02247290
	.word    0x02260B4C          ; 02247294
	.word    0x02263F98          ; 02247298
	; ptr to string "char/jtMain.nce.l"
	.word    0x02260B78          ; 0224729C
	; ptr to string "char/jbMain.nce.l"
	.word    0x02260B8C          ; 022472A0
	; ptr to string "char/jtBgMain.ncg.l"
	.word    0x02260BA0          ; 022472A4
	.word    0x02002C10          ; 022472A8
	; ptr to string "char/jtBgMain.ncl.l"
	.word    0x02260BB4          ; 022472AC
	.word    0x020024A4          ; 022472B0
	; ptr to string "char/jtObjMain.ncg.l"
	.word    0x02260BC8          ; 022472B4
	.word    0x020026DC          ; 022472B8
	; ptr to string "char/xtObjMain.ncl.l"
	.word    0x02260BE0          ; 022472BC
	.word    0x0200255C          ; 022472C0
	; ptr to string "char/jbBgStep1.ncg.l"
	.word    0x02260BF8          ; 022472C4
	.word    0x02002C80          ; 022472C8
	; ptr to string "char/jbBgStep1.ncl.l"
	.word    0x02260C10          ; 022472CC
	.word    0x02002440          ; 022472D0
	; ptr to string "char/jbObjMain.ncg.l"
	.word    0x02260C28          ; 022472D4
	.word    0x02002678          ; 022472D8
	; ptr to string "char/ybObjMain.ncl.l"
	.word    0x02260C40          ; 022472DC
	.word    0x02002500          ; 022472E0
	; ptr to string "char/jtTop.nsc.l"
	.word    0x02260C58          ; 022472E4
	; ptr to string "char/jtStep1.nsc.l"
	.word    0x02260C6C          ; 022472E8
	.word    0x02002890          ; 022472EC
	; HW: Engine B display regs
	.word    0x0400100A          ; 022472F0
	; func pointer -> Display_022472F8
	.word    0x022472F8          ; 022472F4


Display_022472F8::
; General logic (not yet identified)
; arm at 0x022472F8, 0x44 bytes, class: display
; calls: Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022472F8 38402de9
	mov      r5, #2                   ; 022472FC 0250a0e3
	mov      r4, #0x14                ; 02247300 1440a0e3
	mov      r0, r5                   ; 02247304 0500a0e1
	mov      r2, r5                   ; 02247308 0520a0e1
	mov      r3, r4                   ; 0224730C 0430a0e1
	mov      r1, #1                   ; 02247310 0110a0e3
	bl       Display_0225AFD8         ; 02247314 2f4f00eb
	mov      r0, r5                   ; 02247318 0500a0e1
	mov      r2, r5                   ; 0224731C 0520a0e1
	mov      r3, r4                   ; 02247320 0430a0e1
	mov      r1, #0                   ; 02247324 0010a0e3
	bl       Display_0225AFD8         ; 02247328 2a4f00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224732C 04009fe5
	bl       Thunk_02246874           ; 02247330 4ffdffeb
	pop      {r3, r4, r5, pc}         ; 02247334 3880bde8
	; func pointer -> Sub_0224733C
	.word    0x0224733C          ; 02247338


Sub_0224733C::
; General logic (not yet identified)
; arm at 0x0224733C, 0x7C bytes
; calls: Sub_0225AFB4, Sub_0224690C, Sub_02246884, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224733C 38402de9
	mov      r5, #1                   ; 02247340 0150a0e3
	mov      r0, r5                   ; 02247344 0500a0e1
	bl       Sub_0225AFB4             ; 02247348 194f00eb
	cmp      r0, #0                   ; 0224734C 000050e3
	popne    {r3, r4, r5, pc}         ; 02247350 3880bd18
	mov      r4, #0                   ; 02247354 0040a0e3
	mov      r0, r4                   ; 02247358 0400a0e1
	bl       Sub_0225AFB4             ; 0224735C 144f00eb
	cmp      r0, #0                   ; 02247360 000050e3
	popne    {r3, r4, r5, pc}         ; 02247364 3880bd18
	bl       Sub_0224690C             ; 02247368 67fdffeb
	cmp      r0, #0                   ; 0224736C 000050e3
	beq      .loc_02247380            ; 02247370 0200000a
	cmp      r0, #1                   ; 02247374 010050e3
	beq      .loc_02247398            ; 02247378 0600000a
	pop      {r3, r4, r5, pc}         ; 0224737C 3880bde8
.loc_02247380:
	mov      r0, r4                   ; 02247380 0400a0e1
	mov      r1, r5                   ; 02247384 0510a0e1
	bl       Sub_02246884             ; 02247388 3dfdffeb
	; func pointer
	ldr      r0, [pc, #0x1c]          ; 0224738C 1c009fe5
	bl       Thunk_02246874           ; 02247390 37fdffeb
	pop      {r3, r4, r5, pc}         ; 02247394 3880bde8
.loc_02247398:
	mov      r0, r5                   ; 02247398 0500a0e1
	mov      r1, r5                   ; 0224739C 0510a0e1
	bl       Sub_02246884             ; 022473A0 37fdffeb
	; func pointer
	ldr      r0, [pc, #8]             ; 022473A4 08009fe5
	bl       Thunk_02246874           ; 022473A8 31fdffeb
	pop      {r3, r4, r5, pc}         ; 022473AC 3880bde8
	; func pointer -> Sub_022473B8
	.word    0x022473B8          ; 022473B0
	; func pointer -> Sub_022516C4
	.word    0x022516C4          ; 022473B4


Sub_022473B8::
; General logic (not yet identified)
; arm at 0x022473B8, 0x80 bytes
; calls: UiYbBgStep11_02247438, Sub_022430C4, UiJtNull_02242AB0, Sub_022564E4, Sub_02242F18, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 022473B8 10402de9
	bl       UiYbBgStep11_02247438    ; 022473BC 1d0000eb
	mov      r4, #0                   ; 022473C0 0040a0e3
	mov      r0, r4                   ; 022473C4 0400a0e1
	bl       Sub_022430C4             ; 022473C8 3defffeb
	mov      r0, #0x2e                ; 022473CC 2e00a0e3
	mov      r2, r4                   ; 022473D0 0420a0e1
	sub      r1, r0, #0x2f            ; 022473D4 2f1040e2
	bl       UiJtNull_02242AB0        ; 022473D8 b4edffeb
	mov      r0, #4                   ; 022473DC 0400a0e3
	bl       Sub_022564E4             ; 022473E0 3f3c00eb
	ldr      r0, [pc, #0x34]          ; 022473E4 34009fe5
	; ptr 0x0225FEA4
	ldr      r3, [pc, #0x34]          ; 022473E8 34309fe5
	ldrb     r0, [r0]                 ; 022473EC 0000d0e5
	; ptr 0x0225FEA8
	ldr      r1, [pc, #0x30]          ; 022473F0 30109fe5
	; ptr 0x0225FEA6
	ldr      r2, [pc, #0x30]          ; 022473F4 30209fe5
	lsl      ip, r0, #3               ; 022473F8 80c1a0e1
	ldrh     r0, [r3, ip]             ; 022473FC bc0093e1
	ldrh     r1, [r1, ip]             ; 02247400 bc1091e1
	ldrh     r2, [r2, ip]             ; 02247404 bc2092e1
	; ptr 0x0225FEAA
	ldr      r3, [pc, #0x20]          ; 02247408 20309fe5
	ldrh     r3, [r3, ip]             ; 0224740C bc3093e1
	bl       Sub_02242F18             ; 02247410 c0eeffeb
	; func pointer
	ldr      r0, [pc, #0x18]          ; 02247414 18009fe5
	bl       Thunk_02246874           ; 02247418 15fdffeb
	pop      {r4, pc}                 ; 0224741C 1080bde8
	.word    0x02263F9C          ; 02247420
	.word    0x0225FEA4          ; 02247424
	.word    0x0225FEA8          ; 02247428
	.word    0x0225FEA6          ; 0224742C
	.word    0x0225FEAA          ; 02247430
	; func pointer -> Display_0224751C
	.word    0x0224751C          ; 02247434


UiYbBgStep11_02247438::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/ybBgStep11.ncl.l" | "char/jbBgStep1.ncg.l" | "char/jbBgStep1.ncl.l"
; Contains a loop
; arm at 0x02247438, 0xE4 bytes, class: display
; calls: UiSub_02242C24, Sub_02242BC0, Sub_0225A59C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02247438 08402de9
	sub      sp, sp, #0x18            ; 0224743C 18d04de2
	; string "char/ybBgStep11.ncl.l"
	ldr      ip, [pc, #0xac]          ; 02247440 acc09fe5
	add      r3, sp, #0               ; 02247444 00308de2
	mov      r2, #0xb                 ; 02247448 0b20a0e3
.loc_0224744C:
	ldrb     r0, [ip, #1]             ; 0224744C 0100dce5
	ldrb     r1, [ip], #2             ; 02247450 0210dce4
	subs     r2, r2, #1               ; 02247454 012052e2
	strb     r0, [r3, #1]             ; 02247458 0100c3e5
	strb     r1, [r3], #2             ; 0224745C 0210c3e4
	bne      .loc_0224744C            ; 02247460 f9ffff1a
	; string "char/jbBgStep1.ncg.l"
	ldr      r0, [pc, #0x8c]          ; 02247464 8c009fe5
	; func pointer
	ldr      r1, [pc, #0x8c]          ; 02247468 8c109fe5
	bl       UiSub_02242C24           ; 0224746C ecedffeb
	; string "char/jbBgStep1.ncl.l"
	ldr      r0, [pc, #0x88]          ; 02247470 88009fe5
	; func pointer
	ldr      r1, [pc, #0x88]          ; 02247474 88109fe5
	bl       UiSub_02242C24           ; 02247478 e9edffeb
	; string "char/jb2Menu.nsc.l"
	ldr      r0, [pc, #0x84]          ; 0224747C 84009fe5
	; func pointer
	ldr      r1, [pc, #0x84]          ; 02247480 84109fe5
	bl       UiSub_02242C24           ; 02247484 e6edffeb
	add      r0, sp, #0               ; 02247488 00008de2
	bl       Sub_02242BC0             ; 0224748C cbedffeb
	mov      r1, #0                   ; 02247490 0010a0e3
	mov      r2, #4                   ; 02247494 0420a0e3
	bl       Sub_0225A59C             ; 02247498 3f4c00eb
	ldr      r1, [pc, #0x6c]          ; 0224749C 6c109fe5
	; HW: Engine B display regs
	ldr      r2, [pc, #0x6c]          ; 022474A0 6c209fe5
	str      r0, [r1, #4]             ; 022474A4 040081e5
	; HW: Engine B display regs
	ldrh     r0, [r2]                 ; 022474A8 b000d2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x64]          ; 022474AC 64109fe5
	bic      r0, r0, #3               ; 022474B0 0300c0e3
	orr      r0, r0, #3               ; 022474B4 030080e3
	; HW: Engine B display regs
	strh     r0, [r2]                 ; 022474B8 b000c2e1
	; HW: Engine B display regs
	ldrh     r0, [r2, #2]             ; 022474BC b200d2e1
	bic      r0, r0, #3               ; 022474C0 0300c0e3
	orr      r0, r0, #3               ; 022474C4 030080e3
	; HW: Engine B display regs
	strh     r0, [r2, #2]             ; 022474C8 b200c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 022474CC b000d1e1
	bic      r0, r0, #3               ; 022474D0 0300c0e3
	orr      r0, r0, #3               ; 022474D4 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 022474D8 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 022474DC b200d1e1
	bic      r0, r0, #3               ; 022474E0 0300c0e3
	orr      r0, r0, #3               ; 022474E4 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 022474E8 b200c1e1
	add      sp, sp, #0x18            ; 022474EC 18d08de2
	pop      {r3, pc}                 ; 022474F0 0880bde8
	; ptr to string "char/ybBgStep11.ncl.l"
	.word    0x0225FEB4          ; 022474F4
	; ptr to string "char/jbBgStep1.ncg.l"
	.word    0x02260C80          ; 022474F8
	.word    0x02002C80          ; 022474FC
	; ptr to string "char/jbBgStep1.ncl.l"
	.word    0x02260C98          ; 02247500
	.word    0x02002440          ; 02247504
	; ptr to string "char/jb2Menu.nsc.l"
	.word    0x02260CB0          ; 02247508
	.word    0x02002900          ; 0224750C
	.word    0x02263F9C          ; 02247510
	; HW: Engine B display regs
	.word    0x04001008          ; 02247514
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 02247518


Display_0224751C::
; General logic (not yet identified)
; arm at 0x0224751C, 0x68 bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0224751C f0412de9
	mov      r7, #1                   ; 02247520 0170a0e3
	mov      r8, #2                   ; 02247524 0280a0e3
	mov      r6, #8                   ; 02247528 0860a0e3
	mov      r0, r8                   ; 0224752C 0800a0e1
	mov      r1, r7                   ; 02247530 0710a0e1
	mov      r2, r7                   ; 02247534 0720a0e1
	mov      r3, r6                   ; 02247538 0630a0e1
	bl       Display_0225AFD8         ; 0224753C a54e00eb
	mov      r5, #0                   ; 02247540 0050a0e3
	mov      r4, #0x14                ; 02247544 1440a0e3
	mov      r0, r8                   ; 02247548 0800a0e1
	mov      r1, r5                   ; 0224754C 0510a0e1
	mov      r2, r4                   ; 02247550 0420a0e1
	mov      r3, r6                   ; 02247554 0630a0e1
	bl       Display_0225AFD8         ; 02247558 9e4e00eb
	mov      r0, r7                   ; 0224755C 0700a0e1
	mov      r1, r7                   ; 02247560 0710a0e1
	bl       GxDispLayersOn           ; 02247564 415100eb
	mov      r0, r5                   ; 02247568 0500a0e1
	mov      r1, r4                   ; 0224756C 0410a0e1
	bl       GxDispLayersOn           ; 02247570 3e5100eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02247574 04009fe5
	bl       Thunk_02246874           ; 02247578 bdfcffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 0224757C f081bde8
	; func pointer -> Sub_02247584
	.word    0x02247584          ; 02247580


Sub_02247584::
; General logic (not yet identified)
; arm at 0x02247584, 0x40 bytes
; calls: Sub_0225AFB4, Sub_02242CB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02247584 10402de9
	mov      r0, #1                   ; 02247588 0100a0e3
	bl       Sub_0225AFB4             ; 0224758C 884e00eb
	cmp      r0, #0                   ; 02247590 000050e3
	popne    {r4, pc}                 ; 02247594 1080bd18
	mov      r4, #0                   ; 02247598 0040a0e3
	mov      r0, r4                   ; 0224759C 0400a0e1
	bl       Sub_0225AFB4             ; 022475A0 834e00eb
	cmp      r0, #0                   ; 022475A4 000050e3
	popne    {r4, pc}                 ; 022475A8 1080bd18
	mov      r0, r4                   ; 022475AC 0400a0e1
	bl       Sub_02242CB4             ; 022475B0 bfedffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 022475B4 04009fe5
	bl       Thunk_02246874           ; 022475B8 adfcffeb
	pop      {r4, pc}                 ; 022475BC 1080bde8
	; func pointer -> Sub_022475C4
	.word    0x022475C4          ; 022475C0


Sub_022475C4::
; General logic (not yet identified)
; arm at 0x022475C4, 0x24 bytes
; calls: Sub_02242564, Sub_022425D4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022475C4 08402de9
	bl       Sub_02242564             ; 022475C8 e5ebffeb
	cmn      r0, #2                   ; 022475CC 020070e3
	popeq    {r3, pc}                 ; 022475D0 0880bd08
	bl       Sub_022425D4             ; 022475D4 feebffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 022475D8 04009fe5
	bl       Thunk_02246874           ; 022475DC a4fcffeb
	pop      {r3, pc}                 ; 022475E0 0880bde8
	; func pointer -> Sub_022475E8
	.word    0x022475E8          ; 022475E4


Sub_022475E8::
; General logic (not yet identified)
; arm at 0x022475E8, 0x14 bytes
; calls: Sub_022475FC, Thunk_0224772C, Sub_02247730
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022475E8 08402de9
	bl       Sub_022475FC             ; 022475EC 020000eb
	bl       Thunk_0224772C           ; 022475F0 4d0000eb
	bl       Sub_02247730             ; 022475F4 4d0000eb
	pop      {r3, pc}                 ; 022475F8 0880bde8


Sub_022475FC::
; Contains a loop
; arm at 0x022475FC, 0x130 bytes
; calls: Sub_0225C3A0, Sub_02242578, Sub_02242F18, Sub_0225C258, Sub_0225C298, Sub_022478A4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022475FC 38402de9
	; ptr 0x0225FE94
	ldr      r5, [pc, #0x10c]         ; 02247600 0c519fe5
	mov      r4, #0                   ; 02247604 0040a0e3
.loc_02247608:
	add      r0, r5, r4, lsl #3       ; 02247608 840185e0
	bl       Sub_0225C3A0             ; 0224760C 635300eb
	cmp      r0, #0                   ; 02247610 000050e3
	beq      .loc_02247658            ; 02247614 0f00000a
	mov      r0, #1                   ; 02247618 0100a0e3
	bl       Sub_02242578             ; 0224761C d5ebffeb
	and      r1, r4, #0xff            ; 02247620 ff1004e2
	lsl      r5, r1, #3               ; 02247624 8151a0e1
	; ptr 0x0225FEA4
	ldr      r0, [pc, #0xe8]          ; 02247628 e8009fe5
	; ptr 0x0225FEA8
	ldr      r1, [pc, #0xe8]          ; 0224762C e8109fe5
	; ptr 0x0225FEA6
	ldr      r2, [pc, #0xe8]          ; 02247630 e8209fe5
	; ptr 0x0225FEAA
	ldr      r3, [pc, #0xe8]          ; 02247634 e8309fe5
	ldr      ip, [pc, #0xe8]          ; 02247638 e8c09fe5
	ldrh     r0, [r0, r5]             ; 0224763C b50090e1
	ldrh     r1, [r1, r5]             ; 02247640 b51091e1
	ldrh     r2, [r2, r5]             ; 02247644 b52092e1
	ldrh     r3, [r3, r5]             ; 02247648 b53093e1
	strb     r4, [ip]                 ; 0224764C 0040cce5
	bl       Sub_02242F18             ; 02247650 30eeffeb
	pop      {r3, r4, r5, pc}         ; 02247654 3880bde8
.loc_02247658:
	add      r4, r4, #1               ; 02247658 014084e2
	cmp      r4, #2                   ; 0224765C 020054e3
	blo      .loc_02247608            ; 02247660 e8ffff3a
	mov      r5, #1                   ; 02247664 0150a0e3
	mov      r0, r5                   ; 02247668 0500a0e1
	bl       Sub_0225C258             ; 0224766C f95200eb
	cmp      r0, #0                   ; 02247670 000050e3
	beq      .loc_02247684            ; 02247674 0200000a
	mov      r0, r5                   ; 02247678 0500a0e1
	bl       Sub_02242578             ; 0224767C bdebffeb
	pop      {r3, r4, r5, pc}         ; 02247680 3880bde8
.loc_02247684:
	mov      r4, #2                   ; 02247684 0240a0e3
	mov      r0, r4                   ; 02247688 0400a0e1
	bl       Sub_0225C258             ; 0224768C f15200eb
	cmp      r0, #0                   ; 02247690 000050e3
	beq      .loc_022476A4            ; 02247694 0200000a
	mov      r0, #0                   ; 02247698 0000a0e3
	bl       Sub_02242578             ; 0224769C b5ebffeb
	pop      {r3, r4, r5, pc}         ; 022476A0 3880bde8
.loc_022476A4:
	mov      r0, #0x40                ; 022476A4 4000a0e3
	bl       Sub_0225C298             ; 022476A8 fa5200eb
	cmp      r0, #0                   ; 022476AC 000050e3
	beq      .loc_022476C0            ; 022476B0 0200000a
	mov      r0, r5                   ; 022476B4 0500a0e1
	bl       Sub_022478A4             ; 022476B8 790000eb
	pop      {r3, r4, r5, pc}         ; 022476BC 3880bde8
.loc_022476C0:
	mov      r0, #0x80                ; 022476C0 8000a0e3
	bl       Sub_0225C298             ; 022476C4 f35200eb
	cmp      r0, #0                   ; 022476C8 000050e3
	beq      .loc_022476DC            ; 022476CC 0200000a
	mov      r0, #3                   ; 022476D0 0300a0e3
	bl       Sub_022478A4             ; 022476D4 720000eb
	pop      {r3, r4, r5, pc}         ; 022476D8 3880bde8
.loc_022476DC:
	mov      r0, #0x20                ; 022476DC 2000a0e3
	bl       Sub_0225C298             ; 022476E0 ec5200eb
	cmp      r0, #0                   ; 022476E4 000050e3
	beq      .loc_022476F8            ; 022476E8 0200000a
	mov      r0, #0                   ; 022476EC 0000a0e3
	bl       Sub_022478A4             ; 022476F0 6b0000eb
	pop      {r3, r4, r5, pc}         ; 022476F4 3880bde8
.loc_022476F8:
	mov      r0, #0x10                ; 022476F8 1000a0e3
	bl       Sub_0225C298             ; 022476FC e55200eb
	cmp      r0, #0                   ; 02247700 000050e3
	popeq    {r3, r4, r5, pc}         ; 02247704 3880bd08
	mov      r0, r4                   ; 02247708 0400a0e1
	bl       Sub_022478A4             ; 0224770C 640000eb
	pop      {r3, r4, r5, pc}         ; 02247710 3880bde8
	.word    0x0225FE94          ; 02247714
	.word    0x0225FEA4          ; 02247718
	.word    0x0225FEA8          ; 0224771C
	.word    0x0225FEA6          ; 02247720
	.word    0x0225FEAA          ; 02247724
	.word    0x02263F9C          ; 02247728


Thunk_0224772C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0224772C, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 0224772C 1eff2fe1


Sub_02247730::
; General logic (not yet identified)
; arm at 0x02247730, 0x50 bytes
; calls: Sub_02242564, Sub_022559E0, Thunk_02246874, Sub_02247910
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02247730 08402de9
	bl       Sub_02242564             ; 02247734 8aebffeb
	cmp      r0, #0                   ; 02247738 000050e3
	beq      .loc_0224774C            ; 0224773C 0200000a
	cmp      r0, #1                   ; 02247740 010050e3
	beq      .loc_02247760            ; 02247744 0500000a
	pop      {r3, pc}                 ; 02247748 0880bde8
.loc_0224774C:
	mov      r0, #7                   ; 0224774C 0700a0e3
	bl       Sub_022559E0             ; 02247750 a23800eb
	; func pointer
	ldr      r0, [pc, #0x1c]          ; 02247754 1c009fe5
	bl       Thunk_02246874           ; 02247758 45fcffeb
	pop      {r3, pc}                 ; 0224775C 0880bde8
.loc_02247760:
	mov      r0, #6                   ; 02247760 0600a0e3
	bl       Sub_022559E0             ; 02247764 9d3800eb
	bl       Sub_02247910             ; 02247768 680000eb
	; func pointer
	ldr      r0, [pc, #8]             ; 0224776C 08009fe5
	bl       Thunk_02246874           ; 02247770 3ffcffeb
	pop      {r3, pc}                 ; 02247774 0880bde8
	; func pointer -> Display_02247064
	.word    0x02247064          ; 02247778
	; func pointer -> Sub_02247780
	.word    0x02247780          ; 0224777C


Sub_02247780::
; General logic (not yet identified)
; arm at 0x02247780, 0x20 bytes
; calls: Sub_022425EC, Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02247780 08402de9
	bl       Sub_022425EC             ; 02247784 98ebffeb
	mov      r0, #8                   ; 02247788 0800a0e3
	bl       Sub_0225B1C4             ; 0224778C 8c4e00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02247790 04009fe5
	bl       Thunk_02246874           ; 02247794 36fcffeb
	pop      {r3, pc}                 ; 02247798 0880bde8
	; func pointer -> Display_022477A0
	.word    0x022477A0          ; 0224779C


Display_022477A0::
; General logic (not yet identified)
; arm at 0x022477A0, 0x58 bytes, class: display
; calls: Sub_0225AFB4, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 022477A0 70402de9
	mov      r6, #1                   ; 022477A4 0160a0e3
	mov      r0, r6                   ; 022477A8 0600a0e1
	bl       Sub_0225AFB4             ; 022477AC 004e00eb
	cmp      r0, #0                   ; 022477B0 000050e3
	popne    {r4, r5, r6, pc}         ; 022477B4 7080bd18
	mov      r5, #3                   ; 022477B8 0350a0e3
	mov      r4, #8                   ; 022477BC 0840a0e3
	mov      r0, r5                   ; 022477C0 0500a0e1
	mov      r1, r6                   ; 022477C4 0610a0e1
	mov      r2, r6                   ; 022477C8 0620a0e1
	mov      r3, r4                   ; 022477CC 0430a0e1
	bl       Display_0225AFD8         ; 022477D0 004e00eb
	mov      r0, r5                   ; 022477D4 0500a0e1
	mov      r3, r4                   ; 022477D8 0430a0e1
	mov      r1, #0                   ; 022477DC 0010a0e3
	mov      r2, #0x16                ; 022477E0 1620a0e3
	bl       Display_0225AFD8         ; 022477E4 fb4d00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 022477E8 04009fe5
	bl       Thunk_02246874           ; 022477EC 20fcffeb
	pop      {r4, r5, r6, pc}         ; 022477F0 7080bde8
	; func pointer -> Sub_022477F8
	.word    0x022477F8          ; 022477F4


Sub_022477F8::
; General logic (not yet identified)
; arm at 0x022477F8, 0xAC bytes
; calls: Sub_0225AFB4, Sub_02242FF8, Sub_02242B88, Sub_0225A69C, GxDispLayersOff, Sub_02246884, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 022477F8 70402de9
	mov      r6, #1                   ; 022477FC 0160a0e3
	mov      r0, r6                   ; 02247800 0600a0e1
	bl       Sub_0225AFB4             ; 02247804 ea4d00eb
	cmp      r0, #0                   ; 02247808 000050e3
	popne    {r4, r5, r6, pc}         ; 0224780C 7080bd18
	mov      r5, #0                   ; 02247810 0050a0e3
	mov      r0, r5                   ; 02247814 0500a0e1
	bl       Sub_0225AFB4             ; 02247818 e54d00eb
	cmp      r0, #0                   ; 0224781C 000050e3
	popne    {r4, r5, r6, pc}         ; 02247820 7080bd18
	bl       Sub_02242FF8             ; 02247824 f3edffeb
	bl       Sub_02242B88             ; 02247828 d6ecffeb
	ldr      r4, [pc, #0x64]          ; 0224782C 64409fe5
	ldr      r0, [r4, #4]             ; 02247830 040094e5
	bl       Sub_0225A69C             ; 02247834 984b00eb
	mov      r0, r6                   ; 02247838 0600a0e1
	mov      r1, r6                   ; 0224783C 0610a0e1
	bl       GxDispLayersOff          ; 02247840 9f5000eb
	mov      r0, r5                   ; 02247844 0500a0e1
	mov      r1, #0x14                ; 02247848 1410a0e3
	bl       GxDispLayersOff          ; 0224784C 9c5000eb
	ldrb     r0, [r4]                 ; 02247850 0000d4e5
	cmp      r0, #0                   ; 02247854 000050e3
	beq      .loc_02247868            ; 02247858 0200000a
	cmp      r0, #1                   ; 0224785C 010050e3
	beq      .loc_02247880            ; 02247860 0600000a
	pop      {r4, r5, r6, pc}         ; 02247864 7080bde8
.loc_02247868:
	mov      r0, r6                   ; 02247868 0600a0e1
	mov      r1, r5                   ; 0224786C 0510a0e1
	bl       Sub_02246884             ; 02247870 03fcffeb
	; func pointer
	ldr      r0, [pc, #0x20]          ; 02247874 20009fe5
	bl       Thunk_02246874           ; 02247878 fdfbffeb
	pop      {r4, r5, r6, pc}         ; 0224787C 7080bde8
.loc_02247880:
	mov      r0, r5                   ; 02247880 0500a0e1
	mov      r1, r5                   ; 02247884 0510a0e1
	bl       Sub_02246884             ; 02247888 fdfbffeb
	; func pointer
	ldr      r0, [pc, #0xc]           ; 0224788C 0c009fe5
	bl       Thunk_02246874           ; 02247890 f7fbffeb
	pop      {r4, r5, r6, pc}         ; 02247894 7080bde8
	.word    0x02263F9C          ; 02247898
	; func pointer -> Sub_022516C4
	.word    0x022516C4          ; 0224789C
	; func pointer -> Sub_02248470
	.word    0x02248470          ; 022478A0


Sub_022478A4::
; General logic (not yet identified)
; arm at 0x022478A4, 0x6C bytes
; calls: Sub_022559E0, Sub_02242F18
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 022478A4 10402de9
	cmp      r0, #1                   ; 022478A8 010050e3
	cmpne    r0, #3                   ; 022478AC 03005013
	popeq    {r4, pc}                 ; 022478B0 1080bd08
	ldr      r4, [pc, #0x40]          ; 022478B4 40409fe5
	mov      r0, #8                   ; 022478B8 0800a0e3
	ldrb     r1, [r4]                 ; 022478BC 0010d4e5
	eor      r1, r1, #1               ; 022478C0 011021e2
	strb     r1, [r4]                 ; 022478C4 0010c4e5
	bl       Sub_022559E0             ; 022478C8 443800eb
	ldrb     r2, [r4]                 ; 022478CC 0020d4e5
	; ptr 0x0225FEA4
	ldr      r0, [pc, #0x28]          ; 022478D0 28009fe5
	; ptr 0x0225FEA8
	ldr      r1, [pc, #0x28]          ; 022478D4 28109fe5
	lsl      r4, r2, #3               ; 022478D8 8241a0e1
	; ptr 0x0225FEA6
	ldr      r2, [pc, #0x24]          ; 022478DC 24209fe5
	; ptr 0x0225FEAA
	ldr      r3, [pc, #0x24]          ; 022478E0 24309fe5
	ldrh     r0, [r0, r4]             ; 022478E4 b40090e1
	ldrh     r1, [r1, r4]             ; 022478E8 b41091e1
	ldrh     r2, [r2, r4]             ; 022478EC b42092e1
	ldrh     r3, [r3, r4]             ; 022478F0 b43093e1
	bl       Sub_02242F18             ; 022478F4 87edffeb
	pop      {r4, pc}                 ; 022478F8 1080bde8
	.word    0x02263F9C          ; 022478FC
	.word    0x0225FEA4          ; 02247900
	.word    0x0225FEA8          ; 02247904
	.word    0x0225FEA6          ; 02247908
	.word    0x0225FEAA          ; 0224790C


Sub_02247910::
; General logic (not yet identified)
; arm at 0x02247910, 0x40 bytes
; calls: Sub_022541E4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02247910 08402de9
	; ptr 0x0225FE90
	ldr      r1, [pc, #0x2c]          ; 02247914 2c109fe5
	ldr      r0, [pc, #0x2c]          ; 02247918 2c009fe5
	ldrb     r3, [r1]                 ; 0224791C 0030d1e5
	ldrb     r2, [r1, #1]             ; 02247920 0120d1e5
	ldrb     r1, [r0]                 ; 02247924 0010d0e5
	add      ip, sp, #0               ; 02247928 00c08de2
	strb     r3, [sp]                 ; 0224792C 0030cde5
	strb     r2, [sp, #1]             ; 02247930 0120cde5
	ldrb     r1, [ip, r1]             ; 02247934 0110dce7
	ldr      r0, [r0, #4]             ; 02247938 040090e5
	mov      r2, r1                   ; 0224793C 0120a0e1
	bl       Sub_022541E4             ; 02247940 273200eb
	pop      {r3, pc}                 ; 02247944 0880bde8
	.word    0x0225FE90          ; 02247948
	.word    0x02263F9C          ; 0224794C


Sub_02247950::
; General logic (not yet identified)
; arm at 0x02247950, 0x48 bytes
; calls: UiYb5Multi_02247998, Sub_022430C4, UiJtNull_02242AB0, Sub_02242CEC, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02247950 10402de9
	ldr      r0, [pc, #0x34]          ; 02247954 34009fe5
	mov      r4, #0                   ; 02247958 0040a0e3
	strb     r4, [r0]                 ; 0224795C 0040c0e5
	bl       UiYb5Multi_02247998      ; 02247960 0c0000eb
	mov      r0, #0x12                ; 02247964 1200a0e3
	bl       Sub_022430C4             ; 02247968 d5edffeb
	mov      r0, #0x3b                ; 0224796C 3b00a0e3
	mov      r2, r4                   ; 02247970 0420a0e1
	sub      r1, r0, #0x3c            ; 02247974 3c1040e2
	bl       UiJtNull_02242AB0        ; 02247978 4cecffeb
	mov      r0, #0x17                ; 0224797C 1700a0e3
	bl       Sub_02242CEC             ; 02247980 d9ecffeb
	; func pointer
	ldr      r0, [pc, #8]             ; 02247984 08009fe5
	bl       Thunk_02246874           ; 02247988 b9fbffeb
	pop      {r4, pc}                 ; 0224798C 1080bde8
	.word    0x02263FA4          ; 02247990
	; func pointer -> Display_02247A18
	.word    0x02247A18          ; 02247994


UiYb5Multi_02247998::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/yb5Multi.nsc.l"
; arm at 0x02247998, 0x80 bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02247998 08402de9
	; string "char/yb5Multi.nsc.l"
	ldr      r0, [pc, #0x64]          ; 0224799C 64009fe5
	; func pointer
	ldr      r1, [pc, #0x64]          ; 022479A0 64109fe5
	bl       UiSub_02242C24           ; 022479A4 9eecffeb
	; HW: Engine B display regs
	ldr      r3, [pc, #0x60]          ; 022479A8 60309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x60]          ; 022479AC 60109fe5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 022479B0 b000d3e1
	sub      r2, r3, #0x1000          ; 022479B4 012a43e2
	bic      r0, r0, #3               ; 022479B8 0300c0e3
	orr      r0, r0, #3               ; 022479BC 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 022479C0 b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 022479C4 b200d3e1
	bic      r0, r0, #3               ; 022479C8 0300c0e3
	orr      r0, r0, #3               ; 022479CC 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 022479D0 b200c3e1
	ldrh     r0, [r2]                 ; 022479D4 b000d2e1
	bic      r0, r0, #3               ; 022479D8 0300c0e3
	orr      r0, r0, #3               ; 022479DC 030080e3
	strh     r0, [r2]                 ; 022479E0 b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 022479E4 b000d1e1
	bic      r0, r0, #3               ; 022479E8 0300c0e3
	orr      r0, r0, #3               ; 022479EC 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 022479F0 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 022479F4 b200d1e1
	bic      r0, r0, #3               ; 022479F8 0300c0e3
	orr      r0, r0, #3               ; 022479FC 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 02247A00 b200c1e1
	pop      {r3, pc}                 ; 02247A04 0880bde8
	; ptr to string "char/yb5Multi.nsc.l"
	.word    0x02260CC4          ; 02247A08
	.word    0x02002900          ; 02247A0C
	; HW: Engine B display regs
	.word    0x04001008          ; 02247A10
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 02247A14


Display_02247A18::
; General logic (not yet identified)
; arm at 0x02247A18, 0x68 bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02247A18 f0412de9
	mov      r7, #1                   ; 02247A1C 0170a0e3
	mov      r8, #2                   ; 02247A20 0280a0e3
	mov      r6, #8                   ; 02247A24 0860a0e3
	mov      r0, r8                   ; 02247A28 0800a0e1
	mov      r1, r7                   ; 02247A2C 0710a0e1
	mov      r2, r7                   ; 02247A30 0720a0e1
	mov      r3, r6                   ; 02247A34 0630a0e1
	bl       Display_0225AFD8         ; 02247A38 664d00eb
	mov      r5, #0                   ; 02247A3C 0050a0e3
	mov      r4, #0x15                ; 02247A40 1540a0e3
	mov      r0, r8                   ; 02247A44 0800a0e1
	mov      r1, r5                   ; 02247A48 0510a0e1
	mov      r2, r4                   ; 02247A4C 0420a0e1
	mov      r3, r6                   ; 02247A50 0630a0e1
	bl       Display_0225AFD8         ; 02247A54 5f4d00eb
	mov      r0, r7                   ; 02247A58 0700a0e1
	mov      r1, r7                   ; 02247A5C 0710a0e1
	bl       GxDispLayersOn           ; 02247A60 025000eb
	mov      r0, r5                   ; 02247A64 0500a0e1
	mov      r1, r4                   ; 02247A68 0410a0e1
	bl       GxDispLayersOn           ; 02247A6C ff4f00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02247A70 04009fe5
	bl       Thunk_02246874           ; 02247A74 7efbffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02247A78 f081bde8
	; func pointer -> Sub_02247A80
	.word    0x02247A80          ; 02247A7C


Sub_02247A80::
; General logic (not yet identified)
; arm at 0x02247A80, 0x3C bytes
; calls: Sub_0225AFB4, Sub_02242CB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02247A80 08402de9
	mov      r0, #1                   ; 02247A84 0100a0e3
	bl       Sub_0225AFB4             ; 02247A88 494d00eb
	cmp      r0, #0                   ; 02247A8C 000050e3
	popne    {r3, pc}                 ; 02247A90 0880bd18
	mov      r0, #0                   ; 02247A94 0000a0e3
	bl       Sub_0225AFB4             ; 02247A98 454d00eb
	cmp      r0, #0                   ; 02247A9C 000050e3
	popne    {r3, pc}                 ; 02247AA0 0880bd18
	mov      r0, #3                   ; 02247AA4 0300a0e3
	bl       Sub_02242CB4             ; 02247AA8 81ecffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02247AAC 04009fe5
	bl       Thunk_02246874           ; 02247AB0 6ffbffeb
	pop      {r3, pc}                 ; 02247AB4 0880bde8
	; func pointer -> Sub_02247ABC
	.word    0x02247ABC          ; 02247AB8


Sub_02247ABC::
; General logic (not yet identified)
; arm at 0x02247ABC, 0x24 bytes
; calls: Sub_02242564, Sub_022425D4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02247ABC 08402de9
	bl       Sub_02242564             ; 02247AC0 a7eaffeb
	cmn      r0, #2                   ; 02247AC4 020070e3
	popeq    {r3, pc}                 ; 02247AC8 0880bd08
	bl       Sub_022425D4             ; 02247ACC c0eaffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02247AD0 04009fe5
	bl       Thunk_02246874           ; 02247AD4 66fbffeb
	pop      {r3, pc}                 ; 02247AD8 0880bde8
	; func pointer -> Sub_02247AE0
	.word    0x02247AE0          ; 02247ADC


Sub_02247AE0::
; General logic (not yet identified)
; arm at 0x02247AE0, 0x14 bytes
; calls: Sub_02247AF4, Thunk_02247B30, Sub_02247B34
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02247AE0 08402de9
	bl       Sub_02247AF4             ; 02247AE4 020000eb
	bl       Thunk_02247B30           ; 02247AE8 100000eb
	bl       Sub_02247B34             ; 02247AEC 100000eb
	pop      {r3, pc}                 ; 02247AF0 0880bde8


Sub_02247AF4::
; General logic (not yet identified)
; arm at 0x02247AF4, 0x3C bytes
; calls: Sub_0225C258, Sub_02242578
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02247AF4 10402de9
	mov      r4, #1                   ; 02247AF8 0140a0e3
	mov      r0, r4                   ; 02247AFC 0400a0e1
	bl       Sub_0225C258             ; 02247B00 d45100eb
	cmp      r0, #0                   ; 02247B04 000050e3
	beq      .loc_02247B14            ; 02247B08 0100000a
	mov      r0, r4                   ; 02247B0C 0400a0e1
	bl       Sub_02242578             ; 02247B10 98eaffeb
.loc_02247B14:
	mov      r0, #2                   ; 02247B14 0200a0e3
	bl       Sub_0225C258             ; 02247B18 ce5100eb
	cmp      r0, #0                   ; 02247B1C 000050e3
	popeq    {r4, pc}                 ; 02247B20 1080bd08
	mov      r0, #0                   ; 02247B24 0000a0e3
	bl       Sub_02242578             ; 02247B28 92eaffeb
	pop      {r4, pc}                 ; 02247B2C 1080bde8


Thunk_02247B30::
; Thunk/veneer: forwards control to another routine
; arm at 0x02247B30, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02247B30 1eff2fe1


Sub_02247B34::
; General logic (not yet identified)
; arm at 0x02247B34, 0x68 bytes
; calls: Sub_02242564, Sub_022559E0, Thunk_02246874, Display_02256C3C, Sub_022425EC
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02247B34 08402de9
	bl       Sub_02242564             ; 02247B38 89eaffeb
	cmp      r0, #0                   ; 02247B3C 000050e3
	beq      .loc_02247B50            ; 02247B40 0200000a
	cmp      r0, #1                   ; 02247B44 010050e3
	beq      .loc_02247B64            ; 02247B48 0500000a
	pop      {r3, pc}                 ; 02247B4C 0880bde8
.loc_02247B50:
	mov      r0, #7                   ; 02247B50 0700a0e3
	bl       Sub_022559E0             ; 02247B54 a13700eb
	; func pointer
	ldr      r0, [pc, #0x34]          ; 02247B58 34009fe5
	bl       Thunk_02246874           ; 02247B5C 44fbffeb
	pop      {r3, pc}                 ; 02247B60 0880bde8
.loc_02247B64:
	mov      r0, #6                   ; 02247B64 0600a0e3
	bl       Sub_022559E0             ; 02247B68 9c3700eb
	mov      r2, #1                   ; 02247B6C 0120a0e3
	mov      r1, #0                   ; 02247B70 0010a0e3
	sub      r3, r2, #2               ; 02247B74 023042e2
	mov      r0, #0x18                ; 02247B78 1800a0e3
	str      r1, [sp]                 ; 02247B7C 00108de5
	bl       Display_02256C3C         ; 02247B80 2d3c00eb
	bl       Sub_022425EC             ; 02247B84 98eaffeb
	; func pointer
	ldr      r0, [pc, #8]             ; 02247B88 08009fe5
	bl       Thunk_02246874           ; 02247B8C 38fbffeb
	pop      {r3, pc}                 ; 02247B90 0880bde8
	; func pointer -> Sub_02247B9C
	.word    0x02247B9C          ; 02247B94
	; func pointer -> Sub_02247CE0
	.word    0x02247CE0          ; 02247B98


Sub_02247B9C::
; General logic (not yet identified)
; arm at 0x02247B9C, 0x20 bytes
; calls: Sub_022425EC, Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02247B9C 08402de9
	bl       Sub_022425EC             ; 02247BA0 91eaffeb
	mov      r0, #8                   ; 02247BA4 0800a0e3
	bl       Sub_0225B1C4             ; 02247BA8 854d00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02247BAC 04009fe5
	bl       Thunk_02246874           ; 02247BB0 2ffbffeb
	pop      {r3, pc}                 ; 02247BB4 0880bde8
	; func pointer -> Display_02247BBC
	.word    0x02247BBC          ; 02247BB8


Display_02247BBC::
; General logic (not yet identified)
; arm at 0x02247BBC, 0x68 bytes, class: display
; calls: Sub_0225AFB4, Sub_02242534, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02247BBC 10402de9
	mov      r4, #1                   ; 02247BC0 0140a0e3
	mov      r0, r4                   ; 02247BC4 0400a0e1
	bl       Sub_0225AFB4             ; 02247BC8 f94c00eb
	cmp      r0, #0                   ; 02247BCC 000050e3
	popne    {r4, pc}                 ; 02247BD0 1080bd18
	bl       Sub_02242534             ; 02247BD4 56eaffeb
	ldr      r0, [pc, #0x3c]          ; 02247BD8 3c009fe5
	ldrb     r0, [r0]                 ; 02247BDC 0000d0e5
	cmp      r0, #0                   ; 02247BE0 000050e3
	bne      .loc_02247BFC            ; 02247BE4 0400001a
	mov      r1, r4                   ; 02247BE8 0410a0e1
	mov      r2, r4                   ; 02247BEC 0420a0e1
	mov      r0, #3                   ; 02247BF0 0300a0e3
	mov      r3, #8                   ; 02247BF4 0830a0e3
	bl       Display_0225AFD8         ; 02247BF8 f64c00eb
.loc_02247BFC:
	mov      r0, #3                   ; 02247BFC 0300a0e3
	mov      r1, #0                   ; 02247C00 0010a0e3
	mov      r2, #0x15                ; 02247C04 1520a0e3
	mov      r3, #8                   ; 02247C08 0830a0e3
	bl       Display_0225AFD8         ; 02247C0C f14c00eb
	; func pointer
	ldr      r0, [pc, #8]             ; 02247C10 08009fe5
	bl       Thunk_02246874           ; 02247C14 16fbffeb
	pop      {r4, pc}                 ; 02247C18 1080bde8
	.word    0x02263FA4          ; 02247C1C
	; func pointer -> Sub_02247C24
	.word    0x02247C24          ; 02247C20


Sub_02247C24::
; General logic (not yet identified)
; arm at 0x02247C24, 0xBC bytes
; calls: Sub_0225AFB4, Sub_022425A8, Sub_0225B6DC, Sub_02242B88, GxDispLayersOff, Sub_02246884, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02247C24 10402de9
	mov      r0, #0                   ; 02247C28 0000a0e3
	bl       Sub_0225AFB4             ; 02247C2C e04c00eb
	cmp      r0, #0                   ; 02247C30 000050e3
	popne    {r4, pc}                 ; 02247C34 1080bd18
	ldr      r0, [pc, #0x94]          ; 02247C38 94009fe5
	ldrb     r0, [r0]                 ; 02247C3C 0000d0e5
	cmp      r0, #0                   ; 02247C40 000050e3
	bne      .loc_02247C58            ; 02247C44 0300001a
	mov      r0, #1                   ; 02247C48 0100a0e3
	bl       Sub_0225AFB4             ; 02247C4C d84c00eb
	cmp      r0, #0                   ; 02247C50 000050e3
	popne    {r4, pc}                 ; 02247C54 1080bd18
.loc_02247C58:
	bl       Sub_022425A8             ; 02247C58 52eaffeb
	cmp      r0, #0                   ; 02247C5C 000050e3
	popeq    {r4, pc}                 ; 02247C60 1080bd08
	mov      r0, #0                   ; 02247C64 0000a0e3
	bl       Sub_0225B6DC             ; 02247C68 9b4e00eb
	ldr      r0, [pc, #0x60]          ; 02247C6C 60009fe5
	ldrb     r0, [r0]                 ; 02247C70 0000d0e5
	cmp      r0, #0                   ; 02247C74 000050e3
	bne      .loc_02247C8C            ; 02247C78 0300001a
	bl       Sub_02242B88             ; 02247C7C c1ebffeb
	mov      r0, #1                   ; 02247C80 0100a0e3
	mov      r1, r0                   ; 02247C84 0010a0e1
	bl       GxDispLayersOff          ; 02247C88 8d4f00eb
.loc_02247C8C:
	mov      r4, #0                   ; 02247C8C 0040a0e3
	mov      r0, r4                   ; 02247C90 0400a0e1
	mov      r1, #0x15                ; 02247C94 1510a0e3
	bl       GxDispLayersOff          ; 02247C98 894f00eb
	ldr      r0, [pc, #0x30]          ; 02247C9C 30009fe5
	mov      r1, #1                   ; 02247CA0 0110a0e3
	ldrb     r0, [r0]                 ; 02247CA4 0000d0e5
	cmp      r0, #0                   ; 02247CA8 000050e3
	mov      r0, r4                   ; 02247CAC 0400a0e1
	bne      .loc_02247CC4            ; 02247CB0 0300001a
	bl       Sub_02246884             ; 02247CB4 f2faffeb
	; func pointer
	ldr      r0, [pc, #0x18]          ; 02247CB8 18009fe5
	bl       Thunk_02246874           ; 02247CBC ecfaffeb
	pop      {r4, pc}                 ; 02247CC0 1080bde8
.loc_02247CC4:
	bl       Sub_02246884             ; 02247CC4 eefaffeb
	; func pointer
	ldr      r0, [pc, #0xc]           ; 02247CC8 0c009fe5
	bl       Thunk_02246874           ; 02247CCC e8faffeb
	pop      {r4, pc}                 ; 02247CD0 1080bde8
	.word    0x02263FA4          ; 02247CD4
	; func pointer -> Sub_02248470
	.word    0x02248470          ; 02247CD8
	; func pointer -> Display_02247D50
	.word    0x02247D50          ; 02247CDC


Sub_02247CE0::
; General logic (not yet identified)
; arm at 0x02247CE0, 0x50 bytes
; calls: Sub_02256F9C, Sub_022559E0, Sub_02256F58, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02247CE0 08402de9
	bl       Sub_02256F9C             ; 02247CE4 ac3c00eb
	cmp      r0, #0                   ; 02247CE8 000050e3
	beq      .loc_02247D10            ; 02247CEC 0700000a
	cmp      r0, #1                   ; 02247CF0 010050e3
	popne    {r3, pc}                 ; 02247CF4 0880bd18
	mov      r0, #0xe                 ; 02247CF8 0e00a0e3
	bl       Sub_022559E0             ; 02247CFC 373700eb
	ldr      r0, [pc, #0x20]          ; 02247D00 20009fe5
	mov      r1, #1                   ; 02247D04 0110a0e3
	strb     r1, [r0]                 ; 02247D08 0010c0e5
	b        .loc_02247D18            ; 02247D0C 010000ea
.loc_02247D10:
	mov      r0, #7                   ; 02247D10 0700a0e3
	bl       Sub_022559E0             ; 02247D14 313700eb
.loc_02247D18:
	bl       Sub_02256F58             ; 02247D18 8e3c00eb
	; func pointer
	ldr      r0, [pc, #8]             ; 02247D1C 08009fe5
	bl       Thunk_02246874           ; 02247D20 d3faffeb
	pop      {r3, pc}                 ; 02247D24 0880bde8
	.word    0x02263FA4          ; 02247D28
	; func pointer -> Sub_02247D30
	.word    0x02247D30          ; 02247D2C


Sub_02247D30::
; General logic (not yet identified)
; arm at 0x02247D30, 0x20 bytes
; calls: Sub_02256FB0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02247D30 08402de9
	bl       Sub_02256FB0             ; 02247D34 9d3c00eb
	cmp      r0, #0                   ; 02247D38 000050e3
	popne    {r3, pc}                 ; 02247D3C 0880bd18
	; func pointer
	ldr      r0, [pc, #4]             ; 02247D40 04009fe5
	bl       Thunk_02246874           ; 02247D44 cafaffeb
	pop      {r3, pc}                 ; 02247D48 0880bde8
	; func pointer -> Sub_02247B9C
	.word    0x02247B9C          ; 02247D4C


Display_02247D50::
; General logic (not yet identified)
; arm at 0x02247D50, 0x24 bytes, class: display
; calls: UiYb5Multi_02247D74, Sub_02242CEC, Sub_02255654, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02247D50 08402de9
	bl       UiYb5Multi_02247D74      ; 02247D54 060000eb
	mov      r0, #0x19                ; 02247D58 1900a0e3
	bl       Sub_02242CEC             ; 02247D5C e2ebffeb
	bl       Sub_02255654             ; 02247D60 3b3600eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02247D64 04009fe5
	bl       Thunk_02246874           ; 02247D68 c1faffeb
	pop      {r3, pc}                 ; 02247D6C 0880bde8
	; func pointer -> Display_02247DF4
	.word    0x02247DF4          ; 02247D70


UiYb5Multi_02247D74::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/yb5Multi.nsc.l"
; arm at 0x02247D74, 0x80 bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02247D74 08402de9
	; string "char/yb5Multi.nsc.l"
	ldr      r0, [pc, #0x64]          ; 02247D78 64009fe5
	; func pointer
	ldr      r1, [pc, #0x64]          ; 02247D7C 64109fe5
	bl       UiSub_02242C24           ; 02247D80 a7ebffeb
	; HW: Engine B display regs
	ldr      r3, [pc, #0x60]          ; 02247D84 60309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x60]          ; 02247D88 60109fe5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 02247D8C b000d3e1
	sub      r2, r3, #0x1000          ; 02247D90 012a43e2
	bic      r0, r0, #3               ; 02247D94 0300c0e3
	orr      r0, r0, #3               ; 02247D98 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 02247D9C b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 02247DA0 b200d3e1
	bic      r0, r0, #3               ; 02247DA4 0300c0e3
	orr      r0, r0, #3               ; 02247DA8 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 02247DAC b200c3e1
	ldrh     r0, [r2]                 ; 02247DB0 b000d2e1
	bic      r0, r0, #3               ; 02247DB4 0300c0e3
	orr      r0, r0, #3               ; 02247DB8 030080e3
	strh     r0, [r2]                 ; 02247DBC b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 02247DC0 b000d1e1
	bic      r0, r0, #3               ; 02247DC4 0300c0e3
	orr      r0, r0, #3               ; 02247DC8 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 02247DCC b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 02247DD0 b200d1e1
	bic      r0, r0, #3               ; 02247DD4 0300c0e3
	orr      r0, r0, #3               ; 02247DD8 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 02247DDC b200c1e1
	pop      {r3, pc}                 ; 02247DE0 0880bde8
	; ptr to string "char/yb5Multi.nsc.l"
	.word    0x02260CD8          ; 02247DE4
	.word    0x02002900          ; 02247DE8
	; HW: Engine B display regs
	.word    0x04001008          ; 02247DEC
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 02247DF0


Display_02247DF4::
; General logic (not yet identified)
; arm at 0x02247DF4, 0x3C bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02247DF4 38402de9
	mov      r5, #0                   ; 02247DF8 0050a0e3
	mov      r4, #0x15                ; 02247DFC 1540a0e3
	mov      r1, r5                   ; 02247E00 0510a0e1
	mov      r2, r4                   ; 02247E04 0420a0e1
	mov      r0, #2                   ; 02247E08 0200a0e3
	mov      r3, #8                   ; 02247E0C 0830a0e3
	bl       Display_0225AFD8         ; 02247E10 704c00eb
	mov      r0, r5                   ; 02247E14 0500a0e1
	mov      r1, r4                   ; 02247E18 0410a0e1
	bl       GxDispLayersOn           ; 02247E1C 134f00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02247E20 04009fe5
	bl       Thunk_02246874           ; 02247E24 92faffeb
	pop      {r3, r4, r5, pc}         ; 02247E28 3880bde8
	; func pointer -> Sub_02247E30
	.word    0x02247E30          ; 02247E2C


Sub_02247E30::
; General logic (not yet identified)
; arm at 0x02247E30, 0x2C bytes
; calls: Sub_0225AFB4, Sub_02242CB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02247E30 08402de9
	mov      r0, #0                   ; 02247E34 0000a0e3
	bl       Sub_0225AFB4             ; 02247E38 5d4c00eb
	cmp      r0, #0                   ; 02247E3C 000050e3
	popne    {r3, pc}                 ; 02247E40 0880bd18
	mov      r0, #5                   ; 02247E44 0500a0e3
	bl       Sub_02242CB4             ; 02247E48 99ebffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02247E4C 04009fe5
	bl       Thunk_02246874           ; 02247E50 87faffeb
	pop      {r3, pc}                 ; 02247E54 0880bde8
	; func pointer -> Sub_02247E5C
	.word    0x02247E5C          ; 02247E58


Sub_02247E5C::
; General logic (not yet identified)
; arm at 0x02247E5C, 0x24 bytes
; calls: Sub_02242564, Sub_022425D4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02247E5C 08402de9
	bl       Sub_02242564             ; 02247E60 bfe9ffeb
	cmn      r0, #2                   ; 02247E64 020070e3
	popeq    {r3, pc}                 ; 02247E68 0880bd08
	bl       Sub_022425D4             ; 02247E6C d8e9ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02247E70 04009fe5
	bl       Thunk_02246874           ; 02247E74 7efaffeb
	pop      {r3, pc}                 ; 02247E78 0880bde8
	; func pointer -> Sub_02247E80
	.word    0x02247E80          ; 02247E7C


Sub_02247E80::
; General logic (not yet identified)
; arm at 0x02247E80, 0x14 bytes
; calls: Sub_02247E94, Thunk_02247EB4, Sub_02247EB8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02247E80 08402de9
	bl       Sub_02247E94             ; 02247E84 020000eb
	bl       Thunk_02247EB4           ; 02247E88 090000eb
	bl       Sub_02247EB8             ; 02247E8C 090000eb
	pop      {r3, pc}                 ; 02247E90 0880bde8


Sub_02247E94::
; General logic (not yet identified)
; arm at 0x02247E94, 0x20 bytes
; calls: Sub_0225C258, Sub_02242578
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02247E94 08402de9
	mov      r0, #1                   ; 02247E98 0100a0e3
	bl       Sub_0225C258             ; 02247E9C ed5000eb
	cmp      r0, #0                   ; 02247EA0 000050e3
	popeq    {r3, pc}                 ; 02247EA4 0880bd08
	mov      r0, #0                   ; 02247EA8 0000a0e3
	bl       Sub_02242578             ; 02247EAC b1e9ffeb
	pop      {r3, pc}                 ; 02247EB0 0880bde8


Thunk_02247EB4::
; Thunk/veneer: forwards control to another routine
; arm at 0x02247EB4, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02247EB4 1eff2fe1


Sub_02247EB8::
; General logic (not yet identified)
; arm at 0x02247EB8, 0x28 bytes
; calls: Sub_02242564, Sub_022559E0, Thunk_02246874
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02247EB8 08402de9
	bl       Sub_02242564             ; 02247EBC a8e9ffeb
	cmp      r0, #0                   ; 02247EC0 000050e3
	popne    {r3, pc}                 ; 02247EC4 0880bd18
	mov      r0, #6                   ; 02247EC8 0600a0e3
	bl       Sub_022559E0             ; 02247ECC c33600eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02247ED0 04009fe5
	bl       Thunk_02246874           ; 02247ED4 66faffeb
	pop      {r3, pc}                 ; 02247ED8 0880bde8
	; func pointer -> Sub_02247EE0
	.word    0x02247EE0          ; 02247EDC


Sub_02247EE0::
; General logic (not yet identified)
; arm at 0x02247EE0, 0x20 bytes
; calls: Sub_022425EC, Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02247EE0 08402de9
	bl       Sub_022425EC             ; 02247EE4 c0e9ffeb
	mov      r0, #8                   ; 02247EE8 0800a0e3
	bl       Sub_0225B1C4             ; 02247EEC b44c00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02247EF0 04009fe5
	bl       Thunk_02246874           ; 02247EF4 5efaffeb
	pop      {r3, pc}                 ; 02247EF8 0880bde8
	; func pointer -> Display_02247F00
	.word    0x02247F00          ; 02247EFC


Display_02247F00::
; General logic (not yet identified)
; arm at 0x02247F00, 0x5C bytes, class: display
; calls: Sub_0225AFB4, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02247F00 f8402de9
	mov      r7, #1                   ; 02247F04 0170a0e3
	mov      r0, r7                   ; 02247F08 0700a0e1
	bl       Sub_0225AFB4             ; 02247F0C 284c00eb
	cmp      r0, #0                   ; 02247F10 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02247F14 f880bd18
	mov      r6, #3                   ; 02247F18 0360a0e3
	mov      r5, #0x3f                ; 02247F1C 3f50a0e3
	mov      r4, #0x40                ; 02247F20 4040a0e3
	mov      r0, r6                   ; 02247F24 0600a0e1
	mov      r1, r7                   ; 02247F28 0710a0e1
	mov      r2, r5                   ; 02247F2C 0520a0e1
	mov      r3, r4                   ; 02247F30 0430a0e1
	bl       Display_0225AFD8         ; 02247F34 274c00eb
	mov      r0, r6                   ; 02247F38 0600a0e1
	mov      r2, r5                   ; 02247F3C 0520a0e1
	mov      r3, r4                   ; 02247F40 0430a0e1
	mov      r1, #0                   ; 02247F44 0010a0e3
	bl       Display_0225AFD8         ; 02247F48 224c00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02247F4C 04009fe5
	bl       Thunk_02246874           ; 02247F50 47faffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 02247F54 f880bde8
	; func pointer -> Sub_02247F5C
	.word    0x02247F5C          ; 02247F58


Sub_02247F5C::
; General logic (not yet identified)
; arm at 0x02247F5C, 0x34 bytes
; calls: Sub_0225AFB4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02247F5C 08402de9
	mov      r0, #1                   ; 02247F60 0100a0e3
	bl       Sub_0225AFB4             ; 02247F64 124c00eb
	cmp      r0, #0                   ; 02247F68 000050e3
	popne    {r3, pc}                 ; 02247F6C 0880bd18
	mov      r0, #0                   ; 02247F70 0000a0e3
	bl       Sub_0225AFB4             ; 02247F74 0e4c00eb
	cmp      r0, #0                   ; 02247F78 000050e3
	popne    {r3, pc}                 ; 02247F7C 0880bd18
	mov      r0, #0x800000            ; 02247F80 0205a0e3
	bl       Sub_02007370             ; 02247F84 f9fcf6eb
	bl       Sub_0200E544             ; 02247F88 6d19f7eb
	pop      {r3, pc}                 ; 02247F8C 0880bde8


Sub_02247F90::
; General logic (not yet identified)
; arm at 0x02247F90, 0x34 bytes
; calls: UiJb5Info_02247FC4, Sub_022430C4, UiJtNull_02242AB0, UiFormatMacAndFriendCode, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02247F90 08402de9
	bl       UiJb5Info_02247FC4       ; 02247F94 0a0000eb
	mov      r0, #0x11                ; 02247F98 1100a0e3
	bl       Sub_022430C4             ; 02247F9C 48ecffeb
	mov      r0, #0x3a                ; 02247FA0 3a00a0e3
	sub      r1, r0, #0x3b            ; 02247FA4 3b1040e2
	mov      r2, #0                   ; 02247FA8 0020a0e3
	bl       UiJtNull_02242AB0        ; 02247FAC bfeaffeb
	bl       UiFormatMacAndFriendCode ; 02247FB0 230000eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02247FB4 04009fe5
	bl       Thunk_02246874           ; 02247FB8 2dfaffeb
	pop      {r3, pc}                 ; 02247FBC 0880bde8
	; func pointer -> Display_02248254
	.word    0x02248254          ; 02247FC0


UiJb5Info_02247FC4::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/jb5Info.nsc.l"
; arm at 0x02247FC4, 0x80 bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02247FC4 08402de9
	; string "char/jb5Info.nsc.l"
	ldr      r0, [pc, #0x64]          ; 02247FC8 64009fe5
	; func pointer
	ldr      r1, [pc, #0x64]          ; 02247FCC 64109fe5
	bl       UiSub_02242C24           ; 02247FD0 13ebffeb
	; HW: Engine B display regs
	ldr      r3, [pc, #0x60]          ; 02247FD4 60309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x60]          ; 02247FD8 60109fe5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 02247FDC b000d3e1
	sub      r2, r3, #0x1000          ; 02247FE0 012a43e2
	bic      r0, r0, #3               ; 02247FE4 0300c0e3
	orr      r0, r0, #3               ; 02247FE8 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 02247FEC b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 02247FF0 b200d3e1
	bic      r0, r0, #3               ; 02247FF4 0300c0e3
	orr      r0, r0, #3               ; 02247FF8 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 02247FFC b200c3e1
	ldrh     r0, [r2]                 ; 02248000 b000d2e1
	bic      r0, r0, #3               ; 02248004 0300c0e3
	orr      r0, r0, #3               ; 02248008 030080e3
	strh     r0, [r2]                 ; 0224800C b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 02248010 b000d1e1
	bic      r0, r0, #3               ; 02248014 0300c0e3
	orr      r0, r0, #3               ; 02248018 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 0224801C b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 02248020 b200d1e1
	bic      r0, r0, #3               ; 02248024 0300c0e3
	orr      r0, r0, #3               ; 02248028 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 0224802C b200c1e1
	pop      {r3, pc}                 ; 02248030 0880bde8
	; ptr to string "char/jb5Info.nsc.l"
	.word    0x02260CEC          ; 02248034
	.word    0x02002900          ; 02248038
	; HW: Engine B display regs
	.word    0x04001008          ; 0224803C
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 02248040


UiFormatMacAndFriendCode::
; References strings: "%02X-%02X-%02X-%02X-%02X-%02X" | "%04d-%04d-%04d-%04d" | "-------------------"
; Uses multiply instructions
; Contains a loop
; arm at 0x02248044, 0x210 bytes, class: display
; calls: Display_0225B48C, Memcpy_0225CC60, Sub_0225B890, Sub_0225B9F8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 02248044 f8472de9
	sub      sp, sp, #0x7c            ; 02248048 7cd04de2
	mov      r5, #0                   ; 0224804C 0050a0e3
	mov      r0, r5                   ; 02248050 0500a0e1
	mov      r1, r5                   ; 02248054 0510a0e1
	bl       Display_0225B48C         ; 02248058 0b4d00eb
	mov      r6, r0                   ; 0224805C 0060a0e1
	add      r0, sp, #0x14            ; 02248060 14008de2
	bl       Sub_0200747C             ; 02248064 04fdf6eb
	ldrb     r0, [sp, #0x15]          ; 02248068 1500dde5
	add      sl, sp, #0x1a            ; 0224806C 1aa08de2
	mov      sb, #0x14                ; 02248070 1490a0e3
	str      r0, [sp]                 ; 02248074 00008de5
	ldrb     r1, [sp, #0x16]          ; 02248078 1610dde5
	; string "%02X-%02X-%02X-%02X-%02X-%02X"
	ldr      r2, [pc, #0x1c0]         ; 0224807C c0219fe5
	mov      r0, sl                   ; 02248080 0a00a0e1
	str      r1, [sp, #4]             ; 02248084 04108de5
	ldrb     r3, [sp, #0x17]          ; 02248088 1730dde5
	mov      r1, sb                   ; 0224808C 0910a0e1
	str      r3, [sp, #8]             ; 02248090 08308de5
	ldrb     r3, [sp, #0x18]          ; 02248094 1830dde5
	str      r3, [sp, #0xc]           ; 02248098 0c308de5
	ldrb     r3, [sp, #0x19]          ; 0224809C 1930dde5
	str      r3, [sp, #0x10]          ; 022480A0 10308de5
	ldrb     r3, [sp, #0x14]          ; 022480A4 1430dde5
	bl       Sub_02004F8C             ; 022480A8 b7f3f6eb
	add      r8, sp, #0x2e            ; 022480AC 2e808de2
	mov      r1, sl                   ; 022480B0 0a10a0e1
	mov      r0, r8                   ; 022480B4 0800a0e1
	mov      r2, sb                   ; 022480B8 0920a0e1
	bl       Memcpy_0225CC60          ; 022480BC e75200eb
	mov      r0, #0x1c                ; 022480C0 1c00a0e3
	str      r0, [sp]                 ; 022480C4 00008de5
	mov      r0, #2                   ; 022480C8 0200a0e3
	str      r0, [sp, #4]             ; 022480CC 04008de5
	mov      r0, #0x480               ; 022480D0 120da0e3
	str      r0, [sp, #8]             ; 022480D4 08008de5
	mov      r0, r6                   ; 022480D8 0600a0e1
	mov      r1, #8                   ; 022480DC 0810a0e3
	mov      r2, #0x40                ; 022480E0 4020a0e3
	mov      r3, #0xf0                ; 022480E4 f030a0e3
	str      r8, [sp, #0xc]           ; 022480E8 0c808de5
	bl       Sub_0225B890             ; 022480EC e74d00eb
	add      r0, sp, #0x68            ; 022480F0 68008de2
	bl       Sub_0205F704             ; 022480F4 825df8eb
	ldr      r7, [sp, #0x6c]          ; 022480F8 6c709de5
	ldr      r4, [sp, #0x68]          ; 022480FC 68409de5
	cmp      r7, #0                   ; 02248100 000057e3
	cmpeq    r4, #0                   ; 02248104 00005403
	beq      .loc_022481E0            ; 02248108 3400000a
	mov      r8, #0xa                 ; 0224810C 0a80a0e3
	mov      r0, r4                   ; 02248110 0400a0e1
	mov      r1, r7                   ; 02248114 0710a0e1
	mov      r2, r8                   ; 02248118 0820a0e1
	mov      r3, r5                   ; 0224811C 0530a0e1
	bl       Sub_02023F0C             ; 02248120 796ff7eb
	mov      r1, #0x3e8               ; 02248124 fa1fa0e3
	umull    sb, r1, r0, r1           ; 02248128 909181e0
	mov      r0, r4                   ; 0224812C 0400a0e1
	mov      r1, r7                   ; 02248130 0710a0e1
	mov      r2, r8                   ; 02248134 0820a0e1
	mov      r3, r5                   ; 02248138 0530a0e1
	str      sb, [sp, #0x64]          ; 0224813C 64908de5
	bl       Thunk_02023F00           ; 02248140 6e6ff7eb
	ldr      sb, [pc, #0xfc]          ; 02248144 fc909fe5
	mov      r4, r0                   ; 02248148 0040a0e1
	mov      r7, r1                   ; 0224814C 0170a0e1
	mov      r8, r5                   ; 02248150 0580a0e1
	add      sl, sp, #0x58            ; 02248154 58a08de2
.loc_02248158:
	mov      r0, r4                   ; 02248158 0400a0e1
	mov      r1, r7                   ; 0224815C 0710a0e1
	mov      r2, sb                   ; 02248160 0920a0e1
	mov      r3, r8                   ; 02248164 0830a0e1
	bl       Sub_02023F0C             ; 02248168 676ff7eb
	rsb      r1, r5, #2               ; 0224816C 021065e2
	str      r0, [sl, r1, lsl #2]     ; 02248170 01018ae7
	mov      r0, r4                   ; 02248174 0400a0e1
	mov      r1, r7                   ; 02248178 0710a0e1
	mov      r2, sb                   ; 0224817C 0920a0e1
	mov      r3, r8                   ; 02248180 0830a0e1
	bl       Thunk_02023F00           ; 02248184 5d6ff7eb
	add      r5, r5, #1               ; 02248188 015085e2
	mov      r4, r0                   ; 0224818C 0040a0e1
	mov      r7, r1                   ; 02248190 0170a0e1
	cmp      r5, #3                   ; 02248194 030055e3
	blt      .loc_02248158            ; 02248198 eeffffba
	ldr      r1, [sp, #0x5c]          ; 0224819C 5c109de5
	ldr      r0, [sp, #0x60]          ; 022481A0 60009de5
	str      r1, [sp]                 ; 022481A4 00108de5
	mov      r4, #0x14                ; 022481A8 1440a0e3
	add      r5, sp, #0x1a            ; 022481AC 1a508de2
	str      r0, [sp, #4]             ; 022481B0 04008de5
	ldr      r7, [sp, #0x64]          ; 022481B4 64709de5
	ldr      r3, [sp, #0x58]          ; 022481B8 58309de5
	; string "%04d-%04d-%04d-%04d"
	ldr      r2, [pc, #0x88]          ; 022481BC 88209fe5
	mov      r0, r5                   ; 022481C0 0500a0e1
	mov      r1, r4                   ; 022481C4 0410a0e1
	str      r7, [sp, #8]             ; 022481C8 08708de5
	bl       Sub_02004F8C             ; 022481CC 6ef3f6eb
	add      r0, sp, #0x2e            ; 022481D0 2e008de2
	mov      r1, r5                   ; 022481D4 0510a0e1
	mov      r2, r4                   ; 022481D8 0420a0e1
	b        .loc_022481FC            ; 022481DC 060000ea
.loc_022481E0:
	; string "-------------------"
	ldr      r2, [pc, #0x68]          ; 022481E0 68209fe5
	mov      r0, sl                   ; 022481E4 0a00a0e1
	mov      r1, sb                   ; 022481E8 0910a0e1
	bl       Sub_02004F8C             ; 022481EC 66f3f6eb
	mov      r0, r8                   ; 022481F0 0800a0e1
	mov      r1, sl                   ; 022481F4 0a10a0e1
	mov      r2, sb                   ; 022481F8 0920a0e1
.loc_022481FC:
	bl       Memcpy_0225CC60          ; 022481FC 975200eb
	mov      r0, #0x1c                ; 02248200 1c00a0e3
	str      r0, [sp]                 ; 02248204 00008de5
	mov      r0, #2                   ; 02248208 0200a0e3
	str      r0, [sp, #4]             ; 0224820C 04008de5
	mov      r0, #0x480               ; 02248210 120da0e3
	str      r0, [sp, #8]             ; 02248214 08008de5
	add      r4, sp, #0x2e            ; 02248218 2e408de2
	mov      r0, r6                   ; 0224821C 0600a0e1
	mov      r1, #8                   ; 02248220 0810a0e3
	mov      r2, #0x78                ; 02248224 7820a0e3
	mov      r3, #0xf0                ; 02248228 f030a0e3
	str      r4, [sp, #0xc]           ; 0224822C 0c408de5
	bl       Sub_0225B890             ; 02248230 964d00eb
	mov      r0, r6                   ; 02248234 0600a0e1
	bl       Sub_0225B9F8             ; 02248238 ee4d00eb
	add      sp, sp, #0x7c            ; 0224823C 7cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02248240 f887bde8
	; ptr to string "%02X-%02X-%02X-%02X-%02X-%02X"
	.word    0x02260D00          ; 02248244
	.word    0x00002710          ; 02248248
	; ptr to string "%04d-%04d-%04d-%04d"
	.word    0x02260D20          ; 0224824C
	; ptr to string "-------------------"
	.word    0x02260D34          ; 02248250


Display_02248254::
; General logic (not yet identified)
; arm at 0x02248254, 0x68 bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02248254 f0412de9
	mov      r7, #1                   ; 02248258 0170a0e3
	mov      r8, #2                   ; 0224825C 0280a0e3
	mov      r6, #8                   ; 02248260 0860a0e3
	mov      r0, r8                   ; 02248264 0800a0e1
	mov      r1, r7                   ; 02248268 0710a0e1
	mov      r2, r7                   ; 0224826C 0720a0e1
	mov      r3, r6                   ; 02248270 0630a0e1
	bl       Display_0225AFD8         ; 02248274 574b00eb
	mov      r5, #0                   ; 02248278 0050a0e3
	mov      r4, #0x15                ; 0224827C 1540a0e3
	mov      r0, r8                   ; 02248280 0800a0e1
	mov      r1, r5                   ; 02248284 0510a0e1
	mov      r2, r4                   ; 02248288 0420a0e1
	mov      r3, r6                   ; 0224828C 0630a0e1
	bl       Display_0225AFD8         ; 02248290 504b00eb
	mov      r0, r7                   ; 02248294 0700a0e1
	mov      r1, r7                   ; 02248298 0710a0e1
	bl       GxDispLayersOn           ; 0224829C f34d00eb
	mov      r0, r5                   ; 022482A0 0500a0e1
	mov      r1, r4                   ; 022482A4 0410a0e1
	bl       GxDispLayersOn           ; 022482A8 f04d00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 022482AC 04009fe5
	bl       Thunk_02246874           ; 022482B0 6ff9ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 022482B4 f081bde8
	; func pointer -> Sub_022482BC
	.word    0x022482BC          ; 022482B8


Sub_022482BC::
; General logic (not yet identified)
; arm at 0x022482BC, 0x3C bytes
; calls: Sub_0225AFB4, Sub_02242CB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022482BC 08402de9
	mov      r0, #1                   ; 022482C0 0100a0e3
	bl       Sub_0225AFB4             ; 022482C4 3a4b00eb
	cmp      r0, #0                   ; 022482C8 000050e3
	popne    {r3, pc}                 ; 022482CC 0880bd18
	mov      r0, #0                   ; 022482D0 0000a0e3
	bl       Sub_0225AFB4             ; 022482D4 364b00eb
	cmp      r0, #0                   ; 022482D8 000050e3
	popne    {r3, pc}                 ; 022482DC 0880bd18
	mov      r0, #2                   ; 022482E0 0200a0e3
	bl       Sub_02242CB4             ; 022482E4 72eaffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 022482E8 04009fe5
	bl       Thunk_02246874           ; 022482EC 60f9ffeb
	pop      {r3, pc}                 ; 022482F0 0880bde8
	; func pointer -> Sub_022482F8
	.word    0x022482F8          ; 022482F4


Sub_022482F8::
; General logic (not yet identified)
; arm at 0x022482F8, 0x24 bytes
; calls: Sub_02242564, Sub_022425D4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022482F8 08402de9
	bl       Sub_02242564             ; 022482FC 98e8ffeb
	cmn      r0, #2                   ; 02248300 020070e3
	popeq    {r3, pc}                 ; 02248304 0880bd08
	bl       Sub_022425D4             ; 02248308 b1e8ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224830C 04009fe5
	bl       Thunk_02246874           ; 02248310 57f9ffeb
	pop      {r3, pc}                 ; 02248314 0880bde8
	; func pointer -> Sub_0224831C
	.word    0x0224831C          ; 02248318


Sub_0224831C::
; General logic (not yet identified)
; arm at 0x0224831C, 0x14 bytes
; calls: Sub_02248330, Thunk_02248350, Sub_02248354
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224831C 08402de9
	bl       Sub_02248330             ; 02248320 020000eb
	bl       Thunk_02248350           ; 02248324 090000eb
	bl       Sub_02248354             ; 02248328 090000eb
	pop      {r3, pc}                 ; 0224832C 0880bde8


Sub_02248330::
; General logic (not yet identified)
; arm at 0x02248330, 0x20 bytes
; calls: Sub_0225C258, Sub_02242578
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02248330 08402de9
	mov      r0, #2                   ; 02248334 0200a0e3
	bl       Sub_0225C258             ; 02248338 c64f00eb
	cmp      r0, #0                   ; 0224833C 000050e3
	popeq    {r3, pc}                 ; 02248340 0880bd08
	mov      r0, #0                   ; 02248344 0000a0e3
	bl       Sub_02242578             ; 02248348 8ae8ffeb
	pop      {r3, pc}                 ; 0224834C 0880bde8


Thunk_02248350::
; Thunk/veneer: forwards control to another routine
; arm at 0x02248350, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02248350 1eff2fe1


Sub_02248354::
; General logic (not yet identified)
; arm at 0x02248354, 0x28 bytes
; calls: Sub_02242564, Sub_022559E0, Thunk_02246874
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02248354 08402de9
	bl       Sub_02242564             ; 02248358 81e8ffeb
	cmp      r0, #0                   ; 0224835C 000050e3
	popne    {r3, pc}                 ; 02248360 0880bd18
	mov      r0, #7                   ; 02248364 0700a0e3
	bl       Sub_022559E0             ; 02248368 9c3500eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224836C 04009fe5
	bl       Thunk_02246874           ; 02248370 3ff9ffeb
	pop      {r3, pc}                 ; 02248374 0880bde8
	; func pointer -> Sub_0224837C
	.word    0x0224837C          ; 02248378


Sub_0224837C::
; General logic (not yet identified)
; arm at 0x0224837C, 0x20 bytes
; calls: Sub_022425EC, Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224837C 08402de9
	bl       Sub_022425EC             ; 02248380 99e8ffeb
	mov      r0, #8                   ; 02248384 0800a0e3
	bl       Sub_0225B1C4             ; 02248388 8d4b00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224838C 04009fe5
	bl       Thunk_02246874           ; 02248390 37f9ffeb
	pop      {r3, pc}                 ; 02248394 0880bde8
	; func pointer -> Display_0224839C
	.word    0x0224839C          ; 02248398


Display_0224839C::
; General logic (not yet identified)
; arm at 0x0224839C, 0x5C bytes, class: display
; calls: Sub_0225AFB4, Sub_02242534, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0224839C 70402de9
	mov      r6, #1                   ; 022483A0 0160a0e3
	mov      r0, r6                   ; 022483A4 0600a0e1
	bl       Sub_0225AFB4             ; 022483A8 014b00eb
	cmp      r0, #0                   ; 022483AC 000050e3
	popne    {r4, r5, r6, pc}         ; 022483B0 7080bd18
	bl       Sub_02242534             ; 022483B4 5ee8ffeb
	mov      r5, #3                   ; 022483B8 0350a0e3
	mov      r4, #8                   ; 022483BC 0840a0e3
	mov      r0, r5                   ; 022483C0 0500a0e1
	mov      r1, r6                   ; 022483C4 0610a0e1
	mov      r2, r6                   ; 022483C8 0620a0e1
	mov      r3, r4                   ; 022483CC 0430a0e1
	bl       Display_0225AFD8         ; 022483D0 004b00eb
	mov      r0, r5                   ; 022483D4 0500a0e1
	mov      r3, r4                   ; 022483D8 0430a0e1
	mov      r1, #0                   ; 022483DC 0010a0e3
	mov      r2, #0x15                ; 022483E0 1520a0e3
	bl       Display_0225AFD8         ; 022483E4 fb4a00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 022483E8 04009fe5
	bl       Thunk_02246874           ; 022483EC 20f9ffeb
	pop      {r4, r5, r6, pc}         ; 022483F0 7080bde8
	; func pointer -> Sub_022483F8
	.word    0x022483F8          ; 022483F4


Sub_022483F8::
; General logic (not yet identified)
; arm at 0x022483F8, 0x78 bytes
; calls: Sub_0225AFB4, Sub_022425A8, Sub_0225B6DC, Sub_02242B88, GxDispLayersOff, Sub_02246884, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022483F8 38402de9
	mov      r5, #1                   ; 022483FC 0150a0e3
	mov      r0, r5                   ; 02248400 0500a0e1
	bl       Sub_0225AFB4             ; 02248404 ea4a00eb
	cmp      r0, #0                   ; 02248408 000050e3
	popne    {r3, r4, r5, pc}         ; 0224840C 3880bd18
	mov      r4, #0                   ; 02248410 0040a0e3
	mov      r0, r4                   ; 02248414 0400a0e1
	bl       Sub_0225AFB4             ; 02248418 e54a00eb
	cmp      r0, #0                   ; 0224841C 000050e3
	popne    {r3, r4, r5, pc}         ; 02248420 3880bd18
	bl       Sub_022425A8             ; 02248424 5fe8ffeb
	cmp      r0, #0                   ; 02248428 000050e3
	popeq    {r3, r4, r5, pc}         ; 0224842C 3880bd08
	mov      r0, r4                   ; 02248430 0400a0e1
	bl       Sub_0225B6DC             ; 02248434 a84c00eb
	bl       Sub_02242B88             ; 02248438 d2e9ffeb
	mov      r0, r5                   ; 0224843C 0500a0e1
	mov      r1, r5                   ; 02248440 0510a0e1
	bl       GxDispLayersOff          ; 02248444 9e4d00eb
	mov      r0, r4                   ; 02248448 0400a0e1
	mov      r1, #0x15                ; 0224844C 1510a0e3
	bl       GxDispLayersOff          ; 02248450 9b4d00eb
	mov      r0, r4                   ; 02248454 0400a0e1
	mov      r1, r5                   ; 02248458 0510a0e1
	bl       Sub_02246884             ; 0224845C 08f9ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02248460 04009fe5
	bl       Thunk_02246874           ; 02248464 02f9ffeb
	pop      {r3, r4, r5, pc}         ; 02248468 3880bde8
	; func pointer -> Sub_02248470
	.word    0x02248470          ; 0224846C


Sub_02248470::
; General logic (not yet identified)
; arm at 0x02248470, 0xC4 bytes
; calls: UiYbBgOption_02248534, Sub_022430C4, Sub_022564E4, UiJtNull_02242AB0, Sub_0225AD9C, Sub_02242F18, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02248470 38402de9
	ldr      r4, [pc, #0x9c]          ; 02248474 9c409fe5
	mov      r5, #0                   ; 02248478 0050a0e3
	strb     r5, [r4, #1]             ; 0224847C 0150c4e5
	bl       UiYbBgOption_02248534    ; 02248480 2b0000eb
	mov      r0, #0x10                ; 02248484 1000a0e3
	bl       Sub_022430C4             ; 02248488 0debffeb
	mov      r0, #3                   ; 0224848C 0300a0e3
	bl       Sub_022564E4             ; 02248490 133800eb
	mov      r0, #0x39                ; 02248494 3900a0e3
	sub      r1, r0, #0x3a            ; 02248498 3a1040e2
	mov      r2, r5                   ; 0224849C 0520a0e1
	bl       UiJtNull_02242AB0        ; 022484A0 82e9ffeb
	mov      r0, r5                   ; 022484A4 0500a0e1
	mov      r1, #0x5b                ; 022484A8 5b10a0e3
	bl       Sub_0225AD9C             ; 022484AC 3a4a00eb
	str      r0, [r4, #8]             ; 022484B0 080084e5
	ldr      r2, [r0]                 ; 022484B4 002090e5
	ldr      r1, [pc, #0x5c]          ; 022484B8 5c109fe5
	; ptr 0x0225FEEC
	ldr      ip, [pc, #0x5c]          ; 022484BC 5cc09fe5
	and      r1, r2, r1               ; 022484C0 011002e0
	orr      r1, r1, #0x84            ; 022484C4 841081e3
	orr      r1, r1, #0xe00000        ; 022484C8 0e1681e3
	str      r1, [r0]                 ; 022484CC 001080e5
	ldr      lr, [r4, #8]             ; 022484D0 08e094e5
	; ptr 0x0225FEF0
	ldr      r1, [pc, #0x48]          ; 022484D4 48109fe5
	ldrh     r0, [lr, #4]             ; 022484D8 b400dee1
	; ptr 0x0225FEEE
	ldr      r2, [pc, #0x44]          ; 022484DC 44209fe5
	; ptr 0x0225FEF2
	ldr      r3, [pc, #0x44]          ; 022484E0 44309fe5
	bic      r0, r0, #0xc00           ; 022484E4 030bc0e3
	orr      r0, r0, #0xc00           ; 022484E8 030b80e3
	strh     r0, [lr, #4]             ; 022484EC b400cee1
	ldrb     r0, [r4]                 ; 022484F0 0000d4e5
	lsl      r4, r0, #3               ; 022484F4 8041a0e1
	ldrh     r0, [ip, r4]             ; 022484F8 b4009ce1
	ldrh     r1, [r1, r4]             ; 022484FC b41091e1
	ldrh     r2, [r2, r4]             ; 02248500 b42092e1
	ldrh     r3, [r3, r4]             ; 02248504 b43093e1
	bl       Sub_02242F18             ; 02248508 82eaffeb
	; func pointer
	ldr      r0, [pc, #0x1c]          ; 0224850C 1c009fe5
	bl       Thunk_02246874           ; 02248510 d7f8ffeb
	pop      {r3, r4, r5, pc}         ; 02248514 3880bde8
	.word    0x02263FA8          ; 02248518
	.word    0xFE00FF00          ; 0224851C
	.word    0x0225FEEC          ; 02248520
	.word    0x0225FEF0          ; 02248524
	.word    0x0225FEEE          ; 02248528
	.word    0x0225FEF2          ; 0224852C
	; func pointer -> Display_022486C8
	.word    0x022486C8          ; 02248530


UiYbBgOption_02248534::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/ybBgOption.ncl.l" | "char/ybBgOption1.ncl.l" | "char/jbBgOption.ncg.l"
; Contains a loop
; arm at 0x02248534, 0x194 bytes, class: display
; calls: UiSub_02242C24, Sub_02242BC0, Sub_0225A59C, Sub_0225A69C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02248534 f8412de9
	sub      sp, sp, #0x44            ; 02248538 44d04de2
	; string "char/ybBgOption.ncl.l"
	ldr      r4, [pc, #0x160]         ; 0224853C 60419fe5
	add      r3, sp, #0x2b            ; 02248540 2b308de2
	mov      r2, #0xb                 ; 02248544 0b20a0e3
.loc_02248548:
	ldrb     r0, [r4, #1]             ; 02248548 0100d4e5
	ldrb     r1, [r4], #2             ; 0224854C 0210d4e4
	subs     r2, r2, #1               ; 02248550 012052e2
	strb     r0, [r3, #1]             ; 02248554 0100c3e5
	strb     r1, [r3], #2             ; 02248558 0210c3e4
	bne      .loc_02248548            ; 0224855C f9ffff1a
	; string "char/ybBgOption1.ncl.l"
	ldr      r4, [pc, #0x140]         ; 02248560 40419fe5
	add      r3, sp, #0x14            ; 02248564 14308de2
	mov      r2, #0xb                 ; 02248568 0b20a0e3
.loc_0224856C:
	ldrb     r0, [r4, #1]             ; 0224856C 0100d4e5
	ldrb     r1, [r4], #2             ; 02248570 0210d4e4
	subs     r2, r2, #1               ; 02248574 012052e2
	strb     r0, [r3, #1]             ; 02248578 0100c3e5
	strb     r1, [r3], #2             ; 0224857C 0210c3e4
	bne      .loc_0224856C            ; 02248580 f9ffff1a
	ldrb     r2, [r4]                 ; 02248584 0020d4e5
	; string "char/jbBgOption.ncg.l"
	ldr      r0, [pc, #0x11c]         ; 02248588 1c019fe5
	; func pointer
	ldr      r1, [pc, #0x11c]         ; 0224858C 1c119fe5
	strb     r2, [r3]                 ; 02248590 0020c3e5
	bl       UiSub_02242C24           ; 02248594 a2e9ffeb
	; string "char/jb5OptMenu.nsc.l"
	ldr      r0, [pc, #0x114]         ; 02248598 14019fe5
	; func pointer
	ldr      r1, [pc, #0x114]         ; 0224859C 14119fe5
	bl       UiSub_02242C24           ; 022485A0 9fe9ffeb
	add      r0, sp, #0x14            ; 022485A4 14008de2
	bl       Sub_02242BC0             ; 022485A8 84e9ffeb
	mov      r4, #0                   ; 022485AC 0040a0e3
	mov      r5, #4                   ; 022485B0 0450a0e3
	mov      r1, r4                   ; 022485B4 0410a0e1
	mov      r2, r5                   ; 022485B8 0520a0e1
	bl       Sub_0225A59C             ; 022485BC f64700eb
	ldr      r1, [pc, #0xf4]          ; 022485C0 f4109fe5
	str      r0, [r1, #4]             ; 022485C4 040081e5
	add      r0, sp, #0x2b            ; 022485C8 2b008de2
	bl       Sub_02242BC0             ; 022485CC 7be9ffeb
	mov      r2, r5                   ; 022485D0 0520a0e1
	mov      r1, r4                   ; 022485D4 0410a0e1
	bl       Sub_0225A59C             ; 022485D8 ef4700eb
	mov      r5, r0                   ; 022485DC 0050a0e1
	add      r0, sp, #0               ; 022485E0 00008de2
	bl       Sub_0205F704             ; 022485E4 465cf8eb
	ldr      r1, [sp, #4]             ; 022485E8 04109de5
	ldr      r0, [sp]                 ; 022485EC 00009de5
	cmp      r1, #0                   ; 022485F0 000051e3
	cmpeq    r0, #0                   ; 022485F4 00005003
	bne      .loc_0224862C            ; 022485F8 0b00001a
	add      r7, r5, #0xc0            ; 022485FC c07085e2
	add      r8, r5, #0x40            ; 02248600 408085e2
	mov      r6, #0x20                ; 02248604 2060a0e3
.loc_02248608:
	mov      r0, r7                   ; 02248608 0700a0e1
	mov      r1, r8                   ; 0224860C 0810a0e1
	mov      r2, r6                   ; 02248610 0620a0e1
	bl       MiCpuCopy8               ; 02248614 b9fef6eb
	add      r4, r4, #1               ; 02248618 014084e2
	cmp      r4, #2                   ; 0224861C 020054e3
	add      r7, r7, #0x20            ; 02248620 207087e2
	add      r8, r8, #0x20            ; 02248624 208088e2
	blt      .loc_02248608            ; 02248628 f6ffffba
.loc_0224862C:
	mov      r4, #0x200               ; 0224862C 024ca0e3
	mov      r0, r5                   ; 02248630 0500a0e1
	mov      r1, r4                   ; 02248634 0410a0e1
	bl       CacheMpu_02006154        ; 02248638 c5f6f6eb
	mov      r0, r5                   ; 0224863C 0500a0e1
	mov      r2, r4                   ; 02248640 0420a0e1
	mov      r1, #0                   ; 02248644 0010a0e3
	bl       SoftSub_02002440         ; 02248648 7ce7f6eb
	mov      r0, r5                   ; 0224864C 0500a0e1
	bl       Sub_0225A69C             ; 02248650 114800eb
	; HW: Engine B display regs
	ldr      r2, [pc, #0x64]          ; 02248654 64209fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x64]          ; 02248658 64109fe5
	; HW: Engine B display regs
	ldrh     r0, [r2]                 ; 0224865C b000d2e1
	bic      r0, r0, #3               ; 02248660 0300c0e3
	orr      r0, r0, #3               ; 02248664 030080e3
	; HW: Engine B display regs
	strh     r0, [r2]                 ; 02248668 b000c2e1
	; HW: Engine B display regs
	ldrh     r0, [r2, #2]             ; 0224866C b200d2e1
	bic      r0, r0, #3               ; 02248670 0300c0e3
	orr      r0, r0, #3               ; 02248674 030080e3
	; HW: Engine B display regs
	strh     r0, [r2, #2]             ; 02248678 b200c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 0224867C b000d1e1
	bic      r0, r0, #3               ; 02248680 0300c0e3
	orr      r0, r0, #3               ; 02248684 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 02248688 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 0224868C b200d1e1
	bic      r0, r0, #3               ; 02248690 0300c0e3
	orr      r0, r0, #3               ; 02248694 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 02248698 b200c1e1
	add      sp, sp, #0x44            ; 0224869C 44d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 022486A0 f881bde8
	; ptr to string "char/ybBgOption.ncl.l"
	.word    0x0225FF04          ; 022486A4
	; ptr to string "char/ybBgOption1.ncl.l"
	.word    0x0225FF1C          ; 022486A8
	; ptr to string "char/jbBgOption.ncg.l"
	.word    0x02260D48          ; 022486AC
	.word    0x02002C80          ; 022486B0
	; ptr to string "char/jb5OptMenu.nsc.l"
	.word    0x02260D60          ; 022486B4
	.word    0x02002900          ; 022486B8
	.word    0x02263FA8          ; 022486BC
	; HW: Engine B display regs
	.word    0x04001008          ; 022486C0
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 022486C4


Display_022486C8::
; General logic (not yet identified)
; arm at 0x022486C8, 0x68 bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 022486C8 f0412de9
	mov      r7, #1                   ; 022486CC 0170a0e3
	mov      r8, #2                   ; 022486D0 0280a0e3
	mov      r6, #8                   ; 022486D4 0860a0e3
	mov      r0, r8                   ; 022486D8 0800a0e1
	mov      r1, r7                   ; 022486DC 0710a0e1
	mov      r2, r7                   ; 022486E0 0720a0e1
	mov      r3, r6                   ; 022486E4 0630a0e1
	bl       Display_0225AFD8         ; 022486E8 3a4a00eb
	mov      r5, #0                   ; 022486EC 0050a0e3
	mov      r4, #0x14                ; 022486F0 1440a0e3
	mov      r0, r8                   ; 022486F4 0800a0e1
	mov      r1, r5                   ; 022486F8 0510a0e1
	mov      r2, r4                   ; 022486FC 0420a0e1
	mov      r3, r6                   ; 02248700 0630a0e1
	bl       Display_0225AFD8         ; 02248704 334a00eb
	mov      r0, r7                   ; 02248708 0700a0e1
	mov      r1, r7                   ; 0224870C 0710a0e1
	bl       GxDispLayersOn           ; 02248710 d64c00eb
	mov      r0, r5                   ; 02248714 0500a0e1
	mov      r1, r4                   ; 02248718 0410a0e1
	bl       GxDispLayersOn           ; 0224871C d34c00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02248720 04009fe5
	bl       Thunk_02246874           ; 02248724 52f8ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02248728 f081bde8
	; func pointer -> Sub_02248730
	.word    0x02248730          ; 0224872C


Sub_02248730::
; General logic (not yet identified)
; arm at 0x02248730, 0x40 bytes
; calls: Sub_0225AFB4, Sub_02242CB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02248730 10402de9
	mov      r0, #1                   ; 02248734 0100a0e3
	bl       Sub_0225AFB4             ; 02248738 1d4a00eb
	cmp      r0, #0                   ; 0224873C 000050e3
	popne    {r4, pc}                 ; 02248740 1080bd18
	mov      r4, #0                   ; 02248744 0040a0e3
	mov      r0, r4                   ; 02248748 0400a0e1
	bl       Sub_0225AFB4             ; 0224874C 184a00eb
	cmp      r0, #0                   ; 02248750 000050e3
	popne    {r4, pc}                 ; 02248754 1080bd18
	mov      r0, r4                   ; 02248758 0400a0e1
	bl       Sub_02242CB4             ; 0224875C 54e9ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02248760 04009fe5
	bl       Thunk_02246874           ; 02248764 42f8ffeb
	pop      {r4, pc}                 ; 02248768 1080bde8
	; func pointer -> Sub_02248770
	.word    0x02248770          ; 0224876C


Sub_02248770::
; General logic (not yet identified)
; arm at 0x02248770, 0x24 bytes
; calls: Sub_02242564, Sub_022425D4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02248770 08402de9
	bl       Sub_02242564             ; 02248774 7ae7ffeb
	cmn      r0, #2                   ; 02248778 020070e3
	popeq    {r3, pc}                 ; 0224877C 0880bd08
	bl       Sub_022425D4             ; 02248780 93e7ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02248784 04009fe5
	bl       Thunk_02246874           ; 02248788 39f8ffeb
	pop      {r3, pc}                 ; 0224878C 0880bde8
	; func pointer -> Sub_02248794
	.word    0x02248794          ; 02248790


Sub_02248794::
; General logic (not yet identified)
; arm at 0x02248794, 0x14 bytes
; calls: Sub_022487A8, Thunk_0224889C, Sub_022488A0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02248794 08402de9
	bl       Sub_022487A8             ; 02248798 020000eb
	bl       Thunk_0224889C           ; 0224879C 3e0000eb
	bl       Sub_022488A0             ; 022487A0 3e0000eb
	pop      {r3, pc}                 ; 022487A4 0880bde8


Sub_022487A8::
; Contains a loop
; arm at 0x022487A8, 0xF4 bytes
; calls: Sub_0225C3A0, Sub_02242578, Sub_02242F18, Sub_0225C258, Sub_0225C298, Sub_02248AE0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022487A8 38402de9
	; ptr 0x0225FED4
	ldr      r5, [pc, #0xd0]          ; 022487AC d0509fe5
	mov      r4, #0                   ; 022487B0 0040a0e3
.loc_022487B4:
	add      r0, r5, r4, lsl #3       ; 022487B4 840185e0
	bl       Sub_0225C3A0             ; 022487B8 f84e00eb
	cmp      r0, #0                   ; 022487BC 000050e3
	beq      .loc_02248804            ; 022487C0 0f00000a
	mov      r0, #1                   ; 022487C4 0100a0e3
	bl       Sub_02242578             ; 022487C8 6ae7ffeb
	and      r1, r4, #0xff            ; 022487CC ff1004e2
	lsl      lr, r1, #3               ; 022487D0 81e1a0e1
	; ptr 0x0225FEEC
	ldr      r0, [pc, #0xac]          ; 022487D4 ac009fe5
	; ptr 0x0225FEF0
	ldr      r1, [pc, #0xac]          ; 022487D8 ac109fe5
	; ptr 0x0225FEEE
	ldr      r2, [pc, #0xac]          ; 022487DC ac209fe5
	; ptr 0x0225FEF2
	ldr      r3, [pc, #0xac]          ; 022487E0 ac309fe5
	ldr      ip, [pc, #0xac]          ; 022487E4 acc09fe5
	ldrh     r0, [r0, lr]             ; 022487E8 be0090e1
	ldrh     r1, [r1, lr]             ; 022487EC be1091e1
	ldrh     r2, [r2, lr]             ; 022487F0 be2092e1
	ldrh     r3, [r3, lr]             ; 022487F4 be3093e1
	strb     r4, [ip]                 ; 022487F8 0040cce5
	bl       Sub_02242F18             ; 022487FC c5e9ffeb
	pop      {r3, r4, r5, pc}         ; 02248800 3880bde8
.loc_02248804:
	add      r4, r4, #1               ; 02248804 014084e2
	cmp      r4, #3                   ; 02248808 030054e3
	blo      .loc_022487B4            ; 0224880C e8ffff3a
	mov      r4, #1                   ; 02248810 0140a0e3
	mov      r0, r4                   ; 02248814 0400a0e1
	bl       Sub_0225C258             ; 02248818 8e4e00eb
	cmp      r0, #0                   ; 0224881C 000050e3
	beq      .loc_02248830            ; 02248820 0200000a
	mov      r0, r4                   ; 02248824 0400a0e1
	bl       Sub_02242578             ; 02248828 52e7ffeb
	pop      {r3, r4, r5, pc}         ; 0224882C 3880bde8
.loc_02248830:
	mov      r0, #2                   ; 02248830 0200a0e3
	bl       Sub_0225C258             ; 02248834 874e00eb
	cmp      r0, #0                   ; 02248838 000050e3
	beq      .loc_0224884C            ; 0224883C 0200000a
	mov      r0, #0                   ; 02248840 0000a0e3
	bl       Sub_02242578             ; 02248844 4be7ffeb
	pop      {r3, r4, r5, pc}         ; 02248848 3880bde8
.loc_0224884C:
	mov      r0, #0x40                ; 0224884C 4000a0e3
	bl       Sub_0225C298             ; 02248850 904e00eb
	cmp      r0, #0                   ; 02248854 000050e3
	beq      .loc_02248868            ; 02248858 0200000a
	mov      r0, r4                   ; 0224885C 0400a0e1
	bl       Sub_02248AE0             ; 02248860 9e0000eb
	pop      {r3, r4, r5, pc}         ; 02248864 3880bde8
.loc_02248868:
	mov      r0, #0x80                ; 02248868 8000a0e3
	bl       Sub_0225C298             ; 0224886C 894e00eb
	cmp      r0, #0                   ; 02248870 000050e3
	popeq    {r3, r4, r5, pc}         ; 02248874 3880bd08
	mov      r0, #3                   ; 02248878 0300a0e3
	bl       Sub_02248AE0             ; 0224887C 970000eb
	pop      {r3, r4, r5, pc}         ; 02248880 3880bde8
	.word    0x0225FED4          ; 02248884
	.word    0x0225FEEC          ; 02248888
	.word    0x0225FEF0          ; 0224888C
	.word    0x0225FEEE          ; 02248890
	.word    0x0225FEF2          ; 02248894
	.word    0x02263FA8          ; 02248898


Thunk_0224889C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0224889C, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 0224889C 1eff2fe1


Sub_022488A0::
; General logic (not yet identified)
; arm at 0x022488A0, 0xA8 bytes
; calls: Sub_02242564, Sub_022559E0, Sub_02242594, Sub_02248B64, Thunk_02246874
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 022488A0 18402de9
	sub      sp, sp, #0x14            ; 022488A4 14d04de2
	bl       Sub_02242564             ; 022488A8 2de7ffeb
	cmp      r0, #0                   ; 022488AC 000050e3
	beq      .loc_022488C4            ; 022488B0 0300000a
	cmp      r0, #1                   ; 022488B4 010050e3
	beq      .loc_022488D0            ; 022488B8 0400000a
	add      sp, sp, #0x14            ; 022488BC 14d08de2
	pop      {r3, r4, pc}             ; 022488C0 1880bde8
.loc_022488C4:
	mov      r0, #7                   ; 022488C4 0700a0e3
	bl       Sub_022559E0             ; 022488C8 443400eb
	b        .loc_02248930            ; 022488CC 170000ea
.loc_022488D0:
	add      r0, sp, #0               ; 022488D0 00008de2
	bl       Sub_0205F704             ; 022488D4 8a5bf8eb
	ldr      r0, [pc, #0x60]          ; 022488D8 60009fe5
	ldrb     r0, [r0]                 ; 022488DC 0000d0e5
	cmp      r0, #0                   ; 022488E0 000050e3
	beq      .loc_02248918            ; 022488E4 0b00000a
	ldr      r0, [sp, #4]             ; 022488E8 04009de5
	ldr      r2, [sp]                 ; 022488EC 00209de5
	cmp      r0, #0                   ; 022488F0 000050e3
	cmpeq    r2, #0                   ; 022488F4 00005203
	bne      .loc_02248918            ; 022488F8 0600001a
	mov      r4, #9                   ; 022488FC 0940a0e3
	mov      r0, r4                   ; 02248900 0400a0e1
	bl       Sub_022559E0             ; 02248904 353400eb
	sub      r0, r4, #0xa             ; 02248908 0a0044e2
	bl       Sub_02242594             ; 0224890C 20e7ffeb
	add      sp, sp, #0x14            ; 02248910 14d08de2
	pop      {r3, r4, pc}             ; 02248914 1880bde8
.loc_02248918:
	mov      r0, #6                   ; 02248918 0600a0e3
	bl       Sub_022559E0             ; 0224891C 2f3400eb
	bl       Sub_02248B64             ; 02248920 8f0000eb
	ldr      r0, [pc, #0x14]          ; 02248924 14009fe5
	mov      r1, #1                   ; 02248928 0110a0e3
	strb     r1, [r0, #1]             ; 0224892C 0110c0e5
.loc_02248930:
	; func pointer
	ldr      r0, [pc, #0xc]           ; 02248930 0c009fe5
	bl       Thunk_02246874           ; 02248934 cef7ffeb
	add      sp, sp, #0x14            ; 02248938 14d08de2
	pop      {r3, r4, pc}             ; 0224893C 1880bde8
	.word    0x02263FA8          ; 02248940
	; func pointer -> Sub_02248948
	.word    0x02248948          ; 02248944


Sub_02248948::
; General logic (not yet identified)
; arm at 0x02248948, 0x20 bytes
; calls: Sub_022425EC, Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02248948 08402de9
	bl       Sub_022425EC             ; 0224894C 26e7ffeb
	mov      r0, #8                   ; 02248950 0800a0e3
	bl       Sub_0225B1C4             ; 02248954 1a4a00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02248958 04009fe5
	bl       Thunk_02246874           ; 0224895C c4f7ffeb
	pop      {r3, pc}                 ; 02248960 0880bde8
	; func pointer -> Display_02248968
	.word    0x02248968          ; 02248964


Display_02248968::
; General logic (not yet identified)
; arm at 0x02248968, 0x6C bytes, class: display
; calls: Sub_0225AFB4, Sub_02242534, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02248968 38402de9
	mov      r0, #1                   ; 0224896C 0100a0e3
	bl       Sub_0225AFB4             ; 02248970 8f4900eb
	cmp      r0, #0                   ; 02248974 000050e3
	popne    {r3, r4, r5, pc}         ; 02248978 3880bd18
	ldr      r0, [pc, #0x48]          ; 0224897C 48009fe5
	ldrb     r0, [r0, #1]             ; 02248980 0100d0e5
	cmp      r0, #0                   ; 02248984 000050e3
	beq      .loc_02248990            ; 02248988 0000000a
	bl       Sub_02242534             ; 0224898C e8e6ffeb
.loc_02248990:
	mov      r5, #3                   ; 02248990 0350a0e3
	mov      r1, #1                   ; 02248994 0110a0e3
	mov      r4, #8                   ; 02248998 0840a0e3
	mov      r0, r5                   ; 0224899C 0500a0e1
	mov      r2, r1                   ; 022489A0 0120a0e1
	mov      r3, r4                   ; 022489A4 0430a0e1
	bl       Display_0225AFD8         ; 022489A8 8a4900eb
	mov      r0, r5                   ; 022489AC 0500a0e1
	mov      r3, r4                   ; 022489B0 0430a0e1
	mov      r1, #0                   ; 022489B4 0010a0e3
	mov      r2, #0x14                ; 022489B8 1420a0e3
	bl       Display_0225AFD8         ; 022489BC 854900eb
	; func pointer
	ldr      r0, [pc, #8]             ; 022489C0 08009fe5
	bl       Thunk_02246874           ; 022489C4 aaf7ffeb
	pop      {r3, r4, r5, pc}         ; 022489C8 3880bde8
	.word    0x02263FA8          ; 022489CC
	; func pointer -> Sub_022489D4
	.word    0x022489D4          ; 022489D0


Sub_022489D4::
; General logic (not yet identified)
; arm at 0x022489D4, 0x10C bytes
; calls: Sub_0225AFB4, Sub_022425A8, Sub_0225C96C, Sub_02242FF8, Sub_02242B88, Sub_0225A69C, GxDispLayersOff, Sub_02246884 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 022489D4 70402de9
	mov      r6, #1                   ; 022489D8 0160a0e3
	mov      r0, r6                   ; 022489DC 0600a0e1
	bl       Sub_0225AFB4             ; 022489E0 734900eb
	cmp      r0, #0                   ; 022489E4 000050e3
	popne    {r4, r5, r6, pc}         ; 022489E8 7080bd18
	mov      r5, #0                   ; 022489EC 0050a0e3
	mov      r0, r5                   ; 022489F0 0500a0e1
	bl       Sub_0225AFB4             ; 022489F4 6e4900eb
	cmp      r0, #0                   ; 022489F8 000050e3
	popne    {r4, r5, r6, pc}         ; 022489FC 7080bd18
	bl       Sub_022425A8             ; 02248A00 e8e6ffeb
	cmp      r0, #0                   ; 02248A04 000050e3
	popeq    {r4, r5, r6, pc}         ; 02248A08 7080bd08
	ldr      r4, [pc, #0xb8]          ; 02248A0C b8409fe5
	ldr      r0, [r4, #8]             ; 02248A10 080094e5
	bl       Sub_0225C96C             ; 02248A14 d44f00eb
	bl       Sub_02242FF8             ; 02248A18 76e9ffeb
	bl       Sub_02242B88             ; 02248A1C 59e8ffeb
	ldr      r0, [r4, #4]             ; 02248A20 040094e5
	bl       Sub_0225A69C             ; 02248A24 1c4700eb
	mov      r0, r6                   ; 02248A28 0600a0e1
	mov      r1, r6                   ; 02248A2C 0610a0e1
	bl       GxDispLayersOff          ; 02248A30 234c00eb
	mov      r0, r5                   ; 02248A34 0500a0e1
	mov      r1, #0x14                ; 02248A38 1410a0e3
	bl       GxDispLayersOff          ; 02248A3C 204c00eb
	ldrb     r0, [r4, #1]             ; 02248A40 0100d4e5
	cmp      r0, #0                   ; 02248A44 000050e3
	bne      .loc_02248A64            ; 02248A48 0500001a
	mov      r0, r5                   ; 02248A4C 0500a0e1
	mov      r1, r5                   ; 02248A50 0510a0e1
	bl       Sub_02246884             ; 02248A54 8af7ffeb
	; func pointer
	ldr      r0, [pc, #0x70]          ; 02248A58 70009fe5
	bl       Thunk_02246874           ; 02248A5C 84f7ffeb
	pop      {r4, r5, r6, pc}         ; 02248A60 7080bde8
.loc_02248A64:
	ldrb     r0, [r4]                 ; 02248A64 0000d4e5
	cmp      r0, #0                   ; 02248A68 000050e3
	beq      .loc_02248A84            ; 02248A6C 0400000a
	cmp      r0, #1                   ; 02248A70 010050e3
	beq      .loc_02248A9C            ; 02248A74 0800000a
	cmp      r0, #2                   ; 02248A78 020050e3
	beq      .loc_02248AB4            ; 02248A7C 0c00000a
	pop      {r4, r5, r6, pc}         ; 02248A80 7080bde8
.loc_02248A84:
	mov      r0, r5                   ; 02248A84 0500a0e1
	mov      r1, r6                   ; 02248A88 0610a0e1
	bl       Sub_02246884             ; 02248A8C 7cf7ffeb
	; func pointer
	ldr      r0, [pc, #0x3c]          ; 02248A90 3c009fe5
	bl       Thunk_02246874           ; 02248A94 76f7ffeb
	pop      {r4, r5, r6, pc}         ; 02248A98 7080bde8
.loc_02248A9C:
	mov      r0, r5                   ; 02248A9C 0500a0e1
	mov      r1, r6                   ; 02248AA0 0610a0e1
	bl       Sub_02246884             ; 02248AA4 76f7ffeb
	; func pointer
	ldr      r0, [pc, #0x28]          ; 02248AA8 28009fe5
	bl       Thunk_02246874           ; 02248AAC 70f7ffeb
	pop      {r4, r5, r6, pc}         ; 02248AB0 7080bde8
.loc_02248AB4:
	mov      r0, r5                   ; 02248AB4 0500a0e1
	mov      r1, r6                   ; 02248AB8 0610a0e1
	bl       Sub_02246884             ; 02248ABC 70f7ffeb
	; func pointer
	ldr      r0, [pc, #0x14]          ; 02248AC0 14009fe5
	bl       Thunk_02246874           ; 02248AC4 6af7ffeb
	pop      {r4, r5, r6, pc}         ; 02248AC8 7080bde8
	.word    0x02263FA8          ; 02248ACC
	; func pointer -> Sub_022473B8
	.word    0x022473B8          ; 02248AD0
	; func pointer -> Sub_02247F90
	.word    0x02247F90          ; 02248AD4
	; func pointer -> Sub_02247950
	.word    0x02247950          ; 02248AD8
	; func pointer -> Sub_02249258
	.word    0x02249258          ; 02248ADC


Sub_02248AE0::
; General logic (not yet identified)
; arm at 0x02248AE0, 0x84 bytes
; calls: Sub_022559E0, Sub_02242F18
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02248AE0 10402de9
	cmp      r0, #1                   ; 02248AE4 010050e3
	mov      r1, #3                   ; 02248AE8 0310a0e3
	bne      .loc_02248B00            ; 02248AEC 0300001a
	ldr      r4, [pc, #0x58]          ; 02248AF0 58409fe5
	ldrb     r0, [r4]                 ; 02248AF4 0000d4e5
	add      r0, r0, #2               ; 02248AF8 020080e2
	b        .loc_02248B0C            ; 02248AFC 020000ea
.loc_02248B00:
	ldr      r4, [pc, #0x48]          ; 02248B00 48409fe5
	ldrb     r0, [r4]                 ; 02248B04 0000d4e5
	add      r0, r0, #1               ; 02248B08 010080e2
.loc_02248B0C:
	bl       Math_020012F4            ; 02248B0C f8e1f6eb
	strb     r0, [r4]                 ; 02248B10 0000c4e5
	mov      r0, #8                   ; 02248B14 0800a0e3
	bl       Sub_022559E0             ; 02248B18 b03300eb
	ldr      r0, [pc, #0x2c]          ; 02248B1C 2c009fe5
	; ptr 0x0225FEEC
	ldr      r4, [pc, #0x2c]          ; 02248B20 2c409fe5
	ldrb     r0, [r0]                 ; 02248B24 0000d0e5
	; ptr 0x0225FEF0
	ldr      r1, [pc, #0x28]          ; 02248B28 28109fe5
	; ptr 0x0225FEEE
	ldr      r2, [pc, #0x28]          ; 02248B2C 28209fe5
	lsl      ip, r0, #3               ; 02248B30 80c1a0e1
	; ptr 0x0225FEF2
	ldr      r3, [pc, #0x24]          ; 02248B34 24309fe5
	ldrh     r0, [r4, ip]             ; 02248B38 bc0094e1
	ldrh     r1, [r1, ip]             ; 02248B3C bc1091e1
	ldrh     r2, [r2, ip]             ; 02248B40 bc2092e1
	ldrh     r3, [r3, ip]             ; 02248B44 bc3093e1
	bl       Sub_02242F18             ; 02248B48 f2e8ffeb
	pop      {r4, pc}                 ; 02248B4C 1080bde8
	.word    0x02263FA8          ; 02248B50
	.word    0x0225FEEC          ; 02248B54
	.word    0x0225FEF0          ; 02248B58
	.word    0x0225FEEE          ; 02248B5C
	.word    0x0225FEF2          ; 02248B60


Sub_02248B64::
; Leaf function (calls nothing)
; arm at 0x02248B64, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 02248B64 18009fe5
	; ptr 0x0225FECC
	ldr      r1, [pc, #0x18]          ; 02248B68 18109fe5
	ldrb     r2, [r0]                 ; 02248B6C 0020d0e5
	ldr      r0, [r0, #4]             ; 02248B70 040090e5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 02248B74 10c09fe5
	ldrb     r1, [r1, r2]             ; 02248B78 0210d1e7
	mov      r2, r1                   ; 02248B7C 0120a0e1
	bx       ip                       ; 02248B80 1cff2fe1
	.word    0x02263FA8          ; 02248B84
	.word    0x0225FECC          ; 02248B88
	; func pointer -> Sub_022541E4
	.word    0x022541E4          ; 02248B8C


Sub_02248B90::
; General logic (not yet identified)
; arm at 0x02248B90, 0x38 bytes
; calls: UiYb5Multi_02248BC8, Sub_02242CEC, Sub_02242270, Sub_02243194, Sub_022559E0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02248B90 08402de9
	bl       UiYb5Multi_02248BC8      ; 02248B94 0b0000eb
	mov      r0, #0x1e                ; 02248B98 1e00a0e3
	bl       Sub_02242CEC             ; 02248B9C 52e8ffeb
	mov      r0, #0                   ; 02248BA0 0000a0e3
	bl       Sub_02242270             ; 02248BA4 b1e5ffeb
	mov      r0, #1                   ; 02248BA8 0100a0e3
	bl       Sub_02243194             ; 02248BAC 78e9ffeb
	mov      r0, #0xb                 ; 02248BB0 0b00a0e3
	bl       Sub_022559E0             ; 02248BB4 893300eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02248BB8 04009fe5
	bl       Thunk_02246874           ; 02248BBC 2cf7ffeb
	pop      {r3, pc}                 ; 02248BC0 0880bde8
	; func pointer -> Display_02248C48
	.word    0x02248C48          ; 02248BC4


UiYb5Multi_02248BC8::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/yb5Multi.nsc.l"
; arm at 0x02248BC8, 0x80 bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02248BC8 08402de9
	; string "char/yb5Multi.nsc.l"
	ldr      r0, [pc, #0x64]          ; 02248BCC 64009fe5
	; func pointer
	ldr      r1, [pc, #0x64]          ; 02248BD0 64109fe5
	bl       UiSub_02242C24           ; 02248BD4 12e8ffeb
	; HW: Engine B display regs
	ldr      r3, [pc, #0x60]          ; 02248BD8 60309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x60]          ; 02248BDC 60109fe5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 02248BE0 b000d3e1
	sub      r2, r3, #0x1000          ; 02248BE4 012a43e2
	bic      r0, r0, #3               ; 02248BE8 0300c0e3
	orr      r0, r0, #3               ; 02248BEC 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 02248BF0 b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 02248BF4 b200d3e1
	bic      r0, r0, #3               ; 02248BF8 0300c0e3
	orr      r0, r0, #3               ; 02248BFC 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 02248C00 b200c3e1
	ldrh     r0, [r2]                 ; 02248C04 b000d2e1
	bic      r0, r0, #3               ; 02248C08 0300c0e3
	orr      r0, r0, #3               ; 02248C0C 030080e3
	strh     r0, [r2]                 ; 02248C10 b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 02248C14 b000d1e1
	bic      r0, r0, #3               ; 02248C18 0300c0e3
	orr      r0, r0, #3               ; 02248C1C 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 02248C20 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 02248C24 b200d1e1
	bic      r0, r0, #3               ; 02248C28 0300c0e3
	orr      r0, r0, #3               ; 02248C2C 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 02248C30 b200c1e1
	pop      {r3, pc}                 ; 02248C34 0880bde8
	; ptr to string "char/yb5Multi.nsc.l"
	.word    0x02260D78          ; 02248C38
	.word    0x02002900          ; 02248C3C
	; HW: Engine B display regs
	.word    0x04001008          ; 02248C40
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 02248C44


Display_02248C48::
; General logic (not yet identified)
; arm at 0x02248C48, 0x3C bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02248C48 38402de9
	mov      r5, #0                   ; 02248C4C 0050a0e3
	mov      r4, #0x15                ; 02248C50 1540a0e3
	mov      r1, r5                   ; 02248C54 0510a0e1
	mov      r2, r4                   ; 02248C58 0420a0e1
	mov      r0, #2                   ; 02248C5C 0200a0e3
	mov      r3, #8                   ; 02248C60 0830a0e3
	bl       Display_0225AFD8         ; 02248C64 db4800eb
	mov      r0, r5                   ; 02248C68 0500a0e1
	mov      r1, r4                   ; 02248C6C 0410a0e1
	bl       GxDispLayersOn           ; 02248C70 7e4b00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02248C74 04009fe5
	bl       Thunk_02246874           ; 02248C78 fdf6ffeb
	pop      {r3, r4, r5, pc}         ; 02248C7C 3880bde8
	; func pointer -> Sub_02248C84
	.word    0x02248C84          ; 02248C80


Sub_02248C84::
; General logic (not yet identified)
; arm at 0x02248C84, 0x30 bytes
; calls: Sub_0225AFB4, Sub_02246C08, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02248C84 08402de9
	mov      r0, #0                   ; 02248C88 0000a0e3
	bl       Sub_0225AFB4             ; 02248C8C c84800eb
	cmp      r0, #0                   ; 02248C90 000050e3
	popne    {r3, pc}                 ; 02248C94 0880bd18
	; func pointer
	ldr      r0, [pc, #0xc]           ; 02248C98 0c009fe5
	bl       Sub_02246C08             ; 02248C9C d9f7ffeb
	; func pointer
	ldr      r0, [pc, #8]             ; 02248CA0 08009fe5
	bl       Thunk_02246874           ; 02248CA4 f2f6ffeb
	pop      {r3, pc}                 ; 02248CA8 0880bde8
	; func pointer -> Sub_02248D8C
	.word    0x02248D8C          ; 02248CAC
	; func pointer -> Sub_02248CB4
	.word    0x02248CB4          ; 02248CB0


Sub_02248CB4::
; General logic (not yet identified)
; arm at 0x02248CB4, 0x10 bytes
; calls: Thunk_02248CC4, Thunk_02248CC8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02248CB4 08402de9
	bl       Thunk_02248CC4           ; 02248CB8 010000eb
	bl       Thunk_02248CC8           ; 02248CBC 010000eb
	pop      {r3, pc}                 ; 02248CC0 0880bde8


Thunk_02248CC4::
; Thunk/veneer: forwards control to another routine
; arm at 0x02248CC4, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02248CC4 1eff2fe1


Thunk_02248CC8::
; Thunk/veneer: forwards control to another routine
; arm at 0x02248CC8, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02248CC8 1eff2fe1


Display_02248CCC::
; General logic (not yet identified)
; arm at 0x02248CCC, 0x28 bytes, class: display
; calls: Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02248CCC 08402de9
	mov      r0, #3                   ; 02248CD0 0300a0e3
	mov      r1, #0                   ; 02248CD4 0010a0e3
	mov      r2, #0x15                ; 02248CD8 1520a0e3
	mov      r3, #8                   ; 02248CDC 0830a0e3
	bl       Display_0225AFD8         ; 02248CE0 bc4800eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02248CE4 04009fe5
	bl       Thunk_02246874           ; 02248CE8 e1f6ffeb
	pop      {r3, pc}                 ; 02248CEC 0880bde8
	; func pointer -> Sub_02248CF4
	.word    0x02248CF4          ; 02248CF0


Sub_02248CF4::
; General logic (not yet identified)
; arm at 0x02248CF4, 0x98 bytes
; calls: Sub_0225AFB4, Sub_02246BEC, Sub_02243244, Sub_0224233C, Sub_0225B6DC, GxDispLayersOff, Sub_02246884, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02248CF4 10402de9
	mov      r4, #0                   ; 02248CF8 0040a0e3
	mov      r0, r4                   ; 02248CFC 0400a0e1
	bl       Sub_0225AFB4             ; 02248D00 ab4800eb
	cmp      r0, #0                   ; 02248D04 000050e3
	popne    {r4, pc}                 ; 02248D08 1080bd18
	bl       Sub_02246BEC             ; 02248D0C b6f7ffeb
	cmp      r0, #0                   ; 02248D10 000050e3
	popeq    {r4, pc}                 ; 02248D14 1080bd08
	bl       Sub_02243244             ; 02248D18 49e9ffeb
	bl       Sub_0224233C             ; 02248D1C 86e5ffeb
	mov      r0, r4                   ; 02248D20 0400a0e1
	bl       Sub_0225B6DC             ; 02248D24 6c4a00eb
	mov      r0, r4                   ; 02248D28 0400a0e1
	mov      r1, #0x15                ; 02248D2C 1510a0e3
	bl       GxDispLayersOff          ; 02248D30 634b00eb
	mov      r0, r4                   ; 02248D34 0400a0e1
	mov      r1, #1                   ; 02248D38 0110a0e3
	bl       Sub_02246884             ; 02248D3C d0f6ffeb
	ldr      r0, [pc, #0x34]          ; 02248D40 34009fe5
	ldrb     r0, [r0]                 ; 02248D44 0000d0e5
	cmp      r0, #0                   ; 02248D48 000050e3
	bne      .loc_02248D5C            ; 02248D4C 0200001a
	; func pointer
	ldr      r0, [pc, #0x28]          ; 02248D50 28009fe5
	bl       Thunk_02246874           ; 02248D54 c6f6ffeb
	pop      {r4, pc}                 ; 02248D58 1080bde8
.loc_02248D5C:
	cmp      r0, #2                   ; 02248D5C 020050e3
	bne      .loc_02248D70            ; 02248D60 0200001a
	; func pointer
	ldr      r0, [pc, #0x18]          ; 02248D64 18009fe5
	bl       Thunk_02246874           ; 02248D68 c1f6ffeb
	pop      {r4, pc}                 ; 02248D6C 1080bde8
.loc_02248D70:
	; func pointer
	ldr      r0, [pc, #0x10]          ; 02248D70 10009fe5
	bl       Thunk_02246874           ; 02248D74 bef6ffeb
	pop      {r4, pc}                 ; 02248D78 1080bde8
	.word    0x02263FB4          ; 02248D7C
	; func pointer -> Display_022497C0
	.word    0x022497C0          ; 02248D80
	; func pointer -> Display_022495C0
	.word    0x022495C0          ; 02248D84
	; func pointer -> Display_02248E00
	.word    0x02248E00          ; 02248D88


Sub_02248D8C::
; General logic (not yet identified)
; arm at 0x02248D8C, 0x74 bytes
; calls: Sub_02255654, Sub_02255A48, Sub_022559E0, Sub_02246C08, Sub_02246B90, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02248D8C 08402de9
	cmp      r0, #2                   ; 02248D90 020050e3
	bne      .loc_02248DB4            ; 02248D94 0600001a
	bl       Sub_02255654             ; 02248D98 2d3200eb
	ldr      r0, [pc, #0x54]          ; 02248D9C 54009fe5
	mov      r1, #1                   ; 02248DA0 0110a0e3
	strb     r1, [r0]                 ; 02248DA4 0010c0e5
	bl       Sub_02255A48             ; 02248DA8 263300eb
	mov      r0, #0x10                ; 02248DAC 1000a0e3
	b        .loc_02248DDC            ; 02248DB0 090000ea
.loc_02248DB4:
	cmp      r0, #3                   ; 02248DB4 030050e3
	bne      .loc_02248DC8            ; 02248DB8 0200001a
	ldr      r0, [pc, #0x34]          ; 02248DBC 34009fe5
	mov      r1, #2                   ; 02248DC0 0210a0e3
	b        .loc_02248DD0            ; 02248DC4 010000ea
.loc_02248DC8:
	ldr      r0, [pc, #0x28]          ; 02248DC8 28009fe5
	mov      r1, #0                   ; 02248DCC 0010a0e3
.loc_02248DD0:
	strb     r1, [r0]                 ; 02248DD0 0010c0e5
	bl       Sub_02255A48             ; 02248DD4 1b3300eb
	mov      r0, #0x12                ; 02248DD8 1200a0e3
.loc_02248DDC:
	bl       Sub_022559E0             ; 02248DDC ff3200eb
	mov      r0, #0                   ; 02248DE0 0000a0e3
	bl       Sub_02246C08             ; 02248DE4 87f7ffeb
	bl       Sub_02246B90             ; 02248DE8 68f7ffeb
	; func pointer
	ldr      r0, [pc, #8]             ; 02248DEC 08009fe5
	bl       Thunk_02246874           ; 02248DF0 9ff6ffeb
	pop      {r3, pc}                 ; 02248DF4 0880bde8
	.word    0x02263FB4          ; 02248DF8
	; func pointer -> Display_02248CCC
	.word    0x02248CCC          ; 02248DFC


Display_02248E00::
; General logic (not yet identified)
; arm at 0x02248E00, 0x20 bytes, class: display
; calls: Display_02248E20, Sub_02242CEC, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02248E00 08402de9
	bl       Display_02248E20         ; 02248E04 050000eb
	mov      r0, #0x1f                ; 02248E08 1f00a0e3
	bl       Sub_02242CEC             ; 02248E0C b6e7ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02248E10 04009fe5
	bl       Thunk_02246874           ; 02248E14 96f6ffeb
	pop      {r3, pc}                 ; 02248E18 0880bde8
	; func pointer -> Display_02248E88
	.word    0x02248E88          ; 02248E1C


Display_02248E20::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; Leaf function (calls nothing)
; arm at 0x02248E20, 0x68 bytes, class: display
; called from 1 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r3, [pc, #0x58]          ; 02248E20 58309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x58]          ; 02248E24 58109fe5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 02248E28 b000d3e1
	sub      r2, r3, #0x1000          ; 02248E2C 012a43e2
	bic      r0, r0, #3               ; 02248E30 0300c0e3
	orr      r0, r0, #3               ; 02248E34 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 02248E38 b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 02248E3C b200d3e1
	bic      r0, r0, #3               ; 02248E40 0300c0e3
	orr      r0, r0, #3               ; 02248E44 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 02248E48 b200c3e1
	ldrh     r0, [r2]                 ; 02248E4C b000d2e1
	bic      r0, r0, #3               ; 02248E50 0300c0e3
	orr      r0, r0, #3               ; 02248E54 030080e3
	strh     r0, [r2]                 ; 02248E58 b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 02248E5C b000d1e1
	bic      r0, r0, #3               ; 02248E60 0300c0e3
	orr      r0, r0, #3               ; 02248E64 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 02248E68 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 02248E6C b200d1e1
	bic      r0, r0, #3               ; 02248E70 0300c0e3
	orr      r0, r0, #3               ; 02248E74 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 02248E78 b200c1e1
	bx       lr                       ; 02248E7C 1eff2fe1
	; HW: Engine B display regs
	.word    0x04001008          ; 02248E80
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 02248E84


Display_02248E88::
; General logic (not yet identified)
; arm at 0x02248E88, 0x3C bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02248E88 38402de9
	mov      r5, #0                   ; 02248E8C 0050a0e3
	mov      r4, #0x15                ; 02248E90 1540a0e3
	mov      r1, r5                   ; 02248E94 0510a0e1
	mov      r2, r4                   ; 02248E98 0420a0e1
	mov      r0, #2                   ; 02248E9C 0200a0e3
	mov      r3, #8                   ; 02248EA0 0830a0e3
	bl       Display_0225AFD8         ; 02248EA4 4b4800eb
	mov      r0, r5                   ; 02248EA8 0500a0e1
	mov      r1, r4                   ; 02248EAC 0410a0e1
	bl       GxDispLayersOn           ; 02248EB0 ee4a00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02248EB4 04009fe5
	bl       Thunk_02246874           ; 02248EB8 6df6ffeb
	pop      {r3, r4, r5, pc}         ; 02248EBC 3880bde8
	; func pointer -> Sub_02248EC4
	.word    0x02248EC4          ; 02248EC0


Sub_02248EC4::
; General logic (not yet identified)
; arm at 0x02248EC4, 0x2C bytes
; calls: Sub_0225AFB4, Sub_02242CB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02248EC4 08402de9
	mov      r0, #0                   ; 02248EC8 0000a0e3
	bl       Sub_0225AFB4             ; 02248ECC 384800eb
	cmp      r0, #0                   ; 02248ED0 000050e3
	popne    {r3, pc}                 ; 02248ED4 0880bd18
	mov      r0, #5                   ; 02248ED8 0500a0e3
	bl       Sub_02242CB4             ; 02248EDC 74e7ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02248EE0 04009fe5
	bl       Thunk_02246874           ; 02248EE4 62f6ffeb
	pop      {r3, pc}                 ; 02248EE8 0880bde8
	; func pointer -> Sub_02248EF0
	.word    0x02248EF0          ; 02248EEC


Sub_02248EF0::
; General logic (not yet identified)
; arm at 0x02248EF0, 0x24 bytes
; calls: Sub_02242564, Sub_022425D4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02248EF0 08402de9
	bl       Sub_02242564             ; 02248EF4 9ae5ffeb
	cmn      r0, #2                   ; 02248EF8 020070e3
	popeq    {r3, pc}                 ; 02248EFC 0880bd08
	bl       Sub_022425D4             ; 02248F00 b3e5ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02248F04 04009fe5
	bl       Thunk_02246874           ; 02248F08 59f6ffeb
	pop      {r3, pc}                 ; 02248F0C 0880bde8
	; func pointer -> Sub_02248F14
	.word    0x02248F14          ; 02248F10


Sub_02248F14::
; General logic (not yet identified)
; arm at 0x02248F14, 0x14 bytes
; calls: Sub_02248F28, Thunk_02248F48, Sub_02248F4C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02248F14 08402de9
	bl       Sub_02248F28             ; 02248F18 020000eb
	bl       Thunk_02248F48           ; 02248F1C 090000eb
	bl       Sub_02248F4C             ; 02248F20 090000eb
	pop      {r3, pc}                 ; 02248F24 0880bde8


Sub_02248F28::
; General logic (not yet identified)
; arm at 0x02248F28, 0x20 bytes
; calls: Sub_0225C258, Sub_02242578
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02248F28 08402de9
	mov      r0, #1                   ; 02248F2C 0100a0e3
	bl       Sub_0225C258             ; 02248F30 c84c00eb
	cmp      r0, #0                   ; 02248F34 000050e3
	popeq    {r3, pc}                 ; 02248F38 0880bd08
	mov      r0, #0                   ; 02248F3C 0000a0e3
	bl       Sub_02242578             ; 02248F40 8ce5ffeb
	pop      {r3, pc}                 ; 02248F44 0880bde8


Thunk_02248F48::
; Thunk/veneer: forwards control to another routine
; arm at 0x02248F48, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02248F48 1eff2fe1


Sub_02248F4C::
; General logic (not yet identified)
; arm at 0x02248F4C, 0x28 bytes
; calls: Sub_02242564, Sub_022559E0, Thunk_02246874
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02248F4C 08402de9
	bl       Sub_02242564             ; 02248F50 83e5ffeb
	cmp      r0, #0                   ; 02248F54 000050e3
	popne    {r3, pc}                 ; 02248F58 0880bd18
	mov      r0, #6                   ; 02248F5C 0600a0e3
	bl       Sub_022559E0             ; 02248F60 9e3200eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02248F64 04009fe5
	bl       Thunk_02246874           ; 02248F68 41f6ffeb
	pop      {r3, pc}                 ; 02248F6C 0880bde8
	; func pointer -> Sub_02248F74
	.word    0x02248F74          ; 02248F70


Sub_02248F74::
; General logic (not yet identified)
; arm at 0x02248F74, 0x20 bytes
; calls: Sub_022425EC, Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02248F74 08402de9
	bl       Sub_022425EC             ; 02248F78 9be5ffeb
	mov      r0, #8                   ; 02248F7C 0800a0e3
	bl       Sub_0225B1C4             ; 02248F80 8f4800eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02248F84 04009fe5
	bl       Thunk_02246874           ; 02248F88 39f6ffeb
	pop      {r3, pc}                 ; 02248F8C 0880bde8
	; func pointer -> Display_02248F94
	.word    0x02248F94          ; 02248F90


Display_02248F94::
; General logic (not yet identified)
; arm at 0x02248F94, 0x5C bytes, class: display
; calls: Sub_0225AFB4, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02248F94 f8402de9
	mov      r7, #1                   ; 02248F98 0170a0e3
	mov      r0, r7                   ; 02248F9C 0700a0e1
	bl       Sub_0225AFB4             ; 02248FA0 034800eb
	cmp      r0, #0                   ; 02248FA4 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02248FA8 f880bd18
	mov      r6, #3                   ; 02248FAC 0360a0e3
	mov      r5, #0x3f                ; 02248FB0 3f50a0e3
	mov      r4, #0x40                ; 02248FB4 4040a0e3
	mov      r0, r6                   ; 02248FB8 0600a0e1
	mov      r1, r7                   ; 02248FBC 0710a0e1
	mov      r2, r5                   ; 02248FC0 0520a0e1
	mov      r3, r4                   ; 02248FC4 0430a0e1
	bl       Display_0225AFD8         ; 02248FC8 024800eb
	mov      r0, r6                   ; 02248FCC 0600a0e1
	mov      r2, r5                   ; 02248FD0 0520a0e1
	mov      r3, r4                   ; 02248FD4 0430a0e1
	mov      r1, #0                   ; 02248FD8 0010a0e3
	bl       Display_0225AFD8         ; 02248FDC fd4700eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02248FE0 04009fe5
	bl       Thunk_02246874           ; 02248FE4 22f6ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 02248FE8 f880bde8
	; func pointer -> Display_02248FF0
	.word    0x02248FF0          ; 02248FEC


Display_02248FF0::
; General logic (not yet identified)
; arm at 0x02248FF0, 0x34 bytes, class: display
; calls: Sub_0225AFB4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02248FF0 08402de9
	mov      r0, #1                   ; 02248FF4 0100a0e3
	bl       Sub_0225AFB4             ; 02248FF8 ed4700eb
	cmp      r0, #0                   ; 02248FFC 000050e3
	popne    {r3, pc}                 ; 02249000 0880bd18
	mov      r0, #0                   ; 02249004 0000a0e3
	bl       Sub_0225AFB4             ; 02249008 e94700eb
	cmp      r0, #0                   ; 0224900C 000050e3
	popne    {r3, pc}                 ; 02249010 0880bd18
	mov      r0, #0x800000            ; 02249014 0205a0e3
	bl       Sub_02007370             ; 02249018 d4f8f6eb
	bl       Sub_0200E544             ; 0224901C 4815f7eb
	pop      {r3, pc}                 ; 02249020 0880bde8


Display_02249024::
; General logic (not yet identified)
; arm at 0x02249024, 0x20 bytes, class: display
; calls: Display_02249044, Sub_02242CEC, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02249024 08402de9
	bl       Display_02249044         ; 02249028 050000eb
	mov      r0, #0x1a                ; 0224902C 1a00a0e3
	bl       Sub_02242CEC             ; 02249030 2de7ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02249034 04009fe5
	bl       Thunk_02246874           ; 02249038 0df6ffeb
	pop      {r3, pc}                 ; 0224903C 0880bde8
	; func pointer -> Display_022490AC
	.word    0x022490AC          ; 02249040


Display_02249044::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; Leaf function (calls nothing)
; arm at 0x02249044, 0x68 bytes, class: display
; called from 1 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r3, [pc, #0x58]          ; 02249044 58309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x58]          ; 02249048 58109fe5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 0224904C b000d3e1
	sub      r2, r3, #0x1000          ; 02249050 012a43e2
	bic      r0, r0, #3               ; 02249054 0300c0e3
	orr      r0, r0, #3               ; 02249058 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 0224905C b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 02249060 b200d3e1
	bic      r0, r0, #3               ; 02249064 0300c0e3
	orr      r0, r0, #3               ; 02249068 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 0224906C b200c3e1
	ldrh     r0, [r2]                 ; 02249070 b000d2e1
	bic      r0, r0, #3               ; 02249074 0300c0e3
	orr      r0, r0, #3               ; 02249078 030080e3
	strh     r0, [r2]                 ; 0224907C b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 02249080 b000d1e1
	bic      r0, r0, #3               ; 02249084 0300c0e3
	orr      r0, r0, #3               ; 02249088 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 0224908C b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 02249090 b200d1e1
	bic      r0, r0, #3               ; 02249094 0300c0e3
	orr      r0, r0, #3               ; 02249098 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 0224909C b200c1e1
	bx       lr                       ; 022490A0 1eff2fe1
	; HW: Engine B display regs
	.word    0x04001008          ; 022490A4
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 022490A8


Display_022490AC::
; General logic (not yet identified)
; arm at 0x022490AC, 0x3C bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022490AC 38402de9
	mov      r5, #0                   ; 022490B0 0050a0e3
	mov      r4, #0x15                ; 022490B4 1540a0e3
	mov      r1, r5                   ; 022490B8 0510a0e1
	mov      r2, r4                   ; 022490BC 0420a0e1
	mov      r0, #2                   ; 022490C0 0200a0e3
	mov      r3, #8                   ; 022490C4 0830a0e3
	bl       Display_0225AFD8         ; 022490C8 c24700eb
	mov      r0, r5                   ; 022490CC 0500a0e1
	mov      r1, r4                   ; 022490D0 0410a0e1
	bl       GxDispLayersOn           ; 022490D4 654a00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 022490D8 04009fe5
	bl       Thunk_02246874           ; 022490DC e4f5ffeb
	pop      {r3, r4, r5, pc}         ; 022490E0 3880bde8
	; func pointer -> Sub_022490E8
	.word    0x022490E8          ; 022490E4


Sub_022490E8::
; General logic (not yet identified)
; arm at 0x022490E8, 0x3C bytes
; calls: Sub_0225AFB4, Sub_02242CB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022490E8 08402de9
	mov      r0, #1                   ; 022490EC 0100a0e3
	bl       Sub_0225AFB4             ; 022490F0 af4700eb
	cmp      r0, #0                   ; 022490F4 000050e3
	popne    {r3, pc}                 ; 022490F8 0880bd18
	mov      r0, #0                   ; 022490FC 0000a0e3
	bl       Sub_0225AFB4             ; 02249100 ab4700eb
	cmp      r0, #0                   ; 02249104 000050e3
	popne    {r3, pc}                 ; 02249108 0880bd18
	mov      r0, #4                   ; 0224910C 0400a0e3
	bl       Sub_02242CB4             ; 02249110 e7e6ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02249114 04009fe5
	bl       Thunk_02246874           ; 02249118 d5f5ffeb
	pop      {r3, pc}                 ; 0224911C 0880bde8
	; func pointer -> Sub_02249124
	.word    0x02249124          ; 02249120


Sub_02249124::
; General logic (not yet identified)
; arm at 0x02249124, 0x24 bytes
; calls: Sub_02242564, Sub_022425D4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02249124 08402de9
	bl       Sub_02242564             ; 02249128 0de5ffeb
	cmn      r0, #2                   ; 0224912C 020070e3
	popeq    {r3, pc}                 ; 02249130 0880bd08
	bl       Sub_022425D4             ; 02249134 26e5ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02249138 04009fe5
	bl       Thunk_02246874           ; 0224913C ccf5ffeb
	pop      {r3, pc}                 ; 02249140 0880bde8
	; func pointer -> Sub_02249148
	.word    0x02249148          ; 02249144


Sub_02249148::
; General logic (not yet identified)
; arm at 0x02249148, 0x14 bytes
; calls: Sub_0224915C, Thunk_0224917C, Sub_02249180
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02249148 08402de9
	bl       Sub_0224915C             ; 0224914C 020000eb
	bl       Thunk_0224917C           ; 02249150 090000eb
	bl       Sub_02249180             ; 02249154 090000eb
	pop      {r3, pc}                 ; 02249158 0880bde8


Sub_0224915C::
; General logic (not yet identified)
; arm at 0x0224915C, 0x20 bytes
; calls: Sub_0225C258, Sub_02242578
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0224915C 08402de9
	mov      r0, #1                   ; 02249160 0100a0e3
	bl       Sub_0225C258             ; 02249164 3b4c00eb
	cmp      r0, #0                   ; 02249168 000050e3
	popeq    {r3, pc}                 ; 0224916C 0880bd08
	mov      r0, #0                   ; 02249170 0000a0e3
	bl       Sub_02242578             ; 02249174 ffe4ffeb
	pop      {r3, pc}                 ; 02249178 0880bde8


Thunk_0224917C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0224917C, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 0224917C 1eff2fe1


Sub_02249180::
; General logic (not yet identified)
; arm at 0x02249180, 0x28 bytes
; calls: Sub_02242564, Sub_022559E0, Thunk_02246874
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02249180 08402de9
	bl       Sub_02242564             ; 02249184 f6e4ffeb
	cmp      r0, #0                   ; 02249188 000050e3
	popne    {r3, pc}                 ; 0224918C 0880bd18
	mov      r0, #6                   ; 02249190 0600a0e3
	bl       Sub_022559E0             ; 02249194 113200eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02249198 04009fe5
	bl       Thunk_02246874           ; 0224919C b4f5ffeb
	pop      {r3, pc}                 ; 022491A0 0880bde8
	; func pointer -> Sub_022491A8
	.word    0x022491A8          ; 022491A4


Sub_022491A8::
; General logic (not yet identified)
; arm at 0x022491A8, 0x20 bytes
; calls: Sub_022425EC, Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022491A8 08402de9
	bl       Sub_022425EC             ; 022491AC 0ee5ffeb
	mov      r0, #8                   ; 022491B0 0800a0e3
	bl       Sub_0225B1C4             ; 022491B4 024800eb
	; func pointer
	ldr      r0, [pc, #4]             ; 022491B8 04009fe5
	bl       Thunk_02246874           ; 022491BC acf5ffeb
	pop      {r3, pc}                 ; 022491C0 0880bde8
	; func pointer -> Display_022491C8
	.word    0x022491C8          ; 022491C4


Display_022491C8::
; General logic (not yet identified)
; arm at 0x022491C8, 0x3C bytes, class: display
; calls: Sub_0225AFB4, Sub_02242534, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022491C8 08402de9
	mov      r0, #1                   ; 022491CC 0100a0e3
	bl       Sub_0225AFB4             ; 022491D0 774700eb
	cmp      r0, #0                   ; 022491D4 000050e3
	popne    {r3, pc}                 ; 022491D8 0880bd18
	bl       Sub_02242534             ; 022491DC d4e4ffeb
	mov      r0, #3                   ; 022491E0 0300a0e3
	mov      r1, #0                   ; 022491E4 0010a0e3
	mov      r2, #0x15                ; 022491E8 1520a0e3
	mov      r3, #8                   ; 022491EC 0830a0e3
	bl       Display_0225AFD8         ; 022491F0 784700eb
	; func pointer
	ldr      r0, [pc, #4]             ; 022491F4 04009fe5
	bl       Thunk_02246874           ; 022491F8 9df5ffeb
	pop      {r3, pc}                 ; 022491FC 0880bde8
	; func pointer -> Sub_02249204
	.word    0x02249204          ; 02249200


Sub_02249204::
; General logic (not yet identified)
; arm at 0x02249204, 0x54 bytes
; calls: Sub_0225AFB4, Sub_022425A8, Sub_0225B6DC, GxDispLayersOff, Sub_02246884, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02249204 10402de9
	mov      r4, #0                   ; 02249208 0040a0e3
	mov      r0, r4                   ; 0224920C 0400a0e1
	bl       Sub_0225AFB4             ; 02249210 674700eb
	cmp      r0, #0                   ; 02249214 000050e3
	popne    {r4, pc}                 ; 02249218 1080bd18
	bl       Sub_022425A8             ; 0224921C e1e4ffeb
	cmp      r0, #0                   ; 02249220 000050e3
	popeq    {r4, pc}                 ; 02249224 1080bd08
	mov      r0, r4                   ; 02249228 0400a0e1
	bl       Sub_0225B6DC             ; 0224922C 2a4900eb
	mov      r0, r4                   ; 02249230 0400a0e1
	mov      r1, #0x15                ; 02249234 1510a0e3
	bl       GxDispLayersOff          ; 02249238 214a00eb
	mov      r0, r4                   ; 0224923C 0400a0e1
	mov      r1, #1                   ; 02249240 0110a0e3
	bl       Sub_02246884             ; 02249244 8ef5ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02249248 04009fe5
	bl       Thunk_02246874           ; 0224924C 88f5ffeb
	pop      {r4, pc}                 ; 02249250 1080bde8
	; func pointer -> Sub_02249F40
	.word    0x02249F40          ; 02249254


Sub_02249258::
; General logic (not yet identified)
; arm at 0x02249258, 0x48 bytes
; calls: UiYb5Multi_022492A0, Sub_022430C4, UiJtNull_02242AB0, Sub_02242CEC, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02249258 10402de9
	ldr      r0, [pc, #0x34]          ; 0224925C 34009fe5
	mov      r4, #0                   ; 02249260 0040a0e3
	strb     r4, [r0]                 ; 02249264 0040c0e5
	bl       UiYb5Multi_022492A0      ; 02249268 0c0000eb
	mov      r0, #0x13                ; 0224926C 1300a0e3
	bl       Sub_022430C4             ; 02249270 93e7ffeb
	mov      r0, #0x3c                ; 02249274 3c00a0e3
	mov      r2, r4                   ; 02249278 0420a0e1
	sub      r1, r0, #0x3d            ; 0224927C 3d1040e2
	bl       UiJtNull_02242AB0        ; 02249280 0ae6ffeb
	mov      r0, #0x1b                ; 02249284 1b00a0e3
	bl       Sub_02242CEC             ; 02249288 97e6ffeb
	; func pointer
	ldr      r0, [pc, #8]             ; 0224928C 08009fe5
	bl       Thunk_02246874           ; 02249290 77f5ffeb
	pop      {r4, pc}                 ; 02249294 1080bde8
	.word    0x02263FB8          ; 02249298
	; func pointer -> Display_02249320
	.word    0x02249320          ; 0224929C


UiYb5Multi_022492A0::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/yb5Multi.nsc.l"
; arm at 0x022492A0, 0x80 bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022492A0 08402de9
	; string "char/yb5Multi.nsc.l"
	ldr      r0, [pc, #0x64]          ; 022492A4 64009fe5
	; func pointer
	ldr      r1, [pc, #0x64]          ; 022492A8 64109fe5
	bl       UiSub_02242C24           ; 022492AC 5ce6ffeb
	; HW: Engine B display regs
	ldr      r3, [pc, #0x60]          ; 022492B0 60309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x60]          ; 022492B4 60109fe5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 022492B8 b000d3e1
	sub      r2, r3, #0x1000          ; 022492BC 012a43e2
	bic      r0, r0, #3               ; 022492C0 0300c0e3
	orr      r0, r0, #3               ; 022492C4 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 022492C8 b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 022492CC b200d3e1
	bic      r0, r0, #3               ; 022492D0 0300c0e3
	orr      r0, r0, #3               ; 022492D4 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 022492D8 b200c3e1
	ldrh     r0, [r2]                 ; 022492DC b000d2e1
	bic      r0, r0, #3               ; 022492E0 0300c0e3
	orr      r0, r0, #3               ; 022492E4 030080e3
	strh     r0, [r2]                 ; 022492E8 b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 022492EC b000d1e1
	bic      r0, r0, #3               ; 022492F0 0300c0e3
	orr      r0, r0, #3               ; 022492F4 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 022492F8 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 022492FC b200d1e1
	bic      r0, r0, #3               ; 02249300 0300c0e3
	orr      r0, r0, #3               ; 02249304 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 02249308 b200c1e1
	pop      {r3, pc}                 ; 0224930C 0880bde8
	; ptr to string "char/yb5Multi.nsc.l"
	.word    0x02260D8C          ; 02249310
	.word    0x02002900          ; 02249314
	; HW: Engine B display regs
	.word    0x04001008          ; 02249318
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 0224931C


Display_02249320::
; General logic (not yet identified)
; arm at 0x02249320, 0x68 bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02249320 f0412de9
	mov      r7, #1                   ; 02249324 0170a0e3
	mov      r8, #2                   ; 02249328 0280a0e3
	mov      r6, #8                   ; 0224932C 0860a0e3
	mov      r0, r8                   ; 02249330 0800a0e1
	mov      r1, r7                   ; 02249334 0710a0e1
	mov      r2, r7                   ; 02249338 0720a0e1
	mov      r3, r6                   ; 0224933C 0630a0e1
	bl       Display_0225AFD8         ; 02249340 244700eb
	mov      r5, #0                   ; 02249344 0050a0e3
	mov      r4, #0x15                ; 02249348 1540a0e3
	mov      r0, r8                   ; 0224934C 0800a0e1
	mov      r1, r5                   ; 02249350 0510a0e1
	mov      r2, r4                   ; 02249354 0420a0e1
	mov      r3, r6                   ; 02249358 0630a0e1
	bl       Display_0225AFD8         ; 0224935C 1d4700eb
	mov      r0, r7                   ; 02249360 0700a0e1
	mov      r1, r7                   ; 02249364 0710a0e1
	bl       GxDispLayersOn           ; 02249368 c04900eb
	mov      r0, r5                   ; 0224936C 0500a0e1
	mov      r1, r4                   ; 02249370 0410a0e1
	bl       GxDispLayersOn           ; 02249374 bd4900eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02249378 04009fe5
	bl       Thunk_02246874           ; 0224937C 3cf5ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02249380 f081bde8
	; func pointer -> Sub_02249388
	.word    0x02249388          ; 02249384


Sub_02249388::
; General logic (not yet identified)
; arm at 0x02249388, 0x2C bytes
; calls: Sub_0225AFB4, Sub_02242CB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02249388 08402de9
	mov      r0, #0                   ; 0224938C 0000a0e3
	bl       Sub_0225AFB4             ; 02249390 074700eb
	cmp      r0, #0                   ; 02249394 000050e3
	popne    {r3, pc}                 ; 02249398 0880bd18
	mov      r0, #3                   ; 0224939C 0300a0e3
	bl       Sub_02242CB4             ; 022493A0 43e6ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 022493A4 04009fe5
	bl       Thunk_02246874           ; 022493A8 31f5ffeb
	pop      {r3, pc}                 ; 022493AC 0880bde8
	; func pointer -> Sub_022493B4
	.word    0x022493B4          ; 022493B0


Sub_022493B4::
; General logic (not yet identified)
; arm at 0x022493B4, 0x24 bytes
; calls: Sub_02242564, Sub_022425D4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022493B4 08402de9
	bl       Sub_02242564             ; 022493B8 69e4ffeb
	cmn      r0, #2                   ; 022493BC 020070e3
	popeq    {r3, pc}                 ; 022493C0 0880bd08
	bl       Sub_022425D4             ; 022493C4 82e4ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 022493C8 04009fe5
	bl       Thunk_02246874           ; 022493CC 28f5ffeb
	pop      {r3, pc}                 ; 022493D0 0880bde8
	; func pointer -> Sub_022493D8
	.word    0x022493D8          ; 022493D4


Sub_022493D8::
; General logic (not yet identified)
; arm at 0x022493D8, 0x14 bytes
; calls: Sub_022493EC, Thunk_02249428, Sub_0224942C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022493D8 08402de9
	bl       Sub_022493EC             ; 022493DC 020000eb
	bl       Thunk_02249428           ; 022493E0 100000eb
	bl       Sub_0224942C             ; 022493E4 100000eb
	pop      {r3, pc}                 ; 022493E8 0880bde8


Sub_022493EC::
; General logic (not yet identified)
; arm at 0x022493EC, 0x3C bytes
; calls: Sub_0225C258, Sub_02242578
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 022493EC 10402de9
	mov      r4, #1                   ; 022493F0 0140a0e3
	mov      r0, r4                   ; 022493F4 0400a0e1
	bl       Sub_0225C258             ; 022493F8 964b00eb
	cmp      r0, #0                   ; 022493FC 000050e3
	beq      .loc_0224940C            ; 02249400 0100000a
	mov      r0, r4                   ; 02249404 0400a0e1
	bl       Sub_02242578             ; 02249408 5ae4ffeb
.loc_0224940C:
	mov      r0, #2                   ; 0224940C 0200a0e3
	bl       Sub_0225C258             ; 02249410 904b00eb
	cmp      r0, #0                   ; 02249414 000050e3
	popeq    {r4, pc}                 ; 02249418 1080bd08
	mov      r0, #0                   ; 0224941C 0000a0e3
	bl       Sub_02242578             ; 02249420 54e4ffeb
	pop      {r4, pc}                 ; 02249424 1080bde8


Thunk_02249428::
; Thunk/veneer: forwards control to another routine
; arm at 0x02249428, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02249428 1eff2fe1


Sub_0224942C::
; General logic (not yet identified)
; arm at 0x0224942C, 0x50 bytes
; calls: Sub_02242564, Sub_022559E0, Thunk_02246874
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0224942C 08402de9
	bl       Sub_02242564             ; 02249430 4be4ffeb
	cmp      r0, #0                   ; 02249434 000050e3
	beq      .loc_02249448            ; 02249438 0200000a
	cmp      r0, #1                   ; 0224943C 010050e3
	beq      .loc_02249454            ; 02249440 0300000a
	pop      {r3, pc}                 ; 02249444 0880bde8
.loc_02249448:
	mov      r0, #7                   ; 02249448 0700a0e3
	bl       Sub_022559E0             ; 0224944C 633100eb
	b        .loc_02249468            ; 02249450 040000ea
.loc_02249454:
	mov      r0, #6                   ; 02249454 0600a0e3
	bl       Sub_022559E0             ; 02249458 603100eb
	ldr      r0, [pc, #0x10]          ; 0224945C 10009fe5
	mov      r1, #1                   ; 02249460 0110a0e3
	strb     r1, [r0]                 ; 02249464 0010c0e5
.loc_02249468:
	; func pointer
	ldr      r0, [pc, #8]             ; 02249468 08009fe5
	bl       Thunk_02246874           ; 0224946C 00f5ffeb
	pop      {r3, pc}                 ; 02249470 0880bde8
	.word    0x02263FB8          ; 02249474
	; func pointer -> Sub_0224947C
	.word    0x0224947C          ; 02249478


Sub_0224947C::
; General logic (not yet identified)
; arm at 0x0224947C, 0x20 bytes
; calls: Sub_022425EC, Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224947C 08402de9
	bl       Sub_022425EC             ; 02249480 59e4ffeb
	mov      r0, #8                   ; 02249484 0800a0e3
	bl       Sub_0225B1C4             ; 02249488 4d4700eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224948C 04009fe5
	bl       Thunk_02246874           ; 02249490 f7f4ffeb
	pop      {r3, pc}                 ; 02249494 0880bde8
	; func pointer -> Display_0224949C
	.word    0x0224949C          ; 02249498


Display_0224949C::
; General logic (not yet identified)
; arm at 0x0224949C, 0x68 bytes, class: display
; calls: Sub_0225AFB4, Sub_02242534, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0224949C 10402de9
	mov      r4, #1                   ; 022494A0 0140a0e3
	mov      r0, r4                   ; 022494A4 0400a0e1
	bl       Sub_0225AFB4             ; 022494A8 c14600eb
	cmp      r0, #0                   ; 022494AC 000050e3
	popne    {r4, pc}                 ; 022494B0 1080bd18
	bl       Sub_02242534             ; 022494B4 1ee4ffeb
	ldr      r0, [pc, #0x3c]          ; 022494B8 3c009fe5
	ldrb     r0, [r0]                 ; 022494BC 0000d0e5
	cmp      r0, #0                   ; 022494C0 000050e3
	bne      .loc_022494DC            ; 022494C4 0400001a
	mov      r1, r4                   ; 022494C8 0410a0e1
	mov      r2, r4                   ; 022494CC 0420a0e1
	mov      r0, #3                   ; 022494D0 0300a0e3
	mov      r3, #8                   ; 022494D4 0830a0e3
	bl       Display_0225AFD8         ; 022494D8 be4600eb
.loc_022494DC:
	mov      r0, #3                   ; 022494DC 0300a0e3
	mov      r1, #0                   ; 022494E0 0010a0e3
	mov      r2, #0x15                ; 022494E4 1520a0e3
	mov      r3, #8                   ; 022494E8 0830a0e3
	bl       Display_0225AFD8         ; 022494EC b94600eb
	; func pointer
	ldr      r0, [pc, #8]             ; 022494F0 08009fe5
	bl       Thunk_02246874           ; 022494F4 def4ffeb
	pop      {r4, pc}                 ; 022494F8 1080bde8
	.word    0x02263FB8          ; 022494FC
	; func pointer -> Display_02249504
	.word    0x02249504          ; 02249500


Display_02249504::
; General logic (not yet identified)
; arm at 0x02249504, 0xBC bytes, class: display
; calls: Sub_0225AFB4, Sub_022425A8, Sub_0225B6DC, Sub_02242B88, GxDispLayersOff, Sub_02246884, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02249504 10402de9
	mov      r0, #0                   ; 02249508 0000a0e3
	bl       Sub_0225AFB4             ; 0224950C a84600eb
	cmp      r0, #0                   ; 02249510 000050e3
	popne    {r4, pc}                 ; 02249514 1080bd18
	ldr      r0, [pc, #0x94]          ; 02249518 94009fe5
	ldrb     r0, [r0]                 ; 0224951C 0000d0e5
	cmp      r0, #0                   ; 02249520 000050e3
	bne      .loc_02249538            ; 02249524 0300001a
	mov      r0, #1                   ; 02249528 0100a0e3
	bl       Sub_0225AFB4             ; 0224952C a04600eb
	cmp      r0, #0                   ; 02249530 000050e3
	popne    {r4, pc}                 ; 02249534 1080bd18
.loc_02249538:
	bl       Sub_022425A8             ; 02249538 1ae4ffeb
	cmp      r0, #0                   ; 0224953C 000050e3
	popeq    {r4, pc}                 ; 02249540 1080bd08
	mov      r0, #0                   ; 02249544 0000a0e3
	bl       Sub_0225B6DC             ; 02249548 634800eb
	ldr      r0, [pc, #0x60]          ; 0224954C 60009fe5
	ldrb     r0, [r0]                 ; 02249550 0000d0e5
	cmp      r0, #0                   ; 02249554 000050e3
	bne      .loc_0224956C            ; 02249558 0300001a
	bl       Sub_02242B88             ; 0224955C 89e5ffeb
	mov      r0, #1                   ; 02249560 0100a0e3
	mov      r1, r0                   ; 02249564 0010a0e1
	bl       GxDispLayersOff          ; 02249568 554900eb
.loc_0224956C:
	mov      r4, #0                   ; 0224956C 0040a0e3
	mov      r0, r4                   ; 02249570 0400a0e1
	mov      r1, #0x15                ; 02249574 1510a0e3
	bl       GxDispLayersOff          ; 02249578 514900eb
	ldr      r0, [pc, #0x30]          ; 0224957C 30009fe5
	mov      r1, #1                   ; 02249580 0110a0e3
	ldrb     r0, [r0]                 ; 02249584 0000d0e5
	cmp      r0, #0                   ; 02249588 000050e3
	mov      r0, r4                   ; 0224958C 0400a0e1
	bne      .loc_022495A4            ; 02249590 0300001a
	bl       Sub_02246884             ; 02249594 baf4ffeb
	; func pointer
	ldr      r0, [pc, #0x18]          ; 02249598 18009fe5
	bl       Thunk_02246874           ; 0224959C b4f4ffeb
	pop      {r4, pc}                 ; 022495A0 1080bde8
.loc_022495A4:
	bl       Sub_02246884             ; 022495A4 b6f4ffeb
	; func pointer
	ldr      r0, [pc, #0xc]           ; 022495A8 0c009fe5
	bl       Thunk_02246874           ; 022495AC b0f4ffeb
	pop      {r4, pc}                 ; 022495B0 1080bde8
	.word    0x02263FB8          ; 022495B4
	; func pointer -> Sub_02248470
	.word    0x02248470          ; 022495B8
	; func pointer -> Display_02249024
	.word    0x02249024          ; 022495BC


Display_022495C0::
; General logic (not yet identified)
; arm at 0x022495C0, 0x30 bytes, class: display
; calls: UiYb5Multi_022495F0, Sub_02242CEC, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022495C0 08402de9
	ldr      r0, [pc, #0x1c]          ; 022495C4 1c009fe5
	mov      r1, #0                   ; 022495C8 0010a0e3
	strb     r1, [r0]                 ; 022495CC 0010c0e5
	bl       UiYb5Multi_022495F0      ; 022495D0 060000eb
	mov      r0, #0x21                ; 022495D4 2100a0e3
	bl       Sub_02242CEC             ; 022495D8 c3e5ffeb
	; func pointer
	ldr      r0, [pc, #8]             ; 022495DC 08009fe5
	bl       Thunk_02246874           ; 022495E0 a3f4ffeb
	pop      {r3, pc}                 ; 022495E4 0880bde8
	.word    0x02263FBC          ; 022495E8
	; func pointer -> Display_0224965C
	.word    0x0224965C          ; 022495EC


UiYb5Multi_022495F0::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/yb5Multi.nsc.l"
; arm at 0x022495F0, 0x6C bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022495F0 08402de9
	; string "char/yb5Multi.nsc.l"
	ldr      r0, [pc, #0x50]          ; 022495F4 50009fe5
	; func pointer
	ldr      r1, [pc, #0x50]          ; 022495F8 50109fe5
	bl       UiSub_02242C24           ; 022495FC 88e5ffeb
	; HW: Engine B display regs
	ldr      r2, [pc, #0x4c]          ; 02249600 4c209fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x4c]          ; 02249604 4c109fe5
	; HW: Engine B display regs
	ldrh     r0, [r2]                 ; 02249608 b000d2e1
	bic      r0, r0, #3               ; 0224960C 0300c0e3
	orr      r0, r0, #3               ; 02249610 030080e3
	; HW: Engine B display regs
	strh     r0, [r2]                 ; 02249614 b000c2e1
	; HW: Engine B display regs
	ldrh     r0, [r2, #2]             ; 02249618 b200d2e1
	bic      r0, r0, #3               ; 0224961C 0300c0e3
	orr      r0, r0, #3               ; 02249620 030080e3
	; HW: Engine B display regs
	strh     r0, [r2, #2]             ; 02249624 b200c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 02249628 b000d1e1
	bic      r0, r0, #3               ; 0224962C 0300c0e3
	orr      r0, r0, #3               ; 02249630 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 02249634 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 02249638 b200d1e1
	bic      r0, r0, #3               ; 0224963C 0300c0e3
	orr      r0, r0, #3               ; 02249640 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 02249644 b200c1e1
	pop      {r3, pc}                 ; 02249648 0880bde8
	; ptr to string "char/yb5Multi.nsc.l"
	.word    0x02260DA0          ; 0224964C
	.word    0x02002900          ; 02249650
	; HW: Engine B display regs
	.word    0x04001008          ; 02249654
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 02249658


Display_0224965C::
; General logic (not yet identified)
; arm at 0x0224965C, 0x3C bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224965C 38402de9
	mov      r5, #0                   ; 02249660 0050a0e3
	mov      r4, #0x15                ; 02249664 1540a0e3
	mov      r1, r5                   ; 02249668 0510a0e1
	mov      r2, r4                   ; 0224966C 0420a0e1
	mov      r0, #2                   ; 02249670 0200a0e3
	mov      r3, #8                   ; 02249674 0830a0e3
	bl       Display_0225AFD8         ; 02249678 564600eb
	mov      r0, r5                   ; 0224967C 0500a0e1
	mov      r1, r4                   ; 02249680 0410a0e1
	bl       GxDispLayersOn           ; 02249684 f94800eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02249688 04009fe5
	bl       Thunk_02246874           ; 0224968C 78f4ffeb
	pop      {r3, r4, r5, pc}         ; 02249690 3880bde8
	; func pointer -> Sub_02249698
	.word    0x02249698          ; 02249694


Sub_02249698::
; General logic (not yet identified)
; arm at 0x02249698, 0x30 bytes
; calls: Sub_0225AFB4, Sub_02246BEC, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02249698 08402de9
	mov      r0, #0                   ; 0224969C 0000a0e3
	bl       Sub_0225AFB4             ; 022496A0 434600eb
	cmp      r0, #0                   ; 022496A4 000050e3
	popne    {r3, pc}                 ; 022496A8 0880bd18
	bl       Sub_02246BEC             ; 022496AC 4ef5ffeb
	cmp      r0, #0                   ; 022496B0 000050e3
	popeq    {r3, pc}                 ; 022496B4 0880bd08
	; func pointer
	ldr      r0, [pc, #4]             ; 022496B8 04009fe5
	bl       Thunk_02246874           ; 022496BC 6cf4ffeb
	pop      {r3, pc}                 ; 022496C0 0880bde8
	; func pointer -> Sub_022496C8
	.word    0x022496C8          ; 022496C4


Sub_022496C8::
; General logic (not yet identified)
; arm at 0x022496C8, 0x10 bytes
; calls: Sub_0224978C, Thunk_022496D8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022496C8 08402de9
	bl       Sub_0224978C             ; 022496CC 2e0000eb
	bl       Thunk_022496D8           ; 022496D0 000000eb
	pop      {r3, pc}                 ; 022496D4 0880bde8


Thunk_022496D8::
; Thunk/veneer: forwards control to another routine
; arm at 0x022496D8, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 022496D8 1eff2fe1


Display_022496DC::
; General logic (not yet identified)
; arm at 0x022496DC, 0x44 bytes, class: display
; calls: Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022496DC 38402de9
	mov      r5, #3                   ; 022496E0 0350a0e3
	mov      r1, #1                   ; 022496E4 0110a0e3
	mov      r4, #8                   ; 022496E8 0840a0e3
	mov      r0, r5                   ; 022496EC 0500a0e1
	mov      r2, r1                   ; 022496F0 0120a0e1
	mov      r3, r4                   ; 022496F4 0430a0e1
	bl       Display_0225AFD8         ; 022496F8 364600eb
	mov      r0, r5                   ; 022496FC 0500a0e1
	mov      r3, r4                   ; 02249700 0430a0e1
	mov      r1, #0                   ; 02249704 0010a0e3
	mov      r2, #0x15                ; 02249708 1520a0e3
	bl       Display_0225AFD8         ; 0224970C 314600eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02249710 04009fe5
	bl       Thunk_02246874           ; 02249714 56f4ffeb
	pop      {r3, r4, r5, pc}         ; 02249718 3880bde8
	; func pointer -> Sub_02249720
	.word    0x02249720          ; 0224971C


Sub_02249720::
; General logic (not yet identified)
; arm at 0x02249720, 0x6C bytes
; calls: Sub_0225AFB4, Sub_0225B6DC, Sub_02242B88, GxDispLayersOff, Sub_02246884, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02249720 38402de9
	mov      r5, #1                   ; 02249724 0150a0e3
	mov      r0, r5                   ; 02249728 0500a0e1
	bl       Sub_0225AFB4             ; 0224972C 204600eb
	cmp      r0, #0                   ; 02249730 000050e3
	popne    {r3, r4, r5, pc}         ; 02249734 3880bd18
	mov      r4, #0                   ; 02249738 0040a0e3
	mov      r0, r4                   ; 0224973C 0400a0e1
	bl       Sub_0225AFB4             ; 02249740 1b4600eb
	cmp      r0, #0                   ; 02249744 000050e3
	popne    {r3, r4, r5, pc}         ; 02249748 3880bd18
	mov      r0, r4                   ; 0224974C 0400a0e1
	bl       Sub_0225B6DC             ; 02249750 e14700eb
	bl       Sub_02242B88             ; 02249754 0be5ffeb
	mov      r0, r5                   ; 02249758 0500a0e1
	mov      r1, r5                   ; 0224975C 0510a0e1
	bl       GxDispLayersOff          ; 02249760 d74800eb
	mov      r0, r4                   ; 02249764 0400a0e1
	mov      r1, #0x15                ; 02249768 1510a0e3
	bl       GxDispLayersOff          ; 0224976C d44800eb
	mov      r0, r4                   ; 02249770 0400a0e1
	mov      r1, r5                   ; 02249774 0510a0e1
	bl       Sub_02246884             ; 02249778 41f4ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224977C 04009fe5
	bl       Thunk_02246874           ; 02249780 3bf4ffeb
	pop      {r3, r4, r5, pc}         ; 02249784 3880bde8
	; func pointer -> Sub_02248470
	.word    0x02248470          ; 02249788


Sub_0224978C::
; General logic (not yet identified)
; arm at 0x0224978C, 0x34 bytes
; calls: Thunk_02246874
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0224978C 08402de9
	ldr      r1, [pc, #0x20]          ; 02249790 20109fe5
	ldrb     r0, [r1]                 ; 02249794 0000d1e5
	add      r0, r0, #1               ; 02249798 010080e2
	and      r2, r0, #0xff            ; 0224979C ff2000e2
	strb     r0, [r1]                 ; 022497A0 0000c1e5
	cmp      r2, #0x78                ; 022497A4 780052e3
	poplo    {r3, pc}                 ; 022497A8 0880bd38
	; func pointer
	ldr      r0, [pc, #8]             ; 022497AC 08009fe5
	bl       Thunk_02246874           ; 022497B0 2ff4ffeb
	pop      {r3, pc}                 ; 022497B4 0880bde8
	.word    0x02263FBC          ; 022497B8
	; func pointer -> Display_022496DC
	.word    0x022496DC          ; 022497BC


Display_022497C0::
; General logic (not yet identified)
; arm at 0x022497C0, 0x3C bytes, class: display
; calls: UiYb5Multi_022497FC, Sub_02242CEC, UiJtNull_02242AB0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022497C0 08402de9
	bl       UiYb5Multi_022497FC      ; 022497C4 0c0000eb
	mov      r0, #0x20                ; 022497C8 2000a0e3
	bl       Sub_02242CEC             ; 022497CC 46e5ffeb
	mov      r0, #0x3c                ; 022497D0 3c00a0e3
	sub      r1, r0, #0x3d            ; 022497D4 3d1040e2
	mov      r2, #0                   ; 022497D8 0020a0e3
	bl       UiJtNull_02242AB0        ; 022497DC b3e4ffeb
	ldr      r1, [pc, #0xc]           ; 022497E0 0c109fe5
	strb     r0, [r1]                 ; 022497E4 0000c1e5
	; func pointer
	ldr      r0, [pc, #8]             ; 022497E8 08009fe5
	bl       Thunk_02246874           ; 022497EC 20f4ffeb
	pop      {r3, pc}                 ; 022497F0 0880bde8
	.word    0x02263FC0          ; 022497F4
	; func pointer -> Display_0224987C
	.word    0x0224987C          ; 022497F8


UiYb5Multi_022497FC::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/yb5Multi.nsc.l"
; arm at 0x022497FC, 0x80 bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022497FC 08402de9
	; string "char/yb5Multi.nsc.l"
	ldr      r0, [pc, #0x64]          ; 02249800 64009fe5
	; func pointer
	ldr      r1, [pc, #0x64]          ; 02249804 64109fe5
	bl       UiSub_02242C24           ; 02249808 05e5ffeb
	; HW: Engine B display regs
	ldr      r3, [pc, #0x60]          ; 0224980C 60309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x60]          ; 02249810 60109fe5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 02249814 b000d3e1
	sub      r2, r3, #0x1000          ; 02249818 012a43e2
	bic      r0, r0, #3               ; 0224981C 0300c0e3
	orr      r0, r0, #3               ; 02249820 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 02249824 b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 02249828 b200d3e1
	bic      r0, r0, #3               ; 0224982C 0300c0e3
	orr      r0, r0, #3               ; 02249830 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 02249834 b200c3e1
	ldrh     r0, [r2]                 ; 02249838 b000d2e1
	bic      r0, r0, #3               ; 0224983C 0300c0e3
	orr      r0, r0, #3               ; 02249840 030080e3
	strh     r0, [r2]                 ; 02249844 b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 02249848 b000d1e1
	bic      r0, r0, #3               ; 0224984C 0300c0e3
	orr      r0, r0, #3               ; 02249850 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 02249854 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 02249858 b200d1e1
	bic      r0, r0, #3               ; 0224985C 0300c0e3
	orr      r0, r0, #3               ; 02249860 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 02249864 b200c1e1
	pop      {r3, pc}                 ; 02249868 0880bde8
	; ptr to string "char/yb5Multi.nsc.l"
	.word    0x02260DB4          ; 0224986C
	.word    0x02002900          ; 02249870
	; HW: Engine B display regs
	.word    0x04001008          ; 02249874
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 02249878


Display_0224987C::
; General logic (not yet identified)
; arm at 0x0224987C, 0x7C bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0224987C f8402de9
	mov      r7, #2                   ; 02249880 0270a0e3
	mov      r6, #0                   ; 02249884 0060a0e3
	mov      r4, #0x15                ; 02249888 1540a0e3
	mov      r5, #8                   ; 0224988C 0850a0e3
	mov      r0, r7                   ; 02249890 0700a0e1
	mov      r1, r6                   ; 02249894 0610a0e1
	mov      r2, r4                   ; 02249898 0420a0e1
	mov      r3, r5                   ; 0224989C 0530a0e1
	bl       Display_0225AFD8         ; 022498A0 cc4500eb
	mov      r0, r6                   ; 022498A4 0600a0e1
	mov      r1, r4                   ; 022498A8 0410a0e1
	bl       GxDispLayersOn           ; 022498AC 6f4800eb
	ldr      r0, [pc, #0x38]          ; 022498B0 38009fe5
	ldrb     r0, [r0]                 ; 022498B4 0000d0e5
	cmp      r0, #0                   ; 022498B8 000050e3
	beq      .loc_022498E4            ; 022498BC 0800000a
	mov      r4, #1                   ; 022498C0 0140a0e3
	mov      r0, r7                   ; 022498C4 0700a0e1
	mov      r1, r4                   ; 022498C8 0410a0e1
	mov      r2, r4                   ; 022498CC 0420a0e1
	mov      r3, r5                   ; 022498D0 0530a0e1
	bl       Display_0225AFD8         ; 022498D4 bf4500eb
	mov      r0, r4                   ; 022498D8 0400a0e1
	mov      r1, r4                   ; 022498DC 0410a0e1
	bl       GxDispLayersOn           ; 022498E0 624800eb
.loc_022498E4:
	; func pointer
	ldr      r0, [pc, #8]             ; 022498E4 08009fe5
	bl       Thunk_02246874           ; 022498E8 e1f3ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 022498EC f880bde8
	.word    0x02263FC0          ; 022498F0
	; func pointer -> Sub_022498F8
	.word    0x022498F8          ; 022498F4


Sub_022498F8::
; General logic (not yet identified)
; arm at 0x022498F8, 0x3C bytes
; calls: Sub_0225AFB4, Sub_02242CB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022498F8 08402de9
	mov      r0, #1                   ; 022498FC 0100a0e3
	bl       Sub_0225AFB4             ; 02249900 ab4500eb
	cmp      r0, #0                   ; 02249904 000050e3
	popne    {r3, pc}                 ; 02249908 0880bd18
	mov      r0, #0                   ; 0224990C 0000a0e3
	bl       Sub_0225AFB4             ; 02249910 a74500eb
	cmp      r0, #0                   ; 02249914 000050e3
	popne    {r3, pc}                 ; 02249918 0880bd18
	mov      r0, #3                   ; 0224991C 0300a0e3
	bl       Sub_02242CB4             ; 02249920 e3e4ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02249924 04009fe5
	bl       Thunk_02246874           ; 02249928 d1f3ffeb
	pop      {r3, pc}                 ; 0224992C 0880bde8
	; func pointer -> Sub_02249934
	.word    0x02249934          ; 02249930


Sub_02249934::
; General logic (not yet identified)
; arm at 0x02249934, 0x30 bytes
; calls: Sub_02242564, Sub_02246BEC, Sub_022425D4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02249934 08402de9
	bl       Sub_02242564             ; 02249938 09e3ffeb
	cmn      r0, #2                   ; 0224993C 020070e3
	popeq    {r3, pc}                 ; 02249940 0880bd08
	bl       Sub_02246BEC             ; 02249944 a8f4ffeb
	cmp      r0, #0                   ; 02249948 000050e3
	popeq    {r3, pc}                 ; 0224994C 0880bd08
	bl       Sub_022425D4             ; 02249950 1fe3ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 02249954 04009fe5
	bl       Thunk_02246874           ; 02249958 c5f3ffeb
	pop      {r3, pc}                 ; 0224995C 0880bde8
	; func pointer -> Sub_02249964
	.word    0x02249964          ; 02249960


Sub_02249964::
; General logic (not yet identified)
; arm at 0x02249964, 0x14 bytes
; calls: Sub_02249978, Thunk_022499B4, Sub_022499B8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02249964 08402de9
	bl       Sub_02249978             ; 02249968 020000eb
	bl       Thunk_022499B4           ; 0224996C 100000eb
	bl       Sub_022499B8             ; 02249970 100000eb
	pop      {r3, pc}                 ; 02249974 0880bde8


Sub_02249978::
; General logic (not yet identified)
; arm at 0x02249978, 0x3C bytes
; calls: Sub_0225C258, Sub_02242578
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02249978 10402de9
	mov      r4, #1                   ; 0224997C 0140a0e3
	mov      r0, r4                   ; 02249980 0400a0e1
	bl       Sub_0225C258             ; 02249984 334a00eb
	cmp      r0, #0                   ; 02249988 000050e3
	beq      .loc_02249998            ; 0224998C 0100000a
	mov      r0, r4                   ; 02249990 0400a0e1
	bl       Sub_02242578             ; 02249994 f7e2ffeb
.loc_02249998:
	mov      r0, #2                   ; 02249998 0200a0e3
	bl       Sub_0225C258             ; 0224999C 2d4a00eb
	cmp      r0, #0                   ; 022499A0 000050e3
	popeq    {r4, pc}                 ; 022499A4 1080bd08
	mov      r0, #0                   ; 022499A8 0000a0e3
	bl       Sub_02242578             ; 022499AC f1e2ffeb
	pop      {r4, pc}                 ; 022499B0 1080bde8


Thunk_022499B4::
; Thunk/veneer: forwards control to another routine
; arm at 0x022499B4, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 022499B4 1eff2fe1


Sub_022499B8::
; General logic (not yet identified)
; arm at 0x022499B8, 0x50 bytes
; calls: Sub_02242564, Sub_022559E0, Thunk_02246874
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022499B8 08402de9
	bl       Sub_02242564             ; 022499BC e8e2ffeb
	cmp      r0, #0                   ; 022499C0 000050e3
	beq      .loc_022499E0            ; 022499C4 0500000a
	cmp      r0, #1                   ; 022499C8 010050e3
	popne    {r3, pc}                 ; 022499CC 0880bd18
	ldr      r1, [pc, #0x28]          ; 022499D0 28109fe5
	mov      r2, #1                   ; 022499D4 0120a0e3
	mov      r0, #6                   ; 022499D8 0600a0e3
	b        .loc_022499EC            ; 022499DC 020000ea
.loc_022499E0:
	ldr      r1, [pc, #0x18]          ; 022499E0 18109fe5
	mov      r2, #0                   ; 022499E4 0020a0e3
	mov      r0, #7                   ; 022499E8 0700a0e3
.loc_022499EC:
	strb     r2, [r1, #1]             ; 022499EC 0120c1e5
	bl       Sub_022559E0             ; 022499F0 fa2f00eb
	; func pointer
	ldr      r0, [pc, #8]             ; 022499F4 08009fe5
	bl       Thunk_02246874           ; 022499F8 9df3ffeb
	pop      {r3, pc}                 ; 022499FC 0880bde8
	.word    0x02263FC0          ; 02249A00
	; func pointer -> Sub_02249A08
	.word    0x02249A08          ; 02249A04


Sub_02249A08::
; General logic (not yet identified)
; arm at 0x02249A08, 0x20 bytes
; calls: Sub_022425EC, Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02249A08 08402de9
	bl       Sub_022425EC             ; 02249A0C f6e2ffeb
	mov      r0, #8                   ; 02249A10 0800a0e3
	bl       Sub_0225B1C4             ; 02249A14 ea4500eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02249A18 04009fe5
	bl       Thunk_02246874           ; 02249A1C 94f3ffeb
	pop      {r3, pc}                 ; 02249A20 0880bde8
	; func pointer -> Display_02249A28
	.word    0x02249A28          ; 02249A24


Display_02249A28::
; General logic (not yet identified)
; arm at 0x02249A28, 0x68 bytes, class: display
; calls: Sub_0225AFB4, Sub_02242534, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02249A28 10402de9
	mov      r4, #1                   ; 02249A2C 0140a0e3
	mov      r0, r4                   ; 02249A30 0400a0e1
	bl       Sub_0225AFB4             ; 02249A34 5e4500eb
	cmp      r0, #0                   ; 02249A38 000050e3
	popne    {r4, pc}                 ; 02249A3C 1080bd18
	bl       Sub_02242534             ; 02249A40 bbe2ffeb
	ldr      r0, [pc, #0x3c]          ; 02249A44 3c009fe5
	ldrb     r0, [r0, #1]             ; 02249A48 0100d0e5
	cmp      r0, #0                   ; 02249A4C 000050e3
	bne      .loc_02249A68            ; 02249A50 0400001a
	mov      r1, r4                   ; 02249A54 0410a0e1
	mov      r2, r4                   ; 02249A58 0420a0e1
	mov      r0, #3                   ; 02249A5C 0300a0e3
	mov      r3, #8                   ; 02249A60 0830a0e3
	bl       Display_0225AFD8         ; 02249A64 5b4500eb
.loc_02249A68:
	mov      r0, #3                   ; 02249A68 0300a0e3
	mov      r1, #0                   ; 02249A6C 0010a0e3
	mov      r2, #0x15                ; 02249A70 1520a0e3
	mov      r3, #8                   ; 02249A74 0830a0e3
	bl       Display_0225AFD8         ; 02249A78 564500eb
	; func pointer
	ldr      r0, [pc, #8]             ; 02249A7C 08009fe5
	bl       Thunk_02246874           ; 02249A80 7bf3ffeb
	pop      {r4, pc}                 ; 02249A84 1080bde8
	.word    0x02263FC0          ; 02249A88
	; func pointer -> Sub_02249A90
	.word    0x02249A90          ; 02249A8C


Sub_02249A90::
; General logic (not yet identified)
; arm at 0x02249A90, 0xB4 bytes
; calls: Sub_0225AFB4, Sub_022425A8, Sub_0225B6DC, Sub_02242B88, GxDispLayersOff, Sub_02246884, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02249A90 38402de9
	mov      r5, #1                   ; 02249A94 0150a0e3
	mov      r0, r5                   ; 02249A98 0500a0e1
	bl       Sub_0225AFB4             ; 02249A9C 444500eb
	cmp      r0, #0                   ; 02249AA0 000050e3
	popne    {r3, r4, r5, pc}         ; 02249AA4 3880bd18
	mov      r4, #0                   ; 02249AA8 0040a0e3
	mov      r0, r4                   ; 02249AAC 0400a0e1
	bl       Sub_0225AFB4             ; 02249AB0 3f4500eb
	cmp      r0, #0                   ; 02249AB4 000050e3
	popne    {r3, r4, r5, pc}         ; 02249AB8 3880bd18
	bl       Sub_022425A8             ; 02249ABC b9e2ffeb
	cmp      r0, #0                   ; 02249AC0 000050e3
	popeq    {r3, r4, r5, pc}         ; 02249AC4 3880bd08
	mov      r0, r4                   ; 02249AC8 0400a0e1
	bl       Sub_0225B6DC             ; 02249ACC 024700eb
	ldr      r0, [pc, #0x60]          ; 02249AD0 60009fe5
	ldrb     r0, [r0, #1]             ; 02249AD4 0100d0e5
	cmp      r0, #0                   ; 02249AD8 000050e3
	bne      .loc_02249AF0            ; 02249ADC 0300001a
	bl       Sub_02242B88             ; 02249AE0 28e4ffeb
	mov      r0, r5                   ; 02249AE4 0500a0e1
	mov      r1, r5                   ; 02249AE8 0510a0e1
	bl       GxDispLayersOff          ; 02249AEC f44700eb
.loc_02249AF0:
	mov      r4, #0                   ; 02249AF0 0040a0e3
	mov      r0, r4                   ; 02249AF4 0400a0e1
	mov      r1, #0x15                ; 02249AF8 1510a0e3
	bl       GxDispLayersOff          ; 02249AFC f04700eb
	ldr      r0, [pc, #0x30]          ; 02249B00 30009fe5
	mov      r1, #1                   ; 02249B04 0110a0e3
	ldrb     r0, [r0, #1]             ; 02249B08 0100d0e5
	cmp      r0, #0                   ; 02249B0C 000050e3
	mov      r0, r4                   ; 02249B10 0400a0e1
	bne      .loc_02249B28            ; 02249B14 0300001a
	bl       Sub_02246884             ; 02249B18 59f3ffeb
	; func pointer
	ldr      r0, [pc, #0x18]          ; 02249B1C 18009fe5
	bl       Thunk_02246874           ; 02249B20 53f3ffeb
	pop      {r3, r4, r5, pc}         ; 02249B24 3880bde8
.loc_02249B28:
	bl       Sub_02246884             ; 02249B28 55f3ffeb
	; func pointer
	ldr      r0, [pc, #0xc]           ; 02249B2C 0c009fe5
	bl       Thunk_02246874           ; 02249B30 4ff3ffeb
	pop      {r3, r4, r5, pc}         ; 02249B34 3880bde8
	.word    0x02263FC0          ; 02249B38
	; func pointer -> Sub_02248470
	.word    0x02248470          ; 02249B3C
	; func pointer -> Sub_02249F40
	.word    0x02249F40          ; 02249B40


Sub_02249B44::
; General logic (not yet identified)
; arm at 0x02249B44, 0xD0 bytes
; calls: Sub_02246C2C, Display_0225B48C, UiJb5Move_02249C14, Sub_0225B890, Sub_0225B9F8, Sub_02246C08, Display_02256C3C, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02249B44 f8402de9
	sub      sp, sp, #0x28            ; 02249B48 28d04de2
	bl       Sub_02246C2C             ; 02249B4C 36f4ffeb
	mov      r5, #0                   ; 02249B50 0050a0e3
	mov      r7, r0                   ; 02249B54 0070a0e1
	mov      r0, r5                   ; 02249B58 0500a0e1
	mov      r1, r5                   ; 02249B5C 0510a0e1
	bl       Display_0225B48C         ; 02249B60 494600eb
	ldr      r1, [pc, #0x9c]          ; 02249B64 9c109fe5
	mov      r4, r0                   ; 02249B68 0040a0e1
	strb     r5, [r1, #1]             ; 02249B6C 0150c1e5
	strb     r5, [r1]                 ; 02249B70 0050c1e5
	bl       UiJb5Move_02249C14       ; 02249B74 260000eb
	add      r6, sp, #0x10            ; 02249B78 10608de2
	mov      r0, r5                   ; 02249B7C 0500a0e1
	mov      r2, #0x16                ; 02249B80 1620a0e3
	mov      r1, r6                   ; 02249B84 0610a0e1
	bl       Memset_02007E90          ; 02249B88 c0f8f6eb
	ldrb     r2, [r7, #1]             ; 02249B8C 0120d7e5
	add      r0, r7, #2               ; 02249B90 020087e2
	mov      r1, r6                   ; 02249B94 0610a0e1
	lsl      r2, r2, #1               ; 02249B98 8220a0e1
	bl       Memcpy_02007EA8          ; 02249B9C c1f8f6eb
	mov      r0, #0x1c                ; 02249BA0 1c00a0e3
	str      r0, [sp]                 ; 02249BA4 00008de5
	mov      r0, #2                   ; 02249BA8 0200a0e3
	str      r0, [sp, #4]             ; 02249BAC 04008de5
	mov      r0, #0x480               ; 02249BB0 120da0e3
	str      r0, [sp, #8]             ; 02249BB4 08008de5
	mov      r0, r4                   ; 02249BB8 0400a0e1
	mov      r1, #8                   ; 02249BBC 0810a0e3
	mov      r2, #0x35                ; 02249BC0 3520a0e3
	mov      r3, #0xf0                ; 02249BC4 f030a0e3
	str      r6, [sp, #0xc]           ; 02249BC8 0c608de5
	bl       Sub_0225B890             ; 02249BCC 2f4700eb
	mov      r0, r4                   ; 02249BD0 0400a0e1
	bl       Sub_0225B9F8             ; 02249BD4 874700eb
	; func pointer
	ldr      r0, [pc, #0x2c]          ; 02249BD8 2c009fe5
	bl       Sub_02246C08             ; 02249BDC 09f4ffeb
	mov      r1, #4                   ; 02249BE0 0410a0e3
	mov      r2, r5                   ; 02249BE4 0520a0e1
	mov      r0, #0x1d                ; 02249BE8 1d00a0e3
	sub      r3, r1, #5               ; 02249BEC 053041e2
	str      r5, [sp]                 ; 02249BF0 00508de5
	bl       Display_02256C3C         ; 02249BF4 103400eb
	; func pointer
	ldr      r0, [pc, #0x10]          ; 02249BF8 10009fe5
	bl       Thunk_02246874           ; 02249BFC 1cf3ffeb
	add      sp, sp, #0x28            ; 02249C00 28d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02249C04 f880bde8
	.word    0x02263FC4          ; 02249C08
	; func pointer -> Sub_02249F0C
	.word    0x02249F0C          ; 02249C0C
	; func pointer -> Display_02249C94
	.word    0x02249C94          ; 02249C10


UiJb5Move_02249C14::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/jb5Move.nsc.l"
; arm at 0x02249C14, 0x80 bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02249C14 08402de9
	; string "char/jb5Move.nsc.l"
	ldr      r0, [pc, #0x64]          ; 02249C18 64009fe5
	; func pointer
	ldr      r1, [pc, #0x64]          ; 02249C1C 64109fe5
	bl       UiSub_02242C24           ; 02249C20 ffe3ffeb
	; HW: Engine B display regs
	ldr      r3, [pc, #0x60]          ; 02249C24 60309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x60]          ; 02249C28 60109fe5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 02249C2C b000d3e1
	sub      r2, r3, #0x1000          ; 02249C30 012a43e2
	bic      r0, r0, #3               ; 02249C34 0300c0e3
	orr      r0, r0, #3               ; 02249C38 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 02249C3C b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 02249C40 b200d3e1
	bic      r0, r0, #3               ; 02249C44 0300c0e3
	orr      r0, r0, #3               ; 02249C48 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 02249C4C b200c3e1
	ldrh     r0, [r2]                 ; 02249C50 b000d2e1
	bic      r0, r0, #3               ; 02249C54 0300c0e3
	orr      r0, r0, #3               ; 02249C58 030080e3
	strh     r0, [r2]                 ; 02249C5C b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 02249C60 b000d1e1
	bic      r0, r0, #3               ; 02249C64 0300c0e3
	orr      r0, r0, #3               ; 02249C68 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 02249C6C b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 02249C70 b200d1e1
	bic      r0, r0, #3               ; 02249C74 0300c0e3
	orr      r0, r0, #3               ; 02249C78 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 02249C7C b200c1e1
	pop      {r3, pc}                 ; 02249C80 0880bde8
	; ptr to string "char/jb5Move.nsc.l"
	.word    0x02260DC8          ; 02249C84
	.word    0x02002900          ; 02249C88
	; HW: Engine B display regs
	.word    0x04001008          ; 02249C8C
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 02249C90


Display_02249C94::
; General logic (not yet identified)
; arm at 0x02249C94, 0x3C bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02249C94 38402de9
	mov      r5, #0                   ; 02249C98 0050a0e3
	mov      r4, #0x15                ; 02249C9C 1540a0e3
	mov      r1, r5                   ; 02249CA0 0510a0e1
	mov      r2, r4                   ; 02249CA4 0420a0e1
	mov      r0, #2                   ; 02249CA8 0200a0e3
	mov      r3, #8                   ; 02249CAC 0830a0e3
	bl       Display_0225AFD8         ; 02249CB0 c84400eb
	mov      r0, r5                   ; 02249CB4 0500a0e1
	mov      r1, r4                   ; 02249CB8 0410a0e1
	bl       GxDispLayersOn           ; 02249CBC 6b4700eb
	; func pointer
	ldr      r0, [pc, #4]             ; 02249CC0 04009fe5
	bl       Thunk_02246874           ; 02249CC4 eaf2ffeb
	pop      {r3, r4, r5, pc}         ; 02249CC8 3880bde8
	; func pointer -> Sub_02249CD0
	.word    0x02249CD0          ; 02249CCC


Sub_02249CD0::
; General logic (not yet identified)
; arm at 0x02249CD0, 0x24 bytes
; calls: Sub_0225AFB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02249CD0 08402de9
	mov      r0, #0                   ; 02249CD4 0000a0e3
	bl       Sub_0225AFB4             ; 02249CD8 b54400eb
	cmp      r0, #0                   ; 02249CDC 000050e3
	popne    {r3, pc}                 ; 02249CE0 0880bd18
	; func pointer
	ldr      r0, [pc, #4]             ; 02249CE4 04009fe5
	bl       Thunk_02246874           ; 02249CE8 e1f2ffeb
	pop      {r3, pc}                 ; 02249CEC 0880bde8
	; func pointer -> Sub_02249CF4
	.word    0x02249CF4          ; 02249CF0


Sub_02249CF4::
; General logic (not yet identified)
; arm at 0x02249CF4, 0x20 bytes
; calls: Sub_02256F9C, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02249CF4 08402de9
	bl       Sub_02256F9C             ; 02249CF8 a73400eb
	cmn      r0, #2                   ; 02249CFC 020070e3
	popeq    {r3, pc}                 ; 02249D00 0880bd08
	; func pointer
	ldr      r0, [pc, #4]             ; 02249D04 04009fe5
	bl       Thunk_02246874           ; 02249D08 d9f2ffeb
	pop      {r3, pc}                 ; 02249D0C 0880bde8
	; func pointer -> Sub_02249D14
	.word    0x02249D14          ; 02249D10


Sub_02249D14::
; General logic (not yet identified)
; arm at 0x02249D14, 0x68 bytes
; calls: Thunk_02249D7C, Thunk_02249D80, Sub_02256F9C, Sub_022559E0, Sub_02246C08, Sub_02256F58, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02249D14 08402de9
	bl       Thunk_02249D7C           ; 02249D18 170000eb
	bl       Thunk_02249D80           ; 02249D1C 170000eb
	bl       Sub_02256F9C             ; 02249D20 9d3400eb
	cmp      r0, #0                   ; 02249D24 000050e3
	beq      .loc_02249D38            ; 02249D28 0200000a
	cmp      r0, #1                   ; 02249D2C 010050e3
	beq      .loc_02249D48            ; 02249D30 0400000a
	pop      {r3, pc}                 ; 02249D34 0880bde8
.loc_02249D38:
	ldr      r1, [pc, #0x34]          ; 02249D38 34109fe5
	mov      r2, #0                   ; 02249D3C 0020a0e3
	mov      r0, #7                   ; 02249D40 0700a0e3
	b        .loc_02249D54            ; 02249D44 020000ea
.loc_02249D48:
	ldr      r1, [pc, #0x24]          ; 02249D48 24109fe5
	mov      r2, #1                   ; 02249D4C 0120a0e3
	mov      r0, #0xe                 ; 02249D50 0e00a0e3
.loc_02249D54:
	strb     r2, [r1, #1]             ; 02249D54 0120c1e5
	bl       Sub_022559E0             ; 02249D58 202f00eb
	mov      r0, #0                   ; 02249D5C 0000a0e3
	bl       Sub_02246C08             ; 02249D60 a8f3ffeb
	bl       Sub_02256F58             ; 02249D64 7b3400eb
	; func pointer
	ldr      r0, [pc, #8]             ; 02249D68 08009fe5
	bl       Thunk_02246874           ; 02249D6C c0f2ffeb
	pop      {r3, pc}                 ; 02249D70 0880bde8
	.word    0x02263FC4          ; 02249D74
	; func pointer -> Display_02249D84
	.word    0x02249D84          ; 02249D78


Thunk_02249D7C::
; Thunk/veneer: forwards control to another routine
; arm at 0x02249D7C, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02249D7C 1eff2fe1


Thunk_02249D80::
; Thunk/veneer: forwards control to another routine
; arm at 0x02249D80, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02249D80 1eff2fe1


Display_02249D84::
; General logic (not yet identified)
; arm at 0x02249D84, 0x5C bytes, class: display
; calls: Sub_02256FB0, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02249D84 08402de9
	bl       Sub_02256FB0             ; 02249D88 883400eb
	cmp      r0, #0                   ; 02249D8C 000050e3
	popne    {r3, pc}                 ; 02249D90 0880bd18
	ldr      r0, [pc, #0x3c]          ; 02249D94 3c009fe5
	ldrb     r0, [r0, #1]             ; 02249D98 0100d0e5
	cmp      r0, #0                   ; 02249D9C 000050e3
	bne      .loc_02249DB8            ; 02249DA0 0400001a
	mov      r1, #1                   ; 02249DA4 0110a0e3
	mov      r2, r1                   ; 02249DA8 0120a0e1
	mov      r0, #3                   ; 02249DAC 0300a0e3
	mov      r3, #8                   ; 02249DB0 0830a0e3
	bl       Display_0225AFD8         ; 02249DB4 874400eb
.loc_02249DB8:
	mov      r0, #3                   ; 02249DB8 0300a0e3
	mov      r1, #0                   ; 02249DBC 0010a0e3
	mov      r2, #0x15                ; 02249DC0 1520a0e3
	mov      r3, #8                   ; 02249DC4 0830a0e3
	bl       Display_0225AFD8         ; 02249DC8 824400eb
	; func pointer
	ldr      r0, [pc, #8]             ; 02249DCC 08009fe5
	bl       Thunk_02246874           ; 02249DD0 a7f2ffeb
	pop      {r3, pc}                 ; 02249DD4 0880bde8
	.word    0x02263FC4          ; 02249DD8
	; func pointer -> Sub_02249DE0
	.word    0x02249DE0          ; 02249DDC


Sub_02249DE0::
; General logic (not yet identified)
; arm at 0x02249DE0, 0x5C bytes
; calls: Sub_0225AFB4, Thunk_02246C20, Sub_02246B90, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02249DE0 08402de9
	mov      r0, #1                   ; 02249DE4 0100a0e3
	bl       Sub_0225AFB4             ; 02249DE8 714400eb
	cmp      r0, #0                   ; 02249DEC 000050e3
	popne    {r3, pc}                 ; 02249DF0 0880bd18
	mov      r0, #0                   ; 02249DF4 0000a0e3
	bl       Sub_0225AFB4             ; 02249DF8 6d4400eb
	cmp      r0, #0                   ; 02249DFC 000050e3
	popne    {r3, pc}                 ; 02249E00 0880bd18
	ldr      r0, [pc, #0x28]          ; 02249E04 28009fe5
	ldrb     r1, [r0]                 ; 02249E08 0010d0e5
	cmp      r1, #0                   ; 02249E0C 000051e3
	ldrbeq   r0, [r0, #1]             ; 02249E10 0100d005
	cmpeq    r0, #1                   ; 02249E14 01005003
	bne      .loc_02249E24            ; 02249E18 0100001a
	bl       Thunk_02246C20           ; 02249E1C 7ff3ffeb
	b        .loc_02249E28            ; 02249E20 000000ea
.loc_02249E24:
	bl       Sub_02246B90             ; 02249E24 59f3ffeb
.loc_02249E28:
	; func pointer
	ldr      r0, [pc, #8]             ; 02249E28 08009fe5
	bl       Thunk_02246874           ; 02249E2C 90f2ffeb
	pop      {r3, pc}                 ; 02249E30 0880bde8
	.word    0x02263FC4          ; 02249E34
	; func pointer -> Sub_02249E3C
	.word    0x02249E3C          ; 02249E38


Sub_02249E3C::
; General logic (not yet identified)
; arm at 0x02249E3C, 0xD0 bytes
; calls: Sub_02246BEC, Sub_0225B6DC, GxDispLayersOff, Sub_02242B88, Sub_02246884, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02249E3C 10402de9
	ldr      r0, [pc, #0xb4]          ; 02249E40 b4009fe5
	ldrb     r1, [r0]                 ; 02249E44 0010d0e5
	cmp      r1, #0                   ; 02249E48 000051e3
	bne      .loc_02249E5C            ; 02249E4C 0200001a
	ldrb     r0, [r0, #1]             ; 02249E50 0100d0e5
	cmp      r0, #0                   ; 02249E54 000050e3
	bne      .loc_02249E68            ; 02249E58 0200001a
.loc_02249E5C:
	bl       Sub_02246BEC             ; 02249E5C 62f3ffeb
	cmp      r0, #0                   ; 02249E60 000050e3
	popeq    {r4, pc}                 ; 02249E64 1080bd08
.loc_02249E68:
	mov      r4, #0                   ; 02249E68 0040a0e3
	mov      r0, r4                   ; 02249E6C 0400a0e1
	bl       Sub_0225B6DC             ; 02249E70 194600eb
	mov      r0, r4                   ; 02249E74 0400a0e1
	mov      r1, #0x15                ; 02249E78 1510a0e3
	bl       GxDispLayersOff          ; 02249E7C 104700eb
	ldr      r0, [pc, #0x74]          ; 02249E80 74009fe5
	ldrb     r0, [r0, #1]             ; 02249E84 0100d0e5
	cmp      r0, #0                   ; 02249E88 000050e3
	bne      .loc_02249EA0            ; 02249E8C 0300001a
	bl       Sub_02242B88             ; 02249E90 3ce3ffeb
	mov      r0, #1                   ; 02249E94 0100a0e3
	mov      r1, r0                   ; 02249E98 0010a0e1
	bl       GxDispLayersOff          ; 02249E9C 084700eb
.loc_02249EA0:
	mov      r4, #1                   ; 02249EA0 0140a0e3
	mov      r1, r4                   ; 02249EA4 0410a0e1
	mov      r0, #0                   ; 02249EA8 0000a0e3
	bl       Sub_02246884             ; 02249EAC 74f2ffeb
	ldr      r0, [pc, #0x44]          ; 02249EB0 44009fe5
	ldrb     r1, [r0]                 ; 02249EB4 0010d0e5
	cmp      r1, #0                   ; 02249EB8 000051e3
	beq      .loc_02249ECC            ; 02249EBC 0200000a
	; func pointer
	ldr      r0, [pc, #0x38]          ; 02249EC0 38009fe5
	bl       Thunk_02246874           ; 02249EC4 6af2ffeb
	pop      {r4, pc}                 ; 02249EC8 1080bde8
.loc_02249ECC:
	ldrb     r0, [r0, #1]             ; 02249ECC 0100d0e5
	cmp      r0, #0                   ; 02249ED0 000050e3
	bne      .loc_02249EF0            ; 02249ED4 0500001a
	mov      r0, r4                   ; 02249ED8 0400a0e1
	mov      r1, r4                   ; 02249EDC 0410a0e1
	bl       GxDispLayersOff          ; 02249EE0 f74600eb
	; func pointer
	ldr      r0, [pc, #0x18]          ; 02249EE4 18009fe5
	bl       Thunk_02246874           ; 02249EE8 61f2ffeb
	pop      {r4, pc}                 ; 02249EEC 1080bde8
.loc_02249EF0:
	; func pointer
	ldr      r0, [pc, #0x10]          ; 02249EF0 10009fe5
	bl       Thunk_02246874           ; 02249EF4 5ef2ffeb
	pop      {r4, pc}                 ; 02249EF8 1080bde8
	.word    0x02263FC4          ; 02249EFC
	; func pointer -> Display_022497C0
	.word    0x022497C0          ; 02249F00
	; func pointer -> Sub_02248470
	.word    0x02248470          ; 02249F04
	; func pointer -> Sub_02248B90
	.word    0x02248B90          ; 02249F08


Sub_02249F0C::
; Leaf function (calls nothing)
; arm at 0x02249F0C, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02249F0C 08009fe5
	mov      r1, #1                   ; 02249F10 0110a0e3
	strb     r1, [r0]                 ; 02249F14 0010c0e5
	bx       lr                       ; 02249F18 1eff2fe1
	.word    0x02263FC4          ; 02249F1C


Sub_02249F20::
; Leaf function (calls nothing)
; arm at 0x02249F20, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 02249F20 14009fe5
	ldrh     r0, [r0]                 ; 02249F24 b000d0e1
	and      r0, r0, #0x8000          ; 02249F28 020900e2
	asrs     r0, r0, #0xf             ; 02249F2C c007b0e1
	movne    r0, #1                   ; 02249F30 0100a013
	moveq    r0, #0                   ; 02249F34 0000a003
	bx       lr                       ; 02249F38 1eff2fe1
	.word    0x02FFFFA8          ; 02249F3C


Sub_02249F40::
; General logic (not yet identified)
; arm at 0x02249F40, 0x4C bytes
; calls: Sub_02246AA8, UiYb5Multi_02249F8C, Sub_02242CEC, Sub_02242270, Sub_022559E0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02249F40 10402de9
	; func pointer
	ldr      r0, [pc, #0x34]          ; 02249F44 34009fe5
	bl       Sub_02246AA8             ; 02249F48 d6f2ffeb
	ldr      r0, [pc, #0x30]          ; 02249F4C 30009fe5
	mov      r4, #0                   ; 02249F50 0040a0e3
	strb     r4, [r0]                 ; 02249F54 0040c0e5
	bl       UiYb5Multi_02249F8C      ; 02249F58 0b0000eb
	mov      r0, #0x1c                ; 02249F5C 1c00a0e3
	bl       Sub_02242CEC             ; 02249F60 61e3ffeb
	mov      r0, r4                   ; 02249F64 0400a0e1
	bl       Sub_02242270             ; 02249F68 c0e0ffeb
	mov      r0, #0xb                 ; 02249F6C 0b00a0e3
	bl       Sub_022559E0             ; 02249F70 9a2e00eb
	; func pointer
	ldr      r0, [pc, #0xc]           ; 02249F74 0c009fe5
	bl       Thunk_02246874           ; 02249F78 3df2ffeb
	pop      {r4, pc}                 ; 02249F7C 1080bde8
	; func pointer -> Sub_0224A2C4
	.word    0x0224A2C4          ; 02249F80
	.word    0x02263FC8          ; 02249F84
	; func pointer -> Display_0224A00C
	.word    0x0224A00C          ; 02249F88


UiYb5Multi_02249F8C::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/yb5Multi.nsc.l"
; arm at 0x02249F8C, 0x80 bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02249F8C 08402de9
	; string "char/yb5Multi.nsc.l"
	ldr      r0, [pc, #0x64]          ; 02249F90 64009fe5
	; func pointer
	ldr      r1, [pc, #0x64]          ; 02249F94 64109fe5
	bl       UiSub_02242C24           ; 02249F98 21e3ffeb
	; HW: Engine B display regs
	ldr      r3, [pc, #0x60]          ; 02249F9C 60309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x60]          ; 02249FA0 60109fe5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 02249FA4 b000d3e1
	sub      r2, r3, #0x1000          ; 02249FA8 012a43e2
	bic      r0, r0, #3               ; 02249FAC 0300c0e3
	orr      r0, r0, #3               ; 02249FB0 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 02249FB4 b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 02249FB8 b200d3e1
	bic      r0, r0, #3               ; 02249FBC 0300c0e3
	orr      r0, r0, #3               ; 02249FC0 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 02249FC4 b200c3e1
	ldrh     r0, [r2]                 ; 02249FC8 b000d2e1
	bic      r0, r0, #3               ; 02249FCC 0300c0e3
	orr      r0, r0, #3               ; 02249FD0 030080e3
	strh     r0, [r2]                 ; 02249FD4 b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 02249FD8 b000d1e1
	bic      r0, r0, #3               ; 02249FDC 0300c0e3
	orr      r0, r0, #3               ; 02249FE0 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 02249FE4 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 02249FE8 b200d1e1
	bic      r0, r0, #3               ; 02249FEC 0300c0e3
	orr      r0, r0, #3               ; 02249FF0 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 02249FF4 b200c1e1
	pop      {r3, pc}                 ; 02249FF8 0880bde8
	; ptr to string "char/yb5Multi.nsc.l"
	.word    0x02260DDC          ; 02249FFC
	.word    0x02002900          ; 0224A000
	; HW: Engine B display regs
	.word    0x04001008          ; 0224A004
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 0224A008


Display_0224A00C::
; General logic (not yet identified)
; arm at 0x0224A00C, 0x3C bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224A00C 38402de9
	mov      r5, #0                   ; 0224A010 0050a0e3
	mov      r4, #0x15                ; 0224A014 1540a0e3
	mov      r1, r5                   ; 0224A018 0510a0e1
	mov      r2, r4                   ; 0224A01C 0420a0e1
	mov      r0, #2                   ; 0224A020 0200a0e3
	mov      r3, #8                   ; 0224A024 0830a0e3
	bl       Display_0225AFD8         ; 0224A028 ea4300eb
	mov      r0, r5                   ; 0224A02C 0500a0e1
	mov      r1, r4                   ; 0224A030 0410a0e1
	bl       GxDispLayersOn           ; 0224A034 8d4600eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224A038 04009fe5
	bl       Thunk_02246874           ; 0224A03C 0cf2ffeb
	pop      {r3, r4, r5, pc}         ; 0224A040 3880bde8
	; func pointer -> Sub_0224A048
	.word    0x0224A048          ; 0224A044


Sub_0224A048::
; General logic (not yet identified)
; arm at 0x0224A048, 0x2C bytes
; calls: Sub_0225AFB4, Sub_02242CB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224A048 08402de9
	mov      r0, #0                   ; 0224A04C 0000a0e3
	bl       Sub_0225AFB4             ; 0224A050 d74300eb
	cmp      r0, #0                   ; 0224A054 000050e3
	popne    {r3, pc}                 ; 0224A058 0880bd18
	mov      r0, #1                   ; 0224A05C 0100a0e3
	bl       Sub_02242CB4             ; 0224A060 13e3ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224A064 04009fe5
	bl       Thunk_02246874           ; 0224A068 01f2ffeb
	pop      {r3, pc}                 ; 0224A06C 0880bde8
	; func pointer -> Sub_0224A074
	.word    0x0224A074          ; 0224A070


Sub_0224A074::
; General logic (not yet identified)
; arm at 0x0224A074, 0x20 bytes
; calls: Sub_02242564, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224A074 08402de9
	bl       Sub_02242564             ; 0224A078 39e1ffeb
	cmn      r0, #2                   ; 0224A07C 020070e3
	popeq    {r3, pc}                 ; 0224A080 0880bd08
	; func pointer
	ldr      r0, [pc, #4]             ; 0224A084 04009fe5
	bl       Thunk_02246874           ; 0224A088 f9f1ffeb
	pop      {r3, pc}                 ; 0224A08C 0880bde8
	; func pointer -> Sub_0224A094
	.word    0x0224A094          ; 0224A090


Sub_0224A094::
; General logic (not yet identified)
; arm at 0x0224A094, 0x14 bytes
; calls: Sub_0224A0A8, Thunk_0224A0E0, Sub_0224A0E4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224A094 08402de9
	bl       Sub_0224A0A8             ; 0224A098 020000eb
	bl       Thunk_0224A0E0           ; 0224A09C 0f0000eb
	bl       Sub_0224A0E4             ; 0224A0A0 0f0000eb
	pop      {r3, pc}                 ; 0224A0A4 0880bde8


Sub_0224A0A8::
; General logic (not yet identified)
; arm at 0x0224A0A8, 0x38 bytes
; calls: Sub_0225C258, Sub_02242578, Sub_02249F20
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0224A0A8 08402de9
	mov      r0, #2                   ; 0224A0AC 0200a0e3
	bl       Sub_0225C258             ; 0224A0B0 684800eb
	cmp      r0, #0                   ; 0224A0B4 000050e3
	beq      .loc_0224A0C8            ; 0224A0B8 0200000a
	mov      r0, #0                   ; 0224A0BC 0000a0e3
	bl       Sub_02242578             ; 0224A0C0 2ce1ffeb
	pop      {r3, pc}                 ; 0224A0C4 0880bde8
.loc_0224A0C8:
	bl       Sub_02249F20             ; 0224A0C8 94ffffeb
	cmp      r0, #0                   ; 0224A0CC 000050e3
	popeq    {r3, pc}                 ; 0224A0D0 0880bd08
	mov      r0, #0                   ; 0224A0D4 0000a0e3
	bl       Sub_02242578             ; 0224A0D8 26e1ffeb
	pop      {r3, pc}                 ; 0224A0DC 0880bde8


Thunk_0224A0E0::
; Thunk/veneer: forwards control to another routine
; arm at 0x0224A0E0, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 0224A0E0 1eff2fe1


Sub_0224A0E4::
; General logic (not yet identified)
; arm at 0x0224A0E4, 0x2C bytes
; calls: Sub_02242564, Sub_02255A48, Sub_022559E0, Thunk_02246874
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0224A0E4 08402de9
	bl       Sub_02242564             ; 0224A0E8 1de1ffeb
	cmp      r0, #0                   ; 0224A0EC 000050e3
	popne    {r3, pc}                 ; 0224A0F0 0880bd18
	bl       Sub_02255A48             ; 0224A0F4 532e00eb
	mov      r0, #7                   ; 0224A0F8 0700a0e3
	bl       Sub_022559E0             ; 0224A0FC 372e00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224A100 04009fe5
	bl       Thunk_02246874           ; 0224A104 daf1ffeb
	pop      {r3, pc}                 ; 0224A108 0880bde8
	; func pointer -> Sub_0224A110
	.word    0x0224A110          ; 0224A10C


Sub_0224A110::
; General logic (not yet identified)
; arm at 0x0224A110, 0x38 bytes
; calls: Sub_02246B90, Sub_022425EC, Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224A110 08402de9
	ldr      r0, [pc, #0x24]          ; 0224A114 24009fe5
	ldrb     r0, [r0]                 ; 0224A118 0000d0e5
	cmp      r0, #0                   ; 0224A11C 000050e3
	bne      .loc_0224A128            ; 0224A120 0000001a
	bl       Sub_02246B90             ; 0224A124 99f2ffeb
.loc_0224A128:
	bl       Sub_022425EC             ; 0224A128 2fe1ffeb
	mov      r0, #8                   ; 0224A12C 0800a0e3
	bl       Sub_0225B1C4             ; 0224A130 234400eb
	; func pointer
	ldr      r0, [pc, #8]             ; 0224A134 08009fe5
	bl       Thunk_02246874           ; 0224A138 cdf1ffeb
	pop      {r3, pc}                 ; 0224A13C 0880bde8
	.word    0x02263FC8          ; 0224A140
	; func pointer -> Sub_0224A148
	.word    0x0224A148          ; 0224A144


Sub_0224A148::
; General logic (not yet identified)
; arm at 0x0224A148, 0x80 bytes
; calls: Sub_0225AFB4, Sub_02246BEC, Sub_02242534, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224A148 08402de9
	mov      r0, #1                   ; 0224A14C 0100a0e3
	bl       Sub_0225AFB4             ; 0224A150 974300eb
	cmp      r0, #0                   ; 0224A154 000050e3
	popne    {r3, pc}                 ; 0224A158 0880bd18
	ldr      r0, [pc, #0x5c]          ; 0224A15C 5c009fe5
	ldrb     r0, [r0]                 ; 0224A160 0000d0e5
	cmp      r0, #0                   ; 0224A164 000050e3
	bne      .loc_0224A178            ; 0224A168 0200001a
	bl       Sub_02246BEC             ; 0224A16C 9ef2ffeb
	cmp      r0, #0                   ; 0224A170 000050e3
	popeq    {r3, pc}                 ; 0224A174 0880bd08
.loc_0224A178:
	bl       Sub_02242534             ; 0224A178 ede0ffeb
	ldr      r0, [pc, #0x3c]          ; 0224A17C 3c009fe5
	ldrb     r0, [r0]                 ; 0224A180 0000d0e5
	cmp      r0, #0                   ; 0224A184 000050e3
	bne      .loc_0224A1A0            ; 0224A188 0400001a
	mov      r1, #1                   ; 0224A18C 0110a0e3
	mov      r2, r1                   ; 0224A190 0120a0e1
	mov      r0, #3                   ; 0224A194 0300a0e3
	mov      r3, #8                   ; 0224A198 0830a0e3
	bl       Display_0225AFD8         ; 0224A19C 8d4300eb
.loc_0224A1A0:
	mov      r0, #3                   ; 0224A1A0 0300a0e3
	mov      r1, #0                   ; 0224A1A4 0010a0e3
	mov      r2, #0x15                ; 0224A1A8 1520a0e3
	mov      r3, #8                   ; 0224A1AC 0830a0e3
	bl       Display_0225AFD8         ; 0224A1B0 884300eb
	; func pointer
	ldr      r0, [pc, #8]             ; 0224A1B4 08009fe5
	bl       Thunk_02246874           ; 0224A1B8 adf1ffeb
	pop      {r3, pc}                 ; 0224A1BC 0880bde8
	.word    0x02263FC8          ; 0224A1C0
	; func pointer -> Sub_0224A1C8
	.word    0x0224A1C8          ; 0224A1C4


Sub_0224A1C8::
; General logic (not yet identified)
; arm at 0x0224A1C8, 0xFC bytes
; calls: Sub_0225AFB4, Sub_022425A8, Sub_02246BEC, Sub_0224233C, Sub_0225B6DC, Sub_02242B88, GxDispLayersOff, Sub_02246884 ...
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0224A1C8 10402de9
	mov      r0, #0                   ; 0224A1CC 0000a0e3
	bl       Sub_0225AFB4             ; 0224A1D0 774300eb
	cmp      r0, #0                   ; 0224A1D4 000050e3
	popne    {r4, pc}                 ; 0224A1D8 1080bd18
	ldr      r0, [pc, #0xd0]          ; 0224A1DC d0009fe5
	ldrb     r0, [r0]                 ; 0224A1E0 0000d0e5
	cmp      r0, #0                   ; 0224A1E4 000050e3
	bne      .loc_0224A1FC            ; 0224A1E8 0300001a
	mov      r0, #1                   ; 0224A1EC 0100a0e3
	bl       Sub_0225AFB4             ; 0224A1F0 6f4300eb
	cmp      r0, #0                   ; 0224A1F4 000050e3
	popne    {r4, pc}                 ; 0224A1F8 1080bd18
.loc_0224A1FC:
	bl       Sub_022425A8             ; 0224A1FC e9e0ffeb
	cmp      r0, #0                   ; 0224A200 000050e3
	popeq    {r4, pc}                 ; 0224A204 1080bd08
	ldr      r0, [pc, #0xa4]          ; 0224A208 a4009fe5
	ldrb     r0, [r0]                 ; 0224A20C 0000d0e5
	cmp      r0, #0                   ; 0224A210 000050e3
	bne      .loc_0224A224            ; 0224A214 0200001a
	bl       Sub_02246BEC             ; 0224A218 73f2ffeb
	cmp      r0, #0                   ; 0224A21C 000050e3
	popeq    {r4, pc}                 ; 0224A220 1080bd08
.loc_0224A224:
	bl       Sub_0224233C             ; 0224A224 44e0ffeb
	mov      r0, #0                   ; 0224A228 0000a0e3
	bl       Sub_0225B6DC             ; 0224A22C 2a4500eb
	ldr      r0, [pc, #0x7c]          ; 0224A230 7c009fe5
	ldrb     r0, [r0]                 ; 0224A234 0000d0e5
	cmp      r0, #0                   ; 0224A238 000050e3
	bne      .loc_0224A250            ; 0224A23C 0300001a
	bl       Sub_02242B88             ; 0224A240 50e2ffeb
	mov      r0, #1                   ; 0224A244 0100a0e3
	mov      r1, r0                   ; 0224A248 0010a0e1
	bl       GxDispLayersOff          ; 0224A24C 1c4600eb
.loc_0224A250:
	mov      r4, #0                   ; 0224A250 0040a0e3
	mov      r0, r4                   ; 0224A254 0400a0e1
	mov      r1, #0x15                ; 0224A258 1510a0e3
	bl       GxDispLayersOff          ; 0224A25C 184600eb
	ldr      r0, [pc, #0x4c]          ; 0224A260 4c009fe5
	mov      r1, #1                   ; 0224A264 0110a0e3
	ldrb     r0, [r0]                 ; 0224A268 0000d0e5
	cmp      r0, #0                   ; 0224A26C 000050e3
	bne      .loc_0224A288            ; 0224A270 0400001a
	mov      r0, r4                   ; 0224A274 0400a0e1
	bl       Sub_02246884             ; 0224A278 81f1ffeb
	; func pointer
	ldr      r0, [pc, #0x34]          ; 0224A27C 34009fe5
	bl       Thunk_02246874           ; 0224A280 7bf1ffeb
	pop      {r4, pc}                 ; 0224A284 1080bde8
.loc_0224A288:
	cmp      r0, #2                   ; 0224A288 020050e3
	mov      r0, r4                   ; 0224A28C 0400a0e1
	bne      .loc_0224A2A4            ; 0224A290 0300001a
	bl       Sub_02246884             ; 0224A294 7af1ffeb
	; func pointer
	ldr      r0, [pc, #0x1c]          ; 0224A298 1c009fe5
	bl       Thunk_02246874           ; 0224A29C 74f1ffeb
	pop      {r4, pc}                 ; 0224A2A0 1080bde8
.loc_0224A2A4:
	bl       Sub_02246884             ; 0224A2A4 76f1ffeb
	; func pointer
	ldr      r0, [pc, #0x10]          ; 0224A2A8 10009fe5
	bl       Thunk_02246874           ; 0224A2AC 70f1ffeb
	pop      {r4, pc}                 ; 0224A2B0 1080bde8
	.word    0x02263FC8          ; 0224A2B4
	; func pointer -> Sub_02248470
	.word    0x02248470          ; 0224A2B8
	; func pointer -> Display_022497C0
	.word    0x022497C0          ; 0224A2BC
	; func pointer -> Sub_02249B44
	.word    0x02249B44          ; 0224A2C0


Sub_0224A2C4::
; General logic (not yet identified)
; arm at 0x0224A2C4, 0x54 bytes
; calls: Sub_02255A48, Sub_022559E0, Sub_02246C08, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0224A2C4 10402de9
	mov      r4, r0                   ; 0224A2C8 0040a0e1
	bl       Sub_02255A48             ; 0224A2CC dd2d00eb
	cmp      r4, #0                   ; 0224A2D0 000054e3
	bne      .loc_0224A2E8            ; 0224A2D4 0300001a
	ldr      r1, [pc, #0x30]          ; 0224A2D8 30109fe5
	mov      r2, #1                   ; 0224A2DC 0120a0e3
	mov      r0, #0x10                ; 0224A2E0 1000a0e3
	b        .loc_0224A2F4            ; 0224A2E4 020000ea
.loc_0224A2E8:
	ldr      r1, [pc, #0x20]          ; 0224A2E8 20109fe5
	mov      r2, #2                   ; 0224A2EC 0220a0e3
	mov      r0, #0x12                ; 0224A2F0 1200a0e3
.loc_0224A2F4:
	strb     r2, [r1]                 ; 0224A2F4 0020c1e5
	bl       Sub_022559E0             ; 0224A2F8 b82d00eb
	mov      r0, #0                   ; 0224A2FC 0000a0e3
	bl       Sub_02246C08             ; 0224A300 40f2ffeb
	; func pointer
	ldr      r0, [pc, #8]             ; 0224A304 08009fe5
	bl       Thunk_02246874           ; 0224A308 59f1ffeb
	pop      {r4, pc}                 ; 0224A30C 1080bde8
	.word    0x02263FC8          ; 0224A310
	; func pointer -> Sub_0224A110
	.word    0x0224A110          ; 0224A314


Sub_0224A318::
; Leaf function (calls nothing)
; arm at 0x0224A318, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 0224A318 14009fe5
	ldrh     r0, [r0]                 ; 0224A31C b000d0e1
	and      r0, r0, #0x8000          ; 0224A320 020900e2
	asrs     r0, r0, #0xf             ; 0224A324 c007b0e1
	movne    r0, #1                   ; 0224A328 0100a013
	moveq    r0, #0                   ; 0224A32C 0000a003
	bx       lr                       ; 0224A330 1eff2fe1
	.word    0x02FFFFA8          ; 0224A334


Sub_0224A338::
; General logic (not yet identified)
; arm at 0x0224A338, 0x60 bytes
; calls: UiJbBgStep3_0224A398, Sub_02243124, UiJtNull_02242AB0, Sub_02242C64, Sub_02242CEC, Sub_02242270, WifiSetup_022461F8, Sub_022559E0 ...
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0224A338 10402de9
	ldr      r0, [pc, #0x4c]          ; 0224A33C 4c009fe5
	mov      r4, #0                   ; 0224A340 0040a0e3
	strh     r4, [r0, #2]             ; 0224A344 b240c0e1
	bl       UiJbBgStep3_0224A398     ; 0224A348 120000eb
	bl       Sub_02243124             ; 0224A34C 74e3ffeb
	mov      r0, #0x36                ; 0224A350 3600a0e3
	mov      r2, r4                   ; 0224A354 0420a0e1
	sub      r1, r0, #0x37            ; 0224A358 371040e2
	bl       UiJtNull_02242AB0        ; 0224A35C d3e1ffeb
	mov      r0, #2                   ; 0224A360 0200a0e3
	bl       Sub_02242C64             ; 0224A364 3ee2ffeb
	mov      r0, #0x22                ; 0224A368 2200a0e3
	bl       Sub_02242CEC             ; 0224A36C 5ee2ffeb
	mov      r0, r4                   ; 0224A370 0400a0e1
	bl       Sub_02242270             ; 0224A374 bddfffeb
	bl       WifiSetup_022461F8       ; 0224A378 9eefffeb
	mov      r0, #0xb                 ; 0224A37C 0b00a0e3
	bl       Sub_022559E0             ; 0224A380 962d00eb
	; func pointer
	ldr      r0, [pc, #8]             ; 0224A384 08009fe5
	bl       Thunk_02246874           ; 0224A388 39f1ffeb
	pop      {r4, pc}                 ; 0224A38C 1080bde8
	.word    0x02263FCC          ; 0224A390
	; func pointer -> Display_0224A440
	.word    0x0224A440          ; 0224A394


UiJbBgStep3_0224A398::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/jbBgStep3.ncg.l" | "char/ybBgStep3.ncl.l" | "char/xb4Multi.nsc.l"
; arm at 0x0224A398, 0xA8 bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0224A398 08402de9
	; string "char/jbBgStep3.ncg.l"
	ldr      r0, [pc, #0x7c]          ; 0224A39C 7c009fe5
	; func pointer
	ldr      r1, [pc, #0x7c]          ; 0224A3A0 7c109fe5
	bl       UiSub_02242C24           ; 0224A3A4 1ee2ffeb
	; string "char/ybBgStep3.ncl.l"
	ldr      r0, [pc, #0x78]          ; 0224A3A8 78009fe5
	; func pointer
	ldr      r1, [pc, #0x78]          ; 0224A3AC 78109fe5
	bl       UiSub_02242C24           ; 0224A3B0 1be2ffeb
	; string "char/xb4Multi.nsc.l"
	ldr      r0, [pc, #0x74]          ; 0224A3B4 74009fe5
	; func pointer
	ldr      r1, [pc, #0x74]          ; 0224A3B8 74109fe5
	bl       UiSub_02242C24           ; 0224A3BC 18e2ffeb
	; HW: Engine B display regs
	ldr      r3, [pc, #0x70]          ; 0224A3C0 70309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x70]          ; 0224A3C4 70109fe5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 0224A3C8 b000d3e1
	sub      r2, r3, #0x1000          ; 0224A3CC 012a43e2
	bic      r0, r0, #3               ; 0224A3D0 0300c0e3
	orr      r0, r0, #3               ; 0224A3D4 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 0224A3D8 b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 0224A3DC b200d3e1
	bic      r0, r0, #3               ; 0224A3E0 0300c0e3
	orr      r0, r0, #3               ; 0224A3E4 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 0224A3E8 b200c3e1
	ldrh     r0, [r2]                 ; 0224A3EC b000d2e1
	bic      r0, r0, #3               ; 0224A3F0 0300c0e3
	orr      r0, r0, #3               ; 0224A3F4 030080e3
	strh     r0, [r2]                 ; 0224A3F8 b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 0224A3FC b000d1e1
	bic      r0, r0, #3               ; 0224A400 0300c0e3
	orr      r0, r0, #3               ; 0224A404 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 0224A408 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 0224A40C b200d1e1
	bic      r0, r0, #3               ; 0224A410 0300c0e3
	orr      r0, r0, #3               ; 0224A414 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 0224A418 b200c1e1
	pop      {r3, pc}                 ; 0224A41C 0880bde8
	; ptr to string "char/jbBgStep3.ncg.l"
	.word    0x02260DF0          ; 0224A420
	.word    0x02002C80          ; 0224A424
	; ptr to string "char/ybBgStep3.ncl.l"
	.word    0x02260E08          ; 0224A428
	.word    0x02002440          ; 0224A42C
	; ptr to string "char/xb4Multi.nsc.l"
	.word    0x02260E20          ; 0224A430
	.word    0x02002900          ; 0224A434
	; HW: Engine B display regs
	.word    0x04001008          ; 0224A438
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 0224A43C


Display_0224A440::
; General logic (not yet identified)
; arm at 0x0224A440, 0x68 bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0224A440 f0412de9
	mov      r7, #1                   ; 0224A444 0170a0e3
	mov      r8, #2                   ; 0224A448 0280a0e3
	mov      r6, #8                   ; 0224A44C 0860a0e3
	mov      r0, r8                   ; 0224A450 0800a0e1
	mov      r1, r7                   ; 0224A454 0710a0e1
	mov      r2, r7                   ; 0224A458 0720a0e1
	mov      r3, r6                   ; 0224A45C 0630a0e1
	bl       Display_0225AFD8         ; 0224A460 dc4200eb
	mov      r5, #0                   ; 0224A464 0050a0e3
	mov      r4, #0x15                ; 0224A468 1540a0e3
	mov      r0, r8                   ; 0224A46C 0800a0e1
	mov      r1, r5                   ; 0224A470 0510a0e1
	mov      r2, r4                   ; 0224A474 0420a0e1
	mov      r3, r6                   ; 0224A478 0630a0e1
	bl       Display_0225AFD8         ; 0224A47C d54200eb
	mov      r0, r7                   ; 0224A480 0700a0e1
	mov      r1, r7                   ; 0224A484 0710a0e1
	bl       GxDispLayersOn           ; 0224A488 784500eb
	mov      r0, r5                   ; 0224A48C 0500a0e1
	mov      r1, r4                   ; 0224A490 0410a0e1
	bl       GxDispLayersOn           ; 0224A494 754500eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224A498 04009fe5
	bl       Thunk_02246874           ; 0224A49C f4f0ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 0224A4A0 f081bde8
	; func pointer -> Sub_0224A4A8
	.word    0x0224A4A8          ; 0224A4A4


Sub_0224A4A8::
; General logic (not yet identified)
; arm at 0x0224A4A8, 0x40 bytes
; calls: Sub_0225AFB4, Sub_02242CB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0224A4A8 10402de9
	mov      r4, #1                   ; 0224A4AC 0140a0e3
	mov      r0, r4                   ; 0224A4B0 0400a0e1
	bl       Sub_0225AFB4             ; 0224A4B4 be4200eb
	cmp      r0, #0                   ; 0224A4B8 000050e3
	popne    {r4, pc}                 ; 0224A4BC 1080bd18
	mov      r0, #0                   ; 0224A4C0 0000a0e3
	bl       Sub_0225AFB4             ; 0224A4C4 ba4200eb
	cmp      r0, #0                   ; 0224A4C8 000050e3
	popne    {r4, pc}                 ; 0224A4CC 1080bd18
	mov      r0, r4                   ; 0224A4D0 0400a0e1
	bl       Sub_02242CB4             ; 0224A4D4 f6e1ffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224A4D8 04009fe5
	bl       Thunk_02246874           ; 0224A4DC e4f0ffeb
	pop      {r4, pc}                 ; 0224A4E0 1080bde8
	; func pointer -> Sub_0224A4E8
	.word    0x0224A4E8          ; 0224A4E4


Sub_0224A4E8::
; General logic (not yet identified)
; arm at 0x0224A4E8, 0x44 bytes
; calls: Sub_02242564, Sub_0225D0B4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224A4E8 08402de9
	bl       Sub_02242564             ; 0224A4EC 1ce0ffeb
	cmn      r0, #2                   ; 0224A4F0 020070e3
	popeq    {r3, pc}                 ; 0224A4F4 0880bd08
	; func pointer
	ldr      r1, [pc, #0x20]          ; 0224A4F8 20109fe5
	mov      r0, #1                   ; 0224A4FC 0100a0e3
	mov      r2, #0                   ; 0224A500 0020a0e3
	mov      r3, #0x78                ; 0224A504 7830a0e3
	bl       Sub_0225D0B4             ; 0224A508 e94a00eb
	ldr      r1, [pc, #0x10]          ; 0224A50C 10109fe5
	str      r0, [r1, #4]             ; 0224A510 040081e5
	; func pointer
	ldr      r0, [pc, #0xc]           ; 0224A514 0c009fe5
	bl       Thunk_02246874           ; 0224A518 d5f0ffeb
	pop      {r3, pc}                 ; 0224A51C 0880bde8
	; func pointer -> Input_0224A818
	.word    0x0224A818          ; 0224A520
	.word    0x02263FCC          ; 0224A524
	; func pointer -> Sub_0224A52C
	.word    0x0224A52C          ; 0224A528


Sub_0224A52C::
; General logic (not yet identified)
; arm at 0x0224A52C, 0xE4 bytes
; calls: Sub_0224A610, Thunk_0224A648, Sub_0224A64C, Sub_02246350, Thunk_0225D178, Thunk_02246874, Sub_02255A48, Display_02256C3C ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0224A52C 78402de9
	sub      sp, sp, #4               ; 0224A530 04d04de2
	bl       Sub_0224A610             ; 0224A534 350000eb
	bl       Thunk_0224A648           ; 0224A538 420000eb
	bl       Sub_0224A64C             ; 0224A53C 420000eb
	bl       Sub_02246350             ; 0224A540 82efffeb
	cmp      r0, #0                   ; 0224A544 000050e3
	addeq    sp, sp, #4               ; 0224A548 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 0224A54C 7880bd08
	cmp      r0, #1                   ; 0224A550 010050e3
	beq      .loc_0224A568            ; 0224A554 0300000a
	cmp      r0, #2                   ; 0224A558 020050e3
	beq      .loc_0224A5A0            ; 0224A55C 0f00000a
	add      sp, sp, #4               ; 0224A560 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0224A564 7880bde8
.loc_0224A568:
	ldr      r4, [pc, #0x94]          ; 0224A568 94409fe5
	ldr      r1, [r4, #4]             ; 0224A56C 041094e5
	cmp      r1, #0                   ; 0224A570 000051e3
	addeq    sp, sp, #4               ; 0224A574 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 0224A578 7880bd08
	mov      r0, #1                   ; 0224A57C 0100a0e3
	strb     r0, [r4]                 ; 0224A580 0000c4e5
	bl       Thunk_0225D178           ; 0224A584 fb4a00eb
	mov      r1, #0                   ; 0224A588 0010a0e3
	; func pointer
	ldr      r0, [pc, #0x74]          ; 0224A58C 74009fe5
	str      r1, [r4, #4]             ; 0224A590 041084e5
	bl       Thunk_02246874           ; 0224A594 b6f0ffeb
	add      sp, sp, #4               ; 0224A598 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0224A59C 7880bde8
.loc_0224A5A0:
	ldr      r4, [pc, #0x5c]          ; 0224A5A0 5c409fe5
	ldr      r0, [r4, #4]             ; 0224A5A4 040094e5
	cmp      r0, #0                   ; 0224A5A8 000050e3
	addeq    sp, sp, #4               ; 0224A5AC 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 0224A5B0 7880bd08
	bl       Sub_02255A48             ; 0224A5B4 232d00eb
	mov      r5, #1                   ; 0224A5B8 0150a0e3
	mov      r6, #0                   ; 0224A5BC 0060a0e3
	mov      r1, r5                   ; 0224A5C0 0510a0e1
	mov      r2, r5                   ; 0224A5C4 0520a0e1
	sub      r3, r5, #2               ; 0224A5C8 023045e2
	mov      r0, #0xc                 ; 0224A5CC 0c00a0e3
	str      r6, [sp]                 ; 0224A5D0 00608de5
	bl       Display_02256C3C         ; 0224A5D4 983100eb
	mov      r0, #9                   ; 0224A5D8 0900a0e3
	bl       Sub_022559E0             ; 0224A5DC ff2c00eb
	bl       Sub_022425EC             ; 0224A5E0 01e0ffeb
	ldr      r1, [r4, #4]             ; 0224A5E4 041094e5
	mov      r0, r5                   ; 0224A5E8 0500a0e1
	bl       Thunk_0225D178           ; 0224A5EC e14a00eb
	; func pointer
	ldr      r0, [pc, #0x14]          ; 0224A5F0 14009fe5
	str      r6, [r4, #4]             ; 0224A5F4 046084e5
	bl       Thunk_02246874           ; 0224A5F8 9df0ffeb
	add      sp, sp, #4               ; 0224A5FC 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0224A600 7880bde8
	.word    0x02263FCC          ; 0224A604
	; func pointer -> Sub_0224A880
	.word    0x0224A880          ; 0224A608
	; func pointer -> Sub_0224A834
	.word    0x0224A834          ; 0224A60C


Sub_0224A610::
; General logic (not yet identified)
; arm at 0x0224A610, 0x38 bytes
; calls: Sub_0225C258, Sub_02242578, Sub_0224A318
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 0224A610 08402de9
	mov      r0, #2                   ; 0224A614 0200a0e3
	bl       Sub_0225C258             ; 0224A618 0e4700eb
	cmp      r0, #0                   ; 0224A61C 000050e3
	beq      .loc_0224A630            ; 0224A620 0200000a
	mov      r0, #0                   ; 0224A624 0000a0e3
	bl       Sub_02242578             ; 0224A628 d2dfffeb
	pop      {r3, pc}                 ; 0224A62C 0880bde8
.loc_0224A630:
	bl       Sub_0224A318             ; 0224A630 38ffffeb
	cmp      r0, #0                   ; 0224A634 000050e3
	popeq    {r3, pc}                 ; 0224A638 0880bd08
	mov      r0, #0                   ; 0224A63C 0000a0e3
	bl       Sub_02242578             ; 0224A640 ccdfffeb
	pop      {r3, pc}                 ; 0224A644 0880bde8


Thunk_0224A648::
; Thunk/veneer: forwards control to another routine
; arm at 0x0224A648, 0x4 bytes
; called from 2 known site(s)
	.arm
	bx       lr                       ; 0224A648 1eff2fe1


Sub_0224A64C::
; General logic (not yet identified)
; arm at 0x0224A64C, 0x48 bytes
; calls: Sub_02242564, Sub_0225D158, Sub_022425EC, Thunk_02246874
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 0224A64C 10402de9
	bl       Sub_02242564             ; 0224A650 c3dfffeb
	cmp      r0, #0                   ; 0224A654 000050e3
	popne    {r4, pc}                 ; 0224A658 1080bd18
	ldr      r4, [pc, #0x28]          ; 0224A65C 28409fe5
	ldr      r1, [r4, #4]             ; 0224A660 041094e5
	cmp      r1, #0                   ; 0224A664 000051e3
	popeq    {r4, pc}                 ; 0224A668 1080bd08
	mov      r0, #1                   ; 0224A66C 0100a0e3
	bl       Sub_0225D158             ; 0224A670 b84a00eb
	mov      r0, #0                   ; 0224A674 0000a0e3
	str      r0, [r4, #4]             ; 0224A678 040084e5
	bl       Sub_022425EC             ; 0224A67C dadfffeb
	; func pointer
	ldr      r0, [pc, #8]             ; 0224A680 08009fe5
	bl       Thunk_02246874           ; 0224A684 7af0ffeb
	pop      {r4, pc}                 ; 0224A688 1080bde8
	.word    0x02263FCC          ; 0224A68C
	; func pointer -> Sub_0224A8CC
	.word    0x0224A8CC          ; 0224A690


Sub_0224A694::
; General logic (not yet identified)
; arm at 0x0224A694, 0x3C bytes
; calls: Sub_022425EC, Thunk_0225D178, Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224A694 08402de9
	bl       Sub_022425EC             ; 0224A698 d3dfffeb
	ldr      r0, [pc, #0x24]          ; 0224A69C 24009fe5
	ldr      r1, [r0, #4]             ; 0224A6A0 041090e5
	cmp      r1, #0                   ; 0224A6A4 000051e3
	beq      .loc_0224A6B4            ; 0224A6A8 0100000a
	mov      r0, #1                   ; 0224A6AC 0100a0e3
	bl       Thunk_0225D178           ; 0224A6B0 b04a00eb
.loc_0224A6B4:
	mov      r0, #8                   ; 0224A6B4 0800a0e3
	bl       Sub_0225B1C4             ; 0224A6B8 c14200eb
	; func pointer
	ldr      r0, [pc, #8]             ; 0224A6BC 08009fe5
	bl       Thunk_02246874           ; 0224A6C0 6bf0ffeb
	pop      {r3, pc}                 ; 0224A6C4 0880bde8
	.word    0x02263FCC          ; 0224A6C8
	; func pointer -> Display_0224A6D0
	.word    0x0224A6D0          ; 0224A6CC


Display_0224A6D0::
; General logic (not yet identified)
; arm at 0x0224A6D0, 0x68 bytes, class: display
; calls: Sub_0225AFB4, Sub_02242534, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0224A6D0 10402de9
	mov      r4, #1                   ; 0224A6D4 0140a0e3
	mov      r0, r4                   ; 0224A6D8 0400a0e1
	bl       Sub_0225AFB4             ; 0224A6DC 344200eb
	cmp      r0, #0                   ; 0224A6E0 000050e3
	popne    {r4, pc}                 ; 0224A6E4 1080bd18
	bl       Sub_02242534             ; 0224A6E8 91dfffeb
	ldr      r0, [pc, #0x3c]          ; 0224A6EC 3c009fe5
	ldrb     r0, [r0]                 ; 0224A6F0 0000d0e5
	cmp      r0, #0                   ; 0224A6F4 000050e3
	bne      .loc_0224A710            ; 0224A6F8 0400001a
	mov      r1, r4                   ; 0224A6FC 0410a0e1
	mov      r2, r4                   ; 0224A700 0420a0e1
	mov      r0, #3                   ; 0224A704 0300a0e3
	mov      r3, #8                   ; 0224A708 0830a0e3
	bl       Display_0225AFD8         ; 0224A70C 314200eb
.loc_0224A710:
	mov      r0, #3                   ; 0224A710 0300a0e3
	mov      r1, #0                   ; 0224A714 0010a0e3
	mov      r2, #0x15                ; 0224A718 1520a0e3
	mov      r3, #8                   ; 0224A71C 0830a0e3
	bl       Display_0225AFD8         ; 0224A720 2c4200eb
	; func pointer
	ldr      r0, [pc, #8]             ; 0224A724 08009fe5
	bl       Thunk_02246874           ; 0224A728 51f0ffeb
	pop      {r4, pc}                 ; 0224A72C 1080bde8
	.word    0x02263FCC          ; 0224A730
	; func pointer -> Sub_0224A738
	.word    0x0224A738          ; 0224A734


Sub_0224A738::
; General logic (not yet identified)
; arm at 0x0224A738, 0xE0 bytes
; calls: Sub_0225AFB4, Sub_022425A8, Sub_02246300, Sub_0224233C, Sub_0225B6DC, Sub_02242B88, GxDispLayersOff, Sub_02246884 ...
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0224A738 10402de9
	mov      r0, #0                   ; 0224A73C 0000a0e3
	bl       Sub_0225AFB4             ; 0224A740 1b4200eb
	cmp      r0, #0                   ; 0224A744 000050e3
	popne    {r4, pc}                 ; 0224A748 1080bd18
	ldr      r0, [pc, #0xb8]          ; 0224A74C b8009fe5
	ldrb     r0, [r0]                 ; 0224A750 0000d0e5
	cmp      r0, #0                   ; 0224A754 000050e3
	bne      .loc_0224A76C            ; 0224A758 0300001a
	mov      r0, #1                   ; 0224A75C 0100a0e3
	bl       Sub_0225AFB4             ; 0224A760 134200eb
	cmp      r0, #0                   ; 0224A764 000050e3
	popne    {r4, pc}                 ; 0224A768 1080bd18
.loc_0224A76C:
	bl       Sub_022425A8             ; 0224A76C 8ddfffeb
	cmp      r0, #0                   ; 0224A770 000050e3
	popeq    {r4, pc}                 ; 0224A774 1080bd08
	ldr      r0, [pc, #0x8c]          ; 0224A778 8c009fe5
	ldrb     r0, [r0]                 ; 0224A77C 0000d0e5
	cmp      r0, #0                   ; 0224A780 000050e3
	movne    r0, #1                   ; 0224A784 0100a013
	moveq    r0, #0                   ; 0224A788 0000a003
	bl       Sub_02246300             ; 0224A78C dbeeffeb
	bl       Sub_0224233C             ; 0224A790 e9deffeb
	mov      r0, #0                   ; 0224A794 0000a0e3
	bl       Sub_0225B6DC             ; 0224A798 cf4300eb
	ldr      r0, [pc, #0x68]          ; 0224A79C 68009fe5
	ldrb     r0, [r0]                 ; 0224A7A0 0000d0e5
	cmp      r0, #0                   ; 0224A7A4 000050e3
	bne      .loc_0224A7BC            ; 0224A7A8 0300001a
	bl       Sub_02242B88             ; 0224A7AC f5e0ffeb
	mov      r0, #1                   ; 0224A7B0 0100a0e3
	mov      r1, r0                   ; 0224A7B4 0010a0e1
	bl       GxDispLayersOff          ; 0224A7B8 c14400eb
.loc_0224A7BC:
	mov      r4, #0                   ; 0224A7BC 0040a0e3
	mov      r0, r4                   ; 0224A7C0 0400a0e1
	mov      r1, #0x15                ; 0224A7C4 1510a0e3
	bl       GxDispLayersOff          ; 0224A7C8 bd4400eb
	ldr      r0, [pc, #0x38]          ; 0224A7CC 38009fe5
	ldrb     r0, [r0]                 ; 0224A7D0 0000d0e5
	cmp      r0, #0                   ; 0224A7D4 000050e3
	bne      .loc_0224A7F4            ; 0224A7D8 0500001a
	mov      r0, #2                   ; 0224A7DC 0200a0e3
	mov      r1, #1                   ; 0224A7E0 0110a0e3
	bl       Sub_02246884             ; 0224A7E4 26f0ffeb
	; func pointer
	ldr      r0, [pc, #0x20]          ; 0224A7E8 20009fe5
	bl       Thunk_02246874           ; 0224A7EC 20f0ffeb
	pop      {r4, pc}                 ; 0224A7F0 1080bde8
.loc_0224A7F4:
	mov      r0, r4                   ; 0224A7F4 0400a0e1
	mov      r1, r4                   ; 0224A7F8 0410a0e1
	bl       Sub_02246884             ; 0224A7FC 20f0ffeb
	; func pointer
	ldr      r0, [pc, #0xc]           ; 0224A800 0c009fe5
	bl       Thunk_02246874           ; 0224A804 1af0ffeb
	pop      {r4, pc}                 ; 0224A808 1080bde8
	.word    0x02263FCC          ; 0224A80C
	; func pointer -> Sub_022523CC
	.word    0x022523CC          ; 0224A810
	; func pointer -> Sub_0224A8FC
	.word    0x0224A8FC          ; 0224A814


Input_0224A818::
; General logic (not yet identified)
; arm at 0x0224A818, 0x1C bytes, class: input
; calls: Input_0225BFA0, Sub_0225D004, Sub_0224A610, Sub_0224A64C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224A818 08402de9
	bl       Input_0225BFA0           ; 0224A81C df4500eb
	mov      r0, #0                   ; 0224A820 0000a0e3
	bl       Sub_0225D004             ; 0224A824 f64900eb
	bl       Sub_0224A610             ; 0224A828 78ffffeb
	bl       Sub_0224A64C             ; 0224A82C 86ffffeb
	pop      {r3, pc}                 ; 0224A830 0880bde8


Sub_0224A834::
; General logic (not yet identified)
; arm at 0x0224A834, 0x2C bytes
; calls: Sub_02256F9C, Sub_022559E0, Sub_02256F58, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224A834 08402de9
	bl       Sub_02256F9C             ; 0224A838 d73100eb
	cmp      r0, #0                   ; 0224A83C 000050e3
	popne    {r3, pc}                 ; 0224A840 0880bd18
	mov      r0, #6                   ; 0224A844 0600a0e3
	bl       Sub_022559E0             ; 0224A848 642c00eb
	bl       Sub_02256F58             ; 0224A84C c13100eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224A850 04009fe5
	bl       Thunk_02246874           ; 0224A854 06f0ffeb
	pop      {r3, pc}                 ; 0224A858 0880bde8
	; func pointer -> Sub_0224A860
	.word    0x0224A860          ; 0224A85C


Sub_0224A860::
; General logic (not yet identified)
; arm at 0x0224A860, 0x20 bytes
; calls: Sub_02256FB0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224A860 08402de9
	bl       Sub_02256FB0             ; 0224A864 d13100eb
	cmp      r0, #0                   ; 0224A868 000050e3
	popne    {r3, pc}                 ; 0224A86C 0880bd18
	; func pointer
	ldr      r0, [pc, #4]             ; 0224A870 04009fe5
	bl       Thunk_02246874           ; 0224A874 feefffeb
	pop      {r3, pc}                 ; 0224A878 0880bde8
	; func pointer -> Sub_0224A694
	.word    0x0224A694          ; 0224A87C


Sub_0224A880::
; General logic (not yet identified)
; arm at 0x0224A880, 0x4C bytes
; calls: Sub_0224A610, Thunk_0224A648, Sub_0224A64C, Sub_02255A48, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224A880 08402de9
	bl       Sub_0224A610             ; 0224A884 61ffffeb
	bl       Thunk_0224A648           ; 0224A888 6effffeb
	bl       Sub_0224A64C             ; 0224A88C 6effffeb
	ldr      r1, [pc, #0x28]          ; 0224A890 28109fe5
	ldr      r0, [pc, #0x28]          ; 0224A894 28009fe5
	ldrh     r2, [r1, #2]             ; 0224A898 b220d1e1
	add      r2, r2, #1               ; 0224A89C 012082e2
	strh     r2, [r1, #2]             ; 0224A8A0 b220c1e1
	ldrh     r1, [r1, #2]             ; 0224A8A4 b210d1e1
	cmp      r1, r0                   ; 0224A8A8 000051e1
	poplo    {r3, pc}                 ; 0224A8AC 0880bd38
	bl       Sub_02255A48             ; 0224A8B0 642c00eb
	; func pointer
	ldr      r0, [pc, #0xc]           ; 0224A8B4 0c009fe5
	bl       Thunk_02246874           ; 0224A8B8 edefffeb
	pop      {r3, pc}                 ; 0224A8BC 0880bde8
	.word    0x02263FCC          ; 0224A8C0
	.word    0x00000438          ; 0224A8C4
	; func pointer -> Sub_0224A694
	.word    0x0224A694          ; 0224A8C8


Sub_0224A8CC::
; General logic (not yet identified)
; arm at 0x0224A8CC, 0x30 bytes
; calls: Sub_02255A48, Sub_022559E0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224A8CC 08402de9
	bl       Sub_02255A48             ; 0224A8D0 5c2c00eb
	mov      r0, #7                   ; 0224A8D4 0700a0e3
	bl       Sub_022559E0             ; 0224A8D8 402c00eb
	ldr      r1, [pc, #0x10]          ; 0224A8DC 10109fe5
	mov      r2, #0                   ; 0224A8E0 0020a0e3
	; func pointer
	ldr      r0, [pc, #0xc]           ; 0224A8E4 0c009fe5
	strb     r2, [r1]                 ; 0224A8E8 0020c1e5
	bl       Thunk_02246874           ; 0224A8EC e0efffeb
	pop      {r3, pc}                 ; 0224A8F0 0880bde8
	.word    0x02263FCC          ; 0224A8F4
	; func pointer -> Sub_0224A694
	.word    0x0224A694          ; 0224A8F8


Sub_0224A8FC::
; General logic (not yet identified)
; arm at 0x0224A8FC, 0x3C bytes
; calls: UiXb4Multi_0224A938, Sub_02243124, Sub_02242CEC, Sub_022559E0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224A8FC 08402de9
	ldr      r0, [pc, #0x28]          ; 0224A900 28009fe5
	mov      r1, #0                   ; 0224A904 0010a0e3
	strb     r1, [r0]                 ; 0224A908 0010c0e5
	bl       UiXb4Multi_0224A938      ; 0224A90C 090000eb
	bl       Sub_02243124             ; 0224A910 03e2ffeb
	mov      r0, #0x23                ; 0224A914 2300a0e3
	bl       Sub_02242CEC             ; 0224A918 f3e0ffeb
	mov      r0, #0x10                ; 0224A91C 1000a0e3
	bl       Sub_022559E0             ; 0224A920 2e2c00eb
	; func pointer
	ldr      r0, [pc, #8]             ; 0224A924 08009fe5
	bl       Thunk_02246874           ; 0224A928 d1efffeb
	pop      {r3, pc}                 ; 0224A92C 0880bde8
	.word    0x02263FD4          ; 0224A930
	; func pointer -> Display_0224A9A4
	.word    0x0224A9A4          ; 0224A934


UiXb4Multi_0224A938::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/xb4Multi.nsc.l"
; arm at 0x0224A938, 0x6C bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0224A938 08402de9
	; string "char/xb4Multi.nsc.l"
	ldr      r0, [pc, #0x50]          ; 0224A93C 50009fe5
	; func pointer
	ldr      r1, [pc, #0x50]          ; 0224A940 50109fe5
	bl       UiSub_02242C24           ; 0224A944 b6e0ffeb
	; HW: Engine B display regs
	ldr      r2, [pc, #0x4c]          ; 0224A948 4c209fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x4c]          ; 0224A94C 4c109fe5
	; HW: Engine B display regs
	ldrh     r0, [r2]                 ; 0224A950 b000d2e1
	bic      r0, r0, #3               ; 0224A954 0300c0e3
	orr      r0, r0, #3               ; 0224A958 030080e3
	; HW: Engine B display regs
	strh     r0, [r2]                 ; 0224A95C b000c2e1
	; HW: Engine B display regs
	ldrh     r0, [r2, #2]             ; 0224A960 b200d2e1
	bic      r0, r0, #3               ; 0224A964 0300c0e3
	orr      r0, r0, #3               ; 0224A968 030080e3
	; HW: Engine B display regs
	strh     r0, [r2, #2]             ; 0224A96C b200c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 0224A970 b000d1e1
	bic      r0, r0, #3               ; 0224A974 0300c0e3
	orr      r0, r0, #3               ; 0224A978 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 0224A97C b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 0224A980 b200d1e1
	bic      r0, r0, #3               ; 0224A984 0300c0e3
	orr      r0, r0, #3               ; 0224A988 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 0224A98C b200c1e1
	pop      {r3, pc}                 ; 0224A990 0880bde8
	; ptr to string "char/xb4Multi.nsc.l"
	.word    0x02260E34          ; 0224A994
	.word    0x02002900          ; 0224A998
	; HW: Engine B display regs
	.word    0x04001008          ; 0224A99C
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 0224A9A0


Display_0224A9A4::
; General logic (not yet identified)
; arm at 0x0224A9A4, 0x3C bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224A9A4 38402de9
	mov      r5, #0                   ; 0224A9A8 0050a0e3
	mov      r4, #0x15                ; 0224A9AC 1540a0e3
	mov      r1, r5                   ; 0224A9B0 0510a0e1
	mov      r2, r4                   ; 0224A9B4 0420a0e1
	mov      r0, #2                   ; 0224A9B8 0200a0e3
	mov      r3, #8                   ; 0224A9BC 0830a0e3
	bl       Display_0225AFD8         ; 0224A9C0 844100eb
	mov      r0, r5                   ; 0224A9C4 0500a0e1
	mov      r1, r4                   ; 0224A9C8 0410a0e1
	bl       GxDispLayersOn           ; 0224A9CC 274400eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224A9D0 04009fe5
	bl       Thunk_02246874           ; 0224A9D4 a6efffeb
	pop      {r3, r4, r5, pc}         ; 0224A9D8 3880bde8
	; func pointer -> Sub_0224A9E0
	.word    0x0224A9E0          ; 0224A9DC


Sub_0224A9E0::
; General logic (not yet identified)
; arm at 0x0224A9E0, 0x24 bytes
; calls: Sub_0225AFB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224A9E0 08402de9
	mov      r0, #0                   ; 0224A9E4 0000a0e3
	bl       Sub_0225AFB4             ; 0224A9E8 714100eb
	cmp      r0, #0                   ; 0224A9EC 000050e3
	popne    {r3, pc}                 ; 0224A9F0 0880bd18
	; func pointer
	ldr      r0, [pc, #4]             ; 0224A9F4 04009fe5
	bl       Thunk_02246874           ; 0224A9F8 9defffeb
	pop      {r3, pc}                 ; 0224A9FC 0880bde8
	; func pointer -> Sub_0224AA04
	.word    0x0224AA04          ; 0224AA00


Sub_0224AA04::
; General logic (not yet identified)
; arm at 0x0224AA04, 0x10 bytes
; calls: Sub_0224AAD4, Thunk_0224AA14
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224AA04 08402de9
	bl       Sub_0224AAD4             ; 0224AA08 310000eb
	bl       Thunk_0224AA14           ; 0224AA0C 000000eb
	pop      {r3, pc}                 ; 0224AA10 0880bde8


Thunk_0224AA14::
; Thunk/veneer: forwards control to another routine
; arm at 0x0224AA14, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 0224AA14 1eff2fe1


Display_0224AA18::
; General logic (not yet identified)
; arm at 0x0224AA18, 0x44 bytes, class: display
; calls: Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224AA18 38402de9
	mov      r5, #3                   ; 0224AA1C 0350a0e3
	mov      r1, #1                   ; 0224AA20 0110a0e3
	mov      r4, #8                   ; 0224AA24 0840a0e3
	mov      r0, r5                   ; 0224AA28 0500a0e1
	mov      r2, r1                   ; 0224AA2C 0120a0e1
	mov      r3, r4                   ; 0224AA30 0430a0e1
	bl       Display_0225AFD8         ; 0224AA34 674100eb
	mov      r0, r5                   ; 0224AA38 0500a0e1
	mov      r3, r4                   ; 0224AA3C 0430a0e1
	mov      r1, #0                   ; 0224AA40 0010a0e3
	mov      r2, #0x15                ; 0224AA44 1520a0e3
	bl       Display_0225AFD8         ; 0224AA48 624100eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224AA4C 04009fe5
	bl       Thunk_02246874           ; 0224AA50 87efffeb
	pop      {r3, r4, r5, pc}         ; 0224AA54 3880bde8
	; func pointer -> Sub_0224AA5C
	.word    0x0224AA5C          ; 0224AA58


Sub_0224AA5C::
; General logic (not yet identified)
; arm at 0x0224AA5C, 0x78 bytes
; calls: Sub_0225AFB4, Sub_0225B6DC, Sub_02242B88, GxDispLayersOff, Sub_02246884, Sub_022468C0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224AA5C 38402de9
	mov      r5, #1                   ; 0224AA60 0150a0e3
	mov      r0, r5                   ; 0224AA64 0500a0e1
	bl       Sub_0225AFB4             ; 0224AA68 514100eb
	cmp      r0, #0                   ; 0224AA6C 000050e3
	popne    {r3, r4, r5, pc}         ; 0224AA70 3880bd18
	mov      r4, #0                   ; 0224AA74 0040a0e3
	mov      r0, r4                   ; 0224AA78 0400a0e1
	bl       Sub_0225AFB4             ; 0224AA7C 4c4100eb
	cmp      r0, #0                   ; 0224AA80 000050e3
	popne    {r3, r4, r5, pc}         ; 0224AA84 3880bd18
	mov      r0, r4                   ; 0224AA88 0400a0e1
	bl       Sub_0225B6DC             ; 0224AA8C 124300eb
	bl       Sub_02242B88             ; 0224AA90 3ce0ffeb
	mov      r0, r5                   ; 0224AA94 0500a0e1
	mov      r1, r5                   ; 0224AA98 0510a0e1
	bl       GxDispLayersOff          ; 0224AA9C 084400eb
	mov      r0, r4                   ; 0224AAA0 0400a0e1
	mov      r1, #0x15                ; 0224AAA4 1510a0e3
	bl       GxDispLayersOff          ; 0224AAA8 054400eb
	mov      r0, r4                   ; 0224AAAC 0400a0e1
	mov      r1, r4                   ; 0224AAB0 0410a0e1
	bl       Sub_02246884             ; 0224AAB4 72efffeb
	mov      r0, r4                   ; 0224AAB8 0400a0e1
	mov      r1, r5                   ; 0224AABC 0510a0e1
	bl       Sub_022468C0             ; 0224AAC0 7eefffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224AAC4 04009fe5
	bl       Thunk_02246874           ; 0224AAC8 69efffeb
	pop      {r3, r4, r5, pc}         ; 0224AACC 3880bde8
	; func pointer -> Sub_02253240
	.word    0x02253240          ; 0224AAD0


Sub_0224AAD4::
; General logic (not yet identified)
; arm at 0x0224AAD4, 0x34 bytes
; calls: Thunk_02246874
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0224AAD4 08402de9
	ldr      r1, [pc, #0x20]          ; 0224AAD8 20109fe5
	ldrb     r0, [r1]                 ; 0224AADC 0000d1e5
	add      r0, r0, #1               ; 0224AAE0 010080e2
	and      r2, r0, #0xff            ; 0224AAE4 ff2000e2
	strb     r0, [r1]                 ; 0224AAE8 0000c1e5
	cmp      r2, #0x78                ; 0224AAEC 780052e3
	poplo    {r3, pc}                 ; 0224AAF0 0880bd38
	; func pointer
	ldr      r0, [pc, #8]             ; 0224AAF4 08009fe5
	bl       Thunk_02246874           ; 0224AAF8 5defffeb
	pop      {r3, pc}                 ; 0224AAFC 0880bde8
	.word    0x02263FD4          ; 0224AB00
	; func pointer -> Display_0224AA18
	.word    0x0224AA18          ; 0224AB04


Sub_0224AB08::
; General logic (not yet identified)
; arm at 0x0224AB08, 0xC8 bytes
; calls: Sub_0225BE48, Sub_022468D4, Memcpy_02254B48, UiXb4ApListBack_0224ABD0, Sub_02243124, UiJtNull_02242AB0, Sub_02242C64, Sub_0224AD18 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224AB08 38402de9
	mov      r0, #0x5c                ; 0224AB0C 5c00a0e3
	mov      r1, #4                   ; 0224AB10 0410a0e3
	bl       Sub_0225BE48             ; 0224AB14 cb4400eb
	ldr      r4, [pc, #0xa4]          ; 0224AB18 a4409fe5
	mov      r5, #0                   ; 0224AB1C 0050a0e3
	str      r0, [r4, #4]             ; 0224AB20 040084e5
	add      r0, sp, #0               ; 0224AB24 00008de2
	mov      r1, r5                   ; 0224AB28 0510a0e1
	bl       Sub_022468D4             ; 0224AB2C 68efffeb
	ldr      r0, [sp]                 ; 0224AB30 00009de5
	cmp      r0, #0                   ; 0224AB34 000050e3
	strbeq   r5, [r4]                 ; 0224AB38 0050c405
	strheq   r5, [r4, #2]             ; 0224AB3C b250c401
	ldr      r4, [pc, #0x7c]          ; 0224AB40 7c409fe5
	ldr      r0, [r4, #4]             ; 0224AB44 040094e5
	bl       Memcpy_02254B48          ; 0224AB48 fe2700eb
	ldr      r1, [r4, #4]             ; 0224AB4C 041094e5
	strb     r0, [r1, #0x51]          ; 0224AB50 5100c1e5
	bl       UiXb4ApListBack_0224ABD0 ; 0224AB54 1d0000eb
	bl       Sub_02243124             ; 0224AB58 71e1ffeb
	mov      r0, #0x34                ; 0224AB5C 3400a0e3
	mov      r5, #0                   ; 0224AB60 0050a0e3
	sub      r1, r0, #0x35            ; 0224AB64 351040e2
	mov      r2, r5                   ; 0224AB68 0520a0e1
	bl       UiJtNull_02242AB0        ; 0224AB6C cfdfffeb
	mov      r0, #2                   ; 0224AB70 0200a0e3
	bl       Sub_02242C64             ; 0224AB74 3ae0ffeb
	bl       Sub_0224AD18             ; 0224AB78 660000eb
	bl       Sub_0224ADBC             ; 0224AB7C 8e0000eb
	mov      r0, r5                   ; 0224AB80 0500a0e1
	mov      r1, r5                   ; 0224AB84 0510a0e1
	bl       Display_0225B48C         ; 0224AB88 3f4200eb
	ldr      r3, [r4, #4]             ; 0224AB8C 043094e5
	; func pointer
	ldr      r1, [pc, #0x30]          ; 0224AB90 30109fe5
	str      r0, [r3, #0xc]           ; 0224AB94 0c0083e5
	mov      r2, r5                   ; 0224AB98 0520a0e1
	mov      r0, #1                   ; 0224AB9C 0100a0e3
	mov      r3, #0x6e                ; 0224ABA0 6e30a0e3
	bl       Sub_0225D0B4             ; 0224ABA4 424900eb
	ldr      r1, [r4, #4]             ; 0224ABA8 041094e5
	str      r0, [r1, #0x3c]          ; 0224ABAC 3c0081e5
	bl       Sub_0224B7D0             ; 0224ABB0 060300eb
	bl       Sub_0224BCC0             ; 0224ABB4 410400eb
	; func pointer
	ldr      r0, [pc, #0xc]           ; 0224ABB8 0c009fe5
	bl       Thunk_02246874           ; 0224ABBC 2cefffeb
	pop      {r3, r4, r5, pc}         ; 0224ABC0 3880bde8
	.word    0x02263FD8          ; 0224ABC4
	; func pointer -> Display_0224BC68
	.word    0x0224BC68          ; 0224ABC8
	; func pointer -> Display_0224AF1C
	.word    0x0224AF1C          ; 0224ABCC


UiXb4ApListBack_0224ABD0::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/xb4ApListBack.nsc.l" | "char/ybBgStep31.ncl.l" | "char/jb4ApList.nsc.l"
; Contains a loop
; arm at 0x0224ABD0, 0x148 bytes, class: display
; calls: UiSub_02242C24, Sub_02242BC0, Sub_0225A59C, UiSub_0225409C, Sub_02254124
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0224ABD0 70402de9
	sub      sp, sp, #0x30            ; 0224ABD4 30d04de2
	; string "char/xb4ApListBack.nsc.l"
	ldr      r3, [pc, #0x11c]         ; 0224ABD8 1c319fe5
	add      r5, sp, #0x16            ; 0224ABDC 16508de2
	mov      r2, #0xc                 ; 0224ABE0 0c20a0e3
.loc_0224ABE4:
	ldrb     r0, [r3, #1]             ; 0224ABE4 0100d3e5
	ldrb     r1, [r3], #2             ; 0224ABE8 0210d3e4
	subs     r2, r2, #1               ; 0224ABEC 012052e2
	strb     r0, [r5, #1]             ; 0224ABF0 0100c5e5
	strb     r1, [r5], #2             ; 0224ABF4 0210c5e4
	bne      .loc_0224ABE4            ; 0224ABF8 f9ffff1a
	ldrb     r0, [r3]                 ; 0224ABFC 0000d3e5
	; string "char/ybBgStep31.ncl.l"
	ldr      r4, [pc, #0xf8]          ; 0224AC00 f8409fe5
	add      r3, sp, #0               ; 0224AC04 00308de2
	strb     r0, [r5]                 ; 0224AC08 0000c5e5
	mov      r2, #0xb                 ; 0224AC0C 0b20a0e3
.loc_0224AC10:
	ldrb     r0, [r4, #1]             ; 0224AC10 0100d4e5
	ldrb     r1, [r4], #2             ; 0224AC14 0210d4e4
	subs     r2, r2, #1               ; 0224AC18 012052e2
	strb     r0, [r3, #1]             ; 0224AC1C 0100c3e5
	strb     r1, [r3], #2             ; 0224AC20 0210c3e4
	bne      .loc_0224AC10            ; 0224AC24 f9ffff1a
	; string "char/jb4ApList.nsc.l"
	ldr      r0, [pc, #0xd4]          ; 0224AC28 d4009fe5
	; func pointer
	ldr      r1, [pc, #0xd4]          ; 0224AC2C d4109fe5
	bl       UiSub_02242C24           ; 0224AC30 fbdfffeb
	add      r0, sp, #0x16            ; 0224AC34 16008de2
	bl       Sub_02242BC0             ; 0224AC38 e0dfffeb
	mov      r6, #0                   ; 0224AC3C 0060a0e3
	mov      r5, #4                   ; 0224AC40 0450a0e3
	mov      r1, r6                   ; 0224AC44 0610a0e1
	mov      r2, r5                   ; 0224AC48 0520a0e1
	bl       Sub_0225A59C             ; 0224AC4C 523e00eb
	ldr      r4, [pc, #0xb4]          ; 0224AC50 b4409fe5
	ldr      r1, [r4, #4]             ; 0224AC54 041094e5
	str      r0, [r1, #4]             ; 0224AC58 040081e5
	ldr      r0, [r4, #4]             ; 0224AC5C 040094e5
	ldr      r0, [r0, #4]             ; 0224AC60 040090e5
	bl       UiSub_0225409C           ; 0224AC64 0c2500eb
	bl       Sub_02254124             ; 0224AC68 2d2500eb
	add      r0, sp, #0               ; 0224AC6C 00008de2
	bl       Sub_02242BC0             ; 0224AC70 d2dfffeb
	mov      r1, r6                   ; 0224AC74 0610a0e1
	mov      r2, r5                   ; 0224AC78 0520a0e1
	bl       Sub_0225A59C             ; 0224AC7C 463e00eb
	ldr      r1, [r4, #4]             ; 0224AC80 041094e5
	; HW: Engine B display regs
	ldr      r3, [pc, #0x84]          ; 0224AC84 84309fe5
	str      r0, [r1, #8]             ; 0224AC88 080081e5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 0224AC8C b000d3e1
	sub      r2, r3, #0x1000          ; 0224AC90 012a43e2
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x78]          ; 0224AC94 78109fe5
	bic      r0, r0, #3               ; 0224AC98 0300c0e3
	orr      r0, r0, #3               ; 0224AC9C 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 0224ACA0 b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 0224ACA4 b200d3e1
	bic      r0, r0, #3               ; 0224ACA8 0300c0e3
	orr      r0, r0, #3               ; 0224ACAC 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 0224ACB0 b200c3e1
	ldrh     r0, [r2]                 ; 0224ACB4 b000d2e1
	bic      r0, r0, #3               ; 0224ACB8 0300c0e3
	orr      r0, r0, #3               ; 0224ACBC 030080e3
	strh     r0, [r2]                 ; 0224ACC0 b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 0224ACC4 b000d1e1
	bic      r0, r0, #3               ; 0224ACC8 0300c0e3
	orr      r0, r0, #2               ; 0224ACCC 020080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 0224ACD0 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 0224ACD4 b200d1e1
	bic      r0, r0, #3               ; 0224ACD8 0300c0e3
	orr      r0, r0, #3               ; 0224ACDC 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 0224ACE0 b200c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #4]             ; 0224ACE4 b400d1e1
	bic      r0, r0, #3               ; 0224ACE8 0300c0e3
	orr      r0, r0, #2               ; 0224ACEC 020080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #4]             ; 0224ACF0 b400c1e1
	add      sp, sp, #0x30            ; 0224ACF4 30d08de2
	pop      {r4, r5, r6, pc}         ; 0224ACF8 7080bde8
	; ptr to string "char/xb4ApListBack.nsc.l"
	.word    0x0225FFA8          ; 0224ACFC
	; ptr to string "char/ybBgStep31.ncl.l"
	.word    0x0225FF90          ; 0224AD00
	; ptr to string "char/jb4ApList.nsc.l"
	.word    0x02260E48          ; 0224AD04
	.word    0x020029E0          ; 0224AD08
	.word    0x02263FD8          ; 0224AD0C
	; HW: Engine B display regs
	.word    0x04001008          ; 0224AD10
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 0224AD14


Sub_0224AD18::
; Uses multiply instructions
; arm at 0x0224AD18, 0xA4 bytes
; calls: Sub_022542A8
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0224AD18 18402de9
	sub      sp, sp, #4               ; 0224AD1C 04d04de2
	ldr      r2, [pc, #0x90]          ; 0224AD20 90209fe5
	mov      r1, #0x1c                ; 0224AD24 1c10a0e3
	ldr      ip, [r2, #4]             ; 0224AD28 04c092e5
	mov      r0, #0                   ; 0224AD2C 0000a0e3
	ldrb     r3, [ip, #0x51]          ; 0224AD30 5130dce5
	sub      r3, r3, #4               ; 0224AD34 043043e2
	mul      r1, r3, r1               ; 0224AD38 930101e0
	strh     r1, [ip, #0x40]          ; 0224AD3C b014cce1
	ldr      r2, [r2, #4]             ; 0224AD40 042092e5
	ldrb     r1, [r2, #0x51]          ; 0224AD44 5110d2e5
	cmp      r1, #4                   ; 0224AD48 040051e3
	movls    r4, r0                   ; 0224AD4C 0040a091
	strbls   r0, [r2, #0x53]          ; 0224AD50 5300c295
	bls      .loc_0224AD74            ; 0224AD54 0600009a
	cmp      r1, #8                   ; 0224AD58 080051e3
	movls    r1, #0x1f                ; 0224AD5C 1f10a093
	strbls   r1, [r2, #0x53]          ; 0224AD60 5310c295
	movls    r4, #1                   ; 0224AD64 0140a093
	movhi    r1, #0x37                ; 0224AD68 3710a083
	strbhi   r1, [r2, #0x53]          ; 0224AD6C 5310c285
	movhi    r4, #2                   ; 0224AD70 0240a083
.loc_0224AD74:
	cmp      r4, #0                   ; 0224AD74 000054e3
	beq      .loc_0224AD98            ; 0224AD78 0600000a
	ldr      r0, [pc, #0x34]          ; 0224AD7C 34009fe5
	ldr      r1, [r0, #4]             ; 0224AD80 041090e5
	ldrh     r2, [r0, #2]             ; 0224AD84 b220d0e1
	ldrb     r0, [r1, #0x53]          ; 0224AD88 5300d1e5
	ldrh     r1, [r1, #0x40]          ; 0224AD8C b014d1e1
	mul      r0, r2, r0               ; 0224AD90 920000e0
	bl       Math_020012B8            ; 0224AD94 47d9f6eb
.loc_0224AD98:
	str      r0, [sp]                 ; 0224AD98 00008de5
	mov      r0, r4                   ; 0224AD9C 0400a0e1
	mov      r1, #0x55                ; 0224ADA0 5510a0e3
	mov      r2, #0xec                ; 0224ADA4 ec20a0e3
	mov      r3, #0x3f                ; 0224ADA8 3f30a0e3
	bl       Sub_022542A8             ; 0224ADAC 3d2500eb
	add      sp, sp, #4               ; 0224ADB0 04d08de2
	pop      {r3, r4, pc}             ; 0224ADB4 1880bde8
	.word    0x02263FD8          ; 0224ADB8


Sub_0224ADBC::
; Contains a loop
; arm at 0x0224ADBC, 0x160 bytes
; calls: Sub_0225AD9C, Memcpy_0225AD08
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0224ADBC f0472de9
	ldr      r4, [pc, #0x144]         ; 0224ADC0 44419fe5
	mov      r7, #0                   ; 0224ADC4 0070a0e3
	ldr      r0, [r4, #4]             ; 0224ADC8 040094e5
	mov      sb, #0                   ; 0224ADCC 0090a0e3
	ldrb     r8, [r0, #0x51]          ; 0224ADD0 5180d0e5
	cmp      r8, #5                   ; 0224ADD4 050058e3
	movgt    r8, #5                   ; 0224ADD8 0580a0c3
	cmp      r8, #0                   ; 0224ADDC 000058e3
	ble      .loc_0224AE28            ; 0224ADE0 100000da
	mov      r6, #0x2e                ; 0224ADE4 2e60a0e3
	mov      r5, #0x18                ; 0224ADE8 1850a0e3
.loc_0224ADEC:
	mov      r0, r7                   ; 0224ADEC 0700a0e1
	mov      r1, r6                   ; 0224ADF0 0610a0e1
	bl       Sub_0225AD9C             ; 0224ADF4 e83f00eb
	ldr      r2, [r4, #4]             ; 0224ADF8 042094e5
	mov      r1, r5                   ; 0224ADFC 0510a0e1
	add      r2, r2, sb, lsl #2       ; 0224AE00 092182e0
	str      r0, [r2, #0x10]          ; 0224AE04 100082e5
	mov      r0, r7                   ; 0224AE08 0700a0e1
	bl       Sub_0225AD9C             ; 0224AE0C e23f00eb
	ldr      r1, [r4, #4]             ; 0224AE10 041094e5
	add      r1, r1, sb, lsl #2       ; 0224AE14 091181e0
	add      sb, sb, #1               ; 0224AE18 019089e2
	str      r0, [r1, #0x24]          ; 0224AE1C 240081e5
	cmp      sb, r8                   ; 0224AE20 080059e1
	blt      .loc_0224ADEC            ; 0224AE24 f0ffffba
.loc_0224AE28:
	mov      r7, #0                   ; 0224AE28 0070a0e3
	; ptr 0x0225FF38
	ldr      r5, [pc, #0xdc]          ; 0224AE2C dc509fe5
	ldr      sb, [pc, #0xdc]          ; 0224AE30 dc909fe5
	mov      r6, r7                   ; 0224AE34 0760a0e1
.loc_0224AE38:
	ldr      r0, [r4, #4]             ; 0224AE38 040094e5
	ldrb     r1, [r5, r7]             ; 0224AE3C 0710d5e7
	ldr      r2, [r0, #0x10]          ; 0224AE40 102090e5
	mov      r0, r6                   ; 0224AE44 0600a0e1
	bl       Memcpy_0225AD08          ; 0224AE48 ae3f00eb
	ldr      r0, [r4, #4]             ; 0224AE4C 040094e5
	ldr      r1, [r0, #0x10]          ; 0224AE50 101090e5
	add      r0, r0, r7, lsl #1       ; 0224AE54 870080e0
	ldrh     r1, [r1, #4]             ; 0224AE58 b410d1e1
	add      r7, r7, #1               ; 0224AE5C 017087e2
	cmp      r7, #3                   ; 0224AE60 030057e3
	and      r1, r1, sb               ; 0224AE64 091001e0
	strh     r1, [r0, #0x42]          ; 0224AE68 b214c0e1
	blo      .loc_0224AE38            ; 0224AE6C f1ffff3a
	; ptr 0x0225FF3B
	ldr      r4, [pc, #0xa0]          ; 0224AE70 a0409fe5
	ldr      sl, [pc, #0x90]          ; 0224AE74 90a09fe5
	ldr      r7, [pc, #0x94]          ; 0224AE78 94709fe5
	mov      r5, #0                   ; 0224AE7C 0050a0e3
.loc_0224AE80:
	ldr      r0, [sl, #4]             ; 0224AE80 04009ae5
	ldrb     r1, [r4, r6]             ; 0224AE84 0610d4e7
	ldr      r2, [r0, #0x24]          ; 0224AE88 242090e5
	mov      r0, r5                   ; 0224AE8C 0500a0e1
	ldr      sb, [pc, #0x74]          ; 0224AE90 74909fe5
	bl       Memcpy_0225AD08          ; 0224AE94 9b3f00eb
	ldr      r0, [sl, #4]             ; 0224AE98 04009ae5
	ldr      r1, [r0, #0x24]          ; 0224AE9C 241090e5
	add      r0, r0, r6, lsl #1       ; 0224AEA0 860080e0
	ldrh     r1, [r1, #4]             ; 0224AEA4 b410d1e1
	add      r6, r6, #1               ; 0224AEA8 016086e2
	cmp      r6, #4                   ; 0224AEAC 040056e3
	and      r1, r1, r7               ; 0224AEB0 071001e0
	strh     r1, [r0, #0x48]          ; 0224AEB4 b814c0e1
	blo      .loc_0224AE80            ; 0224AEB8 f0ffff3a
	cmp      r8, #0                   ; 0224AEBC 000058e3
	pople    {r4, r5, r6, r7, r8, sb, sl, pc} ; 0224AEC0 f087bdd8
.loc_0224AEC4:
	ldr      r0, [sb, #4]             ; 0224AEC4 040099e5
	add      r0, r0, r5, lsl #2       ; 0224AEC8 050180e0
	ldr      r1, [r0, #0x10]          ; 0224AECC 101090e5
	ldrh     r0, [r1, #4]             ; 0224AED0 b400d1e1
	bic      r0, r0, #0xc00           ; 0224AED4 030bc0e3
	orr      r0, r0, #0xc00           ; 0224AED8 030b80e3
	strh     r0, [r1, #4]             ; 0224AEDC b400c1e1
	ldr      r0, [sb, #4]             ; 0224AEE0 040099e5
	add      r0, r0, r5, lsl #2       ; 0224AEE4 050180e0
	ldr      r1, [r0, #0x24]          ; 0224AEE8 241090e5
	add      r5, r5, #1               ; 0224AEEC 015085e2
	ldrh     r0, [r1, #4]             ; 0224AEF0 b400d1e1
	cmp      r5, r8                   ; 0224AEF4 080055e1
	bic      r0, r0, #0xc00           ; 0224AEF8 030bc0e3
	orr      r0, r0, #0xc00           ; 0224AEFC 030b80e3
	strh     r0, [r1, #4]             ; 0224AF00 b400c1e1
	blt      .loc_0224AEC4            ; 0224AF04 eeffffba
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0224AF08 f087bde8
	.word    0x02263FD8          ; 0224AF0C
	.word    0x0225FF38          ; 0224AF10
	.word    0x000003FF          ; 0224AF14
	.word    0x0225FF3B          ; 0224AF18


Display_0224AF1C::
; General logic (not yet identified)
; arm at 0x0224AF1C, 0x68 bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0224AF1C f0412de9
	mov      r7, #1                   ; 0224AF20 0170a0e3
	mov      r8, #2                   ; 0224AF24 0280a0e3
	mov      r6, #8                   ; 0224AF28 0860a0e3
	mov      r0, r8                   ; 0224AF2C 0800a0e1
	mov      r1, r7                   ; 0224AF30 0710a0e1
	mov      r2, r7                   ; 0224AF34 0720a0e1
	mov      r3, r6                   ; 0224AF38 0630a0e1
	bl       Display_0225AFD8         ; 0224AF3C 254000eb
	mov      r5, #0                   ; 0224AF40 0050a0e3
	mov      r4, #0x1d                ; 0224AF44 1d40a0e3
	mov      r0, r8                   ; 0224AF48 0800a0e1
	mov      r1, r5                   ; 0224AF4C 0510a0e1
	mov      r2, r4                   ; 0224AF50 0420a0e1
	mov      r3, r6                   ; 0224AF54 0630a0e1
	bl       Display_0225AFD8         ; 0224AF58 1e4000eb
	mov      r0, r7                   ; 0224AF5C 0700a0e1
	mov      r1, r7                   ; 0224AF60 0710a0e1
	bl       GxDispLayersOn           ; 0224AF64 c14200eb
	mov      r0, r5                   ; 0224AF68 0500a0e1
	mov      r1, r4                   ; 0224AF6C 0410a0e1
	bl       GxDispLayersOn           ; 0224AF70 be4200eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224AF74 04009fe5
	bl       Thunk_02246874           ; 0224AF78 3deeffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 0224AF7C f081bde8
	; func pointer -> Sub_0224AF84
	.word    0x0224AF84          ; 0224AF80


Sub_0224AF84::
; General logic (not yet identified)
; arm at 0x0224AF84, 0x40 bytes
; calls: Sub_0225AFB4, Sub_02242CB4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0224AF84 10402de9
	mov      r0, #1                   ; 0224AF88 0100a0e3
	bl       Sub_0225AFB4             ; 0224AF8C 084000eb
	cmp      r0, #0                   ; 0224AF90 000050e3
	popne    {r4, pc}                 ; 0224AF94 1080bd18
	mov      r4, #0                   ; 0224AF98 0040a0e3
	mov      r0, r4                   ; 0224AF9C 0400a0e1
	bl       Sub_0225AFB4             ; 0224AFA0 034000eb
	cmp      r0, #0                   ; 0224AFA4 000050e3
	popne    {r4, pc}                 ; 0224AFA8 1080bd18
	mov      r0, r4                   ; 0224AFAC 0400a0e1
	bl       Sub_02242CB4             ; 0224AFB0 3fdfffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224AFB4 04009fe5
	bl       Thunk_02246874           ; 0224AFB8 2deeffeb
	pop      {r4, pc}                 ; 0224AFBC 1080bde8
	; func pointer -> Sub_0224AFC4
	.word    0x0224AFC4          ; 0224AFC0


Sub_0224AFC4::
; General logic (not yet identified)
; arm at 0x0224AFC4, 0x24 bytes
; calls: Sub_02242564, Sub_022425D4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224AFC4 08402de9
	bl       Sub_02242564             ; 0224AFC8 65ddffeb
	cmn      r0, #2                   ; 0224AFCC 020070e3
	popeq    {r3, pc}                 ; 0224AFD0 0880bd08
	bl       Sub_022425D4             ; 0224AFD4 7eddffeb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224AFD8 04009fe5
	bl       Thunk_02246874           ; 0224AFDC 24eeffeb
	pop      {r3, pc}                 ; 0224AFE0 0880bde8
	; func pointer -> Sub_0224AFE8
	.word    0x0224AFE8          ; 0224AFE4


Sub_0224AFE8::
; General logic (not yet identified)
; arm at 0x0224AFE8, 0x14 bytes
; calls: Sub_0224AFFC, Sub_0224B218, Sub_0224B444
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224AFE8 08402de9
	bl       Sub_0224AFFC             ; 0224AFEC 020000eb
	bl       Sub_0224B218             ; 0224AFF0 880000eb
	bl       Sub_0224B444             ; 0224AFF4 120100eb
	pop      {r3, pc}                 ; 0224AFF8 0880bde8


Sub_0224AFFC::
; Contains a loop
; arm at 0x0224AFFC, 0x21C bytes
; calls: Sub_0225C3A0, Sub_02242578, Sub_0224BCC0, Sub_0225C4B0, Sub_022559E0, Sub_0225C258, Sub_02254404, Sub_0225C298 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0224AFFC f8402de9
	ldr      r5, [pc, #0x204]         ; 0224B000 04529fe5
	mov      r4, #0                   ; 0224B004 0040a0e3
	ldr      r1, [r5, #4]             ; 0224B008 041095e5
	ldr      r0, [r1, #0x38]          ; 0224B00C 380091e5
	cmp      r0, #0                   ; 0224B010 000050e3
	ldrbeq   r0, [r1, #0x57]          ; 0224B014 5700d105
	cmpeq    r0, #0                   ; 0224B018 00005003
	popne    {r3, r4, r5, r6, r7, pc} ; 0224B01C f880bd18
	; ptr 0x02260498
	ldr      r0, [pc, #0x1e8]         ; 0224B020 e8019fe5
	bl       Sub_0225C3A0             ; 0224B024 dd4400eb
	cmp      r0, #0                   ; 0224B028 000050e3
	beq      .loc_0224B084            ; 0224B02C 1400000a
	ldr      r0, [r5, #4]             ; 0224B030 040095e5
	mvn      r1, #0                   ; 0224B034 0010e0e3
	; ptr 0x0225FF40
	ldr      r6, [pc, #0x1d4]         ; 0224B038 d4619fe5
	strb     r1, [r0, #0x50]          ; 0224B03C 5010c0e5
	mov      r7, r4                   ; 0224B040 0470a0e1
.loc_0224B044:
	add      r0, r6, r7, lsl #3       ; 0224B044 870186e0
	bl       Sub_0225C3A0             ; 0224B048 d44400eb
	cmp      r0, #0                   ; 0224B04C 000050e3
	beq      .loc_0224B078            ; 0224B050 0800000a
	cmp      r7, #4                   ; 0224B054 040057e3
	ldrlt    r0, [r5, #4]             ; 0224B058 040095b5
	strblt   r7, [r0, #0x50]          ; 0224B05C 5070c0b5
	blt      .loc_0224B084            ; 0224B060 070000ba
	mov      r0, #1                   ; 0224B064 0100a0e3
	bl       Sub_02242578             ; 0224B068 42ddffeb
	strb     r7, [r5]                 ; 0224B06C 0070c5e5
	bl       Sub_0224BCC0             ; 0224B070 120300eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0224B074 f880bde8
.loc_0224B078:
	add      r7, r7, #1               ; 0224B078 017087e2
	cmp      r7, #5                   ; 0224B07C 050057e3
	blo      .loc_0224B044            ; 0224B080 efffff3a
.loc_0224B084:
	; ptr 0x02260498
	ldr      r0, [pc, #0x184]         ; 0224B084 84019fe5
	bl       Sub_0225C4B0             ; 0224B088 084500eb
	cmp      r0, #0                   ; 0224B08C 000050e3
	beq      .loc_0224B0F4            ; 0224B090 1700000a
	; ptr 0x0225FF40
	ldr      r6, [pc, #0x178]         ; 0224B094 78619fe5
	mov      r7, #0                   ; 0224B098 0070a0e3
.loc_0224B09C:
	add      r0, r6, r7, lsl #3       ; 0224B09C 870186e0
	bl       Sub_0225C4B0             ; 0224B0A0 024500eb
	cmp      r0, #0                   ; 0224B0A4 000050e3
	beq      .loc_0224B0E8            ; 0224B0A8 0e00000a
	ldr      r1, [r5, #4]             ; 0224B0AC 041095e5
	ldrsb    r0, [r1, #0x50]          ; 0224B0B0 d005d1e1
	cmp      r0, r7                   ; 0224B0B4 070050e1
	bne      .loc_0224B0F4            ; 0224B0B8 0d00001a
	ldrb     r0, [r1, #0x51]          ; 0224B0BC 5100d1e5
	cmp      r7, r0                   ; 0224B0C0 000057e1
	blt      .loc_0224B0D4            ; 0224B0C4 020000ba
	mov      r0, #9                   ; 0224B0C8 0900a0e3
	bl       Sub_022559E0             ; 0224B0CC 432a00eb
	b        .loc_0224B0F4            ; 0224B0D0 070000ea
.loc_0224B0D4:
	mov      r0, #1                   ; 0224B0D4 0100a0e3
	bl       Sub_02242578             ; 0224B0D8 26ddffeb
	strb     r7, [r5]                 ; 0224B0DC 0070c5e5
	bl       Sub_0224BCC0             ; 0224B0E0 f60200eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0224B0E4 f880bde8
.loc_0224B0E8:
	add      r7, r7, #1               ; 0224B0E8 017087e2
	cmp      r7, #4                   ; 0224B0EC 040057e3
	blt      .loc_0224B09C            ; 0224B0F0 e9ffffba
.loc_0224B0F4:
	mov      r7, #1                   ; 0224B0F4 0170a0e3
	mov      r0, r7                   ; 0224B0F8 0700a0e1
	bl       Sub_0225C258             ; 0224B0FC 554400eb
	cmp      r0, #0                   ; 0224B100 000050e3
	beq      .loc_0224B118            ; 0224B104 0300000a
	mov      r0, r7                   ; 0224B108 0700a0e1
	bl       Sub_02242578             ; 0224B10C 19ddffeb
	bl       Sub_02254404             ; 0224B110 bb2400eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0224B114 f880bde8
.loc_0224B118:
	mov      r0, #2                   ; 0224B118 0200a0e3
	bl       Sub_0225C258             ; 0224B11C 4d4400eb
	cmp      r0, #0                   ; 0224B120 000050e3
	beq      .loc_0224B134            ; 0224B124 0200000a
	mov      r0, #0                   ; 0224B128 0000a0e3
	bl       Sub_02242578             ; 0224B12C 11ddffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 0224B130 f880bde8
.loc_0224B134:
	mov      r6, #0x200               ; 0224B134 026ca0e3
	mov      r0, r6                   ; 0224B138 0600a0e1
	bl       Sub_0225C298             ; 0224B13C 554400eb
	cmp      r0, #0                   ; 0224B140 000050e3
	beq      .loc_0224B150            ; 0224B144 0100000a
	bl       Sub_0224BEBC             ; 0224B148 5b0300eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0224B14C f880bde8
.loc_0224B150:
	mov      r0, r6                   ; 0224B150 0600a0e1
	bl       Sub_0225C2D8             ; 0224B154 5f4400eb
	cmp      r0, #0                   ; 0224B158 000050e3
	ldrne    r0, [r5, #4]             ; 0224B15C 04009515
	strbne   r4, [r0, #0x59]          ; 0224B160 5940c015
	popne    {r3, r4, r5, r6, r7, pc} ; 0224B164 f880bd18
	mov      r6, #0x100               ; 0224B168 016ca0e3
	mov      r0, r6                   ; 0224B16C 0600a0e1
	bl       Sub_0225C298             ; 0224B170 484400eb
	cmp      r0, #0                   ; 0224B174 000050e3
	beq      .loc_0224B184            ; 0224B178 0100000a
	bl       Sub_0224BE50             ; 0224B17C 330300eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0224B180 f880bde8
.loc_0224B184:
	mov      r0, r6                   ; 0224B184 0600a0e1
	bl       Sub_0225C2D8             ; 0224B188 524400eb
	cmp      r0, #0                   ; 0224B18C 000050e3
	ldrne    r0, [r5, #4]             ; 0224B190 04009515
	strbne   r4, [r0, #0x59]          ; 0224B194 5940c015
	popne    {r3, r4, r5, r6, r7, pc} ; 0224B198 f880bd18
	mov      r6, #0x40                ; 0224B19C 4060a0e3
	mov      r0, r6                   ; 0224B1A0 0600a0e1
	bl       Sub_0225C298             ; 0224B1A4 3b4400eb
	cmp      r0, #0                   ; 0224B1A8 000050e3
	beq      .loc_0224B1BC            ; 0224B1AC 0200000a
	mov      r0, r7                   ; 0224B1B0 0700a0e1
	bl       Sub_0224BD0C             ; 0224B1B4 d40200eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0224B1B8 f880bde8
.loc_0224B1BC:
	mov      r0, r6                   ; 0224B1BC 0600a0e1
	bl       Sub_0225C2D8             ; 0224B1C0 444400eb
	cmp      r0, #0                   ; 0224B1C4 000050e3
	ldrne    r0, [r5, #4]             ; 0224B1C8 04009515
	strbne   r4, [r0, #0x59]          ; 0224B1CC 5940c015
	popne    {r3, r4, r5, r6, r7, pc} ; 0224B1D0 f880bd18
	mov      r6, #0x80                ; 0224B1D4 8060a0e3
	mov      r0, r6                   ; 0224B1D8 0600a0e1
	bl       Sub_0225C298             ; 0224B1DC 2d4400eb
	cmp      r0, #0                   ; 0224B1E0 000050e3
	beq      .loc_0224B1F4            ; 0224B1E4 0200000a
	mov      r0, #3                   ; 0224B1E8 0300a0e3
	bl       Sub_0224BD0C             ; 0224B1EC c60200eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0224B1F0 f880bde8
.loc_0224B1F4:
	mov      r0, r6                   ; 0224B1F4 0600a0e1
	bl       Sub_0225C2D8             ; 0224B1F8 364400eb
	cmp      r0, #0                   ; 0224B1FC 000050e3
	ldrne    r0, [r5, #4]             ; 0224B200 04009515
	strbne   r4, [r0, #0x59]          ; 0224B204 5940c015
	pop      {r3, r4, r5, r6, r7, pc} ; 0224B208 f880bde8
	.word    0x02263FD8          ; 0224B20C
	.word    0x02260498          ; 0224B210
	.word    0x0225FF40          ; 0224B214


Sub_0224B218::
; Uses multiply instructions
; arm at 0x0224B218, 0x22C bytes
; calls: Sub_022543CC, Sub_022425EC, Sub_02242FF8, Sub_022543B8, Sub_0224B7D0, Sub_022425D4, Sub_022559E0, Sub_0224BCC0 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224B218 38402de9
	ldr      r4, [pc, #0x214]         ; 0224B21C 14429fe5
	ldr      r1, [r4, #4]             ; 0224B220 041094e5
	ldr      r0, [r1, #0x38]          ; 0224B224 380091e5
	cmp      r0, #0                   ; 0224B228 000050e3
	popne    {r3, r4, r5, pc}         ; 0224B22C 3880bd18
	ldrb     r0, [r1, #0x55]          ; 0224B230 5500d1e5
	cmp      r0, #0                   ; 0224B234 000050e3
	subne    r0, r0, #1               ; 0224B238 01004012
	strbne   r0, [r1, #0x55]          ; 0224B23C 5500c115
	bl       Sub_022543CC             ; 0224B240 612400eb
	cmp      r0, #7                   ; 0224B244 070050e3
	addls    pc, pc, r0, lsl #2       ; 0224B248 00f18f90
	pop      {r3, r4, r5, pc}         ; 0224B24C 3880bde8
.loc_0224B250:
	pop      {r3, r4, r5, pc}         ; 0224B250 3880bde8
.loc_0224B254:
	b        .loc_0224B270            ; 0224B254 050000ea
.loc_0224B258:
	b        .loc_0224B284            ; 0224B258 090000ea
.loc_0224B25C:
	b        .loc_0224B2C8            ; 0224B25C 190000ea
.loc_0224B260:
	b        .loc_0224B360            ; 0224B260 3e0000ea
.loc_0224B264:
	b        .loc_0224B428            ; 0224B264 6f0000ea
.loc_0224B268:
	b        .loc_0224B3BC            ; 0224B268 530000ea
.loc_0224B26C:
	b        .loc_0224B428            ; 0224B26C 6d0000ea
.loc_0224B270:
	ldr      r0, [r4, #4]             ; 0224B270 040094e5
	mov      r1, #1                   ; 0224B274 0110a0e3
	strb     r1, [r0, #0x57]          ; 0224B278 5710c0e5
	bl       Sub_022425EC             ; 0224B27C dadcffeb
	pop      {r3, r4, r5, pc}         ; 0224B280 3880bde8
.loc_0224B284:
	ldr      r0, [r4, #4]             ; 0224B284 040094e5
	ldrb     r0, [r0, #0x55]          ; 0224B288 5500d0e5
	cmp      r0, #0                   ; 0224B28C 000050e3
	popne    {r3, r4, r5, pc}         ; 0224B290 3880bd18
	bl       Sub_02242FF8             ; 0224B294 57dfffeb
	bl       Sub_022543B8             ; 0224B298 462400eb
	ldr      r1, [r4, #4]             ; 0224B29C 041094e5
	ldrh     r2, [r1, #0x40]          ; 0224B2A0 b024d1e1
	ldrb     r1, [r1, #0x53]          ; 0224B2A4 5310d1e5
	mul      r0, r2, r0               ; 0224B2A8 920000e0
	bl       Math_020012B8            ; 0224B2AC 01d8f6eb
	strh     r0, [r4, #2]             ; 0224B2B0 b200c4e1
	bl       Sub_0224B7D0             ; 0224B2B4 450100eb
	ldr      r0, [r4, #4]             ; 0224B2B8 040094e5
	mov      r1, #4                   ; 0224B2BC 0410a0e3
	strb     r1, [r0, #0x55]          ; 0224B2C0 5510c0e5
	pop      {r3, r4, r5, pc}         ; 0224B2C4 3880bde8
.loc_0224B2C8:
	ldr      r0, [r4, #4]             ; 0224B2C8 040094e5
	mov      r5, #0                   ; 0224B2CC 0050a0e3
	strb     r5, [r0, #0x57]          ; 0224B2D0 5750c0e5
	bl       Sub_022425D4             ; 0224B2D4 bedcffeb
	bl       Sub_022543B8             ; 0224B2D8 362400eb
	ldr      r1, [r4, #4]             ; 0224B2DC 041094e5
	ldrh     r2, [r1, #0x40]          ; 0224B2E0 b024d1e1
	ldrb     r1, [r1, #0x53]          ; 0224B2E4 5310d1e5
	mul      r0, r2, r0               ; 0224B2E8 920000e0
	bl       Math_020012B8            ; 0224B2EC f1d7f6eb
	strh     r0, [r4, #2]             ; 0224B2F0 b200c4e1
	mov      r0, #0x13                ; 0224B2F4 1300a0e3
	bl       Sub_022559E0             ; 0224B2F8 b82900eb
	bl       Sub_0224B7D0             ; 0224B2FC 330100eb
	ldrh     r0, [r4, #2]             ; 0224B300 b200d4e1
	mov      r1, #0x1c                ; 0224B304 1c10a0e3
	bl       Math_020012F4            ; 0224B308 f9d7f6eb
	cmp      r0, #0                   ; 0224B30C 000050e3
	bne      .loc_0224B31C            ; 0224B310 0100001a
	bl       Sub_0224BCC0             ; 0224B314 690200eb
	pop      {r3, r4, r5, pc}         ; 0224B318 3880bde8
.loc_0224B31C:
	cmp      r0, #0xe                 ; 0224B31C 0e0050e3
	mov      r3, #0x78                ; 0224B320 7830a0e3
	bge      .loc_0224B344            ; 0224B324 060000aa
	; func pointer
	ldr      r1, [pc, #0x10c]         ; 0224B328 0c119fe5
	mov      r0, r5                   ; 0224B32C 0500a0e1
	mov      r2, r5                   ; 0224B330 0520a0e1
	bl       Sub_0225D0B4             ; 0224B334 5e4700eb
	ldr      r1, [r4, #4]             ; 0224B338 041094e5
	str      r0, [r1, #0x38]          ; 0224B33C 380081e5
	pop      {r3, r4, r5, pc}         ; 0224B340 3880bde8
.loc_0224B344:
	; func pointer
	ldr      r1, [pc, #0xf4]          ; 0224B344 f4109fe5
	mov      r0, r5                   ; 0224B348 0500a0e1
	mov      r2, r5                   ; 0224B34C 0520a0e1
	bl       Sub_0225D0B4             ; 0224B350 574700eb
	ldr      r1, [r4, #4]             ; 0224B354 041094e5
	str      r0, [r1, #0x38]          ; 0224B358 380081e5
	pop      {r3, r4, r5, pc}         ; 0224B35C 3880bde8
.loc_0224B360:
	ldrh     r0, [r4, #2]             ; 0224B360 b200d4e1
	cmp      r0, #0                   ; 0224B364 000050e3
	bne      .loc_0224B394            ; 0224B368 0900001a
	ldr      r0, [r4, #4]             ; 0224B36C 040094e5
	ldrb     r0, [r0, #0x58]          ; 0224B370 5800d0e5
	cmp      r0, #0                   ; 0224B374 000050e3
	popne    {r3, r4, r5, pc}         ; 0224B378 3880bd18
	mov      r0, #9                   ; 0224B37C 0900a0e3
	bl       Sub_022559E0             ; 0224B380 962900eb
	ldr      r0, [r4, #4]             ; 0224B384 040094e5
	mov      r1, #1                   ; 0224B388 0110a0e3
	strb     r1, [r0, #0x58]          ; 0224B38C 5810c0e5
	pop      {r3, r4, r5, pc}         ; 0224B390 3880bde8
.loc_0224B394:
	mov      r0, #0x13                ; 0224B394 1300a0e3
	bl       Sub_022559E0             ; 0224B398 902900eb
	mov      r0, #0                   ; 0224B39C 0000a0e3
	; func pointer
	ldr      r1, [pc, #0x94]          ; 0224B3A0 94109fe5
	mov      r2, r0                   ; 0224B3A4 0020a0e1
	mov      r3, #0x78                ; 0224B3A8 7830a0e3
	bl       Sub_0225D0B4             ; 0224B3AC 404700eb
	ldr      r1, [r4, #4]             ; 0224B3B0 041094e5
	str      r0, [r1, #0x38]          ; 0224B3B4 380081e5
	pop      {r3, r4, r5, pc}         ; 0224B3B8 3880bde8
.loc_0224B3BC:
	ldr      r2, [r4, #4]             ; 0224B3BC 042094e5
	ldrb     r0, [r2, #0x51]          ; 0224B3C0 5100d2e5
	cmp      r0, #4                   ; 0224B3C4 040050e3
	bls      .loc_0224B3DC            ; 0224B3C8 0300009a
	ldrh     r1, [r4, #2]             ; 0224B3CC b210d4e1
	ldrh     r0, [r2, #0x40]          ; 0224B3D0 b004d2e1
	cmp      r1, r0                   ; 0224B3D4 000051e1
	bne      .loc_0224B400            ; 0224B3D8 0800001a
.loc_0224B3DC:
	ldrb     r0, [r2, #0x58]          ; 0224B3DC 5800d2e5
	cmp      r0, #0                   ; 0224B3E0 000050e3
	popne    {r3, r4, r5, pc}         ; 0224B3E4 3880bd18
	mov      r0, #9                   ; 0224B3E8 0900a0e3
	bl       Sub_022559E0             ; 0224B3EC 7b2900eb
	ldr      r0, [r4, #4]             ; 0224B3F0 040094e5
	mov      r1, #1                   ; 0224B3F4 0110a0e3
	strb     r1, [r0, #0x58]          ; 0224B3F8 5810c0e5
	pop      {r3, r4, r5, pc}         ; 0224B3FC 3880bde8
.loc_0224B400:
	mov      r0, #0x13                ; 0224B400 1300a0e3
	bl       Sub_022559E0             ; 0224B404 752900eb
	mov      r0, #0                   ; 0224B408 0000a0e3
	; func pointer
	ldr      r1, [pc, #0x2c]          ; 0224B40C 2c109fe5
	mov      r2, r0                   ; 0224B410 0020a0e1
	mov      r3, #0x78                ; 0224B414 7830a0e3
	bl       Sub_0225D0B4             ; 0224B418 254700eb
	ldr      r1, [r4, #4]             ; 0224B41C 041094e5
	str      r0, [r1, #0x38]          ; 0224B420 380081e5
	pop      {r3, r4, r5, pc}         ; 0224B424 3880bde8
.loc_0224B428:
	ldr      r0, [r4, #4]             ; 0224B428 040094e5
	mov      r1, #0                   ; 0224B42C 0010a0e3
	strb     r1, [r0, #0x58]          ; 0224B430 5810c0e5
	pop      {r3, r4, r5, pc}         ; 0224B434 3880bde8
	.word    0x02263FD8          ; 0224B438
	; func pointer -> Sub_0224BB20
	.word    0x0224BB20          ; 0224B43C
	; func pointer -> Sub_0224BBD8
	.word    0x0224BBD8          ; 0224B440


Sub_0224B444::
; Uses multiply instructions
; arm at 0x0224B444, 0x114 bytes
; calls: Sub_02242564, Sub_022559E0, Sub_0224BF3C, Sub_02254404, Sub_022425EC, Display_02256C3C, Thunk_02246874
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0224B444 18402de9
	sub      sp, sp, #4               ; 0224B448 04d04de2
	ldr      r4, [pc, #0xf8]          ; 0224B44C f8409fe5
	ldr      r1, [r4, #4]             ; 0224B450 041094e5
	ldr      r0, [r1, #0x38]          ; 0224B454 380091e5
	cmp      r0, #0                   ; 0224B458 000050e3
	ldrbeq   r0, [r1, #0x57]          ; 0224B45C 5700d105
	cmpeq    r0, #0                   ; 0224B460 00005003
	addne    sp, sp, #4               ; 0224B464 04d08d12
	popne    {r3, r4, pc}             ; 0224B468 1880bd18
	bl       Sub_02242564             ; 0224B46C 3cdcffeb
	cmp      r0, #0                   ; 0224B470 000050e3
	beq      .loc_0224B488            ; 0224B474 0300000a
	cmp      r0, #1                   ; 0224B478 010050e3
	beq      .loc_0224B490            ; 0224B47C 0300000a
	add      sp, sp, #4               ; 0224B480 04d08de2
	pop      {r3, r4, pc}             ; 0224B484 1880bde8
.loc_0224B488:
	mov      r0, #7                   ; 0224B488 0700a0e3
	b        .loc_0224B538            ; 0224B48C 290000ea
.loc_0224B490:
	ldrb     r0, [r4]                 ; 0224B490 0000d4e5
	cmp      r0, #4                   ; 0224B494 040050e3
	bne      .loc_0224B4B8            ; 0224B498 0600001a
	ldr      r1, [r4, #4]             ; 0224B49C 041094e5
	mov      r2, #1                   ; 0224B4A0 0120a0e3
	mov      r0, #6                   ; 0224B4A4 0600a0e3
	strb     r2, [r1, #0x54]          ; 0224B4A8 5420c1e5
	bl       Sub_022559E0             ; 0224B4AC 4b2900eb
	bl       Sub_0224BF3C             ; 0224B4B0 a10200eb
	b        .loc_0224B53C            ; 0224B4B4 200000ea
.loc_0224B4B8:
	ldrh     r0, [r4, #2]             ; 0224B4B8 b200d4e1
	mov      r1, #0x1c                ; 0224B4BC 1c10a0e3
	bl       Math_020012B8            ; 0224B4C0 7cd7f6eb
	ldrb     ip, [r4]                 ; 0224B4C4 00c0d4e5
	ldr      r3, [r4, #4]             ; 0224B4C8 043094e5
	mov      r1, #0x2a                ; 0224B4CC 2a10a0e3
	ldr      r2, [r3]                 ; 0224B4D0 002093e5
	add      ip, ip, r0               ; 0224B4D4 00c08ce0
	mla      r0, ip, r1, r2           ; 0224B4D8 9c2120e0
	ldrb     r0, [r0, #0x28]          ; 0224B4DC 2800d0e5
	cmp      r0, #2                   ; 0224B4E0 020050e3
	bne      .loc_0224B524            ; 0224B4E4 0e00001a
	mov      r0, #9                   ; 0224B4E8 0900a0e3
	bl       Sub_022559E0             ; 0224B4EC 3b2900eb
	bl       Sub_02254404             ; 0224B4F0 c32300eb
	bl       Sub_022425EC             ; 0224B4F4 3cdcffeb
	mov      r1, #1                   ; 0224B4F8 0110a0e3
	mov      r0, #0                   ; 0224B4FC 0000a0e3
	str      r0, [sp]                 ; 0224B500 00008de5
	mov      r2, r1                   ; 0224B504 0120a0e1
	mov      r0, #0xe                 ; 0224B508 0e00a0e3
	sub      r3, r1, #2               ; 0224B50C 023041e2
	bl       Display_02256C3C         ; 0224B510 c92d00eb
	; func pointer
	ldr      r0, [pc, #0x34]          ; 0224B514 34009fe5
	bl       Thunk_02246874           ; 0224B518 d5ecffeb
	add      sp, sp, #4               ; 0224B51C 04d08de2
	pop      {r3, r4, pc}             ; 0224B520 1880bde8
.loc_0224B524:
	mov      r0, #1                   ; 0224B524 0100a0e3
	strb     r0, [r3, #0x54]          ; 0224B528 5400c3e5
	ldr      r1, [r4, #4]             ; 0224B52C 041094e5
	mov      r0, #6                   ; 0224B530 0600a0e3
	strb     ip, [r1, #0x52]          ; 0224B534 52c0c1e5
.loc_0224B538:
	bl       Sub_022559E0             ; 0224B538 282900eb
.loc_0224B53C:
	; func pointer
	ldr      r0, [pc, #0x10]          ; 0224B53C 10009fe5
	bl       Thunk_02246874           ; 0224B540 cbecffeb
	add      sp, sp, #4               ; 0224B544 04d08de2
	pop      {r3, r4, pc}             ; 0224B548 1880bde8
	.word    0x02263FD8          ; 0224B54C
	; func pointer -> Sub_0224BF68
	.word    0x0224BF68          ; 0224B550
	; func pointer -> Sub_0224B558
	.word    0x0224B558          ; 0224B554


Sub_0224B558::
; General logic (not yet identified)
; arm at 0x0224B558, 0x20 bytes
; calls: Sub_022425EC, Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224B558 08402de9
	bl       Sub_022425EC             ; 0224B55C 22dcffeb
	mov      r0, #8                   ; 0224B560 0800a0e3
	bl       Sub_0225B1C4             ; 0224B564 163f00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224B568 04009fe5
	bl       Thunk_02246874           ; 0224B56C c0ecffeb
	pop      {r3, pc}                 ; 0224B570 0880bde8
	; func pointer -> Sub_0224B578
	.word    0x0224B578          ; 0224B574


Sub_0224B578::
; General logic (not yet identified)
; arm at 0x0224B578, 0x78 bytes
; calls: Sub_0225AFB4, Sub_02242534, Sub_022425EC, Display_0225AFD8, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224B578 38402de9
	mov      r0, #1                   ; 0224B57C 0100a0e3
	bl       Sub_0225AFB4             ; 0224B580 8b3e00eb
	cmp      r0, #0                   ; 0224B584 000050e3
	popne    {r3, r4, r5, pc}         ; 0224B588 3880bd18
	ldr      r0, [pc, #0x54]          ; 0224B58C 54009fe5
	ldr      r0, [r0, #4]             ; 0224B590 040090e5
	ldrb     r0, [r0, #0x54]          ; 0224B594 5400d0e5
	cmp      r0, #0                   ; 0224B598 000050e3
	beq      .loc_0224B5A8            ; 0224B59C 0100000a
	bl       Sub_02242534             ; 0224B5A0 e3dbffeb
	b        .loc_0224B5AC            ; 0224B5A4 000000ea
.loc_0224B5A8:
	bl       Sub_022425EC             ; 0224B5A8 0fdcffeb
.loc_0224B5AC:
	mov      r5, #3                   ; 0224B5AC 0350a0e3
	mov      r1, #1                   ; 0224B5B0 0110a0e3
	mov      r4, #8                   ; 0224B5B4 0840a0e3
	mov      r0, r5                   ; 0224B5B8 0500a0e1
	mov      r2, r1                   ; 0224B5BC 0120a0e1
	mov      r3, r4                   ; 0224B5C0 0430a0e1
	bl       Display_0225AFD8         ; 0224B5C4 833e00eb
	mov      r0, r5                   ; 0224B5C8 0500a0e1
	mov      r3, r4                   ; 0224B5CC 0430a0e1
	mov      r1, #0                   ; 0224B5D0 0010a0e3
	mov      r2, #0x1d                ; 0224B5D4 1d20a0e3
	bl       Display_0225AFD8         ; 0224B5D8 7e3e00eb
	; func pointer
	ldr      r0, [pc, #8]             ; 0224B5DC 08009fe5
	bl       Thunk_02246874           ; 0224B5E0 a3ecffeb
	pop      {r3, r4, r5, pc}         ; 0224B5E4 3880bde8
	.word    0x02263FD8          ; 0224B5E8
	; func pointer -> Display_0224B5F0
	.word    0x0224B5F0          ; 0224B5EC


Display_0224B5F0::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Uses multiply instructions
; Contains a loop
; arm at 0x0224B5F0, 0x1E0 bytes, class: display
; calls: Sub_0225AFB4, Sub_022425A8, Thunk_0225D178, Sub_0225C96C, Sub_0225B67C, Sub_02254380, Sub_02242FF8, Sub_02242B88 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0224B5F0 f8402de9
	mov      r6, #1                   ; 0224B5F4 0160a0e3
	mov      r0, r6                   ; 0224B5F8 0600a0e1
	bl       Sub_0225AFB4             ; 0224B5FC 6c3e00eb
	cmp      r0, #0                   ; 0224B600 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 0224B604 f880bd18
	mov      r4, #0                   ; 0224B608 0040a0e3
	mov      r0, r4                   ; 0224B60C 0400a0e1
	bl       Sub_0225AFB4             ; 0224B610 673e00eb
	cmp      r0, #0                   ; 0224B614 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 0224B618 f880bd18
	bl       Sub_022425A8             ; 0224B61C e1dbffeb
	cmp      r0, #0                   ; 0224B620 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 0224B624 f880bd08
	ldr      r5, [pc, #0x184]         ; 0224B628 84519fe5
	mov      r0, r6                   ; 0224B62C 0600a0e1
	ldr      r1, [r5, #4]             ; 0224B630 041095e5
	ldr      r1, [r1, #0x3c]          ; 0224B634 3c1091e5
	bl       Thunk_0225D178           ; 0224B638 ce4600eb
.loc_0224B63C:
	ldr      r0, [r5, #4]             ; 0224B63C 040095e5
	add      r0, r0, r4, lsl #2       ; 0224B640 040180e0
	ldr      r0, [r0, #0x10]          ; 0224B644 100090e5
	cmp      r0, #0                   ; 0224B648 000050e3
	beq      .loc_0224B654            ; 0224B64C 0000000a
	bl       Sub_0225C96C             ; 0224B650 c54400eb
.loc_0224B654:
	ldr      r0, [r5, #4]             ; 0224B654 040095e5
	add      r0, r0, r4, lsl #2       ; 0224B658 040180e0
	ldr      r0, [r0, #0x24]          ; 0224B65C 240090e5
	cmp      r0, #0                   ; 0224B660 000050e3
	beq      .loc_0224B66C            ; 0224B664 0000000a
	bl       Sub_0225C96C             ; 0224B668 bf4400eb
.loc_0224B66C:
	add      r4, r4, #1               ; 0224B66C 014084e2
	cmp      r4, #5                   ; 0224B670 050054e3
	blt      .loc_0224B63C            ; 0224B674 f0ffffba
	ldr      r7, [pc, #0x134]         ; 0224B678 34719fe5
	ldr      r0, [r7, #4]             ; 0224B67C 040097e5
	ldr      r0, [r0, #0xc]           ; 0224B680 0c0090e5
	bl       Sub_0225B67C             ; 0224B684 fc3f00eb
	bl       Sub_02254380             ; 0224B688 3c2300eb
	bl       Sub_02242FF8             ; 0224B68C 59deffeb
	bl       Sub_02242B88             ; 0224B690 3cddffeb
	bl       Sub_022540F8             ; 0224B694 972200eb
	ldr      r0, [r7, #4]             ; 0224B698 040097e5
	ldr      r0, [r0, #4]             ; 0224B69C 040090e5
	bl       Sub_0225A69C             ; 0224B6A0 fd3b00eb
	ldr      r0, [r7, #4]             ; 0224B6A4 040097e5
	ldr      r0, [r0, #8]             ; 0224B6A8 080090e5
	bl       Sub_0225A69C             ; 0224B6AC fa3b00eb
	mov      r5, #1                   ; 0224B6B0 0150a0e3
	mov      r0, r5                   ; 0224B6B4 0500a0e1
	mov      r1, r5                   ; 0224B6B8 0510a0e1
	bl       GxDispLayersOff          ; 0224B6BC 004100eb
	mov      r4, #0                   ; 0224B6C0 0040a0e3
	mov      r0, r4                   ; 0224B6C4 0400a0e1
	mov      r1, #0x1d                ; 0224B6C8 1d10a0e3
	bl       GxDispLayersOff          ; 0224B6CC fc4000eb
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0xe0]          ; 0224B6D0 e0009fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r4, [r0]                 ; 0224B6D4 004080e5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r4, [r0, #8]             ; 0224B6D8 084080e5
	ldr      r2, [r7, #4]             ; 0224B6DC 042097e5
	ldrb     r0, [r2, #0x54]          ; 0224B6E0 5400d2e5
	cmp      r0, #0                   ; 0224B6E4 000050e3
	bne      .loc_0224B710            ; 0224B6E8 0800001a
	bl       Sub_02254984             ; 0224B6EC a42400eb
	bl       Sub_02254E38             ; 0224B6F0 d02500eb
	ldrb     r0, [r0, #0xf4]          ; 0224B6F4 f400d0e5
	bl       Sub_02255240             ; 0224B6F8 d02600eb
	mov      r1, r4                   ; 0224B6FC 0410a0e1
	mov      r0, #2                   ; 0224B700 0200a0e3
	bl       Sub_02246884             ; 0224B704 5eecffeb
	; func pointer
	ldr      r0, [pc, #0xac]          ; 0224B708 ac009fe5
	b        .loc_0224B7A4            ; 0224B70C 240000ea
.loc_0224B710:
	ldrb     r0, [r7]                 ; 0224B710 0000d7e5
	cmp      r0, #4                   ; 0224B714 040050e3
	bne      .loc_0224B734            ; 0224B718 0500001a
	bl       Sub_02254984             ; 0224B71C 982400eb
	mov      r0, r4                   ; 0224B720 0400a0e1
	mov      r1, r5                   ; 0224B724 0510a0e1
	bl       Sub_02246884             ; 0224B728 55ecffeb
	; func pointer
	ldr      r0, [pc, #0x8c]          ; 0224B72C 8c009fe5
	b        .loc_0224B7A4            ; 0224B730 1b0000ea
.loc_0224B734:
	ldrb     r1, [r2, #0x52]          ; 0224B734 5210d2e5
	ldr      r0, [r2]                 ; 0224B738 000092e5
	mov      r6, #0x2a                ; 0224B73C 2a60a0e3
	mla      r0, r1, r6, r0           ; 0224B740 910620e0
	bl       Sub_02254E74             ; 0224B744 ca2500eb
	mov      r0, r4                   ; 0224B748 0400a0e1
	mov      r1, r4                   ; 0224B74C 0410a0e1
	bl       Sub_02246884             ; 0224B750 4becffeb
	ldr      r0, [r7, #4]             ; 0224B754 040097e5
	ldrb     r1, [r0, #0x52]          ; 0224B758 5210d0e5
	ldr      r0, [r0]                 ; 0224B75C 000090e5
	mla      r0, r1, r6, r0           ; 0224B760 910620e0
	ldrb     r0, [r0, #0x28]          ; 0224B764 2800d0e5
	mov      r1, r5                   ; 0224B768 0510a0e1
	cmp      r0, #0                   ; 0224B76C 000050e3
	mov      r0, r4                   ; 0224B770 0400a0e1
	beq      .loc_0224B790            ; 0224B774 0500000a
	bl       Sub_02246884             ; 0224B778 41ecffeb
	mov      r0, r5                   ; 0224B77C 0500a0e1
	mov      r1, r5                   ; 0224B780 0510a0e1
	bl       Sub_022468C0             ; 0224B784 4decffeb
	; func pointer
	ldr      r0, [pc, #0x34]          ; 0224B788 34009fe5
	b        .loc_0224B7A4            ; 0224B78C 040000ea
.loc_0224B790:
	bl       Sub_02246884             ; 0224B790 3becffeb
	mov      r0, r4                   ; 0224B794 0400a0e1
	mov      r1, r5                   ; 0224B798 0510a0e1
	bl       Sub_022468C0             ; 0224B79C 47ecffeb
	; func pointer
	ldr      r0, [pc, #0x20]          ; 0224B7A0 20009fe5
.loc_0224B7A4:
	bl       Thunk_02246874           ; 0224B7A4 32ecffeb
	ldr      r0, [pc, #0x1c]          ; 0224B7A8 1c009fe5
	bl       Sub_0225BE6C             ; 0224B7AC ae4100eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0224B7B0 f880bde8
	.word    0x02263FD8          ; 0224B7B4
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000010          ; 0224B7B8
	; func pointer -> Sub_022523CC
	.word    0x022523CC          ; 0224B7BC
	; func pointer -> Sub_022511B4
	.word    0x022511B4          ; 0224B7C0
	; func pointer -> Sub_0224BFBC
	.word    0x0224BFBC          ; 0224B7C4
	; func pointer -> Sub_02253240
	.word    0x02253240          ; 0224B7C8
	.word    0x02263FDC          ; 0224B7CC


Sub_0224B7D0::
; Contains a loop
; arm at 0x0224B7D0, 0xA4 bytes
; calls: Sub_0225B948, Sub_0224B874, Sub_0224B9DC, Sub_0225B9F8, Sub_0224BA68
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0224B7D0 f8402de9
	ldr      r4, [pc, #0x94]          ; 0224B7D4 94409fe5
	mov      r1, #0x1c                ; 0224B7D8 1c10a0e3
	ldrh     r0, [r4, #2]             ; 0224B7DC b200d4e1
	bl       Math_020012B8            ; 0224B7E0 b4d6f6eb
	ldr      r1, [r4, #4]             ; 0224B7E4 041094e5
	mov      r7, r0                   ; 0224B7E8 0070a0e1
	ldrb     r4, [r1, #0x51]          ; 0224B7EC 5140d1e5
	ldr      r0, [r1, #0xc]           ; 0224B7F0 0c0091e5
	mov      r1, #0                   ; 0224B7F4 0010a0e3
	bl       Sub_0225B948             ; 0224B7F8 524000eb
	cmp      r4, #5                   ; 0224B7FC 050054e3
	movgt    r4, #5                   ; 0224B800 0540a0c3
	mov      r5, r7                   ; 0224B804 0750a0e1
	cmp      r4, #0                   ; 0224B808 000054e3
	mov      r6, #0                   ; 0224B80C 0060a0e3
	ble      .loc_0224B830            ; 0224B810 060000da
.loc_0224B814:
	mov      r0, r5                   ; 0224B814 0500a0e1
	mov      r1, r6                   ; 0224B818 0610a0e1
	bl       Sub_0224B874             ; 0224B81C 140000eb
	add      r6, r6, #1               ; 0224B820 016086e2
	cmp      r6, r4                   ; 0224B824 040056e1
	add      r5, r5, #1               ; 0224B828 015085e2
	blt      .loc_0224B814            ; 0224B82C f8ffffba
.loc_0224B830:
	cmp      r4, #0                   ; 0224B830 000054e3
	mov      r5, #0                   ; 0224B834 0050a0e3
	ble      .loc_0224B858            ; 0224B838 060000da
.loc_0224B83C:
	mov      r0, r7                   ; 0224B83C 0700a0e1
	mov      r1, r5                   ; 0224B840 0510a0e1
	bl       Sub_0224B9DC             ; 0224B844 640000eb
	add      r5, r5, #1               ; 0224B848 015085e2
	cmp      r5, r4                   ; 0224B84C 040055e1
	add      r7, r7, #1               ; 0224B850 017087e2
	blt      .loc_0224B83C            ; 0224B854 f8ffffba
.loc_0224B858:
	ldr      r0, [pc, #0x10]          ; 0224B858 10009fe5
	ldr      r0, [r0, #4]             ; 0224B85C 040090e5
	ldr      r0, [r0, #0xc]           ; 0224B860 0c0090e5
	bl       Sub_0225B9F8             ; 0224B864 634000eb
	bl       Sub_0224BA68             ; 0224B868 7e0000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0224B86C f880bde8
	.word    0x02263FD8          ; 0224B870


Sub_0224B874::
; Uses multiply instructions
; Contains a loop
; arm at 0x0224B874, 0x168 bytes
; calls: Strlen_0225CC34, Sub_0225B7E4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0224B874 f8432de9
	sub      sp, sp, #0x30            ; 0224B878 30d04de2
	mov      r8, r0                   ; 0224B87C 0080a0e1
	mov      r0, #0x2a                ; 0224B880 2a00a0e3
	ldr      r5, [pc, #0x14c]         ; 0224B884 4c519fe5
	mul      r7, r8, r0               ; 0224B888 980007e0
	ldr      r0, [r5, #4]             ; 0224B88C 040095e5
	mov      r4, r1                   ; 0224B890 0140a0e1
	ldr      r0, [r0]                 ; 0224B894 000090e5
	mov      r1, #0x20                ; 0224B898 2010a0e3
	add      r0, r0, r7               ; 0224B89C 070080e0
	bl       Strlen_0225CC34          ; 0224B8A0 e34400eb
	ldr      r2, [r5, #4]             ; 0224B8A4 042095e5
	mov      r1, #0x1c                ; 0224B8A8 1c10a0e3
	ldrb     r2, [r2, #0x51]          ; 0224B8AC 5120d2e5
	mul      r6, r4, r1               ; 0224B8B0 940106e0
	cmp      r8, r2                   ; 0224B8B4 020058e1
	mov      r5, r0                   ; 0224B8B8 0050a0e1
	addge    sp, sp, #0x30            ; 0224B8BC 30d08da2
	popge    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0224B8C0 f883bda8
	add      r0, sp, #0xc             ; 0224B8C4 0c008de2
	cmp      r5, #0x10                ; 0224B8C8 100055e3
	mov      r1, #0                   ; 0224B8CC 0010a0e3
	mov      r2, #0x22                ; 0224B8D0 2220a0e3
	addle    r6, r6, #6               ; 0224B8D4 066086d2
	bl       MiCpuFill8               ; 0224B8D8 aaf1f6eb
	mov      r8, r5                   ; 0224B8DC 0580a0e1
	cmp      r5, #0x10                ; 0224B8E0 100055e3
	movgt    r8, #0x10                ; 0224B8E4 1080a0c3
	cmp      r8, #0                   ; 0224B8E8 000058e3
	mov      r3, #0                   ; 0224B8EC 0030a0e3
	ble      .loc_0224B920            ; 0224B8F0 0a0000da
	ldr      r0, [pc, #0xdc]          ; 0224B8F4 dc009fe5
	ldr      r4, [r0, #4]             ; 0224B8F8 044090e5
	add      r0, sp, #0xc             ; 0224B8FC 0c008de2
.loc_0224B900:
	ldr      r2, [r4]                 ; 0224B900 002094e5
	lsl      r1, r3, #1               ; 0224B904 8310a0e1
	add      r2, r7, r2               ; 0224B908 022087e0
	ldrb     r2, [r3, r2]             ; 0224B90C 0220d3e7
	add      r3, r3, #1               ; 0224B910 013083e2
	cmp      r3, r8                   ; 0224B914 080053e1
	strh     r2, [r0, r1]             ; 0224B918 b12080e1
	blt      .loc_0224B900            ; 0224B91C f7ffffba
.loc_0224B920:
	mov      r1, #0xa                 ; 0224B920 0a10a0e3
	add      r4, sp, #0xc             ; 0224B924 0c408de2
	stm      sp, {r1, r4}             ; 0224B928 12008de8
	mov      r0, #1                   ; 0224B92C 0100a0e3
	ldr      sb, [pc, #0xa0]          ; 0224B930 a0909fe5
	str      r0, [sp, #8]             ; 0224B934 08008de5
	ldr      r0, [sb, #4]             ; 0224B938 040099e5
	mov      r2, r6                   ; 0224B93C 0620a0e1
	ldr      r0, [r0, #0xc]           ; 0224B940 0c0090e5
	mov      r3, #2                   ; 0224B944 0230a0e3
	bl       Sub_0225B7E4             ; 0224B948 a53f00eb
	cmp      r5, #0x10                ; 0224B94C 100055e3
	addle    sp, sp, #0x30            ; 0224B950 30d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0224B954 f883bdd8
	mov      r8, #0                   ; 0224B958 0080a0e3
	mov      r0, r4                   ; 0224B95C 0400a0e1
	mov      r1, r8                   ; 0224B960 0810a0e1
	mov      r2, #0x22                ; 0224B964 2220a0e3
	bl       MiCpuFill8               ; 0224B968 86f1f6eb
	sub      r2, r5, #0x10            ; 0224B96C 102045e2
	cmp      r2, #0                   ; 0224B970 000052e3
	ble      .loc_0224B9A0            ; 0224B974 090000da
	ldr      r3, [sb, #4]             ; 0224B978 043099e5
.loc_0224B97C:
	ldr      r1, [r3]                 ; 0224B97C 001093e5
	lsl      r0, r8, #1               ; 0224B980 8800a0e1
	add      r1, r7, r1               ; 0224B984 011087e0
	add      r1, r8, r1               ; 0224B988 011088e0
	ldrb     r1, [r1, #0x10]          ; 0224B98C 1010d1e5
	add      r8, r8, #1               ; 0224B990 018088e2
	cmp      r8, r2                   ; 0224B994 020058e1
	strh     r1, [r4, r0]             ; 0224B998 b01084e1
	blt      .loc_0224B97C            ; 0224B99C f6ffffba
.loc_0224B9A0:
	mov      r1, #0xa                 ; 0224B9A0 0a10a0e3
	add      r0, sp, #0xc             ; 0224B9A4 0c008de2
	str      r1, [sp]                 ; 0224B9A8 00108de5
	str      r0, [sp, #4]             ; 0224B9AC 04008de5
	mov      r2, #1                   ; 0224B9B0 0120a0e3
	str      r2, [sp, #8]             ; 0224B9B4 08208de5
	ldr      r0, [pc, #0x18]          ; 0224B9B8 18009fe5
	add      r2, r6, #0xc             ; 0224B9BC 0c2086e2
	ldr      r0, [r0, #4]             ; 0224B9C0 040090e5
	mov      r3, #2                   ; 0224B9C4 0230a0e3
	ldr      r0, [r0, #0xc]           ; 0224B9C8 0c0090e5
	bl       Sub_0225B7E4             ; 0224B9CC 843f00eb
	add      sp, sp, #0x30            ; 0224B9D0 30d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0224B9D4 f883bde8
	.word    0x02263FD8          ; 0224B9D8


Sub_0224B9DC::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0224B9DC, 0x8C bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0224B9DC 10402de9
	ldr      r3, [pc, #0x7c]          ; 0224B9E0 7c309fe5
	ldr      lr, [r3, #4]             ; 0224B9E4 04e093e5
	ldrb     r2, [lr, #0x51]          ; 0224B9E8 5120dee5
	cmp      r0, r2                   ; 0224B9EC 020050e1
	popge    {r4, pc}                 ; 0224B9F0 1080bda8
	mov      r2, #0x2a                ; 0224B9F4 2a20a0e3
	mul      r2, r0, r2               ; 0224B9F8 900202e0
	ldr      r0, [lr]                 ; 0224B9FC 00009ee5
	add      r4, lr, r1, lsl #2       ; 0224BA00 01418ee0
	add      r0, r0, r2               ; 0224BA04 020080e0
	ldrb     ip, [r0, #0x28]          ; 0224BA08 28c0d0e5
	ldr      r4, [r4, #0x10]          ; 0224BA0C 104094e5
	mov      r0, #0x400               ; 0224BA10 010ba0e3
	add      ip, lr, ip, lsl #1       ; 0224BA14 8cc08ee0
	ldrh     lr, [r4, #4]             ; 0224BA18 b4e0d4e1
	rsb      r0, r0, #0               ; 0224BA1C 000060e2
	ldrh     ip, [ip, #0x42]          ; 0224BA20 b2c4dce1
	and      lr, lr, r0               ; 0224BA24 00e00ee0
	orr      ip, lr, ip               ; 0224BA28 0cc08ee1
	strh     ip, [r4, #4]             ; 0224BA2C b4c0c4e1
	ldr      lr, [r3, #4]             ; 0224BA30 04e093e5
	ldr      r3, [lr]                 ; 0224BA34 00309ee5
	add      ip, lr, r1, lsl #2       ; 0224BA38 01c18ee0
	add      r1, r3, r2               ; 0224BA3C 021083e0
	ldrh     r1, [r1, #0x26]          ; 0224BA40 b612d1e1
	ldr      r3, [ip, #0x24]          ; 0224BA44 24309ce5
	add      r1, lr, r1, lsl #1       ; 0224BA48 81108ee0
	ldrh     r2, [r3, #4]             ; 0224BA4C b420d3e1
	ldrh     r1, [r1, #0x48]          ; 0224BA50 b814d1e1
	and      r0, r2, r0               ; 0224BA54 000002e0
	orr      r0, r0, r1               ; 0224BA58 010080e1
	strh     r0, [r3, #4]             ; 0224BA5C b400c3e1
	pop      {r4, pc}                 ; 0224BA60 1080bde8
	.word    0x02263FD8          ; 0224BA64


Sub_0224BA68::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224BA68, 0xB8 bytes
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0224BA68 70402de9
	ldr      r4, [pc, #0xa4]          ; 0224BA6C a4409fe5
	mov      r1, #0x1c                ; 0224BA70 1c10a0e3
	ldrh     r0, [r4, #2]             ; 0224BA74 b200d4e1
	bl       Math_020012F4            ; 0224BA78 1dd6f6eb
	ldr      r1, [r4, #4]             ; 0224BA7C 041094e5
	rsb      r0, r0, #0x36            ; 0224BA80 360060e2
	ldrb     r1, [r1, #0x51]          ; 0224BA84 5110d1e5
	mov      r2, #0                   ; 0224BA88 0020a0e3
	cmp      r1, #5                   ; 0224BA8C 050051e3
	movgt    r1, #5                   ; 0224BA90 0510a0c3
	cmp      r1, #0                   ; 0224BA94 000051e3
	ble      .loc_0224BB04            ; 0224BA98 190000da
	ldr      ip, [pc, #0x74]          ; 0224BA9C 74c09fe5
	ldr      r3, [pc, #0x74]          ; 0224BAA0 74309fe5
.loc_0224BAA4:
	ldr      r4, [ip, #4]             ; 0224BAA4 04409ce5
	sub      r5, r0, #2               ; 0224BAA8 025040e2
	add      r4, r4, r2, lsl #2       ; 0224BAAC 024184e0
	ldr      r6, [r4, #0x10]          ; 0224BAB0 106094e5
	add      r4, r0, #1               ; 0224BAB4 014080e2
	ldr      lr, [r6]                 ; 0224BAB8 00e096e5
	and      r5, r5, #0xff            ; 0224BABC ff5005e2
	and      lr, lr, r3               ; 0224BAC0 03e00ee0
	orr      r5, lr, r5               ; 0224BAC4 05508ee1
	orr      r5, r5, #0xb30000        ; 0224BAC8 b35885e3
	str      r5, [r6]                 ; 0224BACC 005086e5
	ldr      r5, [ip, #4]             ; 0224BAD0 04509ce5
	and      r4, r4, #0xff            ; 0224BAD4 ff4004e2
	add      r5, r5, r2, lsl #2       ; 0224BAD8 025185e0
	ldr      r5, [r5, #0x24]          ; 0224BADC 245095e5
	add      r2, r2, #1               ; 0224BAE0 012082e2
	ldr      lr, [r5]                 ; 0224BAE4 00e095e5
	cmp      r2, r1                   ; 0224BAE8 010052e1
	and      lr, lr, r3               ; 0224BAEC 03e00ee0
	orr      r4, lr, r4               ; 0224BAF0 04408ee1
	orr      r4, r4, #0xd20000        ; 0224BAF4 d24884e3
	str      r4, [r5]                 ; 0224BAF8 004085e5
	add      r0, r0, #0x1c            ; 0224BAFC 1c0080e2
	blt      .loc_0224BAA4            ; 0224BB00 e7ffffba
.loc_0224BB04:
	ldr      r0, [pc, #0xc]           ; 0224BB04 0c009fe5
	mov      r1, #1                   ; 0224BB08 0110a0e3
	ldr      r0, [r0, #4]             ; 0224BB0C 040090e5
	strb     r1, [r0, #0x56]          ; 0224BB10 5610c0e5
	pop      {r4, r5, r6, pc}         ; 0224BB14 7080bde8
	.word    0x02263FD8          ; 0224BB18
	.word    0xFE00FF00          ; 0224BB1C


Sub_0224BB20::
; Uses multiply instructions
; arm at 0x0224BB20, 0xB8 bytes
; calls: Sub_02254404, Sub_02242FF8, Sub_0224B7D0, Sub_0224BA68, Thunk_022543E0, Sub_022543EC, Sub_0224BCC0, Sub_0225D158
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0224BB20 70402de9
	mov      r4, r0                   ; 0224BB24 0040a0e1
	bl       Sub_02254404             ; 0224BB28 352200eb
	bl       Sub_02242FF8             ; 0224BB2C 31ddffeb
	ldr      r0, [pc, #0x9c]          ; 0224BB30 9c009fe5
	ldr      r5, [pc, #0x98]          ; 0224BB34 98509fe5
	ldrh     r1, [r0, #2]             ; 0224BB38 b210d0e1
	cmp      r1, #4                   ; 0224BB3C 040051e3
	subhi    r1, r1, #4               ; 0224BB40 04104182
	movls    r1, #0                   ; 0224BB44 0010a093
	strh     r1, [r0, #2]             ; 0224BB48 b210c0e1
	ldrh     r0, [r5, #2]             ; 0224BB4C b200d5e1
	mov      r1, #0x1c                ; 0224BB50 1c10a0e3
	bl       Math_020012F4            ; 0224BB54 e6d5f6eb
	mov      r6, r0                   ; 0224BB58 0060a0e1
	cmp      r6, #0x18                ; 0224BB5C 180056e3
	bne      .loc_0224BB6C            ; 0224BB60 0100001a
	bl       Sub_0224B7D0             ; 0224BB64 19ffffeb
	pop      {r4, r5, r6, pc}         ; 0224BB68 7080bde8
.loc_0224BB6C:
	ble      .loc_0224BB88            ; 0224BB6C 050000da
	ldrh     r1, [r5, #2]             ; 0224BB70 b210d5e1
	rsb      r0, r6, #0x1c            ; 0224BB74 1c0066e2
	lsl      r0, r0, #0x10            ; 0224BB78 0008a0e1
	add      r0, r1, r0, lsr #16      ; 0224BB7C 200881e0
	strh     r0, [r5, #2]             ; 0224BB80 b200c5e1
	mov      r6, #0                   ; 0224BB84 0060a0e3
.loc_0224BB88:
	bl       Sub_0224BA68             ; 0224BB88 b6ffffeb
	cmp      r6, #0                   ; 0224BB8C 000056e3
	popne    {r4, r5, r6, pc}         ; 0224BB90 7080bd18
	ldr      r5, [pc, #0x38]          ; 0224BB94 38509fe5
	ldr      r1, [r5, #4]             ; 0224BB98 041095e5
	ldrh     r2, [r5, #2]             ; 0224BB9C b220d5e1
	ldrb     r0, [r1, #0x53]          ; 0224BBA0 5300d1e5
	ldrh     r1, [r1, #0x40]          ; 0224BBA4 b014d1e1
	mul      r0, r2, r0               ; 0224BBA8 920000e0
	bl       Math_020012B8            ; 0224BBAC c1d5f6eb
	bl       Thunk_022543E0           ; 0224BBB0 0a2200eb
	bl       Sub_022543EC             ; 0224BBB4 0c2200eb
	bl       Sub_0224BCC0             ; 0224BBB8 400000eb
	ldr      r2, [r5, #4]             ; 0224BBBC 042095e5
	mov      r0, #0                   ; 0224BBC0 0000a0e3
	mov      r1, r4                   ; 0224BBC4 0410a0e1
	str      r0, [r2, #0x38]          ; 0224BBC8 380082e5
	bl       Sub_0225D158             ; 0224BBCC 614500eb
	pop      {r4, r5, r6, pc}         ; 0224BBD0 7080bde8
	.word    0x02263FD8          ; 0224BBD4


Sub_0224BBD8::
; Uses multiply instructions
; arm at 0x0224BBD8, 0x90 bytes
; calls: Sub_02254404, Sub_02242FF8, Sub_0224BA68, Sub_0224B7D0, Thunk_022543E0, Sub_022543EC, Sub_0224BCC0, Sub_0225D158
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224BBD8 38402de9
	mov      r4, r0                   ; 0224BBDC 0040a0e1
	bl       Sub_02254404             ; 0224BBE0 072200eb
	bl       Sub_02242FF8             ; 0224BBE4 03ddffeb
	ldr      r5, [pc, #0x74]          ; 0224BBE8 74509fe5
	mov      r1, #0x1c                ; 0224BBEC 1c10a0e3
	ldrh     r0, [r5, #2]             ; 0224BBF0 b200d5e1
	add      r0, r0, #4               ; 0224BBF4 040080e2
	strh     r0, [r5, #2]             ; 0224BBF8 b200c5e1
	ldrh     r0, [r5, #2]             ; 0224BBFC b200d5e1
	bl       Math_020012F4            ; 0224BC00 bbd5f6eb
	cmp      r0, #4                   ; 0224BC04 040050e3
	blt      .loc_0224BC14            ; 0224BC08 010000ba
	bl       Sub_0224BA68             ; 0224BC0C 95ffffeb
	pop      {r3, r4, r5, pc}         ; 0224BC10 3880bde8
.loc_0224BC14:
	ldrh     r1, [r5, #2]             ; 0224BC14 b210d5e1
	lsl      r0, r0, #0x10            ; 0224BC18 0008a0e1
	sub      r0, r1, r0, lsr #16      ; 0224BC1C 200841e0
	strh     r0, [r5, #2]             ; 0224BC20 b200c5e1
	bl       Sub_0224B7D0             ; 0224BC24 e9feffeb
	ldr      r1, [r5, #4]             ; 0224BC28 041095e5
	ldrh     r2, [r5, #2]             ; 0224BC2C b220d5e1
	ldrb     r0, [r1, #0x53]          ; 0224BC30 5300d1e5
	ldrh     r1, [r1, #0x40]          ; 0224BC34 b014d1e1
	mul      r0, r2, r0               ; 0224BC38 920000e0
	bl       Math_020012B8            ; 0224BC3C 9dd5f6eb
	bl       Thunk_022543E0           ; 0224BC40 e62100eb
	bl       Sub_022543EC             ; 0224BC44 e82100eb
	bl       Sub_0224BCC0             ; 0224BC48 1c0000eb
	ldr      r2, [r5, #4]             ; 0224BC4C 042095e5
	mov      r0, #0                   ; 0224BC50 0000a0e3
	mov      r1, r4                   ; 0224BC54 0410a0e1
	str      r0, [r2, #0x38]          ; 0224BC58 380082e5
	bl       Sub_0225D158             ; 0224BC5C 3d4500eb
	pop      {r3, r4, r5, pc}         ; 0224BC60 3880bde8
	.word    0x02263FD8          ; 0224BC64


Display_0224BC68::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Leaf function (calls nothing)
; arm at 0x0224BC68, 0x58 bytes, class: display
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0224BC68 10402de9
	ldr      r4, [pc, #0x40]          ; 0224BC6C 40409fe5
	ldr      r0, [r4, #4]             ; 0224BC70 040094e5
	ldrb     r0, [r0, #0x56]          ; 0224BC74 5600d0e5
	cmp      r0, #0                   ; 0224BC78 000050e3
	popeq    {r4, pc}                 ; 0224BC7C 1080bd08
	ldrh     r0, [r4, #2]             ; 0224BC80 b200d4e1
	mov      r1, #0x1c                ; 0224BC84 1c10a0e3
	bl       Math_020012F4            ; 0224BC88 99d5f6eb
	ldr      r1, [pc, #0x24]          ; 0224BC8C 24109fe5
	sub      r2, r0, #0x32            ; 0224BC90 322040e2
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x20]          ; 0224BC94 20009fe5
	and      r1, r1, r2, lsl #16      ; 0224BC98 021801e0
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r1, [r0]                 ; 0224BC9C 001080e5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r1, [r0, #8]             ; 0224BCA0 081080e5
	ldr      r0, [r4, #4]             ; 0224BCA4 040094e5
	mov      r1, #0                   ; 0224BCA8 0010a0e3
	strb     r1, [r0, #0x56]          ; 0224BCAC 5610c0e5
	pop      {r4, pc}                 ; 0224BCB0 1080bde8
	.word    0x02263FD8          ; 0224BCB4
	.word    0x01FF0000          ; 0224BCB8
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000010          ; 0224BCBC


Sub_0224BCC0::
; General logic (not yet identified)
; arm at 0x0224BCC0, 0x4C bytes
; calls: Sub_02242E6C
; called from 6 known site(s)
	.arm
	push     {r3, lr}                 ; 0224BCC0 08402de9
	ldr      r0, [pc, #0x30]          ; 0224BCC4 30009fe5
	; ptr 0x0225FF68
	ldr      r1, [pc, #0x30]          ; 0224BCC8 30109fe5
	ldrb     r2, [r0]                 ; 0224BCCC 0020d0e5
	; ptr 0x0225FF6A
	ldr      r3, [pc, #0x2c]          ; 0224BCD0 2c309fe5
	mov      r0, #2                   ; 0224BCD4 0200a0e3
	lsl      ip, r2, #3               ; 0224BCD8 82c1a0e1
	cmp      r2, #4                   ; 0224BCDC 040052e3
	; ptr 0x0225FF6C
	ldr      r2, [pc, #0x20]          ; 0224BCE0 20209fe5
	ldrh     r1, [r1, ip]             ; 0224BCE4 bc1091e1
	ldrh     r2, [r2, ip]             ; 0224BCE8 bc2092e1
	ldrh     r3, [r3, ip]             ; 0224BCEC bc3093e1
	movhs    r0, #3                   ; 0224BCF0 0300a023
	bl       Sub_02242E6C             ; 0224BCF4 5cdcffeb
	pop      {r3, pc}                 ; 0224BCF8 0880bde8
	.word    0x02263FD8          ; 0224BCFC
	.word    0x0225FF68          ; 0224BD00
	.word    0x0225FF6A          ; 0224BD04
	.word    0x0225FF6C          ; 0224BD08


Sub_0224BD0C::
; General logic (not yet identified)
; arm at 0x0224BD0C, 0x144 bytes
; calls: Sub_022559E0, Sub_0225D0B4, Sub_0224BEBC, Sub_0224B7D0, Thunk_022543E0, Sub_0224BCC0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0224BD0C 70402de9
	ldr      r5, [pc, #0x130]         ; 0224BD10 30519fe5
	mov      r6, #0                   ; 0224BD14 0060a0e3
	ldrb     r2, [r5]                 ; 0224BD18 0020d5e5
	mov      r4, #1                   ; 0224BD1C 0140a0e3
	cmp      r2, #4                   ; 0224BD20 040052e3
	addls    pc, pc, r2, lsl #2       ; 0224BD24 02f18f90
	b        .loc_0224BE04            ; 0224BD28 350000ea
.loc_0224BD2C:
	b        .loc_0224BD40            ; 0224BD2C 030000ea
.loc_0224BD30:
	b        .loc_0224BDA0            ; 0224BD30 1a0000ea
.loc_0224BD34:
	b        .loc_0224BDA0            ; 0224BD34 190000ea
.loc_0224BD38:
	b        .loc_0224BDCC            ; 0224BD38 230000ea
.loc_0224BD3C:
	b        .loc_0224BDE4            ; 0224BD3C 280000ea
.loc_0224BD40:
	cmp      r0, #1                   ; 0224BD40 010050e3
	bne      .loc_0224BD84            ; 0224BD44 0e00001a
	ldrh     r0, [r5, #2]             ; 0224BD48 b200d5e1
	cmp      r0, #0                   ; 0224BD4C 000050e3
	moveq    r0, #4                   ; 0224BD50 0400a003
	strbeq   r0, [r5]                 ; 0224BD54 0000c505
	beq      .loc_0224BE04            ; 0224BD58 2900000a
	mov      r0, #0x13                ; 0224BD5C 1300a0e3
	bl       Sub_022559E0             ; 0224BD60 1e2700eb
	mov      r0, r6                   ; 0224BD64 0600a0e1
	; func pointer
	ldr      r1, [pc, #0xdc]          ; 0224BD68 dc109fe5
	mov      r2, r0                   ; 0224BD6C 0020a0e1
	mov      r3, #0x78                ; 0224BD70 7830a0e3
	bl       Sub_0225D0B4             ; 0224BD74 ce4400eb
	ldr      r1, [r5, #4]             ; 0224BD78 041095e5
	str      r0, [r1, #0x38]          ; 0224BD7C 380081e5
	pop      {r4, r5, r6, pc}         ; 0224BD80 7080bde8
.loc_0224BD84:
	ldr      r0, [r5, #4]             ; 0224BD84 040095e5
	ldrb     r0, [r0, #0x51]          ; 0224BD88 5100d0e5
	cmp      r0, #1                   ; 0224BD8C 010050e3
	addhi    r0, r2, #1               ; 0224BD90 01008282
	strbhi   r0, [r5]                 ; 0224BD94 0000c585
	movls    r4, r6                   ; 0224BD98 0640a091
	b        .loc_0224BE04            ; 0224BD9C 180000ea
.loc_0224BDA0:
	cmp      r0, #1                   ; 0224BDA0 010050e3
	subeq    r0, r2, #1               ; 0224BDA4 01004202
	strbeq   r0, [r5]                 ; 0224BDA8 0000c505
	beq      .loc_0224BE04            ; 0224BDAC 1400000a
	ldr      r1, [r5, #4]             ; 0224BDB0 041095e5
	add      r0, r2, #1               ; 0224BDB4 010082e2
	ldrb     r1, [r1, #0x51]          ; 0224BDB8 5110d1e5
	cmp      r1, r0                   ; 0224BDBC 000051e1
	strbgt   r0, [r5]                 ; 0224BDC0 0000c5c5
	movle    r4, r6                   ; 0224BDC4 0640a0d1
	b        .loc_0224BE04            ; 0224BDC8 0d0000ea
.loc_0224BDCC:
	cmp      r0, #1                   ; 0224BDCC 010050e3
	subeq    r0, r2, #1               ; 0224BDD0 01004202
	strbeq   r0, [r5]                 ; 0224BDD4 0000c505
	beq      .loc_0224BE04            ; 0224BDD8 0900000a
	bl       Sub_0224BEBC             ; 0224BDDC 360000eb
	pop      {r4, r5, r6, pc}         ; 0224BDE0 7080bde8
.loc_0224BDE4:
	cmp      r0, #1                   ; 0224BDE4 010050e3
	moveq    r4, r6                   ; 0224BDE8 0640a001
	beq      .loc_0224BE04            ; 0224BDEC 0400000a
	strh     r6, [r5, #2]             ; 0224BDF0 b260c5e1
	strb     r6, [r5]                 ; 0224BDF4 0060c5e5
	bl       Sub_0224B7D0             ; 0224BDF8 74feffeb
	mov      r0, r6                   ; 0224BDFC 0600a0e1
	bl       Thunk_022543E0           ; 0224BE00 762100eb
.loc_0224BE04:
	cmp      r4, #0                   ; 0224BE04 000054e3
	bne      .loc_0224BE38            ; 0224BE08 0a00001a
	ldr      r4, [pc, #0x34]          ; 0224BE0C 34409fe5
	ldr      r0, [r4, #4]             ; 0224BE10 040094e5
	ldrb     r0, [r0, #0x59]          ; 0224BE14 5900d0e5
	cmp      r0, #0                   ; 0224BE18 000050e3
	popne    {r4, r5, r6, pc}         ; 0224BE1C 7080bd18
	mov      r0, #9                   ; 0224BE20 0900a0e3
	bl       Sub_022559E0             ; 0224BE24 ed2600eb
	ldr      r0, [r4, #4]             ; 0224BE28 040094e5
	mov      r1, #1                   ; 0224BE2C 0110a0e3
	strb     r1, [r0, #0x59]          ; 0224BE30 5910c0e5
	pop      {r4, r5, r6, pc}         ; 0224BE34 7080bde8
.loc_0224BE38:
	mov      r0, #8                   ; 0224BE38 0800a0e3
	bl       Sub_022559E0             ; 0224BE3C e72600eb
	bl       Sub_0224BCC0             ; 0224BE40 9effffeb
	pop      {r4, r5, r6, pc}         ; 0224BE44 7080bde8
	.word    0x02263FD8          ; 0224BE48
	; func pointer -> Sub_0224BB20
	.word    0x0224BB20          ; 0224BE4C


Sub_0224BE50::
; General logic (not yet identified)
; arm at 0x0224BE50, 0x6C bytes
; calls: Sub_022559E0, Sub_0225D0B4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0224BE50 10402de9
	ldr      r4, [pc, #0x58]          ; 0224BE54 58409fe5
	ldrh     r0, [r4, #2]             ; 0224BE58 b200d4e1
	cmp      r0, #0                   ; 0224BE5C 000050e3
	bne      .loc_0224BE8C            ; 0224BE60 0900001a
	ldr      r0, [r4, #4]             ; 0224BE64 040094e5
	ldrb     r0, [r0, #0x59]          ; 0224BE68 5900d0e5
	cmp      r0, #0                   ; 0224BE6C 000050e3
	popne    {r4, pc}                 ; 0224BE70 1080bd18
	mov      r0, #9                   ; 0224BE74 0900a0e3
	bl       Sub_022559E0             ; 0224BE78 d82600eb
	ldr      r0, [r4, #4]             ; 0224BE7C 040094e5
	mov      r1, #1                   ; 0224BE80 0110a0e3
	strb     r1, [r0, #0x59]          ; 0224BE84 5910c0e5
	pop      {r4, pc}                 ; 0224BE88 1080bde8
.loc_0224BE8C:
	mov      r0, #0x13                ; 0224BE8C 1300a0e3
	bl       Sub_022559E0             ; 0224BE90 d22600eb
	mov      r0, #0                   ; 0224BE94 0000a0e3
	; func pointer
	ldr      r1, [pc, #0x18]          ; 0224BE98 18109fe5
	mov      r2, r0                   ; 0224BE9C 0020a0e1
	mov      r3, #0x78                ; 0224BEA0 7830a0e3
	bl       Sub_0225D0B4             ; 0224BEA4 824400eb
	ldr      r1, [r4, #4]             ; 0224BEA8 041094e5
	str      r0, [r1, #0x38]          ; 0224BEAC 380081e5
	pop      {r4, pc}                 ; 0224BEB0 1080bde8
	.word    0x02263FD8          ; 0224BEB4
	; func pointer -> Sub_0224BB20
	.word    0x0224BB20          ; 0224BEB8


Sub_0224BEBC::
; General logic (not yet identified)
; arm at 0x0224BEBC, 0x80 bytes
; calls: Sub_022559E0, Sub_0225D0B4
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0224BEBC 10402de9
	ldr      r4, [pc, #0x6c]          ; 0224BEC0 6c409fe5
	ldr      r2, [r4, #4]             ; 0224BEC4 042094e5
	ldrh     r1, [r4, #2]             ; 0224BEC8 b210d4e1
	ldrh     r0, [r2, #0x40]          ; 0224BECC b004d2e1
	cmp      r1, r0                   ; 0224BED0 000051e1
	beq      .loc_0224BEE4            ; 0224BED4 0200000a
	ldrb     r0, [r2, #0x51]          ; 0224BED8 5100d2e5
	cmp      r0, #4                   ; 0224BEDC 040050e3
	bhi      .loc_0224BF0C            ; 0224BEE0 0900008a
.loc_0224BEE4:
	ldrb     r0, [r2, #0x59]          ; 0224BEE4 5900d2e5
	cmp      r0, #0                   ; 0224BEE8 000050e3
	popne    {r4, pc}                 ; 0224BEEC 1080bd18
	mov      r0, #9                   ; 0224BEF0 0900a0e3
	bl       Sub_022559E0             ; 0224BEF4 b92600eb
	ldr      r0, [pc, #0x34]          ; 0224BEF8 34009fe5
	mov      r1, #1                   ; 0224BEFC 0110a0e3
	ldr      r0, [r0, #4]             ; 0224BF00 040090e5
	strb     r1, [r0, #0x59]          ; 0224BF04 5910c0e5
	pop      {r4, pc}                 ; 0224BF08 1080bde8
.loc_0224BF0C:
	mov      r0, #0x13                ; 0224BF0C 1300a0e3
	bl       Sub_022559E0             ; 0224BF10 b22600eb
	mov      r0, #0                   ; 0224BF14 0000a0e3
	; func pointer
	ldr      r1, [pc, #0x18]          ; 0224BF18 18109fe5
	mov      r2, r0                   ; 0224BF1C 0020a0e1
	mov      r3, #0x78                ; 0224BF20 7830a0e3
	bl       Sub_0225D0B4             ; 0224BF24 624400eb
	ldr      r1, [r4, #4]             ; 0224BF28 041094e5
	str      r0, [r1, #0x38]          ; 0224BF2C 380081e5
	pop      {r4, pc}                 ; 0224BF30 1080bde8
	.word    0x02263FD8          ; 0224BF34
	; func pointer -> Sub_0224BBD8
	.word    0x0224BBD8          ; 0224BF38


Sub_0224BF3C::
; General logic (not yet identified)
; arm at 0x0224BF3C, 0x2C bytes
; calls: Sub_022541E4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0224BF3C 08402de9
	; ptr 0x0225FF34
	ldr      r1, [pc, #0x18]          ; 0224BF40 18109fe5
	ldr      r0, [pc, #0x18]          ; 0224BF44 18009fe5
	ldrb     r1, [r1]                 ; 0224BF48 0010d1e5
	ldr      r0, [r0, #4]             ; 0224BF4C 040090e5
	ldr      r0, [r0, #8]             ; 0224BF50 080090e5
	mov      r2, r1                   ; 0224BF54 0120a0e1
	bl       Sub_022541E4             ; 0224BF58 a12000eb
	pop      {r3, pc}                 ; 0224BF5C 0880bde8
	.word    0x0225FF34          ; 0224BF60
	.word    0x02263FD8          ; 0224BF64


Sub_0224BF68::
; General logic (not yet identified)
; arm at 0x0224BF68, 0x2C bytes
; calls: Sub_02256F9C, Sub_022559E0, Sub_02256F58, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224BF68 08402de9
	bl       Sub_02256F9C             ; 0224BF6C 0a2c00eb
	cmp      r0, #0                   ; 0224BF70 000050e3
	popne    {r3, pc}                 ; 0224BF74 0880bd18
	mov      r0, #6                   ; 0224BF78 0600a0e3
	bl       Sub_022559E0             ; 0224BF7C 972600eb
	bl       Sub_02256F58             ; 0224BF80 f42b00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224BF84 04009fe5
	bl       Thunk_02246874           ; 0224BF88 39eaffeb
	pop      {r3, pc}                 ; 0224BF8C 0880bde8
	; func pointer -> Sub_0224BF94
	.word    0x0224BF94          ; 0224BF90


Sub_0224BF94::
; General logic (not yet identified)
; arm at 0x0224BF94, 0x28 bytes
; calls: Sub_02256FB0, Sub_022425D4, Sub_022543EC, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224BF94 08402de9
	bl       Sub_02256FB0             ; 0224BF98 042c00eb
	cmp      r0, #0                   ; 0224BF9C 000050e3
	popne    {r3, pc}                 ; 0224BFA0 0880bd18
	bl       Sub_022425D4             ; 0224BFA4 8ad9ffeb
	bl       Sub_022543EC             ; 0224BFA8 0f2100eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224BFAC 04009fe5
	bl       Thunk_02246874           ; 0224BFB0 2feaffeb
	pop      {r3, pc}                 ; 0224BFB4 0880bde8
	; func pointer -> Sub_0224AFE8
	.word    0x0224AFE8          ; 0224BFB8


Sub_0224BFBC::
; General logic (not yet identified)
; arm at 0x0224BFBC, 0x120 bytes
; calls: Sub_0225BE48, Sub_022468D4, Sub_022550B8, Strlen_0225CC34, UiYbObjKb_0224C0DC, Sub_022430C4, UiJtNull_02242AB0, Sub_02242C64 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0224BFBC 30402de9
	sub      sp, sp, #0xc             ; 0224BFC0 0cd04de2
	; ptr 0x0225FFC4
	ldr      r1, [pc, #0x104]         ; 0224BFC4 04119fe5
	mov      r0, #0x2c                ; 0224BFC8 2c00a0e3
	ldrb     r3, [r1]                 ; 0224BFCC 0030d1e5
	ldrb     r2, [r1, #1]             ; 0224BFD0 0120d1e5
	mov      r1, #4                   ; 0224BFD4 0410a0e3
	strb     r3, [sp]                 ; 0224BFD8 0030cde5
	strb     r2, [sp, #1]             ; 0224BFDC 0120cde5
	bl       Sub_0225BE48             ; 0224BFE0 983f00eb
	ldr      r4, [pc, #0xe8]          ; 0224BFE4 e8409fe5
	add      r1, sp, #4               ; 0224BFE8 04108de2
	str      r0, [r4]                 ; 0224BFEC 000084e5
	add      r0, sp, #8               ; 0224BFF0 08008de2
	bl       Sub_022468D4             ; 0224BFF4 36eaffeb
	ldr      r0, [sp, #8]             ; 0224BFF8 08009de5
	cmp      r0, #0                   ; 0224BFFC 000050e3
	bne      .loc_0224C028            ; 0224C000 0800001a
	ldr      r0, [r4]                 ; 0224C004 000094e5
	add      r0, r0, #8               ; 0224C008 080080e2
	bl       Sub_022550B8             ; 0224C00C 292400eb
	ldr      r0, [r4]                 ; 0224C010 000094e5
	mov      r1, #0x20                ; 0224C014 2010a0e3
	add      r0, r0, #8               ; 0224C018 080080e2
	bl       Strlen_0225CC34          ; 0224C01C 044300eb
	ldr      r1, [r4]                 ; 0224C020 001094e5
	strb     r0, [r1, #0x29]          ; 0224C024 2900c1e5
.loc_0224C028:
	bl       UiYbObjKb_0224C0DC       ; 0224C028 2b0000eb
	ldr      r0, [sp, #8]             ; 0224C02C 08009de5
	add      r0, r0, #9               ; 0224C030 090080e2
	bl       Sub_022430C4             ; 0224C034 22dcffeb
	ldr      r0, [sp, #4]             ; 0224C038 04009de5
	cmp      r0, #1                   ; 0224C03C 010050e3
	bne      .loc_0224C050            ; 0224C040 0200001a
	mov      r0, #0x35                ; 0224C044 3500a0e3
	sub      r1, r0, #0x36            ; 0224C048 361040e2
	b        .loc_0224C060            ; 0224C04C 030000ea
.loc_0224C050:
	ldr      r2, [sp, #8]             ; 0224C050 08209de5
	add      r0, sp, #0               ; 0224C054 00008de2
	ldrb     r0, [r0, r2]             ; 0224C058 0200d0e7
	mvn      r1, #0                   ; 0224C05C 0010e0e3
.loc_0224C060:
	mov      r2, #0                   ; 0224C060 0020a0e3
	bl       UiJtNull_02242AB0        ; 0224C064 91daffeb
	mov      r0, #2                   ; 0224C068 0200a0e3
	bl       Sub_02242C64             ; 0224C06C fcdaffeb
	mov      r5, #0                   ; 0224C070 0050a0e3
	mov      r0, r5                   ; 0224C074 0500a0e1
	mov      r1, r5                   ; 0224C078 0510a0e1
	bl       Display_0225B48C         ; 0224C07C 023d00eb
	ldr      r4, [pc, #0x4c]          ; 0224C080 4c409fe5
	mov      r1, #0x3e                ; 0224C084 3e10a0e3
	ldr      r2, [r4]                 ; 0224C088 002094e5
	str      r0, [r2]                 ; 0224C08C 000082e5
	mov      r0, r5                   ; 0224C090 0500a0e1
	bl       Sub_0225AD9C             ; 0224C094 403b00eb
	ldr      r1, [r4]                 ; 0224C098 001094e5
	str      r0, [r1, #4]             ; 0224C09C 040081e5
	ldr      r0, [r4]                 ; 0224C0A0 000094e5
	ldr      r1, [r0, #4]             ; 0224C0A4 041090e5
	ldrh     r0, [r1, #4]             ; 0224C0A8 b400d1e1
	bic      r0, r0, #0xc00           ; 0224C0AC 030bc0e3
	orr      r0, r0, #0xc00           ; 0224C0B0 030b80e3
	strh     r0, [r1, #4]             ; 0224C0B4 b400c1e1
	bl       Sub_0224C758             ; 0224C0B8 a60100eb
	bl       Sub_0224C664             ; 0224C0BC 680100eb
	; func pointer
	ldr      r0, [pc, #0x10]          ; 0224C0C0 10009fe5
	bl       Thunk_02246874           ; 0224C0C4 eae9ffeb
	add      sp, sp, #0xc             ; 0224C0C8 0cd08de2
	pop      {r4, r5, pc}             ; 0224C0CC 3080bde8
	.word    0x0225FFC4          ; 0224C0D0
	.word    0x02263FE0          ; 0224C0D4
	; func pointer -> Display_0224C198
	.word    0x0224C198          ; 0224C0D8


UiYbObjKb_0224C0DC::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/ybObjKb.ncl.l" | "char/jbBgStep3.ncg.l" | "char/ybBgStep3.ncl.l"
; arm at 0x0224C0DC, 0xBC bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0224C0DC 08402de9
	; string "char/ybObjKb.ncl.l"
	ldr      r0, [pc, #0x88]          ; 0224C0E0 88009fe5
	; func pointer
	ldr      r1, [pc, #0x88]          ; 0224C0E4 88109fe5
	bl       UiSub_02242C24           ; 0224C0E8 cddaffeb
	; string "char/jbBgStep3.ncg.l"
	ldr      r0, [pc, #0x84]          ; 0224C0EC 84009fe5
	; func pointer
	ldr      r1, [pc, #0x84]          ; 0224C0F0 84109fe5
	bl       UiSub_02242C24           ; 0224C0F4 cadaffeb
	; string "char/ybBgStep3.ncl.l"
	ldr      r0, [pc, #0x80]          ; 0224C0F8 80009fe5
	; func pointer
	ldr      r1, [pc, #0x80]          ; 0224C0FC 80109fe5
	bl       UiSub_02242C24           ; 0224C100 c7daffeb
	; string "char/xb4Edit.nsc.l"
	ldr      r0, [pc, #0x7c]          ; 0224C104 7c009fe5
	; func pointer
	ldr      r1, [pc, #0x7c]          ; 0224C108 7c109fe5
	bl       UiSub_02242C24           ; 0224C10C c4daffeb
	; HW: Engine B display regs
	ldr      r3, [pc, #0x78]          ; 0224C110 78309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x78]          ; 0224C114 78109fe5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 0224C118 b000d3e1
	sub      r2, r3, #0x1000          ; 0224C11C 012a43e2
	bic      r0, r0, #3               ; 0224C120 0300c0e3
	orr      r0, r0, #3               ; 0224C124 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 0224C128 b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 0224C12C b200d3e1
	bic      r0, r0, #3               ; 0224C130 0300c0e3
	orr      r0, r0, #3               ; 0224C134 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 0224C138 b200c3e1
	ldrh     r0, [r2]                 ; 0224C13C b000d2e1
	bic      r0, r0, #3               ; 0224C140 0300c0e3
	orr      r0, r0, #2               ; 0224C144 020080e3
	strh     r0, [r2]                 ; 0224C148 b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 0224C14C b000d1e1
	bic      r0, r0, #3               ; 0224C150 0300c0e3
	orr      r0, r0, #3               ; 0224C154 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 0224C158 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 0224C15C b200d1e1
	bic      r0, r0, #3               ; 0224C160 0300c0e3
	orr      r0, r0, #3               ; 0224C164 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 0224C168 b200c1e1
	pop      {r3, pc}                 ; 0224C16C 0880bde8
	; ptr to string "char/ybObjKb.ncl.l"
	.word    0x02260E68          ; 0224C170
	.word    0x02002500          ; 0224C174
	; ptr to string "char/jbBgStep3.ncg.l"
	.word    0x02260E7C          ; 0224C178
	.word    0x02002C80          ; 0224C17C
	; ptr to string "char/ybBgStep3.ncl.l"
	.word    0x02260E94          ; 0224C180
	.word    0x02002440          ; 0224C184
	; ptr to string "char/xb4Edit.nsc.l"
	.word    0x02260EAC          ; 0224C188
	.word    0x02002900          ; 0224C18C
	; HW: Engine B display regs
	.word    0x04001008          ; 0224C190
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 0224C194


Display_0224C198::
; General logic (not yet identified)
; arm at 0x0224C198, 0x68 bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0224C198 f0412de9
	mov      r7, #1                   ; 0224C19C 0170a0e3
	mov      r8, #2                   ; 0224C1A0 0280a0e3
	mov      r6, #8                   ; 0224C1A4 0860a0e3
	mov      r0, r8                   ; 0224C1A8 0800a0e1
	mov      r1, r7                   ; 0224C1AC 0710a0e1
	mov      r2, r7                   ; 0224C1B0 0720a0e1
	mov      r3, r6                   ; 0224C1B4 0630a0e1
	bl       Display_0225AFD8         ; 0224C1B8 863b00eb
	mov      r5, #0                   ; 0224C1BC 0050a0e3
	mov      r4, #0x15                ; 0224C1C0 1540a0e3
	mov      r0, r8                   ; 0224C1C4 0800a0e1
	mov      r1, r5                   ; 0224C1C8 0510a0e1
	mov      r2, r4                   ; 0224C1CC 0420a0e1
	mov      r3, r6                   ; 0224C1D0 0630a0e1
	bl       Display_0225AFD8         ; 0224C1D4 7f3b00eb
	mov      r0, r7                   ; 0224C1D8 0700a0e1
	mov      r1, r7                   ; 0224C1DC 0710a0e1
	bl       GxDispLayersOn           ; 0224C1E0 223e00eb
	mov      r0, r5                   ; 0224C1E4 0500a0e1
	mov      r1, r4                   ; 0224C1E8 0410a0e1
	bl       GxDispLayersOn           ; 0224C1EC 1f3e00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224C1F0 04009fe5
	bl       Thunk_02246874           ; 0224C1F4 9ee9ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 0224C1F8 f081bde8
	; func pointer -> Sub_0224C200
	.word    0x0224C200          ; 0224C1FC


Sub_0224C200::
; General logic (not yet identified)
; arm at 0x0224C200, 0x80 bytes
; calls: Sub_0225AFB4, Sub_02243328, Sub_022559E0, Sub_022436B8, Sub_022436CC, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0224C200 10402de9
	mov      r0, #1                   ; 0224C204 0100a0e3
	bl       Sub_0225AFB4             ; 0224C208 693b00eb
	cmp      r0, #0                   ; 0224C20C 000050e3
	popne    {r4, pc}                 ; 0224C210 1080bd18
	mov      r4, #0                   ; 0224C214 0040a0e3
	mov      r0, r4                   ; 0224C218 0400a0e1
	bl       Sub_0225AFB4             ; 0224C21C 643b00eb
	cmp      r0, #0                   ; 0224C220 000050e3
	popne    {r4, pc}                 ; 0224C224 1080bd18
	bl       Sub_02243328             ; 0224C228 3edcffeb
	mov      r0, #0x14                ; 0224C22C 1400a0e3
	bl       Sub_022559E0             ; 0224C230 ea2500eb
	ldr      r0, [pc, #0x3c]          ; 0224C234 3c009fe5
	ldr      r0, [r0]                 ; 0224C238 000090e5
	ldrb     r0, [r0, #0x29]          ; 0224C23C 2900d0e5
	cmp      r0, #0                   ; 0224C240 000050e3
	bne      .loc_0224C250            ; 0224C244 0100001a
	mov      r0, r4                   ; 0224C248 0400a0e1
	bl       Sub_022436B8             ; 0224C24C 19ddffeb
.loc_0224C250:
	ldr      r0, [pc, #0x20]          ; 0224C250 20009fe5
	ldr      r0, [r0]                 ; 0224C254 000090e5
	ldrb     r0, [r0, #0x29]          ; 0224C258 2900d0e5
	cmp      r0, #0x20                ; 0224C25C 200050e3
	bne      .loc_0224C26C            ; 0224C260 0100001a
	mov      r0, #0                   ; 0224C264 0000a0e3
	bl       Sub_022436CC             ; 0224C268 17ddffeb
.loc_0224C26C:
	; func pointer
	ldr      r0, [pc, #8]             ; 0224C26C 08009fe5
	bl       Thunk_02246874           ; 0224C270 7fe9ffeb
	pop      {r4, pc}                 ; 0224C274 1080bde8
	.word    0x02263FE0          ; 0224C278
	; func pointer -> Sub_0224C280
	.word    0x0224C280          ; 0224C27C


Sub_0224C280::
; General logic (not yet identified)
; arm at 0x0224C280, 0x20 bytes
; calls: Sub_022436A4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224C280 08402de9
	bl       Sub_022436A4             ; 0224C284 06ddffeb
	cmp      r0, #0xff                ; 0224C288 ff0050e3
	popeq    {r3, pc}                 ; 0224C28C 0880bd08
	; func pointer
	ldr      r0, [pc, #4]             ; 0224C290 04009fe5
	bl       Thunk_02246874           ; 0224C294 76e9ffeb
	pop      {r3, pc}                 ; 0224C298 0880bde8
	; func pointer -> Sub_0224C2A0
	.word    0x0224C2A0          ; 0224C29C


Sub_0224C2A0::
; General logic (not yet identified)
; arm at 0x0224C2A0, 0x10 bytes
; calls: Sub_0224C2B0, Thunk_0224C440
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224C2A0 08402de9
	bl       Sub_0224C2B0             ; 0224C2A4 010000eb
	bl       Thunk_0224C440           ; 0224C2A8 640000eb
	pop      {r3, pc}                 ; 0224C2AC 0880bde8


Sub_0224C2B0::
; General logic (not yet identified)
; arm at 0x0224C2B0, 0x190 bytes
; calls: Sub_022436A4, Sub_022559E0, Sub_022436B8, Thunk_02246874, Display_0224C8C4, Sub_022436CC, Sub_0224C664, Sub_0224C758
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0224C2B0 70402de9
	ldr      r5, [pc, #0x178]         ; 0224C2B4 78519fe5
	bl       Sub_022436A4             ; 0224C2B8 f9dcffeb
	mov      r4, r0                   ; 0224C2BC 0040a0e1
	cmp      r4, #0x83                ; 0224C2C0 830054e3
	bgt      .loc_0224C3CC            ; 0224C2C4 400000ca
	cmp      r4, #0x80                ; 0224C2C8 800054e3
	blt      .loc_0224C2E8            ; 0224C2CC 050000ba
	beq      .loc_0224C2F4            ; 0224C2D0 0700000a
	cmp      r4, #0x82                ; 0224C2D4 820054e3
	beq      .loc_0224C34C            ; 0224C2D8 1b00000a
	cmp      r4, #0x83                ; 0224C2DC 830054e3
	beq      .loc_0224C36C            ; 0224C2E0 2100000a
	b        .loc_0224C3CC            ; 0224C2E4 380000ea
.loc_0224C2E8:
	cmp      r4, #0                   ; 0224C2E8 000054e3
	beq      .loc_0224C428            ; 0224C2EC 4d00000a
	b        .loc_0224C3CC            ; 0224C2F0 350000ea
.loc_0224C2F4:
	ldr      r0, [r5]                 ; 0224C2F4 000095e5
	ldrb     r0, [r0, #0x29]          ; 0224C2F8 2900d0e5
	cmp      r0, #0                   ; 0224C2FC 000050e3
	beq      .loc_0224C428            ; 0224C300 4800000a
	mov      r0, #3                   ; 0224C304 0300a0e3
	bl       Sub_022559E0             ; 0224C308 b42500eb
	ldr      r2, [r5]                 ; 0224C30C 002095e5
	mov      r0, #0                   ; 0224C310 0000a0e3
	ldrb     r1, [r2, #0x29]          ; 0224C314 2910d2e5
	sub      r1, r1, #1               ; 0224C318 011041e2
	strb     r1, [r2, #0x29]          ; 0224C31C 2910c2e5
	ldr      r2, [r5]                 ; 0224C320 002095e5
	ldrb     r1, [r2, #0x29]          ; 0224C324 2910d2e5
	add      r1, r2, r1               ; 0224C328 011082e0
	strb     r0, [r1, #8]             ; 0224C32C 0800c1e5
	ldr      r1, [r5]                 ; 0224C330 001095e5
	ldrb     r1, [r1, #0x29]          ; 0224C334 2910d1e5
	cmp      r1, #0                   ; 0224C338 000051e3
	bne      .loc_0224C344            ; 0224C33C 0000001a
	bl       Sub_022436B8             ; 0224C340 dcdcffeb
.loc_0224C344:
	mov      r0, #1                   ; 0224C344 0100a0e3
	b        .loc_0224C424            ; 0224C348 350000ea
.loc_0224C34C:
	mov      r0, #7                   ; 0224C34C 0700a0e3
	bl       Sub_022559E0             ; 0224C350 a22500eb
	ldr      r1, [r5]                 ; 0224C354 001095e5
	mov      r2, #0                   ; 0224C358 0020a0e3
	; func pointer
	ldr      r0, [pc, #0xd4]          ; 0224C35C d4009fe5
	strb     r2, [r1, #0x2a]          ; 0224C360 2a20c1e5
	bl       Thunk_02246874           ; 0224C364 42e9ffeb
	pop      {r4, r5, r6, pc}         ; 0224C368 7080bde8
.loc_0224C36C:
	bl       Display_0224C8C4         ; 0224C36C 540100eb
	cmp      r0, #0                   ; 0224C370 000050e3
	beq      .loc_0224C390            ; 0224C374 0500000a
	mov      r0, #6                   ; 0224C378 0600a0e3
	bl       Sub_022559E0             ; 0224C37C 972500eb
	ldr      r0, [r5]                 ; 0224C380 000095e5
	mov      r1, #1                   ; 0224C384 0110a0e3
	strb     r1, [r0, #0x2a]          ; 0224C388 2a10c0e5
	b        .loc_0224C3A4            ; 0224C38C 040000ea
.loc_0224C390:
	ldr      r1, [r5]                 ; 0224C390 001095e5
	mov      r2, #2                   ; 0224C394 0220a0e3
	mov      r0, #9                   ; 0224C398 0900a0e3
	strb     r2, [r1, #0x2a]          ; 0224C39C 2a20c1e5
	bl       Sub_022559E0             ; 0224C3A0 8e2500eb
.loc_0224C3A4:
	ldr      r0, [r5]                 ; 0224C3A4 000095e5
	ldr      r1, [pc, #0x8c]          ; 0224C3A8 8c109fe5
	ldr      r3, [r0, #4]             ; 0224C3AC 043090e5
	; func pointer
	ldr      r0, [pc, #0x80]          ; 0224C3B0 80009fe5
	ldr      r2, [r3]                 ; 0224C3B4 002093e5
	and      r1, r2, r1               ; 0224C3B8 011002e0
	orr      r1, r1, #0x200           ; 0224C3BC 021c81e3
	str      r1, [r3]                 ; 0224C3C0 001083e5
	bl       Thunk_02246874           ; 0224C3C4 2ae9ffeb
	pop      {r4, r5, r6, pc}         ; 0224C3C8 7080bde8
.loc_0224C3CC:
	ldr      r0, [r5]                 ; 0224C3CC 000095e5
	ldrb     r0, [r0, #0x29]          ; 0224C3D0 2900d0e5
	cmp      r0, #0x20                ; 0224C3D4 200050e3
	beq      .loc_0224C428            ; 0224C3D8 1200000a
	mov      r6, #1                   ; 0224C3DC 0160a0e3
	mov      r0, r6                   ; 0224C3E0 0600a0e1
	bl       Sub_022559E0             ; 0224C3E4 7d2500eb
	ldr      r2, [r5]                 ; 0224C3E8 002095e5
	mov      r0, r6                   ; 0224C3EC 0600a0e1
	ldrb     r1, [r2, #0x29]          ; 0224C3F0 2910d2e5
	add      r1, r2, r1               ; 0224C3F4 011082e0
	strb     r4, [r1, #8]             ; 0224C3F8 0840c1e5
	ldr      r2, [r5]                 ; 0224C3FC 002095e5
	ldrb     r1, [r2, #0x29]          ; 0224C400 2910d2e5
	add      r1, r1, #1               ; 0224C404 011081e2
	strb     r1, [r2, #0x29]          ; 0224C408 2910c2e5
	bl       Sub_022436B8             ; 0224C40C a9dcffeb
	ldr      r0, [r5]                 ; 0224C410 000095e5
	ldrb     r0, [r0, #0x29]          ; 0224C414 2900d0e5
	cmp      r0, #0x20                ; 0224C418 200050e3
	bne      .loc_0224C428            ; 0224C41C 0100001a
	mov      r0, #0                   ; 0224C420 0000a0e3
.loc_0224C424:
	bl       Sub_022436CC             ; 0224C424 a8dcffeb
.loc_0224C428:
	bl       Sub_0224C664             ; 0224C428 8d0000eb
	bl       Sub_0224C758             ; 0224C42C c90000eb
	pop      {r4, r5, r6, pc}         ; 0224C430 7080bde8
	.word    0x02263FE0          ; 0224C434
	; func pointer -> Sub_0224C444
	.word    0x0224C444          ; 0224C438
	.word    0xC1FFFCFF          ; 0224C43C


Thunk_0224C440::
; Thunk/veneer: forwards control to another routine
; arm at 0x0224C440, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 0224C440 1eff2fe1


Sub_0224C444::
; General logic (not yet identified)
; arm at 0x0224C444, 0x1C bytes
; calls: Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224C444 08402de9
	mov      r0, #8                   ; 0224C448 0800a0e3
	bl       Sub_0225B1C4             ; 0224C44C 5c3b00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224C450 04009fe5
	bl       Thunk_02246874           ; 0224C454 06e9ffeb
	pop      {r3, pc}                 ; 0224C458 0880bde8
	; func pointer -> Sub_0224C460
	.word    0x0224C460          ; 0224C45C


Sub_0224C460::
; General logic (not yet identified)
; arm at 0x0224C460, 0x30 bytes
; calls: Sub_0225AFB4, Sub_02243674, Sub_022559E0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224C460 08402de9
	mov      r0, #1                   ; 0224C464 0100a0e3
	bl       Sub_0225AFB4             ; 0224C468 d13a00eb
	cmp      r0, #0                   ; 0224C46C 000050e3
	popne    {r3, pc}                 ; 0224C470 0880bd18
	bl       Sub_02243674             ; 0224C474 7edcffeb
	mov      r0, #0x15                ; 0224C478 1500a0e3
	bl       Sub_022559E0             ; 0224C47C 572500eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224C480 04009fe5
	bl       Thunk_02246874           ; 0224C484 fae8ffeb
	pop      {r3, pc}                 ; 0224C488 0880bde8
	; func pointer -> Display_0224C490
	.word    0x0224C490          ; 0224C48C


Display_0224C490::
; General logic (not yet identified)
; arm at 0x0224C490, 0xD4 bytes, class: display
; calls: Sub_022436E0, Thunk_02246874, Display_02256C3C, Sub_022468D4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224C490 38402de9
	sub      sp, sp, #0x10            ; 0224C494 10d04de2
	; ptr 0x0225FFE0
	ldr      r0, [pc, #0xb0]          ; 0224C498 b0009fe5
	add      r5, sp, #8               ; 0224C49C 08508de2
	ldr      r1, [r0]                 ; 0224C4A0 001090e5
	ldr      r0, [r0, #4]             ; 0224C4A4 040090e5
	str      r1, [sp, #8]             ; 0224C4A8 08108de5
	str      r0, [sp, #0xc]           ; 0224C4AC 0c008de5
	bl       Sub_022436E0             ; 0224C4B0 8adcffeb
	cmp      r0, #0                   ; 0224C4B4 000050e3
	addne    sp, sp, #0x10            ; 0224C4B8 10d08d12
	popne    {r3, r4, r5, pc}         ; 0224C4BC 3880bd18
	ldr      r0, [pc, #0x8c]          ; 0224C4C0 8c009fe5
	ldr      r0, [r0]                 ; 0224C4C4 000090e5
	ldrb     r0, [r0, #0x2a]          ; 0224C4C8 2a00d0e5
	cmp      r0, #0                   ; 0224C4CC 000050e3
	bne      .loc_0224C4E4            ; 0224C4D0 0300001a
	; func pointer
	ldr      r0, [pc, #0x7c]          ; 0224C4D4 7c009fe5
	bl       Thunk_02246874           ; 0224C4D8 e5e8ffeb
	add      sp, sp, #0x10            ; 0224C4DC 10d08de2
	pop      {r3, r4, r5, pc}         ; 0224C4E0 3880bde8
.loc_0224C4E4:
	cmp      r0, #2                   ; 0224C4E4 020050e3
	mov      r4, #0                   ; 0224C4E8 0040a0e3
	bne      .loc_0224C518            ; 0224C4EC 0900001a
	mov      r2, #1                   ; 0224C4F0 0120a0e3
	sub      r3, r2, #2               ; 0224C4F4 023042e2
	mov      r0, #6                   ; 0224C4F8 0600a0e3
	mov      r1, #3                   ; 0224C4FC 0310a0e3
	str      r4, [sp]                 ; 0224C500 00408de5
	bl       Display_02256C3C         ; 0224C504 cc2900eb
	; func pointer
	ldr      r0, [pc, #0x4c]          ; 0224C508 4c009fe5
	bl       Thunk_02246874           ; 0224C50C d8e8ffeb
	add      sp, sp, #0x10            ; 0224C510 10d08de2
	pop      {r3, r4, r5, pc}         ; 0224C514 3880bde8
.loc_0224C518:
	add      r1, sp, #4               ; 0224C518 04108de2
	mov      r0, r4                   ; 0224C51C 0400a0e1
	bl       Sub_022468D4             ; 0224C520 ebe8ffeb
	str      r4, [sp]                 ; 0224C524 00408de5
	ldr      r0, [sp, #4]             ; 0224C528 04009de5
	mov      r2, #1                   ; 0224C52C 0120a0e3
	ldr      r0, [r5, r0, lsl #2]     ; 0224C530 000195e7
	sub      r3, r2, #2               ; 0224C534 023042e2
	mov      r1, #2                   ; 0224C538 0210a0e3
	bl       Display_02256C3C         ; 0224C53C be2900eb
	; func pointer
	ldr      r0, [pc, #0x18]          ; 0224C540 18009fe5
	bl       Thunk_02246874           ; 0224C544 cae8ffeb
	add      sp, sp, #0x10            ; 0224C548 10d08de2
	pop      {r3, r4, r5, pc}         ; 0224C54C 3880bde8
	.word    0x0225FFE0          ; 0224C550
	.word    0x02263FE0          ; 0224C554
	; func pointer -> UiYbObjMain_0224C564
	.word    0x0224C564          ; 0224C558
	; func pointer -> Sub_0224CA4C
	.word    0x0224CA4C          ; 0224C55C
	; func pointer -> Sub_0224C7C0
	.word    0x0224C7C0          ; 0224C560


UiYbObjMain_0224C564::
; References strings: "char/ybObjMain.ncl.l"
; arm at 0x0224C564, 0x100 bytes
; calls: Sub_02242B88, Sub_0225C96C, Sub_0225B6DC, UiSub_02242C24, GxDispLayersOff, Sub_022468D4, Sub_02246884, Sub_022468C0 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0224C564 70402de9
	sub      sp, sp, #8               ; 0224C568 08d04de2
	bl       Sub_02242B88             ; 0224C56C 85d9ffeb
	ldr      r4, [pc, #0xd0]          ; 0224C570 d0409fe5
	ldr      r0, [r4]                 ; 0224C574 000094e5
	ldr      r0, [r0, #4]             ; 0224C578 040090e5
	bl       Sub_0225C96C             ; 0224C57C fa4000eb
	mov      r6, #0                   ; 0224C580 0060a0e3
	mov      r0, r6                   ; 0224C584 0600a0e1
	bl       Sub_0225B6DC             ; 0224C588 533c00eb
	; string "char/ybObjMain.ncl.l"
	ldr      r0, [pc, #0xb8]          ; 0224C58C b8009fe5
	; func pointer
	ldr      r1, [pc, #0xb8]          ; 0224C590 b8109fe5
	bl       UiSub_02242C24           ; 0224C594 a2d9ffeb
	mov      r5, #1                   ; 0224C598 0150a0e3
	mov      r0, r5                   ; 0224C59C 0500a0e1
	mov      r1, r5                   ; 0224C5A0 0510a0e1
	bl       GxDispLayersOff          ; 0224C5A4 463d00eb
	mov      r0, r6                   ; 0224C5A8 0600a0e1
	mov      r1, #0x15                ; 0224C5AC 1510a0e3
	bl       GxDispLayersOff          ; 0224C5B0 433d00eb
	add      r0, sp, #4               ; 0224C5B4 04008de2
	add      r1, sp, #0               ; 0224C5B8 00108de2
	bl       Sub_022468D4             ; 0224C5BC c4e8ffeb
	ldr      r0, [sp]                 ; 0224C5C0 00009de5
	cmp      r0, #0                   ; 0224C5C4 000050e3
	bne      .loc_0224C5EC            ; 0224C5C8 0700001a
	mov      r1, r5                   ; 0224C5CC 0510a0e1
	mov      r0, #2                   ; 0224C5D0 0200a0e3
	bl       Sub_02246884             ; 0224C5D4 aae8ffeb
	ldr      r1, [sp, #4]             ; 0224C5D8 04109de5
	mov      r0, r6                   ; 0224C5DC 0600a0e1
	bl       Sub_022468C0             ; 0224C5E0 b6e8ffeb
	; func pointer
	ldr      r0, [pc, #0x68]          ; 0224C5E4 68009fe5
	b        .loc_0224C634            ; 0224C5E8 110000ea
.loc_0224C5EC:
	ldr      r0, [r4]                 ; 0224C5EC 000094e5
	ldrb     r0, [r0, #0x2a]          ; 0224C5F0 2a00d0e5
	cmp      r0, #0                   ; 0224C5F4 000050e3
	mov      r0, r6                   ; 0224C5F8 0600a0e1
	bne      .loc_0224C61C            ; 0224C5FC 0600001a
	mov      r1, r5                   ; 0224C600 0510a0e1
	bl       Sub_02246884             ; 0224C604 9ee8ffeb
	mov      r0, r5                   ; 0224C608 0500a0e1
	mov      r1, r6                   ; 0224C60C 0610a0e1
	bl       Sub_022468C0             ; 0224C610 aae8ffeb
	; func pointer
	ldr      r0, [pc, #0x3c]          ; 0224C614 3c009fe5
	b        .loc_0224C634            ; 0224C618 050000ea
.loc_0224C61C:
	mov      r1, r6                   ; 0224C61C 0610a0e1
	bl       Sub_02246884             ; 0224C620 97e8ffeb
	mov      r0, r6                   ; 0224C624 0600a0e1
	mov      r1, r5                   ; 0224C628 0510a0e1
	bl       Sub_022468C0             ; 0224C62C a3e8ffeb
	; func pointer
	ldr      r0, [pc, #0x24]          ; 0224C630 24009fe5
.loc_0224C634:
	bl       Thunk_02246874           ; 0224C634 8ee8ffeb
	ldr      r0, [pc, #0x20]          ; 0224C638 20009fe5
	bl       Sub_0225BE6C             ; 0224C63C 0a3e00eb
	add      sp, sp, #8               ; 0224C640 08d08de2
	pop      {r4, r5, r6, pc}         ; 0224C644 7080bde8
	.word    0x02263FE0          ; 0224C648
	; ptr to string "char/ybObjMain.ncl.l"
	.word    0x02260EC0          ; 0224C64C
	.word    0x02002500          ; 0224C650
	; func pointer -> Sub_0224DD30
	.word    0x0224DD30          ; 0224C654
	; func pointer -> Sub_0224AB08
	.word    0x0224AB08          ; 0224C658
	; func pointer -> Sub_02253240
	.word    0x02253240          ; 0224C65C
	.word    0x02263FE0          ; 0224C660


Sub_0224C664::
; Contains a loop
; arm at 0x0224C664, 0xF4 bytes
; calls: Sub_0225B948, Sub_0225B890, Sub_0225B9F8
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0224C664 f04f2de9
	sub      sp, sp, #0x1c            ; 0224C668 1cd04de2
	ldr      r0, [pc, #0xd8]          ; 0224C66C d8009fe5
	mov      sl, #0                   ; 0224C670 00a0a0e3
	ldr      r0, [r0]                 ; 0224C674 000090e5
	add      r5, sp, #0x14            ; 0224C678 14508de2
	ldr      r0, [r0]                 ; 0224C67C 000090e5
	mov      r1, sl                   ; 0224C680 0a10a0e1
	strh     sl, [r5, #2]             ; 0224C684 b2a0c5e1
	mov      r4, #0x20                ; 0224C688 2040a0e3
	strh     sl, [r5, #4]             ; 0224C68C b4a0c5e1
	mov      r3, #0xe                 ; 0224C690 0e30a0e3
	strh     sl, [r5, #6]             ; 0224C694 b6a0c5e1
	mov      r2, #0x10                ; 0224C698 1020a0e3
	strh     sl, [r5]                 ; 0224C69C b0a0c5e1
	strh     r4, [sp, #0x16]          ; 0224C6A0 b641cde1
	strh     r3, [sp, #0x18]          ; 0224C6A4 b831cde1
	strh     r2, [sp, #0x1a]          ; 0224C6A8 ba21cde1
	bl       Sub_0225B948             ; 0224C6AC a53c00eb
	ldr      r7, [pc, #0x98]          ; 0224C6B0 98709fe5
	; ptr 0x0225FFCE
	ldr      r6, [pc, #0x98]          ; 0224C6B4 98609fe5
	mov      sb, sl                   ; 0224C6B8 0a90a0e1
	strh     sl, [sp, #0x12]          ; 0224C6BC b2a1cde1
	mov      r8, #0x31                ; 0224C6C0 3180a0e3
	mov      r5, #2                   ; 0224C6C4 0250a0e3
	mov      r4, #0x480               ; 0224C6C8 124da0e3
	add      fp, sp, #0x10            ; 0224C6CC 10b08de2
.loc_0224C6D0:
	ldr      r0, [pc, #0x74]          ; 0224C6D0 74009fe5
	cmp      sl, #0x10                ; 0224C6D4 10005ae3
	ldr      r0, [r0]                 ; 0224C6D8 000090e5
	moveq    sb, #0                   ; 0224C6DC 0090a003
	add      r1, r0, sl               ; 0224C6E0 0a1080e0
	ldrb     r1, [r1, #8]             ; 0224C6E4 0810d1e5
	strheq   r8, [sp, #0x16]          ; 0224C6E8 b681cd01
	ldrb     r3, [r6, sb]             ; 0224C6EC 0930d6e7
	cmp      r1, #0x20                ; 0224C6F0 200051e3
	strheq   r7, [sp, #0x10]          ; 0224C6F4 b071cd01
	strhne   r1, [sp, #0x10]          ; 0224C6F8 b011cd11
	ldrh     r1, [sp, #0x1a]          ; 0224C6FC ba11dde1
	strh     r3, [sp, #0x14]          ; 0224C700 b431cde1
	ldrh     r2, [sp, #0x16]          ; 0224C704 b621dde1
	stm      sp, {r1, r5}             ; 0224C708 22008de8
	str      r4, [sp, #8]             ; 0224C70C 08408de5
	str      fp, [sp, #0xc]           ; 0224C710 0cb08de5
	ldrh     r1, [sp, #0x14]          ; 0224C714 b411dde1
	ldrh     r3, [sp, #0x18]          ; 0224C718 b831dde1
	ldr      r0, [r0]                 ; 0224C71C 000090e5
	bl       Sub_0225B890             ; 0224C720 5a3c00eb
	add      sl, sl, #1               ; 0224C724 01a08ae2
	cmp      sl, #0x20                ; 0224C728 20005ae3
	add      sb, sb, #1               ; 0224C72C 019089e2
	blt      .loc_0224C6D0            ; 0224C730 e6ffffba
	ldr      r0, [pc, #0x10]          ; 0224C734 10009fe5
	ldr      r0, [r0]                 ; 0224C738 000090e5
	ldr      r0, [r0]                 ; 0224C73C 000090e5
	bl       Sub_0225B9F8             ; 0224C740 ac3c00eb
	add      sp, sp, #0x1c            ; 0224C744 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224C748 f08fbde8
	.word    0x02263FE0          ; 0224C74C
	.word    0x0000E01D          ; 0224C750
	.word    0x0225FFCE          ; 0224C754


Sub_0224C758::
; Leaf function (calls nothing)
; arm at 0x0224C758, 0x68 bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0224C758 08402de9
	ldr      r0, [pc, #0x4c]          ; 0224C75C 4c009fe5
	ldr      r1, [r0]                 ; 0224C760 001090e5
	ldrb     r0, [r1, #0x29]          ; 0224C764 2900d1e5
	ldr      ip, [r1, #4]             ; 0224C768 04c091e5
	; ptr 0x0225FFC8
	ldr      r1, [pc, #0x40]          ; 0224C76C 40109fe5
	cmp      r0, #0x20                ; 0224C770 200050e3
	and      r2, r0, #0xf             ; 0224C774 0f2000e2
	asr      lr, r0, #4               ; 0224C778 40e2a0e1
	movhs    lr, #1                   ; 0224C77C 01e0a023
	; ptr 0x0225FFCE
	ldr      r0, [pc, #0x30]          ; 0224C780 30009fe5
	movhs    r2, #0xf                 ; 0224C784 0f20a023
	ldrb     r3, [r0, r2]             ; 0224C788 0230d0e7
	ldr      r2, [ip]                 ; 0224C78C 00209ce5
	ldr      r0, [pc, #0x24]          ; 0224C790 24009fe5
	ldrb     r1, [r1, lr]             ; 0224C794 0e10d1e7
	and      r0, r2, r0               ; 0224C798 000002e0
	lsl      r2, r3, #0x17            ; 0224C79C 832ba0e1
	orr      r0, r0, r1               ; 0224C7A0 010080e1
	orr      r0, r0, r2, lsr #7       ; 0224C7A4 a20380e1
	str      r0, [ip]                 ; 0224C7A8 00008ce5
	pop      {r3, pc}                 ; 0224C7AC 0880bde8
	.word    0x02263FE0          ; 0224C7B0
	.word    0x0225FFC8          ; 0224C7B4
	.word    0x0225FFCE          ; 0224C7B8
	.word    0xFE00FF00          ; 0224C7BC


Sub_0224C7C0::
; General logic (not yet identified)
; arm at 0x0224C7C0, 0x58 bytes
; calls: Sub_02256F9C, Sub_022559E0, Sub_02256F58, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224C7C0 08402de9
	bl       Sub_02256F9C             ; 0224C7C4 f42900eb
	ldr      r1, [pc, #0x40]          ; 0224C7C8 40109fe5
	ldr      r2, [r1]                 ; 0224C7CC 002091e5
	strb     r0, [r2, #0x2a]          ; 0224C7D0 2a00c2e5
	ldr      r0, [r1]                 ; 0224C7D4 000091e5
	ldrb     r0, [r0, #0x2a]          ; 0224C7D8 2a00d0e5
	cmp      r0, #0                   ; 0224C7DC 000050e3
	beq      .loc_0224C7F0            ; 0224C7E0 0200000a
	cmp      r0, #1                   ; 0224C7E4 010050e3
	beq      .loc_0224C7F8            ; 0224C7E8 0200000a
	pop      {r3, pc}                 ; 0224C7EC 0880bde8
.loc_0224C7F0:
	mov      r0, #7                   ; 0224C7F0 0700a0e3
	b        .loc_0224C7FC            ; 0224C7F4 000000ea
.loc_0224C7F8:
	mov      r0, #0xe                 ; 0224C7F8 0e00a0e3
.loc_0224C7FC:
	bl       Sub_022559E0             ; 0224C7FC 772400eb
	bl       Sub_02256F58             ; 0224C800 d42900eb
	; func pointer
	ldr      r0, [pc, #8]             ; 0224C804 08009fe5
	bl       Thunk_02246874           ; 0224C808 19e8ffeb
	pop      {r3, pc}                 ; 0224C80C 0880bde8
	.word    0x02263FE0          ; 0224C810
	; func pointer -> Sub_0224C818
	.word    0x0224C818          ; 0224C814


Sub_0224C818::
; General logic (not yet identified)
; arm at 0x0224C818, 0xAC bytes
; calls: Sub_02256FB0, Thunk_02246874, Sub_022468D4
; called from 0 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0224C818 30402de9
	sub      sp, sp, #0xc             ; 0224C81C 0cd04de2
	; ptr 0x02260E60
	ldr      r0, [pc, #0x88]          ; 0224C820 88009fe5
	add      r5, sp, #4               ; 0224C824 04508de2
	ldr      r1, [r0]                 ; 0224C828 001090e5
	ldr      r0, [r0, #4]             ; 0224C82C 040090e5
	str      r1, [sp, #4]             ; 0224C830 04108de5
	str      r0, [sp, #8]             ; 0224C834 08008de5
	bl       Sub_02256FB0             ; 0224C838 dc2900eb
	cmp      r0, #0                   ; 0224C83C 000050e3
	addne    sp, sp, #0xc             ; 0224C840 0cd08d12
	popne    {r4, r5, pc}             ; 0224C844 3080bd18
	ldr      r4, [pc, #0x64]          ; 0224C848 64409fe5
	ldr      r1, [r4]                 ; 0224C84C 001094e5
	ldrb     r0, [r1, #0x2a]          ; 0224C850 2a00d1e5
	cmp      r0, #0                   ; 0224C854 000050e3
	bne      .loc_0224C880            ; 0224C858 0800001a
	ldr      r3, [r1, #4]             ; 0224C85C 043091e5
	ldr      r1, [pc, #0x50]          ; 0224C860 50109fe5
	ldr      r2, [r3]                 ; 0224C864 002093e5
	; func pointer
	ldr      r0, [pc, #0x4c]          ; 0224C868 4c009fe5
	and      r1, r2, r1               ; 0224C86C 011002e0
	str      r1, [r3]                 ; 0224C870 001083e5
	bl       Thunk_02246874           ; 0224C874 fee7ffeb
	add      sp, sp, #0xc             ; 0224C878 0cd08de2
	pop      {r4, r5, pc}             ; 0224C87C 3080bde8
.loc_0224C880:
	add      r0, sp, #0               ; 0224C880 00008de2
	mov      r1, #0                   ; 0224C884 0010a0e3
	bl       Sub_022468D4             ; 0224C888 11e8ffeb
	ldr      r0, [sp]                 ; 0224C88C 00009de5
	ldr      r2, [r4]                 ; 0224C890 002094e5
	ldr      r1, [r5, r0, lsl #2]     ; 0224C894 001195e7
	add      r0, r2, #8               ; 0224C898 080082e2
	blx      r1                       ; 0224C89C 31ff2fe1
	; func pointer
	ldr      r0, [pc, #0x18]          ; 0224C8A0 18009fe5
	bl       Thunk_02246874           ; 0224C8A4 f2e7ffeb
	add      sp, sp, #0xc             ; 0224C8A8 0cd08de2
	pop      {r4, r5, pc}             ; 0224C8AC 3080bde8
	.word    0x02260E60          ; 0224C8B0
	.word    0x02263FE0          ; 0224C8B4
	.word    0xC1FFFCFF          ; 0224C8B8
	; func pointer -> Sub_0224C200
	.word    0x0224C200          ; 0224C8BC
	; func pointer -> UiYbObjMain_0224C564
	.word    0x0224C564          ; 0224C8C0


Display_0224C8C4::
; Contains a loop
; arm at 0x0224C8C4, 0x188 bytes, class: display
; calls: Sub_022468D4, UiJtNull_02242AB0, Strlen_0225CC34
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0224C8C4 08402de9
	sub      sp, sp, #8               ; 0224C8C8 08d04de2
	add      r0, sp, #4               ; 0224C8CC 04008de2
	add      r1, sp, #0               ; 0224C8D0 00108de2
	bl       Sub_022468D4             ; 0224C8D4 fee7ffeb
	ldr      r0, [sp]                 ; 0224C8D8 00009de5
	cmp      r0, #1                   ; 0224C8DC 010050e3
	bne      .loc_0224C8F4            ; 0224C8E0 0300001a
	mov      r0, #0x35                ; 0224C8E4 3500a0e3
	sub      r1, r0, #0x36            ; 0224C8E8 361040e2
	mov      r2, #0                   ; 0224C8EC 0020a0e3
	bl       UiJtNull_02242AB0        ; 0224C8F0 6ed8ffeb
.loc_0224C8F4:
	add      r0, sp, #4               ; 0224C8F4 04008de2
	add      r1, sp, #0               ; 0224C8F8 00108de2
	bl       Sub_022468D4             ; 0224C8FC f4e7ffeb
	ldr      r0, [sp, #4]             ; 0224C900 04009de5
	cmp      r0, #0                   ; 0224C904 000050e3
	bne      .loc_0224C92C            ; 0224C908 0700001a
	ldr      r0, [pc, #0x134]         ; 0224C90C 34019fe5
	add      sp, sp, #8               ; 0224C910 08d08de2
	ldr      r0, [r0]                 ; 0224C914 000090e5
	ldrb     r0, [r0, #8]             ; 0224C918 0800d0e5
	cmp      r0, #0                   ; 0224C91C 000050e3
	movne    r0, #1                   ; 0224C920 0100a013
	moveq    r0, #0                   ; 0224C924 0000a003
	pop      {r3, pc}                 ; 0224C928 0880bde8
.loc_0224C92C:
	ldr      r0, [sp]                 ; 0224C92C 00009de5
	cmp      r0, #1                   ; 0224C930 010050e3
	ldreq    r0, [pc, #0x10c]         ; 0224C934 0c019f05
	ldreq    r0, [r0]                 ; 0224C938 00009005
	ldrbeq   r0, [r0, #8]             ; 0224C93C 0800d005
	cmpeq    r0, #0                   ; 0224C940 00005003
	addeq    sp, sp, #8               ; 0224C944 08d08d02
	moveq    r0, #0                   ; 0224C948 0000a003
	popeq    {r3, pc}                 ; 0224C94C 0880bd08
	ldr      r0, [pc, #0xf0]          ; 0224C950 f0009fe5
	mov      r1, #0x20                ; 0224C954 2010a0e3
	ldr      r0, [r0]                 ; 0224C958 000090e5
	add      r0, r0, #8               ; 0224C95C 080080e2
	bl       Strlen_0225CC34          ; 0224C960 b34000eb
	cmp      r0, #0x10                ; 0224C964 100050e3
	bgt      .loc_0224C9A4            ; 0224C968 0d0000ca
	cmp      r0, #0xa                 ; 0224C96C 0a0050e3
	blt      .loc_0224C988            ; 0224C970 040000ba
	beq      .loc_0224C9CC            ; 0224C974 1400000a
	cmp      r0, #0xd                 ; 0224C978 0d0050e3
	cmpne    r0, #0x10                ; 0224C97C 10005013
	beq      .loc_0224C9C0            ; 0224C980 0e00000a
	b        .loc_0224CA3C            ; 0224C984 2c0000ea
.loc_0224C988:
	cmp      r0, #0                   ; 0224C988 000050e3
	bgt      .loc_0224C998            ; 0224C98C 010000ca
	beq      .loc_0224C9C0            ; 0224C990 0a00000a
	b        .loc_0224CA3C            ; 0224C994 280000ea
.loc_0224C998:
	cmp      r0, #5                   ; 0224C998 050050e3
	beq      .loc_0224C9C0            ; 0224C99C 0700000a
	b        .loc_0224CA3C            ; 0224C9A0 250000ea
.loc_0224C9A4:
	cmp      r0, #0x1a                ; 0224C9A4 1a0050e3
	bgt      .loc_0224C9B4            ; 0224C9A8 010000ca
	beq      .loc_0224C9CC            ; 0224C9AC 0600000a
	b        .loc_0224CA3C            ; 0224C9B0 210000ea
.loc_0224C9B4:
	cmp      r0, #0x20                ; 0224C9B4 200050e3
	beq      .loc_0224C9CC            ; 0224C9B8 0300000a
	b        .loc_0224CA3C            ; 0224C9BC 1e0000ea
.loc_0224C9C0:
	add      sp, sp, #8               ; 0224C9C0 08d08de2
	mov      r0, #1                   ; 0224C9C4 0100a0e3
	pop      {r3, pc}                 ; 0224C9C8 0880bde8
.loc_0224C9CC:
	cmp      r0, #0                   ; 0224C9CC 000050e3
	mov      r2, #0                   ; 0224C9D0 0020a0e3
	ble      .loc_0224CA30            ; 0224C9D4 150000da
	ldr      r1, [pc, #0x68]          ; 0224C9D8 68109fe5
	ldr      r3, [r1]                 ; 0224C9DC 003091e5
.loc_0224C9E0:
	add      r1, r3, r2               ; 0224C9E0 021083e0
	ldrb     r1, [r1, #8]             ; 0224C9E4 0810d1e5
	cmp      r1, #0x30                ; 0224C9E8 300051e3
	blo      .loc_0224C9F8            ; 0224C9EC 0100003a
	cmp      r1, #0x39                ; 0224C9F0 390051e3
	bls      .loc_0224CA24            ; 0224C9F4 0a00009a
.loc_0224C9F8:
	cmp      r1, #0x41                ; 0224C9F8 410051e3
	blo      .loc_0224CA08            ; 0224C9FC 0100003a
	cmp      r1, #0x46                ; 0224CA00 460051e3
	bls      .loc_0224CA24            ; 0224CA04 0600009a
.loc_0224CA08:
	cmp      r1, #0x61                ; 0224CA08 610051e3
	blo      .loc_0224CA18            ; 0224CA0C 0100003a
	cmp      r1, #0x66                ; 0224CA10 660051e3
	bls      .loc_0224CA24            ; 0224CA14 0200009a
.loc_0224CA18:
	add      sp, sp, #8               ; 0224CA18 08d08de2
	mov      r0, #0                   ; 0224CA1C 0000a0e3
	pop      {r3, pc}                 ; 0224CA20 0880bde8
.loc_0224CA24:
	add      r2, r2, #1               ; 0224CA24 012082e2
	cmp      r2, r0                   ; 0224CA28 000052e1
	blt      .loc_0224C9E0            ; 0224CA2C ebffffba
.loc_0224CA30:
	add      sp, sp, #8               ; 0224CA30 08d08de2
	mov      r0, #1                   ; 0224CA34 0100a0e3
	pop      {r3, pc}                 ; 0224CA38 0880bde8
.loc_0224CA3C:
	mov      r0, #0                   ; 0224CA3C 0000a0e3
	add      sp, sp, #8               ; 0224CA40 08d08de2
	pop      {r3, pc}                 ; 0224CA44 0880bde8
	.word    0x02263FE0          ; 0224CA48


Sub_0224CA4C::
; General logic (not yet identified)
; arm at 0x0224CA4C, 0x2C bytes
; calls: Sub_02256F9C, Sub_022559E0, Sub_02256F58, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224CA4C 08402de9
	bl       Sub_02256F9C             ; 0224CA50 512900eb
	cmp      r0, #0                   ; 0224CA54 000050e3
	popne    {r3, pc}                 ; 0224CA58 0880bd18
	mov      r0, #6                   ; 0224CA5C 0600a0e3
	bl       Sub_022559E0             ; 0224CA60 de2300eb
	bl       Sub_02256F58             ; 0224CA64 3b2900eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224CA68 04009fe5
	bl       Thunk_02246874           ; 0224CA6C 80e7ffeb
	pop      {r3, pc}                 ; 0224CA70 0880bde8
	; func pointer -> Sub_0224CA78
	.word    0x0224CA78          ; 0224CA74


Sub_0224CA78::
; General logic (not yet identified)
; arm at 0x0224CA78, 0x44 bytes
; calls: Sub_02256FB0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224CA78 08402de9
	bl       Sub_02256FB0             ; 0224CA7C 4b2900eb
	cmp      r0, #0                   ; 0224CA80 000050e3
	popne    {r3, pc}                 ; 0224CA84 0880bd18
	ldr      r0, [pc, #0x20]          ; 0224CA88 20009fe5
	ldr      r1, [pc, #0x20]          ; 0224CA8C 20109fe5
	ldr      r2, [r0]                 ; 0224CA90 002090e5
	; func pointer
	ldr      r0, [pc, #0x1c]          ; 0224CA94 1c009fe5
	ldr      r3, [r2, #4]             ; 0224CA98 043092e5
	ldr      r2, [r3]                 ; 0224CA9C 002093e5
	and      r1, r2, r1               ; 0224CAA0 011002e0
	str      r1, [r3]                 ; 0224CAA4 001083e5
	bl       Thunk_02246874           ; 0224CAA8 71e7ffeb
	pop      {r3, pc}                 ; 0224CAAC 0880bde8
	.word    0x02263FE0          ; 0224CAB0
	.word    0xC1FFFCFF          ; 0224CAB4
	; func pointer -> Sub_0224C200
	.word    0x0224C200          ; 0224CAB8


WifiSetup_0224CABC::
; References strings: "?(at)ABC"
; arm at 0x0224CABC, 0x168 bytes
; calls: Sub_0225BE48, Sub_022468D4, UiYbObjKb_0224CC24, Sub_022430C4, UiJtNull_02242AB0, Sub_02242C64, Display_0225B48C, Sub_0225AD9C ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0224CABC f8402de9
	sub      sp, sp, #0x20            ; 0224CAC0 20d04de2
	; ptr 0x02260ED8
	ldr      r5, [pc, #0x144]         ; 0224CAC4 44519fe5
	; string "?(at)ABC"
	ldr      r4, [pc, #0x144]         ; 0224CAC8 44419fe5
	ldm      r5!, {r0, r1, r2, r3}    ; 0224CACC 0f00b5e8
	add      ip, sp, #0xc             ; 0224CAD0 0cc08de2
	ldr      r6, [r5]                 ; 0224CAD4 006095e5
	mov      r5, ip                   ; 0224CAD8 0c50a0e1
	stm      ip!, {r0, r1, r2, r3}    ; 0224CADC 0f00ace8
	str      r6, [ip]                 ; 0224CAE0 00608ce5
	ldrb     lr, [r4]                 ; 0224CAE4 00e0d4e5
	ldrb     ip, [r4, #1]             ; 0224CAE8 01c0d4e5
	ldrb     r6, [r4, #2]             ; 0224CAEC 0260d4e5
	ldrb     r3, [r4, #3]             ; 0224CAF0 0330d4e5
	ldrb     r2, [r4, #4]             ; 0224CAF4 0420d4e5
	mov      r0, #0x18                ; 0224CAF8 1800a0e3
	mov      r1, #4                   ; 0224CAFC 0410a0e3
	strb     lr, [sp, #4]             ; 0224CB00 04e0cde5
	strb     ip, [sp, #5]             ; 0224CB04 05c0cde5
	strb     r6, [sp, #6]             ; 0224CB08 0660cde5
	strb     r3, [sp, #7]             ; 0224CB0C 0730cde5
	strb     r2, [sp, #8]             ; 0224CB10 0820cde5
	bl       Sub_0225BE48             ; 0224CB14 cb3c00eb
	ldr      r6, [pc, #0xf8]          ; 0224CB18 f8609fe5
	mov      r4, #0                   ; 0224CB1C 0040a0e3
	str      r0, [r6]                 ; 0224CB20 000086e5
	add      r0, sp, #0               ; 0224CB24 00008de2
	mov      r1, r4                   ; 0224CB28 0410a0e1
	bl       Sub_022468D4             ; 0224CB2C 68e7ffeb
	ldr      r0, [sp]                 ; 0224CB30 00009de5
	ldr      r2, [r6]                 ; 0224CB34 002096e5
	ldr      r1, [r5, r0, lsl #2]     ; 0224CB38 001195e7
	add      r0, r2, #8               ; 0224CB3C 080082e2
	blx      r1                       ; 0224CB40 31ff2fe1
	ldr      r7, [r6]                 ; 0224CB44 007096e5
	mov      r5, #3                   ; 0224CB48 0350a0e3
	; ptr 0x02260F00
	ldr      r1, [pc, #0xc8]          ; 0224CB4C c8109fe5
	add      r0, r7, #8               ; 0224CB50 080087e2
	mov      r2, r5                   ; 0224CB54 0520a0e1
	bl       Strlen_0201C66C          ; 0224CB58 c33ef7eb
	cmp      r0, #0                   ; 0224CB5C 000050e3
	strbne   r5, [r7, #0x14]          ; 0224CB60 1450c715
	bne      .loc_0224CB80            ; 0224CB64 0500001a
	mov      r1, r4                   ; 0224CB68 0410a0e1
	add      r0, r7, #8               ; 0224CB6C 080087e2
	mov      r2, #0xc                 ; 0224CB70 0c20a0e3
	bl       MiCpuFill8               ; 0224CB74 03edf6eb
	ldr      r0, [r6]                 ; 0224CB78 000096e5
	strb     r4, [r0, #0x14]          ; 0224CB7C 1440c0e5
.loc_0224CB80:
	bl       UiYbObjKb_0224CC24       ; 0224CB80 270000eb
	ldr      r0, [sp]                 ; 0224CB84 00009de5
	add      r0, r0, #0xb             ; 0224CB88 0b0080e2
	bl       Sub_022430C4             ; 0224CB8C 4cd9ffeb
	mov      r5, #0                   ; 0224CB90 0050a0e3
	ldr      r1, [sp]                 ; 0224CB94 00109de5
	add      r0, sp, #4               ; 0224CB98 04008de2
	ldrb     r0, [r0, r1]             ; 0224CB9C 0100d0e7
	mov      r2, r5                   ; 0224CBA0 0520a0e1
	mvn      r1, #0                   ; 0224CBA4 0010e0e3
	bl       UiJtNull_02242AB0        ; 0224CBA8 c0d7ffeb
	mov      r0, #2                   ; 0224CBAC 0200a0e3
	bl       Sub_02242C64             ; 0224CBB0 2bd8ffeb
	mov      r0, r5                   ; 0224CBB4 0500a0e1
	mov      r1, r5                   ; 0224CBB8 0510a0e1
	bl       Display_0225B48C         ; 0224CBBC 323a00eb
	ldr      r4, [pc, #0x50]          ; 0224CBC0 50409fe5
	mov      r1, #0x3f                ; 0224CBC4 3f10a0e3
	ldr      r2, [r4]                 ; 0224CBC8 002094e5
	str      r0, [r2]                 ; 0224CBCC 000082e5
	mov      r0, r5                   ; 0224CBD0 0500a0e1
	bl       Sub_0225AD9C             ; 0224CBD4 703800eb
	ldr      r1, [r4]                 ; 0224CBD8 001094e5
	str      r0, [r1, #4]             ; 0224CBDC 040081e5
	ldr      r0, [r4]                 ; 0224CBE0 000094e5
	ldr      r1, [r0, #4]             ; 0224CBE4 041090e5
	ldrh     r0, [r1, #4]             ; 0224CBE8 b400d1e1
	bic      r0, r0, #0xc00           ; 0224CBEC 030bc0e3
	orr      r0, r0, #0xc00           ; 0224CBF0 030b80e3
	strh     r0, [r1, #4]             ; 0224CBF4 b400c1e1
	bl       Sub_0224D394             ; 0224CBF8 e50100eb
	bl       Sub_0224D2D4             ; 0224CBFC b40100eb
	; func pointer
	ldr      r0, [pc, #0x18]          ; 0224CC00 18009fe5
	bl       Thunk_02246874           ; 0224CC04 1ae7ffeb
	add      sp, sp, #0x20            ; 0224CC08 20d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0224CC0C f880bde8
	.word    0x02260ED8          ; 0224CC10
	; ptr to string "?(at)ABC"
	.word    0x0225FFFC          ; 0224CC14
	.word    0x02263FE4          ; 0224CC18
	.word    0x02260F00          ; 0224CC1C
	; func pointer -> Display_0224CCE0
	.word    0x0224CCE0          ; 0224CC20


UiYbObjKb_0224CC24::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; References strings: "char/ybObjKb.ncl.l" | "char/jbBgStep3.ncg.l" | "char/ybBgStep3.ncl.l"
; arm at 0x0224CC24, 0xBC bytes, class: display
; calls: UiSub_02242C24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0224CC24 08402de9
	; string "char/ybObjKb.ncl.l"
	ldr      r0, [pc, #0x88]          ; 0224CC28 88009fe5
	; func pointer
	ldr      r1, [pc, #0x88]          ; 0224CC2C 88109fe5
	bl       UiSub_02242C24           ; 0224CC30 fbd7ffeb
	; string "char/jbBgStep3.ncg.l"
	ldr      r0, [pc, #0x84]          ; 0224CC34 84009fe5
	; func pointer
	ldr      r1, [pc, #0x84]          ; 0224CC38 84109fe5
	bl       UiSub_02242C24           ; 0224CC3C f8d7ffeb
	; string "char/ybBgStep3.ncl.l"
	ldr      r0, [pc, #0x80]          ; 0224CC40 80009fe5
	; func pointer
	ldr      r1, [pc, #0x80]          ; 0224CC44 80109fe5
	bl       UiSub_02242C24           ; 0224CC48 f5d7ffeb
	; string "char/xb4EditAddr.nsc.l"
	ldr      r0, [pc, #0x7c]          ; 0224CC4C 7c009fe5
	; func pointer
	ldr      r1, [pc, #0x7c]          ; 0224CC50 7c109fe5
	bl       UiSub_02242C24           ; 0224CC54 f2d7ffeb
	; HW: Engine B display regs
	ldr      r3, [pc, #0x78]          ; 0224CC58 78309fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x78]          ; 0224CC5C 78109fe5
	; HW: Engine B display regs
	ldrh     r0, [r3]                 ; 0224CC60 b000d3e1
	sub      r2, r3, #0x1000          ; 0224CC64 012a43e2
	bic      r0, r0, #3               ; 0224CC68 0300c0e3
	orr      r0, r0, #3               ; 0224CC6C 030080e3
	; HW: Engine B display regs
	strh     r0, [r3]                 ; 0224CC70 b000c3e1
	; HW: Engine B display regs
	ldrh     r0, [r3, #2]             ; 0224CC74 b200d3e1
	bic      r0, r0, #3               ; 0224CC78 0300c0e3
	orr      r0, r0, #3               ; 0224CC7C 030080e3
	; HW: Engine B display regs
	strh     r0, [r3, #2]             ; 0224CC80 b200c3e1
	ldrh     r0, [r2]                 ; 0224CC84 b000d2e1
	bic      r0, r0, #3               ; 0224CC88 0300c0e3
	orr      r0, r0, #2               ; 0224CC8C 020080e3
	strh     r0, [r2]                 ; 0224CC90 b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1]                 ; 0224CC94 b000d1e1
	bic      r0, r0, #3               ; 0224CC98 0300c0e3
	orr      r0, r0, #3               ; 0224CC9C 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1]                 ; 0224CCA0 b000c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r1, #2]             ; 0224CCA4 b200d1e1
	bic      r0, r0, #3               ; 0224CCA8 0300c0e3
	orr      r0, r0, #3               ; 0224CCAC 030080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r1, #2]             ; 0224CCB0 b200c1e1
	pop      {r3, pc}                 ; 0224CCB4 0880bde8
	; ptr to string "char/ybObjKb.ncl.l"
	.word    0x02260F04          ; 0224CCB8
	.word    0x02002500          ; 0224CCBC
	; ptr to string "char/jbBgStep3.ncg.l"
	.word    0x02260F18          ; 0224CCC0
	.word    0x02002C80          ; 0224CCC4
	; ptr to string "char/ybBgStep3.ncl.l"
	.word    0x02260F30          ; 0224CCC8
	.word    0x02002440          ; 0224CCCC
	; ptr to string "char/xb4EditAddr.nsc.l"
	.word    0x02260F48          ; 0224CCD0
	.word    0x02002900          ; 0224CCD4
	; HW: Engine B display regs
	.word    0x04001008          ; 0224CCD8
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 0224CCDC


Display_0224CCE0::
; General logic (not yet identified)
; arm at 0x0224CCE0, 0x68 bytes, class: display
; calls: Display_0225AFD8, GxDispLayersOn, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0224CCE0 f0412de9
	mov      r7, #1                   ; 0224CCE4 0170a0e3
	mov      r8, #2                   ; 0224CCE8 0280a0e3
	mov      r6, #8                   ; 0224CCEC 0860a0e3
	mov      r0, r8                   ; 0224CCF0 0800a0e1
	mov      r1, r7                   ; 0224CCF4 0710a0e1
	mov      r2, r7                   ; 0224CCF8 0720a0e1
	mov      r3, r6                   ; 0224CCFC 0630a0e1
	bl       Display_0225AFD8         ; 0224CD00 b43800eb
	mov      r5, #0                   ; 0224CD04 0050a0e3
	mov      r4, #0x15                ; 0224CD08 1540a0e3
	mov      r0, r8                   ; 0224CD0C 0800a0e1
	mov      r1, r5                   ; 0224CD10 0510a0e1
	mov      r2, r4                   ; 0224CD14 0420a0e1
	mov      r3, r6                   ; 0224CD18 0630a0e1
	bl       Display_0225AFD8         ; 0224CD1C ad3800eb
	mov      r0, r7                   ; 0224CD20 0700a0e1
	mov      r1, r7                   ; 0224CD24 0710a0e1
	bl       GxDispLayersOn           ; 0224CD28 503b00eb
	mov      r0, r5                   ; 0224CD2C 0500a0e1
	mov      r1, r4                   ; 0224CD30 0410a0e1
	bl       GxDispLayersOn           ; 0224CD34 4d3b00eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224CD38 04009fe5
	bl       Thunk_02246874           ; 0224CD3C cce6ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 0224CD40 f081bde8
	; func pointer -> Sub_0224CD48
	.word    0x0224CD48          ; 0224CD44


Sub_0224CD48::
; General logic (not yet identified)
; arm at 0x0224CD48, 0x8C bytes
; calls: Sub_0225AFB4, Sub_02244DE0, Sub_022559E0, Sub_02245144, Memcpy_0224D0C4, Sub_02245158, Sub_0224516C, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0224CD48 10402de9
	mov      r0, #1                   ; 0224CD4C 0100a0e3
	bl       Sub_0225AFB4             ; 0224CD50 973800eb
	cmp      r0, #0                   ; 0224CD54 000050e3
	popne    {r4, pc}                 ; 0224CD58 1080bd18
	mov      r4, #0                   ; 0224CD5C 0040a0e3
	mov      r0, r4                   ; 0224CD60 0400a0e1
	bl       Sub_0225AFB4             ; 0224CD64 923800eb
	cmp      r0, #0                   ; 0224CD68 000050e3
	popne    {r4, pc}                 ; 0224CD6C 1080bd18
	bl       Sub_02244DE0             ; 0224CD70 1ae0ffeb
	mov      r0, #0x14                ; 0224CD74 1400a0e3
	bl       Sub_022559E0             ; 0224CD78 182300eb
	ldr      r0, [pc, #0x48]          ; 0224CD7C 48009fe5
	ldr      r0, [r0]                 ; 0224CD80 000090e5
	ldrb     r0, [r0, #0x14]          ; 0224CD84 1400d0e5
	cmp      r0, #0                   ; 0224CD88 000050e3
	bne      .loc_0224CDA0            ; 0224CD8C 0300001a
	mov      r0, r4                   ; 0224CD90 0400a0e1
	bl       Sub_02245144             ; 0224CD94 eae0ffeb
	mov      r0, r4                   ; 0224CD98 0400a0e1
	b        .loc_0224CDBC            ; 0224CD9C 060000ea
.loc_0224CDA0:
	mov      r0, #0x1a                ; 0224CDA0 1a00a0e3
	bl       Memcpy_0224D0C4          ; 0224CDA4 c60000eb
	cmp      r0, #0                   ; 0224CDA8 000050e3
	beq      .loc_0224CDB8            ; 0224CDAC 0100000a
	mov      r0, r4                   ; 0224CDB0 0400a0e1
	bl       Sub_02245158             ; 0224CDB4 e7e0ffeb
.loc_0224CDB8:
	mov      r0, #0                   ; 0224CDB8 0000a0e3
.loc_0224CDBC:
	bl       Sub_0224516C             ; 0224CDBC eae0ffeb
	; func pointer
	ldr      r0, [pc, #8]             ; 0224CDC0 08009fe5
	bl       Thunk_02246874           ; 0224CDC4 aae6ffeb
	pop      {r4, pc}                 ; 0224CDC8 1080bde8
	.word    0x02263FE4          ; 0224CDCC
	; func pointer -> Sub_0224CDD4
	.word    0x0224CDD4          ; 0224CDD0


Sub_0224CDD4::
; General logic (not yet identified)
; arm at 0x0224CDD4, 0x20 bytes
; calls: Sub_02245130, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224CDD4 08402de9
	bl       Sub_02245130             ; 0224CDD8 d4e0ffeb
	cmp      r0, #0x1f                ; 0224CDDC 1f0050e3
	popeq    {r3, pc}                 ; 0224CDE0 0880bd08
	; func pointer
	ldr      r0, [pc, #4]             ; 0224CDE4 04009fe5
	bl       Thunk_02246874           ; 0224CDE8 a1e6ffeb
	pop      {r3, pc}                 ; 0224CDEC 0880bde8
	; func pointer -> Sub_0224CDF4
	.word    0x0224CDF4          ; 0224CDF0


Sub_0224CDF4::
; General logic (not yet identified)
; arm at 0x0224CDF4, 0x10 bytes
; calls: Sub_0224CE04, Thunk_0224D14C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224CDF4 08402de9
	bl       Sub_0224CE04             ; 0224CDF8 010000eb
	bl       Thunk_0224D14C           ; 0224CDFC d20000eb
	pop      {r3, pc}                 ; 0224CE00 0880bde8


Sub_0224CE04::
; General logic (not yet identified)
; arm at 0x0224CE04, 0x48 bytes
; calls: Sub_02245130
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0224CE04 f8402de9
	mov      r4, #1                   ; 0224CE08 0140a0e3
	mov      r5, #0                   ; 0224CE0C 0050a0e3
	ldr      r7, [pc, #0x2a0]         ; 0224CE10 a0729fe5
	bl       Sub_02245130             ; 0224CE14 c5e0ffeb
	mov      r6, r0                   ; 0224CE18 0060a0e1
	cmp      r6, #0                   ; 0224CE1C 000056e3
	bgt      .loc_0224CE2C            ; 0224CE20 010000ca
	popeq    {r3, r4, r5, r6, r7, pc} ; 0224CE24 f880bd08
	b        .loc_0224CFC0            ; 0224CE28 640000ea
.loc_0224CE2C:
	sub      r0, r6, #0x10            ; 0224CE2C 100046e2
	cmp      r0, #3                   ; 0224CE30 030050e3
	addls    pc, pc, r0, lsl #2       ; 0224CE34 00f18f90
	b        .loc_0224CFC0            ; 0224CE38 600000ea
.loc_0224CE3C:
	b        .loc_0224CE50            ; 0224CE3C 030000ea
.loc_0224CE40:
	b        .loc_0224CEEC            ; 0224CE40 290000ea
.loc_0224CE44:
	b        .loc_0224CF34            ; 0224CE44 3a0000ea
.loc_0224CE48:
	b        .loc_0224CF50            ; 0224CE48 400000ea


Sub_0224CE4C::
; Contains a loop
; arm at 0x0224CE4C, 0x278 bytes
; calls: Sub_022559E0, Sub_02245144, Sub_02245158, Sub_0224516C, Thunk_02246874, Sub_0224D568, Sub_0224D394, Sub_0224D4F0 ...
; called from 0 known site(s)
	.arm
	pop      {r3, r4, r5, r6, r7, pc} ; 0224CE4C f880bde8
.loc_0224CE50:
	ldr      r1, [r7]                 ; 0224CE50 001097e5
	ldrb     r0, [r1, #0x14]          ; 0224CE54 1400d1e5
	cmp      r0, #0                   ; 0224CE58 000050e3
	bne      .loc_0224CE6C            ; 0224CE5C 0200001a
	ldrb     r0, [r1, #0xa]           ; 0224CE60 0a00d1e5
	cmp      r0, #0                   ; 0224CE64 000050e3
	beq      .loc_0224D0AC            ; 0224CE68 8f00000a
.loc_0224CE6C:
	mov      r0, #3                   ; 0224CE6C 0300a0e3
	bl       Sub_022559E0             ; 0224CE70 da2200eb
	ldr      r2, [r7]                 ; 0224CE74 002097e5
	ldrb     r1, [r2, #0x14]          ; 0224CE78 1410d2e5
	add      r0, r1, r1, lsl #1       ; 0224CE7C 810081e0
	add      r0, r0, #2               ; 0224CE80 020080e2
	add      r0, r2, r0               ; 0224CE84 000082e0
	ldrb     r0, [r0, #8]             ; 0224CE88 0800d0e5
	cmp      r0, #0                   ; 0224CE8C 000050e3
	subeq    r0, r1, #1               ; 0224CE90 01004102
	strbeq   r0, [r2, #0x14]          ; 0224CE94 1400c205
	ldr      r1, [r7]                 ; 0224CE98 001097e5
	ldrb     r0, [r1, #0x14]          ; 0224CE9C 1400d1e5
	add      r2, r1, #8               ; 0224CEA0 082081e2
	mov      r1, r5                   ; 0224CEA4 0510a0e1
	add      r0, r0, r0, lsl #1       ; 0224CEA8 800080e0
	add      r0, r2, r0               ; 0224CEAC 000082e0
	mov      r2, #3                   ; 0224CEB0 0320a0e3
	bl       MiCpuFill8               ; 0224CEB4 33ecf6eb
	ldr      r1, [r7]                 ; 0224CEB8 001097e5
	ldrb     r0, [r1, #0x14]          ; 0224CEBC 1400d1e5
	cmp      r0, #0                   ; 0224CEC0 000050e3
	ldrbeq   r0, [r1, #0xa]           ; 0224CEC4 0a00d105
	cmpeq    r0, #0                   ; 0224CEC8 00005003
	bne      .loc_0224CED8            ; 0224CECC 0100001a
	mov      r0, r5                   ; 0224CED0 0500a0e1
	bl       Sub_02245144             ; 0224CED4 9ae0ffeb
.loc_0224CED8:
	mov      r0, #1                   ; 0224CED8 0100a0e3
	bl       Sub_02245158             ; 0224CEDC 9de0ffeb
	mov      r0, #0                   ; 0224CEE0 0000a0e3
.loc_0224CEE4:
	bl       Sub_0224516C             ; 0224CEE4 a0e0ffeb
	b        .loc_0224D0AC            ; 0224CEE8 6f0000ea
.loc_0224CEEC:
	ldr      r1, [r7]                 ; 0224CEEC 001097e5
	ldrb     r0, [r1, #0x14]          ; 0224CEF0 1400d1e5
	cmp      r0, #3                   ; 0224CEF4 030050e3
	bhs      .loc_0224D0AC            ; 0224CEF8 6b00002a
	add      r0, r0, r0, lsl #1       ; 0224CEFC 800080e0
	add      r0, r0, #2               ; 0224CF00 020080e2
	add      r0, r1, r0               ; 0224CF04 000081e0
	ldrb     r0, [r0, #8]             ; 0224CF08 0800d0e5
	cmp      r0, #0                   ; 0224CF0C 000050e3
	beq      .loc_0224D0AC            ; 0224CF10 6500000a
	mov      r0, r4                   ; 0224CF14 0400a0e1
	bl       Sub_022559E0             ; 0224CF18 b02200eb
	ldr      r2, [r7]                 ; 0224CF1C 002097e5
	mov      r0, r5                   ; 0224CF20 0500a0e1
	ldrb     r1, [r2, #0x14]          ; 0224CF24 1410d2e5
	add      r1, r1, #1               ; 0224CF28 011081e2
	strb     r1, [r2, #0x14]          ; 0224CF2C 1410c2e5
	b        .loc_0224CEE4            ; 0224CF30 ebffffea
.loc_0224CF34:
	ldr      r1, [r7]                 ; 0224CF34 001097e5
	mov      r0, #7                   ; 0224CF38 0700a0e3
	strb     r5, [r1, #0x15]          ; 0224CF3C 1550c1e5
	bl       Sub_022559E0             ; 0224CF40 a62200eb
	; func pointer
	ldr      r0, [pc, #0x170]         ; 0224CF44 70019fe5
	bl       Thunk_02246874           ; 0224CF48 49e6ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 0224CF4C f880bde8
.loc_0224CF50:
	bl       Sub_0224D568             ; 0224CF50 840100eb
	cmp      r0, #0                   ; 0224CF54 000050e3
	beq      .loc_0224CF70            ; 0224CF58 0400000a
	mov      r0, #6                   ; 0224CF5C 0600a0e3
	bl       Sub_022559E0             ; 0224CF60 9e2200eb
	ldr      r0, [r7]                 ; 0224CF64 000097e5
	strb     r4, [r0, #0x15]          ; 0224CF68 1540c0e5
	b        .loc_0224CF84            ; 0224CF6C 040000ea
.loc_0224CF70:
	ldr      r1, [r7]                 ; 0224CF70 001097e5
	mov      r2, #2                   ; 0224CF74 0220a0e3
	mov      r0, #9                   ; 0224CF78 0900a0e3
	strb     r2, [r1, #0x15]          ; 0224CF7C 1520c1e5
	bl       Sub_022559E0             ; 0224CF80 962200eb
.loc_0224CF84:
	ldr      r0, [r7]                 ; 0224CF84 000097e5
	mov      r1, #3                   ; 0224CF88 0310a0e3
	strb     r1, [r0, #0x14]          ; 0224CF8C 1410c0e5
	ldr      r1, [r7]                 ; 0224CF90 001097e5
	ldr      r0, [pc, #0x124]         ; 0224CF94 24019fe5
	ldr      r2, [r1, #4]             ; 0224CF98 042091e5
	ldr      r1, [r2]                 ; 0224CF9C 001092e5
	and      r0, r1, r0               ; 0224CFA0 000001e0
	orr      r0, r0, #0x200           ; 0224CFA4 020c80e3
	str      r0, [r2]                 ; 0224CFA8 000082e5
	bl       Sub_0224D394             ; 0224CFAC f80000eb
	bl       Sub_0224D4F0             ; 0224CFB0 4e0100eb
	; func pointer
	ldr      r0, [pc, #0x100]         ; 0224CFB4 00019fe5
	bl       Thunk_02246874           ; 0224CFB8 2de6ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 0224CFBC f880bde8
.loc_0224CFC0:
	ldr      r0, [r7]                 ; 0224CFC0 000097e5
	ldrb     r0, [r0, #0x14]          ; 0224CFC4 1400d0e5
	cmp      r0, #3                   ; 0224CFC8 030050e3
	bne      .loc_0224CFE0            ; 0224CFCC 0300001a
	mov      r0, #0x1a                ; 0224CFD0 1a00a0e3
	bl       Memcpy_0224D0C4          ; 0224CFD4 3a0000eb
	cmp      r0, #0                   ; 0224CFD8 000050e3
	bne      .loc_0224D0AC            ; 0224CFDC 3200001a
.loc_0224CFE0:
	mov      r0, #1                   ; 0224CFE0 0100a0e3
	bl       Sub_022559E0             ; 0224CFE4 7d2200eb
	ldr      r1, [r7]                 ; 0224CFE8 001097e5
	ldrb     r0, [r1, #0x14]          ; 0224CFEC 1400d1e5
	add      ip, r1, #8               ; 0224CFF0 08c081e2
	add      r5, r0, r0, lsl #1       ; 0224CFF4 805080e0
	add      r3, r5, #2               ; 0224CFF8 023085e2
	ldrb     r2, [ip, r3]             ; 0224CFFC 0320dce7
	cmp      r2, #0                   ; 0224D000 000052e3
	strbeq   r6, [ip, r3]             ; 0224D004 0360cc07
	beq      .loc_0224D05C            ; 0224D008 1300000a
	add      r1, r5, #1               ; 0224D00C 011085e2
	ldrb     r0, [ip, r1]             ; 0224D010 0100dce7
	cmp      r0, #0                   ; 0224D014 000050e3
	bne      .loc_0224D038            ; 0224D018 0600001a
	strb     r2, [ip, r1]             ; 0224D01C 0120cce7
	mov      r0, #0x1a                ; 0224D020 1a00a0e3
	strb     r6, [ip, r3]             ; 0224D024 0360cce7
	bl       Memcpy_0224D0C4          ; 0224D028 250000eb
	cmp      r0, #0                   ; 0224D02C 000050e3
	beq      .loc_0224D05C            ; 0224D030 0900000a
	b        .loc_0224D048            ; 0224D034 030000ea
.loc_0224D038:
	strb     r0, [ip, r5]             ; 0224D038 0500cce7
	ldrb     r0, [ip, r3]             ; 0224D03C 0300dce7
	strb     r0, [ip, r1]             ; 0224D040 0100cce7
	strb     r6, [ip, r3]             ; 0224D044 0360cce7
.loc_0224D048:
	ldr      r1, [r7]                 ; 0224D048 001097e5
	ldrb     r0, [r1, #0x14]          ; 0224D04C 1400d1e5
	cmp      r0, #3                   ; 0224D050 030050e3
	addlo    r0, r0, #1               ; 0224D054 01008032
	strblo   r0, [r1, #0x14]          ; 0224D058 1400c135
.loc_0224D05C:
	mov      r0, r4                   ; 0224D05C 0400a0e1
	bl       Sub_02245144             ; 0224D060 37e0ffeb
	ldr      r0, [r7]                 ; 0224D064 000097e5
	ldrb     r0, [r0, #0x14]          ; 0224D068 1400d0e5
	cmp      r0, #3                   ; 0224D06C 030050e3
	bhs      .loc_0224D07C            ; 0224D070 0100002a
	mov      r0, r4                   ; 0224D074 0400a0e1
	b        .loc_0224D080            ; 0224D078 000000ea
.loc_0224D07C:
	mov      r0, #0                   ; 0224D07C 0000a0e3
.loc_0224D080:
	bl       Sub_0224516C             ; 0224D080 39e0ffeb
	ldr      r0, [r7]                 ; 0224D084 000097e5
	ldrb     r0, [r0, #0x14]          ; 0224D088 1400d0e5
	cmp      r0, #3                   ; 0224D08C 030050e3
	bne      .loc_0224D0AC            ; 0224D090 0500001a
	mov      r0, #0x1a                ; 0224D094 1a00a0e3
	bl       Memcpy_0224D0C4          ; 0224D098 090000eb
	cmp      r0, #0                   ; 0224D09C 000050e3
	beq      .loc_0224D0AC            ; 0224D0A0 0100000a
	mov      r0, #0                   ; 0224D0A4 0000a0e3
	bl       Sub_02245158             ; 0224D0A8 2ae0ffeb
.loc_0224D0AC:
	bl       Sub_0224D2D4             ; 0224D0AC 880000eb
	bl       Sub_0224D394             ; 0224D0B0 b70000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0224D0B4 f880bde8
	.word    0x02263FE4          ; 0224D0B8
	; func pointer -> Sub_0224D150
	.word    0x0224D150          ; 0224D0BC
	.word    0xC1FFFCFF          ; 0224D0C0


Memcpy_0224D0C4::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224D0C4, 0x88 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224D0C4 38402de9
	ldr      r1, [pc, #0x78]          ; 0224D0C8 78109fe5
	mov      r4, r0                   ; 0224D0CC 0040a0e1
	ldr      r1, [r1]                 ; 0224D0D0 001091e5
	ldrb     r0, [r1, #0x14]          ; 0224D0D4 1400d1e5
	add      r2, r1, #8               ; 0224D0D8 082081e2
	add      r1, r0, r0, lsl #1       ; 0224D0DC 801080e0
	ldrb     r0, [r2, r1]             ; 0224D0E0 0100d2e7
	cmp      r0, #0                   ; 0224D0E4 000050e3
	cmpne    r0, #0x20                ; 0224D0E8 20005013
	movne    r0, #1                   ; 0224D0EC 0100a013
	popne    {r3, r4, r5, pc}         ; 0224D0F0 3880bd18
	add      r5, sp, #0               ; 0224D0F4 00508de2
	add      r0, r2, r1               ; 0224D0F8 010082e0
	mov      r1, r5                   ; 0224D0FC 0510a0e1
	mov      r2, #3                   ; 0224D100 0320a0e3
	bl       MiCpuCopy8               ; 0224D104 fdebf6eb
	mov      r2, #0                   ; 0224D108 0020a0e3
	strb     r2, [sp, #3]             ; 0224D10C 0320cde5
	mov      r0, #0x20                ; 0224D110 2000a0e3
.loc_0224D114:
	ldrb     r1, [r5, r2]             ; 0224D114 0210d5e7
	cmp      r1, #0                   ; 0224D118 000051e3
	bne      .loc_0224D130            ; 0224D11C 0300001a
	strb     r0, [r5, r2]             ; 0224D120 0200c5e7
	add      r2, r2, #1               ; 0224D124 012082e2
	cmp      r2, #3                   ; 0224D128 030052e3
	blt      .loc_0224D114            ; 0224D12C f8ffffba
.loc_0224D130:
	add      r0, sp, #0               ; 0224D130 00008de2
	bl       Sub_020201C0             ; 0224D134 214cf7eb
	cmp      r0, r4                   ; 0224D138 040050e1
	movge    r0, #1                   ; 0224D13C 0100a0a3
	movlt    r0, #0                   ; 0224D140 0000a0b3
	pop      {r3, r4, r5, pc}         ; 0224D144 3880bde8
	.word    0x02263FE4          ; 0224D148


Thunk_0224D14C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0224D14C, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 0224D14C 1eff2fe1


Sub_0224D150::
; General logic (not yet identified)
; arm at 0x0224D150, 0x1C bytes
; calls: Sub_0225B1C4, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224D150 08402de9
	mov      r0, #8                   ; 0224D154 0800a0e3
	bl       Sub_0225B1C4             ; 0224D158 193800eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224D15C 04009fe5
	bl       Thunk_02246874           ; 0224D160 c3e5ffeb
	pop      {r3, pc}                 ; 0224D164 0880bde8
	; func pointer -> Sub_0224D16C
	.word    0x0224D16C          ; 0224D168


Sub_0224D16C::
; General logic (not yet identified)
; arm at 0x0224D16C, 0x30 bytes
; calls: Sub_0225AFB4, Sub_02245100, Sub_022559E0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224D16C 08402de9
	mov      r0, #1                   ; 0224D170 0100a0e3
	bl       Sub_0225AFB4             ; 0224D174 8e3700eb
	cmp      r0, #0                   ; 0224D178 000050e3
	popne    {r3, pc}                 ; 0224D17C 0880bd18
	bl       Sub_02245100             ; 0224D180 dedfffeb
	mov      r0, #0x15                ; 0224D184 1500a0e3
	bl       Sub_022559E0             ; 0224D188 142200eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224D18C 04009fe5
	bl       Thunk_02246874           ; 0224D190 b7e5ffeb
	pop      {r3, pc}                 ; 0224D194 0880bde8
	; func pointer -> Display_0224D19C
	.word    0x0224D19C          ; 0224D198


Display_0224D19C::
; General logic (not yet identified)
; arm at 0x0224D19C, 0x8C bytes, class: display
; calls: Sub_02245180, Thunk_02246874, Display_02256C3C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224D19C 08402de9
	bl       Sub_02245180             ; 0224D1A0 f6dfffeb
	cmp      r0, #0                   ; 0224D1A4 000050e3
	popne    {r3, pc}                 ; 0224D1A8 0880bd18
	ldr      r0, [pc, #0x64]          ; 0224D1AC 64009fe5
	ldr      r0, [r0]                 ; 0224D1B0 000090e5
	ldrb     r0, [r0, #0x15]          ; 0224D1B4 1500d0e5
	cmp      r0, #0                   ; 0224D1B8 000050e3
	bne      .loc_0224D1CC            ; 0224D1BC 0200001a
	; func pointer
	ldr      r0, [pc, #0x54]          ; 0224D1C0 54009fe5
	bl       Thunk_02246874           ; 0224D1C4 aae5ffeb
	pop      {r3, pc}                 ; 0224D1C8 0880bde8
.loc_0224D1CC:
	mov      r2, #1                   ; 0224D1CC 0120a0e3
	cmp      r0, #2                   ; 0224D1D0 020050e3
	mov      ip, #0                   ; 0224D1D4 00c0a0e3
	sub      r3, r2, #2               ; 0224D1D8 023042e2
	bne      .loc_0224D1FC            ; 0224D1DC 0600001a
	mov      r0, #6                   ; 0224D1E0 0600a0e3
	mov      r1, #3                   ; 0224D1E4 0310a0e3
	str      ip, [sp]                 ; 0224D1E8 00c08de5
	bl       Display_02256C3C         ; 0224D1EC 922600eb
	; func pointer
	ldr      r0, [pc, #0x28]          ; 0224D1F0 28009fe5
	bl       Thunk_02246874           ; 0224D1F4 9ee5ffeb
	pop      {r3, pc}                 ; 0224D1F8 0880bde8
.loc_0224D1FC:
	mov      r0, #0x47                ; 0224D1FC 4700a0e3
	mov      r1, #2                   ; 0224D200 0210a0e3
	str      ip, [sp]                 ; 0224D204 00c08de5
	bl       Display_02256C3C         ; 0224D208 8b2600eb
	; func pointer
	ldr      r0, [pc, #0x10]          ; 0224D20C 10009fe5
	bl       Thunk_02246874           ; 0224D210 97e5ffeb
	pop      {r3, pc}                 ; 0224D214 0880bde8
	.word    0x02263FE4          ; 0224D218
	; func pointer -> UiYbObjMain_0224D228
	.word    0x0224D228          ; 0224D21C
	; func pointer -> Sub_0224D6A8
	.word    0x0224D6A8          ; 0224D220
	; func pointer -> Sub_0224D3E8
	.word    0x0224D3E8          ; 0224D224


UiYbObjMain_0224D228::
; References strings: "char/ybObjMain.ncl.l"
; arm at 0x0224D228, 0xAC bytes
; calls: Sub_02242B88, Sub_0225C96C, Sub_0225B6DC, UiSub_02242C24, GxDispLayersOff, Sub_022468D4, Sub_02246884, Sub_022468C0 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0224D228 18402de9
	sub      sp, sp, #4               ; 0224D22C 04d04de2
	bl       Sub_02242B88             ; 0224D230 54d6ffeb
	ldr      r0, [pc, #0x84]          ; 0224D234 84009fe5
	ldr      r0, [r0]                 ; 0224D238 000090e5
	ldr      r0, [r0, #4]             ; 0224D23C 040090e5
	bl       Sub_0225C96C             ; 0224D240 c93d00eb
	mov      r4, #0                   ; 0224D244 0040a0e3
	mov      r0, r4                   ; 0224D248 0400a0e1
	bl       Sub_0225B6DC             ; 0224D24C 223900eb
	; string "char/ybObjMain.ncl.l"
	ldr      r0, [pc, #0x6c]          ; 0224D250 6c009fe5
	; func pointer
	ldr      r1, [pc, #0x6c]          ; 0224D254 6c109fe5
	bl       UiSub_02242C24           ; 0224D258 71d6ffeb
	mov      r0, #1                   ; 0224D25C 0100a0e3
	mov      r1, r0                   ; 0224D260 0010a0e1
	bl       GxDispLayersOff          ; 0224D264 163a00eb
	mov      r0, r4                   ; 0224D268 0400a0e1
	mov      r1, #0x15                ; 0224D26C 1510a0e3
	bl       GxDispLayersOff          ; 0224D270 133a00eb
	add      r0, sp, #0               ; 0224D274 00008de2
	mov      r1, r4                   ; 0224D278 0410a0e1
	bl       Sub_022468D4             ; 0224D27C 94e5ffeb
	ldr      r4, [sp]                 ; 0224D280 00409de5
	mov      r0, #2                   ; 0224D284 0200a0e3
	cmp      r4, #3                   ; 0224D288 030054e3
	addge    r4, r4, #1               ; 0224D28C 014084a2
	mov      r1, #1                   ; 0224D290 0110a0e3
	strge    r4, [sp]                 ; 0224D294 00408da5
	bl       Sub_02246884             ; 0224D298 79e5ffeb
	add      r1, r4, #3               ; 0224D29C 031084e2
	mov      r0, #0                   ; 0224D2A0 0000a0e3
	bl       Sub_022468C0             ; 0224D2A4 85e5ffeb
	; func pointer
	ldr      r0, [pc, #0x1c]          ; 0224D2A8 1c009fe5
	bl       Thunk_02246874           ; 0224D2AC 70e5ffeb
	ldr      r0, [pc, #0x18]          ; 0224D2B0 18009fe5
	bl       Sub_0225BE6C             ; 0224D2B4 ec3a00eb
	add      sp, sp, #4               ; 0224D2B8 04d08de2
	pop      {r3, r4, pc}             ; 0224D2BC 1880bde8
	.word    0x02263FE4          ; 0224D2C0
	; ptr to string "char/ybObjMain.ncl.l"
	.word    0x02260F60          ; 0224D2C4
	.word    0x02002500          ; 0224D2C8
	; func pointer -> Sub_0224DD30
	.word    0x0224DD30          ; 0224D2CC
	.word    0x02263FE4          ; 0224D2D0


Sub_0224D2D4::
; Contains a loop
; arm at 0x0224D2D4, 0xC0 bytes
; calls: Sub_0225B948, Sub_0225B890, Sub_0225B9F8
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 0224D2D4 f0432de9
	sub      sp, sp, #0x1c            ; 0224D2D8 1cd04de2
	ldr      r5, [pc, #0xa4]          ; 0224D2DC a4509fe5
	; ptr 0x02260004
	ldr      r0, [pc, #0xa4]          ; 0224D2E0 a4009fe5
	ldr      r1, [r5]                 ; 0224D2E4 001095e5
	ldrh     r7, [r0]                 ; 0224D2E8 b070d0e1
	ldrh     r6, [r0, #2]             ; 0224D2EC b260d0e1
	mov      r3, #0xb                 ; 0224D2F0 0b30a0e3
	mov      r2, #0x10                ; 0224D2F4 1020a0e3
	mov      r4, #0                   ; 0224D2F8 0040a0e3
	ldr      r0, [r1]                 ; 0224D2FC 000091e5
	mov      r1, r4                   ; 0224D300 0410a0e1
	strh     r7, [sp, #0x14]          ; 0224D304 b471cde1
	strh     r6, [sp, #0x16]          ; 0224D308 b661cde1
	strh     r3, [sp, #0x18]          ; 0224D30C b831cde1
	strh     r2, [sp, #0x1a]          ; 0224D310 ba21cde1
	bl       Sub_0225B948             ; 0224D314 8b3900eb
	; ptr 0x0225FFF0
	ldr      sb, [pc, #0x70]          ; 0224D318 70909fe5
	strh     r4, [sp, #0x12]          ; 0224D31C b241cde1
	mov      r8, #2                   ; 0224D320 0280a0e3
	mov      r7, #0x480               ; 0224D324 127da0e3
	add      r6, sp, #0x10            ; 0224D328 10608de2
.loc_0224D32C:
	ldr      ip, [r5]                 ; 0224D32C 00c095e5
	ldrb     r1, [sb, r4]             ; 0224D330 0410d9e7
	add      r0, ip, r4               ; 0224D334 04008ce0
	ldrb     r3, [r0, #8]             ; 0224D338 0830d0e5
	ldrh     r0, [sp, #0x1a]          ; 0224D33C ba01dde1
	ldrh     r2, [sp, #0x16]          ; 0224D340 b621dde1
	strh     r3, [sp, #0x10]          ; 0224D344 b031cde1
	stm      sp, {r0, r8}             ; 0224D348 01018de8
	str      r7, [sp, #8]             ; 0224D34C 08708de5
	str      r6, [sp, #0xc]           ; 0224D350 0c608de5
	ldrh     r3, [sp, #0x18]          ; 0224D354 b831dde1
	ldr      r0, [ip]                 ; 0224D358 00009ce5
	strh     r1, [sp, #0x14]          ; 0224D35C b411cde1
	bl       Sub_0225B890             ; 0224D360 4a3900eb
	add      r4, r4, #1               ; 0224D364 014084e2
	cmp      r4, #0xc                 ; 0224D368 0c0054e3
	blt      .loc_0224D32C            ; 0224D36C eeffffba
	ldr      r0, [pc, #0x10]          ; 0224D370 10009fe5
	ldr      r0, [r0]                 ; 0224D374 000090e5
	ldr      r0, [r0]                 ; 0224D378 000090e5
	bl       Sub_0225B9F8             ; 0224D37C 9d3900eb
	add      sp, sp, #0x1c            ; 0224D380 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0224D384 f083bde8
	.word    0x02263FE4          ; 0224D388
	.word    0x02260004          ; 0224D38C
	.word    0x0225FFF0          ; 0224D390


Sub_0224D394::
; Leaf function (calls nothing)
; arm at 0x0224D394, 0x54 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x40]          ; 0224D394 40009fe5
	ldr      r2, [r0]                 ; 0224D398 002090e5
	ldrb     r0, [r2, #0x14]          ; 0224D39C 1400d2e5
	ldr      r3, [r2, #4]             ; 0224D3A0 043092e5
	cmp      r0, #3                   ; 0224D3A4 030050e3
	movgt    r0, #3                   ; 0224D3A8 0300a0c3
	add      r1, r0, r0, lsl #1       ; 0224D3AC 801080e0
	; ptr 0x0225FFF0
	ldr      r0, [pc, #0x28]          ; 0224D3B0 28009fe5
	add      r1, r1, #2               ; 0224D3B4 021081e2
	ldrb     r2, [r0, r1]             ; 0224D3B8 0120d0e7
	ldr      r1, [r3]                 ; 0224D3BC 001093e5
	ldr      r0, [pc, #0x1c]          ; 0224D3C0 1c009fe5
	lsl      r2, r2, #0x17            ; 0224D3C4 822ba0e1
	and      r0, r1, r0               ; 0224D3C8 000001e0
	orr      r0, r0, #0x28            ; 0224D3CC 280080e3
	orr      r0, r0, r2, lsr #7       ; 0224D3D0 a20380e1
	str      r0, [r3]                 ; 0224D3D4 000083e5
	bx       lr                       ; 0224D3D8 1eff2fe1
	.word    0x02263FE4          ; 0224D3DC
	.word    0x0225FFF0          ; 0224D3E0
	.word    0xFE00FF00          ; 0224D3E4


Sub_0224D3E8::
; General logic (not yet identified)
; arm at 0x0224D3E8, 0x58 bytes
; calls: Sub_02256F9C, Sub_022559E0, Sub_02256F58, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224D3E8 08402de9
	bl       Sub_02256F9C             ; 0224D3EC ea2600eb
	ldr      r1, [pc, #0x40]          ; 0224D3F0 40109fe5
	ldr      r2, [r1]                 ; 0224D3F4 002091e5
	strb     r0, [r2, #0x15]          ; 0224D3F8 1500c2e5
	ldr      r0, [r1]                 ; 0224D3FC 000091e5
	ldrb     r0, [r0, #0x15]          ; 0224D400 1500d0e5
	cmp      r0, #0                   ; 0224D404 000050e3
	beq      .loc_0224D418            ; 0224D408 0200000a
	cmp      r0, #1                   ; 0224D40C 010050e3
	beq      .loc_0224D420            ; 0224D410 0200000a
	pop      {r3, pc}                 ; 0224D414 0880bde8
.loc_0224D418:
	mov      r0, #7                   ; 0224D418 0700a0e3
	b        .loc_0224D424            ; 0224D41C 000000ea
.loc_0224D420:
	mov      r0, #0xe                 ; 0224D420 0e00a0e3
.loc_0224D424:
	bl       Sub_022559E0             ; 0224D424 6d2100eb
	bl       Sub_02256F58             ; 0224D428 ca2600eb
	; func pointer
	ldr      r0, [pc, #8]             ; 0224D42C 08009fe5
	bl       Thunk_02246874           ; 0224D430 0fe5ffeb
	pop      {r3, pc}                 ; 0224D434 0880bde8
	.word    0x02263FE4          ; 0224D438
	; func pointer -> Sub_0224D440
	.word    0x0224D440          ; 0224D43C


Sub_0224D440::
; General logic (not yet identified)
; arm at 0x0224D440, 0xB0 bytes
; calls: Sub_02256FB0, Thunk_02246874, Sub_022468D4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224D440 38402de9
	sub      sp, sp, #0x18            ; 0224D444 18d04de2
	; ptr 0x02260EEC
	ldr      ip, [pc, #0x8c]          ; 0224D448 8cc09fe5
	add      r4, sp, #4               ; 0224D44C 04408de2
	ldm      ip!, {r0, r1, r2, r3}    ; 0224D450 0f00bce8
	mov      r5, r4                   ; 0224D454 0450a0e1
	stm      r4!, {r0, r1, r2, r3}    ; 0224D458 0f00a4e8
	ldr      r0, [ip]                 ; 0224D45C 00009ce5
	str      r0, [r4]                 ; 0224D460 000084e5
	bl       Sub_02256FB0             ; 0224D464 d12600eb
	cmp      r0, #0                   ; 0224D468 000050e3
	addne    sp, sp, #0x18            ; 0224D46C 18d08d12
	popne    {r3, r4, r5, pc}         ; 0224D470 3880bd18
	ldr      r4, [pc, #0x64]          ; 0224D474 64409fe5
	ldr      r1, [r4]                 ; 0224D478 001094e5
	ldrb     r0, [r1, #0x15]          ; 0224D47C 1500d1e5
	cmp      r0, #0                   ; 0224D480 000050e3
	bne      .loc_0224D4AC            ; 0224D484 0800001a
	ldr      r3, [r1, #4]             ; 0224D488 043091e5
	ldr      r1, [pc, #0x50]          ; 0224D48C 50109fe5
	ldr      r2, [r3]                 ; 0224D490 002093e5
	; func pointer
	ldr      r0, [pc, #0x4c]          ; 0224D494 4c009fe5
	and      r1, r2, r1               ; 0224D498 011002e0
	str      r1, [r3]                 ; 0224D49C 001083e5
	bl       Thunk_02246874           ; 0224D4A0 f3e4ffeb
	add      sp, sp, #0x18            ; 0224D4A4 18d08de2
	pop      {r3, r4, r5, pc}         ; 0224D4A8 3880bde8
.loc_0224D4AC:
	add      r0, sp, #0               ; 0224D4AC 00008de2
	mov      r1, #0                   ; 0224D4B0 0010a0e3
	bl       Sub_022468D4             ; 0224D4B4 06e5ffeb
	ldr      r0, [sp]                 ; 0224D4B8 00009de5
	ldr      r2, [r4]                 ; 0224D4BC 002094e5
	ldr      r1, [r5, r0, lsl #2]     ; 0224D4C0 001195e7
	add      r0, r2, #8               ; 0224D4C4 080082e2
	blx      r1                       ; 0224D4C8 31ff2fe1
	; func pointer
	ldr      r0, [pc, #0x18]          ; 0224D4CC 18009fe5
	bl       Thunk_02246874           ; 0224D4D0 e7e4ffeb
	add      sp, sp, #0x18            ; 0224D4D4 18d08de2
	pop      {r3, r4, r5, pc}         ; 0224D4D8 3880bde8
	.word    0x02260EEC          ; 0224D4DC
	.word    0x02263FE4          ; 0224D4E0
	.word    0xC1FFFCFF          ; 0224D4E4
	; func pointer -> Sub_0224CD48
	.word    0x0224CD48          ; 0224D4E8
	; func pointer -> UiYbObjMain_0224D228
	.word    0x0224D228          ; 0224D4EC


Sub_0224D4F0::
; Contains a loop
; arm at 0x0224D4F0, 0x78 bytes
; calls: Sub_0224D2D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224D4F0 38402de9
	mov      r4, #0                   ; 0224D4F4 0040a0e3
	ldr      r0, [pc, #0x64]          ; 0224D4F8 64009fe5
	mov      r1, #0x20                ; 0224D4FC 2010a0e3
	mov      r2, #0x30                ; 0224D500 3020a0e3
	mov      ip, r4                   ; 0224D504 04c0a0e1
.loc_0224D508:
	ldr      lr, [r0]                 ; 0224D508 00e090e5
	add      r3, r4, r4, lsl #1       ; 0224D50C 843084e0
	add      lr, lr, #8               ; 0224D510 08e08ee2
	mov      r5, ip                   ; 0224D514 0c50a0e1
	add      lr, lr, r3               ; 0224D518 03e08ee0
.loc_0224D51C:
	ldrb     r3, [lr, r5]             ; 0224D51C 0530dee7
	cmp      r3, #0x30                ; 0224D520 300053e3
	cmpne    r3, #0x20                ; 0224D524 20005313
	beq      .loc_0224D534            ; 0224D528 0100000a
	cmp      r3, #0                   ; 0224D52C 000053e3
	bne      .loc_0224D550            ; 0224D530 0600001a
.loc_0224D534:
	mov      r3, r2                   ; 0224D534 0230a0e1
	cmp      r5, #2                   ; 0224D538 020055e3
	movne    r3, r1                   ; 0224D53C 0130a011
	strb     r3, [lr, r5]             ; 0224D540 0530cee7
	add      r5, r5, #1               ; 0224D544 015085e2
	cmp      r5, #3                   ; 0224D548 030055e3
	blt      .loc_0224D51C            ; 0224D54C f2ffffba
.loc_0224D550:
	add      r4, r4, #1               ; 0224D550 014084e2
	cmp      r4, #4                   ; 0224D554 040054e3
	blt      .loc_0224D508            ; 0224D558 eaffffba
	bl       Sub_0224D2D4             ; 0224D55C 5cffffeb
	pop      {r3, r4, r5, pc}         ; 0224D560 3880bde8
	.word    0x02263FE4          ; 0224D564


Sub_0224D568::
; Contains a loop
; arm at 0x0224D568, 0x140 bytes
; calls: Memcpy_0225584C, Sub_022468D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0224D568 78402de9
	sub      sp, sp, #0xc             ; 0224D56C 0cd04de2
	; ptr 0x0225FFE8
	ldr      r1, [pc, #0x128]         ; 0224D570 28119fe5
	ldr      r0, [pc, #0x128]         ; 0224D574 28019fe5
	ldrb     r4, [r1]                 ; 0224D578 0040d1e5
	ldrb     r3, [r1, #1]             ; 0224D57C 0130d1e5
	ldrb     r2, [r1, #2]             ; 0224D580 0220d1e5
	ldrb     r1, [r1, #3]             ; 0224D584 0310d1e5
	mov      r5, #0                   ; 0224D588 0050a0e3
	ldr      r0, [r0]                 ; 0224D58C 000090e5
	strb     r3, [sp, #9]             ; 0224D590 0930cde5
	add      r6, sp, #8               ; 0224D594 08608de2
	strb     r4, [sp, #8]             ; 0224D598 0840cde5
	strb     r2, [sp, #0xa]           ; 0224D59C 0a20cde5
	strb     r1, [sp, #0xb]           ; 0224D5A0 0b10cde5
	mov      ip, r5                   ; 0224D5A4 05c0a0e1
	add      r3, r0, #8               ; 0224D5A8 083080e2
.loc_0224D5AC:
	add      r2, ip, ip, lsl #1       ; 0224D5AC 8c208ce0
	ldrb     r1, [r3, r2]             ; 0224D5B0 0210d3e7
	add      r4, r3, r2               ; 0224D5B4 024083e0
	cmp      r1, #0x20                ; 0224D5B8 200051e3
	beq      .loc_0224D5EC            ; 0224D5BC 0a00000a
	mov      lr, r5                   ; 0224D5C0 05e0a0e1
.loc_0224D5C4:
	ldrb     r2, [r4, lr]             ; 0224D5C4 0e20d4e7
	ldrb     r1, [r6, lr]             ; 0224D5C8 0e10d6e7
	cmp      r2, r1                   ; 0224D5CC 010052e1
	addhi    sp, sp, #0xc             ; 0224D5D0 0cd08d82
	movhi    r0, #0                   ; 0224D5D4 0000a083
	pophi    {r3, r4, r5, r6, pc}     ; 0224D5D8 7880bd88
	blo      .loc_0224D5EC            ; 0224D5DC 0200003a
	add      lr, lr, #1               ; 0224D5E0 01e08ee2
	cmp      lr, #3                   ; 0224D5E4 03005ee3
	blt      .loc_0224D5C4            ; 0224D5E8 f5ffffba
.loc_0224D5EC:
	add      ip, ip, #1               ; 0224D5EC 01c08ce2
	cmp      ip, #4                   ; 0224D5F0 04005ce3
	blt      .loc_0224D5AC            ; 0224D5F4 ecffffba
	add      r4, sp, #0               ; 0224D5F8 00408de2
	add      r0, r0, #8               ; 0224D5FC 080080e2
	mov      r1, r4                   ; 0224D600 0410a0e1
	bl       Memcpy_0225584C          ; 0224D604 902000eb
	mov      r6, #0                   ; 0224D608 0060a0e3
	add      r0, sp, #4               ; 0224D60C 04008de2
	mov      r1, r6                   ; 0224D610 0610a0e1
	bl       Sub_022468D4             ; 0224D614 aee4ffeb
	ldr      r0, [sp, #4]             ; 0224D618 04009de5
	cmp      r0, #1                   ; 0224D61C 010050e3
	bne      .loc_0224D684            ; 0224D620 1700001a
	mov      r1, #1                   ; 0224D624 0110a0e3
	mov      ip, r6                   ; 0224D628 06c0a0e1
	mov      r2, r1                   ; 0224D62C 0120a0e1
.loc_0224D630:
	ldrb     r3, [r4, ip]             ; 0224D630 0c30d4e7
	mov      lr, r5                   ; 0224D634 05e0a0e1
.loc_0224D638:
	cmp      r6, #0                   ; 0224D638 000056e3
	rsb      r0, lr, #7               ; 0224D63C 07006ee2
	beq      .loc_0224D658            ; 0224D640 0400000a
	tst      r3, r2, lsl r0           ; 0224D644 120013e1
	beq      .loc_0224D660            ; 0224D648 0400000a
	add      sp, sp, #0xc             ; 0224D64C 0cd08de2
	mov      r0, #0                   ; 0224D650 0000a0e3
	pop      {r3, r4, r5, r6, pc}     ; 0224D654 7880bde8
.loc_0224D658:
	tst      r3, r1, lsl r0           ; 0224D658 110013e1
	moveq    r6, r1                   ; 0224D65C 0160a001
.loc_0224D660:
	add      lr, lr, #1               ; 0224D660 01e08ee2
	cmp      lr, #8                   ; 0224D664 08005ee3
	blt      .loc_0224D638            ; 0224D668 f2ffffba
	add      ip, ip, #1               ; 0224D66C 01c08ce2
	cmp      ip, #4                   ; 0224D670 04005ce3
	blt      .loc_0224D630            ; 0224D674 edffffba
	add      sp, sp, #0xc             ; 0224D678 0cd08de2
	mov      r0, #1                   ; 0224D67C 0100a0e3
	pop      {r3, r4, r5, r6, pc}     ; 0224D680 7880bde8
.loc_0224D684:
	mov      r0, r4                   ; 0224D684 0400a0e1
	bl       GamespySub_0205FB14      ; 0224D688 2149f8eb
	cmp      r0, #0                   ; 0224D68C 000050e3
	movne    r6, #1                   ; 0224D690 0160a013
	mov      r0, r6                   ; 0224D694 0600a0e1
	add      sp, sp, #0xc             ; 0224D698 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 0224D69C 7880bde8
	.word    0x0225FFE8          ; 0224D6A0
	.word    0x02263FE4          ; 0224D6A4


Sub_0224D6A8::
; General logic (not yet identified)
; arm at 0x0224D6A8, 0x2C bytes
; calls: Sub_02256F9C, Sub_022559E0, Sub_02256F58, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224D6A8 08402de9
	bl       Sub_02256F9C             ; 0224D6AC 3a2600eb
	cmp      r0, #0                   ; 0224D6B0 000050e3
	popne    {r3, pc}                 ; 0224D6B4 0880bd18
	mov      r0, #6                   ; 0224D6B8 0600a0e3
	bl       Sub_022559E0             ; 0224D6BC c72000eb
	bl       Sub_02256F58             ; 0224D6C0 242600eb
	; func pointer
	ldr      r0, [pc, #4]             ; 0224D6C4 04009fe5
	bl       Thunk_02246874           ; 0224D6C8 69e4ffeb
	pop      {r3, pc}                 ; 0224D6CC 0880bde8
	; func pointer -> Sub_0224D6D4
	.word    0x0224D6D4          ; 0224D6D0


Sub_0224D6D4::
; General logic (not yet identified)
; arm at 0x0224D6D4, 0x44 bytes
; calls: Sub_02256FB0, Thunk_02246874
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0224D6D4 08402de9
	bl       Sub_02256FB0             ; 0224D6D8 342600eb
	cmp      r0, #0                   ; 0224D6DC 000050e3
	popne    {r3, pc}                 ; 0224D6E0 0880bd18
	ldr      r0, [pc, #0x20]          ; 0224D6E4 20009fe5
	ldr      r1, [pc, #0x20]          ; 0224D6E8 20109fe5
	ldr      r2, [r0]                 ; 0224D6EC 002090e5
	; func pointer
	ldr      r0, [pc, #0x1c]          ; 0224D6F0 1c009fe5
	ldr      r3, [r2, #4]             ; 0224D6F4 043092e5
	ldr      r2, [r3]                 ; 0224D6F8 002093e5
	and      r1, r2, r1               ; 0224D6FC 011002e0
	str      r1, [r3]                 ; 0224D700 001083e5
	bl       Thunk_02246874           ; 0224D704 5ae4ffeb
	pop      {r3, pc}                 ; 0224D708 0880bde8
	.word    0x02263FE4          ; 0224D70C
	.word    0xC1FFFCFF          ; 0224D710
	; func pointer -> Sub_0224CD48
	.word    0x0224CD48          ; 0224D714

