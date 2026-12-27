; format/format_02049D8C.s  0x02049D8C-0x0204A22C  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


Format_02049D8C::
; References strings: "ERROR: Port mapping not available." | "Discovered map: [%s] -> [%s]\n"
; arm at 0x02049D8C, 0x80 bytes, class: format
; calls: Sub_02035E3C, Format_02049C50
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02049D8C 70402de9
	sub      sp, sp, #8               ; 02049D90 08d04de2
	movs     r6, r0                   ; 02049D94 0060b0e1
	bne      .loc_02049DB8            ; 02049D98 0600001a
	; string "ERROR: Port mapping not available."
	ldr      r3, [pc, #0x60]          ; 02049D9C 60309fe5
	mov      r0, #7                   ; 02049DA0 0700a0e3
	mov      r1, #0                   ; 02049DA4 0010a0e3
	mov      r2, #0x10                ; 02049DA8 1020a0e3
	bl       Sub_02035E3C             ; 02049DAC 22b0ffeb
	add      sp, sp, #8               ; 02049DB0 08d08de2
	pop      {r4, r5, r6, pc}         ; 02049DB4 7080bde8
.loc_02049DB8:
	ldrh     r1, [r6, #4]             ; 02049DB8 b410d6e1
	mov      r5, #0                   ; 02049DBC 0050a0e3
	ldr      r0, [r6]                 ; 02049DC0 000096e5
	mov      r2, r5                   ; 02049DC4 0520a0e1
	bl       Format_02049C50          ; 02049DC8 a0ffffeb
	mov      r4, r0                   ; 02049DCC 0040a0e1
	ldrh     r1, [r6, #0xc]           ; 02049DD0 bc10d6e1
	ldr      r0, [r6, #8]             ; 02049DD4 080096e5
	mov      r2, r5                   ; 02049DD8 0520a0e1
	bl       Format_02049C50          ; 02049DDC 9bffffeb
	str      r4, [sp]                 ; 02049DE0 00408de5
	str      r0, [sp, #4]             ; 02049DE4 04008de5
	; string "Discovered map: [%s] -> [%s]\n"
	ldr      r3, [pc, #0x18]          ; 02049DE8 18309fe5
	mov      r1, r5                   ; 02049DEC 0510a0e1
	mov      r0, #7                   ; 02049DF0 0700a0e3
	mov      r2, #0x10                ; 02049DF4 1020a0e3
	bl       Sub_02035E3C             ; 02049DF8 0fb0ffeb
	add      sp, sp, #8               ; 02049DFC 08d08de2
	pop      {r4, r5, r6, pc}         ; 02049E00 7080bde8
	; ptr to string "ERROR: Port mapping not available."
	.word    0x0214E218          ; 02049E04
	; ptr to string "Discovered map: [%s] -> [%s]\n"
	.word    0x0214E23C          ; 02049E08


Format_02049E0C::
; References strings: "RECV SOCKET ERROR: %d\n" | "(1) Got the solicited ERT from: %s\n" | "(2) Got the unsolicited (address) ERT fr"
; Contains a loop
; arm at 0x02049E0C, 0x420 bytes, class: format
; calls: Sub_0203567C, Sub_020353F0, Thunk_020354D0, Sub_02035E3C, Strlen_0201C66C, Format_02049C50, Sub_02049CF4, Sub_02049D58 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02049E0C f8432de9
	sub      sp, sp, #0x68            ; 02049E10 68d04de2
	ldr      r2, [pc, #0x3f0]         ; 02049E14 f0239fe5
	mov      r4, #8                   ; 02049E18 0840a0e3
	ldr      r3, [r2, #0xc]           ; 02049E1C 0c3092e5
	str      r4, [sp, #0x10]          ; 02049E20 10408de5
	mov      r7, r0                   ; 02049E24 0070a0e1
	cmp      r3, #0                   ; 02049E28 000053e3
	ldrne    r0, [r2, #8]             ; 02049E2C 08009215
	mov      r6, r1                   ; 02049E30 0160a0e1
	cmpne    r0, #0                   ; 02049E34 00005013
	ldrne    r0, [r2, #4]             ; 02049E38 04009215
	mov      r5, #0                   ; 02049E3C 0050a0e3
	cmpne    r0, #0                   ; 02049E40 00005013
	ldrne    r0, [r2, #0x18]          ; 02049E44 18009215
	mov      r4, #1                   ; 02049E48 0140a0e3
	cmpne    r0, #0                   ; 02049E4C 00005013
	ldrne    r0, [r2]                 ; 02049E50 00009215
	cmpne    r0, #0                   ; 02049E54 00005013
	ldrne    r0, [r2, #0x10]          ; 02049E58 10009215
	cmpne    r0, #0                   ; 02049E5C 00005013
	ldrne    r0, [r2, #0x14]          ; 02049E60 14009215
	cmpne    r0, #0                   ; 02049E64 00005013
	addne    sp, sp, #0x68            ; 02049E68 68d08d12
	movne    r0, r5                   ; 02049E6C 0500a011
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02049E70 f883bd18
	cmn      r7, #1                   ; 02049E74 010077e3
	beq      .loc_0204A200            ; 02049E78 e000000a
	mov      r0, r7                   ; 02049E7C 0700a0e1
	bl       Sub_0203567C             ; 02049E80 fdadffeb
	cmp      r0, #0                   ; 02049E84 000050e3
	beq      .loc_0204A200            ; 02049E88 dc00000a
.loc_02049E8C:
	ldr      sb, [pc, #0x37c]         ; 02049E8C 7c939fe5
	add      r0, sp, #0x14            ; 02049E90 14008de2
	str      r0, [sp]                 ; 02049E94 00008de5
	add      r8, sp, #0x10            ; 02049E98 10808de2
	mov      r0, r7                   ; 02049E9C 0700a0e1
	mov      r1, sb                   ; 02049EA0 0910a0e1
	mov      r3, r5                   ; 02049EA4 0530a0e1
	mov      r2, #0x200               ; 02049EA8 022ca0e3
	str      r8, [sp, #4]             ; 02049EAC 04808de5
	bl       Sub_020353F0             ; 02049EB0 4eadffeb
	mov      r8, r0                   ; 02049EB4 0080a0e1
	sub      r0, r5, #1               ; 02049EB8 010045e2
	cmp      r8, r0                   ; 02049EBC 000058e1
	bne      .loc_02049EE8            ; 02049EC0 0800001a
	mov      r0, r7                   ; 02049EC4 0700a0e1
	bl       Thunk_020354D0           ; 02049EC8 80adffeb
	str      r0, [sp]                 ; 02049ECC 00008de5
	; string "RECV SOCKET ERROR: %d\n"
	ldr      r3, [pc, #0x33c]         ; 02049ED0 3c339fe5
	mov      r1, r5                   ; 02049ED4 0510a0e1
	mov      r0, #7                   ; 02049ED8 0700a0e3
	mov      r2, #8                   ; 02049EDC 0820a0e3
	bl       Sub_02035E3C             ; 02049EE0 d5afffeb
	b        .loc_0204A200            ; 02049EE4 c50000ea
.loc_02049EE8:
	; ptr 0x0214E324
	ldr      r1, [pc, #0x328]         ; 02049EE8 28139fe5
	mov      r0, sb                   ; 02049EEC 0900a0e1
	mov      r2, #6                   ; 02049EF0 0620a0e3
	bl       Strlen_0201C66C          ; 02049EF4 dc49ffeb
	cmp      r0, #0                   ; 02049EF8 000050e3
	addne    sp, sp, #0x68            ; 02049EFC 68d08d12
	movne    r0, #1                   ; 02049F00 0100a013
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02049F04 f883bd18
	ldrb     r0, [sb, #7]             ; 02049F08 0700d9e5
	cmp      r8, #0x15                ; 02049F0C 150058e3
	addlt    sp, sp, #0x68            ; 02049F10 68d08db2
	movlt    r0, #1                   ; 02049F14 0100a0b3
	poplt    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02049F18 f883bdb8
	cmp      r0, #2                   ; 02049F1C 020050e3
	bne      .loc_0204A040            ; 02049F20 4600001a
	add      r3, sp, #0x1c            ; 02049F24 1c308de2
	mov      r2, #0xa                 ; 02049F28 0a20a0e3
.loc_02049F2C:
	ldrb     r0, [sb, #1]             ; 02049F2C 0100d9e5
	ldrb     r1, [sb], #2             ; 02049F30 0210d9e4
	subs     r2, r2, #1               ; 02049F34 012052e2
	strb     r0, [r3, #1]             ; 02049F38 0100c3e5
	strb     r1, [r3], #2             ; 02049F3C 0210c3e4
	ldr      r0, [pc, #0x2c4]         ; 02049F40 c4029fe5
	bne      .loc_02049F2C            ; 02049F44 f8ffff1a
	ldrb     r1, [sb]                 ; 02049F48 0010d9e5
	mov      r8, #0                   ; 02049F4C 0080a0e3
	strb     r1, [r3]                 ; 02049F50 0010c3e5
	ldrb     r1, [sp, #0x28]          ; 02049F54 2810dde5
	cmp      r1, #1                   ; 02049F58 010051e3
	beq      .loc_02049F74            ; 02049F5C 0400000a
	cmp      r1, #2                   ; 02049F60 020051e3
	beq      .loc_02049FC0            ; 02049F64 1500000a
	cmp      r1, #3                   ; 02049F68 030051e3
	beq      .loc_0204A000            ; 02049F6C 2300000a
	b        .loc_0204A1E8            ; 02049F70 9c0000ea
.loc_02049F74:
	str      r4, [r0, #0xc]           ; 02049F74 0c4080e5
	ldrh     r1, [sp, #0x16]          ; 02049F78 b611dde1
	ldr      r0, [sp, #0x18]          ; 02049F7C 18009de5
	asr      r2, r1, #8               ; 02049F80 4124a0e1
	lsl      r1, r1, #8               ; 02049F84 0114a0e1
	and      r2, r2, #0xff            ; 02049F88 ff2002e2
	and      r1, r1, #0xff00          ; 02049F8C ff1c01e2
	orr      r1, r2, r1               ; 02049F90 011082e1
	lsl      r1, r1, #0x10            ; 02049F94 0118a0e1
	mov      r2, r8                   ; 02049F98 0820a0e1
	lsr      r1, r1, #0x10            ; 02049F9C 2118a0e1
	bl       Format_02049C50          ; 02049FA0 2affffeb
	; string "(1) Got the solicited ERT from: %s\n"
	ldr      r3, [pc, #0x270]         ; 02049FA4 70329fe5
	str      r0, [sp]                 ; 02049FA8 00008de5
.loc_02049FAC:
	mov      r1, r8                   ; 02049FAC 0810a0e1
	mov      r0, #7                   ; 02049FB0 0700a0e3
	mov      r2, #0x10                ; 02049FB4 1020a0e3
	bl       Sub_02035E3C             ; 02049FB8 9fafffeb
	b        .loc_0204A1E8            ; 02049FBC 890000ea
.loc_02049FC0:
	str      r8, [r6, #0x80]          ; 02049FC0 808086e5
	str      r4, [r0, #8]             ; 02049FC4 084080e5
	ldrh     r1, [sp, #0x16]          ; 02049FC8 b611dde1
	ldr      r0, [sp, #0x18]          ; 02049FCC 18009de5
	mov      r2, r8                   ; 02049FD0 0820a0e1
	asr      r3, r1, #8               ; 02049FD4 4134a0e1
	lsl      r1, r1, #8               ; 02049FD8 0114a0e1
	and      r3, r3, #0xff            ; 02049FDC ff3003e2
	and      r1, r1, #0xff00          ; 02049FE0 ff1c01e2
	orr      r1, r3, r1               ; 02049FE4 011083e1
	lsl      r1, r1, #0x10            ; 02049FE8 0118a0e1
	lsr      r1, r1, #0x10            ; 02049FEC 2118a0e1
	bl       Format_02049C50          ; 02049FF0 16ffffeb
	str      r0, [sp]                 ; 02049FF4 00008de5
	; string "(2) Got the unsolicited (address) ERT from: %s\n"
	ldr      r3, [pc, #0x220]         ; 02049FF8 20329fe5
	b        .loc_02049FAC            ; 02049FFC eaffffea
.loc_0204A000:
	str      r8, [r6, #0x84]          ; 0204A000 848086e5
	str      r4, [r0, #4]             ; 0204A004 044080e5
	ldrh     r1, [sp, #0x16]          ; 0204A008 b611dde1
	ldr      r0, [sp, #0x18]          ; 0204A00C 18009de5
	mov      r2, r8                   ; 0204A010 0820a0e1
	asr      r3, r1, #8               ; 0204A014 4134a0e1
	lsl      r1, r1, #8               ; 0204A018 0114a0e1
	and      r3, r3, #0xff            ; 0204A01C ff3003e2
	and      r1, r1, #0xff00          ; 0204A020 ff1c01e2
	orr      r1, r3, r1               ; 0204A024 011083e1
	lsl      r1, r1, #0x10            ; 0204A028 0118a0e1
	lsr      r1, r1, #0x10            ; 0204A02C 2118a0e1
	bl       Format_02049C50          ; 0204A030 06ffffeb
	str      r0, [sp]                 ; 0204A034 00008de5
	; string "(3) Got the unsolicited (port) ERT from: %s\n"
	ldr      r3, [pc, #0x1e4]         ; 0204A038 e4319fe5
	b        .loc_02049FAC            ; 0204A03C daffffea
.loc_0204A040:
	cmp      r0, #0xb                 ; 0204A040 0b0050e3
	bne      .loc_0204A1E8            ; 0204A044 6700001a
	add      r3, sp, #0x1c            ; 0204A048 1c308de2
	mov      r2, #0xa                 ; 0204A04C 0a20a0e3
.loc_0204A050:
	ldrb     r0, [sb, #1]             ; 0204A050 0100d9e5
	ldrb     r1, [sb], #2             ; 0204A054 0210d9e4
	subs     r2, r2, #1               ; 0204A058 012052e2
	strb     r0, [r3, #1]             ; 0204A05C 0100c3e5
	strb     r1, [r3], #2             ; 0204A060 0210c3e4
	ldr      r1, [pc, #0x1a0]         ; 0204A064 a0119fe5
	bne      .loc_0204A050            ; 0204A068 f8ffff1a
	ldrb     r0, [sb]                 ; 0204A06C 0000d9e5
	mov      r8, #0                   ; 0204A070 0080a0e3
	strb     r0, [r3]                 ; 0204A074 0000c3e5
	ldr      r0, [sp, #0x24]          ; 0204A078 24009de5
	lsr      r3, r0, #0x18            ; 0204A07C 203ca0e1
	lsr      r2, r0, #8               ; 0204A080 2024a0e1
	lsl      sb, r0, #8               ; 0204A084 0094a0e1
	and      r3, r3, #0xff            ; 0204A088 ff3003e2
	and      r2, r2, #0xff00          ; 0204A08C ff2c02e2
	lsl      r0, r0, #0x18            ; 0204A090 000ca0e1
	orr      r2, r3, r2               ; 0204A094 022083e1
	and      sb, sb, #0xff0000        ; 0204A098 ff9809e2
	and      r3, r0, #0xff000000      ; 0204A09C ff3400e2
	orr      r0, sb, r2               ; 0204A0A0 020089e1
	orr      r0, r3, r0               ; 0204A0A4 000083e1
	str      r0, [sp, #0x24]          ; 0204A0A8 24008de5
	cmp      r0, #3                   ; 0204A0AC 030050e3
	addls    pc, pc, r0, lsl #2       ; 0204A0B0 00f18f90
	b        .loc_0204A0E4            ; 0204A0B4 0a0000ea
.loc_0204A0B8:
	b        .loc_0204A0C8            ; 0204A0B8 020000ea
.loc_0204A0BC:
	b        .loc_0204A0D8            ; 0204A0BC 050000ea
.loc_0204A0C0:
	b        .loc_0204A0E0            ; 0204A0C0 060000ea
.loc_0204A0C4:
	b        .loc_0204A0D0            ; 0204A0C4 010000ea
.loc_0204A0C8:
	str      r4, [r1, #0x18]          ; 0204A0C8 184081e5
	b        .loc_0204A0E4            ; 0204A0CC 040000ea
.loc_0204A0D0:
	str      r4, [r1]                 ; 0204A0D0 004081e5
	b        .loc_0204A0E4            ; 0204A0D4 020000ea
.loc_0204A0D8:
	str      r4, [r1, #0x10]          ; 0204A0D8 104081e5
	b        .loc_0204A0E4            ; 0204A0DC 000000ea
.loc_0204A0E0:
	str      r4, [r1, #0x14]          ; 0204A0E0 144081e5
.loc_0204A0E4:
	bl       Sub_02049CF4             ; 0204A0E4 02ffffeb
	ldr      r1, [sp, #0x24]          ; 0204A0E8 24109de5
	add      r1, r6, r1, lsl #4       ; 0204A0EC 011286e0
	str      r0, [r1, #0x94]          ; 0204A0F0 940081e5
	mov      r0, r7                   ; 0204A0F4 0700a0e1
	bl       Sub_02049D58             ; 0204A0F8 16ffffeb
	mov      sb, r0                   ; 0204A0FC 0090a0e1
	mov      r0, r7                   ; 0204A100 0700a0e1
	bl       Sub_02049D58             ; 0204A104 13ffffeb
	add      lr, sp, #0x2b            ; 0204A108 2be08de2
	asr      r1, sb, #8               ; 0204A10C 4914a0e1
	lsl      r0, r0, #8               ; 0204A110 0004a0e1
	ldrb     ip, [lr]                 ; 0204A114 00c0dee5
	and      r1, r1, #0xff            ; 0204A118 ff1001e2
	and      r0, r0, #0xff00          ; 0204A11C ff0c00e2
	orr      r2, r1, r0               ; 0204A120 002081e1
	add      r1, sp, #0xc             ; 0204A124 0c108de2
	ldrb     sb, [lr, #1]             ; 0204A128 0190dee5
	strb     ip, [r1]                 ; 0204A12C 00c0c1e5
	ldrb     ip, [lr, #3]             ; 0204A130 03c0dee5
	strb     sb, [r1, #1]             ; 0204A134 0190c1e5
	ldr      r0, [sp, #0x24]          ; 0204A138 24009de5
	add      sb, sp, #0x2f            ; 0204A13C 2f908de2
	add      r3, r6, r0, lsl #4       ; 0204A140 003286e0
	strb     ip, [r1, #3]             ; 0204A144 03c0c1e5
	ldrb     ip, [sb]                 ; 0204A148 00c0d9e5
	add      r0, sp, #8               ; 0204A14C 08008de2
	ldrb     sb, [sb, #1]             ; 0204A150 0190d9e5
	strh     r2, [r3, #0x98]          ; 0204A154 b829c3e1
	ldrb     r2, [lr, #2]             ; 0204A158 0220dee5
	strb     ip, [r0]                 ; 0204A15C 00c0c0e5
	strb     sb, [r0, #1]             ; 0204A160 0190c0e5
	strb     r2, [r1, #2]             ; 0204A164 0220c1e5
	ldrh     sb, [sp, #8]             ; 0204A168 b890dde1
	ldr      r1, [sp, #0xc]           ; 0204A16C 0c109de5
	mov      r2, r8                   ; 0204A170 0820a0e1
	asr      r0, sb, #8               ; 0204A174 4904a0e1
	str      r1, [r3, #0x9c]          ; 0204A178 9c1083e5
	and      r1, r0, #0xff            ; 0204A17C ff1000e2
	lsl      r0, sb, #8               ; 0204A180 0904a0e1
	and      r0, r0, #0xff00          ; 0204A184 ff0c00e2
	orr      r0, r1, r0               ; 0204A188 000081e1
	strh     r0, [r3, #0xa0]          ; 0204A18C b00ac3e1
	ldrh     sb, [sp, #0x16]          ; 0204A190 b691dde1
	ldr      r0, [sp, #0x18]          ; 0204A194 18009de5
	asr      r1, sb, #8               ; 0204A198 4914a0e1
	and      r3, r1, #0xff            ; 0204A19C ff3001e2
	lsl      r1, sb, #8               ; 0204A1A0 0914a0e1
	and      r1, r1, #0xff00          ; 0204A1A4 ff1c01e2
	orr      r1, r3, r1               ; 0204A1A8 011083e1
	lsl      r1, r1, #0x10            ; 0204A1AC 0118a0e1
	lsr      r1, r1, #0x10            ; 0204A1B0 2118a0e1
	bl       Format_02049C50          ; 0204A1B4 a5feffeb
	ldr      r3, [sp, #0x24]          ; 0204A1B8 24309de5
	mov      r1, r8                   ; 0204A1BC 0810a0e1
	str      r3, [sp]                 ; 0204A1C0 00308de5
	str      r0, [sp, #4]             ; 0204A1C4 04008de5
	; string "Got ADDRESS REPLY %d from: %s\n"
	ldr      r3, [pc, #0x58]          ; 0204A1C8 58309fe5
	mov      r2, #0x10                ; 0204A1CC 1020a0e3
	mov      r0, #7                   ; 0204A1D0 0700a0e3
	bl       Sub_02035E3C             ; 0204A1D4 18afffeb
	ldr      r0, [sp, #0x24]          ; 0204A1D8 24009de5
	add      r1, r6, #0x94            ; 0204A1DC 941086e2
	add      r0, r1, r0, lsl #4       ; 0204A1E0 000281e0
	bl       Format_02049D8C          ; 0204A1E4 e8feffeb
.loc_0204A1E8:
	cmn      r7, #1                   ; 0204A1E8 010077e3
	beq      .loc_0204A200            ; 0204A1EC 0300000a
	mov      r0, r7                   ; 0204A1F0 0700a0e1
	bl       Sub_0203567C             ; 0204A1F4 20adffeb
	cmp      r0, #0                   ; 0204A1F8 000050e3
	bne      .loc_02049E8C            ; 0204A1FC 22ffff1a
.loc_0204A200:
	mov      r0, #1                   ; 0204A200 0100a0e3
	add      sp, sp, #0x68            ; 0204A204 68d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0204A208 f883bde8
	.word    0x0216488C          ; 0204A20C
	.word    0x021648D8          ; 0204A210
	; ptr to string "RECV SOCKET ERROR: %d\n"
	.word    0x0214E25C          ; 0204A214
	.word    0x0214E324          ; 0204A218
	; ptr to string "(1) Got the solicited ERT from: %s\n"
	.word    0x0214E274          ; 0204A21C
	; ptr to string "(2) Got the unsolicited (address) ERT from: %s\n"
	.word    0x0214E298          ; 0204A220
	; ptr to string "(3) Got the unsolicited (port) ERT from: %s\n"
	.word    0x0214E2C8          ; 0204A224
	; ptr to string "Got ADDRESS REPLY %d from: %s\n"
	.word    0x0214E2F8          ; 0204A228

