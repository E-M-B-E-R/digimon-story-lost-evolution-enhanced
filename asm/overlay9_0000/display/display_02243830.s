; display/display_02243830.s  0x02243830-0x0224CCA8  (display)
; Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. Categories are heuristic.

	.text


Display_02243830::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; arm at 0x02243830, 0x138 bytes, class: display
; calls: Sub_02243968
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02243830 10402de9
	bl       TaskGetCurrent           ; 02243834 41d6f8eb
	mov      r4, r0                   ; 02243838 0040a0e1
	ldr      r1, [r4, #0x24]          ; 0224383C 241094e5
	mvn      r0, #0                   ; 02243840 0000e0e3
	cmp      r1, r0                   ; 02243844 000051e1
	strne    r1, [r4, #0x20]          ; 02243848 20108415
	strne    r0, [r4, #0x24]          ; 0224384C 24008415
	ldr      r1, [r4, #0x20]          ; 02243850 201094e5
	cmp      r1, #0xc9                ; 02243854 c90051e3
	bgt      .loc_02243880            ; 02243858 080000ca
	cmp      r1, #0xc8                ; 0224385C c80051e3
	blt      .loc_02243874            ; 02243860 030000ba
	beq      .loc_022438D0            ; 02243864 1900000a
	cmp      r1, #0xc9                ; 02243868 c90051e3
	beq      .loc_02243908            ; 0224386C 2500000a
	pop      {r4, pc}                 ; 02243870 1080bde8
.loc_02243874:
	cmp      r1, #0                   ; 02243874 000051e3
	beq      .loc_02243890            ; 02243878 0400000a
	pop      {r4, pc}                 ; 0224387C 1080bde8
.loc_02243880:
	ldr      r0, [pc, #0xdc]          ; 02243880 dc009fe5
	cmp      r1, r0                   ; 02243884 000051e1
	beq      .loc_02243958            ; 02243888 3200000a
	pop      {r4, pc}                 ; 0224388C 1080bde8
.loc_02243890:
	mov      r0, r4                   ; 02243890 0400a0e1
	bl       Sub_02243968             ; 02243894 330000eb
	bl       Sub_020BAA78             ; 02243898 76dcf9eb
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r1, #0x4000000           ; 0224389C 0113a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [r1]                 ; 022438A0 000091e5
	; HW: Engine B display regs
	add      r2, r1, #0x1000          ; 022438A4 012a81e2
	bic      r0, r0, #0x1f00          ; 022438A8 1f0cc0e3
	orr      r0, r0, #0x1800          ; 022438AC 060b80e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r0, [r1]                 ; 022438B0 000081e5
	; HW: Engine B display regs
	ldr      r1, [r2]                 ; 022438B4 001092e5
	mov      r0, #0xc8                ; 022438B8 c800a0e3
	bic      r1, r1, #0x1f00          ; 022438BC 1f1cc1e3
	orr      r1, r1, #0x1800          ; 022438C0 061b81e3
	; HW: Engine B display regs
	str      r1, [r2]                 ; 022438C4 001082e5
	str      r0, [r4, #0x24]          ; 022438C8 240084e5
	pop      {r4, pc}                 ; 022438CC 1080bde8
.loc_022438D0:
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r2, #0x4000000           ; 022438D0 0123a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [r2]                 ; 022438D4 000092e5
	; HW: Engine B display regs
	add      r1, r2, #0x1000          ; 022438D8 011a82e2
	bic      r0, r0, #0x1f00          ; 022438DC 1f0cc0e3
	orr      r0, r0, #0x1f00          ; 022438E0 1f0c80e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r0, [r2]                 ; 022438E4 000082e5
	; HW: Engine B display regs
	ldr      r0, [r1]                 ; 022438E8 000091e5
	bic      r0, r0, #0x1f00          ; 022438EC 1f0cc0e3
	orr      r0, r0, #0x1f00          ; 022438F0 1f0c80e3
	; HW: Engine B display regs
	str      r0, [r1]                 ; 022438F4 000081e5
	ldr      r0, [r4, #0x20]          ; 022438F8 200094e5
	add      r0, r0, #1               ; 022438FC 010080e2
	str      r0, [r4, #0x24]          ; 02243900 240084e5
	pop      {r4, pc}                 ; 02243904 1080bde8
.loc_02243908:
	bl       Sub_020BAAB4             ; 02243908 69dcf9eb
	cmp      r0, #0                   ; 0224390C 000050e3
	popeq    {r4, pc}                 ; 02243910 1080bd08
	ldr      r0, [r4, #0x30]          ; 02243914 300094e5
	cmp      r0, #0                   ; 02243918 000050e3
	beq      .loc_02243944            ; 0224391C 0800000a
	ldr      r0, [r4, #0x34]          ; 02243920 340094e5
	cmn      r0, #1                   ; 02243924 010070e3
	bne      .loc_02243934            ; 02243928 0100001a
	mov      r0, #2                   ; 0224392C 0200a0e3
	bl       SoundEffectPlay          ; 02243930 2722f9eb
.loc_02243934:
	ldr      r1, [r4, #0x34]          ; 02243934 341094e5
	ldr      r0, [r4, #0x30]          ; 02243938 300094e5
	str      r1, [r0]                 ; 0224393C 001080e5
	b        .loc_0224394C            ; 02243940 010000ea
.loc_02243944:
	mov      r0, #2                   ; 02243944 0200a0e3
	bl       SoundEffectPlay          ; 02243948 2122f9eb
.loc_0224394C:
	ldr      r0, [pc, #0x10]          ; 0224394C 10009fe5
	str      r0, [r4, #0x24]          ; 02243950 240084e5
	pop      {r4, pc}                 ; 02243954 1080bde8
.loc_02243958:
	mov      r0, r4                   ; 02243958 0400a0e1
	bl       TaskDelete               ; 0224395C edd5f8eb
	pop      {r4, pc}                 ; 02243960 1080bde8
	.word    0x00002710          ; 02243964


Sub_02243968::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02243968, 0x184 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02243968 f04f2de9
	sub      sp, sp, #0xcc            ; 0224396C ccd04de2
	ldr      ip, [pc, #0x170]         ; 02243970 70c19fe5
	mov      r4, r0                   ; 02243974 0040a0e1
	mov      r2, #0                   ; 02243978 0020a0e3
	sub      r1, r2, #2               ; 0224397C 021042e2
	sub      r0, r2, #1               ; 02243980 010042e2
	mov      sl, #1                   ; 02243984 01a0a0e3
	mov      fp, #4                   ; 02243988 04b0a0e3
	mov      lr, #0x440               ; 0224398C 11eda0e3
	add      sb, r4, #0x38            ; 02243990 389084e2
	add      r8, r4, #0x40            ; 02243994 408084e2
	add      r7, r4, #0x44            ; 02243998 447084e2
	add      r6, r4, #0x48            ; 0224399C 486084e2
	add      r3, r4, #0x4c            ; 022439A0 4c3084e2
	strh     lr, [r4, #0x40]          ; 022439A4 b0e4c4e1
	mov      lr, #0x2a                ; 022439A8 2ae0a0e3
	strh     ip, [r4, #0x42]          ; 022439AC b2c4c4e1
	mov      ip, #2                   ; 022439B0 02c0a0e3
	str      lr, [sp, #0x74]          ; 022439B4 74e08de5
	str      r6, [sp, #0x88]          ; 022439B8 88608de5
	sub      r5, sp, #0xc             ; 022439BC 0c504de2
	strh     ip, [sp, #0x78]          ; 022439C0 b8c7cde1
	add      lr, sp, #0x60            ; 022439C4 60e08de2
	mov      ip, r5                   ; 022439C8 05c0a0e1
	str      sb, [sp, #0x7c]          ; 022439CC 7c908de5
	strh     r2, [r4, #0x44]          ; 022439D0 b424c4e1
	strh     r2, [r4, #0x46]          ; 022439D4 b624c4e1
	str      r1, [r4, #0x38]          ; 022439D8 381084e5
	str      r1, [r4, #0x3c]          ; 022439DC 3c1084e5
	strh     r0, [r4, #0x48]          ; 022439E0 b804c4e1
	strh     r0, [r4, #0x4a]          ; 022439E4 ba04c4e1
	strh     r2, [r4, #0x4c]          ; 022439E8 bc24c4e1
	strh     r2, [r4, #0x4e]          ; 022439EC be24c4e1
	str      r1, [r4, #0x34]          ; 022439F0 341084e5
	str      sl, [sp, #0x60]          ; 022439F4 60a08de5
	str      sl, [sp, #0x64]          ; 022439F8 64a08de5
	str      fp, [sp, #0x68]          ; 022439FC 68b08de5
	str      fp, [sp, #0x6c]          ; 02243A00 6cb08de5
	str      r2, [sp, #0x70]          ; 02243A04 70208de5
	str      r2, [sp, #0xb0]          ; 02243A08 b0208de5
	strh     r2, [sp, #0x7a]          ; 02243A0C ba27cde1
	str      r8, [sp, #0x80]          ; 02243A10 80808de5
	str      r7, [sp, #0x84]          ; 02243A14 84708de5
	str      r3, [sp, #0x8c]          ; 02243A18 8c308de5
	mov      r6, #6                   ; 02243A1C 0660a0e3
.loc_02243A20:
	ldm      lr!, {r0, r1, r2, r3}    ; 02243A20 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 02243A24 0f00ace8
	subs     r6, r6, #1               ; 02243A28 016056e2
	bne      .loc_02243A20            ; 02243A2C fbffff1a
	ldm      lr, {r0, r1, r2}         ; 02243A30 07009ee8
	stm      ip, {r0, r1, r2}         ; 02243A34 07008ce8
	mov      r6, #0                   ; 02243A38 0060a0e3
	mov      r0, r6                   ; 02243A3C 0600a0e1
	ldm      r5, {r1, r2, r3}         ; 02243A40 0e0095e8
	bl       Sub_020BAAD0             ; 02243A44 21dcf9eb
	mov      r0, #0xa                 ; 02243A48 0a00a0e3
	ldr      r7, [r4, #0x2c]          ; 02243A4C 2c7094e5
	ldr      fp, [r4, #0x28]          ; 02243A50 28b094e5
	add      r5, r4, #0x34            ; 02243A54 345084e2
	add      sl, r4, #0x3c            ; 02243A58 3ca084e2
	add      sb, r4, #0x42            ; 02243A5C 429084e2
	add      r3, r4, #0x46            ; 02243A60 463084e2
	add      r2, r4, #0x4a            ; 02243A64 4a2084e2
	add      r1, r4, #0x4e            ; 02243A68 4e1084e2
	mov      r4, #1                   ; 02243A6C 0140a0e3
	str      r4, [sp, #0x64]          ; 02243A70 64408de5
	mov      r4, #0x2b                ; 02243A74 2b40a0e3
	strh     r7, [sp, #0x78]          ; 02243A78 b877cde1
	str      r4, [sp, #0x74]          ; 02243A7C 74408de5
	sub      r8, sp, #0xc             ; 02243A80 0c804de2
	str      r5, [sp, #0xb0]          ; 02243A84 b0508de5
	add      r7, sp, #0x60            ; 02243A88 60708de2
	mov      r5, r8                   ; 02243A8C 0850a0e1
	strh     fp, [sp, #0x7a]          ; 02243A90 bab7cde1
	str      r6, [sp, #0x60]          ; 02243A94 60608de5
	str      r0, [sp, #0x68]          ; 02243A98 68008de5
	str      r0, [sp, #0x6c]          ; 02243A9C 6c008de5
	str      r6, [sp, #0x70]          ; 02243AA0 70608de5
	str      sl, [sp, #0x7c]          ; 02243AA4 7ca08de5
	str      sb, [sp, #0x80]          ; 02243AA8 80908de5
	str      r3, [sp, #0x84]          ; 02243AAC 84308de5
	str      r2, [sp, #0x88]          ; 02243AB0 88208de5
	str      r1, [sp, #0x8c]          ; 02243AB4 8c108de5
	mov      r4, #6                   ; 02243AB8 0640a0e3
.loc_02243ABC:
	ldm      r7!, {r0, r1, r2, r3}    ; 02243ABC 0f00b7e8
	stm      r5!, {r0, r1, r2, r3}    ; 02243AC0 0f00a5e8
	subs     r4, r4, #1               ; 02243AC4 014054e2
	bne      .loc_02243ABC            ; 02243AC8 fbffff1a
	ldm      r7, {r0, r1, r2}         ; 02243ACC 070097e8
	stm      r5, {r0, r1, r2}         ; 02243AD0 070085e8
	mov      r0, #1                   ; 02243AD4 0100a0e3
	ldm      r8, {r1, r2, r3}         ; 02243AD8 0e0098e8
	bl       Sub_020BAAD0             ; 02243ADC fbdbf9eb
	add      sp, sp, #0xcc            ; 02243AE0 ccd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02243AE4 f08fbde8
	.word    0x00000C48          ; 02243AE8


Sub_02243AEC::
; Leaf function (calls nothing)
; arm at 0x02243AEC, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02243AEC 08009fe5
	mov      r1, #0                   ; 02243AF0 0010a0e3
	str      r1, [r0, #4]             ; 02243AF4 041080e5
	bx       lr                       ; 02243AF8 1eff2fe1
	.word    0x02263948          ; 02243AFC


Sub_02243B00::
; Leaf function (calls nothing)
; arm at 0x02243B00, 0x24 bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 02243B00 18009fe5
	ldr      r1, [r0, #4]             ; 02243B04 041090e5
	cmp      r1, #0                   ; 02243B08 000051e3
	movne    r0, #0                   ; 02243B0C 0000a013
	moveq    r1, #0                   ; 02243B10 0010a003
	streq    r1, [r0, #4]             ; 02243B14 04108005
	moveq    r0, #1                   ; 02243B18 0100a003
	bx       lr                       ; 02243B1C 1eff2fe1
	.word    0x02263948          ; 02243B20


Sub_02243B24::
; Leaf function (calls nothing)
; arm at 0x02243B24, 0x20 bytes
; called from 2 known site(s)
	.arm
	ldr      r2, [pc, #0x10]          ; 02243B24 10209fe5
	mov      r1, r0                   ; 02243B28 0010a0e1
	ldr      r0, [r2]                 ; 02243B2C 000092e5
	; func pointer
	ldr      ip, [pc, #8]             ; 02243B30 08c09fe5
	ldrsh    r0, [r0, #0x50]          ; 02243B34 f005d0e1
	bx       ip                       ; 02243B38 1cff2fe1
	.word    0x02263948          ; 02243B3C
	.word    0x020A586C          ; 02243B40


Sub_02243B44::
; Leaf function (calls nothing)
; arm at 0x02243B44, 0x58 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02243B44 38402de9
	ldr      r4, [pc, #0x40]          ; 02243B48 40409fe5
	mov      r5, r0                   ; 02243B4C 0050a0e1
	ldr      r0, [r4]                 ; 02243B50 000094e5
	cmp      r0, #0                   ; 02243B54 000050e3
	popne    {r3, r4, r5, pc}         ; 02243B58 3880bd18
	; func pointer
	ldr      r0, [pc, #0x30]          ; 02243B5C 30009fe5
	mov      r1, #0x200               ; 02243B60 021ca0e3
	bl       TaskCreate               ; 02243B64 30d5f8eb
	; func pointer
	ldr      r1, [pc, #0x28]          ; 02243B68 28109fe5
	mov      r2, #0                   ; 02243B6C 0020a0e3
	str      r1, [r0, #0x10]          ; 02243B70 101080e5
	str      r2, [r0, #0x20]          ; 02243B74 202080e5
	sub      r1, r2, #1               ; 02243B78 011042e2
	str      r1, [r0, #0x24]          ; 02243B7C 241080e5
	str      r2, [r0, #0x1c]          ; 02243B80 1c2080e5
	str      r5, [r0, #0x30]          ; 02243B84 305080e5
	str      r0, [r4]                 ; 02243B88 000084e5
	pop      {r3, r4, r5, pc}         ; 02243B8C 3880bde8
	.word    0x02263950          ; 02243B90
	; func pointer -> Sub_02243B9C
	.word    0x02243B9C          ; 02243B94
	; func pointer -> Sub_02244034
	.word    0x02244034          ; 02243B98


Sub_02243B9C::
; Contains a loop
; arm at 0x02243B9C, 0x468 bytes
; calls: Sub_02244004, Sub_02244058, Sub_02243768, Sub_02240A94, Sub_022437B0, Sub_02244750, Sub_02244648, Sub_022448E0 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02243B9C f8402de9
	mov      r6, #0                   ; 02243BA0 0060a0e3
	bl       TaskGetCurrent           ; 02243BA4 65d5f8eb
	mov      r4, r0                   ; 02243BA8 0040a0e1
	ldr      r1, [r4, #0x24]          ; 02243BAC 241094e5
	mvn      r0, #0                   ; 02243BB0 0000e0e3
	cmp      r1, r0                   ; 02243BB4 000051e1
	strne    r1, [r4, #0x20]          ; 02243BB8 20108415
	strne    r0, [r4, #0x24]          ; 02243BBC 24008415
	ldr      r1, [r4, #0x20]          ; 02243BC0 201094e5
	ldr      r5, [pc, #0x418]         ; 02243BC4 18549fe5
	cmp      r1, r5                   ; 02243BC8 050051e1
	bgt      .loc_02243C44            ; 02243BCC 1c0000ca
	sub      r0, r5, #1               ; 02243BD0 010045e2
	cmp      r1, r0                   ; 02243BD4 000051e1
	blt      .loc_02243BEC            ; 02243BD8 030000ba
	beq      .loc_02243E10            ; 02243BDC 8b00000a
	cmp      r1, r5                   ; 02243BE0 050051e1
	beq      .loc_02243E6C            ; 02243BE4 a000000a
	pop      {r3, r4, r5, r6, r7, pc} ; 02243BE8 f880bde8
.loc_02243BEC:
	cmp      r1, #0x190               ; 02243BEC 190e51e3
	bgt      .loc_02243C14            ; 02243BF0 070000ca
	bge      .loc_02243D5C            ; 02243BF4 580000aa
	cmp      r1, #0                   ; 02243BF8 000051e3
	bgt      .loc_02243C08            ; 02243BFC 010000ca
	beq      .loc_02243CA0            ; 02243C00 2600000a
	pop      {r3, r4, r5, r6, r7, pc} ; 02243C04 f880bde8
.loc_02243C08:
	cmp      r1, #0xc8                ; 02243C08 c80051e3
	beq      .loc_02243CF4            ; 02243C0C 3800000a
	pop      {r3, r4, r5, r6, r7, pc} ; 02243C10 f880bde8
.loc_02243C14:
	sub      r0, r5, #0xc9            ; 02243C14 c90045e2
	cmp      r1, r0                   ; 02243C18 000051e1
	bgt      .loc_02243C38            ; 02243C1C 050000ca
	cmp      r1, #0x258               ; 02243C20 960f51e3
	poplt    {r3, r4, r5, r6, r7, pc} ; 02243C24 f880bdb8
	beq      .loc_02243D84            ; 02243C28 5500000a
	cmp      r1, r0                   ; 02243C2C 000051e1
	beq      .loc_02243DA8            ; 02243C30 5c00000a
	pop      {r3, r4, r5, r6, r7, pc} ; 02243C34 f880bde8
.loc_02243C38:
	cmp      r1, #0x320               ; 02243C38 320e51e3
	beq      .loc_02243DF8            ; 02243C3C 6d00000a
	pop      {r3, r4, r5, r6, r7, pc} ; 02243C40 f880bde8
.loc_02243C44:
	ldr      r5, [pc, #0x39c]         ; 02243C44 9c539fe5
	cmp      r1, r5                   ; 02243C48 050051e1
	bgt      .loc_02243C70            ; 02243C4C 070000ca
	bge      .loc_02243F14            ; 02243C50 af0000aa
	cmp      r1, #0x3e8               ; 02243C54 fa0f51e3
	bgt      .loc_02243C64            ; 02243C58 010000ca
	beq      .loc_02243E80            ; 02243C5C 8700000a
	pop      {r3, r4, r5, r6, r7, pc} ; 02243C60 f880bde8
.loc_02243C64:
	cmp      r1, #0x640               ; 02243C64 190d51e3
	beq      .loc_02243EDC            ; 02243C68 9b00000a
	pop      {r3, r4, r5, r6, r7, pc} ; 02243C6C f880bde8
.loc_02243C70:
	ldr      r0, [pc, #0x374]         ; 02243C70 74039fe5
	cmp      r1, r0                   ; 02243C74 000051e1
	bgt      .loc_02243C90            ; 02243C78 040000ca
	bge      .loc_02243FB0            ; 02243C7C cb0000aa
	add      r0, r5, #1               ; 02243C80 010085e2
	cmp      r1, r0                   ; 02243C84 000051e1
	beq      .loc_02243F78            ; 02243C88 ba00000a
	pop      {r3, r4, r5, r6, r7, pc} ; 02243C8C f880bde8
.loc_02243C90:
	add      r0, r0, #1               ; 02243C90 010080e2
	cmp      r1, r0                   ; 02243C94 000051e1
	beq      .loc_02243FC4            ; 02243C98 c900000a
	pop      {r3, r4, r5, r6, r7, pc} ; 02243C9C f880bde8
.loc_02243CA0:
	mov      r6, #0                   ; 02243CA0 0060a0e3
	bl       Sub_02244004             ; 02243CA4 d60000eb
	ldr      r5, [pc, #0x340]         ; 02243CA8 40539fe5
	mov      r7, #0xe2                ; 02243CAC e270a0e3
.loc_02243CB0:
	mov      r0, r7                   ; 02243CB0 0700a0e1
	bl       InventoryGetCountB       ; 02243CB4 c0a5f9eb
	add      r7, r7, #1               ; 02243CB8 017087e2
	cmp      r7, r5                   ; 02243CBC 050057e1
	add      r6, r6, r0               ; 02243CC0 006086e0
	ble      .loc_02243CB0            ; 02243CC4 f9ffffda
	cmp      r6, #1                   ; 02243CC8 010056e3
	movge    r0, #0xc8                ; 02243CCC c800a0a3
	strge    r0, [r4, #0x24]          ; 02243CD0 240084a5
	popge    {r3, r4, r5, r6, r7, pc} ; 02243CD4 f880bda8
	ldr      r0, [pc, #0x314]         ; 02243CD8 14039fe5
	ldr      r1, [pc, #0x304]         ; 02243CDC 04139fe5
	str      r0, [r4, #0x2c]          ; 02243CE0 2c0084e5
	ldr      r0, [pc, #0x300]         ; 02243CE4 00039fe5
	str      r1, [r4, #0x24]          ; 02243CE8 241084e5
	str      r0, [r4, #0x28]          ; 02243CEC 280084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02243CF0 f880bde8
.loc_02243CF4:
	mvn      r0, #0                   ; 02243CF4 0000e0e3
	bl       SoundEffectIsPlaying     ; 02243CF8 b021f9eb
	cmp      r0, #0                   ; 02243CFC 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02243D00 f880bd18
	str      r6, [r4, #0x38]          ; 02243D04 386084e5
	ldr      r1, [r4, #0x30]          ; 02243D08 301094e5
	add      r0, r4, #0x48            ; 02243D0C 480084e2
	bl       Sub_02244058             ; 02243D10 d00000eb
	bl       Sub_02243768             ; 02243D14 93feffeb
	cmp      r0, #0                   ; 02243D18 000050e3
	beq      .loc_02243D2C            ; 02243D1C 0200000a
	mov      r1, r6                   ; 02243D20 0610a0e1
	mov      r0, #5                   ; 02243D24 0500a0e3
	bl       Sub_02240A94             ; 02243D28 59f3ffeb
.loc_02243D2C:
	ldrh     r0, [r4, #0xb8]          ; 02243D2C b80bd4e1
	mov      r1, #0                   ; 02243D30 0010a0e3
	orr      r0, r0, #7               ; 02243D34 070080e3
	strh     r0, [r4, #0xb8]          ; 02243D38 b80bc4e1
	ldr      r0, [r4, #0x30]          ; 02243D3C 300094e5
	bl       Sub_020AEDD8             ; 02243D40 24acf9eb
	strh     r0, [r4, #0xba]          ; 02243D44 ba0bc4e1
	add      r0, r4, #0xb8            ; 02243D48 b80084e2
	bl       Sub_022437B0             ; 02243D4C 97feffeb
	mov      r0, #0x190               ; 02243D50 190ea0e3
	str      r0, [r4, #0x24]          ; 02243D54 240084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02243D58 f880bde8
.loc_02243D5C:
	ldr      r0, [r4, #0x94]          ; 02243D5C 940094e5
	cmp      r0, #3                   ; 02243D60 030050e3
	beq      .loc_02243D78            ; 02243D64 0300000a
	cmp      r0, #4                   ; 02243D68 040050e3
	moveq    r0, #0x258               ; 02243D6C 960fa003
	streq    r0, [r4, #0x24]          ; 02243D70 24008405
	pop      {r3, r4, r5, r6, r7, pc} ; 02243D74 f880bde8
.loc_02243D78:
	ldr      r0, [pc, #0x26c]         ; 02243D78 6c029fe5
	str      r0, [r4, #0x24]          ; 02243D7C 240084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02243D80 f880bde8
.loc_02243D84:
	mov      r2, #0                   ; 02243D84 0020a0e3
	str      r2, [r4, #0x9c]          ; 02243D88 9c2084e5
	ldrsh    r0, [r4, #0x48]          ; 02243D8C f804d4e1
	ldrsh    r1, [r4, #0x4a]          ; 02243D90 fa14d4e1
	bl       Sub_02244750             ; 02243D94 6d0200eb
	ldr      r0, [r4, #0x20]          ; 02243D98 200094e5
	add      r0, r0, #1               ; 02243D9C 010080e2
	str      r0, [r4, #0x24]          ; 02243DA0 240084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02243DA4 f880bde8
.loc_02243DA8:
	bl       MsgWindowIsClosed        ; 02243DA8 6e5bf9eb
	cmp      r0, #0                   ; 02243DAC 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02243DB0 f880bd08
	ldr      r0, [r4, #0x98]          ; 02243DB4 980094e5
	cmp      r0, #0                   ; 02243DB8 000050e3
	beq      .loc_02243DD8            ; 02243DBC 0500000a
	cmp      r0, #1                   ; 02243DC0 010050e3
	beq      .loc_02243DEC            ; 02243DC4 0800000a
	cmp      r0, #2                   ; 02243DC8 020050e3
	moveq    r0, #0x640               ; 02243DCC 190da003
	streq    r0, [r4, #0x24]          ; 02243DD0 24008405
	pop      {r3, r4, r5, r6, r7, pc} ; 02243DD4 f880bde8
.loc_02243DD8:
	add      r0, r4, #0x48            ; 02243DD8 480084e2
	bl       Sub_02244648             ; 02243DDC 190200eb
	mov      r0, #0x320               ; 02243DE0 320ea0e3
	str      r0, [r4, #0x24]          ; 02243DE4 240084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02243DE8 f880bde8
.loc_02243DEC:
	mov      r0, #0x3e8               ; 02243DEC fa0fa0e3
	str      r0, [r4, #0x24]          ; 02243DF0 240084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02243DF4 f880bde8
.loc_02243DF8:
	ldrsh    r0, [r4, #0x48]          ; 02243DF8 f804d4e1
	bl       Sub_022448E0             ; 02243DFC b70200eb
	ldr      r0, [r4, #0x20]          ; 02243E00 200094e5
	add      r0, r0, #1               ; 02243E04 010080e2
	str      r0, [r4, #0x24]          ; 02243E08 240084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02243E0C f880bde8
.loc_02243E10:
	bl       Sub_02244C7C             ; 02243E10 990300eb
	cmp      r0, #0                   ; 02243E14 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02243E18 f880bd08
	ldrsh    r0, [r4, #0xa2]          ; 02243E1C f20ad4e1
	cmn      r0, #1                   ; 02243E20 010070e3
	moveq    r0, #0xc8                ; 02243E24 c800a003
	streq    r0, [r4, #0x24]          ; 02243E28 24008405
	popeq    {r3, r4, r5, r6, r7, pc} ; 02243E2C f880bd08
	bl       Sub_02240930             ; 02243E30 bef2ffeb
	ldrsh    r0, [r4, #0xa2]          ; 02243E34 f20ad4e1
	bl       ItemGetRecord            ; 02243E38 a9a2f9eb
	ldrsh    r0, [r0, #4]             ; 02243E3C f400d0e1
	bl       MsgGetStringBank7        ; 02243E40 8b09fbeb
	mov      r1, r0                   ; 02243E44 0010a0e1
	mov      r0, #0                   ; 02243E48 0000a0e3
	bl       MsgNameSlotSet           ; 02243E4C ba84f9eb
	ldr      r1, [pc, #0x1a0]         ; 02243E50 a0119fe5
	ldr      r0, [pc, #0x18c]         ; 02243E54 8c019fe5
	str      r1, [r4, #0x2c]          ; 02243E58 2c1084e5
	str      r0, [r4, #0x24]          ; 02243E5C 240084e5
	mov      r0, #0xc8                ; 02243E60 c800a0e3
	str      r0, [r4, #0x28]          ; 02243E64 280084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02243E68 f880bde8
.loc_02243E6C:
	mov      r0, #0                   ; 02243E6C 0000a0e3
	bl       Sub_020930A8             ; 02243E70 8c3cf9eb
	sub      r0, r5, #1               ; 02243E74 010045e2
	str      r0, [r4, #0x24]          ; 02243E78 240084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02243E7C f880bde8
.loc_02243E80:
	ldrsh    r0, [r4, #0x48]          ; 02243E80 f804d4e1
	ldrsh    r1, [r4, #0x4a]          ; 02243E84 fa14d4e1
	bl       Sub_020AEDD8             ; 02243E88 d2abf9eb
	mov      r6, r0                   ; 02243E8C 0060a0e1
	add      r0, r4, #0x48            ; 02243E90 480084e2
	bl       Sub_02244648             ; 02243E94 eb0100eb
	mov      r0, r6                   ; 02243E98 0600a0e1
	bl       ItemGetRecord            ; 02243E9C 90a2f9eb
	ldrsh    r0, [r0, #4]             ; 02243EA0 f400d0e1
	bl       MsgGetStringBank7        ; 02243EA4 7209fbeb
	mov      r1, r0                   ; 02243EA8 0010a0e1
	mov      r0, #0                   ; 02243EAC 0000a0e3
	bl       MsgNameSlotSet           ; 02243EB0 a184f9eb
	ldrsh    r0, [r4, #0x48]          ; 02243EB4 f804d4e1
	mov      r1, r6                   ; 02243EB8 0610a0e1
	bl       Sub_020AEE00             ; 02243EBC cfabf9eb
	bl       Sub_02240930             ; 02243EC0 9af2ffeb
	ldr      r1, [pc, #0x130]         ; 02243EC4 30119fe5
	mov      r0, #0xc8                ; 02243EC8 c800a0e3
	str      r1, [r4, #0x2c]          ; 02243ECC 2c1084e5
	str      r5, [r4, #0x24]          ; 02243ED0 245084e5
	str      r0, [r4, #0x28]          ; 02243ED4 280084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02243ED8 f880bde8
.loc_02243EDC:
	mov      r5, #2                   ; 02243EDC 0250a0e3
	ldr      r0, [r4, #0x8c]          ; 02243EE0 8c0094e5
	mov      r1, r5                   ; 02243EE4 0510a0e1
	bl       ObjFlagsClear            ; 02243EE8 6f04f9eb
	ldrsh    r1, [r4, #0x4a]          ; 02243EEC fa14d4e1
	add      r0, r4, #0x48            ; 02243EF0 480084e2
	bl       Sub_022445F4             ; 02243EF4 be0100eb
	ldr      r0, [r4, #0x80]          ; 02243EF8 800094e5
	bl       Sub_02098860             ; 02243EFC 5752f9eb
	sub      r0, r5, #3               ; 02243F00 030045e2
	str      r0, [r4, #0x94]          ; 02243F04 940084e5
	mov      r0, #0x190               ; 02243F08 190ea0e3
	str      r0, [r4, #0x24]          ; 02243F0C 240084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02243F10 f880bde8
.loc_02243F14:
	ldr      r0, [pc, #0xe4]          ; 02243F14 e4009fe5
	mov      r1, #0x80                ; 02243F18 8010a0e3
	ldr      r0, [r0]                 ; 02243F1C 000090e5
	mov      r2, #4                   ; 02243F20 0420a0e3
	bl       HeapAlloc                ; 02243F24 e891f7eb
	movs     r5, r0                   ; 02243F28 0050b0e1
	beq      .loc_02243F34            ; 02243F2C 0000000a
	bl       AllocCountInc            ; 02243F30 78d8f8eb
.loc_02243F34:
	str      r5, [r4, #0xc0]          ; 02243F34 c05084e5
	ldr      r0, [r4, #0x2c]          ; 02243F38 2c0094e5
	bl       Format_021064D8          ; 02243F3C 6509fbeb
	ldr      r1, [r4, #0xc0]          ; 02243F40 c01094e5
	mov      r2, #0x40                ; 02243F44 4020a0e3
	bl       MsgExpandEscapes         ; 02243F48 7c82f9eb
	ldr      r2, [r4, #0xc0]          ; 02243F4C c02094e5
	mov      r0, #0                   ; 02243F50 0000a0e3
	str      r2, [sp]                 ; 02243F54 00208de5
	mov      r1, r0                   ; 02243F58 0010a0e1
	mov      r2, #0xe                 ; 02243F5C 0e20a0e3
	mov      r3, #0xf                 ; 02243F60 0f30a0e3
	bl       Sub_0209AB84             ; 02243F64 065bf9eb
	ldr      r0, [r4, #0x20]          ; 02243F68 200094e5
	add      r0, r0, #1               ; 02243F6C 010080e2
	str      r0, [r4, #0x24]          ; 02243F70 240084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02243F74 f880bde8
.loc_02243F78:
	bl       MsgWindowIsClosed        ; 02243F78 fa5af9eb
	cmp      r0, #0                   ; 02243F7C 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02243F80 f880bd08
	ldr      r5, [r4, #0xc0]          ; 02243F84 c05094e5
	cmp      r5, #0                   ; 02243F88 000055e3
	beq      .loc_02243F94            ; 02243F8C 0000000a
	bl       AllocCountDec            ; 02243F90 66d8f8eb
.loc_02243F94:
	ldr      r0, [pc, #0x64]          ; 02243F94 64009fe5
	mov      r1, r5                   ; 02243F98 0510a0e1
	ldr      r0, [r0]                 ; 02243F9C 000090e5
	bl       HeapFree                 ; 02243FA0 d591f7eb
	ldr      r0, [r4, #0x28]          ; 02243FA4 280094e5
	str      r0, [r4, #0x24]          ; 02243FA8 240084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02243FAC f880bde8
.loc_02243FB0:
	bl       Sub_02243784             ; 02243FB0 f3fdffeb
	ldr      r0, [r4, #0x20]          ; 02243FB4 200094e5
	add      r0, r0, #1               ; 02243FB8 010080e2
	str      r0, [r4, #0x24]          ; 02243FBC 240084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02243FC0 f880bde8
.loc_02243FC4:
	bl       Sub_02243768             ; 02243FC4 e7fdffeb
	cmp      r0, #0                   ; 02243FC8 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02243FCC f880bd08
	add      r0, r4, #0x48            ; 02243FD0 480084e2
	bl       Sub_02244648             ; 02243FD4 9b0100eb
	mov      r0, r4                   ; 02243FD8 0400a0e1
	bl       TaskDelete               ; 02243FDC 4dd4f8eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02243FE0 f880bde8
	.word    0x00000322          ; 02243FE4
	.word    0x00000708          ; 02243FE8
	.word    0x00002710          ; 02243FEC
	.word    0x0000011D          ; 02243FF0
	.word    0x00001046          ; 02243FF4
	.word    0x00001047          ; 02243FF8
	.word    0x00001049          ; 02243FFC
	.word    0x02173614          ; 02244000


Sub_02244004::
; Leaf function (calls nothing)
; arm at 0x02244004, 0x30 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02244004 38402de9
	bl       TaskGetCurrent           ; 02244008 4cd4f8eb
	mov      r4, #0x42                ; 0224400C 4240a0e3
	mov      r5, r0                   ; 02244010 0050a0e1
	mov      r0, r4                   ; 02244014 0400a0e1
	bl       ImageLoad                ; 02244018 4210f9eb
	ldr      r0, [pc, #0xc]           ; 0224401C 0c009fe5
	bl       MsgSetupPack3Slot6       ; 02244020 1a09fbeb
	sub      r0, r4, #0x43            ; 02244024 430044e2
	strh     r0, [r5, #0x48]          ; 02244028 b804c5e1
	pop      {r3, r4, r5, pc}         ; 0224402C 3880bde8
	.word    0x00001046          ; 02244030


Sub_02244034::
; Leaf function (calls nothing)
; arm at 0x02244034, 0x24 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02244034 08402de9
	bl       TaskGetCurrent           ; 02244038 40d4f8eb
	mov      r0, #0x42                ; 0224403C 4200a0e3
	bl       ImageFree                ; 02244040 4010f9eb
	ldr      r0, [pc, #8]             ; 02244044 08009fe5
	mov      r1, #0                   ; 02244048 0010a0e3
	str      r1, [r0]                 ; 0224404C 001080e5
	pop      {r3, pc}                 ; 02244050 0880bde8
	.word    0x02263950          ; 02244054


Sub_02244058::
; Uses multiply instructions
; Contains a loop
; arm at 0x02244058, 0x484 bytes
; calls: Sub_022445F4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02244058 f04f2de9
	sub      sp, sp, #0x7c            ; 0224405C 7cd04de2
	mov      sb, r1                   ; 02244060 0190a0e1
	mov      sl, r0                   ; 02244064 00a0a0e1
	mov      r1, #0                   ; 02244068 0010a0e3
	mov      r0, sb                   ; 0224406C 0900a0e1
	strh     sb, [sl]                 ; 02244070 b090cae1
	str      r1, [sl, #0x3c]          ; 02244074 3c108ae5
	strh     r1, [sl, #2]             ; 02244078 b210cae1
	mov      r7, #4                   ; 0224407C 0470a0e3
	bl       Sub_020AED78             ; 02244080 3cabf9eb
	strh     r0, [sl, #0x58]          ; 02244084 b805cae1
	ldrsh    r0, [sl, #0x58]          ; 02244088 f805dae1
	mov      r4, #1                   ; 0224408C 0140a0e3
	cmp      r0, #6                   ; 02244090 060050e3
	addlt    r0, r0, #1               ; 02244094 010080b2
	strhlt   r0, [sl, #0x58]          ; 02244098 b805cab1
	mov      r0, r4                   ; 0224409C 0400a0e1
	bl       Sub_02080E98             ; 022440A0 7cf3f8eb
	strh     r0, [sl, #0x48]          ; 022440A4 b804cae1
	mov      r0, #0x42                ; 022440A8 4200a0e3
	bl       Sub_02088154             ; 022440AC 2810f9eb
	add      r0, r0, #1               ; 022440B0 010080e2
	lsl      r1, r0, #0x10            ; 022440B4 0018a0e1
	mov      r0, r4                   ; 022440B8 0400a0e1
	lsr      r1, r1, #0x10            ; 022440BC 2118a0e1
	bl       Sub_02080DF8             ; 022440C0 4cf3f8eb
	ldr      r1, [pc, #0x3f4]         ; 022440C4 f4139fe5
	strh     r0, [sl, #0x4a]          ; 022440C8 ba04cae1
	ldr      r0, [r1]                 ; 022440CC 000091e5
	mov      r1, #0x50                ; 022440D0 5010a0e3
	mov      r2, #4                   ; 022440D4 0420a0e3
	bl       HeapAlloc                ; 022440D8 7b91f7eb
	movs     r4, r0                   ; 022440DC 0040b0e1
	beq      .loc_022440E8            ; 022440E0 0000000a
	bl       AllocCountInc            ; 022440E4 0bd8f8eb
.loc_022440E8:
	ldr      r0, [pc, #0x3d0]         ; 022440E8 d0039fe5
	str      r4, [sl, #0x40]          ; 022440EC 40408ae5
	ldr      r0, [r0]                 ; 022440F0 000090e5
	mov      r1, #0x1e0               ; 022440F4 1e1ea0e3
	mov      r2, #4                   ; 022440F8 0420a0e3
	bl       HeapAlloc                ; 022440FC 7291f7eb
	movs     r4, r0                   ; 02244100 0040b0e1
	beq      .loc_0224410C            ; 02244104 0000000a
	bl       AllocCountInc            ; 02244108 02d8f8eb
.loc_0224410C:
	ldrh     r0, [sl, #0x4a]          ; 0224410C ba04dae1
	str      r4, [sl, #4]             ; 02244110 04408ae5
	mov      r4, #1                   ; 02244114 0140a0e3
	add      r0, r0, #1               ; 02244118 010080e2
	str      r0, [sp]                 ; 0224411C 00008de5
	mov      r1, #0xa                 ; 02244120 0a10a0e3
	mov      r8, #0x42                ; 02244124 4280a0e3
	; ptr 0x022610B4
	ldr      r0, [pc, #0x394]         ; 02244128 94039fe5
	str      r1, [sp, #4]             ; 0224412C 04108de5
	mov      r5, #0                   ; 02244130 0050a0e3
	mov      r6, #7                   ; 02244134 0760a0e3
	str      r0, [sp, #8]             ; 02244138 08008de5
	; ptr 0x022610B0
	ldr      fp, [pc, #0x384]         ; 0224413C 84b39fe5
	mov      r0, r6                   ; 02244140 0600a0e1
	mov      r1, r5                   ; 02244144 0510a0e1
	mov      r2, r4                   ; 02244148 0420a0e1
	mov      r3, r8                   ; 0224414C 0830a0e1
	str      fp, [sp, #0xc]           ; 02244150 0cb08de5
	bl       Sub_02087A8C             ; 02244154 4c0ef9eb
	add      r0, sl, #0x4c            ; 02244158 4c008ae2
	str      r0, [sp]                 ; 0224415C 00008de5
	ldrsh    r1, [sl, #0x58]          ; 02244160 f815dae1
	ldrsh    r2, [sl, #2]             ; 02244164 f220dae1
	; func pointer
	ldr      r3, [pc, #0x35c]         ; 02244168 5c339fe5
	mov      r0, r5                   ; 0224416C 0500a0e1
	bl       Sub_02097B54             ; 02244170 774ef9eb
	str      r0, [sl, #0x38]          ; 02244174 38008ae5
	sub      r8, r8, #0x43            ; 02244178 438048e2
	mov      r0, #0xb                 ; 0224417C 0b00a0e3
	str      r0, [sp, #0x38]          ; 02244180 38008de5
	mov      r0, #0xd                 ; 02244184 0d00a0e3
	str      r0, [sp, #0x40]          ; 02244188 40008de5
	mov      r0, #3                   ; 0224418C 0300a0e3
	strh     r0, [sp, #0x4c]          ; 02244190 bc04cde1
	mov      r0, #0x1a                ; 02244194 1a00a0e3
	strh     r0, [sp, #0x48]          ; 02244198 b804cde1
	mov      r0, #2                   ; 0224419C 0200a0e3
	str      r6, [sp, #0x3c]          ; 022441A0 3c608de5
	strh     r7, [sp, #0x4e]          ; 022441A4 be74cde1
	str      r5, [sp, #0x28]          ; 022441A8 28508de5
	str      r4, [sp, #0x2c]          ; 022441AC 2c408de5
	str      r5, [sp, #0x30]          ; 022441B0 30508de5
	str      r8, [sp, #0x34]          ; 022441B4 34808de5
	strh     r5, [sp, #0x50]          ; 022441B8 b055cde1
	strh     r8, [sp, #0x56]          ; 022441BC b685cde1
	str      r8, [sp, #0x44]          ; 022441C0 44808de5
	strh     r0, [sp, #0x4a]          ; 022441C4 ba04cde1
	ldr      r0, [sl, #0x40]          ; 022441C8 40009ae5
	add      r1, sp, #0x28            ; 022441CC 28108de2
	bl       Thunk_02088E5C           ; 022441D0 2113f9eb
	mov      r0, sb                   ; 022441D4 0900a0e1
	bl       FarmGetName              ; 022441D8 ada9f9eb
	ldr      r6, [sl, #0x40]          ; 022441DC 40609ae5
	mov      r1, r5                   ; 022441E0 0510a0e1
	str      r8, [sp]                 ; 022441E4 00808de5
	str      r0, [sp, #4]             ; 022441E8 04008de5
	mov      r0, r6                   ; 022441EC 0600a0e1
	mov      r2, r5                   ; 022441F0 0520a0e1
	mov      r3, r5                   ; 022441F4 0530a0e1
	bl       CanvasDrawText           ; 022441F8 1f14f9eb
	mov      r0, r6                   ; 022441FC 0600a0e1
	bl       CanvasUpload             ; 02244200 2714f9eb
	ldr      r1, [pc, #0x2c4]         ; 02244204 c4129fe5
	mov      r0, #8                   ; 02244208 0800a0e3
	str      r1, [sp, #0x58]          ; 0224420C 58108de5
	str      r0, [sp, #0x5c]          ; 02244210 5c008de5
	mov      r0, #0xa8                ; 02244214 a800a0e3
	mov      r1, #0x21                ; 02244218 2110a0e3
	str      r0, [sp, #0x60]          ; 0224421C 60008de5
	strb     r1, [sp, #0x70]          ; 02244220 7010cde5
	strb     r4, [sp, #0x71]          ; 02244224 7140cde5
	str      r5, [sp, #0x68]          ; 02244228 68508de5
	add      r2, sp, #0x58            ; 0224422C 58208de2
	str      r2, [sp]                 ; 02244230 00208de5
	add      r0, r0, #0xb00           ; 02244234 0b0c80e2
	mov      r1, r5                   ; 02244238 0510a0e1
	mov      r2, r5                   ; 0224423C 0520a0e1
	mov      r3, r5                   ; 02244240 0530a0e1
	bl       ObjCreate                ; 02244244 d801f9eb
	str      r0, [sl, #0x44]          ; 02244248 44008ae5
	ldrsh    r0, [sl, #0x58]          ; 0224424C f805dae1
	cmp      r0, #0                   ; 02244250 000050e3
	ble      .loc_022444AC            ; 02244254 940000da
.loc_02244258:
	lsl      r6, r5, #1               ; 02244258 8560a0e1
	add      r7, r6, #7               ; 0224425C 077086e2
	mov      r8, #1                   ; 02244260 0180a0e3
	ldr      r1, [pc, #0x264]         ; 02244264 64129fe5
	mov      r4, #0                   ; 02244268 0040a0e3
	lsl      r3, r7, #3               ; 0224426C 8731a0e1
	mov      r2, #0x17                ; 02244270 1720a0e3
	str      r1, [sp, #0x58]          ; 02244274 58108de5
	str      r3, [sp, #0x60]          ; 02244278 60308de5
	mov      fp, #2                   ; 0224427C 02b0a0e3
	str      r2, [sp, #0x5c]          ; 02244280 5c208de5
	ldr      r0, [pc, #0x248]         ; 02244284 48029fe5
	mov      r1, r4                   ; 02244288 0410a0e1
	mov      r2, fp                   ; 0224428C 0b20a0e1
	mov      r3, r4                   ; 02244290 0430a0e1
	str      r8, [sp, #0x68]          ; 02244294 68808de5
	strb     r4, [sp, #0x70]          ; 02244298 7040cde5
	strb     r8, [sp, #0x71]          ; 0224429C 7180cde5
	add      ip, sp, #0x58            ; 022442A0 58c08de2
	str      ip, [sp]                 ; 022442A4 00c08de5
	bl       ObjCreate                ; 022442A8 bf01f9eb
	add      r2, sl, r5, lsl #2       ; 022442AC 05218ae0
	str      r0, [r2, #8]             ; 022442B0 080082e5
	add      r1, r6, #9               ; 022442B4 091086e2
	mov      r0, #0x22                ; 022442B8 2200a0e3
	lsl      r1, r1, #3               ; 022442BC 8111a0e1
	str      r0, [sp, #0x68]          ; 022442C0 68008de5
	mov      r0, #0x70                ; 022442C4 7000a0e3
	str      r1, [sp, #0x60]          ; 022442C8 60108de5
	str      r0, [sp, #0x5c]          ; 022442CC 5c008de5
	add      r0, sp, #0x58            ; 022442D0 58008de2
	str      r0, [sp]                 ; 022442D4 00008de5
	mov      r1, r4                   ; 022442D8 0410a0e1
	mov      r0, #0x37                ; 022442DC 3700a0e3
	mov      r2, #4                   ; 022442E0 0420a0e3
	mov      r3, r4                   ; 022442E4 0430a0e1
	bl       ObjCreate                ; 022442E8 af01f9eb
	add      r1, sl, r5, lsl #2       ; 022442EC 05118ae0
	str      r0, [r1, #0x20]          ; 022442F0 200081e5
	mov      r1, fp                   ; 022442F4 0b10a0e1
	bl       ObjFlagsSet              ; 022442F8 6103f9eb
	mov      r0, #4                   ; 022442FC 0400a0e3
	sub      r0, r0, #5               ; 02244300 050040e2
	str      r0, [sp, #0x34]          ; 02244304 34008de5
	strh     r0, [sp, #0x56]          ; 02244308 b605cde1
	str      r0, [sp, #0x44]          ; 0224430C 44008de5
	mov      r0, #0xb                 ; 02244310 0b00a0e3
	str      r0, [sp, #0x38]          ; 02244314 38008de5
	mov      r0, #7                   ; 02244318 0700a0e3
	str      r0, [sp, #0x3c]          ; 0224431C 3c008de5
	add      r0, r5, #1               ; 02244320 010085e2
	str      r0, [sp, #0x40]          ; 02244324 40008de5
	mov      r0, #5                   ; 02244328 0500a0e3
	strh     r0, [sp, #0x4c]          ; 0224432C bc04cde1
	mov      r0, #8                   ; 02244330 0800a0e3
	strh     r0, [sp, #0x48]          ; 02244334 b804cde1
	mov      r0, #0x50                ; 02244338 5000a0e3
	str      r8, [sp, #0x2c]          ; 0224433C 2c808de5
	mul      r8, r5, r0               ; 02244340 950008e0
	str      r4, [sp, #0x28]          ; 02244344 28408de5
	str      r4, [sp, #0x30]          ; 02244348 30408de5
	strh     r4, [sp, #0x50]          ; 0224434C b045cde1
	strh     r7, [sp, #0x4e]          ; 02244350 be74cde1
	strh     fp, [sp, #0x4a]          ; 02244354 bab4cde1
	ldr      r0, [sl, #4]             ; 02244358 04009ae5
	add      r1, sp, #0x28            ; 0224435C 28108de2
	add      r0, r0, r8               ; 02244360 080080e0
	bl       Thunk_02088E5C           ; 02244364 bc12f9eb
	mov      r0, sb                   ; 02244368 0900a0e1
	mov      r1, r5                   ; 0224436C 0510a0e1
	bl       Sub_020AEDD8             ; 02244370 98aaf9eb
	mov      r6, r0                   ; 02244374 0060a0e1
	mov      r0, #0x50                ; 02244378 5000a0e3
	sub      r0, r0, #0x51            ; 0224437C 510040e2
	cmp      r6, r0                   ; 02244380 000056e1
	beq      .loc_022443C4            ; 02244384 0e00000a
	mov      r0, sb                   ; 02244388 0900a0e1
	mov      r1, r6                   ; 0224438C 0610a0e1
	bl       Sub_020AEFC8             ; 02244390 0cabf9eb
	cmp      r1, r4                   ; 02244394 040051e1
	cmpeq    r0, r4                   ; 02244398 04005001
	beq      .loc_022443B0            ; 0224439C 0300000a
	add      r0, sl, r5, lsl #2       ; 022443A0 05018ae0
	ldr      r0, [r0, #0x20]          ; 022443A4 200090e5
	mov      r1, fp                   ; 022443A8 0b10a0e1
	bl       ObjFlagsClear            ; 022443AC 3e03f9eb
.loc_022443B0:
	mov      r0, r6                   ; 022443B0 0600a0e1
	bl       ItemGetRecord            ; 022443B4 4aa1f9eb
	ldrsh    r0, [r0, #4]             ; 022443B8 f400d0e1
	bl       MsgGetStringBank7        ; 022443BC 2c08fbeb
	b        .loc_022443D8            ; 022443C0 040000ea
.loc_022443C4:
	add      r0, sl, r5, lsl #2       ; 022443C4 05018ae0
	ldr      r0, [r0, #8]             ; 022443C8 080090e5
	mov      r1, fp                   ; 022443CC 0b10a0e1
	bl       ObjFlagsSet              ; 022443D0 2b03f9eb
	; ptr 0x022610BC
	ldr      r0, [pc, #0xfc]          ; 022443D4 fc009fe5
.loc_022443D8:
	ldr      r4, [sl, #4]             ; 022443D8 04409ae5
	mvn      r1, #0                   ; 022443DC 0010e0e3
	mov      r6, #0                   ; 022443E0 0060a0e3
	str      r1, [sp]                 ; 022443E4 00108de5
	str      r0, [sp, #4]             ; 022443E8 04008de5
	mov      r1, r6                   ; 022443EC 0610a0e1
	mov      r2, r6                   ; 022443F0 0620a0e1
	mov      r3, r6                   ; 022443F4 0630a0e1
	add      r0, r4, r8               ; 022443F8 080084e0
	bl       CanvasDrawText           ; 022443FC 9e13f9eb
	add      r0, r4, r8               ; 02244400 080084e0
	bl       CanvasUpload             ; 02244404 a613f9eb
	strh     r7, [sp, #0x12]          ; 02244408 b271cde1
	mov      r0, #0x1a                ; 0224440C 1a00a0e3
	strh     r0, [sp, #0x14]          ; 02244410 b401cde1
	mov      r0, #2                   ; 02244414 0200a0e3
	mov      r1, #3                   ; 02244418 0310a0e3
	sub      r7, sp, #8               ; 0224441C 08704de2
	ldrh     r3, [sp, #0x12]          ; 02244420 b231dde1
	strh     r1, [r7]                 ; 02244424 b010c7e1
	strh     r0, [sp, #0x16]          ; 02244428 b601cde1
	strh     r1, [sp, #0x10]          ; 0224442C b011cde1
	strh     r3, [r7, #2]             ; 02244430 b230c7e1
	ldrh     r2, [sp, #0x14]          ; 02244434 b421dde1
	add      r4, sp, #0x18            ; 02244438 18408de2
	ldrh     r1, [sp, #0x16]          ; 0224443C b611dde1
	strh     r2, [r7, #4]             ; 02244440 b420c7e1
	mov      r0, r4                   ; 02244444 0400a0e1
	strh     r1, [r7, #6]             ; 02244448 b610c7e1
	ldm      r7, {r1, r2}             ; 0224444C 060097e8
	mov      r3, #1                   ; 02244450 0130a0e3
	bl       Sub_02098D04             ; 02244454 2a52f9eb
	str      r6, [sp, #4]             ; 02244458 04608de5
	ldr      r0, [sl, #0x38]          ; 0224445C 38009ae5
	sub      r6, sp, #0xc             ; 02244460 0c604de2
	str      r0, [sp, #8]             ; 02244464 08008de5
	mov      r3, r6                   ; 02244468 0630a0e1
	mov      r2, #4                   ; 0224446C 0420a0e3
.loc_02244470:
	ldrh     r1, [r4]                 ; 02244470 b010d4e1
	ldrh     r0, [r4, #2]             ; 02244474 b200d4e1
	add      r4, r4, #4               ; 02244478 044084e2
	subs     r2, r2, #1               ; 0224447C 012052e2
	strh     r0, [r3, #2]             ; 02244480 b200c3e1
	strh     r1, [r3], #4             ; 02244484 b410c3e0
	bne      .loc_02244470            ; 02244488 f8ffff1a
	lsl      r0, r5, #0x10            ; 0224448C 0508a0e1
	asr      r0, r0, #0x10            ; 02244490 4008a0e1
	ldm      r6, {r1, r2, r3}         ; 02244494 0e0096e8
	bl       Sub_02098A70             ; 02244498 7451f9eb
	ldrsh    r0, [sl, #0x58]          ; 0224449C f805dae1
	add      r5, r5, #1               ; 022444A0 015085e2
	cmp      r5, r0                   ; 022444A4 000055e1
	blt      .loc_02244258            ; 022444A8 6affffba
.loc_022444AC:
	ldrsh    r1, [sl, #2]             ; 022444AC f210dae1
	mov      r0, sl                   ; 022444B0 0a00a0e1
	bl       Sub_022445F4             ; 022444B4 4e0000eb
	add      sp, sp, #0x7c            ; 022444B8 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022444BC f08fbde8
	.word    0x02173614          ; 022444C0
	.word    0x022610B4          ; 022444C4
	.word    0x022610B0          ; 022444C8
	; func pointer -> Sub_022444DC
	.word    0x022444DC          ; 022444CC
	.word    0x00020065          ; 022444D0
	.word    0x00000B4B          ; 022444D4
	.word    0x022610BC          ; 022444D8


Sub_022444DC::
; General logic (not yet identified)
; arm at 0x022444DC, 0x118 bytes
; calls: Sub_022437B0, Sub_022445F4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 022444DC f8402de9
	ldr      r6, [pc, #0x108]         ; 022444E0 08619fe5
	mov      r1, #2                   ; 022444E4 0210a0e3
	mov      r5, r0                   ; 022444E8 0050a0e1
	ldr      r4, [r6]                 ; 022444EC 004096e5
	bl       Sub_02098704             ; 022444F0 8350f9eb
	cmp      r0, #0                   ; 022444F4 000050e3
	bne      .loc_0224450C            ; 022444F8 0300001a
	ldr      r0, [r4, #0x8c]          ; 022444FC 8c0094e5
	bl       CacheMpu_02098DB4        ; 02244500 2b52f9eb
	cmp      r0, #0                   ; 02244504 000050e3
	beq      .loc_0224452C            ; 02244508 0700000a
.loc_0224450C:
	mov      r0, #2                   ; 0224450C 0200a0e3
	bl       SoundEffectPlay          ; 02244510 2f1ff9eb
	ldr      r0, [r5, #0x30]          ; 02244514 300095e5
	mov      r1, #3                   ; 02244518 0310a0e3
	bl       Sub_0209879C             ; 0224451C 9e50f9eb
	ldr      r0, [r5, #0x30]          ; 02244520 300095e5
	bl       Sub_02098830             ; 02244524 c150f9eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02244528 f880bde8
.loc_0224452C:
	mov      r0, r5                   ; 0224452C 0500a0e1
	mov      r1, #1                   ; 02244530 0110a0e3
	bl       Sub_02098704             ; 02244534 7250f9eb
	cmp      r0, #0                   ; 02244538 000050e3
	bne      .loc_02244550            ; 0224453C 0300001a
	mov      r0, r5                   ; 02244540 0500a0e1
	bl       Sub_02098730             ; 02244544 7950f9eb
	cmp      r0, #0                   ; 02244548 000050e3
	beq      .loc_02244588            ; 0224454C 0d00000a
.loc_02244550:
	ldr      r0, [r4, #0x84]          ; 02244550 840094e5
	cmp      r0, #0                   ; 02244554 000050e3
	beq      .loc_02244568            ; 02244558 0200000a
	bl       PaletteAnimStop          ; 0224455C 971af9eb
	mov      r0, #0                   ; 02244560 0000a0e3
	str      r0, [r4, #0x84]          ; 02244564 840084e5
.loc_02244568:
	mov      r0, #1                   ; 02244568 0100a0e3
	bl       SoundEffectPlay          ; 0224456C 181ff9eb
	ldr      r0, [r5, #0x30]          ; 02244570 300095e5
	mov      r1, #4                   ; 02244574 0410a0e3
	bl       Sub_0209879C             ; 02244578 8750f9eb
	ldr      r0, [r5, #0x30]          ; 0224457C 300095e5
	bl       Sub_02098830             ; 02244580 aa50f9eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02244584 f880bde8
.loc_02244588:
	mov      r0, r5                   ; 02244588 0500a0e1
	bl       Sub_0209877C             ; 0224458C 7a50f9eb
	cmp      r0, #0                   ; 02244590 000050e3
	ldrshne  r1, [r4, #0x4a]          ; 02244594 fa14d411
	ldrne    r0, [r5, #0xc]           ; 02244598 0c009515
	cmpne    r1, r0                   ; 0224459C 00005111
	popeq    {r3, r4, r5, r6, r7, pc} ; 022445A0 f880bd08
	ldr      r7, [r6]                 ; 022445A4 007096e5
	ldrh     r0, [r7, #0xb8]          ; 022445A8 b80bd7e1
	orr      r0, r0, #7               ; 022445AC 070080e3
	strh     r0, [r7, #0xb8]          ; 022445B0 b80bc7e1
	ldr      r0, [r6]                 ; 022445B4 000096e5
	ldr      r1, [r5, #0xc]           ; 022445B8 0c1095e5
	ldr      r0, [r0, #0x30]          ; 022445BC 300090e5
	bl       Sub_020AEDD8             ; 022445C0 04aaf9eb
	strh     r0, [r7, #0xba]          ; 022445C4 ba0bc7e1
	add      r0, r7, #0xb8            ; 022445C8 b80087e2
	bl       Sub_022437B0             ; 022445CC 77fcffeb
	ldr      r1, [r5, #0xc]           ; 022445D0 0c1095e5
	add      r0, r4, #0x48            ; 022445D4 480084e2
	lsl      r1, r1, #0x10            ; 022445D8 0118a0e1
	asr      r1, r1, #0x10            ; 022445DC 4118a0e1
	bl       Sub_022445F4             ; 022445E0 030000eb
	ldr      r0, [r5, #0xc]           ; 022445E4 0c0095e5
	strh     r0, [r4, #0x4a]          ; 022445E8 ba04c4e1
	pop      {r3, r4, r5, r6, r7, pc} ; 022445EC f880bde8
	.word    0x02263950          ; 022445F0


Sub_022445F4::
; Leaf function (calls nothing)
; arm at 0x022445F4, 0x54 bytes
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022445F4 38402de9
	sub      sp, sp, #8               ; 022445F8 08d04de2
	mov      r5, r0                   ; 022445FC 0050a0e1
	ldr      r0, [r5, #0x3c]          ; 02244600 3c0095e5
	mov      r4, r1                   ; 02244604 0140a0e1
	cmp      r0, #0                   ; 02244608 000050e3
	beq      .loc_02244614            ; 0224460C 0000000a
	bl       PaletteAnimStop          ; 02244610 6a1af9eb
.loc_02244614:
	ldr      r0, [pc, #0x28]          ; 02244614 28009fe5
	mov      r2, #1                   ; 02244618 0120a0e3
	str      r0, [sp]                 ; 0224461C 00008de5
	mov      ip, #0x2000              ; 02244620 02caa0e3
	add      r1, r4, #0xb1            ; 02244624 b11084e2
	rsb      r3, r2, #0x8000          ; 02244628 023962e2
	mov      r0, #0x84                ; 0224462C 8400a0e3
	str      ip, [sp, #4]             ; 02244630 04c08de5
	bl       Sub_0208AE98             ; 02244634 171af9eb
	str      r0, [r5, #0x3c]          ; 02244638 3c0085e5
	add      sp, sp, #8               ; 0224463C 08d08de2
	pop      {r3, r4, r5, pc}         ; 02244640 3880bde8
	.word    0x00000842          ; 02244644


Sub_02244648::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02244648, 0x108 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02244648 78402de9
	sub      sp, sp, #0xc             ; 0224464C 0cd04de2
	mov      r5, r0                   ; 02244650 0050a0e1
	ldrsh    r0, [r5]                 ; 02244654 f000d5e1
	cmn      r0, #1                   ; 02244658 010070e3
	addeq    sp, sp, #0xc             ; 0224465C 0cd08d02
	popeq    {r3, r4, r5, r6, pc}     ; 02244660 7880bd08
	ldr      r0, [r5, #0x38]          ; 02244664 380095e5
	bl       Sub_0209889C             ; 02244668 8b50f9eb
	ldr      r0, [r5, #0x3c]          ; 0224466C 3c0095e5
	cmp      r0, #0                   ; 02244670 000050e3
	beq      .loc_0224467C            ; 02244674 0000000a
	bl       PaletteAnimStop          ; 02244678 501af9eb
.loc_0224467C:
	ldr      r0, [r5, #0x40]          ; 0224467C 400095e5
	bl       GfxResourceFree          ; 02244680 e412f9eb
	ldr      r0, [r5, #0x44]          ; 02244684 440095e5
	bl       ObjDestroy               ; 02244688 c501f9eb
	ldrsh    r0, [r5, #0x58]          ; 0224468C f805d5e1
	mov      r4, #0                   ; 02244690 0040a0e3
	cmp      r0, #0                   ; 02244694 000050e3
	ble      .loc_022446D4            ; 02244698 0d0000da
	mov      r6, #0x50                ; 0224469C 5060a0e3
.loc_022446A0:
	add      r0, r5, r4, lsl #2       ; 022446A0 040185e0
	ldr      r0, [r0, #0x20]          ; 022446A4 200090e5
	bl       ObjDestroy               ; 022446A8 bd01f9eb
	add      r0, r5, r4, lsl #2       ; 022446AC 040185e0
	ldr      r0, [r0, #8]             ; 022446B0 080090e5
	bl       ObjDestroy               ; 022446B4 ba01f9eb
	ldr      r0, [r5, #4]             ; 022446B8 040095e5
	mla      r0, r4, r6, r0           ; 022446BC 940620e0
	bl       GfxResourceFree          ; 022446C0 d412f9eb
	ldrsh    r0, [r5, #0x58]          ; 022446C4 f805d5e1
	add      r4, r4, #1               ; 022446C8 014084e2
	cmp      r4, r0                   ; 022446CC 000054e1
	blt      .loc_022446A0            ; 022446D0 f2ffffba
.loc_022446D4:
	ldrh     r1, [r5, #0x48]          ; 022446D4 b814d5e1
	mov      r0, #1                   ; 022446D8 0100a0e3
	bl       Sub_02080EC0             ; 022446DC f7f1f8eb
	ldr      r4, [r5, #0x40]          ; 022446E0 404095e5
	cmp      r4, #0                   ; 022446E4 000054e3
	beq      .loc_022446F0            ; 022446E8 0000000a
	bl       AllocCountDec            ; 022446EC 8fd6f8eb
.loc_022446F0:
	ldr      r0, [pc, #0x54]          ; 022446F0 54009fe5
	mov      r1, r4                   ; 022446F4 0410a0e1
	ldr      r0, [r0]                 ; 022446F8 000090e5
	bl       HeapFree                 ; 022446FC fe8ff7eb
	ldr      r4, [r5, #4]             ; 02244700 044095e5
	cmp      r4, #0                   ; 02244704 000054e3
	beq      .loc_02244710            ; 02244708 0000000a
	bl       AllocCountDec            ; 0224470C 87d6f8eb
.loc_02244710:
	ldr      r0, [pc, #0x34]          ; 02244710 34009fe5
	mov      r1, r4                   ; 02244714 0410a0e1
	ldr      r0, [r0]                 ; 02244718 000090e5
	bl       HeapFree                 ; 0224471C f68ff7eb
	mov      r0, #0                   ; 02244720 0000a0e3
	mov      r1, #0x20                ; 02244724 2010a0e3
	str      r1, [sp]                 ; 02244728 00108de5
	str      r1, [sp, #4]             ; 0224472C 04108de5
	mov      r2, r0                   ; 02244730 0020a0e1
	mov      r3, r0                   ; 02244734 0030a0e1
	mov      r1, #1                   ; 02244738 0110a0e3
	str      r0, [sp, #8]             ; 0224473C 08008de5
	bl       GfxDrawClipped           ; 02244740 6be3f8eb
	add      sp, sp, #0xc             ; 02244744 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 02244748 7880bde8
	.word    0x02173614          ; 0224474C


Sub_02244750::
; Leaf function (calls nothing)
; arm at 0x02244750, 0x190 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 02244750 f0432de9
	sub      sp, sp, #0x4c            ; 02244754 4cd04de2
	mov      r6, r2                   ; 02244758 0260a0e1
	bl       Sub_020AEDD8             ; 0224475C 9da9f9eb
	mov      r4, #0x20                ; 02244760 2040a0e3
	mov      r5, r0                   ; 02244764 0050a0e1
	mov      r1, r4                   ; 02244768 0410a0e1
	mov      r0, #4                   ; 0224476C 0400a0e3
	bl       Sub_020A5494             ; 02244770 4783f9eb
	sub      r1, r4, #0x21            ; 02244774 211044e2
	mov      r4, r0                   ; 02244778 0040a0e1
	cmp      r5, r1                   ; 0224477C 010055e1
	bne      .loc_022447D0            ; 02244780 1200001a
	; ptr 0x022610D0
	ldr      r1, [pc, #0x140]         ; 02244784 40119fe5
	bl       ScriptSub_020A5558       ; 02244788 7283f9eb
	ldr      r7, [pc, #0x13c]         ; 0224478C 3c719fe5
	mov      r0, r7                   ; 02244790 0700a0e1
	bl       Format_021064D8          ; 02244794 4f07fbeb
	mov      r1, r0                   ; 02244798 0010a0e1
	mov      r0, r4                   ; 0224479C 0400a0e1
	bl       ScriptSub_020A5558       ; 022447A0 6c83f9eb
	sub      r0, r7, #2               ; 022447A4 020047e2
	bl       Format_021064D8          ; 022447A8 4a07fbeb
	mov      r1, r0                   ; 022447AC 0010a0e1
	mov      r0, r4                   ; 022447B0 0400a0e1
	bl       ScriptSub_020A5558       ; 022447B4 6783f9eb
	sub      r0, r7, #1               ; 022447B8 010047e2
	bl       Format_021064D8          ; 022447BC 4507fbeb
	mov      r1, r0                   ; 022447C0 0010a0e1
	mov      r0, r4                   ; 022447C4 0400a0e1
	bl       ScriptSub_020A5558       ; 022447C8 6283f9eb
	b        .loc_0224482C            ; 022447CC 160000ea
.loc_022447D0:
	mov      r0, r5                   ; 022447D0 0500a0e1
	bl       ItemGetRecord            ; 022447D4 42a0f9eb
	ldrsh    r0, [r0, #4]             ; 022447D8 f400d0e1
	bl       MsgGetStringBank7        ; 022447DC 2407fbeb
	mov      r1, r0                   ; 022447E0 0010a0e1
	mov      r0, r4                   ; 022447E4 0400a0e1
	bl       ScriptSub_020A5558       ; 022447E8 5a83f9eb
	ldr      r7, [pc, #0xe0]          ; 022447EC e0709fe5
	mov      r0, r7                   ; 022447F0 0700a0e1
	bl       Format_021064D8          ; 022447F4 3707fbeb
	mov      r1, r0                   ; 022447F8 0010a0e1
	mov      r0, r4                   ; 022447FC 0400a0e1
	bl       ScriptSub_020A5558       ; 02244800 5483f9eb
	add      r0, r7, #1               ; 02244804 010087e2
	bl       Format_021064D8          ; 02244808 3207fbeb
	mov      r1, r0                   ; 0224480C 0010a0e1
	mov      r0, r4                   ; 02244810 0400a0e1
	bl       ScriptSub_020A5558       ; 02244814 4f83f9eb
	add      r0, r7, #2               ; 02244818 020087e2
	bl       Format_021064D8          ; 0224481C 2d07fbeb
	mov      r1, r0                   ; 02244820 0010a0e1
	mov      r0, r4                   ; 02244824 0400a0e1
	bl       ScriptSub_020A5558       ; 02244828 4a83f9eb
.loc_0224482C:
	ldr      r1, [pc, #0xa4]          ; 0224482C a4109fe5
	mov      r0, #0                   ; 02244830 0000a0e3
	ldr      r1, [r1]                 ; 02244834 001091e5
	mov      ip, #0xa8                ; 02244838 a8c0a0e3
	add      r3, r1, #0x98            ; 0224483C 983081e2
	ldr      r2, [pc, #0x94]          ; 02244840 94209fe5
	sub      r1, ip, #0xa9            ; 02244844 a9104ce2
	sub      sb, r0, #1               ; 02244848 019040e2
	cmp      r5, r1                   ; 0224484C 010055e1
	mov      r8, #0xd                 ; 02244850 0d80a0e3
	mov      r7, #2                   ; 02244854 0270a0e3
	mov      lr, #8                   ; 02244858 08e0a0e3
	str      r0, [sp]                 ; 0224485C 00008de5
	str      r0, [sp, #4]             ; 02244860 04008de5
	str      r0, [sp, #0x10]          ; 02244864 10008de5
	strb     r0, [sp, #0x1c]          ; 02244868 1c00cde5
	str      r2, [sp, #0x28]          ; 0224486C 28208de5
	orreq    r0, r2, #0x1000          ; 02244870 010a8203
	streq    r0, [sp, #0x28]          ; 02244874 28008d05
	mov      r0, r4                   ; 02244878 0400a0e1
	mov      r1, #0                   ; 0224487C 0010a0e3
	str      sb, [sp, #8]             ; 02244880 08908de5
	strb     r8, [sp, #0xc]           ; 02244884 0c80cde5
	str      r6, [sp, #0x14]          ; 02244888 14608de5
	str      r7, [sp, #0x18]          ; 0224488C 18708de5
	strh     lr, [sp, #0x1e]          ; 02244890 bee1cde1
	strh     ip, [sp, #0x20]          ; 02244894 b0c2cde1
	str      r3, [sp, #0x24]          ; 02244898 24308de5
	str      r4, [sp, #0x2c]          ; 0224489C 2c408de5
	bl       Thunk_020A55F8           ; 022448A0 5483f9eb
	mov      r5, r0                   ; 022448A4 0050a0e1
	mov      r0, r4                   ; 022448A8 0400a0e1
	mov      r1, #1                   ; 022448AC 0110a0e3
	bl       ScriptSub_020A55EC       ; 022448B0 4d83f9eb
	mov      r2, r0                   ; 022448B4 0020a0e1
	add      r0, sp, #0               ; 022448B8 00008de2
	mov      r1, r5                   ; 022448BC 0510a0e1
	bl       MsgWindowOpen            ; 022448C0 7e51f9eb
	add      sp, sp, #0x4c            ; 022448C4 4cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 022448C8 f083bde8
	.word    0x022610D0          ; 022448CC
	.word    0x00001058          ; 022448D0
	.word    0x00001055          ; 022448D4
	.word    0x02263950          ; 022448D8
	.word    0x40050080          ; 022448DC


Sub_022448E0::
; General logic (not yet identified)
; arm at 0x022448E0, 0x114 bytes
; calls: Sub_02244E14
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 022448E0 70402de9
	sub      sp, sp, #0x48            ; 022448E4 48d04de2
	ldr      r1, [pc, #0xec]          ; 022448E8 ec109fe5
	mov      r4, r0                   ; 022448EC 0040a0e1
	ldr      r0, [r1]                 ; 022448F0 000091e5
	mov      r1, #0x148               ; 022448F4 521fa0e3
	mov      r2, #4                   ; 022448F8 0420a0e3
	bl       HeapAlloc                ; 022448FC 728ff7eb
	movs     r6, r0                   ; 02244900 0060b0e1
	beq      .loc_0224490C            ; 02244904 0000000a
	bl       AllocCountInc            ; 02244908 02d6f8eb
.loc_0224490C:
	mov      r5, #1                   ; 0224490C 0150a0e3
	mov      r0, r5                   ; 02244910 0500a0e1
	str      r4, [r6]                 ; 02244914 004086e5
	bl       Sub_02080E98             ; 02244918 5ef1f8eb
	strh     r0, [r6, #0x10]          ; 0224491C b001c6e1
	ldr      r1, [pc, #0xb8]          ; 02244920 b8109fe5
	mov      r0, r5                   ; 02244924 0500a0e1
	bl       Sub_02080DF8             ; 02244928 32f1f8eb
	mov      r4, #0                   ; 0224492C 0040a0e3
	strh     r0, [r6, #0x12]          ; 02244930 b201c6e1
	mov      r0, r4                   ; 02244934 0400a0e1
	bl       Sub_02092E88             ; 02244938 5239f9eb
	mov      r0, r6                   ; 0224493C 0600a0e1
	bl       Sub_02244E14             ; 02244940 330100eb
	; func pointer
	ldr      r0, [pc, #0x98]          ; 02244944 98009fe5
	; func pointer
	ldr      lr, [pc, #0x98]          ; 02244948 98e09fe5
	; func pointer
	ldr      ip, [pc, #0x98]          ; 0224494C 98c09fe5
	mov      r1, #0xa                 ; 02244950 0a10a0e3
	mov      r3, #3                   ; 02244954 0330a0e3
	str      r0, [sp]                 ; 02244958 00008de5
	mov      r0, #0x40                ; 0224495C 4000a0e3
	mov      r2, #0x200               ; 02244960 022ca0e3
	strh     r1, [sp, #0x1a]          ; 02244964 ba11cde1
	strh     r0, [sp, #0x1e]          ; 02244968 be01cde1
	str      lr, [sp, #4]             ; 0224496C 04e08de5
	str      ip, [sp, #8]             ; 02244970 08c08de5
	str      r6, [sp, #0xc]           ; 02244974 0c608de5
	str      r4, [sp, #0x10]          ; 02244978 10408de5
	str      r5, [sp, #0x14]          ; 0224497C 14508de5
	strh     r3, [sp, #0x1c]          ; 02244980 bc31cde1
	strh     r5, [sp, #0x20]          ; 02244984 b052cde1
	strh     r2, [sp, #0x18]          ; 02244988 b821cde1
	ldrsh    r2, [r6, #0xc8]          ; 0224498C f82cd6e1
	mov      r1, #4                   ; 02244990 0410a0e3
	add      r0, sp, #0               ; 02244994 00008de2
	strh     r2, [sp, #0x22]          ; 02244998 b222cde1
	strh     r5, [sp, #0x24]          ; 0224499C b452cde1
	strh     r4, [sp, #0x28]          ; 022449A0 b842cde1
	strh     r4, [sp, #0x2a]          ; 022449A4 ba42cde1
	strh     r4, [sp, #0x2c]          ; 022449A8 bc42cde1
	strh     r1, [sp, #0x26]          ; 022449AC b612cde1
	ldrh     r1, [r6, #0x12]          ; 022449B0 b211d6e1
	add      r1, r1, #1               ; 022449B4 011081e2
	strh     r1, [sp, #0x34]          ; 022449B8 b413cde1
	str      r3, [sp, #0x30]          ; 022449BC 30308de5
	bl       Sub_02092ECC             ; 022449C0 4139f9eb
	bl       Sub_02092EF8             ; 022449C4 4b39f9eb
	ldr      r0, [pc, #0x20]          ; 022449C8 20009fe5
	ldr      r0, [r0]                 ; 022449CC 000090e5
	str      r6, [r0, #0xb4]          ; 022449D0 b46080e5
	add      sp, sp, #0x48            ; 022449D4 48d08de2
	pop      {r4, r5, r6, pc}         ; 022449D8 7080bde8
	.word    0x02173614          ; 022449DC
	.word    0x00000186          ; 022449E0
	; func pointer -> Sub_022449F4
	.word    0x022449F4          ; 022449E4
	; func pointer -> Sub_02244A60
	.word    0x02244A60          ; 022449E8
	; func pointer -> Sub_02244A84
	.word    0x02244A84          ; 022449EC
	.word    0x02263950          ; 022449F0


Sub_022449F4::
; General logic (not yet identified)
; arm at 0x022449F4, 0x6C bytes
; calls: Sub_02244A98
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 022449F4 10402de9
	sub      sp, sp, #0x28            ; 022449F8 28d04de2
	bl       Sub_02093754             ; 022449FC 543bf9eb
	mov      r4, r0                   ; 02244A00 0040a0e1
	bl       Sub_02244A98             ; 02244A04 230000eb
	ldr      r3, [pc, #0x4c]          ; 02244A08 4c309fe5
	mov      r1, #0                   ; 02244A0C 0010a0e3
	mov      ip, #0xa8                ; 02244A10 a8c0a0e3
	mov      r0, #8                   ; 02244A14 0800a0e3
	mov      r2, #5                   ; 02244A18 0520a0e3
	str      r3, [sp, #4]             ; 02244A1C 04308de5
	mov      r3, #1                   ; 02244A20 0130a0e3
	str      r0, [sp, #8]             ; 02244A24 08008de5
	strb     r2, [sp, #0x1c]          ; 02244A28 1c20cde5
	strb     r3, [sp, #0x1d]          ; 02244A2C 1d30cde5
	add      r0, sp, #4               ; 02244A30 04008de2
	str      r1, [sp, #0x14]          ; 02244A34 14108de5
	str      ip, [sp, #0xc]           ; 02244A38 0cc08de5
	str      r0, [sp]                 ; 02244A3C 00008de5
	mov      r2, r1                   ; 02244A40 0120a0e1
	mov      r3, r1                   ; 02244A44 0130a0e1
	add      r0, ip, #0xb00           ; 02244A48 0b0c8ce2
	bl       ObjCreate                ; 02244A4C d6fff8eb
	str      r0, [r4, #0x144]         ; 02244A50 440184e5
	add      sp, sp, #0x28            ; 02244A54 28d08de2
	pop      {r4, pc}                 ; 02244A58 1080bde8
	.word    0x00020065          ; 02244A5C


Sub_02244A60::
; General logic (not yet identified)
; arm at 0x02244A60, 0x24 bytes
; calls: Sub_02244A98
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02244A60 08402de9
	mov      r0, #2                   ; 02244A64 0200a0e3
	mov      r1, #0xc8                ; 02244A68 c810a0e3
	bl       Sub_0209376C             ; 02244A6C 3e3bf9eb
	bl       Sub_020936E4             ; 02244A70 1b3bf9eb
	cmp      r0, #0                   ; 02244A74 000050e3
	popeq    {r3, pc}                 ; 02244A78 0880bd08
	bl       Sub_02244A98             ; 02244A7C 050000eb
	pop      {r3, pc}                 ; 02244A80 0880bde8


Sub_02244A84::
; Leaf function (calls nothing)
; arm at 0x02244A84, 0x14 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02244A84 08402de9
	bl       Sub_02093754             ; 02244A88 313bf9eb
	ldr      r0, [r0, #0x144]         ; 02244A8C 440190e5
	bl       ObjDestroy               ; 02244A90 c300f9eb
	pop      {r3, pc}                 ; 02244A94 0880bde8


Sub_02244A98::
; Contains a loop
; arm at 0x02244A98, 0x1E4 bytes
; calls: Sub_022437B0
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02244A98 f84f2de9
	sub      sp, sp, #0x10            ; 02244A9C 10d04de2
	bl       Sub_02093754             ; 02244AA0 2b3bf9eb
	mov      r7, r0                   ; 02244AA4 0070a0e1
	add      r0, sp, #0xe             ; 02244AA8 0e008de2
	add      r1, sp, #0xc             ; 02244AAC 0c108de2
	add      r2, sp, #0xa             ; 02244AB0 0a208de2
	bl       Sub_0209310C             ; 02244AB4 9439f9eb
	ldrsh    r0, [sp, #0xe]           ; 02244AB8 fe00dde1
	mov      r8, #0                   ; 02244ABC 0080a0e3
	cmp      r0, #0                   ; 02244AC0 000050e3
	ble      .loc_02244C2C            ; 02244AC4 580000da
	mov      r5, #0xc                 ; 02244AC8 0c50a0e3
	mov      r6, #0xd                 ; 02244ACC 0d60a0e3
	mov      fp, r8                   ; 02244AD0 08b0a0e1
	mov      r4, #1                   ; 02244AD4 0140a0e3
.loc_02244AD8:
	ldrsh    r0, [sp, #0xc]           ; 02244AD8 fc00dde1
	add      sl, r7, r8               ; 02244ADC 08a087e0
	add      r0, sl, r0               ; 02244AE0 00008ae0
	ldrsb    r0, [r0, #0x14]          ; 02244AE4 d401d0e1
	cmp      r0, #0                   ; 02244AE8 000050e3
	mov      r0, r8                   ; 02244AEC 0800a0e1
	beq      .loc_02244AFC            ; 02244AF0 0100000a
	mov      r1, r6                   ; 02244AF4 0610a0e1
	b        .loc_02244B00            ; 02244AF8 000000ea
.loc_02244AFC:
	mov      r1, r5                   ; 02244AFC 0510a0e1
.loc_02244B00:
	bl       Sub_0209320C             ; 02244B00 c139f9eb
	ldrsh    r1, [sp, #0xc]           ; 02244B04 fc10dde1
	ldr      r0, [r7, #4]             ; 02244B08 040097e5
	add      r1, r8, r1               ; 02244B0C 011088e0
	bl       Thunk_020A55F8           ; 02244B10 b882f9eb
	str      r0, [sp]                 ; 02244B14 00008de5
	ldrsh    r3, [sp, #0xc]           ; 02244B18 fc30dde1
	mov      r0, r8                   ; 02244B1C 0800a0e1
	mov      r1, fp                   ; 02244B20 0b10a0e1
	add      r3, sl, r3               ; 02244B24 03308ae0
	ldrsb    r3, [r3, #0x14]          ; 02244B28 d431d3e1
	mov      r2, #0x18                ; 02244B2C 1820a0e3
	bl       Sub_02093398             ; 02244B30 183af9eb
	ldrsh    r1, [sp, #0xc]           ; 02244B34 fc10dde1
	ldr      r0, [r7, #8]             ; 02244B38 080097e5
	add      r1, r8, r1               ; 02244B3C 011088e0
	bl       Sub_020A5580             ; 02244B40 8e82f9eb
	ldrsh    r1, [sp, #0xc]           ; 02244B44 fc10dde1
	ldr      r0, [r7, #8]             ; 02244B48 080097e5
	add      sb, sl, r1               ; 02244B4C 01908ae0
	add      r1, r8, r1               ; 02244B50 011088e0
	bl       Thunk_020A55F8           ; 02244B54 a782f9eb
	mov      r1, r0                   ; 02244B58 0010a0e1
	add      r0, sb, #0x100           ; 02244B5C 010c89e2
	ldrsb    r3, [sb, #0xca]          ; 02244B60 da3cd9e1
	ldrsb    r0, [r0, #6]             ; 02244B64 d600d0e1
	mov      r2, r4                   ; 02244B68 0420a0e1
	sub      r0, r3, r0               ; 02244B6C 000043e0
	lsl      r0, r0, #0x10            ; 02244B70 0008a0e1
	asr      r0, r0, #0x10            ; 02244B74 4008a0e1
	bl       Sub_02093534             ; 02244B78 6d3af9eb
	ldrsh    r1, [sp, #0xc]           ; 02244B7C fc10dde1
	ldr      r0, [r7, #8]             ; 02244B80 080097e5
	add      r1, r8, r1               ; 02244B84 011088e0
	bl       Thunk_020A55F8           ; 02244B88 9a82f9eb
	str      r0, [sp]                 ; 02244B8C 00008de5
	ldrsh    r3, [sp, #0xc]           ; 02244B90 fc30dde1
	mov      r0, r8                   ; 02244B94 0800a0e1
	mov      r1, r4                   ; 02244B98 0410a0e1
	add      r3, sl, r3               ; 02244B9C 03308ae0
	ldrsb    r3, [r3, #0x14]          ; 02244BA0 d431d3e1
	mov      r2, #0x98                ; 02244BA4 9820a0e3
	bl       Sub_02093398             ; 02244BA8 fa39f9eb
	ldrsh    r1, [sp, #0xc]           ; 02244BAC fc10dde1
	ldr      r0, [r7, #0xc]           ; 02244BB0 0c0097e5
	add      r1, r8, r1               ; 02244BB4 011088e0
	bl       Sub_020A5580             ; 02244BB8 7082f9eb
	ldrsh    r1, [sp, #0xc]           ; 02244BBC fc10dde1
	ldr      r0, [r7, #0xc]           ; 02244BC0 0c0097e5
	add      r1, r8, r1               ; 02244BC4 011088e0
	bl       Thunk_020A55F8           ; 02244BC8 8a82f9eb
	mov      r1, r0                   ; 02244BCC 0010a0e1
	ldrsh    r0, [sp, #0xc]           ; 02244BD0 fc00dde1
	mov      r2, r4                   ; 02244BD4 0420a0e1
	add      r0, sl, r0               ; 02244BD8 00008ae0
	ldrsb    r0, [r0, #0xca]          ; 02244BDC da0cd0e1
	bl       Sub_02093534             ; 02244BE0 533af9eb
	ldrsh    r1, [sp, #0xc]           ; 02244BE4 fc10dde1
	ldr      r0, [r7, #0xc]           ; 02244BE8 0c0097e5
	add      r1, r8, r1               ; 02244BEC 011088e0
	bl       Thunk_020A55F8           ; 02244BF0 8082f9eb
	str      r0, [sp]                 ; 02244BF4 00008de5
	ldrsh    r3, [sp, #0xc]           ; 02244BF8 fc30dde1
	mov      r0, r8                   ; 02244BFC 0800a0e1
	mov      r1, #2                   ; 02244C00 0210a0e3
	add      r3, sl, r3               ; 02244C04 03308ae0
	ldrsb    r3, [r3, #0x14]          ; 02244C08 d431d3e1
	mov      r2, #0xc0                ; 02244C0C c020a0e3
	bl       Sub_02093398             ; 02244C10 e039f9eb
	ldrsh    r1, [sp, #0xe]           ; 02244C14 fe10dde1
	add      r0, r8, #1               ; 02244C18 010088e2
	lsl      r0, r0, #0x10            ; 02244C1C 0008a0e1
	cmp      r1, r0, asr #16          ; 02244C20 400851e1
	asr      r8, r0, #0x10            ; 02244C24 4088a0e1
	bgt      .loc_02244AD8            ; 02244C28 aaffffca
.loc_02244C2C:
	ldr      r1, [pc, #0x44]          ; 02244C2C 44109fe5
	add      r0, sp, #8               ; 02244C30 08008de2
	ldr      r4, [r1]                 ; 02244C34 004091e5
	add      r1, sp, #6               ; 02244C38 06108de2
	add      r2, sp, #4               ; 02244C3C 04208de2
	bl       Sub_0209310C             ; 02244C40 3139f9eb
	ldrh     r1, [r4, #0xb8]          ; 02244C44 b81bd4e1
	add      r0, r4, #0xb8            ; 02244C48 b80084e2
	orr      r1, r1, #7               ; 02244C4C 071081e3
	strh     r1, [r4, #0xb8]          ; 02244C50 b81bc4e1
	ldrsh    r2, [sp, #6]             ; 02244C54 f620dde1
	ldrsh    r1, [sp, #4]             ; 02244C58 f410dde1
	add      r1, r2, r1               ; 02244C5C 011082e0
	add      r1, r7, r1, lsl #1       ; 02244C60 811087e0
	ldrsh    r1, [r1, #0x50]          ; 02244C64 f015d1e1
	strh     r1, [r4, #0xba]          ; 02244C68 ba1bc4e1
	bl       Sub_022437B0             ; 02244C6C cffaffeb
	add      sp, sp, #0x10            ; 02244C70 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02244C74 f88fbde8
	.word    0x02263950          ; 02244C78


Sub_02244C7C::
; Contains a loop
; arm at 0x02244C7C, 0x198 bytes
; calls: Sub_02244F10
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02244C7C f8402de9
	ldr      r7, [pc, #0x170]         ; 02244C80 70719fe5
	ldr      r5, [r7]                 ; 02244C84 005097e5
	ldr      r6, [r5, #0xb4]          ; 02244C88 b46095e5
	bl       Thunk_020930E4           ; 02244C8C 1439f9eb
	cmp      r0, #0                   ; 02244C90 000050e3
	bne      .loc_02244CD0            ; 02244C94 0d00001a
	mov      r0, r6                   ; 02244C98 0600a0e1
	bl       Sub_02244F10             ; 02244C9C 9b0000eb
	ldrh     r1, [r6, #0x10]          ; 02244CA0 b011d6e1
	mov      r0, #1                   ; 02244CA4 0100a0e3
	bl       Sub_02080EC0             ; 02244CA8 84f0f8eb
	cmp      r6, #0                   ; 02244CAC 000056e3
	beq      .loc_02244CB8            ; 02244CB0 0000000a
	bl       AllocCountDec            ; 02244CB4 1dd5f8eb
.loc_02244CB8:
	ldr      r0, [pc, #0x13c]         ; 02244CB8 3c019fe5
	mov      r1, r6                   ; 02244CBC 0610a0e1
	ldr      r0, [r0]                 ; 02244CC0 000090e5
	bl       HeapFree                 ; 02244CC4 8c8ef7eb
	mov      r0, #1                   ; 02244CC8 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02244CCC f880bde8
.loc_02244CD0:
	bl       Sub_020931C0             ; 02244CD0 3a39f9eb
	mov      r4, r0                   ; 02244CD4 0040a0e1
	mvn      r1, #2                   ; 02244CD8 0210e0e3
	cmp      r4, r1                   ; 02244CDC 010054e1
	beq      .loc_02244D0C            ; 02244CE0 0900000a
	add      r0, r1, #1               ; 02244CE4 010081e2
	cmp      r4, r0                   ; 02244CE8 000054e1
	add      r0, r1, #2               ; 02244CEC 020081e2
	beq      .loc_02244D00            ; 02244CF0 0200000a
	cmp      r4, r0                   ; 02244CF4 000054e1
	beq      .loc_02244DF0            ; 02244CF8 3c00000a
	b        .loc_02244D30            ; 02244CFC 0b0000ea
.loc_02244D00:
	strh     r0, [r5, #0xa2]          ; 02244D00 b20ac5e1
	bl       Sub_02092F3C             ; 02244D04 8c38f9eb
	b        .loc_02244DF0            ; 02244D08 380000ea
.loc_02244D0C:
	ldr      r0, [r6, #0x144]         ; 02244D0C 440196e5
	bl       CacheMpu_02098DB4        ; 02244D10 2750f9eb
	cmp      r0, #0                   ; 02244D14 000050e3
	beq      .loc_02244DF0            ; 02244D18 3400000a
	mov      r4, #2                   ; 02244D1C 0240a0e3
	mov      r0, r4                   ; 02244D20 0400a0e1
	bl       SoundEffectPlay          ; 02244D24 2a1df9eb
	sub      r0, r4, #3               ; 02244D28 030044e2
	b        .loc_02244D00            ; 02244D2C f3ffffea
.loc_02244D30:
	add      r0, r6, r4               ; 02244D30 040086e0
	ldrsb    r0, [r0, #0x14]          ; 02244D34 d401d0e1
	cmp      r0, #0                   ; 02244D38 000050e3
	bne      .loc_02244D68            ; 02244D3C 0900001a
	ldrsh    r1, [r5, #0x4a]          ; 02244D40 fa14d5e1
	ldr      r0, [r6]                 ; 02244D44 000096e5
	bl       Sub_020AEE78             ; 02244D48 4aa8f9eb
	add      r0, r6, r4, lsl #1       ; 02244D4C 840086e0
	ldrsh    r1, [r0, #0x50]          ; 02244D50 f015d0e1
	ldr      r0, [r6]                 ; 02244D54 000096e5
	bl       Sub_020AED50             ; 02244D58 fca7f9eb
	add      r0, r6, r4, lsl #1       ; 02244D5C 840086e0
	ldrsh    r0, [r0, #0x50]          ; 02244D60 f005d0e1
	b        .loc_02244D00            ; 02244D64 e5ffffea
.loc_02244D68:
	add      r0, r6, r4, lsl #1       ; 02244D68 840086e0
	ldrsh    r1, [r0, #0x50]          ; 02244D6C f015d0e1
	ldr      r0, [r6]                 ; 02244D70 000096e5
	bl       Sub_020AEFC8             ; 02244D74 93a8f9eb
	cmp      r1, #0                   ; 02244D78 000051e3
	cmpeq    r0, #0                   ; 02244D7C 00005003
	beq      .loc_02244D98            ; 02244D80 0400000a
	mov      r0, #1                   ; 02244D84 0100a0e3
	bl       Sub_020930A8             ; 02244D88 c638f9eb
	ldr      r0, [r7]                 ; 02244D8C 000097e5
	ldr      r1, [pc, #0x68]          ; 02244D90 68109fe5
	b        .loc_02244DD0            ; 02244D94 0d0000ea
.loc_02244D98:
	add      r0, r6, r4, lsl #1       ; 02244D98 840086e0
	ldrsh    r1, [r0, #0x50]          ; 02244D9C f015d0e1
	ldr      r0, [r6]                 ; 02244DA0 000096e5
	bl       Sub_020AF070             ; 02244DA4 b1a8f9eb
	cmp      r0, #0                   ; 02244DA8 000050e3
	mov      r0, #1                   ; 02244DAC 0100a0e3
	beq      .loc_02244DC4            ; 02244DB0 0300000a
	bl       Sub_020930A8             ; 02244DB4 bb38f9eb
	ldr      r0, [r7]                 ; 02244DB8 000097e5
	ldr      r1, [pc, #0x40]          ; 02244DBC 40109fe5
	b        .loc_02244DD0            ; 02244DC0 020000ea
.loc_02244DC4:
	bl       Sub_020930A8             ; 02244DC4 b738f9eb
	ldr      r0, [r7]                 ; 02244DC8 000097e5
	ldr      r1, [pc, #0x34]          ; 02244DCC 34109fe5
.loc_02244DD0:
	str      r1, [r0, #0x2c]          ; 02244DD0 2c1080e5
	ldr      r0, [pc, #0x1c]          ; 02244DD4 1c009fe5
	ldr      r3, [pc, #0x2c]          ; 02244DD8 2c309fe5
	ldr      r2, [r0]                 ; 02244DDC 002090e5
	ldr      r1, [pc, #0x28]          ; 02244DE0 28109fe5
	str      r3, [r2, #0x24]          ; 02244DE4 243082e5
	ldr      r0, [r0]                 ; 02244DE8 000090e5
	str      r1, [r0, #0x28]          ; 02244DEC 281080e5
.loc_02244DF0:
	mov      r0, #0                   ; 02244DF0 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02244DF4 f880bde8
	.word    0x02263950          ; 02244DF8
	.word    0x02173614          ; 02244DFC
	.word    0x0000104F          ; 02244E00
	.word    0x0000104A          ; 02244E04
	.word    0x00001048          ; 02244E08
	.word    0x00000708          ; 02244E0C
	.word    0x00000322          ; 02244E10


Sub_02244E14::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02244E14, 0xFC bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02244E14 f0472de9
	mov      r5, #0x3c                ; 02244E18 3c50a0e3
	mov      sl, r0                   ; 02244E1C 00a0a0e1
	mov      r0, r5                   ; 02244E20 0500a0e1
	mov      r1, #0x20                ; 02244E24 2010a0e3
	bl       Sub_020A5494             ; 02244E28 9981f9eb
	mov      r4, #8                   ; 02244E2C 0840a0e3
	str      r0, [sl, #4]             ; 02244E30 04008ae5
	mov      r0, r5                   ; 02244E34 0500a0e1
	mov      r1, r4                   ; 02244E38 0410a0e1
	bl       Sub_020A5494             ; 02244E3C 9481f9eb
	str      r0, [sl, #8]             ; 02244E40 08008ae5
	mov      r0, r5                   ; 02244E44 0500a0e1
	mov      r1, r4                   ; 02244E48 0410a0e1
	bl       Sub_020A5494             ; 02244E4C 9081f9eb
	mov      r8, #0                   ; 02244E50 0080a0e3
	ldr      r4, [pc, #0xb0]          ; 02244E54 b0409fe5
	str      r0, [sl, #0xc]           ; 02244E58 0c008ae5
	mov      r7, #0xe2                ; 02244E5C e270a0e3
	mov      r5, #1                   ; 02244E60 0150a0e3
	mov      r6, r8                   ; 02244E64 0860a0e1
.loc_02244E68:
	mov      r0, r7                   ; 02244E68 0700a0e1
	bl       InventoryGetCountB       ; 02244E6C 52a1f9eb
	cmp      r0, #0                   ; 02244E70 000050e3
	ble      .loc_02244EF0            ; 02244E74 1d0000da
	add      sb, sl, r8               ; 02244E78 08908ae0
	strb     r0, [sb, #0xca]          ; 02244E7C ca00c9e5
	mov      r0, r7                   ; 02244E80 0700a0e1
	bl       Sub_020AEDA8             ; 02244E84 c7a7f9eb
	strb     r0, [sb, #0x106]         ; 02244E88 0601c9e5
	add      r1, sl, r8, lsl #1       ; 02244E8C 88108ae0
	mov      r0, r7                   ; 02244E90 0700a0e1
	strh     r7, [r1, #0x50]          ; 02244E94 b075c1e1
	bl       ItemGetRecord            ; 02244E98 919ef9eb
	ldrsh    r0, [r0, #4]             ; 02244E9C f400d0e1
	bl       MsgGetStringBank7        ; 02244EA0 7305fbeb
	mov      r2, r0                   ; 02244EA4 0020a0e1
	ldr      r0, [sl, #4]             ; 02244EA8 04009ae5
	mov      r1, r8                   ; 02244EAC 0810a0e1
	bl       Sub_020A55A4             ; 02244EB0 bb81f9eb
	ldrsb    r1, [sb, #0xca]          ; 02244EB4 da1cd9e1
	add      r0, sb, #0x100           ; 02244EB8 010c89e2
	ldrsb    r0, [r0, #6]             ; 02244EBC d600d0e1
	cmp      r1, r0                   ; 02244EC0 000051e1
	ble      .loc_02244EE0            ; 02244EC4 050000da
	ldr      r0, [sl]                 ; 02244EC8 00009ae5
	mov      r1, r7                   ; 02244ECC 0710a0e1
	bl       Sub_020AF070             ; 02244ED0 66a8f9eb
	cmp      r0, #0                   ; 02244ED4 000050e3
	strbeq   r6, [sb, #0x14]          ; 02244ED8 1460c905
	beq      .loc_02244EE4            ; 02244EDC 0000000a
.loc_02244EE0:
	strb     r5, [sb, #0x14]          ; 02244EE0 1450c9e5
.loc_02244EE4:
	add      r0, r8, #1               ; 02244EE4 010088e2
	lsl      r0, r0, #0x10            ; 02244EE8 0008a0e1
	asr      r8, r0, #0x10            ; 02244EEC 4088a0e1
.loc_02244EF0:
	add      r0, r7, #1               ; 02244EF0 010087e2
	lsl      r0, r0, #0x10            ; 02244EF4 0008a0e1
	cmp      r4, r0, asr #16          ; 02244EF8 400854e1
	asr      r7, r0, #0x10            ; 02244EFC 4078a0e1
	bge      .loc_02244E68            ; 02244F00 d8ffffaa
	strh     r8, [sl, #0xc8]          ; 02244F04 b88ccae1
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02244F08 f087bde8
	.word    0x0000011D          ; 02244F0C


Sub_02244F10::
; Leaf function (calls nothing)
; arm at 0x02244F10, 0x24 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02244F10 10402de9
	mov      r4, r0                   ; 02244F14 0040a0e1
	ldr      r0, [r4, #4]             ; 02244F18 040094e5
	bl       Sub_020A5530             ; 02244F1C 8381f9eb
	ldr      r0, [r4, #8]             ; 02244F20 080094e5
	bl       Sub_020A5530             ; 02244F24 8181f9eb
	ldr      r0, [r4, #0xc]           ; 02244F28 0c0094e5
	bl       Sub_020A5530             ; 02244F2C 7f81f9eb
	pop      {r4, pc}                 ; 02244F30 1080bde8


Sub_02244F34::
; Leaf function (calls nothing)
; arm at 0x02244F34, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02244F34 10009fe5
	ldr      r0, [r0]                 ; 02244F38 000090e5
	cmp      r0, #0                   ; 02244F3C 000050e3
	moveq    r0, #1                   ; 02244F40 0100a003
	movne    r0, #0                   ; 02244F44 0000a013
	bx       lr                       ; 02244F48 1eff2fe1
	.word    0x02263950          ; 02244F4C


Sub_02244F50::
; Leaf function (calls nothing)
; arm at 0x02244F50, 0x58 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02244F50 38402de9
	ldr      r4, [pc, #0x40]          ; 02244F54 40409fe5
	mov      r5, r0                   ; 02244F58 0050a0e1
	ldr      r0, [r4]                 ; 02244F5C 000094e5
	cmp      r0, #0                   ; 02244F60 000050e3
	popne    {r3, r4, r5, pc}         ; 02244F64 3880bd18
	; func pointer
	ldr      r0, [pc, #0x30]          ; 02244F68 30009fe5
	mov      r1, #0x200               ; 02244F6C 021ca0e3
	bl       TaskCreate               ; 02244F70 2dd0f8eb
	; func pointer
	ldr      r1, [pc, #0x28]          ; 02244F74 28109fe5
	mov      r2, #0                   ; 02244F78 0020a0e3
	str      r1, [r0, #0x10]          ; 02244F7C 101080e5
	str      r2, [r0, #0x20]          ; 02244F80 202080e5
	sub      r1, r2, #1               ; 02244F84 011042e2
	str      r1, [r0, #0x24]          ; 02244F88 241080e5
	str      r2, [r0, #0x1c]          ; 02244F8C 1c2080e5
	str      r5, [r0, #0x30]          ; 02244F90 305080e5
	str      r0, [r4]                 ; 02244F94 000084e5
	pop      {r3, r4, r5, pc}         ; 02244F98 3880bde8
	.word    0x02263950          ; 02244F9C
	; func pointer -> Sub_02244FA8
	.word    0x02244FA8          ; 02244FA0
	; func pointer -> Sub_022456BC
	.word    0x022456BC          ; 02244FA4


Sub_02244FA8::
; General logic (not yet identified)
; arm at 0x02244FA8, 0x45C bytes
; calls: Thunk_022456A8, Sub_02240A94, Sub_02245404, Sub_022437B0, Sub_02245588, Thunk_0223ED08, Sub_0223ED18, Sub_022456D0 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02244FA8 f8402de9
	sub      sp, sp, #0x50            ; 02244FAC 50d04de2
	mov      r7, #0                   ; 02244FB0 0070a0e3
	bl       TaskGetCurrent           ; 02244FB4 61d0f8eb
	mov      r5, r0                   ; 02244FB8 0050a0e1
	ldr      r1, [r5, #0x24]          ; 02244FBC 241095e5
	mvn      r0, #0                   ; 02244FC0 0000e0e3
	cmp      r1, r0                   ; 02244FC4 000051e1
	strne    r1, [r5, #0x20]          ; 02244FC8 20108515
	strne    r0, [r5, #0x24]          ; 02244FCC 24008515
	ldr      r1, [r5, #0x20]          ; 02244FD0 201095e5
	cmp      r1, #0x640               ; 02244FD4 190d51e3
	bgt      .loc_02245040            ; 02244FD8 180000ca
	bge      .loc_022452D4            ; 02244FDC bc0000aa
	cmp      r1, #0xc9                ; 02244FE0 c90051e3
	bgt      .loc_02245014            ; 02244FE4 0a0000ca
	cmp      r1, #0xc8                ; 02244FE8 c80051e3
	blt      .loc_02245004            ; 02244FEC 040000ba
	beq      .loc_022450F0            ; 02244FF0 3e00000a
	cmp      r1, #0xc9                ; 02244FF4 c90051e3
	beq      .loc_02245114            ; 02244FF8 4500000a
	add      sp, sp, #0x50            ; 02244FFC 50d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02245000 f880bde8
.loc_02245004:
	cmp      r1, #0                   ; 02245004 000051e3
	beq      .loc_02245090            ; 02245008 2000000a
	add      sp, sp, #0x50            ; 0224500C 50d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02245010 f880bde8
.loc_02245014:
	ldr      r4, [pc, #0x3d0]         ; 02245014 d0439fe5
	cmp      r1, r4                   ; 02245018 040051e1
	bgt      .loc_0224502C            ; 0224501C 020000ca
	beq      .loc_0224513C            ; 02245020 4500000a
	add      sp, sp, #0x50            ; 02245024 50d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02245028 f880bde8
.loc_0224502C:
	add      r0, r4, #1               ; 0224502C 010084e2
	cmp      r1, r0                   ; 02245030 000051e1
	beq      .loc_0224523C            ; 02245034 8000000a
	add      sp, sp, #0x50            ; 02245038 50d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0224503C f880bde8
.loc_02245040:
	ldr      r0, [pc, #0x3a8]         ; 02245040 a8039fe5
	cmp      r1, r0                   ; 02245044 000051e1
	bgt      .loc_02245064            ; 02245048 050000ca
	bge      .loc_02245364            ; 0224504C c40000aa
	sub      r0, r0, #1               ; 02245050 010040e2
	cmp      r1, r0                   ; 02245054 000051e1
	beq      .loc_022452EC            ; 02245058 a300000a
	add      sp, sp, #0x50            ; 0224505C 50d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02245060 f880bde8
.loc_02245064:
	ldr      r0, [pc, #0x388]         ; 02245064 88039fe5
	cmp      r1, r0                   ; 02245068 000051e1
	bgt      .loc_0224507C            ; 0224506C 020000ca
	beq      .loc_022453B4            ; 02245070 cf00000a
	add      sp, sp, #0x50            ; 02245074 50d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02245078 f880bde8
.loc_0224507C:
	add      r0, r0, #1               ; 0224507C 010080e2
	cmp      r1, r0                   ; 02245080 000051e1
	beq      .loc_022453CC            ; 02245084 d000000a
	add      sp, sp, #0x50            ; 02245088 50d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0224508C f880bde8
.loc_02245090:
	bl       Thunk_022456A8           ; 02245090 840100eb
	mov      r0, #2                   ; 02245094 0200a0e3
	mov      r1, #0                   ; 02245098 0010a0e3
	bl       Sub_02240A94             ; 0224509C 7ceeffeb
	ldr      r0, [r5, #0x30]          ; 022450A0 300095e5
	bl       Sub_02245404             ; 022450A4 d60000eb
	bl       Sub_02093754             ; 022450A8 a939f9eb
	mov      r4, r0                   ; 022450AC 0040a0e1
	ldrsh    r0, [r4]                 ; 022450B0 f000d4e1
	strh     r0, [r5, #0xb8]          ; 022450B4 b80bc5e1
	ldrsh    r1, [r4, #0x4c]          ; 022450B8 fc14d4e1
	ldrsh    r0, [r4]                 ; 022450BC f000d4e1
	lsl      r1, r1, #0x18            ; 022450C0 011ca0e1
	asr      r1, r1, #0x18            ; 022450C4 411ca0e1
	bl       Sub_020AEC08             ; 022450C8 cea6f9eb
	strh     r0, [r5, #0xba]          ; 022450CC ba0bc5e1
	ldrsh    r1, [r4, #0x4c]          ; 022450D0 fc14d4e1
	add      r0, r5, #0xb8            ; 022450D4 b80085e2
	strh     r1, [r5, #0xbc]          ; 022450D8 bc1bc5e1
	bl       Sub_022437B0             ; 022450DC b3f9ffeb
	mov      r0, #0xc8                ; 022450E0 c800a0e3
	add      sp, sp, #0x50            ; 022450E4 50d08de2
	str      r0, [r5, #0x24]          ; 022450E8 240085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 022450EC f880bde8
.loc_022450F0:
	ldr      r0, [r5, #0xb4]          ; 022450F0 b40095e5
	mov      r1, #2                   ; 022450F4 0210a0e3
	ldr      r0, [r0, #0xc8]          ; 022450F8 c80090e5
	bl       ObjFlagsClear            ; 022450FC eafff8eb
	ldr      r0, [r5, #0x20]          ; 02245100 200095e5
	add      sp, sp, #0x50            ; 02245104 50d08de2
	add      r0, r0, #1               ; 02245108 010080e2
	str      r0, [r5, #0x24]          ; 0224510C 240085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02245110 f880bde8
.loc_02245114:
	bl       Sub_02245588             ; 02245114 1b0100eb
	cmp      r0, #0                   ; 02245118 000050e3
	addeq    sp, sp, #0x50            ; 0224511C 50d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 02245120 f880bd08
	ldr      r0, [r5, #0xa8]          ; 02245124 a80095e5
	add      sp, sp, #0x50            ; 02245128 50d08de2
	cmn      r0, #1                   ; 0224512C 010070e3
	ldreq    r0, [pc, #0x2bc]         ; 02245130 bc029f05
	streq    r0, [r5, #0x24]          ; 02245134 24008505
	pop      {r3, r4, r5, r6, r7, pc} ; 02245138 f880bde8
.loc_0224513C:
	mov      r0, #3                   ; 0224513C 0300a0e3
	mov      r1, #0x40                ; 02245140 4010a0e3
	bl       Sub_020A5494             ; 02245144 d280f9eb
	mov      r4, r0                   ; 02245148 0040a0e1
	ldr      r0, [r5, #0xa8]          ; 0224514C a80095e5
	bl       Thunk_0223ED08           ; 02245150 ece6ffeb
	ldr      r0, [r0, #4]             ; 02245154 040090e5
	bl       MsgGetStringBank7        ; 02245158 c504fbeb
	mov      r1, r0                   ; 0224515C 0010a0e1
	mov      r0, r7                   ; 02245160 0700a0e1
	bl       MsgNameSlotSet           ; 02245164 f47ff9eb
	ldr      r6, [pc, #0x288]         ; 02245168 88629fe5
	mov      r0, r6                   ; 0224516C 0600a0e1
	bl       Format_021064D8          ; 02245170 d804fbeb
	mov      r1, r0                   ; 02245174 0010a0e1
	mov      r0, r4                   ; 02245178 0400a0e1
	bl       ScriptSub_020A5558       ; 0224517C f580f9eb
	add      r0, r6, #5               ; 02245180 050086e2
	bl       Format_021064D8          ; 02245184 d304fbeb
	mov      r1, r0                   ; 02245188 0010a0e1
	mov      r0, r4                   ; 0224518C 0400a0e1
	bl       ScriptSub_020A5558       ; 02245190 f080f9eb
	add      r0, r6, #0xa             ; 02245194 0a0086e2
	bl       Format_021064D8          ; 02245198 ce04fbeb
	mov      r1, r0                   ; 0224519C 0010a0e1
	mov      r0, r4                   ; 022451A0 0400a0e1
	bl       ScriptSub_020A5558       ; 022451A4 eb80f9eb
	sub      r0, r7, #1               ; 022451A8 010047e2
	str      r0, [sp, #0xc]           ; 022451AC 0c008de5
	add      r0, r5, #0xb0            ; 022451B0 b00085e2
	str      r0, [sp, #0x28]          ; 022451B4 28008de5
	mov      r0, #0x40000001          ; 022451B8 0501a0e3
	str      r0, [sp, #0x2c]          ; 022451BC 2c008de5
	mov      r0, #9                   ; 022451C0 0900a0e3
	strb     r0, [sp, #0x10]          ; 022451C4 1000cde5
	mov      r0, #0xe                 ; 022451C8 0e00a0e3
	strb     r0, [sp, #0x11]          ; 022451CC 1100cde5
	mov      r0, #0xf                 ; 022451D0 0f00a0e3
	strb     r0, [sp, #0x12]          ; 022451D4 1200cde5
	mov      r1, r7                   ; 022451D8 0710a0e1
	mov      r0, r4                   ; 022451DC 0400a0e1
	str      r7, [sp, #4]             ; 022451E0 04708de5
	str      r7, [sp, #8]             ; 022451E4 08708de5
	str      r7, [sp, #0x14]          ; 022451E8 14708de5
	str      r7, [sp, #0x18]          ; 022451EC 18708de5
	str      r4, [sp, #0x30]          ; 022451F0 30408de5
	bl       Thunk_020A55F8           ; 022451F4 ff80f9eb
	mov      r6, r0                   ; 022451F8 0060a0e1
	mov      r0, r4                   ; 022451FC 0400a0e1
	mov      r1, #1                   ; 02245200 0110a0e3
	bl       ScriptSub_020A55EC       ; 02245204 f880f9eb
	mov      r2, r0                   ; 02245208 0020a0e1
	mov      r1, r6                   ; 0224520C 0610a0e1
	add      r0, sp, #4               ; 02245210 04008de2
	bl       MsgWindowOpen            ; 02245214 294ff9eb
	ldr      r0, [r5, #0xb4]          ; 02245218 b40095e5
	mov      r1, #2                   ; 0224521C 0210a0e3
	ldr      r0, [r0, #0xc8]          ; 02245220 c80090e5
	bl       ObjFlagsSet              ; 02245224 96fff8eb
	ldr      r0, [r5, #0x20]          ; 02245228 200095e5
	add      sp, sp, #0x50            ; 0224522C 50d08de2
	add      r0, r0, #1               ; 02245230 010080e2
	str      r0, [r5, #0x24]          ; 02245234 240085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02245238 f880bde8
.loc_0224523C:
	bl       MsgWindowIsClosed        ; 0224523C 4956f9eb
	cmp      r0, #0                   ; 02245240 000050e3
	addeq    sp, sp, #0x50            ; 02245244 50d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 02245248 f880bd08
	ldr      r0, [r5, #0xb0]          ; 0224524C b00095e5
	cmp      r0, #0                   ; 02245250 000050e3
	beq      .loc_0224526C            ; 02245254 0400000a
	cmp      r0, #1                   ; 02245258 010050e3
	moveq    r0, #0x640               ; 0224525C 190da003
	add      sp, sp, #0x50            ; 02245260 50d08de2
	streq    r0, [r5, #0x24]          ; 02245264 24008505
	pop      {r3, r4, r5, r6, r7, pc} ; 02245268 f880bde8
.loc_0224526C:
	ldr      r1, [r5, #0xa8]          ; 0224526C a81095e5
	ldr      r0, [r5, #0x30]          ; 02245270 300095e5
	lsl      r1, r1, #0x18            ; 02245274 011ca0e1
	asr      r1, r1, #0x18            ; 02245278 411ca0e1
	bl       ScriptSub_020AEBBC       ; 0224527C 4ea6f9eb
	ldr      r0, [r5, #0xa8]          ; 02245280 a80095e5
	bl       Sub_0223ED18             ; 02245284 a3e6ffeb
	bl       MusicPlay                ; 02245288 541bf9eb
	ldr      r0, [r5, #0xb4]          ; 0224528C b40095e5
	bl       Sub_022456D0             ; 02245290 0e0100eb
	bl       Sub_0224583C             ; 02245294 680100eb
	ldr      r0, [r5, #0xa8]          ; 02245298 a80095e5
	bl       Thunk_0223ED08           ; 0224529C 99e6ffeb
	ldr      r0, [r0, #4]             ; 022452A0 040090e5
	bl       MsgGetStringBank7        ; 022452A4 7204fbeb
	mov      r1, r0                   ; 022452A8 0010a0e1
	mov      r0, #0                   ; 022452AC 0000a0e3
	bl       MsgNameSlotSet           ; 022452B0 a17ff9eb
	ldr      r2, [pc, #0x140]         ; 022452B4 40219fe5
	add      r1, r4, #0x190           ; 022452B8 191e84e2
	str      r2, [r5, #0x2c]          ; 022452BC 2c2085e5
	mov      r0, #0x640               ; 022452C0 190da0e3
	str      r1, [r5, #0x24]          ; 022452C4 241085e5
	add      sp, sp, #0x50            ; 022452C8 50d08de2
	str      r0, [r5, #0x28]          ; 022452CC 280085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 022452D0 f880bde8
.loc_022452D4:
	mov      r0, #0                   ; 022452D4 0000a0e3
	bl       Sub_020930A8             ; 022452D8 7237f9eb
	mov      r0, #0xc8                ; 022452DC c800a0e3
	add      sp, sp, #0x50            ; 022452E0 50d08de2
	str      r0, [r5, #0x24]          ; 022452E4 240085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 022452E8 f880bde8
.loc_022452EC:
	ldr      r0, [r5, #0xb4]          ; 022452EC b40095e5
	mov      r1, #2                   ; 022452F0 0210a0e3
	ldr      r0, [r0, #0xc8]          ; 022452F4 c80090e5
	bl       ObjFlagsSet              ; 022452F8 61fff8eb
	ldr      r0, [pc, #0xfc]          ; 022452FC fc009fe5
	mov      r1, #0x80                ; 02245300 8010a0e3
	ldr      r0, [r0]                 ; 02245304 000090e5
	mov      r2, #4                   ; 02245308 0420a0e3
	bl       HeapAlloc                ; 0224530C ee8cf7eb
	movs     r4, r0                   ; 02245310 0040b0e1
	beq      .loc_0224531C            ; 02245314 0000000a
	bl       AllocCountInc            ; 02245318 7ed3f8eb
.loc_0224531C:
	str      r4, [r5, #0xc0]          ; 0224531C c04085e5
	ldr      r0, [r5, #0x2c]          ; 02245320 2c0095e5
	bl       Format_021064D8          ; 02245324 6b04fbeb
	ldr      r1, [r5, #0xc0]          ; 02245328 c01095e5
	mov      r2, #0x40                ; 0224532C 4020a0e3
	bl       MsgExpandEscapes         ; 02245330 827df9eb
	ldr      r2, [r5, #0xc0]          ; 02245334 c02095e5
	mov      r0, #0                   ; 02245338 0000a0e3
	str      r2, [sp]                 ; 0224533C 00208de5
	mov      r1, r0                   ; 02245340 0010a0e1
	mov      r2, #0xe                 ; 02245344 0e20a0e3
	mov      r3, #0xf                 ; 02245348 0f30a0e3
	bl       Sub_0209AB84             ; 0224534C 0c56f9eb
	ldr      r0, [r5, #0x20]          ; 02245350 200095e5
	add      sp, sp, #0x50            ; 02245354 50d08de2
	add      r0, r0, #1               ; 02245358 010080e2
	str      r0, [r5, #0x24]          ; 0224535C 240085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02245360 f880bde8
.loc_02245364:
	bl       MsgWindowIsClosed        ; 02245364 ff55f9eb
	cmp      r0, #0                   ; 02245368 000050e3
	addeq    sp, sp, #0x50            ; 0224536C 50d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 02245370 f880bd08
	ldr      r0, [r5, #0xb4]          ; 02245374 b40095e5
	mov      r1, #2                   ; 02245378 0210a0e3
	ldr      r0, [r0, #0xc8]          ; 0224537C c80090e5
	bl       ObjFlagsClear            ; 02245380 49fff8eb
	ldr      r4, [r5, #0xc0]          ; 02245384 c04095e5
	cmp      r4, #0                   ; 02245388 000054e3
	beq      .loc_02245394            ; 0224538C 0000000a
	bl       AllocCountDec            ; 02245390 66d3f8eb
.loc_02245394:
	ldr      r0, [pc, #0x64]          ; 02245394 64009fe5
	mov      r1, r4                   ; 02245398 0410a0e1
	ldr      r0, [r0]                 ; 0224539C 000090e5
	bl       HeapFree                 ; 022453A0 d58cf7eb
	ldr      r0, [r5, #0x28]          ; 022453A4 280095e5
	add      sp, sp, #0x50            ; 022453A8 50d08de2
	str      r0, [r5, #0x24]          ; 022453AC 240085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 022453B0 f880bde8
.loc_022453B4:
	bl       Sub_02243784             ; 022453B4 f2f8ffeb
	ldr      r0, [r5, #0x20]          ; 022453B8 200095e5
	add      sp, sp, #0x50            ; 022453BC 50d08de2
	add      r0, r0, #1               ; 022453C0 010080e2
	str      r0, [r5, #0x24]          ; 022453C4 240085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 022453C8 f880bde8
.loc_022453CC:
	bl       Sub_02243768             ; 022453CC e5f8ffeb
	cmp      r0, #0                   ; 022453D0 000050e3
	addeq    sp, sp, #0x50            ; 022453D4 50d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 022453D8 f880bd08
	mov      r0, r5                   ; 022453DC 0500a0e1
	bl       TaskDelete               ; 022453E0 4ccff8eb
	add      sp, sp, #0x50            ; 022453E4 50d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 022453E8 f880bde8
	.word    0x00000578          ; 022453EC
	.word    0x00000709          ; 022453F0
	.word    0x00002710          ; 022453F4
	.word    0x00001013          ; 022453F8
	.word    0x0000104D          ; 022453FC
	.word    0x02173614          ; 02245400


Sub_02245404::
; General logic (not yet identified)
; arm at 0x02245404, 0x184 bytes
; calls: Sub_022456D0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02245404 f8402de9
	sub      sp, sp, #0x70            ; 02245408 70d04de2
	ldr      r1, [pc, #0x15c]         ; 0224540C 5c119fe5
	mov      r4, r0                   ; 02245410 0040a0e1
	ldr      r0, [r1]                 ; 02245414 000091e5
	mov      r1, #0xcc                ; 02245418 cc10a0e3
	mov      r2, #4                   ; 0224541C 0420a0e3
	bl       HeapAlloc                ; 02245420 a98cf7eb
	movs     r7, r0                   ; 02245424 0070b0e1
	beq      .loc_02245430            ; 02245428 0000000a
	bl       AllocCountInc            ; 0224542C 39d3f8eb
.loc_02245430:
	mov      r6, #1                   ; 02245430 0160a0e3
	mov      r0, r6                   ; 02245434 0600a0e1
	strh     r4, [r7]                 ; 02245438 b040c7e1
	bl       Sub_02080E98             ; 0224543C 95eef8eb
	strh     r0, [r7, #0xc]           ; 02245440 bc00c7e1
	ldr      r1, [pc, #0x128]         ; 02245444 28119fe5
	mov      r0, r6                   ; 02245448 0600a0e1
	bl       Sub_02080DF8             ; 0224544C 69eef8eb
	mov      r4, #9                   ; 02245450 0940a0e3
	strh     r0, [r7, #0xe]           ; 02245454 be00c7e1
	mov      r0, r4                   ; 02245458 0400a0e1
	mov      r1, #0x20                ; 0224545C 2010a0e3
	bl       Sub_020A5494             ; 02245460 0b80f9eb
	mov      r5, #4                   ; 02245464 0450a0e3
	str      r0, [r7, #4]             ; 02245468 040087e5
	mov      r0, r4                   ; 0224546C 0400a0e1
	mov      r1, r5                   ; 02245470 0510a0e1
	bl       Sub_020A5494             ; 02245474 0680f9eb
	str      r0, [r7, #8]             ; 02245478 080087e5
	mov      r0, r7                   ; 0224547C 0700a0e1
	bl       Sub_022456D0             ; 02245480 920000eb
	mov      r4, #0                   ; 02245484 0040a0e3
	mov      r0, r4                   ; 02245488 0400a0e1
	bl       Sub_02092E88             ; 0224548C 7d36f9eb
	; func pointer
	ldr      r0, [pc, #0xe0]          ; 02245490 e0009fe5
	; func pointer
	ldr      r1, [pc, #0xe0]          ; 02245494 e0109fe5
	str      r0, [sp, #0x2c]          ; 02245498 2c008de5
	mov      r0, #0x200               ; 0224549C 020ca0e3
	strh     r0, [sp, #0x40]          ; 022454A0 b004cde1
	mov      r0, #0xa                 ; 022454A4 0a00a0e3
	strh     r0, [sp, #0x42]          ; 022454A8 b204cde1
	mov      r0, #3                   ; 022454AC 0300a0e3
	strh     r0, [sp, #0x44]          ; 022454B0 b404cde1
	mov      r0, #0x40                ; 022454B4 4000a0e3
	str      r1, [sp, #0x28]          ; 022454B8 28108de5
	strh     r0, [sp, #0x46]          ; 022454BC b604cde1
	str      r4, [sp, #0x30]          ; 022454C0 30408de5
	str      r7, [sp, #0x34]          ; 022454C4 34708de5
	str      r4, [sp, #0x38]          ; 022454C8 38408de5
	str      r6, [sp, #0x3c]          ; 022454CC 3c608de5
	strh     r6, [sp, #0x48]          ; 022454D0 b864cde1
	ldrsh    r2, [r7, #0xc4]          ; 022454D4 f42cd7e1
	mov      r0, #6                   ; 022454D8 0600a0e3
	mov      r1, #0x18                ; 022454DC 1810a0e3
	strh     r0, [sp, #0x54]          ; 022454E0 b405cde1
	strh     r5, [sp, #0x4e]          ; 022454E4 be54cde1
	strh     r6, [sp, #0x4c]          ; 022454E8 bc64cde1
	strh     r4, [sp, #0x50]          ; 022454EC b045cde1
	strh     r4, [sp, #0x52]          ; 022454F0 b245cde1
	strh     r2, [sp, #0x4a]          ; 022454F4 ba24cde1
	ldrh     r2, [r7, #0xe]           ; 022454F8 be20d7e1
	add      r0, sp, #0x28            ; 022454FC 28008de2
	str      r1, [sp, #0x58]          ; 02245500 58108de5
	add      r1, r2, #1               ; 02245504 011082e2
	strh     r1, [sp, #0x5c]          ; 02245508 bc15cde1
	bl       Sub_02092ECC             ; 0224550C 6e36f9eb
	bl       Sub_02092EF8             ; 02245510 7836f9eb
	ldr      r1, [pc, #0x64]          ; 02245514 64109fe5
	mov      r0, #8                   ; 02245518 0800a0e3
	str      r1, [sp, #4]             ; 0224551C 04108de5
	str      r0, [sp, #8]             ; 02245520 08008de5
	mov      r0, #0xa8                ; 02245524 a800a0e3
	mov      r1, #5                   ; 02245528 0510a0e3
	str      r0, [sp, #0xc]           ; 0224552C 0c008de5
	strb     r1, [sp, #0x1c]          ; 02245530 1c10cde5
	strb     r6, [sp, #0x1d]          ; 02245534 1d60cde5
	str      r4, [sp, #0x14]          ; 02245538 14408de5
	add      r2, sp, #4               ; 0224553C 04208de2
	str      r2, [sp]                 ; 02245540 00208de5
	add      r0, r0, #0xb00           ; 02245544 0b0c80e2
	mov      r1, r4                   ; 02245548 0410a0e1
	mov      r2, r4                   ; 0224554C 0420a0e1
	mov      r3, r4                   ; 02245550 0430a0e1
	bl       ObjCreate                ; 02245554 14fdf8eb
	str      r0, [r7, #0xc8]          ; 02245558 c80087e5
	ldr      r0, [pc, #0x20]          ; 0224555C 20009fe5
	ldr      r0, [r0]                 ; 02245560 000090e5
	str      r7, [r0, #0xb4]          ; 02245564 b47080e5
	add      sp, sp, #0x70            ; 02245568 70d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0224556C f880bde8
	.word    0x02173614          ; 02245570
	.word    0x00000186          ; 02245574
	; func pointer -> Sub_022457A4
	.word    0x022457A4          ; 02245578
	; func pointer -> Thunk_02245798
	.word    0x02245798          ; 0224557C
	.word    0x00020065          ; 02245580
	.word    0x02263950          ; 02245584


Sub_02245588::
; Contains a loop
; arm at 0x02245588, 0x120 bytes
; calls: Sub_02245768
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02245588 f8402de9
	ldr      r7, [pc, #0x100]         ; 0224558C 00719fe5
	ldr      r6, [r7]                 ; 02245590 006097e5
	ldr      r5, [r6, #0xb4]          ; 02245594 b45096e5
	bl       Thunk_020930E4           ; 02245598 d136f9eb
	cmp      r0, #0                   ; 0224559C 000050e3
	bne      .loc_022455D0            ; 022455A0 0a00001a
	mov      r0, r5                   ; 022455A4 0500a0e1
	bl       Sub_02245768             ; 022455A8 6e0000eb
	cmp      r5, #0                   ; 022455AC 000055e3
	beq      .loc_022455B8            ; 022455B0 0000000a
	bl       AllocCountDec            ; 022455B4 ddd2f8eb
.loc_022455B8:
	ldr      r0, [pc, #0xd8]          ; 022455B8 d8009fe5
	mov      r1, r5                   ; 022455BC 0510a0e1
	ldr      r0, [r0]                 ; 022455C0 000090e5
	bl       HeapFree                 ; 022455C4 4c8cf7eb
	mov      r0, #1                   ; 022455C8 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 022455CC f880bde8
.loc_022455D0:
	bl       Sub_020931C0             ; 022455D0 fa36f9eb
	mov      r4, r0                   ; 022455D4 0040a0e1
	mvn      r1, #2                   ; 022455D8 0210e0e3
	cmp      r4, r1                   ; 022455DC 010054e1
	beq      .loc_0224560C            ; 022455E0 0900000a
	add      r0, r1, #1               ; 022455E4 010081e2
	cmp      r4, r0                   ; 022455E8 000054e1
	add      r0, r1, #2               ; 022455EC 020081e2
	beq      .loc_02245600            ; 022455F0 0200000a
	cmp      r4, r0                   ; 022455F4 000054e1
	beq      .loc_0224568C            ; 022455F8 2300000a
	b        .loc_02245630            ; 022455FC 0b0000ea
.loc_02245600:
	str      r0, [r6, #0xa8]          ; 02245600 a80086e5
	bl       Sub_02092F3C             ; 02245604 4c36f9eb
	b        .loc_0224568C            ; 02245608 1f0000ea
.loc_0224560C:
	ldr      r0, [r5, #0xc8]          ; 0224560C c80095e5
	bl       CacheMpu_02098DB4        ; 02245610 e74df9eb
	cmp      r0, #0                   ; 02245614 000050e3
	beq      .loc_0224568C            ; 02245618 1b00000a
	mov      r4, #2                   ; 0224561C 0240a0e3
	mov      r0, r4                   ; 02245620 0400a0e1
	bl       SoundEffectPlay          ; 02245624 ea1af9eb
	sub      r0, r4, #3               ; 02245628 030044e2
	b        .loc_02245600            ; 0224562C f3ffffea
.loc_02245630:
	add      r0, r5, r4               ; 02245630 040085e0
	ldrsb    r0, [r0, #0x10]          ; 02245634 d001d0e1
	cmp      r0, #0                   ; 02245638 000050e3
	mov      r0, #1                   ; 0224563C 0100a0e3
	bne      .loc_02245664            ; 02245640 0700001a
	bl       Sub_020930A8             ; 02245644 9736f9eb
	add      r0, r5, r4, lsl #1       ; 02245648 840085e0
	ldrsh    r0, [r0, #0x4c]          ; 0224564C fc04d0e1
	ldr      r1, [pc, #0x44]          ; 02245650 44109fe5
	str      r0, [r6, #0xa8]          ; 02245654 a80086e5
	ldr      r0, [r7]                 ; 02245658 000097e5
	str      r1, [r0, #0x24]          ; 0224565C 241080e5
	b        .loc_0224568C            ; 02245660 090000ea
.loc_02245664:
	bl       Sub_020930A8             ; 02245664 8f36f9eb
	ldr      r0, [r7]                 ; 02245668 000097e5
	ldr      r1, [pc, #0x2c]          ; 0224566C 2c109fe5
	ldr      r2, [pc, #0x2c]          ; 02245670 2c209fe5
	str      r1, [r0, #0x2c]          ; 02245674 2c1080e5
	ldr      r0, [r7]                 ; 02245678 000097e5
	mov      r1, #0x640               ; 0224567C 191da0e3
	str      r2, [r0, #0x24]          ; 02245680 242080e5
	ldr      r0, [r7]                 ; 02245684 000097e5
	str      r1, [r0, #0x28]          ; 02245688 281080e5
.loc_0224568C:
	mov      r0, #0                   ; 0224568C 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02245690 f880bde8
	.word    0x02263950          ; 02245694
	.word    0x02173614          ; 02245698
	.word    0x00000578          ; 0224569C
	.word    0x0000104E          ; 022456A0
	.word    0x00000708          ; 022456A4


Thunk_022456A8::
; Thunk/veneer: forwards control to another routine
; arm at 0x022456A8, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 022456A8 04009fe5
	; func pointer
	ldr      ip, [pc, #4]             ; 022456AC 04c09fe5
	bx       ip                       ; 022456B0 1cff2fe1
	.word    0x0000104E          ; 022456B4
	.word    0x02106490          ; 022456B8


Sub_022456BC::
; Leaf function (calls nothing)
; arm at 0x022456BC, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 022456BC 08009fe5
	mov      r1, #0                   ; 022456C0 0010a0e3
	str      r1, [r0]                 ; 022456C4 001080e5
	bx       lr                       ; 022456C8 1eff2fe1
	.word    0x02263950          ; 022456CC


Sub_022456D0::
; Contains a loop
; arm at 0x022456D0, 0x98 bytes
; calls: Thunk_0223ED08
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 022456D0 f0412de9
	mov      r7, #0                   ; 022456D4 0070a0e3
	mov      r8, r0                   ; 022456D8 0080a0e1
	mov      r6, r7                   ; 022456DC 0760a0e1
	mov      r4, #1                   ; 022456E0 0140a0e3
	mov      r5, r7                   ; 022456E4 0750a0e1
.loc_022456E8:
	ldrsh    r0, [r8]                 ; 022456E8 f000d8e1
	lsl      r1, r6, #0x18            ; 022456EC 061ca0e1
	asr      r1, r1, #0x18            ; 022456F0 411ca0e1
	bl       Sub_020AEC08             ; 022456F4 43a5f9eb
	cmp      r0, #0                   ; 022456F8 000050e3
	beq      .loc_0224574C            ; 022456FC 1200000a
	mov      r0, r6                   ; 02245700 0600a0e1
	bl       Thunk_0223ED08           ; 02245704 7fe5ffeb
	add      r1, r8, r7, lsl #1       ; 02245708 871088e0
	strh     r6, [r1, #0x4c]          ; 0224570C bc64c1e1
	ldr      r0, [r0, #4]             ; 02245710 040090e5
	bl       MsgGetStringBank7        ; 02245714 5603fbeb
	mov      r2, r0                   ; 02245718 0020a0e1
	ldr      r0, [r8, #4]             ; 0224571C 040098e5
	mov      r1, r7                   ; 02245720 0710a0e1
	bl       Sub_020A55A4             ; 02245724 9e7ff9eb
	ldrsh    r0, [r8]                 ; 02245728 f000d8e1
	bl       Sub_020AEBE4             ; 0224572C 2ca5f9eb
	cmp      r6, r0                   ; 02245730 000056e1
	add      r0, r8, r7               ; 02245734 070088e0
	strbne   r5, [r0, #0x10]          ; 02245738 1050c015
	strbeq   r4, [r0, #0x10]          ; 0224573C 1040c005
	add      r0, r7, #1               ; 02245740 010087e2
	lsl      r0, r0, #0x10            ; 02245744 0008a0e1
	asr      r7, r0, #0x10            ; 02245748 4078a0e1
.loc_0224574C:
	add      r0, r6, #1               ; 0224574C 010086e2
	lsl      r0, r0, #0x10            ; 02245750 0008a0e1
	asr      r6, r0, #0x10            ; 02245754 4068a0e1
	cmp      r6, #9                   ; 02245758 090056e3
	blt      .loc_022456E8            ; 0224575C e1ffffba
	strh     r7, [r8, #0xc4]          ; 02245760 b47cc8e1
	pop      {r4, r5, r6, r7, r8, pc} ; 02245764 f081bde8


Sub_02245768::
; Leaf function (calls nothing)
; arm at 0x02245768, 0x30 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02245768 10402de9
	mov      r4, r0                   ; 0224576C 0040a0e1
	ldr      r0, [r4, #0xc8]          ; 02245770 c80094e5
	bl       ObjDestroy               ; 02245774 8afdf8eb
	ldr      r0, [r4, #4]             ; 02245778 040094e5
	bl       Sub_020A5530             ; 0224577C 6b7ff9eb
	ldr      r0, [r4, #8]             ; 02245780 080094e5
	bl       Sub_020A5530             ; 02245784 697ff9eb
	ldrh     r1, [r4, #0xc]           ; 02245788 bc10d4e1
	mov      r0, #1                   ; 0224578C 0100a0e3
	bl       Sub_02080EC0             ; 02245790 caedf8eb
	pop      {r4, pc}                 ; 02245794 1080bde8


Thunk_02245798::
; Thunk/veneer: forwards control to another routine
; arm at 0x02245798, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02245798 00c09fe5
	bx       ip                       ; 0224579C 1cff2fe1
	; func pointer -> Sub_0224583C
	.word    0x0224583C          ; 022457A0


Sub_022457A4::
; General logic (not yet identified)
; arm at 0x022457A4, 0x98 bytes
; calls: Sub_022437B0, Sub_0224583C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022457A4 38402de9
	sub      sp, sp, #8               ; 022457A8 08d04de2
	bl       Sub_020936E4             ; 022457AC cc37f9eb
	cmp      r0, #0                   ; 022457B0 000050e3
	addeq    sp, sp, #8               ; 022457B4 08d08d02
	popeq    {r3, r4, r5, pc}         ; 022457B8 3880bd08
	ldr      r0, [pc, #0x74]          ; 022457BC 74009fe5
	ldr      r5, [r0]                 ; 022457C0 005090e5
	bl       Sub_02093754             ; 022457C4 e237f9eb
	mov      r4, r0                   ; 022457C8 0040a0e1
	add      r0, sp, #4               ; 022457CC 04008de2
	add      r1, sp, #2               ; 022457D0 02108de2
	add      r2, sp, #0               ; 022457D4 00208de2
	bl       Sub_0209310C             ; 022457D8 4b36f9eb
	ldrsh    r0, [r4]                 ; 022457DC f000d4e1
	strh     r0, [r5, #0xb8]          ; 022457E0 b80bc5e1
	ldrsh    r2, [sp]                 ; 022457E4 f020dde1
	ldrsh    r1, [sp, #2]             ; 022457E8 f210dde1
	ldrsh    r0, [r4]                 ; 022457EC f000d4e1
	add      r1, r2, r1               ; 022457F0 011082e0
	add      r1, r4, r1, lsl #1       ; 022457F4 811084e0
	ldrsh    r1, [r1, #0x4c]          ; 022457F8 fc14d1e1
	lsl      r1, r1, #0x18            ; 022457FC 011ca0e1
	asr      r1, r1, #0x18            ; 02245800 411ca0e1
	bl       Sub_020AEC08             ; 02245804 ffa4f9eb
	strh     r0, [r5, #0xba]          ; 02245808 ba0bc5e1
	ldrsh    r2, [sp]                 ; 0224580C f020dde1
	ldrsh    r1, [sp, #2]             ; 02245810 f210dde1
	add      r0, r5, #0xb8            ; 02245814 b80085e2
	add      r1, r2, r1               ; 02245818 011082e0
	add      r1, r4, r1, lsl #1       ; 0224581C 811084e0
	ldrsh    r1, [r1, #0x4c]          ; 02245820 fc14d1e1
	strh     r1, [r5, #0xbc]          ; 02245824 bc1bc5e1
	bl       Sub_022437B0             ; 02245828 e0f7ffeb
	bl       Sub_0224583C             ; 0224582C 020000eb
	add      sp, sp, #8               ; 02245830 08d08de2
	pop      {r3, r4, r5, pc}         ; 02245834 3880bde8
	.word    0x02263950          ; 02245838


Sub_0224583C::
; Contains a loop
; arm at 0x0224583C, 0x198 bytes
; calls: Sub_02243B24
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0224583C f04f2de9
	sub      sp, sp, #0xc             ; 02245840 0cd04de2
	bl       Sub_02093754             ; 02245844 c237f9eb
	mov      r8, r0                   ; 02245848 0080a0e1
	add      r0, sp, #8               ; 0224584C 08008de2
	add      r1, sp, #6               ; 02245850 06108de2
	add      r2, sp, #4               ; 02245854 04208de2
	bl       Sub_0209310C             ; 02245858 2b36f9eb
	ldrsh    r0, [sp, #8]             ; 0224585C f800dde1
	mov      sl, #0                   ; 02245860 00a0a0e3
	cmp      r0, #0                   ; 02245864 000050e3
	addle    sp, sp, #0xc             ; 02245868 0cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224586C f08fbdd8
	mov      fp, #0x10                ; 02245870 10b0a0e3
	mov      r7, #0x11                ; 02245874 1170a0e3
	mov      r6, sl                   ; 02245878 0a60a0e1
	mvn      r4, #0                   ; 0224587C 0040e0e3
.loc_02245880:
	ldrsh    r0, [sp, #6]             ; 02245880 f600dde1
	add      sb, r8, sl               ; 02245884 0a9088e0
	add      r0, sb, r0               ; 02245888 000089e0
	ldrsb    r0, [r0, #0x10]          ; 0224588C d001d0e1
	cmp      r0, #0                   ; 02245890 000050e3
	mov      r0, sl                   ; 02245894 0a00a0e1
	beq      .loc_022458A4            ; 02245898 0100000a
	mov      r1, r7                   ; 0224589C 0710a0e1
	b        .loc_022458A8            ; 022458A0 000000ea
.loc_022458A4:
	mov      r1, fp                   ; 022458A4 0b10a0e1
.loc_022458A8:
	bl       Sub_0209320C             ; 022458A8 5736f9eb
	ldrsh    r1, [sp, #6]             ; 022458AC f610dde1
	ldr      r0, [r8, #4]             ; 022458B0 040098e5
	add      r1, sl, r1               ; 022458B4 01108ae0
	bl       Thunk_020A55F8           ; 022458B8 4e7ff9eb
	str      r0, [sp]                 ; 022458BC 00008de5
	ldrsh    r3, [sp, #6]             ; 022458C0 f630dde1
	mov      r0, sl                   ; 022458C4 0a00a0e1
	mov      r1, r6                   ; 022458C8 0610a0e1
	add      r3, sb, r3               ; 022458CC 033089e0
	ldrsb    r3, [r3, #0x10]          ; 022458D0 d031d3e1
	mov      r2, #0x18                ; 022458D4 1820a0e3
	bl       Sub_02093398             ; 022458D8 ae36f9eb
	ldrsh    r1, [sp, #6]             ; 022458DC f610dde1
	ldrsh    r0, [r8]                 ; 022458E0 f000d8e1
	add      r1, sl, r1               ; 022458E4 01108ae0
	add      r1, r8, r1, lsl #1       ; 022458E8 811088e0
	ldrsh    r1, [r1, #0x4c]          ; 022458EC fc14d1e1
	lsl      r1, r1, #0x18            ; 022458F0 011ca0e1
	asr      r1, r1, #0x18            ; 022458F4 411ca0e1
	bl       Sub_020AEC08             ; 022458F8 c2a4f9eb
	ldrsh    r1, [sp, #6]             ; 022458FC f610dde1
	mov      r5, r0                   ; 02245900 0050a0e1
	ldr      r0, [r8, #8]             ; 02245904 080098e5
	add      r1, sl, r1               ; 02245908 01108ae0
	bl       Sub_020A5580             ; 0224590C 1b7ff9eb
	cmp      r5, #0xa                 ; 02245910 0a0055e3
	bge      .loc_02245954            ; 02245914 0e0000aa
	ldrsh    r1, [sp, #6]             ; 02245918 f610dde1
	ldr      r0, [r8, #8]             ; 0224591C 080098e5
	add      r1, sl, r1               ; 02245920 01108ae0
	bl       Thunk_020A55F8           ; 02245924 337ff9eb
	lsl      r2, r5, #0x10            ; 02245928 0528a0e1
	mov      r1, r0                   ; 0224592C 0010a0e1
	asr      r0, r2, #0x10            ; 02245930 4208a0e1
	mov      r2, r6                   ; 02245934 0620a0e1
	bl       Sub_02093534             ; 02245938 fd36f9eb
	ldrsh    r1, [sp, #6]             ; 0224593C f610dde1
	ldr      r0, [r8, #8]             ; 02245940 080098e5
	add      r1, sl, r1               ; 02245944 01108ae0
	bl       Thunk_020A55F8           ; 02245948 2a7ff9eb
	mov      r2, #0x78                ; 0224594C 7820a0e3
	b        .loc_02245960            ; 02245950 020000ea
.loc_02245954:
	mov      r0, #0xbf                ; 02245954 bf00a0e3
	bl       Sub_02243B24             ; 02245958 71f8ffeb
	mov      r2, #0x80                ; 0224595C 8020a0e3
.loc_02245960:
	str      r0, [sp]                 ; 02245960 00008de5
	ldrsh    r3, [sp, #6]             ; 02245964 f630dde1
	mov      r0, sl                   ; 02245968 0a00a0e1
	mov      r1, #1                   ; 0224596C 0110a0e3
	add      r3, sb, r3               ; 02245970 033089e0
	ldrsb    r3, [r3, #0x10]          ; 02245974 d031d3e1
	bl       Sub_02093398             ; 02245978 8636f9eb
	mov      r0, sl                   ; 0224597C 0a00a0e1
	mov      r1, r4                   ; 02245980 0410a0e1
	bl       Sub_02093228             ; 02245984 2736f9eb
	ldrsh    r0, [sp, #6]             ; 02245988 f600dde1
	add      r0, sl, r0               ; 0224598C 00008ae0
	add      r0, r8, r0, lsl #1       ; 02245990 800088e0
	ldrsh    r0, [r0, #0x4c]          ; 02245994 fc04d0e1
	bl       Thunk_020CBC28           ; 02245998 a218faeb
	mov      r1, r0                   ; 0224599C 0010a0e1
	mov      r0, sl                   ; 022459A0 0a00a0e1
	bl       Sub_02093244             ; 022459A4 2636f9eb
	mov      r0, sl                   ; 022459A8 0a00a0e1
	mov      r1, r4                   ; 022459AC 0410a0e1
	bl       Sub_02093260             ; 022459B0 2a36f9eb
	add      r0, sl, #1               ; 022459B4 01008ae2
	lsl      r0, r0, #0x10            ; 022459B8 0008a0e1
	ldrsh    r1, [sp, #8]             ; 022459BC f810dde1
	asr      sl, r0, #0x10            ; 022459C0 40a8a0e1
	cmp      r1, r0, asr #16          ; 022459C4 400851e1
	bgt      .loc_02245880            ; 022459C8 acffffca
	add      sp, sp, #0xc             ; 022459CC 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022459D0 f08fbde8


Sub_022459D4::
; Leaf function (calls nothing)
; arm at 0x022459D4, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 022459D4 10009fe5
	ldr      r0, [r0]                 ; 022459D8 000090e5
	cmp      r0, #0                   ; 022459DC 000050e3
	moveq    r0, #1                   ; 022459E0 0100a003
	movne    r0, #0                   ; 022459E4 0000a013
	bx       lr                       ; 022459E8 1eff2fe1
	.word    0x02263950          ; 022459EC


Sub_022459F0::
; Leaf function (calls nothing)
; arm at 0x022459F0, 0x58 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022459F0 38402de9
	ldr      r4, [pc, #0x40]          ; 022459F4 40409fe5
	mov      r5, r0                   ; 022459F8 0050a0e1
	ldr      r0, [r4]                 ; 022459FC 000094e5
	cmp      r0, #0                   ; 02245A00 000050e3
	popne    {r3, r4, r5, pc}         ; 02245A04 3880bd18
	; func pointer
	ldr      r0, [pc, #0x30]          ; 02245A08 30009fe5
	mov      r1, #0x200               ; 02245A0C 021ca0e3
	bl       TaskCreate               ; 02245A10 85cdf8eb
	; func pointer
	ldr      r1, [pc, #0x28]          ; 02245A14 28109fe5
	mov      r2, #0                   ; 02245A18 0020a0e3
	str      r1, [r0, #0x10]          ; 02245A1C 101080e5
	str      r2, [r0, #0x20]          ; 02245A20 202080e5
	sub      r1, r2, #1               ; 02245A24 011042e2
	str      r1, [r0, #0x24]          ; 02245A28 241080e5
	str      r2, [r0, #0x1c]          ; 02245A2C 1c2080e5
	str      r5, [r0, #0x30]          ; 02245A30 305080e5
	str      r0, [r4]                 ; 02245A34 000084e5
	pop      {r3, r4, r5, pc}         ; 02245A38 3880bde8
	.word    0x02263950          ; 02245A3C
	; func pointer -> Sub_02245A48
	.word    0x02245A48          ; 02245A40
	; func pointer -> Sub_022460F8
	.word    0x022460F8          ; 02245A44


Sub_02245A48::
; General logic (not yet identified)
; arm at 0x02245A48, 0x424 bytes
; calls: Thunk_022460E4, Sub_02240A94, Sub_02245E6C, Sub_022437B0, Sub_02245FF0, Sub_0223ECE8, Sub_02243784, Sub_02243768
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02245A48 f8402de9
	sub      sp, sp, #0x50            ; 02245A4C 50d04de2
	mov      r7, #0                   ; 02245A50 0070a0e3
	bl       TaskGetCurrent           ; 02245A54 b9cdf8eb
	mov      r5, r0                   ; 02245A58 0050a0e1
	ldr      r1, [r5, #0x24]          ; 02245A5C 241095e5
	mvn      r0, #0                   ; 02245A60 0000e0e3
	cmp      r1, r0                   ; 02245A64 000051e1
	strne    r1, [r5, #0x20]          ; 02245A68 20108515
	strne    r0, [r5, #0x24]          ; 02245A6C 24008515
	ldr      r1, [r5, #0x20]          ; 02245A70 201095e5
	cmp      r1, #0x640               ; 02245A74 190d51e3
	bgt      .loc_02245AE0            ; 02245A78 180000ca
	bge      .loc_02245D3C            ; 02245A7C ae0000aa
	cmp      r1, #0xc9                ; 02245A80 c90051e3
	bgt      .loc_02245AB4            ; 02245A84 0a0000ca
	cmp      r1, #0xc8                ; 02245A88 c80051e3
	blt      .loc_02245AA4            ; 02245A8C 040000ba
	beq      .loc_02245B8C            ; 02245A90 3d00000a
	cmp      r1, #0xc9                ; 02245A94 c90051e3
	beq      .loc_02245BB0            ; 02245A98 4400000a
	add      sp, sp, #0x50            ; 02245A9C 50d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02245AA0 f880bde8
.loc_02245AA4:
	cmp      r1, #0                   ; 02245AA4 000051e3
	beq      .loc_02245B30            ; 02245AA8 2000000a
	add      sp, sp, #0x50            ; 02245AAC 50d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02245AB0 f880bde8
.loc_02245AB4:
	ldr      r0, [pc, #0x39c]         ; 02245AB4 9c039fe5
	cmp      r1, r0                   ; 02245AB8 000051e1
	bgt      .loc_02245ACC            ; 02245ABC 020000ca
	beq      .loc_02245BC8            ; 02245AC0 4000000a
	add      sp, sp, #0x50            ; 02245AC4 50d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02245AC8 f880bde8
.loc_02245ACC:
	add      r0, r0, #1               ; 02245ACC 010080e2
	cmp      r1, r0                   ; 02245AD0 000051e1
	beq      .loc_02245CCC            ; 02245AD4 7c00000a
	add      sp, sp, #0x50            ; 02245AD8 50d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02245ADC f880bde8
.loc_02245AE0:
	ldr      r0, [pc, #0x374]         ; 02245AE0 74039fe5
	cmp      r1, r0                   ; 02245AE4 000051e1
	bgt      .loc_02245B04            ; 02245AE8 050000ca
	bge      .loc_02245DCC            ; 02245AEC b60000aa
	sub      r0, r0, #1               ; 02245AF0 010040e2
	cmp      r1, r0                   ; 02245AF4 000051e1
	beq      .loc_02245D54            ; 02245AF8 9500000a
	add      sp, sp, #0x50            ; 02245AFC 50d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02245B00 f880bde8
.loc_02245B04:
	ldr      r0, [pc, #0x354]         ; 02245B04 54039fe5
	cmp      r1, r0                   ; 02245B08 000051e1
	bgt      .loc_02245B1C            ; 02245B0C 020000ca
	beq      .loc_02245E1C            ; 02245B10 c100000a
	add      sp, sp, #0x50            ; 02245B14 50d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02245B18 f880bde8
.loc_02245B1C:
	add      r0, r0, #1               ; 02245B1C 010080e2
	cmp      r1, r0                   ; 02245B20 000051e1
	beq      .loc_02245E34            ; 02245B24 c200000a
	add      sp, sp, #0x50            ; 02245B28 50d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02245B2C f880bde8
.loc_02245B30:
	bl       Thunk_022460E4           ; 02245B30 6b0100eb
	mov      r0, #3                   ; 02245B34 0300a0e3
	mov      r1, #0                   ; 02245B38 0010a0e3
	bl       Sub_02240A94             ; 02245B3C d4ebffeb
	ldr      r0, [r5, #0x30]          ; 02245B40 300095e5
	bl       Sub_02245E6C             ; 02245B44 c80000eb
	ldr      r4, [r5, #0xb4]          ; 02245B48 b44095e5
	ldrsh    r0, [r4]                 ; 02245B4C f000d4e1
	strh     r0, [r5, #0xb8]          ; 02245B50 b80bc5e1
	ldrsh    r1, [r4, #0x4c]          ; 02245B54 fc14d4e1
	ldrsh    r0, [r4]                 ; 02245B58 f000d4e1
	lsl      r1, r1, #0x18            ; 02245B5C 011ca0e1
	asr      r1, r1, #0x18            ; 02245B60 411ca0e1
	bl       Sub_020AEB94             ; 02245B64 0aa4f9eb
	strh     r0, [r5, #0xba]          ; 02245B68 ba0bc5e1
	ldrsh    r1, [r4, #0x4c]          ; 02245B6C fc14d4e1
	add      r0, r5, #0xb8            ; 02245B70 b80085e2
	strh     r1, [r5, #0xbc]          ; 02245B74 bc1bc5e1
	bl       Sub_022437B0             ; 02245B78 0cf7ffeb
	mov      r0, #0xc8                ; 02245B7C c800a0e3
	add      sp, sp, #0x50            ; 02245B80 50d08de2
	str      r0, [r5, #0x24]          ; 02245B84 240085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02245B88 f880bde8
.loc_02245B8C:
	ldr      r0, [r5, #0xb4]          ; 02245B8C b40095e5
	mov      r1, #2                   ; 02245B90 0210a0e3
	ldr      r0, [r0, #0xc8]          ; 02245B94 c80090e5
	bl       ObjFlagsClear            ; 02245B98 43fdf8eb
	ldr      r0, [r5, #0x20]          ; 02245B9C 200095e5
	add      sp, sp, #0x50            ; 02245BA0 50d08de2
	add      r0, r0, #1               ; 02245BA4 010080e2
	str      r0, [r5, #0x24]          ; 02245BA8 240085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02245BAC f880bde8
.loc_02245BB0:
	bl       Sub_02245FF0             ; 02245BB0 0e0100eb
	cmp      r0, #0                   ; 02245BB4 000050e3
	ldrne    r0, [pc, #0x2a0]         ; 02245BB8 a0029f15
	add      sp, sp, #0x50            ; 02245BBC 50d08de2
	strne    r0, [r5, #0x24]          ; 02245BC0 24008515
	pop      {r3, r4, r5, r6, r7, pc} ; 02245BC4 f880bde8
.loc_02245BC8:
	ldr      r0, [r5, #0xac]          ; 02245BC8 ac0095e5
	bl       Sub_0223ECE8             ; 02245BCC 45e4ffeb
	mov      r6, r0                   ; 02245BD0 0060a0e1
	mov      r0, #3                   ; 02245BD4 0300a0e3
	mov      r1, #0x40                ; 02245BD8 4010a0e3
	bl       Sub_020A5494             ; 02245BDC 2c7ef9eb
	mov      r4, r0                   ; 02245BE0 0040a0e1
	ldrsh    r0, [r6, #4]             ; 02245BE4 f400d6e1
	bl       MsgGetStringBank7        ; 02245BE8 2102fbeb
	mov      r1, r0                   ; 02245BEC 0010a0e1
	mov      r0, r7                   ; 02245BF0 0700a0e1
	bl       MsgNameSlotSet           ; 02245BF4 507df9eb
	ldr      r6, [pc, #0x264]         ; 02245BF8 64629fe5
	mov      r0, r6                   ; 02245BFC 0600a0e1
	bl       Format_021064D8          ; 02245C00 3402fbeb
	mov      r1, r0                   ; 02245C04 0010a0e1
	mov      r0, r4                   ; 02245C08 0400a0e1
	bl       ScriptSub_020A5558       ; 02245C0C 517ef9eb
	add      r0, r6, #5               ; 02245C10 050086e2
	bl       Format_021064D8          ; 02245C14 2f02fbeb
	mov      r1, r0                   ; 02245C18 0010a0e1
	mov      r0, r4                   ; 02245C1C 0400a0e1
	bl       ScriptSub_020A5558       ; 02245C20 4c7ef9eb
	add      r0, r6, #0xa             ; 02245C24 0a0086e2
	bl       Format_021064D8          ; 02245C28 2a02fbeb
	mov      r1, r0                   ; 02245C2C 0010a0e1
	mov      r0, r4                   ; 02245C30 0400a0e1
	bl       ScriptSub_020A5558       ; 02245C34 477ef9eb
	sub      r0, r7, #1               ; 02245C38 010047e2
	str      r0, [sp, #0xc]           ; 02245C3C 0c008de5
	add      r0, r5, #0xb0            ; 02245C40 b00085e2
	str      r0, [sp, #0x28]          ; 02245C44 28008de5
	mov      r0, #0x40000001          ; 02245C48 0501a0e3
	str      r0, [sp, #0x2c]          ; 02245C4C 2c008de5
	mov      r0, #9                   ; 02245C50 0900a0e3
	strb     r0, [sp, #0x10]          ; 02245C54 1000cde5
	mov      r0, #0xe                 ; 02245C58 0e00a0e3
	strb     r0, [sp, #0x11]          ; 02245C5C 1100cde5
	mov      r0, #0xf                 ; 02245C60 0f00a0e3
	strb     r0, [sp, #0x12]          ; 02245C64 1200cde5
	mov      r1, r7                   ; 02245C68 0710a0e1
	mov      r0, r4                   ; 02245C6C 0400a0e1
	str      r7, [sp, #4]             ; 02245C70 04708de5
	str      r7, [sp, #8]             ; 02245C74 08708de5
	str      r7, [sp, #0x14]          ; 02245C78 14708de5
	str      r7, [sp, #0x18]          ; 02245C7C 18708de5
	str      r4, [sp, #0x30]          ; 02245C80 30408de5
	bl       Thunk_020A55F8           ; 02245C84 5b7ef9eb
	mov      r6, r0                   ; 02245C88 0060a0e1
	mov      r0, r4                   ; 02245C8C 0400a0e1
	mov      r1, #1                   ; 02245C90 0110a0e3
	bl       ScriptSub_020A55EC       ; 02245C94 547ef9eb
	mov      r2, r0                   ; 02245C98 0020a0e1
	mov      r1, r6                   ; 02245C9C 0610a0e1
	add      r0, sp, #4               ; 02245CA0 04008de2
	bl       MsgWindowOpen            ; 02245CA4 854cf9eb
	ldr      r0, [r5, #0xb4]          ; 02245CA8 b40095e5
	mov      r1, #2                   ; 02245CAC 0210a0e3
	ldr      r0, [r0, #0xc8]          ; 02245CB0 c80090e5
	bl       ObjFlagsSet              ; 02245CB4 f2fcf8eb
	ldr      r0, [r5, #0x20]          ; 02245CB8 200095e5
	add      sp, sp, #0x50            ; 02245CBC 50d08de2
	add      r0, r0, #1               ; 02245CC0 010080e2
	str      r0, [r5, #0x24]          ; 02245CC4 240085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02245CC8 f880bde8
.loc_02245CCC:
	bl       MsgWindowIsClosed        ; 02245CCC a553f9eb
	cmp      r0, #0                   ; 02245CD0 000050e3
	addeq    sp, sp, #0x50            ; 02245CD4 50d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 02245CD8 f880bd08
	ldr      r0, [r5, #0xb0]          ; 02245CDC b00095e5
	cmp      r0, #0                   ; 02245CE0 000050e3
	beq      .loc_02245CFC            ; 02245CE4 0400000a
	cmp      r0, #1                   ; 02245CE8 010050e3
	moveq    r0, #0x640               ; 02245CEC 190da003
	add      sp, sp, #0x50            ; 02245CF0 50d08de2
	streq    r0, [r5, #0x24]          ; 02245CF4 24008505
	pop      {r3, r4, r5, r6, r7, pc} ; 02245CF8 f880bde8
.loc_02245CFC:
	ldr      r1, [r5, #0xac]          ; 02245CFC ac1095e5
	ldr      r0, [r5, #0x30]          ; 02245D00 300095e5
	lsl      r1, r1, #0x18            ; 02245D04 011ca0e1
	asr      r1, r1, #0x18            ; 02245D08 411ca0e1
	bl       ScriptSub_020AEB48       ; 02245D0C 8da3f9eb
	ldr      r0, [r5, #0xac]          ; 02245D10 ac0095e5
	bl       Sub_0223ECE8             ; 02245D14 f3e3ffeb
	ldrsh    r0, [r0, #4]             ; 02245D18 f400d0e1
	bl       MsgGetStringBank7        ; 02245D1C d401fbeb
	mov      r1, r0                   ; 02245D20 0010a0e1
	mov      r0, #0                   ; 02245D24 0000a0e3
	bl       MsgNameSlotSet           ; 02245D28 037df9eb
	ldr      r0, [pc, #0x12c]         ; 02245D2C 2c019fe5
	add      sp, sp, #0x50            ; 02245D30 50d08de2
	str      r0, [r5, #0x24]          ; 02245D34 240085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02245D38 f880bde8
.loc_02245D3C:
	mov      r0, #0                   ; 02245D3C 0000a0e3
	bl       Sub_020930A8             ; 02245D40 d834f9eb
	mov      r0, #0xc8                ; 02245D44 c800a0e3
	add      sp, sp, #0x50            ; 02245D48 50d08de2
	str      r0, [r5, #0x24]          ; 02245D4C 240085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02245D50 f880bde8
.loc_02245D54:
	ldr      r0, [r5, #0xb4]          ; 02245D54 b40095e5
	mov      r1, #2                   ; 02245D58 0210a0e3
	ldr      r0, [r0, #0xc8]          ; 02245D5C c80090e5
	bl       ObjFlagsSet              ; 02245D60 c7fcf8eb
	ldr      r0, [pc, #0xfc]          ; 02245D64 fc009fe5
	mov      r1, #0x80                ; 02245D68 8010a0e3
	ldr      r0, [r0]                 ; 02245D6C 000090e5
	mov      r2, #4                   ; 02245D70 0420a0e3
	bl       HeapAlloc                ; 02245D74 548af7eb
	movs     r4, r0                   ; 02245D78 0040b0e1
	beq      .loc_02245D84            ; 02245D7C 0000000a
	bl       AllocCountInc            ; 02245D80 e4d0f8eb
.loc_02245D84:
	str      r4, [r5, #0xc0]          ; 02245D84 c04085e5
	ldr      r0, [r5, #0x2c]          ; 02245D88 2c0095e5
	bl       Format_021064D8          ; 02245D8C d101fbeb
	ldr      r1, [r5, #0xc0]          ; 02245D90 c01095e5
	mov      r2, #0x40                ; 02245D94 4020a0e3
	bl       MsgExpandEscapes         ; 02245D98 e87af9eb
	ldr      r2, [r5, #0xc0]          ; 02245D9C c02095e5
	mov      r0, #0                   ; 02245DA0 0000a0e3
	str      r2, [sp]                 ; 02245DA4 00208de5
	mov      r1, r0                   ; 02245DA8 0010a0e1
	mov      r2, #0xe                 ; 02245DAC 0e20a0e3
	mov      r3, #0xf                 ; 02245DB0 0f30a0e3
	bl       Sub_0209AB84             ; 02245DB4 7253f9eb
	ldr      r0, [r5, #0x20]          ; 02245DB8 200095e5
	add      sp, sp, #0x50            ; 02245DBC 50d08de2
	add      r0, r0, #1               ; 02245DC0 010080e2
	str      r0, [r5, #0x24]          ; 02245DC4 240085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02245DC8 f880bde8
.loc_02245DCC:
	bl       MsgWindowIsClosed        ; 02245DCC 6553f9eb
	cmp      r0, #0                   ; 02245DD0 000050e3
	addeq    sp, sp, #0x50            ; 02245DD4 50d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 02245DD8 f880bd08
	ldr      r0, [r5, #0xb4]          ; 02245DDC b40095e5
	mov      r1, #2                   ; 02245DE0 0210a0e3
	ldr      r0, [r0, #0xc8]          ; 02245DE4 c80090e5
	bl       ObjFlagsClear            ; 02245DE8 affcf8eb
	ldr      r4, [r5, #0xc0]          ; 02245DEC c04095e5
	cmp      r4, #0                   ; 02245DF0 000054e3
	beq      .loc_02245DFC            ; 02245DF4 0000000a
	bl       AllocCountDec            ; 02245DF8 ccd0f8eb
.loc_02245DFC:
	ldr      r0, [pc, #0x64]          ; 02245DFC 64009fe5
	mov      r1, r4                   ; 02245E00 0410a0e1
	ldr      r0, [r0]                 ; 02245E04 000090e5
	bl       HeapFree                 ; 02245E08 3b8af7eb
	ldr      r0, [r5, #0x28]          ; 02245E0C 280095e5
	add      sp, sp, #0x50            ; 02245E10 50d08de2
	str      r0, [r5, #0x24]          ; 02245E14 240085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02245E18 f880bde8
.loc_02245E1C:
	bl       Sub_02243784             ; 02245E1C 58f6ffeb
	ldr      r0, [r5, #0x20]          ; 02245E20 200095e5
	add      sp, sp, #0x50            ; 02245E24 50d08de2
	add      r0, r0, #1               ; 02245E28 010080e2
	str      r0, [r5, #0x24]          ; 02245E2C 240085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02245E30 f880bde8
.loc_02245E34:
	bl       Sub_02243768             ; 02245E34 4bf6ffeb
	cmp      r0, #0                   ; 02245E38 000050e3
	addeq    sp, sp, #0x50            ; 02245E3C 50d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 02245E40 f880bd08
	bl       Sub_02092F3C             ; 02245E44 3c34f9eb
	mov      r0, r5                   ; 02245E48 0500a0e1
	bl       TaskDelete               ; 02245E4C b1ccf8eb
	add      sp, sp, #0x50            ; 02245E50 50d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02245E54 f880bde8
	.word    0x00000578          ; 02245E58
	.word    0x00000709          ; 02245E5C
	.word    0x00002710          ; 02245E60
	.word    0x00001012          ; 02245E64
	.word    0x02173614          ; 02245E68


Sub_02245E6C::
; General logic (not yet identified)
; arm at 0x02245E6C, 0x184 bytes
; calls: Sub_02246144
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02245E6C f8402de9
	sub      sp, sp, #0x70            ; 02245E70 70d04de2
	ldr      r1, [pc, #0x15c]         ; 02245E74 5c119fe5
	mov      r4, r0                   ; 02245E78 0040a0e1
	ldr      r0, [r1]                 ; 02245E7C 000091e5
	mov      r1, #0xcc                ; 02245E80 cc10a0e3
	mov      r2, #4                   ; 02245E84 0420a0e3
	bl       HeapAlloc                ; 02245E88 0f8af7eb
	movs     r7, r0                   ; 02245E8C 0070b0e1
	beq      .loc_02245E98            ; 02245E90 0000000a
	bl       AllocCountInc            ; 02245E94 9fd0f8eb
.loc_02245E98:
	mov      r6, #1                   ; 02245E98 0160a0e3
	mov      r0, r6                   ; 02245E9C 0600a0e1
	strh     r4, [r7]                 ; 02245EA0 b040c7e1
	bl       Sub_02080E98             ; 02245EA4 fbebf8eb
	strh     r0, [r7, #0xc]           ; 02245EA8 bc00c7e1
	ldr      r1, [pc, #0x128]         ; 02245EAC 28119fe5
	mov      r0, r6                   ; 02245EB0 0600a0e1
	bl       Sub_02080DF8             ; 02245EB4 cfebf8eb
	mov      r4, #9                   ; 02245EB8 0940a0e3
	strh     r0, [r7, #0xe]           ; 02245EBC be00c7e1
	mov      r0, r4                   ; 02245EC0 0400a0e1
	mov      r1, #0x20                ; 02245EC4 2010a0e3
	bl       Sub_020A5494             ; 02245EC8 717df9eb
	mov      r5, #4                   ; 02245ECC 0450a0e3
	str      r0, [r7, #4]             ; 02245ED0 040087e5
	mov      r0, r4                   ; 02245ED4 0400a0e1
	mov      r1, r5                   ; 02245ED8 0510a0e1
	bl       Sub_020A5494             ; 02245EDC 6c7df9eb
	str      r0, [r7, #8]             ; 02245EE0 080087e5
	mov      r0, r7                   ; 02245EE4 0700a0e1
	bl       Sub_02246144             ; 02245EE8 950000eb
	mov      r4, #0                   ; 02245EEC 0040a0e3
	mov      r0, r4                   ; 02245EF0 0400a0e1
	bl       Sub_02092E88             ; 02245EF4 e333f9eb
	; func pointer
	ldr      r0, [pc, #0xe0]          ; 02245EF8 e0009fe5
	; func pointer
	ldr      r1, [pc, #0xe0]          ; 02245EFC e0109fe5
	str      r0, [sp, #0x2c]          ; 02245F00 2c008de5
	mov      r0, #0x200               ; 02245F04 020ca0e3
	strh     r0, [sp, #0x40]          ; 02245F08 b004cde1
	mov      r0, #0xa                 ; 02245F0C 0a00a0e3
	strh     r0, [sp, #0x42]          ; 02245F10 b204cde1
	mov      r0, #3                   ; 02245F14 0300a0e3
	strh     r0, [sp, #0x44]          ; 02245F18 b404cde1
	mov      r0, #0x40                ; 02245F1C 4000a0e3
	str      r1, [sp, #0x28]          ; 02245F20 28108de5
	strh     r0, [sp, #0x46]          ; 02245F24 b604cde1
	str      r4, [sp, #0x30]          ; 02245F28 30408de5
	str      r7, [sp, #0x34]          ; 02245F2C 34708de5
	str      r4, [sp, #0x38]          ; 02245F30 38408de5
	str      r6, [sp, #0x3c]          ; 02245F34 3c608de5
	strh     r6, [sp, #0x48]          ; 02245F38 b864cde1
	ldrsh    r2, [r7, #0xc4]          ; 02245F3C f42cd7e1
	mov      r0, #6                   ; 02245F40 0600a0e3
	mov      r1, #0x18                ; 02245F44 1810a0e3
	strh     r0, [sp, #0x54]          ; 02245F48 b405cde1
	strh     r5, [sp, #0x4e]          ; 02245F4C be54cde1
	strh     r6, [sp, #0x4c]          ; 02245F50 bc64cde1
	strh     r4, [sp, #0x50]          ; 02245F54 b045cde1
	strh     r4, [sp, #0x52]          ; 02245F58 b245cde1
	strh     r2, [sp, #0x4a]          ; 02245F5C ba24cde1
	ldrh     r2, [r7, #0xe]           ; 02245F60 be20d7e1
	add      r0, sp, #0x28            ; 02245F64 28008de2
	str      r1, [sp, #0x58]          ; 02245F68 58108de5
	add      r1, r2, #1               ; 02245F6C 011082e2
	strh     r1, [sp, #0x5c]          ; 02245F70 bc15cde1
	bl       Sub_02092ECC             ; 02245F74 d433f9eb
	bl       Sub_02092EF8             ; 02245F78 de33f9eb
	ldr      r1, [pc, #0x64]          ; 02245F7C 64109fe5
	mov      r0, #8                   ; 02245F80 0800a0e3
	str      r1, [sp, #4]             ; 02245F84 04108de5
	str      r0, [sp, #8]             ; 02245F88 08008de5
	mov      r0, #0xa8                ; 02245F8C a800a0e3
	mov      r1, #5                   ; 02245F90 0510a0e3
	str      r0, [sp, #0xc]           ; 02245F94 0c008de5
	strb     r1, [sp, #0x1c]          ; 02245F98 1c10cde5
	strb     r6, [sp, #0x1d]          ; 02245F9C 1d60cde5
	str      r4, [sp, #0x14]          ; 02245FA0 14408de5
	add      r2, sp, #4               ; 02245FA4 04208de2
	str      r2, [sp]                 ; 02245FA8 00208de5
	add      r0, r0, #0xb00           ; 02245FAC 0b0c80e2
	mov      r1, r4                   ; 02245FB0 0410a0e1
	mov      r2, r4                   ; 02245FB4 0420a0e1
	mov      r3, r4                   ; 02245FB8 0430a0e1
	bl       ObjCreate                ; 02245FBC 7afaf8eb
	str      r0, [r7, #0xc8]          ; 02245FC0 c80087e5
	ldr      r0, [pc, #0x20]          ; 02245FC4 20009fe5
	ldr      r0, [r0]                 ; 02245FC8 000090e5
	str      r7, [r0, #0xb4]          ; 02245FCC b47080e5
	add      sp, sp, #0x70            ; 02245FD0 70d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02245FD4 f880bde8
	.word    0x02173614          ; 02245FD8
	.word    0x00000186          ; 02245FDC
	; func pointer -> Sub_02246218
	.word    0x02246218          ; 02245FE0
	; func pointer -> Thunk_0224620C
	.word    0x0224620C          ; 02245FE4
	.word    0x00020065          ; 02245FE8
	.word    0x02263950          ; 02245FEC


Sub_02245FF0::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02245FF0, 0xF4 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02245FF0 f8402de9
	ldr      r7, [pc, #0xd8]          ; 02245FF4 d8709fe5
	ldr      r6, [r7]                 ; 02245FF8 006097e5
	ldr      r5, [r6, #0xb4]          ; 02245FFC b45096e5
	bl       Thunk_020930E4           ; 02246000 3734f9eb
	cmp      r0, #0                   ; 02246004 000050e3
	moveq    r0, #1                   ; 02246008 0100a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 0224600C f880bd08
	bl       Sub_020931C0             ; 02246010 6a34f9eb
	mov      r4, r0                   ; 02246014 0040a0e1
	mvn      r1, #2                   ; 02246018 0210e0e3
	cmp      r4, r1                   ; 0224601C 010054e1
	beq      .loc_0224604C            ; 02246020 0900000a
	add      r0, r1, #1               ; 02246024 010081e2
	cmp      r4, r0                   ; 02246028 000054e1
	add      r0, r1, #2               ; 0224602C 020081e2
	beq      .loc_02246040            ; 02246030 0200000a
	cmp      r4, r0                   ; 02246034 000054e1
	beq      .loc_022460CC            ; 02246038 2300000a
	b        .loc_02246070            ; 0224603C 0b0000ea
.loc_02246040:
	str      r0, [r6, #0xac]          ; 02246040 ac0086e5
	bl       Sub_02092F3C             ; 02246044 bc33f9eb
	b        .loc_022460CC            ; 02246048 1f0000ea
.loc_0224604C:
	ldr      r0, [r5, #0xc8]          ; 0224604C c80095e5
	bl       CacheMpu_02098DB4        ; 02246050 574bf9eb
	cmp      r0, #0                   ; 02246054 000050e3
	beq      .loc_022460CC            ; 02246058 1b00000a
	mov      r4, #2                   ; 0224605C 0240a0e3
	mov      r0, r4                   ; 02246060 0400a0e1
	bl       SoundEffectPlay          ; 02246064 5a18f9eb
	sub      r0, r4, #3               ; 02246068 030044e2
	b        .loc_02246040            ; 0224606C f3ffffea
.loc_02246070:
	add      r0, r5, r4               ; 02246070 040085e0
	ldrsb    r0, [r0, #0x10]          ; 02246074 d001d0e1
	cmp      r0, #0                   ; 02246078 000050e3
	mov      r0, #1                   ; 0224607C 0100a0e3
	bne      .loc_022460A4            ; 02246080 0700001a
	bl       Sub_020930A8             ; 02246084 0734f9eb
	add      r0, r5, r4, lsl #1       ; 02246088 840085e0
	ldrsh    r0, [r0, #0x4c]          ; 0224608C fc04d0e1
	ldr      r1, [pc, #0x40]          ; 02246090 40109fe5
	str      r0, [r6, #0xac]          ; 02246094 ac0086e5
	ldr      r0, [r7]                 ; 02246098 000097e5
	str      r1, [r0, #0x24]          ; 0224609C 241080e5
	b        .loc_022460CC            ; 022460A0 090000ea
.loc_022460A4:
	bl       Sub_020930A8             ; 022460A4 ff33f9eb
	ldr      r0, [r7]                 ; 022460A8 000097e5
	ldr      r1, [pc, #0x28]          ; 022460AC 28109fe5
	ldr      r2, [pc, #0x28]          ; 022460B0 28209fe5
	str      r1, [r0, #0x2c]          ; 022460B4 2c1080e5
	ldr      r0, [r7]                 ; 022460B8 000097e5
	mov      r1, #0x640               ; 022460BC 191da0e3
	str      r2, [r0, #0x24]          ; 022460C0 242080e5
	ldr      r0, [r7]                 ; 022460C4 000097e5
	str      r1, [r0, #0x28]          ; 022460C8 281080e5
.loc_022460CC:
	mov      r0, #0                   ; 022460CC 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 022460D0 f880bde8
	.word    0x02263950          ; 022460D4
	.word    0x00000578          ; 022460D8
	.word    0x0000104C          ; 022460DC
	.word    0x00000708          ; 022460E0


Thunk_022460E4::
; Thunk/veneer: forwards control to another routine
; arm at 0x022460E4, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 022460E4 04009fe5
	; func pointer
	ldr      ip, [pc, #4]             ; 022460E8 04c09fe5
	bx       ip                       ; 022460EC 1cff2fe1
	.word    0x0000104C          ; 022460F0
	.word    0x02106490          ; 022460F4


Sub_022460F8::
; General logic (not yet identified)
; arm at 0x022460F8, 0x4C bytes
; calls: Sub_022461DC
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 022460F8 10402de9
	bl       TaskGetCurrent           ; 022460FC 0fccf8eb
	mov      r4, r0                   ; 02246100 0040a0e1
	ldr      r0, [r4, #0xb4]          ; 02246104 b40094e5
	bl       Sub_022461DC             ; 02246108 330000eb
	ldr      r4, [r4, #0xb4]          ; 0224610C b44094e5
	cmp      r4, #0                   ; 02246110 000054e3
	beq      .loc_0224611C            ; 02246114 0000000a
	bl       AllocCountDec            ; 02246118 04d0f8eb
.loc_0224611C:
	ldr      r0, [pc, #0x18]          ; 0224611C 18009fe5
	mov      r1, r4                   ; 02246120 0410a0e1
	ldr      r0, [r0]                 ; 02246124 000090e5
	bl       HeapFree                 ; 02246128 7389f7eb
	ldr      r0, [pc, #0xc]           ; 0224612C 0c009fe5
	mov      r1, #0                   ; 02246130 0010a0e3
	str      r1, [r0]                 ; 02246134 001080e5
	pop      {r4, pc}                 ; 02246138 1080bde8
	.word    0x02173614          ; 0224613C
	.word    0x02263950          ; 02246140


Sub_02246144::
; Contains a loop
; arm at 0x02246144, 0x98 bytes
; calls: Sub_0223ECE8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02246144 f0412de9
	mov      r7, #0                   ; 02246148 0070a0e3
	mov      r8, r0                   ; 0224614C 0080a0e1
	mov      r6, r7                   ; 02246150 0760a0e1
	mov      r4, #1                   ; 02246154 0140a0e3
	mov      r5, r7                   ; 02246158 0750a0e1
.loc_0224615C:
	ldrsh    r0, [r8]                 ; 0224615C f000d8e1
	lsl      r1, r6, #0x18            ; 02246160 061ca0e1
	asr      r1, r1, #0x18            ; 02246164 411ca0e1
	bl       Sub_020AEB94             ; 02246168 89a2f9eb
	cmp      r0, #0                   ; 0224616C 000050e3
	beq      .loc_022461C0            ; 02246170 1200000a
	mov      r0, r6                   ; 02246174 0600a0e1
	bl       Sub_0223ECE8             ; 02246178 dae2ffeb
	add      r1, r8, r7, lsl #1       ; 0224617C 871088e0
	strh     r6, [r1, #0x4c]          ; 02246180 bc64c1e1
	ldrsh    r0, [r0, #4]             ; 02246184 f400d0e1
	bl       MsgGetStringBank7        ; 02246188 b900fbeb
	mov      r2, r0                   ; 0224618C 0020a0e1
	ldr      r0, [r8, #4]             ; 02246190 040098e5
	mov      r1, r7                   ; 02246194 0710a0e1
	bl       Sub_020A55A4             ; 02246198 017df9eb
	ldrsh    r0, [r8]                 ; 0224619C f000d8e1
	bl       Sub_020AEB70             ; 022461A0 72a2f9eb
	cmp      r6, r0                   ; 022461A4 000056e1
	add      r0, r8, r7               ; 022461A8 070088e0
	strbne   r5, [r0, #0x10]          ; 022461AC 1050c015
	strbeq   r4, [r0, #0x10]          ; 022461B0 1040c005
	add      r0, r7, #1               ; 022461B4 010087e2
	lsl      r0, r0, #0x10            ; 022461B8 0008a0e1
	asr      r7, r0, #0x10            ; 022461BC 4078a0e1
.loc_022461C0:
	add      r0, r6, #1               ; 022461C0 010086e2
	lsl      r0, r0, #0x10            ; 022461C4 0008a0e1
	asr      r6, r0, #0x10            ; 022461C8 4068a0e1
	cmp      r6, #9                   ; 022461CC 090056e3
	blt      .loc_0224615C            ; 022461D0 e1ffffba
	strh     r7, [r8, #0xc4]          ; 022461D4 b47cc8e1
	pop      {r4, r5, r6, r7, r8, pc} ; 022461D8 f081bde8


Sub_022461DC::
; Leaf function (calls nothing)
; arm at 0x022461DC, 0x30 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 022461DC 10402de9
	mov      r4, r0                   ; 022461E0 0040a0e1
	ldr      r0, [r4, #0xc8]          ; 022461E4 c80094e5
	bl       ObjDestroy               ; 022461E8 edfaf8eb
	ldr      r0, [r4, #4]             ; 022461EC 040094e5
	bl       Sub_020A5530             ; 022461F0 ce7cf9eb
	ldr      r0, [r4, #8]             ; 022461F4 080094e5
	bl       Sub_020A5530             ; 022461F8 cc7cf9eb
	ldrh     r1, [r4, #0xc]           ; 022461FC bc10d4e1
	mov      r0, #1                   ; 02246200 0100a0e3
	bl       Sub_02080EC0             ; 02246204 2debf8eb
	pop      {r4, pc}                 ; 02246208 1080bde8


Thunk_0224620C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0224620C, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0224620C 00c09fe5
	bx       ip                       ; 02246210 1cff2fe1
	; func pointer -> Sub_022462B0
	.word    0x022462B0          ; 02246214


Sub_02246218::
; General logic (not yet identified)
; arm at 0x02246218, 0x98 bytes
; calls: Sub_022437B0, Sub_022462B0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02246218 38402de9
	sub      sp, sp, #8               ; 0224621C 08d04de2
	bl       Sub_020936E4             ; 02246220 2f35f9eb
	cmp      r0, #0                   ; 02246224 000050e3
	addeq    sp, sp, #8               ; 02246228 08d08d02
	popeq    {r3, r4, r5, pc}         ; 0224622C 3880bd08
	ldr      r0, [pc, #0x74]          ; 02246230 74009fe5
	ldr      r5, [r0]                 ; 02246234 005090e5
	bl       Sub_02093754             ; 02246238 4535f9eb
	mov      r4, r0                   ; 0224623C 0040a0e1
	add      r0, sp, #4               ; 02246240 04008de2
	add      r1, sp, #2               ; 02246244 02108de2
	add      r2, sp, #0               ; 02246248 00208de2
	bl       Sub_0209310C             ; 0224624C ae33f9eb
	ldrsh    r0, [r4]                 ; 02246250 f000d4e1
	strh     r0, [r5, #0xb8]          ; 02246254 b80bc5e1
	ldrsh    r2, [sp]                 ; 02246258 f020dde1
	ldrsh    r1, [sp, #2]             ; 0224625C f210dde1
	ldrsh    r0, [r4]                 ; 02246260 f000d4e1
	add      r1, r2, r1               ; 02246264 011082e0
	add      r1, r4, r1, lsl #1       ; 02246268 811084e0
	ldrsh    r1, [r1, #0x4c]          ; 0224626C fc14d1e1
	lsl      r1, r1, #0x18            ; 02246270 011ca0e1
	asr      r1, r1, #0x18            ; 02246274 411ca0e1
	bl       Sub_020AEB94             ; 02246278 45a2f9eb
	strh     r0, [r5, #0xba]          ; 0224627C ba0bc5e1
	ldrsh    r2, [sp]                 ; 02246280 f020dde1
	ldrsh    r1, [sp, #2]             ; 02246284 f210dde1
	add      r0, r5, #0xb8            ; 02246288 b80085e2
	add      r1, r2, r1               ; 0224628C 011082e0
	add      r1, r4, r1, lsl #1       ; 02246290 811084e0
	ldrsh    r1, [r1, #0x4c]          ; 02246294 fc14d1e1
	strh     r1, [r5, #0xbc]          ; 02246298 bc1bc5e1
	bl       Sub_022437B0             ; 0224629C 43f5ffeb
	bl       Sub_022462B0             ; 022462A0 020000eb
	add      sp, sp, #8               ; 022462A4 08d08de2
	pop      {r3, r4, r5, pc}         ; 022462A8 3880bde8
	.word    0x02263950          ; 022462AC


Sub_022462B0::
; Contains a loop
; arm at 0x022462B0, 0x1CC bytes
; calls: Sub_02243B24
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 022462B0 f04f2de9
	sub      sp, sp, #0xc             ; 022462B4 0cd04de2
	bl       Sub_02093754             ; 022462B8 2535f9eb
	mov      r8, r0                   ; 022462BC 0080a0e1
	add      r0, sp, #8               ; 022462C0 08008de2
	add      r1, sp, #6               ; 022462C4 06108de2
	add      r2, sp, #4               ; 022462C8 04208de2
	bl       Sub_0209310C             ; 022462CC 8e33f9eb
	ldrsh    r0, [sp, #8]             ; 022462D0 f800dde1
	mov      sl, #0                   ; 022462D4 00a0a0e3
	cmp      r0, #0                   ; 022462D8 000050e3
	addle    sp, sp, #0xc             ; 022462DC 0cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022462E0 f08fbdd8
	mov      fp, #0xe                 ; 022462E4 0eb0a0e3
	mov      r7, #0xf                 ; 022462E8 0f70a0e3
	mov      r6, sl                   ; 022462EC 0a60a0e1
	mov      r4, #1                   ; 022462F0 0140a0e3
.loc_022462F4:
	ldrsh    r0, [sp, #6]             ; 022462F4 f600dde1
	add      sb, r8, sl               ; 022462F8 0a9088e0
	add      r0, sb, r0               ; 022462FC 000089e0
	ldrsb    r0, [r0, #0x10]          ; 02246300 d001d0e1
	cmp      r0, #0                   ; 02246304 000050e3
	mov      r0, sl                   ; 02246308 0a00a0e1
	beq      .loc_02246318            ; 0224630C 0100000a
	mov      r1, r7                   ; 02246310 0710a0e1
	b        .loc_0224631C            ; 02246314 000000ea
.loc_02246318:
	mov      r1, fp                   ; 02246318 0b10a0e1
.loc_0224631C:
	bl       Sub_0209320C             ; 0224631C ba33f9eb
	ldrsh    r1, [sp, #6]             ; 02246320 f610dde1
	ldr      r0, [r8, #4]             ; 02246324 040098e5
	add      r1, sl, r1               ; 02246328 01108ae0
	bl       Thunk_020A55F8           ; 0224632C b17cf9eb
	str      r0, [sp]                 ; 02246330 00008de5
	ldrsh    r3, [sp, #6]             ; 02246334 f630dde1
	mov      r0, sl                   ; 02246338 0a00a0e1
	mov      r1, r6                   ; 0224633C 0610a0e1
	add      r3, sb, r3               ; 02246340 033089e0
	ldrsb    r3, [r3, #0x10]          ; 02246344 d031d3e1
	mov      r2, #0x18                ; 02246348 1820a0e3
	bl       Sub_02093398             ; 0224634C 1134f9eb
	ldrsh    r1, [sp, #6]             ; 02246350 f610dde1
	ldrsh    r0, [r8]                 ; 02246354 f000d8e1
	add      r1, sl, r1               ; 02246358 01108ae0
	add      r1, r8, r1, lsl #1       ; 0224635C 811088e0
	ldrsh    r1, [r1, #0x4c]          ; 02246360 fc14d1e1
	lsl      r1, r1, #0x18            ; 02246364 011ca0e1
	asr      r1, r1, #0x18            ; 02246368 411ca0e1
	bl       Sub_020AEB94             ; 0224636C 08a2f9eb
	ldrsh    r1, [sp, #6]             ; 02246370 f610dde1
	mov      r5, r0                   ; 02246374 0050a0e1
	ldr      r0, [r8, #8]             ; 02246378 080098e5
	add      r1, sl, r1               ; 0224637C 01108ae0
	bl       Sub_020A5580             ; 02246380 7e7cf9eb
	cmp      r5, #0xa                 ; 02246384 0a0055e3
	bge      .loc_022463C8            ; 02246388 0e0000aa
	ldrsh    r1, [sp, #6]             ; 0224638C f610dde1
	ldr      r0, [r8, #8]             ; 02246390 080098e5
	add      r1, sl, r1               ; 02246394 01108ae0
	bl       Thunk_020A55F8           ; 02246398 967cf9eb
	lsl      r2, r5, #0x10            ; 0224639C 0528a0e1
	mov      r1, r0                   ; 022463A0 0010a0e1
	asr      r0, r2, #0x10            ; 022463A4 4208a0e1
	mov      r2, r6                   ; 022463A8 0620a0e1
	bl       Sub_02093534             ; 022463AC 6034f9eb
	ldrsh    r1, [sp, #6]             ; 022463B0 f610dde1
	ldr      r0, [r8, #8]             ; 022463B4 080098e5
	add      r1, sl, r1               ; 022463B8 01108ae0
	bl       Thunk_020A55F8           ; 022463BC 8d7cf9eb
	mov      r2, #0x78                ; 022463C0 7820a0e3
	b        .loc_022463D4            ; 022463C4 020000ea
.loc_022463C8:
	mov      r0, #0xbf                ; 022463C8 bf00a0e3
	bl       Sub_02243B24             ; 022463CC d4f5ffeb
	mov      r2, #0x80                ; 022463D0 8020a0e3
.loc_022463D4:
	str      r0, [sp]                 ; 022463D4 00008de5
	ldrsh    r3, [sp, #6]             ; 022463D8 f630dde1
	mov      r0, sl                   ; 022463DC 0a00a0e1
	mov      r1, r4                   ; 022463E0 0410a0e1
	add      r3, sb, r3               ; 022463E4 033089e0
	ldrsb    r3, [r3, #0x10]          ; 022463E8 d031d3e1
	bl       Sub_02093398             ; 022463EC e933f9eb
	ldrsh    r0, [sp, #6]             ; 022463F0 f600dde1
	mov      r1, #0                   ; 022463F4 0010a0e3
	add      r0, sl, r0               ; 022463F8 00008ae0
	add      r0, r8, r0, lsl #1       ; 022463FC 800088e0
	ldrsh    r0, [r0, #0x4c]          ; 02246400 fc04d0e1
	bl       Sub_020CBC10             ; 02246404 0116faeb
	mov      r1, r0                   ; 02246408 0010a0e1
	mov      r0, sl                   ; 0224640C 0a00a0e1
	bl       Sub_02093228             ; 02246410 8433f9eb
	ldrsh    r0, [sp, #6]             ; 02246414 f600dde1
	mov      r1, r4                   ; 02246418 0410a0e1
	add      r0, sl, r0               ; 0224641C 00008ae0
	add      r0, r8, r0, lsl #1       ; 02246420 800088e0
	ldrsh    r0, [r0, #0x4c]          ; 02246424 fc04d0e1
	bl       Sub_020CBC10             ; 02246428 f815faeb
	mov      r1, r0                   ; 0224642C 0010a0e1
	mov      r0, sl                   ; 02246430 0a00a0e1
	bl       Sub_02093244             ; 02246434 8233f9eb
	ldrsh    r0, [sp, #6]             ; 02246438 f600dde1
	mov      r1, #2                   ; 0224643C 0210a0e3
	add      r0, sl, r0               ; 02246440 00008ae0
	add      r0, r8, r0, lsl #1       ; 02246444 800088e0
	ldrsh    r0, [r0, #0x4c]          ; 02246448 fc04d0e1
	bl       Sub_020CBC10             ; 0224644C ef15faeb
	mov      r1, r0                   ; 02246450 0010a0e1
	mov      r0, sl                   ; 02246454 0a00a0e1
	bl       Sub_02093260             ; 02246458 8033f9eb
	add      r0, sl, #1               ; 0224645C 01008ae2
	lsl      r0, r0, #0x10            ; 02246460 0008a0e1
	ldrsh    r1, [sp, #8]             ; 02246464 f810dde1
	asr      sl, r0, #0x10            ; 02246468 40a8a0e1
	cmp      r1, r0, asr #16          ; 0224646C 400851e1
	bgt      .loc_022462F4            ; 02246470 9fffffca
	add      sp, sp, #0xc             ; 02246474 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02246478 f08fbde8


Sub_0224647C::
; Leaf function (calls nothing)
; arm at 0x0224647C, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0224647C 10009fe5
	ldr      r0, [r0]                 ; 02246480 000090e5
	cmp      r0, #0                   ; 02246484 000050e3
	moveq    r0, #1                   ; 02246488 0100a003
	movne    r0, #0                   ; 0224648C 0000a013
	bx       lr                       ; 02246490 1eff2fe1
	.word    0x02263950          ; 02246494


Sub_02246498::
; Leaf function (calls nothing)
; arm at 0x02246498, 0x14 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x022610EC
	ldr      r1, [pc, #8]             ; 02246498 08109fe5
	lsl      r0, r0, #1               ; 0224649C 8000a0e1
	ldrsh    r0, [r1, r0]             ; 022464A0 f00091e1
	bx       lr                       ; 022464A4 1eff2fe1
	.word    0x022610EC          ; 022464A8


Sub_022464AC::
; Leaf function (calls nothing)
; arm at 0x022464AC, 0x90 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022464AC 38402de9
	ldr      r5, [pc, #0x78]          ; 022464B0 78509fe5
	mov      r4, r0                   ; 022464B4 0040a0e1
	ldr      r0, [r5]                 ; 022464B8 000095e5
	cmp      r0, #0                   ; 022464BC 000050e3
	popne    {r3, r4, r5, pc}         ; 022464C0 3880bd18
	; func pointer
	ldr      r0, [pc, #0x68]          ; 022464C4 68009fe5
	mov      r1, #0x200               ; 022464C8 021ca0e3
	bl       TaskCreate               ; 022464CC d6caf8eb
	; func pointer
	ldr      r1, [pc, #0x60]          ; 022464D0 60109fe5
	mov      r2, #0                   ; 022464D4 0020a0e3
	str      r1, [r0, #0x10]          ; 022464D8 101080e5
	str      r2, [r0, #0x20]          ; 022464DC 202080e5
	sub      r1, r2, #1               ; 022464E0 011042e2
	str      r1, [r0, #0x24]          ; 022464E4 241080e5
	ldr      r1, [r4, #8]             ; 022464E8 081094e5
	str      r1, [r0, #0x54]          ; 022464EC 541080e5
	ldr      r1, [r4, #0xc]           ; 022464F0 0c1094e5
	str      r1, [r0, #0x50]          ; 022464F4 501080e5
	ldr      r1, [r4]                 ; 022464F8 001094e5
	str      r1, [r0, #0x1c]          ; 022464FC 1c1080e5
	ldrsh    r1, [r4, #0x10]          ; 02246500 f011d4e1
	strh     r1, [r0, #0x2c]          ; 02246504 bc12c0e1
	ldrsb    r1, [r4, #4]             ; 02246508 d410d4e1
	strb     r1, [r0, #0x28]          ; 0224650C 2810c0e5
	ldrsb    r1, [r4, #5]             ; 02246510 d510d4e1
	strb     r1, [r0, #0x29]          ; 02246514 2910c0e5
	ldrsb    r1, [r4, #6]             ; 02246518 d610d4e1
	strb     r1, [r0, #0x2a]          ; 0224651C 2a10c0e5
	str      r2, [r0, #0x30]          ; 02246520 302080e5
	strh     r2, [r0, #0x2e]          ; 02246524 be22c0e1
	str      r0, [r5]                 ; 02246528 000085e5
	pop      {r3, r4, r5, pc}         ; 0224652C 3880bde8
	.word    0x02263954          ; 02246530
	; func pointer -> Sub_02246558
	.word    0x02246558          ; 02246534
	; func pointer -> Sub_02246B00
	.word    0x02246B00          ; 02246538


Sub_0224653C::
; Leaf function (calls nothing)
; arm at 0x0224653C, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0224653C 10009fe5
	ldr      r0, [r0]                 ; 02246540 000090e5
	cmp      r0, #0                   ; 02246544 000050e3
	moveq    r0, #1                   ; 02246548 0100a003
	movne    r0, #0                   ; 0224654C 0000a013
	bx       lr                       ; 02246550 1eff2fe1
	.word    0x02263954          ; 02246554


Sub_02246558::
; General logic (not yet identified)
; arm at 0x02246558, 0xF0 bytes
; calls: Sub_02246648, Memcpy_02246DE8, Sub_02247054, Sub_02246E60, Sub_02246C04
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02246558 10402de9
	bl       TaskGetCurrent           ; 0224655C f7caf8eb
	mov      r4, r0                   ; 02246560 0040a0e1
	ldr      r1, [r4, #0x24]          ; 02246564 241094e5
	mvn      r0, #0                   ; 02246568 0000e0e3
	cmp      r1, r0                   ; 0224656C 000051e1
	strne    r1, [r4, #0x20]          ; 02246570 20108415
	strne    r0, [r4, #0x24]          ; 02246574 24008415
	ldr      r1, [r4, #0x20]          ; 02246578 201094e5
	cmp      r1, #0xc8                ; 0224657C c80051e3
	bgt      .loc_022465A8            ; 02246580 080000ca
	bge      .loc_02246620            ; 02246584 250000aa
	cmp      r1, #1                   ; 02246588 010051e3
	popgt    {r4, pc}                 ; 0224658C 1080bdc8
	cmp      r1, #0                   ; 02246590 000051e3
	poplt    {r4, pc}                 ; 02246594 1080bdb8
	beq      .loc_022465B8            ; 02246598 0600000a
	cmp      r1, #1                   ; 0224659C 010051e3
	beq      .loc_02246608            ; 022465A0 1800000a
	pop      {r4, pc}                 ; 022465A4 1080bde8
.loc_022465A8:
	ldr      r0, [pc, #0x94]          ; 022465A8 94009fe5
	cmp      r1, r0                   ; 022465AC 000051e1
	beq      .loc_02246638            ; 022465B0 2000000a
	pop      {r4, pc}                 ; 022465B4 1080bde8
.loc_022465B8:
	bl       Sub_02246648             ; 022465B8 220000eb
	ldr      r0, [r4, #0x30]          ; 022465BC 300094e5
	cmp      r0, #0                   ; 022465C0 000050e3
	bne      .loc_022465E0            ; 022465C4 0500001a
	ldr      r1, [r4, #0x54]          ; 022465C8 541094e5
	mvn      r2, #1                   ; 022465CC 0120e0e3
	ldr      r0, [pc, #0x6c]          ; 022465D0 6c009fe5
	str      r2, [r1]                 ; 022465D4 002081e5
	str      r0, [r4, #0x24]          ; 022465D8 240084e5
	pop      {r4, pc}                 ; 022465DC 1080bde8
.loc_022465E0:
	ldrsh    r1, [r4, #0x2e]          ; 022465E0 fe12d4e1
	mov      r0, r4                   ; 022465E4 0400a0e1
	bl       Memcpy_02246DE8          ; 022465E8 fe0100eb
	mov      r0, r4                   ; 022465EC 0400a0e1
	mov      r1, #1                   ; 022465F0 0110a0e3
	bl       Sub_02247054             ; 022465F4 960200eb
	ldr      r0, [r4, #0x20]          ; 022465F8 200094e5
	add      r0, r0, #1               ; 022465FC 010080e2
	str      r0, [r4, #0x24]          ; 02246600 240084e5
	pop      {r4, pc}                 ; 02246604 1080bde8
.loc_02246608:
	mov      r0, r4                   ; 02246608 0400a0e1
	bl       Sub_02246E60             ; 0224660C 130200eb
	cmp      r0, #0                   ; 02246610 000050e3
	movne    r0, #0xc8                ; 02246614 c800a013
	strne    r0, [r4, #0x24]          ; 02246618 24008415
	pop      {r4, pc}                 ; 0224661C 1080bde8
.loc_02246620:
	mov      r0, r4                   ; 02246620 0400a0e1
	bl       Sub_02246C04             ; 02246624 760100eb
	cmp      r0, #0                   ; 02246628 000050e3
	ldreq    r0, [pc, #0x10]          ; 0224662C 10009f05
	streq    r0, [r4, #0x24]          ; 02246630 24008405
	pop      {r4, pc}                 ; 02246634 1080bde8
.loc_02246638:
	mov      r0, r4                   ; 02246638 0400a0e1
	bl       TaskDelete               ; 0224663C b5caf8eb
	pop      {r4, pc}                 ; 02246640 1080bde8
	.word    0x00002710          ; 02246644


Sub_02246648::
; Uses multiply instructions
; Contains a loop
; arm at 0x02246648, 0x448 bytes
; calls: Memcpy_02246A90, Sub_02248314, Sub_02247054
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02246648 f84f2de9
	sub      sp, sp, #0xd0            ; 0224664C d0d04de2
	mov      sl, #0                   ; 02246650 00a0a0e3
	bl       TaskGetCurrent           ; 02246654 b9caf8eb
	mov      r7, r0                   ; 02246658 0070a0e1
	ldr      r0, [r7, #0x54]          ; 0224665C 540097e5
	mvn      r1, #2                   ; 02246660 0210e0e3
	str      r1, [r0]                 ; 02246664 001080e5
	ldr      r0, [r7, #0x1c]          ; 02246668 1c0097e5
	mov      r4, #1                   ; 0224666C 0140a0e3
	tst      r0, #1                   ; 02246670 010010e3
	movne    r0, #0xe                 ; 02246674 0e00a013
	moveq    r0, #0x10                ; 02246678 1000a003
	str      r0, [r7, #0x5c]          ; 0224667C 5c0087e5
	mov      r1, r0                   ; 02246680 0010a0e1
	mov      r0, r4                   ; 02246684 0400a0e1
	bl       Memcpy_020A5950          ; 02246688 b07cf9eb
	sub      r1, r4, #2               ; 0224668C 021044e2
	str      r0, [r7, #0x58]          ; 02246690 580087e5
	cmp      r0, r1                   ; 02246694 010050e1
	bne      .loc_022466C0            ; 02246698 0800001a
	bl       MsgAllocSlot             ; 0224669C c97cf9eb
	str      r0, [r7, #0x58]          ; 022466A0 580087e5
	ldr      r2, [r7, #0x5c]          ; 022466A4 5c2097e5
	mov      r1, r4                   ; 022466A8 0410a0e1
	mov      r3, r4                   ; 022466AC 0430a0e1
	bl       MsgLoadPack              ; 022466B0 e87bf9eb
	ldr      r0, [r7, #0x1c]          ; 022466B4 1c0097e5
	orr      r0, r0, #0x20000000      ; 022466B8 020280e3
	str      r0, [r7, #0x1c]          ; 022466BC 1c0087e5
.loc_022466C0:
	mov      r0, #1                   ; 022466C0 0100a0e3
	bl       Sub_02080E98             ; 022466C4 f3e9f8eb
	ldr      r1, [pc, #0x3b8]         ; 022466C8 b8139fe5
	str      r0, [r7, #0x4c]          ; 022466CC 4c0087e5
	ldr      r0, [r1]                 ; 022466D0 000091e5
	mov      r1, #0x78                ; 022466D4 7810a0e3
	mov      r2, #4                   ; 022466D8 0420a0e3
	bl       HeapAlloc                ; 022466DC fa87f7eb
	movs     r4, r0                   ; 022466E0 0040b0e1
	beq      .loc_022466EC            ; 022466E4 0000000a
	bl       AllocCountInc            ; 022466E8 8acef8eb
.loc_022466EC:
	ldr      r0, [pc, #0x394]         ; 022466EC 94039fe5
	str      r4, [r7, #0x38]          ; 022466F0 384087e5
	ldr      r0, [r0]                 ; 022466F4 000090e5
	mov      r1, #0x50                ; 022466F8 5010a0e3
	mov      r2, #4                   ; 022466FC 0420a0e3
	bl       HeapAlloc                ; 02246700 f187f7eb
	movs     r4, r0                   ; 02246704 0040b0e1
	beq      .loc_02246710            ; 02246708 0000000a
	bl       AllocCountInc            ; 0224670C 81cef8eb
.loc_02246710:
	str      r4, [r7, #0x48]          ; 02246710 484087e5
	mov      fp, #1                   ; 02246714 01b0a0e3
	str      sl, [sp, #0xa0]          ; 02246718 a0a08de5
	mov      r3, #3                   ; 0224671C 0330a0e3
	str      fp, [sp, #0xa4]          ; 02246720 a4b08de5
	str      sl, [sp, #0xa8]          ; 02246724 a8a08de5
	str      fp, [sp, #0xac]          ; 02246728 acb08de5
	ldrsb    r4, [r7, #0x2a]          ; 0224672C da42d7e1
	sub      r2, r3, #4               ; 02246730 042043e2
	mov      r0, #0xd                 ; 02246734 0d00a0e3
	mov      r1, #0x10                ; 02246738 1010a0e3
	mov      sb, #2                   ; 0224673C 0290a0e3
	strh     r1, [sp, #0xc4]          ; 02246740 b41ccde1
	str      r4, [sp, #0xb0]          ; 02246744 b0408de5
	str      r3, [sp, #0xb4]          ; 02246748 b4308de5
	str      sl, [sp, #0xb8]          ; 0224674C b8a08de5
	strh     sl, [sp, #0xc8]          ; 02246750 b8accde1
	strh     r2, [sp, #0xce]          ; 02246754 be2ccde1
	str      r2, [sp, #0xbc]          ; 02246758 bc208de5
	strh     sb, [sp, #0xc2]          ; 0224675C b29ccde1
	strh     r0, [sp, #0xc6]          ; 02246760 b60ccde1
	strh     r0, [sp, #0xc0]          ; 02246764 b00ccde1
	ldr      r0, [r7, #0x48]          ; 02246768 480097e5
	add      r1, sp, #0xa0            ; 0224676C a0108de2
	bl       Thunk_02088E5C           ; 02246770 b909f9eb
	ldr      r6, [pc, #0x310]         ; 02246774 10639fe5
	mov      r0, #0xe8                ; 02246778 e800a0e3
	mov      r5, #0x68                ; 0224677C 6850a0e3
	mov      r4, #0x17                ; 02246780 1740a0e3
	str      r0, [sp, #0x80]          ; 02246784 80008de5
	add      r0, sp, #0x7c            ; 02246788 7c008de2
	str      r6, [sp, #0x7c]          ; 0224678C 7c608de5
	str      r5, [sp, #0x84]          ; 02246790 84508de5
	str      sl, [sp, #0x8c]          ; 02246794 8ca08de5
	strb     r4, [sp, #0x94]          ; 02246798 9440cde5
	strb     sb, [sp, #0x95]          ; 0224679C 9590cde5
	str      r0, [sp]                 ; 022467A0 00008de5
	mov      r0, #0x4e                ; 022467A4 4e00a0e3
	mov      r1, sl                   ; 022467A8 0a10a0e1
	mov      r2, sb                   ; 022467AC 0920a0e1
	mov      r3, sl                   ; 022467B0 0a30a0e1
	bl       ObjCreate                ; 022467B4 7cf8f8eb
	str      r0, [r7, #0x3c]          ; 022467B8 3c0087e5
	rsb      r1, fp, #0x4d0           ; 022467BC 4d1e6be2
	str      r1, [sp, #0x5c]          ; 022467C0 5c108de5
	str      r5, [sp, #0x60]          ; 022467C4 60508de5
	strb     r4, [sp, #0x70]          ; 022467C8 7040cde5
	str      r6, [sp, #0x58]          ; 022467CC 58608de5
	str      fp, [sp, #0x68]          ; 022467D0 68b08de5
	strb     sb, [sp, #0x71]          ; 022467D4 7190cde5
	add      r2, sp, #0x58            ; 022467D8 58208de2
	str      r2, [sp]                 ; 022467DC 00208de5
	mov      r0, #0x4e                ; 022467E0 4e00a0e3
	mov      r1, sl                   ; 022467E4 0a10a0e1
	mov      r2, sb                   ; 022467E8 0920a0e1
	mov      r3, sl                   ; 022467EC 0a30a0e1
	bl       ObjCreate                ; 022467F0 6df8f8eb
	str      r0, [r7, #0x40]          ; 022467F4 400087e5
	mov      r0, #8                   ; 022467F8 0800a0e3
	str      r0, [sp, #0x38]          ; 022467FC 38008de5
	mov      r0, #0xa8                ; 02246800 a800a0e3
	mov      r1, #0x1a                ; 02246804 1a10a0e3
	str      r0, [sp, #0x3c]          ; 02246808 3c008de5
	strb     r1, [sp, #0x4c]          ; 0224680C 4c10cde5
	str      r6, [sp, #0x34]          ; 02246810 34608de5
	strb     sb, [sp, #0x4d]          ; 02246814 4d90cde5
	str      sl, [sp, #0x44]          ; 02246818 44a08de5
	add      r2, sp, #0x34            ; 0224681C 34208de2
	str      r2, [sp]                 ; 02246820 00208de5
	add      r0, r0, #0xb00           ; 02246824 0b0c80e2
	mov      r1, sl                   ; 02246828 0a10a0e1
	mov      r2, sl                   ; 0224682C 0a20a0e1
	mov      r3, sl                   ; 02246830 0a30a0e1
	bl       ObjCreate                ; 02246834 5cf8f8eb
	str      r0, [r7, #0x44]          ; 02246838 440087e5
	ldr      r0, [r7, #0x50]          ; 0224683C 500097e5
	bl       Thunk_020AED9C           ; 02246840 55a1f9eb
	str      r0, [sp, #4]             ; 02246844 04008de5
	mov      r0, sl                   ; 02246848 0a00a0e1
	add      r1, sp, #0xc             ; 0224684C 0c108de2
	add      r2, sp, #8               ; 02246850 08208de2
	bl       Sub_020ABA30             ; 02246854 7594f9eb
	ldr      r0, [r7, #0x1c]          ; 02246858 1c0097e5
	mov      sb, #0                   ; 0224685C 0090a0e3
	tst      r0, #1                   ; 02246860 010010e3
	movne    r8, fp                   ; 02246864 0b80a011
	tst      r0, #2                   ; 02246868 020010e3
	mov      r5, #0                   ; 0224686C 0050a0e3
	ldr      r0, [sp, #4]             ; 02246870 04009de5
	movne    r8, r5                   ; 02246874 0580a011
	mov      r4, #0x14                ; 02246878 1440a0e3
	str      sb, [r7, #0x30]          ; 0224687C 309087e5
	cmp      r0, #0                   ; 02246880 000050e3
	ble      .loc_02246A20            ; 02246884 650000da
.loc_02246888:
	ldr      r0, [r7, #0x50]          ; 02246888 500097e5
	mov      r1, sb                   ; 0224688C 0910a0e1
	bl       Thunk_020AEDCC           ; 02246890 4da1f9eb
	lsl      r0, r0, #0x10            ; 02246894 0008a0e1
	asr      sl, r0, #0x10            ; 02246898 40a8a0e1
	mov      r0, sl                   ; 0224689C 0a00a0e1
	bl       ItemGetRecord            ; 022468A0 0f98f9eb
	mov      r6, r0                   ; 022468A4 0060a0e1
	ldr      r2, [r7, #0x38]          ; 022468A8 382097e5
	ldr      r0, [r7, #0x30]          ; 022468AC 300097e5
	mul      r1, r0, r4               ; 022468B0 900401e0
	strh     r5, [r2, r1]             ; 022468B4 b15082e1
	ldr      r0, [r7, #0x38]          ; 022468B8 380097e5
	ldr      r1, [r7, #0x30]          ; 022468BC 301097e5
	mla      r0, r1, r4, r0           ; 022468C0 910420e0
	strh     sb, [r0, #0xc]           ; 022468C4 bc90c0e1
	ldr      r0, [r6, #0xc]           ; 022468C8 0c0096e5
	ldrsh    r0, [r0]                 ; 022468CC f000d0e1
	cmp      r0, r8                   ; 022468D0 080050e1
	bne      .loc_02246A10            ; 022468D4 4d00001a
	ldr      r0, [r7, #0x38]          ; 022468D8 380097e5
	ldr      r1, [r7, #0x30]          ; 022468DC 301097e5
	mov      r2, sl                   ; 022468E0 0a20a0e1
	bl       Memcpy_02246A90          ; 022468E4 690000eb
	cmp      r0, #0                   ; 022468E8 000050e3
	bne      .loc_02246A10            ; 022468EC 4700001a
	ldr      r1, [r7, #0x38]          ; 022468F0 381097e5
	ldr      r2, [r7, #0x30]          ; 022468F4 302097e5
	mov      r0, sl                   ; 022468F8 0a00a0e1
	mla      r1, r2, r4, r1           ; 022468FC 921421e0
	strh     sl, [r1, #8]             ; 02246900 b8a0c1e1
	bl       Sub_02248314             ; 02246904 820600eb
	mov      fp, r0                   ; 02246908 00b0a0e1
	ldr      r0, [r6, #0xc]           ; 0224690C 0c0096e5
	cmp      r8, #1                   ; 02246910 010058e3
	ldrsh    r0, [r0, #2]             ; 02246914 f200d0e1
	bne      .loc_0224698C            ; 02246918 1b00001a
	bl       Memcpy_0210FE04          ; 0224691C 3825fbeb
	ldr      r3, [r0, #4]             ; 02246920 043090e5
	ldr      r0, [r7, #0x38]          ; 02246924 380097e5
	ldr      r2, [r7, #0x30]          ; 02246928 302097e5
	mov      r1, sl                   ; 0224692C 0a10a0e1
	mla      r0, r2, r4, r0           ; 02246930 920420e0
	strh     r3, [r0, #0xa]           ; 02246934 ba30c0e1
	ldr      r0, [r7, #0x50]          ; 02246938 500097e5
	bl       Thunk_020AEFBC           ; 0224693C 9ea1f9eb
	cmp      r1, #0                   ; 02246940 000051e3
	cmpeq    r0, #0                   ; 02246944 00005003
	ldreq    r0, [r7, #0x38]          ; 02246948 38009705
	ldreq    r1, [r7, #0x30]          ; 0224694C 30109705
	mlaeq    r0, r1, r4, r0           ; 02246950 91042000
	streq    r5, [r0, #0x10]          ; 02246954 10508005
	beq      .loc_022469A4            ; 02246958 1100000a
	ldr      r2, [r7, #0x30]          ; 0224695C 302097e5
	ldr      r6, [r7, #0x38]          ; 02246960 386097e5
	mul      r3, r2, r4               ; 02246964 920403e0
	ldrh     r2, [r6, r3]             ; 02246968 b32096e1
	orr      r2, r2, #1               ; 0224696C 012082e3
	strh     r2, [r6, r3]             ; 02246970 b32086e1
	bl       DigimonFindByUid         ; 02246974 4c9df9eb
	ldr      r1, [r7, #0x38]          ; 02246978 381097e5
	ldr      r2, [r7, #0x30]          ; 0224697C 302097e5
	mla      r1, r2, r4, r1           ; 02246980 921421e0
	str      r0, [r1, #0x10]          ; 02246984 100081e5
	b        .loc_022469A4            ; 02246988 050000ea
.loc_0224698C:
	bl       Memcpy_0210FE40          ; 0224698C 2b25fbeb
	ldr      r2, [r0, #4]             ; 02246990 042090e5
	ldr      r0, [r7, #0x38]          ; 02246994 380097e5
	ldr      r1, [r7, #0x30]          ; 02246998 301097e5
	mla      r0, r1, r4, r0           ; 0224699C 910420e0
	strh     r2, [r0, #0xa]           ; 022469A0 ba20c0e1
.loc_022469A4:
	ldr      r1, [pc, #0xe0]          ; 022469A4 e0109fe5
	str      r5, [sp, #0x20]          ; 022469A8 20508de5
	str      r1, [sp, #0x10]          ; 022469AC 10108de5
	mov      r1, #0x120               ; 022469B0 121ea0e3
	str      r1, [sp, #0x14]          ; 022469B4 14108de5
	mov      r1, #0x60                ; 022469B8 6010a0e3
	str      r1, [sp, #0x18]          ; 022469BC 18108de5
	mov      r1, #0x16                ; 022469C0 1610a0e3
	strb     r1, [sp, #0x28]          ; 022469C4 2810cde5
	mov      r1, #2                   ; 022469C8 0210a0e3
	strb     r1, [sp, #0x29]          ; 022469CC 2910cde5
	add      r1, sp, #0x10            ; 022469D0 10108de2
	str      r1, [sp]                 ; 022469D4 00108de5
	ldr      r2, [r7, #0x30]          ; 022469D8 302097e5
	mov      r0, fp                   ; 022469DC 0b00a0e1
	add      r2, r2, #3               ; 022469E0 032082e2
	mov      r1, r5                   ; 022469E4 0510a0e1
	mov      r3, r5                   ; 022469E8 0530a0e1
	and      r2, r2, #0xff            ; 022469EC ff2002e2
	bl       ObjCreate                ; 022469F0 edf7f8eb
	ldr      r1, [r7, #0x38]          ; 022469F4 381097e5
	ldr      r2, [r7, #0x30]          ; 022469F8 302097e5
	mla      r1, r2, r4, r1           ; 022469FC 921421e0
	str      r0, [r1, #4]             ; 02246A00 040081e5
	ldr      r0, [r7, #0x30]          ; 02246A04 300097e5
	add      r0, r0, #1               ; 02246A08 010080e2
	str      r0, [r7, #0x30]          ; 02246A0C 300087e5
.loc_02246A10:
	ldr      r0, [sp, #4]             ; 02246A10 04009de5
	add      sb, sb, #1               ; 02246A14 019089e2
	cmp      sb, r0                   ; 02246A18 000059e1
	blt      .loc_02246888            ; 02246A1C 99ffffba
.loc_02246A20:
	mov      r4, #0                   ; 02246A20 0040a0e3
	mov      r0, r7                   ; 02246A24 0700a0e1
	mov      r1, r4                   ; 02246A28 0410a0e1
	mov      r5, #0x14                ; 02246A2C 1450a0e3
	bl       Sub_02247054             ; 02246A30 870100eb
	ldrsh    r2, [r7, #0x2c]          ; 02246A34 fc22d7e1
	sub      r0, r4, #1               ; 02246A38 010044e2
	cmp      r2, r0                   ; 02246A3C 000052e1
	ldrne    r3, [r7, #0x30]          ; 02246A40 30309715
	cmpne    r3, #0                   ; 02246A44 00005313
	addle    sp, sp, #0xd0            ; 02246A48 d0d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02246A4C f88fbdd8
	ldr      r1, [r7, #0x38]          ; 02246A50 381097e5
.loc_02246A54:
	mla      r0, r4, r5, r1           ; 02246A54 941520e0
	ldrsh    r0, [r0, #8]             ; 02246A58 f800d0e1
	cmp      r2, r0                   ; 02246A5C 000052e1
	strheq   r4, [r7, #0x2e]          ; 02246A60 be42c701
	ldrsheq  r0, [r7, #0x2e]          ; 02246A64 fe02d701
	addeq    sp, sp, #0xd0            ; 02246A68 d0d08d02
	streq    r0, [r7, #0x34]          ; 02246A6C 34008705
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02246A70 f88fbd08
	add      r4, r4, #1               ; 02246A74 014084e2
	cmp      r4, r3                   ; 02246A78 030054e1
	blt      .loc_02246A54            ; 02246A7C f4ffffba
	add      sp, sp, #0xd0            ; 02246A80 d0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02246A84 f88fbde8
	.word    0x02173614          ; 02246A88
	.word    0x00020065          ; 02246A8C


Memcpy_02246A90::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02246A90, 0x70 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02246A90 f0412de9
	mov      r7, r0                   ; 02246A94 0070a0e1
	mov      r6, r1                   ; 02246A98 0160a0e1
	mov      r0, r2                   ; 02246A9C 0200a0e1
	bl       ItemGetRecord            ; 02246AA0 8f97f9eb
	mov      r4, r0                   ; 02246AA4 0040a0e1
	cmp      r6, #0                   ; 02246AA8 000056e3
	mov      r5, #0                   ; 02246AAC 0050a0e3
	ble      .loc_02246AF8            ; 02246AB0 100000da
	mov      r8, #0x14                ; 02246AB4 1480a0e3
.loc_02246AB8:
	mla      r0, r5, r8, r7           ; 02246AB8 957820e0
	ldrsh    r0, [r0, #8]             ; 02246ABC f800d0e1
	bl       ItemGetRecord            ; 02246AC0 8797f9eb
	ldr      r3, [r0, #0xc]           ; 02246AC4 0c3090e5
	ldr      r2, [r4, #0xc]           ; 02246AC8 0c2094e5
	ldrsh    r0, [r3]                 ; 02246ACC f000d3e1
	ldrsh    r1, [r2]                 ; 02246AD0 f010d2e1
	cmp      r1, r0                   ; 02246AD4 000051e1
	ldrsheq  r1, [r2, #2]             ; 02246AD8 f210d201
	ldrsheq  r0, [r3, #2]             ; 02246ADC f200d301
	cmpeq    r1, r0                   ; 02246AE0 00005101
	moveq    r0, #1                   ; 02246AE4 0100a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 02246AE8 f081bd08
	add      r5, r5, #1               ; 02246AEC 015085e2
	cmp      r5, r6                   ; 02246AF0 060055e1
	blt      .loc_02246AB8            ; 02246AF4 efffffba
.loc_02246AF8:
	mov      r0, #0                   ; 02246AF8 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02246AFC f081bde8


Sub_02246B00::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02246B00, 0x104 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02246B00 78402de9
	sub      sp, sp, #0xc             ; 02246B04 0cd04de2
	bl       TaskGetCurrent           ; 02246B08 8cc9f8eb
	mov      r4, r0                   ; 02246B0C 0040a0e1
	ldr      r0, [r4, #0x30]          ; 02246B10 300094e5
	mov      r6, #0                   ; 02246B14 0060a0e3
	cmp      r0, #0                   ; 02246B18 000050e3
	ble      .loc_02246B44            ; 02246B1C 080000da
	mov      r5, #0x14                ; 02246B20 1450a0e3
.loc_02246B24:
	ldr      r0, [r4, #0x38]          ; 02246B24 380094e5
	mla      r0, r6, r5, r0           ; 02246B28 960520e0
	ldr      r0, [r0, #4]             ; 02246B2C 040090e5
	bl       ObjDestroy               ; 02246B30 9bf8f8eb
	ldr      r0, [r4, #0x30]          ; 02246B34 300094e5
	add      r6, r6, #1               ; 02246B38 016086e2
	cmp      r6, r0                   ; 02246B3C 000056e1
	blt      .loc_02246B24            ; 02246B40 f7ffffba
.loc_02246B44:
	ldr      r0, [r4, #0x40]          ; 02246B44 400094e5
	bl       ObjDestroy               ; 02246B48 95f8f8eb
	ldr      r0, [r4, #0x3c]          ; 02246B4C 3c0094e5
	bl       ObjDestroy               ; 02246B50 93f8f8eb
	ldr      r0, [r4, #0x44]          ; 02246B54 440094e5
	bl       ObjDestroy               ; 02246B58 91f8f8eb
	mov      r3, #0xd                 ; 02246B5C 0d30a0e3
	str      r3, [sp]                 ; 02246B60 00308de5
	mov      r0, #2                   ; 02246B64 0200a0e3
	str      r0, [sp, #4]             ; 02246B68 04008de5
	mov      r0, #0                   ; 02246B6C 0000a0e3
	str      r0, [sp, #8]             ; 02246B70 08008de5
	mov      r1, #1                   ; 02246B74 0110a0e3
	mov      r2, #0x10                ; 02246B78 1020a0e3
	bl       GfxDrawClipped           ; 02246B7C 5cdaf8eb
	ldr      r0, [r4, #0x48]          ; 02246B80 480094e5
	bl       GfxResourceFree          ; 02246B84 a309f9eb
	ldr      r5, [r4, #0x48]          ; 02246B88 485094e5
	cmp      r5, #0                   ; 02246B8C 000055e3
	beq      .loc_02246B98            ; 02246B90 0000000a
	bl       AllocCountDec            ; 02246B94 65cdf8eb
.loc_02246B98:
	ldr      r0, [pc, #0x5c]          ; 02246B98 5c009fe5
	mov      r1, r5                   ; 02246B9C 0510a0e1
	ldr      r0, [r0]                 ; 02246BA0 000090e5
	bl       HeapFree                 ; 02246BA4 d486f7eb
	ldr      r1, [r4, #0x4c]          ; 02246BA8 4c1094e5
	mov      r0, #1                   ; 02246BAC 0100a0e3
	bl       Sub_02080EC0             ; 02246BB0 c2e8f8eb
	ldr      r5, [r4, #0x38]          ; 02246BB4 385094e5
	cmp      r5, #0                   ; 02246BB8 000055e3
	beq      .loc_02246BC4            ; 02246BBC 0000000a
	bl       AllocCountDec            ; 02246BC0 5acdf8eb
.loc_02246BC4:
	ldr      r0, [pc, #0x30]          ; 02246BC4 30009fe5
	mov      r1, r5                   ; 02246BC8 0510a0e1
	ldr      r0, [r0]                 ; 02246BCC 000090e5
	bl       HeapFree                 ; 02246BD0 c986f7eb
	ldr      r0, [r4, #0x1c]          ; 02246BD4 1c0094e5
	tst      r0, #0x20000000          ; 02246BD8 020210e3
	beq      .loc_02246BE8            ; 02246BDC 0100000a
	ldr      r0, [r4, #0x58]          ; 02246BE0 580094e5
	bl       MsgFreeSlot              ; 02246BE4 0b7bf9eb
.loc_02246BE8:
	ldr      r0, [pc, #0x10]          ; 02246BE8 10009fe5
	mov      r1, #0                   ; 02246BEC 0010a0e3
	str      r1, [r0]                 ; 02246BF0 001080e5
	add      sp, sp, #0xc             ; 02246BF4 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 02246BF8 7880bde8
	.word    0x02173614          ; 02246BFC
	.word    0x02263954          ; 02246C00


Sub_02246C04::
; Uses multiply instructions
; Contains a loop
; arm at 0x02246C04, 0x11C bytes
; calls: Sub_02246DA0, Memcpy_02246D20, Sub_02246D7C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02246C04 f8402de9
	mov      r5, r0                   ; 02246C08 0050a0e1
	mov      r4, #1                   ; 02246C0C 0140a0e3
	bl       Sub_02246DA0             ; 02246C10 620000eb
	cmp      r0, #0                   ; 02246C14 000050e3
	beq      .loc_02246D18            ; 02246C18 3e00000a
	bl       PadGetPressed            ; 02246C1C e7cdf8eb
	mov      r6, r0                   ; 02246C20 0060a0e1
	bl       PadGetRepeat             ; 02246C24 f1cdf8eb
	mov      r7, r0                   ; 02246C28 0070a0e1
	bl       TouchGetX                ; 02246C2C dfd1f8eb
	bl       TouchGetY                ; 02246C30 e2d1f8eb
	mov      r0, r5                   ; 02246C34 0500a0e1
	bl       Memcpy_02246D20          ; 02246C38 380000eb
	sub      r1, r4, #2               ; 02246C3C 021044e2
	cmp      r0, r1                   ; 02246C40 010050e1
	ldrsheq  r0, [r5, #0x2e]          ; 02246C44 fe02d501
	tst      r7, #0x40                ; 02246C48 400017e3
	bne      .loc_02246C5C            ; 02246C4C 0200001a
	ldrsh    r1, [r5, #0x2e]          ; 02246C50 fe12d5e1
	cmp      r1, r0                   ; 02246C54 000051e1
	ble      .loc_02246C78            ; 02246C58 060000da
.loc_02246C5C:
	mov      r0, #8                   ; 02246C5C 0800a0e3
	bl       SoundEffectPlay          ; 02246C60 5b15f9eb
	ldrsh    r1, [r5, #0x2e]          ; 02246C64 fe12d5e1
	mov      r0, r5                   ; 02246C68 0500a0e1
	sub      r1, r1, #1               ; 02246C6C 011041e2
.loc_02246C70:
	bl       Sub_02246D7C             ; 02246C70 410000eb
	b        .loc_02246D18            ; 02246C74 270000ea
.loc_02246C78:
	tst      r7, #0x80                ; 02246C78 800017e3
	bne      .loc_02246C88            ; 02246C7C 0100001a
	cmp      r1, r0                   ; 02246C80 000051e1
	bge      .loc_02246CA0            ; 02246C84 050000aa
.loc_02246C88:
	mov      r0, #8                   ; 02246C88 0800a0e3
	bl       SoundEffectPlay          ; 02246C8C 5015f9eb
	ldrsh    r1, [r5, #0x2e]          ; 02246C90 fe12d5e1
	mov      r0, r5                   ; 02246C94 0500a0e1
	add      r1, r1, #1               ; 02246C98 011081e2
	b        .loc_02246C70            ; 02246C9C f3ffffea
.loc_02246CA0:
	tst      r6, #2                   ; 02246CA0 020016e3
	bne      .loc_02246CB8            ; 02246CA4 0300001a
	ldr      r0, [r5, #0x44]          ; 02246CA8 440095e5
	bl       CacheMpu_02098DB4        ; 02246CAC 4048f9eb
	cmp      r0, #0                   ; 02246CB0 000050e3
	beq      .loc_02246CD8            ; 02246CB4 0700000a
.loc_02246CB8:
	mov      r4, #2                   ; 02246CB8 0240a0e3
	mov      r0, r4                   ; 02246CBC 0400a0e1
	bl       SoundEffectPlay          ; 02246CC0 4315f9eb
	ldr      r0, [r5, #0x54]          ; 02246CC4 540095e5
	sub      r1, r4, #3               ; 02246CC8 031044e2
	str      r1, [r0]                 ; 02246CCC 001080e5
	mov      r4, #0                   ; 02246CD0 0040a0e3
	b        .loc_02246D18            ; 02246CD4 0f0000ea
.loc_02246CD8:
	tst      r6, #1                   ; 02246CD8 010016e3
	bne      .loc_02246CF0            ; 02246CDC 0300001a
	ldr      r0, [r5, #0x3c]          ; 02246CE0 3c0095e5
	bl       CacheMpu_02098DB4        ; 02246CE4 3248f9eb
	cmp      r0, #0                   ; 02246CE8 000050e3
	beq      .loc_02246D18            ; 02246CEC 0900000a
.loc_02246CF0:
	mov      r4, #0                   ; 02246CF0 0040a0e3
	mov      r0, r4                   ; 02246CF4 0400a0e1
	bl       SoundEffectPlay          ; 02246CF8 3515f9eb
	ldrsh    r1, [r5, #0x2e]          ; 02246CFC fe12d5e1
	ldr      r2, [r5, #0x38]          ; 02246D00 382095e5
	mov      r0, #0x14                ; 02246D04 1400a0e3
	smlabb   r0, r1, r0, r2           ; 02246D08 812000e1
	ldrsh    r1, [r0, #8]             ; 02246D0C f810d0e1
	ldr      r0, [r5, #0x54]          ; 02246D10 540095e5
	str      r1, [r0]                 ; 02246D14 001080e5
.loc_02246D18:
	mov      r0, r4                   ; 02246D18 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02246D1C f880bde8


Memcpy_02246D20::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02246D20, 0x5C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02246D20 f0412de9
	mov      r7, r0                   ; 02246D24 0070a0e1
	ldr      r4, [r7, #0x38]          ; 02246D28 384097e5
	mvn      r6, #0                   ; 02246D2C 0060e0e3
	bl       TouchGetX                ; 02246D30 9ed1f8eb
	bl       TouchGetY                ; 02246D34 a1d1f8eb
	ldr      r0, [r7, #0x30]          ; 02246D38 300097e5
	mov      r5, #0                   ; 02246D3C 0050a0e3
	cmp      r0, #0                   ; 02246D40 000050e3
	ble      .loc_02246D74            ; 02246D44 0a0000da
	mov      r8, #0x14                ; 02246D48 1480a0e3
.loc_02246D4C:
	mla      r0, r5, r8, r4           ; 02246D4C 954820e0
	ldr      r0, [r0, #4]             ; 02246D50 040090e5
	bl       CacheMpu_02098DB4        ; 02246D54 1648f9eb
	cmp      r0, #0                   ; 02246D58 000050e3
	movne    r6, r5                   ; 02246D5C 0560a011
	bne      .loc_02246D74            ; 02246D60 0300001a
	ldr      r0, [r7, #0x30]          ; 02246D64 300097e5
	add      r5, r5, #1               ; 02246D68 015085e2
	cmp      r5, r0                   ; 02246D6C 000055e1
	blt      .loc_02246D4C            ; 02246D70 f5ffffba
.loc_02246D74:
	mov      r0, r6                   ; 02246D74 0600a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 02246D78 f081bde8


Sub_02246D7C::
; Leaf function (calls nothing)
; arm at 0x02246D7C, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [r0, #0x30]          ; 02246D7C 302090e5
	sub      r2, r2, #1               ; 02246D80 012042e2
	cmp      r1, r2                   ; 02246D84 020051e1
	movgt    r1, r2                   ; 02246D88 0210a0c1
	bgt      .loc_02246D98            ; 02246D8C 010000ca
	cmp      r1, #0                   ; 02246D90 000051e3
	movlt    r1, #0                   ; 02246D94 0010a0b3
.loc_02246D98:
	str      r1, [r0, #0x34]          ; 02246D98 341080e5
	bx       lr                       ; 02246D9C 1eff2fe1


Sub_02246DA0::
; General logic (not yet identified)
; arm at 0x02246DA0, 0x48 bytes
; calls: Sub_02246E60, Memcpy_02246DE8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02246DA0 10402de9
	mov      r4, r0                   ; 02246DA4 0040a0e1
	bl       Sub_02246E60             ; 02246DA8 2c0000eb
	cmp      r0, #0                   ; 02246DAC 000050e3
	beq      .loc_02246DE0            ; 02246DB0 0a00000a
	ldrsh    r1, [r4, #0x2e]          ; 02246DB4 fe12d4e1
	ldr      r0, [r4, #0x34]          ; 02246DB8 340094e5
	cmp      r0, r1                   ; 02246DBC 010050e1
	moveq    r0, #1                   ; 02246DC0 0100a003
	popeq    {r4, pc}                 ; 02246DC4 1080bd08
	sublt    r0, r1, #1               ; 02246DC8 010041b2
	addge    r0, r1, #1               ; 02246DCC 010081a2
	strh     r0, [r4, #0x2e]          ; 02246DD0 be02c4e1
	ldrsh    r1, [r4, #0x2e]          ; 02246DD4 fe12d4e1
	mov      r0, r4                   ; 02246DD8 0400a0e1
	bl       Memcpy_02246DE8          ; 02246DDC 010000eb
.loc_02246DE0:
	mov      r0, #0                   ; 02246DE0 0000a0e3
	pop      {r4, pc}                 ; 02246DE4 1080bde8


Memcpy_02246DE8::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02246DE8, 0x78 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02246DE8 f8432de9
	mov      r7, r0                   ; 02246DEC 0070a0e1
	ldr      r0, [r7, #0x30]          ; 02246DF0 300097e5
	mov      r6, r1                   ; 02246DF4 0160a0e1
	cmp      r0, #0                   ; 02246DF8 000050e3
	mov      r5, #0                   ; 02246DFC 0050a0e3
	ble      .loc_02246E4C            ; 02246E00 110000da
	; ptr 0x022610F8
	ldr      r4, [pc, #0x50]          ; 02246E04 50409fe5
	mov      sb, #0xc000              ; 02246E08 0399a0e3
	mov      r8, #0x14                ; 02246E0C 1480a0e3
.loc_02246E10:
	ldr      r0, [r7, #0x38]          ; 02246E10 380097e5
	add      r1, r5, #5               ; 02246E14 051085e2
	mla      r3, r5, r8, r0           ; 02246E18 950823e0
	sub      r0, r1, r6               ; 02246E1C 060041e0
	lsl      r1, r0, #2               ; 02246E20 0011a0e1
	add      r0, r4, r0, lsl #2       ; 02246E24 000184e0
	ldrsh    r1, [r4, r1]             ; 02246E28 f11094e1
	ldrsh    r2, [r0, #2]             ; 02246E2C f220d0e1
	ldr      r0, [r3, #4]             ; 02246E30 040093e5
	mov      r3, sb                   ; 02246E34 0930a0e1
	bl       ObjMoveTo                ; 02246E38 b7f8f8eb
	ldr      r0, [r7, #0x30]          ; 02246E3C 300097e5
	add      r5, r5, #1               ; 02246E40 015085e2
	cmp      r5, r0                   ; 02246E44 000055e1
	blt      .loc_02246E10            ; 02246E48 f0ffffba
.loc_02246E4C:
	ldr      r0, [r7, #0x1c]          ; 02246E4C 1c0097e5
	bic      r0, r0, #0x40000000      ; 02246E50 0101c0e3
	str      r0, [r7, #0x1c]          ; 02246E54 1c0087e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02246E58 f883bde8
	.word    0x022610F8          ; 02246E5C


Sub_02246E60::
; Uses multiply instructions
; Contains a loop
; arm at 0x02246E60, 0x190 bytes
; calls: Sub_022437B0, Sub_02246FF0, Thunk_0223ECFC
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02246E60 f0412de9
	mov      r6, r0                   ; 02246E64 0060a0e1
	ldr      r0, [r6, #0x1c]          ; 02246E68 1c0096e5
	mov      r5, #1                   ; 02246E6C 0150a0e3
	tst      r0, #0x40000000          ; 02246E70 010110e3
	movne    r0, r5                   ; 02246E74 0500a011
	popne    {r4, r5, r6, r7, r8, pc} ; 02246E78 f081bd18
	ldr      r0, [r6, #0x30]          ; 02246E7C 300096e5
	mov      r4, #0                   ; 02246E80 0040a0e3
	cmp      r0, #0                   ; 02246E84 000050e3
	ble      .loc_02246EBC            ; 02246E88 0b0000da
	mov      r8, r4                   ; 02246E8C 0480a0e1
	mov      r7, #0x14                ; 02246E90 1470a0e3
.loc_02246E94:
	ldr      r0, [r6, #0x38]          ; 02246E94 380096e5
	mla      r0, r4, r7, r0           ; 02246E98 940720e0
	ldr      r0, [r0, #4]             ; 02246E9C 040090e5
	bl       ObjGetFlags              ; 02246EA0 8cf8f8eb
	tst      r0, #0x30                ; 02246EA4 300010e3
	ldr      r0, [r6, #0x30]          ; 02246EA8 300096e5
	add      r4, r4, #1               ; 02246EAC 014084e2
	movne    r5, r8                   ; 02246EB0 0850a011
	cmp      r4, r0                   ; 02246EB4 000054e1
	blt      .loc_02246E94            ; 02246EB8 f5ffffba
.loc_02246EBC:
	cmp      r5, #1                   ; 02246EBC 010055e3
	bne      .loc_02246FE4            ; 02246EC0 4700001a
	ldrsh    r1, [r6, #0x2e]          ; 02246EC4 fe12d6e1
	mov      r0, #0x14                ; 02246EC8 1400a0e3
	ldr      r2, [r6, #0x38]          ; 02246ECC 382096e5
	smulbb   r0, r1, r0               ; 02246ED0 810060e1
	ldrh     r0, [r2, r0]             ; 02246ED4 b00092e1
	mov      r2, #0x68                ; 02246ED8 6820a0e3
	tst      r0, #1                   ; 02246EDC 010010e3
	ldr      r0, [r6, #0x40]          ; 02246EE0 400096e5
	beq      .loc_02246EF0            ; 02246EE4 0100000a
	mov      r1, #0xe8                ; 02246EE8 e810a0e3
	b        .loc_02246EF4            ; 02246EEC 000000ea
.loc_02246EF0:
	ldr      r1, [pc, #0xf4]          ; 02246EF0 f4109fe5
.loc_02246EF4:
	bl       ObjSetPosition           ; 02246EF4 daf7f8eb
	ldr      r0, [r6, #0x1c]          ; 02246EF8 1c0096e5
	tst      r0, #8                   ; 02246EFC 080010e3
	beq      .loc_02246F84            ; 02246F00 1f00000a
	ldrsh    r0, [r6, #0x2e]          ; 02246F04 fe02d6e1
	ldr      r1, [r6, #0x38]          ; 02246F08 381096e5
	mov      r4, #0x14                ; 02246F0C 1440a0e3
	smlabb   r0, r0, r4, r1           ; 02246F10 801400e1
	ldrsh    r0, [r0, #8]             ; 02246F14 f800d0e1
	bl       ItemGetRecord            ; 02246F18 7196f9eb
	ldr      r1, [r0, #0xc]           ; 02246F1C 0c1090e5
	ldrsh    r0, [r1]                 ; 02246F20 f000d1e1
	cmp      r0, #0                   ; 02246F24 000050e3
	ldrsh    r0, [r1, #2]             ; 02246F28 f200d1e1
	bne      .loc_02246F50            ; 02246F2C 0700001a
	bl       Memcpy_0210FE40          ; 02246F30 c223fbeb
	ldrh     r1, [r6, #0x60]          ; 02246F34 b016d6e1
	orr      r1, r1, #7               ; 02246F38 071081e3
	strh     r1, [r6, #0x60]          ; 02246F3C b016c6e1
	ldr      r1, [r0]                 ; 02246F40 001090e5
	add      r0, r6, #0x60            ; 02246F44 600086e2
	strh     r1, [r6, #0x62]          ; 02246F48 b216c6e1
	b        .loc_02246F80            ; 02246F4C 0b0000ea
.loc_02246F50:
	bl       Memcpy_0210FE04          ; 02246F50 ab23fbeb
	ldrh     r3, [r6, #0x60]          ; 02246F54 b036d6e1
	ldrsh    r1, [r6, #0x2e]          ; 02246F58 fe12d6e1
	ldr      r2, [r6, #0x38]          ; 02246F5C 382096e5
	orr      r3, r3, #7               ; 02246F60 073083e3
	strh     r3, [r6, #0x60]          ; 02246F64 b036c6e1
	ldr      r3, [r0]                 ; 02246F68 003090e5
	smlabb   r0, r1, r4, r2           ; 02246F6C 812400e1
	strh     r3, [r6, #0x62]          ; 02246F70 b236c6e1
	ldr      r1, [r0, #0x10]          ; 02246F74 101090e5
	add      r0, r6, #0x60            ; 02246F78 600086e2
	str      r1, [r6, #0x64]          ; 02246F7C 641086e5
.loc_02246F80:
	bl       Sub_022437B0             ; 02246F80 0af2ffeb
.loc_02246F84:
	mov      r0, r6                   ; 02246F84 0600a0e1
	bl       Sub_02246FF0             ; 02246F88 180000eb
	ldr      r0, [r6, #0x1c]          ; 02246F8C 1c0096e5
	tst      r0, #4                   ; 02246F90 040010e3
	beq      .loc_02246FD8            ; 02246F94 0f00000a
	bl       Thunk_0223ECFC           ; 02246F98 57dfffeb
	ldrsh    r2, [r6, #0x2e]          ; 02246F9C fe22d6e1
	ldr      r3, [r6, #0x38]          ; 02246FA0 383096e5
	mov      r1, #0x14                ; 02246FA4 1410a0e3
	smlabb   r1, r2, r1, r3           ; 02246FA8 823101e1
	ldrsh    r1, [r1, #0xc]           ; 02246FAC fc10d1e1
	mov      r2, r0                   ; 02246FB0 0020a0e1
	mov      r0, #0                   ; 02246FB4 0000a0e3
	rsb      r1, r1, #5               ; 02246FB8 051061e2
	add      r2, r2, r1, lsl #2       ; 02246FBC 012182e0
	ldrsh    r1, [r2, #0x24]          ; 02246FC0 f412d2e1
	ldrsh    r2, [r2, #0x26]          ; 02246FC4 f622d2e1
	mov      r3, r0                   ; 02246FC8 0030a0e1
	sub      r1, r1, #0x50            ; 02246FCC 501041e2
	sub      r2, r2, #0x70            ; 02246FD0 702042e2
	bl       CameraSet                ; 02246FD4 d592f9eb
.loc_02246FD8:
	ldr      r0, [r6, #0x1c]          ; 02246FD8 1c0096e5
	orr      r0, r0, #0x40000000      ; 02246FDC 010180e3
	str      r0, [r6, #0x1c]          ; 02246FE0 1c0086e5
.loc_02246FE4:
	mov      r0, r5                   ; 02246FE4 0500a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 02246FE8 f081bde8
	.word    0x000004CF          ; 02246FEC


Sub_02246FF0::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02246FF0, 0x64 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02246FF0 38402de9
	sub      sp, sp, #8               ; 02246FF4 08d04de2
	mov      r5, r0                   ; 02246FF8 0050a0e1
	ldr      r0, [r5, #0x48]          ; 02246FFC 480095e5
	bl       CanvasClear              ; 02247000 b208f9eb
	ldrsh    r0, [r5, #0x2e]          ; 02247004 fe02d5e1
	ldr      r1, [r5, #0x38]          ; 02247008 381095e5
	mov      r4, #0x14                ; 0224700C 1440a0e3
	smlabb   r0, r0, r4, r1           ; 02247010 801400e1
	ldrsh    r1, [r0, #0xa]           ; 02247014 fa10d0e1
	ldr      r0, [r5, #0x58]          ; 02247018 580095e5
	bl       MsgGetString             ; 0224701C 127af9eb
	mov      r1, #0                   ; 02247020 0010a0e3
	ldr      r5, [r5, #0x48]          ; 02247024 485095e5
	sub      r2, r4, #0x15            ; 02247028 152044e2
	str      r2, [sp]                 ; 0224702C 00208de5
	str      r0, [sp, #4]             ; 02247030 04008de5
	mov      r0, r5                   ; 02247034 0500a0e1
	mov      r2, r1                   ; 02247038 0120a0e1
	mov      r3, r1                   ; 0224703C 0130a0e1
	bl       CanvasDrawText           ; 02247040 8d08f9eb
	mov      r0, r5                   ; 02247044 0500a0e1
	bl       CanvasUpload             ; 02247048 9508f9eb
	add      sp, sp, #8               ; 0224704C 08d08de2
	pop      {r3, r4, r5, pc}         ; 02247050 3880bde8


Sub_02247054::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02247054, 0xD8 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02247054 f8402de9
	mov      r5, r0                   ; 02247058 0050a0e1
	cmp      r1, #0                   ; 0224705C 000051e3
	ldr      r0, [r5, #0x30]          ; 02247060 300095e5
	mov      r4, #0                   ; 02247064 0040a0e3
	beq      .loc_022470CC            ; 02247068 1700000a
	cmp      r0, #0                   ; 0224706C 000050e3
	ble      .loc_022470A0            ; 02247070 0a0000da
	mov      r7, #2                   ; 02247074 0270a0e3
	mov      r6, #0x14                ; 02247078 1460a0e3
.loc_0224707C:
	ldr      r0, [r5, #0x38]          ; 0224707C 380095e5
	mov      r1, r7                   ; 02247080 0710a0e1
	mla      r0, r4, r6, r0           ; 02247084 940620e0
	ldr      r0, [r0, #4]             ; 02247088 040090e5
	bl       ObjFlagsClear            ; 0224708C 06f8f8eb
	ldr      r0, [r5, #0x30]          ; 02247090 300095e5
	add      r4, r4, #1               ; 02247094 014084e2
	cmp      r4, r0                   ; 02247098 000054e1
	blt      .loc_0224707C            ; 0224709C f6ffffba
.loc_022470A0:
	mov      r4, #2                   ; 022470A0 0240a0e3
	ldr      r0, [r5, #0x44]          ; 022470A4 440095e5
	mov      r1, r4                   ; 022470A8 0410a0e1
	bl       ObjFlagsClear            ; 022470AC fef7f8eb
	ldr      r0, [r5, #0x3c]          ; 022470B0 3c0095e5
	mov      r1, r4                   ; 022470B4 0410a0e1
	bl       ObjFlagsClear            ; 022470B8 fbf7f8eb
	ldr      r0, [r5, #0x40]          ; 022470BC 400095e5
	mov      r1, r4                   ; 022470C0 0410a0e1
	bl       ObjFlagsClear            ; 022470C4 f8f7f8eb
	pop      {r3, r4, r5, r6, r7, pc} ; 022470C8 f880bde8
.loc_022470CC:
	cmp      r0, #0                   ; 022470CC 000050e3
	ble      .loc_02247100            ; 022470D0 0a0000da
	mov      r7, #2                   ; 022470D4 0270a0e3
	mov      r6, #0x14                ; 022470D8 1460a0e3
.loc_022470DC:
	ldr      r0, [r5, #0x38]          ; 022470DC 380095e5
	mov      r1, r7                   ; 022470E0 0710a0e1
	mla      r0, r4, r6, r0           ; 022470E4 940620e0
	ldr      r0, [r0, #4]             ; 022470E8 040090e5
	bl       ObjFlagsSet              ; 022470EC e4f7f8eb
	ldr      r0, [r5, #0x30]          ; 022470F0 300095e5
	add      r4, r4, #1               ; 022470F4 014084e2
	cmp      r4, r0                   ; 022470F8 000054e1
	blt      .loc_022470DC            ; 022470FC f6ffffba
.loc_02247100:
	mov      r4, #2                   ; 02247100 0240a0e3
	ldr      r0, [r5, #0x44]          ; 02247104 440095e5
	mov      r1, r4                   ; 02247108 0410a0e1
	bl       ObjFlagsSet              ; 0224710C dcf7f8eb
	ldr      r0, [r5, #0x3c]          ; 02247110 3c0095e5
	mov      r1, r4                   ; 02247114 0410a0e1
	bl       ObjFlagsSet              ; 02247118 d9f7f8eb
	ldr      r0, [r5, #0x40]          ; 0224711C 400095e5
	mov      r1, r4                   ; 02247120 0410a0e1
	bl       ObjFlagsSet              ; 02247124 d6f7f8eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02247128 f880bde8


Sub_0224712C::
; Leaf function (calls nothing)
; arm at 0x0224712C, 0x44 bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0224712C 08402de9
	bl       ItemGetRecord            ; 02247130 eb95f9eb
	ldr      r1, [r0, #0xc]           ; 02247134 0c1090e5
	ldrsh    r0, [r1]                 ; 02247138 f000d1e1
	cmp      r0, #1                   ; 0224713C 010050e3
	bne      .loc_02247154            ; 02247140 0300001a
	ldrsh    r0, [r1, #2]             ; 02247144 f200d1e1
	bl       Memcpy_0210FE04          ; 02247148 2d23fbeb
	ldr      r0, [r0, #8]             ; 0224714C 080090e5
	pop      {r3, pc}                 ; 02247150 0880bde8
.loc_02247154:
	cmp      r0, #0                   ; 02247154 000050e3
	mvnne    r0, #0                   ; 02247158 0000e013
	popne    {r3, pc}                 ; 0224715C 0880bd18
	ldrsh    r0, [r1, #2]             ; 02247160 f200d1e1
	bl       Memcpy_0210FE40          ; 02247164 3523fbeb
	ldr      r0, [r0, #8]             ; 02247168 080090e5
	pop      {r3, pc}                 ; 0224716C 0880bde8


Sub_02247170::
; Leaf function (calls nothing)
; arm at 0x02247170, 0x1E0 bytes
; called from 8 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02247170 f8432de9
	sub      sp, sp, #0x40            ; 02247174 40d04de2
	ldr      ip, [sp, #0x60]          ; 02247178 60c09de5
	ldr      r5, [sp, #0x64]          ; 0224717C 64509de5
	mov      sb, r0                   ; 02247180 0090a0e1
	ldr      r4, [pc, #0x1b4]         ; 02247184 b4419fe5
	mov      r8, r1                   ; 02247188 0180a0e1
	mov      r0, #0x43                ; 0224718C 4300a0e3
	mov      r7, r2                   ; 02247190 0270a0e1
	mov      r6, r3                   ; 02247194 0360a0e1
	str      sb, [r4, #4]             ; 02247198 049084e5
	strh     ip, [sp, #0xc]           ; 0224719C bcc0cde1
	strh     r5, [sp, #0xe]           ; 022471A0 be50cde1
	bl       ImageLoad                ; 022471A4 df03f9eb
	cmp      r8, #0                   ; 022471A8 000058e3
	bne      .loc_022471BC            ; 022471AC 0200001a
	mov      r0, r7                   ; 022471B0 0700a0e1
	bl       Sub_02080E98             ; 022471B4 37e7f8eb
	b        .loc_022471D0            ; 022471B8 040000ea
.loc_022471BC:
	cmp      r8, #1                   ; 022471BC 010058e3
	movne    r0, #0                   ; 022471C0 0000a013
	bne      .loc_022471D0            ; 022471C4 0100001a
	mov      r0, r7                   ; 022471C8 0700a0e1
	bl       Sub_02080EAC             ; 022471CC 36e7f8eb
.loc_022471D0:
	str      r0, [sb, #0x20]          ; 022471D0 200089e5
	mov      r0, #0x43                ; 022471D4 4300a0e3
	bl       Sub_02088154             ; 022471D8 dd03f9eb
	add      r0, r0, #1               ; 022471DC 010080e2
	lsl      r0, r0, #0x10            ; 022471E0 0008a0e1
	cmp      r8, #0                   ; 022471E4 000058e3
	lsr      r1, r0, #0x10            ; 022471E8 2018a0e1
	bne      .loc_022471FC            ; 022471EC 0200001a
	mov      r0, r7                   ; 022471F0 0700a0e1
	bl       Sub_02080DF8             ; 022471F4 ffe6f8eb
	b        .loc_02247210            ; 022471F8 040000ea
.loc_022471FC:
	cmp      r8, #1                   ; 022471FC 010058e3
	ldrne    r0, [pc, #0x13c]         ; 02247200 3c019f15
	bne      .loc_02247210            ; 02247204 0100001a
	mov      r0, r7                   ; 02247208 0700a0e1
	bl       Sub_02080E48             ; 0224720C 0de7f8eb
.loc_02247210:
	strh     r0, [sb, #0xe]           ; 02247210 be00c9e1
	and      r0, r6, #0xff            ; 02247214 ff0006e2
	str      r0, [sp]                 ; 02247218 00008de5
	; ptr 0x022610E4
	ldr      r1, [pc, #0x124]         ; 0224721C 24119fe5
	add      r0, sp, #0xc             ; 02247220 0c008de2
	str      r1, [sp, #4]             ; 02247224 04108de5
	str      r0, [sp, #8]             ; 02247228 08008de5
	ldrh     r3, [sb, #0xe]           ; 0224722C be30d9e1
	mov      r0, r8                   ; 02247230 0800a0e1
	mov      r1, r7                   ; 02247234 0710a0e1
	mov      r2, #0x43                ; 02247238 4320a0e3
	bl       Sub_02087A48             ; 0224723C 0102f9eb
	ldr      r0, [pc, #0x104]         ; 02247240 04019fe5
	mov      r1, #0x50                ; 02247244 5010a0e3
	ldr      r0, [r0]                 ; 02247248 000090e5
	mov      r2, #4                   ; 0224724C 0420a0e3
	bl       HeapAlloc                ; 02247250 1d85f7eb
	movs     r4, r0                   ; 02247254 0040b0e1
	beq      .loc_02247260            ; 02247258 0000000a
	bl       AllocCountInc            ; 0224725C adcbf8eb
.loc_02247260:
	str      r4, [sb, #0x18]          ; 02247260 184089e5
	cmp      r8, #0                   ; 02247264 000058e3
	bne      .loc_0224727C            ; 02247268 0300001a
	mov      r0, r7                   ; 0224726C 0700a0e1
	mov      r1, #0xc1                ; 02247270 c110a0e3
	bl       Sub_02080DF8             ; 02247274 dfe6f8eb
	b        .loc_02247294            ; 02247278 050000ea
.loc_0224727C:
	cmp      r8, #1                   ; 0224727C 010058e3
	ldrne    r0, [pc, #0xbc]          ; 02247280 bc009f15
	bne      .loc_02247294            ; 02247284 0200001a
	mov      r0, r7                   ; 02247288 0700a0e1
	mov      r1, #0xc1                ; 0224728C c110a0e3
	bl       Sub_02080E48             ; 02247290 ece6f8eb
.loc_02247294:
	mov      r5, #0                   ; 02247294 0050a0e3
	strh     r0, [sb, #0xc]           ; 02247298 bc00c9e1
	sub      r4, r5, #1               ; 0224729C 014045e2
	mov      r3, #3                   ; 022472A0 0330a0e3
	mov      r2, #0xd                 ; 022472A4 0d20a0e3
	str      r8, [sp, #0x10]          ; 022472A8 10808de5
	str      r7, [sp, #0x14]          ; 022472AC 14708de5
	str      r5, [sp, #0x18]          ; 022472B0 18508de5
	str      r4, [sp, #0x1c]          ; 022472B4 1c408de5
	str      r6, [sp, #0x20]          ; 022472B8 20608de5
	str      r3, [sp, #0x24]          ; 022472BC 24308de5
	ldr      r1, [sp, #0x60]          ; 022472C0 60109de5
	str      r2, [sp, #0x28]          ; 022472C4 28208de5
	ldr      r0, [sp, #0x64]          ; 022472C8 64009de5
	add      r3, r1, #1               ; 022472CC 013081e2
	add      r2, r0, #1               ; 022472D0 012080e2
	strh     r5, [sp, #0x38]          ; 022472D4 b853cde1
	strh     r4, [sp, #0x3e]          ; 022472D8 be43cde1
	ldrh     ip, [sb, #0xc]           ; 022472DC bcc0d9e1
	mov      r1, #0x1e                ; 022472E0 1e10a0e3
	mov      r0, #4                   ; 022472E4 0400a0e3
	add      ip, ip, #1               ; 022472E8 01c08ce2
	strh     r1, [sp, #0x30]          ; 022472EC b013cde1
	str      ip, [sp, #0x2c]          ; 022472F0 2cc08de5
	strh     r3, [sp, #0x34]          ; 022472F4 b433cde1
	strh     r2, [sp, #0x36]          ; 022472F8 b623cde1
	strh     r0, [sp, #0x32]          ; 022472FC b203cde1
	ldr      r0, [sb, #0x18]          ; 02247300 180099e5
	add      r1, sp, #0x10            ; 02247304 10108de2
	bl       Thunk_02088E5C           ; 02247308 d306f9eb
	mov      r0, #1                   ; 0224730C 0100a0e3
	str      r4, [sb, #0x10]          ; 02247310 104089e5
	str      r5, [sb, #0x14]          ; 02247314 145089e5
	str      r8, [sb]                 ; 02247318 008089e5
	str      r7, [sb, #4]             ; 0224731C 047089e5
	str      r0, [sb, #8]             ; 02247320 080089e5
	ldrsh    r0, [sp, #0xc]           ; 02247324 fc00dde1
	strh     r0, [sb, #0x1c]          ; 02247328 bc01c9e1
	ldrsh    r0, [sp, #0xe]           ; 0224732C fe00dde1
	strh     r0, [sb, #0x1e]          ; 02247330 be01c9e1
	strb     r6, [sb, #0x24]          ; 02247334 2460c9e5
	add      sp, sp, #0x40            ; 02247338 40d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0224733C f883bde8
	.word    0x02263954          ; 02247340
	.word    0x0000FFFF          ; 02247344
	.word    0x022610E4          ; 02247348
	.word    0x02173614          ; 0224734C


Sub_02247350::
; General logic (not yet identified)
; arm at 0x02247350, 0xC4 bytes
; calls: Sub_02247414, Sub_0224742C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02247350 38402de9
	sub      sp, sp, #8               ; 02247354 08d04de2
	ldr      r0, [pc, #0xb0]          ; 02247358 b0009fe5
	ldr      r1, [r0, #4]             ; 0224735C 041090e5
	cmp      r1, #0                   ; 02247360 000051e3
	addeq    sp, sp, #8               ; 02247364 08d08d02
	popeq    {r3, r4, r5, pc}         ; 02247368 3880bd08
	ldr      r0, [r1, #0x10]          ; 0224736C 100091e5
	cmn      r0, #1                   ; 02247370 010070e3
	bne      .loc_02247388            ; 02247374 0300001a
	ldr      r0, [r1, #0x14]          ; 02247378 140091e5
	cmp      r0, #0                   ; 0224737C 000050e3
	addeq    sp, sp, #8               ; 02247380 08d08d02
	popeq    {r3, r4, r5, pc}         ; 02247384 3880bd08
.loc_02247388:
	ldr      r0, [r1, #0x18]          ; 02247388 180091e5
	bl       CanvasClear              ; 0224738C cf07f9eb
	ldr      r4, [pc, #0x78]          ; 02247390 78409fe5
	mvn      r5, #0                   ; 02247394 0050e0e3
	ldr      r1, [r4, #4]             ; 02247398 041094e5
	ldr      r0, [r1, #0x10]          ; 0224739C 100091e5
	cmp      r0, r5                   ; 022473A0 050050e1
	beq      .loc_022473C8            ; 022473A4 0700000a
	bl       MsgSetupPack3Slot6       ; 022473A8 38fcfaeb
	ldr      r0, [r4, #4]             ; 022473AC 040094e5
	ldr      r0, [r0, #0x10]          ; 022473B0 100090e5
	bl       Format_021064D8          ; 022473B4 47fcfaeb
	mov      r4, r0                   ; 022473B8 0040a0e1
	mov      r0, r5                   ; 022473BC 0500a0e1
	bl       Sub_02247414             ; 022473C0 130000eb
	b        .loc_022473D4            ; 022473C4 020000ea
.loc_022473C8:
	mov      r0, #0                   ; 022473C8 0000a0e3
	ldr      r4, [r1, #0x14]          ; 022473CC 144091e5
	bl       Sub_0224742C             ; 022473D0 150000eb
.loc_022473D4:
	ldr      r0, [pc, #0x34]          ; 022473D4 34009fe5
	mov      r1, #0                   ; 022473D8 0010a0e3
	ldr      r2, [r0, #4]             ; 022473DC 042090e5
	mvn      r0, #0                   ; 022473E0 0000e0e3
	ldr      r5, [r2, #0x18]          ; 022473E4 185092e5
	mov      r2, r1                   ; 022473E8 0120a0e1
	str      r0, [sp]                 ; 022473EC 00008de5
	mov      r0, r5                   ; 022473F0 0500a0e1
	mov      r3, r1                   ; 022473F4 0130a0e1
	str      r4, [sp, #4]             ; 022473F8 04408de5
	bl       CanvasDrawText           ; 022473FC 9e07f9eb
	mov      r0, r5                   ; 02247400 0500a0e1
	bl       CanvasUpload             ; 02247404 a607f9eb
	add      sp, sp, #8               ; 02247408 08d08de2
	pop      {r3, r4, r5, pc}         ; 0224740C 3880bde8
	.word    0x02263954          ; 02247410


Sub_02247414::
; Leaf function (calls nothing)
; arm at 0x02247414, 0x18 bytes
; called from 7 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 02247414 0c109fe5
	ldr      r1, [r1, #4]             ; 02247418 041091e5
	cmp      r1, #0                   ; 0224741C 000051e3
	strne    r0, [r1, #0x10]          ; 02247420 10008115
	bx       lr                       ; 02247424 1eff2fe1
	.word    0x02263954          ; 02247428


Sub_0224742C::
; Leaf function (calls nothing)
; arm at 0x0224742C, 0x18 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 0224742C 0c109fe5
	ldr      r1, [r1, #4]             ; 02247430 041091e5
	cmp      r1, #0                   ; 02247434 000051e3
	strne    r0, [r1, #0x14]          ; 02247438 14008115
	bx       lr                       ; 0224743C 1eff2fe1
	.word    0x02263954          ; 02247440


Sub_02247444::
; Leaf function (calls nothing)
; arm at 0x02247444, 0x94 bytes
; called from 3 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02247444 18402de9
	sub      sp, sp, #0xc             ; 02247448 0cd04de2
	cmp      r0, #0                   ; 0224744C 000050e3
	beq      .loc_02247498            ; 02247450 1000000a
	ldr      r4, [pc, #0x74]          ; 02247454 74409fe5
	; ptr 0x022610E4
	ldr      r1, [pc, #0x74]          ; 02247458 74109fe5
	ldr      ip, [r4, #4]             ; 0224745C 04c094e5
	mov      r2, #0x43                ; 02247460 4320a0e3
	ldrb     r3, [ip, #0x24]          ; 02247464 2430dce5
	add      r0, ip, #0x1c            ; 02247468 1c008ce2
	str      r3, [sp]                 ; 0224746C 00308de5
	str      r1, [sp, #4]             ; 02247470 04108de5
	str      r0, [sp, #8]             ; 02247474 08008de5
	ldrh     r3, [ip, #0xe]           ; 02247478 be30dce1
	ldm      ip, {r0, r1}             ; 0224747C 03009ce8
	bl       Sub_02087A48             ; 02247480 7001f9eb
	ldr      r0, [r4, #4]             ; 02247484 040094e5
	ldr      r0, [r0, #0x18]          ; 02247488 180090e5
	bl       Sub_020892E4             ; 0224748C 9407f9eb
	add      sp, sp, #0xc             ; 02247490 0cd08de2
	pop      {r3, r4, pc}             ; 02247494 1880bde8
.loc_02247498:
	ldr      r0, [pc, #0x30]          ; 02247498 30009fe5
	mov      r1, #0x20                ; 0224749C 2010a0e3
	ldr      r4, [r0, #4]             ; 022474A0 044090e5
	mov      r0, #6                   ; 022474A4 0600a0e3
	str      r1, [sp]                 ; 022474A8 00108de5
	str      r0, [sp, #4]             ; 022474AC 04008de5
	mov      r0, #0                   ; 022474B0 0000a0e3
	str      r0, [sp, #8]             ; 022474B4 08008de5
	ldrsh    r2, [r4, #0x1c]          ; 022474B8 fc21d4e1
	ldrsh    r3, [r4, #0x1e]          ; 022474BC fe31d4e1
	ldm      r4, {r0, r1}             ; 022474C0 030094e8
	bl       GfxDrawClipped           ; 022474C4 0ad8f8eb
	add      sp, sp, #0xc             ; 022474C8 0cd08de2
	pop      {r3, r4, pc}             ; 022474CC 1880bde8
	.word    0x02263954          ; 022474D0
	.word    0x022610E4          ; 022474D4


Sub_022474D8::
; Leaf function (calls nothing)
; arm at 0x022474D8, 0xC4 bytes
; called from 9 known site(s)
	.arm
	push     {r4, r5, lr}             ; 022474D8 30402de9
	sub      sp, sp, #0xc             ; 022474DC 0cd04de2
	ldr      r4, [pc, #0xac]          ; 022474E0 ac409fe5
	ldr      r0, [r4, #4]             ; 022474E4 040094e5
	cmp      r0, #0                   ; 022474E8 000050e3
	addeq    sp, sp, #0xc             ; 022474EC 0cd08d02
	popeq    {r4, r5, pc}             ; 022474F0 3080bd08
	ldr      r0, [r0, #0x18]          ; 022474F4 180090e5
	bl       GfxResourceFree          ; 022474F8 4607f9eb
	ldr      r0, [r4, #4]             ; 022474FC 040094e5
	ldr      r4, [r0, #0x18]          ; 02247500 184090e5
	cmp      r4, #0                   ; 02247504 000054e3
	beq      .loc_02247510            ; 02247508 0000000a
	bl       AllocCountDec            ; 0224750C 07cbf8eb
.loc_02247510:
	ldr      r0, [pc, #0x80]          ; 02247510 80009fe5
	mov      r1, r4                   ; 02247514 0410a0e1
	ldr      r0, [r0]                 ; 02247518 000090e5
	bl       HeapFree                 ; 0224751C 7684f7eb
	ldr      r0, [pc, #0x6c]          ; 02247520 6c009fe5
	ldr      r0, [r0, #4]             ; 02247524 040090e5
	ldr      r2, [r0]                 ; 02247528 002090e5
	ldr      r1, [r0, #0x20]          ; 0224752C 201090e5
	cmp      r2, #0                   ; 02247530 000052e3
	ldr      r0, [r0, #4]             ; 02247534 040090e5
	bne      .loc_02247544            ; 02247538 0100001a
	bl       Sub_02080EC0             ; 0224753C 5fe6f8eb
	b        .loc_02247550            ; 02247540 020000ea
.loc_02247544:
	cmp      r2, #1                   ; 02247544 010052e3
	bne      .loc_02247550            ; 02247548 0000001a
	bl       Sub_02080ED8             ; 0224754C 61e6f8eb
.loc_02247550:
	mov      r0, #0x43                ; 02247550 4300a0e3
	bl       ImageFree                ; 02247554 fb02f9eb
	ldr      r4, [pc, #0x34]          ; 02247558 34409fe5
	mov      r1, #0x20                ; 0224755C 2010a0e3
	ldr      ip, [r4, #4]             ; 02247560 04c094e5
	mov      r0, #6                   ; 02247564 0600a0e3
	str      r1, [sp]                 ; 02247568 00108de5
	str      r0, [sp, #4]             ; 0224756C 04008de5
	mov      r5, #0                   ; 02247570 0050a0e3
	str      r5, [sp, #8]             ; 02247574 08508de5
	ldrsh    r2, [ip, #0x1c]          ; 02247578 fc21dce1
	ldrsh    r3, [ip, #0x1e]          ; 0224757C fe31dce1
	ldm      ip, {r0, r1}             ; 02247580 03009ce8
	bl       GfxDrawClipped           ; 02247584 dad7f8eb
	str      r5, [r4, #4]             ; 02247588 045084e5
	add      sp, sp, #0xc             ; 0224758C 0cd08de2
	pop      {r4, r5, pc}             ; 02247590 3080bde8
	.word    0x02263954          ; 02247594
	.word    0x02173614          ; 02247598


Sub_0224759C::
; Leaf function (calls nothing)
; arm at 0x0224759C, 0x38 bytes
; called from 2 known site(s)
	.arm
	ldrsb    r2, [r0, #0x3b]          ; 0224759C db23d0e1
	lsl      r1, r1, #0x18            ; 022475A0 011ca0e1
	add      r1, r2, r1, asr #24      ; 022475A4 411c82e0
	strb     r1, [r0, #0x3b]          ; 022475A8 3b10c0e5
	ldrsb    r1, [r0, #0x3b]          ; 022475AC db13d0e1
	cmp      r1, #5                   ; 022475B0 050051e3
	movgt    r1, #5                   ; 022475B4 0510a0c3
	strbgt   r1, [r0, #0x3b]          ; 022475B8 3b10c0c5
	bgt      .loc_022475CC            ; 022475BC 020000ca
	cmp      r1, #0                   ; 022475C0 000051e3
	movlt    r1, #0                   ; 022475C4 0010a0b3
	strblt   r1, [r0, #0x3b]          ; 022475C8 3b10c0b5
.loc_022475CC:
	ldrsb    r0, [r0, #0x3b]          ; 022475CC db03d0e1
	bx       lr                       ; 022475D0 1eff2fe1


Thunk_022475D4::
; Thunk/veneer: forwards control to another routine
; arm at 0x022475D4, 0x8 bytes
; called from 1 known site(s)
	.arm
	ldrsb    r0, [r0, #0x3b]          ; 022475D4 db03d0e1
	bx       lr                       ; 022475D8 1eff2fe1


Memcpy_022475DC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022475DC, 0x3C bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 022475DC 70402de9
	mov      r6, r0                   ; 022475E0 0060a0e1
	mov      r5, r1                   ; 022475E4 0150a0e1
	mov      r4, #0                   ; 022475E8 0040a0e3
.loc_022475EC:
	mov      r0, r6                   ; 022475EC 0600a0e1
	mov      r1, r4                   ; 022475F0 0410a0e1
	bl       Thunk_020AEDCC           ; 022475F4 f49df9eb
	cmp      r5, r0                   ; 022475F8 000055e1
	moveq    r0, r4                   ; 022475FC 0400a001
	popeq    {r4, r5, r6, pc}         ; 02247600 7080bd08
	add      r4, r4, #1               ; 02247604 014084e2
	cmp      r4, #6                   ; 02247608 060054e3
	blt      .loc_022475EC            ; 0224760C f6ffffba
	mvn      r0, #0                   ; 02247610 0000e0e3
	pop      {r4, r5, r6, pc}         ; 02247614 7080bde8


Memcpy_02247618::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02247618, 0x38 bytes, class: memcpy
; called from 7 known site(s)
	.arm
	push     {r4, lr}                 ; 02247618 10402de9
	mov      lr, #0                   ; 0224761C 00e0a0e3
	mov      r4, lr                   ; 02247620 0e40a0e1
	mov      r2, #0x1c                ; 02247624 1c20a0e3
.loc_02247628:
	mla      ip, r4, r2, r0           ; 02247628 94022ce0
	ldr      r3, [ip, #0x18]          ; 0224762C 18309ce5
	cmp      r1, r3                   ; 02247630 030051e1
	ldreq    lr, [ip, #0x1c]          ; 02247634 1ce09c05
	beq      .loc_02247648            ; 02247638 0200000a
	add      r4, r4, #1               ; 0224763C 014084e2
	cmp      r4, #8                   ; 02247640 080054e3
	blt      .loc_02247628            ; 02247644 f7ffffba
.loc_02247648:
	mov      r0, lr                   ; 02247648 0e00a0e1
	pop      {r4, pc}                 ; 0224764C 1080bde8


Strlen_02247650::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02247650, 0x38 bytes, class: strlen
; called from 1 known site(s)
	.arm
	mov      ip, #0                   ; 02247650 00c0a0e3
.loc_02247654:
	add      r3, r0, ip, lsl #4       ; 02247654 0c3280e0
	ldr      r2, [r3, #0xf4]          ; 02247658 f42093e5
	cmp      r2, #0                   ; 0224765C 000052e3
	beq      .loc_02247674            ; 02247660 0300000a
	ldrsh    r2, [r3, #0xfc]          ; 02247664 fc2fd3e1
	cmp      r1, r2                   ; 02247668 020051e1
	ldreq    r0, [r3, #0xf8]          ; 0224766C f8009305
	bxeq     lr                       ; 02247670 1eff2f01
.loc_02247674:
	add      ip, ip, #1               ; 02247674 01c08ce2
	cmp      ip, #6                   ; 02247678 06005ce3
	blt      .loc_02247654            ; 0224767C f4ffffba
	mvn      r0, #0                   ; 02247680 0000e0e3
	bx       lr                       ; 02247684 1eff2fe1


Sub_02247688::
; Contains a loop
; arm at 0x02247688, 0x74 bytes
; calls: Thunk_0223ECFC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02247688 f0412de9
	mov      r6, r2                   ; 0224768C 0260a0e1
	mov      r4, #0                   ; 02247690 0040a0e3
	mov      r5, r3                   ; 02247694 0350a0e1
	str      r4, [r6]                 ; 02247698 004086e5
	mov      r8, r0                   ; 0224769C 0080a0e1
	mov      r7, r1                   ; 022476A0 0170a0e1
	str      r4, [r5]                 ; 022476A4 004085e5
	bl       Thunk_0223ECFC           ; 022476A8 93ddffeb
.loc_022476AC:
	add      r2, r8, r4, lsl #4       ; 022476AC 042288e0
	ldr      r1, [r2, #0xf4]          ; 022476B0 f41092e5
	cmp      r1, #0                   ; 022476B4 000051e3
	beq      .loc_022476E8            ; 022476B8 0a00000a
	ldrsh    r1, [r2, #0xfc]          ; 022476BC fc1fd2e1
	cmp      r7, r1                   ; 022476C0 010057e1
	bne      .loc_022476E8            ; 022476C4 0700001a
	rsb      r1, r4, #5               ; 022476C8 051064e2
	add      r2, r0, r1, lsl #2       ; 022476CC 012180e0
	ldrsh    r1, [r2, #0x3c]          ; 022476D0 fc13d2e1
	mov      r0, #1                   ; 022476D4 0100a0e3
	str      r1, [r6]                 ; 022476D8 001086e5
	ldrsh    r1, [r2, #0x3e]          ; 022476DC fe13d2e1
	str      r1, [r5]                 ; 022476E0 001085e5
	pop      {r4, r5, r6, r7, r8, pc} ; 022476E4 f081bde8
.loc_022476E8:
	add      r4, r4, #1               ; 022476E8 014084e2
	cmp      r4, #6                   ; 022476EC 060054e3
	blt      .loc_022476AC            ; 022476F0 edffffba
	mov      r0, #0                   ; 022476F4 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 022476F8 f081bde8


Sub_022476FC::
; Leaf function (calls nothing)
; arm at 0x022476FC, 0x218 bytes
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 022476FC f0472de9
	sub      sp, sp, #0x28            ; 02247700 28d04de2
	mov      r4, r0                   ; 02247704 0040a0e1
	ldrh     r0, [r4]                 ; 02247708 b000d4e1
	mvn      r2, #0                   ; 0224770C 0020e0e3
	str      r1, [r4, #0x28]          ; 02247710 281084e5
	str      r2, [r4, #0x20]          ; 02247714 202084e5
	tst      r0, #0x400               ; 02247718 010b10e3
	ldr      r0, [r1]                 ; 0224771C 000091e5
	orrne    r0, r0, #0x80            ; 02247720 80008013
	biceq    r0, r0, #0x80            ; 02247724 8000c003
	str      r0, [r1]                 ; 02247728 000081e5
	ldrh     r0, [r4]                 ; 0224772C b000d4e1
	tst      r0, #0x4000              ; 02247730 010910e3
	movne    r0, #0x88                ; 02247734 8800a013
	moveq    r0, #0x70                ; 02247738 7000a003
	strh     r0, [r4, #0x36]          ; 0224773C b603c4e1
	movne    r2, #0x18                ; 02247740 1820a013
	movne    r1, #0xc8                ; 02247744 c810a013
	strhne   r2, [r4, #0x30]          ; 02247748 b023c411
	moveq    r3, #0x10                ; 0224774C 1030a003
	moveq    r2, #0x38                ; 02247750 3820a003
	moveq    r1, #0xd8                ; 02247754 d810a003
	ldrh     r0, [r4]                 ; 02247758 b000d4e1
	strheq   r3, [r4, #0x30]          ; 0224775C b033c401
	strh     r2, [r4, #0x32]          ; 02247760 b223c4e1
	strh     r1, [r4, #0x34]          ; 02247764 b413c4e1
	tst      r0, #0x2000              ; 02247768 020a10e3
	bne      .loc_022477AC            ; 0224776C 0e00001a
	tst      r0, #0x1000              ; 02247770 010a10e3
	beq      .loc_02247794            ; 02247774 0600000a
	ldr      r1, [r4, #0x2c]          ; 02247778 2c1094e5
	; ptr 0x022610E4
	ldr      r0, [pc, #0x184]         ; 0224777C 84019fe5
	strh     r1, [r4, #0x1c]          ; 02247780 bc11c4e1
	ldrsh    r1, [r0, #0x28]          ; 02247784 f812d0e1
	str      r1, [r4, #0x14]          ; 02247788 141084e5
	ldrsh    r0, [r0, #0x2a]          ; 0224778C fa02d0e1
	b        .loc_022477A8            ; 02247790 040000ea
.loc_02247794:
	mov      r2, #0x7a                ; 02247794 7a20a0e3
	mov      r1, #0x80                ; 02247798 8010a0e3
	mov      r0, #0x60                ; 0224779C 6000a0e3
	strh     r2, [r4, #0x1c]          ; 022477A0 bc21c4e1
	str      r1, [r4, #0x14]          ; 022477A4 141084e5
.loc_022477A8:
	str      r0, [r4, #0x18]          ; 022477A8 180084e5
.loc_022477AC:
	ldr      sl, [pc, #0x158]         ; 022477AC 58a19fe5
	mov      sb, #0                   ; 022477B0 0090a0e3
	mov      r8, #0xa8                ; 022477B4 a880a0e3
	mov      r0, #8                   ; 022477B8 0800a0e3
	mov      r7, #0x1a                ; 022477BC 1a70a0e3
	mov      r6, #2                   ; 022477C0 0260a0e3
	str      r0, [sp, #8]             ; 022477C4 08008de5
	add      r5, sp, #4               ; 022477C8 04508de2
	str      sl, [sp, #4]             ; 022477CC 04a08de5
	str      sb, [sp, #0x14]          ; 022477D0 14908de5
	str      r8, [sp, #0xc]           ; 022477D4 0c808de5
	strb     r7, [sp, #0x1c]          ; 022477D8 1c70cde5
	strb     r6, [sp, #0x1d]          ; 022477DC 1d60cde5
	mov      r1, sb                   ; 022477E0 0910a0e1
	mov      r2, sb                   ; 022477E4 0920a0e1
	mov      r3, sb                   ; 022477E8 0930a0e1
	str      r5, [sp]                 ; 022477EC 00508de5
	add      r0, r8, #0xb00           ; 022477F0 0b0c88e2
	bl       ObjCreate                ; 022477F4 6cf4f8eb
	ldrh     r1, [r4]                 ; 022477F8 b010d4e1
	str      r0, [r4, #8]             ; 022477FC 080084e5
	tst      r1, #0x800               ; 02247800 020b11e3
	subne    r0, r6, #3               ; 02247804 03004612
	bne      .loc_02247840            ; 02247808 0c00001a
	mov      r0, #0xf8                ; 0224780C f800a0e3
	str      r0, [sp, #8]             ; 02247810 08008de5
	str      sl, [sp, #4]             ; 02247814 04a08de5
	str      sb, [sp, #0x14]          ; 02247818 14908de5
	str      r8, [sp, #0xc]           ; 0224781C 0c808de5
	strb     r7, [sp, #0x1c]          ; 02247820 1c70cde5
	strb     r6, [sp, #0x1d]          ; 02247824 1d60cde5
	mov      r1, sb                   ; 02247828 0910a0e1
	mov      r3, sb                   ; 0224782C 0930a0e1
	mov      r0, #0x4f                ; 02247830 4f00a0e3
	mov      r2, #4                   ; 02247834 0420a0e3
	str      r5, [sp]                 ; 02247838 00508de5
	bl       ObjCreate                ; 0224783C 5af4f8eb
.loc_02247840:
	str      r0, [r4, #4]             ; 02247840 040084e5
	mov      r7, #0                   ; 02247844 0070a0e3
	ldr      r0, [pc, #0xbc]          ; 02247848 bc009fe5
	str      r7, [sp, #0x14]          ; 0224784C 14708de5
	str      r0, [sp, #4]             ; 02247850 04008de5
	ldr      r0, [r4, #0x14]          ; 02247854 140094e5
	mov      r6, #2                   ; 02247858 0260a0e3
	str      r0, [sp, #8]             ; 0224785C 08008de5
	ldr      r1, [r4, #0x18]          ; 02247860 181094e5
	mov      r0, #0x19                ; 02247864 1900a0e3
	str      r1, [sp, #0xc]           ; 02247868 0c108de5
	mov      r8, #1                   ; 0224786C 0180a0e3
	add      r5, sp, #4               ; 02247870 04508de2
	strb     r0, [sp, #0x1c]          ; 02247874 1c00cde5
	strb     r6, [sp, #0x1d]          ; 02247878 1d60cde5
	str      r5, [sp]                 ; 0224787C 00508de5
	ldrsh    r0, [r4, #0x1c]          ; 02247880 fc01d4e1
	mov      r1, r7                   ; 02247884 0710a0e1
	mov      r2, r8                   ; 02247888 0820a0e1
	mov      r3, r7                   ; 0224788C 0730a0e1
	bl       ObjCreate                ; 02247890 45f4f8eb
	str      r0, [r4, #0x10]          ; 02247894 100084e5
	rsb      r1, r8, #0x3e8           ; 02247898 fa1f68e2
	mov      r2, #0x65                ; 0224789C 6520a0e3
	mov      r0, #0x3f                ; 022478A0 3f00a0e3
	str      r2, [sp, #4]             ; 022478A4 04208de5
	strb     r0, [sp, #0x1c]          ; 022478A8 1c00cde5
	str      r7, [sp, #0x14]          ; 022478AC 14708de5
	str      r1, [sp, #8]             ; 022478B0 08108de5
	str      r1, [sp, #0xc]           ; 022478B4 0c108de5
	strb     r6, [sp, #0x1d]          ; 022478B8 1d60cde5
	mov      r1, r7                   ; 022478BC 0710a0e1
	mov      r2, r6                   ; 022478C0 0620a0e1
	mov      r3, r7                   ; 022478C4 0730a0e1
	str      r5, [sp]                 ; 022478C8 00508de5
	mov      r0, #0x5c                ; 022478CC 5c00a0e3
	bl       ObjCreate                ; 022478D0 35f4f8eb
	ldrh     r1, [r4]                 ; 022478D4 b010d4e1
	str      r0, [r4, #0xc]           ; 022478D8 0c0084e5
	orr      r0, r1, #2               ; 022478DC 020081e3
	strh     r0, [r4]                 ; 022478E0 b000c4e1
	tst      r0, #0x8000              ; 022478E4 020910e3
	orreq    r0, r0, #4               ; 022478E8 04008003
	strheq   r0, [r4]                 ; 022478EC b000c401
	ldrh     r1, [r4]                 ; 022478F0 b010d4e1
	ldr      r0, [pc, #0x14]          ; 022478F4 14009fe5
	and      r0, r1, r0               ; 022478F8 000001e0
	strh     r0, [r4]                 ; 022478FC b000c4e1
	add      sp, sp, #0x28            ; 02247900 28d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02247904 f087bde8
	.word    0x022610E4          ; 02247908
	.word    0x00020065          ; 0224790C
	.word    0x000003FF          ; 02247910


Sub_02247914::
; Leaf function (calls nothing)
; arm at 0x02247914, 0x88 bytes
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02247914 70402de9
	sub      sp, sp, #0x10            ; 02247918 10d04de2
	mov      r4, r0                   ; 0224791C 0040a0e1
	ldrh     r0, [r4]                 ; 02247920 b000d4e1
	mov      r6, r1                   ; 02247924 0160a0e1
	tst      r0, #2                   ; 02247928 020010e3
	addeq    sp, sp, #0x10            ; 0224792C 10d08d02
	popeq    {r4, r5, r6, pc}         ; 02247930 7080bd08
	mov      r5, #0                   ; 02247934 0050a0e3
	add      r1, sp, #4               ; 02247938 04108de2
	add      r2, sp, #0               ; 0224793C 00208de2
	mov      r0, r5                   ; 02247940 0500a0e1
	bl       Sub_020ABA78             ; 02247944 4b90f9eb
	add      r2, sp, #0xc             ; 02247948 0c208de2
	add      r3, sp, #8               ; 0224794C 08308de2
	mov      r0, r5                   ; 02247950 0500a0e1
	mov      r1, r6                   ; 02247954 0610a0e1
	bl       ActorGetPos              ; 02247958 4c8ff9eb
	cmp      r0, #0                   ; 0224795C 000050e3
	addeq    sp, sp, #0x10            ; 02247960 10d08d02
	popeq    {r4, r5, r6, pc}         ; 02247964 7080bd08
	ldr      r2, [sp, #0xc]           ; 02247968 0c209de5
	ldr      r1, [sp, #4]             ; 0224796C 04109de5
	ldr      r0, [r4, #0x10]          ; 02247970 100094e5
	sub      r1, r2, r1               ; 02247974 011042e0
	str      r1, [r4, #0x14]          ; 02247978 141084e5
	ldr      r3, [sp, #8]             ; 0224797C 08309de5
	ldr      r2, [sp]                 ; 02247980 00209de5
	sub      r2, r3, r2               ; 02247984 022043e0
	sub      r2, r2, #0x10            ; 02247988 102042e2
	str      r2, [r4, #0x18]          ; 0224798C 182084e5
	bl       ObjSetPosition           ; 02247990 33f5f8eb
	add      sp, sp, #0x10            ; 02247994 10d08de2
	pop      {r4, r5, r6, pc}         ; 02247998 7080bde8


Sub_0224799C::
; Leaf function (calls nothing)
; arm at 0x0224799C, 0x78 bytes
; called from 5 known site(s)
	.arm
	push     {r4, lr}                 ; 0224799C 10402de9
	mov      r4, r0                   ; 022479A0 0040a0e1
	ldrh     r0, [r4]                 ; 022479A4 b000d4e1
	tst      r0, #2                   ; 022479A8 020010e3
	beq      .loc_02247A00            ; 022479AC 1300000a
	ldr      r0, [r4, #0x10]          ; 022479B0 100094e5
	cmn      r0, #1                   ; 022479B4 010070e3
	beq      .loc_022479C0            ; 022479B8 0000000a
	bl       ObjDestroy               ; 022479BC f8f4f8eb
.loc_022479C0:
	ldr      r0, [r4, #8]             ; 022479C0 080094e5
	cmn      r0, #1                   ; 022479C4 010070e3
	beq      .loc_022479D0            ; 022479C8 0000000a
	bl       ObjDestroy               ; 022479CC f4f4f8eb
.loc_022479D0:
	ldr      r0, [r4, #0xc]           ; 022479D0 0c0094e5
	cmn      r0, #1                   ; 022479D4 010070e3
	beq      .loc_022479E0            ; 022479D8 0000000a
	bl       ObjDestroy               ; 022479DC f0f4f8eb
.loc_022479E0:
	ldr      r0, [r4, #4]             ; 022479E0 040094e5
	cmn      r0, #1                   ; 022479E4 010070e3
	beq      .loc_022479F0            ; 022479E8 0000000a
	bl       ObjDestroy               ; 022479EC ecf4f8eb
.loc_022479F0:
	ldrh     r1, [r4]                 ; 022479F0 b010d4e1
	ldr      r0, [pc, #0x14]          ; 022479F4 14009fe5
	and      r0, r1, r0               ; 022479F8 000001e0
	strh     r0, [r4]                 ; 022479FC b000c4e1
.loc_02247A00:
	ldr      r0, [r4, #0x28]          ; 02247A00 280094e5
	ldr      r0, [r0, #4]             ; 02247A04 040090e5
	bl       Sub_020ABC1C             ; 02247A08 8390f9eb
	pop      {r4, pc}                 ; 02247A0C 1080bde8
	.word    0x0000FFFD          ; 02247A10


Sub_02247A14::
; Leaf function (calls nothing)
; arm at 0x02247A14, 0x80 bytes
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02247A14 38402de9
	mov      r5, r0                   ; 02247A18 0050a0e1
	ldrh     r0, [r5]                 ; 02247A1C b000d5e1
	tst      r0, #2                   ; 02247A20 020010e3
	popeq    {r3, r4, r5, pc}         ; 02247A24 3880bd08
	mov      r4, #2                   ; 02247A28 0240a0e3
	cmp      r1, #0                   ; 02247A2C 000051e3
	ldr      r0, [r5, #0x10]          ; 02247A30 100095e5
	mov      r1, r4                   ; 02247A34 0410a0e1
	beq      .loc_02247A68            ; 02247A38 0a00000a
	bl       ObjFlagsClear            ; 02247A3C 9af5f8eb
	ldr      r0, [r5, #8]             ; 02247A40 080095e5
	mov      r1, r4                   ; 02247A44 0410a0e1
	bl       ObjFlagsClear            ; 02247A48 97f5f8eb
	ldr      r0, [r5, #4]             ; 02247A4C 040095e5
	sub      r1, r4, #3               ; 02247A50 031044e2
	cmp      r0, r1                   ; 02247A54 010050e1
	popeq    {r3, r4, r5, pc}         ; 02247A58 3880bd08
	mov      r1, r4                   ; 02247A5C 0410a0e1
	bl       ObjFlagsClear            ; 02247A60 91f5f8eb
	pop      {r3, r4, r5, pc}         ; 02247A64 3880bde8
.loc_02247A68:
	bl       ObjFlagsSet              ; 02247A68 85f5f8eb
	ldr      r0, [r5, #8]             ; 02247A6C 080095e5
	mov      r1, r4                   ; 02247A70 0410a0e1
	bl       ObjFlagsSet              ; 02247A74 82f5f8eb
	ldr      r0, [r5, #4]             ; 02247A78 040095e5
	sub      r1, r4, #3               ; 02247A7C 031044e2
	cmp      r0, r1                   ; 02247A80 010050e1
	popeq    {r3, r4, r5, pc}         ; 02247A84 3880bd08
	mov      r1, r4                   ; 02247A88 0410a0e1
	bl       ObjFlagsSet              ; 02247A8C 7cf5f8eb
	pop      {r3, r4, r5, pc}         ; 02247A90 3880bde8


Memcpy_02247A94::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02247A94, 0xA0 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02247A94 f8402de9
	ldr      r7, [r0, #0x158]         ; 02247A98 587190e5
	ldr      r5, [r0, #0x154]         ; 02247A9C 545190e5
	cmp      r7, #0                   ; 02247AA0 000057e3
	mov      r4, #0                   ; 02247AA4 0040a0e3
	ble      .loc_02247B2C            ; 02247AA8 1f0000da
	sub      r6, r7, #1               ; 02247AAC 016047e2
	mov      lr, r4                   ; 02247AB0 04e0a0e1
	mov      ip, r4                   ; 02247AB4 04c0a0e1
	mov      r2, #0x1c                ; 02247AB8 1c20a0e3
.loc_02247ABC:
	cmp      r1, #0                   ; 02247ABC 000051e3
	beq      .loc_02247AD4            ; 02247AC0 0300000a
	add      r5, r5, #1               ; 02247AC4 015085e2
	cmp      r5, r7                   ; 02247AC8 070055e1
	movge    r5, lr                   ; 02247ACC 0e50a0a1
	b        .loc_02247ADC            ; 02247AD0 010000ea
.loc_02247AD4:
	subs     r5, r5, #1               ; 02247AD4 015055e2
	movmi    r5, r6                   ; 02247AD8 0650a041
.loc_02247ADC:
	cmp      r5, r6                   ; 02247ADC 060055e1
	movgt    r5, r6                   ; 02247AE0 0650a0c1
	bgt      .loc_02247AF0            ; 02247AE4 010000ca
	cmp      r5, #0                   ; 02247AE8 000055e3
	movlt    r5, ip                   ; 02247AEC 0c50a0b1
.loc_02247AF0:
	mla      r3, r5, r2, r0           ; 02247AF0 950223e0
	ldr      r3, [r3, #0x1c]          ; 02247AF4 1c3093e5
	cmp      r3, #0                   ; 02247AF8 000053e3
	beq      .loc_02247B20            ; 02247AFC 0700000a
	ldr      r3, [r3, #0x24]          ; 02247B00 243093e5
	tst      r3, #0x10                ; 02247B04 100013e3
	beq      .loc_02247B18            ; 02247B08 0200000a
	ldr      r3, [r0]                 ; 02247B0C 003090e5
	tst      r3, #0x80                ; 02247B10 800013e3
	bne      .loc_02247B20            ; 02247B14 0100001a
.loc_02247B18:
	mov      r0, r5                   ; 02247B18 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02247B1C f880bde8
.loc_02247B20:
	add      r4, r4, #1               ; 02247B20 014084e2
	cmp      r4, r7                   ; 02247B24 070054e1
	blt      .loc_02247ABC            ; 02247B28 e3ffffba
.loc_02247B2C:
	mvn      r0, #0                   ; 02247B2C 0000e0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02247B30 f880bde8


Memcpy_02247B34::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02247B34, 0x8C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02247B34 f84f2de9
	mov      sl, r0                   ; 02247B38 00a0a0e1
	ldr      r0, [sl, #0x158]         ; 02247B3C 58019ae5
	mov      sb, r1                   ; 02247B40 0190a0e1
	mov      r8, r2                   ; 02247B44 0280a0e1
	cmp      r0, #0                   ; 02247B48 000050e3
	mvn      r7, #0                   ; 02247B4C 0070e0e3
	mov      r6, #0                   ; 02247B50 0060a0e3
	ble      .loc_02247BB8            ; 02247B54 170000da
	add      r4, sl, #0x14            ; 02247B58 14408ae2
	mov      fp, #0x1c                ; 02247B5C 1cb0a0e3
.loc_02247B60:
	mla      r5, r6, fp, r4           ; 02247B60 964b25e0
	ldr      r0, [r5, #8]             ; 02247B64 080095e5
	cmp      r0, #0                   ; 02247B68 000050e3
	beq      .loc_02247BA8            ; 02247B6C 0d00000a
	ldr      r0, [r0, #0x24]          ; 02247B70 240090e5
	tst      r0, #0x10                ; 02247B74 100010e3
	beq      .loc_02247B88            ; 02247B78 0200000a
	ldr      r0, [sl]                 ; 02247B7C 00009ae5
	tst      r0, #0x80                ; 02247B80 800010e3
	bne      .loc_02247BA8            ; 02247B84 0700001a
.loc_02247B88:
	ldr      r1, [r5, #4]             ; 02247B88 041095e5
	mov      r0, #0                   ; 02247B8C 0000a0e3
	mov      r2, sb                   ; 02247B90 0920a0e1
	mov      r3, r8                   ; 02247B94 0830a0e1
	bl       CacheMpu_020AB90C        ; 02247B98 5b8ff9eb
	cmp      r0, r7                   ; 02247B9C 070050e1
	ldrne    r7, [r5, #4]             ; 02247BA0 04709515
	bne      .loc_02247BB8            ; 02247BA4 0300001a
.loc_02247BA8:
	ldr      r0, [sl, #0x158]         ; 02247BA8 58019ae5
	add      r6, r6, #1               ; 02247BAC 016086e2
	cmp      r6, r0                   ; 02247BB0 000056e1
	blt      .loc_02247B60            ; 02247BB4 e9ffffba
.loc_02247BB8:
	mov      r0, r7                   ; 02247BB8 0700a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02247BBC f88fbde8


Sub_02247BC0::
; Leaf function (calls nothing)
; arm at 0x02247BC0, 0x18 bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02247BC0 08402de9
	bl       SpeciesGetInfo           ; 02247BC4 0393f9eb
	ldr      r0, [r0, #4]             ; 02247BC8 040090e5
	ldrsh    r0, [r0, #0xe]           ; 02247BCC fe00d0e1
	bl       MsgGetStringBank7        ; 02247BD0 27fafaeb
	pop      {r3, pc}                 ; 02247BD4 0880bde8


Sub_02247BD8::
; Leaf function (calls nothing)
; arm at 0x02247BD8, 0x14 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02247BD8 08402de9
	bl       SpeciesGetInfo           ; 02247BDC fd92f9eb
	ldr      r0, [r0]                 ; 02247BE0 000090e5
	ldrsb    r0, [r0, #3]             ; 02247BE4 d300d0e1
	pop      {r3, pc}                 ; 02247BE8 0880bde8


Sub_02247BEC::
; Uses multiply instructions
; Contains a loop
; arm at 0x02247BEC, 0x4F4 bytes
; calls: Memcpy_02247B34, Memcpy_02247A94, Sub_022480E0
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02247BEC f84f2de9
	sub      sp, sp, #0x28            ; 02247BF0 28d04de2
	mov      sl, r0                   ; 02247BF4 00a0a0e1
	mov      r0, #0                   ; 02247BF8 0000a0e3
	mvn      r5, #0                   ; 02247BFC 0050e0e3
	str      r0, [sp]                 ; 02247C00 00008de5
	bl       PadGetPressed            ; 02247C04 edc9f8eb
	mov      r8, r0                   ; 02247C08 0080a0e1
	bl       PadGetRepeat             ; 02247C0C f7c9f8eb
	bl       PadGetHeld               ; 02247C10 e6c9f8eb
	mov      sb, r0                   ; 02247C14 0090a0e1
	bl       TouchGetX                ; 02247C18 e4cdf8eb
	mov      r6, r0                   ; 02247C1C 0060a0e1
	bl       TouchGetY                ; 02247C20 e6cdf8eb
	mov      r7, r0                   ; 02247C24 0070a0e1
	bl       TouchGetFlag             ; 02247C28 cccdf8eb
	cmp      r0, #0                   ; 02247C2C 000050e3
	ldrheq   r1, [sl]                 ; 02247C30 b010da01
	ldreq    r0, [pc, #0x49c]         ; 02247C34 9c049f05
	ldr      fp, [sl, #0x18]          ; 02247C38 18b09ae5
	andeq    r0, r1, r0               ; 02247C3C 00000100
	strheq   r0, [sl]                 ; 02247C40 b000ca01
	ldr      r0, [sl, #0x14]          ; 02247C44 14009ae5
	tst      r8, #1                   ; 02247C48 010018e3
	str      r0, [sp, #4]             ; 02247C4C 04008de5
	ldr      r4, [sl, #0x28]          ; 02247C50 28409ae5
	bne      .loc_02247C64            ; 02247C54 0200001a
	bl       Thunk_0207B3A0           ; 02247C58 d0cdf8eb
	cmp      r0, #0                   ; 02247C5C 000050e3
	beq      .loc_02247C88            ; 02247C60 0800000a
.loc_02247C64:
	bl       Thunk_0207B3A0           ; 02247C64 cdcdf8eb
	cmp      r0, #0                   ; 02247C68 000050e3
	movne    r1, r6                   ; 02247C6C 0610a011
	movne    r2, r7                   ; 02247C70 0720a011
	ldreq    r1, [sl, #0x14]          ; 02247C74 14109a05
	ldreq    r2, [sl, #0x18]          ; 02247C78 18209a05
	mov      r0, r4                   ; 02247C7C 0400a0e1
	bl       Memcpy_02247B34          ; 02247C80 abffffeb
	mov      r5, r0                   ; 02247C84 0050a0e1
.loc_02247C88:
	tst      r8, #2                   ; 02247C88 020018e3
	bne      .loc_02247CA0            ; 02247C8C 0300001a
	ldr      r0, [sl, #8]             ; 02247C90 08009ae5
	bl       ScriptSub_02098DF0       ; 02247C94 5544f9eb
	cmp      r0, #0                   ; 02247C98 000050e3
	beq      .loc_02247CB0            ; 02247C9C 0300000a
.loc_02247CA0:
	mov      r0, #2                   ; 02247CA0 0200a0e3
	str      r0, [sp]                 ; 02247CA4 00008de5
.loc_02247CA8:
	bl       SoundEffectPlay          ; 02247CA8 4911f9eb
	b        .loc_022480CC            ; 02247CAC 060100ea
.loc_02247CB0:
	ldr      r0, [r4, #0x158]         ; 02247CB0 580194e5
	cmp      r0, #0                   ; 02247CB4 000050e3
	beq      .loc_02247D60            ; 02247CB8 2800000a
	tst      r8, #0x100               ; 02247CBC 010c18e3
	bne      .loc_02247CF4            ; 02247CC0 0b00001a
	ldr      r0, [sl, #4]             ; 02247CC4 04009ae5
	cmn      r0, #1                   ; 02247CC8 010070e3
	beq      .loc_02247D60            ; 02247CCC 2300000a
	bl       Thunk_0207B3A0           ; 02247CD0 b2cdf8eb
	cmp      r0, #0                   ; 02247CD4 000050e3
	beq      .loc_02247D60            ; 02247CD8 2000000a
	cmp      r6, #0xe0                ; 02247CDC e00056e3
	cmphs    r7, #0xa8                ; 02247CE0 a8005723
	blo      .loc_02247D60            ; 02247CE4 1d00003a
	cmp      r6, #0xf7                ; 02247CE8 f70056e3
	cmpls    r7, #0xb7                ; 02247CEC b7005793
	bhi      .loc_02247D60            ; 02247CF0 1a00008a
.loc_02247CF4:
	mov      r6, #1                   ; 02247CF4 0160a0e3
	mov      r0, r4                   ; 02247CF8 0400a0e1
	mov      r1, r6                   ; 02247CFC 0610a0e1
	mov      r5, #0                   ; 02247D00 0050a0e3
	bl       Memcpy_02247A94          ; 02247D04 62ffffeb
	sub      r1, r6, #2               ; 02247D08 021046e2
	cmp      r0, r1                   ; 02247D0C 010050e1
	beq      .loc_02247D5C            ; 02247D10 1100000a
	mov      r1, #0x1c                ; 02247D14 1c10a0e3
	mla      r1, r0, r1, r4           ; 02247D18 904121e0
	str      r0, [r4, #0x154]         ; 02247D1C 540184e5
	ldr      r1, [r1, #0x18]          ; 02247D20 181091e5
	add      r2, sp, #0x24            ; 02247D24 24208de2
	add      r3, sp, #0x20            ; 02247D28 20308de2
	mov      r0, r5                   ; 02247D2C 0500a0e1
	bl       ActorGetPos              ; 02247D30 568ef9eb
	ldr      r1, [sp, #0x24]          ; 02247D34 24109de5
	ldr      r2, [sp, #0x20]          ; 02247D38 20209de5
	mov      r0, r5                   ; 02247D3C 0500a0e1
	mov      r3, r5                   ; 02247D40 0530a0e1
	sub      r1, r1, #0x80            ; 02247D44 801041e2
	sub      r2, r2, #0x70            ; 02247D48 702042e2
	bl       CameraSet                ; 02247D4C 778ff9eb
	ldrh     r0, [sl]                 ; 02247D50 b000dae1
	orr      r0, r0, #9               ; 02247D54 090080e3
	strh     r0, [sl]                 ; 02247D58 b000cae1
.loc_02247D5C:
	b        .loc_02247E08            ; 02247D5C 290000ea
.loc_02247D60:
	ldr      r0, [r4, #0x158]         ; 02247D60 580194e5
	cmp      r0, #0                   ; 02247D64 000050e3
	beq      .loc_02247E10            ; 02247D68 2800000a
	tst      r8, #0x200               ; 02247D6C 020c18e3
	bne      .loc_02247DA4            ; 02247D70 0b00001a
	ldr      r0, [sl, #4]             ; 02247D74 04009ae5
	cmn      r0, #1                   ; 02247D78 010070e3
	beq      .loc_02247E10            ; 02247D7C 2300000a
	bl       Thunk_0207B3A0           ; 02247D80 86cdf8eb
	cmp      r0, #0                   ; 02247D84 000050e3
	beq      .loc_02247E10            ; 02247D88 2000000a
	cmp      r6, #0x88                ; 02247D8C 880056e3
	cmphs    r7, #0xa8                ; 02247D90 a8005723
	blo      .loc_02247E10            ; 02247D94 1d00003a
	cmp      r6, #0x9f                ; 02247D98 9f0056e3
	cmpls    r7, #0xb7                ; 02247D9C b7005793
	bhi      .loc_02247E10            ; 02247DA0 1a00008a
.loc_02247DA4:
	mov      r5, #0                   ; 02247DA4 0050a0e3
	mov      r0, r4                   ; 02247DA8 0400a0e1
	mov      r1, r5                   ; 02247DAC 0510a0e1
	bl       Memcpy_02247A94          ; 02247DB0 37ffffeb
	sub      r1, r5, #1               ; 02247DB4 011045e2
	cmp      r0, r1                   ; 02247DB8 010050e1
	beq      .loc_02247E08            ; 02247DBC 1100000a
	mov      r1, #0x1c                ; 02247DC0 1c10a0e3
	mla      r1, r0, r1, r4           ; 02247DC4 904121e0
	str      r0, [r4, #0x154]         ; 02247DC8 540184e5
	ldr      r1, [r1, #0x18]          ; 02247DCC 181091e5
	add      r2, sp, #0x1c            ; 02247DD0 1c208de2
	add      r3, sp, #0x18            ; 02247DD4 18308de2
	mov      r0, r5                   ; 02247DD8 0500a0e1
	bl       ActorGetPos              ; 02247DDC 2b8ef9eb
	ldr      r1, [sp, #0x1c]          ; 02247DE0 1c109de5
	ldr      r2, [sp, #0x18]          ; 02247DE4 18209de5
	mov      r0, r5                   ; 02247DE8 0500a0e1
	mov      r3, r5                   ; 02247DEC 0530a0e1
	sub      r1, r1, #0x80            ; 02247DF0 801041e2
	sub      r2, r2, #0x70            ; 02247DF4 702042e2
	bl       CameraSet                ; 02247DF8 4c8ff9eb
	ldrh     r0, [sl]                 ; 02247DFC b000dae1
	orr      r0, r0, #9               ; 02247E00 090080e3
	strh     r0, [sl]                 ; 02247E04 b000cae1
.loc_02247E08:
	mov      r0, #8                   ; 02247E08 0800a0e3
	b        .loc_02247CA8            ; 02247E0C a5ffffea
.loc_02247E10:
	cmn      r5, #1                   ; 02247E10 010075e3
	beq      .loc_02247E34            ; 02247E14 0600000a
	mov      r0, sl                   ; 02247E18 0a00a0e1
	mov      r1, r5                   ; 02247E1C 0510a0e1
	bl       Sub_022480E0             ; 02247E20 ae0000eb
	mov      r0, #1                   ; 02247E24 0100a0e3
	str      r0, [sp]                 ; 02247E28 00008de5
	str      r5, [sl, #0x24]          ; 02247E2C 24508ae5
	b        .loc_02247CA8            ; 02247E30 9cffffea
.loc_02247E34:
	ldrh     r0, [sl]                 ; 02247E34 b000dae1
	mov      r5, #0                   ; 02247E38 0050a0e3
	tst      r0, #1                   ; 02247E3C 010010e3
	bne      .loc_022480CC            ; 02247E40 a100001a
	add      r1, sp, #0xc             ; 02247E44 0c108de2
	add      r2, sp, #8               ; 02247E48 08208de2
	mov      r0, r5                   ; 02247E4C 0500a0e1
	bl       Sub_020ABA78             ; 02247E50 088ff9eb
	ldrh     r0, [sl]                 ; 02247E54 b000dae1
	tst      r0, #8                   ; 02247E58 080010e3
	beq      .loc_02247EBC            ; 02247E5C 1600000a
	ldr      r1, [r4, #0x154]         ; 02247E60 541194e5
	mov      r0, #0x1c                ; 02247E64 1c00a0e3
	mla      r0, r1, r0, r4           ; 02247E68 914020e0
	ldr      r1, [r0, #0x18]          ; 02247E6C 181090e5
	add      r2, sp, #0x14            ; 02247E70 14208de2
	add      r3, sp, #0x10            ; 02247E74 10308de2
	mov      r0, r5                   ; 02247E78 0500a0e1
	bl       ActorGetPos              ; 02247E7C 038ef9eb
	ldr      r2, [sp, #0x14]          ; 02247E80 14209de5
	ldr      r0, [sp, #0xc]           ; 02247E84 0c009de5
	ldrh     r1, [sl]                 ; 02247E88 b010dae1
	sub      r0, r2, r0               ; 02247E8C 000042e0
	add      r0, r0, #8               ; 02247E90 080080e2
	str      r0, [sl, #0x14]          ; 02247E94 14008ae5
	ldr      r0, [pc, #0x23c]         ; 02247E98 3c029fe5
	ldr      r3, [sp, #0x10]          ; 02247E9C 10309de5
	ldr      r2, [sp, #8]             ; 02247EA0 08209de5
	and      r0, r1, r0               ; 02247EA4 000001e0
	sub      r1, r3, r2               ; 02247EA8 021043e0
	sub      r1, r1, #0x18            ; 02247EAC 181041e2
	str      r1, [sl, #0x18]          ; 02247EB0 18108ae5
	strh     r0, [sl]                 ; 02247EB4 b000cae1
	b        .loc_02247F3C            ; 02247EB8 1f0000ea
.loc_02247EBC:
	tst      sb, #0xf0                ; 02247EBC f00019e3
	beq      .loc_02247F08            ; 02247EC0 1000000a
	tst      sb, #0x40                ; 02247EC4 400019e3
	ldrne    r0, [sl, #0x18]          ; 02247EC8 18009a15
	subne    r0, r0, #4               ; 02247ECC 04004012
	strne    r0, [sl, #0x18]          ; 02247ED0 18008a15
	tst      sb, #0x80                ; 02247ED4 800019e3
	ldrne    r0, [sl, #0x18]          ; 02247ED8 18009a15
	addne    r0, r0, #4               ; 02247EDC 04008012
	strne    r0, [sl, #0x18]          ; 02247EE0 18008a15
	tst      sb, #0x20                ; 02247EE4 200019e3
	ldrne    r0, [sl, #0x14]          ; 02247EE8 14009a15
	subne    r0, r0, #4               ; 02247EEC 04004012
	strne    r0, [sl, #0x14]          ; 02247EF0 14008a15
	tst      sb, #0x10                ; 02247EF4 100019e3
	ldrne    r0, [sl, #0x14]          ; 02247EF8 14009a15
	addne    r0, r0, #4               ; 02247EFC 04008012
	strne    r0, [sl, #0x14]          ; 02247F00 14008a15
	b        .loc_02247F3C            ; 02247F04 0c0000ea
.loc_02247F08:
	bl       TouchGetFlag             ; 02247F08 14cdf8eb
	cmp      r0, #0                   ; 02247F0C 000050e3
	beq      .loc_02247F3C            ; 02247F10 0900000a
	ldr      r1, [sl, #0x14]          ; 02247F14 14109ae5
	ldr      r0, [sl, #0x18]          ; 02247F18 18009ae5
	add      r2, r1, r6               ; 02247F1C 062081e0
	add      r1, r0, r7               ; 02247F20 071080e0
	add      r0, r2, r2, lsr #31      ; 02247F24 a20f82e0
	add      r1, r1, r1, lsr #31      ; 02247F28 a11f81e0
	asr      r2, r0, #1               ; 02247F2C c020a0e1
	asr      r0, r1, #1               ; 02247F30 c100a0e1
	str      r2, [sl, #0x14]          ; 02247F34 14208ae5
	str      r0, [sl, #0x18]          ; 02247F38 18008ae5
.loc_02247F3C:
	ldrsh    r5, [sl, #0x30]          ; 02247F3C f053dae1
	ldr      r1, [sl, #0x14]          ; 02247F40 14109ae5
	cmp      r1, r5                   ; 02247F44 050051e1
	ldrshge  r3, [sl, #0x32]          ; 02247F48 f233daa1
	ldrge    r2, [sl, #0x18]          ; 02247F4C 18209aa5
	cmpge    r2, r3                   ; 02247F50 030052a1
	blt      .loc_02247F80            ; 02247F54 090000ba
	ldrsh    r0, [sl, #0x34]          ; 02247F58 f403dae1
	add      r0, r5, r0               ; 02247F5C 000085e0
	sub      r0, r0, #1               ; 02247F60 010040e2
	cmp      r1, r0                   ; 02247F64 000051e1
	bgt      .loc_02247F80            ; 02247F68 040000ca
	ldrsh    r0, [sl, #0x36]          ; 02247F6C f603dae1
	add      r0, r3, r0               ; 02247F70 000083e0
	sub      r0, r0, #1               ; 02247F74 010040e2
	cmp      r2, r0                   ; 02247F78 000052e1
	ble      .loc_02248058            ; 02247F7C 350000da
.loc_02247F80:
	ldr      r0, [sl, #0x18]          ; 02247F80 18009ae5
	sub      r4, r1, #0x80            ; 02247F84 804041e2
	sub      r5, r0, #0x60            ; 02247F88 605040e2
	bl       TouchGetFlag             ; 02247F8C f3ccf8eb
	cmp      r0, #0                   ; 02247F90 000050e3
	beq      .loc_02247FB8            ; 02247F94 0700000a
	ldr      r1, [sp, #0xc]           ; 02247F98 0c109de5
	ldr      r0, [sp, #8]             ; 02247F9C 08009de5
	add      r1, r1, r4               ; 02247FA0 041081e0
	add      r2, r0, r5               ; 02247FA4 052080e0
	mov      r0, #0                   ; 02247FA8 0000a0e3
	mov      r3, #0x2800              ; 02247FAC 0a3ba0e3
.loc_02247FB0:
	bl       CameraSet                ; 02247FB0 de8ef9eb
	b        .loc_02248074            ; 02247FB4 2e0000ea
.loc_02247FB8:
	tst      sb, #0xf0                ; 02247FB8 f00019e3
	beq      .loc_02248054            ; 02247FBC 2400000a
	tst      sb, #0x40                ; 02247FC0 400019e3
	beq      .loc_02247FD8            ; 02247FC4 0300000a
	ldrsh    r0, [sl, #0x32]          ; 02247FC8 f203dae1
	ldr      r1, [sl, #0x18]          ; 02247FCC 18109ae5
	cmp      r1, r0                   ; 02247FD0 000051e1
	strle    fp, [sl, #0x18]          ; 02247FD4 18b08ad5
.loc_02247FD8:
	tst      sb, #0x80                ; 02247FD8 800019e3
	beq      .loc_02247FF8            ; 02247FDC 0500000a
	ldrsh    r1, [sl, #0x32]          ; 02247FE0 f213dae1
	ldrsh    r0, [sl, #0x36]          ; 02247FE4 f603dae1
	ldr      r2, [sl, #0x18]          ; 02247FE8 18209ae5
	add      r0, r1, r0               ; 02247FEC 000081e0
	cmp      r2, r0                   ; 02247FF0 000052e1
	strge    fp, [sl, #0x18]          ; 02247FF4 18b08aa5
.loc_02247FF8:
	tst      sb, #0x20                ; 02247FF8 200019e3
	beq      .loc_02248014            ; 02247FFC 0400000a
	ldrsh    r0, [sl, #0x30]          ; 02248000 f003dae1
	ldr      r1, [sl, #0x14]          ; 02248004 14109ae5
	cmp      r1, r0                   ; 02248008 000051e1
	ldrle    r0, [sp, #4]             ; 0224800C 04009dd5
	strle    r0, [sl, #0x14]          ; 02248010 14008ad5
.loc_02248014:
	tst      sb, #0x10                ; 02248014 100019e3
	beq      .loc_02248038            ; 02248018 0600000a
	ldrsh    r1, [sl, #0x30]          ; 0224801C f013dae1
	ldrsh    r0, [sl, #0x34]          ; 02248020 f403dae1
	ldr      r2, [sl, #0x14]          ; 02248024 14209ae5
	add      r0, r1, r0               ; 02248028 000081e0
	cmp      r2, r0                   ; 0224802C 000052e1
	ldrge    r0, [sp, #4]             ; 02248030 04009da5
	strge    r0, [sl, #0x14]          ; 02248034 14008aa5
.loc_02248038:
	ldr      r1, [sp, #0xc]           ; 02248038 0c109de5
	ldr      r0, [sp, #8]             ; 0224803C 08009de5
	add      r1, r1, r4               ; 02248040 041081e0
	add      r2, r0, r5               ; 02248044 052080e0
	mov      r0, #0                   ; 02248048 0000a0e3
	mov      r3, #0x2000              ; 0224804C 023aa0e3
	b        .loc_02247FB0            ; 02248050 d6ffffea
.loc_02248054:
	b        .loc_0224806C            ; 02248054 040000ea
.loc_02248058:
	mov      r0, r4                   ; 02248058 0400a0e1
	bl       Memcpy_02247B34          ; 0224805C b4feffeb
	mov      r1, r0                   ; 02248060 0010a0e1
	mov      r0, sl                   ; 02248064 0a00a0e1
	bl       Sub_022480E0             ; 02248068 1c0000eb
.loc_0224806C:
	mov      r0, #0                   ; 0224806C 0000a0e3
	bl       Sub_020ABC1C             ; 02248070 e98ef9eb
.loc_02248074:
	ldrsh    r2, [sl, #0x30]          ; 02248074 f023dae1
	ldrsh    r1, [sl, #0x34]          ; 02248078 f413dae1
	ldr      r0, [sl, #0x14]          ; 0224807C 14009ae5
	add      r1, r2, r1               ; 02248080 011082e0
	cmp      r0, r1                   ; 02248084 010050e1
	strge    r1, [sl, #0x14]          ; 02248088 14108aa5
	bge      .loc_02248098            ; 0224808C 010000aa
	cmp      r0, r2                   ; 02248090 020050e1
	strle    r2, [sl, #0x14]          ; 02248094 14208ad5
.loc_02248098:
	ldrsh    r2, [sl, #0x32]          ; 02248098 f223dae1
	ldrsh    r1, [sl, #0x36]          ; 0224809C f613dae1
	ldr      r0, [sl, #0x18]          ; 022480A0 18009ae5
	add      r1, r2, r1               ; 022480A4 011082e0
	cmp      r0, r1                   ; 022480A8 010050e1
	strge    r1, [sl, #0x18]          ; 022480AC 18108aa5
	bge      .loc_022480BC            ; 022480B0 010000aa
	cmp      r0, r2                   ; 022480B4 020050e1
	strle    r2, [sl, #0x18]          ; 022480B8 18208ad5
.loc_022480BC:
	ldr      r0, [sl, #0x10]          ; 022480BC 10009ae5
	ldr      r1, [sl, #0x14]          ; 022480C0 14109ae5
	ldr      r2, [sl, #0x18]          ; 022480C4 18209ae5
	bl       ObjSetPosition           ; 022480C8 65f3f8eb
.loc_022480CC:
	ldr      r0, [sp]                 ; 022480CC 00009de5
	add      sp, sp, #0x28            ; 022480D0 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022480D4 f88fbde8
	.word    0x0000FFFE          ; 022480D8
	.word    0x0000FFF7          ; 022480DC


Sub_022480E0::
; General logic (not yet identified)
; arm at 0x022480E0, 0x80 bytes
; calls: Memcpy_022481C0, Sub_022437B0, Sub_02248160, Memcpy_02247618
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022480E0 38402de9
	mov      r5, r0                   ; 022480E4 0050a0e1
	mov      r4, r1                   ; 022480E8 0140a0e1
	ldr      r1, [r5, #0x20]          ; 022480EC 201095e5
	cmp      r1, r4                   ; 022480F0 040051e1
	popeq    {r3, r4, r5, pc}         ; 022480F4 3880bd08
	cmn      r1, #1                   ; 022480F8 010071e3
	beq      .loc_02248120            ; 022480FC 0700000a
	bl       Memcpy_022481C0          ; 02248100 2e0000eb
	ldrh     r0, [r5]                 ; 02248104 b000d5e1
	tst      r0, #4                   ; 02248108 040010e3
	beq      .loc_02248120            ; 0224810C 0300000a
	mov      r1, #0                   ; 02248110 0010a0e3
	add      r0, r5, #0x38            ; 02248114 380085e2
	str      r1, [r5, #0x3c]          ; 02248118 3c1085e5
	bl       Sub_022437B0             ; 0224811C a3edffeb
.loc_02248120:
	cmn      r4, #1                   ; 02248120 010074e3
	beq      .loc_02248158            ; 02248124 0b00000a
	mov      r0, r5                   ; 02248128 0500a0e1
	mov      r1, r4                   ; 0224812C 0410a0e1
	bl       Sub_02248160             ; 02248130 0a0000eb
	ldrh     r0, [r5]                 ; 02248134 b000d5e1
	tst      r0, #4                   ; 02248138 040010e3
	beq      .loc_02248158            ; 0224813C 0500000a
	ldr      r0, [r5, #0x28]          ; 02248140 280095e5
	mov      r1, r4                   ; 02248144 0410a0e1
	bl       Memcpy_02247618          ; 02248148 32fdffeb
	str      r0, [r5, #0x3c]          ; 0224814C 3c0085e5
	add      r0, r5, #0x38            ; 02248150 380085e2
	bl       Sub_022437B0             ; 02248154 95edffeb
.loc_02248158:
	str      r4, [r5, #0x20]          ; 02248158 204085e5
	pop      {r3, r4, r5, pc}         ; 0224815C 3880bde8


Sub_02248160::
; Leaf function (calls nothing)
; arm at 0x02248160, 0x60 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02248160 70402de9
	sub      sp, sp, #8               ; 02248164 08d04de2
	mov      r5, r1                   ; 02248168 0150a0e1
	cmp      r5, #8                   ; 0224816C 080055e3
	mov      r6, r0                   ; 02248170 0060a0e1
	addlt    sp, sp, #8               ; 02248174 08d08db2
	poplt    {r4, r5, r6, pc}         ; 02248178 7080bdb8
	cmp      r5, #0x10                ; 0224817C 100055e3
	addge    sp, sp, #8               ; 02248180 08d08da2
	popge    {r4, r5, r6, pc}         ; 02248184 7080bda8
	mov      r4, #0                   ; 02248188 0040a0e3
	add      r2, sp, #4               ; 0224818C 04208de2
	add      r3, sp, #0               ; 02248190 00308de2
	mov      r0, r4                   ; 02248194 0400a0e1
	bl       ActorGetPos              ; 02248198 3c8df9eb
	ldr      r0, [r6, #0xc]           ; 0224819C 0c0096e5
	ldr      r1, [sp, #4]             ; 022481A0 04109de5
	ldr      r2, [sp]                 ; 022481A4 00209de5
	bl       ObjSetPosition           ; 022481A8 2df3f8eb
	mov      r0, r4                   ; 022481AC 0400a0e1
	mov      r1, r5                   ; 022481B0 0510a0e1
	bl       Sub_020AB960             ; 022481B4 e98df9eb
	add      sp, sp, #8               ; 022481B8 08d08de2
	pop      {r4, r5, r6, pc}         ; 022481BC 7080bde8


Memcpy_022481C0::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022481C0, 0x74 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 022481C0 10402de9
	mov      r4, r0                   ; 022481C4 0040a0e1
	cmp      r1, #8                   ; 022481C8 080051e3
	poplt    {r4, pc}                 ; 022481CC 1080bdb8
	cmp      r1, #0x10                ; 022481D0 100051e3
	popge    {r4, pc}                 ; 022481D4 1080bda8
	ldr      lr, [r4, #0x28]          ; 022481D8 28e094e5
	mov      ip, #0                   ; 022481DC 00c0a0e3
	mov      r0, #0x1c                ; 022481E0 1c00a0e3
.loc_022481E4:
	mla      r3, ip, r0, lr           ; 022481E4 9ce023e0
	ldr      r2, [r3, #0x18]          ; 022481E8 182093e5
	cmp      r1, r2                   ; 022481EC 020051e1
	bne      .loc_02248210            ; 022481F0 0600001a
	ldr      r2, [r3, #0x1c]          ; 022481F4 1c2093e5
	ldr      r2, [r2, #0x24]          ; 022481F8 242092e5
	tst      r2, #1                   ; 022481FC 010012e3
	bne      .loc_02248210            ; 02248200 0200001a
	mov      r0, #0                   ; 02248204 0000a0e3
	bl       Sub_020AB9C4             ; 02248208 ed8df9eb
	b        .loc_0224821C            ; 0224820C 020000ea
.loc_02248210:
	add      ip, ip, #1               ; 02248210 01c08ce2
	cmp      ip, #8                   ; 02248214 08005ce3
	blt      .loc_022481E4            ; 02248218 f1ffffba
.loc_0224821C:
	ldr      r1, [pc, #0xc]           ; 0224821C 0c109fe5
	ldr      r0, [r4, #0xc]           ; 02248220 0c0094e5
	mov      r2, r1                   ; 02248224 0120a0e1
	bl       ObjSetPosition           ; 02248228 0df3f8eb
	pop      {r4, pc}                 ; 0224822C 1080bde8
	.word    0x000003E7          ; 02248230


Memcpy_02248234::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02248234, 0x7C bytes, class: memcpy
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02248234 f8432de9
	mov      r4, #0                   ; 02248238 0040a0e3
	mov      r5, r0                   ; 0224823C 0050a0e1
	mov      r7, r4                   ; 02248240 0470a0e1
	mov      sb, r4                   ; 02248244 0490a0e1
	mvn      r8, #0                   ; 02248248 0080e0e3
	mov      r6, #0x1c                ; 0224824C 1c60a0e3
.loc_02248250:
	ldr      r0, [r5, #0x28]          ; 02248250 280095e5
	mla      r0, r4, r6, r0           ; 02248254 940620e0
	ldr      r2, [r0, #0x14]          ; 02248258 142090e5
	tst      r2, #1                   ; 0224825C 010012e3
	ldrne    r1, [r0, #0x18]          ; 02248260 18109015
	cmpne    r1, r8                   ; 02248264 08005111
	beq      .loc_022482A0            ; 02248268 0c00000a
	ldr      r0, [r0, #0x1c]          ; 0224826C 1c0090e5
	ldr      r0, [r0, #0x24]          ; 02248270 240090e5
	tst      r0, #1                   ; 02248274 010010e3
	beq      .loc_02248290            ; 02248278 0400000a
	mov      r0, sb                   ; 0224827C 0900a0e1
	mov      r2, sb                   ; 02248280 0920a0e1
	mov      r3, r8                   ; 02248284 0830a0e1
	bl       ActorSetFrame            ; 02248288 968cf9eb
	b        .loc_022482A0            ; 0224828C 030000ea
.loc_02248290:
	tst      r2, #8                   ; 02248290 080012e3
	bne      .loc_022482A0            ; 02248294 0100001a
	mov      r0, r7                   ; 02248298 0700a0e1
	bl       Sub_020AB9C4             ; 0224829C c88df9eb
.loc_022482A0:
	add      r4, r4, #1               ; 022482A0 014084e2
	cmp      r4, #8                   ; 022482A4 080054e3
	blt      .loc_02248250            ; 022482A8 e8ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022482AC f883bde8


Sub_022482B0::
; Leaf function (calls nothing)
; arm at 0x022482B0, 0x50 bytes
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 022482B0 f0412de9
	sub      sp, sp, #0x28            ; 022482B4 28d04de2
	ldrb     r7, [sp, #0x4c]          ; 022482B8 4c70dde5
	ldrb     r6, [sp, #0x50]          ; 022482BC 5060dde5
	ldr      r5, [sp, #0x40]          ; 022482C0 40509de5
	ldr      r4, [sp, #0x44]          ; 022482C4 44409de5
	ldr      lr, [sp, #0x48]          ; 022482C8 48e09de5
	ldr      r8, [pc, #0x28]          ; 022482CC 28809fe5
	add      ip, sp, #4               ; 022482D0 04c08de2
	str      r8, [sp, #4]             ; 022482D4 04808de5
	strb     r7, [sp, #0x1c]          ; 022482D8 1c70cde5
	strb     r6, [sp, #0x1d]          ; 022482DC 1d60cde5
	str      r5, [sp, #8]             ; 022482E0 08508de5
	str      r4, [sp, #0xc]           ; 022482E4 0c408de5
	str      lr, [sp, #0x14]          ; 022482E8 14e08de5
	str      ip, [sp]                 ; 022482EC 00c08de5
	bl       ObjCreate                ; 022482F0 adf1f8eb
	add      sp, sp, #0x28            ; 022482F4 28d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 022482F8 f081bde8
	.word    0x00020065          ; 022482FC


Sub_02248300::
; Leaf function (calls nothing)
; arm at 0x02248300, 0x14 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02248300 08402de9
	bl       ItemGetRecord            ; 02248304 7691f9eb
	ldrsh    r0, [r0, #4]             ; 02248308 f400d0e1
	bl       MsgGetStringBank7        ; 0224830C 58f8faeb
	pop      {r3, pc}                 ; 02248310 0880bde8


Sub_02248314::
; Leaf function (calls nothing)
; arm at 0x02248314, 0x54 bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02248314 08402de9
	bl       ItemGetRecord            ; 02248318 7191f9eb
	ldr      r1, [r0, #0xc]           ; 0224831C 0c1090e5
	ldrsh    r0, [r1]                 ; 02248320 f000d1e1
	cmp      r0, #1                   ; 02248324 010050e3
	bne      .loc_02248344            ; 02248328 0500001a
	ldrsh    r0, [r1, #2]             ; 0224832C f200d1e1
	bl       Memcpy_0210FE04          ; 02248330 b31efbeb
	ldr      r0, [r0, #8]             ; 02248334 080090e5
	lsl      r0, r0, #0x10            ; 02248338 0008a0e1
	asr      r0, r0, #0x10            ; 0224833C 4008a0e1
	pop      {r3, pc}                 ; 02248340 0880bde8
.loc_02248344:
	cmp      r0, #0                   ; 02248344 000050e3
	mvnne    r0, #0                   ; 02248348 0000e013
	popne    {r3, pc}                 ; 0224834C 0880bd18
	ldrsh    r0, [r1, #2]             ; 02248350 f200d1e1
	bl       Memcpy_0210FE40          ; 02248354 b91efbeb
	ldr      r0, [r0, #8]             ; 02248358 080090e5
	lsl      r0, r0, #0x10            ; 0224835C 0008a0e1
	asr      r0, r0, #0x10            ; 02248360 4008a0e1
	pop      {r3, pc}                 ; 02248364 0880bde8


Sub_02248368::
; Leaf function (calls nothing)
; arm at 0x02248368, 0x68 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02248368 70402de9
	mov      r6, r0                   ; 0224836C 0060a0e1
	ldrsh    r0, [r6, #0xc]           ; 02248370 fc00d6e1
	mov      r5, r1                   ; 02248374 0150a0e1
	bl       SpeciesGetInfo           ; 02248378 1691f9eb
	mov      r4, r0                   ; 0224837C 0040a0e1
	mov      r0, r5                   ; 02248380 0500a0e1
	bl       Memcpy_0210FE04          ; 02248384 9e1efbeb
	mov      r5, r0                   ; 02248388 0050a0e1
	ldrsb    r0, [r6, #0x3c]          ; 0224838C dc03d6e1
	bl       Sub_0210FE8C             ; 02248390 bd1efbeb
	ldr      r1, [r4]                 ; 02248394 001094e5
	mov      r4, r0                   ; 02248398 0040a0e1
	ldrsb    r0, [r1, #2]             ; 0224839C d200d1e1
	bl       Thunk_0210FE7C           ; 022483A0 b51efbeb
	ldrsb    r1, [r5, #0x14]          ; 022483A4 d411d5e1
	add      r0, r4, r0               ; 022483A8 000084e0
	add      r0, r1, r0               ; 022483AC 000081e0
	cmp      r0, #0x64                ; 022483B0 640050e3
	movgt    r0, #0x64                ; 022483B4 6400a0c3
	bgt      .loc_022483C4            ; 022483B8 010000ca
	cmp      r0, #0                   ; 022483BC 000050e3
	movlt    r0, #0                   ; 022483C0 0000a0b3
.loc_022483C4:
	lsl      r0, r0, #0x10            ; 022483C4 0008a0e1
	asr      r0, r0, #0x10            ; 022483C8 4008a0e1
	pop      {r4, r5, r6, pc}         ; 022483CC 7080bde8


Sub_022483D0::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022483D0, 0xE8 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 022483D0 f8402de9
	mov      r4, #0                   ; 022483D4 0040a0e3
.loc_022483D8:
	mov      r5, #0                   ; 022483D8 0050a0e3
	mvn      r7, #0                   ; 022483DC 0070e0e3
.loc_022483E0:
	mov      r0, r4                   ; 022483E0 0400a0e1
	mov      r1, r5                   ; 022483E4 0510a0e1
	bl       UiSub_020AF098           ; 022483E8 2a9bf9eb
	mov      r6, r0                   ; 022483EC 0060a0e1
	ldrsh    r0, [r6, #2]             ; 022483F0 f200d6e1
	cmp      r0, r7                   ; 022483F4 070050e1
	beq      .loc_0224849C            ; 022483F8 2700000a
	ldr      r1, [r6, #8]             ; 022483FC 081096e5
	ldr      r2, [r6, #4]             ; 02248400 042096e5
	cmp      r1, #0                   ; 02248404 000051e3
	cmpeq    r2, #0                   ; 02248408 00005203
	beq      .loc_0224849C            ; 0224840C 2200000a
	ldrsh    r1, [r6]                 ; 02248410 f010d6e1
	lsl      r2, r1, #0x18            ; 02248414 012ca0e1
	asr      r2, r2, #0x18            ; 02248418 422ca0e1
	cmp      r2, #1                   ; 0224841C 010052e3
	bge      .loc_02248480            ; 02248420 160000aa
	lsl      r1, r1, #0x16            ; 02248424 011ba0e1
	asrs     r1, r1, #0x1f            ; 02248428 c11fb0e1
	bne      .loc_0224849C            ; 0224842C 1a00001a
	bl       ItemGetRecord            ; 02248430 2b91f9eb
	ldr      r1, [r0, #0xc]           ; 02248434 0c1090e5
	ldr      r0, [r6, #4]             ; 02248438 040096e5
	ldrsh    r2, [r1, #2]             ; 0224843C f220d1e1
	ldr      r1, [r6, #8]             ; 02248440 081096e5
	bl       Sub_0210FFBC             ; 02248444 dc1efbeb
	cmp      r0, #0                   ; 02248448 000050e3
	ldrshge  r1, [r6]                 ; 0224844C f010d6a1
	lsl      r0, r0, #0x10            ; 02248450 0008a0e1
	asr      r0, r0, #0x10            ; 02248454 4008a0e1
	orrge    r1, r1, #0x100           ; 02248458 011c81a3
	strhge   r1, [r6]                 ; 0224845C b010c6a1
	ldrsh    r1, [r6]                 ; 02248460 f010d6e1
	lsl      r0, r0, #0x1d            ; 02248464 800ea0e1
	orr      r1, r1, #0x200           ; 02248468 021c81e3
	strh     r1, [r6]                 ; 0224846C b010c6e1
	ldrsh    r1, [r6]                 ; 02248470 f010d6e1
	bic      r1, r1, #0x1c00          ; 02248474 071bc1e3
	orr      r0, r1, r0, lsr #19      ; 02248478 a00981e1
	b        .loc_02248498            ; 0224847C 050000ea
.loc_02248480:
	sub      r0, r2, #1               ; 02248480 010042e2
	lsl      r0, r0, #0x10            ; 02248484 0008a0e1
	asr      r0, r0, #0x10            ; 02248488 4008a0e1
	bic      r1, r1, #0xff            ; 0224848C ff10c1e3
	and      r0, r0, #0xff            ; 02248490 ff0000e2
	orr      r0, r1, r0               ; 02248494 000081e1
.loc_02248498:
	strh     r0, [r6]                 ; 02248498 b000c6e1
.loc_0224849C:
	add      r5, r5, #1               ; 0224849C 015085e2
	cmp      r5, #6                   ; 022484A0 060055e3
	blt      .loc_022483E0            ; 022484A4 cdffffba
	add      r4, r4, #1               ; 022484A8 014084e2
	cmp      r4, #4                   ; 022484AC 040054e3
	blt      .loc_022483D8            ; 022484B0 c8ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 022484B4 f880bde8


Sub_022484B8::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022484B8, 0xF8 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 022484B8 f0412de9
	ldr      r0, [pc, #0xe8]          ; 022484BC e8009fe5
	mov      r1, #0x184               ; 022484C0 611fa0e3
	ldr      r0, [r0]                 ; 022484C4 000090e5
	mov      r2, #4                   ; 022484C8 0420a0e3
	bl       HeapAlloc                ; 022484CC 7e80f7eb
	movs     r7, r0                   ; 022484D0 0070b0e1
	beq      .loc_022484DC            ; 022484D4 0000000a
	bl       AllocCountInc            ; 022484D8 0ec7f8eb
.loc_022484DC:
	mov      r5, #0                   ; 022484DC 0050a0e3
	mov      r0, r7                   ; 022484E0 0700a0e1
	mov      r1, r5                   ; 022484E4 0510a0e1
	mov      r2, #0x184               ; 022484E8 612fa0e3
	bl       MiCpuFill8               ; 022484EC a5fef6eb
.loc_022484F0:
	mov      r6, #0                   ; 022484F0 0060a0e3
	mvn      r8, #0                   ; 022484F4 0080e0e3
.loc_022484F8:
	mov      r0, r5                   ; 022484F8 0500a0e1
	mov      r1, r6                   ; 022484FC 0610a0e1
	bl       UiSub_020AF098           ; 02248500 e49af9eb
	mov      r4, r0                   ; 02248504 0040a0e1
	ldrsh    r0, [r4, #2]             ; 02248508 f200d4e1
	cmp      r0, r8                   ; 0224850C 080050e1
	beq      .loc_0224858C            ; 02248510 1d00000a
	ldr      r1, [r4, #8]             ; 02248514 081094e5
	ldr      r2, [r4, #4]             ; 02248518 042094e5
	cmp      r1, #0                   ; 0224851C 000051e3
	cmpeq    r2, #0                   ; 02248520 00005203
	beq      .loc_0224858C            ; 02248524 1800000a
	ldrsh    r1, [r4]                 ; 02248528 f010d4e1
	lsl      r1, r1, #0x16            ; 0224852C 011ba0e1
	asrs     r1, r1, #0x1f            ; 02248530 c11fb0e1
	beq      .loc_0224858C            ; 02248534 1400000a
	bl       ItemGetRecord            ; 02248538 e990f9eb
	ldr      r1, [r0, #0xc]           ; 0224853C 0c1090e5
	ldr      r0, [r7]                 ; 02248540 000097e5
	ldrsh    r2, [r1, #2]             ; 02248544 f220d1e1
	add      r0, r7, r0, lsl #4       ; 02248548 000287e0
	add      r1, r4, #4               ; 0224854C 041084e2
	str      r2, [r0, #4]             ; 02248550 042080e5
	ldr      r0, [r7]                 ; 02248554 000097e5
	ldm      r1, {r2, r3}             ; 02248558 0c0091e8
	add      r0, r7, r0, lsl #4       ; 0224855C 000287e0
	add      r0, r0, #8               ; 02248560 080080e2
	stm      r0, {r2, r3}             ; 02248564 0c0080e8
	ldrsh    r1, [r4]                 ; 02248568 f010d4e1
	ldr      r0, [r7]                 ; 0224856C 000097e5
	lsl      r1, r1, #0x13            ; 02248570 8119a0e1
	asr      r1, r1, #0x1d            ; 02248574 c11ea0e1
	add      r0, r7, r0, lsl #4       ; 02248578 000287e0
	strh     r1, [r0, #0x10]          ; 0224857C b011c0e1
	ldr      r0, [r7]                 ; 02248580 000097e5
	add      r0, r0, #1               ; 02248584 010080e2
	str      r0, [r7]                 ; 02248588 000087e5
.loc_0224858C:
	add      r6, r6, #1               ; 0224858C 016086e2
	cmp      r6, #6                   ; 02248590 060056e3
	blt      .loc_022484F8            ; 02248594 d7ffffba
	add      r5, r5, #1               ; 02248598 015085e2
	cmp      r5, #4                   ; 0224859C 040055e3
	blt      .loc_022484F0            ; 022485A0 d2ffffba
	mov      r0, r7                   ; 022485A4 0700a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 022485A8 f081bde8
	.word    0x02173614          ; 022485AC


Sub_022485B0::
; Leaf function (calls nothing)
; arm at 0x022485B0, 0x28 bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 022485B0 10402de9
	movs     r4, r0                   ; 022485B4 0040b0e1
	beq      .loc_022485C0            ; 022485B8 0000000a
	bl       AllocCountDec            ; 022485BC dbc6f8eb
.loc_022485C0:
	ldr      r0, [pc, #0xc]           ; 022485C0 0c009fe5
	mov      r1, r4                   ; 022485C4 0410a0e1
	ldr      r0, [r0]                 ; 022485C8 000090e5
	bl       HeapFree                 ; 022485CC 4a80f7eb
	pop      {r4, pc}                 ; 022485D0 1080bde8
	.word    0x02173614          ; 022485D4


Memcpy_022485D8::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022485D8, 0x74 bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 022485D8 f8402de9
	mov      r5, #0                   ; 022485DC 0050a0e3
	mov      r4, r5                   ; 022485E0 0540a0e1
	mvn      r7, #0                   ; 022485E4 0070e0e3
.loc_022485E8:
	mov      r6, r4                   ; 022485E8 0460a0e1
.loc_022485EC:
	mov      r0, r5                   ; 022485EC 0500a0e1
	mov      r1, r6                   ; 022485F0 0610a0e1
	bl       UiSub_020AF098           ; 022485F4 a79af9eb
	ldrsh    r1, [r0, #2]             ; 022485F8 f210d0e1
	cmp      r1, r7                   ; 022485FC 070051e1
	beq      .loc_02248630            ; 02248600 0a00000a
	ldr      r2, [r0, #8]             ; 02248604 082090e5
	ldr      ip, [r0, #4]             ; 02248608 04c090e5
	cmp      r2, #0                   ; 0224860C 000052e3
	cmpeq    ip, #0                   ; 02248610 00005c03
	beq      .loc_02248630            ; 02248614 0500000a
	ldrsh    r0, [r0]                 ; 02248618 f000d0e1
	lsl      r0, r0, #0x16            ; 0224861C 000ba0e1
	asrs     r0, r0, #0x1f            ; 02248620 c00fb0e1
	beq      .loc_02248630            ; 02248624 0100000a
	mov      r0, r5                   ; 02248628 0500a0e1
	bl       Sub_020AEF28             ; 0224862C 3d9af9eb
.loc_02248630:
	add      r6, r6, #1               ; 02248630 016086e2
	cmp      r6, #6                   ; 02248634 060056e3
	blt      .loc_022485EC            ; 02248638 ebffffba
	add      r5, r5, #1               ; 0224863C 015085e2
	cmp      r5, #4                   ; 02248640 040055e3
	blt      .loc_022485E8            ; 02248644 e7ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 02248648 f880bde8


Sub_0224864C::
; Leaf function (calls nothing)
; arm at 0x0224864C, 0x58 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224864C 38402de9
	ldr      r4, [pc, #0x40]          ; 02248650 40409fe5
	mov      r5, r0                   ; 02248654 0050a0e1
	ldr      r0, [r4]                 ; 02248658 000094e5
	cmp      r0, #0                   ; 0224865C 000050e3
	popne    {r3, r4, r5, pc}         ; 02248660 3880bd18
	; func pointer
	ldr      r0, [pc, #0x30]          ; 02248664 30009fe5
	mov      r1, #0x200               ; 02248668 021ca0e3
	bl       TaskCreate               ; 0224866C 6ec2f8eb
	; func pointer
	ldr      r1, [pc, #0x28]          ; 02248670 28109fe5
	mov      r2, #0                   ; 02248674 0020a0e3
	str      r1, [r0, #0x10]          ; 02248678 101080e5
	str      r2, [r0, #0x20]          ; 0224867C 202080e5
	sub      r1, r2, #1               ; 02248680 011042e2
	str      r1, [r0, #0x24]          ; 02248684 241080e5
	str      r2, [r0, #0x1c]          ; 02248688 1c2080e5
	str      r5, [r0, #0x8c]          ; 0224868C 8c5080e5
	str      r0, [r4]                 ; 02248690 000084e5
	pop      {r3, r4, r5, pc}         ; 02248694 3880bde8
	.word    0x0226395C          ; 02248698
	; func pointer -> Sub_022486A4
	.word    0x022486A4          ; 0224869C
	; func pointer -> Sub_02248F68
	.word    0x02248F68          ; 022486A0


Sub_022486A4::
; General logic (not yet identified)
; arm at 0x022486A4, 0x874 bytes
; calls: Sub_02248F18, Sub_02247170, Sub_02240A94, Sub_02247414, Sub_022464AC, Sub_0224653C, Sub_0224712C, Sub_022476FC ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 022486A4 f0432de9
	sub      sp, sp, #0x2c            ; 022486A8 2cd04de2
	ldr      r5, [pc, #0x838]         ; 022486AC 38589fe5
	mov      r4, #0x190               ; 022486B0 194ea0e3
	mov      r7, #0                   ; 022486B4 0070a0e3
	mov      r6, #1                   ; 022486B8 0160a0e3
	bl       TaskGetCurrent           ; 022486BC 9fc2f8eb
	mov      r8, r0                   ; 022486C0 0080a0e1
	ldr      r1, [r8, #0x24]          ; 022486C4 241098e5
	mvn      r0, #0                   ; 022486C8 0000e0e3
	cmp      r1, r0                   ; 022486CC 000051e1
	strne    r1, [r8, #0x20]          ; 022486D0 20108815
	strne    r0, [r8, #0x24]          ; 022486D4 24008815
	ldr      r0, [r8, #0x20]          ; 022486D8 200098e5
	cmp      r0, #0x3e8               ; 022486DC fa0f50e3
	bgt      .loc_02248764            ; 022486E0 1f0000ca
	bge      .loc_02248848            ; 022486E4 570000aa
	ldr      sb, [pc, #0x800]         ; 022486E8 00989fe5
	cmp      r0, sb                   ; 022486EC 090050e1
	bgt      .loc_02248734            ; 022486F0 0f0000ca
	cmp      r0, #0x190               ; 022486F4 190e50e3
	blt      .loc_02248710            ; 022486F8 040000ba
	beq      .loc_022489E4            ; 022486FC b800000a
	cmp      r0, sb                   ; 02248700 090050e1
	beq      .loc_02248A14            ; 02248704 c200000a
	add      sp, sp, #0x2c            ; 02248708 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0224870C f083bde8
.loc_02248710:
	cmp      r0, #0                   ; 02248710 000050e3
	bgt      .loc_02248724            ; 02248714 020000ca
	beq      .loc_022487FC            ; 02248718 3700000a
	add      sp, sp, #0x2c            ; 0224871C 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02248720 f083bde8
.loc_02248724:
	cmp      r0, #0xc8                ; 02248724 c80050e3
	beq      .loc_02248810            ; 02248728 3800000a
	add      sp, sp, #0x2c            ; 0224872C 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02248730 f083bde8
.loc_02248734:
	cmp      r0, #0x320               ; 02248734 320e50e3
	bgt      .loc_02248750            ; 02248738 040000ca
	bge      .loc_02248AE0            ; 0224873C e70000aa
	cmp      r0, #0x258               ; 02248740 960f50e3
	beq      .loc_02248A5C            ; 02248744 c400000a
	add      sp, sp, #0x2c            ; 02248748 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0224874C f083bde8
.loc_02248750:
	add      r1, sb, #0x190           ; 02248750 191e89e2
	cmp      r0, r1                   ; 02248754 010050e1
	beq      .loc_02248B84            ; 02248758 0901000a
	add      sp, sp, #0x2c            ; 0224875C 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02248760 f083bde8
.loc_02248764:
	cmp      r0, r5                   ; 02248764 050050e1
	bgt      .loc_022487C4            ; 02248768 150000ca
	bge      .loc_02248E00            ; 0224876C a30100aa
	cmp      r0, #0x4b0               ; 02248770 4b0e50e3
	bgt      .loc_022487B0            ; 02248774 0d0000ca
	bge      .loc_02248C80            ; 02248778 400100aa
	ldr      sb, [pc, #0x770]         ; 0224877C 70979fe5
	cmp      r0, sb                   ; 02248780 090050e1
	addgt    sp, sp, #0x2c            ; 02248784 2cd08dc2
	popgt    {r4, r5, r6, r7, r8, sb, pc} ; 02248788 f083bdc8
	sub      r1, sb, #1               ; 0224878C 011049e2
	cmp      r0, r1                   ; 02248790 010050e1
	addlt    sp, sp, #0x2c            ; 02248794 2cd08db2
	poplt    {r4, r5, r6, r7, r8, sb, pc} ; 02248798 f083bdb8
	beq      .loc_022488A0            ; 0224879C 3f00000a
	cmp      r0, sb                   ; 022487A0 090050e1
	beq      .loc_022489A4            ; 022487A4 7e00000a
	add      sp, sp, #0x2c            ; 022487A8 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 022487AC f083bde8
.loc_022487B0:
	ldr      r1, [pc, #0x740]         ; 022487B0 40179fe5
	cmp      r0, r1                   ; 022487B4 010050e1
	beq      .loc_02248D6C            ; 022487B8 6b01000a
	add      sp, sp, #0x2c            ; 022487BC 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 022487C0 f083bde8
.loc_022487C4:
	ldr      r1, [pc, #0x730]         ; 022487C4 30179fe5
	cmp      r0, r1                   ; 022487C8 010050e1
	bgt      .loc_022487E8            ; 022487CC 050000ca
	bge      .loc_02248EB4            ; 022487D0 b70100aa
	add      r1, r5, #1               ; 022487D4 011085e2
	cmp      r0, r1                   ; 022487D8 010050e1
	beq      .loc_02248E74            ; 022487DC a401000a
	add      sp, sp, #0x2c            ; 022487E0 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 022487E4 f083bde8
.loc_022487E8:
	add      r1, r1, #1               ; 022487E8 011081e2
	cmp      r0, r1                   ; 022487EC 010050e1
	beq      .loc_02248ECC            ; 022487F0 b501000a
	add      sp, sp, #0x2c            ; 022487F4 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 022487F8 f083bde8
.loc_022487FC:
	bl       Sub_02248F18             ; 022487FC c50100eb
	mov      r0, #0xc8                ; 02248800 c800a0e3
	add      sp, sp, #0x2c            ; 02248804 2cd08de2
	str      r0, [r8, #0x24]          ; 02248808 240088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0224880C f083bde8
.loc_02248810:
	str      r7, [sp]                 ; 02248810 00708de5
	str      r7, [sp, #4]             ; 02248814 04708de5
	ldr      r0, [r8, #0x2c]          ; 02248818 2c0098e5
	mov      r1, r7                   ; 0224881C 0710a0e1
	mov      r2, #1                   ; 02248820 0120a0e3
	mov      r3, #0xd                 ; 02248824 0d30a0e3
	bl       Sub_02247170             ; 02248828 50faffeb
	mov      r1, r7                   ; 0224882C 0710a0e1
	mov      r0, #6                   ; 02248830 0600a0e3
	bl       Sub_02240A94             ; 02248834 96e0ffeb
	mov      r0, #0x3e8               ; 02248838 fa0fa0e3
	add      sp, sp, #0x2c            ; 0224883C 2cd08de2
	str      r0, [r8, #0x24]          ; 02248840 240088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02248844 f083bde8
.loc_02248848:
	ldr      r0, [pc, #0x6b0]         ; 02248848 b0069fe5
	ldr      r4, [r8, #0x58]          ; 0224884C 584098e5
	bl       Sub_02247414             ; 02248850 effaffeb
	add      r0, r8, #0x7c            ; 02248854 7c0088e2
	mov      r2, #0xd                 ; 02248858 0d20a0e3
	mov      r1, #0xe                 ; 0224885C 0e10a0e3
	str      r0, [sp, #0x20]          ; 02248860 20008de5
	str      r2, [sp, #0x18]          ; 02248864 18208de5
	strb     r7, [sp, #0x1c]          ; 02248868 1c70cde5
	strb     r6, [sp, #0x1d]          ; 0224886C 1d60cde5
	strb     r1, [sp, #0x1e]          ; 02248870 1e10cde5
	ldr      r1, [r4, #0x10]          ; 02248874 101094e5
	add      r0, sp, #0x18            ; 02248878 18008de2
	str      r1, [sp, #0x24]          ; 0224887C 24108de5
	ldr      r1, [r8, #0x7c]          ; 02248880 7c1098e5
	strh     r1, [sp, #0x28]          ; 02248884 b812cde1
	bl       Sub_022464AC             ; 02248888 07f7ffeb
	ldr      r0, [r8, #0x20]          ; 0224888C 200098e5
	add      sp, sp, #0x2c            ; 02248890 2cd08de2
	add      r0, r0, #1               ; 02248894 010080e2
	str      r0, [r8, #0x24]          ; 02248898 240088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0224889C f083bde8
.loc_022488A0:
	bl       Sub_0224653C             ; 022488A0 25f7ffeb
	cmp      r0, #0                   ; 022488A4 000050e3
	addeq    sp, sp, #0x2c            ; 022488A8 2cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 022488AC f083bd08
	mvn      r4, #0                   ; 022488B0 0040e0e3
	mov      r0, r4                   ; 022488B4 0400a0e1
	bl       SoundEffectIsPlaying     ; 022488B8 c00ef9eb
	cmp      r0, #0                   ; 022488BC 000050e3
	addne    sp, sp, #0x2c            ; 022488C0 2cd08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 022488C4 f083bd18
	ldr      r1, [r8, #0x7c]          ; 022488C8 7c1098e5
	sub      r0, r4, #1               ; 022488CC 010044e2
	cmp      r1, r0                   ; 022488D0 000051e1
	beq      .loc_022488F0            ; 022488D4 0500000a
	cmp      r1, r4                   ; 022488D8 040051e1
	bne      .loc_0224890C            ; 022488DC 0a00001a
	ldr      r0, [pc, #0x614]         ; 022488E0 14069fe5
	add      sp, sp, #0x2c            ; 022488E4 2cd08de2
	str      r0, [r8, #0x24]          ; 022488E8 240088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 022488EC f083bde8
.loc_022488F0:
	add      r0, r4, #0x1040          ; 022488F0 410d84e2
	str      r0, [r8, #0x84]          ; 022488F4 840088e5
	ldr      r0, [pc, #0x5fc]         ; 022488F8 fc059fe5
	str      r5, [r8, #0x24]          ; 022488FC 245088e5
	add      sp, sp, #0x2c            ; 02248900 2cd08de2
	str      r0, [r8, #0x28]          ; 02248904 280088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02248908 f083bde8
.loc_0224890C:
	ldr      r0, [r8, #0x58]          ; 0224890C 580098e5
	ldr      r0, [r0, #0x10]          ; 02248910 100090e5
	bl       Thunk_020AEFBC           ; 02248914 a899f9eb
	cmp      r1, r7                   ; 02248918 070051e1
	cmpeq    r0, r7                   ; 0224891C 07005001
	movne    r0, #0x4b0               ; 02248920 4b0ea013
	addne    sp, sp, #0x2c            ; 02248924 2cd08d12
	strne    r0, [r8, #0x24]          ; 02248928 24008815
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 0224892C f083bd18
	add      r0, sb, #0xc40           ; 02248930 310d89e2
	bl       Sub_02247414             ; 02248934 b6faffeb
	mov      r0, #0x9400              ; 02248938 250ba0e3
	strh     r0, [r8, #0x30]          ; 0224893C b003c8e1
	ldr      r0, [r8, #0x7c]          ; 02248940 7c0098e5
	bl       Sub_0224712C             ; 02248944 f8f9ffeb
	str      r0, [r8, #0x5c]          ; 02248948 5c0088e5
	ldr      r1, [r8, #0x8c]          ; 0224894C 8c1098e5
	add      r0, r8, #0x30            ; 02248950 300088e2
	bl       Sub_022476FC             ; 02248954 68fbffeb
	mov      r1, r6                   ; 02248958 0610a0e1
	add      r0, r8, #0x30            ; 0224895C 300088e2
	bl       Sub_02247A14             ; 02248960 2bfcffeb
	add      r0, r6, #0xfa0           ; 02248964 fa0e86e2
	mov      r1, #0x210               ; 02248968 211ea0e3
	mov      r2, #0x22000000          ; 0224896C 2224a0e3
	bl       ScriptLoad               ; 02248970 a150f9eb
	str      r0, [r8, #0x88]          ; 02248974 880088e5
	ldr      r1, [r8, #0x40]          ; 02248978 401098e5
	bl       Sub_0209D3A4             ; 0224897C 8852f9eb
	ldr      r0, [r8, #0x88]          ; 02248980 880098e5
	mov      r2, r6                   ; 02248984 0620a0e1
	mov      r1, #2                   ; 02248988 0210a0e3
	bl       ScriptTaskSetVar         ; 0224898C 7d52f9eb
	ldr      r0, [r8, #0x20]          ; 02248990 200098e5
	add      sp, sp, #0x2c            ; 02248994 2cd08de2
	add      r0, r0, #1               ; 02248998 010080e2
	str      r0, [r8, #0x24]          ; 0224899C 240088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 022489A0 f083bde8
.loc_022489A4:
	ldr      r0, [r8, #0x88]          ; 022489A4 880098e5
	bl       Sub_0209D164             ; 022489A8 ed51f9eb
	cmp      r0, #0                   ; 022489AC 000050e3
	addne    sp, sp, #0x2c            ; 022489B0 2cd08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 022489B4 f083bd18
	ldr      r0, [r8, #0x40]          ; 022489B8 400098e5
	add      r1, sp, #0x14            ; 022489BC 14108de2
	add      r2, sp, #0x10            ; 022489C0 10208de2
	bl       ObjGetPosition           ; 022489C4 32f1f8eb
	ldr      r0, [sp, #0x14]          ; 022489C8 14009de5
	str      r0, [r8, #0x44]          ; 022489CC 440088e5
	ldr      r0, [sp, #0x10]          ; 022489D0 10009de5
	add      sp, sp, #0x2c            ; 022489D4 2cd08de2
	str      r0, [r8, #0x48]          ; 022489D8 480088e5
	str      r4, [r8, #0x24]          ; 022489DC 244088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 022489E0 f083bde8
.loc_022489E4:
	mov      r0, r6                   ; 022489E4 0600a0e1
	bl       Sub_02247444             ; 022489E8 95faffeb
	ldr      r0, [pc, #0x510]         ; 022489EC 10059fe5
	bl       Sub_02247414             ; 022489F0 87faffeb
	mov      r1, r6                   ; 022489F4 0610a0e1
	add      r0, r8, #0x30            ; 022489F8 300088e2
	bl       Sub_02247A14             ; 022489FC 04fcffeb
	ldr      r0, [r8, #0x20]          ; 02248A00 200098e5
	add      sp, sp, #0x2c            ; 02248A04 2cd08de2
	add      r0, r0, #1               ; 02248A08 010080e2
	str      r0, [r8, #0x24]          ; 02248A0C 240088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02248A10 f083bde8
.loc_02248A14:
	add      r0, r8, #0x30            ; 02248A14 300088e2
	bl       Sub_02247BEC             ; 02248A18 73fcffeb
	cmp      r0, #1                   ; 02248A1C 010050e3
	beq      .loc_02248A34            ; 02248A20 0300000a
	cmp      r0, #2                   ; 02248A24 020050e3
	beq      .loc_02248A44            ; 02248A28 0500000a
	add      sp, sp, #0x2c            ; 02248A2C 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02248A30 f083bde8
.loc_02248A34:
	mov      r0, #0x258               ; 02248A34 960fa0e3
	add      sp, sp, #0x2c            ; 02248A38 2cd08de2
	str      r0, [r8, #0x24]          ; 02248A3C 240088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02248A40 f083bde8
.loc_02248A44:
	add      r0, r8, #0x30            ; 02248A44 300088e2
	bl       Sub_0224799C             ; 02248A48 d3fbffeb
	mov      r0, #0x3e8               ; 02248A4C fa0fa0e3
	add      sp, sp, #0x2c            ; 02248A50 2cd08de2
	str      r0, [r8, #0x24]          ; 02248A54 240088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02248A58 f083bde8
.loc_02248A5C:
	ldr      r0, [r8, #0x58]          ; 02248A5C 580098e5
	ldr      r1, [r8, #0x54]          ; 02248A60 541098e5
	bl       Memcpy_02247618          ; 02248A64 ebfaffeb
	bl       Sub_02248FB0             ; 02248A68 500100eb
	cmp      r0, #3                   ; 02248A6C 030050e3
	addls    pc, pc, r0, lsl #2       ; 02248A70 00f18f90
	b        .loc_02248EE4            ; 02248A74 1a0100ea
.loc_02248A78:
	b        .loc_02248A88            ; 02248A78 020000ea
.loc_02248A7C:
	b        .loc_02248A98            ; 02248A7C 050000ea
.loc_02248A80:
	b        .loc_02248AB0            ; 02248A80 0a0000ea
.loc_02248A84:
	b        .loc_02248AC8            ; 02248A84 0f0000ea
.loc_02248A88:
	mov      r0, #0x320               ; 02248A88 320ea0e3
	add      sp, sp, #0x2c            ; 02248A8C 2cd08de2
	str      r0, [r8, #0x24]          ; 02248A90 240088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02248A94 f083bde8
.loc_02248A98:
	mov      r0, #0x1040              ; 02248A98 410da0e3
	str      r0, [r8, #0x84]          ; 02248A9C 840088e5
	str      r4, [r8, #0x28]          ; 02248AA0 284088e5
	add      sp, sp, #0x2c            ; 02248AA4 2cd08de2
	str      r5, [r8, #0x24]          ; 02248AA8 245088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02248AAC f083bde8
.loc_02248AB0:
	ldr      r0, [pc, #0x450]         ; 02248AB0 50049fe5
	add      sp, sp, #0x2c            ; 02248AB4 2cd08de2
	str      r0, [r8, #0x84]          ; 02248AB8 840088e5
	str      r4, [r8, #0x28]          ; 02248ABC 284088e5
	str      r5, [r8, #0x24]          ; 02248AC0 245088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02248AC4 f083bde8
.loc_02248AC8:
	add      r0, sb, #0xeb0           ; 02248AC8 eb0e89e2
	str      r0, [r8, #0x84]          ; 02248ACC 840088e5
	str      r4, [r8, #0x28]          ; 02248AD0 284088e5
	add      sp, sp, #0x2c            ; 02248AD4 2cd08de2
	str      r5, [r8, #0x24]          ; 02248AD8 245088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02248ADC f083bde8
.loc_02248AE0:
	add      r0, r8, #0x30            ; 02248AE0 300088e2
	bl       Sub_0224799C             ; 02248AE4 acfbffeb
	mov      r0, r7                   ; 02248AE8 0700a0e1
	bl       Sub_02247444             ; 02248AEC 54faffeb
	ldr      r0, [r8, #0x58]          ; 02248AF0 580098e5
	ldr      r1, [r8, #0x54]          ; 02248AF4 541098e5
	bl       Memcpy_02247618          ; 02248AF8 c6faffeb
	mov      r4, r0                   ; 02248AFC 0040a0e1
	mov      r0, #0x7d                ; 02248B00 7d00a0e3
	bl       EventFlagClear           ; 02248B04 6491f9eb
	ldm      r4, {r0, r1}             ; 02248B08 030094e8
	bl       Sub_0223ED2C             ; 02248B0C 86d8ffeb
	ldrsb    r0, [r4, #0x20]          ; 02248B10 d002d4e1
	bl       Sub_02246498             ; 02248B14 5ff6ffeb
	mov      r1, #0x210               ; 02248B18 211ea0e3
	mov      r2, #0x22000000          ; 02248B1C 2224a0e3
	bl       ScriptLoad               ; 02248B20 3550f9eb
	str      r0, [r8, #0x88]          ; 02248B24 880088e5
	ldr      r2, [r8, #0x54]          ; 02248B28 542098e5
	mov      r1, r7                   ; 02248B2C 0710a0e1
	bl       ScriptTaskSetVar         ; 02248B30 1452f9eb
	ldr      r0, [r8, #0x54]          ; 02248B34 540098e5
	lsl      r0, r0, #0x10            ; 02248B38 0008a0e1
	asr      r0, r0, #0x10            ; 02248B3C 4008a0e1
	bl       Thunk_0223ED54           ; 02248B40 83d8ffeb
	ldr      r0, [r8, #0x58]          ; 02248B44 580098e5
	ldr      r1, [r8, #0x7c]          ; 02248B48 7c1098e5
	bl       Strlen_02247650          ; 02248B4C bffaffeb
	mov      r2, r0                   ; 02248B50 0020a0e1
	ldr      r0, [r8, #0x88]          ; 02248B54 880098e5
	mov      r1, #1                   ; 02248B58 0110a0e3
	bl       ScriptTaskSetVar         ; 02248B5C 0952f9eb
	ldr      r0, [r8, #0x88]          ; 02248B60 880098e5
	mov      r1, #2                   ; 02248B64 0210a0e3
	mov      r2, #0x1d                ; 02248B68 1d20a0e3
	bl       ScriptTaskSetVar         ; 02248B6C 0552f9eb
	ldr      r0, [r8, #0x20]          ; 02248B70 200098e5
	add      sp, sp, #0x2c            ; 02248B74 2cd08de2
	add      r0, r0, #1               ; 02248B78 010080e2
	str      r0, [r8, #0x24]          ; 02248B7C 240088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02248B80 f083bde8
.loc_02248B84:
	ldr      r0, [r8, #0x88]          ; 02248B84 880098e5
	bl       Sub_0209D164             ; 02248B88 7551f9eb
	cmp      r0, #0                   ; 02248B8C 000050e3
	addne    sp, sp, #0x2c            ; 02248B90 2cd08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 02248B94 f083bd18
	ldr      r7, [pc, #0x36c]         ; 02248B98 6c739fe5
	ldr      sb, [r8, #0x58]          ; 02248B9C 589098e5
	mov      r0, r7                   ; 02248BA0 0700a0e1
	bl       MsgSetupPack3Slot6       ; 02248BA4 39f6faeb
	mov      r6, #0x7d                ; 02248BA8 7d60a0e3
	mov      r0, r6                   ; 02248BAC 0600a0e1
	bl       EventFlagTest            ; 02248BB0 4991f9eb
	cmp      r0, #0                   ; 02248BB4 000050e3
	beq      .loc_02248C38            ; 02248BB8 1e00000a
	ldr      r1, [r8, #0x54]          ; 02248BBC 541098e5
	mov      r0, sb                   ; 02248BC0 0900a0e1
	bl       Memcpy_02247618          ; 02248BC4 93faffeb
	mov      r4, r0                   ; 02248BC8 0040a0e1
	ldr      r0, [sb, #0x10]          ; 02248BCC 100099e5
	ldr      r1, [r8, #0x7c]          ; 02248BD0 7c1098e5
	mov      r2, r4                   ; 02248BD4 0420a0e1
	bl       Sub_020AEEF0             ; 02248BD8 c498f9eb
	mov      r0, sb                   ; 02248BDC 0900a0e1
	ldm      r4, {r1, r2}             ; 02248BE0 060094e8
	bl       Sub_021140D4             ; 02248BE4 3a2dfbeb
	mov      r0, sb                   ; 02248BE8 0900a0e1
	bl       Sub_02114150             ; 02248BEC 572dfbeb
	ldr      r1, [r8, #0x7c]          ; 02248BF0 7c1098e5
	add      r0, r6, #0x92            ; 02248BF4 920086e2
	cmp      r1, r0                   ; 02248BF8 000051e1
	blt      .loc_02248C10            ; 02248BFC 030000ba
	add      r0, r6, #0x96            ; 02248C00 960086e2
	cmp      r1, r0                   ; 02248C04 000051e1
	strle    r7, [r8, #0x84]          ; 02248C08 847088d5
	ble      .loc_02248C24            ; 02248C0C 040000da
.loc_02248C10:
	cmp      r1, #0x114               ; 02248C10 450f51e3
	blt      .loc_02248C24            ; 02248C14 020000ba
	cmp      r1, #0x118               ; 02248C18 460f51e3
	ldrle    r0, [pc, #0x2ec]         ; 02248C1C ec029fd5
	strle    r0, [r8, #0x84]          ; 02248C20 840088d5
.loc_02248C24:
	ldr      r0, [pc, #0x2d0]         ; 02248C24 d0029fe5
	add      sp, sp, #0x2c            ; 02248C28 2cd08de2
	str      r0, [r8, #0x28]          ; 02248C2C 280088e5
	str      r5, [r8, #0x24]          ; 02248C30 245088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02248C34 f083bde8
.loc_02248C38:
	mov      r0, #1                   ; 02248C38 0100a0e3
	bl       Sub_02247444             ; 02248C3C 00faffeb
	mov      r0, #0x9400              ; 02248C40 250ba0e3
	strh     r0, [r8, #0x30]          ; 02248C44 b003c8e1
	ldr      r0, [r8, #0x7c]          ; 02248C48 7c0098e5
	bl       Sub_0224712C             ; 02248C4C 36f9ffeb
	str      r0, [r8, #0x5c]          ; 02248C50 5c0088e5
	add      r0, r8, #0x30            ; 02248C54 300088e2
	bl       Memcpy_02248234          ; 02248C58 75fdffeb
	mov      r1, sb                   ; 02248C5C 0910a0e1
	add      r0, r8, #0x30            ; 02248C60 300088e2
	bl       Sub_022476FC             ; 02248C64 a4faffeb
	ldr      r1, [r8, #0x54]          ; 02248C68 541098e5
	add      r0, r8, #0x30            ; 02248C6C 300088e2
	bl       Sub_02247914             ; 02248C70 27fbffeb
	add      sp, sp, #0x2c            ; 02248C74 2cd08de2
	str      r4, [r8, #0x24]          ; 02248C78 244088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02248C7C f083bde8
.loc_02248C80:
	ldr      r4, [r8, #0x58]          ; 02248C80 584098e5
	ldr      r1, [r8, #0x7c]          ; 02248C84 7c1098e5
	add      r2, sp, #0xc             ; 02248C88 0c208de2
	add      r3, sp, #8               ; 02248C8C 08308de2
	mov      r0, r4                   ; 02248C90 0400a0e1
	bl       Sub_02247688             ; 02248C94 7bfaffeb
	ldr      r0, [r8, #0x58]          ; 02248C98 580098e5
	ldr      r1, [r8, #0x7c]          ; 02248C9C 7c1098e5
	bl       Strlen_02247650          ; 02248CA0 6afaffeb
	lsl      r2, r0, #0x10            ; 02248CA4 0028a0e1
	ldr      r0, [r4, #0x10]          ; 02248CA8 100094e5
	ldr      r1, [r8, #0x7c]          ; 02248CAC 7c1098e5
	asr      r6, r2, #0x10            ; 02248CB0 4268a0e1
	bl       Thunk_020AEFBC           ; 02248CB4 c098f9eb
	mov      r5, r0                   ; 02248CB8 0050a0e1
	mov      sb, r1                   ; 02248CBC 0190a0e1
	bl       DigimonFindByUid         ; 02248CC0 7994f9eb
	mov      r4, r0                   ; 02248CC4 0040a0e1
	add      r0, r8, #0x30            ; 02248CC8 300088e2
	bl       Sub_0224799C             ; 02248CCC 32fbffeb
	mov      r0, r7                   ; 02248CD0 0700a0e1
	bl       Sub_02247444             ; 02248CD4 daf9ffeb
	mov      r0, #0x7d                ; 02248CD8 7d00a0e3
	bl       EventFlagClear           ; 02248CDC ee90f9eb
	mov      r0, r5                   ; 02248CE0 0500a0e1
	mov      r1, sb                   ; 02248CE4 0910a0e1
	bl       Sub_0223ED2C             ; 02248CE8 0fd8ffeb
	ldrsb    r0, [r4, #0x20]          ; 02248CEC d002d4e1
	bl       Sub_02246498             ; 02248CF0 e8f5ffeb
	mov      r1, #0x210               ; 02248CF4 211ea0e3
	mov      r2, #0x22000000          ; 02248CF8 2224a0e3
	bl       ScriptLoad               ; 02248CFC be4ff9eb
	mov      r1, r7                   ; 02248D00 0710a0e1
	mov      r2, r6                   ; 02248D04 0620a0e1
	str      r0, [r8, #0x88]          ; 02248D08 880088e5
	bl       ScriptTaskSetVar         ; 02248D0C 9d51f9eb
	mov      r0, r6                   ; 02248D10 0600a0e1
	bl       Thunk_0223ED54           ; 02248D14 0ed8ffeb
	ldrsh    r2, [r4, #0xc]           ; 02248D18 fc20d4e1
	ldr      r0, [r8, #0x88]          ; 02248D1C 880098e5
	mov      r1, #1                   ; 02248D20 0110a0e3
	bl       ScriptTaskSetVar         ; 02248D24 9751f9eb
	ldr      r0, [r8, #0x88]          ; 02248D28 880098e5
	mov      r1, #2                   ; 02248D2C 0210a0e3
	mov      r2, #0x1e                ; 02248D30 1e20a0e3
	bl       ScriptTaskSetVar         ; 02248D34 9351f9eb
	ldr      r0, [r8, #0x88]          ; 02248D38 880098e5
	ldr      r2, [sp, #0xc]           ; 02248D3C 0c209de5
	mov      r1, #3                   ; 02248D40 0310a0e3
	bl       ScriptTaskSetVar         ; 02248D44 8f51f9eb
	ldr      r0, [r8, #0x88]          ; 02248D48 880098e5
	ldr      r2, [sp, #8]             ; 02248D4C 08209de5
	mov      r1, #4                   ; 02248D50 0410a0e3
	bl       ScriptTaskSetVar         ; 02248D54 8b51f9eb
	ldr      r0, [r8, #0x20]          ; 02248D58 200098e5
	add      sp, sp, #0x2c            ; 02248D5C 2cd08de2
	add      r0, r0, #1               ; 02248D60 010080e2
	str      r0, [r8, #0x24]          ; 02248D64 240088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02248D68 f083bde8
.loc_02248D6C:
	ldr      r0, [r8, #0x88]          ; 02248D6C 880098e5
	bl       Sub_0209D164             ; 02248D70 fb50f9eb
	cmp      r0, #0                   ; 02248D74 000050e3
	addne    sp, sp, #0x2c            ; 02248D78 2cd08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 02248D7C f083bd18
	ldr      r0, [pc, #0x184]         ; 02248D80 84019fe5
	bl       MsgSetupPack3Slot6       ; 02248D84 c1f5faeb
	mov      r0, #1                   ; 02248D88 0100a0e3
	bl       Sub_02247444             ; 02248D8C acf9ffeb
	mov      r0, #0x7d                ; 02248D90 7d00a0e3
	bl       EventFlagTest            ; 02248D94 d090f9eb
	cmp      r0, #0                   ; 02248D98 000050e3
	moveq    r0, #0x3e8               ; 02248D9C fa0fa003
	addeq    sp, sp, #0x2c            ; 02248DA0 2cd08d02
	streq    r0, [r8, #0x24]          ; 02248DA4 24008805
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02248DA8 f083bd08
	ldr      r5, [r8, #0x58]          ; 02248DAC 585098e5
	ldr      r1, [r8, #0x7c]          ; 02248DB0 7c1098e5
	ldr      r0, [r5, #0x10]          ; 02248DB4 100095e5
	bl       Thunk_020AEFBC           ; 02248DB8 7f98f9eb
	mov      r4, r0                   ; 02248DBC 0040a0e1
	mov      r6, r1                   ; 02248DC0 0160a0e1
	bl       DigimonFindByUid         ; 02248DC4 3894f9eb
	mov      r2, r0                   ; 02248DC8 0020a0e1
	ldr      r0, [r5, #0x10]          ; 02248DCC 100095e5
	ldr      r1, [r8, #0x7c]          ; 02248DD0 7c1098e5
	bl       Sub_020AEF50             ; 02248DD4 5d98f9eb
	mov      r0, r5                   ; 02248DD8 0500a0e1
	mov      r1, r4                   ; 02248DDC 0410a0e1
	mov      r2, r6                   ; 02248DE0 0620a0e1
	bl       Sub_02113FE8             ; 02248DE4 7f2cfbeb
	mov      r0, r5                   ; 02248DE8 0500a0e1
	bl       Sub_02114150             ; 02248DEC d72cfbeb
	mov      r0, #0x3e8               ; 02248DF0 fa0fa0e3
	add      sp, sp, #0x2c            ; 02248DF4 2cd08de2
	str      r0, [r8, #0x24]          ; 02248DF8 240088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02248DFC f083bde8
.loc_02248E00:
	add      r0, r8, #0x30            ; 02248E00 300088e2
	mov      r1, #0                   ; 02248E04 0010a0e3
	bl       Sub_02247A14             ; 02248E08 01fbffeb
	ldr      r0, [pc, #0x100]         ; 02248E0C 00019fe5
	mov      r1, #0x80                ; 02248E10 8010a0e3
	ldr      r0, [r0]                 ; 02248E14 000090e5
	mov      r2, #4                   ; 02248E18 0420a0e3
	bl       HeapAlloc                ; 02248E1C 2a7ef7eb
	movs     r4, r0                   ; 02248E20 0040b0e1
	beq      .loc_02248E2C            ; 02248E24 0000000a
	bl       AllocCountInc            ; 02248E28 bac4f8eb
.loc_02248E2C:
	str      r4, [r8, #0x80]          ; 02248E2C 804088e5
	ldr      r0, [r8, #0x84]          ; 02248E30 840098e5
	bl       Format_021064D8          ; 02248E34 a7f5faeb
	ldr      r1, [r8, #0x80]          ; 02248E38 801098e5
	mov      r2, #0x40                ; 02248E3C 4020a0e3
	bl       MsgExpandEscapes         ; 02248E40 be6ef9eb
	ldr      r2, [r8, #0x80]          ; 02248E44 802098e5
	mov      r0, #0                   ; 02248E48 0000a0e3
	str      r2, [sp]                 ; 02248E4C 00208de5
	mov      r1, r0                   ; 02248E50 0010a0e1
	mov      r2, #0xe                 ; 02248E54 0e20a0e3
	mov      r3, #0xf                 ; 02248E58 0f30a0e3
	bl       Sub_0209AB84             ; 02248E5C 4847f9eb
	ldr      r0, [r8, #0x20]          ; 02248E60 200098e5
	add      sp, sp, #0x2c            ; 02248E64 2cd08de2
	add      r0, r0, #1               ; 02248E68 010080e2
	str      r0, [r8, #0x24]          ; 02248E6C 240088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02248E70 f083bde8
.loc_02248E74:
	bl       MsgWindowIsClosed        ; 02248E74 3b47f9eb
	cmp      r0, #0                   ; 02248E78 000050e3
	addeq    sp, sp, #0x2c            ; 02248E7C 2cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02248E80 f083bd08
	ldr      r4, [r8, #0x80]          ; 02248E84 804098e5
	cmp      r4, #0                   ; 02248E88 000054e3
	beq      .loc_02248E94            ; 02248E8C 0000000a
	bl       AllocCountDec            ; 02248E90 a6c4f8eb
.loc_02248E94:
	ldr      r0, [pc, #0x78]          ; 02248E94 78009fe5
	mov      r1, r4                   ; 02248E98 0410a0e1
	ldr      r0, [r0]                 ; 02248E9C 000090e5
	bl       HeapFree                 ; 02248EA0 157ef7eb
	ldr      r0, [r8, #0x28]          ; 02248EA4 280098e5
	add      sp, sp, #0x2c            ; 02248EA8 2cd08de2
	str      r0, [r8, #0x24]          ; 02248EAC 240088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02248EB0 f083bde8
.loc_02248EB4:
	bl       Sub_02243784             ; 02248EB4 32eaffeb
	ldr      r0, [r8, #0x20]          ; 02248EB8 200098e5
	add      sp, sp, #0x2c            ; 02248EBC 2cd08de2
	add      r0, r0, #1               ; 02248EC0 010080e2
	str      r0, [r8, #0x24]          ; 02248EC4 240088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02248EC8 f083bde8
.loc_02248ECC:
	bl       Sub_02243768             ; 02248ECC 25eaffeb
	cmp      r0, #0                   ; 02248ED0 000050e3
	addeq    sp, sp, #0x2c            ; 02248ED4 2cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02248ED8 f083bd08
	mov      r0, r8                   ; 02248EDC 0800a0e1
	bl       TaskDelete               ; 02248EE0 8cc0f8eb
.loc_02248EE4:
	add      sp, sp, #0x2c            ; 02248EE4 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02248EE8 f083bde8
	.word    0x00000708          ; 02248EEC
	.word    0x00000191          ; 02248EF0
	.word    0x000003EA          ; 02248EF4
	.word    0x000004B1          ; 02248EF8
	.word    0x00002710          ; 02248EFC
	.word    0x00001029          ; 02248F00
	.word    0x0000102A          ; 02248F04
	.word    0x00001042          ; 02248F08
	.word    0x00001043          ; 02248F0C
	.word    0x00001044          ; 02248F10
	.word    0x02173614          ; 02248F14


Sub_02248F18::
; Leaf function (calls nothing)
; arm at 0x02248F18, 0x50 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02248F18 38402de9
	bl       TaskGetCurrent           ; 02248F1C 87c0f8eb
	ldr      r1, [pc, #0x3c]          ; 02248F20 3c109fe5
	mov      r4, r0                   ; 02248F24 0040a0e1
	ldr      r0, [r1]                 ; 02248F28 000091e5
	mov      r1, #0x28                ; 02248F2C 2810a0e3
	mov      r2, #4                   ; 02248F30 0420a0e3
	bl       HeapAlloc                ; 02248F34 e47df7eb
	movs     r5, r0                   ; 02248F38 0050b0e1
	beq      .loc_02248F44            ; 02248F3C 0000000a
	bl       AllocCountInc            ; 02248F40 74c4f8eb
.loc_02248F44:
	str      r5, [r4, #0x2c]          ; 02248F44 2c5084e5
	ldr      r0, [r4, #0x8c]          ; 02248F48 8c0094e5
	mvn      r1, #0                   ; 02248F4C 0010e0e3
	str      r0, [r4, #0x58]          ; 02248F50 580084e5
	add      r0, r1, #0x1040          ; 02248F54 410d81e2
	str      r1, [r4, #0x7c]          ; 02248F58 7c1084e5
	bl       MsgSetupPack3Slot6       ; 02248F5C 4bf5faeb
	pop      {r3, r4, r5, pc}         ; 02248F60 3880bde8
	.word    0x02173614          ; 02248F64


Sub_02248F68::
; General logic (not yet identified)
; arm at 0x02248F68, 0x48 bytes
; calls: Sub_022474D8
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02248F68 10402de9
	bl       TaskGetCurrent           ; 02248F6C 73c0f8eb
	mov      r4, r0                   ; 02248F70 0040a0e1
	bl       Sub_022474D8             ; 02248F74 57f9ffeb
	ldr      r4, [r4, #0x2c]          ; 02248F78 2c4094e5
	cmp      r4, #0                   ; 02248F7C 000054e3
	beq      .loc_02248F88            ; 02248F80 0000000a
	bl       AllocCountDec            ; 02248F84 69c4f8eb
.loc_02248F88:
	ldr      r0, [pc, #0x18]          ; 02248F88 18009fe5
	mov      r1, r4                   ; 02248F8C 0410a0e1
	ldr      r0, [r0]                 ; 02248F90 000090e5
	bl       HeapFree                 ; 02248F94 d87df7eb
	ldr      r0, [pc, #0xc]           ; 02248F98 0c009fe5
	mov      r1, #0                   ; 02248F9C 0010a0e3
	str      r1, [r0]                 ; 02248FA0 001080e5
	pop      {r4, pc}                 ; 02248FA4 1080bde8
	.word    0x02173614          ; 02248FA8
	.word    0x0226395C          ; 02248FAC


Sub_02248FB0::
; Leaf function (calls nothing)
; arm at 0x02248FB0, 0x38 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [r0, #0x24]          ; 02248FB0 240090e5
	tst      r0, #1                   ; 02248FB4 010010e3
	movne    r0, #1                   ; 02248FB8 0100a013
	bxne     lr                       ; 02248FBC 1eff2f11
	tst      r0, #2                   ; 02248FC0 020010e3
	movne    r0, #3                   ; 02248FC4 0300a013
	bxne     lr                       ; 02248FC8 1eff2f11
	tst      r0, #8                   ; 02248FCC 080010e3
	movne    r0, #2                   ; 02248FD0 0200a013
	bxne     lr                       ; 02248FD4 1eff2f11
	tst      r0, #0x14                ; 02248FD8 140010e3
	movne    r0, #4                   ; 02248FDC 0400a013
	moveq    r0, #0                   ; 02248FE0 0000a003
	bx       lr                       ; 02248FE4 1eff2fe1


Sub_02248FE8::
; Leaf function (calls nothing)
; arm at 0x02248FE8, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02248FE8 10009fe5
	ldr      r0, [r0]                 ; 02248FEC 000090e5
	cmp      r0, #0                   ; 02248FF0 000050e3
	moveq    r0, #1                   ; 02248FF4 0100a003
	movne    r0, #0                   ; 02248FF8 0000a013
	bx       lr                       ; 02248FFC 1eff2fe1
	.word    0x0226395C          ; 02249000


Sub_02249004::
; Leaf function (calls nothing)
; arm at 0x02249004, 0x58 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02249004 38402de9
	ldr      r4, [pc, #0x40]          ; 02249008 40409fe5
	mov      r5, r0                   ; 0224900C 0050a0e1
	ldr      r0, [r4]                 ; 02249010 000094e5
	cmp      r0, #0                   ; 02249014 000050e3
	popne    {r3, r4, r5, pc}         ; 02249018 3880bd18
	; func pointer
	ldr      r0, [pc, #0x30]          ; 0224901C 30009fe5
	mov      r1, #0x200               ; 02249020 021ca0e3
	bl       TaskCreate               ; 02249024 00c0f8eb
	; func pointer
	ldr      r1, [pc, #0x28]          ; 02249028 28109fe5
	mov      r2, #0                   ; 0224902C 0020a0e3
	str      r1, [r0, #0x10]          ; 02249030 101080e5
	str      r2, [r0, #0x20]          ; 02249034 202080e5
	sub      r1, r2, #1               ; 02249038 011042e2
	str      r1, [r0, #0x24]          ; 0224903C 241080e5
	str      r2, [r0, #0x1c]          ; 02249040 1c2080e5
	str      r5, [r0, #0x8c]          ; 02249044 8c5080e5
	str      r0, [r4]                 ; 02249048 000084e5
	pop      {r3, r4, r5, pc}         ; 0224904C 3880bde8
	.word    0x02263960          ; 02249050
	; func pointer -> Sub_0224905C
	.word    0x0224905C          ; 02249054
	; func pointer -> Sub_022494B8
	.word    0x022494B8          ; 02249058


Sub_0224905C::
; Contains a loop
; arm at 0x0224905C, 0x410 bytes
; calls: Sub_0224946C, Sub_02247170, Sub_02247414, Sub_02240A94, Sub_022476FC, Sub_02247A14, Sub_02247444, Sub_02247BEC ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0224905C 70402de9
	sub      sp, sp, #0x10            ; 02249060 10d04de2
	mov      r5, #0                   ; 02249064 0050a0e3
	bl       TaskGetCurrent           ; 02249068 34c0f8eb
	mov      r4, r0                   ; 0224906C 0040a0e1
	ldr      r1, [r4, #0x24]          ; 02249070 241094e5
	mvn      r0, #0                   ; 02249074 0000e0e3
	cmp      r1, r0                   ; 02249078 000051e1
	strne    r1, [r4, #0x20]          ; 0224907C 20108415
	strne    r0, [r4, #0x24]          ; 02249080 24008415
	ldr      r3, [r4, #0x20]          ; 02249084 203094e5
	ldr      r2, [pc, #0x3bc]         ; 02249088 bc239fe5
	cmp      r3, r2                   ; 0224908C 020053e1
	bgt      .loc_022490E8            ; 02249090 140000ca
	bge      .loc_022492C8            ; 02249094 8b0000aa
	cmp      r3, #0xc8                ; 02249098 c80053e3
	bgt      .loc_022490CC            ; 0224909C 0a0000ca
	bge      .loc_02249224            ; 022490A0 5f0000aa
	cmp      r3, #2                   ; 022490A4 020053e3
	bgt      .loc_0224943C            ; 022490A8 e30000ca
	cmp      r3, #0                   ; 022490AC 000053e3
	blt      .loc_0224943C            ; 022490B0 e10000ba
	beq      .loc_02249140            ; 022490B4 2100000a
	cmp      r3, #1                   ; 022490B8 010053e3
	beq      .loc_022491B0            ; 022490BC 3b00000a
	cmp      r3, #2                   ; 022490C0 020053e3
	beq      .loc_022491EC            ; 022490C4 4800000a
	b        .loc_0224943C            ; 022490C8 db0000ea
.loc_022490CC:
	cmp      r3, #0xc9                ; 022490CC c90053e3
	bgt      .loc_022490DC            ; 022490D0 010000ca
	beq      .loc_0224923C            ; 022490D4 5800000a
	b        .loc_0224943C            ; 022490D8 d70000ea
.loc_022490DC:
	cmp      r3, #0x190               ; 022490DC 190e53e3
	beq      .loc_0224927C            ; 022490E0 6500000a
	b        .loc_0224943C            ; 022490E4 d40000ea
.loc_022490E8:
	ldr      r1, [pc, #0x360]         ; 022490E8 60139fe5
	cmp      r3, r1                   ; 022490EC 010053e1
	bgt      .loc_0224911C            ; 022490F0 090000ca
	bge      .loc_022493D4            ; 022490F4 b60000aa
	add      r0, r2, #1               ; 022490F8 010082e2
	cmp      r3, r0                   ; 022490FC 000053e1
	bgt      .loc_0224910C            ; 02249100 010000ca
	beq      .loc_02249344            ; 02249104 8e00000a
	b        .loc_0224943C            ; 02249108 cb0000ea
.loc_0224910C:
	sub      r0, r1, #1               ; 0224910C 010041e2
	cmp      r3, r0                   ; 02249110 000053e1
	beq      .loc_02249370            ; 02249114 9500000a
	b        .loc_0224943C            ; 02249118 c70000ea
.loc_0224911C:
	ldr      r0, [pc, #0x330]         ; 0224911C 30039fe5
	cmp      r3, r0                   ; 02249120 000053e1
	bgt      .loc_02249130            ; 02249124 010000ca
	beq      .loc_02249408            ; 02249128 b600000a
	b        .loc_0224943C            ; 0224912C c20000ea
.loc_02249130:
	add      r0, r0, #1               ; 02249130 010080e2
	cmp      r3, r0                   ; 02249134 000053e1
	beq      .loc_02249428            ; 02249138 ba00000a
	b        .loc_0224943C            ; 0224913C be0000ea
.loc_02249140:
	bl       Sub_0224946C             ; 02249140 c90000eb
	mov      r6, #1                   ; 02249144 0160a0e3
	ldr      r0, [r4, #0x58]          ; 02249148 580094e5
	mov      r1, r6                   ; 0224914C 0610a0e1
	bl       Sub_02113444             ; 02249150 bb28fbeb
	str      r5, [sp]                 ; 02249154 00508de5
	str      r5, [sp, #4]             ; 02249158 04508de5
	ldr      r0, [r4, #0x2c]          ; 0224915C 2c0094e5
	mov      r1, r5                   ; 02249160 0510a0e1
	mov      r2, r6                   ; 02249164 0620a0e1
	mov      r3, #0xd                 ; 02249168 0d30a0e3
	bl       Sub_02247170             ; 0224916C fff7ffeb
	ldr      r0, [pc, #0x2e0]         ; 02249170 e0029fe5
	bl       Sub_02247414             ; 02249174 a6f8ffeb
	mov      r0, r5                   ; 02249178 0500a0e1
	mov      r1, r5                   ; 0224917C 0510a0e1
	bl       Sub_02240A94             ; 02249180 43deffeb
	mov      r0, #0x1400              ; 02249184 050ba0e3
	strh     r0, [r4, #0x30]          ; 02249188 b003c4e1
	mov      r0, #0x4a                ; 0224918C 4a00a0e3
	str      r0, [r4, #0x5c]          ; 02249190 5c0084e5
	ldr      r1, [r4, #0x8c]          ; 02249194 8c1094e5
	add      r0, r4, #0x30            ; 02249198 300084e2
	bl       Sub_022476FC             ; 0224919C 56f9ffeb
.loc_022491A0:
	ldr      r0, [r4, #0x20]          ; 022491A0 200094e5
	add      r0, r0, #1               ; 022491A4 010080e2
.loc_022491A8:
	str      r0, [r4, #0x24]          ; 022491A8 240084e5
	b        .loc_0224943C            ; 022491AC a20000ea
.loc_022491B0:
	mov      r5, #1                   ; 022491B0 0150a0e3
	mov      r1, r5                   ; 022491B4 0510a0e1
	add      r0, r4, #0x30            ; 022491B8 300084e2
	bl       Sub_02247A14             ; 022491BC 14faffeb
	add      r0, r5, #0xfa0           ; 022491C0 fa0e85e2
	mov      r1, #0x210               ; 022491C4 211ea0e3
	mov      r2, #0x22000000          ; 022491C8 2224a0e3
	bl       ScriptLoad               ; 022491CC 8a4ef9eb
	str      r0, [r4, #0x88]          ; 022491D0 880084e5
	ldr      r1, [r4, #0x40]          ; 022491D4 401094e5
	bl       Sub_0209D3A4             ; 022491D8 7150f9eb
	ldr      r0, [r4, #0x88]          ; 022491DC 880094e5
	mov      r2, r5                   ; 022491E0 0520a0e1
	mov      r1, #2                   ; 022491E4 0210a0e3
	b        .loc_0224933C            ; 022491E8 530000ea
.loc_022491EC:
	ldr      r0, [r4, #0x88]          ; 022491EC 880094e5
	bl       Sub_0209D164             ; 022491F0 db4ff9eb
	cmp      r0, #0                   ; 022491F4 000050e3
	bne      .loc_0224943C            ; 022491F8 8f00001a
	ldr      r0, [r4, #0x40]          ; 022491FC 400094e5
	add      r1, sp, #0xc             ; 02249200 0c108de2
	add      r2, sp, #8               ; 02249204 08208de2
	bl       ObjGetPosition           ; 02249208 21eff8eb
	ldr      r1, [sp, #0xc]           ; 0224920C 0c109de5
	mov      r0, #0xc8                ; 02249210 c800a0e3
	str      r1, [r4, #0x44]          ; 02249214 441084e5
	ldr      r1, [sp, #8]             ; 02249218 08109de5
	str      r1, [r4, #0x48]          ; 0224921C 481084e5
	b        .loc_02249278            ; 02249220 140000ea
.loc_02249224:
	mov      r5, #1                   ; 02249224 0150a0e3
	mov      r0, r5                   ; 02249228 0500a0e1
	bl       Sub_02247444             ; 0224922C 84f8ffeb
	mov      r1, r5                   ; 02249230 0510a0e1
	add      r0, r4, #0x30            ; 02249234 300084e2
	b        .loc_022492A8            ; 02249238 1a0000ea
.loc_0224923C:
	add      r0, r4, #0x30            ; 0224923C 300084e2
	bl       Sub_02247BEC             ; 02249240 69faffeb
	cmp      r0, #1                   ; 02249244 010050e3
	beq      .loc_0224925C            ; 02249248 0300000a
	cmp      r0, #2                   ; 0224924C 020050e3
	ldreq    r0, [pc, #0x1fc]         ; 02249250 fc019f05
	streq    r0, [r4, #0x24]          ; 02249254 24008405
	b        .loc_0224943C            ; 02249258 770000ea
.loc_0224925C:
	mov      r0, #0                   ; 0224925C 0000a0e3
	bl       Sub_02247444             ; 02249260 77f8ffeb
	ldr      r0, [r4, #0x58]          ; 02249264 580094e5
	ldr      r1, [r4, #0x54]          ; 02249268 541094e5
	bl       Memcpy_02247618          ; 0224926C e9f8ffeb
	str      r0, [r4, #0x84]          ; 02249270 840084e5
	mov      r0, #0x190               ; 02249274 190ea0e3
.loc_02249278:
	b        .loc_022491A8            ; 02249278 caffffea
.loc_0224927C:
	ldr      r0, [r4, #0x84]          ; 0224927C 840094e5
	ldr      r1, [r0, #0x24]          ; 02249280 241090e5
	tst      r1, #1                   ; 02249284 010011e3
	beq      .loc_02249294            ; 02249288 0100000a
	ldr      r1, [pc, #0x1c8]         ; 0224928C c8119fe5
	b        .loc_022492B4            ; 02249290 070000ea
.loc_02249294:
	bl       Sub_02249500             ; 02249294 990000eb
	cmp      r0, #0                   ; 02249298 000050e3
	beq      .loc_022492B0            ; 0224929C 0300000a
	add      r0, r4, #0x30            ; 022492A0 300084e2
	mov      r1, #0                   ; 022492A4 0010a0e3
.loc_022492A8:
	bl       Sub_02247A14             ; 022492A8 d9f9ffeb
	b        .loc_022491A0            ; 022492AC bbffffea
.loc_022492B0:
	ldr      r1, [pc, #0x1a8]         ; 022492B0 a8119fe5
.loc_022492B4:
	mov      r0, #0xc8                ; 022492B4 c800a0e3
	str      r1, [r4, #0x80]          ; 022492B8 801084e5
	str      r0, [r4, #0x28]          ; 022492BC 280084e5
	add      r0, r0, #0x640           ; 022492C0 190d80e2
	b        .loc_02249278            ; 022492C4 ebffffea
.loc_022492C8:
	ldr      r0, [r4, #0x84]          ; 022492C8 840094e5
	bl       Sub_02249524             ; 022492CC 940000eb
	mov      r1, r0                   ; 022492D0 0010a0e1
	cmp      r1, #3                   ; 022492D4 030051e3
	beq      .loc_022492EC            ; 022492D8 0300000a
	ldr      r0, [r4, #0x84]          ; 022492DC 840094e5
	bl       Sub_022495EC             ; 022492E0 c10000eb
	ldr      r0, [r4, #0x84]          ; 022492E4 840094e5
	bl       Sub_02249514             ; 022492E8 890000eb
.loc_022492EC:
	ldr      r1, [r4, #0x84]          ; 022492EC 841094e5
	ldm      r1, {r0, r1}             ; 022492F0 030091e8
	bl       Sub_0223ED2C             ; 022492F4 8cd6ffeb
	ldr      r0, [r4, #0x84]          ; 022492F8 840094e5
	ldrsb    r0, [r0, #0x20]          ; 022492FC d002d0e1
	bl       Sub_02246498             ; 02249300 64f4ffeb
	mov      r1, #0x210               ; 02249304 211ea0e3
	mov      r2, #0x22000000          ; 02249308 2224a0e3
	bl       ScriptLoad               ; 0224930C 3a4ef9eb
	str      r0, [r4, #0x88]          ; 02249310 880084e5
	ldr      r2, [r4, #0x54]          ; 02249314 542094e5
	mov      r1, #0                   ; 02249318 0010a0e3
	bl       ScriptTaskSetVar         ; 0224931C 1950f9eb
	ldr      r0, [r4, #0x54]          ; 02249320 540094e5
	lsl      r0, r0, #0x10            ; 02249324 0008a0e1
	asr      r0, r0, #0x10            ; 02249328 4008a0e1
	bl       Thunk_0223ED54           ; 0224932C 88d6ffeb
	ldr      r0, [r4, #0x88]          ; 02249330 880094e5
	mov      r1, #2                   ; 02249334 0210a0e3
	mov      r2, #0x1c                ; 02249338 1c20a0e3
.loc_0224933C:
	bl       ScriptTaskSetVar         ; 0224933C 1150f9eb
	b        .loc_022491A0            ; 02249340 96ffffea
.loc_02249344:
	ldr      r0, [r4, #0x88]          ; 02249344 880094e5
	bl       Sub_0209D164             ; 02249348 854ff9eb
	cmp      r0, #0                   ; 0224934C 000050e3
	bne      .loc_0224943C            ; 02249350 3900001a
	ldr      r1, [r4, #0x54]          ; 02249354 541094e5
	add      r0, r4, #0x30            ; 02249358 300084e2
	bl       Sub_02247914             ; 0224935C 6cf9ffeb
	ldr      r0, [pc, #0xfc]          ; 02249360 fc009fe5
	bl       MsgSetupPack3Slot6       ; 02249364 49f4faeb
	mov      r0, #0xc8                ; 02249368 c800a0e3
	b        .loc_02249278            ; 0224936C c1ffffea
.loc_02249370:
	add      r0, r4, #0x30            ; 02249370 300084e2
	mov      r1, #0                   ; 02249374 0010a0e3
	bl       Sub_02247A14             ; 02249378 a5f9ffeb
	ldr      r0, [pc, #0xe4]          ; 0224937C e4009fe5
	mov      r1, #0x80                ; 02249380 8010a0e3
	ldr      r0, [r0]                 ; 02249384 000090e5
	mov      r2, #4                   ; 02249388 0420a0e3
	bl       HeapAlloc                ; 0224938C ce7cf7eb
	movs     r5, r0                   ; 02249390 0050b0e1
	beq      .loc_0224939C            ; 02249394 0000000a
	bl       AllocCountInc            ; 02249398 5ec3f8eb
.loc_0224939C:
	str      r5, [r4, #0x7c]          ; 0224939C 7c5084e5
	ldr      r0, [r4, #0x80]          ; 022493A0 800094e5
	bl       Format_021064D8          ; 022493A4 4bf4faeb
	ldr      r1, [r4, #0x7c]          ; 022493A8 7c1094e5
	mov      r2, #0x40                ; 022493AC 4020a0e3
	bl       MsgExpandEscapes         ; 022493B0 626df9eb
	ldr      r2, [r4, #0x7c]          ; 022493B4 7c2094e5
	mov      r0, #0                   ; 022493B8 0000a0e3
	mov      r1, r0                   ; 022493BC 0010a0e1
	str      r2, [sp]                 ; 022493C0 00208de5
	mov      r2, #0xe                 ; 022493C4 0e20a0e3
	mov      r3, #0xf                 ; 022493C8 0f30a0e3
	bl       Sub_0209AB84             ; 022493CC ec45f9eb
	b        .loc_022491A0            ; 022493D0 72ffffea
.loc_022493D4:
	bl       MsgWindowIsClosed        ; 022493D4 e345f9eb
	cmp      r0, #0                   ; 022493D8 000050e3
	beq      .loc_0224943C            ; 022493DC 1600000a
	ldr      r5, [r4, #0x7c]          ; 022493E0 7c5094e5
	cmp      r5, #0                   ; 022493E4 000055e3
	beq      .loc_022493F0            ; 022493E8 0000000a
	bl       AllocCountDec            ; 022493EC 4fc3f8eb
.loc_022493F0:
	ldr      r0, [pc, #0x70]          ; 022493F0 70009fe5
	mov      r1, r5                   ; 022493F4 0510a0e1
	ldr      r0, [r0]                 ; 022493F8 000090e5
	bl       HeapFree                 ; 022493FC be7cf7eb
	ldr      r0, [r4, #0x28]          ; 02249400 280094e5
	b        .loc_02249278            ; 02249404 9bffffea
.loc_02249408:
	ldr      r0, [r4, #0x58]          ; 02249408 580094e5
	bl       Sub_0211371C             ; 0224940C c228fbeb
	add      r0, r4, #0x30            ; 02249410 300084e2
	bl       Sub_0224799C             ; 02249414 60f9ffeb
	bl       Sub_02243784             ; 02249418 d9e8ffeb
	add      r0, r4, #0x30            ; 0224941C 300084e2
	bl       Memcpy_02248234          ; 02249420 83fbffeb
	b        .loc_022491A0            ; 02249424 5dffffea
.loc_02249428:
	bl       Sub_02243768             ; 02249428 cee8ffeb
	cmp      r0, #0                   ; 0224942C 000050e3
	beq      .loc_0224943C            ; 02249430 0100000a
	mov      r0, r4                   ; 02249434 0400a0e1
	bl       TaskDelete               ; 02249438 36bff8eb
.loc_0224943C:
	ldr      r0, [r4, #0x58]          ; 0224943C 580094e5
	bl       Sub_02113608             ; 02249440 7028fbeb
	add      sp, sp, #0x10            ; 02249444 10d08de2
	pop      {r4, r5, r6, pc}         ; 02249448 7080bde8
	.word    0x00000191          ; 0224944C
	.word    0x00000709          ; 02249450
	.word    0x00002710          ; 02249454
	.word    0x0000102B          ; 02249458
	.word    0x00001084          ; 0224945C
	.word    0x00001045          ; 02249460
	.word    0x00001044          ; 02249464
	.word    0x02173614          ; 02249468


Sub_0224946C::
; Leaf function (calls nothing)
; arm at 0x0224946C, 0x4C bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224946C 38402de9
	bl       TaskGetCurrent           ; 02249470 32bff8eb
	ldr      r1, [pc, #0x34]          ; 02249474 34109fe5
	mov      r4, r0                   ; 02249478 0040a0e1
	ldr      r0, [r1]                 ; 0224947C 000091e5
	mov      r1, #0x28                ; 02249480 2810a0e3
	mov      r2, #4                   ; 02249484 0420a0e3
	bl       HeapAlloc                ; 02249488 8f7cf7eb
	movs     r5, r0                   ; 0224948C 0050b0e1
	beq      .loc_02249498            ; 02249490 0000000a
	bl       AllocCountInc            ; 02249494 1fc3f8eb
.loc_02249498:
	str      r5, [r4, #0x2c]          ; 02249498 2c5084e5
	ldr      r1, [r4, #0x8c]          ; 0224949C 8c1094e5
	ldr      r0, [pc, #0xc]           ; 022494A0 0c009fe5
	str      r1, [r4, #0x58]          ; 022494A4 581084e5
	bl       MsgSetupPack3Slot6       ; 022494A8 f8f3faeb
	pop      {r3, r4, r5, pc}         ; 022494AC 3880bde8
	.word    0x02173614          ; 022494B0
	.word    0x00001044          ; 022494B4


Sub_022494B8::
; General logic (not yet identified)
; arm at 0x022494B8, 0x48 bytes
; calls: Sub_022474D8
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 022494B8 10402de9
	bl       TaskGetCurrent           ; 022494BC 1fbff8eb
	mov      r4, r0                   ; 022494C0 0040a0e1
	bl       Sub_022474D8             ; 022494C4 03f8ffeb
	ldr      r4, [r4, #0x2c]          ; 022494C8 2c4094e5
	cmp      r4, #0                   ; 022494CC 000054e3
	beq      .loc_022494D8            ; 022494D0 0000000a
	bl       AllocCountDec            ; 022494D4 15c3f8eb
.loc_022494D8:
	ldr      r0, [pc, #0x18]          ; 022494D8 18009fe5
	mov      r1, r4                   ; 022494DC 0410a0e1
	ldr      r0, [r0]                 ; 022494E0 000090e5
	bl       HeapFree                 ; 022494E4 847cf7eb
	ldr      r0, [pc, #0xc]           ; 022494E8 0c009fe5
	mov      r1, #0                   ; 022494EC 0010a0e3
	str      r1, [r0]                 ; 022494F0 001080e5
	pop      {r4, pc}                 ; 022494F4 1080bde8
	.word    0x02173614          ; 022494F8
	.word    0x02263960          ; 022494FC


Sub_02249500::
; Leaf function (calls nothing)
; arm at 0x02249500, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldrh     r0, [r0, #0x6c]          ; 02249500 bc06d0e1
	tst      r0, #8                   ; 02249504 080010e3
	moveq    r0, #1                   ; 02249508 0100a003
	movne    r0, #0                   ; 0224950C 0000a013
	bx       lr                       ; 02249510 1eff2fe1


Sub_02249514::
; Leaf function (calls nothing)
; arm at 0x02249514, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldrh     r1, [r0, #0x6c]          ; 02249514 bc16d0e1
	orr      r1, r1, #8               ; 02249518 081081e3
	strh     r1, [r0, #0x6c]          ; 0224951C bc16c0e1
	bx       lr                       ; 02249520 1eff2fe1


Sub_02249524::
; Leaf function (calls nothing)
; arm at 0x02249524, 0xC8 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02249524 10402de9
	mov      r4, r0                   ; 02249528 0040a0e1
	mov      r0, #0x7c                ; 0224952C 7c00a0e3
	bl       EventFlagClear           ; 02249530 d98ef9eb
	mov      r0, #0x7b                ; 02249534 7b00a0e3
	bl       EventFlagClear           ; 02249538 d78ef9eb
	mov      r0, #0x7a                ; 0224953C 7a00a0e3
	bl       EventFlagClear           ; 02249540 d58ef9eb
	mov      r0, #0x88                ; 02249544 8800a0e3
	bl       EventFlagClear           ; 02249548 d38ef9eb
	mov      r0, #0x64                ; 0224954C 6400a0e3
	bl       RandRange                ; 02249550 27bff8eb
	ldrsb    r1, [r4, #0x3a]          ; 02249554 da13d4e1
	cmp      r1, #0x22                ; 02249558 220051e3
	movlt    r2, #0                   ; 0224955C 0020a0b3
	blt      .loc_02249570            ; 02249560 020000ba
	mov      r2, #1                   ; 02249564 0120a0e3
	cmp      r1, #0x43                ; 02249568 430051e3
	movge    r2, #2                   ; 0224956C 0220a0a3
.loc_02249570:
	ldrsb    r1, [r4, #0x3b]          ; 02249570 db13d4e1
	cmp      r1, #5                   ; 02249574 050051e3
	bne      .loc_0224958C            ; 02249578 0300001a
	mov      r0, #0x88                ; 0224957C 8800a0e3
	bl       EventFlagSet             ; 02249580 b58ef9eb
	mov      r0, #3                   ; 02249584 0300a0e3
	pop      {r4, pc}                 ; 02249588 1080bde8
.loc_0224958C:
	; ptr 0x02261124
	ldr      r1, [pc, #0x50]          ; 0224958C 50109fe5
	add      r3, r2, r2, lsl #1       ; 02249590 823082e0
	ldrsb    r2, [r1, r3]             ; 02249594 d32091e1
	cmp      r0, r2                   ; 02249598 020050e1
	bge      .loc_022495B0            ; 0224959C 030000aa
	mov      r0, #0x7c                ; 022495A0 7c00a0e3
	bl       EventFlagSet             ; 022495A4 ac8ef9eb
	mov      r0, #0                   ; 022495A8 0000a0e3
	pop      {r4, pc}                 ; 022495AC 1080bde8
.loc_022495B0:
	; ptr 0x02261125
	ldr      r1, [pc, #0x30]          ; 022495B0 30109fe5
	ldrsb    r1, [r1, r3]             ; 022495B4 d31091e1
	add      r1, r2, r1               ; 022495B8 011082e0
	cmp      r0, r1                   ; 022495BC 010050e1
	bge      .loc_022495D4            ; 022495C0 030000aa
	mov      r0, #0x7b                ; 022495C4 7b00a0e3
	bl       EventFlagSet             ; 022495C8 a38ef9eb
	mov      r0, #1                   ; 022495CC 0100a0e3
	pop      {r4, pc}                 ; 022495D0 1080bde8
.loc_022495D4:
	mov      r0, #0x7a                ; 022495D4 7a00a0e3
	bl       EventFlagSet             ; 022495D8 9f8ef9eb
	mov      r0, #2                   ; 022495DC 0200a0e3
	pop      {r4, pc}                 ; 022495E0 1080bde8
	.word    0x02261124          ; 022495E4
	.word    0x02261125          ; 022495E8


Sub_022495EC::
; General logic (not yet identified)
; arm at 0x022495EC, 0x40 bytes
; calls: Sub_0224759C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022495EC 08402de9
	cmp      r1, #2                   ; 022495F0 020051e3
	bne      .loc_02249604            ; 022495F4 0200001a
	mov      r1, #5                   ; 022495F8 0510a0e3
	bl       Sub_0224759C             ; 022495FC e6f7ffeb
	pop      {r3, pc}                 ; 02249600 0880bde8
.loc_02249604:
	cmp      r1, #1                   ; 02249604 010051e3
	bne      .loc_02249618            ; 02249608 0200001a
	mov      r1, #3                   ; 0224960C 0310a0e3
	bl       Sub_0224759C             ; 02249610 e1f7ffeb
	pop      {r3, pc}                 ; 02249614 0880bde8
.loc_02249618:
	cmp      r1, #0                   ; 02249618 000051e3
	popne    {r3, pc}                 ; 0224961C 0880bd18
	mov      r1, #1                   ; 02249620 0110a0e3
	bl       Sub_0224759C             ; 02249624 dcf7ffeb
	pop      {r3, pc}                 ; 02249628 0880bde8


Sub_0224962C::
; Leaf function (calls nothing)
; arm at 0x0224962C, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0224962C 10009fe5
	ldr      r0, [r0]                 ; 02249630 000090e5
	cmp      r0, #0                   ; 02249634 000050e3
	moveq    r0, #1                   ; 02249638 0100a003
	movne    r0, #0                   ; 0224963C 0000a013
	bx       lr                       ; 02249640 1eff2fe1
	.word    0x02263960          ; 02249644


Sub_02249648::
; Leaf function (calls nothing)
; arm at 0x02249648, 0x58 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02249648 38402de9
	ldr      r4, [pc, #0x40]          ; 0224964C 40409fe5
	mov      r5, r0                   ; 02249650 0050a0e1
	ldr      r0, [r4]                 ; 02249654 000094e5
	cmp      r0, #0                   ; 02249658 000050e3
	popne    {r3, r4, r5, pc}         ; 0224965C 3880bd18
	; func pointer
	ldr      r0, [pc, #0x30]          ; 02249660 30009fe5
	mov      r1, #0x200               ; 02249664 021ca0e3
	bl       TaskCreate               ; 02249668 6fbef8eb
	; func pointer
	ldr      r1, [pc, #0x28]          ; 0224966C 28109fe5
	mov      r2, #0                   ; 02249670 0020a0e3
	str      r1, [r0, #0x10]          ; 02249674 101080e5
	str      r2, [r0, #0x20]          ; 02249678 202080e5
	sub      r1, r2, #1               ; 0224967C 011042e2
	str      r1, [r0, #0x24]          ; 02249680 241080e5
	str      r2, [r0, #0x1c]          ; 02249684 1c2080e5
	str      r5, [r0, #0x94]          ; 02249688 945080e5
	str      r0, [r4]                 ; 0224968C 000084e5
	pop      {r3, r4, r5, pc}         ; 02249690 3880bde8
	.word    0x02263964          ; 02249694
	; func pointer -> Sub_022496A0
	.word    0x022496A0          ; 02249698
	; func pointer -> Sub_02249C44
	.word    0x02249C44          ; 0224969C


Sub_022496A0::
; Contains a loop
; arm at 0x022496A0, 0x510 bytes
; calls: Sub_02249BB0, Sub_02247170, Sub_02240A94, Sub_02247414, Sub_022464AC, Sub_0224653C, Sub_0224712C, Sub_022476FC ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 022496A0 f0402de9
	sub      sp, sp, #0x24            ; 022496A4 24d04de2
	mov      r4, #1                   ; 022496A8 0140a0e3
	mov      r5, #0                   ; 022496AC 0050a0e3
	bl       TaskGetCurrent           ; 022496B0 a2bef8eb
	mov      r6, r0                   ; 022496B4 0060a0e1
	ldr      r1, [r6, #0x24]          ; 022496B8 241096e5
	mvn      r0, #0                   ; 022496BC 0000e0e3
	cmp      r1, r0                   ; 022496C0 000051e1
	strne    r1, [r6, #0x20]          ; 022496C4 20108615
	strne    r0, [r6, #0x24]          ; 022496C8 24008615
	ldr      r2, [r6, #0x20]          ; 022496CC 202096e5
	cmp      r2, #0x3e8               ; 022496D0 fa0f52e3
	bgt      .loc_02249758            ; 022496D4 1f0000ca
	bge      .loc_02249800            ; 022496D8 480000aa
	ldr      r1, [pc, #0x4a8]         ; 022496DC a8149fe5
	cmp      r2, r1                   ; 022496E0 010052e1
	bgt      .loc_0224971C            ; 022496E4 0c0000ca
	cmp      r2, #0x190               ; 022496E8 190e52e3
	blt      .loc_02249700            ; 022496EC 030000ba
	beq      .loc_02249930            ; 022496F0 8e00000a
	cmp      r2, r1                   ; 022496F4 010052e1
	beq      .loc_02249950            ; 022496F8 9400000a
	b        .loc_02249B7C            ; 022496FC 1e0100ea
.loc_02249700:
	cmp      r2, #0                   ; 02249700 000052e3
	bgt      .loc_02249710            ; 02249704 010000ca
	beq      .loc_022497BC            ; 02249708 2b00000a
	b        .loc_02249B7C            ; 0224970C 1a0100ea
.loc_02249710:
	cmp      r2, #0xc8                ; 02249710 c80052e3
	beq      .loc_022497D4            ; 02249714 2e00000a
	b        .loc_02249B7C            ; 02249718 170100ea
.loc_0224971C:
	cmp      r2, #0x320               ; 0224971C 320e52e3
	bgt      .loc_02249734            ; 02249720 030000ca
	bge      .loc_022499D4            ; 02249724 aa0000aa
	cmp      r2, #0x258               ; 02249728 960f52e3
	beq      .loc_02249998            ; 0224972C 9900000a
	b        .loc_02249B7C            ; 02249730 110100ea
.loc_02249734:
	cmp      r2, r1, lsl #1           ; 02249734 810052e1
	bgt      .loc_02249B7C            ; 02249738 0f0100ca
	add      r0, r1, #0x190           ; 0224973C 190e81e2
	cmp      r2, r0                   ; 02249740 000052e1
	blt      .loc_02249B7C            ; 02249744 0c0100ba
	beq      .loc_02249A40            ; 02249748 bc00000a
	cmp      r2, r1, lsl #1           ; 0224974C 810052e1
	beq      .loc_02249AA4            ; 02249750 d300000a
	b        .loc_02249B7C            ; 02249754 080100ea
.loc_02249758:
	ldr      r5, [pc, #0x430]         ; 02249758 30549fe5
	cmp      r2, r5                   ; 0224975C 050052e1
	bgt      .loc_0224978C            ; 02249760 090000ca
	bge      .loc_02249AC8            ; 02249764 d70000aa
	ldr      r0, [pc, #0x424]         ; 02249768 24049fe5
	cmp      r2, r0                   ; 0224976C 000052e1
	bgt      .loc_0224977C            ; 02249770 010000ca
	beq      .loc_02249854            ; 02249774 3600000a
	b        .loc_02249B7C            ; 02249778 ff0000ea
.loc_0224977C:
	add      r0, r0, #1               ; 0224977C 010080e2
	cmp      r2, r0                   ; 02249780 000052e1
	beq      .loc_022498F8            ; 02249784 5b00000a
	b        .loc_02249B7C            ; 02249788 fb0000ea
.loc_0224978C:
	ldr      r0, [pc, #0x404]         ; 0224978C 04049fe5
	cmp      r2, r0                   ; 02249790 000052e1
	bgt      .loc_022497AC            ; 02249794 040000ca
	bge      .loc_02249B54            ; 02249798 ed0000aa
	add      r0, r5, #1               ; 0224979C 010085e2
	cmp      r2, r0                   ; 022497A0 000052e1
	beq      .loc_02249B20            ; 022497A4 dd00000a
	b        .loc_02249B7C            ; 022497A8 f30000ea
.loc_022497AC:
	add      r0, r0, #1               ; 022497AC 010080e2
	cmp      r2, r0                   ; 022497B0 000052e1
	beq      .loc_02249B5C            ; 022497B4 e800000a
	b        .loc_02249B7C            ; 022497B8 ef0000ea
.loc_022497BC:
	bl       Sub_02249BB0             ; 022497BC fb0000eb
	ldr      r0, [r6, #0x58]          ; 022497C0 580096e5
	mov      r1, #0                   ; 022497C4 0010a0e3
	bl       Sub_02113444             ; 022497C8 1d27fbeb
	mov      r0, #0xc8                ; 022497CC c800a0e3
.loc_022497D0:
	b        .loc_0224984C            ; 022497D0 1d0000ea
.loc_022497D4:
	str      r5, [sp]                 ; 022497D4 00508de5
	str      r5, [sp, #4]             ; 022497D8 04508de5
	ldr      r0, [r6, #0x2c]          ; 022497DC 2c0096e5
	mov      r1, r5                   ; 022497E0 0510a0e1
	mov      r2, #1                   ; 022497E4 0120a0e3
	mov      r3, #0xd                 ; 022497E8 0d30a0e3
	bl       Sub_02247170             ; 022497EC 5ff6ffeb
	mov      r1, r5                   ; 022497F0 0510a0e1
	mov      r0, #7                   ; 022497F4 0700a0e3
	bl       Sub_02240A94             ; 022497F8 a5dcffeb
	b        .loc_02249990            ; 022497FC 630000ea
.loc_02249800:
	ldr      r0, [pc, #0x394]         ; 02249800 94039fe5
	ldr      r7, [r6, #0x58]          ; 02249804 587096e5
	bl       Sub_02247414             ; 02249808 01f7ffeb
	add      r0, r6, #0x7c            ; 0224980C 7c0086e2
	mov      r2, #0xa                 ; 02249810 0a20a0e3
	mov      r1, #0xe                 ; 02249814 0e10a0e3
	str      r0, [sp, #0x18]          ; 02249818 18008de5
	str      r2, [sp, #0x10]          ; 0224981C 10208de5
	strb     r5, [sp, #0x14]          ; 02249820 1450cde5
	strb     r4, [sp, #0x15]          ; 02249824 1540cde5
	strb     r1, [sp, #0x16]          ; 02249828 1610cde5
	ldr      r1, [r7, #0x10]          ; 0224982C 101097e5
	add      r0, sp, #0x10            ; 02249830 10008de2
	str      r1, [sp, #0x1c]          ; 02249834 1c108de5
	ldr      r1, [r6, #0x7c]          ; 02249838 7c1096e5
	strh     r1, [sp, #0x20]          ; 0224983C b012cde1
	bl       Sub_022464AC             ; 02249840 19f3ffeb
.loc_02249844:
	ldr      r0, [r6, #0x20]          ; 02249844 200096e5
	add      r0, r0, #1               ; 02249848 010080e2
.loc_0224984C:
	str      r0, [r6, #0x24]          ; 0224984C 240086e5
	b        .loc_02249B7C            ; 02249850 c90000ea
.loc_02249854:
	bl       Sub_0224653C             ; 02249854 38f3ffeb
	cmp      r0, #0                   ; 02249858 000050e3
	beq      .loc_02249B7C            ; 0224985C c600000a
	ldr      r1, [r6, #0x7c]          ; 02249860 7c1096e5
	mvn      r0, #1                   ; 02249864 0100e0e3
	cmp      r1, r0                   ; 02249868 000051e1
	beq      .loc_02249888            ; 0224986C 0500000a
	add      r0, r0, #1               ; 02249870 010080e2
	cmp      r1, r0                   ; 02249874 000051e1
	ldreq    r0, [pc, #0x318]         ; 02249878 18039f05
	streq    r0, [r6, #0x24]          ; 0224987C 24008605
	bne      .loc_022498A0            ; 02249880 0600001a
	b        .loc_02249B7C            ; 02249884 bc0000ea
.loc_02249888:
	ldr      r1, [pc, #0x310]         ; 02249888 10139fe5
	ldr      r0, [pc, #0x304]         ; 0224988C 04039fe5
	str      r1, [r6, #0x84]          ; 02249890 841086e5
	str      r5, [r6, #0x24]          ; 02249894 245086e5
	str      r0, [r6, #0x28]          ; 02249898 280086e5
	b        .loc_02249B7C            ; 0224989C b60000ea
.loc_022498A0:
	mov      r0, #0x9400              ; 022498A0 250ba0e3
	strh     r0, [r6, #0x30]          ; 022498A4 b003c6e1
	ldr      r0, [r6, #0x7c]          ; 022498A8 7c0096e5
	bl       Sub_0224712C             ; 022498AC 1ef6ffeb
	str      r0, [r6, #0x5c]          ; 022498B0 5c0086e5
	ldr      r1, [r6, #0x94]          ; 022498B4 941096e5
	add      r0, r6, #0x30            ; 022498B8 300086e2
	bl       Sub_022476FC             ; 022498BC 8ef7ffeb
	mov      r1, r4                   ; 022498C0 0410a0e1
	add      r0, r6, #0x30            ; 022498C4 300086e2
	bl       Sub_02247A14             ; 022498C8 51f8ffeb
	add      r0, r4, #0xfa0           ; 022498CC fa0e84e2
	mov      r1, #0x210               ; 022498D0 211ea0e3
	mov      r2, #0x22000000          ; 022498D4 2224a0e3
	bl       ScriptLoad               ; 022498D8 c74cf9eb
	str      r0, [r6, #0x8c]          ; 022498DC 8c0086e5
	ldr      r1, [r6, #0x40]          ; 022498E0 401096e5
	bl       Sub_0209D3A4             ; 022498E4 ae4ef9eb
	mov      r2, r4                   ; 022498E8 0420a0e1
	ldr      r0, [r6, #0x8c]          ; 022498EC 8c0096e5
	mov      r1, #2                   ; 022498F0 0210a0e3
	b        .loc_02249A9C            ; 022498F4 680000ea
.loc_022498F8:
	ldr      r0, [r6, #0x8c]          ; 022498F8 8c0096e5
	bl       Sub_0209D164             ; 022498FC 184ef9eb
	cmp      r0, #0                   ; 02249900 000050e3
	bne      .loc_02249B7C            ; 02249904 9c00001a
	ldr      r0, [r6, #0x40]          ; 02249908 400096e5
	add      r1, sp, #0xc             ; 0224990C 0c108de2
	add      r2, sp, #8               ; 02249910 08208de2
	bl       ObjGetPosition           ; 02249914 5eedf8eb
	ldr      r1, [sp, #0xc]           ; 02249918 0c109de5
	mov      r0, #0x190               ; 0224991C 190ea0e3
	str      r1, [r6, #0x44]          ; 02249920 441086e5
	ldr      r1, [sp, #8]             ; 02249924 08109de5
	str      r1, [r6, #0x48]          ; 02249928 481086e5
	b        .loc_022497D0            ; 0224992C a7ffffea
.loc_02249930:
	mov      r0, r4                   ; 02249930 0400a0e1
	bl       Sub_02247444             ; 02249934 c2f6ffeb
	ldr      r0, [pc, #0x264]         ; 02249938 64029fe5
	bl       Sub_02247414             ; 0224993C b4f6ffeb
	mov      r1, r4                   ; 02249940 0410a0e1
	add      r0, r6, #0x30            ; 02249944 300086e2
	bl       Sub_02247A14             ; 02249948 31f8ffeb
	b        .loc_02249844            ; 0224994C bcffffea
.loc_02249950:
	add      r0, r6, #0x30            ; 02249950 300086e2
	bl       Sub_02247BEC             ; 02249954 a4f8ffeb
	cmp      r0, #1                   ; 02249958 010050e3
	beq      .loc_0224996C            ; 0224995C 0200000a
	cmp      r0, #2                   ; 02249960 020050e3
	beq      .loc_02249988            ; 02249964 0700000a
	b        .loc_02249B7C            ; 02249968 830000ea
.loc_0224996C:
	mov      r1, r5                   ; 0224996C 0510a0e1
	add      r0, r6, #0x30            ; 02249970 300086e2
	bl       Sub_02247A14             ; 02249974 26f8ffeb
	mov      r0, r5                   ; 02249978 0500a0e1
	bl       Sub_02247444             ; 0224997C b0f6ffeb
	mov      r0, #0x258               ; 02249980 960fa0e3
	b        .loc_022497D0            ; 02249984 91ffffea
.loc_02249988:
	add      r0, r6, #0x30            ; 02249988 300086e2
	bl       Sub_0224799C             ; 0224998C 02f8ffeb
.loc_02249990:
	mov      r0, #0x3e8               ; 02249990 fa0fa0e3
	b        .loc_022497D0            ; 02249994 8dffffea
.loc_02249998:
	ldr      r0, [r6, #0x58]          ; 02249998 580096e5
	ldr      r1, [r6, #0x54]          ; 0224999C 541096e5
	bl       Memcpy_02247618          ; 022499A0 1cf7ffeb
	ldr      r1, [r6, #0x7c]          ; 022499A4 7c1096e5
	bl       Sub_02249CB8             ; 022499A8 c20000eb
	cmp      r0, #0                   ; 022499AC 000050e3
	movne    r0, #0x320               ; 022499B0 320ea013
	strne    r0, [r6, #0x24]          ; 022499B4 24008615
	bne      .loc_02249B7C            ; 022499B8 6f00001a
	ldr      r0, [pc, #0x1e4]         ; 022499BC e4019fe5
	mov      r1, #0x190               ; 022499C0 191ea0e3
	str      r0, [r6, #0x84]          ; 022499C4 840086e5
	ldr      r0, [pc, #0x1c0]         ; 022499C8 c0019fe5
	str      r1, [r6, #0x28]          ; 022499CC 281086e5
	b        .loc_022497D0            ; 022499D0 7effffea
.loc_022499D4:
	ldr      r0, [r6, #0x58]          ; 022499D4 580096e5
	ldr      r1, [r6, #0x54]          ; 022499D8 541096e5
	bl       Memcpy_02247618          ; 022499DC 0df7ffeb
	mov      r5, r0                   ; 022499E0 0050a0e1
	ldr      r0, [r6, #0x7c]          ; 022499E4 7c0096e5
	bl       ItemGetRecord            ; 022499E8 bd8bf9eb
	mov      r4, r0                   ; 022499EC 0040a0e1
	ldr      r0, [r4, #0xc]           ; 022499F0 0c0094e5
	ldrsh    r1, [r5, #0xc]           ; 022499F4 fc10d5e1
	ldrsh    r0, [r0, #2]             ; 022499F8 f200d0e1
	bl       Sub_02249D58             ; 022499FC d50000eb
	ldr      r1, [r4, #0xc]           ; 02249A00 0c1094e5
	mov      r4, r0                   ; 02249A04 0040a0e1
	ldrsh    r2, [r1, #2]             ; 02249A08 f220d1e1
	ldm      r5, {r0, r1}             ; 02249A0C 030095e8
	mov      r3, r4                   ; 02249A10 0430a0e1
	bl       Sub_02249E44             ; 02249A14 0a0100eb
	str      r0, [r6, #0x90]          ; 02249A18 900086e5
	cmp      r4, #0                   ; 02249A1C 000054e3
	beq      .loc_02249A30            ; 02249A20 0200000a
	mov      r0, r5                   ; 02249A24 0500a0e1
	mov      r1, #2                   ; 02249A28 0210a0e3
	bl       DigimonAddFriendship     ; 02249A2C ed91f9eb
.loc_02249A30:
	mov      r0, r5                   ; 02249A30 0500a0e1
	mvn      r1, #0                   ; 02249A34 0010e0e3
	bl       Sub_0224759C             ; 02249A38 d7f6ffeb
	b        .loc_02249844            ; 02249A3C 80ffffea
.loc_02249A40:
	add      r0, r1, #0xe10           ; 02249A40 e10e81e2
	mov      r1, #0x210               ; 02249A44 211ea0e3
	mov      r2, #0x22000000          ; 02249A48 2224a0e3
	bl       ScriptLoad               ; 02249A4C 6a4cf9eb
	str      r0, [r6, #0x8c]          ; 02249A50 8c0086e5
	ldr      r2, [r6, #0x54]          ; 02249A54 542096e5
	mov      r1, r5                   ; 02249A58 0510a0e1
	bl       ScriptTaskSetVar         ; 02249A5C 494ef9eb
	ldr      r0, [r6, #0x54]          ; 02249A60 540096e5
	lsl      r0, r0, #0x10            ; 02249A64 0008a0e1
	asr      r0, r0, #0x10            ; 02249A68 4008a0e1
	bl       Thunk_0223ED54           ; 02249A6C b8d4ffeb
	ldr      r0, [r6, #0x8c]          ; 02249A70 8c0096e5
	ldr      r2, [r6, #0x90]          ; 02249A74 902096e5
	mov      r1, #1                   ; 02249A78 0110a0e3
	bl       ScriptTaskSetVar         ; 02249A7C 414ef9eb
	ldr      r0, [r6, #0x8c]          ; 02249A80 8c0096e5
	mov      r2, r5                   ; 02249A84 0520a0e1
	mov      r1, #2                   ; 02249A88 0210a0e3
	bl       ScriptTaskSetVar         ; 02249A8C 3d4ef9eb
	ldr      r0, [r6, #0x8c]          ; 02249A90 8c0096e5
	ldr      r2, [r6, #0x7c]          ; 02249A94 7c2096e5
	mov      r1, #3                   ; 02249A98 0310a0e3
.loc_02249A9C:
	bl       ScriptTaskSetVar         ; 02249A9C 394ef9eb
	b        .loc_02249844            ; 02249AA0 67ffffea
.loc_02249AA4:
	ldr      r0, [r6, #0x8c]          ; 02249AA4 8c0096e5
	bl       Sub_0209D164             ; 02249AA8 ad4df9eb
	cmp      r0, #0                   ; 02249AAC 000050e3
	bne      .loc_02249B7C            ; 02249AB0 3100001a
	ldr      r1, [r6, #0x54]          ; 02249AB4 541096e5
	add      r0, r6, #0x30            ; 02249AB8 300086e2
	bl       Sub_02247914             ; 02249ABC 94f7ffeb
	mov      r0, #0x190               ; 02249AC0 190ea0e3
	b        .loc_022497D0            ; 02249AC4 41ffffea
.loc_02249AC8:
	ldr      r0, [pc, #0xdc]          ; 02249AC8 dc009fe5
	mov      r1, #0x80                ; 02249ACC 8010a0e3
	ldr      r0, [r0]                 ; 02249AD0 000090e5
	mov      r2, #4                   ; 02249AD4 0420a0e3
	bl       HeapAlloc                ; 02249AD8 fb7af7eb
	movs     r4, r0                   ; 02249ADC 0040b0e1
	beq      .loc_02249AE8            ; 02249AE0 0000000a
	bl       AllocCountInc            ; 02249AE4 8bc1f8eb
.loc_02249AE8:
	str      r4, [r6, #0x80]          ; 02249AE8 804086e5
	ldr      r0, [r6, #0x84]          ; 02249AEC 840096e5
	bl       Format_021064D8          ; 02249AF0 78f2faeb
	ldr      r1, [r6, #0x80]          ; 02249AF4 801096e5
	mov      r2, #0x40                ; 02249AF8 4020a0e3
	bl       MsgExpandEscapes         ; 02249AFC 8f6bf9eb
	ldr      r2, [r6, #0x80]          ; 02249B00 802096e5
	mov      r0, #0                   ; 02249B04 0000a0e3
	mov      r1, r0                   ; 02249B08 0010a0e1
	str      r2, [sp]                 ; 02249B0C 00208de5
	mov      r2, #0xe                 ; 02249B10 0e20a0e3
	mov      r3, #0xf                 ; 02249B14 0f30a0e3
	bl       Sub_0209AB84             ; 02249B18 1944f9eb
	b        .loc_02249844            ; 02249B1C 48ffffea
.loc_02249B20:
	bl       MsgWindowIsClosed        ; 02249B20 1044f9eb
	cmp      r0, #0                   ; 02249B24 000050e3
	beq      .loc_02249B7C            ; 02249B28 1300000a
	ldr      r4, [r6, #0x80]          ; 02249B2C 804096e5
	cmp      r4, #0                   ; 02249B30 000054e3
	beq      .loc_02249B3C            ; 02249B34 0000000a
	bl       AllocCountDec            ; 02249B38 7cc1f8eb
.loc_02249B3C:
	ldr      r0, [pc, #0x68]          ; 02249B3C 68009fe5
	mov      r1, r4                   ; 02249B40 0410a0e1
	ldr      r0, [r0]                 ; 02249B44 000090e5
	bl       HeapFree                 ; 02249B48 eb7af7eb
	ldr      r0, [r6, #0x28]          ; 02249B4C 280096e5
	b        .loc_022497D0            ; 02249B50 1effffea
.loc_02249B54:
	bl       Sub_02243784             ; 02249B54 0ae7ffeb
	b        .loc_02249844            ; 02249B58 39ffffea
.loc_02249B5C:
	bl       Sub_02243768             ; 02249B5C 01e7ffeb
	cmp      r0, #0                   ; 02249B60 000050e3
	beq      .loc_02249B7C            ; 02249B64 0400000a
	bl       Sub_022474D8             ; 02249B68 5af6ffeb
	ldr      r0, [r6, #0x58]          ; 02249B6C 580096e5
	bl       Sub_0211371C             ; 02249B70 e926fbeb
	mov      r0, r6                   ; 02249B74 0600a0e1
	bl       TaskDelete               ; 02249B78 66bdf8eb
.loc_02249B7C:
	ldr      r0, [r6, #0x58]          ; 02249B7C 580096e5
	bl       Sub_02113608             ; 02249B80 a026fbeb
	add      sp, sp, #0x24            ; 02249B84 24d08de2
	pop      {r4, r5, r6, r7, pc}     ; 02249B88 f080bde8
	.word    0x00000191          ; 02249B8C
	.word    0x00000708          ; 02249B90
	.word    0x000003E9          ; 02249B94
	.word    0x00002710          ; 02249B98
	.word    0x00001027          ; 02249B9C
	.word    0x0000103D          ; 02249BA0
	.word    0x00001028          ; 02249BA4
	.word    0x0000103E          ; 02249BA8
	.word    0x02173614          ; 02249BAC


Sub_02249BB0::
; Leaf function (calls nothing)
; arm at 0x02249BB0, 0x94 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02249BB0 f8402de9
	bl       TaskGetCurrent           ; 02249BB4 61bdf8eb
	ldr      r1, [pc, #0x80]          ; 02249BB8 80109fe5
	mov      r4, r0                   ; 02249BBC 0040a0e1
	ldr      r0, [r1]                 ; 02249BC0 000091e5
	mov      r1, #0x28                ; 02249BC4 2810a0e3
	mov      r2, #4                   ; 02249BC8 0420a0e3
	bl       HeapAlloc                ; 02249BCC be7af7eb
	movs     r5, r0                   ; 02249BD0 0050b0e1
	beq      .loc_02249BDC            ; 02249BD4 0000000a
	bl       AllocCountInc            ; 02249BD8 4ec1f8eb
.loc_02249BDC:
	str      r5, [r4, #0x2c]          ; 02249BDC 2c5084e5
	ldr      r0, [r4, #0x94]          ; 02249BE0 940094e5
	mov      r6, #1                   ; 02249BE4 0160a0e3
	mov      r5, #0xd                 ; 02249BE8 0d50a0e3
	str      r0, [r4, #0x58]          ; 02249BEC 580084e5
	mvn      r7, #0                   ; 02249BF0 0070e0e3
	mov      r0, r6                   ; 02249BF4 0600a0e1
	mov      r1, r5                   ; 02249BF8 0510a0e1
	str      r7, [r4, #0x7c]          ; 02249BFC 7c7084e5
	bl       Memcpy_020A5950          ; 02249C00 526ff9eb
	str      r0, [r4, #0x88]          ; 02249C04 880084e5
	cmp      r0, r7                   ; 02249C08 070050e1
	bne      .loc_02249C34            ; 02249C0C 0800001a
	bl       MsgAllocSlot             ; 02249C10 6c6ff9eb
	mov      r1, r6                   ; 02249C14 0610a0e1
	mov      r2, r5                   ; 02249C18 0520a0e1
	str      r0, [r4, #0x88]          ; 02249C1C 880084e5
	mov      r3, #0                   ; 02249C20 0030a0e3
	bl       MsgLoadPack              ; 02249C24 8b6ef9eb
	ldr      r0, [r4, #0x1c]          ; 02249C28 1c0094e5
	orr      r0, r0, #1               ; 02249C2C 010080e3
	str      r0, [r4, #0x1c]          ; 02249C30 1c0084e5
.loc_02249C34:
	mov      r0, #0x1040              ; 02249C34 410da0e3
	bl       MsgSetupPack3Slot6       ; 02249C38 14f2faeb
	pop      {r3, r4, r5, r6, r7, pc} ; 02249C3C f880bde8
	.word    0x02173614          ; 02249C40


Sub_02249C44::
; Leaf function (calls nothing)
; arm at 0x02249C44, 0x58 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02249C44 38402de9
	bl       TaskGetCurrent           ; 02249C48 3cbdf8eb
	mov      r4, r0                   ; 02249C4C 0040a0e1
	ldr      r5, [r4, #0x2c]          ; 02249C50 2c5094e5
	cmp      r5, #0                   ; 02249C54 000055e3
	beq      .loc_02249C60            ; 02249C58 0000000a
	bl       AllocCountDec            ; 02249C5C 33c1f8eb
.loc_02249C60:
	ldr      r0, [pc, #0x2c]          ; 02249C60 2c009fe5
	mov      r1, r5                   ; 02249C64 0510a0e1
	ldr      r0, [r0]                 ; 02249C68 000090e5
	bl       HeapFree                 ; 02249C6C a27af7eb
	ldr      r0, [r4, #0x1c]          ; 02249C70 1c0094e5
	tst      r0, #1                   ; 02249C74 010010e3
	beq      .loc_02249C84            ; 02249C78 0100000a
	ldr      r0, [r4, #0x88]          ; 02249C7C 880094e5
	bl       MsgFreeSlot              ; 02249C80 e46ef9eb
.loc_02249C84:
	ldr      r0, [pc, #0xc]           ; 02249C84 0c009fe5
	mov      r1, #0                   ; 02249C88 0010a0e3
	str      r1, [r0]                 ; 02249C8C 001080e5
	pop      {r3, r4, r5, pc}         ; 02249C90 3880bde8
	.word    0x02173614          ; 02249C94
	.word    0x02263964          ; 02249C98


Sub_02249C9C::
; Leaf function (calls nothing)
; arm at 0x02249C9C, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02249C9C 10009fe5
	ldr      r0, [r0]                 ; 02249CA0 000090e5
	cmp      r0, #0                   ; 02249CA4 000050e3
	moveq    r0, #1                   ; 02249CA8 0100a003
	movne    r0, #0                   ; 02249CAC 0000a013
	bx       lr                       ; 02249CB0 1eff2fe1
	.word    0x02263964          ; 02249CB4


Sub_02249CB8::
; General logic (not yet identified)
; arm at 0x02249CB8, 0x34 bytes
; calls: Thunk_022475D4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02249CB8 10402de9
	mov      r4, r0                   ; 02249CBC 0040a0e1
	mov      r0, r1                   ; 02249CC0 0100a0e1
	bl       ItemGetRecord            ; 02249CC4 068bf9eb
	ldr      r0, [r0, #0xc]           ; 02249CC8 0c0090e5
	ldrsh    r0, [r0, #2]             ; 02249CCC f200d0e1
	bl       Memcpy_0210FE40          ; 02249CD0 5a18fbeb
	mov      r0, r4                   ; 02249CD4 0400a0e1
	bl       Thunk_022475D4           ; 02249CD8 3df6ffeb
	cmp      r0, #0                   ; 02249CDC 000050e3
	movgt    r0, #1                   ; 02249CE0 0100a0c3
	movle    r0, #0                   ; 02249CE4 0000a0d3
	pop      {r4, pc}                 ; 02249CE8 1080bde8


Memcpy_02249CEC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02249CEC, 0x6C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02249CEC 08402de9
	; ptr 0x02261130
	ldr      r1, [pc, #0x50]          ; 02249CF0 50109fe5
	mov      r3, #0                   ; 02249CF4 0030a0e3
	ldrb     r1, [r1]                 ; 02249CF8 0010d1e5
	cmp      r1, #0xff                ; 02249CFC ff0051e3
	beq      .loc_02249D40            ; 02249D00 0e00000a
	; ptr 0x02261130
	ldr      r2, [pc, #0x40]          ; 02249D04 40209fe5
.loc_02249D08:
	ldrb     r1, [r2, r3, lsl #1]     ; 02249D08 8310d2e7
	cmp      r0, r1                   ; 02249D0C 010050e1
	bne      .loc_02249D30            ; 02249D10 0600001a
	ldr      r0, [pc, #0x34]          ; 02249D14 34009fe5
	; ptr 0x02261131
	ldr      r1, [pc, #0x34]          ; 02249D18 34109fe5
	ldr      r0, [r0]                 ; 02249D1C 000090e5
	ldrb     r1, [r1, r3, lsl #1]     ; 02249D20 8310d1e7
	ldr      r0, [r0, #0x88]          ; 02249D24 880090e5
	bl       MsgGetString             ; 02249D28 cf6ef9eb
	pop      {r3, pc}                 ; 02249D2C 0880bde8
.loc_02249D30:
	add      r3, r3, #1               ; 02249D30 013083e2
	ldrb     r1, [r2, r3, lsl #1]     ; 02249D34 8310d2e7
	cmp      r1, #0xff                ; 02249D38 ff0051e3
	bne      .loc_02249D08            ; 02249D3C f1ffff1a
.loc_02249D40:
	mov      r0, #0                   ; 02249D40 0000a0e3
	pop      {r3, pc}                 ; 02249D44 0880bde8
	.word    0x02261130          ; 02249D48
	.word    0x02261130          ; 02249D4C
	.word    0x02263964          ; 02249D50
	.word    0x02261131          ; 02249D54


Sub_02249D58::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02249D58, 0xEC bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02249D58 f0412de9
	mov      r4, r0                   ; 02249D5C 0040a0e1
	mov      r0, #0x7a                ; 02249D60 7a00a0e3
	mov      r6, r1                   ; 02249D64 0160a0e1
	mov      r5, #0                   ; 02249D68 0050a0e3
	bl       EventFlagClear           ; 02249D6C ca8cf9eb
	mov      r0, #0x7b                ; 02249D70 7b00a0e3
	bl       EventFlagClear           ; 02249D74 c88cf9eb
	mov      r0, #0x7c                ; 02249D78 7c00a0e3
	bl       EventFlagClear           ; 02249D7C c68cf9eb
	mov      r0, r4                   ; 02249D80 0400a0e1
	bl       Memcpy_0210FE40          ; 02249D84 2d18fbeb
	mov      r4, r0                   ; 02249D88 0040a0e1
	mov      r0, r6                   ; 02249D8C 0600a0e1
	bl       SpeciesGetInfo           ; 02249D90 908af9eb
	mov      r7, r0                   ; 02249D94 0070a0e1
	mov      r6, r5                   ; 02249D98 0560a0e1
	mvn      r8, #0                   ; 02249D9C 0080e0e3
.loc_02249DA0:
	ldr      r0, [r7]                 ; 02249DA0 000097e5
	add      r0, r0, r6, lsl #1       ; 02249DA4 860080e0
	ldrsh    r0, [r0, #0x16]          ; 02249DA8 f601d0e1
	cmp      r0, r8                   ; 02249DAC 080050e1
	beq      .loc_02249DCC            ; 02249DB0 0500000a
	bl       TraitGetRecord           ; 02249DB4 af8af9eb
	ldr      r1, [r0]                 ; 02249DB8 001090e5
	ldrsb    r0, [r1, #2]             ; 02249DBC d200d1e1
	cmp      r0, #0x1f                ; 02249DC0 1f0050e3
	ldrsheq  r0, [r1, #4]             ; 02249DC4 f400d101
	addeq    r5, r5, r0               ; 02249DC8 00508500
.loc_02249DCC:
	add      r6, r6, #1               ; 02249DCC 016086e2
	cmp      r6, #4                   ; 02249DD0 040056e3
	blt      .loc_02249DA0            ; 02249DD4 f1ffffba
	mov      r0, #0x64                ; 02249DD8 6400a0e3
	bl       RandRange                ; 02249DDC 04bdf8eb
	add      r2, r5, r0               ; 02249DE0 002085e0
	cmp      r2, #0x63                ; 02249DE4 630052e3
	movgt    r2, #0x63                ; 02249DE8 6320a0c3
	bgt      .loc_02249DF8            ; 02249DEC 010000ca
	cmp      r2, #0                   ; 02249DF0 000052e3
	movlt    r2, #0                   ; 02249DF4 0020a0b3
.loc_02249DF8:
	ldrsb    r1, [r4, #0x18]          ; 02249DF8 d811d4e1
	cmp      r2, r1                   ; 02249DFC 010052e1
	bge      .loc_02249E14            ; 02249E00 030000aa
	mov      r0, #0x7c                ; 02249E04 7c00a0e3
	bl       EventFlagSet             ; 02249E08 938cf9eb
	mov      r0, #0                   ; 02249E0C 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02249E10 f081bde8
.loc_02249E14:
	ldrsb    r0, [r4, #0x19]          ; 02249E14 d901d4e1
	add      r0, r1, r0               ; 02249E18 000081e0
	cmp      r2, r0                   ; 02249E1C 000052e1
	bge      .loc_02249E34            ; 02249E20 030000aa
	mov      r0, #0x7b                ; 02249E24 7b00a0e3
	bl       EventFlagSet             ; 02249E28 8b8cf9eb
	mov      r0, #1                   ; 02249E2C 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02249E30 f081bde8
.loc_02249E34:
	mov      r0, #0x7a                ; 02249E34 7a00a0e3
	bl       EventFlagSet             ; 02249E38 878cf9eb
	mov      r0, #2                   ; 02249E3C 0200a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02249E40 f081bde8


Sub_02249E44::
; Contains a loop
; arm at 0x02249E44, 0x3E8 bytes
; calls: Memcpy_02249CEC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 02249E44 f8472de9
	sub      sp, sp, #4               ; 02249E48 04d04de2
	mov      sb, r2                   ; 02249E4C 0290a0e1
	mov      r8, r3                   ; 02249E50 0380a0e1
	mvn      r4, #0                   ; 02249E54 0040e0e3
	mov      r5, #0                   ; 02249E58 0050a0e3
	bl       DigimonFindByUid         ; 02249E5C 1290f9eb
	mov      r7, r0                   ; 02249E60 0070a0e1
	ldrsh    r0, [r7, #0xc]           ; 02249E64 fc00d7e1
	bl       SpeciesGetInfo           ; 02249E68 5a8af9eb
	mov      r6, r0                   ; 02249E6C 0060a0e1
	mov      r0, sb                   ; 02249E70 0900a0e1
	bl       Memcpy_0210FE40          ; 02249E74 f117fbeb
	mov      sl, r0                   ; 02249E78 00a0a0e1
	cmp      r8, #2                   ; 02249E7C 020058e3
	ldrsheq  r8, [sl, #0x12]          ; 02249E80 f281da01
	beq      .loc_02249E94            ; 02249E84 0200000a
	cmp      r8, #1                   ; 02249E88 010058e3
	ldrsheq  r8, [sl, #0x10]          ; 02249E8C f081da01
	ldrshne  r8, [sl, #0xe]           ; 02249E90 fe80da11
.loc_02249E94:
	ldrsh    r0, [sl, #0xc]           ; 02249E94 fc00dae1
	ldr      sb, [sl, #0x14]          ; 02249E98 14909ae5
	cmp      r0, #0xf                 ; 02249E9C 0f0050e3
	addls    pc, pc, r0, lsl #2       ; 02249EA0 00f18f90
	b        .loc_0224A1F4            ; 02249EA4 d20000ea
.loc_02249EA8:
	b        .loc_0224A1F4            ; 02249EA8 d10000ea
.loc_02249EAC:
	b        .loc_02249EE8            ; 02249EAC 0d0000ea
.loc_02249EB0:
	b        .loc_02249F54            ; 02249EB0 270000ea
.loc_02249EB4:
	b        .loc_02249FB8            ; 02249EB4 3f0000ea
.loc_02249EB8:
	b        .loc_0224A030            ; 02249EB8 5c0000ea
.loc_02249EBC:
	b        .loc_0224A098            ; 02249EBC 750000ea
.loc_02249EC0:
	b        .loc_0224A100            ; 02249EC0 8e0000ea
.loc_02249EC4:
	b        .loc_0224A154            ; 02249EC4 a20000ea
.loc_02249EC8:
	b        .loc_0224A164            ; 02249EC8 a50000ea
.loc_02249ECC:
	b        .loc_0224A174            ; 02249ECC a80000ea
.loc_02249ED0:
	b        .loc_0224A184            ; 02249ED0 ab0000ea
.loc_02249ED4:
	b        .loc_0224A194            ; 02249ED4 ae0000ea
.loc_02249ED8:
	b        .loc_0224A1A4            ; 02249ED8 b10000ea
.loc_02249EDC:
	b        .loc_0224A1B4            ; 02249EDC b40000ea
.loc_02249EE0:
	b        .loc_0224A1C4            ; 02249EE0 b70000ea
.loc_02249EE4:
	b        .loc_0224A1D4            ; 02249EE4 ba0000ea
.loc_02249EE8:
	str      r5, [sp]                 ; 02249EE8 00508de5
	ldrsh    r1, [r7, #0x2a]          ; 02249EEC fa12d7e1
	cmp      sb, r4                   ; 02249EF0 040059e1
	mov      r0, #6                   ; 02249EF4 0600a0e3
	mov      r3, #4                   ; 02249EF8 0430a0e3
	asr      r2, r1, #0x1f            ; 02249EFC c12fa0e1
	ldreq    sb, [pc, #0x31c]         ; 02249F00 1c939f05
	bl       Sub_020A5168             ; 02249F04 976cf9eb
	ldrsh    r1, [r7, #0x2a]          ; 02249F08 fa12d7e1
	cmp      r1, sb                   ; 02249F0C 090051e1
	bge      .loc_02249F40            ; 02249F10 0a0000aa
	lsl      r0, r8, #0x10            ; 02249F14 0808a0e1
	add      r0, r1, r0, asr #16      ; 02249F18 400881e0
	strh     r0, [r7, #0x2a]          ; 02249F1C ba02c7e1
	ldrsh    r2, [r7, #0x2a]          ; 02249F20 fa22d7e1
	lsl      r0, sb, #0x10            ; 02249F24 0908a0e1
	asr      r1, r0, #0x10            ; 02249F28 4018a0e1
	cmp      r2, r0, asr #16          ; 02249F2C 400852e1
	strhgt   r1, [r7, #0x2a]          ; 02249F30 ba12c7c1
	bgt      .loc_02249F40            ; 02249F34 010000ca
	cmp      r2, #0                   ; 02249F38 000052e3
	strhlt   r5, [r7, #0x2a]          ; 02249F3C ba52c7b1
.loc_02249F40:
	str      r5, [sp]                 ; 02249F40 00508de5
	ldrsh    r1, [r7, #0x2a]          ; 02249F44 fa12d7e1
.loc_02249F48:
	mov      r0, #7                   ; 02249F48 0700a0e3
	mov      r3, #4                   ; 02249F4C 0430a0e3
	b        .loc_0224A024            ; 02249F50 330000ea
.loc_02249F54:
	str      r5, [sp]                 ; 02249F54 00508de5
	ldrsh    r1, [r7, #0x2e]          ; 02249F58 fe12d7e1
	cmp      sb, r4                   ; 02249F5C 040059e1
	mov      r0, #6                   ; 02249F60 0600a0e3
	mov      r3, #4                   ; 02249F64 0430a0e3
	asr      r2, r1, #0x1f            ; 02249F68 c12fa0e1
	ldreq    sb, [pc, #0x2b0]         ; 02249F6C b0929f05
	bl       Sub_020A5168             ; 02249F70 7c6cf9eb
	ldrsh    r1, [r7, #0x2e]          ; 02249F74 fe12d7e1
	cmp      r1, sb                   ; 02249F78 090051e1
	bge      .loc_02249FAC            ; 02249F7C 0a0000aa
	lsl      r0, r8, #0x10            ; 02249F80 0808a0e1
	add      r0, r1, r0, asr #16      ; 02249F84 400881e0
	strh     r0, [r7, #0x2e]          ; 02249F88 be02c7e1
	ldrsh    r2, [r7, #0x2e]          ; 02249F8C fe22d7e1
	lsl      r0, sb, #0x10            ; 02249F90 0908a0e1
	asr      r1, r0, #0x10            ; 02249F94 4018a0e1
	cmp      r2, r0, asr #16          ; 02249F98 400852e1
	strhgt   r1, [r7, #0x2e]          ; 02249F9C be12c7c1
	bgt      .loc_02249FAC            ; 02249FA0 010000ca
	cmp      r2, #0                   ; 02249FA4 000052e3
	strhlt   r5, [r7, #0x2e]          ; 02249FA8 be52c7b1
.loc_02249FAC:
	str      r5, [sp]                 ; 02249FAC 00508de5
	ldrsh    r1, [r7, #0x2e]          ; 02249FB0 fe12d7e1
	b        .loc_02249F48            ; 02249FB4 e3ffffea
.loc_02249FB8:
	str      r5, [sp]                 ; 02249FB8 00508de5
	ldrsh    r1, [r7, #0x30]          ; 02249FBC f013d7e1
	cmp      sb, r4                   ; 02249FC0 040059e1
	mov      r0, #6                   ; 02249FC4 0600a0e3
	mov      r3, #3                   ; 02249FC8 0330a0e3
	asr      r2, r1, #0x1f            ; 02249FCC c12fa0e1
	addeq    sb, r4, #0x3e8           ; 02249FD0 fa9f8402
	bl       Sub_020A5168             ; 02249FD4 636cf9eb
	ldrsh    r1, [r7, #0x30]          ; 02249FD8 f013d7e1
	cmp      r1, sb                   ; 02249FDC 090051e1
	bge      .loc_0224A014            ; 02249FE0 0b0000aa
	lsl      r0, r8, #0x10            ; 02249FE4 0808a0e1
	add      r0, r1, r0, asr #16      ; 02249FE8 400881e0
	strh     r0, [r7, #0x30]          ; 02249FEC b003c7e1
	ldrsh    r2, [r7, #0x30]          ; 02249FF0 f023d7e1
	lsl      r0, sb, #0x10            ; 02249FF4 0908a0e1
	asr      r1, r0, #0x10            ; 02249FF8 4018a0e1
	cmp      r2, r0, asr #16          ; 02249FFC 400852e1
	strhgt   r1, [r7, #0x30]          ; 0224A000 b013c7c1
	bgt      .loc_0224A014            ; 0224A004 020000ca
	cmp      r2, #1                   ; 0224A008 010052e3
	movlt    r0, #1                   ; 0224A00C 0100a0b3
	strhlt   r0, [r7, #0x30]          ; 0224A010 b003c7b1
.loc_0224A014:
	str      r5, [sp]                 ; 0224A014 00508de5
	ldrsh    r1, [r7, #0x30]          ; 0224A018 f013d7e1
.loc_0224A01C:
	mov      r0, #7                   ; 0224A01C 0700a0e3
	mov      r3, #3                   ; 0224A020 0330a0e3
.loc_0224A024:
	asr      r2, r1, #0x1f            ; 0224A024 c12fa0e1
	bl       Sub_020A5168             ; 0224A028 4e6cf9eb
	b        .loc_0224A1F4            ; 0224A02C 700000ea
.loc_0224A030:
	str      r5, [sp]                 ; 0224A030 00508de5
	ldrsh    r1, [r7, #0x32]          ; 0224A034 f213d7e1
	cmp      sb, r4                   ; 0224A038 040059e1
	mov      r0, #6                   ; 0224A03C 0600a0e3
	mov      r3, #3                   ; 0224A040 0330a0e3
	asr      r2, r1, #0x1f            ; 0224A044 c12fa0e1
	addeq    sb, r4, #0x3e8           ; 0224A048 fa9f8402
	bl       Sub_020A5168             ; 0224A04C 456cf9eb
	ldrsh    r1, [r7, #0x32]          ; 0224A050 f213d7e1
	cmp      r1, sb                   ; 0224A054 090051e1
	bge      .loc_0224A08C            ; 0224A058 0b0000aa
	lsl      r0, r8, #0x10            ; 0224A05C 0808a0e1
	add      r0, r1, r0, asr #16      ; 0224A060 400881e0
	strh     r0, [r7, #0x32]          ; 0224A064 b203c7e1
	ldrsh    r2, [r7, #0x32]          ; 0224A068 f223d7e1
	lsl      r0, sb, #0x10            ; 0224A06C 0908a0e1
	asr      r1, r0, #0x10            ; 0224A070 4018a0e1
	cmp      r2, r0, asr #16          ; 0224A074 400852e1
	strhgt   r1, [r7, #0x32]          ; 0224A078 b213c7c1
	bgt      .loc_0224A08C            ; 0224A07C 020000ca
	cmp      r2, #1                   ; 0224A080 010052e3
	movlt    r0, #1                   ; 0224A084 0100a0b3
	strhlt   r0, [r7, #0x32]          ; 0224A088 b203c7b1
.loc_0224A08C:
	str      r5, [sp]                 ; 0224A08C 00508de5
	ldrsh    r1, [r7, #0x32]          ; 0224A090 f213d7e1
	b        .loc_0224A01C            ; 0224A094 e0ffffea
.loc_0224A098:
	str      r5, [sp]                 ; 0224A098 00508de5
	ldrsh    r1, [r7, #0x34]          ; 0224A09C f413d7e1
	cmp      sb, r4                   ; 0224A0A0 040059e1
	mov      r0, #6                   ; 0224A0A4 0600a0e3
	mov      r3, #3                   ; 0224A0A8 0330a0e3
	asr      r2, r1, #0x1f            ; 0224A0AC c12fa0e1
	addeq    sb, r4, #0x3e8           ; 0224A0B0 fa9f8402
	bl       Sub_020A5168             ; 0224A0B4 2b6cf9eb
	ldrsh    r1, [r7, #0x34]          ; 0224A0B8 f413d7e1
	cmp      r1, sb                   ; 0224A0BC 090051e1
	bge      .loc_0224A0F4            ; 0224A0C0 0b0000aa
	lsl      r0, r8, #0x10            ; 0224A0C4 0808a0e1
	add      r0, r1, r0, asr #16      ; 0224A0C8 400881e0
	strh     r0, [r7, #0x34]          ; 0224A0CC b403c7e1
	ldrsh    r2, [r7, #0x34]          ; 0224A0D0 f423d7e1
	lsl      r0, sb, #0x10            ; 0224A0D4 0908a0e1
	asr      r1, r0, #0x10            ; 0224A0D8 4018a0e1
	cmp      r2, r0, asr #16          ; 0224A0DC 400852e1
	strhgt   r1, [r7, #0x34]          ; 0224A0E0 b413c7c1
	bgt      .loc_0224A0F4            ; 0224A0E4 020000ca
	cmp      r2, #1                   ; 0224A0E8 010052e3
	movlt    r0, #1                   ; 0224A0EC 0100a0b3
	strhlt   r0, [r7, #0x34]          ; 0224A0F0 b403c7b1
.loc_0224A0F4:
	str      r5, [sp]                 ; 0224A0F4 00508de5
	ldrsh    r1, [r7, #0x34]          ; 0224A0F8 f413d7e1
	b        .loc_0224A01C            ; 0224A0FC c6ffffea
.loc_0224A100:
	str      r5, [sp]                 ; 0224A100 00508de5
	ldrsb    r1, [r7, #0x3a]          ; 0224A104 da13d7e1
	cmp      sb, r4                   ; 0224A108 040059e1
	mov      r0, #6                   ; 0224A10C 0600a0e3
	mov      r3, #3                   ; 0224A110 0330a0e3
	asr      r2, r1, #0x1f            ; 0224A114 c12fa0e1
	moveq    sb, #0x64                ; 0224A118 6490a003
	bl       Sub_020A5168             ; 0224A11C 116cf9eb
	ldrsb    r0, [r7, #0x3a]          ; 0224A120 da03d7e1
	cmp      r0, sb                   ; 0224A124 090050e1
	bge      .loc_0224A148            ; 0224A128 060000aa
	add      r0, r0, r8               ; 0224A12C 080080e0
	cmp      r0, sb                   ; 0224A130 090050e1
	movgt    r0, sb                   ; 0224A134 0900a0c1
	bgt      .loc_0224A144            ; 0224A138 010000ca
	cmp      r0, #1                   ; 0224A13C 010050e3
	movlt    r0, #1                   ; 0224A140 0100a0b3
.loc_0224A144:
	strb     r0, [r7, #0x3a]          ; 0224A144 3a00c7e5
.loc_0224A148:
	str      r5, [sp]                 ; 0224A148 00508de5
	ldrsb    r1, [r7, #0x3a]          ; 0224A14C da13d7e1
	b        .loc_0224A01C            ; 0224A150 b1ffffea
.loc_0224A154:
	ldr      r0, [r6]                 ; 0224A154 000096e5
	ldrsb    r0, [r0, #3]             ; 0224A158 d300d0e1
	cmp      r0, #0                   ; 0224A15C 000050e3
	b        .loc_0224A1E0            ; 0224A160 1e0000ea
.loc_0224A164:
	ldr      r0, [r6]                 ; 0224A164 000096e5
	ldrsb    r0, [r0, #3]             ; 0224A168 d300d0e1
	cmp      r0, #1                   ; 0224A16C 010050e3
	b        .loc_0224A1E0            ; 0224A170 1a0000ea
.loc_0224A174:
	ldr      r0, [r6]                 ; 0224A174 000096e5
	ldrsb    r0, [r0, #3]             ; 0224A178 d300d0e1
	cmp      r0, #2                   ; 0224A17C 020050e3
	b        .loc_0224A1E0            ; 0224A180 160000ea
.loc_0224A184:
	ldr      r0, [r6]                 ; 0224A184 000096e5
	ldrsb    r0, [r0, #3]             ; 0224A188 d300d0e1
	cmp      r0, #3                   ; 0224A18C 030050e3
	b        .loc_0224A1E0            ; 0224A190 120000ea
.loc_0224A194:
	ldr      r0, [r6]                 ; 0224A194 000096e5
	ldrsb    r0, [r0, #3]             ; 0224A198 d300d0e1
	cmp      r0, #4                   ; 0224A19C 040050e3
	b        .loc_0224A1E0            ; 0224A1A0 0e0000ea
.loc_0224A1A4:
	ldr      r0, [r6]                 ; 0224A1A4 000096e5
	ldrsb    r0, [r0, #3]             ; 0224A1A8 d300d0e1
	cmp      r0, #5                   ; 0224A1AC 050050e3
	b        .loc_0224A1E0            ; 0224A1B0 0a0000ea
.loc_0224A1B4:
	ldr      r0, [r6]                 ; 0224A1B4 000096e5
	ldrsb    r0, [r0, #3]             ; 0224A1B8 d300d0e1
	cmp      r0, #6                   ; 0224A1BC 060050e3
	b        .loc_0224A1E0            ; 0224A1C0 060000ea
.loc_0224A1C4:
	ldr      r0, [r6]                 ; 0224A1C4 000096e5
	ldrsb    r0, [r0, #3]             ; 0224A1C8 d300d0e1
	cmp      r0, #7                   ; 0224A1CC 070050e3
	b        .loc_0224A1E0            ; 0224A1D0 020000ea
.loc_0224A1D4:
	ldr      r0, [r6]                 ; 0224A1D4 000096e5
	ldrsb    r0, [r0, #3]             ; 0224A1D8 d300d0e1
	cmp      r0, #8                   ; 0224A1DC 080050e3
.loc_0224A1E0:
	ldrh     r1, [r7, #0x44]          ; 0224A1E0 b414d7e1
	lsleq    r8, r8, #1               ; 0224A1E4 8880a001
	lsl      r0, r8, #0x10            ; 0224A1E8 0808a0e1
	add      r0, r1, r0, lsr #16      ; 0224A1EC 200881e0
	strh     r0, [r7, #0x44]          ; 0224A1F0 b404c7e1
.loc_0224A1F4:
	ldrsh    r0, [sl, #0xc]           ; 0224A1F4 fc00dae1
	bl       Memcpy_02249CEC          ; 0224A1F8 bbfeffeb
	mov      r1, r0                   ; 0224A1FC 0010a0e1
	mov      r0, #5                   ; 0224A200 0500a0e3
	bl       MsgNameSlotSet           ; 0224A204 cc6bf9eb
	ldrh     r1, [r7, #0x44]          ; 0224A208 b414d7e1
	ldr      r0, [pc, #0x14]          ; 0224A20C 14009fe5
	cmp      r1, r0                   ; 0224A210 000051e1
	strhhi   r0, [r7, #0x44]          ; 0224A214 b404c781
	mov      r0, r8                   ; 0224A218 0800a0e1
	add      sp, sp, #4               ; 0224A21C 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0224A220 f887bde8
	.word    0x0000270F          ; 0224A224
	.word    0x00007530          ; 0224A228


Sub_0224A22C::
; General logic (not yet identified)
; arm at 0x0224A22C, 0x34 bytes
; calls: Sub_0224A260
; called from 0 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 0224A22C 00402de9
	sub      sp, sp, #0xc             ; 0224A230 0cd04de2
	mov      r1, #0                   ; 0224A234 0010a0e3
	str      r0, [sp, #4]             ; 0224A238 04008de5
	add      r0, sp, #0               ; 0224A23C 00008de2
	str      r1, [sp]                 ; 0224A240 00108de5
	strb     r1, [sp, #8]             ; 0224A244 0810cde5
	strb     r1, [sp, #9]             ; 0224A248 0910cde5
	strb     r1, [sp, #0xa]           ; 0224A24C 0a10cde5
	strb     r1, [sp, #0xb]           ; 0224A250 0b10cde5
	bl       Sub_0224A260             ; 0224A254 010000eb
	add      sp, sp, #0xc             ; 0224A258 0cd08de2
	ldm      sp!, {pc}                ; 0224A25C 0080bde8


Sub_0224A260::
; Leaf function (calls nothing)
; arm at 0x0224A260, 0x98 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224A260 38402de9
	ldr      r1, [pc, #0x80]          ; 0224A264 80109fe5
	mov      r5, r0                   ; 0224A268 0050a0e1
	ldr      r0, [r1, #4]             ; 0224A26C 040091e5
	cmp      r0, #0                   ; 0224A270 000050e3
	popne    {r3, r4, r5, pc}         ; 0224A274 3880bd18
	; func pointer
	ldr      r0, [pc, #0x70]          ; 0224A278 70009fe5
	mov      r1, #0x200               ; 0224A27C 021ca0e3
	bl       TaskCreate               ; 0224A280 69bbf8eb
	mov      r4, r0                   ; 0224A284 0040a0e1
	; func pointer
	ldr      r1, [pc, #0x64]          ; 0224A288 64109fe5
	mov      r0, #0                   ; 0224A28C 0000a0e3
	str      r1, [r4, #0x10]          ; 0224A290 101084e5
	str      r0, [r4, #0x20]          ; 0224A294 200084e5
	sub      r1, r0, #1               ; 0224A298 011040e2
	str      r1, [r4, #0x24]          ; 0224A29C 241084e5
	ldr      r1, [r5]                 ; 0224A2A0 001095e5
	str      r1, [r4, #0x1c]          ; 0224A2A4 1c1084e5
	ldr      r2, [r5, #4]             ; 0224A2A8 042095e5
	str      r2, [r4, #0x60]          ; 0224A2AC 602084e5
	ldrb     r1, [r5, #8]             ; 0224A2B0 0810d5e5
	cmp      r2, #0                   ; 0224A2B4 000052e3
	strb     r1, [r4, #0x64]          ; 0224A2B8 6410c4e5
	ldrb     r1, [r5, #9]             ; 0224A2BC 0910d5e5
	strb     r1, [r4, #0x65]          ; 0224A2C0 6510c4e5
	ldrb     r1, [r5, #0xa]           ; 0224A2C4 0a10d5e5
	strb     r1, [r4, #0x66]          ; 0224A2C8 6610c4e5
	ldrb     r1, [r5, #0xb]           ; 0224A2CC 0b10d5e5
	strb     r1, [r4, #0x67]          ; 0224A2D0 6710c4e5
	bne      .loc_0224A2E0            ; 0224A2D4 0100001a
	bl       SaveDigimonGet           ; 0224A2D8 e18ef9eb
	str      r0, [r4, #0x60]          ; 0224A2DC 600084e5
.loc_0224A2E0:
	ldr      r0, [pc, #4]             ; 0224A2E0 04009fe5
	str      r4, [r0, #4]             ; 0224A2E4 044080e5
	pop      {r3, r4, r5, pc}         ; 0224A2E8 3880bde8
	.word    0x02263968          ; 0224A2EC
	; func pointer -> Sub_0224A2F8
	.word    0x0224A2F8          ; 0224A2F0
	; func pointer -> Sub_0224A8A0
	.word    0x0224A8A0          ; 0224A2F4


Sub_0224A2F8::
; General logic (not yet identified)
; arm at 0x0224A2F8, 0x264 bytes
; calls: Sub_0224A630, Sub_0224A55C, Sub_0224A588, Sub_0224B288, Sub_0224AFF8, Sub_0224A9FC, Sub_0224AE90, Sub_0224B310
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224A2F8 38402de9
	bl       TaskGetCurrent           ; 0224A2FC 8fbbf8eb
	mov      r4, r0                   ; 0224A300 0040a0e1
	ldr      r1, [r4, #0x24]          ; 0224A304 241094e5
	mvn      r0, #0                   ; 0224A308 0000e0e3
	cmp      r1, r0                   ; 0224A30C 000051e1
	strne    r1, [r4, #0x20]          ; 0224A310 20108415
	strne    r0, [r4, #0x24]          ; 0224A314 24008415
	ldr      r1, [r4, #0x20]          ; 0224A318 201094e5
	cmp      r1, #0xc8                ; 0224A31C c80051e3
	bgt      .loc_0224A348            ; 0224A320 080000ca
	bge      .loc_0224A484            ; 0224A324 560000aa
	cmp      r1, #1                   ; 0224A328 010051e3
	popgt    {r3, r4, r5, pc}         ; 0224A32C 3880bdc8
	cmp      r1, #0                   ; 0224A330 000051e3
	poplt    {r3, r4, r5, pc}         ; 0224A334 3880bdb8
	beq      .loc_0224A394            ; 0224A338 1500000a
	cmp      r1, #1                   ; 0224A33C 010051e3
	beq      .loc_0224A3E0            ; 0224A340 2600000a
	pop      {r3, r4, r5, pc}         ; 0224A344 3880bde8
.loc_0224A348:
	ldr      r5, [pc, #0x208]         ; 0224A348 08529fe5
	cmp      r1, r5                   ; 0224A34C 050051e1
	bgt      .loc_0224A35C            ; 0224A350 010000ca
	beq      .loc_0224A498            ; 0224A354 4f00000a
	pop      {r3, r4, r5, pc}         ; 0224A358 3880bde8
.loc_0224A35C:
	add      r0, r5, #3               ; 0224A35C 030085e2
	cmp      r1, r0                   ; 0224A360 000051e1
	popgt    {r3, r4, r5, pc}         ; 0224A364 3880bdc8
	add      r0, r5, #1               ; 0224A368 010085e2
	cmp      r1, r0                   ; 0224A36C 000051e1
	poplt    {r3, r4, r5, pc}         ; 0224A370 3880bdb8
	beq      .loc_0224A4D0            ; 0224A374 5500000a
	add      r0, r5, #2               ; 0224A378 020085e2
	cmp      r1, r0                   ; 0224A37C 000051e1
	beq      .loc_0224A510            ; 0224A380 6200000a
	add      r0, r5, #3               ; 0224A384 030085e2
	cmp      r1, r0                   ; 0224A388 000051e1
	beq      .loc_0224A52C            ; 0224A38C 6600000a
	pop      {r3, r4, r5, pc}         ; 0224A390 3880bde8
.loc_0224A394:
	bl       Sub_0224A630             ; 0224A394 a50000eb
	ldr      r0, [r4, #0x1c]          ; 0224A398 1c0094e5
	tst      r0, #1                   ; 0224A39C 010010e3
	beq      .loc_0224A3BC            ; 0224A3A0 0500000a
	mov      r0, r4                   ; 0224A3A4 0400a0e1
	mov      r1, #1                   ; 0224A3A8 0110a0e3
	mov      r2, #2                   ; 0224A3AC 0220a0e3
	mov      r3, #0x28                ; 0224A3B0 2830a0e3
	bl       Sub_0224A55C             ; 0224A3B4 680000eb
	b        .loc_0224A3D0            ; 0224A3B8 040000ea
.loc_0224A3BC:
	mov      r1, #0                   ; 0224A3BC 0010a0e3
	mov      r2, r1                   ; 0224A3C0 0120a0e1
	mov      r0, #3                   ; 0224A3C4 0300a0e3
	mov      r3, #0xa                 ; 0224A3C8 0a30a0e3
	bl       ScreenEffectStart        ; 0224A3CC 06bdf8eb
.loc_0224A3D0:
	ldr      r0, [r4, #0x20]          ; 0224A3D0 200094e5
	add      r0, r0, #1               ; 0224A3D4 010080e2
	str      r0, [r4, #0x24]          ; 0224A3D8 240084e5
	pop      {r3, r4, r5, pc}         ; 0224A3DC 3880bde8
.loc_0224A3E0:
	ldr      r0, [r4, #0x1c]          ; 0224A3E0 1c0094e5
	tst      r0, #1                   ; 0224A3E4 010010e3
	beq      .loc_0224A438            ; 0224A3E8 1200000a
	mov      r0, r4                   ; 0224A3EC 0400a0e1
	bl       Sub_0224A588             ; 0224A3F0 640000eb
	cmp      r0, #0                   ; 0224A3F4 000050e3
	popeq    {r3, r4, r5, pc}         ; 0224A3F8 3880bd08
	ldrb     r0, [r4, #0x64]          ; 0224A3FC 6400d4e5
	ldrb     r1, [r4, #0x65]          ; 0224A400 6510d4e5
	bl       Sub_0224B288             ; 0224A404 9f0300eb
	ldrsb    r2, [r4, #0x66]          ; 0224A408 d626d4e1
	ldr      r0, [r4, #0x60]          ; 0224A40C 600094e5
	add      r1, r4, #0x2c            ; 0224A410 2c1084e2
	bl       Sub_0224AFF8             ; 0224A414 f70200eb
	mov      r0, r4                   ; 0224A418 0400a0e1
	bl       Sub_0224A9FC             ; 0224A41C 760100eb
	mov      r0, r4                   ; 0224A420 0400a0e1
	mov      r1, #0                   ; 0224A424 0010a0e3
	bl       Sub_0224AE90             ; 0224A428 980200eb
	mov      r0, #0xc8                ; 0224A42C c800a0e3
	str      r0, [r4, #0x24]          ; 0224A430 240084e5
	pop      {r3, r4, r5, pc}         ; 0224A434 3880bde8
.loc_0224A438:
	mov      r0, #3                   ; 0224A438 0300a0e3
	bl       ScreenEffectIsIdle       ; 0224A43C 37bdf8eb
	cmp      r0, #0                   ; 0224A440 000050e3
	popeq    {r3, r4, r5, pc}         ; 0224A444 3880bd08
	ldrb     r0, [r4, #0x64]          ; 0224A448 6400d4e5
	ldrb     r1, [r4, #0x65]          ; 0224A44C 6510d4e5
	bl       Sub_0224B288             ; 0224A450 8c0300eb
	ldrsb    r2, [r4, #0x66]          ; 0224A454 d626d4e1
	ldr      r0, [r4, #0x60]          ; 0224A458 600094e5
	add      r1, r4, #0x2c            ; 0224A45C 2c1084e2
	bl       Sub_0224AFF8             ; 0224A460 e40200eb
	mov      r0, r4                   ; 0224A464 0400a0e1
	bl       Sub_0224A9FC             ; 0224A468 630100eb
	mov      r0, r4                   ; 0224A46C 0400a0e1
	mov      r1, #0                   ; 0224A470 0010a0e3
	bl       Sub_0224AE90             ; 0224A474 850200eb
	mov      r0, #0xc8                ; 0224A478 c800a0e3
	str      r0, [r4, #0x24]          ; 0224A47C 240084e5
	pop      {r3, r4, r5, pc}         ; 0224A480 3880bde8
.loc_0224A484:
	ldr      r0, [r4, #0x90]          ; 0224A484 900094e5
	cmp      r0, #0                   ; 0224A488 000050e3
	ldreq    r0, [pc, #0xc4]          ; 0224A48C c4009f05
	streq    r0, [r4, #0x24]          ; 0224A490 24008405
	pop      {r3, r4, r5, pc}         ; 0224A494 3880bde8
.loc_0224A498:
	ldr      r0, [r4, #0x6c]          ; 0224A498 6c0094e5
	bl       Sub_0209889C             ; 0224A49C fe38f9eb
	ldr      r0, [r4, #0x1c]          ; 0224A4A0 1c0094e5
	tst      r0, #1                   ; 0224A4A4 010010e3
	bne      .loc_0224A4C0            ; 0224A4A8 0400001a
	mov      r0, #3                   ; 0224A4AC 0300a0e3
	mov      r1, #1                   ; 0224A4B0 0110a0e3
	mov      r2, #0                   ; 0224A4B4 0020a0e3
	mov      r3, #0xa                 ; 0224A4B8 0a30a0e3
	bl       ScreenEffectStart        ; 0224A4BC cabcf8eb
.loc_0224A4C0:
	ldr      r0, [r4, #0x20]          ; 0224A4C0 200094e5
	add      r0, r0, #1               ; 0224A4C4 010080e2
	str      r0, [r4, #0x24]          ; 0224A4C8 240084e5
	pop      {r3, r4, r5, pc}         ; 0224A4CC 3880bde8
.loc_0224A4D0:
	mov      r0, #3                   ; 0224A4D0 0300a0e3
	bl       ScreenEffectIsIdle       ; 0224A4D4 11bdf8eb
	cmp      r0, #0                   ; 0224A4D8 000050e3
	popeq    {r3, r4, r5, pc}         ; 0224A4DC 3880bd08
	add      r0, r4, #0x2c            ; 0224A4E0 2c0084e2
	bl       Sub_0224B310             ; 0224A4E4 890300eb
	ldr      r0, [r4, #0x1c]          ; 0224A4E8 1c0094e5
	tst      r0, #1                   ; 0224A4EC 010010e3
	addne    r0, r5, #2               ; 0224A4F0 02008512
	strne    r0, [r4, #0x24]          ; 0224A4F4 24008415
	popne    {r3, r4, r5, pc}         ; 0224A4F8 3880bd18
	mov      r0, #0                   ; 0224A4FC 0000a0e3
	bl       FieldMapRemove           ; 0224A500 1d82f9eb
	add      r0, r5, #3               ; 0224A504 030085e2
	str      r0, [r4, #0x24]          ; 0224A508 240084e5
	pop      {r3, r4, r5, pc}         ; 0224A50C 3880bde8
.loc_0224A510:
	ldr      r0, [r4, #0x6c]          ; 0224A510 6c0094e5
	bl       Sub_020988B4             ; 0224A514 e638f9eb
	cmp      r0, #0                   ; 0224A518 000050e3
	popeq    {r3, r4, r5, pc}         ; 0224A51C 3880bd08
	mov      r0, r4                   ; 0224A520 0400a0e1
	bl       TaskDelete               ; 0224A524 fbbaf8eb
	pop      {r3, r4, r5, pc}         ; 0224A528 3880bde8
.loc_0224A52C:
	ldr      r0, [r4, #0x6c]          ; 0224A52C 6c0094e5
	bl       Sub_020988B4             ; 0224A530 df38f9eb
	cmp      r0, #0                   ; 0224A534 000050e3
	popeq    {r3, r4, r5, pc}         ; 0224A538 3880bd08
	mov      r0, #0                   ; 0224A53C 0000a0e3
	bl       FieldMapIsRemoved        ; 0224A540 4882f9eb
	cmp      r0, #0                   ; 0224A544 000050e3
	popeq    {r3, r4, r5, pc}         ; 0224A548 3880bd08
	mov      r0, r4                   ; 0224A54C 0400a0e1
	bl       TaskDelete               ; 0224A550 f0baf8eb
	pop      {r3, r4, r5, pc}         ; 0224A554 3880bde8
	.word    0x00002710          ; 0224A558


Sub_0224A55C::
; Leaf function (calls nothing)
; arm at 0x0224A55C, 0x2C bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0224A55C 08402de9
	mov      ip, r0                   ; 0224A560 00c0a0e1
	strh     r2, [ip, #0x8e]          ; 0224A564 be28cce1
	ldrsh    r2, [ip, #0x8a]          ; 0224A568 fa28dce1
	strh     r1, [ip, #0x86]          ; 0224A56C b618cce1
	mov      r0, #0                   ; 0224A570 0000a0e3
	mov      r1, #1                   ; 0224A574 0110a0e3
	strh     r0, [ip, #0x88]          ; 0224A578 b808cce1
	strh     r3, [ip, #0x8c]          ; 0224A57C bc38cce1
	bl       Sub_0207FE74             ; 0224A580 3bd6f8eb
	pop      {r3, pc}                 ; 0224A584 0880bde8


Sub_0224A588::
; Leaf function (calls nothing)
; arm at 0x0224A588, 0xA8 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0224A588 70402de9
	mov      r4, r0                   ; 0224A58C 0040a0e1
	ldrsh    r0, [r4, #0x88]          ; 0224A590 f808d4e1
	cmp      r0, #1                   ; 0224A594 010050e3
	bge      .loc_0224A5F8            ; 0224A598 160000aa
	ldrsh    r0, [r4, #0x8a]          ; 0224A59C fa08d4e1
	ldrsh    r2, [r4, #0x8e]          ; 0224A5A0 fe28d4e1
	ldrsh    r3, [r4, #0x86]          ; 0224A5A4 f638d4e1
	ldrsh    r1, [r4, #0x8c]          ; 0224A5A8 fc18d4e1
	add      r0, r0, r2               ; 0224A5AC 020080e0
	strh     r0, [r4, #0x8a]          ; 0224A5B0 ba08c4e1
	ldrsh    r0, [r4, #0x8a]          ; 0224A5B4 fa08d4e1
	strh     r3, [r4, #0x88]          ; 0224A5B8 b838c4e1
	cmp      r0, r1                   ; 0224A5BC 010050e1
	bge      .loc_0224A5DC            ; 0224A5C0 050000aa
	add      r0, r0, r2               ; 0224A5C4 020080e0
	strh     r0, [r4, #0x8a]          ; 0224A5C8 ba08c4e1
	ldrsh    r0, [r4, #0x8a]          ; 0224A5CC fa08d4e1
	cmp      r0, r1                   ; 0224A5D0 010050e1
	strhge   r1, [r4, #0x8a]          ; 0224A5D4 ba18c4a1
	b        .loc_0224A600            ; 0224A5D8 080000ea
.loc_0224A5DC:
	ble      .loc_0224A600            ; 0224A5DC 070000da
	sub      r0, r0, r2               ; 0224A5E0 020040e0
	strh     r0, [r4, #0x8a]          ; 0224A5E4 ba08c4e1
	ldrsh    r0, [r4, #0x8a]          ; 0224A5E8 fa08d4e1
	cmp      r0, r1                   ; 0224A5EC 010050e1
	strhle   r1, [r4, #0x8a]          ; 0224A5F0 ba18c4d1
	b        .loc_0224A600            ; 0224A5F4 010000ea
.loc_0224A5F8:
	sub      r0, r0, #1               ; 0224A5F8 010040e2
	strh     r0, [r4, #0x88]          ; 0224A5FC b808c4e1
.loc_0224A600:
	ldrsh    r2, [r4, #0x8a]          ; 0224A600 fa28d4e1
	mov      r5, #0                   ; 0224A604 0050a0e3
	mov      r6, #1                   ; 0224A608 0160a0e3
	mov      r0, r5                   ; 0224A60C 0500a0e1
	mov      r1, r6                   ; 0224A610 0610a0e1
	bl       Sub_0207FE74             ; 0224A614 16d6f8eb
	ldrsh    r1, [r4, #0x8a]          ; 0224A618 fa18d4e1
	ldrsh    r0, [r4, #0x8c]          ; 0224A61C fc08d4e1
	cmp      r1, r0                   ; 0224A620 000051e1
	movne    r6, r5                   ; 0224A624 0560a011
	mov      r0, r6                   ; 0224A628 0600a0e1
	pop      {r4, r5, r6, pc}         ; 0224A62C 7080bde8


Sub_0224A630::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224A630, 0x270 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0224A630 f8402de9
	sub      sp, sp, #0x60            ; 0224A634 60d04de2
	mov      r6, #0                   ; 0224A638 0060a0e3
	bl       TaskGetCurrent           ; 0224A63C bfbaf8eb
	mov      r7, r0                   ; 0224A640 0070a0e1
	ldr      r0, [r7, #0x1c]          ; 0224A644 1c0097e5
	tst      r0, #1                   ; 0224A648 010010e3
	bne      .loc_0224A6E8            ; 0224A64C 2500001a
	mov      r4, #0xd                 ; 0224A650 0d40a0e3
	mov      r0, r4                   ; 0224A654 0400a0e1
	bl       ModeChange               ; 0224A658 2be5f8eb
	mov      r0, r6                   ; 0224A65C 0600a0e1
	mov      r2, r6                   ; 0224A660 0620a0e1
	mov      r3, r6                   ; 0224A664 0630a0e1
	add      r1, r4, #0xf8            ; 0224A668 f81084e2
	bl       CacheMpu_020AACFC        ; 0224A66C a281f9eb
	mov      r0, #0x60                ; 0224A670 6000a0e3
	bl       ImageLoad                ; 0224A674 abf6f8eb
	mov      r5, #0x62                ; 0224A678 6250a0e3
	mov      r0, r5                   ; 0224A67C 0500a0e1
	bl       ImageLoad                ; 0224A680 a8f6f8eb
	str      r6, [sp]                 ; 0224A684 00608de5
	str      r6, [sp, #4]             ; 0224A688 04608de5
	mov      r4, #1                   ; 0224A68C 0140a0e3
	str      r6, [sp, #8]             ; 0224A690 08608de5
	mov      r0, r6                   ; 0224A694 0600a0e1
	mov      r1, r6                   ; 0224A698 0610a0e1
	mov      r2, r5                   ; 0224A69C 0520a0e1
	mov      r3, r4                   ; 0224A6A0 0430a0e1
	bl       Sub_02087A48             ; 0224A6A4 e7f4f8eb
	str      r6, [sp]                 ; 0224A6A8 00608de5
	str      r6, [sp, #4]             ; 0224A6AC 04608de5
	mov      r0, r4                   ; 0224A6B0 0400a0e1
	mov      r3, r4                   ; 0224A6B4 0430a0e1
	mov      r4, #3                   ; 0224A6B8 0340a0e3
	mov      r2, r5                   ; 0224A6BC 0520a0e1
	mov      r1, r4                   ; 0224A6C0 0410a0e1
	str      r6, [sp, #8]             ; 0224A6C4 08608de5
	bl       Sub_02087A48             ; 0224A6C8 def4f8eb
	mov      r0, r6                   ; 0224A6CC 0600a0e1
	mov      r1, r4                   ; 0224A6D0 0410a0e1
	mov      r3, r4                   ; 0224A6D4 0430a0e1
	mov      r2, #2                   ; 0224A6D8 0220a0e3
	str      r4, [sp]                 ; 0224A6DC 00408de5
	bl       Sub_0207FDB8             ; 0224A6E0 b4d5f8eb
	b        .loc_0224A750            ; 0224A6E4 190000ea
.loc_0224A6E8:
	mov      r4, #0x12                ; 0224A6E8 1240a0e3
	mov      r0, r4                   ; 0224A6EC 0400a0e1
	bl       ImageLoad                ; 0224A6F0 8cf6f8eb
	mov      r0, #0x60                ; 0224A6F4 6000a0e3
	bl       ImageLoad                ; 0224A6F8 8af6f8eb
	strh     r6, [r7, #0x8a]          ; 0224A6FC ba68c7e1
	mov      r1, #3                   ; 0224A700 0310a0e3
	strh     r6, [r7, #0x8c]          ; 0224A704 bc68c7e1
	mov      r0, r6                   ; 0224A708 0600a0e1
	mov      r2, #2                   ; 0224A70C 0220a0e3
	mov      r3, r1                   ; 0224A710 0130a0e1
	str      r1, [sp]                 ; 0224A714 00108de5
	bl       Sub_0207FDB8             ; 0224A718 a6d5f8eb
	mov      r0, r6                   ; 0224A71C 0600a0e1
	bl       Sub_02080EAC             ; 0224A720 e1d9f8eb
	strh     r0, [r7, #0x9c]          ; 0224A724 bc09c7e1
	ldrb     r3, [r7, #0x64]          ; 0224A728 6430d7e5
	mov      r2, r4                   ; 0224A72C 0420a0e1
	mov      r0, r6                   ; 0224A730 0600a0e1
	add      r3, r3, #2               ; 0224A734 023083e2
	and      r3, r3, #0xff            ; 0224A738 ff3003e2
	stm      sp, {r3, r6}             ; 0224A73C 48008de8
	mov      r1, r6                   ; 0224A740 0610a0e1
	mov      r3, #1                   ; 0224A744 0130a0e3
	str      r6, [sp, #8]             ; 0224A748 08608de5
	bl       Sub_02087A48             ; 0224A74C bdf4f8eb
.loc_0224A750:
	mov      r0, #3                   ; 0224A750 0300a0e3
	bl       ResourceRefAcquire       ; 0224A754 74f9f8eb
	mov      r5, #0                   ; 0224A758 0050a0e3
	mov      r0, r5                   ; 0224A75C 0500a0e1
	bl       ResourceRefAcquire       ; 0224A760 71f9f8eb
	mov      r4, #1                   ; 0224A764 0140a0e3
	mov      r0, r5                   ; 0224A768 0500a0e1
	mov      r1, r4                   ; 0224A76C 0410a0e1
	bl       Sub_02080E48             ; 0224A770 b4d9f8eb
	sub      r1, r4, #2               ; 0224A774 021044e2
	str      r1, [r7, #0x2c]          ; 0224A778 2c1087e5
	str      r1, [r7, #0x30]          ; 0224A77C 301087e5
	str      r1, [r7, #0x34]          ; 0224A780 341087e5
.loc_0224A784:
	add      r0, r7, r5, lsl #2       ; 0224A784 050187e0
	add      r5, r5, #1               ; 0224A788 015085e2
	str      r1, [r0, #0x38]          ; 0224A78C 381080e5
	cmp      r5, #7                   ; 0224A790 070055e3
	blt      .loc_0224A784            ; 0224A794 faffffba
	mov      r2, #0                   ; 0224A798 0020a0e3
	mvn      r1, #0                   ; 0224A79C 0010e0e3
.loc_0224A7A0:
	add      r0, r7, r2, lsl #2       ; 0224A7A0 020187e0
	add      r2, r2, #1               ; 0224A7A4 012082e2
	str      r1, [r0, #0x54]          ; 0224A7A8 541080e5
	cmp      r2, #3                   ; 0224A7AC 030052e3
	blt      .loc_0224A7A0            ; 0224A7B0 faffffba
	ldr      r0, [pc, #0xdc]          ; 0224A7B4 dc009fe5
	mov      r1, #0x50                ; 0224A7B8 5010a0e3
	ldr      r0, [r0]                 ; 0224A7BC 000090e5
	mov      r2, #4                   ; 0224A7C0 0420a0e3
	bl       HeapAlloc                ; 0224A7C4 c077f7eb
	movs     r5, r0                   ; 0224A7C8 0050b0e1
	beq      .loc_0224A7D4            ; 0224A7CC 0000000a
	bl       AllocCountInc            ; 0224A7D0 50bef8eb
.loc_0224A7D4:
	str      r5, [r7, #0x98]          ; 0224A7D4 985087e5
	mov      r4, #2                   ; 0224A7D8 0240a0e3
	mov      r5, #1                   ; 0224A7DC 0150a0e3
	mov      lr, #3                   ; 0224A7E0 03e0a0e3
	str      r5, [sp, #0x30]          ; 0224A7E4 30508de5
	str      r6, [sp, #0x34]          ; 0224A7E8 34608de5
	str      lr, [sp, #0x38]          ; 0224A7EC 38e08de5
	str      r4, [sp, #0x3c]          ; 0224A7F0 3c408de5
	ldrb     r0, [r7, #0x65]          ; 0224A7F4 6500d7e5
	sub      r3, r4, #3               ; 0224A7F8 033044e2
	mov      r2, #0xe                 ; 0224A7FC 0e20a0e3
	add      r0, r0, #3               ; 0224A800 030080e2
	and      ip, r0, #0xff            ; 0224A804 ffc000e2
	mov      r1, #0xd                 ; 0224A808 0d10a0e3
	mov      r0, #8                   ; 0224A80C 0800a0e3
	strh     r1, [sp, #0x56]          ; 0224A810 b615cde1
	str      ip, [sp, #0x40]          ; 0224A814 40c08de5
	str      lr, [sp, #0x44]          ; 0224A818 44e08de5
	str      r6, [sp, #0x48]          ; 0224A81C 48608de5
	strh     r6, [sp, #0x58]          ; 0224A820 b865cde1
	strh     r3, [sp, #0x5e]          ; 0224A824 be35cde1
	str      r3, [sp, #0x4c]          ; 0224A828 4c308de5
	strh     r2, [sp, #0x54]          ; 0224A82C b425cde1
	strh     r4, [sp, #0x52]          ; 0224A830 b245cde1
	strh     r0, [sp, #0x50]          ; 0224A834 b005cde1
	ldr      r0, [r7, #0x98]          ; 0224A838 980097e5
	add      r1, sp, #0x30            ; 0224A83C 30108de2
	bl       Thunk_02088E5C           ; 0224A840 85f9f8eb
	ldr      r3, [pc, #0x50]          ; 0224A844 50309fe5
	mov      r2, #0x50                ; 0224A848 5020a0e3
	mov      r1, #0x78                ; 0224A84C 7810a0e3
	str      r3, [sp, #0xc]           ; 0224A850 0c308de5
	str      r1, [sp, #0x14]          ; 0224A854 14108de5
	add      r0, sp, #0xc             ; 0224A858 0c008de2
	strb     r6, [sp, #0x24]          ; 0224A85C 2460cde5
	strb     r6, [sp, #0x25]          ; 0224A860 2560cde5
	str      r2, [sp, #0x10]          ; 0224A864 10208de5
	str      r6, [sp, #0x1c]          ; 0224A868 1c608de5
	str      r0, [sp]                 ; 0224A86C 00008de5
	ldrb     r2, [r7, #0x67]          ; 0224A870 6720d7e5
	mov      r1, r5                   ; 0224A874 0510a0e1
	mov      r3, r6                   ; 0224A878 0630a0e1
	mov      r0, #0x37                ; 0224A87C 3700a0e3
	bl       ObjCreate                ; 0224A880 49e8f8eb
	mov      r1, r4                   ; 0224A884 0410a0e1
	str      r0, [r7, #0x94]          ; 0224A888 940087e5
	bl       ObjFlagsSet              ; 0224A88C fce9f8eb
	add      sp, sp, #0x60            ; 0224A890 60d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0224A894 f880bde8
	.word    0x02173614          ; 0224A898
	.word    0x00020065          ; 0224A89C


Sub_0224A8A0::
; Leaf function (calls nothing)
; arm at 0x0224A8A0, 0x15C bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0224A8A0 f04f2de9
	sub      sp, sp, #0xc             ; 0224A8A4 0cd04de2
	bl       TaskGetCurrent           ; 0224A8A8 24baf8eb
	mov      sl, r0                   ; 0224A8AC 00a0a0e1
	ldr      r0, [sl, #0x94]          ; 0224A8B0 94009ae5
	bl       ObjDestroy               ; 0224A8B4 3ae9f8eb
	ldr      r0, [sl, #0x98]          ; 0224A8B8 98009ae5
	bl       GfxResourceFree          ; 0224A8BC 55faf8eb
	ldr      r4, [sl, #0x98]          ; 0224A8C0 98409ae5
	cmp      r4, #0                   ; 0224A8C4 000054e3
	beq      .loc_0224A8D0            ; 0224A8C8 0000000a
	bl       AllocCountDec            ; 0224A8CC 17bef8eb
.loc_0224A8D0:
	ldr      r0, [pc, #0x11c]         ; 0224A8D0 1c019fe5
	mov      r1, r4                   ; 0224A8D4 0410a0e1
	ldr      r0, [r0]                 ; 0224A8D8 000090e5
	bl       HeapFree                 ; 0224A8DC 8677f7eb
	mov      sb, #3                   ; 0224A8E0 0390a0e3
	mov      r0, sb                   ; 0224A8E4 0900a0e1
	bl       ResourceRefRelease       ; 0224A8E8 2df9f8eb
	mov      fp, #0                   ; 0224A8EC 00b0a0e3
	mov      r0, fp                   ; 0224A8F0 0b00a0e1
	bl       ResourceRefRelease       ; 0224A8F4 2af9f8eb
	mov      r4, #0x20                ; 0224A8F8 2040a0e3
	str      r4, [sp]                 ; 0224A8FC 00408de5
	stmib    sp, {r4, fp}             ; 0224A900 10088de9
	mov      r0, fp                   ; 0224A904 0b00a0e1
	mov      r1, fp                   ; 0224A908 0b10a0e1
	mov      r2, fp                   ; 0224A90C 0b20a0e1
	mov      r3, fp                   ; 0224A910 0b30a0e1
	bl       GfxDrawClipped           ; 0224A914 f6caf8eb
	str      r4, [sp]                 ; 0224A918 00408de5
	mov      r8, #1                   ; 0224A91C 0180a0e3
	stmib    sp, {r4, fp}             ; 0224A920 10088de9
	mov      r0, fp                   ; 0224A924 0b00a0e1
	mov      r1, r8                   ; 0224A928 0810a0e1
	mov      r2, fp                   ; 0224A92C 0b20a0e1
	mov      r3, fp                   ; 0224A930 0b30a0e1
	bl       GfxDrawClipped           ; 0224A934 eecaf8eb
	mov      r7, #0x14                ; 0224A938 1470a0e3
	mov      r5, #6                   ; 0224A93C 0650a0e3
	mov      r4, #8                   ; 0224A940 0840a0e3
	str      r7, [sp]                 ; 0224A944 00708de5
	mov      r6, #9                   ; 0224A948 0960a0e3
	stmib    sp, {r6, fp}             ; 0224A94C 40088de9
	mov      r0, r8                   ; 0224A950 0800a0e1
	mov      r1, fp                   ; 0224A954 0b10a0e1
	mov      r2, r5                   ; 0224A958 0520a0e1
	mov      r3, r4                   ; 0224A95C 0430a0e1
	bl       GfxDrawClipped           ; 0224A960 e3caf8eb
	str      r7, [sp]                 ; 0224A964 00708de5
	stmib    sp, {r6, fp}             ; 0224A968 40088de9
	mov      r2, r5                   ; 0224A96C 0520a0e1
	mov      r3, r4                   ; 0224A970 0430a0e1
	mov      r0, r8                   ; 0224A974 0800a0e1
	mov      r1, r8                   ; 0224A978 0810a0e1
	bl       GfxDrawClipped           ; 0224A97C dccaf8eb
	ldr      r0, [sl, #0x1c]          ; 0224A980 1c009ae5
	tst      r0, #1                   ; 0224A984 010010e3
	beq      .loc_0224A9CC            ; 0224A988 0f00000a
	mov      r0, #0x12                ; 0224A98C 1200a0e3
	bl       ImageFree                ; 0224A990 ecf5f8eb
	mov      r0, #0x60                ; 0224A994 6000a0e3
	bl       ImageFree                ; 0224A998 eaf5f8eb
	mov      r0, fp                   ; 0224A99C 0b00a0e1
	bl       BlendOff                 ; 0224A9A0 69d5f8eb
	str      sb, [sp]                 ; 0224A9A4 00908de5
	mov      r2, r8                   ; 0224A9A8 0820a0e1
	mov      r0, fp                   ; 0224A9AC 0b00a0e1
	mov      r1, fp                   ; 0224A9B0 0b10a0e1
	mov      r3, #2                   ; 0224A9B4 0230a0e3
	bl       BgSetPriorities          ; 0224A9B8 b6d4f8eb
	mov      r0, fp                   ; 0224A9BC 0b00a0e1
	ldrh     r1, [sl, #0x9c]          ; 0224A9C0 bc19dae1
	bl       Sub_02080ED8             ; 0224A9C4 43d9f8eb
	b        .loc_0224A9E0            ; 0224A9C8 040000ea
.loc_0224A9CC:
	mov      r0, #0x62                ; 0224A9CC 6200a0e3
	bl       ImageFree                ; 0224A9D0 dcf5f8eb
	mov      r0, #0x60                ; 0224A9D4 6000a0e3
	bl       ImageFree                ; 0224A9D8 daf5f8eb
	bl       Display_02083B54         ; 0224A9DC 5ce4f8eb
.loc_0224A9E0:
	ldr      r0, [pc, #0x10]          ; 0224A9E0 10009fe5
	mov      r1, #0                   ; 0224A9E4 0010a0e3
	str      r1, [r0, #4]             ; 0224A9E8 041080e5
	add      sp, sp, #0xc             ; 0224A9EC 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224A9F0 f08fbde8
	.word    0x02173614          ; 0224A9F4
	.word    0x02263968          ; 0224A9F8


Sub_0224A9FC::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224A9FC, 0x188 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0224A9FC 78402de9
	sub      sp, sp, #4               ; 0224AA00 04d04de2
	mov      r4, r0                   ; 0224AA04 0040a0e1
	mov      r6, #0                   ; 0224AA08 0060a0e3
	add      r5, r4, #0x90            ; 0224AA0C 905084e2
	; func pointer
	ldr      r3, [pc, #0x168]         ; 0224AA10 68319fe5
	mov      r2, r6                   ; 0224AA14 0620a0e1
	mov      r0, #0xc0                ; 0224AA18 c000a0e3
	mov      r1, #7                   ; 0224AA1C 0710a0e3
	str      r5, [sp]                 ; 0224AA20 00508de5
	bl       Sub_02097B54             ; 0224AA24 4a34f9eb
	str      r0, [r4, #0x6c]          ; 0224AA28 6c0084e5
	mvn      r1, #0                   ; 0224AA2C 0010e0e3
.loc_0224AA30:
	add      r0, r4, r6               ; 0224AA30 060084e0
	add      r6, r6, #1               ; 0224AA34 016086e2
	strb     r1, [r0, #0x70]          ; 0224AA38 7010c0e5
	cmp      r6, #7                   ; 0224AA3C 070056e3
	blt      .loc_0224AA30            ; 0224AA40 faffffba
	mov      r6, #0                   ; 0224AA44 0060a0e3
	mov      r5, #8                   ; 0224AA48 0850a0e3
	ldr      r3, [r4, #0x6c]          ; 0224AA4C 6c3094e5
	mov      r0, r6                   ; 0224AA50 0600a0e1
	mov      r1, r5                   ; 0224AA54 0510a0e1
	mov      r2, r6                   ; 0224AA58 0620a0e1
	bl       Sub_02098C38             ; 0224AA5C 7538f9eb
	ldr      r2, [r4, #0x60]          ; 0224AA60 602094e5
	strb     r0, [r4, #0x70]          ; 0224AA64 7000c4e5
	ldrsh    r1, [r2, #0xc]           ; 0224AA68 fc10d2e1
	sub      r0, r5, #9               ; 0224AA6C 090045e2
	strh     r1, [r4, #0x78]          ; 0224AA70 b817c4e1
	ldrsh    r1, [r2, #0x5c]          ; 0224AA74 fc15d2e1
	cmp      r1, r0                   ; 0224AA78 000051e1
	beq      .loc_0224AAC4            ; 0224AA7C 1000000a
	ldr      r3, [r4, #0x6c]          ; 0224AA80 6c3094e5
	mov      r2, r6                   ; 0224AA84 0620a0e1
	mov      r0, #1                   ; 0224AA88 0100a0e3
	mov      r1, #9                   ; 0224AA8C 0910a0e3
	bl       Sub_02098C38             ; 0224AA90 6838f9eb
	strb     r0, [r4, #0x71]          ; 0224AA94 7100c4e5
	ldr      r3, [r4, #0x6c]          ; 0224AA98 6c3094e5
	mov      r2, r6                   ; 0224AA9C 0620a0e1
	mov      r0, #2                   ; 0224AAA0 0200a0e3
	mov      r1, #0xa                 ; 0224AAA4 0a10a0e3
	bl       Sub_02098C38             ; 0224AAA8 6238f9eb
	ldr      r1, [r4, #0x60]          ; 0224AAAC 601094e5
	strb     r0, [r4, #0x72]          ; 0224AAB0 7200c4e5
	ldrsh    r0, [r1, #0x5c]          ; 0224AAB4 fc05d1e1
	strh     r0, [r4, #0x7a]          ; 0224AAB8 ba07c4e1
	ldrsh    r0, [r1, #0x5e]          ; 0224AABC fe05d1e1
	strh     r0, [r4, #0x7c]          ; 0224AAC0 bc07c4e1
.loc_0224AAC4:
	ldr      r0, [r4, #0x60]          ; 0224AAC4 600094e5
	ldrsh    r0, [r0, #0x60]          ; 0224AAC8 f006d0e1
	cmn      r0, #1                   ; 0224AACC 010070e3
	beq      .loc_0224AB1C            ; 0224AAD0 1100000a
	mov      r5, #0                   ; 0224AAD4 0050a0e3
	ldr      r3, [r4, #0x6c]          ; 0224AAD8 6c3094e5
	mov      r2, r5                   ; 0224AADC 0520a0e1
	mov      r0, #3                   ; 0224AAE0 0300a0e3
	mov      r1, #0xb                 ; 0224AAE4 0b10a0e3
	bl       Sub_02098C38             ; 0224AAE8 5238f9eb
	strb     r0, [r4, #0x73]          ; 0224AAEC 7300c4e5
	ldr      r3, [r4, #0x6c]          ; 0224AAF0 6c3094e5
	mov      r2, r5                   ; 0224AAF4 0520a0e1
	mov      r0, #4                   ; 0224AAF8 0400a0e3
	mov      r1, #0xc                 ; 0224AAFC 0c10a0e3
	bl       Sub_02098C38             ; 0224AB00 4c38f9eb
	ldr      r1, [r4, #0x60]          ; 0224AB04 601094e5
	strb     r0, [r4, #0x74]          ; 0224AB08 7400c4e5
	ldrsh    r0, [r1, #0x60]          ; 0224AB0C f006d1e1
	strh     r0, [r4, #0x7e]          ; 0224AB10 be07c4e1
	ldrsh    r0, [r1, #0x62]          ; 0224AB14 f206d1e1
	strh     r0, [r4, #0x80]          ; 0224AB18 b008c4e1
.loc_0224AB1C:
	ldr      r0, [r4, #0x60]          ; 0224AB1C 600094e5
	ldrsh    r0, [r0, #0x64]          ; 0224AB20 f406d0e1
	cmn      r0, #1                   ; 0224AB24 010070e3
	addeq    sp, sp, #4               ; 0224AB28 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 0224AB2C 7880bd08
	mov      r5, #0                   ; 0224AB30 0050a0e3
	ldr      r3, [r4, #0x6c]          ; 0224AB34 6c3094e5
	mov      r2, r5                   ; 0224AB38 0520a0e1
	mov      r0, #5                   ; 0224AB3C 0500a0e3
	mov      r1, #0xd                 ; 0224AB40 0d10a0e3
	bl       Sub_02098C38             ; 0224AB44 3b38f9eb
	strb     r0, [r4, #0x75]          ; 0224AB48 7500c4e5
	ldr      r3, [r4, #0x6c]          ; 0224AB4C 6c3094e5
	mov      r2, r5                   ; 0224AB50 0520a0e1
	mov      r0, #6                   ; 0224AB54 0600a0e3
	mov      r1, #0xe                 ; 0224AB58 0e10a0e3
	bl       Sub_02098C38             ; 0224AB5C 3538f9eb
	ldr      r1, [r4, #0x60]          ; 0224AB60 601094e5
	strb     r0, [r4, #0x76]          ; 0224AB64 7600c4e5
	ldrsh    r0, [r1, #0x64]          ; 0224AB68 f406d1e1
	strh     r0, [r4, #0x82]          ; 0224AB6C b208c4e1
	ldrsh    r0, [r1, #0x66]          ; 0224AB70 f606d1e1
	strh     r0, [r4, #0x84]          ; 0224AB74 b408c4e1
	add      sp, sp, #4               ; 0224AB78 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0224AB7C 7880bde8
	; func pointer -> Sub_0224AB84
	.word    0x0224AB84          ; 0224AB80


Sub_0224AB84::
; Contains a loop
; arm at 0x0224AB84, 0x30C bytes
; calls: Sub_0224AE90
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0224AB84 f8402de9
	mov      r5, #2                   ; 0224AB88 0250a0e3
	mov      r1, r5                   ; 0224AB8C 0510a0e1
	mov      r6, r0                   ; 0224AB90 0060a0e1
	mov      r4, #3                   ; 0224AB94 0340a0e3
	mov      r7, #1                   ; 0224AB98 0170a0e3
	bl       Sub_02098704             ; 0224AB9C d836f9eb
	cmp      r0, #0                   ; 0224ABA0 000050e3
	bne      .loc_0224ABC0            ; 0224ABA4 0500001a
	ldr      r0, [pc, #0x2dc]         ; 0224ABA8 dc029fe5
	ldr      r0, [r0, #4]             ; 0224ABAC 040090e5
	ldr      r0, [r0, #0x2c]          ; 0224ABB0 2c0090e5
	bl       ScriptSub_02098DF0       ; 0224ABB4 8d38f9eb
	cmp      r0, #0                   ; 0224ABB8 000050e3
	beq      .loc_0224ABE0            ; 0224ABBC 0700000a
.loc_0224ABC0:
	mov      r0, #2                   ; 0224ABC0 0200a0e3
	bl       SoundEffectPlay          ; 0224ABC4 8205f9eb
	ldr      r0, [r6, #0x30]          ; 0224ABC8 300096e5
	mov      r1, #0                   ; 0224ABCC 0010a0e3
	bl       Sub_0209879C             ; 0224ABD0 f136f9eb
	ldr      r0, [r6, #0x30]          ; 0224ABD4 300096e5
	bl       Sub_02098830             ; 0224ABD8 1437f9eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0224ABDC f880bde8
.loc_0224ABE0:
	bl       PadGetRepeat             ; 0224ABE0 02bef8eb
	tst      r0, #0x40                ; 0224ABE4 400010e3
	beq      .loc_0224AC98            ; 0224ABE8 2a00000a
	ldr      r0, [r6, #0x14]          ; 0224ABEC 140096e5
	cmp      r0, #6                   ; 0224ABF0 060050e3
	addls    pc, pc, r0, lsl #2       ; 0224ABF4 00f18f90
	b        .loc_0224AE44            ; 0224ABF8 910000ea
.loc_0224ABFC:
	b        .loc_0224AE44            ; 0224ABFC 900000ea
.loc_0224AC00:
	b        .loc_0224AC18            ; 0224AC00 040000ea
.loc_0224AC04:
	b        .loc_0224AC24            ; 0224AC04 060000ea
.loc_0224AC08:
	b        .loc_0224AC30            ; 0224AC08 080000ea
.loc_0224AC0C:
	b        .loc_0224AC5C            ; 0224AC0C 120000ea
.loc_0224AC10:
	b        .loc_0224AC64            ; 0224AC10 130000ea
.loc_0224AC14:
	b        .loc_0224AC8C            ; 0224AC14 1c0000ea
.loc_0224AC18:
	ldr      r0, [r6, #0x30]          ; 0224AC18 300096e5
	mov      r1, r5                   ; 0224AC1C 0510a0e1
	b        .loc_0224AE40            ; 0224AC20 860000ea
.loc_0224AC24:
	ldr      r0, [r6, #0x30]          ; 0224AC24 300096e5
	mov      r1, r7                   ; 0224AC28 0710a0e1
	b        .loc_0224AE40            ; 0224AC2C 830000ea
.loc_0224AC30:
	mov      r4, #6                   ; 0224AC30 0640a0e3
	ldr      r0, [r6, #0x30]          ; 0224AC34 300096e5
	mov      r1, r4                   ; 0224AC38 0410a0e1
	bl       Sub_020989F8             ; 0224AC3C 6d37f9eb
	cmp      r0, #0                   ; 0224AC40 000050e3
	ldr      r0, [r6, #0x30]          ; 0224AC44 300096e5
	beq      .loc_0224AC54            ; 0224AC48 0100000a
.loc_0224AC4C:
	mov      r1, r4                   ; 0224AC4C 0410a0e1
	b        .loc_0224AE40            ; 0224AC50 7a0000ea
.loc_0224AC54:
	mov      r1, #4                   ; 0224AC54 0410a0e3
.loc_0224AC58:
	b        .loc_0224AE40            ; 0224AC58 780000ea
.loc_0224AC5C:
	ldr      r0, [r6, #0x30]          ; 0224AC5C 300096e5
	b        .loc_0224AC4C            ; 0224AC60 f9ffffea
.loc_0224AC64:
	mov      r4, #4                   ; 0224AC64 0440a0e3
	ldr      r0, [r6, #0x30]          ; 0224AC68 300096e5
	mov      r1, r4                   ; 0224AC6C 0410a0e1
	bl       Sub_020989F8             ; 0224AC70 6037f9eb
	cmp      r0, #0                   ; 0224AC74 000050e3
	ldr      r0, [r6, #0x30]          ; 0224AC78 300096e5
	beq      .loc_0224AC84            ; 0224AC7C 0000000a
	b        .loc_0224AC4C            ; 0224AC80 f1ffffea
.loc_0224AC84:
	mov      r1, #6                   ; 0224AC84 0610a0e3
	b        .loc_0224AE40            ; 0224AC88 6c0000ea
.loc_0224AC8C:
	ldr      r0, [r6, #0x30]          ; 0224AC8C 300096e5
.loc_0224AC90:
	mov      r1, #5                   ; 0224AC90 0510a0e3
	b        .loc_0224AE40            ; 0224AC94 690000ea
.loc_0224AC98:
	bl       PadGetRepeat             ; 0224AC98 d4bdf8eb
	tst      r0, #0x80                ; 0224AC9C 800010e3
	beq      .loc_0224AD30            ; 0224ACA0 2200000a
	ldr      r0, [r6, #0x14]          ; 0224ACA4 140096e5
	cmp      r0, #6                   ; 0224ACA8 060050e3
	addls    pc, pc, r0, lsl #2       ; 0224ACAC 00f18f90
	b        .loc_0224AE44            ; 0224ACB0 630000ea
.loc_0224ACB4:
	b        .loc_0224AE44            ; 0224ACB4 620000ea
.loc_0224ACB8:
	b        .loc_0224ACD0            ; 0224ACB8 040000ea
.loc_0224ACBC:
	b        .loc_0224ACD4            ; 0224ACBC 040000ea
.loc_0224ACC0:
	b        .loc_0224ACD8            ; 0224ACC0 040000ea
.loc_0224ACC4:
	b        .loc_0224ACE0            ; 0224ACC4 050000ea
.loc_0224ACC8:
	b        .loc_0224AD08            ; 0224ACC8 0e0000ea
.loc_0224ACCC:
	b        .loc_0224AD10            ; 0224ACCC 0f0000ea
.loc_0224ACD0:
	b        .loc_0224AC18            ; 0224ACD0 d0ffffea
.loc_0224ACD4:
	b        .loc_0224AC24            ; 0224ACD4 d2ffffea
.loc_0224ACD8:
	ldr      r0, [r6, #0x30]          ; 0224ACD8 300096e5
	b        .loc_0224AC54            ; 0224ACDC dcffffea
.loc_0224ACE0:
	mov      r4, #5                   ; 0224ACE0 0540a0e3
	ldr      r0, [r6, #0x30]          ; 0224ACE4 300096e5
	mov      r1, r4                   ; 0224ACE8 0410a0e1
	bl       Sub_020989F8             ; 0224ACEC 4137f9eb
	cmp      r0, #0                   ; 0224ACF0 000050e3
	ldr      r0, [r6, #0x30]          ; 0224ACF4 300096e5
	beq      .loc_0224AD00            ; 0224ACF8 0000000a
	b        .loc_0224AC4C            ; 0224ACFC d2ffffea
.loc_0224AD00:
	mov      r1, #3                   ; 0224AD00 0310a0e3
	b        .loc_0224AC58            ; 0224AD04 d3ffffea
.loc_0224AD08:
	ldr      r0, [r6, #0x30]          ; 0224AD08 300096e5
	b        .loc_0224AC84            ; 0224AD0C dcffffea
.loc_0224AD10:
	ldr      r0, [r6, #0x30]          ; 0224AD10 300096e5
	mov      r1, r4                   ; 0224AD14 0410a0e1
	bl       Sub_020989F8             ; 0224AD18 3637f9eb
	cmp      r0, #0                   ; 0224AD1C 000050e3
	ldr      r0, [r6, #0x30]          ; 0224AD20 300096e5
	beq      .loc_0224AD2C            ; 0224AD24 0000000a
	b        .loc_0224AC4C            ; 0224AD28 c7ffffea
.loc_0224AD2C:
	b        .loc_0224AC90            ; 0224AD2C d7ffffea
.loc_0224AD30:
	bl       PadGetRepeat             ; 0224AD30 aebdf8eb
	tst      r0, #0x10                ; 0224AD34 100010e3
	beq      .loc_0224ADA4            ; 0224AD38 1900000a
	ldr      r0, [r6, #0x14]          ; 0224AD3C 140096e5
	cmp      r0, #6                   ; 0224AD40 060050e3
	addls    pc, pc, r0, lsl #2       ; 0224AD44 00f18f90
	b        .loc_0224AE44            ; 0224AD48 3d0000ea
.loc_0224AD4C:
	b        .loc_0224AD68            ; 0224AD4C 050000ea
.loc_0224AD50:
	b        .loc_0224AD98            ; 0224AD50 100000ea
.loc_0224AD54:
	b        .loc_0224AD98            ; 0224AD54 0f0000ea
.loc_0224AD58:
	b        .loc_0224AD9C            ; 0224AD58 0f0000ea
.loc_0224AD5C:
	b        .loc_0224AD9C            ; 0224AD5C 0e0000ea
.loc_0224AD60:
	b        .loc_0224ADA0            ; 0224AD60 0e0000ea
.loc_0224AD64:
	b        .loc_0224ADA0            ; 0224AD64 0d0000ea
.loc_0224AD68:
	ldr      r0, [r6, #0x30]          ; 0224AD68 300096e5
	mov      r1, r4                   ; 0224AD6C 0410a0e1
	bl       Sub_020989F8             ; 0224AD70 2037f9eb
	cmp      r0, #0                   ; 0224AD74 000050e3
	ldr      r0, [r6, #0x30]          ; 0224AD78 300096e5
	beq      .loc_0224AD84            ; 0224AD7C 0000000a
	b        .loc_0224AC4C            ; 0224AD80 b1ffffea
.loc_0224AD84:
	mov      r1, r7                   ; 0224AD84 0710a0e1
	bl       Sub_020989F8             ; 0224AD88 1a37f9eb
	cmp      r0, #0                   ; 0224AD8C 000050e3
	beq      .loc_0224AE44            ; 0224AD90 2b00000a
	b        .loc_0224AC24            ; 0224AD94 a2ffffea
.loc_0224AD98:
	b        .loc_0224AE38            ; 0224AD98 260000ea
.loc_0224AD9C:
	b        .loc_0224AC24            ; 0224AD9C a0ffffea
.loc_0224ADA0:
	b        .loc_0224AC18            ; 0224ADA0 9cffffea
.loc_0224ADA4:
	bl       PadGetRepeat             ; 0224ADA4 91bdf8eb
	tst      r0, #0x20                ; 0224ADA8 200010e3
	beq      .loc_0224AE44            ; 0224ADAC 2400000a
	ldr      r0, [r6, #0x14]          ; 0224ADB0 140096e5
	cmp      r0, #6                   ; 0224ADB4 060050e3
	addls    pc, pc, r0, lsl #2       ; 0224ADB8 00f18f90
	b        .loc_0224AE44            ; 0224ADBC 200000ea
.loc_0224ADC0:
	b        .loc_0224ADDC            ; 0224ADC0 050000ea
.loc_0224ADC4:
	b        .loc_0224ADF4            ; 0224ADC4 0a0000ea
.loc_0224ADC8:
	b        .loc_0224AE14            ; 0224ADC8 110000ea
.loc_0224ADCC:
	b        .loc_0224AE38            ; 0224ADCC 190000ea
.loc_0224ADD0:
	b        .loc_0224AE38            ; 0224ADD0 180000ea
.loc_0224ADD4:
	b        .loc_0224AE38            ; 0224ADD4 170000ea
.loc_0224ADD8:
	b        .loc_0224AE38            ; 0224ADD8 160000ea
.loc_0224ADDC:
	ldr      r0, [r6, #0x30]          ; 0224ADDC 300096e5
	mov      r1, r7                   ; 0224ADE0 0710a0e1
	bl       Sub_020989F8             ; 0224ADE4 0337f9eb
	cmp      r0, #0                   ; 0224ADE8 000050e3
	beq      .loc_0224AE44            ; 0224ADEC 1400000a
	b        .loc_0224AC24            ; 0224ADF0 8bffffea
.loc_0224ADF4:
	ldr      r0, [r6, #0x30]          ; 0224ADF4 300096e5
	mov      r1, r4                   ; 0224ADF8 0410a0e1
	bl       Sub_020989F8             ; 0224ADFC fd36f9eb
	cmp      r0, #0                   ; 0224AE00 000050e3
	ldr      r0, [r6, #0x30]          ; 0224AE04 300096e5
	beq      .loc_0224AE10            ; 0224AE08 0000000a
	b        .loc_0224AC4C            ; 0224AE0C 8effffea
.loc_0224AE10:
	b        .loc_0224AE3C            ; 0224AE10 090000ea
.loc_0224AE14:
	mov      r4, #5                   ; 0224AE14 0540a0e3
	ldr      r0, [r6, #0x30]          ; 0224AE18 300096e5
	mov      r1, r4                   ; 0224AE1C 0410a0e1
	bl       Sub_020989F8             ; 0224AE20 f436f9eb
	cmp      r0, #0                   ; 0224AE24 000050e3
	ldr      r0, [r6, #0x30]          ; 0224AE28 300096e5
	beq      .loc_0224AE34            ; 0224AE2C 0000000a
	b        .loc_0224AC4C            ; 0224AE30 85ffffea
.loc_0224AE34:
	b        .loc_0224AE10            ; 0224AE34 f5ffffea
.loc_0224AE38:
	ldr      r0, [r6, #0x30]          ; 0224AE38 300096e5
.loc_0224AE3C:
	mov      r1, #0                   ; 0224AE3C 0010a0e3
.loc_0224AE40:
	bl       Sub_02098968             ; 0224AE40 c836f9eb
.loc_0224AE44:
	mov      r0, r6                   ; 0224AE44 0600a0e1
	bl       Sub_0209877C             ; 0224AE48 4b36f9eb
	cmp      r0, #0                   ; 0224AE4C 000050e3
	ldrne    r4, [pc, #0x34]          ; 0224AE50 34409f15
	ldrne    r0, [r6, #0xc]           ; 0224AE54 0c009615
	ldrne    r1, [r4, #4]             ; 0224AE58 04109415
	ldrne    r1, [r1, #0x68]          ; 0224AE5C 68109115
	cmpne    r1, r0                   ; 0224AE60 00005111
	popeq    {r3, r4, r5, r6, r7, pc} ; 0224AE64 f880bd08
	ldr      r0, [r6, #0x30]          ; 0224AE68 300096e5
	bl       Sub_020986EC             ; 0224AE6C 1e36f9eb
	ldr      r0, [r4, #4]             ; 0224AE70 040094e5
	ldr      r1, [r6, #0xc]           ; 0224AE74 0c1096e5
	bl       Sub_0224AE90             ; 0224AE78 040000eb
	ldr      r1, [r6, #0xc]           ; 0224AE7C 0c1096e5
	ldr      r0, [r4, #4]             ; 0224AE80 040094e5
	str      r1, [r0, #0x68]          ; 0224AE84 681080e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0224AE88 f880bde8
	.word    0x02263968          ; 0224AE8C


Sub_0224AE90::
; Contains a loop
; arm at 0x0224AE90, 0x14C bytes
; calls: Sub_02247BC0, Sub_02247BD8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0224AE90 f84f2de9
	sub      sp, sp, #0x20            ; 0224AE94 20d04de2
	mov      sb, r1                   ; 0224AE98 0190a0e1
	mvn      r4, #0                   ; 0224AE9C 0040e0e3
	cmp      sb, r4                   ; 0224AEA0 040059e1
	mov      sl, r0                   ; 0224AEA4 00a0a0e1
	addeq    sp, sp, #0x20            ; 0224AEA8 20d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224AEAC f88fbd08
	mov      r7, #0                   ; 0224AEB0 0070a0e3
	mov      r6, r7                   ; 0224AEB4 0760a0e1
	mov      r5, #1                   ; 0224AEB8 0150a0e3
	mov      fp, r7                   ; 0224AEBC 07b0a0e1
.loc_0224AEC0:
	add      r0, sl, r7               ; 0224AEC0 07008ae0
	ldrsb    r0, [r0, #0x70]          ; 0224AEC4 d007d0e1
	cmp      sb, r0                   ; 0224AEC8 000059e1
	bne      .loc_0224AFB8            ; 0224AECC 3900001a
	mov      r0, r6                   ; 0224AED0 0600a0e1
	add      r1, sp, #0x14            ; 0224AED4 14108de2
	add      r2, sp, #0x10            ; 0224AED8 10208de2
	bl       Sub_020ABA78             ; 0224AEDC e582f9eb
	mov      r0, r6                   ; 0224AEE0 0600a0e1
	add      r1, r7, #8               ; 0224AEE4 081087e2
	add      r2, sp, #0x1c            ; 0224AEE8 1c208de2
	add      r3, sp, #0x18            ; 0224AEEC 18308de2
	bl       ActorGetPos              ; 0224AEF0 e681f9eb
	ldr      r2, [sp, #0x1c]          ; 0224AEF4 1c209de5
	ldr      r1, [sp, #0x14]          ; 0224AEF8 14109de5
	ldr      r3, [sp, #0x18]          ; 0224AEFC 18309de5
	sub      r1, r2, r1               ; 0224AF00 011042e0
	ldr      r2, [sp, #0x10]          ; 0224AF04 10209de5
	ldr      r0, [sl, #0x34]          ; 0224AF08 34009ae5
	sub      r2, r3, r2               ; 0224AF0C 022043e0
	sub      r2, r2, #0x18            ; 0224AF10 182042e2
	bl       ObjSetPosition           ; 0224AF14 d2e7f8eb
	cmp      r7, #2                   ; 0224AF18 020057e3
	; ptr 0x022609CC
	ldrgt    r3, [pc, #0xa8]          ; 0224AF1C a8309fc5
	bgt      .loc_0224AF30            ; 0224AF20 020000ca
	; ptr 0x022609AC
	ldr      r3, [pc, #0xa4]          ; 0224AF24 a4309fe5
	cmp      r7, #0                   ; 0224AF28 000057e3
	; ptr 0x022609C4
	ldrle    r3, [pc, #0xa0]          ; 0224AF2C a0309fd5
.loc_0224AF30:
	str      r5, [sp]                 ; 0224AF30 00508de5
	ldrb     r2, [sl, #0x65]          ; 0224AF34 6520dae5
	mov      r0, r5                   ; 0224AF38 0500a0e1
	mov      r1, r5                   ; 0224AF3C 0510a0e1
	stmib    sp, {r2, r3}             ; 0224AF40 0c008de9
	; ptr 0x022609A4
	ldr      r2, [pc, #0x8c]          ; 0224AF44 8c209fe5
	mov      r3, #0x60                ; 0224AF48 6030a0e3
	str      r2, [sp, #0xc]           ; 0224AF4C 0c208de5
	mov      r2, r5                   ; 0224AF50 0520a0e1
	bl       Sub_02087A8C             ; 0224AF54 ccf2f8eb
	ldr      r0, [sl, #0x98]          ; 0224AF58 98009ae5
	bl       CanvasClear              ; 0224AF5C dbf8f8eb
	add      r0, sl, r7, lsl #1       ; 0224AF60 87008ae0
	ldrsh    r0, [r0, #0x78]          ; 0224AF64 f807d0e1
	bl       Sub_02247BC0             ; 0224AF68 14f3ffeb
	ldr      r8, [sl, #0x98]          ; 0224AF6C 98809ae5
	mov      r1, fp                   ; 0224AF70 0b10a0e1
	str      r4, [sp]                 ; 0224AF74 00408de5
	str      r0, [sp, #4]             ; 0224AF78 04008de5
	mov      r0, r8                   ; 0224AF7C 0800a0e1
	mov      r2, fp                   ; 0224AF80 0b20a0e1
	mov      r3, fp                   ; 0224AF84 0b30a0e1
	bl       CanvasDrawText           ; 0224AF88 bbf8f8eb
	mov      r0, r8                   ; 0224AF8C 0800a0e1
	bl       CanvasUpload             ; 0224AF90 c3f8f8eb
	add      r0, sl, r7, lsl #1       ; 0224AF94 87008ae0
	ldrsh    r0, [r0, #0x78]          ; 0224AF98 f807d0e1
	bl       Sub_02247BD8             ; 0224AF9C 0df3ffeb
	mov      r1, r0                   ; 0224AFA0 0010a0e1
	ldr      r0, [sl, #0x94]          ; 0224AFA4 94009ae5
	bl       ObjSetAnim               ; 0224AFA8 d4e7f8eb
	ldr      r0, [sl, #0x94]          ; 0224AFAC 94009ae5
	mov      r1, #2                   ; 0224AFB0 0210a0e3
	bl       ObjFlagsClear            ; 0224AFB4 3ce8f8eb
.loc_0224AFB8:
	add      r7, r7, #1               ; 0224AFB8 017087e2
	cmp      r7, #7                   ; 0224AFBC 070057e3
	blt      .loc_0224AEC0            ; 0224AFC0 beffffba
	add      sp, sp, #0x20            ; 0224AFC4 20d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224AFC8 f88fbde8
	.word    0x022609CC          ; 0224AFCC
	.word    0x022609AC          ; 0224AFD0
	.word    0x022609C4          ; 0224AFD4
	.word    0x022609A4          ; 0224AFD8


Ov0Sub_0224AFDC::
; Leaf function (calls nothing)
; arm at 0x0224AFDC, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0224AFDC 10009fe5
	ldr      r0, [r0, #4]             ; 0224AFE0 040090e5
	cmp      r0, #0                   ; 0224AFE4 000050e3
	moveq    r0, #1                   ; 0224AFE8 0100a003
	movne    r0, #0                   ; 0224AFEC 0000a013
	bx       lr                       ; 0224AFF0 1eff2fe1
	.word    0x02263968          ; 0224AFF4


Sub_0224AFF8::
; General logic (not yet identified)
; arm at 0x0224AFF8, 0x290 bytes
; calls: Sub_0224B3CC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0224AFF8 f0412de9
	sub      sp, sp, #0x30            ; 0224AFFC 30d04de2
	ldr      r5, [pc, #0x278]         ; 0224B000 78529fe5
	mov      r3, #0x1f                ; 0224B004 1f30a0e3
	mov      r4, #1                   ; 0224B008 0140a0e3
	str      r5, [sp, #0xc]           ; 0224B00C 0c508de5
	mov      r6, r2                   ; 0224B010 0260a0e1
	mov      r7, r1                   ; 0224B014 0170a0e1
	strb     r3, [sp, #0x24]          ; 0224B018 2430cde5
	mov      r8, #0x68                ; 0224B01C 6880a0e3
	strb     r4, [sp, #0x25]          ; 0224B020 2540cde5
	mov      r2, #0xcf                ; 0224B024 cf20a0e3
	str      r2, [sp]                 ; 0224B028 00208de5
	mov      r1, #0x6c                ; 0224B02C 6c10a0e3
	stmib    sp, {r1, r6}             ; 0224B030 42008de9
	mov      r5, r0                   ; 0224B034 0050a0e1
	ldrsh    r0, [r5, #0xc]           ; 0224B038 fc00d5e1
	mov      r3, r8                   ; 0224B03C 0830a0e1
	mov      r1, #8                   ; 0224B040 0810a0e3
	mov      r2, #0xe7                ; 0224B044 e720a0e3
	bl       Sub_0224B3CC             ; 0224B048 df0000eb
	str      r0, [r7, #0xc]           ; 0224B04C 0c0087e5
	ldrsh    r0, [r5, #0x5c]          ; 0224B050 fc05d5e1
	sub      r1, r8, #0x69            ; 0224B054 691048e2
	cmp      r0, r1                   ; 0224B058 010050e1
	beq      .loc_0224B0E4            ; 0224B05C 2000000a
	mov      r1, #0x8f                ; 0224B060 8f10a0e3
	str      r1, [sp]                 ; 0224B064 00108de5
	mov      r1, #0x44                ; 0224B068 4410a0e3
	stmib    sp, {r1, r6}             ; 0224B06C 42008de9
	mov      r1, #9                   ; 0224B070 0910a0e3
	mov      r2, #0xa8                ; 0224B074 a820a0e3
	mov      r3, #0x40                ; 0224B078 4030a0e3
	bl       Sub_0224B3CC             ; 0224B07C d20000eb
	str      r0, [r7, #0x10]          ; 0224B080 100087e5
	mov      r0, #0x6f                ; 0224B084 6f00a0e3
	str      r0, [sp]                 ; 0224B088 00008de5
	mov      r0, #0x94                ; 0224B08C 9400a0e3
	stmib    sp, {r0, r6}             ; 0224B090 41008de9
	ldrsh    r0, [r5, #0x5e]          ; 0224B094 fe05d5e1
	mov      r1, #0xa                 ; 0224B098 0a10a0e3
	mov      r2, #0x88                ; 0224B09C 8820a0e3
	mov      r3, #0x90                ; 0224B0A0 9030a0e3
	bl       Sub_0224B3CC             ; 0224B0A4 c80000eb
	str      r0, [r7, #0x14]          ; 0224B0A8 140087e5
	mov      r1, #0xd8                ; 0224B0AC d810a0e3
	str      r1, [sp, #0x10]          ; 0224B0B0 10108de5
	mov      r1, #0x60                ; 0224B0B4 6010a0e3
	add      r0, r6, #1               ; 0224B0B8 010086e2
	str      r1, [sp, #0x14]          ; 0224B0BC 14108de5
	and      r2, r0, #0xff            ; 0224B0C0 ff2000e2
	mov      r1, #0                   ; 0224B0C4 0010a0e3
	str      r4, [sp, #0x1c]          ; 0224B0C8 1c408de5
	add      r3, sp, #0xc             ; 0224B0CC 0c308de2
	str      r3, [sp]                 ; 0224B0D0 00308de5
	mov      r3, r1                   ; 0224B0D4 0130a0e1
	mov      r0, #0xb9                ; 0224B0D8 b900a0e3
	bl       ObjCreate                ; 0224B0DC 32e6f8eb
	str      r0, [r7, #0x28]          ; 0224B0E0 280087e5
.loc_0224B0E4:
	ldrsh    r0, [r5, #0x60]          ; 0224B0E4 f006d5e1
	cmn      r0, #1                   ; 0224B0E8 010070e3
	beq      .loc_0224B174            ; 0224B0EC 2000000a
	mov      r1, #0x47                ; 0224B0F0 4710a0e3
	str      r1, [sp]                 ; 0224B0F4 00108de5
	mov      r1, #0x34                ; 0224B0F8 3410a0e3
	stmib    sp, {r1, r6}             ; 0224B0FC 42008de9
	mov      r1, #0xb                 ; 0224B100 0b10a0e3
	mov      r2, #0x60                ; 0224B104 6020a0e3
	mov      r3, #0x30                ; 0224B108 3030a0e3
	bl       Sub_0224B3CC             ; 0224B10C ae0000eb
	str      r0, [r7, #0x18]          ; 0224B110 180087e5
	mov      r0, #0x27                ; 0224B114 2700a0e3
	str      r0, [sp]                 ; 0224B118 00008de5
	mov      r0, #0x54                ; 0224B11C 5400a0e3
	stmib    sp, {r0, r6}             ; 0224B120 41008de9
	ldrsh    r0, [r5, #0x62]          ; 0224B124 f206d5e1
	mov      r1, #0xc                 ; 0224B128 0c10a0e3
	mov      r2, #0x40                ; 0224B12C 4020a0e3
	mov      r3, #0x50                ; 0224B130 5030a0e3
	bl       Sub_0224B3CC             ; 0224B134 a40000eb
	str      r0, [r7, #0x1c]          ; 0224B138 1c0087e5
	mov      r2, #0x98                ; 0224B13C 9820a0e3
	mov      r1, #0                   ; 0224B140 0010a0e3
	str      r2, [sp, #0x10]          ; 0224B144 10208de5
	mov      r2, #0x38                ; 0224B148 3820a0e3
	add      r0, r6, #1               ; 0224B14C 010086e2
	str      r2, [sp, #0x14]          ; 0224B150 14208de5
	and      r2, r0, #0xff            ; 0224B154 ff2000e2
	add      r3, sp, #0xc             ; 0224B158 0c308de2
	str      r1, [sp, #0x1c]          ; 0224B15C 1c108de5
	str      r3, [sp]                 ; 0224B160 00308de5
	mov      r3, r1                   ; 0224B164 0130a0e1
	mov      r0, #0xb9                ; 0224B168 b900a0e3
	bl       ObjCreate                ; 0224B16C 0ee6f8eb
	str      r0, [r7, #0x2c]          ; 0224B170 2c0087e5
.loc_0224B174:
	ldrsh    r0, [r5, #0x64]          ; 0224B174 f406d5e1
	cmn      r0, #1                   ; 0224B178 010070e3
	beq      .loc_0224B204            ; 0224B17C 2000000a
	mov      r1, #0x27                ; 0224B180 2710a0e3
	str      r1, [sp]                 ; 0224B184 00108de5
	mov      r1, #0x84                ; 0224B188 8410a0e3
	stmib    sp, {r1, r6}             ; 0224B18C 42008de9
	mov      r1, #0xd                 ; 0224B190 0d10a0e3
	mov      r2, #0x40                ; 0224B194 4020a0e3
	mov      r3, #0x80                ; 0224B198 8030a0e3
	bl       Sub_0224B3CC             ; 0224B19C 8a0000eb
	str      r0, [r7, #0x20]          ; 0224B1A0 200087e5
	mov      r0, #7                   ; 0224B1A4 0700a0e3
	str      r0, [sp]                 ; 0224B1A8 00008de5
	mov      r0, #0xa4                ; 0224B1AC a400a0e3
	stmib    sp, {r0, r6}             ; 0224B1B0 41008de9
	ldrsh    r0, [r5, #0x66]          ; 0224B1B4 f606d5e1
	mov      r1, #0xe                 ; 0224B1B8 0e10a0e3
	mov      r2, #0x20                ; 0224B1BC 2020a0e3
	mov      r3, #0xa0                ; 0224B1C0 a030a0e3
	bl       Sub_0224B3CC             ; 0224B1C4 800000eb
	str      r0, [r7, #0x24]          ; 0224B1C8 240087e5
	mov      r1, #0                   ; 0224B1CC 0010a0e3
	mov      r2, #0x78                ; 0224B1D0 7820a0e3
	mov      r3, #0x88                ; 0224B1D4 8830a0e3
	str      r2, [sp, #0x10]          ; 0224B1D8 10208de5
	str      r3, [sp, #0x14]          ; 0224B1DC 14308de5
	add      r0, r6, #1               ; 0224B1E0 010086e2
	add      r2, sp, #0xc             ; 0224B1E4 0c208de2
	str      r1, [sp, #0x1c]          ; 0224B1E8 1c108de5
	str      r2, [sp]                 ; 0224B1EC 00208de5
	and      r2, r0, #0xff            ; 0224B1F0 ff2000e2
	mov      r3, r1                   ; 0224B1F4 0130a0e1
	mov      r0, #0xb9                ; 0224B1F8 b900a0e3
	bl       ObjCreate                ; 0224B1FC eae5f8eb
	str      r0, [r7, #0x30]          ; 0224B200 300087e5
.loc_0224B204:
	mov      r5, #0                   ; 0224B204 0050a0e3
	mov      r0, #0xa8                ; 0224B208 a800a0e3
	add      r2, r6, #3               ; 0224B20C 032086e2
	mov      ip, #8                   ; 0224B210 08c0a0e3
	str      r0, [sp, #0x14]          ; 0224B214 14008de5
	add      r4, sp, #0xc             ; 0224B218 0c408de2
	mov      r1, r5                   ; 0224B21C 0510a0e1
	mov      r3, r5                   ; 0224B220 0530a0e1
	str      ip, [sp, #0x10]          ; 0224B224 10c08de5
	str      r5, [sp, #0x1c]          ; 0224B228 1c508de5
	add      r0, r0, #0xb00           ; 0224B22C 0b0c80e2
	and      r2, r2, #0xff            ; 0224B230 ff2002e2
	str      r4, [sp]                 ; 0224B234 00408de5
	bl       ObjCreate                ; 0224B238 dbe5f8eb
	str      r0, [r7]                 ; 0224B23C 000087e5
	ldr      ip, [pc, #0x3c]          ; 0224B240 3cc09fe5
	mov      r2, #0x1e                ; 0224B244 1e20a0e3
	add      r0, r6, #4               ; 0224B248 040086e2
	strb     r2, [sp, #0x24]          ; 0224B24C 2420cde5
	and      r2, r0, #0xff            ; 0224B250 ff2000e2
	mov      r1, r5                   ; 0224B254 0510a0e1
	mov      r3, r5                   ; 0224B258 0530a0e1
	str      ip, [sp, #0x10]          ; 0224B25C 10c08de5
	str      ip, [sp, #0x14]          ; 0224B260 14c08de5
	str      r5, [sp, #0x1c]          ; 0224B264 1c508de5
	mov      r0, #0x7a                ; 0224B268 7a00a0e3
	str      r4, [sp]                 ; 0224B26C 00408de5
	bl       ObjCreate                ; 0224B270 cde5f8eb
	str      r0, [r7, #8]             ; 0224B274 080087e5
	add      sp, sp, #0x30            ; 0224B278 30d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0224B27C f081bde8
	.word    0x00020065          ; 0224B280
	.word    0x000003E7          ; 0224B284


Sub_0224B288::
; Leaf function (calls nothing)
; arm at 0x0224B288, 0x88 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0224B288 f8402de9
	sub      sp, sp, #0x10            ; 0224B28C 10d04de2
	mov      r4, #1                   ; 0224B290 0140a0e3
	; ptr 0x022609B4
	ldr      r2, [pc, #0x64]          ; 0224B294 64209fe5
	str      r4, [sp]                 ; 0224B298 00408de5
	mov      r7, r1                   ; 0224B29C 0170a0e1
	stmib    sp, {r0, r2}             ; 0224B2A0 05008de9
	; ptr 0x022609A8
	ldr      r1, [pc, #0x58]          ; 0224B2A4 58109fe5
	mov      r6, #7                   ; 0224B2A8 0760a0e3
	mov      r5, #0x60                ; 0224B2AC 6050a0e3
	str      r1, [sp, #0xc]           ; 0224B2B0 0c108de5
	mov      r0, r6                   ; 0224B2B4 0600a0e1
	mov      r2, r4                   ; 0224B2B8 0420a0e1
	mov      r3, r5                   ; 0224B2BC 0530a0e1
	mov      r1, #0                   ; 0224B2C0 0010a0e3
	bl       Sub_02087A8C             ; 0224B2C4 f0f1f8eb
	str      r4, [sp]                 ; 0224B2C8 00408de5
	and      r1, r7, #0xff            ; 0224B2CC ff1007e2
	str      r1, [sp, #4]             ; 0224B2D0 04108de5
	; ptr 0x022609BC
	ldr      r0, [pc, #0x2c]          ; 0224B2D4 2c009fe5
	; ptr 0x022609A4
	ldr      ip, [pc, #0x2c]          ; 0224B2D8 2cc09fe5
	str      r0, [sp, #8]             ; 0224B2DC 08008de5
	mov      r0, r6                   ; 0224B2E0 0600a0e1
	mov      r1, r4                   ; 0224B2E4 0410a0e1
	mov      r2, r4                   ; 0224B2E8 0420a0e1
	mov      r3, r5                   ; 0224B2EC 0530a0e1
	str      ip, [sp, #0xc]           ; 0224B2F0 0cc08de5
	bl       Sub_02087A8C             ; 0224B2F4 e4f1f8eb
	add      sp, sp, #0x10            ; 0224B2F8 10d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0224B2FC f880bde8
	.word    0x022609B4          ; 0224B300
	.word    0x022609A8          ; 0224B304
	.word    0x022609BC          ; 0224B308
	.word    0x022609A4          ; 0224B30C


Sub_0224B310::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224B310, 0xBC bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0224B310 f8402de9
	mov      r6, r0                   ; 0224B314 0060a0e1
	ldr      r0, [r6]                 ; 0224B318 000096e5
	mvn      r4, #0                   ; 0224B31C 0040e0e3
	cmp      r0, r4                   ; 0224B320 040050e1
	beq      .loc_0224B330            ; 0224B324 0100000a
	bl       ObjDestroy               ; 0224B328 9de6f8eb
	str      r4, [r6]                 ; 0224B32C 004086e5
.loc_0224B330:
	ldr      r0, [r6, #4]             ; 0224B330 040096e5
	cmp      r0, r4                   ; 0224B334 040050e1
	beq      .loc_0224B344            ; 0224B338 0100000a
	bl       ObjDestroy               ; 0224B33C 98e6f8eb
	str      r4, [r6, #4]             ; 0224B340 044086e5
.loc_0224B344:
	ldr      r0, [r6, #8]             ; 0224B344 080096e5
	cmp      r0, r4                   ; 0224B348 040050e1
	beq      .loc_0224B358            ; 0224B34C 0100000a
	bl       ObjDestroy               ; 0224B350 93e6f8eb
	str      r4, [r6, #8]             ; 0224B354 084086e5
.loc_0224B358:
	mov      r5, #0                   ; 0224B358 0050a0e3
	mov      r7, r5                   ; 0224B35C 0570a0e1
.loc_0224B360:
	add      r0, r6, r5, lsl #2       ; 0224B360 050186e0
	ldr      r0, [r0, #0xc]           ; 0224B364 0c0090e5
	cmp      r0, r4                   ; 0224B368 040050e1
	beq      .loc_0224B390            ; 0224B36C 0700000a
	mov      r0, r7                   ; 0224B370 0700a0e1
	add      r1, r5, #8               ; 0224B374 081085e2
	bl       ActorRemove              ; 0224B378 d07ff9eb
	add      r0, r6, r5, lsl #2       ; 0224B37C 050186e0
	ldr      r0, [r0, #0xc]           ; 0224B380 0c0090e5
	bl       ObjDestroy               ; 0224B384 86e6f8eb
	add      r0, r6, r5, lsl #2       ; 0224B388 050186e0
	str      r4, [r0, #0xc]           ; 0224B38C 0c4080e5
.loc_0224B390:
	add      r5, r5, #1               ; 0224B390 015085e2
	cmp      r5, #7                   ; 0224B394 070055e3
	blt      .loc_0224B360            ; 0224B398 f0ffffba
	mov      r5, #0                   ; 0224B39C 0050a0e3
.loc_0224B3A0:
	add      r0, r6, r5, lsl #2       ; 0224B3A0 050186e0
	ldr      r0, [r0, #0x28]          ; 0224B3A4 280090e5
	cmp      r0, r4                   ; 0224B3A8 040050e1
	beq      .loc_0224B3BC            ; 0224B3AC 0200000a
	bl       ObjDestroy               ; 0224B3B0 7be6f8eb
	add      r0, r6, r5, lsl #2       ; 0224B3B4 050186e0
	str      r4, [r0, #0x28]          ; 0224B3B8 284080e5
.loc_0224B3BC:
	add      r5, r5, #1               ; 0224B3BC 015085e2
	cmp      r5, #3                   ; 0224B3C0 030055e3
	blt      .loc_0224B3A0            ; 0224B3C4 f5ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 0224B3C8 f880bde8


Sub_0224B3CC::
; Leaf function (calls nothing)
; arm at 0x0224B3CC, 0xD4 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0224B3CC f0412de9
	sub      sp, sp, #0x58            ; 0224B3D0 58d04de2
	mov      r6, #0                   ; 0224B3D4 0060a0e3
	mov      r4, r1                   ; 0224B3D8 0140a0e1
	mov      r8, r2                   ; 0224B3DC 0280a0e1
	mov      r5, r0                   ; 0224B3E0 0050a0e1
	add      r1, sp, #8               ; 0224B3E4 08108de2
	add      r2, sp, #4               ; 0224B3E8 04208de2
	mov      r0, r6                   ; 0224B3EC 0600a0e1
	mov      r7, r3                   ; 0224B3F0 0370a0e1
	bl       Sub_020ABA78             ; 0224B3F4 9f81f9eb
	mov      r0, r5                   ; 0224B3F8 0500a0e1
	bl       SpeciesGetInfo           ; 0224B3FC f584f9eb
	str      r5, [sp, #0x30]          ; 0224B400 30508de5
	mov      r5, r0                   ; 0224B404 0050a0e1
	mov      r0, #4                   ; 0224B408 0400a0e3
	ldr      r2, [sp, #8]             ; 0224B40C 08209de5
	mov      r1, r4                   ; 0224B410 0410a0e1
	add      r2, r8, r2               ; 0224B414 022088e0
	mov      r4, #1                   ; 0224B418 0140a0e3
	str      r2, [sp, #0x38]          ; 0224B41C 38208de5
	str      r0, [sp, #0x40]          ; 0224B420 40008de5
	str      r0, [sp, #0x44]          ; 0224B424 44008de5
	ldr      r0, [sp, #4]             ; 0224B428 04009de5
	add      r2, sp, #0x30            ; 0224B42C 30208de2
	add      r0, r7, r0               ; 0224B430 000087e0
	str      r0, [sp, #0x3c]          ; 0224B434 3c008de5
	mov      r0, r6                   ; 0224B438 0600a0e1
	str      r6, [sp, #0x48]          ; 0224B43C 48608de5
	str      r4, [sp, #0x34]          ; 0224B440 34408de5
	bl       ActorCreate              ; 0224B444 847ff9eb
	ldr      r1, [pc, #0x4c]          ; 0224B448 4c109fe5
	mov      r0, #0x1f                ; 0224B44C 1f00a0e3
	str      r1, [sp, #0xc]           ; 0224B450 0c108de5
	ldr      r1, [sp, #0x70]          ; 0224B454 70109de5
	strb     r0, [sp, #0x24]          ; 0224B458 2400cde5
	ldr      r0, [sp, #0x74]          ; 0224B45C 74009de5
	str      r1, [sp, #0x10]          ; 0224B460 10108de5
	strb     r4, [sp, #0x25]          ; 0224B464 2540cde5
	str      r0, [sp, #0x14]          ; 0224B468 14008de5
	ldr      r0, [r5]                 ; 0224B46C 000095e5
	add      r2, sp, #0xc             ; 0224B470 0c208de2
	ldrsb    r3, [r0, #3]             ; 0224B474 d330d0e1
	mov      r0, #0x37                ; 0224B478 3700a0e3
	mov      r1, r6                   ; 0224B47C 0610a0e1
	str      r3, [sp, #0x1c]          ; 0224B480 1c308de5
	str      r2, [sp]                 ; 0224B484 00208de5
	ldrb     r2, [sp, #0x78]          ; 0224B488 7820dde5
	mov      r3, r6                   ; 0224B48C 0630a0e1
	bl       ObjCreate                ; 0224B490 45e5f8eb
	add      sp, sp, #0x58            ; 0224B494 58d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0224B498 f081bde8
	.word    0x00020065          ; 0224B49C


Sub_0224B4A0::
; Leaf function (calls nothing)
; arm at 0x0224B4A0, 0xE8 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0224B4A0 f8402de9
	sub      sp, sp, #0x48            ; 0224B4A4 48d04de2
	ldr      r3, [pc, #0xcc]          ; 0224B4A8 cc309fe5
	ldr      r4, [pc, #0xcc]          ; 0224B4AC cc409fe5
	ldr      r3, [r3]                 ; 0224B4B0 003093e5
	mov      r7, r0                   ; 0224B4B4 0070a0e1
	mov      r5, r2                   ; 0224B4B8 0250a0e1
	mov      r0, r4                   ; 0224B4BC 0400a0e1
	mov      r6, r1                   ; 0224B4C0 0160a0e1
	strh     r5, [r3, #2]             ; 0224B4C4 b250c3e1
	bl       Sub_02092E88             ; 0224B4C8 6e1ef9eb
	mov      lr, #0                   ; 0224B4CC 00e0a0e3
	mov      r3, #1                   ; 0224B4D0 0130a0e3
	add      r0, r4, #0x78            ; 0224B4D4 780084e2
	mov      r1, #4                   ; 0224B4D8 0410a0e3
	; func pointer
	ldr      ip, [pc, #0xa0]          ; 0224B4DC a0c09fe5
	mov      r2, #0x40                ; 0224B4E0 4020a0e3
	strh     r2, [sp, #0x1e]          ; 0224B4E4 be21cde1
	strh     r0, [sp, #0x34]          ; 0224B4E8 b403cde1
	cmp      r5, #0                   ; 0224B4EC 000055e3
	addeq    r0, r1, #0x1000          ; 0224B4F0 010a8102
	streq    r0, [sp, #0x30]          ; 0224B4F4 30008d05
	addne    r0, r4, #0xe00           ; 0224B4F8 0e0c8412
	strh     r4, [sp, #0x18]          ; 0224B4FC b841cde1
	strne    r0, [sp, #0x30]          ; 0224B500 30008d15
	ldr      r4, [pc, #0x70]          ; 0224B504 70409fe5
	strh     r1, [sp, #0x26]          ; 0224B508 b612cde1
	ldr      r1, [r4]                 ; 0224B50C 001094e5
	mov      r0, #0x4d                ; 0224B510 4d00a0e3
	mov      r2, #2                   ; 0224B514 0220a0e3
	add      r1, r1, #0x540           ; 0224B518 151d81e2
	str      lr, [sp]                 ; 0224B51C 00e08de5
	str      ip, [sp, #4]             ; 0224B520 04c08de5
	str      lr, [sp, #8]             ; 0224B524 08e08de5
	str      lr, [sp, #0x10]          ; 0224B528 10e08de5
	str      r3, [sp, #0x14]          ; 0224B52C 14308de5
	strh     r3, [sp, #0x1a]          ; 0224B530 ba31cde1
	strh     lr, [sp, #0x1c]          ; 0224B534 bce1cde1
	strh     r3, [sp, #0x20]          ; 0224B538 b032cde1
	strh     r7, [sp, #0x22]          ; 0224B53C b272cde1
	strh     r3, [sp, #0x24]          ; 0224B540 b432cde1
	strh     lr, [sp, #0x28]          ; 0224B544 b8e2cde1
	strh     lr, [sp, #0x2a]          ; 0224B548 bae2cde1
	strh     lr, [sp, #0x2c]          ; 0224B54C bce2cde1
	bl       MsgCopyStringPack1       ; 0224B550 0700faeb
	ldr      r1, [r4]                 ; 0224B554 001094e5
	add      r0, sp, #0               ; 0224B558 00008de2
	add      r1, r1, #0x540           ; 0224B55C 151d81e2
	str      r1, [sp, #0x3c]          ; 0224B560 3c108de5
	bl       Sub_02092ECC             ; 0224B564 581ef9eb
	ldr      r0, [r4]                 ; 0224B568 000094e5
	str      r6, [r0, #0xa4]          ; 0224B56C a46080e5
	bl       Sub_02092EF8             ; 0224B570 601ef9eb
	add      sp, sp, #0x48            ; 0224B574 48d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0224B578 f880bde8
	.word    0x02263D90          ; 0224B57C
	.word    0x00000202          ; 0224B580
	; func pointer -> Sub_0224B588
	.word    0x0224B588          ; 0224B584


Sub_0224B588::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224B588, 0x214 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0224B588 f04f2de9
	sub      sp, sp, #0xc             ; 0224B58C 0cd04de2
	add      r0, sp, #8               ; 0224B590 08008de2
	add      r1, sp, #6               ; 0224B594 06108de2
	add      r2, sp, #4               ; 0224B598 04208de2
	mov      r7, #0                   ; 0224B59C 0070a0e3
	bl       Sub_0209310C             ; 0224B5A0 d91ef9eb
	ldr      r4, [pc, #0x1e8]         ; 0224B5A4 e8419fe5
	ldr      r0, [r4]                 ; 0224B5A8 000094e5
	ldrsh    r0, [r0, #2]             ; 0224B5AC f200d0e1
	cmp      r0, #0                   ; 0224B5B0 000050e3
	bne      .loc_0224B6B8            ; 0224B5B4 3f00001a
	ldrsh    r0, [sp, #8]             ; 0224B5B8 f800dde1
	mov      sb, r7                   ; 0224B5BC 0790a0e1
	cmp      r0, #0                   ; 0224B5C0 000050e3
	addle    sp, sp, #0xc             ; 0224B5C4 0cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224B5C8 f08fbdd8
	ldr      r6, [pc, #0x1c4]         ; 0224B5CC c4619fe5
	mov      fp, #0x14                ; 0224B5D0 14b0a0e3
.loc_0224B5D4:
	ldrsh    r0, [sp, #6]             ; 0224B5D4 f600dde1
	ldr      r1, [r4]                 ; 0224B5D8 001094e5
	ldr      r1, [r1, #0xa4]          ; 0224B5DC a41091e5
	add      r0, sb, r0               ; 0224B5E0 000089e0
	lsl      r0, r0, #1               ; 0224B5E4 8000a0e1
	ldrsh    r5, [r1, r0]             ; 0224B5E8 f05091e1
	cmp      r5, #0                   ; 0224B5EC 000055e3
	blt      .loc_0224B698            ; 0224B5F0 280000ba
	mov      r0, r5                   ; 0224B5F4 0500a0e1
	mov      sl, r7                   ; 0224B5F8 07a0a0e1
	bl       InventoryGetCountB       ; 0224B5FC 6e87f9eb
	cmp      r0, #0x63                ; 0224B600 630050e3
	mov      r0, r5                   ; 0224B604 0500a0e1
	movge    sl, #1                   ; 0224B608 01a0a0a3
	bl       ItemGetRecord            ; 0224B60C b484f9eb
	mov      r8, r0                   ; 0224B610 0080a0e1
	bl       BitsGet                  ; 0224B614 8388f9eb
	ldr      r1, [r8, #8]             ; 0224B618 081098e5
	cmp      r1, r0                   ; 0224B61C 000051e1
	mov      r0, sb                   ; 0224B620 0900a0e1
	mov      r1, #0xb                 ; 0224B624 0b10a0e3
	movhi    sl, #1                   ; 0224B628 01a0a083
	bl       Sub_0209320C             ; 0224B62C f61ef9eb
	mov      r0, r5                   ; 0224B630 0500a0e1
	bl       ItemGetRecord            ; 0224B634 aa84f9eb
	ldrsh    r0, [r0, #4]             ; 0224B638 f400d0e1
	bl       MsgGetStringBank7        ; 0224B63C 8cebfaeb
	str      r0, [sp]                 ; 0224B640 00008de5
	mov      r0, sb                   ; 0224B644 0900a0e1
	mov      r1, r7                   ; 0224B648 0710a0e1
	mov      r2, #0x18                ; 0224B64C 1820a0e3
	mov      r3, sl                   ; 0224B650 0a30a0e1
	bl       Sub_02093398             ; 0224B654 4f1ff9eb
	smlabb   r8, sb, fp, r6           ; 0224B658 896b08e1
	mov      r0, r8                   ; 0224B65C 0800a0e1
	mov      r1, r7                   ; 0224B660 0710a0e1
	mov      r2, #0x14                ; 0224B664 1420a0e3
	bl       MiCpuFill8               ; 0224B668 46f2f6eb
	mov      r0, r5                   ; 0224B66C 0500a0e1
	bl       ItemGetRecord            ; 0224B670 9b84f9eb
	ldr      r0, [r0, #8]             ; 0224B674 080090e5
	mov      r1, r8                   ; 0224B678 0810a0e1
	bl       Sub_02093420             ; 0224B67C 671ff9eb
	mov      r3, sl                   ; 0224B680 0a30a0e1
	mov      r0, sb                   ; 0224B684 0900a0e1
	mov      r1, #1                   ; 0224B688 0110a0e3
	mov      r2, #0x98                ; 0224B68C 9820a0e3
	str      r8, [sp]                 ; 0224B690 00808de5
	bl       Sub_02093398             ; 0224B694 3f1ff9eb
.loc_0224B698:
	ldrsh    r1, [sp, #8]             ; 0224B698 f810dde1
	add      r0, sb, #1               ; 0224B69C 010089e2
	lsl      r0, r0, #0x10            ; 0224B6A0 0008a0e1
	cmp      r1, r0, asr #16          ; 0224B6A4 400851e1
	asr      sb, r0, #0x10            ; 0224B6A8 4098a0e1
	bgt      .loc_0224B5D4            ; 0224B6AC c8ffffca
	add      sp, sp, #0xc             ; 0224B6B0 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224B6B4 f08fbde8
.loc_0224B6B8:
	ldrsh    r0, [sp, #8]             ; 0224B6B8 f800dde1
	mov      sb, r7                   ; 0224B6BC 0790a0e1
	cmp      r0, #0                   ; 0224B6C0 000050e3
	addle    sp, sp, #0xc             ; 0224B6C4 0cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224B6C8 f08fbdd8
	ldr      r6, [pc, #0xc4]          ; 0224B6CC c4609fe5
	mov      r5, #1                   ; 0224B6D0 0150a0e3
	mov      fp, #0x14                ; 0224B6D4 14b0a0e3
.loc_0224B6D8:
	ldrsh    r0, [sp, #6]             ; 0224B6D8 f600dde1
	ldr      r1, [r4]                 ; 0224B6DC 001094e5
	add      r0, sb, r0               ; 0224B6E0 000089e0
	ldr      r1, [r1, #0xa4]          ; 0224B6E4 a41091e5
	lsl      r0, r0, #1               ; 0224B6E8 8000a0e1
	ldrsh    sl, [r1, r0]             ; 0224B6EC f0a091e1
	cmp      sl, #0                   ; 0224B6F0 00005ae3
	blt      .loc_0224B774            ; 0224B6F4 1e0000ba
	mov      r0, sb                   ; 0224B6F8 0900a0e1
	mov      r1, #0xb                 ; 0224B6FC 0b10a0e3
	bl       Sub_0209320C             ; 0224B700 c11ef9eb
	mov      r0, sl                   ; 0224B704 0a00a0e1
	bl       ItemGetRecord            ; 0224B708 7584f9eb
	ldrsh    r0, [r0, #4]             ; 0224B70C f400d0e1
	bl       MsgGetStringBank7        ; 0224B710 57ebfaeb
	str      r0, [sp]                 ; 0224B714 00008de5
	mov      r0, sb                   ; 0224B718 0900a0e1
	mov      r1, r7                   ; 0224B71C 0710a0e1
	mov      r2, #0x18                ; 0224B720 1820a0e3
	mov      r3, r7                   ; 0224B724 0730a0e1
	bl       Sub_02093398             ; 0224B728 1a1ff9eb
	smlabb   r8, sb, fp, r6           ; 0224B72C 896b08e1
	mov      r0, r8                   ; 0224B730 0800a0e1
	mov      r1, r7                   ; 0224B734 0710a0e1
	mov      r2, #0x14                ; 0224B738 1420a0e3
	bl       MiCpuFill8               ; 0224B73C 11f2f6eb
	mov      r0, sl                   ; 0224B740 0a00a0e1
	bl       InventoryGetCountB       ; 0224B744 1c87f9eb
	lsl      r0, r0, #0x10            ; 0224B748 0008a0e1
	asr      r0, r0, #0x10            ; 0224B74C 4008a0e1
	mov      r1, r8                   ; 0224B750 0810a0e1
	mov      r2, r5                   ; 0224B754 0520a0e1
	bl       Sub_02093534             ; 0224B758 751ff9eb
	mov      r0, sb                   ; 0224B75C 0900a0e1
	mov      r1, r5                   ; 0224B760 0510a0e1
	mov      r2, #0x88                ; 0224B764 8820a0e3
	mov      r3, r7                   ; 0224B768 0730a0e1
	str      r8, [sp]                 ; 0224B76C 00808de5
	bl       Sub_02093398             ; 0224B770 081ff9eb
.loc_0224B774:
	ldrsh    r1, [sp, #8]             ; 0224B774 f810dde1
	add      r0, sb, #1               ; 0224B778 010089e2
	lsl      r0, r0, #0x10            ; 0224B77C 0008a0e1
	cmp      r1, r0, asr #16          ; 0224B780 400851e1
	asr      sb, r0, #0x10            ; 0224B784 4098a0e1
	bgt      .loc_0224B6D8            ; 0224B788 d2ffffca
	add      sp, sp, #0xc             ; 0224B78C 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224B790 f08fbde8
	.word    0x02263D90          ; 0224B794
	.word    0x02263CA0          ; 0224B798


Sub_0224B79C::
; Leaf function (calls nothing)
; arm at 0x0224B79C, 0xE8 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0224B79C f8402de9
	sub      sp, sp, #0x48            ; 0224B7A0 48d04de2
	ldr      r4, [pc, #0xc8]          ; 0224B7A4 c8409fe5
	mov      r7, r0                   ; 0224B7A8 0070a0e1
	mov      r0, r4                   ; 0224B7AC 0400a0e1
	mov      r6, r1                   ; 0224B7B0 0160a0e1
	mov      r5, r2                   ; 0224B7B4 0250a0e1
	bl       Sub_02092E88             ; 0224B7B8 b21df9eb
	mov      lr, #0                   ; 0224B7BC 00e0a0e3
	mov      r3, #1                   ; 0224B7C0 0130a0e3
	add      r0, r4, #0x78            ; 0224B7C4 780084e2
	mov      r1, #4                   ; 0224B7C8 0410a0e3
	strh     r4, [sp, #0x18]          ; 0224B7CC b841cde1
	; func pointer
	ldr      ip, [pc, #0xa0]          ; 0224B7D0 a0c09fe5
	mov      r2, #0x40                ; 0224B7D4 4020a0e3
	strh     r2, [sp, #0x1e]          ; 0224B7D8 be21cde1
	ldr      r4, [pc, #0x98]          ; 0224B7DC 98409fe5
	strh     r0, [sp, #0x34]          ; 0224B7E0 b403cde1
	cmp      r5, #0                   ; 0224B7E4 000055e3
	addeq    r0, r1, #0x1000          ; 0224B7E8 010a8102
	strh     r1, [sp, #0x26]          ; 0224B7EC b612cde1
	streq    r0, [sp, #0x30]          ; 0224B7F0 30008d05
	ldrne    r0, [pc, #0x84]          ; 0224B7F4 84009f15
	ldr      r1, [r4]                 ; 0224B7F8 001094e5
	strne    r0, [sp, #0x30]          ; 0224B7FC 30008d15
	mov      r0, #0x4d                ; 0224B800 4d00a0e3
	mov      r2, #2                   ; 0224B804 0220a0e3
	add      r1, r1, #0x540           ; 0224B808 151d81e2
	str      lr, [sp]                 ; 0224B80C 00e08de5
	str      ip, [sp, #4]             ; 0224B810 04c08de5
	str      lr, [sp, #8]             ; 0224B814 08e08de5
	str      lr, [sp, #0x10]          ; 0224B818 10e08de5
	str      r3, [sp, #0x14]          ; 0224B81C 14308de5
	strh     r3, [sp, #0x1a]          ; 0224B820 ba31cde1
	strh     lr, [sp, #0x1c]          ; 0224B824 bce1cde1
	strh     r3, [sp, #0x20]          ; 0224B828 b032cde1
	strh     r7, [sp, #0x22]          ; 0224B82C b272cde1
	strh     r3, [sp, #0x24]          ; 0224B830 b432cde1
	strh     lr, [sp, #0x28]          ; 0224B834 b8e2cde1
	strh     lr, [sp, #0x2a]          ; 0224B838 bae2cde1
	strh     lr, [sp, #0x2c]          ; 0224B83C bce2cde1
	bl       MsgCopyStringPack1       ; 0224B840 4bfff9eb
	ldr      r1, [r4]                 ; 0224B844 001094e5
	add      r0, sp, #0               ; 0224B848 00008de2
	add      r1, r1, #0x540           ; 0224B84C 151d81e2
	str      r1, [sp, #0x3c]          ; 0224B850 3c108de5
	bl       Sub_02092ECC             ; 0224B854 9c1df9eb
	ldr      r0, [r4]                 ; 0224B858 000094e5
	str      r6, [r0, #0xa4]          ; 0224B85C a46080e5
	bl       Sub_02092EF8             ; 0224B860 a41df9eb
	ldr      r0, [r4]                 ; 0224B864 000094e5
	strh     r5, [r0, #2]             ; 0224B868 b250c0e1
	add      sp, sp, #0x48            ; 0224B86C 48d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0224B870 f880bde8
	.word    0x00000202          ; 0224B874
	; func pointer -> Sub_0224B884
	.word    0x0224B884          ; 0224B878
	.word    0x02263D90          ; 0224B87C
	.word    0x00001003          ; 0224B880


Sub_0224B884::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224B884, 0x298 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0224B884 f04f2de9
	sub      sp, sp, #0xc             ; 0224B888 0cd04de2
	add      r0, sp, #8               ; 0224B88C 08008de2
	add      r1, sp, #6               ; 0224B890 06108de2
	add      r2, sp, #4               ; 0224B894 04208de2
	mov      r7, #0                   ; 0224B898 0070a0e3
	bl       Sub_0209310C             ; 0224B89C 1a1ef9eb
	ldr      r4, [pc, #0x268]         ; 0224B8A0 68429fe5
	ldr      r0, [r4]                 ; 0224B8A4 000094e5
	ldrsh    r0, [r0, #2]             ; 0224B8A8 f200d0e1
	cmp      r0, #0                   ; 0224B8AC 000050e3
	bne      .loc_0224B9C0            ; 0224B8B0 4200001a
	ldrsh    r0, [sp, #8]             ; 0224B8B4 f800dde1
	mov      sb, r7                   ; 0224B8B8 0790a0e1
	cmp      r0, #0                   ; 0224B8BC 000050e3
	addle    sp, sp, #0xc             ; 0224B8C0 0cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224B8C4 f08fbdd8
	ldr      r6, [pc, #0x244]         ; 0224B8C8 44629fe5
	mov      fp, #0x14                ; 0224B8CC 14b0a0e3
.loc_0224B8D0:
	ldrsh    r0, [sp, #6]             ; 0224B8D0 f600dde1
	ldr      r1, [r4]                 ; 0224B8D4 001094e5
	ldr      r1, [r1, #0xa4]          ; 0224B8D8 a41091e5
	add      r0, sb, r0               ; 0224B8DC 000089e0
	lsl      r0, r0, #1               ; 0224B8E0 8000a0e1
	ldrsh    r5, [r1, r0]             ; 0224B8E4 f05091e1
	cmp      r5, #0                   ; 0224B8E8 000055e3
	blt      .loc_0224B9A0            ; 0224B8EC 2b0000ba
	mov      r0, r5                   ; 0224B8F0 0500a0e1
	mov      sl, r7                   ; 0224B8F4 07a0a0e1
	bl       InventoryGetCountB       ; 0224B8F8 af86f9eb
	cmp      r0, #0x63                ; 0224B8FC 630050e3
	mov      r0, r5                   ; 0224B900 0500a0e1
	movge    sl, #1                   ; 0224B904 01a0a0a3
	bl       ItemGetRecord            ; 0224B908 f583f9eb
	mov      r8, r0                   ; 0224B90C 0080a0e1
	bl       BitsGet                  ; 0224B910 c487f9eb
	ldr      r1, [r8, #8]             ; 0224B914 081098e5
	cmp      r1, r0                   ; 0224B918 000051e1
	mov      r0, r5                   ; 0224B91C 0500a0e1
	movhi    sl, #1                   ; 0224B920 01a0a083
	bl       ItemGetRecord            ; 0224B924 ee83f9eb
	ldr      r1, [r0, #0xc]           ; 0224B928 0c1090e5
	mov      r0, sb                   ; 0224B92C 0900a0e1
	ldrsh    r1, [r1]                 ; 0224B930 f010d1e1
	bl       Sub_0209320C             ; 0224B934 341ef9eb
	mov      r0, r5                   ; 0224B938 0500a0e1
	bl       ItemGetRecord            ; 0224B93C e883f9eb
	ldrsh    r0, [r0, #4]             ; 0224B940 f400d0e1
	bl       MsgGetStringBank7        ; 0224B944 caeafaeb
	str      r0, [sp]                 ; 0224B948 00008de5
	mov      r0, sb                   ; 0224B94C 0900a0e1
	mov      r1, r7                   ; 0224B950 0710a0e1
	mov      r2, #0x1a                ; 0224B954 1a20a0e3
	mov      r3, sl                   ; 0224B958 0a30a0e1
	bl       Sub_02093398             ; 0224B95C 8d1ef9eb
	smlabb   r8, sb, fp, r6           ; 0224B960 896b08e1
	mov      r0, r8                   ; 0224B964 0800a0e1
	mov      r1, r7                   ; 0224B968 0710a0e1
	mov      r2, #0x14                ; 0224B96C 1420a0e3
	bl       MiCpuFill8               ; 0224B970 84f1f6eb
	mov      r0, r5                   ; 0224B974 0500a0e1
	bl       ItemGetRecord            ; 0224B978 d983f9eb
	ldr      r0, [r0, #8]             ; 0224B97C 080090e5
	mov      r1, r8                   ; 0224B980 0810a0e1
	bl       Sub_02093420             ; 0224B984 a51ef9eb
	mov      r3, sl                   ; 0224B988 0a30a0e1
	mov      r0, sb                   ; 0224B98C 0900a0e1
	mov      r1, #1                   ; 0224B990 0110a0e3
	mov      r2, #0x98                ; 0224B994 9820a0e3
	str      r8, [sp]                 ; 0224B998 00808de5
	bl       Sub_02093398             ; 0224B99C 7d1ef9eb
.loc_0224B9A0:
	ldrsh    r1, [sp, #8]             ; 0224B9A0 f810dde1
	add      r0, sb, #1               ; 0224B9A4 010089e2
	lsl      r0, r0, #0x10            ; 0224B9A8 0008a0e1
	cmp      r1, r0, asr #16          ; 0224B9AC 400851e1
	asr      sb, r0, #0x10            ; 0224B9B0 4098a0e1
	bgt      .loc_0224B8D0            ; 0224B9B4 c5ffffca
	add      sp, sp, #0xc             ; 0224B9B8 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224B9BC f08fbde8
.loc_0224B9C0:
	mov      r0, #2                   ; 0224B9C0 0200a0e3
	mov      r1, #0xc8                ; 0224B9C4 c810a0e3
	bl       Sub_0209376C             ; 0224B9C8 671ff9eb
	ldrsh    r0, [sp, #8]             ; 0224B9CC f800dde1
	mov      sl, r7                   ; 0224B9D0 07a0a0e1
	cmp      r0, #0                   ; 0224B9D4 000050e3
	addle    sp, sp, #0xc             ; 0224B9D8 0cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224B9DC f08fbdd8
	ldr      fp, [pc, #0x12c]         ; 0224B9E0 2cb19fe5
	mov      r5, #1                   ; 0224B9E4 0150a0e3
.loc_0224B9E8:
	ldrsh    r0, [sp, #6]             ; 0224B9E8 f600dde1
	ldr      r1, [r4]                 ; 0224B9EC 001094e5
	ldr      r1, [r1, #0xa4]          ; 0224B9F0 a41091e5
	add      r0, sl, r0               ; 0224B9F4 00008ae0
	lsl      r0, r0, #1               ; 0224B9F8 8000a0e1
	ldrsh    r8, [r1, r0]             ; 0224B9FC f08091e1
	cmp      r8, #0                   ; 0224BA00 000058e3
	blt      .loc_0224BAF0            ; 0224BA04 390000ba
	mov      r0, r8                   ; 0224BA08 0800a0e1
	bl       ItemGetRecord            ; 0224BA0C b483f9eb
	ldr      r1, [r0, #0xc]           ; 0224BA10 0c1090e5
	mov      r0, sl                   ; 0224BA14 0a00a0e1
	ldrsh    r1, [r1]                 ; 0224BA18 f010d1e1
	bl       Sub_0209320C             ; 0224BA1C fa1df9eb
	mov      r0, r8                   ; 0224BA20 0800a0e1
	bl       ItemGetRecord            ; 0224BA24 ae83f9eb
	ldrsh    r0, [r0, #4]             ; 0224BA28 f400d0e1
	bl       MsgGetStringBank7        ; 0224BA2C 90eafaeb
	str      r0, [sp]                 ; 0224BA30 00008de5
	mov      r0, sl                   ; 0224BA34 0a00a0e1
	mov      r1, r7                   ; 0224BA38 0710a0e1
	mov      r2, #0x18                ; 0224BA3C 1820a0e3
	mov      r3, r7                   ; 0224BA40 0730a0e1
	bl       Sub_02093398             ; 0224BA44 531ef9eb
	mov      r0, #0x14                ; 0224BA48 1400a0e3
	mla      sb, sl, r0, fp           ; 0224BA4C 9ab029e0
	mov      r0, sb                   ; 0224BA50 0900a0e1
	mov      r1, r7                   ; 0224BA54 0710a0e1
	mov      r2, #0x14                ; 0224BA58 1420a0e3
	bl       MiCpuFill8               ; 0224BA5C 49f1f6eb
	mov      r0, r8                   ; 0224BA60 0800a0e1
	bl       InventoryGetCountB       ; 0224BA64 5486f9eb
	mov      r6, r0                   ; 0224BA68 0060a0e1
	mov      r0, r8                   ; 0224BA6C 0800a0e1
	bl       ItemCountEquipped        ; 0224BA70 8986f9eb
	sub      r0, r6, r0               ; 0224BA74 000046e0
	lsl      r0, r0, #0x10            ; 0224BA78 0008a0e1
	asr      r0, r0, #0x10            ; 0224BA7C 4008a0e1
	mov      r1, sb                   ; 0224BA80 0910a0e1
	mov      r2, r5                   ; 0224BA84 0520a0e1
	bl       Sub_02093534             ; 0224BA88 a91ef9eb
	mov      r0, sl                   ; 0224BA8C 0a00a0e1
	mov      r1, r5                   ; 0224BA90 0510a0e1
	mov      r2, #0x98                ; 0224BA94 9820a0e3
	mov      r3, r7                   ; 0224BA98 0730a0e1
	str      sb, [sp]                 ; 0224BA9C 00908de5
	bl       Sub_02093398             ; 0224BAA0 3c1ef9eb
	ldr      r0, [pc, #0x6c]          ; 0224BAA4 6c009fe5
	mov      r1, r7                   ; 0224BAA8 0710a0e1
	add      r6, r0, sl, lsl #3       ; 0224BAAC 8a6180e0
	mov      r0, r6                   ; 0224BAB0 0600a0e1
	mov      r2, #8                   ; 0224BAB4 0820a0e3
	bl       MiCpuFill8               ; 0224BAB8 32f1f6eb
	mov      r0, r8                   ; 0224BABC 0800a0e1
	bl       InventoryGetCountB       ; 0224BAC0 3d86f9eb
	lsl      r0, r0, #0x10            ; 0224BAC4 0008a0e1
	asr      r0, r0, #0x10            ; 0224BAC8 4008a0e1
	mov      r1, r6                   ; 0224BACC 0610a0e1
	mov      r2, r5                   ; 0224BAD0 0520a0e1
	bl       Sub_02093534             ; 0224BAD4 961ef9eb
	mov      r0, sl                   ; 0224BAD8 0a00a0e1
	mov      r1, #2                   ; 0224BADC 0210a0e3
	mov      r2, #0xc0                ; 0224BAE0 c020a0e3
	mov      r3, r7                   ; 0224BAE4 0730a0e1
	str      r6, [sp]                 ; 0224BAE8 00608de5
	bl       Sub_02093398             ; 0224BAEC 291ef9eb
.loc_0224BAF0:
	ldrsh    r1, [sp, #8]             ; 0224BAF0 f810dde1
	add      r0, sl, #1               ; 0224BAF4 01008ae2
	lsl      r0, r0, #0x10            ; 0224BAF8 0008a0e1
	cmp      r1, r0, asr #16          ; 0224BAFC 400851e1
	asr      sl, r0, #0x10            ; 0224BB00 40a8a0e1
	bgt      .loc_0224B9E8            ; 0224BB04 b7ffffca
	add      sp, sp, #0xc             ; 0224BB08 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224BB0C f08fbde8
	.word    0x02263D90          ; 0224BB10
	.word    0x02263AC0          ; 0224BB14
	.word    0x02263970          ; 0224BB18


Sub_0224BB1C::
; Leaf function (calls nothing)
; arm at 0x0224BB1C, 0xE8 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0224BB1C f8402de9
	sub      sp, sp, #0x48            ; 0224BB20 48d04de2
	ldr      r4, [pc, #0xc8]          ; 0224BB24 c8409fe5
	mov      r7, r0                   ; 0224BB28 0070a0e1
	mov      r0, r4                   ; 0224BB2C 0400a0e1
	mov      r6, r1                   ; 0224BB30 0160a0e1
	mov      r5, r2                   ; 0224BB34 0250a0e1
	bl       Sub_02092E88             ; 0224BB38 d21cf9eb
	mov      lr, #0                   ; 0224BB3C 00e0a0e3
	mov      r3, #1                   ; 0224BB40 0130a0e3
	add      r0, r4, #0x78            ; 0224BB44 780084e2
	mov      r1, #4                   ; 0224BB48 0410a0e3
	strh     r4, [sp, #0x18]          ; 0224BB4C b841cde1
	; func pointer
	ldr      ip, [pc, #0xa0]          ; 0224BB50 a0c09fe5
	mov      r2, #0x40                ; 0224BB54 4020a0e3
	strh     r2, [sp, #0x1e]          ; 0224BB58 be21cde1
	ldr      r4, [pc, #0x98]          ; 0224BB5C 98409fe5
	strh     r0, [sp, #0x34]          ; 0224BB60 b403cde1
	cmp      r5, #0                   ; 0224BB64 000055e3
	addeq    r0, r1, #0x1000          ; 0224BB68 010a8102
	strh     r1, [sp, #0x26]          ; 0224BB6C b612cde1
	streq    r0, [sp, #0x30]          ; 0224BB70 30008d05
	ldrne    r0, [pc, #0x84]          ; 0224BB74 84009f15
	ldr      r1, [r4]                 ; 0224BB78 001094e5
	strne    r0, [sp, #0x30]          ; 0224BB7C 30008d15
	mov      r0, #0x4d                ; 0224BB80 4d00a0e3
	mov      r2, #2                   ; 0224BB84 0220a0e3
	add      r1, r1, #0x540           ; 0224BB88 151d81e2
	str      lr, [sp]                 ; 0224BB8C 00e08de5
	str      ip, [sp, #4]             ; 0224BB90 04c08de5
	str      lr, [sp, #8]             ; 0224BB94 08e08de5
	str      lr, [sp, #0x10]          ; 0224BB98 10e08de5
	str      r3, [sp, #0x14]          ; 0224BB9C 14308de5
	strh     r3, [sp, #0x1a]          ; 0224BBA0 ba31cde1
	strh     lr, [sp, #0x1c]          ; 0224BBA4 bce1cde1
	strh     r3, [sp, #0x20]          ; 0224BBA8 b032cde1
	strh     r7, [sp, #0x22]          ; 0224BBAC b272cde1
	strh     r3, [sp, #0x24]          ; 0224BBB0 b432cde1
	strh     lr, [sp, #0x28]          ; 0224BBB4 b8e2cde1
	strh     lr, [sp, #0x2a]          ; 0224BBB8 bae2cde1
	strh     lr, [sp, #0x2c]          ; 0224BBBC bce2cde1
	bl       MsgCopyStringPack1       ; 0224BBC0 6bfef9eb
	ldr      r1, [r4]                 ; 0224BBC4 001094e5
	add      r0, sp, #0               ; 0224BBC8 00008de2
	add      r1, r1, #0x540           ; 0224BBCC 151d81e2
	str      r1, [sp, #0x3c]          ; 0224BBD0 3c108de5
	bl       Sub_02092ECC             ; 0224BBD4 bc1cf9eb
	ldr      r0, [r4]                 ; 0224BBD8 000094e5
	str      r6, [r0, #0xa4]          ; 0224BBDC a46080e5
	bl       Sub_02092EF8             ; 0224BBE0 c41cf9eb
	ldr      r0, [r4]                 ; 0224BBE4 000094e5
	strh     r5, [r0, #2]             ; 0224BBE8 b250c0e1
	add      sp, sp, #0x48            ; 0224BBEC 48d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0224BBF0 f880bde8
	.word    0x00000202          ; 0224BBF4
	; func pointer -> Sub_0224BC04
	.word    0x0224BC04          ; 0224BBF8
	.word    0x02263D90          ; 0224BBFC
	.word    0x00001003          ; 0224BC00


Sub_0224BC04::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224BC04, 0x284 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0224BC04 f04f2de9
	sub      sp, sp, #0xc             ; 0224BC08 0cd04de2
	add      r0, sp, #8               ; 0224BC0C 08008de2
	add      r1, sp, #6               ; 0224BC10 06108de2
	add      r2, sp, #4               ; 0224BC14 04208de2
	mov      r7, #0                   ; 0224BC18 0070a0e3
	bl       Sub_0209310C             ; 0224BC1C 3a1df9eb
	ldr      r4, [pc, #0x250]         ; 0224BC20 50429fe5
	ldr      r0, [r4]                 ; 0224BC24 000094e5
	ldrsh    r0, [r0, #2]             ; 0224BC28 f200d0e1
	cmp      r0, #0                   ; 0224BC2C 000050e3
	bne      .loc_0224BD34            ; 0224BC30 3f00001a
	ldrsh    r0, [sp, #8]             ; 0224BC34 f800dde1
	mov      sb, r7                   ; 0224BC38 0790a0e1
	cmp      r0, #0                   ; 0224BC3C 000050e3
	addle    sp, sp, #0xc             ; 0224BC40 0cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224BC44 f08fbdd8
	ldr      r6, [pc, #0x22c]         ; 0224BC48 2c629fe5
	mov      fp, #0x14                ; 0224BC4C 14b0a0e3
.loc_0224BC50:
	ldrsh    r0, [sp, #6]             ; 0224BC50 f600dde1
	ldr      r1, [r4]                 ; 0224BC54 001094e5
	ldr      r1, [r1, #0xa4]          ; 0224BC58 a41091e5
	add      r0, sb, r0               ; 0224BC5C 000089e0
	lsl      r0, r0, #1               ; 0224BC60 8000a0e1
	ldrsh    r5, [r1, r0]             ; 0224BC64 f05091e1
	cmp      r5, #0                   ; 0224BC68 000055e3
	blt      .loc_0224BD14            ; 0224BC6C 280000ba
	mov      r0, r5                   ; 0224BC70 0500a0e1
	mov      sl, r7                   ; 0224BC74 07a0a0e1
	bl       InventoryGetCountB       ; 0224BC78 cf85f9eb
	cmp      r0, #9                   ; 0224BC7C 090050e3
	mov      r0, r5                   ; 0224BC80 0500a0e1
	movge    sl, #1                   ; 0224BC84 01a0a0a3
	bl       ItemGetRecord            ; 0224BC88 1583f9eb
	mov      r8, r0                   ; 0224BC8C 0080a0e1
	bl       BitsGet                  ; 0224BC90 e486f9eb
	ldr      r1, [r8, #8]             ; 0224BC94 081098e5
	cmp      r1, r0                   ; 0224BC98 000051e1
	mov      r0, sb                   ; 0224BC9C 0900a0e1
	mov      r1, #0xc                 ; 0224BCA0 0c10a0e3
	movhi    sl, #1                   ; 0224BCA4 01a0a083
	bl       Sub_0209320C             ; 0224BCA8 571df9eb
	mov      r0, r5                   ; 0224BCAC 0500a0e1
	bl       ItemGetRecord            ; 0224BCB0 0b83f9eb
	ldrsh    r0, [r0, #4]             ; 0224BCB4 f400d0e1
	bl       MsgGetStringBank7        ; 0224BCB8 ede9faeb
	str      r0, [sp]                 ; 0224BCBC 00008de5
	mov      r0, sb                   ; 0224BCC0 0900a0e1
	mov      r1, r7                   ; 0224BCC4 0710a0e1
	mov      r2, #0x18                ; 0224BCC8 1820a0e3
	mov      r3, sl                   ; 0224BCCC 0a30a0e1
	bl       Sub_02093398             ; 0224BCD0 b01df9eb
	smlabb   r8, sb, fp, r6           ; 0224BCD4 896b08e1
	mov      r0, r8                   ; 0224BCD8 0800a0e1
	mov      r1, r7                   ; 0224BCDC 0710a0e1
	mov      r2, #0x14                ; 0224BCE0 1420a0e3
	bl       MiCpuFill8               ; 0224BCE4 a7f0f6eb
	mov      r0, r5                   ; 0224BCE8 0500a0e1
	bl       ItemGetRecord            ; 0224BCEC fc82f9eb
	ldr      r0, [r0, #8]             ; 0224BCF0 080090e5
	mov      r1, r8                   ; 0224BCF4 0810a0e1
	bl       Sub_02093420             ; 0224BCF8 c81df9eb
	mov      r3, sl                   ; 0224BCFC 0a30a0e1
	mov      r0, sb                   ; 0224BD00 0900a0e1
	mov      r1, #1                   ; 0224BD04 0110a0e3
	mov      r2, #0x98                ; 0224BD08 9820a0e3
	str      r8, [sp]                 ; 0224BD0C 00808de5
	bl       Sub_02093398             ; 0224BD10 a01df9eb
.loc_0224BD14:
	ldrsh    r1, [sp, #8]             ; 0224BD14 f810dde1
	add      r0, sb, #1               ; 0224BD18 010089e2
	lsl      r0, r0, #0x10            ; 0224BD1C 0008a0e1
	cmp      r1, r0, asr #16          ; 0224BD20 400851e1
	asr      sb, r0, #0x10            ; 0224BD24 4098a0e1
	bgt      .loc_0224BC50            ; 0224BD28 c8ffffca
	add      sp, sp, #0xc             ; 0224BD2C 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224BD30 f08fbde8
.loc_0224BD34:
	mov      r0, #2                   ; 0224BD34 0200a0e3
	mov      r1, #0xc8                ; 0224BD38 c810a0e3
	bl       Sub_0209376C             ; 0224BD3C 8a1ef9eb
	ldrsh    r0, [sp, #8]             ; 0224BD40 f800dde1
	mov      sb, r7                   ; 0224BD44 0790a0e1
	cmp      r0, #0                   ; 0224BD48 000050e3
	addle    sp, sp, #0xc             ; 0224BD4C 0cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224BD50 f08fbdd8
	mov      fp, #8                   ; 0224BD54 08b0a0e3
	mov      r5, #1                   ; 0224BD58 0150a0e3
.loc_0224BD5C:
	ldrsh    r0, [sp, #6]             ; 0224BD5C f600dde1
	ldr      r1, [r4]                 ; 0224BD60 001094e5
	ldr      r1, [r1, #0xa4]          ; 0224BD64 a41091e5
	add      r0, sb, r0               ; 0224BD68 000089e0
	lsl      r0, r0, #1               ; 0224BD6C 8000a0e1
	ldrsh    sl, [r1, r0]             ; 0224BD70 f0a091e1
	cmp      sl, #0                   ; 0224BD74 00005ae3
	blt      .loc_0224BE58            ; 0224BD78 360000ba
	mov      r0, sb                   ; 0224BD7C 0900a0e1
	mov      r1, #0xc                 ; 0224BD80 0c10a0e3
	bl       Sub_0209320C             ; 0224BD84 201df9eb
	mov      r0, sl                   ; 0224BD88 0a00a0e1
	bl       ItemGetRecord            ; 0224BD8C d482f9eb
	ldrsh    r0, [r0, #4]             ; 0224BD90 f400d0e1
	bl       MsgGetStringBank7        ; 0224BD94 b6e9faeb
	str      r0, [sp]                 ; 0224BD98 00008de5
	mov      r0, sb                   ; 0224BD9C 0900a0e1
	mov      r1, r7                   ; 0224BDA0 0710a0e1
	mov      r2, #0x18                ; 0224BDA4 1820a0e3
	mov      r3, r7                   ; 0224BDA8 0730a0e1
	bl       Sub_02093398             ; 0224BDAC 791df9eb
	ldr      r0, [pc, #0xc8]          ; 0224BDB0 c8009fe5
	mov      r1, r7                   ; 0224BDB4 0710a0e1
	add      r8, r0, sb, lsl #3       ; 0224BDB8 898180e0
	mov      r0, r8                   ; 0224BDBC 0800a0e1
	mov      r2, fp                   ; 0224BDC0 0b20a0e1
	bl       MiCpuFill8               ; 0224BDC4 6ff0f6eb
	mov      r0, sl                   ; 0224BDC8 0a00a0e1
	bl       InventoryGetCountB       ; 0224BDCC 7a85f9eb
	mov      r6, r0                   ; 0224BDD0 0060a0e1
	mov      r0, sl                   ; 0224BDD4 0a00a0e1
	bl       Sub_020AEDA8             ; 0224BDD8 f28bf9eb
	sub      r0, r6, r0               ; 0224BDDC 000046e0
	lsl      r0, r0, #0x10            ; 0224BDE0 0008a0e1
	asr      r0, r0, #0x10            ; 0224BDE4 4008a0e1
	mov      r1, r8                   ; 0224BDE8 0810a0e1
	mov      r2, r5                   ; 0224BDEC 0520a0e1
	bl       Sub_02093534             ; 0224BDF0 cf1df9eb
	mov      r0, sb                   ; 0224BDF4 0900a0e1
	mov      r1, r5                   ; 0224BDF8 0510a0e1
	mov      r2, #0x98                ; 0224BDFC 9820a0e3
	mov      r3, r7                   ; 0224BE00 0730a0e1
	str      r8, [sp]                 ; 0224BE04 00808de5
	bl       Sub_02093398             ; 0224BE08 621df9eb
	ldr      r0, [pc, #0x70]          ; 0224BE0C 70009fe5
	mov      r1, r7                   ; 0224BE10 0710a0e1
	add      r6, r0, sb, lsl #3       ; 0224BE14 896180e0
	mov      r0, r6                   ; 0224BE18 0600a0e1
	mov      r2, fp                   ; 0224BE1C 0b20a0e1
	bl       MiCpuFill8               ; 0224BE20 58f0f6eb
	mov      r0, sl                   ; 0224BE24 0a00a0e1
	bl       InventoryGetCountB       ; 0224BE28 6385f9eb
	lsl      r0, r0, #0x10            ; 0224BE2C 0008a0e1
	asr      r0, r0, #0x10            ; 0224BE30 4008a0e1
	mov      r1, r6                   ; 0224BE34 0610a0e1
	mov      r2, r5                   ; 0224BE38 0520a0e1
	bl       Sub_02093534             ; 0224BE3C bc1df9eb
	mov      r0, sb                   ; 0224BE40 0900a0e1
	mov      r1, #2                   ; 0224BE44 0210a0e3
	mov      r2, #0xc0                ; 0224BE48 c020a0e3
	mov      r3, r7                   ; 0224BE4C 0730a0e1
	str      r6, [sp]                 ; 0224BE50 00608de5
	bl       Sub_02093398             ; 0224BE54 4f1df9eb
.loc_0224BE58:
	ldrsh    r1, [sp, #8]             ; 0224BE58 f810dde1
	add      r0, sb, #1               ; 0224BE5C 010089e2
	lsl      r0, r0, #0x10            ; 0224BE60 0008a0e1
	cmp      r1, r0, asr #16          ; 0224BE64 400851e1
	asr      sb, r0, #0x10            ; 0224BE68 4098a0e1
	bgt      .loc_0224BD5C            ; 0224BE6C baffffca
	add      sp, sp, #0xc             ; 0224BE70 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224BE74 f08fbde8
	.word    0x02263D90          ; 0224BE78
	.word    0x02263C28          ; 0224BE7C
	.word    0x02263A30          ; 0224BE80
	.word    0x022639A0          ; 0224BE84


Sub_0224BE88::
; Leaf function (calls nothing)
; arm at 0x0224BE88, 0xE4 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0224BE88 f8402de9
	sub      sp, sp, #0x48            ; 0224BE8C 48d04de2
	ldr      r4, [pc, #0xc8]          ; 0224BE90 c8409fe5
	mov      r7, r0                   ; 0224BE94 0070a0e1
	mov      r0, r4                   ; 0224BE98 0400a0e1
	mov      r6, r1                   ; 0224BE9C 0160a0e1
	mov      r5, r2                   ; 0224BEA0 0250a0e1
	bl       Sub_02092E88             ; 0224BEA4 f71bf9eb
	add      r0, r4, #0x78            ; 0224BEA8 780084e2
	mov      lr, #0                   ; 0224BEAC 00e0a0e3
	mov      r3, #1                   ; 0224BEB0 0130a0e3
	mov      r1, #4                   ; 0224BEB4 0410a0e3
	; func pointer
	ldr      ip, [pc, #0xa4]          ; 0224BEB8 a4c09fe5
	mov      r2, #0x40                ; 0224BEBC 4020a0e3
	strh     r2, [sp, #0x1e]          ; 0224BEC0 be21cde1
	strh     r0, [sp, #0x34]          ; 0224BEC4 b403cde1
	cmp      r5, #0                   ; 0224BEC8 000055e3
	moveq    r0, #0x1000              ; 0224BECC 010aa003
	streq    r0, [sp, #0x30]          ; 0224BED0 30008d05
	addne    r0, r4, #0xe00           ; 0224BED4 0e0c8412
	strh     r4, [sp, #0x18]          ; 0224BED8 b841cde1
	strne    r0, [sp, #0x30]          ; 0224BEDC 30008d15
	ldr      r4, [pc, #0x80]          ; 0224BEE0 80409fe5
	strh     r1, [sp, #0x26]          ; 0224BEE4 b612cde1
	ldr      r1, [r4]                 ; 0224BEE8 001094e5
	mov      r0, #0x4d                ; 0224BEEC 4d00a0e3
	mov      r2, #2                   ; 0224BEF0 0220a0e3
	add      r1, r1, #0x540           ; 0224BEF4 151d81e2
	str      lr, [sp]                 ; 0224BEF8 00e08de5
	str      ip, [sp, #4]             ; 0224BEFC 04c08de5
	str      lr, [sp, #8]             ; 0224BF00 08e08de5
	str      lr, [sp, #0x10]          ; 0224BF04 10e08de5
	str      r3, [sp, #0x14]          ; 0224BF08 14308de5
	strh     r3, [sp, #0x1a]          ; 0224BF0C ba31cde1
	strh     lr, [sp, #0x1c]          ; 0224BF10 bce1cde1
	strh     r3, [sp, #0x20]          ; 0224BF14 b032cde1
	strh     r7, [sp, #0x22]          ; 0224BF18 b272cde1
	strh     r3, [sp, #0x24]          ; 0224BF1C b432cde1
	strh     lr, [sp, #0x28]          ; 0224BF20 b8e2cde1
	strh     lr, [sp, #0x2a]          ; 0224BF24 bae2cde1
	strh     r3, [sp, #0x2c]          ; 0224BF28 bc32cde1
	bl       MsgCopyStringPack1       ; 0224BF2C 90fdf9eb
	ldr      r1, [r4]                 ; 0224BF30 001094e5
	add      r0, sp, #0               ; 0224BF34 00008de2
	add      r1, r1, #0x540           ; 0224BF38 151d81e2
	str      r1, [sp, #0x3c]          ; 0224BF3C 3c108de5
	bl       Sub_02092ECC             ; 0224BF40 e11bf9eb
	ldr      r0, [r4]                 ; 0224BF44 000094e5
	str      r6, [r0, #0xa4]          ; 0224BF48 a46080e5
	bl       Sub_02092EF8             ; 0224BF4C e91bf9eb
	ldr      r0, [r4]                 ; 0224BF50 000094e5
	strh     r5, [r0, #2]             ; 0224BF54 b250c0e1
	add      sp, sp, #0x48            ; 0224BF58 48d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0224BF5C f880bde8
	.word    0x00000202          ; 0224BF60
	; func pointer -> Sub_0224BF6C
	.word    0x0224BF6C          ; 0224BF64
	.word    0x02263D90          ; 0224BF68


Sub_0224BF6C::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224BF6C, 0x228 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0224BF6C f04f2de9
	sub      sp, sp, #0xc             ; 0224BF70 0cd04de2
	add      r0, sp, #8               ; 0224BF74 08008de2
	add      r1, sp, #6               ; 0224BF78 06108de2
	add      r2, sp, #4               ; 0224BF7C 04208de2
	mov      r8, #0                   ; 0224BF80 0080a0e3
	bl       Sub_0209310C             ; 0224BF84 601cf9eb
	ldr      r5, [pc, #0x1f8]         ; 0224BF88 f8519fe5
	ldr      r0, [r5]                 ; 0224BF8C 000095e5
	ldrsh    r0, [r0, #2]             ; 0224BF90 f200d0e1
	cmp      r0, #0                   ; 0224BF94 000050e3
	bne      .loc_0224C054            ; 0224BF98 2d00001a
	ldrsh    r0, [sp, #8]             ; 0224BF9C f800dde1
	mov      r4, r8                   ; 0224BFA0 0840a0e1
	cmp      r0, #0                   ; 0224BFA4 000050e3
	addle    sp, sp, #0xc             ; 0224BFA8 0cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224BFAC f08fbdd8
	mov      r6, #0x18                ; 0224BFB0 1860a0e3
.loc_0224BFB4:
	ldrsh    r0, [sp, #6]             ; 0224BFB4 f600dde1
	ldr      r1, [r5]                 ; 0224BFB8 001095e5
	add      r0, r4, r0               ; 0224BFBC 000084e0
	ldr      r1, [r1, #0xa4]          ; 0224BFC0 a41091e5
	lsl      r0, r0, #1               ; 0224BFC4 8000a0e1
	ldrsh    sb, [r1, r0]             ; 0224BFC8 f09091e1
	cmp      sb, #0                   ; 0224BFCC 000059e3
	blt      .loc_0224C034            ; 0224BFD0 170000ba
	mov      r0, sb                   ; 0224BFD4 0900a0e1
	bl       Sub_020E27C4             ; 0224BFD8 f959faeb
	ldr      r0, [r0, #0xc]           ; 0224BFDC 0c0090e5
	bl       SpeciesGetInfo           ; 0224BFE0 fc81f9eb
	mov      r7, r0                   ; 0224BFE4 0070a0e1
	mov      r0, sb                   ; 0224BFE8 0900a0e1
	bl       InventoryGetCountB       ; 0224BFEC f284f9eb
	bl       BitsGet                  ; 0224BFF0 0c86f9eb
	mov      r0, sb                   ; 0224BFF4 0900a0e1
	bl       ItemGetRecord            ; 0224BFF8 3982f9eb
	ldr      r1, [r7]                 ; 0224BFFC 001097e5
	mov      r0, r4                   ; 0224C000 0400a0e1
	ldrsb    r1, [r1, #3]             ; 0224C004 d310d1e1
	bl       Sub_0209320C             ; 0224C008 7f1cf9eb
	mov      r0, sb                   ; 0224C00C 0900a0e1
	bl       ItemGetRecord            ; 0224C010 3382f9eb
	ldrsh    r0, [r0, #4]             ; 0224C014 f400d0e1
	bl       MsgGetStringBank7        ; 0224C018 15e9faeb
	str      r0, [sp]                 ; 0224C01C 00008de5
	mov      r0, r4                   ; 0224C020 0400a0e1
	mov      r1, r8                   ; 0224C024 0810a0e1
	mov      r2, r6                   ; 0224C028 0620a0e1
	mov      r3, r8                   ; 0224C02C 0830a0e1
	bl       Sub_02093398             ; 0224C030 d81cf9eb
.loc_0224C034:
	ldrsh    r1, [sp, #8]             ; 0224C034 f810dde1
	add      r0, r4, #1               ; 0224C038 010084e2
	lsl      r0, r0, #0x10            ; 0224C03C 0008a0e1
	cmp      r1, r0, asr #16          ; 0224C040 400851e1
	asr      r4, r0, #0x10            ; 0224C044 4048a0e1
	bgt      .loc_0224BFB4            ; 0224C048 d9ffffca
	add      sp, sp, #0xc             ; 0224C04C 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224C050 f08fbde8
.loc_0224C054:
	ldrsh    r0, [sp, #8]             ; 0224C054 f800dde1
	mov      r4, r8                   ; 0224C058 0840a0e1
	cmp      r0, #0                   ; 0224C05C 000050e3
	addle    sp, sp, #0xc             ; 0224C060 0cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224C064 f08fbdd8
	; ptr 0x02261150
	ldr      r7, [pc, #0x11c]         ; 0224C068 1c719fe5
	ldr      r6, [pc, #0x11c]         ; 0224C06C 1c619fe5
	mov      fp, #1                   ; 0224C070 01b0a0e3
.loc_0224C074:
	ldr      r1, [r5]                 ; 0224C074 001095e5
	ldrsh    r0, [sp, #6]             ; 0224C078 f600dde1
	ldr      r1, [r1, #0xa4]          ; 0224C07C a41091e5
	add      r0, r4, r0               ; 0224C080 000084e0
	lsl      r0, r0, #1               ; 0224C084 8000a0e1
	ldrsh    sl, [r1, r0]             ; 0224C088 f0a091e1
	cmp      sl, #0                   ; 0224C08C 00005ae3
	blt      .loc_0224C168            ; 0224C090 340000ba
	mov      sb, fp                   ; 0224C094 0b90a0e1
	mov      r0, sl                   ; 0224C098 0a00a0e1
	bl       Sub_0210CE1C             ; 0224C09C 5e03fbeb
	cmp      r0, #0                   ; 0224C0A0 000050e3
	movne    sb, r8                   ; 0224C0A4 0890a011
	cmp      sb, #0                   ; 0224C0A8 000059e3
	bne      .loc_0224C0FC            ; 0224C0AC 1200001a
	mov      r0, sl                   ; 0224C0B0 0a00a0e1
	bl       Sub_0210CF30             ; 0224C0B4 9d03fbeb
	cmp      r0, #0                   ; 0224C0B8 000050e3
	blt      .loc_0224C0D8            ; 0224C0BC 050000ba
	mov      r0, sl                   ; 0224C0C0 0a00a0e1
	bl       Sub_0210CF30             ; 0224C0C4 9903fbeb
	lsl      r0, r0, #0x10            ; 0224C0C8 0008a0e1
	asr      r1, r0, #0x10            ; 0224C0CC 4018a0e1
	mov      r0, r4                   ; 0224C0D0 0400a0e1
	b        .loc_0224C0E0            ; 0224C0D4 010000ea
.loc_0224C0D8:
	mov      r0, r4                   ; 0224C0D8 0400a0e1
	mov      r1, #9                   ; 0224C0DC 0910a0e3
.loc_0224C0E0:
	bl       Sub_0209320C             ; 0224C0E0 491cf9eb
	mov      r0, sl                   ; 0224C0E4 0a00a0e1
	bl       ItemGetRecord            ; 0224C0E8 fd81f9eb
	ldrsh    r0, [r0, #4]             ; 0224C0EC f400d0e1
	bl       MsgGetStringBank7        ; 0224C0F0 dfe8faeb
	str      r0, [sp]                 ; 0224C0F4 00008de5
	b        .loc_0224C10C            ; 0224C0F8 030000ea
.loc_0224C0FC:
	mov      r0, r4                   ; 0224C0FC 0400a0e1
	mov      r1, #0x24                ; 0224C100 2410a0e3
	bl       Sub_0209320C             ; 0224C104 401cf9eb
	str      r7, [sp]                 ; 0224C108 00708de5
.loc_0224C10C:
	mov      r0, r4                   ; 0224C10C 0400a0e1
	mov      r1, r8                   ; 0224C110 0810a0e1
	mov      r2, #0x18                ; 0224C114 1820a0e3
	mov      r3, r8                   ; 0224C118 0830a0e1
	bl       Sub_02093398             ; 0224C11C 9d1cf9eb
	add      sb, r6, r4, lsl #3       ; 0224C120 849186e0
	mov      r0, sb                   ; 0224C124 0900a0e1
	mov      r1, r8                   ; 0224C128 0810a0e1
	mov      r2, #8                   ; 0224C12C 0820a0e3
	bl       MiCpuFill8               ; 0224C130 94eff6eb
	mov      r0, sl                   ; 0224C134 0a00a0e1
	bl       InventoryGetCountB       ; 0224C138 9f84f9eb
	lsl      r0, r0, #0x10            ; 0224C13C 0008a0e1
	asr      r0, r0, #0x10            ; 0224C140 4008a0e1
	mov      r1, sb                   ; 0224C144 0910a0e1
	mov      r2, #1                   ; 0224C148 0120a0e3
	bl       Sub_02093534             ; 0224C14C f81cf9eb
	mov      r0, r4                   ; 0224C150 0400a0e1
	mov      r1, #2                   ; 0224C154 0210a0e3
	mov      r2, #0x88                ; 0224C158 8820a0e3
	mov      r3, r8                   ; 0224C15C 0830a0e1
	str      sb, [sp]                 ; 0224C160 00908de5
	bl       Sub_02093398             ; 0224C164 8b1cf9eb
.loc_0224C168:
	add      r0, r4, #1               ; 0224C168 010084e2
	lsl      r0, r0, #0x10            ; 0224C16C 0008a0e1
	asr      r4, r0, #0x10            ; 0224C170 4048a0e1
	ldrsh    r1, [sp, #8]             ; 0224C174 f810dde1
	cmp      r1, r0, asr #16          ; 0224C178 400851e1
	bgt      .loc_0224C074            ; 0224C17C bcffffca
	add      sp, sp, #0xc             ; 0224C180 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224C184 f08fbde8
	.word    0x02263D90          ; 0224C188
	.word    0x02261150          ; 0224C18C
	.word    0x02263A60          ; 0224C190


Sub_0224C194::
; Leaf function (calls nothing)
; arm at 0x0224C194, 0x100 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0224C194 f8432de9
	sub      sp, sp, #0x48            ; 0224C198 48d04de2
	ldr      r4, [pc, #0xe0]          ; 0224C19C e0409fe5
	mov      r8, r0                   ; 0224C1A0 0080a0e1
	mov      r0, r4                   ; 0224C1A4 0400a0e1
	mov      r7, r1                   ; 0224C1A8 0170a0e1
	mov      r6, r2                   ; 0224C1AC 0260a0e1
	mov      r5, r3                   ; 0224C1B0 0350a0e1
	bl       Sub_02092E88             ; 0224C1B4 331bf9eb
	mov      sb, #0                   ; 0224C1B8 0090a0e3
	mov      ip, #1                   ; 0224C1BC 01c0a0e3
	ldr      r0, [pc, #0xc0]          ; 0224C1C0 c0009fe5
	add      r1, r4, #0x78            ; 0224C1C4 781084e2
	strh     r4, [sp, #0x18]          ; 0224C1C8 b841cde1
	; func pointer
	ldr      lr, [pc, #0xb8]          ; 0224C1CC b8e09fe5
	mov      r2, #4                   ; 0224C1D0 0420a0e3
	mov      r3, #0x40                ; 0224C1D4 4030a0e3
	strh     r2, [sp, #0x26]          ; 0224C1D8 b622cde1
	ldr      r4, [pc, #0xac]          ; 0224C1DC ac409fe5
	strh     r1, [sp, #0x34]          ; 0224C1E0 b413cde1
	ldr      r1, [r4]                 ; 0224C1E4 001094e5
	str      r0, [sp, #0x30]          ; 0224C1E8 30008de5
	cmp      r6, #0                   ; 0224C1EC 000056e3
	moveq    r0, #6                   ; 0224C1F0 0600a003
	strheq   r0, [sp, #0x2c]          ; 0224C1F4 bc02cd01
	subne    r0, r0, #0xc             ; 0224C1F8 0c004012
	strne    r0, [sp, #0x30]          ; 0224C1FC 30008d15
	mov      r0, #0x4d                ; 0224C200 4d00a0e3
	mov      r2, #2                   ; 0224C204 0220a0e3
	add      r1, r1, #0x540           ; 0224C208 151d81e2
	str      sb, [sp]                 ; 0224C20C 00908de5
	str      lr, [sp, #4]             ; 0224C210 04e08de5
	str      sb, [sp, #8]             ; 0224C214 08908de5
	str      sb, [sp, #0x10]          ; 0224C218 10908de5
	str      ip, [sp, #0x14]          ; 0224C21C 14c08de5
	strh     ip, [sp, #0x1a]          ; 0224C220 bac1cde1
	strh     sb, [sp, #0x1c]          ; 0224C224 bc91cde1
	strh     r3, [sp, #0x1e]          ; 0224C228 be31cde1
	strh     ip, [sp, #0x20]          ; 0224C22C b0c2cde1
	strh     r8, [sp, #0x22]          ; 0224C230 b282cde1
	strh     ip, [sp, #0x24]          ; 0224C234 b4c2cde1
	strh     sb, [sp, #0x28]          ; 0224C238 b892cde1
	strh     sb, [sp, #0x2a]          ; 0224C23C ba92cde1
	strhne   sb, [sp, #0x2c]          ; 0224C240 bc92cd11
	bl       MsgCopyStringPack1       ; 0224C244 cafcf9eb
	ldr      r1, [r4]                 ; 0224C248 001094e5
	add      r0, sp, #0               ; 0224C24C 00008de2
	add      r1, r1, #0x540           ; 0224C250 151d81e2
	str      r1, [sp, #0x3c]          ; 0224C254 3c108de5
	bl       Sub_02092ECC             ; 0224C258 1b1bf9eb
	ldr      r0, [r4]                 ; 0224C25C 000094e5
	str      r7, [r0, #0xa4]          ; 0224C260 a47080e5
	bl       Sub_02092EF8             ; 0224C264 231bf9eb
	ldr      r0, [r4]                 ; 0224C268 000094e5
	strh     r6, [r0, #2]             ; 0224C26C b260c0e1
	ldr      r0, [r4]                 ; 0224C270 000094e5
	add      r0, r0, #0x400           ; 0224C274 010b80e2
	strh     r5, [r0, #0x5e]          ; 0224C278 be55c0e1
	add      sp, sp, #0x48            ; 0224C27C 48d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0224C280 f883bde8
	.word    0x00000202          ; 0224C284
	.word    0x00001018          ; 0224C288
	; func pointer -> Sub_0224C294
	.word    0x0224C294          ; 0224C28C
	.word    0x02263D90          ; 0224C290


Sub_0224C294::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224C294, 0x29C bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0224C294 f04f2de9
	sub      sp, sp, #0xc             ; 0224C298 0cd04de2
	add      r0, sp, #8               ; 0224C29C 08008de2
	add      r1, sp, #6               ; 0224C2A0 06108de2
	add      r2, sp, #4               ; 0224C2A4 04208de2
	mov      fp, #0                   ; 0224C2A8 00b0a0e3
	bl       Sub_0209310C             ; 0224C2AC 961bf9eb
	ldrsh    r0, [sp, #8]             ; 0224C2B0 f800dde1
	mov      sb, fp                   ; 0224C2B4 0b90a0e1
	cmp      r0, #0                   ; 0224C2B8 000050e3
	addle    sp, sp, #0xc             ; 0224C2BC 0cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224C2C0 f08fbdd8
	ldr      r4, [pc, #0x254]         ; 0224C2C4 54429fe5
	mvn      r5, #0                   ; 0224C2C8 0050e0e3
.loc_0224C2CC:
	ldrsh    r0, [sp, #6]             ; 0224C2CC f600dde1
	ldr      r2, [r4]                 ; 0224C2D0 002094e5
	mov      r7, #0                   ; 0224C2D4 0070a0e3
	add      r0, sb, r0               ; 0224C2D8 000089e0
	ldr      r1, [r2, #0xa4]          ; 0224C2DC a41092e5
	lsl      r0, r0, #1               ; 0224C2E0 8000a0e1
	ldrsh    r6, [r1, r0]             ; 0224C2E4 f06091e1
	cmp      r6, #0                   ; 0224C2E8 000056e3
	blt      .loc_0224C500            ; 0224C2EC 830000ba
	add      r0, r2, #0x400           ; 0224C2F0 010b82e2
	ldrsh    r0, [r0, #0x5e]          ; 0224C2F4 fe05d0e1
	mov      r1, r7                   ; 0224C2F8 0710a0e1
	mov      r2, r6                   ; 0224C2FC 0620a0e1
	bl       Sub_020CBC38             ; 0224C300 4cfef9eb
	ldr      r1, [r4]                 ; 0224C304 001094e5
	cmp      r0, #9                   ; 0224C308 090050e3
	ldrsh    r1, [r1, #2]             ; 0224C30C f210d1e1
	movgt    r7, #1                   ; 0224C310 0170a0c3
	movgt    r0, #9                   ; 0224C314 0900a0c3
	cmp      r1, #0                   ; 0224C318 000051e3
	beq      .loc_0224C348            ; 0224C31C 0900000a
	add      r0, r0, #1               ; 0224C320 010080e2
	lsl      r0, r0, #0x10            ; 0224C324 0008a0e1
	asr      r1, r0, #0x10            ; 0224C328 4018a0e1
	mov      r0, r6                   ; 0224C32C 0600a0e1
	mov      r2, #0                   ; 0224C330 0020a0e3
	bl       Sub_020CBB74             ; 0224C334 0efef9eb
	mov      r8, r0                   ; 0224C338 0080a0e1
	bl       BitsGet                  ; 0224C33C 3985f9eb
	cmp      r8, r0                   ; 0224C340 000058e1
	movgt    r7, #1                   ; 0224C344 0170a0c3
.loc_0224C348:
	mov      r0, sb                   ; 0224C348 0900a0e1
	mov      r1, #0xe                 ; 0224C34C 0e10a0e3
	bl       Sub_0209320C             ; 0224C350 ad1bf9eb
	ldr      r0, [r4]                 ; 0224C354 000094e5
	ldrsh    r0, [r0, #2]             ; 0224C358 f200d0e1
	cmp      r0, #0                   ; 0224C35C 000050e3
	bne      .loc_0224C3AC            ; 0224C360 1100001a
	mov      r0, r6                   ; 0224C364 0600a0e1
	mov      r1, #0                   ; 0224C368 0010a0e3
	bl       Sub_020CBC10             ; 0224C36C 27fef9eb
	mov      r1, r0                   ; 0224C370 0010a0e1
	mov      r0, sb                   ; 0224C374 0900a0e1
	bl       Sub_02093228             ; 0224C378 aa1bf9eb
	mov      r0, r6                   ; 0224C37C 0600a0e1
	mov      r1, #1                   ; 0224C380 0110a0e3
	bl       Sub_020CBC10             ; 0224C384 21fef9eb
	mov      r1, r0                   ; 0224C388 0010a0e1
	mov      r0, sb                   ; 0224C38C 0900a0e1
	bl       Sub_02093244             ; 0224C390 ab1bf9eb
	mov      r0, r6                   ; 0224C394 0600a0e1
	mov      r1, #2                   ; 0224C398 0210a0e3
	bl       Sub_020CBC10             ; 0224C39C 1bfef9eb
	mov      r1, r0                   ; 0224C3A0 0010a0e1
	mov      r0, sb                   ; 0224C3A4 0900a0e1
	b        .loc_0224C3CC            ; 0224C3A8 070000ea
.loc_0224C3AC:
	mov      r0, sb                   ; 0224C3AC 0900a0e1
	mov      r1, r5                   ; 0224C3B0 0510a0e1
	bl       Sub_02093228             ; 0224C3B4 9b1bf9eb
	mov      r0, sb                   ; 0224C3B8 0900a0e1
	mov      r1, r5                   ; 0224C3BC 0510a0e1
	bl       Sub_02093244             ; 0224C3C0 9f1bf9eb
	mov      r0, sb                   ; 0224C3C4 0900a0e1
	mov      r1, r5                   ; 0224C3C8 0510a0e1
.loc_0224C3CC:
	bl       Sub_02093260             ; 0224C3CC a31bf9eb
	add      r0, sb, #0x67            ; 0224C3D0 670089e2
	add      r1, r0, #0xa00           ; 0224C3D4 0a1c80e2
	ldrsh    r0, [sp, #6]             ; 0224C3D8 f600dde1
	add      r0, r1, r0               ; 0224C3DC 000081e0
	bl       MsgGetStringBank7        ; 0224C3E0 23e8faeb
	str      r0, [sp]                 ; 0224C3E4 00008de5
	mov      r0, sb                   ; 0224C3E8 0900a0e1
	mov      r1, #0                   ; 0224C3EC 0010a0e3
	mov      r2, #0x18                ; 0224C3F0 1820a0e3
	mov      r3, r7                   ; 0224C3F4 0730a0e1
	bl       Sub_02093398             ; 0224C3F8 e61bf9eb
	ldr      r0, [r4]                 ; 0224C3FC 000094e5
	ldrsh    r2, [sp, #6]             ; 0224C400 f620dde1
	add      r0, r0, #0x400           ; 0224C404 010b80e2
	ldrsh    r0, [r0, #0x5e]          ; 0224C408 fe05d0e1
	add      r2, sb, r2               ; 0224C40C 022089e0
	lsl      r2, r2, #0x10            ; 0224C410 0228a0e1
	mov      r1, #0                   ; 0224C414 0010a0e3
	asr      r2, r2, #0x10            ; 0224C418 4228a0e1
	bl       Sub_020CBC38             ; 0224C41C 05fef9eb
	mov      sl, r0                   ; 0224C420 00a0a0e1
	ldr      r0, [pc, #0xf8]          ; 0224C424 f8009fe5
	cmp      sl, #9                   ; 0224C428 09005ae3
	add      r8, r0, sb, lsl #3       ; 0224C42C 898180e0
	movgt    sl, #9                   ; 0224C430 09a0a0c3
	add      r0, sl, #0x39            ; 0224C434 39008ae2
	mov      r1, r8                   ; 0224C438 0810a0e1
	mov      r2, #2                   ; 0224C43C 0220a0e3
	bl       MsgCopyStringPack1       ; 0224C440 4bfcf9eb
	str      r8, [sp]                 ; 0224C444 00808de5
	mov      r0, sb                   ; 0224C448 0900a0e1
	mov      r1, #1                   ; 0224C44C 0110a0e3
	mov      r2, #0x80                ; 0224C450 8020a0e3
	mov      r3, r7                   ; 0224C454 0730a0e1
	bl       Sub_02093398             ; 0224C458 ce1bf9eb
	ldr      r1, [r4]                 ; 0224C45C 001094e5
	ldrsh    r0, [r1, #2]             ; 0224C460 f200d1e1
	cmp      r0, #0                   ; 0224C464 000050e3
	beq      .loc_0224C500            ; 0224C468 2400000a
	add      r0, r1, #0x400           ; 0224C46C 010b81e2
	ldrsh    r0, [r0, #0x5e]          ; 0224C470 fe05d0e1
	mov      r2, r6                   ; 0224C474 0620a0e1
	mov      r1, fp                   ; 0224C478 0b10a0e1
	bl       Sub_020CBC38             ; 0224C47C edfdf9eb
	cmp      r0, #9                   ; 0224C480 090050e3
	mov      r1, #0x14                ; 0224C484 1410a0e3
	ble      .loc_0224C4A4            ; 0224C488 050000da
	ldr      r0, [pc, #0x94]          ; 0224C48C 94009fe5
	mla      r6, sb, r1, r0           ; 0224C490 990126e0
	; ptr 0x02261164
	ldr      r1, [pc, #0x90]          ; 0224C494 90109fe5
	mov      r0, r6                   ; 0224C498 0600a0e1
	bl       Sprintf                  ; 0224C49C c248f7eb
	b        .loc_0224C4E8            ; 0224C4A0 100000ea
.loc_0224C4A4:
	ldr      r0, [pc, #0x7c]          ; 0224C4A4 7c009fe5
	mov      r2, #0x14                ; 0224C4A8 1420a0e3
	mla      r6, sb, r1, r0           ; 0224C4AC 990126e0
	mov      r0, r6                   ; 0224C4B0 0600a0e1
	mov      r1, fp                   ; 0224C4B4 0b10a0e1
	bl       MiCpuFill8               ; 0224C4B8 b2eef6eb
	add      r0, sl, #1               ; 0224C4BC 01008ae2
	lsl      r0, r0, #0x10            ; 0224C4C0 0008a0e1
	asr      r1, r0, #0x10            ; 0224C4C4 4018a0e1
	ldrsh    r0, [sp, #6]             ; 0224C4C8 f600dde1
	mov      r2, fp                   ; 0224C4CC 0b20a0e1
	add      r0, sb, r0               ; 0224C4D0 000089e0
	lsl      r0, r0, #0x10            ; 0224C4D4 0008a0e1
	asr      r0, r0, #0x10            ; 0224C4D8 4008a0e1
	bl       Sub_020CBB74             ; 0224C4DC a4fdf9eb
	mov      r1, r6                   ; 0224C4E0 0610a0e1
	bl       Sub_02093420             ; 0224C4E4 cd1bf9eb
.loc_0224C4E8:
	mov      r3, r7                   ; 0224C4E8 0730a0e1
	mov      r0, sb                   ; 0224C4EC 0900a0e1
	mov      r1, #2                   ; 0224C4F0 0210a0e3
	mov      r2, #0xa0                ; 0224C4F4 a020a0e3
	str      r6, [sp]                 ; 0224C4F8 00608de5
	bl       Sub_02093398             ; 0224C4FC a51bf9eb
.loc_0224C500:
	add      r0, sb, #1               ; 0224C500 010089e2
	lsl      r0, r0, #0x10            ; 0224C504 0008a0e1
	asr      sb, r0, #0x10            ; 0224C508 4098a0e1
	ldrsh    r1, [sp, #8]             ; 0224C50C f810dde1
	cmp      r1, r0, asr #16          ; 0224C510 400851e1
	bgt      .loc_0224C2CC            ; 0224C514 6cffffca
	add      sp, sp, #0xc             ; 0224C518 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224C51C f08fbde8
	.word    0x02263D90          ; 0224C520
	.word    0x02263A00          ; 0224C524
	.word    0x02263BB0          ; 0224C528
	.word    0x02261164          ; 0224C52C


Sub_0224C530::
; Leaf function (calls nothing)
; arm at 0x0224C530, 0x104 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0224C530 f0472de9
	sub      sp, sp, #0x48            ; 0224C534 48d04de2
	ldr      r4, [pc, #0xe4]          ; 0224C538 e4409fe5
	mov      r8, r0                   ; 0224C53C 0080a0e1
	mov      r0, r4                   ; 0224C540 0400a0e1
	mov      r7, r1                   ; 0224C544 0170a0e1
	mov      r6, r2                   ; 0224C548 0260a0e1
	mov      r5, r3                   ; 0224C54C 0350a0e1
	bl       Sub_02092E88             ; 0224C550 4c1af9eb
	mov      r0, #0                   ; 0224C554 0000a0e3
	mov      sb, #1                   ; 0224C558 0190a0e3
	mov      r3, #6                   ; 0224C55C 0630a0e3
	ldr      r1, [pc, #0xc0]          ; 0224C560 c0109fe5
	strh     r4, [sp, #0x18]          ; 0224C564 b841cde1
	; func pointer
	ldr      sl, [pc, #0xbc]          ; 0224C568 bca09fe5
	add      r2, r3, #0x274           ; 0224C56C 9d2f83e2
	mov      lr, #0x40                ; 0224C570 40e0a0e3
	mov      ip, #4                   ; 0224C574 04c0a0e3
	strh     r2, [sp, #0x34]          ; 0224C578 b423cde1
	ldr      r4, [pc, #0xac]          ; 0224C57C ac409fe5
	str      r1, [sp, #0x30]          ; 0224C580 30108de5
	cmp      r6, #0                   ; 0224C584 000056e3
	subne    r1, r1, #0xc             ; 0224C588 0c104112
	strh     r3, [sp, #0x2c]          ; 0224C58C bc32cde1
	strne    r1, [sp, #0x30]          ; 0224C590 30108d15
	ldr      r1, [r4]                 ; 0224C594 001094e5
	strheq   r3, [sp, #0x2c]          ; 0224C598 bc32cd01
	str      r0, [sp]                 ; 0224C59C 00008de5
	str      r0, [sp, #8]             ; 0224C5A0 08008de5
	str      r0, [sp, #0x10]          ; 0224C5A4 10008de5
	strh     r0, [sp, #0x1c]          ; 0224C5A8 bc01cde1
	strh     r0, [sp, #0x28]          ; 0224C5AC b802cde1
	strh     r0, [sp, #0x2a]          ; 0224C5B0 ba02cde1
	strhne   r0, [sp, #0x2c]          ; 0224C5B4 bc02cd11
	mov      r0, #0x4d                ; 0224C5B8 4d00a0e3
	mov      r2, #2                   ; 0224C5BC 0220a0e3
	add      r1, r1, #0x540           ; 0224C5C0 151d81e2
	str      sl, [sp, #4]             ; 0224C5C4 04a08de5
	str      sb, [sp, #0x14]          ; 0224C5C8 14908de5
	strh     sb, [sp, #0x1a]          ; 0224C5CC ba91cde1
	strh     lr, [sp, #0x1e]          ; 0224C5D0 bee1cde1
	strh     sb, [sp, #0x20]          ; 0224C5D4 b092cde1
	strh     r8, [sp, #0x22]          ; 0224C5D8 b282cde1
	strh     sb, [sp, #0x24]          ; 0224C5DC b492cde1
	strh     ip, [sp, #0x26]          ; 0224C5E0 b6c2cde1
	bl       MsgCopyStringPack1       ; 0224C5E4 e2fbf9eb
	ldr      r1, [r4]                 ; 0224C5E8 001094e5
	add      r0, sp, #0               ; 0224C5EC 00008de2
	add      r1, r1, #0x540           ; 0224C5F0 151d81e2
	str      r1, [sp, #0x3c]          ; 0224C5F4 3c108de5
	bl       Sub_02092ECC             ; 0224C5F8 331af9eb
	ldr      r0, [r4]                 ; 0224C5FC 000094e5
	str      r7, [r0, #0xa4]          ; 0224C600 a47080e5
	bl       Sub_02092EF8             ; 0224C604 3b1af9eb
	ldr      r0, [r4]                 ; 0224C608 000094e5
	strh     r6, [r0, #2]             ; 0224C60C b260c0e1
	ldr      r0, [r4]                 ; 0224C610 000094e5
	add      r0, r0, #0x400           ; 0224C614 010b80e2
	strh     r5, [r0, #0x5e]          ; 0224C618 be55c0e1
	add      sp, sp, #0x48            ; 0224C61C 48d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0224C620 f087bde8
	.word    0x00000202          ; 0224C624
	.word    0x00001018          ; 0224C628
	; func pointer -> Sub_0224C634
	.word    0x0224C634          ; 0224C62C
	.word    0x02263D90          ; 0224C630


Sub_0224C634::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224C634, 0x26C bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0224C634 f04f2de9
	sub      sp, sp, #0xc             ; 0224C638 0cd04de2
	add      r0, sp, #8               ; 0224C63C 08008de2
	add      r1, sp, #6               ; 0224C640 06108de2
	add      r2, sp, #4               ; 0224C644 04208de2
	bl       Sub_0209310C             ; 0224C648 af1af9eb
	ldrsh    r0, [sp, #8]             ; 0224C64C f800dde1
	mov      sb, #0                   ; 0224C650 0090a0e3
	cmp      r0, #0                   ; 0224C654 000050e3
	addle    sp, sp, #0xc             ; 0224C658 0cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224C65C f08fbdd8
	ldr      r4, [pc, #0x228]         ; 0224C660 28429fe5
	mvn      r5, #0                   ; 0224C664 0050e0e3
	mov      fp, #1                   ; 0224C668 01b0a0e3
.loc_0224C66C:
	ldrsh    r0, [sp, #6]             ; 0224C66C f600dde1
	ldr      r2, [r4]                 ; 0224C670 002094e5
	mov      r7, #0                   ; 0224C674 0070a0e3
	add      r0, sb, r0               ; 0224C678 000089e0
	ldr      r1, [r2, #0xa4]          ; 0224C67C a41092e5
	lsl      r0, r0, #1               ; 0224C680 8000a0e1
	ldrsh    r6, [r1, r0]             ; 0224C684 f06091e1
	cmp      r6, #0                   ; 0224C688 000056e3
	blt      .loc_0224C870            ; 0224C68C 770000ba
	add      r0, r2, #0x400           ; 0224C690 010b82e2
	ldrsh    r0, [r0, #0x5e]          ; 0224C694 fe05d0e1
	mov      r1, #1                   ; 0224C698 0110a0e3
	mov      r2, r6                   ; 0224C69C 0620a0e1
	bl       Sub_020CBC38             ; 0224C6A0 64fdf9eb
	ldr      r1, [r4]                 ; 0224C6A4 001094e5
	cmp      r0, #9                   ; 0224C6A8 090050e3
	ldrsh    r1, [r1, #2]             ; 0224C6AC f210d1e1
	movgt    r7, #1                   ; 0224C6B0 0170a0c3
	movgt    r0, #9                   ; 0224C6B4 0900a0c3
	cmp      r1, #0                   ; 0224C6B8 000051e3
	beq      .loc_0224C6E8            ; 0224C6BC 0900000a
	add      r0, r0, #1               ; 0224C6C0 010080e2
	lsl      r0, r0, #0x10            ; 0224C6C4 0008a0e1
	asr      r1, r0, #0x10            ; 0224C6C8 4018a0e1
	mov      r0, r6                   ; 0224C6CC 0600a0e1
	mov      r2, #1                   ; 0224C6D0 0120a0e3
	bl       Sub_020CBB74             ; 0224C6D4 26fdf9eb
	mov      r8, r0                   ; 0224C6D8 0080a0e1
	bl       BitsGet                  ; 0224C6DC 5184f9eb
	cmp      r8, r0                   ; 0224C6E0 000058e1
	movgt    r7, #1                   ; 0224C6E4 0170a0c3
.loc_0224C6E8:
	mov      r0, sb                   ; 0224C6E8 0900a0e1
	mov      r1, #0x10                ; 0224C6EC 1010a0e3
	bl       Sub_0209320C             ; 0224C6F0 c51af9eb
	ldr      r0, [r4]                 ; 0224C6F4 000094e5
	mov      r1, r5                   ; 0224C6F8 0510a0e1
	ldrsh    r0, [r0, #2]             ; 0224C6FC f200d0e1
	cmp      r0, #0                   ; 0224C700 000050e3
	mov      r0, sb                   ; 0224C704 0900a0e1
	bne      .loc_0224C724            ; 0224C708 0500001a
	bl       Sub_02093228             ; 0224C70C c51af9eb
	mov      r0, r6                   ; 0224C710 0600a0e1
	bl       Thunk_020CBC28           ; 0224C714 43fdf9eb
	mov      r1, r0                   ; 0224C718 0010a0e1
	mov      r0, sb                   ; 0224C71C 0900a0e1
	b        .loc_0224C730            ; 0224C720 020000ea
.loc_0224C724:
	bl       Sub_02093228             ; 0224C724 bf1af9eb
	mov      r0, sb                   ; 0224C728 0900a0e1
	mov      r1, r5                   ; 0224C72C 0510a0e1
.loc_0224C730:
	bl       Sub_02093244             ; 0224C730 c31af9eb
	mov      r0, sb                   ; 0224C734 0900a0e1
	mov      r1, r5                   ; 0224C738 0510a0e1
	bl       Sub_02093260             ; 0224C73C c71af9eb
	add      r0, sb, #0x5e            ; 0224C740 5e0089e2
	add      r1, r0, #0xa00           ; 0224C744 0a1c80e2
	ldrsh    r0, [sp, #6]             ; 0224C748 f600dde1
	add      r0, r1, r0               ; 0224C74C 000081e0
	bl       MsgGetStringBank7        ; 0224C750 47e7faeb
	str      r0, [sp]                 ; 0224C754 00008de5
	mov      r0, sb                   ; 0224C758 0900a0e1
	mov      r1, #0                   ; 0224C75C 0010a0e3
	mov      r2, #0x18                ; 0224C760 1820a0e3
	mov      r3, r7                   ; 0224C764 0730a0e1
	bl       Sub_02093398             ; 0224C768 0a1bf9eb
	ldr      r0, [r4]                 ; 0224C76C 000094e5
	ldrsh    r2, [sp, #6]             ; 0224C770 f620dde1
	add      r0, r0, #0x400           ; 0224C774 010b80e2
	ldrsh    r0, [r0, #0x5e]          ; 0224C778 fe05d0e1
	add      r2, sb, r2               ; 0224C77C 022089e0
	lsl      r2, r2, #0x10            ; 0224C780 0228a0e1
	mov      r1, #1                   ; 0224C784 0110a0e3
	asr      r2, r2, #0x10            ; 0224C788 4228a0e1
	bl       Sub_020CBC38             ; 0224C78C 29fdf9eb
	mov      sl, r0                   ; 0224C790 00a0a0e1
	ldr      r0, [pc, #0xf8]          ; 0224C794 f8009fe5
	cmp      sl, #9                   ; 0224C798 09005ae3
	add      r8, r0, sb, lsl #3       ; 0224C79C 898180e0
	movgt    sl, #9                   ; 0224C7A0 09a0a0c3
	add      r0, sl, #0x39            ; 0224C7A4 39008ae2
	mov      r1, r8                   ; 0224C7A8 0810a0e1
	mov      r2, #2                   ; 0224C7AC 0220a0e3
	bl       MsgCopyStringPack1       ; 0224C7B0 6ffbf9eb
	str      r8, [sp]                 ; 0224C7B4 00808de5
	mov      r0, sb                   ; 0224C7B8 0900a0e1
	mov      r1, fp                   ; 0224C7BC 0b10a0e1
	mov      r2, #0x80                ; 0224C7C0 8020a0e3
	mov      r3, r7                   ; 0224C7C4 0730a0e1
	bl       Sub_02093398             ; 0224C7C8 f21af9eb
	ldr      r1, [r4]                 ; 0224C7CC 001094e5
	ldrsh    r0, [r1, #2]             ; 0224C7D0 f200d1e1
	cmp      r0, #0                   ; 0224C7D4 000050e3
	beq      .loc_0224C870            ; 0224C7D8 2400000a
	add      r0, r1, #0x400           ; 0224C7DC 010b81e2
	ldrsh    r0, [r0, #0x5e]          ; 0224C7E0 fe05d0e1
	mov      r2, r6                   ; 0224C7E4 0620a0e1
	mov      r1, fp                   ; 0224C7E8 0b10a0e1
	bl       Sub_020CBC38             ; 0224C7EC 11fdf9eb
	cmp      r0, #9                   ; 0224C7F0 090050e3
	mov      r1, #0x14                ; 0224C7F4 1410a0e3
	ble      .loc_0224C814            ; 0224C7F8 050000da
	ldr      r0, [pc, #0x94]          ; 0224C7FC 94009fe5
	mla      r6, sb, r1, r0           ; 0224C800 990126e0
	; ptr 0x02261174
	ldr      r1, [pc, #0x90]          ; 0224C804 90109fe5
	mov      r0, r6                   ; 0224C808 0600a0e1
	bl       Sprintf                  ; 0224C80C e647f7eb
	b        .loc_0224C858            ; 0224C810 100000ea
.loc_0224C814:
	ldr      r0, [pc, #0x7c]          ; 0224C814 7c009fe5
	mov      r2, #0x14                ; 0224C818 1420a0e3
	mla      r6, sb, r1, r0           ; 0224C81C 990126e0
	mov      r0, r6                   ; 0224C820 0600a0e1
	mov      r1, #0                   ; 0224C824 0010a0e3
	bl       MiCpuFill8               ; 0224C828 d6edf6eb
	add      r0, sl, #1               ; 0224C82C 01008ae2
	lsl      r0, r0, #0x10            ; 0224C830 0008a0e1
	asr      r1, r0, #0x10            ; 0224C834 4018a0e1
	ldrsh    r0, [sp, #6]             ; 0224C838 f600dde1
	mov      r2, fp                   ; 0224C83C 0b20a0e1
	add      r0, sb, r0               ; 0224C840 000089e0
	lsl      r0, r0, #0x10            ; 0224C844 0008a0e1
	asr      r0, r0, #0x10            ; 0224C848 4008a0e1
	bl       Sub_020CBB74             ; 0224C84C c8fcf9eb
	mov      r1, r6                   ; 0224C850 0610a0e1
	bl       Sub_02093420             ; 0224C854 f11af9eb
.loc_0224C858:
	mov      r3, r7                   ; 0224C858 0730a0e1
	mov      r0, sb                   ; 0224C85C 0900a0e1
	mov      r1, #2                   ; 0224C860 0210a0e3
	mov      r2, #0xa0                ; 0224C864 a020a0e3
	str      r6, [sp]                 ; 0224C868 00608de5
	bl       Sub_02093398             ; 0224C86C c91af9eb
.loc_0224C870:
	add      r0, sb, #1               ; 0224C870 010089e2
	lsl      r0, r0, #0x10            ; 0224C874 0008a0e1
	asr      sb, r0, #0x10            ; 0224C878 4098a0e1
	ldrsh    r1, [sp, #8]             ; 0224C87C f810dde1
	cmp      r1, r0, asr #16          ; 0224C880 400851e1
	bgt      .loc_0224C66C            ; 0224C884 78ffffca
	add      sp, sp, #0xc             ; 0224C888 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224C88C f08fbde8
	.word    0x02263D90          ; 0224C890
	.word    0x02263A90          ; 0224C894
	.word    0x02263B38          ; 0224C898
	.word    0x02261174          ; 0224C89C


Sub_0224C8A0::
; Leaf function (calls nothing)
; arm at 0x0224C8A0, 0xD8 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0224C8A0 f0412de9
	sub      sp, sp, #0x48            ; 0224C8A4 48d04de2
	ldr      r4, [pc, #0xbc]          ; 0224C8A8 bc409fe5
	mov      r7, r0                   ; 0224C8AC 0070a0e1
	mov      r0, r4                   ; 0224C8B0 0400a0e1
	mov      r6, r1                   ; 0224C8B4 0160a0e1
	mov      r5, r2                   ; 0224C8B8 0250a0e1
	bl       Sub_02092E88             ; 0224C8BC 7119f9eb
	ldr      r8, [pc, #0xa8]          ; 0224C8C0 a8809fe5
	mov      lr, #4                   ; 0224C8C4 04e0a0e3
	ldr      r0, [r8]                 ; 0224C8C8 000098e5
	mov      ip, #0                   ; 0224C8CC 00c0a0e3
	mov      r3, #1                   ; 0224C8D0 0130a0e3
	add      r1, r0, #0x540           ; 0224C8D4 151d80e2
	add      r0, r4, #0x78            ; 0224C8D8 780084e2
	strh     r0, [sp, #0x34]          ; 0224C8DC b403cde1
	; func pointer
	ldr      r0, [pc, #0x8c]          ; 0224C8E0 8c009fe5
	add      r2, lr, #0x1000          ; 0224C8E4 012a8ee2
	str      r0, [sp, #4]             ; 0224C8E8 04008de5
	mov      r0, #0x40                ; 0224C8EC 4000a0e3
	strh     r0, [sp, #0x1e]          ; 0224C8F0 be01cde1
	str      r2, [sp, #0x30]          ; 0224C8F4 30208de5
	mov      r0, #0x4d                ; 0224C8F8 4d00a0e3
	mov      r2, #2                   ; 0224C8FC 0220a0e3
	strh     r7, [sp, #0x22]          ; 0224C900 b272cde1
	str      ip, [sp]                 ; 0224C904 00c08de5
	str      ip, [sp, #8]             ; 0224C908 08c08de5
	str      ip, [sp, #0x10]          ; 0224C90C 10c08de5
	str      r3, [sp, #0x14]          ; 0224C910 14308de5
	strh     r4, [sp, #0x18]          ; 0224C914 b841cde1
	strh     r3, [sp, #0x1a]          ; 0224C918 ba31cde1
	strh     lr, [sp, #0x26]          ; 0224C91C b6e2cde1
	strh     ip, [sp, #0x1c]          ; 0224C920 bcc1cde1
	strh     r3, [sp, #0x20]          ; 0224C924 b032cde1
	strh     r3, [sp, #0x24]          ; 0224C928 b432cde1
	strh     ip, [sp, #0x28]          ; 0224C92C b8c2cde1
	strh     ip, [sp, #0x2a]          ; 0224C930 bac2cde1
	strh     ip, [sp, #0x2c]          ; 0224C934 bcc2cde1
	bl       MsgCopyStringPack1       ; 0224C938 0dfbf9eb
	ldr      r1, [r8]                 ; 0224C93C 001098e5
	add      r0, sp, #0               ; 0224C940 00008de2
	add      r1, r1, #0x540           ; 0224C944 151d81e2
	str      r1, [sp, #0x3c]          ; 0224C948 3c108de5
	bl       Sub_02092ECC             ; 0224C94C 5e19f9eb
	ldr      r0, [r8]                 ; 0224C950 000098e5
	str      r6, [r0, #0xa4]          ; 0224C954 a46080e5
	bl       Sub_02092EF8             ; 0224C958 6619f9eb
	ldr      r0, [r8]                 ; 0224C95C 000098e5
	strh     r5, [r0, #2]             ; 0224C960 b250c0e1
	add      sp, sp, #0x48            ; 0224C964 48d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0224C968 f081bde8
	.word    0x00000202          ; 0224C96C
	.word    0x02263D90          ; 0224C970
	; func pointer -> Sub_0224C978
	.word    0x0224C978          ; 0224C974


Sub_0224C978::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224C978, 0x128 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0224C978 f04f2de9
	sub      sp, sp, #0xc             ; 0224C97C 0cd04de2
	add      r0, sp, #8               ; 0224C980 08008de2
	add      r1, sp, #6               ; 0224C984 06108de2
	add      r2, sp, #4               ; 0224C988 04208de2
	bl       Sub_0209310C             ; 0224C98C de19f9eb
	ldrsh    r0, [sp, #8]             ; 0224C990 f800dde1
	mov      sb, #0                   ; 0224C994 0090a0e3
	cmp      r0, #0                   ; 0224C998 000050e3
	addle    sp, sp, #0xc             ; 0224C99C 0cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224C9A0 f08fbdd8
	ldr      r6, [pc, #0xec]          ; 0224C9A4 ec609fe5
	ldr      r5, [pc, #0xec]          ; 0224C9A8 ec509fe5
	mov      r7, sb                   ; 0224C9AC 0970a0e1
	mov      fp, #0x14                ; 0224C9B0 14b0a0e3
.loc_0224C9B4:
	ldrsh    r0, [sp, #6]             ; 0224C9B4 f600dde1
	ldr      r1, [r5]                 ; 0224C9B8 001095e5
	ldr      r1, [r1, #0xa4]          ; 0224C9BC a41091e5
	add      r0, sb, r0               ; 0224C9C0 000089e0
	lsl      r0, r0, #1               ; 0224C9C4 8000a0e1
	ldrsh    r4, [r1, r0]             ; 0224C9C8 f04091e1
	cmp      r4, #0                   ; 0224C9CC 000054e3
	blt      .loc_0224CA78            ; 0224C9D0 280000ba
	mov      r0, r4                   ; 0224C9D4 0400a0e1
	mov      sl, #0                   ; 0224C9D8 00a0a0e3
	bl       InventoryGetCountB       ; 0224C9DC 7682f9eb
	cmp      r0, #1                   ; 0224C9E0 010050e3
	mov      r0, r4                   ; 0224C9E4 0400a0e1
	movge    sl, #1                   ; 0224C9E8 01a0a0a3
	bl       ItemGetRecord            ; 0224C9EC bc7ff9eb
	mov      r8, r0                   ; 0224C9F0 0080a0e1
	bl       BitsGet                  ; 0224C9F4 8b83f9eb
	ldr      r1, [r8, #8]             ; 0224C9F8 081098e5
	cmp      r1, r0                   ; 0224C9FC 000051e1
	mov      r0, sb                   ; 0224CA00 0900a0e1
	mov      r1, #0x12                ; 0224CA04 1210a0e3
	movhi    sl, #1                   ; 0224CA08 01a0a083
	bl       Sub_0209320C             ; 0224CA0C fe19f9eb
	mov      r0, r4                   ; 0224CA10 0400a0e1
	bl       ItemGetRecord            ; 0224CA14 b27ff9eb
	ldrsh    r0, [r0, #4]             ; 0224CA18 f400d0e1
	bl       MsgGetStringBank7        ; 0224CA1C 94e6faeb
	str      r0, [sp]                 ; 0224CA20 00008de5
	mov      r0, sb                   ; 0224CA24 0900a0e1
	mov      r1, r7                   ; 0224CA28 0710a0e1
	mov      r2, #0x18                ; 0224CA2C 1820a0e3
	mov      r3, sl                   ; 0224CA30 0a30a0e1
	bl       Sub_02093398             ; 0224CA34 571af9eb
	smlabb   r8, sb, fp, r6           ; 0224CA38 896b08e1
	mov      r0, r8                   ; 0224CA3C 0800a0e1
	mov      r1, r7                   ; 0224CA40 0710a0e1
	mov      r2, #0x14                ; 0224CA44 1420a0e3
	bl       MiCpuFill8               ; 0224CA48 4eedf6eb
	mov      r0, r4                   ; 0224CA4C 0400a0e1
	bl       ItemGetRecord            ; 0224CA50 a37ff9eb
	ldr      r0, [r0, #8]             ; 0224CA54 080090e5
	mov      r1, r8                   ; 0224CA58 0810a0e1
	bl       Sub_02093420             ; 0224CA5C 6f1af9eb
	mov      r3, sl                   ; 0224CA60 0a30a0e1
	mov      r0, sb                   ; 0224CA64 0900a0e1
	mov      r1, #1                   ; 0224CA68 0110a0e3
	mov      r2, #0x98                ; 0224CA6C 9820a0e3
	str      r8, [sp]                 ; 0224CA70 00808de5
	bl       Sub_02093398             ; 0224CA74 471af9eb
.loc_0224CA78:
	ldrsh    r1, [sp, #8]             ; 0224CA78 f810dde1
	add      r0, sb, #1               ; 0224CA7C 010089e2
	lsl      r0, r0, #0x10            ; 0224CA80 0008a0e1
	cmp      r1, r0, asr #16          ; 0224CA84 400851e1
	asr      sb, r0, #0x10            ; 0224CA88 4098a0e1
	bgt      .loc_0224C9B4            ; 0224CA8C c8ffffca
	add      sp, sp, #0xc             ; 0224CA90 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224CA94 f08fbde8
	.word    0x02263D18          ; 0224CA98
	.word    0x02263D90          ; 0224CA9C


Thunk_0224CAA0::
; Thunk/veneer: forwards control to another routine
; arm at 0x0224CAA0, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0224CAA0 00c09fe5
	bx       ip                       ; 0224CAA4 1cff2fe1
	.word    0x02092F3C          ; 0224CAA8


Thunk_0224CAAC::
; Thunk/veneer: forwards control to another routine
; arm at 0x0224CAAC, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0224CAAC 00c09fe5
	bx       ip                       ; 0224CAB0 1cff2fe1
	.word    0x020931C0          ; 0224CAB4


Thunk_0224CAB8::
; Thunk/veneer: forwards control to another routine
; arm at 0x0224CAB8, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0224CAB8 00c09fe5
	bx       ip                       ; 0224CABC 1cff2fe1
	.word    0x020930A8          ; 0224CAC0


Sub_0224CAC4::
; Leaf function (calls nothing)
; arm at 0x0224CAC4, 0x18 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0224CAC4 08402de9
	bl       Thunk_020930E4           ; 0224CAC8 8519f9eb
	cmp      r0, #0                   ; 0224CACC 000050e3
	movne    r0, #1                   ; 0224CAD0 0100a013
	moveq    r0, #0                   ; 0224CAD4 0000a003
	pop      {r3, pc}                 ; 0224CAD8 0880bde8


Thunk_0224CADC::
; Thunk/veneer: forwards control to another routine
; arm at 0x0224CADC, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0224CADC 00c09fe5
	bx       ip                       ; 0224CAE0 1cff2fe1
	.word    0x020936E4          ; 0224CAE4


Thunk_0224CAE8::
; Thunk/veneer: forwards control to another routine
; arm at 0x0224CAE8, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0224CAE8 00c09fe5
	bx       ip                       ; 0224CAEC 1cff2fe1
	.word    0x02093710          ; 0224CAF0


Format_0224CAF4::
; References strings: "%s%s" | " %s%s"
; Leaf function (calls nothing)
; arm at 0x0224CAF4, 0x1B4 bytes, class: format
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0224CAF4 f0412de9
	ldr      ip, [pc, #0x194]         ; 0224CAF8 94c19fe5
	mov      r6, r3                   ; 0224CAFC 0360a0e1
	mov      r5, r0                   ; 0224CB00 0050a0e1
	mov      r8, r1                   ; 0224CB04 0180a0e1
	mov      r7, r2                   ; 0224CB08 0270a0e1
	cmp      r6, ip                   ; 0224CB0C 0c0056e1
	ldr      r4, [pc, #0x180]         ; 0224CB10 80419fe5
	blt      .loc_0224CB78            ; 0224CB14 170000ba
	add      r0, ip, #0xfc            ; 0224CB18 fc008ce2
	cmp      r6, r0                   ; 0224CB1C 000056e1
	bgt      .loc_0224CB78            ; 0224CB20 140000ca
	mov      r0, r6                   ; 0224CB24 0600a0e1
	bl       Sub_0210CE1C             ; 0224CB28 bb00fbeb
	cmp      r0, #0                   ; 0224CB2C 000050e3
	beq      .loc_0224CB60            ; 0224CB30 0a00000a
	mov      r0, r6                   ; 0224CB34 0600a0e1
	bl       ItemGetRecord            ; 0224CB38 697ff9eb
	ldrsh    r0, [r0, #4]             ; 0224CB3C f400d0e1
	bl       MsgGetStringBank7        ; 0224CB40 4be6faeb
	ldr      r1, [r4]                 ; 0224CB44 001094e5
	mov      r3, r5                   ; 0224CB48 0530a0e1
	add      r1, r1, #0xc4            ; 0224CB4C c41081e2
	mov      r2, r0                   ; 0224CB50 0020a0e1
	add      r0, r1, #0x400           ; 0224CB54 010b81e2
	; string "%s%s"
	ldr      r1, [pc, #0x13c]         ; 0224CB58 3c119fe5
	b        .loc_0224CBA0            ; 0224CB5C 0f0000ea
.loc_0224CB60:
	ldr      r0, [r4]                 ; 0224CB60 000094e5
	; ptr 0x0226118C
	ldr      r1, [pc, #0x134]         ; 0224CB64 34119fe5
	add      r0, r0, #0xc4            ; 0224CB68 c40080e2
	mov      r2, r5                   ; 0224CB6C 0520a0e1
	add      r0, r0, #0x400           ; 0224CB70 010b80e2
	b        .loc_0224CBA0            ; 0224CB74 090000ea
.loc_0224CB78:
	mov      r0, r6                   ; 0224CB78 0600a0e1
	bl       ItemGetRecord            ; 0224CB7C 587ff9eb
	ldrsh    r0, [r0, #4]             ; 0224CB80 f400d0e1
	bl       MsgGetStringBank7        ; 0224CB84 3ae6faeb
	ldr      r1, [r4]                 ; 0224CB88 001094e5
	mov      r2, r0                   ; 0224CB8C 0020a0e1
	add      r1, r1, #0xc4            ; 0224CB90 c41081e2
	add      r0, r1, #0x400           ; 0224CB94 010b81e2
	; string " %s%s"
	ldr      r1, [pc, #0x104]         ; 0224CB98 04119fe5
	mov      r3, r5                   ; 0224CB9C 0530a0e1
.loc_0224CBA0:
	bl       Sprintf                  ; 0224CBA0 0147f7eb
	ldr      r0, [r4]                 ; 0224CBA4 000094e5
	mov      r5, #1                   ; 0224CBA8 0150a0e3
	add      r0, r0, #0x400           ; 0224CBAC 010b80e2
	sub      r1, r5, #2               ; 0224CBB0 021045e2
	strh     r5, [r0, #0xc0]          ; 0224CBB4 b05cc0e1
	cmp      r8, r1                   ; 0224CBB8 010058e1
	moveq    r0, r1                   ; 0224CBBC 0100a001
	cmpeq    r7, r0                   ; 0224CBC0 00005701
	bne      .loc_0224CC28            ; 0224CBC4 1700001a
	mov      r8, r5                   ; 0224CBC8 0580a0e1
	bl       BitsGet                  ; 0224CBCC 1583f9eb
	mov      r7, r0                   ; 0224CBD0 0070a0e1
	mov      r0, r6                   ; 0224CBD4 0600a0e1
	bl       ItemGetRecord            ; 0224CBD8 417ff9eb
	ldr      r1, [r0, #8]             ; 0224CBDC 081090e5
	cmp      r1, #0                   ; 0224CBE0 000051e3
	beq      .loc_0224CC00            ; 0224CBE4 0500000a
	mov      r0, r7                   ; 0224CBE8 0700a0e1
	bl       MathSdivSoft             ; 0224CBEC dd5cf7eb
	ldrsh    r1, [sp, #0x18]          ; 0224CBF0 f811dde1
	mov      r5, r0                   ; 0224CBF4 0050a0e1
	cmp      r5, r1                   ; 0224CBF8 010055e1
	movgt    r5, r1                   ; 0224CBFC 0150a0c1
.loc_0224CC00:
	mov      r0, r6                   ; 0224CC00 0600a0e1
	bl       InventoryGetCountB       ; 0224CC04 ec81f9eb
	ldrsh    r1, [sp, #0x18]          ; 0224CC08 f811dde1
	sub      r0, r1, r0               ; 0224CC0C 000041e0
	cmp      r5, r0                   ; 0224CC10 000055e1
	lslle    r0, r5, #0x10            ; 0224CC14 0508a0d1
	lslgt    r0, r0, #0x10            ; 0224CC18 0008a0c1
	asr      r7, r0, #0x10            ; 0224CC1C 4078a0e1
	cmp      r7, #1                   ; 0224CC20 010057e3
	movlt    r7, #1                   ; 0224CC24 0170a0b3
.loc_0224CC28:
	ldr      r0, [r4]                 ; 0224CC28 000094e5
	ldrsh    r1, [sp, #0x1c]          ; 0224CC2C fc11dde1
	add      r0, r0, #0x500           ; 0224CC30 050c80e2
	strh     r8, [r0, #0x34]          ; 0224CC34 b483c0e1
	ldr      r0, [r4]                 ; 0224CC38 000094e5
	cmp      r1, #0                   ; 0224CC3C 000051e3
	add      r0, r0, #0x500           ; 0224CC40 050c80e2
	strh     r7, [r0, #0x36]          ; 0224CC44 b673c0e1
	ldr      r0, [r4]                 ; 0224CC48 000094e5
	mvn      r3, #0                   ; 0224CC4C 0030e0e3
	add      r0, r0, #0x500           ; 0224CC50 050c80e2
	strh     r6, [r0, #0x38]          ; 0224CC54 b863c0e1
	ldr      r0, [r4]                 ; 0224CC58 000094e5
	mov      r2, #1                   ; 0224CC5C 0120a0e3
	add      r0, r0, #0x500           ; 0224CC60 050c80e2
	strh     r8, [r0, #0x3a]          ; 0224CC64 ba83c0e1
	ldr      r0, [r4]                 ; 0224CC68 000094e5
	movne    r1, #2                   ; 0224CC6C 0210a013
	add      r0, r0, #0x500           ; 0224CC70 050c80e2
	strh     r3, [r0, #0x3c]          ; 0224CC74 bc33c0e1
	ldr      r0, [r4]                 ; 0224CC78 000094e5
	add      r0, r0, #0x500           ; 0224CC7C 050c80e2
	strh     r2, [r0, #0x3e]          ; 0224CC80 be23c0e1
	ldrne    r0, [r4]                 ; 0224CC84 00009415
	addne    r0, r0, #0x500           ; 0224CC88 050c8012
	strhne   r1, [r0, #0x3e]          ; 0224CC8C be13c011
	pop      {r4, r5, r6, r7, r8, pc} ; 0224CC90 f081bde8
	.word    0x0000021B          ; 0224CC94
	.word    0x02263D90          ; 0224CC98
	; ptr to string "%s%s"
	.word    0x02261184          ; 0224CC9C
	.word    0x0226118C          ; 0224CCA0
	; ptr to string " %s%s"
	.word    0x022611A0          ; 0224CCA4

