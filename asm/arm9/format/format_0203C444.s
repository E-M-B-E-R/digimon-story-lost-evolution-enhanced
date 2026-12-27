; format/format_0203C444.s  0x0203C444-0x0203C868  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


GamespySub_0203C444::
; References strings: "%s%s" | "%s%s(at)%s" | "%s%s%s%s%s%s"
; Contains a loop
; arm at 0x0203C444, 0x424 bytes, class: format
; calls: GamespySub_0203BDE4, Strlen, GamespySub_02035298, Sub_02004F4C, GamespySub_02041AB4, TextDrawCstr, Sub_0203B0CC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0203C444 f8412de9
	sub      sp, sp, #0x294           ; 0203C448 a5df4de2
	mov      r5, r1                   ; 0203C44C 0150a0e1
	mov      r6, r0                   ; 0203C450 0060a0e1
	add      r0, r5, #0x80            ; 0203C454 800085e2
	mov      r1, #0x20                ; 0203C458 2010a0e3
	ldr      r4, [r6]                 ; 0203C45C 004096e5
	bl       GamespySub_0203BDE4      ; 0203C460 5ffeffeb
	add      r0, r5, #0x100           ; 0203C464 010c85e2
	ldrsb    r0, [r0, #0xc2]          ; 0203C468 d20cd0e1
	cmp      r0, #0                   ; 0203C46C 000050e3
	addne    r0, r5, #0xc2            ; 0203C470 c2008512
	addeq    r0, r4, #0x77            ; 0203C474 77008402
	add      r7, r0, #0x100           ; 0203C478 017c80e2
	mov      r0, r7                   ; 0203C47C 0700a0e1
	bl       Strlen                   ; 0203C480 5c89ffeb
	mov      r1, r0                   ; 0203C484 0010a0e1
	mov      r0, r7                   ; 0203C488 0700a0e1
	add      r2, r5, #0xa1            ; 0203C48C a12085e2
	bl       GamespySub_02035298      ; 0203C490 80e3ffeb
	ldr      r2, [r4, #0x1a4]         ; 0203C494 a42194e5
	cmp      r2, #0                   ; 0203C498 000052e3
	; ptr 0x0214D180
	ldreq    r0, [pc, #0x35c]         ; 0203C49C 5c039f05
	ldrbeq   r0, [r0]                 ; 0203C4A0 0000d005
	strbeq   r0, [sp, #0x14]          ; 0203C4A4 1400cd05
	beq      .loc_0203C4B8            ; 0203C4A8 0200000a
	; ptr 0x0214D17C
	ldr      r1, [pc, #0x350]         ; 0203C4AC 50139fe5
	add      r0, sp, #0x14            ; 0203C4B0 14008de2
	bl       Sub_02004F4C             ; 0203C4B4 a422ffeb
.loc_0203C4B8:
	ldrsb    r0, [r5, #0xc2]          ; 0203C4B8 d20cd5e1
	cmp      r0, #0                   ; 0203C4BC 000050e3
	addne    r8, r5, #0xc2            ; 0203C4C0 c2808512
	bne      .loc_0203C50C            ; 0203C4C4 1000001a
	add      r0, r4, #0x100           ; 0203C4C8 010c84e2
	ldrsb    r0, [r0, #0x2f]          ; 0203C4CC df02d0e1
	add      r8, sp, #0x40            ; 0203C4D0 40808de2
	add      r2, sp, #0x14            ; 0203C4D4 14208de2
	cmp      r0, #0                   ; 0203C4D8 000050e3
	beq      .loc_0203C4F4            ; 0203C4DC 0400000a
	add      r3, r4, #0x2f            ; 0203C4E0 2f3084e2
	; string "%s%s"
	ldr      r1, [pc, #0x31c]         ; 0203C4E4 1c139fe5
	mov      r0, r8                   ; 0203C4E8 0800a0e1
	add      r3, r3, #0x100           ; 0203C4EC 013c83e2
	b        .loc_0203C508            ; 0203C4F0 040000ea
.loc_0203C4F4:
	add      r7, r4, #0x144           ; 0203C4F4 517f84e2
	; string "%s%s(at)%s"
	ldr      r1, [pc, #0x30c]         ; 0203C4F8 0c139fe5
	mov      r0, r8                   ; 0203C4FC 0800a0e1
	add      r3, r4, #0x110           ; 0203C500 113e84e2
	str      r7, [sp]                 ; 0203C504 00708de5
.loc_0203C508:
	bl       Sub_02004F4C             ; 0203C508 8f22ffeb
.loc_0203C50C:
	str      r8, [sp]                 ; 0203C50C 00808de5
	add      r0, r5, #0x80            ; 0203C510 800085e2
	str      r0, [sp, #4]             ; 0203C514 04008de5
	add      r7, sp, #0x92            ; 0203C518 92708de2
	; string "%s%s%s%s%s%s"
	ldr      r1, [pc, #0x2ec]         ; 0203C51C ec129fe5
	; string "                                                "
	ldr      r3, [pc, #0x2ec]         ; 0203C520 ec329fe5
	mov      r0, r7                   ; 0203C524 0700a0e1
	str      r5, [sp, #8]             ; 0203C528 08508de5
	add      r2, r5, #0xa1            ; 0203C52C a12085e2
	str      r2, [sp, #0xc]           ; 0203C530 0c208de5
	bl       Sub_02004F4C             ; 0203C534 8422ffeb
	mov      r0, r7                   ; 0203C538 0700a0e1
	bl       Strlen                   ; 0203C53C 2d89ffeb
	mov      r1, r0                   ; 0203C540 0010a0e1
	add      r2, sp, #0x1f            ; 0203C544 1f208de2
	mov      r0, r7                   ; 0203C548 0700a0e1
	bl       GamespySub_02035298      ; 0203C54C 51e3ffeb
	ldr      r0, [r4, #0x100]         ; 0203C550 000194e5
	cmp      r0, #0                   ; 0203C554 000050e3
	beq      .loc_0203C58C            ; 0203C558 0b00000a
	add      r3, sp, #0x10            ; 0203C55C 10308de2
	mov      r0, r6                   ; 0203C560 0600a0e1
	add      r1, r4, #0x110           ; 0203C564 111e84e2
	add      r2, r4, #0x144           ; 0203C568 512f84e2
	bl       GamespySub_02041AB4      ; 0203C56C 501500eb
	ldr      r0, [sp, #0x10]          ; 0203C570 10009de5
	cmp      r0, #0                   ; 0203C574 000050e3
	ldrne    r0, [r0, #4]             ; 0203C578 04009015
	strne    r0, [r4, #0x19c]         ; 0203C57C 9c018415
	ldrne    r0, [sp, #0x10]          ; 0203C580 10009d15
	ldrne    r0, [r0]                 ; 0203C584 00009015
	strne    r0, [r4, #0x1a0]         ; 0203C588 a0018415
.loc_0203C58C:
	; string "\login\"
	ldr      r2, [pc, #0x284]         ; 0203C58C 84229fe5
	mov      r0, r6                   ; 0203C590 0600a0e1
	add      r1, r4, #0x210           ; 0203C594 211e84e2
	bl       TextDrawCstr             ; 0203C598 bffaffeb
	; string "\challenge\"
	ldr      r2, [pc, #0x278]         ; 0203C59C 78229fe5
	mov      r0, r6                   ; 0203C5A0 0600a0e1
	add      r1, r4, #0x210           ; 0203C5A4 211e84e2
	bl       TextDrawCstr             ; 0203C5A8 bbfaffeb
	mov      r0, r6                   ; 0203C5AC 0600a0e1
	add      r1, r4, #0x210           ; 0203C5B0 211e84e2
	add      r2, r5, #0x80            ; 0203C5B4 802085e2
	bl       TextDrawCstr             ; 0203C5B8 b7faffeb
	ldrsb    r0, [r5, #0xc2]          ; 0203C5BC d20cd5e1
	cmp      r0, #0                   ; 0203C5C0 000050e3
	beq      .loc_0203C5E8            ; 0203C5C4 0700000a
	; string "\authtoken\"
	ldr      r2, [pc, #0x250]         ; 0203C5C8 50229fe5
	mov      r0, r6                   ; 0203C5CC 0600a0e1
	add      r1, r4, #0x210           ; 0203C5D0 211e84e2
	bl       TextDrawCstr             ; 0203C5D4 b0faffeb
	mov      r0, r6                   ; 0203C5D8 0600a0e1
	add      r1, r4, #0x210           ; 0203C5DC 211e84e2
	add      r2, r5, #0xc2            ; 0203C5E0 c22085e2
.loc_0203C5E4:
	b        .loc_0203C658            ; 0203C5E4 1b0000ea
.loc_0203C5E8:
	add      r0, r4, #0x100           ; 0203C5E8 010c84e2
	ldrsb    r0, [r0, #0x2f]          ; 0203C5EC df02d0e1
	cmp      r0, #0                   ; 0203C5F0 000050e3
	beq      .loc_0203C61C            ; 0203C5F4 0800000a
	; string "\uniquenick\"
	ldr      r2, [pc, #0x224]         ; 0203C5F8 24229fe5
	mov      r0, r6                   ; 0203C5FC 0600a0e1
	add      r1, r4, #0x210           ; 0203C600 211e84e2
	bl       TextDrawCstr             ; 0203C604 a4faffeb
	add      r2, r4, #0x2f            ; 0203C608 2f2084e2
	mov      r0, r6                   ; 0203C60C 0600a0e1
	add      r1, r4, #0x210           ; 0203C610 211e84e2
	add      r2, r2, #0x100           ; 0203C614 012c82e2
	b        .loc_0203C5E4            ; 0203C618 f1ffffea
.loc_0203C61C:
	; string "\user\"
	ldr      r2, [pc, #0x204]         ; 0203C61C 04229fe5
	mov      r0, r6                   ; 0203C620 0600a0e1
	add      r1, r4, #0x210           ; 0203C624 211e84e2
	bl       TextDrawCstr             ; 0203C628 9bfaffeb
	mov      r0, r6                   ; 0203C62C 0600a0e1
	add      r1, r4, #0x210           ; 0203C630 211e84e2
	add      r2, r4, #0x110           ; 0203C634 112e84e2
	bl       TextDrawCstr             ; 0203C638 97faffeb
	; ptr 0x0214D210
	ldr      r2, [pc, #0x1e8]         ; 0203C63C e8219fe5
	mov      r0, r6                   ; 0203C640 0600a0e1
	add      r1, r4, #0x210           ; 0203C644 211e84e2
	bl       TextDrawCstr             ; 0203C648 93faffeb
	mov      r0, r6                   ; 0203C64C 0600a0e1
	add      r1, r4, #0x210           ; 0203C650 211e84e2
	add      r2, r4, #0x144           ; 0203C654 512f84e2
.loc_0203C658:
	bl       TextDrawCstr             ; 0203C658 8ffaffeb
	ldr      r0, [r4, #0x19c]         ; 0203C65C 9c0194e5
	cmp      r0, #0                   ; 0203C660 000050e3
	beq      .loc_0203C688            ; 0203C664 0700000a
	; string "\userid\"
	ldr      r2, [pc, #0x1c0]         ; 0203C668 c0219fe5
	mov      r0, r6                   ; 0203C66C 0600a0e1
	add      r1, r4, #0x210           ; 0203C670 211e84e2
	bl       TextDrawCstr             ; 0203C674 88faffeb
	ldr      r2, [r4, #0x19c]         ; 0203C678 9c2194e5
	mov      r0, r6                   ; 0203C67C 0600a0e1
	add      r1, r4, #0x210           ; 0203C680 211e84e2
	bl       Sub_0203B0CC             ; 0203C684 90faffeb
.loc_0203C688:
	ldr      r0, [r4, #0x1a0]         ; 0203C688 a00194e5
	cmp      r0, #0                   ; 0203C68C 000050e3
	beq      .loc_0203C6B4            ; 0203C690 0700000a
	; string "\profileid\"
	ldr      r2, [pc, #0x198]         ; 0203C694 98219fe5
	mov      r0, r6                   ; 0203C698 0600a0e1
	add      r1, r4, #0x210           ; 0203C69C 211e84e2
	bl       TextDrawCstr             ; 0203C6A0 7dfaffeb
	ldr      r2, [r4, #0x1a0]         ; 0203C6A4 a02194e5
	mov      r0, r6                   ; 0203C6A8 0600a0e1
	add      r1, r4, #0x210           ; 0203C6AC 211e84e2
	bl       Sub_0203B0CC             ; 0203C6B0 85faffeb
.loc_0203C6B4:
	; string "\partnerid\"
	ldr      r2, [pc, #0x17c]         ; 0203C6B4 7c219fe5
	mov      r0, r6                   ; 0203C6B8 0600a0e1
	add      r1, r4, #0x210           ; 0203C6BC 211e84e2
	bl       TextDrawCstr             ; 0203C6C0 75faffeb
	ldr      r2, [r4, #0x1a4]         ; 0203C6C4 a42194e5
	mov      r0, r6                   ; 0203C6C8 0600a0e1
	add      r1, r4, #0x210           ; 0203C6CC 211e84e2
	bl       Sub_0203B0CC             ; 0203C6D0 7dfaffeb
	; string "\response\"
	ldr      r2, [pc, #0x160]         ; 0203C6D4 60219fe5
	mov      r0, r6                   ; 0203C6D8 0600a0e1
	add      r1, r4, #0x210           ; 0203C6DC 211e84e2
	bl       TextDrawCstr             ; 0203C6E0 6dfaffeb
	add      r2, sp, #0x1f            ; 0203C6E4 1f208de2
	mov      r0, r6                   ; 0203C6E8 0600a0e1
	add      r1, r4, #0x210           ; 0203C6EC 211e84e2
	bl       TextDrawCstr             ; 0203C6F0 69faffeb
	ldr      r0, [r4, #0x10c]         ; 0203C6F4 0c0194e5
	cmp      r0, #1                   ; 0203C6F8 010050e3
	bne      .loc_0203C710            ; 0203C6FC 0300001a
	; string "\firewall\1"
	ldr      r2, [pc, #0x138]         ; 0203C700 38219fe5
	mov      r0, r6                   ; 0203C704 0600a0e1
	add      r1, r4, #0x210           ; 0203C708 211e84e2
	bl       TextDrawCstr             ; 0203C70C 62faffeb
.loc_0203C710:
	; string "\port\"
	ldr      r2, [pc, #0x12c]         ; 0203C710 2c219fe5
	mov      r0, r6                   ; 0203C714 0600a0e1
	add      r1, r4, #0x210           ; 0203C718 211e84e2
	bl       TextDrawCstr             ; 0203C71C 5efaffeb
	add      r0, r4, #0x200           ; 0203C720 020c84e2
	ldrh     r2, [r0, #0x30]          ; 0203C724 b023d0e1
	mov      r0, r6                   ; 0203C728 0600a0e1
	add      r1, r4, #0x210           ; 0203C72C 211e84e2
	bl       Sub_0203B0CC             ; 0203C730 65faffeb
	; string "\productid\"
	ldr      r2, [pc, #0x10c]         ; 0203C734 0c219fe5
	mov      r0, r6                   ; 0203C738 0600a0e1
	add      r1, r4, #0x210           ; 0203C73C 211e84e2
	bl       TextDrawCstr             ; 0203C740 55faffeb
	ldr      r2, [r4, #0x608]         ; 0203C744 082694e5
	mov      r0, r6                   ; 0203C748 0600a0e1
	add      r1, r4, #0x210           ; 0203C74C 211e84e2
	bl       Sub_0203B0CC             ; 0203C750 5dfaffeb
	mov      r0, r6                   ; 0203C754 0600a0e1
	add      r1, r4, #0x210           ; 0203C758 211e84e2
	; string "\gamename\"
	ldr      r2, [pc, #0xe8]          ; 0203C75C e8209fe5
	bl       TextDrawCstr             ; 0203C760 4dfaffeb
	mov      r0, r6                   ; 0203C764 0600a0e1
	add      r1, r4, #0x210           ; 0203C768 211e84e2
	ldr      r2, [pc, #0xdc]          ; 0203C76C dc209fe5
	bl       TextDrawCstr             ; 0203C770 49faffeb
	mov      r0, r6                   ; 0203C774 0600a0e1
	add      r1, r4, #0x210           ; 0203C778 211e84e2
	; string "\namespaceid\"
	ldr      r2, [pc, #0xd0]          ; 0203C77C d0209fe5
	bl       TextDrawCstr             ; 0203C780 45faffeb
	mov      r0, r6                   ; 0203C784 0600a0e1
	add      r1, r4, #0x210           ; 0203C788 211e84e2
	ldr      r2, [r4, #0x60c]         ; 0203C78C 0c2694e5
	bl       Sub_0203B0CC             ; 0203C790 4dfaffeb
	mov      r0, r6                   ; 0203C794 0600a0e1
	add      r1, r4, #0x210           ; 0203C798 211e84e2
	; string "\sdkrevision\"
	ldr      r2, [pc, #0xb4]          ; 0203C79C b4209fe5
	bl       TextDrawCstr             ; 0203C7A0 3dfaffeb
	mov      r0, r6                   ; 0203C7A4 0600a0e1
	add      r1, r4, #0x210           ; 0203C7A8 211e84e2
	mov      r2, #3                   ; 0203C7AC 0320a0e3
	bl       Sub_0203B0CC             ; 0203C7B0 45faffeb
	mov      r0, r6                   ; 0203C7B4 0600a0e1
	add      r1, r4, #0x210           ; 0203C7B8 211e84e2
	; string "\quiet\"
	ldr      r2, [pc, #0x98]          ; 0203C7BC 98209fe5
	bl       TextDrawCstr             ; 0203C7C0 35faffeb
	mov      r0, r6                   ; 0203C7C4 0600a0e1
	add      r1, r4, #0x210           ; 0203C7C8 211e84e2
	ldr      r2, [r4, #0x62c]         ; 0203C7CC 2c2694e5
	bl       Sub_0203B0CC             ; 0203C7D0 3dfaffeb
	mov      r0, r6                   ; 0203C7D4 0600a0e1
	add      r1, r4, #0x210           ; 0203C7D8 211e84e2
	; string "\id\1"
	ldr      r2, [pc, #0x7c]          ; 0203C7DC 7c209fe5
	bl       TextDrawCstr             ; 0203C7E0 2dfaffeb
	mov      r0, r6                   ; 0203C7E4 0600a0e1
	add      r1, r4, #0x210           ; 0203C7E8 211e84e2
	; string "\final\"
	ldr      r2, [pc, #0x70]          ; 0203C7EC 70209fe5
	bl       TextDrawCstr             ; 0203C7F0 29faffeb
	mov      r0, #0                   ; 0203C7F4 0000a0e3
	add      sp, sp, #0x294           ; 0203C7F8 a5df8de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0203C7FC f881bde8
	.word    0x0214D180          ; 0203C800
	.word    0x0214D17C          ; 0203C804
	; ptr to string "%s%s"
	.word    0x0214D184          ; 0203C808
	; ptr to string "%s%s(at)%s"
	.word    0x0214D18C          ; 0203C80C
	; ptr to string "%s%s%s%s%s%s"
	.word    0x0214D194          ; 0203C810
	; ptr to string "                                                "
	.word    0x0214D1A4          ; 0203C814
	; ptr to string "\login\"
	.word    0x0214D1D8          ; 0203C818
	; ptr to string "\challenge\"
	.word    0x0214D1E0          ; 0203C81C
	; ptr to string "\authtoken\"
	.word    0x0214D1EC          ; 0203C820
	; ptr to string "\uniquenick\"
	.word    0x0214D1F8          ; 0203C824
	; ptr to string "\user\"
	.word    0x0214D208          ; 0203C828
	.word    0x0214D210          ; 0203C82C
	; ptr to string "\userid\"
	.word    0x0214D214          ; 0203C830
	; ptr to string "\profileid\"
	.word    0x0214D220          ; 0203C834
	; ptr to string "\partnerid\"
	.word    0x0214D22C          ; 0203C838
	; ptr to string "\response\"
	.word    0x0214D238          ; 0203C83C
	; ptr to string "\firewall\1"
	.word    0x0214D244          ; 0203C840
	; ptr to string "\port\"
	.word    0x0214D250          ; 0203C844
	; ptr to string "\productid\"
	.word    0x0214D258          ; 0203C848
	; ptr to string "\gamename\"
	.word    0x0214D264          ; 0203C84C
	.word    0x021642F0          ; 0203C850
	; ptr to string "\namespaceid\"
	.word    0x0214D270          ; 0203C854
	; ptr to string "\sdkrevision\"
	.word    0x0214D280          ; 0203C858
	; ptr to string "\quiet\"
	.word    0x0214D290          ; 0203C85C
	; ptr to string "\id\1"
	.word    0x0214D298          ; 0203C860
	; ptr to string "\final\"
	.word    0x0214D2A0          ; 0203C864

