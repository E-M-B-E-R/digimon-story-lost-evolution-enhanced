; wifi_net/wifi_net_0205C8AC.s  0x0205C8AC-0x0205D890  (wifi_net)
; Nintendo WiFi / networking library code (identified by HTTP/UDP/DWC strings). Categories are heuristic.

	.text


WifiNet_0205C8AC::
; References strings: "%03d%03d" | "sdkver" | "userid"
; arm at 0x0205C8AC, 0x354 bytes, class: wifi_net
; calls: Sub_02004F8C, Strlen, Format_0205D5D0, Strlen_020201D4, Sub_0205D4F4
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0205C8AC f8402de9
	sub      sp, sp, #0x28            ; 0205C8B0 28d04de2
	mov      r7, r2                   ; 0205C8B4 0270a0e1
	mov      r4, r1                   ; 0205C8B8 0140a0e1
	mov      ip, #3                   ; 0205C8BC 03c0a0e3
	add      r6, sp, #4               ; 0205C8C0 04608de2
	mov      r5, r0                   ; 0205C8C4 0050a0e1
	; string "%03d%03d"
	ldr      r2, [pc, #0x2e8]         ; 0205C8C8 e8229fe5
	mov      r0, r6                   ; 0205C8CC 0600a0e1
	mov      r1, #0x21                ; 0205C8D0 2110a0e3
	mov      r3, #5                   ; 0205C8D4 0530a0e3
	str      ip, [sp]                 ; 0205C8D8 00c08de5
	bl       Sub_02004F8C             ; 0205C8DC aaa1feeb
	mov      r0, r6                   ; 0205C8E0 0600a0e1
	bl       Strlen                   ; 0205C8E4 4308ffeb
	mov      r3, r0                   ; 0205C8E8 0030a0e1
	; string "sdkver"
	ldr      r1, [pc, #0x2c8]         ; 0205C8EC c8129fe5
	mov      r2, r6                   ; 0205C8F0 0620a0e1
	mov      r0, r5                   ; 0205C8F4 0500a0e1
	bl       Format_0205D5D0          ; 0205C8F8 340300eb
	cmp      r0, #0                   ; 0205C8FC 000050e3
	addne    sp, sp, #0x28            ; 0205C900 28d08d12
	movne    r0, #0                   ; 0205C904 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0205C908 f880bd18
	mov      r0, r4                   ; 0205C90C 0400a0e1
	bl       Strlen                   ; 0205C910 3808ffeb
	mov      r3, r0                   ; 0205C914 0030a0e1
	; string "userid"
	ldr      r1, [pc, #0x2a0]         ; 0205C918 a0129fe5
	mov      r0, r5                   ; 0205C91C 0500a0e1
	mov      r2, r4                   ; 0205C920 0420a0e1
	bl       Format_0205D5D0          ; 0205C924 290300eb
	cmp      r0, #0                   ; 0205C928 000050e3
	addne    sp, sp, #0x28            ; 0205C92C 28d08d12
	movne    r0, #0                   ; 0205C930 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0205C934 f880bd18
	add      r0, r4, #0xe             ; 0205C938 0e0084e2
	bl       Strlen                   ; 0205C93C 2d08ffeb
	mov      r3, r0                   ; 0205C940 0030a0e1
	; string "passwd"
	ldr      r1, [pc, #0x278]         ; 0205C944 78129fe5
	mov      r0, r5                   ; 0205C948 0500a0e1
	add      r2, r4, #0xe             ; 0205C94C 0e2084e2
	bl       Format_0205D5D0          ; 0205C950 1e0300eb
	cmp      r0, #0                   ; 0205C954 000050e3
	addne    sp, sp, #0x28            ; 0205C958 28d08d12
	movne    r0, #0                   ; 0205C95C 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0205C960 f880bd18
	add      r0, r4, #0x41            ; 0205C964 410084e2
	bl       Strlen                   ; 0205C968 2208ffeb
	mov      r3, r0                   ; 0205C96C 0030a0e1
	; string "bssid"
	ldr      r1, [pc, #0x250]         ; 0205C970 50129fe5
	mov      r0, r5                   ; 0205C974 0500a0e1
	add      r2, r4, #0x41            ; 0205C978 412084e2
	bl       Format_0205D5D0          ; 0205C97C 130300eb
	cmp      r0, #0                   ; 0205C980 000050e3
	addne    sp, sp, #0x28            ; 0205C984 28d08d12
	movne    r0, #0                   ; 0205C988 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0205C98C f880bd18
	add      r0, r4, #0x6f            ; 0205C990 6f0084e2
	bl       Strlen                   ; 0205C994 1708ffeb
	mov      r3, r0                   ; 0205C998 0030a0e1
	; string "apinfo"
	ldr      r1, [pc, #0x228]         ; 0205C99C 28129fe5
	mov      r0, r5                   ; 0205C9A0 0500a0e1
	add      r2, r4, #0x6f            ; 0205C9A4 6f2084e2
	bl       Format_0205D5D0          ; 0205C9A8 080300eb
	cmp      r0, #0                   ; 0205C9AC 000050e3
	addne    sp, sp, #0x28            ; 0205C9B0 28d08d12
	movne    r0, #0                   ; 0205C9B4 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0205C9B8 f880bd18
	add      r0, r4, #0x15            ; 0205C9BC 150084e2
	bl       Strlen                   ; 0205C9C0 0c08ffeb
	mov      r3, r0                   ; 0205C9C4 0030a0e1
	; string "gamecd"
	ldr      r1, [pc, #0x200]         ; 0205C9C8 00129fe5
	mov      r0, r5                   ; 0205C9CC 0500a0e1
	add      r2, r4, #0x15            ; 0205C9D0 152084e2
	bl       Format_0205D5D0          ; 0205C9D4 fd0200eb
	cmp      r0, #0                   ; 0205C9D8 000050e3
	addne    sp, sp, #0x28            ; 0205C9DC 28d08d12
	movne    r0, #0                   ; 0205C9E0 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0205C9E4 f880bd18
	add      r0, r4, #0x1a            ; 0205C9E8 1a0084e2
	bl       Strlen                   ; 0205C9EC 0108ffeb
	mov      r3, r0                   ; 0205C9F0 0030a0e1
	; string "makercd"
	ldr      r1, [pc, #0x1d8]         ; 0205C9F4 d8119fe5
	mov      r0, r5                   ; 0205C9F8 0500a0e1
	add      r2, r4, #0x1a            ; 0205C9FC 1a2084e2
	bl       Format_0205D5D0          ; 0205CA00 f20200eb
	cmp      r0, #0                   ; 0205CA04 000050e3
	addne    sp, sp, #0x28            ; 0205CA08 28d08d12
	movne    r0, #0                   ; 0205CA0C 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0205CA10 f880bd18
	add      r0, r4, #0x1d            ; 0205CA14 1d0084e2
	bl       Strlen                   ; 0205CA18 f607ffeb
	mov      r3, r0                   ; 0205CA1C 0030a0e1
	; string "unitcd"
	ldr      r1, [pc, #0x1b0]         ; 0205CA20 b0119fe5
	mov      r0, r5                   ; 0205CA24 0500a0e1
	add      r2, r4, #0x1d            ; 0205CA28 1d2084e2
	bl       Format_0205D5D0          ; 0205CA2C e70200eb
	cmp      r0, #0                   ; 0205CA30 000050e3
	addne    sp, sp, #0x28            ; 0205CA34 28d08d12
	movne    r0, #0                   ; 0205CA38 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0205CA3C f880bd18
	add      r0, r4, #0x1f            ; 0205CA40 1f0084e2
	bl       Strlen                   ; 0205CA44 eb07ffeb
	mov      r3, r0                   ; 0205CA48 0030a0e1
	; string "macadr"
	ldr      r1, [pc, #0x188]         ; 0205CA4C 88119fe5
	mov      r0, r5                   ; 0205CA50 0500a0e1
	add      r2, r4, #0x1f            ; 0205CA54 1f2084e2
	bl       Format_0205D5D0          ; 0205CA58 dc0200eb
	cmp      r0, #0                   ; 0205CA5C 000050e3
	addne    sp, sp, #0x28            ; 0205CA60 28d08d12
	movne    r0, #0                   ; 0205CA64 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0205CA68 f880bd18
	add      r0, r4, #0x2c            ; 0205CA6C 2c0084e2
	bl       Strlen                   ; 0205CA70 e007ffeb
	mov      r3, r0                   ; 0205CA74 0030a0e1
	; string "lang"
	ldr      r1, [pc, #0x160]         ; 0205CA78 60119fe5
	mov      r0, r5                   ; 0205CA7C 0500a0e1
	add      r2, r4, #0x2c            ; 0205CA80 2c2084e2
	bl       Format_0205D5D0          ; 0205CA84 d10200eb
	cmp      r0, #0                   ; 0205CA88 000050e3
	addne    sp, sp, #0x28            ; 0205CA8C 28d08d12
	movne    r0, #0                   ; 0205CA90 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0205CA94 f880bd18
	add      r0, r4, #0x2f            ; 0205CA98 2f0084e2
	bl       Strlen                   ; 0205CA9C d507ffeb
	mov      r3, r0                   ; 0205CAA0 0030a0e1
	; string "birth"
	ldr      r1, [pc, #0x138]         ; 0205CAA4 38119fe5
	mov      r0, r5                   ; 0205CAA8 0500a0e1
	add      r2, r4, #0x2f            ; 0205CAAC 2f2084e2
	bl       Format_0205D5D0          ; 0205CAB0 c60200eb
	cmp      r0, #0                   ; 0205CAB4 000050e3
	addne    sp, sp, #0x28            ; 0205CAB8 28d08d12
	movne    r0, #0                   ; 0205CABC 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0205CAC0 f880bd18
	add      r0, r4, #0x34            ; 0205CAC4 340084e2
	bl       Strlen                   ; 0205CAC8 ca07ffeb
	mov      r3, r0                   ; 0205CACC 0030a0e1
	; string "devtime"
	ldr      r1, [pc, #0x110]         ; 0205CAD0 10119fe5
	mov      r0, r5                   ; 0205CAD4 0500a0e1
	add      r2, r4, #0x34            ; 0205CAD8 342084e2
	bl       Format_0205D5D0          ; 0205CADC bb0200eb
	cmp      r0, #0                   ; 0205CAE0 000050e3
	addne    sp, sp, #0x28            ; 0205CAE4 28d08d12
	movne    r0, #0                   ; 0205CAE8 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0205CAEC f880bd18
	add      r0, r4, #0x7e            ; 0205CAF0 7e0084e2
	bl       Strlen_020201D4          ; 0205CAF4 b60dffeb
	mov      r3, r0                   ; 0205CAF8 0030a0e1
	; string "devname"
	ldr      r1, [pc, #0xe8]          ; 0205CAFC e8109fe5
	mov      r0, r5                   ; 0205CB00 0500a0e1
	add      r2, r4, #0x7e            ; 0205CB04 7e2084e2
	lsl      r3, r3, #1               ; 0205CB08 8330a0e1
	bl       Format_0205D5D0          ; 0205CB0C af0200eb
	cmp      r0, #0                   ; 0205CB10 000050e3
	addne    sp, sp, #0x28            ; 0205CB14 28d08d12
	movne    r0, #0                   ; 0205CB18 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0205CB1C f880bd18
	cmp      r7, #1                   ; 0205CB20 010057e3
	bne      .loc_0205CB54            ; 0205CB24 0a00001a
	add      r0, r4, #0x4e            ; 0205CB28 4e0084e2
	bl       Strlen                   ; 0205CB2C b107ffeb
	mov      r3, r0                   ; 0205CB30 0030a0e1
	; string "ssid"
	ldr      r1, [pc, #0xb4]          ; 0205CB34 b4109fe5
	mov      r0, r5                   ; 0205CB38 0500a0e1
	add      r2, r4, #0x4e            ; 0205CB3C 4e2084e2
	bl       Format_0205D5D0          ; 0205CB40 a20200eb
	cmp      r0, #0                   ; 0205CB44 000050e3
	addne    sp, sp, #0x28            ; 0205CB48 28d08d12
	movne    r0, #0                   ; 0205CB4C 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0205CB50 f880bd18
.loc_0205CB54:
	add      r6, sp, #4               ; 0205CB54 04608de2
	mov      ip, #3                   ; 0205CB58 03c0a0e3
	; string "Nitro WiFi SDK/%d.%d"
	ldr      r2, [pc, #0x90]          ; 0205CB5C 90209fe5
	mov      r0, r6                   ; 0205CB60 0600a0e1
	mov      r1, #0x21                ; 0205CB64 2110a0e3
	mov      r3, #5                   ; 0205CB68 0530a0e3
	str      ip, [sp]                 ; 0205CB6C 00c08de5
	bl       Sub_02004F8C             ; 0205CB70 05a1feeb
	; string "User-Agent"
	ldr      r1, [pc, #0x7c]          ; 0205CB74 7c109fe5
	mov      r0, r5                   ; 0205CB78 0500a0e1
	mov      r2, r6                   ; 0205CB7C 0620a0e1
	bl       Sub_0205D4F4             ; 0205CB80 5b0200eb
	cmp      r0, #0                   ; 0205CB84 000050e3
	addne    sp, sp, #0x28            ; 0205CB88 28d08d12
	movne    r0, #0                   ; 0205CB8C 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0205CB90 f880bd18
	; string "HTTP_X_GAMECD"
	ldr      r1, [pc, #0x60]          ; 0205CB94 60109fe5
	mov      r0, r5                   ; 0205CB98 0500a0e1
	add      r2, r4, #0x15            ; 0205CB9C 152084e2
	bl       Sub_0205D4F4             ; 0205CBA0 530200eb
	cmp      r0, #0                   ; 0205CBA4 000050e3
	moveq    r0, #1                   ; 0205CBA8 0100a003
	movne    r0, #0                   ; 0205CBAC 0000a013
	add      sp, sp, #0x28            ; 0205CBB0 28d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0205CBB4 f880bde8
	; ptr to string "%03d%03d"
	.word    0x02150308          ; 0205CBB8
	; ptr to string "sdkver"
	.word    0x02150314          ; 0205CBBC
	; ptr to string "userid"
	.word    0x0215031C          ; 0205CBC0
	; ptr to string "passwd"
	.word    0x02150324          ; 0205CBC4
	; ptr to string "bssid"
	.word    0x0215032C          ; 0205CBC8
	; ptr to string "apinfo"
	.word    0x02150334          ; 0205CBCC
	; ptr to string "gamecd"
	.word    0x0215033C          ; 0205CBD0
	; ptr to string "makercd"
	.word    0x02150344          ; 0205CBD4
	; ptr to string "unitcd"
	.word    0x0215034C          ; 0205CBD8
	; ptr to string "macadr"
	.word    0x02150354          ; 0205CBDC
	; ptr to string "lang"
	.word    0x0215035C          ; 0205CBE0
	; ptr to string "birth"
	.word    0x02150364          ; 0205CBE4
	; ptr to string "devtime"
	.word    0x0215036C          ; 0205CBE8
	; ptr to string "devname"
	.word    0x02150374          ; 0205CBEC
	; ptr to string "ssid"
	.word    0x0215037C          ; 0205CBF0
	; ptr to string "Nitro WiFi SDK/%d.%d"
	.word    0x02150384          ; 0205CBF4
	; ptr to string "User-Agent"
	.word    0x0215039C          ; 0205CBF8
	; ptr to string "HTTP_X_GAMECD"
	.word    0x021503A8          ; 0205CBFC


WifiNet_0205CC00::
; General logic (not yet identified)
; arm at 0x0205CC00, 0x110 bytes, class: wifi_net
; calls: MiCpuFill8, Sub_0205D768, WifiNet_0205D890, Sub_0205D434
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0205CC00 f8402de9
	mov      r6, r1                   ; 0205CC04 0160a0e1
	mov      r4, #0                   ; 0205CC08 0040a0e3
	ldr      r2, [pc, #0xf0]          ; 0205CC0C f0209fe5
	mov      r7, r0                   ; 0205CC10 0070a0e1
	mov      r1, r4                   ; 0205CC14 0410a0e1
	ldr      r5, [r6, #0xc]           ; 0205CC18 0c5096e5
	bl       MiCpuFill8               ; 0205CC1C d9acfeeb
	add      r1, r7, #4               ; 0205CC20 041087e2
	sub      r2, r4, #1               ; 0205CC24 012044e2
	add      r0, r7, #0x1000          ; 0205CC28 010a87e2
	mov      lr, r6                   ; 0205CC2C 06e0a0e1
	str      r2, [r0, #0xa6c]         ; 0205CC30 6c2a80e5
	str      r2, [r0, #0xa70]         ; 0205CC34 702a80e5
	add      ip, r1, #0x1000          ; 0205CC38 01ca81e2
	ldm      lr!, {r0, r1, r2, r3}    ; 0205CC3C 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 0205CC40 0f00ace8
	ldm      lr, {r0, r1, r2}         ; 0205CC44 07009ee8
	stm      ip, {r0, r1, r2}         ; 0205CC48 07008ce8
	ldr      r1, [pc, #0xb4]          ; 0205CC4C b4109fe5
	mov      r0, r4                   ; 0205CC50 0400a0e1
	blx      r5                       ; 0205CC54 35ff2fe1
	add      r1, r7, #0x1000          ; 0205CC58 011a87e2
	cmp      r0, #0                   ; 0205CC5C 000050e3
	str      r0, [r1, #0xa08]         ; 0205CC60 080a81e5
	moveq    r0, #1                   ; 0205CC64 0100a003
	streq    r0, [r1, #0x20]          ; 0205CC68 20008105
	popeq    {r3, r4, r5, r6, r7, pc} ; 0205CC6C f880bd08
	ldr      r1, [pc, #0x94]          ; 0205CC70 94109fe5
	mov      r0, r4                   ; 0205CC74 0400a0e1
	blx      r5                       ; 0205CC78 35ff2fe1
	add      r2, r7, #0x1000          ; 0205CC7C 012a87e2
	str      r0, [r2, #0xa0c]         ; 0205CC80 0c0a82e5
	cmp      r0, #0                   ; 0205CC84 000050e3
	moveq    r0, #1                   ; 0205CC88 0100a003
	streq    r0, [r2, #0x20]          ; 0205CC8C 20008205
	popeq    {r3, r4, r5, r6, r7, pc} ; 0205CC90 f880bd08
	add      r1, r7, #0x244           ; 0205CC94 911f87e2
	ldr      r2, [r2, #0xc]           ; 0205CC98 0c2092e5
	mov      r0, r7                   ; 0205CC9C 0700a0e1
	add      r1, r1, #0x1800          ; 0205CCA0 061b81e2
	bl       Sub_0205D768             ; 0205CCA4 af0200eb
	cmp      r0, #0                   ; 0205CCA8 000050e3
	addeq    r1, r7, #0x1000          ; 0205CCAC 011a8702
	moveq    r0, #1                   ; 0205CCB0 0100a003
	streq    r0, [r1, #0x20]          ; 0205CCB4 20008105
	popeq    {r3, r4, r5, r6, r7, pc} ; 0205CCB8 f880bd08
	ldr      r1, [r6]                 ; 0205CCBC 001096e5
	mov      r0, r7                   ; 0205CCC0 0700a0e1
	bl       WifiNet_0205D890         ; 0205CCC4 f10200eb
	cmp      r0, #0                   ; 0205CCC8 000050e3
	addeq    r1, r7, #0x1000          ; 0205CCCC 011a8702
	moveq    r0, #1                   ; 0205CCD0 0100a003
	streq    r0, [r1, #0x20]          ; 0205CCD4 20008105
	popeq    {r3, r4, r5, r6, r7, pc} ; 0205CCD8 f880bd08
	mov      r0, r7                   ; 0205CCDC 0700a0e1
	bl       Sub_0205D434             ; 0205CCE0 d30100eb
	add      r1, r7, #0x1000          ; 0205CCE4 011a87e2
	str      r0, [r1, #0x20]          ; 0205CCE8 200081e5
	cmp      r0, #0                   ; 0205CCEC 000050e3
	moveq    r0, #0xff                ; 0205CCF0 ff00a003
	strbeq   r0, [r1]                 ; 0205CCF4 0000c105
	add      r0, r7, #0x1000          ; 0205CCF8 010a87e2
	ldr      r0, [r0, #0x20]          ; 0205CCFC 200090e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0205CD00 f880bde8
	.word    0x00001C50          ; 0205CD04
	.word    0x00000B68          ; 0205CD08
	.word    0x000005EA          ; 0205CD0C


Sub_0205CD10::
; References strings: "Connection" | "close" | "Content-Length"
; arm at 0x0205CD10, 0x9C bytes
; calls: Sub_0205D4F4, Memcpy_0201ECDC, Strlen, Sub_02004F8C
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0205CD10 38402de9
	sub      sp, sp, #8               ; 0205CD14 08d04de2
	; string "Connection"
	ldr      r1, [pc, #0x78]          ; 0205CD18 78109fe5
	; string "close"
	ldr      r2, [pc, #0x78]          ; 0205CD1C 78209fe5
	mov      r5, r0                   ; 0205CD20 0050a0e1
	bl       Sub_0205D4F4             ; 0205CD24 f20100eb
	cmp      r0, #0                   ; 0205CD28 000050e3
	addne    sp, sp, #8               ; 0205CD2C 08d08d12
	movne    r0, #1                   ; 0205CD30 0100a013
	popne    {r3, r4, r5, pc}         ; 0205CD34 3880bd18
	add      r0, r5, #0x1000          ; 0205CD38 010a85e2
	ldr      r0, [r0, #0xa34]         ; 0205CD3C 340a90e5
	; ptr 0x021503FC
	ldr      r1, [pc, #0x58]          ; 0205CD40 58109fe5
	bl       Memcpy_0201ECDC          ; 0205CD44 e407ffeb
	add      r0, r0, #4               ; 0205CD48 040080e2
	bl       Strlen                   ; 0205CD4C 2907ffeb
	movs     r3, r0                   ; 0205CD50 0030b0e1
	beq      .loc_0205CD8C            ; 0205CD54 0c00000a
	add      r4, sp, #0               ; 0205CD58 00408de2
	; ptr 0x02150404
	ldr      r2, [pc, #0x40]          ; 0205CD5C 40209fe5
	mov      r0, r4                   ; 0205CD60 0400a0e1
	mov      r1, #7                   ; 0205CD64 0710a0e3
	bl       Sub_02004F8C             ; 0205CD68 87a0feeb
	; string "Content-Length"
	ldr      r1, [pc, #0x34]          ; 0205CD6C 34109fe5
	mov      r0, r5                   ; 0205CD70 0500a0e1
	mov      r2, r4                   ; 0205CD74 0420a0e1
	bl       Sub_0205D4F4             ; 0205CD78 dd0100eb
	cmp      r0, #0                   ; 0205CD7C 000050e3
	addne    sp, sp, #8               ; 0205CD80 08d08d12
	movne    r0, #1                   ; 0205CD84 0100a013
	popne    {r3, r4, r5, pc}         ; 0205CD88 3880bd18
.loc_0205CD8C:
	mov      r0, #0                   ; 0205CD8C 0000a0e3
	add      sp, sp, #8               ; 0205CD90 08d08de2
	pop      {r3, r4, r5, pc}         ; 0205CD94 3880bde8
	; ptr to string "Connection"
	.word    0x021503E8          ; 0205CD98
	; ptr to string "close"
	.word    0x021503F4          ; 0205CD9C
	.word    0x021503FC          ; 0205CDA0
	.word    0x02150404          ; 0205CDA4
	; ptr to string "Content-Length"
	.word    0x02150408          ; 0205CDA8


Sub_0205CDAC::
; General logic (not yet identified)
; arm at 0x0205CDAC, 0xBC bytes
; calls: Sub_02005E68, Sub_02005698, Sub_020053CC, Sub_02005764
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0205CDAC 70402de9
	sub      sp, sp, #8               ; 0205CDB0 08d04de2
	mov      r6, r0                   ; 0205CDB4 0060a0e1
	add      r0, r6, #0x34            ; 0205CDB8 340086e2
	add      r2, r6, #0x1000          ; 0205CDBC 012a86e2
	mov      r4, #0                   ; 0205CDC0 0040a0e3
	add      r0, r0, #0x1c00          ; 0205CDC4 070b80e2
	mov      r5, r1                   ; 0205CDC8 0150a0e1
	str      r4, [r2, #0xc4c]         ; 0205CDCC 4c4c82e5
	bl       Sub_02005E68             ; 0205CDD0 24a4feeb
	add      r0, r6, #0x254           ; 0205CDD4 950f86e2
	add      r0, r0, #0x1800          ; 0205CDD8 060b80e2
	bl       Sub_02005E68             ; 0205CDDC 21a4feeb
	add      r0, r6, #0x1000          ; 0205CDE0 010a86e2
	ldr      r0, [r0, #0x18]          ; 0205CDE4 180090e5
	cmp      r0, #1                   ; 0205CDE8 010050e3
	ldreq    r0, [pc, #0x6c]          ; 0205CDEC 6c009f05
	moveq    r1, #1                   ; 0205CDF0 0110a003
	streq    r1, [r0]                 ; 0205CDF4 00108005
	ldrne    r0, [pc, #0x60]          ; 0205CDF8 60009f15
	strne    r4, [r0]                 ; 0205CDFC 00408015
	add      r0, r6, #0x1000          ; 0205CE00 010a86e2
	ldr      r0, [r0, #0xbe0]         ; 0205CE04 e00b90e5
	cmp      r0, #0                   ; 0205CE08 000050e3
	beq      .loc_0205CE28            ; 0205CE0C 0500000a
	add      r0, r6, #0x374           ; 0205CE10 dd0f86e2
	add      r0, r0, #0x1800          ; 0205CE14 060b80e2
	bl       Sub_02005698             ; 0205CE18 1ea2feeb
	cmp      r0, #0                   ; 0205CE1C 000050e3
	addeq    sp, sp, #8               ; 0205CE20 08d08d02
	popeq    {r4, r5, r6, pc}         ; 0205CE24 7080bd08
.loc_0205CE28:
	add      r0, r6, #0x374           ; 0205CE28 dd0f86e2
	mov      r1, #0x1000              ; 0205CE2C 011aa0e3
	str      r1, [sp]                 ; 0205CE30 00108de5
	; func pointer
	ldr      r1, [pc, #0x28]          ; 0205CE34 28109fe5
	mov      r2, r6                   ; 0205CE38 0620a0e1
	add      r0, r0, #0x1800          ; 0205CE3C 060b80e2
	add      r3, r6, #0x1000          ; 0205CE40 013a86e2
	str      r5, [sp, #4]             ; 0205CE44 04508de5
	bl       Sub_020053CC             ; 0205CE48 5fa1feeb
	add      r0, r6, #0x374           ; 0205CE4C dd0f86e2
	add      r0, r0, #0x1800          ; 0205CE50 060b80e2
	bl       Sub_02005764             ; 0205CE54 42a2feeb
	add      sp, sp, #8               ; 0205CE58 08d08de2
	pop      {r4, r5, r6, pc}         ; 0205CE5C 7080bde8
	.word    0x02168E40          ; 0205CE60
	; func pointer -> Sub_0205D07C
	.word    0x0205D07C          ; 0205CE64


Sub_0205CE68::
; General logic (not yet identified)
; arm at 0x0205CE68, 0x40 bytes
; calls: Sub_02005E8C, Thunk_02005EDC
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0205CE68 10402de9
	mov      r4, r0                   ; 0205CE6C 0040a0e1
	add      r0, r4, #0x1000          ; 0205CE70 010a84e2
	ldrb     r0, [r0]                 ; 0205CE74 0000d0e5
	cmp      r0, #0xff                ; 0205CE78 ff0050e3
	popne    {r4, pc}                 ; 0205CE7C 1080bd18
	add      r0, r4, #0x34            ; 0205CE80 340084e2
	add      r0, r0, #0x1c00          ; 0205CE84 070b80e2
	bl       Sub_02005E8C             ; 0205CE88 ffa3feeb
	add      r0, r4, #0x34            ; 0205CE8C 340084e2
	add      r1, r4, #0x1000          ; 0205CE90 011a84e2
	mov      r2, #1                   ; 0205CE94 0120a0e3
	add      r0, r0, #0x1c00          ; 0205CE98 070b80e2
	str      r2, [r1, #0xc4c]         ; 0205CE9C 4c2c81e5
	bl       Thunk_02005EDC           ; 0205CEA0 0da4feeb
	pop      {r4, pc}                 ; 0205CEA4 1080bde8


Sub_0205CEA8::
; General logic (not yet identified)
; arm at 0x0205CEA8, 0x78 bytes
; calls: Display_020075D8, Sub_020762E8, Sub_02005E8C, Thunk_02005EDC, Sub_02005934
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0205CEA8 10402de9
	mov      r4, r0                   ; 0205CEAC 0040a0e1
	add      r0, r4, #0x1000          ; 0205CEB0 010a84e2
	ldr      r0, [r0, #0x130]         ; 0205CEB4 300190e5
	cmp      r0, #1                   ; 0205CEB8 010050e3
	bne      .loc_0205CEDC            ; 0205CEBC 0600001a
	add      r0, r4, #0xa10           ; 0205CEC0 a10e84e2
	add      r0, r0, #0x1000          ; 0205CEC4 010a80e2
	bl       Display_020075D8         ; 0205CEC8 c2a9feeb
	add      r0, r4, #0xa10           ; 0205CECC a10e84e2
	add      r0, r0, #0x1000          ; 0205CED0 010a80e2
	mov      r1, #0x20                ; 0205CED4 2010a0e3
	bl       Sub_020762E8             ; 0205CED8 026500eb
.loc_0205CEDC:
	add      r0, r4, #0x34            ; 0205CEDC 340084e2
	add      r0, r0, #0x1c00          ; 0205CEE0 070b80e2
	bl       Sub_02005E8C             ; 0205CEE4 e8a3feeb
	add      r0, r4, #0x1000          ; 0205CEE8 010a84e2
	ldr      r0, [r0, #0xc4c]         ; 0205CEEC 4c0c90e5
	cmp      r0, #1                   ; 0205CEF0 010050e3
	add      r0, r4, #0x34            ; 0205CEF4 340084e2
	add      r0, r0, #0x1c00          ; 0205CEF8 070b80e2
	bne      .loc_0205CF0C            ; 0205CEFC 0200001a
	bl       Thunk_02005EDC           ; 0205CF00 f5a3feeb
	mov      r0, #0                   ; 0205CF04 0000a0e3
	pop      {r4, pc}                 ; 0205CF08 1080bde8
.loc_0205CF0C:
	bl       Thunk_02005EDC           ; 0205CF0C f2a3feeb
	mov      r0, #0xa                 ; 0205CF10 0a00a0e3
	bl       Sub_02005934             ; 0205CF14 86a2feeb
	mov      r0, #1                   ; 0205CF18 0100a0e3
	pop      {r4, pc}                 ; 0205CF1C 1080bde8


Sub_0205CF20::
; General logic (not yet identified)
; arm at 0x0205CF20, 0x58 bytes
; calls: MiCpuFill8, Sub_02054288
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0205CF20 10402de9
	mov      r4, r0                   ; 0205CF24 0040a0e1
	add      r0, r4, #0x138           ; 0205CF28 4e0f84e2
	add      r0, r0, #0x1000          ; 0205CF2C 010a80e2
	mov      r1, #0                   ; 0205CF30 0010a0e3
	mov      r2, #0xa0                ; 0205CF34 a020a0e3
	bl       MiCpuFill8               ; 0205CF38 12acfeeb
	add      r1, r4, #0x1000          ; 0205CF3C 011a84e2
	add      r0, r4, #0x138           ; 0205CF40 4e0f84e2
	ldr      ip, [r1, #0xa08]         ; 0205CF44 08ca91e5
	ldr      r2, [r1, #0xa0c]         ; 0205CF48 0c2a91e5
	ldr      lr, [pc, #0x1c]          ; 0205CF4C 1ce09fe5
	ldr      r3, [pc, #0x1c]          ; 0205CF50 1c309fe5
	add      r0, r0, #0x1000          ; 0205CF54 010a80e2
	str      lr, [r1, #0x180]         ; 0205CF58 80e181e5
	str      ip, [r1, #0x184]         ; 0205CF5C 84c181e5
	str      r3, [r1, #0x18c]         ; 0205CF60 8c3181e5
	str      r2, [r1, #0x190]         ; 0205CF64 902181e5
	bl       Sub_02054288             ; 0205CF68 c6dcffeb
	pop      {r4, pc}                 ; 0205CF6C 1080bde8
	.word    0x00000B68          ; 0205CF70
	.word    0x000005EA          ; 0205CF74


Sub_0205CF78::
; Leaf function (calls nothing)
; arm at 0x0205CF78, 0x14 bytes
; called from 1 known site(s)
	.arm
	add      r0, r0, #0x1000          ; 0205CF78 010a80e2
	ldr      r0, [r0, #0x124]         ; 0205CF7C 240190e5
	; func pointer
	ldr      ip, [pc]                 ; 0205CF80 00c09fe5
	bx       ip                       ; 0205CF84 1cff2fe1
	; func pointer -> Sub_020560DC
	.word    0x020560DC          ; 0205CF88


Sub_0205CF8C::
; References strings: "Content-Length: "
; arm at 0x0205CF8C, 0xF0 bytes
; calls: Memcpy_0201ECDC, Sub_02005E8C, Thunk_02005EDC, Strlen, Sub_020201C0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0205CF8C f0412de9
	mov      r5, r0                   ; 0205CF90 0050a0e1
	add      r0, r5, #0x1000          ; 0205CF94 010a85e2
	ldr      r7, [r0, #0xa44]         ; 0205CF98 447a90e5
	; ptr 0x021503FC
	ldr      r6, [pc, #0xcc]          ; 0205CF9C cc609fe5
	add      r2, r5, #0x244           ; 0205CFA0 912f85e2
	mov      r0, r7                   ; 0205CFA4 0700a0e1
	mov      r1, r6                   ; 0205CFA8 0610a0e1
	add      r4, r2, #0x1800          ; 0205CFAC 064b82e2
	bl       Memcpy_0201ECDC          ; 0205CFB0 4907ffeb
	cmp      r0, #0                   ; 0205CFB4 000050e3
	moveq    r0, #0                   ; 0205CFB8 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 0205CFBC f081bd08
	mov      r0, r7                   ; 0205CFC0 0700a0e1
	mov      r1, r6                   ; 0205CFC4 0610a0e1
	bl       Memcpy_0201ECDC          ; 0205CFC8 4307ffeb
	add      r1, r5, #0x254           ; 0205CFCC 951f85e2
	add      r6, r0, #4               ; 0205CFD0 046080e2
	add      r0, r1, #0x1800          ; 0205CFD4 060b81e2
	bl       Sub_02005E8C             ; 0205CFD8 aba3feeb
	ldr      r1, [r4, #4]             ; 0205CFDC 041094e5
	add      r0, r5, #0x254           ; 0205CFE0 950f85e2
	sub      r2, r1, r6               ; 0205CFE4 062041e0
	add      r1, r5, #0x1000          ; 0205CFE8 011a85e2
	add      r0, r0, #0x1800          ; 0205CFEC 060b80e2
	str      r2, [r1, #0xa70]         ; 0205CFF0 702a81e5
	bl       Thunk_02005EDC           ; 0205CFF4 b8a3feeb
	; string "Content-Length: "
	ldr      r6, [pc, #0x74]          ; 0205CFF8 74609fe5
	ldr      r0, [r4]                 ; 0205CFFC 000094e5
	mov      r1, r6                   ; 0205D000 0610a0e1
	bl       Memcpy_0201ECDC          ; 0205D004 3407ffeb
	movs     r8, r0                   ; 0205D008 0080b0e1
	moveq    r0, #1                   ; 0205D00C 0100a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 0205D010 f081bd08
	mov      r0, r6                   ; 0205D014 0600a0e1
	bl       Strlen                   ; 0205D018 7606ffeb
	mov      r7, r0                   ; 0205D01C 0070a0e1
	; ptr 0x0215042C
	ldr      r1, [pc, #0x50]          ; 0205D020 50109fe5
	add      r0, r8, r7               ; 0205D024 070088e0
	bl       Memcpy_0201ECDC          ; 0205D028 2b07ffeb
	mov      r6, r0                   ; 0205D02C 0060a0e1
	add      r0, r5, #0x254           ; 0205D030 950f85e2
	ldrsb    r4, [r6]                 ; 0205D034 d040d6e1
	mov      r1, #0                   ; 0205D038 0010a0e3
	add      r0, r0, #0x1800          ; 0205D03C 060b80e2
	strb     r1, [r6]                 ; 0205D040 0010c6e5
	bl       Sub_02005E8C             ; 0205D044 90a3feeb
	add      r0, r8, r7               ; 0205D048 070088e0
	bl       Sub_020201C0             ; 0205D04C 5b0cffeb
	add      r1, r5, #0x1000          ; 0205D050 011a85e2
	add      r2, r5, #0x254           ; 0205D054 952f85e2
	str      r0, [r1, #0xa6c]         ; 0205D058 6c0a81e5
	add      r0, r2, #0x1800          ; 0205D05C 060b82e2
	bl       Thunk_02005EDC           ; 0205D060 9da3feeb
	strb     r4, [r6]                 ; 0205D064 0040c6e5
	mov      r0, #1                   ; 0205D068 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0205D06C f081bde8
	.word    0x021503FC          ; 0205D070
	; ptr to string "Content-Length: "
	.word    0x02150418          ; 0205D074
	.word    0x0215042C          ; 0205D078


Sub_0205D07C::
; Contains a loop
; arm at 0x0205D07C, 0x30C bytes
; calls: Sub_0205CF20, Sub_0205CF78, Sub_0205433C, MiCpuFill8, Sub_020741A8, WifiNet_02076F34, Sub_020542DC, Sub_0205448C ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0205D07C f04f2de9
	sub      sp, sp, #0x14            ; 0205D080 14d04de2
	mov      sl, r0                   ; 0205D084 00a0a0e1
	add      r0, sl, #0x1000          ; 0205D088 010a8ae2
	ldr      r8, [r0, #0x1c]          ; 0205D08C 1c8090e5
	add      r0, sl, #0x138           ; 0205D090 4e0f8ae2
	add      r1, sl, #0x1d8           ; 0205D094 761f8ae2
	add      r2, sl, #0x244           ; 0205D098 912f8ae2
	add      r4, r0, #0x1000          ; 0205D09C 014a80e2
	cmp      r8, #0                   ; 0205D0A0 000058e3
	mov      r0, sl                   ; 0205D0A4 0a00a0e1
	add      r5, r1, #0x1000          ; 0205D0A8 015a81e2
	add      r7, r2, #0x1800          ; 0205D0AC 067b82e2
	mov      fp, #0                   ; 0205D0B0 00b0a0e3
	ldrle    r8, [pc, #0x2b8]         ; 0205D0B4 b8829fd5
	bl       Sub_0205CF20             ; 0205D0B8 98ffffeb
	mov      r0, sl                   ; 0205D0BC 0a00a0e1
	bl       Sub_0205CF78             ; 0205D0C0 acffffeb
	movs     r6, r0                   ; 0205D0C4 0060b0e1
	add      r0, sl, #0x1000          ; 0205D0C8 010a8ae2
	moveq    r1, #2                   ; 0205D0CC 0210a003
	streq    r1, [r0, #0x20]          ; 0205D0D0 20108005
	addeq    sp, sp, #0x14            ; 0205D0D4 14d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205D0D8 f08fbd08
	str      r6, [r0, #0x12c]         ; 0205D0DC 2c6180e5
	bl       Sub_0205433C             ; 0205D0E0 95dcffeb
	add      r0, sl, #0x1000          ; 0205D0E4 010a8ae2
	ldr      r0, [r0, #0x130]         ; 0205D0E8 300190e5
	cmp      r0, #1                   ; 0205D0EC 010050e3
	bne      .loc_0205D130            ; 0205D0F0 0e00001a
	mov      r0, r5                   ; 0205D0F4 0500a0e1
	mov      r1, #0                   ; 0205D0F8 0010a0e3
	mov      r2, #0x830               ; 0205D0FC 832ea0e3
	bl       MiCpuFill8               ; 0205D100 a0abfeeb
	add      r0, sl, #0x1000          ; 0205D104 010a8ae2
	ldr      r2, [r0, #0x124]         ; 0205D108 242190e5
	; func pointer
	ldr      r3, [pc, #0x264]         ; 0205D10C 64329fe5
	; ptr 0x021503B8
	ldr      r0, [pc, #0x264]         ; 0205D110 64029fe5
	mov      r1, #0xc                 ; 0205D114 0c10a0e3
	str      r3, [r5, #0x810]         ; 0205D118 103885e5
	str      r2, [r5, #0x800]         ; 0205D11C 002885e5
	str      r5, [r4, #0xc]           ; 0205D120 0c5084e5
	bl       Sub_020741A8             ; 0205D124 1f5c00eb
	mov      r0, #1                   ; 0205D128 0100a0e3
	bl       WifiNet_02076F34         ; 0205D12C 806700eb
.loc_0205D130:
	add      r0, sl, #0x1100          ; 0205D130 110c8ae2
	ldrh     r1, [r0, #0x34]          ; 0205D134 b413d0e1
	mov      r2, r6                   ; 0205D138 0620a0e1
	mov      r0, #0                   ; 0205D13C 0000a0e3
	bl       Sub_020542DC             ; 0205D140 65dcffeb
	bl       Sub_0205448C             ; 0205D144 d0dcffeb
	cmp      r0, #0                   ; 0205D148 000050e3
	add      r0, sl, #0x1000          ; 0205D14C 010a8ae2
	beq      .loc_0205D16C            ; 0205D150 0500000a
	mov      r1, #3                   ; 0205D154 0310a0e3
	str      r1, [r0, #0x20]          ; 0205D158 201080e5
	bl       Sub_02054388             ; 0205D15C 89dcffeb
	bl       Sub_0205429C             ; 0205D160 4ddcffeb
	add      sp, sp, #0x14            ; 0205D164 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205D168 f08fbde8
.loc_0205D16C:
	ldr      r4, [r0, #0xa34]         ; 0205D16C 344a90e5
	mov      r0, r4                   ; 0205D170 0400a0e1
	bl       Strlen                   ; 0205D174 1f06ffeb
	mov      r1, r0                   ; 0205D178 0010a0e1
	mov      r0, r4                   ; 0205D17C 0400a0e1
	bl       Timer_02054C9C           ; 0205D180 c5deffeb
	cmp      r0, #0                   ; 0205D184 000050e3
	str      r0, [sp, #0x10]          ; 0205D188 10008de5
	addle    r0, sl, #0x1000          ; 0205D18C 010a8ad2
	movle    r1, #5                   ; 0205D190 0510a0d3
	strle    r1, [r0, #0x20]          ; 0205D194 201080d5
	ble      .loc_0205D35C            ; 0205D198 6f0000da
	bl       Timer_02054DB0           ; 0205D19C 03dfffeb
	mov      r0, sl                   ; 0205D1A0 0a00a0e1
	bl       Sub_0205CEA8             ; 0205D1A4 3fffffeb
	cmp      r0, #0                   ; 0205D1A8 000050e3
	addeq    r0, sl, #0x1000          ; 0205D1AC 010a8a02
	moveq    r1, #7                   ; 0205D1B0 0710a003
	streq    r1, [r0, #0x20]          ; 0205D1B4 20108005
	beq      .loc_0205D35C            ; 0205D1B8 6700000a
	ldr      r1, [r7]                 ; 0205D1BC 001097e5
	ldr      r0, [r7, #0xc]           ; 0205D1C0 0c0097e5
	str      r1, [r7, #4]             ; 0205D1C4 041087e5
	add      r0, r1, r0               ; 0205D1C8 000081e0
	str      r0, [r7, #8]             ; 0205D1CC 080087e5
	bl       OsGetTick                ; 0205D1D0 19a6feeb
	str      r0, [sp, #8]             ; 0205D1D4 08008de5
	add      r0, sl, #0xa70           ; 0205D1D8 a70e8ae2
	str      r1, [sp, #4]             ; 0205D1DC 04108de5
	add      r5, sl, #0x254           ; 0205D1E0 955f8ae2
	add      r6, r0, #0x1000          ; 0205D1E4 016a80e2
	add      r4, sl, #0x1000          ; 0205D1E8 014a8ae2
.loc_0205D1EC:
	ldr      r0, [pc, #0x18c]         ; 0205D1EC 8c019fe5
	ldr      r0, [r0]                 ; 0205D1F0 000090e5
	cmp      r0, #0                   ; 0205D1F4 000050e3
	addeq    r0, sl, #0x1000          ; 0205D1F8 010a8a02
	moveq    r1, #5                   ; 0205D1FC 0510a003
	streq    r1, [r0, #0x20]          ; 0205D200 20108005
	beq      .loc_0205D35C            ; 0205D204 5400000a
	bl       Timer_02054D30           ; 0205D208 c8deffeb
	str      r0, [sp, #0x10]          ; 0205D20C 10008de5
	cmp      r0, #0                   ; 0205D210 000050e3
	blt      .loc_0205D338            ; 0205D214 470000ba
	ble      .loc_0205D2BC            ; 0205D218 270000da
	bl       OsGetTick                ; 0205D21C 06a6feeb
	str      r0, [sp, #8]             ; 0205D220 08008de5
	add      r0, sp, #0x10            ; 0205D224 10008de2
	str      r1, [sp, #4]             ; 0205D228 04108de5
	bl       Sub_020546DC             ; 0205D22C 2addffeb
	cmp      r0, #0                   ; 0205D230 000050e3
	beq      .loc_0205D338            ; 0205D234 3f00000a
	ldmib    r7, {r1, r2}             ; 0205D238 060097e9
	sub      r2, r2, #1               ; 0205D23C 012042e2
	ldr      sb, [sp, #0x10]          ; 0205D240 10909de5
	sub      r2, r2, r1               ; 0205D244 012042e0
	cmp      sb, r2                   ; 0205D248 020059e1
	movge    sb, r2                   ; 0205D24C 0290a0a1
	mov      r2, sb                   ; 0205D250 0920a0e1
	bl       MiCpuCopy8               ; 0205D254 a9abfeeb
	ldr      r1, [r7, #4]             ; 0205D258 041097e5
	cmp      fp, #1                   ; 0205D25C 01005be3
	add      r0, r1, sb               ; 0205D260 090081e0
	str      r0, [r7, #4]             ; 0205D264 040087e5
	mov      r0, #0                   ; 0205D268 0000a0e3
	strb     r0, [r1, sb]             ; 0205D26C 0900c1e7
	bne      .loc_0205D294            ; 0205D270 0700001a
	add      r0, r5, #0x1800          ; 0205D274 060b85e2
	bl       Sub_02005E8C             ; 0205D278 03a3feeb
	ldr      r1, [r6]                 ; 0205D27C 001096e5
	add      r0, r5, #0x1800          ; 0205D280 060b85e2
	add      r1, r1, sb               ; 0205D284 091081e0
	str      r1, [r6]                 ; 0205D288 001086e5
	bl       Thunk_02005EDC           ; 0205D28C 12a3feeb
	b        .loc_0205D2A0            ; 0205D290 020000ea
.loc_0205D294:
	mov      r0, sl                   ; 0205D294 0a00a0e1
	bl       Sub_0205CF8C             ; 0205D298 3bffffeb
	mov      fp, r0                   ; 0205D29C 00b0a0e1
.loc_0205D2A0:
	ldr      r0, [sp, #0x10]          ; 0205D2A0 10009de5
	cmp      r0, sb                   ; 0205D2A4 090050e1
	bls      .loc_0205D2B4            ; 0205D2A8 0100009a
	bl       Sub_02054890             ; 0205D2AC 77ddffeb
	b        .loc_0205D338            ; 0205D2B0 200000ea
.loc_0205D2B4:
	mov      r0, sb                   ; 0205D2B4 0900a0e1
	bl       Sub_02054890             ; 0205D2B8 74ddffeb
.loc_0205D2BC:
	ldr      r1, [r4, #0xa6c]         ; 0205D2BC 6c1a94e5
	cmp      r1, #0                   ; 0205D2C0 000051e3
	blt      .loc_0205D2D4            ; 0205D2C4 020000ba
	ldr      r0, [r4, #0xa70]         ; 0205D2C8 700a94e5
	cmp      r0, r1                   ; 0205D2CC 010050e1
	bge      .loc_0205D338            ; 0205D2D0 180000aa
.loc_0205D2D4:
	bl       OsGetTick                ; 0205D2D4 d8a5feeb
	ldr      r2, [sp, #8]             ; 0205D2D8 08209de5
	mov      r3, #0                   ; 0205D2DC 0030a0e3
	subs     r2, r0, r2               ; 0205D2E0 022050e0
	ldr      r0, [sp, #4]             ; 0205D2E4 04009de5
	sbc      r0, r1, r0               ; 0205D2E8 0000c1e0
	lsl      r1, r0, #6               ; 0205D2EC 0013a0e1
	orr      r1, r1, r2, lsr #26      ; 0205D2F0 221d81e1
	lsl      r0, r2, #6               ; 0205D2F4 0203a0e1
	ldr      r2, [pc, #0x84]          ; 0205D2F8 84209fe5
	bl       Thunk_02023F00           ; 0205D2FC ff1affeb
	cmp      r1, r8, asr #31          ; 0205D300 c80f51e1
	cmpeq    r0, r8                   ; 0205D304 08005001
	addhi    r0, sl, #0x1000          ; 0205D308 010a8a82
	movhi    r1, #6                   ; 0205D30C 0610a083
	strhi    r1, [r0, #0x20]          ; 0205D310 20108085
	bhi      .loc_0205D35C            ; 0205D314 1000008a
	mov      r0, sl                   ; 0205D318 0a00a0e1
	bl       Sub_0205CEA8             ; 0205D31C e1feffeb
	cmp      r0, #0                   ; 0205D320 000050e3
	bne      .loc_0205D1EC            ; 0205D324 b0ffff1a
	add      r0, sl, #0x1000          ; 0205D328 010a8ae2
	mov      r1, #7                   ; 0205D32C 0710a0e3
	str      r1, [r0, #0x20]          ; 0205D330 201080e5
	b        .loc_0205D35C            ; 0205D334 080000ea
.loc_0205D338:
	bl       Timer_0205452C           ; 0205D338 7bdcffeb
	bl       Timer_02054568           ; 0205D33C 89dcffeb
	bl       Sub_02054388             ; 0205D340 10dcffeb
	bl       Sub_0205429C             ; 0205D344 d4dbffeb
	add      r0, sl, #0x1000          ; 0205D348 010a8ae2
	mov      r1, #8                   ; 0205D34C 0810a0e3
	str      r1, [r0, #0x20]          ; 0205D350 201080e5
	add      sp, sp, #0x14            ; 0205D354 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205D358 f08fbde8
.loc_0205D35C:
	bl       Timer_0205452C           ; 0205D35C 72dcffeb
	bl       Timer_02054568           ; 0205D360 80dcffeb
	bl       Sub_02054388             ; 0205D364 07dcffeb
	bl       Sub_0205429C             ; 0205D368 cbdbffeb
	add      sp, sp, #0x14            ; 0205D36C 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205D370 f08fbde8
	.word    0x0000EA60          ; 0205D374
	; func pointer -> Thunk_0205D75C
	.word    0x0205D75C          ; 0205D378
	.word    0x021503B8          ; 0205D37C
	.word    0x02164FD8          ; 0205D380
	.word    0x000082EA          ; 0205D384


Sub_0205D388::
; General logic (not yet identified)
; arm at 0x0205D388, 0xAC bytes
; calls: Memcpy_0205DE9C, Sub_0205D7B4, MiCpuFill8
; called from 6 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0205D388 70402de9
	movs     r5, r0                   ; 0205D38C 0050b0e1
	add      r1, r5, #0x1000          ; 0205D390 011a85e2
	ldr      r4, [r1, #0x14]          ; 0205D394 144091e5
	popeq    {r4, r5, r6, pc}         ; 0205D398 7080bd08
	add      r1, r5, #0x274           ; 0205D39C 9d1f85e2
	add      r1, r1, #0x1800          ; 0205D3A0 061b81e2
	mov      r2, #0x20                ; 0205D3A4 2020a0e3
	bl       Memcpy_0205DE9C          ; 0205D3A8 bb0200eb
	add      r1, r5, #0x244           ; 0205D3AC 911f85e2
	mov      r0, r5                   ; 0205D3B0 0500a0e1
	add      r1, r1, #0x1800          ; 0205D3B4 061b81e2
	bl       Sub_0205D7B4             ; 0205D3B8 fd0000eb
	add      r1, r5, #0x234           ; 0205D3BC 8d1f85e2
	mov      r0, r5                   ; 0205D3C0 0500a0e1
	add      r1, r1, #0x1800          ; 0205D3C4 061b81e2
	bl       Sub_0205D7B4             ; 0205D3C8 f90000eb
	add      r0, r5, #0x1000          ; 0205D3CC 010a85e2
	ldr      r1, [r0, #0xa08]         ; 0205D3D0 081a90e5
	cmp      r1, #0                   ; 0205D3D4 000051e3
	beq      .loc_0205D3F4            ; 0205D3D8 0500000a
	mov      r6, #0                   ; 0205D3DC 0060a0e3
	mov      r0, r6                   ; 0205D3E0 0600a0e1
	mov      r2, r6                   ; 0205D3E4 0620a0e1
	blx      r4                       ; 0205D3E8 34ff2fe1
	add      r0, r5, #0x1000          ; 0205D3EC 010a85e2
	str      r6, [r0, #0xa08]         ; 0205D3F0 086a80e5
.loc_0205D3F4:
	add      r0, r5, #0x1000          ; 0205D3F4 010a85e2
	ldr      r1, [r0, #0xa0c]         ; 0205D3F8 0c1a90e5
	cmp      r1, #0                   ; 0205D3FC 000051e3
	beq      .loc_0205D41C            ; 0205D400 0500000a
	mov      r6, #0                   ; 0205D404 0060a0e3
	mov      r0, r6                   ; 0205D408 0600a0e1
	mov      r2, r6                   ; 0205D40C 0620a0e1
	blx      r4                       ; 0205D410 34ff2fe1
	add      r0, r5, #0x1000          ; 0205D414 010a85e2
	str      r6, [r0, #0xa0c]         ; 0205D418 0c6a80e5
.loc_0205D41C:
	ldr      r2, [pc, #0xc]           ; 0205D41C 0c209fe5
	mov      r0, r5                   ; 0205D420 0500a0e1
	mov      r1, #0                   ; 0205D424 0010a0e3
	bl       MiCpuFill8               ; 0205D428 d6aafeeb
	pop      {r4, r5, r6, pc}         ; 0205D42C 7080bde8
	.word    0x00001C50          ; 0205D430


Sub_0205D434::
; General logic (not yet identified)
; arm at 0x0205D434, 0xC0 bytes
; calls: Strlen, Sub_0205D768, Sub_02004F8C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0205D434 f8412de9
	sub      sp, sp, #4               ; 0205D438 04d04de2
	mov      r7, r0                   ; 0205D43C 0070a0e1
	add      r0, r7, #0x1000          ; 0205D440 010a87e2
	ldr      r1, [r0, #8]             ; 0205D444 081090e5
	add      r0, r7, #0x234           ; 0205D448 8d0f87e2
	add      r5, r0, #0x1800          ; 0205D44C 065b80e2
	add      r0, r7, #0x1000          ; 0205D450 010a87e2
	; ptr 0x02150430
	ldr      r6, [pc, #0x90]          ; 0205D454 90609fe5
	cmp      r1, #0                   ; 0205D458 000051e3
	; ptr 0x02150484
	ldrne    r6, [pc, #0x8c]          ; 0205D45C 8c609f15
	ldr      r0, [r0, #0x124]         ; 0205D460 240190e5
	bl       Strlen                   ; 0205D464 6305ffeb
	mov      r4, r0                   ; 0205D468 0040a0e1
	mov      r0, r6                   ; 0205D46C 0600a0e1
	bl       Strlen                   ; 0205D470 6005ffeb
	add      r1, r7, #0x1000          ; 0205D474 011a87e2
	mov      r8, r0                   ; 0205D478 0080a0e1
	ldr      r0, [r1, #0x128]         ; 0205D47C 280191e5
	bl       Strlen                   ; 0205D480 5c05ffeb
	sub      r1, r8, #4               ; 0205D484 041048e2
	add      r0, r1, r0               ; 0205D488 000081e0
	add      r2, r4, r0               ; 0205D48C 002084e0
	add      r0, r7, #0x234           ; 0205D490 8d0f87e2
	add      r1, r0, #0x1800          ; 0205D494 061b80e2
	add      r2, r2, #0x400           ; 0205D498 012b82e2
	mov      r0, r7                   ; 0205D49C 0700a0e1
	bl       Sub_0205D768             ; 0205D4A0 b00000eb
	cmp      r0, #1                   ; 0205D4A4 010050e3
	addne    sp, sp, #4               ; 0205D4A8 04d08d12
	movne    r0, #1                   ; 0205D4AC 0100a013
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 0205D4B0 f881bd18
	add      r3, r7, #0x1000          ; 0205D4B4 013a87e2
	ldr      r0, [r3, #0x124]         ; 0205D4B8 240193e5
	mov      r2, r6                   ; 0205D4BC 0620a0e1
	str      r0, [sp]                 ; 0205D4C0 00008de5
	ldr      r0, [r5, #4]             ; 0205D4C4 040095e5
	ldr      r1, [r5, #0xc]           ; 0205D4C8 0c1095e5
	ldr      r3, [r3, #0x128]         ; 0205D4CC 283193e5
	bl       Sub_02004F8C             ; 0205D4D0 ad9efeeb
	ldr      r1, [r5, #4]             ; 0205D4D4 041095e5
	add      r0, r1, r0               ; 0205D4D8 000081e0
	str      r0, [r5, #4]             ; 0205D4DC 040085e5
	mov      r0, #0                   ; 0205D4E0 0000a0e3
	add      sp, sp, #4               ; 0205D4E4 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0205D4E8 f881bde8
	.word    0x02150430          ; 0205D4EC
	.word    0x02150484          ; 0205D4F0


Sub_0205D4F4::
; General logic (not yet identified)
; arm at 0x0205D4F4, 0xDC bytes
; calls: Strlen, Sub_0205D7F0, Memcpy_0201ECDC, Memcpy_0201C5E0, Sub_02004F8C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0205D4F4 f8432de9
	mov      r8, r0                   ; 0205D4F8 0080a0e1
	mov      r6, r2                   ; 0205D4FC 0260a0e1
	add      r2, r8, #0x234           ; 0205D500 8d2f88e2
	mov      r0, r6                   ; 0205D504 0600a0e1
	mov      r7, r1                   ; 0205D508 0170a0e1
	add      r5, r2, #0x1800          ; 0205D50C 065b82e2
	bl       Strlen                   ; 0205D510 3805ffeb
	mov      r4, r0                   ; 0205D514 0040a0e1
	; ptr 0x021504A4
	ldr      r0, [pc, #0xa8]          ; 0205D518 a8009fe5
	bl       Strlen                   ; 0205D51C 3505ffeb
	mov      sb, r0                   ; 0205D520 0090a0e1
	mov      r0, r7                   ; 0205D524 0700a0e1
	bl       Strlen                   ; 0205D528 3205ffeb
	sub      r1, sb, #4               ; 0205D52C 041049e2
	add      r0, r1, r0               ; 0205D530 000081e0
	add      r4, r4, r0               ; 0205D534 004084e0
	ldmib    r5, {r1, r2}             ; 0205D538 060095e9
	add      r0, r4, #1               ; 0205D53C 010084e2
	sub      r1, r2, r1               ; 0205D540 011042e0
	cmp      r0, r1                   ; 0205D544 010050e1
	ble      .loc_0205D56C            ; 0205D548 070000da
	sub      r2, r4, r1               ; 0205D54C 012044e0
	mov      r0, r8                   ; 0205D550 0800a0e1
	mov      r1, r5                   ; 0205D554 0510a0e1
	add      r2, r2, #1               ; 0205D558 012082e2
	bl       Sub_0205D7F0             ; 0205D55C a30000eb
	cmp      r0, #0                   ; 0205D560 000050e3
	moveq    r0, #1                   ; 0205D564 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0205D568 f883bd08
.loc_0205D56C:
	ldr      r0, [r5]                 ; 0205D56C 000095e5
	; ptr 0x021503FC
	ldr      r1, [pc, #0x54]          ; 0205D570 54109fe5
	bl       Memcpy_0201ECDC          ; 0205D574 d805ffeb
	add      sb, r0, #2               ; 0205D578 029080e2
	ldrsb    r8, [r0, #2]             ; 0205D57C d280d0e1
	mov      r0, sb                   ; 0205D580 0900a0e1
	bl       Strlen                   ; 0205D584 1b05ffeb
	add      r2, r0, #1               ; 0205D588 012080e2
	add      r0, sb, r4               ; 0205D58C 040089e0
	mov      r1, sb                   ; 0205D590 0910a0e1
	bl       Memcpy_0201C5E0          ; 0205D594 11fcfeeb
	; ptr 0x021504A4
	ldr      r2, [pc, #0x28]          ; 0205D598 28209fe5
	str      r6, [sp]                 ; 0205D59C 00608de5
	mov      r3, r7                   ; 0205D5A0 0730a0e1
	mov      r0, sb                   ; 0205D5A4 0900a0e1
	add      r1, r4, #1               ; 0205D5A8 011084e2
	bl       Sub_02004F8C             ; 0205D5AC 769efeeb
	strb     r8, [sb, r0]             ; 0205D5B0 0080c9e7
	ldr      r1, [r5, #4]             ; 0205D5B4 041095e5
	mov      r0, #0                   ; 0205D5B8 0000a0e3
	add      r1, r1, r4               ; 0205D5BC 041081e0
	str      r1, [r5, #4]             ; 0205D5C0 041085e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0205D5C4 f883bde8
	.word    0x021504A4          ; 0205D5C8
	.word    0x021503FC          ; 0205D5CC


Format_0205D5D0::
; References strings: "&%s="
; arm at 0x0205D5D0, 0x108 bytes, class: format
; calls: Sub_02060CCC, Strlen, Sub_0205D7F0, Sub_02004F8C
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0205D5D0 f84f2de9
	mov      sl, r0                   ; 0205D5D4 00a0a0e1
	add      r0, sl, #0x1000          ; 0205D5D8 010a8ae2
	ldr      r4, [r0, #0xa30]         ; 0205D5DC 304a90e5
	add      r0, sl, #0x234           ; 0205D5E0 8d0f8ae2
	cmp      r4, #0                   ; 0205D5E4 000054e3
	; ptr 0x021504B0
	ldr      r7, [pc, #0xe0]          ; 0205D5E8 e0709fe5
	mov      r8, r2                   ; 0205D5EC 0280a0e1
	add      r4, sl, #0x1000          ; 0205D5F0 014a8ae2
	add      r6, r0, #0x1800          ; 0205D5F4 066b80e2
	ldr      r0, [r4, #0xa30]         ; 0205D5F8 300a94e5
	mov      fp, r3                   ; 0205D5FC 03b0a0e1
	add      r5, r0, #1               ; 0205D600 015080e2
	mov      r2, #0                   ; 0205D604 0020a0e3
	mov      sb, r1                   ; 0205D608 0190a0e1
	; string "&%s="
	ldrne    r7, [pc, #0xc0]          ; 0205D60C c0709f15
	mov      r0, r8                   ; 0205D610 0800a0e1
	mov      r1, fp                   ; 0205D614 0b10a0e1
	mov      r3, r2                   ; 0205D618 0230a0e1
	str      r5, [r4, #0xa30]         ; 0205D61C 305a84e5
	bl       Sub_02060CCC             ; 0205D620 a90d00eb
	mov      r5, r0                   ; 0205D624 0050a0e1
	mov      r0, r7                   ; 0205D628 0700a0e1
	bl       Strlen                   ; 0205D62C f104ffeb
	mov      r4, r0                   ; 0205D630 0040a0e1
	mov      r0, sb                   ; 0205D634 0900a0e1
	bl       Strlen                   ; 0205D638 ee04ffeb
	sub      r1, r4, #2               ; 0205D63C 021044e2
	add      r2, r1, r0               ; 0205D640 002081e0
	ldmib    r6, {r0, r1}             ; 0205D644 030096e9
	add      r2, r5, r2               ; 0205D648 022085e0
	sub      r1, r1, r0               ; 0205D64C 001041e0
	cmp      r2, r1                   ; 0205D650 010052e1
	ble      .loc_0205D680            ; 0205D654 090000da
	sub      r2, r2, r1               ; 0205D658 012042e0
	mov      r0, sl                   ; 0205D65C 0a00a0e1
	mov      r1, r6                   ; 0205D660 0610a0e1
	add      r2, r2, #1               ; 0205D664 012082e2
	bl       Sub_0205D7F0             ; 0205D668 600000eb
	cmp      r0, #0                   ; 0205D66C 000050e3
	moveq    r0, #1                   ; 0205D670 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205D674 f88fbd08
	ldmib    r6, {r0, r1}             ; 0205D678 030096e9
	sub      r1, r1, r0               ; 0205D67C 001041e0
.loc_0205D680:
	mov      r2, r7                   ; 0205D680 0720a0e1
	mov      r3, sb                   ; 0205D684 0930a0e1
	bl       Sub_02004F8C             ; 0205D688 3f9efeeb
	ldr      r2, [r6, #4]             ; 0205D68C 042096e5
	ldr      r1, [r6, #8]             ; 0205D690 081096e5
	add      r2, r2, r0               ; 0205D694 002082e0
	sub      r3, r1, r2               ; 0205D698 023041e0
	mov      r0, r8                   ; 0205D69C 0800a0e1
	mov      r1, fp                   ; 0205D6A0 0b10a0e1
	sub      r3, r3, #1               ; 0205D6A4 013043e2
	str      r2, [r6, #4]             ; 0205D6A8 042086e5
	bl       Sub_02060CCC             ; 0205D6AC 860d00eb
	cmp      r0, #0                   ; 0205D6B0 000050e3
	ldrge    r1, [r6, #4]             ; 0205D6B4 041096a5
	movlt    r0, #1                   ; 0205D6B8 0100a0b3
	addge    r2, r1, r5               ; 0205D6BC 052081a0
	movge    r0, #0                   ; 0205D6C0 0000a0a3
	strge    r2, [r6, #4]             ; 0205D6C4 042086a5
	strbge   r0, [r1, r5]             ; 0205D6C8 0500c1a7
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205D6CC f88fbde8
	.word    0x021504B0          ; 0205D6D0
	; ptr to string "&%s="
	.word    0x021504B4          ; 0205D6D4


Sub_0205D6D8::
; General logic (not yet identified)
; arm at 0x0205D6D8, 0x84 bytes
; calls: Strlen, Sub_0205D7F0, Sub_02004F8C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0205D6D8 f8402de9
	mov      r7, r0                   ; 0205D6DC 0070a0e1
	mov      r6, r1                   ; 0205D6E0 0160a0e1
	add      r1, r7, #0x234           ; 0205D6E4 8d1f87e2
	mov      r0, r6                   ; 0205D6E8 0600a0e1
	add      r5, r1, #0x1800          ; 0205D6EC 065b81e2
	bl       Strlen                   ; 0205D6F0 c004ffeb
	mov      r4, r0                   ; 0205D6F4 0040a0e1
	ldmib    r5, {r0, r1}             ; 0205D6F8 030095e9
	sub      r1, r1, r0               ; 0205D6FC 001041e0
	cmp      r4, r1                   ; 0205D700 010054e1
	ble      .loc_0205D730            ; 0205D704 090000da
	sub      r2, r4, r1               ; 0205D708 012044e0
	mov      r0, r7                   ; 0205D70C 0700a0e1
	mov      r1, r5                   ; 0205D710 0510a0e1
	add      r2, r2, #1               ; 0205D714 012082e2
	bl       Sub_0205D7F0             ; 0205D718 340000eb
	cmp      r0, #0                   ; 0205D71C 000050e3
	moveq    r0, #1                   ; 0205D720 0100a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 0205D724 f880bd08
	ldmib    r5, {r0, r1}             ; 0205D728 030095e9
	sub      r1, r1, r0               ; 0205D72C 001041e0
.loc_0205D730:
	; ptr 0x021504BC
	ldr      r2, [pc, #0x20]          ; 0205D730 20209fe5
	mov      r3, r6                   ; 0205D734 0630a0e1
	bl       Sub_02004F8C             ; 0205D738 139efeeb
	cmp      r0, r4                   ; 0205D73C 040050e1
	ldreq    r1, [r5, #4]             ; 0205D740 04109505
	movne    r0, #1                   ; 0205D744 0100a013
	addeq    r0, r1, r0               ; 0205D748 00008100
	streq    r0, [r5, #4]             ; 0205D74C 04008505
	moveq    r0, #0                   ; 0205D750 0000a003
	pop      {r3, r4, r5, r6, r7, pc} ; 0205D754 f880bde8
	.word    0x021504BC          ; 0205D758


Thunk_0205D75C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0205D75C, 0xC bytes
; called from 0 known site(s)
	.arm
	tst      r0, #0x8000              ; 0205D75C 020910e3
	bicne    r0, r0, #0x8000          ; 0205D760 0209c013
	bx       lr                       ; 0205D764 1eff2fe1


Sub_0205D768::
; Leaf function (calls nothing)
; arm at 0x0205D768, 0x4C bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0205D768 70402de9
	movs     r5, r2                   ; 0205D76C 0250b0e1
	add      r0, r0, #0x1000          ; 0205D770 010a80e2
	ldr      r2, [r0, #0x10]          ; 0205D774 102090e5
	mov      r6, r1                   ; 0205D778 0160a0e1
	moveq    r0, #0                   ; 0205D77C 0000a003
	popeq    {r4, r5, r6, pc}         ; 0205D780 7080bd08
	mov      r4, #0                   ; 0205D784 0040a0e3
	mov      r0, r4                   ; 0205D788 0400a0e1
	mov      r1, r5                   ; 0205D78C 0510a0e1
	blx      r2                       ; 0205D790 32ff2fe1
	str      r0, [r6]                 ; 0205D794 000086e5
	cmp      r0, #0                   ; 0205D798 000050e3
	moveq    r0, r4                   ; 0205D79C 0400a001
	addne    r1, r0, r5               ; 0205D7A0 05108010
	stmibne  r6, {r0, r1}             ; 0205D7A4 03008619
	strne    r5, [r6, #0xc]           ; 0205D7A8 0c508615
	movne    r0, #1                   ; 0205D7AC 0100a013
	pop      {r4, r5, r6, pc}         ; 0205D7B0 7080bde8


Sub_0205D7B4::
; General logic (not yet identified)
; arm at 0x0205D7B4, 0x3C bytes
; calls: MiCpuFill8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0205D7B4 10402de9
	mov      r4, r1                   ; 0205D7B8 0140a0e1
	ldr      r1, [r4]                 ; 0205D7BC 001094e5
	add      r0, r0, #0x1000          ; 0205D7C0 010a80e2
	cmp      r1, #0                   ; 0205D7C4 000051e3
	ldr      r3, [r0, #0x14]          ; 0205D7C8 143090e5
	beq      .loc_0205D7DC            ; 0205D7CC 0200000a
	mov      r0, #0                   ; 0205D7D0 0000a0e3
	mov      r2, r0                   ; 0205D7D4 0020a0e1
	blx      r3                       ; 0205D7D8 33ff2fe1
.loc_0205D7DC:
	mov      r0, r4                   ; 0205D7DC 0400a0e1
	mov      r1, #0                   ; 0205D7E0 0010a0e3
	mov      r2, #0x10                ; 0205D7E4 1020a0e3
	bl       MiCpuFill8               ; 0205D7E8 e6a9feeb
	pop      {r4, pc}                 ; 0205D7EC 1080bde8


Sub_0205D7F0::
; General logic (not yet identified)
; arm at 0x0205D7F0, 0xA0 bytes
; calls: MiCpuCopy8
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0205D7F0 f0412de9
	add      r0, r0, #0x1000          ; 0205D7F4 010a80e2
	ldr      r8, [r0, #0x14]          ; 0205D7F8 148090e5
	mov      r5, r2                   ; 0205D7FC 0250a0e1
	mov      r6, r1                   ; 0205D800 0160a0e1
	cmp      r5, #0                   ; 0205D804 000055e3
	ldr      r2, [r0, #0x10]          ; 0205D808 102090e5
	movle    r0, #0                   ; 0205D80C 0000a0d3
	pople    {r4, r5, r6, r7, r8, pc} ; 0205D810 f081bdd8
	ldr      r1, [r6, #0xc]           ; 0205D814 0c1096e5
	mov      r7, #0                   ; 0205D818 0070a0e3
	mov      r0, r7                   ; 0205D81C 0700a0e1
	add      r1, r1, r5               ; 0205D820 051081e0
	blx      r2                       ; 0205D824 32ff2fe1
	movs     r4, r0                   ; 0205D828 0040b0e1
	moveq    r0, r7                   ; 0205D82C 0700a001
	popeq    {r4, r5, r6, r7, r8, pc} ; 0205D830 f081bd08
	ldr      r0, [r6]                 ; 0205D834 000096e5
	ldr      r2, [r6, #0xc]           ; 0205D838 0c2096e5
	mov      r1, r4                   ; 0205D83C 0410a0e1
	bl       MiCpuCopy8               ; 0205D840 2eaafeeb
	ldr      r1, [r6]                 ; 0205D844 001096e5
	mov      r0, r7                   ; 0205D848 0700a0e1
	mov      r2, r7                   ; 0205D84C 0720a0e1
	blx      r8                       ; 0205D850 38ff2fe1
	cmp      r4, #0                   ; 0205D854 000054e3
	moveq    r0, r7                   ; 0205D858 0700a001
	popeq    {r4, r5, r6, r7, r8, pc} ; 0205D85C f081bd08
	ldr      r0, [r6, #0xc]           ; 0205D860 0c0096e5
	ldm      r6, {r2, r3}             ; 0205D864 0c0096e8
	add      r1, r0, r5               ; 0205D868 051080e0
	sub      r0, r4, r2               ; 0205D86C 020044e0
	add      r2, r3, r0               ; 0205D870 002083e0
	add      r0, r4, r1               ; 0205D874 010084e0
	str      r0, [r6, #8]             ; 0205D878 080086e5
	str      r2, [r6, #4]             ; 0205D87C 042086e5
	str      r1, [r6, #0xc]           ; 0205D880 0c1086e5
	str      r4, [r6]                 ; 0205D884 004086e5
	mov      r0, #1                   ; 0205D888 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0205D88C f081bde8

