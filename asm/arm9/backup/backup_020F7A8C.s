; backup/backup_020F7A8C.s  0x020F7A8C-0x020F9A98  (backup)
; Save-data (backup) library. Categories are heuristic.

	.text


Sub_020F7A8C::
; Uses multiply instructions
; Contains a loop
; arm at 0x020F7A8C, 0x140 bytes
; calls: Sub_020CA888, CanvasClear, GfxResourceFree, Sub_0208D7D4, Sub_0209AC68, ResourceRefRelease, GfxDrawClipped, AllocCountDec ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020F7A8C f8412de9
	sub      sp, sp, #0xc             ; 020F7A90 0cd04de2
	ldr      r4, [pc, #0x128]         ; 020F7A94 28419fe5
	mov      r6, #0                   ; 020F7A98 0060a0e3
	ldr      r1, [r4]                 ; 020F7A9C 001094e5
	mov      r0, r6                   ; 020F7AA0 0600a0e1
	ldr      r2, [r1, #0x1c]          ; 020F7AA4 1c2091e5
	mov      r1, #4                   ; 020F7AA8 0410a0e3
	add      r2, r2, #0x1c            ; 020F7AAC 1c2082e2
	mov      r5, r6                   ; 020F7AB0 0650a0e1
	bl       Sub_020CA888             ; 020F7AB4 734bffeb
	mov      r8, #0x50                ; 020F7AB8 5080a0e3
.loc_020F7ABC:
	ldr      r0, [r4]                 ; 020F7ABC 000094e5
	smulbb   r7, r6, r8               ; 020F7AC0 860867e1
	ldr      r0, [r0, #0x1c]          ; 020F7AC4 1c0090e5
	add      r0, r0, #0x30            ; 020F7AC8 300080e2
	add      r0, r0, r7               ; 020F7ACC 070080e0
	bl       CanvasClear              ; 020F7AD0 fe45feeb
	ldr      r0, [r4]                 ; 020F7AD4 000094e5
	ldr      r0, [r0, #0x1c]          ; 020F7AD8 1c0090e5
	add      r0, r0, #0x30            ; 020F7ADC 300080e2
	add      r0, r0, r7               ; 020F7AE0 070080e0
	bl       GfxResourceFree          ; 020F7AE4 cb45feeb
	add      r0, r6, #1               ; 020F7AE8 010086e2
	lsl      r0, r0, #0x10            ; 020F7AEC 0008a0e1
	asr      r6, r0, #0x10            ; 020F7AF0 4068a0e1
	cmp      r6, #0xa                 ; 020F7AF4 0a0056e3
	blt      .loc_020F7ABC            ; 020F7AF8 efffffba
	mov      r6, #0                   ; 020F7AFC 0060a0e3
.loc_020F7B00:
	ldr      r0, [r4]                 ; 020F7B00 000094e5
	ldr      r0, [r0, #0x1c]          ; 020F7B04 1c0090e5
	add      r0, r0, r6, lsl #2       ; 020F7B08 060180e0
	ldr      r0, [r0, #0x4b8]         ; 020F7B0C b80490e5
	bl       Sub_0208D7D4             ; 020F7B10 2f57feeb
	add      r0, r6, #1               ; 020F7B14 010086e2
	lsl      r0, r0, #0x10            ; 020F7B18 0008a0e1
	asr      r6, r0, #0x10            ; 020F7B1C 4068a0e1
	cmp      r6, #4                   ; 020F7B20 040056e3
	blt      .loc_020F7B00            ; 020F7B24 f5ffffba
	mov      r6, #0                   ; 020F7B28 0060a0e3
.loc_020F7B2C:
	ldr      r0, [r4]                 ; 020F7B2C 000094e5
	ldr      r0, [r0, #0x1c]          ; 020F7B30 1c0090e5
	add      r0, r0, r6, lsl #2       ; 020F7B34 060180e0
	ldr      r0, [r0, #0x4c8]         ; 020F7B38 c80490e5
	bl       Sub_0209AC68             ; 020F7B3C 498cfeeb
	add      r0, r6, #1               ; 020F7B40 010086e2
	lsl      r0, r0, #0x10            ; 020F7B44 0008a0e1
	asr      r6, r0, #0x10            ; 020F7B48 4068a0e1
	cmp      r6, #2                   ; 020F7B4C 020056e3
	blt      .loc_020F7B2C            ; 020F7B50 f5ffffba
	mov      r0, #1                   ; 020F7B54 0100a0e3
	bl       ResourceRefRelease       ; 020F7B58 9144feeb
	mov      r0, #3                   ; 020F7B5C 0300a0e3
	bl       ResourceRefRelease       ; 020F7B60 8f44feeb
	mov      r0, r5                   ; 020F7B64 0500a0e1
	bl       ResourceRefRelease       ; 020F7B68 8d44feeb
	ldr      r0, [r4]                 ; 020F7B6C 000094e5
	mov      r1, #0x11                ; 020F7B70 1110a0e3
	ldr      r3, [r0, #0x1c]          ; 020F7B74 1c3090e5
	mov      r0, #0x10                ; 020F7B78 1000a0e3
	str      r1, [sp]                 ; 020F7B7C 00108de5
	stmib    sp, {r0, r5}             ; 020F7B80 21008de9
	ldm      r3, {r0, r1}             ; 020F7B84 030093e8
	ldrsh    r2, [r3, #0x10]          ; 020F7B88 f021d3e1
	ldrsh    r3, [r3, #0x12]          ; 020F7B8C f231d3e1
	bl       GfxDrawClipped           ; 020F7B90 5716feeb
	ldr      r0, [r4]                 ; 020F7B94 000094e5
	ldr      r6, [r0, #0x1c]          ; 020F7B98 1c6090e5
	cmp      r6, #0                   ; 020F7B9C 000056e3
	beq      .loc_020F7BA8            ; 020F7BA0 0000000a
	bl       AllocCountDec            ; 020F7BA4 6109feeb
.loc_020F7BA8:
	ldr      r0, [pc, #0x18]          ; 020F7BA8 18009fe5
	mov      r1, r6                   ; 020F7BAC 0610a0e1
	ldr      r0, [r0]                 ; 020F7BB0 000090e5
	bl       HeapFree                 ; 020F7BB4 d0c2fceb
	str      r5, [r4]                 ; 020F7BB8 005084e5
	add      sp, sp, #0xc             ; 020F7BBC 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020F7BC0 f881bde8
	.word    0x0223B594          ; 020F7BC4
	.word    0x02173614          ; 020F7BC8


Sub_020F7BCC::
; References strings: "%4d/%4d" | "MAX LVL"
; Uses multiply instructions
; Contains a loop
; arm at 0x020F7BCC, 0xD0C bytes
; calls: ImageLoad, Sub_02087A48, Sub_020881FC, Thunk_02088E5C, SpeciesGetInfo, Sub_020CA7D4, Sub_020CA930, Sub_0208D780 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020F7BCC f84f2de9
	sub      sp, sp, #0xb8            ; 020F7BD0 b8d04de2
	ldr      r4, [pc, #0xcc4]         ; 020F7BD4 c44c9fe5
	mov      sb, #0                   ; 020F7BD8 0090a0e3
	ldr      r2, [r4]                 ; 020F7BDC 002094e5
	ldr      r0, [r2, #0x1c]          ; 020F7BE0 1c0092e5
	add      r0, r0, #0x400           ; 020F7BE4 010b80e2
	ldrsh    r1, [r0, #0xe4]          ; 020F7BE8 f41ed0e1
	cmp      r1, #0                   ; 020F7BEC 000051e3
	bne      .loc_020F826C            ; 020F7BF0 9d01001a
	mov      r6, sb                   ; 020F7BF4 0960a0e1
	mov      r1, #0x11                ; 020F7BF8 1110a0e3
	mov      r0, #0x10                ; 020F7BFC 1000a0e3
	strh     r6, [sp, #0x14]          ; 020F7C00 b461cde1
	strh     r6, [sp, #0x16]          ; 020F7C04 b661cde1
	strh     r1, [sp, #0x18]          ; 020F7C08 b811cde1
	strh     r0, [sp, #0x1a]          ; 020F7C0C ba01cde1
	ldr      r0, [r2, #0x1c]          ; 020F7C10 1c0092e5
	mov      r5, #0x6f                ; 020F7C14 6f50a0e3
	ldrsh    r1, [r0, #0x10]          ; 020F7C18 f011d0e1
	mov      r0, r5                   ; 020F7C1C 0500a0e1
	strh     r1, [sp, #0x10]          ; 020F7C20 b011cde1
	ldr      r1, [r2, #0x1c]          ; 020F7C24 1c1092e5
	ldrsh    r1, [r1, #0x12]          ; 020F7C28 f211d1e1
	strh     r1, [sp, #0x12]          ; 020F7C2C b211cde1
	bl       ImageLoad                ; 020F7C30 3c41feeb
	ldr      r0, [r4]                 ; 020F7C34 000094e5
	add      r1, sp, #0x14            ; 020F7C38 14108de2
	ldr      r7, [r0, #0x1c]          ; 020F7C3C 1c7090e5
	add      r0, sp, #0x10            ; 020F7C40 10008de2
	ldrsh    r3, [r7, #8]             ; 020F7C44 f830d7e1
	mov      r2, r5                   ; 020F7C48 0520a0e1
	and      r3, r3, #0xff            ; 020F7C4C ff3003e2
	str      r3, [sp]                 ; 020F7C50 00308de5
	str      r1, [sp, #4]             ; 020F7C54 04108de5
	str      r0, [sp, #8]             ; 020F7C58 08008de5
	ldrsh    r3, [r7, #0xe]           ; 020F7C5C fe30d7e1
	ldm      r7, {r0, r1}             ; 020F7C60 030097e8
	bl       Sub_02087A48             ; 020F7C64 773ffeeb
	mov      r0, r5                   ; 020F7C68 0500a0e1
	bl       Sub_020881FC             ; 020F7C6C 6241feeb
	ldr      r0, [r4]                 ; 020F7C70 000094e5
	sub      r7, r5, #0x70            ; 020F7C74 707045e2
	ldr      r1, [r0, #0x1c]          ; 020F7C78 1c1090e5
	mov      r3, #2                   ; 020F7C7C 0230a0e3
	ldrsh    r5, [r1, #0xe]           ; 020F7C80 fe50d1e1
	ldr      r1, [r1]                 ; 020F7C84 001091e5
	mov      r2, #7                   ; 020F7C88 0720a0e3
	str      r1, [sp, #0x88]          ; 020F7C8C 88108de5
	ldr      r8, [r0, #0x1c]          ; 020F7C90 1c8090e5
	add      r1, r5, #0xe             ; 020F7C94 0e1085e2
	ldr      r8, [r8, #4]             ; 020F7C98 048098e5
	lsl      r1, r1, #0x10            ; 020F7C9C 0118a0e1
	str      r8, [sp, #0x8c]          ; 020F7CA0 8c808de5
	str      r7, [sp, #0x94]          ; 020F7CA4 94708de5
	str      r6, [sp, #0x90]          ; 020F7CA8 90608de5
	ldr      r0, [r0, #0x1c]          ; 020F7CAC 1c0090e5
	asr      r5, r1, #0x10            ; 020F7CB0 4158a0e1
	ldrsh    r0, [r0, #8]             ; 020F7CB4 f800d0e1
	mov      r1, #8                   ; 020F7CB8 0810a0e3
	add      r7, sp, #0x88            ; 020F7CBC 88708de2
	and      r0, r0, #0xff            ; 020F7CC0 ff0000e2
	str      r2, [sp, #0xa0]          ; 020F7CC4 a0208de5
	str      r0, [sp, #0x98]          ; 020F7CC8 98008de5
	str      r3, [sp, #0x9c]          ; 020F7CCC 9c308de5
	strh     r6, [sp, #0xb0]          ; 020F7CD0 b06bcde1
	strh     r1, [sp, #0xa8]          ; 020F7CD4 b81acde1
	strh     r3, [sp, #0xaa]          ; 020F7CD8 ba3acde1
	mov      r8, #0x50                ; 020F7CDC 5080a0e3
.loc_020F7CE0:
	ldr      r0, [r4]                 ; 020F7CE0 000094e5
	str      r5, [sp, #0xa4]          ; 020F7CE4 a4508de5
	ldr      r2, [r0, #0x1c]          ; 020F7CE8 1c2090e5
	mov      r1, r7                   ; 020F7CEC 0710a0e1
	ldrsh    r2, [r2, #0x10]          ; 020F7CF0 f021d2e1
	add      r2, r2, #1               ; 020F7CF4 012082e2
	strh     r2, [sp, #0xac]          ; 020F7CF8 bc2acde1
	ldr      r2, [r0, #0x1c]          ; 020F7CFC 1c2090e5
	ldrsh    r2, [r2, #0x12]          ; 020F7D00 f221d2e1
	add      r2, r2, #5               ; 020F7D04 052082e2
	add      r2, r2, r6, lsl #1       ; 020F7D08 862082e0
	strh     r2, [sp, #0xae]          ; 020F7D0C be2acde1
	ldr      r0, [r0, #0x1c]          ; 020F7D10 1c0090e5
	add      r0, r0, #0x30            ; 020F7D14 300080e2
	smlabb   r0, r6, r8, r0           ; 020F7D18 860800e1
	bl       Thunk_02088E5C           ; 020F7D1C 4e44feeb
	add      r0, r6, #1               ; 020F7D20 010086e2
	lsl      r1, r0, #0x10            ; 020F7D24 0018a0e1
	ldrsh    r3, [sp, #0xa8]          ; 020F7D28 f83adde1
	ldrsh    r2, [sp, #0xaa]          ; 020F7D2C fa2adde1
	asr      r6, r1, #0x10            ; 020F7D30 4168a0e1
	cmp      r6, #5                   ; 020F7D34 050056e3
	smulbb   r0, r3, r2               ; 020F7D38 830260e1
	lsl      r0, r0, #0x10            ; 020F7D3C 0008a0e1
	add      r0, r5, r0, asr #16      ; 020F7D40 400885e0
	lsl      r0, r0, #0x10            ; 020F7D44 0008a0e1
	asr      r5, r0, #0x10            ; 020F7D48 4058a0e1
	blt      .loc_020F7CE0            ; 020F7D4C e3ffffba
	mov      r1, #7                   ; 020F7D50 0710a0e3
	mov      r0, #2                   ; 020F7D54 0200a0e3
	strh     r1, [sp, #0xa8]          ; 020F7D58 b81acde1
	strh     r0, [sp, #0xaa]          ; 020F7D5C ba0acde1
	mov      r7, #0                   ; 020F7D60 0070a0e3
	add      r6, sp, #0x88            ; 020F7D64 88608de2
	mov      r8, #0x50                ; 020F7D68 5080a0e3
.loc_020F7D6C:
	ldr      r0, [r4]                 ; 020F7D6C 000094e5
	str      r5, [sp, #0xa4]          ; 020F7D70 a4508de5
	ldr      r1, [r0, #0x1c]          ; 020F7D74 1c1090e5
	add      r2, r7, #5               ; 020F7D78 052087e2
	ldrsh    r3, [r1, #0x10]          ; 020F7D7C f031d1e1
	mov      r1, r6                   ; 020F7D80 0610a0e1
	add      r3, r3, #9               ; 020F7D84 093083e2
	strh     r3, [sp, #0xac]          ; 020F7D88 bc3acde1
	ldr      r3, [r0, #0x1c]          ; 020F7D8C 1c3090e5
	ldrsh    r3, [r3, #0x12]          ; 020F7D90 f231d3e1
	add      r3, r3, #5               ; 020F7D94 053083e2
	add      r3, r3, r7, lsl #1       ; 020F7D98 873083e0
	strh     r3, [sp, #0xae]          ; 020F7D9C be3acde1
	ldr      r0, [r0, #0x1c]          ; 020F7DA0 1c0090e5
	add      r0, r0, #0x30            ; 020F7DA4 300080e2
	mla      r0, r2, r8, r0           ; 020F7DA8 920820e0
	bl       Thunk_02088E5C           ; 020F7DAC 2a44feeb
	add      r0, r7, #1               ; 020F7DB0 010087e2
	lsl      r1, r0, #0x10            ; 020F7DB4 0018a0e1
	ldrsh    r3, [sp, #0xa8]          ; 020F7DB8 f83adde1
	ldrsh    r2, [sp, #0xaa]          ; 020F7DBC fa2adde1
	asr      r7, r1, #0x10            ; 020F7DC0 4178a0e1
	cmp      r7, #5                   ; 020F7DC4 050057e3
	smulbb   r0, r3, r2               ; 020F7DC8 830260e1
	lsl      r0, r0, #0x10            ; 020F7DCC 0008a0e1
	add      r0, r5, r0, asr #16      ; 020F7DD0 400885e0
	lsl      r0, r0, #0x10            ; 020F7DD4 0008a0e1
	asr      r5, r0, #0x10            ; 020F7DD8 4058a0e1
	blt      .loc_020F7D6C            ; 020F7DDC e2ffffba
	ldr      r0, [r4]                 ; 020F7DE0 000094e5
	mov      r2, #0x61                ; 020F7DE4 6120a0e3
	ldr      r0, [r0, #0x1c]          ; 020F7DE8 1c0090e5
	ldr      r1, [r4]                 ; 020F7DEC 001094e5
	ldr      r0, [r0]                 ; 020F7DF0 000090e5
	mov      r6, #0                   ; 020F7DF4 0060a0e3
	cmp      r0, #1                   ; 020F7DF8 010050e3
	mov      r0, #0x20                ; 020F7DFC 2000a0e3
	str      r2, [sp, #0x64]          ; 020F7E00 64208de5
	strb     r0, [sp, #0x7c]          ; 020F7E04 7c00cde5
	ldr      r0, [r1, #0x1c]          ; 020F7E08 1c0091e5
	moveq    r6, #1                   ; 020F7E0C 0160a003
	ldr      r0, [r0, #4]             ; 020F7E10 040090e5
	strb     r0, [sp, #0x7d]          ; 020F7E14 7d00cde5
	ldr      r0, [r1, #0x1c]          ; 020F7E18 1c0091e5
	ldr      r0, [r0, #0x14]          ; 020F7E1C 140090e5
	ldrsh    r0, [r0, #0xc]           ; 020F7E20 fc00d0e1
	bl       SpeciesGetInfo           ; 020F7E24 6bd2feeb
	ldr      r3, [r4]                 ; 020F7E28 003094e5
	mov      r5, r0                   ; 020F7E2C 0050a0e1
	ldr      r1, [r3, #0x1c]          ; 020F7E30 1c1093e5
	add      r8, sp, #0x64            ; 020F7E34 64808de2
	ldrsh    r1, [r1, #0x10]          ; 020F7E38 f011d1e1
	mov      r7, #0x37                ; 020F7E3C 3770a0e3
	mov      r2, r6                   ; 020F7E40 0620a0e1
	lsl      r0, r1, #3               ; 020F7E44 8101a0e1
	add      r0, r0, #0x46            ; 020F7E48 460080e2
	str      r0, [sp, #0x68]          ; 020F7E4C 68008de5
	ldr      r0, [r3, #0x1c]          ; 020F7E50 1c0093e5
	mov      r1, r7                   ; 020F7E54 0710a0e1
	ldrsh    r0, [r0, #0x12]          ; 020F7E58 f201d0e1
	lsl      r0, r0, #3               ; 020F7E5C 8001a0e1
	add      r0, r0, #0x18            ; 020F7E60 180080e2
	str      r0, [sp, #0x6c]          ; 020F7E64 6c008de5
	ldr      r0, [r3, #0x1c]          ; 020F7E68 1c0093e5
	str      sb, [sp]                 ; 020F7E6C 00908de5
	str      r8, [sp, #4]             ; 020F7E70 04808de5
	ldrsh    r3, [r0, #0xa]           ; 020F7E74 fa30d0e1
	add      r0, r0, #0x1c            ; 020F7E78 1c0080e2
	and      r3, r3, #0xff            ; 020F7E7C ff3003e2
	bl       Sub_020CA7D4             ; 020F7E80 534affeb
	ldr      r1, [r4]                 ; 020F7E84 001094e5
	ldr      r0, [r5]                 ; 020F7E88 000095e5
	ldr      r2, [r1, #0x1c]          ; 020F7E8C 1c2091e5
	ldrsb    r1, [r0, #2]             ; 020F7E90 d210d0e1
	add      r0, r2, #0x1c            ; 020F7E94 1c0082e2
	add      r1, r1, #0x18            ; 020F7E98 181081e2
	bl       Sub_020CA930             ; 020F7E9C a34affeb
	ldr      r0, [r4]                 ; 020F7EA0 000094e5
	mov      r1, r7                   ; 020F7EA4 0710a0e1
	ldr      r3, [r0, #0x1c]          ; 020F7EA8 1c3090e5
	mov      r2, r6                   ; 020F7EAC 0620a0e1
	ldrsh    r3, [r3, #0x10]          ; 020F7EB0 f031d3e1
	lsl      r3, r3, #3               ; 020F7EB4 8331a0e1
	add      r3, r3, #0x56            ; 020F7EB8 563083e2
	str      r3, [sp, #0x68]          ; 020F7EBC 68308de5
	ldr      r3, [r0, #0x1c]          ; 020F7EC0 1c3090e5
	ldrsh    r3, [r3, #0x12]          ; 020F7EC4 f231d3e1
	lsl      r3, r3, #3               ; 020F7EC8 8331a0e1
	add      r3, r3, #0x18            ; 020F7ECC 183083e2
	str      r3, [sp, #0x6c]          ; 020F7ED0 6c308de5
	ldr      r3, [r0, #0x1c]          ; 020F7ED4 1c3090e5
	str      sb, [sp]                 ; 020F7ED8 00908de5
	str      r8, [sp, #4]             ; 020F7EDC 04808de5
	add      r0, r3, #0x20            ; 020F7EE0 200083e2
	ldrsh    r3, [r3, #0xa]           ; 020F7EE4 fa30d3e1
	and      r3, r3, #0xff            ; 020F7EE8 ff3003e2
	bl       Sub_020CA7D4             ; 020F7EEC 384affeb
	ldr      r0, [r5]                 ; 020F7EF0 000095e5
	ldr      r2, [r4]                 ; 020F7EF4 002094e5
	ldrsb    r1, [r0, #3]             ; 020F7EF8 d310d0e1
	ldr      r0, [r2, #0x1c]          ; 020F7EFC 1c0092e5
	add      r0, r0, #0x20            ; 020F7F00 200080e2
	bl       Sub_020CA930             ; 020F7F04 894affeb
	ldr      r3, [r4]                 ; 020F7F08 003094e5
	ldr      r1, [pc, #0x990]         ; 020F7F0C 90199fe5
	ldr      r0, [r3, #0x1c]          ; 020F7F10 1c0093e5
	mov      r2, r6                   ; 020F7F14 0620a0e1
	ldrsh    r0, [r0, #0x10]          ; 020F7F18 f001d0e1
	lsl      r0, r0, #3               ; 020F7F1C 8001a0e1
	add      r0, r0, #0xe             ; 020F7F20 0e0080e2
	str      r0, [sp, #0x68]          ; 020F7F24 68008de5
	ldr      r0, [r3, #0x1c]          ; 020F7F28 1c0093e5
	ldrsh    r0, [r0, #0x12]          ; 020F7F2C f201d0e1
	lsl      r0, r0, #3               ; 020F7F30 8001a0e1
	str      r0, [sp, #0x6c]          ; 020F7F34 6c008de5
	ldr      r3, [r3, #0x1c]          ; 020F7F38 1c3093e5
	str      sb, [sp]                 ; 020F7F3C 00908de5
	str      r8, [sp, #4]             ; 020F7F40 04808de5
	add      r0, r3, #0x24            ; 020F7F44 240083e2
	ldrsh    r3, [r3, #0xa]           ; 020F7F48 fa30d3e1
	add      r3, r3, #3               ; 020F7F4C 033083e2
	and      r3, r3, #0xff            ; 020F7F50 ff3003e2
	bl       Sub_020CA7D4             ; 020F7F54 1e4affeb
	mov      r8, #1                   ; 020F7F58 0180a0e3
	mov      r7, #4                   ; 020F7F5C 0470a0e3
	mov      r0, #2                   ; 020F7F60 0200a0e3
	ldr      r1, [r4]                 ; 020F7F64 001094e5
	str      sb, [sp, #0x44]          ; 020F7F68 44908de5
	str      r8, [sp, #0x40]          ; 020F7F6C 40808de5
	str      r7, [sp, #0x4c]          ; 020F7F70 4c708de5
	str      r0, [sp, #0x48]          ; 020F7F74 48008de5
	ldr      r0, [r1, #0x1c]          ; 020F7F78 1c0091e5
	mov      r6, #8                   ; 020F7F7C 0860a0e3
	ldrsh    r2, [r0, #0x10]          ; 020F7F80 f021d0e1
	add      r5, sp, #0x40            ; 020F7F84 40508de2
	mov      r0, r5                   ; 020F7F88 0500a0e1
	lsl      r2, r2, #3               ; 020F7F8C 8221a0e1
	add      r2, r2, #6               ; 020F7F90 062082e2
	str      r2, [sp, #0x50]          ; 020F7F94 50208de5
	ldr      r2, [r1, #0x1c]          ; 020F7F98 1c2091e5
	ldrsh    r2, [r2, #0x12]          ; 020F7F9C f221d2e1
	lsl      r2, r2, #3               ; 020F7FA0 8221a0e1
	add      r2, r2, #8               ; 020F7FA4 082082e2
	str      r6, [sp, #0x58]          ; 020F7FA8 58608de5
	str      r2, [sp, #0x54]          ; 020F7FAC 54208de5
	ldr      r2, [r1, #0x1c]          ; 020F7FB0 1c2091e5
	ldr      r2, [r2, #4]             ; 020F7FB4 042092e5
	and      r2, r2, #0xff            ; 020F7FB8 ff2002e2
	str      r2, [sp, #0x5c]          ; 020F7FBC 5c208de5
	ldr      r1, [r1, #0x1c]          ; 020F7FC0 1c1091e5
	ldrsh    r1, [r1, #0xa]           ; 020F7FC4 fa10d1e1
	add      r1, r1, #2               ; 020F7FC8 021081e2
	and      r1, r1, #0xff            ; 020F7FCC ff1001e2
	str      r1, [sp, #0x60]          ; 020F7FD0 60108de5
	bl       Sub_0208D780             ; 020F7FD4 e955feeb
	ldr      r1, [r4]                 ; 020F7FD8 001094e5
	ldr      r1, [r1, #0x1c]          ; 020F7FDC 1c1091e5
	str      r0, [r1, #0x4b8]         ; 020F7FE0 b80481e5
	ldr      r0, [r4]                 ; 020F7FE4 000094e5
	ldr      r1, [r0, #0x1c]          ; 020F7FE8 1c1090e5
	ldr      r0, [r1, #0x4b8]         ; 020F7FEC b80491e5
	ldr      r1, [r1, #0x14]          ; 020F7FF0 141091e5
	add      r1, r1, #0xe             ; 020F7FF4 0e1081e2
	bl       Sub_0208D950             ; 020F7FF8 5456feeb
	mov      r0, #3                   ; 020F7FFC 0300a0e3
	str      r0, [sp, #0x4c]          ; 020F8000 4c008de5
	ldr      r1, [r4]                 ; 020F8004 001094e5
	str      r8, [sp, #0x40]          ; 020F8008 40808de5
	str      r8, [sp, #0x44]          ; 020F800C 44808de5
	str      r8, [sp, #0x48]          ; 020F8010 48808de5
	ldr      r2, [r1, #0x1c]          ; 020F8014 1c2091e5
	mov      r0, r5                   ; 020F8018 0500a0e1
	ldrsh    r2, [r2, #0x10]          ; 020F801C f021d2e1
	lsl      r2, r2, #3               ; 020F8020 8221a0e1
	add      r2, r2, #0x5a            ; 020F8024 5a2082e2
	str      r2, [sp, #0x50]          ; 020F8028 50208de5
	ldr      r2, [r1, #0x1c]          ; 020F802C 1c2091e5
	ldrsh    r2, [r2, #0x12]          ; 020F8030 f221d2e1
	lsl      r2, r2, #3               ; 020F8034 8221a0e1
	add      r2, r2, #0xf             ; 020F8038 0f2082e2
	str      r2, [sp, #0x54]          ; 020F803C 54208de5
	ldr      r1, [r1, #0x1c]          ; 020F8040 1c1091e5
	ldrsh    r1, [r1, #0xa]           ; 020F8044 fa10d1e1
	add      r1, r1, #2               ; 020F8048 021081e2
	and      r1, r1, #0xff            ; 020F804C ff1001e2
	str      r1, [sp, #0x60]          ; 020F8050 60108de5
	bl       Sub_0208D780             ; 020F8054 c955feeb
	ldr      r2, [r4]                 ; 020F8058 002094e5
	; ptr 0x0215B0FC
	ldr      r1, [pc, #0x844]         ; 020F805C 44189fe5
	ldr      r2, [r2, #0x1c]          ; 020F8060 1c2092e5
	str      r0, [r2, #0x4bc]         ; 020F8064 bc0482e5
	ldr      r0, [r4]                 ; 020F8068 000094e5
	ldr      r2, [r0, #0x1c]          ; 020F806C 1c2090e5
	ldr      r0, [r2, #0x4bc]         ; 020F8070 bc0492e5
	ldr      r2, [r2, #0x14]          ; 020F8074 142092e5
	ldrsb    r2, [r2, #0x3c]          ; 020F8078 dc23d2e1
	bl       Sub_0208D8E0             ; 020F807C 1756feeb
	add      sl, sp, #0x1c            ; 020F8080 1ca08de2
	ldr      r1, [r4]                 ; 020F8084 001094e5
	str      r8, [sp, #0x1c]          ; 020F8088 1c808de5
	str      sb, [sp, #0x20]          ; 020F808C 20908de5
	ldr      r2, [r1, #0x1c]          ; 020F8090 1c2091e5
	mov      r0, sl                   ; 020F8094 0a00a0e1
	ldrsh    r2, [r2, #0xa]           ; 020F8098 fa20d2e1
	add      r2, r2, #4               ; 020F809C 042082e2
	str      r7, [sp, #0x28]          ; 020F80A0 28708de5
	strb     r2, [sp, #0x24]          ; 020F80A4 2420cde5
	ldr      r2, [r1, #0x1c]          ; 020F80A8 1c2091e5
	ldrsh    r2, [r2, #0x10]          ; 020F80AC f021d2e1
	lsl      r2, r2, #3               ; 020F80B0 8221a0e1
	add      r2, r2, #0x1e            ; 020F80B4 1e2082e2
	str      r2, [sp, #0x2c]          ; 020F80B8 2c208de5
	ldr      r2, [r1, #0x1c]          ; 020F80BC 1c2091e5
	ldrsh    r2, [r2, #0x12]          ; 020F80C0 f221d2e1
	lsl      r2, r2, #3               ; 020F80C4 8221a0e1
	add      r2, r2, #0x18            ; 020F80C8 182082e2
	strb     r6, [sp, #0x34]          ; 020F80CC 3460cde5
	strb     r8, [sp, #0x35]          ; 020F80D0 3580cde5
	str      r2, [sp, #0x30]          ; 020F80D4 30208de5
	ldr      r2, [r1, #0x1c]          ; 020F80D8 1c2091e5
	ldr      r2, [r2, #0x14]          ; 020F80DC 142092e5
	ldrsh    r2, [r2, #0x28]          ; 020F80E0 f822d2e1
	str      r2, [sp, #0x38]          ; 020F80E4 38208de5
	ldr      r1, [r1, #0x1c]          ; 020F80E8 1c1091e5
	ldr      r1, [r1, #0x14]          ; 020F80EC 141091e5
	ldrsh    r1, [r1, #0x2a]          ; 020F80F0 fa12d1e1
	str      r1, [sp, #0x3c]          ; 020F80F4 3c108de5
	bl       BarCreate                ; 020F80F8 cb8afeeb
	ldr      r1, [r4]                 ; 020F80FC 001094e5
	ldr      r1, [r1, #0x1c]          ; 020F8100 1c1091e5
	str      r0, [r1, #0x4c8]         ; 020F8104 c80481e5
	ldr      r1, [r4]                 ; 020F8108 001094e5
	str      r8, [sp, #0x20]          ; 020F810C 20808de5
	ldr      r2, [r1, #0x1c]          ; 020F8110 1c2091e5
	mov      r0, sl                   ; 020F8114 0a00a0e1
	ldrsh    r2, [r2, #0x10]          ; 020F8118 f021d2e1
	lsl      r2, r2, #3               ; 020F811C 8221a0e1
	add      r2, r2, #0x56            ; 020F8120 562082e2
	str      r2, [sp, #0x2c]          ; 020F8124 2c208de5
	ldr      r2, [r1, #0x1c]          ; 020F8128 1c2091e5
	ldr      r2, [r2, #0x14]          ; 020F812C 142092e5
	ldrsh    r2, [r2, #0x2c]          ; 020F8130 fc22d2e1
	str      r2, [sp, #0x38]          ; 020F8134 38208de5
	ldr      r1, [r1, #0x1c]          ; 020F8138 1c1091e5
	ldr      r1, [r1, #0x14]          ; 020F813C 141091e5
	ldrsh    r1, [r1, #0x2e]          ; 020F8140 fe12d1e1
	str      r1, [sp, #0x3c]          ; 020F8144 3c108de5
	bl       BarCreate                ; 020F8148 b78afeeb
	ldr      r1, [r4]                 ; 020F814C 001094e5
	ldr      r1, [r1, #0x1c]          ; 020F8150 1c1091e5
	str      r0, [r1, #0x4cc]         ; 020F8154 cc0481e5
	ldr      r1, [r4]                 ; 020F8158 001094e5
	str      r8, [sp, #0x40]          ; 020F815C 40808de5
	str      sb, [sp, #0x44]          ; 020F8160 44908de5
	str      sb, [sp, #0x48]          ; 020F8164 48908de5
	str      r8, [sp, #0x4c]          ; 020F8168 4c808de5
	ldr      r2, [r1, #0x1c]          ; 020F816C 1c2091e5
	mov      r0, r5                   ; 020F8170 0500a0e1
	ldrsh    r2, [r2, #0x10]          ; 020F8174 f021d2e1
	lsl      r2, r2, #3               ; 020F8178 8221a0e1
	add      r2, r2, #0x1a            ; 020F817C 1a2082e2
	str      r2, [sp, #0x50]          ; 020F8180 50208de5
	ldr      r2, [r1, #0x1c]          ; 020F8184 1c2091e5
	ldrsh    r2, [r2, #0x12]          ; 020F8188 f221d2e1
	lsl      r2, r2, #3               ; 020F818C 8221a0e1
	add      r2, r2, #0x20            ; 020F8190 202082e2
	str      r6, [sp, #0x58]          ; 020F8194 58608de5
	str      r2, [sp, #0x54]          ; 020F8198 54208de5
	ldr      r2, [r1, #0x1c]          ; 020F819C 1c2091e5
	ldr      r2, [r2, #4]             ; 020F81A0 042092e5
	and      r2, r2, #0xff            ; 020F81A4 ff2002e2
	str      r2, [sp, #0x5c]          ; 020F81A8 5c208de5
	ldr      r1, [r1, #0x1c]          ; 020F81AC 1c1091e5
	ldrsh    r1, [r1, #0xa]           ; 020F81B0 fa10d1e1
	add      r1, r1, #2               ; 020F81B4 021081e2
	and      r1, r1, #0xff            ; 020F81B8 ff1001e2
	str      r1, [sp, #0x60]          ; 020F81BC 60108de5
	bl       Sub_0208D780             ; 020F81C0 6e55feeb
	ldr      r2, [r4]                 ; 020F81C4 002094e5
	; string "%4d/%4d"
	ldr      r1, [pc, #0x6dc]         ; 020F81C8 dc169fe5
	ldr      r2, [r2, #0x1c]          ; 020F81CC 1c2092e5
	str      r0, [r2, #0x4c0]         ; 020F81D0 c00482e5
	ldr      r0, [r4]                 ; 020F81D4 000094e5
	ldr      r0, [r0, #0x1c]          ; 020F81D8 1c0090e5
	ldr      r3, [r0, #0x14]          ; 020F81DC 143090e5
	ldr      r0, [r0, #0x4c0]         ; 020F81E0 c00490e5
	ldrsh    r2, [r3, #0x28]          ; 020F81E4 f822d3e1
	ldrsh    r3, [r3, #0x2a]          ; 020F81E8 fa32d3e1
	bl       Sub_0208D8E0             ; 020F81EC bb55feeb
	ldr      r1, [r4]                 ; 020F81F0 001094e5
	mov      r0, r5                   ; 020F81F4 0500a0e1
	ldr      r1, [r1, #0x1c]          ; 020F81F8 1c1091e5
	ldrsh    r1, [r1, #0x10]          ; 020F81FC f011d1e1
	lsl      r1, r1, #3               ; 020F8200 8111a0e1
	add      r1, r1, #0x52            ; 020F8204 521081e2
	str      r1, [sp, #0x50]          ; 020F8208 50108de5
	bl       Sub_0208D780             ; 020F820C 5b55feeb
	ldr      r2, [r4]                 ; 020F8210 002094e5
	; string "%4d/%4d"
	ldr      r1, [pc, #0x694]         ; 020F8214 94169fe5
	ldr      r2, [r2, #0x1c]          ; 020F8218 1c2092e5
	str      r0, [r2, #0x4c4]         ; 020F821C c40482e5
	ldr      r0, [r4]                 ; 020F8220 000094e5
	ldr      r0, [r0, #0x1c]          ; 020F8224 1c0090e5
	ldr      r3, [r0, #0x14]          ; 020F8228 143090e5
	ldr      r0, [r0, #0x4c4]         ; 020F822C c40490e5
	ldrsh    r2, [r3, #0x2c]          ; 020F8230 fc22d3e1
	ldrsh    r3, [r3, #0x2e]          ; 020F8234 fe32d3e1
	bl       Sub_0208D8E0             ; 020F8238 a855feeb
	ldr      r0, [r4]                 ; 020F823C 000094e5
	add      sp, sp, #0xb8            ; 020F8240 b8d08de2
	ldr      r0, [r0, #0x1c]          ; 020F8244 1c0090e5
	add      r0, r0, #0x400           ; 020F8248 010b80e2
	strh     r8, [r0, #0xe6]          ; 020F824C b68ec0e1
	ldr      r0, [r4]                 ; 020F8250 000094e5
	ldr      r0, [r0, #0x1c]          ; 020F8254 1c0090e5
	add      r0, r0, #0x400           ; 020F8258 010b80e2
	ldrsh    r1, [r0, #0xe4]          ; 020F825C f41ed0e1
	add      r1, r1, #1               ; 020F8260 011081e2
	strh     r1, [r0, #0xe4]          ; 020F8264 b41ec0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F8268 f88fbde8
.loc_020F826C:
	cmp      r1, #1                   ; 020F826C 010051e3
	addne    sp, sp, #0xb8            ; 020F8270 b8d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F8274 f88fbd18
	ldrsh    r1, [r0, #0xe6]          ; 020F8278 f61ed0e1
	cmp      r1, #0                   ; 020F827C 000051e3
	addeq    sp, sp, #0xb8            ; 020F8280 b8d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F8284 f88fbd08
	mov      r6, sb                   ; 020F8288 0960a0e1
	strh     r6, [r0, #0xe6]          ; 020F828C b66ec0e1
	ldr      r0, [r4]                 ; 020F8290 000094e5
	ldr      r0, [r0, #0x1c]          ; 020F8294 1c0090e5
	ldr      r0, [r0, #0x14]          ; 020F8298 140090e5
	cmp      r0, #0                   ; 020F829C 000050e3
	addeq    sp, sp, #0xb8            ; 020F82A0 b8d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F82A4 f88fbd08
	ldr      r5, [pc, #0x5f0]         ; 020F82A8 f0559fe5
	mov      r7, #0x50                ; 020F82AC 5070a0e3
.loc_020F82B0:
	ldr      r0, [r4]                 ; 020F82B0 000094e5
	ldr      r0, [r0, #0x1c]          ; 020F82B4 1c0090e5
	add      r0, r0, #0x30            ; 020F82B8 300080e2
	smlabb   r0, r6, r7, r0           ; 020F82BC 860700e1
	bl       CanvasClear              ; 020F82C0 0244feeb
	add      r0, r6, #1               ; 020F82C4 010086e2
	lsl      r0, r0, #0x10            ; 020F82C8 0008a0e1
	asr      r6, r0, #0x10            ; 020F82CC 4068a0e1
	cmp      r6, #0xa                 ; 020F82D0 0a0056e3
	blt      .loc_020F82B0            ; 020F82D4 f5ffffba
	ldr      r0, [r5]                 ; 020F82D8 000095e5
	ldr      r0, [r0, #0x1c]          ; 020F82DC 1c0090e5
	ldr      r0, [r0, #0x14]          ; 020F82E0 140090e5
	ldrsh    r0, [r0, #0xc]           ; 020F82E4 fc00d0e1
	bl       SpeciesGetInfo           ; 020F82E8 3ad1feeb
	ldr      r1, [r5]                 ; 020F82EC 001095e5
	mov      r4, r0                   ; 020F82F0 0040a0e1
	ldr      r0, [r1, #0x1c]          ; 020F82F4 1c0091e5
	ldr      r1, [r0, #0x14]          ; 020F82F8 141090e5
	ldr      r0, [r0, #0x4b8]         ; 020F82FC b80490e5
	add      r1, r1, #0xe             ; 020F8300 0e1081e2
	bl       Sub_0208D950             ; 020F8304 9155feeb
	ldr      r0, [r5]                 ; 020F8308 000095e5
	; ptr 0x0215B110
	ldr      r1, [pc, #0x5a0]         ; 020F830C a0159fe5
	ldr      r2, [r0, #0x1c]          ; 020F8310 1c2090e5
	ldr      r0, [r2, #0x4bc]         ; 020F8314 bc0492e5
	ldr      r2, [r2, #0x14]          ; 020F8318 142092e5
	ldrsb    r2, [r2, #0x3c]          ; 020F831C dc23d2e1
	bl       Sub_0208D8E0             ; 020F8320 6e55feeb
	ldr      r1, [r5]                 ; 020F8324 001095e5
	ldr      r0, [r4]                 ; 020F8328 000094e5
	ldr      r2, [r1, #0x1c]          ; 020F832C 1c2091e5
	ldrsb    r1, [r0, #2]             ; 020F8330 d210d0e1
	add      r0, r2, #0x1c            ; 020F8334 1c0082e2
	add      r1, r1, #0x18            ; 020F8338 181081e2
	bl       Sub_020CA930             ; 020F833C 7b49ffeb
	ldr      r0, [r4]                 ; 020F8340 000094e5
	ldr      r2, [r5]                 ; 020F8344 002095e5
	ldrsb    r1, [r0, #3]             ; 020F8348 d310d0e1
	ldr      r0, [r2, #0x1c]          ; 020F834C 1c0092e5
	add      r0, r0, #0x20            ; 020F8350 200080e2
	bl       Sub_020CA930             ; 020F8354 7549ffeb
	ldr      r0, [r5]                 ; 020F8358 000095e5
	; string "%4d/%4d"
	ldr      r1, [pc, #0x554]         ; 020F835C 54159fe5
	ldr      r0, [r0, #0x1c]          ; 020F8360 1c0090e5
	ldr      r3, [r0, #0x14]          ; 020F8364 143090e5
	ldr      r0, [r0, #0x4c0]         ; 020F8368 c00490e5
	ldrsh    r2, [r3, #0x28]          ; 020F836C f822d3e1
	ldrsh    r3, [r3, #0x2a]          ; 020F8370 fa32d3e1
	bl       Sub_0208D8E0             ; 020F8374 5955feeb
	ldr      r0, [r5]                 ; 020F8378 000095e5
	; string "%4d/%4d"
	ldr      r1, [pc, #0x538]         ; 020F837C 38159fe5
	ldr      r0, [r0, #0x1c]          ; 020F8380 1c0090e5
	ldr      r3, [r0, #0x14]          ; 020F8384 143090e5
	ldr      r0, [r0, #0x4c4]         ; 020F8388 c40490e5
	ldrsh    r2, [r3, #0x2c]          ; 020F838C fc22d3e1
	ldrsh    r3, [r3, #0x2e]          ; 020F8390 fe32d3e1
	bl       Sub_0208D8E0             ; 020F8394 5155feeb
	ldr      r0, [r5]                 ; 020F8398 000095e5
	mov      r6, #0                   ; 020F839C 0060a0e3
	ldr      r1, [r0, #0x1c]          ; 020F83A0 1c1090e5
	mov      r2, r6                   ; 020F83A4 0620a0e1
	ldr      r0, [r1, #0x4c8]         ; 020F83A8 c80491e5
	ldr      r1, [r1, #0x14]          ; 020F83AC 141091e5
	ldrsh    r1, [r1, #0x28]          ; 020F83B0 f812d1e1
	bl       BarSet                   ; 020F83B4 368afeeb
	ldr      r0, [r5]                 ; 020F83B8 000095e5
	mov      r2, r6                   ; 020F83BC 0620a0e1
	ldr      r1, [r0, #0x1c]          ; 020F83C0 1c1090e5
	ldr      r0, [r1, #0x4cc]         ; 020F83C4 cc0491e5
	ldr      r1, [r1, #0x14]          ; 020F83C8 141091e5
	ldrsh    r1, [r1, #0x2c]          ; 020F83CC fc12d1e1
	bl       BarSet                   ; 020F83D0 2f8afeeb
	ldr      r0, [r5]                 ; 020F83D4 000095e5
	ldr      r1, [r0, #0x1c]          ; 020F83D8 1c1090e5
	ldr      r0, [r1, #0x4c8]         ; 020F83DC c80491e5
	ldr      r1, [r1, #0x14]          ; 020F83E0 141091e5
	ldrsh    r1, [r1, #0x2a]          ; 020F83E4 fa12d1e1
	bl       Sub_0209ADB4             ; 020F83E8 718afeeb
	ldr      r0, [r5]                 ; 020F83EC 000095e5
	ldr      r1, [r0, #0x1c]          ; 020F83F0 1c1090e5
	ldr      r0, [r1, #0x4cc]         ; 020F83F4 cc0491e5
	ldr      r1, [r1, #0x14]          ; 020F83F8 141091e5
	ldrsh    r1, [r1, #0x2e]          ; 020F83FC fe12d1e1
	bl       Sub_0209ADB4             ; 020F8400 6b8afeeb
	ldr      r0, [r5]                 ; 020F8404 000095e5
	ldr      r0, [r0, #0x1c]          ; 020F8408 1c0090e5
	add      r0, r0, #0x28            ; 020F840C 280080e2
	bl       Sub_020CA8C8             ; 020F8410 2c49ffeb
	ldr      r0, [r5]                 ; 020F8414 000095e5
	ldr      r0, [r0, #0x1c]          ; 020F8418 1c0090e5
	add      r0, r0, #0x2c            ; 020F841C 2c0080e2
	bl       Sub_020CA8C8             ; 020F8420 2849ffeb
	ldr      r0, [r5]                 ; 020F8424 000095e5
	ldr      r1, [r0, #0x1c]          ; 020F8428 1c1090e5
	ldrsh    r0, [r1, #0xc]           ; 020F842C fc00d1e1
	cmp      r0, #0                   ; 020F8430 000050e3
	blt      .loc_020F85B0            ; 020F8434 5d0000ba
	ldr      r0, [r1, #0x14]          ; 020F8438 140091e5
	cmp      r0, #0                   ; 020F843C 000050e3
	beq      .loc_020F85B0            ; 020F8440 5a00000a
	ldrsh    r0, [r0, #0xc]           ; 020F8444 fc00d0e1
	bl       SpeciesGetInfo           ; 020F8448 e2d0feeb
	ldr      r1, [r5]                 ; 020F844C 001095e5
	mov      r7, r0                   ; 020F8450 0070a0e1
	ldr      r0, [r1, #0x1c]          ; 020F8454 1c0091e5
	mov      r1, #0x61                ; 020F8458 6110a0e3
	ldr      r0, [r0]                 ; 020F845C 000090e5
	cmp      r0, #1                   ; 020F8460 010050e3
	mov      r0, #0x20                ; 020F8464 2000a0e3
	str      r1, [sp, #0x64]          ; 020F8468 64108de5
	strb     r0, [sp, #0x7c]          ; 020F846C 7c00cde5
	ldr      r2, [r5]                 ; 020F8470 002095e5
	add      r1, sp, #0xc             ; 020F8474 0c108de2
	ldr      r0, [r2, #0x1c]          ; 020F8478 1c0092e5
	moveq    r6, #1                   ; 020F847C 0160a003
	ldr      r0, [r0, #4]             ; 020F8480 040090e5
	add      r0, r0, #1               ; 020F8484 010080e2
	strb     r0, [sp, #0x7d]          ; 020F8488 7d00cde5
	ldr      r0, [r2, #0x1c]          ; 020F848C 1c0092e5
	ldr      r0, [r0, #0x14]          ; 020F8490 140090e5
	ldrsh    r0, [r0, #0xc]           ; 020F8494 fc00d0e1
	bl       Sub_020C8590             ; 020F8498 3c40ffeb
	cmp      r0, #0                   ; 020F849C 000050e3
	strhne   sb, [sp, #0xe]           ; 020F84A0 be90cd11
	ldrshne  r0, [sp, #0xe]           ; 020F84A4 fe00dd11
	strhne   r0, [sp, #0xc]           ; 020F84A8 bc00cd11
	ldr      r1, [r7, #4]             ; 020F84AC 041097e5
	ldrsh    r0, [r1, #6]             ; 020F84B0 f600d1e1
	cmp      r0, #0                   ; 020F84B4 000050e3
	blt      .loc_020F84F8            ; 020F84B8 0e0000ba
	ldrsh    r1, [sp, #0xc]           ; 020F84BC fc10dde1
	ldrsh    r0, [sp, #0xe]           ; 020F84C0 fe00dde1
	add      r4, sp, #0x64            ; 020F84C4 64408de2
	add      r1, r1, #0xd0            ; 020F84C8 d01081e2
	add      r0, r0, #0x40            ; 020F84CC 400080e2
	str      r1, [sp, #0x68]          ; 020F84D0 68108de5
	str      r0, [sp, #0x6c]          ; 020F84D4 6c008de5
	ldr      r0, [r5]                 ; 020F84D8 000095e5
	ldr      r8, [r0, #0x1c]          ; 020F84DC 1c8090e5
	str      sb, [sp]                 ; 020F84E0 00908de5
	str      r4, [sp, #4]             ; 020F84E4 04408de5
	ldr      r0, [r7, #4]             ; 020F84E8 040097e5
	ldrsh    r3, [r8, #0xc]           ; 020F84EC fc30d8e1
	ldrsh    r1, [r0, #6]             ; 020F84F0 f610d0e1
	b        .loc_020F853C            ; 020F84F4 100000ea
.loc_020F84F8:
	ldrsh    r0, [r1]                 ; 020F84F8 f000d1e1
	cmp      r0, #0                   ; 020F84FC 000050e3
	blt      .loc_020F85B0            ; 020F8500 2a0000ba
	ldrsh    r1, [sp, #0xc]           ; 020F8504 fc10dde1
	ldrsh    r0, [sp, #0xe]           ; 020F8508 fe00dde1
	add      r4, sp, #0x64            ; 020F850C 64408de2
	add      r1, r1, #0xd0            ; 020F8510 d01081e2
	add      r0, r0, #0xa0            ; 020F8514 a00080e2
	str      r1, [sp, #0x68]          ; 020F8518 68108de5
	str      r0, [sp, #0x6c]          ; 020F851C 6c008de5
	ldr      r0, [r5]                 ; 020F8520 000095e5
	ldr      r8, [r0, #0x1c]          ; 020F8524 1c8090e5
	str      sb, [sp]                 ; 020F8528 00908de5
	str      r4, [sp, #4]             ; 020F852C 04408de5
	ldr      r0, [r7, #4]             ; 020F8530 040097e5
	ldrsh    r3, [r8, #0xc]           ; 020F8534 fc30d8e1
	ldrsh    r1, [r0]                 ; 020F8538 f010d0e1
.loc_020F853C:
	mov      r2, r6                   ; 020F853C 0620a0e1
	add      r0, r8, #0x28            ; 020F8540 280088e2
	and      r3, r3, #0xff            ; 020F8544 ff3003e2
	bl       Sub_020CA7D4             ; 020F8548 a148ffeb
	ldr      r0, [r5]                 ; 020F854C 000095e5
	mov      r1, sb                   ; 020F8550 0910a0e1
	ldr      r0, [r0, #0x1c]          ; 020F8554 1c0090e5
	ldr      r0, [r0, #0x28]          ; 020F8558 280090e5
	bl       Sub_02085530             ; 020F855C f333feeb
	add      r0, r0, #0xcf            ; 020F8560 cf0080e2
	add      r1, r0, #0x600           ; 020F8564 061c80e2
	mov      r0, #0x24                ; 020F8568 2400a0e3
	ldrsh    r3, [sp, #0xc]           ; 020F856C fc30dde1
	strb     r0, [sp, #0x7c]          ; 020F8570 7c00cde5
	ldrsh    r0, [sp, #0xe]           ; 020F8574 fe00dde1
	add      r3, r3, #0xd0            ; 020F8578 d03083e2
	str      r3, [sp, #0x68]          ; 020F857C 68308de5
	add      r0, r0, #0xa0            ; 020F8580 a00080e2
	str      r0, [sp, #0x6c]          ; 020F8584 6c008de5
	ldr      r0, [r5]                 ; 020F8588 000095e5
	mov      r2, r6                   ; 020F858C 0620a0e1
	ldr      r0, [r0, #0x1c]          ; 020F8590 1c0090e5
	str      sb, [sp]                 ; 020F8594 00908de5
	str      r4, [sp, #4]             ; 020F8598 04408de5
	ldrsh    r3, [r0, #0xa]           ; 020F859C fa30d0e1
	add      r0, r0, #0x2c            ; 020F85A0 2c0080e2
	add      r3, r3, #5               ; 020F85A4 053083e2
	and      r3, r3, #0xff            ; 020F85A8 ff3003e2
	bl       Sub_020CA7D4             ; 020F85AC 8848ffeb
.loc_020F85B0:
	ldr      r0, [r5]                 ; 020F85B0 000095e5
	ldr      r0, [r0, #0x1c]          ; 020F85B4 1c0090e5
	ldr      r0, [r0, #0x18]          ; 020F85B8 180090e5
	cmp      r0, #0                   ; 020F85BC 000050e3
	beq      .loc_020F85CC            ; 020F85C0 0100000a
	blx      r0                       ; 020F85C4 30ff2fe1
	b        .loc_020F87F4            ; 020F85C8 890000ea
.loc_020F85CC:
	mov      r7, #2                   ; 020F85CC 0270a0e3
	; ptr 0x0215B124
	ldr      r0, [pc, #0x2e8]         ; 020F85D0 e8029fe5
	mov      r1, sb                   ; 020F85D4 0910a0e1
	mov      r2, sb                   ; 020F85D8 0920a0e1
	mov      r3, r7                   ; 020F85DC 0730a0e1
	bl       Sub_020F79E8             ; 020F85E0 00fdffeb
	; ptr 0x0215B134
	ldr      r0, [pc, #0x2d8]         ; 020F85E4 d8029fe5
	mov      r2, sb                   ; 020F85E8 0920a0e1
	mov      r3, r7                   ; 020F85EC 0730a0e1
	mov      r1, #1                   ; 020F85F0 0110a0e3
	bl       Sub_020F79E8             ; 020F85F4 fbfcffeb
	; ptr 0x0215B144
	ldr      r0, [pc, #0x2c8]         ; 020F85F8 c8029fe5
	mov      r1, r7                   ; 020F85FC 0710a0e1
	mov      r2, sb                   ; 020F8600 0920a0e1
	mov      r3, r7                   ; 020F8604 0730a0e1
	bl       Sub_020F79E8             ; 020F8608 f6fcffeb
	mov      r6, #3                   ; 020F860C 0360a0e3
	; ptr 0x0215B150
	ldr      r0, [pc, #0x2b4]         ; 020F8610 b4029fe5
	mov      r1, r6                   ; 020F8614 0610a0e1
	mov      r2, sb                   ; 020F8618 0920a0e1
	mov      r3, r7                   ; 020F861C 0730a0e1
	bl       Sub_020F79E8             ; 020F8620 f0fcffeb
	; string "MAX LVL"
	ldr      r0, [pc, #0x2a4]         ; 020F8624 a4029fe5
	mov      r1, #4                   ; 020F8628 0410a0e3
	mov      r2, sb                   ; 020F862C 0920a0e1
	mov      r3, r7                   ; 020F8630 0730a0e1
	bl       Sub_020F79E8             ; 020F8634 ebfcffeb
	ldr      r0, [r5]                 ; 020F8638 000095e5
	mov      r4, #0x20                ; 020F863C 2040a0e3
	ldr      r0, [r0, #0x1c]          ; 020F8640 1c0090e5
	mov      r2, r6                   ; 020F8644 0620a0e1
	add      r0, r0, #0x400           ; 020F8648 010b80e2
	strh     r4, [r0, #0x64]          ; 020F864C b446c0e1
	ldr      r0, [r5]                 ; 020F8650 000095e5
	ldr      r0, [r0, #0x1c]          ; 020F8654 1c0090e5
	add      r0, r0, #0x400           ; 020F8658 010b80e2
	strh     sb, [r0, #0x66]          ; 020F865C b696c0e1
	ldr      r0, [r5]                 ; 020F8660 000095e5
	ldr      r1, [r0, #0x1c]          ; 020F8664 1c1090e5
	str      sb, [sp]                 ; 020F8668 00908de5
	ldr      r0, [r1, #0x14]          ; 020F866C 140091e5
	add      r1, r1, #0x54            ; 020F8670 541081e2
	ldrsh    r0, [r0, #0x30]          ; 020F8674 f003d0e1
	add      r3, r1, #0x400           ; 020F8678 013b81e2
	asr      r1, r0, #0x1f            ; 020F867C c01fa0e1
	bl       NumberToText             ; 020F8680 ccb2feeb
	ldr      r0, [r5]                 ; 020F8684 000095e5
	mov      r2, r6                   ; 020F8688 0620a0e1
	ldr      r0, [r0, #0x1c]          ; 020F868C 1c0090e5
	add      r0, r0, #0x400           ; 020F8690 010b80e2
	strh     r4, [r0, #0x78]          ; 020F8694 b847c0e1
	ldr      r0, [r5]                 ; 020F8698 000095e5
	ldr      r0, [r0, #0x1c]          ; 020F869C 1c0090e5
	add      r0, r0, #0x400           ; 020F86A0 010b80e2
	strh     sb, [r0, #0x7a]          ; 020F86A4 ba97c0e1
	ldr      r0, [r5]                 ; 020F86A8 000095e5
	ldr      r1, [r0, #0x1c]          ; 020F86AC 1c1090e5
	str      sb, [sp]                 ; 020F86B0 00908de5
	ldr      r0, [r1, #0x14]          ; 020F86B4 140091e5
	add      r1, r1, #0x68            ; 020F86B8 681081e2
	ldrsh    r0, [r0, #0x32]          ; 020F86BC f203d0e1
	add      r3, r1, #0x400           ; 020F86C0 013b81e2
	asr      r1, r0, #0x1f            ; 020F86C4 c01fa0e1
	bl       NumberToText             ; 020F86C8 bab2feeb
	ldr      r0, [r5]                 ; 020F86CC 000095e5
	mov      r2, r6                   ; 020F86D0 0620a0e1
	ldr      r0, [r0, #0x1c]          ; 020F86D4 1c0090e5
	add      r0, r0, #0x400           ; 020F86D8 010b80e2
	strh     r4, [r0, #0x8c]          ; 020F86DC bc48c0e1
	ldr      r0, [r5]                 ; 020F86E0 000095e5
	ldr      r0, [r0, #0x1c]          ; 020F86E4 1c0090e5
	add      r0, r0, #0x400           ; 020F86E8 010b80e2
	strh     sb, [r0, #0x8e]          ; 020F86EC be98c0e1
	ldr      r0, [r5]                 ; 020F86F0 000095e5
	ldr      r1, [r0, #0x1c]          ; 020F86F4 1c1090e5
	str      sb, [sp]                 ; 020F86F8 00908de5
	ldr      r0, [r1, #0x14]          ; 020F86FC 140091e5
	add      r1, r1, #0x7c            ; 020F8700 7c1081e2
	ldrsh    r0, [r0, #0x34]          ; 020F8704 f403d0e1
	add      r3, r1, #0x400           ; 020F8708 013b81e2
	asr      r1, r0, #0x1f            ; 020F870C c01fa0e1
	bl       NumberToText             ; 020F8710 a8b2feeb
	ldr      r0, [r5]                 ; 020F8714 000095e5
	mov      r2, r6                   ; 020F8718 0620a0e1
	ldr      r0, [r0, #0x1c]          ; 020F871C 1c0090e5
	add      r0, r0, #0x400           ; 020F8720 010b80e2
	strh     sb, [r0, #0xa0]          ; 020F8724 b09ac0e1
	ldr      r0, [r5]                 ; 020F8728 000095e5
	ldr      r0, [r0, #0x1c]          ; 020F872C 1c0090e5
	add      r0, r0, #0x400           ; 020F8730 010b80e2
	strh     sb, [r0, #0xa2]          ; 020F8734 b29ac0e1
	ldr      r0, [r5]                 ; 020F8738 000095e5
	ldr      r1, [r0, #0x1c]          ; 020F873C 1c1090e5
	str      sb, [sp]                 ; 020F8740 00908de5
	ldr      r0, [r1, #0x14]          ; 020F8744 140091e5
	add      r1, r1, #0xd4            ; 020F8748 d41081e2
	ldrsh    r0, [r0, #0x36]          ; 020F874C f603d0e1
	add      r3, r1, #0x400           ; 020F8750 013b81e2
	asr      r1, r0, #0x1f            ; 020F8754 c01fa0e1
	bl       NumberToText             ; 020F8758 96b2feeb
	ldr      r0, [r5]                 ; 020F875C 000095e5
	mov      r2, r6                   ; 020F8760 0620a0e1
	ldr      r1, [r0, #0x1c]          ; 020F8764 1c1090e5
	str      sb, [sp]                 ; 020F8768 00908de5
	ldr      r0, [r1, #0x14]          ; 020F876C 140091e5
	add      r1, r1, #0xdc            ; 020F8770 dc1081e2
	ldrsh    r0, [r0, #0x38]          ; 020F8774 f803d0e1
	add      r3, r1, #0x400           ; 020F8778 013b81e2
	asr      r1, r0, #0x1f            ; 020F877C c01fa0e1
	bl       NumberToText             ; 020F8780 8cb2feeb
	ldr      r0, [r5]                 ; 020F8784 000095e5
	; ptr 0x0215B16C
	ldr      r1, [pc, #0x144]         ; 020F8788 44119fe5
	ldr      r3, [r0, #0x1c]          ; 020F878C 1c3090e5
	add      r2, r3, #0xd4            ; 020F8790 d42083e2
	add      r0, r3, #0x490           ; 020F8794 490e83e2
	add      r3, r3, #0xdc            ; 020F8798 dc3083e2
	add      r2, r2, #0x400           ; 020F879C 012b82e2
	add      r3, r3, #0x400           ; 020F87A0 013b83e2
	bl       Sprintf                  ; 020F87A4 0098fceb
	ldr      r0, [r5]                 ; 020F87A8 000095e5
	mov      r1, #0x28                ; 020F87AC 2810a0e3
	ldr      r0, [r0, #0x1c]          ; 020F87B0 1c0090e5
	mov      r2, r7                   ; 020F87B4 0720a0e1
	add      r0, r0, #0x400           ; 020F87B8 010b80e2
	strh     r1, [r0, #0xb4]          ; 020F87BC b41bc0e1
	ldr      r0, [r5]                 ; 020F87C0 000095e5
	ldr      r0, [r0, #0x1c]          ; 020F87C4 1c0090e5
	add      r0, r0, #0x400           ; 020F87C8 010b80e2
	strh     sb, [r0, #0xb6]          ; 020F87CC b69bc0e1
	ldr      r0, [r5]                 ; 020F87D0 000095e5
	ldr      r1, [r0, #0x1c]          ; 020F87D4 1c1090e5
	str      sb, [sp]                 ; 020F87D8 00908de5
	ldr      r0, [r1, #0x14]          ; 020F87DC 140091e5
	add      r1, r1, #0xa4            ; 020F87E0 a41081e2
	ldrsb    r0, [r0, #0x3d]          ; 020F87E4 dd03d0e1
	add      r3, r1, #0x400           ; 020F87E8 013b81e2
	asr      r1, r0, #0x1f            ; 020F87EC c01fa0e1
	bl       NumberToText             ; 020F87F0 70b2feeb
.loc_020F87F4:
	ldr      r5, [pc, #0xa4]          ; 020F87F4 a4509fe5
	mov      sl, #0                   ; 020F87F8 00a0a0e3
	mvn      r6, #0                   ; 020F87FC 0060e0e3
	mov      fp, #0x50                ; 020F8800 50b0a0e3
	mov      r4, #0x14                ; 020F8804 1440a0e3
.loc_020F8808:
	mul      r0, sl, r4               ; 020F8808 9a0400e0
	ldr      r1, [r5]                 ; 020F880C 001095e5
	ldr      r1, [r1, #0x1c]          ; 020F8810 1c1091e5
	add      r3, r1, r0               ; 020F8814 003081e0
	add      r2, r3, #0x300           ; 020F8818 032c83e2
	ldrsb    r2, [r2, #0xf0]          ; 020F881C d02fd2e1
	cmp      r2, #0                   ; 020F8820 000052e3
	beq      .loc_020F8884            ; 020F8824 1600000a
	mul      r8, sl, fp               ; 020F8828 9a0b08e0
	add      r2, r3, #0x400           ; 020F882C 012b83e2
	ldrsh    r3, [r2, #2]             ; 020F8830 f230d2e1
	add      r1, r1, r8               ; 020F8834 081081e0
	mov      r2, sb                   ; 020F8838 0920a0e1
	lsl      r3, r3, #1               ; 020F883C 8330a0e1
	add      r3, r3, #1               ; 020F8840 013083e2
	strb     r3, [r1, #0x50]          ; 020F8844 5030c1e5
	ldr      r1, [r5]                 ; 020F8848 001095e5
	mov      r3, sb                   ; 020F884C 0930a0e1
	ldr      r7, [r1, #0x1c]          ; 020F8850 1c7091e5
	add      ip, r7, #0x3f0           ; 020F8854 3fce87e2
	add      r1, r7, r0               ; 020F8858 001087e0
	add      r7, r7, #0x30            ; 020F885C 307087e2
	str      r6, [sp]                 ; 020F8860 00608de5
	add      r0, ip, r0               ; 020F8864 00008ce0
	str      r0, [sp, #4]             ; 020F8868 04008de5
	add      r0, r1, #0x400           ; 020F886C 010b81e2
	ldrsh    r1, [r0]                 ; 020F8870 f010d0e1
	add      r0, r7, r8               ; 020F8874 080087e0
	bl       CanvasDrawText           ; 020F8878 7f42feeb
	add      r0, r7, r8               ; 020F887C 080087e0
	bl       CanvasUpload             ; 020F8880 8742feeb
.loc_020F8884:
	add      r0, sl, #1               ; 020F8884 01008ae2
	lsl      r0, r0, #0x10            ; 020F8888 0008a0e1
	asr      sl, r0, #0x10            ; 020F888C 40a8a0e1
	cmp      sl, #0xa                 ; 020F8890 0a005ae3
	blt      .loc_020F8808            ; 020F8894 dbffffba
	add      sp, sp, #0xb8            ; 020F8898 b8d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F889C f88fbde8
	.word    0x0223B594          ; 020F88A0
	.word    0x000006D2          ; 020F88A4
	.word    0x0215B0FC          ; 020F88A8
	; ptr to string "%4d/%4d"
	.word    0x0215B100          ; 020F88AC
	; ptr to string "%4d/%4d"
	.word    0x0215B108          ; 020F88B0
	.word    0x0215B110          ; 020F88B4
	; ptr to string "%4d/%4d"
	.word    0x0215B114          ; 020F88B8
	; ptr to string "%4d/%4d"
	.word    0x0215B11C          ; 020F88BC
	.word    0x0215B124          ; 020F88C0
	.word    0x0215B134          ; 020F88C4
	.word    0x0215B144          ; 020F88C8
	.word    0x0215B150          ; 020F88CC
	; ptr to string "MAX LVL"
	.word    0x0215B15C          ; 020F88D0
	.word    0x0215B16C          ; 020F88D4


Sub_020F88D8::
; References strings: "Type"
; arm at 0x020F88D8, 0x258 bytes
; calls: Sub_020F79E8, NumberToText, Sprintf, SpeciesGetInfo, MsgGetStringBank7
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020F88D8 f8432de9
	mov      sb, #0                   ; 020F88DC 0090a0e3
	mov      r8, #2                   ; 020F88E0 0280a0e3
	; ptr 0x0215B174
	ldr      r0, [pc, #0x224]         ; 020F88E4 24029fe5
	mov      r1, sb                   ; 020F88E8 0910a0e1
	mov      r2, sb                   ; 020F88EC 0920a0e1
	mov      r3, r8                   ; 020F88F0 0830a0e1
	bl       Sub_020F79E8             ; 020F88F4 3bfcffeb
	; ptr 0x0215B184
	ldr      r0, [pc, #0x214]         ; 020F88F8 14029fe5
	mov      r2, sb                   ; 020F88FC 0920a0e1
	mov      r3, r8                   ; 020F8900 0830a0e1
	mov      r1, #1                   ; 020F8904 0110a0e3
	bl       Sub_020F79E8             ; 020F8908 36fcffeb
	; ptr 0x0215B194
	ldr      r0, [pc, #0x204]         ; 020F890C 04029fe5
	mov      r1, r8                   ; 020F8910 0810a0e1
	mov      r2, sb                   ; 020F8914 0920a0e1
	mov      r3, r8                   ; 020F8918 0830a0e1
	bl       Sub_020F79E8             ; 020F891C 31fcffeb
	mov      r7, #3                   ; 020F8920 0370a0e3
	; ptr 0x0215B1A0
	ldr      r0, [pc, #0x1f0]         ; 020F8924 f0019fe5
	mov      r1, r7                   ; 020F8928 0710a0e1
	mov      r2, sb                   ; 020F892C 0920a0e1
	mov      r3, r8                   ; 020F8930 0830a0e1
	bl       Sub_020F79E8             ; 020F8934 2bfcffeb
	mov      r6, #4                   ; 020F8938 0460a0e3
	; string "Type"
	ldr      r0, [pc, #0x1dc]         ; 020F893C dc019fe5
	mov      r1, r6                   ; 020F8940 0610a0e1
	mov      r2, sb                   ; 020F8944 0920a0e1
	mov      r3, r8                   ; 020F8948 0830a0e1
	bl       Sub_020F79E8             ; 020F894C 25fcffeb
	ldr      r4, [pc, #0x1cc]         ; 020F8950 cc419fe5
	mov      r5, #0x20                ; 020F8954 2050a0e3
	ldr      r0, [r4]                 ; 020F8958 000094e5
	mov      r2, r7                   ; 020F895C 0720a0e1
	ldr      r0, [r0, #0x1c]          ; 020F8960 1c0090e5
	add      r0, r0, #0x400           ; 020F8964 010b80e2
	strh     r5, [r0, #0x64]          ; 020F8968 b456c0e1
	ldr      r0, [r4]                 ; 020F896C 000094e5
	ldr      r0, [r0, #0x1c]          ; 020F8970 1c0090e5
	add      r0, r0, #0x400           ; 020F8974 010b80e2
	strh     sb, [r0, #0x66]          ; 020F8978 b696c0e1
	ldr      r0, [r4]                 ; 020F897C 000094e5
	ldr      r1, [r0, #0x1c]          ; 020F8980 1c1090e5
	str      sb, [sp]                 ; 020F8984 00908de5
	ldr      r0, [r1, #0x14]          ; 020F8988 140091e5
	add      r1, r1, #0x54            ; 020F898C 541081e2
	ldrsh    r0, [r0, #0x30]          ; 020F8990 f003d0e1
	add      r3, r1, #0x400           ; 020F8994 013b81e2
	asr      r1, r0, #0x1f            ; 020F8998 c01fa0e1
	bl       NumberToText             ; 020F899C 05b2feeb
	ldr      r0, [r4]                 ; 020F89A0 000094e5
	mov      r2, r7                   ; 020F89A4 0720a0e1
	ldr      r0, [r0, #0x1c]          ; 020F89A8 1c0090e5
	add      r0, r0, #0x400           ; 020F89AC 010b80e2
	strh     r5, [r0, #0x78]          ; 020F89B0 b857c0e1
	ldr      r0, [r4]                 ; 020F89B4 000094e5
	ldr      r0, [r0, #0x1c]          ; 020F89B8 1c0090e5
	add      r0, r0, #0x400           ; 020F89BC 010b80e2
	strh     sb, [r0, #0x7a]          ; 020F89C0 ba97c0e1
	ldr      r0, [r4]                 ; 020F89C4 000094e5
	ldr      r1, [r0, #0x1c]          ; 020F89C8 1c1090e5
	str      sb, [sp]                 ; 020F89CC 00908de5
	ldr      r0, [r1, #0x14]          ; 020F89D0 140091e5
	add      r1, r1, #0x68            ; 020F89D4 681081e2
	ldrsh    r0, [r0, #0x32]          ; 020F89D8 f203d0e1
	add      r3, r1, #0x400           ; 020F89DC 013b81e2
	asr      r1, r0, #0x1f            ; 020F89E0 c01fa0e1
	bl       NumberToText             ; 020F89E4 f3b1feeb
	ldr      r0, [r4]                 ; 020F89E8 000094e5
	mov      r2, r7                   ; 020F89EC 0720a0e1
	ldr      r0, [r0, #0x1c]          ; 020F89F0 1c0090e5
	add      r0, r0, #0x400           ; 020F89F4 010b80e2
	strh     r5, [r0, #0x8c]          ; 020F89F8 bc58c0e1
	ldr      r0, [r4]                 ; 020F89FC 000094e5
	ldr      r0, [r0, #0x1c]          ; 020F8A00 1c0090e5
	add      r0, r0, #0x400           ; 020F8A04 010b80e2
	strh     sb, [r0, #0x8e]          ; 020F8A08 be98c0e1
	ldr      r0, [r4]                 ; 020F8A0C 000094e5
	ldr      r1, [r0, #0x1c]          ; 020F8A10 1c1090e5
	str      sb, [sp]                 ; 020F8A14 00908de5
	ldr      r0, [r1, #0x14]          ; 020F8A18 140091e5
	add      r1, r1, #0x7c            ; 020F8A1C 7c1081e2
	ldrsh    r0, [r0, #0x34]          ; 020F8A20 f403d0e1
	add      r3, r1, #0x400           ; 020F8A24 013b81e2
	asr      r1, r0, #0x1f            ; 020F8A28 c01fa0e1
	bl       NumberToText             ; 020F8A2C e1b1feeb
	ldr      r0, [r4]                 ; 020F8A30 000094e5
	mov      r1, #0x10                ; 020F8A34 1010a0e3
	ldr      r0, [r0, #0x1c]          ; 020F8A38 1c0090e5
	mov      r2, r6                   ; 020F8A3C 0620a0e1
	add      r0, r0, #0x400           ; 020F8A40 010b80e2
	strh     r1, [r0, #0xa0]          ; 020F8A44 b01ac0e1
	ldr      r0, [r4]                 ; 020F8A48 000094e5
	ldr      r0, [r0, #0x1c]          ; 020F8A4C 1c0090e5
	add      r0, r0, #0x400           ; 020F8A50 010b80e2
	strh     sb, [r0, #0xa2]          ; 020F8A54 b29ac0e1
	ldr      r0, [r4]                 ; 020F8A58 000094e5
	ldr      r1, [r0, #0x1c]          ; 020F8A5C 1c1090e5
	str      r8, [sp]                 ; 020F8A60 00808de5
	ldr      r0, [r1, #0x14]          ; 020F8A64 140091e5
	add      r1, r1, #0xd4            ; 020F8A68 d41081e2
	ldrsb    r0, [r0, #0x3a]          ; 020F8A6C da03d0e1
	add      r3, r1, #0x400           ; 020F8A70 013b81e2
	asr      r1, r0, #0x1f            ; 020F8A74 c01fa0e1
	bl       NumberToText             ; 020F8A78 ceb1feeb
	ldr      r0, [r4]                 ; 020F8A7C 000094e5
	; ptr 0x0215B1B4
	ldr      r1, [pc, #0xa0]          ; 020F8A80 a0109fe5
	ldr      r2, [r0, #0x1c]          ; 020F8A84 1c2090e5
	add      r0, r2, #0x490           ; 020F8A88 490e82e2
	add      r2, r2, #0xd4            ; 020F8A8C d42082e2
	add      r2, r2, #0x400           ; 020F8A90 012b82e2
	bl       Sprintf                  ; 020F8A94 4497fceb
	ldr      r0, [r4]                 ; 020F8A98 000094e5
	ldr      r0, [r0, #0x1c]          ; 020F8A9C 1c0090e5
	ldr      r0, [r0, #0x14]          ; 020F8AA0 140090e5
	ldrsh    r0, [r0, #0xc]           ; 020F8AA4 fc00d0e1
	bl       SpeciesGetInfo           ; 020F8AA8 4acffeeb
	cmp      r0, #0                   ; 020F8AAC 000050e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F8AB0 f883bd08
	ldr      r1, [r4]                 ; 020F8AB4 001094e5
	ldr      r1, [r1, #0x1c]          ; 020F8AB8 1c1091e5
	add      r1, r1, #0x400           ; 020F8ABC 011b81e2
	strh     sb, [r1, #0xb4]          ; 020F8AC0 b49bc1e1
	ldr      r1, [r4]                 ; 020F8AC4 001094e5
	ldr      r1, [r1, #0x1c]          ; 020F8AC8 1c1091e5
	add      r1, r1, #0x400           ; 020F8ACC 011b81e2
	strh     sb, [r1, #0xb6]          ; 020F8AD0 b69bc1e1
	ldr      r0, [r0]                 ; 020F8AD4 000090e5
	ldrh     r0, [r0, #0x12]          ; 020F8AD8 b201d0e1
	lsl      r0, r0, #0x1d            ; 020F8ADC 800ea0e1
	lsr      r0, r0, #0x1d            ; 020F8AE0 a00ea0e1
	add      r0, r0, #0x20c           ; 020F8AE4 830f80e2
	add      r0, r0, #0x800           ; 020F8AE8 020b80e2
	bl       MsgGetStringBank7        ; 020F8AEC 603600eb
	ldr      r2, [r4]                 ; 020F8AF0 002094e5
	; ptr 0x0215B1B8
	ldr      r1, [pc, #0x30]          ; 020F8AF4 30109fe5
	ldr      r3, [r2, #0x1c]          ; 020F8AF8 1c3092e5
	mov      r2, r0                   ; 020F8AFC 0020a0e1
	add      r0, r3, #0xa4            ; 020F8B00 a40083e2
	add      r0, r0, #0x400           ; 020F8B04 010b80e2
	bl       Sprintf                  ; 020F8B08 2797fceb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F8B0C f883bde8
	.word    0x0215B174          ; 020F8B10
	.word    0x0215B184          ; 020F8B14
	.word    0x0215B194          ; 020F8B18
	.word    0x0215B1A0          ; 020F8B1C
	; ptr to string "Type"
	.word    0x0215B1AC          ; 020F8B20
	.word    0x0223B594          ; 020F8B24
	.word    0x0215B1B4          ; 020F8B28
	.word    0x0215B1B8          ; 020F8B2C


Sub_020F8B30::
; References strings: "9999/9999"
; Contains a loop
; arm at 0x020F8B30, 0x3EC bytes
; calls: BarCreate, ObjCreate, Sub_0208D780, Sub_0208D870, Sub_0208D8E0, Sub_020F8FB8
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020F8B30 f84f2de9
	sub      sp, sp, #0x70            ; 020F8B34 70d04de2
	mov      r7, r1                   ; 020F8B38 0170a0e1
	mov      r8, r0                   ; 020F8B3C 0080a0e1
	mov      r2, #0                   ; 020F8B40 0020a0e3
	mvn      r1, #0                   ; 020F8B44 0010e0e3
.loc_020F8B48:
	add      r0, r8, r2, lsl #2       ; 020F8B48 020188e0
	add      r2, r2, #1               ; 020F8B4C 012082e2
	str      r1, [r0, #4]             ; 020F8B50 041080e5
	cmp      r2, #5                   ; 020F8B54 050052e3
	blt      .loc_020F8B48            ; 020F8B58 faffffba
	mov      r2, #0                   ; 020F8B5C 0020a0e3
	mov      r1, r2                   ; 020F8B60 0210a0e1
.loc_020F8B64:
	add      r0, r8, r2, lsl #2       ; 020F8B64 020188e0
	add      r2, r2, #1               ; 020F8B68 012082e2
	str      r1, [r0, #0x18]          ; 020F8B6C 181080e5
	cmp      r2, #4                   ; 020F8B70 040052e3
	blt      .loc_020F8B64            ; 020F8B74 faffffba
	mov      r4, #1                   ; 020F8B78 0140a0e3
	mov      r5, #0                   ; 020F8B7C 0050a0e3
.loc_020F8B80:
	add      r0, r8, r1, lsl #2       ; 020F8B80 010188e0
	add      r1, r1, #1               ; 020F8B84 011081e2
	str      r5, [r0, #0x28]          ; 020F8B88 285080e5
	cmp      r1, #2                   ; 020F8B8C 020051e3
	blt      .loc_020F8B80            ; 020F8B90 faffffba
	ldrb     r6, [r7, #0x10]          ; 020F8B94 1060d7e5
	ldrb     r3, [r7, #0x12]          ; 020F8B98 1230d7e5
	ldrb     r2, [r7, #0x11]          ; 020F8B9C 1120d7e5
	mov      r1, #0x64                ; 020F8BA0 6410a0e3
	add      sb, r6, #1               ; 020F8BA4 019086e2
	ldr      sl, [r7]                 ; 020F8BA8 00a097e5
	ldr      r0, [r7, #4]             ; 020F8BAC 040097e5
	mov      r6, #4                   ; 020F8BB0 0460a0e3
	str      sl, [sp, #4]             ; 020F8BB4 04a08de5
	strb     sb, [sp, #0xc]           ; 020F8BB8 0c90cde5
	str      r6, [sp, #0x10]          ; 020F8BBC 10608de5
	strb     r3, [sp, #0x1c]          ; 020F8BC0 1c30cde5
	strb     r2, [sp, #0x1d]          ; 020F8BC4 1d20cde5
	str      r1, [sp, #0x20]          ; 020F8BC8 20108de5
	str      r1, [sp, #0x24]          ; 020F8BCC 24108de5
	cmp      r0, #0                   ; 020F8BD0 000050e3
	bne      .loc_020F8C00            ; 020F8BD4 0900001a
	ldr      r1, [r7, #8]             ; 020F8BD8 081097e5
	ldr      r0, [r7, #0xc]           ; 020F8BDC 0c0097e5
	add      r2, r1, #0x18            ; 020F8BE0 182081e2
	add      r1, r0, #0x10            ; 020F8BE4 101080e2
	add      r0, sp, #4               ; 020F8BE8 04008de2
	str      r5, [sp, #8]             ; 020F8BEC 08508de5
	str      r2, [sp, #0x14]          ; 020F8BF0 14208de5
	str      r1, [sp, #0x18]          ; 020F8BF4 18108de5
	bl       BarCreate                ; 020F8BF8 0b88feeb
	str      r0, [r8, #0x28]          ; 020F8BFC 280088e5
.loc_020F8C00:
	ldr      r0, [r7, #4]             ; 020F8C00 040097e5
	cmp      r0, #0                   ; 020F8C04 000050e3
	bne      .loc_020F8C34            ; 020F8C08 0900001a
	ldr      r1, [r7, #8]             ; 020F8C0C 081097e5
	ldr      r0, [r7, #0xc]           ; 020F8C10 0c0097e5
	add      r2, r1, #0x50            ; 020F8C14 502081e2
	add      r1, r0, #0x10            ; 020F8C18 101080e2
	add      r0, sp, #4               ; 020F8C1C 04008de2
	str      r4, [sp, #8]             ; 020F8C20 08408de5
	str      r2, [sp, #0x14]          ; 020F8C24 14208de5
	str      r1, [sp, #0x18]          ; 020F8C28 18108de5
	bl       BarCreate                ; 020F8C2C fe87feeb
	str      r0, [r8, #0x2c]          ; 020F8C30 2c0088e5
.loc_020F8C34:
	ldr      r0, [r7]                 ; 020F8C34 000097e5
	ldrb     r1, [r7, #0x11]          ; 020F8C38 1110d7e5
	cmp      r0, #0                   ; 020F8C3C 000050e3
	ldrb     r3, [r7, #0x12]          ; 020F8C40 1230d7e5
	ldr      sb, [r7, #8]             ; 020F8C44 089097e5
	ldr      r2, [r7, #0xc]           ; 020F8C48 0c2097e5
	add      sl, sb, #0x40            ; 020F8C4C 40a089e2
	mov      r6, #0                   ; 020F8C50 0060a0e3
	add      lr, r2, #0x10            ; 020F8C54 10e082e2
	ldrb     r0, [r7, #0x10]          ; 020F8C58 1000d7e5
	mov      ip, #0x19                ; 020F8C5C 19c0a0e3
	strb     r3, [sp, #0x64]          ; 020F8C60 6430cde5
	add      r2, r0, #2               ; 020F8C64 022080e2
	mov      r0, #0x65                ; 020F8C68 6500a0e3
	movne    r6, #1                   ; 020F8C6C 0160a013
	strb     r1, [sp, #0x65]          ; 020F8C70 6510cde5
	mov      fp, #0x37                ; 020F8C74 37b0a0e3
	str      r0, [sp, #0x4c]          ; 020F8C78 4c008de5
	add      sb, sp, #0x4c            ; 020F8C7C 4c908de2
	mov      r0, fp                   ; 020F8C80 0b00a0e1
	mov      r1, r6                   ; 020F8C84 0610a0e1
	mov      r3, r5                   ; 020F8C88 0530a0e1
	str      sl, [sp, #0x50]          ; 020F8C8C 50a08de5
	str      lr, [sp, #0x54]          ; 020F8C90 54e08de5
	str      ip, [sp, #0x5c]          ; 020F8C94 5cc08de5
	and      r2, r2, #0xff            ; 020F8C98 ff2002e2
	str      sb, [sp]                 ; 020F8C9C 00908de5
	bl       ObjCreate                ; 020F8CA0 412ffeeb
	str      r0, [r8, #4]             ; 020F8CA4 040088e5
	ldrb     r2, [r7, #0x10]          ; 020F8CA8 1020d7e5
	ldr      r1, [r7, #8]             ; 020F8CAC 081097e5
	ldr      r3, [r7, #0xc]           ; 020F8CB0 0c3097e5
	add      r1, r1, #0x50            ; 020F8CB4 501081e2
	add      r3, r3, #0x10            ; 020F8CB8 103083e2
	add      r2, r2, #2               ; 020F8CBC 022082e2
	str      r1, [sp, #0x50]          ; 020F8CC0 50108de5
	str      r3, [sp, #0x54]          ; 020F8CC4 54308de5
	str      r4, [sp, #0x5c]          ; 020F8CC8 5c408de5
	and      r2, r2, #0xff            ; 020F8CCC ff2002e2
	mov      r0, fp                   ; 020F8CD0 0b00a0e1
	mov      r1, r6                   ; 020F8CD4 0610a0e1
	mov      r3, r5                   ; 020F8CD8 0530a0e1
	str      sb, [sp]                 ; 020F8CDC 00908de5
	bl       ObjCreate                ; 020F8CE0 312ffeeb
	ldr      r1, [r7, #4]             ; 020F8CE4 041097e5
	str      r0, [r8, #8]             ; 020F8CE8 080088e5
	cmp      r1, #2                   ; 020F8CEC 020051e3
	beq      .loc_020F8D34            ; 020F8CF0 0f00000a
	ldrb     r0, [r7, #0x10]          ; 020F8CF4 1000d7e5
	ldr      r2, [r7, #8]             ; 020F8CF8 082097e5
	ldr      r1, [r7, #0xc]           ; 020F8CFC 0c1097e5
	add      r4, r2, #0x50            ; 020F8D00 504082e2
	add      r2, r1, #0x10            ; 020F8D04 102081e2
	add      r0, r0, #2               ; 020F8D08 020080e2
	mov      r1, r6                   ; 020F8D0C 0610a0e1
	mov      r3, r5                   ; 020F8D10 0530a0e1
	str      r4, [sp, #0x50]          ; 020F8D14 50408de5
	str      r2, [sp, #0x54]          ; 020F8D18 54208de5
	str      r5, [sp, #0x5c]          ; 020F8D1C 5c508de5
	and      r2, r0, #0xff            ; 020F8D20 ff2000e2
	mov      r0, #0x2d                ; 020F8D24 2d00a0e3
	str      sb, [sp]                 ; 020F8D28 00908de5
	bl       ObjCreate                ; 020F8D2C 1e2ffeeb
	str      r0, [r8, #0xc]           ; 020F8D30 0c0088e5
.loc_020F8D34:
	ldr      r0, [r7, #4]             ; 020F8D34 040097e5
	mov      r5, #1                   ; 020F8D38 0150a0e3
	cmp      r0, #0                   ; 020F8D3C 000050e3
	mov      r4, #0                   ; 020F8D40 0040a0e3
	bne      .loc_020F8D8C            ; 020F8D44 1000001a
	ldrb     r0, [r7, #0x10]          ; 020F8D48 1000d7e5
	ldr      r2, [r7, #8]             ; 020F8D4C 082097e5
	ldr      r1, [r7, #0xc]           ; 020F8D50 0c1097e5
	add      sl, r2, #8               ; 020F8D54 08a082e2
	add      r2, r1, #0x10            ; 020F8D58 102081e2
	mov      r3, r4                   ; 020F8D5C 0430a0e1
	add      r0, r0, #3               ; 020F8D60 030080e2
	str      r2, [sp, #0x54]          ; 020F8D64 54208de5
	and      r2, r0, #0xff            ; 020F8D68 ff2000e2
	add      sb, sp, #0x4c            ; 020F8D6C 4c908de2
	mov      r1, r6                   ; 020F8D70 0610a0e1
	str      sl, [sp, #0x50]          ; 020F8D74 50a08de5
	str      r3, [sp, #0x5c]          ; 020F8D78 5c308de5
	mov      r0, #0x39                ; 020F8D7C 3900a0e3
	str      sb, [sp]                 ; 020F8D80 00908de5
	bl       ObjCreate                ; 020F8D84 082ffeeb
	str      r0, [r8, #0x10]          ; 020F8D88 100088e5
.loc_020F8D8C:
	ldr      r0, [r7, #4]             ; 020F8D8C 040097e5
	cmp      r0, #0                   ; 020F8D90 000050e3
	bne      .loc_020F8DDC            ; 020F8D94 1000001a
	ldrb     r0, [r7, #0x10]          ; 020F8D98 1000d7e5
	ldr      r2, [r7, #8]             ; 020F8D9C 082097e5
	ldr      r1, [r7, #0xc]           ; 020F8DA0 0c1097e5
	add      r3, r2, #0x40            ; 020F8DA4 403082e2
	add      r2, r1, #0x10            ; 020F8DA8 102081e2
	str      r3, [sp, #0x50]          ; 020F8DAC 50308de5
	add      r0, r0, #3               ; 020F8DB0 030080e2
	str      r2, [sp, #0x54]          ; 020F8DB4 54208de5
	and      r2, r0, #0xff            ; 020F8DB8 ff2000e2
	add      sb, sp, #0x4c            ; 020F8DBC 4c908de2
	str      r5, [sp, #0x5c]          ; 020F8DC0 5c508de5
	mov      r1, r6                   ; 020F8DC4 0610a0e1
	mov      r0, #0x39                ; 020F8DC8 3900a0e3
	mov      r3, #0                   ; 020F8DCC 0030a0e3
	str      sb, [sp]                 ; 020F8DD0 00908de5
	bl       ObjCreate                ; 020F8DD4 f42efeeb
	str      r0, [r8, #0x14]          ; 020F8DD8 140088e5
.loc_020F8DDC:
	ldrb     sl, [r7, #0x10]          ; 020F8DDC 10a0d7e5
	ldrb     sb, [r7, #0x12]          ; 020F8DE0 1290d7e5
	ldrb     r6, [r7, #0x11]          ; 020F8DE4 1160d7e5
	ldr      ip, [r7]                 ; 020F8DE8 00c097e5
	ldr      r2, [r7, #8]             ; 020F8DEC 082097e5
	ldr      r1, [r7, #0xc]           ; 020F8DF0 0c1097e5
	mov      fp, #8                   ; 020F8DF4 08b0a0e3
	mov      r3, #2                   ; 020F8DF8 0230a0e3
	add      r0, sp, #0x28            ; 020F8DFC 28008de2
	str      ip, [sp, #0x28]          ; 020F8E00 28c08de5
	str      r4, [sp, #0x2c]          ; 020F8E04 2c408de5
	str      sl, [sp, #0x48]          ; 020F8E08 48a08de5
	str      sb, [sp, #0x40]          ; 020F8E0C 40908de5
	str      r6, [sp, #0x44]          ; 020F8E10 44608de5
	str      r3, [sp, #0x30]          ; 020F8E14 30308de5
	str      fp, [sp, #0x34]          ; 020F8E18 34b08de5
	str      r2, [sp, #0x38]          ; 020F8E1C 38208de5
	str      r1, [sp, #0x3c]          ; 020F8E20 3c108de5
	bl       Sub_0208D780             ; 020F8E24 5552feeb
	mov      r1, r4                   ; 020F8E28 0410a0e1
	str      r0, [r8, #0x18]          ; 020F8E2C 180088e5
	bl       Sub_0208D870             ; 020F8E30 8e52feeb
	ldr      r0, [r7, #4]             ; 020F8E34 040097e5
	cmp      r0, #2                   ; 020F8E38 020050e3
	beq      .loc_020F8E74            ; 020F8E3C 0c00000a
	ldr      r1, [r7, #8]             ; 020F8E40 081097e5
	ldr      r0, [r7, #0xc]           ; 020F8E44 0c0097e5
	add      r2, r1, #0x68            ; 020F8E48 682081e2
	add      r1, r0, #6               ; 020F8E4C 061080e2
	add      r0, sp, #0x28            ; 020F8E50 28008de2
	str      r5, [sp, #0x30]          ; 020F8E54 30508de5
	str      r4, [sp, #0x34]          ; 020F8E58 34408de5
	str      r2, [sp, #0x38]          ; 020F8E5C 38208de5
	str      r1, [sp, #0x3c]          ; 020F8E60 3c108de5
	bl       Sub_0208D780             ; 020F8E64 4552feeb
	; ptr 0x0215B1BC
	ldr      r1, [pc, #0xa0]          ; 020F8E68 a0109fe5
	str      r0, [r8, #0x1c]          ; 020F8E6C 1c0088e5
	bl       Sub_0208D8E0             ; 020F8E70 9a52feeb
.loc_020F8E74:
	ldr      r0, [r7, #4]             ; 020F8E74 040097e5
	cmp      r0, #0                   ; 020F8E78 000050e3
	bne      .loc_020F8EB4            ; 020F8E7C 0c00001a
	ldr      r1, [r7, #8]             ; 020F8E80 081097e5
	ldr      r0, [r7, #0xc]           ; 020F8E84 0c0097e5
	add      r2, r1, #0x14            ; 020F8E88 142081e2
	add      r1, r0, #0x18            ; 020F8E8C 181080e2
	add      r0, sp, #0x28            ; 020F8E90 28008de2
	str      r4, [sp, #0x30]          ; 020F8E94 30408de5
	str      r5, [sp, #0x34]          ; 020F8E98 34508de5
	str      r2, [sp, #0x38]          ; 020F8E9C 38208de5
	str      r1, [sp, #0x3c]          ; 020F8EA0 3c108de5
	bl       Sub_0208D780             ; 020F8EA4 3552feeb
	; string "9999/9999"
	ldr      r1, [pc, #0x64]          ; 020F8EA8 64109fe5
	str      r0, [r8, #0x20]          ; 020F8EAC 200088e5
	bl       Sub_0208D8E0             ; 020F8EB0 8a52feeb
.loc_020F8EB4:
	ldr      r0, [r7, #4]             ; 020F8EB4 040097e5
	cmp      r0, #0                   ; 020F8EB8 000050e3
	bne      .loc_020F8EF4            ; 020F8EBC 0c00001a
	ldr      r1, [r7, #8]             ; 020F8EC0 081097e5
	ldr      r0, [r7, #0xc]           ; 020F8EC4 0c0097e5
	add      r2, r1, #0x4c            ; 020F8EC8 4c2081e2
	add      r1, r0, #0x18            ; 020F8ECC 181080e2
	add      r0, sp, #0x28            ; 020F8ED0 28008de2
	str      r4, [sp, #0x30]          ; 020F8ED4 30408de5
	str      r5, [sp, #0x34]          ; 020F8ED8 34508de5
	str      r2, [sp, #0x38]          ; 020F8EDC 38208de5
	str      r1, [sp, #0x3c]          ; 020F8EE0 3c108de5
	bl       Sub_0208D780             ; 020F8EE4 2552feeb
	; string "9999/9999"
	ldr      r1, [pc, #0x28]          ; 020F8EE8 28109fe5
	str      r0, [r8, #0x24]          ; 020F8EEC 240088e5
	bl       Sub_0208D8E0             ; 020F8EF0 7a52feeb
.loc_020F8EF4:
	mov      r1, #0                   ; 020F8EF4 0010a0e3
	mov      r0, r8                   ; 020F8EF8 0800a0e1
	sub      r2, r1, #1               ; 020F8EFC 012041e2
	bl       Sub_020F8FB8             ; 020F8F00 2c0000eb
	mov      r0, #1                   ; 020F8F04 0100a0e3
	add      sp, sp, #0x70            ; 020F8F08 70d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F8F0C f88fbde8
	.word    0x0215B1BC          ; 020F8F10
	; ptr to string "9999/9999"
	.word    0x0215B1C0          ; 020F8F14
	; ptr to string "9999/9999"
	.word    0x0215B1CC          ; 020F8F18


Sub_020F8F1C::
; Contains a loop
; arm at 0x020F8F1C, 0x9C bytes
; calls: ObjDestroy, Sub_0208D7D4, Sub_0209AC68
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020F8F1C f8402de9
	mov      r5, #0                   ; 020F8F20 0050a0e3
	mov      r4, r0                   ; 020F8F24 0040a0e1
	mov      r7, r5                   ; 020F8F28 0570a0e1
	mvn      r6, #0                   ; 020F8F2C 0060e0e3
.loc_020F8F30:
	add      r0, r4, r7, lsl #2       ; 020F8F30 070184e0
	ldr      r0, [r0, #4]             ; 020F8F34 040090e5
	cmp      r0, r6                   ; 020F8F38 060050e1
	beq      .loc_020F8F4C            ; 020F8F3C 0200000a
	bl       ObjDestroy               ; 020F8F40 972ffeeb
	add      r0, r4, r7, lsl #2       ; 020F8F44 070184e0
	str      r6, [r0, #4]             ; 020F8F48 046080e5
.loc_020F8F4C:
	add      r7, r7, #1               ; 020F8F4C 017087e2
	cmp      r7, #5                   ; 020F8F50 050057e3
	blt      .loc_020F8F30            ; 020F8F54 f5ffffba
	mov      r6, #0                   ; 020F8F58 0060a0e3
.loc_020F8F5C:
	add      r0, r4, r6, lsl #2       ; 020F8F5C 060184e0
	ldr      r0, [r0, #0x18]          ; 020F8F60 180090e5
	cmp      r0, #0                   ; 020F8F64 000050e3
	beq      .loc_020F8F78            ; 020F8F68 0200000a
	bl       Sub_0208D7D4             ; 020F8F6C 1852feeb
	add      r0, r4, r6, lsl #2       ; 020F8F70 060184e0
	str      r5, [r0, #0x18]          ; 020F8F74 185080e5
.loc_020F8F78:
	add      r6, r6, #1               ; 020F8F78 016086e2
	cmp      r6, #4                   ; 020F8F7C 040056e3
	blt      .loc_020F8F5C            ; 020F8F80 f5ffffba
	mov      r6, #0                   ; 020F8F84 0060a0e3
.loc_020F8F88:
	add      r0, r4, r6, lsl #2       ; 020F8F88 060184e0
	ldr      r0, [r0, #0x28]          ; 020F8F8C 280090e5
	cmp      r0, #0                   ; 020F8F90 000050e3
	beq      .loc_020F8FA4            ; 020F8F94 0200000a
	bl       Sub_0209AC68             ; 020F8F98 3287feeb
	add      r0, r4, r6, lsl #2       ; 020F8F9C 060184e0
	str      r5, [r0, #0x28]          ; 020F8FA0 285080e5
.loc_020F8FA4:
	add      r6, r6, #1               ; 020F8FA4 016086e2
	cmp      r6, #2                   ; 020F8FA8 020056e3
	blt      .loc_020F8F88            ; 020F8FAC f5ffffba
	mov      r0, #1                   ; 020F8FB0 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020F8FB4 f880bde8


Sub_020F8FB8::
; References strings: "%4d/%4d"
; Contains a loop
; arm at 0x020F8FB8, 0x28C bytes
; calls: SpeciesGetInfo, MsgGetStringBank7, ObjFlagsClear, ObjFlagsSet, Sub_0208D9A4, Sub_0209AE04, Sub_0208D950, Sub_02106068 ...
; called from 10 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020F8FB8 f84f2de9
	sub      sp, sp, #0x18            ; 020F8FBC 18d04de2
	movs     r5, r1                   ; 020F8FC0 0150b0e1
	mov      sl, r0                   ; 020F8FC4 00a0a0e1
	mov      r4, r2                   ; 020F8FC8 0240a0e1
	bne      .loc_020F8FDC            ; 020F8FCC 0200001a
	cmp      r4, #0                   ; 020F8FD0 000054e3
	movlt    sb, #0                   ; 020F8FD4 0090a0b3
	blt      .loc_020F9090            ; 020F8FD8 2c0000ba
.loc_020F8FDC:
	cmp      r5, #0                   ; 020F8FDC 000055e3
	addne    r0, r5, #0xe             ; 020F8FE0 0e008512
	strne    r0, [sp]                 ; 020F8FE4 00008d15
	mov      sb, #1                   ; 020F8FE8 0190a0e3
	cmp      r4, #0                   ; 020F8FEC 000054e3
	blt      .loc_020F900C            ; 020F8FF0 050000ba
	mov      r0, r4                   ; 020F8FF4 0400a0e1
	bl       SpeciesGetInfo           ; 020F8FF8 f6cdfeeb
	ldr      r0, [r0, #4]             ; 020F8FFC 040090e5
	ldrsh    r0, [r0, #0xe]           ; 020F9000 fe00d0e1
	bl       MsgGetStringBank7        ; 020F9004 1a3500eb
	str      r0, [sp]                 ; 020F9008 00008de5
.loc_020F900C:
	cmp      r5, #0                   ; 020F900C 000055e3
	beq      .loc_020F9054            ; 020F9010 0f00000a
	ldrsh    r0, [r5, #0xc]           ; 020F9014 fc00d5e1
	bl       SpeciesGetInfo           ; 020F9018 eecdfeeb
	ldr      r1, [r0]                 ; 020F901C 001090e5
	ldrsb    r0, [r5, #0x3c]          ; 020F9020 dc03d5e1
	ldrsh    r7, [r5, #0x28]          ; 020F9024 f872d5e1
	ldrsh    r8, [r5, #0x2c]          ; 020F9028 fc82d5e1
	str      r0, [sp, #0xc]           ; 020F902C 0c008de5
	ldrsb    r0, [r1, #2]             ; 020F9030 d200d1e1
	str      r0, [sp, #0x14]          ; 020F9034 14008de5
	ldrsb    r0, [r1, #3]             ; 020F9038 d300d1e1
	str      r0, [sp, #0x10]          ; 020F903C 10008de5
	ldrsh    r0, [r5, #0x2a]          ; 020F9040 fa02d5e1
	str      r0, [sp, #8]             ; 020F9044 08008de5
	ldrsh    r0, [r5, #0x2e]          ; 020F9048 fe02d5e1
	str      r0, [sp, #4]             ; 020F904C 04008de5
	b        .loc_020F9090            ; 020F9050 0e0000ea
.loc_020F9054:
	cmp      r4, #0                   ; 020F9054 000054e3
	blt      .loc_020F9090            ; 020F9058 0c0000ba
	mov      r0, r4                   ; 020F905C 0400a0e1
	bl       SpeciesGetInfo           ; 020F9060 dccdfeeb
	ldr      r1, [r0]                 ; 020F9064 001090e5
	ldrsb    r0, [r1, #2]             ; 020F9068 d200d1e1
	ldrsh    r7, [r1, #6]             ; 020F906C f670d1e1
	ldrsh    r8, [r1, #8]             ; 020F9070 f880d1e1
	str      r0, [sp, #0x14]          ; 020F9074 14008de5
	ldrsb    r0, [r1, #3]             ; 020F9078 d300d1e1
	str      r7, [sp, #8]             ; 020F907C 08708de5
	str      r8, [sp, #4]             ; 020F9080 04808de5
	str      r0, [sp, #0x10]          ; 020F9084 10008de5
	ldrsb    r0, [r1, #5]             ; 020F9088 d500d1e1
	str      r0, [sp, #0xc]           ; 020F908C 0c008de5
.loc_020F9090:
	mov      fp, #2                   ; 020F9090 02b0a0e3
	mov      r6, #0                   ; 020F9094 0060a0e3
	mov      r5, fp                   ; 020F9098 0b50a0e1
	mvn      r4, #0                   ; 020F909C 0040e0e3
.loc_020F90A0:
	add      r0, sl, r6, lsl #2       ; 020F90A0 06018ae0
	ldr      r0, [r0, #4]             ; 020F90A4 040090e5
	cmp      r0, r4                   ; 020F90A8 040050e1
	beq      .loc_020F90CC            ; 020F90AC 0600000a
	cmp      sb, #0                   ; 020F90B0 000059e3
	beq      .loc_020F90C4            ; 020F90B4 0200000a
	mov      r1, r5                   ; 020F90B8 0510a0e1
	bl       ObjFlagsClear            ; 020F90BC fa2ffeeb
	b        .loc_020F90CC            ; 020F90C0 010000ea
.loc_020F90C4:
	mov      r1, fp                   ; 020F90C4 0b10a0e1
	bl       ObjFlagsSet              ; 020F90C8 ed2ffeeb
.loc_020F90CC:
	add      r6, r6, #1               ; 020F90CC 016086e2
	cmp      r6, #5                   ; 020F90D0 050056e3
	blt      .loc_020F90A0            ; 020F90D4 f1ffffba
	mov      r4, #0                   ; 020F90D8 0040a0e3
.loc_020F90DC:
	add      r0, sl, r4, lsl #2       ; 020F90DC 04018ae0
	ldr      r0, [r0, #0x18]          ; 020F90E0 180090e5
	cmp      r0, #0                   ; 020F90E4 000050e3
	beq      .loc_020F90F4            ; 020F90E8 0100000a
	mov      r1, sb                   ; 020F90EC 0910a0e1
	bl       Sub_0208D9A4             ; 020F90F0 2b52feeb
.loc_020F90F4:
	add      r4, r4, #1               ; 020F90F4 014084e2
	cmp      r4, #4                   ; 020F90F8 040054e3
	blt      .loc_020F90DC            ; 020F90FC f6ffffba
	mov      r4, #0                   ; 020F9100 0040a0e3
.loc_020F9104:
	add      r0, sl, r4, lsl #2       ; 020F9104 04018ae0
	ldr      r0, [r0, #0x28]          ; 020F9108 280090e5
	cmp      r0, #0                   ; 020F910C 000050e3
	beq      .loc_020F911C            ; 020F9110 0100000a
	mov      r1, sb                   ; 020F9114 0910a0e1
	bl       Sub_0209AE04             ; 020F9118 3987feeb
.loc_020F911C:
	add      r4, r4, #1               ; 020F911C 014084e2
	cmp      r4, #2                   ; 020F9120 020054e3
	blt      .loc_020F9104            ; 020F9124 f6ffffba
	cmp      sb, #0                   ; 020F9128 000059e3
	addeq    sp, sp, #0x18            ; 020F912C 18d08d02
	moveq    r0, #1                   ; 020F9130 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F9134 f88fbd08
	ldr      r0, [sl, #0x18]          ; 020F9138 18009ae5
	cmp      r0, #0                   ; 020F913C 000050e3
	beq      .loc_020F914C            ; 020F9140 0100000a
	ldr      r1, [sp]                 ; 020F9144 00109de5
	bl       Sub_0208D950             ; 020F9148 0052feeb
.loc_020F914C:
	ldr      r0, [sl, #4]             ; 020F914C 04009ae5
	cmn      r0, #1                   ; 020F9150 010070e3
	beq      .loc_020F9170            ; 020F9154 0500000a
	ldr      r0, [sp, #0x14]          ; 020F9158 14009de5
	mov      r1, #0                   ; 020F915C 0010a0e3
	bl       Sub_02106068             ; 020F9160 c03300eb
	mov      r1, r0                   ; 020F9164 0010a0e1
	ldr      r0, [sl, #4]             ; 020F9168 04009ae5
	bl       ObjSetAnim               ; 020F916C 632ffeeb
.loc_020F9170:
	ldr      r0, [sl, #8]             ; 020F9170 08009ae5
	cmn      r0, #1                   ; 020F9174 010070e3
	beq      .loc_020F9194            ; 020F9178 0500000a
	ldr      r0, [sp, #0x10]          ; 020F917C 10009de5
	mov      r1, #0                   ; 020F9180 0010a0e3
	bl       Sub_02106018             ; 020F9184 a33300eb
	mov      r1, r0                   ; 020F9188 0010a0e1
	ldr      r0, [sl, #8]             ; 020F918C 08009ae5
	bl       ObjSetAnim               ; 020F9190 5a2ffeeb
.loc_020F9194:
	ldr      r0, [sl, #0x1c]          ; 020F9194 1c009ae5
	cmp      r0, #0                   ; 020F9198 000050e3
	beq      .loc_020F91AC            ; 020F919C 0200000a
	; ptr 0x0215B1D8
	ldr      r1, [pc, #0x90]          ; 020F91A0 90109fe5
	ldr      r2, [sp, #0xc]           ; 020F91A4 0c209de5
	bl       Sub_0208D8E0             ; 020F91A8 cc51feeb
.loc_020F91AC:
	ldr      r0, [sl, #0x28]          ; 020F91AC 28009ae5
	cmp      r0, #0                   ; 020F91B0 000050e3
	beq      .loc_020F91D0            ; 020F91B4 0500000a
	ldr      r1, [sp, #8]             ; 020F91B8 08109de5
	bl       Sub_0209ADB4             ; 020F91BC fc86feeb
	ldr      r0, [sl, #0x28]          ; 020F91C0 28009ae5
	mov      r1, r7                   ; 020F91C4 0710a0e1
	mov      r2, #0                   ; 020F91C8 0020a0e3
	bl       BarSet                   ; 020F91CC b086feeb
.loc_020F91D0:
	ldr      r0, [sl, #0x20]          ; 020F91D0 20009ae5
	cmp      r0, #0                   ; 020F91D4 000050e3
	beq      .loc_020F91EC            ; 020F91D8 0300000a
	; string "%4d/%4d"
	ldr      r1, [pc, #0x58]          ; 020F91DC 58109fe5
	ldr      r3, [sp, #8]             ; 020F91E0 08309de5
	mov      r2, r7                   ; 020F91E4 0720a0e1
	bl       Sub_0208D8E0             ; 020F91E8 bc51feeb
.loc_020F91EC:
	ldr      r0, [sl, #0x2c]          ; 020F91EC 2c009ae5
	cmp      r0, #0                   ; 020F91F0 000050e3
	beq      .loc_020F9210            ; 020F91F4 0500000a
	ldr      r1, [sp, #4]             ; 020F91F8 04109de5
	bl       Sub_0209ADB4             ; 020F91FC ec86feeb
	ldr      r0, [sl, #0x2c]          ; 020F9200 2c009ae5
	mov      r1, r8                   ; 020F9204 0810a0e1
	mov      r2, #0                   ; 020F9208 0020a0e3
	bl       BarSet                   ; 020F920C a086feeb
.loc_020F9210:
	ldr      r0, [sl, #0x24]          ; 020F9210 24009ae5
	cmp      r0, #0                   ; 020F9214 000050e3
	beq      .loc_020F922C            ; 020F9218 0300000a
	; string "%4d/%4d"
	ldr      r1, [pc, #0x1c]          ; 020F921C 1c109fe5
	ldr      r3, [sp, #4]             ; 020F9220 04309de5
	mov      r2, r8                   ; 020F9224 0820a0e1
	bl       Sub_0208D8E0             ; 020F9228 ac51feeb
.loc_020F922C:
	mov      r0, #1                   ; 020F922C 0100a0e3
	add      sp, sp, #0x18            ; 020F9230 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F9234 f88fbde8
	.word    0x0215B1D8          ; 020F9238
	; ptr to string "%4d/%4d"
	.word    0x0215B1DC          ; 020F923C
	; ptr to string "%4d/%4d"
	.word    0x0215B1E4          ; 020F9240


Sub_020F9244::
; Contains a loop
; arm at 0x020F9244, 0xAC bytes
; calls: ObjFlagsSet, ObjFlagsClear, Sub_0208D9E0, Sub_0209AE40
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020F9244 f8432de9
	mov      r7, #0x10                ; 020F9248 1070a0e3
	mov      r5, r0                   ; 020F924C 0050a0e1
	mov      r4, r1                   ; 020F9250 0140a0e1
	mov      sb, #0                   ; 020F9254 0090a0e3
	mov      r8, r7                   ; 020F9258 0780a0e1
	mvn      r6, #0                   ; 020F925C 0060e0e3
.loc_020F9260:
	add      r0, r5, sb, lsl #2       ; 020F9260 090185e0
	ldr      r0, [r0, #4]             ; 020F9264 040090e5
	cmp      r0, r6                   ; 020F9268 060050e1
	beq      .loc_020F928C            ; 020F926C 0600000a
	cmp      r4, #0                   ; 020F9270 000054e3
	beq      .loc_020F9284            ; 020F9274 0200000a
	mov      r1, r8                   ; 020F9278 0810a0e1
	bl       ObjFlagsSet              ; 020F927C 802ffeeb
	b        .loc_020F928C            ; 020F9280 010000ea
.loc_020F9284:
	mov      r1, r7                   ; 020F9284 0710a0e1
	bl       ObjFlagsClear            ; 020F9288 872ffeeb
.loc_020F928C:
	add      sb, sb, #1               ; 020F928C 019089e2
	cmp      sb, #5                   ; 020F9290 050059e3
	blt      .loc_020F9260            ; 020F9294 f1ffffba
	mov      r6, #0                   ; 020F9298 0060a0e3
.loc_020F929C:
	add      r0, r5, r6, lsl #2       ; 020F929C 060185e0
	ldr      r0, [r0, #0x18]          ; 020F92A0 180090e5
	cmp      r0, #0                   ; 020F92A4 000050e3
	beq      .loc_020F92B4            ; 020F92A8 0100000a
	mov      r1, r4                   ; 020F92AC 0410a0e1
	bl       Sub_0208D9E0             ; 020F92B0 ca51feeb
.loc_020F92B4:
	add      r6, r6, #1               ; 020F92B4 016086e2
	cmp      r6, #4                   ; 020F92B8 040056e3
	blt      .loc_020F929C            ; 020F92BC f6ffffba
	mov      r6, #0                   ; 020F92C0 0060a0e3
.loc_020F92C4:
	add      r0, r5, r6, lsl #2       ; 020F92C4 060185e0
	ldr      r0, [r0, #0x28]          ; 020F92C8 280090e5
	cmp      r0, #0                   ; 020F92CC 000050e3
	beq      .loc_020F92DC            ; 020F92D0 0100000a
	mov      r1, r4                   ; 020F92D4 0410a0e1
	bl       Sub_0209AE40             ; 020F92D8 d886feeb
.loc_020F92DC:
	add      r6, r6, #1               ; 020F92DC 016086e2
	cmp      r6, #2                   ; 020F92E0 020056e3
	blt      .loc_020F92C4            ; 020F92E4 f6ffffba
	mov      r0, #1                   ; 020F92E8 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F92EC f883bde8


BackupReadFlash::
; General logic (not yet identified)
; arm at 0x020F92F0, 0x74 bytes, class: backup
; calls: BackupSub_02010918, BackupLockGet, BackupSub_0200FCC8, BackupSub_0201086C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020F92F0 f0402de9
	sub      sp, sp, #0x14            ; 020F92F4 14d04de2
	mov      r7, r0                   ; 020F92F8 0070a0e1
	mov      r6, r1                   ; 020F92FC 0160a0e1
	mov      r5, r2                   ; 020F9300 0250a0e1
	bl       BackupSub_02010918       ; 020F9304 835dfceb
	and      r0, r0, #0xff            ; 020F9308 ff0000e2
	cmp      r0, #2                   ; 020F930C 020050e3
	addne    sp, sp, #0x14            ; 020F9310 14d08d12
	movne    r0, #5                   ; 020F9314 0500a013
	popne    {r4, r5, r6, r7, pc}     ; 020F9318 f080bd18
	bl       BackupLockGet            ; 020F931C 0d8cfeeb
	bl       BackupSub_0200FCC8       ; 020F9320 685afceb
	mov      r4, #0                   ; 020F9324 0040a0e3
	str      r4, [sp]                 ; 020F9328 00408de5
	mov      r1, #1                   ; 020F932C 0110a0e3
	str      r1, [sp, #4]             ; 020F9330 04108de5
	mov      r0, #6                   ; 020F9334 0600a0e3
	str      r0, [sp, #8]             ; 020F9338 08008de5
	str      r1, [sp, #0xc]           ; 020F933C 0c108de5
	mov      r0, r7                   ; 020F9340 0700a0e1
	mov      r1, r6                   ; 020F9344 0610a0e1
	mov      r2, r5                   ; 020F9348 0520a0e1
	mov      r3, r4                   ; 020F934C 0430a0e1
	str      r4, [sp, #0x10]          ; 020F9350 10408de5
	bl       BackupSub_0201086C       ; 020F9354 445dfceb
	mov      r0, r4                   ; 020F9358 0400a0e1
	add      sp, sp, #0x14            ; 020F935C 14d08de2
	pop      {r4, r5, r6, r7, pc}     ; 020F9360 f080bde8


BackupWriteFlash::
; General logic (not yet identified)
; arm at 0x020F9364, 0x7C bytes, class: backup
; calls: BackupSub_02010918, BackupLockGet, BackupSub_0200FCC8, BackupSub_0201086C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020F9364 f0402de9
	sub      sp, sp, #0x14            ; 020F9368 14d04de2
	mov      r7, r0                   ; 020F936C 0070a0e1
	mov      r6, r1                   ; 020F9370 0160a0e1
	mov      r5, r2                   ; 020F9374 0250a0e1
	bl       BackupSub_02010918       ; 020F9378 665dfceb
	and      r0, r0, #0xff            ; 020F937C ff0000e2
	cmp      r0, #2                   ; 020F9380 020050e3
	addne    sp, sp, #0x14            ; 020F9384 14d08d12
	movne    r0, #5                   ; 020F9388 0500a013
	popne    {r4, r5, r6, r7, pc}     ; 020F938C f080bd18
	bl       BackupLockGet            ; 020F9390 f08bfeeb
	bl       BackupSub_0200FCC8       ; 020F9394 4b5afceb
	mov      r4, #0                   ; 020F9398 0040a0e3
	str      r4, [sp]                 ; 020F939C 00408de5
	mov      r0, #1                   ; 020F93A0 0100a0e3
	str      r0, [sp, #4]             ; 020F93A4 04008de5
	mov      r0, #7                   ; 020F93A8 0700a0e3
	str      r0, [sp, #8]             ; 020F93AC 08008de5
	mov      ip, #0xa                 ; 020F93B0 0ac0a0e3
	mov      r0, r6                   ; 020F93B4 0600a0e1
	mov      r1, r7                   ; 020F93B8 0710a0e1
	mov      r2, r5                   ; 020F93BC 0520a0e1
	mov      r3, r4                   ; 020F93C0 0430a0e1
	str      ip, [sp, #0xc]           ; 020F93C4 0cc08de5
	mov      r5, #2                   ; 020F93C8 0250a0e3
	str      r5, [sp, #0x10]          ; 020F93CC 10508de5
	bl       BackupSub_0201086C       ; 020F93D0 255dfceb
	mov      r0, r4                   ; 020F93D4 0400a0e1
	add      sp, sp, #0x14            ; 020F93D8 14d08de2
	pop      {r4, r5, r6, r7, pc}     ; 020F93DC f080bde8


Sub_020F93E0::
; General logic (not yet identified)
; arm at 0x020F93E0, 0x4 bytes
; called from 2 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020F93E0 0f002de9


Sub_020F93E4::
; General logic (not yet identified)
; arm at 0x020F93E4, 0x74 bytes
; calls: TaskCreate, Sub_020AF1BC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020F93E4 08402de9
	; func pointer
	ldr      r0, [pc, #0x58]          ; 020F93E8 58009fe5
	mov      r1, #0x200               ; 020F93EC 021ca0e3
	bl       TaskCreate               ; 020F93F0 0dfffdeb
	; func pointer
	ldr      r2, [pc, #0x50]          ; 020F93F4 50209fe5
	mov      lr, #0                   ; 020F93F8 00e0a0e3
	ldr      r1, [pc, #0x4c]          ; 020F93FC 4c109fe5
	str      r2, [r0, #0x10]          ; 020F9400 102080e5
	str      r1, [r0, #0x20]          ; 020F9404 201080e5
	str      lr, [r0, #0x28]          ; 020F9408 28e080e5
	sub      ip, lr, #1               ; 020F940C 01c04ee2
	str      ip, [r0, #0x2c]          ; 020F9410 2cc080e5
	ldr      r3, [r0, #0x14]          ; 020F9414 143090e5
	ldr      r1, [pc, #0x34]          ; 020F9418 34109fe5
	ldr      r2, [sp, #0xc]           ; 020F941C 0c209de5
	str      r3, [r1]                 ; 020F9420 003081e5
	str      lr, [r0, #0x24]          ; 020F9424 24e080e5
	ldr      r1, [sp, #8]             ; 020F9428 08109de5
	str      r2, [r0, #0x34]          ; 020F942C 342080e5
	str      r1, [r0, #0x30]          ; 020F9430 301080e5
	str      ip, [r2]                 ; 020F9434 00c082e5
	bl       Sub_020AF1BC             ; 020F9438 5fd7feeb
	pop      {r3, lr}                 ; 020F943C 0840bde8
	add      sp, sp, #0x10            ; 020F9440 10d08de2
	bx       lr                       ; 020F9444 1eff2fe1
	; func pointer -> SaveWriteTask
	.word    0x020F9458          ; 020F9448
	; func pointer -> SaveWriteTaskEnd
	.word    0x020F9624          ; 020F944C
	.word    0x53415648          ; 020F9450
	.word    0x0223B598          ; 020F9454


SaveWriteTask::
; General logic (not yet identified)
; arm at 0x020F9458, 0x1CC bytes
; calls: TaskGetCurrent, SaveUpdateInfo, SaveSub_020AD048, SaveOpen, SaveFillBuffer, SaveRequestWrite, SaveUpdate, SaveIsDone ...
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020F9458 10402de9
	bl       TaskGetCurrent           ; 020F945C 37fffdeb
	mov      r4, r0                   ; 020F9460 0040a0e1
	ldr      r0, [r4, #0x1c]          ; 020F9464 1c0094e5
	cmp      r0, #0                   ; 020F9468 000050e3
	subne    r0, r0, #1               ; 020F946C 01004012
	strne    r0, [r4, #0x1c]          ; 020F9470 1c008415
	popne    {r4, pc}                 ; 020F9474 1080bd18
	ldr      r1, [r4, #0x2c]          ; 020F9478 2c1094e5
	mvn      r0, #0                   ; 020F947C 0000e0e3
	cmp      r1, r0                   ; 020F9480 000051e1
	strne    r1, [r4, #0x28]          ; 020F9484 28108415
	strne    r0, [r4, #0x2c]          ; 020F9488 2c008415
	ldr      r2, [r4, #0x28]          ; 020F948C 282094e5
	cmp      r2, #0x258               ; 020F9490 960f52e3
	bgt      .loc_020F94E0            ; 020F9494 110000ca
	bge      .loc_020F95EC            ; 020F9498 530000aa
	cmp      r2, #0xcc                ; 020F949C cc0052e3
	bgt      .loc_020F94D4            ; 020F94A0 0b0000ca
	subs     r0, r2, #0xc8            ; 020F94A4 c80052e2
	addpl    pc, pc, r0, lsl #2       ; 020F94A8 00f18f50
	b        .loc_020F94C4            ; 020F94AC 040000ea
.loc_020F94B0:
	b        .loc_020F9528            ; 020F94B0 1c0000ea
.loc_020F94B4:
	b        .loc_020F9534            ; 020F94B4 1e0000ea
.loc_020F94B8:
	b        .loc_020F9548            ; 020F94B8 220000ea
.loc_020F94BC:
	b        .loc_020F956C            ; 020F94BC 2a0000ea
.loc_020F94C0:
	b        .loc_020F9580            ; 020F94C0 2e0000ea
.loc_020F94C4:
	cmp      r2, #0                   ; 020F94C4 000052e3
	moveq    r0, #0xc8                ; 020F94C8 c800a003
	streq    r0, [r4, #0x2c]          ; 020F94CC 2c008405
	pop      {r4, pc}                 ; 020F94D0 1080bde8
.loc_020F94D4:
	cmp      r2, #0x190               ; 020F94D4 190e52e3
	beq      .loc_020F95D4            ; 020F94D8 3d00000a
	pop      {r4, pc}                 ; 020F94DC 1080bde8
.loc_020F94E0:
	ldr      r1, [pc, #0x134]         ; 020F94E0 34119fe5
	cmp      r2, r1                   ; 020F94E4 010052e1
	bgt      .loc_020F9500            ; 020F94E8 040000ca
	bge      .loc_020F9604            ; 020F94EC 440000aa
	sub      r0, r1, #1               ; 020F94F0 010041e2
	cmp      r2, r0                   ; 020F94F4 000052e1
	beq      .loc_020F9604            ; 020F94F8 4100000a
	pop      {r4, pc}                 ; 020F94FC 1080bde8
.loc_020F9500:
	add      r0, r1, #1               ; 020F9500 010081e2
	cmp      r2, r0                   ; 020F9504 000052e1
	bgt      .loc_020F9518            ; 020F9508 020000ca
	addeq    r0, r2, #1               ; 020F950C 01008202
	streq    r0, [r4, #0x2c]          ; 020F9510 2c008405
	pop      {r4, pc}                 ; 020F9514 1080bde8
.loc_020F9518:
	add      r0, r1, #2               ; 020F9518 020081e2
	cmp      r2, r0                   ; 020F951C 000052e1
	beq      .loc_020F9610            ; 020F9520 3a00000a
	pop      {r4, pc}                 ; 020F9524 1080bde8
.loc_020F9528:
	add      r0, r2, #1               ; 020F9528 010082e2
	str      r0, [r4, #0x2c]          ; 020F952C 2c0084e5
	pop      {r4, pc}                 ; 020F9530 1080bde8
.loc_020F9534:
	add      r0, r2, #1               ; 020F9534 010082e2
	str      r0, [r4, #0x2c]          ; 020F9538 2c0084e5
	mov      r0, #0x1e                ; 020F953C 1e00a0e3
	str      r0, [r4, #0x1c]          ; 020F9540 1c0084e5
	pop      {r4, pc}                 ; 020F9544 1080bde8
.loc_020F9548:
	mov      r0, #0                   ; 020F9548 0000a0e3
	bl       SaveUpdateInfo           ; 020F954C 5f0000eb
	bl       SaveSub_020AD048         ; 020F9550 bccefeeb
	bl       SaveOpen                 ; 020F9554 9f87feeb
	ldr      r0, [r4, #0x30]          ; 020F9558 300094e5
	bl       SaveFillBuffer           ; 020F955C 3f0000eb
	ldr      r0, [r4, #0x28]          ; 020F9560 280094e5
	add      r0, r0, #1               ; 020F9564 010080e2
	str      r0, [r4, #0x2c]          ; 020F9568 2c0084e5
.loc_020F956C:
	bl       SaveRequestWrite         ; 020F956C cd87feeb
	ldr      r0, [r4, #0x28]          ; 020F9570 280094e5
	add      r0, r0, #1               ; 020F9574 010080e2
	str      r0, [r4, #0x2c]          ; 020F9578 2c0084e5
	pop      {r4, pc}                 ; 020F957C 1080bde8
.loc_020F9580:
	bl       SaveUpdate               ; 020F9580 2088feeb
	cmp      r0, #1                   ; 020F9584 010050e3
	bne      .loc_020F95A8            ; 020F9588 0600001a
	bl       SaveIsDone               ; 020F958C d887feeb
	cmp      r0, #0                   ; 020F9590 000050e3
	popeq    {r4, pc}                 ; 020F9594 1080bd08
	mov      r0, #0x190               ; 020F9598 190ea0e3
	str      r0, [r4, #0x2c]          ; 020F959C 2c0084e5
	bl       SaveTimeSet              ; 020F95A0 15cffeeb
	pop      {r4, pc}                 ; 020F95A4 1080bde8
.loc_020F95A8:
	ldr      r0, [r4, #0x24]          ; 020F95A8 240094e5
	tst      r0, #1                   ; 020F95AC 010010e3
	movne    r0, #0x258               ; 020F95B0 960fa013
	strne    r0, [r4, #0x2c]          ; 020F95B4 2c008415
	popne    {r4, pc}                 ; 020F95B8 1080bd18
	orr      r0, r0, #1               ; 020F95BC 010080e3
	str      r0, [r4, #0x24]          ; 020F95C0 240084e5
	ldr      r0, [r4, #0x28]          ; 020F95C4 280094e5
	sub      r0, r0, #1               ; 020F95C8 010040e2
	str      r0, [r4, #0x2c]          ; 020F95CC 2c0084e5
	pop      {r4, pc}                 ; 020F95D0 1080bde8
.loc_020F95D4:
	ldr      r0, [pc, #0x40]          ; 020F95D4 40009fe5
	mov      r1, #0                   ; 020F95D8 0010a0e3
	str      r0, [r4, #0x2c]          ; 020F95DC 2c0084e5
	ldr      r0, [r4, #0x34]          ; 020F95E0 340094e5
	str      r1, [r0]                 ; 020F95E4 001080e5
	pop      {r4, pc}                 ; 020F95E8 1080bde8
.loc_020F95EC:
	ldr      r0, [pc, #0x2c]          ; 020F95EC 2c009fe5
	mov      r1, #1                   ; 020F95F0 0110a0e3
	str      r0, [r4, #0x2c]          ; 020F95F4 2c0084e5
	ldr      r0, [r4, #0x34]          ; 020F95F8 340094e5
	str      r1, [r0]                 ; 020F95FC 001080e5
	pop      {r4, pc}                 ; 020F9600 1080bde8
.loc_020F9604:
	add      r0, r2, #1               ; 020F9604 010082e2
	str      r0, [r4, #0x2c]          ; 020F9608 2c0084e5
	pop      {r4, pc}                 ; 020F960C 1080bde8
.loc_020F9610:
	mov      r0, r4                   ; 020F9610 0400a0e1
	bl       TaskDelete               ; 020F9614 bffefdeb
	pop      {r4, pc}                 ; 020F9618 1080bde8
	.word    0x00002710          ; 020F961C
	.word    0x0000270F          ; 020F9620


SaveWriteTaskEnd::
; General logic (not yet identified)
; arm at 0x020F9624, 0x20 bytes
; calls: TaskGetCurrent, SaveClose
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020F9624 08402de9
	bl       TaskGetCurrent           ; 020F9628 c4fefdeb
	bl       SaveClose                ; 020F962C 8c87feeb
	ldr      r0, [pc, #8]             ; 020F9630 08009fe5
	mov      r1, #0                   ; 020F9634 0010a0e3
	str      r1, [r0]                 ; 020F9638 001080e5
	pop      {r3, pc}                 ; 020F963C 0880bde8
	.word    0x0223B598          ; 020F9640


MenuSub_020F9644::
; Leaf function (calls nothing)
; arm at 0x020F9644, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020F9644 10009fe5
	ldr      r0, [r0]                 ; 020F9648 000090e5
	cmp      r0, #0                   ; 020F964C 000050e3
	moveq    r0, #1                   ; 020F9650 0100a003
	movne    r0, #0                   ; 020F9654 0000a013
	bx       lr                       ; 020F9658 1eff2fe1
	.word    0x0223B598          ; 020F965C


SaveFillBuffer::
; General logic (not yet identified)
; arm at 0x020F9660, 0x34 bytes
; calls: SaveGetBuffer, SaveDataStore
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020F9660 10402de9
	mov      r4, r0                   ; 020F9664 0040a0e1
	bl       SaveGetBuffer            ; 020F9668 c288feeb
	cmp      r4, #0                   ; 020F966C 000054e3
	bne      .loc_020F9684            ; 020F9670 0300001a
	mov      r1, #0                   ; 020F9674 0010a0e3
	mov      r2, r1                   ; 020F9678 0120a0e1
	bl       SaveDataStore            ; 020F967C f6cdfeeb
	pop      {r4, pc}                 ; 020F9680 1080bde8
.loc_020F9684:
	mov      r1, #2                   ; 020F9684 0210a0e3
	mov      r2, #0                   ; 020F9688 0020a0e3
	bl       SaveDataStore            ; 020F968C f2cdfeeb
	pop      {r4, pc}                 ; 020F9690 1080bde8


SaveSub_020F9694::
; Leaf function (calls nothing)
; arm at 0x020F9694, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      ip, [pc, #0xc]           ; 020F9694 0cc09fe5
	stmib    ip, {r0, r1}             ; 020F9698 03008ce9
	str      r2, [ip, #0xc]           ; 020F969C 0c208ce5
	str      r3, [ip, #0x10]          ; 020F96A0 10308ce5
	bx       lr                       ; 020F96A4 1eff2fe1
	.word    0x0223B598          ; 020F96A8


Sub_020F96AC::
; Leaf function (calls nothing)
; arm at 0x020F96AC, 0x24 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F96AC 08402de9
	ldr      ip, [pc, #0x14]          ; 020F96B0 14c09fe5
	mov      lr, r0                   ; 020F96B4 00e0a0e1
	ldm      ip!, {r0, r1, r2, r3}    ; 020F96B8 0f00bce8
	stm      lr!, {r0, r1, r2, r3}    ; 020F96BC 0f00aee8
	ldr      r0, [ip]                 ; 020F96C0 00009ce5
	str      r0, [lr]                 ; 020F96C4 00008ee5
	pop      {r3, pc}                 ; 020F96C8 0880bde8
	.word    0x0223B59C          ; 020F96CC


SaveUpdateInfo::
; General logic (not yet identified)
; arm at 0x020F96D0, 0x58 bytes
; calls: PlayTimeGet, SaveGetMap, SaveSub_020F9694
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020F96D0 08402de9
	sub      sp, sp, #0x10            ; 020F96D4 10d04de2
	cmp      r0, #0                   ; 020F96D8 000050e3
	addne    sp, sp, #0x10            ; 020F96DC 10d08d12
	popne    {r3, pc}                 ; 020F96E0 0880bd18
	add      r0, sp, #0               ; 020F96E4 00008de2
	add      r1, sp, #4               ; 020F96E8 04108de2
	add      r2, sp, #8               ; 020F96EC 08208de2
	bl       PlayTimeGet              ; 020F96F0 f7cefeeb
	bl       SaveGetMap               ; 020F96F4 b0d1feeb
	mov      r3, r0                   ; 020F96F8 0030a0e1
	ldr      r0, [sp]                 ; 020F96FC 00009de5
	ldr      r1, [sp, #4]             ; 020F9700 04109de5
	ldr      r2, [sp, #8]             ; 020F9704 08209de5
	str      r3, [sp, #0xc]           ; 020F9708 0c308de5
	bl       SaveSub_020F9694         ; 020F970C e0ffffeb
	ldr      r0, [pc, #0xc]           ; 020F9710 0c009fe5
	mov      r1, #0                   ; 020F9714 0010a0e3
	str      r1, [r0, #0x14]          ; 020F9718 141080e5
	add      sp, sp, #0x10            ; 020F971C 10d08de2
	pop      {r3, pc}                 ; 020F9720 0880bde8
	.word    0x0223B598          ; 020F9724


Sub_020F9728::
; General logic (not yet identified)
; arm at 0x020F9728, 0x4 bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020F9728 0f002de9


Sub_020F972C::
; General logic (not yet identified)
; arm at 0x020F972C, 0x68 bytes
; calls: TaskCreate
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020F972C 08402de9
	; func pointer
	ldr      r0, [pc, #0x4c]          ; 020F9730 4c009fe5
	mov      r1, #0x200               ; 020F9734 021ca0e3
	bl       TaskCreate               ; 020F9738 3bfefdeb
	; func pointer
	ldr      r2, [pc, #0x44]          ; 020F973C 44209fe5
	mov      r3, #0                   ; 020F9740 0030a0e3
	ldr      r1, [pc, #0x40]          ; 020F9744 40109fe5
	str      r2, [r0, #0x10]          ; 020F9748 102080e5
	str      r1, [r0, #0x1c]          ; 020F974C 1c1080e5
	str      r3, [r0, #0x20]          ; 020F9750 203080e5
	sub      r2, r3, #1               ; 020F9754 012043e2
	str      r2, [r0, #0x24]          ; 020F9758 242080e5
	ldr      r1, [sp, #8]             ; 020F975C 08109de5
	str      r3, [r0, #0x28]          ; 020F9760 283080e5
	str      r1, [r0, #0x40]          ; 020F9764 401080e5
	str      r2, [r1]                 ; 020F9768 002081e5
	ldr      r1, [r0, #0x14]          ; 020F976C 141090e5
	ldr      r0, [pc, #0x18]          ; 020F9770 18009fe5
	str      r1, [r0]                 ; 020F9774 001080e5
	pop      {r3, lr}                 ; 020F9778 0840bde8
	add      sp, sp, #0x10            ; 020F977C 10d08de2
	bx       lr                       ; 020F9780 1eff2fe1
	; func pointer -> SaveLoadTask
	.word    0x020F9794          ; 020F9784
	; func pointer -> Sub_020F9A3C
	.word    0x020F9A3C          ; 020F9788
	.word    0x4C4F4448          ; 020F978C
	.word    0x0223B5B0          ; 020F9790


SaveLoadTask::
; General logic (not yet identified)
; arm at 0x020F9794, 0x2A8 bytes
; calls: PadGetPressed, TaskGetCurrent, SaveLoadStart, SaveLoadUpdate, SaveSlotGet, SaveOpen, SaveRequestRead, SaveUpdate ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020F9794 38402de9
	bl       PadGetPressed            ; 020F9798 0803feeb
	bl       TaskGetCurrent           ; 020F979C 67fefdeb
	mov      r4, r0                   ; 020F97A0 0040a0e1
	ldr      r0, [r4, #0x28]          ; 020F97A4 280094e5
	cmp      r0, #0                   ; 020F97A8 000050e3
	subne    r0, r0, #1               ; 020F97AC 01004012
	strne    r0, [r4, #0x28]          ; 020F97B0 28008415
	popne    {r3, r4, r5, pc}         ; 020F97B4 3880bd18
	ldr      r1, [r4, #0x24]          ; 020F97B8 241094e5
	mvn      r0, #0                   ; 020F97BC 0000e0e3
	cmp      r1, r0                   ; 020F97C0 000051e1
	strne    r1, [r4, #0x20]          ; 020F97C4 20108415
	strne    r0, [r4, #0x24]          ; 020F97C8 24008415
	ldr      r2, [r4, #0x20]          ; 020F97CC 202094e5
	cmp      r2, #0x7d0               ; 020F97D0 7d0e52e3
	bgt      .loc_020F9840            ; 020F97D4 190000ca
	bge      .loc_020F99F8            ; 020F97D8 860000aa
	cmp      r2, #0x258               ; 020F97DC 960f52e3
	bgt      .loc_020F9808            ; 020F97E0 080000ca
	bge      .loc_020F9930            ; 020F97E4 510000aa
	cmp      r2, #1                   ; 020F97E8 010052e3
	popgt    {r3, r4, r5, pc}         ; 020F97EC 3880bdc8
	cmp      r2, #0                   ; 020F97F0 000052e3
	poplt    {r3, r4, r5, pc}         ; 020F97F4 3880bdb8
	beq      .loc_020F98A8            ; 020F97F8 2a00000a
	cmp      r2, #1                   ; 020F97FC 010052e3
	beq      .loc_020F98C8            ; 020F9800 3000000a
	pop      {r3, r4, r5, pc}         ; 020F9804 3880bde8
.loc_020F9808:
	cmp      r2, #0x25c               ; 020F9808 970f52e3
	bgt      .loc_020F9830            ; 020F980C 070000ca
	ldr      r5, [pc, #0x210]         ; 020F9810 10529fe5
	subs     r0, r2, r5               ; 020F9814 050052e0
	addpl    pc, pc, r0, lsl #2       ; 020F9818 00f18f50
	pop      {r3, r4, r5, pc}         ; 020F981C 3880bde8
.loc_020F9820:
	b        .loc_020F993C            ; 020F9820 450000ea
.loc_020F9824:
	b        .loc_020F9948            ; 020F9824 470000ea
.loc_020F9828:
	b        .loc_020F9960            ; 020F9828 4c0000ea
.loc_020F982C:
	b        .loc_020F997C            ; 020F982C 520000ea
.loc_020F9830:
	ldr      r0, [pc, #0x1f4]         ; 020F9830 f4019fe5
	cmp      r2, r0                   ; 020F9834 000052e1
	beq      .loc_020F99E0            ; 020F9838 6800000a
	pop      {r3, r4, r5, pc}         ; 020F983C 3880bde8
.loc_020F9840:
	ldr      r1, [pc, #0x1e8]         ; 020F9840 e8119fe5
	cmp      r2, r1                   ; 020F9844 010052e1
	bgt      .loc_020F9880            ; 020F9848 0c0000ca
	bge      .loc_020F9A10            ; 020F984C 6f0000aa
	ldr      r0, [pc, #0x1dc]         ; 020F9850 dc019fe5
	cmp      r2, r0                   ; 020F9854 000052e1
	bgt      .loc_020F9870            ; 020F9858 040000ca
	streq    r1, [r4, #0x24]          ; 020F985C 24108405
	ldreq    r0, [r4, #0x40]          ; 020F9860 40009405
	moveq    r1, #3                   ; 020F9864 0310a003
	streq    r1, [r0]                 ; 020F9868 00108005
	pop      {r3, r4, r5, pc}         ; 020F986C 3880bde8
.loc_020F9870:
	sub      r0, r1, #1               ; 020F9870 010041e2
	cmp      r2, r0                   ; 020F9874 000052e1
	beq      .loc_020F9A10            ; 020F9878 6400000a
	pop      {r3, r4, r5, pc}         ; 020F987C 3880bde8
.loc_020F9880:
	add      r0, r1, #1               ; 020F9880 010081e2
	cmp      r2, r0                   ; 020F9884 000052e1
	bgt      .loc_020F9898            ; 020F9888 020000ca
	addeq    r0, r2, #1               ; 020F988C 01008202
	streq    r0, [r4, #0x24]          ; 020F9890 24008405
	pop      {r3, r4, r5, pc}         ; 020F9894 3880bde8
.loc_020F9898:
	add      r0, r1, #2               ; 020F9898 020081e2
	cmp      r2, r0                   ; 020F989C 000052e1
	beq      .loc_020F9A1C            ; 020F98A0 5d00000a
	pop      {r3, r4, r5, pc}         ; 020F98A4 3880bde8
.loc_020F98A8:
	add      r0, r4, #0x30            ; 020F98A8 300084e2
	bl       SaveLoadStart            ; 020F98AC 3e88feeb
	mov      r0, #0                   ; 020F98B0 0000a0e3
	strh     r0, [r4, #0x2c]          ; 020F98B4 bc02c4e1
	ldr      r0, [r4, #0x20]          ; 020F98B8 200094e5
	add      r0, r0, #1               ; 020F98BC 010080e2
	str      r0, [r4, #0x24]          ; 020F98C0 240084e5
	pop      {r3, r4, r5, pc}         ; 020F98C4 3880bde8
.loc_020F98C8:
	add      r0, r4, #0x30            ; 020F98C8 300084e2
	bl       SaveLoadUpdate           ; 020F98CC 4f88feeb
	cmp      r0, #0                   ; 020F98D0 000050e3
	ldrshne  r0, [r4, #0x2c]          ; 020F98D4 fc02d411
	addne    r0, r0, #1               ; 020F98D8 01008012
	strhne   r0, [r4, #0x2c]          ; 020F98DC bc02c411
	popne    {r3, r4, r5, pc}         ; 020F98E0 3880bd18
	ldr      r0, [r4, #0x3c]          ; 020F98E4 3c0094e5
	tst      r0, #1                   ; 020F98E8 010010e3
	ldrne    r0, [pc, #0x138]         ; 020F98EC 38019f15
	strne    r0, [r4, #0x24]          ; 020F98F0 24008415
	popne    {r3, r4, r5, pc}         ; 020F98F4 3880bd18
	tst      r0, #2                   ; 020F98F8 020010e3
	ldrne    r0, [pc, #0x130]         ; 020F98FC 30019f15
	strne    r0, [r4, #0x24]          ; 020F9900 24008415
	popne    {r3, r4, r5, pc}         ; 020F9904 3880bd18
	tst      r0, #4                   ; 020F9908 040010e3
	ldrne    r0, [pc, #0x118]         ; 020F990C 18019f15
	strne    r0, [r4, #0x24]          ; 020F9910 24008415
	popne    {r3, r4, r5, pc}         ; 020F9914 3880bd18
	tst      r0, #8                   ; 020F9918 080010e3
	movne    r0, #0x7d0               ; 020F991C 7d0ea013
	strne    r0, [r4, #0x24]          ; 020F9920 24008415
	moveq    r0, #0x258               ; 020F9924 960fa003
	streq    r0, [r4, #0x24]          ; 020F9928 24008405
	pop      {r3, r4, r5, pc}         ; 020F992C 3880bde8
.loc_020F9930:
	add      r0, r2, #1               ; 020F9930 010082e2
	str      r0, [r4, #0x24]          ; 020F9934 240084e5
	pop      {r3, r4, r5, pc}         ; 020F9938 3880bde8
.loc_020F993C:
	add      r0, r2, #1               ; 020F993C 010082e2
	str      r0, [r4, #0x24]          ; 020F9940 240084e5
	pop      {r3, r4, r5, pc}         ; 020F9944 3880bde8
.loc_020F9948:
	bl       SaveSlotGet              ; 020F9948 1388feeb
	bl       SaveOpen                 ; 020F994C a186feeb
	ldr      r0, [r4, #0x20]          ; 020F9950 200094e5
	add      r0, r0, #1               ; 020F9954 010080e2
	str      r0, [r4, #0x24]          ; 020F9958 240084e5
	pop      {r3, r4, r5, pc}         ; 020F995C 3880bde8
.loc_020F9960:
	bl       SaveRequestRead          ; 020F9960 dc86feeb
	mov      r0, #0                   ; 020F9964 0000a0e3
	strh     r0, [r4, #0x2c]          ; 020F9968 bc02c4e1
	ldr      r0, [r4, #0x20]          ; 020F996C 200094e5
	add      r0, r0, #1               ; 020F9970 010080e2
	str      r0, [r4, #0x24]          ; 020F9974 240084e5
	pop      {r3, r4, r5, pc}         ; 020F9978 3880bde8
.loc_020F997C:
	bl       SaveUpdate               ; 020F997C 2187feeb
	rsb      r1, r5, #0x258           ; 020F9980 961f65e2
	cmp      r0, r1                   ; 020F9984 010050e1
	cmpne    r0, #0                   ; 020F9988 00005013
	beq      .loc_020F99D4            ; 020F998C 1000000a
	cmp      r0, #1                   ; 020F9990 010050e3
	popne    {r3, r4, r5, pc}         ; 020F9994 3880bd18
	bl       SaveIsDone               ; 020F9998 d586feeb
	cmp      r0, #0                   ; 020F999C 000050e3
	popeq    {r3, r4, r5, pc}         ; 020F99A0 3880bd08
	bl       SaveGetBuffer            ; 020F99A4 f387feeb
	mov      r5, #0                   ; 020F99A8 0050a0e3
	mov      r1, r5                   ; 020F99AC 0510a0e1
	bl       SaveDataRestore          ; 020F99B0 73cdfeeb
	bl       SaveClose                ; 020F99B4 aa86feeb
	ldr      r0, [r4, #0x40]          ; 020F99B8 400094e5
	ldr      r1, [pc, #0x6c]          ; 020F99BC 6c109fe5
	str      r5, [r0]                 ; 020F99C0 005080e5
	mov      r0, r5                   ; 020F99C4 0500a0e1
	str      r1, [r4, #0x24]          ; 020F99C8 241084e5
	bl       SaveUpdateInfo           ; 020F99CC 3fffffeb
	pop      {r3, r4, r5, pc}         ; 020F99D0 3880bde8
.loc_020F99D4:
	ldr      r0, [pc, #0x50]          ; 020F99D4 50009fe5
	str      r0, [r4, #0x24]          ; 020F99D8 240084e5
	pop      {r3, r4, r5, pc}         ; 020F99DC 3880bde8
.loc_020F99E0:
	ldr      r0, [pc, #0x50]          ; 020F99E0 50009fe5
	mov      r1, #1                   ; 020F99E4 0110a0e3
	str      r0, [r4, #0x24]          ; 020F99E8 240084e5
	ldr      r0, [r4, #0x40]          ; 020F99EC 400094e5
	str      r1, [r0]                 ; 020F99F0 001080e5
	pop      {r3, r4, r5, pc}         ; 020F99F4 3880bde8
.loc_020F99F8:
	ldr      r0, [pc, #0x30]          ; 020F99F8 30009fe5
	mov      r1, #2                   ; 020F99FC 0210a0e3
	str      r0, [r4, #0x24]          ; 020F9A00 240084e5
	ldr      r0, [r4, #0x40]          ; 020F9A04 400094e5
	str      r1, [r0]                 ; 020F9A08 001080e5
	pop      {r3, r4, r5, pc}         ; 020F9A0C 3880bde8
.loc_020F9A10:
	add      r0, r2, #1               ; 020F9A10 010082e2
	str      r0, [r4, #0x24]          ; 020F9A14 240084e5
	pop      {r3, r4, r5, pc}         ; 020F9A18 3880bde8
.loc_020F9A1C:
	mov      r0, r4                   ; 020F9A1C 0400a0e1
	bl       TaskDelete               ; 020F9A20 bcfdfdeb
	pop      {r3, r4, r5, pc}         ; 020F9A24 3880bde8
	.word    0x00000259          ; 020F9A28
	.word    0x00000708          ; 020F9A2C
	.word    0x00002710          ; 020F9A30
	.word    0x00000898          ; 020F9A34
	.word    0x0000270F          ; 020F9A38


Sub_020F9A3C::
; General logic (not yet identified)
; arm at 0x020F9A3C, 0x1C bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020F9A3C 08402de9
	bl       TaskGetCurrent           ; 020F9A40 befdfdeb
	ldr      r0, [pc, #8]             ; 020F9A44 08009fe5
	mov      r1, #0                   ; 020F9A48 0010a0e3
	str      r1, [r0]                 ; 020F9A4C 001080e5
	pop      {r3, pc}                 ; 020F9A50 0880bde8
	.word    0x0223B5B0          ; 020F9A54


Sub_020F9A58::
; Leaf function (calls nothing)
; arm at 0x020F9A58, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020F9A58 10009fe5
	ldr      r0, [r0]                 ; 020F9A5C 000090e5
	cmp      r0, #0                   ; 020F9A60 000050e3
	moveq    r0, #1                   ; 020F9A64 0100a003
	movne    r0, #0                   ; 020F9A68 0000a013
	bx       lr                       ; 020F9A6C 1eff2fe1
	.word    0x0223B5B0          ; 020F9A70


Sub_020F9A74::
; General logic (not yet identified)
; arm at 0x020F9A74, 0x24 bytes
; calls: Sub_0209BC7C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F9A74 08402de9
	ldr      r1, [pc, #0x14]          ; 020F9A78 14109fe5
	mov      r0, #0                   ; 020F9A7C 0000a0e3
	ldr      r1, [r1]                 ; 020F9A80 001091e5
	cmp      r1, #0                   ; 020F9A84 000051e3
	popeq    {r3, pc}                 ; 020F9A88 0880bd08
	bl       Sub_0209BC7C             ; 020F9A8C 7a88feeb
	pop      {r3, pc}                 ; 020F9A90 0880bde8
	.word    0x0223B5B0          ; 020F9A94

