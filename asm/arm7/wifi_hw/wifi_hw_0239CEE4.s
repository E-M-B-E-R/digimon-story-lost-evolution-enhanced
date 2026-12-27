; wifi_hw/wifi_hw_0239CEE4.s  0x0239CEE4-0x0239DA98  (wifi_hw)
; WiFi hardware access. Categories are heuristic.

	.text


WifiHw_0239CEE4::
; Accesses hardware: WiFi hardware
; arm at 0x0239CEE4, 0xB0 bytes, class: wifi_hw
; calls: Sub_0239CDB8, WifiRamRead8, Sub_0239CEA4, WifiRamWrite8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0239CEE4 f8402de9
	mov      r6, r0                   ; 0239CEE8 0060a0e1
	bl       Sub_0239CDB8             ; 0239CEEC b1ffffeb
	cmp      r0, #0x40                ; 0239CEF0 400050e3
	bne      .loc_0239CF84            ; 0239CEF4 2200001a
	ldr      r0, [pc, #0x8c]          ; 0239CEF8 8c009fe5
	mov      r4, #1                   ; 0239CEFC 0140a0e3
	ldr      r1, [r0]                 ; 0239CF00 001090e5
	add      r0, r1, #0x500           ; 0239CF04 050c81e2
	ldrh     r0, [r0, #0x38]          ; 0239CF08 b803d0e1
	tst      r0, r4, lsl r6           ; 0239CF0C 140610e1
	bne      .loc_0239CF84            ; 0239CF10 1b00001a
	add      r0, r1, #0x300           ; 0239CF14 030c81e2
	ldrh     r2, [r0, #0xd8]          ; 0239CF18 b82dd0e1
	; HW: WiFi hardware
	ldr      r1, [pc, #0x6c]          ; 0239CF1C 6c109fe5
	mov      r0, #0x1000000           ; 0239CF20 0104a0e3
	add      r7, r2, r1               ; 0239CF24 017082e0
	bl       #0x33abc84               ; 0239CF28 553b40eb
	mov      r5, r0                   ; 0239CF2C 0050a0e1
	cmp      r6, #0                   ; 0239CF30 000056e3
	bne      .loc_0239CF4C            ; 0239CF34 0400001a
	add      r0, r7, #4               ; 0239CF38 040087e2
	bl       WifiRamRead8             ; 0239CF3C 02fbffeb
	orr      r1, r0, #1               ; 0239CF40 011080e3
	add      r0, r7, #4               ; 0239CF44 040087e2
	b        .loc_0239CF74            ; 0239CF48 090000ea
.loc_0239CF4C:
	mov      r0, r6                   ; 0239CF4C 0600a0e1
	bl       Sub_0239CEA4             ; 0239CF50 d3ffffeb
	mov      r6, r0                   ; 0239CF54 0060a0e1
	add      r0, r7, #5               ; 0239CF58 050087e2
	add      r7, r0, r6, lsr #3       ; 0239CF5C a67180e0
	mov      r0, r7                   ; 0239CF60 0700a0e1
	bl       WifiRamRead8             ; 0239CF64 f8faffeb
	and      r1, r6, #7               ; 0239CF68 071006e2
	orr      r1, r0, r4, lsl r1       ; 0239CF6C 141180e1
	mov      r0, r7                   ; 0239CF70 0700a0e1
.loc_0239CF74:
	and      r1, r1, #0xff            ; 0239CF74 ff1001e2
	bl       WifiRamWrite8            ; 0239CF78 e8faffeb
	mov      r0, r5                   ; 0239CF7C 0500a0e1
	bl       #0x33abc4c               ; 0239CF80 313b40eb
.loc_0239CF84:
	pop      {r3, r4, r5, r6, r7, lr} ; 0239CF84 f840bde8
	bx       lr                       ; 0239CF88 1eff2fe1
	.word    0x0380FFF4          ; 0239CF8C
	; HW: WiFi hardware
	.word    0x0480425C          ; 0239CF90


WifiHw_0239CF94::
; Accesses hardware: WiFi hardware
; arm at 0x0239CF94, 0xA4 bytes, class: wifi_hw
; calls: Sub_0239CDB8, WifiRamRead8, Sub_0239CEA4, WifiRamWrite8
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0239CF94 70402de9
	mov      r5, r0                   ; 0239CF98 0050a0e1
	bl       Sub_0239CDB8             ; 0239CF9C 85ffffeb
	cmp      r0, #0x40                ; 0239CFA0 400050e3
	bne      .loc_0239D028            ; 0239CFA4 1f00001a
	ldr      r0, [pc, #0x80]          ; 0239CFA8 80009fe5
	; HW: WiFi hardware
	ldr      r2, [pc, #0x80]          ; 0239CFAC 80209fe5
	ldr      r1, [r0]                 ; 0239CFB0 001090e5
	mov      r0, #0x1000000           ; 0239CFB4 0104a0e3
	add      r1, r1, #0x300           ; 0239CFB8 031c81e2
	ldrh     r1, [r1, #0xd8]          ; 0239CFBC b81dd1e1
	add      r6, r1, r2               ; 0239CFC0 026081e0
	bl       #0x33abc84               ; 0239CFC4 2e3b40eb
	mov      r4, r0                   ; 0239CFC8 0040a0e1
	cmp      r5, #0                   ; 0239CFCC 000055e3
	bne      .loc_0239CFE8            ; 0239CFD0 0400001a
	add      r0, r6, #4               ; 0239CFD4 040086e2
	bl       WifiRamRead8             ; 0239CFD8 dbfaffeb
	and      r1, r0, #0xfe            ; 0239CFDC fe1000e2
	add      r0, r6, #4               ; 0239CFE0 040086e2
	b        .loc_0239D018            ; 0239CFE4 0b0000ea
.loc_0239CFE8:
	mov      r0, r5                   ; 0239CFE8 0500a0e1
	bl       Sub_0239CEA4             ; 0239CFEC acffffeb
	mov      r5, r0                   ; 0239CFF0 0050a0e1
	add      r0, r6, #5               ; 0239CFF4 050086e2
	add      r6, r0, r5, lsr #3       ; 0239CFF8 a56180e0
	mov      r0, r6                   ; 0239CFFC 0600a0e1
	bl       WifiRamRead8             ; 0239D000 d1faffeb
	and      r1, r5, #7               ; 0239D004 071005e2
	mov      r2, #1                   ; 0239D008 0120a0e3
	mvn      r1, r2, lsl r1           ; 0239D00C 1211e0e1
	and      r1, r1, r0               ; 0239D010 001001e0
	mov      r0, r6                   ; 0239D014 0600a0e1
.loc_0239D018:
	and      r1, r1, #0xff            ; 0239D018 ff1001e2
	bl       WifiRamWrite8            ; 0239D01C bffaffeb
	mov      r0, r4                   ; 0239D020 0400a0e1
	bl       #0x33abc4c               ; 0239D024 083b40eb
.loc_0239D028:
	pop      {r4, r5, r6, lr}         ; 0239D028 7040bde8
	bx       lr                       ; 0239D02C 1eff2fe1
	.word    0x0380FFF4          ; 0239D030
	; HW: WiFi hardware
	.word    0x0480425C          ; 0239D034


WifiHw_0239D038::
; Contains a loop
; arm at 0x0239D038, 0x1AC bytes, class: wifi_hw
; calls: Sub_0239CDB8, WifiHw_0239CA18, WifiHw_023A1A94, WifiHw_0239CB1C, Sub_023A2BB0, WifiHw_023A1DA0, WifiHw_0239AE80, Sub_0239E964
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0239D038 f84f2de9
	ldr      fp, [pc, #0x198]         ; 0239D03C 98b19fe5
	mov      sb, #0                   ; 0239D040 0090a0e3
	ldr      r2, [fp]                 ; 0239D044 00209be5
	mov      r8, #1                   ; 0239D048 0180a0e3
	ldr      r1, [r2, #0x31c]         ; 0239D04C 1c1392e5
	add      r0, r2, #0x500           ; 0239D050 050c82e2
	ldrh     sl, [r0, #0x30]          ; 0239D054 b0a3d0e1
	add      r7, r1, #0x1c            ; 0239D058 1c7081e2
	add      r5, r2, #0x530           ; 0239D05C 535e82e2
	add      r4, r2, #0x300           ; 0239D060 034c82e2
	b        .loc_0239D1C8            ; 0239D064 570000ea
.loc_0239D068:
	ldrh     r0, [r7]                 ; 0239D068 b000d7e1
	cmp      r0, #0                   ; 0239D06C 000050e3
	beq      .loc_0239D1B8            ; 0239D070 5000000a
	ldrh     r1, [r7, #0x18]          ; 0239D074 b811d7e1
	cmp      r1, #0                   ; 0239D078 000051e3
	ldrne    r0, [pc, #0x15c]         ; 0239D07C 5c019f15
	cmpne    r1, r0                   ; 0239D080 00005111
	beq      .loc_0239D1B4            ; 0239D084 4a00000a
	sub      r0, r1, #1               ; 0239D088 010041e2
	strh     r0, [r7, #0x18]          ; 0239D08C b801c7e1
	ldrh     r0, [r7, #0x18]          ; 0239D090 b801d7e1
	cmp      r0, #0                   ; 0239D094 000050e3
	bne      .loc_0239D1B4            ; 0239D098 4500001a
	ldrh     r0, [r7]                 ; 0239D09C b000d7e1
	cmp      r0, #0x20                ; 0239D0A0 200050e3
	blo      .loc_0239D1A0            ; 0239D0A4 3d00003a
	mov      r0, r8                   ; 0239D0A8 0800a0e1
	bl       Sub_0239CDB8             ; 0239D0AC 41ffffeb
	mov      r6, r0                   ; 0239D0B0 0060a0e1
	lsl      r0, r8, #0x10            ; 0239D0B4 0808a0e1
	lsr      r0, r0, #0x10            ; 0239D0B8 2008a0e1
	mov      r1, #0x20                ; 0239D0BC 2010a0e3
	bl       WifiHw_0239CA18          ; 0239D0C0 54feffeb
	mov      r0, r8                   ; 0239D0C4 0800a0e1
	bl       WifiHw_023A1A94          ; 0239D0C8 711200eb
	ldrh     r0, [r4, #0x50]          ; 0239D0CC b005d4e1
	cmp      r0, #1                   ; 0239D0D0 010050e3
	bne      .loc_0239D15C            ; 0239D0D4 2000001a
	cmp      r6, #0x20                ; 0239D0D8 200056e3
	bls      .loc_0239D1A0            ; 0239D0DC 2f00009a
	ldr      r1, [fp]                 ; 0239D0E0 00109be5
	mov      r0, #1                   ; 0239D0E4 0100a0e3
	add      r1, r1, #0x500           ; 0239D0E8 051c81e2
	ldrh     r3, [r1, #0x38]          ; 0239D0EC b833d1e1
	lsl      r6, r0, r8               ; 0239D0F0 1068a0e1
	lsl      r0, r6, #0x10            ; 0239D0F4 0608a0e1
	orr      r0, r3, r0, lsr #16      ; 0239D0F8 200883e1
	strh     r0, [r1, #0x38]          ; 0239D0FC b803c1e1
	lsl      r2, r8, #0x10            ; 0239D100 0828a0e1
	lsr      r0, r2, #0x10            ; 0239D104 2208a0e1
	mov      r1, #0                   ; 0239D108 0010a0e3
	bl       WifiHw_0239CB1C          ; 0239D10C 82feffeb
	ldr      r1, [fp]                 ; 0239D110 00109be5
	lsl      r2, r6, #0x10            ; 0239D114 0628a0e1
	add      r3, r1, #0x500           ; 0239D118 053c81e2
	ldrh     r6, [r3, #0x34]          ; 0239D11C b463d3e1
	add      r0, r7, #4               ; 0239D120 040087e2
	orr      r2, r6, r2, lsr #16      ; 0239D124 222886e1
	strh     r2, [r3, #0x34]          ; 0239D128 b423c3e1
	mov      r1, #1                   ; 0239D12C 0110a0e3
	mov      r2, #0                   ; 0239D130 0020a0e3
	bl       Sub_023A2BB0             ; 0239D134 9d1600eb
	cmp      r0, #0                   ; 0239D138 000050e3
	mov      r1, #1                   ; 0239D13C 0110a0e3
	beq      .loc_0239D154            ; 0239D140 0300000a
.loc_0239D144:
	strh     r1, [r0]                 ; 0239D144 b010c0e1
	bl       WifiHw_023A1DA0          ; 0239D148 141300eb
	add      sb, sb, #1               ; 0239D14C 019089e2
	b        .loc_0239D1C0            ; 0239D150 1a0000ea
.loc_0239D154:
	add      r0, r7, #4               ; 0239D154 040087e2
	b        .loc_0239D19C            ; 0239D158 0f0000ea
.loc_0239D15C:
	ldrh     r0, [r4, #0xcc]          ; 0239D15C bc0cd4e1
	cmp      r8, r0                   ; 0239D160 000058e1
	bne      .loc_0239D1A0            ; 0239D164 0d00001a
	add      r0, r7, #4               ; 0239D168 040087e2
	mov      r1, #1                   ; 0239D16C 0110a0e3
	mov      r2, #0                   ; 0239D170 0020a0e3
	bl       Sub_023A2BB0             ; 0239D174 8d1600eb
	cmp      r0, #0                   ; 0239D178 000050e3
	beq      .loc_0239D188            ; 0239D17C 0100000a
	mov      r1, #1                   ; 0239D180 0110a0e3
	b        .loc_0239D144            ; 0239D184 eeffffea
.loc_0239D188:
	mov      r0, #0x20                ; 0239D188 2000a0e3
	bl       #0x33a9004               ; 0239D18C 9c2f40eb
	bl       WifiHw_0239AE80          ; 0239D190 3af7ffeb
	add      r0, r7, #4               ; 0239D194 040087e2
	mov      r1, #1                   ; 0239D198 0110a0e3
.loc_0239D19C:
	bl       Sub_0239E964             ; 0239D19C f00500eb
.loc_0239D1A0:
	mov      r0, #0                   ; 0239D1A0 0000a0e3
	strh     r0, [r7]                 ; 0239D1A4 b000c7e1
	ldrh     r0, [r5]                 ; 0239D1A8 b000d5e1
	sub      r0, r0, #1               ; 0239D1AC 010040e2
	strh     r0, [r5]                 ; 0239D1B0 b000c5e1
.loc_0239D1B4:
	add      sb, sb, #1               ; 0239D1B4 019089e2
.loc_0239D1B8:
	cmp      sb, sl                   ; 0239D1B8 0a0059e1
	bhs      .loc_0239D1D4            ; 0239D1BC 0400002a
.loc_0239D1C0:
	add      r8, r8, #1               ; 0239D1C0 018088e2
	add      r7, r7, #0x1c            ; 0239D1C4 1c7087e2
.loc_0239D1C8:
	ldrh     r0, [r4, #0x22]          ; 0239D1C8 b202d4e1
	cmp      r8, r0                   ; 0239D1CC 000058e1
	blo      .loc_0239D068            ; 0239D1D0 a4ffff3a
.loc_0239D1D4:
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0239D1D4 f84fbde8
	bx       lr                       ; 0239D1D8 1eff2fe1
	.word    0x0380FFF4          ; 0239D1DC
	.word    0x0000FFFF          ; 0239D1E0


WifiHw_0239D1E4::
; Uses multiply instructions
; arm at 0x0239D1E4, 0x48 bytes, class: wifi_hw
; calls: WifiHw_023A1A94
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0239D1E4 10402de9
	mov      r4, r0                   ; 0239D1E8 0040a0e1
	bl       WifiHw_023A1A94          ; 0239D1EC 281200eb
	ldr      r2, [pc, #0x30]          ; 0239D1F0 30209fe5
	mov      r0, #0x1c                ; 0239D1F4 1c00a0e3
	ldr      r1, [r2]                 ; 0239D1F8 001092e5
	mul      r0, r4, r0               ; 0239D1FC 940000e0
	ldr      r1, [r1, #0x31c]         ; 0239D200 1c1391e5
	mov      r3, #0                   ; 0239D204 0030a0e3
	strh     r3, [r1, r0]             ; 0239D208 b03081e1
	ldr      r0, [r2]                 ; 0239D20C 000092e5
	add      r0, r0, #0x500           ; 0239D210 050c80e2
	ldrh     r1, [r0, #0x30]          ; 0239D214 b013d0e1
	sub      r1, r1, #1               ; 0239D218 011041e2
	strh     r1, [r0, #0x30]          ; 0239D21C b013c0e1
	pop      {r4, lr}                 ; 0239D220 1040bde8
	bx       lr                       ; 0239D224 1eff2fe1
	.word    0x0380FFF4          ; 0239D228


WifiHw_0239D22C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0239D22C, 0x9C bytes, class: wifi_hw
; calls: WifiHw_0239D34C, WifiHw_0239CA18
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0239D22C f8402de9
	ldr      r7, [pc, #0x84]          ; 0239D230 84709fe5
	mov      r1, #0x1c                ; 0239D234 1c10a0e3
	ldr      r2, [r7]                 ; 0239D238 002097e5
	mov      r6, #0                   ; 0239D23C 0060a0e3
	add      r0, r2, #0x300           ; 0239D240 030c82e2
	ldrh     r5, [r0, #0x22]          ; 0239D244 b252d0e1
	ldr      r4, [r2, #0x31c]         ; 0239D248 1c4392e5
	mul      r2, r5, r1               ; 0239D24C 950102e0
	mov      r0, r6                   ; 0239D250 0600a0e1
	mov      r1, r4                   ; 0239D254 0410a0e1
	bl       #0x33ae608               ; 0239D258 ea4440eb
	ldr      r1, [r7]                 ; 0239D25C 001097e5
	mov      r0, r6                   ; 0239D260 0600a0e1
	add      r1, r1, #0x530           ; 0239D264 531e81e2
	mov      r2, #0x10                ; 0239D268 1020a0e3
	bl       #0x33ae608               ; 0239D26C e54440eb
	ldr      r2, [pc, #0x48]          ; 0239D270 48209fe5
	mov      r3, #1                   ; 0239D274 0130a0e3
	strh     r2, [r4, #0x1a]          ; 0239D278 ba21c4e1
	mov      r0, #0x1c                ; 0239D27C 1c00a0e3
	b        .loc_0239D290            ; 0239D280 020000ea
.loc_0239D284:
	mla      r1, r3, r0, r4           ; 0239D284 934021e0
	strh     r2, [r1, #0x1a]          ; 0239D288 ba21c1e1
	add      r3, r3, #1               ; 0239D28C 013083e2
.loc_0239D290:
	cmp      r3, r5                   ; 0239D290 050053e1
	blo      .loc_0239D284            ; 0239D294 faffff3a
	ldr      r1, [pc, #0x24]          ; 0239D298 24109fe5
	mov      r4, #0                   ; 0239D29C 0040a0e3
	mov      r0, r4                   ; 0239D2A0 0400a0e1
	bl       WifiHw_0239D34C          ; 0239D2A4 280000eb
	mov      r0, r4                   ; 0239D2A8 0400a0e1
	mov      r1, #0x40                ; 0239D2AC 4010a0e3
	bl       WifiHw_0239CA18          ; 0239D2B0 d8fdffeb
	pop      {r3, r4, r5, r6, r7, lr} ; 0239D2B4 f840bde8
	bx       lr                       ; 0239D2B8 1eff2fe1
	.word    0x0380FFF4          ; 0239D2BC
	.word    0x0000FFFF          ; 0239D2C0
	.word    0x027F5F00          ; 0239D2C4


WifiHw_0239D2C8::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0239D2C8, 0x84 bytes, class: wifi_hw
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0239D2C8 f0472de9
	ldr      r0, [pc, #0x70]          ; 0239D2CC 70009fe5
	mov      r6, #1                   ; 0239D2D0 0160a0e3
	ldr      r1, [r0]                 ; 0239D2D4 001090e5
	mov      sl, #0                   ; 0239D2D8 00a0a0e3
	add      r0, r1, #0x300           ; 0239D2DC 030c81e2
	ldr      r4, [r1, #0x31c]         ; 0239D2E0 1c4391e5
	ldrh     r7, [r0, #0x22]          ; 0239D2E4 b272d0e1
	add      r5, r1, #0x530           ; 0239D2E8 535e81e2
	mov      sb, #0x1a                ; 0239D2EC 1a90a0e3
	mov      r8, #0x1c                ; 0239D2F0 1c80a0e3
	b        .loc_0239D30C            ; 0239D2F4 040000ea
.loc_0239D2F8:
	mla      r1, r6, r8, r4           ; 0239D2F8 964821e0
	mov      r0, sl                   ; 0239D2FC 0a00a0e1
	mov      r2, sb                   ; 0239D300 0920a0e1
	bl       #0x33ae608               ; 0239D304 bf4440eb
	add      r6, r6, #1               ; 0239D308 016086e2
.loc_0239D30C:
	cmp      r6, r7                   ; 0239D30C 070056e1
	blo      .loc_0239D2F8            ; 0239D310 f8ffff3a
	mov      r2, #1                   ; 0239D314 0120a0e3
	strh     r2, [r5]                 ; 0239D318 b020c5e1
	mov      r1, #0                   ; 0239D31C 0010a0e3
	strh     r1, [r5, #2]             ; 0239D320 b210c5e1
	ldr      r0, [pc, #0x1c]          ; 0239D324 1c009fe5
	strh     r2, [r5, #4]             ; 0239D328 b420c5e1
	strh     r0, [r5, #6]             ; 0239D32C b600c5e1
	strh     r1, [r5, #0xc]           ; 0239D330 bc10c5e1
	strh     r1, [r5, #8]             ; 0239D334 b810c5e1
	strh     r2, [r5, #0xe]           ; 0239D338 be20c5e1
	pop      {r4, r5, r6, r7, r8, sb, sl, lr} ; 0239D33C f047bde8
	bx       lr                       ; 0239D340 1eff2fe1
	.word    0x0380FFF4          ; 0239D344
	.word    0x0000FFFE          ; 0239D348


WifiHw_0239D34C::
; Uses multiply instructions
; arm at 0x0239D34C, 0xE8 bytes, class: wifi_hw
; calls: WifiHw_0239CB1C, Sub_0239AF1C, WifiHw_0239CA18
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0239D34C f8432de9
	ldr      r2, [pc, #0xd8]          ; 0239D350 d8209fe5
	mov      sb, r0                   ; 0239D354 0090a0e1
	ldr      r4, [r2]                 ; 0239D358 004092e5
	mov      r0, #0x1c                ; 0239D35C 1c00a0e3
	mul      r2, sb, r0               ; 0239D360 990002e0
	ldr      r3, [r4, #0x31c]         ; 0239D364 1c3394e5
	mov      r8, r1                   ; 0239D368 0180a0e1
	ldrh     r0, [r3, r2]             ; 0239D36C b20093e1
	add      r7, r3, r2               ; 0239D370 027083e0
	cmp      r0, #0                   ; 0239D374 000050e3
	addeq    r0, r4, #0x500           ; 0239D378 050c8402
	ldrheq   r1, [r0, #0x30]          ; 0239D37C b013d001
	mov      r6, #0                   ; 0239D380 0060a0e3
	addeq    r1, r1, #1               ; 0239D384 01108102
	strheq   r1, [r0, #0x30]          ; 0239D388 b013c001
	mov      r0, r6                   ; 0239D38C 0600a0e1
	mov      r1, r7                   ; 0239D390 0710a0e1
	mov      r2, #0x1a                ; 0239D394 1a20a0e3
	bl       #0x33ae608               ; 0239D398 9a4440eb
	ldr      r4, [pc, #0x8c]          ; 0239D39C 8c409fe5
	mov      r5, #1                   ; 0239D3A0 0150a0e3
	ldr      r1, [r4]                 ; 0239D3A4 001094e5
	mvn      r0, r5, lsl sb           ; 0239D3A8 1509e0e1
	add      r1, r1, #0x500           ; 0239D3AC 051c81e2
	ldrh     r3, [r1, #0x38]          ; 0239D3B0 b833d1e1
	lsl      r0, r0, #0x10            ; 0239D3B4 0008a0e1
	and      r0, r3, r0, lsr #16      ; 0239D3B8 200803e0
	strh     r0, [r1, #0x38]          ; 0239D3BC b803c1e1
	lsl      r2, sb, #0x10            ; 0239D3C0 0928a0e1
	mov      r1, r6                   ; 0239D3C4 0610a0e1
	lsr      r0, r2, #0x10            ; 0239D3C8 2208a0e1
	lsl      r6, r5, sb               ; 0239D3CC 1569a0e1
	bl       WifiHw_0239CB1C          ; 0239D3D0 d1fdffeb
	ldr      r1, [r4]                 ; 0239D3D4 001094e5
	lsl      r0, r6, #0x10            ; 0239D3D8 0608a0e1
	add      r2, r1, #0x500           ; 0239D3DC 052c81e2
	ldrh     r3, [r2, #0x34]          ; 0239D3E0 b433d2e1
	mov      r1, r8                   ; 0239D3E4 0810a0e1
	orr      r0, r3, r0, lsr #16      ; 0239D3E8 200883e1
	strh     r0, [r2, #0x34]          ; 0239D3EC b403c2e1
	add      r0, r7, #4               ; 0239D3F0 040087e2
	bl       Sub_0239AF1C             ; 0239D3F4 c8f6ffeb
	rsb      r0, r5, #0x10000         ; 0239D3F8 010865e2
	strh     r0, [r7, #0x14]          ; 0239D3FC b401c7e1
	ldr      r0, [r4]                 ; 0239D400 000094e5
	lsl      r1, sb, #0x10            ; 0239D404 0918a0e1
	add      r0, r0, #0x300           ; 0239D408 030c80e2
	ldrh     r2, [r0, #0xa6]          ; 0239D40C b62ad0e1
	lsr      r0, r1, #0x10            ; 0239D410 2108a0e1
	strh     r2, [r7, #0x10]          ; 0239D414 b021c7e1
	ldrh     r2, [r7, #0x1a]          ; 0239D418 ba21d7e1
	mov      r1, #0x20                ; 0239D41C 2010a0e3
	strh     r2, [r7, #0x18]          ; 0239D420 b821c7e1
	bl       WifiHw_0239CA18          ; 0239D424 7bfdffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 0239D428 f843bde8
	bx       lr                       ; 0239D42C 1eff2fe1
	.word    0x0380FFF4          ; 0239D430


Thunk_0239D434::
; Thunk/veneer: forwards control to another routine
; arm at 0x0239D434, 0x8 bytes
; called from 0 known site(s)
	.arm
	mov      r0, #3                   ; 0239D434 0300a0e3
	bx       lr                       ; 0239D438 1eff2fe1


Memcpy_0239D43C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0239D43C, 0x60 bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0239D43C f8402de9
	ldr      r6, [pc, #0x50]          ; 0239D440 50609fe5
	mov      r5, #0                   ; 0239D444 0050a0e3
	ldr      r0, [r6]                 ; 0239D448 000096e5
	mvn      r4, #0                   ; 0239D44C 0040e0e3
	ldr      r7, [r0, #0x1f4]         ; 0239D450 f47190e5
	b        .loc_0239D488            ; 0239D454 0b0000ea
.loc_0239D458:
	ldr      r0, [r0, #0x304]         ; 0239D458 040390e5
	mov      r1, r7                   ; 0239D45C 0710a0e1
	mov      r2, r5                   ; 0239D460 0520a0e1
	bl       #0x33acb00               ; 0239D464 a53d40eb
	cmp      r0, #0                   ; 0239D468 000050e3
	beq      .loc_0239D490            ; 0239D46C 0700000a
	ldr      r0, [r6]                 ; 0239D470 000096e5
	mov      r1, r7                   ; 0239D474 0710a0e1
	add      r0, r0, #0x1f4           ; 0239D478 7d0f80e2
	bl       #0x33a860c               ; 0239D47C 622c40eb
	ldr      r0, [r6]                 ; 0239D480 000096e5
	ldr      r7, [r0, #0x1f4]         ; 0239D484 f47190e5
.loc_0239D488:
	cmp      r7, r4                   ; 0239D488 040057e1
	bne      .loc_0239D458            ; 0239D48C f1ffff1a
.loc_0239D490:
	pop      {r3, r4, r5, r6, r7, lr} ; 0239D490 f840bde8
	bx       lr                       ; 0239D494 1eff2fe1
	.word    0x0380FFF4          ; 0239D498


Sub_0239D49C::
; Leaf function (calls nothing)
; arm at 0x0239D49C, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0239D49C 10009fe5
	mov      r1, #0                   ; 0239D4A0 0010a0e3
	ldr      r0, [r0]                 ; 0239D4A4 000090e5
	add      r0, r0, #0x400           ; 0239D4A8 010b80e2
	strh     r1, [r0, #0x28]          ; 0239D4AC b812c0e1
	bx       lr                       ; 0239D4B0 1eff2fe1
	.word    0x0380FFF4          ; 0239D4B4


WifiHw_0239D4B8::
; General logic (not yet identified)
; arm at 0x0239D4B8, 0x40 bytes, class: wifi_hw
; calls: WifiHw_0239AFB8
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0239D4B8 10402de9
	mov      r2, #1                   ; 0239D4BC 0120a0e3
	strh     r2, [r1, #2]             ; 0239D4C0 b220c1e1
	mov      r4, r0                   ; 0239D4C4 0040a0e1
	ldrh     r0, [r4, #0x10]          ; 0239D4C8 b001d4e1
	cmp      r0, #1                   ; 0239D4CC 010050e3
	movhi    r0, #5                   ; 0239D4D0 0500a083
	bhi      .loc_0239D4F0            ; 0239D4D4 0500008a
	bl       #0x33a8f68               ; 0239D4D8 a22e40eb
	ldrh     r0, [r4, #0x10]          ; 0239D4DC b001d4e1
	cmp      r0, #1                   ; 0239D4E0 010050e3
	bne      .loc_0239D4EC            ; 0239D4E4 0000001a
	bl       WifiHw_0239AFB8          ; 0239D4E8 b2f6ffeb
.loc_0239D4EC:
	mov      r0, #0                   ; 0239D4EC 0000a0e3
.loc_0239D4F0:
	pop      {r4, lr}                 ; 0239D4F0 1040bde8
	bx       lr                       ; 0239D4F4 1eff2fe1


WifiHw_0239D4F8::
; General logic (not yet identified)
; arm at 0x0239D4F8, 0xA8 bytes, class: wifi_hw
; calls: WifiHw_0239AA9C, WifiHw_0239AB38, WifiHw_0239AB0C
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0239D4F8 10402de9
	mov      r2, #9                   ; 0239D4FC 0920a0e3
	strh     r2, [r1, #2]             ; 0239D500 b220c1e1
	mov      r4, r0                   ; 0239D504 0040a0e1
	ldrh     r0, [r4, #0x10]          ; 0239D508 b001d4e1
	cmp      r0, #1                   ; 0239D50C 010050e3
	movhi    r0, #5                   ; 0239D510 0500a083
	bhi      .loc_0239D590            ; 0239D514 1d00008a
	ldrh     r1, [r4, #0x12]          ; 0239D518 b211d4e1
	cmp      r1, #1                   ; 0239D51C 010051e3
	movhi    r0, #5                   ; 0239D520 0500a083
	bhi      .loc_0239D590            ; 0239D524 1900008a
	ldrh     r1, [r4, #0x14]          ; 0239D528 b411d4e1
	cmp      r1, #1                   ; 0239D52C 010051e3
	movhi    r0, #5                   ; 0239D530 0500a083
	bhi      .loc_0239D590            ; 0239D534 1500008a
	bl       WifiHw_0239AA9C          ; 0239D538 57f5ffeb
	ldrh     r0, [r4, #0x10]          ; 0239D53C b001d4e1
	cmp      r0, #1                   ; 0239D540 010050e3
	bne      .loc_0239D57C            ; 0239D544 0c00001a
	ldrh     r0, [r4, #0x12]          ; 0239D548 b201d4e1
	cmp      r0, #1                   ; 0239D54C 010050e3
	bne      .loc_0239D55C            ; 0239D550 0100001a
	ldr      r0, [pc, #0x3c]          ; 0239D554 3c009fe5
	b        .loc_0239D560            ; 0239D558 000000ea
.loc_0239D55C:
	mov      r0, #0                   ; 0239D55C 0000a0e3
.loc_0239D560:
	bl       WifiHw_0239AB38          ; 0239D560 74f5ffeb
	ldr      r0, [pc, #0x30]          ; 0239D564 30009fe5
	ldrh     r1, [r4, #0x14]          ; 0239D568 b411d4e1
	ldr      r0, [r0]                 ; 0239D56C 000090e5
	add      r0, r0, #0x300           ; 0239D570 030c80e2
	strh     r1, [r0, #0x58]          ; 0239D574 b815c0e1
	b        .loc_0239D58C            ; 0239D578 030000ea
.loc_0239D57C:
	mov      r0, #0x8000              ; 0239D57C 0209a0e3
	bl       WifiHw_0239AB38          ; 0239D580 6cf5ffeb
	mov      r0, #2                   ; 0239D584 0200a0e3
	bl       WifiHw_0239AB0C          ; 0239D588 5ff5ffeb
.loc_0239D58C:
	mov      r0, #0                   ; 0239D58C 0000a0e3
.loc_0239D590:
	pop      {r4, lr}                 ; 0239D590 1040bde8
	bx       lr                       ; 0239D594 1eff2fe1
	.word    0x00008001          ; 0239D598
	.word    0x0380FFF4          ; 0239D59C


WifiHw_0239D5A0::
; Contains a loop
; arm at 0x0239D5A0, 0x140 bytes, class: wifi_hw
; calls: WifiRamRead8, Sub_0239B2DC, WifiHw_0239A3D0, WifiHw_0239A438
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0239D5A0 f0412de9
	ldr      r2, [pc, #0x130]         ; 0239D5A4 30219fe5
	mov      r5, r1                   ; 0239D5A8 0150a0e1
	ldr      r3, [r2]                 ; 0239D5AC 003092e5
	ldrh     r2, [r5, #2]             ; 0239D5B0 b220d5e1
	add      r1, r3, #4               ; 0239D5B4 041083e2
	add      r4, r1, #0x400           ; 0239D5B8 014b81e2
	sub      r1, r2, #3               ; 0239D5BC 031042e2
	strh     r1, [r4, #4]             ; 0239D5C0 b410c4e1
	mov      r1, #3                   ; 0239D5C4 0310a0e3
	strh     r1, [r5, #2]             ; 0239D5C8 b210c5e1
	add      r1, r3, #0x300           ; 0239D5CC 031c83e2
	ldrh     r1, [r1, #0x2e]          ; 0239D5D0 be12d1e1
	mov      r6, r0                   ; 0239D5D4 0060a0e1
	cmp      r1, #1                   ; 0239D5D8 010051e3
	cmpne    r1, #3                   ; 0239D5DC 03005113
	cmpne    r1, #2                   ; 0239D5E0 02005113
	movne    r0, #0xb                 ; 0239D5E4 0b00a013
	bne      .loc_0239D6D4            ; 0239D5E8 3900001a
	ldr      r0, [pc, #0xe8]          ; 0239D5EC e8009fe5
	ldr      r0, [r0]                 ; 0239D5F0 000090e5
	add      r0, r0, #0x300           ; 0239D5F4 030c80e2
	ldrh     r0, [r0, #0x4c]          ; 0239D5F8 bc04d0e1
	cmp      r0, #0x20                ; 0239D5FC 200050e3
	movlo    r0, #1                   ; 0239D600 0100a033
	blo      .loc_0239D6D4            ; 0239D604 3200003a
	ldrh     r0, [r6, #0x16]          ; 0239D608 b601d6e1
	cmp      r0, #0x20                ; 0239D60C 200050e3
	movhi    r0, #5                   ; 0239D610 0500a083
	bhi      .loc_0239D6D4            ; 0239D614 2e00008a
	ldrh     r0, [r6, #0x38]          ; 0239D618 b803d6e1
	cmp      r0, #1                   ; 0239D61C 010050e3
	movhi    r0, #5                   ; 0239D620 0500a083
	bhi      .loc_0239D6D4            ; 0239D624 2a00008a
	add      r0, r6, #0x3a            ; 0239D628 3a0086e2
	bl       WifiRamRead8             ; 0239D62C 46f9ffeb
	cmp      r0, #0                   ; 0239D630 000050e3
	moveq    r0, #5                   ; 0239D634 0500a003
	beq      .loc_0239D6D4            ; 0239D638 2500000a
	ldrh     r0, [r6, #0x4a]          ; 0239D63C ba04d6e1
	cmp      r0, #0x3e8               ; 0239D640 fa0f50e3
	movhi    r0, #5                   ; 0239D644 0500a083
	bhi      .loc_0239D6D4            ; 0239D648 2100008a
	cmp      r0, #0xa                 ; 0239D64C 0a0050e3
	movlo    r0, #5                   ; 0239D650 0500a033
	blo      .loc_0239D6D4            ; 0239D654 1e00003a
	ldrh     r0, [r6, #0x4c]          ; 0239D658 bc04d6e1
	cmp      r0, #0x10                ; 0239D65C 100050e3
	movhi    r0, #5                   ; 0239D660 0500a083
	bhi      .loc_0239D6D4            ; 0239D664 1a00008a
	mov      r8, #0                   ; 0239D668 0080a0e3
	add      r7, r6, #0x3a            ; 0239D66C 3a7086e2
	b        .loc_0239D698            ; 0239D670 080000ea
.loc_0239D674:
	add      r0, r7, r8               ; 0239D674 080087e0
	bl       WifiRamRead8             ; 0239D678 33f9ffeb
	cmp      r0, #0                   ; 0239D67C 000050e3
	beq      .loc_0239D6A0            ; 0239D680 0600000a
	bl       Sub_0239B2DC             ; 0239D684 14f7ffeb
	cmp      r0, #0                   ; 0239D688 000050e3
	moveq    r0, #5                   ; 0239D68C 0500a003
	beq      .loc_0239D6D4            ; 0239D690 0f00000a
	add      r8, r8, #1               ; 0239D694 018088e2
.loc_0239D698:
	cmp      r8, #0x10                ; 0239D698 100058e3
	blo      .loc_0239D674            ; 0239D69C f4ffff3a
.loc_0239D6A0:
	add      r0, r6, #0x10            ; 0239D6A0 100086e2
	bl       WifiHw_0239A3D0          ; 0239D6A4 49f3ffeb
	ldrh     r0, [r6, #0x16]          ; 0239D6A8 b601d6e1
	add      r1, r6, #0x18            ; 0239D6AC 181086e2
	bl       WifiHw_0239A438          ; 0239D6B0 60f3ffeb
	str      r6, [r4, #0x18]          ; 0239D6B4 186084e5
	str      r5, [r4, #0x1c]          ; 0239D6B8 1c5084e5
	mov      r2, #0x10                ; 0239D6BC 1020a0e3
	mov      r0, #2                   ; 0239D6C0 0200a0e3
	mov      r1, #0                   ; 0239D6C4 0010a0e3
	strh     r2, [r4]                 ; 0239D6C8 b020c4e1
	bl       #0x33a83f4               ; 0239D6CC 482b40eb
	mov      r0, #0x80                ; 0239D6D0 8000a0e3
.loc_0239D6D4:
	pop      {r4, r5, r6, r7, r8, lr} ; 0239D6D4 f041bde8
	bx       lr                       ; 0239D6D8 1eff2fe1
	.word    0x0380FFF4          ; 0239D6DC


Sub_0239D6E0::
; General logic (not yet identified)
; arm at 0x0239D6E0, 0x1B8 bytes
; calls: Sub_0239B2DC, Sub_023A59F4, WifiHw_0239A0A4, WifiHw_0239A3D0, WifiHw_0239A438, WifiHw_0239A548, WifiHw_0239A770, WifiHw_0239A9DC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0239D6E0 f8402de9
	ldr      r2, [pc, #0x1a4]         ; 0239D6E4 a4219fe5
	mov      r5, r1                   ; 0239D6E8 0150a0e1
	ldr      r3, [r2]                 ; 0239D6EC 003092e5
	mov      r1, #5                   ; 0239D6F0 0510a0e3
	strh     r1, [r5, #2]             ; 0239D6F4 b210c5e1
	add      r1, r3, #0x300           ; 0239D6F8 031c83e2
	ldrh     r2, [r1, #0x2e]          ; 0239D6FC be22d1e1
	add      r1, r3, #4               ; 0239D700 041083e2
	mov      r6, r0                   ; 0239D704 0060a0e1
	cmp      r2, #3                   ; 0239D708 030052e3
	add      r0, r3, #0x344           ; 0239D70C d10f83e2
	cmpne    r2, #2                   ; 0239D710 02005213
	add      r4, r1, #0x400           ; 0239D714 014b81e2
	movne    r0, #0xb                 ; 0239D718 0b00a013
	bne      .loc_0239D888            ; 0239D71C 5900001a
	ldrh     r0, [r0, #8]             ; 0239D720 b800d0e1
	cmp      r0, #0x20                ; 0239D724 200050e3
	movlo    r0, #1                   ; 0239D728 0100a033
	blo      .loc_0239D888            ; 0239D72C 5500003a
	mov      r0, #0x20                ; 0239D730 2000a0e3
	bl       #0x33a9004               ; 0239D734 322e40eb
	ldrh     r0, [r6, #0x18]          ; 0239D738 b801d6e1
	tst      r0, #1                   ; 0239D73C 010010e3
	movne    r0, #5                   ; 0239D740 0500a013
	bne      .loc_0239D888            ; 0239D744 4f00001a
	ldrh     r0, [r6, #0x1e]          ; 0239D748 be01d6e1
	cmp      r0, #0                   ; 0239D74C 000050e3
	moveq    r0, #5                   ; 0239D750 0500a003
	beq      .loc_0239D888            ; 0239D754 4b00000a
	cmp      r0, #0x20                ; 0239D758 200050e3
	movhi    r0, #5                   ; 0239D75C 0500a083
	bhi      .loc_0239D888            ; 0239D760 4800008a
	ldrh     r0, [r6, #0x46]          ; 0239D764 b604d6e1
	cmp      r0, #0xa                 ; 0239D768 0a0050e3
	movlo    r0, #5                   ; 0239D76C 0500a033
	blo      .loc_0239D888            ; 0239D770 4400003a
	cmp      r0, #0x3e8               ; 0239D774 fa0f50e3
	movhi    r0, #5                   ; 0239D778 0500a083
	bhi      .loc_0239D888            ; 0239D77C 4100008a
	ldrh     r0, [r6, #0x48]          ; 0239D780 b804d6e1
	cmp      r0, #0xff                ; 0239D784 ff0050e3
	movhi    r0, #5                   ; 0239D788 0500a083
	bhi      .loc_0239D888            ; 0239D78C 3d00008a
	ldrh     r0, [r6, #0x4a]          ; 0239D790 ba04d6e1
	ldr      r1, [pc, #0xf8]          ; 0239D794 f8109fe5
	tst      r0, r1                   ; 0239D798 010010e1
	movne    r0, #5                   ; 0239D79C 0500a013
	bne      .loc_0239D888            ; 0239D7A0 3800001a
	bl       Sub_0239B2DC             ; 0239D7A4 ccf6ffeb
	cmp      r0, #0                   ; 0239D7A8 000050e3
	moveq    r0, #5                   ; 0239D7AC 0500a003
	beq      .loc_0239D888            ; 0239D7B0 3400000a
	ldrh     r2, [r6, #0x42]          ; 0239D7B4 b224d6e1
	mov      r0, #0x1000              ; 0239D7B8 010aa0e3
	rsb      r0, r0, #0               ; 0239D7BC 000060e2
	tst      r2, r0                   ; 0239D7C0 000012e1
	movne    r0, #5                   ; 0239D7C4 0500a013
	bne      .loc_0239D888            ; 0239D7C8 2e00001a
	ldrh     r1, [r6, #0x44]          ; 0239D7CC b414d6e1
	tst      r1, r0                   ; 0239D7D0 000011e1
	movne    r0, #5                   ; 0239D7D4 0500a013
	bne      .loc_0239D888            ; 0239D7D8 2a00001a
	cmp      r2, #0                   ; 0239D7DC 000052e3
	moveq    r0, #5                   ; 0239D7E0 0500a003
	beq      .loc_0239D888            ; 0239D7E4 2700000a
	orrs     r0, r1, r2               ; 0239D7E8 020091e1
	moveq    r0, #5                   ; 0239D7EC 0500a003
	beq      .loc_0239D888            ; 0239D7F0 2400000a
	ldrh     r0, [r6, #0x10]          ; 0239D7F4 b001d6e1
	cmp      r0, #0x7d0               ; 0239D7F8 7d0e50e3
	movhi    r0, #5                   ; 0239D7FC 0500a083
	bhi      .loc_0239D888            ; 0239D800 2000008a
	mov      r7, #0                   ; 0239D804 0070a0e3
	mov      r0, r7                   ; 0239D808 0700a0e1
	bl       Sub_023A59F4             ; 0239D80C 782000eb
	cmp      r0, #0                   ; 0239D810 000050e3
	movne    r0, #0xe                 ; 0239D814 0e00a013
	bne      .loc_0239D888            ; 0239D818 1a00001a
	ldrh     r0, [r6, #0x40]          ; 0239D81C b004d6e1
	tst      r0, #0x20                ; 0239D820 200010e3
	beq      .loc_0239D830            ; 0239D824 0100000a
	mov      r0, #1                   ; 0239D828 0100a0e3
	b        .loc_0239D834            ; 0239D82C 000000ea
.loc_0239D830:
	mov      r0, r7                   ; 0239D830 0700a0e1
.loc_0239D834:
	bl       WifiHw_0239A0A4          ; 0239D834 1af2ffeb
	add      r0, r6, #0x18            ; 0239D838 180086e2
	bl       WifiHw_0239A3D0          ; 0239D83C e3f2ffeb
	ldrh     r0, [r6, #0x1e]          ; 0239D840 be01d6e1
	add      r1, r6, #0x20            ; 0239D844 201086e2
	bl       WifiHw_0239A438          ; 0239D848 faf2ffeb
	ldrh     r0, [r6, #0x46]          ; 0239D84C b604d6e1
	bl       WifiHw_0239A548          ; 0239D850 3cf3ffeb
	ldrh     r0, [r6, #0x4a]          ; 0239D854 ba04d6e1
	mov      r1, #0                   ; 0239D858 0010a0e3
	bl       WifiHw_0239A770          ; 0239D85C c3f3ffeb
	add      r0, r6, #0x42            ; 0239D860 420086e2
	bl       WifiHw_0239A9DC          ; 0239D864 5cf4ffeb
	str      r6, [r4, #0x18]          ; 0239D868 186084e5
	str      r5, [r4, #0x1c]          ; 0239D86C 1c5084e5
	mov      r2, #0x20                ; 0239D870 2020a0e3
	mov      r0, #2                   ; 0239D874 0200a0e3
	mov      r1, #1                   ; 0239D878 0110a0e3
	strh     r2, [r4]                 ; 0239D87C b020c4e1
	bl       #0x33a83f4               ; 0239D880 db2a40eb
	mov      r0, #0x80                ; 0239D884 8000a0e3
.loc_0239D888:
	pop      {r3, r4, r5, r6, r7, lr} ; 0239D888 f840bde8
	bx       lr                       ; 0239D88C 1eff2fe1
	.word    0x0380FFF4          ; 0239D890
	.word    0x0000FFF0          ; 0239D894


Sub_0239D898::
; General logic (not yet identified)
; arm at 0x0239D898, 0xD0 bytes
; calls: Sub_0239AF1C, Sub_0239E2CC
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0239D898 70402de9
	ldr      r2, [pc, #0xc0]          ; 0239D89C c0209fe5
	mov      r5, r1                   ; 0239D8A0 0150a0e1
	ldr      r3, [r2]                 ; 0239D8A4 003092e5
	mov      r1, #6                   ; 0239D8A8 0610a0e3
	strh     r1, [r5, #2]             ; 0239D8AC b210c5e1
	add      r1, r3, #0x300           ; 0239D8B0 031c83e2
	ldrh     r2, [r1, #0x2e]          ; 0239D8B4 be22d1e1
	add      r1, r3, #4               ; 0239D8B8 041083e2
	mov      r6, r0                   ; 0239D8BC 0060a0e1
	cmp      r2, #3                   ; 0239D8C0 030052e3
	add      r0, r3, #0x344           ; 0239D8C4 d10f83e2
	cmpne    r2, #2                   ; 0239D8C8 02005213
	add      r4, r1, #0x400           ; 0239D8CC 014b81e2
	movne    r0, #0xb                 ; 0239D8D0 0b00a013
	bne      .loc_0239D95C            ; 0239D8D4 2000001a
	ldrh     r0, [r0, #8]             ; 0239D8D8 b800d0e1
	cmp      r0, #0x20                ; 0239D8DC 200050e3
	movlo    r0, #1                   ; 0239D8E0 0100a033
	blo      .loc_0239D95C            ; 0239D8E4 1c00003a
	ldrh     r0, [r6, #0x10]          ; 0239D8E8 b001d6e1
	tst      r0, #1                   ; 0239D8EC 010010e3
	movne    r0, #5                   ; 0239D8F0 0500a013
	bne      .loc_0239D95C            ; 0239D8F4 1800001a
	ldrh     r0, [r6, #0x16]          ; 0239D8F8 b601d6e1
	cmp      r0, #1                   ; 0239D8FC 010050e3
	movhi    r0, #5                   ; 0239D900 0500a083
	bhi      .loc_0239D95C            ; 0239D904 1400008a
	ldrh     r0, [r6, #0x18]          ; 0239D908 b801d6e1
	cmp      r0, #0x7d0               ; 0239D90C 7d0e50e3
	movhi    r0, #5                   ; 0239D910 0500a083
	bhi      .loc_0239D95C            ; 0239D914 1000008a
	cmp      r0, #0xa                 ; 0239D918 0a0050e3
	movlo    r0, #5                   ; 0239D91C 0500a033
	blo      .loc_0239D95C            ; 0239D920 0d00003a
	mov      r0, #0x20                ; 0239D924 2000a0e3
	bl       #0x33a9004               ; 0239D928 b52d40eb
	str      r6, [r4, #0x18]          ; 0239D92C 186084e5
	str      r5, [r4, #0x1c]          ; 0239D930 1c5084e5
	mov      r0, #0x30                ; 0239D934 3000a0e3
	strh     r0, [r4]                 ; 0239D938 b000c4e1
	ldrh     r1, [r6, #0x16]          ; 0239D93C b611d6e1
	add      r0, r5, #8               ; 0239D940 080085e2
	strh     r1, [r5, #0xe]           ; 0239D944 be10c5e1
	ldr      r1, [r4, #0x18]          ; 0239D948 181094e5
	add      r1, r1, #0x10            ; 0239D94C 101081e2
	bl       Sub_0239AF1C             ; 0239D950 71f5ffeb
	bl       Sub_0239E2CC             ; 0239D954 5c0200eb
	mov      r0, #0x80                ; 0239D958 8000a0e3
.loc_0239D95C:
	pop      {r4, r5, r6, lr}         ; 0239D95C 7040bde8
	bx       lr                       ; 0239D960 1eff2fe1
	.word    0x0380FFF4          ; 0239D964


Sub_0239D968::
; General logic (not yet identified)
; arm at 0x0239D968, 0x130 bytes
; calls: Sub_0239AF1C, Sub_023A2BB0, WifiHw_0239C8C4, Sub_023A0C80, WifiHw_023A1B8C, WifiHw_023A1DA0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0239D968 f8402de9
	ldr      r3, [pc, #0x120]         ; 0239D96C 20319fe5
	mov      r6, r1                   ; 0239D970 0160a0e1
	ldr      r2, [r3]                 ; 0239D974 002093e5
	mov      r1, #4                   ; 0239D978 0410a0e3
	strh     r1, [r6, #2]             ; 0239D97C b210c6e1
	ldr      r3, [r3]                 ; 0239D980 003093e5
	add      r1, r2, #4               ; 0239D984 041082e2
	add      r2, r3, #0x300           ; 0239D988 032c83e2
	ldrh     r2, [r2, #0x2e]          ; 0239D98C be22d2e1
	mov      r7, r0                   ; 0239D990 0070a0e1
	cmp      r2, #3                   ; 0239D994 030052e3
	cmpne    r2, #2                   ; 0239D998 02005213
	cmpne    r2, #1                   ; 0239D99C 01005213
	add      r5, r1, #0x400           ; 0239D9A0 015b81e2
	movne    r0, #0xb                 ; 0239D9A4 0b00a013
	bne      .loc_0239DA8C            ; 0239D9A8 3700001a
	add      r0, r3, #0x300           ; 0239D9AC 030c83e2
	ldrh     r0, [r0, #0x4c]          ; 0239D9B0 bc04d0e1
	cmp      r0, #0x30                ; 0239D9B4 300050e3
	movlo    r0, #1                   ; 0239D9B8 0100a033
	blo      .loc_0239DA8C            ; 0239D9BC 3200003a
	add      r0, r2, #0xfe            ; 0239D9C0 fe0082e2
	add      r0, r0, #0xff00          ; 0239D9C4 ff0c80e2
	lsl      r0, r0, #0x10            ; 0239D9C8 0008a0e1
	lsr      r0, r0, #0x10            ; 0239D9CC 2008a0e1
	cmp      r0, #1                   ; 0239D9D0 010050e3
	bhi      .loc_0239D9E8            ; 0239D9D4 0300008a
	ldrh     r0, [r7, #0x10]          ; 0239D9D8 b001d7e1
	tst      r0, #1                   ; 0239D9DC 010010e3
	movne    r0, #5                   ; 0239D9E0 0500a013
	bne      .loc_0239DA8C            ; 0239D9E4 2800001a
.loc_0239D9E8:
	add      r0, r6, #6               ; 0239D9E8 060086e2
	add      r1, r7, #0x10            ; 0239D9EC 101087e2
	bl       Sub_0239AF1C             ; 0239D9F0 49f5ffeb
	ldrh     r1, [r7, #0x16]          ; 0239D9F4 b611d7e1
	add      r0, r6, #6               ; 0239D9F8 060086e2
	mov      r2, #0                   ; 0239D9FC 0020a0e3
	bl       Sub_023A2BB0             ; 0239DA00 6a1400eb
	movs     r4, r0                   ; 0239DA04 0040b0e1
	moveq    r0, #8                   ; 0239DA08 0800a003
	beq      .loc_0239DA8C            ; 0239DA0C 1e00000a
	str      r7, [r5, #0x18]          ; 0239DA10 187085e5
	str      r6, [r5, #0x1c]          ; 0239DA14 1c6085e5
	str      r4, [r5, #4]             ; 0239DA18 044085e5
	mov      r0, #0x41                ; 0239DA1C 4100a0e3
	strh     r0, [r5]                 ; 0239DA20 b000c5e1
	ldrh     r0, [r7, #0x10]          ; 0239DA24 b001d7e1
	tst      r0, #1                   ; 0239DA28 010010e3
	beq      .loc_0239DA78            ; 0239DA2C 1100000a
	ldr      r5, [pc, #0x5c]          ; 0239DA30 5c509fe5
	sub      r1, r4, #0x10            ; 0239DA34 101044e2
	ldr      r0, [r5]                 ; 0239DA38 000095e5
	ldr      r0, [r0, #0x3ec]         ; 0239DA3C ec0390e5
	strh     r0, [r4, #4]             ; 0239DA40 b400c4e1
	ldr      r0, [r5]                 ; 0239DA44 000095e5
	add      r0, r0, #0x188           ; 0239DA48 620f80e2
	bl       WifiHw_0239C8C4          ; 0239DA4C 9cfbffeb
	ldr      r0, [r5]                 ; 0239DA50 000095e5
	add      r0, r0, #0x500           ; 0239DA54 050c80e2
	ldrh     r1, [r0, #0x36]          ; 0239DA58 b613d0e1
	ldrh     r2, [r0, #0x32]          ; 0239DA5C b223d0e1
	mvn      r0, r1                   ; 0239DA60 0100e0e1
	tst      r2, r0                   ; 0239DA64 000012e1
	bne      .loc_0239DA88            ; 0239DA68 0600001a
	mov      r0, #2                   ; 0239DA6C 0200a0e3
	bl       Sub_023A0C80             ; 0239DA70 820c00eb
	b        .loc_0239DA88            ; 0239DA74 030000ea
.loc_0239DA78:
	add      r0, r7, #0x10            ; 0239DA78 100087e2
	bl       WifiHw_023A1B8C          ; 0239DA7C 421000eb
	mov      r0, r4                   ; 0239DA80 0400a0e1
	bl       WifiHw_023A1DA0          ; 0239DA84 c51000eb
.loc_0239DA88:
	mov      r0, #0x80                ; 0239DA88 8000a0e3
.loc_0239DA8C:
	pop      {r3, r4, r5, r6, r7, lr} ; 0239DA8C f840bde8
	bx       lr                       ; 0239DA90 1eff2fe1
	.word    0x0380FFF4          ; 0239DA94

