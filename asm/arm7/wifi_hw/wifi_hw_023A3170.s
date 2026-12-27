; wifi_hw/wifi_hw_023A3170.s  0x023A3170-0x023A3E74  (wifi_hw)
; WiFi hardware access. Categories are heuristic.

	.text


WifiHw_023A3170::
; Accesses hardware: WiFi hardware
; Uses multiply instructions
; Contains a loop
; arm at 0x023A3170, 0x190 bytes, class: wifi_hw
; calls: Sub_0239B2AC, Sub_0239CC64
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 023A3170 f0412de9
	ldr      r1, [pc, #0x174]         ; 023A3174 74119fe5
	mov      r7, r0                   ; 023A3178 0070a0e1
	ldr      r0, [r1]                 ; 023A317C 000091e5
	mov      r8, #1                   ; 023A3180 0180a0e3
	add      r5, r0, #0x344           ; 023A3184 d15f80e2
	ldrh     r1, [r5, #8]             ; 023A3188 b810d5e1
	add      r0, r0, #0xdc            ; 023A318C dc0080e2
	cmp      r1, #0x40                ; 023A3190 400051e3
	add      r6, r0, #0x400           ; 023A3194 016b80e2
	mov      r4, #0                   ; 023A3198 0040a0e3
	movne    r0, r8                   ; 023A319C 0800a011
	bne      .loc_023A32E8            ; 023A31A0 5000001a
	add      r0, r7, #0x1e            ; 023A31A4 1e0087e2
	add      r1, r5, #0x64            ; 023A31A8 641085e2
	bl       Sub_0239B2AC             ; 023A31AC 3ee0ffeb
	cmp      r0, #0                   ; 023A31B0 000050e3
	beq      .loc_023A31CC            ; 023A31B4 0400000a
	add      r0, r7, #0x24            ; 023A31B8 240087e2
	add      r1, r5, #0x82            ; 023A31BC 821085e2
	bl       Sub_0239B2AC             ; 023A31C0 39e0ffeb
	cmp      r0, #0                   ; 023A31C4 000050e3
	bne      .loc_023A31D4            ; 023A31C8 0100001a
.loc_023A31CC:
	mov      r0, #1                   ; 023A31CC 0100a0e3
	b        .loc_023A32E8            ; 023A31D0 440000ea
.loc_023A31D4:
	ldrh     r0, [r5, #0x6a]          ; 023A31D4 ba06d5e1
	ldrh     r1, [r7, #0x2e]          ; 023A31D8 be12d7e1
	lsl      r0, r8, r0               ; 023A31DC 1800a0e1
	lsl      r0, r0, #0x10            ; 023A31E0 0008a0e1
	tst      r1, r0, lsr #16          ; 023A31E4 200811e1
	strheq   r4, [r6, #6]             ; 023A31E8 b640c601
	movne    r0, #0x2000              ; 023A31EC 020aa013
	strhne   r0, [r6, #6]             ; 023A31F0 b600c611
	; HW: WiFi hardware
	ldr      r0, [pc, #0xf8]          ; 023A31F4 f8009fe5
	ldrh     r0, [r0]                 ; 023A31F8 b000d0e1
	tst      r0, #0x8000              ; 023A31FC 020910e3
	lslne    r0, r0, #0x11            ; 023A3200 8008a011
	lsrne    r0, r0, #0x10            ; 023A3204 2008a011
	addne    r0, r0, #0x4800000       ; 023A3208 12058012
	addne    r0, r0, #0x4000          ; 023A320C 01098012
	ldrhne   r0, [r0, #4]             ; 023A3210 b400d011
	cmpne    r0, #0                   ; 023A3214 00005013
	ldrhne   r0, [r6, #6]             ; 023A3218 b600d611
	orrne    r0, r0, #0x4000          ; 023A321C 01098013
	strhne   r0, [r6, #6]             ; 023A3220 b600c611
	ldrh     r0, [r5, #0x88]          ; 023A3224 b808d5e1
	bl       Sub_0239CC64             ; 023A3228 8de6ffeb
	ldrh     r0, [r7, #0x10]          ; 023A322C b001d7e1
	sub      r5, r7, #0x10            ; 023A3230 105047e2
	sub      r0, r0, #0x1c            ; 023A3234 1c0040e2
	strh     r0, [r7, #6]             ; 023A3238 b600c7e1
	ldrh     r0, [r7, #6]             ; 023A323C b600d7e1
	ldr      r1, [pc, #0xb0]          ; 023A3240 b0109fe5
	add      r0, r0, #0x31            ; 023A3244 310080e2
	lsr      r0, r0, #1               ; 023A3248 a000a0e1
	ldrh     r2, [r5, #0x3e]          ; 023A324C be23d5e1
	strh     r1, [r5, #0xc]           ; 023A3250 bc10c5e1
	strh     r0, [r5, #0xe]           ; 023A3254 be00c5e1
	mov      r7, #0                   ; 023A3258 0070a0e3
	b        .loc_023A3270            ; 023A325C 030000ea
.loc_023A3260:
	lsl      r0, r2, #0xf             ; 023A3260 8207a0e1
	tst      r2, #1                   ; 023A3264 010012e3
	addne    r7, r7, #1               ; 023A3268 01708712
	lsr      r2, r0, #0x10            ; 023A326C 2028a0e1
.loc_023A3270:
	cmp      r2, #0                   ; 023A3270 000052e3
	bne      .loc_023A3260            ; 023A3274 f9ffff1a
	mov      r0, #0x1000000           ; 023A3278 0104a0e3
	bl       #0x33abc84               ; 023A327C 802240eb
	; HW: WiFi hardware
	ldr      r1, [pc, #0x74]          ; 023A3280 74109fe5
	ldrh     r2, [r6, #8]             ; 023A3284 b820d6e1
	; HW: WiFi hardware
	ldrh     ip, [r1]                 ; 023A3288 b0c0d1e1
	; HW: WiFi hardware
	ldrh     r3, [r1, #4]             ; 023A328C b430d1e1
	ldrh     r1, [r6, #6]             ; 023A3290 b610d6e1
	and      r3, r3, #0x8000          ; 023A3294 023903e2
	orr      r1, r2, r1               ; 023A3298 011082e1
	and      r2, ip, #0x8000          ; 023A329C 02290ce2
	orr      r1, r1, r3, asr #4       ; 023A32A0 431281e1
	orr      r1, r1, r2, asr #3       ; 023A32A4 c21181e1
	strh     r1, [r5, #0x18]          ; 023A32A8 b811c5e1
	strh     r4, [r6, #8]             ; 023A32AC b840c6e1
	bl       #0x33abc4c               ; 023A32B0 652240eb
	ldrh     r0, [r5, #0x3c]          ; 023A32B4 bc03d5e1
	ldrh     r1, [r5, #0x1c]          ; 023A32B8 bc11d5e1
	add      r0, r0, #0xa             ; 023A32BC 0a0080e2
	mul      r0, r7, r0               ; 023A32C0 970000e0
	add      r0, r0, #0xfc            ; 023A32C4 fc0080e2
	add      r1, r1, r0, lsr #4       ; 023A32C8 201281e0
	strh     r1, [r5, #0x1a]          ; 023A32CC ba11c5e1
	ldr      r0, [pc, #0x18]          ; 023A32D0 18009fe5
	mov      r1, r5                   ; 023A32D4 0510a0e1
	ldr      r0, [r0]                 ; 023A32D8 000090e5
	add      r0, r0, #0x188           ; 023A32DC 620f80e2
	bl       #0x33a8ba0               ; 023A32E0 2e1640eb
	mov      r0, r4                   ; 023A32E4 0400a0e1
.loc_023A32E8:
	pop      {r4, r5, r6, r7, r8, lr} ; 023A32E8 f041bde8
	bx       lr                       ; 023A32EC 1eff2fe1
	.word    0x0380FFF4          ; 023A32F0
	; HW: WiFi hardware
	.word    0x04808098          ; 023A32F4
	.word    0x00000182          ; 023A32F8
	; HW: WiFi hardware
	.word    0x04808094          ; 023A32FC


WifiHw_023A3300::
; Contains a loop
; arm at 0x023A3300, 0x1AC bytes, class: wifi_hw
; calls: Sub_0239B2AC, Sub_0239C6DC, Sub_0239CDB8, Sub_023A2CE8, Sub_023A2BB0, WifiHw_023A1DA0, WifiHw_0239CB1C, Sub_0239CC64 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 023A3300 f8402de9
	ldr      r1, [pc, #0x19c]         ; 023A3304 9c119fe5
	mov      r7, r0                   ; 023A3308 0070a0e1
	ldr      r1, [r1]                 ; 023A330C 001091e5
	add      r0, r1, #0x2c            ; 023A3310 2c0081e2
	add      r5, r0, #0x400           ; 023A3314 015b80e2
	ldrh     r0, [r5, #0x3c]          ; 023A3318 bc03d5e1
	ldr      r4, [r5, #0x90]          ; 023A331C 904095e5
	cmp      r0, #0                   ; 023A3320 000050e3
	beq      .loc_023A34A0            ; 023A3324 5d00000a
	add      r0, r7, #0x18            ; 023A3328 180087e2
	add      r1, r1, #0x3a8           ; 023A332C ea1f81e2
	bl       Sub_0239B2AC             ; 023A3330 dddfffeb
	cmp      r0, #0                   ; 023A3334 000050e3
	beq      .loc_023A34A0            ; 023A3338 5800000a
	ldrh     r1, [r7, #0x10]          ; 023A333C b011d7e1
	ldrh     r0, [r4, #0x16]          ; 023A3340 b601d4e1
	sub      r1, r1, #0x18            ; 023A3344 181041e2
	sub      r0, r0, #8               ; 023A3348 080040e2
	cmp      r1, r0                   ; 023A334C 000051e1
	bgt      .loc_023A34A0            ; 023A3350 520000ca
	add      r0, r7, #0x1e            ; 023A3354 1e0087e2
	bl       Sub_0239C6DC             ; 023A3358 dfe4ffeb
	mov      r6, r0                   ; 023A335C 0060a0e1
	cmp      r6, #0xff                ; 023A3360 ff0056e3
	beq      .loc_023A337C            ; 023A3364 0400000a
	cmp      r6, #0                   ; 023A3368 000056e3
	beq      .loc_023A33B8            ; 023A336C 1100000a
	bl       Sub_0239CDB8             ; 023A3370 90e6ffeb
	cmp      r0, #0x40                ; 023A3374 400050e3
	beq      .loc_023A33B8            ; 023A3378 0e00000a
.loc_023A337C:
	add      r0, r7, #0x1e            ; 023A337C 1e0087e2
	mov      r1, #0xc0                ; 023A3380 c010a0e3
	bl       Sub_023A2CE8             ; 023A3384 57feffeb
	cmp      r0, #0                   ; 023A3388 000050e3
	bne      .loc_023A34A0            ; 023A338C 4300001a
	add      r0, r7, #0x1e            ; 023A3390 1e0087e2
	mov      r1, #7                   ; 023A3394 0710a0e3
	mov      r2, #0                   ; 023A3398 0020a0e3
	bl       Sub_023A2BB0             ; 023A339C 03feffeb
	cmp      r0, #0                   ; 023A33A0 000050e3
	beq      .loc_023A34A0            ; 023A33A4 3d00000a
	mov      r1, #2                   ; 023A33A8 0210a0e3
	strh     r1, [r0]                 ; 023A33AC b010c0e1
	bl       WifiHw_023A1DA0          ; 023A33B0 7afaffeb
	b        .loc_023A34A0            ; 023A33B4 390000ea
.loc_023A33B8:
	cmp      r6, #0                   ; 023A33B8 000056e3
	beq      .loc_023A34A0            ; 023A33BC 3700000a
	ldrh     r1, [r7, #0x14]          ; 023A33C0 b411d7e1
	lsl      r0, r6, #0x10            ; 023A33C4 0608a0e1
	lsl      r1, r1, #0x13            ; 023A33C8 8119a0e1
	lsr      r0, r0, #0x10            ; 023A33CC 2008a0e1
	lsr      r1, r1, #0x1f            ; 023A33D0 a11fa0e1
	bl       WifiHw_0239CB1C          ; 023A33D4 d0e5ffeb
	mov      r0, r6                   ; 023A33D8 0600a0e1
	bl       Sub_0239CC64             ; 023A33DC 20e6ffeb
	mov      r0, r6                   ; 023A33E0 0600a0e1
	bl       Sub_0239CEA4             ; 023A33E4 aee6ffeb
	mov      r1, #1                   ; 023A33E8 0110a0e3
	lsl      r0, r1, r0               ; 023A33EC 1100a0e1
	lsl      r0, r0, #0x10            ; 023A33F0 0008a0e1
	ldrh     r1, [r5, #0x9a]          ; 023A33F4 ba19d5e1
	lsr      r2, r0, #0x10            ; 023A33F8 2028a0e1
	tst      r2, r1                   ; 023A33FC 010012e1
	bne      .loc_023A34A0            ; 023A3400 2600001a
	ldrh     r0, [r5, #0x98]          ; 023A3404 b809d5e1
	tst      r2, r0                   ; 023A3408 000012e1
	beq      .loc_023A34A0            ; 023A340C 2300000a
	orr      r0, r1, r2               ; 023A3410 020081e1
	strh     r0, [r5, #0x9a]          ; 023A3414 ba09c5e1
	ldrh     r1, [r4, #0x10]          ; 023A3418 b011d4e1
	mvn      r0, r2                   ; 023A341C 0200e0e1
	lsl      r0, r0, #0x10            ; 023A3420 0008a0e1
	and      r1, r1, r0, lsr #16      ; 023A3424 201801e0
	lsl      r0, r2, #0xf             ; 023A3428 8207a0e1
	strh     r1, [r4, #0x10]          ; 023A342C b011c4e1
	add      r6, r4, #0x1a            ; 023A3430 1a6084e2
	b        .loc_023A344C            ; 023A3434 040000ea
.loc_023A3438:
	ldrh     r0, [r5, #0x98]          ; 023A3438 b809d5e1
	tst      r1, r0                   ; 023A343C 000011e1
	ldrhne   r0, [r4, #0x16]          ; 023A3440 b601d411
	addne    r6, r6, r0               ; 023A3444 00608610
	lsl      r0, r1, #0xf             ; 023A3448 8107a0e1
.loc_023A344C:
	lsr      r1, r0, #0x10            ; 023A344C 2018a0e1
	cmp      r1, #1                   ; 023A3450 010051e3
	bne      .loc_023A3438            ; 023A3454 f7ffff1a
	ldrh     r1, [r7, #0x10]          ; 023A3458 b011d7e1
	add      r0, r6, #3               ; 023A345C 030086e2
	sub      r1, r1, #0x18            ; 023A3460 181041e2
	strh     r1, [r6]                 ; 023A3464 b010c6e1
	ldrh     r1, [r7, #0x12]          ; 023A3468 b211d7e1
	and      r1, r1, #0xff            ; 023A346C ff1001e2
	bl       WifiRamWrite8            ; 023A3470 aae1ffeb
	ldrh     r1, [r7, #0xe]           ; 023A3474 be10d7e1
	add      r0, r6, #2               ; 023A3478 020086e2
	and      r1, r1, #0xff            ; 023A347C ff1001e2
	bl       WifiRamWrite8            ; 023A3480 a6e1ffeb
	ldrh     r2, [r6]                 ; 023A3484 b020d6e1
	cmp      r2, #0                   ; 023A3488 000052e3
	beq      .loc_023A34A0            ; 023A348C 0300000a
	add      r0, r7, #0x2c            ; 023A3490 2c0087e2
	add      r1, r6, #8               ; 023A3494 081086e2
	add      r2, r2, #1               ; 023A3498 012082e2
	bl       #0x33ae620               ; 023A349C 5f2c40eb
.loc_023A34A0:
	pop      {r3, r4, r5, r6, r7, lr} ; 023A34A0 f840bde8
	bx       lr                       ; 023A34A4 1eff2fe1
	.word    0x0380FFF4          ; 023A34A8


WifiHw_023A34AC::
; Accesses hardware: WiFi hardware
; arm at 0x023A34AC, 0xD4 bytes, class: wifi_hw
; calls: Sub_0239B2AC
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 023A34AC 70402de9
	ldr      r4, [pc, #0xbc]          ; 023A34B0 bc409fe5
	mov      r5, r0                   ; 023A34B4 0050a0e1
	ldr      r1, [r4]                 ; 023A34B8 001094e5
	add      r0, r1, #0x300           ; 023A34BC 030c81e2
	ldrh     r0, [r0, #0x4c]          ; 023A34C0 bc04d0e1
	add      r6, r1, #0x344           ; 023A34C4 d16f81e2
	cmp      r0, #0x40                ; 023A34C8 400050e3
	movne    r0, #1                   ; 023A34CC 0100a013
	bne      .loc_023A356C            ; 023A34D0 2500001a
	add      r0, r5, #0x1e            ; 023A34D4 1e0085e2
	add      r1, r6, #0x64            ; 023A34D8 641086e2
	bl       Sub_0239B2AC             ; 023A34DC 72dfffeb
	cmp      r0, #0                   ; 023A34E0 000050e3
	beq      .loc_023A34FC            ; 023A34E4 0400000a
	add      r0, r5, #0x24            ; 023A34E8 240085e2
	add      r1, r6, #0x82            ; 023A34EC 821086e2
	bl       Sub_0239B2AC             ; 023A34F0 6ddfffeb
	cmp      r0, #0                   ; 023A34F4 000050e3
	bne      .loc_023A3504            ; 023A34F8 0100001a
.loc_023A34FC:
	mov      r0, #1                   ; 023A34FC 0100a0e3
	b        .loc_023A356C            ; 023A3500 190000ea
.loc_023A3504:
	ldrh     r0, [r5, #0x10]          ; 023A3504 b001d5e1
	ldr      r2, [pc, #0x68]          ; 023A3508 68209fe5
	sub      r1, r5, #0x10            ; 023A350C 101045e2
	sub      r3, r0, #0x1c            ; 023A3510 1c3040e2
	mov      r0, #0x18                ; 023A3514 1800a0e3
	strh     r3, [r5, #6]             ; 023A3518 b630c5e1
	strh     r2, [r1, #0xc]           ; 023A351C bc20c1e1
	strh     r0, [r1, #0xe]           ; 023A3520 be00c1e1
	ldr      r0, [r4]                 ; 023A3524 000094e5
	; HW: WiFi hardware
	ldr      r2, [pc, #0x4c]          ; 023A3528 4c209fe5
	add      r0, r0, #0x400           ; 023A352C 010b80e2
	; HW: WiFi hardware
	ldrh     r5, [r2]                 ; 023A3530 b050d2e1
	ldrh     r2, [r2, #4]             ; 023A3534 b420d2e1
	ldrh     r3, [r0, #0xe2]          ; 023A3538 b23ed0e1
	and      r0, r2, #0x8000          ; 023A353C 020902e2
	ldrh     ip, [r1, #0x18]          ; 023A3540 b8c1d1e1
	and      r2, r5, #0x8000          ; 023A3544 022905e2
	orr      r0, r3, r0, asr #4       ; 023A3548 400283e1
	orr      r0, r0, r2, asr #3       ; 023A354C c20180e1
	lsl      r0, r0, #0x10            ; 023A3550 0008a0e1
	orr      r0, ip, r0, lsr #16      ; 023A3554 20088ce1
	strh     r0, [r1, #0x18]          ; 023A3558 b801c1e1
	ldr      r0, [r4]                 ; 023A355C 000094e5
	add      r0, r0, #0x188           ; 023A3560 620f80e2
	bl       #0x33a8ba0               ; 023A3564 8d1540eb
	mov      r0, #0                   ; 023A3568 0000a0e3
.loc_023A356C:
	pop      {r4, r5, r6, lr}         ; 023A356C 7040bde8
	bx       lr                       ; 023A3570 1eff2fe1
	.word    0x0380FFF4          ; 023A3574
	.word    0x00000185          ; 023A3578
	; HW: WiFi hardware
	.word    0x04808094          ; 023A357C


WifiHw_023A3580::
; Accesses hardware: WiFi hardware
; Uses multiply instructions
; arm at 0x023A3580, 0x63C bytes, class: wifi_hw
; calls: WifiHw_0239C784, WifiHw_0239CAFC, Sub_023A4968, WifiRamRead8, WifiHw_023A3F28, Sub_0239B9DC, WifiHw_0239A770, Sub_0239CC04 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A3580 f04f2de9
	sub      sp, sp, #0x4c            ; 023A3584 4cd04de2
	ldr      r1, [pc, #0x60c]         ; 023A3588 0c169fe5
	mov      sl, r0                   ; 023A358C 00a0a0e1
	ldr      r3, [r1]                 ; 023A3590 003091e5
	add      r0, sl, #0x1e            ; 023A3594 1e008ae2
	ldr      r2, [r3, #0x574]         ; 023A3598 742593e5
	add      r1, r3, #4               ; 023A359C 041083e2
	add      r2, r2, #1               ; 023A35A0 012082e2
	str      r2, [r3, #0x574]         ; 023A35A4 742583e5
	add      r7, r3, #0x344           ; 023A35A8 d17f83e2
	add      r4, r1, #0x400           ; 023A35AC 014b81e2
	add      r8, r3, #0x31c           ; 023A35B0 c78f83e2
	add      sb, r3, #0x17c           ; 023A35B4 5f9f83e2
	mov      r6, #0                   ; 023A35B8 0060a0e3
	bl       WifiHw_0239C784          ; 023A35BC 70e4ffeb
	mov      fp, r0                   ; 023A35C0 00b0a0e1
	lsl      r0, fp, #0x10            ; 023A35C4 0b08a0e1
	lsr      r0, r0, #0x10            ; 023A35C8 2008a0e1
	strh     r0, [sl, #2]             ; 023A35CC b200cae1
	cmp      fp, #0xff                ; 023A35D0 ff005be3
	beq      .loc_023A3B90            ; 023A35D4 6d01000a
	ldrh     r1, [sl, #0x12]          ; 023A35D8 b211dae1
	bl       WifiHw_0239CAFC          ; 023A35DC 46e5ffeb
	ldrh     r5, [sl, #6]             ; 023A35E0 b650dae1
	cmp      r5, #0xc                 ; 023A35E4 0c0055e3
	bls      .loc_023A3B90            ; 023A35E8 6801009a
	add      r1, sp, #0x20            ; 023A35EC 20108de2
	mov      r0, r6                   ; 023A35F0 0600a0e1
	mov      r2, #0x2c                ; 023A35F4 2c20a0e3
	bl       #0x33ae63c               ; 023A35F8 0f2c40eb
	add      r2, sl, #0x38            ; 023A35FC 38208ae2
	sub      r1, r5, #0xc             ; 023A3600 0c1045e2
	mov      r0, #2                   ; 023A3604 0200a0e3
	str      r2, [sp, #0x20]          ; 023A3608 20208de5
	strh     r1, [sp, #0x28]          ; 023A360C b812cde1
	strh     r0, [sp, #0x2a]          ; 023A3610 ba02cde1
	ldrh     r0, [r7, #0x1e]          ; 023A3614 be01d7e1
	cmp      r0, #0                   ; 023A3618 000050e3
	ldrheq   r0, [sp, #0x2a]          ; 023A361C ba02dd01
	orreq    r0, r0, #1               ; 023A3620 01008003
	strheq   r0, [sp, #0x2a]          ; 023A3624 ba02cd01
	mov      r0, #0x38                ; 023A3628 3800a0e3
	strh     r0, [sp, #0x2c]          ; 023A362C bc02cde1
	ldrh     r1, [sl, #8]             ; 023A3630 b810dae1
	add      r0, sp, #0x20            ; 023A3634 20008de2
	strh     r1, [sp, #0x24]          ; 023A3638 b412cde1
	ldrh     r1, [sl, #0x36]          ; 023A363C b613dae1
	strh     r1, [sp, #0x26]          ; 023A3640 b612cde1
	bl       Sub_023A4968             ; 023A3644 c70400eb
	ldr      r5, [sp, #0x40]          ; 023A3648 40509de5
	cmp      r5, #0                   ; 023A364C 000055e3
	beq      .loc_023A3684            ; 023A3650 0b00000a
	ldrh     r0, [sl, #0x16]          ; 023A3654 b601dae1
	tst      r0, #0x8000              ; 023A3658 020910e3
	beq      .loc_023A3684            ; 023A365C 0800000a
	add      r0, r5, #6               ; 023A3660 060085e2
	bl       WifiRamRead8             ; 023A3664 38e1ffeb
	str      r0, [sp]                 ; 023A3668 00008de5
	add      r0, r5, #7               ; 023A366C 070085e2
	bl       WifiRamRead8             ; 023A3670 35e1ffeb
	ldr      r1, [sp]                 ; 023A3674 00109de5
	; HW: WiFi hardware
	ldr      r2, [pc, #0x520]         ; 023A3678 20259fe5
	add      r0, r1, r0, lsl #8       ; 023A367C 000481e0
	; HW: WiFi hardware
	strh     r0, [r2]                 ; 023A3680 b000c2e1
.loc_023A3684:
	ldrh     r1, [r4]                 ; 023A3684 b010d4e1
	cmp      r1, #0x13                ; 023A3688 130051e3
	ldreq    r0, [r4, #0x18]          ; 023A368C 18009405
	ldrheq   r0, [r0, #0x38]          ; 023A3690 b803d001
	cmpeq    r0, #1                   ; 023A3694 01005003
	bne      .loc_023A36BC            ; 023A3698 0700001a
	ldrh     r0, [sp, #0x2a]          ; 023A369C ba02dde1
	and      r0, r0, #9               ; 023A36A0 090000e2
	cmp      r0, #9                   ; 023A36A4 090050e3
	bne      .loc_023A3B78            ; 023A36A8 3201001a
	add      r1, sp, #0x20            ; 023A36AC 20108de2
	mov      r0, sl                   ; 023A36B0 0a00a0e1
	bl       WifiHw_023A3F28          ; 023A36B4 1b0200eb
	b        .loc_023A3B78            ; 023A36B8 2e0100ea
.loc_023A36BC:
	ldrh     r0, [sp, #0x2a]          ; 023A36BC ba02dde1
	tst      r0, #8                   ; 023A36C0 080010e3
	beq      .loc_023A3B78            ; 023A36C4 2b01000a
	cmp      r1, #0x21                ; 023A36C8 210051e3
	bne      .loc_023A3844            ; 023A36CC 5c00001a
	bl       Sub_0239B9DC             ; 023A36D0 c1e0ffeb
	ldrh     r0, [sp, #0x2a]          ; 023A36D4 ba02dde1
	and      r0, r0, #0x30            ; 023A36D8 300000e2
	cmp      r0, #0x30                ; 023A36DC 300050e3
	movne    r0, #0xc                 ; 023A36E0 0c00a013
	strhne   r0, [r4, #4]             ; 023A36E4 b400c411
	movne    r0, #0xa                 ; 023A36E8 0a00a013
	strhne   r0, [r4, #6]             ; 023A36EC b600c411
	bne      .loc_023A3820            ; 023A36F0 4a00001a
	ldrh     r0, [sl, #0x34]          ; 023A36F4 b403dae1
	cmp      r0, #0x3e8               ; 023A36F8 fa0f50e3
	movhi    r0, #0xc                 ; 023A36FC 0c00a083
	strhhi   r0, [r4, #4]             ; 023A3700 b400c481
	movhi    r0, #1                   ; 023A3704 0100a083
	strhhi   r0, [r4, #6]             ; 023A3708 b600c481
	bhi      .loc_023A3820            ; 023A370C 4300008a
	mov      r1, #0                   ; 023A3710 0010a0e3
	strh     r1, [r4, #4]             ; 023A3714 b410c4e1
	ldrh     r0, [sp, #0x2c]          ; 023A3718 bc02dde1
	tst      r0, #2                   ; 023A371C 020010e3
	beq      .loc_023A3738            ; 023A3720 0400000a
	ldrh     r0, [sp, #0x2a]          ; 023A3724 ba02dde1
	tst      r0, #2                   ; 023A3728 020010e3
	bne      .loc_023A3738            ; 023A372C 0100001a
	ldrh     r0, [sp, #0x32]          ; 023A3730 b203dde1
	bl       WifiHw_0239A770          ; 023A3734 0ddcffeb
.loc_023A3738:
	ldrh     r1, [sp, #0x36]          ; 023A3738 b613dde1
	mov      r0, fp                   ; 023A373C 0b00a0e1
	bl       Sub_0239CC04             ; 023A3740 2fe5ffeb
	ldrh     r0, [r7, #0xc]           ; 023A3744 bc00d7e1
	cmp      r0, #2                   ; 023A3748 020050e3
	bne      .loc_023A37C8            ; 023A374C 1d00001a
	ldr      r5, [sp, #0x48]          ; 023A3750 48509de5
	cmp      r5, #0                   ; 023A3754 000055e3
	beq      .loc_023A37B4            ; 023A3758 1500000a
	add      r0, r5, #6               ; 023A375C 060085e2
	bl       WifiRamRead8             ; 023A3760 f9e0ffeb
	str      r0, [sp, #4]             ; 023A3764 04008de5
	add      r0, r5, #7               ; 023A3768 070085e2
	bl       WifiRamRead8             ; 023A376C f6e0ffeb
	ldr      r1, [sp, #4]             ; 023A3770 04109de5
	add      r0, r1, r0, lsl #8       ; 023A3774 000481e0
	lsl      r0, r0, #0x10            ; 023A3778 0008a0e1
	lsr      r0, r0, #0x10            ; 023A377C 2008a0e1
	mov      r1, #1                   ; 023A3780 0110a0e3
	bl       WifiHw_02399FBC          ; 023A3784 0cdaffeb
	ldr      r0, [sp, #0x48]          ; 023A3788 48009de5
	add      r0, r0, #8               ; 023A378C 080080e2
	bl       WifiRamRead8             ; 023A3790 ede0ffeb
	mov      r5, r0                   ; 023A3794 0050a0e1
	ldr      r0, [sp, #0x48]          ; 023A3798 48009de5
	add      r0, r0, #9               ; 023A379C 090080e2
	bl       WifiRamRead8             ; 023A37A0 e9e0ffeb
	add      r1, r5, r0, lsl #8       ; 023A37A4 001485e0
	ldr      r0, [pc, #0x3f4]         ; 023A37A8 f4039fe5
	strh     r1, [r0]                 ; 023A37AC b010c0e1
	b        .loc_023A37C8            ; 023A37B0 040000ea
.loc_023A37B4:
	ldr      r0, [pc, #0x3ec]         ; 023A37B4 ec039fe5
	mov      r1, #1                   ; 023A37B8 0110a0e3
	bl       WifiHw_02399FBC          ; 023A37BC fed9ffeb
	ldr      r0, [pc, #0x3dc]         ; 023A37C0 dc039fe5
	strh     r6, [r0]                 ; 023A37C4 b060c0e1
.loc_023A37C8:
	ldr      r0, [sp, #0x44]          ; 023A37C8 44009de5
	add      r0, r0, #3               ; 023A37CC 030080e2
	bl       WifiRamRead8             ; 023A37D0 dde0ffeb
	bl       WifiHw_0239A5A0          ; 023A37D4 71dbffeb
	ldr      r0, [sp, #0x44]          ; 023A37D8 44009de5
	add      r0, r0, #2               ; 023A37DC 020080e2
	bl       WifiRamRead8             ; 023A37E0 d9e0ffeb
	strh     r0, [r7, #0x76]          ; 023A37E4 b607c7e1
	ldrh     r0, [sl, #0x34]          ; 023A37E8 b403dae1
	bl       WifiHw_0239A548          ; 023A37EC 55dbffeb
	mov      r0, #1                   ; 023A37F0 0100a0e3
	strh     r0, [r7, #0x12]          ; 023A37F4 b201c7e1
	strh     r0, [r7, #0x1a]          ; 023A37F8 ba01c7e1
	ldrh     r0, [r7, #0xc]           ; 023A37FC bc00d7e1
	cmp      r0, #2                   ; 023A3800 020050e3
	; HW: WiFi hardware
	ldreq    r0, [pc, #0x3a0]         ; 023A3804 a0039f05
	moveq    r1, #3                   ; 023A3808 0310a003
	; HW: WiFi hardware
	strheq   r1, [r0]                 ; 023A380C b010c001
	; HW: WiFi hardware
	ldr      r1, [pc, #0x398]         ; 023A3810 98139fe5
	; HW: WiFi hardware
	ldrh     r0, [r1]                 ; 023A3814 b000d1e1
	orr      r0, r0, #1               ; 023A3818 010080e3
	; HW: WiFi hardware
	strh     r0, [r1]                 ; 023A381C b000c1e1
.loc_023A3820:
	ldr      r0, [r4, #0x1c]          ; 023A3820 1c0094e5
	add      r1, sl, #0x1e            ; 023A3824 1e108ae2
	add      r0, r0, #8               ; 023A3828 080080e2
	bl       Sub_0239AF1C             ; 023A382C baddffeb
	mov      r2, #0x25                ; 023A3830 2520a0e3
	mov      r0, #2                   ; 023A3834 0200a0e3
	mov      r1, #1                   ; 023A3838 0110a0e3
	strh     r2, [r4]                 ; 023A383C b020c4e1
	bl       #0x33a83f4               ; 023A3840 eb1240eb
.loc_023A3844:
	ldrh     r0, [r7, #0xc]           ; 023A3844 bc00d7e1
	cmp      r0, #2                   ; 023A3848 020050e3
	beq      .loc_023A385C            ; 023A384C 0200000a
	cmp      r0, #3                   ; 023A3850 030050e3
	beq      .loc_023A391C            ; 023A3854 3000000a
	b        .loc_023A3B60            ; 023A3858 c00000ea
.loc_023A385C:
	ldr      r4, [sp, #0x48]          ; 023A385C 48409de5
	cmp      r4, #0                   ; 023A3860 000054e3
	beq      .loc_023A391C            ; 023A3864 2c00000a
	add      r0, r4, #6               ; 023A3868 060084e2
	bl       WifiRamRead8             ; 023A386C b6e0ffeb
	mov      r5, r0                   ; 023A3870 0050a0e1
	add      r0, r4, #7               ; 023A3874 070084e2
	bl       WifiRamRead8             ; 023A3878 b3e0ffeb
	add      r0, r5, r0, lsl #8       ; 023A387C 000485e0
	lsl      r0, r0, #0x10            ; 023A3880 0008a0e1
	lsr      r0, r0, #0x10            ; 023A3884 2008a0e1
	mov      r1, r6                   ; 023A3888 0610a0e1
	bl       WifiHw_02399FBC          ; 023A388C cad9ffeb
	ldr      r0, [sp, #0x48]          ; 023A3890 48009de5
	add      r0, r0, #8               ; 023A3894 080080e2
	bl       WifiRamRead8             ; 023A3898 abe0ffeb
	mov      r4, r0                   ; 023A389C 0040a0e1
	ldr      r0, [sp, #0x48]          ; 023A38A0 48009de5
	add      r0, r0, #9               ; 023A38A4 090080e2
	bl       WifiRamRead8             ; 023A38A8 a7e0ffeb
	add      r1, r4, r0, lsl #8       ; 023A38AC 001484e0
	ldr      r0, [pc, #0x2ec]         ; 023A38B0 ec029fe5
	strh     r1, [r0]                 ; 023A38B4 b010c0e1
	ldr      r0, [sp, #0x48]          ; 023A38B8 48009de5
	add      r0, r0, #1               ; 023A38BC 010080e2
	bl       WifiRamRead8             ; 023A38C0 a1e0ffeb
	sub      r0, r0, #8               ; 023A38C4 080040e2
	strh     r0, [r7, #0xa0]          ; 023A38C8 b00ac7e1
	ldrh     r0, [r7, #0xa0]          ; 023A38CC b00ad7e1
	cmp      r0, #0x80                ; 023A38D0 800050e3
	strhhi   r6, [r7, #0xa0]          ; 023A38D4 b06ac781
	ldrh     r2, [r7, #0xa0]          ; 023A38D8 b02ad7e1
	cmp      r2, #0                   ; 023A38DC 000052e3
	beq      .loc_023A391C            ; 023A38E0 0d00000a
	ldr      r0, [sp, #0x48]          ; 023A38E4 48009de5
	ldr      r1, [r7, #0x9c]          ; 023A38E8 9c1097e5
	tst      r0, #1                   ; 023A38EC 010010e3
	beq      .loc_023A390C            ; 023A38F0 0500000a
	add      r0, r0, #9               ; 023A38F4 090080e2
	add      r2, r2, #2               ; 023A38F8 022082e2
	bl       #0x33ae620               ; 023A38FC 472b40eb
	mov      r0, #1                   ; 023A3900 0100a0e3
	strh     r0, [r7, #0xa2]          ; 023A3904 b20ac7e1
	b        .loc_023A391C            ; 023A3908 030000ea
.loc_023A390C:
	add      r0, r0, #0xa             ; 023A390C 0a0080e2
	add      r2, r2, #1               ; 023A3910 012082e2
	bl       #0x33ae620               ; 023A3914 412b40eb
	strh     r6, [r7, #0xa2]          ; 023A3918 b26ac7e1
.loc_023A391C:
	mov      r0, fp                   ; 023A391C 0b00a0e1
	strh     r6, [r7, #0x80]          ; 023A3920 b068c7e1
	bl       Sub_0239CC64             ; 023A3924 cee4ffeb
	add      r0, sl, #0x2c            ; 023A3928 2c008ae2
	add      fp, sp, #0x18            ; 023A392C 18b08de2
	ldm      r0, {r2, r3}             ; 023A3930 0c0090e8
	stm      fp, {r2, r3}             ; 023A3934 0c008be8
	ldrh     r0, [r7, #0x6e]          ; 023A3938 be06d7e1
	ldr      r1, [sp, #0x1c]          ; 023A393C 1c109de5
	lsl      r5, r0, #0xa             ; 023A3940 0055a0e1
	ldr      r0, [sp, #0x18]          ; 023A3944 18009de5
	mov      r2, r5                   ; 023A3948 0520a0e1
	mov      r3, #0                   ; 023A394C 0030a0e3
	bl       #0x33ab3e4               ; 023A3950 a31e40eb
	adds     r3, r0, #1               ; 023A3954 013090e2
	adc      r2, r1, r6               ; 023A3958 0620a1e0
	umull    r1, r0, r3, r5           ; 023A395C 931580e0
	mla      r0, r2, r5, r0           ; 023A3960 920520e0
	str      r0, [sp, #0x1c]          ; 023A3964 1c008de5
	ldrh     r0, [fp, #6]             ; 023A3968 b600dbe1
	; HW: WiFi hardware
	ldr      r4, [pc, #0x240]         ; 023A396C 40429fe5
	str      r1, [sp, #0x18]          ; 023A3970 18108de5
	; HW: WiFi hardware
	strh     r0, [r4]                 ; 023A3974 b000c4e1
	ldrh     r0, [fp, #4]             ; 023A3978 b400dbe1
	; HW: WiFi hardware
	strh     r0, [r4, #-2]            ; 023A397C b20044e1
	ldrh     r0, [fp, #2]             ; 023A3980 b200dbe1
	; HW: WiFi hardware
	strh     r0, [r4, #-4]            ; 023A3984 b40044e1
	ldrh     r0, [fp]                 ; 023A3988 b000dbe1
	orr      r0, r0, #1               ; 023A398C 010080e3
	; HW: WiFi hardware
	strh     r0, [r4, #-6]            ; 023A3990 b60044e1
	ldrh     r0, [r7, #0xc]           ; 023A3994 bc00d7e1
	cmp      r0, #2                   ; 023A3998 020050e3
	bne      .loc_023A3A6C            ; 023A399C 3200001a
	ldrh     r0, [r7, #0x1a]          ; 023A39A0 ba01d7e1
	cmp      r0, #0                   ; 023A39A4 000050e3
	beq      .loc_023A3A6C            ; 023A39A8 2f00000a
	ldr      r0, [sp, #0x18]          ; 023A39AC 18009de5
	ldr      r1, [sp, #0x1c]          ; 023A39B0 1c109de5
	subs     r2, r0, r5               ; 023A39B4 052050e0
	mov      r0, #0                   ; 023A39B8 0000a0e3
	sbc      r0, r1, r0               ; 023A39BC 0000c1e0
	str      r2, [sp, #0x18]          ; 023A39C0 18208de5
	str      r0, [sp, #0x1c]          ; 023A39C4 1c008de5
	bl       #0x33ae3cc               ; 023A39C8 7f2a40eb
	; HW: WiFi hardware
	ldrh     r3, [r4, #2]             ; 023A39CC b230d4e1
	; HW: WiFi hardware
	ldrh     r2, [r4, #4]             ; 023A39D0 b420d4e1
	; HW: WiFi hardware
	ldrh     r1, [r4, #6]             ; 023A39D4 b610d4e1
	; HW: WiFi hardware
	ldrh     fp, [r4, #8]             ; 023A39D8 b8b0d4e1
	; HW: WiFi hardware
	ldrh     r5, [r4, #2]             ; 023A39DC b250d4e1
	strh     r3, [sp, #0x10]          ; 023A39E0 b031cde1
	; HW: WiFi hardware
	ldrh     r3, [r4, #4]             ; 023A39E4 b430d4e1
	strh     r2, [sp, #0x12]          ; 023A39E8 b221cde1
	; HW: WiFi hardware
	ldrh     r2, [r4, #6]             ; 023A39EC b620d4e1
	strh     r1, [sp, #0x14]          ; 023A39F0 b411cde1
	; HW: WiFi hardware
	ldrh     r1, [r4, #8]             ; 023A39F4 b810d4e1
	strh     r5, [sp, #8]             ; 023A39F8 b850cde1
	strh     fp, [sp, #0x16]          ; 023A39FC b6b1cde1
	strh     r3, [sp, #0xa]           ; 023A3A00 ba30cde1
	strh     r2, [sp, #0xc]           ; 023A3A04 bc20cde1
	strh     r1, [sp, #0xe]           ; 023A3A08 be10cde1
	bl       #0x33ae3e0               ; 023A3A0C 732a40eb
	ldrh     r1, [sp, #0x10]          ; 023A3A10 b011dde1
	ldrh     r0, [sp, #8]             ; 023A3A14 b800dde1
	cmp      r1, r0                   ; 023A3A18 000051e1
	bhs      .loc_023A3A30            ; 023A3A1C 0300002a
	ldr      r1, [sp, #0x10]          ; 023A3A20 10109de5
	ldr      r0, [sp, #0x18]          ; 023A3A24 18009de5
	ldr      r2, [sp, #0x14]          ; 023A3A28 14209de5
	b        .loc_023A3A3C            ; 023A3A2C 020000ea
.loc_023A3A30:
	ldr      r1, [sp, #8]             ; 023A3A30 08109de5
	ldr      r0, [sp, #0x18]          ; 023A3A34 18009de5
	ldr      r2, [sp, #0xc]           ; 023A3A38 0c209de5
.loc_023A3A3C:
	subs     r0, r1, r0               ; 023A3A3C 000051e0
	ldr      r1, [sp, #0x1c]          ; 023A3A40 1c109de5
	sbc      r1, r2, r1               ; 023A3A44 0110c2e0
	ldrh     r2, [r8, #0x20]          ; 023A3A48 b022d8e1
	lsr      r0, r0, #0xa             ; 023A3A4C 2005a0e1
	orr      r0, r0, r1, lsl #22      ; 023A3A50 010b80e1
	cmp      r0, r2                   ; 023A3A54 020050e1
	; HW: WiFi hardware
	ldrlo    r1, [pc, #0x158]         ; 023A3A58 58119f35
	sublo    r0, r2, r0               ; 023A3A5C 00004230
	; HW: WiFi hardware
	strhlo   r0, [r1]                 ; 023A3A60 b000c131
	; HW: WiFi hardware
	ldrhs    r0, [pc, #0x14c]         ; 023A3A64 4c019f25
	; HW: WiFi hardware
	strhhs   r6, [r0]                 ; 023A3A68 b060c021
.loc_023A3A6C:
	ldrh     r0, [r7, #8]             ; 023A3A6C b800d7e1
	cmp      r0, #0x40                ; 023A3A70 400050e3
	bne      .loc_023A3B60            ; 023A3A74 3900001a
	ldr      r1, [sp, #0x44]          ; 023A3A78 44109de5
	cmp      r1, #0                   ; 023A3A7C 000051e3
	beq      .loc_023A3B60            ; 023A3A80 3600000a
	ldrh     r0, [r7, #0xe]           ; 023A3A84 be00d7e1
	cmp      r0, #1                   ; 023A3A88 010050e3
	bne      .loc_023A3B60            ; 023A3A8C 3300001a
	add      r0, r1, #2               ; 023A3A90 020081e2
	bl       WifiRamRead8             ; 023A3A94 2ce0ffeb
	ldrh     r1, [r7, #0x76]          ; 023A3A98 b617d7e1
	cmp      r1, r0                   ; 023A3A9C 000051e1
	strhne   r0, [r7, #0x76]          ; 023A3AA0 b607c711
	strh     r6, [r7, #0x8e]          ; 023A3AA4 be68c7e1
	cmp      r0, #0                   ; 023A3AA8 000050e3
	bne      .loc_023A3ACC            ; 023A3AAC 0600001a
	ldr      r0, [sp, #0x44]          ; 023A3AB0 44009de5
	add      r0, r0, #4               ; 023A3AB4 040080e2
	bl       WifiRamRead8             ; 023A3AB8 23e0ffeb
	tst      r0, #1                   ; 023A3ABC 010010e3
	ldrhne   r0, [r7, #0x8e]          ; 023A3AC0 be08d711
	orrne    r0, r0, #1               ; 023A3AC4 01008013
	strhne   r0, [r7, #0x8e]          ; 023A3AC8 be08c711
.loc_023A3ACC:
	ldr      r0, [sp, #0x44]          ; 023A3ACC 44009de5
	add      r0, r0, #4               ; 023A3AD0 040080e2
	bl       WifiRamRead8             ; 023A3AD4 1ce0ffeb
	ldr      r1, [sp, #0x44]          ; 023A3AD8 44109de5
	and      r5, r0, #0xfe            ; 023A3ADC fe5000e2
	add      r0, r1, #1               ; 023A3AE0 010081e2
	lsl      r4, r5, #3               ; 023A3AE4 8541a0e1
	bl       WifiRamRead8             ; 023A3AE8 17e0ffeb
	ldrh     r1, [r7, #0x6a]          ; 023A3AEC ba16d7e1
	add      r0, r5, r0               ; 023A3AF0 000085e0
	cmp      r1, r5, lsl #3           ; 023A3AF4 850151e1
	sub      r0, r0, #3               ; 023A3AF8 030040e2
	blo      .loc_023A3B3C            ; 023A3AFC 0e00003a
	cmp      r1, r0, lsl #3           ; 023A3B00 800151e1
	bhi      .loc_023A3B3C            ; 023A3B04 0c00008a
	ldr      r0, [sp, #0x44]          ; 023A3B08 44009de5
	sub      r4, r1, r4               ; 023A3B0C 044041e0
	add      r0, r0, #5               ; 023A3B10 050080e2
	add      r0, r0, r4, lsr #3       ; 023A3B14 a40180e0
	bl       WifiRamRead8             ; 023A3B18 0be0ffeb
	and      r2, r4, #7               ; 023A3B1C 072004e2
	mov      r1, #1                   ; 023A3B20 0110a0e3
	tst      r0, r1, lsl r2           ; 023A3B24 110210e1
	beq      .loc_023A3B3C            ; 023A3B28 0300000a
	ldrh     r0, [r7, #0x8e]          ; 023A3B2C be08d7e1
	orr      r0, r0, #2               ; 023A3B30 020080e3
	strh     r0, [r7, #0x8e]          ; 023A3B34 be08c7e1
	bl       WifiHw_023A1E2C          ; 023A3B38 bbf8ffeb
.loc_023A3B3C:
	ldrh     r0, [sb, #0x20]          ; 023A3B3C b002d9e1
	cmp      r0, #0                   ; 023A3B40 000050e3
	ldrheq   r0, [sb, #0x2c]          ; 023A3B44 bc02d901
	cmpeq    r0, #0                   ; 023A3B48 00005003
	ldrheq   r0, [r7, #0x8e]          ; 023A3B4C be08d701
	cmpeq    r0, #0                   ; 023A3B50 00005003
	bne      .loc_023A3B60            ; 023A3B54 0100001a
	mov      r0, #1                   ; 023A3B58 0100a0e3
	bl       WifiHw_0239AB0C          ; 023A3B5C eadbffeb
.loc_023A3B60:
	ldrh     r0, [r8, #0x1e]          ; 023A3B60 be01d8e1
	lsl      r0, r0, #0x19            ; 023A3B64 800ca0e1
	lsrs     r0, r0, #0x1f            ; 023A3B68 a00fb0e1
	beq      .loc_023A3B78            ; 023A3B6C 0100000a
	mov      r0, sl                   ; 023A3B70 0a00a0e1
	bl       Sub_0239ED04             ; 023A3B74 62ecffeb
.loc_023A3B78:
	ldr      r2, [sp, #0x3c]          ; 023A3B78 3c209de5
	cmp      r2, #0                   ; 023A3B7C 000052e3
	beq      .loc_023A3B90            ; 023A3B80 0200000a
	ldrh     r0, [sp, #0x32]          ; 023A3B84 b203dde1
	mov      r1, sl                   ; 023A3B88 0a10a0e1
	bl       Sub_023A5844             ; 023A3B8C 2c0700eb
.loc_023A3B90:
	add      sp, sp, #0x4c            ; 023A3B90 4cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A3B94 f04fbde8
	bx       lr                       ; 023A3B98 1eff2fe1
	.word    0x0380FFF4          ; 023A3B9C
	; HW: WiFi hardware
	.word    0x0480810C          ; 023A3BA0
	.word    0x0380FFF0          ; 023A3BA4
	.word    0x0000FFFF          ; 023A3BA8
	; HW: WiFi hardware
	.word    0x04808048          ; 023A3BAC
	; HW: WiFi hardware
	.word    0x04808038          ; 023A3BB0
	; HW: WiFi hardware
	.word    0x048080F6          ; 023A3BB4
	; HW: WiFi hardware
	.word    0x04808134          ; 023A3BB8


Sub_023A3BBC::
; General logic (not yet identified)
; arm at 0x023A3BBC, 0xE0 bytes
; calls: Sub_0239CDB8, WifiHw_0239CA18, Sub_0239EBC0, WifiHw_023A1A94, Sub_023A23A8, Sub_023A2BB0, WifiHw_023A1DA0, Sub_0239B2AC ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 023A3BBC 38402de9
	ldr      r1, [pc, #0xd0]          ; 023A3BC0 d0109fe5
	mov      r4, r0                   ; 023A3BC4 0040a0e1
	ldr      r0, [r1]                 ; 023A3BC8 000091e5
	ldrh     r5, [r4, #2]             ; 023A3BCC b250d4e1
	add      r1, r0, #0x344           ; 023A3BD0 d11f80e2
	ldrh     r0, [r1, #0xc]           ; 023A3BD4 bc00d1e1
	cmp      r0, #1                   ; 023A3BD8 010050e3
	beq      .loc_023A3BF0            ; 023A3BDC 0300000a
	cmp      r0, #2                   ; 023A3BE0 020050e3
	cmpne    r0, #3                   ; 023A3BE4 03005013
	beq      .loc_023A3C58            ; 023A3BE8 1a00000a
	b        .loc_023A3C90            ; 023A3BEC 270000ea
.loc_023A3BF0:
	mov      r0, r5                   ; 023A3BF0 0500a0e1
	bl       Sub_0239CDB8             ; 023A3BF4 6fe4ffeb
	cmp      r0, #0x40                ; 023A3BF8 400050e3
	bne      .loc_023A3C28            ; 023A3BFC 0900001a
	lsl      r0, r5, #0x10            ; 023A3C00 0508a0e1
	lsr      r0, r0, #0x10            ; 023A3C04 2008a0e1
	mov      r1, #0x30                ; 023A3C08 3010a0e3
	bl       WifiHw_0239CA18          ; 023A3C0C 81e3ffeb
	ldrh     r1, [r4, #0x2c]          ; 023A3C10 bc12d4e1
	add      r0, r4, #0x1e            ; 023A3C14 1e0084e2
	bl       Sub_0239EBC0             ; 023A3C18 e8ebffeb
	mov      r0, r5                   ; 023A3C1C 0500a0e1
	bl       WifiHw_023A1A94          ; 023A3C20 9bf7ffeb
	b        .loc_023A3C90            ; 023A3C24 190000ea
.loc_023A3C28:
	cmp      r0, #0x30                ; 023A3C28 300050e3
	add      r0, r4, #0x1e            ; 023A3C2C 1e0084e2
	mov      r1, #7                   ; 023A3C30 0710a0e3
	bne      .loc_023A3C40            ; 023A3C34 0100001a
	bl       Sub_023A23A8             ; 023A3C38 daf9ffeb
	b        .loc_023A3C48            ; 023A3C3C 010000ea
.loc_023A3C40:
	mov      r2, #1                   ; 023A3C40 0120a0e3
	bl       Sub_023A2BB0             ; 023A3C44 d9fbffeb
.loc_023A3C48:
	cmp      r0, #0                   ; 023A3C48 000050e3
	beq      .loc_023A3C90            ; 023A3C4C 0f00000a
	bl       WifiHw_023A1DA0          ; 023A3C50 52f8ffeb
	b        .loc_023A3C90            ; 023A3C54 0d0000ea
.loc_023A3C58:
	ldrh     r0, [r1, #8]             ; 023A3C58 b800d1e1
	cmp      r0, #0x40                ; 023A3C5C 400050e3
	bne      .loc_023A3C90            ; 023A3C60 0a00001a
	add      r0, r4, #0x1e            ; 023A3C64 1e0084e2
	add      r1, r1, #0x82            ; 023A3C68 821081e2
	bl       Sub_0239B2AC             ; 023A3C6C 8eddffeb
	cmp      r0, #0                   ; 023A3C70 000050e3
	beq      .loc_023A3C90            ; 023A3C74 0500000a
	mov      r0, #0x30                ; 023A3C78 3000a0e3
	bl       #0x33a9004               ; 023A3C7C e01440eb
	bl       WifiHw_0239AE80          ; 023A3C80 7edcffeb
	ldrh     r1, [r4, #0x2c]          ; 023A3C84 bc12d4e1
	add      r0, r4, #0x1e            ; 023A3C88 1e0084e2
	bl       Sub_0239EBC0             ; 023A3C8C cbebffeb
.loc_023A3C90:
	pop      {r3, r4, r5, lr}         ; 023A3C90 3840bde8
	bx       lr                       ; 023A3C94 1eff2fe1
	.word    0x0380FFF4          ; 023A3C98


Sub_023A3C9C::
; General logic (not yet identified)
; arm at 0x023A3C9C, 0x1D8 bytes
; calls: Sub_023A2CE8, Sub_0239CDB8, Sub_023A2BB0, WifiHw_023A1DA0, WifiHw_0239CA18, Sub_0239EBC0, Sub_0239CEA4, Sub_023A4968 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 023A3C9C f8412de9
	sub      sp, sp, #0x2c            ; 023A3CA0 2cd04de2
	ldr      r1, [pc, #0x1c0]         ; 023A3CA4 c0119fe5
	mov      r7, r0                   ; 023A3CA8 0070a0e1
	ldr      r0, [r1]                 ; 023A3CAC 000091e5
	ldrh     r5, [r7, #6]             ; 023A3CB0 b650d7e1
	add      r4, r0, #0x31c           ; 023A3CB4 c74f80e2
	cmp      r5, #4                   ; 023A3CB8 040055e3
	bls      .loc_023A3E60            ; 023A3CBC 6700009a
	add      r0, r0, #0x300           ; 023A3CC0 030c80e2
	ldrh     r0, [r0, #0x50]          ; 023A3CC4 b005d0e1
	cmp      r0, #1                   ; 023A3CC8 010050e3
	bne      .loc_023A3E60            ; 023A3CCC 6300001a
	add      r0, r7, #0x1e            ; 023A3CD0 1e0087e2
	mov      r1, #0x10                ; 023A3CD4 1010a0e3
	bl       Sub_023A2CE8             ; 023A3CD8 02fcffeb
	cmp      r0, #0                   ; 023A3CDC 000050e3
	bne      .loc_023A3E60            ; 023A3CE0 5e00001a
	ldrh     r6, [r7, #2]             ; 023A3CE4 b260d7e1
	cmp      r6, #0                   ; 023A3CE8 000056e3
	beq      .loc_023A3D00            ; 023A3CEC 0300000a
	mov      r0, r6                   ; 023A3CF0 0600a0e1
	bl       Sub_0239CDB8             ; 023A3CF4 2fe4ffeb
	cmp      r0, #0x30                ; 023A3CF8 300050e3
	bhs      .loc_023A3D34            ; 023A3CFC 0c00002a
.loc_023A3D00:
	add      r0, r7, #0x1e            ; 023A3D00 1e0087e2
	mov      r1, #0xc0                ; 023A3D04 c010a0e3
	bl       Sub_023A2CE8             ; 023A3D08 f6fbffeb
	cmp      r0, #0                   ; 023A3D0C 000050e3
	bne      .loc_023A3E60            ; 023A3D10 5200001a
	add      r0, r7, #0x1e            ; 023A3D14 1e0087e2
	mov      r1, #6                   ; 023A3D18 0610a0e3
	mov      r2, #1                   ; 023A3D1C 0120a0e3
	bl       Sub_023A2BB0             ; 023A3D20 a2fbffeb
	cmp      r0, #0                   ; 023A3D24 000050e3
	beq      .loc_023A3E60            ; 023A3D28 4c00000a
	bl       WifiHw_023A1DA0          ; 023A3D2C 1bf8ffeb
	b        .loc_023A3E60            ; 023A3D30 4a0000ea
.loc_023A3D34:
	mov      r0, r6                   ; 023A3D34 0600a0e1
	bl       Sub_0239CDB8             ; 023A3D38 1ee4ffeb
	cmp      r0, #0x40                ; 023A3D3C 400050e3
	mov      r0, r6                   ; 023A3D40 0600a0e1
	bne      .loc_023A3D60            ; 023A3D44 0500001a
	mov      r1, #0x30                ; 023A3D48 3010a0e3
	bl       WifiHw_0239CA18          ; 023A3D4C 31e3ffeb
	add      r0, r7, #0x1e            ; 023A3D50 1e0087e2
	mov      r1, #1                   ; 023A3D54 0110a0e3
	bl       Sub_0239EBC0             ; 023A3D58 98ebffeb
	b        .loc_023A3D6C            ; 023A3D5C 020000ea
.loc_023A3D60:
	bl       Sub_0239CEA4             ; 023A3D60 4fe4ffeb
	cmp      r0, #0                   ; 023A3D64 000050e3
	bne      .loc_023A3E60            ; 023A3D68 3c00001a
.loc_023A3D6C:
	add      r8, sp, #0               ; 023A3D6C 00808de2
	mov      r0, #0                   ; 023A3D70 0000a0e3
	mov      r1, r8                   ; 023A3D74 0810a0e1
	mov      r2, #0x2c                ; 023A3D78 2c20a0e3
	bl       #0x33ae63c               ; 023A3D7C 2e2a40eb
	add      r1, r7, #0x30            ; 023A3D80 301087e2
	sub      r0, r5, #4               ; 023A3D84 040045e2
	strh     r0, [sp, #8]             ; 023A3D88 b800cde1
	str      r1, [sp]                 ; 023A3D8C 00108de5
	mov      r0, r8                   ; 023A3D90 0800a0e1
	bl       Sub_023A4968             ; 023A3D94 f30200eb
	ldrh     r1, [r7, #0x2c]          ; 023A3D98 bc12d7e1
	ldr      r0, [pc, #0xcc]          ; 023A3D9C cc009fe5
	tst      r1, r0                   ; 023A3DA0 000011e1
	bne      .loc_023A3E0C            ; 023A3DA4 1800001a
	lsl      r0, r1, #0x1f            ; 023A3DA8 810fa0e1
	lsrs     r0, r0, #0x1f            ; 023A3DAC a00fb0e1
	beq      .loc_023A3E0C            ; 023A3DB0 1500000a
	ldrh     r2, [r4, #0x18]          ; 023A3DB4 b821d4e1
	cmp      r2, #0                   ; 023A3DB8 000052e3
	bne      .loc_023A3DD0            ; 023A3DBC 0300001a
	lsl      r0, r1, #0x1b            ; 023A3DC0 810da0e1
	lsr      r0, r0, #0x1f            ; 023A3DC4 a00fa0e1
	cmp      r0, #1                   ; 023A3DC8 010050e3
	beq      .loc_023A3E0C            ; 023A3DCC 0e00000a
.loc_023A3DD0:
	cmp      r2, #0                   ; 023A3DD0 000052e3
	beq      .loc_023A3DE8            ; 023A3DD4 0300000a
	ldrh     r0, [r7, #0x2c]          ; 023A3DD8 bc02d7e1
	lsl      r0, r0, #0x1b            ; 023A3DDC 800da0e1
	lsrs     r0, r0, #0x1f            ; 023A3DE0 a00fb0e1
	beq      .loc_023A3E0C            ; 023A3DE4 0800000a
.loc_023A3DE8:
	ldrh     r0, [r4, #0x1e]          ; 023A3DE8 be01d4e1
	lsl      r0, r0, #0x1d            ; 023A3DEC 800ea0e1
	lsr      r0, r0, #0x1f            ; 023A3DF0 a00fa0e1
	cmp      r0, #1                   ; 023A3DF4 010050e3
	bne      .loc_023A3E14            ; 023A3DF8 0500001a
	ldrh     r0, [r7, #0x2c]          ; 023A3DFC bc02d7e1
	lsl      r0, r0, #0x1a            ; 023A3E00 000da0e1
	lsrs     r0, r0, #0x1f            ; 023A3E04 a00fb0e1
	bne      .loc_023A3E14            ; 023A3E08 0100001a
.loc_023A3E0C:
	mov      r1, #0xa                 ; 023A3E0C 0a10a0e3
	b        .loc_023A3E48            ; 023A3E10 0c0000ea
.loc_023A3E14:
	mov      r0, r6                   ; 023A3E14 0600a0e1
	bl       Sub_0239CBE4             ; 023A3E18 71e3ffeb
	ldrh     r0, [sp, #0xa]           ; 023A3E1C ba00dde1
	tst      r0, #1                   ; 023A3E20 010010e3
	moveq    r1, #1                   ; 023A3E24 0110a003
	beq      .loc_023A3E48            ; 023A3E28 0600000a
	tst      r0, #4                   ; 023A3E2C 040010e3
	moveq    r1, #0x12                ; 023A3E30 1210a003
	beq      .loc_023A3E48            ; 023A3E34 0300000a
	ldrh     r1, [sp, #0x16]          ; 023A3E38 b611dde1
	mov      r0, r6                   ; 023A3E3C 0600a0e1
	bl       Sub_0239CC04             ; 023A3E40 6fe3ffeb
	mov      r1, #0                   ; 023A3E44 0010a0e3
.loc_023A3E48:
	ldr      r2, [sp, #0x1c]          ; 023A3E48 1c209de5
	mov      r0, r6                   ; 023A3E4C 0600a0e1
	bl       Sub_023A2580             ; 023A3E50 caf9ffeb
	cmp      r0, #0                   ; 023A3E54 000050e3
	beq      .loc_023A3E60            ; 023A3E58 0000000a
	bl       WifiHw_023A1DA0          ; 023A3E5C cff7ffeb
.loc_023A3E60:
	add      sp, sp, #0x2c            ; 023A3E60 2cd08de2
	pop      {r3, r4, r5, r6, r7, r8, lr} ; 023A3E64 f841bde8
	bx       lr                       ; 023A3E68 1eff2fe1
	.word    0x0380FFF4          ; 023A3E6C
	.word    0x0000FFC2          ; 023A3E70

