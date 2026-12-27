; display/display_020E64B0.s  0x020E64B0-0x020EB978  (display)
; Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. Categories are heuristic.

	.text


Display_020E64B0::
; General logic (not yet identified)
; arm at 0x020E64B0, 0x6C bytes, class: display
; calls: ModeChange, ResourceRefAcquire, Memset_020CA784, MsgCopyStringPack1
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020E64B0 70402de9
	mov      r6, #8                   ; 020E64B4 0860a0e3
	mov      r0, r6                   ; 020E64B8 0600a0e1
	bl       ModeChange               ; 020E64BC 9275feeb
	mov      r4, #0                   ; 020E64C0 0040a0e3
	mov      r0, r4                   ; 020E64C4 0400a0e1
	bl       ResourceRefAcquire       ; 020E64C8 178afeeb
	ldr      r5, [pc, #0x44]          ; 020E64CC 44509fe5
	mov      r0, r4                   ; 020E64D0 0400a0e1
	ldr      r2, [r5]                 ; 020E64D4 002095e5
	mov      r1, r6                   ; 020E64D8 0610a0e1
	ldr      r2, [r2, #0x1c]          ; 020E64DC 1c2092e5
	bl       Memset_020CA784          ; 020E64E0 a790ffeb
	ldr      r1, [r5]                 ; 020E64E4 001095e5
	mov      r0, #6                   ; 020E64E8 0600a0e3
	ldr      r1, [r1, #0x1c]          ; 020E64EC 1c1091e5
	mov      r2, r0                   ; 020E64F0 0020a0e1
	add      r1, r1, #0x6e            ; 020E64F4 6e1081e2
	add      r1, r1, #0x400           ; 020E64F8 011b81e2
	bl       MsgCopyStringPack1       ; 020E64FC 1c94ffeb
	str      r4, [r5, #8]             ; 020E6500 084085e5
	str      r4, [r5, #0xc]           ; 020E6504 0c4085e5
	ldr      r0, [r5]                 ; 020E6508 000095e5
	ldr      r0, [r0, #0x1c]          ; 020E650C 1c0090e5
	str      r4, [r0, #0x948]         ; 020E6510 484980e5
	pop      {r4, r5, r6, pc}         ; 020E6514 7080bde8
	.word    0x0223B42C          ; 020E6518


Sub_020E651C::
; General logic (not yet identified)
; arm at 0x020E651C, 0x6C bytes
; calls: Sub_020E9AF0, Sub_020CA888, ResourceRefRelease, Display_02083B54, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020E651C 38402de9
	bl       Sub_020E9AF0             ; 020E6520 720d00eb
	ldr      r4, [pc, #0x54]          ; 020E6524 54409fe5
	mov      r5, #0                   ; 020E6528 0050a0e3
	ldr      r1, [r4]                 ; 020E652C 001094e5
	mov      r0, r5                   ; 020E6530 0500a0e1
	ldr      r2, [r1, #0x1c]          ; 020E6534 1c2091e5
	mov      r1, #8                   ; 020E6538 0810a0e3
	bl       Sub_020CA888             ; 020E653C d190ffeb
	mov      r0, r5                   ; 020E6540 0500a0e1
	bl       ResourceRefRelease       ; 020E6544 168afeeb
	bl       Display_02083B54         ; 020E6548 8175feeb
	ldr      r0, [r4]                 ; 020E654C 000094e5
	ldr      r4, [r0, #0x1c]          ; 020E6550 1c4090e5
	cmp      r4, #0                   ; 020E6554 000054e3
	beq      .loc_020E6560            ; 020E6558 0000000a
	bl       AllocCountDec            ; 020E655C f34efeeb
.loc_020E6560:
	ldr      r0, [pc, #0x1c]          ; 020E6560 1c009fe5
	mov      r1, r4                   ; 020E6564 0410a0e1
	ldr      r0, [r0]                 ; 020E6568 000090e5
	bl       HeapFree                 ; 020E656C 6208fdeb
	ldr      r0, [pc, #8]             ; 020E6570 08009fe5
	mov      r1, #0                   ; 020E6574 0010a0e3
	str      r1, [r0]                 ; 020E6578 001080e5
	pop      {r3, r4, r5, pc}         ; 020E657C 3880bde8
	.word    0x0223B42C          ; 020E6580
	.word    0x02173614          ; 020E6584


Sub_020E6588::
; General logic (not yet identified)
; arm at 0x020E6588, 0x20C bytes
; calls: Sub_020E30A4, Sub_020CB68C, Sub_020EA1E0, Sub_020E2FAC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020E6588 70402de9
	mov      r5, #0                   ; 020E658C 0050a0e3
	mov      r6, r0                   ; 020E6590 0060a0e1
	mov      r2, r5                   ; 020E6594 0520a0e1
	mov      r0, #0x400               ; 020E6598 010ba0e3
	ldr      r4, [pc, #0x1ec]         ; 020E659C ec419fe5
	bl       Sub_020E30A4             ; 020E65A0 bff2ffeb
	cmp      r6, #7                   ; 020E65A4 070056e3
	addls    pc, pc, r6, lsl #2       ; 020E65A8 06f18f90
	pop      {r4, r5, r6, pc}         ; 020E65AC 7080bde8
.loc_020E65B0:
	b        .loc_020E65D0            ; 020E65B0 060000ea
.loc_020E65B4:
	b        .loc_020E6608            ; 020E65B4 130000ea
.loc_020E65B8:
	b        .loc_020E6640            ; 020E65B8 200000ea
.loc_020E65BC:
	b        .loc_020E6678            ; 020E65BC 2d0000ea
.loc_020E65C0:
	b        .loc_020E66B0            ; 020E65C0 3a0000ea
.loc_020E65C4:
	b        .loc_020E66E8            ; 020E65C4 470000ea
.loc_020E65C8:
	b        .loc_020E6720            ; 020E65C8 540000ea
.loc_020E65CC:
	b        .loc_020E6758            ; 020E65CC 610000ea
.loc_020E65D0:
	ldr      r1, [r4]                 ; 020E65D0 001094e5
	mov      r0, r5                   ; 020E65D4 0500a0e1
	ldr      r1, [r1, #0x1c]          ; 020E65D8 1c1091e5
	add      r1, r1, #0x6e            ; 020E65DC 6e1081e2
	add      r1, r1, #0x400           ; 020E65E0 011b81e2
	bl       Sub_020CB68C             ; 020E65E4 2894ffeb
	ldr      r0, [r4]                 ; 020E65E8 000094e5
	ldr      r0, [r0, #0x1c]          ; 020E65EC 1c0090e5
	add      r0, r0, #0x6e            ; 020E65F0 6e0080e2
	add      r0, r0, #0x400           ; 020E65F4 010b80e2
	bl       Sub_020EA1E0             ; 020E65F8 f80e00eb
	mov      r0, #1                   ; 020E65FC 0100a0e3
	bl       Sub_020E2FAC             ; 020E6600 69f2ffeb
	pop      {r4, r5, r6, pc}         ; 020E6604 7080bde8
.loc_020E6608:
	ldr      r1, [r4]                 ; 020E6608 001094e5
	mov      r0, #1                   ; 020E660C 0100a0e3
	ldr      r1, [r1, #0x1c]          ; 020E6610 1c1091e5
	add      r1, r1, #0x6e            ; 020E6614 6e1081e2
	add      r1, r1, #0x400           ; 020E6618 011b81e2
	bl       Sub_020CB68C             ; 020E661C 1a94ffeb
	mov      r0, #2                   ; 020E6620 0200a0e3
	bl       Sub_020E2FAC             ; 020E6624 60f2ffeb
	ldr      r0, [r4]                 ; 020E6628 000094e5
	ldr      r0, [r0, #0x1c]          ; 020E662C 1c0090e5
	add      r0, r0, #0x6e            ; 020E6630 6e0080e2
	add      r0, r0, #0x400           ; 020E6634 010b80e2
	bl       Sub_020EA1E0             ; 020E6638 e80e00eb
	pop      {r4, r5, r6, pc}         ; 020E663C 7080bde8
.loc_020E6640:
	ldr      r1, [r4]                 ; 020E6640 001094e5
	mov      r0, #2                   ; 020E6644 0200a0e3
	ldr      r1, [r1, #0x1c]          ; 020E6648 1c1091e5
	add      r1, r1, #0x6e            ; 020E664C 6e1081e2
	add      r1, r1, #0x400           ; 020E6650 011b81e2
	bl       Sub_020CB68C             ; 020E6654 0c94ffeb
	mov      r0, #4                   ; 020E6658 0400a0e3
	bl       Sub_020E2FAC             ; 020E665C 52f2ffeb
	ldr      r0, [r4]                 ; 020E6660 000094e5
	ldr      r0, [r0, #0x1c]          ; 020E6664 1c0090e5
	add      r0, r0, #0x6e            ; 020E6668 6e0080e2
	add      r0, r0, #0x400           ; 020E666C 010b80e2
	bl       Sub_020EA1E0             ; 020E6670 da0e00eb
	pop      {r4, r5, r6, pc}         ; 020E6674 7080bde8
.loc_020E6678:
	ldr      r1, [r4]                 ; 020E6678 001094e5
	mov      r0, #3                   ; 020E667C 0300a0e3
	ldr      r1, [r1, #0x1c]          ; 020E6680 1c1091e5
	add      r1, r1, #0x6e            ; 020E6684 6e1081e2
	add      r1, r1, #0x400           ; 020E6688 011b81e2
	bl       Sub_020CB68C             ; 020E668C fe93ffeb
	mov      r0, #8                   ; 020E6690 0800a0e3
	bl       Sub_020E2FAC             ; 020E6694 44f2ffeb
	ldr      r0, [r4]                 ; 020E6698 000094e5
	ldr      r0, [r0, #0x1c]          ; 020E669C 1c0090e5
	add      r0, r0, #0x6e            ; 020E66A0 6e0080e2
	add      r0, r0, #0x400           ; 020E66A4 010b80e2
	bl       Sub_020EA1E0             ; 020E66A8 cc0e00eb
	pop      {r4, r5, r6, pc}         ; 020E66AC 7080bde8
.loc_020E66B0:
	ldr      r1, [r4]                 ; 020E66B0 001094e5
	mov      r0, #4                   ; 020E66B4 0400a0e3
	ldr      r1, [r1, #0x1c]          ; 020E66B8 1c1091e5
	add      r1, r1, #0x6e            ; 020E66BC 6e1081e2
	add      r1, r1, #0x400           ; 020E66C0 011b81e2
	bl       Sub_020CB68C             ; 020E66C4 f093ffeb
	mov      r0, #0x10                ; 020E66C8 1000a0e3
	bl       Sub_020E2FAC             ; 020E66CC 36f2ffeb
	ldr      r0, [r4]                 ; 020E66D0 000094e5
	ldr      r0, [r0, #0x1c]          ; 020E66D4 1c0090e5
	add      r0, r0, #0x6e            ; 020E66D8 6e0080e2
	add      r0, r0, #0x400           ; 020E66DC 010b80e2
	bl       Sub_020EA1E0             ; 020E66E0 be0e00eb
	pop      {r4, r5, r6, pc}         ; 020E66E4 7080bde8
.loc_020E66E8:
	ldr      r1, [r4]                 ; 020E66E8 001094e5
	mov      r0, #5                   ; 020E66EC 0500a0e3
	ldr      r1, [r1, #0x1c]          ; 020E66F0 1c1091e5
	add      r1, r1, #0x6e            ; 020E66F4 6e1081e2
	add      r1, r1, #0x400           ; 020E66F8 011b81e2
	bl       Sub_020CB68C             ; 020E66FC e293ffeb
	ldr      r0, [r4]                 ; 020E6700 000094e5
	ldr      r0, [r0, #0x1c]          ; 020E6704 1c0090e5
	add      r0, r0, #0x6e            ; 020E6708 6e0080e2
	add      r0, r0, #0x400           ; 020E670C 010b80e2
	bl       Sub_020EA1E0             ; 020E6710 b20e00eb
	mov      r0, #0x20                ; 020E6714 2000a0e3
	bl       Sub_020E2FAC             ; 020E6718 23f2ffeb
	pop      {r4, r5, r6, pc}         ; 020E671C 7080bde8
.loc_020E6720:
	ldr      r1, [r4]                 ; 020E6720 001094e5
	mov      r0, #6                   ; 020E6724 0600a0e3
	ldr      r1, [r1, #0x1c]          ; 020E6728 1c1091e5
	add      r1, r1, #0x6e            ; 020E672C 6e1081e2
	add      r1, r1, #0x400           ; 020E6730 011b81e2
	bl       Sub_020CB68C             ; 020E6734 d493ffeb
	ldr      r0, [r4]                 ; 020E6738 000094e5
	ldr      r0, [r0, #0x1c]          ; 020E673C 1c0090e5
	add      r0, r0, #0x6e            ; 020E6740 6e0080e2
	add      r0, r0, #0x400           ; 020E6744 010b80e2
	bl       Sub_020EA1E0             ; 020E6748 a40e00eb
	mov      r0, #0x40                ; 020E674C 4000a0e3
	bl       Sub_020E2FAC             ; 020E6750 15f2ffeb
	pop      {r4, r5, r6, pc}         ; 020E6754 7080bde8
.loc_020E6758:
	ldr      r1, [r4]                 ; 020E6758 001094e5
	mov      r0, #7                   ; 020E675C 0700a0e3
	ldr      r1, [r1, #0x1c]          ; 020E6760 1c1091e5
	add      r1, r1, #0x6e            ; 020E6764 6e1081e2
	add      r1, r1, #0x400           ; 020E6768 011b81e2
	bl       Sub_020CB68C             ; 020E676C c693ffeb
	ldr      r0, [r4]                 ; 020E6770 000094e5
	ldr      r0, [r0, #0x1c]          ; 020E6774 1c0090e5
	add      r0, r0, #0x6e            ; 020E6778 6e0080e2
	add      r0, r0, #0x400           ; 020E677C 010b80e2
	bl       Sub_020EA1E0             ; 020E6780 960e00eb
	mov      r0, #0x7f                ; 020E6784 7f00a0e3
	bl       Sub_020E2FAC             ; 020E6788 07f2ffeb
	pop      {r4, r5, r6, pc}         ; 020E678C 7080bde8
	.word    0x0223B42C          ; 020E6790


Sub_020E6794::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020E6794, 0xBC bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020E6794 08402de9
	cmp      r0, #0                   ; 020E6798 000050e3
	mov      r3, #1                   ; 020E679C 0130a0e3
	bne      .loc_020E67F8            ; 020E67A0 1400001a
	ldr      r2, [pc, #0xa0]          ; 020E67A4 a0209fe5
	mov      ip, #7                   ; 020E67A8 07c0a0e3
.loc_020E67AC:
	ldr      r0, [r2]                 ; 020E67AC 000092e5
	ldr      r0, [r0, #0x1c]          ; 020E67B0 1c0090e5
	add      r0, r0, #0x700           ; 020E67B4 070c80e2
	ldrsh    lr, [r0, #0x96]          ; 020E67B8 f6e9d0e1
	sub      lr, lr, #1               ; 020E67BC 01e04ee2
	strh     lr, [r0, #0x96]          ; 020E67C0 b6e9c0e1
	ldr      r0, [r2]                 ; 020E67C4 000092e5
	ldr      r0, [r0, #0x1c]          ; 020E67C8 1c0090e5
	add      r0, r0, #0x700           ; 020E67CC 070c80e2
	ldrsh    lr, [r0, #0x96]          ; 020E67D0 f6e9d0e1
	cmp      lr, #0                   ; 020E67D4 00005ee3
	strhlt   ip, [r0, #0x96]          ; 020E67D8 b6c9c0b1
	ldr      r0, [r2]                 ; 020E67DC 000092e5
	ldr      r0, [r0, #0x1c]          ; 020E67E0 1c0090e5
	add      r0, r0, #0x700           ; 020E67E4 070c80e2
	ldrsh    r0, [r0, #0x96]          ; 020E67E8 f609d0e1
	tst      r1, r3, lsl r0           ; 020E67EC 130011e1
	beq      .loc_020E67AC            ; 020E67F0 edffff0a
	pop      {r3, pc}                 ; 020E67F4 0880bde8
.loc_020E67F8:
	ldr      r2, [pc, #0x4c]          ; 020E67F8 4c209fe5
	mov      ip, #0                   ; 020E67FC 00c0a0e3
.loc_020E6800:
	ldr      r0, [r2]                 ; 020E6800 000092e5
	ldr      r0, [r0, #0x1c]          ; 020E6804 1c0090e5
	add      r0, r0, #0x700           ; 020E6808 070c80e2
	ldrsh    lr, [r0, #0x96]          ; 020E680C f6e9d0e1
	add      lr, lr, #1               ; 020E6810 01e08ee2
	strh     lr, [r0, #0x96]          ; 020E6814 b6e9c0e1
	ldr      r0, [r2]                 ; 020E6818 000092e5
	ldr      r0, [r0, #0x1c]          ; 020E681C 1c0090e5
	add      r0, r0, #0x700           ; 020E6820 070c80e2
	ldrsh    lr, [r0, #0x96]          ; 020E6824 f6e9d0e1
	cmp      lr, #7                   ; 020E6828 07005ee3
	strhgt   ip, [r0, #0x96]          ; 020E682C b6c9c0c1
	ldr      r0, [r2]                 ; 020E6830 000092e5
	ldr      r0, [r0, #0x1c]          ; 020E6834 1c0090e5
	add      r0, r0, #0x700           ; 020E6838 070c80e2
	ldrsh    r0, [r0, #0x96]          ; 020E683C f609d0e1
	tst      r1, r3, lsl r0           ; 020E6840 130011e1
	beq      .loc_020E6800            ; 020E6844 edffff0a
	pop      {r3, pc}                 ; 020E6848 0880bde8
	.word    0x0223B42C          ; 020E684C


Sub_020E6850::
; General logic (not yet identified)
; arm at 0x020E6850, 0x230 bytes
; calls: Sub_020E2E8C, SaveDigimonFindSlot, SaveDigimonGet, Strcpy, MsgCopyStringPack1, MsgWindowOpen
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020E6850 f8402de9
	sub      sp, sp, #0x60            ; 020E6854 60d04de2
	bl       Sub_020E2E8C             ; 020E6858 8bf1ffeb
	cmp      r1, #0                   ; 020E685C 000051e3
	cmpeq    r0, #0                   ; 020E6860 00005003
	mov      r7, #0                   ; 020E6864 0070a0e3
	addeq    sp, sp, #0x60            ; 020E6868 60d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020E686C f880bd08
	bl       SaveDigimonFindSlot      ; 020E6870 621dffeb
	bl       SaveDigimonGet           ; 020E6874 7a1dffeb
	mov      r5, #6                   ; 020E6878 0650a0e3
	ldr      r4, [pc, #0x1f4]         ; 020E687C f4419fe5
	sub      r1, r7, #1               ; 020E6880 011047e2
	str      r1, [sp, #0x1c]          ; 020E6884 1c108de5
	ldr      r3, [r4]                 ; 020E6888 003094e5
	str      r7, [sp, #0x14]          ; 020E688C 14708de5
	str      r7, [sp, #0x18]          ; 020E6890 18708de5
	strb     r5, [sp, #0x22]          ; 020E6894 2250cde5
	strb     r5, [sp, #0x21]          ; 020E6898 2150cde5
	strb     r5, [sp, #0x20]          ; 020E689C 2050cde5
	str      r7, [sp, #0x28]          ; 020E68A0 28708de5
	mov      r6, r0                   ; 020E68A4 0060a0e1
	ldr      r0, [r3, #0x1c]          ; 020E68A8 1c0093e5
	ldr      r1, [pc, #0x1c8]         ; 020E68AC c8119fe5
	add      r2, r0, #0x164           ; 020E68B0 592f80e2
	mov      r0, #3                   ; 020E68B4 0300a0e3
	str      r1, [sp, #0x3c]          ; 020E68B8 3c108de5
	str      r2, [sp, #0x38]          ; 020E68BC 38208de5
	str      r0, [sp, #0x2c]          ; 020E68C0 2c008de5
	ldr      r0, [r3, #0x1c]          ; 020E68C4 1c0093e5
	add      r1, r6, #0xe             ; 020E68C8 0e1086e2
	add      r0, r0, #0x6e            ; 020E68CC 6e0080e2
	add      r0, r0, #0x100           ; 020E68D0 010c80e2
	bl       Strcpy                   ; 020E68D4 d8d0fceb
	ldr      r0, [r6, #0x24]          ; 020E68D8 240096e5
	tst      r0, #0xc                 ; 020E68DC 0c0010e3
	beq      .loc_020E6930            ; 020E68E0 1200000a
	ldr      r0, [r4]                 ; 020E68E4 000094e5
	mov      r2, r5                   ; 020E68E8 0520a0e1
	ldr      r1, [r0, #0x1c]          ; 020E68EC 1c1090e5
	mov      r0, #0x11                ; 020E68F0 1100a0e3
	add      r1, r1, #0xee            ; 020E68F4 ee1081e2
	add      r1, r1, #0x100           ; 020E68F8 011c81e2
	bl       MsgCopyStringPack1       ; 020E68FC 1c93ffeb
	ldr      r0, [r4]                 ; 020E6900 000094e5
	mov      r2, r5                   ; 020E6904 0520a0e1
	ldr      r1, [r0, #0x1c]          ; 020E6908 1c1090e5
	mov      r0, #0x12                ; 020E690C 1200a0e3
	add      r1, r1, #0x6e            ; 020E6910 6e1081e2
	add      r1, r1, #0x200           ; 020E6914 021c81e2
	bl       MsgCopyStringPack1       ; 020E6918 1593ffeb
	ldr      r0, [r4]                 ; 020E691C 000094e5
	mov      r2, r5                   ; 020E6920 0520a0e1
	ldr      r1, [r0, #0x1c]          ; 020E6924 1c1090e5
	mov      r0, #0x15                ; 020E6928 1500a0e3
	b        .loc_020E69BC            ; 020E692C 220000ea
.loc_020E6930:
	ldrsh    r0, [r6, #0xc]           ; 020E6930 fc00d6e1
	mov      r2, r5                   ; 020E6934 0520a0e1
	cmp      r0, #0x36                ; 020E6938 360050e3
	ldr      r0, [r4]                 ; 020E693C 000094e5
	ldr      r1, [r0, #0x1c]          ; 020E6940 1c1090e5
	mov      r0, #0x11                ; 020E6944 1100a0e3
	add      r1, r1, #0xee            ; 020E6948 ee1081e2
	bge      .loc_020E6988            ; 020E694C 0d0000aa
	add      r1, r1, #0x100           ; 020E6950 011c81e2
	bl       MsgCopyStringPack1       ; 020E6954 0693ffeb
	ldr      r0, [r4]                 ; 020E6958 000094e5
	mov      r2, r5                   ; 020E695C 0520a0e1
	ldr      r1, [r0, #0x1c]          ; 020E6960 1c1090e5
	mov      r0, #0x12                ; 020E6964 1200a0e3
	add      r1, r1, #0x6e            ; 020E6968 6e1081e2
	add      r1, r1, #0x200           ; 020E696C 021c81e2
	bl       MsgCopyStringPack1       ; 020E6970 ff92ffeb
	ldr      r0, [r4]                 ; 020E6974 000094e5
	mov      r2, r5                   ; 020E6978 0520a0e1
	ldr      r1, [r0, #0x1c]          ; 020E697C 1c1090e5
	mov      r0, #0x14                ; 020E6980 1400a0e3
	b        .loc_020E69BC            ; 020E6984 0c0000ea
.loc_020E6988:
	add      r1, r1, #0x100           ; 020E6988 011c81e2
	bl       MsgCopyStringPack1       ; 020E698C f892ffeb
	ldr      r0, [r4]                 ; 020E6990 000094e5
	mov      r2, r5                   ; 020E6994 0520a0e1
	ldr      r1, [r0, #0x1c]          ; 020E6998 1c1090e5
	mov      r0, #0x12                ; 020E699C 1200a0e3
	add      r1, r1, #0x6e            ; 020E69A0 6e1081e2
	add      r1, r1, #0x200           ; 020E69A4 021c81e2
	bl       MsgCopyStringPack1       ; 020E69A8 f192ffeb
	ldr      r0, [r4]                 ; 020E69AC 000094e5
	mov      r2, r5                   ; 020E69B0 0520a0e1
	ldr      r1, [r0, #0x1c]          ; 020E69B4 1c1090e5
	mov      r0, #0x13                ; 020E69B8 1300a0e3
.loc_020E69BC:
	add      r1, r1, #0xee            ; 020E69BC ee1081e2
	add      r1, r1, #0x200           ; 020E69C0 021c81e2
	bl       MsgCopyStringPack1       ; 020E69C4 ea92ffeb
	ldr      r0, [r4]                 ; 020E69C8 000094e5
	mov      r2, r5                   ; 020E69CC 0520a0e1
	ldr      r1, [r0, #0x1c]          ; 020E69D0 1c1090e5
	mov      r0, #0x10                ; 020E69D4 1000a0e3
	add      r1, r1, #0x6e            ; 020E69D8 6e1081e2
	add      r1, r1, #0x300           ; 020E69DC 031c81e2
	bl       MsgCopyStringPack1       ; 020E69E0 e392ffeb
	ldr      r0, [pc, #0x8c]          ; 020E69E4 8c009fe5
	ldr      r1, [r0, #4]             ; 020E69E8 041090e5
	cmp      r1, #2                   ; 020E69EC 020051e3
	bne      .loc_020E6A10            ; 020E69F0 0600001a
	ldr      r1, [r0]                 ; 020E69F4 001090e5
	mov      r0, #0x23                ; 020E69F8 2300a0e3
	ldr      r1, [r1, #0x1c]          ; 020E69FC 1c1091e5
	mov      r2, #0xb                 ; 020E6A00 0b20a0e3
	add      r1, r1, #0xee            ; 020E6A04 ee1081e2
	add      r1, r1, #0x100           ; 020E6A08 011c81e2
	bl       MsgCopyStringPack1       ; 020E6A0C d892ffeb
.loc_020E6A10:
	ldr      r1, [pc, #0x60]          ; 020E6A10 60109fe5
	add      r0, sp, #0x14            ; 020E6A14 14008de2
	ldr      r1, [r1]                 ; 020E6A18 001091e5
	add      r2, sp, #0               ; 020E6A1C 00208de2
	ldr      r3, [r1, #0x1c]          ; 020E6A20 1c3091e5
	add      r3, r3, #0xee            ; 020E6A24 ee3083e2
	add      r3, r3, #0x100           ; 020E6A28 013c83e2
	str      r3, [sp]                 ; 020E6A2C 00308de5
	ldr      r3, [r1, #0x1c]          ; 020E6A30 1c3091e5
	add      r3, r3, #0x6e            ; 020E6A34 6e3083e2
	add      r3, r3, #0x200           ; 020E6A38 023c83e2
	str      r3, [sp, #4]             ; 020E6A3C 04308de5
	ldr      r3, [r1, #0x1c]          ; 020E6A40 1c3091e5
	add      r3, r3, #0xee            ; 020E6A44 ee3083e2
	add      r3, r3, #0x200           ; 020E6A48 023c83e2
	str      r3, [sp, #8]             ; 020E6A4C 08308de5
	ldr      r3, [r1, #0x1c]          ; 020E6A50 1c3091e5
	add      r3, r3, #0x6e            ; 020E6A54 6e3083e2
	add      r3, r3, #0x300           ; 020E6A58 033c83e2
	str      r3, [sp, #0xc]           ; 020E6A5C 0c308de5
	ldr      r1, [r1, #0x1c]          ; 020E6A60 1c1091e5
	add      r1, r1, #0x6e            ; 020E6A64 6e1081e2
	add      r1, r1, #0x100           ; 020E6A68 011c81e2
	bl       MsgWindowOpen            ; 020E6A6C 13c9feeb
	add      sp, sp, #0x60            ; 020E6A70 60d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020E6A74 f880bde8
	.word    0x0223B42C          ; 020E6A78
	.word    0x00010100          ; 020E6A7C


Sub_020E6A80::
; General logic (not yet identified)
; arm at 0x020E6A80, 0x160 bytes
; calls: Memcpy_020A50FC, MsgNameSlotSet, MsgCopyStringPack1, MsgExpandEscapes, MsgWindowOpen
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020E6A80 f8412de9
	sub      sp, sp, #0x54            ; 020E6A84 54d04de2
	ldr      r4, [sp, #0x70]          ; 020E6A88 70409de5
	mov      r8, r0                   ; 020E6A8C 0080a0e1
	mov      r7, r1                   ; 020E6A90 0170a0e1
	mov      r6, r2                   ; 020E6A94 0260a0e1
	mov      r5, r3                   ; 020E6A98 0350a0e1
	cmp      r4, #0                   ; 020E6A9C 000054e3
	beq      .loc_020E6AF8            ; 020E6AA0 1400000a
	bl       Memcpy_020A50FC          ; 020E6AA4 94f9feeb
	ldr      r1, [sp, #0x70]          ; 020E6AA8 70109de5
	mov      r0, #0                   ; 020E6AAC 0000a0e3
	bl       MsgNameSlotSet           ; 020E6AB0 a1f9feeb
	ldr      r4, [pc, #0x120]         ; 020E6AB4 20419fe5
	mov      r0, r8                   ; 020E6AB8 0800a0e1
	ldr      r1, [r4]                 ; 020E6ABC 001094e5
	mov      r2, #6                   ; 020E6AC0 0620a0e3
	ldr      r1, [r1, #0x1c]          ; 020E6AC4 1c1091e5
	add      r1, r1, #0x36            ; 020E6AC8 361081e2
	add      r1, r1, #0x700           ; 020E6ACC 071c81e2
	bl       MsgCopyStringPack1       ; 020E6AD0 a792ffeb
	ldr      r0, [r4]                 ; 020E6AD4 000094e5
	mov      r2, #0x40                ; 020E6AD8 4020a0e3
	ldr      r1, [r0, #0x1c]          ; 020E6ADC 1c1090e5
	add      r0, r1, #0x36            ; 020E6AE0 360081e2
	add      r0, r0, #0x700           ; 020E6AE4 070c80e2
	add      r1, r1, #0x16            ; 020E6AE8 161081e2
	add      r1, r1, #0x600           ; 020E6AEC 061c81e2
	bl       MsgExpandEscapes         ; 020E6AF0 92f7feeb
	b        .loc_020E6B14            ; 020E6AF4 060000ea
.loc_020E6AF8:
	ldr      r1, [pc, #0xdc]          ; 020E6AF8 dc109fe5
	mov      r2, #6                   ; 020E6AFC 0620a0e3
	ldr      r1, [r1]                 ; 020E6B00 001091e5
	ldr      r1, [r1, #0x1c]          ; 020E6B04 1c1091e5
	add      r1, r1, #0x16            ; 020E6B08 161081e2
	add      r1, r1, #0x600           ; 020E6B0C 061c81e2
	bl       MsgCopyStringPack1       ; 020E6B10 9792ffeb
.loc_020E6B14:
	ldr      r8, [pc, #0xc0]          ; 020E6B14 c0809fe5
	mov      r4, #6                   ; 020E6B18 0640a0e3
	ldr      r1, [r8]                 ; 020E6B1C 001098e5
	mov      r0, r7                   ; 020E6B20 0700a0e1
	ldr      r1, [r1, #0x1c]          ; 020E6B24 1c1091e5
	mov      r2, r4                   ; 020E6B28 0420a0e1
	add      r1, r1, #0x76            ; 020E6B2C 761081e2
	add      r1, r1, #0x600           ; 020E6B30 061c81e2
	bl       MsgCopyStringPack1       ; 020E6B34 8e92ffeb
	ldr      r1, [r8]                 ; 020E6B38 001098e5
	mov      r0, r6                   ; 020E6B3C 0600a0e1
	ldr      r1, [r1, #0x1c]          ; 020E6B40 1c1091e5
	mov      r2, r4                   ; 020E6B44 0420a0e1
	add      r1, r1, #0xd6            ; 020E6B48 d61081e2
	add      r1, r1, #0x600           ; 020E6B4C 061c81e2
	bl       MsgCopyStringPack1       ; 020E6B50 8792ffeb
	mov      r6, #0                   ; 020E6B54 0060a0e3
	sub      r4, r6, #1               ; 020E6B58 014046e2
	mov      r2, #7                   ; 020E6B5C 0720a0e3
	mov      r0, #9                   ; 020E6B60 0900a0e3
	mov      r1, #8                   ; 020E6B64 0810a0e3
	strb     r2, [sp, #0x14]          ; 020E6B68 1420cde5
	strb     r0, [sp, #0x16]          ; 020E6B6C 1600cde5
	ldr      r3, [r8]                 ; 020E6B70 003098e5
	str      r6, [sp, #8]             ; 020E6B74 08608de5
	str      r6, [sp, #0xc]           ; 020E6B78 0c608de5
	str      r4, [sp, #0x10]          ; 020E6B7C 10408de5
	str      r5, [sp, #0x1c]          ; 020E6B80 1c508de5
	strb     r1, [sp, #0x15]          ; 020E6B84 1510cde5
	ldr      r1, [r3, #0x1c]          ; 020E6B88 1c1093e5
	mov      r0, #1                   ; 020E6B8C 0100a0e3
	add      r1, r1, #0x164           ; 020E6B90 591f81e2
	str      r0, [sp, #0x30]          ; 020E6B94 30008de5
	str      r1, [sp, #0x2c]          ; 020E6B98 2c108de5
	ldr      r1, [r3, #0x1c]          ; 020E6B9C 1c1093e5
	add      r0, sp, #8               ; 020E6BA0 08008de2
	add      r1, r1, #0x76            ; 020E6BA4 761081e2
	add      r1, r1, #0x600           ; 020E6BA8 061c81e2
	str      r1, [sp]                 ; 020E6BAC 00108de5
	ldr      r1, [r3, #0x1c]          ; 020E6BB0 1c1093e5
	add      r2, sp, #0               ; 020E6BB4 00208de2
	add      r1, r1, #0xd6            ; 020E6BB8 d61081e2
	add      r1, r1, #0x600           ; 020E6BBC 061c81e2
	str      r1, [sp, #4]             ; 020E6BC0 04108de5
	ldr      r1, [r3, #0x1c]          ; 020E6BC4 1c1093e5
	add      r1, r1, #0x16            ; 020E6BC8 161081e2
	add      r1, r1, #0x600           ; 020E6BCC 061c81e2
	bl       MsgWindowOpen            ; 020E6BD0 bac8feeb
	add      sp, sp, #0x54            ; 020E6BD4 54d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020E6BD8 f881bde8
	.word    0x0223B42C          ; 020E6BDC


Sub_020E6BE0::
; General logic (not yet identified)
; arm at 0x020E6BE0, 0x70 bytes
; calls: MsgWindowOpen
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020E6BE0 70402de9
	sub      sp, sp, #0x50            ; 020E6BE4 50d04de2
	mov      r1, #0                   ; 020E6BE8 0010a0e3
	mov      r4, #8                   ; 020E6BEC 0840a0e3
	; ptr 0x0215AF4C
	ldr      lr, [pc, #0x50]          ; 020E6BF0 50e09fe5
	ldr      ip, [pc, #0x50]          ; 020E6BF4 50c09fe5
	str      r0, [sp]                 ; 020E6BF8 00008de5
	sub      r6, r1, #1               ; 020E6BFC 016041e2
	mov      r5, #7                   ; 020E6C00 0750a0e3
	mov      r3, #0x10                ; 020E6C04 1030a0e3
	add      r0, sp, #4               ; 020E6C08 04008de2
	add      r2, sp, #0               ; 020E6C0C 00208de2
	str      r1, [sp, #4]             ; 020E6C10 04108de5
	str      r1, [sp, #8]             ; 020E6C14 08108de5
	str      r6, [sp, #0xc]           ; 020E6C18 0c608de5
	strb     r5, [sp, #0x10]          ; 020E6C1C 1050cde5
	strb     r4, [sp, #0x11]          ; 020E6C20 1140cde5
	strb     r4, [sp, #0x12]          ; 020E6C24 1240cde5
	str      lr, [sp, #0x14]          ; 020E6C28 14e08de5
	str      r1, [sp, #0x18]          ; 020E6C2C 18108de5
	str      r1, [sp, #0x28]          ; 020E6C30 28108de5
	str      ip, [sp, #0x2c]          ; 020E6C34 2cc08de5
	str      r3, [sp, #0x34]          ; 020E6C38 34308de5
	bl       MsgWindowOpen            ; 020E6C3C 9fc8feeb
	add      sp, sp, #0x50            ; 020E6C40 50d08de2
	pop      {r4, r5, r6, pc}         ; 020E6C44 7080bde8
	.word    0x0215AF4C          ; 020E6C48
	.word    0x00080020          ; 020E6C4C


Sub_020E6C50::
; Leaf function (calls nothing)
; arm at 0x020E6C50, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x14]          ; 020E6C50 14209fe5
	mov      r1, r0                   ; 020E6C54 0010a0e1
	ldr      r0, [r2]                 ; 020E6C58 000092e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 020E6C5C 0cc09fe5
	ldr      r0, [r0, #0x1c]          ; 020E6C60 1c0090e5
	add      r0, r0, #0x20            ; 020E6C64 200080e2
	bx       ip                       ; 020E6C68 1cff2fe1
	.word    0x0223B42C          ; 020E6C6C
	; func pointer -> UiObjSetFlag2
	.word    0x020CA964          ; 020E6C70


Sub_020E6C74::
; General logic (not yet identified)
; arm at 0x020E6C74, 0x1A4 bytes
; calls: ImageLoad, Sub_02087A48, Sub_020881FC, Sub_020E2CCC, Sub_020EA104, Sub_020CA7AC, Sub_020CA7D4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 020E6C74 f0432de9
	sub      sp, sp, #0x6c            ; 020E6C78 6cd04de2
	mov      r4, #0xcb                ; 020E6C7C cb40a0e3
	mov      r0, r4                   ; 020E6C80 0400a0e1
	bl       ImageLoad                ; 020E6C84 2785feeb
	mov      r7, #0                   ; 020E6C88 0070a0e3
	str      r7, [sp]                 ; 020E6C8C 00708de5
	str      r7, [sp, #4]             ; 020E6C90 04708de5
	mov      r6, #3                   ; 020E6C94 0360a0e3
	mov      r0, r7                   ; 020E6C98 0700a0e1
	mov      r1, r6                   ; 020E6C9C 0610a0e1
	mov      r2, r4                   ; 020E6CA0 0420a0e1
	mov      r3, r7                   ; 020E6CA4 0730a0e1
	str      r7, [sp, #8]             ; 020E6CA8 08708de5
	bl       Sub_02087A48             ; 020E6CAC 6583feeb
	str      r7, [sp]                 ; 020E6CB0 00708de5
	mov      r5, #1                   ; 020E6CB4 0150a0e3
	str      r7, [sp, #4]             ; 020E6CB8 04708de5
	mov      r0, r5                   ; 020E6CBC 0500a0e1
	mov      r1, r6                   ; 020E6CC0 0610a0e1
	mov      r2, r4                   ; 020E6CC4 0420a0e1
	mov      r3, r7                   ; 020E6CC8 0730a0e1
	str      r7, [sp, #8]             ; 020E6CCC 08708de5
	bl       Sub_02087A48             ; 020E6CD0 5c83feeb
	mov      r0, r4                   ; 020E6CD4 0400a0e1
	bl       Sub_020881FC             ; 020E6CD8 4785feeb
	mov      sb, #2                   ; 020E6CDC 0290a0e3
	rsb      r0, r5, #0x6100          ; 020E6CE0 610c65e2
	mov      r8, #0x20                ; 020E6CE4 2080a0e3
	rsb      r4, r5, #0x204           ; 020E6CE8 814f65e2
	str      r0, [sp, #0x40]          ; 020E6CEC 40008de5
	mov      r0, r4                   ; 020E6CF0 0400a0e1
	add      r1, sp, #0x24            ; 020E6CF4 24108de2
	str      r7, [sp, #0x24]          ; 020E6CF8 24708de5
	str      r5, [sp, #0x2c]          ; 020E6CFC 2c508de5
	strh     r5, [sp, #0x30]          ; 020E6D00 b053cde1
	strh     r7, [sp, #0x32]          ; 020E6D04 b273cde1
	strh     r7, [sp, #0x3a]          ; 020E6D08 ba73cde1
	strh     r7, [sp, #0x36]          ; 020E6D0C b673cde1
	strh     r7, [sp, #0x38]          ; 020E6D10 b873cde1
	strh     r7, [sp, #0x3c]          ; 020E6D14 bc73cde1
	str      sb, [sp, #0x28]          ; 020E6D18 28908de5
	strb     sb, [sp, #0x44]          ; 020E6D1C 4490cde5
	strh     r8, [sp, #0x34]          ; 020E6D20 b483cde1
	bl       Sub_020E2CCC             ; 020E6D24 e8efffeb
	strh     r8, [sp, #0x18]          ; 020E6D28 b881cde1
	ldr      r8, [pc, #0xe0]          ; 020E6D2C e0809fe5
	mov      r0, r4                   ; 020E6D30 0400a0e1
	mov      r4, #5                   ; 020E6D34 0540a0e3
	add      r1, r4, #0x180           ; 020E6D38 061d84e2
	strh     r1, [sp, #0x1a]          ; 020E6D3C ba11cde1
	ldr      r2, [r8]                 ; 020E6D40 002098e5
	str      sb, [sp, #0x10]          ; 020E6D44 10908de5
	str      r7, [sp, #0xc]           ; 020E6D48 0c708de5
	strh     r6, [sp, #0x16]          ; 020E6D4C b661cde1
	strh     r7, [sp, #0x1c]          ; 020E6D50 bc71cde1
	strh     r4, [sp, #0x14]          ; 020E6D54 b441cde1
	ldr      r2, [r2, #0x1c]          ; 020E6D58 1c2092e5
	add      r1, sp, #0xc             ; 020E6D5C 0c108de2
	add      r2, r2, #0x6e            ; 020E6D60 6e2082e2
	add      r2, r2, #0x400           ; 020E6D64 012b82e2
	str      r2, [sp, #0x20]          ; 020E6D68 20208de5
	bl       Sub_020EA104             ; 020E6D6C e40c00eb
	ldr      r0, [r8, #4]             ; 020E6D70 040098e5
	cmp      r0, #0                   ; 020E6D74 000050e3
	bne      .loc_020E6DBC            ; 020E6D78 0f00001a
	add      sb, sp, #0x48            ; 020E6D7C 48908de2
	str      r7, [sp]                 ; 020E6D80 00708de5
	mov      r0, sb                   ; 020E6D84 0900a0e1
	mov      r2, r6                   ; 020E6D88 0620a0e1
	mov      r3, r7                   ; 020E6D8C 0730a0e1
	str      r7, [sp, #4]             ; 020E6D90 04708de5
	mov      r1, #0x30                ; 020E6D94 3010a0e3
	bl       Sub_020CA7AC             ; 020E6D98 838effeb
	stm      sp, {r7, sb}             ; 020E6D9C 80028de8
	ldr      r0, [r8]                 ; 020E6DA0 000098e5
	mov      r2, r5                   ; 020E6DA4 0520a0e1
	ldr      r0, [r0, #0x1c]          ; 020E6DA8 1c0090e5
	mov      r3, r7                   ; 020E6DAC 0730a0e1
	add      r0, r0, #0x1c            ; 020E6DB0 1c0080e2
	rsb      r1, r4, #0xbc0           ; 020E6DB4 2f1d64e2
	bl       Sub_020CA7D4             ; 020E6DB8 858effeb
.loc_020E6DBC:
	mov      r0, #8                   ; 020E6DBC 0800a0e3
	mov      r4, #0                   ; 020E6DC0 0040a0e3
	add      r5, sp, #0x48            ; 020E6DC4 48508de2
	str      r0, [sp]                 ; 020E6DC8 00008de5
	mov      r6, #0xa8                ; 020E6DCC a860a0e3
	mov      r0, r5                   ; 020E6DD0 0500a0e1
	mov      r2, r4                   ; 020E6DD4 0420a0e1
	mov      r3, r4                   ; 020E6DD8 0430a0e1
	str      r6, [sp, #4]             ; 020E6DDC 04608de5
	mov      r1, #0x10                ; 020E6DE0 1010a0e3
	bl       Sub_020CA7AC             ; 020E6DE4 708effeb
	ldr      r0, [pc, #0x24]          ; 020E6DE8 24009fe5
	stm      sp, {r4, r5}             ; 020E6DEC 30008de8
	ldr      r0, [r0]                 ; 020E6DF0 000090e5
	mov      r2, r4                   ; 020E6DF4 0420a0e1
	ldr      r0, [r0, #0x1c]          ; 020E6DF8 1c0090e5
	add      r1, r6, #0xb00           ; 020E6DFC 0b1c86e2
	add      r0, r0, #0x20            ; 020E6E00 200080e2
	mov      r3, #4                   ; 020E6E04 0430a0e3
	bl       Sub_020CA7D4             ; 020E6E08 718effeb
	add      sp, sp, #0x6c            ; 020E6E0C 6cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 020E6E10 f083bde8
	.word    0x0223B42C          ; 020E6E14


Sub_020E6E18::
; Contains a loop
; arm at 0x020E6E18, 0x1CB0 bytes
; calls: Sub_020E6C74, MsgCopyStringPack1, Sub_020E9938, ScreenEffectStart, Sub_020930A8, Sub_020E2E8C, SaveDigimonFindSlot, SaveDigimonGet ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020E6E18 f84f2de9
	sub      sp, sp, #0x130           ; 020E6E1C 13de4de2
	ldr      sb, [pc, #0xf90]         ; 020E6E20 909f9fe5
	; ptr 0x021448F0
	ldr      r5, [pc, #0xf90]         ; 020E6E24 905f9fe5
	add      r3, sp, #0x68            ; 020E6E28 68308de2
	mov      r7, #0                   ; 020E6E2C 0070a0e3
	mov      r4, #1                   ; 020E6E30 0140a0e3
	mov      r2, #4                   ; 020E6E34 0420a0e3
.loc_020E6E38:
	ldrh     r0, [r5, #2]             ; 020E6E38 b200d5e1
	ldrh     r1, [r5], #4             ; 020E6E3C b410d5e0
	subs     r2, r2, #1               ; 020E6E40 012052e2
	strh     r0, [r3, #2]             ; 020E6E44 b200c3e1
	strh     r1, [r3], #4             ; 020E6E48 b410c3e0
	bne      .loc_020E6E38            ; 020E6E4C f9ffff1a
	ldr      r8, [sb]                 ; 020E6E50 008099e5
	mov      r6, #0                   ; 020E6E54 0060a0e3
	ldr      r3, [r8, #0x1c]          ; 020E6E58 1c3098e5
	add      r1, r3, #0x100           ; 020E6E5C 011c83e2
	ldrsh    r0, [r1, #0x68]          ; 020E6E60 f806d1e1
	cmp      r0, #0                   ; 020E6E64 000050e3
	bne      .loc_020E6EF8            ; 020E6E68 2200001a
	mov      r4, #7                   ; 020E6E6C 0740a0e3
	bl       Sub_020E6C74             ; 020E6E70 7fffffeb
	ldr      r0, [sb, #4]             ; 020E6E74 040099e5
	cmp      r0, #1                   ; 020E6E78 010050e3
	bne      .loc_020E6EB0            ; 020E6E7C 0b00001a
	ldr      r1, [sb]                 ; 020E6E80 001099e5
	mov      r0, #0x3c                ; 020E6E84 3c00a0e3
	ldr      r1, [r1, #0x1c]          ; 020E6E88 1c1091e5
	mov      r2, #0xb                 ; 020E6E8C 0b20a0e3
	add      r1, r1, #0x6e            ; 020E6E90 6e1081e2
	add      r1, r1, #0x100           ; 020E6E94 011c81e2
	bl       MsgCopyStringPack1       ; 020E6E98 b591ffeb
	ldr      r0, [sb]                 ; 020E6E9C 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E6EA0 1c0090e5
	add      r0, r0, #0x6e            ; 020E6EA4 6e0080e2
	add      r0, r0, #0x100           ; 020E6EA8 010c80e2
	bl       Sub_020E9938             ; 020E6EAC a10a00eb
.loc_020E6EB0:
	mov      r1, #0                   ; 020E6EB0 0010a0e3
	mov      r2, r1                   ; 020E6EB4 0120a0e1
	mov      r0, #3                   ; 020E6EB8 0300a0e3
	mov      r3, #0x1e                ; 020E6EBC 1e30a0e3
	bl       ScreenEffectStart        ; 020E6EC0 494afeeb
	ldr      r0, [sb]                 ; 020E6EC4 000099e5
	ldr      r1, [r0, #0x1c]          ; 020E6EC8 1c1090e5
	mov      r0, #1                   ; 020E6ECC 0100a0e3
	add      r1, r1, #0x100           ; 020E6ED0 011c81e2
	ldrsh    r2, [r1, #0x68]          ; 020E6ED4 f826d1e1
	add      r2, r2, #1               ; 020E6ED8 012082e2
	strh     r2, [r1, #0x68]          ; 020E6EDC b826c1e1
	ldr      r1, [sb]                 ; 020E6EE0 001099e5
	ldr      r1, [r1, #0x1c]          ; 020E6EE4 1c1091e5
	add      r1, r1, #0x700           ; 020E6EE8 071c81e2
	strh     r4, [r1, #0x96]          ; 020E6EEC b649c1e1
.loc_020E6EF0:
	bl       Sub_020930A8             ; 020E6EF0 6cb0feeb
	b        .loc_020E8A68            ; 020E6EF4 db0600ea
.loc_020E6EF8:
	cmp      r0, #1                   ; 020E6EF8 010050e3
	bne      .loc_020E6F3C            ; 020E6EFC 0e00001a
	bl       Sub_020E2E8C             ; 020E6F00 e1efffeb
	cmp      r1, r6                   ; 020E6F04 060051e1
	cmpeq    r0, r6                   ; 020E6F08 06005001
	beq      .loc_020E6F34            ; 020E6F0C 0800000a
	bl       SaveDigimonFindSlot      ; 020E6F10 ba1bffeb
	bl       SaveDigimonGet           ; 020E6F14 d21bffeb
	ldr      r1, [sb, #4]             ; 020E6F18 041099e5
	cmp      r1, #1                   ; 020E6F1C 010051e3
	bne      .loc_020E6F2C            ; 020E6F20 0100001a
	bl       Sub_020F7860             ; 020E6F24 4d4200eb
	b        .loc_020E6F38            ; 020E6F28 020000ea
.loc_020E6F2C:
	bl       Sub_020F77D4             ; 020E6F2C 284200eb
	b        .loc_020E6F38            ; 020E6F30 000000ea
.loc_020E6F34:
	bl       Sub_020F799C             ; 020E6F34 984200eb
.loc_020E6F38:
	b        .loc_020E8640            ; 020E6F38 c00500ea
.loc_020E6F3C:
	cmp      r0, #2                   ; 020E6F3C 020050e3
	bne      .loc_020E6F74            ; 020E6F40 0b00001a
	mov      r0, r6                   ; 020E6F44 0600a0e1
	bl       ScreenEffectIsIdle       ; 020E6F48 744afeeb
	cmp      r0, #0                   ; 020E6F4C 000050e3
	beq      .loc_020E8A68            ; 020E6F50 c406000a
	ldr      r1, [sb]                 ; 020E6F54 001099e5
	mov      r0, r6                   ; 020E6F58 0600a0e1
	ldr      r1, [r1, #0x1c]          ; 020E6F5C 1c1091e5
	add      r1, r1, #0x100           ; 020E6F60 011c81e2
	ldrsh    r2, [r1, #0x68]          ; 020E6F64 f826d1e1
	add      r2, r2, #1               ; 020E6F68 012082e2
	strh     r2, [r1, #0x68]          ; 020E6F6C b826c1e1
	b        .loc_020E6EF0            ; 020E6F70 deffffea
.loc_020E6F74:
	cmp      r0, #3                   ; 020E6F74 030050e3
	bne      .loc_020E7264            ; 020E6F78 b900001a
	mov      r0, r4                   ; 020E6F7C 0400a0e1
	mov      r5, r6                   ; 020E6F80 0650a0e1
	bl       Sub_020E2DDC             ; 020E6F84 94efffeb
	mov      r0, r6                   ; 020E6F88 0600a0e1
	bl       Sub_020EA1C4             ; 020E6F8C 8c0c00eb
	bl       Sub_020E3354             ; 020E6F90 eff0ffeb
	cmp      r0, #0                   ; 020E6F94 000050e3
	bne      .loc_020E6FD0            ; 020E6F98 0c00001a
	mov      r0, r4                   ; 020E6F9C 0400a0e1
	bl       Sub_020E6C50             ; 020E6FA0 2affffeb
	add      r0, sp, #0x68            ; 020E6FA4 68008de2
	mov      r1, r4                   ; 020E6FA8 0410a0e1
	bl       Sub_020CA4BC             ; 020E6FAC 428dffeb
	cmp      r0, #0                   ; 020E6FB0 000050e3
	bne      .loc_020E6FD8            ; 020E6FB4 0700001a
	add      r0, r6, #1               ; 020E6FB8 010086e2
	lsl      r1, r0, #0x10            ; 020E6FBC 0018a0e1
	mov      r0, #2                   ; 020E6FC0 0200a0e3
	asr      r6, r1, #0x10            ; 020E6FC4 4168a0e1
	bl       SoundEffectPlay          ; 020E6FC8 8194feeb
	b        .loc_020E6FD8            ; 020E6FCC 010000ea
.loc_020E6FD0:
	mov      r0, r6                   ; 020E6FD0 0600a0e1
	bl       Sub_020E6C50             ; 020E6FD4 1dffffeb
.loc_020E6FD8:
	bl       Thunk_020E2EF4           ; 020E6FD8 c5efffeb
	mvn      r2, #2                   ; 020E6FDC 0220e0e3
	cmp      r0, r2                   ; 020E6FE0 020050e1
	beq      .loc_020E7004            ; 020E6FE4 0600000a
	add      r1, r2, #1               ; 020E6FE8 011082e2
	cmp      r0, r1                   ; 020E6FEC 010050e1
	beq      .loc_020E7164            ; 020E6FF0 5b00000a
	add      r1, r2, #2               ; 020E6FF4 021082e2
	cmp      r0, r1                   ; 020E6FF8 010050e1
	beq      .loc_020E7224            ; 020E6FFC 8800000a
	b        .loc_020E7174            ; 020E7000 5b0000ea
.loc_020E7004:
	bl       Sub_020936E4             ; 020E7004 b6b1feeb
	cmp      r0, #0                   ; 020E7008 000050e3
	beq      .loc_020E704C            ; 020E700C 0e00000a
	bl       Sub_020E2E8C             ; 020E7010 9defffeb
	cmp      r1, r5                   ; 020E7014 050051e1
	cmpeq    r0, r5                   ; 020E7018 05005001
	beq      .loc_020E7044            ; 020E701C 0800000a
	bl       SaveDigimonFindSlot      ; 020E7020 761bffeb
	bl       SaveDigimonGet           ; 020E7024 8e1bffeb
	ldr      r1, [sb, #4]             ; 020E7028 041099e5
	cmp      r1, #1                   ; 020E702C 010051e3
	bne      .loc_020E703C            ; 020E7030 0100001a
.loc_020E7034:
	bl       Sub_020F7860             ; 020E7034 094200eb
	b        .loc_020E7224            ; 020E7038 790000ea
.loc_020E703C:
	bl       Sub_020F77D4             ; 020E703C e44100eb
	b        .loc_020E7224            ; 020E7040 770000ea
.loc_020E7044:
	bl       Sub_020F799C             ; 020E7044 544200eb
	b        .loc_020E7224            ; 020E7048 750000ea
.loc_020E704C:
	bl       Sub_020E2F00             ; 020E704C abefffeb
	cmp      r0, #0                   ; 020E7050 000050e3
	beq      .loc_020E7088            ; 020E7054 0b00000a
	bl       Sub_020E2E8C             ; 020E7058 8befffeb
	cmp      r1, r5                   ; 020E705C 050051e1
	cmpeq    r0, r5                   ; 020E7060 05005001
	beq      .loc_020E7084            ; 020E7064 0600000a
	bl       SaveDigimonFindSlot      ; 020E7068 641bffeb
	bl       SaveDigimonGet           ; 020E706C 7c1bffeb
	ldr      r1, [sb, #4]             ; 020E7070 041099e5
	cmp      r1, #1                   ; 020E7074 010051e3
	bne      .loc_020E7080            ; 020E7078 0000001a
	b        .loc_020E7034            ; 020E707C ecffffea
.loc_020E7080:
	b        .loc_020E703C            ; 020E7080 edffffea
.loc_020E7084:
	b        .loc_020E7044            ; 020E7084 eeffffea
.loc_020E7088:
	bl       Sub_020E3354             ; 020E7088 b1f0ffeb
	cmp      r0, #0                   ; 020E708C 000050e3
	bne      .loc_020E7158            ; 020E7090 3000001a
	mov      r0, #0                   ; 020E7094 0000a0e3
	bl       Sub_020EA1C4             ; 020E7098 490c00eb
	bl       Sub_020EA250             ; 020E709C 6b0c00eb
	mov      r7, r0                   ; 020E70A0 0070a0e1
	mov      r8, #0xff                ; 020E70A4 ff80a0e3
	bl       FarmGetCount             ; 020E70A8 db1dffeb
	cmp      r0, #1                   ; 020E70AC 010050e3
	ldrlt    r1, [pc, #0xd08]         ; 020E70B0 081d9fb5
	andlt    r8, r8, r1               ; 020E70B4 018008b0
	cmp      r0, #2                   ; 020E70B8 020050e3
	ldrlt    r1, [pc, #0xd00]         ; 020E70BC 001d9fb5
	andlt    r8, r8, r1               ; 020E70C0 018008b0
	cmp      r0, #3                   ; 020E70C4 030050e3
	ldrlt    r1, [pc, #0xcf8]         ; 020E70C8 f81c9fb5
	andlt    r8, r8, r1               ; 020E70CC 018008b0
	cmp      r0, #4                   ; 020E70D0 040050e3
	ldrlt    r0, [pc, #0xcf0]         ; 020E70D4 f00c9fb5
	andlt    r8, r8, r0               ; 020E70D8 008008b0
	cmp      r7, #1                   ; 020E70DC 010057e3
	bne      .loc_020E70F0            ; 020E70E0 0200001a
	mov      r1, r8                   ; 020E70E4 0810a0e1
	mov      r0, #0                   ; 020E70E8 0000a0e3
	b        .loc_020E7100            ; 020E70EC 030000ea
.loc_020E70F0:
	cmp      r7, #2                   ; 020E70F0 020057e3
	bne      .loc_020E7104            ; 020E70F4 0200001a
	mov      r1, r8                   ; 020E70F8 0810a0e1
	mov      r0, #1                   ; 020E70FC 0100a0e3
.loc_020E7100:
	bl       Sub_020E6794             ; 020E7100 a3fdffeb
.loc_020E7104:
	cmp      r7, #0                   ; 020E7104 000057e3
	beq      .loc_020E7224            ; 020E7108 4500000a
	ldr      r0, [sb]                 ; 020E710C 000099e5
	mov      r1, r5                   ; 020E7110 0510a0e1
	ldr      r0, [r0, #0x1c]          ; 020E7114 1c0090e5
	add      r0, r0, #0x700           ; 020E7118 070c80e2
	ldrsh    r0, [r0, #0x96]          ; 020E711C f609d0e1
	bl       Sub_020E6588             ; 020E7120 18fdffeb
	bl       Sub_02093198             ; 020E7124 1bb0feeb
	bl       Sub_020E2E8C             ; 020E7128 57efffeb
	cmp      r1, r5                   ; 020E712C 050051e1
	cmpeq    r0, r5                   ; 020E7130 05005001
	beq      .loc_020E7154            ; 020E7134 0600000a
	bl       SaveDigimonFindSlot      ; 020E7138 301bffeb
	bl       SaveDigimonGet           ; 020E713C 481bffeb
	ldr      r1, [sb, #4]             ; 020E7140 041099e5
	cmp      r1, #1                   ; 020E7144 010051e3
	bne      .loc_020E7150            ; 020E7148 0000001a
	b        .loc_020E7034            ; 020E714C b8ffffea
.loc_020E7150:
	b        .loc_020E703C            ; 020E7150 b9ffffea
.loc_020E7154:
	b        .loc_020E7044            ; 020E7154 baffffea
.loc_020E7158:
	mov      r0, #1                   ; 020E7158 0100a0e3
	bl       Sub_020EA1C4             ; 020E715C 180c00eb
	b        .loc_020E7224            ; 020E7160 2f0000ea
.loc_020E7164:
	add      r0, r6, #1               ; 020E7164 010086e2
	lsl      r0, r0, #0x10            ; 020E7168 0008a0e1
	asr      r6, r0, #0x10            ; 020E716C 4068a0e1
	b        .loc_020E7224            ; 020E7170 2b0000ea
.loc_020E7174:
	bl       Sub_020E2E8C             ; 020E7174 44efffeb
	cmp      r1, r5                   ; 020E7178 050051e1
	cmpeq    r0, r5                   ; 020E717C 05005001
	beq      .loc_020E71A8            ; 020E7180 0800000a
	bl       SaveDigimonFindSlot      ; 020E7184 1d1bffeb
	bl       SaveDigimonGet           ; 020E7188 351bffeb
	ldr      r1, [sb, #4]             ; 020E718C 041099e5
	cmp      r1, #1                   ; 020E7190 010051e3
	bne      .loc_020E71A0            ; 020E7194 0100001a
	bl       Sub_020F7860             ; 020E7198 b04100eb
	b        .loc_020E71AC            ; 020E719C 020000ea
.loc_020E71A0:
	bl       Sub_020F77D4             ; 020E71A0 8b4100eb
	b        .loc_020E71AC            ; 020E71A4 000000ea
.loc_020E71A8:
	bl       Sub_020F799C             ; 020E71A8 fb4100eb
.loc_020E71AC:
	mov      r0, #1                   ; 020E71AC 0100a0e3
	bl       Sub_020EA1C4             ; 020E71B0 030c00eb
	ldr      r0, [sb, #4]             ; 020E71B4 040099e5
	cmp      r0, #0                   ; 020E71B8 000050e3
	bne      .loc_020E71C4            ; 020E71BC 0000001a
	b        .loc_020E71E0            ; 020E71C0 060000ea
.loc_020E71C4:
	cmp      r0, #1                   ; 020E71C4 010050e3
	bne      .loc_020E71D8            ; 020E71C8 0200001a
	ldr      r0, [sb]                 ; 020E71CC 000099e5
	mov      r1, #0xc8                ; 020E71D0 c810a0e3
	b        .loc_020E71EC            ; 020E71D4 040000ea
.loc_020E71D8:
	cmp      r0, #2                   ; 020E71D8 020050e3
	bne      .loc_020E71F8            ; 020E71DC 0500001a
.loc_020E71E0:
	bl       Sub_020E6850             ; 020E71E0 9afdffeb
	ldr      r0, [sb]                 ; 020E71E4 000099e5
	mov      r1, #0x14                ; 020E71E8 1410a0e3
.loc_020E71EC:
	ldr      r0, [r0, #0x1c]          ; 020E71EC 1c0090e5
	add      r0, r0, #0x100           ; 020E71F0 010c80e2
	strh     r1, [r0, #0x68]          ; 020E71F4 b816c0e1
.loc_020E71F8:
	mov      r0, #1                   ; 020E71F8 0100a0e3
	bl       Sub_020E2DB4             ; 020E71FC eceeffeb
	mov      r0, r5                   ; 020E7200 0500a0e1
	bl       Sub_020E6C50             ; 020E7204 91feffeb
	bl       Sub_020E2E8C             ; 020E7208 1fefffeb
	ldr      r2, [sb]                 ; 020E720C 002099e5
	ldr      r2, [r2, #0x1c]          ; 020E7210 1c2092e5
	str      r0, [r2, #0x79c]         ; 020E7214 9c0782e5
	mov      r0, r5                   ; 020E7218 0500a0e1
	str      r1, [r2, #0x7a0]         ; 020E721C a01782e5
	bl       Sub_020E2DDC             ; 020E7220 edeeffeb
.loc_020E7224:
	cmp      r6, #0                   ; 020E7224 000056e3
	beq      .loc_020E8A68            ; 020E7228 0e06000a
	mov      r0, r4                   ; 020E722C 0400a0e1
	bl       Sub_020E2E70             ; 020E7230 0eefffeb
	mov      r0, r4                   ; 020E7234 0400a0e1
	bl       Sub_020930A8             ; 020E7238 9aaffeeb
	ldr      r0, [sb]                 ; 020E723C 000099e5
	mov      r2, #0xa                 ; 020E7240 0a20a0e3
	ldr      r1, [r0, #0x1c]          ; 020E7244 1c1090e5
	mov      r0, r5                   ; 020E7248 0500a0e1
	add      r1, r1, #0x100           ; 020E724C 011c81e2
	strh     r2, [r1, #0x68]          ; 020E7250 b826c1e1
	bl       Sub_020E6C50             ; 020E7254 7dfeffeb
	mov      r0, r5                   ; 020E7258 0500a0e1
.loc_020E725C:
	bl       Sub_020E2DDC             ; 020E725C deeeffeb
	b        .loc_020E8A68            ; 020E7260 000600ea
.loc_020E7264:
	cmp      r0, #0xa                 ; 020E7264 0a0050e3
	bne      .loc_020E7294            ; 020E7268 0900001a
	mov      r2, r6                   ; 020E726C 0620a0e1
	mov      r0, #3                   ; 020E7270 0300a0e3
	mov      r1, #1                   ; 020E7274 0110a0e3
	mov      r3, #0x1e                ; 020E7278 1e30a0e3
	bl       ScreenEffectStart        ; 020E727C 5a49feeb
	ldr      r0, [sb]                 ; 020E7280 000099e5
	mov      r1, #0xb                 ; 020E7284 0b10a0e3
.loc_020E7288:
	ldr      r0, [r0, #0x1c]          ; 020E7288 1c0090e5
	add      r0, r0, #0x100           ; 020E728C 010c80e2
.loc_020E7290:
	b        .loc_020E8654            ; 020E7290 ef0400ea
.loc_020E7294:
	cmp      r0, #0xb                 ; 020E7294 0b0050e3
	bne      .loc_020E72C4            ; 020E7298 0900001a
	mov      r0, r6                   ; 020E729C 0600a0e1
	bl       ScreenEffectIsIdle       ; 020E72A0 9e49feeb
	cmp      r0, #0                   ; 020E72A4 000050e3
	beq      .loc_020E8A68            ; 020E72A8 ee05000a
	bl       Sub_020E2D64             ; 020E72AC aceeffeb
	bl       Sub_020EA1A4             ; 020E72B0 bb0b00eb
	bl       Sub_020F799C             ; 020E72B4 b84100eb
	ldr      r0, [sb]                 ; 020E72B8 000099e5
	mov      r1, #0xc                 ; 020E72BC 0c10a0e3
	b        .loc_020E7288            ; 020E72C0 f0ffffea
.loc_020E72C4:
	cmp      r0, #0xc                 ; 020E72C4 0c0050e3
	bne      .loc_020E72E4            ; 020E72C8 0500001a
	bl       MsgWindowIsClosed        ; 020E72CC 25cefeeb
	cmp      r0, #0                   ; 020E72D0 000050e3
	beq      .loc_020E8A68            ; 020E72D4 e305000a
	ldr      r0, [sb]                 ; 020E72D8 000099e5
	bl       TaskDelete               ; 020E72DC 8d47feeb
	b        .loc_020E8A68            ; 020E72E0 e00500ea
.loc_020E72E4:
	cmp      r0, #0x14                ; 020E72E4 140050e3
	bne      .loc_020E74F8            ; 020E72E8 8200001a
	mov      r0, r4                   ; 020E72EC 0400a0e1
	mov      r7, #0x1e                ; 020E72F0 1e70a0e3
	mov      r5, #3                   ; 020E72F4 0350a0e3
	bl       Sub_020EA1C4             ; 020E72F8 b10b00eb
	bl       MsgWindowIsClosed        ; 020E72FC 19cefeeb
	cmp      r0, #0                   ; 020E7300 000050e3
	beq      .loc_020E8A68            ; 020E7304 d705000a
	ldr      r8, [sb]                 ; 020E7308 008099e5
	ldr      r1, [r8, #0x1c]          ; 020E730C 1c1098e5
	ldr      r0, [r1, #0x164]         ; 020E7310 640191e5
	cmp      r0, #3                   ; 020E7314 030050e3
	addls    pc, pc, r0, lsl #2       ; 020E7318 00f18f90
	b        .loc_020E8A68            ; 020E731C d10500ea
.loc_020E7320:
	b        .loc_020E7330            ; 020E7320 020000ea
.loc_020E7324:
	b        .loc_020E7458            ; 020E7324 4b0000ea
.loc_020E7328:
	b        .loc_020E747C            ; 020E7328 530000ea
.loc_020E732C:
	b        .loc_020E74DC            ; 020E732C 6a0000ea
.loc_020E7330:
	ldr      r0, [sb, #4]             ; 020E7330 040099e5
	cmp      r0, #0                   ; 020E7334 000050e3
	bne      .loc_020E7444            ; 020E7338 4100001a
	ldr      r0, [r1, #0x79c]         ; 020E733C 9c0791e5
	ldr      r1, [r1, #0x7a0]         ; 020E7340 a01791e5
	bl       Sub_020CB774             ; 020E7344 0a91ffeb
	mov      r4, r0                   ; 020E7348 0040a0e1
	cmp      r4, #4                   ; 020E734C 040054e3
	addls    pc, pc, r4, lsl #2       ; 020E7350 04f18f90
	b        .loc_020E741C            ; 020E7354 300000ea
.loc_020E7358:
	b        .loc_020E736C            ; 020E7358 030000ea
.loc_020E735C:
	b        .loc_020E73DC            ; 020E735C 1e0000ea
.loc_020E7360:
	b        .loc_020E73E8            ; 020E7360 200000ea
.loc_020E7364:
	b        .loc_020E73F4            ; 020E7364 220000ea
.loc_020E7368:
	b        .loc_020E7400            ; 020E7368 240000ea
.loc_020E736C:
	ldr      r0, [sb]                 ; 020E736C 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E7370 1c0090e5
	add      r0, r0, #0x100           ; 020E7374 010c80e2
	strh     r7, [r0, #0x68]          ; 020E7378 b876c0e1
	bl       Sub_020F799C             ; 020E737C 864100eb
	ldr      r5, [sb]                 ; 020E7380 005099e5
	bl       Sub_020E2E8C             ; 020E7384 c0eeffeb
	ldr      r2, [r5, #0x1c]          ; 020E7388 1c2095e5
	str      r0, [r2, #0x79c]         ; 020E738C 9c0782e5
	str      r1, [r2, #0x7a0]         ; 020E7390 a01782e5
	ldr      r1, [r5, #0x1c]          ; 020E7394 1c1095e5
	ldr      r0, [r1, #0x79c]         ; 020E7398 9c0791e5
	ldr      r1, [r1, #0x7a0]         ; 020E739C a01791e5
	bl       Sub_020CB5F4             ; 020E73A0 9390ffeb
	ldr      r1, [sb]                 ; 020E73A4 001099e5
	ldr      r1, [r1, #0x1c]          ; 020E73A8 1c1091e5
	add      r1, r1, #0x700           ; 020E73AC 071c81e2
	strh     r0, [r1, #0x98]          ; 020E73B0 b809c1e1
	ldr      r0, [sb]                 ; 020E73B4 000099e5
	ldr      r1, [r0, #0x1c]          ; 020E73B8 1c1090e5
	ldr      r0, [r1, #0x79c]         ; 020E73BC 9c0791e5
	ldr      r1, [r1, #0x7a0]         ; 020E73C0 a01791e5
	bl       Sub_020CB5F4             ; 020E73C4 8a90ffeb
	ldr      r1, [sb]                 ; 020E73C8 001099e5
	ldr      r1, [r1, #0x1c]          ; 020E73CC 1c1091e5
	add      r1, r1, #0x700           ; 020E73D0 071c81e2
	strh     r0, [r1, #0x9a]          ; 020E73D4 ba09c1e1
	b        .loc_020E741C            ; 020E73D8 0f0000ea
.loc_020E73DC:
	ldr      r1, [sb]                 ; 020E73DC 001099e5
	mov      r0, #0x16                ; 020E73E0 1600a0e3
	b        .loc_020E7408            ; 020E73E4 070000ea
.loc_020E73E8:
	ldr      r1, [sb]                 ; 020E73E8 001099e5
	mov      r0, #0x17                ; 020E73EC 1700a0e3
	b        .loc_020E7408            ; 020E73F0 040000ea
.loc_020E73F4:
	ldr      r1, [sb]                 ; 020E73F4 001099e5
	mov      r0, #0x18                ; 020E73F8 1800a0e3
	b        .loc_020E7408            ; 020E73FC 010000ea
.loc_020E7400:
	ldr      r1, [sb]                 ; 020E7400 001099e5
	mov      r0, #0x19                ; 020E7404 1900a0e3
.loc_020E7408:
	ldr      r1, [r1, #0x1c]          ; 020E7408 1c1091e5
	mov      r2, #6                   ; 020E740C 0620a0e3
	add      r1, r1, #0x96            ; 020E7410 961081e2
	add      r1, r1, #0x400           ; 020E7414 011b81e2
	bl       MsgCopyStringPack1       ; 020E7418 5590ffeb
.loc_020E741C:
	cmp      r4, #0                   ; 020E741C 000054e3
	beq      .loc_020E8A68            ; 020E7420 9005000a
	ldr      r0, [sb]                 ; 020E7424 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E7428 1c0090e5
	add      r0, r0, #0x96            ; 020E742C 960080e2
	add      r0, r0, #0x400           ; 020E7430 010b80e2
	bl       Sub_020E6BE0             ; 020E7434 e9fdffeb
	ldr      r0, [sb]                 ; 020E7438 000099e5
	mov      r1, #0x15                ; 020E743C 1510a0e3
	b        .loc_020E7288            ; 020E7440 90ffffea
.loc_020E7444:
	cmp      r0, #2                   ; 020E7444 020050e3
	addeq    r0, r1, #0x100           ; 020E7448 010c8102
	moveq    r1, #0x12c               ; 020E744C 4b1fa003
	strheq   r1, [r0, #0x68]          ; 020E7450 b816c001
	b        .loc_020E8A68            ; 020E7454 830500ea
.loc_020E7458:
	bl       Sub_020E2E8C             ; 020E7458 8beeffeb
	ldr      r3, [r8, #0x1c]          ; 020E745C 1c3098e5
	mov      r2, #0x64                ; 020E7460 6420a0e3
	str      r0, [r3, #0x79c]         ; 020E7464 9c0783e5
	str      r1, [r3, #0x7a0]         ; 020E7468 a01783e5
	ldr      r0, [r8, #0x1c]          ; 020E746C 1c0098e5
	add      r0, r0, #0x100           ; 020E7470 010c80e2
	strh     r2, [r0, #0x68]          ; 020E7474 b826c0e1
	b        .loc_020E8A68            ; 020E7478 7a0500ea
.loc_020E747C:
	bl       Sub_020E2E8C             ; 020E747C 82eeffeb
	bl       SaveDigimonFindSlot      ; 020E7480 5e1affeb
	bl       SaveDigimonGet           ; 020E7484 761affeb
	mov      r5, r0                   ; 020E7488 0050a0e1
	mov      r0, r4                   ; 020E748C 0400a0e1
	bl       Sub_020E2DB4             ; 020E7490 47eeffeb
	ldr      r0, [r5, #0x24]          ; 020E7494 240095e5
	tst      r0, #0xc                 ; 020E7498 0c0010e3
	beq      .loc_020E74AC            ; 020E749C 0200000a
	ldr      r0, [sb]                 ; 020E74A0 000099e5
	mov      r1, #0x46                ; 020E74A4 4610a0e3
	b        .loc_020E7288            ; 020E74A8 76ffffea
.loc_020E74AC:
	ldrsh    r0, [r5, #0xc]           ; 020E74AC fc00d5e1
	cmp      r0, #0x36                ; 020E74B0 360050e3
	ldr      r0, [sb]                 ; 020E74B4 000099e5
	movlt    r1, #0x3c                ; 020E74B8 3c10a0b3
	ldrlt    r0, [r0, #0x1c]          ; 020E74BC 1c0090b5
	addlt    r0, r0, #0x100           ; 020E74C0 010c80b2
	strhlt   r1, [r0, #0x68]          ; 020E74C4 b816c0b1
	ldrge    r0, [r0, #0x1c]          ; 020E74C8 1c0090a5
	movge    r1, #0x32                ; 020E74CC 3210a0a3
	addge    r0, r0, #0x100           ; 020E74D0 010c80a2
	strhge   r1, [r0, #0x68]          ; 020E74D4 b816c0a1
	b        .loc_020E8A68            ; 020E74D8 620500ea
.loc_020E74DC:
	mov      r0, r6                   ; 020E74DC 0600a0e1
.loc_020E74E0:
	bl       Sub_020E2DB4             ; 020E74E0 33eeffeb
	ldr      r0, [sb]                 ; 020E74E4 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E74E8 1c0090e5
	add      r0, r0, #0x100           ; 020E74EC 010c80e2
	strh     r5, [r0, #0x68]          ; 020E74F0 b856c0e1
	b        .loc_020E8A68            ; 020E74F4 5b0500ea
.loc_020E74F8:
	cmp      r0, #0x15                ; 020E74F8 150050e3
	bne      .loc_020E752C            ; 020E74FC 0a00001a
	mov      r4, #3                   ; 020E7500 0340a0e3
	bl       MsgWindowIsClosed        ; 020E7504 97cdfeeb
	cmp      r0, #0                   ; 020E7508 000050e3
	beq      .loc_020E8A68            ; 020E750C 5505000a
.loc_020E7510:
	mov      r0, r6                   ; 020E7510 0600a0e1
	bl       Sub_020E2DB4             ; 020E7514 26eeffeb
.loc_020E7518:
	ldr      r0, [sb]                 ; 020E7518 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E751C 1c0090e5
.loc_020E7520:
	add      r0, r0, #0x100           ; 020E7520 010c80e2
	strh     r4, [r0, #0x68]          ; 020E7524 b846c0e1
	b        .loc_020E8A68            ; 020E7528 4e0500ea
.loc_020E752C:
	cmp      r0, #0x1e                ; 020E752C 1e0050e3
	bne      .loc_020E7600            ; 020E7530 3200001a
	strh     r4, [r1, #0x6a]          ; 020E7534 ba46c1e1
	ldr      r0, [sb]                 ; 020E7538 000099e5
	mov      r4, r6                   ; 020E753C 0640a0e1
	ldr      r0, [r0, #0x1c]          ; 020E7540 1c0090e5
	mov      r2, #0x140               ; 020E7544 052da0e3
	add      r0, r0, #0x100           ; 020E7548 010c80e2
	ldrsh    r1, [r0, #0x68]          ; 020E754C f816d0e1
	add      r1, r1, #1               ; 020E7550 011081e2
	strh     r1, [r0, #0x68]          ; 020E7554 b816c0e1
	ldr      r0, [sb]                 ; 020E7558 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E755C 1c0090e5
	add      r0, r0, #0x700           ; 020E7560 070c80e2
	ldrsh    r1, [r0, #0x96]          ; 020E7564 f619d0e1
	cmp      r1, #6                   ; 020E7568 060051e3
	strhgt   r6, [r0, #0x96]          ; 020E756C b669c0c1
	ldr      r0, [sb]                 ; 020E7570 000099e5
	mov      r1, r4                   ; 020E7574 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 020E7578 1c0090e5
	add      r0, r0, #0x700           ; 020E757C 070c80e2
	ldrsh    r3, [r0, #0x96]          ; 020E7580 f639d0e1
	strh     r3, [r0, #0x9a]          ; 020E7584 ba39c0e1
	ldr      r0, [sb]                 ; 020E7588 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E758C 1c0090e5
	add      r0, r0, #0x3ac           ; 020E7590 eb0f80e2
	add      r0, r0, #0x400           ; 020E7594 010b80e2
	bl       MiCpuFill8               ; 020E7598 7a82fceb
	ldr      r5, [sb]                 ; 020E759C 005099e5
	ldr      r1, [r5, #0x1c]          ; 020E75A0 1c1095e5
	add      r0, r1, #0x39c           ; 020E75A4 e70f81e2
	add      r2, r0, #0x400           ; 020E75A8 012b80e2
	add      r1, r1, #0x3ac           ; 020E75AC eb1f81e2
	add      r0, r1, #0x400           ; 020E75B0 010b81e2
	ldm      r2, {r2, r3}             ; 020E75B4 0c0092e8
	stm      r0, {r2, r3}             ; 020E75B8 0c0080e8
	ldr      r0, [r5, #0x1c]          ; 020E75BC 1c0095e5
	add      r0, r0, #0x3ac           ; 020E75C0 eb0f80e2
	add      r0, r0, #0x400           ; 020E75C4 010b80e2
	bl       Sub_020E3178             ; 020E75C8 eaeeffeb
	mov      r1, r4                   ; 020E75CC 0410a0e1
	mov      r2, r4                   ; 020E75D0 0420a0e1
	mov      r0, #0x400               ; 020E75D4 010ba0e3
	bl       Sub_020E30A4             ; 020E75D8 b1eeffeb
	ldr      r0, [sb]                 ; 020E75DC 000099e5
	mov      r1, #1                   ; 020E75E0 0110a0e3
	ldr      r0, [r0, #0x1c]          ; 020E75E4 1c0090e5
	add      r0, r0, #0x700           ; 020E75E8 070c80e2
	ldrsh    r0, [r0, #0x96]          ; 020E75EC f609d0e1
	bl       Sub_020E6588             ; 020E75F0 e4fbffeb
	mov      r0, r4                   ; 020E75F4 0400a0e1
.loc_020E75F8:
	bl       Sub_020E2DB4             ; 020E75F8 ededffeb
	b        .loc_020E8A68            ; 020E75FC 190500ea
.loc_020E7600:
	cmp      r0, #0x1f                ; 020E7600 1f0050e3
	mov      r5, #3                   ; 020E7604 0350a0e3
	bne      .loc_020E7A44            ; 020E7608 0d01001a
	mov      r0, r4                   ; 020E760C 0400a0e1
	bl       Sub_020E2DDC             ; 020E7610 f1edffeb
	bl       Sub_020E3354             ; 020E7614 4eefffeb
	cmp      r0, #0                   ; 020E7618 000050e3
	bne      .loc_020E7648            ; 020E761C 0900001a
	mov      r0, r4                   ; 020E7620 0400a0e1
	bl       Sub_020E6C50             ; 020E7624 89fdffeb
	add      r0, sp, #0x68            ; 020E7628 68008de2
	mov      r1, r4                   ; 020E762C 0410a0e1
	bl       Sub_020CA4BC             ; 020E7630 a18bffeb
	cmp      r0, #0                   ; 020E7634 000050e3
	addeq    r0, r6, #1               ; 020E7638 01008602
	lsleq    r0, r0, #0x10            ; 020E763C 0008a001
	asreq    r6, r0, #0x10            ; 020E7640 4068a001
	b        .loc_020E7650            ; 020E7644 010000ea
.loc_020E7648:
	mov      r0, r6                   ; 020E7648 0600a0e1
	bl       Sub_020E6C50             ; 020E764C 7ffdffeb
.loc_020E7650:
	bl       Thunk_020E2EF4           ; 020E7650 27eeffeb
	mvn      r2, #2                   ; 020E7654 0220e0e3
	cmp      r0, r2                   ; 020E7658 020050e1
	beq      .loc_020E767C            ; 020E765C 0600000a
	add      r1, r2, #1               ; 020E7660 011082e2
	cmp      r0, r1                   ; 020E7664 010050e1
	beq      .loc_020E77CC            ; 020E7668 5700000a
	add      r1, r2, #2               ; 020E766C 021082e2
	cmp      r0, r1                   ; 020E7670 010050e1
	beq      .loc_020E79E8            ; 020E7674 db00000a
	b        .loc_020E77DC            ; 020E7678 570000ea
.loc_020E767C:
	bl       Sub_020936E4             ; 020E767C 18b0feeb
	cmp      r0, #0                   ; 020E7680 000050e3
	beq      .loc_020E76F8            ; 020E7684 1b00000a
	ldr      r5, [sb]                 ; 020E7688 005099e5
	bl       Sub_020E2E8C             ; 020E768C feedffeb
	ldr      r2, [r5, #0x1c]          ; 020E7690 1c2095e5
	str      r0, [r2, #0x7a4]         ; 020E7694 a40782e5
	str      r1, [r2, #0x7a8]         ; 020E7698 a81782e5
	ldr      r0, [r5, #0x1c]          ; 020E769C 1c0095e5
	ldr      r1, [r0, #0x7a8]         ; 020E76A0 a81790e5
	ldr      r0, [r0, #0x7a4]         ; 020E76A4 a40790e5
	cmp      r1, r7                   ; 020E76A8 070051e1
	cmpeq    r0, r7                   ; 020E76AC 07005001
	bne      .loc_020E76D0            ; 020E76B0 0600001a
	ldr      r0, [sb]                 ; 020E76B4 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E76B8 1c0090e5
	add      r0, r0, #0x700           ; 020E76BC 070c80e2
	ldrsh    r1, [r0, #0x96]          ; 020E76C0 f619d0e1
	strh     r1, [r0, #0x9a]          ; 020E76C4 ba19c0e1
	bl       Sub_020F799C             ; 020E76C8 b34000eb
	b        .loc_020E76E4            ; 020E76CC 040000ea
.loc_020E76D0:
	bl       Sub_020CB5F4             ; 020E76D0 c78fffeb
	ldr      r1, [sb]                 ; 020E76D4 001099e5
	ldr      r1, [r1, #0x1c]          ; 020E76D8 1c1091e5
	add      r1, r1, #0x700           ; 020E76DC 071c81e2
	strh     r0, [r1, #0x9a]          ; 020E76E0 ba09c1e1
.loc_020E76E4:
	ldr      r0, [sb]                 ; 020E76E4 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E76E8 1c0090e5
	add      r0, r0, #0x100           ; 020E76EC 010c80e2
	strh     r4, [r0, #0x6c]          ; 020E76F0 bc46c0e1
	b        .loc_020E79E8            ; 020E76F4 bb0000ea
.loc_020E76F8:
	bl       Sub_020E3354             ; 020E76F8 15efffeb
	cmp      r0, #0                   ; 020E76FC 000050e3
	bne      .loc_020E77C0            ; 020E7700 2e00001a
	mov      r0, #0                   ; 020E7704 0000a0e3
	bl       Sub_020EA1C4             ; 020E7708 ad0a00eb
	bl       Sub_020EA250             ; 020E770C cf0a00eb
	mov      r5, r0                   ; 020E7710 0050a0e1
	mov      r7, #0x7f                ; 020E7714 7f70a0e3
	bl       FarmGetCount             ; 020E7718 3f1cffeb
	cmp      r0, #1                   ; 020E771C 010050e3
	ldrlt    r1, [pc, #0x698]         ; 020E7720 98169fb5
	andlt    r7, r7, r1               ; 020E7724 017007b0
	cmp      r0, #2                   ; 020E7728 020050e3
	ldrlt    r1, [pc, #0x690]         ; 020E772C 90169fb5
	andlt    r7, r7, r1               ; 020E7730 017007b0
	cmp      r0, #3                   ; 020E7734 030050e3
	ldrlt    r1, [pc, #0x688]         ; 020E7738 88169fb5
	andlt    r7, r7, r1               ; 020E773C 017007b0
	cmp      r0, #4                   ; 020E7740 040050e3
	ldrlt    r0, [pc, #0x680]         ; 020E7744 80069fb5
	andlt    r7, r7, r0               ; 020E7748 007007b0
	cmp      r5, #1                   ; 020E774C 010055e3
	bne      .loc_020E7760            ; 020E7750 0200001a
	mov      r1, r7                   ; 020E7754 0710a0e1
	mov      r0, #0                   ; 020E7758 0000a0e3
	b        .loc_020E7770            ; 020E775C 030000ea
.loc_020E7760:
	cmp      r5, #2                   ; 020E7760 020055e3
	bne      .loc_020E7774            ; 020E7764 0200001a
	mov      r1, r7                   ; 020E7768 0710a0e1
	mov      r0, #1                   ; 020E776C 0100a0e3
.loc_020E7770:
	bl       Sub_020E6794             ; 020E7770 07fcffeb
.loc_020E7774:
	cmp      r5, #0                   ; 020E7774 000055e3
	beq      .loc_020E79E8            ; 020E7778 9a00000a
	bl       Sub_02093198             ; 020E777C 85aefeeb
	ldr      r0, [sb]                 ; 020E7780 000099e5
	mov      r1, r4                   ; 020E7784 0410a0e1
	ldr      r0, [r0, #0x1c]          ; 020E7788 1c0090e5
	add      r0, r0, #0x700           ; 020E778C 070c80e2
	ldrsh    r0, [r0, #0x96]          ; 020E7790 f609d0e1
	bl       Sub_020E6588             ; 020E7794 7bfbffeb
	ldr      r5, [sb]                 ; 020E7798 005099e5
	bl       Sub_020E2E8C             ; 020E779C baedffeb
	ldr      r2, [r5, #0x1c]          ; 020E77A0 1c2095e5
	str      r0, [r2, #0x7a4]         ; 020E77A4 a40782e5
	str      r1, [r2, #0x7a8]         ; 020E77A8 a81782e5
	ldr      r0, [r5, #0x1c]          ; 020E77AC 1c0095e5
	add      r0, r0, #0x700           ; 020E77B0 070c80e2
	ldrsh    r1, [r0, #0x96]          ; 020E77B4 f619d0e1
	strh     r1, [r0, #0x9a]          ; 020E77B8 ba19c0e1
	b        .loc_020E76E4            ; 020E77BC c8ffffea
.loc_020E77C0:
	mov      r0, #1                   ; 020E77C0 0100a0e3
	bl       Sub_020EA1C4             ; 020E77C4 7e0a00eb
	b        .loc_020E79E8            ; 020E77C8 860000ea
.loc_020E77CC:
	add      r0, r6, #1               ; 020E77CC 010086e2
	lsl      r0, r0, #0x10            ; 020E77D0 0008a0e1
	asr      r6, r0, #0x10            ; 020E77D4 4068a0e1
	b        .loc_020E79E8            ; 020E77D8 820000ea
.loc_020E77DC:
	mov      r0, r7                   ; 020E77DC 0700a0e1
	bl       Sub_020E2DDC             ; 020E77E0 7dedffeb
	mov      r0, #1                   ; 020E77E4 0100a0e3
	bl       Sub_020EA1C4             ; 020E77E8 750a00eb
	mov      r0, r7                   ; 020E77EC 0700a0e1
	bl       Sub_020E6C50             ; 020E77F0 16fdffeb
	ldr      r5, [sb]                 ; 020E77F4 005099e5
	bl       Sub_020E2E8C             ; 020E77F8 a3edffeb
	ldr      r2, [r5, #0x1c]          ; 020E77FC 1c2095e5
	str      r0, [r2, #0x7a4]         ; 020E7800 a40782e5
	str      r1, [r2, #0x7a8]         ; 020E7804 a81782e5
	ldr      r0, [r5, #0x1c]          ; 020E7808 1c0095e5
	ldr      r1, [r0, #0x7a8]         ; 020E780C a81790e5
	ldr      r0, [r0, #0x7a4]         ; 020E7810 a40790e5
	cmp      r1, r7                   ; 020E7814 070051e1
	cmpeq    r0, r7                   ; 020E7818 07005001
	bne      .loc_020E7838            ; 020E781C 0500001a
	ldr      r0, [sb]                 ; 020E7820 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E7824 1c0090e5
	add      r0, r0, #0x700           ; 020E7828 070c80e2
	ldrsh    r1, [r0, #0x96]          ; 020E782C f619d0e1
	strh     r1, [r0, #0x9a]          ; 020E7830 ba19c0e1
	b        .loc_020E784C            ; 020E7834 040000ea
.loc_020E7838:
	bl       Sub_020CB5F4             ; 020E7838 6d8fffeb
	ldr      r1, [sb]                 ; 020E783C 001099e5
	ldr      r1, [r1, #0x1c]          ; 020E7840 1c1091e5
	add      r1, r1, #0x700           ; 020E7844 071c81e2
	strh     r0, [r1, #0x9a]          ; 020E7848 ba09c1e1
.loc_020E784C:
	mov      r0, #1                   ; 020E784C 0100a0e3
	bl       Sub_020E2DB4             ; 020E7850 57edffeb
	ldr      r0, [sb]                 ; 020E7854 000099e5
	ldr      r3, [r0, #0x1c]          ; 020E7858 1c3090e5
	add      r0, r3, #0x700           ; 020E785C 070c83e2
	ldrsh    r0, [r0, #0x9a]          ; 020E7860 fa09d0e1
	str      r0, [sp]                 ; 020E7864 00008de5
	ldr      r0, [r3, #0x79c]         ; 020E7868 9c0793e5
	ldr      r1, [r3, #0x7a0]         ; 020E786C a01793e5
	ldr      r2, [r3, #0x7a4]         ; 020E7870 a42793e5
	ldr      r3, [r3, #0x7a8]         ; 020E7874 a83793e5
	bl       Sub_020CB82C             ; 020E7878 eb8fffeb
	mov      r5, r0                   ; 020E787C 0050a0e1
	cmp      r5, #0xf                 ; 020E7880 0f0055e3
	addls    pc, pc, r5, lsl #2       ; 020E7884 05f18f90
	b        .loc_020E79B8            ; 020E7888 4a0000ea
.loc_020E788C:
	b        .loc_020E78CC            ; 020E788C 0e0000ea
.loc_020E7890:
	b        .loc_020E78FC            ; 020E7890 190000ea
.loc_020E7894:
	b        .loc_020E7908            ; 020E7894 1b0000ea
.loc_020E7898:
	b        .loc_020E7914            ; 020E7898 1d0000ea
.loc_020E789C:
	b        .loc_020E7918            ; 020E789C 1d0000ea
.loc_020E78A0:
	b        .loc_020E7924            ; 020E78A0 1f0000ea
.loc_020E78A4:
	b        .loc_020E7930            ; 020E78A4 210000ea
.loc_020E78A8:
	b        .loc_020E793C            ; 020E78A8 230000ea
.loc_020E78AC:
	b        .loc_020E7948            ; 020E78AC 250000ea
.loc_020E78B0:
	b        .loc_020E7954            ; 020E78B0 270000ea
.loc_020E78B4:
	b        .loc_020E7960            ; 020E78B4 290000ea
.loc_020E78B8:
	b        .loc_020E796C            ; 020E78B8 2b0000ea
.loc_020E78BC:
	b        .loc_020E7978            ; 020E78BC 2d0000ea
.loc_020E78C0:
	b        .loc_020E7984            ; 020E78C0 2f0000ea
.loc_020E78C4:
	b        .loc_020E7990            ; 020E78C4 310000ea
.loc_020E78C8:
	b        .loc_020E799C            ; 020E78C8 330000ea
.loc_020E78CC:
	mov      r3, #0                   ; 020E78CC 0030a0e3
	str      r3, [sp]                 ; 020E78D0 00308de5
	mov      r0, #0x28                ; 020E78D4 2800a0e3
	mov      r1, #0x29                ; 020E78D8 2910a0e3
	mov      r2, #0x2a                ; 020E78DC 2a20a0e3
	bl       Sub_020E6A80             ; 020E78E0 66fcffeb
	ldr      r0, [sb]                 ; 020E78E4 000099e5
	mov      r1, #0x22                ; 020E78E8 2210a0e3
	ldr      r0, [r0, #0x1c]          ; 020E78EC 1c0090e5
	add      r0, r0, #0x100           ; 020E78F0 010c80e2
	strh     r1, [r0, #0x68]          ; 020E78F4 b816c0e1
	b        .loc_020E79B8            ; 020E78F8 2e0000ea
.loc_020E78FC:
	ldr      r1, [sb]                 ; 020E78FC 001099e5
	mov      r0, #0x1a                ; 020E7900 1a00a0e3
.loc_020E7904:
	b        .loc_020E79A4            ; 020E7904 260000ea
.loc_020E7908:
	ldr      r1, [sb]                 ; 020E7908 001099e5
	mov      r0, #0x1b                ; 020E790C 1b00a0e3
	b        .loc_020E7904            ; 020E7910 fbffffea
.loc_020E7914:
	b        .loc_020E799C            ; 020E7914 200000ea
.loc_020E7918:
	ldr      r1, [sb]                 ; 020E7918 001099e5
	mov      r0, #0x1d                ; 020E791C 1d00a0e3
	b        .loc_020E7904            ; 020E7920 f7ffffea
.loc_020E7924:
	ldr      r1, [sb]                 ; 020E7924 001099e5
	mov      r0, #0x1e                ; 020E7928 1e00a0e3
	b        .loc_020E7904            ; 020E792C f4ffffea
.loc_020E7930:
	ldr      r1, [sb]                 ; 020E7930 001099e5
	mov      r0, #0x1f                ; 020E7934 1f00a0e3
	b        .loc_020E7904            ; 020E7938 f1ffffea
.loc_020E793C:
	ldr      r1, [sb]                 ; 020E793C 001099e5
	mov      r0, #0x20                ; 020E7940 2000a0e3
	b        .loc_020E7904            ; 020E7944 eeffffea
.loc_020E7948:
	ldr      r1, [sb]                 ; 020E7948 001099e5
	mov      r0, #0x21                ; 020E794C 2100a0e3
	b        .loc_020E7904            ; 020E7950 ebffffea
.loc_020E7954:
	ldr      r1, [sb]                 ; 020E7954 001099e5
	mov      r0, #0x22                ; 020E7958 2200a0e3
	b        .loc_020E7904            ; 020E795C e8ffffea
.loc_020E7960:
	ldr      r1, [sb]                 ; 020E7960 001099e5
	mov      r0, #0x23                ; 020E7964 2300a0e3
	b        .loc_020E7904            ; 020E7968 e5ffffea
.loc_020E796C:
	ldr      r1, [sb]                 ; 020E796C 001099e5
	mov      r0, #0x24                ; 020E7970 2400a0e3
	b        .loc_020E7904            ; 020E7974 e2ffffea
.loc_020E7978:
	ldr      r1, [sb]                 ; 020E7978 001099e5
	mov      r0, #0x25                ; 020E797C 2500a0e3
	b        .loc_020E7904            ; 020E7980 dfffffea
.loc_020E7984:
	ldr      r1, [sb]                 ; 020E7984 001099e5
	mov      r0, #0x26                ; 020E7988 2600a0e3
	b        .loc_020E7904            ; 020E798C dcffffea
.loc_020E7990:
	ldr      r1, [sb]                 ; 020E7990 001099e5
	mov      r0, #0x27                ; 020E7994 2700a0e3
	b        .loc_020E7904            ; 020E7998 d9ffffea
.loc_020E799C:
	ldr      r1, [sb]                 ; 020E799C 001099e5
	mov      r0, #0x1c                ; 020E79A0 1c00a0e3
.loc_020E79A4:
	ldr      r1, [r1, #0x1c]          ; 020E79A4 1c1091e5
	mov      r2, #6                   ; 020E79A8 0620a0e3
	add      r1, r1, #0x96            ; 020E79AC 961081e2
	add      r1, r1, #0x400           ; 020E79B0 011b81e2
	bl       MsgCopyStringPack1       ; 020E79B4 ee8effeb
.loc_020E79B8:
	cmp      r5, #0                   ; 020E79B8 000055e3
	beq      .loc_020E79E8            ; 020E79BC 0900000a
	ldr      r0, [sb]                 ; 020E79C0 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E79C4 1c0090e5
	add      r0, r0, #0x96            ; 020E79C8 960080e2
	add      r0, r0, #0x400           ; 020E79CC 010b80e2
	bl       Sub_020E6BE0             ; 020E79D0 82fcffeb
	ldr      r0, [sb]                 ; 020E79D4 000099e5
	mov      r1, #0x21                ; 020E79D8 2110a0e3
	ldr      r0, [r0, #0x1c]          ; 020E79DC 1c0090e5
	add      r0, r0, #0x100           ; 020E79E0 010c80e2
	strh     r1, [r0, #0x68]          ; 020E79E4 b816c0e1
.loc_020E79E8:
	cmp      r6, #0                   ; 020E79E8 000056e3
	mov      r6, #0                   ; 020E79EC 0060a0e3
	ldr      r5, [pc, #0x3c0]         ; 020E79F0 c0539fe5
	beq      .loc_020E8A68            ; 020E79F4 1b04000a
	mov      r0, r4                   ; 020E79F8 0400a0e1
	bl       Sub_020EA1C4             ; 020E79FC f00900eb
	mov      r3, r4                   ; 020E7A00 0430a0e1
	mov      r0, #0x2f                ; 020E7A04 2f00a0e3
	mov      r1, #0x30                ; 020E7A08 3010a0e3
	mov      r2, #0x31                ; 020E7A0C 3120a0e3
	str      r6, [sp]                 ; 020E7A10 00608de5
	bl       Sub_020E6A80             ; 020E7A14 19fcffeb
	ldr      r1, [r5]                 ; 020E7A18 001095e5
	mov      r0, r4                   ; 020E7A1C 0400a0e1
	ldr      r1, [r1, #0x1c]          ; 020E7A20 1c1091e5
	mov      r2, #0x20                ; 020E7A24 2020a0e3
	add      r1, r1, #0x100           ; 020E7A28 011c81e2
	strh     r2, [r1, #0x68]          ; 020E7A2C b826c1e1
	bl       Sub_020E2DB4             ; 020E7A30 dfecffeb
	mov      r0, r6                   ; 020E7A34 0600a0e1
	bl       Sub_020E6C50             ; 020E7A38 84fcffeb
	mov      r0, r6                   ; 020E7A3C 0600a0e1
	b        .loc_020E725C            ; 020E7A40 05feffea
.loc_020E7A44:
	cmp      r0, #0x20                ; 020E7A44 200050e3
	bne      .loc_020E7AB0            ; 020E7A48 1800001a
	mov      r7, #0x1f                ; 020E7A4C 1f70a0e3
	mov      r5, #2                   ; 020E7A50 0250a0e3
	bl       MsgWindowIsClosed        ; 020E7A54 43ccfeeb
	cmp      r0, #0                   ; 020E7A58 000050e3
	beq      .loc_020E8A68            ; 020E7A5C 0104000a
	mov      r0, r6                   ; 020E7A60 0600a0e1
	bl       Sub_020E2DB4             ; 020E7A64 d2ecffeb
	ldr      r0, [sb]                 ; 020E7A68 000099e5
	ldr      r1, [r0, #0x1c]          ; 020E7A6C 1c1090e5
	ldr      r0, [r1, #0x164]         ; 020E7A70 640191e5
	cmp      r0, #0                   ; 020E7A74 000050e3
	add      r0, r1, #0x100           ; 020E7A78 010c81e2
	strhne   r7, [r0, #0x68]          ; 020E7A7C b876c011
	bne      .loc_020E8A68            ; 020E7A80 f803001a
	strh     r4, [r0, #0x68]          ; 020E7A84 b846c0e1
	ldr      r0, [sb]                 ; 020E7A88 000099e5
	mov      r1, r6                   ; 020E7A8C 0610a0e1
	ldr      r0, [r0, #0x1c]          ; 020E7A90 1c0090e5
	mov      r2, r6                   ; 020E7A94 0620a0e1
	add      r3, r0, #0x100           ; 020E7A98 013c80e2
	mov      r0, #0x400               ; 020E7A9C 010ba0e3
	strh     r5, [r3, #0x6c]          ; 020E7AA0 bc56c3e1
	bl       Sub_020E30A4             ; 020E7AA4 7eedffeb
	bl       Sub_020E32D8             ; 020E7AA8 0aeeffeb
	b        .loc_020E8A68            ; 020E7AAC ed0300ea
.loc_020E7AB0:
	cmp      r0, #0x21                ; 020E7AB0 210050e3
	bne      .loc_020E7ACC            ; 020E7AB4 0400001a
	mov      r4, #0x1f                ; 020E7AB8 1f40a0e3
	bl       MsgWindowIsClosed        ; 020E7ABC 29ccfeeb
	cmp      r0, #0                   ; 020E7AC0 000050e3
	beq      .loc_020E8A68            ; 020E7AC4 e703000a
	b        .loc_020E7510            ; 020E7AC8 90feffea
.loc_020E7ACC:
	cmp      r0, #0x22                ; 020E7ACC 220050e3
	bne      .loc_020E7BEC            ; 020E7AD0 4500001a
	mov      r4, #0x1f                ; 020E7AD4 1f40a0e3
	bl       MsgWindowIsClosed        ; 020E7AD8 22ccfeeb
	cmp      r0, #0                   ; 020E7ADC 000050e3
	beq      .loc_020E8A68            ; 020E7AE0 e003000a
	ldr      r0, [sb]                 ; 020E7AE4 000099e5
	ldr      r1, [r0, #0x1c]          ; 020E7AE8 1c1090e5
	ldr      r0, [r1, #0x164]         ; 020E7AEC 640191e5
	cmp      r0, #0                   ; 020E7AF0 000050e3
	bne      .loc_020E7BE8            ; 020E7AF4 3b00001a
	ldr      r0, [r1, #0x79c]         ; 020E7AF8 9c0791e5
	ldr      r1, [r1, #0x7a0]         ; 020E7AFC a01791e5
	bl       Sub_020CB5F4             ; 020E7B00 bb8effeb
	cmp      r0, #0                   ; 020E7B04 000050e3
	beq      .loc_020E7B28            ; 020E7B08 0600000a
	ldr      r0, [sb]                 ; 020E7B0C 000099e5
	ldr      r1, [r0, #0x1c]          ; 020E7B10 1c1090e5
	ldr      r0, [r1, #0x7a4]         ; 020E7B14 a40791e5
	ldr      r1, [r1, #0x7a8]         ; 020E7B18 a81791e5
	bl       Sub_020CB5F4             ; 020E7B1C b48effeb
	cmp      r0, #0                   ; 020E7B20 000050e3
	bne      .loc_020E7BE4            ; 020E7B24 2e00001a
.loc_020E7B28:
	ldr      r0, [sb]                 ; 020E7B28 000099e5
	mov      r4, #0                   ; 020E7B2C 0040a0e3
	ldr      r0, [r0, #0x1c]          ; 020E7B30 1c0090e5
	ldr      r1, [r0, #0x7a0]         ; 020E7B34 a01790e5
	ldr      r0, [r0, #0x79c]         ; 020E7B38 9c0790e5
	cmp      r1, #0                   ; 020E7B3C 000051e3
	cmpeq    r0, #0                   ; 020E7B40 00005003
	beq      .loc_020E7B6C            ; 020E7B44 0800000a
	bl       SaveDigimonFindSlot      ; 020E7B48 ac18ffeb
	bl       SaveDigimonGet           ; 020E7B4C c418ffeb
	ldrsh    r2, [r0, #0x4e]          ; 020E7B50 fe24d0e1
	sub      r1, r4, #1               ; 020E7B54 011044e2
	cmp      r2, r1                   ; 020E7B58 010052e1
	ldrsheq  r1, [r0, #0x50]          ; 020E7B5C f015d001
	subeq    r0, r4, #1               ; 020E7B60 01004402
	cmpeq    r1, r0                   ; 020E7B64 00005101
	orrne    r4, r4, #1               ; 020E7B68 01408413
.loc_020E7B6C:
	ldr      r0, [sb]                 ; 020E7B6C 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E7B70 1c0090e5
	ldr      r1, [r0, #0x7a8]         ; 020E7B74 a81790e5
	ldr      r0, [r0, #0x7a4]         ; 020E7B78 a40790e5
	cmp      r1, r7                   ; 020E7B7C 070051e1
	cmpeq    r0, r7                   ; 020E7B80 07005001
	beq      .loc_020E7BAC            ; 020E7B84 0800000a
	bl       SaveDigimonFindSlot      ; 020E7B88 9c18ffeb
	bl       SaveDigimonGet           ; 020E7B8C b418ffeb
	ldrsh    r2, [r0, #0x4e]          ; 020E7B90 fe24d0e1
	sub      r1, r7, #1               ; 020E7B94 011047e2
	cmp      r2, r1                   ; 020E7B98 010052e1
	ldrsheq  r1, [r0, #0x50]          ; 020E7B9C f015d001
	subeq    r0, r7, #1               ; 020E7BA0 01004702
	cmpeq    r1, r0                   ; 020E7BA4 00005101
	orrne    r4, r4, #2               ; 020E7BA8 02408413
.loc_020E7BAC:
	cmp      r4, #0                   ; 020E7BAC 000054e3
	beq      .loc_020E7BD8            ; 020E7BB0 0800000a
	mov      r0, #0x2b                ; 020E7BB4 2b00a0e3
	mov      r1, #0x2c                ; 020E7BB8 2c10a0e3
	mov      r2, #0x2d                ; 020E7BBC 2d20a0e3
	mov      r3, #1                   ; 020E7BC0 0130a0e3
	str      r7, [sp]                 ; 020E7BC4 00708de5
	bl       Sub_020E6A80             ; 020E7BC8 acfbffeb
	ldr      r0, [sb]                 ; 020E7BCC 000099e5
	mov      r1, #0x25                ; 020E7BD0 2510a0e3
	b        .loc_020E7288            ; 020E7BD4 abfdffea
.loc_020E7BD8:
	ldr      r0, [sb]                 ; 020E7BD8 000099e5
	mov      r1, #0x23                ; 020E7BDC 2310a0e3
	b        .loc_020E7288            ; 020E7BE0 a8fdffea
.loc_020E7BE4:
	b        .loc_020E7BD8            ; 020E7BE4 fbffffea
.loc_020E7BE8:
	b        .loc_020E7510            ; 020E7BE8 48feffea
.loc_020E7BEC:
	cmp      r0, #0x23                ; 020E7BEC 230050e3
	bne      .loc_020E7CD8            ; 020E7BF0 3800001a
	add      r0, r3, #0x700           ; 020E7BF4 070c83e2
	ldrsh    r2, [r0, #0x98]          ; 020E7BF8 f829d0e1
	ldr      r0, [r3, #0x79c]         ; 020E7BFC 9c0793e5
	ldr      r1, [r3, #0x7a0]         ; 020E7C00 a01793e5
	bl       Sub_020CBACC             ; 020E7C04 b08fffeb
	ldr      r0, [sb]                 ; 020E7C08 000099e5
	ldr      r2, [r0, #0x1c]          ; 020E7C0C 1c2090e5
	ldr      r1, [r2, #0x7a8]         ; 020E7C10 a81792e5
	ldr      r0, [r2, #0x7a4]         ; 020E7C14 a40792e5
	cmp      r1, r6                   ; 020E7C18 060051e1
	cmpeq    r0, r6                   ; 020E7C1C 06005001
	beq      .loc_020E7C30            ; 020E7C20 0200000a
	add      r2, r2, #0x700           ; 020E7C24 072c82e2
	ldrsh    r2, [r2, #0x9a]          ; 020E7C28 fa29d2e1
	bl       Sub_020CBACC             ; 020E7C2C a68fffeb
.loc_020E7C30:
	ldr      r0, [sb]                 ; 020E7C30 000099e5
	ldr      r1, [r0, #0x1c]          ; 020E7C34 1c1090e5
	add      r0, r1, #0x700           ; 020E7C38 070c81e2
	ldrsh    r2, [r0, #0x9a]          ; 020E7C3C fa29d0e1
	ldr      r0, [r1, #0x79c]         ; 020E7C40 9c0791e5
	ldr      r1, [r1, #0x7a0]         ; 020E7C44 a01791e5
	bl       Sub_020CBB20             ; 020E7C48 b48fffeb
	ldr      r0, [sb]                 ; 020E7C4C 000099e5
	ldr      r2, [r0, #0x1c]          ; 020E7C50 1c2090e5
	ldr      r1, [r2, #0x7a8]         ; 020E7C54 a81792e5
	ldr      r0, [r2, #0x7a4]         ; 020E7C58 a40792e5
	cmp      r1, r7                   ; 020E7C5C 070051e1
	cmpeq    r0, r7                   ; 020E7C60 07005001
	beq      .loc_020E7C74            ; 020E7C64 0200000a
	add      r2, r2, #0x700           ; 020E7C68 072c82e2
	ldrsh    r2, [r2, #0x98]          ; 020E7C6C f829d2e1
	bl       Sub_020CBB20             ; 020E7C70 aa8fffeb
.loc_020E7C74:
	ldr      r0, [sb]                 ; 020E7C74 000099e5
	mov      r1, r7                   ; 020E7C78 0710a0e1
	ldr      r0, [r0, #0x1c]          ; 020E7C7C 1c0090e5
	add      r0, r0, #0x700           ; 020E7C80 070c80e2
	ldrsh    r0, [r0, #0x96]          ; 020E7C84 f609d0e1
	bl       Sub_020E6588             ; 020E7C88 3efaffeb
	bl       Sub_02093198             ; 020E7C8C 41adfeeb
	mov      r1, r7                   ; 020E7C90 0710a0e1
	mov      r2, r7                   ; 020E7C94 0720a0e1
	mov      r0, #0x400               ; 020E7C98 010ba0e3
	bl       Sub_020E30A4             ; 020E7C9C 00edffeb
	bl       Sub_020E32D8             ; 020E7CA0 8cedffeb
	ldr      r1, [sb]                 ; 020E7CA4 001099e5
	mov      r0, #0x2e                ; 020E7CA8 2e00a0e3
	ldr      r1, [r1, #0x1c]          ; 020E7CAC 1c1091e5
	mov      r2, #6                   ; 020E7CB0 0620a0e3
	add      r1, r1, #0x96            ; 020E7CB4 961081e2
	add      r1, r1, #0x400           ; 020E7CB8 011b81e2
	bl       MsgCopyStringPack1       ; 020E7CBC 2c8effeb
	ldr      r0, [sb]                 ; 020E7CC0 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E7CC4 1c0090e5
	add      r0, r0, #0x96            ; 020E7CC8 960080e2
	add      r0, r0, #0x400           ; 020E7CCC 010b80e2
	bl       Sub_020E6BE0             ; 020E7CD0 c2fbffeb
	b        .loc_020E6F38            ; 020E7CD4 97fcffea
.loc_020E7CD8:
	cmp      r0, #0x24                ; 020E7CD8 240050e3
	bne      .loc_020E7D2C            ; 020E7CDC 1200001a
	mov      r5, #2                   ; 020E7CE0 0250a0e3
	bl       MsgWindowIsClosed        ; 020E7CE4 9fcbfeeb
	cmp      r0, #0                   ; 020E7CE8 000050e3
	beq      .loc_020E8A68            ; 020E7CEC 5d03000a
	ldr      r0, [sb]                 ; 020E7CF0 000099e5
	mov      r1, r6                   ; 020E7CF4 0610a0e1
	ldr      r0, [r0, #0x1c]          ; 020E7CF8 1c0090e5
	mov      r2, r6                   ; 020E7CFC 0620a0e1
	add      r0, r0, #0x100           ; 020E7D00 010c80e2
	strh     r4, [r0, #0x68]          ; 020E7D04 b846c0e1
	ldr      r0, [sb]                 ; 020E7D08 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E7D0C 1c0090e5
	add      r3, r0, #0x100           ; 020E7D10 013c80e2
	mov      r0, #0x400               ; 020E7D14 010ba0e3
	strh     r5, [r3, #0x6c]          ; 020E7D18 bc56c3e1
	bl       Sub_020E30A4             ; 020E7D1C e0ecffeb
	bl       Sub_020E32D8             ; 020E7D20 6cedffeb
	mov      r0, r6                   ; 020E7D24 0600a0e1
	b        .loc_020E75F8            ; 020E7D28 32feffea
.loc_020E7D2C:
	cmp      r0, #0x25                ; 020E7D2C 250050e3
	bne      .loc_020E7D68            ; 020E7D30 0c00001a
	mov      r4, #0x1f                ; 020E7D34 1f40a0e3
	bl       MsgWindowIsClosed        ; 020E7D38 8acbfeeb
	cmp      r0, #0                   ; 020E7D3C 000050e3
	beq      .loc_020E8A68            ; 020E7D40 4803000a
	ldr      r0, [sb]                 ; 020E7D44 000099e5
	ldr      r1, [r0, #0x1c]          ; 020E7D48 1c1090e5
	ldr      r0, [r1, #0x164]         ; 020E7D4C 640191e5
	cmp      r0, #0                   ; 020E7D50 000050e3
	addeq    r0, r1, #0x100           ; 020E7D54 010c8102
	moveq    r1, #0x23                ; 020E7D58 2310a003
	strheq   r1, [r0, #0x68]          ; 020E7D5C b816c001
	beq      .loc_020E8A68            ; 020E7D60 4003000a
	b        .loc_020E7510            ; 020E7D64 e9fdffea
.loc_020E7D68:
	cmp      r0, #0x32                ; 020E7D68 320050e3
	bne      .loc_020E7E68            ; 020E7D6C 3d00001a
	mov      r4, #0x33                ; 020E7D70 3340a0e3
	bl       Sub_020E2E8C             ; 020E7D74 44ecffeb
	ldr      r2, [r8, #0x1c]          ; 020E7D78 1c2098e5
	str      r0, [r2, #0x79c]         ; 020E7D7C 9c0782e5
	str      r1, [r2, #0x7a0]         ; 020E7D80 a01782e5
	ldr      r1, [r8, #0x1c]          ; 020E7D84 1c1098e5
	ldr      r0, [r1, #0x79c]         ; 020E7D88 9c0791e5
	ldr      r1, [r1, #0x7a0]         ; 020E7D8C a01791e5
	bl       Sub_020CBA6C             ; 020E7D90 358fffeb
	mov      r5, r0                   ; 020E7D94 0050a0e1
	cmp      r5, #4                   ; 020E7D98 040055e3
	addls    pc, pc, r5, lsl #2       ; 020E7D9C 05f18f90
	b        .loc_020E7E44            ; 020E7DA0 270000ea
.loc_020E7DA4:
	b        .loc_020E7DD0            ; 020E7DA4 090000ea
.loc_020E7DA8:
	b        .loc_020E7E44            ; 020E7DA8 250000ea
.loc_020E7DAC:
	b        .loc_020E7E10            ; 020E7DAC 170000ea
.loc_020E7DB0:
	b        .loc_020E7E1C            ; 020E7DB0 190000ea
.loc_020E7DB4:
	b        .loc_020E7E28            ; 020E7DB4 1b0000ea
	.word    0x0223B42C          ; 020E7DB8
	.word    0x021448F0          ; 020E7DBC
	.word    0x0000FFE1          ; 020E7DC0
	.word    0x0000FFE3          ; 020E7DC4
	.word    0x0000FFE7          ; 020E7DC8
	.word    0x0000FFEF          ; 020E7DCC
.loc_020E7DD0:
	bl       Sub_020E2E8C             ; 020E7DD0 2decffeb
	bl       SaveDigimonFindSlot      ; 020E7DD4 0918ffeb
	bl       SaveDigimonGet           ; 020E7DD8 2118ffeb
	add      r0, r0, #0xe             ; 020E7DDC 0e0080e2
	str      r0, [sp]                 ; 020E7DE0 00008de5
	mov      r0, #0x3c                ; 020E7DE4 3c00a0e3
	mov      r1, #0x3d                ; 020E7DE8 3d10a0e3
	mov      r2, #0x3e                ; 020E7DEC 3e20a0e3
	mov      r3, #1                   ; 020E7DF0 0130a0e3
	bl       Sub_020E6A80             ; 020E7DF4 21fbffeb
	ldr      r0, [sb]                 ; 020E7DF8 000099e5
	mov      r1, #0x34                ; 020E7DFC 3410a0e3
	ldr      r0, [r0, #0x1c]          ; 020E7E00 1c0090e5
	add      r0, r0, #0x100           ; 020E7E04 010c80e2
	strh     r1, [r0, #0x68]          ; 020E7E08 b816c0e1
	b        .loc_020E7E44            ; 020E7E0C 0c0000ea
.loc_020E7E10:
	ldr      r1, [sb]                 ; 020E7E10 001099e5
	mov      r0, #0x39                ; 020E7E14 3900a0e3
	b        .loc_020E7E30            ; 020E7E18 040000ea
.loc_020E7E1C:
	ldr      r1, [sb]                 ; 020E7E1C 001099e5
	mov      r0, #0x3a                ; 020E7E20 3a00a0e3
	b        .loc_020E7E30            ; 020E7E24 010000ea
.loc_020E7E28:
	ldr      r1, [sb]                 ; 020E7E28 001099e5
	mov      r0, #0x3b                ; 020E7E2C 3b00a0e3
.loc_020E7E30:
	ldr      r1, [r1, #0x1c]          ; 020E7E30 1c1091e5
	mov      r2, #6                   ; 020E7E34 0620a0e3
	add      r1, r1, #0x96            ; 020E7E38 961081e2
	add      r1, r1, #0x400           ; 020E7E3C 011b81e2
	bl       MsgCopyStringPack1       ; 020E7E40 cb8dffeb
.loc_020E7E44:
	cmp      r5, #0                   ; 020E7E44 000055e3
	cmpne    r5, #1                   ; 020E7E48 01005513
	beq      .loc_020E8A68            ; 020E7E4C 0503000a
	ldr      r0, [sb]                 ; 020E7E50 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E7E54 1c0090e5
	add      r0, r0, #0x96            ; 020E7E58 960080e2
	add      r0, r0, #0x400           ; 020E7E5C 010b80e2
	bl       Sub_020E6BE0             ; 020E7E60 5efbffeb
	b        .loc_020E7518            ; 020E7E64 abfdffea
.loc_020E7E68:
	cmp      r0, #0x33                ; 020E7E68 330050e3
	mov      r8, #0xb                 ; 020E7E6C 0b80a0e3
	mov      sl, #8                   ; 020E7E70 08a0a0e3
	bne      .loc_020E7ED8            ; 020E7E74 1700001a
	bl       MsgWindowIsClosed        ; 020E7E78 3acbfeeb
	cmp      r0, #0                   ; 020E7E7C 000050e3
	beq      .loc_020E8A68            ; 020E7E80 f802000a
	mov      r0, r6                   ; 020E7E84 0600a0e1
	bl       Sub_020E2DB4             ; 020E7E88 c9ebffeb
	ldr      r0, [sb]                 ; 020E7E8C 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E7E90 1c0090e5
	add      r0, r0, #0x100           ; 020E7E94 010c80e2
	strh     r5, [r0, #0x68]          ; 020E7E98 b856c0e1
	bl       Sub_020E2E8C             ; 020E7E9C faebffeb
	cmp      r1, r6                   ; 020E7EA0 060051e1
	cmpeq    r0, r6                   ; 020E7EA4 06005001
	beq      .loc_020E7ED0            ; 020E7EA8 0800000a
	bl       SaveDigimonFindSlot      ; 020E7EAC d317ffeb
	bl       SaveDigimonGet           ; 020E7EB0 eb17ffeb
	ldr      r1, [sb, #4]             ; 020E7EB4 041099e5
	cmp      r1, #1                   ; 020E7EB8 010051e3
	bne      .loc_020E7EC8            ; 020E7EBC 0100001a
	bl       Sub_020F7860             ; 020E7EC0 663e00eb
	b        .loc_020E8A68            ; 020E7EC4 e70200ea
.loc_020E7EC8:
	bl       Sub_020F77D4             ; 020E7EC8 413e00eb
	b        .loc_020E8A68            ; 020E7ECC e50200ea
.loc_020E7ED0:
	bl       Sub_020F799C             ; 020E7ED0 b13e00eb
	b        .loc_020E8A68            ; 020E7ED4 e30200ea
.loc_020E7ED8:
	cmp      r0, #0x34                ; 020E7ED8 340050e3
	bne      .loc_020E7F28            ; 020E7EDC 1100001a
	bl       MsgWindowIsClosed        ; 020E7EE0 20cbfeeb
	cmp      r0, #0                   ; 020E7EE4 000050e3
	beq      .loc_020E8A68            ; 020E7EE8 de02000a
	ldr      r0, [sb]                 ; 020E7EEC 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E7EF0 1c0090e5
	ldr      r0, [r0, #0x164]         ; 020E7EF4 640190e5
	cmp      r0, #0                   ; 020E7EF8 000050e3
	bne      .loc_020E7F24            ; 020E7EFC 0800001a
	str      r6, [sp]                 ; 020E7F00 00608de5
	mov      r0, #0x3f                ; 020E7F04 3f00a0e3
	mov      r1, #0x2c                ; 020E7F08 2c10a0e3
	mov      r2, #0x2d                ; 020E7F0C 2d20a0e3
	mov      r3, #1                   ; 020E7F10 0130a0e3
	bl       Sub_020E6A80             ; 020E7F14 d9faffeb
	ldr      r0, [sb]                 ; 020E7F18 000099e5
	mov      r1, #0x35                ; 020E7F1C 3510a0e3
	b        .loc_020E7288            ; 020E7F20 d8fcffea
.loc_020E7F24:
	b        .loc_020E74DC            ; 020E7F24 6cfdffea
.loc_020E7F28:
	cmp      r0, #0x35                ; 020E7F28 350050e3
	bne      .loc_020E7F78            ; 020E7F2C 1100001a
	bl       MsgWindowIsClosed        ; 020E7F30 0ccbfeeb
	cmp      r0, #0                   ; 020E7F34 000050e3
	beq      .loc_020E8A68            ; 020E7F38 ca02000a
	ldr      r0, [sb]                 ; 020E7F3C 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E7F40 1c0090e5
	ldr      r0, [r0, #0x164]         ; 020E7F44 640190e5
	cmp      r0, #0                   ; 020E7F48 000050e3
	bne      .loc_020E7F74            ; 020E7F4C 0800001a
	str      r6, [sp]                 ; 020E7F50 00608de5
	mov      r0, #0x40                ; 020E7F54 4000a0e3
	mov      r1, #0x2c                ; 020E7F58 2c10a0e3
	mov      r2, #0x2d                ; 020E7F5C 2d20a0e3
	mov      r3, #1                   ; 020E7F60 0130a0e3
	bl       Sub_020E6A80             ; 020E7F64 c5faffeb
	ldr      r0, [sb]                 ; 020E7F68 000099e5
	mov      r1, #0x36                ; 020E7F6C 3610a0e3
	b        .loc_020E7288            ; 020E7F70 c4fcffea
.loc_020E7F74:
	b        .loc_020E74DC            ; 020E7F74 58fdffea
.loc_020E7F78:
	cmp      r0, #0x36                ; 020E7F78 360050e3
	bne      .loc_020E8080            ; 020E7F7C 3f00001a
	mov      r4, #0x33                ; 020E7F80 3340a0e3
	bl       MsgWindowIsClosed        ; 020E7F84 f7cafeeb
	cmp      r0, #0                   ; 020E7F88 000050e3
	beq      .loc_020E8A68            ; 020E7F8C b502000a
	ldr      r0, [sb]                 ; 020E7F90 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E7F94 1c0090e5
	ldr      r0, [r0, #0x164]         ; 020E7F98 640190e5
	cmp      r0, #0                   ; 020E7F9C 000050e3
	bne      .loc_020E807C            ; 020E7FA0 3500001a
	bl       Sub_020E2E8C             ; 020E7FA4 b8ebffeb
	mov      r7, r0                   ; 020E7FA8 0070a0e1
	mov      r8, r1                   ; 020E7FAC 0180a0e1
	bl       SaveDigimonFindSlot      ; 020E7FB0 9217ffeb
	bl       SaveDigimonGet           ; 020E7FB4 aa17ffeb
	mov      r5, r0                   ; 020E7FB8 0050a0e1
	bl       Memcpy_020A50FC          ; 020E7FBC 4ef4feeb
	mov      r0, r6                   ; 020E7FC0 0600a0e1
	add      r1, r5, #0xe             ; 020E7FC4 0e1085e2
	bl       MsgNameSlotSet           ; 020E7FC8 5bf4feeb
	ldr      r1, [sb]                 ; 020E7FCC 001099e5
	mov      r0, #0x41                ; 020E7FD0 4100a0e3
	ldr      r1, [r1, #0x1c]          ; 020E7FD4 1c1091e5
	mov      r2, #6                   ; 020E7FD8 0620a0e3
	add      r1, r1, #0x16            ; 020E7FDC 161081e2
	add      r1, r1, #0x500           ; 020E7FE0 051c81e2
	bl       MsgCopyStringPack1       ; 020E7FE4 628dffeb
	ldr      r0, [sb]                 ; 020E7FE8 000099e5
	mov      r2, #0x40                ; 020E7FEC 4020a0e3
	ldr      r1, [r0, #0x1c]          ; 020E7FF0 1c1090e5
	add      r0, r1, #0x16            ; 020E7FF4 160081e2
	add      r1, r1, #0x96            ; 020E7FF8 961081e2
	add      r0, r0, #0x500           ; 020E7FFC 050c80e2
	add      r1, r1, #0x400           ; 020E8000 011b81e2
	bl       MsgExpandEscapes         ; 020E8004 4df2feeb
	ldr      r0, [sb]                 ; 020E8008 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E800C 1c0090e5
	add      r0, r0, #0x96            ; 020E8010 960080e2
	add      r0, r0, #0x400           ; 020E8014 010b80e2
	bl       Sub_020E6BE0             ; 020E8018 f0faffeb
	ldrsh    r0, [r5, #0xc]           ; 020E801C fc00d5e1
	bl       DexGetScanRate           ; 020E8020 b819ffeb
	cmp      r0, #0x64                ; 020E8024 640050e3
	bge      .loc_020E8038            ; 020E8028 020000aa
	ldrsh    r0, [r5, #0xc]           ; 020E802C fc00d5e1
	mov      r1, #0x64                ; 020E8030 6410a0e3
	bl       Sub_020AE72C             ; 020E8034 bc19ffeb
.loc_020E8038:
	mov      r0, r7                   ; 020E8038 0700a0e1
	mov      r1, r8                   ; 020E803C 0810a0e1
	bl       Sub_020AE11C             ; 020E8040 3518ffeb
	ldr      r0, [sb]                 ; 020E8044 000099e5
	mov      r1, #0                   ; 020E8048 0010a0e3
	ldr      r0, [r0, #0x1c]          ; 020E804C 1c0090e5
	add      r0, r0, #0x700           ; 020E8050 070c80e2
	ldrsh    r0, [r0, #0x96]          ; 020E8054 f609d0e1
	bl       Sub_020E6588             ; 020E8058 4af9ffeb
	bl       Sub_02093198             ; 020E805C 4dacfeeb
	ldr      r5, [sb]                 ; 020E8060 005099e5
	bl       Sub_020E2E8C             ; 020E8064 88ebffeb
	ldr      r2, [r5, #0x1c]          ; 020E8068 1c2095e5
	str      r0, [r2, #0x79c]         ; 020E806C 9c0782e5
	str      r1, [r2, #0x7a0]         ; 020E8070 a01782e5
	ldr      r0, [r5, #0x1c]          ; 020E8074 1c0095e5
	b        .loc_020E7520            ; 020E8078 28fdffea
.loc_020E807C:
	b        .loc_020E74DC            ; 020E807C 16fdffea
.loc_020E8080:
	cmp      r0, #0x3c                ; 020E8080 3c0050e3
	bne      .loc_020E80AC            ; 020E8084 0800001a
	bl       Sub_020E2E8C             ; 020E8088 7febffeb
	bl       SaveDigimonFindSlot      ; 020E808C 5b17ffeb
	bl       SaveDigimonGet           ; 020E8090 7317ffeb
	add      r0, r0, #0xe             ; 020E8094 0e0080e2
	str      r0, [sp]                 ; 020E8098 00008de5
	mov      r0, #0x33                ; 020E809C 3300a0e3
	mov      r1, #0x34                ; 020E80A0 3410a0e3
	mov      r2, #0x35                ; 020E80A4 3520a0e3
	b        .loc_020E8218            ; 020E80A8 5a0000ea
.loc_020E80AC:
	cmp      r0, #0x3d                ; 020E80AC 3d0050e3
	bne      .loc_020E80FC            ; 020E80B0 1100001a
	bl       MsgWindowIsClosed        ; 020E80B4 abcafeeb
	cmp      r0, #0                   ; 020E80B8 000050e3
	beq      .loc_020E8A68            ; 020E80BC 6902000a
	ldr      r0, [sb]                 ; 020E80C0 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E80C4 1c0090e5
	ldr      r0, [r0, #0x164]         ; 020E80C8 640190e5
	cmp      r0, #0                   ; 020E80CC 000050e3
	bne      .loc_020E80F8            ; 020E80D0 0800001a
	str      r6, [sp]                 ; 020E80D4 00608de5
	mov      r0, #0x36                ; 020E80D8 3600a0e3
	mov      r1, #0x2c                ; 020E80DC 2c10a0e3
	mov      r2, #0x2d                ; 020E80E0 2d20a0e3
	mov      r3, #1                   ; 020E80E4 0130a0e3
	bl       Sub_020E6A80             ; 020E80E8 64faffeb
	ldr      r0, [sb]                 ; 020E80EC 000099e5
	mov      r1, #0x3e                ; 020E80F0 3e10a0e3
	b        .loc_020E7288            ; 020E80F4 63fcffea
.loc_020E80F8:
	b        .loc_020E74DC            ; 020E80F8 f7fcffea
.loc_020E80FC:
	cmp      r0, #0x3e                ; 020E80FC 3e0050e3
	bne      .loc_020E8200            ; 020E8100 3e00001a
	mov      r4, #0x33                ; 020E8104 3340a0e3
	bl       MsgWindowIsClosed        ; 020E8108 96cafeeb
	cmp      r0, #0                   ; 020E810C 000050e3
	beq      .loc_020E8A68            ; 020E8110 5402000a
	ldr      r0, [sb]                 ; 020E8114 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E8118 1c0090e5
	ldr      r0, [r0, #0x164]         ; 020E811C 640190e5
	cmp      r0, #0                   ; 020E8120 000050e3
	bne      .loc_020E81FC            ; 020E8124 3400001a
	bl       Sub_020E2E8C             ; 020E8128 57ebffeb
	mov      r5, r0                   ; 020E812C 0050a0e1
	mov      r7, r1                   ; 020E8130 0170a0e1
	bl       SaveDigimonFindSlot      ; 020E8134 3117ffeb
	bl       SaveDigimonGet           ; 020E8138 4917ffeb
	mov      r8, r0                   ; 020E813C 0080a0e1
	bl       Memcpy_020A50FC          ; 020E8140 edf3feeb
	add      r1, r8, #0xe             ; 020E8144 0e1088e2
	mov      r0, r6                   ; 020E8148 0600a0e1
	bl       MsgNameSlotSet           ; 020E814C faf3feeb
	ldr      r1, [sb]                 ; 020E8150 001099e5
	mov      r0, #0x38                ; 020E8154 3800a0e3
	ldr      r1, [r1, #0x1c]          ; 020E8158 1c1091e5
	mov      r2, #6                   ; 020E815C 0620a0e3
	add      r1, r1, #0x16            ; 020E8160 161081e2
	add      r1, r1, #0x500           ; 020E8164 051c81e2
	bl       MsgCopyStringPack1       ; 020E8168 018dffeb
	ldr      r0, [sb]                 ; 020E816C 000099e5
	mov      r2, #0x40                ; 020E8170 4020a0e3
	ldr      r1, [r0, #0x1c]          ; 020E8174 1c1090e5
	add      r0, r1, #0x16            ; 020E8178 160081e2
	add      r1, r1, #0x96            ; 020E817C 961081e2
	add      r0, r0, #0x500           ; 020E8180 050c80e2
	add      r1, r1, #0x400           ; 020E8184 011b81e2
	bl       MsgExpandEscapes         ; 020E8188 ecf1feeb
	ldr      r0, [sb]                 ; 020E818C 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E8190 1c0090e5
	add      r0, r0, #0x96            ; 020E8194 960080e2
	add      r0, r0, #0x400           ; 020E8198 010b80e2
	bl       Sub_020E6BE0             ; 020E819C 8ffaffeb
	mov      r0, r5                   ; 020E81A0 0500a0e1
	mov      r1, r7                   ; 020E81A4 0710a0e1
	bl       Sub_020AE11C             ; 020E81A8 db17ffeb
	ldr      r0, [sb]                 ; 020E81AC 000099e5
	mov      r1, r6                   ; 020E81B0 0610a0e1
	ldr      r0, [r0, #0x1c]          ; 020E81B4 1c0090e5
	add      r0, r0, #0x700           ; 020E81B8 070c80e2
	ldrsh    r0, [r0, #0x96]          ; 020E81BC f609d0e1
	bl       Sub_020E6588             ; 020E81C0 f0f8ffeb
	bl       Sub_02093198             ; 020E81C4 f3abfeeb
	ldr      r5, [sb]                 ; 020E81C8 005099e5
	bl       Sub_020E2E8C             ; 020E81CC 2eebffeb
	ldr      r2, [r5, #0x1c]          ; 020E81D0 1c2095e5
	str      r0, [r2, #0x79c]         ; 020E81D4 9c0782e5
	str      r1, [r2, #0x7a0]         ; 020E81D8 a01782e5
	ldr      r1, [r5, #0x1c]          ; 020E81DC 1c1095e5
	ldr      r0, [r1, #0x79c]         ; 020E81E0 9c0791e5
	ldr      r1, [r1, #0x7a0]         ; 020E81E4 a01791e5
	cmp      r1, r6                   ; 020E81E8 060051e1
	cmpeq    r0, r6                   ; 020E81EC 06005001
	bne      .loc_020E81F8            ; 020E81F0 0000001a
	bl       Sub_020F799C             ; 020E81F4 e83d00eb
.loc_020E81F8:
	b        .loc_020E7518            ; 020E81F8 c6fcffea
.loc_020E81FC:
	b        .loc_020E74DC            ; 020E81FC b6fcffea
.loc_020E8200:
	cmp      r0, #0x46                ; 020E8200 460050e3
	bne      .loc_020E8224            ; 020E8204 0600001a
	str      r6, [sp]                 ; 020E8208 00608de5
	mov      r0, #0x42                ; 020E820C 4200a0e3
	mov      r1, #0x2c                ; 020E8210 2c10a0e3
	mov      r2, #0x2d                ; 020E8214 2d20a0e3
.loc_020E8218:
	mov      r3, #1                   ; 020E8218 0130a0e3
	bl       Sub_020E6A80             ; 020E821C 17faffeb
	b        .loc_020E6F38            ; 020E8220 44fbffea
.loc_020E8224:
	cmp      r0, #0x47                ; 020E8224 470050e3
	bne      .loc_020E8274            ; 020E8228 1100001a
	bl       MsgWindowIsClosed        ; 020E822C 4dcafeeb
	cmp      r0, #0                   ; 020E8230 000050e3
	beq      .loc_020E8A68            ; 020E8234 0b02000a
	ldr      r0, [sb]                 ; 020E8238 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E823C 1c0090e5
	ldr      r0, [r0, #0x164]         ; 020E8240 640190e5
	cmp      r0, #0                   ; 020E8244 000050e3
	bne      .loc_020E8270            ; 020E8248 0800001a
	str      r6, [sp]                 ; 020E824C 00608de5
	mov      r0, #0x43                ; 020E8250 4300a0e3
	mov      r1, #0x2c                ; 020E8254 2c10a0e3
	mov      r2, #0x2d                ; 020E8258 2d20a0e3
	mov      r3, #1                   ; 020E825C 0130a0e3
	bl       Sub_020E6A80             ; 020E8260 06faffeb
	ldr      r0, [sb]                 ; 020E8264 000099e5
	mov      r1, #0x48                ; 020E8268 4810a0e3
	b        .loc_020E7288            ; 020E826C 05fcffea
.loc_020E8270:
	b        .loc_020E74DC            ; 020E8270 99fcffea
.loc_020E8274:
	cmp      r0, #0x48                ; 020E8274 480050e3
	bne      .loc_020E82C4            ; 020E8278 1100001a
	bl       MsgWindowIsClosed        ; 020E827C 39cafeeb
	cmp      r0, #0                   ; 020E8280 000050e3
	beq      .loc_020E8A68            ; 020E8284 f701000a
	ldr      r0, [sb]                 ; 020E8288 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E828C 1c0090e5
	ldr      r0, [r0, #0x164]         ; 020E8290 640190e5
	cmp      r0, #0                   ; 020E8294 000050e3
	bne      .loc_020E82C0            ; 020E8298 0800001a
	str      r6, [sp]                 ; 020E829C 00608de5
	mov      r0, #0x44                ; 020E82A0 4400a0e3
	mov      r1, #0x2c                ; 020E82A4 2c10a0e3
	mov      r2, #0x2d                ; 020E82A8 2d20a0e3
	mov      r3, #1                   ; 020E82AC 0130a0e3
	bl       Sub_020E6A80             ; 020E82B0 f2f9ffeb
	ldr      r0, [sb]                 ; 020E82B4 000099e5
	mov      r1, #0x49                ; 020E82B8 4910a0e3
	b        .loc_020E7288            ; 020E82BC f1fbffea
.loc_020E82C0:
	b        .loc_020E74DC            ; 020E82C0 85fcffea
.loc_020E82C4:
	cmp      r0, #0x49                ; 020E82C4 490050e3
	bne      .loc_020E8398            ; 020E82C8 3200001a
	mov      r4, #0x33                ; 020E82CC 3340a0e3
	bl       MsgWindowIsClosed        ; 020E82D0 24cafeeb
	cmp      r0, #0                   ; 020E82D4 000050e3
	beq      .loc_020E8A68            ; 020E82D8 e201000a
	ldr      r0, [sb]                 ; 020E82DC 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E82E0 1c0090e5
	ldr      r0, [r0, #0x164]         ; 020E82E4 640190e5
	cmp      r0, #0                   ; 020E82E8 000050e3
	bne      .loc_020E8394            ; 020E82EC 2800001a
	bl       Sub_020E2E8C             ; 020E82F0 e5eaffeb
	ldr      r1, [sb]                 ; 020E82F4 001099e5
	mov      r0, #0x45                ; 020E82F8 4500a0e3
	ldr      r1, [r1, #0x1c]          ; 020E82FC 1c1091e5
	mov      r2, #6                   ; 020E8300 0620a0e3
	add      r1, r1, #0x96            ; 020E8304 961081e2
	add      r1, r1, #0x400           ; 020E8308 011b81e2
	bl       MsgCopyStringPack1       ; 020E830C 988cffeb
	ldr      r0, [sb]                 ; 020E8310 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E8314 1c0090e5
	add      r0, r0, #0x96            ; 020E8318 960080e2
	add      r0, r0, #0x400           ; 020E831C 010b80e2
	bl       Sub_020E6BE0             ; 020E8320 2efaffeb
.loc_020E8324:
	mov      r0, r6                   ; 020E8324 0600a0e1
	bl       SaveDigimonGet           ; 020E8328 cd16ffeb
	mov      r5, r0                   ; 020E832C 0050a0e1
	bl       DigimonUidValid          ; 020E8330 d416ffeb
	cmp      r0, #0                   ; 020E8334 000050e3
	beq      .loc_020E8360            ; 020E8338 0800000a
	ldr      r0, [r5, #0x24]          ; 020E833C 240095e5
	tst      r0, #4                   ; 020E8340 040010e3
	bicne    r0, r0, #4               ; 020E8344 0400c013
	strne    r0, [r5, #0x24]          ; 020E8348 24008515
	bne      .loc_020E8360            ; 020E834C 0300001a
	tst      r0, #8                   ; 020E8350 080010e3
	beq      .loc_020E8360            ; 020E8354 0100000a
	ldm      r5, {r0, r1}             ; 020E8358 030095e8
	bl       Sub_020AE11C             ; 020E835C 6e17ffeb
.loc_020E8360:
	add      r0, r6, #1               ; 020E8360 010086e2
	lsl      r0, r0, #0x10            ; 020E8364 0008a0e1
	asr      r6, r0, #0x10            ; 020E8368 4068a0e1
	cmp      r6, #0x28                ; 020E836C 280056e3
	blt      .loc_020E8324            ; 020E8370 ebffffba
	bl       Sub_02093198             ; 020E8374 87abfeeb
	ldr      r0, [sb]                 ; 020E8378 000099e5
	mov      r1, #0                   ; 020E837C 0010a0e3
	ldr      r0, [r0, #0x1c]          ; 020E8380 1c0090e5
	add      r0, r0, #0x700           ; 020E8384 070c80e2
	ldrsh    r0, [r0, #0x96]          ; 020E8388 f609d0e1
	bl       Sub_020E6588             ; 020E838C 7df8ffeb
	b        .loc_020E7518            ; 020E8390 60fcffea
.loc_020E8394:
	b        .loc_020E74DC            ; 020E8394 50fcffea
.loc_020E8398:
	cmp      r0, #0x64                ; 020E8398 640050e3
	bne      .loc_020E83D8            ; 020E839C 0d00001a
	add      r0, r3, #0xec            ; 020E83A0 ec0083e2
	add      r1, r3, #0xee            ; 020E83A4 ee1083e2
	add      r0, r0, #0x800           ; 020E83A8 020b80e2
	add      r1, r1, #0x800           ; 020E83AC 021b81e2
	add      r2, r3, #0x8f0           ; 020E83B0 8f2e83e2
	bl       Sub_0209310C             ; 020E83B4 54abfeeb
	mov      r2, r6                   ; 020E83B8 0620a0e1
	mov      r0, r5                   ; 020E83BC 0500a0e1
	mov      r1, #1                   ; 020E83C0 0110a0e3
	mov      r3, #0x1e                ; 020E83C4 1e30a0e3
	bl       ScreenEffectStart        ; 020E83C8 0745feeb
	ldr      r0, [sb]                 ; 020E83CC 000099e5
	mov      r1, #0x65                ; 020E83D0 6510a0e3
	b        .loc_020E7288            ; 020E83D4 abfbffea
.loc_020E83D8:
	cmp      r0, #0x65                ; 020E83D8 650050e3
	bne      .loc_020E83F4            ; 020E83DC 0400001a
	mov      r0, r6                   ; 020E83E0 0600a0e1
	bl       ScreenEffectIsIdle       ; 020E83E4 4d45feeb
	cmp      r0, #0                   ; 020E83E8 000050e3
	beq      .loc_020E8A68            ; 020E83EC 9d01000a
	b        .loc_020E8944            ; 020E83F0 530100ea
.loc_020E83F4:
	cmp      r0, #0x66                ; 020E83F4 660050e3
	bne      .loc_020E8400            ; 020E83F8 0000001a
	b        .loc_020E8974            ; 020E83FC 5c0100ea
.loc_020E8400:
	cmp      r0, #0x67                ; 020E8400 670050e3
	bne      .loc_020E8578            ; 020E8404 5b00001a
	ldr      r0, [r3, #0x79c]         ; 020E8408 9c0793e5
	ldr      r1, [r3, #0x7a0]         ; 020E840C a01793e5
	bl       SaveDigimonFindSlot      ; 020E8410 7a16ffeb
	bl       SaveDigimonGet           ; 020E8414 9216ffeb
	ldr      r1, [pc, #0x674]         ; 020E8418 74169fe5
	sub      ip, r6, #2               ; 020E841C 02c046e2
	strh     r6, [r1, #0xe4]          ; 020E8420 b46ec1e1
	mov      r5, r0                   ; 020E8424 0050a0e1
	strh     r6, [r1, #0xe6]          ; 020E8428 b66ec1e1
	str      ip, [r1, #0xdc]          ; 020E842C dcc081e5
	str      ip, [r1, #0xe0]          ; 020E8430 e0c081e5
	sub      ip, r6, #1               ; 020E8434 01c046e2
	strh     ip, [r1, #0xe8]          ; 020E8438 b8cec1e1
	strh     ip, [r1, #0xea]          ; 020E843C bacec1e1
	mov      ip, #0x19                ; 020E8440 19c0a0e3
	strh     ip, [r1, #0xec]          ; 020E8444 bccec1e1
	ldr      sb, [pc, #0x648]         ; 020E8448 48969fe5
	ldr      r8, [pc, #0x648]         ; 020E844C 48869fe5
	ldr      r3, [pc, #0x648]         ; 020E8450 48369fe5
	ldr      r2, [pc, #0x648]         ; 020E8454 48269fe5
	ldr      fp, [pc, #0x648]         ; 020E8458 48b69fe5
	strh     ip, [r1, #0xee]          ; 020E845C becec1e1
	sub      r7, sp, #0xc             ; 020E8460 0c704de2
	mov      sl, #2                   ; 020E8464 02a0a0e3
	mov      r0, #4                   ; 020E8468 0400a0e3
	strh     r6, [r1, #0xf0]          ; 020E846C b06fc1e1
	str      r4, [sp, #0xc4]          ; 020E8470 c4408de5
	add      lr, sp, #0xc4            ; 020E8474 c4e08de2
	mov      ip, r7                   ; 020E8478 07c0a0e1
	strh     r6, [r1, #0xf2]          ; 020E847C b26fc1e1
	str      sl, [sp, #0xc8]          ; 020E8480 c8a08de5
	str      r6, [sp, #0xcc]          ; 020E8484 cc608de5
	str      r6, [sp, #0xd0]          ; 020E8488 d0608de5
	str      r6, [sp, #0xd4]          ; 020E848C d4608de5
	str      r0, [sp, #0xd8]          ; 020E8490 d8008de5
	str      sb, [sp, #0xe0]          ; 020E8494 e0908de5
	str      r8, [sp, #0xe4]          ; 020E8498 e4808de5
	str      r3, [sp, #0xe8]          ; 020E849C e8308de5
	str      r2, [sp, #0xec]          ; 020E84A0 ec208de5
	str      fp, [sp, #0xf0]          ; 020E84A4 f0b08de5
	str      r5, [sp, #0x100]         ; 020E84A8 00518de5
	mov      r4, #6                   ; 020E84AC 0640a0e3
.loc_020E84B0:
	ldm      lr!, {r0, r1, r2, r3}    ; 020E84B0 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 020E84B4 0f00ace8
	subs     r4, r4, #1               ; 020E84B8 014054e2
	ldr      r6, [pc, #-0x70c]        ; 020E84BC 0c671fe5
	bne      .loc_020E84B0            ; 020E84C0 faffff1a
	mov      r4, #0                   ; 020E84C4 0040a0e3
	ldm      lr, {r0, r1, r2}         ; 020E84C8 07009ee8
	stm      ip, {r0, r1, r2}         ; 020E84CC 07008ce8
	mov      r0, r4                   ; 020E84D0 0400a0e1
	ldm      r7, {r1, r2, r3}         ; 020E84D4 0e0097e8
	bl       Sub_020BAAD0             ; 020E84D8 7c49ffeb
	ldr      sl, [pc, #0x5c8]         ; 020E84DC c8a59fe5
	ldr      r3, [pc, #0x5c8]         ; 020E84E0 c8359fe5
	ldr      r2, [pc, #0x5c8]         ; 020E84E4 c8259fe5
	ldr      r1, [pc, #0x5c8]         ; 020E84E8 c8159fe5
	ldr      r0, [pc, #0x5c8]         ; 020E84EC c8059fe5
	mov      r8, #2                   ; 020E84F0 0280a0e3
	mov      r7, #5                   ; 020E84F4 0570a0e3
	str      r8, [sp, #0xc8]          ; 020E84F8 c8808de5
	sub      sb, sp, #0xc             ; 020E84FC 0c904de2
	str      r7, [sp, #0xd8]          ; 020E8500 d8708de5
	add      r8, sp, #0xc4            ; 020E8504 c4808de2
	mov      r7, sb                   ; 020E8508 0970a0e1
	str      sl, [sp, #0xe0]          ; 020E850C e0a08de5
	str      r4, [sp, #0xc4]          ; 020E8510 c4408de5
	str      r4, [sp, #0xcc]          ; 020E8514 cc408de5
	str      r4, [sp, #0xd0]          ; 020E8518 d0408de5
	str      r4, [sp, #0xd4]          ; 020E851C d4408de5
	str      r3, [sp, #0xe4]          ; 020E8520 e4308de5
	str      r2, [sp, #0xe8]          ; 020E8524 e8208de5
	str      r1, [sp, #0xec]          ; 020E8528 ec108de5
	str      r0, [sp, #0xf0]          ; 020E852C f0008de5
	str      r5, [sp, #0x100]         ; 020E8530 00518de5
	mov      r4, #6                   ; 020E8534 0640a0e3
.loc_020E8538:
	ldm      r8!, {r0, r1, r2, r3}    ; 020E8538 0f00b8e8
	stm      r7!, {r0, r1, r2, r3}    ; 020E853C 0f00a7e8
	subs     r4, r4, #1               ; 020E8540 014054e2
	bne      .loc_020E8538            ; 020E8544 fbffff1a
	ldm      r8, {r0, r1, r2}         ; 020E8548 070098e8
	stm      r7, {r0, r1, r2}         ; 020E854C 070087e8
	mov      r0, #1                   ; 020E8550 0100a0e3
	ldm      sb, {r1, r2, r3}         ; 020E8554 0e0099e8
	bl       Sub_020BAAD0             ; 020E8558 5c49ffeb
	bl       Sub_020BAA78             ; 020E855C 4549ffeb
	ldr      r0, [r6]                 ; 020E8560 000096e5
	ldr      r0, [r0, #0x1c]          ; 020E8564 1c0090e5
	add      r0, r0, #0x100           ; 020E8568 010c80e2
	ldrsh    r1, [r0, #0x68]          ; 020E856C f816d0e1
	add      r1, r1, #1               ; 020E8570 011081e2
	b        .loc_020E7290            ; 020E8574 45fbffea
.loc_020E8578:
	cmp      r0, #0x68                ; 020E8578 680050e3
	bne      .loc_020E8590            ; 020E857C 0300001a
	bl       Sub_020BAAB4             ; 020E8580 4b49ffeb
	cmp      r0, #0                   ; 020E8584 000050e3
	beq      .loc_020E8A68            ; 020E8588 3601000a
	b        .loc_020E6F38            ; 020E858C 69faffea
.loc_020E8590:
	cmp      r0, #0x69                ; 020E8590 690050e3
	bne      .loc_020E85C4            ; 020E8594 0a00001a
.loc_020E8598:
	mov      r0, sl                   ; 020E8598 0a00a0e1
	bl       ModeChange               ; 020E859C 5a6dfeeb
	mov      r0, r6                   ; 020E85A0 0600a0e1
	bl       ResourceRefAcquire       ; 020E85A4 e081feeb
	ldr      r1, [sb]                 ; 020E85A8 001099e5
	mov      r0, r6                   ; 020E85AC 0600a0e1
	ldr      r2, [r1, #0x1c]          ; 020E85B0 1c2091e5
	mov      r1, sl                   ; 020E85B4 0a10a0e1
	bl       Memset_020CA784          ; 020E85B8 7188ffeb
	bl       Sub_020E6C74             ; 020E85BC acf9ffeb
	b        .loc_020E8640            ; 020E85C0 1e0000ea
.loc_020E85C4:
	cmp      r0, #0x6a                ; 020E85C4 6a0050e3
	bne      .loc_020E865C            ; 020E85C8 2300001a
	add      r0, r3, #0x700           ; 020E85CC 070c83e2
	ldrsh    r0, [r0, #0x96]          ; 020E85D0 f609d0e1
	mov      r1, r6                   ; 020E85D4 0610a0e1
	bl       Sub_020E6588             ; 020E85D8 eaf7ffeb
	ldr      r0, [sb]                 ; 020E85DC 000099e5
	ldr      r1, [r0, #0x1c]          ; 020E85E0 1c1090e5
	add      r0, r1, #0xee            ; 020E85E4 ee0081e2
	add      r0, r0, #0x800           ; 020E85E8 020b80e2
	add      r1, r1, #0x8f0           ; 020E85EC 8f1e81e2
	bl       Sub_0209316C             ; 020E85F0 ddaafeeb
	bl       Sub_020E2E8C             ; 020E85F4 24eaffeb
	cmp      r1, r6                   ; 020E85F8 060051e1
	cmpeq    r0, r6                   ; 020E85FC 06005001
	beq      .loc_020E8628            ; 020E8600 0800000a
	bl       SaveDigimonFindSlot      ; 020E8604 fd15ffeb
	bl       SaveDigimonGet           ; 020E8608 1516ffeb
	ldr      r1, [sb, #4]             ; 020E860C 041099e5
	cmp      r1, #1                   ; 020E8610 010051e3
	bne      .loc_020E8620            ; 020E8614 0100001a
	bl       Sub_020F7860             ; 020E8618 903c00eb
	b        .loc_020E862C            ; 020E861C 020000ea
.loc_020E8620:
	bl       Sub_020F77D4             ; 020E8620 6b3c00eb
	b        .loc_020E862C            ; 020E8624 000000ea
.loc_020E8628:
	bl       Sub_020F799C             ; 020E8628 db3c00eb
.loc_020E862C:
	mov      r1, #0                   ; 020E862C 0010a0e3
	mov      r2, r1                   ; 020E8630 0120a0e1
	mov      r0, #3                   ; 020E8634 0300a0e3
	mov      r3, #0x1e                ; 020E8638 1e30a0e3
	bl       ScreenEffectStart        ; 020E863C 6a44feeb
.loc_020E8640:
	ldr      r0, [sb]                 ; 020E8640 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E8644 1c0090e5
	add      r0, r0, #0x100           ; 020E8648 010c80e2
	ldrsh    r1, [r0, #0x68]          ; 020E864C f816d0e1
	add      r1, r1, #1               ; 020E8650 011081e2
.loc_020E8654:
	strh     r1, [r0, #0x68]          ; 020E8654 b816c0e1
	b        .loc_020E8A68            ; 020E8658 020100ea
.loc_020E865C:
	cmp      r0, #0x6b                ; 020E865C 6b0050e3
	bne      .loc_020E8668            ; 020E8660 0000001a
	b        .loc_020E8A4C            ; 020E8664 f80000ea
.loc_020E8668:
	cmp      r0, #0xc8                ; 020E8668 c80050e3
	bne      .loc_020E8870            ; 020E866C 7f00001a
	bl       Sub_020E2E8C             ; 020E8670 05eaffeb
	bl       SaveDigimonFindSlot      ; 020E8674 e115ffeb
	bl       SaveDigimonGet           ; 020E8678 f915ffeb
	mov      r5, r0                   ; 020E867C 0050a0e1
	bl       StorageCount             ; 020E8680 b016ffeb
	cmp      r0, #0x28                ; 020E8684 280050e3
	blt      .loc_020E86E4            ; 020E8688 150000ba
	ldr      r1, [sb]                 ; 020E868C 001099e5
	mov      r0, #0x3a                ; 020E8690 3a00a0e3
.loc_020E8694:
	ldr      r1, [r1, #0x1c]          ; 020E8694 1c1091e5
	mov      r2, r8                   ; 020E8698 0820a0e1
	add      r1, r1, #0x6e            ; 020E869C 6e1081e2
	add      r1, r1, #0x100           ; 020E86A0 011c81e2
	bl       MsgCopyStringPack1       ; 020E86A4 b28bffeb
	ldr      r1, [sb]                 ; 020E86A8 001099e5
	mov      r0, r6                   ; 020E86AC 0600a0e1
	ldr      r2, [r1, #0x1c]          ; 020E86B0 1c2091e5
	mov      r1, r6                   ; 020E86B4 0610a0e1
	add      r2, r2, #0x6e            ; 020E86B8 6e2082e2
	add      r2, r2, #0x100           ; 020E86BC 012c82e2
	str      r2, [sp]                 ; 020E86C0 00208de5
	mov      r2, #7                   ; 020E86C4 0720a0e3
	mov      r3, sl                   ; 020E86C8 0a30a0e1
	bl       Sub_0209AB84             ; 020E86CC 2cc9feeb
	ldr      r0, [sb]                 ; 020E86D0 000099e5
	mov      r1, #0xca                ; 020E86D4 ca10a0e3
	ldr      r0, [r0, #0x1c]          ; 020E86D8 1c0090e5
	add      r0, r0, #0x100           ; 020E86DC 010c80e2
	b        .loc_020E8654            ; 020E86E0 dbffffea
.loc_020E86E4:
	ldrsh    r0, [r5, #0xc]           ; 020E86E4 fc00d5e1
	cmp      r0, #0x36                ; 020E86E8 360050e3
	bge      .loc_020E86FC            ; 020E86EC 020000aa
	ldr      r1, [sb]                 ; 020E86F0 001099e5
	mov      r0, #0x2e                ; 020E86F4 2e00a0e3
	b        .loc_020E8694            ; 020E86F8 e5ffffea
.loc_020E86FC:
	ldr      r0, [r5, #0x24]          ; 020E86FC 240095e5
	tst      r0, #4                   ; 020E8700 040010e3
	beq      .loc_020E8714            ; 020E8704 0200000a
	ldr      r1, [sb]                 ; 020E8708 001099e5
	mov      r0, #0x39                ; 020E870C 3900a0e3
	b        .loc_020E8694            ; 020E8710 dfffffea
.loc_020E8714:
	tst      r0, #8                   ; 020E8714 080010e3
	mov      r1, #7                   ; 020E8718 0710a0e3
	beq      .loc_020E872C            ; 020E871C 0200000a
	ldr      r1, [sb]                 ; 020E8720 001099e5
	mov      r0, #0x3b                ; 020E8724 3b00a0e3
	b        .loc_020E8694            ; 020E8728 d9ffffea
.loc_020E872C:
	sub      r2, r6, #1               ; 020E872C 012046e2
	mov      r0, #9                   ; 020E8730 0900a0e3
	str      r6, [sp, #0x78]          ; 020E8734 78608de5
	str      r6, [sp, #0x7c]          ; 020E8738 7c608de5
	str      r2, [sp, #0x80]          ; 020E873C 80208de5
	strb     r1, [sp, #0x84]          ; 020E8740 8410cde5
	strb     sl, [sp, #0x85]          ; 020E8744 85a0cde5
	str      r4, [sp, #0x8c]          ; 020E8748 8c408de5
	strb     r0, [sp, #0x86]          ; 020E874C 8600cde5
	ldr      r0, [sb]                 ; 020E8750 000099e5
	ldr      r0, [r0, #0x1c]          ; 020E8754 1c0090e5
	add      r0, r0, #0x164           ; 020E8758 590f80e2
	str      r0, [sp, #0x9c]          ; 020E875C 9c008de5
	str      r4, [sp, #0xa0]          ; 020E8760 a0408de5
	bl       Memcpy_020A50FC          ; 020E8764 64f2feeb
	bl       #0x223d1dc               ; 020E8768 9b5205eb
	mov      r1, r0                   ; 020E876C 0010a0e1
	mov      r0, r4                   ; 020E8770 0400a0e1
	bl       MsgNameSlotSet           ; 020E8774 70f2feeb
	add      r1, r5, #0xe             ; 020E8778 0e1085e2
	mov      r0, #2                   ; 020E877C 0200a0e3
	bl       MsgNameSlotSet           ; 020E8780 6df2feeb
	mov      r4, #0x80                ; 020E8784 8040a0e3
.loc_020E8788:
	ldr      r0, [sb]                 ; 020E8788 000099e5
	mov      r1, r7                   ; 020E878C 0710a0e1
	ldr      r0, [r0, #0x1c]          ; 020E8790 1c0090e5
	mov      r2, r4                   ; 020E8794 0420a0e1
	add      r0, r0, #0x6e            ; 020E8798 6e0080e2
	add      r0, r0, #0x100           ; 020E879C 010c80e2
	add      r0, r0, r6, lsl #7       ; 020E87A0 860380e0
	bl       MiCpuFill8               ; 020E87A4 f77dfceb
	add      r0, r6, #1               ; 020E87A8 010086e2
	lsl      r0, r0, #0x10            ; 020E87AC 0008a0e1
	asr      r6, r0, #0x10            ; 020E87B0 4068a0e1
	cmp      r6, #6                   ; 020E87B4 060056e3
	blt      .loc_020E8788            ; 020E87B8 f2ffffba
	ldr      r0, [sb]                 ; 020E87BC 000099e5
	mov      r2, r8                   ; 020E87C0 0820a0e1
	ldr      r0, [r0, #0x1c]          ; 020E87C4 1c0090e5
	add      r0, r0, #0xee            ; 020E87C8 ee0080e2
	add      r1, r0, #0x200           ; 020E87CC 021c80e2
	mov      r0, #3                   ; 020E87D0 0300a0e3
	bl       MsgCopyStringPack1       ; 020E87D4 668bffeb
	ldr      r0, [sb]                 ; 020E87D8 000099e5
	mov      r2, r4                   ; 020E87DC 0420a0e1
	ldr      r1, [r0, #0x1c]          ; 020E87E0 1c1090e5
	add      r0, r1, #0xee            ; 020E87E4 ee0081e2
	add      r1, r1, #0x6e            ; 020E87E8 6e1081e2
	add      r0, r0, #0x200           ; 020E87EC 020c80e2
	add      r1, r1, #0x100           ; 020E87F0 011c81e2
	bl       MsgExpandEscapes         ; 020E87F4 51f0feeb
	ldr      r0, [sb]                 ; 020E87F8 000099e5
	mov      r2, r8                   ; 020E87FC 0820a0e1
	ldr      r1, [r0, #0x1c]          ; 020E8800 1c1090e5
	mov      r0, #5                   ; 020E8804 0500a0e3
	add      r1, r1, #0xee            ; 020E8808 ee1081e2
	add      r1, r1, #0x100           ; 020E880C 011c81e2
	bl       MsgCopyStringPack1       ; 020E8810 578bffeb
	ldr      r0, [sb]                 ; 020E8814 000099e5
	mov      r2, r8                   ; 020E8818 0820a0e1
	ldr      r1, [r0, #0x1c]          ; 020E881C 1c1090e5
	mov      r0, #9                   ; 020E8820 0900a0e3
	add      r1, r1, #0x6e            ; 020E8824 6e1081e2
	add      r1, r1, #0x200           ; 020E8828 021c81e2
	bl       MsgCopyStringPack1       ; 020E882C 508bffeb
	ldr      r3, [sb]                 ; 020E8830 003099e5
	add      r0, sp, #0x78            ; 020E8834 78008de2
	ldr      r1, [r3, #0x1c]          ; 020E8838 1c1093e5
	add      r2, sp, #0x60            ; 020E883C 60208de2
	add      r1, r1, #0xee            ; 020E8840 ee1081e2
	add      r1, r1, #0x100           ; 020E8844 011c81e2
	str      r1, [sp, #0x60]          ; 020E8848 60108de5
	ldr      r1, [r3, #0x1c]          ; 020E884C 1c1093e5
	add      r1, r1, #0x6e            ; 020E8850 6e1081e2
	add      r1, r1, #0x200           ; 020E8854 021c81e2
	str      r1, [sp, #0x64]          ; 020E8858 64108de5
	ldr      r1, [r3, #0x1c]          ; 020E885C 1c1093e5
	add      r1, r1, #0x6e            ; 020E8860 6e1081e2
	add      r1, r1, #0x100           ; 020E8864 011c81e2
	bl       MsgWindowOpen            ; 020E8868 94c1feeb
	b        .loc_020E6F38            ; 020E886C b1f9ffea
.loc_020E8870:
	cmp      r0, #0xc9                ; 020E8870 c90050e3
	bne      .loc_020E88D8            ; 020E8874 1700001a
	bl       MsgWindowIsClosed        ; 020E8878 bac8feeb
	cmp      r0, #0                   ; 020E887C 000050e3
	beq      .loc_020E8A68            ; 020E8880 7800000a
	ldr      r4, [sb]                 ; 020E8884 004099e5
	ldr      r1, [r4, #0x1c]          ; 020E8888 1c1094e5
	ldr      r0, [r1, #0x164]         ; 020E888C 640191e5
	cmp      r0, #0                   ; 020E8890 000050e3
	bne      .loc_020E88C8            ; 020E8894 0b00001a
	add      r0, r1, #0x39c           ; 020E8898 e70f81e2
	add      r1, r0, #0x400           ; 020E889C 011b80e2
	ldr      r0, [pc, #0x218]         ; 020E88A0 18029fe5
	ldm      r1, {r2, r3}             ; 020E88A4 0c0091e8
	stm      r0, {r2, r3}             ; 020E88A8 0c0080e8
	ldr      r1, [r4, #0x1c]          ; 020E88AC 1c1094e5
	mov      r0, r6                   ; 020E88B0 0600a0e1
	add      r1, r1, #0x100           ; 020E88B4 011c81e2
	mov      r2, #0xa                 ; 020E88B8 0a20a0e3
	strh     r2, [r1, #0x68]          ; 020E88BC b826c1e1
	bl       Sub_020E6C50             ; 020E88C0 e2f8ffeb
	b        .loc_020E8A68            ; 020E88C4 670000ea
.loc_020E88C8:
	str      r6, [sb, #8]             ; 020E88C8 086089e5
	mov      r0, r6                   ; 020E88CC 0600a0e1
	str      r6, [sb, #0xc]           ; 020E88D0 0c6089e5
	b        .loc_020E74E0            ; 020E88D4 01fbffea
.loc_020E88D8:
	cmp      r0, #0xca                ; 020E88D8 ca0050e3
	bne      .loc_020E88F0            ; 020E88DC 0300001a
	bl       MsgWindowIsClosed        ; 020E88E0 a0c8feeb
	cmp      r0, #0                   ; 020E88E4 000050e3
	beq      .loc_020E8A68            ; 020E88E8 5e00000a
	b        .loc_020E74DC            ; 020E88EC fafaffea
.loc_020E88F0:
	cmp      r0, #0x12c               ; 020E88F0 4b0f50e3
	bne      .loc_020E8928            ; 020E88F4 0b00001a
	add      r0, r3, #0xec            ; 020E88F8 ec0083e2
	add      r1, r3, #0xee            ; 020E88FC ee1083e2
	add      r0, r0, #0x800           ; 020E8900 020b80e2
	add      r1, r1, #0x800           ; 020E8904 021b81e2
	add      r2, r3, #0x8f0           ; 020E8908 8f2e83e2
	bl       Sub_0209310C             ; 020E890C fea9feeb
	mov      r2, r6                   ; 020E8910 0620a0e1
	mov      r0, r5                   ; 020E8914 0500a0e1
	mov      r1, #1                   ; 020E8918 0110a0e3
	mov      r3, #0x1e                ; 020E891C 1e30a0e3
	bl       ScreenEffectStart        ; 020E8920 b143feeb
	b        .loc_020E6F38            ; 020E8924 83f9ffea
.loc_020E8928:
	ldr      r2, [pc, #0x194]         ; 020E8928 94219fe5
	cmp      r0, r2                   ; 020E892C 020050e1
	bne      .loc_020E8968            ; 020E8930 0c00001a
	mov      r0, r6                   ; 020E8934 0600a0e1
	bl       ScreenEffectIsIdle       ; 020E8938 f843feeb
	cmp      r0, #0                   ; 020E893C 000050e3
	beq      .loc_020E8A68            ; 020E8940 4800000a
.loc_020E8944:
	bl       Sub_020E2D64             ; 020E8944 06e9ffeb
	bl       Sub_020EA1A4             ; 020E8948 150600eb
	bl       Sub_020F799C             ; 020E894C 123c00eb
	ldr      r1, [sb]                 ; 020E8950 001099e5
	mov      r0, r6                   ; 020E8954 0600a0e1
	ldr      r2, [r1, #0x1c]          ; 020E8958 1c2091e5
	mov      r1, sl                   ; 020E895C 0a10a0e1
	bl       Sub_020CA888             ; 020E8960 c887ffeb
	b        .loc_020E6F38            ; 020E8964 73f9ffea
.loc_020E8968:
	add      r1, r2, #1               ; 020E8968 011082e2
	cmp      r0, r1                   ; 020E896C 010050e1
	bne      .loc_020E8984            ; 020E8970 0300001a
.loc_020E8974:
	mov      r0, r6                   ; 020E8974 0600a0e1
	bl       ResourceRefRelease       ; 020E8978 0981feeb
	bl       Display_02083B54         ; 020E897C 746cfeeb
	b        .loc_020E6F38            ; 020E8980 6cf9ffea
.loc_020E8984:
	add      r1, r2, #2               ; 020E8984 021082e2
	cmp      r0, r1                   ; 020E8988 010050e1
	bne      .loc_020E89A8            ; 020E898C 0500001a
	ldr      r0, [r3, #0x79c]         ; 020E8990 9c0793e5
	ldr      r1, [r3, #0x7a0]         ; 020E8994 a01793e5
	bl       SaveDigimonFindSlot      ; 020E8998 1815ffeb
	bl       SaveDigimonGet           ; 020E899C 3015ffeb
	bl       #0x224a22c               ; 020E89A0 218605eb
	b        .loc_020E6F38            ; 020E89A4 63f9ffea
.loc_020E89A8:
	cmp      r0, #0x130               ; 020E89A8 130e50e3
	bne      .loc_020E89C0            ; 020E89AC 0300001a
	bl       #0x224afdc               ; 020E89B0 898905eb
	cmp      r0, #0                   ; 020E89B4 000050e3
	beq      .loc_020E8A68            ; 020E89B8 2a00000a
	b        .loc_020E6F38            ; 020E89BC 5df9ffea
.loc_020E89C0:
	add      r1, r2, #4               ; 020E89C0 041082e2
	cmp      r0, r1                   ; 020E89C4 010050e1
	bne      .loc_020E89D0            ; 020E89C8 0000001a
	b        .loc_020E8598            ; 020E89CC f1feffea
.loc_020E89D0:
	add      r1, r2, #5               ; 020E89D0 051082e2
	cmp      r0, r1                   ; 020E89D4 010050e1
	bne      .loc_020E8A40            ; 020E89D8 1800001a
	add      r0, r3, #0x700           ; 020E89DC 070c83e2
	ldrsh    r0, [r0, #0x96]          ; 020E89E0 f609d0e1
	mov      r1, r6                   ; 020E89E4 0610a0e1
	bl       Sub_020E6588             ; 020E89E8 e6f6ffeb
	ldr      r0, [sb]                 ; 020E89EC 000099e5
	ldr      r1, [r0, #0x1c]          ; 020E89F0 1c1090e5
	add      r0, r1, #0xee            ; 020E89F4 ee0081e2
	add      r0, r0, #0x800           ; 020E89F8 020b80e2
	add      r1, r1, #0x8f0           ; 020E89FC 8f1e81e2
	bl       Sub_0209316C             ; 020E8A00 d9a9feeb
	bl       Sub_020E2E8C             ; 020E8A04 20e9ffeb
	cmp      r1, r6                   ; 020E8A08 060051e1
	cmpeq    r0, r6                   ; 020E8A0C 06005001
	beq      .loc_020E8A38            ; 020E8A10 0800000a
	bl       SaveDigimonFindSlot      ; 020E8A14 f914ffeb
	bl       SaveDigimonGet           ; 020E8A18 1115ffeb
	ldr      r1, [sb, #4]             ; 020E8A1C 041099e5
	cmp      r1, #1                   ; 020E8A20 010051e3
	bne      .loc_020E8A30            ; 020E8A24 0100001a
	bl       Sub_020F7860             ; 020E8A28 8c3b00eb
	b        .loc_020E8A3C            ; 020E8A2C 020000ea
.loc_020E8A30:
	bl       Sub_020F77D4             ; 020E8A30 673b00eb
	b        .loc_020E8A3C            ; 020E8A34 000000ea
.loc_020E8A38:
	bl       Sub_020F799C             ; 020E8A38 d73b00eb
.loc_020E8A3C:
	b        .loc_020E862C            ; 020E8A3C fafeffea
.loc_020E8A40:
	add      r1, r2, #6               ; 020E8A40 061082e2
	cmp      r0, r1                   ; 020E8A44 010050e1
	bne      .loc_020E8A68            ; 020E8A48 0600001a
.loc_020E8A4C:
	mov      r0, r6                   ; 020E8A4C 0600a0e1
	bl       ScreenEffectIsIdle       ; 020E8A50 b243feeb
	cmp      r0, #0                   ; 020E8A54 000050e3
	ldrne    r0, [sb]                 ; 020E8A58 00009915
	ldrne    r0, [r0, #0x1c]          ; 020E8A5C 1c009015
	addne    r0, r0, #0x100           ; 020E8A60 010c8012
	strhne   r4, [r0, #0x68]          ; 020E8A64 b846c011
.loc_020E8A68:
	ldr      r0, [pc, #-0xcb8]        ; 020E8A68 b80c1fe5
	ldr      r0, [r0]                 ; 020E8A6C 000090e5
	ldr      r0, [r0, #0x1c]          ; 020E8A70 1c0090e5
	add      r0, r0, #0x100           ; 020E8A74 010c80e2
	ldrsh    r0, [r0, #0x6a]          ; 020E8A78 fa06d0e1
	cmp      r0, #0                   ; 020E8A7C 000050e3
	addeq    sp, sp, #0x130           ; 020E8A80 13de8d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E8A84 f88fbd08
	bl       Sub_020E8AC8             ; 020E8A88 0e0000eb
	add      sp, sp, #0x130           ; 020E8A8C 13de8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E8A90 f88fbde8
	.word    0x0223B43C          ; 020E8A94
	.word    0x0223B518          ; 020E8A98
	.word    0x0223B528          ; 020E8A9C
	.word    0x0223B520          ; 020E8AA0
	.word    0x0223B524          ; 020E8AA4
	.word    0x0223B52C          ; 020E8AA8
	.word    0x0223B51C          ; 020E8AAC
	.word    0x0223B52A          ; 020E8AB0
	.word    0x0223B522          ; 020E8AB4
	.word    0x0223B526          ; 020E8AB8
	.word    0x0223B52E          ; 020E8ABC
	.word    0x0223B434          ; 020E8AC0
	.word    0x0000012D          ; 020E8AC4


Sub_020E8AC8::
; Uses multiply instructions
; Contains a loop
; arm at 0x020E8AC8, 0xE70 bytes
; calls: GfxDrawClipped, ImageLoad, Sub_02087A48, Sub_020881FC, FarmGetCount, Sub_020AEB70, Sub_020CA7D4, SaveDigimonFindSlot ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020E8AC8 f84f2de9
	sub      sp, sp, #0x90            ; 020E8ACC 90d04de2
	; ptr 0x02144900
	ldr      r6, [pc, #0xe50]         ; 020E8AD0 506e9fe5
	add      r5, sp, #0x18            ; 020E8AD4 18508de2
	ldm      r6!, {r0, r1, r2, r3}    ; 020E8AD8 0f00b6e8
	mov      r4, r5                   ; 020E8ADC 0540a0e1
	stm      r5!, {r0, r1, r2, r3}    ; 020E8AE0 0f00a5e8
	ldm      r6!, {r0, r1, r2, r3}    ; 020E8AE4 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 020E8AE8 0f00a5e8
	ldr      r1, [r6]                 ; 020E8AEC 001096e5
	ldr      r7, [pc, #0xe34]         ; 020E8AF0 347e9fe5
	str      r1, [r5]                 ; 020E8AF4 001085e5
	ldr      r0, [r7]                 ; 020E8AF8 000097e5
	mov      r6, #0                   ; 020E8AFC 0060a0e3
	ldr      r0, [r0, #0x1c]          ; 020E8B00 1c0090e5
	add      r0, r0, #0x100           ; 020E8B04 010c80e2
	ldrsh    r1, [r0, #0x6a]          ; 020E8B08 fa16d0e1
	cmp      r1, #1                   ; 020E8B0C 010051e3
	bne      .loc_020E8C10            ; 020E8B10 3e00001a
	mov      sb, #0x20                ; 020E8B14 2090a0e3
	str      sb, [sp]                 ; 020E8B18 00908de5
	mov      r5, r6                   ; 020E8B1C 0650a0e1
	mov      r7, #0x18                ; 020E8B20 1870a0e3
	str      r7, [sp, #4]             ; 020E8B24 04708de5
	mov      r8, #1                   ; 020E8B28 0180a0e3
	mov      r0, r8                   ; 020E8B2C 0800a0e1
	mov      r2, r5                   ; 020E8B30 0520a0e1
	mov      r3, r5                   ; 020E8B34 0530a0e1
	str      r5, [sp, #8]             ; 020E8B38 08508de5
	mov      r1, #2                   ; 020E8B3C 0210a0e3
	ldr      r6, [pc, #0xde4]         ; 020E8B40 e46d9fe5
	bl       GfxDrawClipped           ; 020E8B44 6a52feeb
	str      sb, [sp]                 ; 020E8B48 00908de5
	str      r7, [sp, #4]             ; 020E8B4C 04708de5
	mov      r0, r8                   ; 020E8B50 0800a0e1
	mov      r1, r8                   ; 020E8B54 0810a0e1
	mov      r2, r5                   ; 020E8B58 0520a0e1
	mov      r3, r5                   ; 020E8B5C 0530a0e1
	str      r5, [sp, #8]             ; 020E8B60 08508de5
	bl       GfxDrawClipped           ; 020E8B64 6252feeb
	str      sb, [sp]                 ; 020E8B68 00908de5
	str      r7, [sp, #4]             ; 020E8B6C 04708de5
	mov      r0, r8                   ; 020E8B70 0800a0e1
	mov      r1, r5                   ; 020E8B74 0510a0e1
	mov      r2, r5                   ; 020E8B78 0520a0e1
	mov      r3, r5                   ; 020E8B7C 0530a0e1
	str      r5, [sp, #8]             ; 020E8B80 08508de5
	bl       GfxDrawClipped           ; 020E8B84 5a52feeb
	mov      r7, #0xcb                ; 020E8B88 cb70a0e3
	mov      r0, r7                   ; 020E8B8C 0700a0e1
	bl       ImageLoad                ; 020E8B90 647dfeeb
	str      r5, [sp]                 ; 020E8B94 00508de5
	str      r5, [sp, #4]             ; 020E8B98 04508de5
	mov      r0, r8                   ; 020E8B9C 0800a0e1
	mov      r1, #3                   ; 020E8BA0 0310a0e3
	mov      r2, r7                   ; 020E8BA4 0720a0e1
	mov      r3, r5                   ; 020E8BA8 0530a0e1
	str      r5, [sp, #8]             ; 020E8BAC 08508de5
	bl       Sub_02087A48             ; 020E8BB0 a47bfeeb
	mov      r0, r7                   ; 020E8BB4 0700a0e1
	bl       Sub_020881FC             ; 020E8BB8 8f7dfeeb
	bl       FarmGetCount             ; 020E8BBC 1617ffeb
	mov      r8, r0                   ; 020E8BC0 0080a0e1
	cmp      r8, #0                   ; 020E8BC4 000058e3
	ble      .loc_020E8BF0            ; 020E8BC8 080000da
	; ptr 0x0215AF30
	ldr      r7, [pc, #0xd5c]         ; 020E8BCC 5c7d9fe5
.loc_020E8BD0:
	mov      r0, r5                   ; 020E8BD0 0500a0e1
	bl       Sub_020AEB70             ; 020E8BD4 e517ffeb
	add      r1, r7, r5, lsl #2       ; 020E8BD8 051187e0
	ldr      r0, [r4, r0, lsl #2]     ; 020E8BDC 000194e7
	add      r5, r5, #1               ; 020E8BE0 015085e2
	str      r0, [r1, #4]             ; 020E8BE4 040081e5
	cmp      r5, r8                   ; 020E8BE8 080055e1
	blt      .loc_020E8BD0            ; 020E8BEC f7ffffba
.loc_020E8BF0:
	ldr      r0, [r6]                 ; 020E8BF0 000096e5
	add      sp, sp, #0x90            ; 020E8BF4 90d08de2
	ldr      r0, [r0, #0x1c]          ; 020E8BF8 1c0090e5
	add      r0, r0, #0x100           ; 020E8BFC 010c80e2
	ldrsh    r1, [r0, #0x6a]          ; 020E8C00 fa16d0e1
	add      r1, r1, #1               ; 020E8C04 011081e2
	strh     r1, [r0, #0x6a]          ; 020E8C08 ba16c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E8C0C f88fbde8
.loc_020E8C10:
	cmp      r1, #2                   ; 020E8C10 020051e3
	bne      .loc_020E9140            ; 020E8C14 4901001a
	mov      r0, #0x6e                ; 020E8C18 6e00a0e3
	bl       ImageLoad                ; 020E8C1C 417dfeeb
	mov      r5, #2                   ; 020E8C20 0250a0e3
	mov      r0, #0xc                 ; 020E8C24 0c00a0e3
	strh     r0, [sp, #0x14]          ; 020E8C28 b401cde1
	mov      r0, #8                   ; 020E8C2C 0800a0e3
	strh     r0, [sp, #0x16]          ; 020E8C30 b601cde1
	mov      r0, #7                   ; 020E8C34 0700a0e3
	strh     r0, [sp, #0xe]           ; 020E8C38 be00cde1
	strh     r6, [sp, #0x10]          ; 020E8C3C b061cde1
	strh     r6, [sp, #0x12]          ; 020E8C40 b261cde1
	strh     r5, [sp, #0xc]           ; 020E8C44 bc50cde1
	mov      r4, #4                   ; 020E8C48 0440a0e3
	str      r4, [sp]                 ; 020E8C4C 00408de5
	add      sb, sp, #0x10            ; 020E8C50 10908de2
	add      r8, sp, #0xc             ; 020E8C54 0c808de2
	str      sb, [sp, #4]             ; 020E8C58 04908de5
	mov      r0, #1                   ; 020E8C5C 0100a0e3
	mov      r1, r5                   ; 020E8C60 0510a0e1
	mov      r2, #0x6e                ; 020E8C64 6e20a0e3
	mov      r3, r6                   ; 020E8C68 0630a0e1
	str      r8, [sp, #8]             ; 020E8C6C 08808de5
	bl       Sub_02087A48             ; 020E8C70 747bfeeb
	mov      r0, #7                   ; 020E8C74 0700a0e3
	strh     r0, [sp, #0xe]           ; 020E8C78 be00cde1
	mov      r0, #0x12                ; 020E8C7C 1200a0e3
	strh     r0, [sp, #0xc]           ; 020E8C80 bc00cde1
	stm      sp, {r4, sb}             ; 020E8C84 10028de8
	mov      r0, #1                   ; 020E8C88 0100a0e3
	mov      r1, r5                   ; 020E8C8C 0510a0e1
	mov      r2, #0x6e                ; 020E8C90 6e20a0e3
	mov      r3, r6                   ; 020E8C94 0630a0e1
	str      r8, [sp, #8]             ; 020E8C98 08808de5
	bl       Sub_02087A48             ; 020E8C9C 697bfeeb
	mov      r0, #8                   ; 020E8CA0 0800a0e3
	strh     r0, [sp, #0x12]          ; 020E8CA4 b201cde1
	mov      r0, #1                   ; 020E8CA8 0100a0e3
	mov      sl, #0xe                 ; 020E8CAC 0ea0a0e3
	strh     r6, [sp, #0x10]          ; 020E8CB0 b061cde1
	strh     r4, [sp, #0x16]          ; 020E8CB4 b641cde1
	strh     r0, [sp, #0xc]           ; 020E8CB8 bc00cde1
	strh     r4, [sp, #0xe]           ; 020E8CBC be40cde1
	strh     sl, [sp, #0x14]          ; 020E8CC0 b4a1cde1
	stm      sp, {r4, sb}             ; 020E8CC4 10028de8
	mov      r1, r0                   ; 020E8CC8 0010a0e1
	mov      r2, #0x6e                ; 020E8CCC 6e20a0e3
	mov      r3, r6                   ; 020E8CD0 0630a0e1
	str      r8, [sp, #8]             ; 020E8CD4 08808de5
	bl       Sub_02087A48             ; 020E8CD8 5a7bfeeb
	mov      r0, #0x11                ; 020E8CDC 1100a0e3
	strh     r0, [sp, #0xc]           ; 020E8CE0 bc00cde1
	strh     r4, [sp, #0xe]           ; 020E8CE4 be40cde1
	stm      sp, {r4, sb}             ; 020E8CE8 10028de8
	mov      r0, #1                   ; 020E8CEC 0100a0e3
	mov      r1, r0                   ; 020E8CF0 0010a0e1
	mov      r2, #0x6e                ; 020E8CF4 6e20a0e3
	mov      r3, r6                   ; 020E8CF8 0630a0e1
	str      r8, [sp, #8]             ; 020E8CFC 08808de5
	bl       Sub_02087A48             ; 020E8D00 507bfeeb
	mov      r0, #6                   ; 020E8D04 0600a0e3
	strh     r0, [sp, #0x16]          ; 020E8D08 b601cde1
	mov      fp, #0xd                 ; 020E8D0C 0db0a0e3
	mov      r0, #0xf                 ; 020E8D10 0f00a0e3
	strh     r0, [sp, #0xe]           ; 020E8D14 be00cde1
	mov      r0, #1                   ; 020E8D18 0100a0e3
	strh     r6, [sp, #0x12]          ; 020E8D1C b261cde1
	strh     sl, [sp, #0x14]          ; 020E8D20 b4a1cde1
	strh     r5, [sp, #0xc]           ; 020E8D24 bc50cde1
	strh     fp, [sp, #0x10]          ; 020E8D28 b0b1cde1
	stm      sp, {r4, sb}             ; 020E8D2C 10028de8
	mov      r1, r0                   ; 020E8D30 0010a0e1
	mov      r2, #0x6e                ; 020E8D34 6e20a0e3
	mov      r3, r6                   ; 020E8D38 0630a0e1
	str      r8, [sp, #8]             ; 020E8D3C 08808de5
	bl       Sub_02087A48             ; 020E8D40 407bfeeb
	mov      r0, #0x12                ; 020E8D44 1200a0e3
	strh     r0, [sp, #0xc]           ; 020E8D48 bc00cde1
	mov      r0, #6                   ; 020E8D4C 0600a0e3
	strh     r0, [sp, #0x16]          ; 020E8D50 b601cde1
	mov      r0, #0xf                 ; 020E8D54 0f00a0e3
	strh     r0, [sp, #0xe]           ; 020E8D58 be00cde1
	mov      r0, #1                   ; 020E8D5C 0100a0e3
	strh     fp, [sp, #0x10]          ; 020E8D60 b0b1cde1
	strh     r6, [sp, #0x12]          ; 020E8D64 b261cde1
	strh     sl, [sp, #0x14]          ; 020E8D68 b4a1cde1
	stm      sp, {r4, sb}             ; 020E8D6C 10028de8
	mov      r1, r0                   ; 020E8D70 0010a0e1
	mov      r2, #0x6e                ; 020E8D74 6e20a0e3
	mov      r3, r6                   ; 020E8D78 0630a0e1
	str      r8, [sp, #8]             ; 020E8D7C 08808de5
	bl       Sub_02087A48             ; 020E8D80 307bfeeb
	mov      r0, #0x20                ; 020E8D84 2000a0e3
	strh     r0, [sp, #0x14]          ; 020E8D88 b401cde1
	mov      r0, #0x14                ; 020E8D8C 1400a0e3
	strh     r0, [sp, #0xe]           ; 020E8D90 be00cde1
	strh     r6, [sp, #0x10]          ; 020E8D94 b061cde1
	strh     fp, [sp, #0x12]          ; 020E8D98 b2b1cde1
	strh     r4, [sp, #0x16]          ; 020E8D9C b641cde1
	strh     r6, [sp, #0xc]           ; 020E8DA0 bc60cde1
	stm      sp, {r4, sb}             ; 020E8DA4 10028de8
	mov      r0, #1                   ; 020E8DA8 0100a0e3
	mov      r1, r5                   ; 020E8DAC 0510a0e1
	mov      r2, #0x6e                ; 020E8DB0 6e20a0e3
	mov      r3, r6                   ; 020E8DB4 0630a0e1
	str      r8, [sp, #8]             ; 020E8DB8 08808de5
	bl       Sub_02087A48             ; 020E8DBC 217bfeeb
	mov      r0, #0x6e                ; 020E8DC0 6e00a0e3
	bl       Sub_020881FC             ; 020E8DC4 0c7dfeeb
	mov      r0, #0x65                ; 020E8DC8 6500a0e3
	str      r0, [sp, #0x3c]          ; 020E8DCC 3c008de5
	mov      r0, #0x10                ; 020E8DD0 1000a0e3
	strb     r0, [sp, #0x54]          ; 020E8DD4 5400cde5
	str      r0, [sp, #0x40]          ; 020E8DD8 40008de5
	mov      r0, #0x38                ; 020E8DDC 3800a0e3
	str      r0, [sp, #0x44]          ; 020E8DE0 44008de5
	ldr      r0, [r7]                 ; 020E8DE4 000097e5
	strb     r6, [sp, #0x55]          ; 020E8DE8 5560cde5
	str      r6, [sp, #0x4c]          ; 020E8DEC 4c608de5
	ldr      r1, [r0, #0x1c]          ; 020E8DF0 1c1090e5
	add      sb, sp, #0x3c            ; 020E8DF4 3c908de2
	add      r0, r1, #4               ; 020E8DF8 040081e2
	stm      sp, {r6, sb}             ; 020E8DFC 40028de8
	add      r1, r1, #0x700           ; 020E8E00 071c81e2
	ldrsh    r1, [r1, #0x98]          ; 020E8E04 f819d1e1
	; ptr 0x0215AF30
	ldr      r8, [pc, #0xb20]         ; 020E8E08 208b9fe5
	mov      r2, #1                   ; 020E8E0C 0120a0e3
	ldr      r1, [r8, r1, lsl #2]     ; 020E8E10 011198e7
	mov      r3, r6                   ; 020E8E14 0630a0e1
	bl       Sub_020CA7D4             ; 020E8E18 6d86ffeb
	mov      r0, #0x38                ; 020E8E1C 3800a0e3
	str      r0, [sp, #0x44]          ; 020E8E20 44008de5
	mov      r0, #0x90                ; 020E8E24 9000a0e3
	str      r0, [sp, #0x40]          ; 020E8E28 40008de5
	ldr      r0, [r7]                 ; 020E8E2C 000097e5
	str      r6, [sp, #0x4c]          ; 020E8E30 4c608de5
	ldr      r1, [r0, #0x1c]          ; 020E8E34 1c1090e5
	mov      r2, #1                   ; 020E8E38 0120a0e3
	add      r0, r1, #8               ; 020E8E3C 080081e2
	stm      sp, {r6, sb}             ; 020E8E40 40028de8
	add      r1, r1, #0x700           ; 020E8E44 071c81e2
	ldrsh    r1, [r1, #0x9a]          ; 020E8E48 fa19d1e1
	mov      r3, r2                   ; 020E8E4C 0230a0e1
	ldr      r1, [r8, r1, lsl #2]     ; 020E8E50 011198e7
	bl       Sub_020CA7D4             ; 020E8E54 5e86ffeb
	mov      r0, #0xb                 ; 020E8E58 0b00a0e3
	str      r0, [sp, #0x4c]          ; 020E8E5C 4c008de5
	mov      r0, #0x80                ; 020E8E60 8000a0e3
	str      r0, [sp, #0x40]          ; 020E8E64 40008de5
	mov      r0, #0x98                ; 020E8E68 9800a0e3
	str      r0, [sp, #0x44]          ; 020E8E6C 44008de5
	ldr      r0, [r7]                 ; 020E8E70 000097e5
	ldr      r1, [r0, #0x1c]          ; 020E8E74 1c1090e5
	ldr      r0, [r1, #0x79c]         ; 020E8E78 9c0791e5
	ldr      r1, [r1, #0x7a0]         ; 020E8E7C a01791e5
	bl       SaveDigimonFindSlot      ; 020E8E80 de13ffeb
	bl       SaveDigimonGet           ; 020E8E84 f613ffeb
	ldrsh    r0, [r0, #0xc]           ; 020E8E88 fc00d0e1
	bl       SpeciesGetInfo           ; 020E8E8C 510effeb
	stm      sp, {r6, sb}             ; 020E8E90 40028de8
	mov      r8, r0                   ; 020E8E94 0080a0e1
	ldr      r1, [r8, #4]             ; 020E8E98 041098e5
	ldr      r0, [r7]                 ; 020E8E9C 000097e5
	ldrsh    r1, [r1]                 ; 020E8EA0 f010d1e1
	ldr      r0, [r0, #0x1c]          ; 020E8EA4 1c0090e5
	mov      r2, #1                   ; 020E8EA8 0120a0e3
	mov      r3, r5                   ; 020E8EAC 0530a0e1
	bl       Sub_020CA7D4             ; 020E8EB0 4786ffeb
	mov      r0, #6                   ; 020E8EB4 0600a0e3
	rsb      r1, r0, #0xbc0           ; 020E8EB8 2f1d60e2
	mov      r0, #0x70                ; 020E8EBC 7000a0e3
	str      r0, [sp, #0x40]          ; 020E8EC0 40008de5
	mov      r0, #0x50                ; 020E8EC4 5000a0e3
	str      r6, [sp, #0x4c]          ; 020E8EC8 4c608de5
	str      r0, [sp, #0x44]          ; 020E8ECC 44008de5
	stm      sp, {r6, sb}             ; 020E8ED0 40028de8
	ldr      r0, [r7]                 ; 020E8ED4 000097e5
	mov      r3, #0xc                 ; 020E8ED8 0c30a0e3
	ldr      r0, [r0, #0x1c]          ; 020E8EDC 1c0090e5
	mov      r2, #1                   ; 020E8EE0 0120a0e3
	add      r0, r0, #0x18            ; 020E8EE4 180080e2
	bl       Sub_020CA7D4             ; 020E8EE8 3986ffeb
	ldr      r1, [r8]                 ; 020E8EEC 001098e5
	mov      r0, #0x78                ; 020E8EF0 7800a0e3
	ldrsb    r1, [r1, #2]             ; 020E8EF4 d210d1e1
	mov      r2, #1                   ; 020E8EF8 0120a0e3
	mov      r3, #0xa                 ; 020E8EFC 0a30a0e3
	str      r0, [sp, #0x40]          ; 020E8F00 40008de5
	add      r0, r1, #0x18            ; 020E8F04 180081e2
	str      r0, [sp, #0x4c]          ; 020E8F08 4c008de5
	mov      r0, #0xb8                ; 020E8F0C b800a0e3
	str      r0, [sp, #0x44]          ; 020E8F10 44008de5
	stm      sp, {r6, sb}             ; 020E8F14 40028de8
	ldr      r0, [r7]                 ; 020E8F18 000097e5
	mov      r1, #0x37                ; 020E8F1C 3710a0e3
	ldr      r0, [r0, #0x1c]          ; 020E8F20 1c0090e5
	add      r0, r0, #0xc             ; 020E8F24 0c0080e2
	bl       Sub_020CA7D4             ; 020E8F28 2986ffeb
	ldr      r0, [r8]                 ; 020E8F2C 000098e5
	mov      r8, #0x88                ; 020E8F30 8880a0e3
	ldrsb    r0, [r0, #3]             ; 020E8F34 d300d0e1
	mov      r1, #0x37                ; 020E8F38 3710a0e3
	mov      r3, #0xa                 ; 020E8F3C 0a30a0e3
	str      r0, [sp, #0x4c]          ; 020E8F40 4c008de5
	mov      r0, #0xb8                ; 020E8F44 b800a0e3
	str      r8, [sp, #0x40]          ; 020E8F48 40808de5
	str      r0, [sp, #0x44]          ; 020E8F4C 44008de5
	stm      sp, {r6, sb}             ; 020E8F50 40028de8
	ldr      r0, [r7]                 ; 020E8F54 000097e5
	mov      r2, #1                   ; 020E8F58 0120a0e3
	ldr      r0, [r0, #0x1c]          ; 020E8F5C 1c0090e5
	add      r0, r0, #0x10            ; 020E8F60 100080e2
	bl       Sub_020CA7D4             ; 020E8F64 1a86ffeb
	mov      r0, #0xb8                ; 020E8F68 b800a0e3
	str      r8, [sp, #0x40]          ; 020E8F6C 40808de5
	str      r0, [sp, #0x44]          ; 020E8F70 44008de5
	str      r6, [sp, #0x4c]          ; 020E8F74 4c608de5
	stm      sp, {r6, sb}             ; 020E8F78 40028de8
	ldr      r0, [r7]                 ; 020E8F7C 000097e5
	mov      r3, #0xb                 ; 020E8F80 0b30a0e3
	ldr      r0, [r0, #0x1c]          ; 020E8F84 1c0090e5
	mov      r1, #0x2d                ; 020E8F88 2d10a0e3
	mov      r2, #1                   ; 020E8F8C 0120a0e3
	add      r0, r0, #0x14            ; 020E8F90 140080e2
	bl       Sub_020CA7D4             ; 020E8F94 0e86ffeb
	mov      r0, #1                   ; 020E8F98 0100a0e3
	mov      r8, #0x1c                ; 020E8F9C 1c80a0e3
	str      r0, [sp, #0x60]          ; 020E8FA0 60008de5
	str      r0, [sp, #0x6c]          ; 020E8FA4 6c008de5
	str      r0, [sp, #0x7c]          ; 020E8FA8 7c008de5
	strh     r4, [sp, #0x82]          ; 020E8FAC b248cde1
	strh     r4, [sp, #0x86]          ; 020E8FB0 b648cde1
	mov      r4, #3                   ; 020E8FB4 0340a0e3
	ldr      r0, [r7]                 ; 020E8FB8 000097e5
	str      r6, [sp, #0x64]          ; 020E8FBC 64608de5
	str      r6, [sp, #0x68]          ; 020E8FC0 68608de5
	str      fp, [sp, #0x70]          ; 020E8FC4 70b08de5
	str      r6, [sp, #0x78]          ; 020E8FC8 78608de5
	strh     r5, [sp, #0x84]          ; 020E8FCC b458cde1
	strh     r6, [sp, #0x88]          ; 020E8FD0 b868cde1
	str      r4, [sp, #0x74]          ; 020E8FD4 74408de5
	strh     r8, [sp, #0x80]          ; 020E8FD8 b088cde1
	ldr      r0, [r0, #0x1c]          ; 020E8FDC 1c0090e5
	add      r1, sp, #0x60            ; 020E8FE0 60108de2
	add      r0, r0, #0x24            ; 020E8FE4 240080e2
	bl       Thunk_02088E5C           ; 020E8FE8 9b7ffeeb
	ldrsh    r3, [sp, #0x80]          ; 020E8FEC f038dde1
	mov      r0, #0xf                 ; 020E8FF0 0f00a0e3
	strh     r0, [sp, #0x86]          ; 020E8FF4 b608cde1
	mov      r0, #1                   ; 020E8FF8 0100a0e3
	ldrsh    r2, [sp, #0x82]          ; 020E8FFC f228dde1
	mov      r1, #5                   ; 020E9000 0510a0e3
	str      r0, [sp, #0x60]          ; 020E9004 60008de5
	smlabb   sb, r3, r2, r0           ; 020E9008 830209e1
	str      r0, [sp, #0x6c]          ; 020E900C 6c008de5
	strh     r1, [sp, #0x82]          ; 020E9010 b218cde1
	ldr      r0, [r7]                 ; 020E9014 000097e5
	str      fp, [sp, #0x70]          ; 020E9018 70b08de5
	str      r6, [sp, #0x64]          ; 020E901C 64608de5
	str      r6, [sp, #0x68]          ; 020E9020 68608de5
	str      r4, [sp, #0x74]          ; 020E9024 74408de5
	str      r6, [sp, #0x78]          ; 020E9028 78608de5
	strh     r5, [sp, #0x84]          ; 020E902C b458cde1
	strh     r6, [sp, #0x88]          ; 020E9030 b868cde1
	strh     r8, [sp, #0x80]          ; 020E9034 b088cde1
	str      sb, [sp, #0x7c]          ; 020E9038 7c908de5
	ldr      r0, [r0, #0x1c]          ; 020E903C 1c0090e5
	add      r1, sp, #0x60            ; 020E9040 60108de2
	add      r0, r0, #0x74            ; 020E9044 740080e2
	bl       Thunk_02088E5C           ; 020E9048 837ffeeb
	ldrsh    r1, [sp, #0x82]          ; 020E904C f218dde1
	ldrsh    r2, [sp, #0x80]          ; 020E9050 f028dde1
	mov      r0, #7                   ; 020E9054 0700a0e3
	strh     r0, [sp, #0x84]          ; 020E9058 b408cde1
	smlabb   sb, r2, r1, sb           ; 020E905C 829109e1
	mov      r0, #1                   ; 020E9060 0100a0e3
	str      r0, [sp, #0x60]          ; 020E9064 60008de5
	mov      r0, #8                   ; 020E9068 0800a0e3
	mov      r8, #0x15                ; 020E906C 1580a0e3
	strh     r0, [sp, #0x80]          ; 020E9070 b008cde1
	ldr      r0, [r7]                 ; 020E9074 000097e5
	str      r6, [sp, #0x64]          ; 020E9078 64608de5
	str      r4, [sp, #0x68]          ; 020E907C 68408de5
	str      r5, [sp, #0x6c]          ; 020E9080 6c508de5
	str      sl, [sp, #0x70]          ; 020E9084 70a08de5
	str      r4, [sp, #0x74]          ; 020E9088 74408de5
	str      r6, [sp, #0x78]          ; 020E908C 78608de5
	strh     r6, [sp, #0x88]          ; 020E9090 b868cde1
	str      sb, [sp, #0x7c]          ; 020E9094 7c908de5
	strh     r5, [sp, #0x82]          ; 020E9098 b258cde1
	strh     r8, [sp, #0x86]          ; 020E909C b688cde1
	ldr      r0, [r0, #0x1c]          ; 020E90A0 1c0090e5
	add      r1, sp, #0x60            ; 020E90A4 60108de2
	add      r0, r0, #0xc4            ; 020E90A8 c40080e2
	bl       Thunk_02088E5C           ; 020E90AC 6a7ffeeb
	ldrsh    r3, [sp, #0x80]          ; 020E90B0 f038dde1
	ldrsh    r2, [sp, #0x82]          ; 020E90B4 f228dde1
	mov      r0, #0x14                ; 020E90B8 1400a0e3
	strh     r0, [sp, #0x84]          ; 020E90BC b408cde1
	mov      r0, #1                   ; 020E90C0 0100a0e3
	smlabb   r2, r3, r2, sb           ; 020E90C4 839202e1
	str      r0, [sp, #0x60]          ; 020E90C8 60008de5
	str      r0, [sp, #0x68]          ; 020E90CC 68008de5
	ldr      r0, [r7]                 ; 020E90D0 000097e5
	str      r4, [sp, #0x74]          ; 020E90D4 74408de5
	strh     r8, [sp, #0x86]          ; 020E90D8 b688cde1
	str      r6, [sp, #0x64]          ; 020E90DC 64608de5
	str      r5, [sp, #0x6c]          ; 020E90E0 6c508de5
	str      sl, [sp, #0x70]          ; 020E90E4 70a08de5
	str      r6, [sp, #0x78]          ; 020E90E8 78608de5
	strh     r6, [sp, #0x88]          ; 020E90EC b868cde1
	strh     sl, [sp, #0x80]          ; 020E90F0 b0a8cde1
	str      r2, [sp, #0x7c]          ; 020E90F4 7c208de5
	strh     r5, [sp, #0x82]          ; 020E90F8 b258cde1
	ldr      r0, [r0, #0x1c]          ; 020E90FC 1c0090e5
	add      r1, sp, #0x60            ; 020E9100 60108de2
	add      r0, r0, #0x114           ; 020E9104 450f80e2
	bl       Thunk_02088E5C           ; 020E9108 537ffeeb
	ldr      r0, [r7]                 ; 020E910C 000097e5
	add      sp, sp, #0x90            ; 020E9110 90d08de2
	ldr      r0, [r0, #0x1c]          ; 020E9114 1c0090e5
	add      r0, r0, #0x100           ; 020E9118 010c80e2
	ldrsh    r1, [r0, #0x6a]          ; 020E911C fa16d0e1
	add      r1, r1, #1               ; 020E9120 011081e2
	strh     r1, [r0, #0x6a]          ; 020E9124 ba16c0e1
	ldr      r0, [r7]                 ; 020E9128 000097e5
	ldr      r0, [r0, #0x1c]          ; 020E912C 1c0090e5
	add      r1, r0, #0x100           ; 020E9130 011c80e2
	mov      r0, #1                   ; 020E9134 0100a0e3
	strh     r0, [r1, #0x6c]          ; 020E9138 bc06c1e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E913C f88fbde8
.loc_020E9140:
	cmp      r1, #3                   ; 020E9140 030051e3
	addne    sp, sp, #0x90            ; 020E9144 90d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E9148 f88fbd18
	ldrsh    r1, [r0, #0x6c]          ; 020E914C fc16d0e1
	cmp      r1, #1                   ; 020E9150 010051e3
	bne      .loc_020E984C            ; 020E9154 bc01001a
	mov      r4, r6                   ; 020E9158 0640a0e1
	strh     r4, [r0, #0x6c]          ; 020E915C bc46c0e1
	mov      r5, #0x50                ; 020E9160 5050a0e3
.loc_020E9164:
	ldr      r0, [r7]                 ; 020E9164 000097e5
	ldr      r0, [r0, #0x1c]          ; 020E9168 1c0090e5
	add      r0, r0, #0x24            ; 020E916C 240080e2
	mla      r0, r4, r5, r0           ; 020E9170 940520e0
	bl       CanvasClear              ; 020E9174 5580feeb
	add      r4, r4, #1               ; 020E9178 014084e2
	cmp      r4, #4                   ; 020E917C 040054e3
	blt      .loc_020E9164            ; 020E9180 f7ffffba
	ldr      r0, [r7]                 ; 020E9184 000097e5
	ldr      r1, [r0, #0x1c]          ; 020E9188 1c1090e5
	add      r0, r1, #0x700           ; 020E918C 070c81e2
	ldrsh    r0, [r0, #0x98]          ; 020E9190 f809d0e1
	add      r1, r1, #0x96            ; 020E9194 961081e2
	add      r1, r1, #0x500           ; 020E9198 051c81e2
	bl       Sub_020CB68C             ; 020E919C 3a89ffeb
	ldr      r0, [r7]                 ; 020E91A0 000097e5
	ldr      r0, [r0, #0x1c]          ; 020E91A4 1c0090e5
	add      r0, r0, #0x96            ; 020E91A8 960080e2
	add      r0, r0, #0x500           ; 020E91AC 050c80e2
	bl       Memcpy_0201AD98          ; 020E91B0 f8c6fceb
	ldr      r1, [r7]                 ; 020E91B4 001097e5
	mov      r5, #4                   ; 020E91B8 0450a0e3
	ldr      r4, [r1, #0x1c]          ; 020E91BC 1c4091e5
	lsl      r1, r0, #1               ; 020E91C0 8010a0e1
	add      r0, r4, #0x96            ; 020E91C4 960084e2
	mvn      r8, #0                   ; 020E91C8 0080e0e3
	add      r0, r0, #0x500           ; 020E91CC 050c80e2
	str      r8, [sp]                 ; 020E91D0 00808de5
	str      r0, [sp, #4]             ; 020E91D4 04008de5
	rsb      r1, r1, #0x30            ; 020E91D8 301061e2
	add      r0, r4, #0x24            ; 020E91DC 240084e2
	mov      r2, r5                   ; 020E91E0 0520a0e1
	mov      r3, r6                   ; 020E91E4 0630a0e1
	bl       CanvasDrawText           ; 020E91E8 2380feeb
	add      r0, r4, #0x24            ; 020E91EC 240084e2
	bl       CanvasUpload             ; 020E91F0 2b80feeb
	ldr      r0, [r7]                 ; 020E91F4 000097e5
	ldr      r1, [r0, #0x1c]          ; 020E91F8 1c1090e5
	add      r0, r1, #0x700           ; 020E91FC 070c81e2
	add      r1, r1, #0x96            ; 020E9200 961081e2
	ldrsh    r0, [r0, #0x9a]          ; 020E9204 fa09d0e1
	add      r1, r1, #0x500           ; 020E9208 051c81e2
	bl       Sub_020CB68C             ; 020E920C 1e89ffeb
	ldr      r0, [r7]                 ; 020E9210 000097e5
	ldr      r0, [r0, #0x1c]          ; 020E9214 1c0090e5
	add      r0, r0, #0x96            ; 020E9218 960080e2
	add      r0, r0, #0x500           ; 020E921C 050c80e2
	bl       Memcpy_0201AD98          ; 020E9220 dcc6fceb
	lsl      r0, r0, #1               ; 020E9224 8000a0e1
	rsb      r1, r0, #0xb0            ; 020E9228 b01060e2
	ldr      r0, [r7]                 ; 020E922C 000097e5
	mov      r2, r5                   ; 020E9230 0520a0e1
	ldr      r4, [r0, #0x1c]          ; 020E9234 1c4090e5
	mov      r3, r6                   ; 020E9238 0630a0e1
	add      r0, r4, #0x96            ; 020E923C 960084e2
	str      r8, [sp]                 ; 020E9240 00808de5
	add      r0, r0, #0x500           ; 020E9244 050c80e2
	str      r0, [sp, #4]             ; 020E9248 04008de5
	add      r0, r4, #0x24            ; 020E924C 240084e2
	bl       CanvasDrawText           ; 020E9250 0980feeb
	add      r0, r4, #0x24            ; 020E9254 240084e2
	bl       CanvasUpload             ; 020E9258 1180feeb
	ldr      r1, [r7]                 ; 020E925C 001097e5
	mov      r0, #0x4a                ; 020E9260 4a00a0e3
	ldr      r1, [r1, #0x1c]          ; 020E9264 1c1091e5
	mov      r2, #6                   ; 020E9268 0620a0e3
	add      r1, r1, #0x96            ; 020E926C 961081e2
	add      r1, r1, #0x500           ; 020E9270 051c81e2
	bl       MsgCopyStringPack1       ; 020E9274 be88ffeb
	ldr      r0, [r7]                 ; 020E9278 000097e5
	mov      r2, r5                   ; 020E927C 0520a0e1
	ldr      r4, [r0, #0x1c]          ; 020E9280 1c4090e5
	mov      r1, #8                   ; 020E9284 0810a0e3
	add      r0, r4, #0x96            ; 020E9288 960084e2
	str      r8, [sp]                 ; 020E928C 00808de5
	add      r0, r0, #0x500           ; 020E9290 050c80e2
	str      r0, [sp, #4]             ; 020E9294 04008de5
	mov      r3, r6                   ; 020E9298 0630a0e1
	add      r0, r4, #0x74            ; 020E929C 740084e2
	bl       CanvasDrawText           ; 020E92A0 f57ffeeb
	add      r0, r4, #0x74            ; 020E92A4 740084e2
	bl       CanvasUpload             ; 020E92A8 fd7ffeeb
	ldr      r0, [r7]                 ; 020E92AC 000097e5
	ldr      r1, [r0, #0x1c]          ; 020E92B0 1c1090e5
	add      r0, r1, #0x700           ; 020E92B4 070c81e2
	ldrsh    r0, [r0, #0x98]          ; 020E92B8 f809d0e1
	cmp      r0, #6                   ; 020E92BC 060050e3
	addls    pc, pc, r0, lsl #2       ; 020E92C0 00f18f90
	b        .loc_020E9474            ; 020E92C4 6a0000ea
.loc_020E92C8:
	b        .loc_020E92E4            ; 020E92C8 050000ea
.loc_020E92CC:
	b        .loc_020E92F8            ; 020E92CC 090000ea
.loc_020E92D0:
	b        .loc_020E92F8            ; 020E92D0 080000ea
.loc_020E92D4:
	b        .loc_020E92F8            ; 020E92D4 070000ea
.loc_020E92D8:
	b        .loc_020E92F8            ; 020E92D8 060000ea
.loc_020E92DC:
	b        .loc_020E944C            ; 020E92DC 5a0000ea
.loc_020E92E0:
	b        .loc_020E9460            ; 020E92E0 5e0000ea
.loc_020E92E4:
	add      r0, r1, #0x96            ; 020E92E4 960081e2
	add      r1, r0, #0x500           ; 020E92E8 051c80e2
	mov      r2, #6                   ; 020E92EC 0620a0e3
	mov      r0, #0x4b                ; 020E92F0 4b00a0e3
	b        .loc_020E9470            ; 020E92F4 5d0000ea
.loc_020E92F8:
	ldr      r0, [r1, #0x79c]         ; 020E92F8 9c0791e5
	ldr      r1, [r1, #0x7a0]         ; 020E92FC a01791e5
	bl       SaveDigimonFindSlot      ; 020E9300 be12ffeb
	bl       SaveDigimonGet           ; 020E9304 d612ffeb
	ldrsh    r0, [r0, #0xc]           ; 020E9308 fc00d0e1
	bl       SpeciesGetInfo           ; 020E930C 310dffeb
	ldr      r1, [r0]                 ; 020E9310 001090e5
	ldr      r0, [r7]                 ; 020E9314 000097e5
	ldrsb    sb, [r1, #3]             ; 020E9318 d390d1e1
	ldr      r0, [r0, #0x1c]          ; 020E931C 1c0090e5
	add      r0, r0, #0x700           ; 020E9320 070c80e2
	ldrsh    r0, [r0, #0x98]          ; 020E9324 f809d0e1
	sub      r0, r0, #1               ; 020E9328 010040e2
	bl       Sub_020AEB70             ; 020E932C 0f16ffeb
	ldr      r1, [r7]                 ; 020E9330 001097e5
	mov      r8, r0                   ; 020E9334 0080a0e1
	ldr      r2, [r1, #0x1c]          ; 020E9338 1c2091e5
	lsl      r0, r8, #0x18            ; 020E933C 080ca0e1
	asr      r1, r0, #0x18            ; 020E9340 401ca0e1
	add      r0, r2, #0x700           ; 020E9344 070c82e2
	ldrsh    r0, [r0, #0x98]          ; 020E9348 f809d0e1
	sub      r0, r0, #1               ; 020E934C 010040e2
	bl       Sub_020AEB94             ; 020E9350 0f16ffeb
	mov      r5, r0                   ; 020E9354 0050a0e1
	ldr      r0, [r7]                 ; 020E9358 000097e5
	ldr      r0, [r0, #0x1c]          ; 020E935C 1c0090e5
	add      r0, r0, #0x700           ; 020E9360 070c80e2
	ldrsh    r0, [r0, #0x98]          ; 020E9364 f809d0e1
	sub      r0, r0, #1               ; 020E9368 010040e2
	bl       Sub_020AEBE4             ; 020E936C 1c16ffeb
	ldr      r1, [r7]                 ; 020E9370 001097e5
	mov      r4, r0                   ; 020E9374 0040a0e1
	ldr      r2, [r1, #0x1c]          ; 020E9378 1c2091e5
	lsl      r0, r4, #0x18            ; 020E937C 040ca0e1
	asr      r1, r0, #0x18            ; 020E9380 401ca0e1
	add      r0, r2, #0x700           ; 020E9384 070c82e2
	ldrsh    r0, [r0, #0x98]          ; 020E9388 f809d0e1
	sub      r0, r0, #1               ; 020E938C 010040e2
	bl       Sub_020AEC08             ; 020E9390 1c16ffeb
	sub      r1, r5, #1               ; 020E9394 011045e2
	lsl      r1, r1, #0x10            ; 020E9398 0118a0e1
	mov      r5, r0                   ; 020E939C 0050a0e1
	asr      r1, r1, #0x10            ; 020E93A0 4118a0e1
	mov      r0, r8                   ; 020E93A4 0800a0e1
	mov      r2, sb                   ; 020E93A8 0920a0e1
	bl       Sub_020CBBB8             ; 020E93AC 018affeb
	sub      r1, r5, #1               ; 020E93B0 011045e2
	lsl      r1, r1, #0x10            ; 020E93B4 0118a0e1
	mov      r5, r0                   ; 020E93B8 0050a0e1
	asr      r1, r1, #0x10            ; 020E93BC 4118a0e1
	mov      r2, sb                   ; 020E93C0 0920a0e1
	mov      r0, r4                   ; 020E93C4 0400a0e1
	bl       Sub_020CBBE4             ; 020E93C8 058affeb
	str      r6, [sp]                 ; 020E93CC 00608de5
	ldr      r3, [r7]                 ; 020E93D0 003097e5
	add      r0, r5, r0               ; 020E93D4 000085e0
	ldr      r3, [r3, #0x1c]          ; 020E93D8 1c3093e5
	asr      r1, r0, #0x1f            ; 020E93DC c01fa0e1
	add      r3, r3, #0x16            ; 020E93E0 163083e2
	mov      r2, #5                   ; 020E93E4 0520a0e3
	add      r3, r3, #0x500           ; 020E93E8 053c83e2
	bl       NumberToText             ; 020E93EC 71effeeb
	bl       Memcpy_020A50FC          ; 020E93F0 41effeeb
	ldr      r1, [r7]                 ; 020E93F4 001097e5
	mov      r0, r6                   ; 020E93F8 0600a0e1
	ldr      r1, [r1, #0x1c]          ; 020E93FC 1c1091e5
	add      r1, r1, #0x16            ; 020E9400 161081e2
	add      r1, r1, #0x500           ; 020E9404 051c81e2
	bl       MsgNameSlotSet           ; 020E9408 4beffeeb
	ldr      r1, [r7]                 ; 020E940C 001097e5
	mov      r2, #6                   ; 020E9410 0620a0e3
	ldr      r1, [r1, #0x1c]          ; 020E9414 1c1091e5
	mov      r0, #0x4c                ; 020E9418 4c00a0e3
	add      r1, r1, #0x16            ; 020E941C 161081e2
	add      r1, r1, #0x500           ; 020E9420 051c81e2
	bl       MsgCopyStringPack1       ; 020E9424 5288ffeb
	ldr      r0, [r7]                 ; 020E9428 000097e5
	mov      r2, #0x40                ; 020E942C 4020a0e3
	ldr      r1, [r0, #0x1c]          ; 020E9430 1c1090e5
	add      r0, r1, #0x16            ; 020E9434 160081e2
	add      r1, r1, #0x96            ; 020E9438 961081e2
	add      r0, r0, #0x500           ; 020E943C 050c80e2
	add      r1, r1, #0x500           ; 020E9440 051c81e2
	bl       MsgExpandEscapes         ; 020E9444 3dedfeeb
	b        .loc_020E9474            ; 020E9448 090000ea
.loc_020E944C:
	add      r0, r1, #0x96            ; 020E944C 960081e2
	add      r1, r0, #0x500           ; 020E9450 051c80e2
	mov      r2, #6                   ; 020E9454 0620a0e3
	mov      r0, #0x4d                ; 020E9458 4d00a0e3
	b        .loc_020E9470            ; 020E945C 030000ea
.loc_020E9460:
	add      r0, r1, #0x96            ; 020E9460 960081e2
	add      r1, r0, #0x500           ; 020E9464 051c80e2
	mov      r2, #6                   ; 020E9468 0620a0e3
	mov      r0, #0x4e                ; 020E946C 4e00a0e3
.loc_020E9470:
	bl       MsgCopyStringPack1       ; 020E9470 3f88ffeb
.loc_020E9474:
	ldr      r6, [pc, #0x4b0]         ; 020E9474 b0649fe5
	mov      r5, #0                   ; 020E9478 0050a0e3
	ldr      r0, [r6]                 ; 020E947C 000096e5
	mvn      r8, #0                   ; 020E9480 0080e0e3
	ldr      r7, [r0, #0x1c]          ; 020E9484 1c7090e5
	mov      r3, r5                   ; 020E9488 0530a0e1
	add      r0, r7, #0x96            ; 020E948C 960087e2
	add      r4, r0, #0x500           ; 020E9490 054c80e2
	str      r8, [sp]                 ; 020E9494 00808de5
	add      r0, r7, #0x74            ; 020E9498 740087e2
	mov      r1, #8                   ; 020E949C 0810a0e3
	mov      r2, #0x14                ; 020E94A0 1420a0e3
	str      r4, [sp, #4]             ; 020E94A4 04408de5
	bl       CanvasDrawText           ; 020E94A8 737ffeeb
	add      r0, r7, #0x74            ; 020E94AC 740087e2
	bl       CanvasUpload             ; 020E94B0 7b7ffeeb
	ldr      r0, [r6]                 ; 020E94B4 000096e5
	mov      r4, #6                   ; 020E94B8 0640a0e3
	ldr      r0, [r0, #0x1c]          ; 020E94BC 1c0090e5
	mov      r2, r4                   ; 020E94C0 0420a0e1
	add      r0, r0, #0x96            ; 020E94C4 960080e2
	add      r1, r0, #0x500           ; 020E94C8 051c80e2
	mov      r0, #0x4a                ; 020E94CC 4a00a0e3
	bl       MsgCopyStringPack1       ; 020E94D0 2788ffeb
	ldr      r0, [r6]                 ; 020E94D4 000096e5
	mov      r1, #0x88                ; 020E94D8 8810a0e3
	ldr      r7, [r0, #0x1c]          ; 020E94DC 1c7090e5
	mov      r2, #4                   ; 020E94E0 0420a0e3
	add      r0, r7, #0x96            ; 020E94E4 960087e2
	str      r8, [sp]                 ; 020E94E8 00808de5
	add      r0, r0, #0x500           ; 020E94EC 050c80e2
	str      r0, [sp, #4]             ; 020E94F0 04008de5
	add      r0, r7, #0x74            ; 020E94F4 740087e2
	mov      r3, r5                   ; 020E94F8 0530a0e1
	bl       CanvasDrawText           ; 020E94FC 5e7ffeeb
	add      r0, r7, #0x74            ; 020E9500 740087e2
	bl       CanvasUpload             ; 020E9504 667ffeeb
	ldr      r0, [r6]                 ; 020E9508 000096e5
	ldr      r1, [r0, #0x1c]          ; 020E950C 1c1090e5
	add      r0, r1, #0x700           ; 020E9510 070c81e2
	ldrsh    r0, [r0, #0x9a]          ; 020E9514 fa09d0e1
	cmp      r0, #6                   ; 020E9518 060050e3
	addls    pc, pc, r0, lsl #2       ; 020E951C 00f18f90
	b        .loc_020E96D0            ; 020E9520 6a0000ea
.loc_020E9524:
	b        .loc_020E9540            ; 020E9524 050000ea
.loc_020E9528:
	b        .loc_020E9554            ; 020E9528 090000ea
.loc_020E952C:
	b        .loc_020E9554            ; 020E952C 080000ea
.loc_020E9530:
	b        .loc_020E9554            ; 020E9530 070000ea
.loc_020E9534:
	b        .loc_020E9554            ; 020E9534 060000ea
.loc_020E9538:
	b        .loc_020E96A8            ; 020E9538 5a0000ea
.loc_020E953C:
	b        .loc_020E96BC            ; 020E953C 5e0000ea
.loc_020E9540:
	add      r0, r1, #0x96            ; 020E9540 960081e2
	mov      r2, r4                   ; 020E9544 0420a0e1
	add      r1, r0, #0x500           ; 020E9548 051c80e2
	mov      r0, #0x4b                ; 020E954C 4b00a0e3
	b        .loc_020E96E0            ; 020E9550 620000ea
.loc_020E9554:
	ldr      r0, [r1, #0x79c]         ; 020E9554 9c0791e5
	ldr      r1, [r1, #0x7a0]         ; 020E9558 a01791e5
	bl       SaveDigimonFindSlot      ; 020E955C 2712ffeb
	bl       SaveDigimonGet           ; 020E9560 3f12ffeb
	ldrsh    r0, [r0, #0xc]           ; 020E9564 fc00d0e1
	bl       SpeciesGetInfo           ; 020E9568 9a0cffeb
	ldr      r1, [r0]                 ; 020E956C 001090e5
	ldr      r0, [r6]                 ; 020E9570 000096e5
	ldrsb    sl, [r1, #3]             ; 020E9574 d3a0d1e1
	ldr      r0, [r0, #0x1c]          ; 020E9578 1c0090e5
	add      r0, r0, #0x700           ; 020E957C 070c80e2
	ldrsh    r0, [r0, #0x9a]          ; 020E9580 fa09d0e1
	sub      r0, r0, #1               ; 020E9584 010040e2
	bl       Sub_020AEB70             ; 020E9588 7815ffeb
	mov      sb, r0                   ; 020E958C 0090a0e1
	ldr      r1, [r6]                 ; 020E9590 001096e5
	lsl      r0, sb, #0x18            ; 020E9594 090ca0e1
	ldr      r2, [r1, #0x1c]          ; 020E9598 1c2091e5
	asr      r1, r0, #0x18            ; 020E959C 401ca0e1
	add      r0, r2, #0x700           ; 020E95A0 070c82e2
	ldrsh    r0, [r0, #0x9a]          ; 020E95A4 fa09d0e1
	sub      r0, r0, #1               ; 020E95A8 010040e2
	bl       Sub_020AEB94             ; 020E95AC 7815ffeb
	mov      r8, r0                   ; 020E95B0 0080a0e1
	ldr      r0, [r6]                 ; 020E95B4 000096e5
	ldr      r0, [r0, #0x1c]          ; 020E95B8 1c0090e5
	add      r0, r0, #0x700           ; 020E95BC 070c80e2
	ldrsh    r0, [r0, #0x9a]          ; 020E95C0 fa09d0e1
	sub      r0, r0, #1               ; 020E95C4 010040e2
	bl       Sub_020AEBE4             ; 020E95C8 8515ffeb
	mov      r7, r0                   ; 020E95CC 0070a0e1
	ldr      r1, [r6]                 ; 020E95D0 001096e5
	lsl      r0, r7, #0x18            ; 020E95D4 070ca0e1
	ldr      r2, [r1, #0x1c]          ; 020E95D8 1c2091e5
	asr      r1, r0, #0x18            ; 020E95DC 401ca0e1
	add      r0, r2, #0x700           ; 020E95E0 070c82e2
	ldrsh    r0, [r0, #0x9a]          ; 020E95E4 fa09d0e1
	sub      r0, r0, #1               ; 020E95E8 010040e2
	bl       Sub_020AEC08             ; 020E95EC 8515ffeb
	sub      r1, r8, #1               ; 020E95F0 011048e2
	lsl      r1, r1, #0x10            ; 020E95F4 0118a0e1
	asr      r1, r1, #0x10            ; 020E95F8 4118a0e1
	mov      r8, r0                   ; 020E95FC 0080a0e1
	mov      r0, sb                   ; 020E9600 0900a0e1
	mov      r2, sl                   ; 020E9604 0a20a0e1
	bl       Sub_020CBBB8             ; 020E9608 6a89ffeb
	sub      r1, r8, #1               ; 020E960C 011048e2
	lsl      r1, r1, #0x10            ; 020E9610 0118a0e1
	asr      r1, r1, #0x10            ; 020E9614 4118a0e1
	mov      r2, sl                   ; 020E9618 0a20a0e1
	mov      r8, r0                   ; 020E961C 0080a0e1
	mov      r0, r7                   ; 020E9620 0700a0e1
	bl       Sub_020CBBE4             ; 020E9624 6e89ffeb
	add      r0, r8, r0               ; 020E9628 000088e0
	str      r5, [sp]                 ; 020E962C 00508de5
	asr      r1, r0, #0x1f            ; 020E9630 c01fa0e1
	mov      r2, #5                   ; 020E9634 0520a0e3
	ldr      r3, [r6]                 ; 020E9638 003096e5
	ldr      r3, [r3, #0x1c]          ; 020E963C 1c3093e5
	add      r3, r3, #0x16            ; 020E9640 163083e2
	add      r3, r3, #0x500           ; 020E9644 053c83e2
	bl       NumberToText             ; 020E9648 daeefeeb
	bl       Memcpy_020A50FC          ; 020E964C aaeefeeb
	mov      r0, r5                   ; 020E9650 0500a0e1
	ldr      r1, [r6]                 ; 020E9654 001096e5
	ldr      r1, [r1, #0x1c]          ; 020E9658 1c1091e5
	add      r1, r1, #0x16            ; 020E965C 161081e2
	add      r1, r1, #0x500           ; 020E9660 051c81e2
	bl       MsgNameSlotSet           ; 020E9664 b4eefeeb
	mov      r2, r4                   ; 020E9668 0420a0e1
	mov      r0, #0x4c                ; 020E966C 4c00a0e3
	ldr      r1, [r6]                 ; 020E9670 001096e5
	ldr      r1, [r1, #0x1c]          ; 020E9674 1c1091e5
	add      r1, r1, #0x16            ; 020E9678 161081e2
	add      r1, r1, #0x500           ; 020E967C 051c81e2
	bl       MsgCopyStringPack1       ; 020E9680 bb87ffeb
	ldr      r0, [r6]                 ; 020E9684 000096e5
	mov      r2, #0x40                ; 020E9688 4020a0e3
	ldr      r1, [r0, #0x1c]          ; 020E968C 1c1090e5
	add      r0, r1, #0x16            ; 020E9690 160081e2
	add      r1, r1, #0x96            ; 020E9694 961081e2
	add      r0, r0, #0x500           ; 020E9698 050c80e2
	add      r1, r1, #0x500           ; 020E969C 051c81e2
	bl       MsgExpandEscapes         ; 020E96A0 a6ecfeeb
	b        .loc_020E96E4            ; 020E96A4 0e0000ea
.loc_020E96A8:
	add      r0, r1, #0x96            ; 020E96A8 960081e2
	mov      r2, r4                   ; 020E96AC 0420a0e1
	add      r1, r0, #0x500           ; 020E96B0 051c80e2
	mov      r0, #0x4d                ; 020E96B4 4d00a0e3
	b        .loc_020E96E0            ; 020E96B8 080000ea
.loc_020E96BC:
	add      r0, r1, #0x96            ; 020E96BC 960081e2
	mov      r2, r4                   ; 020E96C0 0420a0e1
	add      r1, r0, #0x500           ; 020E96C4 051c80e2
	mov      r0, #0x4e                ; 020E96C8 4e00a0e3
	b        .loc_020E96E0            ; 020E96CC 030000ea
.loc_020E96D0:
	add      r0, r1, #0x96            ; 020E96D0 960081e2
	add      r1, r0, #0x500           ; 020E96D4 051c80e2
	mov      r0, #0x4e                ; 020E96D8 4e00a0e3
	mov      r2, #6                   ; 020E96DC 0620a0e3
.loc_020E96E0:
	bl       MsgCopyStringPack1       ; 020E96E0 a387ffeb
.loc_020E96E4:
	ldr      r4, [pc, #0x240]         ; 020E96E4 40429fe5
	mvn      r7, #0                   ; 020E96E8 0070e0e3
	ldr      r0, [r4]                 ; 020E96EC 000094e5
	mov      r3, r5                   ; 020E96F0 0530a0e1
	ldr      r8, [r0, #0x1c]          ; 020E96F4 1c8090e5
	mov      r1, #0x88                ; 020E96F8 8810a0e3
	add      r0, r8, #0x96            ; 020E96FC 960088e2
	add      r6, r0, #0x500           ; 020E9700 056c80e2
	str      r7, [sp]                 ; 020E9704 00708de5
	add      r0, r8, #0x74            ; 020E9708 740088e2
	mov      r2, #0x14                ; 020E970C 1420a0e3
	str      r6, [sp, #4]             ; 020E9710 04608de5
	bl       CanvasDrawText           ; 020E9714 d87efeeb
	add      r0, r8, #0x74            ; 020E9718 740088e2
	bl       CanvasUpload             ; 020E971C e07efeeb
	ldr      r0, [r4]                 ; 020E9720 000094e5
	ldr      r1, [r0, #0x1c]          ; 020E9724 1c1090e5
	ldr      r0, [r1, #0x79c]         ; 020E9728 9c0791e5
	ldr      r1, [r1, #0x7a0]         ; 020E972C a01791e5
	bl       SaveDigimonFindSlot      ; 020E9730 b211ffeb
	bl       SaveDigimonGet           ; 020E9734 ca11ffeb
	mov      r6, r0                   ; 020E9738 0060a0e1
	ldr      r0, [r4]                 ; 020E973C 000094e5
	add      r1, r6, #0xe             ; 020E9740 0e1086e2
	ldr      r0, [r0, #0x1c]          ; 020E9744 1c0090e5
	add      r0, r0, #0x96            ; 020E9748 960080e2
	add      r0, r0, #0x500           ; 020E974C 050c80e2
	bl       Strcpy                   ; 020E9750 39c5fceb
	ldr      r0, [r4]                 ; 020E9754 000094e5
	mov      r1, r5                   ; 020E9758 0510a0e1
	ldr      r8, [r0, #0x1c]          ; 020E975C 1c8090e5
	mov      r2, r5                   ; 020E9760 0520a0e1
	add      r0, r8, #0x96            ; 020E9764 960088e2
	str      r7, [sp]                 ; 020E9768 00708de5
	add      r0, r0, #0x500           ; 020E976C 050c80e2
	str      r0, [sp, #4]             ; 020E9770 04008de5
	add      r0, r8, #0xc4            ; 020E9774 c40088e2
	mov      r3, r5                   ; 020E9778 0530a0e1
	bl       CanvasDrawText           ; 020E977C be7efeeb
	add      r0, r8, #0xc4            ; 020E9780 c40088e2
	bl       CanvasUpload             ; 020E9784 c67efeeb
	ldr      r0, [r4]                 ; 020E9788 000094e5
	ldrsb    r2, [r6, #0x3c]          ; 020E978C dc23d6e1
	ldr      r0, [r0, #0x1c]          ; 020E9790 1c0090e5
	; ptr 0x0215AF74
	ldr      r1, [pc, #0x198]         ; 020E9794 98119fe5
	add      r0, r0, #0x96            ; 020E9798 960080e2
	add      r0, r0, #0x500           ; 020E979C 050c80e2
	bl       Sprintf                  ; 020E97A0 01d4fceb
	ldr      r0, [r4]                 ; 020E97A4 000094e5
	mov      r1, r5                   ; 020E97A8 0510a0e1
	ldr      r6, [r0, #0x1c]          ; 020E97AC 1c6090e5
	mov      r2, #8                   ; 020E97B0 0820a0e3
	add      r0, r6, #0x96            ; 020E97B4 960086e2
	str      r7, [sp]                 ; 020E97B8 00708de5
	add      r0, r0, #0x500           ; 020E97BC 050c80e2
	str      r0, [sp, #4]             ; 020E97C0 04008de5
	add      r0, r6, #0x114           ; 020E97C4 450f86e2
	mov      r3, r5                   ; 020E97C8 0530a0e1
	bl       CanvasDrawText           ; 020E97CC aa7efeeb
	add      r0, r6, #0x114           ; 020E97D0 450f86e2
	bl       CanvasUpload             ; 020E97D4 b27efeeb
	ldr      r0, [r4]                 ; 020E97D8 000094e5
	ldr      r0, [r0, #0x1c]          ; 020E97DC 1c0090e5
	add      r0, r0, #8               ; 020E97E0 080080e2
	bl       Sub_020CA8C8             ; 020E97E4 3784ffeb
	mov      r1, #0x65                ; 020E97E8 6510a0e3
	str      r1, [sp, #0x3c]          ; 020E97EC 3c108de5
	mov      r1, #0x10                ; 020E97F0 1010a0e3
	strb     r1, [sp, #0x54]          ; 020E97F4 5410cde5
	mov      r1, #0x90                ; 020E97F8 9010a0e3
	str      r1, [sp, #0x40]          ; 020E97FC 40108de5
	mov      r1, #0x38                ; 020E9800 3810a0e3
	ldr      r0, [r4]                 ; 020E9804 000094e5
	strb     r5, [sp, #0x55]          ; 020E9808 5550cde5
	str      r5, [sp, #0x4c]          ; 020E980C 4c508de5
	str      r1, [sp, #0x44]          ; 020E9810 44108de5
	ldr      r1, [r0, #0x1c]          ; 020E9814 1c1090e5
	add      r0, sp, #0x3c            ; 020E9818 3c008de2
	str      r5, [sp]                 ; 020E981C 00508de5
	str      r0, [sp, #4]             ; 020E9820 04008de5
	add      r0, r1, #8               ; 020E9824 080081e2
	add      r1, r1, #0x700           ; 020E9828 071c81e2
	ldrsh    r3, [r1, #0x9a]          ; 020E982C fa39d1e1
	; ptr 0x0215AF30
	ldr      r1, [pc, #0xf8]          ; 020E9830 f8109fe5
	mov      r2, #1                   ; 020E9834 0120a0e3
	ldr      r1, [r1, r3, lsl #2]     ; 020E9838 031191e7
	mov      r3, r2                   ; 020E983C 0230a0e1
	bl       Sub_020CA7D4             ; 020E9840 e383ffeb
	add      sp, sp, #0x90            ; 020E9844 90d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E9848 f88fbde8
.loc_020E984C:
	cmp      r1, #2                   ; 020E984C 020051e3
	addne    sp, sp, #0x90            ; 020E9850 90d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E9854 f88fbd18
	mov      r5, r6                   ; 020E9858 0650a0e1
	strh     r5, [r0, #0x6c]          ; 020E985C bc56c0e1
	ldr      r1, [r7]                 ; 020E9860 001097e5
	mov      r0, r5                   ; 020E9864 0500a0e1
	ldr      r2, [r1, #0x1c]          ; 020E9868 1c2091e5
	mov      r1, #6                   ; 020E986C 0610a0e3
	bl       Sub_020CA888             ; 020E9870 0484ffeb
	mov      r8, #0x50                ; 020E9874 5080a0e3
.loc_020E9878:
	mul      r4, r5, r8               ; 020E9878 950804e0
	ldr      r0, [r7]                 ; 020E987C 000097e5
	ldr      r0, [r0, #0x1c]          ; 020E9880 1c0090e5
	add      r0, r0, #0x24            ; 020E9884 240080e2
	add      r0, r0, r4               ; 020E9888 040080e0
	bl       CanvasClear              ; 020E988C 8f7efeeb
	ldr      r0, [r7]                 ; 020E9890 000097e5
	ldr      r0, [r0, #0x1c]          ; 020E9894 1c0090e5
	add      r0, r0, #0x24            ; 020E9898 240080e2
	add      r0, r0, r4               ; 020E989C 040080e0
	bl       GfxResourceFree          ; 020E98A0 5c7efeeb
	add      r5, r5, #1               ; 020E98A4 015085e2
	cmp      r5, #4                   ; 020E98A8 040055e3
	blt      .loc_020E9878            ; 020E98AC f1ffffba
	mov      r8, #0x20                ; 020E98B0 2080a0e3
	str      r8, [sp]                 ; 020E98B4 00808de5
	mov      r5, #0x18                ; 020E98B8 1850a0e3
	mov      r4, #1                   ; 020E98BC 0140a0e3
	stmib    sp, {r5, r6}             ; 020E98C0 60008de9
	mov      r0, r4                   ; 020E98C4 0400a0e1
	mov      r2, r6                   ; 020E98C8 0620a0e1
	mov      r3, r6                   ; 020E98CC 0630a0e1
	mov      r1, #2                   ; 020E98D0 0210a0e3
	bl       GfxDrawClipped           ; 020E98D4 064ffeeb
	str      r8, [sp]                 ; 020E98D8 00808de5
	stmib    sp, {r5, r6}             ; 020E98DC 60008de9
	mov      r0, r4                   ; 020E98E0 0400a0e1
	mov      r1, r4                   ; 020E98E4 0410a0e1
	mov      r2, r6                   ; 020E98E8 0620a0e1
	mov      r3, r6                   ; 020E98EC 0630a0e1
	bl       GfxDrawClipped           ; 020E98F0 ff4efeeb
	str      r8, [sp]                 ; 020E98F4 00808de5
	stmib    sp, {r5, r6}             ; 020E98F8 60008de9
	mov      r0, r4                   ; 020E98FC 0400a0e1
	mov      r1, r6                   ; 020E9900 0610a0e1
	mov      r2, r6                   ; 020E9904 0620a0e1
	mov      r3, r6                   ; 020E9908 0630a0e1
	bl       GfxDrawClipped           ; 020E990C f84efeeb
	ldr      r0, [r7]                 ; 020E9910 000097e5
	ldr      r0, [r0, #0x1c]          ; 020E9914 1c0090e5
	add      r0, r0, #0x100           ; 020E9918 010c80e2
	strh     r6, [r0, #0x6a]          ; 020E991C ba66c0e1
	add      sp, sp, #0x90            ; 020E9920 90d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E9924 f88fbde8
	.word    0x02144900          ; 020E9928
	.word    0x0223B42C          ; 020E992C
	.word    0x0215AF30          ; 020E9930
	.word    0x0215AF74          ; 020E9934


Sub_020E9938::
; General logic (not yet identified)
; arm at 0x020E9938, 0x1B8 bytes
; calls: Strcpy, ImageLoad, Sub_02087A48, Sub_020881FC, Thunk_02088E5C, CanvasDrawText, CanvasUpload, CanvasClear
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020E9938 f0412de9
	sub      sp, sp, #0x48            ; 020E993C 48d04de2
	ldr      r4, [pc, #0x1a4]         ; 020E9940 a4419fe5
	mov      r1, r0                   ; 020E9944 0010a0e1
	ldr      r0, [r4]                 ; 020E9948 000094e5
	ldr      r0, [r0, #0x1c]          ; 020E994C 1c0090e5
	add      r0, r0, #0x14c           ; 020E9950 530f80e2
	add      r0, r0, #0x800           ; 020E9954 020b80e2
	bl       Strcpy                   ; 020E9958 b7c4fceb
	ldr      r0, [r4]                 ; 020E995C 000094e5
	ldr      r1, [r0, #0x1c]          ; 020E9960 1c1090e5
	ldr      r0, [r1, #0x948]         ; 020E9964 480991e5
	cmp      r0, #0                   ; 020E9968 000050e3
	bne      .loc_020E9A9C            ; 020E996C 4a00001a
	mov      r8, #0x37                ; 020E9970 3780a0e3
	mov      r6, #0                   ; 020E9974 0060a0e3
	mov      r5, #0x25                ; 020E9978 2550a0e3
	mov      r3, #0x20                ; 020E997C 2030a0e3
	mov      r2, #6                   ; 020E9980 0620a0e3
	mov      r1, #0x13                ; 020E9984 1310a0e3
	mov      r0, r8                   ; 020E9988 0800a0e1
	strh     r6, [sp, #0x10]          ; 020E998C b061cde1
	strh     r5, [sp, #0x12]          ; 020E9990 b251cde1
	strh     r3, [sp, #0x14]          ; 020E9994 b431cde1
	strh     r2, [sp, #0x16]          ; 020E9998 b621cde1
	strh     r6, [sp, #0xc]           ; 020E999C bc60cde1
	strh     r1, [sp, #0xe]           ; 020E99A0 be10cde1
	bl       ImageLoad                ; 020E99A4 df79feeb
	mov      r7, #1                   ; 020E99A8 0170a0e3
	add      r0, sp, #0x10            ; 020E99AC 10008de2
	str      r7, [sp]                 ; 020E99B0 00708de5
	str      r0, [sp, #4]             ; 020E99B4 04008de5
	add      r5, sp, #0xc             ; 020E99B8 0c508de2
	mov      r0, r7                   ; 020E99BC 0700a0e1
	mov      r1, r7                   ; 020E99C0 0710a0e1
	mov      r2, r8                   ; 020E99C4 0820a0e1
	mov      r3, r6                   ; 020E99C8 0630a0e1
	str      r5, [sp, #8]             ; 020E99CC 08508de5
	bl       Sub_02087A48             ; 020E99D0 1c78feeb
	mov      r0, r8                   ; 020E99D4 0800a0e1
	bl       Sub_020881FC             ; 020E99D8 077afeeb
	mov      r0, #2                   ; 020E99DC 0200a0e3
	sub      r5, r7, #2               ; 020E99E0 025047e2
	str      r0, [sp, #0x28]          ; 020E99E4 28008de5
	strh     r0, [sp, #0x3c]          ; 020E99E8 bc03cde1
	mov      r0, #7                   ; 020E99EC 0700a0e3
	str      r0, [sp, #0x2c]          ; 020E99F0 2c008de5
	mov      r0, #0xd                 ; 020E99F4 0d00a0e3
	str      r0, [sp, #0x30]          ; 020E99F8 30008de5
	mov      r0, #0x80                ; 020E99FC 8000a0e3
	str      r0, [sp, #0x34]          ; 020E9A00 34008de5
	mov      r0, #0x1a                ; 020E9A04 1a00a0e3
	strh     r0, [sp, #0x38]          ; 020E9A08 b803cde1
	mov      r0, #4                   ; 020E9A0C 0400a0e3
	strh     r0, [sp, #0x3a]          ; 020E9A10 ba03cde1
	mov      r0, #0x14                ; 020E9A14 1400a0e3
	strh     r0, [sp, #0x3e]          ; 020E9A18 be03cde1
	ldr      r0, [r4]                 ; 020E9A1C 000094e5
	str      r7, [sp, #0x18]          ; 020E9A20 18708de5
	str      r7, [sp, #0x1c]          ; 020E9A24 1c708de5
	str      r6, [sp, #0x20]          ; 020E9A28 20608de5
	str      r5, [sp, #0x24]          ; 020E9A2C 24508de5
	strh     r6, [sp, #0x40]          ; 020E9A30 b064cde1
	ldr      r0, [r0, #0x1c]          ; 020E9A34 1c0090e5
	add      r1, sp, #0x18            ; 020E9A38 18108de2
	add      r0, r0, #0xf8            ; 020E9A3C f80080e2
	add      r0, r0, #0x800           ; 020E9A40 020b80e2
	bl       Thunk_02088E5C           ; 020E9A44 047dfeeb
	ldr      r0, [r4]                 ; 020E9A48 000094e5
	mov      r1, r6                   ; 020E9A4C 0610a0e1
	ldr      r0, [r0, #0x1c]          ; 020E9A50 1c0090e5
	mov      r3, r6                   ; 020E9A54 0630a0e1
	str      r5, [sp]                 ; 020E9A58 00508de5
	add      r5, r0, #0xf8            ; 020E9A5C f85080e2
	add      r0, r0, #0x14c           ; 020E9A60 530f80e2
	add      r0, r0, #0x800           ; 020E9A64 020b80e2
	str      r0, [sp, #4]             ; 020E9A68 04008de5
	add      r0, r5, #0x800           ; 020E9A6C 020b85e2
	mov      r2, #8                   ; 020E9A70 0820a0e3
	bl       CanvasDrawText           ; 020E9A74 007efeeb
	add      r0, r5, #0x800           ; 020E9A78 020b85e2
	bl       CanvasUpload             ; 020E9A7C 087efeeb
	ldr      r0, [r4]                 ; 020E9A80 000094e5
	add      sp, sp, #0x48            ; 020E9A84 48d08de2
	ldr      r1, [r0, #0x1c]          ; 020E9A88 1c1090e5
	ldr      r0, [r1, #0x948]         ; 020E9A8C 480991e5
	add      r0, r0, #1               ; 020E9A90 010080e2
	str      r0, [r1, #0x948]         ; 020E9A94 480981e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020E9A98 f081bde8
.loc_020E9A9C:
	add      r0, r1, #0xf8            ; 020E9A9C f80081e2
	add      r0, r0, #0x800           ; 020E9AA0 020b80e2
	bl       CanvasClear              ; 020E9AA4 097efeeb
	ldr      r0, [r4]                 ; 020E9AA8 000094e5
	mov      r1, #0                   ; 020E9AAC 0010a0e3
	ldr      r0, [r0, #0x1c]          ; 020E9AB0 1c0090e5
	mvn      r2, #0                   ; 020E9AB4 0020e0e3
	add      r4, r0, #0xf8            ; 020E9AB8 f84080e2
	add      r0, r0, #0x14c           ; 020E9ABC 530f80e2
	mov      r3, r1                   ; 020E9AC0 0130a0e1
	str      r2, [sp]                 ; 020E9AC4 00208de5
	add      r5, r0, #0x800           ; 020E9AC8 025b80e2
	add      r0, r4, #0x800           ; 020E9ACC 020b84e2
	mov      r2, #8                   ; 020E9AD0 0820a0e3
	str      r5, [sp, #4]             ; 020E9AD4 04508de5
	bl       CanvasDrawText           ; 020E9AD8 e77dfeeb
	add      r0, r4, #0x800           ; 020E9ADC 020b84e2
	bl       CanvasUpload             ; 020E9AE0 ef7dfeeb
	add      sp, sp, #0x48            ; 020E9AE4 48d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020E9AE8 f081bde8
	.word    0x0223B42C          ; 020E9AEC


Sub_020E9AF0::
; General logic (not yet identified)
; arm at 0x020E9AF0, 0x84 bytes
; calls: CanvasClear, GfxResourceFree, GfxDrawClipped
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020E9AF0 18402de9
	sub      sp, sp, #0xc             ; 020E9AF4 0cd04de2
	ldr      r4, [pc, #0x70]          ; 020E9AF8 70409fe5
	ldr      r0, [r4]                 ; 020E9AFC 000094e5
	ldr      r1, [r0, #0x1c]          ; 020E9B00 1c1090e5
	ldr      r0, [r1, #0x948]         ; 020E9B04 480991e5
	cmp      r0, #0                   ; 020E9B08 000050e3
	addeq    sp, sp, #0xc             ; 020E9B0C 0cd08d02
	popeq    {r3, r4, pc}             ; 020E9B10 1880bd08
	add      r0, r1, #0xf8            ; 020E9B14 f80081e2
	add      r0, r0, #0x800           ; 020E9B18 020b80e2
	bl       CanvasClear              ; 020E9B1C eb7dfeeb
	ldr      r0, [r4]                 ; 020E9B20 000094e5
	ldr      r0, [r0, #0x1c]          ; 020E9B24 1c0090e5
	add      r0, r0, #0xf8            ; 020E9B28 f80080e2
	add      r0, r0, #0x800           ; 020E9B2C 020b80e2
	bl       GfxResourceFree          ; 020E9B30 b87dfeeb
	ldr      r0, [r4]                 ; 020E9B34 000094e5
	mov      r2, #0                   ; 020E9B38 0020a0e3
	ldr      r1, [r0, #0x1c]          ; 020E9B3C 1c1090e5
	mov      r0, #1                   ; 020E9B40 0100a0e3
	str      r2, [r1, #0x948]         ; 020E9B44 482981e5
	mov      r1, #0x20                ; 020E9B48 2010a0e3
	str      r1, [sp]                 ; 020E9B4C 00108de5
	mov      r1, #4                   ; 020E9B50 0410a0e3
	str      r1, [sp, #4]             ; 020E9B54 04108de5
	mov      r1, r0                   ; 020E9B58 0010a0e1
	mov      r3, r2                   ; 020E9B5C 0230a0e1
	str      r2, [sp, #8]             ; 020E9B60 08208de5
	bl       GfxDrawClipped           ; 020E9B64 624efeeb
	add      sp, sp, #0xc             ; 020E9B68 0cd08de2
	pop      {r3, r4, pc}             ; 020E9B6C 1880bde8
	.word    0x0223B42C          ; 020E9B70


Sub_020E9B74::
; General logic (not yet identified)
; arm at 0x020E9B74, 0x4 bytes
; called from 11 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020E9B74 0f002de9


Sub_020E9B78::
; Contains a loop
; arm at 0x020E9B78, 0x134 bytes
; calls: MiCpuFill8, TextNextChar, Sub_020E9D68
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020E9B78 f0472de9
	mov      r5, #0                   ; 020E9B7C 0050a0e3
	mov      r8, r2                   ; 020E9B80 0280a0e1
	mov      r7, r3                   ; 020E9B84 0370a0e1
	mov      sb, r0                   ; 020E9B88 0090a0e1
	mov      r0, r8                   ; 020E9B8C 0800a0e1
	mov      r1, r5                   ; 020E9B90 0510a0e1
	mov      r2, r7                   ; 020E9B94 0720a0e1
	bl       MiCpuFill8               ; 020E9B98 fa78fceb
	add      r4, sp, #0x24            ; 020E9B9C 24408de2
	mov      r0, r4                   ; 020E9BA0 0400a0e1
	bl       TextNextChar             ; 020E9BA4 a113fdeb
	and      r6, sb, #1               ; 020E9BA8 016009e2
	sub      sl, r7, #1               ; 020E9BAC 01a047e2
	b        .loc_020E9C14            ; 020E9BB0 170000ea
.loc_020E9BB4:
	cmp      r0, #0xa                 ; 020E9BB4 0a0050e3
	strbeq   r0, [r8, r5]             ; 020E9BB8 0500c807
	addeq    r5, r5, #1               ; 020E9BBC 01508502
	beq      .loc_020E9C0C            ; 020E9BC0 1100000a
	cmp      r6, #0                   ; 020E9BC4 000056e3
	beq      .loc_020E9BDC            ; 020E9BC8 0300000a
	tst      r0, #0xff00              ; 020E9BCC ff0c10e3
	bne      .loc_020E9BDC            ; 020E9BD0 0100001a
	and      r0, r0, #0xff            ; 020E9BD4 ff0000e2
	bl       Sub_020E9D68             ; 020E9BD8 620000eb
.loc_020E9BDC:
	ands     r1, r0, #0xff00          ; 020E9BDC ff1c10e2
	beq      .loc_020E9C04            ; 020E9BE0 0700000a
	asr      r1, r1, #8               ; 020E9BE4 4114a0e1
	strb     r1, [r8, r5]             ; 020E9BE8 0510c8e7
	add      r5, r5, #1               ; 020E9BEC 015085e2
	cmp      r5, sl                   ; 020E9BF0 0a0055e1
	subge    r5, r5, #1               ; 020E9BF4 015045a2
	movge    r0, #0                   ; 020E9BF8 0000a0a3
	strbge   r0, [r8, r5]             ; 020E9BFC 0500c8a7
	bge      .loc_020E9C24            ; 020E9C00 070000aa
.loc_020E9C04:
	strb     r0, [r8, r5]             ; 020E9C04 0500c8e7
	add      r5, r5, #1               ; 020E9C08 015085e2
.loc_020E9C0C:
	mov      r0, r4                   ; 020E9C0C 0400a0e1
	bl       TextNextChar             ; 020E9C10 8613fdeb
.loc_020E9C14:
	cmp      r0, #0                   ; 020E9C14 000050e3
	beq      .loc_020E9C24            ; 020E9C18 0100000a
	cmp      r5, sl                   ; 020E9C1C 0a0055e1
	blt      .loc_020E9BB4            ; 020E9C20 e3ffffba
.loc_020E9C24:
	tst      sb, #0xe                 ; 020E9C24 0e0019e3
	beq      .loc_020E9C90            ; 020E9C28 1800000a
	tst      sb, #2                   ; 020E9C2C 020019e3
	ldrne    r3, [pc, #0x68]          ; 020E9C30 68309f15
	bne      .loc_020E9C60            ; 020E9C34 0900001a
	tst      sb, #4                   ; 020E9C38 040019e3
	ldrne    r3, [pc, #0x60]          ; 020E9C3C 60309f15
	bne      .loc_020E9C60            ; 020E9C40 0600001a
	tst      sb, #8                   ; 020E9C44 080019e3
	ldrne    r3, [pc, #0x58]          ; 020E9C48 58309f15
	bne      .loc_020E9C60            ; 020E9C4C 0300001a
	mov      r0, r5                   ; 020E9C50 0500a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, lr} ; 020E9C54 f047bde8
	add      sp, sp, #0x10            ; 020E9C58 10d08de2
	bx       lr                       ; 020E9C5C 1eff2fe1
.loc_020E9C60:
	cmp      r3, #0                   ; 020E9C60 000053e3
	beq      .loc_020E9C90            ; 020E9C64 0900000a
	and      r0, r3, #0xff00          ; 020E9C68 ff0c03e2
	asr      r2, r0, #8               ; 020E9C6C 4024a0e1
	add      r1, r5, #1               ; 020E9C70 011085e2
	sub      r0, r7, #1               ; 020E9C74 010047e2
	cmp      r1, r0                   ; 020E9C78 000051e1
	strb     r2, [r8, r5]             ; 020E9C7C 0520c8e7
	movge    r0, #0                   ; 020E9C80 0000a0a3
	strbge   r0, [r8, r5]             ; 020E9C84 0500c8a7
	strblt   r3, [r8, r1]             ; 020E9C88 0130c8b7
	addlt    r5, r5, #2               ; 020E9C8C 025085b2
.loc_020E9C90:
	mov      r0, r5                   ; 020E9C90 0500a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, lr} ; 020E9C94 f047bde8
	add      sp, sp, #0x10            ; 020E9C98 10d08de2
	bx       lr                       ; 020E9C9C 1eff2fe1
	.word    0x00008193          ; 020E9CA0
	.word    0x00008192          ; 020E9CA4
	.word    0x00009387          ; 020E9CA8


Sub_020E9CAC::
; General logic (not yet identified)
; arm at 0x020E9CAC, 0x4 bytes
; called from 5 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020E9CAC 0f002de9


Sub_020E9CB0::
; Contains a loop
; arm at 0x020E9CB0, 0xB8 bytes
; calls: MiCpuFill8, TextNextChar, Sub_020CAB18
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020E9CB0 f8412de9
	sub      sp, sp, #4               ; 020E9CB4 04d04de2
	mov      r4, r1                   ; 020E9CB8 0140a0e1
	mov      r0, r4                   ; 020E9CBC 0400a0e1
	mov      r1, #0xff                ; 020E9CC0 ff10a0e3
	mov      r5, r2                   ; 020E9CC4 0250a0e1
	mov      r8, #0                   ; 020E9CC8 0080a0e3
	bl       MiCpuFill8               ; 020E9CCC ad78fceb
	add      r6, sp, #0               ; 020E9CD0 00608de2
	mov      r1, r8                   ; 020E9CD4 0810a0e1
	mov      r0, r6                   ; 020E9CD8 0600a0e1
	mov      r2, #4                   ; 020E9CDC 0420a0e3
	bl       MiCpuFill8               ; 020E9CE0 a878fceb
	ldr      r0, [sp, #0x20]          ; 020E9CE4 20009de5
	cmp      r0, #0                   ; 020E9CE8 000050e3
	addeq    sp, sp, #4               ; 020E9CEC 04d08d02
	popeq    {r3, r4, r5, r6, r7, r8, lr} ; 020E9CF0 f841bd08
	addeq    sp, sp, #0x10            ; 020E9CF4 10d08d02
	bxeq     lr                       ; 020E9CF8 1eff2f01
	add      r7, sp, #0x20            ; 020E9CFC 20708de2
	mov      r0, r7                   ; 020E9D00 0700a0e1
	bl       TextNextChar             ; 020E9D04 4913fdeb
	sub      r5, r5, #1               ; 020E9D08 015045e2
	b        .loc_020E9D3C            ; 020E9D0C 0a0000ea
.loc_020E9D10:
	cmp      r0, #0xa                 ; 020E9D10 0a0050e3
	beq      .loc_020E9D34            ; 020E9D14 0600000a
	asr      r1, r0, #8               ; 020E9D18 4014a0e1
	strb     r0, [sp, #1]             ; 020E9D1C 0100cde5
	mov      r0, r6                   ; 020E9D20 0600a0e1
	strb     r1, [sp]                 ; 020E9D24 0010cde5
	bl       Sub_020CAB18             ; 020E9D28 7a83ffeb
	strb     r0, [r4, r8]             ; 020E9D2C 0800c4e7
	add      r8, r8, #1               ; 020E9D30 018088e2
.loc_020E9D34:
	mov      r0, r7                   ; 020E9D34 0700a0e1
	bl       TextNextChar             ; 020E9D38 3c13fdeb
.loc_020E9D3C:
	cmp      r0, #0                   ; 020E9D3C 000050e3
	addeq    sp, sp, #4               ; 020E9D40 04d08d02
	popeq    {r3, r4, r5, r6, r7, r8, lr} ; 020E9D44 f841bd08
	addeq    sp, sp, #0x10            ; 020E9D48 10d08d02
	bxeq     lr                       ; 020E9D4C 1eff2f01
	cmp      r8, r5                   ; 020E9D50 050058e1
	blo      .loc_020E9D10            ; 020E9D54 edffff3a
	add      sp, sp, #4               ; 020E9D58 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, lr} ; 020E9D5C f841bde8
	add      sp, sp, #0x10            ; 020E9D60 10d08de2
	bx       lr                       ; 020E9D64 1eff2fe1


Sub_020E9D68::
; References strings: " abcdefghijklmnopqrstuvwxyz" | " ABCDEFGHIJKLMNOPQRSTUVWXYZ" | " 0123456789/:%-+"
; arm at 0x020E9D68, 0xC0 bytes
; calls: Strlen_0201AD74
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020E9D68 10402de9
	mov      r1, r0                   ; 020E9D6C 0010a0e1
	cmp      r1, #0x61                ; 020E9D70 610051e3
	blo      .loc_020E9DA0            ; 020E9D74 0900003a
	cmp      r1, #0x7a                ; 020E9D78 7a0051e3
	bhi      .loc_020E9DA0            ; 020E9D7C 0700008a
	; string " abcdefghijklmnopqrstuvwxyz"
	ldr      r4, [pc, #0x88]          ; 020E9D80 88409fe5
	mov      r0, r4                   ; 020E9D84 0400a0e1
	bl       Strlen_0201AD74          ; 020E9D88 f9c3fceb
	cmp      r0, #0                   ; 020E9D8C 000050e3
	moveq    r0, r4                   ; 020E9D90 0400a001
	; string " abcdefghijklmnopqrstuvwxyz"
	ldr      r1, [pc, #0x74]          ; 020E9D94 74109fe5
	; ptr 0x02144995
	ldr      r2, [pc, #0x74]          ; 020E9D98 74209fe5
	b        .loc_020E9DEC            ; 020E9D9C 120000ea
.loc_020E9DA0:
	cmp      r1, #0x41                ; 020E9DA0 410051e3
	blo      .loc_020E9DD0            ; 020E9DA4 0900003a
	cmp      r1, #0x5a                ; 020E9DA8 5a0051e3
	bhi      .loc_020E9DD0            ; 020E9DAC 0700008a
	; string " ABCDEFGHIJKLMNOPQRSTUVWXYZ"
	ldr      r4, [pc, #0x60]          ; 020E9DB0 60409fe5
	mov      r0, r4                   ; 020E9DB4 0400a0e1
	bl       Strlen_0201AD74          ; 020E9DB8 edc3fceb
	cmp      r0, #0                   ; 020E9DBC 000050e3
	moveq    r0, r4                   ; 020E9DC0 0400a001
	; string " ABCDEFGHIJKLMNOPQRSTUVWXYZ"
	ldr      r1, [pc, #0x4c]          ; 020E9DC4 4c109fe5
	; ptr 0x021449CC
	ldr      r2, [pc, #0x4c]          ; 020E9DC8 4c209fe5
	b        .loc_020E9DEC            ; 020E9DCC 060000ea
.loc_020E9DD0:
	; string " 0123456789/:%-+"
	ldr      r4, [pc, #0x48]          ; 020E9DD0 48409fe5
	mov      r0, r4                   ; 020E9DD4 0400a0e1
	bl       Strlen_0201AD74          ; 020E9DD8 e5c3fceb
	cmp      r0, #0                   ; 020E9DDC 000050e3
	; string " 0123456789/:%-+"
	ldr      r1, [pc, #0x38]          ; 020E9DE0 38109fe5
	; ptr 0x02144974
	ldr      r2, [pc, #0x38]          ; 020E9DE4 38209fe5
	moveq    r0, r4                   ; 020E9DE8 0400a001
.loc_020E9DEC:
	sub      r0, r0, r1               ; 020E9DEC 010040e0
	add      r1, r2, r0, lsl #1       ; 020E9DF0 801082e0
	ldrb     r0, [r1]                 ; 020E9DF4 0000d1e5
	ldrb     r1, [r1, #1]             ; 020E9DF8 0110d1e5
	lsl      r0, r0, #0x10            ; 020E9DFC 0008a0e1
	orr      r0, r1, r0, lsr #8       ; 020E9E00 200481e1
	lsl      r0, r0, #0x10            ; 020E9E04 0008a0e1
	lsr      r0, r0, #0x10            ; 020E9E08 2008a0e1
	pop      {r4, pc}                 ; 020E9E0C 1080bde8
	; ptr to string " abcdefghijklmnopqrstuvwxyz"
	.word    0x0214493C          ; 020E9E10
	.word    0x02144995          ; 020E9E14
	; ptr to string " ABCDEFGHIJKLMNOPQRSTUVWXYZ"
	.word    0x02144958          ; 020E9E18
	.word    0x021449CC          ; 020E9E1C
	; ptr to string " 0123456789/:%-+"
	.word    0x0214492B          ; 020E9E20
	.word    0x02144974          ; 020E9E24


Sub_020E9E28::
; General logic (not yet identified)
; arm at 0x020E9E28, 0x4 bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020E9E28 0f002de9


Sub_020E9E2C::
; Contains a loop
; arm at 0x020E9E2C, 0x44 bytes
; calls: TextNextChar
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020E9E2C 38402de9
	add      r5, sp, #0x10            ; 020E9E30 10508de2
	mov      r0, r5                   ; 020E9E34 0500a0e1
	mov      r4, #0                   ; 020E9E38 0040a0e3
	bl       TextNextChar             ; 020E9E3C fb12fdeb
	cmp      r0, #0                   ; 020E9E40 000050e3
	beq      .loc_020E9E60            ; 020E9E44 0500000a
.loc_020E9E48:
	cmp      r0, #0xa                 ; 020E9E48 0a0050e3
	mov      r0, r5                   ; 020E9E4C 0500a0e1
	addeq    r4, r4, #1               ; 020E9E50 01408402
	bl       TextNextChar             ; 020E9E54 f512fdeb
	cmp      r0, #0                   ; 020E9E58 000050e3
	bne      .loc_020E9E48            ; 020E9E5C f9ffff1a
.loc_020E9E60:
	add      r0, r4, #1               ; 020E9E60 010084e2
	pop      {r3, r4, r5, lr}         ; 020E9E64 3840bde8
	add      sp, sp, #0x10            ; 020E9E68 10d08de2
	bx       lr                       ; 020E9E6C 1eff2fe1


Sub_020E9E70::
; General logic (not yet identified)
; arm at 0x020E9E70, 0x4 bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020E9E70 0f002de9


Sub_020E9E74::
; Contains a loop
; arm at 0x020E9E74, 0x154 bytes
; calls: HeapAlloc, AllocCountInc, TextNextChar, MiCpuFill8, Sub_020A55A4, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020E9E74 f84f2de9
	ldr      r1, [pc, #0x144]         ; 020E9E78 44119fe5
	lsl      r5, r2, #1               ; 020E9E7C 8250a0e1
	mov      sl, r0                   ; 020E9E80 00a0a0e1
	ldr      r0, [r1]                 ; 020E9E84 000091e5
	mov      r1, r5                   ; 020E9E88 0510a0e1
	mov      r2, #4                   ; 020E9E8C 0420a0e3
	str      r3, [sp]                 ; 020E9E90 00308de5
	bl       HeapAlloc                ; 020E9E94 0cfafceb
	movs     r7, r0                   ; 020E9E98 0070b0e1
	beq      .loc_020E9EA4            ; 020E9E9C 0000000a
	bl       AllocCountInc            ; 020E9EA0 9c40feeb
.loc_020E9EA4:
	mov      r8, #0                   ; 020E9EA4 0080a0e3
	add      r0, sp, #0x2c            ; 020E9EA8 2c008de2
	mov      r6, r8                   ; 020E9EAC 0860a0e1
	bl       TextNextChar             ; 020E9EB0 de12fdeb
	mov      sb, r0                   ; 020E9EB4 0090a0e1
	mov      r0, r7                   ; 020E9EB8 0700a0e1
	mov      r1, r8                   ; 020E9EBC 0810a0e1
	mov      r2, r5                   ; 020E9EC0 0520a0e1
	bl       MiCpuFill8               ; 020E9EC4 2f78fceb
	cmp      sb, #0                   ; 020E9EC8 000059e3
	beq      .loc_020E9F6C            ; 020E9ECC 2600000a
	sub      r4, r5, #1               ; 020E9ED0 014045e2
	mov      fp, r8                   ; 020E9ED4 08b0a0e1
.loc_020E9ED8:
	cmp      sb, #0xa                 ; 020E9ED8 0a0059e3
	bne      .loc_020E9F0C            ; 020E9EDC 0a00001a
	mov      r0, sl                   ; 020E9EE0 0a00a0e1
	mov      r1, r6                   ; 020E9EE4 0610a0e1
	mov      r2, r7                   ; 020E9EE8 0720a0e1
	bl       Sub_020A55A4             ; 020E9EEC acedfeeb
	mov      r0, r7                   ; 020E9EF0 0700a0e1
	mov      r1, fp                   ; 020E9EF4 0b10a0e1
	mov      r2, r5                   ; 020E9EF8 0520a0e1
	bl       MiCpuFill8               ; 020E9EFC 2178fceb
	mov      r8, fp                   ; 020E9F00 0b80a0e1
	add      r6, r6, #1               ; 020E9F04 016086e2
	b        .loc_020E9F5C            ; 020E9F08 130000ea
.loc_020E9F0C:
	ands     r0, sb, #0xff00          ; 020E9F0C ff0c19e2
	beq      .loc_020E9F54            ; 020E9F10 0f00000a
	asr      r0, r0, #8               ; 020E9F14 4004a0e1
	strb     r0, [r7, r8]             ; 020E9F18 0800c7e7
	add      r8, r8, #1               ; 020E9F1C 018088e2
	cmp      r8, r4                   ; 020E9F20 040058e1
	blo      .loc_020E9F54            ; 020E9F24 0a00003a
	cmp      r7, #0                   ; 020E9F28 000057e3
	beq      .loc_020E9F34            ; 020E9F2C 0000000a
	bl       AllocCountDec            ; 020E9F30 7e40feeb
.loc_020E9F34:
	ldr      r0, [pc, #0x88]          ; 020E9F34 88009fe5
	mov      r1, r7                   ; 020E9F38 0710a0e1
	ldr      r0, [r0]                 ; 020E9F3C 000090e5
	bl       HeapFree                 ; 020E9F40 edf9fceb
	mov      r0, #0                   ; 020E9F44 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020E9F48 f84fbde8
	add      sp, sp, #0x10            ; 020E9F4C 10d08de2
	bx       lr                       ; 020E9F50 1eff2fe1
.loc_020E9F54:
	strb     sb, [r7, r8]             ; 020E9F54 0890c7e7
	add      r8, r8, #1               ; 020E9F58 018088e2
.loc_020E9F5C:
	add      r0, sp, #0x2c            ; 020E9F5C 2c008de2
	bl       TextNextChar             ; 020E9F60 b212fdeb
	movs     sb, r0                   ; 020E9F64 0090b0e1
	bne      .loc_020E9ED8            ; 020E9F68 daffff1a
.loc_020E9F6C:
	ldrsb    r0, [r7]                 ; 020E9F6C d000d7e1
	cmp      r0, #0                   ; 020E9F70 000050e3
	beq      .loc_020E9F8C            ; 020E9F74 0400000a
	mov      r0, sl                   ; 020E9F78 0a00a0e1
	mov      r1, r6                   ; 020E9F7C 0610a0e1
	mov      r2, r7                   ; 020E9F80 0720a0e1
	bl       Sub_020A55A4             ; 020E9F84 86edfeeb
	add      r6, r6, #1               ; 020E9F88 016086e2
.loc_020E9F8C:
	cmp      r7, #0                   ; 020E9F8C 000057e3
	beq      .loc_020E9F98            ; 020E9F90 0000000a
	bl       AllocCountDec            ; 020E9F94 6540feeb
.loc_020E9F98:
	ldr      r0, [pc, #0x24]          ; 020E9F98 24009fe5
	mov      r1, r7                   ; 020E9F9C 0710a0e1
	ldr      r0, [r0]                 ; 020E9FA0 000090e5
	bl       HeapFree                 ; 020E9FA4 d4f9fceb
	ldr      r0, [sp]                 ; 020E9FA8 00009de5
	cmp      r6, r0                   ; 020E9FAC 000056e1
	moveq    r0, #1                   ; 020E9FB0 0100a003
	movne    r0, #0                   ; 020E9FB4 0000a013
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020E9FB8 f84fbde8
	add      sp, sp, #0x10            ; 020E9FBC 10d08de2
	bx       lr                       ; 020E9FC0 1eff2fe1
	.word    0x02173614          ; 020E9FC4


Sub_020E9FC8::
; General logic (not yet identified)
; arm at 0x020E9FC8, 0x4 bytes
; called from 2 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020E9FC8 0f002de9


Sub_020E9FCC::
; General logic (not yet identified)
; arm at 0x020E9FCC, 0x24 bytes
; calls: Sub_020E9FF0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020E9FCC 08402de9
	add      r3, sp, #0x10            ; 020E9FD0 10308de2
	bic      r3, r3, #3               ; 020E9FD4 0330c3e3
	ldr      r2, [sp, #0x10]          ; 020E9FD8 10209de5
	add      r3, r3, #4               ; 020E9FDC 043083e2
	bl       Sub_020E9FF0             ; 020E9FE0 020000eb
	pop      {r3, lr}                 ; 020E9FE4 0840bde8
	add      sp, sp, #0x10            ; 020E9FE8 10d08de2
	bx       lr                       ; 020E9FEC 1eff2fe1


Sub_020E9FF0::
; General logic (not yet identified)
; arm at 0x020E9FF0, 0x84 bytes
; calls: HeapAlloc, AllocCountInc, Sub_0201B818, Sub_020E9B74, AllocCountDec, HeapFree
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020E9FF0 f0412de9
	ldr      ip, [pc, #0x74]          ; 020E9FF4 74c09fe5
	mov      r8, r0                   ; 020E9FF8 0080a0e1
	ldr      r0, [ip]                 ; 020E9FFC 00009ce5
	mov      r6, r2                   ; 020EA000 0260a0e1
	mvn      r2, #3                   ; 020EA004 0320e0e3
	mov      r7, r1                   ; 020EA008 0170a0e1
	mov      r4, r3                   ; 020EA00C 0340a0e1
	bl       HeapAlloc                ; 020EA010 adf9fceb
	movs     r5, r0                   ; 020EA014 0050b0e1
	beq      .loc_020EA020            ; 020EA018 0000000a
	bl       AllocCountInc            ; 020EA01C 3d40feeb
.loc_020EA020:
	mov      r0, r5                   ; 020EA020 0500a0e1
	mov      r1, r7                   ; 020EA024 0710a0e1
	mov      r2, r6                   ; 020EA028 0620a0e1
	mov      r3, r4                   ; 020EA02C 0430a0e1
	bl       Sub_0201B818             ; 020EA030 f8c5fceb
	mov      r1, r5                   ; 020EA034 0510a0e1
	mov      r2, r8                   ; 020EA038 0820a0e1
	mov      r3, r7                   ; 020EA03C 0730a0e1
	mov      r0, #1                   ; 020EA040 0100a0e3
	bl       Sub_020E9B74             ; 020EA044 cafeffeb
	mov      r4, r0                   ; 020EA048 0040a0e1
	cmp      r5, #0                   ; 020EA04C 000055e3
	beq      .loc_020EA058            ; 020EA050 0000000a
	bl       AllocCountDec            ; 020EA054 3540feeb
.loc_020EA058:
	ldr      r0, [pc, #0x10]          ; 020EA058 10009fe5
	mov      r1, r5                   ; 020EA05C 0510a0e1
	ldr      r0, [r0]                 ; 020EA060 000090e5
	bl       HeapFree                 ; 020EA064 a4f9fceb
	mov      r0, r4                   ; 020EA068 0400a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020EA06C f081bde8
	.word    0x02173614          ; 020EA070


Sub_020EA074::
; General logic (not yet identified)
; arm at 0x020EA074, 0x64 bytes
; calls: HeapAlloc, AllocCountInc, MiCpuFill8, MsgExpandEscapes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020EA074 f8402de9
	mov      r6, r1                   ; 020EA078 0160a0e1
	mov      r7, r0                   ; 020EA07C 0070a0e1
	ldr      r0, [pc, #0x4c]          ; 020EA080 4c009fe5
	cmp      r6, #1                   ; 020EA084 010056e3
	movlt    r6, #2                   ; 020EA088 0260a0b3
	lsl      r5, r6, #1               ; 020EA08C 8650a0e1
	ldr      r0, [r0]                 ; 020EA090 000090e5
	mov      r1, r5                   ; 020EA094 0510a0e1
	mov      r2, #4                   ; 020EA098 0420a0e3
	bl       HeapAlloc                ; 020EA09C 8af9fceb
	movs     r4, r0                   ; 020EA0A0 0040b0e1
	beq      .loc_020EA0AC            ; 020EA0A4 0000000a
	bl       AllocCountInc            ; 020EA0A8 1a40feeb
.loc_020EA0AC:
	mov      r0, r4                   ; 020EA0AC 0400a0e1
	mov      r2, r5                   ; 020EA0B0 0520a0e1
	mov      r1, #0                   ; 020EA0B4 0010a0e3
	bl       MiCpuFill8               ; 020EA0B8 b277fceb
	mov      r0, r7                   ; 020EA0BC 0700a0e1
	mov      r1, r4                   ; 020EA0C0 0410a0e1
	sub      r2, r6, #1               ; 020EA0C4 012046e2
	bl       MsgExpandEscapes         ; 020EA0C8 1ceafeeb
	mov      r0, r4                   ; 020EA0CC 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020EA0D0 f880bde8
	.word    0x02173614          ; 020EA0D4


Sub_020EA0D8::
; General logic (not yet identified)
; arm at 0x020EA0D8, 0x2C bytes
; calls: AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020EA0D8 10402de9
	movs     r4, r0                   ; 020EA0DC 0040b0e1
	beq      .loc_020EA0E8            ; 020EA0E0 0000000a
	bl       AllocCountDec            ; 020EA0E4 1140feeb
.loc_020EA0E8:
	ldr      r0, [pc, #0x10]          ; 020EA0E8 10009fe5
	mov      r1, r4                   ; 020EA0EC 0410a0e1
	ldr      r0, [r0]                 ; 020EA0F0 000090e5
	bl       HeapFree                 ; 020EA0F4 80f9fceb
	mov      r0, #1                   ; 020EA0F8 0100a0e3
	pop      {r4, pc}                 ; 020EA0FC 1080bde8
	.word    0x02173614          ; 020EA100


Sub_020EA104::
; General logic (not yet identified)
; arm at 0x020EA104, 0xA0 bytes
; calls: TaskCreate, HeapAlloc, AllocCountInc, MiCpuFill8, MiCpuCopy8, CacheMpu_020EA280
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020EA104 70402de9
	ldr      r5, [pc, #0x84]          ; 020EA108 84509fe5
	mov      r2, r0                   ; 020EA10C 0020a0e1
	ldr      r0, [r5]                 ; 020EA110 000095e5
	mov      r4, r1                   ; 020EA114 0140a0e1
	cmp      r0, #0                   ; 020EA118 000050e3
	popne    {r4, r5, r6, pc}         ; 020EA11C 7080bd18
	; func pointer
	ldr      r0, [pc, #0x70]          ; 020EA120 70009fe5
	mov      r1, r2                   ; 020EA124 0210a0e1
	bl       TaskCreate               ; 020EA128 bf3bfeeb
	; func pointer
	ldr      r2, [pc, #0x68]          ; 020EA12C 68209fe5
	str      r0, [r5]                 ; 020EA130 000085e5
	str      r2, [r0, #0x10]          ; 020EA134 102080e5
	ldr      r1, [pc, #0x60]          ; 020EA138 60109fe5
	mov      r2, #4                   ; 020EA13C 0420a0e3
	ldr      r0, [r1]                 ; 020EA140 000091e5
	mov      r1, #0x94                ; 020EA144 9410a0e3
	bl       HeapAlloc                ; 020EA148 5ff9fceb
	movs     r6, r0                   ; 020EA14C 0060b0e1
	beq      .loc_020EA158            ; 020EA150 0000000a
	bl       AllocCountInc            ; 020EA154 ef3ffeeb
.loc_020EA158:
	ldr      r5, [pc, #0x34]          ; 020EA158 34509fe5
	mov      r1, #0                   ; 020EA15C 0010a0e3
	ldr      r0, [r5]                 ; 020EA160 000095e5
	mov      r2, #0x94                ; 020EA164 9420a0e3
	str      r6, [r0, #0x1c]          ; 020EA168 1c6080e5
	ldr      r0, [r5]                 ; 020EA16C 000095e5
	ldr      r0, [r0, #0x1c]          ; 020EA170 1c0090e5
	bl       MiCpuFill8               ; 020EA174 8377fceb
	ldr      r1, [r5]                 ; 020EA178 001095e5
	mov      r0, r4                   ; 020EA17C 0400a0e1
	ldr      r1, [r1, #0x1c]          ; 020EA180 1c1091e5
	mov      r2, #0x18                ; 020EA184 1820a0e3
	bl       MiCpuCopy8               ; 020EA188 dc77fceb
	bl       CacheMpu_020EA280        ; 020EA18C 3b0000eb
	pop      {r4, r5, r6, pc}         ; 020EA190 7080bde8
	.word    0x0223B530          ; 020EA194
	; func pointer -> Sub_020EA380
	.word    0x020EA380          ; 020EA198
	; func pointer -> Sub_020EA2C8
	.word    0x020EA2C8          ; 020EA19C
	.word    0x02173614          ; 020EA1A0


Sub_020EA1A4::
; General logic (not yet identified)
; arm at 0x020EA1A4, 0x20 bytes
; calls: TaskDelete
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 020EA1A4 08402de9
	ldr      r0, [pc, #0x10]          ; 020EA1A8 10009fe5
	ldr      r0, [r0]                 ; 020EA1AC 000090e5
	cmp      r0, #0                   ; 020EA1B0 000050e3
	popeq    {r3, pc}                 ; 020EA1B4 0880bd08
	bl       TaskDelete               ; 020EA1B8 d63bfeeb
	pop      {r3, pc}                 ; 020EA1BC 0880bde8
	.word    0x0223B530          ; 020EA1C0


Sub_020EA1C4::
; Leaf function (calls nothing)
; arm at 0x020EA1C4, 0x1C bytes
; called from 3 known site(s)
	.arm
	ldr      r1, [pc, #0x10]          ; 020EA1C4 10109fe5
	ldr      r1, [r1]                 ; 020EA1C8 001091e5
	cmp      r1, #0                   ; 020EA1CC 000051e3
	ldrne    r1, [r1, #0x1c]          ; 020EA1D0 1c109115
	strhne   r0, [r1, #0x90]          ; 020EA1D4 b009c111
	bx       lr                       ; 020EA1D8 1eff2fe1
	.word    0x0223B530          ; 020EA1DC


Sub_020EA1E0::
; General logic (not yet identified)
; arm at 0x020EA1E0, 0x70 bytes
; calls: Strcpy, CanvasClear, CanvasDrawText, CanvasUpload
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 020EA1E0 10402de9
	sub      sp, sp, #8               ; 020EA1E4 08d04de2
	ldr      r4, [pc, #0x5c]          ; 020EA1E8 5c409fe5
	mov      r1, r0                   ; 020EA1EC 0010a0e1
	ldr      r0, [r4]                 ; 020EA1F0 000094e5
	ldr      r0, [r0, #0x1c]          ; 020EA1F4 1c0090e5
	add      r0, r0, #0x70            ; 020EA1F8 700080e2
	bl       Strcpy                   ; 020EA1FC 8ec2fceb
	ldr      r0, [r4]                 ; 020EA200 000094e5
	ldr      r0, [r0, #0x1c]          ; 020EA204 1c0090e5
	add      r0, r0, #0x20            ; 020EA208 200080e2
	bl       CanvasClear              ; 020EA20C 2f7cfeeb
	mov      r1, #0                   ; 020EA210 0010a0e3
	ldr      r2, [r4]                 ; 020EA214 002094e5
	mvn      r0, #0                   ; 020EA218 0000e0e3
	ldr      r4, [r2, #0x1c]          ; 020EA21C 1c4092e5
	mov      r2, r1                   ; 020EA220 0120a0e1
	mov      r3, r1                   ; 020EA224 0130a0e1
	str      r0, [sp]                 ; 020EA228 00008de5
	add      r0, r4, #0x70            ; 020EA22C 700084e2
	str      r0, [sp, #4]             ; 020EA230 04008de5
	add      r0, r4, #0x20            ; 020EA234 200084e2
	bl       CanvasDrawText           ; 020EA238 0f7cfeeb
	add      r0, r4, #0x20            ; 020EA23C 200084e2
	bl       CanvasUpload             ; 020EA240 177cfeeb
	add      sp, sp, #8               ; 020EA244 08d08de2
	pop      {r4, pc}                 ; 020EA248 1080bde8
	.word    0x0223B530          ; 020EA24C


Sub_020EA250::
; Leaf function (calls nothing)
; arm at 0x020EA250, 0x30 bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [pc, #0x24]          ; 020EA250 24009fe5
	ldr      r0, [r0]                 ; 020EA254 000090e5
	ldr      r0, [r0, #0x1c]          ; 020EA258 1c0090e5
	ldrsh    r0, [r0, #0x8a]          ; 020EA25C fa08d0e1
	tst      r0, #1                   ; 020EA260 010010e3
	movne    r0, #1                   ; 020EA264 0100a013
	bxne     lr                       ; 020EA268 1eff2f11
	tst      r0, #2                   ; 020EA26C 020010e3
	movne    r0, #2                   ; 020EA270 0200a013
	moveq    r0, #0                   ; 020EA274 0000a003
	bx       lr                       ; 020EA278 1eff2fe1
	.word    0x0223B530          ; 020EA27C


CacheMpu_020EA280::
; General logic (not yet identified)
; arm at 0x020EA280, 0x48 bytes, class: cache_mpu
; calls: ResourceRefAcquire, Memset_020CA784, Strcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020EA280 38402de9
	mov      r5, #0                   ; 020EA284 0050a0e3
	mov      r0, r5                   ; 020EA288 0500a0e1
	bl       ResourceRefAcquire       ; 020EA28C a67afeeb
	ldr      r4, [pc, #0x2c]          ; 020EA290 2c409fe5
	mov      r0, r5                   ; 020EA294 0500a0e1
	ldr      r2, [r4]                 ; 020EA298 002094e5
	mov      r1, #1                   ; 020EA29C 0110a0e3
	ldr      r2, [r2, #0x1c]          ; 020EA2A0 1c2092e5
	add      r2, r2, #0x18            ; 020EA2A4 182082e2
	bl       Memset_020CA784          ; 020EA2A8 3581ffeb
	ldr      r0, [r4]                 ; 020EA2AC 000094e5
	ldr      r0, [r0, #0x1c]          ; 020EA2B0 1c0090e5
	ldr      r1, [r0, #0x14]          ; 020EA2B4 141090e5
	add      r0, r0, #0x70            ; 020EA2B8 700080e2
	bl       Strcpy                   ; 020EA2BC 5ec2fceb
	pop      {r3, r4, r5, pc}         ; 020EA2C0 3880bde8
	.word    0x0223B530          ; 020EA2C4


Sub_020EA2C8::
; General logic (not yet identified)
; arm at 0x020EA2C8, 0xB8 bytes
; calls: Sub_020CA888, CanvasClear, GfxResourceFree, ResourceRefRelease, GfxDrawClipped, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r4, r5, lr}             ; 020EA2C8 30402de9
	sub      sp, sp, #0xc             ; 020EA2CC 0cd04de2
	ldr      r5, [pc, #0xa0]          ; 020EA2D0 a0509fe5
	mov      r4, #0                   ; 020EA2D4 0040a0e3
	ldr      r1, [r5]                 ; 020EA2D8 001095e5
	mov      r0, r4                   ; 020EA2DC 0400a0e1
	ldr      r2, [r1, #0x1c]          ; 020EA2E0 1c2091e5
	mov      r1, #1                   ; 020EA2E4 0110a0e3
	add      r2, r2, #0x18            ; 020EA2E8 182082e2
	bl       Sub_020CA888             ; 020EA2EC 6581ffeb
	ldr      r0, [r5]                 ; 020EA2F0 000095e5
	ldr      r0, [r0, #0x1c]          ; 020EA2F4 1c0090e5
	add      r0, r0, #0x20            ; 020EA2F8 200080e2
	bl       CanvasClear              ; 020EA2FC f37bfeeb
	ldr      r0, [r5]                 ; 020EA300 000095e5
	ldr      r0, [r0, #0x1c]          ; 020EA304 1c0090e5
	add      r0, r0, #0x20            ; 020EA308 200080e2
	bl       GfxResourceFree          ; 020EA30C c17bfeeb
	mov      r0, r4                   ; 020EA310 0400a0e1
	bl       ResourceRefRelease       ; 020EA314 a27afeeb
	ldr      r0, [r5]                 ; 020EA318 000095e5
	mov      r1, #0x20                ; 020EA31C 2010a0e3
	ldr      r3, [r0, #0x1c]          ; 020EA320 1c3090e5
	mov      r0, #4                   ; 020EA324 0400a0e3
	str      r1, [sp]                 ; 020EA328 00108de5
	stmib    sp, {r0, r4}             ; 020EA32C 11008de9
	ldm      r3, {r0, r1}             ; 020EA330 030093e8
	ldrsh    r3, [r3, #0x10]          ; 020EA334 f031d3e1
	mov      r2, r4                   ; 020EA338 0420a0e1
	bl       GfxDrawClipped           ; 020EA33C 6c4cfeeb
	ldr      r0, [r5]                 ; 020EA340 000095e5
	ldr      r4, [r0, #0x1c]          ; 020EA344 1c4090e5
	cmp      r4, #0                   ; 020EA348 000054e3
	beq      .loc_020EA354            ; 020EA34C 0000000a
	bl       AllocCountDec            ; 020EA350 763ffeeb
.loc_020EA354:
	ldr      r0, [pc, #0x20]          ; 020EA354 20009fe5
	mov      r1, r4                   ; 020EA358 0410a0e1
	ldr      r0, [r0]                 ; 020EA35C 000090e5
	bl       HeapFree                 ; 020EA360 e5f8fceb
	ldr      r0, [pc, #0xc]           ; 020EA364 0c009fe5
	mov      r1, #0                   ; 020EA368 0010a0e3
	str      r1, [r0]                 ; 020EA36C 001080e5
	add      sp, sp, #0xc             ; 020EA370 0cd08de2
	pop      {r4, r5, pc}             ; 020EA374 3080bde8
	.word    0x0223B530          ; 020EA378
	.word    0x02173614          ; 020EA37C


Sub_020EA380::
; Contains a loop
; arm at 0x020EA380, 0x3D0 bytes
; calls: ImageLoad, Sub_02087A48, Sub_020881FC, Thunk_02088E5C, CanvasDrawText, CanvasUpload, Sub_020CA7D4, Sub_020CA930 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020EA380 f8412de9
	sub      sp, sp, #0x84            ; 020EA384 84d04de2
	ldr      r5, [pc, #0x3b8]         ; 020EA388 b8539fe5
	; ptr 0x02144A04
	ldr      r4, [pc, #0x3b8]         ; 020EA38C b8439fe5
	add      r3, sp, #0x18            ; 020EA390 18308de2
	mov      r2, #6                   ; 020EA394 0620a0e3
.loc_020EA398:
	ldrh     r0, [r4, #2]             ; 020EA398 b200d4e1
	ldrh     r1, [r4], #4             ; 020EA39C b410d4e0
	subs     r2, r2, #1               ; 020EA3A0 012052e2
	strh     r0, [r3, #2]             ; 020EA3A4 b200c3e1
	strh     r1, [r3], #4             ; 020EA3A8 b410c3e0
	bne      .loc_020EA398            ; 020EA3AC f9ffff1a
	ldr      r2, [r5]                 ; 020EA3B0 002095e5
	mov      r4, #0                   ; 020EA3B4 0040a0e3
	ldr      r1, [r2, #0x1c]          ; 020EA3B8 1c1092e5
	mov      r8, r4                   ; 020EA3BC 0480a0e1
	ldrsh    r0, [r1, #0x88]          ; 020EA3C0 f808d1e1
	cmp      r0, #0                   ; 020EA3C4 000050e3
	bne      .loc_020EA5F0            ; 020EA3C8 8800001a
	mov      r0, #4                   ; 020EA3CC 0400a0e3
	mov      r7, #1                   ; 020EA3D0 0170a0e3
	mov      r1, #0x1e                ; 020EA3D4 1e10a0e3
	strh     r4, [sp, #0x10]          ; 020EA3D8 b041cde1
	strh     r4, [sp, #0x12]          ; 020EA3DC b241cde1
	strh     r0, [sp, #0x16]          ; 020EA3E0 b601cde1
	mov      r6, #0x6c                ; 020EA3E4 6c60a0e3
	strh     r7, [sp, #0xc]           ; 020EA3E8 bc70cde1
	strh     r1, [sp, #0x14]          ; 020EA3EC b411cde1
	ldr      r1, [r2, #0x1c]          ; 020EA3F0 1c1092e5
	mov      r0, r6                   ; 020EA3F4 0600a0e1
	ldrsh    r1, [r1, #0x10]          ; 020EA3F8 f011d1e1
	strh     r1, [sp, #0xe]           ; 020EA3FC be10cde1
	bl       ImageLoad                ; 020EA400 4877feeb
	ldr      r0, [r5]                 ; 020EA404 000095e5
	add      r1, sp, #0x10            ; 020EA408 10108de2
	ldr      r8, [r0, #0x1c]          ; 020EA40C 1c8090e5
	add      r0, sp, #0xc             ; 020EA410 0c008de2
	ldrsh    r3, [r8, #8]             ; 020EA414 f830d8e1
	mov      r2, r6                   ; 020EA418 0620a0e1
	and      r3, r3, #0xff            ; 020EA41C ff3003e2
	str      r3, [sp]                 ; 020EA420 00308de5
	str      r1, [sp, #4]             ; 020EA424 04108de5
	str      r0, [sp, #8]             ; 020EA428 08008de5
	ldrsh    r3, [r8, #0xe]           ; 020EA42C fe30d8e1
	ldm      r8, {r0, r1}             ; 020EA430 030098e8
	bl       Sub_02087A48             ; 020EA434 8375feeb
	mov      r0, r6                   ; 020EA438 0600a0e1
	bl       Sub_020881FC             ; 020EA43C 6e77feeb
	ldr      r0, [r5]                 ; 020EA440 000095e5
	sub      r6, r6, #0x6d            ; 020EA444 6d6046e2
	ldr      r1, [r0, #0x1c]          ; 020EA448 1c1090e5
	mov      ip, #0xc                 ; 020EA44C 0cc0a0e3
	ldr      r1, [r1]                 ; 020EA450 001091e5
	mov      r2, #0xa                 ; 020EA454 0a20a0e3
	str      r1, [sp, #0x54]          ; 020EA458 54108de5
	ldr      r3, [r0, #0x1c]          ; 020EA45C 1c3090e5
	ldr      r8, [r3, #4]             ; 020EA460 048093e5
	add      r1, sp, #0x54            ; 020EA464 54108de2
	str      r4, [sp, #0x5c]          ; 020EA468 5c408de5
	str      r6, [sp, #0x60]          ; 020EA46C 60608de5
	str      r8, [sp, #0x58]          ; 020EA470 58808de5
	ldrsh    r8, [r3, #8]             ; 020EA474 f880d3e1
	and      r8, r8, #0xff            ; 020EA478 ff8008e2
	str      r7, [sp, #0x68]          ; 020EA47C 68708de5
	str      ip, [sp, #0x6c]          ; 020EA480 6cc08de5
	str      r8, [sp, #0x64]          ; 020EA484 64808de5
	ldrsh    r8, [r3, #0xe]           ; 020EA488 fe80d3e1
	strh     r2, [sp, #0x74]          ; 020EA48C b427cde1
	add      r2, r8, #0x16            ; 020EA490 162088e2
	mov      ip, #0xb                 ; 020EA494 0bc0a0e3
	strh     ip, [sp, #0x78]          ; 020EA498 b8c7cde1
	mov      r3, #2                   ; 020EA49C 0230a0e3
	mov      ip, #0xc                 ; 020EA4A0 0cc0a0e3
	strh     r3, [sp, #0x76]          ; 020EA4A4 b637cde1
	str      r2, [sp, #0x70]          ; 020EA4A8 70208de5
	ldr      r2, [r0, #0x1c]          ; 020EA4AC 1c2090e5
	ldrsh    r2, [r2, #0x10]          ; 020EA4B0 f021d2e1
	add      r2, r2, #1               ; 020EA4B4 012082e2
	strh     r3, [sp, #0x7c]          ; 020EA4B8 bc37cde1
	strh     r2, [sp, #0x7a]          ; 020EA4BC ba27cde1
	ldr      r0, [r0, #0x1c]          ; 020EA4C0 1c0090e5
	add      r0, r0, #0x20            ; 020EA4C4 200080e2
	bl       Thunk_02088E5C           ; 020EA4C8 637afeeb
	ldr      r0, [r5]                 ; 020EA4CC 000095e5
	mov      r1, r4                   ; 020EA4D0 0410a0e1
	ldr      r8, [r0, #0x1c]          ; 020EA4D4 1c8090e5
	mov      r2, r4                   ; 020EA4D8 0420a0e1
	str      r6, [sp]                 ; 020EA4DC 00608de5
	add      r0, r8, #0x70            ; 020EA4E0 700088e2
	str      r0, [sp, #4]             ; 020EA4E4 04008de5
	add      r0, r8, #0x20            ; 020EA4E8 200088e2
	mov      r3, r4                   ; 020EA4EC 0430a0e1
	bl       CanvasDrawText           ; 020EA4F0 617bfeeb
	add      r0, r8, #0x20            ; 020EA4F4 200088e2
	bl       CanvasUpload             ; 020EA4F8 697bfeeb
	ldr      r0, [r5]                 ; 020EA4FC 000095e5
	mov      r1, #0x61                ; 020EA500 6110a0e3
	ldr      r0, [r0, #0x1c]          ; 020EA504 1c0090e5
	mov      r8, #0                   ; 020EA508 0080a0e3
	ldr      r0, [r0]                 ; 020EA50C 000090e5
	mov      r6, #0xba                ; 020EA510 ba60a0e3
	cmp      r0, #1                   ; 020EA514 010050e3
	mov      r0, #0x20                ; 020EA518 2000a0e3
	str      r1, [sp, #0x30]          ; 020EA51C 30108de5
	strb     r0, [sp, #0x48]          ; 020EA520 4800cde5
	ldr      r0, [r5]                 ; 020EA524 000095e5
	moveq    r4, r7                   ; 020EA528 0740a001
	ldr      r2, [r0, #0x1c]          ; 020EA52C 1c2090e5
	mov      r1, #0x4e                ; 020EA530 4e10a0e3
	ldrsh    r2, [r2, #0xc]           ; 020EA534 fc20d2e1
	add      r7, sp, #0x30            ; 020EA538 30708de2
	str      r1, [sp, #0x34]          ; 020EA53C 34108de5
	strb     r2, [sp, #0x49]          ; 020EA540 4920cde5
	ldr      r2, [r0, #0x1c]          ; 020EA544 1c2090e5
	mov      r1, r6                   ; 020EA548 0610a0e1
	ldrsh    r3, [r2, #0x10]          ; 020EA54C f031d2e1
	mov      r2, r4                   ; 020EA550 0420a0e1
	lsl      r3, r3, #3               ; 020EA554 8331a0e1
	add      r3, r3, #0x10            ; 020EA558 103083e2
	str      r3, [sp, #0x38]          ; 020EA55C 38308de5
	ldr      r0, [r0, #0x1c]          ; 020EA560 1c0090e5
	str      r8, [sp]                 ; 020EA564 00808de5
	str      r7, [sp, #4]             ; 020EA568 04708de5
	ldrsh    r3, [r0, #0xa]           ; 020EA56C fa30d0e1
	add      r0, r0, #0x18            ; 020EA570 180080e2
	and      r3, r3, #0xff            ; 020EA574 ff3003e2
	bl       Sub_020CA7D4             ; 020EA578 9580ffeb
	mov      r0, #0xb2                ; 020EA57C b200a0e3
	str      r0, [sp, #0x34]          ; 020EA580 34008de5
	ldr      r3, [r5]                 ; 020EA584 003095e5
	mov      r1, r6                   ; 020EA588 0610a0e1
	ldr      r0, [r3, #0x1c]          ; 020EA58C 1c0093e5
	mov      r2, r4                   ; 020EA590 0420a0e1
	ldrsh    r0, [r0, #0x10]          ; 020EA594 f001d0e1
	lsl      r0, r0, #3               ; 020EA598 8001a0e1
	add      r0, r0, #0x10            ; 020EA59C 100080e2
	str      r0, [sp, #0x38]          ; 020EA5A0 38008de5
	ldr      r0, [r3, #0x1c]          ; 020EA5A4 1c0093e5
	str      r8, [sp]                 ; 020EA5A8 00808de5
	str      r7, [sp, #4]             ; 020EA5AC 04708de5
	ldrsh    r3, [r0, #0xa]           ; 020EA5B0 fa30d0e1
	add      r0, r0, #0x1c            ; 020EA5B4 1c0080e2
	and      r3, r3, #0xff            ; 020EA5B8 ff3003e2
	bl       Sub_020CA7D4             ; 020EA5BC 8480ffeb
	ldr      r0, [r5]                 ; 020EA5C0 000095e5
	mov      r1, #1                   ; 020EA5C4 0110a0e3
	ldr      r0, [r0, #0x1c]          ; 020EA5C8 1c0090e5
	add      r0, r0, #0x1c            ; 020EA5CC 1c0080e2
	bl       Sub_020CA930             ; 020EA5D0 d680ffeb
	ldr      r0, [r5]                 ; 020EA5D4 000095e5
	add      sp, sp, #0x84            ; 020EA5D8 84d08de2
	ldr      r1, [r0, #0x1c]          ; 020EA5DC 1c1090e5
	ldrsh    r0, [r1, #0x88]          ; 020EA5E0 f808d1e1
	add      r0, r0, #1               ; 020EA5E4 010080e2
	strh     r0, [r1, #0x88]          ; 020EA5E8 b808c1e1
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020EA5EC f881bde8
.loc_020EA5F0:
	cmp      r0, #1                   ; 020EA5F0 010050e3
	addne    sp, sp, #0x84            ; 020EA5F4 84d08d12
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 020EA5F8 f881bd18
	strh     r4, [r1, #0x8a]          ; 020EA5FC ba48c1e1
	ldr      r0, [r5]                 ; 020EA600 000095e5
	mov      r7, r4                   ; 020EA604 0470a0e1
	ldr      r0, [r0, #0x1c]          ; 020EA608 1c0090e5
	ldrsh    r0, [r0, #0x90]          ; 020EA60C f009d0e1
	cmp      r0, #0                   ; 020EA610 000050e3
	bne      .loc_020EA728            ; 020EA614 4300001a
	mov      r6, #1                   ; 020EA618 0160a0e3
	add      r0, sp, #0x18            ; 020EA61C 18008de2
	mov      r1, r6                   ; 020EA620 0610a0e1
	bl       Sub_020CA4BC             ; 020EA624 a47fffeb
	sub      r1, r6, #2               ; 020EA628 021046e2
	cmp      r0, r1                   ; 020EA62C 010050e1
	beq      .loc_020EA688            ; 020EA630 1400000a
	cmp      r0, #0                   ; 020EA634 000050e3
	beq      .loc_020EA648            ; 020EA638 0200000a
	cmp      r0, #1                   ; 020EA63C 010050e3
	beq      .loc_020EA668            ; 020EA640 0800000a
	b        .loc_020EA688            ; 020EA644 0f0000ea
.loc_020EA648:
	ldr      r1, [r5]                 ; 020EA648 001095e5
	add      r0, r4, #1               ; 020EA64C 010084e2
	lsl      r0, r0, #0x10            ; 020EA650 0008a0e1
	ldr      r1, [r1, #0x1c]          ; 020EA654 1c1091e5
	asr      r7, r0, #0x10            ; 020EA658 4078a0e1
	mov      r8, r7                   ; 020EA65C 0780a0e1
	strh     r6, [r1, #0x8a]          ; 020EA660 ba68c1e1
	b        .loc_020EA688            ; 020EA664 070000ea
.loc_020EA668:
	ldr      r1, [r5]                 ; 020EA668 001095e5
	add      r0, r4, #1               ; 020EA66C 010084e2
	lsl      r0, r0, #0x10            ; 020EA670 0008a0e1
	asr      r7, r0, #0x10            ; 020EA674 4078a0e1
	ldr      r0, [r1, #0x1c]          ; 020EA678 1c0091e5
	mov      r1, #2                   ; 020EA67C 0210a0e3
	mov      r4, r7                   ; 020EA680 0740a0e1
	strh     r1, [r0, #0x8a]          ; 020EA684 ba18c0e1
.loc_020EA688:
	cmp      r7, #0                   ; 020EA688 000057e3
	bne      .loc_020EA6E4            ; 020EA68C 1400001a
	bl       PadGetPressed            ; 020EA690 4a3ffeeb
	tst      r0, #0x200               ; 020EA694 020c10e3
	beq      .loc_020EA6BC            ; 020EA698 0700000a
	ldr      r1, [r5]                 ; 020EA69C 001095e5
	add      r0, r8, #1               ; 020EA6A0 010088e2
	ldr      r1, [r1, #0x1c]          ; 020EA6A4 1c1091e5
	lsl      r0, r0, #0x10            ; 020EA6A8 0008a0e1
	mov      r2, #1                   ; 020EA6AC 0120a0e3
	strh     r2, [r1, #0x8a]          ; 020EA6B0 ba28c1e1
	asr      r8, r0, #0x10            ; 020EA6B4 4088a0e1
	b        .loc_020EA6E4            ; 020EA6B8 090000ea
.loc_020EA6BC:
	bl       PadGetPressed            ; 020EA6BC 3f3ffeeb
	tst      r0, #0x100               ; 020EA6C0 010c10e3
	beq      .loc_020EA6E4            ; 020EA6C4 0600000a
	ldr      r1, [r5]                 ; 020EA6C8 001095e5
	add      r0, r4, #1               ; 020EA6CC 010084e2
	ldr      r1, [r1, #0x1c]          ; 020EA6D0 1c1091e5
	lsl      r0, r0, #0x10            ; 020EA6D4 0008a0e1
	mov      r2, #2                   ; 020EA6D8 0220a0e3
	strh     r2, [r1, #0x8a]          ; 020EA6DC ba28c1e1
	asr      r4, r0, #0x10            ; 020EA6E0 4048a0e1
.loc_020EA6E4:
	cmp      r8, #0                   ; 020EA6E4 000058e3
	beq      .loc_020EA704            ; 020EA6E8 0500000a
	ldr      r0, [r5]                 ; 020EA6EC 000095e5
	ldr      r0, [r0, #0x1c]          ; 020EA6F0 1c0090e5
	ldrsh    r0, [r0, #0x8c]          ; 020EA6F4 fc08d0e1
	cmp      r0, #0                   ; 020EA6F8 000050e3
	bne      .loc_020EA704            ; 020EA6FC 0000001a
	b        .loc_020EA720            ; 020EA700 060000ea
.loc_020EA704:
	cmp      r4, #0                   ; 020EA704 000054e3
	beq      .loc_020EA728            ; 020EA708 0600000a
	ldr      r0, [r5]                 ; 020EA70C 000095e5
	ldr      r0, [r0, #0x1c]          ; 020EA710 1c0090e5
	ldrsh    r0, [r0, #0x8e]          ; 020EA714 fe08d0e1
	cmp      r0, #0                   ; 020EA718 000050e3
	bne      .loc_020EA728            ; 020EA71C 0100001a
.loc_020EA720:
	mov      r0, #8                   ; 020EA720 0800a0e3
	bl       SoundEffectPlay          ; 020EA724 aa86feeb
.loc_020EA728:
	ldr      r0, [r5]                 ; 020EA728 000095e5
	ldr      r0, [r0, #0x1c]          ; 020EA72C 1c0090e5
	strh     r8, [r0, #0x8c]          ; 020EA730 bc88c0e1
	ldr      r0, [r5]                 ; 020EA734 000095e5
	ldr      r0, [r0, #0x1c]          ; 020EA738 1c0090e5
	strh     r4, [r0, #0x8e]          ; 020EA73C be48c0e1
	add      sp, sp, #0x84            ; 020EA740 84d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020EA744 f881bde8
	.word    0x0223B530          ; 020EA748
	.word    0x02144A04          ; 020EA74C


FarmInit::
; Uses multiply instructions
; Contains a loop
; arm at 0x020EA750, 0xC4 bytes
; calls: NewSub_020EB2D0, NewSub_020EABD4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020EA750 f0472de9
	mov      r6, #0                   ; 020EA754 0060a0e3
	mov      r7, r0                   ; 020EA758 0070a0e1
	str      r6, [r7]                 ; 020EA75C 006087e5
	mov      r4, r6                   ; 020EA760 0640a0e1
	mov      sb, r6                   ; 020EA764 0690a0e1
	mov      r8, r6                   ; 020EA768 0680a0e1
	mov      sl, r6                   ; 020EA76C 06a0a0e1
	mov      r5, r6                   ; 020EA770 0650a0e1
	bl       NewSub_020EB2D0          ; 020EA774 d50200eb
	mvn      r0, #0                   ; 020EA778 0000e0e3
.loc_020EA77C:
	mov      r1, #0xd0                ; 020EA77C d010a0e3
	mla      r1, r6, r1, r7           ; 020EA780 967121e0
	mov      r3, r5                   ; 020EA784 0530a0e1
	str      r5, [r1, #4]             ; 020EA788 045081e5
.loc_020EA78C:
	add      r2, r1, r3, lsl #3       ; 020EA78C 832181e0
	str      r4, [r2, #0x1c]          ; 020EA790 1c4082e5
	add      r3, r3, #1               ; 020EA794 013083e2
	str      r4, [r2, #0x20]          ; 020EA798 204082e5
	cmp      r3, #8                   ; 020EA79C 080053e3
	blt      .loc_020EA78C            ; 020EA7A0 f9ffffba
	mov      ip, r4                   ; 020EA7A4 04c0a0e1
	mov      r2, #0xc                 ; 020EA7A8 0c20a0e3
.loc_020EA7AC:
	mla      r3, ip, r2, r1           ; 020EA7AC 9c1223e0
	add      ip, ip, #1               ; 020EA7B0 01c08ce2
	strh     r0, [r3, #0x5e]          ; 020EA7B4 be05c3e1
	cmp      ip, #6                   ; 020EA7B8 06005ce3
	blt      .loc_020EA7AC            ; 020EA7BC faffffba
	mov      r3, sl                   ; 020EA7C0 0a30a0e1
	strb     r0, [r1, #0xa4]          ; 020EA7C4 a400c1e5
.loc_020EA7C8:
	add      r2, r1, r3               ; 020EA7C8 032081e0
	add      r3, r3, #1               ; 020EA7CC 013083e2
	strb     sb, [r2, #0xa6]          ; 020EA7D0 a690c2e5
	cmp      r3, #9                   ; 020EA7D4 090053e3
	blt      .loc_020EA7C8            ; 020EA7D8 faffffba
	mov      r3, sb                   ; 020EA7DC 0930a0e1
	strb     r0, [r1, #0xa5]          ; 020EA7E0 a500c1e5
.loc_020EA7E4:
	add      r2, r1, r3               ; 020EA7E4 032081e0
	add      r3, r3, #1               ; 020EA7E8 013083e2
	strb     r8, [r2, #0xaf]          ; 020EA7EC af80c2e5
	cmp      r3, #9                   ; 020EA7F0 090053e3
	blt      .loc_020EA7E4            ; 020EA7F4 faffffba
	add      r6, r6, #1               ; 020EA7F8 016086e2
	cmp      r6, #4                   ; 020EA7FC 040056e3
	blt      .loc_020EA77C            ; 020EA800 ddffffba
	mov      r0, r7                   ; 020EA804 0700a0e1
	bl       NewSub_020EABD4          ; 020EA808 f10000eb
	mov      r0, #1                   ; 020EA80C 0100a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020EA810 f087bde8


Thunk_020EA814::
; Thunk/veneer: forwards control to another routine
; arm at 0x020EA814, 0x8 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [r0]                 ; 020EA814 000090e5
	bx       lr                       ; 020EA818 1eff2fe1


Sub_020EA81C::
; Uses multiply instructions
; Contains a loop
; arm at 0x020EA81C, 0xDC bytes
; calls: Sub_0201B7F0, Sub_020E9B74
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020EA81C f8402de9
	sub      sp, sp, #0x20            ; 020EA820 20d04de2
	mov      r4, r0                   ; 020EA824 0040a0e1
	ldr      r0, [r4]                 ; 020EA828 000094e5
	cmp      r0, #4                   ; 020EA82C 040050e3
	addge    sp, sp, #0x20            ; 020EA830 20d08da2
	mvnge    r0, #0                   ; 020EA834 0000e0a3
	popge    {r3, r4, r5, r6, r7, pc} ; 020EA838 f880bda8
	mov      r3, #0                   ; 020EA83C 0030a0e3
	mov      r6, r3                   ; 020EA840 0360a0e1
	mov      r0, #0xd0                ; 020EA844 d000a0e3
.loc_020EA848:
	ldr      r2, [r4]                 ; 020EA848 002094e5
	mla      r1, r2, r0, r4           ; 020EA84C 924021e0
	add      r1, r1, r3, lsl #3       ; 020EA850 831181e0
	str      r6, [r1, #0x1c]          ; 020EA854 1c6081e5
	add      r3, r3, #1               ; 020EA858 013083e2
	str      r6, [r1, #0x20]          ; 020EA85C 206081e5
	cmp      r3, #8                   ; 020EA860 080053e3
	blt      .loc_020EA848            ; 020EA864 f7ffffba
	ldr      r1, [r4]                 ; 020EA868 001094e5
	mov      r5, #0xd0                ; 020EA86C d050a0e3
	mla      r0, r1, r5, r4           ; 020EA870 914520e0
	mvn      r3, #0                   ; 020EA874 0030e0e3
	strb     r3, [r0, #0xa4]          ; 020EA878 a430c0e5
	ldr      r1, [r4]                 ; 020EA87C 001094e5
	add      r7, sp, #0               ; 020EA880 00708de2
	mla      r0, r1, r5, r4           ; 020EA884 914520e0
	strb     r3, [r0, #0xa5]          ; 020EA888 a530c0e5
	ldr      r1, [r4]                 ; 020EA88C 001094e5
	; ptr 0x0215AF78
	ldr      r2, [pc, #0x5c]          ; 020EA890 5c209fe5
	mla      r0, r1, r5, r4           ; 020EA894 914520e0
	strh     r3, [r0, #0xb8]          ; 020EA898 b83bc0e1
	ldr      r1, [r4]                 ; 020EA89C 001094e5
	mov      r0, r7                   ; 020EA8A0 0700a0e1
	add      r3, r1, #1               ; 020EA8A4 013081e2
	mov      r1, #0x20                ; 020EA8A8 2010a0e3
	bl       Sub_0201B7F0             ; 020EA8AC cfc3fceb
	ldr      r0, [r4]                 ; 020EA8B0 000094e5
	add      r1, r4, #8               ; 020EA8B4 081084e2
	mla      r2, r0, r5, r1           ; 020EA8B8 901522e0
	mov      r6, #1                   ; 020EA8BC 0160a0e3
	mov      r0, r6                   ; 020EA8C0 0600a0e1
	mov      r1, r7                   ; 020EA8C4 0710a0e1
	mov      r3, #0x12                ; 020EA8C8 1230a0e3
	bl       Sub_020E9B74             ; 020EA8CC a8fcffeb
	ldr      r1, [r4]                 ; 020EA8D0 001094e5
	mla      r0, r1, r5, r4           ; 020EA8D4 914520e0
	str      r6, [r0, #4]             ; 020EA8D8 046080e5
	ldr      r0, [r4]                 ; 020EA8DC 000094e5
	add      r0, r0, #1               ; 020EA8E0 010080e2
	str      r0, [r4]                 ; 020EA8E4 000084e5
	sub      r0, r0, #1               ; 020EA8E8 010040e2
	add      sp, sp, #0x20            ; 020EA8EC 20d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020EA8F0 f880bde8
	.word    0x0215AF78          ; 020EA8F4


Sub_020EA8F8::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020EA8F8, 0x30 bytes
; called from 1 known site(s)
	.arm
	cmp      r1, #0                   ; 020EA8F8 000051e3
	blt      .loc_020EA910            ; 020EA8FC 030000ba
	cmp      r1, #4                   ; 020EA900 040051e3
	ldrle    r2, [r0]                 ; 020EA904 002090d5
	cmple    r1, r2                   ; 020EA908 020051d1
	blt      .loc_020EA918            ; 020EA90C 010000ba
.loc_020EA910:
	mov      r0, #0                   ; 020EA910 0000a0e3
	bx       lr                       ; 020EA914 1eff2fe1
.loc_020EA918:
	add      r2, r0, #8               ; 020EA918 082080e2
	mov      r0, #0xd0                ; 020EA91C d000a0e3
	mla      r0, r1, r0, r2           ; 020EA920 912020e0
	bx       lr                       ; 020EA924 1eff2fe1


FarmSub_020EA928::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020EA928, 0x6C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020EA928 10402de9
	cmp      r1, #0                   ; 020EA92C 000051e3
	blt      .loc_020EA944            ; 020EA930 030000ba
	cmp      r1, #4                   ; 020EA934 040051e3
	ldrle    ip, [r0]                 ; 020EA938 00c090d5
	cmple    r1, ip                   ; 020EA93C 0c0051d1
	blt      .loc_020EA94C            ; 020EA940 010000ba
.loc_020EA944:
	mov      r0, #0                   ; 020EA944 0000a0e3
	pop      {r4, pc}                 ; 020EA948 1080bde8
.loc_020EA94C:
	add      ip, r0, #4               ; 020EA94C 04c080e2
	mov      r0, #0xd0                ; 020EA950 d000a0e3
	mla      lr, r1, r0, ip           ; 020EA954 91c02ee0
	mov      r4, #0                   ; 020EA958 0040a0e3
.loc_020EA95C:
	add      r1, lr, r4, lsl #3       ; 020EA95C 84118ee0
	ldr      r0, [r1, #0x1c]          ; 020EA960 1c0091e5
	ldr      ip, [r1, #0x18]          ; 020EA964 18c091e5
	cmp      r0, #0                   ; 020EA968 000050e3
	cmpeq    ip, #0                   ; 020EA96C 00005c03
	streq    r2, [r1, #0x18]          ; 020EA970 18208105
	streq    r3, [r1, #0x1c]          ; 020EA974 1c308105
	moveq    r0, #1                   ; 020EA978 0100a003
	popeq    {r4, pc}                 ; 020EA97C 1080bd08
	add      r4, r4, #1               ; 020EA980 014084e2
	cmp      r4, #8                   ; 020EA984 080054e3
	blt      .loc_020EA95C            ; 020EA988 f3ffffba
	mov      r0, #0                   ; 020EA98C 0000a0e3
	pop      {r4, pc}                 ; 020EA990 1080bde8


Sub_020EA994::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020EA994, 0xC8 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020EA994 f8432de9
	mov      r5, #0                   ; 020EA998 0050a0e3
	cmp      r1, #0                   ; 020EA99C 000051e3
	ldrlt    r8, [r0]                 ; 020EA9A0 008090b5
	movlt    r1, r5                   ; 020EA9A4 0510a0b1
	blt      .loc_020EA9C4            ; 020EA9A8 050000ba
	ldr      r4, [r0]                 ; 020EA9AC 004090e5
	cmp      r1, r4                   ; 020EA9B0 040051e1
	addlt    r8, r1, #1               ; 020EA9B4 018081b2
	blt      .loc_020EA9C4            ; 020EA9B8 010000ba
	mov      r0, r5                   ; 020EA9BC 0500a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EA9C0 f883bde8
.loc_020EA9C4:
	cmp      r1, r8                   ; 020EA9C4 080051e1
	bge      .loc_020EAA54            ; 020EA9C8 210000aa
	add      r6, r0, #4               ; 020EA9CC 046080e2
	mov      r0, #0xd0                ; 020EA9D0 d000a0e3
.loc_020EA9D4:
	mla      r7, r1, r0, r6           ; 020EA9D4 916027e0
	mov      sb, r5                   ; 020EA9D8 0590a0e1
.loc_020EA9DC:
	add      r4, r7, sb, lsl #3       ; 020EA9DC 894187e0
	ldr      ip, [r4, #0x1c]          ; 020EA9E0 1cc094e5
	ldr      lr, [r4, #0x18]          ; 020EA9E4 18e094e5
	cmp      r3, ip                   ; 020EA9E8 0c0053e1
	cmpeq    r2, lr                   ; 020EA9EC 0e005201
	bne      .loc_020EAA3C            ; 020EA9F0 1100001a
	mov      lr, #0                   ; 020EA9F4 00e0a0e3
	str      lr, [r4, #0x18]          ; 020EA9F8 18e084e5
	add      r5, sb, #1               ; 020EA9FC 015089e2
	str      lr, [r4, #0x1c]          ; 020EAA00 1ce084e5
	cmp      r5, #8                   ; 020EAA04 080055e3
	bge      .loc_020EAA34            ; 020EAA08 090000aa
.loc_020EAA0C:
	add      ip, r7, r5, lsl #3       ; 020EAA0C 85c187e0
	add      r1, ip, #0x18            ; 020EAA10 18108ce2
	add      r0, ip, #0x10            ; 020EAA14 10008ce2
	ldm      r1, {r2, r3}             ; 020EAA18 0c0091e8
	stm      r0, {r2, r3}             ; 020EAA1C 0c0080e8
	str      lr, [ip, #0x18]          ; 020EAA20 18e08ce5
	add      r5, r5, #1               ; 020EAA24 015085e2
	str      lr, [ip, #0x1c]          ; 020EAA28 1ce08ce5
	cmp      r5, #8                   ; 020EAA2C 080055e3
	blt      .loc_020EAA0C            ; 020EAA30 f5ffffba
.loc_020EAA34:
	mov      r0, #1                   ; 020EAA34 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EAA38 f883bde8
.loc_020EAA3C:
	add      sb, sb, #1               ; 020EAA3C 019089e2
	cmp      sb, #8                   ; 020EAA40 080059e3
	blt      .loc_020EA9DC            ; 020EAA44 e4ffffba
	add      r1, r1, #1               ; 020EAA48 011081e2
	cmp      r1, r8                   ; 020EAA4C 080051e1
	blt      .loc_020EA9D4            ; 020EAA50 dfffffba
.loc_020EAA54:
	mov      r0, #0                   ; 020EAA54 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EAA58 f883bde8


Sub_020EAA5C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020EAA5C, 0x80 bytes
; called from 0 known site(s)
	.arm
	cmp      r1, #0                   ; 020EAA5C 000051e3
	blt      .loc_020EAA74            ; 020EAA60 030000ba
	cmp      r1, #4                   ; 020EAA64 040051e3
	ldrle    r3, [r0]                 ; 020EAA68 003090d5
	cmple    r1, r3                   ; 020EAA6C 030051d1
	blt      .loc_020EAA80            ; 020EAA70 020000ba
.loc_020EAA74:
	mov      r0, #0                   ; 020EAA74 0000a0e3
	mov      r1, r0                   ; 020EAA78 0010a0e1
	bx       lr                       ; 020EAA7C 1eff2fe1
.loc_020EAA80:
	add      r3, r0, #4               ; 020EAA80 043080e2
	mov      r0, #0xd0                ; 020EAA84 d000a0e3
	mla      r0, r1, r0, r3           ; 020EAA88 913020e0
	cmp      r2, #8                   ; 020EAA8C 080052e3
	movhs    r0, #0                   ; 020EAA90 0000a023
	movhs    r1, r0                   ; 020EAA94 0010a021
	addlo    r1, r0, r2, lsl #3       ; 020EAA98 82118030
	ldrlo    r0, [r1, #0x18]          ; 020EAA9C 18009135
	ldrlo    r1, [r1, #0x1c]          ; 020EAAA0 1c109135
	bx       lr                       ; 020EAAA4 1eff2fe1
	.word    0xE3510008          ; 020EAAA8
	.word    0x23A00000          ; 020EAAAC
	.word    0x21A01000          ; 020EAAB0
	.word    0x30801181          ; 020EAAB4
	.word    0x35910018          ; 020EAAB8
	.word    0x3591101C          ; 020EAABC
	.word    0xE12FFF1E          ; 020EAAC0
	.word    0xE3510004          ; 020EAAC4
	.word    0x23A00000          ; 020EAAC8
	.word    0x32802004          ; 020EAACC
	.word    0x33A000D0          ; 020EAAD0
	.word    0x30202091          ; 020EAAD4
	.word    0xE12FFF1E          ; 020EAAD8


Sub_020EAADC::
; Uses multiply instructions
; arm at 0x020EAADC, 0x54 bytes
; calls: Sub_020EAB30
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020EAADC 08402de9
	cmp      r1, #0                   ; 020EAAE0 000051e3
	poplt    {r3, pc}                 ; 020EAAE4 0880bdb8
	cmp      r1, #4                   ; 020EAAE8 040051e3
	popge    {r3, pc}                 ; 020EAAEC 0880bda8
	mov      r3, #0xd0                ; 020EAAF0 d030a0e3
	mla      r3, r1, r3, r0           ; 020EAAF4 910323e0
	strb     r2, [r3, #0xa4]          ; 020EAAF8 a420c3e5
	add      r3, r3, r2               ; 020EAAFC 023083e0
	ldrb     r3, [r3, #0xa6]          ; 020EAB00 a630d3e5
	cmp      r3, #0                   ; 020EAB04 000053e3
	popne    {r3, pc}                 ; 020EAB08 0880bd18
	mov      r3, #1                   ; 020EAB0C 0130a0e3
	bl       Sub_020EAB30             ; 020EAB10 060000eb
	pop      {r3, pc}                 ; 020EAB14 0880bde8
	.word    0xE3510004          ; 020EAB18
	.word    0x23E00000          ; 020EAB1C
	.word    0x33A020D0          ; 020EAB20
	.word    0x30200291          ; 020EAB24
	.word    0x31D00AD4          ; 020EAB28
	.word    0xE12FFF1E          ; 020EAB2C


Sub_020EAB30::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020EAB30, 0x14 bytes
; called from 1 known site(s)
	.arm
	mov      ip, #0xd0                ; 020EAB30 d0c0a0e3
	mla      r0, r1, ip, r0           ; 020EAB34 910c20e0
	add      r0, r0, r2               ; 020EAB38 020080e0
	strb     r3, [r0, #0xa6]          ; 020EAB3C a630c0e5
	bx       lr                       ; 020EAB40 1eff2fe1


Sub_020EAB44::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020EAB44, 0x14 bytes
; called from 0 known site(s)
	.arm
	mov      r3, #0xd0                ; 020EAB44 d030a0e3
	mla      r0, r1, r3, r0           ; 020EAB48 910320e0
	add      r0, r0, r2               ; 020EAB4C 020080e0
	ldrsb    r0, [r0, #0xa6]          ; 020EAB50 d60ad0e1
	bx       lr                       ; 020EAB54 1eff2fe1


Sub_020EAB58::
; Uses multiply instructions
; arm at 0x020EAB58, 0x54 bytes
; calls: Sub_020EABAC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020EAB58 08402de9
	cmp      r1, #0                   ; 020EAB5C 000051e3
	poplt    {r3, pc}                 ; 020EAB60 0880bdb8
	cmp      r1, #4                   ; 020EAB64 040051e3
	popge    {r3, pc}                 ; 020EAB68 0880bda8
	mov      r3, #0xd0                ; 020EAB6C d030a0e3
	mla      r3, r1, r3, r0           ; 020EAB70 910323e0
	strb     r2, [r3, #0xa5]          ; 020EAB74 a520c3e5
	add      r3, r3, r2               ; 020EAB78 023083e0
	ldrb     r3, [r3, #0xaf]          ; 020EAB7C af30d3e5
	cmp      r3, #0                   ; 020EAB80 000053e3
	popne    {r3, pc}                 ; 020EAB84 0880bd18
	mov      r3, #1                   ; 020EAB88 0130a0e3
	bl       Sub_020EABAC             ; 020EAB8C 060000eb
	pop      {r3, pc}                 ; 020EAB90 0880bde8
	.word    0xE3510004          ; 020EAB94
	.word    0x23E00000          ; 020EAB98
	.word    0x33A020D0          ; 020EAB9C
	.word    0x30200291          ; 020EABA0
	.word    0x31D00AD5          ; 020EABA4
	.word    0xE12FFF1E          ; 020EABA8


Sub_020EABAC::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020EABAC, 0x14 bytes
; called from 1 known site(s)
	.arm
	mov      ip, #0xd0                ; 020EABAC d0c0a0e3
	mla      r0, r1, ip, r0           ; 020EABB0 910c20e0
	add      r0, r0, r2               ; 020EABB4 020080e0
	strb     r3, [r0, #0xaf]          ; 020EABB8 af30c0e5
	bx       lr                       ; 020EABBC 1eff2fe1


Sub_020EABC0::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020EABC0, 0x14 bytes
; called from 0 known site(s)
	.arm
	mov      r3, #0xd0                ; 020EABC0 d030a0e3
	mla      r0, r1, r3, r0           ; 020EABC4 910320e0
	add      r0, r0, r2               ; 020EABC8 020080e0
	ldrsb    r0, [r0, #0xaf]          ; 020EABCC df0ad0e1
	bx       lr                       ; 020EABD0 1eff2fe1


NewSub_020EABD4::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020EABD4, 0x34 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020EABD4 08402de9
	mov      lr, #0                   ; 020EABD8 00e0a0e3
	mvn      r3, #0                   ; 020EABDC 0030e0e3
	mov      r2, lr                   ; 020EABE0 0e20a0e1
	mov      r1, #0xc                 ; 020EABE4 0c10a0e3
.loc_020EABE8:
	mla      ip, lr, r1, r0           ; 020EABE8 9e012ce0
	strb     r3, [ip, #0x34e]         ; 020EABEC 4e33cce5
	str      r2, [ip, #0x344]         ; 020EABF0 44238ce5
	add      lr, lr, #1               ; 020EABF4 01e08ee2
	str      r2, [ip, #0x348]         ; 020EABF8 48238ce5
	cmp      lr, #8                   ; 020EABFC 08005ee3
	blt      .loc_020EABE8            ; 020EAC00 f8ffffba
	pop      {r3, pc}                 ; 020EAC04 0880bde8


Sub_020EAC08::
; Uses multiply instructions
; arm at 0x020EAC08, 0x4C bytes
; calls: Strlen_020EAC54
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020EAC08 f8402de9
	mov      r7, r0                   ; 020EAC0C 0070a0e1
	mov      r6, r1                   ; 020EAC10 0160a0e1
	mov      r5, r2                   ; 020EAC14 0250a0e1
	mov      r4, r3                   ; 020EAC18 0340a0e1
	bl       Strlen_020EAC54          ; 020EAC1C 0c0000eb
	cmn      r0, #1                   ; 020EAC20 010070e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020EAC24 f880bd08
	mov      r1, #0xc                 ; 020EAC28 0c10a0e3
	mla      ip, r0, r1, r7           ; 020EAC2C 90712ce0
	strb     r4, [ip, #0x34e]         ; 020EAC30 4e43cce5
	add      r2, sp, #0x18            ; 020EAC34 18208de2
	strb     r6, [ip, #0x34f]         ; 020EAC38 4f63cce5
	add      r1, ip, #0x344           ; 020EAC3C d11f8ce2
	ldm      r2, {r2, r3}             ; 020EAC40 0c0092e8
	stm      r1, {r2, r3}             ; 020EAC44 0c0081e8
	add      r1, ip, #0x300           ; 020EAC48 031c8ce2
	strh     r5, [r1, #0x4c]          ; 020EAC4C bc54c1e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020EAC50 f880bde8


Strlen_020EAC54::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020EAC54, 0x50 bytes, class: strlen
; called from 1 known site(s)
	.arm
	mov      ip, #0                   ; 020EAC54 00c0a0e3
	mov      r1, #0xc                 ; 020EAC58 0c10a0e3
	mvn      r3, #0                   ; 020EAC5C 0030e0e3
.loc_020EAC60:
	mla      r2, ip, r1, r0           ; 020EAC60 9c0122e0
	add      r2, r2, #0x300           ; 020EAC64 032c82e2
	ldrsb    r2, [r2, #0x4e]          ; 020EAC68 de24d2e1
	cmp      r2, r3                   ; 020EAC6C 030052e1
	moveq    r0, ip                   ; 020EAC70 0c00a001
	bxeq     lr                       ; 020EAC74 1eff2f01
	add      ip, ip, #1               ; 020EAC78 01c08ce2
	cmp      ip, #8                   ; 020EAC7C 08005ce3
	blt      .loc_020EAC60            ; 020EAC80 f6ffffba
	mvn      r0, #0                   ; 020EAC84 0000e0e3
	bx       lr                       ; 020EAC88 1eff2fe1
	.word    0xE3510008          ; 020EAC8C
	.word    0x23A00000          ; 020EAC90
	.word    0x32802FD1          ; 020EAC94
	.word    0x33A0000C          ; 020EAC98
	.word    0x30202091          ; 020EAC9C
	.word    0xE12FFF1E          ; 020EACA0


Sub_020EACA4::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020EACA4, 0xBC bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020EACA4 f84f2de9
	mov      r6, #0                   ; 020EACA8 0060a0e3
	mov      sb, r0                   ; 020EACAC 0090a0e1
	mov      r8, r1                   ; 020EACB0 0180a0e1
	mov      r7, r2                   ; 020EACB4 0270a0e1
	mov      r4, r6                   ; 020EACB8 0640a0e1
	mvn      lr, #0                   ; 020EACBC 00e0e0e3
	mov      ip, r6                   ; 020EACC0 06c0a0e1
.loc_020EACC4:
	mov      r1, #0xc                 ; 020EACC4 0c10a0e3
	mla      r0, r4, r1, sb           ; 020EACC8 949120e0
	add      r2, r0, #0x300           ; 020EACCC 032c80e2
	ldrsb    r2, [r2, #0x4e]          ; 020EACD0 de24d2e1
	sub      r1, r1, #0xd             ; 020EACD4 0d1041e2
	cmp      r2, r1                   ; 020EACD8 010052e1
	beq      .loc_020EAD4C            ; 020EACDC 1a00000a
	ldr      r1, [r0, #0x348]         ; 020EACE0 481390e5
	ldr      r2, [r0, #0x344]         ; 020EACE4 442390e5
	cmp      r7, r1                   ; 020EACE8 010057e1
	cmpeq    r8, r2                   ; 020EACEC 02005801
	bne      .loc_020EAD4C            ; 020EACF0 1500001a
	mov      r2, #0                   ; 020EACF4 0020a0e3
	strb     lr, [r0, #0x34e]         ; 020EACF8 4ee3c0e5
	add      r5, r4, #1               ; 020EACFC 015084e2
	str      r2, [r0, #0x344]         ; 020EAD00 442380e5
	mov      r1, r2                   ; 020EAD04 0210a0e1
	mov      r6, #1                   ; 020EAD08 0160a0e3
	str      r1, [r0, #0x348]         ; 020EAD0C 481380e5
	cmp      r5, #8                   ; 020EAD10 080055e3
	bge      .loc_020EAD48            ; 020EAD14 0b0000aa
	mov      sl, #0xc                 ; 020EAD18 0ca0a0e3
.loc_020EAD1C:
	mla      r3, r5, sl, sb           ; 020EAD1C 959a23e0
	add      r0, r3, #0x344           ; 020EAD20 d10f83e2
	add      fp, r3, #0x338           ; 020EAD24 cebf83e2
	ldm      r0, {r0, r1, r2}         ; 020EAD28 070090e8
	stm      fp, {r0, r1, r2}         ; 020EAD2C 07008be8
	strb     lr, [r3, #0x34e]         ; 020EAD30 4ee3c3e5
	str      ip, [r3, #0x344]         ; 020EAD34 44c383e5
	add      r5, r5, #1               ; 020EAD38 015085e2
	str      ip, [r3, #0x348]         ; 020EAD3C 48c383e5
	cmp      r5, #8                   ; 020EAD40 080055e3
	blt      .loc_020EAD1C            ; 020EAD44 f4ffffba
.loc_020EAD48:
	sub      r4, r4, #1               ; 020EAD48 014044e2
.loc_020EAD4C:
	add      r4, r4, #1               ; 020EAD4C 014084e2
	cmp      r4, #8                   ; 020EAD50 080054e3
	blt      .loc_020EACC4            ; 020EAD54 daffffba
	mov      r0, r6                   ; 020EAD58 0600a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020EAD5C f88fbde8


Memcpy_020EAD60::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020EAD60, 0x9C bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020EAD60 70402de9
	mov      r3, #0xd0                ; 020EAD64 d030a0e3
	mul      lr, r1, r3               ; 020EAD68 91030ee0
	add      r6, r0, lr               ; 020EAD6C 0e6080e0
	mov      ip, #0                   ; 020EAD70 00c0a0e3
	mov      r1, #0xc                 ; 020EAD74 0c10a0e3
	mvn      r4, #0                   ; 020EAD78 0040e0e3
.loc_020EAD7C:
	mul      r3, ip, r1               ; 020EAD7C 9c0103e0
	add      r5, r6, r3               ; 020EAD80 035086e0
	ldrsh    r5, [r5, #0x5e]          ; 020EAD84 fe55d5e1
	cmp      r5, r4                   ; 020EAD88 040055e1
	bne      .loc_020EADE8            ; 020EAD8C 1500001a
	add      r1, r0, lr               ; 020EAD90 0e1080e0
	lsl      r2, r2, #0x10            ; 020EAD94 0228a0e1
	add      r0, r0, #0x5c            ; 020EAD98 5c0080e2
	add      lr, r0, lr               ; 020EAD9C 0ee080e0
	asr      r2, r2, #0x10            ; 020EADA0 4228a0e1
	add      r5, r1, r3               ; 020EADA4 035081e0
	strh     r2, [r5, #0x5e]          ; 020EADA8 be25c5e1
	mov      r4, #0                   ; 020EADAC 0040a0e3
	str      r4, [r5, #0x60]          ; 020EADB0 604085e5
	str      r4, [r5, #0x64]          ; 020EADB4 644085e5
	ldrsh    r4, [lr, r3]             ; 020EADB8 f3409ee1
	mov      r0, ip                   ; 020EADBC 0c00a0e1
	bic      r4, r4, #0x100           ; 020EADC0 014cc4e3
	strh     r4, [lr, r3]             ; 020EADC4 b3408ee1
	ldrsh    r4, [lr, r3]             ; 020EADC8 f3409ee1
	bic      r4, r4, #0x200           ; 020EADCC 024cc4e3
	strh     r4, [lr, r3]             ; 020EADD0 b3408ee1
	ldrsh    r4, [lr, r3]             ; 020EADD4 f3409ee1
	bic      r4, r4, #0xff            ; 020EADD8 ff40c4e3
	strh     r4, [lr, r3]             ; 020EADDC b3408ee1
	strh     r2, [r1, #0xb8]          ; 020EADE0 b82bc1e1
	pop      {r4, r5, r6, pc}         ; 020EADE4 7080bde8
.loc_020EADE8:
	add      ip, ip, #1               ; 020EADE8 01c08ce2
	cmp      ip, #6                   ; 020EADEC 06005ce3
	blt      .loc_020EAD7C            ; 020EADF0 e1ffffba
	mvn      r0, #0                   ; 020EADF4 0000e0e3
	pop      {r4, r5, r6, pc}         ; 020EADF8 7080bde8


Memcpy_020EADFC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020EADFC, 0x84 bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020EADFC 38402de9
	mov      r3, #0xd0                ; 020EAE00 d030a0e3
	mul      r5, r1, r3               ; 020EAE04 910305e0
	add      r4, r0, r5               ; 020EAE08 054080e0
	mov      lr, #0                   ; 020EAE0C 00e0a0e3
	mov      r3, #0xc                 ; 020EAE10 0c30a0e3
.loc_020EAE14:
	mul      r1, lr, r3               ; 020EAE14 9e0301e0
	add      ip, r4, r1               ; 020EAE18 01c084e0
	ldrsh    ip, [ip, #0x5e]          ; 020EAE1C fec5dce1
	cmp      r2, ip                   ; 020EAE20 0c0052e1
	bne      .loc_020EAE6C            ; 020EAE24 1000001a
	add      r0, r0, #0x5c            ; 020EAE28 5c0080e2
	add      r3, r0, r5               ; 020EAE2C 053080e0
	ldrsh    r2, [r3, r1]             ; 020EAE30 f12093e1
	mov      r0, lr                   ; 020EAE34 0e00a0e1
	bic      r2, r2, #0x100           ; 020EAE38 012cc2e3
	strh     r2, [r3, r1]             ; 020EAE3C b12083e1
	ldrsh    r2, [r3, r1]             ; 020EAE40 f12093e1
	bic      r2, r2, #0x200           ; 020EAE44 022cc2e3
	strh     r2, [r3, r1]             ; 020EAE48 b12083e1
	ldrsh    r2, [r3, r1]             ; 020EAE4C f12093e1
	bic      r2, r2, #0xff            ; 020EAE50 ff20c2e3
	strh     r2, [r3, r1]             ; 020EAE54 b12083e1
	ldrsh    r2, [r3, r1]             ; 020EAE58 f12093e1
	bic      r2, r2, #0x1c00          ; 020EAE5C 072bc2e3
	orr      r2, r2, #0x1c00          ; 020EAE60 072b82e3
	strh     r2, [r3, r1]             ; 020EAE64 b12083e1
	pop      {r3, r4, r5, pc}         ; 020EAE68 3880bde8
.loc_020EAE6C:
	add      lr, lr, #1               ; 020EAE6C 01e08ee2
	cmp      lr, #6                   ; 020EAE70 06005ee3
	blt      .loc_020EAE14            ; 020EAE74 e6ffffba
	mvn      r0, #0                   ; 020EAE78 0000e0e3
	pop      {r3, r4, r5, pc}         ; 020EAE7C 3880bde8


Memcpy_020EAE80::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020EAE80, 0x3C bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020EAE80 08402de9
	mov      r2, #0xd0                ; 020EAE84 d020a0e3
	mla      lr, r1, r2, r0           ; 020EAE88 91022ee0
	mov      r0, #0                   ; 020EAE8C 0000a0e3
	mov      ip, r0                   ; 020EAE90 00c0a0e1
	mov      r1, #0xc                 ; 020EAE94 0c10a0e3
	mvn      r2, #0                   ; 020EAE98 0020e0e3
.loc_020EAE9C:
	mla      r3, ip, r1, lr           ; 020EAE9C 9ce123e0
	ldrsh    r3, [r3, #0x5e]          ; 020EAEA0 fe35d3e1
	add      ip, ip, #1               ; 020EAEA4 01c08ce2
	cmp      r3, r2                   ; 020EAEA8 020053e1
	addne    r0, r0, #1               ; 020EAEAC 01008012
	cmp      ip, #6                   ; 020EAEB0 06005ce3
	blt      .loc_020EAE9C            ; 020EAEB4 f8ffffba
	pop      {r3, pc}                 ; 020EAEB8 0880bde8


Memcpy_020EAEBC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020EAEBC, 0x38 bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020EAEBC 08402de9
	mov      lr, #0                   ; 020EAEC0 00e0a0e3
	mov      ip, lr                   ; 020EAEC4 0ec0a0e1
	mov      r1, #0xc                 ; 020EAEC8 0c10a0e3
	mvn      r2, #0                   ; 020EAECC 0020e0e3
.loc_020EAED0:
	mla      r3, ip, r1, r0           ; 020EAED0 9c0123e0
	ldrsh    r3, [r3, #0x5a]          ; 020EAED4 fa35d3e1
	add      ip, ip, #1               ; 020EAED8 01c08ce2
	cmp      r3, r2                   ; 020EAEDC 020053e1
	addne    lr, lr, #1               ; 020EAEE0 01e08e12
	cmp      ip, #6                   ; 020EAEE4 06005ce3
	blt      .loc_020EAED0            ; 020EAEE8 f8ffffba
	mov      r0, lr                   ; 020EAEEC 0e00a0e1
	pop      {r3, pc}                 ; 020EAEF0 0880bde8


Memcpy_020EAEF4::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020EAEF4, 0x5C bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020EAEF4 f0412de9
	ldr      r8, [r0]                 ; 020EAEF8 008090e5
	mov      r6, #0                   ; 020EAEFC 0060a0e3
	mov      r5, r6                   ; 020EAF00 0650a0e1
	cmp      r8, #0                   ; 020EAF04 000058e3
	ble      .loc_020EAF48            ; 020EAF08 0e0000da
	mov      lr, r6                   ; 020EAF0C 06e0a0e1
	mov      r2, #0xc                 ; 020EAF10 0c20a0e3
	mov      r3, #0xd0                ; 020EAF14 d030a0e3
.loc_020EAF18:
	mla      r7, r5, r3, r0           ; 020EAF18 950327e0
	mov      r4, lr                   ; 020EAF1C 0e40a0e1
.loc_020EAF20:
	mla      ip, r4, r2, r7           ; 020EAF20 94722ce0
	ldrsh    ip, [ip, #0x5e]          ; 020EAF24 fec5dce1
	add      r4, r4, #1               ; 020EAF28 014084e2
	cmp      r1, ip                   ; 020EAF2C 0c0051e1
	addeq    r6, r6, #1               ; 020EAF30 01608602
	cmp      r4, #6                   ; 020EAF34 060054e3
	blt      .loc_020EAF20            ; 020EAF38 f8ffffba
	add      r5, r5, #1               ; 020EAF3C 015085e2
	cmp      r5, r8                   ; 020EAF40 080055e1
	blt      .loc_020EAF18            ; 020EAF44 f3ffffba
.loc_020EAF48:
	mov      r0, r6                   ; 020EAF48 0600a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020EAF4C f081bde8


Sub_020EAF50::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020EAF50, 0x10 bytes
; called from 0 known site(s)
	.arm
	mov      r2, #0xc                 ; 020EAF50 0c20a0e3
	mla      r0, r1, r2, r0           ; 020EAF54 910220e0
	ldrsh    r0, [r0, #0x5a]          ; 020EAF58 fa05d0e1
	bx       lr                       ; 020EAF5C 1eff2fe1


Strlen_020EAF60::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020EAF60, 0x34 bytes, class: strlen
; called from 1 known site(s)
	.arm
	mov      r3, #0xd0                ; 020EAF60 d030a0e3
	mla      ip, r1, r3, r0           ; 020EAF64 91032ce0
	mov      r0, #0                   ; 020EAF68 0000a0e3
	mov      r1, #0xc                 ; 020EAF6C 0c10a0e3
.loc_020EAF70:
	mla      r3, r0, r1, ip           ; 020EAF70 90c123e0
	ldrsh    r3, [r3, #0x5e]          ; 020EAF74 fe35d3e1
	cmp      r2, r3                   ; 020EAF78 030052e1
	bxeq     lr                       ; 020EAF7C 1eff2f01
	add      r0, r0, #1               ; 020EAF80 010080e2
	cmp      r0, #6                   ; 020EAF84 060050e3
	blt      .loc_020EAF70            ; 020EAF88 f8ffffba
	mvn      r0, #0                   ; 020EAF8C 0000e0e3
	bx       lr                       ; 020EAF90 1eff2fe1


Sub_020EAF94::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020EAF94, 0x18 bytes
; called from 0 known site(s)
	.arm
	mov      r3, #0xd0                ; 020EAF94 d030a0e3
	mla      r3, r1, r3, r0           ; 020EAF98 910323e0
	mov      r0, #0xc                 ; 020EAF9C 0c00a0e3
	mla      r0, r2, r0, r3           ; 020EAFA0 923020e0
	ldrsh    r0, [r0, #0x5e]          ; 020EAFA4 fe05d0e1
	bx       lr                       ; 020EAFA8 1eff2fe1


Sub_020EAFAC::
; Uses multiply instructions
; Contains a loop
; arm at 0x020EAFAC, 0xA0 bytes
; calls: Strlen_020EAF60
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020EAFAC f8402de9
	mov      r5, r0                   ; 020EAFB0 0050a0e1
	mov      r7, r1                   ; 020EAFB4 0170a0e1
	mov      r4, r2                   ; 020EAFB8 0240a0e1
	bl       Strlen_020EAF60          ; 020EAFBC e7ffffeb
	mvn      r3, #0                   ; 020EAFC0 0030e0e3
	cmp      r0, r3                   ; 020EAFC4 030050e1
	beq      .loc_020EB044            ; 020EAFC8 1d00000a
	mov      r1, #0xd0                ; 020EAFCC d010a0e3
	mul      r6, r7, r1               ; 020EAFD0 970106e0
	add      r2, r5, r6               ; 020EAFD4 062085e0
	mov      r1, #0xc                 ; 020EAFD8 0c10a0e3
	mla      r1, r0, r1, r2           ; 020EAFDC 902121e0
	strh     r3, [r1, #0x5e]          ; 020EAFE0 be35c1e1
	mov      r2, #0                   ; 020EAFE4 0020a0e3
	str      r2, [r1, #0x60]          ; 020EAFE8 602081e5
	str      r2, [r1, #0x64]          ; 020EAFEC 642081e5
	add      r2, r5, #0xb8            ; 020EAFF0 b82085e2
	ldrsh    r1, [r2, r6]             ; 020EAFF4 f61092e1
	add      lr, r0, #1               ; 020EAFF8 01e080e2
	cmp      r4, r1                   ; 020EAFFC 010054e1
	strheq   r3, [r2, r6]             ; 020EB000 b6308201
	cmp      lr, #6                   ; 020EB004 06005ee3
	bge      .loc_020EB03C            ; 020EB008 0b0000aa
	add      r6, r5, r6               ; 020EB00C 066085e0
	mvn      r4, #0                   ; 020EB010 0040e0e3
	mov      r3, #0xc                 ; 020EB014 0c30a0e3
.loc_020EB018:
	mla      ip, lr, r3, r6           ; 020EB018 9e632ce0
	add      r0, ip, #0x5c            ; 020EB01C 5c008ce2
	add      r5, ip, #0x50            ; 020EB020 50508ce2
	ldm      r0, {r0, r1, r2}         ; 020EB024 070090e8
	stm      r5, {r0, r1, r2}         ; 020EB028 070085e8
	add      lr, lr, #1               ; 020EB02C 01e08ee2
	strh     r4, [ip, #0x5e]          ; 020EB030 be45cce1
	cmp      lr, #6                   ; 020EB034 06005ee3
	blt      .loc_020EB018            ; 020EB038 f6ffffba
.loc_020EB03C:
	mov      r0, #1                   ; 020EB03C 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020EB040 f880bde8
.loc_020EB044:
	mov      r0, #0                   ; 020EB044 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020EB048 f880bde8


Memcpy_020EB04C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020EB04C, 0x8C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020EB04C 70402de9
	mov      r3, #0xd0                ; 020EB050 d030a0e3
	mul      r3, r1, r3               ; 020EB054 910303e0
	add      r4, r0, #0x5c            ; 020EB058 5c4080e2
	mov      r1, #0xc                 ; 020EB05C 0c10a0e3
	add      r4, r4, r3               ; 020EB060 034084e0
	mla      r5, r2, r1, r4           ; 020EB064 924125e0
	ldrsh    lr, [r5, #2]             ; 020EB068 f2e0d5e1
	sub      ip, r1, #0xd             ; 020EB06C 0dc041e2
	cmp      lr, ip                   ; 020EB070 0c005ee1
	moveq    r0, #0                   ; 020EB074 0000a003
	popeq    {r4, r5, r6, pc}         ; 020EB078 7080bd08
	add      ip, r0, #0xb8            ; 020EB07C b8c080e2
	ldrsh    r4, [ip, r3]             ; 020EB080 f3409ce1
	add      r6, r2, #1               ; 020EB084 016082e2
	cmp      lr, r4                   ; 020EB088 04005ee1
	subeq    r1, r1, #0xd             ; 020EB08C 0d104102
	strheq   r1, [ip, r3]             ; 020EB090 b3108c01
	mvn      r4, #0                   ; 020EB094 0040e0e3
	strh     r4, [r5, #2]             ; 020EB098 b240c5e1
	cmp      r6, #6                   ; 020EB09C 060056e3
	bge      .loc_020EB0D0            ; 020EB0A0 0a0000aa
	add      r5, r0, r3               ; 020EB0A4 035080e0
	mov      r3, #0xc                 ; 020EB0A8 0c30a0e3
.loc_020EB0AC:
	mla      lr, r6, r3, r5           ; 020EB0AC 96532ee0
	add      r0, lr, #0x5c            ; 020EB0B0 5c008ee2
	add      ip, lr, #0x50            ; 020EB0B4 50c08ee2
	ldm      r0, {r0, r1, r2}         ; 020EB0B8 070090e8
	stm      ip, {r0, r1, r2}         ; 020EB0BC 07008ce8
	add      r6, r6, #1               ; 020EB0C0 016086e2
	strh     r4, [lr, #0x5e]          ; 020EB0C4 be45cee1
	cmp      r6, #6                   ; 020EB0C8 060056e3
	blt      .loc_020EB0AC            ; 020EB0CC f6ffffba
.loc_020EB0D0:
	mov      r0, #1                   ; 020EB0D0 0100a0e3
	pop      {r4, r5, r6, pc}         ; 020EB0D4 7080bde8


Memcpy_020EB0D8::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020EB0D8, 0x3C bytes, class: memcpy
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 020EB0D8 08402de9
	mov      lr, #0                   ; 020EB0DC 00e0a0e3
	mov      r2, #0xc                 ; 020EB0E0 0c20a0e3
.loc_020EB0E4:
	mul      ip, lr, r2               ; 020EB0E4 9e020ce0
	add      r3, r0, ip               ; 020EB0E8 0c3080e0
	ldrsh    r3, [r3, #0x5a]          ; 020EB0EC fa35d3e1
	cmp      r1, r3                   ; 020EB0F0 030051e1
	addeq    r0, r0, #0x58            ; 020EB0F4 58008002
	addeq    r0, r0, ip               ; 020EB0F8 0c008000
	popeq    {r3, pc}                 ; 020EB0FC 0880bd08
	add      lr, lr, #1               ; 020EB100 01e08ee2
	cmp      lr, #6                   ; 020EB104 06005ee3
	blt      .loc_020EB0E4            ; 020EB108 f5ffffba
	mov      r0, #0                   ; 020EB10C 0000a0e3
	pop      {r3, pc}                 ; 020EB110 0880bde8


Memcpy_020EB114::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020EB114, 0x4C bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020EB114 38402de9
	mov      r3, #0xd0                ; 020EB118 d030a0e3
	mul      r5, r1, r3               ; 020EB11C 910305e0
	add      r4, r0, r5               ; 020EB120 054080e0
	mov      lr, #0                   ; 020EB124 00e0a0e3
	mov      r1, #0xc                 ; 020EB128 0c10a0e3
.loc_020EB12C:
	mul      ip, lr, r1               ; 020EB12C 9e010ce0
	add      r3, r4, ip               ; 020EB130 0c3084e0
	ldrsh    r3, [r3, #0x5e]          ; 020EB134 fe35d3e1
	cmp      r2, r3                   ; 020EB138 030052e1
	addeq    r0, r0, #0x5c            ; 020EB13C 5c008002
	addeq    r0, r0, r5               ; 020EB140 05008000
	addeq    r0, r0, ip               ; 020EB144 0c008000
	popeq    {r3, r4, r5, pc}         ; 020EB148 3880bd08
	add      lr, lr, #1               ; 020EB14C 01e08ee2
	cmp      lr, #6                   ; 020EB150 06005ee3
	blt      .loc_020EB12C            ; 020EB154 f4ffffba
	mov      r0, #0                   ; 020EB158 0000a0e3
	pop      {r3, r4, r5, pc}         ; 020EB15C 3880bde8


Sub_020EB160::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020EB160, 0x18 bytes
; called from 1 known site(s)
	.arm
	add      r3, r0, #0x5c            ; 020EB160 5c3080e2
	mov      r0, #0xd0                ; 020EB164 d000a0e3
	mla      r3, r1, r0, r3           ; 020EB168 913023e0
	mov      r0, #0xc                 ; 020EB16C 0c00a0e3
	mla      r0, r2, r0, r3           ; 020EB170 923020e0
	bx       lr                       ; 020EB174 1eff2fe1


Memcpy_020EB178::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020EB178, 0x48 bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020EB178 70402de9
	mov      r6, #0                   ; 020EB17C 0060a0e3
	add      r5, r0, #0x58            ; 020EB180 585080e2
	mov      r3, #0xc                 ; 020EB184 0c30a0e3
	mvn      ip, #0                   ; 020EB188 00c0e0e3
.loc_020EB18C:
	mla      r0, r6, r3, r5           ; 020EB18C 965320e0
	ldrsh    r4, [r0, #2]             ; 020EB190 f240d0e1
	cmp      r4, ip                   ; 020EB194 0c0054e1
	beq      .loc_020EB1AC            ; 020EB198 0300000a
	ldmib    r0, {r4, lr}             ; 020EB19C 104090e9
	cmp      lr, r2                   ; 020EB1A0 02005ee1
	cmpeq    r4, r1                   ; 020EB1A4 01005401
	popeq    {r4, r5, r6, pc}         ; 020EB1A8 7080bd08
.loc_020EB1AC:
	add      r6, r6, #1               ; 020EB1AC 016086e2
	cmp      r6, #6                   ; 020EB1B0 060056e3
	blt      .loc_020EB18C            ; 020EB1B4 f4ffffba
	mov      r0, #0                   ; 020EB1B8 0000a0e3
	pop      {r4, r5, r6, pc}         ; 020EB1BC 7080bde8


Sub_020EB1C0::
; General logic (not yet identified)
; arm at 0x020EB1C0, 0x64 bytes
; calls: Memcpy_020EB0D8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020EB1C0 38402de9
	mov      r4, r2                   ; 020EB1C4 0240a0e1
	mov      r5, r3                   ; 020EB1C8 0350a0e1
	bl       Memcpy_020EB0D8          ; 020EB1CC c1ffffeb
	cmp      r0, #0                   ; 020EB1D0 000050e3
	beq      .loc_020EB21C            ; 020EB1D4 1000000a
	ldr      r1, [r0, #8]             ; 020EB1D8 081090e5
	ldr      r2, [r0, #4]             ; 020EB1DC 042090e5
	cmp      r1, #0                   ; 020EB1E0 000051e3
	cmpeq    r2, #0                   ; 020EB1E4 00005203
	bne      .loc_020EB214            ; 020EB1E8 0900001a
	ldrsh    r1, [r0]                 ; 020EB1EC f010d0e1
	bic      r1, r1, #0xff            ; 020EB1F0 ff10c1e3
	strh     r1, [r0]                 ; 020EB1F4 b010c0e1
	ldrsh    r1, [r0]                 ; 020EB1F8 f010d0e1
	bic      r1, r1, #0x100           ; 020EB1FC 011cc1e3
	strh     r1, [r0]                 ; 020EB200 b010c0e1
	ldrsh    r1, [r0]                 ; 020EB204 f010d0e1
	bic      r1, r1, #0x200           ; 020EB208 021cc1e3
	strh     r1, [r0]                 ; 020EB20C b010c0e1
	stmib    r0, {r4, r5}             ; 020EB210 300080e9
.loc_020EB214:
	mov      r0, #1                   ; 020EB214 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020EB218 3880bde8
.loc_020EB21C:
	mov      r0, #0                   ; 020EB21C 0000a0e3
	pop      {r3, r4, r5, pc}         ; 020EB220 3880bde8


Sub_020EB224::
; General logic (not yet identified)
; arm at 0x020EB224, 0x64 bytes
; calls: Memcpy_020EB0D8
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020EB224 08402de9
	bl       Memcpy_020EB0D8          ; 020EB228 aaffffeb
	cmp      r0, #0                   ; 020EB22C 000050e3
	beq      .loc_020EB280            ; 020EB230 1200000a
	ldr      r1, [r0, #8]             ; 020EB234 081090e5
	ldr      r2, [r0, #4]             ; 020EB238 042090e5
	cmp      r1, #0                   ; 020EB23C 000051e3
	cmpeq    r2, #0                   ; 020EB240 00005203
	mov      r2, #0                   ; 020EB244 0020a0e3
	beq      .loc_020EB278            ; 020EB248 0a00000a
	ldrsh    r1, [r0]                 ; 020EB24C f010d0e1
	bic      r1, r1, #0xff            ; 020EB250 ff10c1e3
	strh     r1, [r0]                 ; 020EB254 b010c0e1
	ldrsh    r1, [r0]                 ; 020EB258 f010d0e1
	bic      r1, r1, #0x100           ; 020EB25C 011cc1e3
	strh     r1, [r0]                 ; 020EB260 b010c0e1
	ldrsh    r1, [r0]                 ; 020EB264 f010d0e1
	bic      r1, r1, #0x200           ; 020EB268 021cc1e3
	strh     r1, [r0]                 ; 020EB26C b010c0e1
	str      r2, [r0, #4]             ; 020EB270 042080e5
	str      r2, [r0, #8]             ; 020EB274 082080e5
.loc_020EB278:
	mov      r0, #1                   ; 020EB278 0100a0e3
	pop      {r3, pc}                 ; 020EB27C 0880bde8
.loc_020EB280:
	mov      r0, #0                   ; 020EB280 0000a0e3
	pop      {r3, pc}                 ; 020EB284 0880bde8


Sub_020EB288::
; General logic (not yet identified)
; arm at 0x020EB288, 0x24 bytes
; calls: Memcpy_020EB0D8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020EB288 08402de9
	bl       Memcpy_020EB0D8          ; 020EB28C 91ffffeb
	cmp      r0, #0                   ; 020EB290 000050e3
	ldrne    r2, [r0, #4]             ; 020EB294 04209015
	ldrne    r1, [r0, #8]             ; 020EB298 08109015
	moveq    r2, #0                   ; 020EB29C 0020a003
	moveq    r1, r2                   ; 020EB2A0 0210a001
	mov      r0, r2                   ; 020EB2A4 0200a0e1
	pop      {r3, pc}                 ; 020EB2A8 0880bde8


Sub_020EB2AC::
; General logic (not yet identified)
; arm at 0x020EB2AC, 0x24 bytes
; calls: Memcpy_020EB114
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020EB2AC 08402de9
	bl       Memcpy_020EB114          ; 020EB2B0 97ffffeb
	cmp      r0, #0                   ; 020EB2B4 000050e3
	ldrne    r2, [r0, #4]             ; 020EB2B8 04209015
	ldrne    r1, [r0, #8]             ; 020EB2BC 08109015
	moveq    r2, #0                   ; 020EB2C0 0020a003
	moveq    r1, r2                   ; 020EB2C4 0210a001
	mov      r0, r2                   ; 020EB2C8 0200a0e1
	pop      {r3, pc}                 ; 020EB2CC 0880bde8


NewSub_020EB2D0::
; Leaf function (calls nothing)
; arm at 0x020EB2D0, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0xc]           ; 020EB2D0 0c209fe5
	mov      r1, #8                   ; 020EB2D4 0810a0e3
	str      r2, [r0, #0x3a4]         ; 020EB2D8 a42380e5
	str      r1, [r0, #0x3a8]         ; 020EB2DC a81380e5
	bx       lr                       ; 020EB2E0 1eff2fe1
	.word    0x00001194          ; 020EB2E4


Sub_020EB2E8::
; Leaf function (calls nothing)
; arm at 0x020EB2E8, 0x6C bytes
; called from 0 known site(s)
	.arm
	ldr      r1, [r0, #0x3a4]         ; 020EB2E8 a41390e5
	cmp      r1, #0                   ; 020EB2EC 000051e3
	subne    r1, r1, #1               ; 020EB2F0 01104112
	strne    r1, [r0, #0x3a4]         ; 020EB2F4 a4138015
	bne      .loc_020EB324            ; 020EB2F8 0900001a
	ldr      r1, [r0, #0x3a8]         ; 020EB2FC a81390e5
	cmp      r1, #0                   ; 020EB300 000051e3
	beq      .loc_020EB324            ; 020EB304 0600000a
	sub      r1, r1, #1               ; 020EB308 011041e2
	str      r1, [r0, #0x3a8]         ; 020EB30C a81380e5
	cmp      r1, #0                   ; 020EB310 000051e3
	ldrgt    r1, [pc, #0x10]          ; 020EB314 10109fc5
	strgt    r1, [r0, #0x3a4]         ; 020EB318 a41380c5
	mov      r0, #1                   ; 020EB31C 0100a0e3
	bx       lr                       ; 020EB320 1eff2fe1
.loc_020EB324:
	mov      r0, #0                   ; 020EB324 0000a0e3
	bx       lr                       ; 020EB328 1eff2fe1
	.word    0x00001194          ; 020EB32C
	.word    0xE59013A8          ; 020EB330
	.word    0xE3510000          ; 020EB334
	.word    0x059003A4          ; 020EB338
	.word    0x03500000          ; 020EB33C
	.word    0x03A00001          ; 020EB340
	.word    0x13A00000          ; 020EB344
	.word    0xE12FFF1E          ; 020EB348
	.word    0xE59003A8          ; 020EB34C
	.word    0xE12FFF1E          ; 020EB350


EggGalleryInit::
; Small leaf loop that only stores memory (memset/fill-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020EB354, 0x38 bytes, class: memset
; called from 1 known site(s)
	.arm
	mov      ip, #0                   ; 020EB354 00c0a0e3
	mov      r2, ip                   ; 020EB358 0c20a0e1
	mvn      r1, #0                   ; 020EB35C 0010e0e3
.loc_020EB360:
	strb     r2, [r0, ip, lsl #3]     ; 020EB360 8c21c0e7
	add      r3, r0, ip, lsl #3       ; 020EB364 8c3180e0
	strb     r2, [r3, #1]             ; 020EB368 0120c3e5
	strh     r1, [r3, #2]             ; 020EB36C b210c3e1
	strh     r1, [r3, #4]             ; 020EB370 b410c3e1
	add      ip, ip, #1               ; 020EB374 01c08ce2
	strh     r2, [r3, #6]             ; 020EB378 b620c3e1
	cmp      ip, #0x36                ; 020EB37C 36005ce3
	blt      .loc_020EB360            ; 020EB380 f6ffffba
	mov      r0, #1                   ; 020EB384 0100a0e3
	bx       lr                       ; 020EB388 1eff2fe1


EggGalleryGet::
; General logic (not yet identified)
; arm at 0x020EB38C, 0x20 bytes
; calls: Thunk_020EB3AC
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020EB38C 10402de9
	mov      r4, r0                   ; 020EB390 0040a0e1
	mov      r0, r1                   ; 020EB394 0100a0e1
	bl       Thunk_020EB3AC           ; 020EB398 030000eb
	cmp      r0, #0                   ; 020EB39C 000050e3
	movlt    r0, #0                   ; 020EB3A0 0000a0b3
	addge    r0, r4, r0, lsl #3       ; 020EB3A4 800184a0
	pop      {r4, pc}                 ; 020EB3A8 1080bde8


Thunk_020EB3AC::
; Thunk/veneer: forwards control to another routine
; arm at 0x020EB3AC, 0xC bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0x36                ; 020EB3AC 360050e3
	mvnhs    r0, #0                   ; 020EB3B0 0000e023
	bx       lr                       ; 020EB3B4 1eff2fe1


DigibankInit::
; Small leaf loop that only stores memory (memset/fill-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020EB3B8, 0x28 bytes, class: memset
; called from 1 known site(s)
	.arm
	mov      r3, #0                   ; 020EB3B8 0030a0e3
	mov      r2, r3                   ; 020EB3BC 0320a0e1
.loc_020EB3C0:
	add      r1, r0, r3, lsl #3       ; 020EB3C0 831180e0
	str      r2, [r1]                 ; 020EB3C4 002081e5
	add      r3, r3, #1               ; 020EB3C8 013083e2
	str      r2, [r1, #4]             ; 020EB3CC 042081e5
	cmp      r3, #8                   ; 020EB3D0 080053e3
	blt      .loc_020EB3C0            ; 020EB3D4 f9ffffba
	mov      r0, #1                   ; 020EB3D8 0100a0e3
	bx       lr                       ; 020EB3DC 1eff2fe1


DigibankAdd::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020EB3E0, 0x3C bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020EB3E0 10402de9
	mov      r4, #0                   ; 020EB3E4 0040a0e3
.loc_020EB3E8:
	add      r3, r0, r4, lsl #3       ; 020EB3E8 843180e0
	ldr      ip, [r3, #4]             ; 020EB3EC 04c093e5
	ldr      lr, [r3]                 ; 020EB3F0 00e093e5
	cmp      ip, #0                   ; 020EB3F4 00005ce3
	cmpeq    lr, #0                   ; 020EB3F8 00005e03
	stmeq    r3, {r1, r2}             ; 020EB3FC 06008308
	moveq    r0, #1                   ; 020EB400 0100a003
	popeq    {r4, pc}                 ; 020EB404 1080bd08
	add      r4, r4, #1               ; 020EB408 014084e2
	cmp      r4, #8                   ; 020EB40C 080054e3
	blt      .loc_020EB3E8            ; 020EB410 f4ffffba
	mov      r0, #0                   ; 020EB414 0000a0e3
	pop      {r4, pc}                 ; 020EB418 1080bde8


DigibankRemove::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020EB41C, 0x5C bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020EB41C 10402de9
	mov      r4, #0                   ; 020EB420 0040a0e3
.loc_020EB424:
	add      r3, r0, r4, lsl #3       ; 020EB424 843180e0
	ldr      ip, [r3, #4]             ; 020EB428 04c093e5
	ldr      lr, [r3]                 ; 020EB42C 00e093e5
	cmp      r2, ip                   ; 020EB430 0c0052e1
	cmpeq    r1, lr                   ; 020EB434 0e005101
	moveq    r0, #0                   ; 020EB438 0000a003
	streq    r0, [r3]                 ; 020EB43C 00008305
	streq    r0, [r3, #4]             ; 020EB440 04008305
	moveq    r0, #1                   ; 020EB444 0100a003
	popeq    {r4, pc}                 ; 020EB448 1080bd08
	add      r4, r4, #1               ; 020EB44C 014084e2
	cmp      r4, #8                   ; 020EB450 080054e3
	blt      .loc_020EB424            ; 020EB454 f2ffffba
	mov      r0, #0                   ; 020EB458 0000a0e3
	pop      {r4, pc}                 ; 020EB45C 1080bde8
	.word    0xE3510008          ; 020EB460
	.word    0x23A00000          ; 020EB464
	.word    0x21A01000          ; 020EB468
	.word    0x30801181          ; 020EB46C
	.word    0x38910003          ; 020EB470
	.word    0xE12FFF1E          ; 020EB474


Sub_020EB478::
; General logic (not yet identified)
; arm at 0x020EB478, 0x24 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020EB478 08402de9
	ldr      r0, [pc, #0x14]          ; 020EB47C 14009fe5
	ldr      r0, [r0]                 ; 020EB480 000090e5
	cmp      r0, #0                   ; 020EB484 000050e3
	moveq    r0, #0                   ; 020EB488 0000a003
	popeq    {r3, pc}                 ; 020EB48C 0880bd08
	bl       TaskFindById             ; 020EB490 3137feeb
	pop      {r3, pc}                 ; 020EB494 0880bde8
	.word    0x0223B534          ; 020EB498


CacheMpu_020EB49C::
; General logic (not yet identified)
; arm at 0x020EB49C, 0x58 bytes, class: cache_mpu
; calls: CacheMpu_02079040, Sub_020EB740
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020EB49C 70402de9
	ldr      r4, [pc, #0x40]          ; 020EB4A0 40409fe5
	mov      r6, r0                   ; 020EB4A4 0060a0e1
	ldr      r0, [r4]                 ; 020EB4A8 000094e5
	mov      r5, r1                   ; 020EB4AC 0150a0e1
	cmp      r0, #0                   ; 020EB4B0 000050e3
	movne    r0, #0                   ; 020EB4B4 0000a013
	popne    {r4, r5, r6, pc}         ; 020EB4B8 7080bd18
	; func pointer
	ldr      r0, [pc, #0x28]          ; 020EB4BC 28009fe5
	; func pointer
	ldr      r1, [pc, #0x28]          ; 020EB4C0 28109fe5
	mov      r2, #0x200               ; 020EB4C4 022ca0e3
	bl       CacheMpu_02079040        ; 020EB4C8 dc36feeb
	ldr      r3, [r0, #0x14]          ; 020EB4CC 143090e5
	mov      r1, r6                   ; 020EB4D0 0610a0e1
	mov      r2, r5                   ; 020EB4D4 0520a0e1
	str      r3, [r4]                 ; 020EB4D8 003084e5
	bl       Sub_020EB740             ; 020EB4DC 970000eb
	mov      r0, #1                   ; 020EB4E0 0100a0e3
	pop      {r4, r5, r6, pc}         ; 020EB4E4 7080bde8
	.word    0x0223B534          ; 020EB4E8
	; func pointer -> Format_020EB548
	.word    0x020EB548          ; 020EB4EC
	; func pointer -> Sub_020EB72C
	.word    0x020EB72C          ; 020EB4F0


Sub_020EB4F4::
; General logic (not yet identified)
; arm at 0x020EB4F4, 0x18 bytes
; calls: Sub_020EB478
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020EB4F4 08402de9
	bl       Sub_020EB478             ; 020EB4F8 deffffeb
	cmp      r0, #0                   ; 020EB4FC 000050e3
	ldrne    r0, [r0, #0x20]          ; 020EB500 20009015
	mvneq    r0, #0                   ; 020EB504 0000e003
	pop      {r3, pc}                 ; 020EB508 0880bde8


Sub_020EB50C::
; General logic (not yet identified)
; arm at 0x020EB50C, 0x20 bytes
; calls: Sub_020EB478
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020EB50C 08402de9
	bl       Sub_020EB478             ; 020EB510 d8ffffeb
	cmp      r0, #0                   ; 020EB514 000050e3
	moveq    r0, #0                   ; 020EB518 0000a003
	movne    r1, #1                   ; 020EB51C 0110a013
	strne    r1, [r0, #0x1c]          ; 020EB520 1c108015
	movne    r0, r1                   ; 020EB524 0100a011
	pop      {r3, pc}                 ; 020EB528 0880bde8


Sub_020EB52C::
; Leaf function (calls nothing)
; arm at 0x020EB52C, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020EB52C 10009fe5
	ldr      r0, [r0]                 ; 020EB530 000090e5
	cmp      r0, #0                   ; 020EB534 000050e3
	moveq    r0, #1                   ; 020EB538 0100a003
	movne    r0, #0                   ; 020EB53C 0000a013
	bx       lr                       ; 020EB540 1eff2fe1
	.word    0x0223B534          ; 020EB544


Format_020EB548::
; References strings: "DigiConvertNameStep=%d"
; Contains a loop
; arm at 0x020EB548, 0x1E4 bytes, class: format
; calls: TaskGetCurrent, Thunk_0207B40C, MsgGetStringBank7, Sub_020E9B74, MiCpuFill8, Sub_020B6F9C, Sub_020B6F64, Sub_020B7084 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020EB548 f8402de9
	sub      sp, sp, #0xd0            ; 020EB54C d0d04de2
	bl       TaskGetCurrent           ; 020EB550 fa36feeb
	mov      r6, r0                   ; 020EB554 0060a0e1
	mov      r5, #0                   ; 020EB558 0050a0e3
	ldr      r3, [r6, #0x24]          ; 020EB55C 243096e5
	; string "DigiConvertNameStep=%d"
	ldr      r2, [pc, #0x1bc]         ; 020EB560 bc219fe5
	mov      r0, r5                   ; 020EB564 0500a0e1
	mov      r1, #4                   ; 020EB568 0410a0e3
	bl       Thunk_0207B40C           ; 020EB56C a63ffeeb
	ldr      r1, [r6, #0x24]          ; 020EB570 241096e5
	cmp      r1, #0xa                 ; 020EB574 0a0051e3
	bgt      .loc_020EB590            ; 020EB578 040000ca
	bge      .loc_020EB674            ; 020EB57C 3c0000aa
	cmp      r1, #0                   ; 020EB580 000051e3
	beq      .loc_020EB5B8            ; 020EB584 0b00000a
	add      sp, sp, #0xd0            ; 020EB588 d0d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020EB58C f880bde8
.loc_020EB590:
	cmp      r1, #0x3e8               ; 020EB590 fa0f51e3
	bgt      .loc_020EB5A4            ; 020EB594 020000ca
	beq      .loc_020EB6C4            ; 020EB598 4900000a
	add      sp, sp, #0xd0            ; 020EB59C d0d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020EB5A0 f880bde8
.loc_020EB5A4:
	ldr      r0, [pc, #0x17c]         ; 020EB5A4 7c019fe5
	cmp      r1, r0                   ; 020EB5A8 000051e1
	beq      .loc_020EB6EC            ; 020EB5AC 4e00000a
	add      sp, sp, #0xd0            ; 020EB5B0 d0d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020EB5B4 f880bde8
.loc_020EB5B8:
	ldr      r0, [r6, #0x50]          ; 020EB5B8 500096e5
	ldr      r0, [r0, #4]             ; 020EB5BC 040090e5
	ldrsh    r0, [r0, #0xe]           ; 020EB5C0 fe00d0e1
	bl       MsgGetStringBank7        ; 020EB5C4 aa6b00eb
	mov      lr, #1                   ; 020EB5C8 01e0a0e3
	mov      r4, r0                   ; 020EB5CC 0040a0e1
	mov      r1, #8                   ; 020EB5D0 0810a0e3
	mov      r3, #0xb                 ; 020EB5D4 0b30a0e3
	mov      ip, #0xd                 ; 020EB5D8 0dc0a0e3
	str      r1, [sp, #0x6c]          ; 020EB5DC 6c108de5
	mov      r7, #0x1c                ; 020EB5E0 1c70a0e3
	str      r3, [sp, #0x70]          ; 020EB5E4 70308de5
	add      r2, sp, #0x78            ; 020EB5E8 78208de2
	mov      r0, r5                   ; 020EB5EC 0500a0e1
	mov      r1, r4                   ; 020EB5F0 0410a0e1
	mov      r3, r7                   ; 020EB5F4 0730a0e1
	str      ip, [sp, #0x74]          ; 020EB5F8 74c08de5
	str      r5, [sp, #0x60]          ; 020EB5FC 60508de5
	str      lr, [sp, #0x64]          ; 020EB600 64e08de5
	str      lr, [sp, #0x68]          ; 020EB604 68e08de5
	bl       Sub_020E9B74             ; 020EB608 59f9ffeb
	add      r0, sp, #0x94            ; 020EB60C 94008de2
	mov      r1, r5                   ; 020EB610 0510a0e1
	mov      r2, r7                   ; 020EB614 0720a0e1
	bl       MiCpuFill8               ; 020EB618 5a72fceb
	mov      r0, r5                   ; 020EB61C 0500a0e1
	mov      r1, r4                   ; 020EB620 0410a0e1
	mov      r3, r7                   ; 020EB624 0730a0e1
	add      r2, sp, #0xb0            ; 020EB628 b0208de2
	bl       Sub_020E9B74             ; 020EB62C 50f9ffeb
	add      r0, r6, #0x30            ; 020EB630 300086e2
	sub      lr, sp, #0x10            ; 020EB634 10e04de2
	str      r0, [sp, #0xcc]          ; 020EB638 cc008de5
	add      ip, sp, #0x60            ; 020EB63C 60c08de2
	mov      r5, lr                   ; 020EB640 0e50a0e1
	mov      r4, #7                   ; 020EB644 0740a0e3
.loc_020EB648:
	ldm      ip!, {r0, r1, r2, r3}    ; 020EB648 0f00bce8
	stm      r5!, {r0, r1, r2, r3}    ; 020EB64C 0f00a5e8
	subs     r4, r4, #1               ; 020EB650 014054e2
	bne      .loc_020EB648            ; 020EB654 fbffff1a
	ldm      lr, {r0, r1, r2, r3}     ; 020EB658 0f009ee8
	bl       Sub_020B6F9C             ; 020EB65C 4e2effeb
	bl       Sub_020B6F64             ; 020EB660 3f2effeb
	mov      r0, #0xa                 ; 020EB664 0a00a0e3
	add      sp, sp, #0xd0            ; 020EB668 d0d08de2
	str      r0, [r6, #0x24]          ; 020EB66C 240086e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020EB670 f880bde8
.loc_020EB674:
	bl       Sub_020B7084             ; 020EB674 822effeb
	cmp      r0, #0                   ; 020EB678 000050e3
	addeq    sp, sp, #0xd0            ; 020EB67C d0d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020EB680 f880bd08
	ldr      r2, [r6, #0x4c]          ; 020EB684 4c2096e5
	mov      r0, r5                   ; 020EB688 0500a0e1
	add      r1, r6, #0x30            ; 020EB68C 301086e2
	add      r2, r2, #0xe             ; 020EB690 0e2082e2
	mov      r3, #0x12                ; 020EB694 1230a0e3
	bl       Sub_020E9B74             ; 020EB698 35f9ffeb
	ldr      r0, [r6, #0x4c]          ; 020EB69C 4c0096e5
	bl       Sub_020EE2D8             ; 020EB6A0 0c0b00eb
	ldr      r0, [r6, #0x4c]          ; 020EB6A4 4c0096e5
	bl       Sub_020ED094             ; 020EB6A8 790600eb
	mov      r0, #1                   ; 020EB6AC 0100a0e3
	str      r0, [r6, #0x20]          ; 020EB6B0 200086e5
	mov      r0, #0x3e8               ; 020EB6B4 fa0fa0e3
	add      sp, sp, #0xd0            ; 020EB6B8 d0d08de2
	str      r0, [r6, #0x24]          ; 020EB6BC 240086e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020EB6C0 f880bde8
.loc_020EB6C4:
	ldr      r0, [r6, #0x1c]          ; 020EB6C4 1c0096e5
	cmp      r0, #0                   ; 020EB6C8 000050e3
	addeq    sp, sp, #0xd0            ; 020EB6CC d0d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020EB6D0 f880bd08
	bl       Sub_020EE234             ; 020EB6D4 d60a00eb
	bl       Sub_020ED010             ; 020EB6D8 4c0600eb
	ldr      r0, [pc, #0x44]          ; 020EB6DC 44009fe5
	add      sp, sp, #0xd0            ; 020EB6E0 d0d08de2
	str      r0, [r6, #0x24]          ; 020EB6E4 240086e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020EB6E8 f880bde8
.loc_020EB6EC:
	bl       Sub_020EE258             ; 020EB6EC d90a00eb
	cmp      r0, #0                   ; 020EB6F0 000050e3
	addeq    sp, sp, #0xd0            ; 020EB6F4 d0d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020EB6F8 f880bd08
	bl       Sub_020ED034             ; 020EB6FC 4c0600eb
	cmp      r0, #0                   ; 020EB700 000050e3
	addeq    sp, sp, #0xd0            ; 020EB704 d0d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020EB708 f880bd08
	mov      r0, r6                   ; 020EB70C 0600a0e1
	bl       Sub_020EB868             ; 020EB710 540000eb
	mov      r0, r6                   ; 020EB714 0600a0e1
	bl       TaskDelete               ; 020EB718 7e36feeb
	add      sp, sp, #0xd0            ; 020EB71C d0d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020EB720 f880bde8
	; ptr to string "DigiConvertNameStep=%d"
	.word    0x0215AF88          ; 020EB724
	.word    0x000003F2          ; 020EB728


Sub_020EB72C::
; Leaf function (calls nothing)
; arm at 0x020EB72C, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 020EB72C 08009fe5
	mov      r1, #0                   ; 020EB730 0010a0e3
	str      r1, [r0]                 ; 020EB734 001080e5
	bx       lr                       ; 020EB738 1eff2fe1
	.word    0x0223B534          ; 020EB73C


Sub_020EB740::
; General logic (not yet identified)
; arm at 0x020EB740, 0x128 bytes
; calls: DigimonFindByUid, SpeciesGetInfo, ObjCreate, CacheMpu_020EE1D0, CacheMpu_020ECFAC, Sub_020EE2D8, Sub_020ED094
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020EB740 f0412de9
	sub      sp, sp, #0x58            ; 020EB744 58d04de2
	mov      r8, r0                   ; 020EB748 0080a0e1
	mov      r7, #0                   ; 020EB74C 0070a0e3
	mov      r0, r1                   ; 020EB750 0100a0e1
	str      r1, [r8, #0x28]          ; 020EB754 281088e5
	mov      r1, r2                   ; 020EB758 0210a0e1
	str      r7, [r8, #0x1c]          ; 020EB75C 1c7088e5
	str      r7, [r8, #0x20]          ; 020EB760 207088e5
	str      r7, [r8, #0x24]          ; 020EB764 247088e5
	str      r2, [r8, #0x2c]          ; 020EB768 2c2088e5
	bl       DigimonFindByUid         ; 020EB76C ce09ffeb
	str      r0, [r8, #0x4c]          ; 020EB770 4c0088e5
	ldrsh    r0, [r0, #0xc]           ; 020EB774 fc00d0e1
	bl       SpeciesGetInfo           ; 020EB778 1604ffeb
	str      r0, [r8, #0x50]          ; 020EB77C 500088e5
	mov      r0, #0x61                ; 020EB780 6100a0e3
	str      r0, [sp, #0x34]          ; 020EB784 34008de5
	mov      r0, #0x14                ; 020EB788 1400a0e3
	mov      r6, #3                   ; 020EB78C 0360a0e3
	strb     r0, [sp, #0x4c]          ; 020EB790 4c00cde5
	str      r7, [sp, #0x38]          ; 020EB794 38708de5
	str      r7, [sp, #0x3c]          ; 020EB798 3c708de5
	strb     r6, [sp, #0x4d]          ; 020EB79C 4d60cde5
	add      r1, sp, #0x34            ; 020EB7A0 34108de2
	mov      r5, #1                   ; 020EB7A4 0150a0e3
	str      r1, [sp]                 ; 020EB7A8 00108de5
	mov      r0, #0x1a                ; 020EB7AC 1a00a0e3
	mov      r1, r5                   ; 020EB7B0 0510a0e1
	mov      r2, r7                   ; 020EB7B4 0720a0e1
	mov      r3, r7                   ; 020EB7B8 0730a0e1
	bl       ObjCreate                ; 020EB7BC 7a64feeb
	str      r0, [r8, #0x54]          ; 020EB7C0 540088e5
	mov      r0, #2                   ; 020EB7C4 0200a0e3
	mov      r4, #0xa                 ; 020EB7C8 0a40a0e3
	str      r0, [sp, #0x20]          ; 020EB7CC 20008de5
	strb     r0, [sp, #0x2a]          ; 020EB7D0 2a00cde5
	strb     r0, [sp, #0x2f]          ; 020EB7D4 2f00cde5
	mov      r0, #6                   ; 020EB7D8 0600a0e3
	strh     r0, [sp, #0x26]          ; 020EB7DC b602cde1
	mov      r0, #0xb                 ; 020EB7E0 0b00a0e3
	strb     r0, [sp, #0x29]          ; 020EB7E4 2900cde5
	mov      r0, #7                   ; 020EB7E8 0700a0e3
	strb     r0, [sp, #0x31]          ; 020EB7EC 3100cde5
	mov      r0, #8                   ; 020EB7F0 0800a0e3
	strb     r0, [sp, #0x32]          ; 020EB7F4 3200cde5
	add      r0, sp, #0x1c            ; 020EB7F8 1c008de2
	str      r5, [sp, #0x1c]          ; 020EB7FC 1c508de5
	strh     r5, [sp, #0x24]          ; 020EB800 b452cde1
	strb     r7, [sp, #0x2b]          ; 020EB804 2b70cde5
	strh     r5, [sp, #0x2c]          ; 020EB808 bc52cde1
	strb     r5, [sp, #0x2e]          ; 020EB80C 2e50cde5
	strb     r6, [sp, #0x30]          ; 020EB810 3060cde5
	strb     r4, [sp, #0x28]          ; 020EB814 2840cde5
	bl       CacheMpu_020EE1D0        ; 020EB818 6c0a00eb
	mov      r0, #0xc8                ; 020EB81C c800a0e3
	str      r0, [sp, #0xc]           ; 020EB820 0c008de5
	mov      r0, #0x98                ; 020EB824 9800a0e3
	str      r0, [sp, #0x10]          ; 020EB828 10008de5
	str      r5, [sp, #4]             ; 020EB82C 04508de5
	strb     r4, [sp, #0x14]          ; 020EB830 1440cde5
	strb     r4, [sp, #0x19]          ; 020EB834 1940cde5
	strb     r7, [sp, #0x15]          ; 020EB838 1570cde5
	strb     r7, [sp, #0x18]          ; 020EB83C 1870cde5
	strb     r6, [sp, #0x16]          ; 020EB840 1660cde5
	strb     r6, [sp, #0x17]          ; 020EB844 1760cde5
	add      r0, sp, #4               ; 020EB848 04008de2
	bl       CacheMpu_020ECFAC        ; 020EB84C d60500eb
	ldr      r0, [r8, #0x4c]          ; 020EB850 4c0098e5
	bl       Sub_020EE2D8             ; 020EB854 9f0a00eb
	ldr      r0, [r8, #0x4c]          ; 020EB858 4c0098e5
	bl       Sub_020ED094             ; 020EB85C 0c0600eb
	add      sp, sp, #0x58            ; 020EB860 58d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020EB864 f081bde8


Sub_020EB868::
; General logic (not yet identified)
; arm at 0x020EB868, 0x24 bytes
; calls: ObjDestroy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020EB868 38402de9
	mov      r5, r0                   ; 020EB86C 0050a0e1
	ldr      r0, [r5, #0x54]          ; 020EB870 540095e5
	mvn      r4, #0                   ; 020EB874 0040e0e3
	cmp      r0, r4                   ; 020EB878 040050e1
	popeq    {r3, r4, r5, pc}         ; 020EB87C 3880bd08
	bl       ObjDestroy               ; 020EB880 4765feeb
	str      r4, [r5, #0x54]          ; 020EB884 544085e5
	pop      {r3, r4, r5, pc}         ; 020EB888 3880bde8


Sub_020EB88C::
; General logic (not yet identified)
; arm at 0x020EB88C, 0x24 bytes
; calls: TaskFindById
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 020EB88C 08402de9
	ldr      r0, [pc, #0x14]          ; 020EB890 14009fe5
	ldr      r0, [r0]                 ; 020EB894 000090e5
	cmp      r0, #0                   ; 020EB898 000050e3
	moveq    r0, #0                   ; 020EB89C 0000a003
	popeq    {r3, pc}                 ; 020EB8A0 0880bd08
	bl       TaskFindById             ; 020EB8A4 2c36feeb
	pop      {r3, pc}                 ; 020EB8A8 0880bde8
	.word    0x0223B538          ; 020EB8AC


CacheMpu_020EB8B0::
; General logic (not yet identified)
; arm at 0x020EB8B0, 0x50 bytes, class: cache_mpu
; calls: CacheMpu_02079040, Sub_020EBDA8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020EB8B0 38402de9
	ldr      r4, [pc, #0x38]          ; 020EB8B4 38409fe5
	mov      r5, r0                   ; 020EB8B8 0050a0e1
	ldr      r0, [r4]                 ; 020EB8BC 000094e5
	cmp      r0, #0                   ; 020EB8C0 000050e3
	movne    r0, #0                   ; 020EB8C4 0000a013
	popne    {r3, r4, r5, pc}         ; 020EB8C8 3880bd18
	; func pointer
	ldr      r0, [pc, #0x24]          ; 020EB8CC 24009fe5
	; func pointer
	ldr      r1, [pc, #0x24]          ; 020EB8D0 24109fe5
	mov      r2, #0x200               ; 020EB8D4 022ca0e3
	bl       CacheMpu_02079040        ; 020EB8D8 d835feeb
	ldr      r2, [r0, #0x14]          ; 020EB8DC 142090e5
	mov      r1, r5                   ; 020EB8E0 0510a0e1
	str      r2, [r4]                 ; 020EB8E4 002084e5
	bl       Sub_020EBDA8             ; 020EB8E8 2e0100eb
	mov      r0, #1                   ; 020EB8EC 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020EB8F0 3880bde8
	.word    0x0223B538          ; 020EB8F4
	; func pointer -> Format_020EB978
	.word    0x020EB978          ; 020EB8F8
	; func pointer -> Sub_020EBD94
	.word    0x020EBD94          ; 020EB8FC


Sub_020EB900::
; General logic (not yet identified)
; arm at 0x020EB900, 0x18 bytes
; calls: Sub_020EB88C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020EB900 08402de9
	bl       Sub_020EB88C             ; 020EB904 e0ffffeb
	cmp      r0, #0                   ; 020EB908 000050e3
	ldrne    r0, [r0, #0x24]          ; 020EB90C 24009015
	mvneq    r0, #0                   ; 020EB910 0000e003
	pop      {r3, pc}                 ; 020EB914 0880bde8


Sub_020EB918::
; General logic (not yet identified)
; arm at 0x020EB918, 0x24 bytes
; calls: Sub_020EB88C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020EB918 08402de9
	bl       Sub_020EB88C             ; 020EB91C daffffeb
	cmp      r0, #0                   ; 020EB920 000050e3
	ldrne    r2, [r0, #0x34]          ; 020EB924 34209015
	ldrne    r1, [r0, #0x38]          ; 020EB928 38109015
	moveq    r2, #0                   ; 020EB92C 0020a003
	moveq    r1, r2                   ; 020EB930 0210a001
	mov      r0, r2                   ; 020EB934 0200a0e1
	pop      {r3, pc}                 ; 020EB938 0880bde8


Sub_020EB93C::
; General logic (not yet identified)
; arm at 0x020EB93C, 0x20 bytes
; calls: Sub_020EB88C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020EB93C 08402de9
	bl       Sub_020EB88C             ; 020EB940 d1ffffeb
	cmp      r0, #0                   ; 020EB944 000050e3
	moveq    r0, #0                   ; 020EB948 0000a003
	movne    r1, #1                   ; 020EB94C 0110a013
	strne    r1, [r0, #0x20]          ; 020EB950 20108015
	movne    r0, r1                   ; 020EB954 0100a011
	pop      {r3, pc}                 ; 020EB958 0880bde8


Sub_020EB95C::
; Leaf function (calls nothing)
; arm at 0x020EB95C, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020EB95C 10009fe5
	ldr      r0, [r0]                 ; 020EB960 000090e5
	cmp      r0, #0                   ; 020EB964 000050e3
	moveq    r0, #1                   ; 020EB968 0100a003
	movne    r0, #0                   ; 020EB96C 0000a013
	bx       lr                       ; 020EB970 1eff2fe1
	.word    0x0223B538          ; 020EB974

