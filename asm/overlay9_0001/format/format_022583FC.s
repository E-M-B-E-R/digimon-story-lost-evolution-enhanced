; format/format_022583FC.s  0x022583FC-0x02258C98  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


Format_022583FC::
; References strings: "%s -> "
; Leaf function (calls nothing)
; arm at 0x022583FC, 0x7C bytes, class: format
; called from 29 known site(s)
	.arm
	push     {r4, lr}                 ; 022583FC 10402de9
	ldr      r1, [pc, #0x60]          ; 02258400 60109fe5
	mov      r4, r0                   ; 02258404 0040a0e1
	ldr      r3, [r1]                 ; 02258408 003091e5
	cmp      r3, #0                   ; 0225840C 000053e3
	beq      .loc_02258430            ; 02258410 0600000a
	ldr      r1, [r1, #4]             ; 02258414 041091e5
	; ptr 0x0226179C
	ldr      r0, [pc, #0x4c]          ; 02258418 4c009fe5
	ldr      r2, [r1, #0x40]          ; 0225841C 402091e5
	; string "%s -> "
	ldr      r1, [pc, #0x48]          ; 02258420 48109fe5
	ldr      r2, [r0, r2, lsl #2]     ; 02258424 022190e7
	mov      r0, #0x8000000           ; 02258428 0203a0e3
	blx      r3                       ; 0225842C 33ff2fe1
.loc_02258430:
	ldr      r0, [pc, #0x30]          ; 02258430 30009fe5
	ldr      r1, [r0, #4]             ; 02258434 041090e5
	str      r4, [r1, #0x40]          ; 02258438 404081e5
	ldr      r3, [r0]                 ; 0225843C 003090e5
	cmp      r3, #0                   ; 02258440 000053e3
	popeq    {r4, pc}                 ; 02258444 1080bd08
	ldr      r1, [r0, #4]             ; 02258448 041090e5
	; ptr 0x0226179C
	ldr      r0, [pc, #0x18]          ; 0225844C 18009fe5
	ldr      r2, [r1, #0x40]          ; 02258450 402091e5
	; ptr 0x022617CC
	ldr      r1, [pc, #0x18]          ; 02258454 18109fe5
	ldr      r2, [r0, r2, lsl #2]     ; 02258458 022190e7
	mov      r0, #0x8000000           ; 0225845C 0203a0e3
	blx      r3                       ; 02258460 33ff2fe1
	pop      {r4, pc}                 ; 02258464 1080bde8
	.word    0x02264060          ; 02258468
	.word    0x0226179C          ; 0225846C
	; ptr to string "%s -> "
	.word    0x022617C4          ; 02258470
	.word    0x022617CC          ; 02258474


Format_02258478::
; Leaf function (calls nothing)
; arm at 0x02258478, 0x20 bytes, class: format
; called from 27 known site(s)
	.arm
	ldr      r1, [pc, #0x14]          ; 02258478 14109fe5
	ldr      r2, [r1, #4]             ; 0225847C 042091e5
	ldr      r1, [r2, #0x40]          ; 02258480 401092e5
	sub      r1, r1, #9               ; 02258484 091041e2
	cmp      r1, #1                   ; 02258488 010051e3
	strhi    r0, [r2, #0x54]          ; 0225848C 54008285
	bx       lr                       ; 02258490 1eff2fe1
	.word    0x02264060          ; 02258494


DwciSub_02258498::
; General logic (not yet identified)
; arm at 0x02258498, 0x44 bytes, class: format
; calls: Format_022583FC, Format_02258478
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02258498 08402de9
	mov      r0, #3                   ; 0225849C 0300a0e3
	bl       Format_022583FC          ; 022584A0 d5ffffeb
	ldr      r1, [pc, #0x28]          ; 022584A4 28109fe5
	; func pointer
	ldr      r0, [pc, #0x28]          ; 022584A8 28009fe5
	ldr      r1, [r1, #4]             ; 022584AC 041091e5
	bl       Sub_0201268C             ; 022584B0 75e8f6eb
	cmp      r0, #2                   ; 022584B4 020050e3
	moveq    r0, #1                   ; 022584B8 0100a003
	popeq    {r3, pc}                 ; 022584BC 0880bd08
	bl       Format_02258478          ; 022584C0 ecffffeb
	mov      r0, #9                   ; 022584C4 0900a0e3
	bl       Format_022583FC          ; 022584C8 cbffffeb
	mov      r0, #0                   ; 022584CC 0000a0e3
	pop      {r3, pc}                 ; 022584D0 0880bde8
	.word    0x02264060          ; 022584D4
	; func pointer -> Format_022584DC
	.word    0x022584DC          ; 022584D8


Format_022584DC::
; General logic (not yet identified)
; arm at 0x022584DC, 0x6C bytes, class: format
; calls: Format_02258478, Format_022583FC, Format_02258548, Format_022585E0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022584DC 08402de9
	ldrh     r0, [r0, #2]             ; 022584E0 b200d0e1
	cmp      r0, #0                   ; 022584E4 000050e3
	beq      .loc_022584FC            ; 022584E8 0300000a
	bl       Format_02258478          ; 022584EC e1ffffeb
	mov      r0, #9                   ; 022584F0 0900a0e3
	bl       Format_022583FC          ; 022584F4 c0ffffeb
	pop      {r3, pc}                 ; 022584F8 0880bde8
.loc_022584FC:
	ldr      r0, [pc, #0x40]          ; 022584FC 40009fe5
	ldr      r0, [r0, #4]             ; 02258500 040090e5
	add      r0, r0, #0x1000          ; 02258504 010a80e2
	ldr      r0, [r0, #0x3ac]         ; 02258508 ac0390e5
	cmp      r0, #0                   ; 0225850C 000050e3
	beq      .loc_0225852C            ; 02258510 0500000a
	bl       Format_02258548          ; 02258514 0b0000eb
	cmp      r0, #0                   ; 02258518 000050e3
	popne    {r3, pc}                 ; 0225851C 0880bd18
	mov      r0, #9                   ; 02258520 0900a0e3
	bl       Format_022583FC          ; 02258524 b4ffffeb
	pop      {r3, pc}                 ; 02258528 0880bde8
.loc_0225852C:
	bl       Format_022585E0          ; 0225852C 2b0000eb
	cmp      r0, #0                   ; 02258530 000050e3
	popne    {r3, pc}                 ; 02258534 0880bd18
	mov      r0, #9                   ; 02258538 0900a0e3
	bl       Format_022583FC          ; 0225853C aeffffeb
	pop      {r3, pc}                 ; 02258540 0880bde8
	.word    0x02264060          ; 02258544


Format_02258548::
; General logic (not yet identified)
; arm at 0x02258548, 0x60 bytes, class: format
; calls: Format_022583FC, Format_02258478
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02258548 10402de9
	mov      r0, #3                   ; 0225854C 0300a0e3
	bl       Format_022583FC          ; 02258550 a9ffffeb
	ldr      r4, [pc, #0x44]          ; 02258554 44409fe5
	ldr      r1, [r4, #4]             ; 02258558 041094e5
	add      r0, r1, #0x1000          ; 0225855C 010a81e2
	ldr      r2, [r0, #0x3ac]         ; 02258560 ac2390e5
	add      r0, r1, #0x13c0          ; 02258564 4f0d81e2
	blx      r2                       ; 02258568 32ff2fe1
	ldr      r2, [r4, #4]             ; 0225856C 042094e5
	mov      r1, r0                   ; 02258570 0010a0e1
	; func pointer
	ldr      r0, [pc, #0x28]          ; 02258574 28009fe5
	add      r2, r2, #0x13c0          ; 02258578 4f2d82e2
	bl       CacheMpu_02013D60        ; 0225857C f7edf6eb
	cmp      r0, #2                   ; 02258580 020050e3
	moveq    r0, #1                   ; 02258584 0100a003
	popeq    {r4, pc}                 ; 02258588 1080bd08
	bl       Format_02258478          ; 0225858C b9ffffeb
	mov      r0, #9                   ; 02258590 0900a0e3
	bl       Format_022583FC          ; 02258594 98ffffeb
	mov      r0, #0                   ; 02258598 0000a0e3
	pop      {r4, pc}                 ; 0225859C 1080bde8
	.word    0x02264060          ; 022585A0
	; func pointer -> Format_022585A8
	.word    0x022585A8          ; 022585A4


Format_022585A8::
; General logic (not yet identified)
; arm at 0x022585A8, 0x38 bytes, class: format
; calls: Format_02258478, Format_022583FC, Format_022585E0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022585A8 08402de9
	ldrh     r0, [r0, #2]             ; 022585AC b200d0e1
	cmp      r0, #0                   ; 022585B0 000050e3
	beq      .loc_022585C8            ; 022585B4 0300000a
	bl       Format_02258478          ; 022585B8 aeffffeb
	mov      r0, #9                   ; 022585BC 0900a0e3
	bl       Format_022583FC          ; 022585C0 8dffffeb
	pop      {r3, pc}                 ; 022585C4 0880bde8
.loc_022585C8:
	bl       Format_022585E0          ; 022585C8 040000eb
	cmp      r0, #0                   ; 022585CC 000050e3
	popne    {r3, pc}                 ; 022585D0 0880bd18
	mov      r0, #9                   ; 022585D4 0900a0e3
	bl       Format_022583FC          ; 022585D8 87ffffeb
	pop      {r3, pc}                 ; 022585DC 0880bde8


Format_022585E0::
; General logic (not yet identified)
; arm at 0x022585E0, 0x60 bytes, class: format
; calls: Format_02258478
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 022585E0 10402de9
	ldr      r4, [pc, #0x4c]          ; 022585E4 4c409fe5
	ldr      r0, [r4, #4]             ; 022585E8 040094e5
	ldr      r0, [r0, #0x40]          ; 022585EC 400090e5
	sub      r0, r0, #4               ; 022585F0 040040e2
	cmp      r0, #2                   ; 022585F4 020050e3
	movls    r0, #1                   ; 022585F8 0100a093
	popls    {r4, pc}                 ; 022585FC 1080bd98
	; func pointer
	ldr      r0, [pc, #0x34]          ; 02258600 34009fe5
	bl       Thunk_02012820           ; 02258604 85e8f6eb
	cmp      r0, #2                   ; 02258608 020050e3
	beq      .loc_0225861C            ; 0225860C 0200000a
	bl       Format_02258478          ; 02258610 98ffffeb
	mov      r0, #0                   ; 02258614 0000a0e3
	pop      {r4, pc}                 ; 02258618 1080bde8
.loc_0225861C:
	ldr      r0, [r4, #4]             ; 0225861C 040094e5
	mov      r1, #0                   ; 02258620 0010a0e3
	strh     r1, [r0, #0x50]          ; 02258624 b015c0e1
	ldr      r1, [r4, #4]             ; 02258628 041094e5
	mov      r0, #1                   ; 0225862C 0100a0e3
	strh     r0, [r1, #0x52]          ; 02258630 b205c1e1
	pop      {r4, pc}                 ; 02258634 1080bde8
	.word    0x02264060          ; 02258638
	; func pointer -> DwciMovWhParentIndicate
	.word    0x02258640          ; 0225863C


DwciMovWhParentIndicate::
; References strings: "StartParent - new child (aid %x) connect" | "StartParent - child (aid %x) disconnecte" | "unknown indicate, state = %d\n"
; arm at 0x02258640, 0x160 bytes, class: format
; calls: Format_02258478, Format_022583FC, DwciSub_022587A0
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02258640 70402de9
	mov      r4, r0                   ; 02258644 0040a0e1
	ldrh     r2, [r4, #0x10]          ; 02258648 b021d4e1
	ldrh     r0, [r4, #2]             ; 0225864C b200d4e1
	mov      r1, #1                   ; 02258650 0110a0e3
	lsl      r1, r1, r2               ; 02258654 1112a0e1
	cmp      r0, #0                   ; 02258658 000050e3
	lsl      r5, r1, #0x10            ; 0225865C 0158a0e1
	ldr      r6, [pc, #0x128]         ; 02258660 28619fe5
	beq      .loc_02258678            ; 02258664 0300000a
	bl       Format_02258478          ; 02258668 82ffffeb
	mov      r0, #9                   ; 0225866C 0900a0e3
	bl       Format_022583FC          ; 02258670 61ffffeb
	pop      {r4, r5, r6, pc}         ; 02258674 7080bde8
.loc_02258678:
	ldrh     r0, [r4, #8]             ; 02258678 b800d4e1
	cmp      r0, #7                   ; 0225867C 070050e3
	bgt      .loc_022586A8            ; 02258680 080000ca
	bge      .loc_022586B4            ; 02258684 0a0000aa
	cmp      r0, #2                   ; 02258688 020050e3
	bgt      .loc_02258770            ; 0225868C 370000ca
	cmp      r0, #0                   ; 02258690 000050e3
	blt      .loc_02258770            ; 02258694 350000ba
	beq      .loc_02258758            ; 02258698 2e00000a
	cmp      r0, #2                   ; 0225869C 020050e3
	popeq    {r4, r5, r6, pc}         ; 022586A0 7080bd08
	b        .loc_02258770            ; 022586A4 310000ea
.loc_022586A8:
	cmp      r0, #9                   ; 022586A8 090050e3
	beq      .loc_02258724            ; 022586AC 1c00000a
	b        .loc_02258770            ; 022586B0 2e0000ea
.loc_022586B4:
	ldr      r3, [r6]                 ; 022586B4 003096e5
	cmp      r3, #0                   ; 022586B8 000053e3
	beq      .loc_022586CC            ; 022586BC 0200000a
	; string "StartParent - new child (aid %x) connected\n"
	ldr      r1, [pc, #0xcc]          ; 022586C0 cc109fe5
	mov      r0, #0x8000000           ; 022586C4 0203a0e3
	blx      r3                       ; 022586C8 33ff2fe1
.loc_022586CC:
	ldr      r0, [r6, #4]             ; 022586CC 040096e5
	ldr      r1, [r0, #0x4c]          ; 022586D0 4c1090e5
	cmp      r1, #0                   ; 022586D4 000051e3
	beq      .loc_02258710            ; 022586D8 0c00000a
	mov      r0, r4                   ; 022586DC 0400a0e1
	blx      r1                       ; 022586E0 31ff2fe1
	cmp      r0, #0                   ; 022586E4 000050e3
	bne      .loc_02258710            ; 022586E8 0800001a
	ldrh     r1, [r4, #0x10]          ; 022586EC b011d4e1
	mov      r0, #0                   ; 022586F0 0000a0e3
	bl       Sub_02012AD4             ; 022586F4 f6e8f6eb
	cmp      r0, #2                   ; 022586F8 020050e3
	popeq    {r4, r5, r6, pc}         ; 022586FC 7080bd08
	bl       Format_02258478          ; 02258700 5cffffeb
	mov      r0, #9                   ; 02258704 0900a0e3
	bl       Format_022583FC          ; 02258708 3bffffeb
	pop      {r4, r5, r6, pc}         ; 0225870C 7080bde8
.loc_02258710:
	ldr      r1, [r6, #4]             ; 02258710 041096e5
	ldrh     r0, [r1, #0x52]          ; 02258714 b205d1e1
	orr      r0, r0, r5, lsr #16      ; 02258718 250880e1
	strh     r0, [r1, #0x52]          ; 0225871C b205c1e1
	pop      {r4, r5, r6, pc}         ; 02258720 7080bde8
.loc_02258724:
	ldr      r3, [r6]                 ; 02258724 003096e5
	cmp      r3, #0                   ; 02258728 000053e3
	beq      .loc_0225873C            ; 0225872C 0200000a
	; string "StartParent - child (aid %x) disconnected\n"
	ldr      r1, [pc, #0x60]          ; 02258730 60109fe5
	mov      r0, #0x8000000           ; 02258734 0203a0e3
	blx      r3                       ; 02258738 33ff2fe1
.loc_0225873C:
	ldr      r2, [r6, #4]             ; 0225873C 042096e5
	mvn      r0, r5, lsr #16          ; 02258740 2508e0e1
	ldrh     r1, [r2, #0x52]          ; 02258744 b215d2e1
	lsl      r0, r0, #0x10            ; 02258748 0008a0e1
	and      r0, r1, r0, lsr #16      ; 0225874C 200801e0
	strh     r0, [r2, #0x52]          ; 02258750 b205c2e1
	pop      {r4, r5, r6, pc}         ; 02258754 7080bde8
.loc_02258758:
	bl       DwciSub_022587A0         ; 02258758 100000eb
	cmp      r0, #0                   ; 0225875C 000050e3
	popne    {r4, r5, r6, pc}         ; 02258760 7080bd18
	mov      r0, #9                   ; 02258764 0900a0e3
	bl       Format_022583FC          ; 02258768 23ffffeb
	pop      {r4, r5, r6, pc}         ; 0225876C 7080bde8
.loc_02258770:
	ldr      r3, [r6]                 ; 02258770 003096e5
	cmp      r3, #0                   ; 02258774 000053e3
	popeq    {r4, r5, r6, pc}         ; 02258778 7080bd08
	; string "unknown indicate, state = %d\n"
	ldr      r1, [pc, #0x18]          ; 0225877C 18109fe5
	mov      r2, r0                   ; 02258780 0020a0e1
	mov      r0, #0x8000000           ; 02258784 0203a0e3
	blx      r3                       ; 02258788 33ff2fe1
	pop      {r4, r5, r6, pc}         ; 0225878C 7080bde8
	.word    0x02264060          ; 02258790
	; ptr to string "StartParent - new child (aid %x) connected\n"
	.word    0x022617D0          ; 02258794
	; ptr to string "StartParent - child (aid %x) disconnected\n"
	.word    0x022617FC          ; 02258798
	; ptr to string "unknown indicate, state = %d\n"
	.word    0x02261828          ; 0225879C


DwciSub_022587A0::
; General logic (not yet identified)
; arm at 0x022587A0, 0x94 bytes, class: format
; calls: Format_022583FC, Format_02258478
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 022587A0 10402de9
	sub      sp, sp, #8               ; 022587A4 08d04de2
	ldr      r4, [pc, #0x7c]          ; 022587A8 7c409fe5
	ldr      r0, [r4, #4]             ; 022587AC 040094e5
	ldr      r0, [r0, #0x40]          ; 022587B0 400090e5
	sub      r0, r0, #4               ; 022587B4 040040e2
	cmp      r0, #2                   ; 022587B8 020050e3
	addls    sp, sp, #8               ; 022587BC 08d08d92
	movls    r0, #1                   ; 022587C0 0100a093
	popls    {r4, pc}                 ; 022587C4 1080bd98
	mov      r0, #4                   ; 022587C8 0400a0e3
	bl       Format_022583FC          ; 022587CC 0affffeb
	ldr      r3, [r4, #4]             ; 022587D0 043094e5
	mov      r4, #1                   ; 022587D4 0140a0e3
	add      r2, r3, #0x1000          ; 022587D8 012a83e2
	ldr      r0, [r2, #0x2a0]         ; 022587DC a00292e5
	add      r1, r3, #0x60            ; 022587E0 601083e2
	lsl      r0, r0, #0x10            ; 022587E4 0008a0e1
	lsr      r0, r0, #0x10            ; 022587E8 2008a0e1
	stm      sp, {r0, r4}             ; 022587EC 11008de8
	ldr      r2, [r2, #0x2a4]         ; 022587F0 a42292e5
	; func pointer
	ldr      r0, [pc, #0x34]          ; 022587F4 34009fe5
	lsl      r2, r2, #0x10            ; 022587F8 0228a0e1
	add      r1, r1, #0x1000          ; 022587FC 011a81e2
	lsr      r2, r2, #0x10            ; 02258800 2228a0e1
	add      r3, r3, #0xf80           ; 02258804 3e3d83e2
	bl       Sub_02012DE8             ; 02258808 76e9f6eb
	cmp      r0, #2                   ; 0225880C 020050e3
	addeq    sp, sp, #8               ; 02258810 08d08d02
	moveq    r0, r4                   ; 02258814 0400a001
	popeq    {r4, pc}                 ; 02258818 1080bd08
	bl       Format_02258478          ; 0225881C 15ffffeb
	mov      r0, #0                   ; 02258820 0000a0e3
	add      sp, sp, #8               ; 02258824 08d08de2
	pop      {r4, pc}                 ; 02258828 1080bde8
	.word    0x02264060          ; 0225882C
	; func pointer -> DWCiMOVWHStateInStartParentKeyShare
	.word    0x02258834          ; 02258830


DWCiMOVWHStateInStartParentKeyShare::
; References strings: "DWCi_MOV_WH_StateInStartParentKeyShare f" | "unknown indicate, state = %d\n"
; arm at 0x02258834, 0x150 bytes, class: wifi_net
; calls: Format_02258478, Format_022583FC, DwciSub_02258984
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02258834 18402de9
	sub      sp, sp, #4               ; 02258838 04d04de2
	ldrh     r1, [r0, #2]             ; 0225883C b210d0e1
	cmp      r1, #0                   ; 02258840 000051e3
	beq      .loc_02258860            ; 02258844 0500000a
	mov      r0, r1                   ; 02258848 0100a0e1
	bl       Format_02258478          ; 0225884C 09ffffeb
	mov      r0, #9                   ; 02258850 0900a0e3
	bl       Format_022583FC          ; 02258854 e8feffeb
	add      sp, sp, #4               ; 02258858 04d08de2
	pop      {r3, r4, pc}             ; 0225885C 1880bde8
.loc_02258860:
	ldrh     r2, [r0, #4]             ; 02258860 b420d0e1
	sub      r0, r2, #0xa             ; 02258864 0a0042e2
	cmp      r0, #3                   ; 02258868 030050e3
	addls    pc, pc, r0, lsl #2       ; 0225886C 00f18f90
	b        .loc_02258950            ; 02258870 360000ea
.loc_02258874:
	b        .loc_02258884            ; 02258874 020000ea
.loc_02258878:
	b        .loc_02258970            ; 02258878 3c0000ea
.loc_0225887C:
	b        .loc_02258950            ; 0225887C 330000ea
.loc_02258880:
	b        .loc_02258950            ; 02258880 320000ea
.loc_02258884:
	ldr      r4, [pc, #0xec]          ; 02258884 ec409fe5
	ldr      r1, [r4, #4]             ; 02258888 041094e5
	ldr      r0, [r1, #0x44]          ; 0225888C 440091e5
	cmp      r0, #2                   ; 02258890 020050e3
	bne      .loc_022588EC            ; 02258894 1400001a
	ldr      r0, [r1, #0x40]          ; 02258898 400091e5
	cmp      r0, #4                   ; 0225889C 040050e3
	bne      .loc_022588DC            ; 022588A0 0d00001a
	bl       DwciSub_02258984         ; 022588A4 360000eb
	cmp      r0, #0                   ; 022588A8 000050e3
	addne    sp, sp, #4               ; 022588AC 04d08d12
	popne    {r3, r4, pc}             ; 022588B0 1880bd18
	ldr      r2, [r4]                 ; 022588B4 002094e5
	cmp      r2, #0                   ; 022588B8 000052e3
	beq      .loc_022588CC            ; 022588BC 0200000a
	; string "DWCi_MOV_WH_StateInStartParentKeyShare failed\n"
	ldr      r1, [pc, #0xb4]          ; 022588C0 b4109fe5
	mov      r0, #0x8000000           ; 022588C4 0203a0e3
	blx      r2                       ; 022588C8 32ff2fe1
.loc_022588CC:
	mov      r0, #9                   ; 022588CC 0900a0e3
	bl       Format_022583FC          ; 022588D0 c9feffeb
	add      sp, sp, #4               ; 022588D4 04d08de2
	pop      {r3, r4, pc}             ; 022588D8 1880bde8
.loc_022588DC:
	cmp      r0, #6                   ; 022588DC 060050e3
	bne      .loc_02258940            ; 022588E0 1600001a
	add      sp, sp, #4               ; 022588E4 04d08de2
	pop      {r3, r4, pc}             ; 022588E8 1880bde8
.loc_022588EC:
	cmp      r0, #4                   ; 022588EC 040050e3
	bne      .loc_02258940            ; 022588F0 1200001a
	add      r0, r1, #0x3e0           ; 022588F4 3e0e81e2
	mov      r4, #1                   ; 022588F8 0140a0e3
	add      r0, r0, #0x1000          ; 022588FC 010a80e2
	mov      r1, #0xd                 ; 02258900 0d10a0e3
	mov      r2, #7                   ; 02258904 0720a0e3
	mov      r3, #0x44                ; 02258908 4430a0e3
	str      r4, [sp]                 ; 0225890C 00408de5
	bl       Sub_020131E8             ; 02258910 34eaf6eb
	cmp      r0, #0                   ; 02258914 000050e3
	beq      .loc_02258930            ; 02258918 0400000a
	bl       Format_02258478          ; 0225891C d5feffeb
	mov      r0, #9                   ; 02258920 0900a0e3
	bl       Format_022583FC          ; 02258924 b4feffeb
	add      sp, sp, #4               ; 02258928 04d08de2
	pop      {r3, r4, pc}             ; 0225892C 1880bde8
.loc_02258930:
	mov      r0, #5                   ; 02258930 0500a0e3
	bl       Format_022583FC          ; 02258934 b0feffeb
	add      sp, sp, #4               ; 02258938 04d08de2
	pop      {r3, r4, pc}             ; 0225893C 1880bde8
.loc_02258940:
	mov      r0, #4                   ; 02258940 0400a0e3
	bl       Format_022583FC          ; 02258944 acfeffeb
	add      sp, sp, #4               ; 02258948 04d08de2
	pop      {r3, r4, pc}             ; 0225894C 1880bde8
.loc_02258950:
	ldr      r0, [pc, #0x20]          ; 02258950 20009fe5
	ldr      r3, [r0]                 ; 02258954 003090e5
	cmp      r3, #0                   ; 02258958 000053e3
	addeq    sp, sp, #4               ; 0225895C 04d08d02
	popeq    {r3, r4, pc}             ; 02258960 1880bd08
	; string "unknown indicate, state = %d\n"
	ldr      r1, [pc, #0x14]          ; 02258964 14109fe5
	mov      r0, #0x8000000           ; 02258968 0203a0e3
	blx      r3                       ; 0225896C 33ff2fe1
.loc_02258970:
	add      sp, sp, #4               ; 02258970 04d08de2
	pop      {r3, r4, pc}             ; 02258974 1880bde8
	.word    0x02264060          ; 02258978
	; ptr to string "DWCi_MOV_WH_StateInStartParentKeyShare failed\n"
	.word    0x02261848          ; 0225897C
	; ptr to string "unknown indicate, state = %d\n"
	.word    0x02261828          ; 02258980


DwciSub_02258984::
; General logic (not yet identified)
; arm at 0x02258984, 0x3C bytes, class: format
; calls: Format_022583FC, Format_02258478
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02258984 08402de9
	mov      r0, #6                   ; 02258988 0600a0e3
	bl       Format_022583FC          ; 0225898C 9afeffeb
	ldr      r0, [pc, #0x24]          ; 02258990 24009fe5
	mov      r1, #0xd                 ; 02258994 0d10a0e3
	ldr      r0, [r0, #4]             ; 02258998 040090e5
	add      r0, r0, #0x1e00          ; 0225899C 1e0c80e2
	bl       Sub_02013D38             ; 022589A0 e4ecf6eb
	cmp      r0, #2                   ; 022589A4 020050e3
	moveq    r0, #1                   ; 022589A8 0100a003
	popeq    {r3, pc}                 ; 022589AC 0880bd08
	bl       Format_02258478          ; 022589B0 b0feffeb
	mov      r0, #0                   ; 022589B4 0000a0e3
	pop      {r3, pc}                 ; 022589B8 0880bde8
	.word    0x02264060          ; 022589BC


DwciSub_022589C0::
; General logic (not yet identified)
; arm at 0x022589C0, 0x30 bytes, class: format
; calls: Format_02258478
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022589C0 08402de9
	ldr      r0, [pc, #0x20]          ; 022589C4 20009fe5
	ldr      r0, [r0, #4]             ; 022589C8 040090e5
	add      r0, r0, #0x1e00          ; 022589CC 1e0c80e2
	bl       Thunk_02013D54           ; 022589D0 dfecf6eb
	cmp      r0, #2                   ; 022589D4 020050e3
	moveq    r0, #1                   ; 022589D8 0100a003
	popeq    {r3, pc}                 ; 022589DC 0880bd08
	bl       Format_02258478          ; 022589E0 a4feffeb
	mov      r0, #0                   ; 022589E4 0000a0e3
	pop      {r3, pc}                 ; 022589E8 0880bde8
	.word    0x02264060          ; 022589EC


DwciSub_022589F0::
; General logic (not yet identified)
; arm at 0x022589F0, 0x30 bytes, class: format
; calls: Format_022583FC, Format_02258478
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022589F0 08402de9
	mov      r0, #3                   ; 022589F4 0300a0e3
	bl       Format_022583FC          ; 022589F8 7ffeffeb
	; func pointer
	ldr      r0, [pc, #0x18]          ; 022589FC 18009fe5
	bl       Sub_02012F88             ; 02258A00 60e9f6eb
	cmp      r0, #2                   ; 02258A04 020050e3
	moveq    r0, #1                   ; 02258A08 0100a003
	popeq    {r3, pc}                 ; 02258A0C 0880bd08
	bl       Format_02258478          ; 02258A10 98feffeb
	mov      r0, #0                   ; 02258A14 0000a0e3
	pop      {r3, pc}                 ; 02258A18 0880bde8
	; func pointer -> DWCiMOVWHStateInEndParent
	.word    0x02258A20          ; 02258A1C


DWCiMOVWHStateInEndParent::
; References strings: "DWCi_MOV_WH_StateInEndParent failed\n"
; arm at 0x02258A20, 0x54 bytes, class: wifi_net
; calls: Format_02258478, Format_022593D8, DwciSub_02258A74
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02258A20 08402de9
	ldrh     r0, [r0, #2]             ; 02258A24 b200d0e1
	cmp      r0, #0                   ; 02258A28 000050e3
	beq      .loc_02258A3C            ; 02258A2C 0200000a
	bl       Format_02258478          ; 02258A30 90feffeb
	bl       Format_022593D8          ; 02258A34 670200eb
	pop      {r3, pc}                 ; 02258A38 0880bde8
.loc_02258A3C:
	bl       DwciSub_02258A74         ; 02258A3C 0c0000eb
	cmp      r0, #0                   ; 02258A40 000050e3
	popne    {r3, pc}                 ; 02258A44 0880bd18
	ldr      r0, [pc, #0x1c]          ; 02258A48 1c009fe5
	ldr      r2, [r0]                 ; 02258A4C 002090e5
	cmp      r2, #0                   ; 02258A50 000052e3
	beq      .loc_02258A64            ; 02258A54 0200000a
	; string "DWCi_MOV_WH_StateInEndParent failed\n"
	ldr      r1, [pc, #0x10]          ; 02258A58 10109fe5
	mov      r0, #0x8000000           ; 02258A5C 0203a0e3
	blx      r2                       ; 02258A60 32ff2fe1
.loc_02258A64:
	bl       Format_022593D8          ; 02258A64 5b0200eb
	pop      {r3, pc}                 ; 02258A68 0880bde8
	.word    0x02264060          ; 02258A6C
	; ptr to string "DWCi_MOV_WH_StateInEndParent failed\n"
	.word    0x02261878          ; 02258A70


DwciSub_02258A74::
; General logic (not yet identified)
; arm at 0x02258A74, 0x28 bytes
; calls: Format_02258478
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02258A74 08402de9
	; func pointer
	ldr      r0, [pc, #0x18]          ; 02258A78 18009fe5
	bl       Sub_02012830             ; 02258A7C 6be7f6eb
	cmp      r0, #2                   ; 02258A80 020050e3
	moveq    r0, #1                   ; 02258A84 0100a003
	popeq    {r3, pc}                 ; 02258A88 0880bd08
	bl       Format_02258478          ; 02258A8C 79feffeb
	mov      r0, #0                   ; 02258A90 0000a0e3
	pop      {r3, pc}                 ; 02258A94 0880bde8
	; func pointer -> Format_02258A9C
	.word    0x02258A9C          ; 02258A98


Format_02258A9C::
; General logic (not yet identified)
; arm at 0x02258A9C, 0x24 bytes, class: format
; calls: Format_02258478, Format_022583FC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02258A9C 08402de9
	ldrh     r0, [r0, #2]             ; 02258AA0 b200d0e1
	cmp      r0, #0                   ; 02258AA4 000050e3
	beq      .loc_02258AB4            ; 02258AA8 0100000a
	bl       Format_02258478          ; 02258AAC 71feffeb
	pop      {r3, pc}                 ; 02258AB0 0880bde8
.loc_02258AB4:
	mov      r0, #1                   ; 02258AB4 0100a0e3
	bl       Format_022583FC          ; 02258AB8 4ffeffeb
	pop      {r3, pc}                 ; 02258ABC 0880bde8


DwciSub_02258AC0::
; General logic (not yet identified)
; arm at 0x02258AC0, 0x4C bytes, class: format
; calls: Format_022583FC, Format_02258478
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02258AC0 10402de9
	ldr      r4, [pc, #0x3c]          ; 02258AC4 3c409fe5
	ldr      r0, [r4, #4]             ; 02258AC8 040094e5
	ldr      r0, [r0, #0x40]          ; 02258ACC 400090e5
	cmp      r0, #6                   ; 02258AD0 060050e3
	movne    r0, #0                   ; 02258AD4 0000a013
	popne    {r4, pc}                 ; 02258AD8 1080bd18
	mov      r0, #3                   ; 02258ADC 0300a0e3
	bl       Format_022583FC          ; 02258AE0 45feffeb
	ldr      r0, [r4, #4]             ; 02258AE4 040094e5
	add      r0, r0, #0x1e00          ; 02258AE8 1e0c80e2
	bl       Thunk_02013D54           ; 02258AEC 98ecf6eb
	cmp      r0, #2                   ; 02258AF0 020050e3
	moveq    r0, #1                   ; 02258AF4 0100a003
	popeq    {r4, pc}                 ; 02258AF8 1080bd08
	bl       Format_02258478          ; 02258AFC 5dfeffeb
	mov      r0, #0                   ; 02258B00 0000a0e3
	pop      {r4, pc}                 ; 02258B04 1080bde8
	.word    0x02264060          ; 02258B08


DwciSub_02258B0C::
; General logic (not yet identified)
; arm at 0x02258B0C, 0x30 bytes, class: format
; calls: Format_022583FC, Format_02258478
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02258B0C 08402de9
	mov      r0, #3                   ; 02258B10 0300a0e3
	bl       Format_022583FC          ; 02258B14 38feffeb
	; func pointer
	ldr      r0, [pc, #0x18]          ; 02258B18 18009fe5
	bl       Sub_02012F88             ; 02258B1C 19e9f6eb
	cmp      r0, #2                   ; 02258B20 020050e3
	moveq    r0, #1                   ; 02258B24 0100a003
	popeq    {r3, pc}                 ; 02258B28 0880bd08
	bl       Format_02258478          ; 02258B2C 51feffeb
	mov      r0, #0                   ; 02258B30 0000a0e3
	pop      {r3, pc}                 ; 02258B34 0880bde8
	; func pointer -> Format_02258B3C
	.word    0x02258B3C          ; 02258B38


Format_02258B3C::
; General logic (not yet identified)
; arm at 0x02258B3C, 0x34 bytes, class: format
; calls: Format_02258478, DWCiMOVWHFinalize, Format_02258B70, Format_022583FC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02258B3C 08402de9
	ldrh     r0, [r0, #2]             ; 02258B40 b200d0e1
	cmp      r0, #0                   ; 02258B44 000050e3
	beq      .loc_02258B58            ; 02258B48 0200000a
	bl       Format_02258478          ; 02258B4C 49feffeb
	bl       DWCiMOVWHFinalize        ; 02258B50 270200eb
	pop      {r3, pc}                 ; 02258B54 0880bde8
.loc_02258B58:
	bl       Format_02258B70          ; 02258B58 040000eb
	cmp      r0, #0                   ; 02258B5C 000050e3
	popne    {r3, pc}                 ; 02258B60 0880bd18
	mov      r0, #9                   ; 02258B64 0900a0e3
	bl       Format_022583FC          ; 02258B68 23feffeb
	pop      {r3, pc}                 ; 02258B6C 0880bde8


Format_02258B70::
; General logic (not yet identified)
; arm at 0x02258B70, 0x3C bytes, class: format
; calls: Format_022583FC, Format_02258478, Format_022593D8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02258B70 10402de9
	mov      r0, #3                   ; 02258B74 0300a0e3
	bl       Format_022583FC          ; 02258B78 1ffeffeb
	mov      r4, #0                   ; 02258B7C 0040a0e3
	; func pointer
	ldr      r0, [pc, #0x20]          ; 02258B80 20009fe5
	mov      r1, r4                   ; 02258B84 0410a0e1
	bl       Sub_02012AD4             ; 02258B88 d1e7f6eb
	cmp      r0, #2                   ; 02258B8C 020050e3
	moveq    r0, #1                   ; 02258B90 0100a003
	popeq    {r4, pc}                 ; 02258B94 1080bd08
	bl       Format_02258478          ; 02258B98 36feffeb
	bl       Format_022593D8          ; 02258B9C 0d0200eb
	mov      r0, r4                   ; 02258BA0 0400a0e1
	pop      {r4, pc}                 ; 02258BA4 1080bde8
	; func pointer -> Format_02258BAC
	.word    0x02258BAC          ; 02258BA8


Format_02258BAC::
; General logic (not yet identified)
; arm at 0x02258BAC, 0x24 bytes, class: format
; calls: Format_02258478, Format_022583FC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02258BAC 08402de9
	ldrh     r0, [r0, #2]             ; 02258BB0 b200d0e1
	cmp      r0, #0                   ; 02258BB4 000050e3
	beq      .loc_02258BC4            ; 02258BB8 0100000a
	bl       Format_02258478          ; 02258BBC 2dfeffeb
	pop      {r3, pc}                 ; 02258BC0 0880bde8
.loc_02258BC4:
	mov      r0, #1                   ; 02258BC4 0100a0e3
	bl       Format_022583FC          ; 02258BC8 0bfeffeb
	pop      {r3, pc}                 ; 02258BCC 0880bde8


Format_02258BD0::
; General logic (not yet identified)
; arm at 0x02258BD0, 0x30 bytes, class: format
; calls: Format_022583FC, Format_02258478
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02258BD0 08402de9
	mov      r0, #3                   ; 02258BD4 0300a0e3
	bl       Format_022583FC          ; 02258BD8 07feffeb
	; func pointer
	ldr      r0, [pc, #0x18]          ; 02258BDC 18009fe5
	bl       CacheMpu_0201260C        ; 02258BE0 89e6f6eb
	cmp      r0, #2                   ; 02258BE4 020050e3
	moveq    r0, #1                   ; 02258BE8 0100a003
	popeq    {r3, pc}                 ; 02258BEC 0880bd08
	bl       Format_02258478          ; 02258BF0 20feffeb
	mov      r0, #0                   ; 02258BF4 0000a0e3
	pop      {r3, pc}                 ; 02258BF8 0880bde8
	; func pointer -> Format_02258C00
	.word    0x02258C00          ; 02258BFC


Format_02258C00::
; General logic (not yet identified)
; arm at 0x02258C00, 0x34 bytes, class: format
; calls: Format_022583FC, Format_02258478
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02258C00 10402de9
	mov      r4, r0                   ; 02258C04 0040a0e1
	ldrh     r0, [r4, #2]             ; 02258C08 b200d4e1
	cmp      r0, #0                   ; 02258C0C 000050e3
	beq      .loc_02258C28            ; 02258C10 0400000a
	mov      r0, #9                   ; 02258C14 0900a0e3
	bl       Format_022583FC          ; 02258C18 f7fdffeb
	ldrh     r0, [r4, #2]             ; 02258C1C b200d4e1
	bl       Format_02258478          ; 02258C20 14feffeb
	pop      {r4, pc}                 ; 02258C24 1080bde8
.loc_02258C28:
	mov      r0, #1                   ; 02258C28 0100a0e3
	bl       Format_022583FC          ; 02258C2C f2fdffeb
	pop      {r4, pc}                 ; 02258C30 1080bde8


Format_02258C34::
; General logic (not yet identified)
; arm at 0x02258C34, 0x28 bytes, class: format
; calls: Format_022583FC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02258C34 08402de9
	ldrh     r0, [r0, #2]             ; 02258C38 b200d0e1
	cmp      r0, #0                   ; 02258C3C 000050e3
	beq      .loc_02258C50            ; 02258C40 0200000a
	mov      r0, #0xa                 ; 02258C44 0a00a0e3
	bl       Format_022583FC          ; 02258C48 ebfdffeb
	pop      {r3, pc}                 ; 02258C4C 0880bde8
.loc_02258C50:
	mov      r0, #0                   ; 02258C50 0000a0e3
	bl       Format_022583FC          ; 02258C54 e8fdffeb
	pop      {r3, pc}                 ; 02258C58 0880bde8


Sub_02258C5C::
; Leaf function (calls nothing)
; arm at 0x02258C5C, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 02258C5C 08109fe5
	ldr      r1, [r1, #4]             ; 02258C60 041091e5
	str      r0, [r1, #8]             ; 02258C64 080081e5
	bx       lr                       ; 02258C68 1eff2fe1
	.word    0x02264060          ; 02258C6C


Sub_02258C70::
; Leaf function (calls nothing)
; arm at 0x02258C70, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02258C70 08009fe5
	ldr      r0, [r0, #4]             ; 02258C74 040090e5
	ldrh     r0, [r0, #0x52]          ; 02258C78 b205d0e1
	bx       lr                       ; 02258C7C 1eff2fe1
	.word    0x02264060          ; 02258C80


Sub_02258C84::
; Leaf function (calls nothing)
; arm at 0x02258C84, 0x14 bytes
; called from 6 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02258C84 08009fe5
	ldr      r0, [r0, #4]             ; 02258C88 040090e5
	ldr      r0, [r0, #0x40]          ; 02258C8C 400090e5
	bx       lr                       ; 02258C90 1eff2fe1
	.word    0x02264060          ; 02258C94

