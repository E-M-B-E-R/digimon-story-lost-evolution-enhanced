; wifi_hw/wifi_hw_02399FBC.s  0x02399FBC-0x0239C1A4  (wifi_hw)
; WiFi hardware access. Categories are heuristic.

	.text


WifiHw_02399FBC::
; Accesses hardware: WiFi hardware
; arm at 0x02399FBC, 0xB8 bytes, class: wifi_hw
; calls: WifiRamWrite8
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02399FBC 38402de9
	mov      r4, r0                   ; 02399FC0 0040a0e1
	cmp      r4, #0xa                 ; 02399FC4 0a0054e3
	movlo    r0, #5                   ; 02399FC8 0500a033
	blo      .loc_0239A064            ; 02399FCC 2400003a
	ldr      r0, [pc, #0x94]          ; 02399FD0 94009fe5
	cmp      r1, #0                   ; 02399FD4 000051e3
	ldr      r0, [r0]                 ; 02399FD8 000090e5
	add      r0, r0, #0x300           ; 02399FDC 030c80e2
	strh     r4, [r0, #0x3c]          ; 02399FE0 bc43c0e1
	; HW: WiFi hardware
	ldrne    r0, [pc, #0x84]          ; 02399FE4 84009f15
	; HW: WiFi hardware
	strhne   r4, [r0]                 ; 02399FE8 b040c011
	ldr      r0, [pc, #0x78]          ; 02399FEC 78009fe5
	ldr      r1, [r0]                 ; 02399FF0 001090e5
	add      r0, r1, #0x400           ; 02399FF4 010b81e2
	ldrh     r0, [r0, #0xa4]          ; 02399FF8 b40ad0e1
	cmp      r0, #0                   ; 02399FFC 000050e3
	beq      .loc_0239A060            ; 0239A000 1600000a
	add      r0, r1, #0x300           ; 0239A004 030c81e2
	ldr      r2, [r1, #0x4ac]         ; 0239A008 ac2491e5
	ldrh     r1, [r0, #0x52]          ; 0239A00C b215d0e1
	ldrh     r0, [r0, #0xda]          ; 0239A010 ba0dd0e1
	add      r2, r2, #0x24            ; 0239A014 242082e2
	cmp      r1, #1                   ; 0239A018 010051e3
	add      r5, r2, r0               ; 0239A01C 005082e0
	bne      .loc_0239A044            ; 0239A020 0700001a
	add      r0, r5, #6               ; 0239A024 060085e2
	and      r1, r4, #0xff            ; 0239A028 ff1004e2
	bl       WifiRamWrite8            ; 0239A02C bb0600eb
	asr      r1, r4, #8               ; 0239A030 4414a0e1
	add      r0, r5, #7               ; 0239A034 070085e2
	and      r1, r1, #0xff            ; 0239A038 ff1001e2
	bl       WifiRamWrite8            ; 0239A03C b70600eb
	b        .loc_0239A060            ; 0239A040 060000ea
.loc_0239A044:
	mov      r4, #0xff                ; 0239A044 ff40a0e3
	mov      r1, r4                   ; 0239A048 0410a0e1
	add      r0, r5, #6               ; 0239A04C 060085e2
	bl       WifiRamWrite8            ; 0239A050 b20600eb
	mov      r1, r4                   ; 0239A054 0410a0e1
	add      r0, r5, #7               ; 0239A058 070085e2
	bl       WifiRamWrite8            ; 0239A05C af0600eb
.loc_0239A060:
	mov      r0, #0                   ; 0239A060 0000a0e3
.loc_0239A064:
	pop      {r3, r4, r5, lr}         ; 0239A064 3840bde8
	bx       lr                       ; 0239A068 1eff2fe1
	.word    0x0380FFF4          ; 0239A06C
	; HW: WiFi hardware
	.word    0x04808134          ; 0239A070


WifiHw_0239A074::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0239A074, 0x30 bytes, class: wifi_hw
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x24]          ; 0239A074 24109fe5
	mov      r2, #0                   ; 0239A078 0020a0e3
	ldr      r1, [r1]                 ; 0239A07C 001091e5
	add      r3, r1, #0x384           ; 0239A080 e13f81e2
.loc_0239A084:
	ldrh     r1, [r0], #2             ; 0239A084 b210d0e0
	add      r2, r2, #1               ; 0239A088 012082e2
	cmp      r2, #0x10                ; 0239A08C 100052e3
	strh     r1, [r3], #2             ; 0239A090 b210c3e0
	blo      .loc_0239A084            ; 0239A094 faffff3a
	mov      r0, #0                   ; 0239A098 0000a0e3
	bx       lr                       ; 0239A09C 1eff2fe1
	.word    0x0380FFF4          ; 0239A0A0


WifiHw_0239A0A4::
; Accesses hardware: WiFi hardware
; arm at 0x0239A0A4, 0xC0 bytes, class: wifi_hw
; calls: WifiHw_0239AA1C
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 0239A0A4 08402de9
	ldr      r1, [pc, #0xa4]          ; 0239A0A8 a4109fe5
	cmp      r0, #1                   ; 0239A0AC 010050e3
	ldr      r2, [r1]                 ; 0239A0B0 002091e5
	movhi    r0, #5                   ; 0239A0B4 0500a083
	add      r1, r2, #0x344           ; 0239A0B8 d11f82e2
	bhi      .loc_0239A14C            ; 0239A0BC 2200008a
	add      r2, r2, #0x300           ; 0239A0C0 032c82e2
	ldrh     ip, [r2, #0x3a]          ; 0239A0C4 bac3d2e1
	lsl      r3, r0, #0x1f            ; 0239A0C8 803fa0e1
	bic      ip, ip, #4               ; 0239A0CC 04c0cce3
	orr      r3, ip, r3, lsr #29      ; 0239A0D0 a33e8ce1
	strh     r3, [r2, #0x3a]          ; 0239A0D4 ba33c2e1
	cmp      r0, #0                   ; 0239A0D8 000050e3
	ldrheq   r3, [r1, #0x7c]          ; 0239A0DC bc37d101
	ldreq    r2, [pc, #0x70]          ; 0239A0E0 70209f05
	andeq    r2, r3, r2               ; 0239A0E4 02200300
	ldrhne   r2, [r1, #0x7c]          ; 0239A0E8 bc27d111
	orrne    r2, r2, #0x20            ; 0239A0EC 20208213
	strh     r2, [r1, #0x7c]          ; 0239A0F0 bc27c1e1
	ldrh     r2, [r1, #8]             ; 0239A0F4 b820d1e1
	cmp      r2, #0x40                ; 0239A0F8 400052e3
	ldreq    r2, [pc, #0x50]          ; 0239A0FC 50209f05
	ldreq    r3, [r2]                 ; 0239A100 00309205
	addeq    r2, r3, #0x300           ; 0239A104 032c8302
	ldrheq   r2, [r2, #0x2e]          ; 0239A108 be22d201
	cmpeq    r2, #1                   ; 0239A10C 01005203
	ldrheq   r2, [r1, #0x7c]          ; 0239A110 bc27d101
	ldreq    r1, [r3, #0x4ac]         ; 0239A114 ac149305
	strheq   r2, [r1, #0x2e]          ; 0239A118 be22c101
	cmp      r0, #0                   ; 0239A11C 000050e3
	; HW: WiFi hardware
	ldreq    r2, [pc, #0x34]          ; 0239A120 34209f05
	ldreq    r0, [pc, #0x34]          ; 0239A124 34009f05
	; HW: WiFi hardware
	ldrheq   r1, [r2]                 ; 0239A128 b010d201
	andeq    r0, r1, r0               ; 0239A12C 00000100
	; HW: WiFi hardware
	ldrne    r1, [pc, #0x24]          ; 0239A130 24109f15
	; HW: WiFi hardware
	strheq   r0, [r2]                 ; 0239A134 b000c201
	; HW: WiFi hardware
	ldrhne   r0, [r1]                 ; 0239A138 b000d111
	orrne    r0, r0, #6               ; 0239A13C 06008013
	; HW: WiFi hardware
	strhne   r0, [r1]                 ; 0239A140 b000c111
	bl       WifiHw_0239AA1C          ; 0239A144 340200eb
	mov      r0, #0                   ; 0239A148 0000a0e3
.loc_0239A14C:
	pop      {r3, lr}                 ; 0239A14C 0840bde8
	bx       lr                       ; 0239A150 1eff2fe1
	.word    0x0380FFF4          ; 0239A154
	.word    0x0000FFDF          ; 0239A158
	; HW: WiFi hardware
	.word    0x048080BC          ; 0239A15C
	.word    0x0000FFF9          ; 0239A160


WifiHw_0239A164::
; Leaf function (calls nothing)
; arm at 0x0239A164, 0x24 bytes, class: wifi_hw
; called from 2 known site(s)
	.arm
	cmp      r0, #1                   ; 0239A164 010050e3
	ldrls    r1, [pc, #0x14]          ; 0239A168 14109f95
	movhi    r0, #5                   ; 0239A16C 0500a083
	ldrls    r1, [r1]                 ; 0239A170 00109195
	addls    r1, r1, #0x300           ; 0239A174 031c8192
	strhls   r0, [r1, #0x32]          ; 0239A178 b203c191
	movls    r0, #0                   ; 0239A17C 0000a093
	bx       lr                       ; 0239A180 1eff2fe1
	.word    0x0380FFF4          ; 0239A184


WifiHw_0239A188::
; General logic (not yet identified)
; arm at 0x0239A188, 0x44 bytes, class: wifi_hw
; calls: WifiHw_0239B420
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0239A188 10402de9
	cmp      r0, #3                   ; 0239A18C 030050e3
	mov      r4, r1                   ; 0239A190 0140a0e1
	movhi    r0, #5                   ; 0239A194 0500a083
	bhi      .loc_0239A1C4            ; 0239A198 0900008a
	cmp      r4, #0x3f                ; 0239A19C 3f0054e3
	movhi    r0, #5                   ; 0239A1A0 0500a083
	bhi      .loc_0239A1C4            ; 0239A1A4 0600008a
	mov      r1, r0                   ; 0239A1A8 0010a0e1
	mov      r0, #0x13                ; 0239A1AC 1300a0e3
	bl       WifiHw_0239B420          ; 0239A1B0 9a0400eb
	mov      r1, r4                   ; 0239A1B4 0410a0e1
	mov      r0, #0x35                ; 0239A1B8 3500a0e3
	bl       WifiHw_0239B420          ; 0239A1BC 970400eb
	mov      r0, #0                   ; 0239A1C0 0000a0e3
.loc_0239A1C4:
	pop      {r4, lr}                 ; 0239A1C4 1040bde8
	bx       lr                       ; 0239A1C8 1eff2fe1


WifiHw_0239A1CC::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x0239A1CC, 0x68 bytes, class: wifi_hw
; called from 2 known site(s)
	.arm
	cmp      r0, #1                   ; 0239A1CC 010050e3
	movhi    r0, #5                   ; 0239A1D0 0500a083
	bxhi     lr                       ; 0239A1D4 1eff2f81
	ldr      r3, [pc, #0x4c]          ; 0239A1D8 4c309fe5
	lsl      r0, r0, #0x10            ; 0239A1DC 0008a0e1
	ldr      r2, [r3]                 ; 0239A1E0 002093e5
	lsr      r1, r0, #0x10            ; 0239A1E4 2018a0e1
	add      r0, r2, #0x300           ; 0239A1E8 030c82e2
	ldrh     r2, [r0, #0x3a]          ; 0239A1EC ba23d0e1
	lsl      r1, r1, #0x1f            ; 0239A1F0 811fa0e1
	bic      r2, r2, #8               ; 0239A1F4 0820c2e3
	orr      r1, r2, r1, lsr #28      ; 0239A1F8 211e82e1
	strh     r1, [r0, #0x3a]          ; 0239A1FC ba13c0e1
	ldr      r0, [r3]                 ; 0239A200 000093e5
	; HW: WiFi hardware
	ldr      r1, [pc, #0x24]          ; 0239A204 24109fe5
	add      r0, r0, #0x300           ; 0239A208 030c80e2
	ldrh     r3, [r0, #0x3a]          ; 0239A20C ba33d0e1
	mov      r0, #0                   ; 0239A210 0000a0e3
	lsl      r2, r3, #0x1c            ; 0239A214 032ea0e1
	lsl      r3, r3, #0x1a            ; 0239A218 033da0e1
	lsr      r2, r2, #0x1f            ; 0239A21C a22fa0e1
	eor      r2, r2, r3, lsr #31      ; 0239A220 a32f22e0
	; HW: WiFi hardware
	strh     r2, [r1]                 ; 0239A224 b020c1e1
	bx       lr                       ; 0239A228 1eff2fe1
	.word    0x0380FFF4          ; 0239A22C
	; HW: WiFi hardware
	.word    0x04808290          ; 0239A230


WifiHw_0239A234::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x0239A234, 0xCC bytes, class: wifi_hw
; called from 2 known site(s)
	.arm
	ldr      r2, [pc, #0xbc]          ; 0239A234 bc209fe5
	cmp      r0, #1                   ; 0239A238 010050e3
	cmpls    r1, #1                   ; 0239A23C 01005193
	movhi    r0, #5                   ; 0239A240 0500a083
	bxhi     lr                       ; 0239A244 1eff2f81
	cmp      r0, #0                   ; 0239A248 000050e3
	beq      .loc_0239A25C            ; 0239A24C 0200000a
	cmp      r0, #1                   ; 0239A250 010050e3
	beq      .loc_0239A284            ; 0239A254 0a00000a
	b        .loc_0239A2A8            ; 0239A258 120000ea
.loc_0239A25C:
	ldr      r3, [r2]                 ; 0239A25C 003092e5
	lsl      r1, r1, #0x10            ; 0239A260 0118a0e1
	add      r3, r3, #0x300           ; 0239A264 033c83e2
	ldrh     ip, [r3, #0x3a]          ; 0239A268 bac3d3e1
	lsr      r1, r1, #0x10            ; 0239A26C 2118a0e1
	bic      ip, ip, #0x20            ; 0239A270 20c0cce3
	lsl      r1, r1, #0x1f            ; 0239A274 811fa0e1
	orr      r1, ip, r1, lsr #26      ; 0239A278 211d8ce1
	strh     r1, [r3, #0x3a]          ; 0239A27C ba13c3e1
	b        .loc_0239A2A8            ; 0239A280 080000ea
.loc_0239A284:
	ldr      r1, [r2]                 ; 0239A284 001092e5
	add      r1, r1, #0x300           ; 0239A288 031c81e2
	ldrh     r3, [r1, #0x2e]          ; 0239A28C be32d1e1
	cmp      r3, #1                   ; 0239A290 010053e3
	movne    r0, #0xb                 ; 0239A294 0b00a013
	bxne     lr                       ; 0239A298 1eff2f11
	ldrh     r3, [r1, #0x3a]          ; 0239A29C ba33d1e1
	bic      r3, r3, #0x20            ; 0239A2A0 2030c3e3
	strh     r3, [r1, #0x3a]          ; 0239A2A4 ba33c1e1
.loc_0239A2A8:
	ldr      r1, [r2]                 ; 0239A2A8 001092e5
	lsl      r0, r0, #0x10            ; 0239A2AC 0008a0e1
	add      r1, r1, #0x300           ; 0239A2B0 031c81e2
	ldrh     r3, [r1, #0x3a]          ; 0239A2B4 ba33d1e1
	lsr      r0, r0, #0x10            ; 0239A2B8 2008a0e1
	bic      r3, r3, #0x10            ; 0239A2BC 1030c3e3
	lsl      r0, r0, #0x1f            ; 0239A2C0 800fa0e1
	orr      r0, r3, r0, lsr #27      ; 0239A2C4 a00d83e1
	strh     r0, [r1, #0x3a]          ; 0239A2C8 ba03c1e1
	ldr      r0, [r2]                 ; 0239A2CC 000092e5
	; HW: WiFi hardware
	ldr      r1, [pc, #0x24]          ; 0239A2D0 24109fe5
	add      r0, r0, #0x300           ; 0239A2D4 030c80e2
	ldrh     r3, [r0, #0x3a]          ; 0239A2D8 ba33d0e1
	mov      r0, #0                   ; 0239A2DC 0000a0e3
	lsl      r2, r3, #0x1c            ; 0239A2E0 032ea0e1
	lsl      r3, r3, #0x1a            ; 0239A2E4 033da0e1
	lsr      r2, r2, #0x1f            ; 0239A2E8 a22fa0e1
	eor      r2, r2, r3, lsr #31      ; 0239A2EC a32f22e0
	; HW: WiFi hardware
	strh     r2, [r1]                 ; 0239A2F0 b020c1e1
	bx       lr                       ; 0239A2F4 1eff2fe1
	.word    0x0380FFF4          ; 0239A2F8
	; HW: WiFi hardware
	.word    0x04808290          ; 0239A2FC


WifiHw_0239A300::
; Leaf function (calls nothing)
; arm at 0x0239A300, 0x40 bytes, class: wifi_hw
; called from 2 known site(s)
	.arm
	cmp      r0, #1                   ; 0239A300 010050e3
	movhi    r0, #5                   ; 0239A304 0500a083
	bxhi     lr                       ; 0239A308 1eff2f81
	ldr      r1, [pc, #0x28]          ; 0239A30C 28109fe5
	lsl      r0, r0, #0x10            ; 0239A310 0008a0e1
	ldr      r2, [r1]                 ; 0239A314 002091e5
	lsr      r1, r0, #0x10            ; 0239A318 2018a0e1
	add      r0, r2, #0x300           ; 0239A31C 030c82e2
	ldrh     r2, [r0, #0x3a]          ; 0239A320 ba23d0e1
	lsl      r1, r1, #0x1f            ; 0239A324 811fa0e1
	bic      r2, r2, #0x40            ; 0239A328 4020c2e3
	orr      r1, r2, r1, lsr #25      ; 0239A32C a11c82e1
	strh     r1, [r0, #0x3a]          ; 0239A330 ba13c0e1
	mov      r0, #0                   ; 0239A334 0000a0e3
	bx       lr                       ; 0239A338 1eff2fe1
	.word    0x0380FFF4          ; 0239A33C


WifiHw_0239A340::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x0239A340, 0x50 bytes, class: wifi_hw
; called from 2 known site(s)
	.arm
	cmp      r0, #1                   ; 0239A340 010050e3
	movhi    r0, #5                   ; 0239A344 0500a083
	bxhi     lr                       ; 0239A348 1eff2f81
	ldr      r2, [pc, #0x34]          ; 0239A34C 34209fe5
	lsl      r1, r0, #0x10            ; 0239A350 0018a0e1
	ldr      r3, [r2]                 ; 0239A354 003092e5
	lsr      r2, r1, #0x10            ; 0239A358 2128a0e1
	add      r1, r3, #0x300           ; 0239A35C 031c83e2
	ldrh     r3, [r1, #0x3a]          ; 0239A360 ba33d1e1
	lsl      r2, r2, #0x1f            ; 0239A364 822fa0e1
	bic      r3, r3, #0x80            ; 0239A368 8030c3e3
	orr      r2, r3, r2, lsr #24      ; 0239A36C 222c83e1
	strh     r2, [r1, #0x3a]          ; 0239A370 ba23c1e1
	; HW: WiFi hardware
	ldreq    r1, [pc, #0x10]          ; 0239A374 10109f05
	; HW: WiFi hardware
	ldrheq   r0, [r1]                 ; 0239A378 b000d101
	; HW: WiFi hardware
	strheq   r0, [r1, #-2]            ; 0239A37C b2004101
	mov      r0, #0                   ; 0239A380 0000a0e3
	bx       lr                       ; 0239A384 1eff2fe1
	.word    0x0380FFF4          ; 0239A388
	; HW: WiFi hardware
	.word    0x0480802A          ; 0239A38C


WifiHw_0239A390::
; Leaf function (calls nothing)
; arm at 0x0239A390, 0x40 bytes, class: wifi_hw
; called from 2 known site(s)
	.arm
	cmp      r0, #1                   ; 0239A390 010050e3
	movhi    r0, #5                   ; 0239A394 0500a083
	bxhi     lr                       ; 0239A398 1eff2f81
	ldr      r1, [pc, #0x28]          ; 0239A39C 28109fe5
	lsl      r0, r0, #0x10            ; 0239A3A0 0008a0e1
	ldr      r2, [r1]                 ; 0239A3A4 002091e5
	lsr      r1, r0, #0x10            ; 0239A3A8 2018a0e1
	add      r0, r2, #0x300           ; 0239A3AC 030c82e2
	ldrh     r2, [r0, #0x3a]          ; 0239A3B0 ba23d0e1
	lsl      r1, r1, #0x1f            ; 0239A3B4 811fa0e1
	bic      r2, r2, #0x100           ; 0239A3B8 012cc2e3
	orr      r1, r2, r1, lsr #23      ; 0239A3BC a11b82e1
	strh     r1, [r0, #0x3a]          ; 0239A3C0 ba13c0e1
	mov      r0, #0                   ; 0239A3C4 0000a0e3
	bx       lr                       ; 0239A3C8 1eff2fe1
	.word    0x0380FFF4          ; 0239A3CC


WifiHw_0239A3D0::
; Accesses hardware: WiFi hardware
; arm at 0x0239A3D0, 0x68 bytes, class: wifi_hw
; calls: Sub_0239AF1C
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0239A3D0 38402de9
	ldr      r1, [pc, #0x50]          ; 0239A3D4 50109fe5
	mov      r5, r0                   ; 0239A3D8 0050a0e1
	ldr      r0, [r1]                 ; 0239A3DC 000091e5
	mov      r1, r5                   ; 0239A3E0 0510a0e1
	add      r0, r0, #0x3a8           ; 0239A3E4 ea0f80e2
	bl       Sub_0239AF1C             ; 0239A3E8 cb0200eb
	; HW: WiFi hardware
	ldr      r4, [pc, #0x3c]          ; 0239A3EC 3c409fe5
	mov      r1, r5                   ; 0239A3F0 0510a0e1
	; HW: WiFi hardware
	mov      r0, r4                   ; 0239A3F4 0400a0e1
	bl       Sub_0239AF1C             ; 0239A3F8 c70200eb
	ldrh     r0, [r5]                 ; 0239A3FC b000d5e1
	tst      r0, #1                   ; 0239A400 010010e3
	; HW: WiFi hardware
	ldrhne   r1, [r4, #0xb0]          ; 0239A404 b01bd411
	ldrne    r0, [pc, #0x24]          ; 0239A408 24009f15
	andne    r0, r1, r0               ; 0239A40C 00000110
	; HW: WiFi hardware
	strhne   r0, [r4, #0xb0]          ; 0239A410 b00bc411
	; HW: WiFi hardware
	ldrheq   r0, [r4, #0xb0]          ; 0239A414 b00bd401
	orreq    r0, r0, #0x400           ; 0239A418 010b8003
	; HW: WiFi hardware
	strheq   r0, [r4, #0xb0]          ; 0239A41C b00bc401
	mov      r0, #0                   ; 0239A420 0000a0e3
	pop      {r3, r4, r5, lr}         ; 0239A424 3840bde8
	bx       lr                       ; 0239A428 1eff2fe1
	.word    0x0380FFF4          ; 0239A42C
	; HW: WiFi hardware
	.word    0x04808020          ; 0239A430
	.word    0x0000FBFF          ; 0239A434


WifiHw_0239A438::
; Contains a loop
; arm at 0x0239A438, 0x110 bytes, class: wifi_hw
; calls: WifiRamRead8, WifiRamWrite8
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0239A438 f0472de9
	ldr      r2, [pc, #0x100]         ; 0239A43C 00219fe5
	mov      r8, r0                   ; 0239A440 0080a0e1
	ldr      r2, [r2]                 ; 0239A444 002092e5
	mov      sb, #0                   ; 0239A448 0090a0e3
	cmp      r8, #0x20                ; 0239A44C 200058e3
	mov      r7, r1                   ; 0239A450 0170a0e1
	add      r4, r2, #0x344           ; 0239A454 d14f82e2
	mov      r6, sb                   ; 0239A458 0960a0e1
	movhi    r0, #5                   ; 0239A45C 0500a083
	bhi      .loc_0239A53C            ; 0239A460 3500008a
	ldrh     r0, [r4, #8]             ; 0239A464 b800d4e1
	cmp      r0, #0x40                ; 0239A468 400050e3
	addeq    r0, r2, #0x300           ; 0239A46C 030c8202
	ldrheq   r0, [r0, #0x2e]          ; 0239A470 be02d001
	cmpeq    r0, #1                   ; 0239A474 01005003
	bne      .loc_0239A498            ; 0239A478 0600001a
	ldrh     r0, [r4, #0x1e]          ; 0239A47C be01d4e1
	cmp      r0, r8                   ; 0239A480 080050e1
	movne    r0, #6                   ; 0239A484 0600a013
	bne      .loc_0239A53C            ; 0239A488 2b00001a
	ldrh     r0, [r4, #0x92]          ; 0239A48C b209d4e1
	cmp      r0, #0                   ; 0239A490 000050e3
	movne    r6, #1                   ; 0239A494 0160a013
.loc_0239A498:
	mov      r5, #0                   ; 0239A498 0050a0e3
	add      sl, r4, #0x20            ; 0239A49C 20a084e2
	b        .loc_0239A4C0            ; 0239A4A0 060000ea
.loc_0239A4A4:
	mov      r0, r7                   ; 0239A4A4 0700a0e1
	bl       WifiRamRead8             ; 0239A4A8 a70500eb
	mov      r1, r0                   ; 0239A4AC 0010a0e1
	add      r0, sl, r5               ; 0239A4B0 05008ae0
	bl       WifiRamWrite8            ; 0239A4B4 990500eb
	add      r7, r7, #1               ; 0239A4B8 017087e2
	add      r5, r5, #1               ; 0239A4BC 015085e2
.loc_0239A4C0:
	cmp      r5, r8                   ; 0239A4C0 080055e1
	blo      .loc_0239A4A4            ; 0239A4C4 f6ffff3a
	add      r7, r4, #0x20            ; 0239A4C8 207084e2
	b        .loc_0239A4E0            ; 0239A4CC 030000ea
.loc_0239A4D0:
	mov      r1, sb                   ; 0239A4D0 0910a0e1
	add      r0, r7, r5               ; 0239A4D4 050087e0
	bl       WifiRamWrite8            ; 0239A4D8 900500eb
	add      r5, r5, #1               ; 0239A4DC 015085e2
.loc_0239A4E0:
	cmp      r5, #0x20                ; 0239A4E0 200055e3
	blo      .loc_0239A4D0            ; 0239A4E4 f9ffff3a
	strh     r8, [r4, #0x1e]          ; 0239A4E8 be81c4e1
	cmp      r6, #0                   ; 0239A4EC 000056e3
	beq      .loc_0239A538            ; 0239A4F0 1000000a
	ldr      r1, [pc, #0x48]          ; 0239A4F4 48109fe5
	ldrh     r0, [r4, #0x92]          ; 0239A4F8 b209d4e1
	ldr      r1, [r1]                 ; 0239A4FC 001091e5
	mov      r5, #0                   ; 0239A500 0050a0e3
	ldr      r1, [r1, #0x4ac]         ; 0239A504 ac1491e5
	add      r4, r4, #0x20            ; 0239A508 204084e2
	add      r1, r1, #0x26            ; 0239A50C 261081e2
	add      r6, r1, r0               ; 0239A510 006081e0
	b        .loc_0239A530            ; 0239A514 050000ea
.loc_0239A518:
	add      r0, r4, r5               ; 0239A518 050084e0
	bl       WifiRamRead8             ; 0239A51C 8a0500eb
	mov      r1, r0                   ; 0239A520 0010a0e1
	add      r0, r6, r5               ; 0239A524 050086e0
	bl       WifiRamWrite8            ; 0239A528 7c0500eb
	add      r5, r5, #1               ; 0239A52C 015085e2
.loc_0239A530:
	cmp      r5, r8                   ; 0239A530 080055e1
	blo      .loc_0239A518            ; 0239A534 f7ffff3a
.loc_0239A538:
	mov      r0, #0                   ; 0239A538 0000a0e3
.loc_0239A53C:
	pop      {r4, r5, r6, r7, r8, sb, sl, lr} ; 0239A53C f047bde8
	bx       lr                       ; 0239A540 1eff2fe1
	.word    0x0380FFF4          ; 0239A544


WifiHw_0239A548::
; Accesses hardware: WiFi hardware
; arm at 0x0239A548, 0x58 bytes, class: wifi_hw
; calls: WifiHw_0239AC70
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 0239A548 08402de9
	cmp      r0, #0xa                 ; 0239A54C 0a0050e3
	blo      .loc_0239A55C            ; 0239A550 0100003a
	cmp      r0, #0x3e8               ; 0239A554 fa0f50e3
	bls      .loc_0239A564            ; 0239A558 0100009a
.loc_0239A55C:
	mov      r0, #5                   ; 0239A55C 0500a0e3
	b        .loc_0239A590            ; 0239A560 0a0000ea
.loc_0239A564:
	ldr      r3, [pc, #0x2c]          ; 0239A564 2c309fe5
	; HW: WiFi hardware
	ldr      r2, [pc, #0x2c]          ; 0239A568 2c209fe5
	ldr      r1, [r3]                 ; 0239A56C 001093e5
	add      r1, r1, #0x300           ; 0239A570 031c81e2
	strh     r0, [r1, #0xb2]          ; 0239A574 b20bc1e1
	; HW: WiFi hardware
	strh     r0, [r2]                 ; 0239A578 b000c2e1
	ldr      r0, [r3]                 ; 0239A57C 000093e5
	add      r0, r0, #0x300           ; 0239A580 030c80e2
	ldrh     r0, [r0, #0x38]          ; 0239A584 b803d0e1
	bl       WifiHw_0239AC70          ; 0239A588 b80100eb
	mov      r0, #0                   ; 0239A58C 0000a0e3
.loc_0239A590:
	pop      {r3, lr}                 ; 0239A590 0840bde8
	bx       lr                       ; 0239A594 1eff2fe1
	.word    0x0380FFF4          ; 0239A598
	; HW: WiFi hardware
	.word    0x0480808C          ; 0239A59C


WifiHw_0239A5A0::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x0239A5A0, 0x44 bytes, class: wifi_hw
; called from 3 known site(s)
	.arm
	cmp      r0, #1                   ; 0239A5A0 010050e3
	blo      .loc_0239A5B0            ; 0239A5A4 0100003a
	cmp      r0, #0xff                ; 0239A5A8 ff0050e3
	bls      .loc_0239A5B8            ; 0239A5AC 0100009a
.loc_0239A5B0:
	mov      r0, #5                   ; 0239A5B0 0500a0e3
	bx       lr                       ; 0239A5B4 1eff2fe1
.loc_0239A5B8:
	ldr      r1, [pc, #0x1c]          ; 0239A5B8 1c109fe5
	; HW: WiFi hardware
	ldr      r2, [pc, #0x1c]          ; 0239A5BC 1c209fe5
	ldr      r1, [r1]                 ; 0239A5C0 001091e5
	add      r1, r1, #0x300           ; 0239A5C4 031c81e2
	strh     r0, [r1, #0xb8]          ; 0239A5C8 b80bc1e1
	; HW: WiFi hardware
	strh     r0, [r2]                 ; 0239A5CC b000c2e1
	mov      r0, #0                   ; 0239A5D0 0000a0e3
	; HW: WiFi hardware
	strh     r0, [r2, #-6]            ; 0239A5D4 b60042e1
	bx       lr                       ; 0239A5D8 1eff2fe1
	.word    0x0380FFF4          ; 0239A5DC
	; HW: WiFi hardware
	.word    0x0480808E          ; 0239A5E0


WifiHw_0239A5E4::
; Leaf function (calls nothing)
; arm at 0x0239A5E4, 0x34 bytes, class: wifi_hw
; called from 1 known site(s)
	.arm
	cmp      r0, #1                   ; 0239A5E4 010050e3
	blo      .loc_0239A5F4            ; 0239A5E8 0100003a
	cmp      r0, #0xff                ; 0239A5EC ff0050e3
	bls      .loc_0239A5FC            ; 0239A5F0 0100009a
.loc_0239A5F4:
	mov      r0, #5                   ; 0239A5F4 0500a0e3
	bx       lr                       ; 0239A5F8 1eff2fe1
.loc_0239A5FC:
	ldr      r1, [pc, #0x10]          ; 0239A5FC 10109fe5
	ldr      r1, [r1]                 ; 0239A600 001091e5
	add      r1, r1, #0x300           ; 0239A604 031c81e2
	strh     r0, [r1, #0xb4]          ; 0239A608 b40bc1e1
	mov      r0, #0                   ; 0239A60C 0000a0e3
	bx       lr                       ; 0239A610 1eff2fe1
	.word    0x0380FFF4          ; 0239A614


WifiHw_0239A618::
; Accesses hardware: WiFi hardware
; arm at 0x0239A618, 0x158 bytes, class: wifi_hw
; calls: Sub_023A5AD0, WifiHw_02399C64, WifiHw_02399CC0, WifiHw_02399CF0, WifiHw_02399D30, WifiHw_02399DAC, WifiHw_02399DE0, WifiHw_02399E94 ...
; called from 2 known site(s)
	.arm
	push     {r1, r2, r3, r4, r5, lr} ; 0239A618 3e402de9
	add      r5, sp, #2               ; 0239A61C 02508de2
	mov      r0, #0x36                ; 0239A620 3600a0e3
	mov      r2, r5                   ; 0239A624 0520a0e1
	mov      r1, #6                   ; 0239A628 0610a0e3
	bl       Sub_023A5AD0             ; 0239A62C 272d00eb
	mov      r4, #2                   ; 0239A630 0240a0e3
	add      r2, sp, #0               ; 0239A634 00208de2
	mov      r1, r4                   ; 0239A638 0410a0e1
	mov      r0, #0x3c                ; 0239A63C 3c00a0e3
	bl       Sub_023A5AD0             ; 0239A640 222d00eb
	mov      r0, r5                   ; 0239A644 0500a0e1
	bl       WifiHw_02399C64          ; 0239A648 85fdffeb
	mov      r0, #7                   ; 0239A64C 0700a0e3
	bl       WifiHw_02399CC0          ; 0239A650 9afdffeb
	ldrh     r1, [sp]                 ; 0239A654 b010dde1
	rsb      r0, r4, #0x8000          ; 0239A658 020964e2
	and      r0, r1, r0               ; 0239A65C 000001e0
	lsl      r0, r0, #0x10            ; 0239A660 0008a0e1
	lsr      r0, r0, #0x10            ; 0239A664 2008a0e1
	bl       WifiHw_02399CF0          ; 0239A668 a0fdffeb
	mov      r0, r4                   ; 0239A66C 0400a0e1
	bl       WifiHw_02399D30          ; 0239A670 aefdffeb
	mov      r5, #0                   ; 0239A674 0050a0e3
	mov      r0, r5                   ; 0239A678 0500a0e1
	bl       WifiHw_02399DAC          ; 0239A67C cafdffeb
	mov      r0, r5                   ; 0239A680 0500a0e1
	bl       WifiHw_02399DE0          ; 0239A684 d5fdffeb
	mov      r0, r5                   ; 0239A688 0500a0e1
	bl       WifiHw_02399E94          ; 0239A68C 00feffeb
	ldr      r0, [pc, #0xc0]          ; 0239A690 c0009fe5
	bl       WifiHw_02399EB8          ; 0239A694 07feffeb
	mov      r0, #0x1f4               ; 0239A698 7d0fa0e3
	bl       WifiHw_0239A548          ; 0239A69C a9ffffeb
	mov      r0, r5                   ; 0239A6A0 0500a0e1
	bl       Sub_02399F14             ; 0239A6A4 1afeffeb
	mov      r0, r5                   ; 0239A6A8 0500a0e1
	bl       Sub_02399F4C             ; 0239A6AC 26feffeb
	mov      r0, #0x10                ; 0239A6B0 1000a0e3
	bl       Sub_02399F84             ; 0239A6B4 32feffeb
	ldr      r0, [pc, #0x9c]          ; 0239A6B8 9c009fe5
	mov      r1, r5                   ; 0239A6BC 0510a0e1
	bl       WifiHw_02399FBC          ; 0239A6C0 3dfeffeb
	ldr      r0, [pc, #0x94]          ; 0239A6C4 94009fe5
	bl       WifiHw_0239A074          ; 0239A6C8 69feffeb
	mov      r4, #1                   ; 0239A6CC 0140a0e3
	mov      r0, r4                   ; 0239A6D0 0400a0e1
	bl       WifiHw_0239A0A4          ; 0239A6D4 72feffeb
	mov      r0, r5                   ; 0239A6D8 0500a0e1
	bl       WifiHw_0239A164          ; 0239A6DC a0feffeb
	ldr      r0, [pc, #0x7c]          ; 0239A6E0 7c009fe5
	bl       WifiHw_0239A9DC          ; 0239A6E4 bc0000eb
	mov      r0, r5                   ; 0239A6E8 0500a0e1
	mov      r1, #0x1f                ; 0239A6EC 1f10a0e3
	bl       WifiHw_0239A188          ; 0239A6F0 a4feffeb
	mov      r0, #5                   ; 0239A6F4 0500a0e3
	bl       WifiHw_0239AC70          ; 0239A6F8 5c0100eb
	mov      r0, r5                   ; 0239A6FC 0500a0e1
	mov      r1, r5                   ; 0239A700 0510a0e1
	bl       WifiHw_0239A234          ; 0239A704 cafeffeb
	mov      r0, r5                   ; 0239A708 0500a0e1
	bl       WifiHw_0239A1CC          ; 0239A70C aefeffeb
	mov      r0, r5                   ; 0239A710 0500a0e1
	bl       WifiHw_0239A300          ; 0239A714 f9feffeb
	mov      r0, r5                   ; 0239A718 0500a0e1
	bl       WifiHw_0239A340          ; 0239A71C 07ffffeb
	mov      r0, r5                   ; 0239A720 0500a0e1
	bl       WifiHw_0239A390          ; 0239A724 19ffffeb
	; HW: WiFi hardware
	ldr      r1, [pc, #0x38]          ; 0239A728 38109fe5
	; HW: WiFi hardware
	ldrh     r2, [r1]                 ; 0239A72C b020d1e1
	; HW: WiFi hardware
	ldrh     r0, [r1]                 ; 0239A730 b000d1e1
	ldrh     r1, [r1]                 ; 0239A734 b010d1e1
	add      r0, r2, r0, lsl #8       ; 0239A738 000482e0
	bl       Sub_0239BB68             ; 0239A73C 090500eb
	ldr      r0, [pc, #0x24]          ; 0239A740 24009fe5
	ldr      r0, [r0]                 ; 0239A744 000090e5
	add      r0, r0, #0x300           ; 0239A748 030c80e2
	strh     r4, [r0, #0x58]          ; 0239A74C b845c0e1
	pop      {r1, r2, r3, r4, r5, lr} ; 0239A750 3e40bde8
	bx       lr                       ; 0239A754 1eff2fe1
	.word    0x027F5F40          ; 0239A758
	.word    0x0000FFFF          ; 0239A75C
	.word    0x027F5EA0          ; 0239A760
	.word    0x027F5E9C          ; 0239A764
	; HW: WiFi hardware
	.word    0x04808044          ; 0239A768
	.word    0x0380FFF4          ; 0239A76C


WifiHw_0239A770::
; Accesses hardware: WiFi hardware
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0239A770, 0xCC bytes, class: wifi_hw
; called from 5 known site(s)
	.arm
	push     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0239A770 fe4f2de9
	ldr      r7, [pc, #0x250]         ; 0239A774 50729fe5
	mov      r5, r0                   ; 0239A778 0050a0e1
	ldr      r0, [r7]                 ; 0239A77C 000097e5
	ldr      r4, [pc, #0x248]         ; 0239A780 48429fe5
	add      r0, r0, #0x300           ; 0239A784 030c80e2
	ldrh     r0, [r0, #0x2c]          ; 0239A788 bc02d0e1
	cmp      r1, #0                   ; 0239A78C 000051e3
	mov      fp, #1                   ; 0239A790 01b0a0e3
	ldreq    r4, [pc, #0x238]         ; 0239A794 38429f05
	tst      r0, fp, lsl r5           ; 0239A798 1b0510e1
	mov      r6, #0                   ; 0239A79C 0060a0e3
	moveq    r0, #5                   ; 0239A7A0 0500a003
	beq      .loc_0239A9C4            ; 0239A7A4 8600000a
	; HW: WiFi hardware
	ldr      r1, [pc, #0x228]         ; 0239A7A8 28129fe5
	add      r0, fp, #0x8000          ; 0239A7AC 02098be2
	; HW: WiFi hardware
	ldrh     r8, [r1]                 ; 0239A7B0 b080d1e1
	; HW: WiFi hardware
	strh     r0, [r1]                 ; 0239A7B4 b000c1e1
	sub      r3, r1, #4               ; 0239A7B8 043041e2
	; HW: WiFi hardware
	add      r1, r1, #0x1d4           ; 0239A7BC 751f81e2
.loc_0239A7C0:
	ldrh     r2, [r3]                 ; 0239A7C0 b020d3e1
	; HW: WiFi hardware
	ldrh     r0, [r1]                 ; 0239A7C4 b000d1e1
	asr      r2, r2, #8               ; 0239A7C8 4224a0e1
	cmp      r2, #2                   ; 0239A7CC 020052e3
	bne      .loc_0239A7C0            ; 0239A7D0 faffff1a
	cmp      r0, #0                   ; 0239A7D4 000050e3
	beq      .loc_0239A7E4            ; 0239A7D8 0100000a
	cmp      r0, #9                   ; 0239A7DC 090050e3
	bne      .loc_0239A7C0            ; 0239A7E0 f6ffff1a
.loc_0239A7E4:
	ldr      r0, [r7]                 ; 0239A7E4 000097e5
	add      r0, r0, #0x300           ; 0239A7E8 030c80e2
	strh     r5, [r0, #0xbe]          ; 0239A7EC be5bc0e1
	ldr      r1, [r7]                 ; 0239A7F0 001097e5
	add      r0, r1, #0x500           ; 0239A7F4 050c81e2
	ldrh     r0, [r0, #0xfc]          ; 0239A7F8 bc0fd0e1
	cmp      r0, #2                   ; 0239A7FC 020050e3
	beq      .loc_0239A814            ; 0239A800 0300000a
	cmp      r0, #3                   ; 0239A804 030050e3
	beq      .loc_0239A8D8            ; 0239A808 3200000a
	cmp      r0, #5                   ; 0239A80C 050050e3
	bne      .loc_0239A9B0            ; 0239A810 6600001a
.loc_0239A814:
	sub      r5, r5, #1               ; 0239A814 015045e2
	mov      r0, #6                   ; 0239A818 0600a0e3
	mul      sl, r5, r0               ; 0239A81C 95000ae0
	mov      sb, #3                   ; 0239A820 0390a0e3
	str      r6, [sp, #4]             ; 0239A824 04608de5
	mov      r1, sb                   ; 0239A828 0910a0e1
	add      r2, sp, #4               ; 0239A82C 04208de2
	add      r0, sl, #0xf2            ; 0239A830 f2008ae2
	mov      lr, pc                   ; 0239A834 0fe0a0e1
	bx       r4                       ; 0239A838 14ff2fe1


WifiHw_0239A83C::
; General logic (not yet identified)
; arm at 0x0239A83C, 0x1C bytes, class: wifi_hw
; calls: WifiHw_0239B450
; called from 0 known site(s)
	.arm
	ldr      r0, [sp, #4]             ; 0239A83C 04009de5
	bl       WifiHw_0239B450          ; 0239A840 020300eb
	add      r0, sl, #0xf5            ; 0239A844 f5008ae2
	mov      r1, sb                   ; 0239A848 0910a0e1
	add      r2, sp, #4               ; 0239A84C 04208de2
	mov      lr, pc                   ; 0239A850 0fe0a0e1
	bx       r4                       ; 0239A854 14ff2fe1


WifiHw_0239A858::
; General logic (not yet identified)
; arm at 0x0239A858, 0x38 bytes, class: wifi_hw
; calls: WifiHw_0239B450
; called from 0 known site(s)
	.arm
	ldr      r0, [sp, #4]             ; 0239A858 04009de5
	bl       WifiHw_0239B450          ; 0239A85C fb0200eb
	str      r6, [sp, #4]             ; 0239A860 04608de5
	ldr      r0, [r7]                 ; 0239A864 000097e5
	ldr      r0, [r0, #0x608]         ; 0239A868 080690e5
	tst      r0, #0x10000             ; 0239A86C 010810e3
	beq      .loc_0239A8B0            ; 0239A870 0e00000a
	tst      r0, #0x8000              ; 0239A874 020910e3
	bne      .loc_0239A9B0            ; 0239A878 4c00001a
	add      r2, sp, #4               ; 0239A87C 04208de2
	add      r0, r5, #0x154           ; 0239A880 550f85e2
	mov      r1, #1                   ; 0239A884 0110a0e3
	mov      lr, pc                   ; 0239A888 0fe0a0e1
	bx       r4                       ; 0239A88C 14ff2fe1


WifiHw_0239A890::
; General logic (not yet identified)
; arm at 0x0239A890, 0x38 bytes, class: wifi_hw
; calls: WifiHw_0239B450
; called from 0 known site(s)
	.arm
	ldr      r1, [r7]                 ; 0239A890 001097e5
	ldr      r0, [sp, #4]             ; 0239A894 04009de5
	ldr      r1, [r1, #0x608]         ; 0239A898 081691e5
	lsl      r0, r0, #0x1b            ; 0239A89C 800da0e1
	orr      r0, r1, r0, lsr #17      ; 0239A8A0 a00881e1
	str      r0, [sp, #4]             ; 0239A8A4 04008de5
	bl       WifiHw_0239B450          ; 0239A8A8 e80200eb
	b        .loc_0239A9B0            ; 0239A8AC 3f0000ea
.loc_0239A8B0:
	add      r0, r5, #0x46            ; 0239A8B0 460085e2
	add      r2, sp, #4               ; 0239A8B4 04208de2
	add      r0, r0, #0x100           ; 0239A8B8 010c80e2
	mov      r1, #1                   ; 0239A8BC 0110a0e3
	mov      lr, pc                   ; 0239A8C0 0fe0a0e1
	bx       r4                       ; 0239A8C4 14ff2fe1


WifiHw_0239A8C8::
; General logic (not yet identified)
; arm at 0x0239A8C8, 0x40 bytes, class: wifi_hw
; calls: WifiHw_0239B420
; called from 0 known site(s)
	.arm
	ldr      r1, [sp, #4]             ; 0239A8C8 04109de5
	mov      r0, #0x1e                ; 0239A8CC 1e00a0e3
	bl       WifiHw_0239B420          ; 0239A8D0 d20200eb
	b        .loc_0239A9B0            ; 0239A8D4 350000ea
.loc_0239A8D8:
	add      r0, r1, #0x600           ; 0239A8D8 060c81e2
	ldrh     r0, [r0]                 ; 0239A8DC b000d0e1
	mov      sl, #0                   ; 0239A8E0 00a0a0e3
	add      sb, r0, #0xcf            ; 0239A8E4 cf9080e2
	b        .loc_0239A930            ; 0239A8E8 100000ea
.loc_0239A8EC:
	mov      r0, sb                   ; 0239A8EC 0900a0e1
	mov      r1, fp                   ; 0239A8F0 0b10a0e1
	add      r2, sp, #0               ; 0239A8F4 00208de2
	str      r6, [sp, #4]             ; 0239A8F8 04608de5
	str      r6, [sp]                 ; 0239A8FC 00608de5
	mov      lr, pc                   ; 0239A900 0fe0a0e1
	bx       r4                       ; 0239A904 14ff2fe1


WifiHw_0239A908::
; Leaf function (calls nothing)
; arm at 0x0239A908, 0x14 bytes, class: wifi_hw
; called from 0 known site(s)
	.arm
	add      r0, sb, r5               ; 0239A908 050089e0
	mov      r1, fp                   ; 0239A90C 0b10a0e1
	add      r2, sp, #4               ; 0239A910 04208de2
	mov      lr, pc                   ; 0239A914 0fe0a0e1
	bx       r4                       ; 0239A918 14ff2fe1


WifiHw_0239A91C::
; General logic (not yet identified)
; arm at 0x0239A91C, 0x48 bytes, class: wifi_hw
; calls: WifiHw_0239B420
; called from 0 known site(s)
	.arm
	ldr      r0, [sp]                 ; 0239A91C 00009de5
	ldr      r1, [sp, #4]             ; 0239A920 04109de5
	bl       WifiHw_0239B420          ; 0239A924 bd0200eb
	add      sb, sb, #0xf             ; 0239A928 0f9089e2
	add      sl, sl, #1               ; 0239A92C 01a08ae2
.loc_0239A930:
	ldr      r0, [r7]                 ; 0239A930 000097e5
	add      r0, r0, #0x600           ; 0239A934 060c80e2
	ldrh     r0, [r0, #4]             ; 0239A938 b400d0e1
	cmp      sl, r0                   ; 0239A93C 00005ae1
	blo      .loc_0239A8EC            ; 0239A940 e9ffff3a
	mov      sl, #0                   ; 0239A944 00a0a0e3
	b        .loc_0239A99C            ; 0239A948 130000ea
.loc_0239A94C:
	str      r6, [sp, #4]             ; 0239A94C 04608de5
	mov      r0, sb                   ; 0239A950 0900a0e1
	mov      r1, fp                   ; 0239A954 0b10a0e1
	add      r2, sp, #4               ; 0239A958 04208de2
	mov      lr, pc                   ; 0239A95C 0fe0a0e1
	bx       r4                       ; 0239A960 14ff2fe1


WifiHw_0239A964::
; Leaf function (calls nothing)
; arm at 0x0239A964, 0x20 bytes, class: wifi_hw
; called from 0 known site(s)
	.arm
	ldr      r0, [sp, #4]             ; 0239A964 04009de5
	mov      r1, fp                   ; 0239A968 0b10a0e1
	lsl      r0, r0, #8               ; 0239A96C 0004a0e1
	str      r0, [sp, #4]             ; 0239A970 04008de5
	add      r2, sp, #4               ; 0239A974 04208de2
	add      r0, sb, r5               ; 0239A978 050089e0
	mov      lr, pc                   ; 0239A97C 0fe0a0e1
	bx       r4                       ; 0239A980 14ff2fe1


WifiHw_0239A984::
; Accesses hardware: WiFi hardware
; arm at 0x0239A984, 0x58 bytes, class: wifi_hw
; calls: WifiHw_0239B450
; called from 0 known site(s)
	.arm
	ldr      r0, [sp, #4]             ; 0239A984 04009de5
	orr      r0, r0, #0x50000         ; 0239A988 050880e3
	str      r0, [sp, #4]             ; 0239A98C 04008de5
	bl       WifiHw_0239B450          ; 0239A990 ae0200eb
	add      sb, sb, #0xf             ; 0239A994 0f9089e2
	add      sl, sl, #1               ; 0239A998 01a08ae2
.loc_0239A99C:
	ldr      r0, [r7]                 ; 0239A99C 000097e5
	add      r0, r0, #0x600           ; 0239A9A0 060c80e2
	ldrh     r0, [r0, #2]             ; 0239A9A4 b200d0e1
	cmp      sl, r0                   ; 0239A9A8 00005ae1
	blo      .loc_0239A94C            ; 0239A9AC e6ffff3a
.loc_0239A9B0:
	; HW: WiFi hardware
	ldr      r1, [pc, #0x20]          ; 0239A9B0 20109fe5
	mov      r0, #3                   ; 0239A9B4 0300a0e3
	; HW: WiFi hardware
	strh     r8, [r1]                 ; 0239A9B8 b080c1e1
	; HW: WiFi hardware
	strh     r0, [r1, #8]             ; 0239A9BC b800c1e1
	mov      r0, #0                   ; 0239A9C0 0000a0e3
.loc_0239A9C4:
	pop      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0239A9C4 fe4fbde8
	bx       lr                       ; 0239A9C8 1eff2fe1
	.word    0x0380FFF4          ; 0239A9CC
	.word    0x027F5C60          ; 0239A9D0
	.word    0x027F5C00          ; 0239A9D4
	; HW: WiFi hardware
	.word    0x04808040          ; 0239A9D8


WifiHw_0239A9DC::
; General logic (not yet identified)
; arm at 0x0239A9DC, 0x40 bytes, class: wifi_hw
; calls: WifiHw_0239AA1C
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 0239A9DC 08402de9
	ldr      r1, [pc, #0x30]          ; 0239A9E0 30109fe5
	ldrh     r2, [r0]                 ; 0239A9E4 b020d0e1
	ldr      r3, [r1]                 ; 0239A9E8 003091e5
	add      r1, r3, #0x300           ; 0239A9EC 031c83e2
	strh     r2, [r1, #0xa4]          ; 0239A9F0 b42ac1e1
	ldrh     r1, [r0, #2]             ; 0239A9F4 b210d0e1
	ldrh     r0, [r0]                 ; 0239A9F8 b000d0e1
	add      r2, r3, #0x3a4           ; 0239A9FC e92f83e2
	orr      r0, r1, r0               ; 0239AA00 000081e1
	strh     r0, [r2, #2]             ; 0239AA04 b200c2e1
	bl       WifiHw_0239AA1C          ; 0239AA08 030000eb
	mov      r0, #0                   ; 0239AA0C 0000a0e3
	pop      {r3, lr}                 ; 0239AA10 0840bde8
	bx       lr                       ; 0239AA14 1eff2fe1
	.word    0x0380FFF4          ; 0239AA18


WifiHw_0239AA1C::
; Accesses hardware: WiFi hardware
; arm at 0x0239AA1C, 0x80 bytes, class: wifi_hw
; calls: Sub_023A5AD0, Sub_0239B3B0
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 0239AA1C 08402de9
	ldr      r0, [pc, #0x68]          ; 0239AA20 68009fe5
	add      r2, sp, #0               ; 0239AA24 00208de2
	str      r0, [sp]                 ; 0239AA28 00008de5
	mov      r0, #0x58                ; 0239AA2C 5800a0e3
	mov      r1, #2                   ; 0239AA30 0210a0e3
	bl       Sub_023A5AD0             ; 0239AA34 252c00eb
	ldr      r0, [sp]                 ; 0239AA38 00009de5
	add      r0, r0, #2               ; 0239AA3C 020080e2
	add      r0, r0, #0x200           ; 0239AA40 020c80e2
	str      r0, [sp]                 ; 0239AA44 00008de5
	bl       Sub_0239B3B0             ; 0239AA48 580200eb
	cmp      r0, #0x14                ; 0239AA4C 140050e3
	bne      .loc_0239AA7C            ; 0239AA50 0900001a
	ldr      r1, [sp]                 ; 0239AA54 00109de5
	; HW: WiFi hardware
	ldr      r0, [pc, #0x34]          ; 0239AA58 34009fe5
	sub      r1, r1, #0x61            ; 0239AA5C 611041e2
	sub      r1, r1, #0x6100          ; 0239AA60 611c41e2
	str      r1, [sp]                 ; 0239AA64 00108de5
	ldrh     r0, [r0]                 ; 0239AA68 b000d0e1
	tst      r0, #2                   ; 0239AA6C 020010e3
	subne    r0, r1, #0x60            ; 0239AA70 60004112
	subne    r0, r0, #0x6000          ; 0239AA74 060a4012
	strne    r0, [sp]                 ; 0239AA78 00008d15
.loc_0239AA7C:
	ldr      r1, [sp]                 ; 0239AA7C 00109de5
	; HW: WiFi hardware
	ldr      r0, [pc, #0x10]          ; 0239AA80 10009fe5
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 0239AA84 b010c0e1
	pop      {r3, lr}                 ; 0239AA88 0840bde8
	bx       lr                       ; 0239AA8C 1eff2fe1
	.word    0x0000E2E2          ; 0239AA90
	; HW: WiFi hardware
	.word    0x048080BC          ; 0239AA94
	; HW: WiFi hardware
	.word    0x04808140          ; 0239AA98


WifiHw_0239AA9C::
; Accesses hardware: WiFi hardware
; arm at 0x0239AA9C, 0x70 bytes, class: wifi_hw
; calls: WifiHw_02399FBC
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0239AA9C 08402de9
	ldr      r1, [pc, #0x58]          ; 0239AAA0 58109fe5
	cmp      r0, #0                   ; 0239AAA4 000050e3
	ldr      r2, [r1]                 ; 0239AAA8 002091e5
	add      r1, r2, #0x300           ; 0239AAAC 031c82e2
	add      ip, r2, #0x31c           ; 0239AAB0 c7cf82e2
	strh     r0, [r1, #0x52]          ; 0239AAB4 b205c1e1
	ldrhne   r0, [ip, #0x12]          ; 0239AAB8 b201dc11
	cmpne    r0, #1                   ; 0239AABC 01005013
	; HW: WiFi hardware
	ldrne    r1, [pc, #0x3c]          ; 0239AAC0 3c109f15
	; HW: WiFi hardware
	ldrhne   r0, [r1]                 ; 0239AAC4 b000d111
	orrne    r0, r0, #0x40            ; 0239AAC8 40008013
	; HW: WiFi hardware
	strhne   r0, [r1]                 ; 0239AACC b000c111
	bne      .loc_0239AAF4            ; 0239AAD0 0700001a
	; HW: WiFi hardware
	ldr      r3, [pc, #0x28]          ; 0239AAD4 28309fe5
	ldr      r0, [pc, #0x28]          ; 0239AAD8 28009fe5
	; HW: WiFi hardware
	ldrh     r2, [r3]                 ; 0239AADC b020d3e1
	mov      r1, #0                   ; 0239AAE0 0010a0e3
	and      r0, r2, r0               ; 0239AAE4 000002e0
	; HW: WiFi hardware
	strh     r0, [r3]                 ; 0239AAE8 b000c3e1
	ldrh     r0, [ip, #0x20]          ; 0239AAEC b002dce1
	bl       WifiHw_02399FBC          ; 0239AAF0 31fdffeb
.loc_0239AAF4:
	mov      r0, #0                   ; 0239AAF4 0000a0e3
	pop      {r3, lr}                 ; 0239AAF8 0840bde8
	bx       lr                       ; 0239AAFC 1eff2fe1
	.word    0x0380FFF4          ; 0239AB00
	; HW: WiFi hardware
	.word    0x04808006          ; 0239AB04
	.word    0x0000FFBF          ; 0239AB08


WifiHw_0239AB0C::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x0239AB0C, 0x2C bytes, class: wifi_hw
; called from 5 known site(s)
	.arm
	ldr      r1, [pc, #0x1c]          ; 0239AB0C 1c109fe5
	; HW: WiFi hardware
	ldr      r2, [pc, #0x1c]          ; 0239AB10 1c209fe5
	ldr      r1, [r1]                 ; 0239AB14 001091e5
	lsr      r3, r0, #1               ; 0239AB18 a030a0e1
	add      r1, r1, #0x300           ; 0239AB1C 031c81e2
	strh     r3, [r1, #0x54]          ; 0239AB20 b435c1e1
	; HW: WiFi hardware
	strh     r0, [r2]                 ; 0239AB24 b000c2e1
	mov      r0, #0                   ; 0239AB28 0000a0e3
	bx       lr                       ; 0239AB2C 1eff2fe1
	.word    0x0380FFF4          ; 0239AB30
	; HW: WiFi hardware
	.word    0x0480803C          ; 0239AB34


WifiHw_0239AB38::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x0239AB38, 0x14 bytes, class: wifi_hw
; called from 2 known site(s)
	.arm
	; HW: WiFi hardware
	ldr      r1, [pc, #8]             ; 0239AB38 08109fe5
	; HW: WiFi hardware
	strh     r0, [r1]                 ; 0239AB3C b000c1e1
	mov      r0, #0                   ; 0239AB40 0000a0e3
	bx       lr                       ; 0239AB44 1eff2fe1
	; HW: WiFi hardware
	.word    0x04808040          ; 0239AB48


WifiHw_0239AB4C::
; Accesses hardware: WiFi hardware
; arm at 0x0239AB4C, 0x78 bytes, class: wifi_hw
; calls: WifiHw_0239B450, WifiHw_0239B420
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 0239AB4C 10402de9
	ldr      r0, [pc, #0x54]          ; 0239AB50 54009fe5
	ldr      r0, [r0]                 ; 0239AB54 000090e5
	add      r0, r0, #0x500           ; 0239AB58 050c80e2
	ldrh     r0, [r0, #0xfc]          ; 0239AB5C bc0fd0e1
	cmp      r0, #2                   ; 0239AB60 020050e3
	bne      .loc_0239AB70            ; 0239AB64 0100001a
	ldr      r0, [pc, #0x40]          ; 0239AB68 40009fe5
	bl       WifiHw_0239B450          ; 0239AB6C 370200eb
.loc_0239AB70:
	ldr      r0, [pc, #0x3c]          ; 0239AB70 3c009fe5
	; HW: WiFi hardware
	ldr      r4, [pc, #0x3c]          ; 0239AB74 3c409fe5
	; HW: WiFi hardware
	strh     r0, [r4]                 ; 0239AB78 b000c4e1
	bl       #0x33ab124               ; 0239AB7C 684140eb
	; HW: WiFi hardware
	ldrh     r1, [r4, #4]             ; 0239AB80 b410d4e1
	mov      r0, #0x1e                ; 0239AB84 1e00a0e3
	orr      r1, r1, #0x3f            ; 0239AB88 3f1081e3
	bl       WifiHw_0239B420          ; 0239AB8C 230200eb
	ldr      r1, [pc, #0x24]          ; 0239AB90 24109fe5
	; HW: WiFi hardware
	ldr      r0, [pc, #0x24]          ; 0239AB94 24009fe5
	; HW: WiFi hardware
	strh     r1, [r4, #0x10]          ; 0239AB98 b011c4e1
	mov      r1, #1                   ; 0239AB9C 0110a0e3
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 0239ABA0 b010c0e1
	pop      {r4, lr}                 ; 0239ABA4 1040bde8
	bx       lr                       ; 0239ABA8 1eff2fe1
	.word    0x0380FFF4          ; 0239ABAC
	.word    0x0000C008          ; 0239ABB0
	.word    0x0000601E          ; 0239ABB4
	; HW: WiFi hardware
	.word    0x04808158          ; 0239ABB8
	.word    0x0000800D          ; 0239ABBC
	; HW: WiFi hardware
	.word    0x04808036          ; 0239ABC0


WifiHw_0239ABC4::
; Accesses hardware: WiFi hardware
; arm at 0x0239ABC4, 0xAC bytes, class: wifi_hw
; calls: WifiHw_0239B420, WifiHw_0239B5EC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0239ABC4 f8402de9
	ldr      r5, [pc, #0x8c]          ; 0239ABC8 8c509fe5
	mov      r6, #0x1f40              ; 0239ABCC 7d6da0e3
	; HW: WiFi hardware
	ldr      r2, [pc, #0x88]          ; 0239ABD0 88209fe5
	mov      r7, #0                   ; 0239ABD4 0070a0e3
	mov      r0, r6                   ; 0239ABD8 0600a0e1
	mov      r1, r5                   ; 0239ABDC 0510a0e1
	; HW: WiFi hardware
	strh     r7, [r2]                 ; 0239ABE0 b070c2e1
	bl       #0x33ab044               ; 0239ABE4 164140eb
	; HW: WiFi hardware
	ldr      r4, [pc, #0x74]          ; 0239ABE8 74409fe5
	ldr      r0, [pc, #0x74]          ; 0239ABEC 74009fe5
	; HW: WiFi hardware
	strh     r7, [r4]                 ; 0239ABF0 b070c4e1
	ldr      r0, [r0]                 ; 0239ABF4 000090e5
	add      r0, r0, #0x500           ; 0239ABF8 050c80e2
	ldrh     r0, [r0, #0xfc]          ; 0239ABFC bc0fd0e1
	cmp      r0, #2                   ; 0239AC00 020050e3
	beq      .loc_0239AC14            ; 0239AC04 0200000a
	cmp      r0, #3                   ; 0239AC08 030050e3
	beq      .loc_0239AC50            ; 0239AC0C 0f00000a
	b        .loc_0239AC54            ; 0239AC10 0f0000ea
.loc_0239AC14:
	ldr      r0, [pc, #0x50]          ; 0239AC14 50009fe5
	; HW: WiFi hardware
	strh     r0, [r4, #-0x10]         ; 0239AC18 b00144e1
	bl       #0x33ab124               ; 0239AC1C 404140eb
	; HW: WiFi hardware
	ldrh     r7, [r4, #-0xc]          ; 0239AC20 bc7054e1
	mov      r4, #1                   ; 0239AC24 0140a0e3
	mov      r0, r4                   ; 0239AC28 0400a0e1
	and      r1, r7, #0x7f            ; 0239AC2C 7f1007e2
	bl       WifiHw_0239B420          ; 0239AC30 fa0100eb
	mov      r0, r4                   ; 0239AC34 0400a0e1
	mov      r1, r7                   ; 0239AC38 0710a0e1
	bl       WifiHw_0239B420          ; 0239AC3C f70100eb
	mov      r1, r5                   ; 0239AC40 0510a0e1
	add      r0, r6, #0x7d00          ; 0239AC44 7d0c86e2
	bl       #0x33ab044               ; 0239AC48 fd4040eb
	b        .loc_0239AC50            ; 0239AC4C ffffffea
.loc_0239AC50:
	bl       WifiHw_0239B5EC          ; 0239AC50 650200eb
.loc_0239AC54:
	pop      {r3, r4, r5, r6, r7, lr} ; 0239AC54 f840bde8
	bx       lr                       ; 0239AC58 1eff2fe1
	.word    0x027EB8F0          ; 0239AC5C
	; HW: WiFi hardware
	.word    0x04808036          ; 0239AC60
	; HW: WiFi hardware
	.word    0x04808168          ; 0239AC64
	.word    0x0380FFF4          ; 0239AC68
	.word    0x00006001          ; 0239AC6C


WifiHw_0239AC70::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0239AC70, 0x64 bytes, class: wifi_hw
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0239AC70 70402de9
	ldr      r2, [pc, #0x50]          ; 0239AC74 50209fe5
	ldr      r1, [pc, #0x50]          ; 0239AC78 50109fe5
	ldr      r2, [r2]                 ; 0239AC7C 002092e5
	mov      r6, r0                   ; 0239AC80 0060a0e1
	add      r5, r2, #0x31c           ; 0239AC84 c75f82e2
	cmp      r6, r1                   ; 0239AC88 010056e1
	strheq   r1, [r5, #0x1c]          ; 0239AC8C bc11c501
	add      r4, r2, #0x344           ; 0239AC90 d14f82e2
	strheq   r1, [r4, #0x8c]          ; 0239AC94 bc18c401
	beq      .loc_0239ACC0            ; 0239AC98 0800000a
	ldrh     r0, [r4, #0x6e]          ; 0239AC9C be06d4e1
	mov      r1, #0x64                ; 0239ACA0 6410a0e3
	mul      r0, r6, r0               ; 0239ACA4 960000e0
	bl       #0x33ab638               ; 0239ACA8 624240eb
	cmp      r0, #0x10000             ; 0239ACAC 010850e3
	movhi    r0, #5                   ; 0239ACB0 0500a083
	bhi      .loc_0239ACC4            ; 0239ACB4 0200008a
	strh     r6, [r5, #0x1c]          ; 0239ACB8 bc61c5e1
	strh     r0, [r4, #0x8c]          ; 0239ACBC bc08c4e1
.loc_0239ACC0:
	mov      r0, #0                   ; 0239ACC0 0000a0e3
.loc_0239ACC4:
	pop      {r4, r5, r6, lr}         ; 0239ACC4 7040bde8
	bx       lr                       ; 0239ACC8 1eff2fe1
	.word    0x0380FFF4          ; 0239ACCC
	.word    0x0000FFFF          ; 0239ACD0


WifiHw_0239ACD4::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x0239ACD4, 0x50 bytes, class: wifi_hw
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x3c]          ; 0239ACD4 3c109fe5
	mov      r2, #1                   ; 0239ACD8 0120a0e3
	ldr      r0, [r1]                 ; 0239ACDC 000091e5
	add      r0, r0, #0x300           ; 0239ACE0 030c80e2
	strh     r2, [r0, #0xea]          ; 0239ACE4 ba2ec0e1
	ldr      r0, [r1]                 ; 0239ACE8 000091e5
	add      r0, r0, #0x400           ; 0239ACEC 010b80e2
	ldrh     r0, [r0, #0x68]          ; 0239ACF0 b806d0e1
	cmp      r0, #0                   ; 0239ACF4 000050e3
	; HW: WiFi hardware
	ldreq    r3, [pc, #0x1c]          ; 0239ACF8 1c309f05
	ldreq    r0, [pc, #0x1c]          ; 0239ACFC 1c009f05
	; HW: WiFi hardware
	ldrheq   r2, [r3]                 ; 0239AD00 b020d301
	moveq    r1, #0                   ; 0239AD04 0010a003
	andeq    r0, r2, r0               ; 0239AD08 00000200
	; HW: WiFi hardware
	strheq   r0, [r3]                 ; 0239AD0C b000c301
	; HW: WiFi hardware
	strheq   r1, [r3, #0x10]          ; 0239AD10 b011c301
	bx       lr                       ; 0239AD14 1eff2fe1
	.word    0x0380FFF4          ; 0239AD18
	; HW: WiFi hardware
	.word    0x04808038          ; 0239AD1C
	.word    0x0000FFFD          ; 0239AD20


WifiHw_0239AD24::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x0239AD24, 0x30 bytes, class: wifi_hw
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x20]          ; 0239AD24 20009fe5
	; HW: WiFi hardware
	ldr      r1, [pc, #0x20]          ; 0239AD28 20109fe5
	ldr      r0, [r0]                 ; 0239AD2C 000090e5
	mov      r2, #0                   ; 0239AD30 0020a0e3
	add      r0, r0, #0x300           ; 0239AD34 030c80e2
	strh     r2, [r0, #0xea]          ; 0239AD38 ba2ec0e1
	; HW: WiFi hardware
	ldrh     r0, [r1]                 ; 0239AD3C b000d1e1
	orr      r0, r0, #2               ; 0239AD40 020080e3
	; HW: WiFi hardware
	strh     r0, [r1]                 ; 0239AD44 b000c1e1
	bx       lr                       ; 0239AD48 1eff2fe1
	.word    0x0380FFF4          ; 0239AD4C
	; HW: WiFi hardware
	.word    0x04808038          ; 0239AD50


Sub_0239AD54::
; Leaf function (calls nothing)
; arm at 0x0239AD54, 0x44 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0239AD54 38402de9
	ldr      r2, [pc, #0x34]          ; 0239AD58 34209fe5
	mov      r5, r0                   ; 0239AD5C 0050a0e1
	ldr      r0, [r2]                 ; 0239AD60 000092e5
	cmp      r5, #0x80                ; 0239AD64 800055e3
	add      r4, r0, #0x344           ; 0239AD68 d14f80e2
	movhi    r0, #4                   ; 0239AD6C 0400a083
	bhi      .loc_0239AD8C            ; 0239AD70 0500008a
	mov      r0, r1                   ; 0239AD74 0100a0e1
	ldr      r1, [r4, #0x9c]          ; 0239AD78 9c1094e5
	add      r2, r5, #1               ; 0239AD7C 012085e2
	bl       #0x33ae620               ; 0239AD80 264e40eb
	strh     r5, [r4, #0xa0]          ; 0239AD84 b05ac4e1
	mov      r0, #0                   ; 0239AD88 0000a0e3
.loc_0239AD8C:
	pop      {r3, r4, r5, lr}         ; 0239AD8C 3840bde8
	bx       lr                       ; 0239AD90 1eff2fe1
	.word    0x0380FFF4          ; 0239AD94


Sub_0239AD98::
; Contains a loop
; arm at 0x0239AD98, 0xAC bytes
; calls: WifiRamWrite8, WifiRamRead8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0239AD98 f0412de9
	ldr      r2, [pc, #0x9c]          ; 0239AD9C 9c209fe5
	mov      r4, r0                   ; 0239ADA0 0040a0e1
	ldr      r0, [r2]                 ; 0239ADA4 000092e5
	mov      r8, r1                   ; 0239ADA8 0180a0e1
	cmp      r4, #0x80                ; 0239ADAC 800054e3
	add      r5, r0, #0x344           ; 0239ADB0 d15f80e2
	movhi    r0, #4                   ; 0239ADB4 0400a083
	bhi      .loc_0239AE38            ; 0239ADB8 1e00008a
	cmp      r4, #0                   ; 0239ADBC 000054e3
	beq      .loc_0239AE28            ; 0239ADC0 1800000a
	ldrh     r0, [r5, #0xa2]          ; 0239ADC4 b20ad5e1
	tst      r0, #1                   ; 0239ADC8 010010e3
	beq      .loc_0239AE18            ; 0239ADCC 1100000a
	ldr      r6, [r5, #0x9c]          ; 0239ADD0 9c6095e5
	mov      r1, #0xff                ; 0239ADD4 ff10a0e3
	mov      r0, r6                   ; 0239ADD8 0600a0e1
	bl       WifiRamWrite8            ; 0239ADDC 4f0300eb
	add      r6, r6, #1               ; 0239ADE0 016086e2
	mov      r7, #0                   ; 0239ADE4 0070a0e3
	b        .loc_0239AE0C            ; 0239ADE8 070000ea
.loc_0239ADEC:
	mov      r0, r8                   ; 0239ADEC 0800a0e1
	bl       WifiRamRead8             ; 0239ADF0 550300eb
	mov      r1, r0                   ; 0239ADF4 0010a0e1
	mov      r0, r6                   ; 0239ADF8 0600a0e1
	bl       WifiRamWrite8            ; 0239ADFC 470300eb
	add      r6, r6, #1               ; 0239AE00 016086e2
	add      r8, r8, #1               ; 0239AE04 018088e2
	add      r7, r7, #1               ; 0239AE08 017087e2
.loc_0239AE0C:
	cmp      r7, r4                   ; 0239AE0C 040057e1
	blo      .loc_0239ADEC            ; 0239AE10 f5ffff3a
	b        .loc_0239AE28            ; 0239AE14 030000ea
.loc_0239AE18:
	ldr      r1, [r5, #0x9c]          ; 0239AE18 9c1095e5
	mov      r0, r8                   ; 0239AE1C 0800a0e1
	add      r2, r4, #1               ; 0239AE20 012084e2
	bl       #0x33ae620               ; 0239AE24 fd4d40eb
.loc_0239AE28:
	strh     r4, [r5, #0xa0]          ; 0239AE28 b04ac5e1
	mov      r0, #1                   ; 0239AE2C 0100a0e3
	strh     r0, [r5, #0xa4]          ; 0239AE30 b40ac5e1
	mov      r0, #0                   ; 0239AE34 0000a0e3
.loc_0239AE38:
	pop      {r4, r5, r6, r7, r8, lr} ; 0239AE38 f041bde8
	bx       lr                       ; 0239AE3C 1eff2fe1
	.word    0x0380FFF4          ; 0239AE40


WifiHw_0239AE44::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x0239AE44, 0x3C bytes, class: wifi_hw
; called from 1 known site(s)
	.arm
	ldr      r3, [pc, #0x2c]          ; 0239AE44 2c309fe5
	; HW: WiFi hardware
	ldr      r2, [pc, #0x2c]          ; 0239AE48 2c209fe5
	ldr      r1, [r3]                 ; 0239AE4C 001093e5
	add      r1, r1, #0x300           ; 0239AE50 031c81e2
	strh     r0, [r1, #0xae]          ; 0239AE54 be0ac1e1
	; HW: WiFi hardware
	strh     r0, [r2]                 ; 0239AE58 b000c2e1
	ldr      r1, [r3]                 ; 0239AE5C 001093e5
	add      r1, r1, #0x300           ; 0239AE60 031c81e2
	ldrh     r1, [r1, #0x3a]          ; 0239AE64 ba13d1e1
	lsl      r1, r1, #0x18            ; 0239AE68 011ca0e1
	lsrs     r1, r1, #0x1f            ; 0239AE6C a11fb0e1
	; HW: WiFi hardware
	strhne   r0, [r2, #-2]            ; 0239AE70 b2004211
	bx       lr                       ; 0239AE74 1eff2fe1
	.word    0x0380FFF4          ; 0239AE78
	; HW: WiFi hardware
	.word    0x0480802A          ; 0239AE7C


WifiHw_0239AE80::
; Accesses hardware: WiFi hardware
; arm at 0x0239AE80, 0x54 bytes, class: wifi_hw
; calls: WifiHw_023A1A94, WifiHw_0239CA18
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0239AE80 38402de9
	ldr      r0, [pc, #0x40]          ; 0239AE84 40009fe5
	mov      r4, #0                   ; 0239AE88 0040a0e3
	ldr      r0, [r0]                 ; 0239AE8C 000090e5
	add      r5, r0, #0x344           ; 0239AE90 d15f80e2
	strh     r4, [r5, #0x6a]          ; 0239AE94 ba46c5e1
	bl       #0x33ab0b8               ; 0239AE98 864040eb
	; HW: WiFi hardware
	ldr      r0, [pc, #0x2c]          ; 0239AE9C 2c009fe5
	; HW: WiFi hardware
	strh     r4, [r0]                 ; 0239AEA0 b040c0e1
	ldrh     r0, [r5, #0x88]          ; 0239AEA4 b808d5e1
	cmp      r0, #0                   ; 0239AEA8 000050e3
	beq      .loc_0239AEC4            ; 0239AEAC 0400000a
	bl       WifiHw_023A1A94          ; 0239AEB0 f71a00eb
	ldrh     r0, [r5, #0x88]          ; 0239AEB4 b808d5e1
	mov      r1, #0x20                ; 0239AEB8 2010a0e3
	bl       WifiHw_0239CA18          ; 0239AEBC d50600eb
	strh     r4, [r5, #0x88]          ; 0239AEC0 b848c5e1
.loc_0239AEC4:
	pop      {r3, r4, r5, lr}         ; 0239AEC4 3840bde8
	bx       lr                       ; 0239AEC8 1eff2fe1
	.word    0x0380FFF4          ; 0239AECC
	; HW: WiFi hardware
	.word    0x0480802A          ; 0239AED0


WifiHw_0239AED4::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x0239AED4, 0x24 bytes, class: wifi_hw
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 0239AED4 14009fe5
	; HW: WiFi hardware
	ldr      r1, [pc, #0x14]          ; 0239AED8 14109fe5
	ldr      r0, [r0]                 ; 0239AEDC 000090e5
	add      r0, r0, #0x300           ; 0239AEE0 030c80e2
	ldrh     r0, [r0, #0xae]          ; 0239AEE4 be0ad0e1
	; HW: WiFi hardware
	strh     r0, [r1]                 ; 0239AEE8 b000c1e1
	bx       lr                       ; 0239AEEC 1eff2fe1
	.word    0x0380FFF4          ; 0239AEF0
	; HW: WiFi hardware
	.word    0x04808028          ; 0239AEF4


WifiHw_0239AEF8::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x0239AEF8, 0x24 bytes, class: wifi_hw
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0239AEF8 08402de9
	; HW: WiFi hardware
	ldr      r0, [pc, #0x14]          ; 0239AEFC 14009fe5
	ldrh     r0, [r0]                 ; 0239AF00 b000d0e1
	tst      r0, #0x8000              ; 0239AF04 020910e3
	bne      .loc_0239AF10            ; 0239AF08 0000001a
	bl       #0x33ab0b8               ; 0239AF0C 694040eb
.loc_0239AF10:
	pop      {r3, lr}                 ; 0239AF10 0840bde8
	bx       lr                       ; 0239AF14 1eff2fe1
	; HW: WiFi hardware
	.word    0x04808094          ; 0239AF18


Sub_0239AF1C::
; Leaf function (calls nothing)
; arm at 0x0239AF1C, 0x1C bytes
; called from 23 known site(s)
	.arm
	ldrh     r2, [r1]                 ; 0239AF1C b020d1e1
	strh     r2, [r0]                 ; 0239AF20 b020c0e1
	ldrh     r2, [r1, #2]             ; 0239AF24 b220d1e1
	strh     r2, [r0, #2]             ; 0239AF28 b220c0e1
	ldrh     r1, [r1, #4]             ; 0239AF2C b410d1e1
	strh     r1, [r0, #4]             ; 0239AF30 b410c0e1
	bx       lr                       ; 0239AF34 1eff2fe1


Sub_0239AF38::
; Leaf function (calls nothing)
; arm at 0x0239AF38, 0x34 bytes
; called from 1 known site(s)
	.arm
	ldrh     r3, [r1]                 ; 0239AF38 b030d1e1
	strh     r3, [r0]                 ; 0239AF3C b030c0e1
	ldrh     r3, [r1, #2]             ; 0239AF40 b230d1e1
	strh     r3, [r0, #2]             ; 0239AF44 b230c0e1
	ldrh     r1, [r1, #4]             ; 0239AF48 b410d1e1
	strh     r1, [r0, #4]             ; 0239AF4C b410c0e1
	ldrh     r1, [r2]                 ; 0239AF50 b010d2e1
	strh     r1, [r0, #6]             ; 0239AF54 b610c0e1
	ldrh     r1, [r2, #2]             ; 0239AF58 b210d2e1
	strh     r1, [r0, #8]             ; 0239AF5C b810c0e1
	ldrh     r1, [r2, #4]             ; 0239AF60 b410d2e1
	strh     r1, [r0, #0xa]           ; 0239AF64 ba10c0e1
	bx       lr                       ; 0239AF68 1eff2fe1


Sub_0239AF6C::
; Leaf function (calls nothing)
; arm at 0x0239AF6C, 0x4C bytes
; called from 4 known site(s)
	.arm
	ldrh     ip, [r1]                 ; 0239AF6C b0c0d1e1
	strh     ip, [r0]                 ; 0239AF70 b0c0c0e1
	ldrh     ip, [r1, #2]             ; 0239AF74 b2c0d1e1
	strh     ip, [r0, #2]             ; 0239AF78 b2c0c0e1
	ldrh     r1, [r1, #4]             ; 0239AF7C b410d1e1
	strh     r1, [r0, #4]             ; 0239AF80 b410c0e1
	ldrh     r1, [r2]                 ; 0239AF84 b010d2e1
	strh     r1, [r0, #6]             ; 0239AF88 b610c0e1
	ldrh     r1, [r2, #2]             ; 0239AF8C b210d2e1
	strh     r1, [r0, #8]             ; 0239AF90 b810c0e1
	ldrh     r1, [r2, #4]             ; 0239AF94 b410d2e1
	strh     r1, [r0, #0xa]           ; 0239AF98 ba10c0e1
	ldrh     r1, [r3]                 ; 0239AF9C b010d3e1
	strh     r1, [r0, #0xc]           ; 0239AFA0 bc10c0e1
	ldrh     r1, [r3, #2]             ; 0239AFA4 b210d3e1
	strh     r1, [r0, #0xe]           ; 0239AFA8 be10c0e1
	ldrh     r1, [r3, #4]             ; 0239AFAC b410d3e1
	strh     r1, [r0, #0x10]          ; 0239AFB0 b011c0e1
	bx       lr                       ; 0239AFB4 1eff2fe1


WifiHw_0239AFB8::
; General logic (not yet identified)
; arm at 0x0239AFB8, 0x2C bytes, class: wifi_hw
; calls: WifiHw_0239AFE4
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0239AFB8 08402de9
	bl       WifiHw_0239AFE4          ; 0239AFBC 080000eb
	ldr      r1, [pc, #0x18]          ; 0239AFC0 18109fe5
	mov      r0, #0                   ; 0239AFC4 0000a0e3
	ldr      r1, [r1]                 ; 0239AFC8 001091e5
	mov      r2, #0xb4                ; 0239AFCC b420a0e3
	add      r1, r1, #0x540           ; 0239AFD0 151d81e2
	bl       #0x33ae63c               ; 0239AFD4 984d40eb
	pop      {r3, lr}                 ; 0239AFD8 0840bde8
	bx       lr                       ; 0239AFDC 1eff2fe1
	.word    0x0380FFF4          ; 0239AFE0


WifiHw_0239AFE4::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x0239AFE4, 0x1F8 bytes, class: wifi_hw
; called from 5 known site(s)
	.arm
	ldr      r1, [pc, #0x1e8]         ; 0239AFE4 e8119fe5
	; HW: WiFi hardware
	ldr      r0, [pc, #0x1e8]         ; 0239AFE8 e8019fe5
	ldr      r1, [r1]                 ; 0239AFEC 001091e5
	; HW: WiFi hardware
	ldrh     r2, [r0]                 ; 0239AFF0 b020d0e1
	ldr      r3, [r1, #0x590]         ; 0239AFF4 903591e5
	and      r2, r2, #0xff            ; 0239AFF8 ff2002e2
	add      r2, r3, r2               ; 0239AFFC 022083e0
	str      r2, [r1, #0x590]         ; 0239B000 902581e5
	; HW: WiFi hardware
	ldrh     ip, [r0, #2]             ; 0239B004 b2c0d0e1
	ldr      r3, [r1, #0x58c]         ; 0239B008 8c3591e5
	and      r2, ip, #0xff            ; 0239B00C ff200ce2
	add      r3, r3, ip, asr #8       ; 0239B010 4c3483e0
	str      r3, [r1, #0x58c]         ; 0239B014 8c3581e5
	ldr      r3, [r1, #0x59c]         ; 0239B018 9c3591e5
	add      r2, r3, r2               ; 0239B01C 022083e0
	str      r2, [r1, #0x59c]         ; 0239B020 9c2581e5
	; HW: WiFi hardware
	ldrh     ip, [r0, #4]             ; 0239B024 b4c0d0e1
	ldr      r3, [r1, #0x598]         ; 0239B028 983591e5
	and      r2, ip, #0xff            ; 0239B02C ff200ce2
	add      r3, r3, ip, asr #8       ; 0239B030 4c3483e0
	str      r3, [r1, #0x598]         ; 0239B034 983581e5
	ldr      r3, [r1, #0x594]         ; 0239B038 943591e5
	add      r2, r3, r2               ; 0239B03C 022083e0
	str      r2, [r1, #0x594]         ; 0239B040 942581e5
	; HW: WiFi hardware
	ldrh     ip, [r0, #6]             ; 0239B044 b6c0d0e1
	ldr      r3, [r1, #0x5a0]         ; 0239B048 a03591e5
	and      r2, ip, #0xff            ; 0239B04C ff200ce2
	add      r3, r3, ip, asr #8       ; 0239B050 4c3483e0
	str      r3, [r1, #0x5a0]         ; 0239B054 a03581e5
	ldr      r3, [r1, #0x578]         ; 0239B058 783591e5
	add      r2, r3, r2               ; 0239B05C 022083e0
	str      r2, [r1, #0x578]         ; 0239B060 782581e5
	; HW: WiFi hardware
	ldrh     r2, [r0, #8]             ; 0239B064 b820d0e1
	ldr      r3, [r1, #0x588]         ; 0239B068 883591e5
	and      r2, r2, #0xff            ; 0239B06C ff2002e2
	add      r2, r3, r2               ; 0239B070 022083e0
	str      r2, [r1, #0x588]         ; 0239B074 882581e5
	; HW: WiFi hardware
	ldrh     r2, [r0, #0xa]           ; 0239B078 ba20d0e1
	ldr      r3, [r1, #0x560]         ; 0239B07C 603591e5
	and      r2, r2, #0xff            ; 0239B080 ff2002e2
	add      r2, r3, r2               ; 0239B084 022083e0
	str      r2, [r1, #0x560]         ; 0239B088 602581e5
	; HW: WiFi hardware
	ldrh     ip, [r0, #0xc]           ; 0239B08C bcc0d0e1
	ldr      r3, [r1, #0x570]         ; 0239B090 703591e5
	and      r2, ip, #0xff            ; 0239B094 ff200ce2
	add      r3, r3, ip, asr #8       ; 0239B098 4c3483e0
	str      r3, [r1, #0x570]         ; 0239B09C 703581e5
	ldr      r3, [r1, #0x584]         ; 0239B0A0 843591e5
	add      r2, r3, r2               ; 0239B0A4 022083e0
	str      r2, [r1, #0x584]         ; 0239B0A8 842581e5
	; HW: WiFi hardware
	ldrh     ip, [r0, #0xe]           ; 0239B0AC bec0d0e1
	ldr      r3, [r1, #0x57c]         ; 0239B0B0 7c3591e5
	and      r2, ip, #0xff            ; 0239B0B4 ff200ce2
	add      r2, r3, r2               ; 0239B0B8 022083e0
	str      r2, [r1, #0x57c]         ; 0239B0BC 7c2581e5
	ldr      r2, [r1, #0x580]         ; 0239B0C0 802591e5
	add      r2, r2, ip, asr #8       ; 0239B0C4 4c2482e0
	str      r2, [r1, #0x580]         ; 0239B0C8 802581e5
	; HW: WiFi hardware
	ldrh     r2, [r0, #0x10]          ; 0239B0CC b021d0e1
	ldr      r3, [r1, #0x54c]         ; 0239B0D0 4c3591e5
	and      r2, r2, #0xff            ; 0239B0D4 ff2002e2
	add      r2, r3, r2               ; 0239B0D8 022083e0
	str      r2, [r1, #0x54c]         ; 0239B0DC 4c2581e5
	; HW: WiFi hardware
	ldrh     r3, [r0, #0x20]          ; 0239B0E0 b032d0e1
	ldr      r2, [r1, #0x5b8]         ; 0239B0E4 b82591e5
	add      r2, r2, r3, asr #8       ; 0239B0E8 432482e0
	str      r2, [r1, #0x5b8]         ; 0239B0EC b82581e5
	; HW: WiFi hardware
	ldrh     ip, [r0, #0x22]          ; 0239B0F0 b2c2d0e1
	ldr      r3, [r1, #0x5bc]         ; 0239B0F4 bc3591e5
	and      r2, ip, #0xff            ; 0239B0F8 ff200ce2
	add      r2, r3, r2               ; 0239B0FC 022083e0
	str      r2, [r1, #0x5bc]         ; 0239B100 bc2581e5
	ldr      r2, [r1, #0x5c0]         ; 0239B104 c02591e5
	add      r2, r2, ip, asr #8       ; 0239B108 4c2482e0
	str      r2, [r1, #0x5c0]         ; 0239B10C c02581e5
	; HW: WiFi hardware
	ldrh     ip, [r0, #0x24]          ; 0239B110 b4c2d0e1
	ldr      r3, [r1, #0x5c4]         ; 0239B114 c43591e5
	and      r2, ip, #0xff            ; 0239B118 ff200ce2
	add      r2, r3, r2               ; 0239B11C 022083e0
	str      r2, [r1, #0x5c4]         ; 0239B120 c42581e5
	ldr      r2, [r1, #0x5c8]         ; 0239B124 c82591e5
	add      r2, r2, ip, asr #8       ; 0239B128 4c2482e0
	str      r2, [r1, #0x5c8]         ; 0239B12C c82581e5
	; HW: WiFi hardware
	ldrh     ip, [r0, #0x26]          ; 0239B130 b6c2d0e1
	ldr      r3, [r1, #0x5cc]         ; 0239B134 cc3591e5
	and      r2, ip, #0xff            ; 0239B138 ff200ce2
	add      r2, r3, r2               ; 0239B13C 022083e0
	str      r2, [r1, #0x5cc]         ; 0239B140 cc2581e5
	ldr      r2, [r1, #0x5d0]         ; 0239B144 d02591e5
	add      r2, r2, ip, asr #8       ; 0239B148 4c2482e0
	str      r2, [r1, #0x5d0]         ; 0239B14C d02581e5
	; HW: WiFi hardware
	ldrh     ip, [r0, #0x28]          ; 0239B150 b8c2d0e1
	ldr      r3, [r1, #0x5d4]         ; 0239B154 d43591e5
	and      r2, ip, #0xff            ; 0239B158 ff200ce2
	add      r2, r3, r2               ; 0239B15C 022083e0
	str      r2, [r1, #0x5d4]         ; 0239B160 d42581e5
	ldr      r2, [r1, #0x5d8]         ; 0239B164 d82591e5
	add      r2, r2, ip, asr #8       ; 0239B168 4c2482e0
	str      r2, [r1, #0x5d8]         ; 0239B16C d82581e5
	; HW: WiFi hardware
	ldrh     ip, [r0, #0x2a]          ; 0239B170 bac2d0e1
	ldr      r3, [r1, #0x5dc]         ; 0239B174 dc3591e5
	and      r2, ip, #0xff            ; 0239B178 ff200ce2
	add      r2, r3, r2               ; 0239B17C 022083e0
	str      r2, [r1, #0x5dc]         ; 0239B180 dc2581e5
	ldr      r2, [r1, #0x5e0]         ; 0239B184 e02591e5
	add      r2, r2, ip, asr #8       ; 0239B188 4c2482e0
	str      r2, [r1, #0x5e0]         ; 0239B18C e02581e5
	; HW: WiFi hardware
	ldrh     ip, [r0, #0x2c]          ; 0239B190 bcc2d0e1
	ldr      r3, [r1, #0x5e4]         ; 0239B194 e43591e5
	and      r2, ip, #0xff            ; 0239B198 ff200ce2
	add      r2, r3, r2               ; 0239B19C 022083e0
	str      r2, [r1, #0x5e4]         ; 0239B1A0 e42581e5
	ldr      r2, [r1, #0x5e8]         ; 0239B1A4 e82591e5
	add      r2, r2, ip, asr #8       ; 0239B1A8 4c2482e0
	str      r2, [r1, #0x5e8]         ; 0239B1AC e82581e5
	; HW: WiFi hardware
	ldrh     r3, [r0, #0x2e]          ; 0239B1B0 be32d0e1
	ldr      r2, [r1, #0x5ec]         ; 0239B1B4 ec2591e5
	and      r0, r3, #0xff            ; 0239B1B8 ff0003e2
	add      r0, r2, r0               ; 0239B1BC 000082e0
	str      r0, [r1, #0x5ec]         ; 0239B1C0 ec0581e5
	ldr      r0, [r1, #0x5f0]         ; 0239B1C4 f00591e5
	add      r0, r0, r3, asr #8       ; 0239B1C8 430480e0
	str      r0, [r1, #0x5f0]         ; 0239B1CC f00581e5
	bx       lr                       ; 0239B1D0 1eff2fe1
	.word    0x0380FFF4          ; 0239B1D4
	; HW: WiFi hardware
	.word    0x048081B0          ; 0239B1D8


Sub_0239B1DC::
; Contains a loop
; arm at 0x0239B1DC, 0xD0 bytes
; calls: WifiRamRead8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0239B1DC f0472de9
	ldr      r2, [pc, #0xc0]          ; 0239B1E0 c0209fe5
	mov      sb, r0                   ; 0239B1E4 0090a0e1
	ldr      r0, [r2]                 ; 0239B1E8 000092e5
	mov      r8, r1                   ; 0239B1EC 0180a0e1
	cmp      sb, #0x20                ; 0239B1F0 200059e3
	add      r2, r0, #0x344           ; 0239B1F4 d12f80e2
	movhi    r0, #0                   ; 0239B1F8 0000a083
	bhi      .loc_0239B2A0            ; 0239B1FC 2700008a
	ldrh     r1, [r2, #0x1e]          ; 0239B200 be11d2e1
	cmp      r1, #0                   ; 0239B204 000051e3
	moveq    r0, #1                   ; 0239B208 0100a003
	beq      .loc_0239B2A0            ; 0239B20C 2300000a
	add      r0, r0, #0x400           ; 0239B210 010b80e2
	ldrh     r0, [r0, #4]             ; 0239B214 b400d0e1
	cmp      r0, #0x13                ; 0239B218 130050e3
	bne      .loc_0239B234            ; 0239B21C 0400001a
	cmp      sb, r1                   ; 0239B220 010059e1
	movlo    r0, #0                   ; 0239B224 0000a033
	blo      .loc_0239B2A0            ; 0239B228 1c00003a
	mov      sb, r1                   ; 0239B22C 0190a0e1
	b        .loc_0239B240            ; 0239B230 020000ea
.loc_0239B234:
	cmp      sb, r1                   ; 0239B234 010059e1
	movne    r0, #0                   ; 0239B238 0000a013
	bne      .loc_0239B2A0            ; 0239B23C 1700001a
.loc_0239B240:
	add      r5, r2, #0x20            ; 0239B240 205082e2
	add      r6, r2, #0x40            ; 0239B244 406082e2
	mov      r7, #0                   ; 0239B248 0070a0e3
	b        .loc_0239B294            ; 0239B24C 100000ea
.loc_0239B250:
	mov      r0, r6                   ; 0239B250 0600a0e1
	bl       WifiRamRead8             ; 0239B254 3c0200eb
	mov      r4, r0                   ; 0239B258 0040a0e1
	mov      r0, r8                   ; 0239B25C 0800a0e1
	add      r6, r6, #1               ; 0239B260 016086e2
	bl       WifiRamRead8             ; 0239B264 380200eb
	mov      sl, r0                   ; 0239B268 00a0a0e1
	mov      r0, r5                   ; 0239B26C 0500a0e1
	add      r8, r8, #1               ; 0239B270 018088e2
	bl       WifiRamRead8             ; 0239B274 340200eb
	orr      r1, sl, r4               ; 0239B278 04108ae1
	orr      r0, r0, r4               ; 0239B27C 040080e1
	cmp      r1, r0                   ; 0239B280 000051e1
	add      r5, r5, #1               ; 0239B284 015085e2
	movne    r0, #0                   ; 0239B288 0000a013
	bne      .loc_0239B2A0            ; 0239B28C 0300001a
	add      r7, r7, #1               ; 0239B290 017087e2
.loc_0239B294:
	cmp      r7, sb                   ; 0239B294 090057e1
	blo      .loc_0239B250            ; 0239B298 ecffff3a
	mov      r0, #1                   ; 0239B29C 0100a0e3
.loc_0239B2A0:
	pop      {r4, r5, r6, r7, r8, sb, sl, lr} ; 0239B2A0 f047bde8
	bx       lr                       ; 0239B2A4 1eff2fe1
	.word    0x0380FFF4          ; 0239B2A8


Sub_0239B2AC::
; Leaf function (calls nothing)
; arm at 0x0239B2AC, 0x30 bytes
; called from 13 known site(s)
	.arm
	ldrh     r3, [r0, #4]             ; 0239B2AC b430d0e1
	ldrh     r2, [r1, #4]             ; 0239B2B0 b420d1e1
	cmp      r3, r2                   ; 0239B2B4 020053e1
	ldrheq   r3, [r0, #2]             ; 0239B2B8 b230d001
	ldrheq   r2, [r1, #2]             ; 0239B2BC b220d101
	cmpeq    r3, r2                   ; 0239B2C0 02005301
	ldrheq   r2, [r0]                 ; 0239B2C4 b020d001
	ldrheq   r0, [r1]                 ; 0239B2C8 b000d101
	cmpeq    r2, r0                   ; 0239B2CC 00005201
	moveq    r0, #1                   ; 0239B2D0 0100a003
	movne    r0, #0                   ; 0239B2D4 0000a013
	bx       lr                       ; 0239B2D8 1eff2fe1


Sub_0239B2DC::
; Leaf function (calls nothing)
; arm at 0x0239B2DC, 0x20 bytes
; called from 4 known site(s)
	.arm
	ldr      r1, [pc, #0x14]          ; 0239B2DC 14109fe5
	mov      r2, #1                   ; 0239B2E0 0120a0e3
	ldr      r1, [r1]                 ; 0239B2E4 001091e5
	add      r1, r1, #0x300           ; 0239B2E8 031c81e2
	ldrh     r1, [r1, #0x2c]          ; 0239B2EC bc12d1e1
	and      r0, r1, r2, lsl r0       ; 0239B2F0 120001e0
	bx       lr                       ; 0239B2F4 1eff2fe1
	.word    0x0380FFF4          ; 0239B2F8


Sub_0239B2FC::
; Contains a loop
; arm at 0x0239B2FC, 0xB4 bytes
; calls: WifiRamRead8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0239B2FC f8432de9
	mov      r4, r0                   ; 0239B300 0040a0e1
	mov      sb, r1                   ; 0239B304 0190a0e1
	mov      r7, #0                   ; 0239B308 0070a0e3
	add      r0, r4, #1               ; 0239B30C 010084e2
	strh     r7, [sb]                 ; 0239B310 b070c9e1
	strh     r7, [sb, #2]             ; 0239B314 b270c9e1
	bl       WifiRamRead8             ; 0239B318 0b0200eb
	add      r6, r4, #2               ; 0239B31C 026084e2
	ldr      r5, [pc, #0x84]          ; 0239B320 84509fe5
	mov      r8, r0                   ; 0239B324 0080a0e1
	mov      r4, #1                   ; 0239B328 0140a0e3
	b        .loc_0239B39C            ; 0239B32C 1a0000ea
.loc_0239B330:
	add      r0, r6, r7               ; 0239B330 070086e0
	bl       WifiRamRead8             ; 0239B334 040200eb
	and      r1, r0, #0x7f            ; 0239B338 7f1000e2
	sub      r1, r1, #1               ; 0239B33C 011041e2
	cmp      r1, #0x78                ; 0239B340 780051e3
	bhs      .loc_0239B37C            ; 0239B344 0c00002a
	lsl      r1, r1, #1               ; 0239B348 8110a0e1
	ldrh     r1, [r5, r1]             ; 0239B34C b11095e1
	cmp      r1, #0xff                ; 0239B350 ff0051e3
	beq      .loc_0239B37C            ; 0239B354 0800000a
	ldrh     r2, [sb, #2]             ; 0239B358 b220d9e1
	lsl      r1, r4, r1               ; 0239B35C 1411a0e1
	tst      r0, #0x80                ; 0239B360 800010e3
	lsl      r1, r1, #0x10            ; 0239B364 0118a0e1
	ldrhne   r0, [sb]                 ; 0239B368 b000d911
	orr      r2, r2, r1, lsr #16      ; 0239B36C 212882e1
	strh     r2, [sb, #2]             ; 0239B370 b220c9e1
	orrne    r0, r0, r1, lsr #16      ; 0239B374 21088011
	b        .loc_0239B394            ; 0239B378 050000ea
.loc_0239B37C:
	ldrh     r1, [sb, #2]             ; 0239B37C b210d9e1
	tst      r0, #0x80                ; 0239B380 800010e3
	orr      r0, r1, #0x8000          ; 0239B384 020981e3
	strh     r0, [sb, #2]             ; 0239B388 b200c9e1
	ldrhne   r0, [sb]                 ; 0239B38C b000d911
	orrne    r0, r0, #0x8000          ; 0239B390 02098013
.loc_0239B394:
	strhne   r0, [sb]                 ; 0239B394 b000c911
	add      r7, r7, #1               ; 0239B398 017087e2
.loc_0239B39C:
	cmp      r7, r8                   ; 0239B39C 080057e1
	blo      .loc_0239B330            ; 0239B3A0 e2ffff3a
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 0239B3A4 f843bde8
	bx       lr                       ; 0239B3A8 1eff2fe1
	.word    0x027F5FF4          ; 0239B3AC


Sub_0239B3B0::
; Leaf function (calls nothing)
; arm at 0x0239B3B0, 0x4C bytes
; called from 4 known site(s)
	.arm
	ldr      r0, [pc, #0x40]          ; 0239B3B0 40009fe5
	ldr      r0, [r0]                 ; 0239B3B4 000090e5
	add      r0, r0, #0x300           ; 0239B3B8 030c80e2
	ldrh     r1, [r0, #0x30]          ; 0239B3BC b013d0e1
	cmp      r1, #0                   ; 0239B3C0 000051e3
	beq      .loc_0239B3D4            ; 0239B3C4 0200000a
	cmp      r1, #1                   ; 0239B3C8 010051e3
	beq      .loc_0239B3E8            ; 0239B3CC 0500000a
	b        .loc_0239B3F0            ; 0239B3D0 060000ea
.loc_0239B3D4:
	ldrh     r0, [r0, #0xa4]          ; 0239B3D4 b40ad0e1
	tst      r0, #1                   ; 0239B3D8 010010e3
	beq      .loc_0239B3F0            ; 0239B3DC 0300000a
	mov      r0, #0xa                 ; 0239B3E0 0a00a0e3
	bx       lr                       ; 0239B3E4 1eff2fe1
.loc_0239B3E8:
	mov      r0, #0xa                 ; 0239B3E8 0a00a0e3
	bx       lr                       ; 0239B3EC 1eff2fe1
.loc_0239B3F0:
	mov      r0, #0x14                ; 0239B3F0 1400a0e3
	bx       lr                       ; 0239B3F4 1eff2fe1
	.word    0x0380FFF4          ; 0239B3F8


WifiHw_0239B3FC::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x0239B3FC, 0x24 bytes, class: wifi_hw
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 0239B3FC 10402de9
	; HW: WiFi hardware
	ldr      r4, [pc, #0x14]          ; 0239B400 14409fe5
	orr      r0, r0, #0x6000          ; 0239B404 060a80e3
	; HW: WiFi hardware
	strh     r0, [r4]                 ; 0239B408 b000c4e1
	bl       #0x33ab124               ; 0239B40C 443f40eb
	; HW: WiFi hardware
	ldrh     r0, [r4, #4]             ; 0239B410 b400d4e1
	pop      {r4, lr}                 ; 0239B414 1040bde8
	bx       lr                       ; 0239B418 1eff2fe1
	; HW: WiFi hardware
	.word    0x04808158          ; 0239B41C


WifiHw_0239B420::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x0239B420, 0x30 bytes, class: wifi_hw
; called from 9 known site(s)
	.arm
	push     {r3, lr}                 ; 0239B420 08402de9
	; HW: WiFi hardware
	ldr      r2, [pc, #0x20]          ; 0239B424 20209fe5
	orr      r0, r0, #0x5000          ; 0239B428 050a80e3
	; HW: WiFi hardware
	strh     r1, [r2]                 ; 0239B42C b010c2e1
	; HW: WiFi hardware
	strh     r0, [r2, #-2]            ; 0239B430 b20042e1
	bl       #0x33ab124               ; 0239B434 3a3f40eb
	cmp      r0, #0                   ; 0239B438 000050e3
	mvnne    r0, #0                   ; 0239B43C 0000e013
	moveq    r0, #0                   ; 0239B440 0000a003
	pop      {r3, lr}                 ; 0239B444 0840bde8
	bx       lr                       ; 0239B448 1eff2fe1
	; HW: WiFi hardware
	.word    0x0480815A          ; 0239B44C


WifiHw_0239B450::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x0239B450, 0x20 bytes, class: wifi_hw
; called from 6 known site(s)
	.arm
	; HW: WiFi hardware
	ldr      r2, [pc, #0x10]          ; 0239B450 10209fe5
	ldr      ip, [pc, #0x10]          ; 0239B454 10c09fe5
	; HW: WiFi hardware
	strh     r0, [r2]                 ; 0239B458 b000c2e1
	lsr      r1, r0, #0x10            ; 0239B45C 2018a0e1
	; HW: WiFi hardware
	strh     r1, [r2, #-2]            ; 0239B460 b21042e1
	bx       ip                       ; 0239B464 1cff2fe1
	; HW: WiFi hardware
	.word    0x0480817E          ; 0239B468
	.word    0x037FB288          ; 0239B46C


Sub_0239B470::
; Contains a loop
; arm at 0x0239B470, 0x68 bytes
; calls: Sub_023A5AD0, Sub_0239BBEC
; called from 1 known site(s)
	.arm
	push     {r2, r3, r4, r5, r6, r7, r8, lr} ; 0239B470 fc412de9
	mov      r8, #0                   ; 0239B474 0080a0e3
	str      r8, [sp]                 ; 0239B478 00808de5
	mov      r7, r8                   ; 0239B47C 0870a0e1
	mov      r6, #0x64                ; 0239B480 6460a0e3
	add      r4, sp, #0               ; 0239B484 00408de2
	mov      r5, #1                   ; 0239B488 0150a0e3
.loc_0239B48C:
	mov      r0, r6                   ; 0239B48C 0600a0e1
	mov      r1, r5                   ; 0239B490 0510a0e1
	mov      r2, r4                   ; 0239B494 0420a0e1
	bl       Sub_023A5AD0             ; 0239B498 8c2900eb
	cmp      r7, #1                   ; 0239B49C 010057e3
	ldreq    r0, [sp]                 ; 0239B4A0 00009d05
	mov      r1, r8                   ; 0239B4A4 0810a0e1
	andeq    r0, r0, #0x80            ; 0239B4A8 80000002
	streq    r0, [sp]                 ; 0239B4AC 00008d05
	ldr      r0, [sp]                 ; 0239B4B0 00009de5
	and      r0, r0, #0xff            ; 0239B4B4 ff0000e2
	bl       Sub_0239BBEC             ; 0239B4B8 cb0100eb
	add      r7, r7, #1               ; 0239B4BC 017087e2
	mov      r8, r0                   ; 0239B4C0 0080a0e1
	cmp      r7, #0x69                ; 0239B4C4 690057e3
	add      r6, r6, #1               ; 0239B4C8 016086e2
	blo      .loc_0239B48C            ; 0239B4CC eeffff3a
	pop      {r2, r3, r4, r5, r6, r7, r8, lr} ; 0239B4D0 fc41bde8
	bx       lr                       ; 0239B4D4 1eff2fe1


Sub_0239B4D8::
; General logic (not yet identified)
; arm at 0x0239B4D8, 0x74 bytes
; calls: Sub_023A5AD0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0239B4D8 38402de9
	ldr      r1, [pc, #0x64]          ; 0239B4DC 64109fe5
	mov      r0, #0                   ; 0239B4E0 0000a0e3
	ldr      r1, [r1]                 ; 0239B4E4 001091e5
	mov      r2, #0x10                ; 0239B4E8 1020a0e3
	add      r1, r1, #0x1fc           ; 0239B4EC 7f1f81e2
	add      r5, r1, #0x400           ; 0239B4F0 015b81e2
	mov      r1, r5                   ; 0239B4F4 0510a0e1
	bl       #0x33ae608               ; 0239B4F8 424c40eb
	mov      r4, #1                   ; 0239B4FC 0140a0e3
	mov      r1, r4                   ; 0239B500 0410a0e1
	mov      r2, r5                   ; 0239B504 0520a0e1
	mov      r0, #0x40                ; 0239B508 4000a0e3
	bl       Sub_023A5AD0             ; 0239B50C 6f2900eb
	mov      r1, r4                   ; 0239B510 0410a0e1
	add      r2, r5, #2               ; 0239B514 022085e2
	mov      r0, #0x41                ; 0239B518 4100a0e3
	bl       Sub_023A5AD0             ; 0239B51C 6b2900eb
	mov      r1, r4                   ; 0239B520 0410a0e1
	add      r2, r5, #4               ; 0239B524 042085e2
	mov      r0, #0x42                ; 0239B528 4200a0e3
	bl       Sub_023A5AD0             ; 0239B52C 672900eb
	mov      r1, r4                   ; 0239B530 0410a0e1
	add      r2, r5, #6               ; 0239B534 062085e2
	mov      r0, #0x43                ; 0239B538 4300a0e3
	bl       Sub_023A5AD0             ; 0239B53C 632900eb
	pop      {r3, r4, r5, lr}         ; 0239B540 3840bde8
	bx       lr                       ; 0239B544 1eff2fe1
	.word    0x0380FFF4          ; 0239B548


Memcpy_0239B54C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0239B54C, 0x38 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	ldr      r2, [pc, #0x2c]          ; 0239B54C 2c209fe5
	mov      r3, #0                   ; 0239B550 0030a0e3
.loc_0239B554:
	lsl      r0, r3, #2               ; 0239B554 0301a0e1
	ldrh     r0, [r2, r0]             ; 0239B558 b00092e1
	add      r1, r2, r3, lsl #2       ; 0239B55C 031182e0
	add      r0, r0, #0x4800000       ; 0239B560 120580e2
	add      r3, r3, #1               ; 0239B564 013083e2
	ldrh     r1, [r1, #2]             ; 0239B568 b210d1e1
	add      r0, r0, #0x8000          ; 0239B56C 020980e2
	strh     r1, [r0]                 ; 0239B570 b010c0e1
	cmp      r3, #0x19                ; 0239B574 190053e3
	blo      .loc_0239B554            ; 0239B578 f5ffff3a
	bx       lr                       ; 0239B57C 1eff2fe1
	.word    0x027F5F90          ; 0239B580


WifiHw_0239B584::
; Accesses hardware: WiFi hardware
; Contains a loop
; arm at 0x0239B584, 0x68 bytes, class: wifi_hw
; calls: Sub_023A5AD0, WifiHw_0239B420
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0239B584 f8402de9
	; HW: WiFi hardware
	ldr      r0, [pc, #0x58]          ; 0239B588 58009fe5
	mov      r1, #0x100               ; 0239B58C 011ca0e3
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 0239B590 b010c0e1
	mov      r6, #0                   ; 0239B594 0060a0e3
	str      r6, [sp]                 ; 0239B598 00608de5
	mov      r7, #0x64                ; 0239B59C 6470a0e3
	add      r4, sp, #0               ; 0239B5A0 00408de2
	mov      r5, #1                   ; 0239B5A4 0150a0e3
.loc_0239B5A8:
	mov      r0, r7                   ; 0239B5A8 0700a0e1
	mov      r1, r5                   ; 0239B5AC 0510a0e1
	mov      r2, r4                   ; 0239B5B0 0420a0e1
	bl       Sub_023A5AD0             ; 0239B5B4 452900eb
	ldr      r1, [sp]                 ; 0239B5B8 00109de5
	mov      r0, r6                   ; 0239B5BC 0600a0e1
	bl       WifiHw_0239B420          ; 0239B5C0 96ffffeb
	add      r6, r6, #1               ; 0239B5C4 016086e2
	cmp      r6, #0x69                ; 0239B5C8 690056e3
	add      r7, r7, #1               ; 0239B5CC 017087e2
	blo      .loc_0239B5A8            ; 0239B5D0 f4ffff3a
	mov      r0, #0x5a                ; 0239B5D4 5a00a0e3
	mov      r1, #2                   ; 0239B5D8 0210a0e3
	bl       WifiHw_0239B420          ; 0239B5DC 8fffffeb
	pop      {r3, r4, r5, r6, r7, lr} ; 0239B5E0 f840bde8
	bx       lr                       ; 0239B5E4 1eff2fe1
	; HW: WiFi hardware
	.word    0x04808160          ; 0239B5E8


WifiHw_0239B5EC::
; Accesses hardware: WiFi hardware
; Contains a loop
; arm at 0x0239B5EC, 0x17C bytes, class: wifi_hw
; calls: Sub_023A5AD0, WifiHw_0239B450
; called from 2 known site(s)
	.arm
	push     {r1, r2, r3, r4, r5, r6, r7, r8, sb, lr} ; 0239B5EC fe432de9
	ldr      r0, [pc, #0x164]         ; 0239B5F0 64019fe5
	mov      sb, #0                   ; 0239B5F4 0090a0e3
	ldr      r0, [r0]                 ; 0239B5F8 000090e5
	ldr      r5, [pc, #0x15c]         ; 0239B5FC 5c519fe5
	add      r0, r0, #0x1fc           ; 0239B600 7f0f80e2
	str      sb, [sp]                 ; 0239B604 00908de5
	mov      r6, sb                   ; 0239B608 0960a0e1
	add      r4, r0, #0x400           ; 0239B60C 014b80e2
	add      r7, sp, #0               ; 0239B610 00708de2
	mov      r8, #2                   ; 0239B614 0280a0e3
.loc_0239B618:
	lsl      r0, sb, #1               ; 0239B618 8900a0e1
	mov      r1, r8                   ; 0239B61C 0810a0e1
	mov      r2, r7                   ; 0239B620 0720a0e1
	add      r0, r0, #0x44            ; 0239B624 440080e2
	bl       Sub_023A5AD0             ; 0239B628 282900eb
	lsl      r0, sb, #1               ; 0239B62C 8900a0e1
	ldrh     r0, [r5, r0]             ; 0239B630 b00095e1
	add      sb, sb, #1               ; 0239B634 019089e2
	add      r0, r0, #0x4800000       ; 0239B638 120580e2
	ldr      r1, [sp]                 ; 0239B63C 00109de5
	add      r0, r0, #0x8000          ; 0239B640 020980e2
	strh     r1, [r0]                 ; 0239B644 b010c0e1
	cmp      sb, #0x10                ; 0239B648 100059e3
	blo      .loc_0239B618            ; 0239B64C f1ffff3a
	ldrh     r1, [r4, #2]             ; 0239B650 b210d4e1
	; HW: WiFi hardware
	ldr      r0, [pc, #0x108]         ; 0239B654 08019fe5
	lsr      r2, r1, #7               ; 0239B658 a123a0e1
	lsl      r1, r2, #8               ; 0239B65C 0214a0e1
	str      r1, [sp, #4]             ; 0239B660 04108de5
	ldrh     r1, [r4, #2]             ; 0239B664 b210d4e1
	mov      r7, #0xce                ; 0239B668 ce70a0e3
	and      r1, r1, #0x7f            ; 0239B66C 7f1001e2
	orr      r1, r1, r2, lsl #8       ; 0239B670 021481e1
	str      r1, [sp, #4]             ; 0239B674 04108de5
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 0239B678 b010c0e1
	ldrh     r0, [r4, #2]             ; 0239B67C b200d4e1
	ldrh     r1, [r4]                 ; 0239B680 b010d4e1
	and      r0, r0, #0x7f            ; 0239B684 7f0000e2
	add      r2, r0, #7               ; 0239B688 072080e2
	asr      r0, r2, #2               ; 0239B68C 4201a0e1
	add      r0, r2, r0, lsr #29      ; 0239B690 a00e82e0
	ldrh     r8, [r4, #4]             ; 0239B694 b480d4e1
	cmp      r1, #3                   ; 0239B698 030051e3
	asr      sb, r0, #3               ; 0239B69C c091a0e1
	bne      .loc_0239B704            ; 0239B6A0 1700001a
	add      r0, r8, #0xce            ; 0239B6A4 ce0088e2
	add      r2, r4, #8               ; 0239B6A8 082084e2
	mov      r1, #1                   ; 0239B6AC 0110a0e3
	bl       Sub_023A5AD0             ; 0239B6B0 062900eb
	mov      sb, #0                   ; 0239B6B4 0090a0e3
	add      r4, sp, #4               ; 0239B6B8 04408de2
	mov      r5, #1                   ; 0239B6BC 0150a0e3
	b        .loc_0239B6F8            ; 0239B6C0 0c0000ea
.loc_0239B6C4:
	str      r6, [sp, #4]             ; 0239B6C4 04608de5
	mov      r0, r7                   ; 0239B6C8 0700a0e1
	mov      r1, r5                   ; 0239B6CC 0510a0e1
	mov      r2, r4                   ; 0239B6D0 0420a0e1
	bl       Sub_023A5AD0             ; 0239B6D4 fd2800eb
	lsl      r0, sb, #8               ; 0239B6D8 0904a0e1
	ldr      r1, [sp, #4]             ; 0239B6DC 04109de5
	add      r0, r0, #0x50000         ; 0239B6E0 050880e2
	orr      r0, r1, r0               ; 0239B6E4 000081e1
	str      r0, [sp, #4]             ; 0239B6E8 04008de5
	bl       WifiHw_0239B450          ; 0239B6EC 57ffffeb
	add      sb, sb, #1               ; 0239B6F0 019089e2
	add      r7, r7, #1               ; 0239B6F4 017087e2
.loc_0239B6F8:
	cmp      sb, r8                   ; 0239B6F8 080059e1
	blo      .loc_0239B6C4            ; 0239B6FC f0ffff3a
	b        .loc_0239B754            ; 0239B700 130000ea
.loc_0239B704:
	str      r6, [sp, #4]             ; 0239B704 04608de5
	add      r5, sp, #4               ; 0239B708 04508de2
	b        .loc_0239B74C            ; 0239B70C 0e0000ea
.loc_0239B710:
	mov      r0, r7                   ; 0239B710 0700a0e1
	mov      r1, sb                   ; 0239B714 0910a0e1
	mov      r2, r5                   ; 0239B718 0520a0e1
	bl       Sub_023A5AD0             ; 0239B71C eb2800eb
	ldr      r0, [sp, #4]             ; 0239B720 04009de5
	bl       WifiHw_0239B450          ; 0239B724 49ffffeb
	ldrh     r0, [r4]                 ; 0239B728 b000d4e1
	sub      r8, r8, #1               ; 0239B72C 018048e2
	cmp      r0, #2                   ; 0239B730 020050e3
	ldreq    r1, [sp, #4]             ; 0239B734 04109d05
	add      r7, r7, sb               ; 0239B738 097087e0
	lsreq    r0, r1, #0x12            ; 0239B73C 2109a001
	cmpeq    r0, #9                   ; 0239B740 09005003
	biceq    r0, r1, #0x7c00          ; 0239B744 1f0bc103
	streq    r0, [r4, #0xc]           ; 0239B748 0c008405
.loc_0239B74C:
	cmp      r8, #0                   ; 0239B74C 000058e3
	bne      .loc_0239B710            ; 0239B750 eeffff1a
.loc_0239B754:
	pop      {r1, r2, r3, r4, r5, r6, r7, r8, sb, lr} ; 0239B754 fe43bde8
	bx       lr                       ; 0239B758 1eff2fe1
	.word    0x0380FFF4          ; 0239B75C
	.word    0x027F5EE0          ; 0239B760
	; HW: WiFi hardware
	.word    0x04808184          ; 0239B764


Sub_0239B768::
; Leaf function (calls nothing)
; arm at 0x0239B768, 0x58 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0239B768 10402de9
	ldr      r0, [pc, #0x48]          ; 0239B76C 48009fe5
	ldr      r4, [r0]                 ; 0239B770 004090e5
	bl       #0x33adaa4               ; 0239B774 ca4840eb
	cmp      r0, #0                   ; 0239B778 000050e3
	addeq    r0, r4, #0x300           ; 0239B77C 030c8402
	ldrheq   r1, [r0, #0x3e]          ; 0239B780 be13d001
	orreq    r1, r1, #0x40            ; 0239B784 40108103
	strheq   r1, [r0, #0x3e]          ; 0239B788 be13c001
	beq      .loc_0239B7B4            ; 0239B78C 0800000a
	add      r0, r4, #0x20c           ; 0239B790 830f84e2
	add      r0, r0, #0x400           ; 0239B794 010b80e2
	bl       #0x33adab4               ; 0239B798 c54840eb
	add      r0, r4, #0x238           ; 0239B79C 8e0f84e2
	add      r0, r0, #0x400           ; 0239B7A0 010b80e2
	bl       #0x33adab4               ; 0239B7A4 c24840eb
	add      r0, r4, #0x264           ; 0239B7A8 990f84e2
	add      r0, r0, #0x400           ; 0239B7AC 010b80e2
	bl       #0x33adab4               ; 0239B7B0 bf4840eb
.loc_0239B7B4:
	pop      {r4, lr}                 ; 0239B7B4 1040bde8
	bx       lr                       ; 0239B7B8 1eff2fe1
	.word    0x0380FFF4          ; 0239B7BC


Thunk_0239B7C0::
; Thunk/veneer: forwards control to another routine
; arm at 0x0239B7C0, 0xC bytes
; called from 0 known site(s)
	.arm
	mov      r1, #0                   ; 0239B7C0 0010a0e3
	str      r1, [r0]                 ; 0239B7C4 001080e5
	bx       lr                       ; 0239B7C8 1eff2fe1


Thunk_0239B7CC::
; Thunk/veneer: forwards control to another routine
; arm at 0x0239B7CC, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 0239B7CC 04109fe5
	ldr      ip, [pc, #4]             ; 0239B7D0 04c09fe5
	bx       ip                       ; 0239B7D4 1cff2fe1
	.word    0x027EB8F0          ; 0239B7D8
	.word    0x037FB174          ; 0239B7DC


Sub_0239B7E0::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0239B7E0, 0x7C bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0239B7E0 f8412de9
	sub      sp, sp, #0xc             ; 0239B7E4 0cd04de2
	ldr      r5, [pc, #0x64]          ; 0239B7E8 64509fe5
	mov      r4, r0                   ; 0239B7EC 0040a0e1
	ldr      r0, [r5]                 ; 0239B7F0 000095e5
	mov      r6, r1                   ; 0239B7F4 0160a0e1
	add      r0, r0, #0x20c           ; 0239B7F8 830f80e2
	add      r0, r0, #0x400           ; 0239B7FC 010b80e2
	bl       #0x33adcc8               ; 0239B800 304940eb
	ldr      r0, [pc, #0x4c]          ; 0239B804 4c009fe5
	mov      r8, #0                   ; 0239B808 0080a0e3
	umull    r1, r0, r4, r0           ; 0239B80C 941080e0
	lsr      r4, r1, #6               ; 0239B810 2143a0e1
	mov      r7, r8                   ; 0239B814 0870a0e1
	orr      r4, r4, r0, lsl #26      ; 0239B818 004d84e1
	bl       #0x33ad924               ; 0239B81C 404840eb
	stmib    sp, {r6, r7}             ; 0239B820 c0008de9
	str      r8, [sp]                 ; 0239B824 00808de5
	ldr      r2, [r5]                 ; 0239B828 002095e5
	adds     r5, r4, r0               ; 0239B82C 005094e0
	add      r0, r2, #0x20c           ; 0239B830 830f82e2
	adc      r2, r1, #0               ; 0239B834 0020a1e2
	mov      r3, r4                   ; 0239B838 0430a0e1
	add      r0, r0, #0x400           ; 0239B83C 010b80e2
	mov      r1, r5                   ; 0239B840 0510a0e1
	bl       #0x33adc54               ; 0239B844 024940eb
	add      sp, sp, #0xc             ; 0239B848 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, lr} ; 0239B84C f841bde8
	bx       lr                       ; 0239B850 1eff2fe1
	.word    0x0380FFF4          ; 0239B854
	.word    0x000082EA          ; 0239B858


Sub_0239B85C::
; Leaf function (calls nothing)
; arm at 0x0239B85C, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0239B85C 10009fe5
	ldr      ip, [pc, #0x10]          ; 0239B860 10c09fe5
	ldr      r0, [r0]                 ; 0239B864 000090e5
	add      r0, r0, #0x20c           ; 0239B868 830f80e2
	add      r0, r0, #0x400           ; 0239B86C 010b80e2
	bx       ip                       ; 0239B870 1cff2fe1
	.word    0x0380FFF4          ; 0239B874
	.word    0x037FDDF8          ; 0239B878


Sub_0239B87C::
; Leaf function (calls nothing)
; arm at 0x0239B87C, 0x88 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0239B87C 70402de9
	ldr      r0, [pc, #0x78]          ; 0239B880 78009fe5
	mov      r5, #1                   ; 0239B884 0150a0e3
	ldr      r6, [r0]                 ; 0239B888 006090e5
	mov      r0, r5                   ; 0239B88C 0500a0e1
	ldr      r2, [r6, #0x3ec]         ; 0239B890 ec2396e5
	mov      r1, #0xa                 ; 0239B894 0a10a0e3
	add      r2, r2, #1               ; 0239B898 012082e2
	str      r2, [r6, #0x3ec]         ; 0239B89C ec2386e5
	bl       #0x33a83f4               ; 0239B8A0 d33240eb
	mov      r4, #2                   ; 0239B8A4 0240a0e3
	mov      r0, r4                   ; 0239B8A8 0400a0e1
	mov      r1, #0x12                ; 0239B8AC 1210a0e3
	bl       #0x33a83f4               ; 0239B8B0 cf3240eb
	mov      r0, r5                   ; 0239B8B4 0500a0e1
	mov      r1, #0x11                ; 0239B8B8 1110a0e3
	bl       #0x33a83f4               ; 0239B8BC cc3240eb
	add      r0, r6, #0x100           ; 0239B8C0 010c86e2
	ldrh     r0, [r0, #0xfc]          ; 0239B8C4 bc0fd0e1
	cmp      r0, #0                   ; 0239B8C8 000050e3
	beq      .loc_0239B8DC            ; 0239B8CC 0200000a
	mov      r0, r4                   ; 0239B8D0 0400a0e1
	mov      r1, #0x13                ; 0239B8D4 1310a0e3
	bl       #0x33a83f4               ; 0239B8D8 c53240eb
.loc_0239B8DC:
	add      r0, r6, #0x300           ; 0239B8DC 030c86e2
	ldrh     r0, [r0, #0xf4]          ; 0239B8E0 b40fd0e1
	cmp      r0, #0                   ; 0239B8E4 000050e3
	beq      .loc_0239B8F8            ; 0239B8E8 0200000a
	mov      r0, #2                   ; 0239B8EC 0200a0e3
	mov      r1, #0x15                ; 0239B8F0 1510a0e3
	bl       #0x33a83f4               ; 0239B8F4 be3240eb
.loc_0239B8F8:
	pop      {r4, r5, r6, lr}         ; 0239B8F8 7040bde8
	bx       lr                       ; 0239B8FC 1eff2fe1
	.word    0x0380FFF4          ; 0239B900


Sub_0239B904::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0239B904, 0x60 bytes
; called from 4 known site(s)
	.arm
	push     {r2, r3, r4, r5, r6, lr} ; 0239B904 7c402de9
	ldr      r4, [pc, #0x4c]          ; 0239B908 4c409fe5
	mov      r6, r0                   ; 0239B90C 0060a0e1
	ldr      r0, [r4]                 ; 0239B910 000094e5
	mov      r5, r1                   ; 0239B914 0150a0e1
	add      r0, r0, #0x238           ; 0239B918 8e0f80e2
	add      r0, r0, #0x400           ; 0239B91C 010b80e2
	bl       #0x33adcc8               ; 0239B920 e84840eb
	ldr      r0, [pc, #0x34]          ; 0239B924 34009fe5
	mov      r1, #0                   ; 0239B928 0010a0e3
	umull    r0, ip, r6, r0           ; 0239B92C 96008ce0
	str      r1, [sp]                 ; 0239B930 00108de5
	ldr      r2, [r4]                 ; 0239B934 002094e5
	lsr      r1, r0, #6               ; 0239B938 2013a0e1
	add      r0, r2, #0x238           ; 0239B93C 8e0f82e2
	mov      r3, r5                   ; 0239B940 0530a0e1
	add      r0, r0, #0x400           ; 0239B944 010b80e2
	lsr      r2, ip, #6               ; 0239B948 2c23a0e1
	orr      r1, r1, ip, lsl #26      ; 0239B94C 0c1d81e1
	bl       #0x33adbe4               ; 0239B950 a34840eb
	pop      {r2, r3, r4, r5, r6, lr} ; 0239B954 7c40bde8
	bx       lr                       ; 0239B958 1eff2fe1
	.word    0x0380FFF4          ; 0239B95C
	.word    0x000082EA          ; 0239B960


Sub_0239B964::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0239B964, 0x78 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0239B964 f8402de9
	ldr      r4, [pc, #0x64]          ; 0239B968 64409fe5
	mov      r6, r0                   ; 0239B96C 0060a0e1
	ldr      r0, [r4]                 ; 0239B970 000094e5
	mov      r5, r1                   ; 0239B974 0150a0e1
	add      r0, r0, #0x238           ; 0239B978 8e0f80e2
	add      r0, r0, #0x400           ; 0239B97C 010b80e2
	bl       #0x33adcc8               ; 0239B980 d04840eb
	ldr      r0, [pc, #0x4c]          ; 0239B984 4c009fe5
	mov      r7, #0                   ; 0239B988 0070a0e3
	umull    r0, r2, r6, r0           ; 0239B98C 960082e0
	lsr      r0, r0, #6               ; 0239B990 2003a0e1
	mov      r3, r7                   ; 0239B994 0730a0e1
	lsr      r1, r2, #6               ; 0239B998 2213a0e1
	orr      r0, r0, r2, lsl #26      ; 0239B99C 020d80e1
	mov      r2, #0x3e8               ; 0239B9A0 fa2fa0e3
	bl       #0x33ab3e4               ; 0239B9A4 8e3e40eb
	str      r7, [sp]                 ; 0239B9A8 00708de5
	ldr      r2, [r4]                 ; 0239B9AC 002094e5
	mov      r4, r0                   ; 0239B9B0 0040a0e1
	add      r0, r2, #0x238           ; 0239B9B4 8e0f82e2
	add      r0, r0, #0x400           ; 0239B9B8 010b80e2
	mov      r3, r5                   ; 0239B9BC 0530a0e1
	mov      r2, r1                   ; 0239B9C0 0120a0e1
	mov      r1, r4                   ; 0239B9C4 0410a0e1
	bl       #0x33adbe4               ; 0239B9C8 854840eb
	pop      {r3, r4, r5, r6, r7, lr} ; 0239B9CC f840bde8
	bx       lr                       ; 0239B9D0 1eff2fe1
	.word    0x0380FFF4          ; 0239B9D4
	.word    0x000082EA          ; 0239B9D8


Sub_0239B9DC::
; Leaf function (calls nothing)
; arm at 0x0239B9DC, 0x20 bytes
; called from 5 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0239B9DC 10009fe5
	ldr      ip, [pc, #0x10]          ; 0239B9E0 10c09fe5
	ldr      r0, [r0]                 ; 0239B9E4 000090e5
	add      r0, r0, #0x238           ; 0239B9E8 8e0f80e2
	add      r0, r0, #0x400           ; 0239B9EC 010b80e2
	bx       ip                       ; 0239B9F0 1cff2fe1
	.word    0x0380FFF4          ; 0239B9F4
	.word    0x037FDDF8          ; 0239B9F8


WifiHw_0239B9FC::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x0239B9FC, 0x7C bytes, class: wifi_hw
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0239B9FC f8402de9
	; HW: WiFi hardware
	ldr      r3, [pc, #0x68]          ; 0239BA00 68309fe5
	add      r2, r2, #1               ; 0239BA04 012082e2
	mov      r5, r1                   ; 0239BA08 0150a0e1
	bic      r2, r2, #1               ; 0239BA0C 0120c2e3
	add      r1, r5, r2               ; 0239BA10 021085e0
	cmp      r1, r3                   ; 0239BA14 030051e1
	mov      r6, r0                   ; 0239BA18 0060a0e1
	subhi    r4, r3, r5               ; 0239BA1C 05404380
	subhi    r7, r2, r4               ; 0239BA20 04704280
	movls    r4, r2                   ; 0239BA24 0240a091
	movls    r7, #0                   ; 0239BA28 0070a093
	mov      r0, r5                   ; 0239BA2C 0500a0e1
	mov      r1, r6                   ; 0239BA30 0610a0e1
	mov      r2, r4                   ; 0239BA34 0420a0e1
	bl       #0x33ae620               ; 0239BA38 f84a40eb
	cmp      r7, #0                   ; 0239BA3C 000057e3
	beq      .loc_0239BA68            ; 0239BA40 0800000a
	ldr      r0, [pc, #0x28]          ; 0239BA44 28009fe5
	add      r3, r5, r4               ; 0239BA48 043085e0
	ldr      r0, [r0]                 ; 0239BA4C 000090e5
	mov      r2, r7                   ; 0239BA50 0720a0e1
	add      r0, r0, #0x300           ; 0239BA54 030c80e2
	ldrh     r0, [r0, #0xde]          ; 0239BA58 be0dd0e1
	add      r1, r6, r4               ; 0239BA5C 041086e0
	sub      r0, r3, r0               ; 0239BA60 000043e0
	bl       #0x33ae620               ; 0239BA64 ed4a40eb
.loc_0239BA68:
	pop      {r3, r4, r5, r6, r7, lr} ; 0239BA68 f840bde8
	bx       lr                       ; 0239BA6C 1eff2fe1
	; HW: WiFi hardware
	.word    0x04805F60          ; 0239BA70
	.word    0x0380FFF4          ; 0239BA74


Sub_0239BA78::
; Leaf function (calls nothing)
; arm at 0x0239BA78, 0x20 bytes
; called from 4 known site(s)
	.arm
	ldr      ip, [pc, #0x14]          ; 0239BA78 14c09fe5
	mov      r3, r0                   ; 0239BA7C 0030a0e1
	add      r2, r2, #1               ; 0239BA80 012082e2
	mov      r0, r1                   ; 0239BA84 0100a0e1
	mov      r1, r3                   ; 0239BA88 0310a0e1
	bic      r2, r2, #1               ; 0239BA8C 0120c2e3
	bx       ip                       ; 0239BA90 1cff2fe1
	.word    0x037FE750          ; 0239BA94


Sub_0239BA98::
; Leaf function (calls nothing)
; arm at 0x0239BA98, 0x44 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0239BA98 70402de9
	mov      r6, r0                   ; 0239BA9C 0060a0e1
	mov      r5, r2                   ; 0239BAA0 0250a0e1
	mov      r0, r1                   ; 0239BAA4 0100a0e1
	mov      r4, r3                   ; 0239BAA8 0340a0e1
	mov      r1, r6                   ; 0239BAAC 0610a0e1
	mov      r2, #0x24                ; 0239BAB0 2420a0e3
	bl       #0x33ae620               ; 0239BAB4 d94a40eb
	cmp      r4, #0                   ; 0239BAB8 000054e3
	beq      .loc_0239BAD4            ; 0239BABC 0400000a
	add      r2, r4, #1               ; 0239BAC0 012084e2
	mov      r0, r5                   ; 0239BAC4 0500a0e1
	add      r1, r6, #0x24            ; 0239BAC8 241086e2
	bic      r2, r2, #1               ; 0239BACC 0120c2e3
	bl       #0x33ae620               ; 0239BAD0 d24a40eb
.loc_0239BAD4:
	pop      {r4, r5, r6, lr}         ; 0239BAD4 7040bde8
	bx       lr                       ; 0239BAD8 1eff2fe1


Sub_0239BADC::
; Leaf function (calls nothing)
; arm at 0x0239BADC, 0x44 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0239BADC 70402de9
	mov      r6, r0                   ; 0239BAE0 0060a0e1
	mov      r5, r2                   ; 0239BAE4 0250a0e1
	mov      r0, r1                   ; 0239BAE8 0100a0e1
	mov      r4, r3                   ; 0239BAEC 0340a0e1
	mov      r1, r6                   ; 0239BAF0 0610a0e1
	mov      r2, #0x24                ; 0239BAF4 2420a0e3
	bl       #0x33ae620               ; 0239BAF8 c84a40eb
	cmp      r4, #0                   ; 0239BAFC 000054e3
	beq      .loc_0239BB18            ; 0239BB00 0400000a
	add      r2, r4, #1               ; 0239BB04 012084e2
	mov      r0, r5                   ; 0239BB08 0500a0e1
	add      r1, r6, #0x28            ; 0239BB0C 281086e2
	bic      r2, r2, #1               ; 0239BB10 0120c2e3
	bl       #0x33ae620               ; 0239BB14 c14a40eb
.loc_0239BB18:
	pop      {r4, r5, r6, lr}         ; 0239BB18 7040bde8
	bx       lr                       ; 0239BB1C 1eff2fe1


WifiRamWrite8::
; Leaf function (calls nothing)
; arm at 0x0239BB20, 0x2C bytes
; called from 21 known site(s)
	.arm
	tst      r0, #1                   ; 0239BB20 010010e3
	ldrhne   r2, [r0, #-1]            ; 0239BB24 b1205011
	andne    r2, r2, #0xff            ; 0239BB28 ff200212
	orrne    r1, r2, r1, lsl #8       ; 0239BB2C 01148211
	strhne   r1, [r0, #-1]            ; 0239BB30 b1104011
	ldrheq   r2, [r0]                 ; 0239BB34 b020d001
	andeq    r1, r1, #0xff            ; 0239BB38 ff100102
	andeq    r2, r2, #0xff00          ; 0239BB3C ff2c0202
	orreq    r1, r2, r1               ; 0239BB40 01108201
	strheq   r1, [r0]                 ; 0239BB44 b010c001
	bx       lr                       ; 0239BB48 1eff2fe1


WifiRamRead8::
; Leaf function (calls nothing)
; arm at 0x0239BB4C, 0x1C bytes
; called from 24 known site(s)
	.arm
	tst      r0, #1                   ; 0239BB4C 010010e3
	ldrhne   r0, [r0, #-1]            ; 0239BB50 b1005011
	asrne    r0, r0, #8               ; 0239BB54 4004a011
	ldrheq   r0, [r0]                 ; 0239BB58 b000d001
	and      r0, r0, #0xff            ; 0239BB5C ff0000e2
	mov      r0, r0                   ; 0239BB60 0000a0e1
	bx       lr                       ; 0239BB64 1eff2fe1


Sub_0239BB68::
; Leaf function (calls nothing)
; arm at 0x0239BB68, 0x38 bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [pc, #0x28]          ; 0239BB68 28309fe5
	ldr      r2, [pc, #0x28]          ; 0239BB6C 28209fe5
	ldr      ip, [r3]                 ; 0239BB70 00c093e5
	and      r2, r0, r2               ; 0239BB74 022000e0
	add      r0, ip, #0x1f4           ; 0239BB78 7d0f8ce2
	add      r3, r2, #5               ; 0239BB7C 053082e2
	add      r2, ip, #0x500           ; 0239BB80 052c8ce2
	strh     r3, [r2, #0xf4]          ; 0239BB84 b43fc2e1
	add      r2, r0, #0x400           ; 0239BB88 012b80e2
	orr      r0, r1, #1               ; 0239BB8C 010081e3
	strh     r0, [r2, #2]             ; 0239BB90 b200c2e1
	bx       lr                       ; 0239BB94 1eff2fe1
	.word    0x0380FFF4          ; 0239BB98
	.word    0x0000FFF8          ; 0239BB9C


Sub_0239BBA0::
; Leaf function (calls nothing)
; arm at 0x0239BBA0, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 0239BBA0 0c109fe5
	ldr      r1, [r1]                 ; 0239BBA4 001091e5
	add      r1, r1, #0x500           ; 0239BBA8 051c81e2
	strh     r0, [r1, #0xf8]          ; 0239BBAC b80fc1e1
	bx       lr                       ; 0239BBB0 1eff2fe1
	.word    0x0380FFF4          ; 0239BBB4


Sub_0239BBB8::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0239BBB8, 0x34 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x28]          ; 0239BBB8 28009fe5
	ldr      r1, [r0]                 ; 0239BBBC 001090e5
	add      r0, r1, #0x1f4           ; 0239BBC0 7d0f81e2
	add      r3, r0, #0x400           ; 0239BBC4 013b80e2
	add      r0, r1, #0x500           ; 0239BBC8 050c81e2
	ldrh     r2, [r3, #2]             ; 0239BBCC b220d3e1
	ldrh     r1, [r3, #4]             ; 0239BBD0 b410d3e1
	ldrh     r0, [r0, #0xf4]          ; 0239BBD4 b40fd0e1
	mla      r0, r1, r0, r2           ; 0239BBD8 912020e0
	strh     r0, [r3, #4]             ; 0239BBDC b400c3e1
	ldrh     r0, [r3, #4]             ; 0239BBE0 b400d3e1
	bx       lr                       ; 0239BBE4 1eff2fe1
	.word    0x0380FFF4          ; 0239BBE8


Sub_0239BBEC::
; Leaf function (calls nothing)
; arm at 0x0239BBEC, 0x80 bytes
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0239BBEC 10402de9
	ldr      r2, [pc, #0x6c]          ; 0239BBF0 6c209fe5
	lsl      r4, r1, #0x1c            ; 0239BBF4 014ea0e1
	ldr      r3, [pc, #0x68]          ; 0239BBF8 68309fe5
	lsr      r4, r4, #0x1b            ; 0239BBFC a44da0e1
	lsl      ip, r0, #0x1c            ; 0239BC00 00cea0e1
	lsr      lr, ip, #0x1b            ; 0239BC04 aceda0e1
	and      r1, r3, r1, asr #4       ; 0239BC08 411203e0
	ldrh     r4, [r2, r4]             ; 0239BC0C b44092e1
	lsl      r1, r1, #0x10            ; 0239BC10 0118a0e1
	asr      r0, r0, #4               ; 0239BC14 4002a0e1
	lsl      r0, r0, #0x1c            ; 0239BC18 000ea0e1
	lsr      ip, r0, #0x1b            ; 0239BC1C a0cda0e1
	ldrh     r0, [r2, lr]             ; 0239BC20 be0092e1
	eor      r1, r4, r1, lsr #16      ; 0239BC24 211824e0
	eor      r0, r1, r0               ; 0239BC28 000021e0
	lsl      r0, r0, #0x10            ; 0239BC2C 0008a0e1
	lsr      r1, r0, #0x10            ; 0239BC30 2018a0e1
	lsl      r0, r1, #0x1c            ; 0239BC34 010ea0e1
	lsr      r0, r0, #0x1b            ; 0239BC38 a00da0e1
	and      r1, r3, r1, asr #4       ; 0239BC3C 411203e0
	ldrh     r3, [r2, r0]             ; 0239BC40 b03092e1
	lsl      r0, r1, #0x10            ; 0239BC44 0108a0e1
	ldrh     r1, [r2, ip]             ; 0239BC48 bc1092e1
	eor      r0, r3, r0, lsr #16      ; 0239BC4C 200823e0
	eor      r0, r0, r1               ; 0239BC50 010020e0
	lsl      r0, r0, #0x10            ; 0239BC54 0008a0e1
	lsr      r0, r0, #0x10            ; 0239BC58 2008a0e1
	pop      {r4, lr}                 ; 0239BC5C 1040bde8
	bx       lr                       ; 0239BC60 1eff2fe1
	.word    0x027F5EC0          ; 0239BC64
	.word    0x00000FFF          ; 0239BC68


Sub_0239BC6C::
; Leaf function (calls nothing)
; arm at 0x0239BC6C, 0x80 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0239BC6C 10402de9
	ldr      r4, [r0, #8]             ; 0239BC70 084090e5
	ldr      r1, [pc, #0x64]          ; 0239BC74 64109fe5
	ldrh     r2, [r4, #-4]            ; 0239BC78 b42054e1
	sub      lr, r4, #4               ; 0239BC7C 04e044e2
	cmp      r2, r1                   ; 0239BC80 010052e1
	ldrheq   r2, [lr, #2]             ; 0239BC84 b220de01
	ldreq    r1, [pc, #0x54]          ; 0239BC88 54109f05
	cmpeq    r2, r1                   ; 0239BC8C 01005201
	moveq    r0, #0                   ; 0239BC90 0000a003
	beq      .loc_0239BCD8            ; 0239BC94 0f00000a
	ldr      r3, [pc, #0x40]          ; 0239BC98 40309fe5
	mov      ip, #1                   ; 0239BC9C 01c0a0e3
	strh     ip, [r4, #0xa]           ; 0239BCA0 bac0c4e1
	ldr      r2, [pc, #0x38]          ; 0239BCA4 38209fe5
	strh     r3, [lr]                 ; 0239BCA8 b030cee1
	strh     r2, [lr, #2]             ; 0239BCAC b220cee1
	ldr      r1, [r0, #8]             ; 0239BCB0 081090e5
	ldr      r0, [pc, #0x2c]          ; 0239BCB4 2c009fe5
	strh     r3, [r1, #0xc]           ; 0239BCB8 bc30c1e1
	strh     r2, [r1, #0xe]           ; 0239BCBC be20c1e1
	ldr      r1, [r0]                 ; 0239BCC0 001090e5
	mov      r0, ip                   ; 0239BCC4 0c00a0e1
	add      r1, r1, #0x300           ; 0239BCC8 031c81e2
	ldrh     r2, [r1, #0xfa]          ; 0239BCCC ba2fd1e1
	add      r2, r2, #1               ; 0239BCD0 012082e2
	strh     r2, [r1, #0xfa]          ; 0239BCD4 ba2fc1e1
.loc_0239BCD8:
	pop      {r4, lr}                 ; 0239BCD8 1040bde8
	bx       lr                       ; 0239BCDC 1eff2fe1
	.word    0x0000B6B8          ; 0239BCE0
	.word    0x00001D46          ; 0239BCE4
	.word    0x0380FFF4          ; 0239BCE8


WifiHw_0239BCEC::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0239BCEC, 0x3C bytes, class: wifi_hw
; called from 2 known site(s)
	.arm
	; HW: WiFi hardware
	ldr      r0, [pc, #0x30]          ; 0239BCEC 30009fe5
	mov      r1, #0                   ; 0239BCF0 0010a0e3
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 0239BCF4 b010c0e1
	mov      r2, #0x10                ; 0239BCF8 1020a0e3
	; HW: WiFi hardware
	add      r1, r0, #0x210           ; 0239BCFC 211e80e2
	b        .loc_0239BD18            ; 0239BD00 040000ea
.loc_0239BD04:
	; HW: WiFi hardware
	ldrh     r0, [r1]                 ; 0239BD04 b000d1e1
	cmp      r0, #0                   ; 0239BD08 000050e3
	cmpne    r0, #9                   ; 0239BD0C 09005013
	bxeq     lr                       ; 0239BD10 1eff2f01
	sub      r2, r2, #1               ; 0239BD14 012042e2
.loc_0239BD18:
	cmp      r2, #0                   ; 0239BD18 000052e3
	bne      .loc_0239BD04            ; 0239BD1C f8ffff1a
	bx       lr                       ; 0239BD20 1eff2fe1
	; HW: WiFi hardware
	.word    0x04808004          ; 0239BD24


WifiHw_0239BD28::
; General logic (not yet identified)
; arm at 0x0239BD28, 0x4C bytes, class: wifi_hw
; calls: WifiHw_0239BCEC, WifiHw_023A0EA8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0239BD28 10402de9
	mov      r4, r0                   ; 0239BD2C 0040a0e1
	ldrh     r0, [r4]                 ; 0239BD30 b000d4e1
	cmp      r0, #0                   ; 0239BD34 000050e3
	beq      .loc_0239BD68            ; 0239BD38 0a00000a
	bl       WifiHw_0239BCEC          ; 0239BD3C eaffffeb
	ldr      r1, [r4, #0xc]           ; 0239BD40 0c1094e5
	ldr      r0, [r4, #8]             ; 0239BD44 080094e5
	sub      r1, r1, #0x10            ; 0239BD48 101041e2
	bl       WifiHw_023A0EA8          ; 0239BD4C 551400eb
	ldr      r0, [pc, #0x18]          ; 0239BD50 18009fe5
	ldr      r0, [r0]                 ; 0239BD54 000090e5
	add      r0, r0, #0x300           ; 0239BD58 030c80e2
	ldrh     r1, [r0, #0xfc]          ; 0239BD5C bc1fd0e1
	add      r1, r1, #1               ; 0239BD60 011081e2
	strh     r1, [r0, #0xfc]          ; 0239BD64 bc1fc0e1
.loc_0239BD68:
	pop      {r4, lr}                 ; 0239BD68 1040bde8
	bx       lr                       ; 0239BD6C 1eff2fe1
	.word    0x0380FFF4          ; 0239BD70


WifiHw_0239BD74::
; Accesses hardware: WiFi hardware
; arm at 0x0239BD74, 0xF8 bytes, class: wifi_hw
; calls: Sub_0239BC6C, WifiHw_0239BCEC, WifiHw_023A1F24, WifiHw_0239BD28, Sub_023A2C44
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0239BD74 38402de9
	ldr      r0, [pc, #0xe4]          ; 0239BD78 e4009fe5
	ldr      r2, [r0]                 ; 0239BD7C 002090e5
	add      r0, r2, #0x300           ; 0239BD80 030c82e2
	ldrh     r1, [r0, #0x50]          ; 0239BD84 b015d0e1
	add      r0, r2, #0x2c            ; 0239BD88 2c0082e2
	cmp      r1, #1                   ; 0239BD8C 010051e3
	add      r4, r2, #0x344           ; 0239BD90 d14f82e2
	add      r5, r0, #0x400           ; 0239BD94 015b80e2
	beq      .loc_0239BDA8            ; 0239BD98 0200000a
	cmp      r1, #2                   ; 0239BD9C 020051e3
	beq      .loc_0239BDDC            ; 0239BDA0 0d00000a
	b        .loc_0239BE18            ; 0239BDA4 1b0000ea
.loc_0239BDA8:
	add      r0, r5, #0x78            ; 0239BDA8 780085e2
	bl       Sub_0239BC6C             ; 0239BDAC aeffffeb
	cmp      r0, #0                   ; 0239BDB0 000050e3
	beq      .loc_0239BDC0            ; 0239BDB4 0100000a
	bl       WifiHw_0239BCEC          ; 0239BDB8 cbffffeb
	bl       WifiHw_023A1F24          ; 0239BDBC 581800eb
.loc_0239BDC0:
	add      r0, r5, #0x28            ; 0239BDC0 280085e2
	bl       Sub_0239BC6C             ; 0239BDC4 a8ffffeb
	cmp      r0, #0                   ; 0239BDC8 000050e3
	beq      .loc_0239BE18            ; 0239BDCC 1100000a
	add      r0, r5, #0x28            ; 0239BDD0 280085e2
	bl       WifiHw_0239BD28          ; 0239BDD4 d3ffffeb
	b        .loc_0239BE18            ; 0239BDD8 0e0000ea
.loc_0239BDDC:
	add      r0, r5, #0x64            ; 0239BDDC 640085e2
	bl       Sub_0239BC6C             ; 0239BDE0 a1ffffeb
	add      r0, r5, #0x28            ; 0239BDE4 280085e2
	bl       Sub_0239BC6C             ; 0239BDE8 9fffffeb
	cmp      r0, #0                   ; 0239BDEC 000050e3
	beq      .loc_0239BE18            ; 0239BDF0 0800000a
	ldrh     r0, [r5, #0x28]          ; 0239BDF4 b802d5e1
	cmp      r0, #0                   ; 0239BDF8 000050e3
	beq      .loc_0239BE04            ; 0239BDFC 0000000a
	bl       WifiHw_0239BCEC          ; 0239BE00 b9ffffeb
.loc_0239BE04:
	ldrh     r0, [r4, #0x6a]          ; 0239BE04 ba06d4e1
	bl       Sub_023A2C44             ; 0239BE08 8d1b00eb
	ldrh     r0, [r4, #0xb8]          ; 0239BE0C b80bd4e1
	add      r0, r0, #1               ; 0239BE10 010080e2
	strh     r0, [r4, #0xb8]          ; 0239BE14 b80bc4e1
.loc_0239BE18:
	add      r0, r5, #0x14            ; 0239BE18 140085e2
	bl       Sub_0239BC6C             ; 0239BE1C 92ffffeb
	cmp      r0, #0                   ; 0239BE20 000050e3
	beq      .loc_0239BE30            ; 0239BE24 0100000a
	add      r0, r5, #0x14            ; 0239BE28 140085e2
	bl       WifiHw_0239BD28          ; 0239BE2C bdffffeb
.loc_0239BE30:
	mov      r0, r5                   ; 0239BE30 0500a0e1
	bl       Sub_0239BC6C             ; 0239BE34 8cffffeb
	cmp      r0, #0                   ; 0239BE38 000050e3
	beq      .loc_0239BE48            ; 0239BE3C 0100000a
	mov      r0, r5                   ; 0239BE40 0500a0e1
	bl       WifiHw_0239BD28          ; 0239BE44 b7ffffeb
.loc_0239BE48:
	; HW: WiFi hardware
	ldr      r1, [pc, #0x18]          ; 0239BE48 18109fe5
	; HW: WiFi hardware
	ldrh     r0, [r1]                 ; 0239BE4C b000d1e1
	cmp      r0, #0                   ; 0239BE50 000050e3
	moveq    r0, #1                   ; 0239BE54 0100a003
	; HW: WiFi hardware
	strheq   r0, [r1]                 ; 0239BE58 b000c101
	pop      {r3, r4, r5, lr}         ; 0239BE5C 3840bde8
	bx       lr                       ; 0239BE60 1eff2fe1
	.word    0x0380FFF4          ; 0239BE64
	; HW: WiFi hardware
	.word    0x04808004          ; 0239BE68


Sub_0239BE6C::
; Leaf function (calls nothing)
; arm at 0x0239BE6C, 0x48 bytes
; called from 18 known site(s)
	.arm
	push     {r4, lr}                 ; 0239BE6C 10402de9
	mov      r4, r0                   ; 0239BE70 0040a0e1
	mov      r0, #0x1000000           ; 0239BE74 0104a0e3
	bl       #0x33abc84               ; 0239BE78 813f40eb
	ldr      r2, [pc, #0x2c]          ; 0239BE7C 2c209fe5
	lsl      r1, r4, #0x10            ; 0239BE80 0418a0e1
	ldr      r2, [r2]                 ; 0239BE84 002092e5
	add      r2, r2, #0x300           ; 0239BE88 032c82e2
	ldrh     r3, [r2, #0xf4]          ; 0239BE8C b43fd2e1
	orr      r1, r3, r1, lsr #16      ; 0239BE90 211883e1
	strh     r1, [r2, #0xf4]          ; 0239BE94 b41fc2e1
	bl       #0x33abc4c               ; 0239BE98 6b3f40eb
	mov      r0, #2                   ; 0239BE9C 0200a0e3
	mov      r1, #0x15                ; 0239BEA0 1510a0e3
	bl       #0x33a83f4               ; 0239BEA4 523140eb
	pop      {r4, lr}                 ; 0239BEA8 1040bde8
	bx       lr                       ; 0239BEAC 1eff2fe1
	.word    0x0380FFF4          ; 0239BEB0


Sub_0239BEB4::
; Leaf function (calls nothing)
; arm at 0x0239BEB4, 0x7C bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0239BEB4 f8402de9
	ldr      r5, [pc, #0x6c]          ; 0239BEB8 6c509fe5
	ldr      r2, [r5]                 ; 0239BEBC 002095e5
	add      r6, r2, #0x344           ; 0239BEC0 d16f82e2
	ldrh     r0, [r6, #0xb0]          ; 0239BEC4 b00bd6e1
	cmp      r0, #0                   ; 0239BEC8 000050e3
	beq      .loc_0239BF24            ; 0239BECC 1400000a
	mov      r7, #0x12                ; 0239BED0 1270a0e3
	mov      r1, r7                   ; 0239BED4 0710a0e1
	add      r0, r2, #0x188           ; 0239BED8 620f82e2
	bl       #0x33a86c8               ; 0239BEDC f93140eb
	movs     r4, r0                   ; 0239BEE0 0040b0e1
	beq      .loc_0239BF24            ; 0239BEE4 0e00000a
	add      r0, r7, #0x174           ; 0239BEE8 5d0f87e2
	strh     r0, [r4, #0xc]           ; 0239BEEC bc00c4e1
	mov      r0, #1                   ; 0239BEF0 0100a0e3
	strh     r0, [r4, #0xe]           ; 0239BEF4 be00c4e1
	mov      r0, #0x1000000           ; 0239BEF8 0104a0e3
	bl       #0x33abc84               ; 0239BEFC 603f40eb
	ldrh     r2, [r6, #0xb0]          ; 0239BF00 b02bd6e1
	mov      r1, #0                   ; 0239BF04 0010a0e3
	strh     r2, [r4, #0x10]          ; 0239BF08 b021c4e1
	strh     r1, [r6, #0xb0]          ; 0239BF0C b01bc6e1
	bl       #0x33abc4c               ; 0239BF10 4d3f40eb
	ldr      r0, [r5]                 ; 0239BF14 000095e5
	mov      r1, r4                   ; 0239BF18 0410a0e1
	add      r0, r0, #0x188           ; 0239BF1C 620f80e2
	bl       #0x33a8ba0               ; 0239BF20 1e3340eb
.loc_0239BF24:
	pop      {r3, r4, r5, r6, r7, lr} ; 0239BF24 f840bde8
	bx       lr                       ; 0239BF28 1eff2fe1
	.word    0x0380FFF4          ; 0239BF2C


WifiHw_0239BF30::
; Contains a loop
; arm at 0x0239BF30, 0x9C bytes, class: wifi_hw
; calls: Sub_0239E890, WifiHw_0239AB4C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0239BF30 38402de9
	ldr      r4, [pc, #0x88]          ; 0239BF34 88409fe5
	ldr      r0, [r4]                 ; 0239BF38 000094e5
	add      r0, r0, #0x300           ; 0239BF3C 030c80e2
	ldrh     r1, [r0, #0x3e]          ; 0239BF40 be13d0e1
	orr      r1, r1, #0x8000          ; 0239BF44 021981e3
	strh     r1, [r0, #0x3e]          ; 0239BF48 be13c0e1
	ldr      r0, [r4]                 ; 0239BF4C 000094e5
	add      r0, r0, #0x300           ; 0239BF50 030c80e2
	ldrh     r0, [r0, #0x4c]          ; 0239BF54 bc04d0e1
	cmp      r0, #0                   ; 0239BF58 000050e3
	beq      .loc_0239BF98            ; 0239BF5C 0d00000a
	bl       #0x33a8f68               ; 0239BF60 003440eb
	ldr      r0, [r4]                 ; 0239BF64 000094e5
	add      r0, r0, #0x400           ; 0239BF68 010b80e2
	ldrh     r1, [r0, #4]             ; 0239BF6C b410d0e1
	cmp      r1, #0                   ; 0239BF70 000051e3
	beq      .loc_0239BF94            ; 0239BF74 0600000a
	mov      r1, #0                   ; 0239BF78 0010a0e3
	strh     r1, [r0, #4]             ; 0239BF7C b410c0e1
	ldr      r0, [r4]                 ; 0239BF80 000094e5
	mov      r1, #6                   ; 0239BF84 0610a0e3
	ldr      r0, [r0, #0x420]         ; 0239BF88 200490e5
	strh     r1, [r0, #4]             ; 0239BF8C b410c0e1
	bl       Sub_0239E890             ; 0239BF90 3e0a00eb
.loc_0239BF94:
	bl       WifiHw_0239AB4C          ; 0239BF94 ecfaffeb
.loc_0239BF98:
	ldr      r4, [pc, #0x28]          ; 0239BF98 28409fe5
	mov      r5, #3                   ; 0239BF9C 0350a0e3
.loc_0239BFA0:
	mov      r0, r5                   ; 0239BFA0 0500a0e1
	bl       #0x33a84ac               ; 0239BFA4 403140eb
	cmp      r0, r4                   ; 0239BFA8 040050e1
	bne      .loc_0239BFA0            ; 0239BFAC fbffff1a
	mov      r0, r5                   ; 0239BFB0 0500a0e1
	mov      r1, #0x17                ; 0239BFB4 1710a0e3
	bl       #0x33a83f4               ; 0239BFB8 0d3140eb
	pop      {r3, r4, r5, lr}         ; 0239BFBC 3840bde8
	bx       lr                       ; 0239BFC0 1eff2fe1
	.word    0x0380FFF4          ; 0239BFC4
	.word    0x0000FFFF          ; 0239BFC8


Sub_0239BFCC::
; General logic (not yet identified)
; arm at 0x0239BFCC, 0x48 bytes
; calls: Sub_0239C6B8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0239BFCC 38402de9
	ldr      r5, [pc, #0x38]          ; 0239BFD0 38509fe5
	ldr      r4, [r5]                 ; 0239BFD4 004095e5
	bl       Sub_0239C6B8             ; 0239BFD8 b60100eb
	ldr      r1, [r5]                 ; 0239BFDC 001095e5
	add      r0, r4, #0x188           ; 0239BFE0 620f84e2
	ldr      r1, [r1, #0x318]         ; 0239BFE4 181391e5
	sub      r1, r1, #0xc             ; 0239BFE8 0c1041e2
	bl       #0x33a8760               ; 0239BFEC db3140eb
	ldr      r1, [r5]                 ; 0239BFF0 001095e5
	add      r0, r4, #0x188           ; 0239BFF4 620f84e2
	ldr      r1, [r1, #0x3e0]         ; 0239BFF8 e01391e5
	sub      r1, r1, #0xc             ; 0239BFFC 0c1041e2
	bl       #0x33a8760               ; 0239C000 d63140eb
	bl       #0x33ac59c               ; 0239C004 644140eb
	pop      {r3, r4, r5, lr}         ; 0239C008 3840bde8
	bx       lr                       ; 0239C00C 1eff2fe1
	.word    0x0380FFF4          ; 0239C010


Sub_0239C014::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0239C014, 0x190 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0239C014 f8402de9
	mov      ip, #0                   ; 0239C018 00c0a0e3
	ldr      r0, [pc, #0x170]         ; 0239C01C 70019fe5
	ldr      r6, [pc, #0x170]         ; 0239C020 70619fe5
	mov      r3, ip                   ; 0239C024 0c30a0e1
	mov      r1, ip                   ; 0239C028 0c10a0e1
	b        .loc_0239C088            ; 0239C02C 150000ea
.loc_0239C030:
	lsl      r4, r3, #1               ; 0239C030 8340a0e1
	ldrh     r5, [r6, r4]             ; 0239C034 b45096e1
	mov      r2, r1                   ; 0239C038 0120a0e1
	b        .loc_0239C07C            ; 0239C03C 0e0000ea
.loc_0239C040:
	lsl      r7, r2, #2               ; 0239C040 0271a0e1
	add      r4, r0, r2, lsl #2       ; 0239C044 024180e0
	ldrh     r7, [r0, r7]             ; 0239C048 b77090e1
	ldrh     r4, [r4, #2]             ; 0239C04C b240d4e1
	add      lr, r7, #0x4800000       ; 0239C050 12e587e2
	and      r7, r5, r4               ; 0239C054 047005e0
	add      lr, lr, #0x8000          ; 0239C058 02e98ee2
	strh     r7, [lr]                 ; 0239C05C b070cee1
	ldrh     r4, [lr]                 ; 0239C060 b040dee1
	cmp      r4, r7                   ; 0239C064 070054e1
	beq      .loc_0239C078            ; 0239C068 0200000a
	cmp      ip, #0x20                ; 0239C06C 20005ce3
	add      ip, ip, #1               ; 0239C070 01c08ce2
	bhi      .loc_0239C170            ; 0239C074 3d00008a
.loc_0239C078:
	add      r2, r2, #1               ; 0239C078 012082e2
.loc_0239C07C:
	cmp      r2, #0x1b                ; 0239C07C 1b0052e3
	blo      .loc_0239C040            ; 0239C080 eeffff3a
	add      r3, r3, #1               ; 0239C084 013083e2
.loc_0239C088:
	cmp      r3, #3                   ; 0239C088 030053e3
	blo      .loc_0239C030            ; 0239C08C e7ffff3a
	ldr      r6, [pc, #0x104]         ; 0239C090 04619fe5
	mov      r2, #0                   ; 0239C094 0020a0e3
.loc_0239C098:
	lsl      r3, r2, #2               ; 0239C098 0231a0e1
	add      r4, r0, r2, lsl #2       ; 0239C09C 024180e0
	ldrh     r3, [r0, r3]             ; 0239C0A0 b33090e1
	ldrh     r5, [r4, #2]             ; 0239C0A4 b250d4e1
	add      lr, r6, #0x234           ; 0239C0A8 8def86e2
	add      r3, r3, #0x4800000       ; 0239C0AC 123583e2
	add      r4, lr, #0x1000          ; 0239C0B0 014a8ee2
	add      r2, r2, #1               ; 0239C0B4 012082e2
	and      r5, r6, r5               ; 0239C0B8 055006e0
	add      r3, r3, #0x8000          ; 0239C0BC 023983e2
	lsl      lr, r4, #0x10            ; 0239C0C0 04e8a0e1
	strh     r5, [r3]                 ; 0239C0C4 b050c3e1
	cmp      r2, #0x1b                ; 0239C0C8 1b0052e3
	lsr      r6, lr, #0x10            ; 0239C0CC 2e68a0e1
	blo      .loc_0239C098            ; 0239C0D0 f0ffff3a
	ldr      r5, [pc, #0xc0]          ; 0239C0D4 c0509fe5
	mov      r2, #0                   ; 0239C0D8 0020a0e3
	b        .loc_0239C128            ; 0239C0DC 110000ea
.loc_0239C0E0:
	lsl      r3, r2, #2               ; 0239C0E0 0231a0e1
	ldrh     r3, [r0, r3]             ; 0239C0E4 b33090e1
	add      lr, r0, r2, lsl #2       ; 0239C0E8 02e180e0
	add      r3, r3, #0x4800000       ; 0239C0EC 123583e2
	add      r3, r3, #0x8000          ; 0239C0F0 023983e2
	ldrh     lr, [lr, #2]             ; 0239C0F4 b2e0dee1
	ldrh     r4, [r3]                 ; 0239C0F8 b040d3e1
	and      r3, r5, lr               ; 0239C0FC 0e3005e0
	cmp      r4, r3                   ; 0239C100 030054e1
	beq      .loc_0239C114            ; 0239C104 0200000a
	cmp      ip, #0x20                ; 0239C108 20005ce3
	add      ip, ip, #1               ; 0239C10C 01c08ce2
	bhi      .loc_0239C170            ; 0239C110 1600008a
.loc_0239C114:
	add      r3, r5, #0x234           ; 0239C114 8d3f85e2
	add      r3, r3, #0x1000          ; 0239C118 013a83e2
	lsl      r3, r3, #0x10            ; 0239C11C 0338a0e1
	lsr      r5, r3, #0x10            ; 0239C120 2358a0e1
	add      r2, r2, #1               ; 0239C124 012082e2
.loc_0239C128:
	cmp      r2, #0x1b                ; 0239C128 1b0052e3
	blo      .loc_0239C0E0            ; 0239C12C ebffff3a
	mov      r3, #0                   ; 0239C130 0030a0e3
	b        .loc_0239C168            ; 0239C134 0b0000ea
.loc_0239C138:
	lsl      r2, r3, #2               ; 0239C138 0321a0e1
	ldrh     r2, [r0, r2]             ; 0239C13C b22090e1
	add      r2, r2, #0x4800000       ; 0239C140 122582e2
	add      r2, r2, #0x8000          ; 0239C144 022982e2
	strh     r1, [r2]                 ; 0239C148 b010c2e1
	ldrh     r2, [r2]                 ; 0239C14C b020d2e1
	cmp      r2, #0                   ; 0239C150 000052e3
	beq      .loc_0239C164            ; 0239C154 0200000a
	cmp      ip, #0x20                ; 0239C158 20005ce3
	add      ip, ip, #1               ; 0239C15C 01c08ce2
	bhi      .loc_0239C170            ; 0239C160 0200008a
.loc_0239C164:
	add      r3, r3, #1               ; 0239C164 013083e2
.loc_0239C168:
	cmp      r3, #0x1b                ; 0239C168 1b0053e3
	blo      .loc_0239C138            ; 0239C16C f1ffff3a
.loc_0239C170:
	cmp      ip, #0                   ; 0239C170 00005ce3
	ldrne    r0, [pc, #0x24]          ; 0239C174 24009f15
	ldrne    r0, [r0]                 ; 0239C178 00009015
	addne    r0, r0, #0x300           ; 0239C17C 030c8012
	ldrhne   r1, [r0, #0x3e]          ; 0239C180 be13d011
	orrne    r1, r1, #1               ; 0239C184 01108113
	strhne   r1, [r0, #0x3e]          ; 0239C188 be13c011
	pop      {r3, r4, r5, r6, r7, lr} ; 0239C18C f840bde8
	bx       lr                       ; 0239C190 1eff2fe1
	.word    0x027F6154          ; 0239C194
	.word    0x027F60E4          ; 0239C198
	.word    0x00001234          ; 0239C19C
	.word    0x0380FFF4          ; 0239C1A0

