; wifi_hw/wifi_hw_02381038.s  0x02381038-0x02382988  (wifi_hw)
; WiFi hardware access. Categories are heuristic.

	.text


WifiHw_02381038::
; Accesses hardware: WiFi hardware
; Uses multiply instructions
; arm at 0x02381038, 0x344 bytes, class: wifi_hw
; calls: WifiHw_0238137C, WifiHw_0238304C, WifiHw_02383318, Thunk_023837F8, WifiHw_02381418, WifiHw_0238342C
; called from 0 known site(s)
	.arm
	push     {r2, r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 02381038 fc472de9
	ldr      r8, [pc, #0x2f8]         ; 0238103C f8829fe5
	ldr      r5, [pc, #0x2f8]         ; 02381040 f8529fe5
	ldr      r0, [r8]                 ; 02381044 000098e5
	mov      r6, #0                   ; 02381048 0060a0e3
	add      sb, r0, #0x344           ; 0238104C d19f80e2
	add      r4, r0, #0x31c           ; 02381050 c74f80e2
	bl       WifiHw_0238137C          ; 02381054 c80000eb
	; HW: WiFi hardware
	ldr      r1, [pc, #0x2e4]         ; 02381058 e4129fe5
	; HW: WiFi hardware
	ldrh     r2, [r1]                 ; 0238105C b020d1e1
	; HW: WiFi hardware
	ldrh     r0, [r1]                 ; 02381060 b000d1e1
	ldrh     r1, [r1]                 ; 02381064 b010d1e1
	add      r0, r2, r0, lsl #8       ; 02381068 000482e0
	bl       #0x1373f7c               ; 0238106C c2cbbfeb
	mov      r7, #1                   ; 02381070 0170a0e3
	strh     r7, [sb, #0x7c]          ; 02381074 bc77c9e1
	ldrh     r0, [r4, #0x1e]          ; 02381078 be01d4e1
	mov      sl, #0x8000              ; 0238107C 02a9a0e3
	lsl      r0, r0, #0x1d            ; 02381080 800ea0e1
	lsr      r0, r0, #0x1f            ; 02381084 a00fa0e1
	cmp      r0, #1                   ; 02381088 010050e3
	ldrheq   r0, [sb, #0x7c]          ; 0238108C bc07d901
	orreq    r0, r0, #0x20            ; 02381090 20008003
	strheq   r0, [sb, #0x7c]          ; 02381094 bc07c901
	ldrh     r0, [r4, #0x18]          ; 02381098 b801d4e1
	; HW: WiFi hardware
	ldr      r4, [pc, #0x2a4]         ; 0238109C a4429fe5
	cmp      r0, #0                   ; 023810A0 000050e3
	ldrhne   r0, [sb, #0x7c]          ; 023810A4 bc07d911
	orrne    r0, r0, #0x10            ; 023810A8 10008013
	strhne   r0, [sb, #0x7c]          ; 023810AC bc07c911
	; HW: WiFi hardware
	ldr      r0, [pc, #0x294]         ; 023810B0 94029fe5
	strh     r6, [sb, #0x12]          ; 023810B4 b261c9e1
	; HW: WiFi hardware
	strh     sl, [r0]                 ; 023810B8 b0a0c0e1
	; HW: WiFi hardware
	strh     r5, [r4]                 ; 023810BC b050c4e1
	; HW: WiFi hardware
	strh     r6, [r0, #-8]            ; 023810C0 b86040e1
	sub      r0, r4, #0x10c           ; 023810C4 430f44e2
	strh     r6, [r0]                 ; 023810C8 b060c0e1
	mov      r0, #0xf                 ; 023810CC 0f00a0e3
	; HW: WiFi hardware
	strh     r0, [r4, #-0xfc]         ; 023810D0 bc0f44e1
	bl       #0x13756dc               ; 023810D4 80d1bfeb
	bl       #0x137dd9c               ; 023810D8 2ff3bfeb
	bl       WifiHw_0238304C          ; 023810DC da0700eb
	bl       WifiHw_02383318          ; 023810E0 8c0800eb
	sub      r0, r4, #0x104           ; 023810E4 410f44e2
	strh     sl, [r0]                 ; 023810E8 b0a0c0e1
	sub      r0, r4, #0x124           ; 023810EC 490f44e2
	strh     r5, [r0]                 ; 023810F0 b050c0e1
	sub      r0, r5, #0xe000          ; 023810F4 0e0a45e2
	; HW: WiFi hardware
	strh     r0, [r4, #0x7a]          ; 023810F8 ba07c4e1
	ldr      r0, [r8]                 ; 023810FC 000098e5
	add      r0, r0, #0x600           ; 02381100 060c80e2
	ldrh     r0, [r0, #0x94]          ; 02381104 b409d0e1
	tst      r0, #8                   ; 02381108 080010e3
	movne    r0, #0x400               ; 0238110C 010ba013
	; HW: WiFi hardware
	strhne   r0, [r4, #0x76]          ; 02381110 b607c411
	; HW: WiFi hardware
	strheq   r6, [r4, #0x76]          ; 02381114 b667c401
	; HW: WiFi hardware
	ldr      r1, [pc, #0x230]         ; 02381118 30129fe5
	; HW: WiFi hardware
	strh     r6, [r1]                 ; 0238111C b060c1e1
	; HW: WiFi hardware
	strh     r6, [r1, #2]             ; 02381120 b260c1e1
	ldrh     r0, [sb, #0xc]           ; 02381124 bc00d9e1
	cmp      r0, #4                   ; 02381128 040050e3
	bhi      .loc_0238130C            ; 0238112C 7600008a
	add      r0, pc, r0, lsl #1       ; 02381130 80008fe0
	ldrh     r0, [r0, #4]             ; 02381134 b400d0e1
	add      pc, pc, r0               ; 02381138 00f08fe0
	.word    0x00300008          ; 0238113C
	.word    0x01700100          ; 02381140
	.word    0x01B201B4          ; 02381144
.loc_02381148:
	mov      r0, #0x3f                ; 02381148 3f00a0e3
	; HW: WiFi hardware
	strh     r0, [r1, #0xa]           ; 0238114C ba00c1e1
	; HW: WiFi hardware
	strh     r5, [r1, #0xc8]          ; 02381150 b85cc1e1
	mov      r0, #8                   ; 02381154 0800a0e3
	; HW: WiFi hardware
	strh     r0, [r1, #0xd8]          ; 02381158 b80dc1e1
	; HW: WiFi hardware
	strh     r6, [r1]                 ; 0238115C b060c1e1
	; HW: WiFi hardware
	strh     r6, [r1, #2]             ; 02381160 b260c1e1
	; HW: WiFi hardware
	strh     r6, [r1, #0xe0]          ; 02381164 b06ec1e1
	; HW: WiFi hardware
	strh     r7, [r1, #-4]            ; 02381168 b47041e1
	b        .loc_0238130C            ; 0238116C 660000ea
.loc_02381170:
	ldr      r2, [pc, #0x1dc]         ; 02381170 dc219fe5
	ldr      r0, [pc, #0x1dc]         ; 02381174 dc019fe5
	; HW: WiFi hardware
	ldr      r8, [pc, #0x1dc]         ; 02381178 dc819fe5
	; HW: WiFi hardware
	strh     r2, [r1, #0xa]           ; 0238117C ba20c1e1
	; HW: WiFi hardware
	strh     r0, [r8]                 ; 02381180 b000c8e1
	rsb      r0, r0, #0x2300          ; 02381184 230c60e2
	; HW: WiFi hardware
	strh     r0, [r8, #-0xde]         ; 02381188 be0d48e1
	mov      r0, #0xd                 ; 0238118C 0d00a0e3
	; HW: WiFi hardware
	strh     r0, [r8, #-0xce]         ; 02381190 be0c48e1
	mov      r0, #0xe000              ; 02381194 0e0aa0e3
	; HW: WiFi hardware
	strh     r0, [r1]                 ; 02381198 b000c1e1
	; HW: WiFi hardware
	strh     r7, [r1, #-4]            ; 0238119C b47041e1
	; HW: WiFi hardware
	ldrh     ip, [r8, #-0xb6]         ; 023811A0 b6cb58e1
	; HW: WiFi hardware
	ldrh     sl, [r8, #-0xb4]         ; 023811A4 b4ab58e1
	add      r5, sp, #0               ; 023811A8 00508de2
	; HW: WiFi hardware
	ldrh     r2, [r8, #-0xb2]         ; 023811AC b22b58e1
	; HW: WiFi hardware
	ldrh     r1, [r8, #-0xb0]         ; 023811B0 b01b58e1
	ldrh     r0, [sb, #0x6e]          ; 023811B4 be06d9e1
	strh     ip, [r5]                 ; 023811B8 b0c0c5e1
	strh     sl, [r5, #2]             ; 023811BC b2a0c5e1
	lsl      r4, r0, #0xa             ; 023811C0 0045a0e1
	strh     r2, [r5, #4]             ; 023811C4 b420c5e1
	strh     r1, [r5, #6]             ; 023811C8 b610c5e1
	ldr      r0, [sp]                 ; 023811CC 00009de5
	ldr      r1, [sp, #4]             ; 023811D0 04109de5
	mov      r3, #0                   ; 023811D4 0030a0e3
	mov      r2, r4                   ; 023811D8 0420a0e1
	bl       Thunk_023837F8           ; 023811DC 850900eb
	adds     r3, r0, r7               ; 023811E0 073090e0
	umull    r2, r0, r3, r4           ; 023811E4 932480e0
	adc      r1, r1, r6               ; 023811E8 0610a1e0
	mla      r0, r1, r4, r0           ; 023811EC 910420e0
	str      r0, [sp, #4]             ; 023811F0 04008de5
	str      r2, [sp]                 ; 023811F4 00208de5
	ldrh     r1, [r5, #6]             ; 023811F8 b610d5e1
	ldrh     r0, [r5]                 ; 023811FC b000d5e1
	; HW: WiFi hardware
	strh     r1, [r8, #-0xb8]         ; 02381200 b81b48e1
	ldrh     r2, [r5, #4]             ; 02381204 b420d5e1
	ldrh     r1, [r5, #2]             ; 02381208 b210d5e1
	; HW: WiFi hardware
	strh     r2, [r8, #-0xba]         ; 0238120C ba2b48e1
	; HW: WiFi hardware
	strh     r1, [r8, #-0xbc]         ; 02381210 bc1b48e1
	orr      r0, r0, #1               ; 02381214 010080e3
	; HW: WiFi hardware
	strh     r0, [r8, #-0xbe]         ; 02381218 be0b48e1
	; HW: WiFi hardware
	strh     r7, [r8, #-0xc6]         ; 0238121C b67c48e1
	; HW: WiFi hardware
	strh     r7, [r8, #-0xc4]         ; 02381220 b47c48e1
	mov      r0, #0x40                ; 02381224 4000a0e3
	bl       WifiHw_02381418          ; 02381228 7a0000eb
	bl       #0x137a2d0               ; 0238122C 27e4bfeb
	sub      r0, r8, #0x100           ; 02381230 010c48e2
	mov      r1, #2                   ; 02381234 0210a0e3
	strh     r1, [r0]                 ; 02381238 b010c0e1
	b        .loc_0238130C            ; 0238123C 320000ea
.loc_02381240:
	ldr      r0, [pc, #0x118]         ; 02381240 18019fe5
	strh     r0, [r1, #0xa]           ; 02381244 ba00c1e1
	; HW: WiFi hardware
	ldr      r0, [r8]                 ; 02381248 000098e5
	add      r0, r0, #0x600           ; 0238124C 060c80e2
	ldrh     r0, [r0, #0x94]          ; 02381250 b409d0e1
	tst      r0, #0x20                ; 02381254 200010e3
	ldrhne   r0, [r1, #0xa]           ; 02381258 ba00d111
	; HW: WiFi hardware
	ldrne    r2, [pc, #0x100]         ; 0238125C 00219f15
	orrne    r0, r0, #0x40            ; 02381260 40008013
	strhne   r0, [r1, #0xa]           ; 02381264 ba00c111
	; HW: WiFi hardware
	ldrhne   r0, [r2]                 ; 02381268 b000d211
	orrne    r0, r0, #0x68            ; 0238126C 68008013
	; HW: WiFi hardware
	strhne   r0, [r2]                 ; 02381270 b000c211
	ldrh     r0, [sb, #0x64]          ; 02381274 b406d9e1
	tst      r0, #1                   ; 02381278 010010e3
	; HW: WiFi hardware
	ldr      r0, [pc, #0xe4]          ; 0238127C e4009fe5
	ldrne    r1, [pc, #0xe4]          ; 02381280 e4109f15
	; HW: WiFi hardware
	strhne   r1, [r0]                 ; 02381284 b010c011
	ldreq    r1, [pc, #0xe0]          ; 02381288 e0109f05
	; HW: WiFi hardware
	strheq   r1, [r0]                 ; 0238128C b010c001
	; HW: WiFi hardware
	ldr      r1, [pc, #0xdc]          ; 02381290 dc109fe5
	mov      r0, #0xb                 ; 02381294 0b00a0e3
	; HW: WiFi hardware
	strh     r0, [r1]                 ; 02381298 b000c1e1
	; HW: WiFi hardware
	strh     r7, [r1, #-0xdc]         ; 0238129C bc7d41e1
	; HW: WiFi hardware
	strh     r7, [r1, #8]             ; 023812A0 b870c1e1
	mov      r0, #0x20                ; 023812A4 2000a0e3
	; HW: WiFi hardware
	strh     r7, [r1, #0xa]           ; 023812A8 ba70c1e1
	b        .loc_02381308            ; 023812AC 150000ea
.loc_023812B0:
	; HW: WiFi hardware
	strh     r5, [r1, #8]             ; 023812B0 b850c1e1
	sub      r0, r5, #0x3fc0          ; 023812B4 ff0d45e2
	; HW: WiFi hardware
	strh     r0, [r1, #0xa]           ; 023812B8 ba00c1e1
	ldrh     r0, [sb, #0x64]          ; 023812BC b406d9e1
	tst      r0, #1                   ; 023812C0 010010e3
	rsbne    r0, r5, #0x10400         ; 023812C4 410b6512
	; HW: WiFi hardware
	strhne   r0, [r1, #0xc8]          ; 023812C8 b80cc111
	; HW: WiFi hardware
	strheq   r7, [r1, #0xc8]          ; 023812CC b87cc101
	; HW: WiFi hardware
	ldr      r1, [pc, #0x9c]          ; 023812D0 9c109fe5
	mov      r0, #0xb                 ; 023812D4 0b00a0e3
	; HW: WiFi hardware
	strh     r0, [r1]                 ; 023812D8 b000c1e1
	; HW: WiFi hardware
	strh     r7, [r1, #-0xdc]         ; 023812DC bc7d41e1
	; HW: WiFi hardware
	strh     r7, [r1, #8]             ; 023812E0 b870c1e1
	; HW: WiFi hardware
	strh     r7, [r1, #0xa]           ; 023812E4 ba70c1e1
	mov      r0, #0x20                ; 023812E8 2000a0e3
	; HW: WiFi hardware
	strh     r6, [r1, #-0x98]         ; 023812EC b86941e1
	b        .loc_02381308            ; 023812F0 040000ea
.loc_023812F4:
	; HW: WiFi hardware
	ldr      r0, [pc, #0x60]          ; 023812F4 60009fe5
	; HW: WiFi hardware
	strh     r6, [r1, #0xa]           ; 023812F8 ba60c1e1
	; HW: WiFi hardware
	strh     r6, [r0]                 ; 023812FC b060c0e1
	; HW: WiFi hardware
	strh     r7, [r1, #-4]            ; 02381300 b47041e1
	mov      r0, #0x20                ; 02381304 2000a0e3
.loc_02381308:
	bl       WifiHw_02381418          ; 02381308 420000eb
.loc_0238130C:
	; HW: WiFi hardware
	ldr      r4, [pc, #0x64]          ; 0238130C 64409fe5
	; HW: WiFi hardware
	strh     r6, [r4]                 ; 02381310 b060c4e1
	bl       #0x13730e8               ; 02381314 73c7bfeb
	mov      r0, #2                   ; 02381318 0200a0e3
	; HW: WiFi hardware
	strh     r0, [r4, #0x66]          ; 0238131C b606c4e1
	ldrh     r1, [sb, #0xe]           ; 02381320 be10d9e1
	cmp      r1, #1                   ; 02381324 010051e3
	bne      .loc_02381330            ; 02381328 0000001a
	bl       #0x1372f20               ; 0238132C fbc6bfeb
.loc_02381330:
	bl       WifiHw_0238342C          ; 02381330 3d0800eb
	pop      {r2, r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 02381334 fc47bde8
	bx       lr                       ; 02381338 1eff2fe1
	.word    0x0380FFF4          ; 0238133C
	.word    0x0000FFFF          ; 02381340
	; HW: WiFi hardware
	.word    0x04808044          ; 02381344
	; HW: WiFi hardware
	.word    0x04808134          ; 02381348
	; HW: WiFi hardware
	.word    0x04808032          ; 0238134C
	; HW: WiFi hardware
	.word    0x04808008          ; 02381350
	.word    0x0000703F          ; 02381354
	.word    0x00001FFF          ; 02381358
	; HW: WiFi hardware
	.word    0x048081AE          ; 0238135C
	.word    0x0000E0BF          ; 02381360
	; HW: WiFi hardware
	.word    0x048081AA          ; 02381364
	; HW: WiFi hardware
	.word    0x048080D0          ; 02381368
	.word    0x00000581          ; 0238136C
	.word    0x00000181          ; 02381370
	; HW: WiFi hardware
	.word    0x048080E0          ; 02381374
	; HW: WiFi hardware
	.word    0x04808048          ; 02381378


WifiHw_0238137C::
; Accesses hardware: WiFi hardware
; arm at 0x0238137C, 0x9C bytes, class: wifi_hw
; calls: Timer_023860DC, WifiHw_02381418
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0238137C 38402de9
	ldr      r4, [pc, #0x80]          ; 02381380 80409fe5
	ldr      r1, [r4]                 ; 02381384 001094e5
	add      r0, r1, #0x20c           ; 02381388 830f81e2
	add      r0, r0, #0x400           ; 0238138C 010b80e2
	add      r5, r1, #0x344           ; 02381390 d15f81e2
	bl       Timer_023860DC           ; 02381394 501300eb
	ldr      r0, [r4]                 ; 02381398 000094e5
	add      r0, r0, #0x238           ; 0238139C 8e0f80e2
	add      r0, r0, #0x400           ; 023813A0 010b80e2
	bl       Timer_023860DC           ; 023813A4 4c1300eb
	mov      r0, #0x20                ; 023813A8 2000a0e3
	bl       WifiHw_02381418          ; 023813AC 190000eb
	mov      r1, #0                   ; 023813B0 0010a0e3
	strh     r1, [r5, #0xa4]          ; 023813B4 b41ac5e1
	; HW: WiFi hardware
	ldr      r0, [pc, #0x4c]          ; 023813B8 4c009fe5
	strh     r1, [r5, #0x12]          ; 023813BC b211c5e1
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 023813C0 b010c0e1
	; HW: WiFi hardware
	strh     r1, [r0, #-0xe]          ; 023813C4 be1040e1
	; HW: WiFi hardware
	strh     r1, [r0, #0xd8]          ; 023813C8 b81dc0e1
	; HW: WiFi hardware
	strh     r1, [r0, #0xd6]          ; 023813CC b61dc0e1
	; HW: WiFi hardware
	strh     r1, [r0, #-0xa]          ; 023813D0 ba1040e1
	; HW: WiFi hardware
	strh     r1, [r0, #-8]            ; 023813D4 b81040e1
	ldrh     r0, [r5, #0xc]           ; 023813D8 bc00d5e1
	cmp      r0, #1                   ; 023813DC 010050e3
	bne      .loc_023813E8            ; 023813E0 0000001a
	bl       #0x137a310               ; 023813E4 c9e3bfeb
.loc_023813E8:
	ldr      r1, [pc, #0x20]          ; 023813E8 20109fe5
	; HW: WiFi hardware
	ldr      r0, [pc, #0x20]          ; 023813EC 20009fe5
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 023813F0 b010c0e1
	; HW: WiFi hardware
	strh     r1, [r0, #8]             ; 023813F4 b810c0e1
	bl       #0x137a050               ; 023813F8 14e3bfeb
	bl       #0x1371f64               ; 023813FC d8c2bfeb
	pop      {r3, r4, r5, lr}         ; 02381400 3840bde8
	bx       lr                       ; 02381404 1eff2fe1
	.word    0x0380FFF4          ; 02381408
	; HW: WiFi hardware
	.word    0x04808012          ; 0238140C
	.word    0x0000FFFF          ; 02381410
	; HW: WiFi hardware
	.word    0x048080AC          ; 02381414


WifiHw_02381418::
; Accesses hardware: WiFi hardware
; arm at 0x02381418, 0xA4 bytes, class: wifi_hw
; calls: Timer_023860DC, WifiHw_0238137C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02381418 38402de9
	ldr      r1, [pc, #0x8c]          ; 0238141C 8c109fe5
	mov      r5, r0                   ; 02381420 0050a0e1
	ldr      r1, [r1]                 ; 02381424 001091e5
	add      r4, r1, #0x344           ; 02381428 d14f81e2
	ldrh     r0, [r4, #8]             ; 0238142C b800d4e1
	cmp      r0, r5                   ; 02381430 050050e1
	beq      .loc_023814A8            ; 02381434 1b00000a
	cmp      r0, #0x40                ; 02381438 400050e3
	bne      .loc_0238144C            ; 0238143C 0200001a
	add      r0, r1, #0x238           ; 02381440 8e0f81e2
	add      r0, r0, #0x400           ; 02381444 010b80e2
	bl       Timer_023860DC           ; 02381448 231300eb
.loc_0238144C:
	cmp      r5, #0                   ; 0238144C 000055e3
	beq      .loc_02381468            ; 02381450 0400000a
	cmp      r5, #0x10                ; 02381454 100055e3
	beq      .loc_02381470            ; 02381458 0400000a
	cmp      r5, #0x40                ; 0238145C 400055e3
	beq      .loc_02381488            ; 02381460 0800000a
	b        .loc_023814A4            ; 02381464 0e0000ea
.loc_02381468:
	bl       #0x1372f60               ; 02381468 bcc6bfeb
	b        .loc_023814A4            ; 0238146C 0c0000ea
.loc_02381470:
	; HW: WiFi hardware
	ldr      r0, [pc, #0x3c]          ; 02381470 3c009fe5
	mov      r1, #0                   ; 02381474 0010a0e3
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 02381478 b010c0e1
	bl       WifiHw_0238137C          ; 0238147C beffffeb
	bl       #0x1372fd8               ; 02381480 d4c6bfeb
	b        .loc_023814A4            ; 02381484 060000ea
.loc_02381488:
	ldrh     r0, [r4, #0xc]           ; 02381488 bc00d4e1
	cmp      r0, #2                   ; 0238148C 020050e3
	bne      .loc_02381498            ; 02381490 0000001a
	bl       #0x1373138               ; 02381494 27c7bfeb
.loc_02381498:
	ldr      r1, [pc, #0x18]          ; 02381498 18109fe5
	mov      r0, #0x64                ; 0238149C 6400a0e3
	bl       #0x1373bf4               ; 023814A0 d3c9bfeb
.loc_023814A4:
	strh     r5, [r4, #8]             ; 023814A4 b850c4e1
.loc_023814A8:
	pop      {r3, r4, r5, lr}         ; 023814A8 3840bde8
	bx       lr                       ; 023814AC 1eff2fe1
	.word    0x0380FFF4          ; 023814B0
	; HW: WiFi hardware
	.word    0x04808040          ; 023814B4
	.word    0x027EB9AC          ; 023814B8


WifiHw_023814BC::
; Accesses hardware: WiFi hardware
; Contains a loop
; arm at 0x023814BC, 0xD4 bytes, class: wifi_hw
; calls: WifiHw_02382400, WifiHw_02382510, WifiHw_02381590, WifiHw_0238161C, WifiHw_023818BC, WifiHw_02381958, WifiHw_02381A64, WifiHw_02381E34 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 023814BC 70402de9
	; HW: WiFi hardware
	ldr      r5, [pc, #0xc0]          ; 023814C0 c0509fe5
	mov      r4, #1                   ; 023814C4 0140a0e3
.loc_023814C8:
	; HW: WiFi hardware
	ldrh     r1, [r5]                 ; 023814C8 b010d5e1
	; HW: WiFi hardware
	ldrh     r0, [r5, #2]             ; 023814CC b200d5e1
	ands     r6, r1, r0               ; 023814D0 006011e0
	beq      .loc_02381570            ; 023814D4 2500000a
	tst      r6, #0x80                ; 023814D8 800016e3
	beq      .loc_023814E4            ; 023814DC 0000000a
	bl       WifiHw_02382400          ; 023814E0 c60300eb
.loc_023814E4:
	tst      r6, #0x40                ; 023814E4 400016e3
	beq      .loc_023814F0            ; 023814E8 0000000a
	bl       WifiHw_02382510          ; 023814EC 070400eb
.loc_023814F0:
	tst      r6, #0x8000              ; 023814F0 020916e3
	beq      .loc_023814FC            ; 023814F4 0000000a
	bl       WifiHw_02381590          ; 023814F8 240000eb
.loc_023814FC:
	tst      r6, #0x4000              ; 023814FC 010916e3
	beq      .loc_02381508            ; 02381500 0000000a
	bl       WifiHw_0238161C          ; 02381504 440000eb
.loc_02381508:
	tst      r6, #0x2000              ; 02381508 020a16e3
	beq      .loc_02381514            ; 0238150C 0000000a
	bl       WifiHw_023818BC          ; 02381510 e90000eb
.loc_02381514:
	tst      r6, #0x800               ; 02381514 020b16e3
	beq      .loc_02381520            ; 02381518 0000000a
	bl       #0x1374a18               ; 0238151C 3dcdbfeb
.loc_02381520:
	tst      r6, #8                   ; 02381520 080016e3
	beq      .loc_0238152C            ; 02381524 0000000a
	bl       WifiHw_02381958          ; 02381528 0a0100eb
.loc_0238152C:
	tst      r6, #4                   ; 0238152C 040016e3
	beq      .loc_02381538            ; 02381530 0000000a
	bl       WifiHw_02381A64          ; 02381534 4a0100eb
.loc_02381538:
	tst      r6, #1                   ; 02381538 010016e3
	beq      .loc_02381544            ; 0238153C 0000000a
	bl       WifiHw_02381E34          ; 02381540 3b0200eb
.loc_02381544:
	tst      r6, #0x30                ; 02381544 300016e3
	beq      .loc_02381550            ; 02381548 0000000a
	bl       WifiHw_02381928          ; 0238154C f50000eb
.loc_02381550:
	tst      r6, #2                   ; 02381550 020016e3
	beq      .loc_0238155C            ; 02381554 0000000a
	bl       WifiHw_02381BE0          ; 02381558 a00100eb
.loc_0238155C:
	tst      r6, #0x1000              ; 0238155C 010a16e3
	beq      .loc_023814C8            ; 02381560 d8ffff0a
	mov      r0, r4                   ; 02381564 0400a0e1
	bl       WifiHw_0238230C          ; 02381568 670300eb
	b        .loc_023814C8            ; 0238156C d5ffffea
.loc_02381570:
	ldr      r1, [pc, #0x14]          ; 02381570 14109fe5
	ldr      r0, [r1]                 ; 02381574 000091e5
	orr      r0, r0, #0x1000000       ; 02381578 010480e3
	str      r0, [r1]                 ; 0238157C 000081e5
	pop      {r4, r5, r6, lr}         ; 02381580 7040bde8
	bx       lr                       ; 02381584 1eff2fe1
	; HW: WiFi hardware
	.word    0x04808010          ; 02381588
	.word    0x0380FFF8          ; 0238158C


WifiHw_02381590::
; Accesses hardware: WiFi hardware
; arm at 0x02381590, 0x8C bytes, class: wifi_hw
; calls: Irq_02380808
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02381590 10402de9
	ldr      r1, [pc, #0x78]          ; 02381594 78109fe5
	; HW: WiFi hardware
	ldr      r0, [pc, #0x78]          ; 02381598 78009fe5
	ldr      r2, [r1]                 ; 0238159C 002091e5
	mov      r1, #0x8000              ; 023815A0 0219a0e3
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 023815A4 b010c0e1
	add      r4, r2, #0x344           ; 023815A8 d14f82e2
	ldrh     r0, [r4, #8]             ; 023815AC b800d4e1
	cmp      r0, #0x40                ; 023815B0 400050e3
	bne      .loc_02381604            ; 023815B4 1200001a
	ldrh     r0, [r4, #0x7e]          ; 023815B8 be07d4e1
	cmp      r0, #0                   ; 023815BC 000050e3
	beq      .loc_02381604            ; 023815C0 0f00000a
	ldrh     r1, [r4, #0x72]          ; 023815C4 b217d4e1
	ldrh     r0, [r4, #0x70]          ; 023815C8 b007d4e1
	cmp      r1, r0                   ; 023815CC 000051e1
	bne      .loc_02381604            ; 023815D0 0b00001a
	ldrh     r0, [r4, #0x80]          ; 023815D4 b008d4e1
	add      r0, r0, #1               ; 023815D8 010080e2
	strh     r0, [r4, #0x80]          ; 023815DC b008c4e1
	ldrh     r1, [r4, #0x80]          ; 023815E0 b018d4e1
	ldrh     r0, [r4, #0x7e]          ; 023815E4 be07d4e1
	cmp      r1, r0                   ; 023815E8 000051e1
	bls      .loc_02381604            ; 023815EC 0400009a
	mov      r2, #0                   ; 023815F0 0020a0e3
	mov      r0, #1                   ; 023815F4 0100a0e3
	mov      r1, #0xd                 ; 023815F8 0d10a0e3
	strh     r2, [r4, #0x80]          ; 023815FC b028c4e1
	bl       Irq_02380808             ; 02381600 80fcffeb
.loc_02381604:
	mov      r0, #1                   ; 02381604 0100a0e3
	strh     r0, [r4, #0x10]          ; 02381608 b001c4e1
	pop      {r4, lr}                 ; 0238160C 1040bde8
	bx       lr                       ; 02381610 1eff2fe1
	.word    0x0380FFF4          ; 02381614
	; HW: WiFi hardware
	.word    0x04808010          ; 02381618


WifiHw_0238161C::
; Accesses hardware: WiFi hardware
; Uses multiply instructions
; Contains a loop
; arm at 0x0238161C, 0x2A0 bytes, class: wifi_hw
; calls: Irq_02382788, Irq_02380808
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0238161C f0472de9
	ldr      r3, [pc, #0x274]         ; 02381620 74329fe5
	; HW: WiFi hardware
	ldr      r4, [pc, #0x274]         ; 02381624 74429fe5
	ldr      r2, [r3]                 ; 02381628 002093e5
	mov      r0, #0x4000              ; 0238162C 0109a0e3
	; HW: WiFi hardware
	strh     r0, [r4]                 ; 02381630 b000c4e1
	add      r5, r2, #0x344           ; 02381634 d15f82e2
	ldrh     r1, [r5, #0xc]           ; 02381638 bc10d5e1
	add      r0, r2, #0x2c            ; 0238163C 2c0082e2
	cmp      r1, #1                   ; 02381640 010051e3
	add      r7, r2, #0x31c           ; 02381644 c77f82e2
	add      r8, r0, #0x400           ; 02381648 018b80e2
	mov      r6, #0                   ; 0238164C 0060a0e3
	beq      .loc_02381668            ; 02381650 0400000a
	cmp      r1, #2                   ; 02381654 020051e3
	beq      .loc_02381718            ; 02381658 2e00000a
	cmp      r1, #3                   ; 0238165C 030051e3
	beq      .loc_02381758            ; 02381660 3c00000a
	b        .loc_02381894            ; 02381664 8a0000ea
.loc_02381668:
	ldr      r1, [r8, #0x80]          ; 02381668 801098e5
	ldrh     r0, [r5, #0x96]          ; 0238166C b609d5e1
	add      r1, r1, #0x24            ; 02381670 241081e2
	add      sb, r1, r0               ; 02381674 009081e0
	ldrh     r6, [r3, #-4]            ; 02381678 b46053e1
	add      r0, sb, #8               ; 0238167C 080089e2
	and      r1, r6, #0xff            ; 02381680 ff1006e2
	bl       #0x1373f34               ; 02381684 2acabfeb
	lsr      r1, r6, #8               ; 02381688 2614a0e1
	add      r0, sb, #9               ; 0238168C 090089e2
	and      r1, r1, #0xff            ; 02381690 ff1001e2
	bl       #0x1373f34               ; 02381694 26cabfeb
	ldrh     r0, [r5, #0xe]           ; 02381698 be00d5e1
	cmp      r0, #1                   ; 0238169C 010050e3
	; HW: WiFi hardware
	addeq    r1, r4, #0x124           ; 023816A0 491f8402
	ldrheq   r2, [r7, #0x20]          ; 023816A4 b022d701
	; HW: WiFi hardware
	ldrheq   r0, [r1]                 ; 023816A8 b000d101
	addeq    r0, r2, r0               ; 023816AC 00008200
	addeq    r0, r0, #1               ; 023816B0 01008002
	; HW: WiFi hardware
	strheq   r0, [r1]                 ; 023816B4 b000c101
	ldr      r0, [pc, #0x1dc]         ; 023816B8 dc019fe5
	; HW: WiFi hardware
	ldr      r1, [pc, #0x1e0]         ; 023816BC e0119fe5
	ldr      r0, [r0]                 ; 023816C0 000090e5
	add      r0, r0, #0x500           ; 023816C4 050c80e2
	ldrh     r3, [r0, #0x32]          ; 023816C8 b233d0e1
	ldrh     r2, [r0, #0x36]          ; 023816CC b623d0e1
	mvn      r3, r3                   ; 023816D0 0330e0e1
	orr      r2, r3, r2               ; 023816D4 022083e1
	strh     r2, [r0, #0x34]          ; 023816D8 b423c0e1
	; HW: WiFi hardware
	ldrh     r0, [r1]                 ; 023816DC b000d1e1
	tst      r0, #0x18                ; 023816E0 180010e3
	bne      .loc_023816F4            ; 023816E4 0200001a
	and      r0, r0, #6               ; 023816E8 060000e2
	cmp      r0, #2                   ; 023816EC 020050e3
	bne      .loc_02381708            ; 023816F0 0400001a
.loc_023816F4:
	ldr      r0, [r8, #0x8c]          ; 023816F4 8c0098e5
	bic      r0, r0, #2               ; 023816F8 0200c0e3
	str      r0, [r8, #0x8c]          ; 023816FC 8c0088e5
	bl       Irq_02382788             ; 02381700 200400eb
	b        .loc_02381894            ; 02381704 620000ea
.loc_02381708:
	ldr      r0, [r8, #0x8c]          ; 02381708 8c0098e5
	orr      r0, r0, #2               ; 0238170C 020080e3
	str      r0, [r8, #0x8c]          ; 02381710 8c0088e5
	b        .loc_02381894            ; 02381714 5e0000ea
.loc_02381718:
	ldrh     r0, [r5, #0x12]          ; 02381718 b201d5e1
	cmp      r0, #0                   ; 0238171C 000050e3
	; HW: WiFi hardware
	addne    r1, r4, #0x124           ; 02381720 491f8412
	ldrhne   r2, [r7, #0x20]          ; 02381724 b022d711
	; HW: WiFi hardware
	ldrhne   r0, [r1]                 ; 02381728 b000d111
	addne    r0, r2, r0               ; 0238172C 00008210
	addne    r0, r0, #1               ; 02381730 01008012
	; HW: WiFi hardware
	strhne   r0, [r1]                 ; 02381734 b000c111
	ldreq    r1, [pc, #0x168]         ; 02381738 68119f05
	; HW: WiFi hardware
	addeq    r0, r4, #0x124           ; 0238173C 490f8402
	; HW: WiFi hardware
	strheq   r1, [r0]                 ; 02381740 b010c001
	ldrh     r0, [r5, #0x1a]          ; 02381744 ba01d5e1
	cmp      r0, #2                   ; 02381748 020050e3
	bne      .loc_02381758            ; 0238174C 0100001a
	mov      r0, #2                   ; 02381750 0200a0e3
	bl       #0x1372f20               ; 02381754 f1c5bfeb
.loc_02381758:
	ldrh     r0, [r5, #8]             ; 02381758 b800d5e1
	cmp      r0, #0x40                ; 0238175C 400050e3
	movne    r1, #1                   ; 02381760 0110a013
	bne      .loc_023817A4            ; 02381764 0e00001a
	ldrh     r0, [r5, #0x72]          ; 02381768 b207d5e1
	mov      r1, #0                   ; 0238176C 0010a0e3
	cmp      r0, #1                   ; 02381770 010050e3
	ldrh     r0, [r5, #0x14]          ; 02381774 b401d5e1
	moveq    r1, #1                   ; 02381778 0110a003
	cmp      r0, #0                   ; 0238177C 000050e3
	beq      .loc_023817A4            ; 02381780 0700000a
	ldrh     r0, [r5, #0x76]          ; 02381784 b607d5e1
	cmp      r0, #1                   ; 02381788 010050e3
	beq      .loc_023817A0            ; 0238178C 0300000a
	cmp      r0, #0                   ; 02381790 000050e3
	ldrheq   r0, [r5, #0x74]          ; 02381794 b407d501
	cmpeq    r0, #1                   ; 02381798 01005003
	bne      .loc_023817A4            ; 0238179C 0000001a
.loc_023817A0:
	mov      r1, #1                   ; 023817A0 0110a0e3
.loc_023817A4:
	cmp      r1, #0                   ; 023817A4 000051e3
	; HW: WiFi hardware
	ldrne    r1, [pc, #0xfc]          ; 023817A8 fc109f15
	; HW: WiFi hardware
	ldreq    r2, [pc, #0xf8]          ; 023817AC f8209f05
	; HW: WiFi hardware
	ldrhne   r0, [r1]                 ; 023817B0 b000d111
	orrne    r0, r0, #1               ; 023817B4 01008013
	; HW: WiFi hardware
	strhne   r0, [r1]                 ; 023817B8 b000c111
	ldreq    r0, [pc, #0xec]          ; 023817BC ec009f05
	; HW: WiFi hardware
	ldrheq   r1, [r2]                 ; 023817C0 b010d201
	andeq    r0, r1, r0               ; 023817C4 00000100
	; HW: WiFi hardware
	strheq   r0, [r2]                 ; 023817C8 b000c201
	; HW: WiFi hardware
	ldr      r1, [pc, #0xe0]          ; 023817CC e0109fe5
	mov      r7, #0                   ; 023817D0 0070a0e3
	; HW: WiFi hardware
	ldrh     r0, [r1]                 ; 023817D4 b000d1e1
	mov      r4, #0xe                 ; 023817D8 0e40a0e3
	cmp      r0, #0xa                 ; 023817DC 0a0050e3
	; HW: WiFi hardware
	strhhi   r6, [r1, #-0xd0]         ; 023817E0 b06d4181
	ldrh     r0, [r5, #0x72]          ; 023817E4 b207d5e1
	mov      sl, #0x14                ; 023817E8 14a0a0e3
	sub      r0, r0, #1               ; 023817EC 010040e2
	strh     r0, [r5, #0x72]          ; 023817F0 b207c5e1
	ldrh     r0, [r5, #0x72]          ; 023817F4 b207d5e1
	cmp      r0, #0                   ; 023817F8 000050e3
	ldrheq   r0, [r5, #0x70]          ; 023817FC b007d501
	strheq   r0, [r5, #0x72]          ; 02381800 b207c501
	ldrh     r1, [r5, #0x76]          ; 02381804 b617d5e1
	sub      r0, r1, #1               ; 02381808 010041e2
	strh     r0, [r5, #0x76]          ; 0238180C b607c5e1
	cmp      r1, #0                   ; 02381810 000051e3
	ldrheq   r0, [r5, #0x74]          ; 02381814 b407d501
	subeq    r0, r0, #1               ; 02381818 01004002
	strheq   r0, [r5, #0x76]          ; 0238181C b607c501
	mov      r5, #2                   ; 02381820 0250a0e3
.loc_02381824:
	mul      r1, r7, sl               ; 02381824 970a01e0
	ldrh     r0, [r8, r1]             ; 02381828 b10098e1
	add      sb, r8, r1               ; 0238182C 019088e0
	cmp      r0, #0                   ; 02381830 000050e3
	beq      .loc_0238187C            ; 02381834 1000000a
	ldr      r0, [sb, #0xc]           ; 02381838 0c0099e5
	ldrh     r1, [r0, #8]             ; 0238183C b810d0e1
	cmp      r1, #0                   ; 02381840 000051e3
	bne      .loc_0238187C            ; 02381844 0c00001a
	bl       #0x1379418               ; 02381848 f2debfeb
	cmp      r0, #0                   ; 0238184C 000050e3
	beq      .loc_0238187C            ; 02381850 0900000a
	mov      r0, r7                   ; 02381854 0700a0e1
	bl       #0x1379e1c               ; 02381858 6fe1bfeb
	ldr      r1, [sb, #8]             ; 0238185C 081099e5
	mov      r0, r6                   ; 02381860 0600a0e1
	strh     r5, [r1]                 ; 02381864 b050c1e1
	mov      r1, r4                   ; 02381868 0410a0e1
	bl       Irq_02380808             ; 0238186C e5fbffeb
	ldrh     r0, [r8, #0xae]          ; 02381870 be0ad8e1
	add      r0, r0, #1               ; 02381874 010080e2
	strh     r0, [r8, #0xae]          ; 02381878 be0ac8e1
.loc_0238187C:
	add      r7, r7, #1               ; 0238187C 017087e2
	cmp      r7, #2                   ; 02381880 020057e3
	blo      .loc_02381824            ; 02381884 e6ffff3a
	; HW: WiFi hardware
	ldr      r0, [pc, #0x28]          ; 02381888 28009fe5
	mov      r1, #0xd                 ; 0238188C 0d10a0e3
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 02381890 b010c0e1
.loc_02381894:
	pop      {r4, r5, r6, r7, r8, sb, sl, lr} ; 02381894 f047bde8
	bx       lr                       ; 02381898 1eff2fe1
	.word    0x0380FFF4          ; 0238189C
	; HW: WiFi hardware
	.word    0x04808010          ; 023818A0
	; HW: WiFi hardware
	.word    0x048080B6          ; 023818A4
	.word    0x0000FFFF          ; 023818A8
	; HW: WiFi hardware
	.word    0x04808038          ; 023818AC
	.word    0x0000FFFE          ; 023818B0
	; HW: WiFi hardware
	.word    0x04808118          ; 023818B4
	; HW: WiFi hardware
	.word    0x048080AE          ; 023818B8


WifiHw_023818BC::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x023818BC, 0x6C bytes, class: wifi_hw
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x5c]          ; 023818BC 5c009fe5
	; HW: WiFi hardware
	ldr      r1, [pc, #0x5c]          ; 023818C0 5c109fe5
	ldr      r2, [r0]                 ; 023818C4 002090e5
	mov      r0, #0x2000              ; 023818C8 020aa0e3
	; HW: WiFi hardware
	strh     r0, [r1]                 ; 023818CC b000c1e1
	mov      r0, #0xd                 ; 023818D0 0d00a0e3
	add      r2, r2, #0x344           ; 023818D4 d12f82e2
	; HW: WiFi hardware
	strh     r0, [r1, #0x9c]          ; 023818D8 bc09c1e1
	ldrh     r0, [r2, #0x1a]          ; 023818DC ba01d2e1
	cmp      r0, #1                   ; 023818E0 010050e3
	moveq    r0, #2                   ; 023818E4 0200a003
	strheq   r0, [r2, #0x1a]          ; 023818E8 ba01c201
	bxeq     lr                       ; 023818EC 1eff2f01
	cmp      r0, #2                   ; 023818F0 020050e3
	moveq    r0, #0                   ; 023818F4 0000a003
	strheq   r0, [r2, #0x1a]          ; 023818F8 ba01c201
	bxeq     lr                       ; 023818FC 1eff2f01
	ldrh     r0, [r2, #0xc]           ; 02381900 bc00d2e1
	cmp      r0, #2                   ; 02381904 020050e3
	bxne     lr                       ; 02381908 1eff2f11
	ldrh     r0, [r2, #8]             ; 0238190C b800d2e1
	cmp      r0, #0x40                ; 02381910 400050e3
	movne    r0, #0                   ; 02381914 0000a013
	; HW: WiFi hardware
	strhne   r0, [r1, #0x38]          ; 02381918 b803c111
	bx       lr                       ; 0238191C 1eff2fe1
	.word    0x0380FFF4          ; 02381920
	; HW: WiFi hardware
	.word    0x04808010          ; 02381924


WifiHw_02381928::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x02381928, 0x30 bytes, class: wifi_hw
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02381928 08402de9
	bl       #0x13733f8               ; 0238192C b1c6bfeb
	; HW: WiFi hardware
	ldr      r1, [pc, #0x18]          ; 02381930 18109fe5
	ldr      r2, [pc, #0x18]          ; 02381934 18209fe5
	sub      r0, r1, #0x19c           ; 02381938 670f41e2
	; HW: WiFi hardware
	strh     r2, [r1]                 ; 0238193C b020c1e1
	mov      r1, #0x30                ; 02381940 3010a0e3
	strh     r1, [r0]                 ; 02381944 b010c0e1
	pop      {r3, lr}                 ; 02381948 0840bde8
	bx       lr                       ; 0238194C 1eff2fe1
	; HW: WiFi hardware
	.word    0x048081AC          ; 02381950
	.word    0x0000FFFF          ; 02381954


WifiHw_02381958::
; Accesses hardware: WiFi hardware
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02381958, 0x10C bytes, class: wifi_hw
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02381958 f8402de9
	; HW: WiFi hardware
	ldr      r1, [pc, #0xf4]          ; 0238195C f4109fe5
	mov      r2, #8                   ; 02381960 0820a0e3
	ldr      r0, [pc, #0xf0]          ; 02381964 f0009fe5
	; HW: WiFi hardware
	strh     r2, [r1]                 ; 02381968 b020c1e1
	ldr      r0, [r0]                 ; 0238196C 000090e5
	add      r0, r0, #0x300           ; 02381970 030c80e2
	ldrh     r0, [r0, #0x3a]          ; 02381974 ba03d0e1
	lsl      r0, r0, #0x1b            ; 02381978 800da0e1
	lsrs     r0, r0, #0x1f            ; 0238197C a00fb0e1
	beq      .loc_023819A0            ; 02381980 0600000a
	; HW: WiFi hardware
	add      r0, r1, #0x18c           ; 02381984 630f81e2
	ldrh     r0, [r0]                 ; 02381988 b000d0e1
	tst      r0, #1                   ; 0238198C 010010e3
	; HW: WiFi hardware
	addeq    r1, r1, #0x280           ; 02381990 0a1d8102
	; HW: WiFi hardware
	ldrheq   r0, [r1]                 ; 02381994 b000d101
	eoreq    r0, r0, #1               ; 02381998 01002002
	; HW: WiFi hardware
	strheq   r0, [r1]                 ; 0238199C b000c101
.loc_023819A0:
	ldr      r0, [pc, #0xb4]          ; 023819A0 b4009fe5
	ldr      r1, [r0]                 ; 023819A4 001090e5
	add      r0, r1, #0x600           ; 023819A8 060c81e2
	ldrh     r0, [r0, #0x94]          ; 023819AC b409d0e1
	tst      r0, #8                   ; 023819B0 080010e3
	beq      .loc_02381A50            ; 023819B4 2500000a
	; HW: WiFi hardware
	ldr      r4, [pc, #0xa0]          ; 023819B8 a0409fe5
	add      r0, r1, #0x2c            ; 023819BC 2c0081e2
	mov      r2, #0                   ; 023819C0 0020a0e3
	add      r1, r1, #0x344           ; 023819C4 d11f81e2
	add      r3, r0, #0x400           ; 023819C8 013b80e2
	mov      r5, r2                   ; 023819CC 0250a0e1
	mov      lr, #0x8000              ; 023819D0 02e9a0e3
	mov      ip, #0x14                ; 023819D4 14c0a0e3
.loc_023819D8:
	mul      r6, r2, ip               ; 023819D8 920c06e0
	ldrh     r0, [r3, r6]             ; 023819DC b60093e1
	add      r6, r3, r6               ; 023819E0 066083e0
	cmp      r0, #0                   ; 023819E4 000050e3
	beq      .loc_02381A44            ; 023819E8 1500000a
	ldr      r0, [r6, #8]             ; 023819EC 080096e5
	ldrh     r6, [r0, #0xc]           ; 023819F0 bc60d0e1
	tst      r6, #0x4000              ; 023819F4 010916e3
	beq      .loc_02381A44            ; 023819F8 1100000a
	ldrh     r6, [r0, #4]             ; 023819FC b460d0e1
	tst      r6, #0xff                ; 02381A00 ff0016e3
	beq      .loc_02381A44            ; 02381A04 0e00000a
	ldrh     r6, [r0, #0xa]           ; 02381A08 ba60d0e1
	add      r7, r0, #0xc             ; 02381A0C 0c7080e2
	add      r6, r7, r6               ; 02381A10 066087e0
	sub      r6, r6, #7               ; 02381A14 076046e2
	bic      r7, r6, #1               ; 02381A18 0170c6e3
	ldrh     r6, [r7]                 ; 02381A1C b060d7e1
	cmp      r6, #0                   ; 02381A20 000056e3
	ldrheq   r6, [r7, #2]             ; 02381A24 b260d701
	cmpeq    r6, #0                   ; 02381A28 00005603
	strheq   r5, [r0, #4]             ; 02381A2C b450c001
	; HW: WiFi hardware
	strheq   r5, [r4]                 ; 02381A30 b050c401
	; HW: WiFi hardware
	strheq   lr, [r4]                 ; 02381A34 b0e0c401
	ldrheq   r0, [r1, #0xba]          ; 02381A38 ba0bd101
	addeq    r0, r0, #1               ; 02381A3C 01008002
	strheq   r0, [r1, #0xba]          ; 02381A40 ba0bc101
.loc_02381A44:
	add      r2, r2, #1               ; 02381A44 012082e2
	cmp      r2, #3                   ; 02381A48 030052e3
	blo      .loc_023819D8            ; 02381A4C e1ffff3a
.loc_02381A50:
	pop      {r3, r4, r5, r6, r7, lr} ; 02381A50 f840bde8
	bx       lr                       ; 02381A54 1eff2fe1
	; HW: WiFi hardware
	.word    0x04808010          ; 02381A58
	.word    0x0380FFF4          ; 02381A5C
	; HW: WiFi hardware
	.word    0x04808032          ; 02381A60


WifiHw_02381A64::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x02381A64, 0x17C bytes, class: wifi_hw
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02381A64 08402de9
	ldr      r0, [pc, #0x154]         ; 02381A68 54019fe5
	; HW: WiFi hardware
	ldr      lr, [pc, #0x154]         ; 02381A6C 54e19fe5
	ldr      r3, [r0]                 ; 02381A70 003090e5
	mov      r1, #4                   ; 02381A74 0410a0e3
	; HW: WiFi hardware
	strh     r1, [lr]                 ; 02381A78 b010cee1
	ldr      r1, [r0]                 ; 02381A7C 001090e5
	; HW: WiFi hardware
	add      r2, lr, #0x198           ; 02381A80 662f8ee2
	add      r1, r1, #0x600           ; 02381A84 061c81e2
	ldrh     ip, [r1, #0x94]          ; 02381A88 b4c9d1e1
	add      r1, r3, #0xdc            ; 02381A8C dc1083e2
	add      r3, r3, #0x2c            ; 02381A90 2c3083e2
	ldrh     r2, [r2]                 ; 02381A94 b020d2e1
	tst      ip, #8                   ; 02381A98 08001ce3
	add      r1, r1, #0x400           ; 02381A9C 011b81e2
	add      ip, r3, #0x400           ; 02381AA0 01cb83e2
	beq      .loc_02381B58            ; 02381AA4 2b00000a
	tst      r2, #0x400               ; 02381AA8 010b12e3
	beq      .loc_02381B58            ; 02381AAC 2900000a
	ldrh     lr, [lr, #0xa0]          ; 02381AB0 b0eadee1
	tst      lr, #1                   ; 02381AB4 01001ee3
	beq      .loc_02381AC8            ; 02381AB8 0200000a
	ldrh     r3, [ip]                 ; 02381ABC b030dce1
	cmp      r3, #0                   ; 02381AC0 000053e3
	bne      .loc_02381B18            ; 02381AC4 1300001a
.loc_02381AC8:
	tst      lr, #4                   ; 02381AC8 04001ee3
	beq      .loc_02381ADC            ; 02381ACC 0200000a
	ldrh     r3, [ip, #0x14]          ; 02381AD0 b431dce1
	cmp      r3, #0                   ; 02381AD4 000053e3
	bne      .loc_02381B18            ; 02381AD8 0e00001a
.loc_02381ADC:
	tst      lr, #8                   ; 02381ADC 08001ee3
	beq      .loc_02381AF0            ; 02381AE0 0200000a
	ldrh     r3, [ip, #0x28]          ; 02381AE4 b832dce1
	cmp      r3, #0                   ; 02381AE8 000053e3
	bne      .loc_02381B18            ; 02381AEC 0900001a
.loc_02381AF0:
	; HW: WiFi hardware
	ldr      r3, [pc, #0xd4]          ; 02381AF0 d4309fe5
	ldrh     r3, [r3]                 ; 02381AF4 b030d3e1
	tst      r3, #1                   ; 02381AF8 010013e3
	; HW: WiFi hardware
	ldreq    ip, [pc, #0xcc]          ; 02381AFC ccc09f05
	moveq    lr, #0                   ; 02381B00 00e0a003
	; HW: WiFi hardware
	strheq   lr, [ip]                 ; 02381B04 b0e0cc01
	moveq    r3, #0x8000              ; 02381B08 0239a003
	; HW: WiFi hardware
	strheq   r3, [ip]                 ; 02381B0C b030cc01
	strheq   lr, [r1, #2]             ; 02381B10 b2e0c101
	beq      .loc_02381B58            ; 02381B14 0f00000a
.loc_02381B18:
	ldrh     ip, [r1, #2]             ; 02381B18 b2c0d1e1
	add      r3, ip, #1               ; 02381B1C 01308ce2
	strh     r3, [r1, #2]             ; 02381B20 b230c1e1
	cmp      ip, #0xc                 ; 02381B24 0c005ce3
	bls      .loc_02381B58            ; 02381B28 0a00009a
	; HW: WiFi hardware
	ldr      r3, [pc, #0x9c]          ; 02381B2C 9c309fe5
	mov      ip, #0                   ; 02381B30 00c0a0e3
	strh     ip, [r1, #2]             ; 02381B34 b2c0c1e1
	; HW: WiFi hardware
	strh     ip, [r3]                 ; 02381B38 b0c0c3e1
	mov      r1, #0x8000              ; 02381B3C 0219a0e3
	; HW: WiFi hardware
	strh     r1, [r3]                 ; 02381B40 b010c3e1
	ldr      r1, [r0]                 ; 02381B44 001090e5
	add      r1, r1, #0x300           ; 02381B48 031c81e2
	ldrh     r3, [r1, #0xfe]          ; 02381B4C be3fd1e1
	add      r3, r3, #1               ; 02381B50 013083e2
	strh     r3, [r1, #0xfe]          ; 02381B54 be3fc1e1
.loc_02381B58:
	ldr      r0, [r0]                 ; 02381B58 000090e5
	add      r0, r0, #0x600           ; 02381B5C 060c80e2
	ldrh     r0, [r0, #0x94]          ; 02381B60 b409d0e1
	tst      r0, #1                   ; 02381B64 010010e3
	beq      .loc_02381BBC            ; 02381B68 1300000a
	tst      r2, #0x60                ; 02381B6C 600012e3
	beq      .loc_02381BBC            ; 02381B70 1100000a
	; HW: WiFi hardware
	ldr      r2, [pc, #0x58]          ; 02381B74 58209fe5
	; HW: WiFi hardware
	ldrh     r1, [r2]                 ; 02381B78 b010d2e1
	; HW: WiFi hardware
	ldrh     r0, [r2, #-2]            ; 02381B7C b20052e1
	sub      r0, r0, #0x4000          ; 02381B80 010940e2
	add      r0, r0, r0, lsr #31      ; 02381B84 a00f80e0
	cmp      r1, r0, asr #1           ; 02381B88 c00051e1
	bge      .loc_02381BA4            ; 02381B8C 040000aa
	; HW: WiFi hardware
	ldrh     r0, [r2, #-4]            ; 02381B90 b40052e1
	sub      r0, r0, #0x4000          ; 02381B94 010940e2
	add      r0, r0, r0, lsr #31      ; 02381B98 a00f80e0
	cmp      r1, r0, asr #1           ; 02381B9C c00051e1
	bge      .loc_02381BB8            ; 02381BA0 040000aa
.loc_02381BA4:
	; HW: WiFi hardware
	ldr      r2, [pc, #0x2c]          ; 02381BA4 2c209fe5
	ldr      r0, [pc, #0x2c]          ; 02381BA8 2c009fe5
	; HW: WiFi hardware
	ldrh     r1, [r2]                 ; 02381BAC b010d2e1
	; HW: WiFi hardware
	strh     r1, [r2, #-4]            ; 02381BB0 b41042e1
	; HW: WiFi hardware
	strh     r0, [r2, #-0x2a]         ; 02381BB4 ba0242e1
.loc_02381BB8:
	bl       #0x1374188               ; 02381BB8 72c9bfeb
.loc_02381BBC:
	pop      {r3, lr}                 ; 02381BBC 0840bde8
	bx       lr                       ; 02381BC0 1eff2fe1
	.word    0x0380FFF4          ; 02381BC4
	; HW: WiFi hardware
	.word    0x04808010          ; 02381BC8
	; HW: WiFi hardware
	.word    0x0480819C          ; 02381BCC
	; HW: WiFi hardware
	.word    0x04808032          ; 02381BD0
	; HW: WiFi hardware
	.word    0x04808054          ; 02381BD4
	; HW: WiFi hardware
	.word    0x0480805A          ; 02381BD8
	.word    0x00008001          ; 02381BDC


WifiHw_02381BE0::
; Accesses hardware: WiFi hardware
; Contains a loop
; arm at 0x02381BE0, 0x254 bytes, class: wifi_hw
; calls: Irq_02382788, Irq_02380808, WifiHw_0238230C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02381BE0 f0412de9
	ldr      r6, [pc, #0x228]         ; 02381BE4 28629fe5
	; HW: WiFi hardware
	ldr      r0, [pc, #0x228]         ; 02381BE8 28029fe5
	ldr      r1, [r6]                 ; 02381BEC 001096e5
	mov      r5, #2                   ; 02381BF0 0250a0e3
	; HW: WiFi hardware
	strh     r5, [r0]                 ; 02381BF4 b050c0e1
	ldr      r2, [r6]                 ; 02381BF8 002096e5
	add      r1, r1, #0x2c            ; 02381BFC 2c1081e2
	add      r2, r2, #0x300           ; 02381C00 032c82e2
	ldrh     r2, [r2, #0x4c]          ; 02381C04 bc24d2e1
	add      r7, r1, #0x400           ; 02381C08 017b81e2
	cmp      r2, #0x12                ; 02381C0C 120052e3
	mov      r4, #0                   ; 02381C10 0040a0e3
	bne      .loc_02381C20            ; 02381C14 0100001a
	bl       #0x1378698               ; 02381C18 9edabfeb
	b        .loc_02381E0C            ; 02381C1C 7a0000ea
.loc_02381C20:
	; HW: WiFi hardware
	ldrh     r1, [r0, #0xa8]          ; 02381C20 b81ad0e1
	and      r8, r1, #0xf00           ; 02381C24 0f8c01e2
	cmp      r8, #0x300               ; 02381C28 030c58e3
	beq      .loc_02381C44            ; 02381C2C 0400000a
	cmp      r8, #0x800               ; 02381C30 020b58e3
	beq      .loc_02381C74            ; 02381C34 0e00000a
	cmp      r8, #0xb00               ; 02381C38 0b0c58e3
	beq      .loc_02381CB0            ; 02381C3C 1b00000a
	b        .loc_02381DA0            ; 02381C40 560000ea
.loc_02381C44:
	ldr      r0, [r7, #0x8c]          ; 02381C44 8c0097e5
	tst      r0, #2                   ; 02381C48 020010e3
	beq      .loc_02381C54            ; 02381C4C 0000000a
	bl       Irq_02382788             ; 02381C50 cc0200eb
.loc_02381C54:
	ldr      r3, [r6]                 ; 02381C54 003096e5
	mov      r0, #0                   ; 02381C58 0000a0e3
	ldr      r2, [r3, #0x55c]         ; 02381C5C 5c2593e5
	mov      r1, #8                   ; 02381C60 0810a0e3
	add      r2, r2, #1               ; 02381C64 012082e2
	str      r2, [r3, #0x55c]         ; 02381C68 5c2583e5
	bl       Irq_02380808             ; 02381C6C e5faffeb
	b        .loc_02381DA0            ; 02381C70 4a0000ea
.loc_02381C74:
	ldr      r1, [r7, #0x44]          ; 02381C74 441097e5
	ldrh     r2, [r7, #0x9e]          ; 02381C78 be29d7e1
	ldrh     r1, [r1, #4]             ; 02381C7C b410d1e1
	and      r1, r1, #0xff            ; 02381C80 ff1001e2
	lsl      r1, r1, #0x10            ; 02381C84 0118a0e1
	cmp      r2, r1, lsr #16          ; 02381C88 210852e1
	strhls   r5, [r0, #0x9c]          ; 02381C8C bc59c091
	ldrhls   r0, [r7, #0xa8]          ; 02381C90 b80ad791
	addls    r0, r0, #1               ; 02381C94 01008092
	strhls   r0, [r7, #0xa8]          ; 02381C98 b80ac791
	ldr      r1, [r7, #0x90]          ; 02381C9C 901097e5
	ldrh     r0, [r1, #0x18]          ; 02381CA0 b801d1e1
	add      r0, r0, #1               ; 02381CA4 010080e2
	strh     r0, [r1, #0x18]          ; 02381CA8 b801c1e1
	b        .loc_02381DA0            ; 02381CAC 3b0000ea
.loc_02381CB0:
	ldr      r3, [pc, #0x164]         ; 02381CB0 64319fe5
	; HW: WiFi hardware
	ldr      r2, [pc, #0x164]         ; 02381CB4 64219fe5
	; HW: WiFi hardware
	ldr      r1, [pc, #0x164]         ; 02381CB8 64119fe5
	; HW: WiFi hardware
	strh     r3, [r2]                 ; 02381CBC b030c2e1
	; HW: WiFi hardware
	strh     r3, [r2, #2]             ; 02381CC0 b230c2e1
	add      r0, r0, #0x23c           ; 02381CC4 8f0f80e2
	strh     r3, [r0]                 ; 02381CC8 b030c0e1
	; HW: WiFi hardware
	strh     r3, [r1]                 ; 02381CCC b030c1e1
	ldrh     r0, [r7, #0x3c]          ; 02381CD0 bc03d7e1
	cmp      r0, #0                   ; 02381CD4 000050e3
	beq      .loc_02381D04            ; 02381CD8 0900000a
	ldr      r1, [r7, #0x44]          ; 02381CDC 441097e5
	ldrh     r0, [r1, #0x22]          ; 02381CE0 b202d1e1
	cmp      r0, r3                   ; 02381CE4 030050e1
	bne      .loc_02381D04            ; 02381CE8 0500001a
	ldrh     r0, [r1, #4]             ; 02381CEC b400d1e1
	cmp      r0, #0                   ; 02381CF0 000050e3
	strhne   r4, [r1, #4]             ; 02381CF4 b440c111
	ldrhne   r1, [r7, #0x98]          ; 02381CF8 b819d711
	ldrne    r0, [r7, #0x44]          ; 02381CFC 44009715
	strhne   r1, [r0, #2]             ; 02381D00 b210c011
.loc_02381D04:
	ldr      r0, [r7, #0x44]          ; 02381D04 440097e5
	ldr      r2, [r7, #0x90]          ; 02381D08 902097e5
	ldrh     r1, [r0, #2]             ; 02381D0C b210d0e1
	ldrh     r0, [r7, #0x98]          ; 02381D10 b809d7e1
	cmp      r1, #1                   ; 02381D14 010051e3
	add      r2, r2, #0x1a            ; 02381D18 1a2082e2
	bls      .loc_02381D50            ; 02381D1C 0b00009a
	ldr      r3, [r6]                 ; 02381D20 003096e5
	add      r3, r3, #0x300           ; 02381D24 033c83e2
	ldrh     r3, [r3, #0x3a]          ; 02381D28 ba33d3e1
	lsl      r3, r3, #0x1b            ; 02381D2C 833da0e1
	lsrs     r3, r3, #0x1f            ; 02381D30 a33fb0e1
	beq      .loc_02381D50            ; 02381D34 0500000a
	; HW: WiFi hardware
	ldr      ip, [pc, #0xe8]          ; 02381D38 e8c09fe5
	; HW: WiFi hardware
	ldrh     r3, [ip]                 ; 02381D3C b030dce1
	tst      r3, #1                   ; 02381D40 010013e3
	; HW: WiFi hardware
	ldrheq   r3, [ip, #0xf4]          ; 02381D44 b43fdc01
	eoreq    r3, r3, #1               ; 02381D48 01302302
	; HW: WiFi hardware
	strheq   r3, [ip, #0xf4]          ; 02381D4C b43fcc01
.loc_02381D50:
	ldr      r3, [r6]                 ; 02381D50 003096e5
	add      r3, r3, #0x600           ; 02381D54 063c83e2
	ldrh     r3, [r3, #0x94]          ; 02381D58 b439d3e1
	tst      r3, #0x40                ; 02381D5C 400013e3
	beq      .loc_02381DA0            ; 02381D60 0e00000a
	b        .loc_02381D98            ; 02381D64 0b0000ea
.loc_02381D68:
	lsl      r1, r1, #0xf             ; 02381D68 8117a0e1
	lsr      r1, r1, #0x10            ; 02381D6C 2118a0e1
	tst      r1, #1                   ; 02381D70 010011e3
	ldrhne   r3, [r2, #6]             ; 02381D74 b630d211
	lsl      r0, r0, #0xf             ; 02381D78 8007a0e1
	addne    r3, r3, #1               ; 02381D7C 01308312
	lsr      r0, r0, #0x10            ; 02381D80 2008a0e1
	strhne   r3, [r2, #6]             ; 02381D84 b630c211
	tst      r0, #1                   ; 02381D88 010010e3
	ldrne    r3, [r7, #0x90]          ; 02381D8C 90309715
	ldrhne   r3, [r3, #0x16]          ; 02381D90 b631d311
	addne    r2, r2, r3               ; 02381D94 03208210
.loc_02381D98:
	cmp      r1, #1                   ; 02381D98 010051e3
	bhi      .loc_02381D68            ; 02381D9C f1ffff8a
.loc_02381DA0:
	cmp      r8, #0x800               ; 02381DA0 020b58e3
	beq      .loc_02381E00            ; 02381DA4 1500000a
	; HW: WiFi hardware
	ldr      r1, [pc, #0x7c]          ; 02381DA8 7c109fe5
	; HW: WiFi hardware
	ldrh     r0, [r1]                 ; 02381DAC b000d1e1
	tst      r0, #2                   ; 02381DB0 020010e3
	bne      .loc_02381E00            ; 02381DB4 1100001a
	ldrh     r0, [r7, #0x3c]          ; 02381DB8 bc03d7e1
	cmp      r0, #0                   ; 02381DBC 000050e3
	beq      .loc_02381DF8            ; 02381DC0 0c00000a
	mov      r0, #2                   ; 02381DC4 0200a0e3
	; HW: WiFi hardware
	strh     r0, [r1, #4]             ; 02381DC8 b400c1e1
	; HW: WiFi hardware
	strh     r4, [r1, #-0x68]         ; 02381DCC b84641e1
	ldrh     r1, [r1, #-0xa0]         ; 02381DD0 b01a51e1
	tst      r1, #0x1000              ; 02381DD4 010a11e3
	ldrhne   r0, [r7, #0xac]          ; 02381DD8 bc0ad711
	addne    r0, r0, #1               ; 02381DDC 01008012
	strhne   r0, [r7, #0xac]          ; 02381DE0 bc0ac711
	bne      .loc_02381DEC            ; 02381DE4 0000001a
	bl       WifiHw_0238230C          ; 02381DE8 470100eb
.loc_02381DEC:
	ldrh     r0, [r7, #0xaa]          ; 02381DEC ba0ad7e1
	add      r0, r0, #1               ; 02381DF0 010080e2
	strh     r0, [r7, #0xaa]          ; 02381DF4 ba0ac7e1
.loc_02381DF8:
	; HW: WiFi hardware
	ldr      r0, [pc, #0x30]          ; 02381DF8 30009fe5
	; HW: WiFi hardware
	strh     r5, [r0]                 ; 02381DFC b050c0e1
.loc_02381E00:
	mov      r0, #0                   ; 02381E00 0000a0e3
	mov      r1, #0xe                 ; 02381E04 0e10a0e3
	bl       Irq_02380808             ; 02381E08 7efaffeb
.loc_02381E0C:
	pop      {r4, r5, r6, r7, r8, lr} ; 02381E0C f041bde8
	bx       lr                       ; 02381E10 1eff2fe1
	.word    0x0380FFF4          ; 02381E14
	; HW: WiFi hardware
	.word    0x04808010          ; 02381E18
	.word    0x0000FFFF          ; 02381E1C
	; HW: WiFi hardware
	.word    0x04805F70          ; 02381E20
	; HW: WiFi hardware
	.word    0x0480824E          ; 02381E24
	; HW: WiFi hardware
	.word    0x0480819C          ; 02381E28
	; HW: WiFi hardware
	.word    0x048080B0          ; 02381E2C
	; HW: WiFi hardware
	.word    0x048080AE          ; 02381E30


WifiHw_02381E34::
; Accesses hardware: WiFi hardware
; Uses multiply instructions
; Contains a loop
; arm at 0x02381E34, 0x4D8 bytes, class: wifi_hw
; calls: WifiHw_023828B4, Timer_023860DC, Thunk_023837F8, Timer_02385FF8, Sub_023828DC, Irq_02380808
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02381E34 f04f2de9
	sub      sp, sp, #0x3c            ; 02381E38 3cd04de2
	ldr      r0, [pc, #0x49c]         ; 02381E3C 9c049fe5
	; HW: WiFi hardware
	ldr      r2, [pc, #0x49c]         ; 02381E40 9c249fe5
	ldr      r3, [r0]                 ; 02381E44 003090e5
	mov      r1, #1                   ; 02381E48 0110a0e3
	add      r0, r3, #0x600           ; 02381E4C 060c83e2
	ldrh     r4, [r0, #0x94]          ; 02381E50 b449d0e1
	add      r6, r3, #0x344           ; 02381E54 d16f83e2
	; HW: WiFi hardware
	strh     r1, [r2]                 ; 02381E58 b010c2e1
	ldrh     r1, [r6, #0xc]           ; 02381E5C bc10d6e1
	add      r0, r3, #0xdc            ; 02381E60 dc0083e2
	cmp      r1, #0                   ; 02381E64 000051e3
	add      r7, r0, #0x400           ; 02381E68 017b80e2
	; HW: WiFi hardware
	ldrheq   r0, [r2, #0x44]          ; 02381E6C b404d201
	and      r4, r4, #1               ; 02381E70 014004e2
	; HW: WiFi hardware
	strheq   r0, [r2, #0x4a]          ; 02381E74 ba04c201
	; HW: WiFi hardware
	ldr      r0, [pc, #0x468]         ; 02381E78 68049fe5
	sub      r0, r0, #4               ; 02381E7C 040040e2
	str      r0, [sp, #0x24]          ; 02381E80 24008de5
	; HW: WiFi hardware
	ldr      r0, [pc, #0x45c]         ; 02381E84 5c049fe5
	sub      fp, r0, #0x70            ; 02381E88 70b040e2
	; HW: WiFi hardware
	add      r0, r0, #0x1b4           ; 02381E8C 6d0f80e2
	str      r0, [sp, #0x28]          ; 02381E90 28008de5
	; HW: WiFi hardware
	ldr      r0, [pc, #0x450]         ; 02381E94 50049fe5
	sub      r0, r0, #0x154           ; 02381E98 550f40e2
	str      r0, [sp, #0x14]          ; 02381E9C 14008de5
	; HW: WiFi hardware
	ldr      r0, [pc, #0x440]         ; 02381EA0 40049fe5
	sub      r0, r0, #0x44            ; 02381EA4 440040e2
	str      r0, [sp, #0x10]          ; 02381EA8 10008de5
	ldr      r0, [pc, #0x43c]         ; 02381EAC 3c049fe5
	sub      r0, r0, #0x29            ; 02381EB0 290040e2
	str      r0, [sp, #0x2c]          ; 02381EB4 2c008de5
	ldr      r0, [pc, #0x430]         ; 02381EB8 30049fe5
	add      r0, r0, #0x3d            ; 02381EBC 3d0080e2
	str      r0, [sp, #0x30]          ; 02381EC0 30008de5
	; HW: WiFi hardware
	ldr      r0, [pc, #0x428]         ; 02381EC4 28049fe5
	sub      r0, r0, #0x24            ; 02381EC8 240040e2
	str      r0, [sp, #0x34]          ; 02381ECC 34008de5
	ldr      r0, [pc, #0x418]         ; 02381ED0 18049fe5
	add      r0, r0, #0x710           ; 02381ED4 710e80e2
	str      r0, [sp, #0x38]          ; 02381ED8 38008de5
.loc_02381EDC:
	ldr      r0, [sp, #0x10]          ; 02381EDC 10009de5
	ldrh     sb, [r7, #4]             ; 02381EE0 b490d7e1
	ldrh     sl, [r0]                 ; 02381EE4 b0a0d0e1
	cmp      sb, sl                   ; 02381EE8 0a0059e1
	beq      .loc_02382268            ; 02381EEC dd00000a
	; HW: WiFi hardware
	ldr      r0, [pc, #0x3f0]         ; 02381EF0 f0039fe5
	ldr      r1, [sp, #0x14]          ; 02381EF4 14109de5
	ldrh     r0, [r0, #0x60]          ; 02381EF8 b006d0e1
	ldrh     r3, [r1]                 ; 02381EFC b030d1e1
	; HW: WiFi hardware
	ldr      r1, [pc, #0x3e0]         ; 02381F00 e0139fe5
	; HW: WiFi hardware
	ldrh     r2, [r1, #0x60]          ; 02381F04 b026d1e1
	ldr      r1, [sp, #0x14]          ; 02381F08 14109de5
	cmp      r0, r2                   ; 02381F0C 020050e1
	ldrh     r1, [r1]                 ; 02381F10 b010d1e1
	lslhi    r0, r1, #0xc             ; 02381F14 0106a081
	orrhi    r0, r0, r2, lsr #4       ; 02381F18 22028081
	strhi    r0, [sp, #4]             ; 02381F1C 04008d85
	lslls    r1, r3, #0xc             ; 02381F20 0316a091
	orrls    r0, r1, r0, lsr #4       ; 02381F24 20028191
	strls    r0, [sp, #4]             ; 02381F28 04008d95
	ldr      r0, [sp, #0x2c]          ; 02381F2C 2c009de5
	cmp      sb, r0                   ; 02381F30 000059e1
	blo      .loc_02381F48            ; 02381F34 0300003a
	ldr      r0, [pc, #0x3b0]         ; 02381F38 b0039fe5
	cmp      sb, r0                   ; 02381F3C 000059e1
	bhi      .loc_02381F48            ; 02381F40 0000008a
	bl       #0x13733f8               ; 02381F44 2bc5bfeb
.loc_02381F48:
	lsl      r0, sb, #1               ; 02381F48 8900a0e1
	str      r0, [sp, #0x18]          ; 02381F4C 18008de5
	add      r0, r0, #0x4000          ; 02381F50 010980e2
	add      r8, r0, #0x4800000       ; 02381F54 128580e2
	add      r0, r8, #2               ; 02381F58 020088e2
	bl       WifiHw_023828B4          ; 02381F5C 540200eb
	mov      r5, r0                   ; 02381F60 0050a0e1
	add      r0, r5, #2               ; 02381F64 020085e2
	bl       WifiHw_023828B4          ; 02381F68 510200eb
	str      r0, [sp, #0x1c]          ; 02381F6C 1c008de5
	add      r0, r0, #4               ; 02381F70 040080e2
	bl       WifiHw_023828B4          ; 02381F74 4e0200eb
	str      r0, [sp, #0x20]          ; 02381F78 20008de5
	add      r0, r8, #0xe             ; 02381F7C 0e0088e2
	bl       WifiHw_023828B4          ; 02381F80 4b0200eb
	str      r0, [sp, #0xc]           ; 02381F84 0c008de5
	ldr      r0, [sp, #0x18]          ; 02381F88 18009de5
	ldrh     r1, [r5]                 ; 02381F8C b010d5e1
	add      r0, r0, #0x4800000       ; 02381F90 120580e2
	add      r2, r0, #0x4000          ; 02381F94 012980e2
	lsl      r1, r1, #1               ; 02381F98 8110a0e1
	and      r1, r1, #0x400           ; 02381F9C 011b01e2
	ldrh     r0, [r2]                 ; 02381FA0 b000d2e1
	lsl      r1, r1, #0x10            ; 02381FA4 0118a0e1
	orr      r0, r0, r1, lsr #16      ; 02381FA8 210880e1
	strh     r0, [r2]                 ; 02381FAC b000c2e1
	ldr      r1, [sp, #4]             ; 02381FB0 04109de5
	ldr      r0, [sp, #0x1c]          ; 02381FB4 1c009de5
	strh     r1, [r0]                 ; 02381FB8 b010c0e1
	ldr      r0, [sp, #0x20]          ; 02381FBC 20009de5
	ldrh     r1, [r0]                 ; 02381FC0 b010d0e1
	add      r0, r1, sb, lsl #1       ; 02381FC4 890081e0
	add      r0, r0, #0xf             ; 02381FC8 0f0080e2
	lsr      r0, r0, #2               ; 02381FCC 2001a0e1
	lsl      sb, r0, #1               ; 02381FD0 8090a0e1
	cmp      sb, #0xfb0               ; 02381FD4 fb0e59e3
	ldrhhs   r0, [r6, #0x9a]          ; 02381FD8 ba09d621
	subhs    sb, sb, r0, lsr #1       ; 02381FDC a0904920
	ldr      r0, [sp, #0x30]          ; 02381FE0 30009de5
	cmp      r1, r0                   ; 02381FE4 000051e1
	ldrhi    r0, [pc, #0x308]         ; 02381FE8 08039f85
	movhi    sb, sl                   ; 02381FEC 0a90a081
	strhhi   r0, [r8]                 ; 02381FF0 b000c881
	ldrhhi   r0, [r6, #0xb4]          ; 02381FF4 b40bd681
	addhi    r0, r0, #1               ; 02381FF8 01008082
	strhhi   r0, [r6, #0xb4]          ; 02381FFC b40bc681
	bhi      .loc_0238208C            ; 02382000 2100008a
	cmp      r4, #0                   ; 02382004 000054e3
	cmpne    sb, sl                   ; 02382008 0a005911
	beq      .loc_0238208C            ; 0238200C 1e00000a
	ldr      r3, [sp, #0x34]          ; 02382010 34309de5
	lsl      r2, sb, #1               ; 02382014 8920a0e1
	add      r0, r2, #0x4000          ; 02382018 010982e2
	add      r0, r0, #0x4800000       ; 0238201C 120580e2
	cmp      r0, r3                   ; 02382020 030050e1
	ldrhlo   r0, [r0, #6]             ; 02382024 b600d031
	add      r2, r2, #0x4800000       ; 02382028 122582e2
	add      r2, r2, #0x4000          ; 0238202C 012982e2
	ldrhhs   r3, [r6, #0x9a]          ; 02382030 ba39d621
	andlo    r0, r0, #0xff            ; 02382034 ff000032
	subhs    r0, r0, r3               ; 02382038 03004020
	ldrh     r2, [r2]                 ; 0238203C b020d2e1
	ldrhhs   r0, [r0, #6]             ; 02382040 b600d021
	tst      r2, #0x7c00              ; 02382044 1f0b12e3
	bne      .loc_02382064            ; 02382048 0500001a
	cmp      r0, #0xa                 ; 0238204C 0a0050e3
	cmpne    r0, #0x14                ; 02382050 14005013
	bne      .loc_02382064            ; 02382054 0200001a
	ldr      r0, [sp, #0x38]          ; 02382058 38009de5
	cmp      r1, r0                   ; 0238205C 000051e1
	bls      .loc_0238208C            ; 02382060 0900009a
.loc_02382064:
	ldrh     r0, [r6, #0xb4]          ; 02382064 b40bd6e1
	ldr      r1, [pc, #0x288]         ; 02382068 88129fe5
	add      r0, r0, #1               ; 0238206C 010080e2
	strh     r0, [r6, #0xb4]          ; 02382070 b40bc6e1
	lsl      r0, sl, #0x10            ; 02382074 0a08a0e1
	strh     r1, [r8]                 ; 02382078 b010c8e1
	lsr      r0, r0, #0x10            ; 0238207C 2008a0e1
	strh     r0, [r7, #4]             ; 02382080 b400c7e1
	strh     r0, [r5]                 ; 02382084 b000c5e1
	b        .loc_02382268            ; 02382088 760000ea
.loc_0238208C:
	ldrh     r0, [r8]                 ; 0238208C b000d8e1
	and      r0, r0, #0xf             ; 02382090 0f0000e2
	cmp      r0, #0xc                 ; 02382094 0c0050e3
	bne      .loc_02382204            ; 02382098 5900001a
	add      r0, r8, #0xc             ; 0238209C 0c0088e2
	bl       WifiHw_023828B4          ; 023820A0 030200eb
	ldrh     r0, [r0]                 ; 023820A4 b000d0e1
	str      r0, [sp, #8]             ; 023820A8 08008de5
	add      r0, r8, #0x22            ; 023820AC 220088e2
	bl       WifiHw_023828B4          ; 023820B0 ff0100eb
	ldrh     sl, [r0]                 ; 023820B4 b0a0d0e1
	ldrh     r0, [r7]                 ; 023820B8 b000d7e1
	cmp      r0, sl                   ; 023820BC 0a0050e1
	bne      .loc_023820EC            ; 023820C0 0900001a
	ldr      r0, [sp, #8]             ; 023820C4 08009de5
	tst      r0, #0x800               ; 023820C8 020b10e3
	ldrne    r0, [pc, #0x20c]         ; 023820CC 0c029f15
	ldrne    r1, [r0]                 ; 023820D0 00109015
	ldrne    r0, [r1, #0x580]         ; 023820D4 80059115
	addne    r0, r0, #1               ; 023820D8 01008012
	strne    r0, [r1, #0x580]         ; 023820DC 80058115
	ldrne    r0, [pc, #0x210]         ; 023820E0 10029f15
	strhne   r0, [r8]                 ; 023820E4 b000c811
	bne      .loc_023821D8            ; 023820E8 3a00001a
.loc_023820EC:
	ldr      r0, [pc, #0x1ec]         ; 023820EC ec019fe5
	ldr      r0, [r0]                 ; 023820F0 000090e5
	add      r1, r0, #0x300           ; 023820F4 031c80e2
	ldrh     r2, [r1, #0x3a]          ; 023820F8 ba23d1e1
	lsl      r2, r2, #0x18            ; 023820FC 022ca0e1
	lsrs     r2, r2, #0x1f            ; 02382100 a22fb0e1
	ldrheq   r1, [r1, #0x4c]          ; 02382104 bc14d101
	cmpeq    r1, #0x40                ; 02382108 40005103
	bne      .loc_023821D8            ; 0238210C 3100001a
	ldrh     r1, [fp]                 ; 02382110 b010dbe1
	cmp      r1, #0                   ; 02382114 000051e3
	beq      .loc_023821B0            ; 02382118 2400000a
	; HW: WiFi hardware
	ldr      r1, [pc, #0x1c4]         ; 0238211C c4119fe5
	ldrh     r1, [r1]                 ; 02382120 b010d1e1
	tst      r1, #0x8000              ; 02382124 020911e3
	bne      .loc_0238213C            ; 02382128 0300001a
	ldr      r1, [sp, #0x24]          ; 0238212C 24109de5
	ldrh     r1, [r1]                 ; 02382130 b010d1e1
	tst      r1, #0x8000              ; 02382134 020911e3
	bne      .loc_023821B0            ; 02382138 1c00001a
.loc_0238213C:
	add      r0, r0, #0x264           ; 0238213C 990f80e2
	add      r0, r0, #0x400           ; 02382140 010b80e2
	bl       Timer_023860DC           ; 02382144 e40f00eb
	ldr      r0, [sp, #0xc]           ; 02382148 0c009de5
	mov      r3, #0                   ; 0238214C 0030a0e3
	ldrh     r1, [r0]                 ; 02382150 b010d0e1
	ldr      r0, [pc, #0x1a0]         ; 02382154 a0019fe5
	mov      r2, #0x3e8               ; 02382158 fa2fa0e3
	umull    ip, r8, r1, r0           ; 0238215C 91c088e0
	mov      r0, r3                   ; 02382160 0300a0e1
	mla      r8, r1, r0, r8           ; 02382164 918028e0
	lsr      r0, ip, #6               ; 02382168 2c03a0e1
	ldr      r1, [pc, #0x188]         ; 0238216C 88119fe5
	mov      ip, r3                   ; 02382170 03c0a0e1
	mla      r8, ip, r1, r8           ; 02382174 9c8128e0
	lsr      r1, r8, #6               ; 02382178 2813a0e1
	orr      r0, r0, r8, lsl #26      ; 0238217C 080d80e1
	bl       Thunk_023837F8           ; 02382180 9c0500eb
	mov      r2, #0                   ; 02382184 0020a0e3
	str      r2, [sp]                 ; 02382188 00208de5
	mov      r2, r1                   ; 0238218C 0120a0e1
	mov      r1, r0                   ; 02382190 0010a0e1
	ldr      r0, [pc, #0x144]         ; 02382194 44019fe5
	ldr      r3, [pc, #0x160]         ; 02382198 60319fe5
	ldr      r0, [r0]                 ; 0238219C 000090e5
	add      r0, r0, #0x264           ; 023821A0 990f80e2
	add      r0, r0, #0x400           ; 023821A4 010b80e2
	bl       Timer_02385FF8           ; 023821A8 920f00eb
	b        .loc_023821D8            ; 023821AC 090000ea
.loc_023821B0:
	ldr      r1, [pc, #0x140]         ; 023821B0 40119fe5
	; HW: WiFi hardware
	ldr      r0, [pc, #0x138]         ; 023821B4 38019fe5
	mov      sl, r1                   ; 023821B8 01a0a0e1
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 023821BC b010c0e1
	ldr      r0, [sp, #0x28]          ; 023821C0 28009de5
	strh     r1, [r0]                 ; 023821C4 b010c0e1
	; HW: WiFi hardware
	ldr      r0, [pc, #0x11c]         ; 023821C8 1c019fe5
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 023821CC b010c0e1
	mov      r0, r1                   ; 023821D0 0100a0e1
	strh     r0, [r8]                 ; 023821D4 b000c8e1
.loc_023821D8:
	strh     sl, [r7]                 ; 023821D8 b0a0c7e1
	bl       Sub_023828DC             ; 023821DC be0100eb
	lsl      r0, r0, #0x10            ; 023821E0 0008a0e1
	lsr      r0, r0, #0x10            ; 023821E4 2008a0e1
	tst      r0, #1                   ; 023821E8 010010e3
	ldrne    r0, [pc, #0xec]          ; 023821EC ec009f15
	ldrne    r1, [r0]                 ; 023821F0 00109015
	ldrne    r0, [r1, #0x5ac]         ; 023821F4 ac059115
	addne    r0, r0, #1               ; 023821F8 01008012
	strne    r0, [r1, #0x5ac]         ; 023821FC ac058115
	b        .loc_02382254            ; 02382200 130000ea
.loc_02382204:
	cmp      r0, #0xd                 ; 02382204 0d0050e3
	bne      .loc_02382254            ; 02382208 1100001a
	ldr      r0, [pc, #0xcc]          ; 0238220C cc009fe5
	ldr      r0, [r0]                 ; 02382210 000090e5
	add      r0, r0, #0x300           ; 02382214 030c80e2
	ldrh     r1, [r0, #0x3a]          ; 02382218 ba13d0e1
	lsl      r1, r1, #0x18            ; 0238221C 011ca0e1
	lsrs     r1, r1, #0x1f            ; 02382220 a11fb0e1
	ldrheq   r0, [r0, #0x4c]          ; 02382224 bc04d001
	cmpeq    r0, #0x40                ; 02382228 40005003
	bne      .loc_02382254            ; 0238222C 0800001a
	ldrh     r0, [fp]                 ; 02382230 b000dbe1
	cmp      r0, #0                   ; 02382234 000050e3
	beq      .loc_0238224C            ; 02382238 0300000a
	; HW: WiFi hardware
	ldr      r0, [pc, #0xa4]          ; 0238223C a4009fe5
	ldrh     r0, [r0]                 ; 02382240 b000d0e1
	tst      r0, #0x8000              ; 02382244 020910e3
	bne      .loc_02382254            ; 02382248 0100001a
.loc_0238224C:
	ldr      r0, [pc, #0xa4]          ; 0238224C a4009fe5
	strh     r0, [r8]                 ; 02382250 b000c8e1
.loc_02382254:
	lsl      r0, sb, #0x10            ; 02382254 0908a0e1
	lsr      r0, r0, #0x10            ; 02382258 2008a0e1
	strh     r0, [r7, #4]             ; 0238225C b400c7e1
	strh     r0, [r5]                 ; 02382260 b000c5e1
	b        .loc_02381EDC            ; 02382264 1cffffea
.loc_02382268:
	cmp      r4, #0                   ; 02382268 000054e3
	beq      .loc_023822B4            ; 0238226C 1000000a
	; HW: WiFi hardware
	ldr      r5, [pc, #0x8c]          ; 02382270 8c509fe5
	; HW: WiFi hardware
	ldrh     r4, [r5]                 ; 02382274 b040d5e1
	bl       Sub_023828DC             ; 02382278 970100eb
	lsl      r0, r0, #0x10            ; 0238227C 0008a0e1
	lsrs     r1, r0, #0x10            ; 02382280 2018b0e1
	beq      .loc_023822B4            ; 02382284 0a00000a
	; HW: WiFi hardware
	ldrh     r0, [r5]                 ; 02382288 b000d5e1
	cmp      r4, r0                   ; 0238228C 000054e1
	bne      .loc_023822B4            ; 02382290 0700001a
	tst      r1, #2                   ; 02382294 020011e3
	beq      .loc_023822A4            ; 02382298 0100000a
	mov      r0, #0x80                ; 0238229C 8000a0e3
	b        .loc_023822B0            ; 023822A0 020000ea
.loc_023822A4:
	tst      r1, #1                   ; 023822A4 010011e3
	beq      .loc_023822B4            ; 023822A8 0100000a
	mov      r0, #0x100               ; 023822AC 010ca0e3
.loc_023822B0:
	bl       #0x1374280               ; 023822B0 f2c7bfeb
.loc_023822B4:
	; HW: WiFi hardware
	ldr      r0, [pc, #0x4c]          ; 023822B4 4c009fe5
	; HW: WiFi hardware
	ldrh     r1, [r0]                 ; 023822B8 b010d0e1
	ldrh     r0, [r0, #-6]            ; 023822BC b60050e1
	cmp      r1, r0                   ; 023822C0 000051e1
	beq      .loc_023822D4            ; 023822C4 0200000a
	mov      r0, #0                   ; 023822C8 0000a0e3
	mov      r1, #0xf                 ; 023822CC 0f10a0e3
	bl       Irq_02380808             ; 023822D0 4cf9ffeb
.loc_023822D4:
	add      sp, sp, #0x3c            ; 023822D4 3cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023822D8 f04fbde8
	bx       lr                       ; 023822DC 1eff2fe1
	.word    0x0380FFF4          ; 023822E0
	; HW: WiFi hardware
	.word    0x04808010          ; 023822E4
	; HW: WiFi hardware
	.word    0x04808098          ; 023822E8
	; HW: WiFi hardware
	.word    0x0480824E          ; 023822EC
	.word    0x000008EF          ; 023822F0
	; HW: WiFi hardware
	.word    0x04805F7E          ; 023822F4
	.word    0x0000FFFF          ; 023822F8
	.word    0x000082EA          ; 023822FC
	.word    0x027EB028          ; 02382300
	; HW: WiFi hardware
	.word    0x04808054          ; 02382304
	; HW: WiFi hardware
	.word    0x0480805A          ; 02382308


WifiHw_0238230C::
; Accesses hardware: WiFi hardware
; Uses multiply instructions
; Contains a loop
; arm at 0x0238230C, 0xF4 bytes, class: wifi_hw
; calls: Irq_02380808
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 0238230C 08402de9
	ldr      ip, [pc, #0xdc]          ; 02382310 dcc09fe5
	; HW: WiFi hardware
	ldr      r2, [pc, #0xdc]          ; 02382314 dc209fe5
	ldr      r1, [ip]                 ; 02382318 00109ce5
	mov      r3, #0x1000              ; 0238231C 013aa0e3
	add      r1, r1, #0x2c            ; 02382320 2c1081e2
	; HW: WiFi hardware
	strh     r3, [r2]                 ; 02382324 b030c2e1
	add      r3, r1, #0x400           ; 02382328 013b81e2
	ldrh     r1, [r3, #0x3c]          ; 0238232C bc13d3e1
	cmp      r1, #0                   ; 02382330 000051e3
	beq      .loc_023823EC            ; 02382334 2c00000a
	ldr      r1, [ip]                 ; 02382338 00109ce5
	add      r1, r1, #0x600           ; 0238233C 061c81e2
	ldrh     r1, [r1, #0x94]          ; 02382340 b419d1e1
	tst      r1, #0x10                ; 02382344 100011e3
	cmpne    r0, #0                   ; 02382348 00005013
	beq      .loc_023823E0            ; 0238234C 2300000a
	; HW: WiFi hardware
	add      r0, r2, #0x204           ; 02382350 810f82e2
	; HW: WiFi hardware
	ldrh     r1, [r2, #0xa6]          ; 02382354 b61ad2e1
	ldrh     r0, [r0]                 ; 02382358 b000d0e1
	cmp      r0, #3                   ; 0238235C 030050e3
	beq      .loc_0238236C            ; 02382360 0100000a
	cmp      r0, #5                   ; 02382364 050050e3
	bne      .loc_023823E0            ; 02382368 1c00001a
.loc_0238236C:
	cmp      r1, #0                   ; 0238236C 000051e3
	bne      .loc_023823E0            ; 02382370 1a00001a
	ldr      r3, [r3, #0x44]          ; 02382374 443093e5
	mov      r2, #0                   ; 02382378 0020a0e3
	ldrh     r0, [r3, #2]             ; 0238237C b200d3e1
	b        .loc_02382394            ; 02382380 030000ea
.loc_02382384:
	and      r1, r0, #1               ; 02382384 011000e2
	lsl      r0, r0, #0xf             ; 02382388 8007a0e1
	add      r2, r2, r1               ; 0238238C 012082e0
	lsr      r0, r0, #0x10            ; 02382390 2008a0e1
.loc_02382394:
	cmp      r0, #0                   ; 02382394 000050e3
	bne      .loc_02382384            ; 02382398 f9ffff1a
	ldrh     r0, [r3, #0x24]          ; 0238239C b402d3e1
	ldrh     r1, [r3, #0xa]           ; 023823A0 ba10d3e1
	add      r0, r0, #0xa             ; 023823A4 0a0080e2
	mul      r0, r2, r0               ; 023823A8 920000e0
	add      r0, r0, #0xc0            ; 023823AC c00080e2
	add      r0, r0, r1, lsl #2       ; 023823B0 010180e0
	lsl      r0, r0, #0x10            ; 023823B4 0008a0e1
	ldr      r1, [pc, #0x3c]          ; 023823B8 3c109fe5
	lsr      r0, r0, #0x10            ; 023823BC 2008a0e1
	bl       #0x1373d78               ; 023823C0 6cc6bfeb
	ldr      r0, [pc, #0x28]          ; 023823C4 28009fe5
	ldr      r0, [r0]                 ; 023823C8 000090e5
	add      r0, r0, #0x400           ; 023823CC 010b80e2
	ldrh     r1, [r0]                 ; 023823D0 b010d0e1
	add      r1, r1, #1               ; 023823D4 011081e2
	strh     r1, [r0]                 ; 023823D8 b010c0e1
	b        .loc_023823EC            ; 023823DC 020000ea
.loc_023823E0:
	mov      r0, #0                   ; 023823E0 0000a0e3
	mov      r1, #0x10                ; 023823E4 1010a0e3
	bl       Irq_02380808             ; 023823E8 06f9ffeb
.loc_023823EC:
	pop      {r3, lr}                 ; 023823EC 0840bde8
	bx       lr                       ; 023823F0 1eff2fe1
	.word    0x0380FFF4          ; 023823F4
	; HW: WiFi hardware
	.word    0x04808010          ; 023823F8
	.word    0x037FA568          ; 023823FC


WifiHw_02382400::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02382400, 0x110 bytes, class: wifi_hw
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02382400 08402de9
	ldr      r3, [pc, #0xf0]          ; 02382404 f0309fe5
	; HW: WiFi hardware
	ldr      r0, [pc, #0xf0]          ; 02382408 f0009fe5
	ldr      r2, [r3]                 ; 0238240C 002093e5
	mov      r1, #0x80                ; 02382410 8010a0e3
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 02382414 b010c0e1
	ldr      r1, [r3]                 ; 02382418 001093e5
	add      r2, r2, #0x2c            ; 0238241C 2c2082e2
	add      r1, r1, #0x600           ; 02382420 061c81e2
	ldrh     r1, [r1, #0x94]          ; 02382424 b419d1e1
	tst      r1, #0x20                ; 02382428 200011e3
	beq      .loc_02382494            ; 0238242C 1800000a
	; HW: WiFi hardware
	add      r1, r0, #0x204           ; 02382430 811f80e2
	; HW: WiFi hardware
	ldrh     r3, [r1]                 ; 02382434 b030d1e1
	; HW: WiFi hardware
	add      r1, r0, #0x258           ; 02382438 961f80e2
	and      r3, r3, #0xff            ; 0238243C ff3003e2
	; HW: WiFi hardware
	ldrh     ip, [r1]                 ; 02382440 b0c0d1e1
	cmp      r3, #3                   ; 02382444 030053e3
	blo      .loc_02382494            ; 02382448 1100003a
	cmp      r3, #5                   ; 0238244C 050053e3
	bhi      .loc_02382494            ; 02382450 0f00008a
	ldr      r3, [r2, #0x458]         ; 02382454 583492e5
	ldr      r1, [pc, #0xa4]          ; 02382458 a4109fe5
	and      r3, r1, r3, lsr #1       ; 0238245C a33001e0
	cmp      ip, r3                   ; 02382460 03005ce1
	blo      .loc_02382494            ; 02382464 0a00003a
	ldr      r2, [r2, #0x430]         ; 02382468 302492e5
	and      r1, r1, r2, lsr #1       ; 0238246C a21001e0
	cmp      ip, r1                   ; 02382470 01005ce1
	; HW: WiFi hardware
	addls    r2, r0, #0x234           ; 02382474 8d2f8092
	; HW: WiFi hardware
	ldrhls   r1, [r2]                 ; 02382478 b010d291
	ldrls    r0, [pc, #0x84]          ; 0238247C 84009f95
	orrls    r1, r1, #0x80            ; 02382480 80108193
	; HW: WiFi hardware
	strhls   r1, [r2]                 ; 02382484 b010c291
	; HW: WiFi hardware
	ldrhls   r1, [r2]                 ; 02382488 b010d291
	andls    r0, r1, r0               ; 0238248C 00000190
	; HW: WiFi hardware
	strhls   r0, [r2]                 ; 02382490 b000c291
.loc_02382494:
	; HW: WiFi hardware
	ldr      r1, [pc, #0x70]          ; 02382494 70109fe5
	; HW: WiFi hardware
	ldrh     r0, [r1]                 ; 02382498 b000d1e1
	cmp      r0, #0x1440              ; 0238249C 510d50e3
	beq      .loc_023824F4            ; 023824A0 1300000a
	; HW: WiFi hardware
	add      r0, r1, #0x19c           ; 023824A4 670f81e2
	ldrh     r0, [r0]                 ; 023824A8 b000d0e1
	and      r0, r0, #0x42            ; 023824AC 420000e2
	cmp      r0, #0x42                ; 023824B0 420050e3
	bne      .loc_023824F4            ; 023824B4 0e00001a
	; HW: WiFi hardware
	add      r1, r1, #0x2b8           ; 023824B8 ae1f81e2
	; HW: WiFi hardware
	ldrh     r2, [r1]                 ; 023824BC b020d1e1
	cmp      r2, #0                   ; 023824C0 000052e3
	beq      .loc_023824F4            ; 023824C4 0a00000a
	mov      r3, #0                   ; 023824C8 0030a0e3
	b        .loc_023824E8            ; 023824CC 050000ea
.loc_023824D0:
	cmp      r3, #0x3e8               ; 023824D0 fa0f53e3
	add      r3, r3, #1               ; 023824D4 013083e2
	bls      .loc_023824E8            ; 023824D8 0200009a
	mov      r0, #0x40                ; 023824DC 4000a0e3
	bl       #0x1374280               ; 023824E0 66c7bfeb
	b        .loc_023824F4            ; 023824E4 020000ea
.loc_023824E8:
	; HW: WiFi hardware
	ldrh     r0, [r1]                 ; 023824E8 b000d1e1
	cmp      r2, r0                   ; 023824EC 000052e1
	beq      .loc_023824D0            ; 023824F0 f6ffff0a
.loc_023824F4:
	pop      {r3, lr}                 ; 023824F4 0840bde8
	bx       lr                       ; 023824F8 1eff2fe1
	.word    0x0380FFF4          ; 023824FC
	; HW: WiFi hardware
	.word    0x04808010          ; 02382500
	.word    0x00000FFF          ; 02382504
	.word    0x0000FF7F          ; 02382508
	; HW: WiFi hardware
	.word    0x04808000          ; 0238250C


WifiHw_02382510::
; Accesses hardware: WiFi hardware
; Contains a loop
; arm at 0x02382510, 0x278 bytes, class: wifi_hw
; calls: WifiHw_023828B4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02382510 f8432de9
	ldr      r1, [pc, #0x250]         ; 02382514 50129fe5
	; HW: WiFi hardware
	ldr      sb, [pc, #0x250]         ; 02382518 50929fe5
	ldr      r2, [r1]                 ; 0238251C 002091e5
	mov      r0, #0x40                ; 02382520 4000a0e3
	; HW: WiFi hardware
	strh     r0, [sb]                 ; 02382524 b000c9e1
	ldr      r1, [r1]                 ; 02382528 001091e5
	add      r0, r2, #0x2c            ; 0238252C 2c0082e2
	add      r1, r1, #0x600           ; 02382530 061c81e2
	ldrh     r1, [r1, #0x94]          ; 02382534 b419d1e1
	add      r4, r2, #0x344           ; 02382538 d14f82e2
	tst      r1, #0x20                ; 0238253C 200011e3
	add      r5, r0, #0x400           ; 02382540 015b80e2
	beq      .loc_02382764            ; 02382544 8600000a
	ldrh     r0, [r5, #0xa4]          ; 02382548 b40ad5e1
	ldr      r6, [pc, #0x220]         ; 0238254C 20629fe5
	cmp      r0, r6                   ; 02382550 060050e1
	; HW: WiFi hardware
	addeq    r0, sb, #0x18c           ; 02382554 630f8902
	ldrheq   r0, [r0]                 ; 02382558 b000d001
	andeq    r0, r0, #3               ; 0238255C 03000002
	cmpeq    r0, #3                   ; 02382560 03005003
	bne      .loc_02382764            ; 02382564 7e00001a
	; HW: WiFi hardware
	add      r8, sb, #0x258           ; 02382568 968f89e2
	; HW: WiFi hardware
	ldrh     r2, [r8]                 ; 0238256C b020d8e1
	; HW: WiFi hardware
	ldrh     r1, [sb, #0x40]          ; 02382570 b014d9e1
	sub      r0, r6, #0xf000          ; 02382574 0f0a46e2
	and      r0, r0, r1, lsr #1       ; 02382578 a10000e0
	cmp      r2, r0                   ; 0238257C 000052e1
	blt      .loc_02382764            ; 02382580 770000ba
	; HW: WiFi hardware
	ldrh     r7, [sb, #0x44]          ; 02382584 b474d9e1
	lsl      r0, r7, #1               ; 02382588 8700a0e1
	add      r0, r0, #0x4000          ; 0238258C 010980e2
	add      r0, r0, #0x4800000       ; 02382590 120580e2
	add      r0, r0, #8               ; 02382594 080080e2
	bl       WifiHw_023828B4          ; 02382598 c50000eb
	add      r0, r0, #4               ; 0238259C 040080e2
	bl       WifiHw_023828B4          ; 023825A0 c30000eb
	ldrh     r2, [r0]                 ; 023825A4 b020d0e1
	sub      r1, r6, #0x1800          ; 023825A8 061b46e2
	and      r1, r2, r1               ; 023825AC 011002e0
	cmp      r1, #0x228               ; 023825B0 8a0f51e3
	bne      .loc_02382764            ; 023825B4 6a00001a
	add      r0, r0, #2               ; 023825B8 020080e2
	bl       WifiHw_023828B4          ; 023825BC bc0000eb
	; HW: WiFi hardware
	ldrh     r1, [sb, #0xe8]          ; 023825C0 b81ed9e1
	sub      r6, r1, #0x10000         ; 023825C4 016841e2
.loc_023825C8:
	; HW: WiFi hardware
	ldrh     r1, [r8]                 ; 023825C8 b010d8e1
	sub      r1, r1, r7               ; 023825CC 071041e0
	lsl      r1, r1, #0x10            ; 023825D0 0118a0e1
	lsr      r2, r1, #0x10            ; 023825D4 2128a0e1
	tst      r2, #0x8000              ; 023825D8 020912e3
	ldrhne   r1, [r4, #0x9a]          ; 023825DC ba19d411
	lslne    r1, r1, #0xf             ; 023825E0 8117a011
	addne    r1, r2, r1, lsr #16      ; 023825E4 21188210
	lslne    r1, r1, #0x10            ; 023825E8 0118a011
	lsrne    r2, r1, #0x10            ; 023825EC 2128a011
	cmp      r2, #0xe                 ; 023825F0 0e0052e3
	bhi      .loc_02382614            ; 023825F4 0600008a
	; HW: WiFi hardware
	ldrh     r1, [sb, #0xe8]          ; 023825F8 b81ed9e1
	sub      r1, r1, r6               ; 023825FC 061041e0
	lsl      r1, r1, #0x10            ; 02382600 0118a0e1
	lsr      r1, r1, #0x10            ; 02382604 2118a0e1
	cmp      r1, #0x40                ; 02382608 400051e3
	bhi      .loc_02382764            ; 0238260C 5400008a
	b        .loc_023825C8            ; 02382610 ecffffea
.loc_02382614:
	add      r0, r0, #8               ; 02382614 080080e2
	mov      r8, #0                   ; 02382618 0080a0e3
	b        .loc_0238263C            ; 0238261C 060000ea
.loc_02382620:
	bl       WifiHw_023828B4          ; 02382620 a30000eb
	add      r1, r4, r8, lsl #1       ; 02382624 881084e0
	ldrh     r2, [r0], #2             ; 02382628 b220d0e0
	ldrh     r1, [r1, #0x64]          ; 0238262C b416d1e1
	cmp      r2, r1                   ; 02382630 010052e1
	bne      .loc_02382764            ; 02382634 4a00001a
	add      r8, r8, #1               ; 02382638 018088e2
.loc_0238263C:
	cmp      r8, #3                   ; 0238263C 030058e3
	blo      .loc_02382620            ; 02382640 f6ffff3a
	add      r0, r0, #0xa             ; 02382644 0a0080e2
	bl       WifiHw_023828B4          ; 02382648 990000eb
	; HW: WiFi hardware
	ldr      r3, [pc, #0x124]         ; 0238264C 24319fe5
	; HW: WiFi hardware
	add      r1, r3, #0x170           ; 02382650 171e83e2
.loc_02382654:
	; HW: WiFi hardware
	ldrh     r2, [r1]                 ; 02382654 b020d1e1
	sub      r2, r2, r7               ; 02382658 072042e0
	lsl      r2, r2, #0x10            ; 0238265C 0228a0e1
	lsr      r8, r2, #0x10            ; 02382660 2288a0e1
	tst      r8, #0x8000              ; 02382664 020918e3
	ldrhne   r2, [r4, #0x9a]          ; 02382668 ba29d411
	lslne    r2, r2, #0xf             ; 0238266C 8227a011
	addne    r2, r8, r2, lsr #16      ; 02382670 22288810
	lslne    r2, r2, #0x10            ; 02382674 0228a011
	lsrne    r8, r2, #0x10            ; 02382678 2288a011
	cmp      r8, #0x14                ; 0238267C 140058e3
	bhi      .loc_023826A0            ; 02382680 0600008a
	; HW: WiFi hardware
	ldrh     r2, [r3]                 ; 02382684 b020d3e1
	sub      r2, r2, r6               ; 02382688 062042e0
	lsl      r2, r2, #0x10            ; 0238268C 0228a0e1
	lsr      r2, r2, #0x10            ; 02382690 2228a0e1
	cmp      r2, #0x70                ; 02382694 700052e3
	bhi      .loc_02382764            ; 02382698 3100008a
	b        .loc_02382654            ; 0238269C ecffffea
.loc_023826A0:
	; HW: WiFi hardware
	ldr      r2, [pc, #0xd4]          ; 023826A0 d4209fe5
	ldrh     r3, [r0]                 ; 023826A4 b030d0e1
	; HW: WiFi hardware
	ldrh     r0, [r2]                 ; 023826A8 b000d2e1
	mov      r1, #1                   ; 023826AC 0110a0e3
	tst      r3, r1, lsl r0           ; 023826B0 110013e1
	bne      .loc_02382764            ; 023826B4 2a00001a
	; HW: WiFi hardware
	ldrh     r1, [r2, #0x70]          ; 023826B8 b017d2e1
	mov      r0, #0x40                ; 023826BC 4000a0e3
	strh     r1, [r5, #0xa4]          ; 023826C0 b41ac5e1
	; HW: WiFi hardware
	strh     r0, [r2, #0x8c]          ; 023826C4 bc08c2e1
	ldrh     r0, [r4, #0xbe]          ; 023826C8 be0bd4e1
	; HW: WiFi hardware
	add      r1, r2, #0x174           ; 023826CC 5d1f82e2
	add      r0, r0, #1               ; 023826D0 010080e2
	strh     r0, [r4, #0xbe]          ; 023826D4 be0bc4e1
.loc_023826D8:
	; HW: WiFi hardware
	ldrh     r0, [r1]                 ; 023826D8 b000d1e1
	and      r0, r0, #3               ; 023826DC 030000e2
	cmp      r0, #3                   ; 023826E0 030050e3
	beq      .loc_023826D8            ; 023826E4 fbffff0a
	; HW: WiFi hardware
	ldr      r0, [pc, #0x90]          ; 023826E8 90009fe5
	ldr      r1, [pc, #0x90]          ; 023826EC 90109fe5
	; HW: WiFi hardware
	ldrh     r2, [r0]                 ; 023826F0 b020d0e1
	sub      r4, r0, #0x1c            ; 023826F4 1c4040e2
	orr      r2, r2, #0x40            ; 023826F8 402082e3
	; HW: WiFi hardware
	strh     r2, [r0]                 ; 023826FC b020c0e1
	; HW: WiFi hardware
	ldrh     r3, [r0]                 ; 02382700 b030d0e1
	mov      r2, #8                   ; 02382704 0820a0e3
	and      r3, r3, r1               ; 02382708 013003e0
	; HW: WiFi hardware
	strh     r3, [r0]                 ; 0238270C b030c0e1
	strh     r2, [r4]                 ; 02382710 b020c4e1
	mov      r3, #0                   ; 02382714 0030a0e3
	ldr      r2, [pc, #0x4c]          ; 02382718 4c209fe5
	strh     r3, [r4]                 ; 0238271C b030c4e1
	ldr      r2, [r2]                 ; 02382720 002092e5
	add      r3, r1, #0x40            ; 02382724 403081e2
	add      r2, r2, #0x2c            ; 02382728 2c2082e2
	add      r6, r2, #0x400           ; 0238272C 016b82e2
	ldrh     r2, [r6, #0xa4]          ; 02382730 b42ad6e1
	cmp      r2, r3                   ; 02382734 030052e1
	beq      .loc_02382764            ; 02382738 0900000a
	sub      r5, r0, #0x1b0           ; 0238273C 1b5e40e2
	ldrh     r4, [r5]                 ; 02382740 b040d5e1
	sub      r3, r0, #0x214           ; 02382744 853f40e2
	strh     r2, [r5]                 ; 02382748 b020c5e1
	ldrh     r2, [r3]                 ; 0238274C b020d3e1
	add      r0, r1, #0x40            ; 02382750 400081e2
	orr      r1, r2, #0x80            ; 02382754 801082e3
	strh     r1, [r3]                 ; 02382758 b010c3e1
	strh     r4, [r5]                 ; 0238275C b040c5e1
	strh     r0, [r6, #0xa4]          ; 02382760 b40ac6e1
.loc_02382764:
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 02382764 f843bde8
	bx       lr                       ; 02382768 1eff2fe1
	.word    0x0380FFF4          ; 0238276C
	; HW: WiFi hardware
	.word    0x04808010          ; 02382770
	.word    0x0000FFFF          ; 02382774
	; HW: WiFi hardware
	.word    0x048080F8          ; 02382778
	; HW: WiFi hardware
	.word    0x04808028          ; 0238277C
	; HW: WiFi hardware
	.word    0x04808244          ; 02382780
	.word    0x0000FFBF          ; 02382784


Irq_02382788::
; General logic (not yet identified)
; arm at 0x02382788, 0xC4 bytes, class: irq
; calls: Irq_02380808
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02382788 f8402de9
	ldr      r1, [pc, #0xb4]          ; 0238278C b4109fe5
	mov      r6, #0                   ; 02382790 0060a0e3
	ldr      r1, [r1]                 ; 02382794 001091e5
	mov      r0, #2                   ; 02382798 0200a0e3
	add      r1, r1, #0x2c            ; 0238279C 2c1081e2
	add      r4, r1, #0x400           ; 023827A0 014b81e2
	mov      r5, r6                   ; 023827A4 0650a0e1
	bl       #0x1379e1c               ; 023827A8 9bddbfeb
	mov      r7, #1                   ; 023827AC 0170a0e3
	mov      r0, r7                   ; 023827B0 0700a0e1
	bl       #0x1379e1c               ; 023827B4 98ddbfeb
	mov      r0, r5                   ; 023827B8 0500a0e1
	bl       #0x1379e1c               ; 023827BC 96ddbfeb
	ldrh     r0, [r4, #0x28]          ; 023827C0 b802d4e1
	cmp      r0, #0                   ; 023827C4 000050e3
	beq      .loc_023827E0            ; 023827C8 0400000a
	ldr      r0, [r4, #0x30]          ; 023827CC 300094e5
	ldrh     r0, [r0]                 ; 023827D0 b000d0e1
	cmp      r0, #0                   ; 023827D4 000050e3
	movne    r5, r7                   ; 023827D8 0750a011
	strheq   r5, [r4, #0x28]          ; 023827DC b852c401
.loc_023827E0:
	ldrh     r0, [r4, #0x14]          ; 023827E0 b401d4e1
	cmp      r0, #0                   ; 023827E4 000050e3
	beq      .loc_02382800            ; 023827E8 0400000a
	ldr      r0, [r4, #0x1c]          ; 023827EC 1c0094e5
	ldrh     r0, [r0]                 ; 023827F0 b000d0e1
	cmp      r0, #0                   ; 023827F4 000050e3
	strheq   r6, [r4, #0x14]          ; 023827F8 b461c401
	movne    r5, #1                   ; 023827FC 0150a013
.loc_02382800:
	ldrh     r0, [r4]                 ; 02382800 b000d4e1
	cmp      r0, #0                   ; 02382804 000050e3
	beq      .loc_02382820            ; 02382808 0400000a
	ldr      r0, [r4, #8]             ; 0238280C 080094e5
	ldrh     r0, [r0]                 ; 02382810 b000d0e1
	cmp      r0, #0                   ; 02382814 000050e3
	strheq   r6, [r4]                 ; 02382818 b060c401
	movne    r5, #1                   ; 0238281C 0150a013
.loc_02382820:
	cmp      r5, #0                   ; 02382820 000055e3
	beq      .loc_02382834            ; 02382824 0200000a
	mov      r0, #0                   ; 02382828 0000a0e3
	mov      r1, #0xe                 ; 0238282C 0e10a0e3
	bl       Irq_02380808             ; 02382830 f4f7ffeb
.loc_02382834:
	mov      r0, #0                   ; 02382834 0000a0e3
	mov      r1, #0x14                ; 02382838 1410a0e3
	bl       Irq_02380808             ; 0238283C f1f7ffeb
	pop      {r3, r4, r5, r6, r7, lr} ; 02382840 f840bde8
	bx       lr                       ; 02382844 1eff2fe1
	.word    0x0380FFF4          ; 02382848


WifiHw_0238284C::
; Accesses hardware: WiFi hardware
; Contains a loop
; arm at 0x0238284C, 0x68 bytes, class: wifi_hw
; calls: IrqDisableMask, WifiHw_0238230C, IrqEnableMask
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0238284C 10402de9
	mov      r0, #0x1000000           ; 02382850 0104a0e3
	bl       IrqDisableMask           ; 02382854 0f0600eb
	; HW: WiFi hardware
	ldr      r2, [pc, #0x4c]          ; 02382858 4c209fe5
	mov      r1, #0x1000              ; 0238285C 011aa0e3
	; HW: WiFi hardware
	ldrh     r3, [r2]                 ; 02382860 b030d2e1
	mov      r4, r0                   ; 02382864 0040a0e1
	; HW: WiFi hardware
	strh     r1, [r2, #0x34]          ; 02382868 b413c2e1
	mov      r1, #0x64                ; 0238286C 6410a0e3
	b        .loc_02382884            ; 02382870 030000ea
.loc_02382874:
	; HW: WiFi hardware
	ldrh     r0, [r2]                 ; 02382874 b000d2e1
	cmp      r3, r0                   ; 02382878 000053e1
	bne      .loc_0238288C            ; 0238287C 0200001a
	sub      r1, r1, #1               ; 02382880 011041e2
.loc_02382884:
	cmp      r1, #0                   ; 02382884 000051e3
	bne      .loc_02382874            ; 02382888 f9ffff1a
.loc_0238288C:
	; HW: WiFi hardware
	ldr      r1, [pc, #0x1c]          ; 0238288C 1c109fe5
	mov      r0, #0                   ; 02382890 0000a0e3
	; HW: WiFi hardware
	strh     r0, [r1]                 ; 02382894 b000c1e1
	bl       WifiHw_0238230C          ; 02382898 9bfeffeb
	mov      r0, r4                   ; 0238289C 0400a0e1
	bl       IrqEnableMask            ; 023828A0 ee0500eb
	pop      {r4, lr}                 ; 023828A4 1040bde8
	bx       lr                       ; 023828A8 1eff2fe1
	; HW: WiFi hardware
	.word    0x04808210          ; 023828AC
	; HW: WiFi hardware
	.word    0x04808244          ; 023828B0


WifiHw_023828B4::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x023828B4, 0x28 bytes, class: wifi_hw
; called from 3 known site(s)
	.arm
	; HW: WiFi hardware
	ldr      r1, [pc, #0x18]          ; 023828B4 18109fe5
	cmp      r0, r1                   ; 023828B8 010050e1
	ldrhs    r1, [pc, #0x14]          ; 023828BC 14109f25
	ldrhs    r1, [r1]                 ; 023828C0 00109125
	addhs    r1, r1, #0x300           ; 023828C4 031c8122
	ldrhhs   r1, [r1, #0xde]          ; 023828C8 be1dd121
	subhs    r0, r0, r1               ; 023828CC 01004020
	bx       lr                       ; 023828D0 1eff2fe1
	; HW: WiFi hardware
	.word    0x04805F60          ; 023828D4
	.word    0x0380FFF4          ; 023828D8


Sub_023828DC::
; Leaf function (calls nothing)
; arm at 0x023828DC, 0x60 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 023828DC 70402de9
	ldr      r0, [pc, #0x50]          ; 023828E0 50009fe5
	ldr      r1, [r0]                 ; 023828E4 001090e5
	add      r0, r1, #0x2c            ; 023828E8 2c0081e2
	add      r5, r0, #0x400           ; 023828EC 015b80e2
	add      r1, r1, #0xdc            ; 023828F0 dc1081e2
	add      r0, r5, #0x50            ; 023828F4 500085e2
	add      r6, r1, #0x400           ; 023828F8 016b81e2
	bl       #0x1374a2c               ; 023828FC 4ac8bfeb
	mov      r4, r0                   ; 02382900 0040a0e1
	add      r0, r5, #0x64            ; 02382904 640085e2
	bl       #0x1374a2c               ; 02382908 47c8bfeb
	orr      r0, r4, r0               ; 0238290C 000084e1
	tst      r0, #1                   ; 02382910 010010e3
	ldrhne   r1, [r6, #8]             ; 02382914 b810d611
	orrne    r1, r1, #0x400           ; 02382918 011b8113
	strhne   r1, [r6, #8]             ; 0238291C b810c611
	tst      r0, #2                   ; 02382920 020010e3
	ldrhne   r1, [r6, #8]             ; 02382924 b810d611
	orrne    r1, r1, #0x8000          ; 02382928 02198113
	strhne   r1, [r6, #8]             ; 0238292C b810c611
	pop      {r4, r5, r6, lr}         ; 02382930 7040bde8
	bx       lr                       ; 02382934 1eff2fe1
	.word    0x0380FFF4          ; 02382938


Sub_0238293C::
; Leaf function (calls nothing)
; arm at 0x0238293C, 0x4C bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0238293C 08402de9
	ldr      r0, [pc, #0x3c]          ; 02382940 3c009fe5
	ldr      r0, [r0]                 ; 02382944 000090e5
	add      r0, r0, #0x300           ; 02382948 030c80e2
	ldrh     r0, [r0, #0xe8]          ; 0238294C b80ed0e1
	cmp      r0, #0                   ; 02382950 000050e3
	beq      .loc_0238295C            ; 02382954 0000000a
	bl       #0x137a6a0               ; 02382958 50dfbfeb
.loc_0238295C:
	ldr      r0, [pc, #0x20]          ; 0238295C 20009fe5
	ldr      r0, [r0]                 ; 02382960 000090e5
	add      r0, r0, #0x300           ; 02382964 030c80e2
	ldrh     r0, [r0, #0x3a]          ; 02382968 ba03d0e1
	lsl      r0, r0, #0x19            ; 0238296C 800ca0e1
	lsrs     r0, r0, #0x1f            ; 02382970 a00fb0e1
	beq      .loc_0238297C            ; 02382974 0000000a
	bl       #0x13770bc               ; 02382978 cfd1bfeb
.loc_0238297C:
	pop      {r3, lr}                 ; 0238297C 0840bde8
	bx       lr                       ; 02382980 1eff2fe1
	.word    0x0380FFF4          ; 02382984

