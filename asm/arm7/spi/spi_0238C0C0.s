; spi/spi_0238C0C0.s  0x0238C0C0-0x0238C9C0  (spi)
; SPI bus (touch screen, firmware, power management chip). Categories are heuristic.

	.text


Spi_0238C0C0::
; General logic (not yet identified)
; arm at 0x0238C0C0, 0x24 bytes, class: spi
; calls: Spi_0238C1B8
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0238C0C0 08402de9
	add      r0, sp, #0               ; 0238C0C4 00008de2
	bl       Spi_0238C1B8             ; 0238C0C8 3a0000eb
	ldrh     r0, [sp]                 ; 0238C0CC b000dde1
	tst      r0, #1                   ; 0238C0D0 010010e3
	moveq    r0, #1                   ; 0238C0D4 0100a003
	movne    r0, #0                   ; 0238C0D8 0000a013
	pop      {r3, lr}                 ; 0238C0DC 0840bde8
	bx       lr                       ; 0238C0E0 1eff2fe1


Spi_0238C0E4::
; General logic (not yet identified)
; arm at 0x0238C0E4, 0x30 bytes, class: spi
; calls: Spi_0238C1B8
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0238C0E4 08402de9
	add      r0, sp, #0               ; 0238C0E8 00008de2
	bl       Spi_0238C1B8             ; 0238C0EC 310000eb
	ldrh     r0, [sp]                 ; 0238C0F0 b000dde1
	tst      r0, #1                   ; 0238C0F4 010010e3
	movne    r0, #0                   ; 0238C0F8 0000a013
	bne      .loc_0238C10C            ; 0238C0FC 0200001a
	tst      r0, #2                   ; 0238C100 020010e3
	movne    r0, #1                   ; 0238C104 0100a013
	moveq    r0, #0                   ; 0238C108 0000a003
.loc_0238C10C:
	pop      {r3, lr}                 ; 0238C10C 0840bde8
	bx       lr                       ; 0238C110 1eff2fe1


