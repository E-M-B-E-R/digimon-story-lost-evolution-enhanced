; timer/timer_02053C7C.s  0x02053C7C-0x020549C4  (timer)
; Hardware timers. Categories are heuristic.

	.text


Timer_02053C7C::
; Contains a loop
; arm at 0x02053C7C, 0x2CC bytes, class: timer
; calls: OsGetTick, Sub_02008260
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02053C7C f04f2de9
	sub      sp, sp, #0xc             ; 02053C80 0cd04de2
	mov      r6, #0                   ; 02053C84 0060a0e3
	mov      sl, r0                   ; 02053C88 00a0a0e1
	str      r6, [r1]                 ; 02053C8C 006081e5
	ldrh     r3, [sl, #6]             ; 02053C90 b630dae1
	str      r1, [sp]                 ; 02053C94 00108de5
	ldr      r2, [pc, #0x298]         ; 02053C98 98229fe5
	lsl      r1, r3, #8               ; 02053C9C 0314a0e1
	orr      r1, r1, r3, asr #8       ; 02053CA0 431481e1
	lsl      r1, r1, #0x10            ; 02053CA4 0118a0e1
	lsr      r1, r1, #0x10            ; 02053CA8 2118a0e1
	str      r1, [sp, #8]             ; 02053CAC 08108de5
	tst      r1, r2                   ; 02053CB0 020011e1
	addeq    sp, sp, #0xc             ; 02053CB4 0cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02053CB8 f08fbd08
	ldrh     r3, [sl, #0xe]           ; 02053CBC be30dae1
	ldrh     r2, [sl, #0xc]           ; 02053CC0 bc20dae1
	ldrb     r4, [sl]                 ; 02053CC4 0040dae5
	lsl      r0, r3, #8               ; 02053CC8 0304a0e1
	lsl      r1, r2, #8               ; 02053CCC 0214a0e1
	orr      r2, r1, r2, asr #8       ; 02053CD0 422481e1
	orr      r1, r0, r3, asr #8       ; 02053CD4 431480e1
	lsl      r3, r4, #0x1c            ; 02053CD8 043ea0e1
	lsl      r0, r2, #0x10            ; 02053CDC 0208a0e1
	lsl      r1, r1, #0x10            ; 02053CE0 0118a0e1
	lsr      r2, r0, #0x10            ; 02053CE4 2028a0e1
	lsr      r1, r1, #0x10            ; 02053CE8 2118a0e1
	ldrh     r4, [sl, #4]             ; 02053CEC b440dae1
	ldr      r7, [pc, #0x244]         ; 02053CF0 44729fe5
	mov      r0, r6                   ; 02053CF4 0600a0e1
	lsr      r5, r3, #0x1a            ; 02053CF8 235da0e1
	orr      sb, r1, r2, lsl #16      ; 02053CFC 029881e1
.loc_02053D00:
	ldrh     r2, [r7, #4]             ; 02053D00 b420d7e1
	cmp      r2, #0                   ; 02053D04 000052e3
	beq      .loc_02053D24            ; 02053D08 0500000a
	ldr      r1, [r7]                 ; 02053D0C 001097e5
	cmp      r1, sb                   ; 02053D10 090051e1
	bne      .loc_02053D24            ; 02053D14 0200001a
	ldrh     r1, [r7, #6]             ; 02053D18 b610d7e1
	cmp      r1, r4                   ; 02053D1C 040051e1
	beq      .loc_02053D40            ; 02053D20 0600000a
.loc_02053D24:
	add      r0, r0, #1               ; 02053D24 010080e2
	cmp      r2, #0                   ; 02053D28 000052e3
	cmpeq    r6, #0                   ; 02053D2C 00005603
	moveq    r6, r7                   ; 02053D30 0760a001
	cmp      r0, #8                   ; 02053D34 080050e3
	add      r7, r7, #0x38            ; 02053D38 387087e2
	blo      .loc_02053D00            ; 02053D3C efffff3a
.loc_02053D40:
	ldrh     r2, [sl, #2]             ; 02053D40 b220dae1
	cmp      r0, #8                   ; 02053D44 080050e3
	ldr      r1, [pc, #0x1f0]         ; 02053D48 f0119fe5
	lsl      r0, r2, #8               ; 02053D4C 0204a0e1
	orr      r0, r0, r2, asr #8       ; 02053D50 420480e1
	lsl      r0, r0, #0x10            ; 02053D54 0008a0e1
	rsb      r0, r5, r0, lsr #16      ; 02053D58 200865e0
	str      r0, [sp, #4]             ; 02053D5C 04008de5
	ldr      r0, [sp, #8]             ; 02053D60 08009de5
	and      fp, r0, r1               ; 02053D64 01b000e0
	ldr      r0, [sp, #4]             ; 02053D68 04009de5
	add      r8, r0, fp, lsl #3       ; 02053D6C 8b8180e0
	bne      .loc_02053DFC            ; 02053D70 2100001a
	cmp      r6, #0                   ; 02053D74 000056e3
	beq      .loc_02053D84            ; 02053D78 0100000a
	cmp      r8, #0x1000              ; 02053D7C 010a58e3
	bls      .loc_02053D90            ; 02053D80 0200009a
.loc_02053D84:
	add      sp, sp, #0xc             ; 02053D84 0cd08de2
	mov      r0, #0                   ; 02053D88 0000a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02053D8C f08fbde8
.loc_02053D90:
	ldr      r1, [pc, #0x1ac]         ; 02053D90 ac119fe5
	add      r0, r5, #0xe             ; 02053D94 0e0085e2
	ldr      r1, [r1, #0x14]          ; 02053D98 141091e5
	add      r0, r0, #0x1000          ; 02053D9C 010a80e2
	mov      r7, r6                   ; 02053DA0 0670a0e1
	blx      r1                       ; 02053DA4 31ff2fe1
	cmp      r0, #0                   ; 02053DA8 000050e3
	str      r0, [r6, #0x34]          ; 02053DAC 340086e5
	addeq    sp, sp, #0xc             ; 02053DB0 0cd08d02
	mov      r0, #0                   ; 02053DB4 0000a0e3
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02053DB8 f08fbd08
	str      sb, [r6]                 ; 02053DBC 009086e5
	strh     r4, [r6, #6]             ; 02053DC0 b640c6e1
	strh     r0, [r6, #8]             ; 02053DC4 b800c6e1
	bl       OsGetTick                ; 02053DC8 1bcbfeeb
	lsr      r0, r0, #0x10            ; 02053DCC 2008a0e1
	orr      r0, r0, r1, lsl #16      ; 02053DD0 010880e1
	str      r0, [r6, #0x2c]          ; 02053DD4 2c0086e5
	ldr      r1, [r6, #0x34]          ; 02053DD8 341096e5
	mov      r0, sl                   ; 02053DDC 0a00a0e1
	add      r1, r1, #0xe             ; 02053DE0 0e1081e2
	add      r1, r1, r5               ; 02053DE4 051081e0
	str      r1, [r6, #0x30]          ; 02053DE8 301086e5
	ldr      r1, [r6, #0x34]          ; 02053DEC 341096e5
	mov      r2, r5                   ; 02053DF0 0520a0e1
	add      r1, r1, #0xe             ; 02053DF4 0e1081e2
	bl       Sub_02008260             ; 02053DF8 18d1feeb
.loc_02053DFC:
	ldrh     r0, [r7, #4]             ; 02053DFC b400d7e1
	mov      r6, #0                   ; 02053E00 0060a0e3
	cmp      r0, #8                   ; 02053E04 080050e3
	beq      .loc_02053E18            ; 02053E08 0200000a
	cmp      r8, #0x1000              ; 02053E0C 010a58e3
	mov      r4, r6                   ; 02053E10 0640a0e1
	bls      .loc_02053E38            ; 02053E14 0700009a
.loc_02053E18:
	ldr      r1, [pc, #0x124]         ; 02053E18 24119fe5
	strh     r6, [r7, #4]             ; 02053E1C b460c7e1
	ldr      r0, [r7, #0x34]          ; 02053E20 340097e5
	ldr      r1, [r1, #0x44]          ; 02053E24 441091e5
	blx      r1                       ; 02053E28 31ff2fe1
	add      sp, sp, #0xc             ; 02053E2C 0cd08de2
	mov      r0, r6                   ; 02053E30 0600a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02053E34 f08fbde8
.loc_02053E38:
	ldr      r0, [sp, #4]             ; 02053E38 04009de5
	ldr      r2, [sp, #4]             ; 02053E3C 04209de5
	add      r1, r0, #7               ; 02053E40 071080e2
	ldr      r0, [sp, #8]             ; 02053E44 08009de5
	add      r3, fp, r1, lsr #3       ; 02053E48 a1318be0
	tst      r0, #0x2000              ; 02053E4C 020a10e3
	strheq   r8, [r7, #0xa]           ; 02053E50 ba80c701
	strheq   r3, [r7, #8]             ; 02053E54 b830c701
	ldrh     r1, [r7, #4]             ; 02053E58 b410d7e1
	add      r0, sl, r5               ; 02053E5C 05008ae0
	add      r1, r7, r1, lsl #1       ; 02053E60 811087e0
	strh     fp, [r1, #0xc]           ; 02053E64 bcb0c1e1
	ldrh     r1, [r7, #4]             ; 02053E68 b410d7e1
	add      r1, r7, r1, lsl #1       ; 02053E6C 811087e0
	strh     r3, [r1, #0x1c]          ; 02053E70 bc31c1e1
	ldrh     r1, [r7, #4]             ; 02053E74 b410d7e1
	add      r1, r1, #1               ; 02053E78 011081e2
	strh     r1, [r7, #4]             ; 02053E7C b410c7e1
	ldr      r1, [r7, #0x30]          ; 02053E80 301097e5
	add      r1, r1, fp, lsl #3       ; 02053E84 8b1181e0
	bl       Sub_02008260             ; 02053E88 f4d0feeb
	ldrh     r3, [r7, #8]             ; 02053E8C b830d7e1
	cmp      r3, #0                   ; 02053E90 000053e3
	addeq    sp, sp, #0xc             ; 02053E94 0cd08d02
	moveq    r0, #0                   ; 02053E98 0000a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02053E9C f08fbd08
	ldrh     r2, [r7, #4]             ; 02053EA0 b420d7e1
	mov      r6, #0                   ; 02053EA4 0060a0e3
	mov      r5, r6                   ; 02053EA8 0650a0e1
	cmp      r2, #0                   ; 02053EAC 000052e3
	bls      .loc_02053EE4            ; 02053EB0 0b00009a
.loc_02053EB4:
	add      r1, r7, r5, lsl #1       ; 02053EB4 851087e0
	ldrh     r0, [r1, #0xc]           ; 02053EB8 bc00d1e1
	cmp      r0, r6                   ; 02053EBC 060050e1
	bhi      .loc_02053ED8            ; 02053EC0 0400008a
	ldrh     r0, [r1, #0x1c]          ; 02053EC4 bc01d1e1
	cmp      r6, r0                   ; 02053EC8 000056e1
	movlo    r6, r0                   ; 02053ECC 0060a031
	movlo    r5, r4                   ; 02053ED0 0450a031
	blo      .loc_02053EDC            ; 02053ED4 0000003a
.loc_02053ED8:
	add      r5, r5, #1               ; 02053ED8 015085e2
.loc_02053EDC:
	cmp      r5, r2                   ; 02053EDC 020055e1
	blo      .loc_02053EB4            ; 02053EE0 f3ffff3a
.loc_02053EE4:
	cmp      r6, r3                   ; 02053EE4 030056e1
	addlo    sp, sp, #0xc             ; 02053EE8 0cd08d32
	movlo    r0, #0                   ; 02053EEC 0000a033
	poplo    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02053EF0 f08fbd38
	ldr      r3, [r7, #0x34]          ; 02053EF4 343097e5
	ldrh     r2, [r7, #0xa]           ; 02053EF8 ba20d7e1
	ldrb     r0, [r3, #0xe]           ; 02053EFC 0e00d3e5
	mov      r1, #1                   ; 02053F00 0110a0e3
	lsl      r0, r0, #0x1c            ; 02053F04 000ea0e1
	add      r0, r2, r0, lsr #26      ; 02053F08 200d82e0
	lsl      r0, r0, #0x10            ; 02053F0C 0008a0e1
	lsr      r2, r0, #0x10            ; 02053F10 2028a0e1
	lsl      r0, r2, #8               ; 02053F14 0204a0e1
	orr      r0, r0, r2, asr #8       ; 02053F18 420480e1
	strh     r0, [r3, #0x10]          ; 02053F1C b001c3e1
	ldr      r0, [sp]                 ; 02053F20 00009de5
	strh     r4, [r7, #4]             ; 02053F24 b440c7e1
	str      r1, [r0]                 ; 02053F28 001080e5
	add      r0, r3, #0xe             ; 02053F2C 0e0083e2
	add      sp, sp, #0xc             ; 02053F30 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02053F34 f08fbde8
	.word    0x00003FFF          ; 02053F38
	.word    0x02165780          ; 02053F3C
	.word    0x00001FFF          ; 02053F40
	.word    0x02164F88          ; 02053F44


Timer_02053F48::
; General logic (not yet identified)
; arm at 0x02053F48, 0x1E4 bytes, class: timer
; calls: Sub_020511B0, Sub_02051090, Timer_0205186C, Timer_02053C7C, Sub_02053A68, Sub_02052858, Sub_02053934
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02053F48 f8402de9
	mov      r4, r0                   ; 02053F4C 0040a0e1
	ldrh     r7, [r4, #0xe]           ; 02053F50 be70d4e1
	ldrh     r6, [r4, #0xc]           ; 02053F54 bc60d4e1
	ldrh     lr, [r4, #0x12]          ; 02053F58 b2e1d4e1
	ldrh     r5, [r4, #0x10]          ; 02053F5C b051d4e1
	lsl      r2, r6, #8               ; 02053F60 0624a0e1
	lsl      r3, lr, #8               ; 02053F64 0e34a0e1
	lsl      ip, r5, #8               ; 02053F68 05c4a0e1
	lsl      r0, r7, #8               ; 02053F6C 0704a0e1
	orr      r5, ip, r5, asr #8       ; 02053F70 45548ce1
	orr      lr, r3, lr, asr #8       ; 02053F74 4ee483e1
	orr      r3, r2, r6, asr #8       ; 02053F78 463482e1
	orr      ip, r0, r7, asr #8       ; 02053F7C 47c480e1
	lsl      r0, r5, #0x10            ; 02053F80 0508a0e1
	lsl      r2, lr, #0x10            ; 02053F84 0e28a0e1
	lsl      r3, r3, #0x10            ; 02053F88 0338a0e1
	lsl      ip, ip, #0x10            ; 02053F8C 0cc8a0e1
	lsr      lr, r0, #0x10            ; 02053F90 20e8a0e1
	lsr      r0, r2, #0x10            ; 02053F94 2208a0e1
	lsr      r3, r3, #0x10            ; 02053F98 2338a0e1
	lsr      r2, ip, #0x10            ; 02053F9C 2c28a0e1
	orr      r0, r0, lr, lsl #16      ; 02053FA0 0e0880e1
	orr      r2, r2, r3, lsl #16      ; 02053FA4 032882e1
	cmp      r0, r2                   ; 02053FA8 020050e1
	beq      .loc_0205408C            ; 02053FAC 3600000a
	cmp      r1, #0x14                ; 02053FB0 140051e3
	poplo    {r3, r4, r5, r6, r7, pc} ; 02053FB4 f880bd38
	ldrb     r2, [r4]                 ; 02053FB8 0020d4e5
	and      ip, r2, #0xf             ; 02053FBC 0fc002e2
	cmp      ip, #5                   ; 02053FC0 05005ce3
	poplt    {r3, r4, r5, r6, r7, pc} ; 02053FC4 f880bdb8
	ldrh     r3, [r4, #2]             ; 02053FC8 b230d4e1
	lsl      r2, r3, #8               ; 02053FCC 0324a0e1
	orr      r2, r2, r3, asr #8       ; 02053FD0 432482e1
	lsl      r2, r2, #0x10            ; 02053FD4 0228a0e1
	lsr      r2, r2, #0x10            ; 02053FD8 2228a0e1
	cmp      r2, ip, lsl #2           ; 02053FDC 0c0152e1
	poplt    {r3, r4, r5, r6, r7, pc} ; 02053FE0 f880bdb8
	cmp      r1, r2                   ; 02053FE4 020051e1
	poplo    {r3, r4, r5, r6, r7, pc} ; 02053FE8 f880bd38
	bl       Sub_020511B0             ; 02053FEC 6ff4ffeb
	cmp      r0, #0                   ; 02053FF0 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02053FF4 f880bd08
	ldrb     r1, [r4]                 ; 02053FF8 0010d4e5
	mov      r0, r4                   ; 02053FFC 0400a0e1
	lsl      r1, r1, #0x1c            ; 02054000 011ea0e1
	lsr      r1, r1, #0x1a            ; 02054004 211da0e1
	bl       Sub_02051090             ; 02054008 20f4ffeb
	ldr      r1, [pc, #0x110]         ; 0205400C 10119fe5
	cmp      r0, r1                   ; 02054010 010050e1
	popne    {r3, r4, r5, r6, r7, pc} ; 02054014 f880bd18
	ldrh     ip, [r4, #0x12]          ; 02054018 b2c1d4e1
	ldrh     r3, [r4, #0x10]          ; 0205401C b031d4e1
	ldr      r2, [pc, #0x100]         ; 02054020 00219fe5
	lsl      r0, ip, #8               ; 02054024 0c04a0e1
	lsl      r1, r3, #8               ; 02054028 0314a0e1
	orr      r3, r1, r3, asr #8       ; 0205402C 433481e1
	orr      r1, r0, ip, asr #8       ; 02054030 4c1480e1
	lsl      r0, r3, #0x10            ; 02054034 0308a0e1
	lsl      r1, r1, #0x10            ; 02054038 0118a0e1
	lsr      r3, r0, #0x10            ; 0205403C 2038a0e1
	lsr      r0, r1, #0x10            ; 02054040 2108a0e1
	ldr      r1, [r2, #0x50]          ; 02054044 501092e5
	orr      r0, r0, r3, lsl #16      ; 02054048 030880e1
	cmp      r1, r0                   ; 0205404C 000051e1
	bne      .loc_0205408C            ; 02054050 0d00001a
	ldrh     ip, [r4, #0xe]           ; 02054054 bec0d4e1
	ldrh     r3, [r4, #0xc]           ; 02054058 bc30d4e1
	sub      r0, r4, #8               ; 0205405C 080044e2
	lsl      r1, ip, #8               ; 02054060 0c14a0e1
	lsl      r2, r3, #8               ; 02054064 0324a0e1
	orr      r3, r2, r3, asr #8       ; 02054068 433482e1
	orr      r2, r1, ip, asr #8       ; 0205406C 4c2481e1
	lsl      r1, r3, #0x10            ; 02054070 0318a0e1
	lsl      r2, r2, #0x10            ; 02054074 0228a0e1
	lsr      r3, r1, #0x10            ; 02054078 2138a0e1
	lsr      r1, r2, #0x10            ; 0205407C 2218a0e1
	orr      r1, r1, r3, lsl #16      ; 02054080 031881e1
	mov      r2, #1                   ; 02054084 0120a0e3
	bl       Timer_0205186C           ; 02054088 f7f5ffeb
.loc_0205408C:
	add      r1, sp, #0               ; 0205408C 00108de2
	mov      r0, r4                   ; 02054090 0400a0e1
	bl       Timer_02053C7C           ; 02054094 f8feffeb
	movs     r4, r0                   ; 02054098 0040b0e1
	popeq    {r3, r4, r5, r6, r7, pc} ; 0205409C f880bd08
	ldrh     r2, [r4, #2]             ; 020540A0 b220d4e1
	ldrb     r3, [r4]                 ; 020540A4 0030d4e5
	ldrb     ip, [r4, #9]             ; 020540A8 09c0d4e5
	lsl      r1, r2, #8               ; 020540AC 0214a0e1
	orr      r1, r1, r2, asr #8       ; 020540B0 421481e1
	lsl      r1, r1, #0x10            ; 020540B4 0118a0e1
	lsl      r3, r3, #0x1c            ; 020540B8 033ea0e1
	lsr      r2, r1, #0x10            ; 020540BC 2128a0e1
	cmp      ip, #0x11                ; 020540C0 11005ce3
	add      r1, r4, r3, lsr #26      ; 020540C4 231d84e0
	sub      r2, r2, r3, lsr #26      ; 020540C8 232d42e0
	bne      .loc_020540D8            ; 020540CC 0100001a
	bl       Sub_02053A68             ; 020540D0 64feffeb
	b        .loc_02054104            ; 020540D4 0a0000ea
.loc_020540D8:
	ldr      r3, [pc, #0x48]          ; 020540D8 48309fe5
	ldr      r3, [r3, #0x50]          ; 020540DC 503093e5
	cmp      r3, #0                   ; 020540E0 000053e3
	beq      .loc_02054104            ; 020540E4 0600000a
	cmp      ip, #1                   ; 020540E8 01005ce3
	bne      .loc_020540F8            ; 020540EC 0100001a
	bl       Sub_02052858             ; 020540F0 d8f9ffeb
	b        .loc_02054104            ; 020540F4 020000ea
.loc_020540F8:
	cmp      ip, #6                   ; 020540F8 06005ce3
	bne      .loc_02054104            ; 020540FC 0000001a
	bl       Sub_02053934             ; 02054100 0bfeffeb
.loc_02054104:
	ldr      r0, [sp]                 ; 02054104 00009de5
	cmp      r0, #0                   ; 02054108 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 0205410C f880bd08
	ldr      r1, [pc, #0x10]          ; 02054110 10109fe5
	sub      r0, r4, #0xe             ; 02054114 0e0044e2
	ldr      r1, [r1, #0x44]          ; 02054118 441091e5
	blx      r1                       ; 0205411C 31ff2fe1
	pop      {r3, r4, r5, r6, r7, pc} ; 02054120 f880bde8
	.word    0x0000FFFF          ; 02054124
	.word    0x02164F88          ; 02054128


Timer_0205412C::
; Contains a loop
; arm at 0x0205412C, 0x70 bytes, class: timer
; calls: Sub_020514F0, Timer_02053F48, Timer_020524DC, Sub_020515BC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0205412C 38402de9
	ldr      r5, [pc, #0x60]          ; 02054130 60509fe5
	add      r4, sp, #0               ; 02054134 00408de2
.loc_02054138:
	mov      r0, r4                   ; 02054138 0400a0e1
	bl       Sub_020514F0             ; 0205413C ebf4ffeb
	ldr      r3, [sp]                 ; 02054140 00309de5
	cmp      r3, #0x22                ; 02054144 220053e3
	bls      .loc_02054190            ; 02054148 1000009a
	ldrh     r2, [r0, #0xc]           ; 0205414C bc20d0e1
	lsl      r1, r2, #8               ; 02054150 0214a0e1
	orr      r1, r1, r2, asr #8       ; 02054154 421481e1
	lsl      r1, r1, #0x10            ; 02054158 0118a0e1
	lsr      r1, r1, #0x10            ; 0205415C 2118a0e1
	cmp      r1, #0x800               ; 02054160 020b51e3
	beq      .loc_02054174            ; 02054164 0200000a
	cmp      r1, r5                   ; 02054168 050051e1
	beq      .loc_02054184            ; 0205416C 0400000a
	b        .loc_02054190            ; 02054170 060000ea
.loc_02054174:
	add      r0, r0, #0xe             ; 02054174 0e0080e2
	sub      r1, r3, #0xe             ; 02054178 0e1043e2
	bl       Timer_02053F48           ; 0205417C 71ffffeb
	b        .loc_02054190            ; 02054180 020000ea
.loc_02054184:
	add      r0, r0, #0xe             ; 02054184 0e0080e2
	sub      r1, r3, #0xe             ; 02054188 0e1043e2
	bl       Timer_020524DC           ; 0205418C d2f8ffeb
.loc_02054190:
	bl       Sub_020515BC             ; 02054190 09f5ffeb
	b        .loc_02054138            ; 02054194 e7ffffea
	.word    0x00000806          ; 02054198


Memcpy_0205419C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0205419C, 0xA8 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0205419C f0412de9
	; ptr 0x0215C1E0
	ldr      r0, [pc, #0x90]          ; 020541A0 90009fe5
	ldr      r2, [pc, #0x90]          ; 020541A4 90209fe5
	ldr      r0, [r0, #8]             ; 020541A8 080090e5
	ldr      r1, [pc, #0x8c]          ; 020541AC 8c109fe5
	mov      r4, #0x400               ; 020541B0 014ba0e3
	mov      r3, #1                   ; 020541B4 0130a0e3
	mov      r5, #0                   ; 020541B8 0050a0e3
.loc_020541BC:
	ldrh     ip, [r2, #6]             ; 020541BC b6c0d2e1
	mov      r6, r5                   ; 020541C0 0560a0e1
	add      ip, ip, #1               ; 020541C4 01c08ce2
	strh     ip, [r2, #6]             ; 020541C8 b6c0c2e1
	ldrh     ip, [r2, #6]             ; 020541CC b6c0d2e1
	cmp      ip, #0x400               ; 020541D0 010b5ce3
	blo      .loc_020541E0            ; 020541D4 0100003a
	cmp      ip, r1                   ; 020541D8 01005ce1
	blo      .loc_020541E4            ; 020541DC 0000003a
.loc_020541E0:
	strh     r4, [r2, #6]             ; 020541E0 b640c2e1
.loc_020541E4:
	mov      r7, r0                   ; 020541E4 0070a0e1
	cmp      r0, #0                   ; 020541E8 000050e3
	beq      .loc_02054224            ; 020541EC 0c00000a
	ldrh     r8, [r2, #6]             ; 020541F0 b680d2e1
.loc_020541F4:
	ldr      lr, [r7, #0xa4]          ; 020541F4 a4e097e5
	cmp      lr, #0                   ; 020541F8 00005ee3
	ldrne    ip, [lr]                 ; 020541FC 00c09e15
	cmpne    ip, #0                   ; 02054200 00005c13
	beq      .loc_02054218            ; 02054204 0300000a
	ldrh     ip, [lr, #0xa]           ; 02054208 bac0dee1
	cmp      ip, r8                   ; 0205420C 08005ce1
	moveq    r6, r3                   ; 02054210 0360a001
	beq      .loc_02054224            ; 02054214 0200000a
.loc_02054218:
	ldr      r7, [r7, #0x68]          ; 02054218 687097e5
	cmp      r7, #0                   ; 0205421C 000057e3
	bne      .loc_020541F4            ; 02054220 f3ffff1a
.loc_02054224:
	cmp      r6, #0                   ; 02054224 000056e3
	bne      .loc_020541BC            ; 02054228 e3ffff1a
	ldr      r0, [pc, #8]             ; 0205422C 08009fe5
	ldrh     r0, [r0, #6]             ; 02054230 b600d0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 02054234 f081bde8
	.word    0x0215C1E0          ; 02054238
	.word    0x02164F88          ; 0205423C
	.word    0x00001388          ; 02054240


Sub_02054244::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02054244, 0x44 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02054244 08402de9
	ldr      r1, [pc, #0x34]          ; 02054248 34109fe5
	ldr      ip, [r1, #0x80]          ; 0205424C 80c091e5
	ldr      r0, [r1, #0x78]          ; 02054250 780091e5
	ldr      r2, [r1, #0x7c]          ; 02054254 7c2091e5
	umull    lr, r3, ip, r0           ; 02054258 9ce083e0
	mla      r3, ip, r2, r3           ; 0205425C 9c3223e0
	ldr      r2, [r1, #0x84]          ; 02054260 842091e5
	ldr      ip, [r1, #0x88]          ; 02054264 88c091e5
	mla      r3, r2, r0, r3           ; 02054268 923023e0
	ldr      r0, [r1, #0x8c]          ; 0205426C 8c0091e5
	adds     r2, ip, lr               ; 02054270 0e209ce0
	str      r2, [r1, #0x78]          ; 02054274 782081e5
	adc      r0, r0, r3               ; 02054278 0300a0e0
	str      r0, [r1, #0x7c]          ; 0205427C 7c0081e5
	pop      {r3, pc}                 ; 02054280 0880bde8
	.word    0x02164F88          ; 02054284


Sub_02054288::
; Leaf function (calls nothing)
; arm at 0x02054288, 0x14 bytes
; called from 4 known site(s)
	.arm
	; ptr 0x0215C1E0
	ldr      r1, [pc, #8]             ; 02054288 08109fe5
	ldr      r1, [r1, #4]             ; 0205428C 041091e5
	str      r0, [r1, #0xa4]          ; 02054290 a40081e5
	bx       lr                       ; 02054294 1eff2fe1
	.word    0x0215C1E0          ; 02054298


Sub_0205429C::
; Leaf function (calls nothing)
; arm at 0x0205429C, 0x18 bytes
; called from 4 known site(s)
	.arm
	; ptr 0x0215C1E0
	ldr      r0, [pc, #0xc]           ; 0205429C 0c009fe5
	mov      r1, #0                   ; 020542A0 0010a0e3
	ldr      r0, [r0, #4]             ; 020542A4 040090e5
	str      r1, [r0, #0xa4]          ; 020542A8 a41080e5
	bx       lr                       ; 020542AC 1eff2fe1
	.word    0x0215C1E0          ; 020542B0


Sub_020542B4::
; Leaf function (calls nothing)
; arm at 0x020542B4, 0x28 bytes
; called from 5 known site(s)
	.arm
	; ptr 0x0215C1E0
	ldr      r0, [pc, #0x1c]          ; 020542B4 1c009fe5
	ldr      r0, [r0, #4]             ; 020542B8 040090e5
	ldr      r1, [r0, #0xa4]          ; 020542BC a41090e5
	cmp      r1, #0                   ; 020542C0 000051e3
	movne    r0, #0xa                 ; 020542C4 0a00a013
	strbne   r0, [r1, #8]             ; 020542C8 0800c115
	movne    r0, #0                   ; 020542CC 0000a013
	strne    r0, [r1, #0x50]          ; 020542D0 50008115
	bx       lr                       ; 020542D4 1eff2fe1
	.word    0x0215C1E0          ; 020542D8


Sub_020542DC::
; General logic (not yet identified)
; arm at 0x020542DC, 0x60 bytes
; calls: Memcpy_0205419C
; called from 7 known site(s)
	.arm
	push     {r4, lr}                 ; 020542DC 10402de9
	; ptr 0x0215C1E0
	ldr      r3, [pc, #0x48]          ; 020542E0 48309fe5
	ldr      r3, [r3, #4]             ; 020542E4 043093e5
	ldr      r4, [r3, #0xa4]          ; 020542E8 a44093e5
	cmp      r4, #0                   ; 020542EC 000054e3
	popeq    {r4, pc}                 ; 020542F0 1080bd08
	ldr      r3, [pc, #0x38]          ; 020542F4 38309fe5
	cmp      r2, r3                   ; 020542F8 030052e1
	ldreq    r2, [pc, #0x34]          ; 020542FC 34209f05
	ldreq    r2, [r2, #0x50]          ; 02054300 50209205
	cmp      r0, #0                   ; 02054304 000050e3
	strh     r1, [r4, #0x1a]          ; 02054308 ba11c4e1
	ldrh     r1, [r4, #0x1a]          ; 0205430C ba11d4e1
	strh     r1, [r4, #0x18]          ; 02054310 b811c4e1
	str      r2, [r4, #0x20]          ; 02054314 202084e5
	str      r2, [r4, #0x1c]          ; 02054318 1c2084e5
	strhne   r0, [r4, #0xa]           ; 0205431C ba00c411
	popne    {r4, pc}                 ; 02054320 1080bd18
	bl       Memcpy_0205419C          ; 02054324 9cffffeb
	strh     r0, [r4, #0xa]           ; 02054328 ba00c4e1
	pop      {r4, pc}                 ; 0205432C 1080bde8
	.word    0x0215C1E0          ; 02054330
	.word    0x7F000001          ; 02054334
	.word    0x02164F88          ; 02054338


Sub_0205433C::
; General logic (not yet identified)
; arm at 0x0205433C, 0x4C bytes
; calls: MiCpuFill8
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0205433C 38402de9
	; ptr 0x0215C1E0
	ldr      r0, [pc, #0x3c]          ; 02054340 3c009fe5
	ldr      r0, [r0, #4]             ; 02054344 040090e5
	ldr      r5, [r0, #0xa4]          ; 02054348 a45090e5
	cmp      r5, #0                   ; 0205434C 000055e3
	popeq    {r3, r4, r5, pc}         ; 02054350 3880bd08
	mov      r4, #0                   ; 02054354 0040a0e3
	str      r0, [r5]                 ; 02054358 000085e5
	strb     r4, [r5, #8]             ; 0205435C 0840c5e5
	mov      r1, r4                   ; 02054360 0410a0e1
	str      r4, [r5, #0x50]          ; 02054364 504085e5
	add      r0, r5, #0x70            ; 02054368 700085e2
	mov      r2, #0x30                ; 0205436C 3020a0e3
	bl       MiCpuFill8               ; 02054370 04cffeeb
	str      r4, [r5, #0x6c]          ; 02054374 6c4085e5
	str      r4, [r5, #0x44]          ; 02054378 444085e5
	strb     r4, [r5, #0x33]          ; 0205437C 3340c5e5
	pop      {r3, r4, r5, pc}         ; 02054380 3880bde8
	.word    0x0215C1E0          ; 02054384


Sub_02054388::
; Leaf function (calls nothing)
; arm at 0x02054388, 0x20 bytes
; called from 6 known site(s)
	.arm
	; ptr 0x0215C1E0
	ldr      r0, [pc, #0x14]          ; 02054388 14009fe5
	ldr      r0, [r0, #4]             ; 0205438C 040090e5
	ldr      r1, [r0, #0xa4]          ; 02054390 a41090e5
	cmp      r1, #0                   ; 02054394 000051e3
	movne    r0, #0                   ; 02054398 0000a013
	strne    r0, [r1]                 ; 0205439C 00008115
	bx       lr                       ; 020543A0 1eff2fe1
	.word    0x0215C1E0          ; 020543A4


Sub_020543A8::
; Leaf function (calls nothing)
; arm at 0x020543A8, 0x18 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0215C1E0
	ldr      r1, [pc, #0xc]           ; 020543A8 0c109fe5
	ldr      r1, [r1, #4]             ; 020543AC 041091e5
	ldr      r1, [r1, #0xa4]          ; 020543B0 a41091e5
	str      r1, [r0, #0xa4]          ; 020543B4 a41080e5
	bx       lr                       ; 020543B8 1eff2fe1
	.word    0x0215C1E0          ; 020543BC


Sub_020543C0::
; Leaf function (calls nothing)
; arm at 0x020543C0, 0x1C bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0215C1E0
	ldr      r1, [pc, #0x10]          ; 020543C0 10109fe5
	ldr      r1, [r1, #4]             ; 020543C4 041091e5
	ldr      r1, [r1, #0xa4]          ; 020543C8 a41091e5
	cmp      r1, #0                   ; 020543CC 000051e3
	strne    r0, [r1, #0x44]          ; 020543D0 44008115
	bx       lr                       ; 020543D4 1eff2fe1
	.word    0x0215C1E0          ; 020543D8


Sub_020543DC::
; Contains a loop
; arm at 0x020543DC, 0xB0 bytes
; calls: Sub_02054244, OsGetTick, Sub_02052C1C, OsDisableIrq, Sub_020056AC, OsRestoreIrq
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020543DC f84f2de9
	mov      sl, r0                   ; 020543E0 00a0a0e1
	bl       Sub_02054244             ; 020543E4 96ffffeb
	mov      r7, #0                   ; 020543E8 0070a0e3
	ldr      r4, [pc, #0x94]          ; 020543EC 94409fe5
	mov      r8, r0                   ; 020543F0 0080a0e1
	mov      r5, #1                   ; 020543F4 0150a0e3
	mov      fp, r7                   ; 020543F8 07b0a0e1
	mov      r6, #2                   ; 020543FC 0260a0e3
.loc_02054400:
	str      r8, [sl, #0x34]          ; 02054400 34808ae5
	strb     r6, [sl, #8]             ; 02054404 0860cae5
	bl       OsGetTick                ; 02054408 8bc9feeb
	lsr      r2, r0, #0x10            ; 0205440C 2028a0e1
	orr      r2, r2, r1, lsl #16      ; 02054410 012882e1
	mov      r0, sl                   ; 02054414 0a00a0e1
	mov      r1, r6                   ; 02054418 0610a0e1
	str      r2, [sl, #0x10]          ; 0205441C 10208ae5
	bl       Sub_02052C1C             ; 02054420 fdf9ffeb
	bl       OsDisableIrq             ; 02054424 b2cbfeeb
	ldrb     r1, [sl, #8]             ; 02054428 0810dae5
	mov      sb, r0                   ; 0205442C 0090a0e1
	cmp      r1, #2                   ; 02054430 020051e3
	bne      .loc_02054450            ; 02054434 0500001a
	ldr      r0, [r4, #0x50]          ; 02054438 500094e5
	cmp      r0, #0                   ; 0205443C 000050e3
	beq      .loc_02054450            ; 02054440 0200000a
	mov      r0, fp                   ; 02054444 0b00a0e1
	str      r5, [sl, #4]             ; 02054448 04508ae5
	bl       Sub_020056AC             ; 0205444C 96c4feeb
.loc_02054450:
	mov      r0, sb                   ; 02054450 0900a0e1
	bl       OsRestoreIrq             ; 02054454 abcbfeeb
	ldrb     r0, [sl, #8]             ; 02054458 0800dae5
	cmp      r0, #4                   ; 0205445C 040050e3
	moveq    r0, #0                   ; 02054460 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02054464 f88fbd08
	ldr      r0, [r4, #0x50]          ; 02054468 500094e5
	cmp      r0, #0                   ; 0205446C 000050e3
	beq      .loc_02054480            ; 02054470 0200000a
	add      r7, r7, #1               ; 02054474 017087e2
	cmp      r7, #3                   ; 02054478 030057e3
	blo      .loc_02054400            ; 0205447C dfffff3a
.loc_02054480:
	mov      r0, #1                   ; 02054480 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02054484 f88fbde8
	.word    0x02164F88          ; 02054488


Sub_0205448C::
; General logic (not yet identified)
; arm at 0x0205448C, 0x40 bytes
; calls: Sub_02076A08, Sub_020543DC
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0205448C 08402de9
	; ptr 0x0215C1E0
	ldr      r0, [pc, #0x30]          ; 02054490 30009fe5
	ldr      r0, [r0, #4]             ; 02054494 040090e5
	ldr      r0, [r0, #0xa4]          ; 02054498 a40090e5
	cmp      r0, #0                   ; 0205449C 000050e3
	beq      .loc_020544C0            ; 020544A0 0600000a
	ldrb     r1, [r0, #9]             ; 020544A4 0910d0e5
	cmp      r1, #0                   ; 020544A8 000051e3
	beq      .loc_020544B8            ; 020544AC 0100000a
	bl       Sub_02076A08             ; 020544B0 548900eb
	pop      {r3, pc}                 ; 020544B4 0880bde8
.loc_020544B8:
	bl       Sub_020543DC             ; 020544B8 c7ffffeb
	pop      {r3, pc}                 ; 020544BC 0880bde8
.loc_020544C0:
	mov      r0, #1                   ; 020544C0 0100a0e3
	pop      {r3, pc}                 ; 020544C4 0880bde8
	.word    0x0215C1E0          ; 020544C8


Sub_020544CC::
; General logic (not yet identified)
; arm at 0x020544CC, 0x60 bytes
; calls: Sub_020057D4, OsDisableIrq, OsRestoreIrq, Thunk_02052D08, Timer_02052C78
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020544CC 10402de9
	mov      r4, r0                   ; 020544D0 0040a0e1
	bl       Sub_020057D4             ; 020544D4 bec4feeb
	bl       OsDisableIrq             ; 020544D8 85cbfeeb
	ldrb     r2, [r4, #8]             ; 020544DC 0820d4e5
	add      r1, r2, #0xfd            ; 020544E0 fd1082e2
	and      r1, r1, #0xff            ; 020544E4 ff1001e2
	cmp      r1, #1                   ; 020544E8 010051e3
	bhi      .loc_02054508            ; 020544EC 0500008a
	mov      r1, #7                   ; 020544F0 0710a0e3
	strb     r1, [r4, #8]             ; 020544F4 0810c4e5
	bl       OsRestoreIrq             ; 020544F8 82cbfeeb
	mov      r0, r4                   ; 020544FC 0400a0e1
	bl       Thunk_02052D08           ; 02054500 00faffeb
	pop      {r4, pc}                 ; 02054504 1080bde8
.loc_02054508:
	cmp      r2, #0                   ; 02054508 000052e3
	beq      .loc_02054524            ; 0205450C 0400000a
	bl       OsRestoreIrq             ; 02054510 7ccbfeeb
	mov      r0, r4                   ; 02054514 0400a0e1
	mov      r1, #2                   ; 02054518 0210a0e3
	bl       Timer_02052C78           ; 0205451C d5f9ffeb
	pop      {r4, pc}                 ; 02054520 1080bde8
.loc_02054524:
	bl       OsRestoreIrq             ; 02054524 77cbfeeb
	pop      {r4, pc}                 ; 02054528 1080bde8


Timer_0205452C::
; General logic (not yet identified)
; arm at 0x0205452C, 0x3C bytes, class: timer
; calls: Timer_02076E78, Sub_020544CC
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 0205452C 10402de9
	; ptr 0x0215C1E0
	ldr      r0, [pc, #0x2c]          ; 02054530 2c009fe5
	ldr      r0, [r0, #4]             ; 02054534 040090e5
	ldr      r4, [r0, #0xa4]          ; 02054538 a44090e5
	cmp      r4, #0                   ; 0205453C 000054e3
	popeq    {r4, pc}                 ; 02054540 1080bd08
	ldrb     r0, [r4, #9]             ; 02054544 0900d4e5
	cmp      r0, #0                   ; 02054548 000050e3
	beq      .loc_02054558            ; 0205454C 0100000a
	mov      r0, r4                   ; 02054550 0400a0e1
	bl       Timer_02076E78           ; 02054554 478a00eb
.loc_02054558:
	mov      r0, r4                   ; 02054558 0400a0e1
	bl       Sub_020544CC             ; 0205455C daffffeb
	pop      {r4, pc}                 ; 02054560 1080bde8
	.word    0x0215C1E0          ; 02054564


Timer_02054568::
; Contains a loop
; arm at 0x02054568, 0x88 bytes, class: timer
; calls: Sub_02076EFC, OsGetTick, Sub_02050C04
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02054568 70402de9
	; ptr 0x0215C1E0
	ldr      r0, [pc, #0x74]          ; 0205456C 74009fe5
	ldr      r0, [r0, #4]             ; 02054570 040090e5
	ldr      r4, [r0, #0xa4]          ; 02054574 a44090e5
	cmp      r4, #0                   ; 02054578 000054e3
	popeq    {r4, r5, r6, pc}         ; 0205457C 7080bd08
	ldrb     r0, [r4, #9]             ; 02054580 0900d4e5
	cmp      r0, #0                   ; 02054584 000050e3
	beq      .loc_02054594            ; 02054588 0100000a
	mov      r0, r4                   ; 0205458C 0400a0e1
	bl       Sub_02076EFC             ; 02054590 598a00eb
.loc_02054594:
	bl       OsGetTick                ; 02054594 28c9feeb
	lsr      r6, r0, #0x10            ; 02054598 2068a0e1
	orr      r6, r6, r1, lsl #16      ; 0205459C 016886e1
	ldr      r5, [pc, #0x44]          ; 020545A0 44509fe5
	b        .loc_020545AC            ; 020545A4 000000ea
.loc_020545A8:
	bl       Sub_02050C04             ; 020545A8 95f1ffeb
.loc_020545AC:
	ldr      r0, [r5, #0x18]          ; 020545AC 180095e5
	blx      r0                       ; 020545B0 30ff2fe1
	cmp      r0, #0                   ; 020545B4 000050e3
	ldrbne   r0, [r4, #8]             ; 020545B8 0800d415
	cmpne    r0, #0                   ; 020545BC 00005013
	beq      .loc_020545DC            ; 020545C0 0500000a
	bl       OsGetTick                ; 020545C4 1cc9feeb
	lsr      r0, r0, #0x10            ; 020545C8 2008a0e1
	orr      r0, r0, r1, lsl #16      ; 020545CC 010880e1
	sub      r0, r0, r6               ; 020545D0 060040e0
	cmp      r0, #0x27                ; 020545D4 270050e3
	blt      .loc_020545A8            ; 020545D8 f2ffffba
.loc_020545DC:
	mov      r0, #0                   ; 020545DC 0000a0e3
	strb     r0, [r4, #8]             ; 020545E0 0800c4e5
	pop      {r4, r5, r6, pc}         ; 020545E4 7080bde8
	.word    0x0215C1E0          ; 020545E8
	.word    0x02164F88          ; 020545EC


Sub_020545F0::
; Contains a loop
; arm at 0x020545F0, 0x54 bytes
; calls: OsDisableIrq, Sub_020056AC, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020545F0 f8432de9
	mov      r8, r1                   ; 020545F4 0180a0e1
	mov      sb, r0                   ; 020545F8 0090a0e1
	bl       OsDisableIrq             ; 020545FC 3ccbfeeb
	ldr      r6, [r8, #0x50]          ; 02054600 506098e5
	mov      r7, r0                   ; 02054604 0070a0e1
	cmp      r6, #0                   ; 02054608 000056e3
	bne      .loc_02054630            ; 0205460C 0700001a
	mov      r5, #3                   ; 02054610 0350a0e3
	mov      r4, #0                   ; 02054614 0040a0e3
.loc_02054618:
	mov      r0, r4                   ; 02054618 0400a0e1
	str      r5, [r8, #4]             ; 0205461C 045088e5
	bl       Sub_020056AC             ; 02054620 21c4feeb
	ldr      r6, [r8, #0x50]          ; 02054624 506098e5
	cmp      r6, #0                   ; 02054628 000056e3
	beq      .loc_02054618            ; 0205462C f9ffff0a
.loc_02054630:
	mov      r0, r7                   ; 02054630 0700a0e1
	bl       OsRestoreIrq             ; 02054634 33cbfeeb
	str      r6, [sb]                 ; 02054638 006089e5
	ldr      r0, [r8, #0x4c]          ; 0205463C 4c0098e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02054640 f883bde8


Sub_02054644::
; Contains a loop
; arm at 0x02054644, 0x98 bytes
; calls: Timer_02052C78, OsDisableIrq, Sub_020056AC, OsRestoreIrq, Sub_020057D4
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02054644 f0412de9
	mov      r4, r1                   ; 02054648 0140a0e1
	ldrb     r1, [r4, #8]             ; 0205464C 0810d4e5
	mov      r5, r0                   ; 02054650 0050a0e1
	cmp      r1, #4                   ; 02054654 040051e3
	bne      .loc_02054668            ; 02054658 0200001a
	mov      r0, r4                   ; 0205465C 0400a0e1
	mov      r1, #1                   ; 02054660 0110a0e3
	bl       Timer_02052C78           ; 02054664 83f9ffeb
.loc_02054668:
	ldr      r0, [r4, #0x50]          ; 02054668 500094e5
	cmp      r0, #0                   ; 0205466C 000050e3
	ldrbeq   r0, [r4, #8]             ; 02054670 0800d405
	cmpeq    r0, #4                   ; 02054674 04005003
	bne      .loc_020546C0            ; 02054678 1000001a
	bl       OsDisableIrq             ; 0205467C 1ccbfeeb
	mov      r8, r0                   ; 02054680 0080a0e1
	mov      r7, #2                   ; 02054684 0270a0e3
	mov      r6, #0                   ; 02054688 0060a0e3
	b        .loc_0205469C            ; 0205468C 020000ea
.loc_02054690:
	mov      r0, r6                   ; 02054690 0600a0e1
	str      r7, [r4, #4]             ; 02054694 047084e5
	bl       Sub_020056AC             ; 02054698 03c4feeb
.loc_0205469C:
	ldr      r0, [r4, #0x50]          ; 0205469C 500094e5
	cmp      r0, #0                   ; 020546A0 000050e3
	bne      .loc_020546B4            ; 020546A4 0200001a
	ldrb     r0, [r4, #8]             ; 020546A8 0800d4e5
	cmp      r0, #4                   ; 020546AC 040050e3
	beq      .loc_02054690            ; 020546B0 f6ffff0a
.loc_020546B4:
	mov      r0, r8                   ; 020546B4 0800a0e1
	bl       OsRestoreIrq             ; 020546B8 12cbfeeb
	b        .loc_020546C4            ; 020546BC 000000ea
.loc_020546C0:
	bl       Sub_020057D4             ; 020546C0 43c4feeb
.loc_020546C4:
	ldr      r0, [r4, #0x50]          ; 020546C4 500094e5
	str      r0, [r5]                 ; 020546C8 000085e5
	cmp      r0, #0                   ; 020546CC 000050e3
	ldrne    r0, [r4, #0x4c]          ; 020546D0 4c009415
	moveq    r0, #0                   ; 020546D4 0000a003
	pop      {r4, r5, r6, r7, r8, pc} ; 020546D8 f081bde8


Sub_020546DC::
; General logic (not yet identified)
; arm at 0x020546DC, 0x64 bytes
; calls: Sub_020545F0, Sub_02076A5C, Sub_02054644
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 020546DC 08402de9
	; ptr 0x0215C1E0
	ldr      r1, [pc, #0x54]          ; 020546E0 54109fe5
	ldr      r1, [r1, #4]             ; 020546E4 041091e5
	ldr      r1, [r1, #0xa4]          ; 020546E8 a41091e5
	cmp      r1, #0                   ; 020546EC 000051e3
	beq      .loc_0205472C            ; 020546F0 0d00000a
	ldrb     r2, [r1, #8]             ; 020546F4 0820d1e5
	add      r2, r2, #0xf6            ; 020546F8 f62082e2
	and      r2, r2, #0xff            ; 020546FC ff2002e2
	cmp      r2, #1                   ; 02054700 010052e3
	bhi      .loc_02054710            ; 02054704 0100008a
	bl       Sub_020545F0             ; 02054708 b8ffffeb
	pop      {r3, pc}                 ; 0205470C 0880bde8
.loc_02054710:
	ldrb     r2, [r1, #9]             ; 02054710 0920d1e5
	cmp      r2, #0                   ; 02054714 000052e3
	beq      .loc_02054724            ; 02054718 0100000a
	bl       Sub_02076A5C             ; 0205471C ce8800eb
	pop      {r3, pc}                 ; 02054720 0880bde8
.loc_02054724:
	bl       Sub_02054644             ; 02054724 c6ffffeb
	pop      {r3, pc}                 ; 02054728 0880bde8
.loc_0205472C:
	mov      r1, #0                   ; 0205472C 0010a0e3
	str      r1, [r0]                 ; 02054730 001080e5
	mov      r0, r1                   ; 02054734 0100a0e1
	pop      {r3, pc}                 ; 02054738 0880bde8
	.word    0x0215C1E0          ; 0205473C


Sub_02054740::
; Uses multiply instructions
; Contains a loop
; arm at 0x02054740, 0x150 bytes
; calls: OsDisableIrq, Sub_02008550, MiCpuFill8, CacheMpu_020076A4, OsRestoreIrq, Timer_02052C78
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02054740 f8432de9
	mov      r7, r1                   ; 02054744 0170a0e1
	mov      sb, r0                   ; 02054748 0090a0e1
	mov      r8, #0                   ; 0205474C 0080a0e3
	bl       OsDisableIrq             ; 02054750 e7cafeeb
	ldr      r6, [r7, #0x50]          ; 02054754 506097e5
	ldr      r1, [r7, #0x48]          ; 02054758 481097e5
	mov      r4, r0                   ; 0205475C 0040a0e1
	cmp      r6, r1                   ; 02054760 010056e1
	mov      r5, r8                   ; 02054764 0850a0e1
	bne      .loc_02054774            ; 02054768 0100001a
	cmp      sb, #0                   ; 0205476C 000059e3
	movne    r5, #1                   ; 02054770 0150a013
.loc_02054774:
	cmp      sb, r6                   ; 02054774 060059e1
	strhs    r8, [r7, #0x50]          ; 02054778 50808725
	bhs      .loc_02054794            ; 0205477C 0400002a
	ldr      r1, [r7, #0x4c]          ; 02054780 4c1097e5
	sub      r2, r6, sb               ; 02054784 092046e0
	add      r0, r1, sb               ; 02054788 090081e0
	str      r2, [r7, #0x50]          ; 0205478C 502087e5
	bl       Sub_02008550             ; 02054790 6ecffeeb
.loc_02054794:
	ldr      r2, [r7, #0x70]          ; 02054794 702097e5
	cmp      r2, #0                   ; 02054798 000052e3
	beq      .loc_02054854            ; 0205479C 2c00000a
	ldr      r0, [r7, #0x50]          ; 020547A0 500097e5
	subs     r6, r6, r0               ; 020547A4 006056e0
	beq      .loc_02054854            ; 020547A8 2900000a
	mov      r3, #0                   ; 020547AC 0030a0e3
	mov      r0, #0xc                 ; 020547B0 0c00a0e3
	b        .loc_020547BC            ; 020547B4 000000ea
.loc_020547B8:
	add      r3, r3, #1               ; 020547B8 013083e2
.loc_020547BC:
	cmp      r3, #4                   ; 020547BC 040053e3
	bge      .loc_020547D4            ; 020547C0 030000aa
	mla      r1, r3, r0, r7           ; 020547C4 937021e0
	ldr      r1, [r1, #0x70]          ; 020547C8 701091e5
	cmp      r1, #0                   ; 020547CC 000051e3
	bne      .loc_020547B8            ; 020547D0 f8ffff1a
.loc_020547D4:
	cmp      r2, r6                   ; 020547D4 060052e1
	bls      .loc_02054840            ; 020547D8 1800009a
	sub      r1, r3, #1               ; 020547DC 011043e2
	mov      r0, #0xc                 ; 020547E0 0c00a0e3
	mla      r0, r1, r0, r7           ; 020547E4 917020e0
	ldr      ip, [r7, #0x4c]          ; 020547E8 4cc097e5
	ldr      r3, [r0, #0x70]          ; 020547EC 703090e5
	ldr      r1, [r0, #0x74]          ; 020547F0 741090e5
	add      r0, ip, r2               ; 020547F4 02008ce0
	add      r3, r3, r1               ; 020547F8 013083e0
	sub      r1, r0, r6               ; 020547FC 061040e0
	sub      r2, r3, r2               ; 02054800 022043e0
	bl       Sub_02008550             ; 02054804 51cffeeb
	mov      r3, #0                   ; 02054808 0030a0e3
	mov      r0, #0xc                 ; 0205480C 0c00a0e3
	b        .loc_02054824            ; 02054810 030000ea
.loc_02054814:
	ldr      r1, [r2, #0x70]          ; 02054814 701092e5
	add      r3, r3, #1               ; 02054818 013083e2
	sub      r1, r1, r6               ; 0205481C 061041e0
	str      r1, [r2, #0x70]          ; 02054820 701082e5
.loc_02054824:
	cmp      r3, #4                   ; 02054824 040053e3
	bge      .loc_02054854            ; 02054828 090000aa
	mla      r2, r3, r0, r7           ; 0205482C 937022e0
	ldr      r1, [r2, #0x70]          ; 02054830 701092e5
	cmp      r1, #0                   ; 02054834 000051e3
	bne      .loc_02054814            ; 02054838 f5ffff1a
	b        .loc_02054854            ; 0205483C 040000ea
.loc_02054840:
	add      r0, r7, #0x70            ; 02054840 700087e2
	mov      r1, #0                   ; 02054844 0010a0e3
	mov      r2, #0x30                ; 02054848 3020a0e3
	bl       MiCpuFill8               ; 0205484C cdcdfeeb
	bl       CacheMpu_020076A4        ; 02054850 93cbfeeb
.loc_02054854:
	mov      r0, r4                   ; 02054854 0400a0e1
	bl       OsRestoreIrq             ; 02054858 aacafeeb
	ldrb     r0, [r7, #8]             ; 0205485C 0800d7e5
	cmp      r0, #0xa                 ; 02054860 0a0050e3
	cmpne    r0, #0xb                 ; 02054864 0b005013
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02054868 f883bd08
	ldr      r0, [r7, #0x50]          ; 0205486C 500097e5
	cmp      r0, #0                   ; 02054870 000050e3
	beq      .loc_02054880            ; 02054874 0100000a
	cmp      r5, #0                   ; 02054878 000055e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0205487C f883bd08
.loc_02054880:
	mov      r0, r7                   ; 02054880 0700a0e1
	mov      r1, #0                   ; 02054884 0010a0e3
	bl       Timer_02052C78           ; 02054888 faf8ffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0205488C f883bde8


Sub_02054890::
; General logic (not yet identified)
; arm at 0x02054890, 0x38 bytes
; calls: Sub_02076B34, Sub_02054740
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 02054890 08402de9
	; ptr 0x0215C1E0
	ldr      r1, [pc, #0x28]          ; 02054894 28109fe5
	ldr      r1, [r1, #4]             ; 02054898 041091e5
	ldr      r1, [r1, #0xa4]          ; 0205489C a41091e5
	cmp      r1, #0                   ; 020548A0 000051e3
	popeq    {r3, pc}                 ; 020548A4 0880bd08
	ldrb     r2, [r1, #9]             ; 020548A8 0920d1e5
	cmp      r2, #0                   ; 020548AC 000052e3
	beq      .loc_020548BC            ; 020548B0 0100000a
	bl       Sub_02076B34             ; 020548B4 9e8800eb
	pop      {r3, pc}                 ; 020548B8 0880bde8
.loc_020548BC:
	bl       Sub_02054740             ; 020548BC 9fffffeb
	pop      {r3, pc}                 ; 020548C0 0880bde8
	.word    0x0215C1E0          ; 020548C4


Sub_020548C8::
; Contains a loop
; arm at 0x020548C8, 0xC0 bytes
; calls: Sub_02051F88, Sub_020057D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020548C8 f84f2de9
	mov      r8, r2                   ; 020548CC 0280a0e1
	ldr      r6, [r8, #0x40]          ; 020548D0 406098e5
	movs     fp, r3                   ; 020548D4 03b0b0e1
	mov      sl, r0                   ; 020548D8 00a0a0e1
	movne    r5, #1                   ; 020548DC 0150a013
	lsl      r0, r6, #1               ; 020548E0 8600a0e1
	mov      sb, r1                   ; 020548E4 0190a0e1
	ldrheq   r5, [r8, #0x38]          ; 020548E8 b853d801
	add      r7, r0, #4               ; 020548EC 047080e2
	b        .loc_02054968            ; 020548F0 1c0000ea
.loc_020548F4:
	ldr      r0, [pc, #0x88]          ; 020548F4 88009fe5
	ldrh     r4, [r8, #0x3a]          ; 020548F8 ba43d8e1
	ldrh     r0, [r0, #4]             ; 020548FC b400d0e1
	ldr      r1, [r8, #0x40]          ; 02054900 401098e5
	cmp      r4, r5                   ; 02054904 050054e1
	movhs    r4, r5                   ; 02054908 0540a021
	cmp      r0, r4                   ; 0205490C 040050e1
	movlo    r4, r0                   ; 02054910 0040a031
	cmp      fp, #0                   ; 02054914 00005be3
	biceq    r4, r4, #1               ; 02054918 0140c403
	cmp      sb, r4                   ; 0205491C 040059e1
	sub      r0, r1, r6               ; 02054920 060041e0
	movlo    r4, sb                   ; 02054924 0940a031
	adds     r0, r7, r0               ; 02054928 000097e0
	moveq    r4, #0                   ; 0205492C 0040a003
	mov      r6, r1                   ; 02054930 0160a0e1
	sub      r7, r0, #1               ; 02054934 017040e2
	cmp      r4, #0                   ; 02054938 000054e3
	beq      .loc_0205497C            ; 0205493C 0e00000a
	mov      r0, sl                   ; 02054940 0a00a0e1
	mov      r1, r4                   ; 02054944 0410a0e1
	mov      r2, r8                   ; 02054948 0820a0e1
	mov      r3, #0x18                ; 0205494C 1830a0e3
	bl       Sub_02051F88             ; 02054950 8cf5ffeb
	mov      r4, r0                   ; 02054954 0040a0e1
	bl       Sub_020057D4             ; 02054958 9dc3feeb
	sub      r5, r5, r4               ; 0205495C 045045e0
	add      sl, sl, r4               ; 02054960 04a08ae0
	sub      sb, sb, r4               ; 02054964 049049e0
.loc_02054968:
	cmp      sb, #0                   ; 02054968 000059e3
	beq      .loc_0205497C            ; 0205496C 0200000a
	ldrb     r0, [r8, #8]             ; 02054970 0800d8e5
	cmp      r0, #4                   ; 02054974 040050e3
	beq      .loc_020548F4            ; 02054978 ddffff0a
.loc_0205497C:
	mov      r0, r4                   ; 0205497C 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02054980 f88fbde8
	.word    0x02164F88          ; 02054984


Sub_02054988::
; General logic (not yet identified)
; arm at 0x02054988, 0x3C bytes
; calls: Sub_020548C8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02054988 38402de9
	mov      r5, r2                   ; 0205498C 0250a0e1
	mov      r4, r3                   ; 02054990 0340a0e1
	ldr      r2, [sp, #0x10]          ; 02054994 10209de5
	ldr      r3, [sp, #0x14]          ; 02054998 14309de5
	bl       Sub_020548C8             ; 0205499C c9ffffeb
	cmp      r0, #0                   ; 020549A0 000050e3
	cmpne    r4, #0                   ; 020549A4 00005413
	popeq    {r3, r4, r5, pc}         ; 020549A8 3880bd08
	ldr      r2, [sp, #0x10]          ; 020549AC 10209de5
	mov      r0, r5                   ; 020549B0 0500a0e1
	mov      r1, r4                   ; 020549B4 0410a0e1
	mov      r3, #0                   ; 020549B8 0030a0e3
	bl       Sub_020548C8             ; 020549BC c1ffffeb
	pop      {r3, r4, r5, pc}         ; 020549C0 3880bde8

