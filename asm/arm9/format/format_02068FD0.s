; format/format_02068FD0.s  0x02068FD0-0x0206CEC4  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


Format_02068FD0::
; Contains a loop
; arm at 0x02068FD0, 0x98 bytes, class: format
; calls: Sub_02068F30, GameGetContext, Format_02049A20, Sub_020310B0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02068FD0 f8432de9
	sub      sp, sp, #0x98            ; 02068FD4 98d04de2
	mov      r8, r2                   ; 02068FD8 0280a0e1
	mov      r2, r3                   ; 02068FDC 0320a0e1
	add      r6, sp, #4               ; 02068FE0 04608de2
	mov      r4, r0                   ; 02068FE4 0040a0e1
	mov      sb, r1                   ; 02068FE8 0190a0e1
	ldr      r3, [sp, #0xb8]          ; 02068FEC b8309de5
	mov      r0, r6                   ; 02068FF0 0600a0e1
	mov      r1, r4                   ; 02068FF4 0410a0e1
	bl       Sub_02068F30             ; 02068FF8 ccffffeb
	mov      r7, #0                   ; 02068FFC 0070a0e3
	mov      r4, r7                   ; 02069000 0740a0e1
.loc_02069004:
	bl       GameGetContext           ; 02069004 621700eb
	mov      r5, r0                   ; 02069008 0050a0e1
	mov      r0, sb                   ; 0206900C 0900a0e1
	mov      r1, r4                   ; 02069010 0410a0e1
	mov      r2, r4                   ; 02069014 0420a0e1
	bl       Format_02049A20          ; 02069018 8082ffeb
	mov      r1, r0                   ; 0206901C 0010a0e1
	ldrb     r0, [sp, #0xd]           ; 02069020 0d00dde5
	mov      r2, r8                   ; 02069024 0820a0e1
	mov      r3, r6                   ; 02069028 0630a0e1
	add      r0, r0, #0x14            ; 0206902C 140080e2
	str      r0, [sp]                 ; 02069030 00008de5
	ldr      r0, [r5, #0x5e0]         ; 02069034 e00595e5
	bl       Sub_020310B0             ; 02069038 1c20ffeb
	cmp      r0, #0                   ; 0206903C 000050e3
	addeq    sp, sp, #0x98            ; 02069040 98d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02069044 f883bd08
	cmp      r0, #2                   ; 02069048 020050e3
	addne    sp, sp, #0x98            ; 0206904C 98d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02069050 f883bd18
	add      r7, r7, #1               ; 02069054 017087e2
	cmp      r7, #1                   ; 02069058 010057e3
	blt      .loc_02069004            ; 0206905C e8ffffba
	add      sp, sp, #0x98            ; 02069060 98d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02069064 f883bde8


Format_02069068::
; References strings: "%s%dv%s" | "GPCM"
; arm at 0x02069068, 0xA0 bytes, class: format
; calls: Sub_02004F8C, Strlen, MiCpuCopy8, Sub_02038518
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02069068 f8432de9
	sub      sp, sp, #0x208           ; 0206906C 82df4de2
	mov      r5, r2                   ; 02069070 0250a0e1
	mov      r2, #0x5a                ; 02069074 5a20a0e3
	mov      r4, r3                   ; 02069078 0340a0e1
	str      r2, [sp]                 ; 0206907C 00208de5
	; ptr 0x021515C4
	ldr      ip, [pc, #0x74]          ; 02069080 74c09fe5
	mov      r6, r1                   ; 02069084 0160a0e1
	add      r8, sp, #8               ; 02069088 08808de2
	mov      r7, r0                   ; 0206908C 0070a0e1
	; string "%s%dv%s"
	ldr      r2, [pc, #0x68]          ; 02069090 68209fe5
	; string "GPCM"
	ldr      r3, [pc, #0x68]          ; 02069094 68309fe5
	mov      r0, r8                   ; 02069098 0800a0e1
	mov      r1, #0x200               ; 0206909C 021ca0e3
	str      ip, [sp, #4]             ; 020690A0 04c08de5
	bl       Sub_02004F8C             ; 020690A4 b86ffeeb
	add      r1, sp, #9               ; 020690A8 09108de2
	strb     r6, [r8, r0]             ; 020690AC 0060c8e7
	mov      r8, #0                   ; 020690B0 0080a0e3
	strb     r8, [r1, r0]             ; 020690B4 0080c1e7
	cmp      r4, #0                   ; 020690B8 000054e3
	add      sb, r1, r0               ; 020690BC 009081e0
	beq      .loc_020690E4            ; 020690C0 0700000a
	mov      r0, r4                   ; 020690C4 0400a0e1
	bl       Strlen                   ; 020690C8 4ad6feeb
	mov      r6, r0                   ; 020690CC 0060a0e1
	mov      r0, r4                   ; 020690D0 0400a0e1
	mov      r1, sb                   ; 020690D4 0910a0e1
	mov      r2, r6                   ; 020690D8 0620a0e1
	bl       MiCpuCopy8               ; 020690DC 077cfeeb
	strb     r8, [sb, r6]             ; 020690E0 0680c9e7
.loc_020690E4:
	add      r2, sp, #8               ; 020690E4 08208de2
	mov      r0, r7                   ; 020690E8 0700a0e1
	mov      r1, r5                   ; 020690EC 0510a0e1
	bl       Sub_02038518             ; 020690F0 083dffeb
	add      sp, sp, #0x208           ; 020690F4 82df8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020690F8 f883bde8
	.word    0x021515C4          ; 020690FC
	; ptr to string "%s%dv%s"
	.word    0x021515B4          ; 02069100
	; ptr to string "GPCM"
	.word    0x021515BC          ; 02069104


Sub_02069108::
; Contains a loop
; arm at 0x02069108, 0x112C bytes
; calls: GameGetContext, Sub_02064794, GameGetContextField50, Sub_0206F1D4, Timer_0206CB68, MiCpuFill8, Sub_0206A234, Sub_0206F394 ...
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02069108 f84f2de9
	sub      sp, sp, #0x170           ; 0206910C 17de4de2
	mov      r4, #0                   ; 02069110 0040a0e3
	mov      sb, r0                   ; 02069114 0090a0e1
	mov      r8, r1                   ; 02069118 0180a0e1
	mov      sl, r2                   ; 0206911C 02a0a0e1
	mov      fp, r3                   ; 02069120 03b0a0e1
	ldr      r7, [sp, #0x198]         ; 02069124 98719de5
	ldr      r6, [sp, #0x19c]         ; 02069128 9c619de5
	mov      r5, r4                   ; 0206912C 0450a0e1
	bl       GameGetContext           ; 02069130 171700eb
	cmp      r0, #0                   ; 02069134 000050e3
	beq      .loc_0206914C            ; 02069138 0300000a
	bl       GameGetContext           ; 0206913C 141700eb
	ldr      r0, [r0, #0x61c]         ; 02069140 1c0690e5
	cmp      r0, #0                   ; 02069144 000050e3
	bne      .loc_02069158            ; 02069148 0200001a
.loc_0206914C:
	add      sp, sp, #0x170           ; 0206914C 17de8de2
	mov      r0, #1                   ; 02069150 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02069154 f88fbde8
.loc_02069158:
	bl       Sub_02064794             ; 02069158 8dedffeb
	cmp      r0, #4                   ; 0206915C 040050e3
	bne      .loc_02069198            ; 02069160 0c00001a
	bl       GameGetContext           ; 02069164 0a1700eb
	ldr      r0, [r0, #0x61c]         ; 02069168 1c0690e5
	cmp      r0, #1                   ; 0206916C 010050e3
	bne      .loc_02069198            ; 02069170 0800001a
	bl       GameGetContextField50    ; 02069174 461700eb
	cmp      r0, #0                   ; 02069178 000050e3
	ble      .loc_02069198            ; 0206917C 050000da
	mov      r0, r5                   ; 02069180 0500a0e1
	bl       Sub_0206F1D4             ; 02069184 121800eb
	ldr      r0, [r0]                 ; 02069188 000090e5
	cmp      r8, r0                   ; 0206918C 000058e1
	bne      .loc_02069198            ; 02069190 0000001a
	bl       Timer_0206CB68           ; 02069194 730e00eb
.loc_02069198:
	cmp      sb, #0x53                ; 02069198 530059e3
	bgt      .loc_02069218            ; 0206919C 1d0000ca
	movge    r6, #1                   ; 020691A0 0160a0a3
	bge      .loc_0206A05C            ; 020691A4 ac0300aa
	cmp      sb, #0x40                ; 020691A8 400059e3
	bgt      .loc_02069204            ; 020691AC 140000ca
	bge      .loc_02069EFC            ; 020691B0 510300aa
	cmp      sb, #0x10                ; 020691B4 100059e3
	addls    pc, pc, sb, lsl #2       ; 020691B8 09f18f90
	b        .loc_0206A224            ; 020691BC 180400ea
.loc_020691C0:
	b        .loc_0206A224            ; 020691C0 170400ea
.loc_020691C4:
	b        .loc_0206925C            ; 020691C4 240000ea
.loc_020691C8:
	b        .loc_02069544            ; 020691C8 dd0000ea
.loc_020691CC:
	b        .loc_02069788            ; 020691CC 6d0100ea
.loc_020691D0:
	b        .loc_02069818            ; 020691D0 900100ea
.loc_020691D4:
	b        .loc_0206995C            ; 020691D4 e00100ea
.loc_020691D8:
	b        .loc_020699FC            ; 020691D8 070200ea
.loc_020691DC:
	b        .loc_02069B00            ; 020691DC 470200ea
.loc_020691E0:
	b        .loc_02069C24            ; 020691E0 8f0200ea
.loc_020691E4:
	b        .loc_02069BC0            ; 020691E4 750200ea
.loc_020691E8:
	b        .loc_02069D58            ; 020691E8 da0200ea
.loc_020691EC:
	b        .loc_0206A224            ; 020691EC 0c0400ea
.loc_020691F0:
	b        .loc_02069DB8            ; 020691F0 f00200ea
.loc_020691F4:
	b        .loc_02069E2C            ; 020691F4 0c0300ea
.loc_020691F8:
	b        .loc_02069E2C            ; 020691F8 0b0300ea
.loc_020691FC:
	b        .loc_02069E2C            ; 020691FC 0a0300ea
.loc_02069200:
	b        .loc_02069E50            ; 02069200 120300ea
.loc_02069204:
	cmp      sb, #0x41                ; 02069204 410059e3
	ble      .loc_0206A224            ; 02069208 050400da
	cmp      sb, #0x52                ; 0206920C 520059e3
	beq      .loc_02069F4C            ; 02069210 4d03000a
	b        .loc_0206A224            ; 02069214 020400ea
.loc_02069218:
	cmp      sb, #0x70                ; 02069218 700059e3
	bgt      .loc_02069240            ; 0206921C 070000ca
	bge      .loc_0206A140            ; 02069220 c60300aa
	cmp      sb, #0x54                ; 02069224 540059e3
	bgt      .loc_02069234            ; 02069228 010000ca
	beq      .loc_0206A0DC            ; 0206922C aa03000a
	b        .loc_0206A224            ; 02069230 fb0300ea
.loc_02069234:
	cmp      sb, #0x55                ; 02069234 550059e3
	beq      .loc_0206A138            ; 02069238 be03000a
	b        .loc_0206A224            ; 0206923C f80300ea
.loc_02069240:
	cmp      sb, #0x82                ; 02069240 820059e3
	bgt      .loc_02069250            ; 02069244 010000ca
	beq      .loc_0206A154            ; 02069248 c103000a
	b        .loc_0206A224            ; 0206924C f40300ea
.loc_02069250:
	cmp      sb, #0x83                ; 02069250 830059e3
	beq      .loc_0206A21C            ; 02069254 f003000a
	b        .loc_0206A224            ; 02069258 f10300ea
.loc_0206925C:
	mov      r4, #0                   ; 0206925C 0040a0e3
	add      r0, sp, #0x44            ; 02069260 44008de2
	mov      r1, r4                   ; 02069264 0410a0e1
	ldr      sb, [r7]                 ; 02069268 009097e5
	mov      r2, #0x28                ; 0206926C 2820a0e3
	bl       MiCpuFill8               ; 02069270 447bfeeb
	mov      r0, #0xff                ; 02069274 ff00a0e3
	strb     r0, [sp, #0x5a]          ; 02069278 5a00cde5
	str      r8, [sp, #0x44]          ; 0206927C 44808de5
	ldr      r1, [r7, #4]             ; 02069280 041097e5
	cmp      r6, #0xb                 ; 02069284 0b0056e3
	str      r1, [sp, #0x48]          ; 02069288 48108de5
	ldr      r1, [r7, #8]             ; 0206928C 081097e5
	add      r0, sp, #0x68            ; 02069290 68008de2
	strh     r1, [sp, #0x50]          ; 02069294 b015cde1
	ldr      r1, [r7, #0xc]           ; 02069298 0c1097e5
	str      r1, [sp, #0x4c]          ; 0206929C 4c108de5
	ldr      r1, [r7, #0x10]          ; 020692A0 101097e5
	strh     r1, [sp, #0x52]          ; 020692A4 b215cde1
	ldr      r1, [r7, #0x14]          ; 020692A8 141097e5
	strb     r1, [sp, #0x5b]          ; 020692AC 5b10cde5
	ldrb     r6, [r7, #0x20]          ; 020692B0 2060d7e5
	ldrb     r3, [r7, #0x21]          ; 020692B4 2130d7e5
	ldr      r1, [r7, #0x18]          ; 020692B8 181097e5
	ldr      r2, [r7, #0x1c]          ; 020692BC 1c2097e5
	strb     r6, [r0]                 ; 020692C0 0060c0e5
	strb     r3, [r0, #1]             ; 020692C4 0130c0e5
	ldrb     r6, [r7, #0x22]          ; 020692C8 2260d7e5
	ldrb     r3, [r7, #0x23]          ; 020692CC 2330d7e5
	strb     r3, [r0, #3]             ; 020692D0 0330c0e5
	strb     r6, [r0, #2]             ; 020692D4 0260c0e5
	ldrge    r0, [r7, #0x28]          ; 020692D8 280097a5
	ldr      r6, [r7, #0x24]          ; 020692DC 246097e5
	cmpge    r0, #1                   ; 020692E0 010050a3
	moveq    r4, #1                   ; 020692E4 0140a003
	mov      r0, #1                   ; 020692E8 0100a0e3
	cmp      r1, #0                   ; 020692EC 000051e3
	moveq    r0, #0                   ; 020692F0 0000a003
	str      r0, [sp]                 ; 020692F4 00008de5
	add      r0, sp, #0x68            ; 020692F8 68008de2
	str      r2, [sp, #4]             ; 020692FC 04208de5
	str      r0, [sp, #8]             ; 02069300 08008de5
	str      r4, [sp, #0xc]           ; 02069304 0c408de5
	ldrh     r2, [sp, #0x50]          ; 02069308 b025dde1
	ldr      r0, [sp, #0x44]          ; 0206930C 44009de5
	ldr      r1, [sp, #0x48]          ; 02069310 48109de5
	mov      r3, sb                   ; 02069314 0930a0e1
	bl       Sub_0206A234             ; 02069318 c50300eb
	mov      r7, r0                   ; 0206931C 0070a0e1
	cmp      r7, #2                   ; 02069320 020057e3
	bne      .loc_020694E4            ; 02069324 6e00001a
	bl       Sub_0206F394             ; 02069328 191800eb
	bl       GameGetContext           ; 0206932C 981600eb
	add      r0, r0, #0x154           ; 02069330 550f80e2
	add      r4, r0, #0x400           ; 02069334 014b80e2
	add      r5, sp, #0x44            ; 02069338 44508de2
	ldm      r5!, {r0, r1, r2, r3}    ; 0206933C 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 02069340 0f00a4e8
	ldm      r5!, {r0, r1, r2, r3}    ; 02069344 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 02069348 0f00a4e8
	ldm      r5, {r0, r1}             ; 0206934C 030095e8
	stm      r4, {r0, r1}             ; 02069350 030084e8
	mov      r2, fp                   ; 02069354 0b20a0e1
	mov      r1, sl                   ; 02069358 0a10a0e1
	mov      r0, r8                   ; 0206935C 0800a0e1
	bl       Sub_0206A6EC             ; 02069360 e10400eb
	bl       Sub_0206A80C             ; 02069364 280500eb
	cmp      r0, #0                   ; 02069368 000050e3
	addne    sp, sp, #0x170           ; 0206936C 17de8d12
	movne    r0, #0                   ; 02069370 0000a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02069374 f88fbd18
	bl       GameGetContext           ; 02069378 851600eb
	ldr      r0, [r0, #0x5a4]         ; 0206937C a40590e5
	cmp      r0, #0                   ; 02069380 000050e3
	beq      .loc_020693A4            ; 02069384 0600000a
	bl       GameGetContext           ; 02069388 811600eb
	ldr      r0, [r0, #0x554]         ; 0206938C 540590e5
	bl       Sub_0206F204             ; 02069390 9b1700eb
	mov      r4, r0                   ; 02069394 0040a0e1
	bl       GameGetContext           ; 02069398 7d1600eb
	ldrb     r1, [r4, #0x16]          ; 0206939C 1610d4e5
	strb     r1, [r0, #0x56a]         ; 020693A0 6a15c0e5
.loc_020693A4:
	bl       GameGetContext           ; 020693A4 7a1600eb
	ldr      r0, [r0, #0x5a4]         ; 020693A8 a40590e5
	cmp      r0, #0                   ; 020693AC 000050e3
	bne      .loc_0206943C            ; 020693B0 2100001a
	bl       GameGetContext           ; 020693B4 761600eb
	ldrb     r0, [r0, #0x14]          ; 020693B8 1400d0e5
	cmp      r0, #2                   ; 020693BC 020050e3
	bne      .loc_0206943C            ; 020693C0 1d00001a
	bl       GameGetContext           ; 020693C4 721600eb
	ldr      r0, [r0, #0x61c]         ; 020693C8 1c0690e5
	cmp      r0, #0xe                 ; 020693CC 0e0050e3
	beq      .loc_0206943C            ; 020693D0 1900000a
	bl       GameGetContext           ; 020693D4 6e1600eb
	ldrb     r0, [r0, #0x15]          ; 020693D8 1500d0e5
	cmp      r0, #0                   ; 020693DC 000050e3
	beq      .loc_020693F4            ; 020693E0 0300000a
	bl       GameGetContext           ; 020693E4 6a1600eb
	ldrb     r0, [r0, #0x15]          ; 020693E8 1500d0e5
	cmp      r0, #1                   ; 020693EC 010050e3
	bne      .loc_02069404            ; 020693F0 0300001a
.loc_020693F4:
	bl       GameGetContext           ; 020693F4 661600eb
	ldrb     r0, [r0, #0xd]           ; 020693F8 0d00d0e5
	cmp      r0, #0                   ; 020693FC 000050e3
	beq      .loc_0206943C            ; 02069400 0d00000a
.loc_02069404:
	bl       GameGetContext           ; 02069404 621600eb
	ldr      r0, [r0, #0x778]         ; 02069408 780790e5
	cmp      r0, #0                   ; 0206940C 000050e3
	beq      .loc_0206943C            ; 02069410 0900000a
	bl       GameGetContext           ; 02069414 5e1600eb
	mov      r5, r0                   ; 02069418 0050a0e1
	mov      r0, r8                   ; 0206941C 0800a0e1
	bl       Sub_02061FE0             ; 02069420 eee2ffeb
	mov      r4, r0                   ; 02069424 0040a0e1
	bl       GameGetContext           ; 02069428 591600eb
	ldr      r1, [r0, #0x77c]         ; 0206942C 7c1790e5
	ldr      r2, [r5, #0x778]         ; 02069430 782795e5
	mov      r0, r4                   ; 02069434 0400a0e1
	blx      r2                       ; 02069438 32ff2fe1
.loc_0206943C:
	bl       Sub_0206F19C             ; 0206943C 561700eb
	mov      r4, r0                   ; 02069440 0040a0e1
	mov      r5, #0                   ; 02069444 0050a0e3
	bl       GameGetContext           ; 02069448 511600eb
	ldrb     r0, [r0, #0x17]          ; 0206944C 1700d0e5
	str      r0, [sp, #0x6c]          ; 02069450 6c008de5
	ldrb     r0, [r4, #0x16]          ; 02069454 1600d4e5
	str      r0, [sp, #0x70]          ; 02069458 70008de5
	ldr      r0, [r4]                 ; 0206945C 000094e5
	str      r0, [sp, #0x74]          ; 02069460 74008de5
	ldr      r0, [r4, #4]             ; 02069464 040094e5
	str      r0, [sp, #0x78]          ; 02069468 78008de5
	ldrh     r0, [r4, #0xc]           ; 0206946C bc00d4e1
	str      r0, [sp, #0x7c]          ; 02069470 7c008de5
	ldr      r0, [r4, #8]             ; 02069474 080094e5
	str      r0, [sp, #0x80]          ; 02069478 80008de5
	ldrh     r0, [r4, #0xe]           ; 0206947C be00d4e1
	str      r0, [sp, #0x84]          ; 02069480 84008de5
	ldrb     r0, [r4, #0x17]          ; 02069484 1700d4e5
	str      r0, [sp, #0x88]          ; 02069488 88008de5
	ldr      r0, [r4, #0x24]          ; 0206948C 240094e5
	str      r0, [sp, #0x8c]          ; 02069490 8c008de5
	bl       GameGetContext           ; 02069494 3e1600eb
	ldr      r0, [r0, #0x790]         ; 02069498 900790e5
	str      r0, [sp, #0x90]          ; 0206949C 90008de5
	bl       GameGetContext           ; 020694A0 3b1600eb
	ldrb     r0, [r0, #0x56a]         ; 020694A4 6a05d0e5
	str      r0, [sp, #0x94]          ; 020694A8 94008de5
	str      r6, [sp, #0x98]          ; 020694AC 98608de5
	bl       GameGetContextField50    ; 020694B0 771600eb
	str      r0, [sp, #0x9c]          ; 020694B4 9c008de5
	bl       GameGetContext           ; 020694B8 351600eb
	ldr      r0, [r0, #0x5a4]         ; 020694BC a40590e5
	cmp      r0, #0                   ; 020694C0 000050e3
	movne    r0, #1                   ; 020694C4 0100a013
	moveq    r0, r5                   ; 020694C8 0500a001
	str      r0, [sp, #0xa0]          ; 020694CC a0008de5
	add      r5, r5, #0xe             ; 020694D0 0e5085e2
	bl       GameGetContext           ; 020694D4 2e1600eb
	mov      r0, #0xe                 ; 020694D8 0e00a0e3
	bl       GameSetScene             ; 020694DC 301600eb
	b        .loc_02069508            ; 020694E0 080000ea
.loc_020694E4:
	cmp      r7, #3                   ; 020694E4 030057e3
	bne      .loc_02069508            ; 020694E8 0600001a
	bl       GameGetContext           ; 020694EC 281600eb
	ldrb     r0, [r0, #0x7b4]         ; 020694F0 b407d0e5
	bl       Filesys_0206F838         ; 020694F4 cf1800eb
	bl       GameGetContext           ; 020694F8 251600eb
	ldrb     r0, [r0, #0x7b4]         ; 020694FC b407d0e5
	mov      r5, #1                   ; 02069500 0150a0e3
	str      r0, [sp, #0x6c]          ; 02069504 6c008de5
.loc_02069508:
	cmp      r7, #0xff                ; 02069508 ff0057e3
	beq      .loc_0206A224            ; 0206950C 4403000a
	add      r1, sp, #0x6c            ; 02069510 6c108de2
	stm      sp, {r1, r5}             ; 02069514 22008de8
	ldrh     r3, [sp, #0x50]          ; 02069518 b035dde1
	ldr      r1, [sp, #0x44]          ; 0206951C 44109de5
	ldr      r2, [sp, #0x48]          ; 02069520 48209de5
	mov      r0, r7                   ; 02069524 0700a0e1
	bl       Sub_02068D94             ; 02069528 19feffeb
	bl       Sub_0206A80C             ; 0206952C b60400eb
	cmp      r0, #0                   ; 02069530 000050e3
	beq      .loc_0206A224            ; 02069534 3a03000a
	add      sp, sp, #0x170           ; 02069538 17de8de2
	mov      r0, #0                   ; 0206953C 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02069540 f88fbde8
.loc_02069544:
	ldr      sb, [r7]                 ; 02069544 009097e5
	mov      sl, #1                   ; 02069548 01a0a0e3
	bl       GameGetContext           ; 0206954C 101600eb
	ldr      r0, [r0, #0x61c]         ; 02069550 1c0690e5
	cmp      r0, #3                   ; 02069554 030050e3
	bne      .loc_0206A224            ; 02069558 3103001a
	bl       GameGetContext           ; 0206955C 0c1600eb
	ldr      r0, [r0, #0x67c]         ; 02069560 7c0690e5
	cmp      r8, r0                   ; 02069564 000058e1
	ldreq    r0, [r7, #8]             ; 02069568 08009705
	cmpeq    r8, r0                   ; 0206956C 00005801
	bne      .loc_0206A224            ; 02069570 2b03001a
	ldr      r5, [r7, #0x2c]          ; 02069574 2c5097e5
	bl       GameGetContext           ; 02069578 051600eb
	ldr      r0, [r0, #0x634]         ; 0206957C 340690e5
	cmp      r0, r5                   ; 02069580 050050e1
	bne      .loc_0206A224            ; 02069584 2603001a
	cmp      r6, #0xe                 ; 02069588 0e0056e3
	blt      .loc_020695B0            ; 0206958C 070000ba
	ldr      r0, [r7, #0x34]          ; 02069590 340097e5
	mov      r5, sl                   ; 02069594 0a50a0e1
	cmp      r0, #1                   ; 02069598 010050e3
	movne    r5, #0                   ; 0206959C 0050a013
	bl       GameGetContext           ; 020695A0 fb1500eb
	ldr      r0, [r0, #0x5a4]         ; 020695A4 a40590e5
	cmp      r5, r0                   ; 020695A8 000055e1
	bne      .loc_0206A224            ; 020695AC 1c03001a
.loc_020695B0:
	bl       GameGetContext           ; 020695B0 f71500eb
	strb     r4, [r0, #0x628]         ; 020695B4 2846c0e5
	bl       GameGetContext           ; 020695B8 f51500eb
	str      r4, [r0, #0x644]         ; 020695BC 444680e5
	bl       GameGetContext           ; 020695C0 f31500eb
	str      r4, [r0, #0x638]         ; 020695C4 384680e5
	add      r0, sp, #0x1c            ; 020695C8 1c008de2
	mov      r1, r4                   ; 020695CC 0410a0e1
	mov      r2, #0x28                ; 020695D0 2820a0e3
	bl       MiCpuFill8               ; 020695D4 6b7afeeb
	add      r0, sl, #1               ; 020695D8 01008ae2
	ldr      r1, [r7, #4]             ; 020695DC 041097e5
	and      r3, r0, #0xff            ; 020695E0 ff3000e2
	add      r0, r3, #1               ; 020695E4 010083e2
	strb     r1, [sp, #0x32]          ; 020695E8 3210cde5
	ldr      r1, [r7, r3, lsl #2]     ; 020695EC 031197e7
	and      r2, r0, #0xff            ; 020695F0 ff2000e2
	add      r0, r2, #1               ; 020695F4 010082e2
	str      r1, [sp, #0x1c]          ; 020695F8 1c108de5
	ldr      r1, [r7, r2, lsl #2]     ; 020695FC 021197e7
	and      r3, r0, #0xff            ; 02069600 ff3000e2
	add      r0, r3, #1               ; 02069604 010083e2
	str      r1, [sp, #0x20]          ; 02069608 20108de5
	ldr      r1, [r7, r3, lsl #2]     ; 0206960C 031197e7
	and      r2, r0, #0xff            ; 02069610 ff2000e2
	add      r0, r2, #1               ; 02069614 010082e2
	strh     r1, [sp, #0x28]          ; 02069618 b812cde1
	ldr      r1, [r7, r2, lsl #2]     ; 0206961C 021197e7
	and      r3, r0, #0xff            ; 02069620 ff3000e2
	add      r0, r3, #1               ; 02069624 010083e2
	str      r1, [sp, #0x24]          ; 02069628 24108de5
	ldr      r1, [r7, r3, lsl #2]     ; 0206962C 031197e7
	and      r2, r0, #0xff            ; 02069630 ff2000e2
	add      r0, r2, #1               ; 02069634 010082e2
	strh     r1, [sp, #0x2a]          ; 02069638 ba12cde1
	ldr      r1, [r7, r2, lsl #2]     ; 0206963C 021197e7
	and      r6, r0, #0xff            ; 02069640 ff6000e2
	add      r0, r6, #1               ; 02069644 010086e2
	strb     r1, [sp, #0x33]          ; 02069648 3310cde5
	add      r2, r7, r6, lsl #2       ; 0206964C 062187e0
	and      r5, r0, #0xff            ; 02069650 ff5000e2
	ldrb     r1, [r7, r6, lsl #2]     ; 02069654 0611d7e7
	ldrb     r0, [r2, #1]             ; 02069658 0100d2e5
	add      r3, sp, #0x40            ; 0206965C 40308de2
	strb     r1, [r3]                 ; 02069660 0010c3e5
	strb     r0, [r3, #1]             ; 02069664 0100c3e5
	ldrb     r1, [r2, #2]             ; 02069668 0210d2e5
	ldrb     r0, [r2, #3]             ; 0206966C 0300d2e5
	strb     r1, [r3, #2]             ; 02069670 0210c3e5
	strb     r0, [r3, #3]             ; 02069674 0300c3e5
	ldr      r6, [r7, r5, lsl #2]     ; 02069678 056197e7
	bl       GameGetContext           ; 0206967C c41500eb
	ldr      r0, [r0, #0x5a4]         ; 02069680 a40590e5
	cmp      r0, #0                   ; 02069684 000050e3
	bne      .loc_020696A0            ; 02069688 0400001a
	bl       Sub_0206F19C             ; 0206968C c21600eb
	add      r1, r5, #1               ; 02069690 011085e2
	and      r1, r1, #0xff            ; 02069694 ff1001e2
	ldr      r1, [r7, r1, lsl #2]     ; 02069698 011197e7
	strb     r1, [r0, #0x16]          ; 0206969C 1610c0e5
.loc_020696A0:
	bl       GameGetContext           ; 020696A0 bb1500eb
	add      r0, r0, #0x154           ; 020696A4 550f80e2
	add      r7, sp, #0x1c            ; 020696A8 1c708de2
	add      r5, r0, #0x400           ; 020696AC 015b80e2
	ldm      r7!, {r0, r1, r2, r3}    ; 020696B0 0f00b7e8
	stm      r5!, {r0, r1, r2, r3}    ; 020696B4 0f00a5e8
	ldm      r7!, {r0, r1, r2, r3}    ; 020696B8 0f00b7e8
	stm      r5!, {r0, r1, r2, r3}    ; 020696BC 0f00a5e8
	ldm      r7, {r0, r1}             ; 020696C0 030097e8
	stm      r5, {r0, r1}             ; 020696C4 030085e8
	bl       GameGetContext           ; 020696C8 b11500eb
	ldrb     r0, [r0, #0x14]          ; 020696CC 1400d0e5
	cmp      r0, #3                   ; 020696D0 030050e3
	bne      .loc_020696E8            ; 020696D4 0300001a
	bl       GameGetContext           ; 020696D8 ad1500eb
	str      r6, [r0, #0x790]         ; 020696DC 906780e5
	bl       GameGetContext           ; 020696E0 ab1500eb
	strb     sb, [r0, #0x17]          ; 020696E4 1790c0e5
.loc_020696E8:
	bl       GameGetContext           ; 020696E8 a91500eb
	ldrb     r0, [r0, #0x15]          ; 020696EC 1500d0e5
	cmp      r0, #1                   ; 020696F0 010050e3
	bne      .loc_02069750            ; 020696F4 1500001a
	bl       GameGetContext           ; 020696F8 a51500eb
	ldr      r0, [r0, #0x780]         ; 020696FC 800790e5
	cmp      r0, #0                   ; 02069700 000050e3
	beq      .loc_02069750            ; 02069704 1100000a
	bl       GameGetContext           ; 02069708 a11500eb
	ldr      r0, [r0, #0x5a4]         ; 0206970C a40590e5
	cmp      r0, #0                   ; 02069710 000050e3
	bne      .loc_02069750            ; 02069714 0d00001a
	bl       GameGetContext           ; 02069718 9d1500eb
	ldr      r0, [r0, #0x798]         ; 0206971C 980790e5
	cmp      r0, #0                   ; 02069720 000050e3
	bne      .loc_02069750            ; 02069724 0900001a
	mov      r0, #4                   ; 02069728 0400a0e3
	bl       GameSetScene             ; 0206972C 9c1500eb
	mov      r0, r8                   ; 02069730 0800a0e1
	bl       Format_02068604          ; 02069734 b2fbffeb
	bl       Sub_0206CC08             ; 02069738 320d00eb
	cmp      r0, #0                   ; 0206973C 000050e3
	beq      .loc_0206A224            ; 02069740 b702000a
	add      sp, sp, #0x170           ; 02069744 17de8de2
	mov      r0, #0                   ; 02069748 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206974C f88fbde8
.loc_02069750:
	mov      r0, #5                   ; 02069750 0500a0e3
	bl       GameSetScene             ; 02069754 921500eb
	bl       GameGetContext           ; 02069758 8d1500eb
	add      r2, r0, #0x154           ; 0206975C 552f80e2
	mov      r0, r4                   ; 02069760 0400a0e1
	mov      r1, r4                   ; 02069764 0410a0e1
	add      r2, r2, #0x400           ; 02069768 012b82e2
	bl       Sub_02068AAC             ; 0206976C cefcffeb
	bl       Sub_0206CD64             ; 02069770 7b0d00eb
	cmp      r0, #0                   ; 02069774 000050e3
	beq      .loc_0206A224            ; 02069778 a902000a
	add      sp, sp, #0x170           ; 0206977C 17de8de2
	mov      r0, r4                   ; 02069780 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02069784 f88fbde8
.loc_02069788:
	bl       GameGetContext           ; 02069788 811500eb
	ldr      r0, [r0, #0x61c]         ; 0206978C 1c0690e5
	cmp      r0, #3                   ; 02069790 030050e3
	bne      .loc_0206A224            ; 02069794 a202001a
	bl       GameGetContext           ; 02069798 7d1500eb
	ldr      r0, [r0, #0x67c]         ; 0206979C 7c0690e5
	cmp      r8, r0                   ; 020697A0 000058e1
	bne      .loc_0206A224            ; 020697A4 9e02001a
	ldr      r5, [r7]                 ; 020697A8 005097e5
	bl       Sub_0206F4CC             ; 020697AC 461700eb
	cmp      r0, #1                   ; 020697B0 010050e3
	bne      .loc_020697C4            ; 020697B4 0200001a
.loc_020697B8:
	mov      r0, #1                   ; 020697B8 0100a0e3
.loc_020697BC:
	bl       GameSetScene             ; 020697BC 781500eb
	b        .loc_0206A224            ; 020697C0 970200ea
.loc_020697C4:
	bl       GameGetContext           ; 020697C4 721500eb
	ldr      r0, [r0, #0x798]         ; 020697C8 980790e5
	cmp      r0, #0                   ; 020697CC 000050e3
	bne      .loc_020697E4            ; 020697D0 0300001a
	bl       GameGetContext           ; 020697D4 6e1500eb
	ldrb     r0, [r0, #0x15]          ; 020697D8 1500d0e5
	cmp      r0, #3                   ; 020697DC 030050e3
	bne      .loc_02069804            ; 020697E0 0700001a
.loc_020697E4:
	mov      r0, #0x14                ; 020697E4 1400a0e3
	cmp      r5, #0x10                ; 020697E8 100055e3
	moveq    r0, #0xc                 ; 020697EC 0c00a003
	mov      r1, r4                   ; 020697F0 0410a0e1
	bl       Sub_020679FC             ; 020697F4 80f8ffeb
	add      sp, sp, #0x170           ; 020697F8 17de8de2
	mov      r0, r4                   ; 020697FC 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02069800 f88fbde8
.loc_02069804:
	bl       GameGetContext           ; 02069804 621500eb
	ldr      r0, [r0, #0x67c]         ; 02069808 7c0690e5
	bl       Sub_0206AC9C             ; 0206980C 220500eb
	add      sp, sp, #0x170           ; 02069810 17de8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02069814 f88fbde8
.loc_02069818:
	mov      r5, #1                   ; 02069818 0150a0e3
	bl       GameGetContext           ; 0206981C 5c1500eb
	ldr      r0, [r0, #0x61c]         ; 02069820 1c0690e5
	cmp      r0, #3                   ; 02069824 030050e3
	bne      .loc_0206A224            ; 02069828 7d02001a
	bl       Sub_0206F4CC             ; 0206982C 261700eb
	cmp      r0, #1                   ; 02069830 010050e3
	bne      .loc_02069840            ; 02069834 0100001a
	mov      r0, r5                   ; 02069838 0500a0e1
	b        .loc_020697BC            ; 0206983C deffffea
.loc_02069840:
	bl       GameGetContext           ; 02069840 531500eb
	ldr      r0, [r0, #0x798]         ; 02069844 980790e5
	cmp      r0, #0                   ; 02069848 000050e3
	beq      .loc_020698B0            ; 0206984C 1700000a
	bl       GameGetContext           ; 02069850 4f1500eb
	ldr      r0, [r0, #0x67c]         ; 02069854 7c0690e5
	cmp      r8, r0                   ; 02069858 000058e1
	bne      .loc_0206A224            ; 0206985C 7002001a
	bl       GameGetContext           ; 02069860 4b1500eb
	ldr      r0, [r0]                 ; 02069864 000090e5
	mov      r1, r8                   ; 02069868 0810a0e1
	bl       Sub_020381F4             ; 0206986C 603affeb
	cmp      r0, #0                   ; 02069870 000050e3
	beq      .loc_0206A224            ; 02069874 6a02000a
.loc_02069878:
	bl       GameGetContext           ; 02069878 451500eb
	strb     r5, [r0, #0x7b6]         ; 0206987C b657c0e5
	bl       GameGetContext           ; 02069880 431500eb
	strb     r4, [r0, #0x62b]         ; 02069884 2b46c0e5
	bl       GameGetContext           ; 02069888 411500eb
	ldr      r1, [pc, #0x99c]         ; 0206988C 9c199fe5
	str      r1, [r0, #0x644]         ; 02069890 441680e5
	bl       OsGetTick                ; 02069894 6874feeb
	mov      r4, r0                   ; 02069898 0040a0e1
	mov      r5, r1                   ; 0206989C 0150a0e1
	bl       GameGetContext           ; 020698A0 3b1500eb
	str      r4, [r0, #0x648]         ; 020698A4 484680e5
	str      r5, [r0, #0x64c]         ; 020698A8 4c5680e5
	b        .loc_0206A224            ; 020698AC 5c0200ea
.loc_020698B0:
	bl       GameGetContext           ; 020698B0 371500eb
	ldr      r0, [r0, #0x67c]         ; 020698B4 7c0690e5
	cmp      r8, r0                   ; 020698B8 000058e1
	bne      .loc_0206A224            ; 020698BC 5802001a
	bl       OsGetTick                ; 020698C0 5d74feeb
	mov      r6, r0                   ; 020698C4 0060a0e1
	mov      r7, r1                   ; 020698C8 0170a0e1
	bl       GameGetContext           ; 020698CC 301500eb
	str      r6, [r0, #0x648]         ; 020698D0 486680e5
	str      r7, [r0, #0x64c]         ; 020698D4 4c7680e5
	bl       GameGetContext           ; 020698D8 2d1500eb
	strb     r4, [r0, #0x628]         ; 020698DC 2846c0e5
	bl       GameGetContext           ; 020698E0 2b1500eb
	ldrb     r0, [r0, #0x15]          ; 020698E4 1500d0e5
	cmp      r0, #0                   ; 020698E8 000050e3
	bne      .loc_02069920            ; 020698EC 0b00001a
	bl       Sub_0206F394             ; 020698F0 a71600eb
	mov      r0, #2                   ; 020698F4 0200a0e3
	bl       GameSetScene             ; 020698F8 291500eb
	bl       GameGetContext           ; 020698FC 241500eb
	str      r5, [r0, #0x5e4]         ; 02069900 e45580e5
	bl       OsGetTick                ; 02069904 4c74feeb
	mov      r4, r0                   ; 02069908 0040a0e1
	mov      r5, r1                   ; 0206990C 0150a0e1
	bl       GameGetContext           ; 02069910 1f1500eb
	str      r4, [r0, #0x5e8]         ; 02069914 e84580e5
	str      r5, [r0, #0x5ec]         ; 02069918 ec5580e5
	b        .loc_0206A224            ; 0206991C 400200ea
.loc_02069920:
	bl       GameGetContext           ; 02069920 1b1500eb
	ldrb     r0, [r0, #0x15]          ; 02069924 1500d0e5
	cmp      r0, #1                   ; 02069928 010050e3
	bne      .loc_02069948            ; 0206992C 0500001a
	bl       Sub_0206F394             ; 02069930 971600eb
	mov      r1, r4                   ; 02069934 0410a0e1
	mov      r2, r4                   ; 02069938 0420a0e1
	mov      r0, r5                   ; 0206993C 0500a0e1
	bl       Sub_0206AA70             ; 02069940 4a0400eb
	b        .loc_0206A224            ; 02069944 360200ea
.loc_02069948:
	bl       GameGetContext           ; 02069948 111500eb
	ldrb     r0, [r0, #0x15]          ; 0206994C 1500d0e5
	cmp      r0, #3                   ; 02069950 030050e3
	bne      .loc_0206A224            ; 02069954 3202001a
	b        .loc_02069878            ; 02069958 c6ffffea
.loc_0206995C:
	bl       GameGetContext           ; 0206995C 0c1500eb
	ldrb     r0, [r0, #0x18]          ; 02069960 1800d0e5
	cmp      r0, #0                   ; 02069964 000050e3
	beq      .loc_0206A224            ; 02069968 2d02000a
	bl       GameGetContext           ; 0206996C 081500eb
	ldr      r0, [r0, #0x5dc]         ; 02069970 dc0590e5
	cmp      r8, r0                   ; 02069974 000058e1
	bne      .loc_0206A224            ; 02069978 2902001a
	bl       Sub_0206F4CC             ; 0206997C d21600eb
	cmp      r0, #1                   ; 02069980 010050e3
	bne      .loc_0206998C            ; 02069984 0000001a
	b        .loc_020697B8            ; 02069988 8affffea
.loc_0206998C:
	bl       GameGetContext           ; 0206998C 001500eb
	ldrb     r0, [r0, #0x14]          ; 02069990 1400d0e5
	cmp      r0, #2                   ; 02069994 020050e3
	bne      .loc_020699E0            ; 02069998 1000001a
	bl       Sub_0206F3AC             ; 0206999C 821600eb
	cmp      r0, #1                   ; 020699A0 010050e3
	bne      .loc_020699E0            ; 020699A4 0d00001a
	bl       GameGetContext           ; 020699A8 f91400eb
	ldr      r0, [r0, #0x554]         ; 020699AC 540590e5
	mov      r1, #0                   ; 020699B0 0010a0e3
	bl       Sub_020649DC             ; 020699B4 08ecffeb
	cmp      r0, #0                   ; 020699B8 000050e3
	beq      .loc_020699E0            ; 020699BC 0700000a
	bl       GameGetContext           ; 020699C0 f31400eb
	ldr      r0, [r0, #0x554]         ; 020699C4 540590e5
	cmp      r8, r0                   ; 020699C8 000058e1
	bne      .loc_020699E0            ; 020699CC 0300001a
	bl       GameGetContext           ; 020699D0 ef1400eb
	ldr      r0, [r0, #4]             ; 020699D4 040090e5
	ldr      r0, [r0]                 ; 020699D8 000090e5
	bl       Sub_0204719C             ; 020699DC ee75ffeb
.loc_020699E0:
	mov      r0, r8                   ; 020699E0 0800a0e1
	bl       Sub_0206AF40             ; 020699E4 550500eb
	cmp      r0, #0                   ; 020699E8 000050e3
	bne      .loc_0206A224            ; 020699EC 0c02001a
	add      sp, sp, #0x170           ; 020699F0 17de8de2
	mov      r0, #0                   ; 020699F4 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020699F8 f88fbde8
.loc_020699FC:
	ldr      r0, [r7, #4]             ; 020699FC 040097e5
	ldr      r6, [r7]                 ; 02069A00 006097e5
	lsl      r0, r0, #0x10            ; 02069A04 0008a0e1
	lsr      r5, r0, #0x10            ; 02069A08 2058a0e1
	mov      r7, #1                   ; 02069A0C 0170a0e3
	bl       Sub_0206F3AC             ; 02069A10 651600eb
	cmp      r0, #0                   ; 02069A14 000050e3
	beq      .loc_0206A224            ; 02069A18 0102000a
	bl       Sub_0206F7B4             ; 02069A1C 641700eb
	cmp      r0, #0                   ; 02069A20 000050e3
	bne      .loc_02069A48            ; 02069A24 0700001a
	bl       GameGetContext           ; 02069A28 d91400eb
	ldrb     r0, [r0, #0x14]          ; 02069A2C 1400d0e5
	cmp      r0, #3                   ; 02069A30 030050e3
	bne      .loc_02069A48            ; 02069A34 0300001a
	bl       GameGetContext           ; 02069A38 d51400eb
	ldr      r0, [r0, #0x5a4]         ; 02069A3C a40590e5
	cmp      r0, #0                   ; 02069A40 000050e3
	beq      .loc_0206A224            ; 02069A44 f601000a
.loc_02069A48:
	bl       GameGetContext           ; 02069A48 d11400eb
	ldr      r0, [r0, #0x61c]         ; 02069A4C 1c0690e5
	cmp      r0, #1                   ; 02069A50 010050e3
	bne      .loc_02069A64            ; 02069A54 0200001a
	mov      r0, #5                   ; 02069A58 0500a0e3
	bl       GameSetScene             ; 02069A5C d01400eb
	b        .loc_02069A94            ; 02069A60 0b0000ea
.loc_02069A64:
	bl       GameGetContext           ; 02069A64 ca1400eb
	ldr      r0, [r0, #0x61c]         ; 02069A68 1c0690e5
	cmp      r0, #5                   ; 02069A6C 050050e3
	beq      .loc_02069A84            ; 02069A70 0300000a
	bl       GameGetContext           ; 02069A74 c61400eb
	ldr      r0, [r0, #0x61c]         ; 02069A78 1c0690e5
	cmp      r0, #0xe                 ; 02069A7C 0e0050e3
	bne      .loc_0206A224            ; 02069A80 e701001a
.loc_02069A84:
	bl       GameGetContext           ; 02069A84 c21400eb
	ldr      r0, [r0, #0x5dc]         ; 02069A88 dc0590e5
	cmp      r8, r0                   ; 02069A8C 000058e1
	bne      .loc_0206A224            ; 02069A90 e301001a
.loc_02069A94:
	bl       GameGetContext           ; 02069A94 be1400eb
	asr      r2, r5, #8               ; 02069A98 4524a0e1
	mov      r3, #0xff                ; 02069A9C ff30a0e3
	strb     r3, [r0, #0x6d8]         ; 02069AA0 d836c0e5
	lsl      r1, r5, #8               ; 02069AA4 0514a0e1
	and      r2, r2, #0xff            ; 02069AA8 ff2002e2
	and      r0, r1, #0xff00          ; 02069AAC ff0c01e2
	orr      r0, r2, r0               ; 02069AB0 000082e1
	str      r6, [sp, #0x18]          ; 02069AB4 18608de5
	strh     r0, [sp, #0x16]          ; 02069AB8 b601cde1
	bl       GameGetContext           ; 02069ABC b41400eb
	strb     r7, [r0, #0x610]         ; 02069AC0 1076c0e5
	bl       GameGetContext           ; 02069AC4 b21400eb
	ldr      r0, [r0, #4]             ; 02069AC8 040090e5
	ldr      r0, [r0]                 ; 02069ACC 000090e5
	bl       Thunk_0204723C           ; 02069AD0 d975ffeb
	mov      r5, r0                   ; 02069AD4 0050a0e1
	bl       GameGetContext           ; 02069AD8 ad1400eb
	add      r3, r0, #0x610           ; 02069ADC 613e80e2
	mov      r1, r5                   ; 02069AE0 0510a0e1
	mov      r0, r4                   ; 02069AE4 0400a0e1
	add      r2, sp, #0x14            ; 02069AE8 14208de2
	bl       Sub_0206DE54             ; 02069AEC d81000eb
	bl       GameGetContext           ; 02069AF0 a71400eb
	str      r4, [r0, #0x608]         ; 02069AF4 084680e5
	str      r4, [r0, #0x60c]         ; 02069AF8 0c4680e5
	b        .loc_0206A224            ; 02069AFC c80100ea
.loc_02069B00:
	bl       Sub_0206F4CC             ; 02069B00 711600eb
	cmp      r0, #1                   ; 02069B04 010050e3
	bne      .loc_02069B14            ; 02069B08 0100001a
	mov      r0, #1                   ; 02069B0C 0100a0e3
	bl       GameSetScene             ; 02069B10 a31400eb
.loc_02069B14:
	bl       GameGetContext           ; 02069B14 9e1400eb
	ldr      r0, [r0, #0x61c]         ; 02069B18 1c0690e5
	cmp      r0, #1                   ; 02069B1C 010050e3
	bne      .loc_0206A224            ; 02069B20 bf01001a
	mov      r0, r4                   ; 02069B24 0400a0e1
	bl       Sub_0206F1D4             ; 02069B28 a91500eb
	ldr      r0, [r0]                 ; 02069B2C 000090e5
	cmp      r8, r0                   ; 02069B30 000058e1
	bne      .loc_0206A224            ; 02069B34 ba01001a
	ldr      r0, [r7, #4]             ; 02069B38 040097e5
	ldr      r6, [r7]                 ; 02069B3C 006097e5
	and      r5, r0, #0xff            ; 02069B40 ff5000e2
	bl       GameGetContext           ; 02069B44 921400eb
	ldr      r0, [r0, #0x57c]         ; 02069B48 7c0590e5
	cmp      r0, #0                   ; 02069B4C 000050e3
	bne      .loc_0206A224            ; 02069B50 b301001a
	bl       GameGetContext           ; 02069B54 8e1400eb
	str      r4, [r0, #0x788]         ; 02069B58 884780e5
	bl       Sub_0206F7B4             ; 02069B5C 141700eb
	cmp      r0, #0                   ; 02069B60 000050e3
	beq      .loc_02069B7C            ; 02069B64 0400000a
	bl       GameGetContext           ; 02069B68 891400eb
	str      r6, [r0, #0x554]         ; 02069B6C 546580e5
	bl       GameGetContext           ; 02069B70 871400eb
	strb     r5, [r0, #0x56a]         ; 02069B74 6a55c0e5
	b        .loc_02069B84            ; 02069B78 010000ea
.loc_02069B7C:
	bl       GameGetContext           ; 02069B7C 841400eb
	str      r6, [r0, #0x57c]         ; 02069B80 7c6580e5
.loc_02069B84:
	bl       GameGetContext           ; 02069B84 821400eb
	ldr      r0, [r0, #0x778]         ; 02069B88 780790e5
	cmp      r0, #0                   ; 02069B8C 000050e3
	beq      .loc_0206A224            ; 02069B90 a301000a
	bl       GameGetContext           ; 02069B94 7e1400eb
	mov      r5, r0                   ; 02069B98 0050a0e1
	mov      r0, r6                   ; 02069B9C 0600a0e1
	bl       Sub_02061FE0             ; 02069BA0 0ee1ffeb
	mov      r4, r0                   ; 02069BA4 0040a0e1
	bl       GameGetContext           ; 02069BA8 791400eb
	ldr      r1, [r0, #0x77c]         ; 02069BAC 7c1790e5
	ldr      r2, [r5, #0x778]         ; 02069BB0 782795e5
	mov      r0, r4                   ; 02069BB4 0400a0e1
	blx      r2                       ; 02069BB8 32ff2fe1
	b        .loc_0206A224            ; 02069BBC 980100ea
.loc_02069BC0:
	bl       GameGetContextField50_0206F7D0 ; 02069BC0 021700eb
	mov      r4, r0                   ; 02069BC4 0040a0e1
	bl       GameGetContext           ; 02069BC8 711400eb
	ldrb     r0, [r0, #0x620]         ; 02069BCC 2006d0e5
	sub      r1, r4, #1               ; 02069BD0 011044e2
	sub      r0, r1, r0               ; 02069BD4 000041e0
	bl       Sub_0206F1D4             ; 02069BD8 7d1500eb
	mov      r4, r0                   ; 02069BDC 0040a0e1
	bl       GameGetContext           ; 02069BE0 6b1400eb
	ldr      r0, [r0, #0x61c]         ; 02069BE4 1c0690e5
	cmp      r0, #0x10                ; 02069BE8 100050e3
	bne      .loc_0206A224            ; 02069BEC 8c01001a
	cmp      r4, #0                   ; 02069BF0 000054e3
	beq      .loc_0206A224            ; 02069BF4 8a01000a
	ldr      r1, [r4]                 ; 02069BF8 001094e5
	ldr      r0, [r7]                 ; 02069BFC 000097e5
	cmp      r1, r0                   ; 02069C00 000051e1
	bne      .loc_0206A224            ; 02069C04 8601001a
	bl       GameGetContext           ; 02069C08 611400eb
	ldrb     r1, [r0, #0x620]         ; 02069C0C 2016d0e5
	add      r1, r1, #1               ; 02069C10 011081e2
	strb     r1, [r0, #0x620]         ; 02069C14 2016c0e5
	mov      r0, #0                   ; 02069C18 0000a0e3
	bl       Sub_0206B0BC             ; 02069C1C 260500eb
	b        .loc_0206A224            ; 02069C20 7f0100ea
.loc_02069C24:
	mov      r5, #1                   ; 02069C24 0150a0e3
	bl       GameGetContext           ; 02069C28 591400eb
	ldr      r0, [r0, #0x61c]         ; 02069C2C 1c0690e5
	cmp      r0, #1                   ; 02069C30 010050e3
	bne      .loc_0206A224            ; 02069C34 7a01001a
	bl       GameGetContext           ; 02069C38 551400eb
	ldr      r0, [r0, #0x554]         ; 02069C3C 540590e5
	cmp      r8, r0                   ; 02069C40 000058e1
	bne      .loc_0206A224            ; 02069C44 7601001a
	ldr      sb, [r7]                 ; 02069C48 009097e5
	bl       GameGetContext           ; 02069C4C 501400eb
	ldr      r2, [r7, #8]             ; 02069C50 082097e5
	add      r1, r0, #0x154           ; 02069C54 551f80e2
	and      sl, r2, #0xff            ; 02069C58 ffa002e2
	mov      r0, sl                   ; 02069C5C 0a00a0e1
	add      r6, r1, #0x400           ; 02069C60 016b81e2
	bl       Sub_020648F4             ; 02069C64 22ebffeb
	cmp      r0, #0                   ; 02069C68 000050e3
	beq      .loc_02069CA8            ; 02069C6C 0d00000a
	add      r0, sp, #0x10            ; 02069C70 10008de2
	str      sb, [sp, #0x10]          ; 02069C74 10908de5
	stm      sp, {r0, r5}             ; 02069C78 21008de8
	ldrh     r3, [r6, #0xc]           ; 02069C7C bc30d6e1
	ldr      r2, [r6, #4]             ; 02069C80 042096e5
	mov      r1, r8                   ; 02069C84 0810a0e1
	mov      r0, #9                   ; 02069C88 0900a0e3
	bl       Sub_02068D94             ; 02069C8C 40fcffeb
	bl       Sub_0206A80C             ; 02069C90 dd0200eb
	cmp      r0, #0                   ; 02069C94 000050e3
	beq      .loc_0206A224            ; 02069C98 6101000a
	add      sp, sp, #0x170           ; 02069C9C 17de8de2
	mov      r0, #0                   ; 02069CA0 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02069CA4 f88fbde8
.loc_02069CA8:
	bl       GameGetContext           ; 02069CA8 391400eb
	mov      r5, r0                   ; 02069CAC 0050a0e1
	bl       GameGetContext           ; 02069CB0 371400eb
	add      r1, r5, #0x17c           ; 02069CB4 5f1f85e2
	add      r0, r0, #0x154           ; 02069CB8 550f80e2
	add      r5, r1, #0x400           ; 02069CBC 015b81e2
	add      r8, r0, #0x400           ; 02069CC0 018b80e2
	ldm      r8!, {r0, r1, r2, r3}    ; 02069CC4 0f00b8e8
	stm      r5!, {r0, r1, r2, r3}    ; 02069CC8 0f00a5e8
	ldm      r8!, {r0, r1, r2, r3}    ; 02069CCC 0f00b8e8
	stm      r5!, {r0, r1, r2, r3}    ; 02069CD0 0f00a5e8
	ldm      r8, {r0, r1}             ; 02069CD4 030098e8
	stm      r5, {r0, r1}             ; 02069CD8 030085e8
	str      sb, [r6]                 ; 02069CDC 009086e5
	strb     sl, [r6, #0x16]          ; 02069CE0 16a0c6e5
	ldr      r1, [r7, #0xc]           ; 02069CE4 0c1097e5
	mov      r0, #5                   ; 02069CE8 0500a0e3
	str      r1, [r6, #4]             ; 02069CEC 041086e5
	ldr      r1, [r7, #0x10]          ; 02069CF0 101097e5
	strh     r1, [r6, #0xc]           ; 02069CF4 bc10c6e1
	ldr      r1, [r7, #0x14]          ; 02069CF8 141097e5
	str      r1, [r6, #8]             ; 02069CFC 081086e5
	ldr      r1, [r7, #0x18]          ; 02069D00 181097e5
	strh     r1, [r6, #0xe]           ; 02069D04 be10c6e1
	ldr      r1, [r7, #0x1c]          ; 02069D08 1c1097e5
	strb     r1, [r6, #0x17]          ; 02069D0C 1710c6e5
	ldrb     r2, [r7, #0x20]          ; 02069D10 2020d7e5
	ldrb     r1, [r7, #0x21]          ; 02069D14 2110d7e5
	strb     r2, [r6, #0x24]          ; 02069D18 2420c6e5
	strb     r1, [r6, #0x25]          ; 02069D1C 2510c6e5
	ldrb     r2, [r7, #0x22]          ; 02069D20 2220d7e5
	ldrb     r1, [r7, #0x23]          ; 02069D24 2310d7e5
	strb     r2, [r6, #0x26]          ; 02069D28 2620c6e5
	strb     r1, [r6, #0x27]          ; 02069D2C 2710c6e5
	bl       GameSetScene             ; 02069D30 1b1400eb
	bl       GameGetContext           ; 02069D34 161400eb
	str      r4, [r0, #0x644]         ; 02069D38 444680e5
	bl       GameGetContext           ; 02069D3C 141400eb
	str      r4, [r0, #0x638]         ; 02069D40 384680e5
	mov      r2, r6                   ; 02069D44 0620a0e1
	mov      r0, r4                   ; 02069D48 0400a0e1
	mov      r1, r4                   ; 02069D4C 0410a0e1
	bl       Sub_02068AAC             ; 02069D50 55fbffeb
	b        .loc_0206A224            ; 02069D54 320100ea
.loc_02069D58:
	bl       GameGetContext           ; 02069D58 0d1400eb
	ldr      r0, [r0, #0x61c]         ; 02069D5C 1c0690e5
	cmp      r0, #1                   ; 02069D60 010050e3
	bne      .loc_0206A224            ; 02069D64 2e01001a
	bl       Sub_0206F1B0             ; 02069D68 101500eb
	ldr      r0, [r0]                 ; 02069D6C 000090e5
	cmp      r8, r0                   ; 02069D70 000058e1
	bne      .loc_0206A224            ; 02069D74 2a01001a
	ldr      r0, [r7, #4]             ; 02069D78 040097e5
	ldr      r4, [r7]                 ; 02069D7C 004097e5
	and      r5, r0, #0xff            ; 02069D80 ff5000e2
	bl       GameGetContext           ; 02069D84 021400eb
	ldr      r0, [r0, #0x554]         ; 02069D88 540590e5
	cmp      r4, r0                   ; 02069D8C 000054e1
	bne      .loc_02069DA4            ; 02069D90 0300001a
	bl       GameGetContext           ; 02069D94 fe1300eb
	ldrb     r0, [r0, #0x56a]         ; 02069D98 6a05d0e5
	cmp      r5, r0                   ; 02069D9C 000055e1
	beq      .loc_0206A224            ; 02069DA0 1f01000a
.loc_02069DA4:
	bl       GameGetContext           ; 02069DA4 fa1300eb
	strb     r5, [r0, #0x56a]         ; 02069DA8 6a55c0e5
	bl       GameGetContext           ; 02069DAC f81300eb
	str      r4, [r0, #0x554]         ; 02069DB0 544580e5
	b        .loc_0206A224            ; 02069DB4 1a0100ea
.loc_02069DB8:
	bl       GameGetContext           ; 02069DB8 f51300eb
	ldr      r0, [r0, #0x554]         ; 02069DBC 540590e5
	cmp      r8, r0                   ; 02069DC0 000058e1
	bne      .loc_0206A224            ; 02069DC4 1601001a
	bl       GameGetContext           ; 02069DC8 f11300eb
	ldrb     r0, [r0, #0x15]          ; 02069DCC 1500d0e5
	cmp      r0, #0                   ; 02069DD0 000050e3
	beq      .loc_02069DE8            ; 02069DD4 0300000a
	bl       GameGetContext           ; 02069DD8 ed1300eb
	ldrb     r0, [r0, #0x15]          ; 02069DDC 1500d0e5
	cmp      r0, #1                   ; 02069DE0 010050e3
	bne      .loc_02069E04            ; 02069DE4 0600001a
.loc_02069DE8:
	mov      r0, r8                   ; 02069DE8 0800a0e1
	bl       Sub_0206AF8C             ; 02069DEC 660400eb
	cmp      r0, #0                   ; 02069DF0 000050e3
	bne      .loc_0206A224            ; 02069DF4 0a01001a
	add      sp, sp, #0x170           ; 02069DF8 17de8de2
	mov      r0, #0                   ; 02069DFC 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02069E00 f88fbde8
.loc_02069E04:
	bl       GameGetContext           ; 02069E04 e21300eb
	ldrb     r0, [r0, #0x14]          ; 02069E08 1400d0e5
	cmp      r0, #3                   ; 02069E0C 030050e3
	bne      .loc_0206A224            ; 02069E10 0301001a
	bl       GameGetContext           ; 02069E14 de1300eb
	str      r8, [r0, #0x680]         ; 02069E18 808680e5
	bl       Sub_0206BCE8             ; 02069E1C b10700eb
	mov      r0, #0                   ; 02069E20 0000a0e3
	bl       Sub_0206BA24             ; 02069E24 fe0600eb
	b        .loc_0206A224            ; 02069E28 fd0000ea
.loc_02069E2C:
	ldr      r2, [r7]                 ; 02069E2C 002097e5
	mov      r0, r8                   ; 02069E30 0800a0e1
	mov      r1, sb                   ; 02069E34 0910a0e1
	bl       Sub_0206C518             ; 02069E38 b60900eb
	cmp      r0, #0                   ; 02069E3C 000050e3
	bne      .loc_0206A224            ; 02069E40 f700001a
	add      sp, sp, #0x170           ; 02069E44 17de8de2
	mov      r0, #0                   ; 02069E48 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02069E4C f88fbde8
.loc_02069E50:
	bl       Sub_0206F1B0             ; 02069E50 d61400eb
	cmp      r0, #0                   ; 02069E54 000050e3
	addeq    sp, sp, #0x170           ; 02069E58 17de8d02
	moveq    r0, #1                   ; 02069E5C 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02069E60 f88fbd08
	ldr      r0, [r0]                 ; 02069E64 000090e5
	cmp      r8, r0                   ; 02069E68 000058e1
	addne    sp, sp, #0x170           ; 02069E6C 17de8d12
	movne    r0, #1                   ; 02069E70 0100a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02069E74 f88fbd18
	bl       GameGetContext           ; 02069E78 c51300eb
	ldrb     r8, [r0, #0x629]         ; 02069E7C 2986d0e5
	bl       GameGetContext           ; 02069E80 c31300eb
	mov      r1, #1                   ; 02069E84 0110a0e3
	strb     r1, [r0, #0x629]         ; 02069E88 2916c0e5
	cmp      r6, #0                   ; 02069E8C 000056e3
	mov      r5, #0                   ; 02069E90 0050a0e3
	ble      .loc_02069EF0            ; 02069E94 150000da
.loc_02069E98:
	ldr      r0, [r7, r5, lsl #2]     ; 02069E98 050197e7
	bl       Sub_0206F204             ; 02069E9C d81400eb
	movs     sl, r0                   ; 02069EA0 00a0b0e1
	bne      .loc_02069ED4            ; 02069EA4 0a00001a
	ldr      sb, [r7, r5, lsl #2]     ; 02069EA8 059197e7
	bl       GameGetContext           ; 02069EAC b81300eb
	ldr      r0, [r0, #0x57c]         ; 02069EB0 7c0590e5
	cmp      r0, sb                   ; 02069EB4 090050e1
	bne      .loc_02069ED4            ; 02069EB8 0500001a
	bl       GameGetContext           ; 02069EBC b41300eb
	ldrb     r0, [r0, #0x592]         ; 02069EC0 9205d0e5
	bl       Sub_02064CA4             ; 02069EC4 76ebffeb
	bl       GameGetContext           ; 02069EC8 b11300eb
	str      r4, [r0, #0x57c]         ; 02069ECC 7c4580e5
	b        .loc_02069EE4            ; 02069ED0 030000ea
.loc_02069ED4:
	cmp      sl, #0                   ; 02069ED4 00005ae3
	beq      .loc_02069EE4            ; 02069ED8 0100000a
	ldrb     r0, [sl, #0x16]          ; 02069EDC 1600dae5
	bl       Sub_02064CA4             ; 02069EE0 6febffeb
.loc_02069EE4:
	add      r5, r5, #1               ; 02069EE4 015085e2
	cmp      r5, r6                   ; 02069EE8 060055e1
	blt      .loc_02069E98            ; 02069EEC e9ffffba
.loc_02069EF0:
	bl       GameGetContext           ; 02069EF0 a71300eb
	strb     r8, [r0, #0x629]         ; 02069EF4 2986c0e5
	b        .loc_0206A224            ; 02069EF8 c90000ea
.loc_02069EFC:
	bl       Sub_0206F3AC             ; 02069EFC 2a1500eb
	cmp      r0, #0                   ; 02069F00 000050e3
	beq      .loc_0206A224            ; 02069F04 c600000a
	bl       GameGetContext           ; 02069F08 a11300eb
	ldr      r0, [r0, #0x554]         ; 02069F0C 540590e5
	cmp      r8, r0                   ; 02069F10 000058e1
	bne      .loc_0206A224            ; 02069F14 c200001a
	str      r4, [sp]                 ; 02069F18 00408de5
	mov      r1, r8                   ; 02069F1C 0810a0e1
	mov      r2, sl                   ; 02069F20 0a20a0e1
	mov      r3, fp                   ; 02069F24 0b30a0e1
	mov      r0, #0x41                ; 02069F28 4100a0e3
	str      r4, [sp, #4]             ; 02069F2C 04408de5
	bl       Sub_02068D94             ; 02069F30 97fbffeb
	bl       Sub_0206A80C             ; 02069F34 340200eb
	cmp      r0, #0                   ; 02069F38 000050e3
	beq      .loc_0206A224            ; 02069F3C b800000a
	add      sp, sp, #0x170           ; 02069F40 17de8de2
	mov      r0, r4                   ; 02069F44 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02069F48 f88fbde8
.loc_02069F4C:
	bl       GameGetContext           ; 02069F4C 901300eb
	ldrb     r0, [r0, #0xd]           ; 02069F50 0d00d0e5
	cmp      r0, #0                   ; 02069F54 000050e3
	beq      .loc_0206A224            ; 02069F58 b100000a
	bl       Sub_0206E354             ; 02069F5C fc1000eb
	cmp      r0, #0                   ; 02069F60 000050e3
	addne    sp, sp, #0x170           ; 02069F64 17de8d12
	movne    r0, #0                   ; 02069F68 0000a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02069F6C f88fbd18
	bl       GameGetContext           ; 02069F70 871300eb
	mov      r6, #1                   ; 02069F74 0160a0e3
	ldr      r0, [r0, #0x678]         ; 02069F78 780690e5
	mov      r1, r6                   ; 02069F7C 0610a0e1
	bl       Sub_0206CAF0             ; 02069F80 da0a00eb
	mov      r5, r0                   ; 02069F84 0050a0e1
	cmp      r5, #0xff                ; 02069F88 ff0055e3
	addeq    sp, sp, #0x170           ; 02069F8C 17de8d02
	moveq    r0, #0                   ; 02069F90 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02069F94 f88fbd08
	mov      r0, r8                   ; 02069F98 0800a0e1
	mov      r1, r6                   ; 02069F9C 0610a0e1
	bl       Sub_0206CAF0             ; 02069FA0 d20a00eb
	cmp      r0, #0xff                ; 02069FA4 ff0050e3
	addeq    sp, sp, #0x170           ; 02069FA8 17de8d02
	moveq    r0, #0                   ; 02069FAC 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02069FB0 f88fbd08
	mov      r7, #0                   ; 02069FB4 0070a0e3
	mov      r0, r7                   ; 02069FB8 0700a0e1
	bl       Sub_0206F1D4             ; 02069FBC 841400eb
	ldr      r0, [r0]                 ; 02069FC0 000090e5
	cmp      r8, r0                   ; 02069FC4 000058e1
	bne      .loc_02069FE0            ; 02069FC8 0400001a
	bl       GameGetContext           ; 02069FCC 701300eb
	ldr      r0, [r0, #0x788]         ; 02069FD0 880790e5
	tst      r0, r6, lsl r5           ; 02069FD4 160510e1
	moveq    r6, r7                   ; 02069FD8 0760a001
	mov      r7, r6                   ; 02069FDC 0670a0e1
.loc_02069FE0:
	mov      r0, #0x53                ; 02069FE0 5300a0e3
	cmp      r7, #0                   ; 02069FE4 000057e3
	moveq    r0, #0x54                ; 02069FE8 5400a003
	str      r4, [sp]                 ; 02069FEC 00408de5
	mov      r1, r8                   ; 02069FF0 0810a0e1
	mov      r2, sl                   ; 02069FF4 0a20a0e1
	mov      r3, fp                   ; 02069FF8 0b30a0e1
	and      r0, r0, #0xff            ; 02069FFC ff0000e2
	str      r4, [sp, #4]             ; 0206A000 04408de5
	bl       Sub_02068D94             ; 0206A004 62fbffeb
	bl       Sub_0206A80C             ; 0206A008 ff0100eb
	cmp      r0, #0                   ; 0206A00C 000050e3
	addne    sp, sp, #0x170           ; 0206A010 17de8d12
	movne    r0, r4                   ; 0206A014 0400a011
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206A018 f88fbd18
	bl       OsGetTick                ; 0206A01C 8672feeb
	mov      r4, r0                   ; 0206A020 0040a0e1
	mov      r5, r1                   ; 0206A024 0150a0e1
	bl       GameGetContext           ; 0206A028 591300eb
	str      r4, [r0, #0x670]         ; 0206A02C 704680e5
	str      r5, [r0, #0x674]         ; 0206A030 745680e5
	cmp      r7, #0                   ; 0206A034 000057e3
	beq      .loc_0206A224            ; 0206A038 7900000a
	bl       GameGetContext           ; 0206A03C 541300eb
	ldr      r0, [r0, #0x61c]         ; 0206A040 1c0690e5
	cmp      r0, #0xa                 ; 0206A044 0a0050e3
	bne      .loc_0206A224            ; 0206A048 7500001a
	mov      r0, #1                   ; 0206A04C 0100a0e3
	bl       GameSetScene             ; 0206A050 531300eb
	bl       Timer_0206EE3C           ; 0206A054 781300eb
	b        .loc_0206A224            ; 0206A058 710000ea
.loc_0206A05C:
	bl       GameGetContext           ; 0206A05C 4c1300eb
	ldrb     r0, [r0, #0xd]           ; 0206A060 0d00d0e5
	cmp      r0, #0                   ; 0206A064 000050e3
	beq      .loc_0206A224            ; 0206A068 6d00000a
	bl       Sub_0206E354             ; 0206A06C b81000eb
	cmp      r0, #0                   ; 0206A070 000050e3
	beq      .loc_0206A224            ; 0206A074 6a00000a
	mov      r0, r8                   ; 0206A078 0800a0e1
	mov      r1, r6                   ; 0206A07C 0610a0e1
	bl       Sub_0206CAF0             ; 0206A080 9a0a00eb
	mov      r5, r0                   ; 0206A084 0050a0e1
	cmp      r5, #0xff                ; 0206A088 ff0055e3
	addeq    sp, sp, #0x170           ; 0206A08C 17de8d02
	moveq    r0, #0                   ; 0206A090 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206A094 f88fbd08
	bl       GameGetContext           ; 0206A098 3d1300eb
	ldr      r1, [r0, #0x788]         ; 0206A09C 881790e5
	mov      r2, sl                   ; 0206A0A0 0a20a0e1
	orr      r1, r1, r6, lsl r5       ; 0206A0A4 161581e1
	str      r1, [r0, #0x788]         ; 0206A0A8 881780e5
	str      r4, [sp]                 ; 0206A0AC 00408de5
	mov      r1, r8                   ; 0206A0B0 0810a0e1
	mov      r3, fp                   ; 0206A0B4 0b30a0e1
	mov      r0, #0x53                ; 0206A0B8 5300a0e3
	str      r4, [sp, #4]             ; 0206A0BC 04408de5
	bl       Sub_02068D94             ; 0206A0C0 33fbffeb
	bl       Sub_0206A80C             ; 0206A0C4 d00100eb
	cmp      r0, #0                   ; 0206A0C8 000050e3
	beq      .loc_0206A224            ; 0206A0CC 5400000a
	add      sp, sp, #0x170           ; 0206A0D0 17de8de2
	mov      r0, r4                   ; 0206A0D4 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206A0D8 f88fbde8
.loc_0206A0DC:
	bl       GameGetContext           ; 0206A0DC 2c1300eb
	ldrb     r0, [r0, #0xd]           ; 0206A0E0 0d00d0e5
	cmp      r0, #0                   ; 0206A0E4 000050e3
	beq      .loc_0206A224            ; 0206A0E8 4d00000a
	bl       GameGetContextField50    ; 0206A0EC 681300eb
	mov      r4, r0                   ; 0206A0F0 0040a0e1
	bl       GameGetContext           ; 0206A0F4 261300eb
	ldrb     r2, [r0, #0x79d]         ; 0206A0F8 9d27d0e5
	add      r1, r4, r4, lsl #2       ; 0206A0FC 041184e0
	add      r3, r2, #1               ; 0206A100 013082e2
	and      r2, r3, #0xff            ; 0206A104 ff2003e2
	strb     r3, [r0, #0x79d]         ; 0206A108 9d37c0e5
	cmp      r2, r1                   ; 0206A10C 010052e1
	ble      .loc_0206A11C            ; 0206A110 010000da
	bl       Sub_02064480             ; 0206A114 d9e8ffeb
	b        .loc_0206A224            ; 0206A118 410000ea
.loc_0206A11C:
	bl       OsGetTick                ; 0206A11C 4672feeb
	mov      r4, r0                   ; 0206A120 0040a0e1
	mov      r5, r1                   ; 0206A124 0150a0e1
	bl       GameGetContext           ; 0206A128 191300eb
	str      r4, [r0, #0x670]         ; 0206A12C 704680e5
	str      r5, [r0, #0x674]         ; 0206A130 745680e5
	b        .loc_0206A224            ; 0206A134 3a0000ea
.loc_0206A138:
	bl       GameGetContext           ; 0206A138 151300eb
	b        .loc_0206A224            ; 0206A13C 380000ea
.loc_0206A140:
	mov      r0, #0                   ; 0206A140 0000a0e3
	bl       Format_02068604          ; 0206A144 2ef9ffeb
	bl       Timer_0206CB68           ; 0206A148 860a00eb
	mov      r0, #0xc                 ; 0206A14C 0c00a0e3
	b        .loc_020697BC            ; 0206A150 99fdffea
.loc_0206A154:
	ldr      r1, [r7, #8]             ; 0206A154 081097e5
	ldm      r7, {r0, r2}             ; 0206A158 050097e8
	and      r5, r2, #0xff            ; 0206A15C ff5002e2
	and      r8, r1, #0xff            ; 0206A160 ff8001e2
	bl       Sub_0206F204             ; 0206A164 261400eb
	cmp      r0, #0                   ; 0206A168 000050e3
	beq      .loc_0206A224            ; 0206A16C 2c00000a
	bl       Sub_0206EE10             ; 0206A170 261300eb
	cmp      r0, #2                   ; 0206A174 020050e3
	bne      .loc_0206A19C            ; 0206A178 0700001a
	ldr      r0, [r7, #0xc]           ; 0206A17C 0c0097e5
	cmp      r5, #1                   ; 0206A180 010055e3
	and      r0, r0, #0xff            ; 0206A184 ff0000e2
	beq      .loc_0206A224            ; 0206A188 2500000a
	mov      r1, r8                   ; 0206A18C 0810a0e1
	mov      r2, #1                   ; 0206A190 0120a0e3
	bl       Sub_0206E71C             ; 0206A194 601100eb
	b        .loc_0206A224            ; 0206A198 210000ea
.loc_0206A19C:
	bl       Sub_0206EE10             ; 0206A19C 1b1300eb
	cmp      r0, #1                   ; 0206A1A0 010050e3
	bne      .loc_0206A224            ; 0206A1A4 1e00001a
	cmp      r5, #0                   ; 0206A1A8 000055e3
	beq      .loc_0206A224            ; 0206A1AC 1c00000a
	cmp      r6, #2                   ; 0206A1B0 020056e3
	bne      .loc_0206A200            ; 0206A1B4 1100001a
	bl       GameGetContext           ; 0206A1B8 f51200eb
	ldrb     r0, [r0, #0x30]          ; 0206A1BC 3000d0e5
	cmp      r0, #1                   ; 0206A1C0 010050e3
	beq      .loc_0206A224            ; 0206A1C4 1600000a
	bl       GameGetContext           ; 0206A1C8 f11200eb
	mov      r1, #1                   ; 0206A1CC 0110a0e3
	strb     r1, [r0, #0x30]          ; 0206A1D0 3010c0e5
	bl       GameGetContext           ; 0206A1D4 ee1200eb
	mov      r2, #0x1f40              ; 0206A1D8 7d2da0e3
	str      r2, [r0, #0x7cc]         ; 0206A1DC cc2780e5
	str      r4, [r0, #0x7d0]         ; 0206A1E0 d04780e5
	bl       OsGetTick                ; 0206A1E4 1472feeb
	mov      r4, r0                   ; 0206A1E8 0040a0e1
	mov      r5, r1                   ; 0206A1EC 0150a0e1
	bl       GameGetContext           ; 0206A1F0 e71200eb
	str      r4, [r0, #0x20]          ; 0206A1F4 204080e5
	str      r5, [r0, #0x24]          ; 0206A1F8 245080e5
	b        .loc_0206A224            ; 0206A1FC 080000ea
.loc_0206A200:
	bl       GameGetContext           ; 0206A200 e31200eb
	mov      r1, #1                   ; 0206A204 0110a0e3
	strb     r1, [r0, #0x30]          ; 0206A208 3010c0e5
	ldr      r4, [r7, #0xc]           ; 0206A20C 0c4097e5
	bl       GameGetContext           ; 0206A210 df1200eb
	str      r4, [r0, #0x1c]          ; 0206A214 1c4080e5
	b        .loc_0206A224            ; 0206A218 010000ea
.loc_0206A21C:
	mov      r0, r7                   ; 0206A21C 0700a0e1
	bl       Sub_02067EEC             ; 0206A220 31f7ffeb
.loc_0206A224:
	mov      r0, #1                   ; 0206A224 0100a0e3
	add      sp, sp, #0x170           ; 0206A228 17de8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206A22C f88fbde8
	.word    0x00002EE0          ; 0206A230


Sub_0206A234::
; Contains a loop
; arm at 0x0206A234, 0x158 bytes
; calls: GameGetContext, Sub_0206EE10, Sub_0206F358, Sub_0206F6C8, Sub_0206F19C, OsGetTick, Sub_0206A38C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0206A234 f8432de9
	sub      sp, sp, #0x10            ; 0206A238 10d04de2
	mov      sb, r0                   ; 0206A23C 0090a0e1
	mov      r8, r1                   ; 0206A240 0180a0e1
	mov      r7, r2                   ; 0206A244 0270a0e1
	mov      r6, r3                   ; 0206A248 0360a0e1
	bl       GameGetContext           ; 0206A24C d01200eb
	mov      r4, #1                   ; 0206A250 0140a0e3
	strb     r4, [r0, #0x7b4]         ; 0206A254 b447c0e5
	bl       Sub_0206EE10             ; 0206A258 ec1200eb
	cmp      r0, #0                   ; 0206A25C 000050e3
	beq      .loc_0206A348            ; 0206A260 3800000a
	cmp      r0, #1                   ; 0206A264 010050e3
	beq      .loc_0206A278            ; 0206A268 0200000a
	cmp      r0, #2                   ; 0206A26C 020050e3
	beq      .loc_0206A348            ; 0206A270 3400000a
	b        .loc_0206A380            ; 0206A274 410000ea
.loc_0206A278:
	mov      r0, sb                   ; 0206A278 0900a0e1
	bl       Sub_0206F358             ; 0206A27C 351400eb
	cmp      r0, #0                   ; 0206A280 000050e3
	beq      .loc_0206A334            ; 0206A284 2a00000a
	bl       GameGetContext           ; 0206A288 c11200eb
	ldr      r0, [r0, #0x5a4]         ; 0206A28C a40590e5
	cmp      r0, #0                   ; 0206A290 000050e3
	bne      .loc_0206A2D4            ; 0206A294 0e00001a
	bl       GameGetContext           ; 0206A298 bd1200eb
	ldr      r0, [r0, #0x61c]         ; 0206A29C 1c0690e5
	cmp      r0, #1                   ; 0206A2A0 010050e3
	bne      .loc_0206A2CC            ; 0206A2A4 0800001a
	bl       GameGetContext           ; 0206A2A8 b91200eb
	ldr      r0, [r0, #0x57c]         ; 0206A2AC 7c0590e5
	cmp      r0, #0                   ; 0206A2B0 000050e3
	movne    r5, #4                   ; 0206A2B4 0450a013
	bne      .loc_0206A380            ; 0206A2B8 3000001a
	bl       GameGetContext           ; 0206A2BC b41200eb
	str      r4, [r0, #0x5a4]         ; 0206A2C0 a44580e5
	bl       Sub_0206F6C8             ; 0206A2C4 ff1400eb
	b        .loc_0206A30C            ; 0206A2C8 0f0000ea
.loc_0206A2CC:
	mov      r5, #4                   ; 0206A2CC 0450a0e3
	b        .loc_0206A380            ; 0206A2D0 2a0000ea
.loc_0206A2D4:
	bl       GameGetContext           ; 0206A2D4 ae1200eb
	ldr      r0, [r0, #0x61c]         ; 0206A2D8 1c0690e5
	cmp      r0, #3                   ; 0206A2DC 030050e3
	bne      .loc_0206A330            ; 0206A2E0 1200001a
	bl       Sub_0206F19C             ; 0206A2E4 ac1300eb
	mov      r4, r0                   ; 0206A2E8 0040a0e1
	bl       GameGetContext           ; 0206A2EC a81200eb
	ldr      r0, [r0, #0x554]         ; 0206A2F0 540590e5
	cmp      sb, r0                   ; 0206A2F4 000059e1
	bne      .loc_0206A32C            ; 0206A2F8 0b00001a
	ldr      r0, [r4]                 ; 0206A2FC 000094e5
	cmp      r0, sb                   ; 0206A300 090050e1
	movge    r5, #0xff                ; 0206A304 ff50a0a3
	bge      .loc_0206A380            ; 0206A308 1c0000aa
.loc_0206A30C:
	mov      r5, #2                   ; 0206A30C 0250a0e3
	bl       OsGetTick                ; 0206A310 c971feeb
	mov      r4, r0                   ; 0206A314 0040a0e1
	mov      r6, r1                   ; 0206A318 0160a0e1
	bl       GameGetContext           ; 0206A31C 9c1200eb
	str      r4, [r0, #0x768]         ; 0206A320 684780e5
	str      r6, [r0, #0x76c]         ; 0206A324 6c6780e5
	b        .loc_0206A380            ; 0206A328 140000ea
.loc_0206A32C:
	b        .loc_0206A2CC            ; 0206A32C e6ffffea
.loc_0206A330:
	b        .loc_0206A2CC            ; 0206A330 e5ffffea
.loc_0206A334:
	mov      r5, #3                   ; 0206A334 0350a0e3
	bl       GameGetContext           ; 0206A338 951200eb
	mov      r1, #0x14                ; 0206A33C 1410a0e3
	strb     r1, [r0, #0x7b4]         ; 0206A340 b417c0e5
	b        .loc_0206A380            ; 0206A344 0d0000ea
.loc_0206A348:
	ldr      r0, [sp, #0x30]          ; 0206A348 30009de5
	ldr      r1, [sp, #0x34]          ; 0206A34C 34109de5
	str      r0, [sp]                 ; 0206A350 00008de5
	ldr      r0, [sp, #0x38]          ; 0206A354 38009de5
	str      r1, [sp, #4]             ; 0206A358 04108de5
	ldr      r4, [sp, #0x3c]          ; 0206A35C 3c409de5
	str      r0, [sp, #8]             ; 0206A360 08008de5
	mov      r0, sb                   ; 0206A364 0900a0e1
	mov      r1, r8                   ; 0206A368 0810a0e1
	mov      r2, r7                   ; 0206A36C 0720a0e1
	mov      r3, r6                   ; 0206A370 0630a0e1
	str      r4, [sp, #0xc]           ; 0206A374 0c408de5
	bl       Sub_0206A38C             ; 0206A378 030000eb
	mov      r5, r0                   ; 0206A37C 0050a0e1
.loc_0206A380:
	mov      r0, r5                   ; 0206A380 0500a0e1
	add      sp, sp, #0x10            ; 0206A384 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0206A388 f883bde8


Sub_0206A38C::
; Contains a loop
; arm at 0x0206A38C, 0x360 bytes
; calls: Sub_0206F64C, GameGetContext, Sub_020381F4, Sub_02061FE0, Sub_0206C9E0, Thunk_0206E5B8, Sub_020659B8, Sub_0206F204 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0206A38C f8402de9
	mov      r7, r0                   ; 0206A390 0070a0e1
	mov      r6, r1                   ; 0206A394 0160a0e1
	mov      r5, r2                   ; 0206A398 0250a0e1
	mov      r4, r3                   ; 0206A39C 0340a0e1
	bl       Sub_0206F64C             ; 0206A3A0 a91400eb
	cmp      r0, #0                   ; 0206A3A4 000050e3
	beq      .loc_0206A3C0            ; 0206A3A8 0400000a
	bl       GameGetContext           ; 0206A3AC 781200eb
	mov      r1, #0x13                ; 0206A3B0 1310a0e3
	strb     r1, [r0, #0x7b4]         ; 0206A3B4 b417c0e5
	mov      r0, #3                   ; 0206A3B8 0300a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0206A3BC f880bde8
.loc_0206A3C0:
	ldr      r0, [sp, #0x24]          ; 0206A3C0 24009de5
	cmp      r0, #0                   ; 0206A3C4 000050e3
	beq      .loc_0206A3E0            ; 0206A3C8 0400000a
	bl       GameGetContext           ; 0206A3CC 701200eb
	mov      r1, #0x18                ; 0206A3D0 1810a0e3
	strb     r1, [r0, #0x7b4]         ; 0206A3D4 b417c0e5
	mov      r0, #3                   ; 0206A3D8 0300a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0206A3DC f880bde8
.loc_0206A3E0:
	ldr      r0, [sp, #0x18]          ; 0206A3E0 18009de5
	cmp      r0, #0                   ; 0206A3E4 000050e3
	bne      .loc_0206A4EC            ; 0206A3E8 3f00001a
	cmp      r4, #0                   ; 0206A3EC 000054e3
	bne      .loc_0206A404            ; 0206A3F0 0300001a
	bl       GameGetContext           ; 0206A3F4 661200eb
	ldrb     r0, [r0, #0x15]          ; 0206A3F8 1500d0e5
	cmp      r0, #0                   ; 0206A3FC 000050e3
	bne      .loc_0206A434            ; 0206A400 0b00001a
.loc_0206A404:
	cmp      r4, #1                   ; 0206A404 010054e3
	bne      .loc_0206A41C            ; 0206A408 0300001a
	bl       GameGetContext           ; 0206A40C 601200eb
	ldrb     r0, [r0, #0x15]          ; 0206A410 1500d0e5
	cmp      r0, #1                   ; 0206A414 010050e3
	bne      .loc_0206A434            ; 0206A418 0500001a
.loc_0206A41C:
	cmp      r4, #3                   ; 0206A41C 030054e3
	bne      .loc_0206A448            ; 0206A420 0800001a
	bl       GameGetContext           ; 0206A424 5a1200eb
	ldrb     r0, [r0, #0x15]          ; 0206A428 1500d0e5
	cmp      r0, #2                   ; 0206A42C 020050e3
	beq      .loc_0206A448            ; 0206A430 0400000a
.loc_0206A434:
	bl       GameGetContext           ; 0206A434 561200eb
	mov      r1, #0x12                ; 0206A438 1210a0e3
	strb     r1, [r0, #0x7b4]         ; 0206A43C b417c0e5
	mov      r0, #3                   ; 0206A440 0300a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0206A444 f880bde8
.loc_0206A448:
	bl       GameGetContext           ; 0206A448 511200eb
	ldrb     r0, [r0, #0x15]          ; 0206A44C 1500d0e5
	cmp      r0, #1                   ; 0206A450 010050e3
	bne      .loc_0206A4AC            ; 0206A454 1400001a
	bl       GameGetContext           ; 0206A458 4d1200eb
	ldr      r0, [r0]                 ; 0206A45C 000090e5
	mov      r1, r7                   ; 0206A460 0710a0e1
	bl       Sub_020381F4             ; 0206A464 6237ffeb
	cmp      r0, #0                   ; 0206A468 000050e3
	beq      .loc_0206A480            ; 0206A46C 0300000a
	mov      r0, r7                   ; 0206A470 0700a0e1
	bl       Sub_02061FE0             ; 0206A474 d9deffeb
	cmn      r0, #1                   ; 0206A478 010070e3
	bne      .loc_0206A488            ; 0206A47C 0100001a
.loc_0206A480:
	mov      r0, #0xff                ; 0206A480 ff00a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0206A484 f880bde8
.loc_0206A488:
	mov      r0, r7                   ; 0206A488 0700a0e1
	bl       Sub_0206C9E0             ; 0206A48C 530900eb
	cmp      r0, #0                   ; 0206A490 000050e3
	bne      .loc_0206A4EC            ; 0206A494 1400001a
	bl       GameGetContext           ; 0206A498 3d1200eb
	mov      r1, #0x15                ; 0206A49C 1510a0e3
	strb     r1, [r0, #0x7b4]         ; 0206A4A0 b417c0e5
	mov      r0, #3                   ; 0206A4A4 0300a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0206A4A8 f880bde8
.loc_0206A4AC:
	bl       GameGetContext           ; 0206A4AC 381200eb
	ldrb     r0, [r0, #0x15]          ; 0206A4B0 1500d0e5
	cmp      r0, #2                   ; 0206A4B4 020050e3
	bne      .loc_0206A4EC            ; 0206A4B8 0b00001a
	bl       GameGetContext           ; 0206A4BC 341200eb
	ldr      r0, [r0]                 ; 0206A4C0 000090e5
	mov      r1, r7                   ; 0206A4C4 0710a0e1
	bl       Sub_020381F4             ; 0206A4C8 4937ffeb
	cmp      r0, #0                   ; 0206A4CC 000050e3
	beq      .loc_0206A4E4            ; 0206A4D0 0300000a
	mov      r0, r7                   ; 0206A4D4 0700a0e1
	bl       Sub_02061FE0             ; 0206A4D8 c0deffeb
	cmn      r0, #1                   ; 0206A4DC 010070e3
	bne      .loc_0206A4EC            ; 0206A4E0 0100001a
.loc_0206A4E4:
	mov      r0, #0xff                ; 0206A4E4 ff00a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0206A4E8 f880bde8
.loc_0206A4EC:
	bl       GameGetContext           ; 0206A4EC 281200eb
	mov      r4, r0                   ; 0206A4F0 0040a0e1
	bl       Thunk_0206E5B8           ; 0206A4F4 2f1000eb
	ldrb     r1, [r4, #0x17]          ; 0206A4F8 1710d4e5
	add      r1, r1, #1               ; 0206A4FC 011081e2
	cmp      r1, r0                   ; 0206A500 000051e1
	bne      .loc_0206A51C            ; 0206A504 0400001a
	mov      r4, #3                   ; 0206A508 0340a0e3
	bl       GameGetContext           ; 0206A50C 201200eb
	mov      r1, #0x10                ; 0206A510 1010a0e3
.loc_0206A514:
	strb     r1, [r0, #0x7b4]         ; 0206A514 b417c0e5
	b        .loc_0206A67C            ; 0206A518 570000ea
.loc_0206A51C:
	bl       GameGetContext           ; 0206A51C 1c1200eb
	ldr      r0, [r0, #0x61c]         ; 0206A520 1c0690e5
	cmp      r0, #0x16                ; 0206A524 160050e3
	moveq    r4, #4                   ; 0206A528 0440a003
	beq      .loc_0206A67C            ; 0206A52C 5200000a
	bl       Sub_020659B8             ; 0206A530 20edffeb
	cmp      r0, #0                   ; 0206A534 000050e3
	bne      .loc_0206A54C            ; 0206A538 0300001a
	bl       GameGetContext           ; 0206A53C 141200eb
	ldr      r0, [r0, #0x48]          ; 0206A540 480090e5
	cmp      r0, #0                   ; 0206A544 000050e3
	beq      .loc_0206A55C            ; 0206A548 0300000a
.loc_0206A54C:
	mov      r4, #3                   ; 0206A54C 0340a0e3
	bl       GameGetContext           ; 0206A550 0f1200eb
	mov      r1, #0x11                ; 0206A554 1110a0e3
	b        .loc_0206A514            ; 0206A558 edffffea
.loc_0206A55C:
	bl       GameGetContext           ; 0206A55C 0c1200eb
	ldr      r1, [sp, #0x1c]          ; 0206A560 1c109de5
	ldr      r0, [r0, #0x7b0]         ; 0206A564 b00790e5
	cmp      r1, r0                   ; 0206A568 000051e1
	beq      .loc_0206A580            ; 0206A56C 0300000a
	mov      r4, #3                   ; 0206A570 0340a0e3
	bl       GameGetContext           ; 0206A574 061200eb
	mov      r1, #0x12                ; 0206A578 1210a0e3
	b        .loc_0206A514            ; 0206A57C e4ffffea
.loc_0206A580:
	mov      r0, r7                   ; 0206A580 0700a0e1
	bl       Sub_0206F204             ; 0206A584 1e1300eb
	cmp      r0, #0                   ; 0206A588 000050e3
	movne    r4, #0xff                ; 0206A58C ff40a013
	bne      .loc_0206A67C            ; 0206A590 3900001a
	bl       GameGetContext           ; 0206A594 fe1100eb
	ldr      r0, [r0, #0x61c]         ; 0206A598 1c0690e5
	cmp      r0, #0xd                 ; 0206A59C 0d0050e3
	beq      .loc_0206A5C4            ; 0206A5A0 0700000a
	bl       GameGetContext           ; 0206A5A4 fa1100eb
	ldr      r0, [r0, #0x61c]         ; 0206A5A8 1c0690e5
	cmp      r0, #2                   ; 0206A5AC 020050e3
	beq      .loc_0206A5C4            ; 0206A5B0 0300000a
	bl       GameGetContext           ; 0206A5B4 f61100eb
	ldr      r0, [r0, #0x61c]         ; 0206A5B8 1c0690e5
	cmp      r0, #3                   ; 0206A5BC 030050e3
	bne      .loc_0206A5F4            ; 0206A5C0 0b00001a
.loc_0206A5C4:
	bl       GameGetContext           ; 0206A5C4 f21100eb
	ldr      r0, [r0, #0x5d8]         ; 0206A5C8 d80590e5
	cmp      r0, #0                   ; 0206A5CC 000050e3
	bne      .loc_0206A5E8            ; 0206A5D0 0400001a
	bl       GameGetContext           ; 0206A5D4 ee1100eb
	add      r0, r0, #0x500           ; 0206A5D8 050c80e2
	ldrh     r0, [r0, #0xd4]          ; 0206A5DC b40dd0e1
	cmp      r0, #0                   ; 0206A5E0 000050e3
	beq      .loc_0206A5F4            ; 0206A5E4 0200000a
.loc_0206A5E8:
	cmp      r6, #0                   ; 0206A5E8 000056e3
	cmpeq    r5, #0                   ; 0206A5EC 00005503
	bne      .loc_0206A620            ; 0206A5F0 0a00001a
.loc_0206A5F4:
	bl       GameGetContext           ; 0206A5F4 e61100eb
	ldr      r0, [r0, #0x61c]         ; 0206A5F8 1c0690e5
	cmp      r0, #0xe                 ; 0206A5FC 0e0050e3
	bne      .loc_0206A618            ; 0206A600 0400001a
	bl       GameGetContext           ; 0206A604 e21100eb
	ldr      r0, [r0, #0x5dc]         ; 0206A608 dc0590e5
	cmp      r7, r0                   ; 0206A60C 000057e1
	moveq    r4, #0xff                ; 0206A610 ff40a003
	beq      .loc_0206A67C            ; 0206A614 1800000a
.loc_0206A618:
	mov      r4, #4                   ; 0206A618 0440a0e3
	b        .loc_0206A67C            ; 0206A61C 160000ea
.loc_0206A620:
	bl       GameGetContext           ; 0206A620 db1100eb
	ldrb     r0, [r0, #0x14]          ; 0206A624 1400d0e5
	cmp      r0, #2                   ; 0206A628 020050e3
	beq      .loc_0206A678            ; 0206A62C 1100000a
	bl       GameGetContext           ; 0206A630 d71100eb
	ldr      r0, [r0, #0x67c]         ; 0206A634 7c0690e5
	cmp      r0, #0                   ; 0206A638 000050e3
	beq      .loc_0206A678            ; 0206A63C 0d00000a
	bl       GameGetContext           ; 0206A640 d31100eb
	ldr      r0, [r0, #0x67c]         ; 0206A644 7c0690e5
	cmp      r7, r0                   ; 0206A648 000057e1
	bne      .loc_0206A668            ; 0206A64C 0500001a
	bl       GameGetContext           ; 0206A650 cf1100eb
	ldr      r0, [r0, #0x678]         ; 0206A654 780690e5
	cmp      r0, r7                   ; 0206A658 070050e1
	movlt    r4, #2                   ; 0206A65C 0240a0b3
	movge    r4, #0xff                ; 0206A660 ff40a0a3
	b        .loc_0206A67C            ; 0206A664 040000ea
.loc_0206A668:
	mov      r4, #3                   ; 0206A668 0340a0e3
	bl       GameGetContext           ; 0206A66C c81100eb
	mov      r1, #0x17                ; 0206A670 1710a0e3
	b        .loc_0206A514            ; 0206A674 a6ffffea
.loc_0206A678:
	mov      r4, #2                   ; 0206A678 0240a0e3
.loc_0206A67C:
	cmp      r4, #2                   ; 0206A67C 020054e3
	bne      .loc_0206A6E4            ; 0206A680 1700001a
	bl       GameGetContext           ; 0206A684 c21100eb
	ldr      r0, [r0, #0x7b8]         ; 0206A688 b80790e5
	cmp      r0, #0                   ; 0206A68C 000050e3
	beq      .loc_0206A6D0            ; 0206A690 0e00000a
	bl       GameGetContext           ; 0206A694 be1100eb
	mov      r5, r0                   ; 0206A698 0050a0e1
	bl       GameGetContext           ; 0206A69C bc1100eb
	mov      r1, r0                   ; 0206A6A0 0010a0e1
	ldr      r0, [sp, #0x20]          ; 0206A6A4 20009de5
	ldr      r1, [r1, #0x7c0]         ; 0206A6A8 c01791e5
	ldr      r2, [r5, #0x7b8]         ; 0206A6AC b82795e5
	blx      r2                       ; 0206A6B0 32ff2fe1
	cmp      r0, #0                   ; 0206A6B4 000050e3
	bne      .loc_0206A6D0            ; 0206A6B8 0400001a
	bl       GameGetContext           ; 0206A6BC b41100eb
	mov      r1, #0x16                ; 0206A6C0 1610a0e3
	strb     r1, [r0, #0x7b4]         ; 0206A6C4 b417c0e5
	mov      r0, #3                   ; 0206A6C8 0300a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0206A6CC f880bde8
.loc_0206A6D0:
	bl       Sub_0206EE10             ; 0206A6D0 ce1100eb
	cmp      r0, #0                   ; 0206A6D4 000050e3
	bne      .loc_0206A6E4            ; 0206A6D8 0100001a
	mov      r0, #1                   ; 0206A6DC 0100a0e3
	bl       Sub_0206E42C             ; 0206A6E0 510f00eb
.loc_0206A6E4:
	mov      r0, r4                   ; 0206A6E4 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0206A6E8 f880bde8


Sub_0206A6EC::
; Contains a loop
; arm at 0x0206A6EC, 0x120 bytes
; calls: GameGetContext, Sub_0204C144, Sub_0206F2CC, Sub_0206F19C, GameGetContextField50, Sub_0206F1D4, Sub_02068D94
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0206A6EC f0412de9
	sub      sp, sp, #0x48            ; 0206A6F0 48d04de2
	mov      r4, r0                   ; 0206A6F4 0040a0e1
	bl       GameGetContext           ; 0206A6F8 a51100eb
	ldrb     r0, [r0, #0x18]          ; 0206A6FC 1800d0e5
	cmp      r0, #0                   ; 0206A700 000050e3
	beq      .loc_0206A720            ; 0206A704 0500000a
	bl       GameGetContext           ; 0206A708 a11100eb
	ldr      r0, [r0, #0x5dc]         ; 0206A70C dc0590e5
	cmp      r4, r0                   ; 0206A710 000054e1
	addeq    sp, sp, #0x48            ; 0206A714 48d08d02
	moveq    r0, #0                   ; 0206A718 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 0206A71C f081bd08
.loc_0206A720:
	bl       GameGetContext           ; 0206A720 9b1100eb
	mov      r1, #1                   ; 0206A724 0110a0e3
	strb     r1, [r0, #0x18]          ; 0206A728 1810c0e5
	bl       GameGetContext           ; 0206A72C 981100eb
	str      r4, [r0, #0x5dc]         ; 0206A730 dc4580e5
	bl       GameGetContext           ; 0206A734 961100eb
	mov      r4, #0                   ; 0206A738 0040a0e3
	str      r4, [r0, #0x638]         ; 0206A73C 384680e5
	bl       GameGetContext           ; 0206A740 931100eb
	str      r4, [r0, #0x644]         ; 0206A744 444680e5
	bl       GameGetContext           ; 0206A748 911100eb
	ldr      r0, [r0, #0x10]          ; 0206A74C 100090e5
	bl       Sub_0204C144             ; 0206A750 7b86ffeb
	bl       GameGetContext           ; 0206A754 8e1100eb
	str      r4, [r0, #0x67c]         ; 0206A758 7c4680e5
	bl       Sub_0206F2CC             ; 0206A75C da1200eb
	mov      r5, r0                   ; 0206A760 0050a0e1
	bl       GameGetContext           ; 0206A764 8a1100eb
	strb     r5, [r0, #0x56a]         ; 0206A768 6a55c0e5
	bl       GameGetContext           ; 0206A76C 881100eb
	ldr      r0, [r0, #0x5a4]         ; 0206A770 a40590e5
	cmp      r0, #0                   ; 0206A774 000050e3
	bne      .loc_0206A800            ; 0206A778 2000001a
	bl       GameGetContext           ; 0206A77C 841100eb
	ldr      r0, [r0, #0x554]         ; 0206A780 540590e5
	str      r0, [sp, #8]             ; 0206A784 08008de5
	bl       GameGetContext           ; 0206A788 811100eb
	ldrb     r0, [r0, #0x56a]         ; 0206A78C 6a05d0e5
	str      r0, [sp, #0xc]           ; 0206A790 0c008de5
	bl       Sub_0206F19C             ; 0206A794 801200eb
	mov      r8, r0                   ; 0206A798 0080a0e1
	bl       GameGetContextField50    ; 0206A79C bc1100eb
	cmp      r0, #0                   ; 0206A7A0 000050e3
	ble      .loc_0206A800            ; 0206A7A4 150000da
	add      r7, sp, #8               ; 0206A7A8 08708de2
	mov      r6, #2                   ; 0206A7AC 0260a0e3
	mov      r5, #7                   ; 0206A7B0 0750a0e3
.loc_0206A7B4:
	mov      r0, r4                   ; 0206A7B4 0400a0e1
	bl       Sub_0206F1D4             ; 0206A7B8 851200eb
	ldr      r1, [r0]                 ; 0206A7BC 001090e5
	ldr      r2, [r8]                 ; 0206A7C0 002098e5
	cmp      r2, r1                   ; 0206A7C4 010052e1
	beq      .loc_0206A7F0            ; 0206A7C8 0800000a
	str      r7, [sp]                 ; 0206A7CC 00708de5
	str      r6, [sp, #4]             ; 0206A7D0 04608de5
	ldrh     r3, [r0, #0xc]           ; 0206A7D4 bc30d0e1
	ldr      r2, [r0, #4]             ; 0206A7D8 042090e5
	mov      r0, r5                   ; 0206A7DC 0500a0e1
	bl       Sub_02068D94             ; 0206A7E0 6bf9ffeb
	cmp      r0, #0                   ; 0206A7E4 000050e3
	addne    sp, sp, #0x48            ; 0206A7E8 48d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 0206A7EC f081bd18
.loc_0206A7F0:
	add      r4, r4, #1               ; 0206A7F0 014084e2
	bl       GameGetContextField50    ; 0206A7F4 a61100eb
	cmp      r4, r0                   ; 0206A7F8 000054e1
	blt      .loc_0206A7B4            ; 0206A7FC ecffffba
.loc_0206A800:
	mov      r0, #0                   ; 0206A800 0000a0e3
	add      sp, sp, #0x48            ; 0206A804 48d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0206A808 f081bde8


Sub_0206A80C::
; General logic (not yet identified)
; arm at 0x0206A80C, 0x2C bytes
; calls: GameGetContext, Sub_0206CC08, Sub_0206CB94
; called from 17 known site(s)
	.arm
	push     {r4, lr}                 ; 0206A80C 10402de9
	mov      r4, r0                   ; 0206A810 0040a0e1
	bl       GameGetContext           ; 0206A814 5e1100eb
	ldrb     r0, [r0, #0x15]          ; 0206A818 1500d0e5
	cmp      r0, #0                   ; 0206A81C 000050e3
	mov      r0, r4                   ; 0206A820 0400a0e1
	bne      .loc_0206A830            ; 0206A824 0100001a
	bl       Sub_0206CC08             ; 0206A828 f60800eb
	pop      {r4, pc}                 ; 0206A82C 1080bde8
.loc_0206A830:
	bl       Sub_0206CB94             ; 0206A830 d70800eb
	pop      {r4, pc}                 ; 0206A834 1080bde8


Sub_0206A838::
; General logic (not yet identified)
; arm at 0x0206A838, 0x238 bytes
; calls: GameGetContext, OsGetTick, Sub_020381F4, Sub_0206F19C, Timer_020615C8, Sub_02068D94
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0206A838 f0412de9
	sub      sp, sp, #0x48            ; 0206A83C 48d04de2
	mov      r5, #0                   ; 0206A840 0050a0e3
	mov      r8, r0                   ; 0206A844 0080a0e1
	mov      r6, r5                   ; 0206A848 0560a0e1
	cmp      r1, #0                   ; 0206A84C 000051e3
	bne      .loc_0206A878            ; 0206A850 0800001a
	bl       GameGetContext           ; 0206A854 4e1100eb
	ldr      r0, [r0, #0x5d8]         ; 0206A858 d80590e5
	cmp      r0, #0                   ; 0206A85C 000050e3
	bne      .loc_0206A8B4            ; 0206A860 1300001a
	bl       GameGetContext           ; 0206A864 4a1100eb
	add      r0, r0, #0x500           ; 0206A868 050c80e2
	ldrh     r0, [r0, #0xd4]          ; 0206A86C b40dd0e1
	cmp      r0, #0                   ; 0206A870 000050e3
	bne      .loc_0206A8B4            ; 0206A874 0e00001a
.loc_0206A878:
	bl       GameGetContext           ; 0206A878 451100eb
	mov      r1, #1                   ; 0206A87C 0110a0e3
	str      r1, [r0, #0x638]         ; 0206A880 381680e5
	bl       OsGetTick                ; 0206A884 6c70feeb
	mov      r4, r0                   ; 0206A888 0040a0e1
	mov      r5, r1                   ; 0206A88C 0150a0e1
	bl       GameGetContext           ; 0206A890 3f1100eb
	str      r4, [r0, #0x63c]         ; 0206A894 3c4680e5
	str      r5, [r0, #0x640]         ; 0206A898 405680e5
	bl       GameGetContext           ; 0206A89C 3c1100eb
	mov      r1, #0                   ; 0206A8A0 0010a0e3
	str      r1, [r0, #0x67c]         ; 0206A8A4 7c1680e5
	add      sp, sp, #0x48            ; 0206A8A8 48d08de2
	mov      r0, r1                   ; 0206A8AC 0100a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 0206A8B0 f081bde8
.loc_0206A8B4:
	bl       GameGetContext           ; 0206A8B4 361100eb
	ldrb     r0, [r0, #0x15]          ; 0206A8B8 1500d0e5
	cmp      r0, #0                   ; 0206A8BC 000050e3
	bne      .loc_0206A8E4            ; 0206A8C0 0700001a
	bl       GameGetContext           ; 0206A8C4 321100eb
	ldr      r5, [r0, #0x558]         ; 0206A8C8 585590e5
	bl       GameGetContext           ; 0206A8CC 301100eb
	add      r0, r0, #0x500           ; 0206A8D0 050c80e2
	ldrh     r6, [r0, #0x60]          ; 0206A8D4 b066d0e1
	bl       GameGetContext           ; 0206A8D8 2d1100eb
	str      r8, [r0, #0x67c]         ; 0206A8DC 7c8680e5
	b        .loc_0206A918            ; 0206A8E0 0c0000ea
.loc_0206A8E4:
	bl       GameGetContext           ; 0206A8E4 2a1100eb
	str      r8, [r0, #0x67c]         ; 0206A8E8 7c8680e5
	bl       GameGetContext           ; 0206A8EC 281100eb
	ldr      r0, [r0]                 ; 0206A8F0 000090e5
	mov      r1, r8                   ; 0206A8F4 0810a0e1
	bl       Sub_020381F4             ; 0206A8F8 3d36ffeb
	cmp      r0, #0                   ; 0206A8FC 000050e3
	bne      .loc_0206A918            ; 0206A900 0400001a
	bl       GameGetContext           ; 0206A904 221100eb
	ldr      r5, [r0, #0x558]         ; 0206A908 585590e5
	bl       GameGetContext           ; 0206A90C 201100eb
	add      r0, r0, #0x500           ; 0206A910 050c80e2
	ldrh     r6, [r0, #0x60]          ; 0206A914 b066d0e1
.loc_0206A918:
	bl       GameGetContext           ; 0206A918 1d1100eb
	ldrb     r0, [r0, #0x15]          ; 0206A91C 1500d0e5
	cmp      r0, #3                   ; 0206A920 030050e3
	beq      .loc_0206A950            ; 0206A924 0900000a
	bl       GameGetContext           ; 0206A928 191100eb
	ldr      r0, [r0, #0x798]         ; 0206A92C 980790e5
	cmp      r0, #0                   ; 0206A930 000050e3
	beq      .loc_0206A968            ; 0206A934 0b00000a
	bl       GameGetContext           ; 0206A938 151100eb
	ldr      r0, [r0]                 ; 0206A93C 000090e5
	mov      r1, r8                   ; 0206A940 0810a0e1
	bl       Sub_020381F4             ; 0206A944 2a36ffeb
	cmp      r0, #0                   ; 0206A948 000050e3
	beq      .loc_0206A968            ; 0206A94C 0500000a
.loc_0206A950:
	bl       GameGetContext           ; 0206A950 0f1100eb
	mov      r1, #0                   ; 0206A954 0010a0e3
	strb     r1, [r0, #0x7b6]         ; 0206A958 b617c0e5
	bl       GameGetContext           ; 0206A95C 0c1100eb
	ldr      r1, [pc, #0x100]         ; 0206A960 00119fe5
	b        .loc_0206A97C            ; 0206A964 040000ea
.loc_0206A968:
	bl       GameGetContext           ; 0206A968 091100eb
	mov      r1, #5                   ; 0206A96C 0510a0e3
	strb     r1, [r0, #0x7b6]         ; 0206A970 b617c0e5
	bl       GameGetContext           ; 0206A974 061100eb
	ldr      r1, [pc, #0xec]          ; 0206A978 ec109fe5
.loc_0206A97C:
	str      r1, [r0, #0x644]         ; 0206A97C 441680e5
	bl       OsGetTick                ; 0206A980 2d70feeb
	mov      r4, r0                   ; 0206A984 0040a0e1
	mov      r7, r1                   ; 0206A988 0170a0e1
	bl       GameGetContext           ; 0206A98C 001100eb
	str      r4, [r0, #0x648]         ; 0206A990 484680e5
	str      r7, [r0, #0x64c]         ; 0206A994 4c7680e5
	bl       GameGetContext           ; 0206A998 fd1000eb
	mov      r7, #0                   ; 0206A99C 0070a0e3
	str      r7, [r0, #0x638]         ; 0206A9A0 387680e5
	bl       Sub_0206F19C             ; 0206A9A4 fc1100eb
	mov      r4, r0                   ; 0206A9A8 0040a0e1
	bl       GameGetContext           ; 0206A9AC f81000eb
	ldrb     r0, [r0, #0x15]          ; 0206A9B0 1500d0e5
	str      r0, [sp, #8]             ; 0206A9B4 08008de5
	ldr      r0, [r4, #4]             ; 0206A9B8 040094e5
	str      r0, [sp, #0xc]           ; 0206A9BC 0c008de5
	ldrh     r0, [r4, #0xc]           ; 0206A9C0 bc00d4e1
	str      r0, [sp, #0x10]          ; 0206A9C4 10008de5
	ldr      r0, [r4, #8]             ; 0206A9C8 080094e5
	str      r0, [sp, #0x14]          ; 0206A9CC 14008de5
	ldrh     r0, [r4, #0xe]           ; 0206A9D0 be00d4e1
	str      r0, [sp, #0x18]          ; 0206A9D4 18008de5
	ldrb     r0, [r4, #0x17]          ; 0206A9D8 1700d4e5
	str      r0, [sp, #0x1c]          ; 0206A9DC 1c008de5
	bl       GameGetContext           ; 0206A9E0 eb1000eb
	ldr      r0, [r0, #0x798]         ; 0206A9E4 980790e5
	str      r0, [sp, #0x20]          ; 0206A9E8 20008de5
	bl       GameGetContext           ; 0206A9EC e81000eb
	ldr      r0, [r0, #0x7b0]         ; 0206A9F0 b00790e5
	str      r0, [sp, #0x24]          ; 0206A9F4 24008de5
	bl       GameGetContext           ; 0206A9F8 e51000eb
	ldr      r0, [r0, #0x7bc]         ; 0206A9FC bc0790e5
	str      r0, [sp, #0x28]          ; 0206AA00 28008de5
	bl       GameGetContext           ; 0206AA04 e21000eb
	mov      r4, r0                   ; 0206AA08 0040a0e1
	sub      r0, r7, #2               ; 0206AA0C 020047e2
	bl       Timer_020615C8           ; 0206AA10 ecdaffeb
	add      r0, r0, #1               ; 0206AA14 010080e2
	str      r0, [r4, #0x634]         ; 0206AA18 340684e5
	bl       GameGetContext           ; 0206AA1C dc1000eb
	ldr      r0, [r0, #0x634]         ; 0206AA20 340690e5
	str      r0, [sp, #0x2c]          ; 0206AA24 2c008de5
	bl       GameGetContext           ; 0206AA28 d91000eb
	ldr      r0, [r0, #0x5a4]         ; 0206AA2C a40590e5
	mov      r1, r8                   ; 0206AA30 0810a0e1
	cmp      r0, #0                   ; 0206AA34 000050e3
	movne    r7, #1                   ; 0206AA38 0170a013
	add      r0, sp, #8               ; 0206AA3C 08008de2
	str      r7, [sp, #0x30]          ; 0206AA40 30708de5
	str      r0, [sp]                 ; 0206AA44 00008de5
	mov      r4, #0xb                 ; 0206AA48 0b40a0e3
	mov      r2, r5                   ; 0206AA4C 0520a0e1
	mov      r3, r6                   ; 0206AA50 0630a0e1
	mov      r0, #1                   ; 0206AA54 0100a0e3
	str      r4, [sp, #4]             ; 0206AA58 04408de5
	bl       Sub_02068D94             ; 0206AA5C ccf8ffeb
	add      sp, sp, #0x48            ; 0206AA60 48d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0206AA64 f081bde8
	.word    0x00007530          ; 0206AA68
	.word    0x00002EE0          ; 0206AA6C


Sub_0206AA70::
; Uses multiply instructions
; Contains a loop
; arm at 0x0206AA70, 0x22C bytes
; calls: GameGetContext, MathSdivSoft, Sub_02063344, Sub_0205B260, Thunk_0205B08C, Sub_0206F204, Sub_02038154, Sub_02037FD0 ...
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0206AA70 f04f2de9
	sub      sp, sp, #0x224           ; 0206AA74 89df4de2
	str      r0, [sp]                 ; 0206AA78 00008de5
	mov      r0, #0                   ; 0206AA7C 0000a0e3
	str      r2, [sp, #4]             ; 0206AA80 04208de5
	cmp      r1, #0                   ; 0206AA84 000051e3
	str      r0, [sp, #8]             ; 0206AA88 08008de5
	bne      .loc_0206AAC8            ; 0206AA8C 0d00001a
	bl       GameGetContext           ; 0206AA90 bf1000eb
	ldrb     r1, [r0, #0x621]         ; 0206AA94 2116d0e5
	add      r1, r1, #1               ; 0206AA98 011081e2
	strb     r1, [r0, #0x621]         ; 0206AA9C 2116c0e5
	bl       GameGetContext           ; 0206AAA0 bb1000eb
	mov      r6, r0                   ; 0206AAA4 0060a0e1
	bl       GameGetContext           ; 0206AAA8 b91000eb
	mov      r5, r0                   ; 0206AAAC 0050a0e1
	bl       GameGetContext           ; 0206AAB0 b71000eb
	mov      r1, r0                   ; 0206AAB4 0010a0e1
	ldrb     r0, [r5, #0x621]         ; 0206AAB8 2106d5e5
	ldr      r1, [r1, #0x6d4]         ; 0206AABC d41691e5
	bl       MathSdivSoft             ; 0206AAC0 28e5feeb
	strb     r1, [r6, #0x621]         ; 0206AAC4 2116c6e5
.loc_0206AAC8:
	bl       GameGetContext           ; 0206AAC8 b11000eb
	mov      r1, #3                   ; 0206AACC 0310a0e3
	strb     r1, [r0, #0x14]          ; 0206AAD0 1410c0e5
	mov      r5, #0                   ; 0206AAD4 0050a0e3
	bl       GameGetContext           ; 0206AAD8 ad1000eb
	ldr      r0, [r0, #0x6d4]         ; 0206AADC d40690e5
	cmp      r0, #0                   ; 0206AAE0 000050e3
	ble      .loc_0206AC14            ; 0206AAE4 4a0000da
	mov      fp, #0xc                 ; 0206AAE8 0cb0a0e3
	add      sl, sp, #0x10            ; 0206AAEC 10a08de2
	mvn      r6, #0                   ; 0206AAF0 0060e0e3
	mov      r7, fp                   ; 0206AAF4 0b70a0e1
.loc_0206AAF8:
	bl       Sub_02063344             ; 0206AAF8 11e2ffeb
	mov      sb, r0                   ; 0206AAFC 0090a0e1
	bl       GameGetContext           ; 0206AB00 a31000eb
	mov      r8, r0                   ; 0206AB04 0080a0e1
	bl       GameGetContext           ; 0206AB08 a11000eb
	mov      r4, r0                   ; 0206AB0C 0040a0e1
	bl       GameGetContext           ; 0206AB10 9f1000eb
	mov      r1, r0                   ; 0206AB14 0010a0e1
	ldrb     r1, [r1, #0x621]         ; 0206AB18 2116d1e5
	ldr      r3, [r8, #0x68c]         ; 0206AB1C 8c3698e5
	mov      r0, sb                   ; 0206AB20 0900a0e1
	add      r1, r4, r1               ; 0206AB24 011084e0
	ldrb     r2, [r1, #0x694]         ; 0206AB28 9426d1e5
	mla      r1, r2, r7, r3           ; 0206AB2C 923721e0
	bl       Sub_0205B260             ; 0206AB30 cac1ffeb
	movs     r4, r0                   ; 0206AB34 0040b0e1
	cmpne    r4, r6                   ; 0206AB38 06005411
	beq      .loc_0206ABD8            ; 0206AB3C 2500000a
	bl       GameGetContext           ; 0206AB40 931000eb
	mov      sb, r0                   ; 0206AB44 0090a0e1
	bl       GameGetContext           ; 0206AB48 911000eb
	mov      r8, r0                   ; 0206AB4C 0080a0e1
	bl       GameGetContext           ; 0206AB50 8f1000eb
	ldr      r2, [sb, #0x68c]         ; 0206AB54 8c2699e5
	ldrb     r0, [r0, #0x621]         ; 0206AB58 2106d0e5
	add      r0, r8, r0               ; 0206AB5C 000088e0
	ldrb     r1, [r0, #0x694]         ; 0206AB60 9416d0e5
	mla      r0, r1, fp, r2           ; 0206AB64 912b20e0
	bl       Thunk_0205B08C           ; 0206AB68 47c1ffeb
	cmp      r0, #0                   ; 0206AB6C 000050e3
	beq      .loc_0206ABD8            ; 0206AB70 1800000a
	mov      r0, r4                   ; 0206AB74 0400a0e1
	bl       Sub_0206F204             ; 0206AB78 a11100eb
	cmp      r0, #0                   ; 0206AB7C 000050e3
	bne      .loc_0206ABD8            ; 0206AB80 1400001a
	bl       GameGetContext           ; 0206AB84 821000eb
	ldr      r0, [r0]                 ; 0206AB88 000090e5
	mov      r1, r4                   ; 0206AB8C 0410a0e1
	add      r2, sp, #0xc             ; 0206AB90 0c208de2
	bl       Sub_02038154             ; 0206AB94 6e35ffeb
	mov      r8, r0                   ; 0206AB98 0080a0e1
	bl       GameGetContext           ; 0206AB9C 7c1000eb
	ldr      r0, [r0]                 ; 0206ABA0 000090e5
	ldr      r1, [sp, #0xc]           ; 0206ABA4 0c109de5
	mov      r2, sl                   ; 0206ABA8 0a20a0e1
	bl       Sub_02037FD0             ; 0206ABAC 0735ffeb
	orr      r8, r8, r0               ; 0206ABB0 008088e1
	mov      r0, sl                   ; 0206ABB4 0a00a0e1
	bl       Sub_0206F7DC             ; 0206ABB8 071300eb
	cmp      r0, #0                   ; 0206ABBC 000050e3
	cmpeq    r8, #0                   ; 0206ABC0 00005803
	ldreq    r0, [sp, #0x14]          ; 0206ABC4 14009d05
	cmpeq    r0, #4                   ; 0206ABC8 04005003
	moveq    r0, #1                   ; 0206ABCC 0100a003
	streq    r0, [sp, #8]             ; 0206ABD0 08008d05
	beq      .loc_0206AC14            ; 0206ABD4 0e00000a
.loc_0206ABD8:
	add      r5, r5, #1               ; 0206ABD8 015085e2
	bl       GameGetContext           ; 0206ABDC 6c1000eb
	mov      sb, r0                   ; 0206ABE0 0090a0e1
	bl       GameGetContext           ; 0206ABE4 6a1000eb
	mov      r8, r0                   ; 0206ABE8 0080a0e1
	bl       GameGetContext           ; 0206ABEC 681000eb
	ldrb     r2, [r8, #0x621]         ; 0206ABF0 2126d8e5
	ldr      r1, [r0, #0x6d4]         ; 0206ABF4 d41690e5
	add      r0, r5, r2               ; 0206ABF8 020085e0
	bl       MathSdivSoft             ; 0206ABFC d9e4feeb
	strb     r1, [sb, #0x621]         ; 0206AC00 2116c9e5
	bl       GameGetContext           ; 0206AC04 621000eb
	ldr      r0, [r0, #0x6d4]         ; 0206AC08 d40690e5
	cmp      r5, r0                   ; 0206AC0C 000055e1
	blt      .loc_0206AAF8            ; 0206AC10 b8ffffba
.loc_0206AC14:
	ldr      r0, [sp, #8]             ; 0206AC14 08009de5
	cmp      r0, #0                   ; 0206AC18 000050e3
	beq      .loc_0206AC5C            ; 0206AC1C 0e00000a
	ldr      r0, [sp, #4]             ; 0206AC20 04009de5
	cmp      r4, r0                   ; 0206AC24 000054e1
	moveq    r0, #1                   ; 0206AC28 0100a003
	streq    r0, [sp]                 ; 0206AC2C 00008d05
	bl       Sub_0206F394             ; 0206AC30 d71100eb
	bl       GameGetContext           ; 0206AC34 561000eb
	mov      r1, #0xff                ; 0206AC38 ff10a0e3
	strb     r1, [r0, #0x56a]         ; 0206AC3C 6a15c0e5
	bl       GameGetContext           ; 0206AC40 531000eb
	str      r4, [r0, #0x554]         ; 0206AC44 544580e5
	ldr      r1, [sp]                 ; 0206AC48 00109de5
	mov      r0, r4                   ; 0206AC4C 0400a0e1
	bl       Sub_0206A838             ; 0206AC50 f8feffeb
	add      sp, sp, #0x224           ; 0206AC54 89df8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206AC58 f08fbde8
.loc_0206AC5C:
	bl       GameGetContext           ; 0206AC5C 4c1000eb
	ldr      r1, [pc, #0x30]          ; 0206AC60 30109fe5
	str      r1, [r0, #0x644]         ; 0206AC64 441680e5
	bl       OsGetTick                ; 0206AC68 736ffeeb
	mov      r4, r0                   ; 0206AC6C 0040a0e1
	mov      r5, r1                   ; 0206AC70 0150a0e1
	bl       GameGetContext           ; 0206AC74 461000eb
	str      r4, [r0, #0x648]         ; 0206AC78 484680e5
	str      r5, [r0, #0x64c]         ; 0206AC7C 4c5680e5
	bl       GameGetContext           ; 0206AC80 431000eb
	mov      r1, #0                   ; 0206AC84 0010a0e3
	str      r1, [r0, #0x638]         ; 0206AC88 381680e5
	mov      r0, r1                   ; 0206AC8C 0100a0e1
	add      sp, sp, #0x224           ; 0206AC90 89df8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206AC94 f08fbde8
	.word    0x00000BB8          ; 0206AC98


Sub_0206AC9C::
; General logic (not yet identified)
; arm at 0x0206AC9C, 0x134 bytes
; calls: GameGetContext, OsGetTick, Sub_0206F394, GameSetScene, Format_02068604, Sub_0206CC08, Sub_0206AA70, Sub_0206A80C ...
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0206AC9C f8402de9
	mov      r7, r0                   ; 0206ACA0 0070a0e1
	bl       GameGetContext           ; 0206ACA4 3a1000eb
	mov      r5, #0                   ; 0206ACA8 0050a0e3
	str      r5, [r0, #0x67c]         ; 0206ACAC 7c5680e5
	bl       GameGetContext           ; 0206ACB0 371000eb
	strb     r5, [r0, #0x628]         ; 0206ACB4 2856c0e5
	bl       OsGetTick                ; 0206ACB8 5f6ffeeb
	mov      r4, r0                   ; 0206ACBC 0040a0e1
	mov      r6, r1                   ; 0206ACC0 0160a0e1
	bl       GameGetContext           ; 0206ACC4 321000eb
	str      r4, [r0, #0x648]         ; 0206ACC8 484680e5
	str      r6, [r0, #0x64c]         ; 0206ACCC 4c6680e5
	bl       Sub_0206F394             ; 0206ACD0 af1100eb
	bl       GameGetContext           ; 0206ACD4 2e1000eb
	ldr      r0, [r0, #0x798]         ; 0206ACD8 980790e5
	cmp      r0, #0                   ; 0206ACDC 000050e3
	beq      .loc_0206AD08            ; 0206ACE0 0800000a
	mov      r0, #0xc                 ; 0206ACE4 0c00a0e3
	bl       GameSetScene             ; 0206ACE8 2d1000eb
	mov      r0, r5                   ; 0206ACEC 0500a0e1
	bl       Format_02068604          ; 0206ACF0 43f6ffeb
	bl       Sub_0206CC08             ; 0206ACF4 c30700eb
	cmp      r0, #0                   ; 0206ACF8 000050e3
	beq      .loc_0206ADC4            ; 0206ACFC 3000000a
	mov      r0, r5                   ; 0206AD00 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0206AD04 f880bde8
.loc_0206AD08:
	bl       GameGetContext           ; 0206AD08 211000eb
	ldrb     r0, [r0, #0x15]          ; 0206AD0C 1500d0e5
	cmp      r0, #0                   ; 0206AD10 000050e3
	bne      .loc_0206AD6C            ; 0206AD14 1400001a
	mov      r0, #2                   ; 0206AD18 0200a0e3
	bl       GameSetScene             ; 0206AD1C 201000eb
	cmp      r7, #0                   ; 0206AD20 000057e3
	beq      .loc_0206AD50            ; 0206AD24 0900000a
	bl       GameGetContext           ; 0206AD28 191000eb
	mov      r1, #1                   ; 0206AD2C 0110a0e3
	str      r1, [r0, #0x5e4]         ; 0206AD30 e41580e5
	bl       OsGetTick                ; 0206AD34 406ffeeb
	mov      r4, r0                   ; 0206AD38 0040a0e1
	mov      r5, r1                   ; 0206AD3C 0150a0e1
	bl       GameGetContext           ; 0206AD40 131000eb
	str      r4, [r0, #0x5e8]         ; 0206AD44 e84580e5
	str      r5, [r0, #0x5ec]         ; 0206AD48 ec5580e5
	b        .loc_0206ADC4            ; 0206AD4C 1c0000ea
.loc_0206AD50:
	mov      r0, r5                   ; 0206AD50 0500a0e1
	bl       Format_02068604          ; 0206AD54 2af6ffeb
	bl       Sub_0206CC08             ; 0206AD58 aa0700eb
	cmp      r0, #0                   ; 0206AD5C 000050e3
	beq      .loc_0206ADC4            ; 0206AD60 1700000a
	mov      r0, r5                   ; 0206AD64 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0206AD68 f880bde8
.loc_0206AD6C:
	bl       GameGetContext           ; 0206AD6C 081000eb
	ldrb     r0, [r0, #0x15]          ; 0206AD70 1500d0e5
	cmp      r0, #1                   ; 0206AD74 010050e3
	bne      .loc_0206ADA0            ; 0206AD78 0800001a
	mov      r1, r5                   ; 0206AD7C 0510a0e1
	mov      r2, r7                   ; 0206AD80 0720a0e1
	mov      r0, #1                   ; 0206AD84 0100a0e3
	bl       Sub_0206AA70             ; 0206AD88 38ffffeb
	bl       Sub_0206A80C             ; 0206AD8C 9efeffeb
	cmp      r0, #0                   ; 0206AD90 000050e3
	beq      .loc_0206ADC4            ; 0206AD94 0a00000a
	mov      r0, r5                   ; 0206AD98 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0206AD9C f880bde8
.loc_0206ADA0:
	bl       GameGetContext           ; 0206ADA0 fb0f00eb
	ldrb     r0, [r0, #0x15]          ; 0206ADA4 1500d0e5
	cmp      r0, #3                   ; 0206ADA8 030050e3
	bne      .loc_0206ADC4            ; 0206ADAC 0400001a
	ldr      r1, [pc, #0x14]          ; 0206ADB0 14109fe5
	mov      r0, #6                   ; 0206ADB4 0600a0e3
	bl       Sub_020679FC             ; 0206ADB8 0ff3ffeb
	mov      r0, r5                   ; 0206ADBC 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0206ADC0 f880bde8
.loc_0206ADC4:
	mov      r0, #1                   ; 0206ADC4 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0206ADC8 f880bde8
	.word    0xFFFEC5E6          ; 0206ADCC


Sub_0206ADD0::
; General logic (not yet identified)
; arm at 0x0206ADD0, 0x6C bytes
; calls: Sub_0206F3AC, GameGetContext, Sub_02068D94
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0206ADD0 70402de9
	sub      sp, sp, #8               ; 0206ADD4 08d04de2
	bl       Sub_0206F3AC             ; 0206ADD8 731100eb
	cmp      r0, #0                   ; 0206ADDC 000050e3
	addeq    sp, sp, #8               ; 0206ADE0 08d08d02
	moveq    r0, #0                   ; 0206ADE4 0000a003
	popeq    {r4, r5, r6, pc}         ; 0206ADE8 7080bd08
	bl       GameGetContext           ; 0206ADEC e80f00eb
	mov      r6, r0                   ; 0206ADF0 0060a0e1
	bl       GameGetContext           ; 0206ADF4 e60f00eb
	mov      r4, r0                   ; 0206ADF8 0040a0e1
	bl       GameGetContext           ; 0206ADFC e40f00eb
	mov      r5, #0                   ; 0206AE00 0050a0e3
	str      r5, [sp]                 ; 0206AE04 00508de5
	str      r5, [sp, #4]             ; 0206AE08 04508de5
	add      r0, r0, #0x500           ; 0206AE0C 050c80e2
	ldrh     r3, [r0, #0x60]          ; 0206AE10 b036d0e1
	ldr      r1, [r6, #0x554]         ; 0206AE14 541596e5
	ldr      r2, [r4, #0x558]         ; 0206AE18 582594e5
	mov      r0, #5                   ; 0206AE1C 0500a0e3
	bl       Sub_02068D94             ; 0206AE20 dbf7ffeb
	mov      r4, r0                   ; 0206AE24 0040a0e1
	bl       GameGetContext           ; 0206AE28 d90f00eb
	str      r5, [r0, #0x67c]         ; 0206AE2C 7c5680e5
	mov      r0, r4                   ; 0206AE30 0400a0e1
	add      sp, sp, #8               ; 0206AE34 08d08de2
	pop      {r4, r5, r6, pc}         ; 0206AE38 7080bde8


Sub_0206AE3C::
; Contains a loop
; arm at 0x0206AE3C, 0x104 bytes
; calls: Sub_0206F3AC, Sub_0206F394, GameGetContext, Format_0204B110, Sub_0206EE10, GameSetScene, Sub_0206BC84, GameGetContextField50 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0206AE3C 70402de9
	mov      r6, r0                   ; 0206AE40 0060a0e1
	mov      r4, r1                   ; 0206AE44 0140a0e1
	bl       Sub_0206F3AC             ; 0206AE48 571100eb
	cmp      r0, #0                   ; 0206AE4C 000050e3
	beq      .loc_0206AE58            ; 0206AE50 0000000a
	bl       Sub_0206F394             ; 0206AE54 4e1100eb
.loc_0206AE58:
	bl       GameGetContext           ; 0206AE58 cd0f00eb
	mov      r1, #0xff                ; 0206AE5C ff10a0e3
	strb     r1, [r0, #0x6d8]         ; 0206AE60 d816c0e5
	bl       GameGetContext           ; 0206AE64 ca0f00eb
	ldr      r0, [r0, #0x618]         ; 0206AE68 180690e5
	cmp      r0, #0                   ; 0206AE6C 000050e3
	beq      .loc_0206AE8C            ; 0206AE70 0500000a
	bl       GameGetContext           ; 0206AE74 c60f00eb
	ldr      r0, [r0, #0x618]         ; 0206AE78 180690e5
	bl       Format_0204B110          ; 0206AE7C a380ffeb
	bl       GameGetContext           ; 0206AE80 c30f00eb
	mov      r1, #0                   ; 0206AE84 0010a0e3
	str      r1, [r0, #0x618]         ; 0206AE88 181680e5
.loc_0206AE8C:
	bl       GameGetContext           ; 0206AE8C c00f00eb
	mov      r5, #0                   ; 0206AE90 0050a0e3
	str      r5, [r0, #0x67c]         ; 0206AE94 7c5680e5
	bl       Sub_0206EE10             ; 0206AE98 dc0f00eb
	cmp      r0, #2                   ; 0206AE9C 020050e3
	bne      .loc_0206AF34            ; 0206AEA0 2300001a
	bl       GameGetContext           ; 0206AEA4 ba0f00eb
	strb     r5, [r0, #0x18]          ; 0206AEA8 1850c0e5
	bl       GameGetContext           ; 0206AEAC b80f00eb
	str      r5, [r0, #0x5dc]         ; 0206AEB0 dc5580e5
	mov      r0, #0x11                ; 0206AEB4 1100a0e3
	bl       GameSetScene             ; 0206AEB8 b90f00eb
	bl       GameGetContext           ; 0206AEBC b40f00eb
	str      r5, [r0, #0x654]         ; 0206AEC0 545680e5
	bl       GameGetContext           ; 0206AEC4 b20f00eb
	add      r1, r0, #0x600           ; 0206AEC8 061c80e2
	mov      r0, r6                   ; 0206AECC 0600a0e1
	strh     r5, [r1, #0x32]          ; 0206AED0 b253c1e1
	bl       Sub_0206BC84             ; 0206AED4 6a0300eb
	mov      r6, #1                   ; 0206AED8 0160a0e3
	bl       GameGetContextField50    ; 0206AEDC ec0f00eb
	cmp      r0, #1                   ; 0206AEE0 010050e3
	ble      .loc_0206AF1C            ; 0206AEE4 0c0000da
	mov      r5, #0xd                 ; 0206AEE8 0d50a0e3
.loc_0206AEEC:
	mov      r0, r6                   ; 0206AEEC 0600a0e1
	bl       Sub_0206F1D4             ; 0206AEF0 b71000eb
	ldr      r0, [r0]                 ; 0206AEF4 000090e5
	mov      r1, r5                   ; 0206AEF8 0510a0e1
	bl       Sub_0206C480             ; 0206AEFC 5f0500eb
	cmp      r0, #0                   ; 0206AF00 000050e3
	moveq    r0, #0                   ; 0206AF04 0000a003
	popeq    {r4, r5, r6, pc}         ; 0206AF08 7080bd08
	add      r6, r6, #1               ; 0206AF0C 016086e2
	bl       GameGetContextField50    ; 0206AF10 df0f00eb
	cmp      r6, r0                   ; 0206AF14 000056e1
	blt      .loc_0206AEEC            ; 0206AF18 f3ffffba
.loc_0206AF1C:
	bl       GameGetContextField50    ; 0206AF1C dc0f00eb
	cmp      r0, #1                   ; 0206AF20 010050e3
	bne      .loc_0206AF38            ; 0206AF24 0300001a
	mov      r0, r4                   ; 0206AF28 0400a0e1
	bl       Sub_0206BA24             ; 0206AF2C bc0200eb
	b        .loc_0206AF38            ; 0206AF30 000000ea
.loc_0206AF34:
	bl       Sub_0206F4CC             ; 0206AF34 641100eb
.loc_0206AF38:
	mov      r0, #1                   ; 0206AF38 0100a0e3
	pop      {r4, r5, r6, pc}         ; 0206AF3C 7080bde8


Sub_0206AF40::
; General logic (not yet identified)
; arm at 0x0206AF40, 0x4C bytes
; calls: GameGetContext, Sub_0206AE3C
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0206AF40 38402de9
	mov      r5, r0                   ; 0206AF44 0050a0e1
	mov      r4, #2                   ; 0206AF48 0240a0e3
	bl       GameGetContext           ; 0206AF4C 900f00eb
	ldrb     r0, [r0, #0x15]          ; 0206AF50 1500d0e5
	cmp      r0, #0                   ; 0206AF54 000050e3
	beq      .loc_0206AF6C            ; 0206AF58 0300000a
	bl       GameGetContext           ; 0206AF5C 8c0f00eb
	ldrb     r0, [r0, #0x15]          ; 0206AF60 1500d0e5
	cmp      r0, #1                   ; 0206AF64 010050e3
	bne      .loc_0206AF7C            ; 0206AF68 0300001a
.loc_0206AF6C:
	bl       GameGetContext           ; 0206AF6C 880f00eb
	ldrb     r0, [r0, #0xd]           ; 0206AF70 0d00d0e5
	cmp      r0, #0                   ; 0206AF74 000050e3
	moveq    r4, #1                   ; 0206AF78 0140a003
.loc_0206AF7C:
	mov      r0, r5                   ; 0206AF7C 0500a0e1
	mov      r1, r4                   ; 0206AF80 0410a0e1
	bl       Sub_0206AE3C             ; 0206AF84 acffffeb
	pop      {r3, r4, r5, pc}         ; 0206AF88 3880bde8


Sub_0206AF8C::
; General logic (not yet identified)
; arm at 0x0206AF8C, 0x130 bytes
; calls: GameGetContext, GameGetContextField50, Sub_0206BCE8, Sub_020679FC, Sub_0206F4CC, Format_0204B110, Sub_0206F7B4, Sub_0206F3AC ...
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 0206AF8C 10402de9
	mov      r4, #1                   ; 0206AF90 0140a0e3
	bl       GameGetContext           ; 0206AF94 7e0f00eb
	ldr      r0, [r0, #0x798]         ; 0206AF98 980790e5
	cmp      r0, #0                   ; 0206AF9C 000050e3
	bne      .loc_0206AFB4            ; 0206AFA0 0300001a
	bl       GameGetContext           ; 0206AFA4 7a0f00eb
	ldrb     r0, [r0, #0x15]          ; 0206AFA8 1500d0e5
	cmp      r0, #3                   ; 0206AFAC 030050e3
	bne      .loc_0206AFF0            ; 0206AFB0 0e00001a
.loc_0206AFB4:
	bl       GameGetContextField50    ; 0206AFB4 b60f00eb
	cmp      r0, #1                   ; 0206AFB8 010050e3
	ble      .loc_0206AFC4            ; 0206AFBC 000000da
	bl       Sub_0206BCE8             ; 0206AFC0 480300eb
.loc_0206AFC4:
	bl       GameGetContext           ; 0206AFC4 720f00eb
	ldr      r0, [r0, #0x798]         ; 0206AFC8 980790e5
	cmp      r0, #0                   ; 0206AFCC 000050e3
	mov      r0, #0x15                ; 0206AFD0 1500a0e3
	beq      .loc_0206AFE0            ; 0206AFD4 0100000a
	ldr      r1, [pc, #0xd4]          ; 0206AFD8 d4109fe5
	b        .loc_0206AFE4            ; 0206AFDC 000000ea
.loc_0206AFE0:
	ldr      r1, [pc, #0xd0]          ; 0206AFE0 d0109fe5
.loc_0206AFE4:
	bl       Sub_020679FC             ; 0206AFE4 84f2ffeb
	mov      r0, #0                   ; 0206AFE8 0000a0e3
	pop      {r4, pc}                 ; 0206AFEC 1080bde8
.loc_0206AFF0:
	bl       Sub_0206F4CC             ; 0206AFF0 351100eb
	cmp      r0, #1                   ; 0206AFF4 010050e3
	moveq    r0, r4                   ; 0206AFF8 0400a001
	popeq    {r4, pc}                 ; 0206AFFC 1080bd08
	bl       GameGetContext           ; 0206B000 630f00eb
	ldr      r0, [r0, #0x57c]         ; 0206B004 7c0590e5
	cmp      r0, #0                   ; 0206B008 000050e3
	beq      .loc_0206B01C            ; 0206B00C 0200000a
	bl       GameGetContext           ; 0206B010 5f0f00eb
	mov      r1, #0                   ; 0206B014 0010a0e3
	str      r1, [r0, #0x57c]         ; 0206B018 7c1580e5
.loc_0206B01C:
	bl       GameGetContext           ; 0206B01C 5c0f00eb
	ldr      r0, [r0, #0x618]         ; 0206B020 180690e5
	cmp      r0, #0                   ; 0206B024 000050e3
	beq      .loc_0206B044            ; 0206B028 0500000a
	bl       GameGetContext           ; 0206B02C 580f00eb
	ldr      r0, [r0, #0x618]         ; 0206B030 180690e5
	bl       Format_0204B110          ; 0206B034 3580ffeb
	bl       GameGetContext           ; 0206B038 550f00eb
	mov      r1, #0                   ; 0206B03C 0010a0e3
	str      r1, [r0, #0x618]         ; 0206B040 181680e5
.loc_0206B044:
	bl       Sub_0206F7B4             ; 0206B044 da1100eb
	cmp      r0, #0                   ; 0206B048 000050e3
	beq      .loc_0206B060            ; 0206B04C 0300000a
	bl       GameGetContext           ; 0206B050 4f0f00eb
	ldrb     r0, [r0, #0x62f]         ; 0206B054 2f06d0e5
	cmp      r0, #0                   ; 0206B058 000050e3
	bne      .loc_0206B090            ; 0206B05C 0b00001a
.loc_0206B060:
	bl       Sub_0206F3AC             ; 0206B060 d11000eb
	cmp      r0, #0                   ; 0206B064 000050e3
	beq      .loc_0206B084            ; 0206B068 0500000a
	bl       GameGetContext           ; 0206B06C 480f00eb
	ldr      r0, [r0, #0x554]         ; 0206B070 540590e5
	mov      r1, #1                   ; 0206B074 0110a0e3
	bl       Sub_020649DC             ; 0206B078 57e6ffeb
	cmp      r0, #0                   ; 0206B07C 000050e3
	bne      .loc_0206B090            ; 0206B080 0200001a
.loc_0206B084:
	bl       GameGetContextField50    ; 0206B084 820f00eb
	cmp      r0, #1                   ; 0206B088 010050e3
	ble      .loc_0206B098            ; 0206B08C 010000da
.loc_0206B090:
	bl       Sub_0206BC20             ; 0206B090 e20200eb
	b        .loc_0206B0AC            ; 0206B094 040000ea
.loc_0206B098:
	mov      r0, #3                   ; 0206B098 0300a0e3
	bl       GameSetScene             ; 0206B09C 400f00eb
	mov      r0, #0                   ; 0206B0A0 0000a0e3
	bl       Sub_0206AC9C             ; 0206B0A4 fcfeffeb
	mov      r4, r0                   ; 0206B0A8 0040a0e1
.loc_0206B0AC:
	mov      r0, r4                   ; 0206B0AC 0400a0e1
	pop      {r4, pc}                 ; 0206B0B0 1080bde8
	.word    0xFFFEC5D0          ; 0206B0B4
	.word    0xFFFEC5D2          ; 0206B0B8


Sub_0206B0BC::
; General logic (not yet identified)
; arm at 0x0206B0BC, 0x2C0 bytes
; calls: Sub_0206F7B4, Sub_0206B5A8, Sub_0206B470, GameSetScene, GameGetContext, Sub_0206F4CC, Sub_0206F6C8, Sub_0206EDDC ...
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0206B0BC 78402de9
	sub      sp, sp, #0xc             ; 0206B0C0 0cd04de2
	cmp      r0, #3                   ; 0206B0C4 030050e3
	mov      r4, #1                   ; 0206B0C8 0140a0e3
	addls    pc, pc, r0, lsl #2       ; 0206B0CC 00f18f90
	b        .loc_0206B344            ; 0206B0D0 9b0000ea
.loc_0206B0D4:
	b        .loc_0206B0E4            ; 0206B0D4 020000ea
.loc_0206B0D8:
	b        .loc_0206B100            ; 0206B0D8 080000ea
.loc_0206B0DC:
	b        .loc_0206B130            ; 0206B0DC 130000ea
.loc_0206B0E0:
	b        .loc_0206B26C            ; 0206B0E0 610000ea
.loc_0206B0E4:
	bl       Sub_0206F7B4             ; 0206B0E4 b21100eb
	cmp      r0, #0                   ; 0206B0E8 000050e3
	beq      .loc_0206B0F8            ; 0206B0EC 0100000a
	bl       Sub_0206B5A8             ; 0206B0F0 2c0100eb
	b        .loc_0206B344            ; 0206B0F4 920000ea
.loc_0206B0F8:
	bl       Sub_0206B470             ; 0206B0F8 dc0000eb
	b        .loc_0206B344            ; 0206B0FC 900000ea
.loc_0206B100:
	mov      r0, r4                   ; 0206B100 0400a0e1
	bl       GameSetScene             ; 0206B104 260f00eb
	bl       GameGetContext           ; 0206B108 210f00eb
	ldrb     r0, [r0, #0x14]          ; 0206B10C 1400d0e5
	cmp      r0, #3                   ; 0206B110 030050e3
	bne      .loc_0206B344            ; 0206B114 8a00001a
	bl       GameGetContext           ; 0206B118 1d0f00eb
	mov      r4, r0                   ; 0206B11C 0040a0e1
	bl       GameGetContext           ; 0206B120 1b0f00eb
	ldr      r0, [r0, #0x554]         ; 0206B124 540590e5
	str      r0, [r4, #0x680]         ; 0206B128 800684e5
	b        .loc_0206B344            ; 0206B12C 840000ea
.loc_0206B130:
	mov      r0, r4                   ; 0206B130 0400a0e1
	bl       GameSetScene             ; 0206B134 1a0f00eb
	bl       Sub_0206F4CC             ; 0206B138 e31000eb
	cmp      r0, #1                   ; 0206B13C 010050e3
	bne      .loc_0206B14C            ; 0206B140 0100001a
	bl       Sub_0206F6C8             ; 0206B144 5f1100eb
	b        .loc_0206B344            ; 0206B148 7d0000ea
.loc_0206B14C:
	mov      r0, r4                   ; 0206B14C 0400a0e1
	bl       Sub_0206EDDC             ; 0206B150 210f00eb
	bl       GameGetContext           ; 0206B154 0e0f00eb
	mov      r1, #3                   ; 0206B158 0310a0e3
	strb     r1, [r0, #0x14]          ; 0206B15C 1410c0e5
	bl       GameGetContext           ; 0206B160 0b0f00eb
	ldrb     r0, [r0, #0x15]          ; 0206B164 1500d0e5
	cmp      r0, #0                   ; 0206B168 000050e3
	beq      .loc_0206B180            ; 0206B16C 0300000a
	bl       GameGetContext           ; 0206B170 070f00eb
	ldrb     r0, [r0, #0x15]          ; 0206B174 1500d0e5
	cmp      r0, #1                   ; 0206B178 010050e3
	bne      .loc_0206B19C            ; 0206B17C 0600001a
.loc_0206B180:
	bl       GameGetContext           ; 0206B180 030f00eb
	strb     r4, [r0, #0x18]          ; 0206B184 1840c0e5
	bl       GameGetContext           ; 0206B188 010f00eb
	mov      r5, r0                   ; 0206B18C 0050a0e1
	bl       GameGetContext           ; 0206B190 ff0e00eb
	ldr      r0, [r0, #0x678]         ; 0206B194 780690e5
	str      r0, [r5, #0x5dc]         ; 0206B198 dc0585e5
.loc_0206B19C:
	bl       Timer_0206CB68           ; 0206B19C 710600eb
	bl       Sub_0206F7B4             ; 0206B1A0 831100eb
	cmp      r0, #0                   ; 0206B1A4 000050e3
	beq      .loc_0206B344            ; 0206B1A8 6500000a
	bl       GameGetContext           ; 0206B1AC f80e00eb
	add      r0, r0, #0x17c           ; 0206B1B0 5f0f80e2
	add      r0, r0, #0x400           ; 0206B1B4 010b80e2
	bl       Sub_0206F3D8             ; 0206B1B8 861000eb
	cmp      r0, #0                   ; 0206B1BC 000050e3
	beq      .loc_0206B260            ; 0206B1C0 2600000a
	bl       GameGetContext           ; 0206B1C4 f20e00eb
	ldr      r1, [r0, #0x554]         ; 0206B1C8 541590e5
	add      r0, r0, #0x154           ; 0206B1CC 550f80e2
	add      r0, r0, #0x400           ; 0206B1D0 010b80e2
	str      r1, [sp, #8]             ; 0206B1D4 08108de5
	bl       Sub_0206EEA4             ; 0206B1D8 310f00eb
	bl       GameGetContext           ; 0206B1DC ec0e00eb
	mov      r5, r0                   ; 0206B1E0 0050a0e1
	bl       GameGetContext           ; 0206B1E4 ea0e00eb
	add      r1, r5, #0x154           ; 0206B1E8 551f85e2
	add      r0, r0, #0x17c           ; 0206B1EC 5f0f80e2
	add      r5, r1, #0x400           ; 0206B1F0 015b81e2
	add      r6, r0, #0x400           ; 0206B1F4 016b80e2
	ldm      r6!, {r0, r1, r2, r3}    ; 0206B1F8 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 0206B1FC 0f00a5e8
	ldm      r6!, {r0, r1, r2, r3}    ; 0206B200 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 0206B204 0f00a5e8
	ldm      r6, {r0, r1}             ; 0206B208 030096e8
	stm      r5, {r0, r1}             ; 0206B20C 030085e8
	bl       GameGetContext           ; 0206B210 df0e00eb
	add      r1, r0, #0x154           ; 0206B214 551f80e2
	add      r3, r1, #0x400           ; 0206B218 013b81e2
	add      r1, sp, #8               ; 0206B21C 08108de2
	stm      sp, {r1, r4}             ; 0206B220 12008de8
	ldr      r2, [r3, #4]             ; 0206B224 042093e5
	ldr      r1, [r0, #0x554]         ; 0206B228 541590e5
	ldrh     r3, [r3, #0xc]           ; 0206B22C bc30d3e1
	mov      r0, #9                   ; 0206B230 0900a0e3
	bl       Sub_02068D94             ; 0206B234 d6f6ffeb
	mov      r5, r0                   ; 0206B238 0050a0e1
	bl       GameGetContext           ; 0206B23C d40e00eb
	add      r0, r0, #0x17c           ; 0206B240 5f0f80e2
	add      r0, r0, #0x400           ; 0206B244 010b80e2
	bl       Sub_0206F3C4             ; 0206B248 5d1000eb
	mov      r0, r5                   ; 0206B24C 0500a0e1
	bl       Sub_0206A80C             ; 0206B250 6dfdffeb
	cmp      r0, #0                   ; 0206B254 000050e3
	addne    sp, sp, #0xc             ; 0206B258 0cd08d12
	popne    {r3, r4, r5, r6, pc}     ; 0206B25C 7880bd18
.loc_0206B260:
	bl       GameGetContext           ; 0206B260 cb0e00eb
	strb     r4, [r0, #0x62f]         ; 0206B264 2f46c0e5
	b        .loc_0206B344            ; 0206B268 350000ea
.loc_0206B26C:
	bl       GameGetContext           ; 0206B26C c80e00eb
	mov      r5, r4                   ; 0206B270 0450a0e1
	strb     r5, [r0, #0xd]           ; 0206B274 0d50c0e5
	bl       Sub_0206B37C             ; 0206B278 3f0000eb
	bl       GameGetContext           ; 0206B27C c40e00eb
	mov      r4, #0                   ; 0206B280 0040a0e3
	str      r4, [r0, #0x798]         ; 0206B284 984780e5
	bl       GameGetContext           ; 0206B288 c10e00eb
	ldr      r0, [r0, #0x10]          ; 0206B28C 100090e5
	bl       Sub_0204C144             ; 0206B290 ab83ffeb
	bl       GameGetContext           ; 0206B294 be0e00eb
	ldr      r0, [r0, #0x680]         ; 0206B298 800690e5
	cmp      r0, #0                   ; 0206B29C 000050e3
	movne    r5, r4                   ; 0206B2A0 0450a011
	bl       GameGetContext           ; 0206B2A4 ba0e00eb
	mov      r6, r0                   ; 0206B2A8 0060a0e1
	bl       GameGetContext           ; 0206B2AC b80e00eb
	ldr      r0, [r0, #0x680]         ; 0206B2B0 800690e5
	bl       Sub_02061FE0             ; 0206B2B4 49dbffeb
	mov      r4, r0                   ; 0206B2B8 0040a0e1
	bl       GameGetContext           ; 0206B2BC b40e00eb
	str      r4, [sp]                 ; 0206B2C0 00408de5
	ldr      r0, [r0, #0x774]         ; 0206B2C4 740790e5
	mov      r2, r5                   ; 0206B2C8 0520a0e1
	mov      r5, #0                   ; 0206B2CC 0050a0e3
	str      r0, [sp, #4]             ; 0206B2D0 04008de5
	ldr      r4, [r6, #0x770]         ; 0206B2D4 704796e5
	mov      r0, r5                   ; 0206B2D8 0500a0e1
	mov      r1, r5                   ; 0206B2DC 0510a0e1
	mov      r3, r5                   ; 0206B2E0 0530a0e1
	blx      r4                       ; 0206B2E4 34ff2fe1
	bl       Sub_02065658             ; 0206B2E8 dae8ffeb
	bl       GameGetContext           ; 0206B2EC a80e00eb
	ldrb     r0, [r0, #0x14]          ; 0206B2F0 1400d0e5
	cmp      r0, #2                   ; 0206B2F4 020050e3
	bne      .loc_0206B31C            ; 0206B2F8 0700001a
	sub      r0, r5, #1               ; 0206B2FC 010045e2
	bl       Sub_020680A0             ; 0206B300 66f3ffeb
	bl       Sub_0206CB94             ; 0206B304 220600eb
	cmp      r0, #0                   ; 0206B308 000050e3
	addne    sp, sp, #0xc             ; 0206B30C 0cd08d12
	popne    {r3, r4, r5, r6, pc}     ; 0206B310 7880bd18
	mov      r0, #0xd                 ; 0206B314 0d00a0e3
	b        .loc_0206B328            ; 0206B318 020000ea
.loc_0206B31C:
	mov      r0, #2                   ; 0206B31C 0200a0e3
	bl       Sub_020680A0             ; 0206B320 5ef3ffeb
	mov      r0, #1                   ; 0206B324 0100a0e3
.loc_0206B328:
	bl       GameSetScene             ; 0206B328 9d0e00eb
	bl       GameGetContext           ; 0206B32C 980e00eb
	mov      r4, #0                   ; 0206B330 0040a0e3
	str      r4, [r0, #0x680]         ; 0206B334 804680e5
	bl       GameGetContext           ; 0206B338 950e00eb
	strb     r4, [r0, #0x62a]         ; 0206B33C 2a46c0e5
	bl       Timer_0206EE3C           ; 0206B340 bd0e00eb
.loc_0206B344:
	bl       GameGetContext           ; 0206B344 920e00eb
	ldr      r0, [r0, #0x5e0]         ; 0206B348 e00590e5
	cmp      r0, #0                   ; 0206B34C 000050e3
	addeq    sp, sp, #0xc             ; 0206B350 0cd08d02
	popeq    {r3, r4, r5, r6, pc}     ; 0206B354 7880bd08
	bl       GameGetContext           ; 0206B358 8d0e00eb
	ldr      r0, [r0, #0x5e0]         ; 0206B35C e00590e5
	bl       Sub_020311AC             ; 0206B360 9117ffeb
	bl       GameGetContext           ; 0206B364 8a0e00eb
	mov      r2, #0                   ; 0206B368 0020a0e3
	str      r2, [r0, #0x5f0]         ; 0206B36C f02580e5
	str      r2, [r0, #0x5f4]         ; 0206B370 f42580e5
	add      sp, sp, #0xc             ; 0206B374 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 0206B378 7880bde8


Sub_0206B37C::
; General logic (not yet identified)
; arm at 0x0206B37C, 0x2C bytes
; calls: GameGetContext, Sub_0206F7B4, Sub_0206B458, Sub_0206B3A8
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0206B37C 08402de9
	bl       GameGetContext           ; 0206B380 830e00eb
	mov      r1, #0                   ; 0206B384 0010a0e3
	strb     r1, [r0, #0x5f9]         ; 0206B388 f915c0e5
	bl       Sub_0206F7B4             ; 0206B38C 081100eb
	cmp      r0, #0                   ; 0206B390 000050e3
	beq      .loc_0206B3A0            ; 0206B394 0100000a
	bl       Sub_0206B458             ; 0206B398 2e0000eb
	pop      {r3, pc}                 ; 0206B39C 0880bde8
.loc_0206B3A0:
	bl       Sub_0206B3A8             ; 0206B3A0 000000eb
	pop      {r3, pc}                 ; 0206B3A4 0880bde8


Sub_0206B3A8::
; General logic (not yet identified)
; arm at 0x0206B3A8, 0xB0 bytes
; calls: GameGetContext, Sub_0206F3AC, Sub_0206EF54, Sub_0206F394, GameGetContextField50, Sub_0206EEA4, Sub_0206F204, Sub_02064CA4 ...
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0206B3A8 10402de9
	bl       GameGetContext           ; 0206B3AC 780e00eb
	ldrb     r0, [r0, #0x14]          ; 0206B3B0 1400d0e5
	cmp      r0, #2                   ; 0206B3B4 020050e3
	bne      .loc_0206B3E0            ; 0206B3B8 0800001a
	bl       Sub_0206F3AC             ; 0206B3BC fa0f00eb
	cmp      r0, #0                   ; 0206B3C0 000050e3
	popeq    {r4, pc}                 ; 0206B3C4 1080bd08
	bl       GameGetContext           ; 0206B3C8 710e00eb
	add      r0, r0, #0x154           ; 0206B3CC 550f80e2
	add      r0, r0, #0x400           ; 0206B3D0 010b80e2
	bl       Sub_0206EF54             ; 0206B3D4 de0e00eb
	bl       Sub_0206F394             ; 0206B3D8 ed0f00eb
	pop      {r4, pc}                 ; 0206B3DC 1080bde8
.loc_0206B3E0:
	bl       GameGetContextField50    ; 0206B3E0 ab0e00eb
	cmp      r0, #1                   ; 0206B3E4 010050e3
	bne      .loc_0206B404            ; 0206B3E8 0500001a
	bl       GameGetContext           ; 0206B3EC 680e00eb
	add      r0, r0, #0x154           ; 0206B3F0 550f80e2
	add      r0, r0, #0x400           ; 0206B3F4 010b80e2
	bl       Sub_0206EEA4             ; 0206B3F8 a90e00eb
	bl       Sub_0206F394             ; 0206B3FC e40f00eb
	pop      {r4, pc}                 ; 0206B400 1080bde8
.loc_0206B404:
	bl       GameGetContext           ; 0206B404 620e00eb
	add      r4, r0, #0x17c           ; 0206B408 5f4f80e2
	ldr      r0, [r0, #0x57c]         ; 0206B40C 7c0590e5
	cmp      r0, #0                   ; 0206B410 000050e3
	popeq    {r4, pc}                 ; 0206B414 1080bd08
	bl       Sub_0206F204             ; 0206B418 790f00eb
	cmp      r0, #0                   ; 0206B41C 000050e3
	beq      .loc_0206B42C            ; 0206B420 0100000a
	ldrb     r0, [r0, #0x16]          ; 0206B424 1600d0e5
	bl       Sub_02064CA4             ; 0206B428 1de6ffeb
.loc_0206B42C:
	ldrb     r0, [r4, #0x416]         ; 0206B42C 1604d4e5
	bl       Sub_0206F268             ; 0206B430 8c0f00eb
	cmp      r0, #0                   ; 0206B434 000050e3
	beq      .loc_0206B444            ; 0206B438 0100000a
	ldrb     r0, [r0, #0x16]          ; 0206B43C 1600d0e5
	bl       Sub_02064CA4             ; 0206B440 17e6ffeb
.loc_0206B444:
	add      r0, r4, #0x400           ; 0206B444 010b84e2
	bl       Sub_0206EF54             ; 0206B448 c10e00eb
	mov      r0, #0                   ; 0206B44C 0000a0e3
	str      r0, [r4, #0x400]         ; 0206B450 000484e5
	pop      {r4, pc}                 ; 0206B454 1080bde8


Sub_0206B458::
; General logic (not yet identified)
; arm at 0x0206B458, 0x18 bytes
; calls: Sub_0206B3A8, GameGetContext
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0206B458 08402de9
	bl       Sub_0206B3A8             ; 0206B45C d1ffffeb
	bl       GameGetContext           ; 0206B460 4b0e00eb
	mov      r1, #0                   ; 0206B464 0010a0e3
	strb     r1, [r0, #0x62f]         ; 0206B468 2f16c0e5
	pop      {r3, pc}                 ; 0206B46C 0880bde8


Sub_0206B470::
; Contains a loop
; arm at 0x0206B470, 0x138 bytes
; calls: GameGetContext, GameSetScene, Sub_0206F4CC, GameGetContextField50, OsGetTick, Sub_0204C144, Sub_0206F1D4, Sub_0206BED0
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0206B470 70402de9
	mov      r4, #0                   ; 0206B474 0040a0e3
	bl       GameGetContext           ; 0206B478 450e00eb
	ldr      r0, [r0, #0x5a4]         ; 0206B47C a40590e5
	cmp      r0, #0                   ; 0206B480 000050e3
	bne      .loc_0206B498            ; 0206B484 0300001a
	bl       GameGetContext           ; 0206B488 410e00eb
	ldr      r0, [r0, #0x5a8]         ; 0206B48C a80590e5
	cmp      r0, #0xf                 ; 0206B490 0f0050e3
	bne      .loc_0206B4C0            ; 0206B494 0900001a
.loc_0206B498:
	bl       GameGetContext           ; 0206B498 3d0e00eb
	mov      r4, #0                   ; 0206B49C 0040a0e3
	strb     r4, [r0, #0x18]          ; 0206B4A0 1840c0e5
	bl       GameGetContext           ; 0206B4A4 3a0e00eb
	str      r4, [r0, #0x5dc]         ; 0206B4A8 dc4580e5
	mov      r0, #1                   ; 0206B4AC 0100a0e3
	bl       GameSetScene             ; 0206B4B0 3b0e00eb
	bl       Sub_0206F4CC             ; 0206B4B4 041000eb
	mov      r0, r4                   ; 0206B4B8 0400a0e1
	pop      {r4, r5, r6, pc}         ; 0206B4BC 7080bde8
.loc_0206B4C0:
	bl       GameGetContext           ; 0206B4C0 330e00eb
	strb     r4, [r0, #0x18]          ; 0206B4C4 1840c0e5
	bl       GameGetContext           ; 0206B4C8 310e00eb
	str      r4, [r0, #0x5dc]         ; 0206B4CC dc4580e5
	bl       GameGetContext           ; 0206B4D0 2f0e00eb
	ldrb     r0, [r0, #0xd]           ; 0206B4D4 0d00d0e5
	cmp      r0, #0                   ; 0206B4D8 000050e3
	bne      .loc_0206B504            ; 0206B4DC 0800001a
	bl       GameGetContextField50    ; 0206B4E0 6b0e00eb
	cmp      r0, #1                   ; 0206B4E4 010050e3
	bne      .loc_0206B504            ; 0206B4E8 0500001a
	bl       OsGetTick                ; 0206B4EC 526dfeeb
	mov      r5, r0                   ; 0206B4F0 0050a0e1
	mov      r6, r1                   ; 0206B4F4 0160a0e1
	bl       GameGetContext           ; 0206B4F8 250e00eb
	str      r5, [r0, #0x7a0]         ; 0206B4FC a05780e5
	str      r6, [r0, #0x7a4]         ; 0206B500 a46780e5
.loc_0206B504:
	bl       GameGetContext           ; 0206B504 220e00eb
	ldr      r0, [r0, #0x10]          ; 0206B508 100090e5
	bl       Sub_0204C144             ; 0206B50C 0c83ffeb
	bl       GameGetContext           ; 0206B510 1f0e00eb
	ldrb     r0, [r0, #0x14]          ; 0206B514 1400d0e5
	cmp      r0, #2                   ; 0206B518 020050e3
	bne      .loc_0206B534            ; 0206B51C 0400001a
	bl       GameGetContext           ; 0206B520 1b0e00eb
	mov      r5, r0                   ; 0206B524 0050a0e1
	bl       GameGetContext           ; 0206B528 190e00eb
	ldr      r0, [r0, #0x554]         ; 0206B52C 540590e5
	str      r0, [r5, #0x680]         ; 0206B530 800685e5
.loc_0206B534:
	mov      r0, #0x13                ; 0206B534 1300a0e3
	bl       GameSetScene             ; 0206B538 190e00eb
	bl       GameGetContext           ; 0206B53C 140e00eb
	mov      r1, #0                   ; 0206B540 0010a0e3
	str      r1, [r0, #0x650]         ; 0206B544 501680e5
	mov      r6, #1                   ; 0206B548 0160a0e3
	bl       GameGetContextField50    ; 0206B54C 500e00eb
	cmp      r0, #1                   ; 0206B550 010050e3
	ble      .loc_0206B580            ; 0206B554 090000da
	mov      r5, #2                   ; 0206B558 0250a0e3
.loc_0206B55C:
	mov      r0, r6                   ; 0206B55C 0600a0e1
	bl       Sub_0206F1D4             ; 0206B560 1b0f00eb
	ldrb     r0, [r0, #0x16]          ; 0206B564 1600d0e5
	mov      r1, r5                   ; 0206B568 0510a0e1
	bl       Sub_0206BED0             ; 0206B56C 570200eb
	add      r6, r6, #1               ; 0206B570 016086e2
	bl       GameGetContextField50    ; 0206B574 460e00eb
	cmp      r6, r0                   ; 0206B578 000056e1
	blt      .loc_0206B55C            ; 0206B57C f6ffffba
.loc_0206B580:
	bl       GameGetContext           ; 0206B580 030e00eb
	ldrb     r0, [r0, #0x56a]         ; 0206B584 6a05d0e5
	mov      r1, #2                   ; 0206B588 0210a0e3
	bl       Sub_0206BED0             ; 0206B58C 4f0200eb
	bl       GameGetContext           ; 0206B590 ff0d00eb
	ldrb     r0, [r0, #0x14]          ; 0206B594 1400d0e5
	cmp      r0, #2                   ; 0206B598 020050e3
	movne    r4, #1                   ; 0206B59C 0140a013
	mov      r0, r4                   ; 0206B5A0 0400a0e1
	pop      {r4, r5, r6, pc}         ; 0206B5A4 7080bde8


Sub_0206B5A8::
; General logic (not yet identified)
; arm at 0x0206B5A8, 0x17C bytes
; calls: GameGetContext, GameGetContextField50_0206F7D0, GameSetScene, Sub_0206F1D4, Sub_0206B470, Sub_02068D94, Sub_0206A80C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0206B5A8 f8402de9
	sub      sp, sp, #0x70            ; 0206B5AC 70d04de2
	mov      r4, #0                   ; 0206B5B0 0040a0e3
	bl       GameGetContext           ; 0206B5B4 f60d00eb
	add      r0, r0, #0x154           ; 0206B5B8 550f80e2
	add      r6, sp, #8               ; 0206B5BC 08608de2
	add      r7, r0, #0x400           ; 0206B5C0 017b80e2
	mov      r5, r6                   ; 0206B5C4 0650a0e1
	ldm      r7!, {r0, r1, r2, r3}    ; 0206B5C8 0f00b7e8
	stm      r6!, {r0, r1, r2, r3}    ; 0206B5CC 0f00a6e8
	ldm      r7!, {r0, r1, r2, r3}    ; 0206B5D0 0f00b7e8
	stm      r6!, {r0, r1, r2, r3}    ; 0206B5D4 0f00a6e8
	ldm      r7, {r0, r1}             ; 0206B5D8 030097e8
	stm      r6, {r0, r1}             ; 0206B5DC 030086e8
	bl       GameGetContext           ; 0206B5E0 eb0d00eb
	mov      r6, r0                   ; 0206B5E4 0060a0e1
	bl       GameGetContextField50_0206F7D0 ; 0206B5E8 781000eb
	ldrb     r1, [r6, #0x620]         ; 0206B5EC 2016d6e5
	sub      r0, r0, #1               ; 0206B5F0 010040e2
	cmp      r1, r0                   ; 0206B5F4 000051e1
	bge      .loc_0206B670            ; 0206B5F8 1c0000aa
	bl       GameGetContextField50_0206F7D0 ; 0206B5FC 731000eb
	mov      r6, r0                   ; 0206B600 0060a0e1
	bl       GameGetContext           ; 0206B604 e20d00eb
	ldrb     r1, [r0, #0x620]         ; 0206B608 2016d0e5
	sub      r2, r6, #1               ; 0206B60C 012046e2
	mov      r0, #0x10                ; 0206B610 1000a0e3
	sub      r1, r2, r1               ; 0206B614 011042e0
	and      r6, r1, #0xff            ; 0206B618 ff6001e2
	bl       GameSetScene             ; 0206B61C e00d00eb
	mov      r0, r6                   ; 0206B620 0600a0e1
	bl       Sub_0206F1D4             ; 0206B624 ea0e00eb
	ldr      r1, [r0]                 ; 0206B628 001090e5
	str      r6, [sp, #0x34]          ; 0206B62C 34608de5
	str      r1, [sp, #0x30]          ; 0206B630 30108de5
	ldrb     r1, [r0, #0x16]          ; 0206B634 1610d0e5
	str      r1, [sp, #0x38]          ; 0206B638 38108de5
	ldr      r1, [r0, #4]             ; 0206B63C 041090e5
	str      r1, [sp, #0x3c]          ; 0206B640 3c108de5
	ldrh     r1, [r0, #0xc]           ; 0206B644 bc10d0e1
	str      r1, [sp, #0x40]          ; 0206B648 40108de5
	ldr      r1, [r0, #8]             ; 0206B64C 081090e5
	str      r1, [sp, #0x44]          ; 0206B650 44108de5
	ldrh     r1, [r0, #0xe]           ; 0206B654 be10d0e1
	str      r1, [sp, #0x48]          ; 0206B658 48108de5
	ldrb     r1, [r0, #0x17]          ; 0206B65C 1710d0e5
	str      r1, [sp, #0x4c]          ; 0206B660 4c108de5
	ldr      r0, [r0, #0x24]          ; 0206B664 240090e5
	str      r0, [sp, #0x50]          ; 0206B668 50008de5
	b        .loc_0206B684            ; 0206B66C 040000ea
.loc_0206B670:
	bl       GameGetContext           ; 0206B670 c70d00eb
	strb     r4, [r0, #0x620]         ; 0206B674 2046c0e5
	bl       Sub_0206B470             ; 0206B678 7cffffeb
	add      sp, sp, #0x70            ; 0206B67C 70d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0206B680 f880bde8
.loc_0206B684:
	bl       GameGetContext           ; 0206B684 c20d00eb
	ldr      r0, [r0, #0x61c]         ; 0206B688 1c0690e5
	cmp      r0, #0x13                ; 0206B68C 130050e3
	beq      .loc_0206B718            ; 0206B690 2000000a
	add      r7, sp, #0x30            ; 0206B694 30708de2
	mov      r0, #9                   ; 0206B698 0900a0e3
	str      r7, [sp]                 ; 0206B69C 00708de5
	str      r0, [sp, #4]             ; 0206B6A0 04008de5
	ldrh     r3, [r5, #0xc]           ; 0206B6A4 bc30d5e1
	mov      r0, #8                   ; 0206B6A8 0800a0e3
	ldm      r5, {r1, r2}             ; 0206B6AC 060095e8
	bl       Sub_02068D94             ; 0206B6B0 b7f5ffeb
	bl       Sub_0206A80C             ; 0206B6B4 54fcffeb
	cmp      r0, #0                   ; 0206B6B8 000050e3
	addne    sp, sp, #0x70            ; 0206B6BC 70d08d12
	movne    r0, r4                   ; 0206B6C0 0400a011
	popne    {r3, r4, r5, r6, r7, pc} ; 0206B6C4 f880bd18
	mov      r0, r6                   ; 0206B6C8 0600a0e1
	bl       Sub_0206F1D4             ; 0206B6CC c00e00eb
	ldrb     r1, [r5, #0x16]          ; 0206B6D0 1610d5e5
	ldr      r2, [r5]                 ; 0206B6D4 002095e5
	str      r1, [sp, #0x34]          ; 0206B6D8 34108de5
	str      r2, [sp, #0x30]          ; 0206B6DC 30208de5
	str      r7, [sp]                 ; 0206B6E0 00708de5
	mov      r1, #2                   ; 0206B6E4 0210a0e3
	str      r1, [sp, #4]             ; 0206B6E8 04108de5
	ldrh     r3, [r0, #0xc]           ; 0206B6EC bc30d0e1
	ldm      r0, {r1, r2}             ; 0206B6F0 060090e8
	mov      r0, #0xa                 ; 0206B6F4 0a00a0e3
	bl       Sub_02068D94             ; 0206B6F8 a5f5ffeb
	bl       Sub_0206A80C             ; 0206B6FC 42fcffeb
	cmp      r0, #0                   ; 0206B700 000050e3
	addne    sp, sp, #0x70            ; 0206B704 70d08d12
	movne    r0, r4                   ; 0206B708 0400a011
	popne    {r3, r4, r5, r6, r7, pc} ; 0206B70C f880bd18
	bl       GameGetContext           ; 0206B710 9f0d00eb
	strb     r4, [r0, #0x6d9]         ; 0206B714 d946c0e5
.loc_0206B718:
	mov      r0, #0                   ; 0206B718 0000a0e3
	add      sp, sp, #0x70            ; 0206B71C 70d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0206B720 f880bde8


Sub_0206B724::
; General logic (not yet identified)
; arm at 0x0206B724, 0x1A0 bytes
; calls: GameGetContext, Sub_0206B8C4, Strlen_0206496C, Format_0204B110, Sub_0204719C, Sub_0206ADD0, Sub_0206A80C, Sub_0206B974
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0206B724 38402de9
	mov      r4, #0                   ; 0206B728 0040a0e3
	bl       GameGetContext           ; 0206B72C 980d00eb
	mov      r5, r4                   ; 0206B730 0450a0e1
	str      r5, [r0, #0x680]         ; 0206B734 805680e5
	bl       GameGetContext           ; 0206B738 950d00eb
	ldr      r0, [r0, #0x61c]         ; 0206B73C 1c0690e5
	cmp      r0, #0x16                ; 0206B740 160050e3
	bne      .loc_0206B750            ; 0206B744 0100001a
	bl       Sub_0206B8C4             ; 0206B748 5d0000eb
	pop      {r3, r4, r5, pc}         ; 0206B74C 3880bde8
.loc_0206B750:
	bl       Strlen_0206496C          ; 0206B750 85e4ffeb
	cmp      r0, #0                   ; 0206B754 000050e3
	movne    r5, #1                   ; 0206B758 0150a013
	bl       GameGetContext           ; 0206B75C 8c0d00eb
	mov      r1, #1                   ; 0206B760 0110a0e3
	strb     r1, [r0, #0x62a]         ; 0206B764 2a16c0e5
	bl       GameGetContext           ; 0206B768 890d00eb
	ldrb     r0, [r0, #0x14]          ; 0206B76C 1400d0e5
	cmp      r0, #3                   ; 0206B770 030050e3
	bne      .loc_0206B7E0            ; 0206B774 1900001a
	bl       GameGetContext           ; 0206B778 850d00eb
	ldr      r0, [r0, #0x618]         ; 0206B77C 180690e5
	cmp      r0, #0                   ; 0206B780 000050e3
	beq      .loc_0206B79C            ; 0206B784 0400000a
	bl       GameGetContext           ; 0206B788 810d00eb
	ldr      r0, [r0, #0x618]         ; 0206B78C 180690e5
	bl       Format_0204B110          ; 0206B790 5e7effeb
	bl       GameGetContext           ; 0206B794 7e0d00eb
	str      r4, [r0, #0x618]         ; 0206B798 184680e5
.loc_0206B79C:
	bl       GameGetContext           ; 0206B79C 7c0d00eb
	mov      r1, #1                   ; 0206B7A0 0110a0e3
	strb     r1, [r0, #0x62a]         ; 0206B7A4 2a16c0e5
	cmp      r5, #0                   ; 0206B7A8 000055e3
	beq      .loc_0206B7C4            ; 0206B7AC 0400000a
	bl       GameGetContext           ; 0206B7B0 770d00eb
	ldr      r0, [r0, #4]             ; 0206B7B4 040090e5
	ldr      r0, [r0]                 ; 0206B7B8 000090e5
	bl       Sub_0204719C             ; 0206B7BC 766effeb
	b        .loc_0206B7D8            ; 0206B7C0 040000ea
.loc_0206B7C4:
	mov      r0, #0                   ; 0206B7C4 0000a0e3
	bl       Sub_0206ADD0             ; 0206B7C8 80fdffeb
	bl       Sub_0206A80C             ; 0206B7CC 0efcffeb
	cmp      r0, #0                   ; 0206B7D0 000050e3
	popne    {r3, r4, r5, pc}         ; 0206B7D4 3880bd18
.loc_0206B7D8:
	bl       Sub_0206B8C4             ; 0206B7D8 390000eb
	pop      {r3, r4, r5, pc}         ; 0206B7DC 3880bde8
.loc_0206B7E0:
	bl       GameGetContext           ; 0206B7E0 6b0d00eb
	ldr      r0, [r0, #0x61c]         ; 0206B7E4 1c0690e5
	cmp      r0, #3                   ; 0206B7E8 030050e3
	beq      .loc_0206B840            ; 0206B7EC 1300000a
	bl       GameGetContext           ; 0206B7F0 670d00eb
	ldr      r0, [r0, #0x61c]         ; 0206B7F4 1c0690e5
	cmp      r0, #4                   ; 0206B7F8 040050e3
	beq      .loc_0206B840            ; 0206B7FC 0f00000a
	bl       GameGetContext           ; 0206B800 630d00eb
	ldr      r0, [r0, #0x61c]         ; 0206B804 1c0690e5
	cmp      r0, #5                   ; 0206B808 050050e3
	beq      .loc_0206B840            ; 0206B80C 0b00000a
	bl       GameGetContext           ; 0206B810 5f0d00eb
	ldr      r0, [r0, #0x61c]         ; 0206B814 1c0690e5
	cmp      r0, #6                   ; 0206B818 060050e3
	beq      .loc_0206B840            ; 0206B81C 0700000a
	bl       GameGetContext           ; 0206B820 5b0d00eb
	ldr      r0, [r0, #0x61c]         ; 0206B824 1c0690e5
	cmp      r0, #0xe                 ; 0206B828 0e0050e3
	beq      .loc_0206B840            ; 0206B82C 0300000a
	bl       GameGetContext           ; 0206B830 570d00eb
	ldr      r0, [r0, #0x61c]         ; 0206B834 1c0690e5
	cmp      r0, #0xf                 ; 0206B838 0f0050e3
	bne      .loc_0206B874            ; 0206B83C 0c00001a
.loc_0206B840:
	bl       GameGetContext           ; 0206B840 530d00eb
	ldr      r0, [r0, #0x67c]         ; 0206B844 7c0690e5
	cmp      r0, #0                   ; 0206B848 000050e3
	beq      .loc_0206B864            ; 0206B84C 0400000a
	mov      r0, #0                   ; 0206B850 0000a0e3
	bl       Sub_0206ADD0             ; 0206B854 5dfdffeb
	bl       Sub_0206A80C             ; 0206B858 ebfbffeb
	cmp      r0, #0                   ; 0206B85C 000050e3
	popne    {r3, r4, r5, pc}         ; 0206B860 3880bd18
.loc_0206B864:
	bl       Sub_0206B974             ; 0206B864 420000eb
	bl       Sub_0206A80C             ; 0206B868 e7fbffeb
	cmp      r0, #0                   ; 0206B86C 000050e3
	popne    {r3, r4, r5, pc}         ; 0206B870 3880bd18
.loc_0206B874:
	bl       GameGetContext           ; 0206B874 460d00eb
	ldr      r0, [r0, #0x618]         ; 0206B878 180690e5
	cmp      r0, #0                   ; 0206B87C 000050e3
	beq      .loc_0206B898            ; 0206B880 0400000a
	bl       GameGetContext           ; 0206B884 420d00eb
	ldr      r0, [r0, #0x618]         ; 0206B888 180690e5
	bl       Format_0204B110          ; 0206B88C 1f7effeb
	bl       GameGetContext           ; 0206B890 3f0d00eb
	str      r4, [r0, #0x618]         ; 0206B894 184680e5
.loc_0206B898:
	cmp      r5, #0                   ; 0206B898 000055e3
	beq      .loc_0206B8BC            ; 0206B89C 0600000a
	bl       GameGetContext           ; 0206B8A0 3b0d00eb
	mov      r1, #1                   ; 0206B8A4 0110a0e3
	strb     r1, [r0, #0x62a]         ; 0206B8A8 2a16c0e5
	bl       GameGetContext           ; 0206B8AC 380d00eb
	ldr      r0, [r0, #4]             ; 0206B8B0 040090e5
	ldr      r0, [r0]                 ; 0206B8B4 000090e5
	bl       Sub_0204719C             ; 0206B8B8 376effeb
.loc_0206B8BC:
	bl       Sub_0206B8C4             ; 0206B8BC 000000eb
	pop      {r3, r4, r5, pc}         ; 0206B8C0 3880bde8


Sub_0206B8C4::
; General logic (not yet identified)
; arm at 0x0206B8C4, 0xB0 bytes
; calls: Sub_020680A0, Sub_0206CB94, Sub_02068554, GameGetContext, Sub_02061FE0
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0206B8C4 f8402de9
	sub      sp, sp, #8               ; 0206B8C8 08d04de2
	mov      r6, #1                   ; 0206B8CC 0160a0e3
	mov      r0, r6                   ; 0206B8D0 0600a0e1
	bl       Sub_020680A0             ; 0206B8D4 f1f1ffeb
	bl       Sub_0206CB94             ; 0206B8D8 ad0400eb
	cmp      r0, #0                   ; 0206B8DC 000050e3
	addne    sp, sp, #8               ; 0206B8E0 08d08d12
	popne    {r3, r4, r5, r6, r7, pc} ; 0206B8E4 f880bd18
	bl       Sub_02068554             ; 0206B8E8 19f3ffeb
	bl       GameGetContext           ; 0206B8EC 280d00eb
	ldr      r0, [r0, #0x680]         ; 0206B8F0 800690e5
	cmp      r0, #0                   ; 0206B8F4 000050e3
	bne      .loc_0206B90C            ; 0206B8F8 0300001a
	bl       GameGetContext           ; 0206B8FC 240d00eb
	ldrb     r0, [r0, #0x14]          ; 0206B900 1400d0e5
	cmp      r0, #2                   ; 0206B904 020050e3
	movne    r6, #0                   ; 0206B908 0060a013
.loc_0206B90C:
	bl       GameGetContext           ; 0206B90C 200d00eb
	ldr      r0, [r0, #0x680]         ; 0206B910 800690e5
	mov      r7, #1                   ; 0206B914 0170a0e3
	cmp      r0, #0                   ; 0206B918 000050e3
	movne    r7, #0                   ; 0206B91C 0070a013
	bl       GameGetContext           ; 0206B920 1b0d00eb
	mov      r5, r0                   ; 0206B924 0050a0e1
	bl       GameGetContext           ; 0206B928 190d00eb
	ldr      r0, [r0, #0x680]         ; 0206B92C 800690e5
	bl       Sub_02061FE0             ; 0206B930 aad9ffeb
	mov      r4, r0                   ; 0206B934 0040a0e1
	bl       GameGetContext           ; 0206B938 150d00eb
	str      r4, [sp]                 ; 0206B93C 00408de5
	ldr      r0, [r0, #0x774]         ; 0206B940 740790e5
	mov      r4, #0                   ; 0206B944 0040a0e3
	str      r0, [sp, #4]             ; 0206B948 04008de5
	ldr      ip, [r5, #0x770]         ; 0206B94C 70c795e5
	mov      r2, r7                   ; 0206B950 0720a0e1
	mov      r3, r6                   ; 0206B954 0630a0e1
	mov      r0, r4                   ; 0206B958 0400a0e1
	mov      r1, #1                   ; 0206B95C 0110a0e3
	blx      ip                       ; 0206B960 3cff2fe1
	bl       GameGetContext           ; 0206B964 0a0d00eb
	strb     r4, [r0, #0x62a]         ; 0206B968 2a46c0e5
	add      sp, sp, #8               ; 0206B96C 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0206B970 f880bde8


Sub_0206B974::
; General logic (not yet identified)
; arm at 0x0206B974, 0xB0 bytes
; calls: GameGetContext, Sub_02068D94, Sub_0206F394
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0206B974 78402de9
	sub      sp, sp, #0xc             ; 0206B978 0cd04de2
	mov      r4, #0                   ; 0206B97C 0040a0e3
	str      r4, [sp, #8]             ; 0206B980 08408de5
	mov      r6, r4                   ; 0206B984 0460a0e1
	bl       GameGetContext           ; 0206B988 010d00eb
	ldrb     r0, [r0, #0x18]          ; 0206B98C 1800d0e5
	cmp      r0, #0                   ; 0206B990 000050e3
	beq      .loc_0206BA18            ; 0206B994 1f00000a
	bl       GameGetContext           ; 0206B998 fd0c00eb
	ldr      r0, [r0, #0x5dc]         ; 0206B99C dc0590e5
	cmp      r0, #0                   ; 0206B9A0 000050e3
	beq      .loc_0206BA18            ; 0206B9A4 1b00000a
	bl       GameGetContext           ; 0206B9A8 f90c00eb
	mov      r5, r0                   ; 0206B9AC 0050a0e1
	bl       GameGetContext           ; 0206B9B0 f70c00eb
	ldr      r1, [r5, #0x5dc]         ; 0206B9B4 dc1595e5
	ldr      r0, [r0, #0x678]         ; 0206B9B8 780690e5
	cmp      r1, r0                   ; 0206B9BC 000051e1
	beq      .loc_0206BA18            ; 0206B9C0 1400000a
	bl       GameGetContext           ; 0206B9C4 f20c00eb
	mov      r6, r0                   ; 0206B9C8 0060a0e1
	bl       GameGetContext           ; 0206B9CC f00c00eb
	mov      r5, r0                   ; 0206B9D0 0050a0e1
	bl       GameGetContext           ; 0206B9D4 ee0c00eb
	add      r2, sp, #8               ; 0206B9D8 08208de2
	mov      r1, #1                   ; 0206B9DC 0110a0e3
	str      r2, [sp]                 ; 0206B9E0 00208de5
	str      r1, [sp, #4]             ; 0206B9E4 04108de5
	add      r0, r0, #0x500           ; 0206B9E8 050c80e2
	ldrh     r3, [r0, #0x60]          ; 0206B9EC b036d0e1
	ldr      r1, [r6, #0x5dc]         ; 0206B9F0 dc1596e5
	ldr      r2, [r5, #0x558]         ; 0206B9F4 582595e5
	mov      r0, #0xc                 ; 0206B9F8 0c00a0e3
	bl       Sub_02068D94             ; 0206B9FC e4f4ffeb
	mov      r6, r0                   ; 0206BA00 0060a0e1
	bl       GameGetContext           ; 0206BA04 e20c00eb
	strb     r4, [r0, #0x18]          ; 0206BA08 1840c0e5
	bl       GameGetContext           ; 0206BA0C e00c00eb
	str      r4, [r0, #0x5dc]         ; 0206BA10 dc4580e5
	bl       Sub_0206F394             ; 0206BA14 5e0e00eb
.loc_0206BA18:
	mov      r0, r6                   ; 0206BA18 0600a0e1
	add      sp, sp, #0xc             ; 0206BA1C 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 0206BA20 7880bde8


Sub_0206BA24::
; General logic (not yet identified)
; arm at 0x0206BA24, 0x1FC bytes
; calls: Sub_0206B8C4, Sub_0206821C, GameGetContext, Sub_02061FE0, Sub_0206EDDC, GameSetScene, Format_02068604, Sub_0206CC08
; called from 7 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0206BA24 f0412de9
	sub      sp, sp, #8               ; 0206BA28 08d04de2
	movs     r4, r0                   ; 0206BA2C 0040b0e1
	mov      r5, #0                   ; 0206BA30 0050a0e3
	bne      .loc_0206BA44            ; 0206BA34 0200001a
	bl       Sub_0206B8C4             ; 0206BA38 a1ffffeb
	add      sp, sp, #8               ; 0206BA3C 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0206BA40 f081bde8
.loc_0206BA44:
	bl       Sub_0206821C             ; 0206BA44 f4f1ffeb
	bl       GameGetContext           ; 0206BA48 d10c00eb
	ldrb     r0, [r0, #0x15]          ; 0206BA4C 1500d0e5
	cmp      r0, #2                   ; 0206BA50 020050e3
	beq      .loc_0206BA68            ; 0206BA54 0300000a
	bl       GameGetContext           ; 0206BA58 cd0c00eb
	ldrb     r0, [r0, #0x15]          ; 0206BA5C 1500d0e5
	cmp      r0, #3                   ; 0206BA60 030050e3
	bne      .loc_0206BAC4            ; 0206BA64 1600001a
.loc_0206BA68:
	bl       GameGetContext           ; 0206BA68 c90c00eb
	ldr      r0, [r0, #0x680]         ; 0206BA6C 800690e5
	mov      r6, #1                   ; 0206BA70 0160a0e3
	cmp      r0, #0                   ; 0206BA74 000050e3
	movne    r6, #0                   ; 0206BA78 0060a013
	bl       GameGetContext           ; 0206BA7C c40c00eb
	mov      r5, r0                   ; 0206BA80 0050a0e1
	bl       GameGetContext           ; 0206BA84 c20c00eb
	ldr      r0, [r0, #0x680]         ; 0206BA88 800690e5
	bl       Sub_02061FE0             ; 0206BA8C 53d9ffeb
	mov      r4, r0                   ; 0206BA90 0040a0e1
	bl       GameGetContext           ; 0206BA94 be0c00eb
	str      r4, [sp]                 ; 0206BA98 00408de5
	ldr      r1, [r0, #0x774]         ; 0206BA9C 741790e5
	mov      r0, #0                   ; 0206BAA0 0000a0e3
	str      r1, [sp, #4]             ; 0206BAA4 04108de5
	ldr      r4, [r5, #0x770]         ; 0206BAA8 704795e5
	mov      r2, r6                   ; 0206BAAC 0620a0e1
	mov      r1, #1                   ; 0206BAB0 0110a0e3
	mov      r3, r0                   ; 0206BAB4 0030a0e1
	blx      r4                       ; 0206BAB8 34ff2fe1
	add      sp, sp, #8               ; 0206BABC 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0206BAC0 f081bde8
.loc_0206BAC4:
	bl       GameGetContext           ; 0206BAC4 b20c00eb
	ldrb     r0, [r0, #0x15]          ; 0206BAC8 1500d0e5
	cmp      r0, #0                   ; 0206BACC 000050e3
	bne      .loc_0206BB6C            ; 0206BAD0 2500001a
	bl       GameGetContext           ; 0206BAD4 ae0c00eb
	ldrb     r0, [r0, #0xd]           ; 0206BAD8 0d00d0e5
	cmp      r0, #0                   ; 0206BADC 000050e3
	beq      .loc_0206BB38            ; 0206BAE0 1400000a
	bl       GameGetContext           ; 0206BAE4 aa0c00eb
	ldr      r0, [r0, #0x680]         ; 0206BAE8 800690e5
	mov      r7, #1                   ; 0206BAEC 0170a0e3
	cmp      r0, #0                   ; 0206BAF0 000050e3
	movne    r7, r5                   ; 0206BAF4 0570a011
	bl       GameGetContext           ; 0206BAF8 a50c00eb
	mov      r6, r0                   ; 0206BAFC 0060a0e1
	bl       GameGetContext           ; 0206BB00 a30c00eb
	ldr      r0, [r0, #0x680]         ; 0206BB04 800690e5
	bl       Sub_02061FE0             ; 0206BB08 34d9ffeb
	mov      r5, r0                   ; 0206BB0C 0050a0e1
	bl       GameGetContext           ; 0206BB10 9f0c00eb
	str      r5, [sp]                 ; 0206BB14 00508de5
	ldr      r1, [r0, #0x774]         ; 0206BB18 741790e5
	mov      r0, #0                   ; 0206BB1C 0000a0e3
	str      r1, [sp, #4]             ; 0206BB20 04108de5
	ldr      r5, [r6, #0x770]         ; 0206BB24 705796e5
	mov      r2, r7                   ; 0206BB28 0720a0e1
	mov      r1, #1                   ; 0206BB2C 0110a0e3
	mov      r3, r0                   ; 0206BB30 0030a0e1
	blx      r5                       ; 0206BB34 35ff2fe1
.loc_0206BB38:
	cmp      r4, #1                   ; 0206BB38 010054e3
	addne    sp, sp, #8               ; 0206BB3C 08d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 0206BB40 f081bd18
	mov      r0, #0                   ; 0206BB44 0000a0e3
	bl       Sub_0206EDDC             ; 0206BB48 a30c00eb
	mov      r0, #0x16                ; 0206BB4C 1600a0e3
	bl       GameSetScene             ; 0206BB50 930c00eb
	bl       GameGetContext           ; 0206BB54 8e0c00eb
	ldr      r0, [r0, #0x678]         ; 0206BB58 780690e5
	bl       Format_02068604          ; 0206BB5C a8f2ffeb
	bl       Sub_0206CC08             ; 0206BB60 280400eb
	add      sp, sp, #8               ; 0206BB64 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0206BB68 f081bde8
.loc_0206BB6C:
	bl       GameGetContext           ; 0206BB6C 880c00eb
	ldrb     r0, [r0, #0x15]          ; 0206BB70 1500d0e5
	cmp      r0, #1                   ; 0206BB74 010050e3
	addne    sp, sp, #8               ; 0206BB78 08d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 0206BB7C f081bd18
	bl       GameGetContext           ; 0206BB80 830c00eb
	ldrb     r0, [r0, #0xd]           ; 0206BB84 0d00d0e5
	cmp      r0, #0                   ; 0206BB88 000050e3
	beq      .loc_0206BBE4            ; 0206BB8C 1400000a
	bl       GameGetContext           ; 0206BB90 7f0c00eb
	ldr      r0, [r0, #0x680]         ; 0206BB94 800690e5
	mov      r8, #1                   ; 0206BB98 0180a0e3
	cmp      r0, #0                   ; 0206BB9C 000050e3
	movne    r8, r5                   ; 0206BBA0 0580a011
	bl       GameGetContext           ; 0206BBA4 7a0c00eb
	mov      r7, r0                   ; 0206BBA8 0070a0e1
	bl       GameGetContext           ; 0206BBAC 780c00eb
	ldr      r0, [r0, #0x680]         ; 0206BBB0 800690e5
	bl       Sub_02061FE0             ; 0206BBB4 09d9ffeb
	mov      r6, r0                   ; 0206BBB8 0060a0e1
	bl       GameGetContext           ; 0206BBBC 740c00eb
	str      r6, [sp]                 ; 0206BBC0 00608de5
	ldr      r1, [r0, #0x774]         ; 0206BBC4 741790e5
	mov      r0, #0                   ; 0206BBC8 0000a0e3
	str      r1, [sp, #4]             ; 0206BBCC 04108de5
	ldr      ip, [r7, #0x770]         ; 0206BBD0 70c797e5
	mov      r2, r8                   ; 0206BBD4 0820a0e1
	mov      r1, #1                   ; 0206BBD8 0110a0e3
	mov      r3, r0                   ; 0206BBDC 0030a0e1
	blx      ip                       ; 0206BBE0 3cff2fe1
.loc_0206BBE4:
	cmp      r4, #1                   ; 0206BBE4 010054e3
	addne    sp, sp, #8               ; 0206BBE8 08d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 0206BBEC f081bd18
	mov      r0, r5                   ; 0206BBF0 0500a0e1
	bl       Sub_0206EDDC             ; 0206BBF4 780c00eb
	bl       GameGetContext           ; 0206BBF8 650c00eb
	str      r5, [r0, #0x798]         ; 0206BBFC 985780e5
	mov      r0, #0x16                ; 0206BC00 1600a0e3
	bl       GameSetScene             ; 0206BC04 660c00eb
	bl       GameGetContext           ; 0206BC08 610c00eb
	ldr      r0, [r0, #0x678]         ; 0206BC0C 780690e5
	bl       Format_02068604          ; 0206BC10 7bf2ffeb
	bl       Sub_0206CC08             ; 0206BC14 fb0300eb
	add      sp, sp, #8               ; 0206BC18 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0206BC1C f081bde8


Sub_0206BC20::
; General logic (not yet identified)
; arm at 0x0206BC20, 0x34 bytes
; calls: GameGetContext, Sub_0206BCE8, Sub_0206BA24
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0206BC20 08402de9
	bl       GameGetContext           ; 0206BC24 5a0c00eb
	ldrb     r0, [r0, #0x15]          ; 0206BC28 1500d0e5
	cmp      r0, #2                   ; 0206BC2C 020050e3
	popeq    {r3, pc}                 ; 0206BC30 0880bd08
	bl       GameGetContext           ; 0206BC34 560c00eb
	ldrb     r0, [r0, #0x15]          ; 0206BC38 1500d0e5
	cmp      r0, #3                   ; 0206BC3C 030050e3
	popeq    {r3, pc}                 ; 0206BC40 0880bd08
	bl       Sub_0206BCE8             ; 0206BC44 270000eb
	mov      r0, #1                   ; 0206BC48 0100a0e3
	bl       Sub_0206BA24             ; 0206BC4C 74ffffeb
	pop      {r3, pc}                 ; 0206BC50 0880bde8


Sub_0206BC54::
; General logic (not yet identified)
; arm at 0x0206BC54, 0x30 bytes
; calls: GameGetContext, Sub_0206BA24
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0206BC54 10402de9
	bl       GameGetContext           ; 0206BC58 4d0c00eb
	mov      r4, #0                   ; 0206BC5C 0040a0e3
	strb     r4, [r0, #0x18]          ; 0206BC60 1840c0e5
	bl       GameGetContext           ; 0206BC64 4a0c00eb
	str      r4, [r0, #0x5dc]         ; 0206BC68 dc4580e5
	bl       GameGetContext           ; 0206BC6C 480c00eb
	strb     r4, [r0, #0x629]         ; 0206BC70 2946c0e5
	mov      r0, #1                   ; 0206BC74 0100a0e3
	bl       Sub_0206BA24             ; 0206BC78 69ffffeb
	mov      r0, r4                   ; 0206BC7C 0400a0e1
	pop      {r4, pc}                 ; 0206BC80 1080bde8


Sub_0206BC84::
; General logic (not yet identified)
; arm at 0x0206BC84, 0x64 bytes
; calls: GameGetContext, Sub_020649DC, Thunk_0204717C, Sub_0206F0AC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0206BC84 f8402de9
	mov      r7, r0                   ; 0206BC88 0070a0e1
	bl       GameGetContext           ; 0206BC8C 400c00eb
	mov      r5, #0                   ; 0206BC90 0050a0e3
	str      r7, [r0, #0x680]         ; 0206BC94 807680e5
	mov      r0, r7                   ; 0206BC98 0700a0e1
	mov      r1, r5                   ; 0206BC9C 0510a0e1
	bl       Sub_020649DC             ; 0206BCA0 4de3ffeb
	movs     r4, r0                   ; 0206BCA4 0040b0e1
	beq      .loc_0206BCD4            ; 0206BCA8 0900000a
	bl       GameGetContext           ; 0206BCAC 380c00eb
	mov      r6, #1                   ; 0206BCB0 0160a0e3
	strb     r6, [r0, #0x629]         ; 0206BCB4 2966c0e5
	ldr      r0, [r4]                 ; 0206BCB8 000094e5
	bl       Thunk_0204717C           ; 0206BCBC 2e6dffeb
	bl       GameGetContext           ; 0206BCC0 330c00eb
	strb     r5, [r0, #0x629]         ; 0206BCC4 2956c0e5
	mov      r0, r7                   ; 0206BCC8 0700a0e1
	bl       Sub_0206F0AC             ; 0206BCCC f60c00eb
	b        .loc_0206BCE0            ; 0206BCD0 020000ea
.loc_0206BCD4:
	mov      r0, r7                   ; 0206BCD4 0700a0e1
	bl       Sub_0206F0AC             ; 0206BCD8 f30c00eb
	mov      r6, r5                   ; 0206BCDC 0560a0e1
.loc_0206BCE0:
	mov      r0, r6                   ; 0206BCE0 0600a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0206BCE4 f880bde8


Sub_0206BCE8::
; General logic (not yet identified)
; arm at 0x0206BCE8, 0x30 bytes
; calls: GameGetContext, Sub_0204719C
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 0206BCE8 08402de9
	bl       GameGetContext           ; 0206BCEC 280c00eb
	mov      r1, #1                   ; 0206BCF0 0110a0e3
	strb     r1, [r0, #0x629]         ; 0206BCF4 2916c0e5
	bl       GameGetContext           ; 0206BCF8 250c00eb
	ldr      r0, [r0, #4]             ; 0206BCFC 040090e5
	ldr      r0, [r0]                 ; 0206BD00 000090e5
	bl       Sub_0204719C             ; 0206BD04 246dffeb
	bl       GameGetContext           ; 0206BD08 210c00eb
	mov      r1, #0                   ; 0206BD0C 0010a0e3
	strb     r1, [r0, #0x629]         ; 0206BD10 2916c0e5
	pop      {r3, pc}                 ; 0206BD14 0880bde8


Sub_0206BD18::
; Contains a loop
; arm at 0x0206BD18, 0x1B8 bytes
; calls: GameGetContextField50, Sub_0206F1D4, Sub_0206F3AC, GameGetContext, Sub_0206F204, Sub_02068D94, Sub_0206A80C, Sub_02064CA4 ...
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0206BD18 f04f2de9
	sub      sp, sp, #0x10c           ; 0206BD1C 43df4de2
	mov      r6, #0                   ; 0206BD20 0060a0e3
	mov      sb, #1                   ; 0206BD24 0190a0e3
	mov      sl, r0                   ; 0206BD28 00a0a0e1
	mov      r7, r6                   ; 0206BD2C 0670a0e1
	str      r6, [sp, #8]             ; 0206BD30 08608de5
	mov      r8, sb                   ; 0206BD34 0980a0e1
	bl       GameGetContextField50    ; 0206BD38 550c00eb
	cmp      r0, #1                   ; 0206BD3C 010050e3
	ble      .loc_0206BD8C            ; 0206BD40 110000da
	mov      r5, sb                   ; 0206BD44 0950a0e1
	add      fp, sp, #0x8c            ; 0206BD48 8cb08de2
	add      r4, sp, #0xc             ; 0206BD4C 0c408de2
.loc_0206BD50:
	mov      r0, r8                   ; 0206BD50 0800a0e1
	bl       Sub_0206F1D4             ; 0206BD54 1e0d00eb
	cmp      r0, #0                   ; 0206BD58 000050e3
	beq      .loc_0206BD7C            ; 0206BD5C 0600000a
	ldrb     r1, [r0, #0x16]          ; 0206BD60 1610d0e5
	ldr      r0, [r0]                 ; 0206BD64 000090e5
	tst      sl, r5, lsl r1           ; 0206BD68 15011ae1
	strne    r0, [r4, r7, lsl #2]     ; 0206BD6C 07018417
	streq    r0, [fp, r6, lsl #2]     ; 0206BD70 06018b07
	addne    r7, r7, #1               ; 0206BD74 01708712
	addeq    r6, r6, #1               ; 0206BD78 01608602
.loc_0206BD7C:
	add      r8, r8, #1               ; 0206BD7C 018088e2
	bl       GameGetContextField50    ; 0206BD80 430c00eb
	cmp      r8, r0                   ; 0206BD84 000058e1
	blt      .loc_0206BD50            ; 0206BD88 f0ffffba
.loc_0206BD8C:
	bl       Sub_0206F3AC             ; 0206BD8C 860d00eb
	cmp      r0, #0                   ; 0206BD90 000050e3
	beq      .loc_0206BDCC            ; 0206BD94 0c00000a
	bl       GameGetContext           ; 0206BD98 fd0b00eb
	add      r0, r0, #0x154           ; 0206BD9C 550f80e2
	ldrb     r1, [r0, #0x416]         ; 0206BDA0 1614d0e5
	mov      r2, #1                   ; 0206BDA4 0120a0e3
	tst      sl, r2, lsl r1           ; 0206BDA8 12011ae1
	ldr      r1, [r0, #0x400]         ; 0206BDAC 001490e5
	addne    r0, sp, #0xc             ; 0206BDB0 0c008d12
	strne    r1, [r0, r7, lsl #2]     ; 0206BDB4 07118017
	addeq    r0, sp, #0x8c            ; 0206BDB8 8c008d02
	streq    r1, [r0, r6, lsl #2]     ; 0206BDBC 06118007
	addne    r7, r7, #1               ; 0206BDC0 01708712
	streq    r2, [sp, #8]             ; 0206BDC4 08208d05
	addeq    r6, r6, #1               ; 0206BDC8 01608602
.loc_0206BDCC:
	cmp      r7, #0                   ; 0206BDCC 000057e3
	mov      sl, #0                   ; 0206BDD0 00a0a0e3
	ble      .loc_0206BE5C            ; 0206BDD4 200000da
	add      fp, sp, #0x8c            ; 0206BDD8 8cb08de2
	add      r4, sp, #0xc             ; 0206BDDC 0c408de2
.loc_0206BDE0:
	ldr      r8, [r4, sl, lsl #2]     ; 0206BDE0 0a8194e7
	mov      r0, r8                   ; 0206BDE4 0800a0e1
	bl       Sub_0206F204             ; 0206BDE8 050d00eb
	mov      r5, r0                   ; 0206BDEC 0050a0e1
	bl       Sub_0206F3AC             ; 0206BDF0 6d0d00eb
	cmp      r0, #0                   ; 0206BDF4 000050e3
	beq      .loc_0206BE20            ; 0206BDF8 0800000a
	cmp      r5, #0                   ; 0206BDFC 000055e3
	bne      .loc_0206BE20            ; 0206BE00 0600001a
	bl       GameGetContext           ; 0206BE04 e20b00eb
	ldr      r0, [r0, #0x554]         ; 0206BE08 540590e5
	cmp      r8, r0                   ; 0206BE0C 000058e1
	bne      .loc_0206BE20            ; 0206BE10 0200001a
	bl       GameGetContext           ; 0206BE14 de0b00eb
	add      r0, r0, #0x154           ; 0206BE18 550f80e2
	add      r5, r0, #0x400           ; 0206BE1C 015b80e2
.loc_0206BE20:
	cmp      r5, #0                   ; 0206BE20 000055e3
	beq      .loc_0206BE50            ; 0206BE24 0900000a
	str      fp, [sp]                 ; 0206BE28 00b08de5
	str      r6, [sp, #4]             ; 0206BE2C 04608de5
	ldrh     r3, [r5, #0xc]           ; 0206BE30 bc30d5e1
	ldr      r2, [r5, #4]             ; 0206BE34 042095e5
	mov      r0, #0x10                ; 0206BE38 1000a0e3
	mov      r1, r8                   ; 0206BE3C 0810a0e1
	bl       Sub_02068D94             ; 0206BE40 d3f3ffeb
	bl       Sub_0206A80C             ; 0206BE44 70faffeb
	cmp      r0, #0                   ; 0206BE48 000050e3
	movne    sb, #0                   ; 0206BE4C 0090a013
.loc_0206BE50:
	add      sl, sl, #1               ; 0206BE50 01a08ae2
	cmp      sl, r7                   ; 0206BE54 07005ae1
	blt      .loc_0206BDE0            ; 0206BE58 e0ffffba
.loc_0206BE5C:
	mov      r4, #0                   ; 0206BE5C 0040a0e3
	bl       GameGetContext           ; 0206BE60 cb0b00eb
	mov      r1, #1                   ; 0206BE64 0110a0e3
	strb     r1, [r0, #0x629]         ; 0206BE68 2916c0e5
	ldr      r0, [sp, #8]             ; 0206BE6C 08009de5
	cmp      r0, #0                   ; 0206BE70 000050e3
	beq      .loc_0206BE88            ; 0206BE74 0300000a
	bl       GameGetContext           ; 0206BE78 c50b00eb
	ldrb     r0, [r0, #0x56a]         ; 0206BE7C 6a05d0e5
	bl       Sub_02064CA4             ; 0206BE80 87e3ffeb
	bl       Sub_0206F394             ; 0206BE84 420d00eb
.loc_0206BE88:
	cmp      r6, #0                   ; 0206BE88 000056e3
	mov      r7, #0                   ; 0206BE8C 0070a0e3
	ble      .loc_0206BEBC            ; 0206BE90 090000da
	add      r5, sp, #0x8c            ; 0206BE94 8c508de2
.loc_0206BE98:
	ldr      r0, [r5, r7, lsl #2]     ; 0206BE98 070195e7
	mov      r1, r4                   ; 0206BE9C 0410a0e1
	bl       Sub_0206CAF0             ; 0206BEA0 120300eb
	cmp      r0, #0xff                ; 0206BEA4 ff0050e3
	beq      .loc_0206BEB0            ; 0206BEA8 0000000a
	bl       Sub_02064CA4             ; 0206BEAC 7ce3ffeb
.loc_0206BEB0:
	add      r7, r7, #1               ; 0206BEB0 017087e2
	cmp      r7, r6                   ; 0206BEB4 060057e1
	blt      .loc_0206BE98            ; 0206BEB8 f6ffffba
.loc_0206BEBC:
	bl       GameGetContext           ; 0206BEBC b40b00eb
	strb     r4, [r0, #0x629]         ; 0206BEC0 2946c0e5
	mov      r0, sb                   ; 0206BEC4 0900a0e1
	add      sp, sp, #0x10c           ; 0206BEC8 43df8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206BECC f08fbde8


Sub_0206BED0::
; Uses multiply instructions
; Contains a loop
; arm at 0x0206BED0, 0x294 bytes
; calls: Sub_0206F3AC, GameGetContext, Thunk_020612F4, Sub_0206F7B4, GameGetContextField50, Sub_0206F1D4, Sub_0206FCD4, Sub_02061338 ...
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0206BED0 f84f2de9
	sub      sp, sp, #8               ; 0206BED4 08d04de2
	mov      sb, r1                   ; 0206BED8 0190a0e1
	mov      sl, r0                   ; 0206BEDC 00a0a0e1
	cmp      sb, #2                   ; 0206BEE0 020059e3
	mov      r4, #0                   ; 0206BEE4 0040a0e3
	mov      fp, #4                   ; 0206BEE8 04b0a0e3
	add      r6, sp, #0               ; 0206BEEC 00608de2
	beq      .loc_0206BF08            ; 0206BEF0 0400000a
	cmp      sb, #3                   ; 0206BEF4 030059e3
	beq      .loc_0206BFA8            ; 0206BEF8 2a00000a
	cmp      sb, #4                   ; 0206BEFC 040059e3
	beq      .loc_0206BFD0            ; 0206BF00 3200000a
	b        .loc_0206C114            ; 0206BF04 820000ea
.loc_0206BF08:
	bl       Sub_0206F3AC             ; 0206BF08 270d00eb
	cmp      r0, #0                   ; 0206BF0C 000050e3
	beq      .loc_0206BF2C            ; 0206BF10 0500000a
	bl       GameGetContext           ; 0206BF14 9e0b00eb
	ldrb     r0, [r0, #0x56a]         ; 0206BF18 6a05d0e5
	cmp      sl, r0                   ; 0206BF1C 00005ae1
	moveq    r0, #1                   ; 0206BF20 0100a003
	streq    r0, [r6]                 ; 0206BF24 00008605
	beq      .loc_0206C114            ; 0206BF28 7900000a
.loc_0206BF2C:
	mov      fp, #0x1c                ; 0206BF2C 1cb0a0e3
	mov      r1, fp                   ; 0206BF30 0b10a0e1
	mov      r0, #4                   ; 0206BF34 0400a0e3
	bl       Thunk_020612F4           ; 0206BF38 edd4ffeb
	movs     r6, r0                   ; 0206BF3C 0060b0e1
	addeq    sp, sp, #8               ; 0206BF40 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206BF44 f88fbd08
	str      r4, [r6]                 ; 0206BF48 004086e5
	bl       GameGetContext           ; 0206BF4C 900b00eb
	add      r1, r0, #0x154           ; 0206BF50 551f80e2
	add      r1, r1, #0x400           ; 0206BF54 011b81e2
	ldrb     r5, [r1, #0x17]          ; 0206BF58 1750d1e5
	sub      r2, r4, #0x10000         ; 0206BF5C 012844e2
	ldrb     r3, [r1, #0x16]          ; 0206BF60 1630d1e5
	and      r5, r2, r5, lsl #16      ; 0206BF64 055802e0
	orr      r3, r5, r3               ; 0206BF68 033085e1
	str      r3, [r6, #4]             ; 0206BF6C 043086e5
	ldr      r0, [r0, #0x554]         ; 0206BF70 540590e5
	str      r0, [r6, #8]             ; 0206BF74 080086e5
	ldr      r0, [r1, #4]             ; 0206BF78 040091e5
	str      r0, [r6, #0xc]           ; 0206BF7C 0c0086e5
	ldr      r0, [r1, #8]             ; 0206BF80 080091e5
	str      r0, [r6, #0x10]          ; 0206BF84 100086e5
	ldrh     r3, [r1, #0xc]           ; 0206BF88 bc30d1e1
	ldrh     r0, [r1, #0xe]           ; 0206BF8C be00d1e1
	and      r2, r2, r3, lsl #16      ; 0206BF90 032802e0
	orr      r0, r2, r0               ; 0206BF94 000082e1
	str      r0, [r6, #0x14]          ; 0206BF98 140086e5
	ldr      r0, [r1, #0x24]          ; 0206BF9C 240091e5
	str      r0, [r6, #0x18]          ; 0206BFA0 180086e5
	b        .loc_0206C114            ; 0206BFA4 5a0000ea
.loc_0206BFA8:
	bl       GameGetContext           ; 0206BFA8 790b00eb
	add      r0, r0, #0x600           ; 0206BFAC 060c80e2
	ldrh     r0, [r0, #0x30]          ; 0206BFB0 b003d0e1
	strb     r0, [r6]                 ; 0206BFB4 0000c6e5
	bl       GameGetContext           ; 0206BFB8 750b00eb
	add      r0, r0, #0x600           ; 0206BFBC 060c80e2
	ldrh     r0, [r0, #0x30]          ; 0206BFC0 b003d0e1
	asr      r0, r0, #8               ; 0206BFC4 4004a0e1
	strb     r0, [r6, #1]             ; 0206BFC8 0100c6e5
	b        .loc_0206C114            ; 0206BFCC 500000ea
.loc_0206BFD0:
	bl       Sub_0206F3AC             ; 0206BFD0 f50c00eb
	cmp      r0, #0                   ; 0206BFD4 000050e3
	beq      .loc_0206C0F4            ; 0206BFD8 4500000a
	bl       GameGetContext           ; 0206BFDC 6c0b00eb
	ldrb     r0, [r0, #0x56a]         ; 0206BFE0 6a05d0e5
	cmp      sl, r0                   ; 0206BFE4 00005ae1
	bne      .loc_0206C0F4            ; 0206BFE8 4100001a
	bl       Sub_0206F7B4             ; 0206BFEC f00d00eb
	cmp      r0, #0                   ; 0206BFF0 000050e3
	movne    r8, r4                   ; 0206BFF4 0480a011
	bne      .loc_0206C004            ; 0206BFF8 0100001a
	bl       GameGetContextField50    ; 0206BFFC a40b00eb
	sub      r8, r0, #1               ; 0206C000 018040e2
.loc_0206C004:
	cmp      r8, #0                   ; 0206C004 000058e3
	bne      .loc_0206C02C            ; 0206C008 0700001a
	strb     r4, [r6]                 ; 0206C00C 0040c6e5
	strb     r4, [r6, #1]             ; 0206C010 0140c6e5
	strb     r4, [r6, #2]             ; 0206C014 0240c6e5
	strb     r4, [r6, #3]             ; 0206C018 0340c6e5
	bl       GameGetContext           ; 0206C01C 5c0b00eb
	ldr      r0, [r0, #0x7c8]         ; 0206C020 c80790e5
	mov      fp, #8                   ; 0206C024 08b0a0e3
	b        .loc_0206C110            ; 0206C028 380000ea
.loc_0206C02C:
	mov      r0, #0x18                ; 0206C02C 1800a0e3
	mul      r0, r8, r0               ; 0206C030 980000e0
	add      fp, r0, #8               ; 0206C034 08b080e2
	mov      r1, fp                   ; 0206C038 0b10a0e1
	mov      r0, #4                   ; 0206C03C 0400a0e3
	bl       Thunk_020612F4           ; 0206C040 abd4ffeb
	movs     r6, r0                   ; 0206C044 0060b0e1
	addeq    sp, sp, #8               ; 0206C048 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206C04C f88fbd08
	str      r8, [r6]                 ; 0206C050 008086e5
	cmp      r8, #0                   ; 0206C054 000058e3
	mov      r7, #1                   ; 0206C058 0170a0e3
	mov      r5, #0                   ; 0206C05C 0050a0e3
	ble      .loc_0206C0E4            ; 0206C060 1f0000da
	mov      r4, #0x10000             ; 0206C064 0148a0e3
	rsb      r4, r4, #0               ; 0206C068 004064e2
.loc_0206C06C:
	add      r0, r5, #1               ; 0206C06C 010085e2
	bl       Sub_0206F1D4             ; 0206C070 570c00eb
	ldrb     r3, [r0, #0x17]          ; 0206C074 1730d0e5
	ldrb     r2, [r0, #0x16]          ; 0206C078 1620d0e5
	add      r1, r5, #1               ; 0206C07C 011085e2
	and      r3, r4, r3, lsl #16      ; 0206C080 033804e0
	orr      r2, r3, r2               ; 0206C084 022083e1
	str      r2, [r6, r7, lsl #2]     ; 0206C088 072186e7
	ldr      r3, [r0]                 ; 0206C08C 003090e5
	add      r2, r7, #1               ; 0206C090 012087e2
	str      r3, [r6, r2, lsl #2]     ; 0206C094 023186e7
	ldr      r3, [r0, #4]             ; 0206C098 043090e5
	add      r2, r7, #2               ; 0206C09C 022087e2
	str      r3, [r6, r2, lsl #2]     ; 0206C0A0 023186e7
	ldr      r3, [r0, #8]             ; 0206C0A4 083090e5
	add      r2, r7, #3               ; 0206C0A8 032087e2
	str      r3, [r6, r2, lsl #2]     ; 0206C0AC 023186e7
	ldrh     r5, [r0, #0xc]           ; 0206C0B0 bc50d0e1
	ldrh     r3, [r0, #0xe]           ; 0206C0B4 be30d0e1
	add      r2, r7, #4               ; 0206C0B8 042087e2
	and      r5, r4, r5, lsl #16      ; 0206C0BC 055804e0
	orr      r3, r5, r3               ; 0206C0C0 033085e1
	str      r3, [r6, r2, lsl #2]     ; 0206C0C4 023186e7
	add      r2, r7, #5               ; 0206C0C8 052087e2
	ldr      r0, [r0, #0x24]          ; 0206C0CC 240090e5
	and      r5, r1, #0xff            ; 0206C0D0 ff5001e2
	str      r0, [r6, r2, lsl #2]     ; 0206C0D4 020186e7
	cmp      r5, r8                   ; 0206C0D8 080055e1
	add      r7, r7, #6               ; 0206C0DC 067087e2
	blt      .loc_0206C06C            ; 0206C0E0 e1ffffba
.loc_0206C0E4:
	bl       GameGetContext           ; 0206C0E4 2a0b00eb
	ldr      r0, [r0, #0x7c8]         ; 0206C0E8 c80790e5
	str      r0, [r6, r7, lsl #2]     ; 0206C0EC 070186e7
	b        .loc_0206C114            ; 0206C0F0 070000ea
.loc_0206C0F4:
	strb     r4, [r6]                 ; 0206C0F4 0040c6e5
	strb     r4, [r6, #1]             ; 0206C0F8 0140c6e5
	strb     r4, [r6, #2]             ; 0206C0FC 0240c6e5
	strb     r4, [r6, #3]             ; 0206C100 0340c6e5
	mov      fp, #8                   ; 0206C104 08b0a0e3
	bl       GameGetContext           ; 0206C108 210b00eb
	ldr      r0, [r0, #0x7c8]         ; 0206C10C c80790e5
.loc_0206C110:
	str      r0, [r6, #4]             ; 0206C110 040086e5
.loc_0206C114:
	mov      r0, sb                   ; 0206C114 0900a0e1
	mov      r1, sl                   ; 0206C118 0a10a0e1
	mov      r2, r6                   ; 0206C11C 0620a0e1
	mov      r3, fp                   ; 0206C120 0b30a0e1
	bl       Sub_0206FCD4             ; 0206C124 ea0e00eb
	add      r0, sp, #0               ; 0206C128 00008de2
	cmp      r6, r0                   ; 0206C12C 000056e1
	beq      .loc_0206C144            ; 0206C130 0300000a
	mov      r1, r6                   ; 0206C134 0610a0e1
	mov      r0, #4                   ; 0206C138 0400a0e3
	mov      r2, #0                   ; 0206C13C 0020a0e3
	bl       Sub_02061338             ; 0206C140 7cd4ffeb
.loc_0206C144:
	bl       OsGetTick                ; 0206C144 3c6afeeb
	mov      r4, r0                   ; 0206C148 0040a0e1
	mov      r5, r1                   ; 0206C14C 0150a0e1
	bl       GameGetContext           ; 0206C150 0f0b00eb
	str      r4, [r0, #0x658]         ; 0206C154 584680e5
	str      r5, [r0, #0x65c]         ; 0206C158 5c5680e5
	add      sp, sp, #8               ; 0206C15C 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206C160 f88fbde8


Sub_0206C164::
; Contains a loop
; arm at 0x0206C164, 0x234 bytes
; calls: GameGetContext, OsGetTick, Thunk_02023F00, GameGetContextField50, Sub_0206F1B0, Sub_0206AF8C, Sub_0206C398, Sub_0206F1D4 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0206C164 f8402de9
	mov      r4, #1                   ; 0206C168 0140a0e3
	bl       GameGetContext           ; 0206C16C 080b00eb
	ldr      r0, [r0, #0x61c]         ; 0206C170 1c0690e5
	cmp      r0, #8                   ; 0206C174 080050e3
	beq      .loc_0206C1AC            ; 0206C178 0b00000a
	bl       GameGetContext           ; 0206C17C 040b00eb
	ldr      r0, [r0, #0x61c]         ; 0206C180 1c0690e5
	cmp      r0, #0x13                ; 0206C184 130050e3
	beq      .loc_0206C1AC            ; 0206C188 0700000a
	bl       GameGetContext           ; 0206C18C 000b00eb
	ldr      r0, [r0, #0x61c]         ; 0206C190 1c0690e5
	cmp      r0, #0x17                ; 0206C194 170050e3
	beq      .loc_0206C1AC            ; 0206C198 0300000a
	bl       GameGetContext           ; 0206C19C fc0a00eb
	ldr      r0, [r0, #0x61c]         ; 0206C1A0 1c0690e5
	cmp      r0, #0x14                ; 0206C1A4 140050e3
	bne      .loc_0206C1F4            ; 0206C1A8 1100001a
.loc_0206C1AC:
	bl       OsGetTick                ; 0206C1AC 226afeeb
	mov      r5, r0                   ; 0206C1B0 0050a0e1
	mov      r7, r1                   ; 0206C1B4 0170a0e1
	bl       GameGetContext           ; 0206C1B8 f50a00eb
	ldr      r2, [r0, #0x658]         ; 0206C1BC 582690e5
	mov      r6, #0                   ; 0206C1C0 0060a0e3
	subs     r5, r5, r2               ; 0206C1C4 025055e0
	ldr      r0, [r0, #0x65c]         ; 0206C1C8 5c0690e5
	ldr      r2, [pc, #0x1b8]         ; 0206C1CC b8219fe5
	sbc      r0, r7, r0               ; 0206C1D0 0000c7e0
	lsl      r1, r0, #6               ; 0206C1D4 0013a0e1
	mov      r3, r6                   ; 0206C1D8 0630a0e1
	orr      r1, r1, r5, lsr #26      ; 0206C1DC 251d81e1
	lsl      r0, r5, #6               ; 0206C1E0 0503a0e1
	bl       Thunk_02023F00           ; 0206C1E4 45dffeeb
	mov      r5, r0                   ; 0206C1E8 0050a0e1
	mov      r7, r1                   ; 0206C1EC 0170a0e1
	b        .loc_0206C1FC            ; 0206C1F0 010000ea
.loc_0206C1F4:
	mov      r0, r4                   ; 0206C1F4 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0206C1F8 f880bde8
.loc_0206C1FC:
	bl       GameGetContext           ; 0206C1FC e40a00eb
	ldr      r0, [r0, #0x61c]         ; 0206C200 1c0690e5
	cmp      r0, #8                   ; 0206C204 080050e3
	bgt      .loc_0206C214            ; 0206C208 010000ca
	beq      .loc_0206C23C            ; 0206C20C 0a00000a
	b        .loc_0206C384            ; 0206C210 5b0000ea
.loc_0206C214:
	cmp      r0, #0x17                ; 0206C214 170050e3
	bgt      .loc_0206C384            ; 0206C218 590000ca
	cmp      r0, #0x13                ; 0206C21C 130050e3
	blt      .loc_0206C384            ; 0206C220 570000ba
	beq      .loc_0206C27C            ; 0206C224 1400000a
	cmp      r0, #0x14                ; 0206C228 140050e3
	beq      .loc_0206C364            ; 0206C22C 4c00000a
	cmp      r0, #0x17                ; 0206C230 170050e3
	beq      .loc_0206C34C            ; 0206C234 4400000a
	b        .loc_0206C384            ; 0206C238 510000ea
.loc_0206C23C:
	bl       GameGetContext           ; 0206C23C d40a00eb
	ldr      r1, [r0, #0x674]         ; 0206C240 741690e5
	ldr      r0, [r0, #0x670]         ; 0206C244 700690e5
	cmp      r7, r1                   ; 0206C248 010057e1
	cmpeq    r5, r0                   ; 0206C24C 00005501
	bls      .loc_0206C384            ; 0206C250 4b00009a
	bl       GameGetContextField50    ; 0206C254 0e0b00eb
	bl       GameGetContext           ; 0206C258 cd0a00eb
	str      r6, [r0, #0x57c]         ; 0206C25C 7c6580e5
	bl       Sub_0206F1B0             ; 0206C260 d20b00eb
	ldr      r0, [r0]                 ; 0206C264 000090e5
	bl       Sub_0206AF8C             ; 0206C268 47fbffeb
	cmp      r0, #0                   ; 0206C26C 000050e3
	bne      .loc_0206C384            ; 0206C270 4300001a
	mov      r0, r6                   ; 0206C274 0600a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0206C278 f880bde8
.loc_0206C27C:
	ldr      r0, [pc, #0x10c]         ; 0206C27C 0c019fe5
	cmp      r7, r6                   ; 0206C280 060057e1
	cmpeq    r5, r0                   ; 0206C284 00005501
	bls      .loc_0206C384            ; 0206C288 3d00009a
	bl       GameGetContext           ; 0206C28C c00a00eb
	ldrb     r1, [r0, #0x62c]         ; 0206C290 2c16d0e5
	add      r1, r1, #1               ; 0206C294 011081e2
	strb     r1, [r0, #0x62c]         ; 0206C298 2c16c0e5
	bl       GameGetContext           ; 0206C29C bc0a00eb
	ldrb     r0, [r0, #0x62c]         ; 0206C2A0 2c06d0e5
	cmp      r0, #5                   ; 0206C2A4 050050e3
	bls      .loc_0206C2D4            ; 0206C2A8 0900009a
	bl       GameGetContext           ; 0206C2AC b80a00eb
	strb     r6, [r0, #0x62c]         ; 0206C2B0 2c66c0e5
	bl       OsGetTick                ; 0206C2B4 e069feeb
	mov      r4, r0                   ; 0206C2B8 0040a0e1
	mov      r5, r1                   ; 0206C2BC 0150a0e1
	bl       GameGetContext           ; 0206C2C0 b30a00eb
	str      r4, [r0, #0x658]         ; 0206C2C4 584680e5
	str      r5, [r0, #0x65c]         ; 0206C2C8 5c5680e5
	bl       Sub_0206C398             ; 0206C2CC 310000eb
	b        .loc_0206C384            ; 0206C2D0 2b0000ea
.loc_0206C2D4:
	mov      r6, #1                   ; 0206C2D4 0160a0e3
	bl       GameGetContextField50    ; 0206C2D8 ed0a00eb
	cmp      r0, #1                   ; 0206C2DC 010050e3
	ble      .loc_0206C320            ; 0206C2E0 0e0000da
	mov      r5, #2                   ; 0206C2E4 0250a0e3
.loc_0206C2E8:
	mov      r0, r6                   ; 0206C2E8 0600a0e1
	bl       Sub_0206F1D4             ; 0206C2EC b80b00eb
	ldrb     r7, [r0, #0x16]          ; 0206C2F0 1670d0e5
	bl       GameGetContext           ; 0206C2F4 a60a00eb
	ldr      r0, [r0, #0x650]         ; 0206C2F8 500690e5
	tst      r0, r4, lsl r7           ; 0206C2FC 140710e1
	bne      .loc_0206C310            ; 0206C300 0200001a
	mov      r0, r7                   ; 0206C304 0700a0e1
	mov      r1, r5                   ; 0206C308 0510a0e1
	bl       Sub_0206BED0             ; 0206C30C effeffeb
.loc_0206C310:
	add      r6, r6, #1               ; 0206C310 016086e2
	bl       GameGetContextField50    ; 0206C314 de0a00eb
	cmp      r6, r0                   ; 0206C318 000056e1
	blt      .loc_0206C2E8            ; 0206C31C f1ffffba
.loc_0206C320:
	bl       GameGetContext           ; 0206C320 9b0a00eb
	add      r0, r0, #0x154           ; 0206C324 550f80e2
	ldrb     r5, [r0, #0x416]         ; 0206C328 1654d0e5
	bl       GameGetContext           ; 0206C32C 980a00eb
	ldr      r0, [r0, #0x650]         ; 0206C330 500690e5
	tst      r0, r4, lsl r5           ; 0206C334 140510e1
	bne      .loc_0206C384            ; 0206C338 1100001a
	mov      r0, r5                   ; 0206C33C 0500a0e1
	mov      r1, #2                   ; 0206C340 0210a0e3
	bl       Sub_0206BED0             ; 0206C344 e1feffeb
	b        .loc_0206C384            ; 0206C348 0d0000ea
.loc_0206C34C:
	ldr      r0, [pc, #0x40]          ; 0206C34C 40009fe5
	cmp      r7, r6                   ; 0206C350 060057e1
	cmpeq    r5, r0                   ; 0206C354 00005501
	bls      .loc_0206C384            ; 0206C358 0900009a
	bl       Sub_0206C410             ; 0206C35C 2b0000eb
	b        .loc_0206C384            ; 0206C360 070000ea
.loc_0206C364:
	bl       GameGetContext           ; 0206C364 8a0a00eb
	add      r0, r0, #0x600           ; 0206C368 060c80e2
	ldrh     r0, [r0, #0x30]          ; 0206C36C b003d0e1
	cmp      r7, r0, asr #31          ; 0206C370 c00f57e1
	cmpeq    r5, r0                   ; 0206C374 00005501
	bls      .loc_0206C384            ; 0206C378 0100009a
	mov      r0, #3                   ; 0206C37C 0300a0e3
	bl       Sub_0206B0BC             ; 0206C380 4dfbffeb
.loc_0206C384:
	mov      r0, #1                   ; 0206C384 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0206C388 f880bde8
	.word    0x000082EA          ; 0206C38C
	.word    0x00001770          ; 0206C390
	.word    0x00000BB8          ; 0206C394


Sub_0206C398::
; General logic (not yet identified)
; arm at 0x0206C398, 0x78 bytes
; calls: GameGetContext, Sub_0206BD18, GameGetContextField50, Sub_0206F3AC, OsGetTick, GameSetScene, Sub_0206AF40
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0206C398 38402de9
	bl       GameGetContext           ; 0206C39C 7c0a00eb
	ldr      r0, [r0, #0x650]         ; 0206C3A0 500690e5
	bl       Sub_0206BD18             ; 0206C3A4 5bfeffeb
	cmp      r0, #0                   ; 0206C3A8 000050e3
	moveq    r0, #0                   ; 0206C3AC 0000a003
	popeq    {r3, r4, r5, pc}         ; 0206C3B0 3880bd08
	bl       GameGetContextField50    ; 0206C3B4 b60a00eb
	cmp      r0, #1                   ; 0206C3B8 010050e3
	bgt      .loc_0206C3CC            ; 0206C3BC 020000ca
	bl       Sub_0206F3AC             ; 0206C3C0 f90b00eb
	cmp      r0, #0                   ; 0206C3C4 000050e3
	beq      .loc_0206C3F0            ; 0206C3C8 0800000a
.loc_0206C3CC:
	bl       OsGetTick                ; 0206C3CC 9a69feeb
	mov      r4, r0                   ; 0206C3D0 0040a0e1
	mov      r5, r1                   ; 0206C3D4 0150a0e1
	bl       GameGetContext           ; 0206C3D8 6d0a00eb
	str      r4, [r0, #0x658]         ; 0206C3DC 584680e5
	str      r5, [r0, #0x65c]         ; 0206C3E0 5c5680e5
	mov      r0, #0x17                ; 0206C3E4 1700a0e3
	bl       GameSetScene             ; 0206C3E8 6d0a00eb
	b        .loc_0206C408            ; 0206C3EC 050000ea
.loc_0206C3F0:
	bl       GameGetContext           ; 0206C3F0 670a00eb
	ldr      r0, [r0, #0x680]         ; 0206C3F4 800690e5
	bl       Sub_0206AF40             ; 0206C3F8 d0faffeb
	cmp      r0, #0                   ; 0206C3FC 000050e3
	moveq    r0, #0                   ; 0206C400 0000a003
	popeq    {r3, r4, r5, pc}         ; 0206C404 3880bd08
.loc_0206C408:
	mov      r0, #1                   ; 0206C408 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0206C40C 3880bde8


Sub_0206C410::
; Contains a loop
; arm at 0x0206C410, 0x70 bytes
; calls: Sub_0206EE10, GameGetContextField50, Sub_0206F1D4, Sub_0206BED0, Sub_0206F3AC, GameGetContext, GameSetScene
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0206C410 38402de9
	bl       Sub_0206EE10             ; 0206C414 7d0a00eb
	cmp      r0, #2                   ; 0206C418 020050e3
	popne    {r3, r4, r5, pc}         ; 0206C41C 3880bd18
	mov      r5, #1                   ; 0206C420 0150a0e3
	bl       GameGetContextField50    ; 0206C424 9a0a00eb
	cmp      r0, #1                   ; 0206C428 010050e3
	ble      .loc_0206C458            ; 0206C42C 090000da
	mov      r4, #4                   ; 0206C430 0440a0e3
.loc_0206C434:
	mov      r0, r5                   ; 0206C434 0500a0e1
	bl       Sub_0206F1D4             ; 0206C438 650b00eb
	ldrb     r0, [r0, #0x16]          ; 0206C43C 1600d0e5
	mov      r1, r4                   ; 0206C440 0410a0e1
	bl       Sub_0206BED0             ; 0206C444 a1feffeb
	add      r5, r5, #1               ; 0206C448 015085e2
	bl       GameGetContextField50    ; 0206C44C 900a00eb
	cmp      r5, r0                   ; 0206C450 000055e1
	blt      .loc_0206C434            ; 0206C454 f6ffffba
.loc_0206C458:
	bl       Sub_0206F3AC             ; 0206C458 d30b00eb
	cmp      r0, #0                   ; 0206C45C 000050e3
	beq      .loc_0206C474            ; 0206C460 0300000a
	bl       GameGetContext           ; 0206C464 4a0a00eb
	ldrb     r0, [r0, #0x56a]         ; 0206C468 6a05d0e5
	mov      r1, #4                   ; 0206C46C 0410a0e3
	bl       Sub_0206BED0             ; 0206C470 96feffeb
.loc_0206C474:
	mov      r0, #0x14                ; 0206C474 1400a0e3
	bl       GameSetScene             ; 0206C478 490a00eb
	pop      {r3, r4, r5, pc}         ; 0206C47C 3880bde8


Sub_0206C480::
; General logic (not yet identified)
; arm at 0x0206C480, 0x98 bytes
; calls: GameGetContext, Sub_0206F204, Sub_02068D94, Sub_0206A80C, OsGetTick
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0206C480 78402de9
	sub      sp, sp, #0xc             ; 0206C484 0cd04de2
	mov      r5, r1                   ; 0206C488 0150a0e1
	cmp      r5, #0xd                 ; 0206C48C 0d0055e3
	mov      r6, r0                   ; 0206C490 0060a0e1
	movne    r4, #0                   ; 0206C494 0040a013
	bne      .loc_0206C4AC            ; 0206C498 0300001a
	bl       GameGetContext           ; 0206C49C 3c0a00eb
	ldr      r0, [r0, #0x680]         ; 0206C4A0 800690e5
	mov      r4, #1                   ; 0206C4A4 0140a0e3
	str      r0, [sp, #8]             ; 0206C4A8 08008de5
.loc_0206C4AC:
	mov      r0, r6                   ; 0206C4AC 0600a0e1
	bl       Sub_0206F204             ; 0206C4B0 530b00eb
	movs     r2, r0                   ; 0206C4B4 0020b0e1
	addeq    sp, sp, #0xc             ; 0206C4B8 0cd08d02
	moveq    r0, #0                   ; 0206C4BC 0000a003
	popeq    {r3, r4, r5, r6, pc}     ; 0206C4C0 7880bd08
	add      r1, sp, #8               ; 0206C4C4 08108de2
	stm      sp, {r1, r4}             ; 0206C4C8 12008de8
	ldrh     r3, [r2, #0xc]           ; 0206C4CC bc30d2e1
	ldr      r2, [r2, #4]             ; 0206C4D0 042092e5
	mov      r0, r5                   ; 0206C4D4 0500a0e1
	mov      r1, r6                   ; 0206C4D8 0610a0e1
	bl       Sub_02068D94             ; 0206C4DC 2cf2ffeb
	bl       Sub_0206A80C             ; 0206C4E0 c9f8ffeb
	cmp      r0, #0                   ; 0206C4E4 000050e3
	addne    sp, sp, #0xc             ; 0206C4E8 0cd08d12
	movne    r0, #0                   ; 0206C4EC 0000a013
	popne    {r3, r4, r5, r6, pc}     ; 0206C4F0 7880bd18
	bl       OsGetTick                ; 0206C4F4 5069feeb
	mov      r4, r0                   ; 0206C4F8 0040a0e1
	mov      r5, r1                   ; 0206C4FC 0150a0e1
	bl       GameGetContext           ; 0206C500 230a00eb
	str      r4, [r0, #0x660]         ; 0206C504 604680e5
	str      r5, [r0, #0x664]         ; 0206C508 645680e5
	mov      r0, #1                   ; 0206C50C 0100a0e3
	add      sp, sp, #0xc             ; 0206C510 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 0206C514 7880bde8


Sub_0206C518::
; Contains a loop
; arm at 0x0206C518, 0x240 bytes
; calls: Sub_02064794, GameGetContext, GameSetScene, Sub_0206F394, Sub_0206C480, OsGetTick, Thunk_02023F00, Sub_0206CAF0 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0206C518 f8432de9
	mov      r8, r0                   ; 0206C51C 0080a0e1
	mov      r5, r1                   ; 0206C520 0150a0e1
	mov      r4, r2                   ; 0206C524 0240a0e1
	mov      r6, #0                   ; 0206C528 0060a0e3
	bl       Sub_02064794             ; 0206C52C 98e0ffeb
	cmp      r0, #5                   ; 0206C530 050050e3
	movne    r0, #1                   ; 0206C534 0100a013
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0206C538 f883bd18
	cmp      r5, #0xd                 ; 0206C53C 0d0055e3
	beq      .loc_0206C558            ; 0206C540 0400000a
	cmp      r5, #0xe                 ; 0206C544 0e0055e3
	beq      .loc_0206C5B0            ; 0206C548 1800000a
	cmp      r5, #0xf                 ; 0206C54C 0f0055e3
	beq      .loc_0206C734            ; 0206C550 7700000a
	b        .loc_0206C74C            ; 0206C554 7c0000ea
.loc_0206C558:
	bl       GameGetContext           ; 0206C558 0d0a00eb
	ldr      r0, [r0, #0x61c]         ; 0206C55C 1c0690e5
	cmp      r0, #7                   ; 0206C560 070050e3
	beq      .loc_0206C594            ; 0206C564 0a00000a
	mov      r0, #7                   ; 0206C568 0700a0e3
	bl       GameSetScene             ; 0206C56C 0c0a00eb
	bl       GameGetContext           ; 0206C570 070a00eb
	str      r4, [r0, #0x680]         ; 0206C574 804680e5
	bl       GameGetContext           ; 0206C578 050a00eb
	ldr      r0, [r0, #0x57c]         ; 0206C57C 7c0590e5
	cmp      r0, #0                   ; 0206C580 000050e3
	beq      .loc_0206C590            ; 0206C584 0100000a
	bl       GameGetContext           ; 0206C588 010a00eb
	str      r6, [r0, #0x57c]         ; 0206C58C 7c6580e5
.loc_0206C590:
	bl       Sub_0206F394             ; 0206C590 7f0b00eb
.loc_0206C594:
	mov      r0, r8                   ; 0206C594 0800a0e1
	mov      r1, #0xe                 ; 0206C598 0e10a0e3
	bl       Sub_0206C480             ; 0206C59C b7ffffeb
	cmp      r0, #0                   ; 0206C5A0 000050e3
	bne      .loc_0206C74C            ; 0206C5A4 6800001a
	mov      r0, #0                   ; 0206C5A8 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0206C5AC f883bde8
.loc_0206C5B0:
	bl       GameGetContext           ; 0206C5B0 f70900eb
	ldr      r0, [r0, #0x61c]         ; 0206C5B4 1c0690e5
	cmp      r0, #0x11                ; 0206C5B8 110050e3
	bne      .loc_0206C718            ; 0206C5BC 5500001a
	bl       OsGetTick                ; 0206C5C0 1d69feeb
	mov      r5, r0                   ; 0206C5C4 0050a0e1
	mov      r7, r1                   ; 0206C5C8 0170a0e1
	bl       GameGetContext           ; 0206C5CC f00900eb
	ldr      r2, [r0, #0x660]         ; 0206C5D0 602690e5
	ldr      r1, [r0, #0x664]         ; 0206C5D4 641690e5
	subs     r2, r5, r2               ; 0206C5D8 022055e0
	sbc      r1, r7, r1               ; 0206C5DC 0110c7e0
	lsl      r1, r1, #6               ; 0206C5E0 0113a0e1
	ldr      r4, [pc, #0x168]         ; 0206C5E4 68419fe5
	lsl      r0, r2, #6               ; 0206C5E8 0203a0e1
	orr      r1, r1, r2, lsr #26      ; 0206C5EC 221d81e1
	mov      r2, r4                   ; 0206C5F0 0420a0e1
	mov      r3, r6                   ; 0206C5F4 0630a0e1
	bl       Thunk_02023F00           ; 0206C5F8 40defeeb
	lsr      r2, r0, #1               ; 0206C5FC a020a0e1
	lsr      r0, r1, #1               ; 0206C600 a100a0e1
	orr      r2, r2, r1, lsl #31      ; 0206C604 812f82e1
	cmp      r0, r6                   ; 0206C608 060050e1
	cmpeq    r2, #0x12c               ; 0206C60C 4b0f5203
	mov      sb, #0x12c               ; 0206C610 4b9fa0e3
	bls      .loc_0206C680            ; 0206C614 1900009a
	bl       GameGetContext           ; 0206C618 dd0900eb
	ldr      r2, [r0, #0x660]         ; 0206C61C 602690e5
	ldr      r3, [r0, #0x664]         ; 0206C620 643690e5
	subs     r5, r5, r2               ; 0206C624 025055e0
	sbc      r0, r7, r3               ; 0206C628 0300c7e0
	lsl      r1, r0, #6               ; 0206C62C 0013a0e1
	mov      r2, r4                   ; 0206C630 0420a0e1
	mov      r3, r6                   ; 0206C634 0630a0e1
	orr      r1, r1, r5, lsr #26      ; 0206C638 251d81e1
	lsl      r0, r5, #6               ; 0206C63C 0503a0e1
	bl       Thunk_02023F00           ; 0206C640 2edefeeb
	lsr      r3, r0, #1               ; 0206C644 a030a0e1
	orr      r3, r3, r1, lsl #31      ; 0206C648 813f83e1
	sub      r0, sb, #0x258           ; 0206C64C 960f49e2
	sub      r2, r6, #1               ; 0206C650 012046e2
	adds     r5, r3, r0               ; 0206C654 005093e0
	adc      r4, r2, r1, lsr #1       ; 0206C658 a140a2e0
	bl       GameGetContext           ; 0206C65C cc0900eb
	add      r0, r0, #0x600           ; 0206C660 060c80e2
	ldrh     r0, [r0, #0x32]          ; 0206C664 b203d0e1
	cmp      r4, r0, asr #31          ; 0206C668 c00f54e1
	cmpeq    r5, r0                   ; 0206C66C 00005501
	bls      .loc_0206C680            ; 0206C670 0200009a
	bl       GameGetContext           ; 0206C674 c60900eb
	add      r0, r0, #0x600           ; 0206C678 060c80e2
	strh     r5, [r0, #0x32]          ; 0206C67C b253c0e1
.loc_0206C680:
	mov      r0, r8                   ; 0206C680 0800a0e1
	mov      r1, #0                   ; 0206C684 0010a0e3
	bl       Sub_0206CAF0             ; 0206C688 180100eb
	mov      r4, r0                   ; 0206C68C 0040a0e1
	cmp      r4, #0xff                ; 0206C690 ff0054e3
	beq      .loc_0206C6AC            ; 0206C694 0400000a
	bl       GameGetContext           ; 0206C698 bd0900eb
	ldr      r2, [r0, #0x654]         ; 0206C69C 542690e5
	mov      r1, #1                   ; 0206C6A0 0110a0e3
	orr      r1, r2, r1, lsl r4       ; 0206C6A4 111482e1
	str      r1, [r0, #0x654]         ; 0206C6A8 541680e5
.loc_0206C6AC:
	mov      r5, #1                   ; 0206C6AC 0150a0e3
	mov      r0, r5                   ; 0206C6B0 0500a0e1
	bl       Sub_0206CB08             ; 0206C6B4 130100eb
	mov      r4, r0                   ; 0206C6B8 0040a0e1
	bl       GameGetContext           ; 0206C6BC b40900eb
	ldr      r0, [r0, #0x654]         ; 0206C6C0 540690e5
	cmp      r4, r0                   ; 0206C6C4 000054e1
	bne      .loc_0206C74C            ; 0206C6C8 1f00001a
	bl       GameGetContextField50    ; 0206C6CC f00900eb
	cmp      r0, #1                   ; 0206C6D0 010050e3
	ble      .loc_0206C70C            ; 0206C6D4 0c0000da
	mov      r4, #0xf                 ; 0206C6D8 0f40a0e3
.loc_0206C6DC:
	mov      r0, r5                   ; 0206C6DC 0500a0e1
	bl       Sub_0206F1D4             ; 0206C6E0 bb0a00eb
	ldr      r0, [r0]                 ; 0206C6E4 000090e5
	mov      r1, r4                   ; 0206C6E8 0410a0e1
	bl       Sub_0206C480             ; 0206C6EC 63ffffeb
	cmp      r0, #0                   ; 0206C6F0 000050e3
	moveq    r0, #0                   ; 0206C6F4 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0206C6F8 f883bd08
	add      r5, r5, #1               ; 0206C6FC 015085e2
	bl       GameGetContextField50    ; 0206C700 e30900eb
	cmp      r5, r0                   ; 0206C704 000055e1
	blt      .loc_0206C6DC            ; 0206C708 f3ffffba
.loc_0206C70C:
	mov      r0, #0x12                ; 0206C70C 1200a0e3
	bl       GameSetScene             ; 0206C710 a30900eb
	b        .loc_0206C74C            ; 0206C714 0c0000ea
.loc_0206C718:
	mov      r0, r8                   ; 0206C718 0800a0e1
	mov      r1, #0xf                 ; 0206C71C 0f10a0e3
	bl       Sub_0206C480             ; 0206C720 56ffffeb
	cmp      r0, #0                   ; 0206C724 000050e3
	bne      .loc_0206C74C            ; 0206C728 0700001a
	mov      r0, r6                   ; 0206C72C 0600a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0206C730 f883bde8
.loc_0206C734:
	bl       GameGetContext           ; 0206C734 960900eb
	ldr      r0, [r0, #0x61c]         ; 0206C738 1c0690e5
	cmp      r0, #7                   ; 0206C73C 070050e3
	bne      .loc_0206C74C            ; 0206C740 0100001a
	mov      r0, #2                   ; 0206C744 0200a0e3
	bl       Sub_0206BA24             ; 0206C748 b5fcffeb
.loc_0206C74C:
	mov      r0, #1                   ; 0206C74C 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0206C750 f883bde8
	.word    0x000082EA          ; 0206C754


Sub_0206C758::
; Contains a loop
; arm at 0x0206C758, 0x1EC bytes
; calls: GameGetContext, OsGetTick, Thunk_02023F00, Sub_0206F1D4, Sub_0206C480, Sub_0206BD18, GameGetContextField50, Sub_0206BA24
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0206C758 f8402de9
	bl       GameGetContext           ; 0206C75C 8c0900eb
	ldr      r0, [r0, #0x61c]         ; 0206C760 1c0690e5
	cmp      r0, #7                   ; 0206C764 070050e3
	beq      .loc_0206C78C            ; 0206C768 0700000a
	bl       GameGetContext           ; 0206C76C 880900eb
	ldr      r0, [r0, #0x61c]         ; 0206C770 1c0690e5
	cmp      r0, #0x11                ; 0206C774 110050e3
	beq      .loc_0206C78C            ; 0206C778 0300000a
	bl       GameGetContext           ; 0206C77C 840900eb
	ldr      r0, [r0, #0x61c]         ; 0206C780 1c0690e5
	cmp      r0, #0x12                ; 0206C784 120050e3
	bne      .loc_0206C7D4            ; 0206C788 1100001a
.loc_0206C78C:
	bl       OsGetTick                ; 0206C78C aa68feeb
	mov      r4, r0                   ; 0206C790 0040a0e1
	mov      r6, r1                   ; 0206C794 0160a0e1
	bl       GameGetContext           ; 0206C798 7d0900eb
	ldr      r2, [r0, #0x660]         ; 0206C79C 602690e5
	mov      r5, #0                   ; 0206C7A0 0050a0e3
	ldr      r0, [r0, #0x664]         ; 0206C7A4 640690e5
	subs     r4, r4, r2               ; 0206C7A8 024054e0
	sbc      r0, r6, r0               ; 0206C7AC 0000c6e0
	lsl      r1, r0, #6               ; 0206C7B0 0013a0e1
	ldr      r2, [pc, #0x180]         ; 0206C7B4 80219fe5
	mov      r3, r5                   ; 0206C7B8 0530a0e1
	orr      r1, r1, r4, lsr #26      ; 0206C7BC 241d81e1
	lsl      r0, r4, #6               ; 0206C7C0 0403a0e1
	bl       Thunk_02023F00           ; 0206C7C4 cdddfeeb
	mov      r4, r0                   ; 0206C7C8 0040a0e1
	mov      r6, r1                   ; 0206C7CC 0160a0e1
	b        .loc_0206C7DC            ; 0206C7D0 010000ea
.loc_0206C7D4:
	mov      r0, #1                   ; 0206C7D4 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0206C7D8 f880bde8
.loc_0206C7DC:
	bl       GameGetContext           ; 0206C7DC 6c0900eb
	ldr      r0, [r0, #0x61c]         ; 0206C7E0 1c0690e5
	cmp      r0, #7                   ; 0206C7E4 070050e3
	beq      .loc_0206C800            ; 0206C7E8 0400000a
	cmp      r0, #0x11                ; 0206C7EC 110050e3
	beq      .loc_0206C834            ; 0206C7F0 0f00000a
	cmp      r0, #0x12                ; 0206C7F4 120050e3
	beq      .loc_0206C914            ; 0206C7F8 4500000a
	b        .loc_0206C934            ; 0206C7FC 4c0000ea
.loc_0206C800:
	ldr      r0, [pc, #0x138]         ; 0206C800 38019fe5
	cmp      r6, r5                   ; 0206C804 050056e1
	cmpeq    r4, r0                   ; 0206C808 00005401
	bls      .loc_0206C934            ; 0206C80C 4800009a
	mov      r0, r5                   ; 0206C810 0500a0e1
	bl       Sub_0206F1D4             ; 0206C814 6e0a00eb
	ldr      r0, [r0]                 ; 0206C818 000090e5
	mov      r1, #0xe                 ; 0206C81C 0e10a0e3
	bl       Sub_0206C480             ; 0206C820 16ffffeb
	cmp      r0, #0                   ; 0206C824 000050e3
	bne      .loc_0206C934            ; 0206C828 4100001a
	mov      r0, r5                   ; 0206C82C 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0206C830 f880bde8
.loc_0206C834:
	ldr      r0, [pc, #0x104]         ; 0206C834 04019fe5
	cmp      r6, r5                   ; 0206C838 050056e1
	cmpeq    r4, r0                   ; 0206C83C 00005401
	bls      .loc_0206C934            ; 0206C840 3b00009a
	bl       GameGetContext           ; 0206C844 520900eb
	ldrb     r1, [r0, #0x62d]         ; 0206C848 2d16d0e5
	add      r1, r1, #1               ; 0206C84C 011081e2
	strb     r1, [r0, #0x62d]         ; 0206C850 2d16c0e5
	bl       GameGetContext           ; 0206C854 4e0900eb
	ldrb     r0, [r0, #0x62d]         ; 0206C858 2d06d0e5
	cmp      r0, #5                   ; 0206C85C 050050e3
	bls      .loc_0206C8B0            ; 0206C860 1200009a
	bl       GameGetContext           ; 0206C864 4a0900eb
	ldr      r0, [r0, #0x654]         ; 0206C868 540690e5
	bl       Sub_0206BD18             ; 0206C86C 29fdffeb
	cmp      r0, #0                   ; 0206C870 000050e3
	moveq    r0, r5                   ; 0206C874 0500a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 0206C878 f880bd08
	bl       GameGetContextField50    ; 0206C87C 840900eb
	cmp      r0, #1                   ; 0206C880 010050e3
	ble      .loc_0206C8AC            ; 0206C884 080000da
	bl       GameGetContext           ; 0206C888 410900eb
	strb     r5, [r0, #0x62d]         ; 0206C88C 2d56c0e5
	bl       OsGetTick                ; 0206C890 6968feeb
	mov      r4, r0                   ; 0206C894 0040a0e1
	mov      r5, r1                   ; 0206C898 0150a0e1
	bl       GameGetContext           ; 0206C89C 3c0900eb
	str      r4, [r0, #0x660]         ; 0206C8A0 604680e5
	str      r5, [r0, #0x664]         ; 0206C8A4 645680e5
	b        .loc_0206C934            ; 0206C8A8 210000ea
.loc_0206C8AC:
	b        .loc_0206C92C            ; 0206C8AC 1e0000ea
.loc_0206C8B0:
	mov      r7, #1                   ; 0206C8B0 0170a0e3
	bl       GameGetContextField50    ; 0206C8B4 760900eb
	cmp      r0, #1                   ; 0206C8B8 010050e3
	ble      .loc_0206C934            ; 0206C8BC 1c0000da
	mov      r4, #0xd                 ; 0206C8C0 0d40a0e3
	mov      r5, r7                   ; 0206C8C4 0750a0e1
.loc_0206C8C8:
	mov      r0, r7                   ; 0206C8C8 0700a0e1
	bl       Sub_0206F1D4             ; 0206C8CC 400a00eb
	mov      r6, r0                   ; 0206C8D0 0060a0e1
	bl       GameGetContext           ; 0206C8D4 2e0900eb
	ldrb     r1, [r6, #0x16]          ; 0206C8D8 1610d6e5
	ldr      r0, [r0, #0x654]         ; 0206C8DC 540690e5
	tst      r0, r5, lsl r1           ; 0206C8E0 150110e1
	bne      .loc_0206C900            ; 0206C8E4 0500001a
	ldr      r0, [r6]                 ; 0206C8E8 000096e5
	mov      r1, r4                   ; 0206C8EC 0410a0e1
	bl       Sub_0206C480             ; 0206C8F0 e2feffeb
	cmp      r0, #0                   ; 0206C8F4 000050e3
	moveq    r0, #0                   ; 0206C8F8 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 0206C8FC f880bd08
.loc_0206C900:
	add      r7, r7, #1               ; 0206C900 017087e2
	bl       GameGetContextField50    ; 0206C904 620900eb
	cmp      r7, r0                   ; 0206C908 000057e1
	blt      .loc_0206C8C8            ; 0206C90C edffffba
	b        .loc_0206C934            ; 0206C910 070000ea
.loc_0206C914:
	bl       GameGetContext           ; 0206C914 1e0900eb
	add      r0, r0, #0x600           ; 0206C918 060c80e2
	ldrh     r0, [r0, #0x32]          ; 0206C91C b203d0e1
	cmp      r6, r0, asr #31          ; 0206C920 c00f56e1
	cmpeq    r4, r0                   ; 0206C924 00005401
	bls      .loc_0206C934            ; 0206C928 0100009a
.loc_0206C92C:
	mov      r0, #2                   ; 0206C92C 0200a0e3
	bl       Sub_0206BA24             ; 0206C930 3bfcffeb
.loc_0206C934:
	mov      r0, #1                   ; 0206C934 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0206C938 f880bde8
	.word    0x000082EA          ; 0206C93C
	.word    0x00001770          ; 0206C940


Strlen_0206C944::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0206C944, 0x40 bytes, class: strlen
; called from 2 known site(s)
	.arm
	ldr      r2, [pc, #0x34]          ; 0206C944 34209fe5
	mov      r3, #0                   ; 0206C948 0030a0e3
	mov      r0, #0xc                 ; 0206C94C 0c00a0e3
.loc_0206C950:
	mul      r1, r3, r0               ; 0206C950 930001e0
	ldrb     r1, [r2, r1]             ; 0206C954 0110d2e7
	cmp      r1, #0                   ; 0206C958 000051e3
	addeq    r0, r3, #0x64            ; 0206C95C 64008302
	andeq    r0, r0, #0xff            ; 0206C960 ff000002
	bxeq     lr                       ; 0206C964 1eff2f01
	add      r1, r3, #1               ; 0206C968 011083e2
	and      r3, r1, #0xff            ; 0206C96C ff3001e2
	cmp      r3, #0x9a                ; 0206C970 9a0053e3
	blo      .loc_0206C950            ; 0206C974 f5ffff3a
	mov      r0, #0                   ; 0206C978 0000a0e3
	bx       lr                       ; 0206C97C 1eff2fe1
	.word    0x02169130          ; 0206C980


Sub_0206C984::
; Uses multiply instructions
; Contains a loop
; arm at 0x0206C984, 0x5C bytes
; calls: Sub_02061338, Memset_02007EC4
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0206C984 f0412de9
	mov      r8, #0                   ; 0206C988 0080a0e3
	ldr      r7, [pc, #0x44]          ; 0206C98C 44709fe5
	mov      r6, #4                   ; 0206C990 0460a0e3
	mov      r5, r8                   ; 0206C994 0850a0e1
	mov      r4, #0xc                 ; 0206C998 0c40a0e3
.loc_0206C99C:
	mla      r0, r8, r4, r7           ; 0206C99C 987420e0
	ldr      r1, [r0, #4]             ; 0206C9A0 041090e5
	cmp      r1, #0                   ; 0206C9A4 000051e3
	beq      .loc_0206C9B8            ; 0206C9A8 0200000a
	mov      r0, r6                   ; 0206C9AC 0600a0e1
	mov      r2, r5                   ; 0206C9B0 0520a0e1
	bl       Sub_02061338             ; 0206C9B4 5fd2ffeb
.loc_0206C9B8:
	add      r8, r8, #1               ; 0206C9B8 018088e2
	cmp      r8, #0x9a                ; 0206C9BC 9a0058e3
	blt      .loc_0206C99C            ; 0206C9C0 f5ffffba
	ldr      r1, [pc, #0xc]           ; 0206C9C4 0c109fe5
	ldr      r2, [pc, #0xc]           ; 0206C9C8 0c209fe5
	mov      r0, #0                   ; 0206C9CC 0000a0e3
	bl       Memset_02007EC4          ; 0206C9D0 3b6dfeeb
	pop      {r4, r5, r6, r7, r8, pc} ; 0206C9D4 f081bde8
	.word    0x02169130          ; 0206C9D8
	.word    0x00000738          ; 0206C9DC


Sub_0206C9E0::
; Contains a loop
; arm at 0x0206C9E0, 0x70 bytes
; calls: GameGetContext, Sub_02061F98
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0206C9E0 38402de9
	mov      r5, r0                   ; 0206C9E4 0050a0e1
	bl       GameGetContext           ; 0206C9E8 e90800eb
	ldr      r0, [r0, #0x68c]         ; 0206C9EC 8c0690e5
	cmp      r0, #0                   ; 0206C9F0 000050e3
	moveq    r0, #0                   ; 0206C9F4 0000a003
	popeq    {r3, r4, r5, pc}         ; 0206C9F8 3880bd08
	mov      r4, #0                   ; 0206C9FC 0040a0e3
	bl       GameGetContext           ; 0206CA00 e30800eb
	ldr      r0, [r0, #0x6d4]         ; 0206CA04 d40690e5
	cmp      r0, #0                   ; 0206CA08 000050e3
	ble      .loc_0206CA48            ; 0206CA0C 0d0000da
.loc_0206CA10:
	bl       GameGetContext           ; 0206CA10 df0800eb
	add      r0, r0, r4               ; 0206CA14 040080e0
	ldrb     r0, [r0, #0x694]         ; 0206CA18 9406d0e5
	bl       Sub_02061F98             ; 0206CA1C 5dd5ffeb
	cmp      r0, #0                   ; 0206CA20 000050e3
	ble      .loc_0206CA34            ; 0206CA24 020000da
	cmp      r0, r5                   ; 0206CA28 050050e1
	moveq    r0, #1                   ; 0206CA2C 0100a003
	popeq    {r3, r4, r5, pc}         ; 0206CA30 3880bd08
.loc_0206CA34:
	add      r4, r4, #1               ; 0206CA34 014084e2
	bl       GameGetContext           ; 0206CA38 d50800eb
	ldr      r0, [r0, #0x6d4]         ; 0206CA3C d40690e5
	cmp      r4, r0                   ; 0206CA40 000054e1
	blt      .loc_0206CA10            ; 0206CA44 f1ffffba
.loc_0206CA48:
	mov      r0, #0                   ; 0206CA48 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0206CA4C 3880bde8


WifiNet_0206CA50::
; References strings: "numplayers" | "maxplayers" | "dwc_mtype"
; arm at 0x0206CA50, 0xA0 bytes, class: wifi_net
; calls: Sub_0203030C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0206CA50 38402de9
	mvn      r4, #0                   ; 0206CA54 0040e0e3
	; string "numplayers"
	ldr      r1, [pc, #0x7c]          ; 0206CA58 7c109fe5
	mov      r2, r4                   ; 0206CA5C 0420a0e1
	mov      r5, r0                   ; 0206CA60 0050a0e1
	bl       Sub_0203030C             ; 0206CA64 280effeb
	cmp      r0, r4                   ; 0206CA68 040050e1
	moveq    r0, #0                   ; 0206CA6C 0000a003
	popeq    {r3, r4, r5, pc}         ; 0206CA70 3880bd08
	; string "maxplayers"
	ldr      r1, [pc, #0x64]          ; 0206CA74 64109fe5
	mov      r0, r5                   ; 0206CA78 0500a0e1
	mov      r2, r4                   ; 0206CA7C 0420a0e1
	bl       Sub_0203030C             ; 0206CA80 210effeb
	cmp      r0, r4                   ; 0206CA84 040050e1
	moveq    r0, #0                   ; 0206CA88 0000a003
	popeq    {r3, r4, r5, pc}         ; 0206CA8C 3880bd08
	; string "dwc_mtype"
	ldr      r1, [pc, #0x4c]          ; 0206CA90 4c109fe5
	mov      r0, r5                   ; 0206CA94 0500a0e1
	mov      r2, r4                   ; 0206CA98 0420a0e1
	bl       Sub_0203030C             ; 0206CA9C 1a0effeb
	cmp      r0, r4                   ; 0206CAA0 040050e1
	moveq    r0, #0                   ; 0206CAA4 0000a003
	popeq    {r3, r4, r5, pc}         ; 0206CAA8 3880bd08
	; string "dwc_mver"
	ldr      r1, [pc, #0x34]          ; 0206CAAC 34109fe5
	mov      r0, r5                   ; 0206CAB0 0500a0e1
	mov      r2, r4                   ; 0206CAB4 0420a0e1
	bl       Sub_0203030C             ; 0206CAB8 130effeb
	cmp      r0, r4                   ; 0206CABC 040050e1
	moveq    r0, #0                   ; 0206CAC0 0000a003
	popeq    {r3, r4, r5, pc}         ; 0206CAC4 3880bd08
	; string "dwc_pid"
	ldr      r1, [pc, #0x1c]          ; 0206CAC8 1c109fe5
	mov      r0, r5                   ; 0206CACC 0500a0e1
	mov      r2, #0                   ; 0206CAD0 0020a0e3
	bl       Sub_0203030C             ; 0206CAD4 0c0effeb
	pop      {r3, r4, r5, pc}         ; 0206CAD8 3880bde8
	; ptr to string "numplayers"
	.word    0x021515C8          ; 0206CADC
	; ptr to string "maxplayers"
	.word    0x021515D4          ; 0206CAE0
	; ptr to string "dwc_mtype"
	.word    0x02151594          ; 0206CAE4
	; ptr to string "dwc_mver"
	.word    0x02151588          ; 0206CAE8
	; ptr to string "dwc_pid"
	.word    0x021514C8          ; 0206CAEC


Sub_0206CAF0::
; General logic (not yet identified)
; arm at 0x0206CAF0, 0x18 bytes
; calls: Sub_0206F204
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 0206CAF0 08402de9
	bl       Sub_0206F204             ; 0206CAF4 c20900eb
	cmp      r0, #0                   ; 0206CAF8 000050e3
	moveq    r0, #0xff                ; 0206CAFC ff00a003
	ldrbne   r0, [r0, #0x16]          ; 0206CB00 1600d015
	pop      {r3, pc}                 ; 0206CB04 0880bde8


Sub_0206CB08::
; Contains a loop
; arm at 0x0206CB08, 0x60 bytes
; calls: GameGetContextField50, Sub_0206F1D4, GameGetContext
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0206CB08 f8402de9
	mov      r7, r0                   ; 0206CB0C 0070a0e1
	mov      r5, #0                   ; 0206CB10 0050a0e3
	mov      r6, #1                   ; 0206CB14 0160a0e3
	bl       GameGetContextField50    ; 0206CB18 dd0800eb
	cmp      r0, #1                   ; 0206CB1C 010050e3
	ble      .loc_0206CB48            ; 0206CB20 080000da
	mov      r4, r6                   ; 0206CB24 0640a0e1
.loc_0206CB28:
	mov      r0, r6                   ; 0206CB28 0600a0e1
	bl       Sub_0206F1D4             ; 0206CB2C a80900eb
	ldrb     r0, [r0, #0x16]          ; 0206CB30 1600d0e5
	add      r6, r6, #1               ; 0206CB34 016086e2
	orr      r5, r5, r4, lsl r0       ; 0206CB38 145085e1
	bl       GameGetContextField50    ; 0206CB3C d40800eb
	cmp      r6, r0                   ; 0206CB40 000056e1
	blt      .loc_0206CB28            ; 0206CB44 f7ffffba
.loc_0206CB48:
	cmp      r7, #0                   ; 0206CB48 000057e3
	bne      .loc_0206CB60            ; 0206CB4C 0300001a
	bl       GameGetContext           ; 0206CB50 8f0800eb
	ldrb     r0, [r0, #0x56a]         ; 0206CB54 6a05d0e5
	mov      r1, #1                   ; 0206CB58 0110a0e3
	orr      r5, r5, r1, lsl r0       ; 0206CB5C 115085e1
.loc_0206CB60:
	mov      r0, r5                   ; 0206CB60 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0206CB64 f880bde8


Timer_0206CB68::
; General logic (not yet identified)
; arm at 0x0206CB68, 0x2C bytes, class: timer
; calls: GameGetContext, OsGetTick
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0206CB68 38402de9
	bl       GameGetContext           ; 0206CB6C 880800eb
	mov      r1, #0                   ; 0206CB70 0010a0e3
	strb     r1, [r0, #0x62e]         ; 0206CB74 2e16c0e5
	bl       OsGetTick                ; 0206CB78 af67feeb
	mov      r4, r0                   ; 0206CB7C 0040a0e1
	mov      r5, r1                   ; 0206CB80 0150a0e1
	bl       GameGetContext           ; 0206CB84 820800eb
	str      r4, [r0, #0x670]         ; 0206CB88 704680e5
	str      r5, [r0, #0x674]         ; 0206CB8C 745680e5
	pop      {r3, r4, r5, pc}         ; 0206CB90 3880bde8


Sub_0206CB94::
; General logic (not yet identified)
; arm at 0x0206CB94, 0x74 bytes
; calls: Sub_020679FC
; called from 6 known site(s)
	.arm
	push     {r4, lr}                 ; 0206CB94 10402de9
	movs     r4, r0                   ; 0206CB98 0040b0e1
	moveq    r0, #0                   ; 0206CB9C 0000a003
	popeq    {r4, pc}                 ; 0206CBA0 1080bd08
	cmp      r4, #4                   ; 0206CBA4 040054e3
	addls    pc, pc, r4, lsl #2       ; 0206CBA8 04f18f90
	b        .loc_0206CBF0            ; 0206CBAC 0f0000ea
.loc_0206CBB0:
	b        .loc_0206CBF0            ; 0206CBB0 0e0000ea
.loc_0206CBB4:
	b        .loc_0206CBC4            ; 0206CBB4 020000ea
.loc_0206CBB8:
	b        .loc_0206CBD0            ; 0206CBB8 040000ea
.loc_0206CBBC:
	b        .loc_0206CBDC            ; 0206CBBC 060000ea
.loc_0206CBC0:
	b        .loc_0206CBE8            ; 0206CBC0 080000ea
.loc_0206CBC4:
	mov      r0, #9                   ; 0206CBC4 0900a0e3
	sub      r2, r0, #0xa             ; 0206CBC8 0a2040e2
	b        .loc_0206CBF0            ; 0206CBCC 070000ea
.loc_0206CBD0:
	mov      r0, #9                   ; 0206CBD0 0900a0e3
	sub      r2, r0, #0xb             ; 0206CBD4 0b2040e2
	b        .loc_0206CBF0            ; 0206CBD8 040000ea
.loc_0206CBDC:
	mov      r0, #6                   ; 0206CBDC 0600a0e3
	sub      r2, r0, #0x10            ; 0206CBE0 102040e2
	b        .loc_0206CBF0            ; 0206CBE4 010000ea
.loc_0206CBE8:
	mov      r0, #6                   ; 0206CBE8 0600a0e3
	sub      r2, r0, #0x1a            ; 0206CBEC 1a2040e2
.loc_0206CBF0:
	ldr      r1, [pc, #0xc]           ; 0206CBF0 0c109fe5
	add      r1, r2, r1               ; 0206CBF4 011082e0
	bl       Sub_020679FC             ; 0206CBF8 7febffeb
	mov      r0, r4                   ; 0206CBFC 0400a0e1
	pop      {r4, pc}                 ; 0206CC00 1080bde8
	.word    0xFFFEC398          ; 0206CC04


Sub_0206CC08::
; General logic (not yet identified)
; arm at 0x0206CC08, 0x94 bytes
; calls: Sub_020679FC
; called from 11 known site(s)
	.arm
	push     {r4, lr}                 ; 0206CC08 10402de9
	movs     r4, r0                   ; 0206CC0C 0040b0e1
	moveq    r0, #0                   ; 0206CC10 0000a003
	popeq    {r4, pc}                 ; 0206CC14 1080bd08
	cmp      r4, #6                   ; 0206CC18 060054e3
	addls    pc, pc, r4, lsl #2       ; 0206CC1C 04f18f90
	b        .loc_0206CC84            ; 0206CC20 170000ea
.loc_0206CC24:
	b        .loc_0206CC84            ; 0206CC24 160000ea
.loc_0206CC28:
	b        .loc_0206CC40            ; 0206CC28 040000ea
.loc_0206CC2C:
	b        .loc_0206CC4C            ; 0206CC2C 060000ea
.loc_0206CC30:
	b        .loc_0206CC58            ; 0206CC30 080000ea
.loc_0206CC34:
	b        .loc_0206CC64            ; 0206CC34 0a0000ea
.loc_0206CC38:
	b        .loc_0206CC70            ; 0206CC38 0c0000ea
.loc_0206CC3C:
	b        .loc_0206CC7C            ; 0206CC3C 0e0000ea
.loc_0206CC40:
	mov      r0, #6                   ; 0206CC40 0600a0e3
	sub      r2, r0, #0x38            ; 0206CC44 382040e2
	b        .loc_0206CC84            ; 0206CC48 0d0000ea
.loc_0206CC4C:
	mov      r0, #6                   ; 0206CC4C 0600a0e3
	sub      r2, r0, #0x24            ; 0206CC50 242040e2
	b        .loc_0206CC84            ; 0206CC54 0a0000ea
.loc_0206CC58:
	mov      r0, #6                   ; 0206CC58 0600a0e3
	sub      r2, r0, #0x1a            ; 0206CC5C 1a2040e2
	b        .loc_0206CC84            ; 0206CC60 070000ea
.loc_0206CC64:
	mov      r0, #6                   ; 0206CC64 0600a0e3
	sub      r2, r0, #0x2e            ; 0206CC68 2e2040e2
	b        .loc_0206CC84            ; 0206CC6C 040000ea
.loc_0206CC70:
	mov      r0, #9                   ; 0206CC70 0900a0e3
	sub      r2, r0, #0xa             ; 0206CC74 0a2040e2
	b        .loc_0206CC84            ; 0206CC78 010000ea
.loc_0206CC7C:
	mov      r0, #9                   ; 0206CC7C 0900a0e3
	sub      r2, r0, #0xb             ; 0206CC80 0b2040e2
.loc_0206CC84:
	ldr      r1, [pc, #0xc]           ; 0206CC84 0c109fe5
	add      r1, r2, r1               ; 0206CC88 011082e0
	bl       Sub_020679FC             ; 0206CC8C 5aebffeb
	mov      r0, r4                   ; 0206CC90 0400a0e1
	pop      {r4, pc}                 ; 0206CC94 1080bde8
	.word    0xFFFEB3F8          ; 0206CC98


Sub_0206CC9C::
; General logic (not yet identified)
; arm at 0x0206CC9C, 0xC8 bytes
; calls: Sub_02064794, Sub_02063360, Sub_020679FC, Sub_020610DC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0206CC9C 70402de9
	movs     r6, r0                   ; 0206CCA0 0060b0e1
	moveq    r0, #0                   ; 0206CCA4 0000a003
	popeq    {r4, r5, r6, pc}         ; 0206CCA8 7080bd08
	cmp      r6, #5                   ; 0206CCAC 050056e3
	addls    pc, pc, r6, lsl #2       ; 0206CCB0 06f18f90
	b        .loc_0206CD08            ; 0206CCB4 130000ea
.loc_0206CCB8:
	b        .loc_0206CD08            ; 0206CCB8 120000ea
.loc_0206CCBC:
	b        .loc_0206CCD0            ; 0206CCBC 030000ea
.loc_0206CCC0:
	b        .loc_0206CCDC            ; 0206CCC0 050000ea
.loc_0206CCC4:
	b        .loc_0206CCE8            ; 0206CCC4 070000ea
.loc_0206CCC8:
	b        .loc_0206CCF4            ; 0206CCC8 090000ea
.loc_0206CCCC:
	b        .loc_0206CD00            ; 0206CCCC 0b0000ea
.loc_0206CCD0:
	mov      r5, #6                   ; 0206CCD0 0650a0e3
	sub      r4, r5, #0x38            ; 0206CCD4 384045e2
	b        .loc_0206CD08            ; 0206CCD8 0a0000ea
.loc_0206CCDC:
	mov      r5, #6                   ; 0206CCDC 0650a0e3
	sub      r4, r5, #0x42            ; 0206CCE0 424045e2
	b        .loc_0206CD08            ; 0206CCE4 070000ea
.loc_0206CCE8:
	mov      r5, #6                   ; 0206CCE8 0650a0e3
	sub      r4, r5, #0x24            ; 0206CCEC 244045e2
	b        .loc_0206CD08            ; 0206CCF0 040000ea
.loc_0206CCF4:
	mov      r5, #6                   ; 0206CCF4 0650a0e3
	sub      r4, r5, #0x56            ; 0206CCF8 564045e2
	b        .loc_0206CD08            ; 0206CCFC 010000ea
.loc_0206CD00:
	mov      r5, #6                   ; 0206CD00 0650a0e3
	sub      r4, r5, #0x1a            ; 0206CD04 1a4045e2
.loc_0206CD08:
	bl       Sub_02064794             ; 0206CD08 a1deffeb
	cmp      r0, #2                   ; 0206CD0C 020050e3
	beq      .loc_0206CD20            ; 0206CD10 0200000a
	cmp      r0, #4                   ; 0206CD14 040050e3
	beq      .loc_0206CD30            ; 0206CD18 0400000a
	b        .loc_0206CD44            ; 0206CD1C 080000ea
.loc_0206CD20:
	mov      r0, r5                   ; 0206CD20 0500a0e1
	sub      r1, r4, #0xfa00          ; 0206CD24 fa1c44e2
	bl       Sub_02063360             ; 0206CD28 8cd9ffeb
	b        .loc_0206CD54            ; 0206CD2C 080000ea
.loc_0206CD30:
	ldr      r1, [pc, #0x24]          ; 0206CD30 24109fe5
	mov      r0, r5                   ; 0206CD34 0500a0e1
	add      r1, r4, r1               ; 0206CD38 011084e0
	bl       Sub_020679FC             ; 0206CD3C 2eebffeb
	b        .loc_0206CD54            ; 0206CD40 030000ea
.loc_0206CD44:
	ldr      r1, [pc, #0x14]          ; 0206CD44 14109fe5
	mov      r0, r5                   ; 0206CD48 0500a0e1
	add      r1, r4, r1               ; 0206CD4C 011084e0
	bl       Sub_020610DC             ; 0206CD50 e1d0ffeb
.loc_0206CD54:
	mov      r0, r6                   ; 0206CD54 0600a0e1
	pop      {r4, r5, r6, pc}         ; 0206CD58 7080bde8
	.word    0xFFFEB7E0          ; 0206CD5C
	.word    0xFFFE90D0          ; 0206CD60


Sub_0206CD64::
; General logic (not yet identified)
; arm at 0x0206CD64, 0x5C bytes
; calls: Sub_020679FC
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 0206CD64 10402de9
	movs     r4, r0                   ; 0206CD68 0040b0e1
	moveq    r0, #0                   ; 0206CD6C 0000a003
	popeq    {r4, pc}                 ; 0206CD70 1080bd08
	cmp      r4, #1                   ; 0206CD74 010054e3
	beq      .loc_0206CD94            ; 0206CD78 0500000a
	cmp      r4, #2                   ; 0206CD7C 020054e3
	beq      .loc_0206CDA0            ; 0206CD80 0600000a
	cmp      r4, #3                   ; 0206CD84 030054e3
	moveq    r0, #6                   ; 0206CD88 0600a003
	subeq    r2, r0, #0x24            ; 0206CD8C 24204002
	b        .loc_0206CDA8            ; 0206CD90 040000ea
.loc_0206CD94:
	mov      r0, #9                   ; 0206CD94 0900a0e3
	sub      r2, r0, #0xa             ; 0206CD98 0a2040e2
	b        .loc_0206CDA8            ; 0206CD9C 010000ea
.loc_0206CDA0:
	mov      r0, #6                   ; 0206CDA0 0600a0e3
	sub      r2, r0, #0x38            ; 0206CDA4 382040e2
.loc_0206CDA8:
	ldr      r1, [pc, #0xc]           ; 0206CDA8 0c109fe5
	add      r1, r2, r1               ; 0206CDAC 011082e0
	bl       Sub_020679FC             ; 0206CDB0 11ebffeb
	mov      r0, r4                   ; 0206CDB4 0400a0e1
	pop      {r4, pc}                 ; 0206CDB8 1080bde8
	.word    0xFFFEB010          ; 0206CDBC


Sub_0206CDC0::
; General logic (not yet identified)
; arm at 0x0206CDC0, 0x60 bytes
; calls: Sub_020679FC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0206CDC0 10402de9
	movs     r4, r0                   ; 0206CDC4 0040b0e1
	moveq    r0, #0                   ; 0206CDC8 0000a003
	popeq    {r4, pc}                 ; 0206CDCC 1080bd08
	cmp      r4, #1                   ; 0206CDD0 010054e3
	beq      .loc_0206CDEC            ; 0206CDD4 0400000a
	cmp      r4, #2                   ; 0206CDD8 020054e3
	beq      .loc_0206CDF4            ; 0206CDDC 0400000a
	cmp      r4, #3                   ; 0206CDE0 030054e3
	beq      .loc_0206CDFC            ; 0206CDE4 0400000a
	b        .loc_0206CE04            ; 0206CDE8 050000ea
.loc_0206CDEC:
	mov      r0, #1                   ; 0206CDEC 0100a0e3
	pop      {r4, pc}                 ; 0206CDF0 1080bde8
.loc_0206CDF4:
	mov      r0, #2                   ; 0206CDF4 0200a0e3
	pop      {r4, pc}                 ; 0206CDF8 1080bde8
.loc_0206CDFC:
	mov      r0, #3                   ; 0206CDFC 0300a0e3
	pop      {r4, pc}                 ; 0206CE00 1080bde8
.loc_0206CE04:
	movs     r0, #6                   ; 0206CE04 0600b0e3
	beq      .loc_0206CE14            ; 0206CE08 0100000a
	ldr      r1, [pc, #8]             ; 0206CE0C 08109fe5
	bl       Sub_020679FC             ; 0206CE10 f9eaffeb
.loc_0206CE14:
	mov      r0, r4                   ; 0206CE14 0400a0e1
	pop      {r4, pc}                 ; 0206CE18 1080bde8
	.word    0xFFFEB007          ; 0206CE1C


Sub_0206CE20::
; General logic (not yet identified)
; arm at 0x0206CE20, 0xA4 bytes
; calls: Sub_020679FC
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0206CE20 10402de9
	movs     r4, r0                   ; 0206CE24 0040b0e1
	moveq    r0, #0                   ; 0206CE28 0000a003
	popeq    {r4, pc}                 ; 0206CE2C 1080bd08
	cmp      r4, #7                   ; 0206CE30 070054e3
	addls    pc, pc, r4, lsl #2       ; 0206CE34 04f18f90
	b        .loc_0206CEA4            ; 0206CE38 190000ea
.loc_0206CE3C:
	b        .loc_0206CEA4            ; 0206CE3C 180000ea
.loc_0206CE40:
	b        .loc_0206CE5C            ; 0206CE40 050000ea
.loc_0206CE44:
	b        .loc_0206CE68            ; 0206CE44 070000ea
.loc_0206CE48:
	b        .loc_0206CE78            ; 0206CE48 0a0000ea
.loc_0206CE4C:
	b        .loc_0206CE84            ; 0206CE4C 0c0000ea
.loc_0206CE50:
	b        .loc_0206CE68            ; 0206CE50 040000ea
.loc_0206CE54:
	b        .loc_0206CE90            ; 0206CE54 0d0000ea
.loc_0206CE58:
	b        .loc_0206CE9C            ; 0206CE58 0f0000ea
.loc_0206CE5C:
	mov      r0, #9                   ; 0206CE5C 0900a0e3
	sub      r2, r0, #0xa             ; 0206CE60 0a2040e2
	b        .loc_0206CEA4            ; 0206CE64 0e0000ea
.loc_0206CE68:
	mov      r0, #0                   ; 0206CE68 0000a0e3
	mov      r2, r0                   ; 0206CE6C 0020a0e1
	mov      r4, r0                   ; 0206CE70 0040a0e1
	b        .loc_0206CEA4            ; 0206CE74 0a0000ea
.loc_0206CE78:
	mov      r0, #6                   ; 0206CE78 0600a0e3
	sub      r2, r0, #0x10            ; 0206CE7C 102040e2
	b        .loc_0206CEA4            ; 0206CE80 070000ea
.loc_0206CE84:
	mov      r0, #6                   ; 0206CE84 0600a0e3
	sub      r2, r0, #0x24            ; 0206CE88 242040e2
	b        .loc_0206CEA4            ; 0206CE8C 040000ea
.loc_0206CE90:
	mov      r0, #6                   ; 0206CE90 0600a0e3
	sub      r2, r0, #0x4c            ; 0206CE94 4c2040e2
	b        .loc_0206CEA4            ; 0206CE98 010000ea
.loc_0206CE9C:
	mov      r0, #6                   ; 0206CE9C 0600a0e3
	sub      r2, r0, #0x56            ; 0206CEA0 562040e2
.loc_0206CEA4:
	cmp      r0, #0                   ; 0206CEA4 000050e3
	beq      .loc_0206CEB8            ; 0206CEA8 0200000a
	ldr      r1, [pc, #0xc]           ; 0206CEAC 0c109fe5
	add      r1, r2, r1               ; 0206CEB0 011082e0
	bl       Sub_020679FC             ; 0206CEB4 d0eaffeb
.loc_0206CEB8:
	mov      r0, r4                   ; 0206CEB8 0400a0e1
	pop      {r4, pc}                 ; 0206CEBC 1080bde8
	.word    0xFFFEAC28          ; 0206CEC0