Spi_0238C114::
; Accesses hardware: SPI bus (touch/firmware/power)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238C114, 0x40 bytes, class: spi
; called from 1 known site(s)
	.arm
	; HW: SPI bus (touch/firmware/power)
	ldr      r2, [pc, #0x30]          ; 0238C114 30209fe5
.loc_0238C118:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r2]                 ; 0238C118 b000d2e1
	tst      r0, #0x80                ; 0238C11C 800010e3
	bne      .loc_0238C118            ; 0238C120 fcffff1a
	; HW: SPI bus (touch/firmware/power)
	ldr      r0, [pc, #0x24]          ; 0238C124 24009fe5
	mov      r1, #0x8100              ; 0238C128 811ca0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r2]                 ; 0238C12C b010c2e1
	mov      r1, #6                   ; 0238C130 0610a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r0]                 ; 0238C134 b010c0e1
	sub      r1, r0, #2               ; 0238C138 021040e2
.loc_0238C13C:
	ldrh     r0, [r1]                 ; 0238C13C b000d1e1
	tst      r0, #0x80                ; 0238C140 800010e3
	bne      .loc_0238C13C            ; 0238C144 fcffff1a
	bx       lr                       ; 0238C148 1eff2fe1
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C0          ; 0238C14C
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238C150


Spi_0238C154::
; Accesses hardware: SPI bus (touch/firmware/power)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238C154, 0x24 bytes, class: spi
; called from 4 known site(s)
	.arm
	; HW: SPI bus (touch/firmware/power)
	ldr      r1, [pc, #0x18]          ; 0238C154 18109fe5
	and      r0, r0, #0xff            ; 0238C158 ff0000e2
	; HW: SPI bus (touch/firmware/power)
	strh     r0, [r1]                 ; 0238C15C b000c1e1
	sub      r1, r1, #2               ; 0238C160 021041e2
.loc_0238C164:
	ldrh     r0, [r1]                 ; 0238C164 b000d1e1
	tst      r0, #0x80                ; 0238C168 800010e3
	bne      .loc_0238C164            ; 0238C16C fcffff1a
	bx       lr                       ; 0238C170 1eff2fe1
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238C174


Spi_0238C178::
; Accesses hardware: SPI bus (touch/firmware/power)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238C178, 0x40 bytes, class: spi
; called from 1 known site(s)
	.arm
	; HW: SPI bus (touch/firmware/power)
	ldr      r2, [pc, #0x30]          ; 0238C178 30209fe5
.loc_0238C17C:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r2]                 ; 0238C17C b000d2e1
	tst      r0, #0x80                ; 0238C180 800010e3
	bne      .loc_0238C17C            ; 0238C184 fcffff1a
	; HW: SPI bus (touch/firmware/power)
	ldr      r0, [pc, #0x24]          ; 0238C188 24009fe5
	mov      r1, #0x8100              ; 0238C18C 811ca0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r2]                 ; 0238C190 b010c2e1
	mov      r1, #4                   ; 0238C194 0410a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r0]                 ; 0238C198 b010c0e1
	sub      r1, r0, #2               ; 0238C19C 021040e2
.loc_0238C1A0:
	ldrh     r0, [r1]                 ; 0238C1A0 b000d1e1
	tst      r0, #0x80                ; 0238C1A4 800010e3
	bne      .loc_0238C1A0            ; 0238C1A8 fcffff1a
	bx       lr                       ; 0238C1AC 1eff2fe1
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C0          ; 0238C1B0
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238C1B4


Spi_0238C1B8::
; Accesses hardware: SPI bus (touch/firmware/power)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238C1B8, 0x68 bytes, class: spi
; called from 3 known site(s)
	.arm
	; HW: SPI bus (touch/firmware/power)
	ldr      r3, [pc, #0x58]          ; 0238C1B8 58309fe5
	; HW: SPI bus (touch/firmware/power)
	ldr      r2, [pc, #0x58]          ; 0238C1BC 58209fe5
.loc_0238C1C0:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r1, [r2]                 ; 0238C1C0 b010d2e1
	tst      r1, #0x80                ; 0238C1C4 800011e3
	bne      .loc_0238C1C0            ; 0238C1C8 fcffff1a
	mov      r1, #0x8900              ; 0238C1CC 891ca0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r2]                 ; 0238C1D0 b010c2e1
	mov      r1, #5                   ; 0238C1D4 0510a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r3]                 ; 0238C1D8 b010c3e1
	sub      r2, r3, #2               ; 0238C1DC 022043e2
.loc_0238C1E0:
	ldrh     r1, [r2]                 ; 0238C1E0 b010d2e1
	tst      r1, #0x80                ; 0238C1E4 800011e3
	bne      .loc_0238C1E0            ; 0238C1E8 fcffff1a
	mov      r1, #0x8100              ; 0238C1EC 811ca0e3
	strh     r1, [r2]                 ; 0238C1F0 b010c2e1
	mov      r1, #0                   ; 0238C1F4 0010a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r3]                 ; 0238C1F8 b010c3e1
	sub      r2, r3, #2               ; 0238C1FC 022043e2
.loc_0238C200:
	ldrh     r1, [r2]                 ; 0238C200 b010d2e1
	tst      r1, #0x80                ; 0238C204 800011e3
	bne      .loc_0238C200            ; 0238C208 fcffff1a
	; HW: SPI bus (touch/firmware/power)
	ldrh     r1, [r3]                 ; 0238C20C b010d3e1
	strb     r1, [r0]                 ; 0238C210 0010c0e5
	bx       lr                       ; 0238C214 1eff2fe1
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238C218
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C0          ; 0238C21C


FirmwareRead::
; Accesses hardware: SPI bus (touch/firmware/power)
; Contains a loop
; arm at 0x0238C220, 0xEC bytes, class: spi
; calls: Spi_0238C30C
; called from 2 known site(s)
	.arm
	push     {r2, r3, r4, r5, r6, lr} ; 0238C220 7c402de9
	; HW: SPI bus (touch/firmware/power)
	ldr      r4, [pc, #0xd8]          ; 0238C224 d8409fe5
	mov      r6, r2                   ; 0238C228 0260a0e1
	cmp      r1, #1                   ; 0238C22C 010051e3
	mov      r2, #0                   ; 0238C230 0020a0e3
	blo      .loc_0238C2FC            ; 0238C234 3000003a
	and      r5, r0, #0xff0000        ; 0238C238 ff5800e2
	and      r3, r0, #0xff00          ; 0238C23C ff3c00e2
	lsr      r5, r5, #0x10            ; 0238C240 2558a0e1
	lsr      r3, r3, #8               ; 0238C244 2334a0e1
	and      r0, r0, #0xff            ; 0238C248 ff0000e2
	strh     r5, [sp]                 ; 0238C24C b050cde1
	strh     r3, [sp, #2]             ; 0238C250 b230cde1
	strh     r0, [sp, #4]             ; 0238C254 b400cde1
.loc_0238C258:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r4]                 ; 0238C258 b000d4e1
	tst      r0, #0x80                ; 0238C25C 800010e3
	bne      .loc_0238C258            ; 0238C260 fcffff1a
	; HW: SPI bus (touch/firmware/power)
	ldr      ip, [pc, #0x9c]          ; 0238C264 9cc09fe5
	mov      r0, #0x8900              ; 0238C268 890ca0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r0, [r4]                 ; 0238C26C b000c4e1
	mov      r0, #3                   ; 0238C270 0300a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r0, [ip]                 ; 0238C274 b000cce1
	mov      lr, #0                   ; 0238C278 00e0a0e3
	add      r3, sp, #0               ; 0238C27C 00308de2
	sub      r5, ip, #2               ; 0238C280 02504ce2
.loc_0238C284:
	ldrh     r0, [r5]                 ; 0238C284 b000d5e1
	tst      r0, #0x80                ; 0238C288 800010e3
	bne      .loc_0238C284            ; 0238C28C fcffff1a
	lsl      r0, lr, #1               ; 0238C290 8e00a0e1
	ldrh     r0, [r3, r0]             ; 0238C294 b00093e1
	add      lr, lr, #1               ; 0238C298 01e08ee2
	and      r0, r0, #0xff            ; 0238C29C ff0000e2
	; HW: SPI bus (touch/firmware/power)
	strh     r0, [ip]                 ; 0238C2A0 b000cce1
	cmp      lr, #3                   ; 0238C2A4 03005ee3
	blt      .loc_0238C284            ; 0238C2A8 f5ffffba
.loc_0238C2AC:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r4]                 ; 0238C2AC b000d4e1
	tst      r0, #0x80                ; 0238C2B0 800010e3
	bne      .loc_0238C2AC            ; 0238C2B4 fcffff1a
	mov      r5, #0                   ; 0238C2B8 0050a0e3
	sub      r0, r1, #1               ; 0238C2BC 010041e2
	b        .loc_0238C2E0            ; 0238C2C0 060000ea
.loc_0238C2C4:
	; HW: SPI bus (touch/firmware/power)
	strh     r2, [r4, #2]             ; 0238C2C4 b220c4e1
.loc_0238C2C8:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r1, [r4]                 ; 0238C2C8 b010d4e1
	tst      r1, #0x80                ; 0238C2CC 800011e3
	bne      .loc_0238C2C8            ; 0238C2D0 fcffff1a
	; HW: SPI bus (touch/firmware/power)
	ldrh     r1, [r4, #2]             ; 0238C2D4 b210d4e1
	strb     r1, [r6, r5]             ; 0238C2D8 0510c6e7
	add      r5, r5, #1               ; 0238C2DC 015085e2
.loc_0238C2E0:
	cmp      r5, r0                   ; 0238C2E0 000055e1
	blo      .loc_0238C2C4            ; 0238C2E4 f6ffff3a
	mov      r0, #0x8100              ; 0238C2E8 810ca0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r0, [r4]                 ; 0238C2EC b000c4e1
	bl       Spi_0238C30C             ; 0238C2F0 050000eb
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r4, #2]             ; 0238C2F4 b200d4e1
	strb     r0, [r6, r5]             ; 0238C2F8 0500c6e7
.loc_0238C2FC:
	pop      {r2, r3, r4, r5, r6, lr} ; 0238C2FC 7c40bde8
	bx       lr                       ; 0238C300 1eff2fe1
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C0          ; 0238C304
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238C308


Spi_0238C30C::
; Accesses hardware: SPI bus (touch/firmware/power)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238C30C, 0x24 bytes, class: spi
; called from 2 known site(s)
	.arm
	; HW: SPI bus (touch/firmware/power)
	ldr      r0, [pc, #0x18]          ; 0238C30C 18009fe5
	mov      r1, #0                   ; 0238C310 0010a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r0]                 ; 0238C314 b010c0e1
	sub      r1, r0, #2               ; 0238C318 021040e2
.loc_0238C31C:
	ldrh     r0, [r1]                 ; 0238C31C b000d1e1
	tst      r0, #0x80                ; 0238C320 800010e3
	bne      .loc_0238C31C            ; 0238C324 fcffff1a
	bx       lr                       ; 0238C328 1eff2fe1
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238C32C


Spi_0238C330::
; Accesses hardware: SPI bus (touch/firmware/power)
; Contains a loop
; arm at 0x0238C330, 0x104 bytes, class: spi
; calls: Spi_0238C30C
; called from 1 known site(s)
	.arm
	push     {r2, r3, r4, r5, r6, lr} ; 0238C330 7c402de9
	; HW: SPI bus (touch/firmware/power)
	ldr      r4, [pc, #0xf0]          ; 0238C334 f0409fe5
	mov      r6, r2                   ; 0238C338 0260a0e1
	cmp      r1, #1                   ; 0238C33C 010051e3
	mov      r3, #0                   ; 0238C340 0030a0e3
	blo      .loc_0238C424            ; 0238C344 3600003a
	and      r5, r0, #0xff0000        ; 0238C348 ff5800e2
	and      r2, r0, #0xff00          ; 0238C34C ff2c00e2
	lsr      r5, r5, #0x10            ; 0238C350 2558a0e1
	lsr      r2, r2, #8               ; 0238C354 2224a0e1
	and      r0, r0, #0xff            ; 0238C358 ff0000e2
	strh     r5, [sp]                 ; 0238C35C b050cde1
	strh     r2, [sp, #2]             ; 0238C360 b220cde1
	strh     r0, [sp, #4]             ; 0238C364 b400cde1
.loc_0238C368:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r4]                 ; 0238C368 b000d4e1
	tst      r0, #0x80                ; 0238C36C 800010e3
	bne      .loc_0238C368            ; 0238C370 fcffff1a
	; HW: SPI bus (touch/firmware/power)
	ldr      ip, [pc, #0xb4]          ; 0238C374 b4c09fe5
	mov      r0, #0x8900              ; 0238C378 890ca0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r0, [r4]                 ; 0238C37C b000c4e1
	mov      r0, #0xb                 ; 0238C380 0b00a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r0, [ip]                 ; 0238C384 b000cce1
	mov      lr, #0                   ; 0238C388 00e0a0e3
	add      r2, sp, #0               ; 0238C38C 00208de2
	sub      r5, ip, #2               ; 0238C390 02504ce2
.loc_0238C394:
	ldrh     r0, [r5]                 ; 0238C394 b000d5e1
	tst      r0, #0x80                ; 0238C398 800010e3
	bne      .loc_0238C394            ; 0238C39C fcffff1a
	lsl      r0, lr, #1               ; 0238C3A0 8e00a0e1
	ldrh     r0, [r2, r0]             ; 0238C3A4 b00092e1
	add      lr, lr, #1               ; 0238C3A8 01e08ee2
	and      r0, r0, #0xff            ; 0238C3AC ff0000e2
	; HW: SPI bus (touch/firmware/power)
	strh     r0, [ip]                 ; 0238C3B0 b000cce1
	cmp      lr, #3                   ; 0238C3B4 03005ee3
	blt      .loc_0238C394            ; 0238C3B8 f5ffffba
.loc_0238C3BC:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r4]                 ; 0238C3BC b000d4e1
	tst      r0, #0x80                ; 0238C3C0 800010e3
	bne      .loc_0238C3BC            ; 0238C3C4 fcffff1a
	; HW: SPI bus (touch/firmware/power)
	ldr      r0, [pc, #0x60]          ; 0238C3C8 60009fe5
	; HW: SPI bus (touch/firmware/power)
	strh     r3, [r0]                 ; 0238C3CC b030c0e1
	sub      r2, r0, #2               ; 0238C3D0 022040e2
.loc_0238C3D4:
	ldrh     r0, [r2]                 ; 0238C3D4 b000d2e1
	tst      r0, #0x80                ; 0238C3D8 800010e3
	bne      .loc_0238C3D4            ; 0238C3DC fcffff1a
	mov      r5, #0                   ; 0238C3E0 0050a0e3
	sub      r0, r1, #1               ; 0238C3E4 010041e2
	b        .loc_0238C408            ; 0238C3E8 060000ea
.loc_0238C3EC:
	; HW: SPI bus (touch/firmware/power)
	strh     r3, [r4, #2]             ; 0238C3EC b230c4e1
.loc_0238C3F0:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r1, [r4]                 ; 0238C3F0 b010d4e1
	tst      r1, #0x80                ; 0238C3F4 800011e3
	bne      .loc_0238C3F0            ; 0238C3F8 fcffff1a
	; HW: SPI bus (touch/firmware/power)
	ldrh     r1, [r4, #2]             ; 0238C3FC b210d4e1
	strb     r1, [r6, r5]             ; 0238C400 0510c6e7
	add      r5, r5, #1               ; 0238C404 015085e2
.loc_0238C408:
	cmp      r5, r0                   ; 0238C408 000055e1
	blo      .loc_0238C3EC            ; 0238C40C f6ffff3a
	mov      r0, #0x8100              ; 0238C410 810ca0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r0, [r4]                 ; 0238C414 b000c4e1
	bl       Spi_0238C30C             ; 0238C418 bbffffeb
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r4, #2]             ; 0238C41C b200d4e1
	strb     r0, [r6, r5]             ; 0238C420 0500c6e7
.loc_0238C424:
	pop      {r2, r3, r4, r5, r6, lr} ; 0238C424 7c40bde8
	bx       lr                       ; 0238C428 1eff2fe1
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C0          ; 0238C42C
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238C430


Spi_0238C434::
; Accesses hardware: SPI bus (touch/firmware/power)
; Contains a loop
; arm at 0x0238C434, 0xFC bytes, class: spi
; calls: Spi_0238C154
; called from 1 known site(s)
	.arm
	push     {r1, r2, r3, r4, r5, lr} ; 0238C434 3e402de9
	; HW: SPI bus (touch/firmware/power)
	ldr      r3, [pc, #0xe8]          ; 0238C438 e8309fe5
	cmp      r1, #1                   ; 0238C43C 010051e3
	blo      .loc_0238C520            ; 0238C440 3600003a
	add      r4, r0, r1               ; 0238C444 014080e0
	sub      r4, r4, #1               ; 0238C448 014044e2
	lsr      r4, r4, #8               ; 0238C44C 2444a0e1
	cmp      r4, r0, lsr #8           ; 0238C450 200454e1
	andhi    r1, r0, #0xff            ; 0238C454 ff100082
	and      ip, r0, #0xff0000        ; 0238C458 ffc800e2
	and      r4, r0, #0xff00          ; 0238C45C ff4c00e2
	rsbhi    r1, r1, #0x100           ; 0238C460 011c6182
	lsr      ip, ip, #0x10            ; 0238C464 2cc8a0e1
	lsr      r4, r4, #8               ; 0238C468 2444a0e1
	and      r0, r0, #0xff            ; 0238C46C ff0000e2
	lslhi    r1, r1, #0x10            ; 0238C470 0118a081
	strh     ip, [sp]                 ; 0238C474 b0c0cde1
	strh     r4, [sp, #2]             ; 0238C478 b240cde1
	strh     r0, [sp, #4]             ; 0238C47C b400cde1
	lsrhi    r1, r1, #0x10            ; 0238C480 2118a081
.loc_0238C484:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r3]                 ; 0238C484 b000d3e1
	tst      r0, #0x80                ; 0238C488 800010e3
	bne      .loc_0238C484            ; 0238C48C fcffff1a
	; HW: SPI bus (touch/firmware/power)
	ldr      r4, [pc, #0x94]          ; 0238C490 94409fe5
	mov      r0, #0x8900              ; 0238C494 890ca0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r0, [r3]                 ; 0238C498 b000c3e1
	mov      r0, #0xa                 ; 0238C49C 0a00a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r0, [r4]                 ; 0238C4A0 b000c4e1
	mov      r5, #0                   ; 0238C4A4 0050a0e3
	add      ip, sp, #0               ; 0238C4A8 00c08de2
	sub      lr, r4, #2               ; 0238C4AC 02e044e2
.loc_0238C4B0:
	ldrh     r0, [lr]                 ; 0238C4B0 b000dee1
	tst      r0, #0x80                ; 0238C4B4 800010e3
	bne      .loc_0238C4B0            ; 0238C4B8 fcffff1a
	lsl      r0, r5, #1               ; 0238C4BC 8500a0e1
	ldrh     r0, [ip, r0]             ; 0238C4C0 b0009ce1
	add      r5, r5, #1               ; 0238C4C4 015085e2
	and      r0, r0, #0xff            ; 0238C4C8 ff0000e2
	; HW: SPI bus (touch/firmware/power)
	strh     r0, [r4]                 ; 0238C4CC b000c4e1
	cmp      r5, #3                   ; 0238C4D0 030055e3
	blt      .loc_0238C4B0            ; 0238C4D4 f5ffffba
	sub      r1, r1, #1               ; 0238C4D8 011041e2
	mov      r4, #0                   ; 0238C4DC 0040a0e3
	b        .loc_0238C4FC            ; 0238C4E0 050000ea
.loc_0238C4E4:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r3]                 ; 0238C4E4 b000d3e1
	tst      r0, #0x80                ; 0238C4E8 800010e3
	bne      .loc_0238C4E4            ; 0238C4EC fcffff1a
	ldrb     r0, [r2, r4]             ; 0238C4F0 0400d2e7
	add      r4, r4, #1               ; 0238C4F4 014084e2
	; HW: SPI bus (touch/firmware/power)
	strh     r0, [r3, #2]             ; 0238C4F8 b200c3e1
.loc_0238C4FC:
	cmp      r4, r1                   ; 0238C4FC 010054e1
	blt      .loc_0238C4E4            ; 0238C500 f7ffffba
.loc_0238C504:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r3]                 ; 0238C504 b000d3e1
	tst      r0, #0x80                ; 0238C508 800010e3
	bne      .loc_0238C504            ; 0238C50C fcffff1a
	ldrb     r0, [r2, r4]             ; 0238C510 0400d2e7
	mov      r1, #0x8100              ; 0238C514 811ca0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r3]                 ; 0238C518 b010c3e1
	bl       Spi_0238C154             ; 0238C51C 0cffffeb
.loc_0238C520:
	pop      {r1, r2, r3, r4, r5, lr} ; 0238C520 3e40bde8
	bx       lr                       ; 0238C524 1eff2fe1
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C0          ; 0238C528
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238C52C


Spi_0238C530::
; Accesses hardware: SPI bus (touch/firmware/power)
; Contains a loop
; arm at 0x0238C530, 0xFC bytes, class: spi
; calls: Spi_0238C154
; called from 1 known site(s)
	.arm
	push     {r1, r2, r3, r4, r5, lr} ; 0238C530 3e402de9
	; HW: SPI bus (touch/firmware/power)
	ldr      r3, [pc, #0xe8]          ; 0238C534 e8309fe5
	cmp      r1, #1                   ; 0238C538 010051e3
	blo      .loc_0238C61C            ; 0238C53C 3600003a
	add      r4, r0, r1               ; 0238C540 014080e0
	sub      r4, r4, #1               ; 0238C544 014044e2
	lsr      r4, r4, #8               ; 0238C548 2444a0e1
	cmp      r4, r0, lsr #8           ; 0238C54C 200454e1
	andhi    r1, r0, #0xff            ; 0238C550 ff100082
	and      ip, r0, #0xff0000        ; 0238C554 ffc800e2
	and      r4, r0, #0xff00          ; 0238C558 ff4c00e2
	rsbhi    r1, r1, #0x100           ; 0238C55C 011c6182
	lsr      ip, ip, #0x10            ; 0238C560 2cc8a0e1
	lsr      r4, r4, #8               ; 0238C564 2444a0e1
	and      r0, r0, #0xff            ; 0238C568 ff0000e2
	lslhi    r1, r1, #0x10            ; 0238C56C 0118a081
	strh     ip, [sp]                 ; 0238C570 b0c0cde1
	strh     r4, [sp, #2]             ; 0238C574 b240cde1
	strh     r0, [sp, #4]             ; 0238C578 b400cde1
	lsrhi    r1, r1, #0x10            ; 0238C57C 2118a081
.loc_0238C580:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r3]                 ; 0238C580 b000d3e1
	tst      r0, #0x80                ; 0238C584 800010e3
	bne      .loc_0238C580            ; 0238C588 fcffff1a
	; HW: SPI bus (touch/firmware/power)
	ldr      r4, [pc, #0x94]          ; 0238C58C 94409fe5
	mov      r0, #0x8900              ; 0238C590 890ca0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r0, [r3]                 ; 0238C594 b000c3e1
	mov      r0, #2                   ; 0238C598 0200a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r0, [r4]                 ; 0238C59C b000c4e1
	mov      r5, #0                   ; 0238C5A0 0050a0e3
	add      ip, sp, #0               ; 0238C5A4 00c08de2
	sub      lr, r4, #2               ; 0238C5A8 02e044e2
.loc_0238C5AC:
	ldrh     r0, [lr]                 ; 0238C5AC b000dee1
	tst      r0, #0x80                ; 0238C5B0 800010e3
	bne      .loc_0238C5AC            ; 0238C5B4 fcffff1a
	lsl      r0, r5, #1               ; 0238C5B8 8500a0e1
	ldrh     r0, [ip, r0]             ; 0238C5BC b0009ce1
	add      r5, r5, #1               ; 0238C5C0 015085e2
	and      r0, r0, #0xff            ; 0238C5C4 ff0000e2
	; HW: SPI bus (touch/firmware/power)
	strh     r0, [r4]                 ; 0238C5C8 b000c4e1
	cmp      r5, #3                   ; 0238C5CC 030055e3
	blt      .loc_0238C5AC            ; 0238C5D0 f5ffffba
	sub      r1, r1, #1               ; 0238C5D4 011041e2
	mov      r4, #0                   ; 0238C5D8 0040a0e3
	b        .loc_0238C5F8            ; 0238C5DC 050000ea
.loc_0238C5E0:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r3]                 ; 0238C5E0 b000d3e1
	tst      r0, #0x80                ; 0238C5E4 800010e3
	bne      .loc_0238C5E0            ; 0238C5E8 fcffff1a
	ldrb     r0, [r2, r4]             ; 0238C5EC 0400d2e7
	add      r4, r4, #1               ; 0238C5F0 014084e2
	; HW: SPI bus (touch/firmware/power)
	strh     r0, [r3, #2]             ; 0238C5F4 b200c3e1
.loc_0238C5F8:
	cmp      r4, r1                   ; 0238C5F8 010054e1
	blt      .loc_0238C5E0            ; 0238C5FC f7ffffba
.loc_0238C600:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r3]                 ; 0238C600 b000d3e1
	tst      r0, #0x80                ; 0238C604 800010e3
	bne      .loc_0238C600            ; 0238C608 fcffff1a
	ldrb     r0, [r2, r4]             ; 0238C60C 0400d2e7
	mov      r1, #0x8100              ; 0238C610 811ca0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r3]                 ; 0238C614 b010c3e1
	bl       Spi_0238C154             ; 0238C618 cdfeffeb
.loc_0238C61C:
	pop      {r1, r2, r3, r4, r5, lr} ; 0238C61C 3e40bde8
	bx       lr                       ; 0238C620 1eff2fe1
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C0          ; 0238C624
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238C628


Spi_0238C62C::
; Accesses hardware: SPI bus (touch/firmware/power)
; Contains a loop
; arm at 0x0238C62C, 0x84 bytes, class: spi
; calls: Spi_0238C154
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0238C62C 70402de9
	and      r1, r0, #0xff0000        ; 0238C630 ff1800e2
	lsr      r1, r1, #0x10            ; 0238C634 2118a0e1
	and      r2, r0, #0xff00          ; 0238C638 ff2c00e2
	lsl      r2, r2, #8               ; 0238C63C 0224a0e1
	; HW: SPI bus (touch/firmware/power)
	ldr      r3, [pc, #0x60]          ; 0238C640 60309fe5
	lsl      r1, r1, #0x10            ; 0238C644 0118a0e1
	and      r5, r0, #0xff            ; 0238C648 ff5000e2
	lsr      r0, r1, #0x10            ; 0238C64C 2108a0e1
	lsr      r4, r2, #0x10            ; 0238C650 2248a0e1
.loc_0238C654:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r1, [r3]                 ; 0238C654 b010d3e1
	tst      r1, #0x80                ; 0238C658 800011e3
	bne      .loc_0238C654            ; 0238C65C fcffff1a
	; HW: SPI bus (touch/firmware/power)
	ldr      r1, [pc, #0x44]          ; 0238C660 44109fe5
	mov      r2, #0x8900              ; 0238C664 892ca0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r2, [r3]                 ; 0238C668 b020c3e1
	mov      r2, #0xdb                ; 0238C66C db20a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r2, [r1]                 ; 0238C670 b020c1e1
	sub      r6, r1, #2               ; 0238C674 026041e2
.loc_0238C678:
	ldrh     r1, [r6]                 ; 0238C678 b010d6e1
	tst      r1, #0x80                ; 0238C67C 800011e3
	bne      .loc_0238C678            ; 0238C680 fcffff1a
	bl       Spi_0238C154             ; 0238C684 b2feffeb
	mov      r0, r4                   ; 0238C688 0400a0e1
	bl       Spi_0238C154             ; 0238C68C b0feffeb
	mov      r1, #0x8100              ; 0238C690 811ca0e3
	mov      r0, r5                   ; 0238C694 0500a0e1
	strh     r1, [r6]                 ; 0238C698 b010c6e1
	bl       Spi_0238C154             ; 0238C69C acfeffeb
	pop      {r4, r5, r6, lr}         ; 0238C6A0 7040bde8
	bx       lr                       ; 0238C6A4 1eff2fe1
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C0          ; 0238C6A8
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238C6AC


Spi_0238C6B0::
; Accesses hardware: SPI bus (touch/firmware/power)
; Contains a loop
; arm at 0x0238C6B0, 0x84 bytes, class: spi
; calls: Spi_0238C154
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0238C6B0 70402de9
	and      r1, r0, #0xff0000        ; 0238C6B4 ff1800e2
	lsr      r1, r1, #0x10            ; 0238C6B8 2118a0e1
	and      r2, r0, #0xff00          ; 0238C6BC ff2c00e2
	lsl      r2, r2, #8               ; 0238C6C0 0224a0e1
	; HW: SPI bus (touch/firmware/power)
	ldr      r3, [pc, #0x60]          ; 0238C6C4 60309fe5
	lsl      r1, r1, #0x10            ; 0238C6C8 0118a0e1
	and      r5, r0, #0xff            ; 0238C6CC ff5000e2
	lsr      r0, r1, #0x10            ; 0238C6D0 2108a0e1
	lsr      r4, r2, #0x10            ; 0238C6D4 2248a0e1
.loc_0238C6D8:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r1, [r3]                 ; 0238C6D8 b010d3e1
	tst      r1, #0x80                ; 0238C6DC 800011e3
	bne      .loc_0238C6D8            ; 0238C6E0 fcffff1a
	; HW: SPI bus (touch/firmware/power)
	ldr      r1, [pc, #0x44]          ; 0238C6E4 44109fe5
	mov      r2, #0x8900              ; 0238C6E8 892ca0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r2, [r3]                 ; 0238C6EC b020c3e1
	mov      r2, #0xd8                ; 0238C6F0 d820a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r2, [r1]                 ; 0238C6F4 b020c1e1
	sub      r6, r1, #2               ; 0238C6F8 026041e2
.loc_0238C6FC:
	ldrh     r1, [r6]                 ; 0238C6FC b010d6e1
	tst      r1, #0x80                ; 0238C700 800011e3
	bne      .loc_0238C6FC            ; 0238C704 fcffff1a
	bl       Spi_0238C154             ; 0238C708 91feffeb
	mov      r0, r4                   ; 0238C70C 0400a0e1
	bl       Spi_0238C154             ; 0238C710 8ffeffeb
	mov      r1, #0x8100              ; 0238C714 811ca0e3
	mov      r0, r5                   ; 0238C718 0500a0e1
	strh     r1, [r6]                 ; 0238C71C b010c6e1
	bl       Spi_0238C154             ; 0238C720 8bfeffeb
	pop      {r4, r5, r6, lr}         ; 0238C724 7040bde8
	bx       lr                       ; 0238C728 1eff2fe1
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C0          ; 0238C72C
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238C730


Spi_0238C734::
; Accesses hardware: SPI bus (touch/firmware/power)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238C734, 0x40 bytes, class: spi
; called from 1 known site(s)
	.arm
	; HW: SPI bus (touch/firmware/power)
	ldr      r2, [pc, #0x30]          ; 0238C734 30209fe5
.loc_0238C738:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r2]                 ; 0238C738 b000d2e1
	tst      r0, #0x80                ; 0238C73C 800010e3
	bne      .loc_0238C738            ; 0238C740 fcffff1a
	; HW: SPI bus (touch/firmware/power)
	ldr      r0, [pc, #0x24]          ; 0238C744 24009fe5
	mov      r1, #0x8100              ; 0238C748 811ca0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r2]                 ; 0238C74C b010c2e1
	mov      r1, #0xb9                ; 0238C750 b910a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r0]                 ; 0238C754 b010c0e1
	sub      r1, r0, #2               ; 0238C758 021040e2
.loc_0238C75C:
	ldrh     r0, [r1]                 ; 0238C75C b000d1e1
	tst      r0, #0x80                ; 0238C760 800010e3
	bne      .loc_0238C75C            ; 0238C764 fcffff1a
	bx       lr                       ; 0238C768 1eff2fe1
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C0          ; 0238C76C
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238C770


Spi_0238C774::
; Accesses hardware: SPI bus (touch/firmware/power)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238C774, 0x40 bytes, class: spi
; called from 1 known site(s)
	.arm
	; HW: SPI bus (touch/firmware/power)
	ldr      r2, [pc, #0x30]          ; 0238C774 30209fe5
.loc_0238C778:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r2]                 ; 0238C778 b000d2e1
	tst      r0, #0x80                ; 0238C77C 800010e3
	bne      .loc_0238C778            ; 0238C780 fcffff1a
	; HW: SPI bus (touch/firmware/power)
	ldr      r0, [pc, #0x24]          ; 0238C784 24009fe5
	mov      r1, #0x8100              ; 0238C788 811ca0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r2]                 ; 0238C78C b010c2e1
	mov      r1, #0xab                ; 0238C790 ab10a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r0]                 ; 0238C794 b010c0e1
	sub      r1, r0, #2               ; 0238C798 021040e2
.loc_0238C79C:
	ldrh     r0, [r1]                 ; 0238C79C b000d1e1
	tst      r0, #0x80                ; 0238C7A0 800010e3
	bne      .loc_0238C79C            ; 0238C7A4 fcffff1a
	bx       lr                       ; 0238C7A8 1eff2fe1
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C0          ; 0238C7AC
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238C7B0


Spi_0238C7B4::
; Accesses hardware: SPI bus (touch/firmware/power)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238C7B4, 0x40 bytes, class: spi
; called from 1 known site(s)
	.arm
	; HW: SPI bus (touch/firmware/power)
	ldr      r2, [pc, #0x30]          ; 0238C7B4 30209fe5
.loc_0238C7B8:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r2]                 ; 0238C7B8 b000d2e1
	tst      r0, #0x80                ; 0238C7BC 800010e3
	bne      .loc_0238C7B8            ; 0238C7C0 fcffff1a
	; HW: SPI bus (touch/firmware/power)
	ldr      r0, [pc, #0x24]          ; 0238C7C4 24009fe5
	mov      r1, #0x8100              ; 0238C7C8 811ca0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r2]                 ; 0238C7CC b010c2e1
	mov      r1, #0xc7                ; 0238C7D0 c710a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r0]                 ; 0238C7D4 b010c0e1
	sub      r1, r0, #2               ; 0238C7D8 021040e2
.loc_0238C7DC:
	ldrh     r0, [r1]                 ; 0238C7DC b000d1e1
	tst      r0, #0x80                ; 0238C7E0 800010e3
	bne      .loc_0238C7DC            ; 0238C7E4 fcffff1a
	bx       lr                       ; 0238C7E8 1eff2fe1
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C0          ; 0238C7EC
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238C7F0


Spi_0238C7F4::
; Accesses hardware: SPI bus (touch/firmware/power)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238C7F4, 0x88 bytes, class: spi
; called from 1 known site(s)
	.arm
	; HW: SPI bus (touch/firmware/power)
	ldr      ip, [pc, #0x78]          ; 0238C7F4 78c09fe5
	; HW: SPI bus (touch/firmware/power)
	ldr      r2, [pc, #0x78]          ; 0238C7F8 78209fe5
.loc_0238C7FC:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r1, [r2]                 ; 0238C7FC b010d2e1
	tst      r1, #0x80                ; 0238C800 800011e3
	bne      .loc_0238C7FC            ; 0238C804 fcffff1a
	mov      r1, #0x8900              ; 0238C808 891ca0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r2]                 ; 0238C80C b010c2e1
	mov      r1, #0x9f                ; 0238C810 9f10a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [ip]                 ; 0238C814 b010cce1
	sub      r2, ip, #2               ; 0238C818 02204ce2
.loc_0238C81C:
	ldrh     r1, [r2]                 ; 0238C81C b010d2e1
	tst      r1, #0x80                ; 0238C820 800011e3
	bne      .loc_0238C81C            ; 0238C824 fcffff1a
	mov      r1, #0                   ; 0238C828 0010a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [ip]                 ; 0238C82C b010cce1
	sub      r3, ip, #2               ; 0238C830 02304ce2
.loc_0238C834:
	ldrh     r1, [r3]                 ; 0238C834 b010d3e1
	tst      r1, #0x80                ; 0238C838 800011e3
	bne      .loc_0238C834            ; 0238C83C fcffff1a
	; HW: SPI bus (touch/firmware/power)
	ldrh     r2, [ip]                 ; 0238C840 b020dce1
	mov      r1, #0x8100              ; 0238C844 811ca0e3
	strb     r2, [r0]                 ; 0238C848 0020c0e5
	strh     r1, [r3]                 ; 0238C84C b010c3e1
	mov      r1, #0                   ; 0238C850 0010a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [ip]                 ; 0238C854 b010cce1
	sub      r2, ip, #2               ; 0238C858 02204ce2
.loc_0238C85C:
	ldrh     r1, [r2]                 ; 0238C85C b010d2e1
	tst      r1, #0x80                ; 0238C860 800011e3
	bne      .loc_0238C85C            ; 0238C864 fcffff1a
	; HW: SPI bus (touch/firmware/power)
	ldrh     r1, [ip]                 ; 0238C868 b010dce1
	strb     r1, [r0, #1]             ; 0238C86C 0110c0e5
	bx       lr                       ; 0238C870 1eff2fe1
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238C874
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C0          ; 0238C878


Spi_0238C87C::
; Accesses hardware: SPI bus (touch/firmware/power)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238C87C, 0x40 bytes, class: spi
; called from 1 known site(s)
	.arm
	; HW: SPI bus (touch/firmware/power)
	ldr      r2, [pc, #0x30]          ; 0238C87C 30209fe5
.loc_0238C880:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r2]                 ; 0238C880 b000d2e1
	tst      r0, #0x80                ; 0238C884 800010e3
	bne      .loc_0238C880            ; 0238C888 fcffff1a
	; HW: SPI bus (touch/firmware/power)
	ldr      r0, [pc, #0x24]          ; 0238C88C 24009fe5
	mov      r1, #0x8100              ; 0238C890 811ca0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r2]                 ; 0238C894 b010c2e1
	mov      r1, #0xff                ; 0238C898 ff10a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r0]                 ; 0238C89C b010c0e1
	sub      r1, r0, #2               ; 0238C8A0 021040e2
.loc_0238C8A4:
	ldrh     r0, [r1]                 ; 0238C8A4 b000d1e1
	tst      r0, #0x80                ; 0238C8A8 800010e3
	bne      .loc_0238C8A4            ; 0238C8AC fcffff1a
	bx       lr                       ; 0238C8B0 1eff2fe1
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C0          ; 0238C8B4
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238C8B8


Arm7Sub_0238C8BC::
; Accesses hardware: SPI bus (touch/firmware/power)
; Uses multiply instructions
; Contains a loop
; arm at 0x0238C8BC, 0xE0 bytes, class: spi
; calls: Arm7Sub_0238629C, Arm7Sub_02386258, Arm7Sub_02386380, Arm7Sub_02386510, Arm7Sub_0238C99C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0238C8BC f0412de9
	ldr      r0, [pc, #0xb8]          ; 0238C8C0 b8009fe5
	mov      r3, #0                   ; 0238C8C4 0030a0e3
	str      r3, [r0, #0x20]          ; 0238C8C8 203080e5
	mov      r1, #0x14                ; 0238C8CC 1410a0e3
	str      r1, [r0, #0x24]          ; 0238C8D0 241080e5
	str      r1, [r0, #0x28]          ; 0238C8D4 281080e5
	mov      r2, r3                   ; 0238C8D8 0320a0e1
.loc_0238C8DC:
	lsl      r1, r3, #1               ; 0238C8DC 8310a0e1
	add      r3, r3, #1               ; 0238C8E0 013083e2
	strh     r2, [r0, r1]             ; 0238C8E4 b12080e1
	cmp      r3, #0x10                ; 0238C8E8 100053e3
	blt      .loc_0238C8DC            ; 0238C8EC faffffba
	bl       Arm7Sub_0238629C         ; 0238C8F0 69e6ffeb
	cmp      r0, #0                   ; 0238C8F4 000050e3
	bne      .loc_0238C900            ; 0238C8F8 0000001a
	bl       Arm7Sub_02386258         ; 0238C8FC 55e6ffeb
.loc_0238C900:
	ldr      r7, [pc, #0x7c]          ; 0238C900 7c709fe5
	ldr      r5, [pc, #0x7c]          ; 0238C904 7c509fe5
	mov      r8, #0                   ; 0238C908 0080a0e3
	mov      r4, #0x28                ; 0238C90C 2840a0e3
.loc_0238C910:
	mul      r6, r8, r4               ; 0238C910 980406e0
	add      r0, r7, r6               ; 0238C914 060087e0
	bl       Arm7Sub_02386380         ; 0238C918 98e6ffeb
	mov      r1, r5                   ; 0238C91C 0510a0e1
	add      r0, r7, r6               ; 0238C920 060087e0
	bl       Arm7Sub_02386510         ; 0238C924 f9e6ffeb
	add      r8, r8, #1               ; 0238C928 018088e2
	cmp      r8, #4                   ; 0238C92C 040058e3
	blt      .loc_0238C910            ; 0238C930 f6ffffba
	; HW: SPI bus (touch/firmware/power)
	ldr      r2, [pc, #0x50]          ; 0238C934 50209fe5
.loc_0238C938:
	; HW: SPI bus (touch/firmware/power)
	ldrh     r0, [r2]                 ; 0238C938 b000d2e1
	tst      r0, #0x80                ; 0238C93C 800010e3
	bne      .loc_0238C938            ; 0238C940 fcffff1a
	ldr      r1, [pc, #0x44]          ; 0238C944 44109fe5
	; HW: SPI bus (touch/firmware/power)
	ldr      r0, [pc, #0x44]          ; 0238C948 44009fe5
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r2]                 ; 0238C94C b010c2e1
	mov      r1, #0x84                ; 0238C950 8410a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r0]                 ; 0238C954 b010c0e1
	sub      r4, r0, #2               ; 0238C958 024040e2
.loc_0238C95C:
	ldrh     r0, [r4]                 ; 0238C95C b000d4e1
	tst      r0, #0x80                ; 0238C960 800010e3
	bne      .loc_0238C95C            ; 0238C964 fcffff1a
	bl       Arm7Sub_0238C99C         ; 0238C968 0b0000eb
	ldr      r0, [pc, #0x24]          ; 0238C96C 24009fe5
	strh     r0, [r4]                 ; 0238C970 b000c4e1
	bl       Arm7Sub_0238C99C         ; 0238C974 080000eb
	pop      {r4, r5, r6, r7, r8, lr} ; 0238C978 f041bde8
	bx       lr                       ; 0238C97C 1eff2fe1
	.word    0x03809C08          ; 0238C980
	.word    0x03809C34          ; 0238C984
	.word    0x54505641          ; 0238C988
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C0          ; 0238C98C
	.word    0x00008A01          ; 0238C990
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238C994
	.word    0x00008201          ; 0238C998


Arm7Sub_0238C99C::
; Accesses hardware: SPI bus (touch/firmware/power)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238C99C, 0x24 bytes, class: spi
; called from 1 known site(s)
	.arm
	; HW: SPI bus (touch/firmware/power)
	ldr      r0, [pc, #0x18]          ; 0238C99C 18009fe5
	mov      r1, #0                   ; 0238C9A0 0010a0e3
	; HW: SPI bus (touch/firmware/power)
	strh     r1, [r0]                 ; 0238C9A4 b010c0e1
	sub      r1, r0, #2               ; 0238C9A8 021040e2
.loc_0238C9AC:
	ldrh     r0, [r1]                 ; 0238C9AC b000d1e1
	tst      r0, #0x80                ; 0238C9B0 800010e3
	bne      .loc_0238C9AC            ; 0238C9B4 fcffff1a
	bx       lr                       ; 0238C9B8 1eff2fe1
	; HW: SPI bus (touch/firmware/power)
	.word    0x040001C2          ; 0238C9BC

