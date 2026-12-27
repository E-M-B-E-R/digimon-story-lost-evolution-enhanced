; wifi_hw/wifi_hw_023A3E74.s  0x023A3E74-0x023A5C54  (wifi_hw)
; WiFi hardware access. Categories are heuristic.

	.text


WifiHw_023A3E74::
; General logic (not yet identified)
; arm at 0x023A3E74, 0xB4 bytes, class: wifi_hw
; calls: Sub_023A2CE8, Sub_023A4968, Sub_023A28E8, WifiHw_023A1DA0
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 023A3E74 18402de9
	sub      sp, sp, #0x2c            ; 023A3E78 2cd04de2
	mov      r4, r0                   ; 023A3E7C 0040a0e1
	add      r0, r4, #0x1e            ; 023A3E80 1e0084e2
	mov      r1, #0x50                ; 023A3E84 5010a0e3
	bl       Sub_023A2CE8             ; 023A3E88 96fbffeb
	cmp      r0, #0                   ; 023A3E8C 000050e3
	bne      .loc_023A3F18            ; 023A3E90 2000001a
	ldrh     r0, [r4, #0x24]          ; 023A3E94 b402d4e1
	tst      r0, #1                   ; 023A3E98 010010e3
	bne      .loc_023A3EAC            ; 023A3E9C 0200001a
	ldrh     r0, [r4, #8]             ; 023A3EA0 b800d4e1
	tst      r0, #0x8000              ; 023A3EA4 020910e3
	beq      .loc_023A3F18            ; 023A3EA8 1a00000a
.loc_023A3EAC:
	add      r1, sp, #0               ; 023A3EAC 00108de2
	mov      r0, #0                   ; 023A3EB0 0000a0e3
	mov      r2, #0x2c                ; 023A3EB4 2c20a0e3
	bl       #0x33ae63c               ; 023A3EB8 df2940eb
	add      r0, r4, #0x2c            ; 023A3EBC 2c0084e2
	str      r0, [sp]                 ; 023A3EC0 00008de5
	ldrh     r1, [r4, #6]             ; 023A3EC4 b610d4e1
	ldr      r0, [pc, #0x54]          ; 023A3EC8 54009fe5
	strh     r1, [sp, #8]             ; 023A3ECC b810cde1
	ldr      r0, [r0]                 ; 023A3ED0 000090e5
	add      r0, r0, #0x300           ; 023A3ED4 030c80e2
	ldrh     r0, [r0, #0x3a]          ; 023A3ED8 ba03d0e1
	lsl      r0, r0, #0x1e            ; 023A3EDC 000fa0e1
	lsrs     r0, r0, #0x1f            ; 023A3EE0 a00fb0e1
	moveq    r0, #0x800               ; 023A3EE4 020ba003
	strheq   r0, [sp, #0xc]           ; 023A3EE8 bc00cd01
	add      r0, sp, #0               ; 023A3EEC 00008de2
	bl       Sub_023A4968             ; 023A3EF0 9c0200eb
	ldrh     r0, [sp, #0xa]           ; 023A3EF4 ba00dde1
	and      r0, r0, #1               ; 023A3EF8 010000e2
	cmp      r0, #1                   ; 023A3EFC 010050e3
	bne      .loc_023A3F18            ; 023A3F00 0400001a
	add      r0, r4, #0x1e            ; 023A3F04 1e0084e2
	bl       Sub_023A28E8             ; 023A3F08 76faffeb
	cmp      r0, #0                   ; 023A3F0C 000050e3
	beq      .loc_023A3F18            ; 023A3F10 0000000a
	bl       WifiHw_023A1DA0          ; 023A3F14 a1f7ffeb
.loc_023A3F18:
	add      sp, sp, #0x2c            ; 023A3F18 2cd08de2
	pop      {r3, r4, lr}             ; 023A3F1C 1840bde8
	bx       lr                       ; 023A3F20 1eff2fe1
	.word    0x0380FFF4          ; 023A3F24


WifiHw_023A3F28::
; Contains a loop
; arm at 0x023A3F28, 0x3D4 bytes, class: wifi_hw
; calls: Sub_0239B2AC, Sub_023A4968, WifiRamRead8, Sub_0239AF1C, WifiRamWrite8, Sub_0239B9DC
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A3F28 f84f2de9
	sub      sp, sp, #0x30            ; 023A3F2C 30d04de2
	ldr      r2, [pc, #0x3bc]         ; 023A3F30 bc239fe5
	mov      r5, r0                   ; 023A3F34 0050a0e1
	ldr      r2, [r2]                 ; 023A3F38 002092e5
	mov      r4, r1                   ; 023A3F3C 0140a0e1
	add      r0, r2, #0x400           ; 023A3F40 010b82e2
	ldrh     r1, [r0, #4]             ; 023A3F44 b410d0e1
	add      r0, r2, #4               ; 023A3F48 040082e2
	cmp      r1, #0x13                ; 023A3F4C 130051e3
	add      r6, r0, #0x400           ; 023A3F50 016b80e2
	bne      .loc_023A42E8            ; 023A3F54 e300001a
	ldr      r0, [r6, #0x18]          ; 023A3F58 180096e5
	ldr      r7, [r6, #0x1c]          ; 023A3F5C 1c7096e5
	add      sb, r0, #0x4e            ; 023A3F60 4e9080e2
	mov      r8, #0                   ; 023A3F64 0080a0e3
	b        .loc_023A3FA0            ; 023A3F68 0c0000ea
.loc_023A3F6C:
	mov      r0, sb                   ; 023A3F6C 0900a0e1
	add      r1, r5, #0x24            ; 023A3F70 241085e2
	bl       Sub_0239B2AC             ; 023A3F74 ccdcffeb
	cmp      r0, #0                   ; 023A3F78 000050e3
	movne    r0, #1                   ; 023A3F7C 0100a013
	lslne    r0, r0, r8               ; 023A3F80 1008a011
	ldrhne   r1, [r7, #6]             ; 023A3F84 b610d711
	lslne    r0, r0, #0x10            ; 023A3F88 0008a011
	orrne    r0, r1, r0, lsr #16      ; 023A3F8C 20088111
	strhne   r0, [r7, #6]             ; 023A3F90 b600c711
	bne      .loc_023A42E8            ; 023A3F94 d300001a
	add      sb, sb, #6               ; 023A3F98 069089e2
	add      r8, r8, #1               ; 023A3F9C 018088e2
.loc_023A3FA0:
	ldr      r0, [r6, #0x18]          ; 023A3FA0 180096e5
	ldrh     r0, [r0, #0x4c]          ; 023A3FA4 bc04d0e1
	cmp      r8, r0                   ; 023A3FA8 000058e1
	blo      .loc_023A3F6C            ; 023A3FAC eeffff3a
	add      r8, r7, #0xa             ; 023A3FB0 0a8087e2
	mov      sb, #0                   ; 023A3FB4 0090a0e3
	b        .loc_023A3FDC            ; 023A3FB8 070000ea
.loc_023A3FBC:
	add      r0, r5, #0x24            ; 023A3FBC 240085e2
	add      r1, r8, #4               ; 023A3FC0 041088e2
	bl       Sub_0239B2AC             ; 023A3FC4 b8dcffeb
	cmp      r0, #0                   ; 023A3FC8 000050e3
	bne      .loc_023A42E8            ; 023A3FCC c500001a
	ldrh     r0, [r8]                 ; 023A3FD0 b000d8e1
	add      sb, sb, #1               ; 023A3FD4 019089e2
	add      r8, r8, r0, lsl #1       ; 023A3FD8 808088e0
.loc_023A3FDC:
	ldrh     r0, [r7, #8]             ; 023A3FDC b800d7e1
	cmp      sb, r0                   ; 023A3FE0 000059e1
	blo      .loc_023A3FBC            ; 023A3FE4 f4ffff3a
	mov      r0, #0                   ; 023A3FE8 0000a0e3
	mov      r1, r8                   ; 023A3FEC 0810a0e1
	mov      r2, #0x40                ; 023A3FF0 4020a0e3
	bl       #0x33ae608               ; 023A3FF4 832940eb
	ldrh     sb, [r5, #6]             ; 023A3FF8 b690d5e1
	cmp      sb, #0xc                 ; 023A3FFC 0c0059e3
	bls      .loc_023A42E8            ; 023A4000 b800009a
	cmp      r4, #0                   ; 023A4004 000054e3
	bne      .loc_023A4058            ; 023A4008 1200001a
	add      r4, sp, #4               ; 023A400C 04408de2
	mov      r0, #0                   ; 023A4010 0000a0e3
	mov      r1, r4                   ; 023A4014 0410a0e1
	mov      r2, #0x2c                ; 023A4018 2c20a0e3
	bl       #0x33ae63c               ; 023A401C 862940eb
	add      r3, r5, #0x38            ; 023A4020 383085e2
	sub      r2, sb, #0xc             ; 023A4024 0c2049e2
	mov      r0, #0x38                ; 023A4028 3800a0e3
	strh     r0, [sp, #0x10]          ; 023A402C b001cde1
	mov      r1, #3                   ; 023A4030 0310a0e3
	str      r3, [sp, #4]             ; 023A4034 04308de5
	strh     r2, [sp, #0xc]           ; 023A4038 bc20cde1
	strh     r1, [sp, #0xe]           ; 023A403C be10cde1
	ldrh     r1, [r5, #8]             ; 023A4040 b810d5e1
	mov      r0, r4                   ; 023A4044 0400a0e1
	strh     r1, [sp, #8]             ; 023A4048 b810cde1
	ldrh     r1, [r5, #0x36]          ; 023A404C b613d5e1
	strh     r1, [sp, #0xa]           ; 023A4050 ba10cde1
	bl       Sub_023A4968             ; 023A4054 430200eb
.loc_023A4058:
	ldr      r0, [r4, #0x28]          ; 023A4058 280094e5
	cmp      r0, #0                   ; 023A405C 000050e3
	ldrheq   r0, [r4, #0x1a]          ; 023A4060 ba01d401
	beq      .loc_023A407C            ; 023A4064 0400000a
	add      r0, r0, #1               ; 023A4068 010080e2
	bl       WifiRamRead8             ; 023A406C b6deffeb
	sub      r0, r0, #8               ; 023A4070 080040e2
	strh     r0, [r8, #0x3c]          ; 023A4074 bc03c8e1
	ldrh     r0, [r8, #0x3c]          ; 023A4078 bc03d8e1
.loc_023A407C:
	add      r0, r0, #0x41            ; 023A407C 410080e2
	lsr      r0, r0, #1               ; 023A4080 a000a0e1
	strh     r0, [r8]                 ; 023A4084 b000c8e1
	ldrh     r0, [r4, #0xa]           ; 023A4088 ba00d4e1
	and      r0, r0, #1               ; 023A408C 010000e2
	cmp      r0, #1                   ; 023A4090 010050e3
	bne      .loc_023A42DC            ; 023A4094 9000001a
	ldr      r0, [pc, #0x254]         ; 023A4098 54029fe5
	ldrh     r1, [r8]                 ; 023A409C b010d8e1
	ldr      r0, [r0]                 ; 023A40A0 000090e5
	add      r0, r0, #0x400           ; 023A40A4 010b80e2
	ldrh     r0, [r0, #8]             ; 023A40A8 b800d0e1
	cmp      r0, r1                   ; 023A40AC 010050e1
	blo      .loc_023A42DC            ; 023A40B0 8900003a
	ldrh     r1, [r5, #0x36]          ; 023A40B4 b613d5e1
	add      r0, r8, #4               ; 023A40B8 040088e2
	strh     r1, [r8, #0x2c]          ; 023A40BC bc12c8e1
	add      r1, r5, #0x24            ; 023A40C0 241085e2
	bl       Sub_0239AF1C             ; 023A40C4 94dbffeb
	ldrh     r0, [r5, #0x34]          ; 023A40C8 b403d5e1
	strh     r0, [r8, #0x32]          ; 023A40CC b203c8e1
	ldrh     r0, [r5, #0x12]          ; 023A40D0 b201d5e1
	and      r0, r0, #0xff            ; 023A40D4 ff0000e2
	strh     r0, [r8, #2]             ; 023A40D8 b200c8e1
	ldr      r0, [r4, #0x28]          ; 023A40DC 280094e5
	cmp      r0, #0                   ; 023A40E0 000050e3
	beq      .loc_023A4124            ; 023A40E4 0e00000a
	mov      r5, #0                   ; 023A40E8 0050a0e3
	add      sb, r8, #0x40            ; 023A40EC 409088e2
	b        .loc_023A4114            ; 023A40F0 070000ea
.loc_023A40F4:
	ldr      r0, [r4, #0x28]          ; 023A40F4 280094e5
	add      r0, r0, #0xa             ; 023A40F8 0a0080e2
	add      r0, r0, r5               ; 023A40FC 050080e0
	bl       WifiRamRead8             ; 023A4100 91deffeb
	mov      r1, r0                   ; 023A4104 0010a0e1
	add      r0, sb, r5               ; 023A4108 050089e0
	bl       WifiRamWrite8            ; 023A410C 83deffeb
	add      r5, r5, #1               ; 023A4110 015085e2
.loc_023A4114:
	ldrh     r0, [r8, #0x3c]          ; 023A4114 bc03d8e1
	cmp      r5, r0                   ; 023A4118 000055e1
	blo      .loc_023A40F4            ; 023A411C f4ffff3a
	b        .loc_023A41C8            ; 023A4120 280000ea
.loc_023A4124:
	ldrh     r0, [r4, #0x18]          ; 023A4124 b801d4e1
	strh     r0, [r8, #0x3e]          ; 023A4128 be03c8e1
	ldrh     r0, [r4, #0x18]          ; 023A412C b801d4e1
	cmp      r0, #0                   ; 023A4130 000050e3
	beq      .loc_023A41C8            ; 023A4134 2300000a
	add      sb, r5, #0x38            ; 023A4138 389085e2
	add      fp, r8, #0x40            ; 023A413C 40b088e2
	mov      sl, #0                   ; 023A4140 00a0a0e3
	b        .loc_023A41BC            ; 023A4144 1c0000ea
.loc_023A4148:
	mov      r0, sb                   ; 023A4148 0900a0e1
	bl       WifiRamRead8             ; 023A414C 7edeffeb
	mov      r5, r0                   ; 023A4150 0050a0e1
	add      r0, sb, #1               ; 023A4154 010089e2
	bl       WifiRamRead8             ; 023A4158 7bdeffeb
	cmp      r5, #6                   ; 023A415C 060055e3
	bls      .loc_023A41B4            ; 023A4160 1300009a
	ldr      r1, [r4, #0x28]          ; 023A4164 281094e5
	cmp      sb, r1                   ; 023A4168 010059e1
	beq      .loc_023A41B4            ; 023A416C 1000000a
	add      r0, r0, #2               ; 023A4170 020080e2
	mov      r5, #0                   ; 023A4174 0050a0e3
	str      r0, [sp]                 ; 023A4178 00008de5
	b        .loc_023A41A0            ; 023A417C 070000ea
.loc_023A4180:
	mov      r0, sb                   ; 023A4180 0900a0e1
	bl       WifiRamRead8             ; 023A4184 70deffeb
	mov      r1, r0                   ; 023A4188 0010a0e1
	mov      r0, fp                   ; 023A418C 0b00a0e1
	bl       WifiRamWrite8            ; 023A4190 62deffeb
	add      fp, fp, #1               ; 023A4194 01b08be2
	add      sb, sb, #1               ; 023A4198 019089e2
	add      r5, r5, #1               ; 023A419C 015085e2
.loc_023A41A0:
	ldr      r0, [sp]                 ; 023A41A0 00009de5
	cmp      r5, r0                   ; 023A41A4 000055e1
	blo      .loc_023A4180            ; 023A41A8 f4ffff3a
	add      sl, sl, #1               ; 023A41AC 01a08ae2
	b        .loc_023A41BC            ; 023A41B0 010000ea
.loc_023A41B4:
	add      r0, r0, #2               ; 023A41B4 020080e2
	add      sb, sb, r0               ; 023A41B8 009089e0
.loc_023A41BC:
	ldrh     r0, [r4, #0x18]          ; 023A41BC b801d4e1
	cmp      sl, r0                   ; 023A41C0 00005ae1
	blo      .loc_023A4148            ; 023A41C4 dfffff3a
.loc_023A41C8:
	ldr      r0, [r4, #0x1c]          ; 023A41C8 1c0094e5
	cmp      r0, #0                   ; 023A41CC 000050e3
	beq      .loc_023A421C            ; 023A41D0 1100000a
	add      r0, r0, #1               ; 023A41D4 010080e2
	bl       WifiRamRead8             ; 023A41D8 5bdeffeb
	strh     r0, [r8, #0xa]           ; 023A41DC ba00c8e1
	mov      r5, #0                   ; 023A41E0 0050a0e3
	add      sb, r8, #0xc             ; 023A41E4 0c9088e2
	b        .loc_023A420C            ; 023A41E8 070000ea
.loc_023A41EC:
	ldr      r0, [r4, #0x1c]          ; 023A41EC 1c0094e5
	add      r0, r0, #2               ; 023A41F0 020080e2
	add      r0, r0, r5               ; 023A41F4 050080e0
	bl       WifiRamRead8             ; 023A41F8 53deffeb
	mov      r1, r0                   ; 023A41FC 0010a0e1
	add      r0, sb, r5               ; 023A4200 050089e0
	bl       WifiRamWrite8            ; 023A4204 45deffeb
	add      r5, r5, #1               ; 023A4208 015085e2
.loc_023A420C:
	ldrh     r0, [r8, #0xa]           ; 023A420C ba00d8e1
	cmp      r5, r0                   ; 023A4210 000055e1
	blo      .loc_023A41EC            ; 023A4214 f4ffff3a
	b        .loc_023A4240            ; 023A4218 080000ea
.loc_023A421C:
	mov      sb, #0                   ; 023A421C 0090a0e3
	strh     sb, [r8, #0xa]           ; 023A4220 ba90c8e1
	add      r5, r8, #0xc             ; 023A4224 0c5088e2
.loc_023A4228:
	mov      r1, #0                   ; 023A4228 0010a0e3
	add      r0, r5, sb               ; 023A422C 090085e0
	bl       WifiRamWrite8            ; 023A4230 3adeffeb
	add      sb, sb, #1               ; 023A4234 019089e2
	cmp      sb, #0x20                ; 023A4238 200059e3
	blo      .loc_023A4228            ; 023A423C f9ffff3a
.loc_023A4240:
	ldrh     r0, [r4, #0x14]          ; 023A4240 b401d4e1
	strh     r0, [r8, #0x2e]          ; 023A4244 be02c8e1
	ldrh     r0, [r4, #0x16]          ; 023A4248 b601d4e1
	strh     r0, [r8, #0x30]          ; 023A424C b003c8e1
	ldrh     r0, [r4, #0x12]          ; 023A4250 b201d4e1
	strh     r0, [r8, #0x36]          ; 023A4254 b603c8e1
	ldr      r0, [r4, #0x20]          ; 023A4258 200094e5
	cmp      r0, #0                   ; 023A425C 000050e3
	beq      .loc_023A4270            ; 023A4260 0200000a
	add      r0, r0, #3               ; 023A4264 030080e2
	bl       WifiRamRead8             ; 023A4268 37deffeb
	strh     r0, [r8, #0x38]          ; 023A426C b803c8e1
.loc_023A4270:
	ldr      r0, [r4, #0x24]          ; 023A4270 240094e5
	cmp      r0, #0                   ; 023A4274 000050e3
	beq      .loc_023A4288            ; 023A4278 0200000a
	add      r0, r0, #3               ; 023A427C 030080e2
	bl       WifiRamRead8             ; 023A4280 31deffeb
	strh     r0, [r8, #0x34]          ; 023A4284 b403c8e1
.loc_023A4288:
	ldrh     r1, [r7, #2]             ; 023A4288 b210d7e1
	ldrh     r0, [r8]                 ; 023A428C b000d8e1
	add      r0, r1, r0               ; 023A4290 000081e0
	strh     r0, [r7, #2]             ; 023A4294 b200c7e1
	ldrh     r0, [r7, #8]             ; 023A4298 b800d7e1
	add      r0, r0, #1               ; 023A429C 010080e2
	strh     r0, [r7, #8]             ; 023A42A0 b800c7e1
	ldrh     r1, [r6, #4]             ; 023A42A4 b410d6e1
	ldrh     r0, [r8]                 ; 023A42A8 b000d8e1
	sub      r0, r1, r0               ; 023A42AC 000041e0
	strh     r0, [r6, #4]             ; 023A42B0 b400c6e1
	ldrh     r0, [r6, #4]             ; 023A42B4 b400d6e1
	cmp      r0, #0x20                ; 023A42B8 200050e3
	bhs      .loc_023A42E8            ; 023A42BC 0900002a
	bl       Sub_0239B9DC             ; 023A42C0 c5ddffeb
	mov      r2, #0x15                ; 023A42C4 1520a0e3
	mov      r0, #2                   ; 023A42C8 0200a0e3
	mov      r1, #0                   ; 023A42CC 0010a0e3
	strh     r2, [r6]                 ; 023A42D0 b020c6e1
	bl       #0x33a83f4               ; 023A42D4 461040eb
	b        .loc_023A42E8            ; 023A42D8 020000ea
.loc_023A42DC:
	ldr      r1, [pc, #0x14]          ; 023A42DC 14109fe5
	add      r0, r8, #4               ; 023A42E0 040088e2
	bl       Sub_0239AF1C             ; 023A42E4 0cdbffeb
.loc_023A42E8:
	add      sp, sp, #0x30            ; 023A42E8 30d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A42EC f84fbde8
	bx       lr                       ; 023A42F0 1eff2fe1
	.word    0x0380FFF4          ; 023A42F4
	.word    0x027F5F10          ; 023A42F8


WifiHw_023A42FC::
; Accesses hardware: WiFi hardware
; Contains a loop
; arm at 0x023A42FC, 0x5BC bytes, class: wifi_hw
; calls: Sub_023A2CE8, Sub_0239CDB8, WifiHw_0239CA18, Sub_0239E964, Sub_0239CE38, Sub_0239CC44, Sub_0239B2AC, Sub_0239B9DC ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A42FC f84f2de9
	mov      sl, r0                   ; 023A4300 00a0a0e1
	ldr      r0, [pc, #0x598]         ; 023A4304 98059fe5
	mov      fp, #0                   ; 023A4308 00b0a0e3
	ldr      r2, [r0]                 ; 023A430C 002090e5
	add      r0, r2, #0x600           ; 023A4310 060c82e2
	ldrh     r1, [r0, #0x94]          ; 023A4314 b419d0e1
	add      r0, r2, #4               ; 023A4318 040082e2
	tst      r1, #8                   ; 023A431C 080011e3
	add      r4, r2, #0x344           ; 023A4320 d14f82e2
	add      r5, r0, #0x400           ; 023A4324 015b80e2
	beq      .loc_023A43A4            ; 023A4328 1d00000a
	; HW: WiFi hardware
	ldr      r1, [pc, #0x574]         ; 023A432C 74159fe5
	add      r0, r2, #0x2c            ; 023A4330 2c0082e2
	; HW: WiFi hardware
	ldrh     r2, [r1]                 ; 023A4334 b020d1e1
	add      r1, r0, #0x400           ; 023A4338 011b80e2
	tst      r2, #1                   ; 023A433C 010012e3
	beq      .loc_023A4350            ; 023A4340 0200000a
	ldrh     r0, [r1]                 ; 023A4344 b000d1e1
	cmp      r0, #0                   ; 023A4348 000050e3
	bne      .loc_023A43A4            ; 023A434C 1400001a
.loc_023A4350:
	tst      r2, #4                   ; 023A4350 040012e3
	beq      .loc_023A4364            ; 023A4354 0200000a
	ldrh     r0, [r1, #0x14]          ; 023A4358 b401d1e1
	cmp      r0, #0                   ; 023A435C 000050e3
	bne      .loc_023A43A4            ; 023A4360 0f00001a
.loc_023A4364:
	tst      r2, #8                   ; 023A4364 080012e3
	beq      .loc_023A4378            ; 023A4368 0200000a
	ldrh     r0, [r1, #0x28]          ; 023A436C b802d1e1
	cmp      r0, #0                   ; 023A4370 000050e3
	bne      .loc_023A43A4            ; 023A4374 0a00001a
.loc_023A4378:
	; HW: WiFi hardware
	ldr      r0, [pc, #0x52c]         ; 023A4378 2c059fe5
	ldrh     r0, [r0]                 ; 023A437C b000d0e1
	tst      r0, #1                   ; 023A4380 010010e3
	; HW: WiFi hardware
	ldreq    r1, [pc, #0x524]         ; 023A4384 24159f05
	moveq    r0, #0x8000              ; 023A4388 0209a003
	; HW: WiFi hardware
	strheq   fp, [r1]                 ; 023A438C b0b0c101
	; HW: WiFi hardware
	strheq   r0, [r1]                 ; 023A4390 b000c101
	ldreq    r0, [pc, #0x508]         ; 023A4394 08059f05
	ldreq    r0, [r0]                 ; 023A4398 00009005
	addeq    r0, r0, #0x400           ; 023A439C 010b8002
	strheq   fp, [r0, #0xde]          ; 023A43A0 bebdc001
.loc_023A43A4:
	add      r0, sl, #0x1e            ; 023A43A4 1e008ae2
	mov      r1, #0xb0                ; 023A43A8 b010a0e3
	bl       Sub_023A2CE8             ; 023A43AC 4dfaffeb
	cmp      r0, #0                   ; 023A43B0 000050e3
	bne      .loc_023A489C            ; 023A43B4 3801001a
	ldrh     r0, [sl, #0x2e]          ; 023A43B8 be02dae1
	ldrh     r6, [sl, #2]             ; 023A43BC b260dae1
	add      r0, r0, #1               ; 023A43C0 010080e2
	lsl      r0, r0, #0x10            ; 023A43C4 0008a0e1
	cmp      r6, #0                   ; 023A43C8 000056e3
	mov      r7, #0                   ; 023A43CC 0070a0e3
	lsr      r8, r0, #0x10            ; 023A43D0 2088a0e1
	moveq    sb, #0x13                ; 023A43D4 1390a003
	moveq    r7, #1                   ; 023A43D8 0170a003
	beq      .loc_023A4860            ; 023A43DC 1f01000a
	ldrh     r0, [r4, #0xc]           ; 023A43E0 bc00d4e1
	cmp      r0, #1                   ; 023A43E4 010050e3
	bne      .loc_023A4454            ; 023A43E8 1900001a
	mov      r0, r6                   ; 023A43EC 0600a0e1
	bl       Sub_0239CDB8             ; 023A43F0 70e2ffeb
	cmp      r0, #0x20                ; 023A43F4 200050e3
	bls      .loc_023A4418            ; 023A43F8 0600009a
	lsl      r0, r6, #0x10            ; 023A43FC 0608a0e1
	lsr      r0, r0, #0x10            ; 023A4400 2008a0e1
	mov      r1, #0x20                ; 023A4404 2010a0e3
	bl       WifiHw_0239CA18          ; 023A4408 82e1ffeb
	add      r0, sl, #0x1e            ; 023A440C 1e008ae2
	mov      r1, #1                   ; 023A4410 0110a0e3
	bl       Sub_0239E964             ; 023A4414 52e9ffeb
.loc_023A4418:
	ldrh     r0, [sl, #8]             ; 023A4418 b800dae1
	tst      r0, #0x400               ; 023A441C 010b10e3
	beq      .loc_023A4454            ; 023A4420 0b00000a
	mov      r0, r6                   ; 023A4424 0600a0e1
	bl       Sub_0239CE38             ; 023A4428 82e2ffeb
	cmp      r0, #0                   ; 023A442C 000050e3
	beq      .loc_023A4454            ; 023A4430 0700000a
	mov      r7, #1                   ; 023A4434 0170a0e3
	mov      r0, r6                   ; 023A4438 0600a0e1
	mov      r1, #0                   ; 023A443C 0010a0e3
	strh     r7, [sl, #0x2c]          ; 023A4440 bc72cae1
	mov      sb, #0xf                 ; 023A4444 0f90a0e3
	mov      r8, #4                   ; 023A4448 0480a0e3
.loc_023A444C:
	bl       Sub_0239CC44             ; 023A444C fce1ffeb
	b        .loc_023A4860            ; 023A4450 020100ea
.loc_023A4454:
	ldrh     r0, [sl, #0x2c]          ; 023A4454 bc02dae1
	cmp      r0, #0                   ; 023A4458 000050e3
	beq      .loc_023A446C            ; 023A445C 0200000a
	cmp      r0, #1                   ; 023A4460 010050e3
	beq      .loc_023A454C            ; 023A4464 3800000a
	b        .loc_023A4850            ; 023A4468 f80000ea
.loc_023A446C:
	ldrh     r1, [r4, #0xc]           ; 023A446C bc10d4e1
	cmp      r1, #1                   ; 023A4470 010051e3
	ldreq    r0, [pc, #0x428]         ; 023A4474 28049f05
	ldreq    r0, [r0]                 ; 023A4478 00009005
	addeq    r0, r0, #0x300           ; 023A447C 030c8002
	ldrheq   r0, [r0, #0x32]          ; 023A4480 b203d001
	cmpeq    r0, #1                   ; 023A4484 01005003
	moveq    sb, #0xd                 ; 023A4488 0d90a003
	moveq    r7, #1                   ; 023A448C 0170a003
	beq      .loc_023A4860            ; 023A4490 f200000a
	cmp      r1, #1                   ; 023A4494 010051e3
	bne      .loc_023A44B8            ; 023A4498 0600001a
	ldrh     r0, [sl, #0x2e]          ; 023A449C be02dae1
	mov      r7, #1                   ; 023A44A0 0170a0e3
	cmp      r0, #1                   ; 023A44A4 010050e3
	moveq    sb, #0                   ; 023A44A8 0090a003
	movne    sb, #0xe                 ; 023A44AC 0e90a013
	movne    r8, #2                   ; 023A44B0 0280a013
	b        .loc_023A4860            ; 023A44B4 e90000ea
.loc_023A44B8:
	beq      .loc_023A4860            ; 023A44B8 e800000a
	ldrh     r0, [sl, #0x2e]          ; 023A44BC be02dae1
	cmp      r0, #2                   ; 023A44C0 020050e3
	ldreq    r1, [r5, #0x18]          ; 023A44C4 18109505
	ldrheq   r0, [r1, #0x16]          ; 023A44C8 b601d101
	cmpeq    r0, #0                   ; 023A44CC 00005003
	bne      .loc_023A4860            ; 023A44D0 e200001a
	add      r0, r1, #0x10            ; 023A44D4 100081e2
	add      r1, sl, #0x1e            ; 023A44D8 1e108ae2
	bl       Sub_0239B2AC             ; 023A44DC 72dbffeb
	cmp      r0, #0                   ; 023A44E0 000050e3
	beq      .loc_023A4860            ; 023A44E4 dd00000a
	ldrh     r0, [r5]                 ; 023A44E8 b000d5e1
	cmp      r0, #0x31                ; 023A44EC 310050e3
	bne      .loc_023A4860            ; 023A44F0 da00001a
	bl       Sub_0239B9DC             ; 023A44F4 38ddffeb
	ldrh     r0, [sl, #0x30]          ; 023A44F8 b003dae1
	cmp      r0, #0                   ; 023A44FC 000050e3
	ldrne    r1, [r5, #0x1c]          ; 023A4500 1c109515
	movne    r0, #0xc                 ; 023A4504 0c00a013
	strhne   r0, [r1, #4]             ; 023A4508 b400c111
	ldrhne   r1, [sl, #0x30]          ; 023A450C b013da11
	ldrne    r0, [r5, #0x1c]          ; 023A4510 1c009515
	strhne   r1, [r0, #6]             ; 023A4514 b610c011
	bne      .loc_023A4534            ; 023A4518 0500001a
	mov      r0, #0x30                ; 023A451C 3000a0e3
	bl       #0x33a9004               ; 023A4520 b71240eb
	ldr      r0, [r5, #0x1c]          ; 023A4524 1c0095e5
	strh     fp, [r0, #4]             ; 023A4528 b4b0c0e1
	ldr      r0, [r5, #0x1c]          ; 023A452C 1c0095e5
	strh     fp, [r0, #6]             ; 023A4530 b6b0c0e1
.loc_023A4534:
	mov      r0, #2                   ; 023A4534 0200a0e3
	mov      r2, #0x35                ; 023A4538 3520a0e3
	mov      r1, r0                   ; 023A453C 0010a0e1
	strh     r2, [r5]                 ; 023A4540 b020c5e1
	bl       #0x33a83f4               ; 023A4544 aa0f40eb
	b        .loc_023A4860            ; 023A4548 c40000ea
.loc_023A454C:
	ldrh     r0, [r4, #0xc]           ; 023A454C bc00d4e1
	cmp      r0, #1                   ; 023A4550 010050e3
	bne      .loc_023A46FC            ; 023A4554 6800001a
	lsl      r0, r6, #0x10            ; 023A4558 0608a0e1
	lsr      r0, r0, #0x10            ; 023A455C 2008a0e1
	mov      r1, #0x20                ; 023A4560 2010a0e3
	bl       WifiHw_0239CA18          ; 023A4564 2be1ffeb
	ldrh     r0, [sl, #0x2e]          ; 023A4568 be02dae1
	cmp      r0, #1                   ; 023A456C 010050e3
	bne      .loc_023A4604            ; 023A4570 2300001a
	mov      r2, #1                   ; 023A4574 0120a0e3
	add      r0, sl, #0x1e            ; 023A4578 1e008ae2
	mov      r1, #0x80                ; 023A457C 8010a0e3
	bl       Sub_023A2AF0             ; 023A4580 5af9ffeb
	movs     r4, r0                   ; 023A4584 0040b0e1
	beq      .loc_023A4860            ; 023A4588 b400000a
	ldrh     r1, [sl, #0x2c]          ; 023A458C bc12dae1
	; HW: WiFi hardware
	ldr      r0, [pc, #0x31c]         ; 023A4590 1c039fe5
	strh     r1, [r4, #0x2c]          ; 023A4594 bc12c4e1
	strh     r8, [r4, #0x2e]          ; 023A4598 be82c4e1
	strh     fp, [r4, #0x30]          ; 023A459C b0b3c4e1
	; HW: WiFi hardware
	ldrh     r1, [r0]                 ; 023A45A0 b010d0e1
	ldrh     r0, [r0]                 ; 023A45A4 b000d0e1
	add      r0, r1, r0, lsl #8       ; 023A45A8 000481e0
	lsl      r0, r0, #0x10            ; 023A45AC 0008a0e1
	lsrs     r5, r0, #0x10            ; 023A45B0 2058b0e1
	moveq    r5, #1                   ; 023A45B4 0150a003
	mov      r0, r5                   ; 023A45B8 0500a0e1
	bl       Sub_0239BBA0             ; 023A45BC 77ddffeb
	mov      r0, r6                   ; 023A45C0 0600a0e1
	mov      r1, r5                   ; 023A45C4 0510a0e1
	bl       Sub_0239CC44             ; 023A45C8 9de1ffeb
	add      r0, r4, #0x33            ; 023A45CC 330084e2
	add      r6, r4, #0x34            ; 023A45D0 346084e2
	bl       WifiRamRead8             ; 023A45D4 5cddffeb
	mov      fp, r0                   ; 023A45D8 00b0a0e1
	mov      r5, #0                   ; 023A45DC 0050a0e3
	b        .loc_023A45F0            ; 023A45E0 020000ea
.loc_023A45E4:
	bl       Sub_0239BBB8             ; 023A45E4 73ddffeb
	strh     r0, [r6], #2             ; 023A45E8 b200c6e0
	add      r5, r5, #2               ; 023A45EC 025085e2
.loc_023A45F0:
	cmp      r5, fp                   ; 023A45F0 0b0055e1
	blo      .loc_023A45E4            ; 023A45F4 faffff3a
	mov      r0, r4                   ; 023A45F8 0400a0e1
.loc_023A45FC:
	bl       WifiHw_023A1DA0          ; 023A45FC e7f5ffeb
	b        .loc_023A4860            ; 023A4600 960000ea
.loc_023A4604:
	cmp      r0, #3                   ; 023A4604 030050e3
	mov      r0, r6                   ; 023A4608 0600a0e1
	bne      .loc_023A46E4            ; 023A460C 3400001a
	bl       Sub_0239CDB8             ; 023A4610 e8e1ffeb
	cmp      r0, #0x20                ; 023A4614 200050e3
	bne      .loc_023A462C            ; 023A4618 0300001a
	mov      r0, r6                   ; 023A461C 0600a0e1
	bl       Sub_0239CE38             ; 023A4620 04e2ffeb
	cmp      r0, #0                   ; 023A4624 000050e3
	bne      .loc_023A4638            ; 023A4628 0200001a
.loc_023A462C:
	mov      sb, #1                   ; 023A462C 0190a0e3
	mov      r7, sb                   ; 023A4630 0970a0e1
	b        .loc_023A4860            ; 023A4634 890000ea
.loc_023A4638:
	add      r0, sl, #0x32            ; 023A4638 32008ae2
	bl       WifiRamRead8             ; 023A463C 42ddffeb
	cmp      r0, #0x10                ; 023A4640 100050e3
	movne    r0, #0                   ; 023A4644 0000a013
	bne      .loc_023A46B8            ; 023A4648 1a00001a
	ldrh     r0, [sl, #2]             ; 023A464C b200dae1
	bl       Sub_0239CE38             ; 023A4650 f8e1ffeb
	bl       Sub_0239BBA0             ; 023A4654 51ddffeb
	add      r0, sl, #0x33            ; 023A4658 33008ae2
	add      r7, sl, #0x34            ; 023A465C 34708ae2
	bl       WifiRamRead8             ; 023A4660 39ddffeb
	mov      r4, r0                   ; 023A4664 0040a0e1
	mov      r5, #0                   ; 023A4668 0050a0e3
	b        .loc_023A4688            ; 023A466C 050000ea
.loc_023A4670:
	bl       Sub_0239BBB8             ; 023A4670 50ddffeb
	ldrh     r1, [r7], #2             ; 023A4674 b210d7e0
	cmp      r1, r0                   ; 023A4678 000051e1
	movne    r0, #0                   ; 023A467C 0000a013
	bne      .loc_023A46B8            ; 023A4680 0c00001a
	add      r5, r5, #1               ; 023A4684 015085e2
.loc_023A4688:
	cmp      r5, r4, lsr #1           ; 023A4688 a40055e1
	blo      .loc_023A4670            ; 023A468C f7ffff3a
	tst      r4, #1                   ; 023A4690 010014e3
	beq      .loc_023A46B4            ; 023A4694 0600000a
	bl       Sub_0239BBB8             ; 023A4698 46ddffeb
	ldrh     r1, [r7]                 ; 023A469C b010d7e1
	and      r0, r0, #0xff            ; 023A46A0 ff0000e2
	and      r1, r1, #0xff            ; 023A46A4 ff1001e2
	cmp      r1, r0                   ; 023A46A8 000051e1
	movne    r0, #0                   ; 023A46AC 0000a013
	bne      .loc_023A46B8            ; 023A46B0 0000001a
.loc_023A46B4:
	mov      r0, #1                   ; 023A46B4 0100a0e3
.loc_023A46B8:
	cmp      r0, #0                   ; 023A46B8 000050e3
	mov      r7, #1                   ; 023A46BC 0170a0e3
	bne      .loc_023A46D4            ; 023A46C0 0300001a
	mov      r0, r6                   ; 023A46C4 0600a0e1
	mov      r1, #0                   ; 023A46C8 0010a0e3
	mov      sb, #0xf                 ; 023A46CC 0f90a0e3
	b        .loc_023A444C            ; 023A46D0 5dffffea
.loc_023A46D4:
	mov      sb, #0                   ; 023A46D4 0090a0e3
	mov      r0, r6                   ; 023A46D8 0600a0e1
	mov      r1, sb                   ; 023A46DC 0910a0e1
	b        .loc_023A444C            ; 023A46E0 59ffffea
.loc_023A46E4:
	mov      r1, #0                   ; 023A46E4 0010a0e3
	bl       Sub_0239CC44             ; 023A46E8 55e1ffeb
	mov      sb, #0xe                 ; 023A46EC 0e90a0e3
	mov      r8, #2                   ; 023A46F0 0280a0e3
	mov      r7, #1                   ; 023A46F4 0170a0e3
	b        .loc_023A4860            ; 023A46F8 580000ea
.loc_023A46FC:
	ldr      r1, [r5, #0x18]          ; 023A46FC 181095e5
	ldrh     r0, [r1, #0x16]          ; 023A4700 b601d1e1
	cmp      r0, #1                   ; 023A4704 010050e3
	bne      .loc_023A4860            ; 023A4708 5400001a
	add      r0, r1, #0x10            ; 023A470C 100081e2
	add      r1, sl, #0x1e            ; 023A4710 1e108ae2
	bl       Sub_0239B2AC             ; 023A4714 e4daffeb
	cmp      r0, #0                   ; 023A4718 000050e3
	beq      .loc_023A4860            ; 023A471C 4f00000a
	ldrh     r0, [sl, #0x2e]          ; 023A4720 be02dae1
	cmp      r0, #2                   ; 023A4724 020050e3
	bne      .loc_023A47FC            ; 023A4728 3300001a
	ldrh     r0, [r5]                 ; 023A472C b000d5e1
	cmp      r0, #0x31                ; 023A4730 310050e3
	bne      .loc_023A4860            ; 023A4734 4900001a
	ldrh     r0, [sl, #0x30]          ; 023A4738 b003dae1
	cmp      r0, #0                   ; 023A473C 000050e3
	beq      .loc_023A4780            ; 023A4740 0e00000a
	bl       Sub_0239B9DC             ; 023A4744 a4dcffeb
	mov      r0, #0x35                ; 023A4748 3500a0e3
	strh     r0, [r5]                 ; 023A474C b000c5e1
	ldr      r1, [r5, #0x1c]          ; 023A4750 1c1095e5
	mov      r0, #0xc                 ; 023A4754 0c00a0e3
	strh     r0, [r1, #4]             ; 023A4758 b400c1e1
	mov      r0, #2                   ; 023A475C 0200a0e3
	ldrh     r3, [sl, #0x30]          ; 023A4760 b033dae1
	ldr      r2, [r5, #0x1c]          ; 023A4764 1c2095e5
	mov      r1, r0                   ; 023A4768 0010a0e1
	strh     r3, [r2, #6]             ; 023A476C b630c2e1
	bl       #0x33a83f4               ; 023A4770 1f0f40eb
	mov      r0, #0x20                ; 023A4774 2000a0e3
	bl       #0x33a9004               ; 023A4778 211240eb
	b        .loc_023A4860            ; 023A477C 370000ea
.loc_023A4780:
	mov      r1, #0x33                ; 023A4780 3310a0e3
	add      r0, sl, #0x32            ; 023A4784 32008ae2
	strh     r1, [r5]                 ; 023A4788 b010c5e1
	bl       WifiRamRead8             ; 023A478C eedcffeb
	cmp      r0, #0x10                ; 023A4790 100050e3
	bne      .loc_023A4860            ; 023A4794 3100001a
	add      r0, sl, #0x33            ; 023A4798 33008ae2
	bl       WifiRamRead8             ; 023A479C eadcffeb
	mov      r1, r0                   ; 023A47A0 0010a0e1
	add      r0, sl, #0x1e            ; 023A47A4 1e008ae2
	mov      r2, #1                   ; 023A47A8 0120a0e3
	bl       Sub_023A2AF0             ; 023A47AC cff8ffeb
	movs     r4, r0                   ; 023A47B0 0040b0e1
	beq      .loc_023A4860            ; 023A47B4 2900000a
	ldrh     r1, [r4, #0x14]          ; 023A47B8 b411d4e1
	add      r0, sl, #0x33            ; 023A47BC 33008ae2
	orr      r1, r1, #0x4000          ; 023A47C0 011981e3
	strh     r1, [r4, #0x14]          ; 023A47C4 b411c4e1
	bl       WifiRamRead8             ; 023A47C8 dfdcffeb
	mov      r2, r0                   ; 023A47CC 0020a0e1
	add      r0, sl, #0x2c            ; 023A47D0 2c008ae2
	add      r1, r4, #0x2c            ; 023A47D4 2c1084e2
	add      r2, r2, #8               ; 023A47D8 082082e2
	bl       #0x33ae620               ; 023A47DC 8f2740eb
	ldrh     r1, [sl, #0x2c]          ; 023A47E0 bc12dae1
	mov      r0, #3                   ; 023A47E4 0300a0e3
	strh     r1, [r4, #0x2c]          ; 023A47E8 bc12c4e1
	strh     r0, [r4, #0x2e]          ; 023A47EC be02c4e1
	mov      r0, r4                   ; 023A47F0 0400a0e1
	strh     fp, [r4, #0x30]          ; 023A47F4 b0b3c4e1
	b        .loc_023A45FC            ; 023A47F8 7fffffea
.loc_023A47FC:
	cmp      r0, #4                   ; 023A47FC 040050e3
	ldrheq   r0, [r5]                 ; 023A4800 b000d501
	cmpeq    r0, #0x33                ; 023A4804 33005003
	bne      .loc_023A4860            ; 023A4808 1400001a
	bl       Sub_0239B9DC             ; 023A480C 72dcffeb
	ldrh     r0, [sl, #0x30]          ; 023A4810 b003dae1
	cmp      r0, #0                   ; 023A4814 000050e3
	ldrne    r1, [r5, #0x1c]          ; 023A4818 1c109515
	movne    r0, #0xc                 ; 023A481C 0c00a013
	strhne   r0, [r1, #4]             ; 023A4820 b400c111
	ldrhne   r1, [sl, #0x30]          ; 023A4824 b013da11
	ldrne    r0, [r5, #0x1c]          ; 023A4828 1c009515
	strhne   r1, [r0, #6]             ; 023A482C b610c011
	bne      .loc_023A484C            ; 023A4830 0500001a
	mov      r0, #0x30                ; 023A4834 3000a0e3
	bl       #0x33a9004               ; 023A4838 f11140eb
	ldr      r0, [r5, #0x1c]          ; 023A483C 1c0095e5
	strh     fp, [r0, #4]             ; 023A4840 b4b0c0e1
	ldr      r0, [r5, #0x1c]          ; 023A4844 1c0095e5
	strh     fp, [r0, #6]             ; 023A4848 b6b0c0e1
.loc_023A484C:
	b        .loc_023A4534            ; 023A484C 38ffffea
.loc_023A4850:
	ldrh     r0, [r4, #0xc]           ; 023A4850 bc00d4e1
	cmp      r0, #1                   ; 023A4854 010050e3
	moveq    sb, #0xd                 ; 023A4858 0d90a003
	moveq    r7, #1                   ; 023A485C 0170a003
.loc_023A4860:
	cmp      r7, #0                   ; 023A4860 000057e3
	beq      .loc_023A489C            ; 023A4864 0c00000a
	mov      r2, #1                   ; 023A4868 0120a0e3
	cmp      sb, #0                   ; 023A486C 000059e3
	moveq    r2, #0                   ; 023A4870 0020a003
	add      r0, sl, #0x1e            ; 023A4874 1e008ae2
	mov      r1, #0                   ; 023A4878 0010a0e3
	bl       Sub_023A2AF0             ; 023A487C 9bf8ffeb
	cmp      r0, #0                   ; 023A4880 000050e3
	beq      .loc_023A489C            ; 023A4884 0400000a
	ldrh     r1, [sl, #0x2c]          ; 023A4888 bc12dae1
	strh     r1, [r0, #0x2c]          ; 023A488C bc12c0e1
	strh     r8, [r0, #0x2e]          ; 023A4890 be82c0e1
	strh     sb, [r0, #0x30]          ; 023A4894 b093c0e1
	bl       WifiHw_023A1DA0          ; 023A4898 40f5ffeb
.loc_023A489C:
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A489C f84fbde8
	bx       lr                       ; 023A48A0 1eff2fe1
	.word    0x0380FFF4          ; 023A48A4
	; HW: WiFi hardware
	.word    0x048080B0          ; 023A48A8
	; HW: WiFi hardware
	.word    0x0480819C          ; 023A48AC
	; HW: WiFi hardware
	.word    0x04808032          ; 023A48B0
	; HW: WiFi hardware
	.word    0x04808044          ; 023A48B4


Sub_023A48B8::
; General logic (not yet identified)
; arm at 0x023A48B8, 0xB0 bytes
; calls: Sub_0239CDB8, WifiHw_0239CA18, Sub_0239E964, WifiHw_023A1A94, Sub_0239B2AC, WifiHw_0239AE80
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 023A48B8 38402de9
	ldr      r1, [pc, #0xa0]          ; 023A48BC a0109fe5
	mov      r4, r0                   ; 023A48C0 0040a0e1
	ldr      r0, [r1]                 ; 023A48C4 000091e5
	ldrh     r5, [r4, #2]             ; 023A48C8 b250d4e1
	add      r1, r0, #0x344           ; 023A48CC d11f80e2
	ldrh     r0, [r1, #0xc]           ; 023A48D0 bc00d1e1
	cmp      r0, #1                   ; 023A48D4 010050e3
	beq      .loc_023A48EC            ; 023A48D8 0300000a
	cmp      r0, #2                   ; 023A48DC 020050e3
	cmpne    r0, #3                   ; 023A48E0 03005013
	beq      .loc_023A4924            ; 023A48E4 0e00000a
	b        .loc_023A495C            ; 023A48E8 1b0000ea
.loc_023A48EC:
	mov      r0, r5                   ; 023A48EC 0500a0e1
	bl       Sub_0239CDB8             ; 023A48F0 30e1ffeb
	cmp      r0, #0x20                ; 023A48F4 200050e3
	bls      .loc_023A495C            ; 023A48F8 1700009a
	lsl      r0, r5, #0x10            ; 023A48FC 0508a0e1
	lsr      r0, r0, #0x10            ; 023A4900 2008a0e1
	mov      r1, #0x20                ; 023A4904 2010a0e3
	bl       WifiHw_0239CA18          ; 023A4908 42e0ffeb
	ldrh     r1, [r4, #0x2c]          ; 023A490C bc12d4e1
	add      r0, r4, #0x1e            ; 023A4910 1e0084e2
	bl       Sub_0239E964             ; 023A4914 12e8ffeb
	mov      r0, r5                   ; 023A4918 0500a0e1
	bl       WifiHw_023A1A94          ; 023A491C 5cf4ffeb
	b        .loc_023A495C            ; 023A4920 0d0000ea
.loc_023A4924:
	ldrh     r0, [r1, #8]             ; 023A4924 b800d1e1
	cmp      r0, #0x20                ; 023A4928 200050e3
	bls      .loc_023A495C            ; 023A492C 0a00009a
	add      r0, r4, #0x1e            ; 023A4930 1e0084e2
	add      r1, r1, #0x82            ; 023A4934 821081e2
	bl       Sub_0239B2AC             ; 023A4938 5bdaffeb
	cmp      r0, #0                   ; 023A493C 000050e3
	beq      .loc_023A495C            ; 023A4940 0500000a
	mov      r0, #0x20                ; 023A4944 2000a0e3
	bl       #0x33a9004               ; 023A4948 ad1140eb
	bl       WifiHw_0239AE80          ; 023A494C 4bd9ffeb
	ldrh     r1, [r4, #0x2c]          ; 023A4950 bc12d4e1
	add      r0, r4, #0x1e            ; 023A4954 1e0084e2
	bl       Sub_0239E964             ; 023A4958 01e8ffeb
.loc_023A495C:
	pop      {r3, r4, r5, lr}         ; 023A495C 3840bde8
	bx       lr                       ; 023A4960 1eff2fe1
	.word    0x0380FFF4          ; 023A4964


Sub_023A4968::
; Contains a loop
; arm at 0x023A4968, 0x310 bytes
; calls: WifiRamRead8, Sub_0239B1DC, Sub_0239B2FC
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A4968 f84f2de9
	ldr      r1, [pc, #0x2fc]         ; 023A496C fc129fe5
	mov      sb, r0                   ; 023A4970 0090a0e1
	ldr      r1, [r1]                 ; 023A4974 001091e5
	ldrh     r0, [sb, #0xc]           ; 023A4978 bc00d9e1
	add      r4, r1, #0x344           ; 023A497C d14f81e2
	tst      r0, #0x800               ; 023A4980 020b10e3
	ldrhne   r0, [sb, #0xa]           ; 023A4984 ba00d911
	ldrh     r1, [r4, #0x7a]          ; 023A4988 ba17d4e1
	orrne    r0, r0, #1               ; 023A498C 01008013
	strhne   r0, [sb, #0xa]           ; 023A4990 ba00c911
	ldr      r0, [pc, #0x2d8]         ; 023A4994 d8029fe5
	ldr      r5, [sb]                 ; 023A4998 005099e5
	ldrh     r6, [sb, #8]             ; 023A499C b860d9e1
	strh     r1, [sb, #0x12]          ; 023A49A0 b211c9e1
	sub      fp, r0, #2               ; 023A49A4 02b040e2
	add      sl, r0, #1               ; 023A49A8 01a080e2
	b        .loc_023A4BE4            ; 023A49AC 8c0000ea
.loc_023A49B0:
	mov      r0, r5                   ; 023A49B0 0500a0e1
	bl       WifiRamRead8             ; 023A49B4 64dcffeb
	mov      r8, r0                   ; 023A49B8 0080a0e1
	add      r0, r5, #1               ; 023A49BC 010085e2
	add      r5, r5, #2               ; 023A49C0 025085e2
	bl       WifiRamRead8             ; 023A49C4 60dcffeb
	mov      r7, r0                   ; 023A49C8 0070a0e1
	cmp      r8, #6                   ; 023A49CC 060058e3
	bhi      .loc_023A49F0            ; 023A49D0 0600008a
	add      r0, pc, r8, lsl #1       ; 023A49D4 88008fe0
	ldrh     r0, [r0, #4]             ; 023A49D8 b400d0e1
	add      pc, pc, r0               ; 023A49DC 00f08fe0
	.word    0x00800018          ; 023A49E0
	.word    0x00E001F4          ; 023A49E4
	.word    0x01380154          ; 023A49E8
	.word    0x01F201F4          ; 023A49EC
.loc_023A49F0:
	cmp      r8, #0xdd                ; 023A49F0 dd0058e3
	beq      .loc_023A4B54            ; 023A49F4 5600000a
	b        .loc_023A4BB8            ; 023A49F8 6e0000ea
.loc_023A49FC:
	cmp      r7, #0x20                ; 023A49FC 200057e3
	bhi      .loc_023A4BD8            ; 023A4A00 7400008a
	ldrh     r1, [sb, #0xc]           ; 023A4A04 bc10d9e1
	sub      r0, r5, #2               ; 023A4A08 020045e2
	orr      r1, r1, #1               ; 023A4A0C 011081e3
	strh     r1, [sb, #0xc]           ; 023A4A10 bc10c9e1
	str      r0, [sb, #0x1c]          ; 023A4A14 1c0089e5
	cmp      r7, #0                   ; 023A4A18 000057e3
	bne      .loc_023A4A38            ; 023A4A1C 0500001a
	ldrh     r0, [sb, #0xc]           ; 023A4A20 bc00d9e1
	tst      r0, #0x800               ; 023A4A24 020b10e3
	ldrhne   r0, [sb, #0xa]           ; 023A4A28 ba00d911
	orrne    r0, r0, #1               ; 023A4A2C 01008013
	strhne   r0, [sb, #0xa]           ; 023A4A30 ba00c911
	bne      .loc_023A4BD8            ; 023A4A34 6700001a
.loc_023A4A38:
	ldrh     r1, [sb, #0xa]           ; 023A4A38 ba10d9e1
	lsl      r0, r7, #0x10            ; 023A4A3C 0708a0e1
	and      r2, r1, sl               ; 023A4A40 0a2001e0
	strh     r2, [sb, #0xa]           ; 023A4A44 ba20c9e1
	mov      r1, r5                   ; 023A4A48 0510a0e1
	lsr      r0, r0, #0x10            ; 023A4A4C 2008a0e1
	bl       Sub_0239B1DC             ; 023A4A50 e1d9ffeb
	cmp      r0, #0                   ; 023A4A54 000050e3
	ldrhne   r0, [sb, #0xa]           ; 023A4A58 ba00d911
	orrne    r0, r0, #1               ; 023A4A5C 01008013
	b        .loc_023A4B14            ; 023A4A60 2b0000ea
.loc_023A4A64:
	cmp      r7, #1                   ; 023A4A64 010057e3
	blo      .loc_023A4BD8            ; 023A4A68 5a00003a
	ldrh     r1, [sb, #0xc]           ; 023A4A6C bc10d9e1
	sub      r0, r5, #2               ; 023A4A70 020045e2
	orr      r1, r1, #4               ; 023A4A74 041081e3
	strh     r1, [sb, #0xc]           ; 023A4A78 bc10c9e1
	add      r1, sb, #0x14            ; 023A4A7C 141089e2
	bl       Sub_0239B2FC             ; 023A4A80 1ddaffeb
	ldrh     r0, [r4, #0x60]          ; 023A4A84 b006d4e1
	ldrh     r2, [r4, #0x62]          ; 023A4A88 b226d4e1
	ldrh     r1, [sb, #0x14]          ; 023A4A8C b411d9e1
	orr      r2, r0, r2               ; 023A4A90 022080e1
	mvn      r2, r2                   ; 023A4A94 0220e0e1
	tst      r1, r2                   ; 023A4A98 020011e1
	ldrheq   r2, [sb, #0x16]          ; 023A4A9C b621d901
	orreq    r1, r1, r2               ; 023A4AA0 02108101
	andeq    r1, r0, r1               ; 023A4AA4 01100000
	cmpeq    r0, r1                   ; 023A4AA8 01005001
	ldrheq   r0, [sb, #0xa]           ; 023A4AAC ba00d901
	orreq    r0, r0, #4               ; 023A4AB0 04008003
	strheq   r0, [sb, #0xa]           ; 023A4AB4 ba00c901
	ldrhne   r0, [sb, #0xa]           ; 023A4AB8 ba00d911
	andne    r0, r0, fp               ; 023A4ABC 0b000010
	b        .loc_023A4B14            ; 023A4AC0 130000ea
.loc_023A4AC4:
	cmp      r7, #1                   ; 023A4AC4 010057e3
	blo      .loc_023A4BD8            ; 023A4AC8 4200003a
	ldrh     r1, [sb, #0xc]           ; 023A4ACC bc10d9e1
	mov      r0, r5                   ; 023A4AD0 0500a0e1
	orr      r1, r1, #2               ; 023A4AD4 021081e3
	strh     r1, [sb, #0xc]           ; 023A4AD8 bc10c9e1
	bl       WifiRamRead8             ; 023A4ADC 1adcffeb
	strh     r0, [sb, #0x12]          ; 023A4AE0 b201c9e1
	ldr      r0, [pc, #0x184]         ; 023A4AE4 84019fe5
	ldrh     r1, [sb, #0x12]          ; 023A4AE8 b211d9e1
	ldr      r0, [r0]                 ; 023A4AEC 000090e5
	ldr      r0, [r0, #0x41c]         ; 023A4AF0 1c0490e5
	ldrh     r0, [r0, #0x4a]          ; 023A4AF4 ba04d0e1
	cmp      r1, r0                   ; 023A4AF8 000051e1
	ldrheq   r0, [sb, #0xa]           ; 023A4AFC ba00d901
	orreq    r0, r0, #2               ; 023A4B00 02008003
	strheq   r0, [sb, #0xa]           ; 023A4B04 ba00c901
	ldrhne   r1, [sb, #0xa]           ; 023A4B08 ba10d911
	ldrne    r0, [pc, #0x160]         ; 023A4B0C 60019f15
	andne    r0, r1, r0               ; 023A4B10 00000110
.loc_023A4B14:
	strhne   r0, [sb, #0xa]           ; 023A4B14 ba00c911
	b        .loc_023A4BD8            ; 023A4B18 2e0000ea
.loc_023A4B1C:
	cmp      r7, #3                   ; 023A4B1C 030057e3
	ldrhhs   r1, [sb, #0xc]           ; 023A4B20 bc10d921
	subhs    r0, r5, #2               ; 023A4B24 02004522
	orrhs    r1, r1, #0x100           ; 023A4B28 011c8123
	strhhs   r1, [sb, #0xc]           ; 023A4B2C bc10c921
	strhs    r0, [sb, #0x24]          ; 023A4B30 24008925
	b        .loc_023A4BD8            ; 023A4B34 270000ea
.loc_023A4B38:
	cmp      r7, #6                   ; 023A4B38 060057e3
	ldrhhs   r1, [sb, #0xc]           ; 023A4B3C bc10d921
	subhs    r0, r5, #2               ; 023A4B40 02004522
	orrhs    r1, r1, #0x200           ; 023A4B44 021c8123
	strhhs   r1, [sb, #0xc]           ; 023A4B48 bc10c921
	strhs    r0, [sb, #0x20]          ; 023A4B4C 20008925
	b        .loc_023A4BD8            ; 023A4B50 200000ea
.loc_023A4B54:
	cmp      r7, #8                   ; 023A4B54 080057e3
	blo      .loc_023A4B9C            ; 023A4B58 0f00003a
	mov      r0, r5                   ; 023A4B5C 0500a0e1
	bl       WifiRamRead8             ; 023A4B60 f9dbffeb
	cmp      r0, #0                   ; 023A4B64 000050e3
	bne      .loc_023A4B9C            ; 023A4B68 0b00001a
	add      r0, r5, #1               ; 023A4B6C 010085e2
	bl       WifiRamRead8             ; 023A4B70 f5dbffeb
	cmp      r0, #9                   ; 023A4B74 090050e3
	bne      .loc_023A4B9C            ; 023A4B78 0700001a
	add      r0, r5, #2               ; 023A4B7C 020085e2
	bl       WifiRamRead8             ; 023A4B80 f1dbffeb
	cmp      r0, #0xbf                ; 023A4B84 bf0050e3
	bne      .loc_023A4B9C            ; 023A4B88 0300001a
	add      r0, r5, #3               ; 023A4B8C 030085e2
	bl       WifiRamRead8             ; 023A4B90 eddbffeb
	cmp      r0, #0                   ; 023A4B94 000050e3
	beq      .loc_023A4BA0            ; 023A4B98 0000000a
.loc_023A4B9C:
	b        .loc_023A4BB8            ; 023A4B9C 050000ea
.loc_023A4BA0:
	ldrh     r1, [sb, #0xc]           ; 023A4BA0 bc10d9e1
	sub      r0, r5, #2               ; 023A4BA4 020045e2
	orr      r1, r1, #0x400           ; 023A4BA8 011b81e3
	strh     r1, [sb, #0xc]           ; 023A4BAC bc10c9e1
	str      r0, [sb, #0x28]          ; 023A4BB0 280089e5
	b        .loc_023A4BD8            ; 023A4BB4 070000ea
.loc_023A4BB8:
	ldrh     r1, [sb, #0x18]          ; 023A4BB8 b811d9e1
	add      r0, r7, #2               ; 023A4BBC 020087e2
	add      r2, r1, #1               ; 023A4BC0 012081e2
	ldrh     r1, [sb, #0x1a]          ; 023A4BC4 ba11d9e1
	lsl      r0, r0, #0x10            ; 023A4BC8 0008a0e1
	add      r0, r1, r0, lsr #16      ; 023A4BCC 200881e0
	strh     r2, [sb, #0x18]          ; 023A4BD0 b821c9e1
	strh     r0, [sb, #0x1a]          ; 023A4BD4 ba01c9e1
.loc_023A4BD8:
	add      r0, r7, #2               ; 023A4BD8 020087e2
	add      r5, r5, r7               ; 023A4BDC 075085e0
	sub      r6, r6, r0               ; 023A4BE0 006046e0
.loc_023A4BE4:
	cmp      r6, #0                   ; 023A4BE4 000056e3
	bgt      .loc_023A49B0            ; 023A4BE8 70ffffca
	ldrh     r0, [sb, #0xc]           ; 023A4BEC bc00d9e1
	tst      r0, #8                   ; 023A4BF0 080010e3
	beq      .loc_023A4C1C            ; 023A4BF4 0800000a
	ldrh     r0, [r4, #0x64]          ; 023A4BF8 b406d4e1
	tst      r0, #1                   ; 023A4BFC 010010e3
	bne      .loc_023A4C10            ; 023A4C00 0200001a
	ldrh     r0, [sb, #4]             ; 023A4C04 b400d9e1
	tst      r0, #0x8000              ; 023A4C08 020910e3
	beq      .loc_023A4C1C            ; 023A4C0C 0200000a
.loc_023A4C10:
	ldrh     r0, [sb, #0xa]           ; 023A4C10 ba00d9e1
	orr      r0, r0, #8               ; 023A4C14 080080e3
	strh     r0, [sb, #0xa]           ; 023A4C18 ba00c9e1
.loc_023A4C1C:
	ldrh     r0, [sb, #0xc]           ; 023A4C1C bc00d9e1
	tst      r0, #0x30                ; 023A4C20 300010e3
	beq      .loc_023A4C68            ; 023A4C24 0f00000a
	ldrh     r1, [sb, #6]             ; 023A4C28 b610d9e1
	ldrh     r0, [r4, #0x7c]          ; 023A4C2C bc07d4e1
	and      r1, r1, #3               ; 023A4C30 031001e2
	and      r0, r0, #3               ; 023A4C34 030000e2
	cmp      r1, r0                   ; 023A4C38 000051e1
	ldrheq   r0, [sb, #0xa]           ; 023A4C3C ba00d901
	ldrh     r1, [sb, #6]             ; 023A4C40 b610d9e1
	orreq    r0, r0, #0x10            ; 023A4C44 10008003
	strheq   r0, [sb, #0xa]           ; 023A4C48 ba00c901
	ldrh     r0, [r4, #0x7c]          ; 023A4C4C bc07d4e1
	and      r1, r1, #0x10            ; 023A4C50 101001e2
	and      r0, r0, #0x10            ; 023A4C54 100000e2
	cmp      r1, r0                   ; 023A4C58 000051e1
	ldrheq   r0, [sb, #0xa]           ; 023A4C5C ba00d901
	orreq    r0, r0, #0x20            ; 023A4C60 20008003
	strheq   r0, [sb, #0xa]           ; 023A4C64 ba00c901
.loc_023A4C68:
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A4C68 f84fbde8
	bx       lr                       ; 023A4C6C 1eff2fe1
	.word    0x0380FFF4          ; 023A4C70
	.word    0x0000FFFD          ; 023A4C74


Sub_023A4C78::
; Contains a loop
; arm at 0x023A4C78, 0x648 bytes
; calls: WifiHw_0239C784, WifiHw_023A42FC, WifiHw_023A3E74, Sub_023A3C9C, Sub_0239CC64, WifiHw_0239CAFC, Sub_0239CE58, Sub_0239CC24 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A4C78 f84f2de9
	sub      sp, sp, #0x30            ; 023A4C7C 30d04de2
	ldr      r0, [pc, #0x62c]         ; 023A4C80 2c069fe5
	mov      fp, #0                   ; 023A4C84 00b0a0e3
	ldr      r4, [r0]                 ; 023A4C88 004090e5
	add      sl, r4, #0x17c           ; 023A4C8C 5faf84e2
	ldr      r6, [sl, #0x60]          ; 023A4C90 60609ae5
	add      r0, r4, #0x300           ; 023A4C94 030c84e2
	ldrh     r5, [r0, #0x50]          ; 023A4C98 b055d0e1
	cmn      r6, #1                   ; 023A4C9C 010076e3
	beq      .loc_023A52A8            ; 023A4CA0 8001000a
	ldrh     r0, [r6, #0x28]          ; 023A4CA4 b802d6e1
	tst      r0, #1                   ; 023A4CA8 010010e3
	ldrne    r0, [r4, #0x56c]         ; 023A4CAC 6c059415
	addne    r0, r0, #1               ; 023A4CB0 01008012
	strne    r0, [r4, #0x56c]         ; 023A4CB4 6c058415
	ldreq    r0, [r4, #0x568]         ; 023A4CB8 68059405
	addeq    r0, r0, #1               ; 023A4CBC 01008002
	streq    r0, [r4, #0x568]         ; 023A4CC0 68058405
	ldrh     r0, [r6, #0x18]          ; 023A4CC4 b801d6e1
	ldr      r2, [r4, #0x564]         ; 023A4CC8 642594e5
	and      r1, r0, #0xf0            ; 023A4CCC f01000e2
	asr      r0, r1, #3               ; 023A4CD0 c101a0e1
	add      r0, r1, r0, lsr #28      ; 023A4CD4 200e81e0
	asr      r0, r0, #4               ; 023A4CD8 4002a0e1
	sub      r0, r0, #1               ; 023A4CDC 010040e2
	add      r0, r2, r0               ; 023A4CE0 000082e0
	str      r0, [r4, #0x564]         ; 023A4CE4 640584e5
	ldrh     r1, [r6, #0x24]          ; 023A4CE8 b412d6e1
	add      r0, r6, #0x2e            ; 023A4CEC 2e0086e2
	lsl      r2, r1, #0x1c            ; 023A4CF0 012ea0e1
	lsl      r1, r1, #0x18            ; 023A4CF4 011ca0e1
	lsr      r8, r2, #0x1e            ; 023A4CF8 228fa0e1
	lsr      sb, r1, #0x1c            ; 023A4CFC 219ea0e1
	bl       WifiHw_0239C784          ; 023A4D00 9fdeffeb
	mov      r7, r0                   ; 023A4D04 0070a0e1
	strh     r7, [r6, #0x12]          ; 023A4D08 b271c6e1
	cmp      r7, #0xff                ; 023A4D0C ff0057e3
	bne      .loc_023A4D60            ; 023A4D10 1200001a
	cmp      r5, #1                   ; 023A4D14 010055e3
	strh     fp, [r6, #0x12]          ; 023A4D18 b2b1c6e1
	cmpeq    r8, #0                   ; 023A4D1C 00005803
	bne      .loc_023A5284            ; 023A4D20 5701001a
	cmp      sb, #0                   ; 023A4D24 000059e3
	beq      .loc_023A4D54            ; 023A4D28 0900000a
	cmp      sb, #4                   ; 023A4D2C 040059e3
	beq      .loc_023A4D48            ; 023A4D30 0400000a
	cmp      sb, #0xb                 ; 023A4D34 0b0059e3
	bne      .loc_023A5284            ; 023A4D38 5101001a
.loc_023A4D3C:
	add      r0, r6, #0x10            ; 023A4D3C 100086e2
	bl       WifiHw_023A42FC          ; 023A4D40 6dfdffeb
	b        .loc_023A5284            ; 023A4D44 4e0100ea
.loc_023A4D48:
	add      r0, r6, #0x10            ; 023A4D48 100086e2
	bl       WifiHw_023A3E74          ; 023A4D4C 48fcffeb
	b        .loc_023A5284            ; 023A4D50 4b0100ea
.loc_023A4D54:
	add      r0, r6, #0x10            ; 023A4D54 100086e2
	bl       Sub_023A3C9C             ; 023A4D58 cffbffeb
	b        .loc_023A5284            ; 023A4D5C 480100ea
.loc_023A4D60:
	bl       Sub_0239CC64             ; 023A4D60 bfdfffeb
	ldrh     r1, [r6, #0x22]          ; 023A4D64 b212d6e1
	lsl      r0, r7, #0x10            ; 023A4D68 0708a0e1
	lsr      r0, r0, #0x10            ; 023A4D6C 2008a0e1
	and      r1, r1, #0xff            ; 023A4D70 ff1001e2
	bl       WifiHw_0239CAFC          ; 023A4D74 60dfffeb
	cmp      r8, #0                   ; 023A4D78 000058e3
	bne      .loc_023A4DB0            ; 023A4D7C 0b00001a
	ldrh     r0, [r6, #0x3a]          ; 023A4D80 ba03d6e1
	str      r0, [sp]                 ; 023A4D84 00008de5
	mov      r0, r7                   ; 023A4D88 0700a0e1
	bl       Sub_0239CE58             ; 023A4D8C 31e0ffeb
	ldr      r1, [sp]                 ; 023A4D90 00109de5
	cmp      r1, r0                   ; 023A4D94 000051e1
	ldreq    r0, [r4, #0x57c]         ; 023A4D98 7c059405
	addeq    r0, r0, #1               ; 023A4D9C 01008002
	streq    r0, [r4, #0x57c]         ; 023A4DA0 7c058405
	beq      .loc_023A5284            ; 023A4DA4 3601000a
	mov      r0, r7                   ; 023A4DA8 0700a0e1
	bl       Sub_0239CC24             ; 023A4DAC 9cdfffeb
.loc_023A4DB0:
	cmp      r5, #1                   ; 023A4DB0 010055e3
	beq      .loc_023A4DC8            ; 023A4DB4 0300000a
	cmp      r5, #2                   ; 023A4DB8 020055e3
	cmpne    r5, #3                   ; 023A4DBC 03005513
	beq      .loc_023A503C            ; 023A4DC0 9d00000a
	b        .loc_023A5284            ; 023A4DC4 2e0100ea
.loc_023A4DC8:
	ldrh     r1, [r6, #0x24]          ; 023A4DC8 b412d6e1
	lsl      r0, r7, #0x10            ; 023A4DCC 0708a0e1
	lsl      r1, r1, #0x13            ; 023A4DD0 8119a0e1
	lsr      r0, r0, #0x10            ; 023A4DD4 2008a0e1
	lsr      r1, r1, #0x1f            ; 023A4DD8 a11fa0e1
	bl       WifiHw_0239CB1C          ; 023A4DDC 4edfffeb
	cmp      r8, #0                   ; 023A4DE0 000058e3
	bne      .loc_023A4FDC            ; 023A4DE4 7c00001a
	cmp      sb, #0xc                 ; 023A4DE8 0c0059e3
	bhi      .loc_023A5284            ; 023A4DEC 2401008a
	add      r0, pc, sb, lsl #1       ; 023A4DF0 89008fe0
	ldrh     r0, [r0, #4]             ; 023A4DF4 b400d0e1
	add      pc, pc, r0               ; 023A4DF8 00f08fe0
	.word    0x04840024          ; 023A4DFC
	.word    0x04840028          ; 023A4E00
	.word    0x01B801B4          ; 023A4E04
	.word    0x04840484          ; 023A4E08
	.word    0x04840018          ; 023A4E0C
	.word    0x01D401C8          ; 023A4E10
	.word    0x01D601D8          ; 023A4E14
.loc_023A4E18:
	add      r0, r6, #0x10            ; 023A4E18 100086e2
	bl       WifiHw_023A3580          ; 023A4E1C d7f9ffeb
	b        .loc_023A5284            ; 023A4E20 170100ea
.loc_023A4E24:
	b        .loc_023A4D54            ; 023A4E24 caffffea
.loc_023A4E28:
	ldr      r0, [pc, #0x484]         ; 023A4E28 84049fe5
	ldrh     r5, [r6, #0x16]          ; 023A4E2C b651d6e1
	ldr      r7, [r0]                 ; 023A4E30 007090e5
	cmp      r5, #0xa                 ; 023A4E34 0a0055e3
	bls      .loc_023A5284            ; 023A4E38 1101009a
	add      r0, r7, #0x300           ; 023A4E3C 030c87e2
	ldrh     r0, [r0, #0x50]          ; 023A4E40 b005d0e1
	cmp      r0, #1                   ; 023A4E44 010050e3
	bne      .loc_023A5284            ; 023A4E48 0d01001a
	mov      r4, #0x30                ; 023A4E4C 3040a0e3
	mov      r1, r4                   ; 023A4E50 0410a0e1
	add      r0, r6, #0x2e            ; 023A4E54 2e0086e2
	bl       Sub_023A2CE8             ; 023A4E58 a2f7ffeb
	cmp      r0, #0                   ; 023A4E5C 000050e3
	bne      .loc_023A5284            ; 023A4E60 0701001a
	ldrh     r8, [r6, #0x12]          ; 023A4E64 b281d6e1
	mov      r0, r8                   ; 023A4E68 0800a0e1
	bl       Sub_0239CDB8             ; 023A4E6C d1dfffeb
	cmp      r0, #0x30                ; 023A4E70 300050e3
	bhs      .loc_023A4EAC            ; 023A4E74 0c00002a
	add      r0, r6, #0x2e            ; 023A4E78 2e0086e2
	mov      r1, #0xc0                ; 023A4E7C c010a0e3
	bl       Sub_023A2CE8             ; 023A4E80 98f7ffeb
	cmp      r0, #0                   ; 023A4E84 000050e3
	bne      .loc_023A5284            ; 023A4E88 fd00001a
	add      r0, r6, #0x2e            ; 023A4E8C 2e0086e2
	mov      r1, #6                   ; 023A4E90 0610a0e3
	mov      r2, #1                   ; 023A4E94 0120a0e3
	bl       Sub_023A2BB0             ; 023A4E98 44f7ffeb
	cmp      r0, #0                   ; 023A4E9C 000050e3
	beq      .loc_023A5284            ; 023A4EA0 f700000a
.loc_023A4EA4:
	bl       WifiHw_023A1DA0          ; 023A4EA4 bdf3ffeb
	b        .loc_023A5284            ; 023A4EA8 f50000ea
.loc_023A4EAC:
	mov      r0, r8                   ; 023A4EAC 0800a0e1
	bl       Sub_0239CDB8             ; 023A4EB0 c0dfffeb
	cmp      r0, #0x40                ; 023A4EB4 400050e3
	mov      r0, r8                   ; 023A4EB8 0800a0e1
	bne      .loc_023A4ED8            ; 023A4EBC 0500001a
	mov      r1, r4                   ; 023A4EC0 0410a0e1
	bl       WifiHw_0239CA18          ; 023A4EC4 d3deffeb
	add      r0, r6, #0x2e            ; 023A4EC8 2e0086e2
	mov      r1, #1                   ; 023A4ECC 0110a0e3
	bl       Sub_0239EBC0             ; 023A4ED0 3ae7ffeb
	b        .loc_023A4EE4            ; 023A4ED4 020000ea
.loc_023A4ED8:
	bl       Sub_0239CEA4             ; 023A4ED8 f1dfffeb
	cmp      r0, #0                   ; 023A4EDC 000050e3
	bne      .loc_023A5284            ; 023A4EE0 e700001a
.loc_023A4EE4:
	add      r4, sp, #4               ; 023A4EE4 04408de2
	mov      r0, #0                   ; 023A4EE8 0000a0e3
	mov      r1, r4                   ; 023A4EEC 0410a0e1
	mov      r2, #0x2c                ; 023A4EF0 2c20a0e3
	bl       #0x33ae63c               ; 023A4EF4 d02540eb
	add      r2, r6, #0x46            ; 023A4EF8 462086e2
	sub      r1, r5, #0xa             ; 023A4EFC 0a1045e2
	mov      r0, #0x800               ; 023A4F00 020ba0e3
	strh     r0, [sp, #0x10]          ; 023A4F04 b001cde1
	str      r2, [sp, #4]             ; 023A4F08 04208de5
	strh     r1, [sp, #0xc]           ; 023A4F0C bc10cde1
	mov      r0, r4                   ; 023A4F10 0400a0e1
	bl       Sub_023A4968             ; 023A4F14 93feffeb
	ldrh     r1, [r6, #0x3c]          ; 023A4F18 bc13d6e1
	ldr      r0, [pc, #0x394]         ; 023A4F1C 94039fe5
	tst      r1, r0                   ; 023A4F20 000011e1
	bne      .loc_023A4F60            ; 023A4F24 0d00001a
	add      r0, r7, #0x300           ; 023A4F28 030c87e2
	ldrh     r2, [r0, #0x34]          ; 023A4F2C b423d0e1
	cmp      r2, #0                   ; 023A4F30 000052e3
	bne      .loc_023A4F48            ; 023A4F34 0300001a
	lsl      r0, r1, #0x1b            ; 023A4F38 810da0e1
	lsr      r0, r0, #0x1f            ; 023A4F3C a00fa0e1
	cmp      r0, #1                   ; 023A4F40 010050e3
	beq      .loc_023A4F60            ; 023A4F44 0500000a
.loc_023A4F48:
	cmp      r2, #0                   ; 023A4F48 000052e3
	beq      .loc_023A4F68            ; 023A4F4C 0500000a
	ldrh     r0, [r6, #0x3c]          ; 023A4F50 bc03d6e1
	lsl      r0, r0, #0x1b            ; 023A4F54 800da0e1
	lsrs     r0, r0, #0x1f            ; 023A4F58 a00fb0e1
	bne      .loc_023A4F68            ; 023A4F5C 0100001a
.loc_023A4F60:
	mov      r1, #0xa                 ; 023A4F60 0a10a0e3
	b        .loc_023A4F9C            ; 023A4F64 0c0000ea
.loc_023A4F68:
	mov      r0, r8                   ; 023A4F68 0800a0e1
	bl       Sub_0239CBE4             ; 023A4F6C 1cdfffeb
	ldrh     r0, [sp, #0xe]           ; 023A4F70 be00dde1
	tst      r0, #1                   ; 023A4F74 010010e3
	moveq    r1, #1                   ; 023A4F78 0110a003
	beq      .loc_023A4F9C            ; 023A4F7C 0600000a
	tst      r0, #4                   ; 023A4F80 040010e3
	moveq    r1, #0x12                ; 023A4F84 1210a003
	beq      .loc_023A4F9C            ; 023A4F88 0300000a
	ldrh     r1, [sp, #0x1a]          ; 023A4F8C ba11dde1
	mov      r0, r8                   ; 023A4F90 0800a0e1
	bl       Sub_0239CC04             ; 023A4F94 1adfffeb
	mov      r1, #0                   ; 023A4F98 0010a0e3
.loc_023A4F9C:
	ldr      r2, [sp, #0x20]          ; 023A4F9C 20209de5
	mov      r0, r8                   ; 023A4FA0 0800a0e1
	bl       Sub_023A26F8             ; 023A4FA4 d3f5ffeb
	cmp      r0, #0                   ; 023A4FA8 000050e3
	beq      .loc_023A5284            ; 023A4FAC b400000a
	b        .loc_023A4EA4            ; 023A4FB0 bbffffea
.loc_023A4FB4:
	b        .loc_023A4D48            ; 023A4FB4 63ffffea
.loc_023A4FB8:
	add      r0, r6, #0x10            ; 023A4FB8 100086e2
	mov      r1, #0                   ; 023A4FBC 0010a0e3
	bl       WifiHw_023A3F28          ; 023A4FC0 d8fbffeb
	b        .loc_023A5284            ; 023A4FC4 ae0000ea
.loc_023A4FC8:
	add      r0, r6, #0x10            ; 023A4FC8 100086e2
	bl       Sub_023A3BBC             ; 023A4FCC fafaffeb
	b        .loc_023A5284            ; 023A4FD0 ab0000ea
.loc_023A4FD4:
	b        .loc_023A4D3C            ; 023A4FD4 58ffffea
.loc_023A4FD8:
	b        .loc_023A527C            ; 023A4FD8 a70000ea
.loc_023A4FDC:
	cmp      r8, #1                   ; 023A4FDC 010058e3
	cmpeq    sb, #0xa                 ; 023A4FE0 0a005903
	bne      .loc_023A5284            ; 023A4FE4 a600001a
	ldr      r0, [pc, #0x2c4]         ; 023A4FE8 c4029fe5
	ldrh     r4, [r6, #0x12]          ; 023A4FEC b241d6e1
	ldr      r1, [r0]                 ; 023A4FF0 001090e5
	mov      r0, r4                   ; 023A4FF4 0400a0e1
	add      r5, r1, #0x17c           ; 023A4FF8 5f5f81e2
	bl       Sub_0239CDB8             ; 023A4FFC 6ddfffeb
	cmp      r0, #0x40                ; 023A5000 400050e3
	bne      .loc_023A5284            ; 023A5004 9e00001a
	mov      r0, r4                   ; 023A5008 0400a0e1
	bl       Sub_0239CBB8             ; 023A500C e9deffeb
	ldrh     r0, [r5, #0x2c]          ; 023A5010 bc02d5e1
	cmp      r0, #0                   ; 023A5014 000050e3
	beq      .loc_023A5024            ; 023A5018 0100000a
	mov      r0, #1                   ; 023A501C 0100a0e3
	bl       Sub_023A0C80             ; 023A5020 16efffeb
.loc_023A5024:
	ldrh     r0, [r5, #0x20]          ; 023A5024 b002d5e1
	cmp      r0, #0                   ; 023A5028 000050e3
	beq      .loc_023A5284            ; 023A502C 9400000a
	mov      r0, #0                   ; 023A5030 0000a0e3
	bl       Sub_023A0C80             ; 023A5034 11efffeb
	b        .loc_023A5284            ; 023A5038 910000ea
.loc_023A503C:
	cmp      r8, #0                   ; 023A503C 000058e3
	bne      .loc_023A5284            ; 023A5040 8f00001a
	cmp      sb, #0xc                 ; 023A5044 0c0059e3
	bhi      .loc_023A5284            ; 023A5048 8d00008a
	add      r0, pc, sb, lsl #1       ; 023A504C 89008fe0
	ldrh     r0, [r0, #4]             ; 023A5050 b400d0e1
	add      pc, pc, r0               ; 023A5054 00f08fe0
	.word    0x001C0228          ; 023A5058
	.word    0x01180228          ; 023A505C
	.word    0x02140228          ; 023A5060
	.word    0x02280228          ; 023A5064
	.word    0x02280018          ; 023A5068
	.word    0x021C0218          ; 023A506C
	.word    0x021E0220          ; 023A5070
.loc_023A5074:
	b        .loc_023A4E18            ; 023A5074 67ffffea
.loc_023A5078:
	ldr      r0, [pc, #0x234]         ; 023A5078 34029fe5
	ldr      r0, [r0]                 ; 023A507C 000090e5
	add      r5, r0, #0x344           ; 023A5080 d15f80e2
	ldrh     r1, [r5, #0xc]           ; 023A5084 bc10d5e1
	add      r0, r0, #4               ; 023A5088 040080e2
	cmp      r1, #2                   ; 023A508C 020051e3
	add      r4, r0, #0x400           ; 023A5090 014b80e2
	beq      .loc_023A50A0            ; 023A5094 0100000a
	cmp      r1, #3                   ; 023A5098 030051e3
	bne      .loc_023A5284            ; 023A509C 7800001a
.loc_023A50A0:
	ldrh     r0, [r4]                 ; 023A50A0 b000d4e1
	cmp      r0, #0x51                ; 023A50A4 510050e3
	bne      .loc_023A5284            ; 023A50A8 7500001a
	ldr      r0, [r4, #0x18]          ; 023A50AC 180094e5
	add      r1, r6, #0x2e            ; 023A50B0 2e1086e2
	add      r0, r0, #0x10            ; 023A50B4 100080e2
	bl       Sub_0239B2AC             ; 023A50B8 7bd8ffeb
	cmp      r0, #0                   ; 023A50BC 000050e3
	beq      .loc_023A5284            ; 023A50C0 6f00000a
	bl       Sub_0239B9DC             ; 023A50C4 44daffeb
	ldrh     r0, [r6, #0x3e]          ; 023A50C8 be03d6e1
	cmp      r0, #0                   ; 023A50CC 000050e3
	bne      .loc_023A5118            ; 023A50D0 1000001a
	ldrh     r1, [r6, #0x40]          ; 023A50D4 b014d6e1
	ldr      r0, [pc, #0x1dc]         ; 023A50D8 dc019fe5
	and      r0, r1, r0               ; 023A50DC 000001e0
	lsl      r0, r0, #0x10            ; 023A50E0 0008a0e1
	lsr      r0, r0, #0x10            ; 023A50E4 2008a0e1
	bl       WifiHw_0239AE44          ; 023A50E8 55d7ffeb
	ldrh     r0, [r5, #0x6a]          ; 023A50EC ba06d5e1
	bl       Sub_023A2C44             ; 023A50F0 d3f6ffeb
	add      r0, r5, #0x82            ; 023A50F4 820085e2
	add      r1, r6, #0x2e            ; 023A50F8 2e1086e2
	bl       Sub_0239AF1C             ; 023A50FC 86d7ffeb
	add      r0, r6, #0x2e            ; 023A5100 2e0086e2
	bl       Sub_0239C6DC             ; 023A5104 74ddffeb
	strh     r0, [r5, #0x88]          ; 023A5108 b808c5e1
	ldrh     r0, [r5, #0x88]          ; 023A510C b808d5e1
	mov      r1, #0x40                ; 023A5110 4010a0e3
	bl       WifiHw_0239CA18          ; 023A5114 3fdeffeb
.loc_023A5118:
	ldrh     r0, [r6, #0x3e]          ; 023A5118 be03d6e1
	cmp      r0, #0                   ; 023A511C 000050e3
	ldr      r0, [r4, #0x1c]          ; 023A5120 1c0094e5
	movne    r1, #0xc                 ; 023A5124 0c10a013
	strhne   r1, [r0, #4]             ; 023A5128 b410c011
	ldrhne   r1, [r6, #0x3e]          ; 023A512C be13d611
	ldrne    r0, [r4, #0x1c]          ; 023A5130 1c009415
	strhne   r1, [r0, #6]             ; 023A5134 b610c011
	bne      .loc_023A5150            ; 023A5138 0400001a
	strh     fp, [r0, #4]             ; 023A513C b4b0c0e1
	ldr      r1, [r4, #0x1c]          ; 023A5140 1c1094e5
	mov      r0, #0x40                ; 023A5144 4000a0e3
	strh     fp, [r1, #6]             ; 023A5148 b6b0c1e1
	bl       #0x33a9004               ; 023A514C ac0f40eb
.loc_023A5150:
	ldrh     r1, [r5, #0x6a]          ; 023A5150 ba16d5e1
	ldr      r0, [r4, #0x1c]          ; 023A5154 1c0094e5
	mov      r2, #0x53                ; 023A5158 5320a0e3
	strh     r1, [r0, #8]             ; 023A515C b810c0e1
	mov      r0, #2                   ; 023A5160 0200a0e3
	mov      r1, #3                   ; 023A5164 0310a0e3
.loc_023A5168:
	strh     r2, [r4]                 ; 023A5168 b020c4e1
	bl       #0x33a83f4               ; 023A516C a00c40eb
	b        .loc_023A5284            ; 023A5170 430000ea
.loc_023A5174:
	ldr      r0, [pc, #0x138]         ; 023A5174 38019fe5
	ldr      r0, [r0]                 ; 023A5178 000090e5
	add      r5, r0, #0x344           ; 023A517C d15f80e2
	ldrh     r1, [r5, #0xc]           ; 023A5180 bc10d5e1
	add      r0, r0, #4               ; 023A5184 040080e2
	cmp      r1, #2                   ; 023A5188 020051e3
	add      r4, r0, #0x400           ; 023A518C 014b80e2
	beq      .loc_023A519C            ; 023A5190 0100000a
	cmp      r1, #3                   ; 023A5194 030051e3
	bne      .loc_023A5284            ; 023A5198 3900001a
.loc_023A519C:
	ldrh     r0, [r4]                 ; 023A519C b000d4e1
	cmp      r0, #0x61                ; 023A51A0 610050e3
	bne      .loc_023A5284            ; 023A51A4 3600001a
	ldr      r0, [r4, #0x18]          ; 023A51A8 180094e5
	add      r1, r6, #0x2e            ; 023A51AC 2e1086e2
	add      r0, r0, #0x10            ; 023A51B0 100080e2
	bl       Sub_0239B2AC             ; 023A51B4 3cd8ffeb
	cmp      r0, #0                   ; 023A51B8 000050e3
	beq      .loc_023A5284            ; 023A51BC 3000000a
	bl       Sub_0239B9DC             ; 023A51C0 05daffeb
	ldrh     r0, [r6, #0x3e]          ; 023A51C4 be03d6e1
	cmp      r0, #0                   ; 023A51C8 000050e3
	bne      .loc_023A521C            ; 023A51CC 1200001a
	ldrh     r1, [r6, #0x40]          ; 023A51D0 b014d6e1
	ldr      r0, [pc, #0xe0]          ; 023A51D4 e0009fe5
	and      r0, r1, r0               ; 023A51D8 000001e0
	lsl      r0, r0, #0x10            ; 023A51DC 0008a0e1
	lsr      r0, r0, #0x10            ; 023A51E0 2008a0e1
	bl       WifiHw_0239AE44          ; 023A51E4 16d7ffeb
	ldrh     r0, [r5, #0x6a]          ; 023A51E8 ba06d5e1
	bl       Sub_023A2C44             ; 023A51EC 94f6ffeb
	add      r0, r5, #0x82            ; 023A51F0 820085e2
	add      r1, r6, #0x2e            ; 023A51F4 2e1086e2
	bl       Sub_0239AF1C             ; 023A51F8 47d7ffeb
	add      r0, r6, #0x2e            ; 023A51FC 2e0086e2
	bl       Sub_0239C6DC             ; 023A5200 35ddffeb
	strh     r0, [r5, #0x88]          ; 023A5204 b808c5e1
	ldrh     r0, [r5, #0x88]          ; 023A5208 b808d5e1
	mov      r1, #0x40                ; 023A520C 4010a0e3
	bl       WifiHw_0239CA18          ; 023A5210 00deffeb
	mov      r0, #0x40                ; 023A5214 4000a0e3
	bl       #0x33a9004               ; 023A5218 790f40eb
.loc_023A521C:
	ldrh     r0, [r6, #0x3e]          ; 023A521C be03d6e1
	cmp      r0, #0                   ; 023A5220 000050e3
	ldr      r0, [r4, #0x1c]          ; 023A5224 1c0094e5
	movne    r1, #0xc                 ; 023A5228 0c10a013
	strhne   r1, [r0, #4]             ; 023A522C b410c011
	ldrhne   r1, [r6, #0x3e]          ; 023A5230 be13d611
	ldrne    r0, [r4, #0x1c]          ; 023A5234 1c009415
	strhne   r1, [r0, #6]             ; 023A5238 b610c011
	bne      .loc_023A5254            ; 023A523C 0400001a
	strh     fp, [r0, #4]             ; 023A5240 b4b0c0e1
	ldr      r1, [r4, #0x1c]          ; 023A5244 1c1094e5
	mov      r0, #0x40                ; 023A5248 4000a0e3
	strh     fp, [r1, #6]             ; 023A524C b6b0c1e1
	bl       #0x33a9004               ; 023A5250 6b0f40eb
.loc_023A5254:
	ldrh     r1, [r5, #0x6a]          ; 023A5254 ba16d5e1
	ldr      r0, [r4, #0x1c]          ; 023A5258 1c0094e5
	mov      r2, #0x63                ; 023A525C 6320a0e3
	strh     r1, [r0, #8]             ; 023A5260 b810c0e1
	mov      r0, #2                   ; 023A5264 0200a0e3
	mov      r1, #4                   ; 023A5268 0410a0e3
	b        .loc_023A5168            ; 023A526C bdffffea
.loc_023A5270:
	b        .loc_023A4FB8            ; 023A5270 50ffffea
.loc_023A5274:
	b        .loc_023A4FC8            ; 023A5274 53ffffea
.loc_023A5278:
	b        .loc_023A4D3C            ; 023A5278 affeffea
.loc_023A527C:
	add      r0, r6, #0x10            ; 023A527C 100086e2
	bl       Sub_023A48B8             ; 023A5280 8cfdffeb
.loc_023A5284:
	mov      r1, r6                   ; 023A5284 0610a0e1
	add      r0, sl, #0x60            ; 023A5288 60008ae2
	bl       #0x33a8760               ; 023A528C 330d40eb
	ldrh     r0, [sl, #0x68]          ; 023A5290 b806dae1
	cmp      r0, #0                   ; 023A5294 000050e3
	beq      .loc_023A52A8            ; 023A5298 0200000a
	mov      r0, #1                   ; 023A529C 0100a0e3
	mov      r1, #7                   ; 023A52A0 0710a0e3
	bl       #0x33a83f4               ; 023A52A4 520c40eb
.loc_023A52A8:
	add      sp, sp, #0x30            ; 023A52A8 30d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A52AC f84fbde8
	bx       lr                       ; 023A52B0 1eff2fe1
	.word    0x0380FFF4          ; 023A52B4
	.word    0x0000FFC2          ; 023A52B8
	.word    0x00000FFF          ; 023A52BC


Sub_023A52C0::
; Uses multiply instructions
; Contains a loop
; arm at 0x023A52C0, 0x518 bytes
; calls: Sub_0239AF1C, Sub_0239B2AC, Sub_0239BE6C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A52C0 f04f2de9
	sub      sp, sp, #0x24            ; 023A52C4 24d04de2
	ldr      r7, [pc, #0x4f8]         ; 023A52C8 f8749fe5
	ldr      r1, [r7]                 ; 023A52CC 001097e5
	add      r0, r1, #0x17c           ; 023A52D0 5f0f81e2
	ldr      r8, [r0, #0x6c]          ; 023A52D4 6c8090e5
	str      r0, [sp, #0xc]           ; 023A52D8 0c008de5
	mvn      r0, #0                   ; 023A52DC 0000e0e3
	str      r0, [sp, #0x10]          ; 023A52E0 10008de5
	cmp      r8, r0                   ; 023A52E4 000058e1
	beq      .loc_023A57BC            ; 023A52E8 3301000a
	add      r0, r1, #0x300           ; 023A52EC 030c81e2
	ldrh     r0, [r0, #0x4c]          ; 023A52F0 bc04d0e1
	cmp      r0, #0x40                ; 023A52F4 400050e3
	bne      .loc_023A5790            ; 023A52F8 2401001a
	ldrh     r1, [r8, #0x20]          ; 023A52FC b012d8e1
	ldr      r0, [pc, #0x4c4]         ; 023A5300 c4049fe5
	cmp      r1, r0                   ; 023A5304 000051e1
	bhi      .loc_023A5790            ; 023A5308 2001008a
	ldrh     r4, [r8, #0x24]          ; 023A530C b442d8e1
	add      r0, sp, #0x14            ; 023A5310 14008de2
	tst      r4, #0x100               ; 023A5314 010c14e3
	beq      .loc_023A5334            ; 023A5318 0500000a
	add      r1, r8, #0x34            ; 023A531C 341088e2
	bl       Sub_0239AF1C             ; 023A5320 fdd6ffeb
	tst      r4, #0x200               ; 023A5324 020c14e3
	bne      .loc_023A5790            ; 023A5328 1801001a
	add      r0, sp, #0x1a            ; 023A532C 1a008de2
	b        .loc_023A5350            ; 023A5330 060000ea
.loc_023A5334:
	add      r1, r8, #0x28            ; 023A5334 281088e2
	bl       Sub_0239AF1C             ; 023A5338 f7d6ffeb
	tst      r4, #0x200               ; 023A533C 020c14e3
	add      r0, sp, #0x1a            ; 023A5340 1a008de2
	beq      .loc_023A5350            ; 023A5344 0100000a
	add      r1, r8, #0x34            ; 023A5348 341088e2
	b        .loc_023A5354            ; 023A534C 000000ea
.loc_023A5350:
	add      r1, r8, #0x2e            ; 023A5350 2e1088e2
.loc_023A5354:
	bl       Sub_0239AF1C             ; 023A5354 f0d6ffeb
	ldrh     r0, [r8, #0x3a]          ; 023A5358 ba03d8e1
	tst      r4, #0x400               ; 023A535C 010b14e3
	strh     r0, [sp, #0x20]          ; 023A5360 b002cde1
	beq      .loc_023A557C            ; 023A5364 8400000a
	ldrh     r0, [r8, #0x3a]          ; 023A5368 ba03d8e1
	lsl      r0, r0, #0x1c            ; 023A536C 000ea0e1
	lsrs     r0, r0, #0x1c            ; 023A5370 200eb0e1
	bne      .loc_023A557C            ; 023A5374 8000001a
	ldr      r0, [r7]                 ; 023A5378 000097e5
	mvn      sl, #0                   ; 023A537C 00a0e0e3
	add      r0, r0, #0xe8            ; 023A5380 e80080e2
	add      r5, r0, #0x400           ; 023A5384 015b80e2
	mov      r4, #0                   ; 023A5388 0040a0e3
	b        .loc_023A5498            ; 023A538C 410000ea
.loc_023A5390:
	mov      r0, #0x18                ; 023A5390 1800a0e3
	mul      r6, r4, r0               ; 023A5394 940006e0
	ldrh     r0, [r5, r6]             ; 023A5398 b60095e1
	add      sb, r5, r6               ; 023A539C 069085e0
	cmp      r0, #0                   ; 023A53A0 000050e3
	beq      .loc_023A5490            ; 023A53A4 3900000a
	add      r1, sp, #0x14            ; 023A53A8 14108de2
	add      r0, sb, #4               ; 023A53AC 040089e2
	bl       Sub_0239B2AC             ; 023A53B0 bdd7ffeb
	cmp      r0, #0                   ; 023A53B4 000050e3
	beq      .loc_023A5494            ; 023A53B8 3500000a
	add      r1, sp, #0x1a            ; 023A53BC 1a108de2
	add      r0, sb, #0xa             ; 023A53C0 0a0089e2
	bl       Sub_0239B2AC             ; 023A53C4 b8d7ffeb
	cmp      r0, #0                   ; 023A53C8 000050e3
	beq      .loc_023A5494            ; 023A53CC 3000000a
	ldrh     r0, [sp, #0x20]          ; 023A53D0 b002dde1
	ldrh     r1, [sb, #0x10]          ; 023A53D4 b011d9e1
	lsl      r0, r0, #0x10            ; 023A53D8 0008a0e1
	lsr      r2, r0, #0x14            ; 023A53DC 202aa0e1
	lsl      r0, r1, #0x10            ; 023A53E0 0108a0e1
	cmp      r2, r0, lsr #20          ; 023A53E4 200a52e1
	bne      .loc_023A5494            ; 023A53E8 2900001a
	ldrh     r0, [r8, #0x18]          ; 023A53EC b801d8e1
	lsl      r1, r1, #0x1c            ; 023A53F0 011ea0e1
	and      r2, r0, #0xf0            ; 023A53F4 f02000e2
	asr      r0, r2, #3               ; 023A53F8 c201a0e1
	add      r0, r2, r0, lsr #28      ; 023A53FC 200e82e0
	asr      r4, r0, #4               ; 023A5400 4042a0e1
	subs     r0, r4, r1, lsr #28      ; 023A5404 210e54e0
	beq      .loc_023A5790            ; 023A5408 e000000a
	tst      r0, #0x80000000          ; 023A540C 020110e3
	bne      .loc_023A5790            ; 023A5410 de00001a
	mov      r0, sb                   ; 023A5414 0900a0e1
	ldr      r5, [r0, #0x14]          ; 023A5418 145090e5
	ldrh     r0, [r8, #0x20]          ; 023A541C b002d8e1
	ldrh     r3, [r5, #0x20]          ; 023A5420 b032d5e1
	sub      r0, r0, r3               ; 023A5424 030040e0
	subs     r6, r0, #0x18            ; 023A5428 186050e2
	beq      .loc_023A5790            ; 023A542C d700000a
	tst      r6, #0x80000000          ; 023A5430 020116e3
	bne      .loc_023A5790            ; 023A5434 d500001a
	add      r0, r8, #0x3c            ; 023A5438 3c0088e2
	add      r1, r5, #0x3c            ; 023A543C 3c1085e2
	mov      r2, r6                   ; 023A5440 0620a0e1
	add      r0, r0, r3               ; 023A5444 030080e0
	add      r1, r1, r3               ; 023A5448 031081e0
	bl       #0x33ae620               ; 023A544C 732440eb
	ldrh     r1, [r5, #0x20]          ; 023A5450 b012d5e1
	lsl      r0, r6, #0x10            ; 023A5454 0608a0e1
	add      r0, r1, r0, lsr #16      ; 023A5458 200881e0
	strh     r0, [r5, #0x20]          ; 023A545C b002c5e1
	ldrh     r1, [sb, #0x10]          ; 023A5460 b011d9e1
	lsl      r0, r4, #0x10            ; 023A5464 0408a0e1
	lsr      r0, r0, #0x10            ; 023A5468 2008a0e1
	bic      r1, r1, #0xf             ; 023A546C 0f10c1e3
	and      r0, r0, #0xf             ; 023A5470 0f0000e2
	orr      r0, r1, r0               ; 023A5474 000081e1
	strh     r0, [sb, #0x10]          ; 023A5478 b001c9e1
	ldr      r1, [r7]                 ; 023A547C 001097e5
	ldr      r0, [r1, #0x564]         ; 023A5480 640591e5
	add      r0, r0, r4               ; 023A5484 040080e0
	str      r0, [r1, #0x564]         ; 023A5488 640581e5
	b        .loc_023A5790            ; 023A548C bf0000ea
.loc_023A5490:
	mov      sl, r4                   ; 023A5490 04a0a0e1
.loc_023A5494:
	add      r4, r4, #1               ; 023A5494 014084e2
.loc_023A5498:
	cmp      r4, #3                   ; 023A5498 030054e3
	blo      .loc_023A5390            ; 023A549C bbffff3a
	ldr      r0, [sp, #0x10]          ; 023A54A0 10009de5
	cmp      sl, r0                   ; 023A54A4 00005ae1
	beq      .loc_023A5790            ; 023A54A8 b800000a
	ldr      r0, [r7]                 ; 023A54AC 000097e5
	ldr      r1, [pc, #0x318]         ; 023A54B0 18139fe5
	add      r0, r0, #0x188           ; 023A54B4 620f80e2
	bl       #0x33a86c8               ; 023A54B8 820c40eb
	movs     r4, r0                   ; 023A54BC 0040b0e1
	beq      .loc_023A5570            ; 023A54C0 2a00000a
	mov      r0, #0x18                ; 023A54C4 1800a0e3
	mul      r6, sl, r0               ; 023A54C8 9a0006e0
	add      sb, r5, r6               ; 023A54CC 069085e0
	add      r0, sp, #0x14            ; 023A54D0 14008de2
	add      r1, sb, #4               ; 023A54D4 041089e2
	mov      r2, #0x10                ; 023A54D8 1020a0e3
	bl       #0x33ae620               ; 023A54DC 4f2440eb
	mov      r0, #5                   ; 023A54E0 0500a0e3
	strh     r0, [r5, r6]             ; 023A54E4 b60085e1
	mov      r0, sb                   ; 023A54E8 0900a0e1
	str      r4, [r0, #0x14]          ; 023A54EC 144080e5
	ldrh     r2, [r8, #0x20]          ; 023A54F0 b022d8e1
	add      r0, r8, #0x18            ; 023A54F4 180088e2
	add      r1, r4, #0x18            ; 023A54F8 181084e2
	add      r2, r2, #0xc             ; 023A54FC 0c2082e2
	bl       #0x33ae620               ; 023A5500 462440eb
	ldr      r0, [r7]                 ; 023A5504 000097e5
	ldr      r0, [r0, #0x30c]         ; 023A5508 0c0390e5
	bl       #0x33ae518               ; 023A550C 012440eb
	ldrh     r1, [r4, #0x18]          ; 023A5510 b811d4e1
	ldrh     r0, [sb, #0x10]          ; 023A5514 b001d9e1
	and      r1, r1, #0xf0            ; 023A5518 f01001e2
	bic      r3, r0, #0xf             ; 023A551C 0f30c0e3
	asr      r0, r1, #3               ; 023A5520 c101a0e1
	add      r0, r1, r0, lsr #28      ; 023A5524 200e81e0
	asr      r1, r0, #4               ; 023A5528 4012a0e1
	lsl      r2, r1, #0x10            ; 023A552C 0128a0e1
	lsr      r2, r2, #0x10            ; 023A5530 2228a0e1
	and      r2, r2, #0xf             ; 023A5534 0f2002e2
	orr      r2, r3, r2               ; 023A5538 022083e1
	strh     r2, [sb, #0x10]          ; 023A553C b021c9e1
	ldr      r3, [r7]                 ; 023A5540 003097e5
	ldr      r2, [r3, #0x564]         ; 023A5544 642593e5
	add      r0, r2, r0, asr #4       ; 023A5548 400282e0
	str      r0, [r3, #0x564]         ; 023A554C 640583e5
	ldrh     r0, [r8, #0x20]          ; 023A5550 b002d8e1
	sub      r0, r0, #0x18            ; 023A5554 180040e2
	strh     r0, [r4, #0x20]          ; 023A5558 b002c4e1
	ldrh     r0, [r4, #0x20]          ; 023A555C b002d4e1
	bl       #0x33ab638               ; 023A5560 341840eb
	mov      r1, sb                   ; 023A5564 0910a0e1
	strh     r0, [r1, #2]             ; 023A5568 b200c1e1
	b        .loc_023A5790            ; 023A556C 870000ea
.loc_023A5570:
	mov      r0, #4                   ; 023A5570 0400a0e3
	bl       Sub_0239BE6C             ; 023A5574 3cdaffeb
	b        .loc_023A5790            ; 023A5578 840000ea
.loc_023A557C:
	ldr      r6, [r7]                 ; 023A557C 006097e5
	ldrh     r1, [r8, #0x20]          ; 023A5580 b012d8e1
	add      r0, r6, #0xe8            ; 023A5584 e80086e2
	sub      r1, r1, #0x18            ; 023A5588 181041e2
	strh     r1, [r8, #0x20]          ; 023A558C b012c8e1
	add      r4, r0, #0x400           ; 023A5590 014b80e2
	mov      sl, #0                   ; 023A5594 00a0a0e3
	b        .loc_023A563C            ; 023A5598 270000ea
.loc_023A559C:
	mov      r0, #0x18                ; 023A559C 1800a0e3
	mul      r0, sl, r0               ; 023A55A0 9a0000e0
	str      r0, [sp]                 ; 023A55A4 00008de5
	add      r5, r4, r0               ; 023A55A8 005084e0
	ldrh     r0, [r4, r0]             ; 023A55AC b00094e1
	cmp      r0, #0                   ; 023A55B0 000050e3
	beq      .loc_023A5638            ; 023A55B4 1f00000a
	add      r0, r5, #4               ; 023A55B8 040085e2
	add      r1, sp, #0x14            ; 023A55BC 14108de2
	bl       Sub_0239B2AC             ; 023A55C0 39d7ffeb
	cmp      r0, #0                   ; 023A55C4 000050e3
	beq      .loc_023A5638            ; 023A55C8 1a00000a
	add      r0, r5, #0xa             ; 023A55CC 0a0085e2
	add      r1, sp, #0x1a            ; 023A55D0 1a108de2
	bl       Sub_0239B2AC             ; 023A55D4 34d7ffeb
	cmp      r0, #0                   ; 023A55D8 000050e3
	beq      .loc_023A5638            ; 023A55DC 1500000a
	ldrh     r0, [r5, #0x10]          ; 023A55E0 b001d5e1
	ldrh     r2, [sp, #0x20]          ; 023A55E4 b022dde1
	lsl      r0, r0, #0x10            ; 023A55E8 0008a0e1
	lsl      r1, r2, #0x10            ; 023A55EC 0218a0e1
	lsr      r1, r1, #0x14            ; 023A55F0 211aa0e1
	cmp      r1, r0, lsr #20          ; 023A55F4 200a51e1
	bne      .loc_023A5638            ; 023A55F8 0e00001a
	ldr      r0, [sp]                 ; 023A55FC 00009de5
	add      r1, r4, r0               ; 023A5600 001084e0
	ldrh     r0, [r1, #0x10]          ; 023A5604 b001d1e1
	sub      fp, r0, r2               ; 023A5608 02b040e0
	tst      fp, #0x80000000          ; 023A560C 02011be3
	bne      .loc_023A5790            ; 023A5610 5e00001a
	ldrh     r0, [r1, #2]             ; 023A5614 b200d1e1
	ldrh     r1, [r8, #0x20]          ; 023A5618 b012d8e1
	mul      r0, fp, r0               ; 023A561C 9b0000e0
	str      r0, [sp, #8]             ; 023A5620 08008de5
	subs     sb, r1, r0               ; 023A5624 009051e0
	beq      .loc_023A5790            ; 023A5628 5800000a
	tst      sb, #0x80000000          ; 023A562C 020119e3
	beq      .loc_023A5644            ; 023A5630 0300000a
	b        .loc_023A5790            ; 023A5634 550000ea
.loc_023A5638:
	add      sl, sl, #1               ; 023A5638 01a08ae2
.loc_023A563C:
	cmp      sl, #3                   ; 023A563C 03005ae3
	blo      .loc_023A559C            ; 023A5640 d5ffff3a
.loc_023A5644:
	cmp      sl, #3                   ; 023A5644 03005ae3
	beq      .loc_023A5790            ; 023A5648 5000000a
	mov      r0, #0x18                ; 023A564C 1800a0e3
	mul      r5, sl, r0               ; 023A5650 9a0005e0
	add      r0, r4, r5               ; 023A5654 050084e0
	ldr      r0, [r0, #0x14]          ; 023A5658 140090e5
	ldr      r2, [pc, #0x170]         ; 023A565C 70219fe5
	add      sl, r0, #0x10            ; 023A5660 10a080e2
	ldrh     r1, [sl, #0x10]          ; 023A5664 b011dae1
	add      r0, r1, sb               ; 023A5668 090081e0
	str      r0, [sp, #4]             ; 023A566C 04008de5
	cmp      r0, r2                   ; 023A5670 020050e1
	bls      .loc_023A5690            ; 023A5674 0500009a
	add      r0, r6, #0x188           ; 023A5678 620f86e2
	sub      r1, sl, #0x10            ; 023A567C 10104ae2
	bl       #0x33a8760               ; 023A5680 360c40eb
	mov      r0, #0                   ; 023A5684 0000a0e3
	strh     r0, [r4, r5]             ; 023A5688 b50084e1
	b        .loc_023A5790            ; 023A568C 3f0000ea
.loc_023A5690:
	ldr      r0, [sp, #8]             ; 023A5690 08009de5
	add      r2, r8, #0x3c            ; 023A5694 3c2088e2
	add      r0, r2, r0               ; 023A5698 000082e0
	add      r2, sl, #0x2c            ; 023A569C 2c208ae2
	add      r1, r2, r1               ; 023A56A0 011082e0
	add      r2, sb, #1               ; 023A56A4 012089e2
	bl       #0x33ae620               ; 023A56A8 dc2340eb
	ldr      r0, [sp, #4]             ; 023A56AC 04009de5
	add      r1, r4, r5               ; 023A56B0 051084e0
	strh     r0, [sl, #0x10]          ; 023A56B4 b001cae1
	ldrh     r2, [r8, #0x18]          ; 023A56B8 b821d8e1
	ldrh     r0, [r1, #0x10]          ; 023A56BC b001d1e1
	and      r3, r2, #0xf0            ; 023A56C0 f03002e2
	asr      r2, r3, #3               ; 023A56C4 c321a0e1
	add      r2, r3, r2, lsr #28      ; 023A56C8 222e83e0
	rsb      r3, fp, r2, asr #4       ; 023A56CC 42326be0
	lsl      r3, r3, #0x10            ; 023A56D0 0338a0e1
	lsl      r4, r0, #0x1c            ; 023A56D4 004ea0e1
	lsr      r3, r3, #0x10            ; 023A56D8 2338a0e1
	add      r3, r3, r4, lsr #28      ; 023A56DC 243e83e0
	lsl      r3, r3, #0x10            ; 023A56E0 0338a0e1
	lsr      r3, r3, #0x10            ; 023A56E4 2338a0e1
	bic      r4, r0, #0xf             ; 023A56E8 0f40c0e3
	and      r0, r3, #0xf             ; 023A56EC 0f0003e2
	orr      r0, r4, r0               ; 023A56F0 000084e1
	strh     r0, [r1, #0x10]          ; 023A56F4 b001c1e1
	ldr      r3, [r7]                 ; 023A56F8 003097e5
	ldr      r0, [r3, #0x564]         ; 023A56FC 640593e5
	add      r0, r0, r2, asr #4       ; 023A5700 420280e0
	str      r0, [r3, #0x564]         ; 023A5704 640583e5
	ldrh     r0, [r8, #0x18]          ; 023A5708 b801d8e1
	tst      r0, #0x100               ; 023A570C 010c10e3
	bne      .loc_023A5790            ; 023A5710 1e00001a
	mov      r0, #0                   ; 023A5714 0000a0e3
	strh     r0, [r1]                 ; 023A5718 b000c1e1
	ldrh     r0, [sl, #8]             ; 023A571C b800dae1
	bic      r0, r0, #0xf0            ; 023A5720 f000c0e3
	add      r0, r0, #0x10            ; 023A5724 100080e2
	strh     r0, [sl, #8]             ; 023A5728 b800cae1
	ldrh     r0, [sl, #0x10]          ; 023A572C b001dae1
	add      r0, r0, #0x18            ; 023A5730 180080e2
	strh     r0, [sl, #0x10]          ; 023A5734 b001cae1
	ldrh     r0, [sl, #8]             ; 023A5738 b800dae1
	ands     r0, r0, #0xf             ; 023A573C 0f0010e2
	beq      .loc_023A576C            ; 023A5740 0900000a
	cmp      r0, #8                   ; 023A5744 080050e3
	add      r0, r6, #0x188           ; 023A5748 620f86e2
	bne      .loc_023A5788            ; 023A574C 0d00001a
	add      r1, r6, #0x1c4           ; 023A5750 711f86e2
	sub      r2, sl, #0x10            ; 023A5754 10204ae2
	bl       #0x33a87e0               ; 023A5758 200c40eb
	mov      r0, #2                   ; 023A575C 0200a0e3
	mov      r1, #6                   ; 023A5760 0610a0e3
.loc_023A5764:
	bl       #0x33a83f4               ; 023A5764 220b40eb
	b        .loc_023A5790            ; 023A5768 080000ea
.loc_023A576C:
	add      r0, r6, #0x188           ; 023A576C 620f86e2
	add      r1, r6, #0x1dc           ; 023A5770 771f86e2
	sub      r2, sl, #0x10            ; 023A5774 10204ae2
	bl       #0x33a87e0               ; 023A5778 180c40eb
	mov      r0, #1                   ; 023A577C 0100a0e3
	mov      r1, #7                   ; 023A5780 0710a0e3
	b        .loc_023A5764            ; 023A5784 f6ffffea
.loc_023A5788:
	sub      r1, sl, #0x10            ; 023A5788 10104ae2
	bl       #0x33a8760               ; 023A578C f30b40eb
.loc_023A5790:
	ldr      r0, [sp, #0xc]           ; 023A5790 0c009de5
	mov      r1, r8                   ; 023A5794 0810a0e1
	add      r0, r0, #0x6c            ; 023A5798 6c0080e2
	bl       #0x33a8760               ; 023A579C ef0b40eb
	ldr      r0, [sp, #0xc]           ; 023A57A0 0c009de5
	ldrh     r0, [r0, #0x74]          ; 023A57A4 b407d0e1
	cmp      r0, #0                   ; 023A57A8 000050e3
	beq      .loc_023A57BC            ; 023A57AC 0200000a
	mov      r0, #2                   ; 023A57B0 0200a0e3
	mov      r1, #9                   ; 023A57B4 0910a0e3
	bl       #0x33a83f4               ; 023A57B8 0d0b40eb
.loc_023A57BC:
	add      sp, sp, #0x24            ; 023A57BC 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A57C0 f04fbde8
	bx       lr                       ; 023A57C4 1eff2fe1
	.word    0x0380FFF4          ; 023A57C8
	.word    0x000005FC          ; 023A57CC
	.word    0x00000622          ; 023A57D0
	.word    0x000005E4          ; 023A57D4


Memcpy_023A57D8::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x023A57D8, 0x6C bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 023A57D8 f8402de9
	ldr      r4, [pc, #0x5c]          ; 023A57DC 5c409fe5
	mov      r6, #0                   ; 023A57E0 0060a0e3
	ldr      r0, [r4]                 ; 023A57E4 000094e5
	mov      r7, #0x18                ; 023A57E8 1870a0e3
	add      r0, r0, #0xe8            ; 023A57EC e80080e2
	add      r5, r0, #0x400           ; 023A57F0 015b80e2
.loc_023A57F4:
	mul      r1, r6, r7               ; 023A57F4 960701e0
	ldrh     r0, [r5, r1]             ; 023A57F8 b10095e1
	add      r1, r5, r1               ; 023A57FC 011085e0
	cmp      r0, #0                   ; 023A5800 000050e3
	beq      .loc_023A582C            ; 023A5804 0800000a
	sub      r0, r0, #1               ; 023A5808 010040e2
	strh     r0, [r1]                 ; 023A580C b000c1e1
	ldrh     r0, [r1]                 ; 023A5810 b000d1e1
	cmp      r0, #0                   ; 023A5814 000050e3
	bne      .loc_023A582C            ; 023A5818 0300001a
	ldr      r0, [r4]                 ; 023A581C 000094e5
	ldr      r1, [r1, #0x14]          ; 023A5820 141091e5
	add      r0, r0, #0x188           ; 023A5824 620f80e2
	bl       #0x33a8760               ; 023A5828 cc0b40eb
.loc_023A582C:
	add      r6, r6, #1               ; 023A582C 016086e2
	cmp      r6, #3                   ; 023A5830 030056e3
	blo      .loc_023A57F4            ; 023A5834 eeffff3a
	pop      {r3, r4, r5, r6, r7, lr} ; 023A5838 f840bde8
	bx       lr                       ; 023A583C 1eff2fe1
	.word    0x0380FFF4          ; 023A5840


Sub_023A5844::
; Uses multiply instructions
; Contains a loop
; arm at 0x023A5844, 0x144 bytes
; calls: WifiRamRead8, Sub_0239B2AC, Sub_0239AF1C, WifiRamWrite8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A5844 f84f2de9
	ldr      r3, [pc, #0x134]         ; 023A5848 34319fe5
	mov      sb, r2                   ; 023A584C 0290a0e1
	ldr      r2, [r3]                 ; 023A5850 002093e5
	mov      fp, r0                   ; 023A5854 00b0a0e1
	add      r0, sb, #1               ; 023A5858 010089e2
	mov      sl, r1                   ; 023A585C 01a0a0e1
	add      r4, r2, #0x23c           ; 023A5860 8f4f82e2
	bl       WifiRamRead8             ; 023A5864 b8d8ffeb
	cmp      r0, #0x20                ; 023A5868 200050e3
	bhi      .loc_023A597C            ; 023A586C 4200008a
	mov      r6, #4                   ; 023A5870 0460a0e3
	mov      r7, r6                   ; 023A5874 0670a0e1
	mov      r8, #0x400               ; 023A5878 018ba0e3
	mov      r5, #0                   ; 023A587C 0050a0e3
	b        .loc_023A58C4            ; 023A5880 0f0000ea
.loc_023A5884:
	ldrh     r0, [r4]                 ; 023A5884 b000d4e1
	cmp      r0, #0                   ; 023A5888 000050e3
	beq      .loc_023A58B8            ; 023A588C 0900000a
	add      r0, r4, #6               ; 023A5890 060084e2
	add      r1, sl, #0x24            ; 023A5894 24108ae2
	bl       Sub_0239B2AC             ; 023A5898 83d6ffeb
	cmp      r0, #0                   ; 023A589C 000050e3
	bne      .loc_023A58E4            ; 023A58A0 0f00001a
	ldrh     r0, [r4, #0x30]          ; 023A58A4 b003d4e1
	cmp      r0, r8                   ; 023A58A8 080050e1
	movlo    r8, r0                   ; 023A58AC 0080a031
	movlo    r7, r5                   ; 023A58B0 0570a031
	b        .loc_023A58BC            ; 023A58B4 000000ea
.loc_023A58B8:
	mov      r6, r5                   ; 023A58B8 0560a0e1
.loc_023A58BC:
	add      r5, r5, #1               ; 023A58BC 015085e2
	add      r4, r4, #0x32            ; 023A58C0 324084e2
.loc_023A58C4:
	cmp      r5, #4                   ; 023A58C4 040055e3
	blo      .loc_023A5884            ; 023A58C8 edffff3a
	cmp      r6, #4                   ; 023A58CC 040056e3
	movne    r5, r6                   ; 023A58D0 0650a011
	bne      .loc_023A58E4            ; 023A58D4 0200001a
	cmp      r7, #4                   ; 023A58D8 040057e3
	beq      .loc_023A597C            ; 023A58DC 2600000a
	mov      r5, r7                   ; 023A58E0 0750a0e1
.loc_023A58E4:
	ldr      r0, [pc, #0x98]          ; 023A58E4 98009fe5
	mov      r2, #0x32                ; 023A58E8 3220a0e3
	mul      r4, r5, r2               ; 023A58EC 950204e0
	ldr      r0, [r0]                 ; 023A58F0 000090e5
	mov      r6, #0                   ; 023A58F4 0060a0e3
	add      r5, r0, #0x23c           ; 023A58F8 8f5f80e2
	add      r7, r5, r4               ; 023A58FC 047085e0
	mov      r0, r6                   ; 023A5900 0600a0e1
	mov      r1, r7                   ; 023A5904 0710a0e1
	bl       #0x33ae608               ; 023A5908 3e2340eb
	mov      r0, #0x400               ; 023A590C 010ba0e3
	strh     r0, [r7, #0x30]          ; 023A5910 b003c7e1
	ldrh     r1, [sl, #0x12]          ; 023A5914 b211dae1
	add      r0, r7, #6               ; 023A5918 060087e2
	and      r1, r1, #0xff            ; 023A591C ff1001e2
	strh     r1, [r5, r4]             ; 023A5920 b41085e1
	strh     fp, [r7, #2]             ; 023A5924 b2b0c7e1
	add      r1, sl, #0x24            ; 023A5928 24108ae2
	bl       Sub_0239AF1C             ; 023A592C 7ad5ffeb
	add      r0, sb, #1               ; 023A5930 010089e2
	bl       WifiRamRead8             ; 023A5934 84d8ffeb
	strh     r0, [r7, #0xc]           ; 023A5938 bc00c7e1
	add      r5, sb, #2               ; 023A593C 025089e2
	add      r4, r7, #0xe             ; 023A5940 0e4087e2
	b        .loc_023A5960            ; 023A5944 050000ea
.loc_023A5948:
	add      r0, r5, r6               ; 023A5948 060085e0
	bl       WifiRamRead8             ; 023A594C 7ed8ffeb
	mov      r1, r0                   ; 023A5950 0010a0e1
	add      r0, r4, r6               ; 023A5954 060084e0
	bl       WifiRamWrite8            ; 023A5958 70d8ffeb
	add      r6, r6, #1               ; 023A595C 016086e2
.loc_023A5960:
	ldrh     r0, [r7, #0xc]           ; 023A5960 bc00d7e1
	cmp      r6, r0                   ; 023A5964 000056e1
	blo      .loc_023A5948            ; 023A5968 f6ffff3a
	ldrh     r0, [sl, #0x34]          ; 023A596C b403dae1
	strh     r0, [r7, #0x2e]          ; 023A5970 be02c7e1
	ldrh     r0, [sl, #0x36]          ; 023A5974 b603dae1
	strh     r0, [r7, #4]             ; 023A5978 b400c7e1
.loc_023A597C:
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A597C f84fbde8
	bx       lr                       ; 023A5980 1eff2fe1
	.word    0x0380FFF4          ; 023A5984


Sub_023A5988::
; Leaf function (calls nothing)
; arm at 0x023A5988, 0x24 bytes
; called from 0 known site(s)
	.arm
	ldr      r1, [pc, #0x14]          ; 023A5988 14109fe5
	ldr      ip, [pc, #0x14]          ; 023A598C 14c09fe5
	ldr      r1, [r1]                 ; 023A5990 001091e5
	mov      r0, #0                   ; 023A5994 0000a0e3
	mov      r2, #0xc8                ; 023A5998 c820a0e3
	add      r1, r1, #0x23c           ; 023A599C 8f1f81e2
	bx       ip                       ; 023A59A0 1cff2fe1
	.word    0x0380FFF4          ; 023A59A4
	.word    0x037FE738          ; 023A59A8


Memcpy_023A59AC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x023A59AC, 0x48 bytes, class: memcpy
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x3c]          ; 023A59AC 3c009fe5
	mov      r3, #0                   ; 023A59B0 0030a0e3
	ldr      r0, [r0]                 ; 023A59B4 000090e5
	add      r2, r0, #0x23c           ; 023A59B8 8f2f80e2
	mov      r0, r3                   ; 023A59BC 0300a0e1
.loc_023A59C0:
	ldrh     r1, [r2, #0x30]          ; 023A59C0 b013d2e1
	cmp      r1, #0                   ; 023A59C4 000051e3
	beq      .loc_023A59E0            ; 023A59C8 0400000a
	sub      r1, r1, #1               ; 023A59CC 011041e2
	strh     r1, [r2, #0x30]          ; 023A59D0 b013c2e1
	ldrh     r1, [r2, #0x30]          ; 023A59D4 b013d2e1
	cmp      r1, #0                   ; 023A59D8 000051e3
	strheq   r0, [r2]                 ; 023A59DC b000c201
.loc_023A59E0:
	add      r3, r3, #1               ; 023A59E0 013083e2
	cmp      r3, #4                   ; 023A59E4 040053e3
	blo      .loc_023A59C0            ; 023A59E8 f4ffff3a
	bx       lr                       ; 023A59EC 1eff2fe1
	.word    0x0380FFF4          ; 023A59F0


Sub_023A59F4::
; Contains a loop
; arm at 0x023A59F4, 0xA4 bytes
; calls: WifiRamRead8, Sub_0239BBEC
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 023A59F4 f8402de9
	ldr      r1, [pc, #0x90]          ; 023A59F8 90109fe5
	mov      r4, r0                   ; 023A59FC 0040a0e1
	ldr      r0, [r1]                 ; 023A5A00 000091e5
	ldr      r1, [r0, #0x318]         ; 023A5A04 181390e5
	ldrh     r6, [r1, #2]             ; 023A5A08 b260d1e1
	cmp      r6, #0xa4                ; 023A5A0C a40056e3
	blo      .loc_023A5A20            ; 023A5A10 0200003a
	ldr      r0, [pc, #0x78]          ; 023A5A14 78009fe5
	cmp      r6, r0                   ; 023A5A18 000056e1
	bls      .loc_023A5A28            ; 023A5A1C 0100009a
.loc_023A5A20:
	mov      r0, #2                   ; 023A5A20 0200a0e3
	b        .loc_023A5A88            ; 023A5A24 170000ea
.loc_023A5A28:
	add      r7, r1, #2               ; 023A5A28 027081e2
	mov      r5, #0                   ; 023A5A2C 0050a0e3
	b        .loc_023A5A58            ; 023A5A30 080000ea
.loc_023A5A34:
	mov      r0, r7                   ; 023A5A34 0700a0e1
	bl       WifiRamRead8             ; 023A5A38 43d8ffeb
	lsl      r1, r5, #0x10            ; 023A5A3C 0518a0e1
	and      r0, r0, #0xff            ; 023A5A40 ff0000e2
	lsr      r1, r1, #0x10            ; 023A5A44 2118a0e1
	add      r7, r7, #1               ; 023A5A48 017087e2
	bl       Sub_0239BBEC             ; 023A5A4C 66d8ffeb
	mov      r5, r0                   ; 023A5A50 0050a0e1
	sub      r6, r6, #1               ; 023A5A54 016046e2
.loc_023A5A58:
	cmp      r6, #0                   ; 023A5A58 000056e3
	bne      .loc_023A5A34            ; 023A5A5C f4ffff1a
	ldr      r0, [pc, #0x28]          ; 023A5A60 28009fe5
	cmp      r4, #0                   ; 023A5A64 000054e3
	ldr      r0, [r0]                 ; 023A5A68 000090e5
	ldr      r0, [r0, #0x318]         ; 023A5A6C 180390e5
	ldrh     r1, [r0]                 ; 023A5A70 b010d0e1
	orrne    r0, r1, r5, lsl #16      ; 023A5A74 05088111
	strne    r0, [r4]                 ; 023A5A78 00008415
	mov      r0, #1                   ; 023A5A7C 0100a0e3
	cmp      r5, r1                   ; 023A5A80 010055e1
	moveq    r0, #0                   ; 023A5A84 0000a003
.loc_023A5A88:
	pop      {r3, r4, r5, r6, r7, lr} ; 023A5A88 f840bde8
	bx       lr                       ; 023A5A8C 1eff2fe1
	.word    0x0380FFF4          ; 023A5A90
	.word    0x000001D6          ; 023A5A94


Memcpy_023A5A98::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x023A5A98, 0x38 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r2, r3, r4, lr}         ; 023A5A98 1c402de9
	add      r4, sp, #0               ; 023A5A9C 00408de2
.loc_023A5AA0:
	mov      r0, r4                   ; 023A5AA0 0400a0e1
	bl       #0x33b3da4               ; 023A5AA4 be3840eb
	ldr      r0, [sp]                 ; 023A5AA8 00009de5
	tst      r0, #0x20                ; 023A5AAC 200010e3
	beq      .loc_023A5ABC            ; 023A5AB0 0100000a
	bl       #0x33b4468               ; 023A5AB4 6b3a40eb
	b        .loc_023A5AA0            ; 023A5AB8 f8ffffea
.loc_023A5ABC:
	ldr      r0, [sp]                 ; 023A5ABC 00009de5
	tst      r0, #1                   ; 023A5AC0 010010e3
	bne      .loc_023A5AA0            ; 023A5AC4 f5ffff1a
	pop      {r2, r3, r4, lr}         ; 023A5AC8 1c40bde8
	bx       lr                       ; 023A5ACC 1eff2fe1


Sub_023A5AD0::
; Contains a loop
; arm at 0x023A5AD0, 0x60 bytes
; calls: WifiRamRead8, WifiRamWrite8
; called from 7 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 023A5AD0 70402de9
	ldr      r3, [pc, #0x50]          ; 023A5AD4 50309fe5
	mov      r6, r1                   ; 023A5AD8 0160a0e1
	ldr      r1, [r3]                 ; 023A5ADC 001093e5
	mov      r5, r2                   ; 023A5AE0 0250a0e1
	ldr      r1, [r1, #0x318]         ; 023A5AE4 181391e5
	cmp      r1, #0                   ; 023A5AE8 000051e3
	beq      .loc_023A5B24            ; 023A5AEC 0c00000a
	add      r0, r1, r0               ; 023A5AF0 000081e0
	sub      r4, r0, #0x2a            ; 023A5AF4 2a4040e2
	b        .loc_023A5B1C            ; 023A5AF8 070000ea
.loc_023A5AFC:
	mov      r0, r4                   ; 023A5AFC 0400a0e1
	bl       WifiRamRead8             ; 023A5B00 11d8ffeb
	mov      r1, r0                   ; 023A5B04 0010a0e1
	mov      r0, r5                   ; 023A5B08 0500a0e1
	add      r4, r4, #1               ; 023A5B0C 014084e2
	bl       WifiRamWrite8            ; 023A5B10 02d8ffeb
	add      r5, r5, #1               ; 023A5B14 015085e2
	sub      r6, r6, #1               ; 023A5B18 016046e2
.loc_023A5B1C:
	cmp      r6, #0                   ; 023A5B1C 000056e3
	bne      .loc_023A5AFC            ; 023A5B20 f5ffff1a
.loc_023A5B24:
	pop      {r4, r5, r6, lr}         ; 023A5B24 7040bde8
	bx       lr                       ; 023A5B28 1eff2fe1
	.word    0x0380FFF4          ; 023A5B2C


Sub_023A5B30::
; General logic (not yet identified)
; arm at 0x023A5B30, 0x4C bytes
; calls: Memcpy_023A5A98
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 023A5B30 f8402de9
	ldr      r4, [pc, #0x3c]          ; 023A5B34 3c409fe5
	mov      r7, r0                   ; 023A5B38 0070a0e1
	ldr      r0, [r4]                 ; 023A5B3C 000094e5
	mov      r6, r1                   ; 023A5B40 0160a0e1
	ldr      r0, [r0, #0x314]         ; 023A5B44 140390e5
	mov      r5, r2                   ; 023A5B48 0250a0e1
	bl       #0x33b2b30               ; 023A5B4C f73340eb
	bl       Memcpy_023A5A98          ; 023A5B50 d0ffffeb
	mov      r0, r7                   ; 023A5B54 0700a0e1
	mov      r1, r6                   ; 023A5B58 0610a0e1
	mov      r2, r5                   ; 023A5B5C 0520a0e1
	bl       #0x33b3e0c               ; 023A5B60 a93840eb
	ldr      r0, [r4]                 ; 023A5B64 000094e5
	ldr      r0, [r0, #0x314]         ; 023A5B68 140390e5
	bl       #0x33b2b94               ; 023A5B6C 083440eb
	pop      {r3, r4, r5, r6, r7, lr} ; 023A5B70 f840bde8
	bx       lr                       ; 023A5B74 1eff2fe1
	.word    0x0380FFF4          ; 023A5B78


Sub_023A5B7C::
; General logic (not yet identified)
; arm at 0x023A5B7C, 0xD8 bytes
; calls: Memcpy_023A5A98
; called from 1 known site(s)
	.arm
	push     {r2, r3, r4, r5, r6, lr} ; 023A5B7C 7c402de9
	ldr      r5, [pc, #0xc8]          ; 023A5B80 c8509fe5
	ldr      r0, [r5]                 ; 023A5B84 000095e5
	ldr      r0, [r0, #0x314]         ; 023A5B88 140390e5
	bl       #0x33b2b30               ; 023A5B8C e73340eb
	bl       Memcpy_023A5A98          ; 023A5B90 c0ffffeb
	mov      r4, #0                   ; 023A5B94 0040a0e3
	mov      r6, #2                   ; 023A5B98 0260a0e3
	str      r4, [sp]                 ; 023A5B9C 00408de5
	add      r2, sp, #0               ; 023A5BA0 00208de2
	mov      r1, r6                   ; 023A5BA4 0610a0e1
	mov      r0, #0x2c                ; 023A5BA8 2c00a0e3
	bl       #0x33b3e0c               ; 023A5BAC 963840eb
	ldr      r0, [r5]                 ; 023A5BB0 000095e5
	ldr      r0, [r0, #0x314]         ; 023A5BB4 140390e5
	bl       #0x33b2b94               ; 023A5BB8 f53340eb
	ldr      r1, [sp]                 ; 023A5BBC 00109de5
	cmp      r1, #0xa4                ; 023A5BC0 a40051e3
	blo      .loc_023A5BD4            ; 023A5BC4 0200003a
	add      r0, r6, #0x1d4           ; 023A5BC8 750f86e2
	cmp      r1, r0                   ; 023A5BCC 000051e1
	bls      .loc_023A5BDC            ; 023A5BD0 0100009a
.loc_023A5BD4:
	mov      r0, #0                   ; 023A5BD4 0000a0e3
	b        .loc_023A5C48            ; 023A5BD8 1a0000ea
.loc_023A5BDC:
	add      r1, r1, #2               ; 023A5BDC 021081e2
	str      r1, [sp]                 ; 023A5BE0 00108de5
	ldr      r0, [r5]                 ; 023A5BE4 000095e5
	add      r0, r0, #0x188           ; 023A5BE8 620f80e2
	bl       #0x33a86c8               ; 023A5BEC b50a40eb
	ldr      r1, [r5]                 ; 023A5BF0 001095e5
	str      r0, [r1, #0x318]         ; 023A5BF4 180381e5
	ldr      r1, [r5]                 ; 023A5BF8 001095e5
	ldr      r0, [r1, #0x318]         ; 023A5BFC 180391e5
	cmp      r0, #0                   ; 023A5C00 000050e3
	moveq    r0, r4                   ; 023A5C04 0400a001
	beq      .loc_023A5C48            ; 023A5C08 0e00000a
	add      r0, r0, #0xc             ; 023A5C0C 0c0080e2
	str      r0, [r1, #0x318]         ; 023A5C10 180381e5
	ldr      r0, [r5]                 ; 023A5C14 000095e5
	ldr      r0, [r0, #0x314]         ; 023A5C18 140390e5
	bl       #0x33b2b30               ; 023A5C1C c33340eb
	bl       Memcpy_023A5A98          ; 023A5C20 9cffffeb
	ldr      r0, [r5]                 ; 023A5C24 000095e5
	ldr      r1, [sp]                 ; 023A5C28 00109de5
	ldr      r2, [r0, #0x318]         ; 023A5C2C 182390e5
	mov      r0, #0x2a                ; 023A5C30 2a00a0e3
	bl       #0x33b3e0c               ; 023A5C34 743840eb
	ldr      r0, [r5]                 ; 023A5C38 000095e5
	ldr      r0, [r0, #0x314]         ; 023A5C3C 140390e5
	bl       #0x33b2b94               ; 023A5C40 d33340eb
	mov      r0, #1                   ; 023A5C44 0100a0e3
.loc_023A5C48:
	pop      {r2, r3, r4, r5, r6, lr} ; 023A5C48 7c40bde8
	bx       lr                       ; 023A5C4C 1eff2fe1
	.word    0x0380FFF4          ; 023A5C50

