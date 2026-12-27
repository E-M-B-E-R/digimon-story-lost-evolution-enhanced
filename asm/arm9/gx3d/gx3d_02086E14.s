; gx3d/gx3d_02086E14.s  0x02086E14-0x0208938C  (gx3d)
; 3D geometry/rendering engine setup and command submission. Categories are heuristic.

	.text


Gx3d_02086E14::
; Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
; Uses multiply instructions
; Contains a loop
; arm at 0x02086E14, 0xE4 bytes, class: gx3d
; calls: Gx3d_02001B88, Gx3d_02001BEC, Gx3d_02086FB4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02086E14 f8402de9
	sub      sp, sp, #0x38            ; 02086E18 38d04de2
	ldr      r1, [pc, #0xc0]          ; 02086E1C c0109fe5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r5, [pc, #0xc0]          ; 02086E20 c0509fe5
	lsl      r0, r1, #6               ; 02086E24 0103a0e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r1, [r5]                 ; 02086E28 001085e5
	str      r0, [sp]                 ; 02086E2C 00008de5
	mov      r0, #0x400000            ; 02086E30 0105a0e3
	str      r0, [sp, #4]             ; 02086E34 04008de5
	mov      r6, #0                   ; 02086E38 0060a0e3
	str      r0, [sp, #8]             ; 02086E3C 08008de5
	mov      r4, #1                   ; 02086E40 0140a0e3
	str      r4, [sp, #0xc]           ; 02086E44 0c408de5
	mov      r0, r6                   ; 02086E48 0600a0e1
	mov      r2, r6                   ; 02086E4C 0620a0e1
	mov      r1, #0xc0000             ; 02086E50 0317a0e3
	mov      r3, #0x100000            ; 02086E54 0136a0e3
	str      r6, [sp, #0x10]          ; 02086E58 10608de5
	bl       Gx3d_02001B88            ; 02086E5C 49ebfdeb
	; ptr 0x02121868
	ldr      r0, [pc, #0x84]          ; 02086E60 84009fe5
	; ptr 0x02121874
	ldr      ip, [pc, #0x84]          ; 02086E64 84c09fe5
	add      lr, sp, #0x20            ; 02086E68 20e08de2
	add      r3, sp, #0x14            ; 02086E6C 14308de2
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r6, [r5, #-0x134]        ; 02086E70 346105e5
	add      r7, sp, #0x2c            ; 02086E74 2c708de2
	ldm      r0, {r0, r1, r2}         ; 02086E78 070090e8
	stm      lr, {r0, r1, r2}         ; 02086E7C 07008ee8
	ldm      ip, {r0, r1, r2}         ; 02086E80 07009ce8
	stm      r3, {r0, r1, r2}         ; 02086E84 070083e8
	mov      r2, r3                   ; 02086E88 0320a0e1
	str      r6, [r7]                 ; 02086E8C 006087e5
	str      r6, [r7, #4]             ; 02086E90 046087e5
	str      r6, [r7, #8]             ; 02086E94 086087e5
	mov      r0, r7                   ; 02086E98 0700a0e1
	mov      r1, lr                   ; 02086E9C 0e10a0e1
	mov      r3, r4                   ; 02086EA0 0430a0e1
	str      r6, [sp]                 ; 02086EA4 00608de5
	bl       Gx3d_02001BEC            ; 02086EA8 4febfdeb
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r4, [r5, #-0x140]        ; 02086EAC 404105e5
	ldr      r5, [pc, #0x3c]          ; 02086EB0 3c509fe5
	mov      r4, #0xb4                ; 02086EB4 b440a0e3
.loc_02086EB8:
	mul      r1, r6, r4               ; 02086EB8 960401e0
	ldr      r0, [r5, r1]             ; 02086EBC 010095e7
	tst      r0, #1                   ; 02086EC0 010010e3
	beq      .loc_02086ED0            ; 02086EC4 0100000a
	add      r0, r5, r1               ; 02086EC8 010085e0
	bl       Gx3d_02086FB4            ; 02086ECC 380000eb
.loc_02086ED0:
	add      r6, r6, #1               ; 02086ED0 016086e2
	cmp      r6, #8                   ; 02086ED4 080056e3
	blt      .loc_02086EB8            ; 02086ED8 f6ffffba
	add      sp, sp, #0x38            ; 02086EDC 38d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02086EE0 f880bde8
	.word    0xBFFF0000          ; 02086EE4
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x04000580          ; 02086EE8
	.word    0x02121868          ; 02086EEC
	.word    0x02121874          ; 02086EF0
	.word    0x0223020C          ; 02086EF4


Gx3d_02086EF8::
; General logic (not yet identified)
; arm at 0x02086EF8, 0xBC bytes, class: gx3d
; calls: Sub_0207B4D4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02086EF8 70402de9
	mov      r5, r0                   ; 02086EFC 0050a0e1
	ldr      r0, [r5, #0x90]          ; 02086F00 900095e5
	; ptr 0x0214C178
	ldr      r1, [pc, #0x9c]          ; 02086F04 9c109fe5
	mov      r4, #0                   ; 02086F08 0040a0e3
	ldr      r0, [r0, #8]             ; 02086F0C 080090e5
	ldr      r3, [r1]                 ; 02086F10 003091e5
	mov      r1, r4                   ; 02086F14 0410a0e1
	mov      r2, r4                   ; 02086F18 0420a0e1
	blx      r3                       ; 02086F1C 33ff2fe1
	ldr      r6, [pc, #0x84]          ; 02086F20 84609fe5
	lsl      r3, r0, #0x10            ; 02086F24 0038a0e1
	and      r1, r0, r6               ; 02086F28 061000e0
	lsr      r2, r1, #0x10            ; 02086F2C 2128a0e1
	str      r0, [r5, #0x9c]          ; 02086F30 9c0085e5
	lsr      r1, r3, #0xd             ; 02086F34 a316a0e1
	lsl      r3, r2, #4               ; 02086F38 0232a0e1
	ldr      r2, [r5, #0x94]          ; 02086F3C 942095e5
	mov      r0, r4                   ; 02086F40 0400a0e1
	str      r1, [r5, #0xa0]          ; 02086F44 a01085e5
	str      r3, [r5, #0xa4]          ; 02086F48 a43085e5
	bl       Sub_0207B4D4             ; 02086F4C 60d1ffeb
	ldr      r0, [r5, #0x90]          ; 02086F50 900095e5
	; ptr 0x0214C180
	ldr      r1, [pc, #0x54]          ; 02086F54 54109fe5
	ldr      r0, [r0, #0xc]           ; 02086F58 0c0090e5
	ldr      r3, [r1]                 ; 02086F5C 003091e5
	mov      r1, r4                   ; 02086F60 0410a0e1
	mov      r2, r4                   ; 02086F64 0420a0e1
	blx      r3                       ; 02086F68 33ff2fe1
	sub      r1, r6, #0x80000000      ; 02086F6C 021146e2
	and      r1, r0, r1               ; 02086F70 011000e0
	lsr      r1, r1, #0x10            ; 02086F74 2118a0e1
	lsl      r3, r1, #3               ; 02086F78 8131a0e1
	str      r0, [r5, #0xa8]          ; 02086F7C a80085e5
	str      r3, [r5, #0xb0]          ; 02086F80 b03085e5
	lsl      r0, r0, #0x10            ; 02086F84 0008a0e1
	lsr      r1, r0, #0xd             ; 02086F88 a016a0e1
	str      r1, [r5, #0xac]          ; 02086F8C ac1085e5
	ldr      r2, [r5, #0x98]          ; 02086F90 982095e5
	mov      r4, #1                   ; 02086F94 0140a0e3
	mov      r0, r4                   ; 02086F98 0400a0e1
	bl       Sub_0207B4D4             ; 02086F9C 4cd1ffeb
	mov      r0, r4                   ; 02086FA0 0400a0e1
	pop      {r4, r5, r6, pc}         ; 02086FA4 7080bde8
	.word    0x0214C178          ; 02086FA8
	.word    0x7FFF0000          ; 02086FAC
	.word    0x0214C180          ; 02086FB0


Gx3d_02086FB4::
; Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
; arm at 0x02086FB4, 0x218 bytes, class: gx3d
; calls: Sub_020866C8, Sub_02086748, Sub_020867C8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02086FB4 f8432de9
	mov      r4, r0                   ; 02086FB8 0040a0e1
	ldr      r0, [r4]                 ; 02086FBC 000094e5
	tst      r0, #2                   ; 02086FC0 020010e3
	bicne    r0, r0, #2               ; 02086FC4 0200c013
	strne    r0, [r4]                 ; 02086FC8 00008415
	movne    r0, #1                   ; 02086FCC 0100a013
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02086FD0 f883bd18
	ldrb     r0, [r4, #0x1e]          ; 02086FD4 1e00d4e5
	cmp      r0, #0                   ; 02086FD8 000050e3
	moveq    r0, #1                   ; 02086FDC 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02086FE0 f883bd08
	ldr      r0, [r4, #0x90]          ; 02086FE4 900094e5
	bl       Sub_020866C8             ; 02086FE8 b6fdffeb
	mov      r6, r0                   ; 02086FEC 0060a0e1
	ldr      r0, [r4, #0x90]          ; 02086FF0 900094e5
	bl       Sub_02086748             ; 02086FF4 d3fdffeb
	mov      r5, r0                   ; 02086FF8 0050a0e1
	ldr      r0, [r4, #0x90]          ; 02086FFC 900094e5
	bl       Sub_020867C8             ; 02087000 f0fdffeb
	ldr      r2, [r4, #0xa0]          ; 02087004 a02094e5
	lsl      r1, r0, #0x1a            ; 02087008 001da0e1
	orr      r1, r1, r2, lsr #3       ; 0208700C a21181e1
	orr      r1, r1, #0x40000000      ; 02087010 011181e3
	orr      r1, r1, r6, lsl #20      ; 02087014 061a81e1
	orr      r2, r1, r5, lsl #23      ; 02087018 852b81e1
	cmp      r0, #2                   ; 0208701C 020050e3
	moveq    r0, #1                   ; 02087020 0100a003
	movne    r0, #0                   ; 02087024 0000a013
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r6, [pc, #0x194]         ; 02087028 94619fe5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r1, [pc, #0x194]         ; 0208702C 94119fe5
	orr      r2, r2, #0x20000000      ; 02087030 022282e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r2, [r1]                 ; 02087034 002081e5
	ldr      r1, [r4, #0xac]          ; 02087038 ac1094e5
	rsb      r0, r0, #4               ; 0208703C 040060e2
	lsr      r0, r1, r0               ; 02087040 3100a0e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r6]                 ; 02087044 000086e5
	ldrb     r0, [r4, #0x1e]          ; 02087048 1e00d4e5
	mov      r5, #0                   ; 0208704C 0050a0e3
	sub      r1, r6, #0x3c            ; 02087050 3c1046e2
	lsl      r0, r0, #0x10            ; 02087054 0008a0e1
	orr      r0, r0, #0x80            ; 02087058 800080e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r6, #-8]            ; 0208705C 080006e5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r5, [r6, #-0x68]         ; 02087060 685006e5
	ldmib    r4, {r2, r3, r7}         ; 02087064 8c0094e9
	str      r2, [r1]                 ; 02087068 002081e5
	str      r3, [r1]                 ; 0208706C 003081e5
	str      r7, [r1]                 ; 02087070 007081e5
	ldrh     r1, [r4, #0x10]          ; 02087074 b011d4e1
	ldrh     r2, [r4, #0x12]          ; 02087078 b221d4e1
	sub      r0, r6, #0x40            ; 0208707C 400046e2
	lsl      r1, r1, #0xc             ; 02087080 0116a0e1
	str      r1, [r0]                 ; 02087084 001080e5
	lsl      r1, r2, #0xc             ; 02087088 0216a0e1
	mov      lr, #0x1000              ; 0208708C 01eaa0e3
	str      r1, [r0]                 ; 02087090 001080e5
	str      lr, [r0]                 ; 02087094 00e080e5
	mov      r0, #1                   ; 02087098 0100a0e3
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r6, #0x54]          ; 0208709C 540086e5
	ldrh     r1, [r4, #0x1c]          ; 020870A0 bc11d4e1
	sub      ip, r6, #0x24            ; 020870A4 24c046e2
	sub      r3, r6, #0x20            ; 020870A8 203046e2
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r1, [r6, #-0x2c]         ; 020870AC 2c1006e5
	ldrsh    r2, [r4, #0x16]          ; 020870B0 f621d4e1
	ldrsh    r8, [r4, #0x14]          ; 020870B4 f481d4e1
	mov      r1, #0x10000000          ; 020870B8 0112a0e3
	lsl      r2, r2, #0x14            ; 020870BC 022aa0e1
	asr      r7, r2, #0x10            ; 020870C0 4278a0e1
	lsl      r2, r8, #0x14            ; 020870C4 082aa0e1
	lsl      r7, r7, #0x10            ; 020870C8 0778a0e1
	asr      r2, r2, #0x10            ; 020870CC 4228a0e1
	lsr      r7, r7, #0x10            ; 020870D0 2778a0e1
	lsl      r2, r2, #0x10            ; 020870D4 0228a0e1
	lsl      r7, r7, #0x10            ; 020870D8 0778a0e1
	orr      r2, r7, r2, lsr #16      ; 020870DC 222887e1
	str      r2, [ip]                 ; 020870E0 00208ce5
	str      r5, [r3]                 ; 020870E4 005083e5
	str      r5, [r3]                 ; 020870E8 005083e5
	ldrsh    r2, [r4, #0x14]          ; 020870EC f421d4e1
	ldrsh    r8, [r4, #0x16]          ; 020870F0 f681d4e1
	ldrsh    r7, [r4, #0x1a]          ; 020870F4 fa71d4e1
	lsl      r2, r2, #0x14            ; 020870F8 022aa0e1
	asr      r2, r2, #0x10            ; 020870FC 4228a0e1
	add      r7, r8, r7               ; 02087100 077088e0
	lsl      r7, r7, #0x14            ; 02087104 077aa0e1
	asr      r7, r7, #0x10            ; 02087108 4778a0e1
	lsl      r7, r7, #0x10            ; 0208710C 0778a0e1
	lsr      r7, r7, #0x10            ; 02087110 2778a0e1
	lsl      r2, r2, #0x10            ; 02087114 0228a0e1
	lsl      r7, r7, #0x10            ; 02087118 0778a0e1
	orr      r2, r7, r2, lsr #16      ; 0208711C 222887e1
	str      r2, [ip]                 ; 02087120 00208ce5
	str      r1, [r3]                 ; 02087124 001083e5
	str      r5, [r3]                 ; 02087128 005083e5
	ldrsh    r7, [r4, #0x16]          ; 0208712C f671d4e1
	ldrsh    r2, [r4, #0x1a]          ; 02087130 fa21d4e1
	ldrsh    sb, [r4, #0x14]          ; 02087134 f491d4e1
	ldrsh    r8, [r4, #0x18]          ; 02087138 f881d4e1
	add      r2, r7, r2               ; 0208713C 022087e0
	lsl      r2, r2, #0x14            ; 02087140 022aa0e1
	asr      r7, r2, #0x10            ; 02087144 4278a0e1
	add      r8, sb, r8               ; 02087148 088089e0
	lsl      r2, r8, #0x14            ; 0208714C 082aa0e1
	lsl      r7, r7, #0x10            ; 02087150 0778a0e1
	asr      r2, r2, #0x10            ; 02087154 4228a0e1
	lsr      r7, r7, #0x10            ; 02087158 2778a0e1
	lsl      r2, r2, #0x10            ; 0208715C 0228a0e1
	lsl      r7, r7, #0x10            ; 02087160 0778a0e1
	orr      r2, r7, r2, lsr #16      ; 02087164 222887e1
	str      r2, [ip]                 ; 02087168 00208ce5
	add      r1, r1, #0x1000          ; 0208716C 011a81e2
	str      r1, [r3]                 ; 02087170 001083e5
	str      r5, [r3]                 ; 02087174 005083e5
	ldrsh    r1, [r4, #0x16]          ; 02087178 f611d4e1
	ldrsh    r7, [r4, #0x14]          ; 0208717C f471d4e1
	ldrsh    r4, [r4, #0x18]          ; 02087180 f841d4e1
	lsl      r1, r1, #0x14            ; 02087184 011aa0e1
	asr      r2, r1, #0x10            ; 02087188 4128a0e1
	add      r1, r7, r4               ; 0208718C 041087e0
	lsl      r1, r1, #0x14            ; 02087190 011aa0e1
	lsl      r2, r2, #0x10            ; 02087194 0228a0e1
	asr      r1, r1, #0x10            ; 02087198 4118a0e1
	lsr      r2, r2, #0x10            ; 0208719C 2228a0e1
	lsl      r1, r1, #0x10            ; 020871A0 0118a0e1
	lsl      r2, r2, #0x10            ; 020871A4 0228a0e1
	orr      r1, r2, r1, lsr #16      ; 020871A8 211882e1
	str      r1, [ip]                 ; 020871AC 00108ce5
	str      lr, [r3]                 ; 020871B0 00e083e5
	str      r5, [r3]                 ; 020871B4 005083e5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r5, [r6, #0x58]          ; 020871B8 585086e5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r6, #-0x64]         ; 020871BC 640006e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020871C0 f883bde8
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x040004AC          ; 020871C4
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x040004A8          ; 020871C8


Sub_020871CC::
; Leaf function (calls nothing)
; arm at 0x020871CC, 0x58 bytes
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020871CC 10402de9
	mov      r4, r0                   ; 020871D0 0040a0e1
	ldr      r0, [r4, #0x9c]          ; 020871D4 9c0094e5
	cmp      r0, #0                   ; 020871D8 000050e3
	beq      .loc_020871F4            ; 020871DC 0400000a
	; ptr 0x0214C17C
	ldr      r1, [pc, #0x34]          ; 020871E0 34109fe5
	ldr      r1, [r1]                 ; 020871E4 001091e5
	blx      r1                       ; 020871E8 31ff2fe1
	mov      r0, #0                   ; 020871EC 0000a0e3
	str      r0, [r4, #0x9c]          ; 020871F0 9c0084e5
.loc_020871F4:
	ldr      r0, [r4, #0xa8]          ; 020871F4 a80094e5
	cmp      r0, #0                   ; 020871F8 000050e3
	beq      .loc_02087214            ; 020871FC 0400000a
	; ptr 0x0214C184
	ldr      r1, [pc, #0x18]          ; 02087200 18109fe5
	ldr      r1, [r1]                 ; 02087204 001091e5
	blx      r1                       ; 02087208 31ff2fe1
	mov      r0, #0                   ; 0208720C 0000a0e3
	str      r0, [r4, #0x9c]          ; 02087210 9c0084e5
.loc_02087214:
	mov      r0, #1                   ; 02087214 0100a0e3
	pop      {r4, pc}                 ; 02087218 1080bde8
	.word    0x0214C17C          ; 0208721C
	.word    0x0214C184          ; 02087220


Sub_02087224::
; General logic (not yet identified)
; arm at 0x02087224, 0x2C bytes
; calls: TaskFindById
; called from 7 known site(s)
	.arm
	push     {r3, lr}                 ; 02087224 08402de9
	bl       TaskFindById             ; 02087228 cbc7ffeb
	cmp      r0, #0                   ; 0208722C 000050e3
	moveq    r0, #0                   ; 02087230 0000a003
	popeq    {r3, pc}                 ; 02087234 0880bd08
	ldr      r2, [r0, #0x1c]          ; 02087238 1c2090e5
	ldr      r1, [pc, #8]             ; 0208723C 08109fe5
	cmp      r2, r1                   ; 02087240 010052e1
	movne    r0, #0                   ; 02087244 0000a013
	pop      {r3, pc}                 ; 02087248 0880bde8
	.word    0x42475F57          ; 0208724C


Sub_02087250::
; General logic (not yet identified)
; arm at 0x02087250, 0x94 bytes
; calls: Memcpy_02087FA0, Sub_02087FE8, Sub_0207CB78, TaskCreate, Sub_02087468
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02087250 f8402de9
	mov      r7, r0                   ; 02087254 0070a0e1
	ldr      r0, [r7, #0x20]          ; 02087258 200097e5
	mov      r4, #0                   ; 0208725C 0040a0e3
	tst      r0, #2                   ; 02087260 020010e3
	ldr      r6, [pc, #0x6c]          ; 02087264 6c609fe5
	ldr      r0, [r7, #8]             ; 02087268 080097e5
	ldrhne   r6, [r7, #0x28]          ; 0208726C b862d711
	mov      r5, r4                   ; 02087270 0450a0e1
	cmp      r0, #0                   ; 02087274 000050e3
	blt      .loc_020872A8            ; 02087278 0a0000ba
	bl       Memcpy_02087FA0          ; 0208727C 470300eb
	movs     r5, r0                   ; 02087280 0050b0e1
	moveq    r0, r4                   ; 02087284 0400a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 02087288 f880bd08
	bl       Sub_02087FE8             ; 0208728C 550300eb
	mov      r2, r0                   ; 02087290 0020a0e1
	ldm      r7, {r0, r1}             ; 02087294 030097e8
	bl       Sub_0207CB78             ; 02087298 36d6ffeb
	cmp      r0, #0                   ; 0208729C 000050e3
	moveq    r0, r4                   ; 020872A0 0400a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 020872A4 f880bd08
.loc_020872A8:
	; func pointer
	ldr      r0, [pc, #0x2c]          ; 020872A8 2c009fe5
	mov      r1, r6                   ; 020872AC 0610a0e1
	bl       TaskCreate               ; 020872B0 5dc7ffeb
	mov      r4, r0                   ; 020872B4 0040a0e1
	ldr      r3, [pc, #0x20]          ; 020872B8 20309fe5
	mov      r1, r7                   ; 020872BC 0710a0e1
	mov      r2, r5                   ; 020872C0 0520a0e1
	add      r0, r4, #0x20            ; 020872C4 200084e2
	str      r3, [r4, #0x1c]          ; 020872C8 1c3084e5
	bl       Sub_02087468             ; 020872CC 650000eb
	ldr      r0, [r4, #0x14]          ; 020872D0 140094e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020872D4 f880bde8
	.word    0x0000021E          ; 020872D8
	; func pointer -> Sub_0208744C
	.word    0x0208744C          ; 020872DC
	.word    0x42475F57          ; 020872E0


Sub_020872E4::
; General logic (not yet identified)
; arm at 0x020872E4, 0x2C bytes
; calls: Sub_02087224, Sub_020877FC, TaskDelete
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020872E4 10402de9
	bl       Sub_02087224             ; 020872E8 cdffffeb
	movs     r4, r0                   ; 020872EC 0040b0e1
	moveq    r0, #0                   ; 020872F0 0000a003
	popeq    {r4, pc}                 ; 020872F4 1080bd08
	add      r0, r4, #0x20            ; 020872F8 200084e2
	bl       Sub_020877FC             ; 020872FC 3e0100eb
	mov      r0, r4                   ; 02087300 0400a0e1
	bl       TaskDelete               ; 02087304 83c7ffeb
	mov      r0, #1                   ; 02087308 0100a0e3
	pop      {r4, pc}                 ; 0208730C 1080bde8


Sub_02087310::
; General logic (not yet identified)
; arm at 0x02087310, 0x3C bytes
; calls: Sub_02087224
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02087310 38402de9
	mov      r5, r1                   ; 02087314 0150a0e1
	mov      r4, r2                   ; 02087318 0240a0e1
	bl       Sub_02087224             ; 0208731C c0ffffeb
	cmp      r0, #0                   ; 02087320 000050e3
	moveq    r0, #0                   ; 02087324 0000a003
	popeq    {r3, r4, r5, pc}         ; 02087328 3880bd08
	cmp      r5, #0                   ; 0208732C 000055e3
	ldrne    r1, [r0, #0x68]          ; 02087330 68109015
	strne    r1, [r5]                 ; 02087334 00108515
	cmp      r4, #0                   ; 02087338 000054e3
	ldrne    r0, [r0, #0x6c]          ; 0208733C 6c009015
	strne    r0, [r4]                 ; 02087340 00008415
	mov      r0, #1                   ; 02087344 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02087348 3880bde8


Sub_0208734C::
; General logic (not yet identified)
; arm at 0x0208734C, 0x3C bytes
; calls: Sub_02087224
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208734C 38402de9
	mov      r5, r1                   ; 02087350 0150a0e1
	mov      r4, r2                   ; 02087354 0240a0e1
	bl       Sub_02087224             ; 02087358 b1ffffeb
	cmp      r0, #0                   ; 0208735C 000050e3
	moveq    r0, #0                   ; 02087360 0000a003
	popeq    {r3, r4, r5, pc}         ; 02087364 3880bd08
	cmp      r5, #0                   ; 02087368 000055e3
	ldrne    r1, [r0, #0x50]          ; 0208736C 50109015
	strne    r1, [r5]                 ; 02087370 00108515
	cmp      r4, #0                   ; 02087374 000054e3
	ldrne    r0, [r0, #0x54]          ; 02087378 54009015
	strne    r0, [r4]                 ; 0208737C 00008415
	mov      r0, #1                   ; 02087380 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02087384 3880bde8


Sub_02087388::
; General logic (not yet identified)
; arm at 0x02087388, 0x4C bytes
; calls: Sub_02087224
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02087388 38402de9
	mov      r5, r1                   ; 0208738C 0150a0e1
	mov      r4, r2                   ; 02087390 0240a0e1
	bl       Sub_02087224             ; 02087394 a2ffffeb
	cmp      r0, #0                   ; 02087398 000050e3
	moveq    r0, #0                   ; 0208739C 0000a003
	popeq    {r3, r4, r5, pc}         ; 020873A0 3880bd08
	lsl      r1, r5, #0xc             ; 020873A4 0516a0e1
	str      r1, [r0, #0x58]          ; 020873A8 581080e5
	lsl      r1, r4, #0xc             ; 020873AC 0416a0e1
	str      r1, [r0, #0x5c]          ; 020873B0 5c1080e5
	mov      r1, #0                   ; 020873B4 0010a0e3
	str      r1, [r0, #0x60]          ; 020873B8 601080e5
	str      r1, [r0, #0x64]          ; 020873BC 641080e5
	ldr      r1, [r0, #0x20]          ; 020873C0 201090e5
	orr      r1, r1, #0x20            ; 020873C4 201081e3
	str      r1, [r0, #0x20]          ; 020873C8 201080e5
	mov      r0, #1                   ; 020873CC 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020873D0 3880bde8


Sub_020873D4::
; General logic (not yet identified)
; arm at 0x020873D4, 0x18 bytes
; calls: Sub_02087224
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020873D4 08402de9
	bl       Sub_02087224             ; 020873D8 91ffffeb
	cmp      r0, #0                   ; 020873DC 000050e3
	ldrne    r0, [r0, #0x74]          ; 020873E0 74009015
	moveq    r0, #0                   ; 020873E4 0000a003
	pop      {r3, pc}                 ; 020873E8 0880bde8


Sub_020873EC::
; General logic (not yet identified)
; arm at 0x020873EC, 0x38 bytes
; calls: Sub_02087224
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020873EC 38402de9
	mov      r5, r1                   ; 020873F0 0150a0e1
	mov      r4, r2                   ; 020873F4 0240a0e1
	bl       Sub_02087224             ; 020873F8 89ffffeb
	cmp      r0, #0                   ; 020873FC 000050e3
	moveq    r0, #0                   ; 02087400 0000a003
	popeq    {r3, r4, r5, pc}         ; 02087404 3880bd08
	ldr      r1, [r0, #0x24]          ; 02087408 241090e5
	cmp      r1, r5                   ; 0208740C 050051e1
	ldreq    r0, [r0, #0x28]          ; 02087410 28009005
	cmpeq    r0, r4                   ; 02087414 04005001
	moveq    r0, #1                   ; 02087418 0100a003
	movne    r0, #0                   ; 0208741C 0000a013
	pop      {r3, r4, r5, pc}         ; 02087420 3880bde8


Sub_02087424::
; General logic (not yet identified)
; arm at 0x02087424, 0x28 bytes
; calls: Sub_02087224, Sub_020879EC
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02087424 10402de9
	bl       Sub_02087224             ; 02087428 7dffffeb
	movs     r4, r0                   ; 0208742C 0040b0e1
	popeq    {r4, pc}                 ; 02087430 1080bd08
	add      r0, r4, #0x20            ; 02087434 200084e2
	bl       Sub_020879EC             ; 02087438 6b0100eb
	ldr      r0, [r4, #0x20]          ; 0208743C 200094e5
	orr      r0, r0, #0x40            ; 02087440 400080e3
	str      r0, [r4, #0x20]          ; 02087444 200084e5
	pop      {r4, pc}                 ; 02087448 1080bde8


Sub_0208744C::
; General logic (not yet identified)
; arm at 0x0208744C, 0x1C bytes
; calls: TaskGetCurrent, Sub_020877DC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0208744C 08402de9
	bl       TaskGetCurrent           ; 02087450 3ac7ffeb
	cmp      r0, #0                   ; 02087454 000050e3
	popeq    {r3, pc}                 ; 02087458 0880bd08
	add      r0, r0, #0x20            ; 0208745C 200080e2
	bl       Sub_020877DC             ; 02087460 dd0000eb
	pop      {r3, pc}                 ; 02087464 0880bde8


Sub_02087468::
; Uses multiply instructions
; arm at 0x02087468, 0x374 bytes
; calls: Sub_02087884, Sub_02080F18, Sub_02080DF8, Sub_02080E48, Sub_02080EF0, Sub_02080F04, Sub_0207B55C, Sub_0207EF00 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02087468 f8402de9
	sub      sp, sp, #0x10            ; 0208746C 10d04de2
	mov      r7, r0                   ; 02087470 0070a0e1
	mov      r4, #0                   ; 02087474 0040a0e3
	mov      ip, r1                   ; 02087478 01c0a0e1
	mov      r6, r2                   ; 0208747C 0260a0e1
	str      r4, [r7]                 ; 02087480 004087e5
	add      r5, r7, #4               ; 02087484 045087e2
	ldm      ip!, {r0, r1, r2, r3}    ; 02087488 0f00bce8
	stm      r5!, {r0, r1, r2, r3}    ; 0208748C 0f00a5e8
	ldm      ip!, {r0, r1, r2, r3}    ; 02087490 0f00bce8
	stm      r5!, {r0, r1, r2, r3}    ; 02087494 0f00a5e8
	ldm      ip, {r0, r1, r2}         ; 02087498 07009ce8
	stm      r5, {r0, r1, r2}         ; 0208749C 070085e8
	ldr      r0, [r7, #0x24]          ; 020874A0 240097e5
	ldr      r1, [r7, #0x18]          ; 020874A4 181097e5
	tst      r0, #1                   ; 020874A8 010010e3
	lsl      r2, r1, #0xc             ; 020874AC 0126a0e1
	ldr      r0, [r7, #0x24]          ; 020874B0 240097e5
	streq    r4, [r7, #0x28]          ; 020874B4 28408705
	tst      r0, #2                   ; 020874B8 020010e3
	ldreq    r0, [pc, #0x310]         ; 020874BC 10039f05
	str      r2, [r7, #0x30]          ; 020874C0 302087e5
	strheq   r0, [r7, #0x2c]          ; 020874C4 bc02c701
	ldr      r0, [r7, #0x24]          ; 020874C8 240097e5
	str      r4, [r7, #0x48]          ; 020874CC 484087e5
	tst      r0, #4                   ; 020874D0 040010e3
	ldr      r0, [r7, #0x1c]          ; 020874D4 1c0097e5
	strheq   r4, [r7, #0x2e]          ; 020874D8 be42c701
	lsl      r1, r0, #0xc             ; 020874DC 0016a0e1
	mov      r0, r7                   ; 020874E0 0700a0e1
	str      r1, [r7, #0x34]          ; 020874E4 341087e5
	str      r4, [r7, #0x4c]          ; 020874E8 4c4087e5
	str      r4, [r7, #0x38]          ; 020874EC 384087e5
	str      r4, [r7, #0x3c]          ; 020874F0 3c4087e5
	str      r4, [r7, #0x40]          ; 020874F4 404087e5
	str      r4, [r7, #0x44]          ; 020874F8 444087e5
	bl       Sub_02087884             ; 020874FC e00000eb
	cmp      r6, #0                   ; 02087500 000056e3
	beq      .loc_0208751C            ; 02087504 0400000a
	ldr      r0, [r6, #0xc]           ; 02087508 0c0096e5
	ldr      r0, [r0, #0x20]          ; 0208750C 200090e5
	bl       Sub_02080F18             ; 02087510 80e6ffeb
	strh     r0, [r7, #0x50]          ; 02087514 b005c7e1
	b        .loc_02087548            ; 02087518 0a0000ea
.loc_0208751C:
	ldrsh    r0, [r7, #0x14]          ; 0208751C f401d7e1
	ldr      r1, [r7]                 ; 02087520 001097e5
	strh     r4, [r7, #0x50]          ; 02087524 b045c7e1
	cmp      r0, #0                   ; 02087528 000050e3
	ldrshgt  r0, [r7, #0x16]          ; 0208752C f601d7c1
	orr      r1, r1, #6               ; 02087530 061081e3
	str      r1, [r7]                 ; 02087534 001087e5
	cmpgt    r0, #0                   ; 02087538 000050c3
	ldrle    r0, [r7]                 ; 0208753C 000097d5
	orrle    r0, r0, #8               ; 02087540 080080d3
	strle    r0, [r7]                 ; 02087544 000087d5
.loc_02087548:
	ldr      r0, [r7]                 ; 02087548 000097e5
	tst      r0, #2                   ; 0208754C 020010e3
	bne      .loc_0208763C            ; 02087550 3900001a
	ldrsh    r0, [r7, #0x22]          ; 02087554 f202d7e1
	ldr      r1, [r6, #0xc]           ; 02087558 0c1096e5
	cmp      r0, #0                   ; 0208755C 000050e3
	ldr      r0, [r1, #0x20]          ; 02087560 200091e5
	bge      .loc_020875BC            ; 02087564 140000aa
	ldr      r2, [r7, #4]             ; 02087568 042097e5
	ldrh     r1, [r7, #0x50]          ; 0208756C b015d7e1
	cmp      r2, #0                   ; 02087570 000052e3
	ldr      r0, [r7, #8]             ; 02087574 080097e5
	bne      .loc_02087584            ; 02087578 0100001a
	bl       Sub_02080DF8             ; 0208757C 1de6ffeb
	b        .loc_02087594            ; 02087580 030000ea
.loc_02087584:
	cmp      r2, #1                   ; 02087584 010052e3
	ldrne    r0, [pc, #0x248]         ; 02087588 48029f15
	bne      .loc_02087594            ; 0208758C 0000001a
	bl       Sub_02080E48             ; 02087590 2ce6ffeb
.loc_02087594:
	strh     r0, [r7, #0x52]          ; 02087594 b205c7e1
	ldr      r2, [r7]                 ; 02087598 002097e5
	ldrh     r1, [r7, #0x52]          ; 0208759C b215d7e1
	ldr      r0, [pc, #0x230]         ; 020875A0 30029fe5
	orr      r2, r2, #1               ; 020875A4 012082e3
	cmp      r1, r0                   ; 020875A8 000051e1
	str      r2, [r7]                 ; 020875AC 002087e5
	orreq    r0, r2, #2               ; 020875B0 02008203
	streq    r0, [r7]                 ; 020875B4 00008705
	b        .loc_02087610            ; 020875B8 140000ea
.loc_020875BC:
	ldr      r1, [pc, #0x214]         ; 020875BC 14129fe5
	strh     r1, [r7, #0x52]          ; 020875C0 b215c7e1
	bl       Sub_02080F18             ; 020875C4 53e6ffeb
	ldr      r1, [r7, #4]             ; 020875C8 041097e5
	mov      r5, r0                   ; 020875CC 0050a0e1
	cmp      r1, #0                   ; 020875D0 000051e3
	ldr      r0, [r7, #8]             ; 020875D4 080097e5
	bne      .loc_020875E4            ; 020875D8 0100001a
	bl       Sub_02080EF0             ; 020875DC 43e6ffeb
	b        .loc_020875F4            ; 020875E0 030000ea
.loc_020875E4:
	cmp      r1, #1                   ; 020875E4 010051e3
	movne    r0, #0                   ; 020875E8 0000a013
	bne      .loc_020875F4            ; 020875EC 0000001a
	bl       Sub_02080F04             ; 020875F0 43e6ffeb
.loc_020875F4:
	ldrsh    r2, [r7, #0x22]          ; 020875F4 f222d7e1
	add      r1, r2, r5               ; 020875F8 051082e0
	cmp      r1, r0                   ; 020875FC 000051e1
	ldrgt    r0, [r7]                 ; 02087600 000097c5
	strhle   r2, [r7, #0x52]          ; 02087604 b225c7d1
	orrgt    r0, r0, #2               ; 02087608 020080c3
	strgt    r0, [r7]                 ; 0208760C 000087c5
.loc_02087610:
	ldr      r0, [r7]                 ; 02087610 000097e5
	tst      r0, #2                   ; 02087614 020010e3
	bne      .loc_0208763C            ; 02087618 0700001a
	ldr      r0, [r6, #0xc]           ; 0208761C 0c0096e5
	ldr      r3, [r0, #0x20]          ; 02087620 203090e5
	ldr      r0, [r3, #0x10]          ; 02087624 100093e5
	str      r0, [sp]                 ; 02087628 00008de5
	ldrh     r2, [r7, #0x52]          ; 0208762C b225d7e1
	ldr      r3, [r3, #0x14]          ; 02087630 143093e5
	ldmib    r7, {r0, r1}             ; 02087634 030097e9
	bl       Sub_0207B55C             ; 02087638 c7cfffeb
.loc_0208763C:
	ldr      r0, [r7]                 ; 0208763C 000097e5
	tst      r0, #4                   ; 02087640 040010e3
	bne      .loc_02087660            ; 02087644 0500001a
	ldr      r3, [r6, #0x10]          ; 02087648 103096e5
	ldrb     r1, [r7, #0x20]          ; 0208764C 2010d7e5
	ldr      r0, [r7, #4]             ; 02087650 040097e5
	ldr      r2, [r3, #0x20]          ; 02087654 202093e5
	ldr      r3, [r3, #0x24]          ; 02087658 243093e5
	bl       Sub_0207EF00             ; 0208765C 27deffeb
.loc_02087660:
	ldr      r0, [r7]                 ; 02087660 000097e5
	mov      r5, #0                   ; 02087664 0050a0e3
	tst      r0, #8                   ; 02087668 080010e3
	addne    sp, sp, #0x10            ; 0208766C 10d08d12
	str      r5, [r7, #0x54]          ; 02087670 545087e5
	popne    {r3, r4, r5, r6, r7, pc} ; 02087674 f880bd18
	cmp      r6, #0                   ; 02087678 000056e3
	beq      .loc_020876C4            ; 0208767C 1000000a
	ldr      r1, [r6, #8]             ; 02087680 081096e5
	ldrsh    r0, [r7, #0x14]          ; 02087684 f401d7e1
	ldr      r5, [r1, #0x20]          ; 02087688 205091e5
	ldrsh    r6, [r7, #0x16]          ; 0208768C f661d7e1
	ldrh     r2, [r5]                 ; 02087690 b020d5e1
	ldrh     r1, [r5, #2]             ; 02087694 b210d5e1
	cmp      r0, #0                   ; 02087698 000050e3
	lsl      r0, r2, #0xd             ; 0208769C 8206a0e1
	lsl      r1, r1, #0xd             ; 020876A0 8116a0e1
	ldrh     r2, [r5, #4]             ; 020876A4 b420d5e1
	ldrh     r3, [r5, #6]             ; 020876A8 b630d5e1
	asr      r0, r0, #0x10            ; 020876AC 4008a0e1
	asr      r1, r1, #0x10            ; 020876B0 4118a0e1
	strhle   r0, [r7, #0x14]          ; 020876B4 b401c7d1
	cmp      r6, #0                   ; 020876B8 000056e3
	strhle   r1, [r7, #0x16]          ; 020876BC b611c7d1
	b        .loc_020876D4            ; 020876C0 030000ea
.loc_020876C4:
	ldrsh    r0, [r7, #0x14]          ; 020876C4 f401d7e1
	ldrsh    r1, [r7, #0x16]          ; 020876C8 f611d7e1
	mov      r2, r5                   ; 020876CC 0520a0e1
	mov      r3, r5                   ; 020876D0 0530a0e1
.loc_020876D4:
	ldr      r6, [r7, #0xc]           ; 020876D4 0c6097e5
	cmp      r6, #0                   ; 020876D8 000056e3
	blt      .loc_02087734            ; 020876DC 140000ba
	ldrh     ip, [r7, #0x10]          ; 020876E0 b0c1d7e1
	ldrh     r6, [r7, #0x12]          ; 020876E4 b261d7e1
	strh     ip, [sp, #8]             ; 020876E8 b8c0cde1
	strh     r6, [sp, #0xa]           ; 020876EC ba60cde1
	ldrh     r6, [r7, #0x14]          ; 020876F0 b461d7e1
	ldrh     ip, [r7, #0x16]          ; 020876F4 b6c1d7e1
	strh     r6, [sp, #0xc]           ; 020876F8 bc60cde1
	ldrsh    r6, [sp, #0xc]           ; 020876FC fc60dde1
	strh     ip, [sp, #0xe]           ; 02087700 bec0cde1
	cmp      r6, r0                   ; 02087704 000056e1
	strhge   r0, [sp, #0xc]           ; 02087708 bc00cda1
	bge      .loc_02087718            ; 0208770C 010000aa
	cmp      r6, #0                   ; 02087710 000056e3
	strhle   r4, [sp, #0xc]           ; 02087714 bc40cdd1
.loc_02087718:
	ldrsh    r0, [sp, #0xe]           ; 02087718 fe00dde1
	cmp      r0, r1                   ; 0208771C 010050e1
	strhge   r1, [sp, #0xe]           ; 02087720 be10cda1
	bge      .loc_02087744            ; 02087724 060000aa
	cmp      r0, #0                   ; 02087728 000050e3
	strhle   r4, [sp, #0xe]           ; 0208772C be40cdd1
	b        .loc_02087744            ; 02087730 030000ea
.loc_02087734:
	strh     r4, [sp, #8]             ; 02087734 b840cde1
	strh     r4, [sp, #0xa]           ; 02087738 ba40cde1
	strh     r0, [sp, #0xc]           ; 0208773C bc00cde1
	strh     r1, [sp, #0xe]           ; 02087740 be10cde1
.loc_02087744:
	ldrh     r0, [sp, #0xc]           ; 02087744 bc00dde1
	ldrh     r1, [sp, #0xe]           ; 02087748 be10dde1
	bl       Sub_0207D218             ; 0208774C b1d6ffeb
	mov      r1, r0                   ; 02087750 0010a0e1
	str      r1, [r7, #0x54]          ; 02087754 541087e5
	cmp      r5, #0                   ; 02087758 000055e3
	beq      .loc_02087788            ; 0208775C 0900000a
	ldrb     r2, [r7, #0x20]          ; 02087760 2020d7e5
	add      r1, sp, #8               ; 02087764 08108de2
	mov      r0, r5                   ; 02087768 0500a0e1
	str      r2, [sp]                 ; 0208776C 00208de5
	ldrh     r2, [r7, #0x52]          ; 02087770 b225d7e1
	mov      r3, #0                   ; 02087774 0030a0e3
	str      r2, [sp, #4]             ; 02087778 04208de5
	ldr      r2, [r7, #0x54]          ; 0208777C 542097e5
	bl       Sub_0207D258             ; 02087780 b4d6ffeb
	b        .loc_020877A4            ; 02087784 060000ea
.loc_02087788:
	ldrsh    r3, [sp, #0xc]           ; 02087788 fc30dde1
	ldrsh    r2, [sp, #0xe]           ; 0208778C fe20dde1
	ldrh     r0, [r7, #0x2e]          ; 02087790 be02d7e1
	add      r1, r1, #0xc             ; 02087794 0c1081e2
	smulbb   r2, r3, r2               ; 02087798 830262e1
	lsl      r2, r2, #1               ; 0208779C 8220a0e1
	bl       Memset_02007E90          ; 020877A0 ba01feeb
.loc_020877A4:
	ldr      r0, [r7, #0x54]          ; 020877A4 540097e5
	str      r0, [sp]                 ; 020877A8 00008de5
	ldr      r1, [r7, #0x48]          ; 020877AC 481097e5
	ldr      r0, [r7, #0x4c]          ; 020877B0 4c0097e5
	lsl      r2, r1, #4               ; 020877B4 0122a0e1
	lsl      r3, r0, #4               ; 020877B8 0032a0e1
	asr      r2, r2, #0x10            ; 020877BC 4228a0e1
	asr      r3, r3, #0x10            ; 020877C0 4338a0e1
	ldmib    r7, {r0, r1}             ; 020877C4 030097e9
	bl       Sub_0207D460             ; 020877C8 24d7ffeb
	add      sp, sp, #0x10            ; 020877CC 10d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020877D0 f880bde8
	.word    0x0000021E          ; 020877D4
	.word    0x0000FFFF          ; 020877D8


Sub_020877DC::
; General logic (not yet identified)
; arm at 0x020877DC, 0x20 bytes
; calls: Sub_02087824, Sub_02087884, Sub_0208792C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020877DC 10402de9
	mov      r4, r0                   ; 020877E0 0040a0e1
	bl       Sub_02087824             ; 020877E4 0e0000eb
	mov      r0, r4                   ; 020877E8 0400a0e1
	bl       Sub_02087884             ; 020877EC 240000eb
	mov      r0, r4                   ; 020877F0 0400a0e1
	bl       Sub_0208792C             ; 020877F4 4c0000eb
	pop      {r4, pc}                 ; 020877F8 1080bde8


Sub_020877FC::
; General logic (not yet identified)
; arm at 0x020877FC, 0x28 bytes
; calls: Sub_0207D22C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020877FC 08402de9
	ldr      r1, [r0]                 ; 02087800 001090e5
	tst      r1, #8                   ; 02087804 080011e3
	beq      .loc_02087818            ; 02087808 0200000a
	ldr      r1, [r0, #0x54]          ; 0208780C 541090e5
	cmp      r1, #0                   ; 02087810 000051e3
	popeq    {r3, pc}                 ; 02087814 0880bd08
.loc_02087818:
	ldr      r0, [r0, #0x54]          ; 02087818 540090e5
	bl       Sub_0207D22C             ; 0208781C 82d6ffeb
	pop      {r3, pc}                 ; 02087820 0880bde8


Sub_02087824::
; General logic (not yet identified)
; arm at 0x02087824, 0x60 bytes
; calls: Sub_02079BE8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02087824 10402de9
	mov      r4, r0                   ; 02087828 0040a0e1
	ldr      r0, [r4]                 ; 0208782C 000094e5
	tst      r0, #0x20                ; 02087830 200010e3
	popeq    {r4, pc}                 ; 02087834 1080bd08
	ldr      r0, [r4, #0x30]          ; 02087838 300094e5
	ldr      r1, [r4, #0x38]          ; 0208783C 381094e5
	ldr      r2, [r4, #0x40]          ; 02087840 402094e5
	bl       Sub_02079BE8             ; 02087844 e7c8ffeb
	str      r0, [r4, #0x30]          ; 02087848 300084e5
	ldr      r0, [r4, #0x34]          ; 0208784C 340094e5
	ldr      r1, [r4, #0x3c]          ; 02087850 3c1094e5
	ldr      r2, [r4, #0x44]          ; 02087854 442094e5
	bl       Sub_02079BE8             ; 02087858 e2c8ffeb
	ldr      r2, [r4, #0x30]          ; 0208785C 302094e5
	ldr      r1, [r4, #0x38]          ; 02087860 381094e5
	str      r0, [r4, #0x34]          ; 02087864 340084e5
	cmp      r2, r1                   ; 02087868 010052e1
	ldreq    r1, [r4, #0x3c]          ; 0208786C 3c109405
	cmpeq    r0, r1                   ; 02087870 01005001
	ldreq    r0, [r4]                 ; 02087874 00009405
	biceq    r0, r0, #0x20            ; 02087878 2000c003
	streq    r0, [r4]                 ; 0208787C 00008405
	pop      {r4, pc}                 ; 02087880 1080bde8


Sub_02087884::
; General logic (not yet identified)
; arm at 0x02087884, 0xA8 bytes
; calls: Sub_02087310, Sub_020879EC
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02087884 38402de9
	sub      sp, sp, #8               ; 02087888 08d04de2
	add      r1, sp, #0               ; 0208788C 00108de2
	mov      r5, #0                   ; 02087890 0050a0e3
	mov      r4, r0                   ; 02087894 0040a0e1
	str      r5, [r1]                 ; 02087898 005081e5
	str      r5, [r1, #4]             ; 0208789C 045081e5
	ldr      r0, [r4, #0x28]          ; 020878A0 280094e5
	cmp      r0, #0                   ; 020878A4 000050e3
	beq      .loc_020878C4            ; 020878A8 0500000a
	add      r2, sp, #4               ; 020878AC 04208de2
	bl       Sub_02087310             ; 020878B0 96feffeb
	cmp      r0, #0                   ; 020878B4 000050e3
	streq    r5, [r4, #0x28]          ; 020878B8 28508405
	streq    r5, [sp, #4]             ; 020878BC 04508d05
	streq    r5, [sp]                 ; 020878C0 00508d05
.loc_020878C4:
	ldr      r1, [sp]                 ; 020878C4 00109de5
	ldr      r0, [r4, #0x30]          ; 020878C8 300094e5
	ldr      r2, [sp, #4]             ; 020878CC 04209de5
	add      r1, r1, r0               ; 020878D0 001081e0
	str      r1, [sp]                 ; 020878D4 00108de5
	ldr      r0, [r4, #0x34]          ; 020878D8 340094e5
	asr      r1, r1, #0xc             ; 020878DC 4116a0e1
	add      r2, r2, r0               ; 020878E0 002082e0
	str      r2, [sp, #4]             ; 020878E4 04208de5
	ldr      r0, [r4, #0x48]          ; 020878E8 480094e5
	cmp      r1, r0, asr #12          ; 020878EC 400651e1
	ldreq    r0, [r4, #0x4c]          ; 020878F0 4c009405
	asreq    r1, r2, #0xc             ; 020878F4 4216a001
	cmpeq    r1, r0, asr #12          ; 020878F8 40065101
	beq      .loc_02087914            ; 020878FC 0400000a
	mov      r0, r4                   ; 02087900 0400a0e1
	bl       Sub_020879EC             ; 02087904 380000eb
	ldr      r0, [r4]                 ; 02087908 000094e5
	orr      r0, r0, #0x40            ; 0208790C 400080e3
	str      r0, [r4]                 ; 02087910 000084e5
.loc_02087914:
	ldr      r0, [sp]                 ; 02087914 00009de5
	str      r0, [r4, #0x48]          ; 02087918 480084e5
	ldr      r0, [sp, #4]             ; 0208791C 04009de5
	str      r0, [r4, #0x4c]          ; 02087920 4c0084e5
	add      sp, sp, #8               ; 02087924 08d08de2
	pop      {r3, r4, r5, pc}         ; 02087928 3880bde8


Sub_0208792C::
; General logic (not yet identified)
; arm at 0x0208792C, 0xC0 bytes
; calls: Memcpy_02087FA0, Sub_0207B55C, Sub_0207EF00, Sub_0207D460
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0208792C 38402de9
	mov      r4, r0                   ; 02087930 0040a0e1
	ldr      r0, [r4]                 ; 02087934 000094e5
	tst      r0, #0x180               ; 02087938 060d10e3
	beq      .loc_020879A8            ; 0208793C 1900000a
	ldr      r0, [r4, #0xc]           ; 02087940 0c0094e5
	cmp      r0, #0                   ; 02087944 000050e3
	blt      .loc_020879A8            ; 02087948 160000ba
	bl       Memcpy_02087FA0          ; 0208794C 930100eb
	movs     r5, r0                   ; 02087950 0050b0e1
	beq      .loc_020879A8            ; 02087954 1300000a
	ldr      r0, [r4]                 ; 02087958 000094e5
	tst      r0, #0x80                ; 0208795C 800010e3
	beq      .loc_02087984            ; 02087960 0700000a
	ldr      r0, [r5, #0xc]           ; 02087964 0c0095e5
	ldr      r3, [r0, #0x20]          ; 02087968 203090e5
	ldr      r0, [r3, #0x10]          ; 0208796C 100093e5
	str      r0, [sp]                 ; 02087970 00008de5
	ldrh     r2, [r4, #0x52]          ; 02087974 b225d4e1
	ldr      r3, [r3, #0x14]          ; 02087978 143093e5
	ldmib    r4, {r0, r1}             ; 0208797C 030094e9
	bl       Sub_0207B55C             ; 02087980 f5ceffeb
.loc_02087984:
	ldr      r0, [r4]                 ; 02087984 000094e5
	tst      r0, #0x100               ; 02087988 010c10e3
	beq      .loc_020879A8            ; 0208798C 0500000a
	ldr      r3, [r5, #0x10]          ; 02087990 103095e5
	ldrb     r1, [r4, #0x20]          ; 02087994 2010d4e5
	ldr      r0, [r4, #4]             ; 02087998 040094e5
	ldr      r2, [r3, #0x20]          ; 0208799C 202093e5
	ldr      r3, [r3, #0x24]          ; 020879A0 243093e5
	bl       Sub_0207EF00             ; 020879A4 55ddffeb
.loc_020879A8:
	ldr      r0, [r4]                 ; 020879A8 000094e5
	tst      r0, #0x40                ; 020879AC 400010e3
	beq      .loc_020879DC            ; 020879B0 0900000a
	ldr      r0, [r4, #0x54]          ; 020879B4 540094e5
	str      r0, [sp]                 ; 020879B8 00008de5
	ldr      r1, [r4, #0x48]          ; 020879BC 481094e5
	ldr      r0, [r4, #0x4c]          ; 020879C0 4c0094e5
	lsl      r2, r1, #4               ; 020879C4 0122a0e1
	lsl      r3, r0, #4               ; 020879C8 0032a0e1
	asr      r2, r2, #0x10            ; 020879CC 4228a0e1
	asr      r3, r3, #0x10            ; 020879D0 4338a0e1
	ldmib    r4, {r0, r1}             ; 020879D4 030094e9
	bl       Sub_0207D460             ; 020879D8 a0d6ffeb
.loc_020879DC:
	ldr      r0, [r4]                 ; 020879DC 000094e5
	bic      r0, r0, #0x1c0           ; 020879E0 070dc0e3
	str      r0, [r4]                 ; 020879E4 000084e5
	pop      {r3, r4, r5, pc}         ; 020879E8 3880bde8


Sub_020879EC::
; General logic (not yet identified)
; arm at 0x020879EC, 0x5C bytes
; calls: GfxDrawClipped
; called from 2 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 020879EC 00402de9
	sub      sp, sp, #0xc             ; 020879F0 0cd04de2
	mov      ip, r0                   ; 020879F4 00c0a0e1
	ldr      r0, [ip, #0x54]          ; 020879F8 54009ce5
	cmp      r0, #0                   ; 020879FC 000050e3
	addeq    sp, sp, #0xc             ; 02087A00 0cd08d02
	ldmeq    sp!, {pc}                ; 02087A04 0080bd08
	ldrsh    r0, [ip, #0x14]          ; 02087A08 f401dce1
	str      r0, [sp]                 ; 02087A0C 00008de5
	ldrsh    r0, [ip, #0x16]          ; 02087A10 f601dce1
	str      r0, [sp, #4]             ; 02087A14 04008de5
	ldrh     r0, [ip, #0x2e]          ; 02087A18 be02dce1
	str      r0, [sp, #8]             ; 02087A1C 08008de5
	ldr      r1, [ip, #0x48]          ; 02087A20 48109ce5
	ldr      r0, [ip, #0x4c]          ; 02087A24 4c009ce5
	lsl      r2, r1, #4               ; 02087A28 0122a0e1
	lsl      r3, r0, #4               ; 02087A2C 0032a0e1
	asr      r2, r2, #0x10            ; 02087A30 4228a0e1
	asr      r3, r3, #0x10            ; 02087A34 4338a0e1
	ldmib    ip, {r0, r1}             ; 02087A38 03009ce9
	bl       GfxDrawClipped           ; 02087A3C acd6ffeb
	add      sp, sp, #0xc             ; 02087A40 0cd08de2
	ldm      sp!, {pc}                ; 02087A44 0080bde8


Sub_02087A48::
; General logic (not yet identified)
; arm at 0x02087A48, 0x44 bytes
; calls: Sub_02087A8C
; called from 38 known site(s)
	.arm
	push     {r4, lr}                 ; 02087A48 10402de9
	sub      sp, sp, #0x10            ; 02087A4C 10d04de2
	ldrb     ip, [sp, #0x18]          ; 02087A50 18c0dde5
	str      r3, [sp]                 ; 02087A54 00308de5
	ldr      lr, [sp, #0x1c]          ; 02087A58 1ce09de5
	str      ip, [sp, #4]             ; 02087A5C 04c08de5
	mov      r4, r1                   ; 02087A60 0140a0e1
	mov      r3, r2                   ; 02087A64 0230a0e1
	mov      r1, r0                   ; 02087A68 0010a0e1
	ldr      ip, [sp, #0x20]          ; 02087A6C 20c09de5
	str      lr, [sp, #8]             ; 02087A70 08e08de5
	mov      r2, r4                   ; 02087A74 0420a0e1
	mov      r0, #7                   ; 02087A78 0700a0e3
	str      ip, [sp, #0xc]           ; 02087A7C 0cc08de5
	bl       Sub_02087A8C             ; 02087A80 010000eb
	add      sp, sp, #0x10            ; 02087A84 10d08de2
	pop      {r4, pc}                 ; 02087A88 1080bde8


Sub_02087A8C::
; General logic (not yet identified)
; arm at 0x02087A8C, 0x258 bytes
; calls: Memcpy_02087FA0, Sub_02087FE8, Sub_0207CB78, Sub_02080F18, Sub_02080EF0, Sub_02080F04, Sub_02080DF8, Sub_02080E48 ...
; called from 7 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 02087A8C f8472de9
	sub      sp, sp, #0x14            ; 02087A90 14d04de2
	mov      sl, r0                   ; 02087A94 00a0a0e1
	mov      r0, r3                   ; 02087A98 0300a0e1
	mov      r8, r1                   ; 02087A9C 0180a0e1
	mov      r7, r2                   ; 02087AA0 0270a0e1
	bl       Memcpy_02087FA0          ; 02087AA4 3d0100eb
	movs     r6, r0                   ; 02087AA8 0060b0e1
	addeq    sp, sp, #0x14            ; 02087AAC 14d08d02
	moveq    r0, #0                   ; 02087AB0 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02087AB4 f887bd08
	bl       Sub_02087FE8             ; 02087AB8 4a0100eb
	mov      r2, r0                   ; 02087ABC 0020a0e1
	mov      r0, r8                   ; 02087AC0 0800a0e1
	mov      r1, r7                   ; 02087AC4 0710a0e1
	bl       Sub_0207CB78             ; 02087AC8 2ad4ffeb
	cmp      r0, #0                   ; 02087ACC 000050e3
	addeq    sp, sp, #0x14            ; 02087AD0 14d08d02
	moveq    r0, #0                   ; 02087AD4 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02087AD8 f887bd08
	ldr      r0, [r6, #0xc]           ; 02087ADC 0c0096e5
	ldr      sb, [r0, #0x20]          ; 02087AE0 209090e5
	mov      r0, sb                   ; 02087AE4 0900a0e1
	bl       Sub_02080F18             ; 02087AE8 0ae5ffeb
	mov      r4, r0                   ; 02087AEC 0040a0e1
	cmp      r8, #0                   ; 02087AF0 000058e3
	bne      .loc_02087B04            ; 02087AF4 0200001a
	mov      r0, r7                   ; 02087AF8 0700a0e1
	bl       Sub_02080EF0             ; 02087AFC fbe4ffeb
	b        .loc_02087B14            ; 02087B00 030000ea
.loc_02087B04:
	cmp      r8, #1                   ; 02087B04 010058e3
	bne      .loc_02087B14            ; 02087B08 0100001a
	mov      r0, r7                   ; 02087B0C 0700a0e1
	bl       Sub_02080F04             ; 02087B10 fbe4ffeb
.loc_02087B14:
	ldr      r0, [sp, #0x38]          ; 02087B14 38009de5
	cmp      r0, #0                   ; 02087B18 000050e3
	bge      .loc_02087B64            ; 02087B1C 100000aa
	tst      sl, #2                   ; 02087B20 02001ae3
	moveq    r5, #0                   ; 02087B24 0050a003
	beq      .loc_02087B6C            ; 02087B28 0f00000a
	cmp      r8, #0                   ; 02087B2C 000058e3
	bne      .loc_02087B44            ; 02087B30 0300001a
	mov      r0, r7                   ; 02087B34 0700a0e1
	mov      r1, r4                   ; 02087B38 0410a0e1
	bl       Sub_02080DF8             ; 02087B3C ade4ffeb
	b        .loc_02087B5C            ; 02087B40 050000ea
.loc_02087B44:
	cmp      r8, #1                   ; 02087B44 010058e3
	ldrne    r5, [pc, #0x18c]         ; 02087B48 8c519f15
	bne      .loc_02087B6C            ; 02087B4C 0600001a
	mov      r0, r7                   ; 02087B50 0700a0e1
	mov      r1, r4                   ; 02087B54 0410a0e1
	bl       Sub_02080E48             ; 02087B58 bae4ffeb
.loc_02087B5C:
	mov      r5, r0                   ; 02087B5C 0050a0e1
	b        .loc_02087B6C            ; 02087B60 010000ea
.loc_02087B64:
	lsl      r0, r0, #0x10            ; 02087B64 0008a0e1
	lsr      r5, r0, #0x10            ; 02087B68 2058a0e1
.loc_02087B6C:
	tst      sl, #2                   ; 02087B6C 02001ae3
	beq      .loc_02087B90            ; 02087B70 0600000a
	ldr      r1, [sb, #0x10]          ; 02087B74 101099e5
	mov      r0, r8                   ; 02087B78 0800a0e1
	str      r1, [sp]                 ; 02087B7C 00108de5
	ldr      r3, [sb, #0x14]          ; 02087B80 143099e5
	mov      r1, r7                   ; 02087B84 0710a0e1
	mov      r2, r5                   ; 02087B88 0520a0e1
	bl       Sub_0207B55C             ; 02087B8C 72ceffeb
.loc_02087B90:
	tst      sl, #4                   ; 02087B90 04001ae3
	beq      .loc_02087BB0            ; 02087B94 0500000a
	ldr      r0, [r6, #0x10]          ; 02087B98 100096e5
	ldrb     r1, [sp, #0x3c]          ; 02087B9C 3c10dde5
	ldr      r2, [r0, #0x20]          ; 02087BA0 202090e5
	ldr      r3, [r0, #0x24]          ; 02087BA4 243090e5
	mov      r0, r8                   ; 02087BA8 0800a0e1
	bl       Sub_0207EF00             ; 02087BAC d3dcffeb
.loc_02087BB0:
	tst      sl, #1                   ; 02087BB0 01001ae3
	beq      .loc_02087CD0            ; 02087BB4 4500000a
	ldr      r1, [r6, #8]             ; 02087BB8 081096e5
	ldr      r0, [sp, #0x40]          ; 02087BBC 40009de5
	ldr      r6, [r1, #0x20]          ; 02087BC0 206091e5
	cmp      r0, #0                   ; 02087BC4 000050e3
	ldrh     r1, [r6]                 ; 02087BC8 b010d6e1
	ldrh     r3, [r6, #2]             ; 02087BCC b230d6e1
	ldrh     r2, [r6, #4]             ; 02087BD0 b420d6e1
	lsl      r1, r1, #0xd             ; 02087BD4 8116a0e1
	lsl      r3, r3, #0xd             ; 02087BD8 8336a0e1
	asr      r1, r1, #0x10            ; 02087BDC 4118a0e1
	asr      ip, r3, #0x10            ; 02087BE0 43c8a0e1
	ldrh     r3, [r6, #6]             ; 02087BE4 b630d6e1
	beq      .loc_02087C48            ; 02087BE8 1600000a
	ldrh     sl, [r0]                 ; 02087BEC b0a0d0e1
	ldrh     sb, [r0, #2]             ; 02087BF0 b290d0e1
	strh     sl, [sp, #0xc]           ; 02087BF4 bca0cde1
	strh     sb, [sp, #0xe]           ; 02087BF8 be90cde1
	ldrh     sl, [r0, #4]             ; 02087BFC b4a0d0e1
	ldrh     sb, [r0, #6]             ; 02087C00 b690d0e1
	strh     sl, [sp, #0x10]          ; 02087C04 b0a1cde1
	ldrsh    r0, [sp, #0x10]          ; 02087C08 f001dde1
	strh     sb, [sp, #0x12]          ; 02087C0C b291cde1
	cmp      r0, r1                   ; 02087C10 010050e1
	strhge   r1, [sp, #0x10]          ; 02087C14 b011cda1
	bge      .loc_02087C28            ; 02087C18 020000aa
	cmp      r0, #0                   ; 02087C1C 000050e3
	mov      r0, #0                   ; 02087C20 0000a0e3
	strhle   r0, [sp, #0x10]          ; 02087C24 b001cdd1
.loc_02087C28:
	ldrsh    r1, [sp, #0x12]          ; 02087C28 f211dde1
	mov      r0, #0                   ; 02087C2C 0000a0e3
	cmp      r1, ip                   ; 02087C30 0c0051e1
	strhge   ip, [sp, #0x12]          ; 02087C34 b2c1cda1
	bge      .loc_02087C5C            ; 02087C38 070000aa
	cmp      r1, #0                   ; 02087C3C 000051e3
	strhle   r0, [sp, #0x12]          ; 02087C40 b201cdd1
	b        .loc_02087C5C            ; 02087C44 040000ea
.loc_02087C48:
	mov      r0, #0                   ; 02087C48 0000a0e3
	strh     r0, [sp, #0xc]           ; 02087C4C bc00cde1
	strh     r0, [sp, #0xe]           ; 02087C50 be00cde1
	strh     r1, [sp, #0x10]          ; 02087C54 b011cde1
	strh     ip, [sp, #0x12]          ; 02087C58 b2c1cde1
.loc_02087C5C:
	ldr      sb, [sp, #0x44]          ; 02087C5C 44909de5
	mov      r0, #0                   ; 02087C60 0000a0e3
	cmp      sb, #0                   ; 02087C64 000059e3
	ldrhne   r1, [sb]                 ; 02087C68 b010d911
	ldrhne   r0, [sb, #2]             ; 02087C6C b200d911
	strhne   r1, [sp, #8]             ; 02087C70 b810cd11
	strhne   r0, [sp, #0xa]           ; 02087C74 ba00cd11
	strheq   r0, [sp, #8]             ; 02087C78 b800cd01
	strheq   r0, [sp, #0xa]           ; 02087C7C ba00cd01
	; func pointer
	ldr      r0, [pc, #0x58]          ; 02087C80 58009fe5
	str      r0, [sp]                 ; 02087C84 00008de5
	ldrh     r0, [sp, #0x10]          ; 02087C88 b001dde1
	ldrh     r1, [sp, #0x12]          ; 02087C8C b211dde1
	bl       Sub_0207D174             ; 02087C90 37d5ffeb
	ldrb     r2, [sp, #0x3c]          ; 02087C94 3c20dde5
	mov      sb, r0                   ; 02087C98 0090a0e1
	add      r1, sp, #0xc             ; 02087C9C 0c108de2
	str      r2, [sp]                 ; 02087CA0 00208de5
	mov      r0, r6                   ; 02087CA4 0600a0e1
	mov      r2, sb                   ; 02087CA8 0920a0e1
	mov      r3, #0                   ; 02087CAC 0030a0e3
	str      r5, [sp, #4]             ; 02087CB0 04508de5
	bl       Sub_0207D258             ; 02087CB4 67d5ffeb
	ldrsh    r2, [sp, #8]             ; 02087CB8 f820dde1
	ldrsh    r3, [sp, #0xa]           ; 02087CBC fa30dde1
	mov      r0, r8                   ; 02087CC0 0800a0e1
	mov      r1, r7                   ; 02087CC4 0710a0e1
	str      sb, [sp]                 ; 02087CC8 00908de5
	bl       Sub_0207D460             ; 02087CCC e3d5ffeb
.loc_02087CD0:
	mov      r0, r4                   ; 02087CD0 0400a0e1
	add      sp, sp, #0x14            ; 02087CD4 14d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02087CD8 f887bde8
	.word    0x0000FFFF          ; 02087CDC
	; func pointer -> Sub_02089F5C
	.word    0x02089F5C          ; 02087CE0


Sub_02087CE4::
; General logic (not yet identified)
; arm at 0x02087CE4, 0x28 bytes
; calls: MiCpuFill8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02087CE4 38402de9
	movs     r5, r0                   ; 02087CE8 0050b0e1
	popeq    {r3, r4, r5, pc}         ; 02087CEC 3880bd08
	mov      r4, #0x28                ; 02087CF0 2840a0e3
	mov      r2, r4                   ; 02087CF4 0420a0e1
	mov      r1, #0                   ; 02087CF8 0010a0e3
	bl       MiCpuFill8               ; 02087CFC a100feeb
	sub      r0, r4, #0x29            ; 02087D00 290044e2
	str      r0, [r5]                 ; 02087D04 000085e5
	pop      {r3, r4, r5, pc}         ; 02087D08 3880bde8


Sub_02087D0C::
; Contains a loop
; arm at 0x02087D0C, 0x50 bytes
; calls: Sub_02087CE4, MiCpuFill8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02087D0C 38402de9
	movs     r5, r0                   ; 02087D10 0050b0e1
	popeq    {r3, r4, r5, pc}         ; 02087D14 3880bd08
	mov      r4, #0                   ; 02087D18 0040a0e3
	cmp      r4, #3                   ; 02087D1C 030054e3
	bge      .loc_02087D3C            ; 02087D20 050000aa
.loc_02087D24:
	add      r0, r5, r4, lsl #2       ; 02087D24 040185e0
	ldr      r0, [r0, #8]             ; 02087D28 080090e5
	bl       Sub_02087CE4             ; 02087D2C ecffffeb
	add      r4, r4, #1               ; 02087D30 014084e2
	cmp      r4, #3                   ; 02087D34 030054e3
	blt      .loc_02087D24            ; 02087D38 f9ffffba
.loc_02087D3C:
	mov      r4, #0x14                ; 02087D3C 1440a0e3
	mov      r0, r5                   ; 02087D40 0500a0e1
	mov      r2, r4                   ; 02087D44 0420a0e1
	mov      r1, #0                   ; 02087D48 0010a0e3
	bl       MiCpuFill8               ; 02087D4C 8d00feeb
	sub      r0, r4, #0x15            ; 02087D50 150044e2
	str      r0, [r5]                 ; 02087D54 000085e5
	pop      {r3, r4, r5, pc}         ; 02087D58 3880bde8


Memcpy_02087D5C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02087D5C, 0x5C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02087D5C f8402de9
	mov      r5, #0                   ; 02087D60 0050a0e3
	ldr      lr, [pc, #0x48]          ; 02087D64 48e09fe5
	mov      r4, r5                   ; 02087D68 0540a0e1
	mvn      r2, #0                   ; 02087D6C 0020e0e3
	mov      r3, #0x28                ; 02087D70 2830a0e3
.loc_02087D74:
	mul      ip, r4, r3               ; 02087D74 94030ce0
	ldr      r7, [lr, ip]             ; 02087D78 0c709ee7
	add      r6, lr, ip               ; 02087D7C 0c608ee0
	cmp      r7, r0                   ; 02087D80 000057e1
	ldreq    ip, [r6, #4]             ; 02087D84 04c09605
	cmpeq    ip, r1                   ; 02087D88 01005c01
	moveq    r0, r6                   ; 02087D8C 0600a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 02087D90 f880bd08
	add      r4, r4, #1               ; 02087D94 014084e2
	cmp      r5, #0                   ; 02087D98 000055e3
	cmpeq    r7, r2                   ; 02087D9C 02005701
	moveq    r5, r6                   ; 02087DA0 0650a001
	cmp      r4, #0x30                ; 02087DA4 300054e3
	blt      .loc_02087D74            ; 02087DA8 f1ffffba
	mov      r0, r5                   ; 02087DAC 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02087DB0 f880bde8
	.word    0x02230908          ; 02087DB4


Memcpy_02087DB8::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02087DB8, 0x50 bytes, class: memcpy
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02087DB8 38402de9
	mov      r5, #0                   ; 02087DBC 0050a0e3
	ldr      lr, [pc, #0x3c]          ; 02087DC0 3ce09fe5
	mov      r4, r5                   ; 02087DC4 0540a0e1
	mvn      r1, #0                   ; 02087DC8 0010e0e3
	mov      r2, #0x14                ; 02087DCC 1420a0e3
.loc_02087DD0:
	mul      ip, r4, r2               ; 02087DD0 94020ce0
	ldr      r3, [lr, ip]             ; 02087DD4 0c309ee7
	cmp      r3, r0                   ; 02087DD8 000053e1
	addeq    r0, lr, ip               ; 02087DDC 0c008e00
	popeq    {r3, r4, r5, pc}         ; 02087DE0 3880bd08
	add      r4, r4, #1               ; 02087DE4 014084e2
	cmp      r5, #0                   ; 02087DE8 000055e3
	cmpeq    r3, r1                   ; 02087DEC 01005301
	addeq    r5, lr, ip               ; 02087DF0 0c508e00
	cmp      r4, #0x10                ; 02087DF4 100054e3
	blt      .loc_02087DD0            ; 02087DF8 f4ffffba
	mov      r0, r5                   ; 02087DFC 0500a0e1
	pop      {r3, r4, r5, pc}         ; 02087E00 3880bde8
	.word    0x022307C8          ; 02087E04


Sub_02087E08::
; Leaf function (calls nothing)
; arm at 0x02087E08, 0x3C bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0xf1                ; 02087E08 f10050e3
	mvnhs    r0, #0                   ; 02087E0C 0000e023
	bxhs     lr                       ; 02087E10 1eff2f21
	cmp      r1, #3                   ; 02087E14 030051e3
	mvnhs    r0, #0                   ; 02087E18 0000e023
	bxhs     lr                       ; 02087E1C 1eff2f21
	; ptr 0x02121880
	ldr      r3, [pc, #0x14]          ; 02087E20 14309fe5
	add      r2, r0, r0, lsl #1       ; 02087E24 802080e0
	ldrb     r1, [r3, r1]             ; 02087E28 0110d3e7
	; ptr 0x02151BF4
	ldr      r0, [pc, #0xc]           ; 02087E2C 0c009fe5
	add      r1, r1, r2               ; 02087E30 021081e0
	ldr      r0, [r0, r1, lsl #2]     ; 02087E34 010190e7
	bx       lr                       ; 02087E38 1eff2fe1
	.word    0x02121880          ; 02087E3C
	.word    0x02151BF4          ; 02087E40


Sub_02087E44::
; General logic (not yet identified)
; arm at 0x02087E44, 0x6C bytes
; calls: Sub_02028E1C, Sub_02028D38, Sub_02028DC0, Sub_02028D84
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02087E44 10402de9
	mov      r4, r0                   ; 02087E48 0040a0e1
	ldr      r0, [r4]                 ; 02087E4C 000094e5
	cmp      r0, #0                   ; 02087E50 000050e3
	bne      .loc_02087E68            ; 02087E54 0300001a
	ldr      r0, [r4, #0xc]           ; 02087E58 0c0094e5
	add      r1, r4, #0x20            ; 02087E5C 201084e2
	bl       Sub_02028E1C             ; 02087E60 ed83feeb
	pop      {r4, pc}                 ; 02087E64 1080bde8
.loc_02087E68:
	cmp      r0, #1                   ; 02087E68 010050e3
	bne      .loc_02087E80            ; 02087E6C 0300001a
	ldr      r0, [r4, #0xc]           ; 02087E70 0c0094e5
	add      r1, r4, #0x20            ; 02087E74 201084e2
	bl       Sub_02028D38             ; 02087E78 ae83feeb
	pop      {r4, pc}                 ; 02087E7C 1080bde8
.loc_02087E80:
	cmp      r0, #2                   ; 02087E80 020050e3
	popne    {r4, pc}                 ; 02087E84 1080bd18
	ldr      r0, [r4, #0xc]           ; 02087E88 0c0094e5
	add      r1, r4, #0x24            ; 02087E8C 241084e2
	bl       Sub_02028DC0             ; 02087E90 ca83feeb
	cmp      r0, #0                   ; 02087E94 000050e3
	moveq    r0, #0                   ; 02087E98 0000a003
	streq    r0, [r4, #0x24]          ; 02087E9C 24008405
	ldr      r0, [r4, #0xc]           ; 02087EA0 0c0094e5
	add      r1, r4, #0x20            ; 02087EA4 201084e2
	bl       Sub_02028D84             ; 02087EA8 b583feeb
	pop      {r4, pc}                 ; 02087EAC 1080bde8


ModeSub_02087EB0::
; References strings: "/BG_NSCR.PAK" | "/BG_NCGR.PAK" | "/BG_NCLR.PAK"
; Uses multiply instructions
; Contains a loop
; arm at 0x02087EB0, 0xD4 bytes
; calls: FsLookupPath, MiCpuFill8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02087EB0 38402de9
	ldr      r0, [pc, #0xa4]          ; 02087EB4 a4009fe5
	ldr      r0, [r0]                 ; 02087EB8 000090e5
	cmp      r0, #1                   ; 02087EBC 010050e3
	popeq    {r3, r4, r5, pc}         ; 02087EC0 3880bd08
	; string "/BG_NSCR.PAK"
	ldr      r0, [pc, #0x98]          ; 02087EC4 98009fe5
	ldr      r1, [pc, #0x98]          ; 02087EC8 98109fe5
	bl       FsLookupPath             ; 02087ECC 950800eb
	; string "/BG_NCGR.PAK"
	ldr      r0, [pc, #0x94]          ; 02087ED0 94009fe5
	ldr      r1, [pc, #0x94]          ; 02087ED4 94109fe5
	bl       FsLookupPath             ; 02087ED8 920800eb
	; string "/BG_NCLR.PAK"
	ldr      r0, [pc, #0x90]          ; 02087EDC 90009fe5
	ldr      r1, [pc, #0x90]          ; 02087EE0 90109fe5
	bl       FsLookupPath             ; 02087EE4 8f0800eb
	ldr      r4, [pc, #0x8c]          ; 02087EE8 8c409fe5
	mov      r5, #0                   ; 02087EEC 0050a0e3
	mov      r0, r4                   ; 02087EF0 0400a0e1
	mov      r1, r5                   ; 02087EF4 0510a0e1
	mov      r2, #0x780               ; 02087EF8 1e2da0e3
	bl       MiCpuFill8               ; 02087EFC 2100feeb
	mvn      r2, #0                   ; 02087F00 0020e0e3
	mov      r0, #0x28                ; 02087F04 2800a0e3
.loc_02087F08:
	mul      r1, r5, r0               ; 02087F08 950001e0
	add      r5, r5, #1               ; 02087F0C 015085e2
	str      r2, [r4, r1]             ; 02087F10 012084e7
	cmp      r5, #0x30                ; 02087F14 300055e3
	blt      .loc_02087F08            ; 02087F18 faffffba
	ldr      r4, [pc, #0x5c]          ; 02087F1C 5c409fe5
	mov      r5, #0                   ; 02087F20 0050a0e3
	mov      r0, r4                   ; 02087F24 0400a0e1
	mov      r1, r5                   ; 02087F28 0510a0e1
	mov      r2, #0x140               ; 02087F2C 052da0e3
	bl       MiCpuFill8               ; 02087F30 1400feeb
	mvn      r2, #0                   ; 02087F34 0020e0e3
	mov      r0, #0x14                ; 02087F38 1400a0e3
.loc_02087F3C:
	mul      r1, r5, r0               ; 02087F3C 950001e0
	add      r5, r5, #1               ; 02087F40 015085e2
	str      r2, [r4, r1]             ; 02087F44 012084e7
	cmp      r5, #0x10                ; 02087F48 100055e3
	blt      .loc_02087F3C            ; 02087F4C faffffba
	ldr      r0, [pc, #8]             ; 02087F50 08009fe5
	mov      r1, #1                   ; 02087F54 0110a0e3
	str      r1, [r0]                 ; 02087F58 001080e5
	pop      {r3, r4, r5, pc}         ; 02087F5C 3880bde8
	.word    0x022307AC          ; 02087F60
	; ptr to string "/BG_NSCR.PAK"
	.word    0x02152740          ; 02087F64
	.word    0x022307B0          ; 02087F68
	; ptr to string "/BG_NCGR.PAK"
	.word    0x02152750          ; 02087F6C
	.word    0x022307B8          ; 02087F70
	; ptr to string "/BG_NCLR.PAK"
	.word    0x02152760          ; 02087F74
	.word    0x022307C0          ; 02087F78
	.word    0x02230908          ; 02087F7C
	.word    0x022307C8          ; 02087F80


Sub_02087F84::
; Leaf function (calls nothing)
; arm at 0x02087F84, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02087F84 10009fe5
	ldr      r1, [r0]                 ; 02087F88 001090e5
	cmp      r1, #0                   ; 02087F8C 000051e3
	movne    r1, #0                   ; 02087F90 0010a013
	strne    r1, [r0]                 ; 02087F94 00108015
	bx       lr                       ; 02087F98 1eff2fe1
	.word    0x022307AC          ; 02087F9C


Memcpy_02087FA0::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02087FA0, 0x48 bytes, class: memcpy
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 02087FA0 08402de9
	cmp      r0, #0xf1                ; 02087FA4 f10050e3
	movhs    r0, #0                   ; 02087FA8 0000a023
	pophs    {r3, pc}                 ; 02087FAC 0880bd28
	ldr      r3, [pc, #0x2c]          ; 02087FB0 2c309fe5
	mov      lr, #0                   ; 02087FB4 00e0a0e3
	mov      r1, #0x14                ; 02087FB8 1410a0e3
.loc_02087FBC:
	mul      ip, lr, r1               ; 02087FBC 9e010ce0
	ldr      r2, [r3, ip]             ; 02087FC0 0c2093e7
	cmp      r0, r2                   ; 02087FC4 020050e1
	addeq    r0, r3, ip               ; 02087FC8 0c008300
	popeq    {r3, pc}                 ; 02087FCC 0880bd08
	add      lr, lr, #1               ; 02087FD0 01e08ee2
	cmp      lr, #0x10                ; 02087FD4 10005ee3
	blt      .loc_02087FBC            ; 02087FD8 f7ffffba
	mov      r0, #0                   ; 02087FDC 0000a0e3
	pop      {r3, pc}                 ; 02087FE0 0880bde8
	.word    0x022307C8          ; 02087FE4


Sub_02087FE8::
; Leaf function (calls nothing)
; arm at 0x02087FE8, 0x140 bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02087FE8 08402de9
	cmp      r0, #0                   ; 02087FEC 000050e3
	mvneq    r0, #0                   ; 02087FF0 0000e003
	popeq    {r3, pc}                 ; 02087FF4 0880bd08
	ldr      r1, [r0, #0xc]           ; 02087FF8 0c1090e5
	ldr      r3, [r0, #8]             ; 02087FFC 083090e5
	ldr      r2, [r1, #0x20]          ; 02088000 202091e5
	ldr      r0, [r0, #0x10]          ; 02088004 100090e5
	ldr      r1, [r2, #0xc]           ; 02088008 0c1092e5
	ldr      r3, [r3, #0x20]          ; 0208800C 203093e5
	ldr      ip, [r2, #4]             ; 02088010 04c092e5
	and      lr, r1, #0xff            ; 02088014 ffe001e2
	cmp      ip, #3                   ; 02088018 03005ce3
	ldr      r0, [r0, #0x20]          ; 0208801C 200090e5
	ldrh     r1, [r3, #6]             ; 02088020 b610d3e1
	ldrh     r2, [r3, #4]             ; 02088024 b420d3e1
	ldr      r3, [r0]                 ; 02088028 003090e5
	ldr      r0, [r0, #4]             ; 0208802C 040090e5
	cmpne    ip, #4                   ; 02088030 04005c13
	mvnne    r0, #0                   ; 02088034 0000e013
	popne    {r3, pc}                 ; 02088038 0880bd18
	cmp      r3, #3                   ; 0208803C 030053e3
	cmpne    r3, #4                   ; 02088040 04005313
	mvnne    r0, #0                   ; 02088044 0000e013
	popne    {r3, pc}                 ; 02088048 0880bd18
	cmp      ip, r3                   ; 0208804C 03005ce1
	mvnne    r0, #0                   ; 02088050 0000e013
	popne    {r3, pc}                 ; 02088054 0880bd18
	cmp      lr, #0                   ; 02088058 00005ee3
	mvnne    r0, #0                   ; 0208805C 0000e013
	popne    {r3, pc}                 ; 02088060 0880bd18
	cmp      r2, #0                   ; 02088064 000052e3
	bne      .loc_02088084            ; 02088068 0500001a
	cmp      ip, #3                   ; 0208806C 03005ce3
	bne      .loc_0208807C            ; 02088070 0100001a
	cmp      r0, #0                   ; 02088074 000050e3
	beq      .loc_020880CC            ; 02088078 1300000a
.loc_0208807C:
	mvn      r0, #0                   ; 0208807C 0000e0e3
	pop      {r3, pc}                 ; 02088080 0880bde8
.loc_02088084:
	cmp      r2, #1                   ; 02088084 010052e3
	bne      .loc_020880A4            ; 02088088 0500001a
	cmp      ip, #4                   ; 0208808C 04005ce3
	bne      .loc_0208809C            ; 02088090 0100001a
	cmp      r0, #0                   ; 02088094 000050e3
	beq      .loc_020880CC            ; 02088098 0b00000a
.loc_0208809C:
	mvn      r0, #0                   ; 0208809C 0000e0e3
	pop      {r3, pc}                 ; 020880A0 0880bde8
.loc_020880A4:
	cmp      r2, #2                   ; 020880A4 020052e3
	bne      .loc_020880C4            ; 020880A8 0500001a
	cmp      ip, #4                   ; 020880AC 04005ce3
	bne      .loc_020880BC            ; 020880B0 0100001a
	cmp      r0, #1                   ; 020880B4 010050e3
	beq      .loc_020880CC            ; 020880B8 0300000a
.loc_020880BC:
	mvn      r0, #0                   ; 020880BC 0000e0e3
	pop      {r3, pc}                 ; 020880C0 0880bde8
.loc_020880C4:
	mvn      r0, #0                   ; 020880C4 0000e0e3
	pop      {r3, pc}                 ; 020880C8 0880bde8
.loc_020880CC:
	cmp      r1, #0                   ; 020880CC 000051e3
	bne      .loc_020880F0            ; 020880D0 0600001a
	cmp      r3, #3                   ; 020880D4 030053e3
	moveq    r0, #0                   ; 020880D8 0000a003
	popeq    {r3, pc}                 ; 020880DC 0880bd08
	cmp      r0, #0                   ; 020880E0 000050e3
	movne    r0, #2                   ; 020880E4 0200a013
	moveq    r0, #1                   ; 020880E8 0100a003
	pop      {r3, pc}                 ; 020880EC 0880bde8
.loc_020880F0:
	cmp      r1, #1                   ; 020880F0 010051e3
	bne      .loc_02088108            ; 020880F4 0300001a
	cmp      r0, #0                   ; 020880F8 000050e3
	mvnne    r0, #0                   ; 020880FC 0000e013
	moveq    r0, #3                   ; 02088100 0300a003
	pop      {r3, pc}                 ; 02088104 0880bde8
.loc_02088108:
	cmp      r1, #2                   ; 02088108 020051e3
	bne      .loc_02088120            ; 0208810C 0300001a
	cmp      r0, #0                   ; 02088110 000050e3
	movne    r0, #4                   ; 02088114 0400a013
	mvneq    r0, #0                   ; 02088118 0000e003
	pop      {r3, pc}                 ; 0208811C 0880bde8
.loc_02088120:
	mvn      r0, #0                   ; 02088120 0000e0e3
	pop      {r3, pc}                 ; 02088124 0880bde8


ImageLoad::
; Thunk/veneer: forwards control to another routine
; arm at 0x02088128, 0x10 bytes
; called from 29 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 02088128 04c09fe5
	mov      r1, #0                   ; 0208812C 0010a0e3
	bx       ip                       ; 02088130 1cff2fe1
	; func pointer -> Sub_02088220
	.word    0x02088220          ; 02088134


Thunk_02088138::
; Thunk/veneer: forwards control to another routine
; arm at 0x02088138, 0x10 bytes
; called from 11 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 02088138 04c09fe5
	mvn      r1, #3                   ; 0208813C 0310e0e3
	bx       ip                       ; 02088140 1cff2fe1
	; func pointer -> Sub_02088220
	.word    0x02088220          ; 02088144


ImageFree::
; Thunk/veneer: forwards control to another routine
; arm at 0x02088148, 0xC bytes
; called from 6 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02088148 00c09fe5
	bx       ip                       ; 0208814C 1cff2fe1
	; func pointer -> Sub_02088368
	.word    0x02088368          ; 02088150


Sub_02088154::
; General logic (not yet identified)
; arm at 0x02088154, 0x40 bytes
; calls: Memcpy_02087DB8, Sub_02080F18
; called from 13 known site(s)
	.arm
	push     {r3, lr}                 ; 02088154 08402de9
	cmp      r0, #0xf1                ; 02088158 f10050e3
	movhs    r0, #0                   ; 0208815C 0000a023
	pophs    {r3, pc}                 ; 02088160 0880bd28
	bl       Memcpy_02087DB8          ; 02088164 13ffffeb
	cmp      r0, #0                   ; 02088168 000050e3
	moveq    r0, #0                   ; 0208816C 0000a003
	popeq    {r3, pc}                 ; 02088170 0880bd08
	ldr      r0, [r0, #0xc]           ; 02088174 0c0090e5
	ldr      r0, [r0, #0x20]          ; 02088178 200090e5
	bl       Sub_02080F18             ; 0208817C 65e3ffeb
	ldr      r1, [pc, #8]             ; 02088180 08109fe5
	cmp      r0, r1                   ; 02088184 010050e1
	moveq    r0, #0                   ; 02088188 0000a003
	pop      {r3, pc}                 ; 0208818C 0880bde8
	.word    0x0000FFFF          ; 02088190


Sub_02088194::
; General logic (not yet identified)
; arm at 0x02088194, 0x5C bytes
; calls: Memcpy_02087DB8, HeapAlloc, AllocCountInc, MiCpuCopy8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02088194 70402de9
	bl       Memcpy_02087DB8          ; 02088198 06ffffeb
	cmp      r0, #0                   ; 0208819C 000050e3
	moveq    r0, #0                   ; 020881A0 0000a003
	popeq    {r4, r5, r6, pc}         ; 020881A4 7080bd08
	ldr      r1, [r0, #8]             ; 020881A8 081090e5
	ldr      r0, [pc, #0x38]          ; 020881AC 38009fe5
	ldr      r6, [r1, #0x20]          ; 020881B0 206091e5
	ldr      r0, [r0]                 ; 020881B4 000090e5
	ldr      r4, [r6, #8]             ; 020881B8 084096e5
	mov      r2, #4                   ; 020881BC 0420a0e3
	add      r1, r4, #0xc             ; 020881C0 0c1084e2
	bl       HeapAlloc                ; 020881C4 4081feeb
	movs     r5, r0                   ; 020881C8 0050b0e1
	beq      .loc_020881D4            ; 020881CC 0000000a
	bl       AllocCountInc            ; 020881D0 d0c7ffeb
.loc_020881D4:
	mov      r0, r6                   ; 020881D4 0600a0e1
	mov      r1, r5                   ; 020881D8 0510a0e1
	add      r2, r4, #0xc             ; 020881DC 0c2084e2
	bl       MiCpuCopy8               ; 020881E0 c6fffdeb
	mov      r0, r5                   ; 020881E4 0500a0e1
	pop      {r4, r5, r6, pc}         ; 020881E8 7080bde8
	.word    0x02173614          ; 020881EC


Thunk_020881F0::
; Thunk/veneer: forwards control to another routine
; arm at 0x020881F0, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020881F0 00c09fe5
	bx       ip                       ; 020881F4 1cff2fe1
	; func pointer -> Sub_02088368
	.word    0x02088368          ; 020881F8


Sub_020881FC::
; Leaf function (calls nothing)
; arm at 0x020881FC, 0x24 bytes
; called from 33 known site(s)
	.arm
	ldr      r1, [pc, #0x10]          ; 020881FC 10109fe5
	mov      r3, r0                   ; 02088200 0030a0e1
	; func pointer
	ldr      r2, [pc, #0xc]           ; 02088204 0c209fe5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 02088208 0cc09fe5
	mov      r0, #0                   ; 0208820C 0000a0e3
	bx       ip                       ; 02088210 1cff2fe1
	.word    0x0000F00B          ; 02088214
	; func pointer -> Thunk_020881F0
	.word    0x020881F0          ; 02088218
	; func pointer -> Sub_0208A0F0
	.word    0x0208A0F0          ; 0208821C


Sub_02088220::
; Contains a loop
; arm at 0x02088220, 0x148 bytes
; calls: Memcpy_02087DB8, Sub_02087E08, Sub_02087D0C, Memcpy_02087D5C, Sub_0208A270, Sub_02087E44
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02088220 f84f2de9
	movs     sl, r0                   ; 02088224 00a0b0e1
	mov      sb, r1                   ; 02088228 0190a0e1
	bmi      .loc_02088238            ; 0208822C 0100004a
	cmp      sl, #0xf1                ; 02088230 f1005ae3
	blt      .loc_02088240            ; 02088234 010000ba
.loc_02088238:
	mov      r0, #0                   ; 02088238 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0208823C f88fbde8
.loc_02088240:
	bl       Memcpy_02087DB8          ; 02088240 dcfeffeb
	movs     r6, r0                   ; 02088244 0060b0e1
	moveq    r0, #0                   ; 02088248 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0208824C f88fbd08
	ldr      r0, [r6]                 ; 02088250 000096e5
	mvn      r4, #0                   ; 02088254 0040e0e3
	cmp      r0, r4                   ; 02088258 040050e1
	beq      .loc_0208829C            ; 0208825C 0e00000a
	mov      r2, #0                   ; 02088260 0020a0e3
	cmp      r2, #3                   ; 02088264 030052e3
	bge      .loc_0208828C            ; 02088268 070000aa
.loc_0208826C:
	add      r0, r6, r2, lsl #2       ; 0208826C 020186e0
	ldr      r1, [r0, #8]             ; 02088270 081090e5
	add      r2, r2, #1               ; 02088274 012082e2
	ldr      r0, [r1, #8]             ; 02088278 080091e5
	cmp      r2, #3                   ; 0208827C 030052e3
	add      r0, r0, #1               ; 02088280 010080e2
	str      r0, [r1, #8]             ; 02088284 080081e5
	blt      .loc_0208826C            ; 02088288 f7ffffba
.loc_0208828C:
	ldr      r0, [r6, #4]             ; 0208828C 040096e5
	add      r0, r0, #1               ; 02088290 010080e2
	str      r0, [r6, #4]             ; 02088294 040086e5
	b        .loc_0208835C            ; 02088298 2f0000ea
.loc_0208829C:
	mov      r8, #0                   ; 0208829C 0080a0e3
	str      sl, [r6]                 ; 020882A0 00a086e5
	mov      r0, #1                   ; 020882A4 0100a0e3
	str      r0, [r6, #4]             ; 020882A8 040086e5
	cmp      r8, #3                   ; 020882AC 030058e3
	bge      .loc_0208835C            ; 020882B0 290000aa
	mov      fp, r0                   ; 020882B4 00b0a0e1
.loc_020882B8:
	mov      r0, sl                   ; 020882B8 0a00a0e1
	mov      r1, r8                   ; 020882BC 0810a0e1
	bl       Sub_02087E08             ; 020882C0 d0feffeb
	mov      r5, r0                   ; 020882C4 0050a0e1
	cmp      r5, r4                   ; 020882C8 040055e1
	bne      .loc_020882E0            ; 020882CC 0300001a
	mov      r0, r6                   ; 020882D0 0600a0e1
	bl       Sub_02087D0C             ; 020882D4 8cfeffeb
	mov      r0, #0                   ; 020882D8 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020882DC f88fbde8
.loc_020882E0:
	mov      r0, r8                   ; 020882E0 0800a0e1
	mov      r1, r5                   ; 020882E4 0510a0e1
	bl       Memcpy_02087D5C          ; 020882E8 9bfeffeb
	movs     r7, r0                   ; 020882EC 0070b0e1
	bne      .loc_02088304            ; 020882F0 0300001a
	mov      r0, r6                   ; 020882F4 0600a0e1
	bl       Sub_02087D0C             ; 020882F8 83feffeb
	mov      r0, #0                   ; 020882FC 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02088300 f88fbde8
.loc_02088304:
	ldr      r0, [r7]                 ; 02088304 000097e5
	cmp      r0, r4                   ; 02088308 040050e1
	ldrne    r0, [r7, #8]             ; 0208830C 08009715
	addne    r0, r0, #1               ; 02088310 01008012
	strne    r0, [r7, #8]             ; 02088314 08008715
	bne      .loc_02088348            ; 02088318 0a00001a
	str      r8, [r7]                 ; 0208831C 008087e5
	ldr      r0, [pc, #0x3c]          ; 02088320 3c009fe5
	stmib    r7, {r5, fp}             ; 02088324 200887e9
	add      r0, r0, r8, lsl #3       ; 02088328 880180e0
	ldm      r0, {r0, r1}             ; 0208832C 030090e8
	ldr      r2, [r7, #4]             ; 02088330 042097e5
	mov      r3, sb                   ; 02088334 0930a0e1
	bl       Sub_0208A270             ; 02088338 cc0700eb
	str      r0, [r7, #0xc]           ; 0208833C 0c0087e5
	mov      r0, r7                   ; 02088340 0700a0e1
	bl       Sub_02087E44             ; 02088344 befeffeb
.loc_02088348:
	add      r0, r6, r8, lsl #2       ; 02088348 080186e0
	add      r8, r8, #1               ; 0208834C 018088e2
	str      r7, [r0, #8]             ; 02088350 087080e5
	cmp      r8, #3                   ; 02088354 030058e3
	blt      .loc_020882B8            ; 02088358 d6ffffba
.loc_0208835C:
	mov      r0, #1                   ; 0208835C 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02088360 f88fbde8
	.word    0x022307B0          ; 02088364


Sub_02088368::
; Contains a loop
; arm at 0x02088368, 0xE0 bytes
; calls: Memcpy_02087DB8, AllocCountDec, HeapFree, Sub_02087CE4, Sub_02087D0C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02088368 f8432de9
	mov      r7, #0                   ; 0208836C 0070a0e3
	cmp      r0, #0xf1                ; 02088370 f10050e3
	movhs    r0, #0                   ; 02088374 0000a023
	pophs    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02088378 f883bd28
	bl       Memcpy_02087DB8          ; 0208837C 8dfeffeb
	movs     r4, r0                   ; 02088380 0040b0e1
	moveq    r0, r7                   ; 02088384 0700a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02088388 f883bd08
	ldr      r0, [r4, #4]             ; 0208838C 040094e5
	sub      r0, r0, #1               ; 02088390 010040e2
	str      r0, [r4, #4]             ; 02088394 040084e5
	cmp      r0, #0                   ; 02088398 000050e3
	ble      .loc_020883D4            ; 0208839C 0c0000da
	mov      r2, r7                   ; 020883A0 0720a0e1
	cmp      r2, #3                   ; 020883A4 030052e3
	bge      .loc_020883CC            ; 020883A8 070000aa
.loc_020883AC:
	add      r0, r4, r2, lsl #2       ; 020883AC 020184e0
	ldr      r1, [r0, #8]             ; 020883B0 081090e5
	add      r2, r2, #1               ; 020883B4 012082e2
	ldr      r0, [r1, #8]             ; 020883B8 080091e5
	cmp      r2, #3                   ; 020883BC 030052e3
	sub      r0, r0, #1               ; 020883C0 010040e2
	str      r0, [r1, #8]             ; 020883C4 080081e5
	blt      .loc_020883AC            ; 020883C8 f7ffffba
.loc_020883CC:
	mov      r0, #1                   ; 020883CC 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020883D0 f883bde8
.loc_020883D4:
	mov      r5, r7                   ; 020883D4 0750a0e1
	cmp      r5, #3                   ; 020883D8 030055e3
	bge      .loc_02088434            ; 020883DC 140000aa
	ldr      r6, [pc, #0x5c]          ; 020883E0 5c609fe5
.loc_020883E4:
	add      r0, r4, r5, lsl #2       ; 020883E4 050184e0
	ldr      r8, [r0, #8]             ; 020883E8 088090e5
	ldr      r0, [r8, #8]             ; 020883EC 080098e5
	subs     r0, r0, #1               ; 020883F0 010050e2
	str      r0, [r8, #8]             ; 020883F4 080088e5
	bne      .loc_02088420            ; 020883F8 0800001a
	ldr      sb, [r8, #0xc]           ; 020883FC 0c9098e5
	cmp      sb, #0                   ; 02088400 000059e3
	beq      .loc_0208840C            ; 02088404 0000000a
	bl       AllocCountDec            ; 02088408 48c7ffeb
.loc_0208840C:
	ldr      r0, [r6]                 ; 0208840C 000096e5
	mov      r1, sb                   ; 02088410 0910a0e1
	bl       HeapFree                 ; 02088414 b880feeb
	mov      r0, r8                   ; 02088418 0800a0e1
	bl       Sub_02087CE4             ; 0208841C 30feffeb
.loc_02088420:
	add      r0, r4, r5, lsl #2       ; 02088420 050184e0
	add      r5, r5, #1               ; 02088424 015085e2
	str      r7, [r0, #8]             ; 02088428 087080e5
	cmp      r5, #3                   ; 0208842C 030055e3
	blt      .loc_020883E4            ; 02088430 ebffffba
.loc_02088434:
	mov      r0, r4                   ; 02088434 0400a0e1
	bl       Sub_02087D0C             ; 02088438 33feffeb
	mov      r0, #1                   ; 0208843C 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02088440 f883bde8
	.word    0x02173614          ; 02088444


Sub_02088448::
; General logic (not yet identified)
; arm at 0x02088448, 0x1A8 bytes
; calls: Sub_02088E20, SpriteFindLoaded, Sub_020860B4, Sub_0202DD90, Sub_02088AB0, Sub_02088814, Sub_020852AC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 02088448 f0432de9
	sub      sp, sp, #0x34            ; 0208844C 34d04de2
	movs     sb, r0                   ; 02088450 0090b0e1
	mov      r8, r1                   ; 02088454 0180a0e1
	mov      r7, r2                   ; 02088458 0270a0e1
	mov      r6, r3                   ; 0208845C 0360a0e1
	addeq    sp, sp, #0x34            ; 02088460 34d08d02
	moveq    r0, #0x80000000          ; 02088464 0201a003
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02088468 f083bd08
	ldr      r0, [sb, #0x10]          ; 0208846C 100099e5
	bl       Sub_02088E20             ; 02088470 6a0200eb
	movs     r4, r0                   ; 02088474 0040b0e1
	addeq    sp, sp, #0x34            ; 02088478 34d08d02
	moveq    r0, #0x80000000          ; 0208847C 0201a003
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02088480 f083bd08
	ldr      r0, [sb]                 ; 02088484 000099e5
	mov      r5, #0                   ; 02088488 0050a0e3
	tst      r0, #4                   ; 0208848C 040010e3
	ldr      r0, [sb, #4]             ; 02088490 040099e5
	bne      .loc_020884B0            ; 02088494 0500001a
	mov      r1, r5                   ; 02088498 0510a0e1
	mov      r2, r5                   ; 0208849C 0520a0e1
	bl       SpriteFindLoaded         ; 020884A0 1feeffeb
	cmp      r0, #0                   ; 020884A4 000050e3
	ldrne    r5, [r0, #0x14]          ; 020884A8 14509015
	b        .loc_020884B8            ; 020884AC 010000ea
.loc_020884B0:
	bl       Sub_020860B4             ; 020884B0 fff6ffeb
	mov      r5, r0                   ; 020884B4 0050a0e1
.loc_020884B8:
	cmp      r5, #0                   ; 020884B8 000055e3
	addeq    sp, sp, #0x34            ; 020884BC 34d08d02
	moveq    r0, #0x80000000          ; 020884C0 0201a003
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 020884C4 f083bd08
	ldr      r0, [r5, #4]             ; 020884C8 040095e5
	cmp      r0, #3                   ; 020884CC 030050e3
	addne    sp, sp, #0x34            ; 020884D0 34d08d12
	movne    r0, #0x80000000          ; 020884D4 0201a013
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 020884D8 f083bd18
	ldrh     r3, [sb, #0x1c]          ; 020884DC bc31d9e1
	ldrh     r2, [sb, #0x1e]          ; 020884E0 be21d9e1
	ldrh     r0, [sb, #0x22]          ; 020884E4 b202d9e1
	strh     r3, [sp, #8]             ; 020884E8 b830cde1
	ldrh     r1, [sb, #0x20]          ; 020884EC b012d9e1
	strh     r2, [sp, #0xa]           ; 020884F0 ba20cde1
	strh     r0, [sp, #0xe]           ; 020884F4 be00cde1
	tst      r3, #0x2000              ; 020884F8 020a13e3
	moveq    r0, #0                   ; 020884FC 0000a003
	strheq   r0, [sp, #0xa]           ; 02088500 ba00cd01
	ldrh     r0, [sp, #8]             ; 02088504 b800dde1
	strh     r1, [sp, #0xc]           ; 02088508 bc10cde1
	tst      r0, #0x4000              ; 0208850C 010910e3
	moveq    r0, #0                   ; 02088510 0000a003
	strheq   r0, [sp, #0xc]           ; 02088514 bc00cd01
	ldrh     r0, [sp, #8]             ; 02088518 b800dde1
	tst      r0, #0x8000              ; 0208851C 020910e3
	beq      .loc_02088530            ; 02088520 0200000a
	ldrsh    r0, [sp, #0xe]           ; 02088524 fe00dde1
	cmp      r0, #0                   ; 02088528 000050e3
	bge      .loc_02088538            ; 0208852C 010000aa
.loc_02088530:
	mov      r0, #0                   ; 02088530 0000a0e3
	strh     r0, [sp, #0xe]           ; 02088534 be00cde1
.loc_02088538:
	ldr      r3, [sb, #8]             ; 02088538 083099e5
	ldr      r2, [sb, #0xc]           ; 0208853C 0c2099e5
	ldr      r1, [sb, #0x14]          ; 02088540 141099e5
	ldr      r0, [sb, #0x18]          ; 02088544 180099e5
	str      r4, [sp, #0x10]          ; 02088548 10408de5
	strb     r0, [sp, #0x19]          ; 0208854C 1900cde5
	strh     r3, [sp, #0x14]          ; 02088550 b431cde1
	strh     r2, [sp, #0x16]          ; 02088554 b621cde1
	strb     r1, [sp, #0x18]          ; 02088558 1810cde5
	mov      r0, #4                   ; 0208855C 0400a0e3
	str      r0, [sp]                 ; 02088560 00008de5
	ldrh     r2, [sp, #0x14]          ; 02088564 b421dde1
	ldrh     r3, [sp, #0x16]          ; 02088568 b631dde1
	ldr      r1, [r5, #0x14]          ; 0208856C 141095e5
	add      r0, sp, #0x1c            ; 02088570 1c008de2
	bl       Sub_0202DD90             ; 02088574 0596feeb
	ldr      r0, [sb]                 ; 02088578 000099e5
	tst      r0, #1                   ; 0208857C 010010e3
	beq      .loc_0208858C            ; 02088580 0100000a
	add      r0, sp, #8               ; 02088584 08008de2
	bl       Sub_02088AB0             ; 02088588 480100eb
.loc_0208858C:
	ldr      r4, [sp, #0x54]          ; 0208858C 54409de5
	cmp      r4, #0                   ; 02088590 000054e3
	beq      .loc_020885CC            ; 02088594 0c00000a
	ldr      r0, [sb]                 ; 02088598 000099e5
	tst      r0, #2                   ; 0208859C 020010e3
	bne      .loc_020885CC            ; 020885A0 0900001a
	ldr      r1, [sp, #0x50]          ; 020885A4 50109de5
	add      r0, sp, #8               ; 020885A8 08008de2
	str      r1, [sp]                 ; 020885AC 00108de5
	mov      r1, r8                   ; 020885B0 0810a0e1
	mov      r2, r7                   ; 020885B4 0720a0e1
	mov      r3, r6                   ; 020885B8 0630a0e1
	str      r4, [sp, #4]             ; 020885BC 04408de5
	bl       Sub_02088814             ; 020885C0 930000eb
	mov      r4, r0                   ; 020885C4 0040a0e1
	b        .loc_020885D0            ; 020885C8 000000ea
.loc_020885CC:
	mov      r4, #0x40000000          ; 020885CC 0141a0e3
.loc_020885D0:
	ldr      r0, [sb]                 ; 020885D0 000099e5
	tst      r0, #4                   ; 020885D4 040010e3
	beq      .loc_020885E4            ; 020885D8 0100000a
	ldr      r0, [sb, #4]             ; 020885DC 040099e5
	bl       Sub_020852AC             ; 020885E0 31f3ffeb
.loc_020885E4:
	mov      r0, r4                   ; 020885E4 0400a0e1
	add      sp, sp, #0x34            ; 020885E8 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 020885EC f083bde8


Sub_020885F0::
; Contains a loop
; arm at 0x020885F0, 0x100 bytes
; calls: TextNextChar, Sub_02088ACC, Sub_0202CD3C, Strlen_0202CD84
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020885F0 f84f2de9
	sub      sp, sp, #0x18            ; 020885F4 18d04de2
	mov      r5, r0                   ; 020885F8 0050a0e1
	add      r6, sp, #4               ; 020885FC 04608de2
	mov      r8, #0                   ; 02088600 0080a0e3
	add      r0, sp, #0               ; 02088604 00008de2
	mov      r4, r1                   ; 02088608 0140a0e1
	str      r8, [r6]                 ; 0208860C 008086e5
	str      r8, [r6, #4]             ; 02088610 048086e5
	str      r8, [r6, #8]             ; 02088614 088086e5
	str      r8, [r6, #0xc]           ; 02088618 0c8086e5
	str      r8, [r6, #0x10]          ; 0208861C 108086e5
	str      r2, [sp]                 ; 02088620 00208de5
	bl       TextNextChar             ; 02088624 0199feeb
	mov      r7, r0                   ; 02088628 0070a0e1
	ldr      fp, [pc, #0xb8]          ; 0208862C b8b09fe5
	b        .loc_020886BC            ; 02088630 210000ea
.loc_02088634:
	mov      r0, r6                   ; 02088634 0600a0e1
	mov      r1, r7                   ; 02088638 0710a0e1
	bl       Sub_02088ACC             ; 0208863C 220100eb
	cmp      r0, #0                   ; 02088640 000050e3
	beq      .loc_020886B0            ; 02088644 1900000a
	mov      r1, r7                   ; 02088648 0710a0e1
	mov      r0, r5                   ; 0208864C 0500a0e1
	mov      r7, #0                   ; 02088650 0070a0e3
	bl       Sub_0202CD3C             ; 02088654 b891feeb
	mov      r1, r0                   ; 02088658 0010a0e1
	cmp      r1, fp                   ; 0208865C 0b0051e1
	ldreq    r0, [r5]                 ; 02088660 00009505
	ldrheq   r1, [r0, #2]             ; 02088664 b210d001
	mov      r0, r5                   ; 02088668 0500a0e1
	bl       Strlen_0202CD84          ; 0208866C c491feeb
	mov      r1, #0                   ; 02088670 0010a0e3
	ldrsb    sb, [r0, #2]             ; 02088674 d290d0e1
	tst      r1, #0x8000              ; 02088678 020911e3
	ldrshne  r1, [r4, #6]             ; 0208867C f610d411
	mov      sl, sb                   ; 02088680 09a0a0e1
	moveq    r1, #0                   ; 02088684 0010a003
	cmp      r1, #0                   ; 02088688 000051e3
	movle    r1, sb                   ; 0208868C 0910a0d1
	sub      r0, r1, sb               ; 02088690 090041e0
	cmp      r0, #0                   ; 02088694 000050e3
	movgt    r7, r0                   ; 02088698 0070a0c1
	movle    sb, r1                   ; 0208869C 0190a0d1
	add      r1, sb, r7               ; 020886A0 071089e0
	ldrh     r0, [r4, #2]             ; 020886A4 b200d4e1
	add      r1, r8, r1               ; 020886A8 011088e0
	add      r8, r1, r0               ; 020886AC 008081e0
.loc_020886B0:
	add      r0, sp, #0               ; 020886B0 00008de2
	bl       TextNextChar             ; 020886B4 dd98feeb
	mov      r7, r0                   ; 020886B8 0070a0e1
.loc_020886BC:
	cmp      r7, #0                   ; 020886BC 000057e3
	beq      .loc_020886CC            ; 020886C0 0100000a
	cmp      r7, #0xa                 ; 020886C4 0a0057e3
	bne      .loc_02088634            ; 020886C8 d9ffff1a
.loc_020886CC:
	ldrh     r0, [r4]                 ; 020886CC b000d4e1
	tst      r0, #0x8000              ; 020886D0 020910e3
	cmpne    sb, sl                   ; 020886D4 0a005911
	sublt    r0, sl, sb               ; 020886D8 09004ab0
	addlt    r8, r8, r0               ; 020886DC 008088b0
	mov      r0, r8                   ; 020886E0 0800a0e1
	add      sp, sp, #0x18            ; 020886E4 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020886E8 f88fbde8
	.word    0x0000FFFF          ; 020886EC


Sub_020886F0::
; Contains a loop
; arm at 0x020886F0, 0xBC bytes
; calls: Sub_020885F0, TextNextChar
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020886F0 f8432de9
	movs     sb, r0                   ; 020886F4 0090b0e1
	mov      r8, r1                   ; 020886F8 0180a0e1
	cmpne    r8, #0                   ; 020886FC 00005813
	cmpne    r2, #0                   ; 02088700 00005213
	mov      r7, r3                   ; 02088704 0370a0e1
	moveq    r0, #0                   ; 02088708 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208870C f883bd08
	str      r2, [sp]                 ; 02088710 00208de5
	bl       Sub_020885F0             ; 02088714 b5ffffeb
	ldr      r1, [sb]                 ; 02088718 001099e5
	add      r4, sp, #0               ; 0208871C 00408de2
	mov      r5, r0                   ; 02088720 0050a0e1
	mov      r0, r4                   ; 02088724 0400a0e1
	ldrsb    r6, [r1, #1]             ; 02088728 d160d1e1
	bl       TextNextChar             ; 0208872C bf98feeb
	b        .loc_02088788            ; 02088730 140000ea
.loc_02088734:
	mov      r0, r4                   ; 02088734 0400a0e1
	bl       TextNextChar             ; 02088738 bc98feeb
.loc_0208873C:
	cmp      r0, #0                   ; 0208873C 000050e3
	beq      .loc_0208874C            ; 02088740 0100000a
	cmp      r0, #0xa                 ; 02088744 0a0050e3
	bne      .loc_02088734            ; 02088748 f9ffff1a
.loc_0208874C:
	cmp      r0, #0xa                 ; 0208874C 0a0050e3
	bne      .loc_02088788            ; 02088750 0c00001a
	ldr      r2, [sp]                 ; 02088754 00209de5
	mov      r0, sb                   ; 02088758 0900a0e1
	mov      r1, r8                   ; 0208875C 0810a0e1
	bl       Sub_020885F0             ; 02088760 a2ffffeb
	cmp      r0, r5                   ; 02088764 050050e1
	movgt    r5, r0                   ; 02088768 0050a0c1
	mov      r0, r4                   ; 0208876C 0400a0e1
	bl       TextNextChar             ; 02088770 ae98feeb
	ldr      r2, [sb]                 ; 02088774 002099e5
	ldrh     r1, [r8, #4]             ; 02088778 b410d8e1
	ldrsb    r2, [r2, #1]             ; 0208877C d120d2e1
	add      r2, r6, r2               ; 02088780 022086e0
	add      r6, r2, r1               ; 02088784 016082e0
.loc_02088788:
	cmp      r0, #0                   ; 02088788 000050e3
	bne      .loc_0208873C            ; 0208878C eaffff1a
	ldr      r0, [sp, #0x20]          ; 02088790 20009de5
	cmp      r7, #0                   ; 02088794 000057e3
	strne    r5, [r7]                 ; 02088798 00508715
	cmp      r0, #0                   ; 0208879C 000050e3
	strne    r6, [r0]                 ; 020887A0 00608015
	mov      r0, #1                   ; 020887A4 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020887A8 f883bde8


Sub_020887AC::
; Contains a loop
; arm at 0x020887AC, 0x68 bytes
; calls: TextNextChar, Sub_02088ACC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020887AC 70402de9
	sub      sp, sp, #0x18            ; 020887B0 18d04de2
	add      r4, sp, #0               ; 020887B4 00408de2
	str      r0, [sp]                 ; 020887B8 00008de5
	add      r5, sp, #4               ; 020887BC 04508de2
	mov      r6, #0                   ; 020887C0 0060a0e3
	mov      r0, r4                   ; 020887C4 0400a0e1
	str      r6, [r5]                 ; 020887C8 006085e5
	str      r6, [r5, #4]             ; 020887CC 046085e5
	str      r6, [r5, #8]             ; 020887D0 086085e5
	str      r6, [r5, #0xc]           ; 020887D4 0c6085e5
	str      r6, [r5, #0x10]          ; 020887D8 106085e5
	bl       TextNextChar             ; 020887DC 9398feeb
	movs     r1, r0                   ; 020887E0 0010b0e1
	beq      .loc_02088808            ; 020887E4 0700000a
.loc_020887E8:
	mov      r0, r5                   ; 020887E8 0500a0e1
	bl       Sub_02088ACC             ; 020887EC b60000eb
	cmp      r0, #0                   ; 020887F0 000050e3
	mov      r0, r4                   ; 020887F4 0400a0e1
	addne    r6, r6, #1               ; 020887F8 01608612
	bl       TextNextChar             ; 020887FC 8b98feeb
	movs     r1, r0                   ; 02088800 0010b0e1
	bne      .loc_020887E8            ; 02088804 f7ffff1a
.loc_02088808:
	mov      r0, r6                   ; 02088808 0600a0e1
	add      sp, sp, #0x18            ; 0208880C 18d08de2
	pop      {r4, r5, r6, pc}         ; 02088810 7080bde8


Sub_02088814::
; Contains a loop
; arm at 0x02088814, 0x29C bytes
; calls: Sub_020887AC, Sub_020885F0, TextNextChar, Sub_020886F0, Sub_02088ACC, Sub_0202CD3C, Strlen_0202CD84, Sub_0202DC40
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02088814 f84f2de9
	sub      sp, sp, #0x38            ; 02088818 38d04de2
	str      r1, [sp, #8]             ; 0208881C 08108de5
	mov      sb, r1                   ; 02088820 0190a0e1
	ldr      r1, [sp, #0x60]          ; 02088824 60109de5
	mov      r6, r0                   ; 02088828 0060a0e1
	ldr      r0, [sp, #0x64]          ; 0208882C 64009de5
	str      r1, [sp, #0x60]          ; 02088830 60108de5
	mov      r5, r2                   ; 02088834 0250a0e1
	str      r3, [sp, #0xc]           ; 02088838 0c308de5
	str      r0, [sp, #0x20]          ; 0208883C 20008de5
	mov      sl, #0                   ; 02088840 00a0a0e3
	bl       Sub_020887AC             ; 02088844 d8ffffeb
	ldrb     r2, [r6, #0x10]          ; 02088848 1020d6e5
	ldr      r1, [r6, #8]             ; 0208884C 081096e5
	str      r0, [sp, #0x10]          ; 02088850 10008de5
	ldr      r0, [sp, #0x60]          ; 02088854 60009de5
	str      r1, [sp, #0x30]          ; 02088858 30108de5
	cmp      r0, #0                   ; 0208885C 000050e3
	suble    r0, sl, #1               ; 02088860 01004ad2
	strle    r0, [sp, #0x60]          ; 02088864 60008dd5
	str      r1, [sp, #0x34]          ; 02088868 34108de5
	strb     r2, [sp, #0x2c]          ; 0208886C 2c20cde5
	strb     r2, [sp, #0x2d]          ; 02088870 2d20cde5
	ldr      r0, [sp, #0x30]          ; 02088874 30009de5
	ldr      r2, [sp, #0x20]          ; 02088878 20209de5
	mov      r1, r6                   ; 0208887C 0610a0e1
	mov      fp, sl                   ; 02088880 0ab0a0e1
	str      sl, [sp, #0x24]          ; 02088884 24a08de5
	str      sl, [sp, #0x28]          ; 02088888 28a08de5
	bl       Sub_020885F0             ; 0208888C 57ffffeb
	str      r0, [sp, #0x14]          ; 02088890 14008de5
	add      r0, sp, #0x20            ; 02088894 20008de2
	bl       TextNextChar             ; 02088898 6498feeb
	ldrh     r1, [r6]                 ; 0208889C b010d6e1
	mov      r4, r0                   ; 020888A0 0040a0e1
	tst      r1, #0xc                 ; 020888A4 0c0011e3
	beq      .loc_02088908            ; 020888A8 1600000a
	add      r1, sp, #0x1c            ; 020888AC 1c108de2
	str      r1, [sp]                 ; 020888B0 00108de5
	ldr      r0, [r6, #8]             ; 020888B4 080096e5
	ldr      r2, [sp, #0x64]          ; 020888B8 64209de5
	mov      r1, r6                   ; 020888BC 0610a0e1
	mov      r3, #0                   ; 020888C0 0030a0e3
	bl       Sub_020886F0             ; 020888C4 89ffffeb
	cmp      r0, #0                   ; 020888C8 000050e3
	beq      .loc_02088908            ; 020888CC 0d00000a
	ldrh     r2, [r6]                 ; 020888D0 b020d6e1
	tst      r2, #4                   ; 020888D4 040012e3
	ldrhne   r1, [r6, #0xe]           ; 020888D8 be10d611
	ldrne    r0, [sp, #0x1c]          ; 020888DC 1c009d15
	rsbne    r5, r0, r1, lsl #3       ; 020888E0 81516010
	tst      r2, #8                   ; 020888E4 080012e3
	beq      .loc_02088908            ; 020888E8 0600000a
	ldrh     r1, [r6, #0xe]           ; 020888EC be10d6e1
	ldr      r0, [sp, #0x1c]          ; 020888F0 1c009de5
	lsl      r2, r1, #3               ; 020888F4 8121a0e1
	add      r1, r0, r0, lsr #31      ; 020888F8 a01f80e0
	add      r0, r2, r2, lsr #31      ; 020888FC a20f82e0
	asr      r1, r1, #1               ; 02088900 c110a0e1
	rsb      r5, r1, r0, asr #1       ; 02088904 c05061e0
.loc_02088908:
	cmp      r4, #0                   ; 02088908 000054e3
	beq      .loc_02088A94            ; 0208890C 6000000a
.loc_02088910:
	cmp      r4, #0xa                 ; 02088910 0a0054e3
	bne      .loc_02088948            ; 02088914 0b00001a
	ldr      r0, [sp, #0x30]          ; 02088918 30009de5
	ldrh     r3, [r6, #4]             ; 0208891C b430d6e1
	ldr      r2, [r0]                 ; 02088920 002090e5
	mov      r1, r6                   ; 02088924 0610a0e1
	ldrsb    r4, [r2, #1]             ; 02088928 d140d2e1
	ldr      r2, [sp, #0x20]          ; 0208892C 20209de5
	ldr      sb, [sp, #8]             ; 02088930 08909de5
	add      r4, r5, r4               ; 02088934 044085e0
	add      r5, r4, r3               ; 02088938 035084e0
	bl       Sub_020885F0             ; 0208893C 2bffffeb
	str      r0, [sp, #0x14]          ; 02088940 14008de5
	b        .loc_02088A6C            ; 02088944 480000ea
.loc_02088948:
	add      r0, sp, #0x24            ; 02088948 24008de2
	mov      r1, r4                   ; 0208894C 0410a0e1
	bl       Sub_02088ACC             ; 02088950 5d0000eb
	cmp      r0, #0                   ; 02088954 000050e3
	beq      .loc_02088A6C            ; 02088958 4300000a
	ldr      r0, [sp, #8]             ; 0208895C 08009de5
	cmp      sb, r0                   ; 02088960 000059e1
	bne      .loc_020889A0            ; 02088964 0d00001a
	ldrh     r3, [r6]                 ; 02088968 b030d6e1
	tst      r3, #2                   ; 0208896C 020013e3
	beq      .loc_02088990            ; 02088970 0600000a
	ldr      r0, [sp, #0x14]          ; 02088974 14009de5
	ldrh     r2, [r6, #0xc]           ; 02088978 bc20d6e1
	add      r0, r0, r0, lsr #31      ; 0208897C a00f80e0
	asr      r1, r0, #1               ; 02088980 c010a0e1
	lsl      r0, r2, #3               ; 02088984 8201a0e1
	add      r0, r0, r0, lsr #31      ; 02088988 a00f80e0
	rsb      sb, r1, r0, asr #1       ; 0208898C c09061e0
.loc_02088990:
	tst      r3, #1                   ; 02088990 010013e3
	ldrhne   r1, [r6, #0xc]           ; 02088994 bc10d611
	ldrne    r0, [sp, #0x14]          ; 02088998 14009d15
	rsbne    sb, r0, r1, lsl #3       ; 0208899C 81916010
.loc_020889A0:
	ldr      r7, [sp, #0x30]          ; 020889A0 30709de5
	mov      r0, #0                   ; 020889A4 0000a0e3
	str      r0, [sp, #0x18]          ; 020889A8 18008de5
	mov      r8, r0                   ; 020889AC 0080a0e1
	mov      r1, r4                   ; 020889B0 0410a0e1
	mov      r0, r7                   ; 020889B4 0700a0e1
	bl       Sub_0202CD3C             ; 020889B8 df90feeb
	mov      r1, r0                   ; 020889BC 0010a0e1
	ldr      r0, [pc, #0xe4]          ; 020889C0 e4009fe5
	cmp      r1, r0                   ; 020889C4 000051e1
	ldreq    r0, [r7]                 ; 020889C8 00009705
	ldrheq   r1, [r0, #2]             ; 020889CC b210d001
	mov      r0, r7                   ; 020889D0 0700a0e1
	bl       Strlen_0202CD84          ; 020889D4 ea90feeb
	ldrsb    r7, [r0, #2]             ; 020889D8 d270d0e1
	ldrh     r0, [r6]                 ; 020889DC b000d6e1
	tst      r0, #0x800               ; 020889E0 020b10e3
	ldrshne  r0, [r6, #6]             ; 020889E4 f600d611
	moveq    r0, #0                   ; 020889E8 0000a003
	cmp      r0, #0                   ; 020889EC 000050e3
	movle    r0, r7                   ; 020889F0 0700a0d1
	sub      r1, r0, r7               ; 020889F4 071040e0
	cmp      r1, #0                   ; 020889F8 000051e3
	ble      .loc_02088A20            ; 020889FC 070000da
	tst      r1, #1                   ; 02088A00 010011e3
	addne    r0, r1, #1               ; 02088A04 01008112
	addne    r0, r0, r0, lsr #31      ; 02088A08 a00f8010
	addeq    r0, r1, r1, lsr #31      ; 02088A0C a10f8100
	asr      r8, r0, #1               ; 02088A10 c080a0e1
	sub      r0, r1, r0, asr #1       ; 02088A14 c00041e0
	str      r0, [sp, #0x18]          ; 02088A18 18008de5
	b        .loc_02088A24            ; 02088A1C 000000ea
.loc_02088A20:
	mov      r7, r0                   ; 02088A20 0070a0e1
.loc_02088A24:
	ldr      r0, [sp, #0xc]           ; 02088A24 0c009de5
	add      sb, sb, r8               ; 02088A28 089089e0
	cmp      sl, r0                   ; 02088A2C 00005ae1
	blo      .loc_02088A54            ; 02088A30 0700003a
	ldrb     r1, [sp, #0x2c]          ; 02088A34 2c10dde5
	add      r0, r6, #0x14            ; 02088A38 140086e2
	mov      r2, sb                   ; 02088A3C 0920a0e1
	stm      sp, {r1, r4}             ; 02088A40 12008de8
	ldr      r1, [sp, #0x30]          ; 02088A44 30109de5
	mov      r3, r5                   ; 02088A48 0530a0e1
	bl       Sub_0202DC40             ; 02088A4C 7b94feeb
	add      fp, fp, #1               ; 02088A50 01b08be2
.loc_02088A54:
	ldr      r0, [sp, #0x18]          ; 02088A54 18009de5
	add      sl, sl, #1               ; 02088A58 01a08ae2
	add      r0, r7, r0               ; 02088A5C 000087e0
	add      r1, sb, r0               ; 02088A60 001089e0
	ldrh     r0, [r6, #2]             ; 02088A64 b200d6e1
	add      sb, r1, r0               ; 02088A68 009081e0
.loc_02088A6C:
	add      r0, sp, #0x20            ; 02088A6C 20008de2
	bl       TextNextChar             ; 02088A70 ee97feeb
	mov      r4, r0                   ; 02088A74 0040a0e1
	ldr      r0, [sp, #0x60]          ; 02088A78 60009de5
	cmp      r0, #0                   ; 02088A7C 000050e3
	ble      .loc_02088A8C            ; 02088A80 010000da
	cmp      fp, r0                   ; 02088A84 00005be1
	movhs    r4, #0                   ; 02088A88 0040a023
.loc_02088A8C:
	cmp      r4, #0                   ; 02088A8C 000054e3
	bne      .loc_02088910            ; 02088A90 9effff1a
.loc_02088A94:
	ldr      r0, [sp, #0x10]          ; 02088A94 10009de5
	cmp      sl, r0                   ; 02088A98 00005ae1
	orreq    sl, sl, #0x40000000      ; 02088A9C 01a18a03
	mov      r0, sl                   ; 02088AA0 0a00a0e1
	add      sp, sp, #0x38            ; 02088AA4 38d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02088AA8 f88fbde8
	.word    0x0000FFFF          ; 02088AAC


Sub_02088AB0::
; Leaf function (calls nothing)
; arm at 0x02088AB0, 0x1C bytes
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 02088AB0 08402de9
	ldr      r2, [r0, #0x28]          ; 02088AB4 282090e5
	ldrb     r1, [r0, #0x11]          ; 02088AB8 1110d0e5
	ldr      r2, [r2, #4]             ; 02088ABC 042092e5
	add      r0, r0, #0x14            ; 02088AC0 140080e2
	blx      r2                       ; 02088AC4 32ff2fe1
	pop      {r3, pc}                 ; 02088AC8 0880bde8


Sub_02088ACC::
; General logic (not yet identified)
; arm at 0x02088ACC, 0x14C bytes
; calls: Sub_02088E20
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02088ACC 70402de9
	mov      r6, r0                   ; 02088AD0 0060a0e1
	ldr      r0, [r6]                 ; 02088AD4 000096e5
	mov      r4, #0                   ; 02088AD8 0040a0e3
	cmp      r0, #0                   ; 02088ADC 000050e3
	mov      r5, #1                   ; 02088AE0 0150a0e3
	beq      .loc_02088AFC            ; 02088AE4 0400000a
	cmp      r0, #1                   ; 02088AE8 010050e3
	beq      .loc_02088B1C            ; 02088AEC 0a00000a
	cmp      r0, #2                   ; 02088AF0 020050e3
	beq      .loc_02088B5C            ; 02088AF4 1800000a
	b        .loc_02088C10            ; 02088AF8 440000ea
.loc_02088AFC:
	cmp      r1, #0xa                 ; 02088AFC 0a0051e3
	cmpne    r1, #0                   ; 02088B00 00005113
	moveq    r5, #0                   ; 02088B04 0050a003
	beq      .loc_02088C10            ; 02088B08 4000000a
	cmp      r1, #0x7e                ; 02088B0C 7e0051e3
	streq    r5, [r6]                 ; 02088B10 00508605
	moveq    r5, r4                   ; 02088B14 0450a001
	b        .loc_02088C10            ; 02088B18 3c0000ea
.loc_02088B1C:
	cmp      r1, #0x63                ; 02088B1C 630051e3
	cmpne    r1, #0x43                ; 02088B20 43005113
	moveq    r1, #1                   ; 02088B24 0110a003
	moveq    r0, #2                   ; 02088B28 0200a003
	stmeq    r6, {r0, r1}             ; 02088B2C 03008608
	moveq    r5, #0                   ; 02088B30 0050a003
	beq      .loc_02088C10            ; 02088B34 3500000a
	cmp      r1, #0x66                ; 02088B38 660051e3
	cmpne    r1, #0x46                ; 02088B3C 46005113
	moveq    r0, #2                   ; 02088B40 0200a003
	streq    r0, [r6, #4]             ; 02088B44 04008605
	streq    r0, [r6]                 ; 02088B48 00008605
	moveq    r5, #0                   ; 02088B4C 0050a003
	strne    r4, [r6, #4]             ; 02088B50 04408615
	strne    r4, [r6]                 ; 02088B54 00408615
	b        .loc_02088C10            ; 02088B58 2c0000ea
.loc_02088B5C:
	cmp      r1, #0x30                ; 02088B5C 300051e3
	sub      r0, r5, #3               ; 02088B60 030045e2
	blo      .loc_02088B70            ; 02088B64 0100003a
	cmp      r1, #0x39                ; 02088B68 390051e3
	subls    r0, r1, #0x30            ; 02088B6C 30004192
.loc_02088B70:
	cmp      r1, #0x61                ; 02088B70 610051e3
	blo      .loc_02088B80            ; 02088B74 0100003a
	cmp      r1, #0x66                ; 02088B78 660051e3
	subls    r0, r1, #0x57            ; 02088B7C 57004192
.loc_02088B80:
	cmp      r1, #0x41                ; 02088B80 410051e3
	blo      .loc_02088B90            ; 02088B84 0100003a
	cmp      r1, #0x46                ; 02088B88 460051e3
	subls    r0, r1, #0x37            ; 02088B8C 37004192
.loc_02088B90:
	cmp      r1, #0x2d                ; 02088B90 2d0051e3
	mvneq    r0, #0                   ; 02088B94 0000e003
	cmp      r0, #0                   ; 02088B98 000050e3
	blt      .loc_02088BDC            ; 02088B9C 0e0000ba
	ldr      r1, [r6, #4]             ; 02088BA0 041096e5
	mov      r5, #0                   ; 02088BA4 0050a0e3
	cmp      r1, #1                   ; 02088BA8 010051e3
	ldrbeq   r1, [r6, #8]             ; 02088BAC 0810d605
	strbeq   r1, [r6, #9]             ; 02088BB0 0910c605
	ldr      r1, [r6, #4]             ; 02088BB4 041096e5
	strbeq   r0, [r6, #8]             ; 02088BB8 0800c605
	cmp      r1, #2                   ; 02088BBC 020051e3
	bne      .loc_02088C08            ; 02088BC0 1000001a
	bl       Sub_02088E20             ; 02088BC4 950000eb
	cmp      r0, #0                   ; 02088BC8 000050e3
	ldrne    r1, [r6, #0xc]           ; 02088BCC 0c109615
	strne    r1, [r6, #0x10]          ; 02088BD0 10108615
	strne    r0, [r6, #0xc]           ; 02088BD4 0c008615
	b        .loc_02088C08            ; 02088BD8 0a0000ea
.loc_02088BDC:
	cmn      r0, #1                   ; 02088BDC 010070e3
	bne      .loc_02088C08            ; 02088BE0 0800001a
	ldr      r0, [r6, #4]             ; 02088BE4 040096e5
	mov      r5, #0                   ; 02088BE8 0050a0e3
	cmp      r0, #1                   ; 02088BEC 010050e3
	ldrbeq   r0, [r6, #9]             ; 02088BF0 0900d605
	strbeq   r0, [r6, #8]             ; 02088BF4 0800c605
	ldr      r0, [r6, #4]             ; 02088BF8 040096e5
	cmp      r0, #2                   ; 02088BFC 020050e3
	ldreq    r0, [r6, #0x10]          ; 02088C00 10009605
	streq    r0, [r6, #0xc]           ; 02088C04 0c008605
.loc_02088C08:
	str      r4, [r6, #4]             ; 02088C08 044086e5
	str      r4, [r6]                 ; 02088C0C 004086e5
.loc_02088C10:
	mov      r0, r5                   ; 02088C10 0500a0e1
	pop      {r4, r5, r6, pc}         ; 02088C14 7080bde8


ResourceFindSlot::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02088C18, 0x3C bytes, class: memcpy
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 02088C18 08402de9
	ldr      ip, [pc, #0x2c]          ; 02088C1C 2cc09fe5
	mov      lr, #0                   ; 02088C20 00e0a0e3
	mov      r1, #0x14                ; 02088C24 1410a0e3
.loc_02088C28:
	mul      r3, lr, r1               ; 02088C28 9e0103e0
	ldr      r2, [ip, r3]             ; 02088C2C 03209ce7
	cmp      r0, r2                   ; 02088C30 020050e1
	addeq    r0, ip, r3               ; 02088C34 03008c00
	popeq    {r3, pc}                 ; 02088C38 0880bd08
	add      lr, lr, #1               ; 02088C3C 01e08ee2
	cmp      lr, #8                   ; 02088C40 08005ee3
	blt      .loc_02088C28            ; 02088C44 f7ffffba
	mov      r0, #0                   ; 02088C48 0000a0e3
	pop      {r3, pc}                 ; 02088C4C 0880bde8
	.word    0x02231094          ; 02088C50


ResourceAllocSlot::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02088C54, 0x40 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02088C54 08402de9
	ldr      ip, [pc, #0x30]          ; 02088C58 30c09fe5
	mov      lr, #0                   ; 02088C5C 00e0a0e3
	mov      r0, #0x14                ; 02088C60 1400a0e3
	mvn      r1, #0                   ; 02088C64 0010e0e3
.loc_02088C68:
	mul      r3, lr, r0               ; 02088C68 9e0003e0
	ldr      r2, [ip, r3]             ; 02088C6C 03209ce7
	cmp      r2, r1                   ; 02088C70 010052e1
	addeq    r0, ip, r3               ; 02088C74 03008c00
	popeq    {r3, pc}                 ; 02088C78 0880bd08
	add      lr, lr, #1               ; 02088C7C 01e08ee2
	cmp      lr, #8                   ; 02088C80 08005ee3
	blt      .loc_02088C68            ; 02088C84 f7ffffba
	mov      r0, #0                   ; 02088C88 0000a0e3
	pop      {r3, pc}                 ; 02088C8C 0880bde8
	.word    0x02231094          ; 02088C90


ResourceSub_02088C94::
; General logic (not yet identified)
; arm at 0x02088C94, 0x24 bytes
; calls: MiCpuFill8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02088C94 38402de9
	mov      r4, #0x14                ; 02088C98 1440a0e3
	mov      r2, r4                   ; 02088C9C 0420a0e1
	mov      r1, #0                   ; 02088CA0 0010a0e3
	mov      r5, r0                   ; 02088CA4 0050a0e1
	bl       MiCpuFill8               ; 02088CA8 b6fcfdeb
	sub      r0, r4, #0x15            ; 02088CAC 150044e2
	str      r0, [r5]                 ; 02088CB0 000085e5
	pop      {r3, r4, r5, pc}         ; 02088CB4 3880bde8


Sub_02088CB8::
; References strings: "/FONT_NFTR.PAK"
; Uses multiply instructions
; Contains a loop
; arm at 0x02088CB8, 0x74 bytes
; calls: FsLookupPath, MiCpuFill8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02088CB8 38402de9
	ldr      r0, [pc, #0x58]          ; 02088CBC 58009fe5
	ldr      r0, [r0]                 ; 02088CC0 000090e5
	cmp      r0, #0                   ; 02088CC4 000050e3
	popne    {r3, r4, r5, pc}         ; 02088CC8 3880bd18
	; string "/FONT_NFTR.PAK"
	ldr      r0, [pc, #0x4c]          ; 02088CCC 4c009fe5
	ldr      r1, [pc, #0x4c]          ; 02088CD0 4c109fe5
	bl       FsLookupPath             ; 02088CD4 130500eb
	ldr      r4, [pc, #0x48]          ; 02088CD8 48409fe5
	mov      r5, #0                   ; 02088CDC 0050a0e3
	mov      r0, r4                   ; 02088CE0 0400a0e1
	mov      r1, r5                   ; 02088CE4 0510a0e1
	mov      r2, #0xa0                ; 02088CE8 a020a0e3
	bl       MiCpuFill8               ; 02088CEC a5fcfdeb
	mvn      r2, #0                   ; 02088CF0 0020e0e3
	mov      r0, #0x14                ; 02088CF4 1400a0e3
.loc_02088CF8:
	mul      r1, r5, r0               ; 02088CF8 950001e0
	add      r5, r5, #1               ; 02088CFC 015085e2
	str      r2, [r4, r1]             ; 02088D00 012084e7
	cmp      r5, #8                   ; 02088D04 080055e3
	blt      .loc_02088CF8            ; 02088D08 faffffba
	ldr      r0, [pc, #8]             ; 02088D0C 08009fe5
	mov      r1, #1                   ; 02088D10 0110a0e3
	str      r1, [r0]                 ; 02088D14 001080e5
	pop      {r3, r4, r5, pc}         ; 02088D18 3880bde8
	.word    0x02231088          ; 02088D1C
	; ptr to string "/FONT_NFTR.PAK"
	.word    0x02152770          ; 02088D20
	.word    0x0223108C          ; 02088D24
	.word    0x02231094          ; 02088D28


ResourceRefAcquire::
; General logic (not yet identified)
; arm at 0x02088D2C, 0x78 bytes, class: cache_mpu
; calls: ResourceFindSlot, ResourceAllocSlot, Sub_0208A23C, ResourceSub_0202CCE8
; called from 72 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02088D2C 38402de9
	movs     r5, r0                   ; 02088D30 0050b0e1
	bmi      .loc_02088D40            ; 02088D34 0100004a
	cmp      r5, #8                   ; 02088D38 080055e3
	blt      .loc_02088D48            ; 02088D3C 010000ba
.loc_02088D40:
	mov      r0, #0                   ; 02088D40 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02088D44 3880bde8
.loc_02088D48:
	bl       ResourceFindSlot         ; 02088D48 b2ffffeb
	movs     r4, r0                   ; 02088D4C 0040b0e1
	bne      .loc_02088D8C            ; 02088D50 0d00001a
	bl       ResourceAllocSlot        ; 02088D54 beffffeb
	movs     r4, r0                   ; 02088D58 0040b0e1
	mov      r0, #0                   ; 02088D5C 0000a0e3
	popeq    {r3, r4, r5, pc}         ; 02088D60 3880bd08
	str      r5, [r4]                 ; 02088D64 005084e5
	str      r0, [r4, #4]             ; 02088D68 040084e5
	ldr      r0, [pc, #0x2c]          ; 02088D6C 2c009fe5
	ldr      r2, [r4]                 ; 02088D70 002094e5
	ldm      r0, {r0, r1}             ; 02088D74 030090e8
	bl       Sub_0208A23C             ; 02088D78 2f0500eb
	mov      r1, r0                   ; 02088D7C 0010a0e1
	add      r0, r4, #0xc             ; 02088D80 0c0084e2
	str      r1, [r4, #8]             ; 02088D84 081084e5
	bl       ResourceSub_0202CCE8     ; 02088D88 d68ffeeb
.loc_02088D8C:
	ldr      r1, [r4, #4]             ; 02088D8C 041094e5
	mov      r0, #1                   ; 02088D90 0100a0e3
	add      r1, r1, #1               ; 02088D94 011081e2
	str      r1, [r4, #4]             ; 02088D98 041084e5
	pop      {r3, r4, r5, pc}         ; 02088D9C 3880bde8
	.word    0x0223108C          ; 02088DA0


ResourceRefRelease::
; General logic (not yet identified)
; arm at 0x02088DA4, 0x64 bytes
; calls: ResourceFindSlot, AllocCountDec, HeapFree, ResourceSub_02088C94
; called from 72 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02088DA4 38402de9
	cmp      r0, #8                   ; 02088DA8 080050e3
	movhs    r0, #0                   ; 02088DAC 0000a023
	pophs    {r3, r4, r5, pc}         ; 02088DB0 3880bd28
	bl       ResourceFindSlot         ; 02088DB4 97ffffeb
	movs     r4, r0                   ; 02088DB8 0040b0e1
	beq      .loc_02088DFC            ; 02088DBC 0e00000a
	ldr      r0, [r4, #4]             ; 02088DC0 040094e5
	sub      r0, r0, #1               ; 02088DC4 010040e2
	str      r0, [r4, #4]             ; 02088DC8 040084e5
	cmp      r0, #0                   ; 02088DCC 000050e3
	bgt      .loc_02088DFC            ; 02088DD0 090000ca
	ldr      r5, [r4, #8]             ; 02088DD4 085094e5
	cmp      r5, #0                   ; 02088DD8 000055e3
	beq      .loc_02088DE4            ; 02088DDC 0000000a
	bl       AllocCountDec            ; 02088DE0 d2c4ffeb
.loc_02088DE4:
	ldr      r0, [pc, #0x18]          ; 02088DE4 18009fe5
	mov      r1, r5                   ; 02088DE8 0510a0e1
	ldr      r0, [r0]                 ; 02088DEC 000090e5
	bl       HeapFree                 ; 02088DF0 417efeeb
	mov      r0, r4                   ; 02088DF4 0400a0e1
	bl       ResourceSub_02088C94     ; 02088DF8 a5ffffeb
.loc_02088DFC:
	mov      r0, #1                   ; 02088DFC 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02088E00 3880bde8
	.word    0x02173614          ; 02088E04


Sub_02088E08::
; Leaf function (calls nothing)
; arm at 0x02088E08, 0x18 bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #8                   ; 02088E08 080050e3
	; ptr 0x0212188C
	ldrlo    r1, [pc, #8]             ; 02088E0C 08109f35
	movhs    r0, #0                   ; 02088E10 0000a023
	ldrsblo  r0, [r1, r0]             ; 02088E14 d0009131
	bx       lr                       ; 02088E18 1eff2fe1
	.word    0x0212188C          ; 02088E1C


Sub_02088E20::
; General logic (not yet identified)
; arm at 0x02088E20, 0x24 bytes
; calls: ResourceFindSlot
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 02088E20 08402de9
	cmp      r0, #8                   ; 02088E24 080050e3
	movhs    r0, #0                   ; 02088E28 0000a023
	pophs    {r3, pc}                 ; 02088E2C 0880bd28
	bl       ResourceFindSlot         ; 02088E30 78ffffeb
	cmp      r0, #0                   ; 02088E34 000050e3
	moveq    r0, #0                   ; 02088E38 0000a003
	addne    r0, r0, #0xc             ; 02088E3C 0c008012
	pop      {r3, pc}                 ; 02088E40 0880bde8


Sub_02088E44::
; Leaf function (calls nothing)
; arm at 0x02088E44, 0x18 bytes
; called from 2 known site(s)
	.arm
	cmp      r0, #0xa                 ; 02088E44 0a0050e3
	; ptr 0x02121894
	ldrlo    r1, [pc, #8]             ; 02088E48 08109f35
	movhs    r0, #0                   ; 02088E4C 0000a023
	addlo    r0, r1, r0, lsl #5       ; 02088E50 80028130
	bx       lr                       ; 02088E54 1eff2fe1
	.word    0x02121894          ; 02088E58


Thunk_02088E5C::
; Thunk/veneer: forwards control to another routine
; arm at 0x02088E5C, 0x10 bytes
; called from 30 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 02088E5C 04c09fe5
	mov      r2, #0                   ; 02088E60 0020a0e3
	bx       ip                       ; 02088E64 1cff2fe1
	; func pointer -> Sub_02088E6C
	.word    0x02088E6C          ; 02088E68


Sub_02088E6C::
; Uses multiply instructions
; arm at 0x02088E6C, 0x3AC bytes
; calls: Thunk_0207CAD8, Sub_02088E20, Sub_020873D4, Sub_020873EC, Sub_02088E08, Sub_02088E44, Sub_0207EFDC, Sub_02080DF8 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02088E6C f8412de9
	sub      sp, sp, #0xc             ; 02088E70 0cd04de2
	mov      r7, r1                   ; 02088E74 0170a0e1
	mov      r8, r0                   ; 02088E78 0080a0e1
	ldm      r7, {r0, r1}             ; 02088E7C 030097e8
	mov      r6, r2                   ; 02088E80 0260a0e1
	mov      r4, #0                   ; 02088E84 0040a0e3
	bl       Thunk_0207CAD8           ; 02088E88 12cfffeb
	cmp      r0, #0                   ; 02088E8C 000050e3
	addne    sp, sp, #0xc             ; 02088E90 0cd08d12
	movne    r0, r4                   ; 02088E94 0400a011
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 02088E98 f881bd18
	ldr      r0, [r7, #8]             ; 02088E9C 080097e5
	bl       Sub_02088E20             ; 02088EA0 deffffeb
	movs     r5, r0                   ; 02088EA4 0050b0e1
	addeq    sp, sp, #0xc             ; 02088EA8 0cd08d02
	moveq    r0, r4                   ; 02088EAC 0400a001
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02088EB0 f881bd08
	ldr      r0, [r7]                 ; 02088EB4 000097e5
	str      r0, [r8]                 ; 02088EB8 000088e5
	cmp      r0, #1                   ; 02088EBC 010050e3
	movgt    r0, #1                   ; 02088EC0 0100a0c3
	strgt    r0, [r8]                 ; 02088EC4 000088c5
	bgt      .loc_02088ED4            ; 02088EC8 010000ca
	cmp      r0, #0                   ; 02088ECC 000050e3
	strlt    r4, [r8]                 ; 02088ED0 004088b5
.loc_02088ED4:
	ldr      r0, [r7, #4]             ; 02088ED4 040097e5
	str      r0, [r8, #4]             ; 02088ED8 040088e5
	cmp      r0, #3                   ; 02088EDC 030050e3
	movgt    r0, #3                   ; 02088EE0 0300a0c3
	strgt    r0, [r8, #4]             ; 02088EE4 040088c5
	bgt      .loc_02088EF4            ; 02088EE8 010000ca
	cmp      r0, #0                   ; 02088EEC 000050e3
	strlt    r4, [r8, #4]             ; 02088EF0 044088b5
.loc_02088EF4:
	ldr      r0, [r7, #8]             ; 02088EF4 080097e5
	strh     r0, [r8, #8]             ; 02088EF8 b800c8e1
	ldrsh    r0, [r8, #8]             ; 02088EFC f800d8e1
	cmp      r0, #8                   ; 02088F00 080050e3
	movgt    r0, #8                   ; 02088F04 0800a0c3
	strhgt   r0, [r8, #8]             ; 02088F08 b800c8c1
	bgt      .loc_02088F18            ; 02088F0C 010000ca
	cmp      r0, #0                   ; 02088F10 000050e3
	strhlt   r4, [r8, #8]             ; 02088F14 b840c8b1
.loc_02088F18:
	ldr      r0, [r7, #0xc]           ; 02088F18 0c0097e5
	strb     r0, [r8, #0xa]           ; 02088F1C 0a00c8e5
	ldrsb    r0, [r8, #0xa]           ; 02088F20 da00d8e1
	cmp      r0, #0xa                 ; 02088F24 0a0050e3
	movge    r0, #0xa                 ; 02088F28 0a00a0a3
	strbge   r0, [r8, #0xa]           ; 02088F2C 0a00c8a5
	ldr      r0, [r7, #0x10]          ; 02088F30 100097e5
	strb     r0, [r8, #0xb]           ; 02088F34 0b00c8e5
	ldrsb    r0, [r8, #0xb]           ; 02088F38 db00d8e1
	cmp      r0, #0xf                 ; 02088F3C 0f0050e3
	movgt    r0, #0xf                 ; 02088F40 0f00a0c3
	strbgt   r0, [r8, #0xb]           ; 02088F44 0b00c8c5
	bgt      .loc_02088F54            ; 02088F48 010000ca
	cmp      r0, #0                   ; 02088F4C 000050e3
	strblt   r4, [r8, #0xb]           ; 02088F50 0b40c8b5
.loc_02088F54:
	str      r6, [r8, #0xc]           ; 02088F54 0c6088e5
	str      r4, [r8, #0x4c]          ; 02088F58 4c4088e5
	cmp      r6, #0                   ; 02088F5C 000056e3
	beq      .loc_02088F94            ; 02088F60 0b00000a
	mov      r0, r6                   ; 02088F64 0600a0e1
	bl       Sub_020873D4             ; 02088F68 19f9ffeb
	cmp      r0, #0                   ; 02088F6C 000050e3
	str      r0, [r8, #0x4c]          ; 02088F70 4c0088e5
	streq    r4, [r8, #0xc]           ; 02088F74 0c408805
	beq      .loc_02088F94            ; 02088F78 0500000a
	ldr      r0, [r8, #0xc]           ; 02088F7C 0c0098e5
	ldm      r8, {r1, r2}             ; 02088F80 060098e8
	bl       Sub_020873EC             ; 02088F84 18f9ffeb
	cmp      r0, #0                   ; 02088F88 000050e3
	streq    r4, [r8, #0xc]           ; 02088F8C 0c408805
	streq    r4, [r8, #0x4c]          ; 02088F90 4c408805
.loc_02088F94:
	ldr      r1, [r7, #0x14]          ; 02088F94 141097e5
	ldrsh    r3, [r7, #0x20]          ; 02088F98 f032d7e1
	and      r0, r1, #0xff            ; 02088F9C ff0001e2
	strb     r1, [r8, #0x20]          ; 02088FA0 2010c8e5
	ldr      r1, [r7, #0x18]          ; 02088FA4 181097e5
	cmp      r0, #0xf                 ; 02088FA8 0f0050e3
	movhi    r0, #0xf                 ; 02088FAC 0f00a083
	strbhi   r0, [r8, #0x20]          ; 02088FB0 2000c885
	and      r0, r1, #0xff            ; 02088FB4 ff0001e2
	ldrsh    r2, [r7, #0x22]          ; 02088FB8 f222d7e1
	strh     r3, [r8, #0x1c]          ; 02088FBC bc31c8e1
	strb     r1, [r8, #0x21]          ; 02088FC0 2110c8e5
	cmp      r0, #0xf                 ; 02088FC4 0f0050e3
	movhi    r0, #0xf                 ; 02088FC8 0f00a083
	ldrh     r3, [r7, #0x28]          ; 02088FCC b832d7e1
	strbhi   r0, [r8, #0x21]          ; 02088FD0 2100c885
	ldrh     r0, [r7, #0x2e]          ; 02088FD4 be02d7e1
	strh     r2, [r8, #0x1e]          ; 02088FD8 be21c8e1
	ldrh     r2, [r7, #0x2a]          ; 02088FDC ba22d7e1
	ldrh     r1, [r7, #0x2c]          ; 02088FE0 bc12d7e1
	strh     r3, [r8, #0x10]          ; 02088FE4 b031c8e1
	strh     r0, [r8, #0x16]          ; 02088FE8 b601c8e1
	ldrh     r0, [r8, #0x10]          ; 02088FEC b001d8e1
	strh     r2, [r8, #0x12]          ; 02088FF0 b221c8e1
	tst      r3, #0x2000              ; 02088FF4 020a13e3
	strheq   r4, [r8, #0x12]          ; 02088FF8 b241c801
	tst      r0, #0x4000              ; 02088FFC 010910e3
	strh     r1, [r8, #0x14]          ; 02089000 b411c8e1
	ldrh     r0, [r8, #0x10]          ; 02089004 b001d8e1
	strheq   r4, [r8, #0x14]          ; 02089008 b441c801
	str      r5, [r8, #0x18]          ; 0208900C 185088e5
	tst      r0, #0x8000              ; 02089010 020910e3
	strheq   r4, [r8, #0x16]          ; 02089014 b641c801
	beq      .loc_02089034            ; 02089018 0500000a
	ldrsh    r0, [r8, #0x16]          ; 0208901C f601d8e1
	cmp      r0, #0                   ; 02089020 000050e3
	bge      .loc_02089034            ; 02089024 020000aa
	ldrsh    r0, [r8, #8]             ; 02089028 f800d8e1
	bl       Sub_02088E08             ; 0208902C 75ffffeb
	strh     r0, [r8, #0x16]          ; 02089030 b601c8e1
.loc_02089034:
	ldrh     r0, [r8, #0x1c]          ; 02089034 bc01d8e1
	ldrsh    r2, [r7, #0x24]          ; 02089038 f422d7e1
	ldrsh    r1, [r7, #0x26]          ; 0208903C f612d7e1
	cmp      r0, #1                   ; 02089040 010050e3
	movlo    r0, #1                   ; 02089044 0100a033
	strhlo   r0, [r8, #0x1c]          ; 02089048 bc01c831
	ldrh     r0, [r8, #0x1e]          ; 0208904C be01d8e1
	str      r5, [r8, #0x18]          ; 02089050 185088e5
	strh     r2, [r8, #0x44]          ; 02089054 b424c8e1
	cmp      r0, #1                   ; 02089058 010050e3
	movlo    r0, #1                   ; 0208905C 0100a033
	strhlo   r0, [r8, #0x1e]          ; 02089060 be01c831
	ldr      r0, [r7, #0xc]           ; 02089064 0c0097e5
	strh     r1, [r8, #0x46]          ; 02089068 b614c8e1
	cmp      r0, #0                   ; 0208906C 000050e3
	blt      .loc_020890A4            ; 02089070 0b0000ba
	ldrsb    r0, [r8, #0xa]           ; 02089074 da00d8e1
	bl       Sub_02088E44             ; 02089078 71ffffeb
	movs     r3, r0                   ; 0208907C 0030b0e1
	addeq    sp, sp, #0xc             ; 02089080 0cd08d02
	moveq    r0, #0                   ; 02089084 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02089088 f881bd08
	ldrsb    r1, [r8, #0xb]           ; 0208908C db10d8e1
	ldr      r0, [r8]                 ; 02089090 000098e5
	mov      r2, #0x10                ; 02089094 1020a0e3
	lsl      r1, r1, #0x14            ; 02089098 011aa0e1
	lsr      r1, r1, #0x10            ; 0208909C 2118a0e1
	bl       Sub_0207EFDC             ; 020890A0 cdd7ffeb
.loc_020890A4:
	ldrh     r2, [r8, #0x1c]          ; 020890A4 bc21d8e1
	ldrh     r1, [r8, #0x1e]          ; 020890A8 be11d8e1
	ldr      r0, [r7, #0x1c]          ; 020890AC 1c0097e5
	mul      r1, r2, r1               ; 020890B0 920101e0
	strh     r1, [r8, #0x3e]          ; 020890B4 be13c8e1
	cmp      r0, #0                   ; 020890B8 000050e3
	bge      .loc_020890F0            ; 020890BC 0b0000aa
	ldr      r2, [r8]                 ; 020890C0 002098e5
	ldrh     r1, [r8, #0x3e]          ; 020890C4 be13d8e1
	cmp      r2, #0                   ; 020890C8 000052e3
	ldr      r0, [r8, #4]             ; 020890CC 040098e5
	bne      .loc_020890DC            ; 020890D0 0100001a
	bl       Sub_02080DF8             ; 020890D4 47dfffeb
	b        .loc_020890EC            ; 020890D8 030000ea
.loc_020890DC:
	cmp      r2, #1                   ; 020890DC 010052e3
	ldrne    r0, [pc, #0x124]         ; 020890E0 24019f15
	bne      .loc_020890EC            ; 020890E4 0000001a
	bl       Sub_02080E48             ; 020890E8 56dfffeb
.loc_020890EC:
	b        .loc_020890F0            ; 020890EC ffffffea
.loc_020890F0:
	strh     r0, [r8, #0x3c]          ; 020890F0 bc03c8e1
	ldrh     r1, [r8, #0x3e]          ; 020890F4 be13d8e1
	ldr      r0, [pc, #0x110]         ; 020890F8 10019fe5
	mov      r2, #4                   ; 020890FC 0420a0e3
	ldr      r0, [r0]                 ; 02089100 000090e5
	lsl      r1, r1, #5               ; 02089104 8112a0e1
	bl       HeapAlloc                ; 02089108 6f7dfeeb
	movs     r4, r0                   ; 0208910C 0040b0e1
	beq      .loc_02089118            ; 02089110 0000000a
	bl       AllocCountInc            ; 02089114 ffc3ffeb
.loc_02089118:
	str      r4, [r8, #0x40]          ; 02089118 404088e5
	mov      r0, #4                   ; 0208911C 0400a0e3
	str      r0, [sp]                 ; 02089120 00008de5
	ldrh     r2, [r8, #0x1c]          ; 02089124 bc21d8e1
	ldrh     r3, [r8, #0x1e]          ; 02089128 be31d8e1
	ldr      r1, [r8, #0x40]          ; 0208912C 401098e5
	add      r0, r8, #0x24            ; 02089130 240088e2
	bl       Sub_0202DD64             ; 02089134 0a93feeb
	add      r0, r8, #0x10            ; 02089138 100088e2
	bl       Sub_02088AB0             ; 0208913C 5bfeffeb
	ldrh     r0, [r8, #0x3e]          ; 02089140 be03d8e1
	lsl      r0, r0, #5               ; 02089144 8002a0e1
	str      r0, [sp]                 ; 02089148 00008de5
	ldrh     r2, [r8, #0x3c]          ; 0208914C bc23d8e1
	ldr      r3, [r8, #0x40]          ; 02089150 403098e5
	ldm      r8, {r0, r1}             ; 02089154 030098e8
	bl       Sub_0207B55C             ; 02089158 ffc8ffeb
	mov      r2, #0                   ; 0208915C 0020a0e3
	ldrh     r0, [r8, #0x1c]          ; 02089160 bc01d8e1
	ldrh     r1, [r8, #0x1e]          ; 02089164 be11d8e1
	mov      r3, r2                   ; 02089168 0230a0e1
	bl       Sub_0207D218             ; 0208916C 29d0ffeb
	ldrsb    r1, [r8, #0xb]           ; 02089170 db10d8e1
	ldrh     r2, [r8, #0x3c]          ; 02089174 bc23d8e1
	mov      r3, #1                   ; 02089178 0130a0e3
	str      r0, [r8, #0x48]          ; 0208917C 480088e5
	bl       Sub_0207D6E4             ; 02089180 57d1ffeb
	ldr      r0, [r8, #0xc]           ; 02089184 0c0098e5
	cmp      r0, #0                   ; 02089188 000050e3
	bne      .loc_020891C0            ; 0208918C 0b00001a
	ldr      r0, [r8, #0x48]          ; 02089190 480098e5
	add      r0, r0, #0xc             ; 02089194 0c0080e2
	str      r0, [sp]                 ; 02089198 00008de5
	ldrh     r0, [r8, #0x1c]          ; 0208919C bc01d8e1
	str      r0, [sp, #4]             ; 020891A0 04008de5
	ldrh     r0, [r8, #0x1e]          ; 020891A4 be01d8e1
	str      r0, [sp, #8]             ; 020891A8 08008de5
	ldrsh    r2, [r8, #0x44]          ; 020891AC f424d8e1
	ldrsh    r3, [r8, #0x46]          ; 020891B0 f634d8e1
	ldm      r8, {r0, r1}             ; 020891B4 030098e8
	bl       Sub_0207D810             ; 020891B8 94d1ffeb
	b        .loc_020891F0            ; 020891BC 0b0000ea
.loc_020891C0:
	ldrh     r0, [r8, #0x1c]          ; 020891C0 bc01d8e1
	str      r0, [sp]                 ; 020891C4 00008de5
	ldrh     r0, [r8, #0x1e]          ; 020891C8 be01d8e1
	str      r0, [sp, #4]             ; 020891CC 04008de5
	ldr      r3, [r8, #0x48]          ; 020891D0 483098e5
	ldrsh    r1, [r8, #0x44]          ; 020891D4 f414d8e1
	ldrsh    r2, [r8, #0x46]          ; 020891D8 f624d8e1
	ldr      r0, [r8, #0x4c]          ; 020891DC 4c0098e5
	add      r3, r3, #0xc             ; 020891E0 0c3083e2
	bl       Sub_0207D9F0             ; 020891E4 01d2ffeb
	ldr      r0, [r8, #0xc]           ; 020891E8 0c0098e5
	bl       Sub_02087424             ; 020891EC 8cf8ffeb
.loc_020891F0:
	ldr      r0, [pc, #0x1c]          ; 020891F0 1c009fe5
	ldr      r1, [r0]                 ; 020891F4 001090e5
	add      r1, r1, #1               ; 020891F8 011081e2
	str      r1, [r0]                 ; 020891FC 001080e5
	ldrh     r0, [r8, #0x3e]          ; 02089200 be03d8e1
	add      sp, sp, #0xc             ; 02089204 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02089208 f881bde8
	.word    0x0000FFFF          ; 0208920C
	.word    0x02173614          ; 02089210
	.word    0x02231134          ; 02089214


GfxResourceFree::
; Frees the buffer at +0x40 of a graphics resource, releases its slot and
; decrements the live-resource counter.
; arm at 0x02089218, 0x50 bytes
; calls: AllocCountDec, HeapFree, Sub_0207D22C
; called from 38 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02089218 38402de9
	mov      r5, r0                   ; 0208921C 0050a0e1
	ldr      r4, [r5, #0x40]          ; 02089220 404095e5
	cmp      r4, #0                   ; 02089224 000054e3
	beq      .loc_02089230            ; 02089228 0000000a
	bl       AllocCountDec            ; 0208922C bfc3ffeb
.loc_02089230:
	ldr      r0, [pc, #0x28]          ; 02089230 28009fe5
	mov      r1, r4                   ; 02089234 0410a0e1
	ldr      r0, [r0]                 ; 02089238 000090e5
	bl       HeapFree                 ; 0208923C 2e7dfeeb
	ldr      r0, [r5, #0x48]          ; 02089240 480095e5
	bl       Sub_0207D22C             ; 02089244 f8cfffeb
	ldr      r1, [pc, #0x14]          ; 02089248 14109fe5
	mov      r0, #1                   ; 0208924C 0100a0e3
	ldr      r2, [r1]                 ; 02089250 002091e5
	sub      r2, r2, #1               ; 02089254 012042e2
	str      r2, [r1]                 ; 02089258 002081e5
	pop      {r3, r4, r5, pc}         ; 0208925C 3880bde8
	.word    0x02173614          ; 02089260
	.word    0x02231134          ; 02089264


Sub_02089268::
; Leaf function (calls nothing)
; arm at 0x02089268, 0x14 bytes
; called from 4 known site(s)
	.arm
	cmp      r0, #0                   ; 02089268 000050e3
	moveq    r0, #0                   ; 0208926C 0000a003
	strbne   r1, [r0, #0x20]          ; 02089270 2010c015
	movne    r0, #1                   ; 02089274 0100a013
	bx       lr                       ; 02089278 1eff2fe1


CanvasDrawText::
; General logic (not yet identified)
; arm at 0x0208927C, 0x28 bytes
; calls: Sub_02088814
; called from 126 known site(s)
	.arm
	push     {r3, lr}                 ; 0208927C 08402de9
	sub      sp, sp, #8               ; 02089280 08d04de2
	ldr      lr, [sp, #0x10]          ; 02089284 10e09de5
	ldr      ip, [sp, #0x14]          ; 02089288 14c09de5
	str      lr, [sp]                 ; 0208928C 00e08de5
	add      r0, r0, #0x10            ; 02089290 100080e2
	str      ip, [sp, #4]             ; 02089294 04c08de5
	bl       Sub_02088814             ; 02089298 5dfdffeb
	add      sp, sp, #8               ; 0208929C 08d08de2
	pop      {r3, pc}                 ; 020892A0 0880bde8


CanvasUpload::
; General logic (not yet identified)
; arm at 0x020892A4, 0x2C bytes
; calls: Sub_0207B55C
; called from 131 known site(s)
	.arm
	push     {r3, lr}                 ; 020892A4 08402de9
	mov      r3, r0                   ; 020892A8 0030a0e1
	ldrh     r0, [r3, #0x3e]          ; 020892AC be03d3e1
	lsl      r0, r0, #5               ; 020892B0 8002a0e1
	str      r0, [sp]                 ; 020892B4 00008de5
	ldrh     r2, [r3, #0x3c]          ; 020892B8 bc23d3e1
	ldm      r3, {r0, r1}             ; 020892BC 030093e8
	ldr      r3, [r3, #0x40]          ; 020892C0 403093e5
	bl       Sub_0207B55C             ; 020892C4 a4c8ffeb
	mov      r0, #1                   ; 020892C8 0100a0e3
	pop      {r3, pc}                 ; 020892CC 0880bde8


CanvasClear::
; General logic (not yet identified)
; arm at 0x020892D0, 0x14 bytes
; calls: Sub_02088AB0
; called from 118 known site(s)
	.arm
	push     {r3, lr}                 ; 020892D0 08402de9
	add      r0, r0, #0x10            ; 020892D4 100080e2
	bl       Sub_02088AB0             ; 020892D8 f4fdffeb
	mov      r0, #1                   ; 020892DC 0100a0e3
	pop      {r3, pc}                 ; 020892E0 0880bde8


Sub_020892E4::
; General logic (not yet identified)
; arm at 0x020892E4, 0x84 bytes
; calls: Sub_0207D810, Sub_0207D9F0, Sub_02087424
; called from 2 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020892E4 18402de9
	sub      sp, sp, #0xc             ; 020892E8 0cd04de2
	mov      r4, r0                   ; 020892EC 0040a0e1
	ldr      r0, [r4, #0xc]           ; 020892F0 0c0094e5
	cmp      r0, #0                   ; 020892F4 000050e3
	bne      .loc_0208932C            ; 020892F8 0b00001a
	ldr      r0, [r4, #0x48]          ; 020892FC 480094e5
	add      r0, r0, #0xc             ; 02089300 0c0080e2
	str      r0, [sp]                 ; 02089304 00008de5
	ldrh     r0, [r4, #0x1c]          ; 02089308 bc01d4e1
	str      r0, [sp, #4]             ; 0208930C 04008de5
	ldrh     r0, [r4, #0x1e]          ; 02089310 be01d4e1
	str      r0, [sp, #8]             ; 02089314 08008de5
	ldrsh    r2, [r4, #0x44]          ; 02089318 f424d4e1
	ldrsh    r3, [r4, #0x46]          ; 0208931C f634d4e1
	ldm      r4, {r0, r1}             ; 02089320 030094e8
	bl       Sub_0207D810             ; 02089324 39d1ffeb
	b        .loc_0208935C            ; 02089328 0b0000ea
.loc_0208932C:
	ldrh     r0, [r4, #0x1c]          ; 0208932C bc01d4e1
	str      r0, [sp]                 ; 02089330 00008de5
	ldrh     r0, [r4, #0x1e]          ; 02089334 be01d4e1
	str      r0, [sp, #4]             ; 02089338 04008de5
	ldr      r3, [r4, #0x48]          ; 0208933C 483094e5
	ldrsh    r1, [r4, #0x44]          ; 02089340 f414d4e1
	ldrsh    r2, [r4, #0x46]          ; 02089344 f624d4e1
	ldr      r0, [r4, #0x4c]          ; 02089348 4c0094e5
	add      r3, r3, #0xc             ; 0208934C 0c3083e2
	bl       Sub_0207D9F0             ; 02089350 a6d1ffeb
	ldr      r0, [r4, #0xc]           ; 02089354 0c0094e5
	bl       Sub_02087424             ; 02089358 31f8ffeb
.loc_0208935C:
	mov      r0, #1                   ; 0208935C 0100a0e3
	add      sp, sp, #0xc             ; 02089360 0cd08de2
	pop      {r3, r4, pc}             ; 02089364 1880bde8


Sub_02089368::
; General logic (not yet identified)
; arm at 0x02089368, 0x24 bytes
; calls: TaskFindById
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 02089368 08402de9
	ldr      r0, [pc, #0x14]          ; 0208936C 14009fe5
	ldr      r0, [r0]                 ; 02089370 000090e5
	cmp      r0, #0                   ; 02089374 000050e3
	moveq    r0, #0                   ; 02089378 0000a003
	popeq    {r3, pc}                 ; 0208937C 0880bd08
	bl       TaskFindById             ; 02089380 75bfffeb
	pop      {r3, pc}                 ; 02089384 0880bde8
	.word    0x02231138          ; 02089388

