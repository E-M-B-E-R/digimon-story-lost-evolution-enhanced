; cache_mpu/cache_mpu_020E2CB0.s  0x020E2CB0-0x020E64B0  (cache_mpu)
; CP15 cache, protection unit and TCM control. Categories are heuristic.

	.text


Sub_020E2CB0::
; Leaf function (calls nothing)
; arm at 0x020E2CB0, 0x1C bytes
; called from 4 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020E2CB0 10009fe5
	ldr      r0, [r0]                 ; 020E2CB4 000090e5
	cmp      r0, #0                   ; 020E2CB8 000050e3
	moveq    r0, #1                   ; 020E2CBC 0100a003
	movne    r0, #0                   ; 020E2CC0 0000a013
	bx       lr                       ; 020E2CC4 1eff2fe1
	.word    0x0223B3FC          ; 020E2CC8


Sub_020E2CCC::
; General logic (not yet identified)
; arm at 0x020E2CCC, 0x98 bytes
; calls: TaskCreate, HeapAlloc, AllocCountInc, MiCpuFill8, MiCpuCopy8, Sub_020E33A0
; called from 6 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020E2CCC 70402de9
	mov      r2, r0                   ; 020E2CD0 0020a0e1
	mov      r4, r1                   ; 020E2CD4 0140a0e1
	; func pointer
	ldr      r0, [pc, #0x70]          ; 020E2CD8 70009fe5
	mov      r1, r2                   ; 020E2CDC 0210a0e1
	bl       TaskCreate               ; 020E2CE0 d158feeb
	ldr      r1, [pc, #0x68]          ; 020E2CE4 68109fe5
	; func pointer
	ldr      r2, [pc, #0x68]          ; 020E2CE8 68209fe5
	str      r0, [r1]                 ; 020E2CEC 000081e5
	str      r2, [r0, #0x10]          ; 020E2CF0 102080e5
	ldr      r1, [pc, #0x60]          ; 020E2CF4 60109fe5
	mov      r2, #4                   ; 020E2CF8 0420a0e3
	ldr      r0, [r1]                 ; 020E2CFC 000091e5
	ldr      r1, [pc, #0x58]          ; 020E2D00 58109fe5
	bl       HeapAlloc                ; 020E2D04 7016fdeb
	movs     r6, r0                   ; 020E2D08 0060b0e1
	beq      .loc_020E2D14            ; 020E2D0C 0000000a
	bl       AllocCountInc            ; 020E2D10 005dfeeb
.loc_020E2D14:
	ldr      r5, [pc, #0x38]          ; 020E2D14 38509fe5
	ldr      r2, [pc, #0x40]          ; 020E2D18 40209fe5
	ldr      r0, [r5]                 ; 020E2D1C 000095e5
	mov      r1, #0                   ; 020E2D20 0010a0e3
	str      r6, [r0, #0x1c]          ; 020E2D24 1c6080e5
	ldr      r0, [r5]                 ; 020E2D28 000095e5
	ldr      r0, [r0, #0x1c]          ; 020E2D2C 1c0090e5
	bl       MiCpuFill8               ; 020E2D30 9494fceb
	ldr      r1, [r5]                 ; 020E2D34 001095e5
	mov      r0, r4                   ; 020E2D38 0400a0e1
	ldr      r1, [r1, #0x1c]          ; 020E2D3C 1c1091e5
	mov      r2, #0x24                ; 020E2D40 2420a0e3
	bl       MiCpuCopy8               ; 020E2D44 ed94fceb
	bl       Sub_020E33A0             ; 020E2D48 940100eb
	pop      {r4, r5, r6, pc}         ; 020E2D4C 7080bde8
	; func pointer -> Sub_020E4500
	.word    0x020E4500          ; 020E2D50
	.word    0x0223B408          ; 020E2D54
	; func pointer -> Sub_020E3D0C
	.word    0x020E3D0C          ; 020E2D58
	.word    0x02173614          ; 020E2D5C
	.word    0x00001AD0          ; 020E2D60


Sub_020E2D64::
; General logic (not yet identified)
; arm at 0x020E2D64, 0x2C bytes
; calls: Sub_020E2E3C, Sub_02092F3C, TaskDelete
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 020E2D64 10402de9
	ldr      r4, [pc, #0x1c]          ; 020E2D68 1c409fe5
	ldr      r0, [r4]                 ; 020E2D6C 000094e5
	cmp      r0, #0                   ; 020E2D70 000050e3
	popeq    {r4, pc}                 ; 020E2D74 1080bd08
	bl       Sub_020E2E3C             ; 020E2D78 2f0000eb
	bl       Sub_02092F3C             ; 020E2D7C 6ec0feeb
	ldr      r0, [r4]                 ; 020E2D80 000094e5
	bl       TaskDelete               ; 020E2D84 e358feeb
	pop      {r4, pc}                 ; 020E2D88 1080bde8
	.word    0x0223B408          ; 020E2D8C


Sub_020E2D90::
; Leaf function (calls nothing)
; arm at 0x020E2D90, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 020E2D90 18009fe5
	ldr      r0, [r0]                 ; 020E2D94 000090e5
	cmp      r0, #0                   ; 020E2D98 000050e3
	movne    r0, #1                   ; 020E2D9C 0100a013
	moveq    r0, #0                   ; 020E2DA0 0000a003
	lsl      r0, r0, #0x10            ; 020E2DA4 0008a0e1
	asr      r0, r0, #0x10            ; 020E2DA8 4008a0e1
	bx       lr                       ; 020E2DAC 1eff2fe1
	.word    0x0223B408          ; 020E2DB0


Sub_020E2DB4::
; General logic (not yet identified)
; arm at 0x020E2DB4, 0x28 bytes
; calls: Sub_020930A8
; called from 8 known site(s)
	.arm
	push     {r4, lr}                 ; 020E2DB4 10402de9
	mov      r4, r0                   ; 020E2DB8 0040a0e1
	bl       Sub_020930A8             ; 020E2DBC b9c0feeb
	ldr      r0, [pc, #0x10]          ; 020E2DC0 10009fe5
	ldr      r0, [r0]                 ; 020E2DC4 000090e5
	ldr      r0, [r0, #0x1c]          ; 020E2DC8 1c0090e5
	add      r0, r0, #0x1700          ; 020E2DCC 170c80e2
	strh     r4, [r0, #0x60]          ; 020E2DD0 b046c0e1
	pop      {r4, pc}                 ; 020E2DD4 1080bde8
	.word    0x0223B408          ; 020E2DD8


Sub_020E2DDC::
; General logic (not yet identified)
; arm at 0x020E2DDC, 0x60 bytes
; calls: UiObjSetFlag2
; called from 8 known site(s)
	.arm
	push     {r3, lr}                 ; 020E2DDC 08402de9
	ldr      r2, [pc, #0x50]          ; 020E2DE0 50209fe5
	mov      r1, r0                   ; 020E2DE4 0010a0e1
	ldr      r0, [r2]                 ; 020E2DE8 000092e5
	ldr      r0, [r0, #0x1c]          ; 020E2DEC 1c0090e5
	add      r0, r0, #0x1700          ; 020E2DF0 170c80e2
	strh     r1, [r0, #0x68]          ; 020E2DF4 b816c0e1
	ldr      r0, [r2]                 ; 020E2DF8 000092e5
	ldr      r2, [r0, #0x1c]          ; 020E2DFC 1c2090e5
	add      r0, r2, #0x1000          ; 020E2E00 010a82e2
	ldr      r0, [r0, #0x754]         ; 020E2E04 540790e5
	cmp      r0, #0                   ; 020E2E08 000050e3
	beq      .loc_020E2E20            ; 020E2E0C 0300000a
	add      r0, r2, #0x24            ; 020E2E10 240082e2
	mov      r1, #0                   ; 020E2E14 0010a0e3
	bl       UiObjSetFlag2            ; 020E2E18 d19effeb
	pop      {r3, pc}                 ; 020E2E1C 0880bde8
.loc_020E2E20:
	ldr      r0, [r2, #0x1c]          ; 020E2E20 1c0092e5
	tst      r0, #0x80                ; 020E2E24 800010e3
	popeq    {r3, pc}                 ; 020E2E28 0880bd08
	add      r0, r2, #0x24            ; 020E2E2C 240082e2
	bl       UiObjSetFlag2            ; 020E2E30 cb9effeb
	pop      {r3, pc}                 ; 020E2E34 0880bde8
	.word    0x0223B408          ; 020E2E38


Sub_020E2E3C::
; General logic (not yet identified)
; arm at 0x020E2E3C, 0x34 bytes
; calls: Thunk_0209AB34
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020E2E3C 08402de9
	ldr      r0, [pc, #0x24]          ; 020E2E40 24009fe5
	ldr      r0, [r0]                 ; 020E2E44 000090e5
	ldr      r0, [r0, #0x1c]          ; 020E2E48 1c0090e5
	add      r0, r0, #0x1700          ; 020E2E4C 170c80e2
	ldrsh    r1, [r0, #0x58]          ; 020E2E50 f815d0e1
	cmp      r1, #0                   ; 020E2E54 000051e3
	popeq    {r3, pc}                 ; 020E2E58 0880bd08
	mov      r1, #0                   ; 020E2E5C 0010a0e3
	strh     r1, [r0, #0x58]          ; 020E2E60 b815c0e1
	bl       Thunk_0209AB34           ; 020E2E64 32dffeeb
	pop      {r3, pc}                 ; 020E2E68 0880bde8
	.word    0x0223B408          ; 020E2E6C


Sub_020E2E70::
; Leaf function (calls nothing)
; arm at 0x020E2E70, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x10]          ; 020E2E70 10109fe5
	ldr      r1, [r1]                 ; 020E2E74 001091e5
	ldr      r1, [r1, #0x1c]          ; 020E2E78 1c1091e5
	add      r1, r1, #0x1700          ; 020E2E7C 171c81e2
	strh     r0, [r1, #0x66]          ; 020E2E80 b606c1e1
	bx       lr                       ; 020E2E84 1eff2fe1
	.word    0x0223B408          ; 020E2E88


Sub_020E2E8C::
; Uses multiply instructions
; arm at 0x020E2E8C, 0x68 bytes
; calls: Sub_0209310C
; called from 8 known site(s)
	.arm
	push     {r3, lr}                 ; 020E2E8C 08402de9
	sub      sp, sp, #8               ; 020E2E90 08d04de2
	add      r0, sp, #4               ; 020E2E94 04008de2
	add      r1, sp, #2               ; 020E2E98 02108de2
	add      r2, sp, #0               ; 020E2E9C 00208de2
	bl       Sub_0209310C             ; 020E2EA0 99c0feeb
	ldr      r0, [pc, #0x44]          ; 020E2EA4 44009fe5
	ldrsh    r2, [sp]                 ; 020E2EA8 f020dde1
	ldr      ip, [r0]                 ; 020E2EAC 00c090e5
	ldrsh    r1, [sp, #2]             ; 020E2EB0 f210dde1
	ldr      r3, [ip, #0x1c]          ; 020E2EB4 1c309ce5
	mov      r0, #0x8c                ; 020E2EB8 8c00a0e3
	add      r2, r2, r1               ; 020E2EBC 012082e0
	mla      r1, r2, r0, r3           ; 020E2EC0 923021e0
	add      r0, r3, #0x348           ; 020E2EC4 d20f83e2
	add      r1, r1, #0x9c            ; 020E2EC8 9c1081e2
	add      r0, r0, #0x1400          ; 020E2ECC 050b80e2
	ldm      r1, {r2, r3}             ; 020E2ED0 0c0091e8
	stm      r0, {r2, r3}             ; 020E2ED4 0c0080e8
	ldr      r0, [ip, #0x1c]          ; 020E2ED8 1c009ce5
	add      r1, r0, #0x1000          ; 020E2EDC 011a80e2
	ldr      r0, [r1, #0x748]         ; 020E2EE0 480791e5
	ldr      r1, [r1, #0x74c]         ; 020E2EE4 4c1791e5
	add      sp, sp, #8               ; 020E2EE8 08d08de2
	pop      {r3, pc}                 ; 020E2EEC 0880bde8
	.word    0x0223B408          ; 020E2EF0


Thunk_020E2EF4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020E2EF4, 0xC bytes
; called from 4 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020E2EF4 00c09fe5
	bx       ip                       ; 020E2EF8 1cff2fe1
	; func pointer -> Sub_020931C0
	.word    0x020931C0          ; 020E2EFC


Sub_020E2F00::
; Leaf function (calls nothing)
; arm at 0x020E2F00, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020E2F00 10009fe5
	ldr      r0, [r0]                 ; 020E2F04 000090e5
	ldr      r0, [r0, #0x1c]          ; 020E2F08 1c0090e5
	add      r0, r0, #0x1700          ; 020E2F0C 170c80e2
	ldrsh    r0, [r0, #0x64]          ; 020E2F10 f406d0e1
	bx       lr                       ; 020E2F14 1eff2fe1
	.word    0x0223B408          ; 020E2F18


Sub_020E2F1C::
; General logic (not yet identified)
; arm at 0x020E2F1C, 0x2C bytes
; calls: Sub_0209310C
; called from 5 known site(s)
	.arm
	push     {r4, lr}                 ; 020E2F1C 10402de9
	mov      r4, r3                   ; 020E2F20 0340a0e1
	bl       Sub_0209310C             ; 020E2F24 78c0feeb
	ldr      r0, [pc, #0x14]          ; 020E2F28 14009fe5
	ldr      r0, [r0]                 ; 020E2F2C 000090e5
	ldr      r0, [r0, #0x1c]          ; 020E2F30 1c0090e5
	add      r0, r0, #0x1700          ; 020E2F34 170c80e2
	ldrsh    r0, [r0, #0x5e]          ; 020E2F38 fe05d0e1
	strh     r0, [r4]                 ; 020E2F3C b000c4e1
	pop      {r4, pc}                 ; 020E2F40 1080bde8
	.word    0x0223B408          ; 020E2F44


Sub_020E2F48::
; General logic (not yet identified)
; arm at 0x020E2F48, 0x64 bytes
; calls: Sub_02093198, Sub_020CB308, Sub_02092F8C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020E2F48 10402de9
	ldr      r1, [pc, #0x54]          ; 020E2F4C 54109fe5
	ldr      r1, [r1]                 ; 020E2F50 001091e5
	cmp      r1, #0                   ; 020E2F54 000051e3
	popeq    {r4, pc}                 ; 020E2F58 1080bd08
	cmp      r0, #0                   ; 020E2F5C 000050e3
	ldrge    r1, [r1, #0x1c]          ; 020E2F60 1c1091a5
	addge    r1, r1, #0x1700          ; 020E2F64 171c81a2
	strhge   r0, [r1, #0x5e]          ; 020E2F68 be05c1a1
	bl       Sub_02093198             ; 020E2F6C 89c0feeb
	ldr      r4, [pc, #0x30]          ; 020E2F70 30409fe5
	ldr      r0, [r4]                 ; 020E2F74 000094e5
	ldr      r3, [r0, #0x1c]          ; 020E2F78 1c3090e5
	add      r0, r3, #0x1700          ; 020E2F7C 170c83e2
	ldrsh    r1, [r0, #0x5a]          ; 020E2F80 fa15d0e1
	ldrsh    r2, [r0, #0x5e]          ; 020E2F84 fe25d0e1
	add      r0, r3, #0x28            ; 020E2F88 280083e2
	bl       Sub_020CB308             ; 020E2F8C dda0ffeb
	ldr      r0, [r4]                 ; 020E2F90 000094e5
	ldr      r0, [r0, #0x1c]          ; 020E2F94 1c0090e5
	add      r0, r0, #0x1700          ; 020E2F98 170c80e2
	ldrsh    r0, [r0, #0x5a]          ; 020E2F9C fa05d0e1
	bl       Sub_02092F8C             ; 020E2FA0 f9bffeeb
	pop      {r4, pc}                 ; 020E2FA4 1080bde8
	.word    0x0223B408          ; 020E2FA8


Sub_020E2FAC::
; General logic (not yet identified)
; arm at 0x020E2FAC, 0x98 bytes
; calls: Sub_020E36CC, Sub_020CB308, Sub_02092F8C, Sub_02093364, Sub_020E3044, Sub_02093330
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020E2FAC 38402de9
	ldr      r5, [pc, #0x88]          ; 020E2FB0 88509fe5
	mov      r4, r0                   ; 020E2FB4 0040a0e1
	ldr      r0, [r5]                 ; 020E2FB8 000095e5
	cmp      r0, #0                   ; 020E2FBC 000050e3
	popeq    {r3, r4, r5, pc}         ; 020E2FC0 3880bd08
	ldr      r1, [r0, #0x1c]          ; 020E2FC4 1c1090e5
	ldr      r0, [r1, #0x1c]          ; 020E2FC8 1c0091e5
	bic      r0, r0, #0x7f            ; 020E2FCC 7f00c0e3
	str      r0, [r1, #0x1c]          ; 020E2FD0 1c0081e5
	ldr      r0, [r5]                 ; 020E2FD4 000095e5
	ldr      r1, [r0, #0x1c]          ; 020E2FD8 1c1090e5
	ldr      r0, [r1, #0x1c]          ; 020E2FDC 1c0091e5
	orr      r0, r0, r4               ; 020E2FE0 040080e1
	str      r0, [r1, #0x1c]          ; 020E2FE4 1c0081e5
	bl       Sub_020E36CC             ; 020E2FE8 b70100eb
	ldr      r0, [r5]                 ; 020E2FEC 000095e5
	ldr      r3, [r0, #0x1c]          ; 020E2FF0 1c3090e5
	add      r0, r3, #0x1700          ; 020E2FF4 170c83e2
	ldrsh    r1, [r0, #0x5a]          ; 020E2FF8 fa15d0e1
	ldrsh    r2, [r0, #0x5e]          ; 020E2FFC fe25d0e1
	add      r0, r3, #0x28            ; 020E3000 280083e2
	bl       Sub_020CB308             ; 020E3004 bfa0ffeb
	ldr      r0, [r5]                 ; 020E3008 000095e5
	ldr      r0, [r0, #0x1c]          ; 020E300C 1c0090e5
	add      r0, r0, #0x1700          ; 020E3010 170c80e2
	ldrsh    r0, [r0, #0x5a]          ; 020E3014 fa05d0e1
	bl       Sub_02092F8C             ; 020E3018 dbbffeeb
	ldr      r0, [r5]                 ; 020E301C 000095e5
	ldr      r0, [r0, #0x1c]          ; 020E3020 1c0090e5
	add      r0, r0, #0x1700          ; 020E3024 170c80e2
	ldrsh    r0, [r0, #0x5c]          ; 020E3028 fc05d0e1
	bl       Sub_02093364             ; 020E302C ccc0feeb
	mov      r0, r4                   ; 020E3030 0400a0e1
	bl       Sub_020E3044             ; 020E3034 020000eb
	bl       Sub_02093330             ; 020E3038 bcc0feeb
	pop      {r3, r4, r5, pc}         ; 020E303C 3880bde8
	.word    0x0223B408          ; 020E3040


Sub_020E3044::
; General logic (not yet identified)
; arm at 0x020E3044, 0x60 bytes
; calls: FarmGetCount
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 020E3044 08402de9
	and      r0, r0, #0x7f            ; 020E3048 7f0000e2
	cmp      r0, #0x7f                ; 020E304C 7f0050e3
	moveq    r0, #0x28                ; 020E3050 2800a003
	popeq    {r3, pc}                 ; 020E3054 0880bd08
	cmp      r0, #0x1e                ; 020E3058 1e0050e3
	bne      .loc_020E3070            ; 020E305C 0300001a
	bl       FarmGetCount             ; 020E3060 ed2dffeb
	lsl      r0, r0, #0x13            ; 020E3064 8009a0e1
	asr      r0, r0, #0x10            ; 020E3068 4008a0e1
	pop      {r3, pc}                 ; 020E306C 0880bde8
.loc_020E3070:
	tst      r0, #0x1e                ; 020E3070 1e0010e3
	movne    r0, #8                   ; 020E3074 0800a013
	popne    {r3, pc}                 ; 020E3078 0880bd18
	tst      r0, #1                   ; 020E307C 010010e3
	movne    r0, #6                   ; 020E3080 0600a013
	popne    {r3, pc}                 ; 020E3084 0880bd18
	tst      r0, #0x20                ; 020E3088 200010e3
	movne    r0, #8                   ; 020E308C 0800a013
	popne    {r3, pc}                 ; 020E3090 0880bd18
	tst      r0, #0x40                ; 020E3094 400010e3
	movne    r0, #0x27                ; 020E3098 2700a013
	moveq    r0, #0                   ; 020E309C 0000a003
	pop      {r3, pc}                 ; 020E30A0 0880bde8


Sub_020E30A4::
; General logic (not yet identified)
; arm at 0x020E30A4, 0x7C bytes
; calls: Sub_020E36CC, Sub_020CB308, Sub_02092F8C
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020E30A4 10402de9
	ldr      r3, [pc, #0x6c]          ; 020E30A8 6c309fe5
	ldr      r3, [r3]                 ; 020E30AC 003093e5
	cmp      r3, #0                   ; 020E30B0 000053e3
	popeq    {r4, pc}                 ; 020E30B4 1080bd08
	ldr      r3, [r3, #0x1c]          ; 020E30B8 1c3093e5
	cmp      r1, #0                   ; 020E30BC 000051e3
	ldreq    r1, [r3, #0x1c]          ; 020E30C0 1c109305
	mvneq    r0, r0                   ; 020E30C4 0000e001
	andeq    r0, r1, r0               ; 020E30C8 00000100
	ldrne    r1, [r3, #0x1c]          ; 020E30CC 1c109315
	orrne    r0, r1, r0               ; 020E30D0 00008111
	str      r0, [r3, #0x1c]          ; 020E30D4 1c0083e5
	cmp      r2, #1                   ; 020E30D8 010052e3
	popne    {r4, pc}                 ; 020E30DC 1080bd18
	bl       Sub_020E36CC             ; 020E30E0 790100eb
	ldr      r4, [pc, #0x30]          ; 020E30E4 30409fe5
	ldr      r0, [r4]                 ; 020E30E8 000094e5
	ldr      r3, [r0, #0x1c]          ; 020E30EC 1c3090e5
	add      r0, r3, #0x1700          ; 020E30F0 170c83e2
	ldrsh    r1, [r0, #0x5a]          ; 020E30F4 fa15d0e1
	ldrsh    r2, [r0, #0x5e]          ; 020E30F8 fe25d0e1
	add      r0, r3, #0x28            ; 020E30FC 280083e2
	bl       Sub_020CB308             ; 020E3100 80a0ffeb
	ldr      r0, [r4]                 ; 020E3104 000094e5
	ldr      r0, [r0, #0x1c]          ; 020E3108 1c0090e5
	add      r0, r0, #0x1700          ; 020E310C 170c80e2
	ldrsh    r0, [r0, #0x5a]          ; 020E3110 fa05d0e1
	bl       Sub_02092F8C             ; 020E3114 9cbffeeb
	pop      {r4, pc}                 ; 020E3118 1080bde8
	.word    0x0223B408          ; 020E311C


Memcpy_020E3120::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020E3120, 0x58 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020E3120 70402de9
	ldr      lr, [pc, #0x48]          ; 020E3124 48e09fe5
	ldr      r3, [lr]                 ; 020E3128 00309ee5
	cmp      r3, #0                   ; 020E312C 000053e3
	popeq    {r4, r5, r6, pc}         ; 020E3130 7080bd08
	mov      r6, #0                   ; 020E3134 0060a0e3
	mov      ip, #0x8c                ; 020E3138 8cc0a0e3
.loc_020E313C:
	ldr      r3, [lr]                 ; 020E313C 00309ee5
	ldr      r3, [r3, #0x1c]          ; 020E3140 1c3093e5
	smlabb   r5, r6, ip, r3           ; 020E3144 863c05e1
	ldr      r3, [r5, #0xa0]          ; 020E3148 a03095e5
	ldr      r4, [r5, #0x9c]          ; 020E314C 9c4095e5
	cmp      r1, r3                   ; 020E3150 030051e1
	add      r3, r6, #1               ; 020E3154 013086e2
	lsl      r3, r3, #0x10            ; 020E3158 0338a0e1
	cmpeq    r0, r4                   ; 020E315C 04005001
	asr      r6, r3, #0x10            ; 020E3160 4368a0e1
	strheq   r2, [r5, #0xae]          ; 020E3164 be2ac501
	cmp      r6, #0x28                ; 020E3168 280056e3
	blt      .loc_020E313C            ; 020E316C f2ffffba
	pop      {r4, r5, r6, pc}         ; 020E3170 7080bde8
	.word    0x0223B408          ; 020E3174


Sub_020E3178::
; Contains a loop
; arm at 0x020E3178, 0xB0 bytes
; calls: MiCpuFill8, Sub_020E36CC, Sub_02093198, Sub_02092F8C
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020E3178 70402de9
	ldr      r6, [pc, #0xa0]          ; 020E317C a0609fe5
	mov      r5, r0                   ; 020E3180 0050a0e1
	ldr      r0, [r6]                 ; 020E3184 000096e5
	cmp      r0, #0                   ; 020E3188 000050e3
	popeq    {r4, r5, r6, pc}         ; 020E318C 7080bd08
	ldr      r0, [r0, #0x1c]          ; 020E3190 1c0090e5
	mov      r4, #0                   ; 020E3194 0040a0e3
	add      r0, r0, #0x208           ; 020E3198 820f80e2
	mov      r1, r4                   ; 020E319C 0410a0e1
	add      r0, r0, #0x1400          ; 020E31A0 050b80e2
	mov      r2, #0x140               ; 020E31A4 052da0e3
	bl       MiCpuFill8               ; 020E31A8 7693fceb
	ldr      r3, [r6]                 ; 020E31AC 003096e5
.loc_020E31B0:
	add      r0, r5, r4, lsl #3       ; 020E31B0 840185e0
	ldr      r2, [r0, #4]             ; 020E31B4 042090e5
	ldr      r6, [r0]                 ; 020E31B8 006090e5
	cmp      r2, #0                   ; 020E31BC 000052e3
	cmpeq    r6, #0                   ; 020E31C0 00005603
	beq      .loc_020E31F0            ; 020E31C4 0900000a
	ldr      r0, [r3, #0x1c]          ; 020E31C8 1c0093e5
	add      r1, r4, #1               ; 020E31CC 011084e2
	add      r0, r0, r4, lsl #3       ; 020E31D0 840180e0
	add      r0, r0, #0x1000          ; 020E31D4 010a80e2
	lsl      r1, r1, #0x10            ; 020E31D8 0118a0e1
	str      r6, [r0, #0x608]         ; 020E31DC 086680e5
	asr      r4, r1, #0x10            ; 020E31E0 4148a0e1
	str      r2, [r0, #0x60c]         ; 020E31E4 0c2680e5
	cmp      r4, #0x28                ; 020E31E8 280054e3
	blt      .loc_020E31B0            ; 020E31EC efffffba
.loc_020E31F0:
	ldr      r0, [r3, #0x1c]          ; 020E31F0 1c0093e5
	mov      r1, #0                   ; 020E31F4 0010a0e3
	add      r0, r0, #0x1700          ; 020E31F8 170c80e2
	strh     r1, [r0, #0x62]          ; 020E31FC b216c0e1
	bl       Sub_020E36CC             ; 020E3200 310100eb
	bl       Sub_02093198             ; 020E3204 e3bffeeb
	ldr      r0, [pc, #0x14]          ; 020E3208 14009fe5
	ldr      r0, [r0]                 ; 020E320C 000090e5
	ldr      r0, [r0, #0x1c]          ; 020E3210 1c0090e5
	add      r0, r0, #0x1700          ; 020E3214 170c80e2
	ldrsh    r0, [r0, #0x5a]          ; 020E3218 fa05d0e1
	bl       Sub_02092F8C             ; 020E321C 5abffeeb
	pop      {r4, r5, r6, pc}         ; 020E3220 7080bde8
	.word    0x0223B408          ; 020E3224


Sub_020E3228::
; Contains a loop
; arm at 0x020E3228, 0xB0 bytes
; calls: MiCpuFill8, Sub_020E36CC, Sub_02093198, Sub_02092F8C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020E3228 70402de9
	ldr      r6, [pc, #0xa0]          ; 020E322C a0609fe5
	mov      r5, r0                   ; 020E3230 0050a0e1
	ldr      r0, [r6]                 ; 020E3234 000096e5
	cmp      r0, #0                   ; 020E3238 000050e3
	popeq    {r4, r5, r6, pc}         ; 020E323C 7080bd08
	ldr      r0, [r0, #0x1c]          ; 020E3240 1c0090e5
	mov      r4, #0                   ; 020E3244 0040a0e3
	add      r0, r0, #0x208           ; 020E3248 820f80e2
	mov      r1, r4                   ; 020E324C 0410a0e1
	add      r0, r0, #0x1400          ; 020E3250 050b80e2
	mov      r2, #0x140               ; 020E3254 052da0e3
	bl       MiCpuFill8               ; 020E3258 4a93fceb
	ldr      r3, [r6]                 ; 020E325C 003096e5
.loc_020E3260:
	add      r0, r5, r4, lsl #3       ; 020E3260 840185e0
	ldr      r2, [r0, #4]             ; 020E3264 042090e5
	ldr      r6, [r0]                 ; 020E3268 006090e5
	cmp      r2, #0                   ; 020E326C 000052e3
	cmpeq    r6, #0                   ; 020E3270 00005603
	beq      .loc_020E32A0            ; 020E3274 0900000a
	ldr      r0, [r3, #0x1c]          ; 020E3278 1c0093e5
	add      r1, r4, #1               ; 020E327C 011084e2
	add      r0, r0, r4, lsl #3       ; 020E3280 840180e0
	add      r0, r0, #0x1000          ; 020E3284 010a80e2
	lsl      r1, r1, #0x10            ; 020E3288 0118a0e1
	str      r6, [r0, #0x608]         ; 020E328C 086680e5
	asr      r4, r1, #0x10            ; 020E3290 4148a0e1
	str      r2, [r0, #0x60c]         ; 020E3294 0c2680e5
	cmp      r4, #0x28                ; 020E3298 280054e3
	blt      .loc_020E3260            ; 020E329C efffffba
.loc_020E32A0:
	ldr      r0, [r3, #0x1c]          ; 020E32A0 1c0093e5
	mov      r1, #1                   ; 020E32A4 0110a0e3
	add      r0, r0, #0x1700          ; 020E32A8 170c80e2
	strh     r1, [r0, #0x62]          ; 020E32AC b216c0e1
	bl       Sub_020E36CC             ; 020E32B0 050100eb
	bl       Sub_02093198             ; 020E32B4 b7bffeeb
	ldr      r0, [pc, #0x14]          ; 020E32B8 14009fe5
	ldr      r0, [r0]                 ; 020E32BC 000090e5
	ldr      r0, [r0, #0x1c]          ; 020E32C0 1c0090e5
	add      r0, r0, #0x1700          ; 020E32C4 170c80e2
	ldrsh    r0, [r0, #0x5a]          ; 020E32C8 fa05d0e1
	bl       Sub_02092F8C             ; 020E32CC 2ebffeeb
	pop      {r4, r5, r6, pc}         ; 020E32D0 7080bde8
	.word    0x0223B408          ; 020E32D4


Sub_020E32D8::
; General logic (not yet identified)
; arm at 0x020E32D8, 0x7C bytes
; calls: MiCpuFill8, Sub_020E36CC, Sub_020CB308, Sub_02092F8C, Sub_02093364
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 020E32D8 10402de9
	ldr      r4, [pc, #0x6c]          ; 020E32DC 6c409fe5
	ldr      r0, [r4]                 ; 020E32E0 000094e5
	cmp      r0, #0                   ; 020E32E4 000050e3
	popeq    {r4, pc}                 ; 020E32E8 1080bd08
	ldr      r0, [r0, #0x1c]          ; 020E32EC 1c0090e5
	mov      r1, #0                   ; 020E32F0 0010a0e3
	add      r0, r0, #0x208           ; 020E32F4 820f80e2
	add      r0, r0, #0x1400          ; 020E32F8 050b80e2
	mov      r2, #0x140               ; 020E32FC 052da0e3
	bl       MiCpuFill8               ; 020E3300 2093fceb
	bl       Sub_020E36CC             ; 020E3304 f00000eb
	ldr      r0, [r4]                 ; 020E3308 000094e5
	ldr      r3, [r0, #0x1c]          ; 020E330C 1c3090e5
	add      r0, r3, #0x1700          ; 020E3310 170c83e2
	ldrsh    r1, [r0, #0x5a]          ; 020E3314 fa15d0e1
	ldrsh    r2, [r0, #0x5e]          ; 020E3318 fe25d0e1
	add      r0, r3, #0x28            ; 020E331C 280083e2
	bl       Sub_020CB308             ; 020E3320 f89fffeb
	ldr      r0, [r4]                 ; 020E3324 000094e5
	ldr      r0, [r0, #0x1c]          ; 020E3328 1c0090e5
	add      r0, r0, #0x1700          ; 020E332C 170c80e2
	ldrsh    r0, [r0, #0x5a]          ; 020E3330 fa05d0e1
	bl       Sub_02092F8C             ; 020E3334 14bffeeb
	ldr      r0, [r4]                 ; 020E3338 000094e5
	ldr      r0, [r0, #0x1c]          ; 020E333C 1c0090e5
	add      r0, r0, #0x1700          ; 020E3340 170c80e2
	ldrsh    r0, [r0, #0x5c]          ; 020E3344 fc05d0e1
	bl       Sub_02093364             ; 020E3348 05c0feeb
	pop      {r4, pc}                 ; 020E334C 1080bde8
	.word    0x0223B408          ; 020E3350


Sub_020E3354::
; Leaf function (calls nothing)
; arm at 0x020E3354, 0x24 bytes
; called from 8 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 020E3354 18009fe5
	ldr      r0, [r0]                 ; 020E3358 000090e5
	cmp      r0, #0                   ; 020E335C 000050e3
	moveq    r0, #0                   ; 020E3360 0000a003
	ldrne    r0, [r0, #0x1c]          ; 020E3364 1c009015
	addne    r0, r0, #0x1000          ; 020E3368 010a8012
	ldrne    r0, [r0, #0x754]         ; 020E336C 54079015
	bx       lr                       ; 020E3370 1eff2fe1
	.word    0x0223B408          ; 020E3374


Sub_020E3378::
; Uses multiply instructions
; arm at 0x020E3378, 0x28 bytes
; calls: Sub_02093710
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020E3378 08402de9
	bl       Sub_02093710             ; 020E337C e3c0feeb
	ldr      r2, [pc, #0x14]          ; 020E3380 14209fe5
	mov      r1, #0x8c                ; 020E3384 8c10a0e3
	ldr      r2, [r2]                 ; 020E3388 002092e5
	ldr      r2, [r2, #0x1c]          ; 020E338C 1c2092e5
	smlabb   r0, r0, r1, r2           ; 020E3390 802100e1
	ldrsb    r0, [r0, #0xb1]          ; 020E3394 d10bd0e1
	pop      {r3, pc}                 ; 020E3398 0880bde8
	.word    0x0223B408          ; 020E339C


Sub_020E33A0::
; General logic (not yet identified)
; arm at 0x020E33A0, 0x32C bytes
; calls: Memset_020CA784, Sub_020CA7D4, Sub_020E36CC, Sub_020CB308, Sub_02092E88, MsgCopyStringPack1, Sub_02092ECC, Sub_02092EF8 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020E33A0 f0402de9
	sub      sp, sp, #0x74            ; 020E33A4 74d04de2
	ldr      r4, [pc, #0x314]         ; 020E33A8 14439fe5
	mov      r7, #0                   ; 020E33AC 0070a0e3
	ldr      r1, [r4]                 ; 020E33B0 001094e5
	mov      r0, r7                   ; 020E33B4 0700a0e1
	ldr      r2, [r1, #0x1c]          ; 020E33B8 1c2091e5
	mov      r1, r7                   ; 020E33BC 0710a0e1
	add      r2, r2, #0x24            ; 020E33C0 242082e2
	bl       Memset_020CA784          ; 020E33C4 ee9cffeb
	ldr      r0, [r4]                 ; 020E33C8 000094e5
	ldr      r5, [r4]                 ; 020E33CC 005094e5
	ldr      r1, [r0, #0x1c]          ; 020E33D0 1c1090e5
	mov      r6, #0                   ; 020E33D4 0060a0e3
	ldr      r1, [r1]                 ; 020E33D8 001091e5
	cmp      r1, #1                   ; 020E33DC 010051e3
	mov      r1, #0x61                ; 020E33E0 6110a0e3
	str      r1, [sp, #8]             ; 020E33E4 08108de5
	ldr      r2, [r5, #0x1c]          ; 020E33E8 1c2095e5
	mov      r1, #0x100               ; 020E33EC 011ca0e3
	ldrsh    r3, [r2, #0x10]          ; 020E33F0 f031d2e1
	mov      r2, #0xa8                ; 020E33F4 a820a0e3
	moveq    r7, #1                   ; 020E33F8 0170a003
	strb     r3, [sp, #0x20]          ; 020E33FC 2030cde5
	ldr      r3, [r5, #0x1c]          ; 020E3400 1c3095e5
	ldr      r3, [r3, #4]             ; 020E3404 043093e5
	strb     r3, [sp, #0x21]          ; 020E3408 2130cde5
	str      r2, [sp, #0x10]          ; 020E340C 10208de5
	str      r1, [sp, #0xc]           ; 020E3410 0c108de5
	ldr      r1, [r5, #0x1c]          ; 020E3414 1c1095e5
	mov      r5, #0x29                ; 020E3418 2950a0e3
	ldr      r1, [r1, #0x1c]          ; 020E341C 1c1091e5
	tst      r1, #0x2000              ; 020E3420 020a11e3
	strne    r2, [sp, #0x10]          ; 020E3424 10208d15
	ldr      ip, [r0, #0x1c]          ; 020E3428 1cc090e5
	add      r0, sp, #8               ; 020E342C 08008de2
	str      r6, [sp]                 ; 020E3430 00608de5
	str      r0, [sp, #4]             ; 020E3434 04008de5
	ldrsh    r3, [ip, #0xe]           ; 020E3438 fe30dce1
	mov      r1, r5                   ; 020E343C 0510a0e1
	mov      r2, r7                   ; 020E3440 0720a0e1
	add      r0, ip, #0x24            ; 020E3444 24008ce2
	and      r3, r3, #0xff            ; 020E3448 ff3003e2
	bl       Sub_020CA7D4             ; 020E344C e09cffeb
	ldr      r0, [r4]                 ; 020E3450 000094e5
	ldr      r0, [r0, #0x1c]          ; 020E3454 1c0090e5
	ldrsh    r1, [r0, #0x16]          ; 020E3458 f611d0e1
	add      r0, r0, #0x1700          ; 020E345C 170c80e2
	strh     r1, [r0, #0x5e]          ; 020E3460 be15c0e1
	bl       Sub_020E36CC             ; 020E3464 980000eb
	ldr      r0, [r4]                 ; 020E3468 000094e5
	ldr      r3, [r0, #0x1c]          ; 020E346C 1c3090e5
	add      r0, r3, #0x1700          ; 020E3470 170c83e2
	ldrsh    r1, [r0, #0x5a]          ; 020E3474 fa15d0e1
	ldrsh    r2, [r0, #0x5e]          ; 020E3478 fe25d0e1
	add      r0, r3, #0x28            ; 020E347C 280083e2
	bl       Sub_020CB308             ; 020E3480 a09fffeb
	rsb      r5, r5, #0x22c           ; 020E3484 8b5f65e2
	mov      r0, r5                   ; 020E3488 0500a0e1
	bl       Sub_02092E88             ; 020E348C 7dbefeeb
	; func pointer
	ldr      r1, [pc, #0x230]         ; 020E3490 30129fe5
	ldr      r0, [r4]                 ; 020E3494 000094e5
	str      r6, [sp, #0x2c]          ; 020E3498 2c608de5
	str      r6, [sp, #0x34]          ; 020E349C 34608de5
	str      r1, [sp, #0x30]          ; 020E34A0 30108de5
	ldr      r1, [r0, #0x1c]          ; 020E34A4 1c1090e5
	mov      r3, #1                   ; 020E34A8 0130a0e3
	ldr      r1, [r1]                 ; 020E34AC 001091e5
	mov      r2, #3                   ; 020E34B0 0320a0e3
	str      r1, [sp, #0x3c]          ; 020E34B4 3c108de5
	ldr      r1, [r0, #0x1c]          ; 020E34B8 1c1090e5
	ldr      ip, [r4]                 ; 020E34BC 00c094e5
	ldr      r1, [r1, #4]             ; 020E34C0 041091e5
	mov      r6, #3                   ; 020E34C4 0360a0e3
	strh     r5, [sp, #0x44]          ; 020E34C8 b454cde1
	str      r1, [sp, #0x40]          ; 020E34CC 40108de5
	ldr      r1, [r0, #0x1c]          ; 020E34D0 1c1090e5
	mov      r5, #1                   ; 020E34D4 0150a0e3
	ldrsh    r1, [r1, #0xc]           ; 020E34D8 fc10d1e1
	strh     r1, [sp, #0x46]          ; 020E34DC b614cde1
	ldr      r1, [r0, #0x1c]          ; 020E34E0 1c1090e5
	ldrsh    r1, [r1, #0xe]           ; 020E34E4 fe10d1e1
	add      r1, r1, #1               ; 020E34E8 011081e2
	strh     r1, [sp, #0x48]          ; 020E34EC b814cde1
	ldr      r1, [r0, #0x1c]          ; 020E34F0 1c1090e5
	ldrsh    r1, [r1, #0x10]          ; 020E34F4 f011d1e1
	strh     r1, [sp, #0x4a]          ; 020E34F8 ba14cde1
	ldr      r1, [r0, #0x1c]          ; 020E34FC 1c1090e5
	ldr      r1, [r1, #4]             ; 020E3500 041091e5
	strh     r1, [sp, #0x4c]          ; 020E3504 bc14cde1
	ldr      r1, [r0, #0x1c]          ; 020E3508 1c1090e5
	add      r1, r1, #0x1700          ; 020E350C 171c81e2
	ldrsh    r1, [r1, #0x5a]          ; 020E3510 fa15d1e1
	strh     r1, [sp, #0x4e]          ; 020E3514 be14cde1
	strh     r3, [sp, #0x50]          ; 020E3518 b035cde1
	strh     r2, [sp, #0x52]          ; 020E351C b225cde1
	ldr      r0, [r0, #0x1c]          ; 020E3520 1c0090e5
	mov      r3, #0xe                 ; 020E3524 0e30a0e3
	ldr      r0, [r0, #0x1c]          ; 020E3528 1c0090e5
	mov      r1, #2                   ; 020E352C 0210a0e3
	tst      r0, #0x2000              ; 020E3530 020a10e3
	movne    r0, #4                   ; 020E3534 0400a013
	strhne   r0, [sp, #0x52]          ; 020E3538 b205cd11
	ldr      r0, [ip, #0x1c]          ; 020E353C 1c009ce5
	ldrsh    r0, [r0, #0x14]          ; 020E3540 f401d0e1
	strh     r0, [sp, #0x54]          ; 020E3544 b405cde1
	ldr      r2, [ip, #0x1c]          ; 020E3548 1c209ce5
	mov      r0, #0x4d                ; 020E354C 4d00a0e3
	ldrsh    r7, [r2, #0x12]          ; 020E3550 f271d2e1
	mov      r2, #7                   ; 020E3554 0720a0e3
	strh     r7, [sp, #0x56]          ; 020E3558 b675cde1
	strh     r6, [sp, #0x58]          ; 020E355C b865cde1
	strh     r5, [sp, #0x60]          ; 020E3560 b056cde1
	strh     r3, [sp, #0x62]          ; 020E3564 b236cde1
	strh     r1, [sp, #0x64]          ; 020E3568 b416cde1
	ldr      r1, [ip, #0x1c]          ; 020E356C 1c109ce5
	add      r1, r1, #0xa6            ; 020E3570 a61081e2
	add      r1, r1, #0x1a00          ; 020E3574 1a1c81e2
	bl       MsgCopyStringPack1       ; 020E3578 fd9fffeb
	ldr      r0, [r4]                 ; 020E357C 000094e5
	mov      r2, #0x9000              ; 020E3580 092aa0e3
	ldr      r1, [r0, #0x1c]          ; 020E3584 1c1090e5
	add      r1, r1, #0xa6            ; 020E3588 a61081e2
	add      r1, r1, #0x1a00          ; 020E358C 1a1c81e2
	str      r2, [sp, #0x5c]          ; 020E3590 5c208de5
	str      r1, [sp, #0x68]          ; 020E3594 68108de5
	ldr      r1, [r0, #0x1c]          ; 020E3598 1c1090e5
	ldr      r1, [r1, #0x1c]          ; 020E359C 1c1091e5
	tst      r1, #0x100               ; 020E35A0 010c11e3
	orrne    r1, r2, #0x4000          ; 020E35A4 01198213
	bicne    r1, r1, #0x2000          ; 020E35A8 021ac113
	strne    r1, [sp, #0x5c]          ; 020E35AC 5c108d15
	orreq    r1, r2, #0x2000          ; 020E35B0 021a8203
	biceq    r1, r1, #0x4000          ; 020E35B4 0119c103
	streq    r1, [sp, #0x5c]          ; 020E35B8 5c108d05
	ldr      r1, [r0, #0x1c]          ; 020E35BC 1c1090e5
	ldr      r1, [r1, #0x1c]          ; 020E35C0 1c1091e5
	tst      r1, #0x200               ; 020E35C4 020c11e3
	ldrne    r1, [sp, #0x5c]          ; 020E35C8 5c109d15
	orrne    r1, r1, #0x80            ; 020E35CC 80108113
	strne    r1, [sp, #0x5c]          ; 020E35D0 5c108d15
	ldreq    r1, [sp, #0x5c]          ; 020E35D4 5c109d05
	orreq    r1, r1, #0x20            ; 020E35D8 20108103
	streq    r1, [sp, #0x5c]          ; 020E35DC 5c108d05
	ldr      r1, [r0, #0x1c]          ; 020E35E0 1c1090e5
	ldr      r1, [r1, #0x1c]          ; 020E35E4 1c1091e5
	tst      r1, #0x800               ; 020E35E8 020b11e3
	ldrne    r1, [sp, #0x5c]          ; 020E35EC 5c109d15
	orrne    r1, r1, #0x10000         ; 020E35F0 01188113
	strne    r1, [sp, #0x5c]          ; 020E35F4 5c108d15
	ldr      r1, [r0, #0x1c]          ; 020E35F8 1c1090e5
	ldr      r1, [r1, #0x1c]          ; 020E35FC 1c1091e5
	tst      r1, #0x4000              ; 020E3600 010911e3
	ldrne    r1, [sp, #0x5c]          ; 020E3604 5c109d15
	orrne    r1, r1, #0x20000         ; 020E3608 02188113
	strne    r1, [sp, #0x5c]          ; 020E360C 5c108d15
	ldr      r1, [r0, #0x1c]          ; 020E3610 1c1090e5
	ldr      r1, [r1, #0x1c]          ; 020E3614 1c1091e5
	tst      r1, #0x8000              ; 020E3618 020911e3
	ldrne    r1, [sp, #0x5c]          ; 020E361C 5c109d15
	orrne    r1, r1, #0x40000         ; 020E3620 01178113
	strne    r1, [sp, #0x5c]          ; 020E3624 5c108d15
	ldr      r1, [r0, #0x1c]          ; 020E3628 1c1090e5
	ldr      r1, [r1, #0x1c]          ; 020E362C 1c1091e5
	tst      r1, #0x1000              ; 020E3630 010a11e3
	movne    r2, #4                   ; 020E3634 0420a013
	movne    r1, #0x9100              ; 020E3638 911ca013
	strhne   r2, [sp, #0x58]          ; 020E363C b825cd11
	strne    r1, [sp, #0x5c]          ; 020E3640 5c108d15
	ldr      r1, [r0, #0x1c]          ; 020E3644 1c1090e5
	ldr      r1, [r1, #0x1c]          ; 020E3648 1c1091e5
	tst      r1, #0x10000             ; 020E364C 010811e3
	ldrne    r1, [sp, #0x5c]          ; 020E3650 5c109d15
	orrne    r1, r1, #0x80000         ; 020E3654 02178113
	strne    r1, [sp, #0x5c]          ; 020E3658 5c108d15
	ldr      r0, [r0, #0x1c]          ; 020E365C 1c0090e5
	ldr      r0, [r0, #0x1c]          ; 020E3660 1c0090e5
	tst      r0, #0x20000             ; 020E3664 020810e3
	ldrne    r0, [sp, #0x5c]          ; 020E3668 5c009d15
	orrne    r0, r0, #0x100000        ; 020E366C 01068013
	strne    r0, [sp, #0x5c]          ; 020E3670 5c008d15
	add      r0, sp, #0x2c            ; 020E3674 2c008de2
	bl       Sub_02092ECC             ; 020E3678 13befeeb
	bl       Sub_02092EF8             ; 020E367C 1dbefeeb
	ldr      r0, [r4]                 ; 020E3680 000094e5
	ldr      r0, [r0, #0x1c]          ; 020E3684 1c0090e5
	add      r0, r0, #0x1700          ; 020E3688 170c80e2
	ldrsh    r0, [r0, #0x5a]          ; 020E368C fa05d0e1
	bl       Sub_02093364             ; 020E3690 33bffeeb
	ldr      r0, [r4]                 ; 020E3694 000094e5
	ldr      r0, [r0, #0x1c]          ; 020E3698 1c0090e5
	ldr      r0, [r0, #0x1c]          ; 020E369C 1c0090e5
	bl       Sub_020E3044             ; 020E36A0 67feffeb
	bl       Sub_02093330             ; 020E36A4 21bffeeb
	ldr      r0, [r4]                 ; 020E36A8 000094e5
	mov      r1, #1                   ; 020E36AC 0110a0e3
	ldr      r0, [r0, #0x1c]          ; 020E36B0 1c0090e5
	add      r0, r0, #0x1700          ; 020E36B4 170c80e2
	strh     r1, [r0, #0x68]          ; 020E36B8 b816c0e1
	add      sp, sp, #0x74            ; 020E36BC 74d08de2
	pop      {r4, r5, r6, r7, pc}     ; 020E36C0 f080bde8
	.word    0x0223B408          ; 020E36C4
	; func pointer -> Sub_020E3D68
	.word    0x020E3D68          ; 020E36C8


Sub_020E36CC::
; Uses multiply instructions
; Contains a loop
; arm at 0x020E36CC, 0x640 bytes
; calls: MiCpuFill8, Sub_020AED04, SaveDigimonFindSlot, SaveDigimonGet, Sub_020CB5F4, DigimonUidValid, PartyContains, Sub_020AE4C4 ...
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020E36CC f84f2de9
	ldr      r5, [pc, #0x62c]         ; 020E36D0 2c569fe5
	mov      r6, #0                   ; 020E36D4 0060a0e3
	ldr      r0, [r5]                 ; 020E36D8 000095e5
	ldr      r2, [pc, #0x624]         ; 020E36DC 24269fe5
	ldr      r0, [r0, #0x1c]          ; 020E36E0 1c0090e5
	mov      r1, r6                   ; 020E36E4 0610a0e1
	add      r0, r0, #0x28            ; 020E36E8 280080e2
	mov      fp, #1                   ; 020E36EC 01b0a0e3
	bl       MiCpuFill8               ; 020E36F0 2492fceb
	ldr      r0, [r5]                 ; 020E36F4 000095e5
	ldr      r3, [r0, #0x1c]          ; 020E36F8 1c3090e5
	add      r1, r3, #0x1700          ; 020E36FC 171c83e2
	ldrsh    r0, [r1, #0x62]          ; 020E3700 f206d1e1
	cmp      r0, #1                   ; 020E3704 010050e3
	bne      .loc_020E3728            ; 020E3708 0600001a
	add      r0, r3, #0x1000          ; 020E370C 010a83e2
	ldr      r2, [r0, #0x60c]         ; 020E3710 0c2690e5
	ldr      r0, [r0, #0x608]         ; 020E3714 080690e5
	cmp      r2, r6                   ; 020E3718 060052e1
	cmpeq    r0, r6                   ; 020E371C 06005001
	strheq   r6, [r1, #0x5a]          ; 020E3720 ba65c101
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E3724 f88fbd08
.loc_020E3728:
	ldr      r0, [r3, #0x1c]          ; 020E3728 1c0093e5
	mov      sb, #0                   ; 020E372C 0090a0e3
	tst      r0, #0x1000              ; 020E3730 010a10e3
	beq      .loc_020E3960            ; 020E3734 8900000a
	mov      sl, sb                   ; 020E3738 09a0a0e1
	mov      r7, #4                   ; 020E373C 0470a0e3
	mov      r6, #3                   ; 020E3740 0360a0e3
	mov      r4, #2                   ; 020E3744 0240a0e3
.loc_020E3748:
	mov      r0, sl                   ; 020E3748 0a00a0e1
	bl       Sub_020AED04             ; 020E374C 6c2dffeb
	mov      r8, r0                   ; 020E3750 0080a0e1
	ldm      r8, {r0, r1}             ; 020E3754 030098e8
	cmp      r1, #0                   ; 020E3758 000051e3
	cmpeq    r0, #0                   ; 020E375C 00005003
	beq      .loc_020E3934            ; 020E3760 7300000a
	bl       SaveDigimonFindSlot      ; 020E3764 a529ffeb
	bl       SaveDigimonGet           ; 020E3768 bd29ffeb
	cmp      r0, #0                   ; 020E376C 000050e3
	beq      .loc_020E3934            ; 020E3770 6f00000a
	ldr      r0, [r5]                 ; 020E3774 000095e5
	ldr      r0, [r0, #0x1c]          ; 020E3778 1c0090e5
	ldr      r0, [r0, #0x1c]          ; 020E377C 1c0090e5
	tst      r0, #2                   ; 020E3780 020010e3
	beq      .loc_020E37E4            ; 020E3784 1600000a
	ldm      r8, {r0, r1}             ; 020E3788 030098e8
	bl       Sub_020CB5F4             ; 020E378C 989fffeb
	cmp      r0, #1                   ; 020E3790 010050e3
	bne      .loc_020E37E4            ; 020E3794 1200001a
	ldr      r1, [r5]                 ; 020E3798 001095e5
	add      r0, sb, #1               ; 020E379C 010089e2
	ldr      r2, [r1, #0x1c]          ; 020E37A0 1c2091e5
	lsl      r1, r0, #0x10            ; 020E37A4 0018a0e1
	mov      r0, #0x8c                ; 020E37A8 8c00a0e3
	smulbb   r0, sb, r0               ; 020E37AC 890060e1
	add      r2, r2, r0               ; 020E37B0 002082e0
	strb     sl, [r2, #0xb1]          ; 020E37B4 b1a0c2e5
	asr      sb, r1, #0x10            ; 020E37B8 4198a0e1
	ldr      r1, [r5]                 ; 020E37BC 001095e5
	ldr      r1, [r1, #0x1c]          ; 020E37C0 1c1091e5
	add      r1, r1, r0               ; 020E37C4 001081e0
	strh     r7, [r1, #0xa6]          ; 020E37C8 b67ac1e1
	ldr      r1, [r5]                 ; 020E37CC 001095e5
	ldm      r8, {r2, r3}             ; 020E37D0 0c0098e8
	ldr      r1, [r1, #0x1c]          ; 020E37D4 1c1091e5
	add      r0, r1, r0               ; 020E37D8 000081e0
	add      r0, r0, #0x9c            ; 020E37DC 9c0080e2
	stm      r0, {r2, r3}             ; 020E37E0 0c0080e8
.loc_020E37E4:
	ldr      r0, [r5]                 ; 020E37E4 000095e5
	ldr      r0, [r0, #0x1c]          ; 020E37E8 1c0090e5
	ldr      r0, [r0, #0x1c]          ; 020E37EC 1c0090e5
	tst      r0, #4                   ; 020E37F0 040010e3
	beq      .loc_020E3854            ; 020E37F4 1600000a
	ldm      r8, {r0, r1}             ; 020E37F8 030098e8
	bl       Sub_020CB5F4             ; 020E37FC 7c9fffeb
	cmp      r0, #2                   ; 020E3800 020050e3
	bne      .loc_020E3854            ; 020E3804 1200001a
	ldr      r1, [r5]                 ; 020E3808 001095e5
	add      r0, sb, #1               ; 020E380C 010089e2
	ldr      r2, [r1, #0x1c]          ; 020E3810 1c2091e5
	lsl      r1, r0, #0x10            ; 020E3814 0018a0e1
	mov      r0, #0x8c                ; 020E3818 8c00a0e3
	smulbb   r0, sb, r0               ; 020E381C 890060e1
	add      r2, r2, r0               ; 020E3820 002082e0
	strb     sl, [r2, #0xb1]          ; 020E3824 b1a0c2e5
	asr      sb, r1, #0x10            ; 020E3828 4198a0e1
	ldr      r1, [r5]                 ; 020E382C 001095e5
	ldr      r1, [r1, #0x1c]          ; 020E3830 1c1091e5
	add      r1, r1, r0               ; 020E3834 001081e0
	strh     r6, [r1, #0xa6]          ; 020E3838 b66ac1e1
	ldr      r1, [r5]                 ; 020E383C 001095e5
	ldm      r8, {r2, r3}             ; 020E3840 0c0098e8
	ldr      r1, [r1, #0x1c]          ; 020E3844 1c1091e5
	add      r0, r1, r0               ; 020E3848 000081e0
	add      r0, r0, #0x9c            ; 020E384C 9c0080e2
	stm      r0, {r2, r3}             ; 020E3850 0c0080e8
.loc_020E3854:
	ldr      r0, [r5]                 ; 020E3854 000095e5
	ldr      r0, [r0, #0x1c]          ; 020E3858 1c0090e5
	ldr      r0, [r0, #0x1c]          ; 020E385C 1c0090e5
	tst      r0, #8                   ; 020E3860 080010e3
	beq      .loc_020E38C4            ; 020E3864 1600000a
	ldm      r8, {r0, r1}             ; 020E3868 030098e8
	bl       Sub_020CB5F4             ; 020E386C 609fffeb
	cmp      r0, #3                   ; 020E3870 030050e3
	bne      .loc_020E38C4            ; 020E3874 1200001a
	ldr      r1, [r5]                 ; 020E3878 001095e5
	add      r0, sb, #1               ; 020E387C 010089e2
	ldr      r2, [r1, #0x1c]          ; 020E3880 1c2091e5
	lsl      r1, r0, #0x10            ; 020E3884 0018a0e1
	mov      r0, #0x8c                ; 020E3888 8c00a0e3
	smulbb   r0, sb, r0               ; 020E388C 890060e1
	add      r2, r2, r0               ; 020E3890 002082e0
	strb     sl, [r2, #0xb1]          ; 020E3894 b1a0c2e5
	asr      sb, r1, #0x10            ; 020E3898 4198a0e1
	ldr      r1, [r5]                 ; 020E389C 001095e5
	ldr      r1, [r1, #0x1c]          ; 020E38A0 1c1091e5
	add      r1, r1, r0               ; 020E38A4 001081e0
	strh     r4, [r1, #0xa6]          ; 020E38A8 b64ac1e1
	ldr      r1, [r5]                 ; 020E38AC 001095e5
	ldm      r8, {r2, r3}             ; 020E38B0 0c0098e8
	ldr      r1, [r1, #0x1c]          ; 020E38B4 1c1091e5
	add      r0, r1, r0               ; 020E38B8 000081e0
	add      r0, r0, #0x9c            ; 020E38BC 9c0080e2
	stm      r0, {r2, r3}             ; 020E38C0 0c0080e8
.loc_020E38C4:
	ldr      r0, [r5]                 ; 020E38C4 000095e5
	ldr      r0, [r0, #0x1c]          ; 020E38C8 1c0090e5
	ldr      r0, [r0, #0x1c]          ; 020E38CC 1c0090e5
	tst      r0, #0x10                ; 020E38D0 100010e3
	beq      .loc_020E3934            ; 020E38D4 1600000a
	ldm      r8, {r0, r1}             ; 020E38D8 030098e8
	bl       Sub_020CB5F4             ; 020E38DC 449fffeb
	cmp      r0, #4                   ; 020E38E0 040050e3
	bne      .loc_020E3934            ; 020E38E4 1200001a
	ldr      r1, [r5]                 ; 020E38E8 001095e5
	add      r0, sb, #1               ; 020E38EC 010089e2
	ldr      r2, [r1, #0x1c]          ; 020E38F0 1c2091e5
	lsl      r1, r0, #0x10            ; 020E38F4 0018a0e1
	mov      r0, #0x8c                ; 020E38F8 8c00a0e3
	smulbb   r0, sb, r0               ; 020E38FC 890060e1
	add      r2, r2, r0               ; 020E3900 002082e0
	strb     sl, [r2, #0xb1]          ; 020E3904 b1a0c2e5
	asr      sb, r1, #0x10            ; 020E3908 4198a0e1
	ldr      r1, [r5]                 ; 020E390C 001095e5
	ldr      r1, [r1, #0x1c]          ; 020E3910 1c1091e5
	add      r1, r1, r0               ; 020E3914 001081e0
	strh     fp, [r1, #0xa6]          ; 020E3918 b6bac1e1
	ldr      r1, [r5]                 ; 020E391C 001095e5
	ldm      r8, {r2, r3}             ; 020E3920 0c0098e8
	ldr      r1, [r1, #0x1c]          ; 020E3924 1c1091e5
	add      r0, r1, r0               ; 020E3928 000081e0
	add      r0, r0, #0x9c            ; 020E392C 9c0080e2
	stm      r0, {r2, r3}             ; 020E3930 0c0080e8
.loc_020E3934:
	add      r0, sl, #1               ; 020E3934 01008ae2
	lsl      r0, r0, #0x10            ; 020E3938 0008a0e1
	asr      sl, r0, #0x10            ; 020E393C 40a8a0e1
	cmp      sl, #8                   ; 020E3940 08005ae3
	blt      .loc_020E3748            ; 020E3944 7fffffba
	ldr      r0, [pc, #0x3b4]         ; 020E3948 b4039fe5
	ldr      r0, [r0]                 ; 020E394C 000090e5
	ldr      r0, [r0, #0x1c]          ; 020E3950 1c0090e5
	add      r0, r0, #0x1700          ; 020E3954 170c80e2
	strh     sb, [r0, #0x5a]          ; 020E3958 ba95c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E395C f88fbde8
.loc_020E3960:
	mov      fp, sb                   ; 020E3960 09b0a0e1
.loc_020E3964:
	mov      r0, fp                   ; 020E3964 0b00a0e1
	bl       SaveDigimonGet           ; 020E3968 3d29ffeb
	mov      r7, r0                   ; 020E396C 0070a0e1
	bl       DigimonUidValid          ; 020E3970 4429ffeb
	cmp      r0, #0                   ; 020E3974 000050e3
	beq      .loc_020E3C88            ; 020E3978 c200000a
	ldr      r0, [r5]                 ; 020E397C 000095e5
	ldr      r2, [r0, #0x1c]          ; 020E3980 1c2090e5
	add      r0, r2, #0x1700          ; 020E3984 170c82e2
	ldrsh    r0, [r0, #0x62]          ; 020E3988 f206d0e1
	cmp      r0, #0                   ; 020E398C 000050e3
	bne      .loc_020E39EC            ; 020E3990 1500001a
	mov      r1, #0                   ; 020E3994 0010a0e3
	mov      r0, r1                   ; 020E3998 0100a0e1
.loc_020E399C:
	add      r3, r2, r0, lsl #3       ; 020E399C 803182e0
	add      r3, r3, #0x1000          ; 020E39A0 013a83e2
	ldr      sl, [r3, #0x60c]         ; 020E39A4 0ca693e5
	ldr      ip, [r3, #0x608]         ; 020E39A8 08c693e5
	cmp      sl, #0                   ; 020E39AC 00005ae3
	cmpeq    ip, #0                   ; 020E39B0 00005c03
	beq      .loc_020E39E0            ; 020E39B4 0900000a
	ldm      r7, {r4, r8}             ; 020E39B8 100197e8
	cmp      r8, sl                   ; 020E39BC 0a0058e1
	cmpeq    r4, ip                   ; 020E39C0 0c005401
	moveq    r1, #1                   ; 020E39C4 0110a003
	beq      .loc_020E39E0            ; 020E39C8 0400000a
	add      r0, r0, #1               ; 020E39CC 010080e2
	lsl      r0, r0, #0x10            ; 020E39D0 0008a0e1
	asr      r0, r0, #0x10            ; 020E39D4 4008a0e1
	cmp      r0, #0x28                ; 020E39D8 280050e3
	blt      .loc_020E399C            ; 020E39DC eeffffba
.loc_020E39E0:
	cmp      r1, #0                   ; 020E39E0 000051e3
	bne      .loc_020E3C88            ; 020E39E4 a700001a
	b        .loc_020E3A48            ; 020E39E8 160000ea
.loc_020E39EC:
	cmp      r0, #1                   ; 020E39EC 010050e3
	bne      .loc_020E3A48            ; 020E39F0 1400001a
	mov      r0, #0                   ; 020E39F4 0000a0e3
	mov      r1, r0                   ; 020E39F8 0010a0e1
.loc_020E39FC:
	add      r3, r2, r1, lsl #3       ; 020E39FC 813182e0
	add      r3, r3, #0x1000          ; 020E3A00 013a83e2
	ldr      sl, [r3, #0x60c]         ; 020E3A04 0ca693e5
	ldr      ip, [r3, #0x608]         ; 020E3A08 08c693e5
	cmp      sl, #0                   ; 020E3A0C 00005ae3
	cmpeq    ip, #0                   ; 020E3A10 00005c03
	beq      .loc_020E3A40            ; 020E3A14 0900000a
	ldm      r7, {r4, r8}             ; 020E3A18 100197e8
	cmp      r8, sl                   ; 020E3A1C 0a0058e1
	cmpeq    r4, ip                   ; 020E3A20 0c005401
	moveq    r0, #1                   ; 020E3A24 0100a003
	beq      .loc_020E3A40            ; 020E3A28 0400000a
	add      r1, r1, #1               ; 020E3A2C 011081e2
	lsl      r1, r1, #0x10            ; 020E3A30 0118a0e1
	asr      r1, r1, #0x10            ; 020E3A34 4118a0e1
	cmp      r1, #0x28                ; 020E3A38 280051e3
	blt      .loc_020E39FC            ; 020E3A3C eeffffba
.loc_020E3A40:
	cmp      r0, #0                   ; 020E3A40 000050e3
	beq      .loc_020E3C88            ; 020E3A44 8f00000a
.loc_020E3A48:
	mov      sl, #0                   ; 020E3A48 00a0a0e3
	mov      r8, #6                   ; 020E3A4C 0680a0e3
	ldm      r7, {r0, r1}             ; 020E3A50 030097e8
	mov      r4, #0x8c                ; 020E3A54 8c40a0e3
	bl       PartyContains            ; 020E3A58 832affeb
	cmp      r0, #0                   ; 020E3A5C 000050e3
	movne    r8, sl                   ; 020E3A60 0a80a011
	mov      r2, #0                   ; 020E3A64 0020a0e3
	ldm      r7, {r0, r1}             ; 020E3A68 030097e8
	bl       Sub_020AE4C4             ; 020E3A6C 942affeb
	cmp      r0, #0                   ; 020E3A70 000050e3
	movne    r8, #1                   ; 020E3A74 0180a013
	mov      r2, #1                   ; 020E3A78 0120a0e3
	ldm      r7, {r0, r1}             ; 020E3A7C 030097e8
	bl       Sub_020AE4C4             ; 020E3A80 8f2affeb
	cmp      r0, #0                   ; 020E3A84 000050e3
	movne    r8, #2                   ; 020E3A88 0280a013
	mov      r2, #2                   ; 020E3A8C 0220a0e3
	ldm      r7, {r0, r1}             ; 020E3A90 030097e8
	bl       Sub_020AE4C4             ; 020E3A94 8a2affeb
	cmp      r0, #0                   ; 020E3A98 000050e3
	movne    r8, #3                   ; 020E3A9C 0380a013
	mov      r2, #3                   ; 020E3AA0 0320a0e3
	ldm      r7, {r0, r1}             ; 020E3AA4 030097e8
	bl       Sub_020AE4C4             ; 020E3AA8 852affeb
	cmp      r0, #0                   ; 020E3AAC 000050e3
	movne    r8, #4                   ; 020E3AB0 0480a013
	ldm      r7, {r0, r1}             ; 020E3AB4 030097e8
	bl       Sub_020AE508             ; 020E3AB8 922affeb
	cmp      r0, #0                   ; 020E3ABC 000050e3
	ldr      r0, [pc, #0x23c]         ; 020E3AC0 3c029fe5
	movne    r8, #5                   ; 020E3AC4 0580a013
	ldr      r0, [r0]                 ; 020E3AC8 000090e5
	ldr      r2, [r0, #0x1c]          ; 020E3ACC 1c2090e5
	ldr      r1, [r2, #0x1c]          ; 020E3AD0 1c1092e5
	tst      r1, #1                   ; 020E3AD4 010011e3
	beq      .loc_020E3B0C            ; 020E3AD8 0b00000a
	cmp      r8, #0                   ; 020E3ADC 000058e3
	bne      .loc_020E3B0C            ; 020E3AE0 0900001a
	smlabb   r1, sb, r4, r2           ; 020E3AE4 892401e1
	add      r2, sb, #1               ; 020E3AE8 012089e2
	lsl      r2, r2, #0x10            ; 020E3AEC 0228a0e1
	asr      sb, r2, #0x10            ; 020E3AF0 4298a0e1
	add      r2, sl, #1               ; 020E3AF4 01208ae2
	lsl      r2, r2, #0x10            ; 020E3AF8 0228a0e1
	asr      sl, r2, #0x10            ; 020E3AFC 42a8a0e1
	add      r1, r1, #0x9c            ; 020E3B00 9c1081e2
	ldm      r7, {r2, r3}             ; 020E3B04 0c0097e8
	stm      r1, {r2, r3}             ; 020E3B08 0c0081e8
.loc_020E3B0C:
	ldr      r2, [r0, #0x1c]          ; 020E3B0C 1c2090e5
	ldr      r1, [r2, #0x1c]          ; 020E3B10 1c1092e5
	tst      r1, #2                   ; 020E3B14 020011e3
	beq      .loc_020E3B4C            ; 020E3B18 0b00000a
	cmp      r8, #1                   ; 020E3B1C 010058e3
	bne      .loc_020E3B4C            ; 020E3B20 0900001a
	smlabb   r1, sb, r4, r2           ; 020E3B24 892401e1
	add      r2, sb, #1               ; 020E3B28 012089e2
	lsl      r2, r2, #0x10            ; 020E3B2C 0228a0e1
	asr      sb, r2, #0x10            ; 020E3B30 4298a0e1
	add      r2, sl, #1               ; 020E3B34 01208ae2
	lsl      r2, r2, #0x10            ; 020E3B38 0228a0e1
	asr      sl, r2, #0x10            ; 020E3B3C 42a8a0e1
	add      r1, r1, #0x9c            ; 020E3B40 9c1081e2
	ldm      r7, {r2, r3}             ; 020E3B44 0c0097e8
	stm      r1, {r2, r3}             ; 020E3B48 0c0081e8
.loc_020E3B4C:
	ldr      r2, [r0, #0x1c]          ; 020E3B4C 1c2090e5
	ldr      r1, [r2, #0x1c]          ; 020E3B50 1c1092e5
	tst      r1, #4                   ; 020E3B54 040011e3
	beq      .loc_020E3B8C            ; 020E3B58 0b00000a
	cmp      r8, #2                   ; 020E3B5C 020058e3
	bne      .loc_020E3B8C            ; 020E3B60 0900001a
	smlabb   r1, sb, r4, r2           ; 020E3B64 892401e1
	add      r2, sb, #1               ; 020E3B68 012089e2
	lsl      r2, r2, #0x10            ; 020E3B6C 0228a0e1
	asr      sb, r2, #0x10            ; 020E3B70 4298a0e1
	add      r2, sl, #1               ; 020E3B74 01208ae2
	lsl      r2, r2, #0x10            ; 020E3B78 0228a0e1
	asr      sl, r2, #0x10            ; 020E3B7C 42a8a0e1
	add      r1, r1, #0x9c            ; 020E3B80 9c1081e2
	ldm      r7, {r2, r3}             ; 020E3B84 0c0097e8
	stm      r1, {r2, r3}             ; 020E3B88 0c0081e8
.loc_020E3B8C:
	ldr      r2, [r0, #0x1c]          ; 020E3B8C 1c2090e5
	ldr      r1, [r2, #0x1c]          ; 020E3B90 1c1092e5
	tst      r1, #8                   ; 020E3B94 080011e3
	beq      .loc_020E3BCC            ; 020E3B98 0b00000a
	cmp      r8, #3                   ; 020E3B9C 030058e3
	bne      .loc_020E3BCC            ; 020E3BA0 0900001a
	smlabb   r1, sb, r4, r2           ; 020E3BA4 892401e1
	add      r2, sb, #1               ; 020E3BA8 012089e2
	lsl      r2, r2, #0x10            ; 020E3BAC 0228a0e1
	asr      sb, r2, #0x10            ; 020E3BB0 4298a0e1
	add      r2, sl, #1               ; 020E3BB4 01208ae2
	lsl      r2, r2, #0x10            ; 020E3BB8 0228a0e1
	asr      sl, r2, #0x10            ; 020E3BBC 42a8a0e1
	add      r1, r1, #0x9c            ; 020E3BC0 9c1081e2
	ldm      r7, {r2, r3}             ; 020E3BC4 0c0097e8
	stm      r1, {r2, r3}             ; 020E3BC8 0c0081e8
.loc_020E3BCC:
	ldr      r2, [r0, #0x1c]          ; 020E3BCC 1c2090e5
	ldr      r1, [r2, #0x1c]          ; 020E3BD0 1c1092e5
	tst      r1, #0x10                ; 020E3BD4 100011e3
	beq      .loc_020E3C0C            ; 020E3BD8 0b00000a
	cmp      r8, #4                   ; 020E3BDC 040058e3
	bne      .loc_020E3C0C            ; 020E3BE0 0900001a
	smlabb   r1, sb, r4, r2           ; 020E3BE4 892401e1
	add      r2, sb, #1               ; 020E3BE8 012089e2
	lsl      r2, r2, #0x10            ; 020E3BEC 0228a0e1
	asr      sb, r2, #0x10            ; 020E3BF0 4298a0e1
	add      r2, sl, #1               ; 020E3BF4 01208ae2
	lsl      r2, r2, #0x10            ; 020E3BF8 0228a0e1
	asr      sl, r2, #0x10            ; 020E3BFC 42a8a0e1
	add      r1, r1, #0x9c            ; 020E3C00 9c1081e2
	ldm      r7, {r2, r3}             ; 020E3C04 0c0097e8
	stm      r1, {r2, r3}             ; 020E3C08 0c0081e8
.loc_020E3C0C:
	ldr      r2, [r0, #0x1c]          ; 020E3C0C 1c2090e5
	ldr      r1, [r2, #0x1c]          ; 020E3C10 1c1092e5
	tst      r1, #0x20                ; 020E3C14 200011e3
	beq      .loc_020E3C4C            ; 020E3C18 0b00000a
	cmp      r8, #5                   ; 020E3C1C 050058e3
	bne      .loc_020E3C4C            ; 020E3C20 0900001a
	smlabb   r1, sb, r4, r2           ; 020E3C24 892401e1
	add      r2, sb, #1               ; 020E3C28 012089e2
	lsl      r2, r2, #0x10            ; 020E3C2C 0228a0e1
	asr      sb, r2, #0x10            ; 020E3C30 4298a0e1
	add      r2, sl, #1               ; 020E3C34 01208ae2
	lsl      r2, r2, #0x10            ; 020E3C38 0228a0e1
	asr      sl, r2, #0x10            ; 020E3C3C 42a8a0e1
	add      r1, r1, #0x9c            ; 020E3C40 9c1081e2
	ldm      r7, {r2, r3}             ; 020E3C44 0c0097e8
	stm      r1, {r2, r3}             ; 020E3C48 0c0081e8
.loc_020E3C4C:
	cmp      sl, #0                   ; 020E3C4C 00005ae3
	bne      .loc_020E3C88            ; 020E3C50 0c00001a
	ldr      r1, [r0, #0x1c]          ; 020E3C54 1c1090e5
	ldr      r0, [r1, #0x1c]          ; 020E3C58 1c0091e5
	tst      r0, #0x40                ; 020E3C5C 400010e3
	beq      .loc_020E3C88            ; 020E3C60 0800000a
	cmp      r8, #6                   ; 020E3C64 060058e3
	bne      .loc_020E3C88            ; 020E3C68 0600001a
	smlabb   r1, sb, r4, r1           ; 020E3C6C 891401e1
	add      r0, sb, #1               ; 020E3C70 010089e2
	lsl      r0, r0, #0x10            ; 020E3C74 0008a0e1
	add      r1, r1, #0x9c            ; 020E3C78 9c1081e2
	ldm      r7, {r2, r3}             ; 020E3C7C 0c0097e8
	stm      r1, {r2, r3}             ; 020E3C80 0c0081e8
	asr      sb, r0, #0x10            ; 020E3C84 4098a0e1
.loc_020E3C88:
	add      r0, fp, #1               ; 020E3C88 01008be2
	lsl      r0, r0, #0x10            ; 020E3C8C 0008a0e1
	asr      fp, r0, #0x10            ; 020E3C90 40b8a0e1
	cmp      fp, #0x28                ; 020E3C94 28005be3
	blt      .loc_020E3964            ; 020E3C98 31ffffba
	ldr      r0, [r5]                 ; 020E3C9C 000095e5
	ldr      r0, [r0, #0x1c]          ; 020E3CA0 1c0090e5
	add      r0, r0, #0x1700          ; 020E3CA4 170c80e2
	strh     sb, [r0, #0x5c]          ; 020E3CA8 bc95c0e1
	ldr      r0, [r5]                 ; 020E3CAC 000095e5
	ldr      r0, [r0, #0x1c]          ; 020E3CB0 1c0090e5
	ldr      r0, [r0, #0x1c]          ; 020E3CB4 1c0090e5
	tst      r0, #0x400               ; 020E3CB8 010b10e3
	beq      .loc_020E3CF0            ; 020E3CBC 0b00000a
	bl       Sub_020E3044             ; 020E3CC0 dffcffeb
	cmp      sb, r0                   ; 020E3CC4 000059e1
	bge      .loc_020E3CF0            ; 020E3CC8 080000aa
	ldr      r0, [r5]                 ; 020E3CCC 000095e5
	add      r2, sb, #1               ; 020E3CD0 012089e2
	ldr      r1, [r0, #0x1c]          ; 020E3CD4 1c1090e5
	mov      r0, #0x8c                ; 020E3CD8 8c00a0e3
	smlabb   r1, sb, r0, r1           ; 020E3CDC 891001e1
	str      r6, [r1, #0x9c]          ; 020E3CE0 9c6081e5
	lsl      r0, r2, #0x10            ; 020E3CE4 0208a0e1
	str      r6, [r1, #0xa0]          ; 020E3CE8 a06081e5
	asr      sb, r0, #0x10            ; 020E3CEC 4098a0e1
.loc_020E3CF0:
	ldr      r0, [r5]                 ; 020E3CF0 000095e5
	ldr      r0, [r0, #0x1c]          ; 020E3CF4 1c0090e5
	add      r0, r0, #0x1700          ; 020E3CF8 170c80e2
	strh     sb, [r0, #0x5a]          ; 020E3CFC ba95c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E3D00 f88fbde8
	.word    0x0223B408          ; 020E3D04
	.word    0x000015E0          ; 020E3D08


Sub_020E3D0C::
; General logic (not yet identified)
; arm at 0x020E3D0C, 0x5C bytes
; calls: Sub_020CA888, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020E3D0C 10402de9
	ldr      r4, [pc, #0x48]          ; 020E3D10 48409fe5
	mov      r0, #0                   ; 020E3D14 0000a0e3
	ldr      r2, [r4]                 ; 020E3D18 002094e5
	mov      r1, r0                   ; 020E3D1C 0010a0e1
	ldr      r2, [r2, #0x1c]          ; 020E3D20 1c2092e5
	add      r2, r2, #0x24            ; 020E3D24 242082e2
	bl       Sub_020CA888             ; 020E3D28 d69affeb
	ldr      r0, [r4]                 ; 020E3D2C 000094e5
	ldr      r4, [r0, #0x1c]          ; 020E3D30 1c4090e5
	cmp      r4, #0                   ; 020E3D34 000054e3
	beq      .loc_020E3D40            ; 020E3D38 0000000a
	bl       AllocCountDec            ; 020E3D3C fb58feeb
.loc_020E3D40:
	ldr      r0, [pc, #0x1c]          ; 020E3D40 1c009fe5
	mov      r1, r4                   ; 020E3D44 0410a0e1
	ldr      r0, [r0]                 ; 020E3D48 000090e5
	bl       HeapFree                 ; 020E3D4C 6a12fdeb
	ldr      r0, [pc, #8]             ; 020E3D50 08009fe5
	mov      r1, #0                   ; 020E3D54 0010a0e3
	str      r1, [r0]                 ; 020E3D58 001080e5
	pop      {r4, pc}                 ; 020E3D5C 1080bde8
	.word    0x0223B408          ; 020E3D60
	.word    0x02173614          ; 020E3D64


Sub_020E3D68::
; Uses multiply instructions
; Contains a loop
; arm at 0x020E3D68, 0x798 bytes
; calls: Sub_0209310C, Sub_02093398, Sub_0209320C, Sub_020AED04, SaveDigimonFindSlot, SaveDigimonGet, SpeciesGetInfo, ItemGetRecord ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020E3D68 f04f2de9
	sub      sp, sp, #0x44            ; 020E3D6C 44d04de2
	; ptr 0x02144630
	ldr      r5, [pc, #0x75c]         ; 020E3D70 5c579fe5
	add      r4, sp, #0x24            ; 020E3D74 24408de2
	ldm      r5!, {r0, r1, r2, r3}    ; 020E3D78 0f00b5e8
	str      r4, [sp, #0x10]          ; 020E3D7C 10408de5
	stm      r4!, {r0, r1, r2, r3}    ; 020E3D80 0f00a4e8
	ldm      r5, {r0, r1, r2, r3}     ; 020E3D84 0f0095e8
	stm      r4, {r0, r1, r2, r3}     ; 020E3D88 0f0084e8
	add      r0, sp, #0x20            ; 020E3D8C 20008de2
	add      r1, sp, #0x1e            ; 020E3D90 1e108de2
	add      r2, sp, #0x1c            ; 020E3D94 1c208de2
	mov      r4, #0x8c                ; 020E3D98 8c40a0e3
	mov      r6, #2                   ; 020E3D9C 0260a0e3
	bl       Sub_0209310C             ; 020E3DA0 d9bcfeeb
	ldrsh    r0, [sp, #0x20]          ; 020E3DA4 f002dde1
	mov      sl, #0                   ; 020E3DA8 00a0a0e3
	cmp      r0, #0                   ; 020E3DAC 000050e3
	addle    sp, sp, #0x44            ; 020E3DB0 44d08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E3DB4 f08fbdd8
	ldr      r0, [sp, #0x3c]          ; 020E3DB8 3c009de5
	ldr      r5, [pc, #0x714]         ; 020E3DBC 14579fe5
	str      r0, [sp, #0xc]           ; 020E3DC0 0c008de5
	ldr      r0, [sp, #0x40]          ; 020E3DC4 40009de5
	mov      fp, sl                   ; 020E3DC8 0ab0a0e1
	str      r0, [sp, #8]             ; 020E3DCC 08008de5
	mvn      r0, #0                   ; 020E3DD0 0000e0e3
	str      r0, [sp, #0x14]          ; 020E3DD4 14008de5
	rsb      r0, r0, #0x118           ; 020E3DD8 460f60e2
	str      r0, [sp, #0x18]          ; 020E3DDC 18008de5
.loc_020E3DE0:
	ldr      r1, [r5]                 ; 020E3DE0 001095e5
	ldrsh    r0, [sp, #0x1e]          ; 020E3DE4 fe01dde1
	ldr      r2, [r1, #0x1c]          ; 020E3DE8 1c2091e5
	add      r0, sl, r0               ; 020E3DEC 00008ae0
	mla      r3, r0, r4, r2           ; 020E3DF0 902423e0
	ldr      r0, [r3, #0x9c]          ; 020E3DF4 9c0093e5
	ldr      r1, [r3, #0xa0]          ; 020E3DF8 a01093e5
	cmp      r1, #0                   ; 020E3DFC 000051e3
	cmpeq    r0, #0                   ; 020E3E00 00005003
	bne      .loc_020E3E74            ; 020E3E04 1a00001a
	; ptr 0x0215AEE0
	ldr      r0, [pc, #0x6cc]         ; 020E3E08 cc069fe5
	mov      r1, fp                   ; 020E3E0C 0b10a0e1
	str      r0, [sp]                 ; 020E3E10 00008de5
	mov      r0, sl                   ; 020E3E14 0a00a0e1
	mov      r2, #8                   ; 020E3E18 0820a0e3
	mov      r3, fp                   ; 020E3E1C 0b30a0e1
	bl       Sub_02093398             ; 020E3E20 5cbdfeeb
	; ptr 0x0215AEF4
	ldr      r0, [pc, #0x6b4]         ; 020E3E24 b4069fe5
	mov      r1, #1                   ; 020E3E28 0110a0e3
	str      r0, [sp]                 ; 020E3E2C 00008de5
	mov      r0, sl                   ; 020E3E30 0a00a0e1
	mov      r2, #0x70                ; 020E3E34 7020a0e3
	mov      r3, fp                   ; 020E3E38 0b30a0e1
	bl       Sub_02093398             ; 020E3E3C 55bdfeeb
	; ptr 0x0215AEF8
	ldr      r0, [pc, #0x69c]         ; 020E3E40 9c069fe5
	mov      r1, r6                   ; 020E3E44 0610a0e1
	str      r0, [sp]                 ; 020E3E48 00008de5
	mov      r0, sl                   ; 020E3E4C 0a00a0e1
	mov      r2, #0x18                ; 020E3E50 1820a0e3
	mov      r3, fp                   ; 020E3E54 0b30a0e1
	bl       Sub_02093398             ; 020E3E58 4ebdfeeb
	ldr      r1, [sp, #0x14]          ; 020E3E5C 14109de5
	mov      r0, sl                   ; 020E3E60 0a00a0e1
	bl       Sub_0209320C             ; 020E3E64 e8bcfeeb
	mov      r0, sl                   ; 020E3E68 0a00a0e1
	ldr      r1, [sp, #0x14]          ; 020E3E6C 14109de5
	b        .loc_020E44B0            ; 020E3E70 8e0100ea
.loc_020E3E74:
	ldr      r2, [r2, #0x1c]          ; 020E3E74 1c2092e5
	tst      r2, #0x1000              ; 020E3E78 010a12e3
	beq      .loc_020E4278            ; 020E3E7C fd00000a
	ldrsb    r0, [r3, #0xb1]          ; 020E3E80 d10bd3e1
	bl       Sub_020AED04             ; 020E3E84 9e2bffeb
	movs     sb, r0                   ; 020E3E88 0090b0e1
	beq      .loc_020E44B4            ; 020E3E8C 8801000a
	ldm      sb, {r0, r1}             ; 020E3E90 030099e8
	bl       SaveDigimonFindSlot      ; 020E3E94 d927ffeb
	bl       SaveDigimonGet           ; 020E3E98 f127ffeb
	movs     r8, r0                   ; 020E3E9C 0080b0e1
	addeq    sp, sp, #0x44            ; 020E3EA0 44d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E3EA4 f08fbd08
	ldrsh    r0, [r8, #0xc]           ; 020E3EA8 fc00d8e1
	bl       SpeciesGetInfo           ; 020E3EAC 4922ffeb
	movs     r7, r0                   ; 020E3EB0 0070b0e1
	addeq    sp, sp, #0x44            ; 020E3EB4 44d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E3EB8 f08fbd08
	add      r0, r8, #0xe             ; 020E3EBC 0e0088e2
	str      r0, [sp]                 ; 020E3EC0 00008de5
	ldr      r8, [r5]                 ; 020E3EC4 008095e5
	ldrsh    r3, [sp, #0x1e]          ; 020E3EC8 fe31dde1
	ldr      ip, [r8, #0x1c]          ; 020E3ECC 1cc098e5
	mov      r0, sl                   ; 020E3ED0 0a00a0e1
	add      r8, sl, r3               ; 020E3ED4 03808ae0
	mla      r3, r8, r4, ip           ; 020E3ED8 98c423e0
	ldrsh    r3, [r3, #0xae]          ; 020E3EDC fe3ad3e1
	mov      r1, fp                   ; 020E3EE0 0b10a0e1
	mov      r2, #8                   ; 020E3EE4 0820a0e3
	bl       Sub_02093398             ; 020E3EE8 2abdfeeb
	; ptr 0x0215AEFC
	ldr      r0, [pc, #0x5f4]         ; 020E3EEC f4059fe5
	mov      r1, #1                   ; 020E3EF0 0110a0e3
	str      r0, [sp]                 ; 020E3EF4 00008de5
	ldr      r8, [r5]                 ; 020E3EF8 008095e5
	ldrsh    r3, [sp, #0x1e]          ; 020E3EFC fe31dde1
	ldr      ip, [r8, #0x1c]          ; 020E3F00 1cc098e5
	mov      r0, sl                   ; 020E3F04 0a00a0e1
	add      r8, sl, r3               ; 020E3F08 03808ae0
	mla      r3, r8, r4, ip           ; 020E3F0C 98c423e0
	ldrsh    r3, [r3, #0xae]          ; 020E3F10 fe3ad3e1
	mov      r2, fp                   ; 020E3F14 0b20a0e1
	bl       Sub_02093398             ; 020E3F18 1ebdfeeb
	ldrsh    r0, [sb, #8]             ; 020E3F1C f800d9e1
	bl       ItemGetRecord            ; 020E3F20 6f22ffeb
	mov      r8, r0                   ; 020E3F24 0080a0e1
	ldrsh    r1, [sb, #8]             ; 020E3F28 f810d9e1
	ldr      r0, [sp, #0x18]          ; 020E3F2C 18009de5
	cmp      r1, r0                   ; 020E3F30 000051e1
	blt      .loc_020E3FAC            ; 020E3F34 1c0000ba
	mov      r0, sl                   ; 020E3F38 0a00a0e1
	mov      r1, #3                   ; 020E3F3C 0310a0e3
	bl       Sub_0209320C             ; 020E3F40 b1bcfeeb
	ldrsh    r0, [r8, #4]             ; 020E3F44 f400d8e1
	bl       MsgGetStringBank7        ; 020E3F48 498900eb
	str      r0, [sp]                 ; 020E3F4C 00008de5
	ldr      r7, [r5]                 ; 020E3F50 007095e5
	ldrsh    r3, [sp, #0x1e]          ; 020E3F54 fe31dde1
	ldr      r8, [r7, #0x1c]          ; 020E3F58 1c8097e5
	mov      r0, sl                   ; 020E3F5C 0a00a0e1
	add      r7, sl, r3               ; 020E3F60 03708ae0
	mla      r3, r7, r4, r8           ; 020E3F64 978423e0
	ldrsh    r3, [r3, #0xae]          ; 020E3F68 fe3ad3e1
	mov      r1, r6                   ; 020E3F6C 0610a0e1
	mov      r2, #0x80                ; 020E3F70 8020a0e3
	bl       Sub_02093398             ; 020E3F74 07bdfeeb
	; ptr 0x0215AF00
	ldr      r0, [pc, #0x56c]         ; 020E3F78 6c059fe5
.loc_020E3F7C:
	str      r0, [sp]                 ; 020E3F7C 00008de5
	ldr      r7, [r5]                 ; 020E3F80 007095e5
	ldrsh    r3, [sp, #0x1e]          ; 020E3F84 fe31dde1
	ldr      r8, [r7, #0x1c]          ; 020E3F88 1c8097e5
	mov      r0, sl                   ; 020E3F8C 0a00a0e1
	add      r7, sl, r3               ; 020E3F90 03708ae0
	mla      r3, r7, r4, r8           ; 020E3F94 978423e0
	ldrsh    r3, [r3, #0xae]          ; 020E3F98 fe3ad3e1
	mov      r1, #3                   ; 020E3F9C 0310a0e3
	mov      r2, #0xb8                ; 020E3FA0 b820a0e3
	bl       Sub_02093398             ; 020E3FA4 fbbcfeeb
	b        .loc_020E44B4            ; 020E3FA8 410100ea
.loc_020E3FAC:
	ldr      r0, [r8, #0xc]           ; 020E3FAC 0c0098e5
	ldrsb    r0, [r0, #8]             ; 020E3FB0 d800d0e1
	cmp      r0, #0                   ; 020E3FB4 000050e3
	ble      .loc_020E44B4            ; 020E3FB8 3d0100da
	ldrsb    r1, [sb, #0xa]           ; 020E3FBC da10d9e1
	sub      r1, r1, #1               ; 020E3FC0 011041e2
	lsl      r1, r1, #0x18            ; 020E3FC4 011ca0e1
	asr      r1, r1, #0x18            ; 020E3FC8 411ca0e1
	and      r1, r1, #0xff            ; 020E3FCC ff1001e2
	cmp      r1, #1                   ; 020E3FD0 010051e3
	bhi      .loc_020E406C            ; 020E3FD4 2400008a
	cmp      r0, #0xf                 ; 020E3FD8 0f0050e3
	bne      .loc_020E3FF0            ; 020E3FDC 0300001a
	lsl      r0, sl, #6               ; 020E3FE0 0a03a0e1
	str      r0, [sp, #4]             ; 020E3FE4 04008de5
	ldr      r0, [sp, #0xc]           ; 020E3FE8 0c009de5
	b        .loc_020E4020            ; 020E3FEC 0b0000ea
.loc_020E3FF0:
	cmp      r0, #6                   ; 020E3FF0 060050e3
	blt      .loc_020E4010            ; 020E3FF4 050000ba
	cmp      r0, #0xe                 ; 020E3FF8 0e0050e3
	bgt      .loc_020E4010            ; 020E3FFC 030000ca
	lsl      r0, sl, #6               ; 020E4000 0a03a0e1
	str      r0, [sp, #4]             ; 020E4004 04008de5
	ldr      r0, [sp, #8]             ; 020E4008 08009de5
	b        .loc_020E4020            ; 020E400C 030000ea
.loc_020E4010:
	ldr      r1, [sp, #0x10]          ; 020E4010 10109de5
	ldr      r0, [r1, r0, lsl #2]     ; 020E4014 000191e7
	lsl      r1, sl, #6               ; 020E4018 0a13a0e1
	str      r1, [sp, #4]             ; 020E401C 04108de5
.loc_020E4020:
	ldr      r1, [r5]                 ; 020E4020 001095e5
	mov      r2, #7                   ; 020E4024 0720a0e3
	ldr      r1, [r1, #0x1c]          ; 020E4028 1c1091e5
	add      r1, r1, #0x6a            ; 020E402C 6a1081e2
	add      r1, r1, #0x1700          ; 020E4030 171c81e2
	add      r1, r1, sl, lsl #6       ; 020E4034 0a1381e0
	bl       MsgCopyStringPack1       ; 020E4038 4d9dffeb
	ldr      r1, [r5]                 ; 020E403C 001095e5
	mov      r0, sl                   ; 020E4040 0a00a0e1
	ldr      ip, [r1, #0x1c]          ; 020E4044 1cc091e5
	mov      r1, r6                   ; 020E4048 0610a0e1
	add      r2, ip, #0x6a            ; 020E404C 6a208ce2
	add      r3, r2, #0x1700          ; 020E4050 173c82e2
	ldr      r2, [sp, #4]             ; 020E4054 04209de5
	add      r2, r3, r2               ; 020E4058 022083e0
	str      r2, [sp]                 ; 020E405C 00208de5
	mov      r2, #0x80                ; 020E4060 8020a0e3
	ldrsh    r3, [sp, #0x1e]          ; 020E4064 fe31dde1
	b        .loc_020E408C            ; 020E4068 070000ea
.loc_020E406C:
	; ptr 0x0215AF04
	ldr      r0, [pc, #0x47c]         ; 020E406C 7c049fe5
	mov      r1, r6                   ; 020E4070 0610a0e1
	str      r0, [sp]                 ; 020E4074 00008de5
	ldr      ip, [r5]                 ; 020E4078 00c095e5
	ldrsh    r3, [sp, #0x1e]          ; 020E407C fe31dde1
	ldr      ip, [ip, #0x1c]          ; 020E4080 1cc09ce5
	mov      r0, sl                   ; 020E4084 0a00a0e1
	mov      r2, #0x80                ; 020E4088 8020a0e3
.loc_020E408C:
	add      r3, sl, r3               ; 020E408C 03308ae0
	mla      ip, r3, r4, ip           ; 020E4090 93c42ce0
	ldrsh    r3, [ip, #0xae]          ; 020E4094 fe3adce1
	bl       Sub_02093398             ; 020E4098 bebcfeeb
	ldr      r1, [r8, #0xc]           ; 020E409C 0c1098e5
	mov      r0, #1                   ; 020E40A0 0100a0e3
	ldrsb    r2, [r1, #8]             ; 020E40A4 d820d1e1
	cmp      r2, #6                   ; 020E40A8 060052e3
	ldreq    r3, [r7]                 ; 020E40AC 00309705
	ldrsbeq  r3, [r3, #3]             ; 020E40B0 d330d301
	cmpeq    r3, #0                   ; 020E40B4 00005303
	moveq    r0, r6                   ; 020E40B8 0600a001
	cmp      r2, #7                   ; 020E40BC 070052e3
	ldreq    r3, [r7]                 ; 020E40C0 00309705
	ldrsbeq  r3, [r3, #3]             ; 020E40C4 d330d301
	cmpeq    r3, #1                   ; 020E40C8 01005303
	moveq    r0, r6                   ; 020E40CC 0600a001
	cmp      r2, #8                   ; 020E40D0 080052e3
	ldreq    r3, [r7]                 ; 020E40D4 00309705
	ldrsbeq  r3, [r3, #3]             ; 020E40D8 d330d301
	cmpeq    r3, #2                   ; 020E40DC 02005303
	moveq    r0, r6                   ; 020E40E0 0600a001
	cmp      r2, #9                   ; 020E40E4 090052e3
	ldreq    r3, [r7]                 ; 020E40E8 00309705
	ldrsbeq  r3, [r3, #3]             ; 020E40EC d330d301
	cmpeq    r3, #3                   ; 020E40F0 03005303
	moveq    r0, r6                   ; 020E40F4 0600a001
	cmp      r2, #0xa                 ; 020E40F8 0a0052e3
	ldreq    r3, [r7]                 ; 020E40FC 00309705
	ldrsbeq  r3, [r3, #3]             ; 020E4100 d330d301
	cmpeq    r3, #4                   ; 020E4104 04005303
	moveq    r0, r6                   ; 020E4108 0600a001
	cmp      r2, #0xb                 ; 020E410C 0b0052e3
	ldreq    r3, [r7]                 ; 020E4110 00309705
	ldrsbeq  r3, [r3, #3]             ; 020E4114 d330d301
	cmpeq    r3, #5                   ; 020E4118 05005303
	moveq    r0, r6                   ; 020E411C 0600a001
	cmp      r2, #0xc                 ; 020E4120 0c0052e3
	ldreq    r3, [r7]                 ; 020E4124 00309705
	ldrsbeq  r3, [r3, #3]             ; 020E4128 d330d301
	cmpeq    r3, #6                   ; 020E412C 06005303
	moveq    r0, r6                   ; 020E4130 0600a001
	cmp      r2, #0xd                 ; 020E4134 0d0052e3
	ldreq    r3, [r7]                 ; 020E4138 00309705
	ldrsbeq  r3, [r3, #3]             ; 020E413C d330d301
	cmpeq    r3, #7                   ; 020E4140 07005303
	moveq    r0, r6                   ; 020E4144 0600a001
	cmp      r2, #0xe                 ; 020E4148 0e0052e3
	ldreq    r2, [r7]                 ; 020E414C 00209705
	ldrsbeq  r2, [r2, #3]             ; 020E4150 d320d201
	cmpeq    r2, #8                   ; 020E4154 08005203
	ldrsb    r2, [sb, #0xa]           ; 020E4158 da20d9e1
	moveq    r0, r6                   ; 020E415C 0600a001
	cmp      r2, #2                   ; 020E4160 020052e3
	bne      .loc_020E41E0            ; 020E4164 1d00001a
	mov      r2, #0x18                ; 020E4168 1820a0e3
	str      r2, [sp]                 ; 020E416C 00208de5
	ldrsh    r3, [r1, #0xc]           ; 020E4170 fc30d1e1
	ldr      r1, [r5]                 ; 020E4174 001095e5
	mov      r2, #4                   ; 020E4178 0420a0e3
	smulbb   r0, r3, r0               ; 020E417C 830060e1
	ldr      r3, [r1, #0x1c]          ; 020E4180 1c3091e5
	asr      r1, r0, #0x1f            ; 020E4184 c01fa0e1
	add      r3, r3, #0xea            ; 020E4188 ea3083e2
	add      r3, r3, #0x1800          ; 020E418C 063b83e2
	add      r3, r3, sl, lsl #5       ; 020E4190 8a3283e0
	bl       NumberToText             ; 020E4194 0704ffeb
	ldr      r1, [r5]                 ; 020E4198 001095e5
	mov      r0, sl                   ; 020E419C 0a00a0e1
	ldr      r3, [r1, #0x1c]          ; 020E41A0 1c3091e5
	mov      r1, #3                   ; 020E41A4 0310a0e3
	add      r2, r3, #0xea            ; 020E41A8 ea2083e2
	add      r2, r2, #0x1800          ; 020E41AC 062b82e2
	add      r2, r2, sl, lsl #5       ; 020E41B0 8a2282e0
	str      r2, [sp]                 ; 020E41B4 00208de5
	ldrsh    r7, [sp, #0x1e]          ; 020E41B8 fe71dde1
	mov      r2, #0xb8                ; 020E41BC b820a0e3
	add      r7, sl, r7               ; 020E41C0 07708ae0
	mla      r3, r7, r4, r3           ; 020E41C4 973423e0
	ldrsh    r3, [r3, #0xae]          ; 020E41C8 fe3ad3e1
	bl       Sub_02093398             ; 020E41CC 71bcfeeb
	mov      r0, sl                   ; 020E41D0 0a00a0e1
	mov      r1, fp                   ; 020E41D4 0b10a0e1
.loc_020E41D8:
	bl       Sub_0209320C             ; 020E41D8 0bbcfeeb
	b        .loc_020E44B4            ; 020E41DC b40000ea
.loc_020E41E0:
	cmp      r2, #1                   ; 020E41E0 010052e3
	bne      .loc_020E425C            ; 020E41E4 1c00001a
	mov      r2, #0x18                ; 020E41E8 1820a0e3
	str      r2, [sp]                 ; 020E41EC 00208de5
	ldrsh    r3, [r1, #0xa]           ; 020E41F0 fa30d1e1
	ldr      r1, [r5]                 ; 020E41F4 001095e5
	mov      r2, #4                   ; 020E41F8 0420a0e3
	smulbb   r0, r3, r0               ; 020E41FC 830060e1
	ldr      r3, [r1, #0x1c]          ; 020E4200 1c3091e5
	asr      r1, r0, #0x1f            ; 020E4204 c01fa0e1
	add      r3, r3, #0xea            ; 020E4208 ea3083e2
	add      r3, r3, #0x1800          ; 020E420C 063b83e2
	add      r3, r3, sl, lsl #5       ; 020E4210 8a3283e0
	bl       NumberToText             ; 020E4214 e703ffeb
	ldr      r1, [r5]                 ; 020E4218 001095e5
	mov      r0, sl                   ; 020E421C 0a00a0e1
	ldr      r3, [r1, #0x1c]          ; 020E4220 1c3091e5
	mov      r1, #3                   ; 020E4224 0310a0e3
	add      r2, r3, #0xea            ; 020E4228 ea2083e2
	add      r2, r2, #0x1800          ; 020E422C 062b82e2
	add      r2, r2, sl, lsl #5       ; 020E4230 8a2282e0
	str      r2, [sp]                 ; 020E4234 00208de5
	ldrsh    r7, [sp, #0x1e]          ; 020E4238 fe71dde1
	mov      r2, #0xb8                ; 020E423C b820a0e3
	add      r7, sl, r7               ; 020E4240 07708ae0
	mla      r3, r7, r4, r3           ; 020E4244 973423e0
	ldrsh    r3, [r3, #0xae]          ; 020E4248 fe3ad3e1
	bl       Sub_02093398             ; 020E424C 51bcfeeb
	mov      r0, sl                   ; 020E4250 0a00a0e1
	mov      r1, #1                   ; 020E4254 0110a0e3
	b        .loc_020E41D8            ; 020E4258 deffffea
.loc_020E425C:
	cmp      r2, #0                   ; 020E425C 000052e3
	bne      .loc_020E44B4            ; 020E4260 9300001a
	mov      r0, sl                   ; 020E4264 0a00a0e1
	mov      r1, r6                   ; 020E4268 0610a0e1
	bl       Sub_0209320C             ; 020E426C e6bbfeeb
	; ptr 0x0215AF08
	ldr      r0, [pc, #0x27c]         ; 020E4270 7c029fe5
	b        .loc_020E3F7C            ; 020E4274 40ffffea
.loc_020E4278:
	bl       SaveDigimonFindSlot      ; 020E4278 e026ffeb
	bl       SaveDigimonGet           ; 020E427C f826ffeb
	movs     r7, r0                   ; 020E4280 0070b0e1
	addeq    sp, sp, #0x44            ; 020E4284 44d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E4288 f08fbd08
	ldrsh    r0, [r7, #0xc]           ; 020E428C fc00d7e1
	bl       SpeciesGetInfo           ; 020E4290 5021ffeb
	movs     sb, r0                   ; 020E4294 0090b0e1
	addeq    sp, sp, #0x44            ; 020E4298 44d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E429C f08fbd08
	add      r0, r7, #0xe             ; 020E42A0 0e0087e2
	str      r0, [sp]                 ; 020E42A4 00008de5
	ldr      r8, [r5]                 ; 020E42A8 008095e5
	ldrsh    r3, [sp, #0x1e]          ; 020E42AC fe31dde1
	ldr      ip, [r8, #0x1c]          ; 020E42B0 1cc098e5
	mov      r0, sl                   ; 020E42B4 0a00a0e1
	add      r8, sl, r3               ; 020E42B8 03808ae0
	mla      r3, r8, r4, ip           ; 020E42BC 98c423e0
	ldrsh    r3, [r3, #0xae]          ; 020E42C0 fe3ad3e1
	mov      r1, fp                   ; 020E42C4 0b10a0e1
	mov      r2, #8                   ; 020E42C8 0820a0e3
	bl       Sub_02093398             ; 020E42CC 31bcfeeb
	mov      r0, #6                   ; 020E42D0 0600a0e3
	mul      r8, sl, r0               ; 020E42D4 9a0008e0
	ldr      r0, [r5]                 ; 020E42D8 000095e5
	ldrsb    r2, [r7, #0x3c]          ; 020E42DC dc23d7e1
	ldr      r0, [r0, #0x1c]          ; 020E42E0 1c0090e5
	; ptr 0x0215AF0C
	ldr      r1, [pc, #0x20c]         ; 020E42E4 0c129fe5
	add      r0, r0, #0xb2            ; 020E42E8 b20080e2
	add      r0, r0, #0x1900          ; 020E42EC 190c80e2
	add      r0, r0, r8               ; 020E42F0 080080e0
	bl       Sprintf                  ; 020E42F4 2ce9fceb
	ldr      r1, [r5]                 ; 020E42F8 001095e5
	mov      r0, sl                   ; 020E42FC 0a00a0e1
	ldr      r3, [r1, #0x1c]          ; 020E4300 1c3091e5
	mov      r1, #1                   ; 020E4304 0110a0e3
	add      r2, r3, #0xb2            ; 020E4308 b22083e2
	add      r2, r2, #0x1900          ; 020E430C 192c82e2
	add      r2, r2, r8               ; 020E4310 082082e0
	str      r2, [sp]                 ; 020E4314 00208de5
	ldrsh    r8, [sp, #0x1e]          ; 020E4318 fe81dde1
	mov      r2, #0x70                ; 020E431C 7020a0e3
	add      r8, sl, r8               ; 020E4320 08808ae0
	mla      r3, r8, r4, r3           ; 020E4324 983423e0
	ldrsh    r3, [r3, #0xae]          ; 020E4328 fe3ad3e1
	bl       Sub_02093398             ; 020E432C 19bcfeeb
	ldr      r1, [r5]                 ; 020E4330 001095e5
	ldrsh    r0, [sp, #0x1e]          ; 020E4334 fe01dde1
	ldr      r1, [r1, #0x1c]          ; 020E4338 1c1091e5
	add      r0, sl, r0               ; 020E433C 00008ae0
	mla      r1, r0, r4, r1           ; 020E4340 901421e0
	ldr      r0, [r1, #0x9c]          ; 020E4344 9c0091e5
	ldr      r1, [r1, #0xa0]          ; 020E4348 a01091e5
	bl       Sub_020CB5F4             ; 020E434C a89cffeb
	cmp      r0, #0                   ; 020E4350 000050e3
	beq      .loc_020E436C            ; 020E4354 0400000a
	cmp      r0, #5                   ; 020E4358 050050e3
	beq      .loc_020E4370            ; 020E435C 0300000a
	cmp      r0, #6                   ; 020E4360 060050e3
	beq      .loc_020E4374            ; 020E4364 0200000a
	b        .loc_020E4390            ; 020E4368 080000ea
.loc_020E436C:
	b        .loc_020E4374            ; 020E436C 000000ea
.loc_020E4370:
	b        .loc_020E4374            ; 020E4370 ffffffea
.loc_020E4374:
	ldr      r1, [r5]                 ; 020E4374 001095e5
	lsl      r8, sl, #6               ; 020E4378 0a83a0e1
	ldr      r1, [r1, #0x1c]          ; 020E437C 1c1091e5
	add      r1, r1, #0x6a            ; 020E4380 6a1081e2
	add      r1, r1, #0x1700          ; 020E4384 171c81e2
	add      r1, r1, sl, lsl #6       ; 020E4388 0a1381e0
	b        .loc_020E43FC            ; 020E438C 1a0000ea
.loc_020E4390:
	ldr      r1, [r5]                 ; 020E4390 001095e5
	ldr      r2, [r1, #0x1c]          ; 020E4394 1c2091e5
	ldr      r1, [r2, #0x1c]          ; 020E4398 1c1092e5
	tst      r1, #0x200               ; 020E439C 020c11e3
	beq      .loc_020E43EC            ; 020E43A0 1100000a
	add      r0, r2, #0xd6            ; 020E43A4 d60082e2
	str      fp, [sp]                 ; 020E43A8 00b08de5
	add      r3, r0, #0x1900          ; 020E43AC 193c80e2
	ldrh     r0, [r7, #0x44]          ; 020E43B0 b404d7e1
	mov      r1, #0                   ; 020E43B4 0010a0e3
	mov      r2, #3                   ; 020E43B8 0320a0e3
	bl       NumberToText             ; 020E43BC 7d03ffeb
	ldr      r0, [r5]                 ; 020E43C0 000095e5
	; ptr 0x0215AF10
	ldr      r1, [pc, #0x130]         ; 020E43C4 30119fe5
	ldr      r2, [r0, #0x1c]          ; 020E43C8 1c2090e5
	lsl      r8, sl, #6               ; 020E43CC 0a83a0e1
	add      r0, r2, #0x6a            ; 020E43D0 6a0082e2
	add      r0, r0, #0x1700          ; 020E43D4 170c80e2
	add      r2, r2, #0xd6            ; 020E43D8 d62082e2
	add      r0, r0, sl, lsl #6       ; 020E43DC 0a0380e0
	add      r2, r2, #0x1900          ; 020E43E0 192c82e2
	bl       Sprintf                  ; 020E43E4 f0e8fceb
	b        .loc_020E4400            ; 020E43E8 040000ea
.loc_020E43EC:
	add      r1, r2, #0x6a            ; 020E43EC 6a1082e2
	add      r1, r1, #0x1700          ; 020E43F0 171c81e2
	add      r1, r1, sl, lsl #6       ; 020E43F4 0a1381e0
	lsl      r8, sl, #6               ; 020E43F8 0a83a0e1
.loc_020E43FC:
	bl       Sub_020CB68C             ; 020E43FC a29cffeb
.loc_020E4400:
	ldr      r1, [r5]                 ; 020E4400 001095e5
	mov      r0, sl                   ; 020E4404 0a00a0e1
	ldr      r3, [r1, #0x1c]          ; 020E4408 1c3091e5
	mov      r1, r6                   ; 020E440C 0610a0e1
	add      r2, r3, #0x6a            ; 020E4410 6a2083e2
	add      r2, r2, #0x1700          ; 020E4414 172c82e2
	add      r2, r2, r8               ; 020E4418 082082e0
	str      r2, [sp]                 ; 020E441C 00208de5
	ldrsh    r8, [sp, #0x1e]          ; 020E4420 fe81dde1
	mov      r2, #0x88                ; 020E4424 8820a0e3
	add      r8, sl, r8               ; 020E4428 08808ae0
	mla      r3, r8, r4, r3           ; 020E442C 983423e0
	ldrsh    r3, [r3, #0xae]          ; 020E4430 fe3ad3e1
	bl       Sub_02093398             ; 020E4434 d7bbfeeb
	ldr      r0, [r7, #0x24]          ; 020E4438 240097e5
	tst      r0, #8                   ; 020E443C 080010e3
	beq      .loc_020E4450            ; 020E4440 0200000a
	mov      r0, sl                   ; 020E4444 0a00a0e1
	mov      r1, #0x20                ; 020E4448 2010a0e3
	b        .loc_020E41D8            ; 020E444C 61ffffea
.loc_020E4450:
	tst      r0, #4                   ; 020E4450 040010e3
	beq      .loc_020E4464            ; 020E4454 0200000a
	mov      r0, sl                   ; 020E4458 0a00a0e1
	mov      r1, #0x21                ; 020E445C 2110a0e3
	b        .loc_020E41D8            ; 020E4460 5cffffea
.loc_020E4464:
	tst      r0, #2                   ; 020E4464 020010e3
	beq      .loc_020E4478            ; 020E4468 0200000a
	mov      r0, sl                   ; 020E446C 0a00a0e1
	mov      r1, #0x1f                ; 020E4470 1f10a0e3
	b        .loc_020E41D8            ; 020E4474 57ffffea
.loc_020E4478:
	tst      r0, #0x10                ; 020E4478 100010e3
	mov      r0, sl                   ; 020E447C 0a00a0e1
	beq      .loc_020E448C            ; 020E4480 0100000a
	mov      r1, #0x22                ; 020E4484 2210a0e3
	b        .loc_020E41D8            ; 020E4488 52ffffea
.loc_020E448C:
	ldr      r1, [sb]                 ; 020E448C 001099e5
	ldrsb    r1, [r1, #3]             ; 020E4490 d310d1e1
	bl       Sub_0209320C             ; 020E4494 5cbbfeeb
	ldr      r1, [sb]                 ; 020E4498 001099e5
	mov      r0, sl                   ; 020E449C 0a00a0e1
	ldrsb    r1, [r1, #2]             ; 020E44A0 d210d1e1
	add      r1, r1, #0x18            ; 020E44A4 181081e2
	lsl      r1, r1, #0x10            ; 020E44A8 0118a0e1
	asr      r1, r1, #0x10            ; 020E44AC 4118a0e1
.loc_020E44B0:
	bl       Sub_02093228             ; 020E44B0 5cbbfeeb
.loc_020E44B4:
	add      r0, sl, #1               ; 020E44B4 01008ae2
	lsl      r0, r0, #0x10            ; 020E44B8 0008a0e1
	asr      sl, r0, #0x10            ; 020E44BC 40a8a0e1
	ldrsh    r1, [sp, #0x20]          ; 020E44C0 f012dde1
	cmp      r1, r0, asr #16          ; 020E44C4 400851e1
	bgt      .loc_020E3DE0            ; 020E44C8 44feffca
	add      sp, sp, #0x44            ; 020E44CC 44d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E44D0 f08fbde8
	.word    0x02144630          ; 020E44D4
	.word    0x0223B408          ; 020E44D8
	.word    0x0215AEE0          ; 020E44DC
	.word    0x0215AEF4          ; 020E44E0
	.word    0x0215AEF8          ; 020E44E4
	.word    0x0215AEFC          ; 020E44E8
	.word    0x0215AF00          ; 020E44EC
	.word    0x0215AF04          ; 020E44F0
	.word    0x0215AF08          ; 020E44F4
	.word    0x0215AF0C          ; 020E44F8
	.word    0x0215AF10          ; 020E44FC


Sub_020E4500::
; Uses multiply instructions
; Contains a loop
; arm at 0x020E4500, 0x350 bytes
; calls: Sub_0209310C, UiObjSetFlag2, Sub_020931F0, Sub_020930A8, Sub_02093738, MsgCopyStringPack1, MsgWindowOpen, MsgWindowIsClosed ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020E4500 78402de9
	sub      sp, sp, #0x6c            ; 020E4504 6cd04de2
	add      r0, sp, #4               ; 020E4508 04008de2
	add      r1, sp, #2               ; 020E450C 02108de2
	add      r2, sp, #0               ; 020E4510 00208de2
	bl       Sub_0209310C             ; 020E4514 fcbafeeb
	ldr      r4, [pc, #0x328]         ; 020E4518 28439fe5
	mov      r1, #0                   ; 020E451C 0010a0e3
	ldr      r0, [r4]                 ; 020E4520 000094e5
	ldr      r0, [r0, #0x1c]          ; 020E4524 1c0090e5
	add      r0, r0, #0x1700          ; 020E4528 170c80e2
	strh     r1, [r0, #0x64]          ; 020E452C b416c0e1
	ldr      r0, [r4]                 ; 020E4530 000094e5
	ldr      r3, [r0, #0x1c]          ; 020E4534 1c3090e5
	add      r0, r3, #0x1700          ; 020E4538 170c83e2
	ldrsh    r2, [r0, #0x58]          ; 020E453C f825d0e1
	cmp      r2, #0                   ; 020E4540 000052e3
	bne      .loc_020E4734            ; 020E4544 7a00001a
	ldr      r2, [r3, #0x1c]          ; 020E4548 1c2093e5
	tst      r2, #0x80                ; 020E454C 800012e3
	bne      .loc_020E4568            ; 020E4550 0400001a
	ldrsh    r0, [r0, #0x68]          ; 020E4554 f806d0e1
	cmp      r0, #0                   ; 020E4558 000050e3
	beq      .loc_020E4568            ; 020E455C 0100000a
	add      r0, r3, #0x24            ; 020E4560 240083e2
	bl       UiObjSetFlag2            ; 020E4564 fe98ffeb
.loc_020E4568:
	bl       Sub_020931F0             ; 020E4568 20bbfeeb
	cmp      r0, #0                   ; 020E456C 000050e3
	beq      .loc_020E4810            ; 020E4570 a600000a
	ldr      r0, [r4]                 ; 020E4574 000094e5
	ldr      r2, [r0, #0x1c]          ; 020E4578 1c2090e5
	ldr      r0, [r2, #0x1c]          ; 020E457C 1c0092e5
	tst      r0, #0x80                ; 020E4580 800010e3
	beq      .loc_020E4810            ; 020E4584 a100000a
	add      r0, r2, #0x1700          ; 020E4588 170c82e2
	ldrsh    r1, [r0, #0x60]          ; 020E458C f016d0e1
	cmp      r1, #0                   ; 020E4590 000051e3
	ldrsheq  r1, [r0, #0x66]          ; 020E4594 f616d001
	cmpeq    r1, #0                   ; 020E4598 00005103
	bne      .loc_020E4810            ; 020E459C 9b00001a
	ldrsh    r0, [r0, #0x68]          ; 020E45A0 f806d0e1
	cmp      r0, #0                   ; 020E45A4 000050e3
	beq      .loc_020E45B8            ; 020E45A8 0200000a
	add      r0, r2, #0x24            ; 020E45AC 240082e2
	mov      r1, #1                   ; 020E45B0 0110a0e3
	bl       UiObjSetFlag2            ; 020E45B4 ea98ffeb
.loc_020E45B8:
	mov      r5, #1                   ; 020E45B8 0150a0e3
	mov      r0, r5                   ; 020E45BC 0500a0e1
	bl       Sub_020930A8             ; 020E45C0 b8bafeeb
	mov      r0, r5                   ; 020E45C4 0500a0e1
	bl       Sub_02093738             ; 020E45C8 5abcfeeb
	ldr      r0, [r4]                 ; 020E45CC 000094e5
	sub      r1, r5, #2               ; 020E45D0 021045e2
	ldr      r0, [r0, #0x1c]          ; 020E45D4 1c0090e5
	ldr      r2, [pc, #0x26c]         ; 020E45D8 6c229fe5
	add      r0, r0, #0x1700          ; 020E45DC 170c80e2
	ldrsh    r6, [r0, #0x58]          ; 020E45E0 f865d0e1
	mov      r3, #4                   ; 020E45E4 0430a0e3
	mov      r5, #0                   ; 020E45E8 0050a0e3
	add      r6, r6, #1               ; 020E45EC 016086e2
	strh     r6, [r0, #0x58]          ; 020E45F0 b865c0e1
	ldr      r0, [r4]                 ; 020E45F4 000094e5
	ldr      r6, [r0, #0x1c]          ; 020E45F8 1c6090e5
	ldr      r6, [r6]                 ; 020E45FC 006096e5
	str      r6, [sp, #0x20]          ; 020E4600 20608de5
	ldr      r6, [r0, #0x1c]          ; 020E4604 1c6090e5
	ldr      r6, [r6, #8]             ; 020E4608 086096e5
	str      r6, [sp, #0x24]          ; 020E460C 24608de5
	str      r1, [sp, #0x28]          ; 020E4610 28108de5
	ldr      r1, [r0, #0x1c]          ; 020E4614 1c1090e5
	ldrsh    r1, [r1, #0xc]           ; 020E4618 fc10d1e1
	add      r6, r1, #3               ; 020E461C 036081e2
	and      r1, r6, #0xff            ; 020E4620 ff1006e2
	strb     r6, [sp, #0x2e]          ; 020E4624 2e60cde5
	strb     r1, [sp, #0x2d]          ; 020E4628 2d10cde5
	strb     r1, [sp, #0x2c]          ; 020E462C 2c10cde5
	ldr      r1, [r0, #0x1c]          ; 020E4630 1c1090e5
	mov      r6, #6                   ; 020E4634 0660a0e3
	add      r1, r1, #0x1700          ; 020E4638 171c81e2
	ldrsh    r1, [r1, #0x5e]          ; 020E463C fe15d1e1
	str      r1, [sp, #0x34]          ; 020E4640 34108de5
	ldr      r0, [r0, #0x1c]          ; 020E4644 1c0090e5
	add      r0, r0, #0x750           ; 020E4648 750e80e2
	add      r0, r0, #0x1000          ; 020E464C 010a80e2
	str      r0, [sp, #0x44]          ; 020E4650 44008de5
	str      r3, [sp, #0x38]          ; 020E4654 38308de5
	str      r2, [sp, #0x48]          ; 020E4658 48208de5
.loc_020E465C:
	ldr      r0, [r4]                 ; 020E465C 000094e5
	mov      r2, r6                   ; 020E4660 0620a0e1
	ldr      r1, [r0, #0x1c]          ; 020E4664 1c1090e5
	add      r0, r5, #0xb             ; 020E4668 0b0085e2
	add      r1, r1, #0xe6            ; 020E466C e61081e2
	add      r1, r1, #0x1900          ; 020E4670 191c81e2
	add      r1, r1, r5, lsl #5       ; 020E4674 851281e0
	bl       MsgCopyStringPack1       ; 020E4678 bd9bffeb
	add      r0, r5, #1               ; 020E467C 010085e2
	lsl      r0, r0, #0x10            ; 020E4680 0008a0e1
	asr      r5, r0, #0x10            ; 020E4684 4058a0e1
	cmp      r5, #6                   ; 020E4688 060055e3
	blt      .loc_020E465C            ; 020E468C f2ffffba
	ldr      r1, [r4]                 ; 020E4690 001094e5
	add      r0, sp, #0x20            ; 020E4694 20008de2
	ldr      r3, [r1, #0x1c]          ; 020E4698 1c3091e5
	add      r2, sp, #8               ; 020E469C 08208de2
	add      r3, r3, #6               ; 020E46A0 063083e2
	add      r3, r3, #0x1a00          ; 020E46A4 1a3c83e2
	str      r3, [sp, #8]             ; 020E46A8 08308de5
	ldr      r3, [r1, #0x1c]          ; 020E46AC 1c3091e5
	add      r3, r3, #0x26            ; 020E46B0 263083e2
	add      r3, r3, #0x1a00          ; 020E46B4 1a3c83e2
	str      r3, [sp, #0xc]           ; 020E46B8 0c308de5
	ldr      r3, [r1, #0x1c]          ; 020E46BC 1c3091e5
	add      r3, r3, #0x46            ; 020E46C0 463083e2
	add      r3, r3, #0x1a00          ; 020E46C4 1a3c83e2
	str      r3, [sp, #0x10]          ; 020E46C8 10308de5
	ldr      r3, [r1, #0x1c]          ; 020E46CC 1c3091e5
	add      r3, r3, #0x66            ; 020E46D0 663083e2
	add      r3, r3, #0x1a00          ; 020E46D4 1a3c83e2
	str      r3, [sp, #0x14]          ; 020E46D8 14308de5
	ldr      r3, [r1, #0x1c]          ; 020E46DC 1c3091e5
	add      r3, r3, #0x86            ; 020E46E0 863083e2
	add      r3, r3, #0x1a00          ; 020E46E4 1a3c83e2
	str      r3, [sp, #0x18]          ; 020E46E8 18308de5
	ldr      r1, [r1, #0x1c]          ; 020E46EC 1c1091e5
	add      r1, r1, #0xe6            ; 020E46F0 e61081e2
	add      r1, r1, #0x1900          ; 020E46F4 191c81e2
	bl       MsgWindowOpen            ; 020E46F8 f0d1feeb
	ldr      r0, [r4]                 ; 020E46FC 000094e5
	mov      r1, #1                   ; 020E4700 0110a0e3
	ldr      r0, [r0, #0x1c]          ; 020E4704 1c0090e5
	add      r0, r0, #0x1000          ; 020E4708 010a80e2
	str      r1, [r0, #0x754]         ; 020E470C 541780e5
	ldr      r0, [r4]                 ; 020E4710 000094e5
	ldr      r1, [r0, #0x1c]          ; 020E4714 1c1090e5
	add      r0, r1, #0x1700          ; 020E4718 170c81e2
	ldrsh    r0, [r0, #0x68]          ; 020E471C f806d0e1
	cmp      r0, #0                   ; 020E4720 000050e3
	beq      .loc_020E4810            ; 020E4724 3900000a
	add      r0, r1, #0x24            ; 020E4728 240081e2
	mov      r1, #0                   ; 020E472C 0010a0e3
	b        .loc_020E480C            ; 020E4730 350000ea
.loc_020E4734:
	cmp      r2, #1                   ; 020E4734 010052e3
	bne      .loc_020E4810            ; 020E4738 3400001a
	bl       MsgWindowIsClosed        ; 020E473C 09d9feeb
	cmp      r0, #0                   ; 020E4740 000050e3
	beq      .loc_020E4810            ; 020E4744 3100000a
	ldr      r0, [r4]                 ; 020E4748 000094e5
	ldr      r2, [r0, #0x1c]          ; 020E474C 1c2090e5
	add      r0, r2, #0x1000          ; 020E4750 010a82e2
	ldr      r1, [r0, #0x750]         ; 020E4754 501790e5
	cmp      r1, #4                   ; 020E4758 040051e3
	bge      .loc_020E4784            ; 020E475C 080000aa
	add      r0, r2, #0x1700          ; 020E4760 170c82e2
	strh     r1, [r0, #0x5e]          ; 020E4764 be15c0e1
	bl       Sub_02093198             ; 020E4768 8abafeeb
	ldr      r0, [r4]                 ; 020E476C 000094e5
	ldr      r0, [r0, #0x1c]          ; 020E4770 1c0090e5
	add      r0, r0, #0x1700          ; 020E4774 170c80e2
	ldrsh    r1, [r0, #0x64]          ; 020E4778 f416d0e1
	add      r1, r1, #1               ; 020E477C 011081e2
	strh     r1, [r0, #0x64]          ; 020E4780 b416c0e1
.loc_020E4784:
	ldr      r0, [r4]                 ; 020E4784 000094e5
	mov      r5, #0                   ; 020E4788 0050a0e3
	ldr      r0, [r0, #0x1c]          ; 020E478C 1c0090e5
	add      r0, r0, #0x1700          ; 020E4790 170c80e2
	strh     r5, [r0, #0x58]          ; 020E4794 b855c0e1
	ldr      r0, [r4]                 ; 020E4798 000094e5
	ldr      r3, [r0, #0x1c]          ; 020E479C 1c3090e5
	add      r0, r3, #0x1700          ; 020E47A0 170c83e2
	ldrsh    r1, [r0, #0x5a]          ; 020E47A4 fa15d0e1
	ldrsh    r2, [r0, #0x5e]          ; 020E47A8 fe25d0e1
	add      r0, r3, #0x28            ; 020E47AC 280083e2
	bl       Sub_020CB308             ; 020E47B0 d49affeb
	ldr      r0, [r4]                 ; 020E47B4 000094e5
	ldr      r0, [r0, #0x1c]          ; 020E47B8 1c0090e5
	add      r0, r0, #0x1700          ; 020E47BC 170c80e2
	ldrsh    r0, [r0, #0x5a]          ; 020E47C0 fa05d0e1
	bl       Sub_02092F8C             ; 020E47C4 f0b9feeb
	mov      r0, r5                   ; 020E47C8 0500a0e1
	bl       Sub_020930A8             ; 020E47CC 35bafeeb
	mov      r0, r5                   ; 020E47D0 0500a0e1
	bl       Sub_02093738             ; 020E47D4 d7bbfeeb
	bl       Sub_02093198             ; 020E47D8 6ebafeeb
	ldr      r0, [r4]                 ; 020E47DC 000094e5
	ldr      r0, [r0, #0x1c]          ; 020E47E0 1c0090e5
	add      r0, r0, #0x1000          ; 020E47E4 010a80e2
	str      r5, [r0, #0x754]         ; 020E47E8 545780e5
	ldr      r0, [r4]                 ; 020E47EC 000094e5
	ldr      r1, [r0, #0x1c]          ; 020E47F0 1c1090e5
	add      r0, r1, #0x1700          ; 020E47F4 170c81e2
	ldrsh    r0, [r0, #0x68]          ; 020E47F8 f806d0e1
	cmp      r0, #0                   ; 020E47FC 000050e3
	beq      .loc_020E4810            ; 020E4800 0200000a
	add      r0, r1, #0x24            ; 020E4804 240081e2
	mov      r1, #1                   ; 020E4808 0110a0e3
.loc_020E480C:
	bl       UiObjSetFlag2            ; 020E480C 5498ffeb
.loc_020E4810:
	ldr      r0, [r4]                 ; 020E4810 000094e5
	ldrsh    r2, [sp]                 ; 020E4814 f020dde1
	ldrsh    r1, [sp, #2]             ; 020E4818 f210dde1
	ldr      r3, [r0, #0x1c]          ; 020E481C 1c3090e5
	mov      r0, #0x8c                ; 020E4820 8c00a0e3
	add      r2, r2, r1               ; 020E4824 012082e0
	mla      r1, r2, r0, r3           ; 020E4828 923021e0
	add      r0, r3, #0x348           ; 020E482C d20f83e2
	add      r1, r1, #0x9c            ; 020E4830 9c1081e2
	add      r0, r0, #0x1400          ; 020E4834 050b80e2
	ldm      r1, {r2, r3}             ; 020E4838 0c0091e8
	stm      r0, {r2, r3}             ; 020E483C 0c0080e8
	add      sp, sp, #0x6c            ; 020E4840 6cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 020E4844 7880bde8
	.word    0x0223B408          ; 020E4848
	.word    0x00010200          ; 020E484C


MenuScreen58Start::
; General logic (not yet identified)
; arm at 0x020E4850, 0xC4 bytes
; calls: MenuSub_020E6388, UiBackgroundLoad, MenuSub_020E63D0, ResourceLoadFromTemplate, ResourceRefAcquire, MenuSub_020C87D4, Sub_020E4C5C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020E4850 70402de9
	sub      sp, sp, #8               ; 020E4854 08d04de2
	mov      r5, r0                   ; 020E4858 0050a0e1
	ldr      r0, [r5, #0x8c]          ; 020E485C 8c0095e5
	mov      r4, #0                   ; 020E4860 0040a0e3
	str      r4, [r0, #0x1d4]         ; 020E4864 d44180e5
	ldr      r1, [r5, #0x48]          ; 020E4868 481095e5
	ldr      r0, [r5, #0x8c]          ; 020E486C 8c0095e5
	ldrsh    r1, [r1]                 ; 020E4870 f010d1e1
	add      r0, r0, #0x200           ; 020E4874 020c80e2
	mov      r6, #1                   ; 020E4878 0160a0e3
	strh     r1, [r0, #0x18]          ; 020E487C b811c0e1
	ldr      r1, [r5, #0x8c]          ; 020E4880 8c1095e5
	mov      r0, r6                   ; 020E4884 0600a0e1
	add      r1, r1, #0x200           ; 020E4888 021c81e2
	strh     r4, [r1, #0x1a]          ; 020E488C ba41c1e1
	ldr      r1, [r5, #0x8c]          ; 020E4890 8c1095e5
	add      r1, r1, #0x200           ; 020E4894 021c81e2
	strh     r4, [r1, #0x1c]          ; 020E4898 bc41c1e1
	bl       MenuSub_020E6388         ; 020E489C b90600eb
	mov      r1, r0                   ; 020E48A0 0010a0e1
	mov      r0, r5                   ; 020E48A4 0500a0e1
	mov      r2, r6                   ; 020E48A8 0620a0e1
	bl       UiBackgroundLoad         ; 020E48AC 678dffeb
	mov      r0, r4                   ; 020E48B0 0400a0e1
	bl       MenuSub_020E63D0         ; 020E48B4 c50600eb
	sub      r1, r6, #2               ; 020E48B8 021046e2
	str      r1, [sp]                 ; 020E48BC 00108de5
	str      r1, [sp, #4]             ; 020E48C0 04108de5
	ldr      r1, [r5, #0x20]          ; 020E48C4 201095e5
	ldr      r2, [r5, #0x24]          ; 020E48C8 242095e5
	lsl      r1, r1, #0x10            ; 020E48CC 0118a0e1
	asr      r1, r1, #0x10            ; 020E48D0 4118a0e1
	lsl      r2, r2, #0x10            ; 020E48D4 0228a0e1
	asr      r2, r2, #0x10            ; 020E48D8 4228a0e1
	ldr      r3, [r5, #0x28]          ; 020E48DC 283095e5
	lsl      r3, r3, #0x10            ; 020E48E0 0338a0e1
	asr      r3, r3, #0x10            ; 020E48E4 4338a0e1
	bl       ResourceLoadFromTemplate ; 020E48E8 cf4dffeb
	mov      r0, #3                   ; 020E48EC 0300a0e3
	bl       ResourceRefAcquire       ; 020E48F0 0d91feeb
	mov      r0, r4                   ; 020E48F4 0400a0e1
	bl       ResourceRefAcquire       ; 020E48F8 0b91feeb
	mov      r0, r5                   ; 020E48FC 0500a0e1
	bl       MenuSub_020C87D4         ; 020E4900 b38fffeb
	mov      r0, r5                   ; 020E4904 0500a0e1
	bl       Sub_020E4C5C             ; 020E4908 d30000eb
	add      sp, sp, #8               ; 020E490C 08d08de2
	pop      {r4, r5, r6, pc}         ; 020E4910 7080bde8


MenuScreen58Update::
; Thunk/veneer: forwards control to another routine
; arm at 0x020E4914, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 020E4914 1eff2fe1


MenuScreen58End::
; General logic (not yet identified)
; arm at 0x020E4918, 0x4C bytes
; calls: TaskGetCurrent, Sub_020E4D24, Sub_020E4F0C, ResourceRefRelease, UiBackgroundFree
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020E4918 10402de9
	bl       TaskGetCurrent           ; 020E491C 0752feeb
	mov      r4, r0                   ; 020E4920 0040a0e1
	ldr      r1, [r4, #0x8c]          ; 020E4924 8c1094e5
	add      r1, r1, #0x200           ; 020E4928 021c81e2
	ldrsh    r1, [r1, #0x1a]          ; 020E492C fa11d1e1
	cmp      r1, #0                   ; 020E4930 000051e3
	bne      .loc_020E4940            ; 020E4934 0100001a
	bl       Sub_020E4D24             ; 020E4938 f90000eb
	b        .loc_020E4944            ; 020E493C 000000ea
.loc_020E4940:
	bl       Sub_020E4F0C             ; 020E4940 710100eb
.loc_020E4944:
	mov      r0, #0                   ; 020E4944 0000a0e3
	bl       ResourceRefRelease       ; 020E4948 1591feeb
	mov      r0, #3                   ; 020E494C 0300a0e3
	bl       ResourceRefRelease       ; 020E4950 1391feeb
	mov      r0, r4                   ; 020E4954 0400a0e1
	mov      r1, #1                   ; 020E4958 0110a0e3
	bl       UiBackgroundFree         ; 020E495C 668dffeb
	pop      {r4, pc}                 ; 020E4960 1080bde8


MenuScreen58Event::
; General logic (not yet identified)
; arm at 0x020E4964, 0x4 bytes
; called from 0 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020E4964 0f002de9


Sub_020E4968::
; General logic (not yet identified)
; arm at 0x020E4968, 0x70 bytes
; calls: Sub_020E4F0C, Sub_020E4C5C, Sub_020E4D24, Sub_020E4D98
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020E4968 10402de9
	ldr      r1, [sp, #0xc]           ; 020E496C 0c109de5
	mov      r4, r0                   ; 020E4970 0040a0e1
	cmp      r1, #0xc                 ; 020E4974 0c0051e3
	ldrsh    r2, [sp, #0x14]          ; 020E4978 f421dde1
	popne    {r4, lr}                 ; 020E497C 1040bd18
	addne    sp, sp, #0x10            ; 020E4980 10d08d12
	bxne     lr                       ; 020E4984 1eff2f11
	ldr      r1, [r4, #0x8c]          ; 020E4988 8c1094e5
	add      r1, r1, #0x200           ; 020E498C 021c81e2
	strh     r2, [r1, #0x1a]          ; 020E4990 ba21c1e1
	ldr      r1, [r4, #0x8c]          ; 020E4994 8c1094e5
	add      r1, r1, #0x200           ; 020E4998 021c81e2
	ldrsh    r1, [r1, #0x1a]          ; 020E499C fa11d1e1
	cmp      r1, #0                   ; 020E49A0 000051e3
	bne      .loc_020E49C0            ; 020E49A4 0500001a
	bl       Sub_020E4F0C             ; 020E49A8 570100eb
	mov      r0, r4                   ; 020E49AC 0400a0e1
	bl       Sub_020E4C5C             ; 020E49B0 a90000eb
	pop      {r4, lr}                 ; 020E49B4 1040bde8
	add      sp, sp, #0x10            ; 020E49B8 10d08de2
	bx       lr                       ; 020E49BC 1eff2fe1
.loc_020E49C0:
	bl       Sub_020E4D24             ; 020E49C0 d70000eb
	mov      r0, r4                   ; 020E49C4 0400a0e1
	bl       Sub_020E4D98             ; 020E49C8 f20000eb
	pop      {r4, lr}                 ; 020E49CC 1040bde8
	add      sp, sp, #0x10            ; 020E49D0 10d08de2
	bx       lr                       ; 020E49D4 1eff2fe1


Sub_020E49D8::
; Uses multiply instructions
; arm at 0x020E49D8, 0x284 bytes
; calls: ObjFlagsSet, SpeciesGetInfo, MsgGetStringBank7, CanvasDrawText, CanvasUpload, Sub_020C6E30, ObjSetAnim, ObjFlagsClear ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020E49D8 f04f2de9
	sub      sp, sp, #0x24            ; 020E49DC 24d04de2
	mov      sl, r0                   ; 020E49E0 00a0a0e1
	ldr      r0, [sl, #0x8c]          ; 020E49E4 8c009ae5
	mov      r5, #2                   ; 020E49E8 0250a0e3
	ldr      r0, [r0, #0x2c]          ; 020E49EC 2c0090e5
	mov      r1, r5                   ; 020E49F0 0510a0e1
	bl       ObjFlagsSet              ; 020E49F4 a281feeb
	ldr      r0, [sl, #0x8c]          ; 020E49F8 8c009ae5
	mov      r1, r5                   ; 020E49FC 0510a0e1
	ldr      r0, [r0, #0x30]          ; 020E4A00 300090e5
	bl       ObjFlagsSet              ; 020E4A04 9e81feeb
	ldr      r0, [sl, #0x8c]          ; 020E4A08 8c009ae5
	sub      r1, r5, #3               ; 020E4A0C 031045e2
	add      r0, r0, #0x200           ; 020E4A10 020c80e2
	ldrsh    sb, [r0, #0x18]          ; 020E4A14 f891d0e1
	cmp      sb, r1                   ; 020E4A18 010059e1
	addeq    sp, sp, #0x24            ; 020E4A1C 24d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E4A20 f08fbd08
	mov      r0, sb                   ; 020E4A24 0900a0e1
	bl       SpeciesGetInfo           ; 020E4A28 6a1fffeb
	movs     r6, r0                   ; 020E4A2C 0060b0e1
	addeq    sp, sp, #0x24            ; 020E4A30 24d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E4A34 f08fbd08
	ldr      r0, [r6, #4]             ; 020E4A38 040096e5
	ldrsh    r0, [r0, #0xc]           ; 020E4A3C fc00d0e1
	bl       MsgGetStringBank7        ; 020E4A40 8b8600eb
	ldr      r1, [sl, #0x8c]          ; 020E4A44 8c109ae5
	mov      fp, #0                   ; 020E4A48 00b0a0e3
	ldr      r4, [r1]                 ; 020E4A4C 004091e5
	sub      r8, r5, #3               ; 020E4A50 038045e2
	str      r8, [sp]                 ; 020E4A54 00808de5
	str      r0, [sp, #4]             ; 020E4A58 04008de5
	mov      r0, r4                   ; 020E4A5C 0400a0e1
	mov      r1, fp                   ; 020E4A60 0b10a0e1
	mov      r2, fp                   ; 020E4A64 0b20a0e1
	mov      r3, fp                   ; 020E4A68 0b30a0e1
	bl       CanvasDrawText           ; 020E4A6C 0292feeb
	mov      r0, r4                   ; 020E4A70 0400a0e1
	bl       CanvasUpload             ; 020E4A74 0a92feeb
	ldr      r1, [r6]                 ; 020E4A78 001096e5
	add      r4, sp, #8               ; 020E4A7C 08408de2
	ldrsb    r1, [r1, #3]             ; 020E4A80 d310d1e1
	mov      r0, fp                   ; 020E4A84 0b00a0e1
	mov      r2, r4                   ; 020E4A88 0420a0e1
	bl       Sub_020C6E30             ; 020E4A8C e788ffeb
	ldr      r0, [sl, #0x8c]          ; 020E4A90 8c009ae5
	ldrsh    r1, [sp, #8]             ; 020E4A94 f810dde1
	ldr      r0, [r0, #0x2c]          ; 020E4A98 2c0090e5
	bl       ObjSetAnim               ; 020E4A9C 1781feeb
	ldr      r0, [sl, #0x8c]          ; 020E4AA0 8c009ae5
	mov      r1, r5                   ; 020E4AA4 0510a0e1
	ldr      r0, [r0, #0x2c]          ; 020E4AA8 2c0090e5
	bl       ObjFlagsClear            ; 020E4AAC 7e81feeb
	ldrh     r0, [sp, #0xa]           ; 020E4AB0 ba00dde1
	bl       MsgGetStringBank7        ; 020E4AB4 6e8600eb
	ldr      r2, [sl, #0x8c]          ; 020E4AB8 8c209ae5
	mov      r1, #2                   ; 020E4ABC 0210a0e3
	ldr      r7, [r2, #4]             ; 020E4AC0 047092e5
	mov      r2, fp                   ; 020E4AC4 0b20a0e1
	str      r8, [sp]                 ; 020E4AC8 00808de5
	str      r0, [sp, #4]             ; 020E4ACC 04008de5
	mov      r0, r7                   ; 020E4AD0 0700a0e1
	mov      r3, fp                   ; 020E4AD4 0b30a0e1
	bl       CanvasDrawText           ; 020E4AD8 e791feeb
	mov      r0, r7                   ; 020E4ADC 0700a0e1
	bl       CanvasUpload             ; 020E4AE0 ef91feeb
	ldr      r1, [r6]                 ; 020E4AE4 001096e5
	mov      r2, r4                   ; 020E4AE8 0420a0e1
	ldrsb    r1, [r1, #4]             ; 020E4AEC d410d1e1
	mov      r0, #1                   ; 020E4AF0 0100a0e3
	bl       Sub_020C6E30             ; 020E4AF4 cd88ffeb
	ldr      r0, [sl, #0x8c]          ; 020E4AF8 8c009ae5
	ldrsh    r1, [sp, #0xc]           ; 020E4AFC fc10dde1
	ldr      r0, [r0, #0x30]          ; 020E4B00 300090e5
	bl       ObjSetAnim               ; 020E4B04 fd80feeb
	ldr      r0, [sl, #0x8c]          ; 020E4B08 8c009ae5
	mov      r1, r5                   ; 020E4B0C 0510a0e1
	ldr      r0, [r0, #0x30]          ; 020E4B10 300090e5
	bl       ObjFlagsClear            ; 020E4B14 6481feeb
	ldrh     r0, [sp, #0xe]           ; 020E4B18 be00dde1
	bl       MsgGetStringBank7        ; 020E4B1C 548600eb
	ldr      r2, [sl, #0x8c]          ; 020E4B20 8c209ae5
	mov      r1, #2                   ; 020E4B24 0210a0e3
	ldr      r4, [r2, #8]             ; 020E4B28 084092e5
	mov      r2, fp                   ; 020E4B2C 0b20a0e1
	str      r8, [sp]                 ; 020E4B30 00808de5
	str      r0, [sp, #4]             ; 020E4B34 04008de5
	mov      r3, fp                   ; 020E4B38 0b30a0e1
	mov      r0, r4                   ; 020E4B3C 0400a0e1
	bl       CanvasDrawText           ; 020E4B40 cd91feeb
	mov      r0, r4                   ; 020E4B44 0400a0e1
	bl       CanvasUpload             ; 020E4B48 d591feeb
	mov      r0, sb                   ; 020E4B4C 0900a0e1
	bl       Sub_020AD768             ; 020E4B50 0423ffeb
	ldr      r1, [sl, #0x8c]          ; 020E4B54 8c109ae5
	add      r1, r1, #0x200           ; 020E4B58 021c81e2
	strh     r0, [r1, #0x1c]          ; 020E4B5C bc01c1e1
	ldr      r1, [r6, #4]             ; 020E4B60 041096e5
	ldr      r0, [sl, #0x8c]          ; 020E4B64 8c009ae5
	ldrsh    r1, [r1, #0x10]          ; 020E4B68 f011d1e1
	ldr      r0, [r0, #0x18c]         ; 020E4B6C 8c0190e5
	bl       Format_0210663C          ; 020E4B70 b18600eb
	mov      r4, r0                   ; 020E4B74 0040a0e1
	bl       Strlen_020C8A34          ; 020E4B78 ad8fffeb
	cmp      r0, #0                   ; 020E4B7C 000050e3
	ldrne    r1, [sl, #0x8c]          ; 020E4B80 8c109a15
	addne    r1, r1, #0x200           ; 020E4B84 021c8112
	ldrshne  r1, [r1, #0x1c]          ; 020E4B88 fc11d111
	cmpne    r1, #5                   ; 020E4B8C 05005113
	beq      .loc_020E4BB0            ; 020E4B90 0600000a
	add      r1, r1, #1               ; 020E4B94 011081e2
	mul      r2, r1, r0               ; 020E4B98 910002e0
	ldr      r1, [pc, #0xb4]          ; 020E4B9C b4109fe5
	smull    r0, r3, r1, r2           ; 020E4BA0 9102c3e0
	add      r3, r3, r2, lsr #31      ; 020E4BA4 a23f83e0
	lsl      r0, r3, #0x10            ; 020E4BA8 0308a0e1
	asr      r8, r0, #0x10            ; 020E4BAC 4088a0e1
.loc_020E4BB0:
	ldr      r1, [sl, #0x8c]          ; 020E4BB0 8c109ae5
	mov      r0, r4                   ; 020E4BB4 0400a0e1
	ldr      r1, [r1, #0x224]         ; 020E4BB8 241291e5
	mov      r2, r8                   ; 020E4BBC 0820a0e1
	bl       Sub_020C8A84             ; 020E4BC0 af8fffeb
	ldr      r0, [sl, #0x8c]          ; 020E4BC4 8c009ae5
	mvn      r5, #0                   ; 020E4BC8 0050e0e3
	mov      r1, #0                   ; 020E4BCC 0010a0e3
	ldr      r7, [r0, #0xc]           ; 020E4BD0 0c7090e5
	mov      r2, r1                   ; 020E4BD4 0120a0e1
	str      r5, [sp]                 ; 020E4BD8 00508de5
	ldr      r4, [r0, #0x224]         ; 020E4BDC 244290e5
	mov      r0, r7                   ; 020E4BE0 0700a0e1
	mov      r3, r1                   ; 020E4BE4 0130a0e1
	str      r4, [sp, #4]             ; 020E4BE8 04408de5
	bl       CanvasDrawText           ; 020E4BEC a291feeb
	mov      r0, r7                   ; 020E4BF0 0700a0e1
	bl       CanvasUpload             ; 020E4BF4 aa91feeb
	ldr      r0, [sl, #0x8c]          ; 020E4BF8 8c009ae5
	ldr      r0, [r0, #0x34]          ; 020E4BFC 340090e5
	bl       ObjDestroy               ; 020E4C00 6780feeb
	ldr      r0, [r6, #4]             ; 020E4C04 040096e5
	ldrsh    r4, [r0]                 ; 020E4C08 f040d0e1
	cmp      r4, r5                   ; 020E4C0C 050054e1
	addeq    sp, sp, #0x24            ; 020E4C10 24d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E4C14 f08fbd08
	mov      r0, #3                   ; 020E4C18 0300a0e3
	bl       Thunk_020E639C           ; 020E4C1C de0500eb
	ldr      r1, [sl, #0x20]          ; 020E4C20 20109ae5
	mov      r2, r5                   ; 020E4C24 0520a0e1
	lsl      r1, r1, #0x10            ; 020E4C28 0118a0e1
	mov      r3, r4                   ; 020E4C2C 0430a0e1
	asr      r1, r1, #0x10            ; 020E4C30 4118a0e1
	bl       ObjCreateFromTemplate    ; 020E4C34 0c4dffeb
	ldr      r2, [sl, #0x8c]          ; 020E4C38 8c209ae5
	mov      r1, #2                   ; 020E4C3C 0210a0e3
	str      r0, [r2, #0x34]          ; 020E4C40 340082e5
	ldr      r0, [sl, #0x8c]          ; 020E4C44 8c009ae5
	ldr      r0, [r0, #0x34]          ; 020E4C48 340090e5
	bl       ObjFlagsClear            ; 020E4C4C 1681feeb
	add      sp, sp, #0x24            ; 020E4C50 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E4C54 f08fbde8
	.word    0x2AAAAAAB          ; 020E4C58


Sub_020E4C5C::
; Contains a loop
; arm at 0x020E4C5C, 0xC8 bytes
; calls: Thunk_020E63C0, CanvasCreateFromTemplate, CanvasClear, UiObjSlotsResetOrFree, Thunk_020E639C, UiCreateObjects, MsgAllocSlot, Format_021065FC ...
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020E4C5C 38402de9
	mov      r5, r0                   ; 020E4C60 0050a0e1
	ldr      r0, [r5, #0x8c]          ; 020E4C64 8c0095e5
	mov      r4, #0                   ; 020E4C68 0040a0e3
	str      r4, [r0, #0x1d4]         ; 020E4C6C d44180e5
.loc_020E4C70:
	add      r0, r4, #2               ; 020E4C70 020084e2
	bl       Thunk_020E63C0           ; 020E4C74 d10500eb
	ldr      r2, [r5, #0x28]          ; 020E4C78 282095e5
	mov      r1, r0                   ; 020E4C7C 0010a0e1
	lsl      r0, r2, #0x10            ; 020E4C80 0208a0e1
	asr      r0, r0, #0x10            ; 020E4C84 4008a0e1
	str      r0, [sp]                 ; 020E4C88 00008de5
	ldr      r0, [r5, #0x24]          ; 020E4C8C 240095e5
	ldr      ip, [r5, #0x8c]          ; 020E4C90 8cc095e5
	ldr      r2, [r5, #0x20]          ; 020E4C94 202095e5
	sub      r0, r0, #1               ; 020E4C98 010040e2
	lsl      r2, r2, #0x10            ; 020E4C9C 0228a0e1
	lsl      r3, r0, #0x10            ; 020E4CA0 0038a0e1
	ldr      r0, [ip, r4, lsl #2]     ; 020E4CA4 04019ce7
	asr      r2, r2, #0x10            ; 020E4CA8 4228a0e1
	asr      r3, r3, #0x10            ; 020E4CAC 4338a0e1
	bl       CanvasCreateFromTemplate ; 020E4CB0 9a4dffeb
	ldr      r0, [r5, #0x8c]          ; 020E4CB4 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020E4CB8 040190e7
	bl       CanvasClear              ; 020E4CBC 8391feeb
	add      r0, r4, #1               ; 020E4CC0 010084e2
	lsl      r0, r0, #0x10            ; 020E4CC4 0008a0e1
	asr      r4, r0, #0x10            ; 020E4CC8 4048a0e1
	cmp      r4, #4                   ; 020E4CCC 040054e3
	blt      .loc_020E4C70            ; 020E4CD0 e6ffffba
	mov      r4, #0                   ; 020E4CD4 0040a0e3
	mov      r0, r5                   ; 020E4CD8 0500a0e1
	mov      r1, r4                   ; 020E4CDC 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020E4CE0 9987ffeb
	mov      r0, r4                   ; 020E4CE4 0400a0e1
	bl       Thunk_020E639C           ; 020E4CE8 ab0500eb
	mov      r1, r0                   ; 020E4CEC 0010a0e1
	mov      r0, r5                   ; 020E4CF0 0500a0e1
	mov      r2, #4                   ; 020E4CF4 0420a0e3
	bl       UiCreateObjects          ; 020E4CF8 0888ffeb
	bl       MsgAllocSlot             ; 020E4CFC 3103ffeb
	ldr      r2, [r5, #0x8c]          ; 020E4D00 8c2095e5
	mov      r1, r4                   ; 020E4D04 0410a0e1
	str      r0, [r2, #0x18c]         ; 020E4D08 8c0182e5
	ldr      r0, [r5, #0x8c]          ; 020E4D0C 8c0095e5
	ldr      r0, [r0, #0x18c]         ; 020E4D10 8c0190e5
	bl       Format_021065FC          ; 020E4D14 388600eb
	mov      r0, r5                   ; 020E4D18 0500a0e1
	bl       Sub_020E49D8             ; 020E4D1C 2dffffeb
	pop      {r3, r4, r5, pc}         ; 020E4D20 3880bde8


Sub_020E4D24::
; Contains a loop
; arm at 0x020E4D24, 0x74 bytes
; calls: CanvasFree, MsgFreeSlot_02106688, UiObjSlotsResetOrFree, GfxDrawClipped
; called from 2 known site(s)
	.arm
	push     {r4, r5, lr}             ; 020E4D24 30402de9
	sub      sp, sp, #0xc             ; 020E4D28 0cd04de2
	mov      r4, r0                   ; 020E4D2C 0040a0e1
	mov      r5, #0                   ; 020E4D30 0050a0e3
.loc_020E4D34:
	ldr      r0, [r4, #0x8c]          ; 020E4D34 8c0094e5
	ldr      r0, [r0, r5, lsl #2]     ; 020E4D38 050190e7
	bl       CanvasFree               ; 020E4D3C 714dffeb
	add      r0, r5, #1               ; 020E4D40 010085e2
	lsl      r0, r0, #0x10            ; 020E4D44 0008a0e1
	asr      r5, r0, #0x10            ; 020E4D48 4058a0e1
	cmp      r5, #4                   ; 020E4D4C 040055e3
	blt      .loc_020E4D34            ; 020E4D50 f7ffffba
	ldr      r0, [r4, #0x8c]          ; 020E4D54 8c0094e5
	ldr      r0, [r0, #0x18c]         ; 020E4D58 8c0190e5
	bl       MsgFreeSlot_02106688     ; 020E4D5C 498600eb
	mov      r0, r4                   ; 020E4D60 0400a0e1
	mov      r1, #1                   ; 020E4D64 0110a0e3
	bl       UiObjSlotsResetOrFree    ; 020E4D68 7787ffeb
	mov      r0, #0x20                ; 020E4D6C 2000a0e3
	mov      r2, #0                   ; 020E4D70 0020a0e3
	str      r0, [sp]                 ; 020E4D74 00008de5
	stmib    sp, {r0, r2}             ; 020E4D78 05008de9
	ldr      r1, [r4, #0x24]          ; 020E4D7C 241094e5
	ldr      r0, [r4, #0x20]          ; 020E4D80 200094e5
	mov      r3, r2                   ; 020E4D84 0230a0e1
	sub      r1, r1, #1               ; 020E4D88 011041e2
	bl       GfxDrawClipped           ; 020E4D8C d861feeb
	add      sp, sp, #0xc             ; 020E4D90 0cd08de2
	pop      {r4, r5, pc}             ; 020E4D94 3080bde8


Sub_020E4D98::
; Contains a loop
; arm at 0x020E4D98, 0x174 bytes
; calls: Thunk_020E6378, CanvasCreateFromTemplate, CanvasClear, UiObjSlotsResetOrFree, Thunk_020E6340, UiCreateObjects, UiMsgSlotLoad, MsgAllocSlot ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020E4D98 f84f2de9
	sub      sp, sp, #8               ; 020E4D9C 08d04de2
	mov      r5, r0                   ; 020E4DA0 0050a0e1
	ldr      r0, [r5, #0x8c]          ; 020E4DA4 8c0095e5
	mov      r4, #0                   ; 020E4DA8 0040a0e3
	str      r4, [r0, #0x1d4]         ; 020E4DAC d44180e5
.loc_020E4DB0:
	mov      r0, r4                   ; 020E4DB0 0400a0e1
	bl       Thunk_020E6378           ; 020E4DB4 6f0500eb
	ldr      r2, [r5, #0x28]          ; 020E4DB8 282095e5
	mov      r1, r0                   ; 020E4DBC 0010a0e1
	lsl      r0, r2, #0x10            ; 020E4DC0 0208a0e1
	asr      r0, r0, #0x10            ; 020E4DC4 4008a0e1
	str      r0, [sp]                 ; 020E4DC8 00008de5
	ldr      r0, [r5, #0x24]          ; 020E4DCC 240095e5
	ldr      r6, [r5, #0x8c]          ; 020E4DD0 8c6095e5
	ldr      r2, [r5, #0x20]          ; 020E4DD4 202095e5
	sub      r0, r0, #1               ; 020E4DD8 010040e2
	lsl      r2, r2, #0x10            ; 020E4DDC 0228a0e1
	lsl      r3, r0, #0x10            ; 020E4DE0 0038a0e1
	ldr      r0, [r6, r4, lsl #2]     ; 020E4DE4 040196e7
	asr      r2, r2, #0x10            ; 020E4DE8 4228a0e1
	asr      r3, r3, #0x10            ; 020E4DEC 4338a0e1
	bl       CanvasCreateFromTemplate ; 020E4DF0 4a4dffeb
	ldr      r0, [r5, #0x8c]          ; 020E4DF4 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020E4DF8 040190e7
	bl       CanvasClear              ; 020E4DFC 3391feeb
	add      r0, r4, #1               ; 020E4E00 010084e2
	lsl      r0, r0, #0x10            ; 020E4E04 0008a0e1
	asr      r4, r0, #0x10            ; 020E4E08 4048a0e1
	cmp      r4, #8                   ; 020E4E0C 080054e3
	blt      .loc_020E4DB0            ; 020E4E10 e6ffffba
	mov      r4, #0                   ; 020E4E14 0040a0e3
	mov      r0, r5                   ; 020E4E18 0500a0e1
	mov      r1, r4                   ; 020E4E1C 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020E4E20 4987ffeb
	mov      r0, r4                   ; 020E4E24 0400a0e1
	bl       Thunk_020E6340           ; 020E4E28 440500eb
	mov      r1, r0                   ; 020E4E2C 0010a0e1
	mov      r0, r5                   ; 020E4E30 0500a0e1
	mov      r2, #7                   ; 020E4E34 0720a0e3
	bl       UiCreateObjects          ; 020E4E38 b887ffeb
	mov      r0, r5                   ; 020E4E3C 0500a0e1
	mov      r6, #1                   ; 020E4E40 0160a0e3
	mov      r1, r6                   ; 020E4E44 0610a0e1
	bl       UiMsgSlotLoad            ; 020E4E48 a38cffeb
	bl       MsgAllocSlot             ; 020E4E4C dd02ffeb
	mov      r1, r6                   ; 020E4E50 0610a0e1
	ldr      r3, [r5, #0x8c]          ; 020E4E54 8c3095e5
	mov      r2, #3                   ; 020E4E58 0320a0e3
	str      r0, [r3, #0x18c]         ; 020E4E5C 8c0183e5
	ldr      r0, [r5, #0x8c]          ; 020E4E60 8c0095e5
	mov      r3, r4                   ; 020E4E64 0430a0e1
	ldr      r0, [r0, #0x18c]         ; 020E4E68 8c0190e5
	bl       MsgLoadPack              ; 020E4E6C f901ffeb
	mov      r7, r6                   ; 020E4E70 0670a0e1
	mvn      r6, #0                   ; 020E4E74 0060e0e3
	mov      fp, r4                   ; 020E4E78 04b0a0e1
.loc_020E4E7C:
	lsl      r8, r4, #2               ; 020E4E7C 0481a0e1
	mov      r0, r8                   ; 020E4E80 0800a0e1
	bl       Sub_020E6364             ; 020E4E84 360500eb
	mov      sl, r0                   ; 020E4E88 00a0a0e1
	add      r0, r8, #1               ; 020E4E8C 010088e2
	bl       Sub_020E6364             ; 020E4E90 330500eb
	mov      sb, r0                   ; 020E4E94 0090a0e1
	add      r0, r8, #2               ; 020E4E98 020088e2
	bl       Sub_020E6364             ; 020E4E9C 300500eb
	mov      r8, r0                   ; 020E4EA0 0080a0e1
	lsl      r0, r4, #1               ; 020E4EA4 8400a0e1
	bl       Sub_020E6350             ; 020E4EA8 280500eb
	mov      r2, r0                   ; 020E4EAC 0020a0e1
	mov      r0, r5                   ; 020E4EB0 0500a0e1
	mov      r1, r7                   ; 020E4EB4 0710a0e1
	bl       UiMsgSlotGetString       ; 020E4EB8 a18cffeb
	mov      r1, sb                   ; 020E4EBC 0910a0e1
	mov      r2, r8                   ; 020E4EC0 0820a0e1
	ldr      r8, [r5, #0x8c]          ; 020E4EC4 8c8095e5
	mov      r3, fp                   ; 020E4EC8 0b30a0e1
	ldr      r8, [r8, sl, lsl #2]     ; 020E4ECC 0a8198e7
	str      r6, [sp]                 ; 020E4ED0 00608de5
	str      r0, [sp, #4]             ; 020E4ED4 04008de5
	mov      r0, r8                   ; 020E4ED8 0800a0e1
	bl       CanvasDrawText           ; 020E4EDC e690feeb
	mov      r0, r8                   ; 020E4EE0 0800a0e1
	bl       CanvasUpload             ; 020E4EE4 ee90feeb
	add      r0, r4, #1               ; 020E4EE8 010084e2
	lsl      r0, r0, #0x10            ; 020E4EEC 0008a0e1
	asr      r4, r0, #0x10            ; 020E4EF0 4048a0e1
	cmp      r4, #5                   ; 020E4EF4 050054e3
	blt      .loc_020E4E7C            ; 020E4EF8 dfffffba
	mov      r0, r5                   ; 020E4EFC 0500a0e1
	bl       Sub_020E4F94             ; 020E4F00 230000eb
	add      sp, sp, #8               ; 020E4F04 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E4F08 f88fbde8


Sub_020E4F0C::
; Contains a loop
; arm at 0x020E4F0C, 0x88 bytes
; calls: CanvasFree, UiObjSlotsResetOrFree, UiMsgSlotFree, GfxDrawClipped
; called from 2 known site(s)
	.arm
	push     {r4, r5, lr}             ; 020E4F0C 30402de9
	sub      sp, sp, #0xc             ; 020E4F10 0cd04de2
	mov      r4, r0                   ; 020E4F14 0040a0e1
	mov      r5, #0                   ; 020E4F18 0050a0e3
.loc_020E4F1C:
	ldr      r0, [r4, #0x8c]          ; 020E4F1C 8c0094e5
	ldr      r0, [r0, r5, lsl #2]     ; 020E4F20 050190e7
	bl       CanvasFree               ; 020E4F24 f74cffeb
	add      r0, r5, #1               ; 020E4F28 010085e2
	lsl      r0, r0, #0x10            ; 020E4F2C 0008a0e1
	asr      r5, r0, #0x10            ; 020E4F30 4058a0e1
	cmp      r5, #8                   ; 020E4F34 080055e3
	blt      .loc_020E4F1C            ; 020E4F38 f7ffffba
	mov      r5, #1                   ; 020E4F3C 0150a0e3
	mov      r0, r4                   ; 020E4F40 0400a0e1
	mov      r1, r5                   ; 020E4F44 0510a0e1
	bl       UiObjSlotsResetOrFree    ; 020E4F48 ff86ffeb
	mov      r0, r4                   ; 020E4F4C 0400a0e1
	mov      r1, r5                   ; 020E4F50 0510a0e1
	bl       UiMsgSlotFree            ; 020E4F54 748cffeb
	mov      r5, #0                   ; 020E4F58 0050a0e3
	mov      r0, r4                   ; 020E4F5C 0400a0e1
	mov      r1, r5                   ; 020E4F60 0510a0e1
	bl       UiMsgSlotFree            ; 020E4F64 708cffeb
	mov      r0, #0x20                ; 020E4F68 2000a0e3
	str      r0, [sp]                 ; 020E4F6C 00008de5
	stmib    sp, {r0, r5}             ; 020E4F70 21008de9
	ldr      r1, [r4, #0x24]          ; 020E4F74 241094e5
	ldr      r0, [r4, #0x20]          ; 020E4F78 200094e5
	mov      r2, r5                   ; 020E4F7C 0520a0e1
	sub      r1, r1, #1               ; 020E4F80 011041e2
	mov      r3, r5                   ; 020E4F84 0530a0e1
	bl       GfxDrawClipped           ; 020E4F88 5961feeb
	add      sp, sp, #0xc             ; 020E4F8C 0cd08de2
	pop      {r4, r5, pc}             ; 020E4F90 3080bde8


Sub_020E4F94::
; Contains a loop
; arm at 0x020E4F94, 0x388 bytes
; calls: SpeciesGetInfo, Sub_020AD768, MsgGetStringBank7, CanvasDrawText, CanvasUpload, ObjDestroy, Thunk_020E6340, ObjCreateFromTemplate ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020E4F94 f8432de9
	sub      sp, sp, #0x10            ; 020E4F98 10d04de2
	mov      r5, r0                   ; 020E4F9C 0050a0e1
	ldr      r0, [r5, #0x8c]          ; 020E4FA0 8c0095e5
	mvn      r8, #0                   ; 020E4FA4 0080e0e3
	add      r0, r0, #0x200           ; 020E4FA8 020c80e2
	ldrsh    r4, [r0, #0x18]          ; 020E4FAC f841d0e1
	mov      r6, #0                   ; 020E4FB0 0060a0e3
	cmp      r4, r8                   ; 020E4FB4 080054e1
	addeq    sp, sp, #0x10            ; 020E4FB8 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020E4FBC f883bd08
	mov      r0, r4                   ; 020E4FC0 0400a0e1
	bl       SpeciesGetInfo           ; 020E4FC4 031effeb
	movs     r7, r0                   ; 020E4FC8 0070b0e1
	addeq    sp, sp, #0x10            ; 020E4FCC 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020E4FD0 f883bd08
	mov      r0, r4                   ; 020E4FD4 0400a0e1
	bl       Sub_020AD768             ; 020E4FD8 e221ffeb
	ldr      r1, [r5, #0x8c]          ; 020E4FDC 8c1095e5
	add      r1, r1, #0x200           ; 020E4FE0 021c81e2
	strh     r0, [r1, #0x1c]          ; 020E4FE4 bc01c1e1
	ldr      r0, [r7, #4]             ; 020E4FE8 040097e5
	ldrsh    r0, [r0, #0xc]           ; 020E4FEC fc00d0e1
	bl       MsgGetStringBank7        ; 020E4FF0 1f8500eb
	ldr      r3, [r5, #0x8c]          ; 020E4FF4 8c3095e5
	mov      r1, r6                   ; 020E4FF8 0610a0e1
	ldr      sb, [r3]                 ; 020E4FFC 009093e5
	mov      r2, r1                   ; 020E5000 0120a0e1
	str      r8, [sp]                 ; 020E5004 00808de5
	str      r0, [sp, #4]             ; 020E5008 04008de5
	mov      r3, r1                   ; 020E500C 0130a0e1
	mov      r0, sb                   ; 020E5010 0900a0e1
	bl       CanvasDrawText           ; 020E5014 9890feeb
	mov      r0, sb                   ; 020E5018 0900a0e1
	bl       CanvasUpload             ; 020E501C a090feeb
	ldr      r0, [r5, #0x8c]          ; 020E5020 8c0095e5
	ldr      r0, [r0, #0x2c]          ; 020E5024 2c0090e5
	bl       ObjDestroy               ; 020E5028 5d7ffeeb
	mov      r0, #1                   ; 020E502C 0100a0e3
	bl       Thunk_020E6340           ; 020E5030 c20400eb
	ldr      r3, [r7, #4]             ; 020E5034 043097e5
	ldr      r1, [r5, #0x20]          ; 020E5038 201095e5
	ldr      r2, [r5, #0x30]          ; 020E503C 302095e5
	lsl      r1, r1, #0x10            ; 020E5040 0118a0e1
	lsl      r2, r2, #0x10            ; 020E5044 0228a0e1
	ldrsh    r3, [r3]                 ; 020E5048 f030d3e1
	asr      r1, r1, #0x10            ; 020E504C 4118a0e1
	asr      r2, r2, #0x10            ; 020E5050 4228a0e1
	bl       ObjCreateFromTemplate    ; 020E5054 044cffeb
	ldr      r2, [r5, #0x8c]          ; 020E5058 8c2095e5
	mov      r1, #2                   ; 020E505C 0210a0e3
	str      r0, [r2, #0x2c]          ; 020E5060 2c0082e5
	ldr      r0, [r5, #0x8c]          ; 020E5064 8c0095e5
	ldr      r0, [r0, #0x2c]          ; 020E5068 2c0090e5
	bl       ObjFlagsClear            ; 020E506C 0e80feeb
	ldr      r0, [r7, #4]             ; 020E5070 040097e5
	add      r1, sp, #0xc             ; 020E5074 0c108de2
	ldrsh    sb, [r0, #0x12]          ; 020E5078 f291d0e1
	mov      r0, sb                   ; 020E507C 0900a0e1
	bl       Sub_020C8950             ; 020E5080 328effeb
	cmp      r0, r8                   ; 020E5084 080050e1
	beq      .loc_020E51A4            ; 020E5088 4500000a
	ldrsh    r0, [sp, #0xc]           ; 020E508C fc00dde1
	mov      r7, r6                   ; 020E5090 0670a0e1
	cmp      r0, r8                   ; 020E5094 080050e1
	beq      .loc_020E50E8            ; 020E5098 1200000a
	ldr      r1, [r5, #0x8c]          ; 020E509C 8c1095e5
	add      r0, r1, #0x200           ; 020E50A0 020c81e2
	ldrsh    r0, [r0, #0x1c]          ; 020E50A4 fc01d0e1
	cmp      r0, #2                   ; 020E50A8 020050e3
	blt      .loc_020E50E8            ; 020E50AC 0d0000ba
	ldr      r0, [r1, #0x40]          ; 020E50B0 400091e5
	bl       ObjDestroy               ; 020E50B4 3a7ffeeb
	mov      r0, #6                   ; 020E50B8 0600a0e3
	bl       Thunk_020E6340           ; 020E50BC 9f0400eb
	ldr      r1, [r5, #0x20]          ; 020E50C0 201095e5
	ldr      r2, [r5, #0x30]          ; 020E50C4 302095e5
	lsl      r1, r1, #0x10            ; 020E50C8 0118a0e1
	asr      r1, r1, #0x10            ; 020E50CC 4118a0e1
	lsl      r2, r2, #0x10            ; 020E50D0 0228a0e1
	asr      r2, r2, #0x10            ; 020E50D4 4228a0e1
	ldrsh    r3, [sp, #0xc]           ; 020E50D8 fc30dde1
	bl       ObjCreateFromTemplate    ; 020E50DC e24bffeb
	ldr      r1, [r5, #0x8c]          ; 020E50E0 8c1095e5
	str      r0, [r1, #0x40]          ; 020E50E4 400081e5
.loc_020E50E8:
	ldrsh    r2, [sp, #0xe]           ; 020E50E8 fe20dde1
	mvn      r8, #0                   ; 020E50EC 0080e0e3
	cmp      r2, r8                   ; 020E50F0 080052e1
	beq      .loc_020E5144            ; 020E50F4 1200000a
	ldr      r0, [r5, #0x8c]          ; 020E50F8 8c0095e5
	add      r0, r0, #0x200           ; 020E50FC 020c80e2
	ldrsh    r0, [r0, #0x1c]          ; 020E5100 fc01d0e1
	cmp      r0, #2                   ; 020E5104 020050e3
	blt      .loc_020E5144            ; 020E5108 0d0000ba
	mov      r0, r5                   ; 020E510C 0500a0e1
	mov      r1, r7                   ; 020E5110 0710a0e1
	bl       UiMsgSlotGetString       ; 020E5114 0a8cffeb
	ldr      r2, [r5, #0x8c]          ; 020E5118 8c2095e5
	mov      r1, r7                   ; 020E511C 0710a0e1
	ldr      sb, [r2, #0x14]          ; 020E5120 149092e5
	mov      r2, r7                   ; 020E5124 0720a0e1
	str      r8, [sp]                 ; 020E5128 00808de5
	str      r0, [sp, #4]             ; 020E512C 04008de5
	mov      r0, sb                   ; 020E5130 0900a0e1
	mov      r3, r7                   ; 020E5134 0730a0e1
	bl       CanvasDrawText           ; 020E5138 4f90feeb
	mov      r0, sb                   ; 020E513C 0900a0e1
	b        .loc_020E51A0            ; 020E5140 160000ea
.loc_020E5144:
	mvn      r7, #0                   ; 020E5144 0070e0e3
	cmp      sb, r7                   ; 020E5148 070059e1
	bne      .loc_020E516C            ; 020E514C 0600001a
	mov      r0, #0xc                 ; 020E5150 0c00a0e3
	bl       Sub_020E6350             ; 020E5154 7d0400eb
	mov      r2, r0                   ; 020E5158 0020a0e1
	mov      r0, r5                   ; 020E515C 0500a0e1
	mov      r1, #1                   ; 020E5160 0110a0e3
	bl       UiMsgSlotGetString       ; 020E5164 f68bffeb
	b        .loc_020E5178            ; 020E5168 020000ea
.loc_020E516C:
	mov      r0, #0xa                 ; 020E516C 0a00a0e3
	bl       Sub_020E6350             ; 020E5170 760400eb
	bl       MsgGetStringBank7        ; 020E5174 be8400eb
.loc_020E5178:
	ldr      r3, [r5, #0x8c]          ; 020E5178 8c3095e5
	mov      r1, #0                   ; 020E517C 0010a0e3
	ldr      r8, [r3, #0x14]          ; 020E5180 148093e5
	mov      r2, r1                   ; 020E5184 0120a0e1
	str      r7, [sp]                 ; 020E5188 00708de5
	str      r0, [sp, #4]             ; 020E518C 04008de5
	mov      r3, r1                   ; 020E5190 0130a0e1
	mov      r0, r8                   ; 020E5194 0800a0e1
	bl       CanvasDrawText           ; 020E5198 3790feeb
	mov      r0, r8                   ; 020E519C 0800a0e1
.loc_020E51A0:
	bl       CanvasUpload             ; 020E51A0 3f90feeb
.loc_020E51A4:
	bl       GetPlayerNamePtr         ; 020E51A4 3b22ffeb
	ldr      r1, [r5, #0x8c]          ; 020E51A8 8c1095e5
	mov      sb, #0                   ; 020E51AC 0090a0e3
	ldr      r7, [r1, #0x18]          ; 020E51B0 187091e5
	mvn      r2, #0                   ; 020E51B4 0020e0e3
	str      r2, [sp]                 ; 020E51B8 00208de5
	str      r0, [sp, #4]             ; 020E51BC 04008de5
	mov      r1, sb                   ; 020E51C0 0910a0e1
	mov      r0, r7                   ; 020E51C4 0700a0e1
	mov      r2, sb                   ; 020E51C8 0920a0e1
	mov      r3, sb                   ; 020E51CC 0930a0e1
	bl       CanvasDrawText           ; 020E51D0 2990feeb
	mov      r0, r7                   ; 020E51D4 0700a0e1
	bl       CanvasUpload             ; 020E51D8 3190feeb
	ldr      r0, [r5, #0x8c]          ; 020E51DC 8c0095e5
	add      r0, r0, #0x200           ; 020E51E0 020c80e2
	ldrsh    r0, [r0, #0x1c]          ; 020E51E4 fc01d0e1
	cmp      r0, #3                   ; 020E51E8 030050e3
	blt      .loc_020E521C            ; 020E51EC 0a0000ba
	mov      r0, r4                   ; 020E51F0 0400a0e1
	bl       Sub_020AE670             ; 020E51F4 1d25ffeb
	mov      r1, #8                   ; 020E51F8 0810a0e3
	stm      sp, {r1, sb}             ; 020E51FC 02028de8
	ldr      r2, [r5, #0x8c]          ; 020E5200 8c2095e5
	mov      r1, r0                   ; 020E5204 0010a0e1
	ldr      r0, [r2, #0x1c]          ; 020E5208 1c0092e5
	mov      r3, sb                   ; 020E520C 0930a0e1
	mov      r2, #0x18                ; 020E5210 1820a0e3
	bl       CanvasDrawNumber         ; 020E5214 df4cffeb
	b        .loc_020E525C            ; 020E5218 0f0000ea
.loc_020E521C:
	mov      r8, #0x10                ; 020E521C 1080a0e3
	mov      r7, sb                   ; 020E5220 0970a0e1
.loc_020E5224:
	lsl      r0, sb, #3               ; 020E5224 8901a0e1
	ldr      r1, [r5, #0x8c]          ; 020E5228 8c1095e5
	add      r0, r0, #8               ; 020E522C 080080e2
	lsl      r2, r0, #0x10            ; 020E5230 0028a0e1
	ldr      r0, [r1, #0x1c]          ; 020E5234 1c0091e5
	mov      r1, r8                   ; 020E5238 0810a0e1
	mov      r3, r7                   ; 020E523C 0730a0e1
	asr      r2, r2, #0x10            ; 020E5240 4228a0e1
	bl       Sub_020B8868             ; 020E5244 874dffeb
	add      r0, sb, #1               ; 020E5248 010089e2
	lsl      r0, r0, #0x10            ; 020E524C 0008a0e1
	asr      sb, r0, #0x10            ; 020E5250 4098a0e1
	cmp      sb, #3                   ; 020E5254 030059e3
	blt      .loc_020E5224            ; 020E5258 f1ffffba
.loc_020E525C:
	ldr      r0, [r5, #0x8c]          ; 020E525C 8c0095e5
	add      r0, r0, #0x200           ; 020E5260 020c80e2
	ldrsh    r0, [r0, #0x1c]          ; 020E5264 fc01d0e1
	cmp      r0, #4                   ; 020E5268 040050e3
	blt      .loc_020E529C            ; 020E526C 0a0000ba
	mov      r0, r4                   ; 020E5270 0400a0e1
	bl       Sub_020AE6BC             ; 020E5274 1025ffeb
	mov      r1, #8                   ; 020E5278 0810a0e3
	stm      sp, {r1, r6}             ; 020E527C 42008de8
	ldr      r2, [r5, #0x8c]          ; 020E5280 8c2095e5
	mov      r1, r0                   ; 020E5284 0010a0e1
	ldr      r0, [r2, #0x1c]          ; 020E5288 1c0092e5
	mov      r2, #0x18                ; 020E528C 1820a0e3
	mov      r3, #0x10                ; 020E5290 1030a0e3
	bl       CanvasDrawNumber         ; 020E5294 bf4cffeb
	b        .loc_020E52DC            ; 020E5298 0f0000ea
.loc_020E529C:
	mov      r7, #0                   ; 020E529C 0070a0e3
	mov      r6, #0x10                ; 020E52A0 1060a0e3
.loc_020E52A4:
	lsl      r0, r7, #3               ; 020E52A4 8701a0e1
	ldr      r1, [r5, #0x8c]          ; 020E52A8 8c1095e5
	add      r0, r0, #8               ; 020E52AC 080080e2
	lsl      r2, r0, #0x10            ; 020E52B0 0028a0e1
	ldr      r0, [r1, #0x1c]          ; 020E52B4 1c0091e5
	mov      r1, r6                   ; 020E52B8 0610a0e1
	mov      r3, r6                   ; 020E52BC 0630a0e1
	asr      r2, r2, #0x10            ; 020E52C0 4228a0e1
	bl       Sub_020B8868             ; 020E52C4 674dffeb
	add      r0, r7, #1               ; 020E52C8 010087e2
	lsl      r0, r0, #0x10            ; 020E52CC 0008a0e1
	asr      r7, r0, #0x10            ; 020E52D0 4078a0e1
	cmp      r7, #3                   ; 020E52D4 030057e3
	blt      .loc_020E52A4            ; 020E52D8 f1ffffba
.loc_020E52DC:
	mov      r0, r4                   ; 020E52DC 0400a0e1
	bl       DexGetScanRate           ; 020E52E0 0825ffeb
	mov      r2, #0x38                ; 020E52E4 3820a0e3
	lsl      r1, r0, #0x10            ; 020E52E8 0018a0e1
	str      r2, [sp]                 ; 020E52EC 00208de5
	mov      r2, #0x90                ; 020E52F0 9020a0e3
	str      r2, [sp, #4]             ; 020E52F4 04208de5
	mov      r4, #0x12                ; 020E52F8 1240a0e3
	asr      r2, r1, #0x10            ; 020E52FC 4128a0e1
	mov      r0, r5                   ; 020E5300 0500a0e1
	mov      r1, #2                   ; 020E5304 0210a0e3
	mov      r3, #3                   ; 020E5308 0330a0e3
	str      r4, [sp, #8]             ; 020E530C 08408de5
	bl       Sub_020C6BC8             ; 020E5310 2c86ffeb
	add      sp, sp, #0x10            ; 020E5314 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020E5318 f883bde8


MenuScreen59Start::
; Contains a loop
; arm at 0x020E531C, 0x398 bytes
; calls: MenuSub_020E6220, MenuSub_020E6388, UiBackgroundLoad, MenuSub_020E63D0, ResourceLoadFromTemplate, ResourceRefAcquire, Thunk_020E63C0, CanvasCreateFromTemplate ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020E531C f84f2de9
	sub      sp, sp, #8               ; 020E5320 08d04de2
	mov      sl, r0                   ; 020E5324 00a0a0e1
	ldr      r0, [sl, #0x8c]          ; 020E5328 8c009ae5
	mov      r4, #0                   ; 020E532C 0040a0e3
	str      r4, [r0, #0x1d4]         ; 020E5330 d44180e5
	ldr      r1, [sl, #0x8c]          ; 020E5334 8c109ae5
	ldr      r0, [r1, #0x1d4]         ; 020E5338 d40191e5
	orr      r0, r0, #1               ; 020E533C 010080e3
	str      r0, [r1, #0x1d4]         ; 020E5340 d40181e5
	ldr      r1, [sl, #0x4c]          ; 020E5344 4c109ae5
	ldr      r0, [sl, #0x8c]          ; 020E5348 8c009ae5
	ldrsh    r1, [r1]                 ; 020E534C f010d1e1
	add      r0, r0, #0x100           ; 020E5350 010c80e2
	strh     r1, [r0, #0xea]          ; 020E5354 ba1ec0e1
	ldr      r0, [sl, #0x40]          ; 020E5358 40009ae5
	ldrh     r0, [r0]                 ; 020E535C b000d0e1
	tst      r0, #2                   ; 020E5360 020010e3
	ldrne    r1, [sl, #0x8c]          ; 020E5364 8c109a15
	ldrne    r0, [r1, #0x1d4]         ; 020E5368 d4019115
	orrne    r0, r0, #0x400           ; 020E536C 010b8013
	strne    r0, [r1, #0x1d4]         ; 020E5370 d4018115
	ldr      r0, [sl, #0x34]          ; 020E5374 34009ae5
	cmp      r0, #0x45                ; 020E5378 450050e3
	ldreq    r1, [sl, #0x8c]          ; 020E537C 8c109a05
	ldreq    r0, [r1, #0x1d4]         ; 020E5380 d4019105
	orreq    r0, r0, #0x800           ; 020E5384 020b8003
	streq    r0, [r1, #0x1d4]         ; 020E5388 d4018105
	ldr      r1, [sl, #0x48]          ; 020E538C 48109ae5
	ldr      r0, [sl, #0x8c]          ; 020E5390 8c009ae5
	ldrsh    r1, [r1]                 ; 020E5394 f010d1e1
	add      r0, r0, #0x200           ; 020E5398 020c80e2
	strh     r1, [r0, #0x18]          ; 020E539C b811c0e1
	ldr      r0, [sl, #0x8c]          ; 020E53A0 8c009ae5
	add      r0, r0, #0x200           ; 020E53A4 020c80e2
	strh     r4, [r0, #0x1a]          ; 020E53A8 ba41c0e1
	ldr      r2, [sl, #0x8c]          ; 020E53AC 8c209ae5
	add      r0, r2, #0x100           ; 020E53B0 010c82e2
	ldrsh    r1, [r0, #0xea]          ; 020E53B4 fa1ed0e1
	cmp      r1, #2                   ; 020E53B8 020051e3
	addle    r0, r2, #0x200           ; 020E53BC 020c82d2
	strhle   r1, [r0, #0x1a]          ; 020E53C0 ba11c0d1
	ldr      r1, [sl, #0x8c]          ; 020E53C4 8c109ae5
	add      r0, r1, #0x200           ; 020E53C8 020c81e2
	ldrsh    r0, [r0, #0x1a]          ; 020E53CC fa01d0e1
	cmp      r0, #1                   ; 020E53D0 010050e3
	ldreq    r0, [r1, #0x1d4]         ; 020E53D4 d4019105
	orreq    r0, r0, #0x8000          ; 020E53D8 02098003
	streq    r0, [r1, #0x1d4]         ; 020E53DC d4018105
	ldr      r0, [sl, #0x8c]          ; 020E53E0 8c009ae5
	add      r0, r0, #0x200           ; 020E53E4 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020E53E8 f801d0e1
	bl       MenuSub_020E6220         ; 020E53EC 8b0300eb
	cmp      r0, #1                   ; 020E53F0 010050e3
	ldreq    r1, [sl, #0x8c]          ; 020E53F4 8c109a05
	ldreq    r0, [r1, #0x1d4]         ; 020E53F8 d4019105
	orreq    r0, r0, #0x2000          ; 020E53FC 020a8003
	streq    r0, [r1, #0x1d4]         ; 020E5400 d4018105
	beq      .loc_020E541C            ; 020E5404 0400000a
	cmp      r0, #2                   ; 020E5408 020050e3
	ldreq    r1, [sl, #0x8c]          ; 020E540C 8c109a05
	ldreq    r0, [r1, #0x1d4]         ; 020E5410 d4019105
	orreq    r0, r0, #0x4000          ; 020E5414 01098003
	streq    r0, [r1, #0x1d4]         ; 020E5418 d4018105
.loc_020E541C:
	mov      r5, #1                   ; 020E541C 0150a0e3
	mov      r0, r5                   ; 020E5420 0500a0e1
	bl       MenuSub_020E6388         ; 020E5424 d70300eb
	mov      r1, r0                   ; 020E5428 0010a0e1
	mov      r0, sl                   ; 020E542C 0a00a0e1
	mov      r2, r5                   ; 020E5430 0520a0e1
	bl       UiBackgroundLoad         ; 020E5434 858affeb
	mov      r0, r5                   ; 020E5438 0500a0e1
	bl       MenuSub_020E63D0         ; 020E543C e30300eb
	sub      r1, r5, #2               ; 020E5440 021045e2
	str      r1, [sp]                 ; 020E5444 00108de5
	str      r1, [sp, #4]             ; 020E5448 04108de5
	ldr      r1, [sl, #0x20]          ; 020E544C 20109ae5
	ldr      r2, [sl, #0x24]          ; 020E5450 24209ae5
	ldr      r3, [sl, #0x28]          ; 020E5454 28309ae5
	lsl      r1, r1, #0x10            ; 020E5458 0118a0e1
	lsl      r2, r2, #0x10            ; 020E545C 0228a0e1
	lsl      r3, r3, #0x10            ; 020E5460 0338a0e1
	asr      r1, r1, #0x10            ; 020E5464 4118a0e1
	asr      r2, r2, #0x10            ; 020E5468 4228a0e1
	asr      r3, r3, #0x10            ; 020E546C 4338a0e1
	bl       ResourceLoadFromTemplate ; 020E5470 ed4affeb
	mov      r0, #3                   ; 020E5474 0300a0e3
	bl       ResourceRefAcquire       ; 020E5478 2b8efeeb
	mov      r5, #0                   ; 020E547C 0050a0e3
	mov      r0, r5                   ; 020E5480 0500a0e1
	bl       ResourceRefAcquire       ; 020E5484 288efeeb
.loc_020E5488:
	mov      r0, r5                   ; 020E5488 0500a0e1
	bl       Thunk_020E63C0           ; 020E548C cb0300eb
	ldr      r2, [sl, #0x28]          ; 020E5490 28209ae5
	mov      r1, r0                   ; 020E5494 0010a0e1
	lsl      r0, r2, #0x10            ; 020E5498 0208a0e1
	asr      r0, r0, #0x10            ; 020E549C 4008a0e1
	str      r0, [sp]                 ; 020E54A0 00008de5
	ldr      r0, [sl, #0x24]          ; 020E54A4 24009ae5
	ldr      r2, [sl, #0x20]          ; 020E54A8 20209ae5
	sub      r0, r0, #1               ; 020E54AC 010040e2
	lsl      r2, r2, #0x10            ; 020E54B0 0228a0e1
	lsl      r3, r0, #0x10            ; 020E54B4 0038a0e1
	ldr      r6, [sl, #0x8c]          ; 020E54B8 8c609ae5
	asr      r2, r2, #0x10            ; 020E54BC 4228a0e1
	ldr      r0, [r6, r5, lsl #2]     ; 020E54C0 050196e7
	asr      r3, r3, #0x10            ; 020E54C4 4338a0e1
	bl       CanvasCreateFromTemplate ; 020E54C8 944bffeb
	ldr      r0, [sl, #0x8c]          ; 020E54CC 8c009ae5
	ldr      r0, [r0, r5, lsl #2]     ; 020E54D0 050190e7
	bl       CanvasClear              ; 020E54D4 7d8ffeeb
	add      r0, r5, #1               ; 020E54D8 010085e2
	lsl      r0, r0, #0x10            ; 020E54DC 0008a0e1
	asr      r5, r0, #0x10            ; 020E54E0 4058a0e1
	cmp      r5, #2                   ; 020E54E4 020055e3
	blt      .loc_020E5488            ; 020E54E8 e6ffffba
	mov      r0, sl                   ; 020E54EC 0a00a0e1
	mov      r1, #0                   ; 020E54F0 0010a0e3
	bl       UiObjSlotsResetOrFree    ; 020E54F4 9485ffeb
	mov      r5, #4                   ; 020E54F8 0450a0e3
	mov      r0, r5                   ; 020E54FC 0500a0e1
	bl       Thunk_020E639C           ; 020E5500 a50300eb
	mov      r1, r0                   ; 020E5504 0010a0e1
	mov      r0, sl                   ; 020E5508 0a00a0e1
	mov      r2, r5                   ; 020E550C 0520a0e1
	bl       UiCreateObjects          ; 020E5510 0286ffeb
	mov      r5, #1                   ; 020E5514 0150a0e3
	mov      r0, sl                   ; 020E5518 0a00a0e1
	mov      r1, r5                   ; 020E551C 0510a0e1
	bl       UiMsgSlotLoad            ; 020E5520 ed8affeb
	ldr      r0, [sl, #0x8c]          ; 020E5524 8c009ae5
	add      r0, r0, #0x200           ; 020E5528 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020E552C f801d0e1
	bl       MenuSub_020E6204         ; 020E5530 330300eb
	sub      r1, r5, #2               ; 020E5534 021045e2
	cmp      r0, r1                   ; 020E5538 010050e1
	ldreq    r1, [sl, #0x8c]          ; 020E553C 8c109a05
	ldreq    r0, [r1, #0x1d4]         ; 020E5540 d4019105
	orreq    r0, r0, #2               ; 020E5544 02008003
	streq    r0, [r1, #0x1d4]         ; 020E5548 d4018105
	ldr      r0, [sl, #0x8c]          ; 020E554C 8c009ae5
	add      r0, r0, #0x200           ; 020E5550 020c80e2
	strh     r4, [r0, #0x1c]          ; 020E5554 bc41c0e1
	ldr      r0, [sl, #0x8c]          ; 020E5558 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020E555C d40190e5
	tst      r0, #2                   ; 020E5560 020010e3
	bne      .loc_020E5570            ; 020E5564 0100001a
	tst      r0, #0x4000              ; 020E5568 010910e3
	beq      .loc_020E558C            ; 020E556C 0600000a
.loc_020E5570:
	mov      r0, sl                   ; 020E5570 0a00a0e1
	mov      r1, #4                   ; 020E5574 0410a0e3
	mov      r2, #7                   ; 020E5578 0720a0e3
	bl       MenuSub_020C83D8         ; 020E557C 958bffeb
	ldr      r1, [sl, #0x8c]          ; 020E5580 8c109ae5
	add      r1, r1, #0x200           ; 020E5584 021c81e2
	strh     r0, [r1, #0x1c]          ; 020E5588 bc01c1e1
.loc_020E558C:
	mov      r5, #0                   ; 020E558C 0050a0e3
	mov      sb, r5                   ; 020E5590 0590a0e1
	mvn      fp, #0                   ; 020E5594 00b0e0e3
.loc_020E5598:
	lsl      r0, sb, #1               ; 020E5598 8900a0e1
	bl       MenuSub_020E63AC         ; 020E559C 820300eb
	mov      r2, r0                   ; 020E55A0 0020a0e1
	mov      r0, sl                   ; 020E55A4 0a00a0e1
	mov      r1, #1                   ; 020E55A8 0110a0e3
	bl       UiMsgSlotGetString       ; 020E55AC e48affeb
	mov      r7, r0                   ; 020E55B0 0070a0e1
	mov      r8, r4                   ; 020E55B4 0480a0e1
	cmp      sb, #1                   ; 020E55B8 010059e3
	bne      .loc_020E55D0            ; 020E55BC 0300001a
	ldr      r0, [sl, #0x8c]          ; 020E55C0 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020E55C4 d40190e5
	tst      r0, #2                   ; 020E55C8 020010e3
	movne    r8, #1                   ; 020E55CC 0180a013
.loc_020E55D0:
	cmp      sb, #2                   ; 020E55D0 020059e3
	bne      .loc_020E55E8            ; 020E55D4 0300001a
	ldr      r0, [sl, #0x8c]          ; 020E55D8 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020E55DC d40190e5
	tst      r0, #0x4000              ; 020E55E0 010910e3
	movne    r8, #1                   ; 020E55E4 0180a013
.loc_020E55E8:
	cmp      sb, #2                   ; 020E55E8 020059e3
	bne      .loc_020E5600            ; 020E55EC 0300001a
	ldr      r0, [sl, #0x8c]          ; 020E55F0 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020E55F4 d40190e5
	tst      r0, #0x2000              ; 020E55F8 020a10e3
	bne      .loc_020E566C            ; 020E55FC 1a00001a
.loc_020E5600:
	cmp      r8, #1                   ; 020E5600 010058e3
	bne      .loc_020E561C            ; 020E5604 0400001a
	ldr      r2, [sl, #0x8c]          ; 020E5608 8c209ae5
	add      r0, r2, #0x200           ; 020E560C 020c82e2
	ldrsh    r1, [r0, #0x1c]          ; 020E5610 fc11d0e1
	ldr      r0, [r2, #4]             ; 020E5614 040092e5
	bl       Thunk_020B8344           ; 020E5618 494bffeb
.loc_020E561C:
	ldr      r0, [sl, #0x8c]          ; 020E561C 8c009ae5
	mov      r1, r4                   ; 020E5620 0410a0e1
	ldr      r6, [r0, #4]             ; 020E5624 046090e5
	mov      r3, r4                   ; 020E5628 0430a0e1
	str      fp, [sp]                 ; 020E562C 00b08de5
	str      r7, [sp, #4]             ; 020E5630 04708de5
	mov      r0, r6                   ; 020E5634 0600a0e1
	lsl      r2, r5, #4               ; 020E5638 0522a0e1
	bl       CanvasDrawText           ; 020E563C 0e8ffeeb
	mov      r0, r6                   ; 020E5640 0600a0e1
	bl       CanvasUpload             ; 020E5644 168ffeeb
	cmp      r8, #1                   ; 020E5648 010058e3
	bne      .loc_020E5660            ; 020E564C 0300001a
	ldr      r0, [sl, #0x8c]          ; 020E5650 8c009ae5
	mov      r1, #3                   ; 020E5654 0310a0e3
	ldr      r0, [r0, #4]             ; 020E5658 040090e5
	bl       Thunk_020B8344           ; 020E565C 384bffeb
.loc_020E5660:
	add      r0, r5, #1               ; 020E5660 010085e2
	lsl      r0, r0, #0x10            ; 020E5664 0008a0e1
	asr      r5, r0, #0x10            ; 020E5668 4058a0e1
.loc_020E566C:
	add      r0, sb, #1               ; 020E566C 010089e2
	lsl      r0, r0, #0x10            ; 020E5670 0008a0e1
	asr      sb, r0, #0x10            ; 020E5674 4098a0e1
	cmp      sb, #4                   ; 020E5678 040059e3
	blt      .loc_020E5598            ; 020E567C c5ffffba
	ldr      r1, [sl, #0x8c]          ; 020E5680 8c109ae5
	ldr      r0, [r1, #0x1d4]         ; 020E5684 d40191e5
	tst      r0, #0x2000              ; 020E5688 020a10e3
	beq      .loc_020E56A4            ; 020E568C 0400000a
	add      r0, r1, #0x100           ; 020E5690 010c81e2
	ldrsh    r1, [r0, #0xea]          ; 020E5694 fa1ed0e1
	cmp      r1, #3                   ; 020E5698 030051e3
	moveq    r1, #2                   ; 020E569C 0210a003
	strheq   r1, [r0, #0xea]          ; 020E56A0 ba1ec001
.loc_020E56A4:
	mov      r0, sl                   ; 020E56A4 0a00a0e1
	bl       MenuSub_020E5754         ; 020E56A8 290000eb
	add      sp, sp, #8               ; 020E56AC 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E56B0 f88fbde8


MenuScreen59Update::
; General logic (not yet identified)
; arm at 0x020E56B4, 0x34 bytes
; calls: TaskGetCurrent, MenuSub_020E588C, MenuSub_020E5DA8, MenuSub_020E6260
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020E56B4 10402de9
	bl       TaskGetCurrent           ; 020E56B8 a04efeeb
	mov      r4, r0                   ; 020E56BC 0040a0e1
	ldr      r1, [r4, #0x8c]          ; 020E56C0 8c1094e5
	ldr      r1, [r1, #0x1d4]         ; 020E56C4 d41191e5
	tst      r1, #0x2000              ; 020E56C8 020a11e3
	bne      .loc_020E56D8            ; 020E56CC 0100001a
	bl       MenuSub_020E588C         ; 020E56D0 6d0000eb
	b        .loc_020E56DC            ; 020E56D4 000000ea
.loc_020E56D8:
	bl       MenuSub_020E5DA8         ; 020E56D8 b20100eb
.loc_020E56DC:
	mov      r0, r4                   ; 020E56DC 0400a0e1
	bl       MenuSub_020E6260         ; 020E56E0 de0200eb
	pop      {r4, pc}                 ; 020E56E4 1080bde8


MenuScreen59End::
; Contains a loop
; arm at 0x020E56E8, 0x6C bytes
; calls: TaskGetCurrent, CanvasFree, ResourceRefRelease, UiObjSlotsResetOrFree, UiBackgroundFree, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020E56E8 38402de9
	bl       TaskGetCurrent           ; 020E56EC 934efeeb
	mov      r5, r0                   ; 020E56F0 0050a0e1
	mov      r4, #0                   ; 020E56F4 0040a0e3
.loc_020E56F8:
	ldr      r0, [r5, #0x8c]          ; 020E56F8 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020E56FC 040190e7
	bl       CanvasFree               ; 020E5700 004bffeb
	add      r0, r4, #1               ; 020E5704 010084e2
	lsl      r0, r0, #0x10            ; 020E5708 0008a0e1
	asr      r4, r0, #0x10            ; 020E570C 4048a0e1
	cmp      r4, #2                   ; 020E5710 020054e3
	blt      .loc_020E56F8            ; 020E5714 f7ffffba
	mov      r0, #3                   ; 020E5718 0300a0e3
	bl       ResourceRefRelease       ; 020E571C a08dfeeb
	mov      r0, #0                   ; 020E5720 0000a0e3
	bl       ResourceRefRelease       ; 020E5724 9e8dfeeb
	mov      r4, #1                   ; 020E5728 0140a0e3
	mov      r0, r5                   ; 020E572C 0500a0e1
	mov      r1, r4                   ; 020E5730 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020E5734 0485ffeb
	mov      r0, r5                   ; 020E5738 0500a0e1
	mov      r1, r4                   ; 020E573C 0410a0e1
	bl       UiBackgroundFree         ; 020E5740 ed89ffeb
	mov      r0, r5                   ; 020E5744 0500a0e1
	mov      r1, r4                   ; 020E5748 0410a0e1
	bl       UiMsgSlotFree            ; 020E574C 768affeb
	pop      {r3, r4, r5, pc}         ; 020E5750 3880bde8


MenuSub_020E5754::
; General logic (not yet identified)
; arm at 0x020E5754, 0x138 bytes
; calls: SpeciesGetInfo, MsgGetStringBank7, CanvasDrawText, CanvasUpload, ObjDestroy, Thunk_020E639C, ObjCreateFromTemplate, ObjFlagsClear ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020E5754 f8412de9
	sub      sp, sp, #0x14            ; 020E5758 14d04de2
	mov      r6, r0                   ; 020E575C 0060a0e1
	ldr      r0, [r6, #0x8c]          ; 020E5760 8c0096e5
	mvn      r7, #0                   ; 020E5764 0070e0e3
	add      r0, r0, #0x200           ; 020E5768 020c80e2
	ldrsh    r5, [r0, #0x18]          ; 020E576C f851d0e1
	cmp      r5, r7                   ; 020E5770 070055e1
	addeq    sp, sp, #0x14            ; 020E5774 14d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 020E5778 f881bd08
	mov      r0, r5                   ; 020E577C 0500a0e1
	bl       SpeciesGetInfo           ; 020E5780 141cffeb
	movs     r4, r0                   ; 020E5784 0040b0e1
	addeq    sp, sp, #0x14            ; 020E5788 14d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 020E578C f881bd08
	ldr      r0, [r4, #4]             ; 020E5790 040094e5
	ldrsh    r0, [r0, #0xe]           ; 020E5794 fe00d0e1
	bl       MsgGetStringBank7        ; 020E5798 358300eb
	ldr      r2, [r6, #0x8c]          ; 020E579C 8c2096e5
	mov      r1, #0                   ; 020E57A0 0010a0e3
	ldr      r8, [r2]                 ; 020E57A4 008092e5
	mov      r2, r1                   ; 020E57A8 0120a0e1
	str      r7, [sp]                 ; 020E57AC 00708de5
	str      r0, [sp, #4]             ; 020E57B0 04008de5
	mov      r0, r8                   ; 020E57B4 0800a0e1
	mov      r3, r1                   ; 020E57B8 0130a0e1
	bl       CanvasDrawText           ; 020E57BC ae8efeeb
	mov      r0, r8                   ; 020E57C0 0800a0e1
	bl       CanvasUpload             ; 020E57C4 b68efeeb
	ldr      r0, [r4, #4]             ; 020E57C8 040094e5
	ldrsh    r0, [r0, #6]             ; 020E57CC f600d0e1
	cmp      r0, r7                   ; 020E57D0 070050e1
	addeq    sp, sp, #0x14            ; 020E57D4 14d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 020E57D8 f881bd08
	ldr      r0, [r6, #0x8c]          ; 020E57DC 8c0096e5
	ldr      r0, [r0, #0x34]          ; 020E57E0 340090e5
	bl       ObjDestroy               ; 020E57E4 6e7dfeeb
	mov      r0, #7                   ; 020E57E8 0700a0e3
	bl       Thunk_020E639C           ; 020E57EC ea0200eb
	ldr      r3, [r4, #4]             ; 020E57F0 043094e5
	ldr      r1, [r6, #0x20]          ; 020E57F4 201096e5
	ldr      r2, [r6, #0x30]          ; 020E57F8 302096e5
	lsl      r1, r1, #0x10            ; 020E57FC 0118a0e1
	lsl      r2, r2, #0x10            ; 020E5800 0228a0e1
	ldrsh    r3, [r3, #6]             ; 020E5804 f630d3e1
	asr      r1, r1, #0x10            ; 020E5808 4118a0e1
	asr      r2, r2, #0x10            ; 020E580C 4228a0e1
	bl       ObjCreateFromTemplate    ; 020E5810 154affeb
	ldr      r2, [r6, #0x8c]          ; 020E5814 8c2096e5
	mov      r1, #2                   ; 020E5818 0210a0e3
	str      r0, [r2, #0x34]          ; 020E581C 340082e5
	ldr      r0, [r6, #0x8c]          ; 020E5820 8c0096e5
	ldr      r0, [r0, #0x34]          ; 020E5824 340090e5
	bl       ObjFlagsClear            ; 020E5828 1f7efeeb
	add      r1, sp, #0x10            ; 020E582C 10108de2
	mov      r0, r5                   ; 020E5830 0500a0e1
	bl       Sub_020C8590             ; 020E5834 558bffeb
	cmp      r0, #0                   ; 020E5838 000050e3
	addne    sp, sp, #0x14            ; 020E583C 14d08d12
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 020E5840 f881bd18
	ldr      r0, [r6, #0x8c]          ; 020E5844 8c0096e5
	add      r1, sp, #8               ; 020E5848 08108de2
	ldr      r0, [r0, #0x34]          ; 020E584C 340090e5
	add      r2, sp, #0xc             ; 020E5850 0c208de2
	bl       ObjGetPosition           ; 020E5854 8e7dfeeb
	ldrsh    r1, [sp, #0x10]          ; 020E5858 f011dde1
	ldr      r3, [sp, #8]             ; 020E585C 08309de5
	ldrsh    r0, [sp, #0x12]          ; 020E5860 f201dde1
	ldr      r2, [sp, #0xc]           ; 020E5864 0c209de5
	add      r1, r3, r1               ; 020E5868 011083e0
	add      r2, r2, r0               ; 020E586C 002082e0
	str      r1, [sp, #8]             ; 020E5870 08108de5
	str      r2, [sp, #0xc]           ; 020E5874 0c208de5
	ldr      r0, [r6, #0x8c]          ; 020E5878 8c0096e5
	ldr      r0, [r0, #0x34]          ; 020E587C 340090e5
	bl       ObjSetPosition           ; 020E5880 777dfeeb
	add      sp, sp, #0x14            ; 020E5884 14d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020E5888 f881bde8


MenuSub_020E588C::
; Contains a loop
; arm at 0x020E588C, 0x51C bytes
; calls: PadGetPressed, PadGetRepeat, MenuSub_020E63E4, TouchFindRect, MenuSub_020E62F8, UiFadeOut, Sub_020BBA54, SoundEffectPlay ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 020E588C f8472de9
	sub      sp, sp, #0x14            ; 020E5890 14d04de2
	mov      r5, r0                   ; 020E5894 0050a0e1
	ldr      r1, [r5, #0x8c]          ; 020E5898 8c1095e5
	mov      r7, #1                   ; 020E589C 0170a0e3
	ldr      r0, [r1, #0x1d4]         ; 020E58A0 d40191e5
	mov      sb, #0                   ; 020E58A4 0090a0e3
	tst      r0, #0x10000000          ; 020E58A8 010210e3
	addne    sp, sp, #0x14            ; 020E58AC 14d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020E58B0 f887bd18
	add      r0, r1, #0x100           ; 020E58B4 010c81e2
	ldrsh    r4, [r0, #0xea]          ; 020E58B8 fa4ed0e1
	bl       PadGetPressed            ; 020E58BC bf52feeb
	mov      sl, r0                   ; 020E58C0 00a0a0e1
	bl       PadGetRepeat             ; 020E58C4 c952feeb
	mov      r8, r0                   ; 020E58C8 0080a0e1
	mov      r0, sb                   ; 020E58CC 0900a0e1
	bl       MenuSub_020E63E4         ; 020E58D0 c30200eb
	mov      r6, #5                   ; 020E58D4 0560a0e3
	mov      r1, r0                   ; 020E58D8 0010a0e1
	mov      r0, sb                   ; 020E58DC 0900a0e1
	mov      r2, r6                   ; 020E58E0 0620a0e1
	bl       TouchFindRect            ; 020E58E4 884cffeb
	mov      r0, sb                   ; 020E58E8 0900a0e1
	bl       MenuSub_020E63E4         ; 020E58EC bc0200eb
	mov      r1, r0                   ; 020E58F0 0010a0e1
	mov      r2, r6                   ; 020E58F4 0620a0e1
	mov      r0, r7                   ; 020E58F8 0700a0e1
	bl       TouchFindRect            ; 020E58FC 824cffeb
	tst      r8, #0x40                ; 020E5900 400018e3
	beq      .loc_020E5934            ; 020E5904 0a00000a
	ldr      r1, [r5, #0x8c]          ; 020E5908 8c1095e5
	add      r1, r1, #0x100           ; 020E590C 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020E5910 fa2ed1e1
	sub      r2, r2, #1               ; 020E5914 012042e2
	strh     r2, [r1, #0xea]          ; 020E5918 ba2ec1e1
	ldr      r1, [r5, #0x8c]          ; 020E591C 8c1095e5
	add      r1, r1, #0x100           ; 020E5920 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020E5924 fa2ed1e1
	cmp      r2, #0                   ; 020E5928 000052e3
	strhle   sb, [r1, #0xea]          ; 020E592C ba9ec1d1
	b        .loc_020E5968            ; 020E5930 0c0000ea
.loc_020E5934:
	tst      r8, #0x80                ; 020E5934 800018e3
	mov      r2, #3                   ; 020E5938 0320a0e3
	beq      .loc_020E5968            ; 020E593C 0900000a
	ldr      r1, [r5, #0x8c]          ; 020E5940 8c1095e5
	add      r1, r1, #0x100           ; 020E5944 011c81e2
	ldrsh    r3, [r1, #0xea]          ; 020E5948 fa3ed1e1
	add      r3, r3, #1               ; 020E594C 013083e2
	strh     r3, [r1, #0xea]          ; 020E5950 ba3ec1e1
	ldr      r1, [r5, #0x8c]          ; 020E5954 8c1095e5
	add      r1, r1, #0x100           ; 020E5958 011c81e2
	ldrsh    r3, [r1, #0xea]          ; 020E595C fa3ed1e1
	cmp      r3, #3                   ; 020E5960 030053e3
	strhge   r2, [r1, #0xea]          ; 020E5964 ba2ec1a1
.loc_020E5968:
	mov      r8, #0                   ; 020E5968 0080a0e3
	cmp      r0, #0                   ; 020E596C 000050e3
	mov      r6, #3                   ; 020E5970 0360a0e3
	mov      r1, r8                   ; 020E5974 0810a0e1
	blt      .loc_020E59A4            ; 020E5978 090000ba
	cmp      r0, #3                   ; 020E597C 030050e3
	bgt      .loc_020E59A4            ; 020E5980 070000ca
	ldr      r2, [r5, #0x8c]          ; 020E5984 8c2095e5
	add      r2, r2, #0x100           ; 020E5988 012c82e2
	strh     r0, [r2, #0xea]          ; 020E598C ba0ec2e1
	ldr      r2, [r5, #0x8c]          ; 020E5990 8c2095e5
	add      r2, r2, #0x100           ; 020E5994 012c82e2
	ldrsh    r2, [r2, #0xea]          ; 020E5998 fa2ed2e1
	cmp      r4, r2                   ; 020E599C 020054e1
	moveq    r1, #1                   ; 020E59A0 0110a003
.loc_020E59A4:
	tst      sl, #1                   ; 020E59A4 01001ae3
	bne      .loc_020E59B4            ; 020E59A8 0100001a
	cmp      r1, #1                   ; 020E59AC 010051e3
	bne      .loc_020E59BC            ; 020E59B0 0100001a
.loc_020E59B4:
	mov      sb, #2                   ; 020E59B4 0290a0e3
	b        .loc_020E59F0            ; 020E59B8 0c0000ea
.loc_020E59BC:
	tst      sl, #2                   ; 020E59BC 02001ae3
	bne      .loc_020E59CC            ; 020E59C0 0100001a
	cmp      r0, #4                   ; 020E59C4 040050e3
	bne      .loc_020E59D4            ; 020E59C8 0100001a
.loc_020E59CC:
	mov      sb, #1                   ; 020E59CC 0190a0e3
	b        .loc_020E59F0            ; 020E59D0 060000ea
.loc_020E59D4:
	tst      sl, #0x800               ; 020E59D4 020b1ae3
	movne    sb, #3                   ; 020E59D8 0390a013
	bne      .loc_020E59F0            ; 020E59DC 0300001a
	mov      r0, r5                   ; 020E59E0 0500a0e1
	bl       MenuSub_020E62F8         ; 020E59E4 430200eb
	cmp      r0, #1                   ; 020E59E8 010050e3
	moveq    sb, #3                   ; 020E59EC 0390a003
.loc_020E59F0:
	cmp      sb, #0                   ; 020E59F0 000059e3
	beq      .loc_020E5C88            ; 020E59F4 a300000a
	cmp      sb, #2                   ; 020E59F8 020059e3
	bne      .loc_020E5C00            ; 020E59FC 7f00001a
	ldr      r3, [r5, #0x8c]          ; 020E5A00 8c3095e5
	add      r0, r3, #0x100           ; 020E5A04 010c83e2
	ldrsh    r2, [r0, #0xea]          ; 020E5A08 fa2ed0e1
	cmp      r2, #0                   ; 020E5A0C 000052e3
	bne      .loc_020E5AA8            ; 020E5A10 2400001a
	add      r0, r3, #0x200           ; 020E5A14 020c83e2
	ldrsh    r0, [r0, #0x1a]          ; 020E5A18 fa01d0e1
	cmp      r0, r2                   ; 020E5A1C 020050e1
	beq      .loc_020E5A9C            ; 020E5A20 1d00000a
	ldr      r0, [r3, #0x1d4]         ; 020E5A24 d40193e5
	tst      r0, #0x800               ; 020E5A28 020b10e3
	beq      .loc_020E5A5C            ; 020E5A2C 0a00000a
	bl       UiFadeOut                ; 020E5A30 378affeb
	ldr      r0, [r5, #0x8c]          ; 020E5A34 8c0095e5
	mov      r1, #0x3b                ; 020E5A38 3b10a0e3
	str      r1, [r0, #0x1d8]         ; 020E5A3C d81180e5
	ldr      r0, [r5, #0x4c]          ; 020E5A40 4c0095e5
	strh     r8, [r0]                 ; 020E5A44 b080c0e1
	ldr      r1, [r5, #0x40]          ; 020E5A48 401095e5
	ldrh     r0, [r1]                 ; 020E5A4C b000d1e1
	orr      r0, r0, #0x80            ; 020E5A50 800080e3
	strh     r0, [r1]                 ; 020E5A54 b000c1e1
	b        .loc_020E5A90            ; 020E5A58 0c0000ea
.loc_020E5A5C:
	mov      r1, #0xc                 ; 020E5A5C 0c10a0e3
	add      r0, sp, #4               ; 020E5A60 04008de2
	strh     r8, [sp, #0xc]           ; 020E5A64 bc80cde1
	str      r1, [sp, #4]             ; 020E5A68 04108de5
	sub      r7, sp, #0xc             ; 020E5A6C 0c704de2
	ldm      r0, {r0, r1, r2, r3}     ; 020E5A70 0f0090e8
	stm      r7, {r0, r1, r2, r3}     ; 020E5A74 0f0087e8
	ldr      r0, [r5, #0x1c]          ; 020E5A78 1c0095e5
	ldm      r7, {r1, r2, r3}         ; 020E5A7C 0e0097e8
	rsb      r0, r0, #1               ; 020E5A80 010060e2
	lsl      r0, r0, #0x10            ; 020E5A84 0008a0e1
	asr      r0, r0, #0x10            ; 020E5A88 4008a0e1
	bl       Sub_020BBA54             ; 020E5A8C f057ffeb
.loc_020E5A90:
	ldr      r0, [r5, #0x8c]          ; 020E5A90 8c0095e5
	add      r0, r0, #0x200           ; 020E5A94 020c80e2
	strh     r8, [r0, #0x1a]          ; 020E5A98 ba81c0e1
.loc_020E5A9C:
	mov      r0, #1                   ; 020E5A9C 0100a0e3
.loc_020E5AA0:
	bl       SoundEffectPlay          ; 020E5AA0 cb99feeb
	b        .loc_020E5C88            ; 020E5AA4 770000ea
.loc_020E5AA8:
	cmp      r2, #1                   ; 020E5AA8 010052e3
	bne      .loc_020E5B50            ; 020E5AAC 2700001a
	ldr      r1, [r3, #0x1d4]         ; 020E5AB0 d41193e5
	tst      r1, #2                   ; 020E5AB4 020011e3
	bne      .loc_020E5B44            ; 020E5AB8 2100001a
	add      r0, r3, #0x200           ; 020E5ABC 020c83e2
	ldrsh    r0, [r0, #0x1a]          ; 020E5AC0 fa01d0e1
	cmp      r0, r2                   ; 020E5AC4 020050e1
	beq      .loc_020E5B40            ; 020E5AC8 1c00000a
	tst      r1, #0x800               ; 020E5ACC 020b11e3
	beq      .loc_020E5B00            ; 020E5AD0 0a00000a
	bl       UiFadeOut                ; 020E5AD4 0e8affeb
	ldr      r0, [r5, #0x8c]          ; 020E5AD8 8c0095e5
	mov      r1, #0x3b                ; 020E5ADC 3b10a0e3
	str      r1, [r0, #0x1d8]         ; 020E5AE0 d81180e5
	ldr      r0, [r5, #0x4c]          ; 020E5AE4 4c0095e5
	strh     r7, [r0]                 ; 020E5AE8 b070c0e1
	ldr      r1, [r5, #0x40]          ; 020E5AEC 401095e5
	ldrh     r0, [r1]                 ; 020E5AF0 b000d1e1
	orr      r0, r0, #0x80            ; 020E5AF4 800080e3
	strh     r0, [r1]                 ; 020E5AF8 b000c1e1
	b        .loc_020E5B34            ; 020E5AFC 0c0000ea
.loc_020E5B00:
	mov      r1, #0xc                 ; 020E5B00 0c10a0e3
	add      r0, sp, #4               ; 020E5B04 04008de2
	strh     r7, [sp, #0xc]           ; 020E5B08 bc70cde1
	str      r1, [sp, #4]             ; 020E5B0C 04108de5
	sub      r8, sp, #0xc             ; 020E5B10 0c804de2
	ldm      r0, {r0, r1, r2, r3}     ; 020E5B14 0f0090e8
	stm      r8, {r0, r1, r2, r3}     ; 020E5B18 0f0088e8
	ldr      r0, [r5, #0x1c]          ; 020E5B1C 1c0095e5
	ldm      r8, {r1, r2, r3}         ; 020E5B20 0e0098e8
	rsb      r0, r0, #1               ; 020E5B24 010060e2
	lsl      r0, r0, #0x10            ; 020E5B28 0008a0e1
	asr      r0, r0, #0x10            ; 020E5B2C 4008a0e1
	bl       Sub_020BBA54             ; 020E5B30 c757ffeb
.loc_020E5B34:
	ldr      r0, [r5, #0x8c]          ; 020E5B34 8c0095e5
	add      r0, r0, #0x200           ; 020E5B38 020c80e2
	strh     r7, [r0, #0x1a]          ; 020E5B3C ba71c0e1
.loc_020E5B40:
	b        .loc_020E5A9C            ; 020E5B40 d5ffffea
.loc_020E5B44:
	mov      r0, #3                   ; 020E5B44 0300a0e3
	bl       MenuSub_020B8F60         ; 020E5B48 044dffeb
	b        .loc_020E5C88            ; 020E5B4C 4d0000ea
.loc_020E5B50:
	cmp      r2, #2                   ; 020E5B50 020052e3
	bne      .loc_020E5BB8            ; 020E5B54 1700001a
	add      r0, r3, #0x200           ; 020E5B58 020c83e2
	ldrsh    r0, [r0, #0x18]          ; 020E5B5C f801d0e1
	bl       MenuSub_020C8844         ; 020E5B60 378bffeb
	cmn      r0, #1                   ; 020E5B64 010070e3
	beq      .loc_020E5BB4            ; 020E5B68 1100000a
	ldr      r0, [r5, #0x8c]          ; 020E5B6C 8c0095e5
	ldr      r0, [r0, #0x1d4]         ; 020E5B70 d40190e5
	tst      r0, #0x4000              ; 020E5B74 010910e3
	bne      .loc_020E5BB4            ; 020E5B78 0d00001a
	tst      r0, #0x800               ; 020E5B7C 020b10e3
	bne      .loc_020E5BB0            ; 020E5B80 0a00001a
	bl       UiFadeOut                ; 020E5B84 e289ffeb
	ldr      r0, [r5, #0x8c]          ; 020E5B88 8c0095e5
	mov      r1, #0x45                ; 020E5B8C 4510a0e3
	str      r1, [r0, #0x1d8]         ; 020E5B90 d81180e5
	ldr      r0, [r5, #0x4c]          ; 020E5B94 4c0095e5
	mov      r1, #2                   ; 020E5B98 0210a0e3
	strh     r1, [r0]                 ; 020E5B9C b010c0e1
	ldr      r1, [r5, #0x40]          ; 020E5BA0 401095e5
	ldrh     r0, [r1]                 ; 020E5BA4 b000d1e1
	orr      r0, r0, #0x80            ; 020E5BA8 800080e3
	strh     r0, [r1]                 ; 020E5BAC b000c1e1
.loc_020E5BB0:
	b        .loc_020E5A9C            ; 020E5BB0 b9ffffea
.loc_020E5BB4:
	b        .loc_020E5B44            ; 020E5BB4 e2ffffea
.loc_020E5BB8:
	cmp      r2, #3                   ; 020E5BB8 030052e3
	bne      .loc_020E5C88            ; 020E5BBC 3100001a
	bl       UiFadeOut                ; 020E5BC0 d389ffeb
	ldr      r0, [r5, #0x8c]          ; 020E5BC4 8c0095e5
	mov      r1, #5                   ; 020E5BC8 0510a0e3
	str      r1, [r0, #0x1d8]         ; 020E5BCC d81180e5
	ldr      r0, [r5, #0x1c]          ; 020E5BD0 1c0095e5
	mov      r1, #0                   ; 020E5BD4 0010a0e3
	lsl      r0, r0, #0x10            ; 020E5BD8 0008a0e1
	asr      r0, r0, #0x10            ; 020E5BDC 4008a0e1
	bl       MenuSub_020C7F3C         ; 020E5BE0 d588ffeb
	ldr      r0, [r5, #0x1c]          ; 020E5BE4 1c0095e5
	mov      r1, r7                   ; 020E5BE8 0710a0e1
	lsl      r0, r0, #0x10            ; 020E5BEC 0008a0e1
	asr      r0, r0, #0x10            ; 020E5BF0 4008a0e1
	bl       MenuSub_020C7F3C         ; 020E5BF4 d088ffeb
	mov      r0, r7                   ; 020E5BF8 0700a0e1
	b        .loc_020E5AA0            ; 020E5BFC a7ffffea
.loc_020E5C00:
	cmp      sb, #1                   ; 020E5C00 010059e3
	bne      .loc_020E5C74            ; 020E5C04 1a00001a
	ldr      r0, [r5, #0x8c]          ; 020E5C08 8c0095e5
	ldr      r0, [r0, #0x1d4]         ; 020E5C0C d40190e5
	tst      r0, #0x400               ; 020E5C10 010b10e3
	beq      .loc_020E5C4C            ; 020E5C14 0c00000a
	bl       UiFadeIn                 ; 020E5C18 c389ffeb
	ldr      r0, [r5, #0x8c]          ; 020E5C1C 8c0095e5
	mvn      r1, #0                   ; 020E5C20 0010e0e3
	str      r1, [r0, #0x1d8]         ; 020E5C24 d81180e5
	mov      r0, #2                   ; 020E5C28 0200a0e3
	bl       SoundEffectPlay          ; 020E5C2C 6899feeb
	ldr      r0, [r5, #0x40]          ; 020E5C30 400095e5
	ldrh     r0, [r0]                 ; 020E5C34 b000d0e1
	tst      r0, #8                   ; 020E5C38 080010e3
	bne      .loc_020E5C88            ; 020E5C3C 1100001a
	mov      r0, #4                   ; 020E5C40 0400a0e3
	bl       MusicStop                ; 020E5C44 2199feeb
	b        .loc_020E5C88            ; 020E5C48 0e0000ea
.loc_020E5C4C:
	bl       UiFadeOut                ; 020E5C4C b089ffeb
	ldr      r0, [r5, #0x8c]          ; 020E5C50 8c0095e5
	mov      r1, #0x35                ; 020E5C54 3510a0e3
	str      r1, [r0, #0x1d8]         ; 020E5C58 d81180e5
	ldr      r2, [r5, #0x40]          ; 020E5C5C 402095e5
	mov      r0, #2                   ; 020E5C60 0200a0e3
	ldrh     r1, [r2]                 ; 020E5C64 b010d2e1
	orr      r1, r1, #0x200           ; 020E5C68 021c81e3
	strh     r1, [r2]                 ; 020E5C6C b010c2e1
	b        .loc_020E5AA0            ; 020E5C70 8affffea
.loc_020E5C74:
	cmp      sb, #3                   ; 020E5C74 030059e3
	ldreq    r1, [r5, #0x8c]          ; 020E5C78 8c109505
	ldreq    r0, [r1, #0x1d4]         ; 020E5C7C d4019105
	orreq    r0, r0, #4               ; 020E5C80 04008003
	streq    r0, [r1, #0x1d4]         ; 020E5C84 d4018105
.loc_020E5C88:
	ldr      r2, [r5, #0x8c]          ; 020E5C88 8c2095e5
	add      r0, r2, #0x100           ; 020E5C8C 010c82e2
	ldrsh    r1, [r0, #0xea]          ; 020E5C90 fa1ed0e1
	cmp      r4, r1                   ; 020E5C94 010054e1
	bne      .loc_020E5CA8            ; 020E5C98 0200001a
	ldr      r0, [r2, #0x1d4]         ; 020E5C9C d40192e5
	tst      r0, #1                   ; 020E5CA0 010010e3
	beq      .loc_020E5CE4            ; 020E5CA4 0e00000a
.loc_020E5CA8:
	lsl      r1, r1, #4               ; 020E5CA8 0112a0e1
	ldr      r0, [r2, #0x2c]          ; 020E5CAC 2c0092e5
	add      r2, r1, #0x48            ; 020E5CB0 482081e2
	mov      r1, #0x10                ; 020E5CB4 1010a0e3
	bl       ObjSetPosition           ; 020E5CB8 697cfeeb
	ldr      r0, [r5, #0x8c]          ; 020E5CBC 8c0095e5
	ldr      r0, [r0, #0x1d4]         ; 020E5CC0 d40190e5
	tst      r0, #1                   ; 020E5CC4 010010e3
	bne      .loc_020E5CD4            ; 020E5CC8 0100001a
	mov      r0, #0                   ; 020E5CCC 0000a0e3
	bl       SoundEffectPlay          ; 020E5CD0 3f99feeb
.loc_020E5CD4:
	ldr      r1, [r5, #0x8c]          ; 020E5CD4 8c1095e5
	ldr      r0, [r1, #0x1d4]         ; 020E5CD8 d40191e5
	bic      r0, r0, #1               ; 020E5CDC 0100c0e3
	str      r0, [r1, #0x1d4]         ; 020E5CE0 d40181e5
.loc_020E5CE4:
	ldr      r1, [r5, #0x8c]          ; 020E5CE4 8c1095e5
	ldr      r0, [r1, #0x1d4]         ; 020E5CE8 d40191e5
	tst      r0, #0x800               ; 020E5CEC 020b10e3
	beq      .loc_020E5D40            ; 020E5CF0 1200000a
	tst      r0, #0x1000              ; 020E5CF4 010a10e3
	bne      .loc_020E5D40            ; 020E5CF8 1000001a
	add      r0, r1, #0x200           ; 020E5CFC 020c81e2
	ldrsh    r0, [r0, #0x18]          ; 020E5D00 f801d0e1
	str      r6, [sp, #4]             ; 020E5D04 04608de5
	bl       MenuSub_020C8844         ; 020E5D08 cd8affeb
	add      r1, sp, #4               ; 020E5D0C 04108de2
	strh     r0, [sp, #0xc]           ; 020E5D10 bc00cde1
	sub      r4, sp, #0xc             ; 020E5D14 0c404de2
	ldm      r1, {r0, r1, r2, r3}     ; 020E5D18 0f0091e8
	stm      r4, {r0, r1, r2, r3}     ; 020E5D1C 0f0084e8
	ldr      r0, [r5, #0x1c]          ; 020E5D20 1c0095e5
	ldm      r4, {r1, r2, r3}         ; 020E5D24 0e0094e8
	rsb      r0, r0, #1               ; 020E5D28 010060e2
	bl       Sub_020BBA54             ; 020E5D2C 4857ffeb
	ldr      r1, [r5, #0x8c]          ; 020E5D30 8c1095e5
	ldr      r0, [r1, #0x1d4]         ; 020E5D34 d40191e5
	orr      r0, r0, #0x1000          ; 020E5D38 010a80e3
	str      r0, [r1, #0x1d4]         ; 020E5D3C d40181e5
.loc_020E5D40:
	ldr      r1, [r5, #0x8c]          ; 020E5D40 8c1095e5
	ldr      r0, [r1, #0x1d4]         ; 020E5D44 d40191e5
	tst      r0, #0x8000              ; 020E5D48 020910e3
	addeq    sp, sp, #0x14            ; 020E5D4C 14d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020E5D50 f887bd08
	add      r0, r1, #0x200           ; 020E5D54 020c81e2
	ldrsh    r1, [r0, #0x1a]          ; 020E5D58 fa11d0e1
	mov      r2, #0xc                 ; 020E5D5C 0c20a0e3
	add      r0, sp, #4               ; 020E5D60 04008de2
	sub      r4, sp, #0xc             ; 020E5D64 0c404de2
	str      r2, [sp, #4]             ; 020E5D68 04208de5
	strh     r1, [sp, #0xc]           ; 020E5D6C bc10cde1
	ldm      r0, {r0, r1, r2, r3}     ; 020E5D70 0f0090e8
	stm      r4, {r0, r1, r2, r3}     ; 020E5D74 0f0084e8
	ldr      r0, [r5, #0x1c]          ; 020E5D78 1c0095e5
	ldm      r4, {r1, r2, r3}         ; 020E5D7C 0e0094e8
	rsb      r0, r0, #1               ; 020E5D80 010060e2
	lsl      r0, r0, #0x10            ; 020E5D84 0008a0e1
	asr      r0, r0, #0x10            ; 020E5D88 4008a0e1
	bl       Sub_020BBA54             ; 020E5D8C 3057ffeb
	ldr      r1, [r5, #0x8c]          ; 020E5D90 8c1095e5
	ldr      r0, [r1, #0x1d4]         ; 020E5D94 d40191e5
	bic      r0, r0, #0x8000          ; 020E5D98 0209c0e3
	str      r0, [r1, #0x1d4]         ; 020E5D9C d40181e5
	add      sp, sp, #0x14            ; 020E5DA0 14d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020E5DA4 f887bde8


MenuSub_020E5DA8::
; Contains a loop
; arm at 0x020E5DA8, 0x45C bytes
; calls: PadGetPressed, PadGetRepeat, MenuSub_020E63E4, TouchFindRect, MenuSub_020E62F8, UiFadeOut, Sub_020BBA54, SoundEffectPlay ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 020E5DA8 f8472de9
	sub      sp, sp, #0x14            ; 020E5DAC 14d04de2
	mov      sb, r0                   ; 020E5DB0 0090a0e1
	ldr      r1, [sb, #0x8c]          ; 020E5DB4 8c1099e5
	mov      r4, #1                   ; 020E5DB8 0140a0e3
	ldr      r0, [r1, #0x1d4]         ; 020E5DBC d40191e5
	mov      r6, #0                   ; 020E5DC0 0060a0e3
	tst      r0, #0x10000000          ; 020E5DC4 010210e3
	addne    sp, sp, #0x14            ; 020E5DC8 14d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020E5DCC f887bd18
	add      r0, r1, #0x100           ; 020E5DD0 010c81e2
	ldrsh    r8, [r0, #0xea]          ; 020E5DD4 fa8ed0e1
	bl       PadGetPressed            ; 020E5DD8 7851feeb
	mov      r7, r0                   ; 020E5DDC 0070a0e1
	bl       PadGetRepeat             ; 020E5DE0 8251feeb
	mov      sl, r0                   ; 020E5DE4 00a0a0e1
	mov      r0, r6                   ; 020E5DE8 0600a0e1
	bl       MenuSub_020E63E4         ; 020E5DEC 7c0100eb
	mov      r5, #5                   ; 020E5DF0 0550a0e3
	mov      r1, r0                   ; 020E5DF4 0010a0e1
	mov      r0, r6                   ; 020E5DF8 0600a0e1
	mov      r2, r5                   ; 020E5DFC 0520a0e1
	bl       TouchFindRect            ; 020E5E00 414bffeb
	mov      r0, r6                   ; 020E5E04 0600a0e1
	bl       MenuSub_020E63E4         ; 020E5E08 750100eb
	mov      r1, r0                   ; 020E5E0C 0010a0e1
	mov      r2, r5                   ; 020E5E10 0520a0e1
	mov      r0, r4                   ; 020E5E14 0400a0e1
	bl       TouchFindRect            ; 020E5E18 3b4bffeb
	tst      sl, #0x40                ; 020E5E1C 40001ae3
	beq      .loc_020E5E50            ; 020E5E20 0a00000a
	ldr      r1, [sb, #0x8c]          ; 020E5E24 8c1099e5
	add      r1, r1, #0x100           ; 020E5E28 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020E5E2C fa2ed1e1
	sub      r2, r2, #1               ; 020E5E30 012042e2
	strh     r2, [r1, #0xea]          ; 020E5E34 ba2ec1e1
	ldr      r1, [sb, #0x8c]          ; 020E5E38 8c1099e5
	add      r1, r1, #0x100           ; 020E5E3C 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020E5E40 fa2ed1e1
	cmp      r2, #0                   ; 020E5E44 000052e3
	strhle   r6, [r1, #0xea]          ; 020E5E48 ba6ec1d1
	b        .loc_020E5E84            ; 020E5E4C 0c0000ea
.loc_020E5E50:
	tst      sl, #0x80                ; 020E5E50 80001ae3
	beq      .loc_020E5E84            ; 020E5E54 0a00000a
	ldr      r1, [sb, #0x8c]          ; 020E5E58 8c1099e5
	add      r1, r1, #0x100           ; 020E5E5C 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020E5E60 fa2ed1e1
	add      r2, r2, #1               ; 020E5E64 012082e2
	strh     r2, [r1, #0xea]          ; 020E5E68 ba2ec1e1
	ldr      r1, [sb, #0x8c]          ; 020E5E6C 8c1099e5
	add      r1, r1, #0x100           ; 020E5E70 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020E5E74 fa2ed1e1
	cmp      r2, #2                   ; 020E5E78 020052e3
	movge    r2, #2                   ; 020E5E7C 0220a0a3
	strhge   r2, [r1, #0xea]          ; 020E5E80 ba2ec1a1
.loc_020E5E84:
	mov      r5, #0                   ; 020E5E84 0050a0e3
	cmp      r0, #0                   ; 020E5E88 000050e3
	mov      r2, r5                   ; 020E5E8C 0520a0e1
	blt      .loc_020E5EBC            ; 020E5E90 090000ba
	cmp      r0, #2                   ; 020E5E94 020050e3
	bgt      .loc_020E5EBC            ; 020E5E98 070000ca
	ldr      r1, [sb, #0x8c]          ; 020E5E9C 8c1099e5
	add      r1, r1, #0x100           ; 020E5EA0 011c81e2
	strh     r0, [r1, #0xea]          ; 020E5EA4 ba0ec1e1
	ldr      r1, [sb, #0x8c]          ; 020E5EA8 8c1099e5
	add      r1, r1, #0x100           ; 020E5EAC 011c81e2
	ldrsh    r1, [r1, #0xea]          ; 020E5EB0 fa1ed1e1
	cmp      r8, r1                   ; 020E5EB4 010058e1
	moveq    r2, #1                   ; 020E5EB8 0120a003
.loc_020E5EBC:
	tst      r7, #1                   ; 020E5EBC 010017e3
	bne      .loc_020E5ECC            ; 020E5EC0 0100001a
	cmp      r2, #1                   ; 020E5EC4 010052e3
	bne      .loc_020E5ED4            ; 020E5EC8 0100001a
.loc_020E5ECC:
	mov      r6, #2                   ; 020E5ECC 0260a0e3
	b        .loc_020E5F08            ; 020E5ED0 0c0000ea
.loc_020E5ED4:
	tst      r7, #2                   ; 020E5ED4 020017e3
	bne      .loc_020E5EE4            ; 020E5ED8 0100001a
	cmp      r0, #4                   ; 020E5EDC 040050e3
	bne      .loc_020E5EEC            ; 020E5EE0 0100001a
.loc_020E5EE4:
	mov      r6, #1                   ; 020E5EE4 0160a0e3
	b        .loc_020E5F08            ; 020E5EE8 060000ea
.loc_020E5EEC:
	tst      r7, #0x800               ; 020E5EEC 020b17e3
	movne    r6, #3                   ; 020E5EF0 0360a013
	bne      .loc_020E5F08            ; 020E5EF4 0300001a
	mov      r0, sb                   ; 020E5EF8 0900a0e1
	bl       MenuSub_020E62F8         ; 020E5EFC fd0000eb
	cmp      r0, #1                   ; 020E5F00 010050e3
	moveq    r6, #3                   ; 020E5F04 0360a003
.loc_020E5F08:
	cmp      r6, #0                   ; 020E5F08 000056e3
	beq      .loc_020E6138            ; 020E5F0C 8900000a
	cmp      r6, #2                   ; 020E5F10 020056e3
	bne      .loc_020E60B0            ; 020E5F14 6500001a
	ldr      r3, [sb, #0x8c]          ; 020E5F18 8c3099e5
	add      r0, r3, #0x100           ; 020E5F1C 010c83e2
	ldrsh    r2, [r0, #0xea]          ; 020E5F20 fa2ed0e1
	cmp      r2, #0                   ; 020E5F24 000052e3
	bne      .loc_020E5FC0            ; 020E5F28 2400001a
	add      r0, r3, #0x200           ; 020E5F2C 020c83e2
	ldrsh    r0, [r0, #0x1a]          ; 020E5F30 fa01d0e1
	cmp      r0, r2                   ; 020E5F34 020050e1
	beq      .loc_020E5FB4            ; 020E5F38 1d00000a
	ldr      r0, [r3, #0x1d4]         ; 020E5F3C d40193e5
	tst      r0, #0x800               ; 020E5F40 020b10e3
	beq      .loc_020E5F74            ; 020E5F44 0a00000a
	bl       UiFadeOut                ; 020E5F48 f188ffeb
	ldr      r0, [sb, #0x8c]          ; 020E5F4C 8c0099e5
	mov      r1, #0x3b                ; 020E5F50 3b10a0e3
	str      r1, [r0, #0x1d8]         ; 020E5F54 d81180e5
	ldr      r0, [sb, #0x4c]          ; 020E5F58 4c0099e5
	strh     r5, [r0]                 ; 020E5F5C b050c0e1
	ldr      r1, [sb, #0x40]          ; 020E5F60 401099e5
	ldrh     r0, [r1]                 ; 020E5F64 b000d1e1
	orr      r0, r0, #0x80            ; 020E5F68 800080e3
	strh     r0, [r1]                 ; 020E5F6C b000c1e1
	b        .loc_020E5FA8            ; 020E5F70 0c0000ea
.loc_020E5F74:
	mov      r1, #0xc                 ; 020E5F74 0c10a0e3
	add      r0, sp, #4               ; 020E5F78 04008de2
	strh     r5, [sp, #0xc]           ; 020E5F7C bc50cde1
	str      r1, [sp, #4]             ; 020E5F80 04108de5
	sub      r4, sp, #0xc             ; 020E5F84 0c404de2
	ldm      r0, {r0, r1, r2, r3}     ; 020E5F88 0f0090e8
	stm      r4, {r0, r1, r2, r3}     ; 020E5F8C 0f0084e8
	ldr      r0, [sb, #0x1c]          ; 020E5F90 1c0099e5
	ldm      r4, {r1, r2, r3}         ; 020E5F94 0e0094e8
	rsb      r0, r0, #1               ; 020E5F98 010060e2
	lsl      r0, r0, #0x10            ; 020E5F9C 0008a0e1
	asr      r0, r0, #0x10            ; 020E5FA0 4008a0e1
	bl       Sub_020BBA54             ; 020E5FA4 aa56ffeb
.loc_020E5FA8:
	ldr      r0, [sb, #0x8c]          ; 020E5FA8 8c0099e5
	add      r0, r0, #0x200           ; 020E5FAC 020c80e2
	strh     r5, [r0, #0x1a]          ; 020E5FB0 ba51c0e1
.loc_020E5FB4:
	mov      r0, #1                   ; 020E5FB4 0100a0e3
.loc_020E5FB8:
	bl       SoundEffectPlay          ; 020E5FB8 8598feeb
	b        .loc_020E6138            ; 020E5FBC 5d0000ea
.loc_020E5FC0:
	cmp      r2, #1                   ; 020E5FC0 010052e3
	bne      .loc_020E6068            ; 020E5FC4 2700001a
	ldr      r1, [r3, #0x1d4]         ; 020E5FC8 d41193e5
	tst      r1, #2                   ; 020E5FCC 020011e3
	bne      .loc_020E605C            ; 020E5FD0 2100001a
	add      r0, r3, #0x200           ; 020E5FD4 020c83e2
	ldrsh    r0, [r0, #0x1a]          ; 020E5FD8 fa01d0e1
	cmp      r0, r2                   ; 020E5FDC 020050e1
	beq      .loc_020E6058            ; 020E5FE0 1c00000a
	tst      r1, #0x800               ; 020E5FE4 020b11e3
	beq      .loc_020E6018            ; 020E5FE8 0a00000a
	bl       UiFadeOut                ; 020E5FEC c888ffeb
	ldr      r0, [sb, #0x8c]          ; 020E5FF0 8c0099e5
	mov      r1, #0x3b                ; 020E5FF4 3b10a0e3
	str      r1, [r0, #0x1d8]         ; 020E5FF8 d81180e5
	ldr      r0, [sb, #0x4c]          ; 020E5FFC 4c0099e5
	strh     r4, [r0]                 ; 020E6000 b040c0e1
	ldr      r1, [sb, #0x40]          ; 020E6004 401099e5
	ldrh     r0, [r1]                 ; 020E6008 b000d1e1
	orr      r0, r0, #0x80            ; 020E600C 800080e3
	strh     r0, [r1]                 ; 020E6010 b000c1e1
	b        .loc_020E604C            ; 020E6014 0c0000ea
.loc_020E6018:
	mov      r1, #0xc                 ; 020E6018 0c10a0e3
	add      r0, sp, #4               ; 020E601C 04008de2
	strh     r4, [sp, #0xc]           ; 020E6020 bc40cde1
	str      r1, [sp, #4]             ; 020E6024 04108de5
	sub      r5, sp, #0xc             ; 020E6028 0c504de2
	ldm      r0, {r0, r1, r2, r3}     ; 020E602C 0f0090e8
	stm      r5, {r0, r1, r2, r3}     ; 020E6030 0f0085e8
	ldr      r0, [sb, #0x1c]          ; 020E6034 1c0099e5
	ldm      r5, {r1, r2, r3}         ; 020E6038 0e0095e8
	rsb      r0, r0, #1               ; 020E603C 010060e2
	lsl      r0, r0, #0x10            ; 020E6040 0008a0e1
	asr      r0, r0, #0x10            ; 020E6044 4008a0e1
	bl       Sub_020BBA54             ; 020E6048 8156ffeb
.loc_020E604C:
	ldr      r0, [sb, #0x8c]          ; 020E604C 8c0099e5
	add      r0, r0, #0x200           ; 020E6050 020c80e2
	strh     r4, [r0, #0x1a]          ; 020E6054 ba41c0e1
.loc_020E6058:
	b        .loc_020E5FB4            ; 020E6058 d5ffffea
.loc_020E605C:
	mov      r0, #3                   ; 020E605C 0300a0e3
	bl       MenuSub_020B8F60         ; 020E6060 be4bffeb
	b        .loc_020E6138            ; 020E6064 330000ea
.loc_020E6068:
	cmp      r2, #2                   ; 020E6068 020052e3
	bne      .loc_020E6138            ; 020E606C 3100001a
	bl       UiFadeOut                ; 020E6070 a788ffeb
	ldr      r0, [sb, #0x8c]          ; 020E6074 8c0099e5
	mov      r1, #5                   ; 020E6078 0510a0e3
	str      r1, [r0, #0x1d8]         ; 020E607C d81180e5
	ldr      r0, [sb, #0x1c]          ; 020E6080 1c0099e5
	mov      r1, #0                   ; 020E6084 0010a0e3
	lsl      r0, r0, #0x10            ; 020E6088 0008a0e1
	asr      r0, r0, #0x10            ; 020E608C 4008a0e1
	bl       MenuSub_020C7F3C         ; 020E6090 a987ffeb
	ldr      r0, [sb, #0x1c]          ; 020E6094 1c0099e5
	mov      r1, r4                   ; 020E6098 0410a0e1
	lsl      r0, r0, #0x10            ; 020E609C 0008a0e1
	asr      r0, r0, #0x10            ; 020E60A0 4008a0e1
	bl       MenuSub_020C7F3C         ; 020E60A4 a487ffeb
	mov      r0, r4                   ; 020E60A8 0400a0e1
	b        .loc_020E5FB8            ; 020E60AC c1ffffea
.loc_020E60B0:
	cmp      r6, #1                   ; 020E60B0 010056e3
	bne      .loc_020E6124            ; 020E60B4 1a00001a
	ldr      r0, [sb, #0x8c]          ; 020E60B8 8c0099e5
	ldr      r0, [r0, #0x1d4]         ; 020E60BC d40190e5
	tst      r0, #0x400               ; 020E60C0 010b10e3
	beq      .loc_020E60FC            ; 020E60C4 0c00000a
	bl       UiFadeIn                 ; 020E60C8 9788ffeb
	ldr      r0, [sb, #0x8c]          ; 020E60CC 8c0099e5
	mvn      r1, #0                   ; 020E60D0 0010e0e3
	str      r1, [r0, #0x1d8]         ; 020E60D4 d81180e5
	mov      r0, #2                   ; 020E60D8 0200a0e3
	bl       SoundEffectPlay          ; 020E60DC 3c98feeb
	ldr      r0, [sb, #0x40]          ; 020E60E0 400099e5
	ldrh     r0, [r0]                 ; 020E60E4 b000d0e1
	tst      r0, #8                   ; 020E60E8 080010e3
	bne      .loc_020E6138            ; 020E60EC 1100001a
	mov      r0, #4                   ; 020E60F0 0400a0e3
	bl       MusicStop                ; 020E60F4 f597feeb
	b        .loc_020E6138            ; 020E60F8 0e0000ea
.loc_020E60FC:
	bl       UiFadeOut                ; 020E60FC 8488ffeb
	ldr      r0, [sb, #0x8c]          ; 020E6100 8c0099e5
	mov      r1, #0x35                ; 020E6104 3510a0e3
	str      r1, [r0, #0x1d8]         ; 020E6108 d81180e5
	ldr      r2, [sb, #0x40]          ; 020E610C 402099e5
	mov      r0, #2                   ; 020E6110 0200a0e3
	ldrh     r1, [r2]                 ; 020E6114 b010d2e1
	orr      r1, r1, #0x200           ; 020E6118 021c81e3
	strh     r1, [r2]                 ; 020E611C b010c2e1
	b        .loc_020E5FB8            ; 020E6120 a4ffffea
.loc_020E6124:
	cmp      r6, #3                   ; 020E6124 030056e3
	ldreq    r1, [sb, #0x8c]          ; 020E6128 8c109905
	ldreq    r0, [r1, #0x1d4]         ; 020E612C d4019105
	orreq    r0, r0, #4               ; 020E6130 04008003
	streq    r0, [r1, #0x1d4]         ; 020E6134 d4018105
.loc_020E6138:
	ldr      r2, [sb, #0x8c]          ; 020E6138 8c2099e5
	add      r0, r2, #0x100           ; 020E613C 010c82e2
	ldrsh    r1, [r0, #0xea]          ; 020E6140 fa1ed0e1
	cmp      r8, r1                   ; 020E6144 010058e1
	bne      .loc_020E6158            ; 020E6148 0200001a
	ldr      r0, [r2, #0x1d4]         ; 020E614C d40192e5
	tst      r0, #1                   ; 020E6150 010010e3
	beq      .loc_020E6194            ; 020E6154 0e00000a
.loc_020E6158:
	lsl      r1, r1, #4               ; 020E6158 0112a0e1
	ldr      r0, [r2, #0x2c]          ; 020E615C 2c0092e5
	add      r2, r1, #0x48            ; 020E6160 482081e2
	mov      r1, #0x10                ; 020E6164 1010a0e3
	bl       ObjSetPosition           ; 020E6168 3d7bfeeb
	ldr      r0, [sb, #0x8c]          ; 020E616C 8c0099e5
	ldr      r0, [r0, #0x1d4]         ; 020E6170 d40190e5
	tst      r0, #1                   ; 020E6174 010010e3
	bne      .loc_020E6184            ; 020E6178 0100001a
	mov      r0, #0                   ; 020E617C 0000a0e3
	bl       SoundEffectPlay          ; 020E6180 1398feeb
.loc_020E6184:
	ldr      r1, [sb, #0x8c]          ; 020E6184 8c1099e5
	ldr      r0, [r1, #0x1d4]         ; 020E6188 d40191e5
	bic      r0, r0, #1               ; 020E618C 0100c0e3
	str      r0, [r1, #0x1d4]         ; 020E6190 d40181e5
.loc_020E6194:
	ldr      r1, [sb, #0x8c]          ; 020E6194 8c1099e5
	ldr      r0, [r1, #0x1d4]         ; 020E6198 d40191e5
	tst      r0, #0x800               ; 020E619C 020b10e3
	addeq    sp, sp, #0x14            ; 020E61A0 14d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020E61A4 f887bd08
	tst      r0, #0x1000              ; 020E61A8 010a10e3
	addne    sp, sp, #0x14            ; 020E61AC 14d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020E61B0 f887bd18
	add      r0, r1, #0x200           ; 020E61B4 020c81e2
	ldrsh    r0, [r0, #0x18]          ; 020E61B8 f801d0e1
	mov      r1, #3                   ; 020E61BC 0310a0e3
	str      r1, [sp, #4]             ; 020E61C0 04108de5
	bl       MenuSub_020C8844         ; 020E61C4 9e89ffeb
	add      r1, sp, #4               ; 020E61C8 04108de2
	strh     r0, [sp, #0xc]           ; 020E61CC bc00cde1
	sub      r4, sp, #0xc             ; 020E61D0 0c404de2
	ldm      r1, {r0, r1, r2, r3}     ; 020E61D4 0f0091e8
	stm      r4, {r0, r1, r2, r3}     ; 020E61D8 0f0084e8
	ldr      r0, [sb, #0x1c]          ; 020E61DC 1c0099e5
	ldm      r4, {r1, r2, r3}         ; 020E61E0 0e0094e8
	rsb      r0, r0, #1               ; 020E61E4 010060e2
	bl       Sub_020BBA54             ; 020E61E8 1956ffeb
	ldr      r1, [sb, #0x8c]          ; 020E61EC 8c1099e5
	ldr      r0, [r1, #0x1d4]         ; 020E61F0 d40191e5
	orr      r0, r0, #0x1000          ; 020E61F4 010a80e3
	str      r0, [r1, #0x1d4]         ; 020E61F8 d40181e5
	add      sp, sp, #0x14            ; 020E61FC 14d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020E6200 f887bde8


MenuSub_020E6204::
; General logic (not yet identified)
; arm at 0x020E6204, 0x1C bytes
; calls: Sub_020AE77C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020E6204 10402de9
	mov      r4, #0                   ; 020E6208 0040a0e3
	bl       Sub_020AE77C             ; 020E620C 5a21ffeb
	cmp      r0, #0                   ; 020E6210 000050e3
	subeq    r4, r4, #1               ; 020E6214 01404402
	mov      r0, r4                   ; 020E6218 0400a0e1
	pop      {r4, pc}                 ; 020E621C 1080bde8


MenuSub_020E6220::
; General logic (not yet identified)
; arm at 0x020E6220, 0x40 bytes
; calls: Sub_020AD5C8, MenuSub_020C8844, InventoryItemIsNew
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020E6220 10402de9
	mov      r4, r0                   ; 020E6224 0040a0e1
	bl       Sub_020AD5C8             ; 020E6228 e61cffeb
	cmp      r0, #0                   ; 020E622C 000050e3
	moveq    r0, #1                   ; 020E6230 0100a003
	popeq    {r4, pc}                 ; 020E6234 1080bd08
	mov      r0, r4                   ; 020E6238 0400a0e1
	bl       MenuSub_020C8844         ; 020E623C 8089ffeb
	cmn      r0, #1                   ; 020E6240 010070e3
	moveq    r0, #1                   ; 020E6244 0100a003
	popeq    {r4, pc}                 ; 020E6248 1080bd08
	bl       InventoryItemIsNew       ; 020E624C d41cffeb
	cmp      r0, #0                   ; 020E6250 000050e3
	moveq    r0, #2                   ; 020E6254 0200a003
	movne    r0, #0                   ; 020E6258 0000a013
	pop      {r4, pc}                 ; 020E625C 1080bde8


MenuSub_020E6260::
; General logic (not yet identified)
; arm at 0x020E6260, 0x98 bytes
; calls: ObjSetAnimEx, ObjGetFlags, ObjSetAnim
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020E6260 10402de9
	mov      r4, r0                   ; 020E6264 0040a0e1
	ldr      r2, [r4, #0x8c]          ; 020E6268 8c2094e5
	ldr      r0, [r2, #0x1d4]         ; 020E626C d40192e5
	tst      r0, #4                   ; 020E6270 040010e3
	beq      .loc_020E62B4            ; 020E6274 0e00000a
	tst      r0, #8                   ; 020E6278 080010e3
	bne      .loc_020E62A4            ; 020E627C 0800001a
	mov      r1, #1                   ; 020E6280 0110a0e3
	ldr      r0, [r2, #0x34]          ; 020E6284 340092e5
	mov      r2, r1                   ; 020E6288 0120a0e1
	mov      r3, #0                   ; 020E628C 0030a0e3
	bl       ObjSetAnimEx             ; 020E6290 1f7bfeeb
	ldr      r1, [r4, #0x8c]          ; 020E6294 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020E6298 d40191e5
	orr      r0, r0, #8               ; 020E629C 080080e3
	str      r0, [r1, #0x1d4]         ; 020E62A0 d40181e5
.loc_020E62A4:
	ldr      r1, [r4, #0x8c]          ; 020E62A4 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020E62A8 d40191e5
	bic      r0, r0, #4               ; 020E62AC 0400c0e3
	str      r0, [r1, #0x1d4]         ; 020E62B0 d40181e5
.loc_020E62B4:
	ldr      r1, [r4, #0x8c]          ; 020E62B4 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020E62B8 d40191e5
	tst      r0, #8                   ; 020E62BC 080010e3
	popeq    {r4, pc}                 ; 020E62C0 1080bd08
	ldr      r0, [r1, #0x34]          ; 020E62C4 340091e5
	bl       ObjGetFlags              ; 020E62C8 827bfeeb
	tst      r0, #0x40                ; 020E62CC 400010e3
	popeq    {r4, pc}                 ; 020E62D0 1080bd08
	ldr      r0, [r4, #0x8c]          ; 020E62D4 8c0094e5
	mov      r1, #0                   ; 020E62D8 0010a0e3
	ldr      r0, [r0, #0x34]          ; 020E62DC 340090e5
	bl       ObjSetAnim               ; 020E62E0 067bfeeb
	ldr      r1, [r4, #0x8c]          ; 020E62E4 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020E62E8 d40191e5
	bic      r0, r0, #8               ; 020E62EC 0800c0e3
	str      r0, [r1, #0x1d4]         ; 020E62F0 d40181e5
	pop      {r4, pc}                 ; 020E62F4 1080bde8


MenuSub_020E62F8::
; General logic (not yet identified)
; arm at 0x020E62F8, 0x48 bytes, class: cache_mpu
; calls: Thunk_0207B3A0, Thunk_0207B3D0, Thunk_0207B3E0, CacheMpu_020852CC
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020E62F8 70402de9
	mov      r6, r0                   ; 020E62FC 0060a0e1
	mov      r5, #0                   ; 020E6300 0050a0e3
	bl       Thunk_0207B3A0           ; 020E6304 2554feeb
	cmp      r0, #1                   ; 020E6308 010050e3
	bne      .loc_020E6338            ; 020E630C 0900001a
	bl       Thunk_0207B3D0           ; 020E6310 2e54feeb
	mov      r4, r0                   ; 020E6314 0040a0e1
	bl       Thunk_0207B3E0           ; 020E6318 3054feeb
	ldr      r1, [r6, #0x8c]          ; 020E631C 8c1096e5
	mov      r2, r0                   ; 020E6320 0020a0e1
	ldr      r0, [r1, #0x34]          ; 020E6324 340091e5
	mov      r1, r4                   ; 020E6328 0410a0e1
	bl       CacheMpu_020852CC        ; 020E632C e67bfeeb
	cmp      r0, #1                   ; 020E6330 010050e3
	moveq    r5, #1                   ; 020E6334 0150a003
.loc_020E6338:
	mov      r0, r5                   ; 020E6338 0500a0e1
	pop      {r4, r5, r6, pc}         ; 020E633C 7080bde8


Thunk_020E6340::
; Thunk/veneer: forwards control to another routine
; arm at 0x020E6340, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x021446B8
	ldr      r1, [pc, #4]             ; 020E6340 04109fe5
	add      r0, r1, r0, lsl #4       ; 020E6344 000281e0
	bx       lr                       ; 020E6348 1eff2fe1
	.word    0x021446B8          ; 020E634C


Sub_020E6350::
; Leaf function (calls nothing)
; arm at 0x020E6350, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02144672
	ldr      r1, [pc, #8]             ; 020E6350 08109fe5
	lsl      r0, r0, #1               ; 020E6354 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020E6358 f00091e1
	bx       lr                       ; 020E635C 1eff2fe1
	.word    0x02144672          ; 020E6360


Sub_020E6364::
; Leaf function (calls nothing)
; arm at 0x020E6364, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0214468E
	ldr      r1, [pc, #8]             ; 020E6364 08109fe5
	lsl      r0, r0, #1               ; 020E6368 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020E636C f00091e1
	bx       lr                       ; 020E6370 1eff2fe1
	.word    0x0214468E          ; 020E6374


Thunk_020E6378::
; Thunk/veneer: forwards control to another routine
; arm at 0x020E6378, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02144728
	ldr      r1, [pc, #4]             ; 020E6378 04109fe5
	add      r0, r1, r0, lsl #4       ; 020E637C 000281e0
	bx       lr                       ; 020E6380 1eff2fe1
	.word    0x02144728          ; 020E6384


MenuSub_020E6388::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020E6388, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x021447B8
	ldr      r2, [pc, #8]             ; 020E6388 08209fe5
	mov      r1, #0xa                 ; 020E638C 0a10a0e3
	mla      r0, r1, r0, r2           ; 020E6390 912020e0
	bx       lr                       ; 020E6394 1eff2fe1
	.word    0x021447B8          ; 020E6398


Thunk_020E639C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020E639C, 0x10 bytes
; called from 4 known site(s)
	.arm
	; ptr 0x02144870
	ldr      r1, [pc, #4]             ; 020E639C 04109fe5
	add      r0, r1, r0, lsl #4       ; 020E63A0 000281e0
	bx       lr                       ; 020E63A4 1eff2fe1
	.word    0x02144870          ; 020E63A8


MenuSub_020E63AC::
; Leaf function (calls nothing)
; arm at 0x020E63AC, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x021447A8
	ldr      r1, [pc, #8]             ; 020E63AC 08109fe5
	lsl      r0, r0, #1               ; 020E63B0 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020E63B4 f00091e1
	bx       lr                       ; 020E63B8 1eff2fe1
	.word    0x021447A8          ; 020E63BC


Thunk_020E63C0::
; Thunk/veneer: forwards control to another routine
; arm at 0x020E63C0, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02144810
	ldr      r1, [pc, #4]             ; 020E63C0 04109fe5
	add      r0, r1, r0, lsl #4       ; 020E63C4 000281e0
	bx       lr                       ; 020E63C8 1eff2fe1
	.word    0x02144810          ; 020E63CC


MenuSub_020E63D0::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020E63D0, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x021447CC
	ldr      r2, [pc, #8]             ; 020E63D0 08209fe5
	mov      r1, #0xe                 ; 020E63D4 0e10a0e3
	mla      r0, r1, r0, r2           ; 020E63D8 912020e0
	bx       lr                       ; 020E63DC 1eff2fe1
	.word    0x021447CC          ; 020E63E0


MenuSub_020E63E4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020E63E4, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x021447E8
	ldr      r1, [pc, #4]             ; 020E63E4 04109fe5
	add      r0, r1, r0, lsl #1       ; 020E63E8 800081e0
	bx       lr                       ; 020E63EC 1eff2fe1
	.word    0x021447E8          ; 020E63F0


Sub_020E63F4::
; General logic (not yet identified)
; arm at 0x020E63F4, 0x7C bytes
; calls: TaskCreate, HeapAlloc, AllocCountInc, MiCpuFill8, Display_020E64B0
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020E63F4 10402de9
	mov      r1, r0                   ; 020E63F8 0010a0e1
	; func pointer
	ldr      r0, [pc, #0x58]          ; 020E63FC 58009fe5
	bl       TaskCreate               ; 020E6400 094bfeeb
	ldr      r1, [pc, #0x54]          ; 020E6404 54109fe5
	; func pointer
	ldr      r2, [pc, #0x54]          ; 020E6408 54209fe5
	str      r0, [r1]                 ; 020E640C 000081e5
	str      r2, [r0, #0x10]          ; 020E6410 102080e5
	ldr      r1, [pc, #0x4c]          ; 020E6414 4c109fe5
	mov      r2, #4                   ; 020E6418 0420a0e3
	ldr      r0, [r1]                 ; 020E641C 000091e5
	ldr      r1, [pc, #0x44]          ; 020E6420 44109fe5
	bl       HeapAlloc                ; 020E6424 a808fdeb
	movs     r4, r0                   ; 020E6428 0040b0e1
	beq      .loc_020E6434            ; 020E642C 0000000a
	bl       AllocCountInc            ; 020E6430 384ffeeb
.loc_020E6434:
	ldr      r0, [pc, #0x24]          ; 020E6434 24009fe5
	ldr      r2, [pc, #0x2c]          ; 020E6438 2c209fe5
	ldr      r3, [r0]                 ; 020E643C 003090e5
	mov      r1, #0                   ; 020E6440 0010a0e3
	str      r4, [r3, #0x1c]          ; 020E6444 1c4083e5
	ldr      r0, [r0]                 ; 020E6448 000090e5
	ldr      r0, [r0, #0x1c]          ; 020E644C 1c0090e5
	bl       MiCpuFill8               ; 020E6450 cc86fceb
	bl       Display_020E64B0         ; 020E6454 150000eb
	pop      {r4, pc}                 ; 020E6458 1080bde8
	; func pointer -> Sub_020E6E18
	.word    0x020E6E18          ; 020E645C
	.word    0x0223B42C          ; 020E6460
	; func pointer -> Sub_020E651C
	.word    0x020E651C          ; 020E6464
	.word    0x02173614          ; 020E6468
	.word    0x00000A4C          ; 020E646C


Sub_020E6470::
; Leaf function (calls nothing)
; arm at 0x020E6470, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020E6470 10009fe5
	ldr      r0, [r0]                 ; 020E6474 000090e5
	cmp      r0, #0                   ; 020E6478 000050e3
	movne    r0, #1                   ; 020E647C 0100a013
	moveq    r0, #0                   ; 020E6480 0000a003
	bx       lr                       ; 020E6484 1eff2fe1
	.word    0x0223B42C          ; 020E6488


Thunk_020E648C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020E648C, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 020E648C 04109fe5
	str      r0, [r1, #4]             ; 020E6490 040081e5
	bx       lr                       ; 020E6494 1eff2fe1
	.word    0x0223B42C          ; 020E6498


Sub_020E649C::
; Leaf function (calls nothing)
; arm at 0x020E649C, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 020E649C 08109fe5
	ldr      r0, [r1, #8]             ; 020E64A0 080091e5
	ldr      r1, [r1, #0xc]           ; 020E64A4 0c1091e5
	bx       lr                       ; 020E64A8 1eff2fe1
	.word    0x0223B42C          ; 020E64AC

