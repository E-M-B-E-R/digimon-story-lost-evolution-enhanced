; irq/irq_0215C100.s  0x0215C100-0x0215C6B8  (irq)
; Interrupt control and waiting (IME/IE/IF, IntrWait/Halt). Categories are heuristic.

	.text


Irq_0215C100::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); IME/IE/IF interrupt regs
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0215C100, 0x58 bytes, class: irq
; called from 0 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 0215C100 00402de9
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      ip, #0x4000000           ; 0215C104 01c3a0e3
	; HW: IME/IE/IF interrupt regs
	add      ip, ip, #0x210           ; 0215C108 21ce8ce2
	; HW: IME/IE/IF interrupt regs
	ldr      r1, [ip, #-8]            ; 0215C10C 08101ce5
	cmp      r1, #0                   ; 0215C110 000051e3
	ldmeq    sp!, {pc}                ; 0215C114 0080bd08
	ldm      ip, {r1, r2}             ; 0215C118 06009ce8
	ands     r1, r1, r2               ; 0215C11C 021011e0
	ldmeq    sp!, {pc}                ; 0215C120 0080bd08
	mov      r3, #0x80000000          ; 0215C124 0231a0e3
.loc_0215C128:
	clz      r0, r1                   ; 0215C128 110f6fe1
	bics     r1, r1, r3, lsr r0       ; 0215C12C 3310d1e1
	bne      .loc_0215C128            ; 0215C130 fcffff1a
	lsr      r1, r3, r0               ; 0215C134 3310a0e1
	str      r1, [ip, #4]             ; 0215C138 04108ce5
	rsbs     r0, r0, #0x1f            ; 0215C13C 1f0070e2
	ldr      r1, [pc, #8]             ; 0215C140 08109fe5
	ldr      r0, [r1, r0, lsl #2]     ; 0215C144 000191e7
	ldr      lr, [pc, #4]             ; 0215C148 04e09fe5
	bx       r0                       ; 0215C14C 10ff2fe1
	.word    0x027E0000          ; 0215C150
	.word    0x01FF8058          ; 0215C154


Sub_0215C158::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0215C158, 0xC4 bytes
; called from 0 known site(s)
	.arm
	ldr      ip, [pc, #0x148]         ; 0215C158 48c19fe5
	mov      r3, #0                   ; 0215C15C 0030a0e3
	ldr      ip, [ip]                 ; 0215C160 00c09ce5
	mov      r2, #1                   ; 0215C164 0120a0e3
	cmp      ip, #0                   ; 0215C168 00005ce3
	beq      .loc_0215C1A8            ; 0215C16C 0d00000a
.loc_0215C170:
	str      r2, [ip, #0x64]          ; 0215C170 64208ce5
	str      r3, [ip, #0x78]          ; 0215C174 78308ce5
	str      r3, [ip, #0x7c]          ; 0215C178 7c308ce5
	ldr      r0, [ip, #0x80]          ; 0215C17C 80009ce5
	str      r3, [ip, #0x80]          ; 0215C180 80308ce5
	mov      ip, r0                   ; 0215C184 00c0a0e1
	cmp      ip, #0                   ; 0215C188 00005ce3
	bne      .loc_0215C170            ; 0215C18C f7ffff1a
	ldr      ip, [pc, #0x110]         ; 0215C190 10c19fe5
	str      r3, [ip]                 ; 0215C194 00308ce5
	str      r3, [ip, #4]             ; 0215C198 04308ce5
	; ptr 0x0215C1E0
	ldr      ip, [pc, #0x108]         ; 0215C19C 08c19fe5
	mov      r1, #1                   ; 0215C1A0 0110a0e3
	strh     r1, [ip]                 ; 0215C1A4 b010cce1
.loc_0215C1A8:
	; ptr 0x0215C1E0
	ldr      ip, [pc, #0xfc]          ; 0215C1A8 fcc09fe5
	ldrh     r1, [ip]                 ; 0215C1AC b010dce1
	cmp      r1, #0                   ; 0215C1B0 000051e3
	popeq    {pc}                     ; 0215C1B4 04f09d04
	mov      r1, #0                   ; 0215C1B8 0010a0e3
	strh     r1, [ip]                 ; 0215C1BC b010cce1
	mov      r3, #0xd2                ; 0215C1C0 d230a0e3
	msr      cpsr_c, r3               ; 0215C1C4 03f021e1
	add      r2, ip, #8               ; 0215C1C8 08208ce2
	ldr      r1, [r2]                 ; 0215C1CC 001092e5
.loc_0215C1D0:
	cmp      r1, #0                   ; 0215C1D0 000051e3
	ldrhne   r0, [r1, #0x64]          ; 0215C1D4 b406d111
	cmpne    r0, #1                   ; 0215C1D8 01005013
	ldrne    r1, [r1, #0x68]          ; 0215C1DC 68109115
	bne      .loc_0215C1D0            ; 0215C1E0 faffff1a
	cmp      r1, #0                   ; 0215C1E4 000051e3
	bne      .loc_0215C1F8            ; 0215C1E8 0200001a
.loc_0215C1EC:
	mov      r3, #0x92                ; 0215C1EC 9230a0e3
	msr      cpsr_c, r3               ; 0215C1F0 03f021e1
	pop      {pc}                     ; 0215C1F4 04f09de4
.loc_0215C1F8:
	ldr      r0, [ip, #4]             ; 0215C1F8 04009ce5
	cmp      r1, r0                   ; 0215C1FC 000051e1
	beq      .loc_0215C1EC            ; 0215C200 f9ffff0a
	ldr      r3, [ip, #0xc]           ; 0215C204 0c309ce5
	cmp      r3, #0                   ; 0215C208 000053e3
	beq      .loc_0215C220            ; 0215C20C 0300000a
	push     {r0, r1, ip}             ; 0215C210 03102de9
	mov      lr, pc                   ; 0215C214 0fe0a0e1
	bx       r3                       ; 0215C218 13ff2fe1


Sub_0215C21C::
; Leaf function (calls nothing)
; arm at 0x0215C21C, 0x9C bytes
; called from 0 known site(s)
	.arm
	pop      {r0, r1, ip}             ; 0215C21C 0310bde8
.loc_0215C220:
	str      r1, [ip, #4]             ; 0215C220 04108ce5
	mrs      r2, spsr                 ; 0215C224 00204fe1
	str      r2, [r0, #0]!            ; 0215C228 0020a0e5
	push     {r0, r1}                 ; 0215C22C 03002de9
	add      r0, r0, #0               ; 0215C230 000080e2
	add      r0, r0, #0x48            ; 0215C234 480080e2
	; func pointer
	ldr      r1, [pc, #0x70]          ; 0215C238 70109fe5
	blx      r1                       ; 0215C23C 31ff2fe1
	pop      {r0, r1}                 ; 0215C240 0300bde8
	ldmib    sp!, {r2, r3}            ; 0215C244 0c00bde9
	stmib    r0!, {r2, r3}            ; 0215C248 0c00a0e9
	ldmib    sp!, {r2, r3, ip, lr}    ; 0215C24C 0c50bde9
	stmib    r0, {r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, sp, lr} ^ ; 0215C250 fc7fc0e9
	add      r0, r0, #0x34            ; 0215C254 340080e2
	stmib    r0!, {lr}                ; 0215C258 0040a0e9
	mov      r3, #0xd3                ; 0215C25C d330a0e3
	msr      cpsr_c, r3               ; 0215C260 03f021e1
	stmib    r0!, {sp}                ; 0215C264 0020a0e9
	stmdb    sp!, {r1}                ; 0215C268 02002de9
	add      r0, r1, #0               ; 0215C26C 000081e2
	add      r0, r0, #0x48            ; 0215C270 480080e2
	; func pointer
	ldr      r1, [pc, #0x38]          ; 0215C274 38109fe5
	blx      r1                       ; 0215C278 31ff2fe1
	ldm      sp!, {r1}                ; 0215C27C 0200bde8
	ldr      sp, [r1, #0x44]          ; 0215C280 44d091e5
	mov      r3, #0xd2                ; 0215C284 d230a0e3
	msr      cpsr_c, r3               ; 0215C288 03f021e1
	ldr      r2, [r1, #0]!            ; 0215C28C 0020b1e5
	msr      spsr_fc, r2              ; 0215C290 02f069e1
	ldr      lr, [r1, #0x40]          ; 0215C294 40e091e5
	ldmib    r1, {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, sp, lr} ^ ; 0215C298 ff7fd1e9
	mov      r0, r0                   ; 0215C29C 0000a0e1
	stmda    sp!, {r0, r1, r2, r3, ip, lr} ; 0215C2A0 0f502de8
	ldm      sp!, {pc}                ; 0215C2A4 0080bde8
	.word    0x027E0060          ; 0215C2A8
	.word    0x0215C1E0          ; 0215C2AC
	; func pointer -> Math_0200D468
	.word    0x0200D468          ; 0215C2B0
	; func pointer -> Math_0200D4A8
	.word    0x0200D4A8          ; 0215C2B4


Irq_0215C2B8::
; Accesses hardware: IME/IE/IF interrupt regs
; Contains a loop
; arm at 0x0215C2B8, 0x2C bytes, class: irq
; calls: CacheMpu_0215C3C4, Ipc_0215C2E4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0215C2B8 08402de9
.loc_0215C2BC:
	bl       #0x2168c40               ; 0215C2BC 5f3200eb
	cmp      r0, #0                   ; 0215C2C0 000050e3
	beq      .loc_0215C2BC            ; 0215C2C4 fcffff0a
	; HW: IME/IE/IF interrupt regs
	ldr      r1, [pc, #0x10]          ; 0215C2C8 10109fe5
	mov      r0, #0                   ; 0215C2CC 0000a0e3
	; HW: IME/IE/IF interrupt regs
	strh     r0, [r1]                 ; 0215C2D0 b000c1e1
	bl       CacheMpu_0215C3C4        ; 0215C2D4 3a0000eb
	bl       Ipc_0215C2E4             ; 0215C2D8 010000eb
	pop      {r3, pc}                 ; 0215C2DC 0880bde8
	; HW: IME/IE/IF interrupt regs
	.word    0x04000208          ; 0215C2E0


Ipc_0215C2E4::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); IME/IE/IF interrupt regs; IPC sync/FIFO
; Contains a loop
; arm at 0x0215C2E4, 0xCC bytes, class: ipc
; calls: Memset_0215C3B0
; called from 1 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      ip, #0x4000000           ; 0215C2E4 01c3a0e3
	; HW: IME/IE/IF interrupt regs
	str      ip, [ip, #0x208]         ; 0215C2E8 08c28ce5
	ldr      r1, [pc, #0x9c]          ; 0215C2EC 9c109fe5
	add      r1, r1, #0x3fc0          ; 0215C2F0 ff1d81e2
	add      r1, r1, #0x3c            ; 0215C2F4 3c1081e2
	mov      r0, #0                   ; 0215C2F8 0000a0e3
	str      r0, [r1]                 ; 0215C2FC 000081e5
	; HW: IPC sync/FIFO
	ldr      r1, [pc, #0x8c]          ; 0215C300 8c109fe5
.loc_0215C304:
	; HW: IPC sync/FIFO
	ldrh     r0, [r1]                 ; 0215C304 b000d1e1
	and      r0, r0, #0xf             ; 0215C308 0f0000e2
	cmp      r0, #1                   ; 0215C30C 010050e3
	bne      .loc_0215C304            ; 0215C310 fbffff1a
	mov      r0, #0x100               ; 0215C314 010ca0e3
	; HW: IPC sync/FIFO
	strh     r0, [r1]                 ; 0215C318 b000c1e1
	mov      r0, #0                   ; 0215C31C 0000a0e3
	ldr      r3, [pc, #0x70]          ; 0215C320 70309fe5
	ldr      r4, [r3]                 ; 0215C324 004093e5
	ldr      r1, [pc, #0x6c]          ; 0215C328 6c109fe5
	mov      r2, #0x80                ; 0215C32C 8020a0e3
	bl       Memset_0215C3B0          ; 0215C330 1e0000eb
	str      r4, [r3]                 ; 0215C334 004083e5
	ldr      r1, [pc, #0x60]          ; 0215C338 60109fe5
	mov      r2, #0x18                ; 0215C33C 1820a0e3
	bl       Memset_0215C3B0          ; 0215C340 1a0000eb
	ldr      r1, [pc, #0x58]          ; 0215C344 58109fe5
	strh     r0, [r1]                 ; 0215C348 b000c1e1
	ldr      r1, [pc, #0x54]          ; 0215C34C 54109fe5
	mov      r2, #0x64                ; 0215C350 6420a0e3
	bl       Memset_0215C3B0          ; 0215C354 150000eb
	; HW: IPC sync/FIFO
	ldr      r1, [pc, #0x34]          ; 0215C358 34109fe5
.loc_0215C35C:
	; HW: IPC sync/FIFO
	ldrh     r0, [r1]                 ; 0215C35C b000d1e1
	and      r0, r0, #0xf             ; 0215C360 0f0000e2
	cmp      r0, #1                   ; 0215C364 010050e3
	beq      .loc_0215C35C            ; 0215C368 fbffff0a
	mov      r0, #0                   ; 0215C36C 0000a0e3
	; HW: IPC sync/FIFO
	strh     r0, [r1]                 ; 0215C370 b000c1e1
	ldr      r3, [pc, #0x30]          ; 0215C374 30309fe5
	ldr      ip, [r3, #0x24]          ; 0215C378 24c093e5
	mov      lr, ip                   ; 0215C37C 0ce0a0e1
	ldr      fp, [pc, #0x18]          ; 0215C380 18b09fe5
	ldm      fp, {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl} ; 0215C384 ff079be8
	mov      fp, #0                   ; 0215C388 00b0a0e3
	bx       ip                       ; 0215C38C 1cff2fe1
	.word    0x027E0000          ; 0215C390
	; HW: IPC sync/FIFO
	.word    0x04000180          ; 0215C394
	.word    0x02FFFD9C          ; 0215C398
	.word    0x02FFFD80          ; 0215C39C
	.word    0x02FFFF80          ; 0215C3A0
	.word    0x02FFFF98          ; 0215C3A4
	.word    0x02FFFF9C          ; 0215C3A8
	.word    0x02FFFE00          ; 0215C3AC


Memset_0215C3B0::
; Small leaf loop that only stores memory (memset/fill-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0215C3B0, 0x14 bytes, class: memset
; called from 1 known site(s)
	.arm
	add      ip, r1, r2               ; 0215C3B0 02c081e0
.loc_0215C3B4:
	cmp      r1, ip                   ; 0215C3B4 0c0051e1
	stmlt    r1!, {r0}                ; 0215C3B8 0100a1b8
	blt      .loc_0215C3B4            ; 0215C3BC fcffffba
	bx       lr                       ; 0215C3C0 1eff2fe1


CacheMpu_0215C3C4::
; Uses CP15 (cache/MPU/TCM control)
; Contains a loop
; arm at 0x0215C3C4, 0xC0 bytes, class: cache_mpu
; calls: Card_0215C484
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0215C3C4 10402de9
	mov      r4, r0                   ; 0215C3C8 0040a0e1
	cmp      r4, #0                   ; 0215C3CC 000054e3
	movne    r0, #0                   ; 0215C3D0 0000a013
	ldreq    r0, [pc, #0xa0]          ; 0215C3D4 a0009f05
	ldreq    r0, [r0]                 ; 0215C3D8 00009005
	stmdb    sp!, {r0}                ; 0215C3DC 01002de9
	cmp      r0, #0x8000              ; 0215C3E0 020950e3
	ldrhs    r1, [pc, #0x94]          ; 0215C3E4 94109f25
	movhs    r2, #0x160               ; 0215C3E8 162ea023
	blhs     Card_0215C484            ; 0215C3EC 2400002b
	ldr      ip, [pc, #0x88]          ; 0215C3F0 88c09fe5
	ldr      r0, [ip, #0x20]          ; 0215C3F4 20009ce5
	ldr      r1, [ip, #0x28]          ; 0215C3F8 28109ce5
	ldr      r2, [ip, #0x2c]          ; 0215C3FC 2c209ce5
	ldr      r3, [sp]                 ; 0215C400 00309de5
	add      r0, r0, r3               ; 0215C404 030080e0
	subs     r3, r0, #0x8000          ; 0215C408 023950e2
	movlt    r0, #0x8000              ; 0215C40C 0209a0b3
	sublt    r1, r1, r3               ; 0215C410 031041b0
	addlt    r2, r2, r3               ; 0215C414 032082b0
	cmp      r2, #0                   ; 0215C418 000052e3
	blgt     Card_0215C484            ; 0215C41C 180000cb
	ldr      ip, [pc, #0x58]          ; 0215C420 58c09fe5
	ldr      r0, [ip, #0x30]          ; 0215C424 30009ce5
	ldr      r1, [ip, #0x38]          ; 0215C428 38109ce5
	ldr      r2, [ip, #0x3c]          ; 0215C42C 3c209ce5
	ldr      r3, [sp]                 ; 0215C430 00309de5
	add      r0, r0, r3               ; 0215C434 030080e0
	cmp      r2, #0                   ; 0215C438 000052e3
	blgt     Card_0215C484            ; 0215C43C 100000cb
	ldm      sp!, {r0}                ; 0215C440 0100bde8
	mov      r1, #0                   ; 0215C444 0010a0e3
.loc_0215C448:
	mov      r0, #0                   ; 0215C448 0000a0e3
.loc_0215C44C:
	orr      r2, r1, r0               ; 0215C44C 002081e1
	; CP15 system control (cache/MPU/TCM)
	mcr      p15, #0, r2, c7, c10, #2 ; 0215C450 5a2f07ee
	add      r0, r0, #0x20            ; 0215C454 200080e2
	cmp      r0, #0x400               ; 0215C458 010b50e3
	blt      .loc_0215C44C            ; 0215C45C faffffba
	adds     r1, r1, #0x40000000      ; 0215C460 011191e2
	bne      .loc_0215C448            ; 0215C464 f7ffff1a
	mov      r0, #0                   ; 0215C468 0000a0e3
	; CP15 system control (cache/MPU/TCM)
	mcr      p15, #0, r0, c7, c6, #0  ; 0215C46C 160f07ee
	; CP15 system control (cache/MPU/TCM)
	mcr      p15, #0, r0, c7, c5, #0  ; 0215C470 150f07ee
	; CP15 system control (cache/MPU/TCM)
	mcr      p15, #0, r0, c7, c10, #4 ; 0215C474 9a0f07ee
	pop      {r4, pc}                 ; 0215C478 1080bde8
	.word    0x02FFFC2C          ; 0215C47C
	.word    0x02FFFE00          ; 0215C480


Card_0215C484::
; Accesses hardware: Game card bus (AUXSPICNT/ROMCTRL/commands); Game card data
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0215C484, 0xD4 bytes, class: card
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0215C484 f0412de9
	ldr      r4, [pc, #0xb4]          ; 0215C488 b4409fe5
	ldr      r3, [pc, #0xb4]          ; 0215C48C b4309fe5
	ldr      r5, [r4]                 ; 0215C490 005094e5
	and      r4, r0, r3               ; 0215C494 034000e0
	bic      r3, r5, #0x7000000       ; 0215C498 0734c5e3
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r5, [pc, #0xa8]          ; 0215C49C a8509fe5
	orr      r3, r3, #0xa1000000      ; 0215C4A0 a13483e3
	rsb      ip, r4, #0               ; 0215C4A4 00c064e2
.loc_0215C4A8:
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r4, [r5]                 ; 0215C4A8 004095e5
	tst      r4, #0x80000000          ; 0215C4AC 020114e3
	bne      .loc_0215C4A8            ; 0215C4B0 fcffff1a
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r7, [pc, #0x94]          ; 0215C4B4 94709fe5
	mov      r4, #0x80                ; 0215C4B8 8040a0e3
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	strb     r4, [r7]                 ; 0215C4BC 0040c7e5
	cmp      ip, r2                   ; 0215C4C0 02005ce1
	add      r0, r0, ip               ; 0215C4C4 0c0080e0
	popge    {r4, r5, r6, r7, r8, pc} ; 0215C4C8 f081bda8
	; HW: Game card data
	ldr      r4, [pc, #0x80]          ; 0215C4CC 80409fe5
	mov      r6, #0xb7                ; 0215C4D0 b760a0e3
	mov      r5, #0                   ; 0215C4D4 0050a0e3
.loc_0215C4D8:
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	strb     r6, [r7, #7]             ; 0215C4D8 0760c7e5
	lsr      lr, r0, #0x18            ; 0215C4DC 20eca0e1
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	strb     lr, [r7, #8]             ; 0215C4E0 08e0c7e5
	lsr      lr, r0, #0x10            ; 0215C4E4 20e8a0e1
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	strb     lr, [r7, #9]             ; 0215C4E8 09e0c7e5
	lsr      lr, r0, #8               ; 0215C4EC 20e4a0e1
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	strb     lr, [r7, #0xa]           ; 0215C4F0 0ae0c7e5
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	strb     r0, [r7, #0xb]           ; 0215C4F4 0b00c7e5
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	strb     r5, [r7, #0xc]           ; 0215C4F8 0c50c7e5
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	strb     r5, [r7, #0xd]           ; 0215C4FC 0d50c7e5
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	strb     r5, [r7, #0xe]           ; 0215C500 0e50c7e5
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	str      r3, [r7, #3]             ; 0215C504 033087e5
.loc_0215C508:
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r8, [r7, #3]             ; 0215C508 038097e5
	tst      r8, #0x800000            ; 0215C50C 020518e3
	beq      .loc_0215C52C            ; 0215C510 0500000a
	cmp      ip, #0                   ; 0215C514 00005ce3
	; HW: Game card data
	ldr      lr, [r4]                 ; 0215C518 00e094e5
	blt      .loc_0215C528            ; 0215C51C 010000ba
	cmp      ip, r2                   ; 0215C520 02005ce1
	strlt    lr, [r1, ip]             ; 0215C524 0ce081b7
.loc_0215C528:
	add      ip, ip, #4               ; 0215C528 04c08ce2
.loc_0215C52C:
	tst      r8, #0x80000000          ; 0215C52C 020118e3
	bne      .loc_0215C508            ; 0215C530 f4ffff1a
	cmp      ip, r2                   ; 0215C534 02005ce1
	add      r0, r0, #0x200           ; 0215C538 020c80e2
	blt      .loc_0215C4D8            ; 0215C53C e5ffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 0215C540 f081bde8
	.word    0x02FFFE60          ; 0215C544
	.word    0x000001FF          ; 0215C548
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	.word    0x040001A4          ; 0215C54C
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	.word    0x040001A1          ; 0215C550
	; HW: Game card data
	.word    0x04100010          ; 0215C554


Dma_0215C558::
; Accesses hardware: DMA0-3 (SAD/DAD/CNT)
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0215C558, 0x160 bytes, class: dma
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0215C558 f8432de9
	ldr      r7, [sp, #0x20]          ; 0215C55C 20709de5
	mov      r4, r0                   ; 0215C560 0040a0e1
	mov      sb, r1                   ; 0215C564 0190a0e1
	mov      r8, r2                   ; 0215C568 0280a0e1
	mov      r6, r3                   ; 0215C56C 0360a0e1
	ands     r5, r7, #1               ; 0215C570 015017e2
	bne      .loc_0215C57C            ; 0215C574 0000001a
	bl       #0x216b3f4               ; 0215C578 9d3b00eb
.loc_0215C57C:
	mov      r1, #0xc                 ; 0215C57C 0c10a0e3
	mul      r1, r4, r1               ; 0215C580 940101e0
	add      r1, r1, #0xb0            ; 0215C584 b01081e2
	tst      r7, #0x10                ; 0215C588 100017e3
	add      r1, r1, #0x4000000       ; 0215C58C 011381e2
	beq      .loc_0215C5AC            ; 0215C590 0500000a
	lsl      r2, r4, #2               ; 0215C594 0421a0e1
	add      r3, r2, #0x4000000       ; 0215C598 013382e2
	add      r2, r2, #0xe0            ; 0215C59C e02082e2
	str      sb, [r3, #0xe0]          ; 0215C5A0 e09083e5
	add      sb, r2, #0x4000000       ; 0215C5A4 019382e2
	b        .loc_0215C5C4            ; 0215C5A8 050000ea
.loc_0215C5AC:
	tst      r7, #0x20                ; 0215C5AC 200017e3
	lslne    r2, r4, #2               ; 0215C5B0 0421a011
	addne    r3, r2, #0x4000000       ; 0215C5B4 01338212
	addne    r2, r2, #0xe0            ; 0215C5B8 e0208212
	strhne   sb, [r3, #0xe0]          ; 0215C5BC b09ec311
	addne    sb, r2, #0x4000000       ; 0215C5C0 01938212
.loc_0215C5C4:
	str      sb, [r1]                 ; 0215C5C4 009081e5
	str      r8, [r1, #4]             ; 0215C5C8 048081e5
	str      r6, [r1, #8]             ; 0215C5CC 086081e5
	ands     r6, r7, #2               ; 0215C5D0 026017e2
	beq      .loc_0215C600            ; 0215C5D4 0900000a
	; HW: DMA0-3 (SAD/DAD/CNT)
	ldr      r3, [pc, #0x40]          ; 0215C5D8 40309fe5
	tst      r7, #4                   ; 0215C5DC 040017e3
	; HW: DMA0-3 (SAD/DAD/CNT)
	ldr      r2, [r3]                 ; 0215C5E0 002093e5
	cmpeq    r4, #0                   ; 0215C5E4 00005403
	; HW: DMA0-3 (SAD/DAD/CNT)
	ldr      r2, [r3]                 ; 0215C5E8 002093e5
	moveq    r3, #0                   ; 0215C5EC 0030a003
	streq    r3, [r1]                 ; 0215C5F0 00308105
	ldreq    r2, [pc, #0x28]          ; 0215C5F4 28209f05
	streq    r3, [r1, #4]             ; 0215C5F8 04308105
	streq    r2, [r1, #8]             ; 0215C5FC 08208105
.loc_0215C600:
	cmp      r5, #0                   ; 0215C600 000055e3
	bne      .loc_0215C60C            ; 0215C604 0000001a
	bl       #0x216b408               ; 0215C608 7e3b00eb
.loc_0215C60C:
	cmp      r6, #0                   ; 0215C60C 000056e3
	; HW: DMA0-3 (SAD/DAD/CNT)
	ldrne    r1, [pc, #8]             ; 0215C610 08109f15
	; HW: DMA0-3 (SAD/DAD/CNT)
	ldrne    r0, [r1]                 ; 0215C614 00009115
	; HW: DMA0-3 (SAD/DAD/CNT)
	ldrne    r0, [r1]                 ; 0215C618 00009115
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0215C61C f883bde8
	; HW: DMA0-3 (SAD/DAD/CNT)
	.word    0x040000B0          ; 0215C620
	.word    0x81400001          ; 0215C624
	.word    0x00000000          ; 0215C628
	.word    0x00000000          ; 0215C62C
	.word    0x00000000          ; 0215C630
	.word    0x00000000          ; 0215C634
	.word    0x00000000          ; 0215C638
	.word    0x00000000          ; 0215C63C
	; func pointer -> Thunk_02004790
	.word    0x02004790          ; 0215C640
	; func pointer -> Thunk_02004790
	.word    0x02004790          ; 0215C644
	; func pointer -> Thunk_02004790
	.word    0x02004790          ; 0215C648
	; func pointer -> Thunk_0200485C
	.word    0x0200485C          ; 0215C64C
	; func pointer -> Thunk_0200486C
	.word    0x0200486C          ; 0215C650
	; func pointer -> Thunk_0200487C
	.word    0x0200487C          ; 0215C654
	; func pointer -> Thunk_0200488C
	.word    0x0200488C          ; 0215C658
	; func pointer -> Thunk_02004790
	.word    0x02004790          ; 0215C65C
	; func pointer -> Thunk_0200481C
	.word    0x0200481C          ; 0215C660
	; func pointer -> Thunk_0200482C
	.word    0x0200482C          ; 0215C664
	; func pointer -> Thunk_0200483C
	.word    0x0200483C          ; 0215C668
	; func pointer -> Thunk_0200484C
	.word    0x0200484C          ; 0215C66C
	; func pointer -> Thunk_02004790
	.word    0x02004790          ; 0215C670
	; func pointer -> Thunk_02004790
	.word    0x02004790          ; 0215C674
	; func pointer -> Thunk_02004790
	.word    0x02004790          ; 0215C678
	; func pointer -> Thunk_02004790
	.word    0x02004790          ; 0215C67C
	; func pointer -> Thunk_02004790
	.word    0x02004790          ; 0215C680
	; func pointer -> Thunk_02004790
	.word    0x02004790          ; 0215C684
	; func pointer -> Thunk_02004790
	.word    0x02004790          ; 0215C688
	; func pointer -> Thunk_02004790
	.word    0x02004790          ; 0215C68C
	; func pointer -> Thunk_02004790
	.word    0x02004790          ; 0215C690
	; func pointer -> Thunk_02004790
	.word    0x02004790          ; 0215C694
	.word    0x00000000          ; 0215C698
	.word    0x00000000          ; 0215C69C
	.word    0x01FF8000          ; 0215C6A0
	.word    0x00000540          ; 0215C6A4
	.word    0x00000000          ; 0215C6A8
	.word    0x027E0000          ; 0215C6AC
	.word    0x00000060          ; 0215C6B0
	.word    0x00000020          ; 0215C6B4

