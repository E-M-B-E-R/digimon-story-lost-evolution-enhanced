; wifi_net/wifi_net_0206CEC4.s  0x0206CEC4-0x02070B64  (wifi_net)
; Nintendo WiFi / networking library code (identified by HTTP/UDP/DWC strings). Categories are heuristic.

	.text


WifiNet_0206CEC4::
; References strings: "dwc_pid" | "numplayers" | "dwc_mtype"
; Contains a loop
; arm at 0x0206CEC4, 0x734 bytes, class: wifi_net
; calls: GameGetContext, OsGetTick, Thunk_0206D5F8, Thunk_02031208, Thunk_020311F8, WifiNet_0206CA50, Sub_02031150, Thunk_020303D8 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0206CEC4 f04f2de9
	sub      sp, sp, #0x3c            ; 0206CEC8 3cd04de2
	ldr      r3, [pc, #0x710]         ; 0206CECC 10379fe5
	mov      sl, r0                   ; 0206CED0 00a0a0e1
	ldr      r0, [r3, #0x14]          ; 0206CED4 140093e5
	mov      sb, r1                   ; 0206CED8 0190a0e1
	add      r0, r0, #1               ; 0206CEDC 010080e2
	str      r0, [r3, #0x14]          ; 0206CEE0 140083e5
	mov      r4, r2                   ; 0206CEE4 0240a0e1
	bl       GameGetContext           ; 0206CEE8 a90700eb
	ldr      r1, [r0, #0x5f4]         ; 0206CEEC f41590e5
	ldr      r0, [r0, #0x5f0]         ; 0206CEF0 f00590e5
	cmp      r1, #0                   ; 0206CEF4 000051e3
	cmpeq    r0, #0                   ; 0206CEF8 00005003
	mov      r6, #0                   ; 0206CEFC 0060a0e3
	beq      .loc_0206CF44            ; 0206CF00 0f00000a
	sub      r0, sb, #4               ; 0206CF04 040049e2
	cmp      r0, #1                   ; 0206CF08 010050e3
	bhi      .loc_0206CF20            ; 0206CF0C 0300008a
	bl       GameGetContext           ; 0206CF10 9f0700eb
	str      r6, [r0, #0x5f0]         ; 0206CF14 f06580e5
	str      r6, [r0, #0x5f4]         ; 0206CF18 f46580e5
	b        .loc_0206CF44            ; 0206CF1C 080000ea
.loc_0206CF20:
	bl       OsGetTick                ; 0206CF20 c566feeb
	mov      r5, r0                   ; 0206CF24 0050a0e1
	mov      r8, r1                   ; 0206CF28 0180a0e1
	bl       GameGetContext           ; 0206CF2C 980700eb
	ldr      r1, [pc, #0x6b0]         ; 0206CF30 b0169fe5
	adds     r2, r5, r1               ; 0206CF34 012095e0
	str      r2, [r0, #0x5f0]         ; 0206CF38 f02580e5
	adc      r1, r8, r6               ; 0206CF3C 0610a8e0
	str      r1, [r0, #0x5f4]         ; 0206CF40 f41580e5
.loc_0206CF44:
	cmp      sb, #0                   ; 0206CF44 000059e3
	beq      .loc_0206CF58            ; 0206CF48 0200000a
	cmp      sb, #4                   ; 0206CF4C 040059e3
	beq      .loc_0206CF64            ; 0206CF50 0300000a
	b        .loc_0206D5CC            ; 0206CF54 9c0100ea
.loc_0206CF58:
	mov      r0, r4                   ; 0206CF58 0400a0e1
	bl       Thunk_0206D5F8           ; 0206CF5C a50100eb
	b        .loc_0206D5CC            ; 0206CF60 990100ea
.loc_0206CF64:
	bl       GameGetContext           ; 0206CF64 8a0700eb
	mov      r8, #0                   ; 0206CF68 0080a0e3
	str      r8, [r0, #0x5f0]         ; 0206CF6C f08580e5
	str      r8, [r0, #0x5f4]         ; 0206CF70 f48580e5
	mov      r0, sl                   ; 0206CF74 0a00a0e1
	bl       Thunk_02031208           ; 0206CF78 a210ffeb
	cmp      r0, #0                   ; 0206CF7C 000050e3
	ble      .loc_0206CFC4            ; 0206CF80 0f0000da
.loc_0206CF84:
	mov      r0, sl                   ; 0206CF84 0a00a0e1
	mov      r1, r8                   ; 0206CF88 0810a0e1
	bl       Thunk_020311F8           ; 0206CF8C 9910ffeb
	mov      r4, r0                   ; 0206CF90 0040a0e1
	bl       WifiNet_0206CA50         ; 0206CF94 adfeffeb
	cmp      r0, #0                   ; 0206CF98 000050e3
	bne      .loc_0206CFB0            ; 0206CF9C 0300001a
	mov      r0, sl                   ; 0206CFA0 0a00a0e1
	mov      r1, r4                   ; 0206CFA4 0410a0e1
	bl       Sub_02031150             ; 0206CFA8 6810ffeb
	sub      r8, r8, #1               ; 0206CFAC 018048e2
.loc_0206CFB0:
	mov      r0, sl                   ; 0206CFB0 0a00a0e1
	add      r8, r8, #1               ; 0206CFB4 018088e2
	bl       Thunk_02031208           ; 0206CFB8 9210ffeb
	cmp      r8, r0                   ; 0206CFBC 000058e1
	blt      .loc_0206CF84            ; 0206CFC0 efffffba
.loc_0206CFC4:
	bl       GameGetContext           ; 0206CFC4 720700eb
	ldr      r0, [r0, #0x61c]         ; 0206CFC8 1c0690e5
	cmp      r0, #0xc                 ; 0206CFCC 0c0050e3
	bgt      .loc_0206CFF8            ; 0206CFD0 080000ca
	bge      .loc_0206D3E0            ; 0206CFD4 010100aa
	cmp      r0, #4                   ; 0206CFD8 040050e3
	bgt      .loc_0206D5CC            ; 0206CFDC 7a0100ca
	cmp      r0, #2                   ; 0206CFE0 020050e3
	blt      .loc_0206D5CC            ; 0206CFE4 780100ba
	beq      .loc_0206D190            ; 0206CFE8 6800000a
	cmp      r0, #4                   ; 0206CFEC 040050e3
	beq      .loc_0206D290            ; 0206CFF0 a600000a
	b        .loc_0206D5CC            ; 0206CFF4 740100ea
.loc_0206CFF8:
	cmp      r0, #0x16                ; 0206CFF8 160050e3
	bne      .loc_0206D5CC            ; 0206CFFC 7201001a
	mov      r0, sl                   ; 0206D000 0a00a0e1
	mov      r5, #0                   ; 0206D004 0050a0e3
	bl       Thunk_02031208           ; 0206D008 7e10ffeb
	cmp      r0, #0                   ; 0206D00C 000050e3
	ble      .loc_0206D098            ; 0206D010 200000da
.loc_0206D014:
	mov      r0, sl                   ; 0206D014 0a00a0e1
	mov      r1, r5                   ; 0206D018 0510a0e1
	bl       Thunk_020311F8           ; 0206D01C 7510ffeb
	mov      r4, r0                   ; 0206D020 0040a0e1
	bl       GameGetContext           ; 0206D024 5a0700eb
	ldr      r0, [r0, #0x5d8]         ; 0206D028 d80590e5
	cmp      r0, #0                   ; 0206D02C 000050e3
	beq      .loc_0206D084            ; 0206D030 1300000a
	bl       GameGetContext           ; 0206D034 560700eb
	mov      r6, r0                   ; 0206D038 0060a0e1
	mov      r0, r4                   ; 0206D03C 0400a0e1
	bl       Thunk_020303D8           ; 0206D040 e40cffeb
	ldr      r1, [r6, #0x5d8]         ; 0206D044 d81596e5
	cmp      r1, r0                   ; 0206D048 000051e1
	bne      .loc_0206D084            ; 0206D04C 0c00001a
	bl       GameGetContext           ; 0206D050 4f0700eb
	add      r0, r0, #0x500           ; 0206D054 050c80e2
	ldrh     r0, [r0, #0xd4]          ; 0206D058 b40dd0e1
	cmp      r0, #0                   ; 0206D05C 000050e3
	beq      .loc_0206D084            ; 0206D060 0700000a
	bl       GameGetContext           ; 0206D064 4a0700eb
	mov      r6, r0                   ; 0206D068 0060a0e1
	mov      r0, r4                   ; 0206D06C 0400a0e1
	bl       Sub_020303E0             ; 0206D070 da0cffeb
	add      r1, r6, #0x500           ; 0206D074 051c86e2
	ldrh     r1, [r1, #0xd4]          ; 0206D078 b41dd1e1
	cmp      r1, r0                   ; 0206D07C 000051e1
	beq      .loc_0206D098            ; 0206D080 0400000a
.loc_0206D084:
	mov      r0, sl                   ; 0206D084 0a00a0e1
	add      r5, r5, #1               ; 0206D088 015085e2
	bl       Thunk_02031208           ; 0206D08C 5d10ffeb
	cmp      r5, r0                   ; 0206D090 000055e1
	blt      .loc_0206D014            ; 0206D094 deffffba
.loc_0206D098:
	mov      r0, sl                   ; 0206D098 0a00a0e1
	bl       Thunk_02031208           ; 0206D09C 5910ffeb
	cmp      r5, r0                   ; 0206D0A0 000055e1
	bge      .loc_0206D18C            ; 0206D0A4 380000aa
	add      r5, sp, #0x14            ; 0206D0A8 14508de2
	mov      r1, #0                   ; 0206D0AC 0010a0e3
	mov      r0, r5                   ; 0206D0B0 0500a0e1
	mov      r2, #0x28                ; 0206D0B4 2820a0e3
	bl       MiCpuFill8               ; 0206D0B8 b26bfeeb
	bl       GameGetContext           ; 0206D0BC 340700eb
	ldr      r1, [r0, #0x678]         ; 0206D0C0 781690e5
	mov      r0, #0xff                ; 0206D0C4 ff00a0e3
	str      r1, [sp, #0x14]          ; 0206D0C8 14108de5
	strb     r0, [sp, #0x2a]          ; 0206D0CC 2a00cde5
	bl       GameGetContext           ; 0206D0D0 2f0700eb
	ldr      r0, [r0, #0x5d8]         ; 0206D0D4 d80590e5
	str      r0, [sp, #0x18]          ; 0206D0D8 18008de5
	bl       GameGetContext           ; 0206D0DC 2c0700eb
	add      r0, r0, #0x500           ; 0206D0E0 050c80e2
	ldrh     r1, [r0, #0xd4]          ; 0206D0E4 b41dd0e1
	mov      r0, r4                   ; 0206D0E8 0400a0e1
	strh     r1, [sp, #0x20]          ; 0206D0EC b012cde1
	bl       Thunk_02030424           ; 0206D0F0 cb0cffeb
	str      r0, [sp, #0x1c]          ; 0206D0F4 1c008de5
	mov      r0, r4                   ; 0206D0F8 0400a0e1
	bl       Sub_0203042C             ; 0206D0FC ca0cffeb
	strh     r0, [sp, #0x22]          ; 0206D100 b202cde1
	mov      r0, r4                   ; 0206D104 0400a0e1
	bl       Sub_0203040C             ; 0206D108 bf0cffeb
	strb     r0, [sp, #0x2b]          ; 0206D10C 2b00cde5
	bl       GameGetContext           ; 0206D110 1f0700eb
	add      r0, r0, #0x3bc           ; 0206D114 ef0f80e2
	add      r0, r0, #0x400           ; 0206D118 010b80e2
	add      r1, sp, #0x38            ; 0206D11C 38108de2
	mov      r2, #4                   ; 0206D120 0420a0e3
	bl       MiCpuCopy8               ; 0206D124 f56bfeeb
	bl       GameGetContext           ; 0206D128 190700eb
	ldrb     r0, [r0, #0x15]          ; 0206D12C 1500d0e5
	cmp      r0, #0                   ; 0206D130 000050e3
	bne      .loc_0206D148            ; 0206D134 0300001a
.loc_0206D138:
	mov      r0, r5                   ; 0206D138 0500a0e1
	bl       Sub_0206EEA4             ; 0206D13C 580700eb
	bl       Sub_0206E8FC             ; 0206D140 ed0500eb
	b        .loc_0206D5CC            ; 0206D144 200100ea
.loc_0206D148:
	bl       GameGetContext           ; 0206D148 110700eb
	ldrb     r0, [r0, #0x15]          ; 0206D14C 1500d0e5
	cmp      r0, #1                   ; 0206D150 010050e3
	bne      .loc_0206D15C            ; 0206D154 0000001a
	b        .loc_0206D138            ; 0206D158 f6ffffea
.loc_0206D15C:
	bl       GameGetContext           ; 0206D15C 0c0700eb
	ldrb     r0, [r0, #0x15]          ; 0206D160 1500d0e5
	cmp      r0, #2                   ; 0206D164 020050e3
	bne      .loc_0206D178            ; 0206D168 0200001a
	bl       Sub_0206F2CC             ; 0206D16C 560800eb
	strb     r0, [sp, #0x2a]          ; 0206D170 2a00cde5
	b        .loc_0206D138            ; 0206D174 efffffea
.loc_0206D178:
	bl       GameGetContext           ; 0206D178 050700eb
	ldrb     r0, [r0, #0x15]          ; 0206D17C 1500d0e5
	cmp      r0, #3                   ; 0206D180 030050e3
	bne      .loc_0206D5CC            ; 0206D184 1001001a
	b        .loc_0206D138            ; 0206D188 eaffffea
.loc_0206D18C:
	b        .loc_0206D5A8            ; 0206D18C 050100ea
.loc_0206D190:
	mov      r0, #1                   ; 0206D190 0100a0e3
	bl       WifiNet_0206D5FC         ; 0206D194 180100eb
	bl       WifiNet_0206D79C         ; 0206D198 7f0100eb
	mov      r0, sl                   ; 0206D19C 0a00a0e1
	bl       Thunk_02031208           ; 0206D1A0 1810ffeb
	cmp      r0, #0                   ; 0206D1A4 000050e3
	beq      .loc_0206D264            ; 0206D1A8 2d00000a
	mov      r0, sl                   ; 0206D1AC 0a00a0e1
	mov      r1, r6                   ; 0206D1B0 0610a0e1
	bl       Thunk_020311F8           ; 0206D1B4 0f10ffeb
	mov      r4, r0                   ; 0206D1B8 0040a0e1
	bl       Sub_0206F394             ; 0206D1BC 740800eb
	bl       GameGetContext           ; 0206D1C0 f30600eb
	mov      r5, r0                   ; 0206D1C4 0050a0e1
	; string "dwc_pid"
	ldr      r1, [pc, #0x41c]         ; 0206D1C8 1c149fe5
	mov      r0, r4                   ; 0206D1CC 0400a0e1
	mov      r2, r6                   ; 0206D1D0 0620a0e1
	bl       Sub_0203030C             ; 0206D1D4 4c0cffeb
	str      r0, [r5, #0x554]         ; 0206D1D8 540585e5
	bl       GameGetContext           ; 0206D1DC ec0600eb
	mov      r1, #0xff                ; 0206D1E0 ff10a0e3
	strb     r1, [r0, #0x56a]         ; 0206D1E4 6a15c0e5
	bl       GameGetContext           ; 0206D1E8 e90600eb
	mov      r5, r0                   ; 0206D1EC 0050a0e1
	mov      r0, r4                   ; 0206D1F0 0400a0e1
	bl       Thunk_020303D8           ; 0206D1F4 770cffeb
	str      r0, [r5, #0x558]         ; 0206D1F8 580585e5
	bl       GameGetContext           ; 0206D1FC e40600eb
	mov      r5, r0                   ; 0206D200 0050a0e1
	mov      r0, r4                   ; 0206D204 0400a0e1
	bl       Sub_020303E0             ; 0206D208 740cffeb
	add      r1, r5, #0x500           ; 0206D20C 051c85e2
	strh     r0, [r1, #0x60]          ; 0206D210 b006c1e1
	bl       GameGetContext           ; 0206D214 de0600eb
	mov      r5, r0                   ; 0206D218 0050a0e1
	mov      r0, r4                   ; 0206D21C 0400a0e1
	bl       Thunk_02030424           ; 0206D220 7f0cffeb
	str      r0, [r5, #0x55c]         ; 0206D224 5c0585e5
	bl       GameGetContext           ; 0206D228 d90600eb
	mov      r5, r0                   ; 0206D22C 0050a0e1
	mov      r0, r4                   ; 0206D230 0400a0e1
	bl       Sub_0203042C             ; 0206D234 7c0cffeb
	add      r1, r5, #0x500           ; 0206D238 051c85e2
	strh     r0, [r1, #0x62]          ; 0206D23C b206c1e1
	bl       GameGetContext           ; 0206D240 d30600eb
	mov      r5, r0                   ; 0206D244 0050a0e1
	mov      r0, r4                   ; 0206D248 0400a0e1
	bl       Sub_0203040C             ; 0206D24C 6e0cffeb
	strb     r0, [r5, #0x56b]         ; 0206D250 6b05c5e5
	bl       GameGetContext           ; 0206D254 ce0600eb
	ldr      r0, [r0, #0x554]         ; 0206D258 540590e5
	bl       Sub_0206E4F0             ; 0206D25C a30400eb
	b        .loc_0206D5CC            ; 0206D260 d90000ea
.loc_0206D264:
	bl       GameGetContext           ; 0206D264 ca0600eb
	mov      r1, #2                   ; 0206D268 0210a0e3
	str      r1, [r0, #0x5e4]         ; 0206D26C e41580e5
	bl       OsGetTick                ; 0206D270 f165feeb
	mov      r4, r0                   ; 0206D274 0040a0e1
	mov      r5, r1                   ; 0206D278 0150a0e1
	bl       GameGetContext           ; 0206D27C c40600eb
	str      r4, [r0, #0x5e8]         ; 0206D280 e84580e5
	str      r5, [r0, #0x5ec]         ; 0206D284 ec5580e5
	bl       Sub_0206F394             ; 0206D288 410800eb
	b        .loc_0206D5CC            ; 0206D28C ce0000ea
.loc_0206D290:
	mov      r0, sl                   ; 0206D290 0a00a0e1
	bl       Thunk_02031208           ; 0206D294 db0fffeb
	cmp      r0, #0                   ; 0206D298 000050e3
	beq      .loc_0206D304            ; 0206D29C 1800000a
.loc_0206D2A0:
	mov      r0, sl                   ; 0206D2A0 0a00a0e1
	mov      r1, r6                   ; 0206D2A4 0610a0e1
	bl       Thunk_020311F8           ; 0206D2A8 d20fffeb
	mov      r4, r0                   ; 0206D2AC 0040a0e1
	bl       Thunk_020303D8           ; 0206D2B0 480cffeb
	mov      r5, r0                   ; 0206D2B4 0050a0e1
	bl       GameGetContext           ; 0206D2B8 b50600eb
	ldr      r0, [r0, #0x558]         ; 0206D2BC 580590e5
	cmp      r5, r0                   ; 0206D2C0 000055e1
	bne      .loc_0206D2E8            ; 0206D2C4 0700001a
	mov      r0, r4                   ; 0206D2C8 0400a0e1
	bl       Sub_020303E0             ; 0206D2CC 430cffeb
	mov      r5, r0                   ; 0206D2D0 0050a0e1
	bl       GameGetContext           ; 0206D2D4 ae0600eb
	add      r0, r0, #0x500           ; 0206D2D8 050c80e2
	ldrh     r0, [r0, #0x60]          ; 0206D2DC b006d0e1
	cmp      r5, r0                   ; 0206D2E0 000055e1
	beq      .loc_0206D304            ; 0206D2E4 0600000a
.loc_0206D2E8:
	mov      r0, sl                   ; 0206D2E8 0a00a0e1
	mov      r1, r4                   ; 0206D2EC 0410a0e1
	bl       Sub_02031150             ; 0206D2F0 960fffeb
	mov      r0, sl                   ; 0206D2F4 0a00a0e1
	bl       Thunk_02031208           ; 0206D2F8 c20fffeb
	cmp      r0, #0                   ; 0206D2FC 000050e3
	bne      .loc_0206D2A0            ; 0206D300 e6ffff1a
.loc_0206D304:
	mov      r0, sl                   ; 0206D304 0a00a0e1
	bl       Thunk_02031208           ; 0206D308 be0fffeb
	cmp      r0, #0                   ; 0206D30C 000050e3
	beq      .loc_0206D3DC            ; 0206D310 3100000a
	mov      r0, sl                   ; 0206D314 0a00a0e1
	mov      r1, r6                   ; 0206D318 0610a0e1
	bl       Thunk_020311F8           ; 0206D31C b50fffeb
	; string "dwc_pid"
	ldr      r1, [pc, #0x2c4]         ; 0206D320 c4129fe5
	mov      r2, r6                   ; 0206D324 0620a0e1
	bl       Sub_0203030C             ; 0206D328 f70bffeb
	mov      r4, r0                   ; 0206D32C 0040a0e1
	bl       GameGetContext           ; 0206D330 970600eb
	ldrb     r0, [r0, #0x15]          ; 0206D334 1500d0e5
	cmp      r0, #1                   ; 0206D338 010050e3
	bne      .loc_0206D3A8            ; 0206D33C 1900001a
	bl       GameGetContext           ; 0206D340 930600eb
	bl       GameGetContext           ; 0206D344 920600eb
	ldr      r0, [r0, #0x67c]         ; 0206D348 7c0690e5
	cmp      r4, r0                   ; 0206D34C 000054e1
	bne      .loc_0206D364            ; 0206D350 0300001a
	mov      r0, r6                   ; 0206D354 0600a0e1
	bl       WifiNet_0206D5FC         ; 0206D358 a70000eb
	cmp      r0, #0                   ; 0206D35C 000050e3
	bne      .loc_0206D3A8            ; 0206D360 1000001a
.loc_0206D364:
	bl       GameGetContext           ; 0206D364 8a0600eb
	ldr      r0, [r0, #0x67c]         ; 0206D368 7c0690e5
	bl       Sub_0206ADD0             ; 0206D36C 97f6ffeb
	bl       Sub_0206A80C             ; 0206D370 25f5ffeb
	cmp      r0, #0                   ; 0206D374 000050e3
	bne      .loc_0206D5CC            ; 0206D378 9300001a
	mov      r0, #3                   ; 0206D37C 0300a0e3
	bl       GameSetScene             ; 0206D380 870600eb
	bl       Sub_0206F394             ; 0206D384 020800eb
	bl       GameGetContext           ; 0206D388 810600eb
	mov      r1, r0                   ; 0206D38C 0010a0e1
	mov      r0, #0                   ; 0206D390 0000a0e3
	ldr      r2, [r1, #0x67c]         ; 0206D394 7c2691e5
	mov      r1, r0                   ; 0206D398 0010a0e1
	bl       Sub_0206AA70             ; 0206D39C b3f5ffeb
	bl       Sub_0206A80C             ; 0206D3A0 19f5ffeb
	b        .loc_0206D5CC            ; 0206D3A4 880000ea
.loc_0206D3A8:
	mov      r0, #5                   ; 0206D3A8 0500a0e3
	bl       GameSetScene             ; 0206D3AC 7c0600eb
	mov      r0, sl                   ; 0206D3B0 0a00a0e1
	mov      r1, r6                   ; 0206D3B4 0610a0e1
	bl       Thunk_020311F8           ; 0206D3B8 8e0fffeb
	bl       GameGetContext           ; 0206D3BC 740600eb
	add      r2, r0, #0x154           ; 0206D3C0 552f80e2
	mov      r0, r6                   ; 0206D3C4 0600a0e1
	mov      r1, r6                   ; 0206D3C8 0610a0e1
	add      r2, r2, #0x400           ; 0206D3CC 012b82e2
	bl       Sub_02068AAC             ; 0206D3D0 b5edffeb
	bl       Sub_0206CD64             ; 0206D3D4 62feffeb
	b        .loc_0206D5CC            ; 0206D3D8 7b0000ea
.loc_0206D3DC:
	b        .loc_0206D5A8            ; 0206D3DC 710000ea
.loc_0206D3E0:
	mov      r0, sl                   ; 0206D3E0 0a00a0e1
	bl       Thunk_02031208           ; 0206D3E4 870fffeb
	movs     r6, r0                   ; 0206D3E8 0060b0e1
	beq      .loc_0206D5A8            ; 0206D3EC 6d00000a
	cmp      r6, #1                   ; 0206D3F0 010056e3
	ble      .loc_0206D448            ; 0206D3F4 130000da
	cmp      r6, #0                   ; 0206D3F8 000056e3
	mvn      sb, #0                   ; 0206D3FC 0090e0e3
	mov      r8, #0                   ; 0206D400 0080a0e3
	ble      .loc_0206D458            ; 0206D404 130000da
	; string "numplayers"
	ldr      fp, [pc, #0x1e0]         ; 0206D408 e0b19fe5
	mov      r4, sb                   ; 0206D40C 0940a0e1
.loc_0206D410:
	mov      r0, sl                   ; 0206D410 0a00a0e1
	mov      r1, r8                   ; 0206D414 0810a0e1
	bl       Thunk_020311F8           ; 0206D418 760fffeb
	mov      r1, fp                   ; 0206D41C 0b10a0e1
	mov      r2, r4                   ; 0206D420 0420a0e1
	mov      r5, r0                   ; 0206D424 0050a0e1
	bl       Sub_0203030C             ; 0206D428 b70bffeb
	cmp      sb, r0                   ; 0206D42C 000059e1
	add      r8, r8, #1               ; 0206D430 018088e2
	movlt    r7, r5                   ; 0206D434 0570a0b1
	movlt    sb, r0                   ; 0206D438 0090a0b1
	cmp      r8, r6                   ; 0206D43C 060058e1
	blt      .loc_0206D410            ; 0206D440 f2ffffba
	b        .loc_0206D458            ; 0206D444 030000ea
.loc_0206D448:
	mov      r0, sl                   ; 0206D448 0a00a0e1
	mov      r1, #0                   ; 0206D44C 0010a0e3
	bl       Thunk_020311F8           ; 0206D450 680fffeb
	mov      r7, r0                   ; 0206D454 0070a0e1
.loc_0206D458:
	bl       Sub_0206F394             ; 0206D458 cd0700eb
	bl       GameGetContext           ; 0206D45C 4c0600eb
	; string "dwc_pid"
	ldr      r6, [pc, #0x184]         ; 0206D460 84619fe5
	mov      r5, #0                   ; 0206D464 0050a0e3
	mov      r4, r0                   ; 0206D468 0040a0e1
	mov      r0, r7                   ; 0206D46C 0700a0e1
	mov      r1, r6                   ; 0206D470 0610a0e1
	mov      r2, r5                   ; 0206D474 0520a0e1
	bl       Sub_0203030C             ; 0206D478 a30bffeb
	str      r0, [r4, #0x554]         ; 0206D47C 540584e5
	bl       GameGetContext           ; 0206D480 430600eb
	mov      r4, #0xff                ; 0206D484 ff40a0e3
	strb     r4, [r0, #0x56a]         ; 0206D488 6a45c0e5
	bl       GameGetContext           ; 0206D48C 400600eb
	mov      r8, r0                   ; 0206D490 0080a0e1
	mov      r0, r7                   ; 0206D494 0700a0e1
	bl       Thunk_020303D8           ; 0206D498 ce0bffeb
	str      r0, [r8, #0x558]         ; 0206D49C 580588e5
	bl       GameGetContext           ; 0206D4A0 3b0600eb
	mov      r8, r0                   ; 0206D4A4 0080a0e1
	mov      r0, r7                   ; 0206D4A8 0700a0e1
	bl       Sub_020303E0             ; 0206D4AC cb0bffeb
	add      r1, r8, #0x500           ; 0206D4B0 051c88e2
	strh     r0, [r1, #0x60]          ; 0206D4B4 b006c1e1
	bl       GameGetContext           ; 0206D4B8 350600eb
	mov      r8, r0                   ; 0206D4BC 0080a0e1
	mov      r0, r7                   ; 0206D4C0 0700a0e1
	bl       Thunk_02030424           ; 0206D4C4 d60bffeb
	str      r0, [r8, #0x55c]         ; 0206D4C8 5c0588e5
	bl       GameGetContext           ; 0206D4CC 300600eb
	mov      r8, r0                   ; 0206D4D0 0080a0e1
	mov      r0, r7                   ; 0206D4D4 0700a0e1
	bl       Sub_0203042C             ; 0206D4D8 d30bffeb
	add      r1, r8, #0x500           ; 0206D4DC 051c88e2
	strh     r0, [r1, #0x62]          ; 0206D4E0 b206c1e1
	bl       GameGetContext           ; 0206D4E4 2a0600eb
	mov      r8, r0                   ; 0206D4E8 0080a0e1
	mov      r0, r7                   ; 0206D4EC 0700a0e1
	bl       Sub_0203040C             ; 0206D4F0 c50bffeb
	strb     r0, [r8, #0x56b]         ; 0206D4F4 6b05c8e5
	bl       GameGetContext           ; 0206D4F8 250600eb
	sub      r2, r4, #0x100           ; 0206D4FC 012c44e2
	mov      r4, r0                   ; 0206D500 0040a0e1
	mov      r0, r7                   ; 0206D504 0700a0e1
	; string "dwc_mtype"
	ldr      r1, [pc, #0xe4]          ; 0206D508 e4109fe5
	bl       Sub_0203030C             ; 0206D50C 7e0bffeb
	strb     r0, [r4, #0x15]          ; 0206D510 1500c4e5
	bl       Sub_0206F6B8             ; 0206D514 670800eb
	mov      r1, r6                   ; 0206D518 0610a0e1
	mov      r2, r5                   ; 0206D51C 0520a0e1
	mov      fp, r0                   ; 0206D520 00b0a0e1
	mov      r0, r7                   ; 0206D524 0700a0e1
	bl       Sub_0203030C             ; 0206D528 770bffeb
	mov      sl, r0                   ; 0206D52C 00a0a0e1
	bl       GameGetContext           ; 0206D530 170600eb
	mov      sb, r0                   ; 0206D534 0090a0e1
	bl       GameGetContext           ; 0206D538 150600eb
	mov      r8, r0                   ; 0206D53C 0080a0e1
	bl       GameGetContext           ; 0206D540 130600eb
	mov      r7, r0                   ; 0206D544 0070a0e1
	bl       GameGetContext           ; 0206D548 110600eb
	mov      r6, r0                   ; 0206D54C 0060a0e1
	bl       GameGetContext           ; 0206D550 0f0600eb
	mov      r5, r0                   ; 0206D554 0050a0e1
	bl       GameGetContext           ; 0206D558 0d0600eb
	mov      r4, r0                   ; 0206D55C 0040a0e1
	bl       GameGetContext           ; 0206D560 0b0600eb
	ldr      r2, [r7, #0x778]         ; 0206D564 782797e5
	add      r1, r4, #0x3bc           ; 0206D568 ef1f84e2
	str      r2, [sp]                 ; 0206D56C 00208de5
	ldr      r3, [r6, #0x77c]         ; 0206D570 7c3796e5
	add      r2, r1, #0x400           ; 0206D574 012b81e2
	str      r3, [sp, #4]             ; 0206D578 04308de5
	ldr      r3, [r5, #0x7b8]         ; 0206D57C b83795e5
	mov      r1, sl                   ; 0206D580 0a10a0e1
	str      r3, [sp, #8]             ; 0206D584 08308de5
	str      r2, [sp, #0xc]           ; 0206D588 0c208de5
	ldr      r2, [r0, #0x7c0]         ; 0206D58C c02790e5
	mov      r0, fp                   ; 0206D590 0b00a0e1
	str      r2, [sp, #0x10]          ; 0206D594 10208de5
	ldr      r2, [sb, #0x770]         ; 0206D598 702799e5
	ldr      r3, [r8, #0x774]         ; 0206D59C 743798e5
	bl       Sub_02066114             ; 0206D5A0 dbe2ffeb
	b        .loc_0206D5CC            ; 0206D5A4 080000ea
.loc_0206D5A8:
	bl       GameGetContext           ; 0206D5A8 f90500eb
	mov      r1, #2                   ; 0206D5AC 0210a0e3
	str      r1, [r0, #0x5e4]         ; 0206D5B0 e41580e5
	bl       OsGetTick                ; 0206D5B4 2065feeb
	mov      r4, r0                   ; 0206D5B8 0040a0e1
	mov      r5, r1                   ; 0206D5BC 0150a0e1
	bl       GameGetContext           ; 0206D5C0 f30500eb
	str      r4, [r0, #0x5e8]         ; 0206D5C4 e84580e5
	str      r5, [r0, #0x5ec]         ; 0206D5C8 ec5580e5
.loc_0206D5CC:
	ldr      r0, [pc, #0x10]          ; 0206D5CC 10009fe5
	ldr      r1, [r0, #0x14]          ; 0206D5D0 141090e5
	sub      r1, r1, #1               ; 0206D5D4 011041e2
	str      r1, [r0, #0x14]          ; 0206D5D8 141080e5
	add      sp, sp, #0x3c            ; 0206D5DC 3cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206D5E0 f08fbde8
	.word    0x02169110          ; 0206D5E4
	.word    0x00EFB5F7          ; 0206D5E8
	; ptr to string "dwc_pid"
	.word    0x021514C8          ; 0206D5EC
	; ptr to string "numplayers"
	.word    0x021515C8          ; 0206D5F0
	; ptr to string "dwc_mtype"
	.word    0x02151594          ; 0206D5F4


Thunk_0206D5F8::
; Thunk/veneer: forwards control to another routine
; arm at 0x0206D5F8, 0x4 bytes, class: wifi_net
; called from 1 known site(s)
	.arm
	bx       lr                       ; 0206D5F8 1eff2fe1


WifiNet_0206D5FC::
; References strings: "dwc_pid" | "dwc_eval"
; Contains a loop
; arm at 0x0206D5FC, 0x1A0 bytes, class: wifi_net
; calls: GameGetContext, Thunk_02031208, Thunk_020311F8, Sub_0203030C, Sub_0206F204, Sub_02031150, Timer_020615C8, Sub_02030270 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0206D5FC f84f2de9
	mov      r4, #0                   ; 0206D600 0040a0e3
	str      r0, [sp]                 ; 0206D604 00008de5
	mov      r5, r4                   ; 0206D608 0450a0e1
	bl       GameGetContext           ; 0206D60C e00500eb
	ldr      r0, [r0, #0x5e0]         ; 0206D610 e00590e5
	bl       Thunk_02031208           ; 0206D614 fb0effeb
	cmp      r0, #0                   ; 0206D618 000050e3
	ble      .loc_0206D730            ; 0206D61C 430000da
	; string "dwc_pid"
	ldr      fp, [pc, #0x168]         ; 0206D620 68b19fe5
	ldr      r8, [pc, #0x168]         ; 0206D624 68819fe5
	; string "dwc_eval"
	ldr      r7, [pc, #0x168]         ; 0206D628 68719fe5
	mov      sl, r4                   ; 0206D62C 04a0a0e1
.loc_0206D630:
	bl       GameGetContext           ; 0206D630 d70500eb
	ldr      r0, [r0, #0x5e0]         ; 0206D634 e00590e5
	mov      r1, r5                   ; 0206D638 0510a0e1
	bl       Thunk_020311F8           ; 0206D63C ed0effeb
	mov      r6, r0                   ; 0206D640 0060a0e1
	bl       GameGetContext           ; 0206D644 d20500eb
	ldrb     r0, [r0, #0x15]          ; 0206D648 1500d0e5
	cmp      r0, #0                   ; 0206D64C 000050e3
	bne      .loc_0206D694            ; 0206D650 0f00001a
	mov      r0, r6                   ; 0206D654 0600a0e1
	mov      r1, fp                   ; 0206D658 0b10a0e1
	mov      r2, sl                   ; 0206D65C 0a20a0e1
	bl       Sub_0203030C             ; 0206D660 290bffeb
	mov      sb, sl                   ; 0206D664 0a90a0e1
	bl       Sub_0206F204             ; 0206D668 e50600eb
	cmp      r0, #0                   ; 0206D66C 000050e3
	beq      .loc_0206D68C            ; 0206D670 0500000a
	bl       GameGetContext           ; 0206D674 c60500eb
	ldr      r0, [r0, #0x5e0]         ; 0206D678 e00590e5
	mov      r1, r6                   ; 0206D67C 0610a0e1
	bl       Sub_02031150             ; 0206D680 b20effeb
	sub      r5, r5, #1               ; 0206D684 015045e2
	mov      sb, #1                   ; 0206D688 0190a0e3
.loc_0206D68C:
	cmp      sb, #0                   ; 0206D68C 000059e3
	bne      .loc_0206D718            ; 0206D690 2000001a
.loc_0206D694:
	bl       GameGetContext           ; 0206D694 be0500eb
	ldr      r0, [r0, #0x780]         ; 0206D698 800790e5
	cmp      r0, #0                   ; 0206D69C 000050e3
	beq      .loc_0206D700            ; 0206D6A0 1600000a
	bl       GameGetContext           ; 0206D6A4 ba0500eb
	mov      sb, r0                   ; 0206D6A8 0090a0e1
	bl       GameGetContext           ; 0206D6AC b80500eb
	ldr      r1, [r0, #0x784]         ; 0206D6B0 841790e5
	ldr      r2, [sb, #0x780]         ; 0206D6B4 802799e5
	mov      r0, r5                   ; 0206D6B8 0500a0e1
	blx      r2                       ; 0206D6BC 32ff2fe1
	mov      sb, r0                   ; 0206D6C0 0090a0e1
	cmp      sb, #0                   ; 0206D6C4 000059e3
	ble      .loc_0206D6E4            ; 0206D6C8 050000da
	cmp      sb, r8                   ; 0206D6CC 080059e1
	movgt    sb, r8                   ; 0206D6D0 0890a0c1
	mov      r0, #0x100               ; 0206D6D4 010ca0e3
	bl       Timer_020615C8           ; 0206D6D8 bacfffeb
	orr      r2, r0, sb, lsl #8       ; 0206D6DC 092480e1
	b        .loc_0206D70C            ; 0206D6E0 090000ea
.loc_0206D6E4:
	bl       GameGetContext           ; 0206D6E4 aa0500eb
	ldr      r0, [r0, #0x5e0]         ; 0206D6E8 e00590e5
	mov      r1, r6                   ; 0206D6EC 0610a0e1
	bl       Sub_02031150             ; 0206D6F0 960effeb
	mov      r4, #1                   ; 0206D6F4 0140a0e3
	sub      r5, r5, #1               ; 0206D6F8 015045e2
	b        .loc_0206D718            ; 0206D6FC 050000ea
.loc_0206D700:
	mov      r0, #0x80                ; 0206D700 8000a0e3
	bl       Timer_020615C8           ; 0206D704 afcfffeb
	mov      r2, r0                   ; 0206D708 0020a0e1
.loc_0206D70C:
	mov      r0, r6                   ; 0206D70C 0600a0e1
	mov      r1, r7                   ; 0206D710 0710a0e1
	bl       Sub_02030270             ; 0206D714 d50affeb
.loc_0206D718:
	add      r5, r5, #1               ; 0206D718 015085e2
	bl       GameGetContext           ; 0206D71C 9c0500eb
	ldr      r0, [r0, #0x5e0]         ; 0206D720 e00590e5
	bl       Thunk_02031208           ; 0206D724 b70effeb
	cmp      r5, r0                   ; 0206D728 000055e1
	blt      .loc_0206D630            ; 0206D72C bfffffba
.loc_0206D730:
	ldr      r0, [sp]                 ; 0206D730 00009de5
	cmp      r0, #0                   ; 0206D734 000050e3
	beq      .loc_0206D768            ; 0206D738 0a00000a
	bl       GameGetContext           ; 0206D73C 940500eb
	ldr      r0, [r0, #0x5e0]         ; 0206D740 e00590e5
	bl       Thunk_02031208           ; 0206D744 af0effeb
	cmp      r0, #0                   ; 0206D748 000050e3
	beq      .loc_0206D768            ; 0206D74C 0500000a
	bl       GameGetContext           ; 0206D750 8f0500eb
	mov      r1, #0                   ; 0206D754 0010a0e3
	ldr      r0, [r0, #0x5e0]         ; 0206D758 e00590e5
	; string "dwc_eval"
	ldr      r2, [pc, #0x34]          ; 0206D75C 34209fe5
	mov      r3, r1                   ; 0206D760 0130a0e1
	bl       Sub_02031218             ; 0206D764 ab0effeb
.loc_0206D768:
	cmp      r4, #0                   ; 0206D768 000054e3
	beq      .loc_0206D788            ; 0206D76C 0500000a
	bl       GameGetContext           ; 0206D770 870500eb
	ldr      r0, [r0, #0x5e0]         ; 0206D774 e00590e5
	bl       Thunk_02031208           ; 0206D778 a20effeb
	cmp      r0, #0                   ; 0206D77C 000050e3
	moveq    r0, #0                   ; 0206D780 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206D784 f88fbd08
.loc_0206D788:
	mov      r0, #1                   ; 0206D788 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206D78C f88fbde8
	; ptr to string "dwc_pid"
	.word    0x021514C8          ; 0206D790
	.word    0x007FFFFF          ; 0206D794
	; ptr to string "dwc_eval"
	.word    0x021515E0          ; 0206D798


WifiNet_0206D79C::
; References strings: "dwc_eval"
; Uses multiply instructions
; Contains a loop
; arm at 0x0206D79C, 0x170 bytes, class: wifi_net
; calls: GameGetContext, Thunk_02031208, Thunk_020311F8, Sub_0203030C, Timer_020615C8, MathSdivSoft, Sub_02030270, Sub_02031218
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0206D79C f84f2de9
	sub      sp, sp, #0x18            ; 0206D7A0 18d04de2
	mov      r7, #0                   ; 0206D7A4 0070a0e3
	mov      r8, r7                   ; 0206D7A8 0780a0e1
	bl       GameGetContext           ; 0206D7AC 780500eb
	ldr      r0, [r0, #0x5e0]         ; 0206D7B0 e00590e5
	bl       Thunk_02031208           ; 0206D7B4 930effeb
	cmp      r0, #1                   ; 0206D7B8 010050e3
	addle    sp, sp, #0x18            ; 0206D7BC 18d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206D7C0 f88fbdd8
	mov      sb, r7                   ; 0206D7C4 0790a0e1
	bl       GameGetContext           ; 0206D7C8 710500eb
	ldr      r0, [r0, #0x5e0]         ; 0206D7CC e00590e5
	bl       Thunk_02031208           ; 0206D7D0 8c0effeb
	cmp      r0, #0                   ; 0206D7D4 000050e3
	ble      .loc_0206D82C            ; 0206D7D8 130000da
	; ptr 0x0211C3F0
	ldr      r4, [pc, #0x120]         ; 0206D7DC 20419fe5
	; string "dwc_eval"
	ldr      r6, [pc, #0x120]         ; 0206D7E0 20619fe5
	mvn      r5, #0                   ; 0206D7E4 0050e0e3
.loc_0206D7E8:
	bl       GameGetContext           ; 0206D7E8 690500eb
	ldr      r0, [r0, #0x5e0]         ; 0206D7EC e00590e5
	mov      r1, sb                   ; 0206D7F0 0910a0e1
	bl       Thunk_020311F8           ; 0206D7F4 7f0effeb
	mov      r1, r6                   ; 0206D7F8 0610a0e1
	mov      r2, r5                   ; 0206D7FC 0520a0e1
	bl       Sub_0203030C             ; 0206D800 c10affeb
	cmp      r0, r7                   ; 0206D804 070050e1
	movgt    r7, r0                   ; 0206D808 0070a0c1
	ldr      r0, [r4, sb, lsl #2]     ; 0206D80C 090194e7
	add      sb, sb, #1               ; 0206D810 019089e2
	add      r8, r8, r0               ; 0206D814 008088e0
	bl       GameGetContext           ; 0206D818 5d0500eb
	ldr      r0, [r0, #0x5e0]         ; 0206D81C e00590e5
	bl       Thunk_02031208           ; 0206D820 780effeb
	cmp      sb, r0                   ; 0206D824 000059e1
	blt      .loc_0206D7E8            ; 0206D828 eeffffba
.loc_0206D82C:
	mov      r0, #0x64                ; 0206D82C 6400a0e3
	bl       Timer_020615C8           ; 0206D830 64cfffeb
	mov      r6, r0                   ; 0206D834 0060a0e1
	mov      sb, #0                   ; 0206D838 0090a0e3
	bl       GameGetContext           ; 0206D83C 540500eb
	ldr      r0, [r0, #0x5e0]         ; 0206D840 e00590e5
	bl       Thunk_02031208           ; 0206D844 6f0effeb
	cmp      r0, #0                   ; 0206D848 000050e3
	ble      .loc_0206D8BC            ; 0206D84C 1a0000da
	; ptr 0x0211C3F0
	ldr      r4, [pc, #0xac]          ; 0206D850 ac409fe5
	add      r5, sp, #0               ; 0206D854 00508de2
	mov      fp, #0x64                ; 0206D858 64b0a0e3
.loc_0206D85C:
	bl       GameGetContext           ; 0206D85C 4c0500eb
	ldr      r0, [r0, #0x5e0]         ; 0206D860 e00590e5
	bl       Thunk_02031208           ; 0206D864 670effeb
	sub      r0, r0, #1               ; 0206D868 010040e2
	cmp      sb, r0                   ; 0206D86C 000059e1
	beq      .loc_0206D8BC            ; 0206D870 1100000a
	ldr      r2, [r4, sb, lsl #2]     ; 0206D874 092194e7
	cmp      sb, #0                   ; 0206D878 000059e3
	addgt    r0, r5, sb, lsl #2       ; 0206D87C 090185c0
	ldrgt    sl, [r0, #-4]            ; 0206D880 04a010c5
	mul      r0, r2, fp               ; 0206D884 920b00e0
	movle    sl, #0                   ; 0206D888 00a0a0d3
	mov      r1, r8                   ; 0206D88C 0810a0e1
	bl       MathSdivSoft             ; 0206D890 b4d9feeb
	add      r0, r0, sl               ; 0206D894 0a0080e0
	str      r0, [r5, sb, lsl #2]     ; 0206D898 090185e7
	cmp      r6, r0                   ; 0206D89C 000056e1
	blo      .loc_0206D8BC            ; 0206D8A0 0500003a
	add      sb, sb, #1               ; 0206D8A4 019089e2
	bl       GameGetContext           ; 0206D8A8 390500eb
	ldr      r0, [r0, #0x5e0]         ; 0206D8AC e00590e5
	bl       Thunk_02031208           ; 0206D8B0 540effeb
	cmp      sb, r0                   ; 0206D8B4 000059e1
	blt      .loc_0206D85C            ; 0206D8B8 e7ffffba
.loc_0206D8BC:
	cmn      r7, #0x80000001          ; 0206D8BC 060177e3
	addlt    r7, r7, #1               ; 0206D8C0 017087b2
	bl       GameGetContext           ; 0206D8C4 320500eb
	ldr      r0, [r0, #0x5e0]         ; 0206D8C8 e00590e5
	mov      r1, sb                   ; 0206D8CC 0910a0e1
	bl       Thunk_020311F8           ; 0206D8D0 480effeb
	; string "dwc_eval"
	ldr      r4, [pc, #0x2c]          ; 0206D8D4 2c409fe5
	mov      r2, r7                   ; 0206D8D8 0720a0e1
	mov      r1, r4                   ; 0206D8DC 0410a0e1
	bl       Sub_02030270             ; 0206D8E0 620affeb
	bl       GameGetContext           ; 0206D8E4 2a0500eb
	mov      r1, #0                   ; 0206D8E8 0010a0e3
	ldr      r0, [r0, #0x5e0]         ; 0206D8EC e00590e5
	mov      r2, r4                   ; 0206D8F0 0420a0e1
	mov      r3, r1                   ; 0206D8F4 0130a0e1
	bl       Sub_02031218             ; 0206D8F8 460effeb
	add      sp, sp, #0x18            ; 0206D8FC 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206D900 f88fbde8
	.word    0x0211C3F0          ; 0206D904
	; ptr to string "dwc_eval"
	.word    0x021515E0          ; 0206D908


Sub_0206D90C::
; Uses multiply instructions
; arm at 0x0206D90C, 0x18C bytes
; calls: GameGetContextField50, Sub_0204C2CC, GameGetContext, Sub_0206EE10, Sub_0204C304
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0206D90C 10402de9
	mov      r4, r1                   ; 0206D910 0140a0e1
	cmp      r0, #0x32                ; 0206D914 320050e3
	bgt      .loc_0206D940            ; 0206D918 080000ca
	bge      .loc_0206D994            ; 0206D91C 1c0000aa
	cmp      r0, #0xa                 ; 0206D920 0a0050e3
	bgt      .loc_0206DA28            ; 0206D924 3f0000ca
	cmp      r0, #8                   ; 0206D928 080050e3
	blt      .loc_0206DA28            ; 0206D92C 3d0000ba
	beq      .loc_0206D968            ; 0206D930 0c00000a
	cmp      r0, #0xa                 ; 0206D934 0a0050e3
	beq      .loc_0206D980            ; 0206D938 1000000a
	b        .loc_0206DA28            ; 0206D93C 390000ea
.loc_0206D940:
	sub      r1, r0, #0x33            ; 0206D940 331040e2
	cmp      r1, #5                   ; 0206D944 050051e3
	addls    pc, pc, r1, lsl #2       ; 0206D948 01f18f90
	b        .loc_0206DA28            ; 0206D94C 350000ea
.loc_0206D950:
	b        .loc_0206D9A8            ; 0206D950 140000ea
.loc_0206D954:
	b        .loc_0206D9BC            ; 0206D954 180000ea
.loc_0206D958:
	b        .loc_0206D9CC            ; 0206D958 1b0000ea
.loc_0206D95C:
	b        .loc_0206D9DC            ; 0206D95C 1e0000ea
.loc_0206D960:
	b        .loc_0206DA00            ; 0206D960 260000ea
.loc_0206D964:
	b        .loc_0206DA14            ; 0206D964 2a0000ea
.loc_0206D968:
	bl       GameGetContextField50    ; 0206D968 490500eb
	subs     r1, r0, #1               ; 0206D96C 011050e2
	movmi    r1, #0                   ; 0206D970 0010a043
	mov      r0, r4                   ; 0206D974 0400a0e1
	bl       Sub_0204C2CC             ; 0206D978 537affeb
	pop      {r4, pc}                 ; 0206D97C 1080bde8
.loc_0206D980:
	bl       GameGetContext           ; 0206D980 030500eb
	ldrb     r1, [r0, #0x17]          ; 0206D984 1710d0e5
	mov      r0, r4                   ; 0206D988 0400a0e1
	bl       Sub_0204C2CC             ; 0206D98C 4e7affeb
	pop      {r4, pc}                 ; 0206D990 1080bde8
.loc_0206D994:
	bl       GameGetContext           ; 0206D994 fe0400eb
	ldr      r1, [r0, #0x678]         ; 0206D998 781690e5
	mov      r0, r4                   ; 0206D99C 0400a0e1
	bl       Sub_0204C2CC             ; 0206D9A0 497affeb
	pop      {r4, pc}                 ; 0206D9A4 1080bde8
.loc_0206D9A8:
	bl       GameGetContext           ; 0206D9A8 f90400eb
	ldrb     r1, [r0, #0x15]          ; 0206D9AC 1510d0e5
	mov      r0, r4                   ; 0206D9B0 0400a0e1
	bl       Sub_0204C2CC             ; 0206D9B4 447affeb
	pop      {r4, pc}                 ; 0206D9B8 1080bde8
.loc_0206D9BC:
	mov      r0, r4                   ; 0206D9BC 0400a0e1
	mov      r1, #0x5a                ; 0206D9C0 5a10a0e3
	bl       Sub_0204C2CC             ; 0206D9C4 407affeb
	pop      {r4, pc}                 ; 0206D9C8 1080bde8
.loc_0206D9CC:
	mov      r0, r4                   ; 0206D9CC 0400a0e1
	mov      r1, #1                   ; 0206D9D0 0110a0e3
	bl       Sub_0204C2CC             ; 0206D9D4 3c7affeb
	pop      {r4, pc}                 ; 0206D9D8 1080bde8
.loc_0206D9DC:
	bl       Sub_0206EE10             ; 0206D9DC 0b0500eb
	cmp      r0, #2                   ; 0206D9E0 020050e3
	movne    r1, #0                   ; 0206D9E4 0010a013
	bne      .loc_0206D9F4            ; 0206D9E8 0100001a
	bl       GameGetContext           ; 0206D9EC e80400eb
	ldr      r1, [r0, #0x790]         ; 0206D9F0 901790e5
.loc_0206D9F4:
	mov      r0, r4                   ; 0206D9F4 0400a0e1
	bl       Sub_0204C2CC             ; 0206D9F8 337affeb
	pop      {r4, pc}                 ; 0206D9FC 1080bde8
.loc_0206DA00:
	bl       GameGetContext           ; 0206DA00 e30400eb
	ldrb     r1, [r0, #0x16]          ; 0206DA04 1610d0e5
	mov      r0, r4                   ; 0206DA08 0400a0e1
	bl       Sub_0204C2CC             ; 0206DA0C 2e7affeb
	pop      {r4, pc}                 ; 0206DA10 1080bde8
.loc_0206DA14:
	bl       GameGetContext           ; 0206DA14 de0400eb
	ldr      r1, [r0, #0x28]          ; 0206DA18 281090e5
	mov      r0, r4                   ; 0206DA1C 0400a0e1
	bl       Sub_0204C2CC             ; 0206DA20 297affeb
	pop      {r4, pc}                 ; 0206DA24 1080bde8
.loc_0206DA28:
	subs     r1, r0, #0x64            ; 0206DA28 641050e2
	popmi    {r4, pc}                 ; 0206DA2C 1080bd48
	cmp      r1, #0x9a                ; 0206DA30 9a0051e3
	popge    {r4, pc}                 ; 0206DA34 1080bda8
	mov      r0, #0xc                 ; 0206DA38 0c00a0e3
	mul      r2, r1, r0               ; 0206DA3C 910002e0
	ldr      r0, [pc, #0x44]          ; 0206DA40 44009fe5
	ldrb     r0, [r0, r2]             ; 0206DA44 0200d0e7
	cmp      r0, #0                   ; 0206DA48 000050e3
	popeq    {r4, pc}                 ; 0206DA4C 1080bd08
	ldr      r0, [pc, #0x38]          ; 0206DA50 38009fe5
	ldrb     r0, [r0, r2]             ; 0206DA54 0200d0e7
	cmp      r0, #0                   ; 0206DA58 000050e3
	beq      .loc_0206DA74            ; 0206DA5C 0400000a
	ldr      r1, [pc, #0x2c]          ; 0206DA60 2c109fe5
	mov      r0, r4                   ; 0206DA64 0400a0e1
	ldr      r1, [r1, r2]             ; 0206DA68 021091e7
	bl       Sub_0204C304             ; 0206DA6C 247affeb
	pop      {r4, pc}                 ; 0206DA70 1080bde8
.loc_0206DA74:
	ldr      r1, [pc, #0x18]          ; 0206DA74 18109fe5
	mov      r0, r4                   ; 0206DA78 0400a0e1
	ldr      r1, [r1, r2]             ; 0206DA7C 021091e7
	ldr      r1, [r1]                 ; 0206DA80 001091e5
	bl       Sub_0204C2CC             ; 0206DA84 107affeb
	pop      {r4, pc}                 ; 0206DA88 1080bde8
	.word    0x02169130          ; 0206DA8C
	.word    0x02169131          ; 0206DA90
	.word    0x02169138          ; 0206DA94


Thunk_0206DA98::
; Thunk/veneer: forwards control to another routine
; arm at 0x0206DA98, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 0206DA98 1eff2fe1


Thunk_0206DA9C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0206DA9C, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 0206DA9C 1eff2fe1


Sub_0206DAA0::
; Uses multiply instructions
; Contains a loop
; arm at 0x0206DAA0, 0xBC bytes
; calls: Sub_0204C290
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0206DAA0 f8402de9
	mov      r7, r1                   ; 0206DAA4 0170a0e1
	cmp      r0, #0                   ; 0206DAA8 000050e3
	beq      .loc_0206DAB8            ; 0206DAAC 0100000a
	cmp      r0, #1                   ; 0206DAB0 010050e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0206DAB4 f880bde8
.loc_0206DAB8:
	mov      r0, r7                   ; 0206DAB8 0700a0e1
	mov      r1, #8                   ; 0206DABC 0810a0e3
	bl       Sub_0204C290             ; 0206DAC0 f279ffeb
	mov      r0, r7                   ; 0206DAC4 0700a0e1
	mov      r1, #0xa                 ; 0206DAC8 0a10a0e3
	bl       Sub_0204C290             ; 0206DACC ef79ffeb
	mov      r0, r7                   ; 0206DAD0 0700a0e1
	mov      r1, #0x32                ; 0206DAD4 3210a0e3
	bl       Sub_0204C290             ; 0206DAD8 ec79ffeb
	mov      r0, r7                   ; 0206DADC 0700a0e1
	mov      r1, #0x33                ; 0206DAE0 3310a0e3
	bl       Sub_0204C290             ; 0206DAE4 e979ffeb
	mov      r0, r7                   ; 0206DAE8 0700a0e1
	mov      r1, #0x34                ; 0206DAEC 3410a0e3
	bl       Sub_0204C290             ; 0206DAF0 e679ffeb
	mov      r0, r7                   ; 0206DAF4 0700a0e1
	mov      r1, #0x35                ; 0206DAF8 3510a0e3
	bl       Sub_0204C290             ; 0206DAFC e379ffeb
	mov      r0, r7                   ; 0206DB00 0700a0e1
	mov      r1, #0x36                ; 0206DB04 3610a0e3
	bl       Sub_0204C290             ; 0206DB08 e079ffeb
	mov      r0, r7                   ; 0206DB0C 0700a0e1
	mov      r1, #0x37                ; 0206DB10 3710a0e3
	bl       Sub_0204C290             ; 0206DB14 dd79ffeb
	mov      r0, r7                   ; 0206DB18 0700a0e1
	mov      r1, #0x38                ; 0206DB1C 3810a0e3
	bl       Sub_0204C290             ; 0206DB20 da79ffeb
	ldr      r5, [pc, #0x2c]          ; 0206DB24 2c509fe5
	mov      r6, #0                   ; 0206DB28 0060a0e3
	mov      r4, #0xc                 ; 0206DB2C 0c40a0e3
.loc_0206DB30:
	mul      r0, r6, r4               ; 0206DB30 960400e0
	ldrb     r1, [r5, r0]             ; 0206DB34 0010d5e7
	cmp      r1, #0                   ; 0206DB38 000051e3
	beq      .loc_0206DB48            ; 0206DB3C 0100000a
	mov      r0, r7                   ; 0206DB40 0700a0e1
	bl       Sub_0204C290             ; 0206DB44 d179ffeb
.loc_0206DB48:
	add      r6, r6, #1               ; 0206DB48 016086e2
	cmp      r6, #0x9a                ; 0206DB4C 9a0056e3
	blt      .loc_0206DB30            ; 0206DB50 f6ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 0206DB54 f880bde8
	.word    0x02169130          ; 0206DB58


Thunk_0206DB5C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0206DB5C, 0x8 bytes
; called from 0 known site(s)
	.arm
	mov      r0, #0                   ; 0206DB5C 0000a0e3
	bx       lr                       ; 0206DB60 1eff2fe1


Thunk_0206DB64::
; Thunk/veneer: forwards control to another routine
; arm at 0x0206DB64, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0206DB64 00c09fe5
	bx       ip                       ; 0206DB68 1cff2fe1
	; func pointer -> Sub_0206CC9C
	.word    0x0206CC9C          ; 0206DB6C


Sub_0206DB70::
; General logic (not yet identified)
; arm at 0x0206DB70, 0x24 bytes
; calls: GameGetContext
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0206DB70 38402de9
	mov      r5, r0                   ; 0206DB74 0050a0e1
	mov      r4, r1                   ; 0206DB78 0140a0e1
	bl       GameGetContext           ; 0206DB7C 840400eb
	str      r5, [r0, #0x5d8]         ; 0206DB80 d85580e5
	bl       GameGetContext           ; 0206DB84 820400eb
	add      r0, r0, #0x500           ; 0206DB88 050c80e2
	strh     r4, [r0, #0xd4]          ; 0206DB8C b44dc0e1
	pop      {r3, r4, r5, pc}         ; 0206DB90 3880bde8


Sub_0206DB94::
; General logic (not yet identified)
; arm at 0x0206DB94, 0xE8 bytes
; calls: Sub_02064808, GameGetContext, Sub_0206F7B4, GameSetScene, Sub_02068AAC, Sub_0206CD64
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0206DB94 10402de9
	mov      r4, r0                   ; 0206DB98 0040a0e1
	bl       Sub_02064808             ; 0206DB9C 19dbffeb
	cmp      r0, #0                   ; 0206DBA0 000050e3
	bne      .loc_0206DBB8            ; 0206DBA4 0300001a
	bl       GameGetContext           ; 0206DBA8 790400eb
	ldr      r0, [r0, #0x57c]         ; 0206DBAC 7c0590e5
	cmp      r0, #0                   ; 0206DBB0 000050e3
	popne    {r4, pc}                 ; 0206DBB4 1080bd18
.loc_0206DBB8:
	bl       GameGetContext           ; 0206DBB8 750400eb
	ldr      r0, [r0, #0x61c]         ; 0206DBBC 1c0690e5
	cmp      r0, #1                   ; 0206DBC0 010050e3
	bne      .loc_0206DBE0            ; 0206DBC4 0500001a
	bl       Sub_0206F7B4             ; 0206DBC8 f90600eb
	cmp      r0, #0                   ; 0206DBCC 000050e3
	popeq    {r4, pc}                 ; 0206DBD0 1080bd08
	mov      r0, #5                   ; 0206DBD4 0500a0e3
	bl       GameSetScene             ; 0206DBD8 710400eb
	b        .loc_0206DC00            ; 0206DBDC 070000ea
.loc_0206DBE0:
	bl       GameGetContext           ; 0206DBE0 6b0400eb
	ldr      r0, [r0, #0x61c]         ; 0206DBE4 1c0690e5
	cmp      r0, #5                   ; 0206DBE8 050050e3
	beq      .loc_0206DC00            ; 0206DBEC 0300000a
	bl       GameGetContext           ; 0206DBF0 670400eb
	ldr      r0, [r0, #0x61c]         ; 0206DBF4 1c0690e5
	cmp      r0, #0xe                 ; 0206DBF8 0e0050e3
	popne    {r4, pc}                 ; 0206DBFC 1080bd18
.loc_0206DC00:
	bl       GameGetContext           ; 0206DC00 630400eb
	ldr      r0, [r0, #0x5fc]         ; 0206DC04 fc0590e5
	cmp      r4, r0                   ; 0206DC08 000054e1
	bne      .loc_0206DC24            ; 0206DC0C 0400001a
	bl       GameGetContext           ; 0206DC10 5f0400eb
	ldrb     r1, [r0, #0x5f8]         ; 0206DC14 f815d0e5
	add      r1, r1, #1               ; 0206DC18 011081e2
	strb     r1, [r0, #0x5f8]         ; 0206DC1C f815c0e5
	b        .loc_0206DC38            ; 0206DC20 040000ea
.loc_0206DC24:
	bl       GameGetContext           ; 0206DC24 5a0400eb
	mov      r1, #0                   ; 0206DC28 0010a0e3
	strb     r1, [r0, #0x5f8]         ; 0206DC2C f815c0e5
	bl       GameGetContext           ; 0206DC30 570400eb
	str      r4, [r0, #0x5fc]         ; 0206DC34 fc4580e5
.loc_0206DC38:
	bl       GameGetContext           ; 0206DC38 550400eb
	mov      r2, #0                   ; 0206DC3C 0020a0e3
	str      r2, [r0, #0x600]         ; 0206DC40 002680e5
	str      r2, [r0, #0x604]         ; 0206DC44 042680e5
	bl       GameGetContext           ; 0206DC48 510400eb
	add      r0, r0, #0x154           ; 0206DC4C 550f80e2
	add      r2, r0, #0x400           ; 0206DC50 012b80e2
	mov      r1, r4                   ; 0206DC54 0410a0e1
	mov      r0, #1                   ; 0206DC58 0100a0e3
	bl       Sub_02068AAC             ; 0206DC5C 92ebffeb
	bl       Sub_0206CD64             ; 0206DC60 3ffcffeb
	cmp      r0, #0                   ; 0206DC64 000050e3
	popne    {r4, pc}                 ; 0206DC68 1080bd18
	bl       GameGetContext           ; 0206DC6C 480400eb
	mov      r1, #0xff                ; 0206DC70 ff10a0e3
	strb     r1, [r0, #0x6d8]         ; 0206DC74 d816c0e5
	pop      {r4, pc}                 ; 0206DC78 1080bde8


Sub_0206DC7C::
; General logic (not yet identified)
; arm at 0x0206DC7C, 0xC0 bytes
; calls: Sub_02064794, GameGetContext, MiCpuCopy8, Sub_02069108
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0206DC7C 30402de9
	sub      sp, sp, #0x9c            ; 0206DC80 9cd04de2
	mov      r4, r0                   ; 0206DC84 0040a0e1
	mov      r5, r1                   ; 0206DC88 0150a0e1
	bl       Sub_02064794             ; 0206DC8C c0daffeb
	cmp      r0, #4                   ; 0206DC90 040050e3
	beq      .loc_0206DCCC            ; 0206DC94 0c00000a
	bl       Sub_02064794             ; 0206DC98 bddaffeb
	cmp      r0, #5                   ; 0206DC9C 050050e3
	addne    sp, sp, #0x9c            ; 0206DCA0 9cd08d12
	popne    {r4, r5, pc}             ; 0206DCA4 3080bd18
	bl       GameGetContext           ; 0206DCA8 390400eb
	ldrb     r0, [r0, #0x14]          ; 0206DCAC 1400d0e5
	cmp      r0, #2                   ; 0206DCB0 020050e3
	beq      .loc_0206DCCC            ; 0206DCB4 0400000a
	bl       GameGetContext           ; 0206DCB8 350400eb
	ldrb     r0, [r0, #0x14]          ; 0206DCBC 1400d0e5
	cmp      r0, #3                   ; 0206DCC0 030050e3
	addne    sp, sp, #0x9c            ; 0206DCC4 9cd08d12
	popne    {r4, r5, pc}             ; 0206DCC8 3080bd18
.loc_0206DCCC:
	add      r1, sp, #8               ; 0206DCCC 08108de2
	mov      r0, r4                   ; 0206DCD0 0400a0e1
	mov      r2, #0x14                ; 0206DCD4 1420a0e3
	bl       MiCpuCopy8               ; 0206DCD8 0869feeb
	ldr      r0, [sp, #0xc]           ; 0206DCDC 0c009de5
	ldr      r1, [sp, #0x18]          ; 0206DCE0 18109de5
	cmp      r0, #0x5a                ; 0206DCE4 5a0050e3
	ldrbeq   r2, [sp, #0x11]          ; 0206DCE8 1120dd05
	str      r1, [sp, #0x18]          ; 0206DCEC 18108de5
	addeq    r0, r2, #0x14            ; 0206DCF0 14008202
	cmpeq    r5, r0                   ; 0206DCF4 00005501
	addne    sp, sp, #0x9c            ; 0206DCF8 9cd08d12
	popne    {r4, r5, pc}             ; 0206DCFC 3080bd18
	add      r5, sp, #0x1c            ; 0206DD00 1c508de2
	add      r0, r4, #0x14            ; 0206DD04 140084e2
	mov      r1, r5                   ; 0206DD08 0510a0e1
	bl       MiCpuCopy8               ; 0206DD0C fb68feeb
	str      r5, [sp]                 ; 0206DD10 00508de5
	ldrb     r0, [sp, #0x11]          ; 0206DD14 1100dde5
	asr      r0, r0, #2               ; 0206DD18 4001a0e1
	str      r0, [sp, #4]             ; 0206DD1C 04008de5
	ldrb     r0, [sp, #0x10]          ; 0206DD20 1000dde5
	ldrh     r3, [sp, #0x12]          ; 0206DD24 b231dde1
	ldr      r1, [sp, #0x18]          ; 0206DD28 18109de5
	ldr      r2, [sp, #0x14]          ; 0206DD2C 14209de5
	bl       Sub_02069108             ; 0206DD30 f4ecffeb
	add      sp, sp, #0x9c            ; 0206DD34 9cd08de2
	pop      {r4, r5, pc}             ; 0206DD38 3080bde8


Sub_0206DD3C::
; Contains a loop
; arm at 0x0206DD3C, 0x114 bytes
; calls: Sub_02064794, GameGetContext, MiCpuCopy8, Strlen_0201EC70, Sub_02069108
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0206DD3C f04f2de9
	sub      sp, sp, #0x9c            ; 0206DD40 9cd04de2
	mov      sl, r0                   ; 0206DD44 00a0a0e1
	mov      sb, r1                   ; 0206DD48 0190a0e1
	mov      r8, #0                   ; 0206DD4C 0080a0e3
	bl       Sub_02064794             ; 0206DD50 8fdaffeb
	cmp      r0, #4                   ; 0206DD54 040050e3
	beq      .loc_0206DD90            ; 0206DD58 0c00000a
	bl       Sub_02064794             ; 0206DD5C 8cdaffeb
	cmp      r0, #5                   ; 0206DD60 050050e3
	addne    sp, sp, #0x9c            ; 0206DD64 9cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206DD68 f08fbd18
	bl       GameGetContext           ; 0206DD6C 080400eb
	ldrb     r0, [r0, #0x14]          ; 0206DD70 1400d0e5
	cmp      r0, #2                   ; 0206DD74 020050e3
	beq      .loc_0206DD90            ; 0206DD78 0400000a
	bl       GameGetContext           ; 0206DD7C 040400eb
	ldrb     r0, [r0, #0x14]          ; 0206DD80 1400d0e5
	cmp      r0, #3                   ; 0206DD84 030050e3
	addne    sp, sp, #0x9c            ; 0206DD88 9cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206DD8C f08fbd18
.loc_0206DD90:
	cmp      sb, #0x14                ; 0206DD90 140059e3
	addlt    sp, sp, #0x9c            ; 0206DD94 9cd08db2
	poplt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206DD98 f08fbdb8
	; ptr 0x021515AC
	ldr      r5, [pc, #0xa8]          ; 0206DD9C a8509fe5
	add      r4, sp, #0x1c            ; 0206DDA0 1c408de2
	add      r7, sp, #8               ; 0206DDA4 08708de2
	mov      r6, #0x14                ; 0206DDA8 1460a0e3
	mov      fp, #4                   ; 0206DDAC 04b0a0e3
.loc_0206DDB0:
	mov      r0, sl                   ; 0206DDB0 0a00a0e1
	mov      r1, r7                   ; 0206DDB4 0710a0e1
	mov      r2, r6                   ; 0206DDB8 0620a0e1
	bl       MiCpuCopy8               ; 0206DDBC cf68feeb
	ldr      r2, [sp, #0x18]          ; 0206DDC0 18209de5
	mov      r0, r7                   ; 0206DDC4 0700a0e1
	str      r2, [sp, #0x18]          ; 0206DDC8 18208de5
	mov      r1, r5                   ; 0206DDCC 0510a0e1
	mov      r2, fp                   ; 0206DDD0 0b20a0e1
	bl       Strlen_0201EC70          ; 0206DDD4 a5c3feeb
	cmp      r0, #0                   ; 0206DDD8 000050e3
	ldreq    r0, [sp, #0xc]           ; 0206DDDC 0c009d05
	cmpeq    r0, #0x5a                ; 0206DDE0 5a005003
	addne    sp, sp, #0x9c            ; 0206DDE4 9cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206DDE8 f08fbd18
	ldrb     r2, [sp, #0x11]          ; 0206DDEC 1120dde5
	mov      r1, r4                   ; 0206DDF0 0410a0e1
	add      r0, sl, #0x14            ; 0206DDF4 14008ae2
	bl       MiCpuCopy8               ; 0206DDF8 c068feeb
	str      r4, [sp]                 ; 0206DDFC 00408de5
	ldrb     r0, [sp, #0x11]          ; 0206DE00 1100dde5
	asr      r0, r0, #2               ; 0206DE04 4001a0e1
	str      r0, [sp, #4]             ; 0206DE08 04008de5
	ldrb     r0, [sp, #0x10]          ; 0206DE0C 1000dde5
	ldrh     r3, [sp, #0x12]          ; 0206DE10 b231dde1
	ldr      r1, [sp, #0x18]          ; 0206DE14 18109de5
	ldr      r2, [sp, #0x14]          ; 0206DE18 14209de5
	bl       Sub_02069108             ; 0206DE1C b9ecffeb
	cmp      r0, #0                   ; 0206DE20 000050e3
	addeq    sp, sp, #0x9c            ; 0206DE24 9cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206DE28 f08fbd08
	ldrb     r0, [sp, #0x11]          ; 0206DE2C 1100dde5
	add      r0, r0, #0x14            ; 0206DE30 140080e2
	add      r8, r8, r0               ; 0206DE34 008088e0
	add      r0, r8, #0x14            ; 0206DE38 140088e2
	cmp      r0, sb                   ; 0206DE3C 090050e1
	ble      .loc_0206DDB0            ; 0206DE40 daffffda
	add      sp, sp, #0x9c            ; 0206DE44 9cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206DE48 f08fbde8
	.word    0x021515AC          ; 0206DE4C


Thunk_0206DE50::
; Thunk/veneer: forwards control to another routine
; arm at 0x0206DE50, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 0206DE50 1eff2fe1


Sub_0206DE54::
; General logic (not yet identified)
; arm at 0x0206DE54, 0x3DC bytes
; calls: GameGetContext, GameSetScene, Sub_0206769C, Format_02049A20, Sub_02046EFC, Sub_0206F204, Sub_0206F4CC, Sub_0206CE20 ...
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0206DE54 f0412de9
	sub      sp, sp, #0x28            ; 0206DE58 28d04de2
	mov      r6, r0                   ; 0206DE5C 0060a0e1
	mov      r5, r2                   ; 0206DE60 0250a0e1
	mov      r4, r3                   ; 0206DE64 0340a0e1
	mov      r7, #0                   ; 0206DE68 0070a0e3
	bl       GameGetContext           ; 0206DE6C c80300eb
	ldr      r0, [r0, #0x61c]         ; 0206DE70 1c0690e5
	cmp      r0, #5                   ; 0206DE74 050050e3
	beq      .loc_0206DE90            ; 0206DE78 0400000a
	bl       GameGetContext           ; 0206DE7C c40300eb
	ldr      r0, [r0, #0x61c]         ; 0206DE80 1c0690e5
	cmp      r0, #0xe                 ; 0206DE84 0e0050e3
	addne    sp, sp, #0x28            ; 0206DE88 28d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 0206DE8C f081bd18
.loc_0206DE90:
	cmp      r4, #0                   ; 0206DE90 000054e3
	addeq    sp, sp, #0x28            ; 0206DE94 28d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 0206DE98 f081bd08
	cmp      r6, #0                   ; 0206DE9C 000056e3
	bne      .loc_0206E080            ; 0206DEA0 7600001a
	ldrb     r0, [r4]                 ; 0206DEA4 0000d4e5
	str      r7, [r4, #8]             ; 0206DEA8 087084e5
	cmp      r0, #0                   ; 0206DEAC 000050e3
	beq      .loc_0206E020            ; 0206DEB0 5a00000a
	bl       GameGetContext           ; 0206DEB4 b60300eb
	ldr      r1, [r5, #4]             ; 0206DEB8 041095e5
	str      r1, [r0, #0x564]         ; 0206DEBC 641580e5
	ldrh     r4, [r5, #2]             ; 0206DEC0 b240d5e1
	bl       GameGetContext           ; 0206DEC4 b20300eb
	asr      r2, r4, #8               ; 0206DEC8 4424a0e1
	lsl      r1, r4, #8               ; 0206DECC 0414a0e1
	and      r2, r2, #0xff            ; 0206DED0 ff2002e2
	and      r1, r1, #0xff00          ; 0206DED4 ff1c01e2
	orr      r1, r2, r1               ; 0206DED8 011082e1
	add      r0, r0, #0x500           ; 0206DEDC 050c80e2
	strh     r1, [r0, #0x68]          ; 0206DEE0 b816c0e1
	bl       GameGetContext           ; 0206DEE4 aa0300eb
	strb     r7, [r0, #0x5f8]         ; 0206DEE8 f875c0e5
	bl       GameGetContext           ; 0206DEEC a80300eb
	str      r7, [r0, #0x5fc]         ; 0206DEF0 fc7580e5
	bl       GameGetContext           ; 0206DEF4 a60300eb
	str      r7, [r0, #0x600]         ; 0206DEF8 007680e5
	str      r7, [r0, #0x604]         ; 0206DEFC 047680e5
	bl       GameGetContext           ; 0206DF00 a30300eb
	ldr      r0, [r0, #0x61c]         ; 0206DF04 1c0690e5
	cmp      r0, #0xe                 ; 0206DF08 0e0050e3
	bne      .loc_0206DF18            ; 0206DF0C 0100001a
	mov      r0, #0xf                 ; 0206DF10 0f00a0e3
	b        .loc_0206DF1C            ; 0206DF14 000000ea
.loc_0206DF18:
	mov      r0, #6                   ; 0206DF18 0600a0e3
.loc_0206DF1C:
	bl       GameSetScene             ; 0206DF1C a00300eb
	bl       GameGetContext           ; 0206DF20 9b0300eb
	mov      r5, #0x18                ; 0206DF24 1850a0e3
	add      r6, sp, #0x10            ; 0206DF28 10608de2
	strb     r7, [r0, #0xc]           ; 0206DF2C 0c70c0e5
	mov      r0, r6                   ; 0206DF30 0600a0e1
	mov      r1, r5                   ; 0206DF34 0510a0e1
	bl       Sub_0206769C             ; 0206DF38 d7e5ffeb
	bl       GameGetContext           ; 0206DF3C 940300eb
	mov      r4, r0                   ; 0206DF40 0040a0e1
	bl       GameGetContext           ; 0206DF44 920300eb
	mov      r8, r0                   ; 0206DF48 0080a0e1
	bl       GameGetContext           ; 0206DF4C 900300eb
	mov      r1, r0                   ; 0206DF50 0010a0e1
	add      r1, r1, #0x500           ; 0206DF54 051c81e2
	ldrh     r1, [r1, #0x68]          ; 0206DF58 b816d1e1
	ldr      r0, [r8, #0x564]         ; 0206DF5C 640598e5
	mov      r2, r7                   ; 0206DF60 0720a0e1
	bl       Format_02049A20          ; 0206DF64 ad6effeb
	mov      r8, r0                   ; 0206DF68 0080a0e1
	bl       GameGetContext           ; 0206DF6C 880300eb
	sub      r1, r5, #0x19            ; 0206DF70 191045e2
	str      r1, [sp]                 ; 0206DF74 00108de5
	ldr      r5, [pc, #0x2ac]         ; 0206DF78 ac529fe5
	mov      r2, r8                   ; 0206DF7C 0820a0e1
	str      r5, [sp, #4]             ; 0206DF80 04508de5
	ldr      r0, [r0, #8]             ; 0206DF84 080090e5
	mov      r3, r6                   ; 0206DF88 0630a0e1
	str      r0, [sp, #8]             ; 0206DF8C 08008de5
	str      r7, [sp, #0xc]           ; 0206DF90 0c708de5
	ldr      r0, [r4, #4]             ; 0206DF94 040094e5
	mov      r1, r7                   ; 0206DF98 0710a0e1
	ldr      r0, [r0]                 ; 0206DF9C 000090e5
	bl       Sub_02046EFC             ; 0206DFA0 d563ffeb
	mov      r4, r0                   ; 0206DFA4 0040a0e1
	bl       GameGetContext           ; 0206DFA8 790300eb
	ldr      r0, [r0, #0x5a4]         ; 0206DFAC a40590e5
	cmp      r0, #0                   ; 0206DFB0 000050e3
	cmpne    r4, #0                   ; 0206DFB4 00005413
	beq      .loc_0206DFE8            ; 0206DFB8 0a00000a
	bl       GameGetContext           ; 0206DFBC 740300eb
	ldr      r0, [r0, #0x554]         ; 0206DFC0 540590e5
	bl       Sub_0206F204             ; 0206DFC4 8e0400eb
	ldr      r1, [r0, #0x18]          ; 0206DFC8 181090e5
	add      r1, r1, #1               ; 0206DFCC 011081e2
	str      r1, [r0, #0x18]          ; 0206DFD0 181080e5
	bl       Sub_0206F4CC             ; 0206DFD4 3c0500eb
	mov      r0, #1                   ; 0206DFD8 0100a0e3
	bl       GameSetScene             ; 0206DFDC 700300eb
	add      sp, sp, #0x28            ; 0206DFE0 28d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0206DFE4 f081bde8
.loc_0206DFE8:
	cmp      r4, #1                   ; 0206DFE8 010054e3
	bne      .loc_0206E000            ; 0206DFEC 0300001a
	mov      r0, r4                   ; 0206DFF0 0400a0e1
	bl       Sub_0206CE20             ; 0206DFF4 89fbffeb
	add      sp, sp, #0x28            ; 0206DFF8 28d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0206DFFC f081bde8
.loc_0206E000:
	cmp      r4, #0                   ; 0206E000 000054e3
	addeq    sp, sp, #0x28            ; 0206E004 28d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 0206E008 f081bd08
	bl       GameGetContext           ; 0206E00C 600300eb
	ldr      r0, [r0, #0x554]         ; 0206E010 540590e5
	bl       Sub_0206AF40             ; 0206E014 c9f3ffeb
	add      sp, sp, #0x28            ; 0206E018 28d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0206E01C f081bde8
.loc_0206E020:
	cmp      r5, #0                   ; 0206E020 000055e3
	beq      .loc_0206E058            ; 0206E024 0b00000a
	bl       GameGetContext           ; 0206E028 590300eb
	ldr      r1, [r5, #4]             ; 0206E02C 041095e5
	str      r1, [r0, #0x564]         ; 0206E030 641580e5
	ldrh     r4, [r5, #2]             ; 0206E034 b240d5e1
	bl       GameGetContext           ; 0206E038 550300eb
	asr      r2, r4, #8               ; 0206E03C 4424a0e1
	lsl      r1, r4, #8               ; 0206E040 0414a0e1
	and      r2, r2, #0xff            ; 0206E044 ff2002e2
	and      r1, r1, #0xff00          ; 0206E048 ff1c01e2
	orr      r1, r2, r1               ; 0206E04C 011082e1
	add      r0, r0, #0x500           ; 0206E050 050c80e2
	strh     r1, [r0, #0x68]          ; 0206E054 b816c0e1
.loc_0206E058:
	bl       OsGetTick                ; 0206E058 7762feeb
	mov      r4, r0                   ; 0206E05C 0040a0e1
	mov      r5, r1                   ; 0206E060 0150a0e1
	bl       GameGetContext           ; 0206E064 4a0300eb
	str      r4, [r0, #0x608]         ; 0206E068 084680e5
	str      r5, [r0, #0x60c]         ; 0206E06C 0c5680e5
	mov      r0, #6                   ; 0206E070 0600a0e3
	bl       GameSetScene             ; 0206E074 4a0300eb
	add      sp, sp, #0x28            ; 0206E078 28d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0206E07C f081bde8
.loc_0206E080:
	ldr      r0, [r4, #8]             ; 0206E080 080094e5
	cmp      r0, #0                   ; 0206E084 000050e3
	addeq    sp, sp, #0x28            ; 0206E088 28d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 0206E08C f081bd08
	bl       GameGetContext           ; 0206E090 3f0300eb
	ldr      r0, [r0, #0x5a4]         ; 0206E094 a40590e5
	cmp      r0, #0                   ; 0206E098 000050e3
	beq      .loc_0206E0CC            ; 0206E09C 0a00000a
	bl       GameGetContext           ; 0206E0A0 3b0300eb
	ldr      r0, [r0, #0x554]         ; 0206E0A4 540590e5
	bl       Sub_0206F204             ; 0206E0A8 550400eb
	ldr      r1, [r0, #0x18]          ; 0206E0AC 181090e5
	add      r1, r1, #1               ; 0206E0B0 011081e2
	str      r1, [r0, #0x18]          ; 0206E0B4 181080e5
	bl       Sub_0206F4CC             ; 0206E0B8 030500eb
	mov      r0, #1                   ; 0206E0BC 0100a0e3
	bl       GameSetScene             ; 0206E0C0 370300eb
	add      sp, sp, #0x28            ; 0206E0C4 28d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0206E0C8 f081bde8
.loc_0206E0CC:
	mov      r0, r6                   ; 0206E0CC 0600a0e1
	bl       Sub_0206CDC0             ; 0206E0D0 3afbffeb
	mov      r5, r0                   ; 0206E0D4 0050a0e1
	cmp      r5, #2                   ; 0206E0D8 020055e3
	cmpne    r5, #1                   ; 0206E0DC 01005513
	beq      .loc_0206E0F0            ; 0206E0E0 0200000a
	cmp      r5, #3                   ; 0206E0E4 030055e3
	addne    sp, sp, #0x28            ; 0206E0E8 28d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 0206E0EC f081bd18
.loc_0206E0F0:
	ldrb     r0, [r4]                 ; 0206E0F0 0000d4e5
	cmp      r0, #0                   ; 0206E0F4 000050e3
	bne      .loc_0206E168            ; 0206E0F8 1a00001a
	cmp      r5, #1                   ; 0206E0FC 010055e3
	cmpne    r5, #3                   ; 0206E100 03005513
	beq      .loc_0206E11C            ; 0206E104 0400000a
	cmp      r5, #2                   ; 0206E108 020055e3
	bne      .loc_0206E148            ; 0206E10C 0d00001a
	ldrb     r0, [r4, #1]             ; 0206E110 0100d4e5
	cmp      r0, #1                   ; 0206E114 010050e3
	blo      .loc_0206E148            ; 0206E118 0a00003a
.loc_0206E11C:
	mov      r0, #0                   ; 0206E11C 0000a0e3
	str      r0, [r4, #8]             ; 0206E120 080084e5
	bl       Sub_0206E230             ; 0206E124 410000eb
	cmp      r0, #0                   ; 0206E128 000050e3
	addeq    sp, sp, #0x28            ; 0206E12C 28d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 0206E130 f081bd08
	bl       GameGetContext           ; 0206E134 160300eb
	ldr      r0, [r0, #0x554]         ; 0206E138 540590e5
	bl       Sub_0206AF8C             ; 0206E13C 92f3ffeb
	add      sp, sp, #0x28            ; 0206E140 28d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0206E144 f081bde8
.loc_0206E148:
	ldrb     r1, [r4, #1]             ; 0206E148 0110d4e5
	mov      r0, r4                   ; 0206E14C 0400a0e1
	add      r1, r1, #1               ; 0206E150 011081e2
	strb     r1, [r4, #1]             ; 0206E154 0110c4e5
	bl       Sub_02068C9C             ; 0206E158 cfeaffeb
	bl       Sub_0206CD64             ; 0206E15C 00fbffeb
	add      sp, sp, #0x28            ; 0206E160 28d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0206E164 f081bde8
.loc_0206E168:
	bl       OsGetTick                ; 0206E168 3362feeb
	mov      r6, r0                   ; 0206E16C 0060a0e1
	mov      r8, r1                   ; 0206E170 0180a0e1
	bl       GameGetContext           ; 0206E174 060300eb
	str      r6, [r0, #0x600]         ; 0206E178 006680e5
	cmp      r5, #1                   ; 0206E17C 010055e3
	str      r8, [r0, #0x604]         ; 0206E180 048680e5
	cmpne    r5, #3                   ; 0206E184 03005513
	beq      .loc_0206E1AC            ; 0206E188 0700000a
	cmp      r5, #2                   ; 0206E18C 020055e3
	addne    sp, sp, #0x28            ; 0206E190 28d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 0206E194 f081bd18
	bl       GameGetContext           ; 0206E198 fd0200eb
	ldrb     r0, [r0, #0x5f8]         ; 0206E19C f805d0e5
	cmp      r0, #1                   ; 0206E1A0 010050e3
	addlo    sp, sp, #0x28            ; 0206E1A4 28d08d32
	poplo    {r4, r5, r6, r7, r8, pc} ; 0206E1A8 f081bd38
.loc_0206E1AC:
	str      r7, [r4, #8]             ; 0206E1AC 087084e5
	bl       GameGetContext           ; 0206E1B0 f70200eb
	ldrb     r0, [r0, #0x15]          ; 0206E1B4 1500d0e5
	cmp      r0, #3                   ; 0206E1B8 030050e3
	beq      .loc_0206E1D0            ; 0206E1BC 0300000a
	bl       GameGetContext           ; 0206E1C0 f30200eb
	ldrb     r0, [r0, #0x15]          ; 0206E1C4 1500d0e5
	cmp      r0, #2                   ; 0206E1C8 020050e3
	bne      .loc_0206E1E8            ; 0206E1CC 0500001a
.loc_0206E1D0:
	mov      r0, #1                   ; 0206E1D0 0100a0e3
	bl       Sub_0206E230             ; 0206E1D4 150000eb
	cmp      r0, #0                   ; 0206E1D8 000050e3
	bne      .loc_0206E1FC            ; 0206E1DC 0600001a
	add      sp, sp, #0x28            ; 0206E1E0 28d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0206E1E4 f081bde8
.loc_0206E1E8:
	mov      r0, r7                   ; 0206E1E8 0700a0e1
	bl       Sub_0206E230             ; 0206E1EC 0f0000eb
	cmp      r0, #0                   ; 0206E1F0 000050e3
	addeq    sp, sp, #0x28            ; 0206E1F4 28d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 0206E1F8 f081bd08
.loc_0206E1FC:
	bl       GameGetContext           ; 0206E1FC e40200eb
	strb     r7, [r0, #0x5f8]         ; 0206E200 f875c0e5
	bl       GameGetContext           ; 0206E204 e20200eb
	str      r7, [r0, #0x5fc]         ; 0206E208 fc7580e5
	bl       GameGetContext           ; 0206E20C e00200eb
	str      r7, [r0, #0x600]         ; 0206E210 007680e5
	str      r7, [r0, #0x604]         ; 0206E214 047680e5
	bl       GameGetContext           ; 0206E218 dd0200eb
	ldr      r0, [r0, #0x554]         ; 0206E21C 540590e5
	bl       Sub_0206AF40             ; 0206E220 46f3ffeb
	add      sp, sp, #0x28            ; 0206E224 28d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0206E228 f081bde8
	.word    0x00001388          ; 0206E22C


Sub_0206E230::
; General logic (not yet identified)
; arm at 0x0206E230, 0x80 bytes
; calls: GameGetContext, Sub_020679FC
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0206E230 08402de9
	cmp      r0, #0                   ; 0206E234 000050e3
	movne    r0, #1                   ; 0206E238 0100a013
	popne    {r3, pc}                 ; 0206E23C 0880bd18
	bl       GameGetContext           ; 0206E240 d30200eb
	ldrb     r0, [r0, #0x15]          ; 0206E244 1500d0e5
	cmp      r0, #3                   ; 0206E248 030050e3
	beq      .loc_0206E260            ; 0206E24C 0300000a
	bl       GameGetContext           ; 0206E250 cf0200eb
	ldrb     r1, [r0, #0x5f9]         ; 0206E254 f915d0e5
	add      r1, r1, #1               ; 0206E258 011081e2
	strb     r1, [r0, #0x5f9]         ; 0206E25C f915c0e5
.loc_0206E260:
	bl       GameGetContext           ; 0206E260 cb0200eb
	ldrb     r0, [r0, #0x15]          ; 0206E264 1500d0e5
	cmp      r0, #3                   ; 0206E268 030050e3
	beq      .loc_0206E290            ; 0206E26C 0700000a
	bl       GameGetContext           ; 0206E270 c70200eb
	ldr      r0, [r0, #0x798]         ; 0206E274 980790e5
	cmp      r0, #0                   ; 0206E278 000050e3
	bne      .loc_0206E290            ; 0206E27C 0300001a
	bl       GameGetContext           ; 0206E280 c30200eb
	ldrb     r0, [r0, #0x5f9]         ; 0206E284 f905d0e5
	cmp      r0, #5                   ; 0206E288 050050e3
	blo      .loc_0206E2A4            ; 0206E28C 0400003a
.loc_0206E290:
	ldr      r1, [pc, #0x14]          ; 0206E290 14109fe5
	mov      r0, #6                   ; 0206E294 0600a0e3
	bl       Sub_020679FC             ; 0206E298 d7e5ffeb
	mov      r0, #0                   ; 0206E29C 0000a0e3
	pop      {r3, pc}                 ; 0206E2A0 0880bde8
.loc_0206E2A4:
	mov      r0, #1                   ; 0206E2A4 0100a0e3
	pop      {r3, pc}                 ; 0206E2A8 0880bde8
	.word    0xFFFEAE6C          ; 0206E2AC


Sub_0206E2B0::
; Contains a loop
; arm at 0x0206E2B0, 0xA4 bytes
; calls: GameGetContext, GameGetContextField50, Sub_0206F1D4, Sub_02064708, Sub_02068D94, Sub_0206A80C, Timer_0206CB68
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0206E2B0 f04f2de9
	sub      sp, sp, #0xc             ; 0206E2B4 0cd04de2
	bl       GameGetContext           ; 0206E2B8 b50200eb
	bl       GameGetContextField50    ; 0206E2BC f40200eb
	mov      sb, r0                   ; 0206E2C0 0090a0e1
	cmp      sb, #1                   ; 0206E2C4 010059e3
	mov      r8, #1                   ; 0206E2C8 0180a0e3
	ble      .loc_0206E344            ; 0206E2CC 1c0000da
	mov      fp, #0x52                ; 0206E2D0 52b0a0e3
	mov      r6, #0x55                ; 0206E2D4 5560a0e3
	add      r5, sp, #8               ; 0206E2D8 08508de2
	mov      r4, r8                   ; 0206E2DC 0840a0e1
	mov      r7, r8                   ; 0206E2E0 0870a0e1
.loc_0206E2E4:
	mov      r0, r8                   ; 0206E2E4 0800a0e1
	bl       Sub_0206F1D4             ; 0206E2E8 b90300eb
	mov      sl, r0                   ; 0206E2EC 00a0a0e1
	bl       Sub_02064708             ; 0206E2F0 04d9ffeb
	str      r0, [sp, #8]             ; 0206E2F4 08008de5
	bl       GameGetContext           ; 0206E2F8 a50200eb
	ldrb     r1, [sl, #0x16]          ; 0206E2FC 1610dae5
	ldr      r0, [r0, #0x788]         ; 0206E300 880790e5
	str      r5, [sp]                 ; 0206E304 00508de5
	str      r4, [sp, #4]             ; 0206E308 04408de5
	tst      r0, r7, lsl r1           ; 0206E30C 170110e1
	movne    r0, r6                   ; 0206E310 0600a011
	ldrh     r3, [sl, #0xc]           ; 0206E314 bc30dae1
	moveq    r0, fp                   ; 0206E318 0b00a001
	ldm      sl, {r1, r2}             ; 0206E31C 06009ae8
	bl       Sub_02068D94             ; 0206E320 9beaffeb
	bl       Sub_0206A80C             ; 0206E324 38f1ffeb
	cmp      r0, #0                   ; 0206E328 000050e3
	addne    sp, sp, #0xc             ; 0206E32C 0cd08d12
	movne    r0, #0                   ; 0206E330 0000a013
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206E334 f08fbd18
	add      r8, r8, #1               ; 0206E338 018088e2
	cmp      r8, sb                   ; 0206E33C 090058e1
	blt      .loc_0206E2E4            ; 0206E340 e7ffffba
.loc_0206E344:
	bl       Timer_0206CB68           ; 0206E344 07faffeb
	mov      r0, #1                   ; 0206E348 0100a0e3
	add      sp, sp, #0xc             ; 0206E34C 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206E350 f08fbde8


Sub_0206E354::
; General logic (not yet identified)
; arm at 0x0206E354, 0x34 bytes
; calls: Sub_0206F1D4, GameGetContext
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0206E354 38402de9
	mov      r5, #0                   ; 0206E358 0050a0e3
	mov      r0, r5                   ; 0206E35C 0500a0e1
	bl       Sub_0206F1D4             ; 0206E360 9b0300eb
	movs     r4, r0                   ; 0206E364 0040b0e1
	beq      .loc_0206E380            ; 0206E368 0400000a
	bl       GameGetContext           ; 0206E36C 880200eb
	ldr      r1, [r4]                 ; 0206E370 001094e5
	ldr      r0, [r0, #0x678]         ; 0206E374 780690e5
	cmp      r1, r0                   ; 0206E378 000051e1
	moveq    r5, #1                   ; 0206E37C 0150a003
.loc_0206E380:
	mov      r0, r5                   ; 0206E380 0500a0e1
	pop      {r3, r4, r5, pc}         ; 0206E384 3880bde8


Timer_0206E388::
; General logic (not yet identified)
; arm at 0x0206E388, 0x30 bytes, class: timer
; calls: GameGetContext, Timer_020615C8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0206E388 10402de9
	bl       GameGetContext           ; 0206E38C 800200eb
	mov      r4, r0                   ; 0206E390 0040a0e1
	ldr      r0, [pc, #0x14]          ; 0206E394 14009fe5
	bl       Timer_020615C8           ; 0206E398 8accffeb
	ldr      r2, [r4, #0x678]         ; 0206E39C 782694e5
	ldr      r1, [pc, #0xc]           ; 0206E3A0 0c109fe5
	add      r0, r2, r0               ; 0206E3A4 000082e0
	add      r0, r0, r1               ; 0206E3A8 010080e0
	pop      {r4, pc}                 ; 0206E3AC 1080bde8
	.word    0x00989680          ; 0206E3B0
	.word    0x05F5E100          ; 0206E3B4


Sub_0206E3B8::
; General logic (not yet identified)
; arm at 0x0206E3B8, 0x74 bytes
; calls: GameGetContext
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0206E3B8 70402de9
	mov      r6, r0                   ; 0206E3BC 0060a0e1
	mov      r5, r1                   ; 0206E3C0 0150a0e1
	mov      r4, r2                   ; 0206E3C4 0240a0e1
	bl       GameGetContext           ; 0206E3C8 710200eb
	str      r6, [r0, #0x7b8]         ; 0206E3CC b86780e5
	cmp      r5, #0                   ; 0206E3D0 000055e3
	beq      .loc_0206E404            ; 0206E3D4 0a00000a
	bl       GameGetContext           ; 0206E3D8 6d0200eb
	ldrb     r3, [r5]                 ; 0206E3DC 0030d5e5
	ldrb     r2, [r5, #1]             ; 0206E3E0 0120d5e5
	add      r1, r0, #0x3bc           ; 0206E3E4 ef1f80e2
	strb     r3, [r0, #0x7bc]         ; 0206E3E8 bc37c0e5
	strb     r2, [r1, #0x401]         ; 0206E3EC 0124c1e5
	ldrb     r2, [r5, #2]             ; 0206E3F0 0220d5e5
	ldrb     r0, [r5, #3]             ; 0206E3F4 0300d5e5
	strb     r2, [r1, #0x402]         ; 0206E3F8 0224c1e5
	strb     r0, [r1, #0x403]         ; 0206E3FC 0304c1e5
	b        .loc_0206E420            ; 0206E400 060000ea
.loc_0206E404:
	bl       GameGetContext           ; 0206E404 620200eb
	mov      r1, #0                   ; 0206E408 0010a0e3
	strb     r1, [r0, #0x7bc]         ; 0206E40C bc17c0e5
	add      r0, r0, #0x3bc           ; 0206E410 ef0f80e2
	strb     r1, [r0, #0x401]         ; 0206E414 0114c0e5
	strb     r1, [r0, #0x402]         ; 0206E418 0214c0e5
	strb     r1, [r0, #0x403]         ; 0206E41C 0314c0e5
.loc_0206E420:
	bl       GameGetContext           ; 0206E420 5b0200eb
	str      r4, [r0, #0x7c0]         ; 0206E424 c04780e5
	pop      {r4, r5, r6, pc}         ; 0206E428 7080bde8


Sub_0206E42C::
; General logic (not yet identified)
; arm at 0x0206E42C, 0xC4 bytes
; calls: GameGetContext, Timer_0206E388, Sub_0206F19C, GameSetScene, Sub_0206EDDC, Sub_020680A0, Sub_0206CB94
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0206E42C 10402de9
	cmp      r0, #0                   ; 0206E430 000050e3
	beq      .loc_0206E460            ; 0206E434 0900000a
	bl       GameGetContext           ; 0206E438 550200eb
	mov      r4, r0                   ; 0206E43C 0040a0e1
	bl       Timer_0206E388           ; 0206E440 d0ffffeb
	str      r0, [r4, #0x790]         ; 0206E444 900784e5
	bl       Sub_0206F19C             ; 0206E448 530300eb
	mov      r1, #0                   ; 0206E44C 0010a0e3
	strb     r1, [r0, #0x16]          ; 0206E450 1610c0e5
	bl       GameGetContext           ; 0206E454 4e0200eb
	mov      r1, #1                   ; 0206E458 0110a0e3
	str      r1, [r0, #0x7c4]         ; 0206E45C c41780e5
.loc_0206E460:
	bl       GameGetContext           ; 0206E460 4b0200eb
	mov      r4, #2                   ; 0206E464 0240a0e3
	strb     r4, [r0, #0x14]          ; 0206E468 1440c0e5
	mov      r0, #0xd                 ; 0206E46C 0d00a0e3
	bl       GameSetScene             ; 0206E470 4b0200eb
	mov      r0, r4                   ; 0206E474 0400a0e1
	bl       Sub_0206EDDC             ; 0206E478 570200eb
	bl       GameGetContext           ; 0206E47C 440200eb
	mov      r4, #0                   ; 0206E480 0040a0e3
	str      r4, [r0, #0x5dc]         ; 0206E484 dc4580e5
	bl       GameGetContext           ; 0206E488 410200eb
	strb     r4, [r0, #0x18]          ; 0206E48C 1840c0e5
	bl       GameGetContext           ; 0206E490 3f0200eb
	ldrb     r0, [r0, #0x15]          ; 0206E494 1500d0e5
	cmp      r0, #0                   ; 0206E498 000050e3
	moveq    r4, #3                   ; 0206E49C 0340a003
	beq      .loc_0206E4B8            ; 0206E4A0 0400000a
	bl       GameGetContext           ; 0206E4A4 3a0200eb
	ldrb     r0, [r0, #0x15]          ; 0206E4A8 1500d0e5
	mov      r4, #4                   ; 0206E4AC 0440a0e3
	cmp      r0, #1                   ; 0206E4B0 010050e3
	movne    r4, #6                   ; 0206E4B4 0640a013
.loc_0206E4B8:
	bl       GameGetContext           ; 0206E4B8 350200eb
	ldrb     r0, [r0, #0x15]          ; 0206E4BC 1500d0e5
	cmp      r0, #3                   ; 0206E4C0 030050e3
	bne      .loc_0206E4D4            ; 0206E4C4 0200001a
	bl       GameGetContext           ; 0206E4C8 310200eb
	mov      r1, #2                   ; 0206E4CC 0210a0e3
	strb     r1, [r0, #0x15]          ; 0206E4D0 1510c0e5
.loc_0206E4D4:
	mov      r0, r4                   ; 0206E4D4 0400a0e1
	bl       Sub_020680A0             ; 0206E4D8 f0e6ffeb
	bl       Sub_0206CB94             ; 0206E4DC acf9ffeb
	bl       GameGetContext           ; 0206E4E0 2b0200eb
	mov      r1, #0                   ; 0206E4E4 0010a0e3
	str      r1, [r0, #0x67c]         ; 0206E4E8 7c1680e5
	pop      {r4, pc}                 ; 0206E4EC 1080bde8


Sub_0206E4F0::
; General logic (not yet identified)
; arm at 0x0206E4F0, 0xC8 bytes
; calls: GameGetContext, Sub_02030E60, Sub_0206CC08, GameSetScene, Sub_0206A838, Sub_0206A80C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0206E4F0 78402de9
	sub      sp, sp, #0x14            ; 0206E4F4 14d04de2
	bl       GameGetContext           ; 0206E4F8 250200eb
	mov      r1, #3                   ; 0206E4FC 0310a0e3
	strb     r1, [r0, #0x14]          ; 0206E500 1410c0e5
	bl       GameGetContext           ; 0206E504 220200eb
	ldr      r0, [r0, #0x5e0]         ; 0206E508 e00590e5
	cmp      r0, #0                   ; 0206E50C 000050e3
	bne      .loc_0206E56C            ; 0206E510 1500001a
	bl       GameGetContext           ; 0206E514 1e0200eb
	mov      r6, r0                   ; 0206E518 0060a0e1
	bl       GameGetContext           ; 0206E51C 1c0200eb
	mov      r5, r0                   ; 0206E520 0050a0e1
	bl       GameGetContext           ; 0206E524 1a0200eb
	mov      r4, r0                   ; 0206E528 0040a0e1
	bl       GameGetContext           ; 0206E52C 180200eb
	mov      r2, r0                   ; 0206E530 0020a0e1
	mov      r0, #0x14                ; 0206E534 1400a0e3
	str      r0, [sp]                 ; 0206E538 00008de5
	mov      r0, #1                   ; 0206E53C 0100a0e3
	str      r0, [sp, #4]             ; 0206E540 04008de5
	mov      r3, #0                   ; 0206E544 0030a0e3
	str      r3, [sp, #8]             ; 0206E548 08308de5
	; func pointer
	ldr      r0, [pc, #0x60]          ; 0206E54C 60009fe5
	str      r0, [sp, #0xc]           ; 0206E550 0c008de5
	str      r3, [sp, #0x10]          ; 0206E554 10308de5
	ldr      r0, [r5, #0x684]         ; 0206E558 840695e5
	ldr      r1, [r4, #0x684]         ; 0206E55C 841694e5
	ldr      r2, [r2, #0x688]         ; 0206E560 882692e5
	bl       Sub_02030E60             ; 0206E564 3d0affeb
	str      r0, [r6, #0x5e0]         ; 0206E568 e00586e5
.loc_0206E56C:
	bl       GameGetContext           ; 0206E56C 080200eb
	ldr      r0, [r0, #0x5e0]         ; 0206E570 e00590e5
	cmp      r0, #0                   ; 0206E574 000050e3
	bne      .loc_0206E590            ; 0206E578 0400001a
	mov      r0, #5                   ; 0206E57C 0500a0e3
	bl       Sub_0206CC08             ; 0206E580 a0f9ffeb
	cmp      r0, #0                   ; 0206E584 000050e3
	addne    sp, sp, #0x14            ; 0206E588 14d08d12
	popne    {r3, r4, r5, r6, pc}     ; 0206E58C 7880bd18
.loc_0206E590:
	mov      r0, #3                   ; 0206E590 0300a0e3
	bl       GameSetScene             ; 0206E594 020200eb
	bl       GameGetContext           ; 0206E598 fd0100eb
	ldr      r0, [r0, #0x554]         ; 0206E59C 540590e5
	mov      r1, #0                   ; 0206E5A0 0010a0e3
	bl       Sub_0206A838             ; 0206E5A4 a3f0ffeb
	bl       Sub_0206A80C             ; 0206E5A8 97f0ffeb
	add      sp, sp, #0x14            ; 0206E5AC 14d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0206E5B0 7880bde8
	; func pointer -> WifiNet_0206CEC4
	.word    0x0206CEC4          ; 0206E5B4


Thunk_0206E5B8::
; Thunk/veneer: forwards control to another routine
; arm at 0x0206E5B8, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0206E5B8 00c09fe5
	bx       ip                       ; 0206E5BC 1cff2fe1
	; func pointer -> Sub_02064604
	.word    0x02064604          ; 0206E5C0


Sub_0206E5C4::
; Contains a loop
; arm at 0x0206E5C4, 0x158 bytes
; calls: Sub_02064808, GameGetContext, OsGetTick, Thunk_02023F00, Sub_02064708, GameGetContextField50, Sub_0206F1D4, Sub_0206F19C ...
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0206E5C4 f8412de9
	sub      sp, sp, #0x14            ; 0206E5C8 14d04de2
	mov      r4, r0                   ; 0206E5CC 0040a0e1
	bl       Sub_02064808             ; 0206E5D0 8cd8ffeb
	cmp      r0, #0                   ; 0206E5D4 000050e3
	addeq    sp, sp, #0x14            ; 0206E5D8 14d08d02
	moveq    r0, #1                   ; 0206E5DC 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 0206E5E0 f881bd08
	bl       GameGetContext           ; 0206E5E4 ea0100eb
	ldr      r0, [r0, #0x61c]         ; 0206E5E8 1c0690e5
	cmp      r0, #0x13                ; 0206E5EC 130050e3
	beq      .loc_0206E604            ; 0206E5F0 0300000a
	bl       GameGetContext           ; 0206E5F4 e60100eb
	ldr      r0, [r0, #0x61c]         ; 0206E5F8 1c0690e5
	cmp      r0, #0x14                ; 0206E5FC 140050e3
	bne      .loc_0206E610            ; 0206E600 0200001a
.loc_0206E604:
	add      sp, sp, #0x14            ; 0206E604 14d08de2
	mov      r0, #1                   ; 0206E608 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0206E60C f881bde8
.loc_0206E610:
	cmp      r4, #0                   ; 0206E610 000054e3
	bne      .loc_0206E660            ; 0206E614 1100001a
	bl       OsGetTick                ; 0206E618 0761feeb
	mov      r4, r0                   ; 0206E61C 0040a0e1
	mov      r5, r1                   ; 0206E620 0150a0e1
	bl       GameGetContext           ; 0206E624 da0100eb
	ldr      r2, [r0, #0x7a0]         ; 0206E628 a02790e5
	ldr      r0, [r0, #0x7a4]         ; 0206E62C a40790e5
	subs     r4, r4, r2               ; 0206E630 024054e0
	sbc      r0, r5, r0               ; 0206E634 0000c5e0
	lsl      r1, r0, #6               ; 0206E638 0013a0e1
	ldr      r2, [pc, #0xd0]          ; 0206E63C d0209fe5
	mov      r3, #0                   ; 0206E640 0030a0e3
	orr      r1, r1, r4, lsr #26      ; 0206E644 241d81e1
	lsl      r0, r4, #6               ; 0206E648 0403a0e1
	bl       Thunk_02023F00           ; 0206E64C 2bd6feeb
	ldr      r2, [pc, #0xc0]          ; 0206E650 c0209fe5
	cmp      r1, #0                   ; 0206E654 000051e3
	cmpeq    r0, r2                   ; 0206E658 02005001
	bls      .loc_0206E708            ; 0206E65C 2900009a
.loc_0206E660:
	bl       GameGetContext           ; 0206E660 cb0100eb
	ldr      r0, [r0, #0x678]         ; 0206E664 780690e5
	str      r0, [sp, #8]             ; 0206E668 08008de5
	bl       Sub_02064708             ; 0206E66C 25d8ffeb
	str      r0, [sp, #0xc]           ; 0206E670 0c008de5
	bl       GameGetContext           ; 0206E674 c60100eb
	ldr      r0, [r0, #0x7c8]         ; 0206E678 c80790e5
	mov      r8, #0                   ; 0206E67C 0080a0e3
	str      r0, [sp, #0x10]          ; 0206E680 10008de5
	bl       GameGetContextField50    ; 0206E684 020200eb
	cmp      r0, #0                   ; 0206E688 000050e3
	ble      .loc_0206E6F0            ; 0206E68C 170000da
	add      r6, sp, #8               ; 0206E690 08608de2
	mov      r5, #3                   ; 0206E694 0350a0e3
	mov      r4, #0x83                ; 0206E698 8340a0e3
.loc_0206E69C:
	mov      r0, r8                   ; 0206E69C 0800a0e1
	bl       Sub_0206F1D4             ; 0206E6A0 cb0200eb
	mov      r7, r0                   ; 0206E6A4 0070a0e1
	bl       Sub_0206F19C             ; 0206E6A8 bb0200eb
	cmp      r7, r0                   ; 0206E6AC 000057e1
	beq      .loc_0206E6E0            ; 0206E6B0 0a00000a
	str      r6, [sp]                 ; 0206E6B4 00608de5
	str      r5, [sp, #4]             ; 0206E6B8 04508de5
	ldrh     r3, [r7, #0xc]           ; 0206E6BC bc30d7e1
	mov      r0, r4                   ; 0206E6C0 0400a0e1
	ldm      r7, {r1, r2}             ; 0206E6C4 060097e8
	bl       Sub_02068D94             ; 0206E6C8 b1e9ffeb
	bl       Sub_0206A80C             ; 0206E6CC 4ef0ffeb
	cmp      r0, #0                   ; 0206E6D0 000050e3
	addne    sp, sp, #0x14            ; 0206E6D4 14d08d12
	mvnne    r0, #0                   ; 0206E6D8 0000e013
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 0206E6DC f881bd18
.loc_0206E6E0:
	add      r8, r8, #1               ; 0206E6E0 018088e2
	bl       GameGetContextField50    ; 0206E6E4 ea0100eb
	cmp      r8, r0                   ; 0206E6E8 000058e1
	blt      .loc_0206E69C            ; 0206E6EC eaffffba
.loc_0206E6F0:
	bl       OsGetTick                ; 0206E6F0 d160feeb
	mov      r4, r0                   ; 0206E6F4 0040a0e1
	mov      r5, r1                   ; 0206E6F8 0150a0e1
	bl       GameGetContext           ; 0206E6FC a40100eb
	str      r4, [r0, #0x7a0]         ; 0206E700 a04780e5
	str      r5, [r0, #0x7a4]         ; 0206E704 a45780e5
.loc_0206E708:
	mov      r0, #1                   ; 0206E708 0100a0e3
	add      sp, sp, #0x14            ; 0206E70C 14d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0206E710 f881bde8
	.word    0x000082EA          ; 0206E714
	.word    0x00003A98          ; 0206E718


Sub_0206E71C::
; Contains a loop
; arm at 0x0206E71C, 0x1E0 bytes
; calls: Sub_0206F1D4, GameGetContext, Sub_020680A0, Sub_0206ED0C, Sub_02064638, Sub_020659B8, Sub_0206F268, Sub_02068D94 ...
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0206E71C f84f2de9
	sub      sp, sp, #0x18            ; 0206E720 18d04de2
	mov      r5, #0                   ; 0206E724 0050a0e3
	mov      sl, r0                   ; 0206E728 00a0a0e1
	mov      sb, r1                   ; 0206E72C 0190a0e1
	mov      r0, r5                   ; 0206E730 0500a0e1
	mov      fp, r2                   ; 0206E734 02b0a0e1
	mov      r4, #1                   ; 0206E738 0140a0e3
	bl       Sub_0206F1D4             ; 0206E73C a40200eb
	mov      r7, r0                   ; 0206E740 0070a0e1
	bl       GameGetContext           ; 0206E744 920100eb
	cmp      sb, #0                   ; 0206E748 000059e3
	ldr      r6, [r0, #0x1c]          ; 0206E74C 1c6090e5
	beq      .loc_0206E764            ; 0206E750 0300000a
	bl       GameGetContext           ; 0206E754 8e0100eb
	ldr      r1, [r0, #0x1c]          ; 0206E758 1c1090e5
	orr      r1, r1, r4, lsl sl       ; 0206E75C 141a81e1
	b        .loc_0206E774            ; 0206E760 030000ea
.loc_0206E764:
	bl       GameGetContext           ; 0206E764 8a0100eb
	mvn      r1, r4, lsl sl           ; 0206E768 141ae0e1
	ldr      r2, [r0, #0x1c]          ; 0206E76C 1c2090e5
	and      r1, r2, r1               ; 0206E770 011002e0
.loc_0206E774:
	str      r1, [r0, #0x1c]          ; 0206E774 1c1080e5
	bl       GameGetContext           ; 0206E778 850100eb
	ldr      r0, [r0, #0x1c]          ; 0206E77C 1c0090e5
	cmp      r6, r0                   ; 0206E780 000056e1
	beq      .loc_0206E790            ; 0206E784 0100000a
	mvn      r0, #0                   ; 0206E788 0000e0e3
	bl       Sub_020680A0             ; 0206E78C 43e6ffeb
.loc_0206E790:
	bl       GameGetContext           ; 0206E790 7f0100eb
	ldr      r6, [r0, #0x1c]          ; 0206E794 1c6090e5
	bl       Sub_0206ED0C             ; 0206E798 5b0100eb
	cmp      r0, #0                   ; 0206E79C 000050e3
	bne      .loc_0206E7B0            ; 0206E7A0 0200001a
	bl       Sub_02064638             ; 0206E7A4 a3d7ffeb
	mvn      r0, r4, lsl r0           ; 0206E7A8 1400e0e1
	and      r6, r6, r0               ; 0206E7AC 006006e0
.loc_0206E7B0:
	bl       Sub_020659B8             ; 0206E7B0 80dcffeb
	cmp      sb, #0                   ; 0206E7B4 000059e3
	mov      r8, #1                   ; 0206E7B8 0180a0e3
	beq      .loc_0206E7C8            ; 0206E7BC 0100000a
	cmp      r0, #0                   ; 0206E7C0 000050e3
	bne      .loc_0206E7D4            ; 0206E7C4 0200001a
.loc_0206E7C8:
	cmp      sb, #0                   ; 0206E7C8 000059e3
	cmpeq    r0, #0                   ; 0206E7CC 00005003
	movne    r8, #0                   ; 0206E7D0 0080a013
.loc_0206E7D4:
	cmp      fp, #1                   ; 0206E7D4 01005be3
	bne      .loc_0206E850            ; 0206E7D8 1c00001a
	mov      r0, sl                   ; 0206E7DC 0a00a0e1
	bl       Sub_0206F268             ; 0206E7E0 a00200eb
	mov      sl, r0                   ; 0206E7E4 00a0a0e1
	bl       GameGetContext           ; 0206E7E8 690100eb
	ldr      r0, [r0, #0x678]         ; 0206E7EC 780690e5
	cmp      r8, #0                   ; 0206E7F0 000058e3
	str      r0, [sp, #8]             ; 0206E7F4 08008de5
	str      r4, [sp, #0xc]           ; 0206E7F8 0c408de5
	add      r5, r5, #2               ; 0206E7FC 025085e2
	beq      .loc_0206E824            ; 0206E800 0700000a
	bl       GameGetContext           ; 0206E804 620100eb
	ldrb     r0, [r0, #0x30]          ; 0206E808 3000d0e5
	cmp      r0, #0                   ; 0206E80C 000050e3
	addne    r1, sp, #8               ; 0206E810 08108d12
	addne    r0, r5, #1               ; 0206E814 01008512
	strne    sb, [r1, r5, lsl #2]     ; 0206E818 05918117
	strne    r6, [r1, r0, lsl #2]     ; 0206E81C 00618117
	addne    r5, r5, #2               ; 0206E820 02508512
.loc_0206E824:
	add      r1, sp, #8               ; 0206E824 08108de2
	stm      sp, {r1, r5}             ; 0206E828 22008de8
	ldrh     r3, [sl, #0xc]           ; 0206E82C bc30dae1
	mov      r0, #0x82                ; 0206E830 8200a0e3
	ldm      sl, {r1, r2}             ; 0206E834 06009ae8
	bl       Sub_02068D94             ; 0206E838 55e9ffeb
	bl       Sub_0206A80C             ; 0206E83C f2efffeb
	cmp      r0, #0                   ; 0206E840 000050e3
	addne    sp, sp, #0x18            ; 0206E844 18d08d12
	movne    r0, #0                   ; 0206E848 0000a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206E84C f88fbd18
.loc_0206E850:
	cmp      r8, #0                   ; 0206E850 000058e3
	beq      .loc_0206E8F0            ; 0206E854 2500000a
	bl       GameGetContext           ; 0206E858 4d0100eb
	ldrb     r0, [r0, #0x30]          ; 0206E85C 3000d0e5
	cmp      r0, #1                   ; 0206E860 010050e3
	beq      .loc_0206E8F0            ; 0206E864 2100000a
	bl       GameGetContext           ; 0206E868 490100eb
	strb     r4, [r0, #0x30]          ; 0206E86C 3040c0e5
	bl       GameGetContext           ; 0206E870 470100eb
	ldr      r0, [r0, #0x678]         ; 0206E874 780690e5
	mov      r5, #0                   ; 0206E878 0050a0e3
	str      r0, [sp, #8]             ; 0206E87C 08008de5
	str      r4, [sp, #0xc]           ; 0206E880 0c408de5
	str      sb, [sp, #0x10]          ; 0206E884 10908de5
	str      r6, [sp, #0x14]          ; 0206E888 14608de5
	bl       GameGetContextField50    ; 0206E88C 800100eb
	cmp      r0, #0                   ; 0206E890 000050e3
	ble      .loc_0206E8F0            ; 0206E894 150000da
	add      r8, sp, #8               ; 0206E898 08808de2
	mov      r6, #4                   ; 0206E89C 0460a0e3
	mov      r4, #0x82                ; 0206E8A0 8240a0e3
.loc_0206E8A4:
	mov      r0, r5                   ; 0206E8A4 0500a0e1
	bl       Sub_0206F1D4             ; 0206E8A8 490200eb
	cmp      r0, r7                   ; 0206E8AC 070050e1
	beq      .loc_0206E8E0            ; 0206E8B0 0a00000a
	str      r8, [sp]                 ; 0206E8B4 00808de5
	str      r6, [sp, #4]             ; 0206E8B8 04608de5
	ldrh     r3, [r0, #0xc]           ; 0206E8BC bc30d0e1
	ldm      r0, {r1, r2}             ; 0206E8C0 060090e8
	mov      r0, r4                   ; 0206E8C4 0400a0e1
	bl       Sub_02068D94             ; 0206E8C8 31e9ffeb
	bl       Sub_0206A80C             ; 0206E8CC ceefffeb
	cmp      r0, #0                   ; 0206E8D0 000050e3
	addne    sp, sp, #0x18            ; 0206E8D4 18d08d12
	movne    r0, #0                   ; 0206E8D8 0000a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206E8DC f88fbd18
.loc_0206E8E0:
	add      r5, r5, #1               ; 0206E8E0 015085e2
	bl       GameGetContextField50    ; 0206E8E4 6a0100eb
	cmp      r5, r0                   ; 0206E8E8 000055e1
	blt      .loc_0206E8A4            ; 0206E8EC ecffffba
.loc_0206E8F0:
	mov      r0, #1                   ; 0206E8F0 0100a0e3
	add      sp, sp, #0x18            ; 0206E8F4 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206E8F8 f88fbde8


Sub_0206E8FC::
; Contains a loop
; arm at 0x0206E8FC, 0x158 bytes
; calls: GameGetContext, Sub_020311AC, GameSetScene, Sub_0206AA70, Sub_0206A80C, Sub_020381F4, Sub_0206A838, Format_02068604 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0206E8FC 38402de9
	bl       GameGetContext           ; 0206E900 230100eb
	ldr      r0, [r0, #0x5e0]         ; 0206E904 e00590e5
	cmp      r0, #0                   ; 0206E908 000050e3
	beq      .loc_0206E91C            ; 0206E90C 0200000a
	bl       GameGetContext           ; 0206E910 1f0100eb
	ldr      r0, [r0, #0x5e0]         ; 0206E914 e00590e5
	bl       Sub_020311AC             ; 0206E918 230affeb
.loc_0206E91C:
	bl       GameGetContext           ; 0206E91C 1c0100eb
	ldr      r0, [r0, #0x798]         ; 0206E920 980790e5
	cmp      r0, #0                   ; 0206E924 000050e3
	beq      .loc_0206E938            ; 0206E928 0200000a
	mov      r0, #0xc                 ; 0206E92C 0c00a0e3
.loc_0206E930:
	bl       GameSetScene             ; 0206E930 1b0100eb
	b        .loc_0206EA28            ; 0206E934 3b0000ea
.loc_0206E938:
	bl       GameGetContext           ; 0206E938 150100eb
	ldrb     r0, [r0, #0x15]          ; 0206E93C 1500d0e5
	cmp      r0, #0                   ; 0206E940 000050e3
	bne      .loc_0206E950            ; 0206E944 0100001a
	mov      r0, #2                   ; 0206E948 0200a0e3
	b        .loc_0206E930            ; 0206E94C f7ffffea
.loc_0206E950:
	bl       GameGetContext           ; 0206E950 0f0100eb
	ldrb     r0, [r0, #0x15]          ; 0206E954 1500d0e5
	cmp      r0, #1                   ; 0206E958 010050e3
	bne      .loc_0206E994            ; 0206E95C 0c00001a
	mov      r0, #3                   ; 0206E960 0300a0e3
	bl       GameSetScene             ; 0206E964 0e0100eb
	mov      r4, #0                   ; 0206E968 0040a0e3
	mov      r5, #1                   ; 0206E96C 0150a0e3
	mov      r0, r4                   ; 0206E970 0400a0e1
	mov      r1, r5                   ; 0206E974 0510a0e1
	mov      r2, r4                   ; 0206E978 0420a0e1
	bl       Sub_0206AA70             ; 0206E97C 3bf0ffeb
	bl       Sub_0206A80C             ; 0206E980 a1efffeb
	cmp      r0, #0                   ; 0206E984 000050e3
	movne    r5, r4                   ; 0206E988 0450a011
	mov      r0, r5                   ; 0206E98C 0500a0e1
	pop      {r3, r4, r5, pc}         ; 0206E990 3880bde8
.loc_0206E994:
	bl       GameGetContext           ; 0206E994 fe0000eb
	ldrb     r0, [r0, #0x15]          ; 0206E998 1500d0e5
	cmp      r0, #2                   ; 0206E99C 020050e3
	bne      .loc_0206E9C0            ; 0206E9A0 0600001a
	mov      r0, #0xd                 ; 0206E9A4 0d00a0e3
	bl       GameSetScene             ; 0206E9A8 fd0000eb
	bl       GameGetContext           ; 0206E9AC f80000eb
	mov      r1, #1                   ; 0206E9B0 0110a0e3
	strb     r1, [r0, #0xd]           ; 0206E9B4 0d10c0e5
	mov      r0, r1                   ; 0206E9B8 0100a0e1
	pop      {r3, r4, r5, pc}         ; 0206E9BC 3880bde8
.loc_0206E9C0:
	bl       GameGetContext           ; 0206E9C0 f30000eb
	ldrb     r0, [r0, #0x15]          ; 0206E9C4 1500d0e5
	cmp      r0, #3                   ; 0206E9C8 030050e3
	bne      .loc_0206EA28            ; 0206E9CC 1500001a
	bl       GameGetContext           ; 0206E9D0 ef0000eb
	mov      r4, r0                   ; 0206E9D4 0040a0e1
	bl       GameGetContext           ; 0206E9D8 ed0000eb
	mov      r1, r0                   ; 0206E9DC 0010a0e1
	ldr      r0, [r4]                 ; 0206E9E0 000094e5
	ldr      r1, [r1, #0x554]         ; 0206E9E4 541591e5
	bl       Sub_020381F4             ; 0206E9E8 0126ffeb
	cmp      r0, #0                   ; 0206E9EC 000050e3
	beq      .loc_0206EA20            ; 0206E9F0 0a00000a
	mov      r0, #3                   ; 0206E9F4 0300a0e3
	bl       GameSetScene             ; 0206E9F8 e90000eb
	bl       GameGetContext           ; 0206E9FC e40000eb
	mov      r4, #0                   ; 0206EA00 0040a0e3
	ldr      r0, [r0, #0x554]         ; 0206EA04 540590e5
	mov      r1, r4                   ; 0206EA08 0410a0e1
	bl       Sub_0206A838             ; 0206EA0C 89efffeb
	bl       Sub_0206A80C             ; 0206EA10 7defffeb
	cmp      r0, #0                   ; 0206EA14 000050e3
	movne    r0, r4                   ; 0206EA18 0400a011
	popne    {r3, r4, r5, pc}         ; 0206EA1C 3880bd18
.loc_0206EA20:
	mov      r0, #1                   ; 0206EA20 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0206EA24 3880bde8
.loc_0206EA28:
	bl       GameGetContext           ; 0206EA28 d90000eb
	mov      r4, #0                   ; 0206EA2C 0040a0e3
	str      r4, [r0, #0x67c]         ; 0206EA30 7c4680e5
	bl       GameGetContext           ; 0206EA34 d60000eb
	ldr      r0, [r0, #0x67c]         ; 0206EA38 7c0690e5
	bl       Format_02068604          ; 0206EA3C f0e6ffeb
	bl       Sub_0206CC08             ; 0206EA40 70f8ffeb
	cmp      r0, #0                   ; 0206EA44 000050e3
	moveq    r4, #1                   ; 0206EA48 0140a003
	mov      r0, r4                   ; 0206EA4C 0400a0e1
	pop      {r3, r4, r5, pc}         ; 0206EA50 3880bde8


Timer_0206EA54::
; General logic (not yet identified)
; arm at 0x0206EA54, 0x68 bytes, class: timer
; calls: GameGetContext, OsGetTick
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0206EA54 f8402de9
	mov      r7, r0                   ; 0206EA58 0070a0e1
	mov      r6, r1                   ; 0206EA5C 0160a0e1
	mov      r5, r2                   ; 0206EA60 0250a0e1
	bl       GameGetContext           ; 0206EA64 ca0000eb
	mov      r4, #0                   ; 0206EA68 0040a0e3
	strb     r4, [r0, #0x30]          ; 0206EA6C 3040c0e5
	bl       GameGetContext           ; 0206EA70 c70000eb
	str      r7, [r0, #0x2c]          ; 0206EA74 2c7080e5
	bl       GameGetContext           ; 0206EA78 c50000eb
	str      r6, [r0, #0x34]          ; 0206EA7C 346080e5
	bl       GameGetContext           ; 0206EA80 c30000eb
	str      r5, [r0, #0x38]          ; 0206EA84 385080e5
	bl       GameGetContext           ; 0206EA88 c10000eb
	str      r4, [r0, #0x20]          ; 0206EA8C 204080e5
	str      r4, [r0, #0x24]          ; 0206EA90 244080e5
	bl       OsGetTick                ; 0206EA94 e85ffeeb
	mov      r5, r1                   ; 0206EA98 0150a0e1
	mov      r4, r0                   ; 0206EA9C 0040a0e1
	bl       GameGetContext           ; 0206EAA0 bb0000eb
	str      r4, [r0, #0x3c]          ; 0206EAA4 3c4080e5
	str      r5, [r0, #0x40]          ; 0206EAA8 405080e5
	bl       GameGetContext           ; 0206EAAC b80000eb
	mov      r1, #1                   ; 0206EAB0 0110a0e3
	str      r1, [r0, #0x48]          ; 0206EAB4 481080e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0206EAB8 f880bde8


Sub_0206EABC::
; General logic (not yet identified)
; arm at 0x0206EABC, 0xAC bytes
; calls: GameGetContext, Timer_0206EA54, Sub_020659B8, Sub_0206F744, Sub_0206EB68
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0206EABC 38402de9
	bl       GameGetContext           ; 0206EAC0 b30000eb
	ldr      r0, [r0, #0x48]          ; 0206EAC4 480090e5
	cmp      r0, #0                   ; 0206EAC8 000050e3
	moveq    r0, #0                   ; 0206EACC 0000a003
	popeq    {r3, r4, r5, pc}         ; 0206EAD0 3880bd08
	bl       GameGetContext           ; 0206EAD4 ae0000eb
	ldr      r0, [r0, #0x44]          ; 0206EAD8 440090e5
	cmp      r0, #0                   ; 0206EADC 000050e3
	beq      .loc_0206EB18            ; 0206EAE0 0c00000a
	bl       GameGetContext           ; 0206EAE4 aa0000eb
	mov      r5, r0                   ; 0206EAE8 0050a0e1
	bl       GameGetContext           ; 0206EAEC a80000eb
	mov      r4, r0                   ; 0206EAF0 0040a0e1
	bl       GameGetContext           ; 0206EAF4 a60000eb
	mov      r2, r0                   ; 0206EAF8 0020a0e1
	ldr      r0, [r5, #0x2c]          ; 0206EAFC 2c0095e5
	ldr      r1, [r4, #0x34]          ; 0206EB00 341094e5
	ldr      r2, [r2, #0x38]          ; 0206EB04 382092e5
	bl       Timer_0206EA54           ; 0206EB08 d1ffffeb
	bl       GameGetContext           ; 0206EB0C a00000eb
	mov      r1, #0                   ; 0206EB10 0010a0e3
	str      r1, [r0, #0x44]          ; 0206EB14 441080e5
.loc_0206EB18:
	bl       GameGetContext           ; 0206EB18 9d0000eb
	ldr      r4, [r0, #0x2c]          ; 0206EB1C 2c4090e5
	cmp      r4, #0xff                ; 0206EB20 ff0054e3
	moveq    r0, #0                   ; 0206EB24 0000a003
	popeq    {r3, r4, r5, pc}         ; 0206EB28 3880bd08
	bl       Sub_020659B8             ; 0206EB2C a1dbffeb
	cmp      r4, #0                   ; 0206EB30 000054e3
	cmpne    r0, #0                   ; 0206EB34 00005013
	bne      .loc_0206EB48            ; 0206EB38 0200001a
	cmp      r4, #0                   ; 0206EB3C 000054e3
	cmpeq    r0, #0                   ; 0206EB40 00005003
	bne      .loc_0206EB58            ; 0206EB44 0300001a
.loc_0206EB48:
	mov      r0, #0                   ; 0206EB48 0000a0e3
	bl       Sub_0206F744             ; 0206EB4C fc0200eb
	mov      r0, #1                   ; 0206EB50 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0206EB54 3880bde8
.loc_0206EB58:
	mov      r0, r4                   ; 0206EB58 0400a0e1
	bl       Sub_0206EB68             ; 0206EB5C 010000eb
	mov      r0, #1                   ; 0206EB60 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0206EB64 3880bde8


Sub_0206EB68::
; General logic (not yet identified)
; arm at 0x0206EB68, 0x1A4 bytes
; calls: Sub_0206EE10, Sub_0206F19C, Sub_0206E71C, GameGetContext, OsGetTick, Thunk_02023F00, Sub_0206F1D4, Sub_02068D94 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0206EB68 f0412de9
	sub      sp, sp, #0x18            ; 0206EB6C 18d04de2
	mov      r6, r0                   ; 0206EB70 0060a0e1
	bl       Sub_0206EE10             ; 0206EB74 a50000eb
	cmp      r0, #2                   ; 0206EB78 020050e3
	bne      .loc_0206EB9C            ; 0206EB7C 0600001a
	bl       Sub_0206F19C             ; 0206EB80 850100eb
	ldrb     r0, [r0, #0x16]          ; 0206EB84 1600d0e5
	mov      r1, r6                   ; 0206EB88 0610a0e1
	mov      r2, #0                   ; 0206EB8C 0020a0e3
	bl       Sub_0206E71C             ; 0206EB90 e1feffeb
	add      sp, sp, #0x18            ; 0206EB94 18d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0206EB98 f081bde8
.loc_0206EB9C:
	bl       GameGetContext           ; 0206EB9C 7c0000eb
	ldr      r0, [r0, #0x61c]         ; 0206EBA0 1c0690e5
	cmp      r0, #1                   ; 0206EBA4 010050e3
	addne    sp, sp, #0x18            ; 0206EBA8 18d08d12
	movne    r0, #1                   ; 0206EBAC 0100a013
	popne    {r4, r5, r6, r7, r8, pc} ; 0206EBB0 f081bd18
	bl       GameGetContext           ; 0206EBB4 760000eb
	ldrb     r0, [r0, #0x30]          ; 0206EBB8 3000d0e5
	cmp      r0, #0                   ; 0206EBBC 000050e3
	beq      .loc_0206EC24            ; 0206EBC0 1700000a
	bl       OsGetTick                ; 0206EBC4 9c5ffeeb
	mov      r8, r0                   ; 0206EBC8 0080a0e1
	mov      r5, r1                   ; 0206EBCC 0150a0e1
	bl       GameGetContext           ; 0206EBD0 6f0000eb
	mov      r7, r0                   ; 0206EBD4 0070a0e1
	bl       GameGetContext           ; 0206EBD8 6d0000eb
	mov      r4, r0                   ; 0206EBDC 0040a0e1
	ldr      r0, [r7, #0x20]          ; 0206EBE0 200097e5
	ldr      r1, [r7, #0x24]          ; 0206EBE4 241097e5
	subs     r2, r8, r0               ; 0206EBE8 002058e0
	sbc      r0, r5, r1               ; 0206EBEC 0100c5e0
	lsl      r1, r0, #6               ; 0206EBF0 0013a0e1
	orr      r1, r1, r2, lsr #26      ; 0206EBF4 221d81e1
	lsl      r0, r2, #6               ; 0206EBF8 0203a0e1
	ldr      r2, [pc, #0x100]         ; 0206EBFC 00219fe5
	mov      r3, #0                   ; 0206EC00 0030a0e3
	bl       Thunk_02023F00           ; 0206EC04 bdd4feeb
	ldr      r3, [r4, #0x7d0]         ; 0206EC08 d03794e5
	ldr      r2, [r4, #0x7cc]         ; 0206EC0C cc2794e5
	cmp      r1, r3                   ; 0206EC10 030051e1
	cmpeq    r0, r2                   ; 0206EC14 02005001
	addlo    sp, sp, #0x18            ; 0206EC18 18d08d32
	movlo    r0, #1                   ; 0206EC1C 0100a033
	poplo    {r4, r5, r6, r7, r8, pc} ; 0206EC20 f081bd38
.loc_0206EC24:
	bl       OsGetTick                ; 0206EC24 845ffeeb
	mov      r4, r0                   ; 0206EC28 0040a0e1
	mov      r7, r1                   ; 0206EC2C 0170a0e1
	bl       GameGetContext           ; 0206EC30 570000eb
	ldr      r2, [r0, #0x20]          ; 0206EC34 202090e5
	mov      r5, #0                   ; 0206EC38 0050a0e3
	ldr      r0, [r0, #0x24]          ; 0206EC3C 240090e5
	subs     r4, r4, r2               ; 0206EC40 024054e0
	sbc      r0, r7, r0               ; 0206EC44 0000c7e0
	lsl      r1, r0, #6               ; 0206EC48 0013a0e1
	ldr      r2, [pc, #0xb0]          ; 0206EC4C b0209fe5
	mov      r3, r5                   ; 0206EC50 0530a0e1
	orr      r1, r1, r4, lsr #26      ; 0206EC54 241d81e1
	lsl      r0, r4, #6               ; 0206EC58 0403a0e1
	bl       Thunk_02023F00           ; 0206EC5C a7d4feeb
	ldr      r7, [pc, #0xa0]          ; 0206EC60 a0709fe5
	cmp      r1, #0                   ; 0206EC64 000051e3
	cmpeq    r0, r7                   ; 0206EC68 07005001
	bls      .loc_0206ECF8            ; 0206EC6C 2100009a
	bl       Sub_0206F19C             ; 0206EC70 490100eb
	mov      r8, r0                   ; 0206EC74 0080a0e1
	mov      r0, r5                   ; 0206EC78 0500a0e1
	bl       Sub_0206F1D4             ; 0206EC7C 540100eb
	mov      r4, r0                   ; 0206EC80 0040a0e1
	bl       GameGetContext           ; 0206EC84 420000eb
	ldr      r0, [r0, #0x678]         ; 0206EC88 780690e5
	add      r2, sp, #8               ; 0206EC8C 08208de2
	str      r0, [sp, #8]             ; 0206EC90 08008de5
	str      r6, [sp, #0x10]          ; 0206EC94 10608de5
	str      r5, [sp, #0xc]           ; 0206EC98 0c508de5
	ldrb     r3, [r8, #0x16]          ; 0206EC9C 1630d8e5
	mov      r1, #4                   ; 0206ECA0 0410a0e3
	mov      r0, #0x82                ; 0206ECA4 8200a0e3
	str      r3, [sp, #0x14]          ; 0206ECA8 14308de5
	str      r2, [sp]                 ; 0206ECAC 00208de5
	str      r1, [sp, #4]             ; 0206ECB0 04108de5
	ldrh     r3, [r4, #0xc]           ; 0206ECB4 bc30d4e1
	ldm      r4, {r1, r2}             ; 0206ECB8 060094e8
	bl       Sub_02068D94             ; 0206ECBC 34e8ffeb
	bl       Sub_0206A80C             ; 0206ECC0 d1eeffeb
	cmp      r0, #0                   ; 0206ECC4 000050e3
	addne    sp, sp, #0x18            ; 0206ECC8 18d08d12
	movne    r0, r5                   ; 0206ECCC 0500a011
	popne    {r4, r5, r6, r7, r8, pc} ; 0206ECD0 f081bd18
	bl       OsGetTick                ; 0206ECD4 585ffeeb
	mov      r4, r0                   ; 0206ECD8 0040a0e1
	mov      r6, r1                   ; 0206ECDC 0160a0e1
	bl       GameGetContext           ; 0206ECE0 2b0000eb
	str      r4, [r0, #0x20]          ; 0206ECE4 204080e5
	str      r6, [r0, #0x24]          ; 0206ECE8 246080e5
	bl       GameGetContext           ; 0206ECEC 280000eb
	str      r7, [r0, #0x7cc]         ; 0206ECF0 cc7780e5
	str      r5, [r0, #0x7d0]         ; 0206ECF4 d05780e5
.loc_0206ECF8:
	mov      r0, #1                   ; 0206ECF8 0100a0e3
	add      sp, sp, #0x18            ; 0206ECFC 18d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0206ED00 f081bde8
	.word    0x000082EA          ; 0206ED04
	.word    0x00000BB8          ; 0206ED08


Sub_0206ED0C::
; General logic (not yet identified)
; arm at 0x0206ED0C, 0x48 bytes
; calls: Sub_02064808, GameGetContext
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0206ED0C 08402de9
	bl       Sub_02064808             ; 0206ED10 bcd6ffeb
	cmp      r0, #0                   ; 0206ED14 000050e3
	beq      .loc_0206ED4C            ; 0206ED18 0b00000a
	bl       GameGetContext           ; 0206ED1C 1c0000eb
	ldr      r0, [r0, #0x61c]         ; 0206ED20 1c0690e5
	cmp      r0, #0xd                 ; 0206ED24 0d0050e3
	beq      .loc_0206ED3C            ; 0206ED28 0300000a
	bl       GameGetContext           ; 0206ED2C 180000eb
	ldr      r0, [r0, #0x61c]         ; 0206ED30 1c0690e5
	cmp      r0, #0x16                ; 0206ED34 160050e3
	bne      .loc_0206ED44            ; 0206ED38 0100001a
.loc_0206ED3C:
	mov      r0, #1                   ; 0206ED3C 0100a0e3
	pop      {r3, pc}                 ; 0206ED40 0880bde8
.loc_0206ED44:
	mov      r0, #0                   ; 0206ED44 0000a0e3
	pop      {r3, pc}                 ; 0206ED48 0880bde8
.loc_0206ED4C:
	mov      r0, #1                   ; 0206ED4C 0100a0e3
	pop      {r3, pc}                 ; 0206ED50 0880bde8


Sub_0206ED54::
; General logic (not yet identified)
; arm at 0x0206ED54, 0x20 bytes
; calls: GameGetContext
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0206ED54 08402de9
	bl       GameGetContext           ; 0206ED58 0d0000eb
	ldr      r0, [r0, #0x61c]         ; 0206ED5C 1c0690e5
	sub      r0, r0, #9               ; 0206ED60 090040e2
	cmp      r0, #2                   ; 0206ED64 020050e3
	movls    r0, #1                   ; 0206ED68 0100a093
	movhi    r0, #0                   ; 0206ED6C 0000a083
	pop      {r3, pc}                 ; 0206ED70 0880bde8


Timer_0206ED74::
; General logic (not yet identified)
; arm at 0x0206ED74, 0x20 bytes, class: timer
; calls: OsGetTick
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0206ED74 10402de9
	ldr      r4, [pc, #0x10]          ; 0206ED78 10409fe5
	str      r0, [r4, #4]             ; 0206ED7C 040084e5
	bl       OsGetTick                ; 0206ED80 2d5ffeeb
	str      r0, [r4, #0x18]          ; 0206ED84 180084e5
	str      r1, [r4, #0x1c]          ; 0206ED88 1c1084e5
	pop      {r4, pc}                 ; 0206ED8C 1080bde8
	.word    0x02169110          ; 0206ED90


GameGetContext::
; Returns the main game context pointer (the object stored at global+4).
; Called from ~170 places.
; arm at 0x0206ED94, 0x10 bytes, class: timer
; called from 120 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0206ED94 04009fe5
	ldr      r0, [r0, #4]             ; 0206ED98 040090e5
	bx       lr                       ; 0206ED9C 1eff2fe1
	.word    0x02169110          ; 0206EDA0


GameSetScene::
; Stores a new value at game context +0x61C and runs the transition handler
; when it changed (inferred: scene/mode id).
; arm at 0x0206EDA4, 0x38 bytes, class: timer
; calls: GameSub_0206F8E4
; called from 30 known site(s)
	.arm
	push     {r4, lr}                 ; 0206EDA4 10402de9
	ldr      r1, [pc, #0x28]          ; 0206EDA8 28109fe5
	mov      r4, r0                   ; 0206EDAC 0040a0e1
	ldr      r0, [r1, #4]             ; 0206EDB0 040091e5
	ldr      r0, [r0, #0x61c]         ; 0206EDB4 1c0690e5
	cmp      r0, r4                   ; 0206EDB8 040050e1
	beq      .loc_0206EDC8            ; 0206EDBC 0100000a
	mov      r1, r4                   ; 0206EDC0 0410a0e1
	bl       GameSub_0206F8E4         ; 0206EDC4 c60200eb
.loc_0206EDC8:
	ldr      r0, [pc, #8]             ; 0206EDC8 08009fe5
	ldr      r0, [r0, #4]             ; 0206EDCC 040090e5
	str      r4, [r0, #0x61c]         ; 0206EDD0 1c4680e5
	pop      {r4, pc}                 ; 0206EDD4 1080bde8
	.word    0x02169110          ; 0206EDD8


Sub_0206EDDC::
; General logic (not yet identified)
; arm at 0x0206EDDC, 0x34 bytes
; calls: GameGetContext, Sub_0204C144
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 0206EDDC 08402de9
	ldr      r1, [pc, #0x24]          ; 0206EDE0 24109fe5
	ldr      r1, [r1, #4]             ; 0206EDE4 041091e5
	strb     r0, [r1, #0x16]          ; 0206EDE8 1600c1e5
	bl       GameGetContext           ; 0206EDEC e8ffffeb
	ldr      r0, [r0, #0x10]          ; 0206EDF0 100090e5
	cmp      r0, #0                   ; 0206EDF4 000050e3
	popeq    {r3, pc}                 ; 0206EDF8 0880bd08
	bl       GameGetContext           ; 0206EDFC e4ffffeb
	ldr      r0, [r0, #0x10]          ; 0206EE00 100090e5
	bl       Sub_0204C144             ; 0206EE04 ce74ffeb
	pop      {r3, pc}                 ; 0206EE08 0880bde8
	.word    0x02169110          ; 0206EE0C


Sub_0206EE10::
; General logic (not yet identified)
; arm at 0x0206EE10, 0x10 bytes
; calls: GameGetContext
; called from 9 known site(s)
	.arm
	push     {r3, lr}                 ; 0206EE10 08402de9
	bl       GameGetContext           ; 0206EE14 deffffeb
	ldrb     r0, [r0, #0x16]          ; 0206EE18 1600d0e5
	pop      {r3, pc}                 ; 0206EE1C 0880bde8


Sub_0206EE20::
; General logic (not yet identified)
; arm at 0x0206EE20, 0x1C bytes
; calls: GameGetContext
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0206EE20 08402de9
	bl       GameGetContext           ; 0206EE24 daffffeb
	ldr      r0, [r0, #0x7b0]         ; 0206EE28 b00790e5
	cmp      r0, #1                   ; 0206EE2C 010050e3
	movne    r0, #1                   ; 0206EE30 0100a013
	moveq    r0, #0                   ; 0206EE34 0000a003
	pop      {r3, pc}                 ; 0206EE38 0880bde8


Timer_0206EE3C::
; Contains a loop
; arm at 0x0206EE3C, 0x38 bytes, class: timer
; calls: GameGetContextField50, Sub_0206F1D4, Timer_020703E4
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 0206EE3C 10402de9
	mov      r4, #0                   ; 0206EE40 0040a0e3
	bl       GameGetContextField50    ; 0206EE44 120000eb
	cmp      r0, #0                   ; 0206EE48 000050e3
	pople    {r4, pc}                 ; 0206EE4C 1080bdd8
.loc_0206EE50:
	mov      r0, r4                   ; 0206EE50 0400a0e1
	bl       Sub_0206F1D4             ; 0206EE54 de0000eb
	ldrb     r0, [r0, #0x16]          ; 0206EE58 1600d0e5
	bl       Timer_020703E4           ; 0206EE5C 600500eb
	add      r4, r4, #1               ; 0206EE60 014084e2
	bl       GameGetContextField50    ; 0206EE64 0a0000eb
	cmp      r4, r0                   ; 0206EE68 000054e1
	blt      .loc_0206EE50            ; 0206EE6C f7ffffba
	pop      {r4, pc}                 ; 0206EE70 1080bde8


Sub_0206EE74::
; General logic (not yet identified)
; arm at 0x0206EE74, 0x20 bytes
; calls: GameGetContext, MiCpuFill8
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 0206EE74 08402de9
	bl       GameGetContext           ; 0206EE78 c5ffffeb
	ldr      r2, [pc, #0xc]           ; 0206EE7C 0c209fe5
	add      r0, r0, #0x50            ; 0206EE80 500080e2
	mov      r1, #0                   ; 0206EE84 0010a0e3
	bl       MiCpuFill8               ; 0206EE88 3e64feeb
	pop      {r3, pc}                 ; 0206EE8C 0880bde8
	.word    0x00000504          ; 0206EE90


GameGetContextField50::
; Returns game_get_context()->field_0x50 (purpose not yet identified).
; arm at 0x0206EE94, 0x10 bytes
; calls: GameGetContext
; called from 30 known site(s)
	.arm
	push     {r3, lr}                 ; 0206EE94 08402de9
	bl       GameGetContext           ; 0206EE98 bdffffeb
	ldr      r0, [r0, #0x50]          ; 0206EE9C 500090e5
	pop      {r3, pc}                 ; 0206EEA0 0880bde8


Sub_0206EEA4::
; Uses multiply instructions
; Contains a loop
; arm at 0x0206EEA4, 0xB0 bytes
; calls: GameGetContext
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0206EEA4 f0412de9
	mov      r5, r0                   ; 0206EEA8 0050a0e1
	bl       GameGetContext           ; 0206EEAC b8ffffeb
	ldr      r0, [r0, #0x50]          ; 0206EEB0 500090e5
	cmp      r0, #0x20                ; 0206EEB4 200050e3
	moveq    r0, #0                   ; 0206EEB8 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 0206EEBC f081bd08
	bl       GameGetContext           ; 0206EEC0 b3ffffeb
	ldr      r4, [r0, #0x50]          ; 0206EEC4 504090e5
	cmp      r4, #0                   ; 0206EEC8 000054e3
	ble      .loc_0206EF1C            ; 0206EECC 120000da
	mov      r6, #0x28                ; 0206EED0 2860a0e3
	mov      r7, r6                   ; 0206EED4 0670a0e1
.loc_0206EED8:
	bl       GameGetContext           ; 0206EED8 adffffeb
	mov      r8, r0                   ; 0206EEDC 0080a0e1
	bl       GameGetContext           ; 0206EEE0 abffffeb
	sub      r1, r4, #1               ; 0206EEE4 011044e2
	mla      r2, r4, r6, r8           ; 0206EEE8 948622e0
	mla      r0, r1, r7, r0           ; 0206EEEC 910720e0
	add      lr, r0, #0x54            ; 0206EEF0 54e080e2
	add      ip, r2, #0x54            ; 0206EEF4 54c082e2
	sub      r4, r4, #1               ; 0206EEF8 014044e2
	cmp      r4, #0                   ; 0206EEFC 000054e3
	ldm      lr!, {r0, r1, r2, r3}    ; 0206EF00 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 0206EF04 0f00ace8
	ldm      lr!, {r0, r1, r2, r3}    ; 0206EF08 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 0206EF0C 0f00ace8
	ldm      lr, {r0, r1}             ; 0206EF10 03009ee8
	stm      ip, {r0, r1}             ; 0206EF14 03008ce8
	bgt      .loc_0206EED8            ; 0206EF18 eeffffca
.loc_0206EF1C:
	bl       GameGetContext           ; 0206EF1C 9cffffeb
	add      r4, r0, #0x54            ; 0206EF20 544080e2
	ldm      r5!, {r0, r1, r2, r3}    ; 0206EF24 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 0206EF28 0f00a4e8
	ldm      r5!, {r0, r1, r2, r3}    ; 0206EF2C 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 0206EF30 0f00a4e8
	ldm      r5, {r0, r1}             ; 0206EF34 030095e8
	stm      r4, {r0, r1}             ; 0206EF38 030084e8
	bl       GameGetContext           ; 0206EF3C 94ffffeb
	ldr      r1, [r0, #0x50]          ; 0206EF40 501090e5
	add      r1, r1, #1               ; 0206EF44 011081e2
	str      r1, [r0, #0x50]          ; 0206EF48 501080e5
	mov      r0, #1                   ; 0206EF4C 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0206EF50 f081bde8


Sub_0206EF54::
; Uses multiply instructions
; arm at 0x0206EF54, 0x68 bytes
; calls: GameGetContext
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0206EF54 38402de9
	mov      r5, r0                   ; 0206EF58 0050a0e1
	bl       GameGetContext           ; 0206EF5C 8cffffeb
	ldr      r0, [r0, #0x50]          ; 0206EF60 500090e5
	cmp      r0, #0x20                ; 0206EF64 200050e3
	moveq    r0, #0                   ; 0206EF68 0000a003
	popeq    {r3, r4, r5, pc}         ; 0206EF6C 3880bd08
	bl       GameGetContext           ; 0206EF70 87ffffeb
	mov      r4, r0                   ; 0206EF74 0040a0e1
	bl       GameGetContext           ; 0206EF78 85ffffeb
	ldr      r1, [r0, #0x50]          ; 0206EF7C 501090e5
	mov      r0, #0x28                ; 0206EF80 2800a0e3
	mla      r0, r1, r0, r4           ; 0206EF84 914020e0
	add      ip, r0, #0x54            ; 0206EF88 54c080e2
	ldm      r5!, {r0, r1, r2, r3}    ; 0206EF8C 0f00b5e8
	stm      ip!, {r0, r1, r2, r3}    ; 0206EF90 0f00ace8
	ldm      r5!, {r0, r1, r2, r3}    ; 0206EF94 0f00b5e8
	stm      ip!, {r0, r1, r2, r3}    ; 0206EF98 0f00ace8
	ldm      r5, {r0, r1}             ; 0206EF9C 030095e8
	stm      ip, {r0, r1}             ; 0206EFA0 03008ce8
	bl       GameGetContext           ; 0206EFA4 7affffeb
	ldr      r1, [r0, #0x50]          ; 0206EFA8 501090e5
	add      r1, r1, #1               ; 0206EFAC 011081e2
	str      r1, [r0, #0x50]          ; 0206EFB0 501080e5
	mov      r0, #1                   ; 0206EFB4 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0206EFB8 3880bde8


Sub_0206EFBC::
; Uses multiply instructions
; Contains a loop
; arm at 0x0206EFBC, 0xF0 bytes
; calls: GameGetContext
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0206EFBC f8402de9
	mov      r5, r0                   ; 0206EFC0 0050a0e1
	bl       GameGetContext           ; 0206EFC4 72ffffeb
	ldr      r0, [r0, #0x50]          ; 0206EFC8 500090e5
	cmp      r0, #0                   ; 0206EFCC 000050e3
	moveq    r0, #0                   ; 0206EFD0 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 0206EFD4 f880bd08
	mov      r4, #0                   ; 0206EFD8 0040a0e3
	bl       GameGetContext           ; 0206EFDC 6cffffeb
	ldr      r0, [r0, #0x50]          ; 0206EFE0 500090e5
	cmp      r0, #0                   ; 0206EFE4 000050e3
	ble      .loc_0206F018            ; 0206EFE8 0a0000da
	mov      r6, #0x28                ; 0206EFEC 2860a0e3
.loc_0206EFF0:
	bl       GameGetContext           ; 0206EFF0 67ffffeb
	mla      r0, r4, r6, r0           ; 0206EFF4 940620e0
	ldrb     r0, [r0, #0x6a]          ; 0206EFF8 6a00d0e5
	cmp      r5, r0                   ; 0206EFFC 000055e1
	beq      .loc_0206F018            ; 0206F000 0400000a
	add      r4, r4, #1               ; 0206F004 014084e2
	bl       GameGetContext           ; 0206F008 61ffffeb
	ldr      r0, [r0, #0x50]          ; 0206F00C 500090e5
	cmp      r4, r0                   ; 0206F010 000054e1
	blt      .loc_0206EFF0            ; 0206F014 f5ffffba
.loc_0206F018:
	bl       GameGetContext           ; 0206F018 5dffffeb
	ldr      r0, [r0, #0x50]          ; 0206F01C 500090e5
	cmp      r4, r0                   ; 0206F020 000054e1
	moveq    r0, #0                   ; 0206F024 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 0206F028 f880bd08
	bl       GameGetContext           ; 0206F02C 58ffffeb
	ldr      r0, [r0, #0x50]          ; 0206F030 500090e5
	sub      r0, r0, #1               ; 0206F034 010040e2
	cmp      r4, r0                   ; 0206F038 000054e1
	bge      .loc_0206F094            ; 0206F03C 140000aa
	mov      r5, #0x28                ; 0206F040 2850a0e3
	mov      r6, r5                   ; 0206F044 0560a0e1
.loc_0206F048:
	bl       GameGetContext           ; 0206F048 51ffffeb
	mov      r7, r0                   ; 0206F04C 0070a0e1
	bl       GameGetContext           ; 0206F050 4fffffeb
	mla      r1, r4, r5, r7           ; 0206F054 947521e0
	add      r4, r4, #1               ; 0206F058 014084e2
	mla      r0, r4, r6, r0           ; 0206F05C 940620e0
	add      lr, r0, #0x54            ; 0206F060 54e080e2
	add      ip, r1, #0x54            ; 0206F064 54c081e2
	ldm      lr!, {r0, r1, r2, r3}    ; 0206F068 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 0206F06C 0f00ace8
	ldm      lr!, {r0, r1, r2, r3}    ; 0206F070 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 0206F074 0f00ace8
	ldm      lr, {r0, r1}             ; 0206F078 03009ee8
	stm      ip, {r0, r1}             ; 0206F07C 03008ce8
	bl       GameGetContext           ; 0206F080 43ffffeb
	ldr      r0, [r0, #0x50]          ; 0206F084 500090e5
	sub      r0, r0, #1               ; 0206F088 010040e2
	cmp      r4, r0                   ; 0206F08C 000054e1
	blt      .loc_0206F048            ; 0206F090 ecffffba
.loc_0206F094:
	bl       GameGetContext           ; 0206F094 3effffeb
	ldr      r1, [r0, #0x50]          ; 0206F098 501090e5
	sub      r1, r1, #1               ; 0206F09C 011041e2
	str      r1, [r0, #0x50]          ; 0206F0A0 501080e5
	mov      r0, #1                   ; 0206F0A4 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0206F0A8 f880bde8


Sub_0206F0AC::
; Uses multiply instructions
; Contains a loop
; arm at 0x0206F0AC, 0xF0 bytes
; calls: GameGetContext
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0206F0AC f8402de9
	mov      r5, r0                   ; 0206F0B0 0050a0e1
	bl       GameGetContext           ; 0206F0B4 36ffffeb
	ldr      r0, [r0, #0x50]          ; 0206F0B8 500090e5
	cmp      r0, #0                   ; 0206F0BC 000050e3
	moveq    r0, #0                   ; 0206F0C0 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 0206F0C4 f880bd08
	mov      r4, #0                   ; 0206F0C8 0040a0e3
	bl       GameGetContext           ; 0206F0CC 30ffffeb
	ldr      r0, [r0, #0x50]          ; 0206F0D0 500090e5
	cmp      r0, #0                   ; 0206F0D4 000050e3
	ble      .loc_0206F108            ; 0206F0D8 0a0000da
	mov      r6, #0x28                ; 0206F0DC 2860a0e3
.loc_0206F0E0:
	bl       GameGetContext           ; 0206F0E0 2bffffeb
	mla      r0, r4, r6, r0           ; 0206F0E4 940620e0
	ldr      r0, [r0, #0x54]          ; 0206F0E8 540090e5
	cmp      r5, r0                   ; 0206F0EC 000055e1
	beq      .loc_0206F108            ; 0206F0F0 0400000a
	add      r4, r4, #1               ; 0206F0F4 014084e2
	bl       GameGetContext           ; 0206F0F8 25ffffeb
	ldr      r0, [r0, #0x50]          ; 0206F0FC 500090e5
	cmp      r4, r0                   ; 0206F100 000054e1
	blt      .loc_0206F0E0            ; 0206F104 f5ffffba
.loc_0206F108:
	bl       GameGetContext           ; 0206F108 21ffffeb
	ldr      r0, [r0, #0x50]          ; 0206F10C 500090e5
	cmp      r4, r0                   ; 0206F110 000054e1
	moveq    r0, #0                   ; 0206F114 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 0206F118 f880bd08
	bl       GameGetContext           ; 0206F11C 1cffffeb
	ldr      r0, [r0, #0x50]          ; 0206F120 500090e5
	sub      r0, r0, #1               ; 0206F124 010040e2
	cmp      r4, r0                   ; 0206F128 000054e1
	bge      .loc_0206F184            ; 0206F12C 140000aa
	mov      r5, #0x28                ; 0206F130 2850a0e3
	mov      r6, r5                   ; 0206F134 0560a0e1
.loc_0206F138:
	bl       GameGetContext           ; 0206F138 15ffffeb
	mov      r7, r0                   ; 0206F13C 0070a0e1
	bl       GameGetContext           ; 0206F140 13ffffeb
	mla      r1, r4, r5, r7           ; 0206F144 947521e0
	add      r4, r4, #1               ; 0206F148 014084e2
	mla      r0, r4, r6, r0           ; 0206F14C 940620e0
	add      lr, r0, #0x54            ; 0206F150 54e080e2
	add      ip, r1, #0x54            ; 0206F154 54c081e2
	ldm      lr!, {r0, r1, r2, r3}    ; 0206F158 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 0206F15C 0f00ace8
	ldm      lr!, {r0, r1, r2, r3}    ; 0206F160 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 0206F164 0f00ace8
	ldm      lr, {r0, r1}             ; 0206F168 03009ee8
	stm      ip, {r0, r1}             ; 0206F16C 03008ce8
	bl       GameGetContext           ; 0206F170 07ffffeb
	ldr      r0, [r0, #0x50]          ; 0206F174 500090e5
	sub      r0, r0, #1               ; 0206F178 010040e2
	cmp      r4, r0                   ; 0206F17C 000054e1
	blt      .loc_0206F138            ; 0206F180 ecffffba
.loc_0206F184:
	bl       GameGetContext           ; 0206F184 02ffffeb
	ldr      r1, [r0, #0x50]          ; 0206F188 501090e5
	sub      r1, r1, #1               ; 0206F18C 011041e2
	str      r1, [r0, #0x50]          ; 0206F190 501080e5
	mov      r0, #1                   ; 0206F194 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0206F198 f880bde8


Sub_0206F19C::
; General logic (not yet identified)
; arm at 0x0206F19C, 0x14 bytes
; calls: GameGetContext, Sub_0206F204
; called from 11 known site(s)
	.arm
	push     {r3, lr}                 ; 0206F19C 08402de9
	bl       GameGetContext           ; 0206F1A0 fbfeffeb
	ldr      r0, [r0, #0x678]         ; 0206F1A4 780690e5
	bl       Sub_0206F204             ; 0206F1A8 150000eb
	pop      {r3, pc}                 ; 0206F1AC 0880bde8


Sub_0206F1B0::
; General logic (not yet identified)
; arm at 0x0206F1B0, 0x24 bytes
; calls: GameGetContext
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 0206F1B0 08402de9
	bl       GameGetContext           ; 0206F1B4 f6feffeb
	ldr      r0, [r0, #0x50]          ; 0206F1B8 500090e5
	cmp      r0, #1                   ; 0206F1BC 010050e3
	movlt    r0, #0                   ; 0206F1C0 0000a0b3
	poplt    {r3, pc}                 ; 0206F1C4 0880bdb8
	bl       GameGetContext           ; 0206F1C8 f1feffeb
	add      r0, r0, #0x54            ; 0206F1CC 540080e2
	pop      {r3, pc}                 ; 0206F1D0 0880bde8


Sub_0206F1D4::
; Uses multiply instructions
; arm at 0x0206F1D4, 0x30 bytes
; calls: GameGetContext
; called from 26 known site(s)
	.arm
	push     {r4, lr}                 ; 0206F1D4 10402de9
	mov      r4, r0                   ; 0206F1D8 0040a0e1
	bl       GameGetContext           ; 0206F1DC ecfeffeb
	ldr      r0, [r0, #0x50]          ; 0206F1E0 500090e5
	cmp      r4, r0                   ; 0206F1E4 000054e1
	movge    r0, #0                   ; 0206F1E8 0000a0a3
	popge    {r4, pc}                 ; 0206F1EC 1080bda8
	bl       GameGetContext           ; 0206F1F0 e7feffeb
	add      r1, r0, #0x54            ; 0206F1F4 541080e2
	mov      r0, #0x28                ; 0206F1F8 2800a0e3
	mla      r0, r4, r0, r1           ; 0206F1FC 941020e0
	pop      {r4, pc}                 ; 0206F200 1080bde8


Sub_0206F204::
; Uses multiply instructions
; Contains a loop
; arm at 0x0206F204, 0x64 bytes
; calls: GameGetContext
; called from 14 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0206F204 f8402de9
	mov      r4, r0                   ; 0206F208 0040a0e1
	mov      r6, #0                   ; 0206F20C 0060a0e3
	bl       GameGetContext           ; 0206F210 dffeffeb
	ldr      r0, [r0, #0x50]          ; 0206F214 500090e5
	cmp      r0, #0                   ; 0206F218 000050e3
	ble      .loc_0206F260            ; 0206F21C 0f0000da
	mov      r5, #0x28                ; 0206F220 2850a0e3
.loc_0206F224:
	mul      r7, r6, r5               ; 0206F224 960507e0
	bl       GameGetContext           ; 0206F228 d9feffeb
	add      r0, r0, r7               ; 0206F22C 070080e0
	ldr      r0, [r0, #0x54]          ; 0206F230 540090e5
	cmp      r4, r0                   ; 0206F234 000054e1
	bne      .loc_0206F24C            ; 0206F238 0300001a
	bl       GameGetContext           ; 0206F23C d4feffeb
	add      r0, r0, #0x54            ; 0206F240 540080e2
	add      r0, r0, r7               ; 0206F244 070080e0
	pop      {r3, r4, r5, r6, r7, pc} ; 0206F248 f880bde8
.loc_0206F24C:
	add      r6, r6, #1               ; 0206F24C 016086e2
	bl       GameGetContext           ; 0206F250 cffeffeb
	ldr      r0, [r0, #0x50]          ; 0206F254 500090e5
	cmp      r6, r0                   ; 0206F258 000056e1
	blt      .loc_0206F224            ; 0206F25C f0ffffba
.loc_0206F260:
	mov      r0, #0                   ; 0206F260 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0206F264 f880bde8


Sub_0206F268::
; Uses multiply instructions
; Contains a loop
; arm at 0x0206F268, 0x64 bytes
; calls: GameGetContext
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0206F268 f8402de9
	mov      r4, r0                   ; 0206F26C 0040a0e1
	mov      r6, #0                   ; 0206F270 0060a0e3
	bl       GameGetContext           ; 0206F274 c6feffeb
	ldr      r0, [r0, #0x50]          ; 0206F278 500090e5
	cmp      r0, #0                   ; 0206F27C 000050e3
	ble      .loc_0206F2C4            ; 0206F280 0f0000da
	mov      r5, #0x28                ; 0206F284 2850a0e3
.loc_0206F288:
	mul      r7, r6, r5               ; 0206F288 960507e0
	bl       GameGetContext           ; 0206F28C c0feffeb
	add      r0, r0, r7               ; 0206F290 070080e0
	ldrb     r0, [r0, #0x6a]          ; 0206F294 6a00d0e5
	cmp      r4, r0                   ; 0206F298 000054e1
	bne      .loc_0206F2B0            ; 0206F29C 0300001a
	bl       GameGetContext           ; 0206F2A0 bbfeffeb
	add      r0, r0, #0x54            ; 0206F2A4 540080e2
	add      r0, r0, r7               ; 0206F2A8 070080e0
	pop      {r3, r4, r5, r6, r7, pc} ; 0206F2AC f880bde8
.loc_0206F2B0:
	add      r6, r6, #1               ; 0206F2B0 016086e2
	bl       GameGetContext           ; 0206F2B4 b6feffeb
	ldr      r0, [r0, #0x50]          ; 0206F2B8 500090e5
	cmp      r6, r0                   ; 0206F2BC 000056e1
	blt      .loc_0206F288            ; 0206F2C0 f0ffffba
.loc_0206F2C4:
	mov      r0, #0                   ; 0206F2C4 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0206F2C8 f880bde8


Sub_0206F2CC::
; Uses multiply instructions
; Contains a loop
; arm at 0x0206F2CC, 0x8C bytes
; calls: GameGetContext
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0206F2CC f8402de9
	bl       GameGetContext           ; 0206F2D0 affeffeb
	ldr      r0, [r0, #0x50]          ; 0206F2D4 500090e5
	cmp      r0, #0x20                ; 0206F2D8 200050e3
	moveq    r0, #0xff                ; 0206F2DC ff00a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 0206F2E0 f880bd08
	mov      r5, #0                   ; 0206F2E4 0050a0e3
	mov      r4, r5                   ; 0206F2E8 0540a0e1
	mov      r7, #0x28                ; 0206F2EC 2870a0e3
.loc_0206F2F0:
	mov      r6, r4                   ; 0206F2F0 0460a0e1
	bl       GameGetContext           ; 0206F2F4 a6feffeb
	ldr      r0, [r0, #0x50]          ; 0206F2F8 500090e5
	cmp      r0, #0                   ; 0206F2FC 000050e3
	ble      .loc_0206F32C            ; 0206F300 090000da
.loc_0206F304:
	bl       GameGetContext           ; 0206F304 a2feffeb
	mla      r0, r6, r7, r0           ; 0206F308 960720e0
	ldrb     r0, [r0, #0x6a]          ; 0206F30C 6a00d0e5
	cmp      r5, r0                   ; 0206F310 000055e1
	beq      .loc_0206F32C            ; 0206F314 0400000a
	add      r6, r6, #1               ; 0206F318 016086e2
	bl       GameGetContext           ; 0206F31C 9cfeffeb
	ldr      r0, [r0, #0x50]          ; 0206F320 500090e5
	cmp      r6, r0                   ; 0206F324 000056e1
	blt      .loc_0206F304            ; 0206F328 f5ffffba
.loc_0206F32C:
	bl       GameGetContext           ; 0206F32C 98feffeb
	ldr      r0, [r0, #0x50]          ; 0206F330 500090e5
	cmp      r6, r0                   ; 0206F334 000056e1
	moveq    r0, r5                   ; 0206F338 0500a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 0206F33C f880bd08
	add      r0, r5, #1               ; 0206F340 010085e2
	and      r5, r0, #0xff            ; 0206F344 ff5000e2
	cmp      r5, #0x20                ; 0206F348 200055e3
	blo      .loc_0206F2F0            ; 0206F34C e7ffff3a
	mov      r0, #0xff                ; 0206F350 ff00a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0206F354 f880bde8


Sub_0206F358::
; General logic (not yet identified)
; arm at 0x0206F358, 0x3C bytes
; calls: Sub_0206F204, Sub_0206F19C, Sub_020648F4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0206F358 10402de9
	bl       Sub_0206F204             ; 0206F35C a8ffffeb
	movs     r4, r0                   ; 0206F360 0040b0e1
	moveq    r0, #0                   ; 0206F364 0000a003
	popeq    {r4, pc}                 ; 0206F368 1080bd08
	bl       Sub_0206F19C             ; 0206F36C 8affffeb
	cmp      r4, r0                   ; 0206F370 000054e1
	moveq    r0, #0                   ; 0206F374 0000a003
	popeq    {r4, pc}                 ; 0206F378 1080bd08
	ldrb     r0, [r4, #0x16]          ; 0206F37C 1600d4e5
	bl       Sub_020648F4             ; 0206F380 5bd5ffeb
	cmp      r0, #0                   ; 0206F384 000050e3
	moveq    r0, #1                   ; 0206F388 0100a003
	movne    r0, #0                   ; 0206F38C 0000a013
	pop      {r4, pc}                 ; 0206F390 1080bde8


Sub_0206F394::
; General logic (not yet identified)
; arm at 0x0206F394, 0x18 bytes
; calls: GameGetContext, Sub_0206F3C4
; called from 16 known site(s)
	.arm
	push     {r3, lr}                 ; 0206F394 08402de9
	bl       GameGetContext           ; 0206F398 7dfeffeb
	add      r0, r0, #0x154           ; 0206F39C 550f80e2
	add      r0, r0, #0x400           ; 0206F3A0 010b80e2
	bl       Sub_0206F3C4             ; 0206F3A4 060000eb
	pop      {r3, pc}                 ; 0206F3A8 0880bde8


Sub_0206F3AC::
; General logic (not yet identified)
; arm at 0x0206F3AC, 0x18 bytes
; calls: GameGetContext, Sub_0206F3D8
; called from 10 known site(s)
	.arm
	push     {r3, lr}                 ; 0206F3AC 08402de9
	bl       GameGetContext           ; 0206F3B0 77feffeb
	add      r0, r0, #0x154           ; 0206F3B4 550f80e2
	add      r0, r0, #0x400           ; 0206F3B8 010b80e2
	bl       Sub_0206F3D8             ; 0206F3BC 050000eb
	pop      {r3, pc}                 ; 0206F3C0 0880bde8


Sub_0206F3C4::
; Leaf function (calls nothing)
; arm at 0x0206F3C4, 0x14 bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 0206F3C4 08c09fe5
	mov      r1, #0                   ; 0206F3C8 0010a0e3
	mov      r2, #0x28                ; 0206F3CC 2820a0e3
	bx       ip                       ; 0206F3D0 1cff2fe1
	; func pointer -> MiCpuFill8
	.word    0x02007F88          ; 0206F3D4


Sub_0206F3D8::
; Leaf function (calls nothing)
; arm at 0x0206F3D8, 0x14 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [r0]                 ; 0206F3D8 000090e5
	cmp      r0, #0                   ; 0206F3DC 000050e3
	movne    r0, #1                   ; 0206F3E0 0100a013
	moveq    r0, #0                   ; 0206F3E4 0000a003
	bx       lr                       ; 0206F3E8 1eff2fe1


Sub_0206F3EC::
; Uses multiply instructions
; Contains a loop
; arm at 0x0206F3EC, 0xE0 bytes
; calls: Sub_0206F19C, OsGetTick, GameGetContextField50, Sub_0206F1D4, Sub_020648F4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0206F3EC f0472de9
	bl       Sub_0206F19C             ; 0206F3F0 69ffffeb
	mov      r5, r0                   ; 0206F3F4 0050a0e1
	bl       OsGetTick                ; 0206F3F8 8f5dfeeb
	ldr      r2, [pc, #0xbc]          ; 0206F3FC bc209fe5
	mov      r4, #0                   ; 0206F400 0040a0e3
	mov      r8, r1                   ; 0206F404 0180a0e1
	adds     r7, r0, r2               ; 0206F408 027090e0
	mov      r6, r4                   ; 0206F40C 0460a0e1
	adc      r8, r8, #0               ; 0206F410 0080a8e2
	bl       GameGetContextField50    ; 0206F414 9efeffeb
	cmp      r0, #2                   ; 0206F418 020050e3
	ble      .loc_0206F470            ; 0206F41C 130000da
	mov      sl, #1                   ; 0206F420 01a0a0e3
	bl       GameGetContextField50    ; 0206F424 9afeffeb
	cmp      r0, #1                   ; 0206F428 010050e3
	ble      .loc_0206F470            ; 0206F42C 0f0000da
.loc_0206F430:
	mov      r0, sl                   ; 0206F430 0a00a0e1
	bl       Sub_0206F1D4             ; 0206F434 66ffffeb
	mov      sb, r0                   ; 0206F438 0090a0e1
	cmp      r5, sb                   ; 0206F43C 090055e1
	moveq    r6, sl                   ; 0206F440 0a60a001
	beq      .loc_0206F460            ; 0206F444 0500000a
	ldrb     r0, [sb, #0x16]          ; 0206F448 1600d9e5
	bl       Sub_020648F4             ; 0206F44C 28d5ffeb
	ldrb     r0, [sb, #0x16]          ; 0206F450 1600d9e5
	bl       Sub_020648F4             ; 0206F454 26d5ffeb
	cmp      r0, #0                   ; 0206F458 000050e3
	addne    r4, r4, #1               ; 0206F45C 01408412
.loc_0206F460:
	add      sl, sl, #1               ; 0206F460 01a08ae2
	bl       GameGetContextField50    ; 0206F464 8afeffeb
	cmp      sl, r0                   ; 0206F468 00005ae1
	blt      .loc_0206F430            ; 0206F46C efffffba
.loc_0206F470:
	ldr      r0, [pc, #0x48]          ; 0206F470 48009fe5
	asr      r1, r4, #0x1f            ; 0206F474 c41fa0e1
	umull    r3, r2, r4, r0           ; 0206F478 943082e0
	mla      r2, r1, r0, r2           ; 0206F47C 912022e0
	adds     r5, r7, r3               ; 0206F480 035097e0
	adc      r4, r8, r2               ; 0206F484 0240a8e0
	bl       GameGetContextField50    ; 0206F488 81feffeb
	sub      r1, r0, #1               ; 0206F48C 011040e2
	ldr      r0, [pc, #0x2c]          ; 0206F490 2c009fe5
	sub      r1, r1, r6               ; 0206F494 061041e0
	mul      r2, r1, r0               ; 0206F498 910002e0
	ldr      r0, [pc, #0x24]          ; 0206F49C 24009fe5
	asr      r1, r2, #0x1f            ; 0206F4A0 c21fa0e1
	umull    r6, r3, r2, r0           ; 0206F4A4 926083e0
	mla      r3, r1, r0, r3           ; 0206F4A8 913023e0
	lsr      r0, r6, #6               ; 0206F4AC 2603a0e1
	orr      r0, r0, r3, lsl #26      ; 0206F4B0 030d80e1
	adds     r0, r5, r0               ; 0206F4B4 000095e0
	adc      r1, r4, r3, lsr #6       ; 0206F4B8 2313a4e0
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0206F4BC f087bde8
	.word    0x0017F898          ; 0206F4C0
	.word    0x00001770          ; 0206F4C4
	.word    0x000082EA          ; 0206F4C8


Sub_0206F4CC::
; General logic (not yet identified)
; arm at 0x0206F4CC, 0x170 bytes
; calls: GameGetContext, Sub_0206F3AC, MiCpuFill8, Format_0204B110, Sub_0206ADD0, Sub_0206A80C, Sub_0206F394
; called from 10 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0206F4CC 38402de9
	mov      r4, #0                   ; 0206F4D0 0040a0e3
	bl       GameGetContext           ; 0206F4D4 2efeffeb
	ldr      r0, [r0, #0x5a4]         ; 0206F4D8 a40590e5
	cmp      r0, #0                   ; 0206F4DC 000050e3
	moveq    r0, r4                   ; 0206F4E0 0400a001
	popeq    {r3, r4, r5, pc}         ; 0206F4E4 3880bd08
	bl       GameGetContext           ; 0206F4E8 29feffeb
	str      r4, [r0, #0x5a4]         ; 0206F4EC a44580e5
	bl       GameGetContext           ; 0206F4F0 27feffeb
	mov      r5, r0                   ; 0206F4F4 0050a0e1
	bl       GameGetContext           ; 0206F4F8 25feffeb
	ldr      r0, [r0, #0x61c]         ; 0206F4FC 1c0690e5
	str      r0, [r5, #0x5a8]         ; 0206F500 a80585e5
	bl       Sub_0206F3AC             ; 0206F504 a8ffffeb
	cmp      r0, #0                   ; 0206F508 000050e3
	beq      .loc_0206F548            ; 0206F50C 0d00000a
	bl       GameGetContext           ; 0206F510 1ffeffeb
	mov      r5, r0                   ; 0206F514 0050a0e1
	bl       GameGetContext           ; 0206F518 1dfeffeb
	add      r0, r0, #0x154           ; 0206F51C 550f80e2
	add      r1, r5, #0x1ac           ; 0206F520 6b1f85e2
	add      lr, r0, #0x400           ; 0206F524 01eb80e2
	add      ip, r1, #0x400           ; 0206F528 01cb81e2
	ldm      lr!, {r0, r1, r2, r3}    ; 0206F52C 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 0206F530 0f00ace8
	ldm      lr!, {r0, r1, r2, r3}    ; 0206F534 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 0206F538 0f00ace8
	ldm      lr, {r0, r1}             ; 0206F53C 03009ee8
	stm      ip, {r0, r1}             ; 0206F540 03008ce8
	b        .loc_0206F560            ; 0206F544 050000ea
.loc_0206F548:
	bl       GameGetContext           ; 0206F548 11feffeb
	add      r0, r0, #0x1ac           ; 0206F54C 6b0f80e2
	mov      r1, r4                   ; 0206F550 0410a0e1
	add      r0, r0, #0x400           ; 0206F554 010b80e2
	mov      r2, #0x28                ; 0206F558 2820a0e3
	bl       MiCpuFill8               ; 0206F55C 8962feeb
.loc_0206F560:
	bl       GameGetContext           ; 0206F560 0bfeffeb
	ldr      r0, [r0, #0x618]         ; 0206F564 180690e5
	cmp      r0, #0                   ; 0206F568 000050e3
	beq      .loc_0206F5A0            ; 0206F56C 0b00000a
	bl       GameGetContext           ; 0206F570 07feffeb
	ldr      r0, [r0, #0x618]         ; 0206F574 180690e5
	bl       Format_0204B110          ; 0206F578 e46effeb
	bl       GameGetContext           ; 0206F57C 04feffeb
	str      r4, [r0, #0x618]         ; 0206F580 184680e5
	bl       GameGetContext           ; 0206F584 02feffeb
	strb     r4, [r0, #0x5f8]         ; 0206F588 f845c0e5
	bl       GameGetContext           ; 0206F58C 00feffeb
	str      r4, [r0, #0x5fc]         ; 0206F590 fc4580e5
	bl       GameGetContext           ; 0206F594 fefdffeb
	str      r4, [r0, #0x600]         ; 0206F598 004680e5
	str      r4, [r0, #0x604]         ; 0206F59C 044680e5
.loc_0206F5A0:
	bl       GameGetContext           ; 0206F5A0 fbfdffeb
	ldr      r0, [r0, #0x61c]         ; 0206F5A4 1c0690e5
	cmp      r0, #3                   ; 0206F5A8 030050e3
	beq      .loc_0206F5F0            ; 0206F5AC 0f00000a
	bl       GameGetContext           ; 0206F5B0 f7fdffeb
	ldr      r0, [r0, #0x61c]         ; 0206F5B4 1c0690e5
	cmp      r0, #5                   ; 0206F5B8 050050e3
	beq      .loc_0206F5F0            ; 0206F5BC 0b00000a
	bl       GameGetContext           ; 0206F5C0 f3fdffeb
	ldr      r0, [r0, #0x61c]         ; 0206F5C4 1c0690e5
	cmp      r0, #6                   ; 0206F5C8 060050e3
	beq      .loc_0206F5F0            ; 0206F5CC 0700000a
	bl       GameGetContext           ; 0206F5D0 effdffeb
	ldr      r0, [r0, #0x61c]         ; 0206F5D4 1c0690e5
	cmp      r0, #0xe                 ; 0206F5D8 0e0050e3
	beq      .loc_0206F5F0            ; 0206F5DC 0300000a
	bl       GameGetContext           ; 0206F5E0 ebfdffeb
	ldr      r0, [r0, #0x61c]         ; 0206F5E4 1c0690e5
	cmp      r0, #0xf                 ; 0206F5E8 0f0050e3
	bne      .loc_0206F630            ; 0206F5EC 0f00001a
.loc_0206F5F0:
	bl       GameGetContext           ; 0206F5F0 e7fdffeb
	ldr      r0, [r0, #0x67c]         ; 0206F5F4 7c0690e5
	cmp      r0, #0                   ; 0206F5F8 000050e3
	beq      .loc_0206F620            ; 0206F5FC 0700000a
	mov      r0, #0                   ; 0206F600 0000a0e3
	bl       Sub_0206ADD0             ; 0206F604 f1edffeb
	bl       Sub_0206A80C             ; 0206F608 7fecffeb
	cmp      r0, #0                   ; 0206F60C 000050e3
	beq      .loc_0206F620            ; 0206F610 0200000a
	bl       Sub_0206F394             ; 0206F614 5effffeb
	mov      r0, #1                   ; 0206F618 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0206F61C 3880bde8
.loc_0206F620:
	bl       GameGetContext           ; 0206F620 dbfdffeb
	strb     r4, [r0, #0x18]          ; 0206F624 1840c0e5
	bl       GameGetContext           ; 0206F628 d9fdffeb
	str      r4, [r0, #0x5dc]         ; 0206F62C dc4580e5
.loc_0206F630:
	bl       Sub_0206F394             ; 0206F630 57ffffeb
	mov      r0, #1                   ; 0206F634 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0206F638 3880bde8


Sub_0206F63C::
; General logic (not yet identified)
; arm at 0x0206F63C, 0x10 bytes
; calls: GameGetContext
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0206F63C 08402de9
	bl       GameGetContext           ; 0206F640 d3fdffeb
	ldr      r0, [r0, #0x7c4]         ; 0206F644 c40790e5
	pop      {r3, pc}                 ; 0206F648 0880bde8


Sub_0206F64C::
; General logic (not yet identified)
; arm at 0x0206F64C, 0x6C bytes
; calls: GameGetContext, Sub_02064808, Sub_0206F63C
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0206F64C 08402de9
	bl       GameGetContext           ; 0206F650 cffdffeb
	ldr      r0, [r0, #0x7d4]         ; 0206F654 d40790e5
	cmp      r0, #0                   ; 0206F658 000050e3
	moveq    r0, #0                   ; 0206F65C 0000a003
	popeq    {r3, pc}                 ; 0206F660 0880bd08
	bl       Sub_02064808             ; 0206F664 67d4ffeb
	cmp      r0, #0                   ; 0206F668 000050e3
	beq      .loc_0206F6B0            ; 0206F66C 0f00000a
	bl       GameGetContext           ; 0206F670 c7fdffeb
	ldrb     r0, [r0, #0x15]          ; 0206F674 1500d0e5
	cmp      r0, #1                   ; 0206F678 010050e3
	beq      .loc_0206F6A0            ; 0206F67C 0700000a
	bl       GameGetContext           ; 0206F680 c3fdffeb
	ldrb     r0, [r0, #0x15]          ; 0206F684 1500d0e5
	cmp      r0, #3                   ; 0206F688 030050e3
	beq      .loc_0206F6A0            ; 0206F68C 0300000a
	bl       GameGetContext           ; 0206F690 bffdffeb
	ldrb     r0, [r0, #0x15]          ; 0206F694 1500d0e5
	cmp      r0, #2                   ; 0206F698 020050e3
	bne      .loc_0206F6B0            ; 0206F69C 0300001a
.loc_0206F6A0:
	bl       Sub_0206F63C             ; 0206F6A0 e5ffffeb
	cmp      r0, #0                   ; 0206F6A4 000050e3
	moveq    r0, #1                   ; 0206F6A8 0100a003
	popeq    {r3, pc}                 ; 0206F6AC 0880bd08
.loc_0206F6B0:
	mov      r0, #0                   ; 0206F6B0 0000a0e3
	pop      {r3, pc}                 ; 0206F6B4 0880bde8


Sub_0206F6B8::
; General logic (not yet identified)
; arm at 0x0206F6B8, 0x10 bytes
; calls: GameGetContext
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0206F6B8 08402de9
	bl       GameGetContext           ; 0206F6BC b4fdffeb
	ldr      r0, [r0, #0x7b0]         ; 0206F6C0 b00790e5
	pop      {r3, pc}                 ; 0206F6C4 0880bde8


Sub_0206F6C8::
; General logic (not yet identified)
; arm at 0x0206F6C8, 0x2C bytes
; calls: GameGetContext, MiCpuFill8
; called from 5 known site(s)
	.arm
	push     {r4, lr}                 ; 0206F6C8 10402de9
	bl       GameGetContext           ; 0206F6CC b0fdffeb
	mov      r4, #0                   ; 0206F6D0 0040a0e3
	str      r4, [r0, #0x5a8]         ; 0206F6D4 a84580e5
	bl       GameGetContext           ; 0206F6D8 adfdffeb
	add      r0, r0, #0x1ac           ; 0206F6DC 6b0f80e2
	mov      r1, r4                   ; 0206F6E0 0410a0e1
	add      r0, r0, #0x400           ; 0206F6E4 010b80e2
	mov      r2, #0x28                ; 0206F6E8 2820a0e3
	bl       MiCpuFill8               ; 0206F6EC 2562feeb
	pop      {r4, pc}                 ; 0206F6F0 1080bde8


Sub_0206F6F4::
; General logic (not yet identified)
; arm at 0x0206F6F4, 0x50 bytes
; calls: GameGetContext, Sub_02064708, Sub_0206F744
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0206F6F4 10402de9
	bl       GameGetContext           ; 0206F6F8 a5fdffeb
	ldr      r0, [r0, #0x2c]          ; 0206F6FC 2c0090e5
	cmp      r0, #0xff                ; 0206F700 ff0050e3
	popeq    {r4, pc}                 ; 0206F704 1080bd08
	bl       GameGetContext           ; 0206F708 a1fdffeb
	ldr      r0, [r0, #0x2c]          ; 0206F70C 2c0090e5
	cmp      r0, #1                   ; 0206F710 010050e3
	bne      .loc_0206F72C            ; 0206F714 0400001a
	bl       GameGetContext           ; 0206F718 9dfdffeb
	mov      r4, r0                   ; 0206F71C 0040a0e1
	bl       Sub_02064708             ; 0206F720 f8d3ffeb
	str      r0, [r4, #0x1c]          ; 0206F724 1c0084e5
	b        .loc_0206F738            ; 0206F728 020000ea
.loc_0206F72C:
	bl       GameGetContext           ; 0206F72C 98fdffeb
	mov      r1, #0                   ; 0206F730 0010a0e3
	str      r1, [r0, #0x1c]          ; 0206F734 1c1080e5
.loc_0206F738:
	mov      r0, #0                   ; 0206F738 0000a0e3
	bl       Sub_0206F744             ; 0206F73C 000000eb
	pop      {r4, pc}                 ; 0206F740 1080bde8


Sub_0206F744::
; General logic (not yet identified)
; arm at 0x0206F744, 0x70 bytes
; calls: GameGetContext, Sub_0204C144
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0206F744 70402de9
	mov      r6, r0                   ; 0206F748 0060a0e1
	bl       GameGetContext           ; 0206F74C 90fdffeb
	ldr      r0, [r0, #0x34]          ; 0206F750 340090e5
	cmp      r0, #0                   ; 0206F754 000050e3
	beq      .loc_0206F784            ; 0206F758 0900000a
	bl       GameGetContext           ; 0206F75C 8cfdffeb
	mov      r5, r0                   ; 0206F760 0050a0e1
	bl       GameGetContext           ; 0206F764 8afdffeb
	mov      r4, r0                   ; 0206F768 0040a0e1
	bl       GameGetContext           ; 0206F76C 88fdffeb
	ldr      r2, [r0, #0x38]          ; 0206F770 382090e5
	ldr      r1, [r4, #0x2c]          ; 0206F774 2c1094e5
	ldr      r3, [r5, #0x34]          ; 0206F778 343095e5
	mov      r0, r6                   ; 0206F77C 0600a0e1
	blx      r3                       ; 0206F780 33ff2fe1
.loc_0206F784:
	cmp      r6, #0                   ; 0206F784 000056e3
	bne      .loc_0206F798            ; 0206F788 0200001a
	bl       GameGetContext           ; 0206F78C 80fdffeb
	ldr      r0, [r0, #0x10]          ; 0206F790 100090e5
	bl       Sub_0204C144             ; 0206F794 6a72ffeb
.loc_0206F798:
	bl       GameGetContext           ; 0206F798 7dfdffeb
	mov      r1, #0xff                ; 0206F79C ff10a0e3
	str      r1, [r0, #0x2c]          ; 0206F7A0 2c1080e5
	bl       GameGetContext           ; 0206F7A4 7afdffeb
	mov      r1, #0                   ; 0206F7A8 0010a0e3
	str      r1, [r0, #0x48]          ; 0206F7AC 481080e5
	pop      {r4, r5, r6, pc}         ; 0206F7B0 7080bde8


Sub_0206F7B4::
; General logic (not yet identified)
; arm at 0x0206F7B4, 0x1C bytes
; calls: GameGetContext
; called from 9 known site(s)
	.arm
	push     {r3, lr}                 ; 0206F7B4 08402de9
	bl       GameGetContext           ; 0206F7B8 75fdffeb
	ldr      r0, [r0, #0x7b0]         ; 0206F7BC b00790e5
	cmp      r0, #2                   ; 0206F7C0 020050e3
	moveq    r0, #1                   ; 0206F7C4 0100a003
	movne    r0, #0                   ; 0206F7C8 0000a013
	pop      {r3, pc}                 ; 0206F7CC 0880bde8


GameGetContextField50_0206F7D0::
; Thunk/veneer: forwards control to another routine
; arm at 0x0206F7D0, 0xC bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0206F7D0 00c09fe5
	bx       ip                       ; 0206F7D4 1cff2fe1
	; func pointer -> GameGetContextField50
	.word    0x0206EE94          ; 0206F7D8


Sub_0206F7DC::
; General logic (not yet identified)
; arm at 0x0206F7DC, 0x5C bytes
; calls: Sub_020614C8, Sub_02020068
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0206F7DC 38402de9
	mov      r2, r0                   ; 0206F7E0 0020a0e1
	add      r4, sp, #0               ; 0206F7E4 00408de2
	mov      r5, #0                   ; 0206F7E8 0050a0e3
	; ptr 0x021514B0
	ldr      r0, [pc, #0x40]          ; 0206F7EC 40009fe5
	mov      r1, r4                   ; 0206F7F0 0410a0e1
	add      r2, r2, #8               ; 0206F7F4 082082e2
	mov      r3, #0x2f                ; 0206F7F8 2f30a0e3
	strb     r5, [r4]                 ; 0206F7FC 0050c4e5
	strb     r5, [r4, #1]             ; 0206F800 0150c4e5
	strb     r5, [r4, #2]             ; 0206F804 0250c4e5
	strb     r5, [r4, #3]             ; 0206F808 0350c4e5
	bl       Sub_020614C8             ; 0206F80C 2dc7ffeb
	cmp      r0, #0                   ; 0206F810 000050e3
	ble      .loc_0206F82C            ; 0206F814 040000da
	mov      r0, r4                   ; 0206F818 0400a0e1
	mov      r1, r5                   ; 0206F81C 0510a0e1
	mov      r2, #0xa                 ; 0206F820 0a20a0e3
	bl       Sub_02020068             ; 0206F824 0fc2feeb
	and      r5, r0, #0xff            ; 0206F828 ff5000e2
.loc_0206F82C:
	mov      r0, r5                   ; 0206F82C 0500a0e1
	pop      {r3, r4, r5, pc}         ; 0206F830 3880bde8
	.word    0x021514B0          ; 0206F834


Filesys_0206F838::
; References strings: "Game server is fully occupied." | "This Domain is already closed." | "The condition was not satisfied."
; Leaf function (calls nothing)
; arm at 0x0206F838, 0xAC bytes, class: filesys
; called from 1 known site(s)
	.arm
	sub      r0, r0, #0x10            ; 0206F838 100040e2
	cmp      r0, #8                   ; 0206F83C 080050e3
	addls    pc, pc, r0, lsl #2       ; 0206F840 00f18f90
	b        .loc_0206F8B4            ; 0206F844 1a0000ea
.loc_0206F848:
	b        .loc_0206F86C            ; 0206F848 070000ea
.loc_0206F84C:
	b        .loc_0206F874            ; 0206F84C 080000ea
.loc_0206F850:
	b        .loc_0206F87C            ; 0206F850 090000ea
.loc_0206F854:
	b        .loc_0206F884            ; 0206F854 0a0000ea
.loc_0206F858:
	b        .loc_0206F88C            ; 0206F858 0b0000ea
.loc_0206F85C:
	b        .loc_0206F894            ; 0206F85C 0c0000ea
.loc_0206F860:
	b        .loc_0206F89C            ; 0206F860 0d0000ea
.loc_0206F864:
	b        .loc_0206F8A4            ; 0206F864 0e0000ea
.loc_0206F868:
	b        .loc_0206F8AC            ; 0206F868 0f0000ea
.loc_0206F86C:
	; string "Game server is fully occupied."
	ldr      r0, [pc, #0x48]          ; 0206F86C 48009fe5
	bx       lr                       ; 0206F870 1eff2fe1
.loc_0206F874:
	; string "This Domain is already closed."
	ldr      r0, [pc, #0x44]          ; 0206F874 44009fe5
	bx       lr                       ; 0206F878 1eff2fe1
.loc_0206F87C:
	; string "The condition was not satisfied."
	ldr      r0, [pc, #0x40]          ; 0206F87C 40009fe5
	bx       lr                       ; 0206F880 1eff2fe1
.loc_0206F884:
	; string "This Domain is already locked."
	ldr      r0, [pc, #0x3c]          ; 0206F884 3c009fe5
	bx       lr                       ; 0206F888 1eff2fe1
.loc_0206F88C:
	; string "It tried to go to the client for the reservation"
	ldr      r0, [pc, #0x38]          ; 0206F88C 38009fe5
	bx       lr                       ; 0206F890 1eff2fe1
.loc_0206F894:
	; string "It is a reservation to the friend who doesn't ex"
	ldr      r0, [pc, #0x34]          ; 0206F894 34009fe5
	bx       lr                       ; 0206F898 1eff2fe1
.loc_0206F89C:
	; string "It was rejected by the attempt callback."
	ldr      r0, [pc, #0x30]          ; 0206F89C 30009fe5
	bx       lr                       ; 0206F8A0 1eff2fe1
.loc_0206F8A4:
	; string "The reservation came from a different other host"
	ldr      r0, [pc, #0x2c]          ; 0206F8A4 2c009fe5
	bx       lr                       ; 0206F8A8 1eff2fe1
.loc_0206F8AC:
	; string "Illegal mesh reservation."
	ldr      r0, [pc, #0x28]          ; 0206F8AC 28009fe5
	bx       lr                       ; 0206F8B0 1eff2fe1
.loc_0206F8B4:
	; ptr 0x02151764
	ldr      r0, [pc, #0x24]          ; 0206F8B4 24009fe5
	bx       lr                       ; 0206F8B8 1eff2fe1
	; ptr to string "Game server is fully occupied."
	.word    0x021515EC          ; 0206F8BC
	; ptr to string "This Domain is already closed."
	.word    0x0215160C          ; 0206F8C0
	; ptr to string "The condition was not satisfied."
	.word    0x0215162C          ; 0206F8C4
	; ptr to string "This Domain is already locked."
	.word    0x02151650          ; 0206F8C8
	; ptr to string "It tried to go to the client for the reservation"
	.word    0x02151670          ; 0206F8CC
	; ptr to string "It is a reservation to the friend who doesn't ex"
	.word    0x021516A4          ; 0206F8D0
	; ptr to string "It was rejected by the attempt callback."
	.word    0x021516E8          ; 0206F8D4
	; ptr to string "The reservation came from a different other host"
	.word    0x02151714          ; 0206F8D8
	; ptr to string "Illegal mesh reservation."
	.word    0x02151748          ; 0206F8DC
	.word    0x02151764          ; 0206F8E0


GameSub_0206F8E4::
; General logic (not yet identified)
; arm at 0x0206F8E4, 0x1C bytes, class: timer
; calls: OsGetTick
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0206F8E4 08402de9
	bl       OsGetTick                ; 0206F8E8 535cfeeb
	ldr      r2, [pc, #8]             ; 0206F8EC 08209fe5
	str      r0, [r2, #0x18]          ; 0206F8F0 180082e5
	str      r1, [r2, #0x1c]          ; 0206F8F4 1c1082e5
	pop      {r3, pc}                 ; 0206F8F8 0880bde8
	.word    0x02169110          ; 0206F8FC


Sub_0206F900::
; General logic (not yet identified)
; arm at 0x0206F900, 0x14 bytes
; calls: GameGetContext
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0206F900 10402de9
	mov      r4, r0                   ; 0206F904 0040a0e1
	bl       GameGetContext           ; 0206F908 21fdffeb
	str      r4, [r0, #0x678]         ; 0206F90C 784680e5
	pop      {r4, pc}                 ; 0206F910 1080bde8


WifiNet_0206F914::
; References strings: "dwc_pid" | "dwc_mtype" | "dwc_mver"
; arm at 0x0206F914, 0x78 bytes, class: wifi_net
; calls: Sub_0204DCA4
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0206F914 08402de9
	; string "dwc_pid"
	ldr      r1, [pc, #0x50]          ; 0206F918 50109fe5
	mov      r0, #0x32                ; 0206F91C 3200a0e3
	bl       Sub_0204DCA4             ; 0206F920 df78ffeb
	; string "dwc_mtype"
	ldr      r1, [pc, #0x48]          ; 0206F924 48109fe5
	mov      r0, #0x33                ; 0206F928 3300a0e3
	bl       Sub_0204DCA4             ; 0206F92C dc78ffeb
	; string "dwc_mver"
	ldr      r1, [pc, #0x40]          ; 0206F930 40109fe5
	mov      r0, #0x34                ; 0206F934 3400a0e3
	bl       Sub_0204DCA4             ; 0206F938 d978ffeb
	; string "dwc_eval"
	ldr      r1, [pc, #0x38]          ; 0206F93C 38109fe5
	mov      r0, #0x35                ; 0206F940 3500a0e3
	bl       Sub_0204DCA4             ; 0206F944 d678ffeb
	; string "dwc_groupid"
	ldr      r1, [pc, #0x30]          ; 0206F948 30109fe5
	mov      r0, #0x36                ; 0206F94C 3600a0e3
	bl       Sub_0204DCA4             ; 0206F950 d378ffeb
	; string "dwc_hoststate"
	ldr      r1, [pc, #0x28]          ; 0206F954 28109fe5
	mov      r0, #0x37                ; 0206F958 3700a0e3
	bl       Sub_0204DCA4             ; 0206F95C d078ffeb
	; string "dwc_suspend"
	ldr      r1, [pc, #0x20]          ; 0206F960 20109fe5
	mov      r0, #0x38                ; 0206F964 3800a0e3
	bl       Sub_0204DCA4             ; 0206F968 cd78ffeb
	pop      {r3, pc}                 ; 0206F96C 0880bde8
	; ptr to string "dwc_pid"
	.word    0x021514C8          ; 0206F970
	; ptr to string "dwc_mtype"
	.word    0x02151594          ; 0206F974
	; ptr to string "dwc_mver"
	.word    0x02151588          ; 0206F978
	; ptr to string "dwc_eval"
	.word    0x021515E0          ; 0206F97C
	; ptr to string "dwc_groupid"
	.word    0x021514F8          ; 0206F980
	; ptr to string "dwc_hoststate"
	.word    0x02151504          ; 0206F984
	; ptr to string "dwc_suspend"
	.word    0x021515A0          ; 0206F988


Sub_0206F98C::
; Leaf function (calls nothing)
; arm at 0x0206F98C, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0206F98C 0c009fe5
	mov      r1, #0                   ; 0206F990 0010a0e3
	str      r1, [r0]                 ; 0206F994 001080e5
	str      r1, [r0, #4]             ; 0206F998 041080e5
	bx       lr                       ; 0206F99C 1eff2fe1
	.word    0x02169868          ; 0206F9A0


Sub_0206F9A4::
; Contains a loop
; arm at 0x0206F9A4, 0x64 bytes
; calls: Sub_02061338
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0206F9A4 f8402de9
	ldr      r4, [pc, #0x54]          ; 0206F9A8 54409fe5
	ldr      r7, [r4]                 ; 0206F9AC 007094e5
	cmp      r7, #0                   ; 0206F9B0 000057e3
	beq      .loc_0206F9F0            ; 0206F9B4 0d00000a
	mov      r6, #4                   ; 0206F9B8 0460a0e3
	mov      r5, #0                   ; 0206F9BC 0050a0e3
.loc_0206F9C0:
	ldr      r1, [r7, #0xc]           ; 0206F9C0 0c1097e5
	mov      r0, r6                   ; 0206F9C4 0600a0e1
	str      r1, [r4]                 ; 0206F9C8 001084e5
	ldmib    r7, {r1, r2}             ; 0206F9CC 060097e9
	bl       Sub_02061338             ; 0206F9D0 58c6ffeb
	mov      r0, r6                   ; 0206F9D4 0600a0e1
	mov      r1, r7                   ; 0206F9D8 0710a0e1
	mov      r2, r5                   ; 0206F9DC 0520a0e1
	bl       Sub_02061338             ; 0206F9E0 54c6ffeb
	ldr      r7, [r4]                 ; 0206F9E4 007094e5
	cmp      r7, #0                   ; 0206F9E8 000057e3
	bne      .loc_0206F9C0            ; 0206F9EC f3ffff1a
.loc_0206F9F0:
	ldr      r0, [pc, #0xc]           ; 0206F9F0 0c009fe5
	mov      r1, #0                   ; 0206F9F4 0010a0e3
	str      r1, [r0]                 ; 0206F9F8 001080e5
	str      r1, [r0, #4]             ; 0206F9FC 041080e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0206FA00 f880bde8
	.word    0x02169868          ; 0206FA04


Sub_0206FA08::
; Leaf function (calls nothing)
; arm at 0x0206FA08, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0206FA08 10009fe5
	ldr      r0, [r0, #4]             ; 0206FA0C 040090e5
	cmp      r0, #0x6000              ; 0206FA10 060a50e3
	movlt    r0, #1                   ; 0206FA14 0100a0b3
	movge    r0, #0                   ; 0206FA18 0000a0a3
	bx       lr                       ; 0206FA1C 1eff2fe1
	.word    0x02169868          ; 0206FA20


Thunk_0206FA24::
; Thunk/veneer: forwards control to another routine
; arm at 0x0206FA24, 0x14 bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      r0, [pc, #4]             ; 0206FA24 04009fe5
	; func pointer
	ldr      ip, [pc, #4]             ; 0206FA28 04c09fe5
	bx       ip                       ; 0206FA2C 1cff2fe1
	; func pointer -> Sub_02047078
	.word    0x02047078          ; 0206FA30
	; func pointer -> Sub_0206FA38
	.word    0x0206FA38          ; 0206FA34


Sub_0206FA38::
; Contains a loop
; arm at 0x0206FA38, 0xE4 bytes
; calls: Sub_02061338
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0206FA38 f84f2de9
	ldr      r4, [pc, #0xd4]          ; 0206FA3C d4409fe5
	mov      sl, r0                   ; 0206FA40 00a0a0e1
	ldr      r8, [r4]                 ; 0206FA44 008094e5
	cmp      r8, #0                   ; 0206FA48 000058e3
	beq      .loc_0206FAC4            ; 0206FA4C 1c00000a
	mov      r5, #0                   ; 0206FA50 0050a0e3
	mov      r6, #1                   ; 0206FA54 0160a0e3
	mov      fp, #4                   ; 0206FA58 04b0a0e3
	mov      r7, r5                   ; 0206FA5C 0570a0e1
.loc_0206FA60:
	mov      sb, r7                   ; 0206FA60 0790a0e1
.loc_0206FA64:
	mov      r3, r6                   ; 0206FA64 0630a0e1
	ldm      r8, {r0, r1, r2}         ; 0206FA68 070098e8
	blx      sl                       ; 0206FA6C 3aff2fe1
	cmp      r0, #0                   ; 0206FA70 000050e3
	bne      .loc_0206FAA4            ; 0206FA74 0a00001a
	ldr      r2, [r4, #4]             ; 0206FA78 042094e5
	ldr      r1, [r8, #8]             ; 0206FA7C 081098e5
	mov      r0, fp                   ; 0206FA80 0b00a0e1
	sub      r1, r2, r1               ; 0206FA84 011042e0
	str      r1, [r4, #4]             ; 0206FA88 041084e5
	ldmib    r8, {r1, r2}             ; 0206FA8C 060098e9
	bl       Sub_02061338             ; 0206FA90 28c6ffeb
	str      r5, [r8, #4]             ; 0206FA94 045088e5
	str      r5, [r8, #8]             ; 0206FA98 085088e5
	str      r5, [r8]                 ; 0206FA9C 005088e5
	b        .loc_0206FAB0            ; 0206FAA0 020000ea
.loc_0206FAA4:
	add      sb, sb, #1               ; 0206FAA4 019089e2
	cmp      sb, #3                   ; 0206FAA8 030059e3
	blt      .loc_0206FA64            ; 0206FAAC ecffffba
.loc_0206FAB0:
	cmp      sb, #3                   ; 0206FAB0 030059e3
	beq      .loc_0206FAC4            ; 0206FAB4 0200000a
	ldr      r8, [r8, #0xc]           ; 0206FAB8 0c8098e5
	cmp      r8, #0                   ; 0206FABC 000058e3
	bne      .loc_0206FA60            ; 0206FAC0 e6ffff1a
.loc_0206FAC4:
	ldr      r4, [pc, #0x4c]          ; 0206FAC4 4c409fe5
	ldr      r1, [r4]                 ; 0206FAC8 001094e5
	cmp      r1, #0                   ; 0206FACC 000051e3
	beq      .loc_0206FB08            ; 0206FAD0 0c00000a
	mov      r6, #4                   ; 0206FAD4 0460a0e3
	mov      r5, #0                   ; 0206FAD8 0050a0e3
.loc_0206FADC:
	ldr      r0, [r1, #4]             ; 0206FADC 040091e5
	cmp      r0, #0                   ; 0206FAE0 000050e3
	bne      .loc_0206FB08            ; 0206FAE4 0700001a
	ldr      r3, [r1, #0xc]           ; 0206FAE8 0c3091e5
	mov      r0, r6                   ; 0206FAEC 0600a0e1
	mov      r2, r5                   ; 0206FAF0 0520a0e1
	str      r3, [r4]                 ; 0206FAF4 003084e5
	bl       Sub_02061338             ; 0206FAF8 0ec6ffeb
	ldr      r1, [r4]                 ; 0206FAFC 001094e5
	cmp      r1, #0                   ; 0206FB00 000051e3
	bne      .loc_0206FADC            ; 0206FB04 f4ffff1a
.loc_0206FB08:
	mov      r0, #1                   ; 0206FB08 0100a0e3
	cmp      r1, #0                   ; 0206FB0C 000051e3
	movne    r0, #0                   ; 0206FB10 0000a013
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206FB14 f88fbde8
	.word    0x02169868          ; 0206FB18


Sub_0206FB1C::
; Contains a loop
; arm at 0x0206FB1C, 0xF4 bytes
; calls: Thunk_020612F4, Sub_02061338, Memcpy_02007ED8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0206FB1C f8432de9
	ldr      r3, [pc, #0xe0]          ; 0206FB20 e0309fe5
	mov      r7, r2                   ; 0206FB24 0270a0e1
	ldr      r2, [r3, #4]             ; 0206FB28 042093e5
	ldr      r6, [pc, #0xd8]          ; 0206FB2C d8609fe5
	mov      sb, r0                   ; 0206FB30 0090a0e1
	add      r0, r2, r7               ; 0206FB34 070082e0
	cmp      r0, #0x8000              ; 0206FB38 020950e3
	mov      r8, r1                   ; 0206FB3C 0180a0e1
	movgt    r0, #0                   ; 0206FB40 0000a0c3
	popgt    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0206FB44 f883bdc8
	ldr      r0, [r3]                 ; 0206FB48 000093e5
	cmp      r0, #0                   ; 0206FB4C 000050e3
	beq      .loc_0206FB64            ; 0206FB50 0300000a
.loc_0206FB54:
	add      r6, r0, #0xc             ; 0206FB54 0c6080e2
	ldr      r0, [r0, #0xc]           ; 0206FB58 0c0090e5
	cmp      r0, #0                   ; 0206FB5C 000050e3
	bne      .loc_0206FB54            ; 0206FB60 fbffff1a
.loc_0206FB64:
	mov      r5, #4                   ; 0206FB64 0450a0e3
	mov      r4, #0x10                ; 0206FB68 1040a0e3
	mov      r0, r5                   ; 0206FB6C 0500a0e1
	mov      r1, r4                   ; 0206FB70 0410a0e1
	bl       Thunk_020612F4           ; 0206FB74 dec5ffeb
	str      r0, [r6]                 ; 0206FB78 000086e5
	cmp      r0, #0                   ; 0206FB7C 000050e3
	moveq    r0, #0                   ; 0206FB80 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0206FB84 f883bd08
	mov      r0, r5                   ; 0206FB88 0500a0e1
	mov      r1, r7                   ; 0206FB8C 0710a0e1
	bl       Thunk_020612F4           ; 0206FB90 d7c5ffeb
	ldr      r1, [r6]                 ; 0206FB94 001096e5
	str      r0, [r1, #4]             ; 0206FB98 040081e5
	ldr      r1, [r6]                 ; 0206FB9C 001096e5
	ldr      r0, [r1, #4]             ; 0206FBA0 040091e5
	cmp      r0, #0                   ; 0206FBA4 000050e3
	bne      .loc_0206FBC4            ; 0206FBA8 0500001a
	mov      r0, r5                   ; 0206FBAC 0500a0e1
	mov      r2, r4                   ; 0206FBB0 0420a0e1
	bl       Sub_02061338             ; 0206FBB4 dfc5ffeb
	mov      r0, #0                   ; 0206FBB8 0000a0e3
	str      r0, [r6]                 ; 0206FBBC 000086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0206FBC0 f883bde8
.loc_0206FBC4:
	str      sb, [r1]                 ; 0206FBC4 009081e5
	ldr      r0, [r6]                 ; 0206FBC8 000096e5
	mov      r2, #0                   ; 0206FBCC 0020a0e3
	str      r7, [r0, #8]             ; 0206FBD0 087080e5
	ldr      r1, [r6]                 ; 0206FBD4 001096e5
	mov      r0, r8                   ; 0206FBD8 0800a0e1
	str      r2, [r1, #0xc]           ; 0206FBDC 0c2081e5
	ldr      r1, [r6]                 ; 0206FBE0 001096e5
	mov      r2, r7                   ; 0206FBE4 0720a0e1
	ldr      r1, [r1, #4]             ; 0206FBE8 041091e5
	bl       Memcpy_02007ED8          ; 0206FBEC b960feeb
	ldr      r1, [pc, #0x10]          ; 0206FBF0 10109fe5
	mov      r0, #1                   ; 0206FBF4 0100a0e3
	ldr      r2, [r1, #4]             ; 0206FBF8 042091e5
	add      r2, r2, r7               ; 0206FBFC 072082e0
	str      r2, [r1, #4]             ; 0206FC00 042081e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0206FC04 f883bde8
	.word    0x02169868          ; 0206FC08
	.word    0x02169868          ; 0206FC0C


Thunk_0206FC10::
; Thunk/veneer: forwards control to another routine
; arm at 0x0206FC10, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 0206FC10 04c09fe5
	mov      r1, #1                   ; 0206FC14 0110a0e3
	bx       ip                       ; 0206FC18 1cff2fe1
	; func pointer -> Sub_0206FC20
	.word    0x0206FC20          ; 0206FC1C


Sub_0206FC20::
; General logic (not yet identified)
; arm at 0x0206FC20, 0x94 bytes
; calls: Sub_020610C0, Sub_0206474C, Sub_02064A3C, Sub_02070424, Sub_02070B00, Sub_0206FF00, Sub_0206FA08
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0206FC20 38402de9
	mov      r4, r0                   ; 0206FC24 0040a0e1
	mov      r5, r1                   ; 0206FC28 0150a0e1
	bl       Sub_020610C0             ; 0206FC2C 23c5ffeb
	cmp      r0, #0                   ; 0206FC30 000050e3
	bne      .loc_0206FC50            ; 0206FC34 0500001a
	cmp      r5, #1                   ; 0206FC38 010055e3
	bne      .loc_0206FC58            ; 0206FC3C 0500001a
	mov      r0, r4                   ; 0206FC40 0400a0e1
	bl       Sub_0206474C             ; 0206FC44 c0d2ffeb
	cmp      r0, #0                   ; 0206FC48 000050e3
	bne      .loc_0206FC58            ; 0206FC4C 0100001a
.loc_0206FC50:
	mov      r0, #0                   ; 0206FC50 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0206FC54 3880bde8
.loc_0206FC58:
	mov      r0, r4                   ; 0206FC58 0400a0e1
	bl       Sub_02064A3C             ; 0206FC5C 76d3ffeb
	cmp      r0, #0                   ; 0206FC60 000050e3
	moveq    r0, #0                   ; 0206FC64 0000a003
	popeq    {r3, r4, r5, pc}         ; 0206FC68 3880bd08
	mov      r0, r4                   ; 0206FC6C 0400a0e1
	bl       Sub_02070424             ; 0206FC70 eb0100eb
	cmp      r0, #1                   ; 0206FC74 010050e3
	moveq    r0, #0                   ; 0206FC78 0000a003
	popeq    {r3, r4, r5, pc}         ; 0206FC7C 3880bd08
	mov      r0, r4                   ; 0206FC80 0400a0e1
	bl       Sub_02070B00             ; 0206FC84 9d0300eb
	mov      r4, r0                   ; 0206FC88 0040a0e1
	mov      r0, r5                   ; 0206FC8C 0500a0e1
	bl       Sub_0206FF00             ; 0206FC90 9a0000eb
	cmp      r4, r0                   ; 0206FC94 000054e1
	movlt    r0, #0                   ; 0206FC98 0000a0b3
	poplt    {r3, r4, r5, pc}         ; 0206FC9C 3880bdb8
	bl       Sub_0206FA08             ; 0206FCA0 58ffffeb
	cmp      r0, #0                   ; 0206FCA4 000050e3
	movne    r0, #1                   ; 0206FCA8 0100a013
	moveq    r0, #0                   ; 0206FCAC 0000a003
	pop      {r3, r4, r5, pc}         ; 0206FCB0 3880bde8


Sub_0206FCB4::
; General logic (not yet identified)
; arm at 0x0206FCB4, 0x20 bytes
; calls: Sub_0206FCD4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0206FCB4 08402de9
	mov      ip, r1                   ; 0206FCB8 01c0a0e1
	mov      r3, r2                   ; 0206FCBC 0230a0e1
	mov      r1, r0                   ; 0206FCC0 0010a0e1
	mov      r2, ip                   ; 0206FCC4 0c20a0e1
	mov      r0, #1                   ; 0206FCC8 0100a0e3
	bl       Sub_0206FCD4             ; 0206FCCC 000000eb
	pop      {r3, pc}                 ; 0206FCD0 0880bde8


Sub_0206FCD4::
; General logic (not yet identified)
; arm at 0x0206FCD4, 0x124 bytes
; calls: Sub_0207040C, Sub_0206FC20, Sub_0206FE94, Sub_0207045C, Sub_02070B00
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0206FCD4 f0472de9
	sub      sp, sp, #8               ; 0206FCD8 08d04de2
	mov      r8, r1                   ; 0206FCDC 0180a0e1
	mov      sb, r0                   ; 0206FCE0 0090a0e1
	mov      r0, r8                   ; 0206FCE4 0800a0e1
	mov      r7, r2                   ; 0206FCE8 0270a0e1
	mov      r6, r3                   ; 0206FCEC 0360a0e1
	bl       Sub_0207040C             ; 0206FCF0 c50100eb
	mov      r5, r0                   ; 0206FCF4 0050a0e1
	mov      r0, r8                   ; 0206FCF8 0800a0e1
	mov      r1, sb                   ; 0206FCFC 0910a0e1
	bl       Sub_0206FC20             ; 0206FD00 c6ffffeb
	cmp      r0, #0                   ; 0206FD04 000050e3
	addeq    sp, sp, #8               ; 0206FD08 08d08d02
	mov      r0, #0                   ; 0206FD0C 0000a0e3
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 0206FD10 f087bd08
	mov      r4, #1                   ; 0206FD14 0140a0e3
	strb     r4, [r5, #0x1c]          ; 0206FD18 1c40c5e5
	str      r7, [r5]                 ; 0206FD1C 007085e5
	str      r0, [r5, #0xc]           ; 0206FD20 0c0085e5
	add      sl, sp, #0               ; 0206FD24 00a08de2
	mov      r0, sl                   ; 0206FD28 0a00a0e1
	mov      r1, sb                   ; 0206FD2C 0910a0e1
	mov      r2, r6                   ; 0206FD30 0620a0e1
	str      r6, [r5, #0x14]          ; 0206FD34 146085e5
	bl       Sub_0206FE94             ; 0206FD38 550000eb
	mov      r0, r8                   ; 0206FD3C 0800a0e1
	mov      r1, sl                   ; 0206FD40 0a10a0e1
	mov      r3, r4                   ; 0206FD44 0430a0e1
	mov      r2, #8                   ; 0206FD48 0820a0e3
	bl       Sub_0207045C             ; 0206FD4C c20100eb
	ldr      r0, [pc, #0x9c]          ; 0206FD50 9c009fe5
	ldr      r0, [r0]                 ; 0206FD54 000090e5
	add      r0, r0, #0x700           ; 0206FD58 070c80e2
	ldrh     r4, [r0, #0x20]          ; 0206FD5C b042d0e1
	mov      r0, r8                   ; 0206FD60 0800a0e1
	cmp      r6, r4                   ; 0206FD64 040056e1
	movle    r4, r6                   ; 0206FD68 0640a0d1
	bl       Sub_02070B00             ; 0206FD6C 630300eb
	cmp      r4, r0                   ; 0206FD70 000054e1
	addgt    sp, sp, #8               ; 0206FD74 08d08dc2
	movgt    r0, #1                   ; 0206FD78 0100a0c3
	popgt    {r4, r5, r6, r7, r8, sb, sl, pc} ; 0206FD7C f087bdc8
	mov      r0, r8                   ; 0206FD80 0800a0e1
	mov      r1, r7                   ; 0206FD84 0710a0e1
	mov      r2, r4                   ; 0206FD88 0420a0e1
	mov      r3, #1                   ; 0206FD8C 0130a0e3
	bl       Sub_0207045C             ; 0206FD90 b10100eb
	ldr      r0, [r5, #0xc]           ; 0206FD94 0c0095e5
	add      r1, r0, r4               ; 0206FD98 041080e0
	str      r1, [r5, #0xc]           ; 0206FD9C 0c1085e5
	ldr      r0, [r5, #0x14]          ; 0206FDA0 140095e5
	cmp      r1, r0                   ; 0206FDA4 000051e1
	bne      .loc_0206FDE8            ; 0206FDA8 0e00001a
	mov      r2, #0                   ; 0206FDAC 0020a0e3
	strb     r2, [r5, #0x1c]          ; 0206FDB0 1c20c5e5
	str      r2, [r5]                 ; 0206FDB4 002085e5
	str      r2, [r5, #0xc]           ; 0206FDB8 0c2085e5
	ldr      r1, [pc, #0x30]          ; 0206FDBC 30109fe5
	str      r2, [r5, #0x14]          ; 0206FDC0 142085e5
	ldr      r1, [r1]                 ; 0206FDC4 001091e5
	ldr      r3, [r1, #0x700]         ; 0206FDC8 003791e5
	cmp      r3, #0                   ; 0206FDCC 000053e3
	beq      .loc_0206FDE8            ; 0206FDD0 0400000a
	cmp      sb, #1                   ; 0206FDD4 010059e3
	bne      .loc_0206FDE8            ; 0206FDD8 0200001a
	ldr      r2, [r1, #0x710]         ; 0206FDDC 102791e5
	mov      r1, r8                   ; 0206FDE0 0810a0e1
	blx      r3                       ; 0206FDE4 33ff2fe1
.loc_0206FDE8:
	mov      r0, #1                   ; 0206FDE8 0100a0e3
	add      sp, sp, #8               ; 0206FDEC 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0206FDF0 f087bde8
	.word    0x02169870          ; 0206FDF4


Sub_0206FDF8::
; General logic (not yet identified)
; arm at 0x0206FDF8, 0x9C bytes
; calls: Sub_0207040C, Sub_02070440
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0206FDF8 f8402de9
	mov      r7, r0                   ; 0206FDFC 0070a0e1
	mov      r6, r1                   ; 0206FE00 0160a0e1
	mov      r5, r2                   ; 0206FE04 0250a0e1
	bl       Sub_0207040C             ; 0206FE08 7f0100eb
	mov      r4, r0                   ; 0206FE0C 0040a0e1
	mov      r0, r7                   ; 0206FE10 0700a0e1
	bl       Sub_02070440             ; 0206FE14 890100eb
	cmp      r0, #2                   ; 0206FE18 020050e3
	moveq    r0, #0                   ; 0206FE1C 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 0206FE20 f880bd08
	str      r6, [r4, #4]             ; 0206FE24 046084e5
	str      r5, [r4, #8]             ; 0206FE28 085084e5
	mov      r0, #1                   ; 0206FE2C 0100a0e3
	strb     r0, [r4, #0x1d]          ; 0206FE30 1d00c4e5
	mov      r1, #0                   ; 0206FE34 0010a0e3
	str      r1, [r4, #0x10]          ; 0206FE38 101084e5
	str      r1, [r4, #0x18]          ; 0206FE3C 181084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0206FE40 f880bde8
	.word    0xE59F201C          ; 0206FE44
	.word    0xE5923000          ; 0206FE48
	.word    0xE3530000          ; 0206FE4C
	.word    0x03A00000          ; 0206FE50
	.word    0x15830700          ; 0206FE54
	.word    0x15922000          ; 0206FE58
	.word    0x13A00001          ; 0206FE5C
	.word    0x15821710          ; 0206FE60
	.word    0xE12FFF1E          ; 0206FE64
	.word    0x02169870          ; 0206FE68
	.word    0xE59F201C          ; 0206FE6C
	.word    0xE5923000          ; 0206FE70
	.word    0xE3530000          ; 0206FE74
	.word    0x03A00000          ; 0206FE78
	.word    0x15830704          ; 0206FE7C
	.word    0x15922000          ; 0206FE80
	.word    0x13A00001          ; 0206FE84
	.word    0x15821714          ; 0206FE88
	.word    0xE12FFF1E          ; 0206FE8C
	.word    0x02169870          ; 0206FE90


Sub_0206FE94::
; General logic (not yet identified)
; arm at 0x0206FE94, 0x30 bytes
; calls: Memcpy_0201EADC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0206FE94 70402de9
	mov      r6, r0                   ; 0206FE98 0060a0e1
	mov      r5, r1                   ; 0206FE9C 0150a0e1
	mov      r4, r2                   ; 0206FEA0 0240a0e1
	; ptr 0x02151768
	ldr      r1, [pc, #0x14]          ; 0206FEA4 14109fe5
	add      r0, r6, #6               ; 0206FEA8 060086e2
	mov      r2, #2                   ; 0206FEAC 0220a0e3
	bl       Memcpy_0201EADC          ; 0206FEB0 09bbfeeb
	strh     r5, [r6, #4]             ; 0206FEB4 b450c6e1
	str      r4, [r6]                 ; 0206FEB8 004086e5
	pop      {r4, r5, r6, pc}         ; 0206FEBC 7080bde8
	.word    0x02151768          ; 0206FEC0


Sub_0206FEC4::
; General logic (not yet identified)
; arm at 0x0206FEC4, 0x3C bytes
; calls: MiCpuCopy8, Strlen_0201C66C
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0206FEC4 08402de9
	sub      sp, sp, #8               ; 0206FEC8 08d04de2
	add      r1, sp, #0               ; 0206FECC 00108de2
	mov      r2, #8                   ; 0206FED0 0820a0e3
	bl       MiCpuCopy8               ; 0206FED4 8960feeb
	; ptr 0x02151768
	ldr      r1, [pc, #0x1c]          ; 0206FED8 1c109fe5
	add      r0, sp, #6               ; 0206FEDC 06008de2
	mov      r2, #2                   ; 0206FEE0 0220a0e3
	bl       Strlen_0201C66C          ; 0206FEE4 e0b1feeb
	cmp      r0, #0                   ; 0206FEE8 000050e3
	ldrheq   r0, [sp, #4]             ; 0206FEEC b400dd01
	movne    r0, #0                   ; 0206FEF0 0000a013
	add      sp, sp, #8               ; 0206FEF4 08d08de2
	pop      {r3, pc}                 ; 0206FEF8 0880bde8
	.word    0x02151768          ; 0206FEFC


Sub_0206FF00::
; Uses multiply instructions
; arm at 0x0206FF00, 0x54 bytes
; calls: GameGetContextField50
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0206FF00 08402de9
	cmp      r0, #2                   ; 0206FF04 020050e3
	beq      .loc_0206FF20            ; 0206FF08 0400000a
	cmp      r0, #3                   ; 0206FF0C 030050e3
	beq      .loc_0206FF28            ; 0206FF10 0400000a
	cmp      r0, #4                   ; 0206FF14 040050e3
	beq      .loc_0206FF30            ; 0206FF18 0400000a
	b        .loc_0206FF4C            ; 0206FF1C 0a0000ea
.loc_0206FF20:
	mov      r0, #0x24                ; 0206FF20 2400a0e3
	pop      {r3, pc}                 ; 0206FF24 0880bde8
.loc_0206FF28:
	mov      r0, #0xc                 ; 0206FF28 0c00a0e3
	pop      {r3, pc}                 ; 0206FF2C 0880bde8
.loc_0206FF30:
	bl       GameGetContextField50    ; 0206FF30 d7fbffeb
	subs     r1, r0, #1               ; 0206FF34 011050e2
	moveq    r0, #0x10                ; 0206FF38 1000a003
	movne    r0, #0x18                ; 0206FF3C 1800a013
	mulne    r0, r1, r0               ; 0206FF40 91000010
	addne    r0, r0, #0x10            ; 0206FF44 10008012
	pop      {r3, pc}                 ; 0206FF48 0880bde8
.loc_0206FF4C:
	mov      r0, #8                   ; 0206FF4C 0800a0e3
	pop      {r3, pc}                 ; 0206FF50 0880bde8


Sub_0206FF54::
; Leaf function (calls nothing)
; arm at 0x0206FF54, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x18]          ; 0206FF54 18109fe5
	ldr      r1, [r1]                 ; 0206FF58 001091e5
	cmp      r1, #0                   ; 0206FF5C 000051e3
	cmpne    r0, #0                   ; 0206FF60 00005013
	moveq    r0, #0                   ; 0206FF64 0000a003
	strne    r0, [r1, #0x724]         ; 0206FF68 24078115
	movne    r0, #1                   ; 0206FF6C 0100a013
	bx       lr                       ; 0206FF70 1eff2fe1
	.word    0x02169870          ; 0206FF74


Sub_0206FF78::
; Leaf function (calls nothing)
; arm at 0x0206FF78, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0206FF78 10009fe5
	ldr      r0, [r0]                 ; 0206FF7C 000090e5
	cmp      r0, #0                   ; 0206FF80 000050e3
	ldrne    r0, [r0, #0x724]         ; 0206FF84 24079015
	moveq    r0, #0                   ; 0206FF88 0000a003
	bx       lr                       ; 0206FF8C 1eff2fe1
	.word    0x02169870          ; 0206FF90


Sub_0206FF94::
; General logic (not yet identified)
; arm at 0x0206FF94, 0x48 bytes
; calls: MiCpuFill8, Sub_0206FF54, Sub_0206F98C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0206FF94 10402de9
	ldr      r4, [pc, #0x2c]          ; 0206FF98 2c409fe5
	ldr      r2, [pc, #0x2c]          ; 0206FF9C 2c209fe5
	str      r0, [r4]                 ; 0206FFA0 000084e5
	mov      r1, #0                   ; 0206FFA4 0010a0e3
	bl       MiCpuFill8               ; 0206FFA8 f65ffeeb
	ldr      r0, [r4]                 ; 0206FFAC 000094e5
	ldr      r2, [pc, #0x1c]          ; 0206FFB0 1c209fe5
	add      r1, r0, #0x700           ; 0206FFB4 071c80e2
	ldr      r0, [pc, #0x18]          ; 0206FFB8 18009fe5
	strh     r2, [r1, #0x20]          ; 0206FFBC b022c1e1
	bl       Sub_0206FF54             ; 0206FFC0 e3ffffeb
	bl       Sub_0206F98C             ; 0206FFC4 70feffeb
	pop      {r4, pc}                 ; 0206FFC8 1080bde8
	.word    0x02169870          ; 0206FFCC
	.word    0x00000728          ; 0206FFD0
	.word    0x000005B9          ; 0206FFD4
	.word    0x00004E20          ; 0206FFD8


Timer_0206FFDC::
; General logic (not yet identified)
; arm at 0x0206FFDC, 0x58 bytes, class: timer
; calls: Timer_02070B24, Sub_020705D8, Sub_020706E8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0206FFDC f8402de9
	ldr      ip, [pc, #0x48]          ; 0206FFE0 48c09fe5
	mov      r7, r0                   ; 0206FFE4 0070a0e1
	ldr      ip, [ip]                 ; 0206FFE8 00c09ce5
	mov      r6, r1                   ; 0206FFEC 0160a0e1
	cmp      ip, #0                   ; 0206FFF0 00005ce3
	mov      r5, r2                   ; 0206FFF4 0250a0e1
	cmpne    r6, #0                   ; 0206FFF8 00005613
	mov      r4, r3                   ; 0206FFFC 0340a0e1
	cmpne    r5, #0                   ; 02070000 00005513
	popeq    {r3, r4, r5, r6, r7, pc} ; 02070004 f880bd08
	bl       Timer_02070B24           ; 02070008 c50200eb
	cmp      r4, #0                   ; 0207000C 000054e3
	mov      r0, r7                   ; 02070010 0700a0e1
	mov      r1, r6                   ; 02070014 0610a0e1
	mov      r2, r5                   ; 02070018 0520a0e1
	beq      .loc_02070028            ; 0207001C 0100000a
	bl       Sub_020705D8             ; 02070020 6c0100eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02070024 f880bde8
.loc_02070028:
	bl       Sub_020706E8             ; 02070028 ae0100eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0207002C f880bde8
	.word    0x02169870          ; 02070030


Sub_02070034::
; General logic (not yet identified)
; arm at 0x02070034, 0x40 bytes
; calls: Sub_02064954
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02070034 38402de9
	ldr      r4, [pc, #0x30]          ; 02070038 30409fe5
	mov      r5, r1                   ; 0207003C 0150a0e1
	ldr      r1, [r4]                 ; 02070040 001094e5
	ldr      r1, [r1, #0x70c]         ; 02070044 0c1791e5
	cmp      r1, #0                   ; 02070048 000051e3
	popeq    {r3, r4, r5, pc}         ; 0207004C 3880bd08
	bl       Sub_02064954             ; 02070050 3fd2ffeb
	ldr      r3, [r4]                 ; 02070054 003094e5
	mov      r1, r0                   ; 02070058 0010a0e1
	ldr      r2, [r3, #0x71c]         ; 0207005C 1c2793e5
	ldr      r3, [r3, #0x70c]         ; 02070060 0c3793e5
	mov      r0, r5                   ; 02070064 0500a0e1
	blx      r3                       ; 02070068 33ff2fe1
	pop      {r3, r4, r5, pc}         ; 0207006C 3880bde8
	.word    0x02169870          ; 02070070


Sub_02070074::
; Contains a loop
; arm at 0x02070074, 0x2C8 bytes
; calls: Sub_02064680, OsGetTick, Sub_0206FF78, Sub_02064808, Sub_0206ED54, Sub_0206E354, Sub_02064638, Sub_0207040C ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02070074 f84f2de9
	sub      sp, sp, #8               ; 02070078 08d04de2
	ldr      r0, [pc, #0x2b0]         ; 0207007C b0029fe5
	mov      fp, #0                   ; 02070080 00b0a0e3
	ldr      r0, [r0]                 ; 02070084 000090e5
	cmp      r0, #0                   ; 02070088 000050e3
	addeq    sp, sp, #8               ; 0207008C 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02070090 f88fbd08
	add      r0, sp, #4               ; 02070094 04008de2
	bl       Sub_02064680             ; 02070098 78d1ffeb
	mov      r6, r0                   ; 0207009C 0060a0e1
	bl       OsGetTick                ; 020700A0 655afeeb
	mov      sb, r0                   ; 020700A4 0090a0e1
	mov      sl, r1                   ; 020700A8 01a0a0e1
	bl       Sub_0206FF78             ; 020700AC b1ffffeb
	mov      r7, r0                   ; 020700B0 0070a0e1
	bl       Sub_02064808             ; 020700B4 d3d1ffeb
	cmp      r0, #0                   ; 020700B8 000050e3
	bne      .loc_020700D8            ; 020700BC 0500001a
	bl       Sub_0206ED54             ; 020700C0 23fbffeb
	cmp      r0, #0                   ; 020700C4 000050e3
	beq      .loc_02070154            ; 020700C8 2100000a
	bl       Sub_0206E354             ; 020700CC a0f8ffeb
	cmp      r0, #0                   ; 020700D0 000050e3
	beq      .loc_02070154            ; 020700D4 1e00000a
.loc_020700D8:
	cmp      r6, #0                   ; 020700D8 000056e3
	mov      r5, #0                   ; 020700DC 0050a0e3
	ble      .loc_020701B0            ; 020700E0 320000da
	ldr      r4, [pc, #0x24c]         ; 020700E4 4c429fe5
.loc_020700E8:
	ldr      r0, [sp, #4]             ; 020700E8 04009de5
	ldrb     r8, [r0, r5]             ; 020700EC 0580d0e7
	bl       Sub_02064638             ; 020700F0 50d1ffeb
	cmp      r8, r0                   ; 020700F4 000058e1
	beq      .loc_02070144            ; 020700F8 1100000a
	mov      r0, r8                   ; 020700FC 0800a0e1
	bl       Sub_0207040C             ; 02070100 c10000eb
	ldr      r2, [r0, #0x30]          ; 02070104 302090e5
	ldr      r3, [r0, #0x34]          ; 02070108 343090e5
	subs     r2, sb, r2               ; 0207010C 022059e0
	sbc      r0, sl, r3               ; 02070110 0300cae0
	lsl      r1, r0, #6               ; 02070114 0013a0e1
	orr      r1, r1, r2, lsr #26      ; 02070118 221d81e1
	lsl      r0, r2, #6               ; 0207011C 0203a0e1
	mov      r2, r4                   ; 02070120 0420a0e1
	mov      r3, fp                   ; 02070124 0b30a0e1
	bl       Thunk_02023F00           ; 02070128 74cffeeb
	cmp      r0, r7                   ; 0207012C 070050e1
	bls      .loc_02070144            ; 02070130 0300009a
	mov      r0, r8                   ; 02070134 0800a0e1
	bl       Sub_02064CA4             ; 02070138 d9d2ffeb
	mov      r0, #1                   ; 0207013C 0100a0e3
	bl       Sub_0206E5C4             ; 02070140 1ff9ffeb
.loc_02070144:
	add      r5, r5, #1               ; 02070144 015085e2
	cmp      r5, r6                   ; 02070148 060055e1
	blt      .loc_020700E8            ; 0207014C e5ffffba
	b        .loc_020701B0            ; 02070150 160000ea
.loc_02070154:
	bl       Sub_02065600             ; 02070154 29d5ffeb
	mov      r4, r0                   ; 02070158 0040a0e1
	cmp      r4, #0xff                ; 0207015C ff0054e3
	beq      .loc_020701B0            ; 02070160 1200000a
	bl       Sub_02064638             ; 02070164 33d1ffeb
	cmp      r4, r0                   ; 02070168 000054e1
	beq      .loc_020701B0            ; 0207016C 0f00000a
	mov      r0, r4                   ; 02070170 0400a0e1
	bl       Sub_0207040C             ; 02070174 a40000eb
	ldr      r2, [r0, #0x30]          ; 02070178 302090e5
	ldr      r3, [r0, #0x34]          ; 0207017C 343090e5
	subs     r5, sb, r2               ; 02070180 025059e0
	sbc      r0, sl, r3               ; 02070184 0300cae0
	lsl      r1, r0, #6               ; 02070188 0013a0e1
	ldr      r2, [pc, #0x1a4]         ; 0207018C a4219fe5
	orr      r1, r1, r5, lsr #26      ; 02070190 251d81e1
	lsl      r0, r5, #6               ; 02070194 0503a0e1
	mov      r3, #0                   ; 02070198 0030a0e3
	bl       Thunk_02023F00           ; 0207019C 57cffeeb
	cmp      r0, r7                   ; 020701A0 070050e1
	bls      .loc_020701B0            ; 020701A4 0100009a
	mov      r0, r4                   ; 020701A8 0400a0e1
	bl       Sub_02064CA4             ; 020701AC bcd2ffeb
.loc_020701B0:
	cmp      r6, #0                   ; 020701B0 000056e3
	mov      sb, #0                   ; 020701B4 0090a0e3
	addle    sp, sp, #8               ; 020701B8 08d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020701BC f88fbdd8
.loc_020701C0:
	ldr      r0, [sp, #4]             ; 020701C0 04009de5
	ldrb     r7, [r0, sb]             ; 020701C4 0970d0e7
	bl       Thunk_0206FA24           ; 020701C8 15feffeb
	mov      r0, r7                   ; 020701CC 0700a0e1
	bl       Sub_0206474C             ; 020701D0 5dd1ffeb
	cmp      r0, #0                   ; 020701D4 000050e3
	beq      .loc_0207025C            ; 020701D8 1f00000a
	bl       OsGetTick                ; 020701DC 165afeeb
	mov      r5, r0                   ; 020701E0 0050a0e1
	mov      r0, r7                   ; 020701E4 0700a0e1
	mov      sl, r1                   ; 020701E8 01a0a0e1
	bl       Sub_0207040C             ; 020701EC 860000eb
	ldr      r1, [pc, #0x13c]         ; 020701F0 3c119fe5
	mov      r4, r0                   ; 020701F4 0040a0e1
	ldr      r8, [r1]                 ; 020701F8 008091e5
	ldr      fp, [r8, #0x708]         ; 020701FC 08b798e5
	cmp      fp, #0                   ; 02070200 00005be3
	ldrne    r0, [r4, #0x2c]          ; 02070204 2c009415
	strne    r0, [sp]                 ; 02070208 00008d15
	cmpne    r0, #0                   ; 0207020C 00005013
	beq      .loc_0207025C            ; 02070210 1100000a
	ldr      r0, [r4, #0x24]          ; 02070214 240094e5
	ldr      r1, [r4, #0x28]          ; 02070218 281094e5
	subs     r2, r5, r0               ; 0207021C 002055e0
	sbc      r0, sl, r1               ; 02070220 0100cae0
	lsl      r1, r0, #6               ; 02070224 0013a0e1
	orr      r1, r1, r2, lsr #26      ; 02070228 221d81e1
	lsl      r0, r2, #6               ; 0207022C 0203a0e1
	ldr      r2, [pc, #0x100]         ; 02070230 00219fe5
	mov      r3, #0                   ; 02070234 0030a0e3
	bl       Thunk_02023F00           ; 02070238 30cffeeb
	ldr      r1, [sp]                 ; 0207023C 00109de5
	cmp      r0, r1                   ; 02070240 010050e1
	bls      .loc_0207025C            ; 02070244 0400009a
	ldr      r1, [r8, #0x718]         ; 02070248 181798e5
	mov      r0, r7                   ; 0207024C 0700a0e1
	blx      fp                       ; 02070250 3bff2fe1
	str      r5, [r4, #0x24]          ; 02070254 245084e5
	str      sl, [r4, #0x28]          ; 02070258 28a084e5
.loc_0207025C:
	bl       Sub_02064638             ; 0207025C f5d0ffeb
	cmp      r7, r0                   ; 02070260 000057e1
	beq      .loc_02070320            ; 02070264 2d00000a
	mov      r0, r7                   ; 02070268 0700a0e1
	bl       Sub_02070424             ; 0207026C 6c0000eb
	cmp      r0, #1                   ; 02070270 010050e3
	bne      .loc_02070320            ; 02070274 2900001a
	mov      r0, r7                   ; 02070278 0700a0e1
	bl       Sub_0207040C             ; 0207027C 620000eb
	mov      r4, r0                   ; 02070280 0040a0e1
	ldr      r0, [pc, #0xa8]          ; 02070284 a8009fe5
	ldr      r2, [r4, #0x14]          ; 02070288 142094e5
	ldr      r0, [r0]                 ; 0207028C 000090e5
	ldr      r1, [r4, #0xc]           ; 02070290 0c1094e5
	add      r0, r0, #0x700           ; 02070294 070c80e2
	ldrh     r5, [r0, #0x20]          ; 02070298 b052d0e1
	sub      r0, r2, r1               ; 0207029C 010042e0
	cmp      r0, r5                   ; 020702A0 050050e1
	movle    r5, r0                   ; 020702A4 0050a0d1
	mov      r0, r7                   ; 020702A8 0700a0e1
	bl       Sub_02070B00             ; 020702AC 130200eb
	cmp      r0, r5                   ; 020702B0 050050e1
	blt      .loc_02070320            ; 020702B4 190000ba
	ldr      r3, [r4]                 ; 020702B8 003094e5
	ldr      r1, [r4, #0xc]           ; 020702BC 0c1094e5
	mov      r0, r7                   ; 020702C0 0700a0e1
	add      r1, r3, r1               ; 020702C4 011083e0
	mov      r2, r5                   ; 020702C8 0520a0e1
	mov      r3, #1                   ; 020702CC 0130a0e3
	bl       Sub_0207045C             ; 020702D0 610000eb
	ldr      r0, [r4, #0xc]           ; 020702D4 0c0094e5
	add      r1, r0, r5               ; 020702D8 051080e0
	str      r1, [r4, #0xc]           ; 020702DC 0c1084e5
	ldr      r0, [r4, #0x14]          ; 020702E0 140094e5
	cmp      r1, r0                   ; 020702E4 000051e1
	bne      .loc_02070320            ; 020702E8 0c00001a
	mov      r1, #0                   ; 020702EC 0010a0e3
	strb     r1, [r4, #0x1c]          ; 020702F0 1c10c4e5
	str      r1, [r4]                 ; 020702F4 001084e5
	str      r1, [r4, #0xc]           ; 020702F8 0c1084e5
	str      r1, [r4, #0x14]          ; 020702FC 141084e5
	ldr      r1, [pc, #0x2c]          ; 02070300 2c109fe5
	ldr      r1, [r1]                 ; 02070304 001091e5
	ldr      r3, [r1, #0x700]         ; 02070308 003791e5
	cmp      r3, #0                   ; 0207030C 000053e3
	beq      .loc_02070320            ; 02070310 0200000a
	ldr      r2, [r1, #0x710]         ; 02070314 102791e5
	mov      r1, r7                   ; 02070318 0710a0e1
	blx      r3                       ; 0207031C 33ff2fe1
.loc_02070320:
	add      sb, sb, #1               ; 02070320 019089e2
	cmp      sb, r6                   ; 02070324 060059e1
	blt      .loc_020701C0            ; 02070328 a4ffffba
	add      sp, sp, #8               ; 0207032C 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02070330 f88fbde8
	.word    0x02169870          ; 02070334
	.word    0x000082EA          ; 02070338


Sub_0207033C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0207033C, 0x8C bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x80]          ; 0207033C 80209fe5
	ldr      r3, [r2]                 ; 02070340 003092e5
	cmp      r3, #0                   ; 02070344 000053e3
	bxeq     lr                       ; 02070348 1eff2f01
	mov      r1, #0x38                ; 0207034C 3810a0e3
	mul      r1, r0, r1               ; 02070350 900101e0
	add      r3, r3, r1               ; 02070354 013083e0
	mov      r0, #0                   ; 02070358 0000a0e3
	str      r0, [r3, #0xc]           ; 0207035C 0c0083e5
	ldr      r3, [r2]                 ; 02070360 003092e5
	add      r3, r3, r1               ; 02070364 013083e0
	str      r0, [r3, #0x10]          ; 02070368 100083e5
	ldr      r3, [r2]                 ; 0207036C 003092e5
	add      r3, r3, r1               ; 02070370 013083e0
	str      r0, [r3, #0x14]          ; 02070374 140083e5
	ldr      r3, [r2]                 ; 02070378 003092e5
	add      r3, r3, r1               ; 0207037C 013083e0
	str      r0, [r3, #0x18]          ; 02070380 180083e5
	ldr      r3, [r2]                 ; 02070384 003092e5
	add      r3, r3, r1               ; 02070388 013083e0
	strb     r0, [r3, #0x1c]          ; 0207038C 1c00c3e5
	ldr      r3, [r2]                 ; 02070390 003092e5
	add      r3, r3, r1               ; 02070394 013083e0
	str      r0, [r3, #4]             ; 02070398 040083e5
	ldr      r3, [r2]                 ; 0207039C 003092e5
	add      r3, r3, r1               ; 020703A0 013083e0
	str      r0, [r3, #8]             ; 020703A4 080083e5
	ldr      r3, [r2]                 ; 020703A8 003092e5
	add      r3, r3, r1               ; 020703AC 013083e0
	strb     r0, [r3, #0x1d]          ; 020703B0 1d00c3e5
	ldr      r2, [r2]                 ; 020703B4 002092e5
	add      r1, r2, r1               ; 020703B8 011082e0
	strh     r0, [r1, #0x22]          ; 020703BC b202c1e1
	bx       lr                       ; 020703C0 1eff2fe1
	.word    0x02169870          ; 020703C4


Sub_020703C8::
; Leaf function (calls nothing)
; arm at 0x020703C8, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 020703C8 0c009fe5
	mov      r1, #0                   ; 020703CC 0010a0e3
	; func pointer
	ldr      ip, [pc, #8]             ; 020703D0 08c09fe5
	str      r1, [r0]                 ; 020703D4 001080e5
	bx       ip                       ; 020703D8 1cff2fe1
	.word    0x02169870          ; 020703DC
	; func pointer -> Sub_0206F9A4
	.word    0x0206F9A4          ; 020703E0


Timer_020703E4::
; General logic (not yet identified)
; arm at 0x020703E4, 0x28 bytes, class: timer
; calls: OsGetTick, Sub_0207040C
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020703E4 38402de9
	mov      r5, r0                   ; 020703E8 0050a0e1
	bl       OsGetTick                ; 020703EC 9259feeb
	mov      r4, r0                   ; 020703F0 0040a0e1
	mov      r0, r5                   ; 020703F4 0500a0e1
	mov      r5, r1                   ; 020703F8 0150a0e1
	bl       Sub_0207040C             ; 020703FC 020000eb
	str      r4, [r0, #0x30]          ; 02070400 304080e5
	str      r5, [r0, #0x34]          ; 02070404 345080e5
	pop      {r3, r4, r5, pc}         ; 02070408 3880bde8


Sub_0207040C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0207040C, 0x18 bytes
; called from 6 known site(s)
	.arm
	ldr      r2, [pc, #0xc]           ; 0207040C 0c209fe5
	mov      r1, #0x38                ; 02070410 3810a0e3
	ldr      r2, [r2]                 ; 02070414 002092e5
	mla      r0, r1, r0, r2           ; 02070418 912020e0
	bx       lr                       ; 0207041C 1eff2fe1
	.word    0x02169870          ; 02070420


Sub_02070424::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02070424, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r2, [pc, #0x10]          ; 02070424 10209fe5
	mov      r1, #0x38                ; 02070428 3810a0e3
	ldr      r2, [r2]                 ; 0207042C 002092e5
	mla      r1, r0, r1, r2           ; 02070430 902121e0
	ldrb     r0, [r1, #0x1c]          ; 02070434 1c00d1e5
	bx       lr                       ; 02070438 1eff2fe1
	.word    0x02169870          ; 0207043C


Sub_02070440::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02070440, 0x1C bytes
; called from 4 known site(s)
	.arm
	ldr      r2, [pc, #0x10]          ; 02070440 10209fe5
	mov      r1, #0x38                ; 02070444 3810a0e3
	ldr      r2, [r2]                 ; 02070448 002092e5
	mla      r1, r0, r1, r2           ; 0207044C 902121e0
	ldrb     r0, [r1, #0x1d]          ; 02070450 1d00d1e5
	bx       lr                       ; 02070454 1eff2fe1
	.word    0x02169870          ; 02070458


Sub_0207045C::
; General logic (not yet identified)
; arm at 0x0207045C, 0x88 bytes
; calls: Sub_020648F4, Thunk_0206FA24, Sub_02047078, Sub_0206FB1C, Sub_020610DC
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0207045C f8402de9
	mov      r5, r3                   ; 02070460 0350a0e1
	mov      r7, r1                   ; 02070464 0170a0e1
	mov      r6, r2                   ; 02070468 0260a0e1
	bl       Sub_020648F4             ; 0207046C 20d1ffeb
	mov      r4, r0                   ; 02070470 0040a0e1
	cmp      r5, #0                   ; 02070474 000055e3
	beq      .loc_020704CC            ; 02070478 1300000a
	bl       Thunk_0206FA24           ; 0207047C 68fdffeb
	cmp      r0, #0                   ; 02070480 000050e3
	beq      .loc_020704A4            ; 02070484 0600000a
	mov      r0, r4                   ; 02070488 0400a0e1
	mov      r1, r7                   ; 0207048C 0710a0e1
	mov      r2, r6                   ; 02070490 0620a0e1
	mov      r3, r5                   ; 02070494 0530a0e1
	bl       Sub_02047078             ; 02070498 f65affeb
	cmp      r0, #0                   ; 0207049C 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020704A0 f880bd08
.loc_020704A4:
	mov      r0, r4                   ; 020704A4 0400a0e1
	mov      r1, r7                   ; 020704A8 0710a0e1
	mov      r2, r6                   ; 020704AC 0620a0e1
	bl       Sub_0206FB1C             ; 020704B0 99fdffeb
	cmp      r0, #0                   ; 020704B4 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020704B8 f880bd18
	ldr      r1, [pc, #0x1c]          ; 020704BC 1c109fe5
	mov      r0, #6                   ; 020704C0 0600a0e3
	bl       Sub_020610DC             ; 020704C4 04c3ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020704C8 f880bde8
.loc_020704CC:
	mov      r1, r7                   ; 020704CC 0710a0e1
	mov      r2, r6                   ; 020704D0 0620a0e1
	mov      r3, r5                   ; 020704D4 0530a0e1
	bl       Sub_02047078             ; 020704D8 e65affeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020704DC f880bde8
	.word    0xFFFE82A2          ; 020704E0


Sub_020704E4::
; General logic (not yet identified)
; arm at 0x020704E4, 0xF4 bytes
; calls: Sub_020648F4, Sub_02064808, Sub_0206F1D4, Thunk_020612F4, Memcpy_0201EADC, MiCpuCopy8, Sub_02047078, Sub_02061338
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020704E4 f0472de9
	mov      sb, r1                   ; 020704E8 0190a0e1
	mov      sl, r0                   ; 020704EC 00a0a0e1
	mov      r0, sb                   ; 020704F0 0900a0e1
	mov      r8, r2                   ; 020704F4 0280a0e1
	mov      r7, r3                   ; 020704F8 0370a0e1
	mov      r4, #0                   ; 020704FC 0040a0e3
	bl       Sub_020648F4             ; 02070500 fbd0ffeb
	movs     r6, r0                   ; 02070504 0060b0e1
	bne      .loc_02070534            ; 02070508 0900001a
	bl       Sub_02064808             ; 0207050C bdd0ffeb
	cmp      r0, #0                   ; 02070510 000050e3
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02070514 f087bd18
	mov      r0, r4                   ; 02070518 0400a0e1
	bl       Sub_0206F1D4             ; 0207051C 2cfbffeb
	ldrb     r0, [r0, #0x16]          ; 02070520 1600d0e5
	bl       Sub_020648F4             ; 02070524 f2d0ffeb
	movs     r6, r0                   ; 02070528 0060b0e1
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 0207052C f087bd08
	mov      r4, #1                   ; 02070530 0140a0e3
.loc_02070534:
	ldr      r0, [sp, #0x20]          ; 02070534 20009de5
	cmp      r0, #1                   ; 02070538 010050e3
	cmpeq    r4, #1                   ; 0207053C 01005403
	bne      .loc_020705BC            ; 02070540 1d00001a
	mov      r5, #4                   ; 02070544 0450a0e3
	mov      r0, r5                   ; 02070548 0500a0e1
	add      r1, r7, #8               ; 0207054C 081087e2
	bl       Thunk_020612F4           ; 02070550 67c3ffeb
	movs     r4, r0                   ; 02070554 0040b0e1
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02070558 f087bd08
	; ptr 0x0215176C
	ldr      r1, [pc, #0x70]          ; 0207055C 70109fe5
	mov      r2, #3                   ; 02070560 0320a0e3
	bl       Memcpy_0201EADC          ; 02070564 5cb9feeb
	mov      r0, #1                   ; 02070568 0100a0e3
	lsl      r3, r0, sb               ; 0207056C 1039a0e1
	strb     sl, [r4, #3]             ; 02070570 03a0c4e5
	mov      r0, r8                   ; 02070574 0800a0e1
	mov      r2, r7                   ; 02070578 0720a0e1
	add      r1, r4, #8               ; 0207057C 081084e2
	str      r3, [r4, #4]             ; 02070580 043084e5
	bl       MiCpuCopy8               ; 02070584 dd5efeeb
	mov      r8, #0                   ; 02070588 0080a0e3
	mov      r0, r6                   ; 0207058C 0600a0e1
	mov      r1, r4                   ; 02070590 0410a0e1
	add      r2, r7, #8               ; 02070594 082087e2
	mov      r3, r8                   ; 02070598 0830a0e1
	bl       Sub_02047078             ; 0207059C b55affeb
	cmp      r4, #0                   ; 020705A0 000054e3
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020705A4 f087bd08
	mov      r0, r5                   ; 020705A8 0500a0e1
	mov      r1, r4                   ; 020705AC 0410a0e1
	mov      r2, r8                   ; 020705B0 0820a0e1
	bl       Sub_02061338             ; 020705B4 5fc3ffeb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020705B8 f087bde8
.loc_020705BC:
	mov      r0, r6                   ; 020705BC 0600a0e1
	mov      r1, r8                   ; 020705C0 0810a0e1
	mov      r2, r7                   ; 020705C4 0720a0e1
	mov      r3, #0                   ; 020705C8 0030a0e3
	bl       Sub_02047078             ; 020705CC a95affeb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020705D0 f087bde8
	.word    0x0215176C          ; 020705D4


Sub_020705D8::
; Uses multiply instructions
; arm at 0x020705D8, 0x110 bytes
; calls: Sub_02064954, Sub_020610DC, Sub_02070440, Sub_0206FEC4, Sub_020708B8, Timer_02070980, Sub_02070A68
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020705D8 70402de9
	mov      r6, r1                   ; 020705DC 0160a0e1
	mov      r5, r2                   ; 020705E0 0250a0e1
	bl       Sub_02064954             ; 020705E4 dad0ffeb
	mov      r4, r0                   ; 020705E8 0040a0e1
	cmp      r4, #0xff                ; 020705EC ff0054e3
	bne      .loc_02070604            ; 020705F0 0300001a
	ldr      r1, [pc, #0xe0]          ; 020705F4 e0109fe5
	mov      r0, #6                   ; 020705F8 0600a0e3
	bl       Sub_020610DC             ; 020705FC b6c2ffeb
	pop      {r4, r5, r6, pc}         ; 02070600 7080bde8
.loc_02070604:
	bl       Sub_02070440             ; 02070604 8dffffeb
	cmp      r0, #4                   ; 02070608 040050e3
	addls    pc, pc, r0, lsl #2       ; 0207060C 00f18f90
	b        .loc_020706CC            ; 02070610 2d0000ea
.loc_02070614:
	b        .loc_02070628            ; 02070614 030000ea
.loc_02070618:
	b        .loc_02070654            ; 02070618 0d0000ea
.loc_0207061C:
	b        .loc_02070668            ; 0207061C 110000ea
.loc_02070620:
	b        .loc_0207067C            ; 02070620 150000ea
.loc_02070624:
	b        .loc_02070690            ; 02070624 190000ea
.loc_02070628:
	mov      r0, r6                   ; 02070628 0600a0e1
	bl       Sub_0206FEC4             ; 0207062C 24feffeb
	cmp      r0, #2                   ; 02070630 020050e3
	poplo    {r4, r5, r6, pc}         ; 02070634 7080bd38
	cmp      r0, #5                   ; 02070638 050050e3
	pophs    {r4, r5, r6, pc}         ; 0207063C 7080bd28
	mov      r0, r4                   ; 02070640 0400a0e1
	mov      r1, r6                   ; 02070644 0610a0e1
	mov      r2, r5                   ; 02070648 0520a0e1
	bl       Sub_020708B8             ; 0207064C 990000eb
	pop      {r4, r5, r6, pc}         ; 02070650 7080bde8
.loc_02070654:
	mov      r0, r4                   ; 02070654 0400a0e1
	mov      r1, r6                   ; 02070658 0610a0e1
	mov      r2, r5                   ; 0207065C 0520a0e1
	bl       Sub_020708B8             ; 02070660 940000eb
	pop      {r4, r5, r6, pc}         ; 02070664 7080bde8
.loc_02070668:
	mov      r0, r4                   ; 02070668 0400a0e1
	mov      r1, r6                   ; 0207066C 0610a0e1
	mov      r2, r5                   ; 02070670 0520a0e1
	bl       Timer_02070980           ; 02070674 c10000eb
	pop      {r4, r5, r6, pc}         ; 02070678 7080bde8
.loc_0207067C:
	mov      r0, r4                   ; 0207067C 0400a0e1
	mov      r1, r6                   ; 02070680 0610a0e1
	mov      r2, r5                   ; 02070684 0520a0e1
	bl       Sub_02070A68             ; 02070688 f60000eb
	pop      {r4, r5, r6, pc}         ; 0207068C 7080bde8
.loc_02070690:
	mov      r0, #0x38                ; 02070690 3800a0e3
	mul      ip, r4, r0               ; 02070694 94000ce0
	ldr      r0, [pc, #0x40]          ; 02070698 40009fe5
	mov      r3, #1                   ; 0207069C 0130a0e3
	ldr      r1, [r0]                 ; 020706A0 001090e5
	mov      r2, #0                   ; 020706A4 0020a0e3
	add      r1, r1, ip               ; 020706A8 0c1081e0
	strb     r3, [r1, #0x1d]          ; 020706AC 1d30c1e5
	ldr      r1, [r0]                 ; 020706B0 001090e5
	add      r1, r1, ip               ; 020706B4 0c1081e0
	str      r2, [r1, #0x10]          ; 020706B8 102081e5
	ldr      r0, [r0]                 ; 020706BC 000090e5
	add      r0, r0, ip               ; 020706C0 0c0080e0
	str      r2, [r0, #0x18]          ; 020706C4 182080e5
	pop      {r4, r5, r6, pc}         ; 020706C8 7080bde8
.loc_020706CC:
	ldr      r1, [pc, #0x10]          ; 020706CC 10109fe5
	mov      r0, #6                   ; 020706D0 0600a0e3
	bl       Sub_020610DC             ; 020706D4 80c2ffeb
	pop      {r4, r5, r6, pc}         ; 020706D8 7080bde8
	.word    0xFFFE8298          ; 020706DC
	.word    0x02169870          ; 020706E0
	.word    0xFFFE82B6          ; 020706E4


Sub_020706E8::
; Uses multiply instructions
; Contains a loop
; arm at 0x020706E8, 0x1D0 bytes
; calls: Sub_02064954, Sub_020610DC, Strlen_0201EC70, Sub_0206DC7C, Strlen_0201C66C, MiCpuCopy8, Sub_02064808, Sub_02064638 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020706E8 f84f2de9
	sub      sp, sp, #8               ; 020706EC 08d04de2
	mov      sl, r1                   ; 020706F0 01a0a0e1
	mov      sb, r2                   ; 020706F4 0290a0e1
	bl       Sub_02064954             ; 020706F8 95d0ffeb
	mov      r6, r0                   ; 020706FC 0060a0e1
	mov      fp, #0                   ; 02070700 00b0a0e3
	mov      r7, fp                   ; 02070704 0b70a0e1
	cmp      r6, #0xff                ; 02070708 ff0056e3
	bne      .loc_02070724            ; 0207070C 0400001a
	ldr      r1, [pc, #0x190]         ; 02070710 90119fe5
	mov      r0, #6                   ; 02070714 0600a0e3
	bl       Sub_020610DC             ; 02070718 6fc2ffeb
	add      sp, sp, #8               ; 0207071C 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02070720 f88fbde8
.loc_02070724:
	cmp      sb, #0x14                ; 02070724 140059e3
	blo      .loc_02070758            ; 02070728 0a00003a
	; ptr 0x02151770
	ldr      r1, [pc, #0x178]         ; 0207072C 78119fe5
	mov      r0, sl                   ; 02070730 0a00a0e1
	mov      r2, #4                   ; 02070734 0420a0e3
	bl       Strlen_0201EC70          ; 02070738 4cb9feeb
	cmp      r0, #0                   ; 0207073C 000050e3
	bne      .loc_02070758            ; 02070740 0400001a
	mov      r0, sl                   ; 02070744 0a00a0e1
	mov      r1, sb                   ; 02070748 0910a0e1
	bl       Sub_0206DC7C             ; 0207074C 4af5ffeb
	add      sp, sp, #8               ; 02070750 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02070754 f88fbde8
.loc_02070758:
	cmp      sb, #8                   ; 02070758 080059e3
	blt      .loc_02070778            ; 0207075C 050000ba
	; ptr 0x0215176C
	ldr      r1, [pc, #0x148]         ; 02070760 48119fe5
	mov      r0, sl                   ; 02070764 0a00a0e1
	mov      r2, #3                   ; 02070768 0320a0e3
	bl       Strlen_0201C66C          ; 0207076C beaffeeb
	cmp      r0, #0                   ; 02070770 000050e3
	moveq    fp, #1                   ; 02070774 01b0a003
.loc_02070778:
	cmp      fp, #1                   ; 02070778 01005be3
	bne      .loc_02070818            ; 0207077C 2500001a
	add      r1, sp, #4               ; 02070780 04108de2
	add      r0, sl, #4               ; 02070784 04008ae2
	mov      r2, #4                   ; 02070788 0420a0e3
	ldrb     r6, [sl, #3]             ; 0207078C 0360dae5
	bl       MiCpuCopy8               ; 02070790 5a5efeeb
	bl       Sub_02064808             ; 02070794 1bd0ffeb
	cmp      r0, #0                   ; 02070798 000050e3
	bne      .loc_020707BC            ; 0207079C 0600001a
	bl       Sub_02064638             ; 020707A0 a4cfffeb
	ldr      r1, [sp, #4]             ; 020707A4 04109de5
	mov      r7, #1                   ; 020707A8 0170a0e3
	tst      r1, r7, lsl r0           ; 020707AC 170011e1
	bne      .loc_0207080C            ; 020707B0 1500001a
	add      sp, sp, #8               ; 020707B4 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020707B8 f88fbde8
.loc_020707BC:
	mov      r8, #0                   ; 020707BC 0080a0e3
	mov      r4, r8                   ; 020707C0 0840a0e1
	mov      r5, #1                   ; 020707C4 0150a0e3
.loc_020707C8:
	ldr      r0, [sp, #4]             ; 020707C8 04009de5
	tst      r0, r5, lsl r8           ; 020707CC 150810e1
	beq      .loc_020707FC            ; 020707D0 0900000a
	bl       Sub_02064638             ; 020707D4 97cfffeb
	cmp      r8, r0                   ; 020707D8 000058e1
	moveq    r7, r5                   ; 020707DC 0570a001
	beq      .loc_020707FC            ; 020707E0 0500000a
	mov      r0, r6                   ; 020707E4 0600a0e1
	mov      r1, r8                   ; 020707E8 0810a0e1
	mov      r2, sl                   ; 020707EC 0a20a0e1
	mov      r3, sb                   ; 020707F0 0930a0e1
	str      r4, [sp]                 ; 020707F4 00408de5
	bl       Sub_020704E4             ; 020707F8 39ffffeb
.loc_020707FC:
	add      r0, r8, #1               ; 020707FC 010088e2
	and      r8, r0, #0xff            ; 02070800 ff8000e2
	cmp      r8, #0x20                ; 02070804 200058e3
	blo      .loc_020707C8            ; 02070808 eeffff3a
.loc_0207080C:
	cmp      r7, #0                   ; 0207080C 000057e3
	addeq    sp, sp, #8               ; 02070810 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02070814 f88fbd08
.loc_02070818:
	ldr      r1, [pc, #0x94]          ; 02070818 94109fe5
	cmp      fp, #1                   ; 0207081C 01005be3
	ldr      r1, [r1]                 ; 02070820 001091e5
	mov      r0, #0x38                ; 02070824 3800a0e3
	mla      r4, r6, r0, r1           ; 02070828 961024e0
	ldr      r0, [r4, #4]             ; 0207082C 040094e5
	addeq    sl, sl, #8               ; 02070830 08a08a02
	subeq    sb, sb, #8               ; 02070834 08904902
	cmp      r0, #0                   ; 02070838 000050e3
	addeq    sp, sp, #8               ; 0207083C 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02070840 f88fbd08
	ldr      r0, [r4, #8]             ; 02070844 080094e5
	cmp      r0, sb                   ; 02070848 090050e1
	addlt    sp, sp, #8               ; 0207084C 08d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02070850 f88fbdb8
	ldr      r5, [r1, #0x704]         ; 02070854 045791e5
	cmp      r5, #0                   ; 02070858 000055e3
	beq      .loc_02070874            ; 0207085C 0400000a
	ldr      r3, [r1, #0x714]         ; 02070860 143791e5
	mov      r0, r6                   ; 02070864 0600a0e1
	mov      r1, sl                   ; 02070868 0a10a0e1
	mov      r2, sb                   ; 0207086C 0920a0e1
	blx      r5                       ; 02070870 35ff2fe1
.loc_02070874:
	ldr      r0, [pc, #0x38]          ; 02070874 38009fe5
	ldr      r0, [r0]                 ; 02070878 000090e5
	ldr      r0, [r0, #0x708]         ; 0207087C 080790e5
	cmp      r0, #0                   ; 02070880 000050e3
	ldrne    r0, [r4, #0x2c]          ; 02070884 2c009415
	cmpne    r0, #0                   ; 02070888 00005013
	addeq    sp, sp, #8               ; 0207088C 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02070890 f88fbd08
	bl       OsGetTick                ; 02070894 6858feeb
	str      r0, [r4, #0x24]          ; 02070898 240084e5
	str      r1, [r4, #0x28]          ; 0207089C 281084e5
	add      sp, sp, #8               ; 020708A0 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020708A4 f88fbde8
	.word    0xFFFE8298          ; 020708A8
	.word    0x02151770          ; 020708AC
	.word    0x0215176C          ; 020708B0
	.word    0x02169870          ; 020708B4


Sub_020708B8::
; Uses multiply instructions
; arm at 0x020708B8, 0xC8 bytes
; calls: Sub_02070440, Sub_0206FEC4, MiCpuCopy8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020708B8 f8402de9
	sub      sp, sp, #8               ; 020708BC 08d04de2
	ldr      r4, [pc, #0xb4]          ; 020708C0 b4409fe5
	mov      r3, #0x38                ; 020708C4 3830a0e3
	ldr      r4, [r4]                 ; 020708C8 004094e5
	mov      r7, r1                   ; 020708CC 0170a0e1
	mla      r4, r0, r3, r4           ; 020708D0 904324e0
	mov      r6, r2                   ; 020708D4 0260a0e1
	bl       Sub_02070440             ; 020708D8 d8feffeb
	strb     r0, [r4, #0x1e]          ; 020708DC 1e00c4e5
	mov      r0, r7                   ; 020708E0 0700a0e1
	bl       Sub_0206FEC4             ; 020708E4 76fdffeb
	mov      r5, r0                   ; 020708E8 0050a0e1
	cmp      r5, #4                   ; 020708EC 040055e3
	addls    pc, pc, r5, lsl #2       ; 020708F0 05f18f90
	b        .loc_02070970            ; 020708F4 1d0000ea
.loc_020708F8:
	b        .loc_02070970            ; 020708F8 1c0000ea
.loc_020708FC:
	b        .loc_0207090C            ; 020708FC 020000ea
.loc_02070900:
	b        .loc_02070968            ; 02070900 180000ea
.loc_02070904:
	b        .loc_02070968            ; 02070904 170000ea
.loc_02070908:
	b        .loc_02070968            ; 02070908 160000ea
.loc_0207090C:
	cmp      r6, #8                   ; 0207090C 080056e3
	addne    sp, sp, #8               ; 02070910 08d08d12
	popne    {r3, r4, r5, r6, r7, pc} ; 02070914 f880bd18
	add      r1, sp, #0               ; 02070918 00108de2
	mov      r0, r7                   ; 0207091C 0700a0e1
	mov      r2, #8                   ; 02070920 0820a0e3
	bl       MiCpuCopy8               ; 02070924 f55dfeeb
	ldr      r1, [sp]                 ; 02070928 00109de5
	mov      r0, #0                   ; 0207092C 0000a0e3
	str      r1, [sp]                 ; 02070930 00108de5
	str      r1, [r4, #0x18]          ; 02070934 181084e5
	str      r0, [r4, #0x10]          ; 02070938 100084e5
	ldr      r0, [r4, #4]             ; 0207093C 040094e5
	cmp      r0, #0                   ; 02070940 000050e3
	beq      .loc_02070960            ; 02070944 0500000a
	ldr      r1, [r4, #8]             ; 02070948 081094e5
	ldr      r0, [r4, #0x18]          ; 0207094C 180094e5
	cmp      r1, r0                   ; 02070950 000051e1
	movge    r0, #2                   ; 02070954 0200a0a3
	strbge   r0, [r4, #0x1d]          ; 02070958 1d00c4a5
	bge      .loc_02070970            ; 0207095C 030000aa
.loc_02070960:
	mov      r0, #4                   ; 02070960 0400a0e3
	b        .loc_0207096C            ; 02070964 000000ea
.loc_02070968:
	mov      r0, #3                   ; 02070968 0300a0e3
.loc_0207096C:
	strb     r0, [r4, #0x1d]          ; 0207096C 1d00c4e5
.loc_02070970:
	strh     r5, [r4, #0x22]          ; 02070970 b252c4e1
	add      sp, sp, #8               ; 02070974 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02070978 f880bde8
	.word    0x02169870          ; 0207097C


Timer_02070980::
; Uses multiply instructions
; arm at 0x02070980, 0xE8 bytes, class: timer
; calls: Sub_02070440, Sub_020610DC, MiCpuCopy8, OsGetTick
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02070980 f8402de9
	ldr      r3, [pc, #0xd4]          ; 02070984 d4309fe5
	mov      r7, r0                   ; 02070988 0070a0e1
	ldr      r4, [r3]                 ; 0207098C 004093e5
	mov      r3, #0x38                ; 02070990 3830a0e3
	mla      r4, r7, r3, r4           ; 02070994 974324e0
	mov      r6, r1                   ; 02070998 0160a0e1
	mov      r5, r2                   ; 0207099C 0250a0e1
	bl       Sub_02070440             ; 020709A0 a6feffeb
	cmp      r0, #2                   ; 020709A4 020050e3
	bne      .loc_020709E4            ; 020709A8 0d00001a
	ldr      r3, [r4, #0x10]          ; 020709AC 103094e5
	ldr      r0, [r4, #8]             ; 020709B0 080094e5
	add      r1, r3, r5               ; 020709B4 051083e0
	cmp      r1, r0                   ; 020709B8 000051e1
	ble      .loc_020709D0            ; 020709BC 030000da
	ldr      r1, [pc, #0x9c]          ; 020709C0 9c109fe5
	mov      r0, #6                   ; 020709C4 0600a0e3
	bl       Sub_020610DC             ; 020709C8 c3c1ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020709CC f880bde8
.loc_020709D0:
	ldr      r1, [r4, #4]             ; 020709D0 041094e5
	mov      r0, r6                   ; 020709D4 0600a0e1
	mov      r2, r5                   ; 020709D8 0520a0e1
	add      r1, r1, r3               ; 020709DC 031081e0
	bl       MiCpuCopy8               ; 020709E0 c65dfeeb
.loc_020709E4:
	ldr      r0, [r4, #0x10]          ; 020709E4 100094e5
	add      r0, r0, r5               ; 020709E8 050080e0
	str      r0, [r4, #0x10]          ; 020709EC 100084e5
	ldr      r2, [r4, #0x18]          ; 020709F0 182094e5
	cmp      r0, r2                   ; 020709F4 020050e1
	bne      .loc_02070A34            ; 020709F8 0d00001a
	mov      r0, #1                   ; 020709FC 0100a0e3
	strb     r0, [r4, #0x1d]          ; 02070A00 1d00c4e5
	mov      r1, #0                   ; 02070A04 0010a0e3
	str      r1, [r4, #0x10]          ; 02070A08 101084e5
	ldr      r0, [pc, #0x4c]          ; 02070A0C 4c009fe5
	str      r1, [r4, #0x18]          ; 02070A10 181084e5
	ldr      r0, [r0]                 ; 02070A14 000090e5
	ldr      r5, [r0, #0x704]         ; 02070A18 045790e5
	cmp      r5, #0                   ; 02070A1C 000055e3
	beq      .loc_02070A34            ; 02070A20 0300000a
	ldr      r1, [r4, #4]             ; 02070A24 041094e5
	ldr      r3, [r0, #0x714]         ; 02070A28 143790e5
	mov      r0, r7                   ; 02070A2C 0700a0e1
	blx      r5                       ; 02070A30 35ff2fe1
.loc_02070A34:
	ldr      r0, [pc, #0x24]          ; 02070A34 24009fe5
	ldr      r0, [r0]                 ; 02070A38 000090e5
	ldr      r0, [r0, #0x708]         ; 02070A3C 080790e5
	cmp      r0, #0                   ; 02070A40 000050e3
	ldrne    r0, [r4, #0x2c]          ; 02070A44 2c009415
	cmpne    r0, #0                   ; 02070A48 00005013
	popeq    {r3, r4, r5, r6, r7, pc} ; 02070A4C f880bd08
	bl       OsGetTick                ; 02070A50 f957feeb
	str      r0, [r4, #0x24]          ; 02070A54 240084e5
	str      r1, [r4, #0x28]          ; 02070A58 281084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02070A5C f880bde8
	.word    0x02169870          ; 02070A60
	.word    0xFFFE82AC          ; 02070A64


Sub_02070A68::
; General logic (not yet identified)
; arm at 0x02070A68, 0x98 bytes
; calls: Sub_0207040C, Thunk_020612F4, Sub_020610DC, MiCpuCopy8, Sub_02067AE0, Sub_02061338
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02070A68 f8432de9
	mov      r7, r0                   ; 02070A6C 0070a0e1
	mov      r6, r1                   ; 02070A70 0160a0e1
	mov      r5, r2                   ; 02070A74 0250a0e1
	bl       Sub_0207040C             ; 02070A78 63feffeb
	mov      r4, r0                   ; 02070A7C 0040a0e1
	ldrb     r0, [r4, #0x1e]          ; 02070A80 1e00d4e5
	strb     r0, [r4, #0x1d]          ; 02070A84 1d00c4e5
	ldrh     r0, [r4, #0x22]          ; 02070A88 b202d4e1
	cmp      r0, #2                   ; 02070A8C 020050e3
	cmpne    r0, #3                   ; 02070A90 03005013
	beq      .loc_02070AA0            ; 02070A94 0100000a
	cmp      r0, #4                   ; 02070A98 040050e3
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02070A9C f883bd18
.loc_02070AA0:
	mov      sb, #4                   ; 02070AA0 0490a0e3
	mov      r0, sb                   ; 02070AA4 0900a0e1
	mov      r1, r5                   ; 02070AA8 0510a0e1
	bl       Thunk_020612F4           ; 02070AAC 10c2ffeb
	movs     r8, r0                   ; 02070AB0 0080b0e1
	bne      .loc_02070AC8            ; 02070AB4 0300001a
	ldr      r1, [pc, #0x3c]          ; 02070AB8 3c109fe5
	mov      r0, #9                   ; 02070ABC 0900a0e3
	bl       Sub_020610DC             ; 02070AC0 85c1ffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02070AC4 f883bde8
.loc_02070AC8:
	mov      r0, r6                   ; 02070AC8 0600a0e1
	mov      r1, r8                   ; 02070ACC 0810a0e1
	mov      r2, r5                   ; 02070AD0 0520a0e1
	bl       MiCpuCopy8               ; 02070AD4 895dfeeb
	ldrh     r1, [r4, #0x22]          ; 02070AD8 b212d4e1
	mov      r0, r7                   ; 02070ADC 0700a0e1
	mov      r2, r8                   ; 02070AE0 0820a0e1
	bl       Sub_02067AE0             ; 02070AE4 fddbffeb
	mov      r0, sb                   ; 02070AE8 0900a0e1
	mov      r1, r8                   ; 02070AEC 0810a0e1
	mov      r2, #0                   ; 02070AF0 0020a0e3
	bl       Sub_02061338             ; 02070AF4 0fc2ffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02070AF8 f883bde8
	.word    0xFFFE8517          ; 02070AFC


Sub_02070B00::
; General logic (not yet identified)
; arm at 0x02070B00, 0x24 bytes
; calls: Sub_020648F4, Sub_0204722C
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 02070B00 08402de9
	bl       Sub_020648F4             ; 02070B04 7acfffeb
	bl       Sub_0204722C             ; 02070B08 c759ffeb
	ldr      r1, [pc, #0xc]           ; 02070B0C 0c109fe5
	add      r0, r0, r1               ; 02070B10 010080e0
	cmp      r0, #0                   ; 02070B14 000050e3
	movle    r0, #0                   ; 02070B18 0000a0d3
	pop      {r3, pc}                 ; 02070B1C 0880bde8
	.word    0xFFFFFDF9          ; 02070B20


Timer_02070B24::
; General logic (not yet identified)
; arm at 0x02070B24, 0x40 bytes, class: timer
; calls: Sub_02064954, Sub_02064638, OsGetTick, Sub_0207040C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02070B24 38402de9
	bl       Sub_02064954             ; 02070B28 89cfffeb
	mov      r5, r0                   ; 02070B2C 0050a0e1
	cmp      r5, #0x20                ; 02070B30 200055e3
	pophs    {r3, r4, r5, pc}         ; 02070B34 3880bd28
	bl       Sub_02064638             ; 02070B38 beceffeb
	cmp      r5, r0                   ; 02070B3C 000055e1
	popeq    {r3, r4, r5, pc}         ; 02070B40 3880bd08
	bl       OsGetTick                ; 02070B44 bc57feeb
	mov      r4, r0                   ; 02070B48 0040a0e1
	mov      r0, r5                   ; 02070B4C 0500a0e1
	mov      r5, r1                   ; 02070B50 0150a0e1
	bl       Sub_0207040C             ; 02070B54 2cfeffeb
	str      r4, [r0, #0x30]          ; 02070B58 304080e5
	str      r5, [r0, #0x34]          ; 02070B5C 345080e5
	pop      {r3, r4, r5, pc}         ; 02070B60 3880bde8

