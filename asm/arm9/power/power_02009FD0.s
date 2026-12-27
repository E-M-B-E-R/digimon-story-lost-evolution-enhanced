; power/power_02009FD0.s  0x02009FD0-0x02010980  (power)
; Power control. Categories are heuristic.

	.text


Power_02009FD0::
; Accesses hardware: POSTFLG/POWCNT
; Leaf function (calls nothing)
; arm at 0x02009FD0, 0x28 bytes, class: power
; called from 2 known site(s)
	.arm
	sub      r3, r0, #9               ; 02009FD0 093040e2
	cmp      r3, #0x1a                ; 02009FD4 1a0053e3
	mov      r0, #0                   ; 02009FD8 0000a0e3
	bxhi     lr                       ; 02009FDC 1eff2f81
	; HW: POSTFLG/POWCNT
	ldr      r1, [pc, #0xc]           ; 02009FE0 0c109fe5
	mov      r2, #1                   ; 02009FE4 0120a0e3
	tst      r1, r2, lsl r3           ; 02009FE8 120311e1
	movne    r0, r2                   ; 02009FEC 0200a011
	bx       lr                       ; 02009FF0 1eff2fe1
	; HW: POSTFLG/POWCNT
	.word    0x0400030F          ; 02009FF4


Power_02009FF8::
; Contains a loop
; arm at 0x02009FF8, 0xA4 bytes, class: power
; calls: OsDisableIrq, Power_02009FD0, Sub_020056FC, OsRestoreIrq
; called from 6 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02009FF8 f0412de9
	mov      r7, r0                   ; 02009FFC 0070a0e1
	mov      r6, r1                   ; 0200A000 0160a0e1
	bl       OsDisableIrq             ; 0200A004 baf4ffeb
	ldr      r5, [r7, #8]             ; 0200A008 085097e5
	mov      r4, r0                   ; 0200A00C 0040a0e1
	cmp      r5, #0                   ; 0200A010 000055e3
	beq      .loc_0200A050            ; 0200A014 0d00000a
	ldr      r0, [r5, #8]             ; 0200A018 080095e5
	add      r1, r5, #8               ; 0200A01C 081085e2
	cmp      r0, #0                   ; 0200A020 000050e3
	beq      .loc_0200A048            ; 0200A024 0700000a
.loc_0200A028:
	cmp      r0, r7                   ; 0200A028 070050e1
	ldreq    r0, [r7]                 ; 0200A02C 00009705
	streq    r0, [r1]                 ; 0200A030 00008105
	beq      .loc_0200A048            ; 0200A034 0300000a
	mov      r1, r0                   ; 0200A038 0010a0e1
	ldr      r0, [r0]                 ; 0200A03C 000090e5
	cmp      r0, #0                   ; 0200A040 000050e3
	bne      .loc_0200A028            ; 0200A044 f7ffff1a
.loc_0200A048:
	mov      r0, #0                   ; 0200A048 0000a0e3
	str      r0, [r7]                 ; 0200A04C 000087e5
.loc_0200A050:
	ldr      r0, [r7, #0xc]           ; 0200A050 0c0097e5
	lsr      r0, r0, #8               ; 0200A054 2004a0e1
	and      r8, r0, #0xff            ; 0200A058 ff8000e2
	mov      r0, r8                   ; 0200A05C 0800a0e1
	bl       Power_02009FD0           ; 0200A060 daffffeb
	cmp      r0, #0                   ; 0200A064 000050e3
	bne      .loc_0200A078            ; 0200A068 0200001a
	cmp      r5, #0                   ; 0200A06C 000055e3
	strne    r8, [r5, #0x18]          ; 0200A070 18808515
	strne    r6, [r5, #0x1c]          ; 0200A074 1c608515
.loc_0200A078:
	ldr      r1, [r7, #0xc]           ; 0200A078 0c1097e5
	add      r0, r7, #0x18            ; 0200A07C 180087e2
	bic      r1, r1, #0xcf            ; 0200A080 cf10c1e3
	str      r6, [r7, #0x14]          ; 0200A084 146087e5
	str      r1, [r7, #0xc]           ; 0200A088 0c1087e5
	bl       Sub_020056FC             ; 0200A08C 9aedffeb
	mov      r0, r4                   ; 0200A090 0400a0e1
	bl       OsRestoreIrq             ; 0200A094 9bf4ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 0200A098 f081bde8


Power_0200A09C::
; Contains a loop
; arm at 0x0200A09C, 0x58 bytes, class: power
; calls: OsDisableIrq, Sub_020056AC, OsRestoreIrq
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200A09C 38402de9
	mov      r5, r0                   ; 0200A0A0 0050a0e1
	cmp      r1, #0x100               ; 0200A0A4 010c51e3
	bne      .loc_0200A0EC            ; 0200A0A8 0f00001a
	bl       OsDisableIrq             ; 0200A0AC 90f4ffeb
	ldr      r1, [r5, #0xc]           ; 0200A0B0 0c1095e5
	mov      r4, r0                   ; 0200A0B4 0040a0e1
	tst      r1, #8                   ; 0200A0B8 080011e3
	bne      .loc_0200A0D4            ; 0200A0BC 0400001a
.loc_0200A0C0:
	add      r0, r5, #0x18            ; 0200A0C0 180085e2
	bl       Sub_020056AC             ; 0200A0C4 78edffeb
	ldr      r0, [r5, #0xc]           ; 0200A0C8 0c0095e5
	tst      r0, #8                   ; 0200A0CC 080010e3
	beq      .loc_0200A0C0            ; 0200A0D0 faffff0a
.loc_0200A0D4:
	mov      r0, r4                   ; 0200A0D4 0400a0e1
	bl       OsRestoreIrq             ; 0200A0D8 8af4ffeb
	ldr      r0, [r5, #0xc]           ; 0200A0DC 0c0095e5
	ldr      r1, [r5, #0x14]          ; 0200A0E0 141095e5
	bic      r0, r0, #8               ; 0200A0E4 0800c0e3
	str      r0, [r5, #0xc]           ; 0200A0E8 0c0085e5
.loc_0200A0EC:
	mov      r0, r1                   ; 0200A0EC 0100a0e1
	pop      {r3, r4, r5, pc}         ; 0200A0F0 3880bde8


Power_0200A0F4::
; Contains a loop
; arm at 0x0200A0F4, 0x380 bytes, class: power
; calls: Power_02009FD0, Power_0200A09C, Power_02009FF8
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0200A0F4 78402de9
	sub      sp, sp, #4               ; 0200A0F8 04d04de2
	mov      r5, r0                   ; 0200A0FC 0050a0e1
	ldr      r0, [r5, #8]             ; 0200A100 080095e5
	mov      r4, r1                   ; 0200A104 0140a0e1
	cmp      r4, #0x23                ; 0200A108 230054e3
	ldr      ip, [r0, #0x24]          ; 0200A10C 24c090e5
	movhs    r6, #4                   ; 0200A110 0460a023
	bhs      .loc_0200A424            ; 0200A114 c200002a
	ldr      r1, [ip, r4, lsl #2]     ; 0200A118 04119ce7
	cmp      r1, #0                   ; 0200A11C 000051e3
	moveq    r6, #4                   ; 0200A120 0460a003
	beq      .loc_0200A424            ; 0200A124 be00000a
	cmp      r4, #0x22                ; 0200A128 220054e3
	addls    pc, pc, r4, lsl #2       ; 0200A12C 04f18f90
	b        .loc_0200A420            ; 0200A130 ba0000ea
.loc_0200A134:
	b        .loc_0200A1C0            ; 0200A134 210000ea
.loc_0200A138:
	b        .loc_0200A1D4            ; 0200A138 250000ea
.loc_0200A13C:
	b        .loc_0200A1E0            ; 0200A13C 270000ea
.loc_0200A140:
	b        .loc_0200A1F8            ; 0200A140 2c0000ea
.loc_0200A144:
	b        .loc_0200A214            ; 0200A144 320000ea
.loc_0200A148:
	b        .loc_0200A230            ; 0200A148 380000ea
.loc_0200A14C:
	b        .loc_0200A24C            ; 0200A14C 3e0000ea
.loc_0200A150:
	b        .loc_0200A258            ; 0200A150 400000ea
.loc_0200A154:
	b        .loc_0200A270            ; 0200A154 450000ea
.loc_0200A158:
	b        .loc_0200A27C            ; 0200A158 470000ea
.loc_0200A15C:
	b        .loc_0200A290            ; 0200A15C 4b0000ea
.loc_0200A160:
	b        .loc_0200A2A4            ; 0200A160 4f0000ea
.loc_0200A164:
	b        .loc_0200A2B8            ; 0200A164 530000ea
.loc_0200A168:
	b        .loc_0200A2CC            ; 0200A168 570000ea
.loc_0200A16C:
	b        .loc_0200A2E8            ; 0200A16C 5d0000ea
.loc_0200A170:
	b        .loc_0200A2F8            ; 0200A170 600000ea
.loc_0200A174:
	b        .loc_0200A304            ; 0200A174 620000ea
.loc_0200A178:
	b        .loc_0200A310            ; 0200A178 640000ea
.loc_0200A17C:
	b        .loc_0200A324            ; 0200A17C 680000ea
.loc_0200A180:
	b        .loc_0200A338            ; 0200A180 6c0000ea
.loc_0200A184:
	b        .loc_0200A348            ; 0200A184 6f0000ea
.loc_0200A188:
	b        .loc_0200A354            ; 0200A188 710000ea
.loc_0200A18C:
	b        .loc_0200A368            ; 0200A18C 750000ea
.loc_0200A190:
	b        .loc_0200A380            ; 0200A190 7a0000ea
.loc_0200A194:
	b        .loc_0200A38C            ; 0200A194 7c0000ea
.loc_0200A198:
	b        .loc_0200A398            ; 0200A198 7e0000ea
.loc_0200A19C:
	b        .loc_0200A3A8            ; 0200A19C 810000ea
.loc_0200A1A0:
	b        .loc_0200A3B4            ; 0200A1A0 830000ea
.loc_0200A1A4:
	b        .loc_0200A3CC            ; 0200A1A4 880000ea
.loc_0200A1A8:
	b        .loc_0200A420            ; 0200A1A8 9c0000ea
.loc_0200A1AC:
	b        .loc_0200A3DC            ; 0200A1AC 8a0000ea
.loc_0200A1B0:
	b        .loc_0200A3E4            ; 0200A1B0 8b0000ea
.loc_0200A1B4:
	b        .loc_0200A3F0            ; 0200A1B4 8d0000ea
.loc_0200A1B8:
	b        .loc_0200A40C            ; 0200A1B8 930000ea
.loc_0200A1BC:
	b        .loc_0200A414            ; 0200A1BC 940000ea
.loc_0200A1C0:
	ldr      r3, [r5, #0x10]          ; 0200A1C0 103095e5
	ldr      ip, [ip]                 ; 0200A1C4 00c09ce5
.loc_0200A1C8:
	ldr      r2, [r3], #4             ; 0200A1C8 042093e4
.loc_0200A1CC:
	mov      r1, r5                   ; 0200A1CC 0510a0e1
.loc_0200A1D0:
	b        .loc_0200A1F0            ; 0200A1D0 060000ea
.loc_0200A1D4:
	ldr      r3, [r5, #0x10]          ; 0200A1D4 103095e5
	ldr      ip, [ip, #4]             ; 0200A1D8 04c09ce5
	b        .loc_0200A1C8            ; 0200A1DC f9ffffea
.loc_0200A1E0:
	ldr      r1, [r5, #0x10]          ; 0200A1E0 101095e5
	ldr      ip, [ip, #8]             ; 0200A1E4 08c09ce5
.loc_0200A1E8:
	ldm      r1, {r2, r3}             ; 0200A1E8 0c0091e8
	mov      r1, r5                   ; 0200A1EC 0510a0e1
.loc_0200A1F0:
	blx      ip                       ; 0200A1F0 3cff2fe1
.loc_0200A1F4:
	b        .loc_0200A20C            ; 0200A1F4 040000ea
.loc_0200A1F8:
	ldr      r1, [r5, #0x10]          ; 0200A1F8 101095e5
	ldr      r3, [ip, #0xc]           ; 0200A1FC 0c309ce5
.loc_0200A200:
	ldr      r2, [r1]                 ; 0200A200 002091e5
.loc_0200A204:
	mov      r1, r5                   ; 0200A204 0510a0e1
	blx      r3                       ; 0200A208 33ff2fe1
.loc_0200A20C:
	mov      r6, r0                   ; 0200A20C 0060a0e1
	b        .loc_0200A424            ; 0200A210 830000ea
.loc_0200A214:
	ldr      r2, [r5, #0x10]          ; 0200A214 102095e5
	ldr      r1, [r2, #0xc]           ; 0200A218 0c1092e5
	add      r3, r2, #8               ; 0200A21C 083082e2
	str      r1, [sp]                 ; 0200A220 00108de5
	ldm      r2, {r1, r2}             ; 0200A224 060092e8
	ldr      ip, [ip, #0x10]          ; 0200A228 10c09ce5
	b        .loc_0200A1D0            ; 0200A22C e7ffffea
.loc_0200A230:
	ldr      r3, [r5, #0x10]          ; 0200A230 103095e5
	mov      r1, r5                   ; 0200A234 0510a0e1
	add      r2, r3, #8               ; 0200A238 082083e2
	str      r2, [sp]                 ; 0200A23C 00208de5
	ldm      r3, {r2, r3}             ; 0200A240 0c0093e8
	ldr      ip, [ip, #0x14]          ; 0200A244 14c09ce5
	b        .loc_0200A1D0            ; 0200A248 e0ffffea
.loc_0200A24C:
	ldr      r1, [r5, #0x10]          ; 0200A24C 101095e5
	ldr      ip, [ip, #0x18]          ; 0200A250 18c09ce5
	b        .loc_0200A1E8            ; 0200A254 e3ffffea
.loc_0200A258:
	ldr      r3, [r5, #0x10]          ; 0200A258 103095e5
	mov      r1, r5                   ; 0200A25C 0510a0e1
	str      r3, [sp]                 ; 0200A260 00308de5
	ldmib    r3, {r2, r3}             ; 0200A264 0c0093e9
	ldr      ip, [ip, #0x1c]          ; 0200A268 1cc09ce5
	b        .loc_0200A1D0            ; 0200A26C d7ffffea
.loc_0200A270:
	ldr      r2, [ip, #0x20]          ; 0200A270 20209ce5
.loc_0200A274:
	mov      r1, r5                   ; 0200A274 0510a0e1
	b        .loc_0200A340            ; 0200A278 300000ea
.loc_0200A27C:
	ldr      r1, [ip, #0x24]          ; 0200A27C 24109ce5
	blx      r1                       ; 0200A280 31ff2fe1
	add      sp, sp, #4               ; 0200A284 04d08de2
	mov      r0, #0                   ; 0200A288 0000a0e3
	pop      {r3, r4, r5, r6, pc}     ; 0200A28C 7880bde8
.loc_0200A290:
	ldr      r1, [ip, #0x28]          ; 0200A290 28109ce5
	blx      r1                       ; 0200A294 31ff2fe1
	add      sp, sp, #4               ; 0200A298 04d08de2
	mov      r0, #0                   ; 0200A29C 0000a0e3
	pop      {r3, r4, r5, r6, pc}     ; 0200A2A0 7880bde8
.loc_0200A2A4:
	ldr      r1, [ip, #0x2c]          ; 0200A2A4 2c109ce5
	blx      r1                       ; 0200A2A8 31ff2fe1
	add      sp, sp, #4               ; 0200A2AC 04d08de2
	mov      r0, #0                   ; 0200A2B0 0000a0e3
	pop      {r3, r4, r5, r6, pc}     ; 0200A2B4 7880bde8
.loc_0200A2B8:
	ldr      r1, [ip, #0x30]          ; 0200A2B8 30109ce5
	blx      r1                       ; 0200A2BC 31ff2fe1
	add      sp, sp, #4               ; 0200A2C0 04d08de2
	mov      r0, #0                   ; 0200A2C4 0000a0e3
	pop      {r3, r4, r5, r6, pc}     ; 0200A2C8 7880bde8
.loc_0200A2CC:
	ldr      r3, [r5, #0x10]          ; 0200A2CC 103095e5
	mov      r1, r5                   ; 0200A2D0 0510a0e1
	ldr      r2, [r3, #8]             ; 0200A2D4 082093e5
	str      r2, [sp]                 ; 0200A2D8 00208de5
	ldm      r3, {r2, r3}             ; 0200A2DC 0c0093e8
	ldr      ip, [ip, #0x34]          ; 0200A2E0 34c09ce5
	b        .loc_0200A1D0            ; 0200A2E4 b9ffffea
.loc_0200A2E8:
	ldr      r2, [r5, #0x10]          ; 0200A2E8 102095e5
	ldr      ip, [ip, #0x38]          ; 0200A2EC 38c09ce5
	ldr      r3, [r2, #4]             ; 0200A2F0 043092e5
	b        .loc_0200A1CC            ; 0200A2F4 b4ffffea
.loc_0200A2F8:
	ldr      r2, [r5, #0x10]          ; 0200A2F8 102095e5
	ldr      r3, [ip, #0x3c]          ; 0200A2FC 3c309ce5
.loc_0200A300:
	b        .loc_0200A204            ; 0200A300 bfffffea
.loc_0200A304:
	ldr      r2, [r5, #0x10]          ; 0200A304 102095e5
	ldr      r3, [ip, #0x40]          ; 0200A308 40309ce5
	b        .loc_0200A300            ; 0200A30C fbffffea
.loc_0200A310:
	ldr      r1, [ip, #0x44]          ; 0200A310 44109ce5
	blx      r1                       ; 0200A314 31ff2fe1
	add      sp, sp, #4               ; 0200A318 04d08de2
	mov      r0, #0                   ; 0200A31C 0000a0e3
	pop      {r3, r4, r5, r6, pc}     ; 0200A320 7880bde8
.loc_0200A324:
	ldr      r1, [ip, #0x48]          ; 0200A324 48109ce5
	blx      r1                       ; 0200A328 31ff2fe1
	add      sp, sp, #4               ; 0200A32C 04d08de2
	mov      r0, #0                   ; 0200A330 0000a0e3
	pop      {r3, r4, r5, r6, pc}     ; 0200A334 7880bde8
.loc_0200A338:
	ldr      r1, [r5, #0x10]          ; 0200A338 101095e5
	ldr      r2, [ip, #0x4c]          ; 0200A33C 4c209ce5
.loc_0200A340:
	blx      r2                       ; 0200A340 32ff2fe1
	b        .loc_0200A1F4            ; 0200A344 aaffffea
.loc_0200A348:
	ldr      r3, [r5, #0x10]          ; 0200A348 103095e5
	ldr      ip, [ip, #0x50]          ; 0200A34C 50c09ce5
	b        .loc_0200A3A0            ; 0200A350 120000ea
.loc_0200A354:
	ldr      r2, [r5, #0x10]          ; 0200A354 102095e5
	ldr      r3, [ip, #0x54]          ; 0200A358 54309ce5
.loc_0200A35C:
	ldm      r2, {r1, r2}             ; 0200A35C 060092e8
	blx      r3                       ; 0200A360 33ff2fe1
	b        .loc_0200A1F4            ; 0200A364 a2ffffea
.loc_0200A368:
	ldr      r3, [r5, #0x10]          ; 0200A368 103095e5
	ldr      r1, [r3, #0xc]           ; 0200A36C 0c1093e5
	str      r1, [sp]                 ; 0200A370 00108de5
	ldm      r3, {r1, r2, r3}         ; 0200A374 0e0093e8
	ldr      ip, [ip, #0x58]          ; 0200A378 58c09ce5
	b        .loc_0200A1D0            ; 0200A37C 93ffffea
.loc_0200A380:
	ldr      r3, [r5, #0x10]          ; 0200A380 103095e5
	ldr      ip, [ip, #0x5c]          ; 0200A384 5cc09ce5
	b        .loc_0200A3A0            ; 0200A388 040000ea
.loc_0200A38C:
	ldr      r3, [r5, #0x10]          ; 0200A38C 103095e5
	ldr      ip, [ip, #0x60]          ; 0200A390 60c09ce5
	b        .loc_0200A3A0            ; 0200A394 010000ea
.loc_0200A398:
	ldr      r3, [r5, #0x10]          ; 0200A398 103095e5
	ldr      ip, [ip, #0x64]          ; 0200A39C 64c09ce5
.loc_0200A3A0:
	ldm      r3, {r1, r2, r3}         ; 0200A3A0 0e0093e8
	b        .loc_0200A1D0            ; 0200A3A4 89ffffea
.loc_0200A3A8:
	ldr      r2, [r5, #0x10]          ; 0200A3A8 102095e5
	ldr      r3, [ip, #0x68]          ; 0200A3AC 68309ce5
	b        .loc_0200A35C            ; 0200A3B0 e9ffffea
.loc_0200A3B4:
	ldr      r3, [r5, #0x10]          ; 0200A3B4 103095e5
	ldr      r1, [r3, #0xc]           ; 0200A3B8 0c1093e5
	str      r1, [sp]                 ; 0200A3BC 00108de5
	ldm      r3, {r1, r2, r3}         ; 0200A3C0 0e0093e8
	ldr      ip, [ip, #0x6c]          ; 0200A3C4 6cc09ce5
	b        .loc_0200A1D0            ; 0200A3C8 80ffffea
.loc_0200A3CC:
	ldr      r1, [r5, #0x10]          ; 0200A3CC 101095e5
	ldr      r2, [ip, #0x70]          ; 0200A3D0 70209ce5
	ldr      r1, [r1]                 ; 0200A3D4 001091e5
	b        .loc_0200A340            ; 0200A3D8 d8ffffea
.loc_0200A3DC:
	ldr      r2, [ip, #0x78]          ; 0200A3DC 78209ce5
	b        .loc_0200A274            ; 0200A3E0 a3ffffea
.loc_0200A3E4:
	ldr      r1, [r5, #0x10]          ; 0200A3E4 101095e5
	ldr      r3, [ip, #0x7c]          ; 0200A3E8 7c309ce5
	b        .loc_0200A200            ; 0200A3EC 83ffffea
.loc_0200A3F0:
	ldr      r3, [r5, #0x10]          ; 0200A3F0 103095e5
	mov      r1, r5                   ; 0200A3F4 0510a0e1
	ldr      r2, [r3, #8]             ; 0200A3F8 082093e5
	str      r2, [sp]                 ; 0200A3FC 00208de5
	ldm      r3, {r2, r3}             ; 0200A400 0c0093e8
	ldr      ip, [ip, #0x80]          ; 0200A404 80c09ce5
	b        .loc_0200A1D0            ; 0200A408 70ffffea
.loc_0200A40C:
	ldr      r2, [ip, #0x84]          ; 0200A40C 84209ce5
	b        .loc_0200A274            ; 0200A410 97ffffea
.loc_0200A414:
	ldr      r1, [r5, #0x10]          ; 0200A414 101095e5
	ldr      ip, [ip, #0x88]          ; 0200A418 88c09ce5
	b        .loc_0200A1E8            ; 0200A41C 71ffffea
.loc_0200A420:
	mov      r6, #4                   ; 0200A420 0460a0e3
.loc_0200A424:
	mov      r0, r4                   ; 0200A424 0400a0e1
	bl       Power_02009FD0           ; 0200A428 e8feffeb
	cmp      r0, #0                   ; 0200A42C 000050e3
	bne      .loc_0200A468            ; 0200A430 0c00001a
	ldr      r0, [r5, #0xc]           ; 0200A434 0c0095e5
	tst      r0, #4                   ; 0200A438 040010e3
	beq      .loc_0200A454            ; 0200A43C 0400000a
	mov      r0, r5                   ; 0200A440 0500a0e1
	mov      r1, r6                   ; 0200A444 0610a0e1
	bl       Power_0200A09C           ; 0200A448 13ffffeb
	mov      r6, r0                   ; 0200A44C 0060a0e1
	b        .loc_0200A468            ; 0200A450 040000ea
.loc_0200A454:
	cmp      r6, #0x100               ; 0200A454 010c56e3
	beq      .loc_0200A468            ; 0200A458 0200000a
	mov      r0, r5                   ; 0200A45C 0500a0e1
	mov      r1, r6                   ; 0200A460 0610a0e1
	bl       Power_02009FF8           ; 0200A464 e3feffeb
.loc_0200A468:
	mov      r0, r6                   ; 0200A468 0600a0e1
	add      sp, sp, #4               ; 0200A46C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0200A470 7880bde8


Sub_0200A474::
; Contains a loop
; arm at 0x0200A474, 0x1A0 bytes
; calls: OsDisableIrq, Power_02009FF8, OsRestoreIrq, Power_0200A0F4, Sub_020056FC, Sub_0200B2EC
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0200A474 f84f2de9
	sub      sp, sp, #0x48            ; 0200A478 48d04de2
	mov      sl, r0                   ; 0200A47C 00a0a0e1
	mov      sb, r1                   ; 0200A480 0190a0e1
	mov      r7, #0                   ; 0200A484 0070a0e3
	bl       OsDisableIrq             ; 0200A488 99f3ffeb
	ldr      r1, [sl, #0x14]          ; 0200A48C 14109ae5
	mov      fp, r0                   ; 0200A490 00b0a0e1
	tst      r1, #0x20                ; 0200A494 200011e3
	bicne    r1, r1, #0x20            ; 0200A498 2010c113
	ldrne    r0, [sl, #8]             ; 0200A49C 08009a15
	strne    r1, [sl, #0x14]          ; 0200A4A0 14108a15
	cmpne    r0, #0                   ; 0200A4A4 00005013
	beq      .loc_0200A4F0            ; 0200A4A8 1000000a
	mov      r5, r7                   ; 0200A4AC 0750a0e1
	mov      r6, #1                   ; 0200A4B0 0160a0e3
	mov      r4, #3                   ; 0200A4B4 0340a0e3
.loc_0200A4B8:
	ldr      r1, [r0, #0xc]           ; 0200A4B8 0c1090e5
	ldr      r8, [r0]                 ; 0200A4BC 008090e5
	tst      r1, #2                   ; 0200A4C0 020011e3
	movne    r1, r6                   ; 0200A4C4 0610a011
	moveq    r1, r5                   ; 0200A4C8 0510a001
	cmp      r1, #0                   ; 0200A4CC 000051e3
	beq      .loc_0200A4E4            ; 0200A4D0 0300000a
	mov      r1, r4                   ; 0200A4D4 0410a0e1
	bl       Power_02009FF8           ; 0200A4D8 c6feffeb
	cmp      r8, #0                   ; 0200A4DC 000058e3
	ldreq    r8, [sl, #8]             ; 0200A4E0 08809a05
.loc_0200A4E4:
	mov      r0, r8                   ; 0200A4E4 0800a0e1
	cmp      r8, #0                   ; 0200A4E8 000058e3
	bne      .loc_0200A4B8            ; 0200A4EC f1ffff1a
.loc_0200A4F0:
	mov      r0, fp                   ; 0200A4F0 0b00a0e1
	bl       OsRestoreIrq             ; 0200A4F4 83f3ffeb
	bl       OsDisableIrq             ; 0200A4F8 7df3ffeb
	ldr      r1, [sl, #0x14]          ; 0200A4FC 14109ae5
	mov      r4, r0                   ; 0200A500 0040a0e1
	tst      r1, #0x40                ; 0200A504 400011e3
	bne      .loc_0200A5A8            ; 0200A508 2600001a
	tst      r1, #8                   ; 0200A50C 080011e3
	bne      .loc_0200A5A8            ; 0200A510 2400001a
	ldr      r0, [sl, #8]             ; 0200A514 08009ae5
	cmp      r0, #0                   ; 0200A518 000050e3
	beq      .loc_0200A5A8            ; 0200A51C 2100000a
	cmp      sb, #0                   ; 0200A520 000059e3
	beq      .loc_0200A534            ; 0200A524 0200000a
	tst      r1, #0x10                ; 0200A528 100011e3
	moveq    r5, #1                   ; 0200A52C 0150a003
	beq      .loc_0200A538            ; 0200A530 0000000a
.loc_0200A534:
	mov      r5, #0                   ; 0200A534 0050a0e3
.loc_0200A538:
	cmp      r5, #0                   ; 0200A538 000055e3
	ldrne    r0, [sl, #0x14]          ; 0200A53C 14009a15
	orrne    r0, r0, #0x10            ; 0200A540 10008013
	strne    r0, [sl, #0x14]          ; 0200A544 14008a15
	mov      r0, r4                   ; 0200A548 0400a0e1
	bl       OsRestoreIrq             ; 0200A54C 6df3ffeb
	cmp      r5, #0                   ; 0200A550 000055e3
	beq      .loc_0200A564            ; 0200A554 0200000a
	ldr      r0, [sl, #8]             ; 0200A558 08009ae5
	mov      r1, #9                   ; 0200A55C 0910a0e3
	bl       Power_0200A0F4           ; 0200A560 e3feffeb
.loc_0200A564:
	bl       OsDisableIrq             ; 0200A564 62f3ffeb
	cmp      sb, #0                   ; 0200A568 000059e3
	cmpeq    r5, #0                   ; 0200A56C 00005503
	ldrne    r7, [sl, #8]             ; 0200A570 08709a15
	mov      r4, r0                   ; 0200A574 0040a0e1
	ldrne    r0, [r7, #0xc]           ; 0200A578 0c009715
	orrne    r0, r0, #0x40            ; 0200A57C 40008013
	strne    r0, [r7, #0xc]           ; 0200A580 0c008715
	cmp      sb, #0                   ; 0200A584 000059e3
	beq      .loc_0200A5A4            ; 0200A588 0500000a
	ldr      r0, [r7, #0xc]           ; 0200A58C 0c0097e5
	tst      r0, #4                   ; 0200A590 040010e3
	beq      .loc_0200A5A4            ; 0200A594 0200000a
	add      r0, r7, #0x18            ; 0200A598 180087e2
	bl       Sub_020056FC             ; 0200A59C 56ecffeb
	mov      r7, #0                   ; 0200A5A0 0070a0e3
.loc_0200A5A4:
	b        .loc_0200A600            ; 0200A5A4 150000ea
.loc_0200A5A8:
	cmp      sb, #0                   ; 0200A5A8 000059e3
	beq      .loc_0200A600            ; 0200A5AC 1300000a
	tst      r1, #0x10                ; 0200A5B0 100011e3
	beq      .loc_0200A5E0            ; 0200A5B4 0900000a
	add      r5, sp, #0               ; 0200A5B8 00508de2
	mov      r0, r5                   ; 0200A5BC 0500a0e1
	bl       Sub_0200B2EC             ; 0200A5C0 490300eb
	str      sl, [sp, #8]             ; 0200A5C4 08a08de5
	ldr      r1, [sl, #0x14]          ; 0200A5C8 14109ae5
	mov      r0, r5                   ; 0200A5CC 0500a0e1
	bic      r2, r1, #0x10            ; 0200A5D0 1020c1e3
	mov      r1, #0xa                 ; 0200A5D4 0a10a0e3
	str      r2, [sl, #0x14]          ; 0200A5D8 14208ae5
	bl       Power_0200A0F4           ; 0200A5DC c4feffeb
.loc_0200A5E0:
	ldr      r0, [sl, #0x14]          ; 0200A5E0 14009ae5
	tst      r0, #0x40                ; 0200A5E4 400010e3
	beq      .loc_0200A600            ; 0200A5E8 0400000a
	bic      r0, r0, #0x40            ; 0200A5EC 4000c0e3
	orr      r1, r0, #8               ; 0200A5F0 081080e3
	add      r0, sl, #0xc             ; 0200A5F4 0c008ae2
	str      r1, [sl, #0x14]          ; 0200A5F8 14108ae5
	bl       Sub_020056FC             ; 0200A5FC 3eecffeb
.loc_0200A600:
	mov      r0, r4                   ; 0200A600 0400a0e1
	bl       OsRestoreIrq             ; 0200A604 3ff3ffeb
	mov      r0, r7                   ; 0200A608 0700a0e1
	add      sp, sp, #0x48            ; 0200A60C 48d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0200A610 f88fbde8


Sub_0200A614::
; Contains a loop
; arm at 0x0200A614, 0x84 bytes
; calls: OsDisableIrq, Sub_020056FC, OsRestoreIrq, Power_0200A0F4, Sub_0200A474
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0200A614 f0412de9
	movs     r5, r0                   ; 0200A618 0050b0e1
	ldr      r4, [r5, #8]             ; 0200A61C 084095e5
	popeq    {r4, r5, r6, r7, r8, pc} ; 0200A620 f081bd08
	mov      r7, #0                   ; 0200A624 0070a0e3
	mov      r6, #1                   ; 0200A628 0160a0e3
.loc_0200A62C:
	bl       OsDisableIrq             ; 0200A62C 30f3ffeb
	ldr      r1, [r5, #0xc]           ; 0200A630 0c1095e5
	mov      r8, r0                   ; 0200A634 0080a0e1
	orr      r0, r1, #0x40            ; 0200A638 400081e3
	str      r0, [r5, #0xc]           ; 0200A63C 0c0085e5
	tst      r0, #4                   ; 0200A640 040010e3
	beq      .loc_0200A654            ; 0200A644 0200000a
	add      r0, r5, #0x18            ; 0200A648 180085e2
	bl       Sub_020056FC             ; 0200A64C 2aecffeb
	mov      r5, r7                   ; 0200A650 0750a0e1
.loc_0200A654:
	mov      r0, r8                   ; 0200A654 0800a0e1
	bl       OsRestoreIrq             ; 0200A658 2af3ffeb
	cmp      r5, #0                   ; 0200A65C 000055e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 0200A660 f081bd08
	ldr      r1, [r5, #0xc]           ; 0200A664 0c1095e5
	mov      r0, r5                   ; 0200A668 0500a0e1
	lsr      r1, r1, #8               ; 0200A66C 2114a0e1
	and      r1, r1, #0xff            ; 0200A670 ff1001e2
	bl       Power_0200A0F4           ; 0200A674 9efeffeb
	cmp      r0, #0x100               ; 0200A678 010c50e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 0200A67C f081bd08
	mov      r0, r4                   ; 0200A680 0400a0e1
	mov      r1, r6                   ; 0200A684 0610a0e1
	bl       Sub_0200A474             ; 0200A688 79ffffeb
	movs     r5, r0                   ; 0200A68C 0050b0e1
	bne      .loc_0200A62C            ; 0200A690 e5ffff1a
	pop      {r4, r5, r6, r7, r8, pc} ; 0200A694 f081bde8


Sub_0200A698::
; Contains a loop
; arm at 0x0200A698, 0x84 bytes
; calls: OsDisableIrq, Sub_020056AC, OsRestoreIrq, Power_0200A0F4, Power_02009FF8, Sub_0200A474, Sub_0200A614
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200A698 38402de9
	mov      r5, r0                   ; 0200A69C 0050a0e1
	bl       OsDisableIrq             ; 0200A6A0 13f3ffeb
	mov      r4, r0                   ; 0200A6A4 0040a0e1
	b        .loc_0200A6B4            ; 0200A6A8 010000ea
.loc_0200A6AC:
	add      r0, r5, #0x18            ; 0200A6AC 180085e2
	bl       Sub_020056AC             ; 0200A6B0 fdebffeb
.loc_0200A6B4:
	ldr      r0, [r5, #0xc]           ; 0200A6B4 0c0095e5
	tst      r0, #0x40                ; 0200A6B8 400010e3
	bne      .loc_0200A6C8            ; 0200A6BC 0100001a
	tst      r0, #1                   ; 0200A6C0 010010e3
	bne      .loc_0200A6AC            ; 0200A6C4 f8ffff1a
.loc_0200A6C8:
	mov      r0, r4                   ; 0200A6C8 0400a0e1
	bl       OsRestoreIrq             ; 0200A6CC 0df3ffeb
	ldr      r0, [r5, #0xc]           ; 0200A6D0 0c0095e5
	tst      r0, #0x40                ; 0200A6D4 400010e3
	popeq    {r3, r4, r5, pc}         ; 0200A6D8 3880bd08
	ldr      r1, [r5, #0xc]           ; 0200A6DC 0c1095e5
	mov      r0, r5                   ; 0200A6E0 0500a0e1
	lsr      r1, r1, #8               ; 0200A6E4 2114a0e1
	and      r1, r1, #0xff            ; 0200A6E8 ff1001e2
	ldr      r4, [r5, #8]             ; 0200A6EC 084095e5
	bl       Power_0200A0F4           ; 0200A6F0 7ffeffeb
	mov      r1, r0                   ; 0200A6F4 0010a0e1
	mov      r0, r5                   ; 0200A6F8 0500a0e1
	bl       Power_02009FF8           ; 0200A6FC 3dfeffeb
	mov      r0, r4                   ; 0200A700 0400a0e1
	mov      r1, #1                   ; 0200A704 0110a0e3
	bl       Sub_0200A474             ; 0200A708 59ffffeb
	cmp      r0, #0                   ; 0200A70C 000050e3
	popeq    {r3, r4, r5, pc}         ; 0200A710 3880bd08
	bl       Sub_0200A614             ; 0200A714 beffffeb
	pop      {r3, r4, r5, pc}         ; 0200A718 3880bde8


Sub_0200A71C::
; Contains a loop
; arm at 0x0200A71C, 0x138 bytes
; calls: CacheMpu_020076A4, OsDisableIrq, Power_02009FF8, OsRestoreIrq, Sub_0200A474, Sub_0200A698, Sub_0200A614
; called from 10 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0200A71C f8432de9
	mov      sb, r0                   ; 0200A720 0090a0e1
	ldr      r0, [sb, #0xc]           ; 0200A724 0c0099e5
	mov      r6, #0                   ; 0200A728 0060a0e3
	tst      r0, #1                   ; 0200A72C 010010e3
	mov      r7, r6                   ; 0200A730 0670a0e1
	movne    r0, #1                   ; 0200A734 0100a013
	moveq    r0, r7                   ; 0200A738 0700a001
	mov      r5, r1                   ; 0200A73C 0150a0e1
	mov      r8, r2                   ; 0200A740 0280a0e1
	ldr      r4, [sb, #8]             ; 0200A744 084099e5
	cmp      r0, #0                   ; 0200A748 000050e3
	beq      .loc_0200A754            ; 0200A74C 0000000a
	bl       CacheMpu_020076A4        ; 0200A750 d3f3ffeb
.loc_0200A754:
	cmp      r4, #0                   ; 0200A754 000054e3
	moveq    r0, #6                   ; 0200A758 0600a003
	streq    r0, [sb, #0x14]          ; 0200A75C 14008905
	moveq    r0, #0                   ; 0200A760 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0200A764 f883bd08
	ldr      r0, [sb, #0xc]           ; 0200A768 0c0099e5
	mov      r1, #2                   ; 0200A76C 0210a0e3
	bic      r0, r0, #0xff00          ; 0200A770 ff0cc0e3
	orr      r0, r0, r5, lsl #8       ; 0200A774 050480e1
	orr      r0, r0, #1               ; 0200A778 010080e3
	str      r0, [sb, #0xc]           ; 0200A77C 0c0089e5
	cmp      r8, #0                   ; 0200A780 000058e3
	orrne    r0, r0, #4               ; 0200A784 04008013
	str      r1, [sb, #0x14]          ; 0200A788 141089e5
	str      r6, [sb]                 ; 0200A78C 006089e5
	strne    r0, [sb, #0xc]           ; 0200A790 0c008915
	bl       OsDisableIrq             ; 0200A794 d6f2ffeb
	ldr      r1, [r4, #0x14]          ; 0200A798 141094e5
	mov      r5, r0                   ; 0200A79C 0050a0e1
	tst      r1, #0x80                ; 0200A7A0 800011e3
	beq      .loc_0200A7B8            ; 0200A7A4 0300000a
	mov      r0, sb                   ; 0200A7A8 0900a0e1
	mov      r1, #3                   ; 0200A7AC 0310a0e3
	bl       Power_02009FF8           ; 0200A7B0 10feffeb
	b        .loc_0200A7DC            ; 0200A7B4 080000ea
.loc_0200A7B8:
	ldr      r1, [r4, #8]             ; 0200A7B8 081094e5
	add      r0, r4, #8               ; 0200A7BC 080084e2
	cmp      r1, #0                   ; 0200A7C0 000051e3
	beq      .loc_0200A7D8            ; 0200A7C4 0300000a
.loc_0200A7C8:
	mov      r0, r1                   ; 0200A7C8 0100a0e1
	ldr      r1, [r1]                 ; 0200A7CC 001091e5
	cmp      r1, #0                   ; 0200A7D0 000051e3
	bne      .loc_0200A7C8            ; 0200A7D4 fbffff1a
.loc_0200A7D8:
	str      sb, [r0]                 ; 0200A7D8 009080e5
.loc_0200A7DC:
	ldr      r0, [r4, #8]             ; 0200A7DC 080094e5
	mov      r6, #0                   ; 0200A7E0 0060a0e3
	cmp      r0, sb                   ; 0200A7E4 090050e1
	bne      .loc_0200A7F8            ; 0200A7E8 0200001a
	ldr      r0, [r4, #0x14]          ; 0200A7EC 140094e5
	tst      r0, #0x10                ; 0200A7F0 100010e3
	moveq    r6, #1                   ; 0200A7F4 0160a003
.loc_0200A7F8:
	mov      r0, r5                   ; 0200A7F8 0500a0e1
	bl       OsRestoreIrq             ; 0200A7FC c1f2ffeb
	ldr      r0, [sb, #0x14]          ; 0200A800 140099e5
	cmp      r0, #3                   ; 0200A804 030050e3
	beq      .loc_0200A84C            ; 0200A808 0f00000a
	mov      r0, r4                   ; 0200A80C 0400a0e1
	mov      r1, r6                   ; 0200A810 0610a0e1
	bl       Sub_0200A474             ; 0200A814 16ffffeb
	cmp      r8, #0                   ; 0200A818 000058e3
	beq      .loc_0200A83C            ; 0200A81C 0600000a
	mov      r0, sb                   ; 0200A820 0900a0e1
	bl       Sub_0200A698             ; 0200A824 9bffffeb
	ldr      r0, [sb, #0x14]          ; 0200A828 140099e5
	mov      r7, #1                   ; 0200A82C 0170a0e3
	cmp      r0, #0                   ; 0200A830 000050e3
	movne    r7, #0                   ; 0200A834 0070a013
	b        .loc_0200A84C            ; 0200A838 030000ea
.loc_0200A83C:
	cmp      r0, #0                   ; 0200A83C 000050e3
	beq      .loc_0200A848            ; 0200A840 0000000a
	bl       Sub_0200A614             ; 0200A844 72ffffeb
.loc_0200A848:
	mov      r7, #1                   ; 0200A848 0170a0e3
.loc_0200A84C:
	mov      r0, r7                   ; 0200A84C 0700a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0200A850 f883bde8


Sub_0200A854::
; Contains a loop
; arm at 0x0200A854, 0x8C bytes
; calls: OsDisableIrq, Sub_0200AECC, Sub_0201AE1C, OsRestoreIrq
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0200A854 f0472de9
	mov      sb, r0                   ; 0200A858 0090a0e1
	mov      r8, r1                   ; 0200A85C 0180a0e1
	bl       OsDisableIrq             ; 0200A860 a3f2ffeb
	ldr      r1, [pc, #0x70]          ; 0200A864 70109fe5
	mov      r6, r0                   ; 0200A868 0060a0e1
	ldr      r7, [r1]                 ; 0200A86C 007091e5
	cmp      r7, #0                   ; 0200A870 000057e3
	beq      .loc_0200A8CC            ; 0200A874 1400000a
	mov      r4, #0                   ; 0200A878 0040a0e3
	mov      r5, #1                   ; 0200A87C 0150a0e3
.loc_0200A880:
	ldr      r0, [r7, #0x14]          ; 0200A880 140097e5
	tst      r0, #2                   ; 0200A884 020010e3
	movne    r0, r5                   ; 0200A888 0500a011
	moveq    r0, r4                   ; 0200A88C 0400a001
	cmp      r0, #0                   ; 0200A890 000050e3
	beq      .loc_0200A8C0            ; 0200A894 0900000a
	mov      r0, r7                   ; 0200A898 0700a0e1
	bl       Sub_0200AECC             ; 0200A89C 8a0100eb
	mov      r1, sb                   ; 0200A8A0 0910a0e1
	mov      r2, r8                   ; 0200A8A4 0820a0e1
	mov      sl, r0                   ; 0200A8A8 00a0a0e1
	bl       Sub_0201AE1C             ; 0200A8AC 5a4100eb
	cmp      r0, #0                   ; 0200A8B0 000050e3
	ldrsbeq  r0, [r8, sl]             ; 0200A8B4 da009801
	cmpeq    r0, #0                   ; 0200A8B8 00005003
	beq      .loc_0200A8CC            ; 0200A8BC 0200000a
.loc_0200A8C0:
	ldr      r7, [r7, #4]             ; 0200A8C0 047097e5
	cmp      r7, #0                   ; 0200A8C4 000057e3
	bne      .loc_0200A880            ; 0200A8C8 ecffff1a
.loc_0200A8CC:
	mov      r0, r6                   ; 0200A8CC 0600a0e1
	bl       OsRestoreIrq             ; 0200A8D0 8cf2ffeb
	mov      r0, r7                   ; 0200A8D4 0700a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0200A8D8 f087bde8
	.word    0x0215E108          ; 0200A8DC


FsSub_0200A8E0::
; General logic (not yet identified)
; arm at 0x0200A8E0, 0xD4 bytes
; calls: Sub_0200AA14, Sub_0201AC70, Sub_0200B2EC, Sub_0200A71C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0200A8E0 f8432de9
	sub      sp, sp, #0x160           ; 0200A8E4 16de4de2
	add      r8, sp, #0x5c            ; 0200A8E8 5c808de2
	mov      r4, #0                   ; 0200A8EC 0040a0e3
	add      r1, sp, #0               ; 0200A8F0 00108de2
	mov      r2, r8                   ; 0200A8F4 0820a0e1
	str      r4, [sp]                 ; 0200A8F8 00408de5
	bl       Sub_0200AA14             ; 0200A8FC 440000eb
	movs     r7, r0                   ; 0200A900 0070b0e1
	beq      .loc_0200A9A0            ; 0200A904 2500000a
	ldr      sb, [pc, #0x9c]          ; 0200A908 9c909fe5
	ldr      r6, [pc, #0x9c]          ; 0200A90C 9c609fe5
	str      r7, [sb, #4]             ; 0200A910 047089e5
	strh     r4, [sb, #8]             ; 0200A914 b840c9e1
	strh     r4, [sb, #0xa]           ; 0200A918 ba40c9e1
	mov      r5, #0x104               ; 0200A91C 415fa0e3
	mov      r0, r6                   ; 0200A920 0600a0e1
	mov      r1, r8                   ; 0200A924 0810a0e1
	mov      r2, r5                   ; 0200A928 0520a0e1
	str      r4, [sb, #0xc]           ; 0200A92C 0c4089e5
	bl       Sub_0201AC70             ; 0200A930 ce4000eb
	ldr      r0, [r7, #0x24]          ; 0200A934 240097e5
	ldr      r0, [r0, #0x10]          ; 0200A938 100090e5
	cmp      r0, #0                   ; 0200A93C 000050e3
	beq      .loc_0200A99C            ; 0200A940 1500000a
	add      r4, sp, #0x14            ; 0200A944 14408de2
	mov      r0, r4                   ; 0200A948 0400a0e1
	bl       Sub_0200B2EC             ; 0200A94C 660200eb
	ldr      r3, [sp]                 ; 0200A950 00309de5
	add      ip, sp, #4               ; 0200A954 04c08de2
	mov      r2, #1                   ; 0200A958 0120a0e3
	mov      r0, r4                   ; 0200A95C 0400a0e1
	mov      r1, #4                   ; 0200A960 0410a0e3
	str      r7, [sp, #0x1c]          ; 0200A964 1c708de5
	str      ip, [sp, #0x24]          ; 0200A968 24c08de5
	str      r3, [sp, #4]             ; 0200A96C 04308de5
	str      r8, [sp, #8]             ; 0200A970 08808de5
	str      r2, [sp, #0x10]          ; 0200A974 10208de5
	bl       Sub_0200A71C             ; 0200A978 67ffffeb
	cmp      r0, #0                   ; 0200A97C 000050e3
	beq      .loc_0200A99C            ; 0200A980 0500000a
	ldr      r3, [sp, #0xc]           ; 0200A984 0c309de5
	mov      r0, r6                   ; 0200A988 0600a0e1
	mov      r1, r8                   ; 0200A98C 0810a0e1
	mov      r2, r5                   ; 0200A990 0520a0e1
	strh     r3, [sb, #8]             ; 0200A994 b830c9e1
	bl       Sub_0201AC70             ; 0200A998 b44000eb
.loc_0200A99C:
	mov      r4, #1                   ; 0200A99C 0140a0e3
.loc_0200A9A0:
	mov      r0, r4                   ; 0200A9A0 0400a0e1
	add      sp, sp, #0x160           ; 0200A9A4 16de8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0200A9A8 f883bde8
	.word    0x0215E108          ; 0200A9AC
	.word    0x0215E218          ; 0200A9B0


Memcpy_0200A9B4::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0200A9B4, 0x60 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0200A9B4 08402de9
	sub      lr, r1, #1               ; 0200A9B8 01e041e2
	cmp      lr, r3                   ; 0200A9BC 03005ee1
	movge    lr, r3                   ; 0200A9C0 03e0a0a1
	mov      ip, #0                   ; 0200A9C4 00c0a0e3
	b        .loc_0200A9D4            ; 0200A9C8 010000ea
.loc_0200A9CC:
	strb     r1, [r0, ip]             ; 0200A9CC 0c10c0e7
	add      ip, ip, #1               ; 0200A9D0 01c08ce2
.loc_0200A9D4:
	cmp      ip, lr                   ; 0200A9D4 0e005ce1
	bge      .loc_0200A9E8            ; 0200A9D8 020000aa
	ldrsb    r1, [r2, ip]             ; 0200A9DC dc1092e1
	cmp      r1, #0                   ; 0200A9E0 000051e3
	bne      .loc_0200A9CC            ; 0200A9E4 f8ffff1a
.loc_0200A9E8:
	cmp      ip, r3                   ; 0200A9E8 03005ce1
	bge      .loc_0200AA04            ; 0200A9EC 040000aa
	ldrsb    r1, [r2, ip]             ; 0200A9F0 dc1092e1
	cmp      r1, #0                   ; 0200A9F4 000051e3
	ldrne    r1, [sp, #8]             ; 0200A9F8 08109d15
	movne    r2, #1                   ; 0200A9FC 0120a013
	strne    r2, [r1]                 ; 0200AA00 00208115
.loc_0200AA04:
	mov      r1, #0                   ; 0200AA04 0010a0e3
	strb     r1, [r0, ip]             ; 0200AA08 0c10c0e7
	mov      r0, ip                   ; 0200AA0C 0c00a0e1
	pop      {r3, pc}                 ; 0200AA10 0880bde8


Sub_0200AA14::
; Contains a loop
; arm at 0x0200AA14, 0x2E8 bytes
; calls: Memcpy_0200A9B4, Sub_0200A854, Sub_0200B274, Sub_0200B2A8
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0200AA14 f04f2de9
	sub      sp, sp, #0xc             ; 0200AA18 0cd04de2
	ldr      r3, [pc, #0x2cc]         ; 0200AA1C cc329fe5
	mov      r6, #0                   ; 0200AA20 0060a0e3
	ldr      r4, [r3, #4]             ; 0200AA24 044093e5
	mov      r7, r1                   ; 0200AA28 0170a0e1
	mov      sl, r0                   ; 0200AA2C 00a0a0e1
	mov      sb, r2                   ; 0200AA30 0290a0e1
	str      r6, [sp, #8]             ; 0200AA34 08608de5
	cmp      r4, #0                   ; 0200AA38 000054e3
	mov      r1, #1                   ; 0200AA3C 0110a0e3
	mov      r5, r6                   ; 0200AA40 0650a0e1
	bne      .loc_0200AA64            ; 0200AA44 0600001a
	ldr      r2, [r3]                 ; 0200AA48 002093e5
	ldr      r0, [pc, #0x2a0]         ; 0200AA4C a0029fe5
	str      r2, [r3, #4]             ; 0200AA50 042083e5
	strh     r6, [r3, #8]             ; 0200AA54 b860c3e1
	str      r6, [r3, #0xc]           ; 0200AA58 0c6083e5
	strh     r6, [r3, #0xa]           ; 0200AA5C ba60c3e1
	strb     r6, [r0]                 ; 0200AA60 0060c0e5
.loc_0200AA64:
	ldrb     r0, [sl]                 ; 0200AA64 0000dae5
	cmp      r0, #0x2f                ; 0200AA68 2f0050e3
	beq      .loc_0200AA78            ; 0200AA6C 0100000a
	cmp      r0, #0x5c                ; 0200AA70 5c0050e3
	bne      .loc_0200AA90            ; 0200AA74 0500001a
.loc_0200AA78:
	ldr      r0, [pc, #0x270]         ; 0200AA78 70029fe5
	cmp      r7, #0                   ; 0200AA7C 000057e3
	ldr      r0, [r0, #4]             ; 0200AA80 040090e5
	add      sl, sl, #1               ; 0200AA84 01a08ae2
	str      r0, [sp, #4]             ; 0200AA88 04008de5
	b        .loc_0200AB58            ; 0200AA8C 310000ea
.loc_0200AA90:
	mov      r4, #0                   ; 0200AA90 0040a0e3
.loc_0200AA94:
	ldrb     r0, [sl, r4]             ; 0200AA94 0400dae7
	cmp      r0, #0                   ; 0200AA98 000050e3
	cmpne    r0, #0x2f                ; 0200AA9C 2f005013
	beq      .loc_0200AAAC            ; 0200AAA0 0100000a
	cmp      r0, #0x5c                ; 0200AAA4 5c0050e3
	bne      .loc_0200AB28            ; 0200AAA8 1e00001a
.loc_0200AAAC:
	ldr      r1, [pc, #0x23c]         ; 0200AAAC 3c129fe5
	cmp      r7, #0                   ; 0200AAB0 000057e3
	ldr      r0, [r1, #4]             ; 0200AAB4 040091e5
	str      r0, [sp, #4]             ; 0200AAB8 04008de5
	ldrhne   r0, [r1, #8]             ; 0200AABC b800d111
	strne    r0, [r7]                 ; 0200AAC0 00008715
	cmp      sb, #0                   ; 0200AAC4 000059e3
	beq      .loc_0200AB80            ; 0200AAC8 2c00000a
	ldr      r0, [pc, #0x21c]         ; 0200AACC 1c029fe5
	ldrh     r0, [r0, #8]             ; 0200AAD0 b800d0e1
	cmp      r0, #0                   ; 0200AAD4 000050e3
	bne      .loc_0200AB80            ; 0200AAD8 2800001a
	ldr      r2, [pc, #0x210]         ; 0200AADC 10229fe5
	ldrsb    r0, [r2]                 ; 0200AAE0 d000d2e1
	cmp      r0, #0                   ; 0200AAE4 000050e3
	beq      .loc_0200AB80            ; 0200AAE8 2400000a
	mov      r1, #0x104               ; 0200AAEC 411fa0e3
	add      r4, sp, #8               ; 0200AAF0 08408de2
	mov      r0, sb                   ; 0200AAF4 0900a0e1
	mov      r3, r1                   ; 0200AAF8 0130a0e1
	str      r4, [sp]                 ; 0200AAFC 00408de5
	bl       Memcpy_0200A9B4          ; 0200AB00 abffffeb
	add      r6, r6, r0               ; 0200AB04 006086e0
	; ptr 0x02146140
	ldr      r2, [pc, #0x1e8]         ; 0200AB08 e8219fe5
	add      r0, sb, r6               ; 0200AB0C 060089e0
	rsb      r1, r6, #0x104           ; 0200AB10 411f66e2
	mov      r3, #1                   ; 0200AB14 0130a0e3
	str      r4, [sp]                 ; 0200AB18 00408de5
	bl       Memcpy_0200A9B4          ; 0200AB1C a4ffffeb
	add      r6, r6, r0               ; 0200AB20 006086e0
	b        .loc_0200AB80            ; 0200AB24 150000ea
.loc_0200AB28:
	cmp      r0, #0x3a                ; 0200AB28 3a0050e3
	bne      .loc_0200AB60            ; 0200AB2C 0b00001a
	mov      r0, sl                   ; 0200AB30 0a00a0e1
	mov      r1, r4                   ; 0200AB34 0410a0e1
	bl       Sub_0200A854             ; 0200AB38 45ffffeb
	add      r1, r4, #1               ; 0200AB3C 011084e2
	ldrb     r1, [sl, r1]!            ; 0200AB40 0110fae7
	str      r0, [sp, #4]             ; 0200AB44 04008de5
	cmp      r1, #0x2f                ; 0200AB48 2f0051e3
	cmpne    r1, #0x5c                ; 0200AB4C 5c005113
	addeq    sl, sl, #1               ; 0200AB50 01a08a02
	cmp      r7, #0                   ; 0200AB54 000057e3
.loc_0200AB58:
	strne    r5, [r7]                 ; 0200AB58 00508715
	b        .loc_0200AB80            ; 0200AB5C 070000ea
.loc_0200AB60:
	eor      r0, r0, #0x20            ; 0200AB60 200020e2
	sub      r0, r0, #0xa1            ; 0200AB64 a10040e2
	cmp      r0, #0x3c                ; 0200AB68 3c0050e3
	mov      r2, r1                   ; 0200AB6C 0120a0e1
	movhs    r2, r5                   ; 0200AB70 0520a021
	add      r0, r4, #1               ; 0200AB74 010084e2
	add      r4, r0, r2               ; 0200AB78 024080e0
	b        .loc_0200AA94            ; 0200AB7C c4ffffea
.loc_0200AB80:
	cmp      sb, #0                   ; 0200AB80 000059e3
	mov      r4, #1                   ; 0200AB84 0140a0e3
	beq      .loc_0200ACD4            ; 0200AB88 5100000a
	ldr      r0, [sp, #8]             ; 0200AB8C 08009de5
	mov      r7, #0                   ; 0200AB90 0070a0e3
	cmp      r0, #0                   ; 0200AB94 000050e3
	bne      .loc_0200ACC4            ; 0200AB98 4900001a
	add      fp, sp, #8               ; 0200AB9C 08b08de2
.loc_0200ABA0:
	add      r0, sl, r7               ; 0200ABA0 07008ae0
	ldrsb    r8, [sl, r7]             ; 0200ABA4 d7809ae1
	cmp      r8, #0                   ; 0200ABA8 000058e3
	beq      .loc_0200AC14            ; 0200ABAC 1800000a
	and      r1, r8, #0xff            ; 0200ABB0 ff1008e2
	cmp      r1, #0x2f                ; 0200ABB4 2f0051e3
	mov      r2, r4                   ; 0200ABB8 0420a0e1
	cmpne    r1, #0x5c                ; 0200ABBC 5c005113
	movne    r2, r5                   ; 0200ABC0 0520a011
	cmp      r2, #0                   ; 0200ABC4 000052e3
	bne      .loc_0200AC14            ; 0200ABC8 1100001a
	and      r1, r8, #0xff            ; 0200ABCC ff1008e2
	eor      r1, r1, #0x20            ; 0200ABD0 201021e2
	sub      r1, r1, #0xa1            ; 0200ABD4 a11041e2
	cmp      r1, #0x3c                ; 0200ABD8 3c0051e3
	mov      r1, r5                   ; 0200ABDC 0510a0e1
	bhs      .loc_0200AC00            ; 0200ABE0 0600002a
	ldrsb    r0, [r0, #1]             ; 0200ABE4 d100d0e1
	cmp      r0, #0x7f                ; 0200ABE8 7f0050e3
	beq      .loc_0200AC00            ; 0200ABEC 0300000a
	sub      r0, r0, #0x40            ; 0200ABF0 400040e2
	and      r0, r0, #0xff            ; 0200ABF4 ff0000e2
	cmp      r0, #0xbc                ; 0200ABF8 bc0050e3
	movls    r1, r4                   ; 0200ABFC 0410a091
.loc_0200AC00:
	mov      r0, #2                   ; 0200AC00 0200a0e3
	cmp      r1, #0                   ; 0200AC04 000051e3
	moveq    r0, r4                   ; 0200AC08 0400a001
	add      r7, r7, r0               ; 0200AC0C 007087e0
	b        .loc_0200ACB8            ; 0200AC10 280000ea
.loc_0200AC14:
	cmp      r7, #0                   ; 0200AC14 000057e3
	beq      .loc_0200ACA4            ; 0200AC18 2100000a
	cmp      r7, #1                   ; 0200AC1C 010057e3
	bne      .loc_0200AC30            ; 0200AC20 0200001a
	ldrsb    r0, [sl]                 ; 0200AC24 d000dae1
	cmp      r0, #0x2e                ; 0200AC28 2e0050e3
	beq      .loc_0200ACA4            ; 0200AC2C 1c00000a
.loc_0200AC30:
	cmp      r7, #2                   ; 0200AC30 020057e3
	ldrsbeq  r0, [sl]                 ; 0200AC34 d000da01
	cmpeq    r0, #0x2e                ; 0200AC38 2e005003
	ldrsbeq  r0, [sl, #1]             ; 0200AC3C d100da01
	cmpeq    r0, #0x2e                ; 0200AC40 2e005003
	bne      .loc_0200AC64            ; 0200AC44 0600001a
	cmp      r6, #0                   ; 0200AC48 000056e3
	subgt    r6, r6, #1               ; 0200AC4C 016046c2
	mov      r0, sb                   ; 0200AC50 0900a0e1
	mov      r1, r6                   ; 0200AC54 0610a0e1
	bl       Sub_0200B274             ; 0200AC58 850100eb
	add      r6, r0, #1               ; 0200AC5C 016080e2
	b        .loc_0200ACA4            ; 0200AC60 0f0000ea
.loc_0200AC64:
	str      fp, [sp]                 ; 0200AC64 00b08de5
	add      r0, sb, r6               ; 0200AC68 060089e0
	rsb      r1, r6, #0x104           ; 0200AC6C 411f66e2
	mov      r2, sl                   ; 0200AC70 0a20a0e1
	mov      r3, r7                   ; 0200AC74 0730a0e1
	bl       Memcpy_0200A9B4          ; 0200AC78 4dffffeb
	add      r6, r6, r0               ; 0200AC7C 006086e0
	cmp      r8, #0                   ; 0200AC80 000058e3
	beq      .loc_0200ACA4            ; 0200AC84 0600000a
	; ptr 0x02146140
	ldr      r2, [pc, #0x68]          ; 0200AC88 68209fe5
	add      r0, sb, r6               ; 0200AC8C 060089e0
	rsb      r1, r6, #0x104           ; 0200AC90 411f66e2
	mov      r3, r4                   ; 0200AC94 0430a0e1
	str      fp, [sp]                 ; 0200AC98 00b08de5
	bl       Memcpy_0200A9B4          ; 0200AC9C 44ffffeb
	add      r6, r6, r0               ; 0200ACA0 006086e0
.loc_0200ACA4:
	cmp      r8, #0                   ; 0200ACA4 000058e3
	beq      .loc_0200ACC4            ; 0200ACA8 0500000a
	add      r0, r7, #1               ; 0200ACAC 010087e2
	add      sl, sl, r0               ; 0200ACB0 00a08ae0
	mov      r7, r5                   ; 0200ACB4 0570a0e1
.loc_0200ACB8:
	ldr      r0, [sp, #8]             ; 0200ACB8 08009de5
	cmp      r0, #0                   ; 0200ACBC 000050e3
	beq      .loc_0200ABA0            ; 0200ACC0 b6ffff0a
.loc_0200ACC4:
	mov      r1, #0                   ; 0200ACC4 0010a0e3
	mov      r0, sb                   ; 0200ACC8 0900a0e1
	strb     r1, [sb, r6]             ; 0200ACCC 0610c9e7
	bl       Sub_0200B2A8             ; 0200ACD0 740100eb
.loc_0200ACD4:
	ldr      r0, [sp, #8]             ; 0200ACD4 08009de5
	cmp      r0, #0                   ; 0200ACD8 000050e3
	movne    r0, #0                   ; 0200ACDC 0000a013
	strne    r0, [sp, #4]             ; 0200ACE0 04008d15
	ldr      r0, [sp, #4]             ; 0200ACE4 04009de5
	add      sp, sp, #0xc             ; 0200ACE8 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0200ACEC f08fbde8
	.word    0x0215E108          ; 0200ACF0
	.word    0x0215E218          ; 0200ACF4
	.word    0x02146140          ; 0200ACF8


FsSub_0200ACFC::
; General logic (not yet identified)
; arm at 0x0200ACFC, 0x24 bytes
; calls: MiCpuFill8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200ACFC 38402de9
	mov      r4, #0                   ; 0200AD00 0040a0e3
	mov      r1, r4                   ; 0200AD04 0410a0e1
	mov      r2, #0x5c                ; 0200AD08 5c20a0e3
	mov      r5, r0                   ; 0200AD0C 0050a0e1
	bl       MiCpuFill8               ; 0200AD10 9cf4ffeb
	str      r4, [r5, #0x10]          ; 0200AD14 104085e5
	str      r4, [r5, #0xc]           ; 0200AD18 0c4085e5
	pop      {r3, r4, r5, pc}         ; 0200AD1C 3880bde8


FsSub_0200AD20::
; Contains a loop
; arm at 0x0200AD20, 0x100 bytes
; calls: OsDisableIrq, Sub_0200A854, Sub_0201AC70, CacheMpu_020076A4, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0200AD20 f8432de9
	mov      r7, r1                   ; 0200AD24 0170a0e1
	mov      r6, r2                   ; 0200AD28 0260a0e1
	mov      r8, r0                   ; 0200AD2C 0080a0e1
	mov      r5, #0                   ; 0200AD30 0050a0e3
	bl       OsDisableIrq             ; 0200AD34 6ef1ffeb
	mov      r4, r0                   ; 0200AD38 0040a0e1
	mov      r0, r7                   ; 0200AD3C 0700a0e1
	mov      r1, r6                   ; 0200AD40 0610a0e1
	bl       Sub_0200A854             ; 0200AD44 c2feffeb
	cmp      r0, #0                   ; 0200AD48 000050e3
	bne      .loc_0200AE04            ; 0200AD4C 2c00001a
	ldr      r0, [pc, #0xbc]          ; 0200AD50 bc009fe5
	ldr      r1, [pc, #0xbc]          ; 0200AD54 bc109fe5
	ldr      r0, [r0]                 ; 0200AD58 000090e5
	cmp      r0, #0                   ; 0200AD5C 000050e3
	beq      .loc_0200AD74            ; 0200AD60 0300000a
.loc_0200AD64:
	add      r1, r0, #4               ; 0200AD64 041080e2
	ldr      r0, [r0, #4]             ; 0200AD68 040090e5
	cmp      r0, #0                   ; 0200AD6C 000050e3
	bne      .loc_0200AD64            ; 0200AD70 fbffff1a
.loc_0200AD74:
	str      r8, [r1]                 ; 0200AD74 008081e5
	cmp      r6, #3                   ; 0200AD78 030056e3
	bhi      .loc_0200AD9C            ; 0200AD7C 0600008a
	mov      r3, #0                   ; 0200AD80 0030a0e3
	mov      r0, r8                   ; 0200AD84 0800a0e1
	mov      r1, r7                   ; 0200AD88 0710a0e1
	add      r2, r6, #1               ; 0200AD8C 012086e2
	str      r3, [r8]                 ; 0200AD90 003088e5
	bl       Sub_0201AC70             ; 0200AD94 b53f00eb
	b        .loc_0200ADF4            ; 0200AD98 150000ea
.loc_0200AD9C:
	cmp      r6, #0xf                 ; 0200AD9C 0f0056e3
	bhi      .loc_0200ADF0            ; 0200ADA0 1200008a
	ldr      sb, [pc, #0x70]          ; 0200ADA4 70909fe5
	mov      r5, #0                   ; 0200ADA8 0050a0e3
.loc_0200ADAC:
	cmp      r5, #0x10                ; 0200ADAC 100055e3
	blt      .loc_0200ADBC            ; 0200ADB0 010000ba
	bl       CacheMpu_020076A4        ; 0200ADB4 3af2ffeb
	b        .loc_0200ADE8            ; 0200ADB8 0a0000ea
.loc_0200ADBC:
	lsl      r1, r5, #4               ; 0200ADBC 0512a0e1
	ldrsb    r0, [sb, r1]             ; 0200ADC0 d10099e1
	cmp      r0, #0                   ; 0200ADC4 000050e3
	bne      .loc_0200ADE8            ; 0200ADC8 0600001a
	add      r5, sb, r1               ; 0200ADCC 015089e0
	mov      r0, r5                   ; 0200ADD0 0500a0e1
	mov      r1, r7                   ; 0200ADD4 0710a0e1
	add      r2, r6, #1               ; 0200ADD8 012086e2
	bl       Sub_0201AC70             ; 0200ADDC a33f00eb
	str      r5, [r8]                 ; 0200ADE0 005088e5
	b        .loc_0200ADF4            ; 0200ADE4 020000ea
.loc_0200ADE8:
	add      r5, r5, #1               ; 0200ADE8 015085e2
	b        .loc_0200ADAC            ; 0200ADEC eeffffea
.loc_0200ADF0:
	bl       CacheMpu_020076A4        ; 0200ADF0 2bf2ffeb
.loc_0200ADF4:
	ldr      r0, [r8, #0x14]          ; 0200ADF4 140098e5
	mov      r5, #1                   ; 0200ADF8 0150a0e3
	orr      r0, r0, #1               ; 0200ADFC 010080e3
	str      r0, [r8, #0x14]          ; 0200AE00 140088e5
.loc_0200AE04:
	mov      r0, r4                   ; 0200AE04 0400a0e1
	bl       OsRestoreIrq             ; 0200AE08 3ef1ffeb
	mov      r0, r5                   ; 0200AE0C 0500a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0200AE10 f883bde8
	.word    0x0215E108          ; 0200AE14
	.word    0x0215E108          ; 0200AE18
	.word    0x0215E118          ; 0200AE1C


CacheMpu_0200AE20::
; Contains a loop
; arm at 0x0200AE20, 0xAC bytes, class: cache_mpu
; calls: CacheMpu_020076A4, OsDisableIrq, OsRestoreIrq
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0200AE20 10402de9
	ldr      r1, [pc, #0x98]          ; 0200AE24 98109fe5
	mov      r4, r0                   ; 0200AE28 0040a0e1
	ldr      r0, [r1]                 ; 0200AE2C 000091e5
	cmp      r4, r0                   ; 0200AE30 000054e1
	bne      .loc_0200AE3C            ; 0200AE34 0000001a
	bl       CacheMpu_020076A4        ; 0200AE38 19f2ffeb
.loc_0200AE3C:
	ldr      r0, [r4]                 ; 0200AE3C 000094e5
	cmp      r0, #0                   ; 0200AE40 000050e3
	popeq    {r4, pc}                 ; 0200AE44 1080bd08
	bl       OsDisableIrq             ; 0200AE48 29f1ffeb
	ldr      r1, [pc, #0x70]          ; 0200AE4C 70109fe5
	ldr      r2, [pc, #0x70]          ; 0200AE50 70209fe5
	ldr      r1, [r1]                 ; 0200AE54 001091e5
	cmp      r1, #0                   ; 0200AE58 000051e3
	beq      .loc_0200AE80            ; 0200AE5C 0700000a
.loc_0200AE60:
	cmp      r1, r4                   ; 0200AE60 040051e1
	ldreq    r1, [r1, #4]             ; 0200AE64 04109105
	streq    r1, [r2]                 ; 0200AE68 00108205
	beq      .loc_0200AE80            ; 0200AE6C 0300000a
	add      r2, r1, #4               ; 0200AE70 042081e2
	ldr      r1, [r1, #4]             ; 0200AE74 041091e5
	cmp      r1, #0                   ; 0200AE78 000051e3
	bne      .loc_0200AE60            ; 0200AE7C f7ffff1a
.loc_0200AE80:
	ldrsb    r1, [r4, #3]             ; 0200AE80 d310d4e1
	mov      r3, #0                   ; 0200AE84 0030a0e3
	cmp      r1, #0                   ; 0200AE88 000051e3
	ldrne    r1, [r4]                 ; 0200AE8C 00109415
	movne    r2, #0                   ; 0200AE90 0020a013
	strbne   r2, [r1]                 ; 0200AE94 0020c115
	ldr      r1, [r4, #0x14]          ; 0200AE98 141094e5
	str      r3, [r4]                 ; 0200AE9C 003084e5
	bic      r2, r1, #1               ; 0200AEA0 0120c1e3
	ldr      r1, [pc, #0x18]          ; 0200AEA4 18109fe5
	str      r3, [r4, #4]             ; 0200AEA8 043084e5
	str      r2, [r4, #0x14]          ; 0200AEAC 142084e5
	ldr      r2, [r1, #4]             ; 0200AEB0 042091e5
	cmp      r2, r4                   ; 0200AEB4 040052e1
	streq    r3, [r1, #4]             ; 0200AEB8 04308105
	bl       OsRestoreIrq             ; 0200AEBC 11f1ffeb
	pop      {r4, pc}                 ; 0200AEC0 1080bde8
	.word    0x0215E108          ; 0200AEC4
	.word    0x0215E108          ; 0200AEC8


Sub_0200AECC::
; Leaf function (calls nothing)
; arm at 0x0200AECC, 0x10 bytes
; called from 2 known site(s)
	.arm
	ldrsb    r1, [r0, #3]             ; 0200AECC d310d0e1
	cmp      r1, #0                   ; 0200AED0 000051e3
	ldrne    r0, [r0]                 ; 0200AED4 00009015
	bx       lr                       ; 0200AED8 1eff2fe1


FsSub_0200AEDC::
; General logic (not yet identified)
; arm at 0x0200AEDC, 0x48 bytes, class: power
; calls: Sub_0200B2EC, Power_0200A0F4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200AEDC 38402de9
	sub      sp, sp, #0x48            ; 0200AEE0 48d04de2
	mov      r5, r0                   ; 0200AEE4 0050a0e1
	add      r4, sp, #0               ; 0200AEE8 00408de2
	mov      r0, r4                   ; 0200AEEC 0400a0e1
	str      r1, [r5, #0x20]          ; 0200AEF0 201085e5
	str      r2, [r5, #0x24]          ; 0200AEF4 242085e5
	bl       Sub_0200B2EC             ; 0200AEF8 fb0000eb
	mov      r0, r4                   ; 0200AEFC 0400a0e1
	str      r5, [sp, #8]             ; 0200AF00 08508de5
	mov      r1, #0x11                ; 0200AF04 1110a0e3
	bl       Power_0200A0F4           ; 0200AF08 79fcffeb
	ldr      r1, [r5, #0x14]          ; 0200AF0C 141095e5
	mov      r0, #1                   ; 0200AF10 0100a0e3
	orr      r1, r1, #2               ; 0200AF14 021081e3
	str      r1, [r5, #0x14]          ; 0200AF18 141085e5
	add      sp, sp, #0x48            ; 0200AF1C 48d08de2
	pop      {r3, r4, r5, pc}         ; 0200AF20 3880bde8


Sub_0200AF24::
; Contains a loop
; arm at 0x0200AF24, 0xC0 bytes
; calls: OsDisableIrq, Sub_0200AFE4, Power_02009FF8, Sub_0200B074, Sub_0200B2EC, Power_0200A0F4, OsRestoreIrq
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0200AF24 f0412de9
	sub      sp, sp, #0x48            ; 0200AF28 48d04de2
	mov      r5, r0                   ; 0200AF2C 0050a0e1
	bl       OsDisableIrq             ; 0200AF30 eff0ffeb
	ldr      r1, [r5, #0x14]          ; 0200AF34 141095e5
	mov      r4, r0                   ; 0200AF38 0040a0e1
	tst      r1, #2                   ; 0200AF3C 020011e3
	movne    r0, #1                   ; 0200AF40 0100a013
	moveq    r0, #0                   ; 0200AF44 0000a003
	cmp      r0, #0                   ; 0200AF48 000050e3
	beq      .loc_0200AFD0            ; 0200AF4C 1f00000a
	mov      r0, r5                   ; 0200AF50 0500a0e1
	bl       Sub_0200AFE4             ; 0200AF54 220000eb
	ldr      r1, [r5, #0x14]          ; 0200AF58 141095e5
	mov      r7, r0                   ; 0200AF5C 0070a0e1
	ldr      r0, [r5, #8]             ; 0200AF60 080095e5
	orr      r1, r1, #0x80            ; 0200AF64 801081e3
	str      r1, [r5, #0x14]          ; 0200AF68 141085e5
	cmp      r0, #0                   ; 0200AF6C 000050e3
	beq      .loc_0200AF90            ; 0200AF70 0600000a
	mov      r6, #3                   ; 0200AF74 0360a0e3
.loc_0200AF78:
	ldr      r8, [r0]                 ; 0200AF78 008090e5
	mov      r1, r6                   ; 0200AF7C 0610a0e1
	bl       Power_02009FF8           ; 0200AF80 1cfcffeb
	mov      r0, r8                   ; 0200AF84 0800a0e1
	cmp      r8, #0                   ; 0200AF88 000058e3
	bne      .loc_0200AF78            ; 0200AF8C f9ffff1a
.loc_0200AF90:
	mov      r0, #0                   ; 0200AF90 0000a0e3
	str      r0, [r5, #8]             ; 0200AF94 080085e5
	cmp      r7, #0                   ; 0200AF98 000057e3
	beq      .loc_0200AFA8            ; 0200AF9C 0100000a
	mov      r0, r5                   ; 0200AFA0 0500a0e1
	bl       Sub_0200B074             ; 0200AFA4 320000eb
.loc_0200AFA8:
	add      r6, sp, #0               ; 0200AFA8 00608de2
	mov      r0, r6                   ; 0200AFAC 0600a0e1
	bl       Sub_0200B2EC             ; 0200AFB0 cd0000eb
	mov      r0, r6                   ; 0200AFB4 0600a0e1
	str      r5, [sp, #8]             ; 0200AFB8 08508de5
	mov      r1, #0x12                ; 0200AFBC 1210a0e3
	bl       Power_0200A0F4           ; 0200AFC0 4bfcffeb
	ldr      r0, [r5, #0x14]          ; 0200AFC4 140095e5
	bic      r0, r0, #0xa2            ; 0200AFC8 a200c0e3
	str      r0, [r5, #0x14]          ; 0200AFCC 140085e5
.loc_0200AFD0:
	mov      r0, r4                   ; 0200AFD0 0400a0e1
	bl       OsRestoreIrq             ; 0200AFD4 cbf0ffeb
	mov      r0, #1                   ; 0200AFD8 0100a0e3
	add      sp, sp, #0x48            ; 0200AFDC 48d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0200AFE0 f081bde8


Sub_0200AFE4::
; Contains a loop
; arm at 0x0200AFE4, 0x90 bytes
; calls: OsDisableIrq, Sub_020056AC, OsRestoreIrq
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0200AFE4 f8402de9
	mov      r6, r0                   ; 0200AFE8 0060a0e1
	bl       OsDisableIrq             ; 0200AFEC c0f0ffeb
	ldr      r1, [r6, #0x14]          ; 0200AFF0 141096e5
	mov      r4, r0                   ; 0200AFF4 0040a0e1
	tst      r1, #8                   ; 0200AFF8 080011e3
	movne    r0, #1                   ; 0200AFFC 0100a013
	moveq    r0, #0                   ; 0200B000 0000a003
	mov      r5, #1                   ; 0200B004 0150a0e3
	cmp      r0, #0                   ; 0200B008 000050e3
	movne    r5, #0                   ; 0200B00C 0050a013
	cmp      r5, #0                   ; 0200B010 000055e3
	beq      .loc_0200B064            ; 0200B014 1200000a
	ldr      r0, [r6, #0x14]          ; 0200B018 140096e5
	tst      r0, #0x10                ; 0200B01C 100010e3
	orreq    r0, r0, #8               ; 0200B020 08008003
	streq    r0, [r6, #0x14]          ; 0200B024 14008605
	beq      .loc_0200B064            ; 0200B028 0d00000a
	orr      r0, r0, #0x40            ; 0200B02C 400080e3
	str      r0, [r6, #0x14]          ; 0200B030 140086e5
	bl       OsDisableIrq             ; 0200B034 aef0ffeb
	ldr      r1, [r6, #0x14]          ; 0200B038 141096e5
	mov      r7, r0                   ; 0200B03C 0070a0e1
	tst      r1, #0x40                ; 0200B040 400011e3
	beq      .loc_0200B05C            ; 0200B044 0400000a
.loc_0200B048:
	add      r0, r6, #0xc             ; 0200B048 0c0086e2
	bl       Sub_020056AC             ; 0200B04C 96e9ffeb
	ldr      r0, [r6, #0x14]          ; 0200B050 140096e5
	tst      r0, #0x40                ; 0200B054 400010e3
	bne      .loc_0200B048            ; 0200B058 faffff1a
.loc_0200B05C:
	mov      r0, r7                   ; 0200B05C 0700a0e1
	bl       OsRestoreIrq             ; 0200B060 a8f0ffeb
.loc_0200B064:
	mov      r0, r4                   ; 0200B064 0400a0e1
	bl       OsRestoreIrq             ; 0200B068 a6f0ffeb
	mov      r0, r5                   ; 0200B06C 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0200B070 f880bde8


Sub_0200B074::
; General logic (not yet identified)
; arm at 0x0200B074, 0x5C bytes
; calls: OsDisableIrq, OsRestoreIrq, Sub_0200A474, Sub_0200A614
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200B074 38402de9
	mov      r5, r0                   ; 0200B078 0050a0e1
	bl       OsDisableIrq             ; 0200B07C 9cf0ffeb
	ldr      r1, [r5, #0x14]          ; 0200B080 141095e5
	mov      r4, #1                   ; 0200B084 0140a0e3
	tst      r1, #8                   ; 0200B088 080011e3
	movne    r1, #1                   ; 0200B08C 0110a013
	moveq    r1, #0                   ; 0200B090 0010a003
	cmp      r1, #0                   ; 0200B094 000051e3
	movne    r4, #0                   ; 0200B098 0040a013
	cmp      r4, #0                   ; 0200B09C 000054e3
	ldreq    r1, [r5, #0x14]          ; 0200B0A0 14109505
	biceq    r1, r1, #8               ; 0200B0A4 0810c103
	streq    r1, [r5, #0x14]          ; 0200B0A8 14108505
	bl       OsRestoreIrq             ; 0200B0AC 95f0ffeb
	mov      r0, r5                   ; 0200B0B0 0500a0e1
	mov      r1, #1                   ; 0200B0B4 0110a0e3
	bl       Sub_0200A474             ; 0200B0B8 edfcffeb
	cmp      r0, #0                   ; 0200B0BC 000050e3
	beq      .loc_0200B0C8            ; 0200B0C0 0000000a
	bl       Sub_0200A614             ; 0200B0C4 52fdffeb
.loc_0200B0C8:
	mov      r0, r4                   ; 0200B0C8 0400a0e1
	pop      {r3, r4, r5, pc}         ; 0200B0CC 3880bde8


Sub_0200B0D0::
; General logic (not yet identified)
; arm at 0x0200B0D0, 0x6C bytes
; calls: OsDisableIrq, Sub_020056FC, OsRestoreIrq, Power_02009FF8, Sub_0200A474, Sub_0200A614
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0200B0D0 70402de9
	mov      r4, r0                   ; 0200B0D4 0040a0e1
	ldr      r5, [r4, #8]             ; 0200B0D8 085094e5
	mov      r6, r1                   ; 0200B0DC 0160a0e1
	ldr      r0, [r5, #0xc]           ; 0200B0E0 0c0095e5
	tst      r0, #4                   ; 0200B0E4 040010e3
	beq      .loc_0200B118            ; 0200B0E8 0a00000a
	bl       OsDisableIrq             ; 0200B0EC 80f0ffeb
	ldr      r1, [r5, #0xc]           ; 0200B0F0 0c1095e5
	mov      r4, r0                   ; 0200B0F4 0040a0e1
	orr      r0, r1, #8               ; 0200B0F8 080081e3
	str      r0, [r5, #0xc]           ; 0200B0FC 0c0085e5
	add      r0, r5, #0x18            ; 0200B100 180085e2
	str      r6, [r5, #0x14]          ; 0200B104 146085e5
	bl       Sub_020056FC             ; 0200B108 7be9ffeb
	mov      r0, r4                   ; 0200B10C 0400a0e1
	bl       OsRestoreIrq             ; 0200B110 7cf0ffeb
	pop      {r4, r5, r6, pc}         ; 0200B114 7080bde8
.loc_0200B118:
	mov      r0, r5                   ; 0200B118 0500a0e1
	bl       Power_02009FF8           ; 0200B11C b5fbffeb
	mov      r0, r4                   ; 0200B120 0400a0e1
	mov      r1, #1                   ; 0200B124 0110a0e3
	bl       Sub_0200A474             ; 0200B128 d1fcffeb
	cmp      r0, #0                   ; 0200B12C 000050e3
	popeq    {r4, r5, r6, pc}         ; 0200B130 7080bd08
	bl       Sub_0200A614             ; 0200B134 36fdffeb
	pop      {r4, r5, r6, pc}         ; 0200B138 7080bde8


Sub_0200B13C::
; Contains a loop
; arm at 0x0200B13C, 0xA4 bytes
; calls: OsDisableIrq, OsRestoreIrq, Sub_0200A698, Sub_020056AC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200B13C 38402de9
	mov      r4, r0                   ; 0200B140 0040a0e1
	mov      r5, #0                   ; 0200B144 0050a0e3
	bl       OsDisableIrq             ; 0200B148 69f0ffeb
	ldr      r1, [r4, #0xc]           ; 0200B14C 0c1094e5
	tst      r1, #1                   ; 0200B150 010011e3
	movne    r1, #1                   ; 0200B154 0110a013
	moveq    r1, r5                   ; 0200B158 0510a001
	cmp      r1, #0                   ; 0200B15C 000051e3
	beq      .loc_0200B184            ; 0200B160 0700000a
	ldr      r1, [r4, #0xc]           ; 0200B164 0c1094e5
	tst      r1, #0x44                ; 0200B168 440011e3
	moveq    r5, #1                   ; 0200B16C 0150a003
	movne    r5, #0                   ; 0200B170 0050a013
	cmp      r5, #0                   ; 0200B174 000055e3
	ldrne    r1, [r4, #0xc]           ; 0200B178 0c109415
	orrne    r1, r1, #4               ; 0200B17C 04108113
	strne    r1, [r4, #0xc]           ; 0200B180 0c108415
.loc_0200B184:
	bl       OsRestoreIrq             ; 0200B184 5ff0ffeb
	cmp      r5, #0                   ; 0200B188 000055e3
	beq      .loc_0200B19C            ; 0200B18C 0200000a
	mov      r0, r4                   ; 0200B190 0400a0e1
	bl       Sub_0200A698             ; 0200B194 3ffdffeb
	b        .loc_0200B1CC            ; 0200B198 0b0000ea
.loc_0200B19C:
	bl       OsDisableIrq             ; 0200B19C 54f0ffeb
	ldr      r1, [r4, #0xc]           ; 0200B1A0 0c1094e5
	mov      r5, r0                   ; 0200B1A4 0050a0e1
	tst      r1, #1                   ; 0200B1A8 010011e3
	beq      .loc_0200B1C4            ; 0200B1AC 0400000a
.loc_0200B1B0:
	add      r0, r4, #0x18            ; 0200B1B0 180084e2
	bl       Sub_020056AC             ; 0200B1B4 3ce9ffeb
	ldr      r0, [r4, #0xc]           ; 0200B1B8 0c0094e5
	tst      r0, #1                   ; 0200B1BC 010010e3
	bne      .loc_0200B1B0            ; 0200B1C0 faffff1a
.loc_0200B1C4:
	mov      r0, r5                   ; 0200B1C4 0500a0e1
	bl       OsRestoreIrq             ; 0200B1C8 4ef0ffeb
.loc_0200B1CC:
	ldr      r0, [r4, #0x14]          ; 0200B1CC 140094e5
	cmp      r0, #0                   ; 0200B1D0 000050e3
	moveq    r0, #1                   ; 0200B1D4 0100a003
	movne    r0, #0                   ; 0200B1D8 0000a013
	pop      {r3, r4, r5, pc}         ; 0200B1DC 3880bde8


Strlen_0200B1E0::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0200B1E0, 0x40 bytes, class: strlen
; called from 2 known site(s)
	.arm
	sub      r3, r1, #1               ; 0200B1E0 013041e2
	b        .loc_0200B1EC            ; 0200B1E4 000000ea
.loc_0200B1E8:
	sub      r3, r3, #1               ; 0200B1E8 013043e2
.loc_0200B1EC:
	cmp      r3, #0                   ; 0200B1EC 000053e3
	ble      .loc_0200B20C            ; 0200B1F0 050000da
	add      r2, r0, r3               ; 0200B1F4 032080e0
	ldrb     r2, [r2, #-1]            ; 0200B1F8 012052e5
	eor      r2, r2, #0x20            ; 0200B1FC 202022e2
	sub      r2, r2, #0xa1            ; 0200B200 a12042e2
	cmp      r2, #0x3c                ; 0200B204 3c0052e3
	blo      .loc_0200B1E8            ; 0200B208 f6ffff3a
.loc_0200B20C:
	sub      r1, r1, #1               ; 0200B20C 011041e2
	sub      r0, r1, r3               ; 0200B210 030041e0
	and      r0, r0, #1               ; 0200B214 010000e2
	sub      r0, r1, r0               ; 0200B218 000041e0
	bx       lr                       ; 0200B21C 1eff2fe1


Memcpy_0200B220::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0200B220, 0x54 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0200B220 08402de9
	mov      r3, #0                   ; 0200B224 0030a0e3
	mov      ip, #1                   ; 0200B228 01c0a0e3
	b        .loc_0200B250            ; 0200B22C 070000ea
.loc_0200B230:
	and      r2, lr, #0xff            ; 0200B230 ff200ee2
	eor      r2, r2, #0x20            ; 0200B234 202022e2
	sub      r2, r2, #0xa1            ; 0200B238 a12042e2
	cmp      r2, #0x3c                ; 0200B23C 3c0052e3
	movlo    r2, ip                   ; 0200B240 0c20a031
	movhs    r2, r3                   ; 0200B244 0320a021
	add      r1, r1, #1               ; 0200B248 011081e2
	add      r1, r1, r2               ; 0200B24C 021081e0
.loc_0200B250:
	ldrsb    lr, [r0, r1]             ; 0200B250 d1e090e1
	cmp      lr, #0                   ; 0200B254 00005ee3
	andne    r2, lr, #0xff            ; 0200B258 ff200e12
	cmpne    r2, #0x2f                ; 0200B25C 2f005213
	beq      .loc_0200B26C            ; 0200B260 0100000a
	cmp      r2, #0x5c                ; 0200B264 5c0052e3
	bne      .loc_0200B230            ; 0200B268 f0ffff1a
.loc_0200B26C:
	mov      r0, r1                   ; 0200B26C 0100a0e1
	pop      {r3, pc}                 ; 0200B270 0880bde8


Sub_0200B274::
; Contains a loop
; arm at 0x0200B274, 0x34 bytes
; calls: Strlen_0200B1E0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0200B274 10402de9
	mov      r4, r0                   ; 0200B278 0040a0e1
.loc_0200B27C:
	mov      r0, r4                   ; 0200B27C 0400a0e1
	bl       Strlen_0200B1E0          ; 0200B280 d6ffffeb
	movs     r1, r0                   ; 0200B284 0010b0e1
	bmi      .loc_0200B2A0            ; 0200B288 0400004a
	ldrb     r0, [r4, r1]             ; 0200B28C 0100d4e7
	cmp      r0, #0x2f                ; 0200B290 2f0050e3
	beq      .loc_0200B2A0            ; 0200B294 0100000a
	cmp      r0, #0x5c                ; 0200B298 5c0050e3
	bne      .loc_0200B27C            ; 0200B29C f6ffff1a
.loc_0200B2A0:
	mov      r0, r1                   ; 0200B2A0 0100a0e1
	pop      {r4, pc}                 ; 0200B2A4 1080bde8


Sub_0200B2A8::
; General logic (not yet identified)
; arm at 0x0200B2A8, 0x44 bytes
; calls: Memcpy_0201AD98, Strlen_0200B1E0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200B2A8 38402de9
	mov      r5, r0                   ; 0200B2AC 0050a0e1
	bl       Memcpy_0201AD98          ; 0200B2B0 b83e00eb
	mov      r4, r0                   ; 0200B2B4 0040a0e1
	mov      r0, r5                   ; 0200B2B8 0500a0e1
	mov      r1, r4                   ; 0200B2BC 0410a0e1
	bl       Strlen_0200B1E0          ; 0200B2C0 c6ffffeb
	cmp      r0, #0                   ; 0200B2C4 000050e3
	blt      .loc_0200B2E4            ; 0200B2C8 050000ba
	ldrb     r1, [r5, r0]             ; 0200B2CC 0010d5e7
	cmp      r1, #0x2f                ; 0200B2D0 2f0051e3
	cmpne    r1, #0x5c                ; 0200B2D4 5c005113
	moveq    r1, #0                   ; 0200B2D8 0010a003
	moveq    r4, r0                   ; 0200B2DC 0040a001
	strbeq   r1, [r5, r0]             ; 0200B2E0 0010c507
.loc_0200B2E4:
	mov      r0, r4                   ; 0200B2E4 0400a0e1
	pop      {r3, r4, r5, pc}         ; 0200B2E8 3880bde8


Sub_0200B2EC::
; Leaf function (calls nothing)
; arm at 0x0200B2EC, 0x2C bytes
; called from 22 known site(s)
	.arm
	mov      r2, #0                   ; 0200B2EC 0020a0e3
	orr      r1, r2, #0x2300          ; 0200B2F0 231c82e3
	str      r2, [r0, #8]             ; 0200B2F4 082080e5
	str      r2, [r0, #4]             ; 0200B2F8 042080e5
	str      r2, [r0]                 ; 0200B2FC 002080e5
	str      r2, [r0, #0x1c]          ; 0200B300 1c2080e5
	str      r2, [r0, #0x18]          ; 0200B304 182080e5
	str      r1, [r0, #0xc]           ; 0200B308 0c1080e5
	str      r2, [r0, #0x10]          ; 0200B30C 102080e5
	str      r2, [r0, #0x14]          ; 0200B310 142080e5
	bx       lr                       ; 0200B314 1eff2fe1


Sub_0200B318::
; General logic (not yet identified)
; arm at 0x0200B318, 0x8C bytes
; calls: Sub_0200AA14, Sub_0200B2EC, Sub_0200A71C
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 0200B318 f0432de9
	sub      sp, sp, #0x174           ; 0200B31C 5ddf4de2
	add      r6, sp, #0x5c            ; 0200B320 5c608de2
	mov      r8, r0                   ; 0200B324 0080a0e1
	mov      r0, r1                   ; 0200B328 0100a0e1
	mov      r7, #0                   ; 0200B32C 0070a0e3
	add      r1, sp, #0               ; 0200B330 00108de2
	mov      r2, r6                   ; 0200B334 0620a0e1
	str      r7, [sp]                 ; 0200B338 00708de5
	bl       Sub_0200AA14             ; 0200B33C b4fdffeb
	movs     r5, r0                   ; 0200B340 0050b0e1
	beq      .loc_0200B398            ; 0200B344 1300000a
	add      r4, sp, #0x14            ; 0200B348 14408de2
	mov      r0, r4                   ; 0200B34C 0400a0e1
	bl       Sub_0200B2EC             ; 0200B350 e5ffffeb
	ldr      r3, [sp]                 ; 0200B354 00309de5
	add      ip, sp, #4               ; 0200B358 04c08de2
	mov      sb, #1                   ; 0200B35C 0190a0e3
	mov      r0, r4                   ; 0200B360 0400a0e1
	mov      r2, sb                   ; 0200B364 0920a0e1
	mov      r1, #4                   ; 0200B368 0410a0e3
	str      r5, [sp, #0x1c]          ; 0200B36C 1c508de5
	str      ip, [sp, #0x24]          ; 0200B370 24c08de5
	str      r3, [sp, #4]             ; 0200B374 04308de5
	str      r6, [sp, #8]             ; 0200B378 08608de5
	str      r7, [sp, #0x10]          ; 0200B37C 10708de5
	bl       Sub_0200A71C             ; 0200B380 e5fcffeb
	cmp      r0, #0                   ; 0200B384 000050e3
	strne    r5, [r8]                 ; 0200B388 00508815
	ldrne    r0, [sp, #0xc]           ; 0200B38C 0c009d15
	movne    r7, sb                   ; 0200B390 0970a011
	strne    r0, [r8, #4]             ; 0200B394 04008815
.loc_0200B398:
	mov      r0, r7                   ; 0200B398 0700a0e1
	add      sp, sp, #0x174           ; 0200B39C 5ddf8de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0200B3A0 f083bde8


Sub_0200B3A4::
; General logic (not yet identified)
; arm at 0x0200B3A4, 0x40 bytes
; calls: Sub_0200A71C
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 0200B3A4 08402de9
	sub      sp, sp, #0x10            ; 0200B3A8 10d04de2
	add      ip, sp, #0               ; 0200B3AC 00c08de2
	str      r1, [r0, #8]             ; 0200B3B0 081080e5
	str      ip, [r0, #0x10]          ; 0200B3B4 10c080e5
	ldr      lr, [sp, #0x18]          ; 0200B3B8 18e09de5
	str      r2, [sp, #4]             ; 0200B3BC 04208de5
	mov      ip, #0                   ; 0200B3C0 00c0a0e3
	mov      r1, #7                   ; 0200B3C4 0710a0e3
	mov      r2, #1                   ; 0200B3C8 0120a0e3
	str      lr, [sp]                 ; 0200B3CC 00e08de5
	str      r3, [sp, #8]             ; 0200B3D0 08308de5
	str      ip, [sp, #0xc]           ; 0200B3D4 0cc08de5
	bl       Sub_0200A71C             ; 0200B3D8 cffcffeb
	add      sp, sp, #0x10            ; 0200B3DC 10d08de2
	pop      {r3, pc}                 ; 0200B3E0 0880bde8


Sub_0200B3E4::
; General logic (not yet identified)
; arm at 0x0200B3E4, 0x58 bytes
; calls: Sub_0200A71C
; called from 6 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 0200B3E4 0f002de9
	push     {r3, lr}                 ; 0200B3E8 08402de9
	sub      sp, sp, #8               ; 0200B3EC 08d04de2
	ldr      r2, [sp, #0x14]          ; 0200B3F0 14209de5
	ldr      r3, [sp, #0x18]          ; 0200B3F4 18309de5
	cmp      r2, #0                   ; 0200B3F8 000052e3
	mov      ip, #0                   ; 0200B3FC 00c0a0e3
	beq      .loc_0200B428            ; 0200B400 0800000a
	add      r1, sp, #0               ; 0200B404 00108de2
	str      r2, [r0, #8]             ; 0200B408 082080e5
	str      r1, [r0, #0x10]          ; 0200B40C 101080e5
	mov      r1, #6                   ; 0200B410 0610a0e3
	mov      r2, #1                   ; 0200B414 0120a0e3
	str      r3, [sp]                 ; 0200B418 00308de5
	str      ip, [sp, #4]             ; 0200B41C 04c08de5
	bl       Sub_0200A71C             ; 0200B420 bdfcffeb
	mov      ip, r0                   ; 0200B424 00c0a0e1
.loc_0200B428:
	mov      r0, ip                   ; 0200B428 0c00a0e1
	add      sp, sp, #8               ; 0200B42C 08d08de2
	pop      {r3, lr}                 ; 0200B430 0840bde8
	add      sp, sp, #0x10            ; 0200B434 10d08de2
	bx       lr                       ; 0200B438 1eff2fe1


Sub_0200B43C::
; General logic (not yet identified)
; arm at 0x0200B43C, 0x84 bytes
; calls: Sub_0200AA14, Sub_0200B2EC, Sub_0200A71C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0200B43C f8432de9
	sub      sp, sp, #0x128           ; 0200B440 4adf4de2
	add      r4, sp, #0x10            ; 0200B444 10408de2
	mov      r7, r0                   ; 0200B448 0070a0e1
	mov      r0, r1                   ; 0200B44C 0100a0e1
	mov      r6, r2                   ; 0200B450 0260a0e1
	mov      r5, #0                   ; 0200B454 0050a0e3
	add      r1, sp, #0               ; 0200B458 00108de2
	mov      r2, r4                   ; 0200B45C 0420a0e1
	str      r5, [sp]                 ; 0200B460 00508de5
	bl       Sub_0200AA14             ; 0200B464 6afdffeb
	movs     sb, r0                   ; 0200B468 0090b0e1
	beq      .loc_0200B4B4            ; 0200B46C 1000000a
	mov      r0, r7                   ; 0200B470 0700a0e1
	bl       Sub_0200B2EC             ; 0200B474 9cffffeb
	add      r0, sp, #4               ; 0200B478 04008de2
	str      r0, [r7, #0x10]          ; 0200B47C 100087e5
	str      sb, [r7, #8]             ; 0200B480 089087e5
	mov      r8, #1                   ; 0200B484 0180a0e3
	ldr      r3, [sp]                 ; 0200B488 00309de5
	mov      r0, r7                   ; 0200B48C 0700a0e1
	mov      r2, r8                   ; 0200B490 0820a0e1
	mov      r1, #0xd                 ; 0200B494 0d10a0e3
	str      r3, [sp, #4]             ; 0200B498 04308de5
	str      r4, [sp, #8]             ; 0200B49C 08408de5
	str      r6, [sp, #0xc]           ; 0200B4A0 0c608de5
	bl       Sub_0200A71C             ; 0200B4A4 9cfcffeb
	cmp      r0, #0                   ; 0200B4A8 000050e3
	movne    r5, r8                   ; 0200B4AC 0850a011
	streq    r5, [r7, #8]             ; 0200B4B0 08508705
.loc_0200B4B4:
	mov      r0, r5                   ; 0200B4B4 0500a0e1
	add      sp, sp, #0x128           ; 0200B4B8 4adf8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0200B4BC f883bde8


Sub_0200B4C0::
; Leaf function (calls nothing)
; arm at 0x0200B4C0, 0x14 bytes
; called from 9 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 0200B4C0 08c09fe5
	mov      r1, #8                   ; 0200B4C4 0810a0e3
	mov      r2, #1                   ; 0200B4C8 0120a0e3
	bx       ip                       ; 0200B4CC 1cff2fe1
	; func pointer -> Sub_0200A71C
	.word    0x0200A71C          ; 0200B4D0


Sub_0200B4D4::
; General logic (not yet identified)
; arm at 0x0200B4D4, 0x58 bytes
; calls: Sub_0200CEEC, Sub_0200A71C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200B4D4 38402de9
	sub      sp, sp, #8               ; 0200B4D8 08d04de2
	mov      r4, #0                   ; 0200B4DC 0040a0e3
	add      r1, sp, #4               ; 0200B4E0 04108de2
	mov      r5, r0                   ; 0200B4E4 0050a0e1
	str      r4, [sp, #4]             ; 0200B4E8 04408de5
	bl       Sub_0200CEEC             ; 0200B4EC 7e0600eb
	cmp      r0, #0                   ; 0200B4F0 000050e3
	bne      .loc_0200B520            ; 0200B4F4 0900001a
	add      r1, sp, #0               ; 0200B4F8 00108de2
	str      r1, [r5, #0x10]          ; 0200B4FC 101085e5
	mov      r0, r5                   ; 0200B500 0500a0e1
	mov      r1, #0xf                 ; 0200B504 0f10a0e3
	mov      r2, #1                   ; 0200B508 0120a0e3
	str      r4, [sp]                 ; 0200B50C 00408de5
	bl       Sub_0200A71C             ; 0200B510 81fcffeb
	cmp      r0, #0                   ; 0200B514 000050e3
	ldrne    r0, [sp]                 ; 0200B518 00009d15
	strne    r0, [sp, #4]             ; 0200B51C 04008d15
.loc_0200B520:
	ldr      r0, [sp, #4]             ; 0200B520 04009de5
	add      sp, sp, #8               ; 0200B524 08d08de2
	pop      {r3, r4, r5, pc}         ; 0200B528 3880bde8


Sub_0200B52C::
; General logic (not yet identified)
; arm at 0x0200B52C, 0x58 bytes
; calls: Sub_0200CF2C, Sub_0200A71C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200B52C 38402de9
	sub      sp, sp, #8               ; 0200B530 08d04de2
	mov      r4, #0                   ; 0200B534 0040a0e3
	add      r1, sp, #4               ; 0200B538 04108de2
	mov      r5, r0                   ; 0200B53C 0050a0e1
	str      r4, [sp, #4]             ; 0200B540 04408de5
	bl       Sub_0200CF2C             ; 0200B544 780600eb
	cmp      r0, #0                   ; 0200B548 000050e3
	bne      .loc_0200B578            ; 0200B54C 0900001a
	add      r1, sp, #0               ; 0200B550 00108de2
	str      r1, [r5, #0x10]          ; 0200B554 101085e5
	mov      r0, r5                   ; 0200B558 0500a0e1
	mov      r1, #0x10                ; 0200B55C 1010a0e3
	mov      r2, #1                   ; 0200B560 0120a0e3
	str      r4, [sp]                 ; 0200B564 00408de5
	bl       Sub_0200A71C             ; 0200B568 6bfcffeb
	cmp      r0, #0                   ; 0200B56C 000050e3
	ldrne    r0, [sp]                 ; 0200B570 00009d15
	strne    r0, [sp, #4]             ; 0200B574 04008d15
.loc_0200B578:
	ldr      r0, [sp, #4]             ; 0200B578 04009de5
	add      sp, sp, #8               ; 0200B57C 08d08de2
	pop      {r3, r4, r5, pc}         ; 0200B580 3880bde8


Sub_0200B584::
; General logic (not yet identified)
; arm at 0x0200B584, 0x2C bytes
; calls: Sub_0200A71C
; called from 11 known site(s)
	.arm
	push     {r3, lr}                 ; 0200B584 08402de9
	sub      sp, sp, #8               ; 0200B588 08d04de2
	add      r3, sp, #0               ; 0200B58C 00308de2
	str      r3, [r0, #0x10]          ; 0200B590 103080e5
	str      r1, [sp]                 ; 0200B594 00108de5
	str      r2, [sp, #4]             ; 0200B598 04208de5
	mov      r1, #0xe                 ; 0200B59C 0e10a0e3
	mov      r2, #1                   ; 0200B5A0 0120a0e3
	bl       Sub_0200A71C             ; 0200B5A4 5cfcffeb
	add      sp, sp, #8               ; 0200B5A8 08d08de2
	pop      {r3, pc}                 ; 0200B5AC 0880bde8


Sub_0200B5B0::
; General logic (not yet identified)
; arm at 0x0200B5B0, 0x54 bytes
; calls: Sub_0200A71C
; called from 16 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200B5B0 38402de9
	sub      sp, sp, #8               ; 0200B5B4 08d04de2
	add      r3, sp, #0               ; 0200B5B8 00308de2
	mov      r5, r0                   ; 0200B5BC 0050a0e1
	str      r3, [r5, #0x10]          ; 0200B5C0 103085e5
	str      r1, [sp]                 ; 0200B5C4 00108de5
	mov      r4, #1                   ; 0200B5C8 0140a0e3
	str      r2, [sp, #4]             ; 0200B5CC 04208de5
	mov      r2, r4                   ; 0200B5D0 0420a0e1
	mov      r1, #0                   ; 0200B5D4 0010a0e3
	bl       Sub_0200A71C             ; 0200B5D8 4ffcffeb
	cmp      r0, #0                   ; 0200B5DC 000050e3
	ldrne    r2, [sp, #4]             ; 0200B5E0 04209d15
	bne      .loc_0200B5F8            ; 0200B5E4 0300001a
	ldr      r0, [r5, #0x14]          ; 0200B5E8 140095e5
	sub      r2, r4, #2               ; 0200B5EC 022044e2
	cmp      r0, #6                   ; 0200B5F0 060050e3
	ldrne    r2, [sp, #4]             ; 0200B5F4 04209d15
.loc_0200B5F8:
	mov      r0, r2                   ; 0200B5F8 0200a0e1
	add      sp, sp, #8               ; 0200B5FC 08d08de2
	pop      {r3, r4, r5, pc}         ; 0200B600 3880bde8


Sub_0200B604::
; General logic (not yet identified)
; arm at 0x0200B604, 0x78 bytes
; calls: Sub_0200CF2C, Sub_0200CEEC, Sub_0200A71C
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0200B604 70402de9
	sub      sp, sp, #8               ; 0200B608 08d04de2
	mov      r5, r1                   ; 0200B60C 0150a0e1
	add      r1, sp, #0               ; 0200B610 00108de2
	mov      r6, r0                   ; 0200B614 0060a0e1
	mov      r4, r2                   ; 0200B618 0240a0e1
	bl       Sub_0200CF2C             ; 0200B61C 420600eb
	cmp      r0, #0                   ; 0200B620 000050e3
	beq      .loc_0200B650            ; 0200B624 0900000a
	add      r1, sp, #4               ; 0200B628 04108de2
	mov      r0, r6                   ; 0200B62C 0600a0e1
	bl       Sub_0200CEEC             ; 0200B630 2d0600eb
	cmp      r0, #0                   ; 0200B634 000050e3
	beq      .loc_0200B650            ; 0200B638 0400000a
	ldr      r2, [sp]                 ; 0200B63C 00209de5
	ldr      r1, [sp, #4]             ; 0200B640 04109de5
	add      r0, r2, r4               ; 0200B644 040082e0
	cmp      r0, r1                   ; 0200B648 010050e1
	subhi    r4, r1, r2               ; 0200B64C 02404180
.loc_0200B650:
	mov      r1, #0                   ; 0200B650 0010a0e3
	add      r3, r6, #0x30            ; 0200B654 303086e2
	mov      r0, r6                   ; 0200B658 0600a0e1
	mov      r2, r1                   ; 0200B65C 0120a0e1
	str      r3, [r6, #0x10]          ; 0200B660 103086e5
	str      r5, [r6, #0x30]          ; 0200B664 305086e5
	str      r4, [r3, #4]             ; 0200B668 044083e5
	bl       Sub_0200A71C             ; 0200B66C 2afcffeb
	mov      r0, r4                   ; 0200B670 0400a0e1
	add      sp, sp, #8               ; 0200B674 08d08de2
	pop      {r4, r5, r6, pc}         ; 0200B678 7080bde8


Thunk_0200B67C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200B67C, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 0200B67C 04c09fe5
	mov      r2, #1                   ; 0200B680 0120a0e3
	bx       ip                       ; 0200B684 1cff2fe1
	; func pointer -> Sub_0200B43C
	.word    0x0200B43C          ; 0200B688


Thunk_0200B68C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200B68C, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0200B68C 00c09fe5
	bx       ip                       ; 0200B690 1cff2fe1
	; func pointer -> Sub_0200B4D4
	.word    0x0200B4D4          ; 0200B694


Thunk_0200B698::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200B698, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0200B698 00c09fe5
	bx       ip                       ; 0200B69C 1cff2fe1
	; func pointer -> FsSub_0200A8E0
	.word    0x0200A8E0          ; 0200B6A0


Sub_0200B6A4::
; General logic (not yet identified)
; arm at 0x0200B6A4, 0x70 bytes
; calls: Sub_020073AC, Sub_0200A854
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0200B6A4 10402de9
	bl       Sub_020073AC             ; 0200B6A8 3fefffeb
	cmp      r0, #2                   ; 0200B6AC 020050e3
	ldrne    r0, [pc, #0x50]          ; 0200B6B0 50009f15
	mov      r1, #0                   ; 0200B6B4 0010a0e3
	strne    r1, [r0, #4]             ; 0200B6B8 04108015
	strne    r1, [r0, #8]             ; 0200B6BC 08108015
	strne    r1, [r0, #0xc]           ; 0200B6C0 0c108015
	bne      .loc_0200B6DC            ; 0200B6C4 0400001a
	ldr      r0, [pc, #0x38]          ; 0200B6C8 38009fe5
	mvn      r2, #0                   ; 0200B6CC 0020e0e3
	str      r2, [r0, #4]             ; 0200B6D0 042080e5
	str      r1, [r0, #8]             ; 0200B6D4 081080e5
	str      r2, [r0, #0xc]           ; 0200B6D8 0c2080e5
.loc_0200B6DC:
	str      r1, [r0, #0x10]          ; 0200B6DC 101080e5
	; ptr 0x0211BB28
	ldr      r1, [pc, #0x24]          ; 0200B6E0 24109fe5
	ldr      r4, [pc, #0x1c]          ; 0200B6E4 1c409fe5
	; ptr 0x02146144
	ldr      r0, [pc, #0x20]          ; 0200B6E8 20009fe5
	str      r1, [r4, #0x14]          ; 0200B6EC 141084e5
	mov      r2, #0x40                ; 0200B6F0 4020a0e3
	mov      r1, #3                   ; 0200B6F4 0310a0e3
	str      r2, [r4, #0x18]          ; 0200B6F8 182084e5
	bl       Sub_0200A854             ; 0200B6FC 54fcffeb
	str      r0, [r4]                 ; 0200B700 000084e5
	pop      {r4, pc}                 ; 0200B704 1080bde8
	.word    0x0215E31C          ; 0200B708
	.word    0x0211BB28          ; 0200B70C
	.word    0x02146144          ; 0200B710


OverlaySub_0200B714::
; Leaf function (calls nothing)
; arm at 0x0200B714, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [r0, #0x1c]          ; 0200B714 1c1090e5
	lsr      r2, r1, #0x18            ; 0200B718 212ca0e1
	tst      r2, #1                   ; 0200B71C 010012e3
	lslne    r0, r1, #8               ; 0200B720 0104a011
	lsrne    r0, r0, #8               ; 0200B724 2004a011
	ldreq    r0, [r0, #8]             ; 0200B728 08009005
	bx       lr                       ; 0200B72C 1eff2fe1


OverlaySub_0200B730::
; General logic (not yet identified)
; arm at 0x0200B730, 0x3C bytes, class: cache_mpu
; calls: CacheMpu_02006190, DcacheInvalidateRange, MiCpuFill8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0200B730 70402de9
	ldr      r1, [r0, #0xc]           ; 0200B734 0c1090e5
	ldmib    r0, {r4, r5}             ; 0200B738 300090e9
	add      r6, r5, r1               ; 0200B73C 016085e0
	mov      r0, r4                   ; 0200B740 0400a0e1
	mov      r1, r6                   ; 0200B744 0610a0e1
	bl       CacheMpu_02006190        ; 0200B748 90eaffeb
	mov      r0, r4                   ; 0200B74C 0400a0e1
	mov      r1, r6                   ; 0200B750 0610a0e1
	bl       DcacheInvalidateRange    ; 0200B754 70eaffeb
	add      r0, r4, r5               ; 0200B758 050084e0
	sub      r2, r6, r5               ; 0200B75C 052046e0
	mov      r1, #0                   ; 0200B760 0010a0e3
	bl       MiCpuFill8               ; 0200B764 07f2ffeb
	pop      {r4, r5, r6, pc}         ; 0200B768 7080bde8


OverlaySub_0200B76C::
; Leaf function (calls nothing)
; arm at 0x0200B76C, 0x2C bytes
; called from 2 known site(s)
	.arm
	sub      sp, sp, #8               ; 0200B76C 08d04de2
	ldr      r2, [pc, #0x1c]          ; 0200B770 1c209fe5
	ldr      r1, [r1, #0x18]          ; 0200B774 181091e5
	ldr      r2, [r2]                 ; 0200B778 002092e5
	str      r1, [sp, #4]             ; 0200B77C 04108de5
	str      r2, [sp]                 ; 0200B780 00208de5
	str      r2, [r0]                 ; 0200B784 002080e5
	str      r1, [r0, #4]             ; 0200B788 041080e5
	add      sp, sp, #8               ; 0200B78C 08d08de2
	bx       lr                       ; 0200B790 1eff2fe1
	.word    0x0215E31C          ; 0200B794


OverlaySub_0200B798::
; General logic (not yet identified)
; arm at 0x0200B798, 0x160 bytes
; calls: Sub_0200B2EC, MiCpuCopy8, OverlaySub_0200B76C, Sub_0200B3E4, Thunk_0200FC30, OverlaySub_0200D40C, Sub_0200B5B0, Sub_0200B4C0 ...
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0200B798 f8432de9
	sub      sp, sp, #0xa0            ; 0200B79C a0d04de2
	movs     r4, r1                   ; 0200B7A0 0140b0e1
	ldreq    sb, [pc, #0x144]         ; 0200B7A4 44919f05
	mov      r5, r0                   ; 0200B7A8 0050a0e1
	ldrne    sb, [pc, #0x140]         ; 0200B7AC 40919f15
	lsl      r8, r2, #5               ; 0200B7B0 8282a0e1
	ldr      r0, [sb]                 ; 0200B7B4 000099e5
	mov      r7, #0                   ; 0200B7B8 0070a0e3
	cmp      r0, #0                   ; 0200B7BC 000050e3
	beq      .loc_0200B81C            ; 0200B7C0 1500000a
	ldr      r0, [sb, #4]             ; 0200B7C4 040099e5
	cmp      r8, r0                   ; 0200B7C8 000058e1
	bhs      .loc_0200B8E4            ; 0200B7CC 4400002a
	add      r6, sp, #0x58            ; 0200B7D0 58608de2
	mov      r0, r6                   ; 0200B7D4 0600a0e1
	bl       Sub_0200B2EC             ; 0200B7D8 c3feffeb
	ldr      r0, [sb]                 ; 0200B7DC 000099e5
	mov      r1, r5                   ; 0200B7E0 0510a0e1
	add      r0, r0, r8               ; 0200B7E4 080080e0
	mov      r2, #0x20                ; 0200B7E8 2020a0e3
	bl       MiCpuCopy8               ; 0200B7EC 43f2ffeb
	add      r8, sp, #8               ; 0200B7F0 08808de2
	mov      r1, r5                   ; 0200B7F4 0510a0e1
	mov      r0, r8                   ; 0200B7F8 0800a0e1
	str      r4, [r5, #0x20]          ; 0200B7FC 204085e5
	bl       OverlaySub_0200B76C      ; 0200B800 d9ffffeb
	mov      r0, r6                   ; 0200B804 0600a0e1
	ldm      r8, {r1, r2}             ; 0200B808 060098e8
	bl       Sub_0200B3E4             ; 0200B80C f4feffeb
	cmp      r0, #0                   ; 0200B810 000050e3
	beq      .loc_0200B8E4            ; 0200B814 3200000a
	b        .loc_0200B8C0            ; 0200B818 280000ea
.loc_0200B81C:
	cmp      r4, #0                   ; 0200B81C 000054e3
	bne      .loc_0200B830            ; 0200B820 0200001a
	bl       Thunk_0200FC30           ; 0200B824 011100eb
	add      sb, r0, #0x50            ; 0200B828 509080e2
	b        .loc_0200B838            ; 0200B82C 010000ea
.loc_0200B830:
	bl       Thunk_0200FC30           ; 0200B830 fe1000eb
	add      sb, r0, #0x58            ; 0200B834 589080e2
.loc_0200B838:
	ldr      r0, [sb, #4]             ; 0200B838 040099e5
	cmp      r8, r0                   ; 0200B83C 000058e1
	bhs      .loc_0200B8E4            ; 0200B840 2700002a
	add      r6, sp, #0x10            ; 0200B844 10608de2
	mov      r0, r6                   ; 0200B848 0600a0e1
	bl       Sub_0200B2EC             ; 0200B84C a6feffeb
	ldr      r3, [sb]                 ; 0200B850 003099e5
	ldr      r2, [sb, #4]             ; 0200B854 042099e5
	mov      r0, r6                   ; 0200B858 0600a0e1
	add      r1, r3, r8               ; 0200B85C 081083e0
	add      r2, r3, r2               ; 0200B860 022083e0
	bl       OverlaySub_0200D40C      ; 0200B864 e80600eb
	cmp      r0, #0                   ; 0200B868 000050e3
	beq      .loc_0200B8E4            ; 0200B86C 1c00000a
	mov      r0, r6                   ; 0200B870 0600a0e1
	mov      r1, r5                   ; 0200B874 0510a0e1
	mov      r2, #0x20                ; 0200B878 2020a0e3
	bl       Sub_0200B5B0             ; 0200B87C 4bffffeb
	cmp      r0, #0x20                ; 0200B880 200050e3
	mov      r0, r6                   ; 0200B884 0600a0e1
	beq      .loc_0200B894            ; 0200B888 0100000a
	bl       Sub_0200B4C0             ; 0200B88C 0bffffeb
	b        .loc_0200B8E4            ; 0200B890 130000ea
.loc_0200B894:
	bl       Sub_0200B4C0             ; 0200B894 09ffffeb
	add      r8, sp, #0               ; 0200B898 00808de2
	mov      r1, r5                   ; 0200B89C 0510a0e1
	mov      r0, r8                   ; 0200B8A0 0800a0e1
	str      r4, [r5, #0x20]          ; 0200B8A4 204085e5
	bl       OverlaySub_0200B76C      ; 0200B8A8 afffffeb
	mov      r0, r6                   ; 0200B8AC 0600a0e1
	ldm      r8, {r1, r2}             ; 0200B8B0 060098e8
	bl       Sub_0200B3E4             ; 0200B8B4 cafeffeb
	cmp      r0, #0                   ; 0200B8B8 000050e3
	beq      .loc_0200B8E4            ; 0200B8BC 0800000a
.loc_0200B8C0:
	mov      r0, r6                   ; 0200B8C0 0600a0e1
	bl       Thunk_0200D180           ; 0200B8C4 2d0600eb
	str      r0, [r5, #0x24]          ; 0200B8C8 240085e5
	mov      r0, r6                   ; 0200B8CC 0600a0e1
	bl       Sub_0200B4D4             ; 0200B8D0 fffeffeb
	str      r0, [r5, #0x28]          ; 0200B8D4 280085e5
	mov      r0, r6                   ; 0200B8D8 0600a0e1
	bl       Sub_0200B4C0             ; 0200B8DC f7feffeb
	mov      r7, #1                   ; 0200B8E0 0170a0e3
.loc_0200B8E4:
	mov      r0, r7                   ; 0200B8E4 0700a0e1
	add      sp, sp, #0xa0            ; 0200B8E8 a0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0200B8EC f883bde8
	.word    0x0215E320          ; 0200B8F0
	.word    0x0215E328          ; 0200B8F4


OverlaySub_0200B8F8::
; General logic (not yet identified)
; arm at 0x0200B8F8, 0x80 bytes
; calls: Sub_0200B2EC, OverlaySub_0200B76C, Sub_0200B3E4, OverlaySub_0200B714, OverlaySub_0200B730, Sub_0200B5B0, Sub_0200B4C0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0200B8F8 f8402de9
	sub      sp, sp, #0x50            ; 0200B8FC 50d04de2
	add      r5, sp, #8               ; 0200B900 08508de2
	mov      r7, r0                   ; 0200B904 0070a0e1
	mov      r0, r5                   ; 0200B908 0500a0e1
	mov      r6, #0                   ; 0200B90C 0060a0e3
	bl       Sub_0200B2EC             ; 0200B910 75feffeb
	add      r4, sp, #0               ; 0200B914 00408de2
	mov      r1, r7                   ; 0200B918 0710a0e1
	mov      r0, r4                   ; 0200B91C 0400a0e1
	bl       OverlaySub_0200B76C      ; 0200B920 91ffffeb
	mov      r0, r5                   ; 0200B924 0500a0e1
	ldm      r4, {r1, r2}             ; 0200B928 060094e8
	bl       Sub_0200B3E4             ; 0200B92C acfeffeb
	cmp      r0, #0                   ; 0200B930 000050e3
	beq      .loc_0200B96C            ; 0200B934 0c00000a
	mov      r0, r7                   ; 0200B938 0700a0e1
	bl       OverlaySub_0200B714      ; 0200B93C 74ffffeb
	mov      r4, r0                   ; 0200B940 0040a0e1
	mov      r0, r7                   ; 0200B944 0700a0e1
	bl       OverlaySub_0200B730      ; 0200B948 78ffffeb
	ldr      r1, [r7, #4]             ; 0200B94C 041097e5
	mov      r0, r5                   ; 0200B950 0500a0e1
	mov      r2, r4                   ; 0200B954 0420a0e1
	bl       Sub_0200B5B0             ; 0200B958 14ffffeb
	cmp      r4, r0                   ; 0200B95C 000054e1
	add      r0, sp, #8               ; 0200B960 08008de2
	moveq    r6, #1                   ; 0200B964 0160a003
	bl       Sub_0200B4C0             ; 0200B968 d4feffeb
.loc_0200B96C:
	mov      r0, r6                   ; 0200B96C 0600a0e1
	add      sp, sp, #0x50            ; 0200B970 50d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0200B974 f880bde8


OverlaySub_0200B978::
; Contains a loop
; arm at 0x0200B978, 0xC0 bytes
; calls: MiCpuFill8, MiCpuCopy8, OverlaySub_02019E94, OverlaySub_0201A1B0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0200B978 f0412de9
	sub      sp, sp, #0x58            ; 0200B97C 58d04de2
	mov      r4, #0                   ; 0200B980 0040a0e3
	mov      r8, r0                   ; 0200B984 0080a0e1
	mov      r6, r2                   ; 0200B988 0260a0e1
	mov      r7, r1                   ; 0200B98C 0170a0e1
	add      r0, sp, #0x44            ; 0200B990 44008de2
	mov      r1, r4                   ; 0200B994 0410a0e1
	mov      r2, #0x14                ; 0200B998 1420a0e3
	mov      r5, r3                   ; 0200B99C 0350a0e1
	bl       MiCpuFill8               ; 0200B9A0 78f1ffeb
	ldr      r2, [pc, #0x88]          ; 0200B9A4 88209fe5
	add      r1, sp, #4               ; 0200B9A8 04108de2
	ldr      r0, [r2, #0x14]          ; 0200B9AC 140092e5
	ldr      r2, [r2, #0x18]          ; 0200B9B0 182092e5
	bl       MiCpuCopy8               ; 0200B9B4 d1f1ffeb
	cmp      r5, #0                   ; 0200B9B8 000055e3
	beq      .loc_0200B9CC            ; 0200B9BC 0200000a
	mov      r0, #1                   ; 0200B9C0 0100a0e3
	bl       OverlaySub_02019E94      ; 0200B9C4 323900eb
	mov      r4, r0                   ; 0200B9C8 0040a0e1
.loc_0200B9CC:
	ldr      r1, [pc, #0x60]          ; 0200B9CC 60109fe5
	add      r0, sp, #0x44            ; 0200B9D0 44008de2
	ldr      ip, [r1, #0x18]          ; 0200B9D4 18c091e5
	add      r3, sp, #4               ; 0200B9D8 04308de2
	mov      r1, r7                   ; 0200B9DC 0710a0e1
	mov      r2, r6                   ; 0200B9E0 0620a0e1
	str      ip, [sp]                 ; 0200B9E4 00c08de5
	bl       OverlaySub_0201A1B0      ; 0200B9E8 f03900eb
	cmp      r5, #0                   ; 0200B9EC 000055e3
	beq      .loc_0200B9FC            ; 0200B9F0 0100000a
	mov      r0, r4                   ; 0200B9F4 0400a0e1
	bl       OverlaySub_02019E94      ; 0200B9F8 253900eb
.loc_0200B9FC:
	mov      r3, #0                   ; 0200B9FC 0030a0e3
	add      r2, sp, #0x44            ; 0200BA00 44208de2
.loc_0200BA04:
	ldr      r1, [r2, r3]             ; 0200BA04 031092e7
	ldr      r0, [r8, r3]             ; 0200BA08 030098e7
	cmp      r1, r0                   ; 0200BA0C 000051e1
	bne      .loc_0200BA20            ; 0200BA10 0200001a
	add      r3, r3, #4               ; 0200BA14 043083e2
	cmp      r3, #0x14                ; 0200BA18 140053e3
	blo      .loc_0200BA04            ; 0200BA1C f8ffff3a
.loc_0200BA20:
	mov      r0, #1                   ; 0200BA20 0100a0e3
	cmp      r3, #0x14                ; 0200BA24 140053e3
	movne    r0, #0                   ; 0200BA28 0000a013
	add      sp, sp, #0x58            ; 0200BA2C 58d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0200BA30 f081bde8
	.word    0x0215E31C          ; 0200BA34


OverlaySub_0200BA38::
; Uses multiply instructions
; Contains a loop
; arm at 0x0200BA38, 0xF0 bytes
; calls: OverlaySub_0200B714, Sub_020073AC, OverlaySub_0200B978, MiCpuFill8, CacheMpu_020076A4, CacheMpu_02000950, CacheMpu_02006154
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200BA38 38402de9
	mov      r5, r0                   ; 0200BA3C 0050a0e1
	bl       OverlaySub_0200B714      ; 0200BA40 33ffffeb
	mov      r4, r0                   ; 0200BA44 0040a0e1
	bl       Sub_020073AC             ; 0200BA48 57eeffeb
	cmp      r0, #1                   ; 0200BA4C 010050e3
	beq      .loc_0200BAC8            ; 0200BA50 1c00000a
	ldr      r0, [r5, #0x1c]          ; 0200BA54 1c0095e5
	mov      r3, #0                   ; 0200BA58 0030a0e3
	lsr      r0, r0, #0x18            ; 0200BA5C 200ca0e1
	tst      r0, #2                   ; 0200BA60 020010e3
	beq      .loc_0200BAA8            ; 0200BA64 0f00000a
	; ptr 0x0215C0FC
	ldr      r0, [pc, #0xac]          ; 0200BA68 ac009fe5
	; ptr 0x0215C0FC
	ldr      r2, [pc, #0xac]          ; 0200BA6C ac209fe5
	ldr      r1, [pc, #0xac]          ; 0200BA70 ac109fe5
	sub      ip, r0, r2               ; 0200BA74 02c040e0
	smull    r0, lr, r1, ip           ; 0200BA78 910ccee0
	lsr      r0, ip, #0x1f            ; 0200BA7C ac0fa0e1
	ldr      r1, [r5]                 ; 0200BA80 001095e5
	add      lr, r0, lr, asr #3       ; 0200BA84 cee180e0
	cmp      r1, lr                   ; 0200BA88 0e0051e1
	bhs      .loc_0200BAA8            ; 0200BA8C 0500002a
	mov      r0, #0x14                ; 0200BA90 1400a0e3
	mla      r0, r1, r0, r2           ; 0200BA94 912020e0
	ldr      r1, [r5, #4]             ; 0200BA98 041095e5
	mov      r2, r4                   ; 0200BA9C 0420a0e1
	bl       OverlaySub_0200B978      ; 0200BAA0 b4ffffeb
	mov      r3, r0                   ; 0200BAA4 0030a0e1
.loc_0200BAA8:
	cmp      r3, #0                   ; 0200BAA8 000053e3
	bne      .loc_0200BAC8            ; 0200BAAC 0500001a
	ldr      r0, [r5, #4]             ; 0200BAB0 040095e5
	mov      r2, r4                   ; 0200BAB4 0420a0e1
	mov      r1, #0                   ; 0200BAB8 0010a0e3
	bl       MiCpuFill8               ; 0200BABC 31f1ffeb
	bl       CacheMpu_020076A4        ; 0200BAC0 f7eeffeb
	pop      {r3, r4, r5, pc}         ; 0200BAC4 3880bde8
.loc_0200BAC8:
	ldr      r0, [r5, #0x1c]          ; 0200BAC8 1c0095e5
	lsr      r0, r0, #0x18            ; 0200BACC 200ca0e1
	tst      r0, #1                   ; 0200BAD0 010010e3
	beq      .loc_0200BAE4            ; 0200BAD4 0200000a
	ldr      r0, [r5, #4]             ; 0200BAD8 040095e5
	add      r0, r0, r4               ; 0200BADC 040080e0
	bl       CacheMpu_02000950        ; 0200BAE0 9ad3ffeb
.loc_0200BAE4:
	ldmib    r5, {r0, r1}             ; 0200BAE4 030095e9
	bl       CacheMpu_02006154        ; 0200BAE8 99e9ffeb
	ldr      r4, [r5, #0x10]          ; 0200BAEC 104095e5
	ldr      r5, [r5, #0x14]          ; 0200BAF0 145095e5
	cmp      r4, r5                   ; 0200BAF4 050054e1
	pophs    {r3, r4, r5, pc}         ; 0200BAF8 3880bd28
.loc_0200BAFC:
	ldr      r0, [r4]                 ; 0200BAFC 000094e5
	cmp      r0, #0                   ; 0200BB00 000050e3
	beq      .loc_0200BB0C            ; 0200BB04 0000000a
	blx      r0                       ; 0200BB08 30ff2fe1
.loc_0200BB0C:
	add      r4, r4, #4               ; 0200BB0C 044084e2
	cmp      r4, r5                   ; 0200BB10 050054e1
	blo      .loc_0200BAFC            ; 0200BB14 f8ffff3a
	pop      {r3, r4, r5, pc}         ; 0200BB18 3880bde8
	.word    0x0215C0FC          ; 0200BB1C
	.word    0x0215C0FC          ; 0200BB20
	.word    0x66666667          ; 0200BB24


OverlaySub_0200BB28::
; Contains a loop
; arm at 0x0200BB28, 0xE8 bytes
; calls: OsDisableIrq, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0200BB28 f84f2de9
	mov      fp, r0                   ; 0200BB2C 00b0a0e1
.loc_0200BB30:
	ldr      r1, [fp, #8]             ; 0200BB30 08109be5
	ldr      r0, [fp, #0xc]           ; 0200BB34 0c009be5
	mov      r4, #0                   ; 0200BB38 0040a0e3
	ldr      r6, [fp, #4]             ; 0200BB3C 04609be5
	add      r0, r1, r0               ; 0200BB40 000081e0
	mov      r5, r4                   ; 0200BB44 0450a0e1
	add      r7, r6, r0               ; 0200BB48 007086e0
	bl       OsDisableIrq             ; 0200BB4C e8edffeb
	ldr      r1, [pc, #0xbc]          ; 0200BB50 bc109fe5
	mov      ip, r4                   ; 0200BB54 04c0a0e1
	ldr      lr, [r1]                 ; 0200BB58 00e091e5
	mov      r8, lr                   ; 0200BB5C 0e80a0e1
	cmp      lr, #0                   ; 0200BB60 00005ee3
	beq      .loc_0200BBDC            ; 0200BB64 1c00000a
	mov      r2, r4                   ; 0200BB68 0420a0e1
.loc_0200BB6C:
	ldr      sl, [r8, #8]             ; 0200BB6C 08a098e5
	ldr      sb, [r8]                 ; 0200BB70 009098e5
	cmp      sl, #0                   ; 0200BB74 00005ae3
	ldr      r3, [r8, #4]             ; 0200BB78 043098e5
	bne      .loc_0200BB90            ; 0200BB7C 0300001a
	cmp      r3, r6                   ; 0200BB80 060053e1
	blo      .loc_0200BB90            ; 0200BB84 0100003a
	cmp      r3, r7                   ; 0200BB88 070053e1
	blo      .loc_0200BBA0            ; 0200BB8C 0300003a
.loc_0200BB90:
	cmp      sl, r6                   ; 0200BB90 06005ae1
	blo      .loc_0200BBCC            ; 0200BB94 0c00003a
	cmp      sl, r7                   ; 0200BB98 07005ae1
	bhs      .loc_0200BBCC            ; 0200BB9C 0a00002a
.loc_0200BBA0:
	cmp      r5, #0                   ; 0200BBA0 000055e3
	strne    r8, [r5]                 ; 0200BBA4 00808515
	moveq    r4, r8                   ; 0200BBA8 0840a001
	cmp      lr, r8                   ; 0200BBAC 08005ee1
	streq    sb, [r1]                 ; 0200BBB0 00908105
	moveq    lr, sb                   ; 0200BBB4 09e0a001
	str      r2, [r8]                 ; 0200BBB8 002088e5
	cmp      ip, #0                   ; 0200BBBC 00005ce3
	mov      r5, r8                   ; 0200BBC0 0850a0e1
	strne    sb, [ip]                 ; 0200BBC4 00908c15
	b        .loc_0200BBD0            ; 0200BBC8 000000ea
.loc_0200BBCC:
	mov      ip, r8                   ; 0200BBCC 08c0a0e1
.loc_0200BBD0:
	mov      r8, sb                   ; 0200BBD0 0980a0e1
	cmp      sb, #0                   ; 0200BBD4 000059e3
	bne      .loc_0200BB6C            ; 0200BBD8 e3ffff1a
.loc_0200BBDC:
	bl       OsRestoreIrq             ; 0200BBDC c9edffeb
	cmp      r4, #0                   ; 0200BBE0 000054e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0200BBE4 f88fbd08
.loc_0200BBE8:
	ldr      r1, [r4, #4]             ; 0200BBE8 041094e5
	ldr      r5, [r4]                 ; 0200BBEC 005094e5
	cmp      r1, #0                   ; 0200BBF0 000051e3
	beq      .loc_0200BC00            ; 0200BBF4 0100000a
	ldr      r0, [r4, #8]             ; 0200BBF8 080094e5
	blx      r1                       ; 0200BBFC 31ff2fe1
.loc_0200BC00:
	mov      r4, r5                   ; 0200BC00 0540a0e1
	cmp      r5, #0                   ; 0200BC04 000055e3
	bne      .loc_0200BBE8            ; 0200BC08 f6ffff1a
	b        .loc_0200BB30            ; 0200BC0C c7ffffea


Sub_0200BC10::
; General logic (not yet identified)
; arm at 0x0200BC10, 0x8 bytes
; called from 0 known site(s)
	.arm
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0200BC10 f88fbde8
	.word    0x0216003C          ; 0200BC14


OverlaySub_0200BC18::
; General logic (not yet identified)
; arm at 0x0200BC18, 0x10 bytes
; calls: OverlaySub_0200BB28
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0200BC18 08402de9
	bl       OverlaySub_0200BB28      ; 0200BC1C c1ffffeb
	mov      r0, #1                   ; 0200BC20 0100a0e3
	pop      {r3, pc}                 ; 0200BC24 0880bde8


OverlaySub_0200BC28::
; General logic (not yet identified)
; arm at 0x0200BC28, 0x54 bytes
; calls: OverlaySub_0200B798, OverlaySub_0200B8F8, OverlaySub_0200BA38
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0200BC28 30402de9
	sub      sp, sp, #0x2c            ; 0200BC2C 2cd04de2
	add      r4, sp, #0               ; 0200BC30 00408de2
	mov      r3, r0                   ; 0200BC34 0030a0e1
	mov      r2, r1                   ; 0200BC38 0120a0e1
	mov      r0, r4                   ; 0200BC3C 0400a0e1
	mov      r1, r3                   ; 0200BC40 0310a0e1
	mov      r5, #0                   ; 0200BC44 0050a0e3
	bl       OverlaySub_0200B798      ; 0200BC48 d2feffeb
	cmp      r0, #0                   ; 0200BC4C 000050e3
	beq      .loc_0200BC70            ; 0200BC50 0600000a
	mov      r0, r4                   ; 0200BC54 0400a0e1
	bl       OverlaySub_0200B8F8      ; 0200BC58 26ffffeb
	cmp      r0, #0                   ; 0200BC5C 000050e3
	beq      .loc_0200BC70            ; 0200BC60 0200000a
	mov      r0, r4                   ; 0200BC64 0400a0e1
	bl       OverlaySub_0200BA38      ; 0200BC68 72ffffeb
	mov      r5, #1                   ; 0200BC6C 0150a0e3
.loc_0200BC70:
	mov      r0, r5                   ; 0200BC70 0500a0e1
	add      sp, sp, #0x2c            ; 0200BC74 2cd08de2
	pop      {r4, r5, pc}             ; 0200BC78 3080bde8


OverlaySub_0200BC7C::
; General logic (not yet identified)
; arm at 0x0200BC7C, 0x4C bytes
; calls: OverlaySub_0200B798, OverlaySub_0200BC18
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0200BC7C 18402de9
	sub      sp, sp, #0x2c            ; 0200BC80 2cd04de2
	add      r4, sp, #0               ; 0200BC84 00408de2
	mov      r3, r0                   ; 0200BC88 0030a0e1
	mov      r2, r1                   ; 0200BC8C 0120a0e1
	mov      r0, r4                   ; 0200BC90 0400a0e1
	mov      r1, r3                   ; 0200BC94 0310a0e1
	bl       OverlaySub_0200B798      ; 0200BC98 befeffeb
	cmp      r0, #0                   ; 0200BC9C 000050e3
	beq      .loc_0200BCBC            ; 0200BCA0 0500000a
	mov      r0, r4                   ; 0200BCA4 0400a0e1
	bl       OverlaySub_0200BC18      ; 0200BCA8 daffffeb
	cmp      r0, #0                   ; 0200BCAC 000050e3
	addne    sp, sp, #0x2c            ; 0200BCB0 2cd08d12
	movne    r0, #1                   ; 0200BCB4 0100a013
	popne    {r3, r4, pc}             ; 0200BCB8 1880bd18
.loc_0200BCBC:
	mov      r0, #0                   ; 0200BCBC 0000a0e3
	add      sp, sp, #0x2c            ; 0200BCC0 2cd08de2
	pop      {r3, r4, pc}             ; 0200BCC4 1880bde8


Sub_0200BCC8::
; General logic (not yet identified)
; arm at 0x0200BCC8, 0x60 bytes
; calls: MiCpuCopy8, Power_0200A09C
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0200BCC8 70402de9
	mov      r4, r0                   ; 0200BCCC 0040a0e1
	ldr      r5, [r4]                 ; 0200BCD0 005094e5
	mov      r6, r2                   ; 0200BCD4 0260a0e1
	ldr      r3, [r5, #0x20]          ; 0200BCD8 203095e5
	ldr      r0, [r3, #0x1c]          ; 0200BCDC 1c0093e5
	cmp      r0, #0                   ; 0200BCE0 000050e3
	beq      .loc_0200BCF8            ; 0200BCE4 0300000a
	ldr      r0, [r4, #4]             ; 0200BCE8 040094e5
	bl       MiCpuCopy8               ; 0200BCEC 03f1ffeb
	mov      r0, #0                   ; 0200BCF0 0000a0e3
	b        .loc_0200BD18            ; 0200BCF4 070000ea
.loc_0200BCF8:
	ldr      r2, [r4, #4]             ; 0200BCF8 042094e5
	ldr      ip, [r3, #0x20]          ; 0200BCFC 20c093e5
	mov      r0, r5                   ; 0200BD00 0500a0e1
	mov      r3, r6                   ; 0200BD04 0630a0e1
	blx      ip                       ; 0200BD08 3cff2fe1
	mov      r1, r0                   ; 0200BD0C 0010a0e1
	ldr      r0, [r5, #8]             ; 0200BD10 080095e5
	bl       Power_0200A09C           ; 0200BD14 e0f8ffeb
.loc_0200BD18:
	ldr      r1, [r4, #4]             ; 0200BD18 041094e5
	add      r1, r1, r6               ; 0200BD1C 061081e0
	str      r1, [r4, #4]             ; 0200BD20 041084e5
	pop      {r4, r5, r6, pc}         ; 0200BD24 7080bde8


Sub_0200BD28::
; General logic (not yet identified)
; arm at 0x0200BD28, 0x2C bytes
; calls: Sub_0200C5C0
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0200BD28 08402de9
	ldr      ip, [r0, #8]             ; 0200BD2C 08c090e5
	mov      r3, #0                   ; 0200BD30 0030a0e3
	strh     r1, [r0, #0x34]          ; 0200BD34 b413c0e1
	mov      r1, #2                   ; 0200BD38 0210a0e3
	mov      r2, #1                   ; 0200BD3C 0120a0e3
	str      ip, [r0, #0x30]          ; 0200BD40 30c080e5
	strh     r3, [r0, #0x36]          ; 0200BD44 b633c0e1
	str      r3, [r0, #0x38]          ; 0200BD48 383080e5
	bl       Sub_0200C5C0             ; 0200BD4C 1b0200eb
	pop      {r3, pc}                 ; 0200BD50 0880bde8


Sub_0200BD54::
; General logic (not yet identified)
; arm at 0x0200BD54, 0x9C bytes
; calls: Sub_0200BCC8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0200BD54 70402de9
	sub      sp, sp, #0x10            ; 0200BD58 10d04de2
	mov      r6, r0                   ; 0200BD5C 0060a0e1
	ldr      r1, [r6, #8]             ; 0200BD60 081096e5
	add      r5, r6, #0x30            ; 0200BD64 305086e2
	ldr      r4, [r1, #0x20]          ; 0200BD68 204091e5
	add      r0, sp, #0               ; 0200BD6C 00008de2
	str      r1, [sp]                 ; 0200BD70 00108de5
	ldrh     r2, [r5, #4]             ; 0200BD74 b420d5e1
	ldr      r3, [r4, #0xc]           ; 0200BD78 0c3094e5
	add      r1, sp, #8               ; 0200BD7C 08108de2
	add      r3, r3, r2, lsl #3       ; 0200BD80 823183e0
	mov      r2, #8                   ; 0200BD84 0820a0e3
	str      r3, [sp, #4]             ; 0200BD88 04308de5
	bl       Sub_0200BCC8             ; 0200BD8C cdffffeb
	movs     r3, r0                   ; 0200BD90 0030b0e1
	bne      .loc_0200BDE0            ; 0200BD94 1100001a
	add      ip, r6, #0x20            ; 0200BD98 20c086e2
	ldm      r5, {r0, r1, r2}         ; 0200BD9C 070095e8
	stm      ip, {r0, r1, r2}         ; 0200BDA0 07008ce8
	ldrh     r0, [r5, #6]             ; 0200BDA4 b600d5e1
	cmp      r0, #0                   ; 0200BDA8 000050e3
	ldreq    r0, [r5, #8]             ; 0200BDAC 08009505
	cmpeq    r0, #0                   ; 0200BDB0 00005003
	bne      .loc_0200BDD0            ; 0200BDB4 0500001a
	ldrh     r0, [sp, #0xc]           ; 0200BDB8 bc00dde1
	strh     r0, [r6, #0x26]          ; 0200BDBC b602c6e1
	ldr      r1, [r4, #0xc]           ; 0200BDC0 0c1094e5
	ldr      r0, [sp, #8]             ; 0200BDC4 08009de5
	add      r0, r1, r0               ; 0200BDC8 000081e0
	str      r0, [r6, #0x28]          ; 0200BDCC 280086e5
.loc_0200BDD0:
	ldrh     r1, [sp, #0xe]           ; 0200BDD0 be10dde1
	ldr      r0, [pc, #0x10]          ; 0200BDD4 10009fe5
	and      r0, r1, r0               ; 0200BDD8 000001e0
	str      r0, [r6, #0x2c]          ; 0200BDDC 2c0086e5
.loc_0200BDE0:
	mov      r0, r3                   ; 0200BDE0 0300a0e1
	add      sp, sp, #0x10            ; 0200BDE4 10d08de2
	pop      {r4, r5, r6, pc}         ; 0200BDE8 7080bde8
	.word    0x00000FFF          ; 0200BDEC


Sub_0200BDF0::
; General logic (not yet identified)
; arm at 0x0200BDF0, 0x12C bytes
; calls: Sub_0200BCC8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0200BDF0 f0402de9
	sub      sp, sp, #0xc             ; 0200BDF4 0cd04de2
	mov      r6, r0                   ; 0200BDF8 0060a0e1
	ldr      r5, [r6, #0x30]          ; 0200BDFC 305096e5
	ldr      r0, [r6, #8]             ; 0200BE00 080096e5
	mov      r7, #1                   ; 0200BE04 0170a0e3
	str      r0, [sp, #4]             ; 0200BE08 04008de5
	add      r4, sp, #4               ; 0200BE0C 04408de2
	ldr      r3, [r6, #0x28]          ; 0200BE10 283096e5
	add      r1, sp, #0               ; 0200BE14 00108de2
	mov      r0, r4                   ; 0200BE18 0400a0e1
	mov      r2, r7                   ; 0200BE1C 0720a0e1
	str      r3, [sp, #8]             ; 0200BE20 08308de5
	bl       Sub_0200BCC8             ; 0200BE24 a7ffffeb
	cmp      r0, #0                   ; 0200BE28 000050e3
	addne    sp, sp, #0xc             ; 0200BE2C 0cd08d12
	popne    {r4, r5, r6, r7, pc}     ; 0200BE30 f080bd18
	ldrb     r1, [sp]                 ; 0200BE34 0010dde5
	ands     r2, r1, #0x7f            ; 0200BE38 7f2011e2
	asr      r1, r1, #7               ; 0200BE3C c113a0e1
	str      r2, [r5, #0x10]          ; 0200BE40 102085e5
	and      r1, r1, #1               ; 0200BE44 011001e2
	addeq    sp, sp, #0xc             ; 0200BE48 0cd08d02
	str      r1, [r5, #0xc]           ; 0200BE4C 0c1085e5
	moveq    r0, r7                   ; 0200BE50 0700a001
	popeq    {r4, r5, r6, r7, pc}     ; 0200BE54 f080bd08
	ldr      r1, [r6, #0x34]          ; 0200BE58 341096e5
	cmp      r1, #0                   ; 0200BE5C 000051e3
	bne      .loc_0200BE90            ; 0200BE60 0a00001a
	mov      r0, r4                   ; 0200BE64 0400a0e1
	add      r1, r5, #0x14            ; 0200BE68 141085e2
	bl       Sub_0200BCC8             ; 0200BE6C 95ffffeb
	cmp      r0, #0                   ; 0200BE70 000050e3
	addne    sp, sp, #0xc             ; 0200BE74 0cd08d12
	popne    {r4, r5, r6, r7, pc}     ; 0200BE78 f080bd18
	ldr      r1, [r5, #0x10]          ; 0200BE7C 101095e5
	mov      r2, #0                   ; 0200BE80 0020a0e3
	add      r1, r5, r1               ; 0200BE84 011085e0
	strb     r2, [r1, #0x14]          ; 0200BE88 1420c1e5
	b        .loc_0200BE9C            ; 0200BE8C 020000ea
.loc_0200BE90:
	ldr      r1, [sp, #8]             ; 0200BE90 08109de5
	add      r1, r1, r2               ; 0200BE94 021081e0
	str      r1, [sp, #8]             ; 0200BE98 08108de5
.loc_0200BE9C:
	ldr      r1, [r5, #0xc]           ; 0200BE9C 0c1095e5
	cmp      r1, #0                   ; 0200BEA0 000051e3
	bne      .loc_0200BEC8            ; 0200BEA4 0700001a
	ldr      r1, [r6, #8]             ; 0200BEA8 081096e5
	str      r1, [r5]                 ; 0200BEAC 001085e5
	ldrh     r1, [r6, #0x26]          ; 0200BEB0 b612d6e1
	str      r1, [r5, #4]             ; 0200BEB4 041085e5
	ldrh     r1, [r6, #0x26]          ; 0200BEB8 b612d6e1
	add      r1, r1, #1               ; 0200BEBC 011081e2
	strh     r1, [r6, #0x26]          ; 0200BEC0 b612c6e1
	b        .loc_0200BF04            ; 0200BEC4 0e0000ea
.loc_0200BEC8:
	add      r0, sp, #4               ; 0200BEC8 04008de2
	add      r1, sp, #2               ; 0200BECC 02108de2
	mov      r2, #2                   ; 0200BED0 0220a0e3
	bl       Sub_0200BCC8             ; 0200BED4 7bffffeb
	cmp      r0, #0                   ; 0200BED8 000050e3
	bne      .loc_0200BF04            ; 0200BEDC 0800001a
	ldr      r2, [r6, #8]             ; 0200BEE0 082096e5
	ldr      r1, [pc, #0x2c]          ; 0200BEE4 2c109fe5
	str      r2, [r5]                 ; 0200BEE8 002085e5
	ldrh     r3, [sp, #2]             ; 0200BEEC b230dde1
	mov      r2, #0                   ; 0200BEF0 0020a0e3
	and      r1, r3, r1               ; 0200BEF4 011003e0
	strh     r1, [r5, #4]             ; 0200BEF8 b410c5e1
	strh     r2, [r5, #6]             ; 0200BEFC b620c5e1
	str      r2, [r5, #8]             ; 0200BF00 082085e5
.loc_0200BF04:
	cmp      r0, #0                   ; 0200BF04 000050e3
	ldreq    r1, [sp, #8]             ; 0200BF08 08109d05
	streq    r1, [r6, #0x28]          ; 0200BF0C 28108605
	add      sp, sp, #0xc             ; 0200BF10 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0200BF14 f080bde8
	.word    0x00000FFF          ; 0200BF18


Sub_0200BF1C::
; Contains a loop
; arm at 0x0200BF1C, 0x214 bytes
; calls: Sub_0200C5C0, Memcpy_0200B220, Sub_0200BD28
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0200BF1C f84f2de9
	sub      sp, sp, #0x98            ; 0200BF20 98d04de2
	mov      sl, r0                   ; 0200BF24 00a0a0e1
	ldr      r3, [sl, #0x40]          ; 0200BF28 40309ae5
	mov      r2, #1                   ; 0200BF2C 0120a0e3
	ldr      r7, [sl, #0x3c]          ; 0200BF30 3c709ae5
	mov      r1, #2                   ; 0200BF34 0210a0e3
	str      r3, [sp]                 ; 0200BF38 00308de5
	mov      r4, r2                   ; 0200BF3C 0240a0e1
	mov      r6, #0                   ; 0200BF40 0060a0e3
	bl       Sub_0200C5C0             ; 0200BF44 9d0100eb
	ldrsb    r0, [r7]                 ; 0200BF48 d000d7e1
	cmp      r0, #0                   ; 0200BF4C 000050e3
	beq      .loc_0200C108            ; 0200BF50 6c00000a
.loc_0200BF54:
	mov      r0, r7                   ; 0200BF54 0700a0e1
	mov      r1, r6                   ; 0200BF58 0610a0e1
	bl       Memcpy_0200B220          ; 0200BF5C affcffeb
	mov      sb, r0                   ; 0200BF60 0090a0e1
	ldrsb    r0, [r7, sb]             ; 0200BF64 d90097e1
	mov      r8, #1                   ; 0200BF68 0180a0e3
	cmp      r0, #0                   ; 0200BF6C 000050e3
	ldreq    r0, [sp]                 ; 0200BF70 00009d05
	cmpeq    r0, #0                   ; 0200BF74 00005003
	moveq    r8, r6                   ; 0200BF78 0680a001
	cmp      sb, #0                   ; 0200BF7C 000059e3
	addeq    sp, sp, #0x98            ; 0200BF80 98d08d02
	moveq    r0, #6                   ; 0200BF84 0600a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0200BF88 f88fbd08
	ldrsb    r0, [r7]                 ; 0200BF8C d000d7e1
	cmp      r0, #0x2e                ; 0200BF90 2e0050e3
	bne      .loc_0200BFD4            ; 0200BF94 0e00001a
	cmp      sb, #1                   ; 0200BF98 010059e3
	addeq    r7, r7, #1               ; 0200BF9C 01708702
	beq      .loc_0200C0EC            ; 0200BFA0 5100000a
	cmp      sb, #2                   ; 0200BFA4 020059e3
	ldrsbeq  r0, [r7, #1]             ; 0200BFA8 d100d701
	cmpeq    r0, #0x2e                ; 0200BFAC 2e005003
	bne      .loc_0200BFDC            ; 0200BFB0 0900001a
	ldrh     r0, [sl, #0x24]          ; 0200BFB4 b402dae1
	cmp      r0, #0                   ; 0200BFB8 000050e3
	beq      .loc_0200BFCC            ; 0200BFBC 0200000a
	ldr      r1, [sl, #0x2c]          ; 0200BFC0 2c109ae5
	mov      r0, sl                   ; 0200BFC4 0a00a0e1
	bl       Sub_0200BD28             ; 0200BFC8 56ffffeb
.loc_0200BFCC:
	add      r7, r7, #2               ; 0200BFCC 027087e2
	b        .loc_0200C0EC            ; 0200BFD0 450000ea
.loc_0200BFD4:
	cmp      r0, #0x2a                ; 0200BFD4 2a0050e3
	beq      .loc_0200C108            ; 0200BFD8 4a00000a
.loc_0200BFDC:
	cmp      sb, #0x7f                ; 0200BFDC 7f0059e3
	addgt    sp, sp, #0x98            ; 0200BFE0 98d08dc2
	movgt    r0, #0xb                 ; 0200BFE4 0b00a0c3
	popgt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0200BFE8 f88fbdc8
	add      r5, sp, #4               ; 0200BFEC 04508de2
	str      r5, [sl, #0x30]          ; 0200BFF0 30508ae5
	str      r6, [sl, #0x34]          ; 0200BFF4 34608ae5
	mov      fp, #3                   ; 0200BFF8 03b0a0e3
.loc_0200BFFC:
	mov      r0, sl                   ; 0200BFFC 0a00a0e1
	mov      r1, fp                   ; 0200C000 0b10a0e1
	mov      r2, r4                   ; 0200C004 0420a0e1
	bl       Sub_0200C5C0             ; 0200C008 6c0100eb
	cmp      r0, #0                   ; 0200C00C 000050e3
	addne    sp, sp, #0x98            ; 0200C010 98d08d12
	movne    r0, #0xb                 ; 0200C014 0b00a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0200C018 f88fbd18
	ldr      r0, [sp, #0x10]          ; 0200C01C 10009de5
	cmp      r8, r0                   ; 0200C020 000058e1
	ldreq    r0, [sp, #0x14]          ; 0200C024 14009d05
	cmpeq    sb, r0                   ; 0200C028 00005901
	bne      .loc_0200BFFC            ; 0200C02C f2ffff1a
	mov      r1, r6                   ; 0200C030 0610a0e1
	mov      r0, r6                   ; 0200C034 0600a0e1
	cmp      sb, #0                   ; 0200C038 000059e3
	bls      .loc_0200C080            ; 0200C03C 0f00009a
.loc_0200C040:
	add      r1, r5, r0               ; 0200C040 001085e0
	ldrsb    r2, [r7, r0]             ; 0200C044 d02097e1
	ldrsb    r1, [r1, #0x14]          ; 0200C048 d411d1e1
	sub      r2, r2, #0x41            ; 0200C04C 412042e2
	sub      r1, r1, #0x41            ; 0200C050 411041e2
	and      r2, r2, #0xff            ; 0200C054 ff2002e2
	cmp      r2, #0x19                ; 0200C058 190052e3
	and      r1, r1, #0xff            ; 0200C05C ff1001e2
	addls    r2, r2, #0x20            ; 0200C060 20208292
	cmp      r1, #0x19                ; 0200C064 190051e3
	addls    r1, r1, #0x20            ; 0200C068 20108192
	subs     r1, r2, r1               ; 0200C06C 011052e0
	bne      .loc_0200C080            ; 0200C070 0200001a
	add      r0, r0, #1               ; 0200C074 010080e2
	cmp      r0, sb                   ; 0200C078 090050e1
	blo      .loc_0200C040            ; 0200C07C efffff3a
.loc_0200C080:
	cmp      r1, #0                   ; 0200C080 000051e3
	bne      .loc_0200BFFC            ; 0200C084 dcffff1a
	cmp      r8, #0                   ; 0200C088 000058e3
	beq      .loc_0200C0B8            ; 0200C08C 0900000a
	add      r0, sp, #4               ; 0200C090 04008de2
	add      r3, sl, #0x30            ; 0200C094 30308ae2
	ldm      r0, {r0, r1, r2}         ; 0200C098 070090e8
	stm      r3, {r0, r1, r2}         ; 0200C09C 070083e8
	mov      r0, sl                   ; 0200C0A0 0a00a0e1
	mov      r1, #2                   ; 0200C0A4 0210a0e3
	mov      r2, #1                   ; 0200C0A8 0120a0e3
	add      r7, r7, sb               ; 0200C0AC 097087e0
	bl       Sub_0200C5C0             ; 0200C0B0 420100eb
	b        .loc_0200C0EC            ; 0200C0B4 0c0000ea
.loc_0200C0B8:
	ldr      r0, [sp]                 ; 0200C0B8 00009de5
	cmp      r0, #0                   ; 0200C0BC 000050e3
	addne    sp, sp, #0x98            ; 0200C0C0 98d08d12
	movne    r0, #0xb                 ; 0200C0C4 0b00a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0200C0C8 f88fbd18
	ldr      r3, [sl, #0x44]          ; 0200C0CC 44309ae5
	ldr      r2, [sp, #4]             ; 0200C0D0 04209de5
	ldr      r1, [sp, #8]             ; 0200C0D4 08109de5
	add      sp, sp, #0x98            ; 0200C0D8 98d08de2
	str      r2, [r3]                 ; 0200C0DC 002083e5
	mov      r0, #0                   ; 0200C0E0 0000a0e3
	str      r1, [r3, #4]             ; 0200C0E4 041083e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0200C0E8 f88fbde8
.loc_0200C0EC:
	ldrsb    r0, [r7]                 ; 0200C0EC d000d7e1
	cmp      r0, #0                   ; 0200C0F0 000050e3
	movne    r0, #1                   ; 0200C0F4 0100a013
	moveq    r0, #0                   ; 0200C0F8 0000a003
	ldrsb    r0, [r7, r0]!            ; 0200C0FC d000b7e1
	cmp      r0, #0                   ; 0200C100 000050e3
	bne      .loc_0200BF54            ; 0200C104 92ffff1a
.loc_0200C108:
	ldr      r0, [sp]                 ; 0200C108 00009de5
	cmp      r0, #0                   ; 0200C10C 000050e3
	moveq    r0, #0xb                 ; 0200C110 0b00a003
	addne    r0, sl, #0x20            ; 0200C114 20008a12
	ldrne    r3, [sl, #0x44]          ; 0200C118 44309a15
	ldmne    r0, {r0, r1, r2}         ; 0200C11C 07009018
	stmne    r3, {r0, r1, r2}         ; 0200C120 07008318
	movne    r0, #0                   ; 0200C124 0000a013
	add      sp, sp, #0x98            ; 0200C128 98d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0200C12C f88fbde8


Sub_0200C130::
; Contains a loop
; arm at 0x0200C130, 0x37C bytes
; calls: Sub_0200B2EC, Sub_0200BD28, Sub_0200C5C0, Sub_0200AECC, Memcpy_0201AD98, MiCpuCopy8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0200C130 f84f2de9
	sub      sp, sp, #0xe0            ; 0200C134 e0d04de2
	mov      fp, r0                   ; 0200C138 00b0a0e1
	ldr      r0, [fp, #8]             ; 0200C13C 08009be5
	add      r8, sp, #4               ; 0200C140 04808de2
	str      r0, [sp]                 ; 0200C144 00008de5
	add      r0, sp, #4               ; 0200C148 04008de2
	mov      r6, #3                   ; 0200C14C 0360a0e3
	mov      r7, #1                   ; 0200C150 0170a0e3
	bl       Sub_0200B2EC             ; 0200C154 64fcffeb
	ldr      r0, [sp]                 ; 0200C158 00009de5
	str      r0, [sp, #0xc]           ; 0200C15C 0c008de5
	ldr      r0, [fp, #0xc]           ; 0200C160 0c009be5
	tst      r0, #0x20                ; 0200C164 200010e3
	movne    r0, r7                   ; 0200C168 0700a011
	moveq    r0, #0                   ; 0200C16C 0000a003
	cmp      r0, #0                   ; 0200C170 000050e3
	ldrhne   r5, [fp, #0x24]          ; 0200C174 b452db11
	movne    r4, #0x10000             ; 0200C178 0148a013
	bne      .loc_0200C20C            ; 0200C17C 2200001a
	mov      sb, #0                   ; 0200C180 0090a0e3
	ldr      r4, [fp, #0x20]          ; 0200C184 20409be5
	mov      sl, sb                   ; 0200C188 09a0a0e1
	mov      r5, #0x10000             ; 0200C18C 0158a0e3
.loc_0200C190:
	mov      r0, r8                   ; 0200C190 0800a0e1
	mov      r1, sb                   ; 0200C194 0910a0e1
	bl       Sub_0200BD28             ; 0200C198 e2feffeb
	add      r2, sp, #0x4c            ; 0200C19C 4c208de2
	str      r2, [sp, #0x34]          ; 0200C1A0 34208de5
	cmp      sb, #0                   ; 0200C1A4 000059e3
	mov      r0, r8                   ; 0200C1A8 0800a0e1
	mov      r1, r6                   ; 0200C1AC 0610a0e1
	mov      r2, r7                   ; 0200C1B0 0720a0e1
	ldreq    sl, [sp, #0x30]          ; 0200C1B4 30a09d05
	str      r7, [sp, #0x38]          ; 0200C1B8 38708de5
	bl       Sub_0200C5C0             ; 0200C1BC ff0000eb
	cmp      r0, #0                   ; 0200C1C0 000050e3
	bne      .loc_0200C1F8            ; 0200C1C4 0b00001a
.loc_0200C1C8:
	ldr      r0, [sp, #0x58]          ; 0200C1C8 58009de5
	cmp      r0, #0                   ; 0200C1CC 000050e3
	ldreq    r0, [sp, #0x50]          ; 0200C1D0 50009d05
	cmpeq    r0, r4                   ; 0200C1D4 04005001
	ldrheq   r5, [sp, #0x28]          ; 0200C1D8 b852dd01
	beq      .loc_0200C1F8            ; 0200C1DC 0500000a
	mov      r0, r8                   ; 0200C1E0 0800a0e1
	mov      r1, r6                   ; 0200C1E4 0610a0e1
	mov      r2, r7                   ; 0200C1E8 0720a0e1
	bl       Sub_0200C5C0             ; 0200C1EC f30000eb
	cmp      r0, #0                   ; 0200C1F0 000050e3
	beq      .loc_0200C1C8            ; 0200C1F4 f3ffff0a
.loc_0200C1F8:
	cmp      r5, #0x10000             ; 0200C1F8 010855e3
	bne      .loc_0200C20C            ; 0200C1FC 0200001a
	add      sb, sb, #1               ; 0200C200 019089e2
	cmp      sb, sl                   ; 0200C204 0a0059e1
	blo      .loc_0200C190            ; 0200C208 e0ffff3a
.loc_0200C20C:
	cmp      r5, #0x10000             ; 0200C20C 010855e3
	mov      r0, #0                   ; 0200C210 0000a0e3
	strheq   r0, [fp, #0x38]          ; 0200C214 b803cb01
	mov      r6, #3                   ; 0200C218 0360a0e3
	mov      r7, #1                   ; 0200C21C 0170a0e3
	addeq    sp, sp, #0xe0            ; 0200C220 e0d08d02
	moveq    r0, #0xb                 ; 0200C224 0b00a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0200C228 f88fbd08
	ldr      r0, [sp]                 ; 0200C22C 00009de5
	mov      sb, r5                   ; 0200C230 0590a0e1
	bl       Sub_0200AECC             ; 0200C234 24fbffeb
	bl       Memcpy_0201AD98          ; 0200C238 d63a00eb
	add      sl, r0, #2               ; 0200C23C 02a080e2
	add      r0, sp, #4               ; 0200C240 04008de2
	mov      r1, r5                   ; 0200C244 0510a0e1
	bl       Sub_0200BD28             ; 0200C248 b6feffeb
	cmp      r4, #0x10000             ; 0200C24C 010854e3
	ldrne    r0, [sp, #0x5c]          ; 0200C250 5c009d15
	add      r8, sp, #4               ; 0200C254 04808de2
	addne    sl, sl, r0               ; 0200C258 00a08a10
	cmp      r5, #0                   ; 0200C25C 000055e3
	beq      .loc_0200C2DC            ; 0200C260 1d00000a
.loc_0200C264:
	ldr      r1, [sp, #0x30]          ; 0200C264 30109de5
	mov      r0, r8                   ; 0200C268 0800a0e1
	bl       Sub_0200BD28             ; 0200C26C adfeffeb
	add      r0, sp, #0x4c            ; 0200C270 4c008de2
	str      r0, [sp, #0x34]          ; 0200C274 34008de5
	mov      r0, r8                   ; 0200C278 0800a0e1
	mov      r1, r6                   ; 0200C27C 0610a0e1
	mov      r2, r7                   ; 0200C280 0720a0e1
	str      r7, [sp, #0x38]          ; 0200C284 38708de5
	bl       Sub_0200C5C0             ; 0200C288 cc0000eb
	cmp      r0, #0                   ; 0200C28C 000050e3
	bne      .loc_0200C2D0            ; 0200C290 0e00001a
.loc_0200C294:
	ldr      r0, [sp, #0x58]          ; 0200C294 58009de5
	cmp      r0, #0                   ; 0200C298 000050e3
	beq      .loc_0200C2B8            ; 0200C29C 0500000a
	ldrh     r0, [sp, #0x50]          ; 0200C2A0 b005dde1
	cmp      r0, sb                   ; 0200C2A4 090050e1
	ldreq    r0, [sp, #0x5c]          ; 0200C2A8 5c009d05
	addeq    r0, r0, #1               ; 0200C2AC 01008002
	addeq    sl, sl, r0               ; 0200C2B0 00a08a00
	beq      .loc_0200C2D0            ; 0200C2B4 0500000a
.loc_0200C2B8:
	mov      r0, r8                   ; 0200C2B8 0800a0e1
	mov      r1, r6                   ; 0200C2BC 0610a0e1
	mov      r2, r7                   ; 0200C2C0 0720a0e1
	bl       Sub_0200C5C0             ; 0200C2C4 bd0000eb
	cmp      r0, #0                   ; 0200C2C8 000050e3
	beq      .loc_0200C294            ; 0200C2CC f0ffff0a
.loc_0200C2D0:
	ldrh     sb, [sp, #0x28]          ; 0200C2D0 b892dde1
	cmp      sb, #0                   ; 0200C2D4 000059e3
	bne      .loc_0200C264            ; 0200C2D8 e1ffff1a
.loc_0200C2DC:
	ldr      r7, [fp, #0x30]          ; 0200C2DC 30709be5
	add      r0, sl, #1               ; 0200C2E0 01008ae2
	strh     r0, [fp, #0x38]          ; 0200C2E4 b803cbe1
	strh     r5, [fp, #0x3a]          ; 0200C2E8 ba53cbe1
	cmp      r7, #0                   ; 0200C2EC 000057e3
	add      sb, sp, #4               ; 0200C2F0 04908de2
	mov      r8, #1                   ; 0200C2F4 0180a0e3
	beq      .loc_0200C49C            ; 0200C2F8 6700000a
	ldrh     r6, [fp, #0x38]          ; 0200C2FC b863dbe1
	ldr      r0, [fp, #0x34]          ; 0200C300 34009be5
	cmp      r0, r6                   ; 0200C304 060050e1
	blo      .loc_0200C49C            ; 0200C308 6300003a
	ldr      r0, [sp]                 ; 0200C30C 00009de5
	bl       Sub_0200AECC             ; 0200C310 edfaffeb
	mov      fp, r0                   ; 0200C314 00b0a0e1
	bl       Memcpy_0201AD98          ; 0200C318 9e3a00eb
	mov      sl, r0                   ; 0200C31C 00a0a0e1
	mov      r0, fp                   ; 0200C320 0b00a0e1
	mov      r1, r7                   ; 0200C324 0710a0e1
	mov      r2, sl                   ; 0200C328 0a20a0e1
	bl       MiCpuCopy8               ; 0200C32C 73efffeb
	mov      r0, #0                   ; 0200C330 0000a0e3
	add      r0, sl, r0               ; 0200C334 00008ae0
	add      r1, r7, r0               ; 0200C338 001087e0
	; ptr 0x02146148
	ldr      r0, [pc, #0x164]         ; 0200C33C 64019fe5
	mov      r2, #2                   ; 0200C340 0220a0e3
	bl       MiCpuCopy8               ; 0200C344 6defffeb
	mov      r0, sb                   ; 0200C348 0900a0e1
	mov      r1, r5                   ; 0200C34C 0510a0e1
	bl       Sub_0200BD28             ; 0200C350 74feffeb
	cmp      r4, #0x10000             ; 0200C354 010854e3
	beq      .loc_0200C3D8            ; 0200C358 1e00000a
	add      r3, sp, #0x4c            ; 0200C35C 4c308de2
	mov      r1, #3                   ; 0200C360 0310a0e3
	str      r3, [sp, #0x34]          ; 0200C364 34308de5
	mov      r3, #0                   ; 0200C368 0030a0e3
	mov      r0, sb                   ; 0200C36C 0900a0e1
	mov      r2, r8                   ; 0200C370 0820a0e1
	str      r3, [sp, #0x38]          ; 0200C374 38308de5
	mov      sl, r1                   ; 0200C378 01a0a0e1
	bl       Sub_0200C5C0             ; 0200C37C 8f0000eb
	cmp      r0, #0                   ; 0200C380 000050e3
	bne      .loc_0200C3B4            ; 0200C384 0a00001a
.loc_0200C388:
	ldr      r0, [sp, #0x58]          ; 0200C388 58009de5
	cmp      r0, #0                   ; 0200C38C 000050e3
	ldreq    r0, [sp, #0x50]          ; 0200C390 50009d05
	cmpeq    r0, r4                   ; 0200C394 04005001
	beq      .loc_0200C3B4            ; 0200C398 0500000a
	mov      r0, sb                   ; 0200C39C 0900a0e1
	mov      r1, sl                   ; 0200C3A0 0a10a0e1
	mov      r2, r8                   ; 0200C3A4 0820a0e1
	bl       Sub_0200C5C0             ; 0200C3A8 840000eb
	cmp      r0, #0                   ; 0200C3AC 000050e3
	beq      .loc_0200C388            ; 0200C3B0 f4ffff0a
.loc_0200C3B4:
	ldr      r0, [sp, #0x5c]          ; 0200C3B4 5c009de5
	add      r1, r7, r6               ; 0200C3B8 061087e0
	add      r4, r0, #1               ; 0200C3BC 014080e2
	add      r0, sp, #0x60            ; 0200C3C0 60008de2
	mov      r2, r4                   ; 0200C3C4 0420a0e1
	sub      r1, r1, r4               ; 0200C3C8 041041e0
	bl       MiCpuCopy8               ; 0200C3CC 4befffeb
	sub      r6, r6, r4               ; 0200C3D0 046046e0
	b        .loc_0200C3E8            ; 0200C3D4 030000ea
.loc_0200C3D8:
	add      r1, r7, r6               ; 0200C3D8 061087e0
	mov      r0, #0                   ; 0200C3DC 0000a0e3
	strb     r0, [r1, #-1]            ; 0200C3E0 010041e5
	sub      r6, r6, #1               ; 0200C3E4 016046e2
.loc_0200C3E8:
	cmp      r5, #0                   ; 0200C3E8 000055e3
	add      sl, sp, #4               ; 0200C3EC 04a08de2
	mov      fp, #0                   ; 0200C3F0 00b0a0e3
	mov      r8, #3                   ; 0200C3F4 0380a0e3
	mov      r4, #1                   ; 0200C3F8 0140a0e3
	beq      .loc_0200C49C            ; 0200C3FC 2600000a
	add      sb, sp, #0x4c            ; 0200C400 4c908de2
.loc_0200C404:
	ldr      r1, [sp, #0x30]          ; 0200C404 30109de5
	mov      r0, sl                   ; 0200C408 0a00a0e1
	bl       Sub_0200BD28             ; 0200C40C 45feffeb
	add      r1, r7, r6               ; 0200C410 061087e0
	str      sb, [sp, #0x34]          ; 0200C414 34908de5
	str      fp, [sp, #0x38]          ; 0200C418 38b08de5
	mov      r0, #0x2f                ; 0200C41C 2f00a0e3
	strb     r0, [r1, #-1]            ; 0200C420 010041e5
	mov      r0, sl                   ; 0200C424 0a00a0e1
	mov      r1, r8                   ; 0200C428 0810a0e1
	mov      r2, r4                   ; 0200C42C 0420a0e1
	sub      r6, r6, #1               ; 0200C430 016046e2
	bl       Sub_0200C5C0             ; 0200C434 610000eb
	cmp      r0, #0                   ; 0200C438 000050e3
	bne      .loc_0200C490            ; 0200C43C 1300001a
.loc_0200C440:
	ldr      r0, [sp, #0x58]          ; 0200C440 58009de5
	cmp      r0, #0                   ; 0200C444 000050e3
	beq      .loc_0200C478            ; 0200C448 0a00000a
	ldrh     r0, [sp, #0x50]          ; 0200C44C b005dde1
	cmp      r0, r5                   ; 0200C450 050050e1
	bne      .loc_0200C478            ; 0200C454 0700001a
	ldr      r5, [sp, #0x5c]          ; 0200C458 5c509de5
	add      r1, r7, r6               ; 0200C45C 061087e0
	add      r0, sp, #0x60            ; 0200C460 60008de2
	sub      r1, r1, r5               ; 0200C464 051041e0
	mov      r2, r5                   ; 0200C468 0520a0e1
	bl       MiCpuCopy8               ; 0200C46C 23efffeb
	sub      r6, r6, r5               ; 0200C470 056046e0
	b        .loc_0200C490            ; 0200C474 050000ea
.loc_0200C478:
	mov      r0, sl                   ; 0200C478 0a00a0e1
	mov      r1, r8                   ; 0200C47C 0810a0e1
	mov      r2, r4                   ; 0200C480 0420a0e1
	bl       Sub_0200C5C0             ; 0200C484 4d0000eb
	cmp      r0, #0                   ; 0200C488 000050e3
	beq      .loc_0200C440            ; 0200C48C ebffff0a
.loc_0200C490:
	ldrh     r5, [sp, #0x28]          ; 0200C490 b852dde1
	cmp      r5, #0                   ; 0200C494 000055e3
	bne      .loc_0200C404            ; 0200C498 d9ffff1a
.loc_0200C49C:
	mov      r0, #0                   ; 0200C49C 0000a0e3
	add      sp, sp, #0xe0            ; 0200C4A0 e0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0200C4A4 f88fbde8
	.word    0x02146148          ; 0200C4A8


Sub_0200C4AC::
; General logic (not yet identified)
; arm at 0x0200C4AC, 0x88 bytes
; calls: Sub_0200BCC8, Sub_0200C5C0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200C4AC 38402de9
	sub      sp, sp, #0x10            ; 0200C4B0 10d04de2
	mov      r5, r0                   ; 0200C4B4 0050a0e1
	ldr      r3, [r5, #8]             ; 0200C4B8 083095e5
	ldr      r4, [r5, #0x34]          ; 0200C4BC 344095e5
	ldr      r1, [r3, #0x20]          ; 0200C4C0 201093e5
	lsl      r2, r4, #3               ; 0200C4C4 8421a0e1
	ldr      r0, [r1, #8]             ; 0200C4C8 080091e5
	cmp      r0, r4, lsl #3           ; 0200C4CC 840150e1
	addls    sp, sp, #0x10            ; 0200C4D0 10d08d92
	movls    r0, #0xb                 ; 0200C4D4 0b00a093
	popls    {r3, r4, r5, pc}         ; 0200C4D8 3880bd98
	str      r3, [sp]                 ; 0200C4DC 00308de5
	ldr      r1, [r1, #4]             ; 0200C4E0 041091e5
	add      r0, sp, #0               ; 0200C4E4 00008de2
	add      r3, r1, r2               ; 0200C4E8 023081e0
	add      r1, sp, #8               ; 0200C4EC 08108de2
	mov      r2, #8                   ; 0200C4F0 0820a0e3
	str      r3, [sp, #4]             ; 0200C4F4 04308de5
	bl       Sub_0200BCC8             ; 0200C4F8 f2fdffeb
	cmp      r0, #0                   ; 0200C4FC 000050e3
	addne    sp, sp, #0x10            ; 0200C500 10d08d12
	popne    {r3, r4, r5, pc}         ; 0200C504 3880bd18
	ldr      r1, [sp, #8]             ; 0200C508 08109de5
	mov      r0, r5                   ; 0200C50C 0500a0e1
	str      r1, [r5, #0x30]          ; 0200C510 301085e5
	ldr      r3, [sp, #0xc]           ; 0200C514 0c309de5
	mov      r1, #7                   ; 0200C518 0710a0e3
	mov      r2, #1                   ; 0200C51C 0120a0e3
	str      r3, [r5, #0x34]          ; 0200C520 343085e5
	str      r4, [r5, #0x38]          ; 0200C524 384085e5
	bl       Sub_0200C5C0             ; 0200C528 240000eb
	add      sp, sp, #0x10            ; 0200C52C 10d08de2
	pop      {r3, r4, r5, pc}         ; 0200C530 3880bde8


Sub_0200C534::
; Leaf function (calls nothing)
; arm at 0x0200C534, 0x24 bytes
; called from 0 known site(s)
	.arm
	ldr      r3, [r0, #0x30]          ; 0200C534 303090e5
	ldr      r2, [r0, #0x34]          ; 0200C538 342090e5
	ldr      r1, [r0, #0x38]          ; 0200C53C 381090e5
	str      r3, [r0, #0x24]          ; 0200C540 243080e5
	str      r3, [r0, #0x2c]          ; 0200C544 2c3080e5
	str      r2, [r0, #0x28]          ; 0200C548 282080e5
	str      r1, [r0, #0x20]          ; 0200C54C 201080e5
	mov      r0, #0                   ; 0200C550 0000a0e3
	bx       lr                       ; 0200C554 1eff2fe1


Sub_0200C558::
; Leaf function (calls nothing)
; arm at 0x0200C558, 0x30 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0200C558 08402de9
	ldr      lr, [r0, #8]             ; 0200C55C 08e090e5
	ldr      r2, [r0, #0x2c]          ; 0200C560 2c2090e5
	ldr      r3, [r0, #0x38]          ; 0200C564 383090e5
	ldr      ip, [lr, #0x20]          ; 0200C568 20c09ee5
	add      r1, r2, r3               ; 0200C56C 031082e0
	str      r1, [r0, #0x2c]          ; 0200C570 2c1080e5
	ldr      r1, [r0, #0x30]          ; 0200C574 301090e5
	ldr      ip, [ip, #0x20]          ; 0200C578 20c09ce5
	mov      r0, lr                   ; 0200C57C 0e00a0e1
	blx      ip                       ; 0200C580 3cff2fe1
	pop      {r3, pc}                 ; 0200C584 0880bde8


Sub_0200C588::
; Leaf function (calls nothing)
; arm at 0x0200C588, 0x30 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0200C588 08402de9
	ldr      lr, [r0, #8]             ; 0200C58C 08e090e5
	ldr      r2, [r0, #0x2c]          ; 0200C590 2c2090e5
	ldr      r3, [r0, #0x38]          ; 0200C594 383090e5
	ldr      ip, [lr, #0x20]          ; 0200C598 20c09ee5
	add      r1, r2, r3               ; 0200C59C 031082e0
	str      r1, [r0, #0x2c]          ; 0200C5A0 2c1080e5
	ldr      r1, [r0, #0x30]          ; 0200C5A4 301090e5
	ldr      ip, [ip, #0x24]          ; 0200C5A8 24c09ce5
	mov      r0, lr                   ; 0200C5AC 0e00a0e1
	blx      ip                       ; 0200C5B0 3cff2fe1
	pop      {r3, pc}                 ; 0200C5B4 0880bde8


Thunk_0200C5B8::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200C5B8, 0x8 bytes
; called from 0 known site(s)
	.arm
	mov      r0, #0                   ; 0200C5B8 0000a0e3
	bx       lr                       ; 0200C5BC 1eff2fe1


Sub_0200C5C0::
; General logic (not yet identified)
; arm at 0x0200C5C0, 0xD0 bytes
; calls: Power_0200A09C
; called from 17 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0200C5C0 f8432de9
	mov      sb, r0                   ; 0200C5C4 0090a0e1
	ldr      r3, [sb, #8]             ; 0200C5C8 083099e5
	ldr      r5, [pc, #0xb4]          ; 0200C5CC b4509fe5
	ldr      r6, [r3, #0x20]          ; 0200C5D0 206093e5
	mov      r8, r1                   ; 0200C5D4 0180a0e1
	ldr      r3, [r6, #0x30]          ; 0200C5D8 303096e5
	mov      r4, #1                   ; 0200C5DC 0140a0e3
	mov      r7, r2                   ; 0200C5E0 0270a0e1
	mov      r2, r5                   ; 0200C5E4 0520a0e1
	tst      r3, r4, lsl r8           ; 0200C5E8 140813e1
	beq      .loc_0200C63C            ; 0200C5EC 1200000a
	ldr      r2, [r6, #0x2c]          ; 0200C5F0 2c2096e5
	blx      r2                       ; 0200C5F4 32ff2fe1
	mov      r2, r0                   ; 0200C5F8 0020a0e1
	cmp      r2, #0x100               ; 0200C5FC 010c52e3
	bgt      .loc_0200C620            ; 0200C600 060000ca
	bge      .loc_0200C63C            ; 0200C604 0c0000aa
	cmp      r2, #4                   ; 0200C608 040052e3
	bgt      .loc_0200C63C            ; 0200C60C 0a0000ca
	cmp      r2, #0                   ; 0200C610 000052e3
	blt      .loc_0200C63C            ; 0200C614 080000ba
	cmpne    r2, #1                   ; 0200C618 01005213
	b        .loc_0200C63C            ; 0200C61C 060000ea
.loc_0200C620:
	add      r0, r5, #1               ; 0200C620 010085e2
	cmp      r2, r0                   ; 0200C624 000052e1
	mvneq    r0, r4, lsl r8           ; 0200C628 1408e001
	ldreq    r1, [r6, #0x30]          ; 0200C62C 30109605
	moveq    r2, r5                   ; 0200C630 0520a001
	andeq    r0, r1, r0               ; 0200C634 00000100
	streq    r0, [r6, #0x30]          ; 0200C638 30008605
.loc_0200C63C:
	ldr      r0, [pc, #0x44]          ; 0200C63C 44009fe5
	cmp      r2, r0                   ; 0200C640 000052e1
	bne      .loc_0200C668            ; 0200C644 0700001a
	cmp      r8, #0xd                 ; 0200C648 0d0058e3
	movhs    r2, #4                   ; 0200C64C 0420a023
	bhs      .loc_0200C668            ; 0200C650 0400002a
	; ptr 0x0211BB68
	ldr      r1, [pc, #0x30]          ; 0200C654 30109fe5
	mov      r0, sb                   ; 0200C658 0900a0e1
	ldr      r1, [r1, r8, lsl #2]     ; 0200C65C 081191e7
	blx      r1                       ; 0200C660 31ff2fe1
	mov      r2, r0                   ; 0200C664 0020a0e1
.loc_0200C668:
	cmp      r7, #0                   ; 0200C668 000057e3
	beq      .loc_0200C680            ; 0200C66C 0300000a
	mov      r0, sb                   ; 0200C670 0900a0e1
	mov      r1, r2                   ; 0200C674 0210a0e1
	bl       Power_0200A09C           ; 0200C678 87f6ffeb
	mov      r2, r0                   ; 0200C67C 0020a0e1
.loc_0200C680:
	mov      r0, r2                   ; 0200C680 0200a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0200C684 f883bde8
	.word    0x00000101          ; 0200C688
	.word    0x0211BB68          ; 0200C68C


Sub_0200C690::
; General logic (not yet identified)
; arm at 0x0200C690, 0x44 bytes
; calls: Sub_0200C5C0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0200C690 08402de9
	ldr      r0, [r1, #4]             ; 0200C694 040091e5
	ldr      lr, [r3]                 ; 0200C698 00e093e5
	ldr      ip, [r0, #8]             ; 0200C69C 08c090e5
	ldr      r0, [r0, #0xc]           ; 0200C6A0 0c0090e5
	sub      r0, ip, r0               ; 0200C6A4 00004ce0
	cmp      lr, r0                   ; 0200C6A8 00005ee1
	strhi    r0, [r3]                 ; 0200C6AC 00008385
	str      lr, [r1, #0x34]          ; 0200C6B0 34e081e5
	str      r2, [r1, #0x30]          ; 0200C6B4 302081e5
	ldr      r2, [r3]                 ; 0200C6B8 002093e5
	mov      r0, r1                   ; 0200C6BC 0100a0e1
	str      r2, [r1, #0x38]          ; 0200C6C0 382081e5
	mov      r1, #0                   ; 0200C6C4 0010a0e3
	mov      r2, r1                   ; 0200C6C8 0120a0e1
	bl       Sub_0200C5C0             ; 0200C6CC bbffffeb
	pop      {r3, pc}                 ; 0200C6D0 0880bde8


Sub_0200C6D4::
; General logic (not yet identified)
; arm at 0x0200C6D4, 0x44 bytes
; calls: Sub_0200C5C0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0200C6D4 08402de9
	ldr      r0, [r1, #4]             ; 0200C6D8 040091e5
	ldr      lr, [r3]                 ; 0200C6DC 00e093e5
	ldr      ip, [r0, #8]             ; 0200C6E0 08c090e5
	ldr      r0, [r0, #0xc]           ; 0200C6E4 0c0090e5
	sub      r0, ip, r0               ; 0200C6E8 00004ce0
	cmp      lr, r0                   ; 0200C6EC 00005ee1
	strhi    r0, [r3]                 ; 0200C6F0 00008385
	str      lr, [r1, #0x34]          ; 0200C6F4 34e081e5
	str      r2, [r1, #0x30]          ; 0200C6F8 302081e5
	ldr      r2, [r3]                 ; 0200C6FC 002093e5
	mov      r0, r1                   ; 0200C700 0100a0e1
	str      r2, [r1, #0x38]          ; 0200C704 382081e5
	mov      r1, #1                   ; 0200C708 0110a0e3
	mov      r2, #0                   ; 0200C70C 0020a0e3
	bl       Sub_0200C5C0             ; 0200C710 aaffffeb
	pop      {r3, pc}                 ; 0200C714 0880bde8


Sub_0200C718::
; General logic (not yet identified)
; arm at 0x0200C718, 0x58 bytes
; calls: Sub_0200C5C0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200C718 38402de9
	mov      r4, r1                   ; 0200C71C 0140a0e1
	mov      r5, r0                   ; 0200C720 0050a0e1
	lsr      ip, r2, #0x10            ; 0200C724 22c8a0e1
	strh     r2, [r4, #0x34]          ; 0200C728 b423c4e1
	mov      r0, r4                   ; 0200C72C 0400a0e1
	mov      r1, #2                   ; 0200C730 0210a0e3
	mov      r2, #1                   ; 0200C734 0120a0e3
	str      r5, [r4, #8]             ; 0200C738 085084e5
	str      r5, [r4, #0x30]          ; 0200C73C 305084e5
	strh     ip, [r4, #0x36]          ; 0200C740 b6c3c4e1
	str      r3, [r4, #0x38]          ; 0200C744 383084e5
	bl       Sub_0200C5C0             ; 0200C748 9cffffeb
	cmp      r0, #0                   ; 0200C74C 000050e3
	popne    {r3, r4, r5, pc}         ; 0200C750 3880bd18
	ldr      r2, [r4, #0xc]           ; 0200C754 0c2094e5
	add      r1, r4, #0x20            ; 0200C758 201084e2
	orr      r2, r2, #0x20            ; 0200C75C 202082e3
	bic      r2, r2, #0x10            ; 0200C760 1020c2e3
	str      r2, [r4, #0xc]           ; 0200C764 0c2084e5
	stmib    r4, {r1, r5}             ; 0200C768 220084e9
	pop      {r3, r4, r5, pc}         ; 0200C76C 3880bde8


Sub_0200C770::
; General logic (not yet identified)
; arm at 0x0200C770, 0x128 bytes
; calls: Sub_0200C5C0, MiCpuCopy8, Sub_0200BCC8, Thunk_0200D188
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0200C770 f0402de9
	sub      sp, sp, #0xa4            ; 0200C774 a4d04de2
	add      r3, sp, #0x10            ; 0200C778 10308de2
	mov      r4, #0                   ; 0200C77C 0040a0e3
	mov      r7, r0                   ; 0200C780 0070a0e1
	mov      r6, r2                   ; 0200C784 0260a0e1
	mov      r0, r1                   ; 0200C788 0100a0e1
	str      r3, [r1, #0x30]          ; 0200C78C 303081e5
	str      r4, [r1, #0x34]          ; 0200C790 344081e5
	mov      r1, #3                   ; 0200C794 0310a0e3
	mov      r2, #1                   ; 0200C798 0120a0e3
	bl       Sub_0200C5C0             ; 0200C79C 87ffffeb
	movs     r5, r0                   ; 0200C7A0 0050b0e1
	bne      .loc_0200C88C            ; 0200C7A4 3800001a
	str      r4, [r6, #0x10]          ; 0200C7A8 104086e5
	ldr      r2, [sp, #0x20]          ; 0200C7AC 20209de5
	add      r0, sp, #0x24            ; 0200C7B0 24008de2
	str      r2, [r6, #0x118]         ; 0200C7B4 182186e5
	add      r1, r6, #0x14            ; 0200C7B8 141086e2
	bl       MiCpuCopy8               ; 0200C7BC 4feeffeb
	ldr      r0, [r6, #0x118]         ; 0200C7C0 180196e5
	add      r0, r6, r0               ; 0200C7C4 000086e0
	strb     r4, [r0, #0x14]          ; 0200C7C8 1440c0e5
	ldr      r0, [sp, #0x1c]          ; 0200C7CC 1c009de5
	cmp      r0, #0                   ; 0200C7D0 000050e3
	beq      .loc_0200C7F8            ; 0200C7D4 0700000a
	mov      r0, #0x100               ; 0200C7D8 010ca0e3
	str      r0, [r6, #0x11c]         ; 0200C7DC 1c0186e5
	ldrh     r1, [sp, #0x14]          ; 0200C7E0 b411dde1
	ldrh     r0, [sp, #0x16]          ; 0200C7E4 b601dde1
	orr      r0, r1, r0, lsl #16      ; 0200C7E8 000881e1
	str      r0, [r6, #0x16c]         ; 0200C7EC 6c0186e5
	str      r4, [r6, #0x168]         ; 0200C7F0 684186e5
	b        .loc_0200C870            ; 0200C7F4 1d0000ea
.loc_0200C7F8:
	str      r4, [r6, #0x11c]         ; 0200C7F8 1c4186e5
	ldr      r3, [sp, #0x14]          ; 0200C7FC 14309de5
	str      r3, [r6, #0x16c]         ; 0200C800 6c3186e5
	str      r4, [r6, #0x168]         ; 0200C804 684186e5
	ldr      r1, [r7, #0x20]          ; 0200C808 201097e5
	lsl      r2, r3, #3               ; 0200C80C 8321a0e1
	ldr      r0, [r1, #8]             ; 0200C810 080091e5
	cmp      r0, r3, lsl #3           ; 0200C814 830150e1
	bls      .loc_0200C870            ; 0200C818 1400009a
	str      r7, [sp]                 ; 0200C81C 00708de5
	ldr      r1, [r1, #4]             ; 0200C820 041091e5
	add      r0, sp, #0               ; 0200C824 00008de2
	add      r3, r1, r2               ; 0200C828 023081e0
	add      r1, sp, #8               ; 0200C82C 08108de2
	mov      r2, #8                   ; 0200C830 0820a0e3
	str      r3, [sp, #4]             ; 0200C834 04308de5
	bl       Sub_0200BCC8             ; 0200C838 22fdffeb
	cmp      r0, #0                   ; 0200C83C 000050e3
	bne      .loc_0200C870            ; 0200C840 0a00001a
	ldr      r2, [sp, #0xc]           ; 0200C844 0c209de5
	ldr      r1, [sp, #8]             ; 0200C848 08109de5
	mov      r0, r7                   ; 0200C84C 0700a0e1
	sub      r1, r2, r1               ; 0200C850 011042e0
	str      r1, [r6, #0x168]         ; 0200C854 681186e5
	ldr      r1, [sp, #8]             ; 0200C858 08109de5
	bl       Thunk_0200D188           ; 0200C85C 490200eb
	cmp      r0, #0                   ; 0200C860 000050e3
	ldrne    r0, [r6, #0x11c]         ; 0200C864 1c019615
	orrne    r0, r0, #0x400           ; 0200C868 010b8013
	strne    r0, [r6, #0x11c]         ; 0200C86C 1c018615
.loc_0200C870:
	mov      r0, #0                   ; 0200C870 0000a0e3
	str      r0, [r6, #0x138]         ; 0200C874 380186e5
	str      r0, [r6, #0x13c]         ; 0200C878 3c0186e5
	str      r0, [r6, #0x140]         ; 0200C87C 400186e5
	str      r0, [r6, #0x144]         ; 0200C880 440186e5
	str      r0, [r6, #0x148]         ; 0200C884 480186e5
	str      r0, [r6, #0x14c]         ; 0200C888 4c0186e5
.loc_0200C88C:
	mov      r0, r5                   ; 0200C88C 0500a0e1
	add      sp, sp, #0xa4            ; 0200C890 a4d08de2
	pop      {r4, r5, r6, r7, pc}     ; 0200C894 f080bde8


Sub_0200C898::
; General logic (not yet identified)
; arm at 0x0200C898, 0x8C bytes
; calls: Sub_0200B2EC, Sub_0200C5C0
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0200C898 f8412de9
	sub      sp, sp, #0x54            ; 0200C89C 54d04de2
	add      r4, sp, #0xc             ; 0200C8A0 0c408de2
	mov      r8, r0                   ; 0200C8A4 0080a0e1
	mov      r0, r4                   ; 0200C8A8 0400a0e1
	mov      r7, r1                   ; 0200C8AC 0170a0e1
	mov      r6, r2                   ; 0200C8B0 0260a0e1
	mov      r5, r3                   ; 0200C8B4 0350a0e1
	bl       Sub_0200B2EC             ; 0200C8B8 8bfaffeb
	mov      lr, #0                   ; 0200C8BC 00e0a0e3
	ldr      ip, [sp, #0x70]          ; 0200C8C0 70c09de5
	add      r3, sp, #0               ; 0200C8C4 00308de2
	mov      r0, r4                   ; 0200C8C8 0400a0e1
	mov      r1, #4                   ; 0200C8CC 0410a0e3
	mov      r2, #1                   ; 0200C8D0 0120a0e3
	strh     r7, [sp, #0x40]          ; 0200C8D4 b074cde1
	str      r6, [sp, #0x48]          ; 0200C8D8 48608de5
	str      ip, [sp, #0x4c]          ; 0200C8DC 4cc08de5
	str      r8, [sp, #0x14]          ; 0200C8E0 14808de5
	str      r8, [sp, #0x3c]          ; 0200C8E4 3c808de5
	strh     lr, [sp, #0x42]          ; 0200C8E8 b2e4cde1
	str      lr, [sp, #0x44]          ; 0200C8EC 44e08de5
	str      r3, [sp, #0x50]          ; 0200C8F0 50308de5
	bl       Sub_0200C5C0             ; 0200C8F4 31ffffeb
	cmp      r0, #0                   ; 0200C8F8 000050e3
	addne    sp, sp, #0x54            ; 0200C8FC 54d08d12
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 0200C900 f881bd18
	ldr      r1, [sp, #0x70]          ; 0200C904 70109de5
	cmp      r1, #0                   ; 0200C908 000051e3
	ldrhne   r1, [sp, #4]             ; 0200C90C b410dd11
	strne    r1, [r5]                 ; 0200C910 00108515
	ldreq    r1, [sp, #4]             ; 0200C914 04109d05
	streq    r1, [r5]                 ; 0200C918 00108505
	add      sp, sp, #0x54            ; 0200C91C 54d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0200C920 f881bde8


Sub_0200C924::
; General logic (not yet identified)
; arm at 0x0200C924, 0x44 bytes
; calls: Sub_0200C5C0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200C924 38402de9
	mov      r5, r1                   ; 0200C928 0150a0e1
	mov      r0, #0                   ; 0200C92C 0000a0e3
	ldr      r4, [sp, #0x10]          ; 0200C930 10409de5
	strh     r0, [r5, #0x38]          ; 0200C934 b803c5e1
	strh     r0, [r5, #0x3a]          ; 0200C938 ba03c5e1
	str      r3, [r5, #0x30]          ; 0200C93C 303085e5
	ldr      r3, [r4]                 ; 0200C940 003094e5
	mov      r0, r5                   ; 0200C944 0500a0e1
	mov      r1, #5                   ; 0200C948 0510a0e3
	mov      r2, #1                   ; 0200C94C 0120a0e3
	str      r3, [r5, #0x34]          ; 0200C950 343085e5
	bl       Sub_0200C5C0             ; 0200C954 19ffffeb
	cmp      r0, #0                   ; 0200C958 000050e3
	ldreq    r1, [r5, #0x34]          ; 0200C95C 34109505
	streq    r1, [r4]                 ; 0200C960 00108405
	pop      {r3, r4, r5, pc}         ; 0200C964 3880bde8


Sub_0200C968::
; General logic (not yet identified)
; arm at 0x0200C968, 0x48 bytes
; calls: Sub_0200C5C0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200C968 38402de9
	mov      r4, r1                   ; 0200C96C 0140a0e1
	mov      r5, r0                   ; 0200C970 0050a0e1
	str      r2, [r4, #0x34]          ; 0200C974 342084e5
	mov      r0, r4                   ; 0200C978 0400a0e1
	mov      r1, #6                   ; 0200C97C 0610a0e3
	mov      r2, #1                   ; 0200C980 0120a0e3
	str      r5, [r4, #0x30]          ; 0200C984 305084e5
	bl       Sub_0200C5C0             ; 0200C988 0cffffeb
	cmp      r0, #0                   ; 0200C98C 000050e3
	popne    {r3, r4, r5, pc}         ; 0200C990 3880bd18
	ldr      r2, [r4, #0xc]           ; 0200C994 0c2094e5
	add      r1, r4, #0x20            ; 0200C998 201084e2
	orr      r2, r2, #0x10            ; 0200C99C 102082e3
	bic      r2, r2, #0x20            ; 0200C9A0 2020c2e3
	str      r2, [r4, #0xc]           ; 0200C9A4 0c2084e5
	stmib    r4, {r1, r5}             ; 0200C9A8 220084e9
	pop      {r3, r4, r5, pc}         ; 0200C9AC 3880bde8


Sub_0200C9B0::
; General logic (not yet identified)
; arm at 0x0200C9B0, 0x54 bytes
; calls: Sub_0200C5C0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200C9B0 38402de9
	mov      r4, r1                   ; 0200C9B4 0140a0e1
	str      r2, [r4, #0x30]          ; 0200C9B8 302084e5
	ldr      r1, [sp, #0x10]          ; 0200C9BC 10109de5
	str      r3, [r4, #0x34]          ; 0200C9C0 343084e5
	ldr      r3, [r1]                 ; 0200C9C4 003091e5
	mov      r5, r0                   ; 0200C9C8 0050a0e1
	mov      r0, r4                   ; 0200C9CC 0400a0e1
	mov      r1, #7                   ; 0200C9D0 0710a0e3
	mov      r2, #1                   ; 0200C9D4 0120a0e3
	str      r3, [r4, #0x38]          ; 0200C9D8 383084e5
	bl       Sub_0200C5C0             ; 0200C9DC f7feffeb
	cmp      r0, #0                   ; 0200C9E0 000050e3
	popne    {r3, r4, r5, pc}         ; 0200C9E4 3880bd18
	ldr      r2, [r4, #0xc]           ; 0200C9E8 0c2094e5
	add      r1, r4, #0x20            ; 0200C9EC 201084e2
	orr      r2, r2, #0x10            ; 0200C9F0 102082e3
	bic      r2, r2, #0x20            ; 0200C9F4 2020c2e3
	str      r2, [r4, #0xc]           ; 0200C9F8 0c2084e5
	stmib    r4, {r1, r5}             ; 0200C9FC 220084e9
	pop      {r3, r4, r5, pc}         ; 0200CA00 3880bde8


Sub_0200CA04::
; General logic (not yet identified)
; arm at 0x0200CA04, 0x30 bytes
; calls: Sub_0200C5C0
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0200CA04 10402de9
	mov      r4, r1                   ; 0200CA08 0140a0e1
	mov      r0, r4                   ; 0200CA0C 0400a0e1
	mov      r1, #8                   ; 0200CA10 0810a0e3
	mov      r2, #1                   ; 0200CA14 0120a0e3
	bl       Sub_0200C5C0             ; 0200CA18 e8feffeb
	ldr      r1, [r4, #0xc]           ; 0200CA1C 0c1094e5
	mov      r2, #0                   ; 0200CA20 0020a0e3
	bic      r1, r1, #0x30            ; 0200CA24 3010c1e3
	str      r2, [r4, #4]             ; 0200CA28 042084e5
	str      r1, [r4, #0xc]           ; 0200CA2C 0c1084e5
	pop      {r4, pc}                 ; 0200CA30 1080bde8


Sub_0200CA34::
; General logic (not yet identified)
; arm at 0x0200CA34, 0x34 bytes
; calls: Sub_0200B2EC, Sub_0200C5C0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200CA34 38402de9
	sub      sp, sp, #0x48            ; 0200CA38 48d04de2
	add      r4, sp, #0               ; 0200CA3C 00408de2
	mov      r5, r0                   ; 0200CA40 0050a0e1
	mov      r0, r4                   ; 0200CA44 0400a0e1
	bl       Sub_0200B2EC             ; 0200CA48 27faffeb
	mov      r0, r4                   ; 0200CA4C 0400a0e1
	mov      r1, #9                   ; 0200CA50 0910a0e3
	mov      r2, #0                   ; 0200CA54 0020a0e3
	str      r5, [sp, #8]             ; 0200CA58 08508de5
	bl       Sub_0200C5C0             ; 0200CA5C d7feffeb
	add      sp, sp, #0x48            ; 0200CA60 48d08de2
	pop      {r3, r4, r5, pc}         ; 0200CA64 3880bde8


Sub_0200CA68::
; General logic (not yet identified)
; arm at 0x0200CA68, 0x34 bytes
; calls: Sub_0200B2EC, Sub_0200C5C0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200CA68 38402de9
	sub      sp, sp, #0x48            ; 0200CA6C 48d04de2
	add      r4, sp, #0               ; 0200CA70 00408de2
	mov      r5, r0                   ; 0200CA74 0050a0e1
	mov      r0, r4                   ; 0200CA78 0400a0e1
	bl       Sub_0200B2EC             ; 0200CA7C 1afaffeb
	mov      r0, r4                   ; 0200CA80 0400a0e1
	mov      r1, #0xa                 ; 0200CA84 0a10a0e3
	mov      r2, #0                   ; 0200CA88 0020a0e3
	str      r5, [sp, #8]             ; 0200CA8C 08508de5
	bl       Sub_0200C5C0             ; 0200CA90 cafeffeb
	add      sp, sp, #0x48            ; 0200CA94 48d08de2
	pop      {r3, r4, r5, pc}         ; 0200CA98 3880bde8


Sub_0200CA9C::
; General logic (not yet identified)
; arm at 0x0200CA9C, 0x34 bytes
; calls: Sub_0200B2EC, Sub_0200C5C0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200CA9C 38402de9
	sub      sp, sp, #0x48            ; 0200CAA0 48d04de2
	add      r4, sp, #0               ; 0200CAA4 00408de2
	mov      r5, r0                   ; 0200CAA8 0050a0e1
	mov      r0, r4                   ; 0200CAAC 0400a0e1
	bl       Sub_0200B2EC             ; 0200CAB0 0dfaffeb
	mov      r0, r4                   ; 0200CAB4 0400a0e1
	mov      r1, #0xb                 ; 0200CAB8 0b10a0e3
	mov      r2, #0                   ; 0200CABC 0020a0e3
	str      r5, [sp, #8]             ; 0200CAC0 08508de5
	bl       Sub_0200C5C0             ; 0200CAC4 bdfeffeb
	add      sp, sp, #0x48            ; 0200CAC8 48d08de2
	pop      {r3, r4, r5, pc}         ; 0200CACC 3880bde8


Sub_0200CAD0::
; General logic (not yet identified)
; arm at 0x0200CAD0, 0x34 bytes
; calls: Sub_0200B2EC, Sub_0200C5C0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200CAD0 38402de9
	sub      sp, sp, #0x48            ; 0200CAD4 48d04de2
	add      r4, sp, #0               ; 0200CAD8 00408de2
	mov      r5, r0                   ; 0200CADC 0050a0e1
	mov      r0, r4                   ; 0200CAE0 0400a0e1
	bl       Sub_0200B2EC             ; 0200CAE4 00faffeb
	mov      r0, r4                   ; 0200CAE8 0400a0e1
	mov      r1, #0xc                 ; 0200CAEC 0c10a0e3
	mov      r2, #0                   ; 0200CAF0 0020a0e3
	str      r5, [sp, #8]             ; 0200CAF4 08508de5
	bl       Sub_0200C5C0             ; 0200CAF8 b0feffeb
	add      sp, sp, #0x48            ; 0200CAFC 48d08de2
	pop      {r3, r4, r5, pc}         ; 0200CB00 3880bde8


Sub_0200CB04::
; General logic (not yet identified)
; arm at 0x0200CB04, 0x50 bytes
; calls: Sub_0200C898, Sub_0200C968
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200CB04 38402de9
	sub      sp, sp, #8               ; 0200CB08 08d04de2
	mov      r4, r1                   ; 0200CB0C 0140a0e1
	mov      r1, r2                   ; 0200CB10 0210a0e1
	mov      r2, r3                   ; 0200CB14 0320a0e1
	mov      ip, #0                   ; 0200CB18 00c0a0e3
	add      r3, sp, #4               ; 0200CB1C 04308de2
	mov      r5, r0                   ; 0200CB20 0050a0e1
	str      ip, [sp]                 ; 0200CB24 00c08de5
	bl       Sub_0200C898             ; 0200CB28 5affffeb
	cmp      r0, #0                   ; 0200CB2C 000050e3
	addne    sp, sp, #8               ; 0200CB30 08d08d12
	popne    {r3, r4, r5, pc}         ; 0200CB34 3880bd18
	ldr      r2, [sp, #4]             ; 0200CB38 04209de5
	ldr      r3, [sp, #0x18]          ; 0200CB3C 18309de5
	mov      r0, r5                   ; 0200CB40 0500a0e1
	mov      r1, r4                   ; 0200CB44 0410a0e1
	bl       Sub_0200C968             ; 0200CB48 86ffffeb
	add      sp, sp, #8               ; 0200CB4C 08d08de2
	pop      {r3, r4, r5, pc}         ; 0200CB50 3880bde8


Sub_0200CB54::
; Leaf function (calls nothing)
; arm at 0x0200CB54, 0x6C bytes
; called from 0 known site(s)
	.arm
	cmp      r3, #0                   ; 0200CB54 000053e3
	ldr      r1, [r1, #4]             ; 0200CB58 041091e5
	ldr      ip, [r2]                 ; 0200CB5C 00c092e5
	beq      .loc_0200CB78            ; 0200CB60 0400000a
	cmp      r3, #1                   ; 0200CB64 010053e3
	beq      .loc_0200CB80            ; 0200CB68 0400000a
	cmp      r3, #2                   ; 0200CB6C 020053e3
	beq      .loc_0200CB88            ; 0200CB70 0400000a
	b        .loc_0200CB80            ; 0200CB74 010000ea
.loc_0200CB78:
	ldr      r0, [r1, #4]             ; 0200CB78 040091e5
	b        .loc_0200CB8C            ; 0200CB7C 020000ea
.loc_0200CB80:
	ldr      r0, [r1, #0xc]           ; 0200CB80 0c0091e5
	b        .loc_0200CB8C            ; 0200CB84 000000ea
.loc_0200CB88:
	ldr      r0, [r1, #8]             ; 0200CB88 080091e5
.loc_0200CB8C:
	add      ip, ip, r0               ; 0200CB8C 00c08ce0
	ldr      r0, [r1, #4]             ; 0200CB90 040091e5
	cmp      ip, r0                   ; 0200CB94 00005ce1
	blt      .loc_0200CBA8            ; 0200CB98 020000ba
	ldr      r0, [r1, #8]             ; 0200CB9C 080091e5
	cmp      ip, r0                   ; 0200CBA0 00005ce1
	ble      .loc_0200CBB0            ; 0200CBA4 010000da
.loc_0200CBA8:
	mov      r0, #6                   ; 0200CBA8 0600a0e3
	bx       lr                       ; 0200CBAC 1eff2fe1
.loc_0200CBB0:
	str      ip, [r1, #0xc]           ; 0200CBB0 0cc081e5
	str      ip, [r2]                 ; 0200CBB4 00c082e5
	mov      r0, #0                   ; 0200CBB8 0000a0e3
	bx       lr                       ; 0200CBBC 1eff2fe1


Sub_0200CBC0::
; Leaf function (calls nothing)
; arm at 0x0200CBC0, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [r1, #4]             ; 0200CBC0 041091e5
	mov      r0, #0                   ; 0200CBC4 0000a0e3
	ldr      r3, [r1, #8]             ; 0200CBC8 083091e5
	ldr      r1, [r1, #4]             ; 0200CBCC 041091e5
	sub      r1, r3, r1               ; 0200CBD0 011043e0
	str      r1, [r2]                 ; 0200CBD4 001082e5
	bx       lr                       ; 0200CBD8 1eff2fe1


Sub_0200CBDC::
; Leaf function (calls nothing)
; arm at 0x0200CBDC, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [r1, #4]             ; 0200CBDC 041091e5
	mov      r0, #0                   ; 0200CBE0 0000a0e3
	ldr      r3, [r1, #0xc]           ; 0200CBE4 0c3091e5
	ldr      r1, [r1, #4]             ; 0200CBE8 041091e5
	sub      r1, r3, r1               ; 0200CBEC 011043e0
	str      r1, [r2]                 ; 0200CBF0 001082e5
	bx       lr                       ; 0200CBF4 1eff2fe1


Sub_0200CBF8::
; General logic (not yet identified)
; arm at 0x0200CBF8, 0x30 bytes
; calls: Sub_0200D16C
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0200CBF8 10402de9
	ldr      r4, [r0, #0x20]          ; 0200CBFC 204090e5
	bl       Sub_0200D16C             ; 0200CC00 590100eb
	mov      r0, #0                   ; 0200CC04 0000a0e3
	str      r0, [r4]                 ; 0200CC08 000084e5
	str      r0, [r4, #4]             ; 0200CC0C 040084e5
	str      r0, [r4, #8]             ; 0200CC10 080084e5
	str      r0, [r4, #0xc]           ; 0200CC14 0c0084e5
	str      r0, [r4, #0x10]          ; 0200CC18 100084e5
	str      r0, [r4, #0x14]          ; 0200CC1C 140084e5
	str      r0, [r4, #0x18]          ; 0200CC20 180084e5
	pop      {r4, pc}                 ; 0200CC24 1080bde8


Thunk_0200CC28::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200CC28, 0xC bytes
; called from 0 known site(s)
	.arm
	mov      r0, #0                   ; 0200CC28 0000a0e3
	str      r0, [r1]                 ; 0200CC2C 000081e5
	bx       lr                       ; 0200CC30 1eff2fe1


Sub_0200CC34::
; General logic (not yet identified)
; arm at 0x0200CC34, 0x58 bytes
; calls: Sub_0200C898, Sub_0200C718
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0200CC34 70402de9
	sub      sp, sp, #8               ; 0200CC38 08d04de2
	mov      r4, #0                   ; 0200CC3C 0040a0e3
	mov      r5, r1                   ; 0200CC40 0150a0e1
	mov      r1, r2                   ; 0200CC44 0210a0e1
	mov      r2, r3                   ; 0200CC48 0320a0e1
	add      r3, sp, #4               ; 0200CC4C 04308de2
	str      r4, [sp, #4]             ; 0200CC50 04408de5
	mov      ip, #1                   ; 0200CC54 01c0a0e3
	mov      r6, r0                   ; 0200CC58 0060a0e1
	str      ip, [sp]                 ; 0200CC5C 00c08de5
	bl       Sub_0200C898             ; 0200CC60 0cffffeb
	cmp      r0, #0                   ; 0200CC64 000050e3
	addne    sp, sp, #8               ; 0200CC68 08d08d12
	popne    {r4, r5, r6, pc}         ; 0200CC6C 7080bd18
	ldr      r2, [sp, #4]             ; 0200CC70 04209de5
	mov      r0, r6                   ; 0200CC74 0600a0e1
	mov      r1, r5                   ; 0200CC78 0510a0e1
	mov      r3, r4                   ; 0200CC7C 0430a0e1
	bl       Sub_0200C718             ; 0200CC80 a4feffeb
	add      sp, sp, #8               ; 0200CC84 08d08de2
	pop      {r4, r5, r6, pc}         ; 0200CC88 7080bde8


Sub_0200CC8C::
; Leaf function (calls nothing)
; arm at 0x0200CC8C, 0x18 bytes
; called from 0 known site(s)
	.arm
	ldr      r2, [r1, #0xc]           ; 0200CC8C 0c2091e5
	mov      r0, #0                   ; 0200CC90 0000a0e3
	bic      r2, r2, #0x30            ; 0200CC94 3020c2e3
	str      r0, [r1, #4]             ; 0200CC98 040081e5
	str      r2, [r1, #0xc]           ; 0200CC9C 0c2081e5
	bx       lr                       ; 0200CCA0 1eff2fe1


Sub_0200CCA4::
; General logic (not yet identified)
; arm at 0x0200CCA4, 0x12C bytes
; calls: MiCpuFill8, Sub_0200C898, Sub_0200BCC8, Thunk_0200D188
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0200CCA4 f0472de9
	sub      sp, sp, #0x18            ; 0200CCA8 18d04de2
	mov      r4, #0                   ; 0200CCAC 0040a0e3
	mov      r8, r1                   ; 0200CCB0 0180a0e1
	mov      r7, r2                   ; 0200CCB4 0270a0e1
	mov      r6, r3                   ; 0200CCB8 0360a0e1
	mov      sb, r0                   ; 0200CCBC 0090a0e1
	mov      r0, r6                   ; 0200CCC0 0600a0e1
	mov      r1, r4                   ; 0200CCC4 0410a0e1
	mov      r2, #0x54                ; 0200CCC8 5420a0e3
	str      r4, [sp, #0x14]          ; 0200CCCC 14408de5
	mov      r5, #5                   ; 0200CCD0 0550a0e3
	bl       MiCpuFill8               ; 0200CCD4 abecffeb
	mov      r0, #1                   ; 0200CCD8 0100a0e3
	add      sl, sp, #0x14            ; 0200CCDC 14a08de2
	str      r0, [sp]                 ; 0200CCE0 00008de5
	mov      r0, sb                   ; 0200CCE4 0900a0e1
	mov      r1, r8                   ; 0200CCE8 0810a0e1
	mov      r2, r7                   ; 0200CCEC 0720a0e1
	mov      r3, sl                   ; 0200CCF0 0a30a0e1
	bl       Sub_0200C898             ; 0200CCF4 e7feffeb
	cmp      r0, #0                   ; 0200CCF8 000050e3
	bne      .loc_0200CD18            ; 0200CCFC 0500001a
	mov      r0, #0x100               ; 0200CD00 010ca0e3
	str      r0, [r6]                 ; 0200CD04 000086e5
	ldr      r0, [sp, #0x14]          ; 0200CD08 14009de5
	mov      r5, r4                   ; 0200CD0C 0450a0e1
	str      r0, [r6, #0x50]          ; 0200CD10 500086e5
	b        .loc_0200CDB8            ; 0200CD14 270000ea
.loc_0200CD18:
	mov      r0, sb                   ; 0200CD18 0900a0e1
	mov      r1, r8                   ; 0200CD1C 0810a0e1
	mov      r2, r7                   ; 0200CD20 0720a0e1
	mov      r3, sl                   ; 0200CD24 0a30a0e1
	str      r4, [sp]                 ; 0200CD28 00408de5
	bl       Sub_0200C898             ; 0200CD2C d9feffeb
	cmp      r0, #0                   ; 0200CD30 000050e3
	bne      .loc_0200CDB8            ; 0200CD34 1f00001a
	str      r4, [r6]                 ; 0200CD38 004086e5
	ldr      r0, [sp, #0x14]          ; 0200CD3C 14009de5
	str      r0, [r6, #0x50]          ; 0200CD40 500086e5
	str      r4, [r6, #0x4c]          ; 0200CD44 4c4086e5
	ldr      r3, [sb, #0x20]          ; 0200CD48 203099e5
	ldr      r1, [sp, #0x14]          ; 0200CD4C 14109de5
	ldr      r0, [r3, #8]             ; 0200CD50 080093e5
	lsl      r2, r1, #3               ; 0200CD54 8121a0e1
	cmp      r0, r1, lsl #3           ; 0200CD58 810150e1
	bls      .loc_0200CDB4            ; 0200CD5C 1400009a
	str      sb, [sp, #4]             ; 0200CD60 04908de5
	ldr      r1, [r3, #4]             ; 0200CD64 041093e5
	add      r0, sp, #4               ; 0200CD68 04008de2
	add      r3, r1, r2               ; 0200CD6C 023081e0
	add      r1, sp, #0xc             ; 0200CD70 0c108de2
	mov      r2, #8                   ; 0200CD74 0820a0e3
	str      r3, [sp, #8]             ; 0200CD78 08308de5
	bl       Sub_0200BCC8             ; 0200CD7C d1fbffeb
	cmp      r0, #0                   ; 0200CD80 000050e3
	bne      .loc_0200CDB4            ; 0200CD84 0a00001a
	ldr      r2, [sp, #0x10]          ; 0200CD88 10209de5
	ldr      r1, [sp, #0xc]           ; 0200CD8C 0c109de5
	mov      r0, sb                   ; 0200CD90 0900a0e1
	sub      r1, r2, r1               ; 0200CD94 011042e0
	str      r1, [r6, #0x4c]          ; 0200CD98 4c1086e5
	ldr      r1, [sp, #0xc]           ; 0200CD9C 0c109de5
	bl       Thunk_0200D188           ; 0200CDA0 f80000eb
	cmp      r0, #0                   ; 0200CDA4 000050e3
	ldrne    r0, [r6]                 ; 0200CDA8 00009615
	orrne    r0, r0, #0x400           ; 0200CDAC 010b8013
	strne    r0, [r6]                 ; 0200CDB0 00008615
.loc_0200CDB4:
	mov      r5, #0                   ; 0200CDB4 0050a0e3
.loc_0200CDB8:
	ldr      r1, [r6]                 ; 0200CDB8 001096e5
	mov      r0, r5                   ; 0200CDBC 0500a0e1
	orr      r1, r1, #0x200           ; 0200CDC0 021c81e3
	str      r1, [r6]                 ; 0200CDC4 001086e5
	add      sp, sp, #0x18            ; 0200CDC8 18d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0200CDCC f087bde8


Sub_0200CDD0::
; General logic (not yet identified)
; arm at 0x0200CDD0, 0x50 bytes
; calls: Thunk_0200FC24
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0200CDD0 10402de9
	mov      r4, r1                   ; 0200CDD4 0140a0e1
	bl       Thunk_0200FC24           ; 0200CDD8 910b00eb
	mov      lr, #0                   ; 0200CDDC 00e0a0e3
	str      lr, [r4, #0x20]          ; 0200CDE0 20e084e5
	str      lr, [r4, #0x24]          ; 0200CDE4 24e084e5
	str      lr, [r4, #0x28]          ; 0200CDE8 28e084e5
	str      lr, [r4, #0x2c]          ; 0200CDEC 2ce084e5
	ldr      ip, [r0, #0x80]          ; 0200CDF0 80c090e5
	mov      r2, lr                   ; 0200CDF4 0e20a0e1
	str      ip, [r4]                 ; 0200CDF8 00c084e5
	stmib    r4, {r2, lr}             ; 0200CDFC 044084e9
	sub      r1, lr, #0x80000001      ; 0200CE00 06114ee2
	mov      r0, lr                   ; 0200CE04 0e00a0e1
	str      lr, [r4, #0xc]           ; 0200CE08 0ce084e5
	str      r1, [r4, #0x10]          ; 0200CE0C 101084e5
	str      lr, [r4, #0x14]          ; 0200CE10 14e084e5
	str      r1, [r4, #0x18]          ; 0200CE14 181084e5
	str      lr, [r4, #0x1c]          ; 0200CE18 1ce084e5
	pop      {r4, pc}                 ; 0200CE1C 1080bde8


Sub_0200CE20::
; General logic (not yet identified)
; arm at 0x0200CE20, 0x28 bytes
; calls: Sub_0200D15C, MiCpuCopy8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200CE20 38402de9
	mov      r5, r1                   ; 0200CE24 0150a0e1
	mov      r4, r3                   ; 0200CE28 0340a0e1
	mov      r1, r2                   ; 0200CE2C 0210a0e1
	bl       Sub_0200D15C             ; 0200CE30 c90000eb
	mov      r1, r5                   ; 0200CE34 0510a0e1
	mov      r2, r4                   ; 0200CE38 0420a0e1
	bl       MiCpuCopy8               ; 0200CE3C afecffeb
	mov      r0, #0                   ; 0200CE40 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0200CE44 3880bde8


Sub_0200CE48::
; General logic (not yet identified)
; arm at 0x0200CE48, 0x2C bytes
; calls: Sub_0200D15C, MiCpuCopy8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200CE48 38402de9
	mov      r5, r1                   ; 0200CE4C 0150a0e1
	mov      r4, r3                   ; 0200CE50 0340a0e1
	mov      r1, r2                   ; 0200CE54 0210a0e1
	bl       Sub_0200D15C             ; 0200CE58 bf0000eb
	mov      r1, r0                   ; 0200CE5C 0010a0e1
	mov      r0, r5                   ; 0200CE60 0500a0e1
	mov      r2, r4                   ; 0200CE64 0420a0e1
	bl       MiCpuCopy8               ; 0200CE68 a4ecffeb
	mov      r0, #0                   ; 0200CE6C 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0200CE70 3880bde8


FsSub_0200CE74::
; General logic (not yet identified)
; arm at 0x0200CE74, 0x6C bytes, class: power
; calls: FsSub_0200AEDC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0200CE74 10402de9
	ldr      ip, [sp, #8]             ; 0200CE78 08c09de5
	ldr      r4, [sp, #0x10]          ; 0200CE7C 10409de5
	str      ip, [r0, #0x34]          ; 0200CE80 34c080e5
	str      ip, [r0, #0x40]          ; 0200CE84 40c080e5
	ldr      lr, [sp, #0xc]           ; 0200CE88 0ce09de5
	cmp      r4, #0                   ; 0200CE8C 000054e3
	; func pointer
	ldreq    r4, [pc, #0x3c]          ; 0200CE90 3c409f05
	ldr      ip, [sp, #0x14]          ; 0200CE94 14c09de5
	str      r1, [r0, #0x28]          ; 0200CE98 281080e5
	cmp      ip, #0                   ; 0200CE9C 00005ce3
	; func pointer
	ldreq    ip, [pc, #0x30]          ; 0200CEA0 30c09f05
	str      r3, [r0, #0x30]          ; 0200CEA4 303080e5
	mov      r3, #0                   ; 0200CEA8 0030a0e3
	str      r2, [r0, #0x2c]          ; 0200CEAC 2c2080e5
	str      r2, [r0, #0x3c]          ; 0200CEB0 3c2080e5
	; ptr 0x0211BB9C
	ldr      r2, [pc, #0x20]          ; 0200CEB4 20209fe5
	add      r1, r0, #0x28            ; 0200CEB8 281080e2
	str      lr, [r0, #0x38]          ; 0200CEBC 38e080e5
	str      r4, [r0, #0x48]          ; 0200CEC0 484080e5
	str      ip, [r0, #0x4c]          ; 0200CEC4 4cc080e5
	str      r3, [r0, #0x44]          ; 0200CEC8 443080e5
	bl       FsSub_0200AEDC           ; 0200CECC 02f8ffeb
	pop      {r4, pc}                 ; 0200CED0 1080bde8
	; func pointer -> Sub_0200CE20
	.word    0x0200CE20          ; 0200CED4
	; func pointer -> Sub_0200CE48
	.word    0x0200CE48          ; 0200CED8
	.word    0x0211BB9C          ; 0200CEDC


Thunk_0200CEE0::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200CEE0, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0200CEE0 00c09fe5
	bx       ip                       ; 0200CEE4 1cff2fe1
	; func pointer -> Sub_0200AF24
	.word    0x0200AF24          ; 0200CEE8


Sub_0200CEEC::
; General logic (not yet identified)
; arm at 0x0200CEEC, 0x40 bytes
; calls: Sub_0200CBC0
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0200CEEC 10402de9
	mov      lr, r0                   ; 0200CEF0 00e0a0e1
	ldr      r0, [lr, #8]             ; 0200CEF4 08009ee5
	; ptr 0x0211BB9C
	ldr      r3, [pc, #0x28]          ; 0200CEF8 28309fe5
	ldr      ip, [r0, #0x24]          ; 0200CEFC 24c090e5
	mov      r2, r1                   ; 0200CF00 0120a0e1
	cmp      ip, r3                   ; 0200CF04 03005ce1
	mov      r4, #0                   ; 0200CF08 0040a0e3
	bne      .loc_0200CF20            ; 0200CF0C 0300001a
	mov      r1, lr                   ; 0200CF10 0e10a0e1
	bl       Sub_0200CBC0             ; 0200CF14 29ffffeb
	cmp      r0, #0                   ; 0200CF18 000050e3
	moveq    r4, #1                   ; 0200CF1C 0140a003
.loc_0200CF20:
	mov      r0, r4                   ; 0200CF20 0400a0e1
	pop      {r4, pc}                 ; 0200CF24 1080bde8
	.word    0x0211BB9C          ; 0200CF28


Sub_0200CF2C::
; General logic (not yet identified)
; arm at 0x0200CF2C, 0x40 bytes
; calls: Sub_0200CBDC
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0200CF2C 10402de9
	mov      lr, r0                   ; 0200CF30 00e0a0e1
	ldr      r0, [lr, #8]             ; 0200CF34 08009ee5
	; ptr 0x0211BB9C
	ldr      r3, [pc, #0x28]          ; 0200CF38 28309fe5
	ldr      ip, [r0, #0x24]          ; 0200CF3C 24c090e5
	mov      r2, r1                   ; 0200CF40 0120a0e1
	cmp      ip, r3                   ; 0200CF44 03005ce1
	mov      r4, #0                   ; 0200CF48 0040a0e3
	bne      .loc_0200CF60            ; 0200CF4C 0300001a
	mov      r1, lr                   ; 0200CF50 0e10a0e1
	bl       Sub_0200CBDC             ; 0200CF54 20ffffeb
	cmp      r0, #0                   ; 0200CF58 000050e3
	moveq    r4, #1                   ; 0200CF5C 0140a003
.loc_0200CF60:
	mov      r0, r4                   ; 0200CF60 0400a0e1
	pop      {r4, pc}                 ; 0200CF64 1080bde8
	.word    0x0211BB9C          ; 0200CF68


FsSub_0200CF6C::
; Leaf function (calls nothing)
; arm at 0x0200CF6C, 0x20 bytes
; called from 1 known site(s)
	.arm
	cmp      r2, #0                   ; 0200CF6C 000052e3
	moveq    r1, #0                   ; 0200CF70 0010a003
	beq      .loc_0200CF80            ; 0200CF74 0100000a
	cmp      r1, #0                   ; 0200CF78 000051e3
	moveq    r2, #0                   ; 0200CF7C 0020a003
.loc_0200CF80:
	str      r1, [r0, #0x54]          ; 0200CF80 541080e5
	str      r2, [r0, #0x58]          ; 0200CF84 582080e5
	bx       lr                       ; 0200CF88 1eff2fe1


Sub_0200CF8C::
; General logic (not yet identified)
; arm at 0x0200CF8C, 0x140 bytes
; calls: Sub_0200D16C, Sub_0200D0CC, Sub_0200B2EC, Sub_0200B3A4, Sub_0200B5B0, MiCpuFill8, Sub_0200B4C0
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 0200CF8C f0432de9
	sub      sp, sp, #0x4c            ; 0200CF90 4cd04de2
	movs     r8, r1                   ; 0200CF94 0180b0e1
	mov      sb, r0                   ; 0200CF98 0090a0e1
	mov      r4, r2                   ; 0200CF9C 0240a0e1
	beq      .loc_0200CFB8            ; 0200CFA0 0400000a
	bl       Sub_0200D16C             ; 0200CFA4 700000eb
	cmp      r0, #0                   ; 0200CFA8 000050e3
	beq      .loc_0200CFB8            ; 0200CFAC 0100000a
	mov      r0, sb                   ; 0200CFB0 0900a0e1
	bl       Sub_0200D0CC             ; 0200CFB4 440000eb
.loc_0200CFB8:
	ldr      r5, [sb, #0x20]          ; 0200CFB8 205099e5
	ldr      r1, [r5, #8]             ; 0200CFBC 081095e5
	ldr      r0, [r5, #0x10]          ; 0200CFC0 100095e5
	add      r0, r1, r0               ; 0200CFC4 000081e0
	add      r0, r0, #0x3f            ; 0200CFC8 3f0080e2
	bic      r6, r0, #0x1f            ; 0200CFCC 1f60c0e3
	cmp      r6, r4                   ; 0200CFD0 040056e1
	bhi      .loc_0200D0C0            ; 0200CFD4 3900008a
	add      r4, sp, #4               ; 0200CFD8 04408de2
	add      r1, r8, #0x1f            ; 0200CFDC 1f1088e2
	mov      r0, r4                   ; 0200CFE0 0400a0e1
	bic      r7, r1, #0x1f            ; 0200CFE4 1f70c1e3
	bl       Sub_0200B2EC             ; 0200CFE8 bff8ffeb
	ldr      r2, [r5, #4]             ; 0200CFEC 042095e5
	mvn      r0, #0                   ; 0200CFF0 0000e0e3
	str      r0, [sp]                 ; 0200CFF4 00008de5
	ldr      r3, [r5, #8]             ; 0200CFF8 083095e5
	mov      r0, r4                   ; 0200CFFC 0400a0e1
	mov      r1, sb                   ; 0200D000 0910a0e1
	add      r3, r2, r3               ; 0200D004 033082e0
	bl       Sub_0200B3A4             ; 0200D008 e5f8ffeb
	cmp      r0, #0                   ; 0200D00C 000050e3
	beq      .loc_0200D044            ; 0200D010 0b00000a
	ldr      r2, [r5, #8]             ; 0200D014 082095e5
	mov      r0, r4                   ; 0200D018 0400a0e1
	mov      r1, r7                   ; 0200D01C 0710a0e1
	bl       Sub_0200B5B0             ; 0200D020 62f9ffeb
	cmp      r0, #0                   ; 0200D024 000050e3
	bge      .loc_0200D03C            ; 0200D028 030000aa
	ldr      r2, [r5, #8]             ; 0200D02C 082095e5
	mov      r0, r7                   ; 0200D030 0700a0e1
	mov      r1, #0                   ; 0200D034 0010a0e3
	bl       MiCpuFill8               ; 0200D038 d2ebffeb
.loc_0200D03C:
	add      r0, sp, #4               ; 0200D03C 04008de2
	bl       Sub_0200B4C0             ; 0200D040 1ef9ffeb
.loc_0200D044:
	str      r7, [r5, #4]             ; 0200D044 047085e5
	ldr      ip, [r5, #8]             ; 0200D048 08c095e5
	ldr      r2, [r5, #0xc]           ; 0200D04C 0c2095e5
	mvn      r0, #0                   ; 0200D050 0000e0e3
	str      r0, [sp]                 ; 0200D054 00008de5
	ldr      r3, [r5, #0x10]          ; 0200D058 103095e5
	add      r4, sp, #4               ; 0200D05C 04408de2
	mov      r1, sb                   ; 0200D060 0910a0e1
	mov      r0, r4                   ; 0200D064 0400a0e1
	add      r3, r2, r3               ; 0200D068 033082e0
	add      r7, r7, ip               ; 0200D06C 0c7087e0
	bl       Sub_0200B3A4             ; 0200D070 cbf8ffeb
	cmp      r0, #0                   ; 0200D074 000050e3
	beq      .loc_0200D0AC            ; 0200D078 0b00000a
	ldr      r2, [r5, #0x10]          ; 0200D07C 102095e5
	mov      r0, r4                   ; 0200D080 0400a0e1
	mov      r1, r7                   ; 0200D084 0710a0e1
	bl       Sub_0200B5B0             ; 0200D088 48f9ffeb
	cmp      r0, #0                   ; 0200D08C 000050e3
	bge      .loc_0200D0A4            ; 0200D090 030000aa
	ldr      r2, [r5, #0x10]          ; 0200D094 102095e5
	mov      r0, r7                   ; 0200D098 0700a0e1
	mov      r1, #0                   ; 0200D09C 0010a0e3
	bl       MiCpuFill8               ; 0200D0A0 b8ebffeb
.loc_0200D0A4:
	add      r0, sp, #4               ; 0200D0A4 04008de2
	bl       Sub_0200B4C0             ; 0200D0A8 04f9ffeb
.loc_0200D0AC:
	str      r7, [r5, #0xc]           ; 0200D0AC 0c7085e5
	str      r8, [r5, #0x1c]          ; 0200D0B0 1c8085e5
	ldr      r0, [sb, #0x14]          ; 0200D0B4 140099e5
	orr      r0, r0, #4               ; 0200D0B8 040080e3
	str      r0, [sb, #0x14]          ; 0200D0BC 140089e5
.loc_0200D0C0:
	mov      r0, r6                   ; 0200D0C0 0600a0e1
	add      sp, sp, #0x4c            ; 0200D0C4 4cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0200D0C8 f083bde8


Sub_0200D0CC::
; General logic (not yet identified)
; arm at 0x0200D0CC, 0x84 bytes
; calls: Sub_0200AFE4, Sub_0200D16C, Sub_0200B074
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0200D0CC f8402de9
	mov      r7, r0                   ; 0200D0D0 0070a0e1
	ldr      r0, [r7, #0x14]          ; 0200D0D4 140097e5
	mov      r4, #0                   ; 0200D0D8 0040a0e3
	tst      r0, #2                   ; 0200D0DC 020010e3
	movne    r0, #1                   ; 0200D0E0 0100a013
	moveq    r0, r4                   ; 0200D0E4 0400a001
	cmp      r0, #0                   ; 0200D0E8 000050e3
	beq      .loc_0200D148            ; 0200D0EC 1500000a
	mov      r0, r7                   ; 0200D0F0 0700a0e1
	ldr      r5, [r7, #0x20]          ; 0200D0F4 205097e5
	bl       Sub_0200AFE4             ; 0200D0F8 b9f7ffeb
	mov      r6, r0                   ; 0200D0FC 0060a0e1
	mov      r0, r7                   ; 0200D100 0700a0e1
	bl       Sub_0200D16C             ; 0200D104 180000eb
	cmp      r0, #0                   ; 0200D108 000050e3
	beq      .loc_0200D138            ; 0200D10C 0900000a
	ldr      r1, [r7, #0x14]          ; 0200D110 141097e5
	mov      r0, #0                   ; 0200D114 0000a0e3
	bic      r1, r1, #4               ; 0200D118 0410c1e3
	str      r1, [r7, #0x14]          ; 0200D11C 141087e5
	ldr      r4, [r5, #0x1c]          ; 0200D120 1c4095e5
	ldr      r1, [r5, #0x14]          ; 0200D124 141095e5
	str      r1, [r5, #4]             ; 0200D128 041085e5
	ldr      r1, [r5, #0x18]          ; 0200D12C 181095e5
	str      r1, [r5, #0xc]           ; 0200D130 0c1085e5
	str      r0, [r5, #0x1c]          ; 0200D134 1c0085e5
.loc_0200D138:
	cmp      r6, #0                   ; 0200D138 000056e3
	beq      .loc_0200D148            ; 0200D13C 0100000a
	mov      r0, r7                   ; 0200D140 0700a0e1
	bl       Sub_0200B074             ; 0200D144 caf7ffeb
.loc_0200D148:
	mov      r0, r4                   ; 0200D148 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0200D14C f880bde8


Thunk_0200D150::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200D150, 0xC bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [r0, #0x20]          ; 0200D150 200090e5
	ldr      r0, [r0]                 ; 0200D154 000090e5
	bx       lr                       ; 0200D158 1eff2fe1


Sub_0200D15C::
; Leaf function (calls nothing)
; arm at 0x0200D15C, 0x10 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [r0, #0x20]          ; 0200D15C 200090e5
	ldr      r0, [r0]                 ; 0200D160 000090e5
	add      r0, r0, r1               ; 0200D164 010080e0
	bx       lr                       ; 0200D168 1eff2fe1


Sub_0200D16C::
; Leaf function (calls nothing)
; arm at 0x0200D16C, 0x14 bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [r0, #0x14]          ; 0200D16C 140090e5
	tst      r0, #4                   ; 0200D170 040010e3
	movne    r0, #1                   ; 0200D174 0100a013
	moveq    r0, #0                   ; 0200D178 0000a003
	bx       lr                       ; 0200D17C 1eff2fe1


Thunk_0200D180::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200D180, 0x8 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [r0, #0x24]          ; 0200D180 240090e5
	bx       lr                       ; 0200D184 1eff2fe1


Thunk_0200D188::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200D188, 0x8 bytes
; called from 2 known site(s)
	.arm
	mov      r0, #0                   ; 0200D188 0000a0e3
	bx       lr                       ; 0200D18C 1eff2fe1


Sub_0200D190::
; General logic (not yet identified)
; arm at 0x0200D190, 0x24 bytes
; calls: Thunk_020111E4, Sub_0200B0D0
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0200D190 10402de9
	mov      r4, r0                   ; 0200D194 0040a0e1
	bl       Thunk_020111E4           ; 0200D198 111000eb
	cmp      r0, #0                   ; 0200D19C 000050e3
	mov      r1, #5                   ; 0200D1A0 0510a0e3
	moveq    r1, #0                   ; 0200D1A4 0010a003
	mov      r0, r4                   ; 0200D1A8 0400a0e1
	bl       Sub_0200B0D0             ; 0200D1AC c7f7ffeb
	pop      {r4, pc}                 ; 0200D1B0 1080bde8


Sub_0200D1B4::
; General logic (not yet identified)
; arm at 0x0200D1B4, 0x48 bytes
; calls: Sub_02010F08
; called from 0 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 0200D1B4 00402de9
	sub      sp, sp, #0xc             ; 0200D1B8 0cd04de2
	; func pointer
	ldr      ip, [pc, #0x30]          ; 0200D1BC 30c09fe5
	mov      lr, r1                   ; 0200D1C0 01e0a0e1
	str      ip, [sp]                 ; 0200D1C4 00c08de5
	str      r0, [sp, #4]             ; 0200D1C8 04008de5
	mov      r1, #1                   ; 0200D1CC 0110a0e3
	ldr      r0, [pc, #0x20]          ; 0200D1D0 20009fe5
	str      r1, [sp, #8]             ; 0200D1D4 08108de5
	mov      r1, r2                   ; 0200D1D8 0210a0e1
	ldr      r0, [r0]                 ; 0200D1DC 000090e5
	mov      r2, lr                   ; 0200D1E0 0e20a0e1
	bl       Sub_02010F08             ; 0200D1E4 470f00eb
	mov      r0, #0x100               ; 0200D1E8 010ca0e3
	add      sp, sp, #0xc             ; 0200D1EC 0cd08de2
	ldm      sp!, {pc}                ; 0200D1F0 0080bde8
	; func pointer -> Sub_0200D190
	.word    0x0200D190          ; 0200D1F4
	.word    0x0215E338          ; 0200D1F8


Sub_0200D1FC::
; General logic (not yet identified)
; arm at 0x0200D1FC, 0x70 bytes
; calls: Sub_0200FC3C, CacheMpu_0200FCAC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0200D1FC 08402de9
	cmp      r1, #1                   ; 0200D200 010051e3
	beq      .loc_0200D254            ; 0200D204 1200000a
	cmp      r1, #9                   ; 0200D208 090051e3
	beq      .loc_0200D21C            ; 0200D20C 0200000a
	cmp      r1, #0xa                 ; 0200D210 0a0051e3
	beq      .loc_0200D238            ; 0200D214 0700000a
	b        .loc_0200D25C            ; 0200D218 0f0000ea
.loc_0200D21C:
	ldr      r0, [pc, #0x40]          ; 0200D21C 40009fe5
	ldr      r0, [r0, #4]             ; 0200D220 040090e5
	lsl      r0, r0, #0x10            ; 0200D224 0008a0e1
	lsr      r0, r0, #0x10            ; 0200D228 2008a0e1
	bl       Sub_0200FC3C             ; 0200D22C 820a00eb
	mov      r0, #0                   ; 0200D230 0000a0e3
	pop      {r3, pc}                 ; 0200D234 0880bde8
.loc_0200D238:
	ldr      r0, [pc, #0x24]          ; 0200D238 24009fe5
	ldr      r0, [r0, #4]             ; 0200D23C 040090e5
	lsl      r0, r0, #0x10            ; 0200D240 0008a0e1
	lsr      r0, r0, #0x10            ; 0200D244 2008a0e1
	bl       CacheMpu_0200FCAC        ; 0200D248 970a00eb
	mov      r0, #0                   ; 0200D24C 0000a0e3
	pop      {r3, pc}                 ; 0200D250 0880bde8
.loc_0200D254:
	mov      r0, #4                   ; 0200D254 0400a0e3
	pop      {r3, pc}                 ; 0200D258 0880bde8
.loc_0200D25C:
	ldr      r0, [pc, #4]             ; 0200D25C 04009fe5
	pop      {r3, pc}                 ; 0200D260 0880bde8
	.word    0x0215E338          ; 0200D264
	.word    0x00000102          ; 0200D268


Sub_0200D26C::
; Leaf function (calls nothing)
; arm at 0x0200D26C, 0x14 bytes
; called from 0 known site(s)
	.arm
	mov      r0, #4                   ; 0200D26C 0400a0e3
	cmp      r1, #1                   ; 0200D270 010051e3
	ldrne    r0, [pc]                 ; 0200D274 00009f15
	bx       lr                       ; 0200D278 1eff2fe1
	.word    0x00000102          ; 0200D27C


Thunk_0200D280::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200D280, 0x8 bytes
; called from 0 known site(s)
	.arm
	mov      r0, #4                   ; 0200D280 0400a0e3
	bx       lr                       ; 0200D284 1eff2fe1


Thunk_0200D288::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200D288, 0x8 bytes
; called from 0 known site(s)
	.arm
	mov      r0, #4                   ; 0200D288 0400a0e3
	bx       lr                       ; 0200D28C 1eff2fe1


FsSub_0200D290::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200D290, 0x8 bytes
; called from 1 known site(s)
	.arm
	mov      r0, #0                   ; 0200D290 0000a0e3
	bx       lr                       ; 0200D294 1eff2fe1


FsRom_0200D298::
; References strings: "rom:"
; arm at 0x0200D298, 0x154 bytes, class: filesys
; calls: Sub_0200FAC8, Sub_02004EC4, FsSub_0200ACFC, FsSub_0200AD20, Sub_020073AC, Thunk_0200FC30, FsSub_0200CF6C, FsSub_0200CE74 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0200D298 f8402de9
	sub      sp, sp, #0x10            ; 0200D29C 10d04de2
	mov      r4, r0                   ; 0200D2A0 0040a0e1
	bl       Sub_0200FAC8             ; 0200D2A4 070a00eb
	ldr      r5, [pc, #0x114]         ; 0200D2A8 14519fe5
	str      r4, [r5]                 ; 0200D2AC 004085e5
	bl       Sub_02004EC4             ; 0200D2B0 03dfffeb
	ldr      r4, [pc, #0x10c]         ; 0200D2B4 0c419fe5
	str      r0, [r5, #4]             ; 0200D2B8 040085e5
	mov      r0, r4                   ; 0200D2BC 0400a0e1
	bl       FsSub_0200ACFC           ; 0200D2C0 8df6ffeb
	mov      r7, #3                   ; 0200D2C4 0370a0e3
	; ptr 0x0214614C
	ldr      r1, [pc, #0xfc]          ; 0200D2C8 fc109fe5
	mov      r0, r4                   ; 0200D2CC 0400a0e1
	mov      r2, r7                   ; 0200D2D0 0720a0e1
	bl       FsSub_0200AD20           ; 0200D2D4 91f6ffeb
	bl       Sub_020073AC             ; 0200D2D8 33e8ffeb
	cmp      r0, #1                   ; 0200D2DC 010050e3
	bne      .loc_0200D350            ; 0200D2E0 1a00001a
	bl       Thunk_0200FC30           ; 0200D2E4 510a00eb
	mov      r6, r0                   ; 0200D2E8 0060a0e1
	bl       Thunk_0200FC30           ; 0200D2EC 4f0a00eb
	mov      r5, r0                   ; 0200D2F0 0050a0e1
	; func pointer
	ldr      r1, [pc, #0xd4]          ; 0200D2F4 d4109fe5
	ldr      r2, [pc, #0xd4]          ; 0200D2F8 d4209fe5
	mov      r0, r4                   ; 0200D2FC 0400a0e1
	bl       FsSub_0200CF6C           ; 0200D300 19ffffeb
	ldr      r1, [r6, #0x40]          ; 0200D304 401096e5
	sub      r0, r7, #4               ; 0200D308 040047e2
	cmp      r1, r0                   ; 0200D30C 000051e1
	cmpne    r1, #0                   ; 0200D310 00005113
	ldrne    r2, [r5, #0x48]          ; 0200D314 48209515
	cmpne    r2, r0                   ; 0200D318 00005211
	cmpne    r2, #0                   ; 0200D31C 00005213
	beq      .loc_0200D358            ; 0200D320 0c00000a
	str      r1, [sp]                 ; 0200D324 00108de5
	ldr      r1, [r6, #0x44]          ; 0200D328 441096e5
	; func pointer
	ldr      r0, [pc, #0xa4]          ; 0200D32C a4009fe5
	str      r1, [sp, #4]             ; 0200D330 04108de5
	str      r0, [sp, #8]             ; 0200D334 08008de5
	mov      r1, #0                   ; 0200D338 0010a0e3
	str      r1, [sp, #0xc]           ; 0200D33C 0c108de5
	ldr      r3, [r5, #0x4c]          ; 0200D340 4c3095e5
	mov      r0, r4                   ; 0200D344 0400a0e1
	bl       FsSub_0200CE74           ; 0200D348 c9feffeb
	b        .loc_0200D358            ; 0200D34C 010000ea
.loc_0200D350:
	mov      r0, r4                   ; 0200D350 0400a0e1
	bl       FsSub_0200D290           ; 0200D354 cdffffeb
.loc_0200D358:
	ldr      r0, [pc, #0x68]          ; 0200D358 68009fe5
	ldr      r0, [r0, #0x14]          ; 0200D35C 140090e5
	tst      r0, #2                   ; 0200D360 020010e3
	movne    r0, #1                   ; 0200D364 0100a013
	moveq    r0, #0                   ; 0200D368 0000a003
	cmp      r0, #0                   ; 0200D36C 000050e3
	bne      .loc_0200D3B4            ; 0200D370 0f00001a
	ldr      r5, [pc, #0x4c]          ; 0200D374 4c509fe5
	; func pointer
	ldr      r1, [pc, #0x5c]          ; 0200D378 5c109fe5
	mov      r0, r5                   ; 0200D37C 0500a0e1
	mvn      r2, #0                   ; 0200D380 0020e0e3
	bl       FsSub_0200CF6C           ; 0200D384 f8feffeb
	mov      r1, #0                   ; 0200D388 0010a0e3
	str      r1, [sp]                 ; 0200D38C 00108de5
	; func pointer
	ldr      r0, [pc, #0x48]          ; 0200D390 48009fe5
	str      r1, [sp, #4]             ; 0200D394 04108de5
	; func pointer
	ldr      r4, [pc, #0x44]          ; 0200D398 44409fe5
	str      r0, [sp, #8]             ; 0200D39C 08008de5
	mov      r0, r5                   ; 0200D3A0 0500a0e1
	mov      r2, r1                   ; 0200D3A4 0120a0e1
	mov      r3, r1                   ; 0200D3A8 0130a0e1
	str      r4, [sp, #0xc]           ; 0200D3AC 0c408de5
	bl       FsSub_0200CE74           ; 0200D3B0 affeffeb
.loc_0200D3B4:
	; string "rom:"
	ldr      r0, [pc, #0x2c]          ; 0200D3B4 2c009fe5
	bl       FsSub_0200A8E0           ; 0200D3B8 48f5ffeb
	add      sp, sp, #0x10            ; 0200D3BC 10d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0200D3C0 f880bde8
	.word    0x0215E338          ; 0200D3C4
	.word    0x0215E340          ; 0200D3C8
	.word    0x0214614C          ; 0200D3CC
	; func pointer -> Sub_0200D1FC
	.word    0x0200D1FC          ; 0200D3D0
	.word    0x00000682          ; 0200D3D4
	; func pointer -> Sub_0200D1B4
	.word    0x0200D1B4          ; 0200D3D8
	; func pointer -> Sub_0200D26C
	.word    0x0200D26C          ; 0200D3DC
	; func pointer -> Thunk_0200D280
	.word    0x0200D280          ; 0200D3E0
	; func pointer -> Thunk_0200D288
	.word    0x0200D288          ; 0200D3E4
	; ptr to string "rom:"
	.word    0x02146150          ; 0200D3E8


Sub_0200D3EC::
; Leaf function (calls nothing)
; arm at 0x0200D3EC, 0x20 bytes
; called from 1 known site(s)
	.arm
	mov      r3, r0                   ; 0200D3EC 0030a0e1
	mov      r2, r1                   ; 0200D3F0 0120a0e1
	ldr      r0, [pc, #8]             ; 0200D3F4 08009fe5
	; func pointer
	ldr      ip, [pc, #8]             ; 0200D3F8 08c09fe5
	mov      r1, r3                   ; 0200D3FC 0310a0e1
	bx       ip                       ; 0200D400 1cff2fe1
	.word    0x0215E340          ; 0200D404
	; func pointer -> Sub_0200CF8C
	.word    0x0200CF8C          ; 0200D408


OverlaySub_0200D40C::
; General logic (not yet identified)
; arm at 0x0200D40C, 0x30 bytes
; calls: Sub_0200B3A4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0200D40C 08402de9
	mov      lr, r1                   ; 0200D410 01e0a0e1
	mov      r3, r2                   ; 0200D414 0230a0e1
	ldr      ip, [pc, #0x14]          ; 0200D418 14c09fe5
	ldr      r1, [pc, #0x14]          ; 0200D41C 14109fe5
	mov      r2, lr                   ; 0200D420 0e20a0e1
	add      r3, lr, r3               ; 0200D424 03308ee0
	str      ip, [sp]                 ; 0200D428 00c08de5
	bl       Sub_0200B3A4             ; 0200D42C dcf7ffeb
	pop      {r3, pc}                 ; 0200D430 0880bde8
	.word    0x0000FFFF          ; 0200D434
	.word    0x0215E340          ; 0200D438


Filesys_0200D43C::
; General logic (not yet identified)
; arm at 0x0200D43C, 0x2C bytes, class: filesys
; calls: FsRom_0200D298, Sub_0200B6A4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0200D43C 08402de9
	ldr      r1, [pc, #0x1c]          ; 0200D440 1c109fe5
	ldr      r2, [r1]                 ; 0200D444 002091e5
	cmp      r2, #0                   ; 0200D448 000052e3
	popne    {r3, pc}                 ; 0200D44C 0880bd18
	mov      r2, #1                   ; 0200D450 0120a0e3
	str      r2, [r1]                 ; 0200D454 002081e5
	bl       FsRom_0200D298           ; 0200D458 8effffeb
	bl       Sub_0200B6A4             ; 0200D45C 90f8ffeb
	pop      {r3, pc}                 ; 0200D460 0880bde8
	.word    0x0215E39C          ; 0200D464


Math_0200D468::
; Accesses hardware: Hardware divider/sqrt
; Leaf function (calls nothing)
; arm at 0x0200D468, 0x40 bytes, class: math
; called from 0 known site(s)
	.arm
	; HW: Hardware divider/sqrt
	ldr      r1, [pc, #0x34]          ; 0200D468 34109fe5
	stmdb    sp!, {r4}                ; 0200D46C 10002de9
	ldm      r1, {r2, r3, r4, ip}     ; 0200D470 1c1091e8
	stm      r0!, {r2, r3, r4, ip}    ; 0200D474 1c10a0e8
	ldrh     ip, [r1, #-0x10]         ; 0200D478 b0c151e1
	add      r1, r1, #0x28            ; 0200D47C 281081e2
	ldm      r1, {r2, r3}             ; 0200D480 0c0091e8
	stm      r0!, {r2, r3}            ; 0200D484 0c00a0e8
	and      ip, ip, #3               ; 0200D488 03c00ce2
	ldrh     r2, [r1, #-8]            ; 0200D48C b82051e1
	strh     ip, [r0]                 ; 0200D490 b0c0c0e1
	and      r2, r2, #1               ; 0200D494 012002e2
	strh     r2, [r0, #2]             ; 0200D498 b220c0e1
	ldm      sp!, {r4}                ; 0200D49C 1000bde8
	bx       lr                       ; 0200D4A0 1eff2fe1
	; HW: Hardware divider/sqrt
	.word    0x04000290          ; 0200D4A4


Math_0200D4A8::
; Accesses hardware: Hardware divider/sqrt
; Leaf function (calls nothing)
; arm at 0x0200D4A8, 0x3C bytes, class: math
; called from 0 known site(s)
	.arm
	stmdb    sp!, {r4}                ; 0200D4A8 10002de9
	; HW: Hardware divider/sqrt
	ldr      r1, [pc, #0x2c]          ; 0200D4AC 2c109fe5
	ldm      r0, {r2, r3, r4, ip}     ; 0200D4B0 1c1090e8
	stm      r1, {r2, r3, r4, ip}     ; 0200D4B4 1c1081e8
	ldrh     r2, [r0, #0x18]          ; 0200D4B8 b821d0e1
	ldrh     r3, [r0, #0x1a]          ; 0200D4BC ba31d0e1
	; HW: Hardware divider/sqrt
	strh     r2, [r1, #-0x10]         ; 0200D4C0 b02141e1
	; HW: Hardware divider/sqrt
	strh     r3, [r1, #0x20]          ; 0200D4C4 b032c1e1
	add      r0, r0, #0x10            ; 0200D4C8 100080e2
	; HW: Hardware divider/sqrt
	add      r1, r1, #0x28            ; 0200D4CC 281081e2
	ldm      r0, {r2, r3}             ; 0200D4D0 0c0090e8
	stm      r1, {r2, r3}             ; 0200D4D4 0c0081e8
	ldm      sp!, {r4}                ; 0200D4D8 1000bde8
	bx       lr                       ; 0200D4DC 1eff2fe1
	; HW: Hardware divider/sqrt
	.word    0x04000290          ; 0200D4E0


CacheMpu_0200D4E4::
; General logic (not yet identified)
; arm at 0x0200D4E4, 0x274 bytes, class: cache_mpu
; calls: CacheMpu_020076A4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0200D4E4 f8402de9
	sub      sp, sp, #8               ; 0200D4E8 08d04de2
	lsl      r0, r1, #0x10            ; 0200D4EC 0108a0e1
	lsr      r4, r0, #0x10            ; 0200D4F0 2048a0e1
	and      r0, r4, #0x7f00          ; 0200D4F4 7f0c04e2
	lsl      r0, r0, #8               ; 0200D4F8 0004a0e1
	cmp      r2, #0                   ; 0200D4FC 000052e3
	lsr      r0, r0, #0x10            ; 0200D500 2008a0e1
	mov      r2, #0                   ; 0200D504 0020a0e3
	ldr      r3, [pc, #0x240]         ; 0200D508 40329fe5
	beq      .loc_0200D54C            ; 0200D50C 0e00000a
	mov      r1, #1                   ; 0200D510 0110a0e3
	lsl      r1, r1, r0               ; 0200D514 1110a0e1
	ldrh     r2, [r3, #0x38]          ; 0200D518 b823d3e1
	lsl      r1, r1, #0x10            ; 0200D51C 0118a0e1
	orr      r1, r2, r1, lsr #16      ; 0200D520 211882e1
	strh     r1, [r3, #0x38]          ; 0200D524 b813c3e1
	ldr      r3, [r3, #4]             ; 0200D528 043093e5
	cmp      r3, #0                   ; 0200D52C 000053e3
	addeq    sp, sp, #8               ; 0200D530 08d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 0200D534 f880bd08
	mov      r1, #4                   ; 0200D538 0410a0e3
	mov      r2, #0                   ; 0200D53C 0020a0e3
	blx      r3                       ; 0200D540 33ff2fe1
	add      sp, sp, #8               ; 0200D544 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0200D548 f880bde8
.loc_0200D54C:
	cmp      r0, #0x10                ; 0200D54C 100050e3
	bne      .loc_0200D5F8            ; 0200D550 2800001a
	ldrh     r1, [r3, #0x10]          ; 0200D554 b011d3e1
	add      r1, r1, #1               ; 0200D558 011081e2
	strh     r1, [r3, #0x10]          ; 0200D55C b011c3e1
	ldrh     r4, [r3, #0x10]          ; 0200D560 b041d3e1
	ldrh     r1, [r3, #0x18]          ; 0200D564 b811d3e1
	cmp      r4, r1                   ; 0200D568 010054e1
	strhhs   r2, [r3, #0x10]          ; 0200D56C b021c321
	ldr      r1, [pc, #0x1dc]         ; 0200D570 dc119fe5
	ldrh     lr, [r3, #0x10]          ; 0200D574 b0e1d3e1
	ldrh     r2, [r1]                 ; 0200D578 b020d1e1
	ldrh     r1, [r1, #2]             ; 0200D57C b210d1e1
	ldr      r7, [r3, #0x14]          ; 0200D580 147093e5
	strh     r2, [sp, #4]             ; 0200D584 b420cde1
	strh     r1, [sp, #6]             ; 0200D588 b610cde1
	ldr      r5, [sp, #4]             ; 0200D58C 04509de5
	lsl      r6, lr, #3               ; 0200D590 8e61a0e1
	lsl      r1, r5, #7               ; 0200D594 8513a0e1
	lsr      r2, r1, #0x1f            ; 0200D598 a12fa0e1
	lsl      r4, r5, #8               ; 0200D59C 0544a0e1
	lsl      r1, r5, #5               ; 0200D5A0 8512a0e1
	lsl      ip, r5, #0x14            ; 0200D5A4 05caa0e1
	lsr      r5, ip, #0x14            ; 0200D5A8 2c5aa0e1
	strh     r5, [r7, r6]             ; 0200D5AC b65087e1
	lsr      r1, r1, #0x1e            ; 0200D5B0 211fa0e1
	add      r5, r7, lr, lsl #3       ; 0200D5B4 8e5187e0
	lsr      r4, r4, #0x14            ; 0200D5B8 244aa0e1
	strh     r4, [r5, #2]             ; 0200D5BC b240c5e1
	and      r2, r2, #0xff            ; 0200D5C0 ff2002e2
	strh     r2, [r5, #4]             ; 0200D5C4 b420c5e1
	and      r1, r1, #0xff            ; 0200D5C8 ff1001e2
	strh     r1, [r5, #6]             ; 0200D5CC b610c5e1
	ldr      r4, [r3, #4]             ; 0200D5D0 044093e5
	cmp      r4, #0                   ; 0200D5D4 000054e3
	addeq    sp, sp, #8               ; 0200D5D8 08d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 0200D5DC f880bd08
	ldrh     r2, [r3, #0x10]          ; 0200D5E0 b021d3e1
	mov      r1, #0                   ; 0200D5E4 0010a0e3
	and      r2, r2, #0xff            ; 0200D5E8 ff2002e2
	blx      r4                       ; 0200D5EC 34ff2fe1
	add      sp, sp, #8               ; 0200D5F0 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0200D5F4 f880bde8
.loc_0200D5F8:
	tst      r1, #0x1000000           ; 0200D5F8 010411e3
	addeq    sp, sp, #8               ; 0200D5FC 08d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 0200D600 f880bd08
	and      r1, r4, #0xff            ; 0200D604 ff1004e2
	cmp      r1, #4                   ; 0200D608 040051e3
	addls    pc, pc, r1, lsl #2       ; 0200D60C 01f18f90
	b        .loc_0200D744            ; 0200D610 4b0000ea
.loc_0200D614:
	b        .loc_0200D628            ; 0200D614 030000ea
.loc_0200D618:
	b        .loc_0200D744            ; 0200D618 490000ea
.loc_0200D61C:
	b        .loc_0200D6E8            ; 0200D61C 310000ea
.loc_0200D620:
	b        .loc_0200D6F0            ; 0200D620 320000ea
.loc_0200D624:
	b        .loc_0200D6E0            ; 0200D624 2d0000ea
.loc_0200D628:
	cmp      r0, #0                   ; 0200D628 000050e3
	beq      .loc_0200D644            ; 0200D62C 0400000a
	cmp      r0, #1                   ; 0200D630 010050e3
	beq      .loc_0200D69C            ; 0200D634 1800000a
	cmp      r0, #2                   ; 0200D638 020050e3
	strheq   r2, [r3, #0x36]          ; 0200D63C b623c301
	b        .loc_0200D6A4            ; 0200D640 170000ea
.loc_0200D644:
	ldr      r1, [pc, #0x108]         ; 0200D644 08119fe5
	ldrh     r4, [r1]                 ; 0200D648 b040d1e1
	ldrh     r1, [r1, #2]             ; 0200D64C b210d1e1
	strh     r4, [sp]                 ; 0200D650 b040cde1
	strh     r1, [sp, #2]             ; 0200D654 b210cde1
	ldr      r4, [sp]                 ; 0200D658 00409de5
	lsl      r1, r4, #0x14            ; 0200D65C 041aa0e1
	lsr      r5, r1, #0x14            ; 0200D660 215aa0e1
	lsl      lr, r4, #8               ; 0200D664 04e4a0e1
	lsl      r1, r4, #7               ; 0200D668 8413a0e1
	lsr      ip, r1, #0x1f            ; 0200D66C a1cfa0e1
	lsl      r1, r4, #5               ; 0200D670 8412a0e1
	lsr      r1, r1, #0x1e            ; 0200D674 211fa0e1
	strh     r5, [r3, #8]             ; 0200D678 b850c3e1
	lsr      lr, lr, #0x14            ; 0200D67C 2eeaa0e1
	strh     lr, [r3, #0xa]           ; 0200D680 bae0c3e1
	and      ip, ip, #0xff            ; 0200D684 ffc00ce2
	strh     ip, [r3, #0xc]           ; 0200D688 bcc0c3e1
	and      r1, r1, #0xff            ; 0200D68C ff1001e2
	strh     r1, [r3, #0xe]           ; 0200D690 be10c3e1
	strh     r2, [r3, #0x36]          ; 0200D694 b623c3e1
	b        .loc_0200D6A4            ; 0200D698 010000ea
.loc_0200D69C:
	mov      r1, #2                   ; 0200D69C 0210a0e3
	strh     r1, [r3, #0x36]          ; 0200D6A0 b613c3e1
.loc_0200D6A4:
	mov      r1, #1                   ; 0200D6A4 0110a0e3
	mvn      r1, r1, lsl r0           ; 0200D6A8 1110e0e1
	ldrh     r2, [r3, #0x3a]          ; 0200D6AC ba23d3e1
	lsl      r1, r1, #0x10            ; 0200D6B0 0118a0e1
	and      r1, r2, r1, lsr #16      ; 0200D6B4 211802e0
	strh     r1, [r3, #0x3a]          ; 0200D6B8 ba13c3e1
	ldr      r3, [r3, #4]             ; 0200D6BC 043093e5
	cmp      r3, #0                   ; 0200D6C0 000053e3
	addeq    sp, sp, #8               ; 0200D6C4 08d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 0200D6C8 f880bd08
	mov      r1, #0                   ; 0200D6CC 0010a0e3
	mov      r2, r1                   ; 0200D6D0 0120a0e1
	blx      r3                       ; 0200D6D4 33ff2fe1
	add      sp, sp, #8               ; 0200D6D8 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0200D6DC f880bde8
.loc_0200D6E0:
	mov      r4, #3                   ; 0200D6E0 0340a0e3
	b        .loc_0200D6F4            ; 0200D6E4 020000ea
.loc_0200D6E8:
	mov      r4, #1                   ; 0200D6E8 0140a0e3
	b        .loc_0200D6F4            ; 0200D6EC 000000ea
.loc_0200D6F0:
	mov      r4, #2                   ; 0200D6F0 0240a0e3
.loc_0200D6F4:
	mov      r2, #1                   ; 0200D6F4 0120a0e3
	lsl      r1, r2, r0               ; 0200D6F8 1210a0e1
	ldrh     ip, [r3, #0x38]          ; 0200D6FC b8c3d3e1
	lsl      r1, r1, #0x10            ; 0200D700 0118a0e1
	mvn      r2, r2, lsl r0           ; 0200D704 1220e0e1
	orr      r1, ip, r1, lsr #16      ; 0200D708 21188ce1
	strh     r1, [r3, #0x38]          ; 0200D70C b813c3e1
	ldrh     ip, [r3, #0x3a]          ; 0200D710 bac3d3e1
	lsl      r1, r2, #0x10            ; 0200D714 0218a0e1
	and      r1, ip, r1, lsr #16      ; 0200D718 21180ce0
	strh     r1, [r3, #0x3a]          ; 0200D71C ba13c3e1
	ldr      r3, [r3, #4]             ; 0200D720 043093e5
	cmp      r3, #0                   ; 0200D724 000053e3
	addeq    sp, sp, #8               ; 0200D728 08d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 0200D72C f880bd08
	and      r1, r4, #0xff            ; 0200D730 ff1004e2
	mov      r2, #0                   ; 0200D734 0020a0e3
	blx      r3                       ; 0200D738 33ff2fe1
	add      sp, sp, #8               ; 0200D73C 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0200D740 f880bde8
.loc_0200D744:
	bl       CacheMpu_020076A4        ; 0200D744 d6e7ffeb
	add      sp, sp, #8               ; 0200D748 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0200D74C f880bde8
	.word    0x0215E3A0          ; 0200D750
	.word    0x02FFFFAA          ; 0200D754


Sub_0200D758::
; Contains a loop
; arm at 0x0200D758, 0x74 bytes
; calls: Thunk_02009CE0, Sub_02009E34, Sub_02009DE8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200D758 38402de9
	ldr      r4, [pc, #0x60]          ; 0200D75C 60409fe5
	ldrh     r0, [r4]                 ; 0200D760 b000d4e1
	cmp      r0, #0                   ; 0200D764 000050e3
	popne    {r3, r4, r5, pc}         ; 0200D768 3880bd18
	mov      r0, #1                   ; 0200D76C 0100a0e3
	strh     r0, [r4]                 ; 0200D770 b000c4e1
	bl       Thunk_02009CE0           ; 0200D774 59f1ffeb
	mov      r0, #0                   ; 0200D778 0000a0e3
	strh     r0, [r4, #0x10]          ; 0200D77C b001c4e1
	str      r0, [r4, #4]             ; 0200D780 040084e5
	str      r0, [r4, #0x14]          ; 0200D784 140084e5
	strh     r0, [r4, #0x36]          ; 0200D788 b603c4e1
	strh     r0, [r4, #0x34]          ; 0200D78C b403c4e1
	strh     r0, [r4, #0x3a]          ; 0200D790 ba03c4e1
	strh     r0, [r4, #0x38]          ; 0200D794 b803c4e1
	mov      r5, #6                   ; 0200D798 0650a0e3
	mov      r4, #1                   ; 0200D79C 0140a0e3
.loc_0200D7A0:
	mov      r0, r5                   ; 0200D7A0 0500a0e1
	mov      r1, r4                   ; 0200D7A4 0410a0e1
	bl       Sub_02009E34             ; 0200D7A8 a1f1ffeb
	cmp      r0, #0                   ; 0200D7AC 000050e3
	beq      .loc_0200D7A0            ; 0200D7B0 faffff0a
	; func pointer
	ldr      r1, [pc, #0xc]           ; 0200D7B4 0c109fe5
	mov      r0, r5                   ; 0200D7B8 0500a0e1
	bl       Sub_02009DE8             ; 0200D7BC 89f1ffeb
	pop      {r3, r4, r5, pc}         ; 0200D7C0 3880bde8
	.word    0x0215E3A0          ; 0200D7C4
	; func pointer -> CacheMpu_0200D4E4
	.word    0x0200D4E4          ; 0200D7C8


Math_0200D7CC::
; General logic (not yet identified)
; arm at 0x0200D7CC, 0x94 bytes, class: math
; calls: Math_0200DBF8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0200D7CC 78402de9
	sub      sp, sp, #0x14            ; 0200D7D0 14d04de2
	ldr      ip, [pc, #0x80]          ; 0200D7D4 80c09fe5
	mov      r4, r0                   ; 0200D7D8 0040a0e1
	ldrh     r1, [ip, #0x58]          ; 0200D7DC b815dce1
	ldrh     r2, [ip, #0x5a]          ; 0200D7E0 ba25dce1
	ldrh     r0, [ip, #0x5e]          ; 0200D7E4 be05dce1
	cmp      r1, #0                   ; 0200D7E8 000051e3
	ldrh     lr, [ip, #0x60]          ; 0200D7EC b0e6dce1
	cmpeq    r0, #0                   ; 0200D7F0 00005003
	cmpeq    r2, #0                   ; 0200D7F4 00005203
	ldrb     r3, [ip, #0x5c]          ; 0200D7F8 5c30dce5
	ldrb     r5, [ip, #0x5d]          ; 0200D7FC 5d50dce5
	ldrb     r6, [ip, #0x62]          ; 0200D800 6260dce5
	ldrb     ip, [ip, #0x63]          ; 0200D804 63c0dce5
	cmpeq    lr, #0                   ; 0200D808 00005e03
	beq      .loc_0200D830            ; 0200D80C 0700000a
	str      r5, [sp]                 ; 0200D810 00508de5
	stmib    sp, {r0, lr}             ; 0200D814 01408de9
	str      r6, [sp, #0xc]           ; 0200D818 0c608de5
	mov      r0, r4                   ; 0200D81C 0400a0e1
	str      ip, [sp, #0x10]          ; 0200D820 10c08de5
	bl       Math_0200DBF8            ; 0200D824 f30000eb
	cmp      r0, #0                   ; 0200D828 000050e3
	beq      .loc_0200D850            ; 0200D82C 0700000a
.loc_0200D830:
	mov      r0, #0                   ; 0200D830 0000a0e3
	add      sp, sp, #0x14            ; 0200D834 14d08de2
	strh     r0, [r4]                 ; 0200D838 b000c4e1
	strh     r0, [r4, #2]             ; 0200D83C b200c4e1
	strh     r0, [r4, #4]             ; 0200D840 b400c4e1
	strh     r0, [r4, #6]             ; 0200D844 b600c4e1
	mov      r0, #1                   ; 0200D848 0100a0e3
	pop      {r3, r4, r5, r6, pc}     ; 0200D84C 7880bde8
.loc_0200D850:
	mov      r0, #1                   ; 0200D850 0100a0e3
	add      sp, sp, #0x14            ; 0200D854 14d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0200D858 7880bde8
	.word    0x02FFFC80          ; 0200D85C


Math_0200D860::
; Accesses hardware: Hardware divider/sqrt
; Contains a loop
; arm at 0x0200D860, 0xF0 bytes, class: math
; calls: OsDisableIrq, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0200D860 70402de9
	ldr      r6, [pc, #0xd8]          ; 0200D864 d8609fe5
	movs     r5, r0                   ; 0200D868 0050b0e1
	mov      r4, #0                   ; 0200D86C 0040a0e3
	strheq   r4, [r6, #0x34]          ; 0200D870 b443c601
	popeq    {r4, r5, r6, pc}         ; 0200D874 7080bd08
	bl       OsDisableIrq             ; 0200D878 9de6ffeb
	ldrsh    ip, [r5, #4]             ; 0200D87C f4c0d5e1
	cmp      ip, #0                   ; 0200D880 00005ce3
	beq      .loc_0200D8CC            ; 0200D884 1000000a
	; HW: Hardware divider/sqrt
	ldr      r3, [pc, #0xb8]          ; 0200D888 b8309fe5
	mov      r1, #0x10000000          ; 0200D88C 0112a0e3
	; HW: Hardware divider/sqrt
	strh     r4, [r3]                 ; 0200D890 b040c3e1
	; HW: Hardware divider/sqrt
	str      r1, [r3, #0x10]          ; 0200D894 101083e5
	ldrsh    r1, [r5]                 ; 0200D898 f010d5e1
	; HW: Hardware divider/sqrt
	str      ip, [r3, #0x18]          ; 0200D89C 18c083e5
	mov      r2, r4                   ; 0200D8A0 0420a0e1
	; HW: Hardware divider/sqrt
	str      r2, [r3, #0x1c]          ; 0200D8A4 1c2083e5
	str      r1, [r6, #0x1c]          ; 0200D8A8 1c1086e5
	str      ip, [r6, #0x20]          ; 0200D8AC 20c086e5
.loc_0200D8B0:
	; HW: Hardware divider/sqrt
	ldrh     r1, [r3]                 ; 0200D8B0 b010d3e1
	tst      r1, #0x8000              ; 0200D8B4 020911e3
	bne      .loc_0200D8B0            ; 0200D8B8 fcffff1a
	; HW: Hardware divider/sqrt
	ldr      r1, [pc, #0x88]          ; 0200D8BC 88109fe5
	ldr      r1, [r1]                 ; 0200D8C0 001091e5
	str      r1, [r6, #0x24]          ; 0200D8C4 241086e5
	b        .loc_0200D8D8            ; 0200D8C8 020000ea
.loc_0200D8CC:
	str      r4, [r6, #0x1c]          ; 0200D8CC 1c4086e5
	str      r4, [r6, #0x20]          ; 0200D8D0 204086e5
	str      r4, [r6, #0x24]          ; 0200D8D4 244086e5
.loc_0200D8D8:
	ldrsh    ip, [r5, #6]             ; 0200D8D8 f6c0d5e1
	cmp      ip, #0                   ; 0200D8DC 00005ce3
	beq      .loc_0200D928            ; 0200D8E0 1000000a
	; HW: Hardware divider/sqrt
	ldr      r3, [pc, #0x5c]          ; 0200D8E4 5c309fe5
	mov      r1, #0x10000000          ; 0200D8E8 0112a0e3
	; HW: Hardware divider/sqrt
	strh     r4, [r3]                 ; 0200D8EC b040c3e1
	; HW: Hardware divider/sqrt
	str      r1, [r3, #0x10]          ; 0200D8F0 101083e5
	ldrsh    r1, [r5, #2]             ; 0200D8F4 f210d5e1
	; HW: Hardware divider/sqrt
	str      ip, [r3, #0x18]          ; 0200D8F8 18c083e5
	mov      r2, #0                   ; 0200D8FC 0020a0e3
	; HW: Hardware divider/sqrt
	str      r2, [r3, #0x1c]          ; 0200D900 1c2083e5
	str      r1, [r6, #0x28]          ; 0200D904 281086e5
	str      ip, [r6, #0x2c]          ; 0200D908 2cc086e5
.loc_0200D90C:
	; HW: Hardware divider/sqrt
	ldrh     r1, [r3]                 ; 0200D90C b010d3e1
	tst      r1, #0x8000              ; 0200D910 020911e3
	bne      .loc_0200D90C            ; 0200D914 fcffff1a
	; HW: Hardware divider/sqrt
	ldr      r1, [pc, #0x2c]          ; 0200D918 2c109fe5
	ldr      r1, [r1]                 ; 0200D91C 001091e5
	str      r1, [r6, #0x30]          ; 0200D920 301086e5
	b        .loc_0200D934            ; 0200D924 020000ea
.loc_0200D928:
	str      r4, [r6, #0x28]          ; 0200D928 284086e5
	str      r4, [r6, #0x2c]          ; 0200D92C 2c4086e5
	str      r4, [r6, #0x30]          ; 0200D930 304086e5
.loc_0200D934:
	bl       OsRestoreIrq             ; 0200D934 73e6ffeb
	mov      r0, #1                   ; 0200D938 0100a0e3
	strh     r0, [r6, #0x34]          ; 0200D93C b403c6e1
	pop      {r4, r5, r6, pc}         ; 0200D940 7080bde8
	.word    0x0215E3A0          ; 0200D944
	; HW: Hardware divider/sqrt
	.word    0x04000280          ; 0200D948
	; HW: Hardware divider/sqrt
	.word    0x040002A0          ; 0200D94C


Ipc_0200D950::
; General logic (not yet identified)
; arm at 0x0200D950, 0x9C bytes, class: ipc
; calls: OsDisableIrq, Ipc_02009E58, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200D950 38402de9
	bl       OsDisableIrq             ; 0200D954 66e6ffeb
	mov      r5, #0                   ; 0200D958 0050a0e3
	mov      r4, r0                   ; 0200D95C 0040a0e1
	mov      r2, r5                   ; 0200D960 0520a0e1
	mov      r0, #6                   ; 0200D964 0600a0e3
	mov      r1, #0x3000000           ; 0200D968 0314a0e3
	bl       Ipc_02009E58             ; 0200D96C 39f1ffeb
	cmp      r0, #0                   ; 0200D970 000050e3
	movge    r5, #1                   ; 0200D974 0150a0a3
	cmp      r5, #0                   ; 0200D978 000055e3
	bne      .loc_0200D9B8            ; 0200D97C 0d00001a
	mov      r0, r4                   ; 0200D980 0400a0e1
	bl       OsRestoreIrq             ; 0200D984 5fe6ffeb
	ldr      r0, [pc, #0x54]          ; 0200D988 54009fe5
	ldrh     r1, [r0, #0x38]          ; 0200D98C b813d0e1
	orr      r1, r1, #1               ; 0200D990 011081e3
	strh     r1, [r0, #0x38]          ; 0200D994 b813c0e1
	ldr      r3, [r0, #4]             ; 0200D998 043090e5
	cmp      r3, #0                   ; 0200D99C 000053e3
	popeq    {r3, r4, r5, pc}         ; 0200D9A0 3880bd08
	mov      r0, #0                   ; 0200D9A4 0000a0e3
	mov      r2, r0                   ; 0200D9A8 0020a0e1
	mov      r1, #4                   ; 0200D9AC 0410a0e3
	blx      r3                       ; 0200D9B0 33ff2fe1
	pop      {r3, r4, r5, pc}         ; 0200D9B4 3880bde8
.loc_0200D9B8:
	ldr      r2, [pc, #0x24]          ; 0200D9B8 24209fe5
	ldr      r1, [pc, #0x24]          ; 0200D9BC 24109fe5
	ldrh     r3, [r2, #0x3a]          ; 0200D9C0 ba33d2e1
	mov      r0, r4                   ; 0200D9C4 0400a0e1
	orr      r3, r3, #1               ; 0200D9C8 013083e3
	strh     r3, [r2, #0x3a]          ; 0200D9CC ba33c2e1
	ldrh     r3, [r2, #0x38]          ; 0200D9D0 b833d2e1
	and      r1, r3, r1               ; 0200D9D4 011003e0
	strh     r1, [r2, #0x38]          ; 0200D9D8 b813c2e1
	bl       OsRestoreIrq             ; 0200D9DC 49e6ffeb
	pop      {r3, r4, r5, pc}         ; 0200D9E0 3880bde8
	.word    0x0215E3A0          ; 0200D9E4
	.word    0x0000FFFE          ; 0200D9E8


Ipc_0200D9EC::
; General logic (not yet identified)
; arm at 0x0200D9EC, 0x54 bytes, class: ipc
; calls: Strlen_0200DF00
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200D9EC 38402de9
	mov      r5, #1                   ; 0200D9F0 0150a0e3
	mov      r4, r0                   ; 0200D9F4 0040a0e1
	mov      r0, r5                   ; 0200D9F8 0500a0e1
	bl       Strlen_0200DF00          ; 0200D9FC 3f0100eb
	ldr      r1, [pc, #0x34]          ; 0200DA00 34109fe5
	ldrh     r0, [r1, #0x38]          ; 0200DA04 b803d1e1
	tst      r0, #1                   ; 0200DA08 010010e3
	movne    r0, r5                   ; 0200DA0C 0500a011
	popne    {r3, r4, r5, pc}         ; 0200DA10 3880bd18
	ldrh     r3, [r1, #8]             ; 0200DA14 b830d1e1
	ldrh     r2, [r1, #0xa]           ; 0200DA18 ba20d1e1
	mov      r0, #0                   ; 0200DA1C 0000a0e3
	strh     r3, [r4]                 ; 0200DA20 b030c4e1
	strh     r2, [r4, #2]             ; 0200DA24 b220c4e1
	ldrh     r2, [r1, #0xc]           ; 0200DA28 bc20d1e1
	ldrh     r1, [r1, #0xe]           ; 0200DA2C be10d1e1
	strh     r2, [r4, #4]             ; 0200DA30 b420c4e1
	strh     r1, [r4, #6]             ; 0200DA34 b610c4e1
	pop      {r3, r4, r5, pc}         ; 0200DA38 3880bde8
	.word    0x0215E3A0          ; 0200DA3C


Ipc_0200DA40::
; Contains a loop
; arm at 0x0200DA40, 0x108 bytes, class: ipc
; calls: OsDisableIrq, Ipc_02009E58, OsRestoreIrq
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0200DA40 f8402de9
	ldr      ip, [pc, #0xf4]          ; 0200DA44 f4c09fe5
	mov      r5, #0                   ; 0200DA48 0050a0e3
	str      r2, [ip, #0x14]          ; 0200DA4C 14208ce5
	mov      r6, r1                   ; 0200DA50 0160a0e1
	strh     r5, [ip, #0x10]          ; 0200DA54 b051cce1
	strh     r6, [ip, #0x12]          ; 0200DA58 b261cce1
	mov      r4, r0                   ; 0200DA5C 0040a0e1
	strh     r3, [ip, #0x18]          ; 0200DA60 b831cce1
	cmp      r3, #0                   ; 0200DA64 000053e3
	bls      .loc_0200DA88            ; 0200DA68 0600009a
	mov      r1, r5                   ; 0200DA6C 0510a0e1
.loc_0200DA70:
	ldr      r0, [ip, #0x14]          ; 0200DA70 14009ce5
	add      r0, r0, r5, lsl #3       ; 0200DA74 850180e0
	add      r5, r5, #1               ; 0200DA78 015085e2
	strh     r1, [r0, #4]             ; 0200DA7C b410c0e1
	cmp      r5, r3                   ; 0200DA80 030055e1
	blo      .loc_0200DA70            ; 0200DA84 f9ffff3a
.loc_0200DA88:
	bl       OsDisableIrq             ; 0200DA88 19e6ffeb
	and      r1, r6, #0xff            ; 0200DA8C ff1006e2
	orr      r1, r1, #0x100           ; 0200DA90 011c81e3
	mov      r7, #0                   ; 0200DA94 0070a0e3
	mov      r5, #6                   ; 0200DA98 0650a0e3
	mov      r6, r0                   ; 0200DA9C 0060a0e1
	mov      r0, r5                   ; 0200DAA0 0500a0e1
	mov      r2, r7                   ; 0200DAA4 0720a0e1
	orr      r1, r1, #0x2000000       ; 0200DAA8 021481e3
	bl       Ipc_02009E58             ; 0200DAAC e9f0ffeb
	cmp      r0, #0                   ; 0200DAB0 000050e3
	blt      .loc_0200DAD4            ; 0200DAB4 060000ba
	orr      r1, r4, #0x10000         ; 0200DAB8 011884e3
	mov      r0, r5                   ; 0200DABC 0500a0e1
	mov      r2, r7                   ; 0200DAC0 0720a0e1
	orr      r1, r1, #0x1000000       ; 0200DAC4 011481e3
	bl       Ipc_02009E58             ; 0200DAC8 e2f0ffeb
	cmp      r0, #0                   ; 0200DACC 000050e3
	movge    r7, #1                   ; 0200DAD0 0170a0a3
.loc_0200DAD4:
	tst      r7, #0xff                ; 0200DAD4 ff0017e3
	bne      .loc_0200DB14            ; 0200DAD8 0d00001a
	mov      r0, r6                   ; 0200DADC 0600a0e1
	bl       OsRestoreIrq             ; 0200DAE0 08e6ffeb
	ldr      r0, [pc, #0x54]          ; 0200DAE4 54009fe5
	ldrh     r1, [r0, #0x38]          ; 0200DAE8 b813d0e1
	orr      r1, r1, #2               ; 0200DAEC 021081e3
	strh     r1, [r0, #0x38]          ; 0200DAF0 b813c0e1
	ldr      r3, [r0, #4]             ; 0200DAF4 043090e5
	cmp      r3, #0                   ; 0200DAF8 000053e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 0200DAFC f880bd08
	mov      r0, #1                   ; 0200DB00 0100a0e3
	mov      r1, #4                   ; 0200DB04 0410a0e3
	mov      r2, #0                   ; 0200DB08 0020a0e3
	blx      r3                       ; 0200DB0C 33ff2fe1
	pop      {r3, r4, r5, r6, r7, pc} ; 0200DB10 f880bde8
.loc_0200DB14:
	ldr      r2, [pc, #0x24]          ; 0200DB14 24209fe5
	ldr      r1, [pc, #0x24]          ; 0200DB18 24109fe5
	ldrh     r3, [r2, #0x3a]          ; 0200DB1C ba33d2e1
	mov      r0, r6                   ; 0200DB20 0600a0e1
	orr      r3, r3, #2               ; 0200DB24 023083e3
	strh     r3, [r2, #0x3a]          ; 0200DB28 ba33c2e1
	ldrh     r3, [r2, #0x38]          ; 0200DB2C b833d2e1
	and      r1, r3, r1               ; 0200DB30 011003e0
	strh     r1, [r2, #0x38]          ; 0200DB34 b813c2e1
	bl       OsRestoreIrq             ; 0200DB38 f2e5ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 0200DB3C f880bde8
	.word    0x0215E3A0          ; 0200DB40
	.word    0x0000FFFD          ; 0200DB44


Ipc_0200DB48::
; General logic (not yet identified)
; arm at 0x0200DB48, 0xA0 bytes, class: ipc
; calls: OsDisableIrq, Ipc_02009E58, OsRestoreIrq
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200DB48 38402de9
	bl       OsDisableIrq             ; 0200DB4C e8e5ffeb
	mov      r5, #0                   ; 0200DB50 0050a0e3
	mov      r4, r0                   ; 0200DB54 0040a0e1
	ldr      r1, [pc, #0x7c]          ; 0200DB58 7c109fe5
	mov      r2, r5                   ; 0200DB5C 0520a0e1
	mov      r0, #6                   ; 0200DB60 0600a0e3
	bl       Ipc_02009E58             ; 0200DB64 bbf0ffeb
	cmp      r0, #0                   ; 0200DB68 000050e3
	movge    r5, #1                   ; 0200DB6C 0150a0a3
	cmp      r5, #0                   ; 0200DB70 000055e3
	bne      .loc_0200DBB0            ; 0200DB74 0d00001a
	mov      r0, r4                   ; 0200DB78 0400a0e1
	bl       OsRestoreIrq             ; 0200DB7C e1e5ffeb
	ldr      r0, [pc, #0x58]          ; 0200DB80 58009fe5
	ldrh     r1, [r0, #0x38]          ; 0200DB84 b813d0e1
	orr      r1, r1, #4               ; 0200DB88 041081e3
	strh     r1, [r0, #0x38]          ; 0200DB8C b813c0e1
	ldr      r3, [r0, #4]             ; 0200DB90 043090e5
	cmp      r3, #0                   ; 0200DB94 000053e3
	popeq    {r3, r4, r5, pc}         ; 0200DB98 3880bd08
	mov      r0, #2                   ; 0200DB9C 0200a0e3
	mov      r1, #4                   ; 0200DBA0 0410a0e3
	mov      r2, #0                   ; 0200DBA4 0020a0e3
	blx      r3                       ; 0200DBA8 33ff2fe1
	pop      {r3, r4, r5, pc}         ; 0200DBAC 3880bde8
.loc_0200DBB0:
	ldr      r2, [pc, #0x28]          ; 0200DBB0 28209fe5
	ldr      r1, [pc, #0x28]          ; 0200DBB4 28109fe5
	ldrh     r3, [r2, #0x3a]          ; 0200DBB8 ba33d2e1
	mov      r0, r4                   ; 0200DBBC 0400a0e1
	orr      r3, r3, #4               ; 0200DBC0 043083e3
	strh     r3, [r2, #0x3a]          ; 0200DBC4 ba33c2e1
	ldrh     r3, [r2, #0x38]          ; 0200DBC8 b833d2e1
	and      r1, r3, r1               ; 0200DBCC 011003e0
	strh     r1, [r2, #0x38]          ; 0200DBD0 b813c2e1
	bl       OsRestoreIrq             ; 0200DBD4 cbe5ffeb
	pop      {r3, r4, r5, pc}         ; 0200DBD8 3880bde8
	.word    0x03000200          ; 0200DBDC
	.word    0x0215E3A0          ; 0200DBE0
	.word    0x0000FFFB          ; 0200DBE4


Thunk_0200DBE8::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200DBE8, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0200DBE8 04009fe5
	ldrh     r0, [r0, #0x10]          ; 0200DBEC b001d0e1
	bx       lr                       ; 0200DBF0 1eff2fe1
	.word    0x0215E3A0          ; 0200DBF4


Math_0200DBF8::
; Accesses hardware: Hardware divider/sqrt
; Uses multiply instructions
; Contains a loop
; arm at 0x0200DBF8, 0x1EC bytes, class: math
; calls: OsDisableIrq, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0200DBF8 f84f2de9
	mov      sb, r1                   ; 0200DBFC 0190a0e1
	mov      r8, r2                   ; 0200DC00 0280a0e1
	cmp      sb, #0x1000              ; 0200DC04 010a59e3
	cmplo    r8, #0x1000              ; 0200DC08 010a5833
	ldrhlo   r4, [sp, #0x2c]          ; 0200DC0C bc42dd31
	mov      r7, r3                   ; 0200DC10 0370a0e1
	mov      sl, r0                   ; 0200DC14 00a0a0e1
	cmplo    r4, #0x1000              ; 0200DC18 010a5433
	ldrhlo   r3, [sp, #0x30]          ; 0200DC1C b033dd31
	cmplo    r3, #0x1000              ; 0200DC20 010a5333
	movhs    r0, #1                   ; 0200DC24 0100a023
	pophs    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0200DC28 f88fbd28
	cmp      r7, #0x100               ; 0200DC2C 010c57e3
	ldrhlo   r2, [sp, #0x34]          ; 0200DC30 b423dd31
	cmplo    r2, #0x100               ; 0200DC34 010c5233
	ldrhlo   r1, [sp, #0x28]          ; 0200DC38 b812dd31
	cmplo    r1, #0xc0                ; 0200DC3C c0005133
	ldrhlo   r0, [sp, #0x38]          ; 0200DC40 b803dd31
	cmplo    r0, #0xc0                ; 0200DC44 c0005033
	movhs    r0, #1                   ; 0200DC48 0100a023
	pophs    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0200DC4C f88fbd28
	cmp      r7, r2                   ; 0200DC50 020057e1
	cmpne    r1, r0                   ; 0200DC54 00005111
	cmpne    sb, r4                   ; 0200DC58 04005911
	cmpne    r8, r3                   ; 0200DC5C 03005811
	moveq    r0, #1                   ; 0200DC60 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0200DC64 f88fbd08
	bl       OsDisableIrq             ; 0200DC68 a1e5ffeb
	ldrh     lr, [sp, #0x2c]          ; 0200DC6C bce2dde1
	ldrh     ip, [sp, #0x34]          ; 0200DC70 b4c3dde1
	; HW: Hardware divider/sqrt
	ldr      r3, [pc, #0x160]         ; 0200DC74 60319fe5
	sub      r1, sb, lr               ; 0200DC78 0e1049e0
	mov      r2, #0                   ; 0200DC7C 0020a0e3
	; HW: Hardware divider/sqrt
	strh     r2, [r3]                 ; 0200DC80 b020c3e1
	lsl      r1, r1, #8               ; 0200DC84 0114a0e1
	; HW: Hardware divider/sqrt
	str      r1, [r3, #0x10]          ; 0200DC88 101083e5
	sub      r2, r7, ip               ; 0200DC8C 0c2047e0
	ldrh     r4, [sp, #0x38]          ; 0200DC90 b843dde1
	ldrh     r5, [sp, #0x28]          ; 0200DC94 b852dde1
	; HW: Hardware divider/sqrt
	str      r2, [r3, #0x18]          ; 0200DC98 182083e5
	mov      r1, #0                   ; 0200DC9C 0010a0e3
	sub      r2, r5, r4               ; 0200DCA0 042045e0
	ldrh     r6, [sp, #0x30]          ; 0200DCA4 b063dde1
	; HW: Hardware divider/sqrt
	str      r1, [r3, #0x1c]          ; 0200DCA8 1c1083e5
	str      r2, [sp]                 ; 0200DCAC 00208de5
	sub      r1, r8, r6               ; 0200DCB0 061048e0
.loc_0200DCB4:
	; HW: Hardware divider/sqrt
	ldrh     r2, [r3]                 ; 0200DCB4 b020d3e1
	tst      r2, #0x8000              ; 0200DCB8 020912e3
	bne      .loc_0200DCB4            ; 0200DCBC fcffff1a
	lsl      fp, r1, #8               ; 0200DCC0 01b4a0e1
	; HW: Hardware divider/sqrt
	ldr      r1, [pc, #0x114]         ; 0200DCC4 14119fe5
	; HW: Hardware divider/sqrt
	ldr      r2, [r1]                 ; 0200DCC8 002091e5
	mov      r1, #0                   ; 0200DCCC 0010a0e3
	; HW: Hardware divider/sqrt
	strh     r1, [r3]                 ; 0200DCD0 b010c3e1
	; HW: Hardware divider/sqrt
	ldr      r1, [pc, #0x104]         ; 0200DCD4 04119fe5
	cmp      r2, #0x8000              ; 0200DCD8 020952e3
	; HW: Hardware divider/sqrt
	str      fp, [r1, #-0x10]         ; 0200DCDC 10b001e5
	sub      r3, r1, #8               ; 0200DCE0 083041e2
	ldr      r1, [sp]                 ; 0200DCE4 00109de5
	mov      fp, #0                   ; 0200DCE8 00b0a0e3
	stm      r3, {r1, fp}             ; 0200DCEC 020883e8
	bge      .loc_0200DD04            ; 0200DCF0 030000aa
	mov      r1, fp                   ; 0200DCF4 0b10a0e1
	sub      r1, r1, #0x8000          ; 0200DCF8 021941e2
	cmp      r2, r1                   ; 0200DCFC 010052e1
	bge      .loc_0200DD10            ; 0200DD00 020000aa
.loc_0200DD04:
	bl       OsRestoreIrq             ; 0200DD04 7fe5ffeb
	mov      r0, #1                   ; 0200DD08 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0200DD0C f88fbde8
.loc_0200DD10:
	strh     r2, [sl, #4]             ; 0200DD10 b420cae1
	ldrsh    r2, [sl, #4]             ; 0200DD14 f420dae1
	add      r1, r7, ip               ; 0200DD18 0c1087e0
	add      r3, sb, lr               ; 0200DD1C 0e3089e0
	mul      r1, r2, r1               ; 0200DD20 920101e0
	rsb      r1, r1, r3, lsl #8       ; 0200DD24 031461e0
	lsl      r1, r1, #9               ; 0200DD28 8114a0e1
	asr      r2, r1, #0x10            ; 0200DD2C 4128a0e1
	cmp      r2, #0x8000              ; 0200DD30 020952e3
	bge      .loc_0200DD48            ; 0200DD34 030000aa
	mov      r1, fp                   ; 0200DD38 0b10a0e1
	sub      r1, r1, #0x8000          ; 0200DD3C 021941e2
	cmp      r2, r1                   ; 0200DD40 010052e1
	bge      .loc_0200DD54            ; 0200DD44 020000aa
.loc_0200DD48:
	bl       OsRestoreIrq             ; 0200DD48 6ee5ffeb
	mov      r0, #1                   ; 0200DD4C 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0200DD50 f88fbde8
.loc_0200DD54:
	; HW: Hardware divider/sqrt
	ldr      r1, [pc, #0x84]          ; 0200DD54 84109fe5
	strh     r2, [sl]                 ; 0200DD58 b020cae1
	sub      r2, r1, #0x20            ; 0200DD5C 202041e2
.loc_0200DD60:
	ldrh     r1, [r2]                 ; 0200DD60 b010d2e1
	tst      r1, #0x8000              ; 0200DD64 020911e3
	bne      .loc_0200DD60            ; 0200DD68 fcffff1a
	; HW: Hardware divider/sqrt
	ldr      r1, [pc, #0x6c]          ; 0200DD6C 6c109fe5
	; HW: Hardware divider/sqrt
	ldr      r7, [r1]                 ; 0200DD70 007091e5
	bl       OsRestoreIrq             ; 0200DD74 63e5ffeb
	cmp      r7, #0x8000              ; 0200DD78 020957e3
	bge      .loc_0200DD90            ; 0200DD7C 030000aa
	mov      r1, #0x8000              ; 0200DD80 0219a0e3
	rsb      r1, r1, #0               ; 0200DD84 001061e2
	cmp      r7, r1                   ; 0200DD88 010057e1
	bge      .loc_0200DD98            ; 0200DD8C 010000aa
.loc_0200DD90:
	mov      r0, #1                   ; 0200DD90 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0200DD94 f88fbde8
.loc_0200DD98:
	strh     r7, [sl, #6]             ; 0200DD98 b670cae1
	ldrsh    r2, [sl, #6]             ; 0200DD9C f620dae1
	add      r0, r5, r4               ; 0200DDA0 040085e0
	add      r3, r8, r6               ; 0200DDA4 063088e0
	mul      r0, r2, r0               ; 0200DDA8 920000e0
	rsb      r0, r0, r3, lsl #8       ; 0200DDAC 030460e0
	lsl      r0, r0, #9               ; 0200DDB0 8004a0e1
	asr      r0, r0, #0x10            ; 0200DDB4 4008a0e1
	cmp      r0, #0x8000              ; 0200DDB8 020950e3
	bge      .loc_0200DDC8            ; 0200DDBC 010000aa
	cmp      r0, r1                   ; 0200DDC0 010050e1
	bge      .loc_0200DDD0            ; 0200DDC4 010000aa
.loc_0200DDC8:
	mov      r0, #1                   ; 0200DDC8 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0200DDCC f88fbde8
.loc_0200DDD0:
	strh     r0, [sl, #2]             ; 0200DDD0 b200cae1
	mov      r0, #0                   ; 0200DDD4 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0200DDD8 f88fbde8
	; HW: Hardware divider/sqrt
	.word    0x04000280          ; 0200DDDC
	; HW: Hardware divider/sqrt
	.word    0x040002A0          ; 0200DDE0


Sub_0200DDE4::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0200DDE4, 0x11C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0200DDE4 70402de9
	ldr      r2, [pc, #0x108]         ; 0200DDE8 08219fe5
	ldrh     r2, [r2, #0x34]          ; 0200DDEC b423d2e1
	cmp      r2, #0                   ; 0200DDF0 000052e3
	bne      .loc_0200DE1C            ; 0200DDF4 0800001a
	ldrh     r4, [r1]                 ; 0200DDF8 b040d1e1
	ldrh     r3, [r1, #2]             ; 0200DDFC b230d1e1
	ldrh     r2, [r1, #4]             ; 0200DE00 b420d1e1
	ldrh     r1, [r1, #6]             ; 0200DE04 b610d1e1
	strh     r3, [r0, #2]             ; 0200DE08 b230c0e1
	strh     r2, [r0, #4]             ; 0200DE0C b420c0e1
	strh     r1, [r0, #6]             ; 0200DE10 b610c0e1
	strh     r4, [r0]                 ; 0200DE14 b040c0e1
	pop      {r4, r5, r6, pc}         ; 0200DE18 7080bde8
.loc_0200DE1C:
	ldrh     r4, [r1, #4]             ; 0200DE1C b440d1e1
	ldrh     r3, [r1, #6]             ; 0200DE20 b630d1e1
	ldr      r2, [pc, #0xd0]          ; 0200DE24 d0209fe5
	cmp      r4, #0                   ; 0200DE28 000054e3
	moveq    r1, #0                   ; 0200DE2C 0010a003
	strh     r3, [r0, #6]             ; 0200DE30 b630c0e1
	strheq   r1, [r0]                 ; 0200DE34 b010c001
	strheq   r1, [r0, #2]             ; 0200DE38 b210c001
	strh     r4, [r0, #4]             ; 0200DE3C b440c0e1
	popeq    {r4, r5, r6, pc}         ; 0200DE40 7080bd08
	ldrh     r4, [r1]                 ; 0200DE44 b040d1e1
	ldr      r3, [r2]                 ; 0200DE48 003092e5
	ldr      lr, [r2, #8]             ; 0200DE4C 08e092e5
	lsl      r4, r4, #2               ; 0200DE50 0441a0e1
	subs     ip, r4, r3               ; 0200DE54 03c054e0
	asr      r3, r3, #0x1f            ; 0200DE58 c33fa0e1
	rsc      r3, r3, r4, asr #31      ; 0200DE5C c43fe3e0
	umull    r6, r5, lr, ip           ; 0200DE60 9e6c85e0
	mla      r5, lr, r3, r5           ; 0200DE64 9e5325e0
	asr      r3, lr, #0x1f            ; 0200DE68 ce3fa0e1
	mla      r5, r3, ip, r5           ; 0200DE6C 935c25e0
	lsr      r3, r6, #0x16            ; 0200DE70 263ba0e1
	orr      r3, r3, r5, lsl #10      ; 0200DE74 053583e1
	strh     r3, [r0]                 ; 0200DE78 b030c0e1
	ldrsh    r3, [r0]                 ; 0200DE7C f030d0e1
	cmp      r3, #0                   ; 0200DE80 000053e3
	movlt    r3, #0                   ; 0200DE84 0030a0b3
	strhlt   r3, [r0]                 ; 0200DE88 b030c0b1
	blt      .loc_0200DE9C            ; 0200DE8C 020000ba
	cmp      r3, #0xff                ; 0200DE90 ff0053e3
	movgt    r3, #0xff                ; 0200DE94 ff30a0c3
	strhgt   r3, [r0]                 ; 0200DE98 b030c0c1
.loc_0200DE9C:
	ldrh     r3, [r1, #2]             ; 0200DE9C b230d1e1
	ldr      r1, [r2, #0xc]           ; 0200DEA0 0c1092e5
	ldr      ip, [r2, #0x14]          ; 0200DEA4 14c092e5
	lsl      r2, r3, #2               ; 0200DEA8 0321a0e1
	subs     r3, r2, r1               ; 0200DEAC 013052e0
	asr      r1, r1, #0x1f            ; 0200DEB0 c11fa0e1
	rsc      r1, r1, r2, asr #31      ; 0200DEB4 c21fe1e0
	umull    r4, lr, ip, r3           ; 0200DEB8 9c438ee0
	mla      lr, ip, r1, lr           ; 0200DEBC 9ce12ee0
	asr      r1, ip, #0x1f            ; 0200DEC0 cc1fa0e1
	mla      lr, r1, r3, lr           ; 0200DEC4 91e32ee0
	lsr      r1, r4, #0x16            ; 0200DEC8 241ba0e1
	orr      r1, r1, lr, lsl #10      ; 0200DECC 0e1581e1
	strh     r1, [r0, #2]             ; 0200DED0 b210c0e1
	ldrsh    r1, [r0, #2]             ; 0200DED4 f210d0e1
	cmp      r1, #0                   ; 0200DED8 000051e3
	movlt    r1, #0                   ; 0200DEDC 0010a0b3
	strhlt   r1, [r0, #2]             ; 0200DEE0 b210c0b1
	poplt    {r4, r5, r6, pc}         ; 0200DEE4 7080bdb8
	cmp      r1, #0xbf                ; 0200DEE8 bf0051e3
	movgt    r1, #0xbf                ; 0200DEEC bf10a0c3
	strhgt   r1, [r0, #2]             ; 0200DEF0 b210c0c1
	pop      {r4, r5, r6, pc}         ; 0200DEF4 7080bde8
	.word    0x0215E3A0          ; 0200DEF8
	.word    0x0215E3BC          ; 0200DEFC


Strlen_0200DF00::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0200DF00, 0x18 bytes, class: strlen
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 0200DF00 0c109fe5
.loc_0200DF04:
	ldrh     r2, [r1, #0x3a]          ; 0200DF04 ba23d1e1
	tst      r2, r0                   ; 0200DF08 000012e1
	bne      .loc_0200DF04            ; 0200DF0C fcffff1a
	bx       lr                       ; 0200DF10 1eff2fe1
	.word    0x0215E3A0          ; 0200DF14


Sub_0200DF18::
; Leaf function (calls nothing)
; arm at 0x0200DF18, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 0200DF18 08109fe5
	ldrh     r1, [r1, #0x38]          ; 0200DF1C b813d1e1
	and      r0, r1, r0               ; 0200DF20 000001e0
	bx       lr                       ; 0200DF24 1eff2fe1
	.word    0x0215E3A0          ; 0200DF28


Irq_0200DF2C::
; Accesses hardware: IME/IE/IF interrupt regs
; Contains a loop
; arm at 0x0200DF2C, 0x84 bytes, class: irq
; calls: Thunk_02007358, Thunk_0200734C, Ipc_02009ED0
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0200DF2C 70402de9
	ldr      r4, [pc, #0x6c]          ; 0200DF30 6c409fe5
	ldr      r0, [r4]                 ; 0200DF34 000094e5
	cmp      r0, #0                   ; 0200DF38 000050e3
	popeq    {r4, r5, r6, pc}         ; 0200DF3C 7080bd08
	; HW: IME/IE/IF interrupt regs
	ldr      r6, [pc, #0x60]          ; 0200DF40 60609fe5
	; ptr 0x02146158
	ldr      r5, [pc, #0x60]          ; 0200DF44 60509fe5
.loc_0200DF48:
	ldr      r0, [r5]                 ; 0200DF48 000095e5
	tst      r0, #2                   ; 0200DF4C 020010e3
	beq      .loc_0200DF60            ; 0200DF50 0200000a
	bl       Thunk_02007358           ; 0200DF54 ffe4ffeb
	cmp      r0, #0x12                ; 0200DF58 120050e3
	beq      .loc_0200DF90            ; 0200DF5C 0b00000a
.loc_0200DF60:
	ldr      r0, [r5]                 ; 0200DF60 000095e5
	tst      r0, #4                   ; 0200DF64 040010e3
	beq      .loc_0200DF78            ; 0200DF68 0200000a
	bl       Thunk_0200734C           ; 0200DF6C f6e4ffeb
	cmp      r0, #0x80                ; 0200DF70 800050e3
	beq      .loc_0200DF90            ; 0200DF74 0500000a
.loc_0200DF78:
	ldr      r0, [r5]                 ; 0200DF78 000095e5
	tst      r0, #8                   ; 0200DF7C 080010e3
	beq      .loc_0200DF94            ; 0200DF80 0300000a
	; HW: IME/IE/IF interrupt regs
	ldrh     r0, [r6]                 ; 0200DF84 b000d6e1
	cmp      r0, #0                   ; 0200DF88 000050e3
	bne      .loc_0200DF94            ; 0200DF8C 0000001a
.loc_0200DF90:
	bl       Ipc_02009ED0             ; 0200DF90 ceefffeb
.loc_0200DF94:
	ldr      r0, [r4]                 ; 0200DF94 000094e5
	cmp      r0, #0                   ; 0200DF98 000050e3
	bne      .loc_0200DF48            ; 0200DF9C e9ffff1a
	pop      {r4, r5, r6, pc}         ; 0200DFA0 7080bde8
	.word    0x0215E408          ; 0200DFA4
	; HW: IME/IE/IF interrupt regs
	.word    0x04000208          ; 0200DFA8
	.word    0x02146158          ; 0200DFAC


Thunk_0200DFB0::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200DFB0, 0xC bytes
; called from 0 known site(s)
	.arm
	cmp      r1, #0                   ; 0200DFB0 000051e3
	strne    r0, [r1]                 ; 0200DFB4 00008115
	bx       lr                       ; 0200DFB8 1eff2fe1


Sub_0200DFBC::
; Leaf function (calls nothing)
; arm at 0x0200DFBC, 0x30 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0200DFBC 08402de9
	ldr      r2, [pc, #0x20]          ; 0200DFC0 20209fe5
	mov      r3, #0                   ; 0200DFC4 0030a0e3
	ldr      ip, [r2, #0x30]          ; 0200DFC8 30c092e5
	ldr      r1, [r2, #0x34]          ; 0200DFCC 341092e5
	cmp      ip, #0                   ; 0200DFD0 00005ce3
	str      r3, [r2, #0x2c]          ; 0200DFD4 2c3082e5
	popeq    {r3, pc}                 ; 0200DFD8 0880bd08
	str      r3, [r2, #0x30]          ; 0200DFDC 303082e5
	blx      ip                       ; 0200DFE0 3cff2fe1
	pop      {r3, pc}                 ; 0200DFE4 0880bde8
	.word    0x0215E3DC          ; 0200DFE8


Memcpy_0200DFEC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0200DFEC, 0x34 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	stmdb    sp!, {r3}                ; 0200DFEC 08002de9
	sub      sp, sp, #4               ; 0200DFF0 04d04de2
	ldr      r2, [pc, #0x20]          ; 0200DFF4 20209fe5
	ldr      r0, [r2]                 ; 0200DFF8 000092e5
	str      r0, [sp]                 ; 0200DFFC 00008de5
.loc_0200E000:
	ldr      r1, [r2]                 ; 0200E000 001092e5
	ldr      r0, [sp]                 ; 0200E004 00009de5
	cmp      r0, r1                   ; 0200E008 010050e1
	beq      .loc_0200E000            ; 0200E00C fbffff0a
	add      sp, sp, #4               ; 0200E010 04d08de2
	ldm      sp!, {r3}                ; 0200E014 0800bde8
	bx       lr                       ; 0200E018 1eff2fe1
	.word    0x02FFFC3C          ; 0200E01C


Timing_0200E020::
; Contains a loop
; arm at 0x0200E020, 0x94 bytes, class: timing
; calls: Thunk_02009CE0, Sub_02009E34, BiosWaitbyloop_0200068A, Sub_02009DE8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0200E020 70402de9
	ldr      r0, [pc, #0x7c]          ; 0200E024 7c009fe5
	ldrh     r1, [r0]                 ; 0200E028 b010d0e1
	cmp      r1, #0                   ; 0200E02C 000051e3
	popne    {r4, r5, r6, pc}         ; 0200E030 7080bd18
	mov      r4, #1                   ; 0200E034 0140a0e3
	strh     r4, [r0]                 ; 0200E038 b040c0e1
	mov      r1, #0                   ; 0200E03C 0010a0e3
	str      r1, [r0, #0x2c]          ; 0200E040 2c1080e5
	str      r1, [r0, #0x30]          ; 0200E044 301080e5
	bl       Thunk_02009CE0           ; 0200E048 24efffeb
	mov      r1, r4                   ; 0200E04C 0410a0e1
	mov      r0, #8                   ; 0200E050 0800a0e3
	bl       Sub_02009E34             ; 0200E054 76efffeb
	cmp      r0, #0                   ; 0200E058 000050e3
	bne      .loc_0200E084            ; 0200E05C 0800001a
	mov      r6, #0x64                ; 0200E060 6460a0e3
	mov      r5, #8                   ; 0200E064 0850a0e3
.loc_0200E068:
	mov      r0, r6                   ; 0200E068 0600a0e1
	blx      BiosWaitbyloop_0200068A  ; 0200E06C 85c9fffb
	mov      r0, r5                   ; 0200E070 0500a0e1
	mov      r1, r4                   ; 0200E074 0410a0e1
	bl       Sub_02009E34             ; 0200E078 6defffeb
	cmp      r0, #0                   ; 0200E07C 000050e3
	beq      .loc_0200E068            ; 0200E080 f8ffff0a
.loc_0200E084:
	; func pointer
	ldr      r1, [pc, #0x20]          ; 0200E084 20109fe5
	mov      r0, #8                   ; 0200E088 0800a0e3
	bl       Sub_02009DE8             ; 0200E08C 55efffeb
	ldr      r1, [pc, #0x18]          ; 0200E090 18109fe5
	ldr      r0, [pc, #0xc]           ; 0200E094 0c009fe5
	ldr      r1, [r1]                 ; 0200E098 001091e5
	str      r1, [r0, #8]             ; 0200E09C 081080e5
	str      r1, [r0, #4]             ; 0200E0A0 041080e5
	pop      {r4, r5, r6, pc}         ; 0200E0A4 7080bde8
	.word    0x0215E3DC          ; 0200E0A8
	; func pointer -> Sub_0200E0B4
	.word    0x0200E0B4          ; 0200E0AC
	.word    0x02FFFC3C          ; 0200E0B0


Sub_0200E0B4::
; Contains a loop
; arm at 0x0200E0B4, 0x88 bytes
; calls: Sub_0200DFBC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0200E0B4 08402de9
	and      r0, r1, #0x7f00          ; 0200E0B8 7f0c01e2
	lsl      r3, r0, #8               ; 0200E0BC 0034a0e1
	and      r0, r1, #0xff            ; 0200E0C0 ff0001e2
	cmp      r2, #0                   ; 0200E0C4 000052e3
	lsr      r1, r3, #0x10            ; 0200E0C8 2318a0e1
	beq      .loc_0200E0E8            ; 0200E0CC 0500000a
	cmp      r1, #0x61                ; 0200E0D0 610051e3
	cmpne    r1, #0x62                ; 0200E0D4 62005113
	moveq    r0, #1                   ; 0200E0D8 0100a003
	movne    r0, #2                   ; 0200E0DC 0200a013
	bl       Sub_0200DFBC             ; 0200E0E0 b5ffffeb
	pop      {r3, pc}                 ; 0200E0E4 0880bde8
.loc_0200E0E8:
	sub      r1, r1, #0x60            ; 0200E0E8 601041e2
	cmp      r1, #3                   ; 0200E0EC 030051e3
	addls    pc, pc, r1, lsl #2       ; 0200E0F0 01f18f90
	b        .loc_0200E130            ; 0200E0F4 0d0000ea
.loc_0200E0F8:
	b        .loc_0200E120            ; 0200E0F8 080000ea
.loc_0200E0FC:
	b        .loc_0200E108            ; 0200E0FC 010000ea
.loc_0200E100:
	b        .loc_0200E130            ; 0200E100 0a0000ea
.loc_0200E104:
	b        .loc_0200E124            ; 0200E104 060000ea
.loc_0200E108:
	ldr      r1, [pc, #0x28]          ; 0200E108 28109fe5
	ldr      r1, [r1, #0x38]          ; 0200E10C 381091e5
	cmp      r1, #0                   ; 0200E110 000051e3
	strhne   r0, [r1]                 ; 0200E114 b000c111
.loc_0200E118:
	mov      r0, #0                   ; 0200E118 0000a0e3
	b        .loc_0200E130            ; 0200E11C 030000ea
.loc_0200E120:
	b        .loc_0200E118            ; 0200E120 fcffffea
.loc_0200E124:
	ldr      r1, [pc, #0xc]           ; 0200E124 0c109fe5
	mov      r2, #1                   ; 0200E128 0120a0e3
	str      r2, [r1, #0xc]           ; 0200E12C 0c2081e5
.loc_0200E130:
	bl       Sub_0200DFBC             ; 0200E130 a1ffffeb
	pop      {r3, pc}                 ; 0200E134 0880bde8
	.word    0x0215E3DC          ; 0200E138


Ipc_0200E13C::
; Contains a loop
; arm at 0x0200E13C, 0x84 bytes, class: ipc
; calls: OsDisableIrq, OsRestoreIrq, Ipc_0200E610
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0200E13C f0412de9
	mov      r8, r0                   ; 0200E140 0080a0e1
	mov      r7, r1                   ; 0200E144 0170a0e1
	mov      r6, r2                   ; 0200E148 0260a0e1
	mov      r5, r3                   ; 0200E14C 0350a0e1
	bl       OsDisableIrq             ; 0200E150 67e4ffeb
	ldr      r1, [pc, #0x60]          ; 0200E154 60109fe5
	mov      r4, r0                   ; 0200E158 0040a0e1
	ldr      r2, [r1, #0x2c]          ; 0200E15C 2c2091e5
	cmp      r2, #0                   ; 0200E160 000052e3
	beq      .loc_0200E174            ; 0200E164 0200000a
	bl       OsRestoreIrq             ; 0200E168 66e4ffeb
	mov      r0, #1                   ; 0200E16C 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0200E170 f081bde8
.loc_0200E174:
	mov      r0, #1                   ; 0200E174 0100a0e3
	str      r0, [r1, #0x2c]          ; 0200E178 2c0081e5
	str      r6, [r1, #0x38]          ; 0200E17C 386081e5
	ldr      r0, [sp, #0x18]          ; 0200E180 18009de5
	str      r5, [r1, #0x30]          ; 0200E184 305081e5
	str      r0, [r1, #0x34]          ; 0200E188 340081e5
	cmp      r7, #0                   ; 0200E18C 000057e3
	mov      r5, #0                   ; 0200E190 0050a0e3
	ble      .loc_0200E1AC            ; 0200E194 040000da
.loc_0200E198:
	ldr      r0, [r8, r5, lsl #2]     ; 0200E198 050198e7
	bl       Ipc_0200E610             ; 0200E19C 1b0100eb
	add      r5, r5, #1               ; 0200E1A0 015085e2
	cmp      r5, r7                   ; 0200E1A4 070055e1
	blt      .loc_0200E198            ; 0200E1A8 faffffba
.loc_0200E1AC:
	mov      r0, r4                   ; 0200E1AC 0400a0e1
	bl       OsRestoreIrq             ; 0200E1B0 54e4ffeb
	mov      r0, #0                   ; 0200E1B4 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0200E1B8 f081bde8
	.word    0x0215E3DC          ; 0200E1BC


Ipc_0200E1C0::
; Contains a loop
; arm at 0x0200E1C0, 0xB4 bytes, class: ipc
; calls: Ipc_0200E13C, Sub_02007370
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0200E1C0 f84f2de9
	sub      sp, sp, #8               ; 0200E1C4 08d04de2
	mov      r8, #0x10000             ; 0200E1C8 0188a0e3
	mov      r4, #0                   ; 0200E1CC 0040a0e3
	ldr      r5, [pc, #0xa4]          ; 0200E1D0 a4509fe5
	; func pointer
	ldr      r6, [pc, #0xa4]          ; 0200E1D4 a4609fe5
	mov      sl, r0                   ; 0200E1D8 00a0a0e1
	mov      sb, r1                   ; 0200E1DC 0190a0e1
	rsb      r8, r8, #0               ; 0200E1E0 008068e2
	add      r7, sp, #4               ; 0200E1E4 04708de2
	mov      fp, r4                   ; 0200E1E8 04b0a0e1
.loc_0200E1EC:
	str      r8, [sp, #4]             ; 0200E1EC 04808de5
	mov      r0, sl                   ; 0200E1F0 0a00a0e1
	mov      r1, sb                   ; 0200E1F4 0910a0e1
	mov      r2, fp                   ; 0200E1F8 0b20a0e1
	mov      r3, r6                   ; 0200E1FC 0630a0e1
	str      r7, [sp]                 ; 0200E200 00708de5
	bl       Ipc_0200E13C             ; 0200E204 ccffffeb
	cmp      r0, #0                   ; 0200E208 000050e3
	beq      .loc_0200E238            ; 0200E20C 0900000a
.loc_0200E210:
	mov      r0, r5                   ; 0200E210 0500a0e1
	bl       Sub_02007370             ; 0200E214 55e4ffeb
	mov      r0, sl                   ; 0200E218 0a00a0e1
	mov      r1, sb                   ; 0200E21C 0910a0e1
	str      r7, [sp]                 ; 0200E220 00708de5
	mov      r2, r4                   ; 0200E224 0420a0e1
	mov      r3, r6                   ; 0200E228 0630a0e1
	bl       Ipc_0200E13C             ; 0200E22C c2ffffeb
	cmp      r0, #0                   ; 0200E230 000050e3
	bne      .loc_0200E210            ; 0200E234 f5ffff1a
.loc_0200E238:
	ldr      r0, [sp, #4]             ; 0200E238 04009de5
	cmp      r0, r8                   ; 0200E23C 080050e1
	bne      .loc_0200E258            ; 0200E240 0400001a
.loc_0200E244:
	mov      r0, r5                   ; 0200E244 0500a0e1
	bl       Sub_02007370             ; 0200E248 48e4ffeb
	ldr      r0, [sp, #4]             ; 0200E24C 04009de5
	cmp      r0, r8                   ; 0200E250 080050e1
	beq      .loc_0200E244            ; 0200E254 faffff0a
.loc_0200E258:
	ldr      r0, [sp, #4]             ; 0200E258 04009de5
	cmp      r0, #0                   ; 0200E25C 000050e3
	addeq    sp, sp, #8               ; 0200E260 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0200E264 f88fbd08
	mov      r0, r5                   ; 0200E268 0500a0e1
	bl       Sub_02007370             ; 0200E26C 3fe4ffeb
	b        .loc_0200E1EC            ; 0200E270 ddffffea


Sub_0200E274::
; General logic (not yet identified)
; arm at 0x0200E274, 0x10 bytes
; called from 0 known site(s)
	.arm
	add      sp, sp, #8               ; 0200E274 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0200E278 f88fbde8
	.word    0x00051D23          ; 0200E27C
	; func pointer -> Thunk_0200DFB0
	.word    0x0200DFB0          ; 0200E280


Power_0200E284::
; Contains a loop
; arm at 0x0200E284, 0x8C bytes, class: power
; calls: Ipc_0200E1C0, Power_0200E9BC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0200E284 f0412de9
	sub      sp, sp, #8               ; 0200E288 08d04de2
	ldr      r2, [pc, #0x74]          ; 0200E28C 74209fe5
	mov      r8, r0                   ; 0200E290 0080a0e1
	mov      r6, r1                   ; 0200E294 0160a0e1
	add      r0, sp, #0               ; 0200E298 00008de2
	mov      r1, #1                   ; 0200E29C 0110a0e3
	str      r2, [sp]                 ; 0200E2A0 00208de5
	bl       Ipc_0200E1C0             ; 0200E2A4 c5ffffeb
	mov      r5, #0                   ; 0200E2A8 0050a0e3
	mov      r4, #2                   ; 0200E2AC 0240a0e3
	mov      r7, #1                   ; 0200E2B0 0170a0e3
.loc_0200E2B4:
	mov      r0, r5                   ; 0200E2B4 0500a0e1
	mov      r1, r4                   ; 0200E2B8 0410a0e1
	mov      r2, r5                   ; 0200E2BC 0520a0e1
	mov      r3, r7                   ; 0200E2C0 0730a0e1
	bl       Power_0200E9BC           ; 0200E2C4 bc0100eb
	cmp      r0, #1                   ; 0200E2C8 010050e3
	bne      .loc_0200E2B4            ; 0200E2CC f8ffff1a
	and      r0, r8, #0xff            ; 0200E2D0 ff0008e2
	orr      r3, r0, #0x6200          ; 0200E2D4 623c80e3
	orr      r3, r3, #0x2000000       ; 0200E2D8 023483e3
	ldr      r1, [pc, #0x28]          ; 0200E2DC 28109fe5
	lsl      r0, r6, #0x10            ; 0200E2E0 0608a0e1
	orr      r2, r1, r0, lsr #16      ; 0200E2E4 202881e1
	add      r0, sp, #0               ; 0200E2E8 00008de2
	mov      r1, r4                   ; 0200E2EC 0410a0e1
	str      r3, [sp]                 ; 0200E2F0 00308de5
	str      r2, [sp, #4]             ; 0200E2F4 04208de5
	bl       Ipc_0200E1C0             ; 0200E2F8 b0ffffeb
	mov      r0, r5                   ; 0200E2FC 0500a0e1
	add      sp, sp, #8               ; 0200E300 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0200E304 f081bde8
	.word    0x03006000          ; 0200E308
	.word    0x01010000          ; 0200E30C


Ipc_0200E310::
; General logic (not yet identified)
; arm at 0x0200E310, 0x48 bytes, class: ipc
; calls: Ipc_0200E13C
; called from 4 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 0200E310 00402de9
	sub      sp, sp, #0xc             ; 0200E314 0cd04de2
	and      r0, r0, #0xff            ; 0200E318 ff0000e2
	orr      lr, r0, #0x6100          ; 0200E31C 61ec80e3
	lsl      r0, r1, #0x10            ; 0200E320 0108a0e1
	ldr      r1, [pc, #0x28]          ; 0200E324 28109fe5
	orr      lr, lr, #0x2000000       ; 0200E328 02e48ee3
	orr      r1, r1, r0, lsr #16      ; 0200E32C 201881e1
	str      r1, [sp, #8]             ; 0200E330 08108de5
	ldr      ip, [sp, #0x10]          ; 0200E334 10c09de5
	str      lr, [sp, #4]             ; 0200E338 04e08de5
	add      r0, sp, #4               ; 0200E33C 04008de2
	mov      r1, #2                   ; 0200E340 0210a0e3
	str      ip, [sp]                 ; 0200E344 00c08de5
	bl       Ipc_0200E13C             ; 0200E348 7bffffeb
	add      sp, sp, #0xc             ; 0200E34C 0cd08de2
	ldm      sp!, {pc}                ; 0200E350 0080bde8
	.word    0x01010000          ; 0200E354


Irq_0200E358::
; General logic (not yet identified)
; arm at 0x0200E358, 0x38 bytes, class: irq
; calls: Ipc_0200E310, Irq_0200DF2C
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 0200E358 08402de9
	sub      sp, sp, #8               ; 0200E35C 08d04de2
	; func pointer
	ldr      r3, [pc, #0x24]          ; 0200E360 24309fe5
	add      ip, sp, #4               ; 0200E364 04c08de2
	str      ip, [sp]                 ; 0200E368 00c08de5
	bl       Ipc_0200E310             ; 0200E36C e7ffffeb
	cmp      r0, #0                   ; 0200E370 000050e3
	addne    sp, sp, #8               ; 0200E374 08d08d12
	popne    {r3, pc}                 ; 0200E378 0880bd18
	bl       Irq_0200DF2C             ; 0200E37C eafeffeb
	ldr      r0, [sp, #4]             ; 0200E380 04009de5
	add      sp, sp, #8               ; 0200E384 08d08de2
	pop      {r3, pc}                 ; 0200E388 0880bde8
	; func pointer -> Thunk_0200DFB0
	.word    0x0200DFB0          ; 0200E38C


Ipc_0200E390::
; General logic (not yet identified)
; arm at 0x0200E390, 0x64 bytes, class: ipc
; calls: Ipc_0200E310
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0200E390 08402de9
	mov      r3, r1                   ; 0200E394 0130a0e1
	cmp      r0, #1                   ; 0200E398 010050e3
	beq      .loc_0200E3B4            ; 0200E39C 0400000a
	cmp      r0, #2                   ; 0200E3A0 020050e3
	beq      .loc_0200E3C4            ; 0200E3A4 0600000a
	cmp      r0, #3                   ; 0200E3A8 030050e3
	beq      .loc_0200E3BC            ; 0200E3AC 0200000a
	b        .loc_0200E3CC            ; 0200E3B0 050000ea
.loc_0200E3B4:
	mov      r0, #1                   ; 0200E3B4 0100a0e3
	b        .loc_0200E3D0            ; 0200E3B8 040000ea
.loc_0200E3BC:
	mov      r0, #2                   ; 0200E3BC 0200a0e3
	b        .loc_0200E3D0            ; 0200E3C0 020000ea
.loc_0200E3C4:
	mov      r0, #3                   ; 0200E3C4 0300a0e3
	b        .loc_0200E3D0            ; 0200E3C8 000000ea
.loc_0200E3CC:
	mov      r0, #0                   ; 0200E3CC 0000a0e3
.loc_0200E3D0:
	cmp      r0, #0                   ; 0200E3D0 000050e3
	ldreq    r0, [pc, #0x14]          ; 0200E3D4 14009f05
	popeq    {r3, pc}                 ; 0200E3D8 0880bd08
	mov      r1, #0                   ; 0200E3DC 0010a0e3
	str      r2, [sp]                 ; 0200E3E0 00208de5
	mov      r2, r1                   ; 0200E3E4 0120a0e1
	bl       Ipc_0200E310             ; 0200E3E8 c8ffffeb
	pop      {r3, pc}                 ; 0200E3EC 0880bde8
	.word    0x0000FFFF          ; 0200E3F0


Irq_0200E3F4::
; General logic (not yet identified)
; arm at 0x0200E3F4, 0x28 bytes, class: irq
; calls: Ipc_0200E390, Irq_0200DF2C
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0200E3F4 08402de9
	; func pointer
	ldr      r1, [pc, #0x18]          ; 0200E3F8 18109fe5
	add      r2, sp, #0               ; 0200E3FC 00208de2
	bl       Ipc_0200E390             ; 0200E400 e2ffffeb
	cmp      r0, #0                   ; 0200E404 000050e3
	popne    {r3, pc}                 ; 0200E408 0880bd18
	bl       Irq_0200DF2C             ; 0200E40C c6feffeb
	ldr      r0, [sp]                 ; 0200E410 00009de5
	pop      {r3, pc}                 ; 0200E414 0880bde8
	; func pointer -> Thunk_0200DFB0
	.word    0x0200DFB0          ; 0200E418


Ipc_0200E41C::
; General logic (not yet identified)
; arm at 0x0200E41C, 0x88 bytes, class: ipc
; calls: Ipc_0200E310
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0200E41C 08402de9
	mov      ip, r2                   ; 0200E420 02c0a0e1
	cmp      r0, #0                   ; 0200E424 000050e3
	mov      r2, #0                   ; 0200E428 0020a0e3
	bne      .loc_0200E444            ; 0200E42C 0400001a
	cmp      r1, #1                   ; 0200E430 010051e3
	moveq    r2, #6                   ; 0200E434 0620a003
	cmp      r1, #0                   ; 0200E438 000051e3
	moveq    r2, #7                   ; 0200E43C 0720a003
	b        .loc_0200E478            ; 0200E440 0c0000ea
.loc_0200E444:
	cmp      r0, #1                   ; 0200E444 010050e3
	bne      .loc_0200E460            ; 0200E448 0400001a
	cmp      r1, #1                   ; 0200E44C 010051e3
	moveq    r2, #4                   ; 0200E450 0420a003
	cmp      r1, #0                   ; 0200E454 000051e3
	moveq    r2, #5                   ; 0200E458 0520a003
	b        .loc_0200E478            ; 0200E45C 050000ea
.loc_0200E460:
	cmp      r0, #2                   ; 0200E460 020050e3
	bne      .loc_0200E478            ; 0200E464 0300001a
	cmp      r1, #1                   ; 0200E468 010051e3
	moveq    r2, #8                   ; 0200E46C 0820a003
	cmp      r1, #0                   ; 0200E470 000051e3
	moveq    r2, #9                   ; 0200E474 0920a003
.loc_0200E478:
	cmp      r2, #0                   ; 0200E478 000052e3
	ldreq    r0, [pc, #0x1c]          ; 0200E47C 1c009f05
	popeq    {r3, pc}                 ; 0200E480 0880bd08
	mov      r1, #0                   ; 0200E484 0010a0e3
	str      r3, [sp]                 ; 0200E488 00308de5
	mov      r0, r2                   ; 0200E48C 0200a0e1
	mov      r2, r1                   ; 0200E490 0120a0e1
	mov      r3, ip                   ; 0200E494 0c30a0e1
	bl       Ipc_0200E310             ; 0200E498 9cffffeb
	pop      {r3, pc}                 ; 0200E49C 0880bde8
	.word    0x0000FFFF          ; 0200E4A0


Irq_0200E4A4::
; General logic (not yet identified)
; arm at 0x0200E4A4, 0x28 bytes, class: irq
; calls: Ipc_0200E41C, Irq_0200DF2C
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0200E4A4 08402de9
	; func pointer
	ldr      r2, [pc, #0x18]          ; 0200E4A8 18209fe5
	add      r3, sp, #0               ; 0200E4AC 00308de2
	bl       Ipc_0200E41C             ; 0200E4B0 d9ffffeb
	cmp      r0, #0                   ; 0200E4B4 000050e3
	popne    {r3, pc}                 ; 0200E4B8 0880bd18
	bl       Irq_0200DF2C             ; 0200E4BC 9afeffeb
	ldr      r0, [sp]                 ; 0200E4C0 00009de5
	pop      {r3, pc}                 ; 0200E4C4 0880bde8
	; func pointer -> Thunk_0200DFB0
	.word    0x0200DFB0          ; 0200E4C8


Ipc_0200E4CC::
; General logic (not yet identified)
; arm at 0x0200E4CC, 0x2C bytes, class: ipc
; calls: Sub_0200EE0C, Ipc_0200E310
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200E4CC 38402de9
	mov      r5, r0                   ; 0200E4D0 0050a0e1
	mov      r4, r1                   ; 0200E4D4 0140a0e1
	bl       Sub_0200EE0C             ; 0200E4D8 4b0200eb
	mov      r1, #0                   ; 0200E4DC 0010a0e3
	mov      r2, r1                   ; 0200E4E0 0120a0e1
	mov      r3, r5                   ; 0200E4E4 0530a0e1
	mov      r0, #0xe                 ; 0200E4E8 0e00a0e3
	str      r4, [sp]                 ; 0200E4EC 00408de5
	bl       Ipc_0200E310             ; 0200E4F0 86ffffeb
	pop      {r3, r4, r5, pc}         ; 0200E4F4 3880bde8


Irq_0200E4F8::
; General logic (not yet identified)
; arm at 0x0200E4F8, 0x4C bytes, class: irq
; calls: Ipc_0200E4CC, Irq_0200DF2C
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0200E4F8 18402de9
	sub      sp, sp, #4               ; 0200E4FC 04d04de2
	; func pointer
	ldr      r0, [pc, #0x34]          ; 0200E500 34009fe5
	add      r1, sp, #0               ; 0200E504 00108de2
	bl       Ipc_0200E4CC             ; 0200E508 efffffeb
	cmp      r0, #0                   ; 0200E50C 000050e3
	addne    sp, sp, #4               ; 0200E510 04d08d12
	popne    {r3, r4, pc}             ; 0200E514 1880bd18
	; ptr 0x02146158
	ldr      r4, [pc, #0x20]          ; 0200E518 20409fe5
	mov      r0, #0xc                 ; 0200E51C 0c00a0e3
	str      r0, [r4]                 ; 0200E520 000084e5
	bl       Irq_0200DF2C             ; 0200E524 80feffeb
	mov      r0, #2                   ; 0200E528 0200a0e3
	str      r0, [r4]                 ; 0200E52C 000084e5
	ldr      r0, [sp]                 ; 0200E530 00009de5
	add      sp, sp, #4               ; 0200E534 04d08de2
	pop      {r3, r4, pc}             ; 0200E538 1880bde8
	; func pointer -> Thunk_0200DFB0
	.word    0x0200DFB0          ; 0200E53C
	.word    0x02146158          ; 0200E540


Sub_0200E544::
; Contains a loop
; arm at 0x0200E544, 0x3C bytes
; calls: Irq_0200E4F8, Sub_02007370, OsDisableIrq, Sub_02007D14, Thunk_020076E4
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0200E544 10402de9
	bl       Irq_0200E4F8             ; 0200E548 eaffffeb
	cmp      r0, #0                   ; 0200E54C 000050e3
	beq      .loc_0200E56C            ; 0200E550 0500000a
	ldr      r4, [pc, #0x20]          ; 0200E554 20409fe5
.loc_0200E558:
	mov      r0, r4                   ; 0200E558 0400a0e1
	bl       Sub_02007370             ; 0200E55C 83e3ffeb
	bl       Irq_0200E4F8             ; 0200E560 e4ffffeb
	cmp      r0, #0                   ; 0200E564 000050e3
	bne      .loc_0200E558            ; 0200E568 faffff1a
.loc_0200E56C:
	bl       OsDisableIrq             ; 0200E56C 60e3ffeb
	bl       Sub_02007D14             ; 0200E570 e7e5ffeb
.loc_0200E574:
	bl       Thunk_020076E4           ; 0200E574 5ae4ffeb
	b        .loc_0200E574            ; 0200E578 fdffffea
	.word    0x00051D23          ; 0200E57C


Sub_0200E580::
; General logic (not yet identified)
; arm at 0x0200E580, 0x30 bytes
; calls: Power_0200EBF8, Irq_0200E358
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0200E580 10402de9
	mov      r4, r0                   ; 0200E584 0040a0e1
	bl       Power_0200EBF8           ; 0200E588 9a0100eb
	cmp      r0, #0                   ; 0200E58C 000050e3
	moveq    r0, #0                   ; 0200E590 0000a003
	popeq    {r4, pc}                 ; 0200E594 1080bd08
	lsl      r0, r4, #0x10            ; 0200E598 0408a0e1
	lsr      r1, r0, #0x10            ; 0200E59C 2018a0e1
	mov      r0, #0x10                ; 0200E5A0 1000a0e3
	mov      r2, #0                   ; 0200E5A4 0020a0e3
	bl       Irq_0200E358             ; 0200E5A8 6affffeb
	pop      {r4, pc}                 ; 0200E5AC 1080bde8


Irq_0200E5B0::
; General logic (not yet identified)
; arm at 0x0200E5B0, 0x60 bytes, class: irq
; calls: Irq_0200E358
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200E5B0 38402de9
	mov      r5, r0                   ; 0200E5B4 0050a0e1
	mov      r4, r1                   ; 0200E5B8 0140a0e1
	add      r2, sp, #0               ; 0200E5BC 00208de2
	mov      r0, #0xf                 ; 0200E5C0 0f00a0e3
	mov      r1, #3                   ; 0200E5C4 0310a0e3
	bl       Irq_0200E358             ; 0200E5C8 62ffffeb
	cmp      r0, #0                   ; 0200E5CC 000050e3
	popne    {r3, r4, r5, pc}         ; 0200E5D0 3880bd18
	cmp      r5, #0                   ; 0200E5D4 000055e3
	beq      .loc_0200E5F0            ; 0200E5D8 0400000a
	ldrh     r1, [sp]                 ; 0200E5DC b010dde1
	tst      r1, #8                   ; 0200E5E0 080011e3
	movne    r1, #1                   ; 0200E5E4 0110a013
	moveq    r1, #0                   ; 0200E5E8 0010a003
	str      r1, [r5]                 ; 0200E5EC 001085e5
.loc_0200E5F0:
	cmp      r4, #0                   ; 0200E5F0 000054e3
	popeq    {r3, r4, r5, pc}         ; 0200E5F4 3880bd08
	ldrh     r1, [sp]                 ; 0200E5F8 b010dde1
	tst      r1, #4                   ; 0200E5FC 040011e3
	movne    r1, #1                   ; 0200E600 0110a013
	moveq    r1, #0                   ; 0200E604 0010a003
	str      r1, [r4]                 ; 0200E608 001084e5
	pop      {r3, r4, r5, pc}         ; 0200E60C 3880bde8


Ipc_0200E610::
; Contains a loop
; arm at 0x0200E610, 0x2C bytes, class: ipc
; calls: Ipc_02009E58
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0200E610 70402de9
	mov      r6, r0                   ; 0200E614 0060a0e1
	mov      r5, #8                   ; 0200E618 0850a0e3
	mov      r4, #0                   ; 0200E61C 0040a0e3
.loc_0200E620:
	mov      r0, r5                   ; 0200E620 0500a0e1
	mov      r1, r6                   ; 0200E624 0610a0e1
	mov      r2, r4                   ; 0200E628 0420a0e1
	bl       Ipc_02009E58             ; 0200E62C 09eeffeb
	cmp      r0, #0                   ; 0200E630 000050e3
	bne      .loc_0200E620            ; 0200E634 f9ffff1a
	pop      {r4, r5, r6, pc}         ; 0200E638 7080bde8


Card_0200E63C::
; Accesses hardware: Game card bus (AUXSPICNT/ROMCTRL/commands)
; Uses multiply instructions
; Contains a loop
; arm at 0x0200E63C, 0x94 bytes, class: card
; calls: Sub_02007C50, Sub_02007CAC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0200E63C 70402de9
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r4, [pc, #0x80]          ; 0200E640 80409fe5
	ldr      r5, [pc, #0x80]          ; 0200E644 80509fe5
	mov      r6, #0                   ; 0200E648 0060a0e3
.loc_0200E64C:
	mov      r0, #0xc                 ; 0200E64C 0c00a0e3
	mul      r0, r6, r0               ; 0200E650 960000e0
	add      r1, r0, #0x4000000       ; 0200E654 011380e2
	ldr      r2, [r1, #0xb8]          ; 0200E658 b82091e5
	add      r0, r0, #0xb8            ; 0200E65C b80080e2
	str      r2, [r5, r6, lsl #2]     ; 0200E660 062185e7
	ldr      r1, [r1, #0xb8]          ; 0200E664 b81091e5
	add      r2, r0, #0x4000000       ; 0200E668 012380e2
	and      r0, r1, #0x38000000      ; 0200E66C 0e0301e2
	cmp      r0, #0x18000000          ; 0200E670 060350e3
	cmpne    r0, #0x20000000          ; 0200E674 02025013
	beq      .loc_0200E694            ; 0200E678 0500000a
	cmp      r0, #0x28000000          ; 0200E67C 0a0350e3
	bne      .loc_0200E6A0            ; 0200E680 0600001a
.loc_0200E684:
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r0, [r4]                 ; 0200E684 000094e5
	tst      r0, #0x80000000          ; 0200E688 020110e3
	bne      .loc_0200E684            ; 0200E68C fcffff1a
	b        .loc_0200E6B8            ; 0200E690 080000ea
.loc_0200E694:
	mov      r0, r6                   ; 0200E694 0600a0e1
.loc_0200E698:
	bl       Sub_02007C50             ; 0200E698 6ce5ffeb
	b        .loc_0200E6B8            ; 0200E69C 050000ea
.loc_0200E6A0:
	ldr      r0, [r2]                 ; 0200E6A0 000092e5
	tst      r0, #0x2000000           ; 0200E6A4 020410e3
	mov      r0, r6                   ; 0200E6A8 0600a0e1
	bne      .loc_0200E6B4            ; 0200E6AC 0000001a
	b        .loc_0200E698            ; 0200E6B0 f8ffffea
.loc_0200E6B4:
	bl       Sub_02007CAC             ; 0200E6B4 7ce5ffeb
.loc_0200E6B8:
	add      r6, r6, #1               ; 0200E6B8 016086e2
	cmp      r6, #3                   ; 0200E6BC 030056e3
	bls      .loc_0200E64C            ; 0200E6C0 e1ffff9a
	pop      {r4, r5, r6, pc}         ; 0200E6C4 7080bde8
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	.word    0x040001A4          ; 0200E6C8
	.word    0x0215E3F8          ; 0200E6CC


Irq_0200E6D0::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs; IME/IE/IF interrupt regs
; Contains a loop
; arm at 0x0200E6D0, 0x2EC bytes, class: irq
; calls: Memcpy_0200ED50, OsDisableIrq, Irq_02004AB0, Thunk_020069C4, Irq_02004A54, OsRestoreIrq, Sub_020073AC, Sub_0201906C ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0200E6D0 f04f2de9
	sub      sp, sp, #0x1c            ; 0200E6D4 1cd04de2
	ldr      r3, [pc, #0x2c8]         ; 0200E6D8 c8329fe5
	mov      r7, r0                   ; 0200E6DC 0070a0e1
	ldr      r0, [r3, #0x10]          ; 0200E6E0 100093e5
	str      r1, [sp]                 ; 0200E6E4 00108de5
	str      r2, [sp, #4]             ; 0200E6E8 04208de5
	mov      r5, #1                   ; 0200E6EC 0150a0e3
	mov      r4, #0                   ; 0200E6F0 0040a0e3
	bl       Memcpy_0200ED50          ; 0200E6F4 950100eb
	; HW: IME/IE/IF interrupt regs
	ldr      r0, [pc, #0x2ac]         ; 0200E6F8 ac029fe5
	; HW: IME/IE/IF interrupt regs
	ldrh     r6, [r0]                 ; 0200E6FC b060d0e1
	; HW: IME/IE/IF interrupt regs
	strh     r4, [r0]                 ; 0200E700 b040c0e1
	bl       OsDisableIrq             ; 0200E704 fae2ffeb
	str      r0, [sp, #0x10]          ; 0200E708 10008de5
	ldr      r0, [pc, #0x29c]         ; 0200E70C 9c029fe5
	bl       Irq_02004AB0             ; 0200E710 e6d8ffeb
	str      r0, [sp, #0xc]           ; 0200E714 0c008de5
	bl       Thunk_020069C4           ; 0200E718 a9e0ffeb
	cmp      r0, #0                   ; 0200E71C 000050e3
	movne    r0, #8                   ; 0200E720 0800a013
	moveq    r0, r4                   ; 0200E724 0400a001
	orr      r0, r0, #0x40000         ; 0200E728 010780e3
	bl       Irq_02004A54             ; 0200E72C c8d8ffeb
	ldr      r0, [sp, #0x10]          ; 0200E730 10009de5
	bl       OsRestoreIrq             ; 0200E734 f3e2ffeb
	; HW: IME/IE/IF interrupt regs
	ldr      r1, [pc, #0x26c]         ; 0200E738 6c129fe5
	tst      r7, #8                   ; 0200E73C 080017e3
	; HW: IME/IE/IF interrupt regs
	ldrh     r0, [r1]                 ; 0200E740 b000d1e1
	; HW: IME/IE/IF interrupt regs
	strh     r5, [r1]                 ; 0200E744 b050c1e1
	beq      .loc_0200E768            ; 0200E748 0600000a
	bl       Sub_020073AC             ; 0200E74C 16e3ffeb
	add      r0, r0, #0xfe            ; 0200E750 fe0080e2
	add      r0, r0, #0xff00          ; 0200E754 ff0c80e2
	lsl      r0, r0, #0x10            ; 0200E758 0008a0e1
	lsr      r0, r0, #0x10            ; 0200E75C 2008a0e1
	cmp      r0, #1                   ; 0200E760 010050e3
	bicls    r7, r7, #8               ; 0200E764 0870c793
.loc_0200E768:
	tst      r7, #0x10                ; 0200E768 100017e3
	beq      .loc_0200E77C            ; 0200E76C 0200000a
	bl       Sub_0201906C             ; 0200E770 3d2a00eb
	cmp      r0, #0                   ; 0200E774 000050e3
	biceq    r7, r7, #0x10            ; 0200E778 1070c703
.loc_0200E77C:
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r1, #0x4000000           ; 0200E77C 0113a0e3
	; HW: Engine B display regs
	add      r0, r1, #0x1000          ; 0200E780 010a81e2
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      fp, [r1]                 ; 0200E784 00b091e5
	; HW: Engine B display regs
	ldr      r5, [r0]                 ; 0200E788 005090e5
	bl       Power_0200EBF8           ; 0200E78C 190100eb
	add      sb, sp, #0x14            ; 0200E790 14908de2
	add      sl, sp, #0x18            ; 0200E794 18a08de2
	str      r0, [sp, #8]             ; 0200E798 08008de5
	mov      r0, sl                   ; 0200E79C 0a00a0e1
	mov      r1, sb                   ; 0200E7A0 0910a0e1
	bl       Irq_0200E5B0             ; 0200E7A4 81ffffeb
	cmp      r0, #0                   ; 0200E7A8 000050e3
	beq      .loc_0200E7D0            ; 0200E7AC 0700000a
	ldr      r8, [pc, #0x1fc]         ; 0200E7B0 fc819fe5
.loc_0200E7B4:
	mov      r0, r8                   ; 0200E7B4 0800a0e1
	bl       Sub_02007370             ; 0200E7B8 ece2ffeb
	mov      r0, sl                   ; 0200E7BC 0a00a0e1
	mov      r1, sb                   ; 0200E7C0 0910a0e1
	bl       Irq_0200E5B0             ; 0200E7C4 79ffffeb
	cmp      r0, #0                   ; 0200E7C8 000050e3
	bne      .loc_0200E7B4            ; 0200E7CC f8ffff1a
.loc_0200E7D0:
	mov      r0, #2                   ; 0200E7D0 0200a0e3
	mov      r1, #0                   ; 0200E7D4 0010a0e3
	bl       Irq_0200E4A4             ; 0200E7D8 31ffffeb
	cmp      r0, #0                   ; 0200E7DC 000050e3
	beq      .loc_0200E80C            ; 0200E7E0 0900000a
	ldr      sl, [pc, #0x1c8]         ; 0200E7E4 c8a19fe5
	mov      sb, #2                   ; 0200E7E8 0290a0e3
	mov      r8, #0                   ; 0200E7EC 0080a0e3
.loc_0200E7F0:
	mov      r0, sl                   ; 0200E7F0 0a00a0e1
	bl       Sub_02007370             ; 0200E7F4 dde2ffeb
	mov      r0, sb                   ; 0200E7F8 0900a0e1
	mov      r1, r8                   ; 0200E7FC 0810a0e1
	bl       Irq_0200E4A4             ; 0200E800 27ffffeb
	cmp      r0, #0                   ; 0200E804 000050e3
	bne      .loc_0200E7F0            ; 0200E808 f8ffff1a
.loc_0200E80C:
	bl       Memcpy_0200DFEC          ; 0200E80C f6fdffeb
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r2, #0x4000000           ; 0200E810 0123a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [r2]                 ; 0200E814 000092e5
	; HW: Engine B display regs
	add      r1, r2, #0x1000          ; 0200E818 011a82e2
	bic      r0, r0, #0x30000         ; 0200E81C 0308c0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r0, [r2]                 ; 0200E820 000082e5
	; HW: Engine B display regs
	ldr      r0, [r1]                 ; 0200E824 000091e5
	bic      r0, r0, #0x10000         ; 0200E828 0108c0e3
	; HW: Engine B display regs
	str      r0, [r1]                 ; 0200E82C 000081e5
	bl       Memcpy_0200DFEC          ; 0200E830 edfdffeb
	bl       Memcpy_0200DFEC          ; 0200E834 ecfdffeb
	bl       Card_0200E63C            ; 0200E838 7fffffeb
	ldr      r1, [sp, #0x14]          ; 0200E83C 14109de5
	ldr      r0, [pc, #0x160]         ; 0200E840 60019fe5
	mov      r8, #0                   ; 0200E844 0080a0e3
	str      r8, [r0, #0xc]           ; 0200E848 0c8080e5
	cmp      r1, #0                   ; 0200E84C 000051e3
	ldr      r0, [sp, #0x18]          ; 0200E850 18009de5
	movne    r8, #0x80                ; 0200E854 8080a013
	cmp      r0, #0                   ; 0200E858 000050e3
	mov      sb, #0x40                ; 0200E85C 4090a0e3
	mov      r0, #0x40000             ; 0200E860 0107a0e3
	moveq    sb, #0                   ; 0200E864 0090a003
	bl       Irq_02004A54             ; 0200E868 79d8ffeb
	ldr      r1, [sp]                 ; 0200E86C 00109de5
	ldr      r0, [sp, #4]             ; 0200E870 04009de5
	orr      r1, r1, r0               ; 0200E874 001081e1
	orr      r0, r7, sb               ; 0200E878 090087e1
	orr      r0, r0, r8               ; 0200E87C 080080e1
	lsl      r0, r0, #0x10            ; 0200E880 0008a0e1
	lsl      r1, r1, #0x10            ; 0200E884 0118a0e1
	lsr      r0, r0, #0x10            ; 0200E888 2008a0e1
	lsr      r1, r1, #0x10            ; 0200E88C 2118a0e1
	bl       Power_0200E284           ; 0200E890 7bfeffeb
	ldr      r8, [pc, #0x10c]         ; 0200E894 0c819fe5
	ldr      r0, [r8, #0xc]           ; 0200E898 0c0098e5
	cmp      r0, #0                   ; 0200E89C 000050e3
	bne      .loc_0200E8B4            ; 0200E8A0 0300001a
.loc_0200E8A4:
	bl       Thunk_020076E4           ; 0200E8A4 8ee3ffeb
	ldr      r0, [r8, #0xc]           ; 0200E8A8 0c0098e5
	cmp      r0, #0                   ; 0200E8AC 000050e3
	beq      .loc_0200E8A4            ; 0200E8B0 fbffff0a
.loc_0200E8B4:
	mov      r8, #0                   ; 0200E8B4 0080a0e3
	bl       Thunk_020069C4           ; 0200E8B8 41e0ffeb
	cmp      r0, #0                   ; 0200E8BC 000050e3
	movne    r0, #8                   ; 0200E8C0 0800a013
	moveq    r0, r8                   ; 0200E8C4 0800a001
	orr      r0, r0, #0x40000         ; 0200E8C8 010780e3
	bl       Irq_02004A54             ; 0200E8CC 60d8ffeb
	tst      r7, #8                   ; 0200E8D0 080017e3
	beq      .loc_0200E8E8            ; 0200E8D4 0300000a
	; HW: IME/IE/IF interrupt regs
	ldr      r0, [pc, #0xd8]          ; 0200E8D8 d8009fe5
	ldr      r0, [r0]                 ; 0200E8DC 000090e5
	tst      r0, #0x100000            ; 0200E8E0 010610e3
	movne    r4, #1                   ; 0200E8E4 0140a013
.loc_0200E8E8:
	cmp      r4, #0                   ; 0200E8E8 000054e3
	mov      r7, #1                   ; 0200E8EC 0170a0e3
	bne      .loc_0200E95C            ; 0200E8F0 1900001a
	ldr      r0, [sp, #8]             ; 0200E8F4 08009de5
	cmp      r0, #1                   ; 0200E8F8 010050e3
	bne      .loc_0200E920            ; 0200E8FC 0700001a
.loc_0200E900:
	mov      r0, r7                   ; 0200E900 0700a0e1
	mov      r1, r7                   ; 0200E904 0710a0e1
	mov      r2, r7                   ; 0200E908 0720a0e1
	mov      r3, r7                   ; 0200E90C 0730a0e1
	bl       Power_0200E9BC           ; 0200E910 290000eb
	cmp      r0, #1                   ; 0200E914 010050e3
	bne      .loc_0200E900            ; 0200E918 f8ffff1a
	b        .loc_0200E94C            ; 0200E91C 0a0000ea
.loc_0200E920:
	mov      r0, r7                   ; 0200E920 0700a0e1
	bl       Irq_0200E3F4             ; 0200E924 b2feffeb
	cmp      r0, #0                   ; 0200E928 000050e3
	beq      .loc_0200E94C            ; 0200E92C 0600000a
	ldr      sb, [pc, #0x7c]          ; 0200E930 7c909fe5
.loc_0200E934:
	mov      r0, sb                   ; 0200E934 0900a0e1
	bl       Sub_02007370             ; 0200E938 8ce2ffeb
	mov      r0, r7                   ; 0200E93C 0700a0e1
	bl       Irq_0200E3F4             ; 0200E940 abfeffeb
	cmp      r0, #0                   ; 0200E944 000050e3
	bne      .loc_0200E934            ; 0200E948 f9ffff1a
.loc_0200E94C:
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r0, #0x4000000           ; 0200E94C 0103a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      fp, [r0]                 ; 0200E950 00b080e5
	; HW: Engine B display regs
	add      r0, r0, #0x1000          ; 0200E954 010a80e2
	; HW: Engine B display regs
	str      r5, [r0]                 ; 0200E958 005080e5
.loc_0200E95C:
	mov      r0, #0x360000            ; 0200E95C 3608a0e3
	bl       Sub_02007370             ; 0200E960 82e2ffeb
	; HW: IME/IE/IF interrupt regs
	ldr      r5, [pc, #0x40]          ; 0200E964 40509fe5
	; HW: IME/IE/IF interrupt regs
	ldrh     r0, [r5]                 ; 0200E968 b000d5e1
	ldr      r0, [sp, #0xc]           ; 0200E96C 0c009de5
	; HW: IME/IE/IF interrupt regs
	strh     r8, [r5]                 ; 0200E970 b080c5e1
	bl       Irq_02004A54             ; 0200E974 36d8ffeb
	ldr      r0, [sp, #0x10]          ; 0200E978 10009de5
	bl       OsRestoreIrq             ; 0200E97C 61e2ffeb
	; HW: IME/IE/IF interrupt regs
	ldrh     r0, [r5]                 ; 0200E980 b000d5e1
	cmp      r4, #0                   ; 0200E984 000054e3
	; HW: IME/IE/IF interrupt regs
	strh     r6, [r5]                 ; 0200E988 b060c5e1
	beq      .loc_0200E994            ; 0200E98C 0000000a
	bl       Sub_0200E544             ; 0200E990 ebfeffeb
.loc_0200E994:
	ldr      r0, [pc, #0xc]           ; 0200E994 0c009fe5
	ldr      r0, [r0, #0x18]          ; 0200E998 180090e5
	bl       Memcpy_0200ED50          ; 0200E99C eb0000eb
	add      sp, sp, #0x1c            ; 0200E9A0 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0200E9A4 f08fbde8
	.word    0x0215E3DC          ; 0200E9A8
	; HW: IME/IE/IF interrupt regs
	.word    0x04000208          ; 0200E9AC
	.word    0x003FFFFF          ; 0200E9B0
	.word    0x00051D23          ; 0200E9B4
	; HW: IME/IE/IF interrupt regs
	.word    0x04000214          ; 0200E9B8


Power_0200E9BC::
; Accesses hardware: POSTFLG/POWCNT
; Contains a loop
; arm at 0x0200E9BC, 0x200 bytes, class: power
; calls: Irq_0200E3F4, Sub_02007370, Ipc_0200E390, Sub_0200E580, Memcpy_0200DFEC
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0200E9BC f8402de9
	mov      r7, r1                   ; 0200E9C0 0170a0e1
	mov      r6, r3                   ; 0200E9C4 0360a0e1
	cmp      r0, #0                   ; 0200E9C8 000050e3
	ldr      r5, [pc, #0x1d4]         ; 0200E9CC d4519fe5
	mov      r4, #0                   ; 0200E9D0 0040a0e3
	beq      .loc_0200EABC            ; 0200E9D4 3800000a
	cmp      r0, #1                   ; 0200E9D8 010050e3
	bne      .loc_0200EBA0            ; 0200E9DC 6f00001a
	cmp      r2, #0                   ; 0200E9E0 000052e3
	bne      .loc_0200EA08            ; 0200E9E4 0700001a
	ldr      r1, [pc, #0x1bc]         ; 0200E9E8 bc119fe5
	ldr      r0, [pc, #0x1bc]         ; 0200E9EC bc019fe5
	ldr      r1, [r1]                 ; 0200E9F0 001091e5
	ldr      r0, [r0, #4]             ; 0200E9F4 040090e5
	sub      r0, r1, r0               ; 0200E9F8 000041e0
	cmp      r0, #7                   ; 0200E9FC 070050e3
	movls    r0, r4                   ; 0200EA00 0400a091
	popls    {r3, r4, r5, r6, r7, pc} ; 0200EA04 f880bd98
.loc_0200EA08:
	cmp      r7, #0                   ; 0200EA08 000057e3
	beq      .loc_0200EA7C            ; 0200EA0C 1a00000a
	cmp      r6, #0                   ; 0200EA10 000056e3
	beq      .loc_0200EA44            ; 0200EA14 0a00000a
	mov      r0, r7                   ; 0200EA18 0700a0e1
	bl       Irq_0200E3F4             ; 0200EA1C 74feffeb
	cmp      r0, #0                   ; 0200EA20 000050e3
	beq      .loc_0200EA7C            ; 0200EA24 1400000a
.loc_0200EA28:
	mov      r0, r5                   ; 0200EA28 0500a0e1
	bl       Sub_02007370             ; 0200EA2C 4fe2ffeb
	mov      r0, r7                   ; 0200EA30 0700a0e1
	bl       Irq_0200E3F4             ; 0200EA34 6efeffeb
	cmp      r0, #0                   ; 0200EA38 000050e3
	bne      .loc_0200EA28            ; 0200EA3C f9ffff1a
	b        .loc_0200EA7C            ; 0200EA40 0d0000ea
.loc_0200EA44:
	mov      r1, #0                   ; 0200EA44 0010a0e3
	mov      r0, r7                   ; 0200EA48 0700a0e1
	mov      r2, r1                   ; 0200EA4C 0120a0e1
	bl       Ipc_0200E390             ; 0200EA50 4efeffeb
	cmp      r0, #0                   ; 0200EA54 000050e3
	beq      .loc_0200EA7C            ; 0200EA58 0700000a
.loc_0200EA5C:
	mov      r0, r5                   ; 0200EA5C 0500a0e1
	bl       Sub_02007370             ; 0200EA60 42e2ffeb
	mov      r0, r7                   ; 0200EA64 0700a0e1
	mov      r1, r4                   ; 0200EA68 0410a0e1
	mov      r2, r4                   ; 0200EA6C 0420a0e1
	bl       Ipc_0200E390             ; 0200EA70 46feffeb
	cmp      r0, #0                   ; 0200EA74 000050e3
	bne      .loc_0200EA5C            ; 0200EA78 f7ffff1a
.loc_0200EA7C:
	; HW: POSTFLG/POWCNT
	ldr      r1, [pc, #0x130]         ; 0200EA7C 30119fe5
	ldr      r4, [pc, #0x128]         ; 0200EA80 28419fe5
	; HW: POSTFLG/POWCNT
	ldrh     r0, [r1]                 ; 0200EA84 b000d1e1
	orr      r0, r0, #1               ; 0200EA88 010080e3
	; HW: POSTFLG/POWCNT
	strh     r0, [r1]                 ; 0200EA8C b000c1e1
	ldr      r0, [r4, #0x14]          ; 0200EA90 140094e5
	bl       Sub_0200E580             ; 0200EA94 b9feffeb
	cmp      r0, #0                   ; 0200EA98 000050e3
	beq      .loc_0200EBA0            ; 0200EA9C 3f00000a
.loc_0200EAA0:
	mov      r0, r5                   ; 0200EAA0 0500a0e1
	bl       Sub_02007370             ; 0200EAA4 31e2ffeb
	ldr      r0, [r4, #0x14]          ; 0200EAA8 140094e5
	bl       Sub_0200E580             ; 0200EAAC b3feffeb
	cmp      r0, #0                   ; 0200EAB0 000050e3
	bne      .loc_0200EAA0            ; 0200EAB4 f9ffff1a
	b        .loc_0200EBA0            ; 0200EAB8 380000ea
.loc_0200EABC:
	mov      r0, r4                   ; 0200EABC 0400a0e1
	bl       Sub_0200E580             ; 0200EAC0 aefeffeb
	cmp      r0, #0                   ; 0200EAC4 000050e3
	beq      .loc_0200EAE4            ; 0200EAC8 0500000a
.loc_0200EACC:
	mov      r0, r5                   ; 0200EACC 0500a0e1
	bl       Sub_02007370             ; 0200EAD0 26e2ffeb
	mov      r0, r4                   ; 0200EAD4 0400a0e1
	bl       Sub_0200E580             ; 0200EAD8 a8feffeb
	cmp      r0, #0                   ; 0200EADC 000050e3
	bne      .loc_0200EACC            ; 0200EAE0 f9ffff1a
.loc_0200EAE4:
	ldr      r1, [pc, #0xc0]          ; 0200EAE4 c0109fe5
	ldr      r0, [pc, #0xc0]          ; 0200EAE8 c0009fe5
	ldr      r1, [r1]                 ; 0200EAEC 001091e5
	ldr      r0, [r0, #8]             ; 0200EAF0 080090e5
	sub      r0, r1, r0               ; 0200EAF4 000041e0
	cmp      r0, #2                   ; 0200EAF8 020050e3
	bhi      .loc_0200EB08            ; 0200EAFC 0100008a
	bl       Memcpy_0200DFEC          ; 0200EB00 39fdffeb
	bl       Memcpy_0200DFEC          ; 0200EB04 38fdffeb
.loc_0200EB08:
	; HW: POSTFLG/POWCNT
	ldr      ip, [pc, #0xa4]          ; 0200EB08 a4c09fe5
	ldr      r0, [pc, #0xa4]          ; 0200EB0C a4009fe5
	; HW: POSTFLG/POWCNT
	ldrh     r3, [ip]                 ; 0200EB10 b030dce1
	ldr      r2, [pc, #0x90]          ; 0200EB14 90209fe5
	ldr      r1, [pc, #0x90]          ; 0200EB18 90109fe5
	and      r0, r3, r0               ; 0200EB1C 000003e0
	; HW: POSTFLG/POWCNT
	strh     r0, [ip]                 ; 0200EB20 b000cce1
	ldr      r0, [r2]                 ; 0200EB24 000092e5
	cmp      r7, #0                   ; 0200EB28 000057e3
	str      r0, [r1, #4]             ; 0200EB2C 040081e5
	beq      .loc_0200EBA0            ; 0200EB30 1a00000a
	cmp      r6, #0                   ; 0200EB34 000056e3
	beq      .loc_0200EB68            ; 0200EB38 0a00000a
	mov      r0, r7                   ; 0200EB3C 0700a0e1
	bl       Irq_0200E3F4             ; 0200EB40 2bfeffeb
	cmp      r0, #0                   ; 0200EB44 000050e3
	beq      .loc_0200EBA0            ; 0200EB48 1400000a
.loc_0200EB4C:
	mov      r0, r5                   ; 0200EB4C 0500a0e1
	bl       Sub_02007370             ; 0200EB50 06e2ffeb
	mov      r0, r7                   ; 0200EB54 0700a0e1
	bl       Irq_0200E3F4             ; 0200EB58 25feffeb
	cmp      r0, #0                   ; 0200EB5C 000050e3
	bne      .loc_0200EB4C            ; 0200EB60 f9ffff1a
	b        .loc_0200EBA0            ; 0200EB64 0d0000ea
.loc_0200EB68:
	mov      r1, #0                   ; 0200EB68 0010a0e3
	mov      r0, r7                   ; 0200EB6C 0700a0e1
	mov      r2, r1                   ; 0200EB70 0120a0e1
	bl       Ipc_0200E390             ; 0200EB74 05feffeb
	cmp      r0, #0                   ; 0200EB78 000050e3
	beq      .loc_0200EBA0            ; 0200EB7C 0700000a
.loc_0200EB80:
	mov      r0, r5                   ; 0200EB80 0500a0e1
	bl       Sub_02007370             ; 0200EB84 f9e1ffeb
	mov      r0, r7                   ; 0200EB88 0700a0e1
	mov      r1, r4                   ; 0200EB8C 0410a0e1
	mov      r2, r4                   ; 0200EB90 0420a0e1
	bl       Ipc_0200E390             ; 0200EB94 fdfdffeb
	cmp      r0, #0                   ; 0200EB98 000050e3
	bne      .loc_0200EB80            ; 0200EB9C f7ffff1a
.loc_0200EBA0:
	mov      r0, #1                   ; 0200EBA0 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0200EBA4 f880bde8
	.word    0x00051D23          ; 0200EBA8
	.word    0x02FFFC3C          ; 0200EBAC
	.word    0x0215E3DC          ; 0200EBB0
	; HW: POSTFLG/POWCNT
	.word    0x04000304          ; 0200EBB4
	.word    0x0000FFFE          ; 0200EBB8


Power_0200EBBC::
; General logic (not yet identified)
; arm at 0x0200EBBC, 0x3C bytes, class: power
; calls: Thunk_02001924, Display_02001934, Power_0200E9BC
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 0200EBBC 10402de9
	mov      r4, r0                   ; 0200EBC0 0040a0e1
	cmp      r4, #1                   ; 0200EBC4 010054e3
	beq      .loc_0200EBE0            ; 0200EBC8 0400000a
	mov      r4, #0                   ; 0200EBCC 0040a0e3
	bl       Thunk_02001924           ; 0200EBD0 53cbffeb
	cmp      r0, #0                   ; 0200EBD4 000050e3
	beq      .loc_0200EBE0            ; 0200EBD8 0000000a
	bl       Display_02001934         ; 0200EBDC 54cbffeb
.loc_0200EBE0:
	mov      r1, #0                   ; 0200EBE0 0010a0e3
	mov      r0, r4                   ; 0200EBE4 0400a0e1
	mov      r2, r1                   ; 0200EBE8 0120a0e1
	mov      r3, #1                   ; 0200EBEC 0130a0e3
	bl       Power_0200E9BC           ; 0200EBF0 71ffffeb
	pop      {r4, pc}                 ; 0200EBF4 1080bde8


Power_0200EBF8::
; Accesses hardware: POSTFLG/POWCNT
; Leaf function (calls nothing)
; arm at 0x0200EBF8, 0x1C bytes, class: power
; called from 3 known site(s)
	.arm
	; HW: POSTFLG/POWCNT
	ldr      r0, [pc, #0x10]          ; 0200EBF8 10009fe5
	ldrh     r0, [r0]                 ; 0200EBFC b000d0e1
	tst      r0, #1                   ; 0200EC00 010010e3
	movne    r0, #1                   ; 0200EC04 0100a013
	moveq    r0, #0                   ; 0200EC08 0000a003
	bx       lr                       ; 0200EC0C 1eff2fe1
	; HW: POSTFLG/POWCNT
	.word    0x04000304          ; 0200EC10


Sub_0200EC14::
; Leaf function (calls nothing)
; arm at 0x0200EC14, 0x1C bytes
; called from 0 known site(s)
	.arm
	lsl      r0, r0, #0x10            ; 0200EC14 0008a0e1
	lsr      r1, r0, #0x10            ; 0200EC18 2018a0e1
	; func pointer
	ldr      ip, [pc, #8]             ; 0200EC1C 08c09fe5
	mov      r0, #0x12                ; 0200EC20 1200a0e3
	mov      r2, #0                   ; 0200EC24 0020a0e3
	bx       ip                       ; 0200EC28 1cff2fe1
	; func pointer -> Irq_0200E358
	.word    0x0200E358          ; 0200EC2C


Irq_0200EC30::
; General logic (not yet identified)
; arm at 0x0200EC30, 0x3C bytes, class: irq
; calls: Irq_0200E358
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0200EC30 18402de9
	sub      sp, sp, #4               ; 0200EC34 04d04de2
	mov      r4, r0                   ; 0200EC38 0040a0e1
	add      r2, sp, #0               ; 0200EC3C 00208de2
	mov      r0, #0xf                 ; 0200EC40 0f00a0e3
	mov      r1, #8                   ; 0200EC44 0810a0e3
	bl       Irq_0200E358             ; 0200EC48 c2fdffeb
	cmp      r0, #0                   ; 0200EC4C 000050e3
	addne    sp, sp, #4               ; 0200EC50 04d08d12
	popne    {r3, r4, pc}             ; 0200EC54 1880bd18
	cmp      r4, #0                   ; 0200EC58 000054e3
	ldrhne   r1, [sp]                 ; 0200EC5C b010dd11
	strne    r1, [r4]                 ; 0200EC60 00108415
	add      sp, sp, #4               ; 0200EC64 04d08de2
	pop      {r3, r4, pc}             ; 0200EC68 1880bde8


Sub_0200EC6C::
; Contains a loop
; arm at 0x0200EC6C, 0x8C bytes
; calls: OsDisableIrq, OsRestoreIrq
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0200EC6C f8402de9
	movs     r7, r0                   ; 0200EC70 0070b0e1
	mov      r6, r1                   ; 0200EC74 0160a0e1
	mov      r5, r2                   ; 0200EC78 0250a0e1
	mov      r4, r3                   ; 0200EC7C 0340a0e1
	popeq    {r3, r4, r5, r6, r7, pc} ; 0200EC80 f880bd08
	str      r5, [r6, #8]             ; 0200EC84 085086e5
	bl       OsDisableIrq             ; 0200EC88 99e1ffeb
	ldr      r2, [r7]                 ; 0200EC8C 002097e5
	mov      r3, #0                   ; 0200EC90 0030a0e3
	cmp      r2, #0                   ; 0200EC94 000052e3
	beq      .loc_0200ECD4            ; 0200EC98 0d00000a
.loc_0200EC9C:
	cmp      r4, #0                   ; 0200EC9C 000054e3
	bne      .loc_0200ECB0            ; 0200ECA0 0200001a
	ldr      r1, [r2, #8]             ; 0200ECA4 081092e5
	cmp      r1, r5                   ; 0200ECA8 050051e1
	bgt      .loc_0200ECD4            ; 0200ECAC 080000ca
.loc_0200ECB0:
	cmp      r4, #1                   ; 0200ECB0 010054e3
	bne      .loc_0200ECC4            ; 0200ECB4 0200001a
	ldr      r1, [r2, #8]             ; 0200ECB8 081092e5
	cmp      r1, r5                   ; 0200ECBC 050051e1
	bge      .loc_0200ECD4            ; 0200ECC0 030000aa
.loc_0200ECC4:
	mov      r3, r2                   ; 0200ECC4 0230a0e1
	ldr      r2, [r2, #0xc]           ; 0200ECC8 0c2092e5
	cmp      r2, #0                   ; 0200ECCC 000052e3
	bne      .loc_0200EC9C            ; 0200ECD0 f1ffff1a
.loc_0200ECD4:
	cmp      r2, #0                   ; 0200ECD4 000052e3
	strne    r2, [r6, #0xc]           ; 0200ECD8 0c208615
	moveq    r1, #0                   ; 0200ECDC 0010a003
	streq    r1, [r6, #0xc]           ; 0200ECE0 0c108605
	cmp      r3, #0                   ; 0200ECE4 000053e3
	strne    r6, [r3, #0xc]           ; 0200ECE8 0c608315
	streq    r6, [r7]                 ; 0200ECEC 00608705
	bl       OsRestoreIrq             ; 0200ECF0 84e1ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 0200ECF4 f880bde8


Sub_0200ECF8::
; Contains a loop
; arm at 0x0200ECF8, 0x58 bytes
; calls: OsDisableIrq, OsRestoreIrq
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200ECF8 38402de9
	movs     r5, r0                   ; 0200ECFC 0050b0e1
	mov      r4, r1                   ; 0200ED00 0140a0e1
	popeq    {r3, r4, r5, pc}         ; 0200ED04 3880bd08
	bl       OsDisableIrq             ; 0200ED08 79e1ffeb
	ldr      r1, [r5]                 ; 0200ED0C 001095e5
	mov      r2, r1                   ; 0200ED10 0120a0e1
	cmp      r1, #0                   ; 0200ED14 000051e3
	beq      .loc_0200ED48            ; 0200ED18 0a00000a
.loc_0200ED1C:
	cmp      r1, r4                   ; 0200ED1C 040051e1
	bne      .loc_0200ED38            ; 0200ED20 0400001a
	cmp      r1, r2                   ; 0200ED24 020051e1
	ldr      r1, [r1, #0xc]           ; 0200ED28 0c1091e5
	streq    r1, [r5]                 ; 0200ED2C 00108505
	strne    r1, [r2, #0xc]           ; 0200ED30 0c108215
	b        .loc_0200ED48            ; 0200ED34 030000ea
.loc_0200ED38:
	mov      r2, r1                   ; 0200ED38 0120a0e1
	ldr      r1, [r1, #0xc]           ; 0200ED3C 0c1091e5
	cmp      r1, #0                   ; 0200ED40 000051e3
	bne      .loc_0200ED1C            ; 0200ED44 f4ffff1a
.loc_0200ED48:
	bl       OsRestoreIrq             ; 0200ED48 6ee1ffeb
	pop      {r3, r4, r5, pc}         ; 0200ED4C 3880bde8


Memcpy_0200ED50::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0200ED50, 0x28 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0200ED50 10402de9
	movs     r4, r0                   ; 0200ED54 0040b0e1
	popeq    {r4, pc}                 ; 0200ED58 1080bd08
.loc_0200ED5C:
	ldr      r0, [r4, #4]             ; 0200ED5C 040094e5
	ldr      r1, [r4]                 ; 0200ED60 001094e5
	blx      r1                       ; 0200ED64 31ff2fe1
	ldr      r4, [r4, #0xc]           ; 0200ED68 0c4094e5
	cmp      r4, #0                   ; 0200ED6C 000054e3
	bne      .loc_0200ED5C            ; 0200ED70 f9ffff1a
	pop      {r4, pc}                 ; 0200ED74 1080bde8


Sub_0200ED78::
; Leaf function (calls nothing)
; arm at 0x0200ED78, 0x20 bytes
; called from 2 known site(s)
	.arm
	mov      r1, r0                   ; 0200ED78 0010a0e1
	ldr      r0, [pc, #0xc]           ; 0200ED7C 0c009fe5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 0200ED80 0cc09fe5
	mvn      r2, #0xfe                ; 0200ED84 fe20e0e3
	mov      r3, #1                   ; 0200ED88 0130a0e3
	bx       ip                       ; 0200ED8C 1cff2fe1
	.word    0x0215E3EC          ; 0200ED90
	; func pointer -> Sub_0200EC6C
	.word    0x0200EC6C          ; 0200ED94


Sub_0200ED98::
; Leaf function (calls nothing)
; arm at 0x0200ED98, 0x20 bytes
; called from 2 known site(s)
	.arm
	mov      r1, r0                   ; 0200ED98 0010a0e1
	ldr      r0, [pc, #0xc]           ; 0200ED9C 0c009fe5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 0200EDA0 0cc09fe5
	mov      r2, #0xff                ; 0200EDA4 ff20a0e3
	mov      r3, #0                   ; 0200EDA8 0030a0e3
	bx       ip                       ; 0200EDAC 1cff2fe1
	.word    0x0215E3F4          ; 0200EDB0
	; func pointer -> Sub_0200EC6C
	.word    0x0200EC6C          ; 0200EDB4


Sub_0200EDB8::
; Leaf function (calls nothing)
; arm at 0x0200EDB8, 0x24 bytes
; called from 0 known site(s)
	.arm
	mov      r3, r0                   ; 0200EDB8 0030a0e1
	mov      r2, r1                   ; 0200EDBC 0120a0e1
	mov      r1, r3                   ; 0200EDC0 0310a0e1
	ldr      r0, [pc, #8]             ; 0200EDC4 08009fe5
	; func pointer
	ldr      ip, [pc, #8]             ; 0200EDC8 08c09fe5
	mov      r3, #0                   ; 0200EDCC 0030a0e3
	bx       ip                       ; 0200EDD0 1cff2fe1
	.word    0x0215E3EC          ; 0200EDD4
	; func pointer -> Sub_0200EC6C
	.word    0x0200EC6C          ; 0200EDD8


Sub_0200EDDC::
; Leaf function (calls nothing)
; arm at 0x0200EDDC, 0x18 bytes
; called from 1 known site(s)
	.arm
	mov      r1, r0                   ; 0200EDDC 0010a0e1
	ldr      r0, [pc, #4]             ; 0200EDE0 04009fe5
	; func pointer
	ldr      ip, [pc, #4]             ; 0200EDE4 04c09fe5
	bx       ip                       ; 0200EDE8 1cff2fe1
	.word    0x0215E3EC          ; 0200EDEC
	; func pointer -> Sub_0200ECF8
	.word    0x0200ECF8          ; 0200EDF0


Sub_0200EDF4::
; Leaf function (calls nothing)
; arm at 0x0200EDF4, 0x18 bytes
; called from 1 known site(s)
	.arm
	mov      r1, r0                   ; 0200EDF4 0010a0e1
	ldr      r0, [pc, #4]             ; 0200EDF8 04009fe5
	; func pointer
	ldr      ip, [pc, #4]             ; 0200EDFC 04c09fe5
	bx       ip                       ; 0200EE00 1cff2fe1
	.word    0x0215E3F4          ; 0200EE04
	; func pointer -> Sub_0200ECF8
	.word    0x0200ECF8          ; 0200EE08


Sub_0200EE0C::
; Contains a loop
; arm at 0x0200EE0C, 0xA8 bytes
; calls: Sub_02007370, Power_0200EBF8, Irq_0200E4A4, Power_0200EBBC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0200EE0C f8402de9
	mov      r0, #0x360000            ; 0200EE10 3608a0e3
	bl       Sub_02007370             ; 0200EE14 55e1ffeb
	; ptr 0x02146158
	ldr      r0, [pc, #0x8c]          ; 0200EE18 8c009fe5
	mov      r1, #0xe                 ; 0200EE1C 0e10a0e3
	ldr      r4, [r0]                 ; 0200EE20 004090e5
	str      r1, [r0]                 ; 0200EE24 001080e5
	bl       Power_0200EBF8           ; 0200EE28 72ffffeb
	cmp      r0, #1                   ; 0200EE2C 010050e3
	beq      .loc_0200EEA0            ; 0200EE30 1a00000a
	mov      r0, #2                   ; 0200EE34 0200a0e3
	mov      r1, #0                   ; 0200EE38 0010a0e3
	bl       Irq_0200E4A4             ; 0200EE3C 98fdffeb
	cmp      r0, #0                   ; 0200EE40 000050e3
	beq      .loc_0200EE70            ; 0200EE44 0900000a
	ldr      r7, [pc, #0x60]          ; 0200EE48 60709fe5
	mov      r6, #2                   ; 0200EE4C 0260a0e3
	mov      r5, #0                   ; 0200EE50 0050a0e3
.loc_0200EE54:
	mov      r0, r7                   ; 0200EE54 0700a0e1
	bl       Sub_02007370             ; 0200EE58 44e1ffeb
	mov      r0, r6                   ; 0200EE5C 0600a0e1
	mov      r1, r5                   ; 0200EE60 0510a0e1
	bl       Irq_0200E4A4             ; 0200EE64 8efdffeb
	cmp      r0, #0                   ; 0200EE68 000050e3
	bne      .loc_0200EE54            ; 0200EE6C f8ffff1a
.loc_0200EE70:
	mov      r0, #1                   ; 0200EE70 0100a0e3
	bl       Power_0200EBBC           ; 0200EE74 50ffffeb
	cmp      r0, #0                   ; 0200EE78 000050e3
	bne      .loc_0200EEA0            ; 0200EE7C 0700001a
	mov      r6, #5                   ; 0200EE80 0560a0e3
	mov      r5, #1                   ; 0200EE84 0150a0e3
.loc_0200EE88:
	mov      r0, r6                   ; 0200EE88 0600a0e1
	bl       Sub_02007370             ; 0200EE8C 37e1ffeb
	mov      r0, r5                   ; 0200EE90 0500a0e1
	bl       Power_0200EBBC           ; 0200EE94 48ffffeb
	cmp      r0, #0                   ; 0200EE98 000050e3
	beq      .loc_0200EE88            ; 0200EE9C f9ffff0a
.loc_0200EEA0:
	; ptr 0x02146158
	ldr      r0, [pc, #4]             ; 0200EEA0 04009fe5
	str      r4, [r0]                 ; 0200EEA4 004080e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0200EEA8 f880bde8
	.word    0x02146158          ; 0200EEAC
	.word    0x00051D23          ; 0200EEB0


Sub_0200EEB4::
; Leaf function (calls nothing)
; arm at 0x0200EEB4, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 0200EEB4 0c109fe5
	ldr      r0, [pc, #0xc]           ; 0200EEB8 0c009fe5
	ldr      r1, [r1]                 ; 0200EEBC 001091e5
	str      r1, [r0, #8]             ; 0200EEC0 081080e5
	bx       lr                       ; 0200EEC4 1eff2fe1
	.word    0x02FFFC3C          ; 0200EEC8
	.word    0x0215E3DC          ; 0200EECC


Sub_0200EED0::
; Contains a loop
; arm at 0x0200EED0, 0x6C bytes
; calls: Thunk_02009CE0, Sub_02009E34, Sub_02009DE8
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200EED0 38402de9
	ldr      r0, [pc, #0x58]          ; 0200EED4 58009fe5
	ldrh     r1, [r0]                 ; 0200EED8 b010d0e1
	cmp      r1, #0                   ; 0200EEDC 000051e3
	popne    {r3, r4, r5, pc}         ; 0200EEE0 3880bd18
	mov      r1, #1                   ; 0200EEE4 0110a0e3
	strh     r1, [r0]                 ; 0200EEE8 b010c0e1
	mov      r1, #0                   ; 0200EEEC 0010a0e3
	str      r1, [r0, #4]             ; 0200EEF0 041080e5
	str      r1, [r0, #8]             ; 0200EEF4 081080e5
	str      r1, [r0, #0x20]          ; 0200EEF8 201080e5
	str      r1, [r0, #0xc]           ; 0200EEFC 0c1080e5
	str      r1, [r0, #0x10]          ; 0200EF00 101080e5
	bl       Thunk_02009CE0           ; 0200EF04 75ebffeb
	mov      r5, #5                   ; 0200EF08 0550a0e3
	mov      r4, #1                   ; 0200EF0C 0140a0e3
.loc_0200EF10:
	mov      r0, r5                   ; 0200EF10 0500a0e1
	mov      r1, r4                   ; 0200EF14 0410a0e1
	bl       Sub_02009E34             ; 0200EF18 c5ebffeb
	cmp      r0, #0                   ; 0200EF1C 000050e3
	beq      .loc_0200EF10            ; 0200EF20 faffff0a
	; func pointer
	ldr      r1, [pc, #0xc]           ; 0200EF24 0c109fe5
	mov      r0, r5                   ; 0200EF28 0500a0e1
	bl       Sub_02009DE8             ; 0200EF2C adebffeb
	pop      {r3, r4, r5, pc}         ; 0200EF30 3880bde8
	.word    0x0215E418          ; 0200EF34
	; func pointer -> Sub_0200F140
	.word    0x0200F140          ; 0200EF38


Sub_0200EF3C::
; General logic (not yet identified)
; arm at 0x0200EF3C, 0x70 bytes
; calls: OsDisableIrq, OsRestoreIrq, Thunk_0200F620
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0200EF3C f0412de9
	mov      r8, r0                   ; 0200EF40 0080a0e1
	mov      r7, r1                   ; 0200EF44 0170a0e1
	mov      r6, r2                   ; 0200EF48 0260a0e1
	bl       OsDisableIrq             ; 0200EF4C e8e0ffeb
	ldr      r4, [pc, #0x50]          ; 0200EF50 50409fe5
	ldr      r1, [r4, #4]             ; 0200EF54 041094e5
	cmp      r1, #0                   ; 0200EF58 000051e3
	beq      .loc_0200EF6C            ; 0200EF5C 0200000a
	bl       OsRestoreIrq             ; 0200EF60 e8e0ffeb
	mov      r0, #1                   ; 0200EF64 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0200EF68 f081bde8
.loc_0200EF6C:
	mov      r1, #1                   ; 0200EF6C 0110a0e3
	str      r1, [r4, #4]             ; 0200EF70 041084e5
	bl       OsRestoreIrq             ; 0200EF74 e3e0ffeb
	mov      r5, #0                   ; 0200EF78 0050a0e3
	str      r5, [r4, #0x18]          ; 0200EF7C 185084e5
	str      r5, [r4, #0x1c]          ; 0200EF80 1c5084e5
	str      r8, [r4, #0xc]           ; 0200EF84 0c8084e5
	str      r7, [r4, #8]             ; 0200EF88 087084e5
	str      r6, [r4, #0x14]          ; 0200EF8C 146084e5
	bl       Thunk_0200F620           ; 0200EF90 a20100eb
	cmp      r0, #0                   ; 0200EF94 000050e3
	movne    r0, r5                   ; 0200EF98 0500a011
	streq    r5, [r4, #4]             ; 0200EF9C 04508405
	moveq    r0, #3                   ; 0200EFA0 0300a003
	pop      {r4, r5, r6, r7, r8, pc} ; 0200EFA4 f081bde8
	.word    0x0215E418          ; 0200EFA8


Sub_0200EFAC::
; General logic (not yet identified)
; arm at 0x0200EFAC, 0x38 bytes
; calls: Sub_0200EF3C, Strlen_0200F5F8
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 0200EFAC 08402de9
	; func pointer
	ldr      r1, [pc, #0x24]          ; 0200EFB0 24109fe5
	mov      r2, #0                   ; 0200EFB4 0020a0e3
	bl       Sub_0200EF3C             ; 0200EFB8 dfffffeb
	ldr      r1, [pc, #0x1c]          ; 0200EFBC 1c109fe5
	cmp      r0, #0                   ; 0200EFC0 000050e3
	str      r0, [r1, #0x24]          ; 0200EFC4 240081e5
	bne      .loc_0200EFD0            ; 0200EFC8 0000001a
	bl       Strlen_0200F5F8          ; 0200EFCC 890100eb
.loc_0200EFD0:
	ldr      r0, [pc, #8]             ; 0200EFD0 08009fe5
	ldr      r0, [r0, #0x24]          ; 0200EFD4 240090e5
	pop      {r3, pc}                 ; 0200EFD8 0880bde8
	; func pointer -> Thunk_0200F5E8
	.word    0x0200F5E8          ; 0200EFDC
	.word    0x0215E418          ; 0200EFE0


Sub_0200EFE4::
; General logic (not yet identified)
; arm at 0x0200EFE4, 0x70 bytes
; calls: OsDisableIrq, OsRestoreIrq, Thunk_0200F630
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0200EFE4 f0412de9
	mov      r8, r0                   ; 0200EFE8 0080a0e1
	mov      r7, r1                   ; 0200EFEC 0170a0e1
	mov      r6, r2                   ; 0200EFF0 0260a0e1
	bl       OsDisableIrq             ; 0200EFF4 bee0ffeb
	ldr      r4, [pc, #0x50]          ; 0200EFF8 50409fe5
	ldr      r1, [r4, #4]             ; 0200EFFC 041094e5
	cmp      r1, #0                   ; 0200F000 000051e3
	beq      .loc_0200F014            ; 0200F004 0200000a
	bl       OsRestoreIrq             ; 0200F008 bee0ffeb
	mov      r0, #1                   ; 0200F00C 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0200F010 f081bde8
.loc_0200F014:
	mov      r5, #1                   ; 0200F014 0150a0e3
	str      r5, [r4, #4]             ; 0200F018 045084e5
	bl       OsRestoreIrq             ; 0200F01C b9e0ffeb
	str      r5, [r4, #0x18]          ; 0200F020 185084e5
	mov      r5, #0                   ; 0200F024 0050a0e3
	str      r5, [r4, #0x1c]          ; 0200F028 1c5084e5
	str      r8, [r4, #0xc]           ; 0200F02C 0c8084e5
	str      r7, [r4, #8]             ; 0200F030 087084e5
	str      r6, [r4, #0x14]          ; 0200F034 146084e5
	bl       Thunk_0200F630           ; 0200F038 7c0100eb
	cmp      r0, #0                   ; 0200F03C 000050e3
	movne    r0, r5                   ; 0200F040 0500a011
	streq    r5, [r4, #4]             ; 0200F044 04508405
	moveq    r0, #3                   ; 0200F048 0300a003
	pop      {r4, r5, r6, r7, r8, pc} ; 0200F04C f081bde8
	.word    0x0215E418          ; 0200F050


Sub_0200F054::
; General logic (not yet identified)
; arm at 0x0200F054, 0x38 bytes
; calls: Sub_0200EFE4, Strlen_0200F5F8
; called from 7 known site(s)
	.arm
	push     {r3, lr}                 ; 0200F054 08402de9
	; func pointer
	ldr      r1, [pc, #0x24]          ; 0200F058 24109fe5
	mov      r2, #0                   ; 0200F05C 0020a0e3
	bl       Sub_0200EFE4             ; 0200F060 dfffffeb
	ldr      r1, [pc, #0x1c]          ; 0200F064 1c109fe5
	cmp      r0, #0                   ; 0200F068 000050e3
	str      r0, [r1, #0x24]          ; 0200F06C 240081e5
	bne      .loc_0200F078            ; 0200F070 0000001a
	bl       Strlen_0200F5F8          ; 0200F074 5f0100eb
.loc_0200F078:
	ldr      r0, [pc, #8]             ; 0200F078 08009fe5
	ldr      r0, [r0, #0x24]          ; 0200F07C 240090e5
	pop      {r3, pc}                 ; 0200F080 0880bde8
	; func pointer -> Thunk_0200F5E8
	.word    0x0200F5E8          ; 0200F084
	.word    0x0215E418          ; 0200F088


Sub_0200F08C::
; General logic (not yet identified)
; arm at 0x0200F08C, 0x7C bytes
; calls: OsDisableIrq, OsRestoreIrq, Thunk_0200F610
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0200F08C f8432de9
	mov      r7, r0                   ; 0200F090 0070a0e1
	mov      r6, r1                   ; 0200F094 0160a0e1
	mov      r5, r2                   ; 0200F098 0250a0e1
	mov      r4, r3                   ; 0200F09C 0340a0e1
	bl       OsDisableIrq             ; 0200F0A0 93e0ffeb
	ldr      r8, [pc, #0x58]          ; 0200F0A4 58809fe5
	ldr      r1, [r8, #4]             ; 0200F0A8 041098e5
	cmp      r1, #0                   ; 0200F0AC 000051e3
	beq      .loc_0200F0C0            ; 0200F0B0 0200000a
	bl       OsRestoreIrq             ; 0200F0B4 93e0ffeb
	mov      r0, #1                   ; 0200F0B8 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0200F0BC f883bde8
.loc_0200F0C0:
	mov      r1, #1                   ; 0200F0C0 0110a0e3
	str      r1, [r8, #4]             ; 0200F0C4 041088e5
	bl       OsRestoreIrq             ; 0200F0C8 8ee0ffeb
	mov      r0, #2                   ; 0200F0CC 0200a0e3
	str      r0, [r8, #0x18]          ; 0200F0D0 180088e5
	mov      sb, #0                   ; 0200F0D4 0090a0e3
	str      sb, [r8, #0x1c]          ; 0200F0D8 1c9088e5
	str      r7, [r8, #0xc]           ; 0200F0DC 0c7088e5
	str      r6, [r8, #0x10]          ; 0200F0E0 106088e5
	str      r5, [r8, #8]             ; 0200F0E4 085088e5
	str      r4, [r8, #0x14]          ; 0200F0E8 144088e5
	bl       Thunk_0200F610           ; 0200F0EC 470100eb
	cmp      r0, #0                   ; 0200F0F0 000050e3
	movne    r0, sb                   ; 0200F0F4 0900a011
	streq    sb, [r8, #4]             ; 0200F0F8 04908805
	moveq    r0, #3                   ; 0200F0FC 0300a003
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0200F100 f883bde8
	.word    0x0215E418          ; 0200F104


Sub_0200F108::
; General logic (not yet identified)
; arm at 0x0200F108, 0x38 bytes
; calls: Sub_0200F08C, Strlen_0200F5F8
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0200F108 08402de9
	; func pointer
	ldr      r2, [pc, #0x24]          ; 0200F10C 24209fe5
	mov      r3, #0                   ; 0200F110 0030a0e3
	bl       Sub_0200F08C             ; 0200F114 dcffffeb
	ldr      r1, [pc, #0x1c]          ; 0200F118 1c109fe5
	cmp      r0, #0                   ; 0200F11C 000050e3
	str      r0, [r1, #0x24]          ; 0200F120 240081e5
	bne      .loc_0200F12C            ; 0200F124 0000001a
	bl       Strlen_0200F5F8          ; 0200F128 320100eb
.loc_0200F12C:
	ldr      r0, [pc, #8]             ; 0200F12C 08009fe5
	ldr      r0, [r0, #0x24]          ; 0200F130 240090e5
	pop      {r3, pc}                 ; 0200F134 0880bde8
	; func pointer -> Thunk_0200F5E8
	.word    0x0200F5E8          ; 0200F138
	.word    0x0215E418          ; 0200F13C


Sub_0200F140::
; Contains a loop
; arm at 0x0200F140, 0x440 bytes
; calls: Memcpy_0200F580, Sub_0200F998, Thunk_0200F640
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0200F140 f0412de9
	cmp      r2, #0                   ; 0200F144 000052e3
	ldr      r0, [pc, #0x420]         ; 0200F148 20049fe5
	mov      r4, #0                   ; 0200F14C 0040a0e3
	ldr      r6, [pc, #0x41c]         ; 0200F150 1c649fe5
	beq      .loc_0200F190            ; 0200F154 0d00000a
	ldr      r0, [r6, #0x1c]          ; 0200F158 1c0096e5
	cmp      r0, #0                   ; 0200F15C 000050e3
	strne    r4, [r6, #0x1c]          ; 0200F160 1c408615
	ldr      r0, [r6, #4]             ; 0200F164 040096e5
	cmp      r0, #0                   ; 0200F168 000050e3
	strne    r4, [r6, #4]             ; 0200F16C 04408615
	ldr      r2, [r6, #8]             ; 0200F170 082096e5
	cmp      r2, #0                   ; 0200F174 000052e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 0200F178 f081bd08
	str      r4, [r6, #8]             ; 0200F17C 084086e5
	ldr      r1, [r6, #0x14]          ; 0200F180 141096e5
	mov      r0, #6                   ; 0200F184 0600a0e3
	blx      r2                       ; 0200F188 32ff2fe1
	pop      {r4, r5, r6, r7, r8, pc} ; 0200F18C f081bde8
.loc_0200F190:
	and      r2, r1, #0x7f00          ; 0200F190 7f2c01e2
	lsr      r2, r2, #8               ; 0200F194 2224a0e1
	and      r2, r2, #0xff            ; 0200F198 ff2002e2
	cmp      r2, #0x30                ; 0200F19C 300052e3
	and      r1, r1, #0xff            ; 0200F1A0 ff1001e2
	bne      .loc_0200F1BC            ; 0200F1A4 0400001a
	ldr      r0, [r6, #0x20]          ; 0200F1A8 200096e5
	cmp      r0, #0                   ; 0200F1AC 000050e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 0200F1B0 f081bd08
	blx      r0                       ; 0200F1B4 30ff2fe1
	pop      {r4, r5, r6, r7, r8, pc} ; 0200F1B8 f081bde8
.loc_0200F1BC:
	cmp      r1, #0                   ; 0200F1BC 000051e3
	bne      .loc_0200F4FC            ; 0200F1C0 cd00001a
	ldr      r1, [r6, #0x18]          ; 0200F1C4 181096e5
	mov      r5, r4                   ; 0200F1C8 0450a0e1
	cmp      r1, #0xf                 ; 0200F1CC 0f0051e3
	addls    pc, pc, r1, lsl #2       ; 0200F1D0 01f18f90
	b        .loc_0200F4F0            ; 0200F1D4 c50000ea
.loc_0200F1D8:
	b        .loc_0200F218            ; 0200F1D8 0e0000ea
.loc_0200F1DC:
	b        .loc_0200F26C            ; 0200F1DC 220000ea
.loc_0200F1E0:
	b        .loc_0200F2B4            ; 0200F1E0 330000ea
.loc_0200F1E4:
	b        .loc_0200F538            ; 0200F1E4 d30000ea
.loc_0200F1E8:
	b        .loc_0200F538            ; 0200F1E8 d20000ea
.loc_0200F1EC:
	b        .loc_0200F538            ; 0200F1EC d10000ea
.loc_0200F1F0:
	b        .loc_0200F334            ; 0200F1F0 4f0000ea
.loc_0200F1F4:
	b        .loc_0200F358            ; 0200F1F4 570000ea
.loc_0200F1F8:
	b        .loc_0200F378            ; 0200F1F8 5e0000ea
.loc_0200F1FC:
	b        .loc_0200F410            ; 0200F1FC 830000ea
.loc_0200F200:
	b        .loc_0200F47C            ; 0200F200 9d0000ea
.loc_0200F204:
	b        .loc_0200F538            ; 0200F204 cb0000ea
.loc_0200F208:
	b        .loc_0200F538            ; 0200F208 ca0000ea
.loc_0200F20C:
	b        .loc_0200F538            ; 0200F20C c90000ea
.loc_0200F210:
	b        .loc_0200F538            ; 0200F210 c80000ea
.loc_0200F214:
	b        .loc_0200F538            ; 0200F214 c70000ea
.loc_0200F218:
	ldr      r7, [pc, #0x358]         ; 0200F218 58739fe5
	ldr      r8, [r6, #0xc]           ; 0200F21C 0c8096e5
	ldr      r0, [r7]                 ; 0200F220 000097e5
	lsl      r0, r0, #0x18            ; 0200F224 000ca0e1
	lsr      r0, r0, #0x18            ; 0200F228 200ca0e1
	bl       Memcpy_0200F580          ; 0200F22C d30000eb
	str      r0, [r8]                 ; 0200F230 000088e5
	ldr      r0, [r7]                 ; 0200F234 000097e5
	lsl      r0, r0, #0x13            ; 0200F238 8009a0e1
	lsr      r0, r0, #0x1b            ; 0200F23C a00da0e1
	bl       Memcpy_0200F580          ; 0200F240 ce0000eb
	str      r0, [r8, #4]             ; 0200F244 040088e5
	ldr      r0, [r7]                 ; 0200F248 000097e5
	lsl      r0, r0, #0xa             ; 0200F24C 0005a0e1
	lsr      r0, r0, #0x1a            ; 0200F250 200da0e1
	bl       Memcpy_0200F580          ; 0200F254 c90000eb
	str      r0, [r8, #8]             ; 0200F258 080088e5
	mov      r0, r8                   ; 0200F25C 0800a0e1
	bl       Sub_0200F998             ; 0200F260 cc0100eb
	str      r0, [r8, #0xc]           ; 0200F264 0c0088e5
	b        .loc_0200F538            ; 0200F268 b20000ea
.loc_0200F26C:
	ldr      r7, [pc, #0x308]         ; 0200F26C 08739fe5
	ldr      r8, [r6, #0xc]           ; 0200F270 0c8096e5
	ldr      r0, [r7]                 ; 0200F274 000097e5
	lsl      r0, r0, #0x1a            ; 0200F278 000da0e1
	lsr      r0, r0, #0x1a            ; 0200F27C 200da0e1
	bl       Memcpy_0200F580          ; 0200F280 be0000eb
	str      r0, [r8]                 ; 0200F284 000088e5
	ldr      r0, [r7]                 ; 0200F288 000097e5
	lsl      r0, r0, #0x11            ; 0200F28C 8008a0e1
	lsr      r0, r0, #0x19            ; 0200F290 a00ca0e1
	bl       Memcpy_0200F580          ; 0200F294 b90000eb
	str      r0, [r8, #4]             ; 0200F298 040088e5
	ldr      r0, [r7]                 ; 0200F29C 000097e5
.loc_0200F2A0:
	lsl      r0, r0, #9               ; 0200F2A0 8004a0e1
	lsr      r0, r0, #0x19            ; 0200F2A4 a00ca0e1
	bl       Memcpy_0200F580          ; 0200F2A8 b40000eb
	str      r0, [r8, #8]             ; 0200F2AC 080088e5
	b        .loc_0200F538            ; 0200F2B0 a00000ea
.loc_0200F2B4:
	ldr      r7, [pc, #0x2bc]         ; 0200F2B4 bc729fe5
	ldr      r8, [r6, #0xc]           ; 0200F2B8 0c8096e5
	ldr      r0, [r7]                 ; 0200F2BC 000097e5
	and      r0, r0, #0xff            ; 0200F2C0 ff0000e2
	bl       Memcpy_0200F580          ; 0200F2C4 ad0000eb
	str      r0, [r8]                 ; 0200F2C8 000088e5
	ldr      r0, [r7]                 ; 0200F2CC 000097e5
	lsl      r0, r0, #0x13            ; 0200F2D0 8009a0e1
	lsr      r0, r0, #0x1b            ; 0200F2D4 a00da0e1
	bl       Memcpy_0200F580          ; 0200F2D8 a80000eb
	str      r0, [r8, #4]             ; 0200F2DC 040088e5
	ldr      r0, [r7]                 ; 0200F2E0 000097e5
	lsl      r0, r0, #0xa             ; 0200F2E4 0005a0e1
	lsr      r0, r0, #0x1a            ; 0200F2E8 200da0e1
	bl       Memcpy_0200F580          ; 0200F2EC a30000eb
	str      r0, [r8, #8]             ; 0200F2F0 080088e5
	mov      r0, r8                   ; 0200F2F4 0800a0e1
	bl       Sub_0200F998             ; 0200F2F8 a60100eb
	str      r0, [r8, #0xc]           ; 0200F2FC 0c0088e5
	ldr      r0, [r7, #4]             ; 0200F300 040097e5
	ldr      r8, [r6, #0x10]          ; 0200F304 108096e5
	lsl      r0, r0, #0x1a            ; 0200F308 000da0e1
	lsr      r0, r0, #0x1a            ; 0200F30C 200da0e1
	bl       Memcpy_0200F580          ; 0200F310 9a0000eb
	str      r0, [r8]                 ; 0200F314 000088e5
	ldr      r0, [r7, #4]             ; 0200F318 040097e5
	lsl      r0, r0, #0x11            ; 0200F31C 8008a0e1
	lsr      r0, r0, #0x19            ; 0200F320 a00ca0e1
	bl       Memcpy_0200F580          ; 0200F324 950000eb
	str      r0, [r8, #4]             ; 0200F328 040088e5
	ldr      r0, [r7, #4]             ; 0200F32C 040097e5
	b        .loc_0200F2A0            ; 0200F330 daffffea
.loc_0200F334:
	ldrh     r0, [r0]                 ; 0200F334 b000d0e1
	ldr      r1, [r6, #0xc]           ; 0200F338 0c1096e5
	lsl      r0, r0, #0x1c            ; 0200F33C 000ea0e1
	lsr      r0, r0, #0x1c            ; 0200F340 200ea0e1
	cmp      r0, #4                   ; 0200F344 040050e3
	moveq    r0, #1                   ; 0200F348 0100a003
	streq    r0, [r1]                 ; 0200F34C 00008105
	strne    r5, [r1]                 ; 0200F350 00508115
	b        .loc_0200F538            ; 0200F354 770000ea
.loc_0200F358:
	ldrh     r0, [r0]                 ; 0200F358 b000d0e1
	ldr      r1, [r6, #0xc]           ; 0200F35C 0c1096e5
	lsl      r0, r0, #0x19            ; 0200F360 800ca0e1
	lsrs     r0, r0, #0x1f            ; 0200F364 a00fb0e1
	movne    r0, #1                   ; 0200F368 0100a013
	strne    r0, [r1]                 ; 0200F36C 00008115
	streq    r5, [r1]                 ; 0200F370 00508105
	b        .loc_0200F538            ; 0200F374 6f0000ea
.loc_0200F378:
	ldr      r7, [pc, #0x1fc]         ; 0200F378 fc719fe5
	ldr      r8, [r6, #0xc]           ; 0200F37C 0c8096e5
	ldr      r0, [r7]                 ; 0200F380 000097e5
	lsl      r0, r0, #0x1d            ; 0200F384 800ea0e1
	lsr      r0, r0, #0x1d            ; 0200F388 a00ea0e1
	str      r0, [r8]                 ; 0200F38C 000088e5
	ldr      r0, [r7]                 ; 0200F390 000097e5
	lsl      r0, r0, #0x12            ; 0200F394 0009a0e1
	lsr      r0, r0, #0x1a            ; 0200F398 200da0e1
	bl       Memcpy_0200F580          ; 0200F39C 770000eb
	str      r0, [r8, #4]             ; 0200F3A0 040088e5
	ldr      r0, [r7]                 ; 0200F3A4 000097e5
	lsl      r0, r0, #9               ; 0200F3A8 8004a0e1
	lsr      r0, r0, #0x19            ; 0200F3AC a00ca0e1
	bl       Memcpy_0200F580          ; 0200F3B0 720000eb
	str      r0, [r8, #8]             ; 0200F3B4 080088e5
	str      r5, [r8, #0xc]           ; 0200F3B8 0c5088e5
	ldr      r0, [r7]                 ; 0200F3BC 000097e5
	lsl      r0, r0, #0x18            ; 0200F3C0 000ca0e1
	lsrs     r0, r0, #0x1f            ; 0200F3C4 a00fb0e1
	ldrne    r0, [r8, #0xc]           ; 0200F3C8 0c009815
	addne    r0, r0, #1               ; 0200F3CC 01008012
	strne    r0, [r8, #0xc]           ; 0200F3D0 0c008815
	ldr      r0, [pc, #0x1a0]         ; 0200F3D4 a0019fe5
	ldr      r0, [r0]                 ; 0200F3D8 000090e5
	lsl      r0, r0, #0x10            ; 0200F3DC 0008a0e1
	lsrs     r0, r0, #0x1f            ; 0200F3E0 a00fb0e1
	ldrne    r0, [r8, #0xc]           ; 0200F3E4 0c009815
	addne    r0, r0, #2               ; 0200F3E8 02008012
	strne    r0, [r8, #0xc]           ; 0200F3EC 0c008815
	ldr      r0, [pc, #0x184]         ; 0200F3F0 84019fe5
	ldr      r0, [r0]                 ; 0200F3F4 000090e5
	lsl      r0, r0, #8               ; 0200F3F8 0004a0e1
	lsrs     r0, r0, #0x1f            ; 0200F3FC a00fb0e1
	ldrne    r0, [r8, #0xc]           ; 0200F400 0c009815
	addne    r0, r0, #4               ; 0200F404 04008012
	strne    r0, [r8, #0xc]           ; 0200F408 0c008815
	b        .loc_0200F538            ; 0200F40C 490000ea
.loc_0200F410:
	ldr      r2, [r6, #0x1c]          ; 0200F410 1c2096e5
	cmp      r2, #0                   ; 0200F414 000052e3
	bne      .loc_0200F474            ; 0200F418 1500001a
	ldr      r1, [r6, #0xc]           ; 0200F41C 0c1096e5
	ldr      r1, [r1]                 ; 0200F420 001091e5
	cmp      r1, #1                   ; 0200F424 010051e3
	ldrh     r1, [r0]                 ; 0200F428 b010d0e1
	lsl      r1, r1, #0x1c            ; 0200F42C 011ea0e1
	bne      .loc_0200F458            ; 0200F430 0800001a
	lsr      r1, r1, #0x1c            ; 0200F434 211ea0e1
	cmp      r1, #4                   ; 0200F438 040051e3
	beq      .loc_0200F538            ; 0200F43C 3d00000a
	add      r1, r2, #1               ; 0200F440 011082e2
	str      r1, [r6, #0x1c]          ; 0200F444 1c1086e5
	ldrh     r1, [r0]                 ; 0200F448 b010d0e1
	bic      r1, r1, #0xf             ; 0200F44C 0f10c1e3
	orr      r1, r1, #4               ; 0200F450 041081e3
	b        .loc_0200F4D4            ; 0200F454 1e0000ea
.loc_0200F458:
	lsrs     r1, r1, #0x1c            ; 0200F458 211eb0e1
	beq      .loc_0200F538            ; 0200F45C 3500000a
	add      r1, r2, #1               ; 0200F460 011082e2
	str      r1, [r6, #0x1c]          ; 0200F464 1c1086e5
	ldrh     r1, [r0]                 ; 0200F468 b010d0e1
	bic      r1, r1, #0xf             ; 0200F46C 0f10c1e3
	b        .loc_0200F4D4            ; 0200F470 170000ea
.loc_0200F474:
	str      r5, [r6, #0x1c]          ; 0200F474 1c5086e5
	b        .loc_0200F538            ; 0200F478 2e0000ea
.loc_0200F47C:
	ldr      r2, [r6, #0x1c]          ; 0200F47C 1c2096e5
	cmp      r2, #0                   ; 0200F480 000052e3
	bne      .loc_0200F4EC            ; 0200F484 1800001a
	ldr      r1, [r6, #0xc]           ; 0200F488 0c1096e5
	ldr      r1, [r1]                 ; 0200F48C 001091e5
	cmp      r1, #1                   ; 0200F490 010051e3
	ldrh     r1, [r0]                 ; 0200F494 b010d0e1
	lsl      r1, r1, #0x19            ; 0200F498 811ca0e1
	bne      .loc_0200F4BC            ; 0200F49C 0600001a
	lsrs     r1, r1, #0x1f            ; 0200F4A0 a11fb0e1
	bne      .loc_0200F538            ; 0200F4A4 2300001a
	add      r1, r2, #1               ; 0200F4A8 011082e2
	str      r1, [r6, #0x1c]          ; 0200F4AC 1c1086e5
	ldrh     r1, [r0]                 ; 0200F4B0 b010d0e1
	orr      r1, r1, #0x40            ; 0200F4B4 401081e3
	b        .loc_0200F4D4            ; 0200F4B8 050000ea
.loc_0200F4BC:
	lsrs     r1, r1, #0x1f            ; 0200F4BC a11fb0e1
	beq      .loc_0200F538            ; 0200F4C0 1c00000a
	add      r1, r2, #1               ; 0200F4C4 011082e2
	str      r1, [r6, #0x1c]          ; 0200F4C8 1c1086e5
	ldrh     r1, [r0]                 ; 0200F4CC b010d0e1
	bic      r1, r1, #0x40            ; 0200F4D0 4010c1e3
.loc_0200F4D4:
	strh     r1, [r0]                 ; 0200F4D4 b010c0e1
	bl       Thunk_0200F640           ; 0200F4D8 580000eb
	cmp      r0, #0                   ; 0200F4DC 000050e3
	streq    r5, [r6, #0x1c]          ; 0200F4E0 1c508605
	moveq    r5, #3                   ; 0200F4E4 0350a003
	b        .loc_0200F538            ; 0200F4E8 120000ea
.loc_0200F4EC:
	b        .loc_0200F474            ; 0200F4EC e0ffffea
.loc_0200F4F0:
	str      r4, [r6, #0x1c]          ; 0200F4F0 1c4086e5
.loc_0200F4F4:
	mov      r5, #4                   ; 0200F4F4 0450a0e3
	b        .loc_0200F538            ; 0200F4F8 0e0000ea
.loc_0200F4FC:
	str      r4, [r6, #0x1c]          ; 0200F4FC 1c4086e5
	cmp      r1, #4                   ; 0200F500 040051e3
	addls    pc, pc, r1, lsl #2       ; 0200F504 01f18f90
	b        .loc_0200F534            ; 0200F508 090000ea
.loc_0200F50C:
	b        .loc_0200F534            ; 0200F50C 080000ea
.loc_0200F510:
	b        .loc_0200F520            ; 0200F510 020000ea
.loc_0200F514:
	b        .loc_0200F524            ; 0200F514 020000ea
.loc_0200F518:
	b        .loc_0200F52C            ; 0200F518 030000ea
.loc_0200F51C:
	b        .loc_0200F534            ; 0200F51C 040000ea
.loc_0200F520:
	b        .loc_0200F4F4            ; 0200F520 f3ffffea
.loc_0200F524:
	mov      r5, #5                   ; 0200F524 0550a0e3
	b        .loc_0200F538            ; 0200F528 020000ea
.loc_0200F52C:
	mov      r5, #1                   ; 0200F52C 0150a0e3
	b        .loc_0200F538            ; 0200F530 000000ea
.loc_0200F534:
	mov      r5, #6                   ; 0200F534 0650a0e3
.loc_0200F538:
	ldr      r0, [r6, #0x1c]          ; 0200F538 1c0096e5
	cmp      r0, #0                   ; 0200F53C 000050e3
	popne    {r4, r5, r6, r7, r8, pc} ; 0200F540 f081bd18
	ldr      r0, [r6, #4]             ; 0200F544 040096e5
	cmp      r0, #0                   ; 0200F548 000050e3
	strne    r4, [r6, #4]             ; 0200F54C 04408615
	ldr      r2, [r6, #8]             ; 0200F550 082096e5
	cmp      r2, #0                   ; 0200F554 000052e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 0200F558 f081bd08
	str      r4, [r6, #8]             ; 0200F55C 084086e5
	ldr      r1, [r6, #0x14]          ; 0200F560 141096e5
	mov      r0, r5                   ; 0200F564 0500a0e1
	blx      r2                       ; 0200F568 32ff2fe1
	pop      {r4, r5, r6, r7, r8, pc} ; 0200F56C f081bde8
	.word    0x02FFFDEA          ; 0200F570
	.word    0x0215E418          ; 0200F574
	.word    0x02FFFDE8          ; 0200F578
	.word    0x02FFFDEC          ; 0200F57C


Memcpy_0200F580::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0200F580, 0x68 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0200F580 10402de9
	mov      ip, #0                   ; 0200F584 00c0a0e3
	mov      r2, ip                   ; 0200F588 0c20a0e1
.loc_0200F58C:
	lsl      r1, r2, #2               ; 0200F58C 0211a0e1
	lsr      r1, r0, r1               ; 0200F590 3011a0e1
	and      r1, r1, #0xf             ; 0200F594 0f1001e2
	cmp      r1, #0xa                 ; 0200F598 0a0051e3
	movhs    r0, #0                   ; 0200F59C 0000a023
	pophs    {r4, pc}                 ; 0200F5A0 1080bd28
	add      r2, r2, #1               ; 0200F5A4 012082e2
	cmp      r2, #8                   ; 0200F5A8 080052e3
	blt      .loc_0200F58C            ; 0200F5AC f6ffffba
	mov      r4, #0                   ; 0200F5B0 0040a0e3
	mov      lr, #1                   ; 0200F5B4 01e0a0e3
	mov      r2, #0xa                 ; 0200F5B8 0a20a0e3
.loc_0200F5BC:
	lsl      r1, r4, #2               ; 0200F5BC 0411a0e1
	lsr      r1, r0, r1               ; 0200F5C0 3011a0e1
	and      r3, r1, #0xf             ; 0200F5C4 0f3001e2
	mul      r1, lr, r2               ; 0200F5C8 9e0201e0
	mla      ip, lr, r3, ip           ; 0200F5CC 9ec32ce0
	add      r4, r4, #1               ; 0200F5D0 014084e2
	mov      lr, r1                   ; 0200F5D4 01e0a0e1
	cmp      r4, #8                   ; 0200F5D8 080054e3
	blt      .loc_0200F5BC            ; 0200F5DC f6ffffba
	mov      r0, ip                   ; 0200F5E0 0c00a0e1
	pop      {r4, pc}                 ; 0200F5E4 1080bde8


Thunk_0200F5E8::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200F5E8, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 0200F5E8 04109fe5
	str      r0, [r1, #0x24]          ; 0200F5EC 240081e5
	bx       lr                       ; 0200F5F0 1eff2fe1
	.word    0x0215E418          ; 0200F5F4


Strlen_0200F5F8::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0200F5F8, 0x18 bytes, class: strlen
; called from 3 known site(s)
	.arm
	ldr      ip, [pc, #0xc]           ; 0200F5F8 0cc09fe5
.loc_0200F5FC:
	ldr      r0, [ip]                 ; 0200F5FC 00009ce5
	cmp      r0, #1                   ; 0200F600 010050e3
	beq      .loc_0200F5FC            ; 0200F604 fcffff0a
	bx       lr                       ; 0200F608 1eff2fe1
	.word    0x0215E41C          ; 0200F60C


Thunk_0200F610::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200F610, 0x10 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 0200F610 04c09fe5
	mov      r0, #0x10                ; 0200F614 1000a0e3
	bx       ip                       ; 0200F618 1cff2fe1
	; func pointer -> Ipc_0200F650
	.word    0x0200F650          ; 0200F61C


Thunk_0200F620::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200F620, 0x10 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 0200F620 04c09fe5
	mov      r0, #0x11                ; 0200F624 1100a0e3
	bx       ip                       ; 0200F628 1cff2fe1
	; func pointer -> Ipc_0200F650
	.word    0x0200F650          ; 0200F62C


Thunk_0200F630::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200F630, 0x10 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 0200F630 04c09fe5
	mov      r0, #0x12                ; 0200F634 1200a0e3
	bx       ip                       ; 0200F638 1cff2fe1
	; func pointer -> Ipc_0200F650
	.word    0x0200F650          ; 0200F63C


Thunk_0200F640::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200F640, 0x10 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 0200F640 04c09fe5
	mov      r0, #0x27                ; 0200F644 2700a0e3
	bx       ip                       ; 0200F648 1cff2fe1
	; func pointer -> Ipc_0200F650
	.word    0x0200F650          ; 0200F64C


Ipc_0200F650::
; General logic (not yet identified)
; arm at 0x0200F650, 0x2C bytes, class: ipc
; calls: Ipc_02009E58
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0200F650 10402de9
	lsl      r0, r0, #8               ; 0200F654 0004a0e1
	mov      r4, #0                   ; 0200F658 0040a0e3
	and      r1, r0, #0x7f00          ; 0200F65C 7f1c00e2
	mov      r2, r4                   ; 0200F660 0420a0e1
	mov      r0, #5                   ; 0200F664 0500a0e3
	bl       Ipc_02009E58             ; 0200F668 fae9ffeb
	cmp      r0, #0                   ; 0200F66C 000050e3
	movge    r4, #1                   ; 0200F670 0140a0a3
	mov      r0, r4                   ; 0200F674 0400a0e1
	pop      {r4, pc}                 ; 0200F678 1080bde8


Sub_0200F67C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0200F67C, 0x94 bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [r0]                 ; 0200F67C 003090e5
	cmp      r3, #0x64                ; 0200F680 640053e3
	bhs      .loc_0200F6CC            ; 0200F684 1000002a
	ldr      r2, [r0, #4]             ; 0200F688 042090e5
	cmp      r2, #1                   ; 0200F68C 010052e3
	blo      .loc_0200F6CC            ; 0200F690 0d00003a
	cmp      r2, #0xc                 ; 0200F694 0c0052e3
	bhi      .loc_0200F6CC            ; 0200F698 0b00008a
	ldr      r1, [r0, #8]             ; 0200F69C 081090e5
	cmp      r1, #1                   ; 0200F6A0 010051e3
	blo      .loc_0200F6CC            ; 0200F6A4 0800003a
	cmp      r1, #0x1f                ; 0200F6A8 1f0051e3
	bhi      .loc_0200F6CC            ; 0200F6AC 0600008a
	ldr      r0, [r0, #0xc]           ; 0200F6B0 0c0090e5
	cmp      r0, #7                   ; 0200F6B4 070050e3
	bge      .loc_0200F6CC            ; 0200F6B8 030000aa
	cmp      r2, #1                   ; 0200F6BC 010052e3
	blo      .loc_0200F6CC            ; 0200F6C0 0100003a
	cmp      r2, #0xc                 ; 0200F6C4 0c0052e3
	bls      .loc_0200F6D4            ; 0200F6C8 0100009a
.loc_0200F6CC:
	mvn      r0, #0                   ; 0200F6CC 0000e0e3
	bx       lr                       ; 0200F6D0 1eff2fe1
.loc_0200F6D4:
	; ptr 0x02146158
	ldr      r0, [pc, #0x2c]          ; 0200F6D4 2c009fe5
	sub      r1, r1, #1               ; 0200F6D8 011041e2
	ldr      r0, [r0, r2, lsl #2]     ; 0200F6DC 020190e7
	cmp      r2, #3                   ; 0200F6E0 030052e3
	add      r2, r1, r0               ; 0200F6E4 002081e0
	blo      .loc_0200F6F4            ; 0200F6E8 0100003a
	tst      r3, #3                   ; 0200F6EC 030013e3
	addeq    r2, r2, #1               ; 0200F6F0 01208202
.loc_0200F6F4:
	ldr      r0, [pc, #0x10]          ; 0200F6F4 10009fe5
	add      r1, r3, #3               ; 0200F6F8 031083e2
	mla      r0, r3, r0, r2           ; 0200F6FC 932020e0
	add      r0, r0, r1, lsr #2       ; 0200F700 210180e0
	bx       lr                       ; 0200F704 1eff2fe1
	.word    0x02146158          ; 0200F708
	.word    0x0000016D          ; 0200F70C


Sub_0200F710::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0200F710, 0x18 bytes
; called from 1 known site(s)
	.arm
	mov      r1, #0x3c                ; 0200F710 3c10a0e3
	ldm      r0, {r2, r3}             ; 0200F714 0c0090e8
	mla      r3, r2, r1, r3           ; 0200F718 923123e0
	ldr      r0, [r0, #8]             ; 0200F71C 080090e5
	mla      r0, r3, r1, r0           ; 0200F720 930120e0
	bx       lr                       ; 0200F724 1eff2fe1


Sub_0200F728::
; Uses multiply instructions
; arm at 0x0200F728, 0x5C bytes
; calls: Sub_0200F67C, Sub_0200F710
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0200F728 70402de9
	mov      r6, r1                   ; 0200F72C 0160a0e1
	bl       Sub_0200F67C             ; 0200F730 d1ffffeb
	mov      r4, r0                   ; 0200F734 0040a0e1
	mvn      r5, #0                   ; 0200F738 0050e0e3
	cmp      r4, r5                   ; 0200F73C 050054e1
	moveq    r0, r5                   ; 0200F740 0500a001
	moveq    r1, r5                   ; 0200F744 0510a001
	popeq    {r4, r5, r6, pc}         ; 0200F748 7080bd08
	mov      r0, r6                   ; 0200F74C 0600a0e1
	bl       Sub_0200F710             ; 0200F750 eeffffeb
	cmp      r0, r5                   ; 0200F754 050050e1
	moveq    r1, r5                   ; 0200F758 0510a001
	beq      .loc_0200F778            ; 0200F75C 0500000a
	ldr      r1, [pc, #0x18]          ; 0200F760 18109fe5
	asr      r2, r4, #0x1f            ; 0200F764 c42fa0e1
	umull    ip, r3, r4, r1           ; 0200F768 94c183e0
	mla      r3, r2, r1, r3           ; 0200F76C 923123e0
	adds     r5, r0, ip               ; 0200F770 0c5090e0
	adc      r1, r3, r0, asr #31      ; 0200F774 c01fa3e0
.loc_0200F778:
	mov      r0, r5                   ; 0200F778 0500a0e1
	pop      {r4, r5, r6, pc}         ; 0200F77C 7080bde8
	.word    0x00015180          ; 0200F780


Sub_0200F784::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0200F784, 0x100 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0200F784 10402de9
	ldr      r2, [pc, #0xe4]          ; 0200F788 e4209fe5
	cmp      r1, #0                   ; 0200F78C 000051e3
	movlt    r1, #0                   ; 0200F790 0010a0b3
	cmp      r1, r2                   ; 0200F794 020051e1
	movgt    r1, r2                   ; 0200F798 0210a0c1
	ldr      r3, [pc, #0xd4]          ; 0200F79C d4309fe5
	add      lr, r1, #6               ; 0200F7A0 06e081e2
	smull    r2, r4, r3, lr           ; 0200F7A4 932ec4e0
	add      r4, lr, r4               ; 0200F7A8 04408ee0
	lsr      r2, lr, #0x1f            ; 0200F7AC ae2fa0e1
	add      r4, r2, r4, asr #2       ; 0200F7B0 444182e0
	mov      ip, #7                   ; 0200F7B4 07c0a0e3
	smull    r2, r3, ip, r4           ; 0200F7B8 9c24c3e0
	sub      r4, lr, r2               ; 0200F7BC 02404ee0
	ldr      r2, [pc, #0xb4]          ; 0200F7C0 b4209fe5
	str      r4, [r0, #0xc]           ; 0200F7C4 0c4080e5
	mov      r3, #0                   ; 0200F7C8 0030a0e3
.loc_0200F7CC:
	tst      r3, #3                   ; 0200F7CC 030013e3
	addeq    ip, r2, #1               ; 0200F7D0 01c08202
	movne    ip, r2                   ; 0200F7D4 02c0a011
	mov      r4, r1                   ; 0200F7D8 0140a0e1
	subs     r1, r1, ip               ; 0200F7DC 0c1051e0
	movmi    r1, r4                   ; 0200F7E0 0410a041
	bmi      .loc_0200F7F4            ; 0200F7E4 0200004a
	add      r3, r3, #1               ; 0200F7E8 013083e2
	cmp      r3, #0x63                ; 0200F7EC 630053e3
	blo      .loc_0200F7CC            ; 0200F7F0 f5ffff3a
.loc_0200F7F4:
	ldr      r2, [pc, #0x80]          ; 0200F7F4 80209fe5
	str      r3, [r0]                 ; 0200F7F8 003080e5
	cmp      r1, r2                   ; 0200F7FC 020051e1
	movgt    r1, r2                   ; 0200F800 0210a0c1
	tst      r3, #3                   ; 0200F804 030013e3
	bne      .loc_0200F838            ; 0200F808 0a00001a
	cmp      r1, #0x3c                ; 0200F80C 3c0051e3
	bge      .loc_0200F834            ; 0200F810 070000aa
	cmp      r1, #0x1f                ; 0200F814 1f0051e3
	movlt    r2, #1                   ; 0200F818 0120a0b3
	subge    r1, r1, #0x1f            ; 0200F81C 1f1041a2
	movge    r2, #2                   ; 0200F820 0220a0a3
	add      r1, r1, #1               ; 0200F824 011081e2
	str      r2, [r0, #4]             ; 0200F828 042080e5
	str      r1, [r0, #8]             ; 0200F82C 081080e5
	pop      {r4, pc}                 ; 0200F830 1080bde8
.loc_0200F834:
	sub      r1, r1, #1               ; 0200F834 011041e2
.loc_0200F838:
	; ptr 0x0214615C
	ldr      r3, [pc, #0x40]          ; 0200F838 40309fe5
	mov      r4, #0xb                 ; 0200F83C 0b40a0e3
.loc_0200F840:
	ldr      r2, [r3, r4, lsl #2]     ; 0200F840 042193e7
	cmp      r1, r2                   ; 0200F844 020051e1
	blt      .loc_0200F868            ; 0200F848 060000ba
	add      r2, r4, #1               ; 0200F84C 012084e2
	str      r2, [r0, #4]             ; 0200F850 042080e5
	ldr      r2, [r3, r4, lsl #2]     ; 0200F854 042193e7
	sub      r1, r1, r2               ; 0200F858 021041e0
	add      r1, r1, #1               ; 0200F85C 011081e2
	str      r1, [r0, #8]             ; 0200F860 081080e5
	pop      {r4, pc}                 ; 0200F864 1080bde8
.loc_0200F868:
	subs     r4, r4, #1               ; 0200F868 014054e2
	bpl      .loc_0200F840            ; 0200F86C f3ffff5a
	pop      {r4, pc}                 ; 0200F870 1080bde8
	.word    0x00008EAC          ; 0200F874
	.word    0x92492493          ; 0200F878
	.word    0x0000016D          ; 0200F87C
	.word    0x0214615C          ; 0200F880


Sub_0200F884::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0200F884, 0x80 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0200F884 70402de9
	ldr      r2, [pc, #0x6c]          ; 0200F888 6c209fe5
	cmp      r1, #0                   ; 0200F88C 000051e3
	movlt    r1, #0                   ; 0200F890 0010a0b3
	cmp      r1, r2                   ; 0200F894 020051e1
	movgt    r1, r2                   ; 0200F898 0210a0c1
	ldr      lr, [pc, #0x5c]          ; 0200F89C 5ce09fe5
	lsr      ip, r1, #0x1f            ; 0200F8A0 a1cfa0e1
	smull    r3, r2, lr, r1           ; 0200F8A4 9e31c2e0
	smull    r3, r6, lr, r1           ; 0200F8A8 9e31c6e0
	add      r2, r1, r2               ; 0200F8AC 022081e0
	add      r2, ip, r2, asr #5       ; 0200F8B0 c2228ce0
	smull    r3, r5, lr, r2           ; 0200F8B4 9e32c5e0
	smull    r3, r4, lr, r2           ; 0200F8B8 9e32c4e0
	add      r6, r1, r6               ; 0200F8BC 066081e0
	add      r5, r2, r5               ; 0200F8C0 055082e0
	lsr      r3, r2, #0x1f            ; 0200F8C4 a23fa0e1
	add      r4, r2, r4               ; 0200F8C8 044082e0
	add      r4, r3, r4, asr #5       ; 0200F8CC c44283e0
	add      r6, ip, r6, asr #5       ; 0200F8D0 c6628ce0
	mov      lr, #0x3c                ; 0200F8D4 3ce0a0e3
	add      r5, r3, r5, asr #5       ; 0200F8D8 c55283e0
	smull    r3, ip, lr, r6           ; 0200F8DC 9e36cce0
	sub      r6, r1, r3               ; 0200F8E0 036041e0
	smull    r1, r3, lr, r5           ; 0200F8E4 9e15c3e0
	sub      r5, r2, r1               ; 0200F8E8 015042e0
	str      r4, [r0]                 ; 0200F8EC 004080e5
	str      r6, [r0, #8]             ; 0200F8F0 086080e5
	str      r5, [r0, #4]             ; 0200F8F4 045080e5
	pop      {r4, r5, r6, pc}         ; 0200F8F8 7080bde8
	.word    0x0001517F          ; 0200F8FC
	.word    0x88888889          ; 0200F900


Sub_0200F904::
; General logic (not yet identified)
; arm at 0x0200F904, 0x94 bytes
; calls: Sub_02023D40, Sub_0200F884, Sub_02023D50, Sub_0200F784
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0200F904 f8432de9
	mov      r5, r2                   ; 0200F908 0250a0e1
	mov      r4, r3                   ; 0200F90C 0340a0e1
	subs     r2, r5, #0               ; 0200F910 002055e2
	sbcs     r2, r4, #0               ; 0200F914 0020d4e2
	mov      r2, #0                   ; 0200F918 0020a0e3
	mov      r7, r0                   ; 0200F91C 0070a0e1
	mov      r6, r1                   ; 0200F920 0160a0e1
	movlt    r5, r2                   ; 0200F924 0250a0b1
	movlt    r4, r2                   ; 0200F928 0240a0b1
	blt      .loc_0200F944            ; 0200F92C 040000ba
	ldr      r1, [pc, #0x58]          ; 0200F930 58109fe5
	subs     r0, r1, r5               ; 0200F934 050051e0
	sbcs     r0, r2, r4               ; 0200F938 0400d2e0
	movlt    r5, r1                   ; 0200F93C 0150a0b1
	movlt    r4, r2                   ; 0200F940 0240a0b1
.loc_0200F944:
	ldr      sb, [pc, #0x48]          ; 0200F944 48909fe5
	mov      r8, #0                   ; 0200F948 0080a0e3
	mov      r0, r5                   ; 0200F94C 0500a0e1
	mov      r1, r4                   ; 0200F950 0410a0e1
	mov      r2, sb                   ; 0200F954 0920a0e1
	mov      r3, r8                   ; 0200F958 0830a0e1
	bl       Sub_02023D40             ; 0200F95C f75000eb
	mov      r1, r0                   ; 0200F960 0010a0e1
	mov      r0, r6                   ; 0200F964 0600a0e1
	bl       Sub_0200F884             ; 0200F968 c5ffffeb
	mov      r0, r5                   ; 0200F96C 0500a0e1
	mov      r1, r4                   ; 0200F970 0410a0e1
	mov      r2, sb                   ; 0200F974 0920a0e1
	mov      r3, r8                   ; 0200F978 0830a0e1
	bl       Sub_02023D50             ; 0200F97C f35000eb
	mov      r1, r0                   ; 0200F980 0010a0e1
	mov      r0, r7                   ; 0200F984 0700a0e1
	bl       Sub_0200F784             ; 0200F988 7dffffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0200F98C f883bde8
	.word    0xBC19137F          ; 0200F990
	.word    0x00015180          ; 0200F994


Sub_0200F998::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0200F998, 0xBC bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0200F998 70402de9
	ldr      r1, [r0, #4]             ; 0200F99C 041090e5
	ldr      r2, [r0]                 ; 0200F9A0 002090e5
	sub      r1, r1, #2               ; 0200F9A4 021041e2
	cmp      r1, #1                   ; 0200F9A8 010051e3
	add      ip, r2, #0x7d0           ; 0200F9AC 7dce82e2
	sublt    ip, ip, #1               ; 0200F9B0 01c04cb2
	ldr      r6, [pc, #0x8c]          ; 0200F9B4 8c609fe5
	ldr      lr, [r0, #8]             ; 0200F9B8 08e090e5
	smull    r3, r2, r6, ip           ; 0200F9BC 963cc2e0
	smull    r4, r3, r6, ip           ; 0200F9C0 964cc3e0
	lsr      r5, ip, #0x1f            ; 0200F9C4 ac5fa0e1
	add      r3, r5, r3, asr #5       ; 0200F9C8 c33285e0
	add      r2, r5, r2, asr #5       ; 0200F9CC c22285e0
	mov      r5, #0x64                ; 0200F9D0 6450a0e3
	smull    r2, r4, r5, r2           ; 0200F9D4 9522c4e0
	sub      r2, ip, r2               ; 0200F9D8 02204ce0
	addlt    r1, r1, #0xc             ; 0200F9DC 0c1081b2
	mov      r0, #0x1a                ; 0200F9E0 1a00a0e3
	mul      r0, r1, r0               ; 0200F9E4 910000e0
	sub      r1, r0, #2               ; 0200F9E8 021040e2
	ldr      r0, [pc, #0x58]          ; 0200F9EC 58009fe5
	lsr      r5, r1, #0x1f            ; 0200F9F0 a15fa0e1
	smull    r1, ip, r0, r1           ; 0200F9F4 9011cce0
	add      ip, r5, ip, asr #2       ; 0200F9F8 4cc185e0
	asr      r4, r2, #1               ; 0200F9FC c240a0e1
	add      r0, lr, ip               ; 0200FA00 0c008ee0
	add      r1, r2, r4, lsr #30      ; 0200FA04 241f82e0
	add      r2, r2, r0               ; 0200FA08 002082e0
	asr      r6, r3, #1               ; 0200FA0C c360a0e1
	add      r0, r3, r6, lsr #30      ; 0200FA10 260f83e0
	add      r1, r2, r1, asr #2       ; 0200FA14 411182e0
	add      r1, r1, r0, asr #2       ; 0200FA18 401181e0
	add      r0, r3, r3, lsl #2       ; 0200FA1C 030183e0
	add      r4, r1, r0               ; 0200FA20 004081e0
	ldr      r3, [pc, #0x24]          ; 0200FA24 24309fe5
	lsr      r1, r4, #0x1f            ; 0200FA28 a41fa0e1
	smull    r2, r0, r3, r4           ; 0200FA2C 9324c0e0
	add      r0, r4, r0               ; 0200FA30 000084e0
	add      r0, r1, r0, asr #2       ; 0200FA34 400181e0
	mov      r2, #7                   ; 0200FA38 0720a0e3
	smull    r0, r1, r2, r0           ; 0200FA3C 9200c1e0
	sub      r0, r4, r0               ; 0200FA40 000044e0
	pop      {r4, r5, r6, pc}         ; 0200FA44 7080bde8
	.word    0x51EB851F          ; 0200FA48
	.word    0x66666667          ; 0200FA4C
	.word    0x92492493          ; 0200FA50


Display_0200FA54::
; General logic (not yet identified)
; arm at 0x0200FA54, 0x58 bytes, class: display
; calls: Sub_020077AC, Display_02007024
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0200FA54 18402de9
	sub      sp, sp, #4               ; 0200FA58 04d04de2
	mov      r4, r0                   ; 0200FA5C 0040a0e1
	ldr      r0, [r4, #0x38]          ; 0200FA60 380094e5
	ldr      r1, [r4, #0x34]          ; 0200FA64 341094e5
	blx      r1                       ; 0200FA68 31ff2fe1
	cmp      r0, #0                   ; 0200FA6C 000050e3
	beq      .loc_0200FA88            ; 0200FA70 0400000a
	mov      r0, r4                   ; 0200FA74 0400a0e1
	mov      r1, #1                   ; 0200FA78 0110a0e3
	bl       Sub_020077AC             ; 0200FA7C 4adfffeb
	add      sp, sp, #4               ; 0200FA80 04d08de2
	pop      {r3, r4, pc}             ; 0200FA84 1880bde8
.loc_0200FA88:
	mov      r1, #0xc0                ; 0200FA88 c010a0e3
	; func pointer
	ldr      r3, [pc, #0x14]          ; 0200FA8C 14309fe5
	add      r0, r4, #0xc             ; 0200FA90 0c0084e2
	add      r2, r1, #0x47            ; 0200FA94 472081e2
	str      r4, [sp]                 ; 0200FA98 00408de5
	bl       Display_02007024         ; 0200FA9C 60ddffeb
	add      sp, sp, #4               ; 0200FAA0 04d08de2
	pop      {r3, r4, pc}             ; 0200FAA4 1880bde8
	; func pointer -> Display_0200FA54
	.word    0x0200FA54          ; 0200FAA8


Sub_0200FAAC::
; General logic (not yet identified)
; arm at 0x0200FAAC, 0x1C bytes
; calls: Sub_02004E70
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0200FAAC 08402de9
	ldrh     r0, [r0]                 ; 0200FAB0 b000d0e1
	bl       Sub_02004E70             ; 0200FAB4 edd4ffeb
	cmp      r0, #0                   ; 0200FAB8 000050e3
	moveq    r0, #1                   ; 0200FABC 0100a003
	movne    r0, #0                   ; 0200FAC0 0000a013
	pop      {r3, pc}                 ; 0200FAC4 0880bde8


Sub_0200FAC8::
; General logic (not yet identified)
; arm at 0x0200FAC8, 0xF4 bytes
; calls: Sub_020073AC, MiCpuCopy8, Sub_0200FE4C, Sub_020053CC, Sub_02005764, CacheMpu_0200FE74, Sub_02011090, Thunk_0200FC00 ...
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0200FAC8 70402de9
	sub      sp, sp, #8               ; 0200FACC 08d04de2
	ldr      r5, [pc, #0xd4]          ; 0200FAD0 d4509fe5
	ldr      r0, [r5, #4]             ; 0200FAD4 040095e5
	cmp      r0, #0                   ; 0200FAD8 000050e3
	addne    sp, sp, #8               ; 0200FADC 08d08d12
	popne    {r4, r5, r6, pc}         ; 0200FAE0 7080bd18
	mov      r0, #1                   ; 0200FAE4 0100a0e3
	str      r0, [r5, #4]             ; 0200FAE8 040085e5
	bl       Sub_020073AC             ; 0200FAEC 2edeffeb
	cmp      r0, #1                   ; 0200FAF0 010050e3
	bne      .loc_0200FB08            ; 0200FAF4 0300001a
	ldr      r0, [pc, #0xb0]          ; 0200FAF8 b0009fe5
	mov      r2, #0x160               ; 0200FAFC 162ea0e3
	sub      r1, r0, #0x380           ; 0200FB00 0e1d40e2
	bl       MiCpuCopy8               ; 0200FB04 7de1ffeb
.loc_0200FB08:
	mov      r4, #0                   ; 0200FB08 0040a0e3
	ldr      r0, [pc, #0xa0]          ; 0200FB0C a0009fe5
	sub      r3, r4, #1               ; 0200FB10 013044e2
	mov      r6, #0x400               ; 0200FB14 016ba0e3
	mov      r2, #0x2400              ; 0200FB18 092ba0e3
	mov      r1, #4                   ; 0200FB1C 0410a0e3
	str      r4, [r5, #0x4fc]         ; 0200FB20 fc4485e5
	str      r4, [r5, #0x500]         ; 0200FB24 004585e5
	str      r4, [r5, #0x504]         ; 0200FB28 044585e5
	str      r3, [r5, #0x508]         ; 0200FB2C 083585e5
	str      r4, [r5, #0x50c]         ; 0200FB30 0c4585e5
	str      r6, [r5, #0xc]           ; 0200FB34 0c6085e5
	str      r2, [r5, #0x10]          ; 0200FB38 102085e5
	str      r4, [r0]                 ; 0200FB3C 004080e5
	str      r1, [r5, #8]             ; 0200FB40 081085e5
	bl       Sub_0200FE4C             ; 0200FB44 c00000eb
	add      r3, r5, #0xe8            ; 0200FB48 e83085e2
	str      r4, [r5, #0x4ec]         ; 0200FB4C ec4485e5
	str      r4, [r5, #0x4f0]         ; 0200FB50 f04485e5
	str      r4, [r5, #0x4f8]         ; 0200FB54 f84485e5
	str      r4, [r5, #0x4f4]         ; 0200FB58 f44485e5
	str      r6, [sp]                 ; 0200FB5C 00608de5
	ldr      ip, [r5, #8]             ; 0200FB60 08c095e5
	; func pointer
	ldr      r1, [pc, #0x4c]          ; 0200FB64 4c109fe5
	mov      r2, r4                   ; 0200FB68 0420a0e1
	add      r0, r5, #0x28            ; 0200FB6C 280085e2
	add      r3, r3, #0x400           ; 0200FB70 013b83e2
	str      ip, [sp, #4]             ; 0200FB74 04c08de5
	bl       Sub_020053CC             ; 0200FB78 13d6ffeb
	add      r0, r5, #0x28            ; 0200FB7C 280085e2
	bl       Sub_02005764             ; 0200FB80 f7d6ffeb
	bl       CacheMpu_0200FE74        ; 0200FB84 ba0000eb
	bl       Sub_02011090             ; 0200FB88 400500eb
	bl       Sub_020073AC             ; 0200FB8C 06deffeb
	cmp      r0, #1                   ; 0200FB90 010050e3
	bne      .loc_0200FBA0            ; 0200FB94 0100001a
	mov      r0, #1                   ; 0200FB98 0100a0e3
	bl       Thunk_0200FC00           ; 0200FB9C 170000eb
.loc_0200FBA0:
	bl       Sub_02011120             ; 0200FBA0 5e0500eb
	add      sp, sp, #8               ; 0200FBA4 08d08de2
	pop      {r4, r5, r6, pc}         ; 0200FBA8 7080bde8
	.word    0x0215E4C0          ; 0200FBAC
	.word    0x02FFFE00          ; 0200FBB0
	.word    0x0215EB00          ; 0200FBB4
	; func pointer -> Sub_0200FFA4
	.word    0x0200FFA4          ; 0200FBB8


BackupSub_0200FBBC::
; Leaf function (calls nothing)
; arm at 0x0200FBBC, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0200FBBC 10009fe5
	ldr      r0, [r0, #4]             ; 0200FBC0 040090e5
	cmp      r0, #0                   ; 0200FBC4 000050e3
	movne    r0, #1                   ; 0200FBC8 0100a013
	moveq    r0, #0                   ; 0200FBCC 0000a003
	bx       lr                       ; 0200FBD0 1eff2fe1
	.word    0x0215E4C0          ; 0200FBD4


Thunk_0200FBD8::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200FBD8, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0200FBD8 04009fe5
	ldr      r0, [r0]                 ; 0200FBDC 000090e5
	bx       lr                       ; 0200FBE0 1eff2fe1
	.word    0x0215E440          ; 0200FBE4


CacheMpu_0200FBE8::
; General logic (not yet identified)
; arm at 0x0200FBE8, 0x18 bytes, class: cache_mpu
; calls: Thunk_0200FBD8, CacheMpu_020076A4
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0200FBE8 08402de9
	bl       Thunk_0200FBD8           ; 0200FBEC f9ffffeb
	cmp      r0, #0                   ; 0200FBF0 000050e3
	popne    {r3, pc}                 ; 0200FBF4 0880bd18
	bl       CacheMpu_020076A4        ; 0200FBF8 a9deffeb
	pop      {r3, pc}                 ; 0200FBFC 0880bde8


Thunk_0200FC00::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200FC00, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 0200FC00 04109fe5
	str      r0, [r1]                 ; 0200FC04 000081e5
	bx       lr                       ; 0200FC08 1eff2fe1
	.word    0x0215E440          ; 0200FC0C


BackupSub_0200FC10::
; Leaf function (calls nothing)
; arm at 0x0200FC10, 0x14 bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 0200FC10 08009fe5
	ldr      r0, [r0]                 ; 0200FC14 000090e5
	ldr      r0, [r0]                 ; 0200FC18 000090e5
	bx       lr                       ; 0200FC1C 1eff2fe1
	.word    0x0215E4C0          ; 0200FC20


Thunk_0200FC24::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200FC24, 0xC bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc]                 ; 0200FC24 00009fe5
	bx       lr                       ; 0200FC28 1eff2fe1
	.word    0x02FFFA80          ; 0200FC2C


Thunk_0200FC30::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200FC30, 0xC bytes
; called from 4 known site(s)
	.arm
	ldr      r0, [pc]                 ; 0200FC30 00009fe5
	bx       lr                       ; 0200FC34 1eff2fe1
	.word    0x02FFFE00          ; 0200FC38


Sub_0200FC3C::
; General logic (not yet identified)
; arm at 0x0200FC3C, 0x70 bytes
; calls: CacheMpu_0200FD00, Sub_020076F0, Sub_02007010, Display_0200FA54, Sub_02007704
; called from 3 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 0200FC3C 0f002de9
	push     {r3, r4, r5, lr}         ; 0200FC40 38402de9
	sub      sp, sp, #0x40            ; 0200FC44 40d04de2
	ldrh     r0, [sp, #0x50]          ; 0200FC48 b005dde1
	mov      r5, #1                   ; 0200FC4C 0150a0e3
	mov      r1, r5                   ; 0200FC50 0510a0e1
	bl       CacheMpu_0200FD00        ; 0200FC54 290000eb
	add      r4, sp, #0               ; 0200FC58 00408de2
	mov      r0, r4                   ; 0200FC5C 0400a0e1
	bl       Sub_020076F0             ; 0200FC60 a2deffeb
	add      r0, sp, #0xc             ; 0200FC64 0c008de2
	bl       Sub_02007010             ; 0200FC68 e8dcffeb
	; func pointer
	ldr      r1, [pc, #0x34]          ; 0200FC6C 34109fe5
	add      r0, sp, #0x50            ; 0200FC70 50008de2
	str      r0, [sp, #0x38]          ; 0200FC74 38008de5
	mov      r0, r4                   ; 0200FC78 0400a0e1
	str      r1, [sp, #0x34]          ; 0200FC7C 34108de5
	bl       Display_0200FA54         ; 0200FC80 73ffffeb
	mov      r0, r4                   ; 0200FC84 0400a0e1
	mov      r1, r5                   ; 0200FC88 0510a0e1
	mov      r3, r5                   ; 0200FC8C 0530a0e1
	mov      r2, #0                   ; 0200FC90 0020a0e3
	bl       Sub_02007704             ; 0200FC94 9adeffeb
	add      sp, sp, #0x40            ; 0200FC98 40d08de2
	pop      {r3, r4, r5, lr}         ; 0200FC9C 3840bde8
	add      sp, sp, #0x10            ; 0200FCA0 10d08de2
	bx       lr                       ; 0200FCA4 1eff2fe1
	; func pointer -> Sub_0200FAAC
	.word    0x0200FAAC          ; 0200FCA8


CacheMpu_0200FCAC::
; General logic (not yet identified)
; arm at 0x0200FCAC, 0x1C bytes, class: cache_mpu
; calls: Sub_02004E54, CacheMpu_0200FD78
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0200FCAC 10402de9
	mov      r4, r0                   ; 0200FCB0 0040a0e1
	bl       Sub_02004E54             ; 0200FCB4 66d4ffeb
	mov      r0, r4                   ; 0200FCB8 0400a0e1
	mov      r1, #1                   ; 0200FCBC 0110a0e3
	bl       CacheMpu_0200FD78        ; 0200FCC0 2c0000eb
	pop      {r4, pc}                 ; 0200FCC4 1080bde8


BackupSub_0200FCC8::
; Thunk/veneer: forwards control to another routine
; arm at 0x0200FCC8, 0x10 bytes, class: cache_mpu
; called from 6 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 0200FCC8 04c09fe5
	mov      r1, #2                   ; 0200FCCC 0210a0e3
	bx       ip                       ; 0200FCD0 1cff2fe1
	; func pointer -> CacheMpu_0200FD00
	.word    0x0200FD00          ; 0200FCD4


BackupSub_0200FCD8::
; General logic (not yet identified)
; arm at 0x0200FCD8, 0x28 bytes, class: cache_mpu
; calls: BackupSub_02010974, BackupSub_02010968, CacheMpu_0200FD78
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 0200FCD8 10402de9
	mov      r4, r0                   ; 0200FCDC 0040a0e1
	bl       BackupSub_02010974       ; 0200FCE0 230300eb
	cmp      r0, #0                   ; 0200FCE4 000050e3
	bne      .loc_0200FCF0            ; 0200FCE8 0000001a
	bl       BackupSub_02010968       ; 0200FCEC 1d0300eb
.loc_0200FCF0:
	mov      r0, r4                   ; 0200FCF0 0400a0e1
	mov      r1, #2                   ; 0200FCF4 0210a0e3
	bl       CacheMpu_0200FD78        ; 0200FCF8 1e0000eb
	pop      {r4, pc}                 ; 0200FCFC 1080bde8


CacheMpu_0200FD00::
; Contains a loop
; arm at 0x0200FD00, 0x78 bytes, class: cache_mpu
; calls: OsDisableIrq, CacheMpu_020076A4, Sub_020056AC, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0200FD00 f0412de9
	ldr      r5, [pc, #0x68]          ; 0200FD04 68509fe5
	mov      r8, r0                   ; 0200FD08 0080a0e1
	mov      r7, r1                   ; 0200FD0C 0170a0e1
	bl       OsDisableIrq             ; 0200FD10 77ddffeb
	ldr      r1, [r5, #0x14]          ; 0200FD14 141095e5
	mov      r6, r0                   ; 0200FD18 0060a0e1
	cmp      r1, r8                   ; 0200FD1C 080051e1
	bne      .loc_0200FD38            ; 0200FD20 0400001a
	ldr      r0, [r5, #0x24]          ; 0200FD24 240095e5
	cmp      r0, r7                   ; 0200FD28 070050e1
	beq      .loc_0200FD5C            ; 0200FD2C 0a00000a
	bl       CacheMpu_020076A4        ; 0200FD30 5bdeffeb
	b        .loc_0200FD5C            ; 0200FD34 080000ea
.loc_0200FD38:
	mvn      r4, #2                   ; 0200FD38 0240e0e3
	b        .loc_0200FD48            ; 0200FD3C 010000ea
.loc_0200FD40:
	add      r0, r5, #0x1c            ; 0200FD40 1c0085e2
	bl       Sub_020056AC             ; 0200FD44 58d6ffeb
.loc_0200FD48:
	ldr      r0, [r5, #0x14]          ; 0200FD48 140095e5
	cmp      r0, r4                   ; 0200FD4C 040050e1
	bne      .loc_0200FD40            ; 0200FD50 faffff1a
	str      r8, [r5, #0x14]          ; 0200FD54 148085e5
	str      r7, [r5, #0x24]          ; 0200FD58 247085e5
.loc_0200FD5C:
	ldr      r1, [r5, #0x18]          ; 0200FD5C 181095e5
	mov      r0, r6                   ; 0200FD60 0600a0e1
	add      r1, r1, #1               ; 0200FD64 011081e2
	str      r1, [r5, #0x18]          ; 0200FD68 181085e5
	bl       OsRestoreIrq             ; 0200FD6C 65ddffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 0200FD70 f081bde8
	.word    0x0215E4C0          ; 0200FD74


CacheMpu_0200FD78::
; General logic (not yet identified)
; arm at 0x0200FD78, 0x80 bytes, class: cache_mpu
; calls: OsDisableIrq, CacheMpu_020076A4, Sub_020056FC, OsRestoreIrq
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0200FD78 f8402de9
	ldr      r4, [pc, #0x70]          ; 0200FD7C 70409fe5
	mov      r7, r0                   ; 0200FD80 0070a0e1
	mov      r6, r1                   ; 0200FD84 0160a0e1
	bl       OsDisableIrq             ; 0200FD88 59ddffeb
	ldr      r1, [r4, #0x14]          ; 0200FD8C 141094e5
	mov      r5, r0                   ; 0200FD90 0050a0e1
	cmp      r1, r7                   ; 0200FD94 070051e1
	bne      .loc_0200FDA8            ; 0200FD98 0200001a
	ldr      r0, [r4, #0x18]          ; 0200FD9C 180094e5
	cmp      r0, #0                   ; 0200FDA0 000050e3
	bne      .loc_0200FDB0            ; 0200FDA4 0100001a
.loc_0200FDA8:
	bl       CacheMpu_020076A4        ; 0200FDA8 3ddeffeb
	b        .loc_0200FDE8            ; 0200FDAC 0d0000ea
.loc_0200FDB0:
	ldr      r0, [r4, #0x24]          ; 0200FDB0 240094e5
	cmp      r0, r6                   ; 0200FDB4 060050e1
	beq      .loc_0200FDC0            ; 0200FDB8 0000000a
	bl       CacheMpu_020076A4        ; 0200FDBC 38deffeb
.loc_0200FDC0:
	ldr      r0, [r4, #0x18]          ; 0200FDC0 180094e5
	subs     r0, r0, #1               ; 0200FDC4 010050e2
	str      r0, [r4, #0x18]          ; 0200FDC8 180084e5
	bne      .loc_0200FDE8            ; 0200FDCC 0500001a
	mvn      r2, #2                   ; 0200FDD0 0220e0e3
	mov      r1, #0                   ; 0200FDD4 0010a0e3
	add      r0, r4, #0x1c            ; 0200FDD8 1c0084e2
	str      r2, [r4, #0x14]          ; 0200FDDC 142084e5
	str      r1, [r4, #0x24]          ; 0200FDE0 241084e5
	bl       Sub_020056FC             ; 0200FDE4 44d6ffeb
.loc_0200FDE8:
	mov      r0, r5                   ; 0200FDE8 0500a0e1
	bl       OsRestoreIrq             ; 0200FDEC 45ddffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 0200FDF0 f880bde8
	.word    0x0215E4C0          ; 0200FDF4


Sub_0200FDF8::
; General logic (not yet identified)
; arm at 0x0200FDF8, 0x18 bytes
; calls: Sub_020073AC
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0200FDF8 08402de9
	bl       Sub_020073AC             ; 0200FDFC 6addffeb
	cmp      r0, #1                   ; 0200FE00 010050e3
	moveq    r0, #7                   ; 0200FE04 0700a003
	movne    r0, #3                   ; 0200FE08 0300a013
	pop      {r3, pc}                 ; 0200FE0C 0880bde8


Sub_0200FE10::
; Leaf function (calls nothing)
; arm at 0x0200FE10, 0x20 bytes
; called from 0 known site(s)
	.arm
	mov      r1, #0                   ; 0200FE10 0010a0e3
	ldr      r0, [pc, #0xc]           ; 0200FE14 0c009fe5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 0200FE18 0cc09fe5
	mov      r2, r1                   ; 0200FE1C 0120a0e1
	mov      r3, r1                   ; 0200FE20 0130a0e1
	bx       ip                       ; 0200FE24 1cff2fe1
	.word    0x0215E4C0          ; 0200FE28
	; func pointer -> Sub_0200FFF0
	.word    0x0200FFF0          ; 0200FE2C


Sub_0200FE30::
; Leaf function (calls nothing)
; arm at 0x0200FE30, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0200FE30 10009fe5
	ldr      r0, [r0, #4]             ; 0200FE34 040090e5
	tst      r0, #4                   ; 0200FE38 040010e3
	moveq    r0, #1                   ; 0200FE3C 0100a003
	movne    r0, #0                   ; 0200FE40 0000a013
	bx       lr                       ; 0200FE44 1eff2fe1
	.word    0x0215E4C0          ; 0200FE48


Sub_0200FE4C::
; Leaf function (calls nothing)
; arm at 0x0200FE4C, 0x28 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x1c]          ; 0200FE4C 1c209fe5
	mov      r0, #0                   ; 0200FE50 0000a0e3
	mvn      r1, #2                   ; 0200FE54 0210e0e3
	str      r1, [r2, #0x14]          ; 0200FE58 141082e5
	str      r0, [r2, #0x18]          ; 0200FE5C 180082e5
	str      r0, [r2, #0x24]          ; 0200FE60 240082e5
	str      r0, [r2, #0x20]          ; 0200FE64 200082e5
	str      r0, [r2, #0x1c]          ; 0200FE68 1c0082e5
	bx       lr                       ; 0200FE6C 1eff2fe1
	.word    0x0215E4C0          ; 0200FE70


CacheMpu_0200FE74::
; General logic (not yet identified)
; arm at 0x0200FE74, 0x4C bytes, class: cache_mpu
; calls: Memcpy_02007EF0, CacheMpu_02006154, Sub_02009DE8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0200FE74 38402de9
	ldr      r5, [pc, #0x34]          ; 0200FE78 34509fe5
	ldr      r3, [pc, #0x34]          ; 0200FE7C 34309fe5
	mov      r4, #0x60                ; 0200FE80 6040a0e3
	mov      r1, r5                   ; 0200FE84 0510a0e1
	mov      r2, r4                   ; 0200FE88 0420a0e1
	mov      r0, #0                   ; 0200FE8C 0000a0e3
	str      r5, [r3]                 ; 0200FE90 005083e5
	bl       Memcpy_02007EF0          ; 0200FE94 15e0ffeb
	mov      r0, r5                   ; 0200FE98 0500a0e1
	mov      r1, r4                   ; 0200FE9C 0410a0e1
	bl       CacheMpu_02006154        ; 0200FEA0 abd8ffeb
	; func pointer
	ldr      r1, [pc, #0x10]          ; 0200FEA4 10109fe5
	mov      r0, #0xb                 ; 0200FEA8 0b00a0e3
	bl       Sub_02009DE8             ; 0200FEAC cde7ffeb
	pop      {r3, r4, r5, pc}         ; 0200FEB0 3880bde8
	.word    0x0215E460          ; 0200FEB4
	.word    0x0215E4C0          ; 0200FEB8
	; func pointer -> Sub_02010168
	.word    0x02010168          ; 0200FEBC


Sub_0200FEC0::
; Contains a loop
; arm at 0x0200FEC0, 0x70 bytes
; calls: OsDisableIrq, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0200FEC0 f0412de9
	mov      r5, r0                   ; 0200FEC4 0050a0e1
	mov      r4, r1                   ; 0200FEC8 0140a0e1
	bl       OsDisableIrq             ; 0200FECC 08ddffeb
	ldr      r1, [pc, #0x50]          ; 0200FED0 50109fe5
	mov      r6, r0                   ; 0200FED4 0060a0e1
	ldr      r8, [r1]                 ; 0200FED8 008091e5
	ldr      r7, [pc, #0x48]          ; 0200FEDC 48709fe5
	cmp      r8, #0                   ; 0200FEE0 000058e3
	beq      .loc_0200FF1C            ; 0200FEE4 0c00000a
.loc_0200FEE8:
	ldr      r3, [r8, #8]             ; 0200FEE8 083098e5
	cmp      r3, #0                   ; 0200FEEC 000053e3
	beq      .loc_0200FF04            ; 0200FEF0 0300000a
	ldr      r0, [r8, #4]             ; 0200FEF4 040098e5
	mov      r1, r5                   ; 0200FEF8 0510a0e1
	mov      r2, r4                   ; 0200FEFC 0420a0e1
	blx      r3                       ; 0200FF00 33ff2fe1
.loc_0200FF04:
	ldr      r0, [r7]                 ; 0200FF04 000097e5
	cmp      r0, r8                   ; 0200FF08 080050e1
	moveq    r7, r0                   ; 0200FF0C 0070a001
	ldr      r8, [r7]                 ; 0200FF10 008097e5
	cmp      r8, #0                   ; 0200FF14 000058e3
	bne      .loc_0200FEE8            ; 0200FF18 f2ffff1a
.loc_0200FF1C:
	mov      r0, r6                   ; 0200FF1C 0600a0e1
	bl       OsRestoreIrq             ; 0200FF20 f8dcffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 0200FF24 f081bde8
	.word    0x0215E9E0          ; 0200FF28
	.word    0x0215E9E0          ; 0200FF2C


Sub_0200FF30::
; General logic (not yet identified)
; arm at 0x0200FF30, 0x74 bytes
; calls: Sub_02005884, Sub_02005764, Sub_02010068
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0200FF30 70402de9
	movs     r5, r1                   ; 0200FF34 0150b0e1
	mov      r6, r0                   ; 0200FF38 0060a0e1
	ldr      r4, [pc, #0x5c]          ; 0200FF3C 5c409fe5
	beq      .loc_0200FF6C            ; 0200FF40 0900000a
	ldr      r1, [r4, #8]             ; 0200FF44 081094e5
	add      r0, r4, #0x28            ; 0200FF48 280084e2
	bl       Sub_02005884             ; 0200FF4C 4cd6ffeb
	ldr      r1, [r4, #4]             ; 0200FF50 041094e5
	add      r0, r4, #0x28            ; 0200FF54 280084e2
	orr      r1, r1, #8               ; 0200FF58 081081e3
	str      r6, [r4, #0x4e8]         ; 0200FF5C e86484e5
	str      r1, [r4, #4]             ; 0200FF60 041084e5
	bl       Sub_02005764             ; 0200FF64 fed5ffeb
	b        .loc_0200FF7C            ; 0200FF68 030000ea
.loc_0200FF6C:
	mov      r0, r4                   ; 0200FF6C 0400a0e1
	blx      r6                       ; 0200FF70 36ff2fe1
	mov      r0, r4                   ; 0200FF74 0400a0e1
	bl       Sub_02010068             ; 0200FF78 3a0000eb
.loc_0200FF7C:
	cmp      r5, #0                   ; 0200FF7C 000055e3
	movne    r0, #1                   ; 0200FF80 0100a013
	popne    {r4, r5, r6, pc}         ; 0200FF84 7080bd18
	ldr      r0, [r4]                 ; 0200FF88 000094e5
	ldr      r0, [r0]                 ; 0200FF8C 000090e5
	cmp      r0, #0                   ; 0200FF90 000050e3
	moveq    r0, #1                   ; 0200FF94 0100a003
	movne    r0, #0                   ; 0200FF98 0000a013
	pop      {r4, r5, r6, pc}         ; 0200FF9C 7080bde8
	.word    0x0215E4C0          ; 0200FFA0


Sub_0200FFA4::
; Contains a loop
; arm at 0x0200FFA4, 0x4C bytes
; calls: OsDisableIrq, Sub_020056AC, OsRestoreIrq, Sub_0200FF30
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0200FFA4 f8402de9
	mov      r5, #0                   ; 0200FFA8 0050a0e3
	ldr      r6, [pc, #0x38]          ; 0200FFAC 38609fe5
	mov      r4, r5                   ; 0200FFB0 0540a0e1
.loc_0200FFB4:
	bl       OsDisableIrq             ; 0200FFB4 cedcffeb
	mov      r7, r0                   ; 0200FFB8 0070a0e1
.loc_0200FFBC:
	ldr      r0, [r6, #4]             ; 0200FFBC 040096e5
	tst      r0, #8                   ; 0200FFC0 080010e3
	bne      .loc_0200FFD4            ; 0200FFC4 0200001a
	mov      r0, r5                   ; 0200FFC8 0500a0e1
	bl       Sub_020056AC             ; 0200FFCC b6d5ffeb
	b        .loc_0200FFBC            ; 0200FFD0 f9ffffea
.loc_0200FFD4:
	mov      r0, r7                   ; 0200FFD4 0700a0e1
	bl       OsRestoreIrq             ; 0200FFD8 cadcffeb
	ldr      r0, [r6, #0x4e8]         ; 0200FFDC e80496e5
	mov      r1, r4                   ; 0200FFE0 0410a0e1
	bl       Sub_0200FF30             ; 0200FFE4 d1ffffeb
	b        .loc_0200FFB4            ; 0200FFE8 f1ffffea
	.word    0x0215E4C0          ; 0200FFEC


Sub_0200FFF0::
; Contains a loop
; arm at 0x0200FFF0, 0x78 bytes
; calls: OsDisableIrq, Sub_020056AC, OsRestoreIrq
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0200FFF0 f8432de9
	mov      r8, r0                   ; 0200FFF4 0080a0e1
	mov      r7, r1                   ; 0200FFF8 0170a0e1
	mov      r6, r2                   ; 0200FFFC 0260a0e1
	mov      r5, r3                   ; 02010000 0350a0e1
	bl       OsDisableIrq             ; 02010004 badcffeb
	ldr      r1, [r8, #4]             ; 02010008 041098e5
	mov      r4, r0                   ; 0201000C 0040a0e1
	tst      r1, #4                   ; 02010010 040011e3
	beq      .loc_02010030            ; 02010014 0500000a
	add      sb, r8, #0xf4            ; 02010018 f49088e2
.loc_0201001C:
	add      r0, sb, #0x400           ; 0201001C 010b89e2
	bl       Sub_020056AC             ; 02010020 a1d5ffeb
	ldr      r0, [r8, #4]             ; 02010024 040098e5
	tst      r0, #4                   ; 02010028 040010e3
	bne      .loc_0201001C            ; 0201002C faffff1a
.loc_02010030:
	cmp      r7, #0                   ; 02010030 000057e3
	ldrne    r0, [r8, #4]             ; 02010034 04009815
	strne    r6, [r8, #0x4ec]         ; 02010038 ec648815
	orrne    r0, r0, #4               ; 0201003C 04008013
	strne    r0, [r8, #4]             ; 02010040 04008815
	mov      r0, r4                   ; 02010044 0400a0e1
	strne    r5, [r8, #0x4f0]         ; 02010048 f0548815
	bl       OsRestoreIrq             ; 0201004C addcffeb
	ldr      r0, [r8]                 ; 02010050 000098e5
	ldr      r0, [r0]                 ; 02010054 000090e5
	cmp      r0, #0                   ; 02010058 000050e3
	moveq    r0, #1                   ; 0201005C 0100a003
	movne    r0, #0                   ; 02010060 0000a013
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02010064 f883bde8


Sub_02010068::
; General logic (not yet identified)
; arm at 0x02010068, 0x4C bytes
; calls: OsDisableIrq, Sub_020056FC, OsRestoreIrq
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02010068 f8402de9
	mov      r7, r0                   ; 0201006C 0070a0e1
	ldr      r5, [r7, #0x4ec]         ; 02010070 ec5497e5
	ldr      r6, [r7, #0x4f0]         ; 02010074 f06497e5
	bl       OsDisableIrq             ; 02010078 9ddcffeb
	ldr      r2, [r7, #4]             ; 0201007C 042097e5
	add      r1, r7, #0xf4            ; 02010080 f41087e2
	mov      r4, r0                   ; 02010084 0040a0e1
	bic      r2, r2, #0x4c            ; 02010088 4c20c2e3
	add      r0, r1, #0x400           ; 0201008C 010b81e2
	str      r2, [r7, #4]             ; 02010090 042087e5
	bl       Sub_020056FC             ; 02010094 98d5ffeb
	mov      r0, r4                   ; 02010098 0400a0e1
	bl       OsRestoreIrq             ; 0201009C 99dcffeb
	cmp      r5, #0                   ; 020100A0 000055e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020100A4 f880bd08
	mov      r0, r6                   ; 020100A8 0600a0e1
	blx      r5                       ; 020100AC 35ff2fe1
	pop      {r3, r4, r5, r6, r7, pc} ; 020100B0 f880bde8


CacheMpu_020100B4::
; General logic (not yet identified)
; arm at 0x020100B4, 0x3C bytes, class: cache_mpu
; calls: CacheMpu_020076A4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020100B4 10402de9
	tst      r0, #0x10                ; 020100B8 100010e3
	mov      r4, #0                   ; 020100BC 0040a0e3
	movne    r1, #1                   ; 020100C0 0110a013
	bic      r0, r0, #0x10            ; 020100C4 1000c0e3
	moveq    r1, r4                   ; 020100C8 0410a001
	cmp      r0, #3                   ; 020100CC 030050e3
	bhi      .loc_020100E4            ; 020100D0 0300008a
	cmp      r1, #0                   ; 020100D4 000051e3
	; ptr 0x0211BC9C
	ldreq    r4, [pc, #0xc]           ; 020100D8 0c409f05
	beq      .loc_020100E4            ; 020100DC 0000000a
	bl       CacheMpu_020076A4        ; 020100E0 6fddffeb
.loc_020100E4:
	mov      r0, r4                   ; 020100E4 0400a0e1
	pop      {r4, pc}                 ; 020100E8 1080bde8
	.word    0x0211BC9C          ; 020100EC


CacheMpu_020100F0::
; General logic (not yet identified)
; arm at 0x020100F0, 0x1C bytes, class: cache_mpu
; calls: Thunk_02006184, CacheMpu_02006190
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020100F0 08402de9
	cmp      r1, r2                   ; 020100F4 020051e1
	blo      .loc_02010104            ; 020100F8 0100003a
	bl       Thunk_02006184           ; 020100FC 20d8ffeb
	pop      {r3, pc}                 ; 02010100 0880bde8
.loc_02010104:
	bl       CacheMpu_02006190        ; 02010104 21d8ffeb
	pop      {r3, pc}                 ; 02010108 0880bde8


CacheMpu_0201010C::
; General logic (not yet identified)
; arm at 0x0201010C, 0x5C bytes, class: cache_mpu
; calls: CacheMpu_020060E8, CacheMpu_02006138, DcacheInvalidateRange, Thunk_02006178
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0201010C 70402de9
	mov      r5, r1                   ; 02010110 0150a0e1
	mov      r6, r0                   ; 02010114 0060a0e1
	cmp      r5, r2                   ; 02010118 020055e1
	blo      .loc_02010128            ; 0201011C 0100003a
	bl       CacheMpu_020060E8        ; 02010120 f0d7ffeb
	pop      {r4, r5, r6, pc}         ; 02010124 7080bde8
.loc_02010128:
	ands     r0, r6, #0x1f            ; 02010128 1f0016e2
	beq      .loc_02010154            ; 0201012C 0800000a
	sub      r6, r6, r0               ; 02010130 006046e0
	mov      r4, #0x20                ; 02010134 2040a0e3
	mov      r0, r6                   ; 02010138 0600a0e1
	mov      r1, r4                   ; 0201013C 0410a0e1
	bl       CacheMpu_02006138        ; 02010140 fcd7ffeb
	mov      r1, r4                   ; 02010144 0410a0e1
	add      r0, r6, r5               ; 02010148 050086e0
	bl       CacheMpu_02006138        ; 0201014C f9d7ffeb
	add      r5, r5, #0x20            ; 02010150 205085e2
.loc_02010154:
	mov      r0, r6                   ; 02010154 0600a0e1
	mov      r1, r5                   ; 02010158 0510a0e1
	bl       DcacheInvalidateRange    ; 0201015C eed7ffeb
	bl       Thunk_02006178           ; 02010160 04d8ffeb
	pop      {r4, r5, r6, pc}         ; 02010164 7080bde8


Sub_02010168::
; General logic (not yet identified)
; arm at 0x02010168, 0x34 bytes
; calls: Sub_02005764
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02010168 08402de9
	cmp      r0, #0xb                 ; 0201016C 0b0050e3
	popne    {r3, pc}                 ; 02010170 0880bd18
	cmp      r2, #0                   ; 02010174 000052e3
	popeq    {r3, pc}                 ; 02010178 0880bd08
	ldr      r0, [pc, #0x14]          ; 0201017C 14009fe5
	ldr      r1, [r0, #4]             ; 02010180 041090e5
	bic      r1, r1, #0x20            ; 02010184 2010c1e3
	str      r1, [r0, #4]             ; 02010188 041080e5
	ldr      r0, [r0, #0x51c]         ; 0201018C 1c0590e5
	bl       Sub_02005764             ; 02010190 73d5ffeb
	pop      {r3, pc}                 ; 02010194 0880bde8
	.word    0x0215E4C0          ; 02010198


Sub_0201019C::
; Contains a loop
; arm at 0x0201019C, 0x150 bytes
; calls: Sub_02009E34, Sub_02007370, Sub_0201019C, CacheMpu_02006154, Thunk_02006178, Ipc_02009E58, OsDisableIrq, Sub_020056AC ...
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0201019C f84f2de9
	mov      sl, r0                   ; 020101A0 00a0a0e1
	ldr      r0, [sl, #4]             ; 020101A4 04009ae5
	mov      sb, r1                   ; 020101A8 0190a0e1
	mov      fp, r2                   ; 020101AC 02b0a0e1
	tst      r0, #2                   ; 020101B0 020010e3
	mov      r7, #1                   ; 020101B4 0170a0e3
	bne      .loc_02010210            ; 020101B8 1400001a
	ldr      r1, [sl, #4]             ; 020101BC 04109ae5
	mov      r0, #0xb                 ; 020101C0 0b00a0e3
	orr      r2, r1, #2               ; 020101C4 022081e3
	mov      r1, r7                   ; 020101C8 0710a0e1
	str      r2, [sl, #4]             ; 020101CC 04208ae5
	bl       Sub_02009E34             ; 020101D0 17e7ffeb
	cmp      r0, #0                   ; 020101D4 000050e3
	bne      .loc_02010200            ; 020101D8 0800001a
	mov      r5, #0x32                ; 020101DC 3250a0e3
	mov      r4, #0xb                 ; 020101E0 0b40a0e3
.loc_020101E4:
	mov      r0, r5                   ; 020101E4 0500a0e1
	bl       Sub_02007370             ; 020101E8 60dcffeb
	mov      r0, r4                   ; 020101EC 0400a0e1
	mov      r1, r7                   ; 020101F0 0710a0e1
	bl       Sub_02009E34             ; 020101F4 0ee7ffeb
	cmp      r0, #0                   ; 020101F8 000050e3
	beq      .loc_020101E4            ; 020101FC f8ffff0a
.loc_02010200:
	mov      r0, sl                   ; 02010200 0a00a0e1
	mov      r1, #0                   ; 02010204 0010a0e3
	mov      r2, #1                   ; 02010208 0120a0e3
	bl       Sub_0201019C             ; 0201020C e2ffffeb
.loc_02010210:
	ldr      r0, [sl]                 ; 02010210 00009ae5
	mov      r1, #0x60                ; 02010214 6010a0e3
	bl       CacheMpu_02006154        ; 02010218 cdd7ffeb
	bl       Thunk_02006178           ; 0201021C d5d7ffeb
	; ptr 0x0215C1E0
	ldr      r0, [pc, #0xc0]          ; 02010220 c0009fe5
	mov      r6, #0xb                 ; 02010224 0b60a0e3
	ldr      r0, [r0, #4]             ; 02010228 040090e5
	mov      r5, r6                   ; 0201022C 0650a0e1
	str      r0, [sl, #0x51c]         ; 02010230 1c058ae5
	mov      r4, #0                   ; 02010234 0040a0e3
.loc_02010238:
	ldr      r0, [sl, #4]             ; 02010238 04009ae5
	orr      r0, r0, #0x20            ; 0201023C 200080e3
	str      r0, [sl, #4]             ; 02010240 04008ae5
.loc_02010244:
	mov      r0, r6                   ; 02010244 0600a0e1
	mov      r1, sb                   ; 02010248 0910a0e1
	mov      r2, r7                   ; 0201024C 0720a0e1
	bl       Ipc_02009E58             ; 02010250 00e7ffeb
	cmp      r0, #0                   ; 02010254 000050e3
	blt      .loc_02010244            ; 02010258 f9ffffba
	cmp      sb, #0                   ; 0201025C 000059e3
	bne      .loc_02010280            ; 02010260 0600001a
	ldr      r8, [sl]                 ; 02010264 00809ae5
.loc_02010268:
	mov      r0, r5                   ; 02010268 0500a0e1
	mov      r1, r8                   ; 0201026C 0810a0e1
	mov      r2, r7                   ; 02010270 0720a0e1
	bl       Ipc_02009E58             ; 02010274 f7e6ffeb
	cmp      r0, #0                   ; 02010278 000050e3
	blt      .loc_02010268            ; 0201027C f9ffffba
.loc_02010280:
	bl       OsDisableIrq             ; 02010280 1bdcffeb
	ldr      r1, [sl, #4]             ; 02010284 04109ae5
	mov      r8, r0                   ; 02010288 0080a0e1
	tst      r1, #0x20                ; 0201028C 200011e3
	beq      .loc_020102A8            ; 02010290 0400000a
.loc_02010294:
	mov      r0, r4                   ; 02010294 0400a0e1
	bl       Sub_020056AC             ; 02010298 03d5ffeb
	ldr      r0, [sl, #4]             ; 0201029C 04009ae5
	tst      r0, #0x20                ; 020102A0 200010e3
	bne      .loc_02010294            ; 020102A4 faffff1a
.loc_020102A8:
	mov      r0, r8                   ; 020102A8 0800a0e1
	bl       OsRestoreIrq             ; 020102AC 15dcffeb
	ldr      r0, [sl]                 ; 020102B0 00009ae5
	mov      r1, #0x60                ; 020102B4 6010a0e3
	bl       DcacheInvalidateRange    ; 020102B8 97d7ffeb
	ldr      r0, [sl]                 ; 020102BC 00009ae5
	ldr      r0, [r0]                 ; 020102C0 000090e5
	cmp      r0, #4                   ; 020102C4 040050e3
	bne      .loc_020102D8            ; 020102C8 0200001a
	sub      fp, fp, #1               ; 020102CC 01b04be2
	cmp      fp, #0                   ; 020102D0 00005be3
	bgt      .loc_02010238            ; 020102D4 d7ffffca
.loc_020102D8:
	cmp      r0, #0                   ; 020102D8 000050e3
	moveq    r0, #1                   ; 020102DC 0100a003
	movne    r0, #0                   ; 020102E0 0000a013
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020102E4 f88fbde8
	.word    0x0215C1E0          ; 020102E8


Backup_020102EC::
; References strings: "[SDK+NINTENDO:BACKUP]"
; Contains a loop
; arm at 0x020102EC, 0x198 bytes, class: backup
; calls: Thunk_02000B64, BackupSub_02010940, DcacheInvalidateRange, MiCpuCopy8, CacheMpu_02006154, Thunk_02006178, Sub_0201019C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020102EC f84f2de9
	mov      sb, r0                   ; 020102F0 0090a0e1
	ldr      r5, [sb, #0x510]         ; 020102F4 105599e5
	; string "[SDK+NINTENDO:BACKUP]"
	ldr      r0, [pc, #0x178]         ; 020102F8 78019fe5
	ldr      r6, [sb, #0x518]         ; 020102FC 186599e5
	ldr      sl, [sb, #0x514]         ; 02010300 14a599e5
	mov      r7, #0x100               ; 02010304 017ca0e3
	bl       Thunk_02000B64           ; 02010308 15c2ffeb
	cmp      r5, #0xb                 ; 0201030C 0b0055e3
	bne      .loc_02010320            ; 02010310 0200001a
	bl       BackupSub_02010940       ; 02010314 890100eb
	mov      r7, r0                   ; 02010318 0070a0e1
	b        .loc_02010330            ; 0201031C 030000ea
.loc_02010320:
	cmp      r5, #0xf                 ; 02010320 0f0055e3
	ldreq    r0, [pc, #0x150]         ; 02010324 50019f05
	ldreq    r0, [r0]                 ; 02010328 00009005
	ldreq    r7, [r0, #0x20]          ; 0201032C 20709005
.loc_02010330:
	ldr      r4, [pc, #0x148]         ; 02010330 48419fe5
	mov      fp, #9                   ; 02010334 09b0a0e3
.loc_02010338:
	ldr      r8, [sb, #0x504]         ; 02010338 048599e5
	ldr      r0, [sb]                 ; 0201033C 000099e5
	cmp      r7, r8                   ; 02010340 080057e1
	movlo    r8, r7                   ; 02010344 0780a031
	str      r8, [r0, #0x14]          ; 02010348 148080e5
	ldr      r0, [sb, #4]             ; 0201034C 040099e5
	tst      r0, #0x40                ; 02010350 400010e3
	beq      .loc_02010374            ; 02010354 0600000a
	ldr      r1, [sb, #4]             ; 02010358 041099e5
	ldr      r0, [sb]                 ; 0201035C 000099e5
	bic      r1, r1, #0x40            ; 02010360 4010c1e3
	str      r1, [sb, #4]             ; 02010364 041089e5
	mov      r1, #7                   ; 02010368 0710a0e3
	str      r1, [r0]                 ; 0201036C 001080e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02010370 f88fbde8
.loc_02010374:
	cmp      r6, #3                   ; 02010374 030056e3
	addls    pc, pc, r6, lsl #2       ; 02010378 06f18f90
	b        .loc_020103F8            ; 0201037C 1d0000ea
.loc_02010380:
	b        .loc_02010390            ; 02010380 020000ea
.loc_02010384:
	b        .loc_020103B4            ; 02010384 0a0000ea
.loc_02010388:
	b        .loc_020103B4            ; 02010388 090000ea
.loc_0201038C:
	b        .loc_020103E0            ; 0201038C 130000ea
.loc_02010390:
	mov      r0, r4                   ; 02010390 0400a0e1
	mov      r1, r8                   ; 02010394 0810a0e1
	bl       DcacheInvalidateRange    ; 02010398 5fd7ffeb
	ldr      r1, [sb, #0x4fc]         ; 0201039C fc1499e5
	ldr      r0, [sb]                 ; 020103A0 000099e5
	str      r1, [r0, #0xc]           ; 020103A4 0c1080e5
	ldr      r0, [sb]                 ; 020103A8 000099e5
	str      r4, [r0, #0x10]          ; 020103AC 104080e5
	b        .loc_020103F8            ; 020103B0 100000ea
.loc_020103B4:
	ldr      r0, [sb, #0x4fc]         ; 020103B4 fc0499e5
	mov      r1, r4                   ; 020103B8 0410a0e1
	mov      r2, r8                   ; 020103BC 0820a0e1
	bl       MiCpuCopy8               ; 020103C0 4edfffeb
	mov      r0, r4                   ; 020103C4 0400a0e1
	mov      r1, r8                   ; 020103C8 0810a0e1
	bl       CacheMpu_02006154        ; 020103CC 60d7ffeb
	bl       Thunk_02006178           ; 020103D0 68d7ffeb
	ldr      r0, [sb]                 ; 020103D4 000099e5
	str      r4, [r0, #0xc]           ; 020103D8 0c4080e5
	b        .loc_020103EC            ; 020103DC 020000ea
.loc_020103E0:
	ldr      r1, [sb, #0x4fc]         ; 020103E0 fc1499e5
	ldr      r0, [sb]                 ; 020103E4 000099e5
	str      r1, [r0, #0xc]           ; 020103E8 0c1080e5
.loc_020103EC:
	ldr      r1, [sb, #0x500]         ; 020103EC 001599e5
	ldr      r0, [sb]                 ; 020103F0 000099e5
	str      r1, [r0, #0x10]          ; 020103F4 101080e5
.loc_020103F8:
	mov      r0, sb                   ; 020103F8 0900a0e1
	mov      r1, r5                   ; 020103FC 0510a0e1
	mov      r2, sl                   ; 02010400 0a20a0e1
	bl       Sub_0201019C             ; 02010404 64ffffeb
	cmp      r0, #0                   ; 02010408 000050e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0201040C f88fbd08
	cmp      r6, #2                   ; 02010410 020056e3
	bne      .loc_02010434            ; 02010414 0600001a
	mov      r0, sb                   ; 02010418 0900a0e1
	mov      r1, fp                   ; 0201041C 0b10a0e1
	mov      r2, #1                   ; 02010420 0120a0e3
	bl       Sub_0201019C             ; 02010424 5cffffeb
	cmp      r0, #0                   ; 02010428 000050e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0201042C f88fbd08
	b        .loc_0201044C            ; 02010430 050000ea
.loc_02010434:
	cmp      r6, #0                   ; 02010434 000056e3
	bne      .loc_0201044C            ; 02010438 0300001a
	ldr      r1, [sb, #0x500]         ; 0201043C 001599e5
	mov      r0, r4                   ; 02010440 0400a0e1
	mov      r2, r8                   ; 02010444 0820a0e1
	bl       MiCpuCopy8               ; 02010448 2cdfffeb
.loc_0201044C:
	ldr      r0, [sb, #0x4fc]         ; 0201044C fc0499e5
	ldr      r2, [sb, #0x500]         ; 02010450 002599e5
	ldr      r1, [sb, #0x504]         ; 02010454 041599e5
	add      r0, r0, r8               ; 02010458 080080e0
	add      r2, r2, r8               ; 0201045C 082082e0
	subs     r1, r1, r8               ; 02010460 081051e0
	str      r0, [sb, #0x4fc]         ; 02010464 fc0489e5
	str      r2, [sb, #0x500]         ; 02010468 002589e5
	str      r1, [sb, #0x504]         ; 0201046C 041589e5
	bne      .loc_02010338            ; 02010470 b0ffff1a
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02010474 f88fbde8
	; ptr to string "[SDK+NINTENDO:BACKUP]"
	.word    0x02000BAC          ; 02010478
	.word    0x0215E4C0          ; 0201047C
	.word    0x0215EA00          ; 02010480


BackupSub_02010484::
; Contains a loop
; arm at 0x02010484, 0x348 bytes
; calls: MiCpuFill8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02010484 f8402de9
	ldr      r1, [pc, #0x318]         ; 02010488 18139fe5
	mov      r4, #0x48                ; 0201048C 4840a0e3
	ldr      r6, [r1]                 ; 02010490 006091e5
	mov      r5, #0                   ; 02010494 0050a0e3
	mov      r7, r0                   ; 02010498 0070a0e1
	mov      r1, r5                   ; 0201049C 0510a0e1
	mov      r2, r4                   ; 020104A0 0420a0e1
	add      r0, r6, #0x18            ; 020104A4 180086e2
	bl       MiCpuFill8               ; 020104A8 b6deffeb
	ldr      r0, [pc, #0x2f8]         ; 020104AC f8029fe5
	str      r7, [r6, #4]             ; 020104B0 047086e5
	str      r0, [r6, #0x58]          ; 020104B4 580086e5
	cmp      r7, #0                   ; 020104B8 000057e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020104BC f880bd08
	asr      r0, r7, #8               ; 020104C0 4704a0e1
	and      r0, r0, #0xff            ; 020104C4 ff0000e2
	mov      r3, #1                   ; 020104C8 0130a0e3
	lsl      ip, r3, r0               ; 020104CC 13c0a0e1
	and      r2, r7, #0xff            ; 020104D0 ff2007e2
	asr      r1, r7, #0x10            ; 020104D4 4718a0e1
	str      ip, [r6, #0x18]          ; 020104D8 18c086e5
	mov      r0, #0xff                ; 020104DC ff00a0e3
	strb     r0, [r6, #0x54]          ; 020104E0 5400c6e5
	cmp      r2, #1                   ; 020104E4 010052e3
	and      r0, r1, #0xff            ; 020104E8 ff0001e2
	bne      .loc_020105A4            ; 020104EC 2c00001a
	cmp      ip, #0x2000              ; 020104F0 020a5ce3
	bhi      .loc_02010508            ; 020104F4 0300008a
	bhs      .loc_02010544            ; 020104F8 1100002a
	cmp      ip, #0x200               ; 020104FC 020c5ce3
	beq      .loc_02010524            ; 02010500 0700000a
	b        .loc_02010788            ; 02010504 9f0000ea
.loc_02010508:
	cmp      ip, #0x10000             ; 02010508 01085ce3
	bhi      .loc_02010518            ; 0201050C 0100008a
	beq      .loc_02010554            ; 02010510 0f00000a
	b        .loc_02010788            ; 02010514 9b0000ea
.loc_02010518:
	cmp      ip, #0x20000             ; 02010518 02085ce3
	beq      .loc_0201056C            ; 0201051C 1200000a
	b        .loc_02010788            ; 02010520 980000ea
.loc_02010524:
	mov      r0, #0x10                ; 02010524 1000a0e3
	str      r0, [r6, #0x24]          ; 02010528 240086e5
	str      r3, [r6, #0x28]          ; 0201052C 283086e5
	mov      r0, #5                   ; 02010530 0500a0e3
	str      r0, [r6, #0x2c]          ; 02010534 2c0086e5
	mov      r0, #0xf0                ; 02010538 f000a0e3
	strb     r0, [r6, #0x54]          ; 0201053C 5400c6e5
	b        .loc_02010588            ; 02010540 100000ea
.loc_02010544:
	mov      r0, #0x20                ; 02010544 2000a0e3
	str      r0, [r6, #0x24]          ; 02010548 240086e5
	mov      r0, #2                   ; 0201054C 0200a0e3
	b        .loc_02010578            ; 02010550 080000ea
.loc_02010554:
	mov      r0, #0x80                ; 02010554 8000a0e3
	str      r0, [r6, #0x24]          ; 02010558 240086e5
	mov      r0, #2                   ; 0201055C 0200a0e3
	str      r0, [r6, #0x28]          ; 02010560 280086e5
	mov      r0, #0xa                 ; 02010564 0a00a0e3
	b        .loc_02010580            ; 02010568 040000ea
.loc_0201056C:
	mov      r0, #0x100               ; 0201056C 010ca0e3
	str      r0, [r6, #0x24]          ; 02010570 240086e5
	mov      r0, #3                   ; 02010574 0300a0e3
.loc_02010578:
	str      r0, [r6, #0x28]          ; 02010578 280086e5
	mov      r0, #5                   ; 0201057C 0500a0e3
.loc_02010580:
	str      r0, [r6, #0x2c]          ; 02010580 2c0086e5
	strb     r5, [r6, #0x54]          ; 02010584 5450c6e5
.loc_02010588:
	ldr      r0, [r6, #0x24]          ; 02010588 240096e5
	str      r0, [r6, #0x1c]          ; 0201058C 1c0086e5
	ldr      r0, [r6, #0x58]          ; 02010590 580096e5
	orr      r0, r0, #0x140           ; 02010594 050d80e3
	orr      r0, r0, #0x4200          ; 02010598 420c80e3
	str      r0, [r6, #0x58]          ; 0201059C 580086e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020105A0 f880bde8
.loc_020105A4:
	cmp      r2, #2                   ; 020105A4 020052e3
	bne      .loc_02010748            ; 020105A8 6600001a
	cmp      ip, #0x100000            ; 020105AC 01065ce3
	bhi      .loc_020105D4            ; 020105B0 0700008a
	bhs      .loc_020105F8            ; 020105B4 0f00002a
	cmp      ip, #0x40000             ; 020105B8 01075ce3
	bhi      .loc_020105C8            ; 020105BC 0100008a
	beq      .loc_020105F8            ; 020105C0 0c00000a
	b        .loc_02010788            ; 020105C4 6f0000ea
.loc_020105C8:
	cmp      ip, #0x80000             ; 020105C8 02075ce3
	beq      .loc_020105F8            ; 020105CC 0900000a
	b        .loc_02010788            ; 020105D0 6c0000ea
.loc_020105D4:
	cmp      ip, #0x400000            ; 020105D4 01055ce3
	bhi      .loc_020105EC            ; 020105D8 0300008a
	bhs      .loc_02010664            ; 020105DC 2000002a
	cmp      ip, #0x200000            ; 020105E0 02065ce3
	beq      .loc_02010620            ; 020105E4 0d00000a
	b        .loc_02010788            ; 020105E8 660000ea
.loc_020105EC:
	cmp      ip, #0x800000            ; 020105EC 02055ce3
	beq      .loc_020106AC            ; 020105F0 2d00000a
	b        .loc_02010788            ; 020105F4 630000ea
.loc_020105F8:
	mov      r0, #0x19                ; 020105F8 1900a0e3
	str      r0, [r6, #0x30]          ; 020105FC 300086e5
	mov      r1, #0x12c               ; 02010600 4b1fa0e3
	str      r1, [r6, #0x34]          ; 02010604 341086e5
	ldr      r0, [pc, #0x1a0]         ; 02010608 a0019fe5
	str      r1, [r6, #0x50]          ; 0201060C 501086e5
	str      r0, [r6, #0x40]          ; 02010610 400086e5
	ldr      r0, [r6, #0x58]          ; 02010614 580096e5
	orr      r0, r0, #0x480           ; 02010618 120d80e3
.loc_0201061C:
	b        .loc_02010714            ; 0201061C 3c0000ea
.loc_02010620:
	mov      r0, #0x17                ; 02010620 1700a0e3
	str      r0, [r6, #0x30]          ; 02010624 300086e5
	mov      r0, #0x12c               ; 02010628 4b0fa0e3
	str      r0, [r6, #0x34]          ; 0201062C 340086e5
	mov      r0, #0x1f4               ; 02010630 7d0fa0e3
	str      r0, [r6, #0x40]          ; 02010634 400086e5
	add      r0, r4, #0x1340          ; 02010638 4d0d84e2
	ldr      r1, [pc, #0x170]         ; 0201063C 70119fe5
	str      r0, [r6, #0x44]          ; 02010640 440086e5
	ldr      r0, [pc, #0x16c]         ; 02010644 6c019fe5
	str      r1, [r6, #0x38]          ; 02010648 381086e5
	str      r0, [r6, #0x3c]          ; 0201064C 3c0086e5
	strb     r5, [r6, #0x54]          ; 02010650 5450c6e5
	ldr      r0, [r6, #0x58]          ; 02010654 580096e5
	orr      r0, r0, #0x480           ; 02010658 120d80e3
	orr      r0, r0, #0x5000          ; 0201065C 050a80e3
	b        .loc_0201061C            ; 02010660 edffffea
.loc_02010664:
	mov      r0, #0x258               ; 02010664 960fa0e3
	str      r0, [r6, #0x40]          ; 02010668 400086e5
	add      r0, r0, #0x960           ; 0201066C 960e80e2
	str      r0, [r6, #0x44]          ; 02010670 440086e5
	mov      r0, #0x46                ; 02010674 4600a0e3
	str      r0, [r6, #0x48]          ; 02010678 480086e5
	mov      r0, #0x96                ; 0201067C 9600a0e3
	ldr      r1, [pc, #0x134]         ; 02010680 34119fe5
	str      r0, [r6, #0x4c]          ; 02010684 4c0086e5
	ldr      r0, [pc, #0x130]         ; 02010688 30019fe5
	str      r1, [r6, #0x38]          ; 0201068C 381086e5
	str      r0, [r6, #0x3c]          ; 02010690 3c0086e5
	strb     r5, [r6, #0x54]          ; 02010694 5450c6e5
	mov      r0, #0x1000              ; 02010698 010aa0e3
	str      r0, [r6, #0x20]          ; 0201069C 200086e5
	ldr      r0, [r6, #0x58]          ; 020106A0 580096e5
	orr      r0, r0, #0xd000          ; 020106A4 0d0a80e3
	b        .loc_0201061C            ; 020106A8 dbffffea
.loc_020106AC:
	cmp      r0, #0                   ; 020106AC 000050e3
	bne      .loc_020106DC            ; 020106B0 0900001a
	mov      r0, #0x3e8               ; 020106B4 fa0fa0e3
	str      r0, [r6, #0x40]          ; 020106B8 400086e5
	add      r0, r0, #0x7d0           ; 020106BC 7d0e80e2
	ldr      r1, [pc, #0xfc]          ; 020106C0 fc109fe5
	str      r0, [r6, #0x44]          ; 020106C4 440086e5
	ldr      r0, [pc, #0xf8]          ; 020106C8 f8009fe5
	str      r1, [r6, #0x38]          ; 020106CC 381086e5
	str      r0, [r6, #0x3c]          ; 020106D0 3c0086e5
	strb     r5, [r6, #0x54]          ; 020106D4 5450c6e5
	b        .loc_0201070C            ; 020106D8 0b0000ea
.loc_020106DC:
	cmp      r0, #1                   ; 020106DC 010050e3
	bne      .loc_02010718            ; 020106E0 0c00001a
	mov      r0, #0x3e8               ; 020106E4 fa0fa0e3
	str      r0, [r6, #0x40]          ; 020106E8 400086e5
	add      r0, r0, #0x7d0           ; 020106EC 7d0e80e2
	ldr      r1, [pc, #0xcc]          ; 020106F0 cc109fe5
	str      r0, [r6, #0x44]          ; 020106F4 440086e5
	ldr      r0, [pc, #0xc8]          ; 020106F8 c8009fe5
	str      r1, [r6, #0x38]          ; 020106FC 381086e5
	str      r0, [r6, #0x3c]          ; 02010700 3c0086e5
	mov      r0, #0x84                ; 02010704 8400a0e3
	strb     r0, [r6, #0x54]          ; 02010708 5400c6e5
.loc_0201070C:
	ldr      r0, [r6, #0x58]          ; 0201070C 580096e5
	orr      r0, r0, #0x5000          ; 02010710 050a80e3
.loc_02010714:
	str      r0, [r6, #0x58]          ; 02010714 580086e5
.loc_02010718:
	mov      r0, #0x10000             ; 02010718 0108a0e3
	str      r0, [r6, #0x1c]          ; 0201071C 1c0086e5
	mov      r0, #0x100               ; 02010720 010ca0e3
	str      r0, [r6, #0x24]          ; 02010724 240086e5
	mov      r0, #3                   ; 02010728 0300a0e3
	str      r0, [r6, #0x28]          ; 0201072C 280086e5
	mov      r0, #5                   ; 02010730 0500a0e3
	str      r0, [r6, #0x2c]          ; 02010734 2c0086e5
	ldr      r0, [r6, #0x58]          ; 02010738 580096e5
	orr      r0, r0, #0xb40           ; 0201073C 2d0d80e3
	str      r0, [r6, #0x58]          ; 02010740 580086e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02010744 f880bde8
.loc_02010748:
	cmp      r2, #3                   ; 02010748 030052e3
	bne      .loc_02010788            ; 0201074C 0d00001a
	cmp      ip, #0x2000              ; 02010750 020a5ce3
	cmpne    ip, #0x8000              ; 02010754 02095c13
	bne      .loc_02010788            ; 02010758 0a00001a
	str      ip, [r6, #0x24]          ; 0201075C 24c086e5
	str      ip, [r6, #0x1c]          ; 02010760 1cc086e5
	mov      r0, #2                   ; 02010764 0200a0e3
	str      r0, [r6, #0x28]          ; 02010768 280086e5
	mov      r0, #0                   ; 0201076C 0000a0e3
	strb     r0, [r6, #0x54]          ; 02010770 5400c6e5
	ldr      r0, [r6, #0x58]          ; 02010774 580096e5
	orr      r0, r0, #0x140           ; 02010778 050d80e3
	orr      r0, r0, #0x4200          ; 0201077C 420c80e3
	str      r0, [r6, #0x58]          ; 02010780 580086e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02010784 f880bde8
.loc_02010788:
	mov      r1, #0                   ; 02010788 0010a0e3
	str      r1, [r6, #4]             ; 0201078C 041086e5
	str      r1, [r6, #0x18]          ; 02010790 181086e5
	ldr      r0, [pc, #0xc]           ; 02010794 0c009fe5
	mov      r1, #3                   ; 02010798 0310a0e3
	ldr      r0, [r0]                 ; 0201079C 000090e5
	str      r1, [r0]                 ; 020107A0 001080e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020107A4 f880bde8
	.word    0x0215E4C0          ; 020107A8
	.word    0x0000203F          ; 020107AC
	.word    0x00001388          ; 020107B0
	.word    0x00002710          ; 020107B4
	.word    0x0000EA60          ; 020107B8
	.word    0x000059D8          ; 020107BC
	.word    0x000C3500          ; 020107C0
	.word    0x000109A0          ; 020107C4
	.word    0x00027100          ; 020107C8


Sub_020107CC::
; General logic (not yet identified)
; arm at 0x020107CC, 0x50 bytes
; calls: Sub_0201019C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020107CC 38402de9
	mov      r4, #1                   ; 020107D0 0140a0e3
	mov      r5, r0                   ; 020107D4 0050a0e1
	mov      r2, r4                   ; 020107D8 0420a0e1
	mov      r1, #2                   ; 020107DC 0210a0e3
	bl       Sub_0201019C             ; 020107E0 6dfeffeb
	ldr      r0, [r5]                 ; 020107E4 000095e5
	mov      r1, #0                   ; 020107E8 0010a0e3
	str      r1, [r0, #0xc]           ; 020107EC 0c1080e5
	ldr      r1, [r5]                 ; 020107F0 001095e5
	ldr      r2, [pc, #0x1c]          ; 020107F4 1c209fe5
	mov      r0, r5                   ; 020107F8 0500a0e1
	str      r2, [r1, #0x10]          ; 020107FC 102081e5
	ldr      r3, [r5]                 ; 02010800 003095e5
	mov      r2, r4                   ; 02010804 0420a0e1
	mov      r1, #6                   ; 02010808 0610a0e3
	str      r4, [r3, #0x14]          ; 0201080C 144083e5
	bl       Sub_0201019C             ; 02010810 61feffeb
	pop      {r3, r4, r5, pc}         ; 02010814 3880bde8
	.word    0x0215EA00          ; 02010818


Backup_0201081C::
; References strings: "[SDK+NINTENDO:BACKUP]"
; arm at 0x0201081C, 0x50 bytes, class: backup
; calls: Thunk_02000B64, CacheMpu_0200FBE8, Sub_0200FDF8, CacheMpu_020076A4, Sub_0200FFF0
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0201081C 70402de9
	mov      r6, r0                   ; 02010820 0060a0e1
	; string "[SDK+NINTENDO:BACKUP]"
	ldr      r0, [pc, #0x38]          ; 02010824 38009fe5
	mov      r5, r1                   ; 02010828 0150a0e1
	mov      r4, r2                   ; 0201082C 0240a0e1
	bl       Thunk_02000B64           ; 02010830 cbc0ffeb
	bl       CacheMpu_0200FBE8        ; 02010834 ebfcffeb
	bl       Sub_0200FDF8             ; 02010838 6efdffeb
	and      r0, r6, r0               ; 0201083C 000006e0
	cmp      r6, r0                   ; 02010840 000056e1
	beq      .loc_0201084C            ; 02010844 0000000a
	bl       CacheMpu_020076A4        ; 02010848 95dbffeb
.loc_0201084C:
	ldr      r0, [pc, #0x14]          ; 0201084C 14009fe5
	mov      r2, r5                   ; 02010850 0520a0e1
	mov      r3, r4                   ; 02010854 0430a0e1
	mov      r1, #1                   ; 02010858 0110a0e3
	bl       Sub_0200FFF0             ; 0201085C e3fdffeb
	pop      {r4, r5, r6, pc}         ; 02010860 7080bde8
	; ptr to string "[SDK+NINTENDO:BACKUP]"
	.word    0x02000BAC          ; 02010864
	.word    0x0215E4C0          ; 02010868


BackupSub_0201086C::
; General logic (not yet identified)
; arm at 0x0201086C, 0x6C bytes, class: backup
; calls: Backup_0201081C, Sub_0200FF30
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0201086C 70402de9
	ldr      ip, [sp, #0x20]          ; 02010870 20c09de5
	mov      r6, r0                   ; 02010874 0060a0e1
	mov      r4, r2                   ; 02010878 0240a0e1
	mov      r5, r1                   ; 0201087C 0150a0e1
	mov      r0, #1                   ; 02010880 0100a0e3
	cmp      ip, #0                   ; 02010884 00005ce3
	ldr      r2, [sp, #0x10]          ; 02010888 10209de5
	movne    r0, #2                   ; 0201088C 0200a013
	mov      r1, r3                   ; 02010890 0310a0e1
	bl       Backup_0201081C          ; 02010894 e0ffffeb
	ldr      r2, [pc, #0x30]          ; 02010898 30209fe5
	ldr      r1, [sp, #0x18]          ; 0201089C 18109de5
	str      r6, [r2, #0x4fc]         ; 020108A0 fc6482e5
	str      r5, [r2, #0x500]         ; 020108A4 005582e5
	str      r4, [r2, #0x504]         ; 020108A8 044582e5
	str      r1, [r2, #0x510]         ; 020108AC 101582e5
	ldr      r0, [sp, #0x1c]          ; 020108B0 1c009de5
	ldr      r3, [sp, #0x20]          ; 020108B4 20309de5
	str      r0, [r2, #0x514]         ; 020108B8 140582e5
	ldr      r1, [sp, #0x14]          ; 020108BC 14109de5
	; func pointer
	ldr      r0, [pc, #0xc]           ; 020108C0 0c009fe5
	str      r3, [r2, #0x518]         ; 020108C4 183582e5
	bl       Sub_0200FF30             ; 020108C8 98fdffeb
	pop      {r4, r5, r6, pc}         ; 020108CC 7080bde8
	.word    0x0215E4C0          ; 020108D0
	; func pointer -> Backup_020102EC
	.word    0x020102EC          ; 020108D4


BackupSub_020108D8::
; General logic (not yet identified)
; arm at 0x020108D8, 0x40 bytes, class: backup
; calls: CacheMpu_020076A4, Backup_0201081C, BackupSub_02010484, Sub_0200FF30
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020108D8 38402de9
	movs     r5, r0                   ; 020108DC 0050b0e1
	bne      .loc_020108E8            ; 020108E0 0000001a
	bl       CacheMpu_020076A4        ; 020108E4 6edbffeb
.loc_020108E8:
	mov      r4, #0                   ; 020108E8 0040a0e3
	mov      r0, r4                   ; 020108EC 0400a0e1
	mov      r1, r4                   ; 020108F0 0410a0e1
	mov      r2, r4                   ; 020108F4 0420a0e1
	bl       Backup_0201081C          ; 020108F8 c7ffffeb
	mov      r0, r5                   ; 020108FC 0500a0e1
	bl       BackupSub_02010484       ; 02010900 dffeffeb
	; func pointer
	ldr      r0, [pc, #8]             ; 02010904 08009fe5
	mov      r1, r4                   ; 02010908 0410a0e1
	bl       Sub_0200FF30             ; 0201090C 87fdffeb
	pop      {r3, r4, r5, pc}         ; 02010910 3880bde8
	; func pointer -> Sub_020107CC
	.word    0x020107CC          ; 02010914


BackupSub_02010918::
; Leaf function (calls nothing)
; arm at 0x02010918, 0x14 bytes
; called from 4 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02010918 08009fe5
	ldr      r0, [r0]                 ; 0201091C 000090e5
	ldr      r0, [r0, #4]             ; 02010920 040090e5
	bx       lr                       ; 02010924 1eff2fe1
	.word    0x0215E4C0          ; 02010928


BackupSub_0201092C::
; Leaf function (calls nothing)
; arm at 0x0201092C, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 0201092C 08009fe5
	ldr      r0, [r0]                 ; 02010930 000090e5
	ldr      r0, [r0, #0x18]          ; 02010934 180090e5
	bx       lr                       ; 02010938 1eff2fe1
	.word    0x0215E4C0          ; 0201093C


BackupSub_02010940::
; Leaf function (calls nothing)
; arm at 0x02010940, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02010940 08009fe5
	ldr      r0, [r0]                 ; 02010944 000090e5
	ldr      r0, [r0, #0x1c]          ; 02010948 1c0090e5
	bx       lr                       ; 0201094C 1eff2fe1
	.word    0x0215E4C0          ; 02010950


BackupSub_02010954::
; Leaf function (calls nothing)
; arm at 0x02010954, 0x14 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02010954 08009fe5
	ldr      r0, [r0]                 ; 02010958 000090e5
	ldr      r0, [r0, #0x24]          ; 0201095C 240090e5
	bx       lr                       ; 02010960 1eff2fe1
	.word    0x0215E4C0          ; 02010964


BackupSub_02010968::
; Thunk/veneer: forwards control to another routine
; arm at 0x02010968, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02010968 00c09fe5
	bx       ip                       ; 0201096C 1cff2fe1
	; func pointer -> Sub_0200FE10
	.word    0x0200FE10          ; 02010970


BackupSub_02010974::
; Thunk/veneer: forwards control to another routine
; arm at 0x02010974, 0xC bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02010974 00c09fe5
	bx       ip                       ; 02010978 1cff2fe1
	; func pointer -> Sub_0200FE30
	.word    0x0200FE30          ; 0201097C

