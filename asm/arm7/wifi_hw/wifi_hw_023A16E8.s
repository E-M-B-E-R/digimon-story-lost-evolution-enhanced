; wifi_hw/wifi_hw_023A16E8.s  0x023A16E8-0x023A3170  (wifi_hw)
; WiFi hardware access. Categories are heuristic.

	.text


WifiHw_023A16E8::
; Accesses hardware: WiFi hardware
; arm at 0x023A16E8, 0x10C bytes, class: wifi_hw
; calls: WifiHw_0239C920, Sub_023A11E4, Sub_023A0C48, Sub_023A0C80, WifiHw_0239CF94
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 023A16E8 f8402de9
	ldr      r2, [pc, #0xf8]          ; 023A16EC f8209fe5
	mov      r6, r0                   ; 023A16F0 0060a0e1
	ldr      r2, [r2]                 ; 023A16F4 002092e5
	mov      r5, r1                   ; 023A16F8 0150a0e1
	ldr      r1, [r2, #0x554]         ; 023A16FC 541592e5
	add      r4, r2, #0x17c           ; 023A1700 5f4f82e2
	add      r1, r1, #1               ; 023A1704 011081e2
	str      r1, [r2, #0x554]         ; 023A1708 541582e5
	ldrh     r1, [r6, #0x14]          ; 023A170C b411d6e1
	mov      r7, #0                   ; 023A1710 0070a0e3
	lsl      r1, r1, #0x1c            ; 023A1714 011ea0e1
	lsrs     r1, r1, #0x1e            ; 023A1718 211fb0e1
	bne      .loc_023A1744            ; 023A171C 0800001a
	bl       WifiHw_0239C920          ; 023A1720 7eecffeb
	add      r0, r4, #0x30            ; 023A1724 300084e2
	add      r1, r4, #0x24            ; 023A1728 241084e2
	sub      r2, r6, #0x10            ; 023A172C 102046e2
	bl       #0x33a87e0               ; 023A1730 2a1c40eb
	mov      r0, r6                   ; 023A1734 0600a0e1
	mov      r1, r7                   ; 023A1738 0710a0e1
	bl       Sub_023A11E4             ; 023A173C a8feffeb
	b        .loc_023A1750            ; 023A1740 020000ea
.loc_023A1744:
	add      r0, r4, #0x30            ; 023A1744 300084e2
	sub      r1, r6, #0x10            ; 023A1748 101046e2
	bl       Sub_023A0C48             ; 023A174C 3dfdffeb
.loc_023A1750:
	ldr      r1, [pc, #0x94]          ; 023A1750 94109fe5
	ldr      r0, [r1]                 ; 023A1754 000091e5
	add      r0, r0, #0x400           ; 023A1758 010b80e2
	strh     r7, [r0, #0x54]          ; 023A175C b475c0e1
	ldr      r0, [r1]                 ; 023A1760 000091e5
	ldr      r0, [r0, #0x45c]         ; 023A1764 5c0490e5
	ldrh     r0, [r0, #0xc]           ; 023A1768 bc00d0e1
	lsl      r0, r0, #0x12            ; 023A176C 0009a0e1
	lsrs     r0, r0, #0x1f            ; 023A1770 a00fb0e1
	bne      .loc_023A17BC            ; 023A1774 1000001a
	; HW: WiFi hardware
	ldr      r1, [pc, #0x70]          ; 023A1778 70109fe5
	mov      r0, #8                   ; 023A177C 0800a0e3
	; HW: WiFi hardware
	strh     r0, [r1]                 ; 023A1780 b000c1e1
	mov      r0, #5                   ; 023A1784 0500a0e3
	; HW: WiFi hardware
	strh     r0, [r1, #2]             ; 023A1788 b200c1e1
	cmp      r5, #0                   ; 023A178C 000055e3
	beq      .loc_023A17BC            ; 023A1790 0900000a
	ldrh     r0, [r4, #0x2c]          ; 023A1794 bc02d4e1
	cmp      r0, #0                   ; 023A1798 000050e3
	beq      .loc_023A17A8            ; 023A179C 0100000a
	mov      r0, #1                   ; 023A17A0 0100a0e3
	bl       Sub_023A0C80             ; 023A17A4 35fdffeb
.loc_023A17A8:
	ldrh     r0, [r4, #0x20]          ; 023A17A8 b002d4e1
	cmp      r0, #0                   ; 023A17AC 000050e3
	beq      .loc_023A17BC            ; 023A17B0 0100000a
	mov      r0, #0                   ; 023A17B4 0000a0e3
	bl       Sub_023A0C80             ; 023A17B8 30fdffeb
.loc_023A17BC:
	ldrh     r0, [r4, #0x38]          ; 023A17BC b803d4e1
	cmp      r0, #0                   ; 023A17C0 000050e3
	beq      .loc_023A17DC            ; 023A17C4 0400000a
	cmp      r5, #0                   ; 023A17C8 000055e3
	beq      .loc_023A17E4            ; 023A17CC 0400000a
	mov      r0, #2                   ; 023A17D0 0200a0e3
	bl       Sub_023A0C80             ; 023A17D4 29fdffeb
	b        .loc_023A17E4            ; 023A17D8 010000ea
.loc_023A17DC:
	mov      r0, #0                   ; 023A17DC 0000a0e3
	bl       WifiHw_0239CF94          ; 023A17E0 ebedffeb
.loc_023A17E4:
	pop      {r3, r4, r5, r6, r7, lr} ; 023A17E4 f840bde8
	bx       lr                       ; 023A17E8 1eff2fe1
	.word    0x0380FFF4          ; 023A17EC
	; HW: WiFi hardware
	.word    0x048080AC          ; 023A17F0


WifiHw_023A17F4::
; Leaf function (calls nothing)
; arm at 0x023A17F4, 0x48 bytes, class: wifi_hw
; called from 1 known site(s)
	.arm
	ldr      r2, [r0, #8]             ; 023A17F4 082090e5
	ldr      r1, [pc, #0x38]          ; 023A17F8 38109fe5
	ldrh     r3, [r2, #4]             ; 023A17FC b430d2e1
	ldr      r2, [r1]                 ; 023A1800 002091e5
	ands     r3, r3, #0xff            ; 023A1804 ff3013e2
	ldreq    r1, [r2, #0x5ac]         ; 023A1808 ac159205
	addeq    r1, r1, #1               ; 023A180C 01108102
	streq    r1, [r2, #0x5ac]         ; 023A1810 ac158205
	ldrne    r1, [r2, #0x5a8]         ; 023A1814 a8159215
	addne    r1, r1, r3               ; 023A1818 03108110
	strne    r1, [r2, #0x5a8]         ; 023A181C a8158215
	ldrh     r2, [r0, #4]             ; 023A1820 b420d0e1
	mov      r1, #0                   ; 023A1824 0010a0e3
	add      r2, r2, #1               ; 023A1828 012082e2
	strh     r2, [r0, #4]             ; 023A182C b420c0e1
	strh     r1, [r0]                 ; 023A1830 b010c0e1
	bx       lr                       ; 023A1834 1eff2fe1
	.word    0x0380FFF4          ; 023A1838


WifiHw_023A183C::
; Accesses hardware: WiFi hardware
; arm at 0x023A183C, 0x70 bytes, class: wifi_hw
; calls: WifiHw_0239AEF8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 023A183C 38402de9
	ldr      r5, [pc, #0x5c]          ; 023A1840 5c509fe5
	mov      r0, #0x1000000           ; 023A1844 0104a0e3
	ldr      r1, [r5]                 ; 023A1848 001095e5
	add      r1, r1, #0x2c            ; 023A184C 2c1081e2
	add      r4, r1, #0x400           ; 023A1850 014b81e2
	bl       #0x33abc84               ; 023A1854 0a2940eb
	ldr      r1, [r5]                 ; 023A1858 001095e5
	mov      r5, r0                   ; 023A185C 0050a0e1
	add      r0, r1, #0x300           ; 023A1860 030c81e2
	ldrh     r0, [r0, #0x3a]          ; 023A1864 ba03d0e1
	lsl      r0, r0, #0x18            ; 023A1868 000ca0e1
	lsrs     r0, r0, #0x1f            ; 023A186C a00fb0e1
	bne      .loc_023A187C            ; 023A1870 0100001a
	mov      r0, #0                   ; 023A1874 0000a0e3
	bl       WifiHw_0239AEF8          ; 023A1878 9ee5ffeb
.loc_023A187C:
	; HW: WiFi hardware
	ldr      r0, [pc, #0x24]          ; 023A187C 24009fe5
	mov      r1, #0xc0                ; 023A1880 c010a0e3
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 023A1884 b010c0e1
	mov      r1, #0                   ; 023A1888 0010a0e3
	strh     r1, [r4, #0x50]          ; 023A188C b015c4e1
	mov      r0, r5                   ; 023A1890 0500a0e1
	strh     r1, [r4, #0x64]          ; 023A1894 b416c4e1
	bl       #0x33abc4c               ; 023A1898 eb2840eb
	pop      {r3, r4, r5, lr}         ; 023A189C 3840bde8
	bx       lr                       ; 023A18A0 1eff2fe1
	.word    0x0380FFF4          ; 023A18A4
	; HW: WiFi hardware
	.word    0x048080B4          ; 023A18A8


WifiHw_023A18AC::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x023A18AC, 0x54 bytes, class: wifi_hw
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 023A18AC 10402de9
	ldr      r1, [pc, #0x40]          ; 023A18B0 40109fe5
	mov      r0, #0x1000000           ; 023A18B4 0104a0e3
	ldr      r1, [r1]                 ; 023A18B8 001091e5
	add      r1, r1, #0x2c            ; 023A18BC 2c1081e2
	add      r4, r1, #0x400           ; 023A18C0 014b81e2
	bl       #0x33abc84               ; 023A18C4 ee2840eb
	; HW: WiFi hardware
	ldr      r1, [pc, #0x2c]          ; 023A18C8 2c109fe5
	mov      r2, #2                   ; 023A18CC 0220a0e3
	; HW: WiFi hardware
	strh     r2, [r1]                 ; 023A18D0 b020c1e1
	ldrh     r1, [r4, #0x3c]          ; 023A18D4 bc13d4e1
	mov      r4, r0                   ; 023A18D8 0040a0e1
	cmp      r1, #0                   ; 023A18DC 000051e3
	beq      .loc_023A18E8            ; 023A18E0 0000000a
	bl       #0x33aaa44               ; 023A18E4 562440eb
.loc_023A18E8:
	mov      r0, r4                   ; 023A18E8 0400a0e1
	bl       #0x33abc4c               ; 023A18EC d62840eb
	pop      {r4, lr}                 ; 023A18F0 1040bde8
	bx       lr                       ; 023A18F4 1eff2fe1
	.word    0x0380FFF4          ; 023A18F8
	; HW: WiFi hardware
	.word    0x048080B4          ; 023A18FC


WifiHw_023A1900::
; Accesses hardware: WiFi hardware
; arm at 0x023A1900, 0xA4 bytes, class: wifi_hw
; calls: WifiHw_023A19A4, WifiHw_023A1D14
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 023A1900 70402de9
	ldr      r5, [pc, #0x90]          ; 023A1904 90509fe5
	mov      r0, #0x1000000           ; 023A1908 0104a0e3
	ldr      r1, [r5]                 ; 023A190C 001095e5
	mov      r6, #1                   ; 023A1910 0160a0e3
	add      r1, r1, #0x2c            ; 023A1914 2c1081e2
	add      r4, r1, #0x400           ; 023A1918 014b81e2
	bl       #0x33abc84               ; 023A191C d82840eb
	ldr      r1, [r5]                 ; 023A1920 001095e5
	mov      r5, r0                   ; 023A1924 0050a0e1
	add      r0, r1, #0x300           ; 023A1928 030c81e2
	ldrh     r0, [r0, #0x50]          ; 023A192C b005d0e1
	cmp      r0, #1                   ; 023A1930 010050e3
	; HW: WiFi hardware
	ldr      r0, [pc, #0x64]          ; 023A1934 64009fe5
	bne      .loc_023A1968            ; 023A1938 0a00001a
	mov      r1, #9                   ; 023A193C 0910a0e3
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 023A1940 b010c0e1
	ldrh     r0, [r4, #0x28]          ; 023A1944 b802d4e1
	cmp      r0, #0                   ; 023A1948 000050e3
	beq      .loc_023A1958            ; 023A194C 0100000a
	mov      r0, #2                   ; 023A1950 0200a0e3
	bl       WifiHw_023A19A4          ; 023A1954 120000eb
.loc_023A1958:
	mov      r0, #2                   ; 023A1958 0200a0e3
	mov      r1, #1                   ; 023A195C 0110a0e3
	bl       WifiHw_023A1D14          ; 023A1960 eb0000eb
	b        .loc_023A196C            ; 023A1964 000000ea
.loc_023A1968:
	strh     r6, [r0]                 ; 023A1968 b060c0e1
.loc_023A196C:
	ldrh     r0, [r4]                 ; 023A196C b000d4e1
	cmp      r0, #0                   ; 023A1970 000050e3
	beq      .loc_023A1980            ; 023A1974 0100000a
	mov      r0, #0                   ; 023A1978 0000a0e3
	bl       WifiHw_023A19A4          ; 023A197C 080000eb
.loc_023A1980:
	mov      r0, #0                   ; 023A1980 0000a0e3
	mov      r1, #1                   ; 023A1984 0110a0e3
	bl       WifiHw_023A1D14          ; 023A1988 e10000eb
	mov      r0, r5                   ; 023A198C 0500a0e1
	bl       #0x33abc4c               ; 023A1990 ad2840eb
	pop      {r4, r5, r6, lr}         ; 023A1994 7040bde8
	bx       lr                       ; 023A1998 1eff2fe1
	.word    0x0380FFF4          ; 023A199C
	; HW: WiFi hardware
	.word    0x048080B4          ; 023A19A0


WifiHw_023A19A4::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x023A19A4, 0x64 bytes, class: wifi_hw
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 023A19A4 08402de9
	ldr      r2, [pc, #0x54]          ; 023A19A8 54209fe5
	mov      r1, #0x14                ; 023A19AC 1410a0e3
	ldr      r2, [r2]                 ; 023A19B0 002092e5
	mul      r1, r0, r1               ; 023A19B4 900101e0
	add      r0, r2, #0x2c            ; 023A19B8 2c0082e2
	add      r2, r0, #0x400           ; 023A19BC 012b80e2
	ldrh     r0, [r2, r1]             ; 023A19C0 b10092e1
	add      r2, r2, r1               ; 023A19C4 012082e0
	cmp      r0, #0                   ; 023A19C8 000050e3
	beq      .loc_023A19FC            ; 023A19CC 0a00000a
	ldr      r0, [r2, #8]             ; 023A19D0 080092e5
	ldrh     r1, [r0]                 ; 023A19D4 b010d0e1
	ldr      r0, [r2, #0xc]           ; 023A19D8 0c0092e5
	cmp      r1, #0                   ; 023A19DC 000051e3
	moveq    r1, #2                   ; 023A19E0 0210a003
	strh     r1, [r0, #8]             ; 023A19E4 b810c0e1
	ldr      r0, [r2, #0xc]           ; 023A19E8 0c0092e5
	ldr      r2, [r2, #0x10]          ; 023A19EC 102092e5
	mov      r1, #0                   ; 023A19F0 0010a0e3
	mov      lr, pc                   ; 023A19F4 0fe0a0e1
	bx       r2                       ; 023A19F8 12ff2fe1
.loc_023A19FC:
	pop      {r3, lr}                 ; 023A19FC 0840bde8
	bx       lr                       ; 023A1A00 1eff2fe1
	.word    0x0380FFF4          ; 023A1A04


WifiHw_023A1A08::
; Accesses hardware: WiFi hardware
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x023A1A08, 0x8C bytes, class: wifi_hw
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 023A1A08 f8402de9
	ldr      r1, [pc, #0x74]          ; 023A1A0C 74109fe5
	mov      r7, r0                   ; 023A1A10 0070a0e1
	mov      r0, #0x14                ; 023A1A14 1400a0e3
	ldr      r1, [r1]                 ; 023A1A18 001091e5
	mul      r4, r7, r0               ; 023A1A1C 970004e0
	add      r0, r1, #0x2c            ; 023A1A20 2c0081e2
	add      r5, r0, #0x400           ; 023A1A24 015b80e2
	mov      r0, #0x1000000           ; 023A1A28 0104a0e3
	add      r6, r5, r4               ; 023A1A2C 046085e0
	bl       #0x33abc84               ; 023A1A30 932840eb
	ldr      r1, [pc, #0x50]          ; 023A1A34 50109fe5
	lsl      r2, r7, #1               ; 023A1A38 8720a0e1
	ldrh     r2, [r1, r2]             ; 023A1A3C b22091e1
	; HW: WiFi hardware
	ldr      r1, [pc, #0x48]          ; 023A1A40 48109fe5
	; HW: WiFi hardware
	strh     r2, [r1]                 ; 023A1A44 b020c1e1
	ldrh     r1, [r5, r4]             ; 023A1A48 b41095e1
	cmp      r1, #0                   ; 023A1A4C 000051e3
	beq      .loc_023A1A7C            ; 023A1A50 0900000a
	ldr      r2, [r6, #0xc]           ; 023A1A54 0c2096e5
	ldrh     r1, [r2, #0x14]          ; 023A1A58 b411d2e1
	tst      r1, #0x4000              ; 023A1A5C 010911e3
	ldreq    r1, [r6, #8]             ; 023A1A60 08109605
	ldrheq   r1, [r1, #4]             ; 023A1A64 b410d101
	strheq   r1, [r2, #0xc]           ; 023A1A68 bc10c201
	ldr      r2, [r6, #8]             ; 023A1A6C 082096e5
	ldr      r1, [r6, #0xc]           ; 023A1A70 0c1096e5
	ldrh     r2, [r2, #0x22]          ; 023A1A74 b222d2e1
	strh     r2, [r1, #0x2a]          ; 023A1A78 ba22c1e1
.loc_023A1A7C:
	bl       #0x33abc4c               ; 023A1A7C 722840eb
	pop      {r3, r4, r5, r6, r7, lr} ; 023A1A80 f840bde8
	bx       lr                       ; 023A1A84 1eff2fe1
	.word    0x0380FFF4          ; 023A1A88
	.word    0x027F6480          ; 023A1A8C
	; HW: WiFi hardware
	.word    0x048080B4          ; 023A1A90


WifiHw_023A1A94::
; Uses multiply instructions
; Contains a loop
; arm at 0x023A1A94, 0xF8 bytes, class: wifi_hw
; calls: Sub_0239CEC4, WifiHw_0239C9AC, WifiHw_0239C920, Sub_023A0C48
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A1A94 f84f2de9
	mov      fp, r0                   ; 023A1A98 00b0a0e1
	mov      r7, #0                   ; 023A1A9C 0070a0e3
	bl       Sub_0239CEC4             ; 023A1AA0 07edffeb
	cmp      r0, #0                   ; 023A1AA4 000050e3
	beq      .loc_023A1B80            ; 023A1AA8 3400000a
	mov      r8, r7                   ; 023A1AAC 0780a0e1
.loc_023A1AB0:
	ldr      r0, [pc, #0xd0]          ; 023A1AB0 d0009fe5
	mov      r1, #0xc                 ; 023A1AB4 0c10a0e3
	ldr      r2, [r0]                 ; 023A1AB8 002090e5
	mul      sl, r8, r1               ; 023A1ABC 98010ae0
	sub      r0, r1, #0xd             ; 023A1AC0 0d0041e2
	add      r1, r2, sl               ; 023A1AC4 0a1082e0
	ldr      r5, [r1, #0x194]         ; 023A1AC8 945191e5
	cmp      r5, r0                   ; 023A1ACC 000055e1
	beq      .loc_023A1B74            ; 023A1AD0 2700000a
	mov      r0, #0x14                ; 023A1AD4 1400a0e3
	mul      sb, r8, r0               ; 023A1AD8 980009e0
	mvn      r4, #0                   ; 023A1ADC 0040e0e3
.loc_023A1AE0:
	mov      r0, r5                   ; 023A1AE0 0500a0e1
	bl       #0x33a88d8               ; 023A1AE4 7b1b40eb
	add      r6, r5, #0x10            ; 023A1AE8 106085e2
	ldrh     r1, [r6, #2]             ; 023A1AEC b210d6e1
	str      r0, [sp]                 ; 023A1AF0 00008de5
	cmp      r1, fp                   ; 023A1AF4 0b0051e1
	bne      .loc_023A1B64            ; 023A1AF8 1900001a
	cmp      r8, #1                   ; 023A1AFC 010058e3
	ldrne    r0, [pc, #0x80]          ; 023A1B00 80009f15
	ldrne    r0, [r0]                 ; 023A1B04 00009015
	addne    r0, sb, r0               ; 023A1B08 00008910
	ldrne    r0, [r0, #0x438]         ; 023A1B0C 38049015
	cmpne    r6, r0                   ; 023A1B10 00005611
	bne      .loc_023A1B34            ; 023A1B14 0600001a
	mov      r0, r6                   ; 023A1B18 0600a0e1
	bl       WifiHw_0239C9AC          ; 023A1B1C a2ebffeb
	mov      r1, #0                   ; 023A1B20 0010a0e3
	mov      r0, r6                   ; 023A1B24 0600a0e1
	strh     r1, [r6, #2]             ; 023A1B28 b210c6e1
	bl       WifiHw_0239C920          ; 023A1B2C 7bebffeb
	b        .loc_023A1B64            ; 023A1B30 0b0000ea
.loc_023A1B34:
	mov      r0, #2                   ; 023A1B34 0200a0e3
	strh     r0, [r6, #8]             ; 023A1B38 b800c6e1
	mov      r0, r6                   ; 023A1B3C 0600a0e1
	bl       WifiHw_0239C9AC          ; 023A1B40 99ebffeb
	ldr      r0, [pc, #0x3c]          ; 023A1B44 3c009fe5
	mov      r1, r5                   ; 023A1B48 0510a0e1
	ldr      r0, [r0]                 ; 023A1B4C 000090e5
	add      r0, r0, #0x194           ; 023A1B50 650f80e2
	add      r0, r0, sl               ; 023A1B54 0a0080e0
	bl       Sub_023A0C48             ; 023A1B58 3afcffeb
	cmp      r7, #0                   ; 023A1B5C 000057e3
	moveq    r7, #1                   ; 023A1B60 0170a003
.loc_023A1B64:
	ldr      r5, [sp]                 ; 023A1B64 00509de5
	mov      r0, r5                   ; 023A1B68 0500a0e1
	cmp      r0, r4                   ; 023A1B6C 040050e1
	bne      .loc_023A1AE0            ; 023A1B70 daffff1a
.loc_023A1B74:
	add      r8, r8, #1               ; 023A1B74 018088e2
	cmp      r8, #3                   ; 023A1B78 030058e3
	blo      .loc_023A1AB0            ; 023A1B7C cbffff3a
.loc_023A1B80:
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A1B80 f84fbde8
	bx       lr                       ; 023A1B84 1eff2fe1
	.word    0x0380FFF4          ; 023A1B88


WifiHw_023A1B8C::
; Contains a loop
; arm at 0x023A1B8C, 0xB0 bytes, class: wifi_hw
; calls: WifiHw_023A1A94, Sub_0239C6DC, Sub_0239CDB8, WifiHw_0239CA18, WifiHw_023A183C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 023A1B8C 38402de9
	ldr      r4, [pc, #0xa0]          ; 023A1B90 a0409fe5
	ldrh     r1, [r0]                 ; 023A1B94 b010d0e1
	ldr      r2, [r4]                 ; 023A1B98 002094e5
	tst      r1, #1                   ; 023A1B9C 010011e3
	beq      .loc_023A1BE0            ; 023A1BA0 0e00000a
	add      r0, r2, #0x300           ; 023A1BA4 030c82e2
	ldrh     r0, [r0, #0x22]          ; 023A1BA8 b202d0e1
	mov      r5, #1                   ; 023A1BAC 0150a0e3
	cmp      r0, #1                   ; 023A1BB0 010050e3
	bls      .loc_023A1C30            ; 023A1BB4 1d00009a
	b        .loc_023A1BC8            ; 023A1BB8 020000ea
.loc_023A1BBC:
	mov      r0, r5                   ; 023A1BBC 0500a0e1
	bl       WifiHw_023A1A94          ; 023A1BC0 b3ffffeb
	add      r5, r5, #1               ; 023A1BC4 015085e2
.loc_023A1BC8:
	ldr      r0, [r4]                 ; 023A1BC8 000094e5
	add      r0, r0, #0x300           ; 023A1BCC 030c80e2
	ldrh     r0, [r0, #0x22]          ; 023A1BD0 b202d0e1
	cmp      r5, r0                   ; 023A1BD4 000055e1
	blo      .loc_023A1BBC            ; 023A1BD8 f7ffff3a
	b        .loc_023A1C30            ; 023A1BDC 130000ea
.loc_023A1BE0:
	bl       Sub_0239C6DC             ; 023A1BE0 bdeaffeb
	mov      r4, r0                   ; 023A1BE4 0040a0e1
	cmp      r4, #0xff                ; 023A1BE8 ff0054e3
	beq      .loc_023A1BF4            ; 023A1BEC 0000000a
	bl       WifiHw_023A1A94          ; 023A1BF0 a7ffffeb
.loc_023A1BF4:
	ldr      r0, [pc, #0x3c]          ; 023A1BF4 3c009fe5
	ldr      r0, [r0]                 ; 023A1BF8 000090e5
	add      r0, r0, #0x300           ; 023A1BFC 030c80e2
	ldrh     r0, [r0, #0x2e]          ; 023A1C00 be02d0e1
	cmp      r0, #1                   ; 023A1C04 010050e3
	bne      .loc_023A1C30            ; 023A1C08 0800001a
	mov      r0, r4                   ; 023A1C0C 0400a0e1
	bl       Sub_0239CDB8             ; 023A1C10 68ecffeb
	cmp      r0, #0x40                ; 023A1C14 400050e3
	bne      .loc_023A1C30            ; 023A1C18 0400001a
	lsl      r0, r4, #0x10            ; 023A1C1C 0408a0e1
	lsr      r0, r0, #0x10            ; 023A1C20 2008a0e1
	mov      r1, #0x20                ; 023A1C24 2010a0e3
	bl       WifiHw_0239CA18          ; 023A1C28 7aebffeb
	bl       WifiHw_023A183C          ; 023A1C2C 02ffffeb
.loc_023A1C30:
	pop      {r3, r4, r5, lr}         ; 023A1C30 3840bde8
	bx       lr                       ; 023A1C34 1eff2fe1
	.word    0x0380FFF4          ; 023A1C38


WifiHw_023A1C3C::
; General logic (not yet identified)
; arm at 0x023A1C3C, 0xD8 bytes, class: wifi_hw
; calls: WifiHw_023A1D14
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 023A1C3C f8402de9
	ldr      r4, [pc, #0xc8]          ; 023A1C40 c8409fe5
	mov      r6, #1                   ; 023A1C44 0160a0e3
	ldr      r2, [r4]                 ; 023A1C48 002094e5
	mov      r7, #0                   ; 023A1C4C 0070a0e3
	add      r0, r2, #0x300           ; 023A1C50 030c82e2
	ldrh     r1, [r0, #0x50]          ; 023A1C54 b015d0e1
	add      r0, r2, #0x2c            ; 023A1C58 2c0082e2
	cmp      r1, #1                   ; 023A1C5C 010051e3
	add      r5, r0, #0x400           ; 023A1C60 015b80e2
	beq      .loc_023A1C78            ; 023A1C64 0300000a
	cmp      r1, #2                   ; 023A1C68 020051e3
	cmpne    r1, #3                   ; 023A1C6C 03005113
	beq      .loc_023A1CCC            ; 023A1C70 1500000a
	b        .loc_023A1CE4            ; 023A1C74 1a0000ea
.loc_023A1C78:
	mov      r0, r7                   ; 023A1C78 0700a0e1
	mov      r1, r6                   ; 023A1C7C 0610a0e1
	bl       WifiHw_023A1D14          ; 023A1C80 230000eb
	mov      r0, r6                   ; 023A1C84 0600a0e1
	mov      r1, r7                   ; 023A1C88 0710a0e1
	bl       WifiHw_023A1D14          ; 023A1C8C 200000eb
	mov      r1, r6                   ; 023A1C90 0610a0e1
	mov      r0, #2                   ; 023A1C94 0200a0e3
	bl       WifiHw_023A1D14          ; 023A1C98 1d0000eb
	ldrh     r0, [r5, #0x3c]          ; 023A1C9C bc03d5e1
	cmp      r0, #0                   ; 023A1CA0 000050e3
	beq      .loc_023A1D08            ; 023A1CA4 1700000a
	strh     r7, [r5, #0x3c]          ; 023A1CA8 bc73c5e1
	ldrh     r0, [r5, #0x3e]          ; 023A1CAC be03d5e1
	sub      r0, r0, #1               ; 023A1CB0 010040e2
	strh     r0, [r5, #0x3e]          ; 023A1CB4 be03c5e1
	ldr      r0, [r4]                 ; 023A1CB8 000094e5
	ldr      r1, [r5, #0x90]          ; 023A1CBC 901095e5
	add      r0, r0, #0x188           ; 023A1CC0 620f80e2
	bl       #0x33a8760               ; 023A1CC4 a51a40eb
	b        .loc_023A1D08            ; 023A1CC8 0e0000ea
.loc_023A1CCC:
	mov      r0, r7                   ; 023A1CCC 0700a0e1
	mov      r1, r6                   ; 023A1CD0 0610a0e1
	bl       WifiHw_023A1D14          ; 023A1CD4 0e0000eb
	mov      r0, r6                   ; 023A1CD8 0600a0e1
	mov      r1, r7                   ; 023A1CDC 0710a0e1
	b        .loc_023A1CF8            ; 023A1CE0 040000ea
.loc_023A1CE4:
	mov      r0, r7                   ; 023A1CE4 0700a0e1
	mov      r1, r7                   ; 023A1CE8 0710a0e1
	bl       WifiHw_023A1D14          ; 023A1CEC 080000eb
	mov      r1, r7                   ; 023A1CF0 0710a0e1
	mov      r0, r6                   ; 023A1CF4 0600a0e1
.loc_023A1CF8:
	bl       WifiHw_023A1D14          ; 023A1CF8 050000eb
	mov      r1, r7                   ; 023A1CFC 0710a0e1
	mov      r0, #2                   ; 023A1D00 0200a0e3
	bl       WifiHw_023A1D14          ; 023A1D04 020000eb
.loc_023A1D08:
	pop      {r3, r4, r5, r6, r7, lr} ; 023A1D08 f840bde8
	bx       lr                       ; 023A1D0C 1eff2fe1
	.word    0x0380FFF4          ; 023A1D10


WifiHw_023A1D14::
; Uses multiply instructions
; Contains a loop
; arm at 0x023A1D14, 0x8C bytes, class: wifi_hw
; calls: WifiHw_0239C9AC, Sub_023A0C48
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A1D14 f84f2de9
	ldr      r5, [pc, #0x7c]          ; 023A1D18 7c509fe5
	mov      r2, #0xc                 ; 023A1D1C 0c20a0e3
	mov      sl, r0                   ; 023A1D20 00a0a0e1
	mul      r8, sl, r2               ; 023A1D24 9a0208e0
	ldr      r3, [r5]                 ; 023A1D28 003095e5
	sub      r0, r2, #0xd             ; 023A1D2C 0d0042e2
	add      r2, r3, r8               ; 023A1D30 082083e0
	ldr      r6, [r2, #0x194]         ; 023A1D34 946192e5
	mov      sb, r1                   ; 023A1D38 0190a0e1
	cmp      r6, r0                   ; 023A1D3C 000056e1
	beq      .loc_023A1D94            ; 023A1D40 1300000a
	mov      fp, #2                   ; 023A1D44 02b0a0e3
	mvn      r4, #0                   ; 023A1D48 0040e0e3
.loc_023A1D4C:
	mov      r0, r6                   ; 023A1D4C 0600a0e1
	bl       #0x33a88d8               ; 023A1D50 e01a40eb
	mov      r7, r0                   ; 023A1D54 0070a0e1
	cmp      sl, #2                   ; 023A1D58 02005ae3
	beq      .loc_023A1D68            ; 023A1D5C 0100000a
	add      r0, r6, #0x10            ; 023A1D60 100086e2
	bl       WifiHw_0239C9AC          ; 023A1D64 10ebffeb
.loc_023A1D68:
	strh     fp, [r6, #0x18]          ; 023A1D68 b8b1c6e1
	cmp      sb, #0                   ; 023A1D6C 000059e3
	beq      .loc_023A1D88            ; 023A1D70 0400000a
	ldr      r0, [r5]                 ; 023A1D74 000095e5
	mov      r1, r6                   ; 023A1D78 0610a0e1
	add      r0, r0, #0x194           ; 023A1D7C 650f80e2
	add      r0, r0, r8               ; 023A1D80 080080e0
	bl       Sub_023A0C48             ; 023A1D84 affbffeb
.loc_023A1D88:
	mov      r6, r7                   ; 023A1D88 0760a0e1
	cmp      r7, r4                   ; 023A1D8C 040057e1
	bne      .loc_023A1D4C            ; 023A1D90 edffff1a
.loc_023A1D94:
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A1D94 f84fbde8
	bx       lr                       ; 023A1D98 1eff2fe1
	.word    0x0380FFF4          ; 023A1D9C


WifiHw_023A1DA0::
; General logic (not yet identified)
; arm at 0x023A1DA0, 0x18 bytes, class: wifi_hw
; calls: WifiHw_023A1DB8, Sub_023A0C80
; called from 13 known site(s)
	.arm
	push     {r3, lr}                 ; 023A1DA0 08402de9
	bl       WifiHw_023A1DB8          ; 023A1DA4 030000eb
	mov      r0, #1                   ; 023A1DA8 0100a0e3
	bl       Sub_023A0C80             ; 023A1DAC b3fbffeb
	pop      {r3, lr}                 ; 023A1DB0 0840bde8
	bx       lr                       ; 023A1DB4 1eff2fe1


WifiHw_023A1DB8::
; General logic (not yet identified)
; arm at 0x023A1DB8, 0x74 bytes, class: wifi_hw
; calls: Sub_0239C6DC, WifiHw_0239C920
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 023A1DB8 10402de9
	mov      r4, r0                   ; 023A1DBC 0040a0e1
	add      r0, r4, #0x18            ; 023A1DC0 180084e2
	bl       Sub_0239C6DC             ; 023A1DC4 44eaffeb
	strh     r0, [r4, #2]             ; 023A1DC8 b200c4e1
	ldrh     r0, [r4, #2]             ; 023A1DCC b200d4e1
	ldr      r1, [pc, #0x50]          ; 023A1DD0 50109fe5
	cmp      r0, #0xff                ; 023A1DD4 ff0050e3
	moveq    r0, #0                   ; 023A1DD8 0000a003
	strheq   r0, [r4, #2]             ; 023A1DDC b200c401
	ldrh     r0, [r4, #0x14]          ; 023A1DE0 b401d4e1
	ldr      r1, [r1]                 ; 023A1DE4 001091e5
	tst      r0, #0x4000              ; 023A1DE8 010910e3
	ldr      r0, [r1, #0x3ec]         ; 023A1DEC ec0391e5
	strh     r0, [r4, #4]             ; 023A1DF0 b400c4e1
	ldrhne   r0, [r4, #0x12]          ; 023A1DF4 b201d411
	addne    r0, r0, #8               ; 023A1DF8 08008012
	strhne   r0, [r4, #0x12]          ; 023A1DFC b201c411
	mov      r0, r4                   ; 023A1E00 0400a0e1
	bl       WifiHw_0239C920          ; 023A1E04 c5eaffeb
	ldr      r0, [pc, #0x18]          ; 023A1E08 18009fe5
	sub      r2, r4, #0x10            ; 023A1E0C 102044e2
	ldr      r1, [r0]                 ; 023A1E10 001090e5
	add      r0, r1, #0x188           ; 023A1E14 620f81e2
	add      r1, r1, #0x1a0           ; 023A1E18 1a1e81e2
	bl       #0x33a87e0               ; 023A1E1C 6f1a40eb
	pop      {r4, lr}                 ; 023A1E20 1040bde8
	bx       lr                       ; 023A1E24 1eff2fe1
	.word    0x0380FFF4          ; 023A1E28


WifiHw_023A1E2C::
; Accesses hardware: WiFi hardware
; arm at 0x023A1E2C, 0x90 bytes, class: wifi_hw
; calls: Sub_0239B3B0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 023A1E2C 38402de9
	ldr      r0, [pc, #0x7c]          ; 023A1E30 7c009fe5
	ldr      r2, [r0]                 ; 023A1E34 002090e5
	add      r0, r2, #0x54            ; 023A1E38 540082e2
	add      r4, r0, #0x400           ; 023A1E3C 014b80e2
	ldrh     r1, [r4, #2]             ; 023A1E40 b210d4e1
	add      r0, r2, #0x400           ; 023A1E44 010b82e2
	add      r1, r1, #1               ; 023A1E48 011081e2
	strh     r1, [r4, #2]             ; 023A1E4C b210c4e1
	ldrh     r0, [r0, #0x54]          ; 023A1E50 b405d0e1
	mov      r1, #0                   ; 023A1E54 0010a0e3
	cmp      r0, #0                   ; 023A1E58 000050e3
	ldrne    r0, [r4, #8]             ; 023A1E5C 08009415
	strhne   r1, [r0, #4]             ; 023A1E60 b410c011
	bne      .loc_023A1EAC            ; 023A1E64 1000001a
	mov      r5, #1                   ; 023A1E68 0150a0e3
	strh     r5, [r4]                 ; 023A1E6C b050c4e1
	ldr      r0, [r4, #8]             ; 023A1E70 080094e5
	strh     r1, [r0]                 ; 023A1E74 b010c0e1
	ldr      r0, [r4, #8]             ; 023A1E78 080094e5
	strh     r1, [r0, #4]             ; 023A1E7C b410c0e1
	bl       Sub_0239B3B0             ; 023A1E80 4ae5ffeb
	ldr      r2, [r4, #8]             ; 023A1E84 082094e5
	rsb      r1, r5, #0x4000          ; 023A1E88 011965e2
	strh     r0, [r2, #8]             ; 023A1E8C b800c2e1
	ldr      r0, [r4, #8]             ; 023A1E90 080094e5
	; HW: WiFi hardware
	ldr      r2, [pc, #0x1c]          ; 023A1E94 1c209fe5
	and      r0, r0, r1               ; 023A1E98 010000e0
	lsl      r0, r0, #0xf             ; 023A1E9C 8007a0e1
	lsr      r0, r0, #0x10            ; 023A1EA0 2008a0e1
	orr      r0, r0, #0x8000          ; 023A1EA4 020980e3
	; HW: WiFi hardware
	strh     r0, [r2]                 ; 023A1EA8 b000c2e1
.loc_023A1EAC:
	pop      {r3, r4, r5, lr}         ; 023A1EAC 3840bde8
	bx       lr                       ; 023A1EB0 1eff2fe1
	.word    0x0380FFF4          ; 023A1EB4
	; HW: WiFi hardware
	.word    0x048080A8          ; 023A1EB8


WifiHw_023A1EBC::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x023A1EBC, 0x40 bytes, class: wifi_hw
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x30]          ; 023A1EBC 30009fe5
	mov      r2, #1                   ; 023A1EC0 0120a0e3
	ldr      r3, [r0]                 ; 023A1EC4 003090e5
	rsb      r1, r2, #0x4000          ; 023A1EC8 011962e2
	add      r0, r3, #0x400           ; 023A1ECC 010b83e2
	strh     r2, [r0, #0xa4]          ; 023A1ED0 b42ac0e1
	add      r0, r3, #0xa4            ; 023A1ED4 a40083e2
	ldr      r2, [r0, #0x408]         ; 023A1ED8 082490e5
	; HW: WiFi hardware
	ldr      r0, [pc, #0x14]          ; 023A1EDC 14009fe5
	and      r1, r2, r1               ; 023A1EE0 011002e0
	lsr      r1, r1, #1               ; 023A1EE4 a110a0e1
	orr      r1, r1, #0x8000          ; 023A1EE8 021981e3
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 023A1EEC b010c0e1
	bx       lr                       ; 023A1EF0 1eff2fe1
	.word    0x0380FFF4          ; 023A1EF4
	; HW: WiFi hardware
	.word    0x04808080          ; 023A1EF8


WifiHw_023A1EFC::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x023A1EFC, 0x28 bytes, class: wifi_hw
; called from 0 known site(s)
	.arm
	ldr      r1, [pc, #0x18]          ; 023A1EFC 18109fe5
	; HW: WiFi hardware
	ldr      r0, [pc, #0x18]          ; 023A1F00 18009fe5
	ldr      r2, [r1]                 ; 023A1F04 002091e5
	mov      r1, #0                   ; 023A1F08 0010a0e3
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 023A1F0C b010c0e1
	add      r0, r2, #0x400           ; 023A1F10 010b82e2
	strh     r1, [r0, #0xa4]          ; 023A1F14 b41ac0e1
	bx       lr                       ; 023A1F18 1eff2fe1
	.word    0x0380FFF4          ; 023A1F1C
	; HW: WiFi hardware
	.word    0x04808080          ; 023A1F20


WifiHw_023A1F24::
; Accesses hardware: WiFi hardware
; Contains a loop
; arm at 0x023A1F24, 0x368 bytes, class: wifi_hw
; calls: Sub_0239B3B0, Sub_0239AF6C, WifiRamWrite8, WifiRamRead8, Sub_023A2DC0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A1F24 f84f2de9
	ldr      r0, [pc, #0x344]         ; 023A1F28 44039fe5
	mov      r7, #0                   ; 023A1F2C 0070a0e3
	ldr      r0, [r0]                 ; 023A1F30 000090e5
	mov      fp, r7                   ; 023A1F34 07b0a0e1
	ldr      r8, [r0, #0x4ac]         ; 023A1F38 ac8490e5
	add      r5, r0, #0x31c           ; 023A1F3C c75f80e2
	strh     r7, [r8]                 ; 023A1F40 b070c8e1
	strh     r7, [r8, #2]             ; 023A1F44 b270c8e1
	strh     r7, [r8, #4]             ; 023A1F48 b470c8e1
	strh     r7, [r8, #6]             ; 023A1F4C b670c8e1
	add      r6, r0, #0x344           ; 023A1F50 d16f80e2
	bl       Sub_0239B3B0             ; 023A1F54 15e5ffeb
	strh     r0, [r8, #8]             ; 023A1F58 b800c8e1
	mov      r0, #0x80                ; 023A1F5C 8000a0e3
	strh     r0, [r8, #0xc]           ; 023A1F60 bc00c8e1
	add      r2, r5, #8               ; 023A1F64 082085e2
	ldr      r1, [pc, #0x308]         ; 023A1F68 08139fe5
	strh     r7, [r8, #0xe]           ; 023A1F6C be70c8e1
	add      r0, r8, #0x10            ; 023A1F70 100088e2
	mov      r3, r2                   ; 023A1F74 0230a0e1
	bl       Sub_0239AF6C             ; 023A1F78 fbe3ffeb
	strh     r7, [r8, #0x22]          ; 023A1F7C b272c8e1
	add      sl, r8, #0x24            ; 023A1F80 24a088e2
	str      r7, [r8, #0x24]          ; 023A1F84 247088e5
	str      r7, [sl, #4]             ; 023A1F88 04708ae5
	ldrh     r0, [r6, #0x6e]          ; 023A1F8C be06d6e1
	add      sb, sl, #0xc             ; 023A1F90 0c908ae2
	strh     r0, [sl, #8]             ; 023A1F94 b800cae1
	ldrh     r0, [r6, #0x7c]          ; 023A1F98 bc07d6e1
	strh     r0, [sl, #0xa]           ; 023A1F9C ba00cae1
	ldrh     r0, [r5, #0x1e]          ; 023A1FA0 be01d5e1
	lsl      r0, r0, #0x1f            ; 023A1FA4 800fa0e1
	lsrs     r0, r0, #0x1f            ; 023A1FA8 a00fb0e1
	bne      .loc_023A2020            ; 023A1FAC 1b00001a
	sub      r0, sb, sl               ; 023A1FB0 0a0049e0
	strh     r0, [r6, #0x92]          ; 023A1FB4 b209c6e1
	mov      r0, sb                   ; 023A1FB8 0900a0e1
	mov      r1, r7                   ; 023A1FBC 0710a0e1
	bl       WifiRamWrite8            ; 023A1FC0 d6e6ffeb
	ldrh     r1, [r6, #0x1e]          ; 023A1FC4 be11d6e1
	add      r0, sb, #1               ; 023A1FC8 010089e2
	and      r1, r1, #0xff            ; 023A1FCC ff1001e2
	add      sb, sb, #2               ; 023A1FD0 029089e2
	bl       WifiRamWrite8            ; 023A1FD4 d1e6ffeb
	add      r4, r6, #0x20            ; 023A1FD8 204086e2
	b        .loc_023A1FFC            ; 023A1FDC 060000ea
.loc_023A1FE0:
	add      r0, r4, r7               ; 023A1FE0 070084e0
	bl       WifiRamRead8             ; 023A1FE4 d8e6ffeb
	mov      r1, r0                   ; 023A1FE8 0010a0e1
	mov      r0, sb                   ; 023A1FEC 0900a0e1
	bl       WifiRamWrite8            ; 023A1FF0 cae6ffeb
	add      sb, sb, #1               ; 023A1FF4 019089e2
	add      r7, r7, #1               ; 023A1FF8 017087e2
.loc_023A1FFC:
	ldrh     r0, [r6, #0x1e]          ; 023A1FFC be01d6e1
	cmp      r7, r0                   ; 023A2000 000057e1
	blo      .loc_023A1FE0            ; 023A2004 f5ffff3a
	mvn      r0, #0                   ; 023A2008 0000e0e3
	sub      r0, r0, r7               ; 023A200C 070040e0
	add      r0, sb, r0               ; 023A2010 000089e0
	and      r1, r7, #0xff            ; 023A2014 ff1007e2
	bl       WifiRamWrite8            ; 023A2018 c0e6ffeb
	b        .loc_023A2024            ; 023A201C 000000ea
.loc_023A2020:
	strh     r7, [r6, #0x92]          ; 023A2020 b279c6e1
.loc_023A2024:
	mov      r0, sb                   ; 023A2024 0900a0e1
	bl       Sub_023A2DC0             ; 023A2028 640300eb
	add      sb, sb, r0               ; 023A202C 009089e0
	mov      r0, sb                   ; 023A2030 0900a0e1
	mov      r1, #3                   ; 023A2034 0310a0e3
	bl       WifiRamWrite8            ; 023A2038 b8e6ffeb
	add      r0, sb, #1               ; 023A203C 010089e2
	mov      r1, #1                   ; 023A2040 0110a0e3
	bl       WifiRamWrite8            ; 023A2044 b5e6ffeb
	ldrh     r1, [r6, #0x7a]          ; 023A2048 ba17d6e1
	add      r0, sb, #2               ; 023A204C 020089e2
	and      r1, r1, #0xff            ; 023A2050 ff1001e2
	bl       WifiRamWrite8            ; 023A2054 b1e6ffeb
	add      r0, sb, #3               ; 023A2058 030089e2
	sub      r1, r0, sl               ; 023A205C 0a1040e0
	strh     r1, [r6, #0x94]          ; 023A2060 b419c6e1
	ldrh     r2, [r6, #0x94]          ; 023A2064 b429d6e1
	; HW: WiFi hardware
	ldr      r1, [pc, #0x20c]         ; 023A2068 0c129fe5
	add      r2, r2, #2               ; 023A206C 022082e2
	mov      r4, #5                   ; 023A2070 0540a0e3
	; HW: WiFi hardware
	strh     r2, [r1]                 ; 023A2074 b020c1e1
	mov      r1, r4                   ; 023A2078 0410a0e1
	bl       WifiRamWrite8            ; 023A207C a7e6ffeb
	mov      r1, r4                   ; 023A2080 0410a0e1
	add      r0, sb, #4               ; 023A2084 040089e2
	bl       WifiRamWrite8            ; 023A2088 a4e6ffeb
	add      r0, sb, #5               ; 023A208C 050089e2
	mov      r1, fp                   ; 023A2090 0b10a0e1
	bl       WifiRamWrite8            ; 023A2094 a1e6ffeb
	ldrh     r1, [r6, #0x74]          ; 023A2098 b417d6e1
	add      r0, sb, #6               ; 023A209C 060089e2
	and      r1, r1, #0xff            ; 023A20A0 ff1001e2
	bl       WifiRamWrite8            ; 023A20A4 9de6ffeb
	add      r0, sb, #7               ; 023A20A8 070089e2
	mov      r1, fp                   ; 023A20AC 0b10a0e1
	bl       WifiRamWrite8            ; 023A20B0 9ae6ffeb
	add      r0, sb, #8               ; 023A20B4 080089e2
	mov      r1, fp                   ; 023A20B8 0b10a0e1
	bl       WifiRamWrite8            ; 023A20BC 97e6ffeb
	add      r0, sb, #9               ; 023A20C0 090089e2
	mov      r1, fp                   ; 023A20C4 0b10a0e1
	bl       WifiRamWrite8            ; 023A20C8 94e6ffeb
	add      r0, sb, #0xa             ; 023A20CC 0a0089e2
	sub      r1, r0, sl               ; 023A20D0 0a1040e0
	strh     r1, [r6, #0x96]          ; 023A20D4 b619c6e1
	ldrh     r2, [r6, #0x96]          ; 023A20D8 b629d6e1
	mov      r1, #0xdd                ; 023A20DC dd10a0e3
	and      r2, r2, #1               ; 023A20E0 012002e2
	strh     r2, [r6, #0xa2]          ; 023A20E4 b22ac6e1
	bl       WifiRamWrite8            ; 023A20E8 8ce6ffeb
	ldrh     r1, [r6, #0xa0]          ; 023A20EC b01ad6e1
	add      r0, sb, #0xb             ; 023A20F0 0b0089e2
	add      r1, r1, #8               ; 023A20F4 081081e2
	and      r1, r1, #0xff            ; 023A20F8 ff1001e2
	bl       WifiRamWrite8            ; 023A20FC 87e6ffeb
	add      r0, sb, #0xc             ; 023A2100 0c0089e2
	mov      r1, fp                   ; 023A2104 0b10a0e1
	bl       WifiRamWrite8            ; 023A2108 84e6ffeb
	add      r0, sb, #0xd             ; 023A210C 0d0089e2
	mov      r1, #9                   ; 023A2110 0910a0e3
	bl       WifiRamWrite8            ; 023A2114 81e6ffeb
	add      r0, sb, #0xe             ; 023A2118 0e0089e2
	mov      r1, #0xbf                ; 023A211C bf10a0e3
	bl       WifiRamWrite8            ; 023A2120 7ee6ffeb
	mov      r1, fp                   ; 023A2124 0b10a0e1
	add      r0, sb, #0xf             ; 023A2128 0f0089e2
	bl       WifiRamWrite8            ; 023A212C 7be6ffeb
	ldrh     r0, [r6, #0xe]           ; 023A2130 be00d6e1
	cmp      r0, #1                   ; 023A2134 010050e3
	bne      .loc_023A2160            ; 023A2138 0800001a
	ldrh     r1, [r5, #0x20]          ; 023A213C b012d5e1
	add      r0, sb, #0x10            ; 023A2140 100089e2
	and      r1, r1, #0xff            ; 023A2144 ff1001e2
	bl       WifiRamWrite8            ; 023A2148 74e6ffeb
	ldrh     r1, [r5, #0x20]          ; 023A214C b012d5e1
	add      r0, sb, #0x11            ; 023A2150 110089e2
	asr      r1, r1, #8               ; 023A2154 4114a0e1
	and      r1, r1, #0xff            ; 023A2158 ff1001e2
	b        .loc_023A2178            ; 023A215C 050000ea
.loc_023A2160:
	mov      r4, #0xff                ; 023A2160 ff40a0e3
	mov      r1, r4                   ; 023A2164 0410a0e1
	add      r0, sb, #0x10            ; 023A2168 100089e2
	bl       WifiRamWrite8            ; 023A216C 6be6ffeb
	add      r0, sb, #0x11            ; 023A2170 110089e2
	mov      r1, r4                   ; 023A2174 0410a0e1
.loc_023A2178:
	add      sb, sb, #0x12            ; 023A2178 129089e2
	bl       WifiRamWrite8            ; 023A217C 67e6ffeb
	ldr      r1, [pc, #0xf8]          ; 023A2180 f8109fe5
	mov      r0, sb                   ; 023A2184 0900a0e1
	ldrh     r4, [r1]                 ; 023A2188 b040d1e1
	and      r1, r4, #0xff            ; 023A218C ff1004e2
	bl       WifiRamWrite8            ; 023A2190 62e6ffeb
	lsr      r1, r4, #8               ; 023A2194 2414a0e1
	add      r0, sb, #1               ; 023A2198 010089e2
	and      r1, r1, #0xff            ; 023A219C ff1001e2
	add      sb, sb, #2               ; 023A21A0 029089e2
	bl       WifiRamWrite8            ; 023A21A4 5de6ffeb
	ldr      r4, [r6, #0x9c]          ; 023A21A8 9c4096e5
	mov      r5, #0                   ; 023A21AC 0050a0e3
	b        .loc_023A21D4            ; 023A21B0 070000ea
.loc_023A21B4:
	mov      r0, r4                   ; 023A21B4 0400a0e1
	bl       WifiRamRead8             ; 023A21B8 63e6ffeb
	mov      r1, r0                   ; 023A21BC 0010a0e1
	mov      r0, sb                   ; 023A21C0 0900a0e1
	bl       WifiRamWrite8            ; 023A21C4 55e6ffeb
	add      sb, sb, #1               ; 023A21C8 019089e2
	add      r4, r4, #1               ; 023A21CC 014084e2
	add      r5, r5, #1               ; 023A21D0 015085e2
.loc_023A21D4:
	ldrh     r1, [r6, #0xa0]          ; 023A21D4 b01ad6e1
	cmp      r5, r1                   ; 023A21D8 010055e1
	blo      .loc_023A21B4            ; 023A21DC f4ffff3a
	ldrh     r0, [r6, #0xa2]          ; 023A21E0 b20ad6e1
	cmp      r0, #0                   ; 023A21E4 000050e3
	beq      .loc_023A2230            ; 023A21E8 1000000a
	ldr      r0, [r6, #0x9c]          ; 023A21EC 9c0096e5
	cmp      r1, #0                   ; 023A21F0 000051e3
	add      r0, r0, r1               ; 023A21F4 010080e0
	sub      r5, r0, #1               ; 023A21F8 015040e2
	mov      r4, #0                   ; 023A21FC 0040a0e3
	bls      .loc_023A2230            ; 023A2200 0a00009a
	b        .loc_023A2224            ; 023A2204 060000ea
.loc_023A2208:
	mov      r0, r5                   ; 023A2208 0500a0e1
	bl       WifiRamRead8             ; 023A220C 4ee6ffeb
	mov      r1, r0                   ; 023A2210 0010a0e1
	add      r0, r5, #1               ; 023A2214 010085e2
	bl       WifiRamWrite8            ; 023A2218 40e6ffeb
	add      r4, r4, #1               ; 023A221C 014084e2
	sub      r5, r5, #1               ; 023A2220 015045e2
.loc_023A2224:
	ldrh     r0, [r6, #0xa0]          ; 023A2224 b00ad6e1
	cmp      r4, r0                   ; 023A2228 000054e1
	blo      .loc_023A2208            ; 023A222C f5ffff3a
.loc_023A2230:
	ldr      r0, [pc, #0x3c]          ; 023A2230 3c009fe5
	ldr      r0, [r0]                 ; 023A2234 000090e5
	add      r0, r0, #0x600           ; 023A2238 060c80e2
	ldrh     r0, [r0, #0x94]          ; 023A223C b409d0e1
	tst      r0, #4                   ; 023A2240 040010e3
	addne    r0, sb, #3               ; 023A2244 03008912
	bicne    r2, r0, #3               ; 023A2248 0320c013
	ldrne    r1, [pc, #0x30]          ; 023A224C 30109f15
	ldrne    r0, [pc, #0x30]          ; 023A2250 30009f15
	strhne   r1, [r2]                 ; 023A2254 b010c211
	strhne   r0, [r2, #2]             ; 023A2258 b200c211
	add      r0, sb, #0x1c            ; 023A225C 1c0089e2
	strh     fp, [r6, #0xa4]          ; 023A2260 b4bac6e1
	sub      r0, r0, sl               ; 023A2264 0a0040e0
	strh     r0, [r8, #0xa]           ; 023A2268 ba00c8e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023A226C f84fbde8
	bx       lr                       ; 023A2270 1eff2fe1
	.word    0x0380FFF4          ; 023A2274
	.word    0x027F5F00          ; 023A2278
	; HW: WiFi hardware
	.word    0x04808084          ; 023A227C
	.word    0x0380FFF0          ; 023A2280
	.word    0x0000B6B8          ; 023A2284
	.word    0x00001D46          ; 023A2288


Sub_023A228C::
; General logic (not yet identified)
; arm at 0x023A228C, 0xEC bytes
; calls: Sub_0239BA78, WifiRamWrite8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 023A228C 70402de9
	ldr      r4, [pc, #0xd4]          ; 023A2290 d4409fe5
	ldr      r0, [r4]                 ; 023A2294 000094e5
	add      r5, r0, #0x344           ; 023A2298 d15f80e2
	ldr      r1, [r0, #0x4ac]         ; 023A229C ac1490e5
	ldrh     r2, [r5, #0xa0]          ; 023A22A0 b02ad5e1
	ldrh     r0, [r5, #0x96]          ; 023A22A4 b609d5e1
	add      r1, r1, #0x24            ; 023A22A8 241081e2
	cmp      r2, #0                   ; 023A22AC 000052e3
	add      r6, r1, r0               ; 023A22B0 006081e0
	beq      .loc_023A22F8            ; 023A22B4 0f00000a
	ldrh     r0, [r5, #0xa2]          ; 023A22B8 b20ad5e1
	ldr      r1, [r5, #0x9c]          ; 023A22BC 9c1095e5
	tst      r0, #1                   ; 023A22C0 010010e3
	add      r0, r6, #0xa             ; 023A22C4 0a0086e2
	beq      .loc_023A22F0            ; 023A22C8 0800000a
	sub      r0, r0, #1               ; 023A22CC 010040e2
	add      r2, r2, #2               ; 023A22D0 022082e2
	bl       Sub_0239BA78             ; 023A22D4 e7e5ffeb
	ldrh     r1, [r4, #-4]            ; 023A22D8 b41054e1
	add      r0, r6, #9               ; 023A22DC 090086e2
	asr      r1, r1, #8               ; 023A22E0 4114a0e1
	and      r1, r1, #0xff            ; 023A22E4 ff1001e2
	bl       WifiRamWrite8            ; 023A22E8 0ce6ffeb
	b        .loc_023A22F8            ; 023A22EC 010000ea
.loc_023A22F0:
	add      r2, r2, #1               ; 023A22F0 012082e2
	bl       Sub_0239BA78             ; 023A22F4 dfe5ffeb
.loc_023A22F8:
	ldr      r4, [pc, #0x6c]          ; 023A22F8 6c409fe5
	ldrh     r2, [r5, #0x96]          ; 023A22FC b629d5e1
	ldr      r0, [r4]                 ; 023A2300 000094e5
	ldrh     r1, [r5, #0xa0]          ; 023A2304 b01ad5e1
	add      r2, r2, #0x26            ; 023A2308 262082e2
	ldr      r0, [r0, #0x4ac]         ; 023A230C ac0490e5
	add      r1, r2, r1               ; 023A2310 011082e0
	strh     r1, [r0, #0xa]           ; 023A2314 ba10c0e1
	ldrh     r1, [r5, #0xa0]          ; 023A2318 b01ad5e1
	add      r0, r6, #1               ; 023A231C 010086e2
	add      r1, r1, #8               ; 023A2320 081081e2
	and      r1, r1, #0xff            ; 023A2324 ff1001e2
	bl       WifiRamWrite8            ; 023A2328 fce5ffeb
	ldr      r0, [r4]                 ; 023A232C 000094e5
	add      r0, r0, #0x600           ; 023A2330 060c80e2
	ldrh     r0, [r0, #0x94]          ; 023A2334 b409d0e1
	tst      r0, #4                   ; 023A2338 040010e3
	ldrhne   r0, [r5, #0xa0]          ; 023A233C b00ad511
	addne    r1, r6, #0xd             ; 023A2340 0d108612
	addne    r0, r1, r0               ; 023A2344 00008110
	bicne    r2, r0, #3               ; 023A2348 0320c013
	ldrne    r1, [pc, #0x1c]          ; 023A234C 1c109f15
	ldrne    r0, [pc, #0x1c]          ; 023A2350 1c009f15
	strhne   r1, [r2]                 ; 023A2354 b010c211
	strhne   r0, [r2, #2]             ; 023A2358 b200c211
	mov      r0, #0                   ; 023A235C 0000a0e3
	strh     r0, [r5, #0xa4]          ; 023A2360 b40ac5e1
	pop      {r4, r5, r6, lr}         ; 023A2364 7040bde8
	bx       lr                       ; 023A2368 1eff2fe1
	.word    0x0380FFF4          ; 023A236C
	.word    0x0000B6B8          ; 023A2370
	.word    0x00001D46          ; 023A2374


Sub_023A2378::
; Leaf function (calls nothing)
; arm at 0x023A2378, 0x30 bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [pc, #0x24]          ; 023A2378 24009fe5
	ldr      r0, [r0]                 ; 023A237C 000090e5
	add      r1, r0, #0x500           ; 023A2380 051c80e2
	add      r0, r0, #0x100           ; 023A2384 010c80e2
	ldrh     r1, [r1, #0x3c]          ; 023A2388 bc13d1e1
	ldrh     r2, [r0, #0xa8]          ; 023A238C b82ad0e1
	rsb      r0, r1, #0x18            ; 023A2390 180061e2
	cmp      r2, r0                   ; 023A2394 000052e1
	movlt    r0, #1                   ; 023A2398 0100a0b3
	movge    r0, #0                   ; 023A239C 0000a0a3
	bx       lr                       ; 023A23A0 1eff2fe1
	.word    0x0380FFF4          ; 023A23A4


Sub_023A23A8::
; General logic (not yet identified)
; arm at 0x023A23A8, 0x7C bytes
; calls: Sub_0239BE6C, Sub_023A2C9C
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 023A23A8 70402de9
	ldr      r2, [pc, #0x68]          ; 023A23AC 68209fe5
	mov      r5, r1                   ; 023A23B0 0150a0e1
	ldr      r1, [r2]                 ; 023A23B4 001092e5
	mov      r6, r0                   ; 023A23B8 0060a0e1
	add      r0, r1, #0x188           ; 023A23BC 620f81e2
	mov      r1, #0x36                ; 023A23C0 3610a0e3
	bl       #0x33a86c8               ; 023A23C4 bf1840eb
	movs     r4, r0                   ; 023A23C8 0040b0e1
	bne      .loc_023A23E0            ; 023A23CC 0300001a
	mov      r0, #2                   ; 023A23D0 0200a0e3
	bl       Sub_0239BE6C             ; 023A23D4 a4e6ffeb
	mov      r0, r4                   ; 023A23D8 0400a0e1
	b        .loc_023A2414            ; 023A23DC 0c0000ea
.loc_023A23E0:
	ldr      r0, [pc, #0x38]          ; 023A23E0 38009fe5
	mov      r1, r6                   ; 023A23E4 0610a0e1
	strh     r0, [r4, #0xc]           ; 023A23E8 bc00c4e1
	add      r0, r4, #0x10            ; 023A23EC 100084e2
	bl       Sub_023A2C9C             ; 023A23F0 290200eb
	strh     r5, [r4, #0x3c]          ; 023A23F4 bc53c4e1
	mov      r0, #2                   ; 023A23F8 0200a0e3
	strh     r0, [r4, #0x16]          ; 023A23FC b601c4e1
	add      r0, r0, #0x1c            ; 023A2400 1c0080e2
	strh     r0, [r4, #0x22]          ; 023A2404 b202c4e1
	mov      r0, #0xa0                ; 023A2408 a000a0e3
	strh     r0, [r4, #0x24]          ; 023A240C b402c4e1
	add      r0, r4, #0x10            ; 023A2410 100084e2
.loc_023A2414:
	pop      {r4, r5, r6, lr}         ; 023A2414 7040bde8
	bx       lr                       ; 023A2418 1eff2fe1
	.word    0x0380FFF4          ; 023A241C
	.word    0x0000FFFF          ; 023A2420


Sub_023A2424::
; General logic (not yet identified)
; arm at 0x023A2424, 0xA8 bytes
; calls: Sub_0239BE6C, Sub_023A2C9C, Sub_023A2D50, Sub_023A2DC0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 023A2424 70402de9
	ldr      r1, [pc, #0x94]          ; 023A2428 94109fe5
	mov      r6, r0                   ; 023A242C 0060a0e1
	ldr      r2, [r1]                 ; 023A2430 002091e5
	mov      r1, #0x5e                ; 023A2434 5e10a0e3
	add      r0, r2, #0x188           ; 023A2438 620f82e2
	add      r5, r2, #0x344           ; 023A243C d15f82e2
	bl       #0x33a86c8               ; 023A2440 a01840eb
	movs     r4, r0                   ; 023A2444 0040b0e1
	bne      .loc_023A245C            ; 023A2448 0300001a
	mov      r0, #2                   ; 023A244C 0200a0e3
	bl       Sub_0239BE6C             ; 023A2450 85e6ffeb
	mov      r0, r4                   ; 023A2454 0400a0e1
	b        .loc_023A24BC            ; 023A2458 170000ea
.loc_023A245C:
	ldr      r0, [pc, #0x64]          ; 023A245C 64009fe5
	mov      r1, r6                   ; 023A2460 0610a0e1
	strh     r0, [r4, #0xc]           ; 023A2464 bc00c4e1
	add      r0, r4, #0x10            ; 023A2468 100084e2
	bl       Sub_023A2C9C             ; 023A246C 0a0200eb
	ldrh     r1, [r5, #0x7c]          ; 023A2470 bc17d5e1
	add      r0, r4, #0x40            ; 023A2474 400084e2
	strh     r1, [r4, #0x3c]          ; 023A2478 bc13c4e1
	ldrh     r1, [r5, #0x70]          ; 023A247C b017d5e1
	strh     r1, [r4, #0x3e]          ; 023A2480 be13c4e1
	bl       Sub_023A2D50             ; 023A2484 310200eb
	mov      r5, r0                   ; 023A2488 0050a0e1
	add      r0, r4, #0x40            ; 023A248C 400084e2
	add      r0, r0, r5               ; 023A2490 050080e0
	bl       Sub_023A2DC0             ; 023A2494 490200eb
	add      r0, r5, r0               ; 023A2498 000085e0
	add      r0, r0, #4               ; 023A249C 040080e2
	strh     r0, [r4, #0x16]          ; 023A24A0 b601c4e1
	ldrh     r1, [r4, #0x16]          ; 023A24A4 b611d4e1
	mov      r0, #0                   ; 023A24A8 0000a0e3
	add      r1, r1, #0x1c            ; 023A24AC 1c1081e2
	strh     r1, [r4, #0x22]          ; 023A24B0 b212c4e1
	strh     r0, [r4, #0x24]          ; 023A24B4 b402c4e1
	add      r0, r4, #0x10            ; 023A24B8 100084e2
.loc_023A24BC:
	pop      {r4, r5, r6, lr}         ; 023A24BC 7040bde8
	bx       lr                       ; 023A24C0 1eff2fe1
	.word    0x0380FFF4          ; 023A24C4
	.word    0x0000FFFF          ; 023A24C8


Sub_023A24CC::
; General logic (not yet identified)
; arm at 0x023A24CC, 0xB4 bytes
; calls: Sub_0239BE6C, Sub_023A2C9C, Sub_0239AF1C, Sub_023A2D50, Sub_023A2DC0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 023A24CC 70402de9
	ldr      r1, [pc, #0xa0]          ; 023A24D0 a0109fe5
	mov      r6, r0                   ; 023A24D4 0060a0e1
	ldr      r2, [r1]                 ; 023A24D8 002091e5
	mov      r1, #0x64                ; 023A24DC 6410a0e3
	add      r0, r2, #0x188           ; 023A24E0 620f82e2
	add      r5, r2, #0x344           ; 023A24E4 d15f82e2
	bl       #0x33a86c8               ; 023A24E8 761840eb
	movs     r4, r0                   ; 023A24EC 0040b0e1
	bne      .loc_023A2504            ; 023A24F0 0300001a
	mov      r0, #2                   ; 023A24F4 0200a0e3
	bl       Sub_0239BE6C             ; 023A24F8 5be6ffeb
	mov      r0, r4                   ; 023A24FC 0400a0e1
	b        .loc_023A2570            ; 023A2500 1a0000ea
.loc_023A2504:
	ldr      r0, [pc, #0x70]          ; 023A2504 70009fe5
	mov      r1, r6                   ; 023A2508 0610a0e1
	strh     r0, [r4, #0xc]           ; 023A250C bc00c4e1
	add      r0, r4, #0x10            ; 023A2510 100084e2
	bl       Sub_023A2C9C             ; 023A2514 e00100eb
	ldrh     r1, [r5, #0x7c]          ; 023A2518 bc17d5e1
	add      r0, r4, #0x40            ; 023A251C 400084e2
	strh     r1, [r4, #0x3c]          ; 023A2520 bc13c4e1
	ldrh     r2, [r5, #0x70]          ; 023A2524 b027d5e1
	add      r1, r5, #0x82            ; 023A2528 821085e2
	strh     r2, [r4, #0x3e]          ; 023A252C be23c4e1
	bl       Sub_0239AF1C             ; 023A2530 79e2ffeb
	add      r0, r4, #0x46            ; 023A2534 460084e2
	bl       Sub_023A2D50             ; 023A2538 040200eb
	mov      r5, r0                   ; 023A253C 0050a0e1
	add      r0, r4, #0x46            ; 023A2540 460084e2
	add      r0, r0, r5               ; 023A2544 050080e0
	bl       Sub_023A2DC0             ; 023A2548 1c0200eb
	add      r0, r5, r0               ; 023A254C 000085e0
	add      r0, r0, #0xa             ; 023A2550 0a0080e2
	strh     r0, [r4, #0x16]          ; 023A2554 b601c4e1
	ldrh     r1, [r4, #0x16]          ; 023A2558 b611d4e1
	mov      r0, #0x20                ; 023A255C 2000a0e3
	add      r1, r1, #0x1c            ; 023A2560 1c1081e2
	strh     r1, [r4, #0x22]          ; 023A2564 b212c4e1
	strh     r0, [r4, #0x24]          ; 023A2568 b402c4e1
	add      r0, r4, #0x10            ; 023A256C 100084e2
.loc_023A2570:
	pop      {r4, r5, r6, lr}         ; 023A2570 7040bde8
	bx       lr                       ; 023A2574 1eff2fe1
	.word    0x0380FFF4          ; 023A2578
	.word    0x0000FFFF          ; 023A257C


Sub_023A2580::
; Contains a loop
; arm at 0x023A2580, 0x178 bytes
; calls: Sub_0239BE6C, WifiHw_0239CC88, Sub_0239CE18, Sub_023A2C9C, Sub_023A2DC0, WifiRamRead8, WifiRamWrite8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 023A2580 f8432de9
	ldr      r3, [pc, #0x164]         ; 023A2584 64319fe5
	mov      r7, r1                   ; 023A2588 0170a0e1
	ldr      r1, [r3]                 ; 023A258C 001093e5
	mov      r8, r0                   ; 023A2590 0080a0e1
	add      r0, r1, #0x188           ; 023A2594 620f81e2
	mov      r1, #0x60                ; 023A2598 6010a0e3
	mov      r6, r2                   ; 023A259C 0260a0e1
	mov      sb, #0                   ; 023A25A0 0090a0e3
	bl       #0x33a86c8               ; 023A25A4 471840eb
	movs     r4, r0                   ; 023A25A8 0040b0e1
	bne      .loc_023A25C0            ; 023A25AC 0300001a
	mov      r0, #2                   ; 023A25B0 0200a0e3
	bl       Sub_0239BE6C             ; 023A25B4 2ce6ffeb
	mov      r0, r4                   ; 023A25B8 0400a0e1
	b        .loc_023A26E8            ; 023A25BC 490000ea
.loc_023A25C0:
	ldr      r0, [pc, #0x12c]         ; 023A25C0 2c019fe5
	cmp      r7, #0                   ; 023A25C4 000057e3
	strh     r0, [r4, #0xc]           ; 023A25C8 bc00c4e1
	bne      .loc_023A25E4            ; 023A25CC 0400001a
	mov      r0, r8                   ; 023A25D0 0800a0e1
	bl       WifiHw_0239CC88          ; 023A25D4 abe9ffeb
	movs     r5, r0                   ; 023A25D8 0050b0e1
	moveq    r7, #0x13                ; 023A25DC 1370a003
	b        .loc_023A25E8            ; 023A25E0 000000ea
.loc_023A25E4:
	mov      r5, sb                   ; 023A25E4 0950a0e1
.loc_023A25E8:
	mov      r0, r8                   ; 023A25E8 0800a0e1
	bl       Sub_0239CE18             ; 023A25EC 09eaffeb
	mov      r1, r0                   ; 023A25F0 0010a0e1
	add      r0, r4, #0x10            ; 023A25F4 100084e2
	bl       Sub_023A2C9C             ; 023A25F8 a70100eb
	ldr      r0, [pc, #0xec]          ; 023A25FC ec009fe5
	cmp      r5, #0                   ; 023A2600 000055e3
	ldr      r0, [r0]                 ; 023A2604 000090e5
	add      r0, r0, #0x300           ; 023A2608 030c80e2
	ldrh     r0, [r0, #0xc0]          ; 023A260C b00cd0e1
	strh     r0, [r4, #0x3c]          ; 023A2610 bc03c4e1
	strh     r7, [r4, #0x3e]          ; 023A2614 be73c4e1
	strh     r5, [r4, #0x40]          ; 023A2618 b054c4e1
	ldrhne   r0, [r4, #0x40]          ; 023A261C b004d411
	orrne    r0, r0, #0xc000          ; 023A2620 03098013
	strhne   r0, [r4, #0x40]          ; 023A2624 b004c411
	add      r0, r4, #0x42            ; 023A2628 420084e2
	bl       Sub_023A2DC0             ; 023A262C e30100eb
	add      r0, r0, #6               ; 023A2630 060080e2
	strh     r0, [r4, #0x16]          ; 023A2634 b601c4e1
	ldrh     r1, [r4, #0x16]          ; 023A2638 b611d4e1
	mov      r0, #0x10                ; 023A263C 1000a0e3
	add      r1, r1, #0x1c            ; 023A2640 1c1081e2
	strh     r1, [r4, #0x22]          ; 023A2644 b212c4e1
	strh     r0, [r4, #0x24]          ; 023A2648 b402c4e1
	ldrh     r0, [r4, #0x22]          ; 023A264C b202d4e1
	add      r1, r4, #0x24            ; 023A2650 241084e2
	cmp      r6, #0                   ; 023A2654 000056e3
	add      r8, r1, r0               ; 023A2658 008081e0
	beq      .loc_023A26CC            ; 023A265C 1a00000a
	add      r0, r6, #1               ; 023A2660 010086e2
	bl       WifiRamRead8             ; 023A2664 38e5ffeb
	mov      sb, r0                   ; 023A2668 0090a0e1
	mov      r0, r6                   ; 023A266C 0600a0e1
	bl       WifiRamRead8             ; 023A2670 35e5ffeb
	mov      r1, r0                   ; 023A2674 0010a0e1
	mov      r0, r8                   ; 023A2678 0800a0e1
	bl       WifiRamWrite8            ; 023A267C 27e5ffeb
	add      r0, r8, #1               ; 023A2680 010088e2
	and      r1, sb, #0xff            ; 023A2684 ff1009e2
	add      r8, r8, #2               ; 023A2688 028088e2
	bl       WifiRamWrite8            ; 023A268C 23e5ffeb
	cmp      sb, #0                   ; 023A2690 000059e3
	mov      r7, #0                   ; 023A2694 0070a0e3
	bls      .loc_023A26E4            ; 023A2698 1100009a
	add      r5, r6, #2               ; 023A269C 025086e2
	b        .loc_023A26C0            ; 023A26A0 060000ea
.loc_023A26A4:
	add      r0, r5, r7               ; 023A26A4 070085e0
	bl       WifiRamRead8             ; 023A26A8 27e5ffeb
	mov      r1, r0                   ; 023A26AC 0010a0e1
	mov      r0, r8                   ; 023A26B0 0800a0e1
	bl       WifiRamWrite8            ; 023A26B4 19e5ffeb
	add      r7, r7, #1               ; 023A26B8 017087e2
	add      r8, r8, #1               ; 023A26BC 018088e2
.loc_023A26C0:
	cmp      r7, sb                   ; 023A26C0 090057e1
	blo      .loc_023A26A4            ; 023A26C4 f6ffff3a
	b        .loc_023A26E4            ; 023A26C8 050000ea
.loc_023A26CC:
	mov      r0, r8                   ; 023A26CC 0800a0e1
	mov      r1, sb                   ; 023A26D0 0910a0e1
	bl       WifiRamWrite8            ; 023A26D4 11e5ffeb
	mov      r1, sb                   ; 023A26D8 0910a0e1
	add      r0, r8, #1               ; 023A26DC 010088e2
	bl       WifiRamWrite8            ; 023A26E0 0ee5ffeb
.loc_023A26E4:
	add      r0, r4, #0x10            ; 023A26E4 100084e2
.loc_023A26E8:
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 023A26E8 f843bde8
	bx       lr                       ; 023A26EC 1eff2fe1
	.word    0x0380FFF4          ; 023A26F0
	.word    0x0000FFFF          ; 023A26F4


Sub_023A26F8::
; Contains a loop
; arm at 0x023A26F8, 0x164 bytes
; calls: Sub_0239BE6C, WifiHw_0239CC88, Sub_0239CE18, Sub_023A2C9C, Sub_023A2DC0, WifiRamRead8, WifiRamWrite8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 023A26F8 f8432de9
	ldr      r3, [pc, #0x150]         ; 023A26FC 50319fe5
	mov      r6, r1                   ; 023A2700 0160a0e1
	ldr      r1, [r3]                 ; 023A2704 001093e5
	mov      r7, r0                   ; 023A2708 0070a0e1
	add      r0, r1, #0x188           ; 023A270C 620f81e2
	mov      r1, #0x60                ; 023A2710 6010a0e3
	mov      r5, r2                   ; 023A2714 0250a0e1
	mov      r8, #0                   ; 023A2718 0080a0e3
	bl       #0x33a86c8               ; 023A271C e91740eb
	movs     r4, r0                   ; 023A2720 0040b0e1
	bne      .loc_023A2738            ; 023A2724 0300001a
	mov      r0, #2                   ; 023A2728 0200a0e3
	bl       Sub_0239BE6C             ; 023A272C cee5ffeb
	mov      r0, r4                   ; 023A2730 0400a0e1
	b        .loc_023A284C            ; 023A2734 440000ea
.loc_023A2738:
	ldr      r0, [pc, #0x118]         ; 023A2738 18019fe5
	cmp      r6, #0                   ; 023A273C 000056e3
	strh     r0, [r4, #0xc]           ; 023A2740 bc00c4e1
	bne      .loc_023A275C            ; 023A2744 0400001a
	mov      r0, r7                   ; 023A2748 0700a0e1
	bl       WifiHw_0239CC88          ; 023A274C 4de9ffeb
	movs     sb, r0                   ; 023A2750 0090b0e1
	moveq    r6, #0x13                ; 023A2754 1360a003
	b        .loc_023A2760            ; 023A2758 000000ea
.loc_023A275C:
	mov      sb, r8                   ; 023A275C 0890a0e1
.loc_023A2760:
	mov      r0, r7                   ; 023A2760 0700a0e1
	bl       Sub_0239CE18             ; 023A2764 abe9ffeb
	mov      r1, r0                   ; 023A2768 0010a0e1
	add      r0, r4, #0x10            ; 023A276C 100084e2
	bl       Sub_023A2C9C             ; 023A2770 490100eb
	ldr      r0, [pc, #0xd8]          ; 023A2774 d8009fe5
	orr      r2, sb, #0xc000          ; 023A2778 032989e3
	ldr      r1, [r0]                 ; 023A277C 001090e5
	add      r0, r4, #0x42            ; 023A2780 420084e2
	add      r1, r1, #0x300           ; 023A2784 031c81e2
	ldrh     r1, [r1, #0xc0]          ; 023A2788 b01cd1e1
	strh     r1, [r4, #0x3c]          ; 023A278C bc13c4e1
	strh     r6, [r4, #0x3e]          ; 023A2790 be63c4e1
	strh     r2, [r4, #0x40]          ; 023A2794 b024c4e1
	bl       Sub_023A2DC0             ; 023A2798 880100eb
	add      r0, r0, #6               ; 023A279C 060080e2
	strh     r0, [r4, #0x16]          ; 023A27A0 b601c4e1
	ldrh     r1, [r4, #0x16]          ; 023A27A4 b611d4e1
	mov      r0, #0x30                ; 023A27A8 3000a0e3
	add      r1, r1, #0x1c            ; 023A27AC 1c1081e2
	strh     r1, [r4, #0x22]          ; 023A27B0 b212c4e1
	strh     r0, [r4, #0x24]          ; 023A27B4 b402c4e1
	ldrh     r0, [r4, #0x22]          ; 023A27B8 b202d4e1
	add      r1, r4, #0x24            ; 023A27BC 241084e2
	cmp      r5, #0                   ; 023A27C0 000055e3
	add      r7, r1, r0               ; 023A27C4 007081e0
	beq      .loc_023A2830            ; 023A27C8 1800000a
	add      r0, r5, #1               ; 023A27CC 010085e2
	bl       WifiRamRead8             ; 023A27D0 dde4ffeb
	mov      r8, r0                   ; 023A27D4 0080a0e1
	mov      r0, r5                   ; 023A27D8 0500a0e1
	bl       WifiRamRead8             ; 023A27DC dae4ffeb
	mov      r1, r0                   ; 023A27E0 0010a0e1
	mov      r0, r7                   ; 023A27E4 0700a0e1
	bl       WifiRamWrite8            ; 023A27E8 cce4ffeb
	add      r0, r7, #1               ; 023A27EC 010087e2
	and      r1, r8, #0xff            ; 023A27F0 ff1008e2
	bl       WifiRamWrite8            ; 023A27F4 c9e4ffeb
	add      r7, r7, #2               ; 023A27F8 027087e2
	mov      r6, #0                   ; 023A27FC 0060a0e3
	add      r5, r5, #2               ; 023A2800 025085e2
	b        .loc_023A2824            ; 023A2804 060000ea
.loc_023A2808:
	add      r0, r5, r6               ; 023A2808 060085e0
	bl       WifiRamRead8             ; 023A280C cee4ffeb
	mov      r1, r0                   ; 023A2810 0010a0e1
	mov      r0, r7                   ; 023A2814 0700a0e1
	bl       WifiRamWrite8            ; 023A2818 c0e4ffeb
	add      r7, r7, #1               ; 023A281C 017087e2
	add      r6, r6, #1               ; 023A2820 016086e2
.loc_023A2824:
	cmp      r6, r8                   ; 023A2824 080056e1
	blo      .loc_023A2808            ; 023A2828 f6ffff3a
	b        .loc_023A2848            ; 023A282C 050000ea
.loc_023A2830:
	mov      r0, r7                   ; 023A2830 0700a0e1
	mov      r1, r8                   ; 023A2834 0810a0e1
	bl       WifiRamWrite8            ; 023A2838 b8e4ffeb
	mov      r1, r8                   ; 023A283C 0810a0e1
	add      r0, r7, #1               ; 023A2840 010087e2
	bl       WifiRamWrite8            ; 023A2844 b5e4ffeb
.loc_023A2848:
	add      r0, r4, #0x10            ; 023A2848 100084e2
.loc_023A284C:
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 023A284C f843bde8
	bx       lr                       ; 023A2850 1eff2fe1
	.word    0x0380FFF4          ; 023A2854
	.word    0x0000FFFF          ; 023A2858


Sub_023A285C::
; General logic (not yet identified)
; arm at 0x023A285C, 0x8C bytes
; calls: Sub_0239BE6C, Sub_023A2C9C, Sub_023A2D50, Sub_023A2DC0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 023A285C 38402de9
	ldr      r1, [pc, #0x78]          ; 023A2860 78109fe5
	mov      r4, r0                   ; 023A2864 0040a0e1
	ldr      r0, [r1]                 ; 023A2868 000091e5
	mov      r1, #0x5a                ; 023A286C 5a10a0e3
	add      r0, r0, #0x188           ; 023A2870 620f80e2
	bl       #0x33a86c8               ; 023A2874 931740eb
	movs     r5, r0                   ; 023A2878 0050b0e1
	bne      .loc_023A2890            ; 023A287C 0300001a
	mov      r0, #2                   ; 023A2880 0200a0e3
	bl       Sub_0239BE6C             ; 023A2884 78e5ffeb
	mov      r0, r5                   ; 023A2888 0500a0e1
	b        .loc_023A28D8            ; 023A288C 110000ea
.loc_023A2890:
	ldr      r2, [pc, #0x4c]          ; 023A2890 4c209fe5
	mov      r1, r4                   ; 023A2894 0410a0e1
	add      r0, r5, #0x10            ; 023A2898 100085e2
	strh     r2, [r5, #0xc]           ; 023A289C bc20c5e1
	bl       Sub_023A2C9C             ; 023A28A0 fd0000eb
	add      r0, r5, #0x3c            ; 023A28A4 3c0085e2
	bl       Sub_023A2D50             ; 023A28A8 280100eb
	mov      r4, r0                   ; 023A28AC 0040a0e1
	add      r0, r5, #0x3c            ; 023A28B0 3c0085e2
	add      r0, r0, r4               ; 023A28B4 040080e0
	bl       Sub_023A2DC0             ; 023A28B8 400100eb
	add      r0, r4, r0               ; 023A28BC 000084e0
	strh     r0, [r5, #0x16]          ; 023A28C0 b601c5e1
	add      r0, r0, #0x1c            ; 023A28C4 1c0080e2
	strh     r0, [r5, #0x22]          ; 023A28C8 b202c5e1
	mov      r0, #0x40                ; 023A28CC 4000a0e3
	strh     r0, [r5, #0x24]          ; 023A28D0 b402c5e1
	add      r0, r5, #0x10            ; 023A28D4 100085e2
.loc_023A28D8:
	pop      {r3, r4, r5, lr}         ; 023A28D8 3840bde8
	bx       lr                       ; 023A28DC 1eff2fe1
	.word    0x0380FFF4          ; 023A28E0
	.word    0x0000FFFF          ; 023A28E4


Sub_023A28E8::
; Contains a loop
; arm at 0x023A28E8, 0x208 bytes
; calls: Sub_023A2378, Sub_0239BE6C, Sub_023A2C9C, Sub_023A2D50, Sub_023A2DC0, WifiRamWrite8, WifiRamRead8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 023A28E8 f0472de9
	ldr      r8, [pc, #0x1f4]         ; 023A28EC f4819fe5
	mov      r5, r0                   ; 023A28F0 0050a0e1
	ldr      r0, [r8]                 ; 023A28F4 000098e5
	mov      r6, #0                   ; 023A28F8 0060a0e3
	add      r4, r0, #0x344           ; 023A28FC d14f80e2
	bl       Sub_023A2378             ; 023A2900 9cfeffeb
	cmp      r0, #0                   ; 023A2904 000050e3
	moveq    r0, r6                   ; 023A2908 0600a001
	beq      .loc_023A2AE0            ; 023A290C 7300000a
	ldr      r0, [r8]                 ; 023A2910 000098e5
	ldrh     r1, [r4, #0xa0]          ; 023A2914 b01ad4e1
	add      r0, r0, #0x188           ; 023A2918 620f80e2
	add      r1, r1, #0x78            ; 023A291C 781081e2
	bl       #0x33a86c8               ; 023A2920 681740eb
	movs     r7, r0                   ; 023A2924 0070b0e1
	bne      .loc_023A293C            ; 023A2928 0300001a
	mov      r0, #2                   ; 023A292C 0200a0e3
	bl       Sub_0239BE6C             ; 023A2930 4de5ffeb
	mov      r0, r7                   ; 023A2934 0700a0e1
	b        .loc_023A2AE0            ; 023A2938 680000ea
.loc_023A293C:
	ldr      r0, [pc, #0x1a8]         ; 023A293C a8019fe5
	mov      r1, r5                   ; 023A2940 0510a0e1
	strh     r0, [r7, #0xc]           ; 023A2944 bc00c7e1
	add      r0, r7, #0x10            ; 023A2948 100087e2
	bl       Sub_023A2C9C             ; 023A294C d20000eb
	ldrh     r1, [r4, #0x6e]          ; 023A2950 be16d4e1
	add      r0, r7, #0x48            ; 023A2954 480087e2
	strh     r1, [r7, #0x44]          ; 023A2958 b414c7e1
	ldrh     r1, [r4, #0x7c]          ; 023A295C bc17d4e1
	strh     r1, [r7, #0x46]          ; 023A2960 b614c7e1
	bl       Sub_023A2D50             ; 023A2964 f90000eb
	mov      r4, r0                   ; 023A2968 0040a0e1
	add      r0, r7, #0x48            ; 023A296C 480087e2
	add      r0, r0, r4               ; 023A2970 040080e0
	bl       Sub_023A2DC0             ; 023A2974 110100eb
	add      sb, r4, r0               ; 023A2978 009084e0
	add      r0, r7, #0x48            ; 023A297C 480087e2
	add      r4, r0, sb               ; 023A2980 094080e0
	mov      r0, r4                   ; 023A2984 0400a0e1
	mov      r1, #3                   ; 023A2988 0310a0e3
	bl       WifiRamWrite8            ; 023A298C 63e4ffeb
	add      r0, r4, #1               ; 023A2990 010084e2
	mov      r1, #1                   ; 023A2994 0110a0e3
	bl       WifiRamWrite8            ; 023A2998 60e4ffeb
	ldr      r1, [r8]                 ; 023A299C 001098e5
	add      r0, r4, #2               ; 023A29A0 020084e2
	add      r1, r1, #0x300           ; 023A29A4 031c81e2
	ldrh     r1, [r1, #0xbe]          ; 023A29A8 be1bd1e1
	and      r1, r1, #0xff            ; 023A29AC ff1001e2
	bl       WifiRamWrite8            ; 023A29B0 5ae4ffeb
	ldr      r1, [r8]                 ; 023A29B4 001098e5
	add      sb, sb, #3               ; 023A29B8 039089e2
	add      r0, r7, #0x48            ; 023A29BC 480087e2
	add      r5, r0, sb               ; 023A29C0 095080e0
	add      r4, r1, #0x344           ; 023A29C4 d14f81e2
	add      sl, r1, #0x31c           ; 023A29C8 c7af81e2
	mov      r0, r5                   ; 023A29CC 0500a0e1
	mov      r1, #0xdd                ; 023A29D0 dd10a0e3
	bl       WifiRamWrite8            ; 023A29D4 51e4ffeb
	ldr      r1, [r8]                 ; 023A29D8 001098e5
	add      r0, r5, #1               ; 023A29DC 010085e2
	add      r1, r1, #0x300           ; 023A29E0 031c81e2
	ldrh     r1, [r1, #0xe4]          ; 023A29E4 b41ed1e1
	add      r1, r1, #8               ; 023A29E8 081081e2
	and      r1, r1, #0xff            ; 023A29EC ff1001e2
	bl       WifiRamWrite8            ; 023A29F0 4ae4ffeb
	add      r0, r5, #2               ; 023A29F4 020085e2
	mov      r1, r6                   ; 023A29F8 0610a0e1
	bl       WifiRamWrite8            ; 023A29FC 47e4ffeb
	add      r0, r5, #3               ; 023A2A00 030085e2
	mov      r1, #9                   ; 023A2A04 0910a0e3
	bl       WifiRamWrite8            ; 023A2A08 44e4ffeb
	add      r0, r5, #4               ; 023A2A0C 040085e2
	mov      r1, #0xbf                ; 023A2A10 bf10a0e3
	bl       WifiRamWrite8            ; 023A2A14 41e4ffeb
	add      r0, r5, #5               ; 023A2A18 050085e2
	mov      r1, r6                   ; 023A2A1C 0610a0e1
	bl       WifiRamWrite8            ; 023A2A20 3ee4ffeb
	ldrh     r1, [sl, #0x20]          ; 023A2A24 b012dae1
	add      r0, r5, #6               ; 023A2A28 060085e2
	and      r1, r1, #0xff            ; 023A2A2C ff1001e2
	bl       WifiRamWrite8            ; 023A2A30 3ae4ffeb
	ldrh     r1, [sl, #0x20]          ; 023A2A34 b012dae1
	add      r0, r5, #7               ; 023A2A38 070085e2
	asr      r1, r1, #8               ; 023A2A3C 4114a0e1
	and      r1, r1, #0xff            ; 023A2A40 ff1001e2
	bl       WifiRamWrite8            ; 023A2A44 35e4ffeb
	ldrh     r8, [r8, #-4]            ; 023A2A48 b48058e1
	add      r0, r5, #8               ; 023A2A4C 080085e2
	and      r1, r8, #0xff            ; 023A2A50 ff1008e2
	bl       WifiRamWrite8            ; 023A2A54 31e4ffeb
	lsr      r1, r8, #8               ; 023A2A58 2814a0e1
	add      r0, r5, #9               ; 023A2A5C 090085e2
	and      r1, r1, #0xff            ; 023A2A60 ff1001e2
	bl       WifiRamWrite8            ; 023A2A64 2de4ffeb
	ldrh     r0, [r4, #0xa0]          ; 023A2A68 b00ad4e1
	add      sl, r6, #0xa             ; 023A2A6C 0aa086e2
	cmp      r0, #0                   ; 023A2A70 000050e3
	beq      .loc_023A2ABC            ; 023A2A74 1000000a
	ldrh     r0, [r4, #0xa2]          ; 023A2A78 b20ad4e1
	ldr      r6, [r4, #0x9c]          ; 023A2A7C 9c6094e5
	tst      r0, #1                   ; 023A2A80 010010e3
	addne    r6, r6, #1               ; 023A2A84 01608612
	mov      r8, #0                   ; 023A2A88 0080a0e3
	b        .loc_023A2AB0            ; 023A2A8C 070000ea
.loc_023A2A90:
	mov      r0, r6                   ; 023A2A90 0600a0e1
	bl       WifiRamRead8             ; 023A2A94 2ce4ffeb
	mov      r1, r0                   ; 023A2A98 0010a0e1
	add      r0, r5, sl               ; 023A2A9C 0a0085e0
	bl       WifiRamWrite8            ; 023A2AA0 1ee4ffeb
	add      sl, sl, #1               ; 023A2AA4 01a08ae2
	add      r6, r6, #1               ; 023A2AA8 016086e2
	add      r8, r8, #1               ; 023A2AAC 018088e2
.loc_023A2AB0:
	ldrh     r0, [r4, #0xa0]          ; 023A2AB0 b00ad4e1
	cmp      r8, r0                   ; 023A2AB4 000058e1
	blo      .loc_023A2A90            ; 023A2AB8 f4ffff3a
.loc_023A2ABC:
	add      r0, sb, sl               ; 023A2ABC 0a0089e0
	add      r0, r0, #0xc             ; 023A2AC0 0c0080e2
	strh     r0, [r7, #0x16]          ; 023A2AC4 b601c7e1
	ldrh     r1, [r7, #0x16]          ; 023A2AC8 b611d7e1
	mov      r0, #0x50                ; 023A2ACC 5000a0e3
	add      r1, r1, #0x1c            ; 023A2AD0 1c1081e2
	strh     r1, [r7, #0x22]          ; 023A2AD4 b212c7e1
	strh     r0, [r7, #0x24]          ; 023A2AD8 b402c7e1
	add      r0, r7, #0x10            ; 023A2ADC 100087e2
.loc_023A2AE0:
	pop      {r4, r5, r6, r7, r8, sb, sl, lr} ; 023A2AE0 f047bde8
	bx       lr                       ; 023A2AE4 1eff2fe1
	.word    0x0380FFF4          ; 023A2AE8
	.word    0x0000FFFF          ; 023A2AEC


Sub_023A2AF0::
; General logic (not yet identified)
; arm at 0x023A2AF0, 0xC0 bytes
; calls: Sub_023A2378, Sub_0239BE6C, Sub_023A2C9C, WifiRamWrite8
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 023A2AF0 70402de9
	mov      r6, r0                   ; 023A2AF4 0060a0e1
	mov      r5, r1                   ; 023A2AF8 0150a0e1
	cmp      r2, #0                   ; 023A2AFC 000052e3
	beq      .loc_023A2B14            ; 023A2B00 0300000a
	bl       Sub_023A2378             ; 023A2B04 1bfeffeb
	cmp      r0, #0                   ; 023A2B08 000050e3
	moveq    r0, #0                   ; 023A2B0C 0000a003
	beq      .loc_023A2BA0            ; 023A2B10 2200000a
.loc_023A2B14:
	ldr      r0, [pc, #0x8c]          ; 023A2B14 8c009fe5
	add      r1, r5, #0x3d            ; 023A2B18 3d1085e2
	ldr      r0, [r0]                 ; 023A2B1C 000090e5
	add      r0, r0, #0x188           ; 023A2B20 620f80e2
	bl       #0x33a86c8               ; 023A2B24 e71640eb
	movs     r4, r0                   ; 023A2B28 0040b0e1
	bne      .loc_023A2B40            ; 023A2B2C 0300001a
	mov      r0, #2                   ; 023A2B30 0200a0e3
	bl       Sub_0239BE6C             ; 023A2B34 cce4ffeb
	mov      r0, r4                   ; 023A2B38 0400a0e1
	b        .loc_023A2BA0            ; 023A2B3C 170000ea
.loc_023A2B40:
	ldr      r2, [pc, #0x64]          ; 023A2B40 64209fe5
	mov      r1, r6                   ; 023A2B44 0610a0e1
	add      r0, r4, #0x10            ; 023A2B48 100084e2
	strh     r2, [r4, #0xc]           ; 023A2B4C bc20c4e1
	bl       Sub_023A2C9C             ; 023A2B50 510000eb
	cmp      r5, #0                   ; 023A2B54 000055e3
	beq      .loc_023A2B80            ; 023A2B58 0800000a
	add      r0, r4, #0x42            ; 023A2B5C 420084e2
	mov      r1, #0x10                ; 023A2B60 1010a0e3
	bl       WifiRamWrite8            ; 023A2B64 ede3ffeb
	add      r0, r4, #0x43            ; 023A2B68 430084e2
	and      r1, r5, #0xff            ; 023A2B6C ff1005e2
	bl       WifiRamWrite8            ; 023A2B70 eae3ffeb
	add      r0, r5, #2               ; 023A2B74 020085e2
	lsl      r0, r0, #0x10            ; 023A2B78 0008a0e1
	lsr      r5, r0, #0x10            ; 023A2B7C 2058a0e1
.loc_023A2B80:
	add      r0, r5, #6               ; 023A2B80 060085e2
	strh     r0, [r4, #0x16]          ; 023A2B84 b601c4e1
	ldrh     r1, [r4, #0x16]          ; 023A2B88 b611d4e1
	mov      r0, #0xb0                ; 023A2B8C b000a0e3
	add      r1, r1, #0x1c            ; 023A2B90 1c1081e2
	strh     r1, [r4, #0x22]          ; 023A2B94 b212c4e1
	strh     r0, [r4, #0x24]          ; 023A2B98 b402c4e1
	add      r0, r4, #0x10            ; 023A2B9C 100084e2
.loc_023A2BA0:
	pop      {r4, r5, r6, lr}         ; 023A2BA0 7040bde8
	bx       lr                       ; 023A2BA4 1eff2fe1
	.word    0x0380FFF4          ; 023A2BA8
	.word    0x0000FFFF          ; 023A2BAC


Sub_023A2BB0::
; General logic (not yet identified)
; arm at 0x023A2BB0, 0x94 bytes
; calls: Sub_023A2378, Sub_0239BE6C, Sub_023A2C9C
; called from 8 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 023A2BB0 70402de9
	mov      r6, r0                   ; 023A2BB4 0060a0e1
	mov      r5, r1                   ; 023A2BB8 0150a0e1
	cmp      r2, #0                   ; 023A2BBC 000052e3
	beq      .loc_023A2BD4            ; 023A2BC0 0300000a
	bl       Sub_023A2378             ; 023A2BC4 ebfdffeb
	cmp      r0, #0                   ; 023A2BC8 000050e3
	moveq    r0, #0                   ; 023A2BCC 0000a003
	beq      .loc_023A2C34            ; 023A2BD0 1700000a
.loc_023A2BD4:
	ldr      r0, [pc, #0x60]          ; 023A2BD4 60009fe5
	mov      r1, #0x36                ; 023A2BD8 3610a0e3
	ldr      r0, [r0]                 ; 023A2BDC 000090e5
	add      r0, r0, #0x188           ; 023A2BE0 620f80e2
	bl       #0x33a86c8               ; 023A2BE4 b71640eb
	movs     r4, r0                   ; 023A2BE8 0040b0e1
	bne      .loc_023A2C00            ; 023A2BEC 0300001a
	mov      r0, #2                   ; 023A2BF0 0200a0e3
	bl       Sub_0239BE6C             ; 023A2BF4 9ce4ffeb
	mov      r0, r4                   ; 023A2BF8 0400a0e1
	b        .loc_023A2C34            ; 023A2BFC 0c0000ea
.loc_023A2C00:
	ldr      r0, [pc, #0x38]          ; 023A2C00 38009fe5
	mov      r1, r6                   ; 023A2C04 0610a0e1
	strh     r0, [r4, #0xc]           ; 023A2C08 bc00c4e1
	add      r0, r4, #0x10            ; 023A2C0C 100084e2
	bl       Sub_023A2C9C             ; 023A2C10 210000eb
	strh     r5, [r4, #0x3c]          ; 023A2C14 bc53c4e1
	mov      r0, #2                   ; 023A2C18 0200a0e3
	strh     r0, [r4, #0x16]          ; 023A2C1C b601c4e1
	add      r0, r0, #0x1c            ; 023A2C20 1c0080e2
	strh     r0, [r4, #0x22]          ; 023A2C24 b202c4e1
	mov      r0, #0xc0                ; 023A2C28 c000a0e3
	strh     r0, [r4, #0x24]          ; 023A2C2C b402c4e1
	add      r0, r4, #0x10            ; 023A2C30 100084e2
.loc_023A2C34:
	pop      {r4, r5, r6, lr}         ; 023A2C34 7040bde8
	bx       lr                       ; 023A2C38 1eff2fe1
	.word    0x0380FFF4          ; 023A2C3C
	.word    0x0000FFFF          ; 023A2C40


Sub_023A2C44::
; General logic (not yet identified)
; arm at 0x023A2C44, 0x58 bytes
; calls: Sub_0239AF38
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 023A2C44 08402de9
	ldr      ip, [pc, #0x48]          ; 023A2C48 48c09fe5
	mov      r2, #0                   ; 023A2C4C 0020a0e3
	ldr      r3, [ip]                 ; 023A2C50 00309ce5
	mov      r1, #0x14                ; 023A2C54 1410a0e3
	ldr      r3, [r3, #0x45c]         ; 023A2C58 5c3493e5
	orr      r0, r0, #0xc000          ; 023A2C5C 030980e3
	strh     r2, [r3]                 ; 023A2C60 b020c3e1
	strh     r2, [r3, #2]             ; 023A2C64 b220c3e1
	strh     r2, [r3, #4]             ; 023A2C68 b420c3e1
	strh     r1, [r3, #0xa]           ; 023A2C6C ba10c3e1
	mov      r1, #0xa4                ; 023A2C70 a410a0e3
	strh     r1, [r3, #0xc]           ; 023A2C74 bc10c3e1
	strh     r0, [r3, #0xe]           ; 023A2C78 be00c3e1
	ldr      r2, [ip]                 ; 023A2C7C 00209ce5
	add      r0, r3, #0x10            ; 023A2C80 100083e2
	add      r1, r2, #0x3a8           ; 023A2C84 ea1f82e2
	add      r2, r2, #0x324           ; 023A2C88 c92f82e2
	bl       Sub_0239AF38             ; 023A2C8C a9e0ffeb
	pop      {r3, lr}                 ; 023A2C90 0840bde8
	bx       lr                       ; 023A2C94 1eff2fe1
	.word    0x0380FFF4          ; 023A2C98


Sub_023A2C9C::
; General logic (not yet identified)
; arm at 0x023A2C9C, 0x4C bytes
; calls: Sub_0239B3B0, Sub_0239AF6C
; called from 9 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 023A2C9C 38402de9
	mov      r5, r0                   ; 023A2CA0 0050a0e1
	mov      r4, r1                   ; 023A2CA4 0140a0e1
	mov      r1, r5                   ; 023A2CA8 0510a0e1
	mov      r0, #0                   ; 023A2CAC 0000a0e3
	mov      r2, #0x2c                ; 023A2CB0 2c20a0e3
	bl       #0x33ae608               ; 023A2CB4 532e40eb
	bl       Sub_0239B3B0             ; 023A2CB8 bce1ffeb
	strh     r0, [r5, #0x10]          ; 023A2CBC b001c5e1
	ldr      r0, [pc, #0x1c]          ; 023A2CC0 1c009fe5
	mov      r1, r4                   ; 023A2CC4 0410a0e1
	ldr      r3, [r0]                 ; 023A2CC8 003090e5
	add      r0, r5, #0x18            ; 023A2CCC 180085e2
	add      r2, r3, #0x324           ; 023A2CD0 c92f83e2
	add      r3, r3, #0x3a8           ; 023A2CD4 ea3f83e2
	bl       Sub_0239AF6C             ; 023A2CD8 a3e0ffeb
	pop      {r3, r4, r5, lr}         ; 023A2CDC 3840bde8
	bx       lr                       ; 023A2CE0 1eff2fe1
	.word    0x0380FFF4          ; 023A2CE4


Sub_023A2CE8::
; Contains a loop
; arm at 0x023A2CE8, 0x68 bytes
; calls: Sub_0239B2AC
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 023A2CE8 f8402de9
	ldr      r2, [pc, #0x58]          ; 023A2CEC 58209fe5
	mov      r7, r0                   ; 023A2CF0 0070a0e1
	ldr      r0, [r2]                 ; 023A2CF4 000092e5
	mov      r6, r1                   ; 023A2CF8 0160a0e1
	ldr      r5, [r0, #0x1a0]         ; 023A2CFC a05190e5
	mvn      r4, #0                   ; 023A2D00 0040e0e3
	b        .loc_023A2D38            ; 023A2D04 0b0000ea
.loc_023A2D08:
	ldrh     r0, [r5, #0x24]          ; 023A2D08 b402d5e1
	cmp      r0, r6                   ; 023A2D0C 060050e1
	bne      .loc_023A2D2C            ; 023A2D10 0500001a
	mov      r1, r7                   ; 023A2D14 0710a0e1
	add      r0, r5, #0x28            ; 023A2D18 280085e2
	bl       Sub_0239B2AC             ; 023A2D1C 62e1ffeb
	cmp      r0, #0                   ; 023A2D20 000050e3
	movne    r0, #1                   ; 023A2D24 0100a013
	bne      .loc_023A2D44            ; 023A2D28 0500001a
.loc_023A2D2C:
	mov      r0, r5                   ; 023A2D2C 0500a0e1
	bl       #0x33a88d8               ; 023A2D30 e81640eb
	mov      r5, r0                   ; 023A2D34 0050a0e1
.loc_023A2D38:
	cmp      r5, r4                   ; 023A2D38 040055e1
	bne      .loc_023A2D08            ; 023A2D3C f1ffff1a
	mov      r0, #0                   ; 023A2D40 0000a0e3
.loc_023A2D44:
	pop      {r3, r4, r5, r6, r7, lr} ; 023A2D44 f840bde8
	bx       lr                       ; 023A2D48 1eff2fe1
	.word    0x0380FFF4          ; 023A2D4C


Sub_023A2D50::
; Contains a loop
; arm at 0x023A2D50, 0x70 bytes
; calls: WifiRamWrite8, WifiRamRead8
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 023A2D50 f0412de9
	ldr      r1, [pc, #0x60]          ; 023A2D54 60109fe5
	mov      r7, #0                   ; 023A2D58 0070a0e3
	ldr      r1, [r1]                 ; 023A2D5C 001091e5
	mov      r8, r0                   ; 023A2D60 0080a0e1
	add      r4, r1, #0x344           ; 023A2D64 d14f81e2
	ldrh     r6, [r4, #0x1e]          ; 023A2D68 be61d4e1
	mov      r1, r7                   ; 023A2D6C 0710a0e1
	bl       WifiRamWrite8            ; 023A2D70 6ae3ffeb
	add      r0, r8, #1               ; 023A2D74 010088e2
	and      r1, r6, #0xff            ; 023A2D78 ff1006e2
	bl       WifiRamWrite8            ; 023A2D7C 67e3ffeb
	add      r5, r7, #2               ; 023A2D80 025087e2
	add      r4, r4, #0x20            ; 023A2D84 204084e2
	b        .loc_023A2DA8            ; 023A2D88 060000ea
.loc_023A2D8C:
	add      r0, r4, r7               ; 023A2D8C 070084e0
	bl       WifiRamRead8             ; 023A2D90 6de3ffeb
	mov      r1, r0                   ; 023A2D94 0010a0e1
	add      r0, r8, r5               ; 023A2D98 050088e0
	bl       WifiRamWrite8            ; 023A2D9C 5fe3ffeb
	add      r5, r5, #1               ; 023A2DA0 015085e2
	add      r7, r7, #1               ; 023A2DA4 017087e2
.loc_023A2DA8:
	cmp      r7, r6                   ; 023A2DA8 060057e1
	blo      .loc_023A2D8C            ; 023A2DAC f6ffff3a
	mov      r0, r5                   ; 023A2DB0 0500a0e1
	pop      {r4, r5, r6, r7, r8, lr} ; 023A2DB4 f041bde8
	bx       lr                       ; 023A2DB8 1eff2fe1
	.word    0x0380FFF4          ; 023A2DBC


Sub_023A2DC0::
; Contains a loop
; arm at 0x023A2DC0, 0x94 bytes
; calls: WifiRamWrite8
; called from 7 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 023A2DC0 f8432de9
	ldr      r2, [pc, #0x80]          ; 023A2DC4 80209fe5
	mov      r1, #1                   ; 023A2DC8 0110a0e3
	ldr      r2, [r2]                 ; 023A2DCC 002092e5
	mov      sb, r0                   ; 023A2DD0 0090a0e1
	add      r6, r2, #0x344           ; 023A2DD4 d16f82e2
	mov      r8, #0                   ; 023A2DD8 0080a0e3
	bl       WifiRamWrite8            ; 023A2DDC 4fe3ffeb
	ldr      r4, [pc, #0x68]          ; 023A2DE0 68409fe5
	add      r7, r8, #2               ; 023A2DE4 027088e2
	mov      r5, #1                   ; 023A2DE8 0150a0e3
.loc_023A2DEC:
	ldrh     r0, [r6, #0x62]          ; 023A2DEC b206d6e1
	tst      r0, r5, lsl r8           ; 023A2DF0 150810e1
	beq      .loc_023A2E24            ; 023A2DF4 0a00000a
	ldrh     r0, [r6, #0x60]          ; 023A2DF8 b006d6e1
	tst      r0, r5, lsl r8           ; 023A2DFC 150810e1
	lsl      r0, r8, #1               ; 023A2E00 8800a0e1
	ldrh     r1, [r4, r0]             ; 023A2E04 b01094e1
	add      r0, sb, r7               ; 023A2E08 070089e0
	beq      .loc_023A2E18            ; 023A2E0C 0100000a
	orr      r1, r1, #0x80            ; 023A2E10 801081e3
	b        .loc_023A2E18            ; 023A2E14 ffffffea
.loc_023A2E18:
	and      r1, r1, #0xff            ; 023A2E18 ff1001e2
	bl       WifiRamWrite8            ; 023A2E1C 3fe3ffeb
	add      r7, r7, #1               ; 023A2E20 017087e2
.loc_023A2E24:
	add      r8, r8, #1               ; 023A2E24 018088e2
	cmp      r8, #0x10                ; 023A2E28 100058e3
	blo      .loc_023A2DEC            ; 023A2E2C eeffff3a
	sub      r1, r7, #2               ; 023A2E30 021047e2
	add      r0, sb, #1               ; 023A2E34 010089e2
	and      r1, r1, #0xff            ; 023A2E38 ff1001e2
	bl       WifiRamWrite8            ; 023A2E3C 37e3ffeb
	mov      r0, r7                   ; 023A2E40 0700a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 023A2E44 f843bde8
	bx       lr                       ; 023A2E48 1eff2fe1
	.word    0x0380FFF4          ; 023A2E4C
	.word    0x027F5F20          ; 023A2E50


Sub_023A2E54::
; General logic (not yet identified)
; arm at 0x023A2E54, 0x31C bytes
; calls: Sub_0239C6DC, Sub_0239CDB8, Sub_023A2CE8, Sub_023A23A8, Sub_023A2BB0, WifiHw_023A1DA0, WifiHw_0239CB1C, Sub_0239CE58 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 023A2E54 f8432de9
	ldr      r0, [pc, #0x304]         ; 023A2E58 04039fe5
	ldr      r4, [r0]                 ; 023A2E5C 004090e5
	add      r7, r4, #0x17c           ; 023A2E60 5f7f84e2
	ldr      r5, [r7, #0x48]          ; 023A2E64 485097e5
	add      r1, r4, #4               ; 023A2E68 041084e2
	cmn      r5, #1                   ; 023A2E6C 010075e3
	add      r0, r4, #0x31c           ; 023A2E70 c70f84e2
	add      r6, r4, #0x344           ; 023A2E74 d16f84e2
	add      r1, r1, #0x400           ; 023A2E78 011b81e2
	beq      .loc_023A315C            ; 023A2E7C b600000a
	ldrh     r3, [r5, #0x24]          ; 023A2E80 b432d5e1
	mov      r2, #0                   ; 023A2E84 0020a0e3
	lsl      r3, r3, #0x17            ; 023A2E88 833ba0e1
	lsrs     r3, r3, #0x1f            ; 023A2E8C a33fb0e1
	beq      .loc_023A2E9C            ; 023A2E90 0100000a
	ldrh     r3, [r5, #0x34]          ; 023A2E94 b433d5e1
	b        .loc_023A2EA0            ; 023A2E98 000000ea
.loc_023A2E9C:
	ldrh     r3, [r5, #0x28]          ; 023A2E9C b832d5e1
.loc_023A2EA0:
	tst      r3, #1                   ; 023A2EA0 010013e3
	ldrh     r3, [r6, #8]             ; 023A2EA4 b830d6e1
	movne    r2, #1                   ; 023A2EA8 0120a013
	cmp      r3, #0x40                ; 023A2EAC 400053e3
	beq      .loc_023A2EF8            ; 023A2EB0 1000000a
	ldrh     r0, [r0, #0x1e]          ; 023A2EB4 be01d0e1
	lsl      r0, r0, #0x17            ; 023A2EB8 800ba0e1
	lsrs     r0, r0, #0x1f            ; 023A2EBC a00fb0e1
	cmpne    r2, #0                   ; 023A2EC0 00005213
	beq      .loc_023A2EE8            ; 023A2EC4 0700000a
	cmp      r3, #0x20                ; 023A2EC8 200053e3
	ldrheq   r0, [r6, #0x12]          ; 023A2ECC b201d601
	cmpeq    r0, #1                   ; 023A2ED0 01005003
	bne      .loc_023A2EE8            ; 023A2ED4 0300001a
	ldrh     r0, [r1]                 ; 023A2ED8 b000d1e1
	and      r0, r0, #0xf0            ; 023A2EDC f00000e2
	cmp      r0, #0x30                ; 023A2EE0 300050e3
	bne      .loc_023A2EF8            ; 023A2EE4 0300001a
.loc_023A2EE8:
	mov      r1, r5                   ; 023A2EE8 0510a0e1
	add      r0, r7, #0x48            ; 023A2EEC 480087e2
	bl       #0x33a8760               ; 023A2EF0 1a1640eb
	b        .loc_023A315C            ; 023A2EF4 980000ea
.loc_023A2EF8:
	cmp      r2, #0                   ; 023A2EF8 000052e3
	ldrne    r0, [r4, #0x56c]         ; 023A2EFC 6c059415
	mov      sb, #1                   ; 023A2F00 0190a0e3
	addne    r0, r0, #1               ; 023A2F04 01008012
	strne    r0, [r4, #0x56c]         ; 023A2F08 6c058415
	ldreq    r0, [r4, #0x568]         ; 023A2F0C 68059405
	addeq    r0, r0, #1               ; 023A2F10 01008002
	streq    r0, [r4, #0x568]         ; 023A2F14 68058405
	ldrh     r0, [r5, #0x18]          ; 023A2F18 b801d5e1
	ldr      r2, [r4, #0x564]         ; 023A2F1C 642594e5
	and      r1, r0, #0xf0            ; 023A2F20 f01000e2
	asr      r0, r1, #3               ; 023A2F24 c101a0e1
	add      r0, r1, r0, lsr #28      ; 023A2F28 200e81e0
	asr      r0, r0, #4               ; 023A2F2C 4002a0e1
	sub      r0, r0, #1               ; 023A2F30 010040e2
	add      r0, r2, r0               ; 023A2F34 000082e0
	str      r0, [r4, #0x564]         ; 023A2F38 640584e5
	ldrh     r2, [r6, #0xc]           ; 023A2F3C bc20d6e1
	cmp      r2, #1                   ; 023A2F40 010052e3
	beq      .loc_023A2F58            ; 023A2F44 0300000a
	cmp      r2, #2                   ; 023A2F48 020052e3
	cmpne    r2, #3                   ; 023A2F4C 03005213
	beq      .loc_023A3028            ; 023A2F50 3400000a
	b        .loc_023A30D0            ; 023A2F54 5d0000ea
.loc_023A2F58:
	ldrh     r0, [r5, #0x24]          ; 023A2F58 b402d5e1
	tst      r0, #1                   ; 023A2F5C 010010e3
	bne      .loc_023A30D0            ; 023A2F60 5a00001a
	add      r0, r5, #0x2e            ; 023A2F64 2e0085e2
	bl       Sub_0239C6DC             ; 023A2F68 dbe5ffeb
	mov      r8, r0                   ; 023A2F6C 0080a0e1
	cmp      r8, #0xff                ; 023A2F70 ff0058e3
	beq      .loc_023A2F84            ; 023A2F74 0200000a
	bl       Sub_0239CDB8             ; 023A2F78 8ee7ffeb
	cmp      r0, #0x40                ; 023A2F7C 400050e3
	beq      .loc_023A2FE8            ; 023A2F80 1800000a
.loc_023A2F84:
	mov      r0, r8                   ; 023A2F84 0800a0e1
	bl       Sub_0239CDB8             ; 023A2F88 8ae7ffeb
	cmp      r0, #0x30                ; 023A2F8C 300050e3
	add      r0, r5, #0x2e            ; 023A2F90 2e0085e2
	bne      .loc_023A2FB8            ; 023A2F94 0700001a
	mov      r1, #0xa0                ; 023A2F98 a010a0e3
	bl       Sub_023A2CE8             ; 023A2F9C 51ffffeb
	cmp      r0, #0                   ; 023A2FA0 000050e3
	bne      .loc_023A30D0            ; 023A2FA4 4900001a
	add      r0, r5, #0x2e            ; 023A2FA8 2e0085e2
	mov      r1, #7                   ; 023A2FAC 0710a0e3
	bl       Sub_023A23A8             ; 023A2FB0 fcfcffeb
	b        .loc_023A2FD8            ; 023A2FB4 070000ea
.loc_023A2FB8:
	mov      r1, #0xc0                ; 023A2FB8 c010a0e3
	bl       Sub_023A2CE8             ; 023A2FBC 49ffffeb
	cmp      r0, #0                   ; 023A2FC0 000050e3
	bne      .loc_023A30D0            ; 023A2FC4 4100001a
	add      r0, r5, #0x2e            ; 023A2FC8 2e0085e2
	mov      r1, #7                   ; 023A2FCC 0710a0e3
	mov      r2, #1                   ; 023A2FD0 0120a0e3
	bl       Sub_023A2BB0             ; 023A2FD4 f5feffeb
.loc_023A2FD8:
	cmp      r0, #0                   ; 023A2FD8 000050e3
	beq      .loc_023A30D0            ; 023A2FDC 3b00000a
	bl       WifiHw_023A1DA0          ; 023A2FE0 6efbffeb
	b        .loc_023A30D0            ; 023A2FE4 390000ea
.loc_023A2FE8:
	ldrh     r1, [r5, #0x24]          ; 023A2FE8 b412d5e1
	lsl      r0, r8, #0x10            ; 023A2FEC 0808a0e1
	lsl      r1, r1, #0x13            ; 023A2FF0 8119a0e1
	lsr      r0, r0, #0x10            ; 023A2FF4 2008a0e1
	lsr      r1, r1, #0x1f            ; 023A2FF8 a11fa0e1
	bl       WifiHw_0239CB1C          ; 023A2FFC c6e6ffeb
	mov      r0, r8                   ; 023A3000 0800a0e1
	bl       Sub_0239CE58             ; 023A3004 93e7ffeb
	ldrh     r1, [r5, #0x3a]          ; 023A3008 ba13d5e1
	cmp      r1, r0                   ; 023A300C 000051e1
	ldreq    r0, [r4, #0x57c]         ; 023A3010 7c059405
	addeq    r0, r0, #1               ; 023A3014 01008002
	streq    r0, [r4, #0x57c]         ; 023A3018 7c058405
	beq      .loc_023A30D0            ; 023A301C 2b00000a
	add      r0, r5, #0x28            ; 023A3020 280085e2
	b        .loc_023A30C4            ; 023A3024 260000ea
.loc_023A3028:
	ldrh     r1, [r5, #0x24]          ; 023A3028 b412d5e1
	tst      r1, #1                   ; 023A302C 010011e3
	bne      .loc_023A30D0            ; 023A3030 2600001a
	ldrh     r0, [r6, #0xe]           ; 023A3034 be00d6e1
	cmp      r0, #0                   ; 023A3038 000050e3
	beq      .loc_023A309C            ; 023A303C 1600000a
	tst      r1, #0x2000              ; 023A3040 020a11e3
	bne      .loc_023A309C            ; 023A3044 1400001a
	ldrh     r0, [r5, #0x28]          ; 023A3048 b802d5e1
	tst      r0, #1                   ; 023A304C 010010e3
	ldrhne   r1, [r6, #0x8e]          ; 023A3050 be18d611
	ldrne    r0, [pc, #0x10c]         ; 023A3054 0c019f15
	andne    r0, r1, r0               ; 023A3058 00000110
	strhne   r0, [r6, #0x8e]          ; 023A305C be08c611
	bne      .loc_023A3078            ; 023A3060 0400001a
	cmp      r2, #3                   ; 023A3064 030052e3
	ldrhne   r1, [r6, #0x8e]          ; 023A3068 be18d611
	ldrne    r0, [pc, #0xf8]          ; 023A306C f8009f15
	andne    r0, r1, r0               ; 023A3070 00000110
	strhne   r0, [r6, #0x8e]          ; 023A3074 be08c611
.loc_023A3078:
	ldrh     r0, [r6, #0x8e]          ; 023A3078 be08d6e1
	cmp      r0, #0                   ; 023A307C 000050e3
	ldrheq   r0, [r7, #0x20]          ; 023A3080 b002d701
	cmpeq    r0, #0                   ; 023A3084 00005003
	ldrheq   r0, [r7, #0x2c]          ; 023A3088 bc02d701
	cmpeq    r0, #0                   ; 023A308C 00005003
	bne      .loc_023A309C            ; 023A3090 0100001a
	mov      r0, #1                   ; 023A3094 0100a0e3
	bl       WifiHw_0239AB0C          ; 023A3098 9bdeffeb
.loc_023A309C:
	ldrh     r8, [r6, #0x88]          ; 023A309C b888d6e1
	mov      r0, r8                   ; 023A30A0 0800a0e1
	bl       Sub_0239CE58             ; 023A30A4 6be7ffeb
	ldrh     r1, [r5, #0x3a]          ; 023A30A8 ba13d5e1
	cmp      r1, r0                   ; 023A30AC 000051e1
	ldreq    r0, [r4, #0x57c]         ; 023A30B0 7c059405
	addeq    r0, r0, #1               ; 023A30B4 01008002
	streq    r0, [r4, #0x57c]         ; 023A30B8 7c058405
	beq      .loc_023A30D0            ; 023A30BC 0300000a
	add      r0, r5, #0x2e            ; 023A30C0 2e0085e2
.loc_023A30C4:
	add      r1, r5, #0x34            ; 023A30C4 341085e2
	bl       Sub_0239AF1C             ; 023A30C8 93dfffeb
	mov      sb, #0                   ; 023A30CC 0090a0e3
.loc_023A30D0:
	cmp      sb, #0                   ; 023A30D0 000059e3
	bne      .loc_023A3138            ; 023A30D4 1700001a
	lsl      r0, r8, #0x10            ; 023A30D8 0808a0e1
	lsr      r0, r0, #0x10            ; 023A30DC 2008a0e1
	strh     r0, [r5, #0x12]          ; 023A30E0 b201c5e1
	ldrh     r1, [r5, #0x22]          ; 023A30E4 b212d5e1
	and      r1, r1, #0xff            ; 023A30E8 ff1001e2
	bl       WifiHw_0239CAFC          ; 023A30EC 82e6ffeb
	ldrh     r1, [r5, #0x3a]          ; 023A30F0 ba13d5e1
	mov      r0, r8                   ; 023A30F4 0800a0e1
	bl       Sub_0239CC24             ; 023A30F8 c9e6ffeb
	mov      r0, r8                   ; 023A30FC 0800a0e1
	bl       Sub_0239CC64             ; 023A3100 d7e6ffeb
	ldrh     r1, [r5, #0x20]          ; 023A3104 b012d5e1
	mov      r0, #0x180               ; 023A3108 060da0e3
	sub      r1, r1, #0x18            ; 023A310C 181041e2
	strh     r1, [r5, #0x16]          ; 023A3110 b611c5e1
	strh     r0, [r5, #0xc]           ; 023A3114 bc00c5e1
	ldrh     r0, [r5, #0x16]          ; 023A3118 b601d5e1
	mov      r1, r5                   ; 023A311C 0510a0e1
	add      r0, r0, #0x2d            ; 023A3120 2d0080e2
	lsr      r2, r0, #1               ; 023A3124 a020a0e1
	add      r0, r7, #0x48            ; 023A3128 480087e2
	strh     r2, [r5, #0xe]           ; 023A312C be20c5e1
	bl       #0x33a8ba0               ; 023A3130 9a1640eb
	b        .loc_023A3144            ; 023A3134 020000ea
.loc_023A3138:
	mov      r1, r5                   ; 023A3138 0510a0e1
	add      r0, r7, #0x48            ; 023A313C 480087e2
	bl       #0x33a8760               ; 023A3140 861540eb
.loc_023A3144:
	ldrh     r0, [r7, #0x50]          ; 023A3144 b005d7e1
	cmp      r0, #0                   ; 023A3148 000050e3
	beq      .loc_023A315C            ; 023A314C 0200000a
	mov      r0, #2                   ; 023A3150 0200a0e3
	mov      r1, #6                   ; 023A3154 0610a0e3
	bl       #0x33a83f4               ; 023A3158 a51440eb
.loc_023A315C:
	pop      {r3, r4, r5, r6, r7, r8, sb, lr} ; 023A315C f843bde8
	bx       lr                       ; 023A3160 1eff2fe1
	.word    0x0380FFF4          ; 023A3164
	.word    0x0000FFFE          ; 023A3168
	.word    0x0000FFFD          ; 023A316C

