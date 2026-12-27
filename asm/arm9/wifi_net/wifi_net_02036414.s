; wifi_net/wifi_net_02036414.s  0x02036414-0x020389FC  (wifi_net)
; Nintendo WiFi / networking library code (identified by HTTP/UDP/DWC strings). Categories are heuristic.

	.text


UdpEngine_02036414::
; References strings: "[Udp Engine] Socket error, passing to ap"
; Contains a loop
; arm at 0x02036414, 0x8C bytes, class: wifi_net
; calls: Thunk_0203638C, Sub_02035E3C, ArrayGetCount, ArrayGetElement
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02036414 f8402de9
	bl       Thunk_0203638C           ; 02036418 dbffffeb
	mov      r7, r0                   ; 0203641C 0070a0e1
	; string "[Udp Engine] Socket error, passing to app and me"
	ldr      r3, [pc, #0x74]          ; 02036420 74309fe5
	mov      r0, #0xa                 ; 02036424 0a00a0e3
	mov      r1, #0                   ; 02036428 0010a0e3
	mov      r2, #0x10                ; 0203642C 1020a0e3
	bl       Sub_02035E3C             ; 02036430 81feffeb
	ldr      r2, [r7, #0x24]          ; 02036434 242097e5
	cmp      r2, #0                   ; 02036438 000052e3
	beq      .loc_0203644C            ; 0203643C 0200000a
	ldr      r1, [r7, #0x2c]          ; 02036440 2c1097e5
	mov      r0, #3                   ; 02036444 0300a0e3
	blx      r2                       ; 02036448 32ff2fe1
.loc_0203644C:
	ldr      r0, [r7, #8]             ; 0203644C 080097e5
	bl       ArrayGetCount            ; 02036450 e6f5ffeb
	mov      r6, r0                   ; 02036454 0060a0e1
	mov      r5, #0                   ; 02036458 0050a0e3
	cmp      r6, #0                   ; 0203645C 000056e3
	pople    {r3, r4, r5, r6, r7, pc} ; 02036460 f880bdd8
	mov      r4, #3                   ; 02036464 0340a0e3
.loc_02036468:
	ldr      r0, [r7, #8]             ; 02036468 080097e5
	mov      r1, r5                   ; 0203646C 0510a0e1
	bl       ArrayGetElement          ; 02036470 e0f5ffeb
	ldr      r2, [r0, #0x34]          ; 02036474 342090e5
	cmp      r2, #0                   ; 02036478 000052e3
	beq      .loc_0203648C            ; 0203647C 0200000a
	ldr      r1, [r0, #0x38]          ; 02036480 381090e5
	mov      r0, r4                   ; 02036484 0400a0e1
	blx      r2                       ; 02036488 32ff2fe1
.loc_0203648C:
	add      r5, r5, #1               ; 0203648C 015085e2
	cmp      r5, r6                   ; 02036490 060055e1
	blt      .loc_02036468            ; 02036494 f3ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 02036498 f880bde8
	; ptr to string "[Udp Engine] Socket error, passing to app and me"
	.word    0x0214C564          ; 0203649C


UdpEngine_020364A0::
; References strings: "[Udp Engine] Connection closed to %s\n" | "[Udp Engine] Connection closed: passed t" | "[Udp Engine] Connection closed: passed t"
; Contains a loop
; arm at 0x020364A0, 0x190 bytes, class: wifi_net
; calls: Thunk_0203638C, UdpSub_02047204, UdpSub_0204720C, Format_02049A20, Sub_02035E3C, ArrayGetCount, ArrayGetElement, Sub_02033DD8 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020364A0 f84f2de9
	sub      sp, sp, #0x28            ; 020364A4 28d04de2
	mov      sb, r1                   ; 020364A8 0190a0e1
	mov      sl, r0                   ; 020364AC 00a0a0e1
	bl       Thunk_0203638C           ; 020364B0 b5ffffeb
	sub      r1, sb, #2               ; 020364B4 021049e2
	cmp      r1, #1                   ; 020364B8 010051e3
	mov      r6, r0                   ; 020364BC 0060a0e1
	movls    sb, #2                   ; 020364C0 0290a093
	bls      .loc_020364D0            ; 020364C4 0100009a
	cmp      sb, #4                   ; 020364C8 040059e3
	moveq    sb, #3                   ; 020364CC 0390a003
.loc_020364D0:
	mov      r0, sl                   ; 020364D0 0a00a0e1
	bl       UdpSub_02047204          ; 020364D4 4a4300eb
	mov      r4, r0                   ; 020364D8 0040a0e1
	mov      r0, sl                   ; 020364DC 0a00a0e1
	bl       UdpSub_0204720C          ; 020364E0 494300eb
	mov      r1, r0                   ; 020364E4 0010a0e1
	add      r2, sp, #4               ; 020364E8 04208de2
	mov      r0, r4                   ; 020364EC 0400a0e1
	bl       Format_02049A20          ; 020364F0 4a4d00eb
	mov      r7, #0                   ; 020364F4 0070a0e3
	str      r0, [sp]                 ; 020364F8 00008de5
	; string "[Udp Engine] Connection closed to %s\n"
	ldr      r3, [pc, #0x11c]         ; 020364FC 1c319fe5
	mov      r0, #0xa                 ; 02036500 0a00a0e3
	mov      r1, r7                   ; 02036504 0710a0e1
	mov      r2, #0x10                ; 02036508 1020a0e3
	bl       Sub_02035E3C             ; 0203650C 4afeffeb
	ldr      r0, [r6, #8]             ; 02036510 080096e5
	bl       ArrayGetCount            ; 02036514 b5f5ffeb
	mov      r8, r0                   ; 02036518 0080a0e1
	cmp      r8, #0                   ; 0203651C 000058e3
	ble      .loc_02036590            ; 02036520 1a0000da
	mov      fp, #0xa                 ; 02036524 0ab0a0e3
.loc_02036528:
	ldr      r0, [r6, #8]             ; 02036528 080096e5
	mov      r1, r7                   ; 0203652C 0710a0e1
	bl       ArrayGetElement          ; 02036530 b0f5ffeb
	mov      r5, r0                   ; 02036534 0050a0e1
	ldr      r0, [r5, #0x24]          ; 02036538 240095e5
	cmp      r0, #0                   ; 0203653C 000050e3
	beq      .loc_02036584            ; 02036540 0f00000a
	; string "[Udp Engine] Connection closed: passed to messag"
	ldr      r3, [pc, #0xd8]          ; 02036544 d8309fe5
	mov      r0, fp                   ; 02036548 0b00a0e1
	mov      r1, #0                   ; 0203654C 0010a0e3
	mov      r2, #0x10                ; 02036550 1020a0e3
	bl       Sub_02035E3C             ; 02036554 38feffeb
	mov      r0, sl                   ; 02036558 0a00a0e1
	bl       UdpSub_02047204          ; 0203655C 284300eb
	mov      r4, r0                   ; 02036560 0040a0e1
	mov      r0, sl                   ; 02036564 0a00a0e1
	bl       UdpSub_0204720C          ; 02036568 274300eb
	mov      r1, r0                   ; 0203656C 0010a0e1
	mov      r0, r4                   ; 02036570 0400a0e1
	ldr      r3, [r5, #0x38]          ; 02036574 383095e5
	ldr      r4, [r5, #0x24]          ; 02036578 244095e5
	mov      r2, sb                   ; 0203657C 0920a0e1
	blx      r4                       ; 02036580 34ff2fe1
.loc_02036584:
	add      r7, r7, #1               ; 02036584 017087e2
	cmp      r7, r8                   ; 02036588 080057e1
	blt      .loc_02036528            ; 0203658C e5ffffba
.loc_02036590:
	ldr      r0, [r6, #0x14]          ; 02036590 140096e5
	cmp      r0, #0                   ; 02036594 000050e3
	beq      .loc_020365DC            ; 02036598 0f00000a
	; string "[Udp Engine] Connection closed: passed to app\n"
	ldr      r3, [pc, #0x84]          ; 0203659C 84309fe5
	mov      r0, #0xa                 ; 020365A0 0a00a0e3
	mov      r1, #0                   ; 020365A4 0010a0e3
	mov      r2, #0x10                ; 020365A8 1020a0e3
	bl       Sub_02035E3C             ; 020365AC 22feffeb
	mov      r0, sl                   ; 020365B0 0a00a0e1
	bl       UdpSub_02047204          ; 020365B4 124300eb
	mov      r4, r0                   ; 020365B8 0040a0e1
	mov      r0, sl                   ; 020365BC 0a00a0e1
	bl       UdpSub_0204720C          ; 020365C0 114300eb
	mov      r2, sb                   ; 020365C4 0920a0e1
	mov      r1, r0                   ; 020365C8 0010a0e1
	mov      r0, r4                   ; 020365CC 0400a0e1
	ldr      r3, [r6, #0x2c]          ; 020365D0 2c3096e5
	ldr      r4, [r6, #0x14]          ; 020365D4 144096e5
	blx      r4                       ; 020365D8 34ff2fe1
.loc_020365DC:
	mov      r4, #0                   ; 020365DC 0040a0e3
	str      sl, [sp, #0x24]          ; 020365E0 24a08de5
	str      r4, [sp]                 ; 020365E4 00408de5
	ldr      r0, [r6, #4]             ; 020365E8 040096e5
	; func pointer
	ldr      r2, [pc, #0x38]          ; 020365EC 38209fe5
	add      r1, sp, #0x1c            ; 020365F0 1c108de2
	mov      r3, r4                   ; 020365F4 0430a0e1
	bl       Sub_02033DD8             ; 020365F8 f6f5ffeb
	mov      r1, r0                   ; 020365FC 0010a0e1
	sub      r0, r4, #1               ; 02036600 010044e2
	cmp      r1, r0                   ; 02036604 000051e1
	addeq    sp, sp, #0x28            ; 02036608 28d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203660C f88fbd08
	ldr      r0, [r6, #4]             ; 02036610 040096e5
	bl       Sub_02033D6C             ; 02036614 d4f5ffeb
	add      sp, sp, #0x28            ; 02036618 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203661C f88fbde8
	; ptr to string "[Udp Engine] Connection closed to %s\n"
	.word    0x0214C5A4          ; 02036620
	; ptr to string "[Udp Engine] Connection closed: passed to messag"
	.word    0x0214C5CC          ; 02036624
	; ptr to string "[Udp Engine] Connection closed: passed to app\n"
	.word    0x0214C608          ; 02036628
	; func pointer -> Sub_020363FC
	.word    0x020363FC          ; 0203662C


UdpEngine_02036630::
; References strings: "[Udp Engine] Connect rejected by %s\n" | "[Udp Engine] Passing connect result to m" | "[Udp Engine] Passing connect result to a"
; Contains a loop
; arm at 0x02036630, 0x27C bytes, class: wifi_net
; calls: Thunk_0203638C, UdpSub_02047204, UdpSub_0204720C, Sub_02033DD8, Format_02049A20, Sub_02035E3C, Sub_02033D6C, ArrayGetCount ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02036630 f04f2de9
	sub      sp, sp, #0x3c            ; 02036634 3cd04de2
	mov      fp, r1                   ; 02036638 01b0a0e1
	mov      r4, r0                   ; 0203663C 0040a0e1
	mov      r5, #0                   ; 02036640 0050a0e3
	bl       Thunk_0203638C           ; 02036644 50ffffeb
	mov      r6, r0                   ; 02036648 0060a0e1
	cmp      fp, #7                   ; 0203664C 07005be3
	addls    pc, pc, fp, lsl #2       ; 02036650 0bf18f90
	b        .loc_02036698            ; 02036654 0f0000ea
.loc_02036658:
	b        .loc_02036690            ; 02036658 0c0000ea
.loc_0203665C:
	b        .loc_02036698            ; 0203665C 0d0000ea
.loc_02036660:
	b        .loc_02036680            ; 02036660 060000ea
.loc_02036664:
	b        .loc_02036698            ; 02036664 0b0000ea
.loc_02036668:
	b        .loc_02036698            ; 02036668 0a0000ea
.loc_0203666C:
	b        .loc_02036698            ; 0203666C 090000ea
.loc_02036670:
	b        .loc_02036688            ; 02036670 040000ea
.loc_02036674:
	b        .loc_02036678            ; 02036674 ffffffea
.loc_02036678:
	mov      r0, #7                   ; 02036678 0700a0e3
	b        .loc_0203669C            ; 0203667C 060000ea
.loc_02036680:
	mov      r0, #2                   ; 02036680 0200a0e3
	b        .loc_0203669C            ; 02036684 040000ea
.loc_02036688:
	mov      r0, #6                   ; 02036688 0600a0e3
	b        .loc_0203669C            ; 0203668C 020000ea
.loc_02036690:
	mov      r0, r5                   ; 02036690 0500a0e1
	b        .loc_0203669C            ; 02036694 000000ea
.loc_02036698:
	mov      r0, #0xd                 ; 02036698 0d00a0e3
.loc_0203669C:
	str      r0, [sp, #8]             ; 0203669C 08008de5
	cmp      fp, #2                   ; 020366A0 02005be3
	bne      .loc_02036730            ; 020366A4 2100001a
	mov      r0, r4                   ; 020366A8 0400a0e1
	bl       UdpSub_02047204          ; 020366AC d44200eb
	str      r0, [sp, #0x18]          ; 020366B0 18008de5
	mov      r0, r4                   ; 020366B4 0400a0e1
	bl       UdpSub_0204720C          ; 020366B8 d34200eb
	strh     r0, [sp, #0x1c]          ; 020366BC bc01cde1
	str      r5, [sp]                 ; 020366C0 00508de5
	ldr      r0, [r6, #4]             ; 020366C4 040096e5
	; func pointer
	ldr      r2, [pc, #0x1cc]         ; 020366C8 cc219fe5
	add      r1, sp, #0x18            ; 020366CC 18108de2
	mov      r3, r5                   ; 020366D0 0530a0e1
	bl       Sub_02033DD8             ; 020366D4 bff5ffeb
	mov      r8, r0                   ; 020366D8 0080a0e1
	sub      r0, r5, #1               ; 020366DC 010045e2
	cmp      r8, r0                   ; 020366E0 000058e1
	beq      .loc_02036730            ; 020366E4 1100000a
	mov      r0, r4                   ; 020366E8 0400a0e1
	bl       UdpSub_02047204          ; 020366EC c44200eb
	mov      r7, r0                   ; 020366F0 0070a0e1
	mov      r0, r4                   ; 020366F4 0400a0e1
	bl       UdpSub_0204720C          ; 020366F8 c34200eb
	mov      r1, r0                   ; 020366FC 0010a0e1
	mov      r0, r7                   ; 02036700 0700a0e1
	add      r2, sp, #0x24            ; 02036704 24208de2
	bl       Format_02049A20          ; 02036708 c44c00eb
	str      r0, [sp]                 ; 0203670C 00008de5
	; string "[Udp Engine] Connect rejected by %s\n"
	ldr      r3, [pc, #0x188]         ; 02036710 88319fe5
	mov      r1, r5                   ; 02036714 0510a0e1
	mov      r0, #0xa                 ; 02036718 0a00a0e3
	mov      r2, #0x10                ; 0203671C 1020a0e3
	bl       Sub_02035E3C             ; 02036720 c5fdffeb
	ldr      r0, [r6, #4]             ; 02036724 040096e5
	mov      r1, r8                   ; 02036728 0810a0e1
	bl       Sub_02033D6C             ; 0203672C 8ef5ffeb
.loc_02036730:
	ldr      r0, [r6, #8]             ; 02036730 080096e5
	bl       ArrayGetCount            ; 02036734 2df5ffeb
	mov      r8, r0                   ; 02036738 0080a0e1
	cmp      r8, #0                   ; 0203673C 000058e3
	mov      r7, #0                   ; 02036740 0070a0e3
	ble      .loc_02036818            ; 02036744 330000da
	mov      sl, r7                   ; 02036748 07a0a0e1
	mvn      r5, #0                   ; 0203674C 0050e0e3
.loc_02036750:
	ldr      r0, [r6, #8]             ; 02036750 080096e5
	mov      r1, r7                   ; 02036754 0710a0e1
	bl       ArrayGetElement          ; 02036758 26f5ffeb
	mov      sb, r0                   ; 0203675C 0090a0e1
	mov      r0, r4                   ; 02036760 0400a0e1
	bl       UdpSub_02047204          ; 02036764 a64200eb
	str      r0, [sp, #0xc]           ; 02036768 0c008de5
	mov      r0, r4                   ; 0203676C 0400a0e1
	bl       UdpSub_0204720C          ; 02036770 a54200eb
	strh     r0, [sp, #0x10]          ; 02036774 b001cde1
	str      sl, [sp]                 ; 02036778 00a08de5
	ldr      r0, [sb, #0x20]          ; 0203677C 200099e5
	; func pointer
	ldr      r2, [pc, #0x114]         ; 02036780 14219fe5
	add      r1, sp, #0xc             ; 02036784 0c108de2
	mov      r3, sl                   ; 02036788 0a30a0e1
	bl       Sub_02033DD8             ; 0203678C 91f5ffeb
	str      r0, [sp, #4]             ; 02036790 04008de5
	cmp      r0, r5                   ; 02036794 050050e1
	beq      .loc_0203680C            ; 02036798 1b00000a
	ldr      r0, [sb, #0x2c]          ; 0203679C 2c0099e5
	cmp      r0, #0                   ; 020367A0 000050e3
	beq      .loc_020367F8            ; 020367A4 1300000a
	; string "[Udp Engine] Passing connect result to message h"
	ldr      r3, [pc, #0xf4]          ; 020367A8 f4309fe5
	mov      r1, sl                   ; 020367AC 0a10a0e1
	mov      r0, #0xa                 ; 020367B0 0a00a0e3
	mov      r2, #0x10                ; 020367B4 1020a0e3
	bl       Sub_02035E3C             ; 020367B8 9ffdffeb
	cmp      fp, #2                   ; 020367BC 02005be3
	mov      r0, r4                   ; 020367C0 0400a0e1
	moveq    sl, #1                   ; 020367C4 01a0a003
	bl       UdpSub_02047204          ; 020367C8 8d4200eb
	mov      r5, r0                   ; 020367CC 0050a0e1
	mov      r0, r4                   ; 020367D0 0400a0e1
	bl       UdpSub_0204720C          ; 020367D4 8c4200eb
	ldr      r1, [sb, #0x38]          ; 020367D8 381099e5
	ldr      r2, [sp, #8]             ; 020367DC 08209de5
	str      r1, [sp]                 ; 020367E0 00108de5
	mov      r1, r0                   ; 020367E4 0010a0e1
	ldr      r4, [sb, #0x2c]          ; 020367E8 2c4099e5
	mov      r0, r5                   ; 020367EC 0500a0e1
	mov      r3, sl                   ; 020367F0 0a30a0e1
	blx      r4                       ; 020367F4 34ff2fe1
.loc_020367F8:
	ldr      r0, [sb, #0x20]          ; 020367F8 200099e5
	ldr      r1, [sp, #4]             ; 020367FC 04109de5
	bl       Sub_02033D6C             ; 02036800 59f5ffeb
	add      sp, sp, #0x3c            ; 02036804 3cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02036808 f08fbde8
.loc_0203680C:
	add      r7, r7, #1               ; 0203680C 017087e2
	cmp      r7, r8                   ; 02036810 080057e1
	blt      .loc_02036750            ; 02036814 cdffffba
.loc_02036818:
	ldr      r0, [r6, #0x30]          ; 02036818 300096e5
	cmp      r0, #0                   ; 0203681C 000050e3
	addle    sp, sp, #0x3c            ; 02036820 3cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02036824 f08fbdd8
	ldr      r0, [r6, #0x10]          ; 02036828 100096e5
	cmp      r0, #0                   ; 0203682C 000050e3
	beq      .loc_02036888            ; 02036830 1400000a
	mov      r7, #0                   ; 02036834 0070a0e3
	; string "[Udp Engine] Passing connect result to app\n"
	ldr      r3, [pc, #0x68]          ; 02036838 68309fe5
	mov      r1, r7                   ; 0203683C 0710a0e1
	mov      r0, #0xa                 ; 02036840 0a00a0e3
	mov      r2, #0x10                ; 02036844 1020a0e3
	bl       Sub_02035E3C             ; 02036848 7bfdffeb
	cmp      fp, #2                   ; 0203684C 02005be3
	mov      r0, r4                   ; 02036850 0400a0e1
	moveq    r7, #1                   ; 02036854 0170a003
	bl       UdpSub_02047204          ; 02036858 694200eb
	mov      r5, r0                   ; 0203685C 0050a0e1
	mov      r0, r4                   ; 02036860 0400a0e1
	bl       UdpSub_0204720C          ; 02036864 684200eb
	ldr      r2, [r6, #0x2c]          ; 02036868 2c2096e5
	mov      r1, r0                   ; 0203686C 0010a0e1
	str      r2, [sp]                 ; 02036870 00208de5
	ldr      r4, [r6, #0x10]          ; 02036874 104096e5
	ldr      r2, [sp, #8]             ; 02036878 08209de5
	mov      r0, r5                   ; 0203687C 0500a0e1
	mov      r3, r7                   ; 02036880 0730a0e1
	blx      r4                       ; 02036884 34ff2fe1
.loc_02036888:
	ldr      r0, [r6, #0x30]          ; 02036888 300096e5
	sub      r0, r0, #1               ; 0203688C 010040e2
	str      r0, [r6, #0x30]          ; 02036890 300086e5
	add      sp, sp, #0x3c            ; 02036894 3cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02036898 f08fbde8
	; func pointer -> Sub_020363D0
	.word    0x020363D0          ; 0203689C
	; ptr to string "[Udp Engine] Connect rejected by %s\n"
	.word    0x0214C638          ; 020368A0
	; ptr to string "[Udp Engine] Passing connect result to message h"
	.word    0x0214C660          ; 020368A4
	; ptr to string "[Udp Engine] Passing connect result to app\n"
	.word    0x0214C698          ; 020368A8


UdpEngine_020368AC::
; References strings: "[Udp Engine] Received ping from %s\n" | "[Udp Engine] Passed to message handler\n" | "[Udp Engine] Passed to app\n"
; Contains a loop
; arm at 0x020368AC, 0x140 bytes, class: wifi_net
; calls: Thunk_0203638C, UdpSub_02047204, UdpSub_0204720C, Format_02049A20, Sub_02035E3C, ArrayGetCount, ArrayGetElement
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 020368AC f0432de9
	sub      sp, sp, #0x1c            ; 020368B0 1cd04de2
	mov      r6, r0                   ; 020368B4 0060a0e1
	mov      r5, r1                   ; 020368B8 0150a0e1
	bl       Thunk_0203638C           ; 020368BC b2feffeb
	mov      r4, r0                   ; 020368C0 0040a0e1
	mov      r0, r6                   ; 020368C4 0600a0e1
	bl       UdpSub_02047204          ; 020368C8 4d4200eb
	mov      r7, r0                   ; 020368CC 0070a0e1
	mov      r0, r6                   ; 020368D0 0600a0e1
	bl       UdpSub_0204720C          ; 020368D4 4c4200eb
	mov      r1, r0                   ; 020368D8 0010a0e1
	mov      r0, r7                   ; 020368DC 0700a0e1
	add      r2, sp, #4               ; 020368E0 04208de2
	bl       Format_02049A20          ; 020368E4 4d4c00eb
	mov      r8, #0                   ; 020368E8 0080a0e3
	str      r0, [sp]                 ; 020368EC 00008de5
	; string "[Udp Engine] Received ping from %s\n"
	ldr      r3, [pc, #0xe8]          ; 020368F0 e8309fe5
	mov      r0, #0xa                 ; 020368F4 0a00a0e3
	mov      r1, r8                   ; 020368F8 0810a0e1
	mov      r2, #0x10                ; 020368FC 1020a0e3
	bl       Sub_02035E3C             ; 02036900 4dfdffeb
	ldr      r0, [r4, #8]             ; 02036904 080094e5
	bl       ArrayGetCount            ; 02036908 b8f4ffeb
	mov      sb, r0                   ; 0203690C 0090a0e1
	cmp      sb, #0                   ; 02036910 000059e3
	ble      .loc_02036988            ; 02036914 1b0000da
.loc_02036918:
	ldr      r0, [r4, #8]             ; 02036918 080094e5
	mov      r1, r8                   ; 0203691C 0810a0e1
	bl       ArrayGetElement          ; 02036920 b4f4ffeb
	mov      r7, r0                   ; 02036924 0070a0e1
	ldr      r0, [r7, #0x30]          ; 02036928 300097e5
	cmp      r0, #0                   ; 0203692C 000050e3
	beq      .loc_0203697C            ; 02036930 1100000a
	; string "[Udp Engine] Passed to message handler\n"
	ldr      r3, [pc, #0xa8]          ; 02036934 a8309fe5
	mov      r0, #0xa                 ; 02036938 0a00a0e3
	mov      r1, #0                   ; 0203693C 0010a0e3
	mov      r2, #0x10                ; 02036940 1020a0e3
	bl       Sub_02035E3C             ; 02036944 3cfdffeb
	mov      r0, r6                   ; 02036948 0600a0e1
	bl       UdpSub_02047204          ; 0203694C 2c4200eb
	mov      r4, r0                   ; 02036950 0040a0e1
	mov      r0, r6                   ; 02036954 0600a0e1
	bl       UdpSub_0204720C          ; 02036958 2b4200eb
	mov      r1, r0                   ; 0203695C 0010a0e1
	mov      r0, r4                   ; 02036960 0400a0e1
	ldr      r3, [r7, #0x38]          ; 02036964 383097e5
	ldr      r4, [r7, #0x30]          ; 02036968 304097e5
	mov      r2, r5                   ; 0203696C 0520a0e1
	blx      r4                       ; 02036970 34ff2fe1
	add      sp, sp, #0x1c            ; 02036974 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02036978 f083bde8
.loc_0203697C:
	add      r8, r8, #1               ; 0203697C 018088e2
	cmp      r8, sb                   ; 02036980 090058e1
	blt      .loc_02036918            ; 02036984 e3ffffba
.loc_02036988:
	ldr      r0, [r4, #0x18]          ; 02036988 180094e5
	cmp      r0, #0                   ; 0203698C 000050e3
	addeq    sp, sp, #0x1c            ; 02036990 1cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02036994 f083bd08
	; string "[Udp Engine] Passed to app\n"
	ldr      r3, [pc, #0x48]          ; 02036998 48309fe5
	mov      r0, #0xa                 ; 0203699C 0a00a0e3
	mov      r1, #0                   ; 020369A0 0010a0e3
	mov      r2, #0x10                ; 020369A4 1020a0e3
	bl       Sub_02035E3C             ; 020369A8 23fdffeb
	mov      r0, r6                   ; 020369AC 0600a0e1
	bl       UdpSub_02047204          ; 020369B0 134200eb
	mov      r7, r0                   ; 020369B4 0070a0e1
	mov      r0, r6                   ; 020369B8 0600a0e1
	bl       UdpSub_0204720C          ; 020369BC 124200eb
	mov      r2, r5                   ; 020369C0 0520a0e1
	mov      r1, r0                   ; 020369C4 0010a0e1
	mov      r0, r7                   ; 020369C8 0700a0e1
	ldr      r3, [r4, #0x2c]          ; 020369CC 2c3094e5
	ldr      r4, [r4, #0x18]          ; 020369D0 184094e5
	blx      r4                       ; 020369D4 34ff2fe1
	add      sp, sp, #0x1c            ; 020369D8 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 020369DC f083bde8
	; ptr to string "[Udp Engine] Received ping from %s\n"
	.word    0x0214C6C4          ; 020369E0
	; ptr to string "[Udp Engine] Passed to message handler\n"
	.word    0x0214C6E8          ; 020369E4
	; ptr to string "[Udp Engine] Passed to app\n"
	.word    0x0214C710          ; 020369E8


UdpEngine_020369EC::
; References strings: "[Udp Engine] Received data from %s\n" | "[Udp Engine] Passed to message handler\n" | "[Udp Engine] Passed to app\n"
; Contains a loop
; arm at 0x020369EC, 0x198 bytes, class: wifi_net
; calls: Thunk_0203638C, UdpSub_02047204, UdpSub_0204720C, Format_02049A20, Sub_02035E3C, Sub_02033DD8, ArrayGetElement
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 020369EC f8472de9
	sub      sp, sp, #0x5c            ; 020369F0 5cd04de2
	mov      sl, r0                   ; 020369F4 00a0a0e1
	mov      sb, r1                   ; 020369F8 0190a0e1
	mov      r8, r2                   ; 020369FC 0280a0e1
	mov      r7, r3                   ; 02036A00 0370a0e1
	bl       Thunk_0203638C           ; 02036A04 60feffeb
	mov      r6, r0                   ; 02036A08 0060a0e1
	mov      r0, sl                   ; 02036A0C 0a00a0e1
	bl       UdpSub_02047204          ; 02036A10 fb4100eb
	mov      r4, r0                   ; 02036A14 0040a0e1
	mov      r0, sl                   ; 02036A18 0a00a0e1
	bl       UdpSub_0204720C          ; 02036A1C fa4100eb
	mov      r1, r0                   ; 02036A20 0010a0e1
	mov      r0, r4                   ; 02036A24 0400a0e1
	add      r2, sp, #8               ; 02036A28 08208de2
	bl       Format_02049A20          ; 02036A2C fb4b00eb
	str      r0, [sp]                 ; 02036A30 00008de5
	; string "[Udp Engine] Received data from %s\n"
	ldr      r3, [pc, #0x138]         ; 02036A34 38319fe5
	mov      r0, #0xa                 ; 02036A38 0a00a0e3
	mov      r1, #0                   ; 02036A3C 0010a0e3
	mov      r2, #0x10                ; 02036A40 1020a0e3
	bl       Sub_02035E3C             ; 02036A44 fcfcffeb
	cmp      r8, #0x10                ; 02036A48 100058e3
	blt      .loc_02036B10            ; 02036A4C 2f0000ba
	add      r4, sp, #0x30            ; 02036A50 30408de2
	mov      r3, sb                   ; 02036A54 0930a0e1
	mov      r2, #8                   ; 02036A58 0820a0e3
.loc_02036A5C:
	ldrb     r1, [r3]                 ; 02036A5C 0010d3e5
	ldrb     r0, [r3, #1]             ; 02036A60 0100d3e5
	add      r3, r3, #2               ; 02036A64 023083e2
	subs     r2, r2, #1               ; 02036A68 012052e2
	strb     r0, [r4, #1]             ; 02036A6C 0100c4e5
	strb     r1, [r4], #2             ; 02036A70 0210c4e4
	bne      .loc_02036A5C            ; 02036A74 f8ffff1a
	mov      r5, #0                   ; 02036A78 0050a0e3
	str      r5, [sp]                 ; 02036A7C 00508de5
	ldr      r0, [r6, #8]             ; 02036A80 080096e5
	; func pointer
	ldr      r2, [pc, #0xec]          ; 02036A84 ec209fe5
	add      r1, sp, #0x20            ; 02036A88 20108de2
	mov      r3, r5                   ; 02036A8C 0530a0e1
	bl       Sub_02033DD8             ; 02036A90 d0f4ffeb
	mov      r1, r0                   ; 02036A94 0010a0e1
	sub      r0, r5, #1               ; 02036A98 010045e2
	cmp      r1, r0                   ; 02036A9C 000051e1
	beq      .loc_02036B10            ; 02036AA0 1a00000a
	ldr      r0, [r6, #8]             ; 02036AA4 080096e5
	bl       ArrayGetElement          ; 02036AA8 52f4ffeb
	mov      r4, r0                   ; 02036AAC 0040a0e1
	ldr      r0, [r4, #0x28]          ; 02036AB0 280094e5
	cmp      r0, #0                   ; 02036AB4 000050e3
	beq      .loc_02036B10            ; 02036AB8 1400000a
	; string "[Udp Engine] Passed to message handler\n"
	ldr      r3, [pc, #0xb8]          ; 02036ABC b8309fe5
	mov      r1, r5                   ; 02036AC0 0510a0e1
	mov      r0, #0xa                 ; 02036AC4 0a00a0e3
	mov      r2, #0x10                ; 02036AC8 1020a0e3
	bl       Sub_02035E3C             ; 02036ACC dafcffeb
	mov      r0, sl                   ; 02036AD0 0a00a0e1
	bl       UdpSub_02047204          ; 02036AD4 ca4100eb
	mov      r5, r0                   ; 02036AD8 0050a0e1
	mov      r0, sl                   ; 02036ADC 0a00a0e1
	bl       UdpSub_0204720C          ; 02036AE0 c94100eb
	mov      r1, r0                   ; 02036AE4 0010a0e1
	str      r7, [sp]                 ; 02036AE8 00708de5
	mov      r0, r5                   ; 02036AEC 0500a0e1
	ldr      r5, [r4, #0x38]          ; 02036AF0 385094e5
	add      r2, sb, #0x10            ; 02036AF4 102089e2
	str      r5, [sp, #4]             ; 02036AF8 04508de5
	ldr      r4, [r4, #0x28]          ; 02036AFC 284094e5
	sub      r3, r8, #0x10            ; 02036B00 103048e2
	blx      r4                       ; 02036B04 34ff2fe1
	add      sp, sp, #0x5c            ; 02036B08 5cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02036B0C f887bde8
.loc_02036B10:
	ldr      r0, [r6, #0x1c]          ; 02036B10 1c0096e5
	cmp      r0, #0                   ; 02036B14 000050e3
	addeq    sp, sp, #0x5c            ; 02036B18 5cd08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02036B1C f887bd08
	; string "[Udp Engine] Passed to app\n"
	ldr      r3, [pc, #0x58]          ; 02036B20 58309fe5
	mov      r0, #0xa                 ; 02036B24 0a00a0e3
	mov      r1, #0                   ; 02036B28 0010a0e3
	mov      r2, #0x10                ; 02036B2C 1020a0e3
	bl       Sub_02035E3C             ; 02036B30 c1fcffeb
	mov      r0, sl                   ; 02036B34 0a00a0e1
	bl       UdpSub_02047204          ; 02036B38 b14100eb
	mov      r4, r0                   ; 02036B3C 0040a0e1
	mov      r0, sl                   ; 02036B40 0a00a0e1
	bl       UdpSub_0204720C          ; 02036B44 b04100eb
	str      r7, [sp]                 ; 02036B48 00708de5
	mov      r2, sb                   ; 02036B4C 0920a0e1
	mov      r3, r8                   ; 02036B50 0830a0e1
	mov      r1, r0                   ; 02036B54 0010a0e1
	mov      r0, r4                   ; 02036B58 0400a0e1
	ldr      r4, [r6, #0x2c]          ; 02036B5C 2c4096e5
	str      r4, [sp, #4]             ; 02036B60 04408de5
	ldr      r4, [r6, #0x1c]          ; 02036B64 1c4096e5
	blx      r4                       ; 02036B68 34ff2fe1
	add      sp, sp, #0x5c            ; 02036B6C 5cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02036B70 f887bde8
	; ptr to string "[Udp Engine] Received data from %s\n"
	.word    0x0214C72C          ; 02036B74
	; func pointer -> Sub_020363B8
	.word    0x020363B8          ; 02036B78
	; ptr to string "[Udp Engine] Passed to message handler\n"
	.word    0x0214C6E8          ; 02036B7C
	; ptr to string "[Udp Engine] Passed to app\n"
	.word    0x0214C710          ; 02036B80


UdpEngine_02036B84::
; References strings: "[Udp Engine] Unknown message from %s, pa"
; arm at 0x02036B84, 0x98 bytes, class: wifi_net
; calls: Thunk_0203638C, Format_02049A20, Sub_02035E3C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02036B84 f8412de9
	sub      sp, sp, #0x1c            ; 02036B88 1cd04de2
	mov      r8, r1                   ; 02036B8C 0180a0e1
	mov      r7, r2                   ; 02036B90 0270a0e1
	mov      r6, r3                   ; 02036B94 0360a0e1
	bl       Thunk_0203638C           ; 02036B98 fbfdffeb
	mov      r4, r0                   ; 02036B9C 0040a0e1
	ldr      r0, [r4, #0x28]          ; 02036BA0 280094e5
	cmp      r0, #0                   ; 02036BA4 000050e3
	beq      .loc_02036C0C            ; 02036BA8 1700000a
	add      r2, sp, #4               ; 02036BAC 04208de2
	mov      r0, r8                   ; 02036BB0 0800a0e1
	mov      r1, r7                   ; 02036BB4 0710a0e1
	bl       Format_02049A20          ; 02036BB8 984b00eb
	mov      r5, #0                   ; 02036BBC 0050a0e3
	str      r0, [sp]                 ; 02036BC0 00008de5
	; string "[Udp Engine] Unknown message from %s, passing to"
	ldr      r3, [pc, #0x4c]          ; 02036BC4 4c309fe5
	mov      r1, r5                   ; 02036BC8 0510a0e1
	mov      r0, #0xa                 ; 02036BCC 0a00a0e3
	mov      r2, #0x10                ; 02036BD0 1020a0e3
	bl       Sub_02035E3C             ; 02036BD4 98fcffeb
	ldr      r1, [r4, #0x2c]          ; 02036BD8 2c1094e5
	ldr      r3, [sp, #0x38]          ; 02036BDC 38309de5
	str      r1, [sp]                 ; 02036BE0 00108de5
	ldr      ip, [r4, #0x28]          ; 02036BE4 28c094e5
	mov      r0, r8                   ; 02036BE8 0800a0e1
	mov      r1, r7                   ; 02036BEC 0710a0e1
	mov      r2, r6                   ; 02036BF0 0620a0e1
	blx      ip                       ; 02036BF4 3cff2fe1
	cmp      r0, #0                   ; 02036BF8 000050e3
	movne    r5, #1                   ; 02036BFC 0150a013
	add      sp, sp, #0x1c            ; 02036C00 1cd08de2
	mov      r0, r5                   ; 02036C04 0500a0e1
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02036C08 f881bde8
.loc_02036C0C:
	mov      r0, #0                   ; 02036C0C 0000a0e3
	add      sp, sp, #0x1c            ; 02036C10 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02036C14 f881bde8
	; ptr to string "[Udp Engine] Unknown message from %s, passing to"
	.word    0x0214C750          ; 02036C18


UdpEngine_02036C1C::
; References strings: "[Udp Engine] Connection attempt from %s\n" | "[Udp Engine] Connection attempt auto-acc" | "[Udp Engine] Connection attempt from %s,"
; Contains a loop
; arm at 0x02036C1C, 0x1B4 bytes, class: wifi_net
; calls: Thunk_0203638C, Format_02049A20, Sub_02035E3C, Sub_02033C24, Sub_02033DD8, Thunk_02046EE4, Thunk_02046EF0, ArrayGetCount ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02036C1C f0412de9
	sub      sp, sp, #0x78            ; 02036C20 78d04de2
	mov      r7, r2                   ; 02036C24 0270a0e1
	mov      r6, r3                   ; 02036C28 0360a0e1
	mov      r8, r1                   ; 02036C2C 0180a0e1
	bl       Thunk_0203638C           ; 02036C30 d5fdffeb
	mov      r5, r0                   ; 02036C34 0050a0e1
	add      r2, sp, #0x18            ; 02036C38 18208de2
	mov      r0, r7                   ; 02036C3C 0700a0e1
	mov      r1, r6                   ; 02036C40 0610a0e1
	bl       Format_02049A20          ; 02036C44 754b00eb
	str      r0, [sp]                 ; 02036C48 00008de5
	; string "[Udp Engine] Connection attempt from %s\n"
	ldr      r3, [pc, #0x15c]         ; 02036C4C 5c319fe5
	mov      r0, #0xa                 ; 02036C50 0a00a0e3
	mov      r1, #0                   ; 02036C54 0010a0e3
	mov      r2, #0x10                ; 02036C58 1020a0e3
	bl       Sub_02035E3C             ; 02036C5C 76fcffeb
	ldr      r0, [sp, #0x98]          ; 02036C60 98009de5
	cmp      r0, #0x10                ; 02036C64 100050e3
	blt      .loc_02036D1C            ; 02036C68 2b0000ba
	ldr      r3, [sp, #0x94]          ; 02036C6C 94309de5
	add      r4, sp, #0x3c            ; 02036C70 3c408de2
	mov      r2, #8                   ; 02036C74 0820a0e3
.loc_02036C78:
	ldrb     r1, [r3]                 ; 02036C78 0010d3e5
	ldrb     r0, [r3, #1]             ; 02036C7C 0100d3e5
	add      r3, r3, #2               ; 02036C80 023083e2
	subs     r2, r2, #1               ; 02036C84 012052e2
	strb     r0, [r4, #1]             ; 02036C88 0100c4e5
	strb     r1, [r4], #2             ; 02036C8C 0210c4e4
	bne      .loc_02036C78            ; 02036C90 f8ffff1a
	str      r7, [sp, #0x30]          ; 02036C94 30708de5
	strh     r6, [sp, #0x34]          ; 02036C98 b463cde1
	str      r8, [sp, #0x38]          ; 02036C9C 38808de5
	ldr      r0, [r5, #4]             ; 02036CA0 040095e5
	add      r1, sp, #0x30            ; 02036CA4 30108de2
	bl       Sub_02033C24             ; 02036CA8 ddf3ffeb
	mov      r4, #0                   ; 02036CAC 0040a0e3
	str      r4, [sp]                 ; 02036CB0 00408de5
	ldr      r0, [r5, #8]             ; 02036CB4 080095e5
	; func pointer
	ldr      r2, [pc, #0xf4]          ; 02036CB8 f4209fe5
	add      r1, sp, #0x3c            ; 02036CBC 3c108de2
	mov      r3, r4                   ; 02036CC0 0430a0e1
	bl       Sub_02033DD8             ; 02036CC4 43f4ffeb
	sub      r1, r4, #1               ; 02036CC8 011044e2
	cmp      r0, r1                   ; 02036CCC 010050e1
	beq      .loc_02036D1C            ; 02036CD0 1100000a
	; func pointer
	ldr      r6, [pc, #0xdc]          ; 02036CD4 dc609fe5
	; func pointer
	ldr      r5, [pc, #0xdc]          ; 02036CD8 dc509fe5
	; func pointer
	ldr      r3, [pc, #0xdc]          ; 02036CDC dc309fe5
	; func pointer
	ldr      r2, [pc, #0xdc]          ; 02036CE0 dc209fe5
	ldr      r0, [sp, #0x38]          ; 02036CE4 38009de5
	add      r1, sp, #8               ; 02036CE8 08108de2
	str      r6, [sp, #0x10]          ; 02036CEC 10608de5
	str      r5, [sp, #8]             ; 02036CF0 08508de5
	str      r3, [sp, #0x14]          ; 02036CF4 14308de5
	str      r2, [sp, #0xc]           ; 02036CF8 0c208de5
	bl       Thunk_02046EE4           ; 02036CFC 784000eb
	; string "[Udp Engine] Connection attempt auto-accepted fo"
	ldr      r3, [pc, #0xc0]          ; 02036D00 c0309fe5
	mov      r1, r4                   ; 02036D04 0410a0e1
	mov      r0, #0xa                 ; 02036D08 0a00a0e3
	mov      r2, #0x10                ; 02036D0C 1020a0e3
	bl       Sub_02035E3C             ; 02036D10 49fcffeb
	add      sp, sp, #0x78            ; 02036D14 78d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02036D18 f081bde8
.loc_02036D1C:
	ldr      r0, [r5, #0x20]          ; 02036D1C 200095e5
	cmp      r0, #0                   ; 02036D20 000050e3
	beq      .loc_02036D80            ; 02036D24 1500000a
	add      r2, sp, #0x18            ; 02036D28 18208de2
	mov      r0, r7                   ; 02036D2C 0700a0e1
	mov      r1, r6                   ; 02036D30 0610a0e1
	bl       Format_02049A20          ; 02036D34 394b00eb
	str      r0, [sp]                 ; 02036D38 00008de5
	; string "[Udp Engine] Connection attempt from %s, asking "
	ldr      r3, [pc, #0x88]          ; 02036D3C 88309fe5
	mov      r0, #0xa                 ; 02036D40 0a00a0e3
	mov      r1, #0                   ; 02036D44 0010a0e3
	mov      r2, #0x10                ; 02036D48 1020a0e3
	bl       Sub_02035E3C             ; 02036D4C 3afcffeb
	ldr      r0, [sp, #0x98]          ; 02036D50 98009de5
	ldr      r2, [sp, #0x90]          ; 02036D54 90209de5
	str      r0, [sp]                 ; 02036D58 00008de5
	ldr      r0, [r5, #0x2c]          ; 02036D5C 2c0095e5
	ldr      r3, [sp, #0x94]          ; 02036D60 94309de5
	str      r0, [sp, #4]             ; 02036D64 04008de5
	ldr      r4, [r5, #0x20]          ; 02036D68 204095e5
	mov      r0, r7                   ; 02036D6C 0700a0e1
	mov      r1, r6                   ; 02036D70 0610a0e1
	blx      r4                       ; 02036D74 34ff2fe1
	add      sp, sp, #0x78            ; 02036D78 78d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02036D7C f081bde8
.loc_02036D80:
	mov      r1, #0                   ; 02036D80 0010a0e3
	mov      r0, r8                   ; 02036D84 0800a0e1
	mov      r2, r1                   ; 02036D88 0120a0e1
	bl       Thunk_02046EF0           ; 02036D8C 574000eb
	ldr      r0, [r5, #4]             ; 02036D90 040095e5
	bl       ArrayGetCount            ; 02036D94 95f3ffeb
	mov      r1, r0                   ; 02036D98 0010a0e1
	ldr      r0, [r5, #4]             ; 02036D9C 040095e5
	sub      r1, r1, #1               ; 02036DA0 011041e2
	bl       Sub_02033D14             ; 02036DA4 daf3ffeb
	add      sp, sp, #0x78            ; 02036DA8 78d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02036DAC f081bde8
	; ptr to string "[Udp Engine] Connection attempt from %s\n"
	.word    0x0214C788          ; 02036DB0
	; func pointer -> Thunk_020363A8
	.word    0x020363A8          ; 02036DB4
	; func pointer -> UdpEngine_020364A0
	.word    0x020364A0          ; 02036DB8
	; func pointer -> UdpEngine_02036630
	.word    0x02036630          ; 02036DBC
	; func pointer -> UdpEngine_020368AC
	.word    0x020368AC          ; 02036DC0
	; func pointer -> UdpEngine_020369EC
	.word    0x020369EC          ; 02036DC4
	; ptr to string "[Udp Engine] Connection attempt auto-accepted fo"
	.word    0x0214C7B4          ; 02036DC8
	; ptr to string "[Udp Engine] Connection attempt from %s, asking "
	.word    0x0214C7F8          ; 02036DCC


WifiNet_02036DD0::
; General logic (not yet identified)
; arm at 0x02036DD0, 0x10 bytes, class: wifi_net
; calls: Thunk_0203638C
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02036DD0 08402de9
	bl       Thunk_0203638C           ; 02036DD4 6cfdffeb
	ldr      r0, [r0, #0xc]           ; 02036DD8 0c0090e5
	pop      {r3, pc}                 ; 02036DDC 0880bde8


UdpEngine_02036DE0::
; References strings: "[Udp Engine] error creating gt2 socket, " | "[Udp Engine] No more memory!!!\n"
; arm at 0x02036DE0, 0x1B4 bytes, class: wifi_net
; calls: Thunk_0203638C, Format_02049A20, Sub_02046E6C, Sub_02035E3C, Sub_02033B54, Thunk_02047244, Thunk_02046ED8, UdpSub_02047214 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 02036DE0 f0432de9
	sub      sp, sp, #0x1c            ; 02036DE4 1cd04de2
	mov      r7, r1                   ; 02036DE8 0170a0e1
	mov      r8, r0                   ; 02036DEC 0080a0e1
	mov      r6, r2                   ; 02036DF0 0260a0e1
	mov      r4, r3                   ; 02036DF4 0340a0e1
	bl       Thunk_0203638C           ; 02036DF8 63fdffeb
	mov      r5, r0                   ; 02036DFC 0050a0e1
	str      r4, [r5, #0x24]          ; 02036E00 244085e5
	ldr      r0, [sp, #0x48]          ; 02036E04 48009de5
	add      sb, sp, #4               ; 02036E08 04908de2
	str      r0, [r5, #0x28]          ; 02036E0C 280085e5
	ldr      r1, [sp, #0x38]          ; 02036E10 38109de5
	cmp      r7, #0                   ; 02036E14 000057e3
	str      r1, [r5, #0x10]          ; 02036E18 101085e5
	ldr      r0, [sp, #0x3c]          ; 02036E1C 3c009de5
	ldreq    r7, [pc, #0x14c]         ; 02036E20 4c719f05
	str      r0, [r5, #0x14]          ; 02036E24 140085e5
	ldr      r1, [sp, #0x40]          ; 02036E28 40109de5
	cmp      r6, #0                   ; 02036E2C 000056e3
	str      r1, [r5, #0x18]          ; 02036E30 181085e5
	ldr      r0, [sp, #0x44]          ; 02036E34 44009de5
	mov      r4, #0                   ; 02036E38 0040a0e3
	str      r0, [r5, #0x1c]          ; 02036E3C 1c0085e5
	ldr      r3, [sp, #0x4c]          ; 02036E40 4c309de5
	ldreq    r6, [pc, #0x12c]         ; 02036E44 2c619f05
	mov      r0, r4                   ; 02036E48 0400a0e1
	mov      r1, r8                   ; 02036E4C 0810a0e1
	mov      r2, sb                   ; 02036E50 0920a0e1
	str      r3, [r5, #0x20]          ; 02036E54 203085e5
	bl       Format_02049A20          ; 02036E58 f04a00eb
	; func pointer
	ldr      r8, [pc, #0x118]         ; 02036E5C 18819fe5
	mov      r0, r5                   ; 02036E60 0500a0e1
	mov      r1, sb                   ; 02036E64 0910a0e1
	mov      r2, r6                   ; 02036E68 0620a0e1
	mov      r3, r7                   ; 02036E6C 0730a0e1
	str      r8, [sp]                 ; 02036E70 00808de5
	bl       Sub_02046E6C             ; 02036E74 fc3f00eb
	cmp      r0, #0                   ; 02036E78 000050e3
	beq      .loc_02036EA4            ; 02036E7C 0800000a
	; string "[Udp Engine] error creating gt2 socket, error co"
	ldr      r3, [pc, #0xf8]          ; 02036E80 f8309fe5
	str      r0, [sp]                 ; 02036E84 00008de5
	mov      r1, r4                   ; 02036E88 0410a0e1
	mov      r0, #0xa                 ; 02036E8C 0a00a0e3
	mov      r2, #2                   ; 02036E90 0220a0e3
	bl       Sub_02035E3C             ; 02036E94 e8fbffeb
	add      sp, sp, #0x1c            ; 02036E98 1cd08de2
	mov      r0, #3                   ; 02036E9C 0300a0e3
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02036EA0 f083bde8
.loc_02036EA4:
	mov      r6, #1                   ; 02036EA4 0160a0e3
	mov      r1, r6                   ; 02036EA8 0610a0e1
	mov      r2, r4                   ; 02036EAC 0420a0e1
	mov      r0, #0xc                 ; 02036EB0 0c00a0e3
	bl       Sub_02033B54             ; 02036EB4 26f3ffeb
	str      r0, [r5, #4]             ; 02036EB8 040085e5
	cmp      r0, #0                   ; 02036EBC 000050e3
	bne      .loc_02036EE4            ; 02036EC0 0700001a
	; string "[Udp Engine] No more memory!!!\n"
	ldr      r3, [pc, #0xb8]          ; 02036EC4 b8309fe5
	mov      r2, r6                   ; 02036EC8 0620a0e1
	mov      r0, #0xa                 ; 02036ECC 0a00a0e3
	mov      r1, #2                   ; 02036ED0 0210a0e3
	bl       Sub_02035E3C             ; 02036ED4 d8fbffeb
	add      sp, sp, #0x1c            ; 02036ED8 1cd08de2
	mov      r0, r6                   ; 02036EDC 0600a0e1
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02036EE0 f083bde8
.loc_02036EE4:
	; func pointer
	ldr      r2, [pc, #0x9c]          ; 02036EE4 9c209fe5
	mov      r1, r6                   ; 02036EE8 0610a0e1
	mov      r0, #0x3c                ; 02036EEC 3c00a0e3
	bl       Sub_02033B54             ; 02036EF0 17f3ffeb
	str      r0, [r5, #8]             ; 02036EF4 080085e5
	cmp      r0, #0                   ; 02036EF8 000050e3
	bne      .loc_02036F20            ; 02036EFC 0700001a
	; string "[Udp Engine] No more memory!!!\n"
	ldr      r3, [pc, #0x7c]          ; 02036F00 7c309fe5
	mov      r2, r6                   ; 02036F04 0620a0e1
	mov      r0, #0xa                 ; 02036F08 0a00a0e3
	mov      r1, #2                   ; 02036F0C 0210a0e3
	bl       Sub_02035E3C             ; 02036F10 c9fbffeb
	add      sp, sp, #0x1c            ; 02036F14 1cd08de2
	mov      r0, r6                   ; 02036F18 0600a0e1
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02036F1C f083bde8
.loc_02036F20:
	ldr      r0, [r5]                 ; 02036F20 000095e5
	; func pointer
	ldr      r1, [pc, #0x60]          ; 02036F24 60109fe5
	bl       Thunk_02047244           ; 02036F28 c54000eb
	ldr      r0, [r5]                 ; 02036F2C 000095e5
	; func pointer
	ldr      r1, [pc, #0x58]          ; 02036F30 58109fe5
	bl       Thunk_02046ED8           ; 02036F34 e73f00eb
	ldr      r0, [r5]                 ; 02036F38 000095e5
	bl       UdpSub_02047214          ; 02036F3C b44000eb
	str      r0, [r5, #0x34]          ; 02036F40 340085e5
	ldr      r0, [r5]                 ; 02036F44 000095e5
	bl       Thunk_0204721C           ; 02036F48 b34000eb
	strh     r0, [r5, #0x38]          ; 02036F4C b803c5e1
	ldr      r0, [sp, #0x50]          ; 02036F50 50009de5
	str      r4, [r5, #0x30]          ; 02036F54 304085e5
	str      r6, [r5, #0xc]           ; 02036F58 0c6085e5
	cmp      r0, #0                   ; 02036F5C 000050e3
	strne    r0, [r5, #0x2c]          ; 02036F60 2c008515
	streq    r4, [r5, #0x2c]          ; 02036F64 2c408505
	mov      r0, #0                   ; 02036F68 0000a0e3
	add      sp, sp, #0x1c            ; 02036F6C 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02036F70 f083bde8
	.word    0x000005DC          ; 02036F74
	.word    0x000005B4          ; 02036F78
	; func pointer -> UdpEngine_02036414
	.word    0x02036414          ; 02036F7C
	; ptr to string "[Udp Engine] error creating gt2 socket, error co"
	.word    0x0214C840          ; 02036F80
	; ptr to string "[Udp Engine] No more memory!!!\n"
	.word    0x0214C878          ; 02036F84
	; func pointer -> Thunk_02036398
	.word    0x02036398          ; 02036F88
	; func pointer -> UdpEngine_02036B84
	.word    0x02036B84          ; 02036F8C
	; func pointer -> UdpEngine_02036C1C
	.word    0x02036C1C          ; 02036F90


UdpEngine_02036F94::
; References strings: "[Udp Engine] Engine not initialized\n"
; arm at 0x02036F94, 0xBC bytes, class: wifi_net
; calls: Thunk_0203638C, Sub_02035E3C, Sub_02033DD8, ArrayGetElement, UdpSub_020471DC
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02036F94 f0412de9
	sub      sp, sp, #0x10            ; 02036F98 10d04de2
	mov      r8, r0                   ; 02036F9C 0080a0e1
	mov      r7, r1                   ; 02036FA0 0170a0e1
	mov      r6, r2                   ; 02036FA4 0260a0e1
	bl       Thunk_0203638C           ; 02036FA8 f7fcffeb
	mov      r5, r0                   ; 02036FAC 0050a0e1
	ldr      r0, [r5, #0xc]           ; 02036FB0 0c0095e5
	cmp      r0, #0                   ; 02036FB4 000050e3
	bne      .loc_02036FE4            ; 02036FB8 0900001a
	mov      r4, #3                   ; 02036FBC 0340a0e3
	; string "[Udp Engine] Engine not initialized\n"
	ldr      r3, [pc, #0x80]          ; 02036FC0 80309fe5
	mov      r1, r4                   ; 02036FC4 0410a0e1
	mov      r0, #0xa                 ; 02036FC8 0a00a0e3
	mov      r2, #0xf                 ; 02036FCC 0f20a0e3
	bl       Sub_02035E3C             ; 02036FD0 99fbffeb
	add      sp, sp, #0x10            ; 02036FD4 10d08de2
	str      r4, [r6]                 ; 02036FD8 004086e5
	mov      r0, #0xb                 ; 02036FDC 0b00a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02036FE0 f081bde8
.loc_02036FE4:
	mov      r4, #0                   ; 02036FE4 0040a0e3
	str      r8, [sp, #4]             ; 02036FE8 04808de5
	strh     r7, [sp, #8]             ; 02036FEC b870cde1
	str      r4, [sp]                 ; 02036FF0 00408de5
	ldr      r0, [r5, #4]             ; 02036FF4 040095e5
	; func pointer
	ldr      r2, [pc, #0x4c]          ; 02036FF8 4c209fe5
	add      r1, sp, #4               ; 02036FFC 04108de2
	mov      r3, r4                   ; 02037000 0430a0e1
	bl       Sub_02033DD8             ; 02037004 73f3ffeb
	mov      r1, r0                   ; 02037008 0010a0e1
	sub      r0, r4, #1               ; 0203700C 010044e2
	cmp      r1, r0                   ; 02037010 000051e1
	moveq    r1, #3                   ; 02037014 0310a003
	addeq    sp, sp, #0x10            ; 02037018 10d08d02
	moveq    r0, r4                   ; 0203701C 0400a001
	streq    r1, [r6]                 ; 02037020 00108605
	popeq    {r4, r5, r6, r7, r8, pc} ; 02037024 f081bd08
	ldr      r0, [r5, #4]             ; 02037028 040095e5
	bl       ArrayGetElement          ; 0203702C f1f2ffeb
	ldr      r0, [r0, #8]             ; 02037030 080090e5
	bl       UdpSub_020471DC          ; 02037034 684000eb
	str      r0, [r6]                 ; 02037038 000086e5
	mov      r0, r4                   ; 0203703C 0400a0e1
	add      sp, sp, #0x10            ; 02037040 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02037044 f081bde8
	; ptr to string "[Udp Engine] Engine not initialized\n"
	.word    0x0214C898          ; 02037048
	; func pointer -> Sub_020363D0
	.word    0x020363D0          ; 0203704C


UdpEngine_02037050::
; References strings: "[Udp Engine] Engine not initialized\n" | "[Udp Engine] Invalid parameter(s), check" | "[Udp Engine] Engine is already talking t"
; Contains a loop
; arm at 0x02037050, 0x288 bytes, class: wifi_net
; calls: Thunk_0203638C, Sub_02035E3C, Sub_02033DD8, ArrayGetElement, UdpSub_020471DC, Format_02049A20, Sub_02046EFC, Sub_02033C24 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02037050 f04f2de9
	sub      sp, sp, #0x84            ; 02037054 84d04de2
	mov      sl, r0                   ; 02037058 00a0a0e1
	mov      sb, r1                   ; 0203705C 0190a0e1
	mov      r8, r2                   ; 02037060 0280a0e1
	mov      r7, r3                   ; 02037064 0370a0e1
	mov      r5, #0                   ; 02037068 0050a0e3
	bl       Thunk_0203638C           ; 0203706C c6fcffeb
	mov      r6, r0                   ; 02037070 0060a0e1
	ldr      r0, [r6, #0xc]           ; 02037074 0c0096e5
	cmp      r0, #0                   ; 02037078 000050e3
	bne      .loc_020370A0            ; 0203707C 0700001a
	; string "[Udp Engine] Engine not initialized\n"
	ldr      r3, [pc, #0x22c]         ; 02037080 2c329fe5
	mov      r0, #0xa                 ; 02037084 0a00a0e3
	mov      r1, r5                   ; 02037088 0510a0e1
	mov      r2, #0xf                 ; 0203708C 0f20a0e3
	bl       Sub_02035E3C             ; 02037090 69fbffeb
	add      sp, sp, #0x84            ; 02037094 84d08de2
	mov      r0, #3                   ; 02037098 0300a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203709C f08fbde8
.loc_020370A0:
	cmp      sl, #0                   ; 020370A0 00005ae3
	cmpne    sb, #0                   ; 020370A4 00005913
	bne      .loc_020370D0            ; 020370A8 0800001a
	mov      r4, #0xa                 ; 020370AC 0a40a0e3
	; string "[Udp Engine] Invalid parameter(s), check ip, por"
	ldr      r3, [pc, #0x200]         ; 020370B0 00329fe5
	mov      r0, r4                   ; 020370B4 0400a0e1
	mov      r1, #0                   ; 020370B8 0010a0e3
	mov      r2, #0xf                 ; 020370BC 0f20a0e3
	bl       Sub_02035E3C             ; 020370C0 5dfbffeb
	add      sp, sp, #0x84            ; 020370C4 84d08de2
	mov      r0, r4                   ; 020370C8 0400a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020370CC f08fbde8
.loc_020370D0:
	str      sl, [sp, #0x60]          ; 020370D0 60a08de5
	strh     sb, [sp, #0x64]          ; 020370D4 b496cde1
	str      r5, [sp]                 ; 020370D8 00508de5
	add      fp, sp, #0x60            ; 020370DC 60b08de2
	ldr      r0, [r6, #4]             ; 020370E0 040096e5
	; func pointer
	ldr      r2, [pc, #0x1d0]         ; 020370E4 d0219fe5
	mov      r1, fp                   ; 020370E8 0b10a0e1
	mov      r3, r5                   ; 020370EC 0530a0e1
	bl       Sub_02033DD8             ; 020370F0 38f3ffeb
	mov      r1, r0                   ; 020370F4 0010a0e1
	sub      r0, r5, #1               ; 020370F8 010045e2
	cmp      r1, r0                   ; 020370FC 000051e1
	beq      .loc_020371AC            ; 02037100 2900000a
	ldr      r0, [r6, #4]             ; 02037104 040096e5
	mov      r7, r5                   ; 02037108 0570a0e1
	bl       ArrayGetElement          ; 0203710C b9f2ffeb
	mov      r4, r0                   ; 02037110 0040a0e1
	ldr      r0, [r4, #8]             ; 02037114 080094e5
	bl       UdpSub_020471DC          ; 02037118 2f4000eb
	cmp      r0, #1                   ; 0203711C 010050e3
	bne      .loc_02037144            ; 02037120 0700001a
	; string "[Udp Engine] Engine is already talking to remote"
	ldr      r3, [pc, #0x194]         ; 02037124 94319fe5
	mov      r1, r5                   ; 02037128 0510a0e1
	mov      r0, #0xa                 ; 0203712C 0a00a0e3
	mov      r2, #0xf                 ; 02037130 0f20a0e3
	bl       Sub_02035E3C             ; 02037134 40fbffeb
	add      sp, sp, #0x84            ; 02037138 84d08de2
	mov      r0, #5                   ; 0203713C 0500a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02037140 f08fbde8
.loc_02037144:
	cmp      r0, #0                   ; 02037144 000050e3
	bne      .loc_020372A8            ; 02037148 5600001a
	add      r3, sp, #0x24            ; 0203714C 24308de2
	mov      r2, #8                   ; 02037150 0820a0e3
.loc_02037154:
	ldrb     r1, [r8]                 ; 02037154 0010d8e5
	ldrb     r0, [r8, #1]             ; 02037158 0100d8e5
	add      r8, r8, #2               ; 0203715C 028088e2
	subs     r2, r2, #1               ; 02037160 012052e2
	strb     r0, [r3, #1]             ; 02037164 0100c3e5
	strb     r1, [r3], #2             ; 02037168 0210c3e4
	bne      .loc_02037154            ; 0203716C f8ffff1a
	str      r7, [sp]                 ; 02037170 00708de5
	ldr      r0, [r6, #8]             ; 02037174 080096e5
	; func pointer
	ldr      r2, [pc, #0x144]         ; 02037178 44219fe5
	add      r1, sp, #0x24            ; 0203717C 24108de2
	mov      r3, r7                   ; 02037180 0730a0e1
	bl       Sub_02033DD8             ; 02037184 13f3ffeb
	mov      r1, r0                   ; 02037188 0010a0e1
	sub      r0, r7, #1               ; 0203718C 010047e2
	cmp      r1, r0                   ; 02037190 000051e1
	beq      .loc_020372A8            ; 02037194 4300000a
	ldr      r0, [r6, #8]             ; 02037198 080096e5
	bl       ArrayGetElement          ; 0203719C 95f2ffeb
	ldr      r0, [r0, #0x20]          ; 020371A0 200090e5
	mov      r1, r4                   ; 020371A4 0410a0e1
	b        .loc_020372A4            ; 020371A8 3d0000ea
.loc_020371AC:
	add      r4, sp, #0x6c            ; 020371AC 6c408de2
	mov      r1, sb                   ; 020371B0 0910a0e1
	mov      r0, sl                   ; 020371B4 0a00a0e1
	mov      r2, r4                   ; 020371B8 0420a0e1
	mov      sb, r5                   ; 020371BC 0590a0e1
	bl       Format_02049A20          ; 020371C0 164a00eb
	; func pointer
	ldr      r0, [pc, #0xfc]          ; 020371C4 fc009fe5
	; func pointer
	ldr      r2, [pc, #0xfc]          ; 020371C8 fc209fe5
	; func pointer
	ldr      r1, [pc, #0xfc]          ; 020371CC fc109fe5
	str      r0, [sp, #0x1c]          ; 020371D0 1c008de5
	; func pointer
	ldr      r0, [pc, #0xf8]          ; 020371D4 f8009fe5
	str      r2, [sp, #0x14]          ; 020371D8 14208de5
	str      r1, [sp, #0x20]          ; 020371DC 20108de5
	str      r0, [sp, #0x18]          ; 020371E0 18008de5
	mov      r0, #0x10                ; 020371E4 1000a0e3
	str      r0, [sp]                 ; 020371E8 00008de5
	add      r0, sp, #0x14            ; 020371EC 14008de2
	str      r7, [sp, #4]             ; 020371F0 04708de5
	str      r0, [sp, #8]             ; 020371F4 08008de5
	str      r5, [sp, #0xc]           ; 020371F8 0c508de5
	ldr      r0, [r6]                 ; 020371FC 000096e5
	add      r1, sp, #0x68            ; 02037200 68108de2
	mov      r2, r4                   ; 02037204 0420a0e1
	mov      r3, r8                   ; 02037208 0830a0e1
	bl       Sub_02046EFC             ; 0203720C 3a3f00eb
	ldr      r0, [r6, #4]             ; 02037210 040096e5
	mov      r1, fp                   ; 02037214 0b10a0e1
	bl       Sub_02033C24             ; 02037218 81f2ffeb
	add      r3, sp, #0x24            ; 0203721C 24308de2
	mov      r2, #8                   ; 02037220 0820a0e3
.loc_02037224:
	ldrb     r1, [r8]                 ; 02037224 0010d8e5
	ldrb     r0, [r8, #1]             ; 02037228 0100d8e5
	add      r8, r8, #2               ; 0203722C 028088e2
	subs     r2, r2, #1               ; 02037230 012052e2
	strb     r0, [r3, #1]             ; 02037234 0100c3e5
	strb     r1, [r3], #2             ; 02037238 0210c3e4
	bne      .loc_02037224            ; 0203723C f8ffff1a
	str      sb, [sp]                 ; 02037240 00908de5
	ldr      r0, [r6, #8]             ; 02037244 080096e5
	; func pointer
	ldr      r2, [pc, #0x74]          ; 02037248 74209fe5
	add      r1, sp, #0x24            ; 0203724C 24108de2
	mov      r3, sb                   ; 02037250 0930a0e1
	bl       Sub_02033DD8             ; 02037254 dff2ffeb
	mov      r4, r0                   ; 02037258 0040a0e1
	sub      r0, sb, #1               ; 0203725C 010049e2
	cmp      r4, r0                   ; 02037260 000054e1
	ldreq    r0, [r6, #0x30]          ; 02037264 30009605
	addeq    r0, r0, #1               ; 02037268 01008002
	streq    r0, [r6, #0x30]          ; 0203726C 30008605
	beq      .loc_020372A8            ; 02037270 0c00000a
	ldr      r0, [r6, #4]             ; 02037274 040096e5
	bl       ArrayGetCount            ; 02037278 5cf2ffeb
	mov      r1, r0                   ; 0203727C 0010a0e1
	ldr      r0, [r6, #4]             ; 02037280 040096e5
	sub      r1, r1, #1               ; 02037284 011041e2
	bl       ArrayGetElement          ; 02037288 5af2ffeb
	str      r0, [sp, #0x10]          ; 0203728C 10008de5
	ldr      r0, [r6, #8]             ; 02037290 080096e5
	mov      r1, r4                   ; 02037294 0410a0e1
	bl       ArrayGetElement          ; 02037298 56f2ffeb
	ldr      r0, [r0, #0x20]          ; 0203729C 200090e5
	add      r1, sp, #0x10            ; 020372A0 10108de2
.loc_020372A4:
	bl       Sub_02033C24             ; 020372A4 5ef2ffeb
.loc_020372A8:
	mov      r0, #0                   ; 020372A8 0000a0e3
	add      sp, sp, #0x84            ; 020372AC 84d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020372B0 f08fbde8
	; ptr to string "[Udp Engine] Engine not initialized\n"
	.word    0x0214C898          ; 020372B4
	; ptr to string "[Udp Engine] Invalid parameter(s), check ip, por"
	.word    0x0214C8C0          ; 020372B8
	; func pointer -> Sub_020363D0
	.word    0x020363D0          ; 020372BC
	; ptr to string "[Udp Engine] Engine is already talking to remote"
	.word    0x0214C8F4          ; 020372C0
	; func pointer -> Thunk_020363A8
	.word    0x020363A8          ; 020372C4
	; func pointer -> UdpEngine_020364A0
	.word    0x020364A0          ; 020372C8
	; func pointer -> UdpEngine_02036630
	.word    0x02036630          ; 020372CC
	; func pointer -> UdpEngine_020368AC
	.word    0x020368AC          ; 020372D0
	; func pointer -> UdpEngine_020369EC
	.word    0x020369EC          ; 020372D4


UdpEngine_020372D8::
; References strings: "[Udp Engine] Engine not initialized\n" | "[Udp Engine] address not found for sendi" | "[Udp Engine] Message Size too large, dro"
; Contains a loop
; arm at 0x020372D8, 0x198 bytes, class: wifi_net
; calls: Thunk_0203638C, Sub_02035E3C, Sub_02033DD8, Format_02049A20, ArrayGetElement, UdpSub_02047224, Sub_02035FB4, Memcpy_0201C5C0 ...
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020372D8 f0472de9
	sub      sp, sp, #0x28            ; 020372DC 28d04de2
	mov      sl, r0                   ; 020372E0 00a0a0e1
	mov      sb, r1                   ; 020372E4 0190a0e1
	mov      r8, r2                   ; 020372E8 0280a0e1
	mov      r7, r3                   ; 020372EC 0370a0e1
	bl       Thunk_0203638C           ; 020372F0 25fcffeb
	mov      r5, r0                   ; 020372F4 0050a0e1
	ldr      r0, [r5, #0xc]           ; 020372F8 0c0095e5
	cmp      r0, #0                   ; 020372FC 000050e3
	bne      .loc_02037324            ; 02037300 0700001a
	; string "[Udp Engine] Engine not initialized\n"
	ldr      r3, [pc, #0x154]         ; 02037304 54319fe5
	mov      r0, #0xa                 ; 02037308 0a00a0e3
	mov      r1, #0                   ; 0203730C 0010a0e3
	mov      r2, #0xf                 ; 02037310 0f20a0e3
	bl       Sub_02035E3C             ; 02037314 c8faffeb
	add      sp, sp, #0x28            ; 02037318 28d08de2
	mov      r0, #3                   ; 0203731C 0300a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02037320 f087bde8
.loc_02037324:
	ldrsb    r0, [r8]                 ; 02037324 d000d8e1
	mov      r4, #0                   ; 02037328 0040a0e3
	; func pointer
	ldr      r2, [pc, #0x130]         ; 0203732C 30219fe5
	cmp      r0, #0                   ; 02037330 000050e3
	ldrne    r0, [sp, #0x48]          ; 02037334 48009d15
	str      sl, [sp, #0x1c]          ; 02037338 1ca08de5
	strh     sb, [sp, #0x20]          ; 0203733C b092cde1
	addne    r6, r0, #0x10            ; 02037340 10608012
	str      r4, [sp]                 ; 02037344 00408de5
	ldr      r0, [r5, #4]             ; 02037348 040095e5
	add      r1, sp, #0x1c            ; 0203734C 1c108de2
	mov      r3, r4                   ; 02037350 0430a0e1
	ldreq    r6, [sp, #0x48]          ; 02037354 48609d05
	bl       Sub_02033DD8             ; 02037358 9ef2ffeb
	mov      r1, r0                   ; 0203735C 0010a0e1
	sub      r0, r4, #1               ; 02037360 010044e2
	cmp      r1, r0                   ; 02037364 000051e1
	bne      .loc_020373A4            ; 02037368 0d00001a
	add      r5, sp, #4               ; 0203736C 04508de2
	mov      r0, sl                   ; 02037370 0a00a0e1
	mov      r1, sb                   ; 02037374 0910a0e1
	mov      r2, r5                   ; 02037378 0520a0e1
	bl       Format_02049A20          ; 0203737C a74900eb
	; string "[Udp Engine] address not found for sending messa"
	ldr      r3, [pc, #0xe0]          ; 02037380 e0309fe5
	mov      r1, r4                   ; 02037384 0410a0e1
	mov      r0, #0xa                 ; 02037388 0a00a0e3
	mov      r2, #2                   ; 0203738C 0220a0e3
	str      r5, [sp]                 ; 02037390 00508de5
	bl       Sub_02035E3C             ; 02037394 a8faffeb
	add      sp, sp, #0x28            ; 02037398 28d08de2
	mov      r0, #4                   ; 0203739C 0400a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020373A0 f087bde8
.loc_020373A4:
	ldr      r0, [r5, #4]             ; 020373A4 040095e5
	bl       ArrayGetElement          ; 020373A8 12f2ffeb
	mov      r5, r0                   ; 020373AC 0050a0e1
	ldr      r0, [r5, #8]             ; 020373B0 080095e5
	bl       UdpSub_02047224          ; 020373B4 9a3f00eb
	cmp      r6, r0                   ; 020373B8 000056e1
	ble      .loc_020373EC            ; 020373BC 0a0000da
	ldr      r0, [sp, #0x4c]          ; 020373C0 4c009de5
	cmp      r0, #0                   ; 020373C4 000050e3
	beq      .loc_020373EC            ; 020373C8 0700000a
	; string "[Udp Engine] Message Size too large, dropping me"
	ldr      r3, [pc, #0x98]          ; 020373CC 98309fe5
	mov      r1, r4                   ; 020373D0 0410a0e1
	mov      r0, #0xa                 ; 020373D4 0a00a0e3
	mov      r2, #2                   ; 020373D8 0220a0e3
	bl       Sub_02035E3C             ; 020373DC 96faffeb
	add      sp, sp, #0x28            ; 020373E0 28d08de2
	mov      r0, #0xc                 ; 020373E4 0c00a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020373E8 f087bde8
.loc_020373EC:
	mov      r0, r6                   ; 020373EC 0600a0e1
	bl       Sub_02035FB4             ; 020373F0 effaffeb
	mov      r4, r0                   ; 020373F4 0040a0e1
	mov      r3, r4                   ; 020373F8 0430a0e1
	mov      r2, #8                   ; 020373FC 0820a0e3
.loc_02037400:
	ldrb     r1, [r8]                 ; 02037400 0010d8e5
	ldrb     r0, [r8, #1]             ; 02037404 0100d8e5
	add      r8, r8, #2               ; 02037408 028088e2
	subs     r2, r2, #1               ; 0203740C 012052e2
	strb     r0, [r3, #1]             ; 02037410 0100c3e5
	strb     r1, [r3], #2             ; 02037414 0210c3e4
	bne      .loc_02037400            ; 02037418 f8ffff1a
	ldr      r2, [sp, #0x48]          ; 0203741C 48209de5
	mov      r1, r7                   ; 02037420 0710a0e1
	add      r0, r4, #0x10            ; 02037424 100084e2
	bl       Memcpy_0201C5C0          ; 02037428 6494ffeb
	ldr      r0, [r5, #8]             ; 0203742C 080095e5
	ldr      r3, [sp, #0x4c]          ; 02037430 4c309de5
	mov      r1, r4                   ; 02037434 0410a0e1
	mov      r2, r6                   ; 02037438 0620a0e1
	bl       Sub_02047078             ; 0203743C 0d3f00eb
	mov      r5, r0                   ; 02037440 0050a0e1
	mov      r0, r4                   ; 02037444 0400a0e1
	bl       Sub_02035FE4             ; 02037448 e5faffeb
	mov      r0, #8                   ; 0203744C 0800a0e3
	cmp      r5, #0                   ; 02037450 000055e3
	moveq    r0, #0                   ; 02037454 0000a003
	add      sp, sp, #0x28            ; 02037458 28d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0203745C f087bde8
	; ptr to string "[Udp Engine] Engine not initialized\n"
	.word    0x0214C898          ; 02037460
	; func pointer -> Sub_020363D0
	.word    0x020363D0          ; 02037464
	; ptr to string "[Udp Engine] address not found for sending messa"
	.word    0x0214C930          ; 02037468
	; ptr to string "[Udp Engine] Message Size too large, dropping me"
	.word    0x0214C964          ; 0203746C


UdpEngine_02037470::
; References strings: "[Udp Engine] Engine not initialized\n"
; arm at 0x02037470, 0x44 bytes, class: wifi_net
; calls: Thunk_0203638C, Sub_02035E3C, Timer_02046EA8
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02037470 08402de9
	bl       Thunk_0203638C           ; 02037474 c4fbffeb
	ldr      r1, [r0, #0xc]           ; 02037478 0c1090e5
	cmp      r1, #0                   ; 0203747C 000051e3
	bne      .loc_020374A0            ; 02037480 0600001a
	; string "[Udp Engine] Engine not initialized\n"
	ldr      r3, [pc, #0x24]          ; 02037484 24309fe5
	mov      r0, #0xa                 ; 02037488 0a00a0e3
	mov      r1, #0                   ; 0203748C 0010a0e3
	mov      r2, #0xf                 ; 02037490 0f20a0e3
	bl       Sub_02035E3C             ; 02037494 68faffeb
	mov      r0, #3                   ; 02037498 0300a0e3
	pop      {r3, pc}                 ; 0203749C 0880bde8
.loc_020374A0:
	ldr      r0, [r0]                 ; 020374A0 000090e5
	bl       Timer_02046EA8           ; 020374A4 7f3e00eb
	mov      r0, #0                   ; 020374A8 0000a0e3
	pop      {r3, pc}                 ; 020374AC 0880bde8
	; ptr to string "[Udp Engine] Engine not initialized\n"
	.word    0x0214C898          ; 020374B0


UdpEngine_020374B4::
; References strings: "[Udp Engine] Engine not initialized\n"
; arm at 0x020374B4, 0x5C bytes, class: wifi_net
; calls: Thunk_0203638C, Sub_02035E3C, Sub_02046E90, Sub_02033BA8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020374B4 10402de9
	bl       Thunk_0203638C           ; 020374B8 b3fbffeb
	mov      r4, r0                   ; 020374BC 0040a0e1
	ldr      r0, [r4, #0xc]           ; 020374C0 0c0094e5
	cmp      r0, #0                   ; 020374C4 000050e3
	bne      .loc_020374E8            ; 020374C8 0600001a
	; string "[Udp Engine] Engine not initialized\n"
	ldr      r3, [pc, #0x38]          ; 020374CC 38309fe5
	mov      r0, #0xa                 ; 020374D0 0a00a0e3
	mov      r1, #0                   ; 020374D4 0010a0e3
	mov      r2, #0xf                 ; 020374D8 0f20a0e3
	bl       Sub_02035E3C             ; 020374DC 56faffeb
	mov      r0, #3                   ; 020374E0 0300a0e3
	pop      {r4, pc}                 ; 020374E4 1080bde8
.loc_020374E8:
	ldr      r0, [r4]                 ; 020374E8 000094e5
	bl       Sub_02046E90             ; 020374EC 673e00eb
	ldr      r0, [r4, #8]             ; 020374F0 080094e5
	bl       Sub_02033BA8             ; 020374F4 abf1ffeb
	ldr      r0, [r4, #4]             ; 020374F8 040094e5
	bl       Sub_02033BA8             ; 020374FC a9f1ffeb
	mov      r0, #0                   ; 02037500 0000a0e3
	str      r0, [r4, #0xc]           ; 02037504 0c0084e5
	pop      {r4, pc}                 ; 02037508 1080bde8
	; ptr to string "[Udp Engine] Engine not initialized\n"
	.word    0x0214C898          ; 0203750C


UdpEngine_02037510::
; References strings: "[Udp Engine] Engine not initialized\n"
; arm at 0x02037510, 0x3C bytes, class: wifi_net
; calls: Thunk_0203638C, Sub_02035E3C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02037510 10402de9
	bl       Thunk_0203638C           ; 02037514 9cfbffeb
	ldr      r1, [r0, #0xc]           ; 02037518 0c1090e5
	cmp      r1, #0                   ; 0203751C 000051e3
	ldrhne   r0, [r0, #0x38]          ; 02037520 b803d011
	popne    {r4, pc}                 ; 02037524 1080bd18
	mov      r4, #0                   ; 02037528 0040a0e3
	; string "[Udp Engine] Engine not initialized\n"
	ldr      r3, [pc, #0x14]          ; 0203752C 14309fe5
	mov      r1, r4                   ; 02037530 0410a0e1
	mov      r0, #0xa                 ; 02037534 0a00a0e3
	mov      r2, #1                   ; 02037538 0120a0e3
	bl       Sub_02035E3C             ; 0203753C 3efaffeb
	mov      r0, r4                   ; 02037540 0400a0e1
	pop      {r4, pc}                 ; 02037544 1080bde8
	; ptr to string "[Udp Engine] Engine not initialized\n"
	.word    0x0214C898          ; 02037548


UdpEngine_0203754C::
; References strings: "[Udp Engine] Engine not initialized\n" | "[Udp Engine] Invalid init message\n" | "[Udp Engine] Invalid header\n"
; Contains a loop
; arm at 0x0203754C, 0x188 bytes, class: wifi_net
; calls: Thunk_0203638C, Sub_02035E3C, Sub_02033B54, Sub_02033C24
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0203754C f8412de9
	sub      sp, sp, #0x3c            ; 02037550 3cd04de2
	mov      r8, r0                   ; 02037554 0080a0e1
	mov      r7, r1                   ; 02037558 0170a0e1
	mov      r6, r2                   ; 0203755C 0260a0e1
	mov      r5, r3                   ; 02037560 0350a0e1
	bl       Thunk_0203638C           ; 02037564 88fbffeb
	mov      r4, r0                   ; 02037568 0040a0e1
	ldr      r0, [r4, #0xc]           ; 0203756C 0c0094e5
	cmp      r0, #0                   ; 02037570 000050e3
	bne      .loc_02037598            ; 02037574 0700001a
	; string "[Udp Engine] Engine not initialized\n"
	ldr      r3, [pc, #0x144]         ; 02037578 44319fe5
	mov      r0, #0xa                 ; 0203757C 0a00a0e3
	mov      r1, #0                   ; 02037580 0010a0e3
	mov      r2, #0xf                 ; 02037584 0f20a0e3
	bl       Sub_02035E3C             ; 02037588 2bfaffeb
	add      sp, sp, #0x3c            ; 0203758C 3cd08de2
	mov      r0, #3                   ; 02037590 0300a0e3
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02037594 f881bde8
.loc_02037598:
	ldrsb    r0, [r8]                 ; 02037598 d000d8e1
	cmp      r0, #0                   ; 0203759C 000050e3
	bne      .loc_020375C8            ; 020375A0 0800001a
	mov      r4, #0xa                 ; 020375A4 0a40a0e3
	; string "[Udp Engine] Invalid init message\n"
	ldr      r3, [pc, #0x118]         ; 020375A8 18319fe5
	mov      r0, r4                   ; 020375AC 0400a0e1
	mov      r1, #0                   ; 020375B0 0010a0e3
	mov      r2, #0xf                 ; 020375B4 0f20a0e3
	bl       Sub_02035E3C             ; 020375B8 1ffaffeb
	add      sp, sp, #0x3c            ; 020375BC 3cd08de2
	mov      r0, r4                   ; 020375C0 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020375C4 f881bde8
.loc_020375C8:
	ldrsb    r0, [r7]                 ; 020375C8 d000d7e1
	cmp      r0, #0                   ; 020375CC 000050e3
	bne      .loc_020375F8            ; 020375D0 0800001a
	mov      r4, #0xa                 ; 020375D4 0a40a0e3
	; string "[Udp Engine] Invalid header\n"
	ldr      r3, [pc, #0xec]          ; 020375D8 ec309fe5
	mov      r0, r4                   ; 020375DC 0400a0e1
	mov      r1, #0                   ; 020375E0 0010a0e3
	mov      r2, #0xf                 ; 020375E4 0f20a0e3
	bl       Sub_02035E3C             ; 020375E8 13faffeb
	add      sp, sp, #0x3c            ; 020375EC 3cd08de2
	mov      r0, r4                   ; 020375F0 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020375F4 f881bde8
.loc_020375F8:
	ldr      r2, [sp, #0x58]          ; 020375F8 58209de5
	ldr      r1, [sp, #0x5c]          ; 020375FC 5c109de5
	ldr      r0, [sp, #0x60]          ; 02037600 60009de5
	str      r2, [sp, #0x24]          ; 02037604 24208de5
	add      r3, sp, #0               ; 02037608 00308de2
	str      r5, [sp, #0x2c]          ; 0203760C 2c508de5
	str      r1, [sp, #0x30]          ; 02037610 30108de5
	str      r0, [sp, #0x28]          ; 02037614 28008de5
	str      r6, [sp, #0x34]          ; 02037618 34608de5
	mov      r2, #8                   ; 0203761C 0820a0e3
.loc_02037620:
	ldrb     r1, [r8]                 ; 02037620 0010d8e5
	ldrb     r0, [r8, #1]             ; 02037624 0100d8e5
	add      r8, r8, #2               ; 02037628 028088e2
	subs     r2, r2, #1               ; 0203762C 012052e2
	strb     r0, [r3, #1]             ; 02037630 0100c3e5
	strb     r1, [r3], #2             ; 02037634 0210c3e4
	bne      .loc_02037620            ; 02037638 f8ffff1a
	add      r3, sp, #0x10            ; 0203763C 10308de2
	mov      r2, #8                   ; 02037640 0820a0e3
.loc_02037644:
	ldrb     r1, [r7]                 ; 02037644 0010d7e5
	ldrb     r0, [r7, #1]             ; 02037648 0100d7e5
	add      r7, r7, #2               ; 0203764C 027087e2
	subs     r2, r2, #1               ; 02037650 012052e2
	strb     r0, [r3, #1]             ; 02037654 0100c3e5
	strb     r1, [r3], #2             ; 02037658 0210c3e4
	bne      .loc_02037644            ; 0203765C f8ffff1a
	mov      r6, #1                   ; 02037660 0160a0e3
	mov      r5, #0                   ; 02037664 0050a0e3
	mov      r1, r6                   ; 02037668 0610a0e1
	mov      r2, r5                   ; 0203766C 0520a0e1
	mov      r0, #4                   ; 02037670 0400a0e3
	bl       Sub_02033B54             ; 02037674 36f1ffeb
	str      r0, [sp, #0x20]          ; 02037678 20008de5
	cmp      r0, #0                   ; 0203767C 000050e3
	bne      .loc_020376A4            ; 02037680 0700001a
	; string "[Udp Engine] No more memory!!!\n"
	ldr      r3, [pc, #0x44]          ; 02037684 44309fe5
	mov      r2, r6                   ; 02037688 0620a0e1
	mov      r0, #0xa                 ; 0203768C 0a00a0e3
	mov      r1, #2                   ; 02037690 0210a0e3
	bl       Sub_02035E3C             ; 02037694 e8f9ffeb
	add      sp, sp, #0x3c            ; 02037698 3cd08de2
	mov      r0, r6                   ; 0203769C 0600a0e1
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020376A0 f881bde8
.loc_020376A4:
	ldr      r0, [sp, #0x64]          ; 020376A4 64009de5
	add      r1, sp, #0               ; 020376A8 00108de2
	str      r0, [sp, #0x38]          ; 020376AC 38008de5
	ldr      r0, [r4, #8]             ; 020376B0 080094e5
	bl       Sub_02033C24             ; 020376B4 5af1ffeb
	mov      r0, r5                   ; 020376B8 0500a0e1
	add      sp, sp, #0x3c            ; 020376BC 3cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020376C0 f881bde8
	; ptr to string "[Udp Engine] Engine not initialized\n"
	.word    0x0214C898          ; 020376C4
	; ptr to string "[Udp Engine] Invalid init message\n"
	.word    0x0214C99C          ; 020376C8
	; ptr to string "[Udp Engine] Invalid header\n"
	.word    0x0214C9C0          ; 020376CC
	; ptr to string "[Udp Engine] No more memory!!!\n"
	.word    0x0214C878          ; 020376D0


UdpEngine_020376D4::
; References strings: "[Udp Engine] Engine not initialized\n" | "[Udp Engine] invalid or empty header\n"
; Contains a loop
; arm at 0x020376D4, 0xE4 bytes, class: wifi_net
; calls: Thunk_0203638C, Sub_02035E3C, Sub_02033DD8, Sub_02033D6C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020376D4 38402de9
	sub      sp, sp, #0x40            ; 020376D8 40d04de2
	mov      r5, r0                   ; 020376DC 0050a0e1
	bl       Thunk_0203638C           ; 020376E0 29fbffeb
	mov      r4, r0                   ; 020376E4 0040a0e1
	ldr      r0, [r4, #0xc]           ; 020376E8 0c0094e5
	cmp      r0, #0                   ; 020376EC 000050e3
	bne      .loc_02037714            ; 020376F0 0700001a
	; string "[Udp Engine] Engine not initialized\n"
	ldr      r3, [pc, #0xb0]          ; 020376F4 b0309fe5
	mov      r0, #0xa                 ; 020376F8 0a00a0e3
	mov      r1, #0                   ; 020376FC 0010a0e3
	mov      r2, #0xf                 ; 02037700 0f20a0e3
	bl       Sub_02035E3C             ; 02037704 ccf9ffeb
	add      sp, sp, #0x40            ; 02037708 40d08de2
	mov      r0, #3                   ; 0203770C 0300a0e3
	pop      {r3, r4, r5, pc}         ; 02037710 3880bde8
.loc_02037714:
	cmp      r5, #0                   ; 02037714 000055e3
	ldrsbne  r0, [r5]                 ; 02037718 d000d511
	cmpne    r0, #0                   ; 0203771C 00005013
	bne      .loc_02037748            ; 02037720 0800001a
	mov      r4, #0xa                 ; 02037724 0a40a0e3
	; string "[Udp Engine] invalid or empty header\n"
	ldr      r3, [pc, #0x80]          ; 02037728 80309fe5
	mov      r0, r4                   ; 0203772C 0400a0e1
	mov      r1, #0                   ; 02037730 0010a0e3
	mov      r2, #0xf                 ; 02037734 0f20a0e3
	bl       Sub_02035E3C             ; 02037738 bff9ffeb
	add      sp, sp, #0x40            ; 0203773C 40d08de2
	mov      r0, r4                   ; 02037740 0400a0e1
	pop      {r3, r4, r5, pc}         ; 02037744 3880bde8
.loc_02037748:
	add      r3, sp, #0x14            ; 02037748 14308de2
	mov      r2, #8                   ; 0203774C 0820a0e3
.loc_02037750:
	ldrb     r1, [r5]                 ; 02037750 0010d5e5
	ldrb     r0, [r5, #1]             ; 02037754 0100d5e5
	add      r5, r5, #2               ; 02037758 025085e2
	subs     r2, r2, #1               ; 0203775C 012052e2
	strb     r0, [r3, #1]             ; 02037760 0100c3e5
	strb     r1, [r3], #2             ; 02037764 0210c3e4
	bne      .loc_02037750            ; 02037768 f8ffff1a
	mov      r5, #0                   ; 0203776C 0050a0e3
	str      r5, [sp]                 ; 02037770 00508de5
	ldr      r0, [r4, #8]             ; 02037774 080094e5
	; func pointer
	ldr      r2, [pc, #0x34]          ; 02037778 34209fe5
	add      r1, sp, #4               ; 0203777C 04108de2
	mov      r3, r5                   ; 02037780 0530a0e1
	bl       Sub_02033DD8             ; 02037784 93f1ffeb
	mov      r1, r0                   ; 02037788 0010a0e1
	sub      r0, r5, #1               ; 0203778C 010045e2
	cmp      r1, r0                   ; 02037790 000051e1
	beq      .loc_020377A0            ; 02037794 0100000a
	ldr      r0, [r4, #8]             ; 02037798 080094e5
	bl       Sub_02033D6C             ; 0203779C 72f1ffeb
.loc_020377A0:
	mov      r0, #0                   ; 020377A0 0000a0e3
	add      sp, sp, #0x40            ; 020377A4 40d08de2
	pop      {r3, r4, r5, pc}         ; 020377A8 3880bde8
	; ptr to string "[Udp Engine] Engine not initialized\n"
	.word    0x0214C898          ; 020377AC
	; ptr to string "[Udp Engine] invalid or empty header\n"
	.word    0x0214C9E0          ; 020377B0
	; func pointer -> Sub_020363B8
	.word    0x020363B8          ; 020377B4


UdpEngine_020377B8::
; References strings: "[Udp Engine] Engine not initialized\n"
; arm at 0x020377B8, 0x4C bytes, class: wifi_net
; calls: Thunk_0203638C, Sub_02035E3C, ArrayGetCount
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020377B8 08402de9
	bl       Thunk_0203638C           ; 020377BC f2faffeb
	ldr      r1, [r0, #0xc]           ; 020377C0 0c1090e5
	cmp      r1, #0                   ; 020377C4 000051e3
	bne      .loc_020377E8            ; 020377C8 0600001a
	; string "[Udp Engine] Engine not initialized\n"
	ldr      r3, [pc, #0x2c]          ; 020377CC 2c309fe5
	mov      r0, #0xa                 ; 020377D0 0a00a0e3
	mov      r1, #0                   ; 020377D4 0010a0e3
	mov      r2, #0xf                 ; 020377D8 0f20a0e3
	bl       Sub_02035E3C             ; 020377DC 96f9ffeb
	mov      r0, #1                   ; 020377E0 0100a0e3
	pop      {r3, pc}                 ; 020377E4 0880bde8
.loc_020377E8:
	ldr      r0, [r0, #8]             ; 020377E8 080090e5
	bl       ArrayGetCount            ; 020377EC fff0ffeb
	cmp      r0, #0                   ; 020377F0 000050e3
	moveq    r0, #1                   ; 020377F4 0100a003
	movne    r0, #0                   ; 020377F8 0000a013
	pop      {r3, pc}                 ; 020377FC 0880bde8
	; ptr to string "[Udp Engine] Engine not initialized\n"
	.word    0x0214C898          ; 02037800


UdpEngine_02037804::
; References strings: "[Udp Engine] Engine not initialized\n"
; arm at 0x02037804, 0x78 bytes, class: wifi_net
; calls: Thunk_0203638C, Sub_02035E3C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02037804 08402de9
	bl       Thunk_0203638C           ; 02037808 dffaffeb
	ldr      r1, [r0, #0xc]           ; 0203780C 0c1090e5
	cmp      r1, #0                   ; 02037810 000051e3
	bne      .loc_02037834            ; 02037814 0600001a
	; string "[Udp Engine] Engine not initialized\n"
	ldr      r3, [pc, #0x58]          ; 02037818 58309fe5
	mov      r0, #0xa                 ; 0203781C 0a00a0e3
	mov      r1, #0                   ; 02037820 0010a0e3
	mov      r2, #0xf                 ; 02037824 0f20a0e3
	bl       Sub_02035E3C             ; 02037828 83f9ffeb
	mov      r0, #1                   ; 0203782C 0100a0e3
	pop      {r3, pc}                 ; 02037830 0880bde8
.loc_02037834:
	ldr      r1, [r0, #0x14]          ; 02037834 141090e5
	cmp      r1, #0                   ; 02037838 000051e3
	ldreq    r1, [r0, #0x20]          ; 0203783C 20109005
	cmpeq    r1, #0                   ; 02037840 00005103
	ldreq    r1, [r0, #0x10]          ; 02037844 10109005
	cmpeq    r1, #0                   ; 02037848 00005103
	ldreq    r1, [r0, #0x24]          ; 0203784C 24109005
	cmpeq    r1, #0                   ; 02037850 00005103
	ldreq    r1, [r0, #0x18]          ; 02037854 18109005
	cmpeq    r1, #0                   ; 02037858 00005103
	ldreq    r1, [r0, #0x1c]          ; 0203785C 1c109005
	cmpeq    r1, #0                   ; 02037860 00005103
	ldreq    r0, [r0, #0x28]          ; 02037864 28009005
	cmpeq    r0, #0                   ; 02037868 00005003
	movne    r0, #0                   ; 0203786C 0000a013
	moveq    r0, #1                   ; 02037870 0100a003
	pop      {r3, pc}                 ; 02037874 0880bde8
	; ptr to string "[Udp Engine] Engine not initialized\n"
	.word    0x0214C898          ; 02037878


UdpEngine_0203787C::
; References strings: "[Udp Engine] Engine not initialized\n"
; arm at 0x0203787C, 0xA0 bytes, class: wifi_net
; calls: Thunk_0203638C, Sub_02035E3C, Sub_02033DD8, ArrayGetElement, Sub_0204722C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0203787C f8402de9
	sub      sp, sp, #0x10            ; 02037880 10d04de2
	mov      r7, r0                   ; 02037884 0070a0e1
	mov      r6, r1                   ; 02037888 0160a0e1
	bl       Thunk_0203638C           ; 0203788C befaffeb
	mov      r5, r0                   ; 02037890 0050a0e1
	ldr      r0, [r5, #0xc]           ; 02037894 0c0095e5
	mov      r4, #0                   ; 02037898 0040a0e3
	cmp      r0, #0                   ; 0203789C 000050e3
	bne      .loc_020378C4            ; 020378A0 0700001a
	; string "[Udp Engine] Engine not initialized\n"
	ldr      r3, [pc, #0x68]          ; 020378A4 68309fe5
	mov      r1, r4                   ; 020378A8 0410a0e1
	mov      r0, #0xa                 ; 020378AC 0a00a0e3
	mov      r2, #0xf                 ; 020378B0 0f20a0e3
	bl       Sub_02035E3C             ; 020378B4 60f9ffeb
	add      sp, sp, #0x10            ; 020378B8 10d08de2
	mov      r0, r4                   ; 020378BC 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020378C0 f880bde8
.loc_020378C4:
	str      r7, [sp, #4]             ; 020378C4 04708de5
	strh     r6, [sp, #8]             ; 020378C8 b860cde1
	str      r4, [sp]                 ; 020378CC 00408de5
	ldr      r0, [r5, #4]             ; 020378D0 040095e5
	; func pointer
	ldr      r2, [pc, #0x3c]          ; 020378D4 3c209fe5
	add      r1, sp, #4               ; 020378D8 04108de2
	mov      r3, r4                   ; 020378DC 0430a0e1
	bl       Sub_02033DD8             ; 020378E0 3cf1ffeb
	mov      r1, r0                   ; 020378E4 0010a0e1
	sub      r0, r4, #1               ; 020378E8 010044e2
	cmp      r1, r0                   ; 020378EC 000051e1
	addeq    sp, sp, #0x10            ; 020378F0 10d08d02
	moveq    r0, r4                   ; 020378F4 0400a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 020378F8 f880bd08
	ldr      r0, [r5, #4]             ; 020378FC 040095e5
	bl       ArrayGetElement          ; 02037900 bcf0ffeb
	ldr      r0, [r0, #8]             ; 02037904 080090e5
	bl       Sub_0204722C             ; 02037908 473e00eb
	add      sp, sp, #0x10            ; 0203790C 10d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02037910 f880bde8
	; ptr to string "[Udp Engine] Engine not initialized\n"
	.word    0x0214C898          ; 02037914
	; func pointer -> Sub_020363D0
	.word    0x020363D0          ; 02037918


Sub_0203791C::
; General logic (not yet identified)
; arm at 0x0203791C, 0x30 bytes
; calls: Sub_02038664
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0203791C 08402de9
	ldr      ip, [pc, #0x20]          ; 02037920 20c09fe5
	ldr      ip, [ip]                 ; 02037924 00c09ce5
	cmp      ip, #1                   ; 02037928 01005ce3
	movne    r0, #2                   ; 0203792C 0200a013
	popne    {r3, pc}                 ; 02037930 0880bd18
	cmp      r0, #0                   ; 02037934 000050e3
	moveq    r0, #2                   ; 02037938 0200a003
	popeq    {r3, pc}                 ; 0203793C 0880bd08
	bl       Sub_02038664             ; 02037940 470300eb
	pop      {r3, pc}                 ; 02037944 0880bde8
	.word    0x021642EC          ; 02037948


Sub_0203794C::
; General logic (not yet identified)
; arm at 0x0203794C, 0x1C bytes
; calls: Sub_02038788
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0203794C 08402de9
	cmp      r0, #0                   ; 02037950 000050e3
	ldrne    r1, [r0]                 ; 02037954 00109015
	cmpne    r1, #0                   ; 02037958 00005113
	popeq    {r3, pc}                 ; 0203795C 0880bd08
	bl       Sub_02038788             ; 02037960 880300eb
	pop      {r3, pc}                 ; 02037964 0880bde8


Sub_02037968::
; General logic (not yet identified)
; arm at 0x02037968, 0x34 bytes
; calls: Filesys_02038DD8
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 02037968 08402de9
	cmp      r0, #0                   ; 0203796C 000050e3
	ldrne    r1, [r0]                 ; 02037970 00109015
	cmpne    r1, #0                   ; 02037974 00005113
	moveq    r0, #2                   ; 02037978 0200a003
	popeq    {r3, pc}                 ; 0203797C 0880bd08
	ldr      r1, [r1, #0x108]         ; 02037980 081191e5
	cmp      r1, #0                   ; 02037984 000051e3
	movne    r0, #0                   ; 02037988 0000a013
	popne    {r3, pc}                 ; 0203798C 0880bd18
	mov      r1, #0                   ; 02037990 0010a0e3
	bl       Filesys_02038DD8         ; 02037994 0f0500eb
	pop      {r3, pc}                 ; 02037998 0880bde8


Sub_0203799C::
; References strings: "Invalid func."
; arm at 0x0203799C, 0x44 bytes
; calls: Sub_02044AEC
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0203799C 08402de9
	cmp      r0, #0                   ; 020379A0 000050e3
	ldrne    ip, [r0]                 ; 020379A4 00c09015
	cmpne    ip, #0                   ; 020379A8 00005c13
	moveq    r0, #2                   ; 020379AC 0200a003
	popeq    {r3, pc}                 ; 020379B0 0880bd08
	cmp      r1, #9                   ; 020379B4 090051e3
	addlo    r0, ip, r1, lsl #3       ; 020379B8 81018c30
	strlo    r2, [r0, #0x1a8]         ; 020379BC a8218035
	strlo    r3, [r0, #0x1ac]         ; 020379C0 ac318035
	movlo    r0, #0                   ; 020379C4 0000a033
	poplo    {r3, pc}                 ; 020379C8 0880bd38
	; string "Invalid func."
	ldr      r1, [pc, #8]             ; 020379CC 08109fe5
	bl       Sub_02044AEC             ; 020379D0 453400eb
	mov      r0, #2                   ; 020379D4 0200a0e3
	pop      {r3, pc}                 ; 020379D8 0880bde8
	; ptr to string "Invalid func."
	.word    0x0214CA08          ; 020379DC


Sub_020379E0::
; References strings: "No callback."
; arm at 0x020379E0, 0x10C bytes
; calls: Sub_02044AEC, Sub_0203C238
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 020379E0 30402de9
	sub      sp, sp, #0x44            ; 020379E4 44d04de2
	movs     lr, r0                   ; 020379E8 00e0b0e1
	ldrne    ip, [lr]                 ; 020379EC 00c09e15
	cmpne    ip, #0                   ; 020379F0 00005c13
	addeq    sp, sp, #0x44            ; 020379F4 44d08d02
	moveq    r0, #2                   ; 020379F8 0200a003
	popeq    {r4, r5, pc}             ; 020379FC 3080bd08
	cmp      r1, #0                   ; 02037A00 000051e3
	ldrsbne  r4, [r1]                 ; 02037A04 d040d111
	cmpne    r4, #0                   ; 02037A08 00005413
	addeq    sp, sp, #0x44            ; 02037A0C 44d08d02
	moveq    r0, #2                   ; 02037A10 0200a003
	popeq    {r4, r5, pc}             ; 02037A14 3080bd08
	cmp      r2, #0                   ; 02037A18 000052e3
	ldrsbne  r4, [r2]                 ; 02037A1C d040d211
	cmpne    r4, #0                   ; 02037A20 00005413
	addeq    sp, sp, #0x44            ; 02037A24 44d08d02
	moveq    r0, #2                   ; 02037A28 0200a003
	popeq    {r4, r5, pc}             ; 02037A2C 3080bd08
	ldr      r5, [sp, #0x54]          ; 02037A30 54509de5
	cmp      r5, #0                   ; 02037A34 000055e3
	bne      .loc_02037A50            ; 02037A38 0400001a
	; string "No callback."
	ldr      r1, [pc, #0xa0]          ; 02037A3C a0109fe5
	bl       Sub_02044AEC             ; 02037A40 293400eb
	add      sp, sp, #0x44            ; 02037A44 44d08de2
	mov      r0, #2                   ; 02037A48 0200a0e3
	pop      {r4, r5, pc}             ; 02037A4C 3080bde8
.loc_02037A50:
	ldr      r4, [ip, #0x108]         ; 02037A50 08419ce5
	cmp      r4, #0                   ; 02037A54 000054e3
	beq      .loc_02037A9C            ; 02037A58 0f00000a
	mov      r4, #0                   ; 02037A5C 0040a0e3
	add      r3, sp, #0x24            ; 02037A60 24308de2
	mov      r2, r3                   ; 02037A64 0320a0e1
	mov      r0, r4                   ; 02037A68 0400a0e1
	mov      r1, r4                   ; 02037A6C 0410a0e1
	stm      r2!, {r0, r1}            ; 02037A70 0300a2e8
	stm      r2!, {r0, r1}            ; 02037A74 0300a2e8
	stm      r2!, {r0, r1}            ; 02037A78 0300a2e8
	stm      r2, {r0, r1}             ; 02037A7C 030082e8
	ldr      r2, [sp, #0x58]          ; 02037A80 58209de5
	mov      r0, lr                   ; 02037A84 0e00a0e1
	mov      r1, r3                   ; 02037A88 0310a0e1
	blx      r5                       ; 02037A8C 35ff2fe1
	add      sp, sp, #0x44            ; 02037A90 44d08de2
	mov      r0, r4                   ; 02037A94 0400a0e1
	pop      {r4, r5, pc}             ; 02037A98 3080bde8
.loc_02037A9C:
	; ptr 0x0214CA28
	ldr      lr, [pc, #0x44]          ; 02037A9C 44e09fe5
	mov      ip, #0                   ; 02037AA0 00c0a0e3
	str      lr, [sp]                 ; 02037AA4 00e08de5
	stmib    sp, {r1, r2}             ; 02037AA8 06008de9
	str      ip, [sp, #0xc]           ; 02037AAC 0cc08de5
	str      r3, [sp, #0x10]          ; 02037AB0 10308de5
	str      ip, [sp, #0x14]          ; 02037AB4 14c08de5
	ldr      r1, [sp, #0x50]          ; 02037AB8 50109de5
	ldr      ip, [sp, #0x58]          ; 02037ABC 58c09de5
	str      r1, [sp, #0x18]          ; 02037AC0 18108de5
	str      r5, [sp, #0x1c]          ; 02037AC4 1c508de5
	mov      r1, lr                   ; 02037AC8 0e10a0e1
	mov      r2, lr                   ; 02037ACC 0e20a0e1
	mov      r3, lr                   ; 02037AD0 0e30a0e1
	str      ip, [sp, #0x20]          ; 02037AD4 20c08de5
	bl       Sub_0203C238             ; 02037AD8 d61100eb
	add      sp, sp, #0x44            ; 02037ADC 44d08de2
	pop      {r4, r5, pc}             ; 02037AE0 3080bde8
	; ptr to string "No callback."
	.word    0x0214CA18          ; 02037AE4
	.word    0x0214CA28          ; 02037AE8


Sub_02037AEC::
; General logic (not yet identified)
; arm at 0x02037AEC, 0x34 bytes
; calls: Gamespy_0203D380, Sub_020387E0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02037AEC 10402de9
	movs     r4, r0                   ; 02037AF0 0040b0e1
	ldrne    r1, [r4]                 ; 02037AF4 00109415
	cmpne    r1, #0                   ; 02037AF8 00005113
	popeq    {r4, pc}                 ; 02037AFC 1080bd08
	ldr      r1, [r1, #0x108]         ; 02037B00 081191e5
	cmp      r1, #0                   ; 02037B04 000051e3
	popne    {r4, pc}                 ; 02037B08 1080bd18
	mov      r1, #1                   ; 02037B0C 0110a0e3
	bl       Gamespy_0203D380         ; 02037B10 1a1600eb
	mov      r0, r4                   ; 02037B14 0400a0e1
	bl       Sub_020387E0             ; 02037B18 300300eb
	pop      {r4, pc}                 ; 02037B1C 1080bde8


Sub_02037B20::
; References strings: "No callback."
; arm at 0x02037B20, 0xC8 bytes
; calls: Sub_02044AEC, WifiNet_02041FCC
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02037B20 18402de9
	sub      sp, sp, #0x2c            ; 02037B24 2cd04de2
	cmp      r0, #0                   ; 02037B28 000050e3
	ldrne    r4, [r0]                 ; 02037B2C 00409015
	cmpne    r4, #0                   ; 02037B30 00005413
	addeq    sp, sp, #0x2c            ; 02037B34 2cd08d02
	moveq    r0, #2                   ; 02037B38 0200a003
	popeq    {r3, r4, pc}             ; 02037B3C 1880bd08
	ldr      ip, [sp, #0x48]          ; 02037B40 48c09de5
	cmp      ip, #0                   ; 02037B44 00005ce3
	bne      .loc_02037B60            ; 02037B48 0400001a
	; string "No callback."
	ldr      r1, [pc, #0x8c]          ; 02037B4C 8c109fe5
	bl       Sub_02044AEC             ; 02037B50 e53300eb
	add      sp, sp, #0x2c            ; 02037B54 2cd08de2
	mov      r0, #2                   ; 02037B58 0200a0e3
	pop      {r3, r4, pc}             ; 02037B5C 1880bde8
.loc_02037B60:
	ldr      r4, [r4, #0x108]         ; 02037B60 084194e5
	cmp      r4, #0                   ; 02037B64 000054e3
	beq      .loc_02037BA0            ; 02037B68 0c00000a
	add      r1, sp, #0x1c            ; 02037B6C 1c108de2
	mov      r4, #0                   ; 02037B70 0040a0e3
	ldr      r2, [sp, #0x4c]          ; 02037B74 4c209de5
	ldr      r3, [pc, #0x64]          ; 02037B78 64309fe5
	str      r4, [r1, #8]             ; 02037B7C 084081e5
	str      r4, [r1]                 ; 02037B80 004081e5
	str      r4, [r1, #4]             ; 02037B84 044081e5
	str      r4, [r1, #0xc]           ; 02037B88 0c4081e5
	str      r3, [sp, #0x24]          ; 02037B8C 24308de5
	blx      ip                       ; 02037B90 3cff2fe1
	add      sp, sp, #0x2c            ; 02037B94 2cd08de2
	mov      r0, r4                   ; 02037B98 0400a0e1
	pop      {r3, r4, pc}             ; 02037B9C 1880bde8
.loc_02037BA0:
	ldr      r4, [sp, #0x38]          ; 02037BA0 38409de5
	ldr      lr, [sp, #0x3c]          ; 02037BA4 3ce09de5
	str      r4, [sp]                 ; 02037BA8 00408de5
	ldr      r4, [sp, #0x40]          ; 02037BAC 40409de5
	str      lr, [sp, #4]             ; 02037BB0 04e08de5
	str      r4, [sp, #8]             ; 02037BB4 08408de5
	mov      r4, #0                   ; 02037BB8 0040a0e3
	ldr      lr, [sp, #0x44]          ; 02037BBC 44e09de5
	str      r4, [sp, #0xc]           ; 02037BC0 0c408de5
	str      lr, [sp, #0x10]          ; 02037BC4 10e08de5
	ldr      lr, [sp, #0x4c]          ; 02037BC8 4ce09de5
	str      ip, [sp, #0x14]          ; 02037BCC 14c08de5
	str      lr, [sp, #0x18]          ; 02037BD0 18e08de5
	bl       WifiNet_02041FCC         ; 02037BD4 fc2800eb
	add      sp, sp, #0x2c            ; 02037BD8 2cd08de2
	pop      {r3, r4, pc}             ; 02037BDC 1880bde8
	; ptr to string "No callback."
	.word    0x0214CA18          ; 02037BE0
	.word    0x00000601          ; 02037BE4


Sub_02037BE8::
; References strings: "No callback." | "The connection has already been disconne"
; Contains a loop
; arm at 0x02037BE8, 0xDC bytes
; calls: Sub_02044AEC, Sub_0203EFD8
; called from 4 known site(s)
	.arm
	push     {r4, r5, lr}             ; 02037BE8 30402de9
	sub      sp, sp, #0x20c           ; 02037BEC 83df4de2
	movs     r5, r0                   ; 02037BF0 0050b0e1
	ldrne    r4, [r5]                 ; 02037BF4 00409515
	cmpne    r4, #0                   ; 02037BF8 00005413
	cmpne    r1, #0                   ; 02037BFC 00005113
	addeq    sp, sp, #0x20c           ; 02037C00 83df8d02
	moveq    r0, #2                   ; 02037C04 0200a003
	popeq    {r4, r5, pc}             ; 02037C08 3080bd08
	ldr      lr, [sp, #0x218]         ; 02037C0C 18e29de5
	cmp      lr, #0                   ; 02037C10 00005ee3
	bne      .loc_02037C2C            ; 02037C14 0400001a
	; string "No callback."
	ldr      r1, [pc, #0x9c]          ; 02037C18 9c109fe5
	bl       Sub_02044AEC             ; 02037C1C b23300eb
	add      sp, sp, #0x20c           ; 02037C20 83df8de2
	mov      r0, #2                   ; 02037C24 0200a0e3
	pop      {r4, r5, pc}             ; 02037C28 3080bde8
.loc_02037C2C:
	ldr      ip, [r4, #0x108]         ; 02037C2C 08c194e5
	cmp      ip, #0                   ; 02037C30 00005ce3
	beq      .loc_02037C84            ; 02037C34 1200000a
	mov      r0, #0                   ; 02037C38 0000a0e3
	add      lr, sp, #8               ; 02037C3C 08e08de2
	mov      r1, r0                   ; 02037C40 0010a0e1
	mov      r2, r0                   ; 02037C44 0020a0e1
	mov      r3, r0                   ; 02037C48 0030a0e1
	mov      ip, #0x10                ; 02037C4C 10c0a0e3
.loc_02037C50:
	stm      lr!, {r0, r1, r2, r3}    ; 02037C50 0f00aee8
	stm      lr!, {r0, r1, r2, r3}    ; 02037C54 0f00aee8
	subs     ip, ip, #1               ; 02037C58 01c05ce2
	bne      .loc_02037C50            ; 02037C5C fbffff1a
	ldr      r2, [sp, #0x21c]         ; 02037C60 1c229de5
	str      r0, [lr]                 ; 02037C64 00008ee5
	ldr      r3, [sp, #0x218]         ; 02037C68 18329de5
	add      r1, sp, #8               ; 02037C6C 08108de2
	mov      r0, r5                   ; 02037C70 0500a0e1
	blx      r3                       ; 02037C74 33ff2fe1
	add      sp, sp, #0x20c           ; 02037C78 83df8de2
	mov      r0, #0                   ; 02037C7C 0000a0e3
	pop      {r4, r5, pc}             ; 02037C80 3080bde8
.loc_02037C84:
	ldr      ip, [r4, #0x1f4]         ; 02037C84 f4c194e5
	cmp      ip, #4                   ; 02037C88 04005ce3
	bne      .loc_02037CA4            ; 02037C8C 0400001a
	; string "The connection has already been disconnected."
	ldr      r1, [pc, #0x28]          ; 02037C90 28109fe5
	bl       Sub_02044AEC             ; 02037C94 943300eb
	add      sp, sp, #0x20c           ; 02037C98 83df8de2
	mov      r0, #2                   ; 02037C9C 0200a0e3
	pop      {r4, r5, pc}             ; 02037CA0 3080bde8
.loc_02037CA4:
	ldr      ip, [sp, #0x21c]         ; 02037CA4 1cc29de5
	str      lr, [sp]                 ; 02037CA8 00e08de5
	str      ip, [sp, #4]             ; 02037CAC 04c08de5
	bl       Sub_0203EFD8             ; 02037CB0 c81c00eb
	add      sp, sp, #0x20c           ; 02037CB4 83df8de2
	pop      {r4, r5, pc}             ; 02037CB8 3080bde8
	; ptr to string "No callback."
	.word    0x0214CA18          ; 02037CBC
	; ptr to string "The connection has already been disconnected."
	.word    0x0214CA2C          ; 02037CC0


Sub_02037CC4::
; References strings: "The connection has already been disconne"
; arm at 0x02037CC4, 0x50 bytes
; calls: Sub_02044AEC, Sub_0203E75C
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02037CC4 08402de9
	cmp      r0, #0                   ; 02037CC8 000050e3
	ldrne    ip, [r0]                 ; 02037CCC 00c09015
	cmpne    ip, #0                   ; 02037CD0 00005c13
	moveq    r0, #2                   ; 02037CD4 0200a003
	popeq    {r3, pc}                 ; 02037CD8 0880bd08
	ldr      r3, [ip, #0x108]         ; 02037CDC 08319ce5
	cmp      r3, #0                   ; 02037CE0 000053e3
	movne    r0, #0                   ; 02037CE4 0000a013
	popne    {r3, pc}                 ; 02037CE8 0880bd18
	ldr      r3, [ip, #0x1f4]         ; 02037CEC f4319ce5
	cmp      r3, #4                   ; 02037CF0 040053e3
	bne      .loc_02037D08            ; 02037CF4 0300001a
	; string "The connection has already been disconnected."
	ldr      r1, [pc, #0x10]          ; 02037CF8 10109fe5
	bl       Sub_02044AEC             ; 02037CFC 7a3300eb
	mov      r0, #2                   ; 02037D00 0200a0e3
	pop      {r3, pc}                 ; 02037D04 0880bde8
.loc_02037D08:
	bl       Sub_0203E75C             ; 02037D08 931a00eb
	pop      {r3, pc}                 ; 02037D0C 0880bde8
	; ptr to string "The connection has already been disconnected."
	.word    0x0214CA2C          ; 02037D10


Sub_02037D14::
; References strings: "The connection has already been disconne" | "Invalid reason." | "\addbuddy\"
; Contains a loop
; arm at 0x02037D14, 0x17C bytes
; calls: Sub_02044AEC, Sub_020446D4, TextDrawCstr, Sub_0203B0CC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 02037D14 f0402de9
	sub      sp, sp, #4               ; 02037D18 04d04de2
	sub      sp, sp, #0x400           ; 02037D1C 01db4de2
	movs     r7, r0                   ; 02037D20 0070b0e1
	ldrne    r5, [r7]                 ; 02037D24 00509715
	mov      r6, r1                   ; 02037D28 0160a0e1
	cmpne    r5, #0                   ; 02037D2C 00005513
	addeq    sp, sp, #4               ; 02037D30 04d08d02
	addeq    sp, sp, #0x400           ; 02037D34 01db8d02
	moveq    r0, #2                   ; 02037D38 0200a003
	popeq    {r4, r5, r6, r7, pc}     ; 02037D3C f080bd08
	ldr      r1, [r5, #0x108]         ; 02037D40 081195e5
	cmp      r1, #0                   ; 02037D44 000051e3
	addne    sp, sp, #4               ; 02037D48 04d08d12
	addne    sp, sp, #0x400           ; 02037D4C 01db8d12
	movne    r0, #0                   ; 02037D50 0000a013
	popne    {r4, r5, r6, r7, pc}     ; 02037D54 f080bd18
	ldr      r1, [r5, #0x1f4]         ; 02037D58 f41195e5
	cmp      r1, #4                   ; 02037D5C 040051e3
	bne      .loc_02037D7C            ; 02037D60 0500001a
	; string "The connection has already been disconnected."
	ldr      r1, [pc, #0x104]         ; 02037D64 04119fe5
	bl       Sub_02044AEC             ; 02037D68 5f3300eb
	add      sp, sp, #4               ; 02037D6C 04d08de2
	add      sp, sp, #0x400           ; 02037D70 01db8de2
	mov      r0, #2                   ; 02037D74 0200a0e3
	pop      {r4, r5, r6, r7, pc}     ; 02037D78 f080bde8
.loc_02037D7C:
	cmp      r2, #0                   ; 02037D7C 000052e3
	bne      .loc_02037D9C            ; 02037D80 0500001a
	; string "Invalid reason."
	ldr      r1, [pc, #0xe8]          ; 02037D84 e8109fe5
	bl       Sub_02044AEC             ; 02037D88 573300eb
	add      sp, sp, #4               ; 02037D8C 04d08de2
	add      sp, sp, #0x400           ; 02037D90 01db8de2
	mov      r0, #2                   ; 02037D94 0200a0e3
	pop      {r4, r5, r6, r7, pc}     ; 02037D98 f080bde8
.loc_02037D9C:
	add      r4, sp, #0               ; 02037D9C 00408de2
	mov      r1, r2                   ; 02037DA0 0210a0e1
	ldr      r2, [pc, #0xcc]          ; 02037DA4 cc209fe5
	mov      r0, r4                   ; 02037DA8 0400a0e1
	bl       Sub_020446D4             ; 02037DAC 483200eb
	ldrsb    r0, [sp]                 ; 02037DB0 d000dde1
	mov      r2, #0                   ; 02037DB4 0020a0e3
	cmp      r0, #0                   ; 02037DB8 000050e3
	beq      .loc_02037DE0            ; 02037DBC 0700000a
	mov      r1, #0x2f                ; 02037DC0 2f10a0e3
.loc_02037DC4:
	ldrsb    r0, [r4, r2]             ; 02037DC4 d20094e1
	cmp      r0, #0x5c                ; 02037DC8 5c0050e3
	strbeq   r1, [r4, r2]             ; 02037DCC 0210c407
	add      r2, r2, #1               ; 02037DD0 012082e2
	ldrsb    r0, [r4, r2]             ; 02037DD4 d20094e1
	cmp      r0, #0                   ; 02037DD8 000050e3
	bne      .loc_02037DC4            ; 02037DDC f8ffff1a
.loc_02037DE0:
	; string "\addbuddy\"
	ldr      r2, [pc, #0x94]          ; 02037DE0 94209fe5
	mov      r0, r7                   ; 02037DE4 0700a0e1
	add      r1, r5, #0x210           ; 02037DE8 211e85e2
	bl       TextDrawCstr             ; 02037DEC aa0c00eb
	; string "\sesskey\"
	ldr      r2, [pc, #0x88]          ; 02037DF0 88209fe5
	mov      r0, r7                   ; 02037DF4 0700a0e1
	add      r1, r5, #0x210           ; 02037DF8 211e85e2
	bl       TextDrawCstr             ; 02037DFC a60c00eb
	ldr      r2, [r5, #0x198]         ; 02037E00 982195e5
	mov      r0, r7                   ; 02037E04 0700a0e1
	add      r1, r5, #0x210           ; 02037E08 211e85e2
	bl       Sub_0203B0CC             ; 02037E0C ae0c00eb
	; string "\newprofileid\"
	ldr      r2, [pc, #0x6c]          ; 02037E10 6c209fe5
	mov      r0, r7                   ; 02037E14 0700a0e1
	add      r1, r5, #0x210           ; 02037E18 211e85e2
	bl       TextDrawCstr             ; 02037E1C 9e0c00eb
	mov      r2, r6                   ; 02037E20 0620a0e1
	mov      r0, r7                   ; 02037E24 0700a0e1
	add      r1, r5, #0x210           ; 02037E28 211e85e2
	bl       Sub_0203B0CC             ; 02037E2C a60c00eb
	; string "\reason\"
	ldr      r2, [pc, #0x50]          ; 02037E30 50209fe5
	mov      r0, r7                   ; 02037E34 0700a0e1
	add      r1, r5, #0x210           ; 02037E38 211e85e2
	bl       TextDrawCstr             ; 02037E3C 960c00eb
	mov      r0, r7                   ; 02037E40 0700a0e1
	add      r1, r5, #0x210           ; 02037E44 211e85e2
	add      r2, sp, #0               ; 02037E48 00208de2
	bl       TextDrawCstr             ; 02037E4C 920c00eb
	; string "\final\"
	ldr      r2, [pc, #0x34]          ; 02037E50 34209fe5
	mov      r0, r7                   ; 02037E54 0700a0e1
	add      r1, r5, #0x210           ; 02037E58 211e85e2
	bl       TextDrawCstr             ; 02037E5C 8e0c00eb
	mov      r0, #0                   ; 02037E60 0000a0e3
	add      sp, sp, #4               ; 02037E64 04d08de2
	add      sp, sp, #0x400           ; 02037E68 01db8de2
	pop      {r4, r5, r6, r7, pc}     ; 02037E6C f080bde8
	; ptr to string "The connection has already been disconnected."
	.word    0x0214CA2C          ; 02037E70
	; ptr to string "Invalid reason."
	.word    0x0214CA5C          ; 02037E74
	.word    0x00000401          ; 02037E78
	; ptr to string "\addbuddy\"
	.word    0x0214CA6C          ; 02037E7C
	; ptr to string "\sesskey\"
	.word    0x0214CA78          ; 02037E80
	; ptr to string "\newprofileid\"
	.word    0x0214CA84          ; 02037E84
	; ptr to string "\reason\"
	.word    0x0214CA94          ; 02037E88
	; ptr to string "\final\"
	.word    0x0214CAA0          ; 02037E8C


Sub_02037E90::
; References strings: "The connection has already been disconne"
; arm at 0x02037E90, 0x50 bytes
; calls: Sub_02044AEC, Sub_0203AC30
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02037E90 08402de9
	cmp      r0, #0                   ; 02037E94 000050e3
	ldrne    r3, [r0]                 ; 02037E98 00309015
	cmpne    r3, #0                   ; 02037E9C 00005313
	moveq    r0, #2                   ; 02037EA0 0200a003
	popeq    {r3, pc}                 ; 02037EA4 0880bd08
	ldr      r2, [r3, #0x108]         ; 02037EA8 082193e5
	cmp      r2, #0                   ; 02037EAC 000052e3
	movne    r0, #0                   ; 02037EB0 0000a013
	popne    {r3, pc}                 ; 02037EB4 0880bd18
	ldr      r2, [r3, #0x1f4]         ; 02037EB8 f42193e5
	cmp      r2, #4                   ; 02037EBC 040052e3
	bne      .loc_02037ED4            ; 02037EC0 0300001a
	; string "The connection has already been disconnected."
	ldr      r1, [pc, #0x10]          ; 02037EC4 10109fe5
	bl       Sub_02044AEC             ; 02037EC8 073300eb
	mov      r0, #2                   ; 02037ECC 0200a0e3
	pop      {r3, pc}                 ; 02037ED0 0880bde8
.loc_02037ED4:
	bl       Sub_0203AC30             ; 02037ED4 550b00eb
	pop      {r3, pc}                 ; 02037ED8 0880bde8
	; ptr to string "The connection has already been disconnected."
	.word    0x0214CA2C          ; 02037EDC


Sub_02037EE0::
; References strings: "The connection has already been disconne"
; arm at 0x02037EE0, 0xC0 bytes
; calls: Sub_02044AEC, Sub_020418B8, Sub_02035FE4, Sub_02041C5C, Sub_02041A40
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02037EE0 38402de9
	movs     r4, r0                   ; 02037EE4 0040b0e1
	ldrne    r5, [r4]                 ; 02037EE8 00509415
	cmpne    r5, #0                   ; 02037EEC 00005513
	moveq    r0, #2                   ; 02037EF0 0200a003
	popeq    {r3, r4, r5, pc}         ; 02037EF4 3880bd08
	ldr      r2, [r5, #0x108]         ; 02037EF8 082195e5
	cmp      r2, #0                   ; 02037EFC 000052e3
	movne    r0, #0                   ; 02037F00 0000a013
	popne    {r3, r4, r5, pc}         ; 02037F04 3880bd18
	ldr      r2, [r5, #0x1f4]         ; 02037F08 f42195e5
	cmp      r2, #4                   ; 02037F0C 040052e3
	bne      .loc_02037F24            ; 02037F10 0300001a
	; string "The connection has already been disconnected."
	ldr      r1, [pc, #0x80]          ; 02037F14 80109fe5
	bl       Sub_02044AEC             ; 02037F18 f33200eb
	mov      r0, #2                   ; 02037F1C 0200a0e3
	pop      {r3, r4, r5, pc}         ; 02037F20 3880bde8
.loc_02037F24:
	add      r2, sp, #0               ; 02037F24 00208de2
	bl       Sub_020418B8             ; 02037F28 622600eb
	cmp      r0, #0                   ; 02037F2C 000050e3
	moveq    r0, #0                   ; 02037F30 0000a003
	popeq    {r3, r4, r5, pc}         ; 02037F34 3880bd08
	ldr      r1, [sp]                 ; 02037F38 00109de5
	ldr      r0, [r1, #0x18]          ; 02037F3C 180091e5
	sub      r0, r0, #1               ; 02037F40 010040e2
	str      r0, [r1, #0x18]          ; 02037F44 180081e5
	ldr      r0, [r5, #0x100]         ; 02037F48 000195e5
	cmp      r0, #0                   ; 02037F4C 000050e3
	bne      .loc_02037F94            ; 02037F50 0f00001a
	ldr      r1, [sp]                 ; 02037F54 00109de5
	ldr      r0, [r1, #0x18]          ; 02037F58 180091e5
	cmp      r0, #0                   ; 02037F5C 000050e3
	bgt      .loc_02037F94            ; 02037F60 0b0000ca
	ldr      r0, [r1, #0x14]          ; 02037F64 140091e5
	bl       Sub_02035FE4             ; 02037F68 1df8ffeb
	ldr      r0, [sp]                 ; 02037F6C 00009de5
	mov      r1, #0                   ; 02037F70 0010a0e3
	str      r1, [r0, #0x14]          ; 02037F74 141080e5
	ldr      r0, [sp]                 ; 02037F78 00009de5
	bl       Sub_02041C5C             ; 02037F7C 362700eb
	cmp      r0, #0                   ; 02037F80 000050e3
	beq      .loc_02037F94            ; 02037F84 0200000a
	ldr      r1, [sp]                 ; 02037F88 00109de5
	mov      r0, r4                   ; 02037F8C 0400a0e1
	bl       Sub_02041A40             ; 02037F90 aa2600eb
.loc_02037F94:
	mov      r0, #0                   ; 02037F94 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02037F98 3880bde8
	; ptr to string "The connection has already been disconnected."
	.word    0x0214CA2C          ; 02037F9C


Sub_02037FA0::
; Leaf function (calls nothing)
; arm at 0x02037FA0, 0x30 bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0                   ; 02037FA0 000050e3
	ldrne    r2, [r0]                 ; 02037FA4 00209015
	cmpne    r2, #0                   ; 02037FA8 00005213
	moveq    r0, #2                   ; 02037FAC 0200a003
	bxeq     lr                       ; 02037FB0 1eff2f01
	ldr      r0, [r2, #0x108]         ; 02037FB4 080192e5
	cmp      r0, #0                   ; 02037FB8 000050e3
	mov      r0, #0                   ; 02037FBC 0000a0e3
	strne    r0, [r1]                 ; 02037FC0 00008115
	ldreq    r2, [r2, #0x5d0]         ; 02037FC4 d0259205
	streq    r2, [r1]                 ; 02037FC8 00208105
	bx       lr                       ; 02037FCC 1eff2fe1


Sub_02037FD0::
; References strings: "Invalid status." | "Invalid index."
; arm at 0x02037FD0, 0x184 bytes
; calls: Sub_0201C62C, Sub_02044AEC, Sub_02041BA8, Sub_020446D4
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02037FD0 f8402de9
	movs     r7, r0                   ; 02037FD4 0070b0e1
	ldrne    r3, [r7]                 ; 02037FD8 00309715
	mov      r6, r2                   ; 02037FDC 0260a0e1
	cmpne    r3, #0                   ; 02037FE0 00005313
	mov      r4, #0                   ; 02037FE4 0040a0e3
	moveq    r0, #2                   ; 02037FE8 0200a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02037FEC f880bd08
	ldr      r2, [r3, #0x108]         ; 02037FF0 082193e5
	cmp      r2, #0                   ; 02037FF4 000052e3
	beq      .loc_02038014            ; 02037FF8 0500000a
	mov      r0, r6                   ; 02037FFC 0600a0e1
	mov      r1, r4                   ; 02038000 0410a0e1
	mov      r2, #0x214               ; 02038004 852fa0e3
	bl       Sub_0201C62C             ; 02038008 8791ffeb
	mov      r0, r4                   ; 0203800C 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02038010 f880bde8
.loc_02038014:
	cmp      r6, #0                   ; 02038014 000056e3
	bne      .loc_0203802C            ; 02038018 0300001a
	; string "Invalid status."
	ldr      r1, [pc, #0x128]         ; 0203801C 28119fe5
	bl       Sub_02044AEC             ; 02038020 b13200eb
	mov      r0, #2                   ; 02038024 0200a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02038028 f880bde8
.loc_0203802C:
	cmp      r1, #0                   ; 0203802C 000051e3
	ldr      r2, [r3, #0x5d0]         ; 02038030 d02593e5
	blt      .loc_02038040            ; 02038034 010000ba
	cmp      r1, r2                   ; 02038038 020051e1
	blt      .loc_02038054            ; 0203803C 040000ba
.loc_02038040:
	; string "Invalid index."
	ldr      r1, [pc, #0x108]         ; 02038040 08119fe5
	mov      r0, r7                   ; 02038044 0700a0e1
	bl       Sub_02044AEC             ; 02038048 a73200eb
	mov      r0, #2                   ; 0203804C 0200a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02038050 f880bde8
.loc_02038054:
	bl       Sub_02041BA8             ; 02038054 d32600eb
	movs     r5, r0                   ; 02038058 0050b0e1
	bne      .loc_02038074            ; 0203805C 0400001a
	; string "Invalid index."
	ldr      r1, [pc, #0xe8]          ; 02038060 e8109fe5
	mov      r0, r7                   ; 02038064 0700a0e1
	bl       Sub_02044AEC             ; 02038068 9f3200eb
	mov      r0, #2                   ; 0203806C 0200a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02038070 f880bde8
.loc_02038074:
	ldr      r0, [r5, #0xc]           ; 02038074 0c0095e5
	cmp      r0, #0                   ; 02038078 000050e3
	beq      .loc_020380CC            ; 0203807C 1200000a
	ldr      r0, [r0, #4]             ; 02038080 040090e5
	cmp      r0, #0                   ; 02038084 000050e3
	bne      .loc_020380CC            ; 02038088 0f00001a
	ldr      r0, [r5]                 ; 0203808C 000095e5
	str      r0, [r6]                 ; 02038090 000086e5
	ldr      r0, [r5, #0xc]           ; 02038094 0c0095e5
	ldr      r0, [r0, #4]             ; 02038098 040090e5
	strb     r4, [r6, #8]             ; 0203809C 0840c6e5
	strb     r4, [r6, #0x108]         ; 020380A0 0841c6e5
	str      r0, [r6, #4]             ; 020380A4 040086e5
	ldr      r0, [r5, #0xc]           ; 020380A8 0c0095e5
	ldr      r0, [r0, #0x1c]          ; 020380AC 1c0090e5
	str      r0, [r6, #0x208]         ; 020380B0 080286e5
	ldr      r0, [r5, #0xc]           ; 020380B4 0c0095e5
	ldrh     r0, [r0, #0x20]          ; 020380B8 b002d0e1
	str      r0, [r6, #0x20c]         ; 020380BC 0c0286e5
	ldr      r0, [r5, #0xc]           ; 020380C0 0c0095e5
	ldr      r0, [r0, #0x30]          ; 020380C4 300090e5
	b        .loc_02038140            ; 020380C8 1c0000ea
.loc_020380CC:
	ldr      r0, [r5]                 ; 020380CC 000095e5
	str      r0, [r6]                 ; 020380D0 000086e5
	ldr      r0, [r5, #8]             ; 020380D4 080095e5
	ldr      r0, [r0, #4]             ; 020380D8 040090e5
	str      r0, [r6, #4]             ; 020380DC 040086e5
	ldr      r0, [r5, #8]             ; 020380E0 080095e5
	ldr      r1, [r0, #8]             ; 020380E4 081090e5
	cmp      r1, #0                   ; 020380E8 000051e3
	strbeq   r4, [r6, #8]             ; 020380EC 0840c605
	beq      .loc_02038100            ; 020380F0 0200000a
	add      r0, r6, #8               ; 020380F4 080086e2
	mov      r2, #0x100               ; 020380F8 012ca0e3
	bl       Sub_020446D4             ; 020380FC 743100eb
.loc_02038100:
	ldr      r0, [r5, #8]             ; 02038100 080095e5
	ldr      r1, [r0, #0xc]           ; 02038104 0c1090e5
	cmp      r1, #0                   ; 02038108 000051e3
	strbeq   r4, [r6, #0x108]         ; 0203810C 0841c605
	beq      .loc_02038120            ; 02038110 0200000a
	add      r0, r6, #0x108           ; 02038114 420f86e2
	mov      r2, #0x100               ; 02038118 012ca0e3
	bl       Sub_020446D4             ; 0203811C 6c3100eb
.loc_02038120:
	ldr      r0, [r5, #8]             ; 02038120 080095e5
	ldr      r0, [r0, #0x10]          ; 02038124 100090e5
	str      r0, [r6, #0x208]         ; 02038128 080286e5
	ldr      r0, [r5, #8]             ; 0203812C 080095e5
	ldrh     r0, [r0, #0x14]          ; 02038130 b401d0e1
	str      r0, [r6, #0x20c]         ; 02038134 0c0286e5
	ldr      r0, [r5, #8]             ; 02038138 080095e5
	ldr      r0, [r0, #0x18]          ; 0203813C 180090e5
.loc_02038140:
	str      r0, [r6, #0x210]         ; 02038140 100286e5
	mov      r0, #0                   ; 02038144 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02038148 f880bde8
	; ptr to string "Invalid status."
	.word    0x0214CAA8          ; 0203814C
	; ptr to string "Invalid index."
	.word    0x0214CAB8          ; 02038150


Sub_02038154::
; General logic (not yet identified)
; arm at 0x02038154, 0xA0 bytes
; calls: Sub_020418B8
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02038154 78402de9
	sub      sp, sp, #4               ; 02038158 04d04de2
	movs     r6, r0                   ; 0203815C 0060b0e1
	mov      r4, r2                   ; 02038160 0240a0e1
	ldrne    r2, [r6]                 ; 02038164 00209615
	mov      r5, r1                   ; 02038168 0150a0e1
	cmpne    r2, #0                   ; 0203816C 00005213
	addeq    sp, sp, #4               ; 02038170 04d08d02
	moveq    r0, #2                   ; 02038174 0200a003
	popeq    {r3, r4, r5, r6, pc}     ; 02038178 7880bd08
	ldr      r2, [r2, #0x108]         ; 0203817C 082192e5
	cmp      r2, #0                   ; 02038180 000052e3
	movne    r0, #0                   ; 02038184 0000a013
	addne    sp, sp, #4               ; 02038188 04d08d12
	strne    r0, [r4]                 ; 0203818C 00008415
	popne    {r3, r4, r5, r6, pc}     ; 02038190 7880bd18
	add      r2, sp, #0               ; 02038194 00208de2
	bl       Sub_020418B8             ; 02038198 c62500eb
	cmp      r0, #0                   ; 0203819C 000050e3
	ldrne    r0, [sp]                 ; 020381A0 00009d15
	ldrne    r0, [r0, #8]             ; 020381A4 08009015
	cmpne    r0, #0                   ; 020381A8 00005013
	ldrne    r0, [r0]                 ; 020381AC 00009015
	strne    r0, [r4]                 ; 020381B0 00008415
	bne      .loc_020381E8            ; 020381B4 0b00001a
	add      r2, sp, #0               ; 020381B8 00208de2
	mov      r0, r6                   ; 020381BC 0600a0e1
	mov      r1, r5                   ; 020381C0 0510a0e1
	bl       Sub_020418B8             ; 020381C4 bb2500eb
	cmp      r0, #0                   ; 020381C8 000050e3
	ldrne    r0, [sp]                 ; 020381CC 00009d15
	ldrne    r0, [r0, #0xc]           ; 020381D0 0c009015
	cmpne    r0, #0                   ; 020381D4 00005013
	ldrne    r0, [r0]                 ; 020381D8 00009015
	strne    r0, [r4]                 ; 020381DC 00008415
	mvneq    r0, #0                   ; 020381E0 0000e003
	streq    r0, [r4]                 ; 020381E4 00008405
.loc_020381E8:
	mov      r0, #0                   ; 020381E8 0000a0e3
	add      sp, sp, #4               ; 020381EC 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020381F0 7880bde8


Sub_020381F4::
; General logic (not yet identified)
; arm at 0x020381F4, 0x78 bytes
; calls: Sub_020418B8
; called from 7 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020381F4 38402de9
	movs     r5, r0                   ; 020381F8 0050b0e1
	ldrne    r2, [r5]                 ; 020381FC 00209515
	mov      r4, r1                   ; 02038200 0140a0e1
	cmpne    r2, #0                   ; 02038204 00005213
	moveq    r0, #0                   ; 02038208 0000a003
	popeq    {r3, r4, r5, pc}         ; 0203820C 3880bd08
	ldr      r2, [r2, #0x108]         ; 02038210 082192e5
	cmp      r2, #0                   ; 02038214 000052e3
	movne    r0, #0                   ; 02038218 0000a013
	popne    {r3, r4, r5, pc}         ; 0203821C 3880bd18
	add      r2, sp, #0               ; 02038220 00208de2
	bl       Sub_020418B8             ; 02038224 a32500eb
	cmp      r0, #0                   ; 02038228 000050e3
	ldrne    r0, [sp]                 ; 0203822C 00009d15
	ldrne    r0, [r0, #8]             ; 02038230 08009015
	cmpne    r0, #0                   ; 02038234 00005013
	movne    r0, #1                   ; 02038238 0100a013
	popne    {r3, r4, r5, pc}         ; 0203823C 3880bd18
	add      r2, sp, #0               ; 02038240 00208de2
	mov      r0, r5                   ; 02038244 0500a0e1
	mov      r1, r4                   ; 02038248 0410a0e1
	bl       Sub_020418B8             ; 0203824C 992500eb
	cmp      r0, #0                   ; 02038250 000050e3
	ldrne    r0, [sp]                 ; 02038254 00009d15
	ldrne    r0, [r0, #0xc]           ; 02038258 0c009015
	cmpne    r0, #0                   ; 0203825C 00005013
	movne    r0, #1                   ; 02038260 0100a013
	moveq    r0, #0                   ; 02038264 0000a003
	pop      {r3, r4, r5, pc}         ; 02038268 3880bde8


Sub_0203826C::
; References strings: "The connection has already been disconne"
; arm at 0x0203826C, 0x5C bytes
; calls: Sub_02044AEC, Gamespy_0203AD38
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 0203826C 08402de9
	cmp      r0, #0                   ; 02038270 000050e3
	ldrne    r3, [r0]                 ; 02038274 00309015
	cmpne    r3, #0                   ; 02038278 00005313
	moveq    r0, #2                   ; 0203827C 0200a003
	popeq    {r3, pc}                 ; 02038280 0880bd08
	ldr      r2, [r3, #0x108]         ; 02038284 082193e5
	cmp      r2, #0                   ; 02038288 000052e3
	movne    r0, #0                   ; 0203828C 0000a013
	popne    {r3, pc}                 ; 02038290 0880bd18
	ldr      r2, [r3, #0x1f4]         ; 02038294 f42193e5
	cmp      r2, #4                   ; 02038298 040052e3
	bne      .loc_020382B0            ; 0203829C 0300001a
	; string "The connection has already been disconnected."
	ldr      r1, [pc, #0x1c]          ; 020382A0 1c109fe5
	bl       Sub_02044AEC             ; 020382A4 103200eb
	mov      r0, #2                   ; 020382A8 0200a0e3
	pop      {r3, pc}                 ; 020382AC 0880bde8
.loc_020382B0:
	mov      r2, #1                   ; 020382B0 0120a0e3
	bl       Gamespy_0203AD38         ; 020382B4 9f0a00eb
	cmp      r0, #0                   ; 020382B8 000050e3
	moveq    r0, #0                   ; 020382BC 0000a003
	pop      {r3, pc}                 ; 020382C0 0880bde8
	; ptr to string "The connection has already been disconnected."
	.word    0x0214CA2C          ; 020382C4


Gamespy_020382C8::
; References strings: "The connection has already been disconne" | "Invalid statusString." | "Invalid locationString."
; Contains a loop
; arm at 0x020382C8, 0x250 bytes
; calls: Sub_02044AEC, Sub_020446D4, Sub_0201EB5C, TextDrawCstr, Sub_0203B0CC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020382C8 f8432de9
	sub      sp, sp, #0x200           ; 020382CC 02dc4de2
	movs     r8, r0                   ; 020382D0 0080b0e1
	ldrne    r5, [r8]                 ; 020382D4 00509815
	mov      r7, r1                   ; 020382D8 0170a0e1
	cmpne    r5, #0                   ; 020382DC 00005513
	mov      r6, r3                   ; 020382E0 0360a0e1
	addeq    sp, sp, #0x200           ; 020382E4 02dc8d02
	moveq    r0, #2                   ; 020382E8 0200a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020382EC f883bd08
	ldr      r1, [r5, #0x108]         ; 020382F0 081195e5
	cmp      r1, #0                   ; 020382F4 000051e3
	addne    sp, sp, #0x200           ; 020382F8 02dc8d12
	movne    r0, #0                   ; 020382FC 0000a013
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02038300 f883bd18
	ldr      r1, [r5, #0x1f4]         ; 02038304 f41195e5
	cmp      r1, #4                   ; 02038308 040051e3
	bne      .loc_02038324            ; 0203830C 0400001a
	; string "The connection has already been disconnected."
	ldr      r1, [pc, #0x1e0]         ; 02038310 e0119fe5
	bl       Sub_02044AEC             ; 02038314 f43100eb
	add      sp, sp, #0x200           ; 02038318 02dc8de2
	mov      r0, #2                   ; 0203831C 0200a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02038320 f883bde8
.loc_02038324:
	cmp      r2, #0                   ; 02038324 000052e3
	bne      .loc_02038340            ; 02038328 0400001a
	; string "Invalid statusString."
	ldr      r1, [pc, #0x1c8]         ; 0203832C c8119fe5
	bl       Sub_02044AEC             ; 02038330 ed3100eb
	add      sp, sp, #0x200           ; 02038334 02dc8de2
	mov      r0, #2                   ; 02038338 0200a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0203833C f883bde8
.loc_02038340:
	cmp      r6, #0                   ; 02038340 000056e3
	bne      .loc_0203835C            ; 02038344 0400001a
	; string "Invalid locationString."
	ldr      r1, [pc, #0x1b0]         ; 02038348 b0119fe5
	bl       Sub_02044AEC             ; 0203834C e63100eb
	add      sp, sp, #0x200           ; 02038350 02dc8de2
	mov      r0, #2                   ; 02038354 0200a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02038358 f883bde8
.loc_0203835C:
	add      r4, sp, #0x100           ; 0203835C 014c8de2
	mov      r1, r2                   ; 02038360 0210a0e1
	mov      r0, r4                   ; 02038364 0400a0e1
	mov      r2, #0x100               ; 02038368 012ca0e3
	bl       Sub_020446D4             ; 0203836C d83000eb
	add      r0, sp, #0x100           ; 02038370 010c8de2
	ldrsb    r0, [r0]                 ; 02038374 d000d0e1
	mov      r2, #0                   ; 02038378 0020a0e3
	cmp      r0, #0                   ; 0203837C 000050e3
	beq      .loc_020383A4            ; 02038380 0700000a
	mov      r1, #0x2f                ; 02038384 2f10a0e3
.loc_02038388:
	ldrsb    r0, [r4, r2]             ; 02038388 d20094e1
	cmp      r0, #0x5c                ; 0203838C 5c0050e3
	strbeq   r1, [r4, r2]             ; 02038390 0210c407
	add      r2, r2, #1               ; 02038394 012082e2
	ldrsb    r0, [r4, r2]             ; 02038398 d20094e1
	cmp      r0, #0                   ; 0203839C 000050e3
	bne      .loc_02038388            ; 020383A0 f8ffff1a
.loc_020383A4:
	add      r4, sp, #0               ; 020383A4 00408de2
	mov      r1, r6                   ; 020383A8 0610a0e1
	mov      r0, r4                   ; 020383AC 0400a0e1
	mov      r2, #0x100               ; 020383B0 012ca0e3
	bl       Sub_020446D4             ; 020383B4 c63000eb
	ldrsb    r0, [sp]                 ; 020383B8 d000dde1
	mov      r2, #0                   ; 020383BC 0020a0e3
	cmp      r0, #0                   ; 020383C0 000050e3
	beq      .loc_020383E8            ; 020383C4 0700000a
	mov      r1, #0x2f                ; 020383C8 2f10a0e3
.loc_020383CC:
	ldrsb    r0, [r4, r2]             ; 020383CC d20094e1
	cmp      r0, #0x5c                ; 020383D0 5c0050e3
	strbeq   r1, [r4, r2]             ; 020383D4 0210c407
	add      r2, r2, #1               ; 020383D8 012082e2
	ldrsb    r0, [r4, r2]             ; 020383DC d20094e1
	cmp      r0, #0                   ; 020383E0 000050e3
	bne      .loc_020383CC            ; 020383E4 f8ffff1a
.loc_020383E8:
	ldr      r0, [r5, #0x23c]         ; 020383E8 3c0295e5
	cmp      r7, r0                   ; 020383EC 000057e1
	bne      .loc_02038428            ; 020383F0 0c00001a
	add      r0, sp, #0x100           ; 020383F4 010c8de2
	add      r1, r5, #0x3b8           ; 020383F8 ee1f85e2
	bl       Sub_0201EB5C             ; 020383FC d699ffeb
	cmp      r0, #0                   ; 02038400 000050e3
	bne      .loc_02038428            ; 02038404 0700001a
	add      r1, r5, #0xb8            ; 02038408 b81085e2
	add      r0, sp, #0               ; 0203840C 00008de2
	add      r1, r1, #0x400           ; 02038410 011b81e2
	bl       Sub_0201EB5C             ; 02038414 d099ffeb
	cmp      r0, #0                   ; 02038418 000050e3
	addeq    sp, sp, #0x200           ; 0203841C 02dc8d02
	moveq    r0, #0                   ; 02038420 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02038424 f883bd08
.loc_02038428:
	add      sb, sp, #0x100           ; 02038428 019c8de2
	mov      r6, #0x100               ; 0203842C 016ca0e3
	mov      r1, sb                   ; 02038430 0910a0e1
	mov      r2, r6                   ; 02038434 0620a0e1
	add      r0, r5, #0x3b8           ; 02038438 ee0f85e2
	str      r7, [r5, #0x23c]         ; 0203843C 3c7285e5
	bl       Sub_020446D4             ; 02038440 a33000eb
	add      r4, sp, #0               ; 02038444 00408de2
	add      r0, r5, #0xb8            ; 02038448 b80085e2
	mov      r1, r4                   ; 0203844C 0410a0e1
	mov      r2, r6                   ; 02038450 0620a0e1
	add      r0, r0, #0x400           ; 02038454 010b80e2
	bl       Sub_020446D4             ; 02038458 9d3000eb
	; string "\status\"
	ldr      r2, [pc, #0xa0]          ; 0203845C a0209fe5
	mov      r0, r8                   ; 02038460 0800a0e1
	add      r1, r5, #0x210           ; 02038464 211e85e2
	bl       TextDrawCstr             ; 02038468 0b0b00eb
	mov      r2, r7                   ; 0203846C 0720a0e1
	mov      r0, r8                   ; 02038470 0800a0e1
	add      r1, r5, #0x210           ; 02038474 211e85e2
	bl       Sub_0203B0CC             ; 02038478 130b00eb
	; string "\sesskey\"
	ldr      r2, [pc, #0x84]          ; 0203847C 84209fe5
	mov      r0, r8                   ; 02038480 0800a0e1
	add      r1, r5, #0x210           ; 02038484 211e85e2
	bl       TextDrawCstr             ; 02038488 030b00eb
	ldr      r2, [r5, #0x198]         ; 0203848C 982195e5
	mov      r0, r8                   ; 02038490 0800a0e1
	add      r1, r5, #0x210           ; 02038494 211e85e2
	bl       Sub_0203B0CC             ; 02038498 0b0b00eb
	; string "\statstring\"
	ldr      r2, [pc, #0x68]          ; 0203849C 68209fe5
	mov      r0, r8                   ; 020384A0 0800a0e1
	add      r1, r5, #0x210           ; 020384A4 211e85e2
	bl       TextDrawCstr             ; 020384A8 fb0a00eb
	mov      r2, sb                   ; 020384AC 0920a0e1
	mov      r0, r8                   ; 020384B0 0800a0e1
	add      r1, r5, #0x210           ; 020384B4 211e85e2
	bl       TextDrawCstr             ; 020384B8 f70a00eb
	; string "\locstring\"
	ldr      r2, [pc, #0x4c]          ; 020384BC 4c209fe5
	mov      r0, r8                   ; 020384C0 0800a0e1
	add      r1, r5, #0x210           ; 020384C4 211e85e2
	bl       TextDrawCstr             ; 020384C8 f30a00eb
	mov      r2, r4                   ; 020384CC 0420a0e1
	mov      r0, r8                   ; 020384D0 0800a0e1
	add      r1, r5, #0x210           ; 020384D4 211e85e2
	bl       TextDrawCstr             ; 020384D8 ef0a00eb
	; string "\final\"
	ldr      r2, [pc, #0x30]          ; 020384DC 30209fe5
	mov      r0, r8                   ; 020384E0 0800a0e1
	add      r1, r5, #0x210           ; 020384E4 211e85e2
	bl       TextDrawCstr             ; 020384E8 eb0a00eb
	mov      r0, #0                   ; 020384EC 0000a0e3
	add      sp, sp, #0x200           ; 020384F0 02dc8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020384F4 f883bde8
	; ptr to string "The connection has already been disconnected."
	.word    0x0214CA2C          ; 020384F8
	; ptr to string "Invalid statusString."
	.word    0x0214CAC8          ; 020384FC
	; ptr to string "Invalid locationString."
	.word    0x0214CAE0          ; 02038500
	; ptr to string "\status\"
	.word    0x0214CAF8          ; 02038504
	; ptr to string "\sesskey\"
	.word    0x0214CA78          ; 02038508
	; ptr to string "\statstring\"
	.word    0x0214CB04          ; 0203850C
	; ptr to string "\locstring\"
	.word    0x0214CB14          ; 02038510
	; ptr to string "\final\"
	.word    0x0214CAA0          ; 02038514


Sub_02038518::
; References strings: "The connection has already been disconne" | "Invalid message."
; arm at 0x02038518, 0x98 bytes
; calls: Sub_02044AEC, Sub_0203A5F8
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02038518 08402de9
	sub      sp, sp, #8               ; 0203851C 08d04de2
	cmp      r0, #0                   ; 02038520 000050e3
	ldrne    ip, [r0]                 ; 02038524 00c09015
	mov      r3, r2                   ; 02038528 0230a0e1
	cmpne    ip, #0                   ; 0203852C 00005c13
	addeq    sp, sp, #8               ; 02038530 08d08d02
	moveq    r0, #2                   ; 02038534 0200a003
	popeq    {r3, pc}                 ; 02038538 0880bd08
	ldr      r2, [ip, #0x108]         ; 0203853C 08219ce5
	cmp      r2, #0                   ; 02038540 000052e3
	addne    sp, sp, #8               ; 02038544 08d08d12
	movne    r0, #0                   ; 02038548 0000a013
	popne    {r3, pc}                 ; 0203854C 0880bd18
	ldr      r2, [ip, #0x1f4]         ; 02038550 f4219ce5
	cmp      r2, #4                   ; 02038554 040052e3
	bne      .loc_02038570            ; 02038558 0400001a
	; string "The connection has already been disconnected."
	ldr      r1, [pc, #0x44]          ; 0203855C 44109fe5
	bl       Sub_02044AEC             ; 02038560 613100eb
	add      sp, sp, #8               ; 02038564 08d08de2
	mov      r0, #2                   ; 02038568 0200a0e3
	pop      {r3, pc}                 ; 0203856C 0880bde8
.loc_02038570:
	cmp      r3, #0                   ; 02038570 000053e3
	bne      .loc_0203858C            ; 02038574 0400001a
	; string "Invalid message."
	ldr      r1, [pc, #0x2c]          ; 02038578 2c109fe5
	bl       Sub_02044AEC             ; 0203857C 5a3100eb
	add      sp, sp, #8               ; 02038580 08d08de2
	mov      r0, #2                   ; 02038584 0200a0e3
	pop      {r3, pc}                 ; 02038588 0880bde8
.loc_0203858C:
	mov      ip, #0                   ; 0203858C 00c0a0e3
	str      ip, [sp]                 ; 02038590 00c08de5
	mov      r2, #1                   ; 02038594 0120a0e3
	str      ip, [sp, #4]             ; 02038598 04c08de5
	bl       Sub_0203A5F8             ; 0203859C 150800eb
	add      sp, sp, #8               ; 020385A0 08d08de2
	pop      {r3, pc}                 ; 020385A4 0880bde8
	; ptr to string "The connection has already been disconnected."
	.word    0x0214CA2C          ; 020385A8
	; ptr to string "Invalid message."
	.word    0x0214CB20          ; 020385AC


WifiNet_020385B0::
; References strings: "No callback." | "The connection has already been disconne"
; arm at 0x020385B0, 0xB4 bytes, class: wifi_net
; calls: Sub_02044AEC, WifiNet_0204219C
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020385B0 18402de9
	sub      sp, sp, #0x14            ; 020385B4 14d04de2
	cmp      r0, #0                   ; 020385B8 000050e3
	ldrne    ip, [r0]                 ; 020385BC 00c09015
	cmpne    ip, #0                   ; 020385C0 00005c13
	addeq    sp, sp, #0x14            ; 020385C4 14d08d02
	moveq    r0, #2                   ; 020385C8 0200a003
	popeq    {r3, r4, pc}             ; 020385CC 1880bd08
	ldr      lr, [sp, #0x20]          ; 020385D0 20e09de5
	cmp      lr, #0                   ; 020385D4 00005ee3
	bne      .loc_020385F0            ; 020385D8 0400001a
	; string "No callback."
	ldr      r1, [pc, #0x78]          ; 020385DC 78109fe5
	bl       Sub_02044AEC             ; 020385E0 413100eb
	add      sp, sp, #0x14            ; 020385E4 14d08de2
	mov      r0, #2                   ; 020385E8 0200a0e3
	pop      {r3, r4, pc}             ; 020385EC 1880bde8
.loc_020385F0:
	ldr      r4, [ip, #0x1f4]         ; 020385F0 f4419ce5
	cmp      r4, #4                   ; 020385F4 040054e3
	bne      .loc_02038610            ; 020385F8 0400001a
	; string "The connection has already been disconnected."
	ldr      r1, [pc, #0x5c]          ; 020385FC 5c109fe5
	bl       Sub_02044AEC             ; 02038600 393100eb
	add      sp, sp, #0x14            ; 02038604 14d08de2
	mov      r0, #2                   ; 02038608 0200a0e3
	pop      {r3, r4, pc}             ; 0203860C 1880bde8
.loc_02038610:
	ldr      r4, [ip, #0x108]         ; 02038610 08419ce5
	cmp      r4, #0                   ; 02038614 000054e3
	beq      .loc_02038644            ; 02038618 0900000a
	ldr      r2, [sp, #0x24]          ; 0203861C 24209de5
	add      r1, sp, #8               ; 02038620 08108de2
	mov      r4, #0                   ; 02038624 0040a0e3
	str      r4, [r1]                 ; 02038628 004081e5
	str      r4, [r1, #4]             ; 0203862C 044081e5
	str      r4, [r1, #8]             ; 02038630 084081e5
	blx      lr                       ; 02038634 3eff2fe1
	add      sp, sp, #0x14            ; 02038638 14d08de2
	mov      r0, r4                   ; 0203863C 0400a0e1
	pop      {r3, r4, pc}             ; 02038640 1880bde8
.loc_02038644:
	ldr      ip, [sp, #0x24]          ; 02038644 24c09de5
	str      lr, [sp]                 ; 02038648 00e08de5
	str      ip, [sp, #4]             ; 0203864C 04c08de5
	bl       WifiNet_0204219C         ; 02038650 d12600eb
	add      sp, sp, #0x14            ; 02038654 14d08de2
	pop      {r3, r4, pc}             ; 02038658 1880bde8
	; ptr to string "No callback."
	.word    0x0214CA18          ; 0203865C
	; ptr to string "The connection has already been disconnected."
	.word    0x0214CA2C          ; 02038660


Sub_02038664::
; Contains a loop
; arm at 0x02038664, 0x124 bytes
; calls: Sub_02035FB4, Sub_0201C62C, Sub_02041640, Sub_02035FE4, Sub_020387E0, Sub_02038788, Thunk_020358AC, Timer_020358B4 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02038664 f8432de9
	ldr      r4, [pc, #0x114]         ; 02038668 14419fe5
	mov      sb, r0                   ; 0203866C 0090a0e1
	mov      r5, #0                   ; 02038670 0050a0e3
	mov      r0, r4                   ; 02038674 0400a0e1
	str      r5, [sb]                 ; 02038678 005089e5
	mov      r8, r1                   ; 0203867C 0180a0e1
	mov      r7, r2                   ; 02038680 0270a0e1
	mov      r6, r3                   ; 02038684 0360a0e1
	bl       Sub_02035FB4             ; 02038688 49f6ffeb
	str      r0, [sp]                 ; 0203868C 00008de5
	cmp      r0, #0                   ; 02038690 000050e3
	moveq    r0, #1                   ; 02038694 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02038698 f883bd08
	mov      r1, r5                   ; 0203869C 0510a0e1
	mov      r2, r4                   ; 020386A0 0420a0e1
	bl       Sub_0201C62C             ; 020386A4 e08fffeb
	ldr      r0, [sp]                 ; 020386A8 00009de5
	mov      r4, #1                   ; 020386AC 0140a0e3
	strb     r5, [r0]                 ; 020386B0 0050c0e5
	ldr      r1, [sp]                 ; 020386B4 00109de5
	add      r0, sp, #0               ; 020386B8 00008de2
	str      r5, [r1, #0x5b8]         ; 020386BC b85581e5
	ldr      r1, [sp]                 ; 020386C0 00109de5
	str      r4, [r1, #0x100]         ; 020386C4 004181e5
	ldr      r1, [sp]                 ; 020386C8 00109de5
	str      r5, [r1, #0x104]         ; 020386CC 045181e5
	ldr      r1, [sp]                 ; 020386D0 00109de5
	str      r5, [r1, #0x108]         ; 020386D4 085181e5
	ldr      r1, [sp]                 ; 020386D8 00109de5
	str      r5, [r1, #0x10c]         ; 020386DC 0c5181e5
	ldr      r1, [sp]                 ; 020386E0 00109de5
	str      r8, [r1, #0x608]         ; 020386E4 088681e5
	ldr      r1, [sp]                 ; 020386E8 00109de5
	str      r7, [r1, #0x60c]         ; 020386EC 0c7681e5
	ldr      r1, [sp]                 ; 020386F0 00109de5
	str      r6, [r1, #0x1a4]         ; 020386F4 a46181e5
	bl       Sub_02041640             ; 020386F8 d02300eb
	cmp      r0, #0                   ; 020386FC 000050e3
	bne      .loc_02038714            ; 02038700 0300001a
	ldr      r0, [sp]                 ; 02038704 00009de5
	bl       Sub_02035FE4             ; 02038708 35f6ffeb
	mov      r0, r4                   ; 0203870C 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02038710 f883bde8
.loc_02038714:
	ldr      r0, [sp]                 ; 02038714 00009de5
	mov      r4, r5                   ; 02038718 0540a0e1
	str      r5, [r0, #0x5c0]         ; 0203871C c05580e5
.loc_02038720:
	ldr      r0, [sp]                 ; 02038720 00009de5
	add      r0, r0, r5, lsl #3       ; 02038724 850180e0
	str      r4, [r0, #0x1a8]         ; 02038728 a84180e5
	ldr      r0, [sp]                 ; 0203872C 00009de5
	add      r0, r0, r5, lsl #3       ; 02038730 850180e0
	add      r5, r5, #1               ; 02038734 015085e2
	str      r4, [r0, #0x1ac]         ; 02038738 ac4180e5
	cmp      r5, #9                   ; 0203873C 090055e3
	blt      .loc_02038720            ; 02038740 f6ffffba
	add      r6, sp, #0               ; 02038744 00608de2
	mov      r0, r6                   ; 02038748 0600a0e1
	bl       Sub_020387E0             ; 0203874C 230000eb
	movs     r5, r0                   ; 02038750 0050b0e1
	beq      .loc_02038768            ; 02038754 0300000a
	mov      r0, r6                   ; 02038758 0600a0e1
	bl       Sub_02038788             ; 0203875C 090000eb
	mov      r0, r5                   ; 02038760 0500a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02038764 f883bde8
.loc_02038768:
	bl       Thunk_020358AC           ; 02038768 4ff4ffeb
	bl       Timer_020358B4           ; 0203876C 50f4ffeb
	bl       Thunk_0201E944           ; 02038770 7398ffeb
	ldr      r1, [sp]                 ; 02038774 00109de5
	mov      r0, r4                   ; 02038778 0400a0e1
	str      r1, [sb]                 ; 0203877C 001089e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02038780 f883bde8
	.word    0x00000634          ; 02038784


Sub_02038788::
; General logic (not yet identified)
; arm at 0x02038788, 0x38 bytes
; calls: Gamespy_0203D380, Sub_0203F374, Sub_020340A4, Sub_02035FE4
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02038788 38402de9
	mov      r5, r0                   ; 0203878C 0050a0e1
	ldr      r4, [r5]                 ; 02038790 004095e5
	mov      r1, #1                   ; 02038794 0110a0e3
	bl       Gamespy_0203D380         ; 02038798 f81200eb
	mov      r0, r5                   ; 0203879C 0500a0e1
	bl       Sub_0203F374             ; 020387A0 f31a00eb
	ldr      r0, [r4, #0x5c8]         ; 020387A4 c80594e5
	bl       Sub_020340A4             ; 020387A8 3deeffeb
	mov      r0, r4                   ; 020387AC 0400a0e1
	bl       Sub_02035FE4             ; 020387B0 0bf6ffeb
	mov      r0, #0                   ; 020387B4 0000a0e3
	str      r0, [r5]                 ; 020387B8 000085e5
	pop      {r3, r4, r5, pc}         ; 020387BC 3880bde8


Sub_020387C0::
; Leaf function (calls nothing)
; arm at 0x020387C0, 0x20 bytes
; called from 0 known site(s)
	.arm
	mov      r0, #0                   ; 020387C0 0000a0e3
	str      r0, [r1, #8]             ; 020387C4 080081e5
	str      r0, [r1, #0xc]           ; 020387C8 0c0081e5
	str      r0, [r1, #0x14]          ; 020387CC 140081e5
	str      r0, [r1, #0x18]          ; 020387D0 180081e5
	str      r0, [r1, #0x1c]          ; 020387D4 1c0081e5
	mov      r0, #1                   ; 020387D8 0100a0e3
	bx       lr                       ; 020387DC 1eff2fe1


Sub_020387E0::
; Contains a loop
; arm at 0x020387E0, 0x21C bytes
; calls: Sub_02035FE4, Sub_0203F374, Sub_0203F328, Sub_02038788, Sub_0203FD6C, Sub_02041B18
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020387E0 78402de9
	sub      sp, sp, #4               ; 020387E4 04d04de2
	mov      r5, r0                   ; 020387E8 0050a0e1
	ldr      r0, [r5]                 ; 020387EC 000095e5
	mov      r4, #0                   ; 020387F0 0040a0e3
	str      r0, [sp]                 ; 020387F4 00008de5
	strb     r4, [r0, #0x110]         ; 020387F8 1041c0e5
	ldr      r0, [sp]                 ; 020387FC 00009de5
	sub      r1, r4, #1               ; 02038800 011044e2
	strb     r4, [r0, #0x12f]         ; 02038804 2f41c0e5
	ldr      r0, [sp]                 ; 02038808 00009de5
	strb     r4, [r0, #0x144]         ; 0203880C 4441c0e5
	ldr      r0, [sp]                 ; 02038810 00009de5
	str      r1, [r0, #0x1f0]         ; 02038814 f01180e5
	ldr      r0, [sp]                 ; 02038818 00009de5
	str      r4, [r0, #0x1f4]         ; 0203881C f44180e5
	ldr      r0, [sp]                 ; 02038820 00009de5
	str      r4, [r0, #0x200]         ; 02038824 004280e5
	ldr      r0, [sp]                 ; 02038828 00009de5
	str      r4, [r0, #0x204]         ; 0203882C 044280e5
	ldr      r0, [sp]                 ; 02038830 00009de5
	str      r4, [r0, #0x1fc]         ; 02038834 fc4180e5
	ldr      r0, [sp]                 ; 02038838 00009de5
	ldr      r0, [r0, #0x1f8]         ; 0203883C f80190e5
	bl       Sub_02035FE4             ; 02038840 e7f5ffeb
	ldr      r0, [sp]                 ; 02038844 00009de5
	str      r4, [r0, #0x1f8]         ; 02038848 f84180e5
	ldr      r0, [sp]                 ; 0203884C 00009de5
	str      r4, [r0, #0x1f8]         ; 02038850 f84180e5
	ldr      r0, [sp]                 ; 02038854 00009de5
	str      r4, [r0, #0x20c]         ; 02038858 0c4280e5
	ldr      r0, [sp]                 ; 0203885C 00009de5
	ldr      r0, [r0, #0x208]         ; 02038860 080290e5
	bl       Sub_02035FE4             ; 02038864 def5ffeb
	ldr      r0, [sp]                 ; 02038868 00009de5
	str      r4, [r0, #0x208]         ; 0203886C 084280e5
	ldr      r0, [sp]                 ; 02038870 00009de5
	str      r4, [r0, #0x208]         ; 02038874 084280e5
	ldr      r0, [sp]                 ; 02038878 00009de5
	str      r4, [r0, #0x218]         ; 0203887C 184280e5
	ldr      r0, [sp]                 ; 02038880 00009de5
	str      r4, [r0, #0x21c]         ; 02038884 1c4280e5
	ldr      r0, [sp]                 ; 02038888 00009de5
	str      r4, [r0, #0x214]         ; 0203888C 144280e5
	ldr      r0, [sp]                 ; 02038890 00009de5
	ldr      r0, [r0, #0x210]         ; 02038894 100290e5
	bl       Sub_02035FE4             ; 02038898 d1f5ffeb
	ldr      r0, [sp]                 ; 0203889C 00009de5
	str      r4, [r0, #0x210]         ; 020388A0 104280e5
	ldr      r0, [sp]                 ; 020388A4 00009de5
	str      r4, [r0, #0x210]         ; 020388A8 104280e5
	ldr      r0, [sp]                 ; 020388AC 00009de5
	str      r4, [r0, #0x5e8]         ; 020388B0 e84580e5
	ldr      r0, [sp]                 ; 020388B4 00009de5
	str      r4, [r0, #0x5ec]         ; 020388B8 ec4580e5
	ldr      r0, [sp]                 ; 020388BC 00009de5
	str      r4, [r0, #0x5e4]         ; 020388C0 e44580e5
	ldr      r0, [sp]                 ; 020388C4 00009de5
	ldr      r0, [r0, #0x5e0]         ; 020388C8 e00590e5
	bl       Sub_02035FE4             ; 020388CC c4f5ffeb
	ldr      r0, [sp]                 ; 020388D0 00009de5
	str      r4, [r0, #0x5e0]         ; 020388D4 e04580e5
	ldr      r0, [sp]                 ; 020388D8 00009de5
	str      r4, [r0, #0x5e0]         ; 020388DC e04580e5
	ldr      r0, [sp]                 ; 020388E0 00009de5
	str      r4, [r0, #0x5f8]         ; 020388E4 f84580e5
	ldr      r0, [sp]                 ; 020388E8 00009de5
	str      r4, [r0, #0x5fc]         ; 020388EC fc4580e5
	ldr      r0, [sp]                 ; 020388F0 00009de5
	str      r4, [r0, #0x5f4]         ; 020388F4 f44580e5
	ldr      r0, [sp]                 ; 020388F8 00009de5
	ldr      r0, [r0, #0x5f0]         ; 020388FC f00590e5
	bl       Sub_02035FE4             ; 02038900 b7f5ffeb
	ldr      r1, [sp]                 ; 02038904 00109de5
	mov      r0, r5                   ; 02038908 0500a0e1
	str      r4, [r1, #0x5f0]         ; 0203890C f04581e5
	ldr      r1, [sp]                 ; 02038910 00109de5
	str      r4, [r1, #0x5f0]         ; 02038914 f04581e5
	bl       Sub_0203F374             ; 02038918 951a00eb
	add      r6, sp, #0               ; 0203891C 00608de2
	mov      r0, r6                   ; 02038920 0600a0e1
	bl       Sub_0203F328             ; 02038924 7f1a00eb
	movs     r4, r0                   ; 02038928 0040b0e1
	beq      .loc_02038944            ; 0203892C 0400000a
	mov      r0, r6                   ; 02038930 0600a0e1
	bl       Sub_02038788             ; 02038934 93ffffeb
	add      sp, sp, #4               ; 02038938 04d08de2
	mov      r0, r4                   ; 0203893C 0400a0e1
	pop      {r3, r4, r5, r6, pc}     ; 02038940 7880bde8
.loc_02038944:
	ldr      r0, [sp]                 ; 02038944 00009de5
	mov      r1, #2                   ; 02038948 0210a0e3
	str      r1, [r0, #0x234]         ; 0203894C 341280e5
	ldr      r0, [sp]                 ; 02038950 00009de5
	ldr      r1, [r0, #0x5c4]         ; 02038954 c41590e5
	cmp      r1, #0                   ; 02038958 000051e3
	beq      .loc_02038978            ; 0203895C 0500000a
.loc_02038960:
	mov      r0, r5                   ; 02038960 0500a0e1
	bl       Sub_0203FD6C             ; 02038964 001d00eb
	ldr      r0, [sp]                 ; 02038968 00009de5
	ldr      r1, [r0, #0x5c4]         ; 0203896C c41590e5
	cmp      r1, #0                   ; 02038970 000051e3
	bne      .loc_02038960            ; 02038974 f9ffff1a
.loc_02038978:
	mov      r4, #0                   ; 02038978 0040a0e3
	str      r4, [r0, #0x5c4]         ; 0203897C c44580e5
	ldr      r3, [sp]                 ; 02038980 00309de5
	; func pointer
	ldr      r1, [pc, #0x6c]          ; 02038984 6c109fe5
	mov      r0, r5                   ; 02038988 0500a0e1
	mov      r2, r4                   ; 0203898C 0420a0e1
	str      r4, [r3, #0x5d0]         ; 02038990 d04583e5
	bl       Sub_02041B18             ; 02038994 5f2400eb
	ldr      r0, [sp]                 ; 02038998 00009de5
	sub      r2, r4, #1               ; 0203899C 012044e2
	str      r4, [r0, #0x19c]         ; 020389A0 9c4180e5
	ldr      r1, [sp]                 ; 020389A4 00109de5
	mov      r0, r4                   ; 020389A8 0400a0e1
	str      r4, [r1, #0x1a0]         ; 020389AC a04181e5
	ldr      r1, [sp]                 ; 020389B0 00109de5
	str      r4, [r1, #0x198]         ; 020389B4 984181e5
	ldr      r1, [sp]                 ; 020389B8 00109de5
	str      r4, [r1, #0x238]         ; 020389BC 384281e5
	ldr      r1, [sp]                 ; 020389C0 00109de5
	str      r4, [r1, #0x5bc]         ; 020389C4 bc4581e5
	ldr      r1, [sp]                 ; 020389C8 00109de5
	str      r4, [r1, #0x5d4]         ; 020389CC d44581e5
	ldr      r1, [sp]                 ; 020389D0 00109de5
	str      r2, [r1, #0x23c]         ; 020389D4 3c2281e5
	ldr      r1, [sp]                 ; 020389D8 00109de5
	strb     r4, [r1, #0x3b8]         ; 020389DC b843c1e5
	ldr      r1, [sp]                 ; 020389E0 00109de5
	strb     r4, [r1, #0x4b8]         ; 020389E4 b844c1e5
	ldr      r1, [sp]                 ; 020389E8 00109de5
	str      r4, [r1, #0x630]         ; 020389EC 304681e5
	add      sp, sp, #4               ; 020389F0 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020389F4 7880bde8
	; func pointer -> Sub_020387C0
	.word    0x020387C0          ; 020389F8

