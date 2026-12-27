; format/format_02114840.s  0x02114840-0x021175CC  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


Format_02114840::
; References strings: "idx=%d" | "flist=%d"
; arm at 0x02114840, 0x554 bytes, class: format
; calls: TaskGetCurrent, Thunk_0207B40C, Sub_02114DB8, Sub_02114EE8, Sub_020930A8, Sub_020E01E0, Sub_020931C0, Sub_0209310C ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 02114840 f0432de9
	sub      sp, sp, #0xd4            ; 02114844 d4d04de2
	bl       TaskGetCurrent           ; 02114848 3c92fdeb
	mov      r8, r0                   ; 0211484C 0080a0e1
	mov      r7, #0                   ; 02114850 0070a0e3
	mov      r6, #1                   ; 02114854 0160a0e3
	ldr      r3, [r8, #0x44]          ; 02114858 443098e5
	; string "idx=%d"
	ldr      r2, [pc, #0x51c]         ; 0211485C 1c259fe5
	mov      r0, r7                   ; 02114860 0700a0e1
	mov      r1, r6                   ; 02114864 0610a0e1
	bl       Thunk_0207B40C           ; 02114868 e79afdeb
	mov      r5, #2                   ; 0211486C 0250a0e3
	ldr      r3, [r8, #0x1c]          ; 02114870 1c3098e5
	; string "flist=%d"
	ldr      r2, [pc, #0x508]         ; 02114874 08259fe5
	mov      r0, r7                   ; 02114878 0700a0e1
	mov      r1, r5                   ; 0211487C 0510a0e1
	bl       Thunk_0207B40C           ; 02114880 e19afdeb
	ldr      r0, [r8, #0x1c]          ; 02114884 1c0098e5
	ldr      r4, [pc, #0x4f8]         ; 02114888 f8449fe5
	cmp      r0, r4                   ; 0211488C 040050e1
	bgt      .loc_021148F0            ; 02114890 160000ca
	bge      .loc_02114B4C            ; 02114894 ac0000aa
	cmp      r0, r4, lsr #1           ; 02114898 a40050e1
	bgt      .loc_021148C8            ; 0211489C 090000ca
	bge      .loc_02114990            ; 021148A0 3a0000aa
	cmp      r0, #0                   ; 021148A4 000050e3
	bgt      .loc_021148B8            ; 021148A8 020000ca
	beq      .loc_02114960            ; 021148AC 2b00000a
	add      sp, sp, #0xd4            ; 021148B0 d4d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 021148B4 f083bde8
.loc_021148B8:
	cmp      r0, #0x3e8               ; 021148B8 fa0f50e3
	beq      .loc_02114978            ; 021148BC 2d00000a
	add      sp, sp, #0xd4            ; 021148C0 d4d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 021148C4 f083bde8
.loc_021148C8:
	sub      r1, r4, #0x3e8           ; 021148C8 fa1f44e2
	cmp      r0, r1                   ; 021148CC 010050e1
	bgt      .loc_021148E0            ; 021148D0 020000ca
	beq      .loc_021149B8            ; 021148D4 3700000a
	add      sp, sp, #0xd4            ; 021148D8 d4d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 021148DC f083bde8
.loc_021148E0:
	cmp      r0, #0x7d0               ; 021148E0 7d0e50e3
	beq      .loc_02114A8C            ; 021148E4 6800000a
	add      sp, sp, #0xd4            ; 021148E8 d4d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 021148EC f083bde8
.loc_021148F0:
	add      r1, r4, #0x3e8           ; 021148F0 fa1f84e2
	cmp      r0, r1                   ; 021148F4 010050e1
	bgt      .loc_0211492C            ; 021148F8 0b0000ca
	bge      .loc_02114CCC            ; 021148FC f20000aa
	add      r1, r4, #0xa             ; 02114900 0a1084e2
	cmp      r0, r1                   ; 02114904 010050e1
	bgt      .loc_02114918            ; 02114908 020000ca
	beq      .loc_02114C34            ; 0211490C c800000a
	add      sp, sp, #0xd4            ; 02114910 d4d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02114914 f083bde8
.loc_02114918:
	add      r1, r4, #0x384           ; 02114918 e11f84e2
	cmp      r0, r1                   ; 0211491C 010050e1
	beq      .loc_02114C74            ; 02114920 d300000a
	add      sp, sp, #0xd4            ; 02114924 d4d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02114928 f083bde8
.loc_0211492C:
	add      r1, r4, #0x7d0           ; 0211492C 7d1e84e2
	cmp      r0, r1                   ; 02114930 010050e1
	bgt      .loc_0211494C            ; 02114934 040000ca
	bge      .loc_02114D50            ; 02114938 040100aa
	cmp      r0, #0xfa0               ; 0211493C fa0e50e3
	beq      .loc_02114CE4            ; 02114940 e700000a
	add      sp, sp, #0xd4            ; 02114944 d4d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02114948 f083bde8
.loc_0211494C:
	ldr      r1, [pc, #0x438]         ; 0211494C 38149fe5
	cmp      r0, r1                   ; 02114950 010050e1
	beq      .loc_02114D68            ; 02114954 0301000a
	add      sp, sp, #0xd4            ; 02114958 d4d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0211495C f083bde8
.loc_02114960:
	mov      r0, r8                   ; 02114960 0800a0e1
	bl       Sub_02114DB8             ; 02114964 130100eb
	mov      r0, #0x3e8               ; 02114968 fa0fa0e3
	add      sp, sp, #0xd4            ; 0211496C d4d08de2
	str      r0, [r8, #0x1c]          ; 02114970 1c0088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02114974 f083bde8
.loc_02114978:
	mov      r0, r8                   ; 02114978 0800a0e1
	bl       Sub_02114EE8             ; 0211497C 590100eb
	lsr      r0, r4, #1               ; 02114980 a400a0e1
	add      sp, sp, #0xd4            ; 02114984 d4d08de2
	str      r0, [r8, #0x1c]          ; 02114988 1c0088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0211498C f083bde8
.loc_02114990:
	mov      r0, r7                   ; 02114990 0700a0e1
	bl       Sub_020930A8             ; 02114994 c3f9fdeb
	ldr      r0, [r8, #0x20]          ; 02114998 200098e5
	mov      r2, r6                   ; 0211499C 0620a0e1
	sub      r1, r5, #3               ; 021149A0 031045e2
	bl       Sub_020E01E0             ; 021149A4 0d2effeb
	sub      r0, r4, #0x3e8           ; 021149A8 fa0f44e2
	add      sp, sp, #0xd4            ; 021149AC d4d08de2
	str      r0, [r8, #0x1c]          ; 021149B0 1c0088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 021149B4 f083bde8
.loc_021149B8:
	bl       Sub_020931C0             ; 021149B8 00fafdeb
	mov      r4, r0                   ; 021149BC 0040a0e1
	add      r0, sp, #0x10            ; 021149C0 10008de2
	add      r1, sp, #0xe             ; 021149C4 0e108de2
	add      r2, sp, #0xc             ; 021149C8 0c208de2
	bl       Sub_0209310C             ; 021149CC cef9fdeb
	ldrsh    r1, [sp, #0xe]           ; 021149D0 fe10dde1
	ldrsh    r0, [sp, #0xc]           ; 021149D4 fc00dde1
	add      r0, r1, r0               ; 021149D8 000081e0
	str      r0, [r8, #0x44]          ; 021149DC 440088e5
	bl       Thunk_0207B370           ; 021149E0 629afdeb
	cmp      r0, #0                   ; 021149E4 000050e3
	beq      .loc_02114A24            ; 021149E8 0d00000a
	bl       TouchGetX                ; 021149EC 6f9afdeb
	mov      r6, r0                   ; 021149F0 0060a0e1
	bl       TouchGetY                ; 021149F4 719afdeb
	mov      r3, r0                   ; 021149F8 0030a0e1
	mov      r1, r7                   ; 021149FC 0710a0e1
	mov      r2, r6                   ; 02114A00 0620a0e1
	ldr      r0, [r8, #0x20]          ; 02114A04 200098e5
	bl       CacheMpu_020E00F0        ; 02114A08 b82dffeb
	sub      r1, r5, #3               ; 02114A0C 031045e2
	cmp      r0, r1                   ; 02114A10 010050e1
	beq      .loc_02114A24            ; 02114A14 0200000a
	mov      r0, r5                   ; 02114A18 0500a0e1
	bl       SoundEffectPlay          ; 02114A1C ecddfdeb
	sub      r4, r5, #4               ; 02114A20 044045e2
.loc_02114A24:
	cmn      r4, #3                   ; 02114A24 030074e3
	addeq    sp, sp, #0xd4            ; 02114A28 d4d08d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02114A2C f083bd08
	mov      r6, #1                   ; 02114A30 0160a0e3
	mov      r0, r6                   ; 02114A34 0600a0e1
	bl       Sub_020930A8             ; 02114A38 9af9fdeb
	mov      r5, #0                   ; 02114A3C 0050a0e3
	ldr      r0, [r8, #0x20]          ; 02114A40 200098e5
	mov      r2, r5                   ; 02114A44 0520a0e1
	sub      r1, r6, #2               ; 02114A48 021046e2
	bl       Sub_020E01E0             ; 02114A4C e32dffeb
	sub      r0, r5, #2               ; 02114A50 020045e2
	cmp      r4, r0                   ; 02114A54 000054e1
	moveq    r0, #0xfa0               ; 02114A58 fa0ea003
	addeq    sp, sp, #0xd4            ; 02114A5C d4d08d02
	streq    r0, [r8, #0x1c]          ; 02114A60 1c008805
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02114A64 f083bd08
	ldr      r2, [r8, #0x40]          ; 02114A68 402098e5
	ldr      r1, [r8, #0x44]          ; 02114A6C 441098e5
	mov      r0, r5                   ; 02114A70 0500a0e1
	ldr      r1, [r2, r1, lsl #3]     ; 02114A74 811192e7
	bl       MsgNameSlotSet           ; 02114A78 af41feeb
	mov      r0, #0x7d0               ; 02114A7C 7d0ea0e3
	add      sp, sp, #0xd4            ; 02114A80 d4d08de2
	str      r0, [r8, #0x1c]          ; 02114A84 1c0088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02114A88 f083bde8
.loc_02114A8C:
	mov      r0, #0x20                ; 02114A8C 2000a0e3
	str      r0, [sp]                 ; 02114A90 00008de5
	str      r0, [sp, #4]             ; 02114A94 04008de5
	mov      r0, r7                   ; 02114A98 0700a0e1
	mov      r1, r7                   ; 02114A9C 0710a0e1
	mov      r2, r7                   ; 02114AA0 0720a0e1
	mov      r3, r7                   ; 02114AA4 0730a0e1
	str      r7, [sp, #8]             ; 02114AA8 08708de5
	bl       GfxDrawClipped           ; 02114AAC 90a2fdeb
	mov      r0, #0x33                ; 02114AB0 3300a0e3
	bl       #0x226ae7c               ; 02114AB4 f05805eb
	ldr      r1, [r8, #0x34]          ; 02114AB8 341098e5
	mov      r2, #0x78                ; 02114ABC 7820a0e3
	bl       MsgExpandEscapes         ; 02114AC0 9e3ffeeb
	ldr      sb, [r8, #0x34]          ; 02114AC4 349098e5
	mov      r0, #0x34                ; 02114AC8 3400a0e3
	bl       #0x226ae7c               ; 02114ACC ea5805eb
	mov      r5, #0x35                ; 02114AD0 3550a0e3
	str      r0, [sp, #0x28]          ; 02114AD4 28008de5
	mov      r0, r5                   ; 02114AD8 0500a0e1
	bl       #0x226ae7c               ; 02114ADC e65805eb
	str      r0, [sp, #0x2c]          ; 02114AE0 2c008de5
	mov      r0, #0xa                 ; 02114AE4 0a00a0e3
	strb     r0, [sp, #0x94]          ; 02114AE8 9400cde5
	mov      r0, #0xb                 ; 02114AEC 0b00a0e3
	strb     r0, [sp, #0x95]          ; 02114AF0 9500cde5
	mov      r0, #0xc                 ; 02114AF4 0c00a0e3
	strb     r0, [sp, #0x96]          ; 02114AF8 9600cde5
	add      r0, r8, #0x2c            ; 02114AFC 2c0088e2
	str      r0, [sp, #0xac]          ; 02114B00 ac008de5
	mov      r0, #0x40                ; 02114B04 4000a0e3
	sub      r1, r5, #0x36            ; 02114B08 361045e2
	orr      r0, r0, #0x10000         ; 02114B0C 010880e3
	str      r1, [sp, #0x90]          ; 02114B10 90108de5
	str      r0, [sp, #0xb0]          ; 02114B14 b0008de5
	mov      r1, sb                   ; 02114B18 0910a0e1
	add      r0, sp, #0x88            ; 02114B1C 88008de2
	add      r2, sp, #0x28            ; 02114B20 28208de2
	str      r6, [sp, #0xa0]          ; 02114B24 a0608de5
	str      r7, [sp, #0x88]          ; 02114B28 88708de5
	str      r7, [sp, #0x8c]          ; 02114B2C 8c708de5
	str      r7, [sp, #0x98]          ; 02114B30 98708de5
	str      r7, [sp, #0x9c]          ; 02114B34 9c708de5
	str      r7, [sp, #0xb4]          ; 02114B38 b4708de5
	bl       MsgWindowOpen            ; 02114B3C df10feeb
	add      sp, sp, #0xd4            ; 02114B40 d4d08de2
	str      r4, [r8, #0x1c]          ; 02114B44 1c4088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02114B48 f083bde8
.loc_02114B4C:
	bl       MsgWindowIsClosed        ; 02114B4C 0518feeb
	cmp      r0, #0                   ; 02114B50 000050e3
	addeq    sp, sp, #0xd4            ; 02114B54 d4d08d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02114B58 f083bd08
	ldr      r0, [r8, #0x2c]          ; 02114B5C 2c0098e5
	cmp      r0, #1                   ; 02114B60 010050e3
	lsreq    r0, r4, #1               ; 02114B64 a400a001
	addeq    sp, sp, #0xd4            ; 02114B68 d4d08d02
	streq    r0, [r8, #0x1c]          ; 02114B6C 1c008805
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02114B70 f083bd08
	mov      r0, #0x3f                ; 02114B74 3f00a0e3
	bl       #0x226ae7c               ; 02114B78 bf5805eb
	ldr      r1, [r8, #0x34]          ; 02114B7C 341098e5
	mov      r2, #0x78                ; 02114B80 7820a0e3
	bl       MsgExpandEscapes         ; 02114B84 6d3ffeeb
	ldr      r5, [r8, #0x34]          ; 02114B88 345098e5
	mov      r0, #0x40                ; 02114B8C 4000a0e3
	bl       #0x226ae7c               ; 02114B90 b95805eb
	mov      sb, #0x41                ; 02114B94 4190a0e3
	str      r0, [sp, #0x14]          ; 02114B98 14008de5
	mov      r0, sb                   ; 02114B9C 0900a0e1
	bl       #0x226ae7c               ; 02114BA0 b55805eb
	str      r0, [sp, #0x18]          ; 02114BA4 18008de5
	mov      r0, #0xa                 ; 02114BA8 0a00a0e3
	strb     r0, [sp, #0x48]          ; 02114BAC 4800cde5
	mov      r0, #0xb                 ; 02114BB0 0b00a0e3
	strb     r0, [sp, #0x49]          ; 02114BB4 4900cde5
	mov      r0, #0xc                 ; 02114BB8 0c00a0e3
	strb     r0, [sp, #0x4a]          ; 02114BBC 4a00cde5
	add      r0, r8, #0x2c            ; 02114BC0 2c0088e2
	str      r0, [sp, #0x60]          ; 02114BC4 60008de5
	mov      r0, #0x20                ; 02114BC8 2000a0e3
	sub      r1, sb, #0x42            ; 02114BCC 421049e2
	str      r0, [sp, #0x64]          ; 02114BD0 64008de5
	mov      r0, #4                   ; 02114BD4 0400a0e3
	str      r1, [sp, #0x44]          ; 02114BD8 44108de5
	str      r7, [sp, #0x3c]          ; 02114BDC 3c708de5
	str      r7, [sp, #0x40]          ; 02114BE0 40708de5
	str      r7, [sp, #0x4c]          ; 02114BE4 4c708de5
	str      r7, [sp, #0x68]          ; 02114BE8 68708de5
	str      r6, [sp, #0x50]          ; 02114BEC 50608de5
	bl       Sub_0209ABDC             ; 02114BF0 f917feeb
	str      r0, [sp, #0x4c]          ; 02114BF4 4c008de5
	mov      r0, #5                   ; 02114BF8 0500a0e3
	ldr      r2, [sp, #0x64]          ; 02114BFC 64209de5
	strh     r0, [sp, #0x80]          ; 02114C00 b008cde1
	orr      r0, r2, #0x8000000       ; 02114C04 020382e3
	orr      r0, r0, #0x10000         ; 02114C08 010880e3
	str      r0, [sp, #0x64]          ; 02114C0C 64008de5
	mov      r1, r5                   ; 02114C10 0510a0e1
	add      r0, sp, #0x3c            ; 02114C14 3c008de2
	add      r2, sp, #0x14            ; 02114C18 14208de2
	str      r6, [sp, #0x54]          ; 02114C1C 54608de5
	bl       MsgWindowOpen            ; 02114C20 a610feeb
	add      r0, r4, #0xa             ; 02114C24 0a0084e2
	add      sp, sp, #0xd4            ; 02114C28 d4d08de2
	str      r0, [r8, #0x1c]          ; 02114C2C 1c0088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02114C30 f083bde8
.loc_02114C34:
	bl       MsgWindowIsClosed        ; 02114C34 cb17feeb
	cmp      r0, #0                   ; 02114C38 000050e3
	addeq    sp, sp, #0xd4            ; 02114C3C d4d08d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02114C40 f083bd08
	ldr      r0, [r8, #0x2c]          ; 02114C44 2c0098e5
	cmp      r0, #1                   ; 02114C48 010050e3
	lsreq    r0, r4, #1               ; 02114C4C a400a001
	addeq    sp, sp, #0xd4            ; 02114C50 d4d08d02
	streq    r0, [r8, #0x1c]          ; 02114C54 1c008805
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02114C58 f083bd08
	mov      r0, r8                   ; 02114C5C 0800a0e1
	bl       Sub_02115014             ; 02114C60 eb0000eb
	add      r0, r4, #0x384           ; 02114C64 e10f84e2
	add      sp, sp, #0xd4            ; 02114C68 d4d08de2
	str      r0, [r8, #0x1c]          ; 02114C6C 1c0088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02114C70 f083bde8
.loc_02114C74:
	ldr      r0, [r8, #0x28]          ; 02114C74 280098e5
	ldr      r1, [r8, #0x44]          ; 02114C78 441098e5
	bl       #0x2266624               ; 02114C7C 684605eb
	mov      r0, #0x42                ; 02114C80 4200a0e3
	bl       #0x226ae7c               ; 02114C84 7c5805eb
	ldr      r1, [r8, #0x34]          ; 02114C88 341098e5
	mov      r2, #0x78                ; 02114C8C 7820a0e3
	bl       MsgExpandEscapes         ; 02114C90 2a3ffeeb
	bl       Sub_02111110             ; 02114C94 1df1ffeb
	; ptr 0x02146040
	ldr      r0, [pc, #0xf0]          ; 02114C98 f0009fe5
	bl       Sub_02111140             ; 02114C9C 27f1ffeb
	ldr      r2, [r8, #0x34]          ; 02114CA0 342098e5
	mov      r1, r5                   ; 02114CA4 0510a0e1
	str      r2, [sp]                 ; 02114CA8 00208de5
	add      r3, r6, #0x400           ; 02114CAC 013b86e2
	mov      r0, r7                   ; 02114CB0 0700a0e1
	mov      r2, r7                   ; 02114CB4 0720a0e1
	bl       Sub_021111B0             ; 02114CB8 3cf1ffeb
	add      r0, r4, #0x3e8           ; 02114CBC fa0f84e2
	add      sp, sp, #0xd4            ; 02114CC0 d4d08de2
	str      r0, [r8, #0x1c]          ; 02114CC4 1c0088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02114CC8 f083bde8
.loc_02114CCC:
	bl       Sub_02111304             ; 02114CCC 8cf1ffeb
	cmp      r0, #0                   ; 02114CD0 000050e3
	movne    r0, #0x3e8               ; 02114CD4 fa0fa013
	add      sp, sp, #0xd4            ; 02114CD8 d4d08de2
	strne    r0, [r8, #0x1c]          ; 02114CDC 1c008815
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02114CE0 f083bde8
.loc_02114CE4:
	mov      r0, r8                   ; 02114CE4 0800a0e1
	bl       Sub_02115014             ; 02114CE8 c90000eb
	ldr      r0, [r8, #0x28]          ; 02114CEC 280098e5
	bl       #0x226629c               ; 02114CF0 694505eb
	cmp      r0, #0                   ; 02114CF4 000050e3
	ldreq    r0, [pc, #0x8c]          ; 02114CF8 8c009f05
	addeq    sp, sp, #0xd4            ; 02114CFC d4d08d02
	streq    r0, [r8, #0x1c]          ; 02114D00 1c008805
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02114D04 f083bd08
	ldr      r0, [r8, #0x28]          ; 02114D08 280098e5
	bl       #0x22662dc               ; 02114D0C 724505eb
	mov      r5, #3                   ; 02114D10 0350a0e3
	mov      r3, #6                   ; 02114D14 0630a0e3
	add      r1, sp, #0x1c            ; 02114D18 1c108de2
	mov      r2, r7                   ; 02114D1C 0720a0e1
	add      r0, r8, #0x30            ; 02114D20 300088e2
	str      r7, [sp, #0x1c]          ; 02114D24 1c708de5
	str      r6, [sp, #0x20]          ; 02114D28 20608de5
	strb     r5, [sp, #0x24]          ; 02114D2C 2450cde5
	strb     r3, [sp, #0x25]          ; 02114D30 2530cde5
	strb     r7, [sp, #0x26]          ; 02114D34 2670cde5
	strb     r7, [sp, #0x27]          ; 02114D38 2770cde5
	bl       SaveScreenStart          ; 02114D3C e3efffeb
	add      r0, r4, #0x7d0           ; 02114D40 7d0e84e2
	add      sp, sp, #0xd4            ; 02114D44 d4d08de2
	str      r0, [r8, #0x1c]          ; 02114D48 1c0088e5
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02114D4C f083bde8
.loc_02114D50:
	ldr      r0, [r8, #0x30]          ; 02114D50 300098e5
	add      sp, sp, #0xd4            ; 02114D54 d4d08de2
	cmp      r0, #0                   ; 02114D58 000050e3
	ldrne    r0, [pc, #0x28]          ; 02114D5C 28009f15
	strne    r0, [r8, #0x1c]          ; 02114D60 1c008815
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02114D64 f083bde8
.loc_02114D68:
	mov      r0, r8                   ; 02114D68 0800a0e1
	bl       Sub_02114DEC             ; 02114D6C 1e0000eb
	mov      r0, r8                   ; 02114D70 0800a0e1
	bl       TaskDelete               ; 02114D74 e790fdeb
	add      sp, sp, #0xd4            ; 02114D78 d4d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02114D7C f083bde8
	; ptr to string "idx=%d"
	.word    0x0215C0D8          ; 02114D80
	; ptr to string "flist=%d"
	.word    0x0215C0E0          ; 02114D84
	.word    0x00000834          ; 02114D88
	.word    0x00001388          ; 02114D8C
	.word    0x02146040          ; 02114D90


Sub_02114D94::
; General logic (not yet identified)
; arm at 0x02114D94, 0x24 bytes
; calls: TaskGetCurrent, Sub_0211476C
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02114D94 10402de9
	bl       TaskGetCurrent           ; 02114D98 e890fdeb
	mov      r4, r0                   ; 02114D9C 0040a0e1
	add      r0, r4, #0x48            ; 02114DA0 480084e2
	bl       Sub_0211476C             ; 02114DA4 70feffeb
	ldr      r0, [r4, #0x24]          ; 02114DA8 240094e5
	mov      r1, #1                   ; 02114DAC 0110a0e3
	str      r1, [r0]                 ; 02114DB0 001080e5
	pop      {r4, pc}                 ; 02114DB4 1080bde8


Sub_02114DB8::
; General logic (not yet identified)
; arm at 0x02114DB8, 0x34 bytes
; calls: HeapAlloc, AllocCountInc
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02114DB8 38402de9
	ldr      r1, [pc, #0x24]          ; 02114DBC 24109fe5
	mov      r5, r0                   ; 02114DC0 0050a0e1
	ldr      r0, [r1]                 ; 02114DC4 000091e5
	mov      r1, #0xf0                ; 02114DC8 f010a0e3
	mov      r2, #4                   ; 02114DCC 0420a0e3
	bl       HeapAlloc                ; 02114DD0 3d4efceb
	movs     r4, r0                   ; 02114DD4 0040b0e1
	beq      .loc_02114DE0            ; 02114DD8 0000000a
	bl       AllocCountInc            ; 02114DDC cd94fdeb
.loc_02114DE0:
	str      r4, [r5, #0x34]          ; 02114DE0 344085e5
	pop      {r3, r4, r5, pc}         ; 02114DE4 3880bde8
	.word    0x02173614          ; 02114DE8


Sub_02114DEC::
; General logic (not yet identified)
; arm at 0x02114DEC, 0x2C bytes
; calls: AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02114DEC 10402de9
	ldr      r4, [r0, #0x34]          ; 02114DF0 344090e5
	cmp      r4, #0                   ; 02114DF4 000054e3
	beq      .loc_02114E00            ; 02114DF8 0000000a
	bl       AllocCountDec            ; 02114DFC cb94fdeb
.loc_02114E00:
	ldr      r0, [pc, #0xc]           ; 02114E00 0c009fe5
	mov      r1, r4                   ; 02114E04 0410a0e1
	ldr      r0, [r0]                 ; 02114E08 000090e5
	bl       HeapFree                 ; 02114E0C 3a4efceb
	pop      {r4, pc}                 ; 02114E10 1080bde8
	.word    0x02173614          ; 02114E14


Sub_02114E18::
; Contains a loop
; arm at 0x02114E18, 0xD0 bytes
; calls: Sub_02093754, Sub_0209310C, Sub_0209327C, Sub_0209320C, Sub_02093398
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 02114E18 f0432de9
	sub      sp, sp, #0xc             ; 02114E1C 0cd04de2
	bl       Sub_02093754             ; 02114E20 4bfafdeb
	movs     r5, r0                   ; 02114E24 0050b0e1
	addeq    sp, sp, #0xc             ; 02114E28 0cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02114E2C f083bd08
	add      r0, sp, #8               ; 02114E30 08008de2
	add      r1, sp, #6               ; 02114E34 06108de2
	add      r2, sp, #4               ; 02114E38 04208de2
	bl       Sub_0209310C             ; 02114E3C b2f8fdeb
	mov      r4, #0                   ; 02114E40 0040a0e3
	mov      r6, #0xc                 ; 02114E44 0c60a0e3
	mov      r0, r4                   ; 02114E48 0400a0e1
	mov      r1, r6                   ; 02114E4C 0610a0e1
	bl       Sub_0209327C             ; 02114E50 09f9fdeb
	mov      r1, r6                   ; 02114E54 0610a0e1
	mov      r0, #1                   ; 02114E58 0100a0e3
	bl       Sub_0209327C             ; 02114E5C 06f9fdeb
	mov      r1, r6                   ; 02114E60 0610a0e1
	mov      r0, #2                   ; 02114E64 0200a0e3
	bl       Sub_0209327C             ; 02114E68 03f9fdeb
	mov      r1, r6                   ; 02114E6C 0610a0e1
	mov      r0, #3                   ; 02114E70 0300a0e3
	bl       Sub_0209327C             ; 02114E74 00f9fdeb
	ldrsh    r0, [sp, #8]             ; 02114E78 f800dde1
	cmp      r0, #0                   ; 02114E7C 000050e3
	addle    sp, sp, #0xc             ; 02114E80 0cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, pc} ; 02114E84 f083bdd8
	mov      r7, r4                   ; 02114E88 0470a0e1
	mov      r6, #0x18                ; 02114E8C 1860a0e3
.loc_02114E90:
	ldrsh    r1, [sp, #6]             ; 02114E90 f610dde1
	ldr      sb, [r5, #4]             ; 02114E94 049095e5
	mov      r0, r4                   ; 02114E98 0400a0e1
	add      r8, r4, r1               ; 02114E9C 018084e0
	add      r1, sb, r8, lsl #3       ; 02114EA0 881189e0
	ldrsh    r1, [r1, #6]             ; 02114EA4 f610d1e1
	bl       Sub_0209320C             ; 02114EA8 d7f8fdeb
	ldr      ip, [sb, r8, lsl #3]     ; 02114EAC 88c199e7
	mov      r0, r4                   ; 02114EB0 0400a0e1
	mov      r1, r7                   ; 02114EB4 0710a0e1
	mov      r2, r6                   ; 02114EB8 0620a0e1
	mov      r3, r7                   ; 02114EBC 0730a0e1
	str      ip, [sp]                 ; 02114EC0 00c08de5
	bl       Sub_02093398             ; 02114EC4 33f9fdeb
	add      r0, r4, #1               ; 02114EC8 010084e2
	lsl      r0, r0, #0x10            ; 02114ECC 0008a0e1
	ldrsh    r1, [sp, #8]             ; 02114ED0 f810dde1
	asr      r4, r0, #0x10            ; 02114ED4 4048a0e1
	cmp      r1, r0, asr #16          ; 02114ED8 400851e1
	bgt      .loc_02114E90            ; 02114EDC ebffffca
	add      sp, sp, #0xc             ; 02114EE0 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02114EE4 f083bde8


Sub_02114EE8::
; References strings: "%2d/%2d"
; arm at 0x02114EE8, 0x12C bytes
; calls: Sub_0211504C, Sub_02092E88, Sub_02092ECC, Sub_02092EF8, Sub_020930A8, Sub_021108E8, Sub_02110BBC, Sub_020DFEAC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 02114EE8 f0402de9
	sub      sp, sp, #0x54            ; 02114EEC 54d04de2
	mov      r7, r0                   ; 02114EF0 0070a0e1
	ldr      r1, [r7, #0x28]          ; 02114EF4 281097e5
	add      r0, r7, #0x3c            ; 02114EF8 3c0087e2
	bl       Sub_0211504C             ; 02114EFC 520000eb
	mov      r4, #0x200               ; 02114F00 024ca0e3
	mov      r0, r4                   ; 02114F04 0400a0e1
	bl       Sub_02092E88             ; 02114F08 def7fdeb
	mov      r6, #0                   ; 02114F0C 0060a0e3
	mov      r0, #2                   ; 02114F10 0200a0e3
	; func pointer
	ldr      r1, [pc, #0xec]          ; 02114F14 ec109fe5
	strh     r4, [sp, #0x24]          ; 02114F18 b442cde1
	str      r1, [sp, #0x10]          ; 02114F1C 10108de5
	str      r6, [sp, #0xc]           ; 02114F20 0c608de5
	str      r6, [sp, #0x14]          ; 02114F24 14608de5
	str      r6, [sp, #0x1c]          ; 02114F28 1c608de5
	strh     r6, [sp, #0x26]          ; 02114F2C b662cde1
	strh     r6, [sp, #0x28]          ; 02114F30 b862cde1
	strh     r6, [sp, #0x2a]          ; 02114F34 ba62cde1
	str      r0, [sp, #0x20]          ; 02114F38 20008de5
	strh     r0, [sp, #0x2c]          ; 02114F3C bc02cde1
	ldr      r0, [r7, #0x3c]          ; 02114F40 3c0097e5
	mov      r5, #1                   ; 02114F44 0150a0e3
	strh     r0, [sp, #0x2e]          ; 02114F48 be02cde1
	orr      r0, r6, #0x1000          ; 02114F4C 010a86e3
	add      r1, r7, #0x3c            ; 02114F50 3c1087e2
	mov      r4, #4                   ; 02114F54 0440a0e3
	str      r0, [sp, #0x3c]          ; 02114F58 3c008de5
	mov      r0, #0x3e                ; 02114F5C 3e00a0e3
	str      r1, [sp, #0x18]          ; 02114F60 18108de5
	strh     r5, [sp, #0x30]          ; 02114F64 b053cde1
	strh     r4, [sp, #0x32]          ; 02114F68 b243cde1
	strh     r6, [sp, #0x34]          ; 02114F6C b463cde1
	strh     r6, [sp, #0x36]          ; 02114F70 b663cde1
	strh     r5, [sp, #0x38]          ; 02114F74 b853cde1
	strh     r6, [sp, #0x40]          ; 02114F78 b064cde1
	bl       #0x226ae7c               ; 02114F7C be5705eb
	str      r0, [sp, #0x48]          ; 02114F80 48008de5
	add      r0, sp, #0xc             ; 02114F84 0c008de2
	bl       Sub_02092ECC             ; 02114F88 cff7fdeb
	bl       Sub_02092EF8             ; 02114F8C d9f7fdeb
	mov      r0, r5                   ; 02114F90 0500a0e1
	bl       Sub_020930A8             ; 02114F94 43f8fdeb
	mov      r0, #0x15                ; 02114F98 1500a0e3
	str      r0, [sp]                 ; 02114F9C 00008de5
	mov      r0, #3                   ; 02114FA0 0300a0e3
	str      r0, [sp, #4]             ; 02114FA4 04008de5
	mov      r0, #8                   ; 02114FA8 0800a0e3
	str      r0, [sp, #8]             ; 02114FAC 08008de5
	mov      r0, r6                   ; 02114FB0 0600a0e1
	mov      r1, r5                   ; 02114FB4 0510a0e1
	mov      r2, r5                   ; 02114FB8 0520a0e1
	mov      r3, #0xb                 ; 02114FBC 0b30a0e3
	bl       Sub_021108E8             ; 02114FC0 48eeffeb
	str      r0, [r7, #0x38]          ; 02114FC4 380087e5
	mov      r1, #0x20                ; 02114FC8 2010a0e3
	strh     r1, [r0, #0x66]          ; 02114FCC b616c0e1
	ldr      r0, [r7, #0x38]          ; 02114FD0 380097e5
	; string "%2d/%2d"
	ldr      r1, [pc, #0x30]          ; 02114FD4 30109fe5
	ldr      r2, [r7, #0x3c]          ; 02114FD8 3c2097e5
	mov      r3, #0x10                ; 02114FDC 1030a0e3
	bl       Sub_02110BBC             ; 02114FE0 f5eeffeb
	; ptr 0x02146044
	ldr      r1, [pc, #0x24]          ; 02114FE4 24109fe5
	mov      r2, r5                   ; 02114FE8 0520a0e1
	mov      r3, r4                   ; 02114FEC 0430a0e1
	mov      r0, r6                   ; 02114FF0 0600a0e1
	str      r6, [sp]                 ; 02114FF4 00608de5
	bl       Sub_020DFEAC             ; 02114FF8 ab2bffeb
	str      r0, [r7, #0x20]          ; 02114FFC 200087e5
	add      sp, sp, #0x54            ; 02115000 54d08de2
	pop      {r4, r5, r6, r7, pc}     ; 02115004 f080bde8
	; func pointer -> Sub_02114E18
	.word    0x02114E18          ; 02115008
	; ptr to string "%2d/%2d"
	.word    0x0215C0EC          ; 0211500C
	.word    0x02146044          ; 02115010


Sub_02115014::
; General logic (not yet identified)
; arm at 0x02115014, 0x38 bytes
; calls: Sub_020DFFD8, Sub_02110AF4, Sub_02092F3C, Sub_0211519C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02115014 10402de9
	mov      r4, r0                   ; 02115018 0040a0e1
	ldr      r0, [r4, #0x20]          ; 0211501C 200094e5
	bl       Sub_020DFFD8             ; 02115020 ec2bffeb
	mvn      r1, #0                   ; 02115024 0010e0e3
	ldr      r0, [r4, #0x38]          ; 02115028 380094e5
	str      r1, [r4, #0x20]          ; 0211502C 201084e5
	bl       Sub_02110AF4             ; 02115030 afeeffeb
	mov      r0, #0                   ; 02115034 0000a0e3
	str      r0, [r4, #0x38]          ; 02115038 380084e5
	bl       Sub_02092F3C             ; 0211503C bef7fdeb
	add      r0, r4, #0x3c            ; 02115040 3c0084e2
	bl       Sub_0211519C             ; 02115044 540000eb
	pop      {r4, pc}                 ; 02115048 1080bde8


Sub_0211504C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0211504C, 0x150 bytes
; calls: HeapAlloc, AllocCountInc, MiCpuFill8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0211504C f0472de9
	mov      r5, r1                   ; 02115050 0150a0e1
	mov      r6, r0                   ; 02115054 0060a0e1
	mov      r0, r5                   ; 02115058 0500a0e1
	bl       #0x22665ec               ; 0211505C 624505eb
	movs     r7, r0                   ; 02115060 0070b0e1
	moveq    r0, #0                   ; 02115064 0000a003
	streq    r0, [r6]                 ; 02115068 00008605
	streq    r0, [r6, #4]             ; 0211506C 04008605
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02115070 f087bd08
	ldr      r0, [pc, #0x114]         ; 02115074 14019fe5
	str      r7, [r6]                 ; 02115078 007086e5
	lsl      sb, r7, #3               ; 0211507C 8791a0e1
	ldr      r0, [r0]                 ; 02115080 000090e5
	mov      r1, sb                   ; 02115084 0910a0e1
	mov      r2, #4                   ; 02115088 0420a0e3
	bl       HeapAlloc                ; 0211508C 8e4dfceb
	movs     r8, r0                   ; 02115090 0080b0e1
	beq      .loc_0211509C            ; 02115094 0000000a
	bl       AllocCountInc            ; 02115098 1e94fdeb
.loc_0211509C:
	mov      r4, #0                   ; 0211509C 0040a0e3
	mov      r0, r8                   ; 021150A0 0800a0e1
	mov      r1, r4                   ; 021150A4 0410a0e1
	mov      r2, sb                   ; 021150A8 0920a0e1
	str      r8, [r6, #4]             ; 021150AC 048086e5
	bl       MiCpuFill8               ; 021150B0 b4cbfbeb
	cmp      r7, #0                   ; 021150B4 000057e3
	pople    {r4, r5, r6, r7, r8, sb, sl, pc} ; 021150B8 f087bdd8
.loc_021150BC:
	mov      r0, r5                   ; 021150BC 0500a0e1
	mov      r1, r4                   ; 021150C0 0410a0e1
	bl       #0x2266708               ; 021150C4 8f4505eb
	ldr      r2, [r6, #4]             ; 021150C8 042096e5
	mov      r1, r4                   ; 021150CC 0410a0e1
	str      r0, [r2, r4, lsl #3]     ; 021150D0 840182e7
	mov      r0, r5                   ; 021150D4 0500a0e1
	bl       #0x2266798               ; 021150D8 ae4505eb
	ldr      r2, [r6, #4]             ; 021150DC 042096e5
	mov      r1, #0x24                ; 021150E0 2410a0e3
	add      r2, r2, r4, lsl #3       ; 021150E4 842182e0
	strh     r0, [r2, #4]             ; 021150E8 b400c2e1
	ldr      r0, [r6, #4]             ; 021150EC 040096e5
	add      r0, r0, r4, lsl #3       ; 021150F0 840180e0
	strh     r1, [r0, #6]             ; 021150F4 b610c0e1
	ldr      ip, [r6, #4]             ; 021150F8 04c096e5
	add      r0, ip, r4, lsl #3       ; 021150FC 84018ce0
	ldrsh    r0, [r0, #4]             ; 02115100 f400d0e1
	cmp      r0, #4                   ; 02115104 040050e3
	blt      .loc_02115180            ; 02115108 1c0000ba
	ldr      lr, [ip, r4, lsl #3]     ; 0211510C 84e19ce7
	mov      r3, #0                   ; 02115110 0030a0e3
	ldrsb    r0, [lr]                 ; 02115114 d000dee1
	mov      r2, r3                   ; 02115118 0320a0e1
	cmp      r0, #0                   ; 0211511C 000050e3
	beq      .loc_0211515C            ; 02115120 0d00000a
	ldr      r0, [pc, #0x68]          ; 02115124 68009fe5
	mov      sb, #0xff                ; 02115128 ff90a0e3
.loc_0211512C:
	ldrb     r1, [lr, r3]             ; 0211512C 0310dee7
	add      r3, r3, #1               ; 02115130 013083e2
	ldrsb    sl, [lr, r3]             ; 02115134 d3a09ee1
	add      r1, r2, r1               ; 02115138 011082e0
	smull    r8, r2, r0, r1           ; 0211513C 9081c2e0
	cmp      sl, #0                   ; 02115140 00005ae3
	add      r2, r1, r2               ; 02115144 022081e0
	lsr      r8, r1, #0x1f            ; 02115148 a18fa0e1
	add      r2, r8, r2, asr #7       ; 0211514C c22388e0
	smull    r2, r8, sb, r2           ; 02115150 9922c8e0
	sub      r2, r1, r2               ; 02115154 022041e0
	bne      .loc_0211512C            ; 02115158 f3ffff1a
.loc_0211515C:
	ldr      r3, [pc, #0x34]          ; 0211515C 34309fe5
	lsr      r0, r2, #0x1f            ; 02115160 a20fa0e1
	smull    r1, r8, r3, r2           ; 02115164 9312c8e0
	add      r8, r0, r8, asr #1       ; 02115168 c88080e0
	mov      r3, #9                   ; 0211516C 0930a0e3
	smull    r0, r1, r3, r8           ; 02115170 9308c1e0
	sub      r8, r2, r0               ; 02115174 008042e0
	add      r0, ip, r4, lsl #3       ; 02115178 84018ce0
	strh     r8, [r0, #6]             ; 0211517C b680c0e1
.loc_02115180:
	add      r4, r4, #1               ; 02115180 014084e2
	cmp      r4, r7                   ; 02115184 070054e1
	blt      .loc_021150BC            ; 02115188 cbffffba
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0211518C f087bde8
	.word    0x02173614          ; 02115190
	.word    0x80808081          ; 02115194
	.word    0x38E38E39          ; 02115198


Sub_0211519C::
; General logic (not yet identified)
; arm at 0x0211519C, 0x48 bytes
; calls: AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0211519C 38402de9
	mov      r5, r0                   ; 021151A0 0050a0e1
	ldr      r0, [r5]                 ; 021151A4 000095e5
	cmp      r0, #0                   ; 021151A8 000050e3
	popeq    {r3, r4, r5, pc}         ; 021151AC 3880bd08
	ldr      r4, [r5, #4]             ; 021151B0 044095e5
	cmp      r4, #0                   ; 021151B4 000054e3
	beq      .loc_021151C0            ; 021151B8 0000000a
	bl       AllocCountDec            ; 021151BC db93fdeb
.loc_021151C0:
	ldr      r0, [pc, #0x18]          ; 021151C0 18009fe5
	mov      r1, r4                   ; 021151C4 0410a0e1
	ldr      r0, [r0]                 ; 021151C8 000090e5
	bl       HeapFree                 ; 021151CC 4a4dfceb
	mov      r0, #0                   ; 021151D0 0000a0e3
	str      r0, [r5]                 ; 021151D4 000085e5
	str      r0, [r5, #4]             ; 021151D8 040085e5
	pop      {r3, r4, r5, pc}         ; 021151DC 3880bde8
	.word    0x02173614          ; 021151E0


Thunk_021151E4::
; Thunk/veneer: forwards control to another routine
; arm at 0x021151E4, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 021151E4 1eff2fe1


Thunk_021151E8::
; Thunk/veneer: forwards control to another routine
; arm at 0x021151E8, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 021151E8 1eff2fe1


CacheMpu_021151EC::
; General logic (not yet identified)
; arm at 0x021151EC, 0x40 bytes, class: cache_mpu
; calls: CacheMpu_02079040, OverlayLoad
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 021151EC 10402de9
	mov      r4, r0                   ; 021151F0 0040a0e1
	; func pointer
	ldr      r0, [pc, #0x28]          ; 021151F4 28009fe5
	; func pointer
	ldr      r1, [pc, #0x28]          ; 021151F8 28109fe5
	mov      r2, #0x200               ; 021151FC 022ca0e3
	bl       CacheMpu_02079040        ; 02115200 8e8ffdeb
	str      r4, [r0, #0x20]          ; 02115204 204080e5
	mov      r1, #0                   ; 02115208 0010a0e3
	str      r1, [r0, #0x1c]          ; 0211520C 1c1080e5
	mov      r0, #3                   ; 02115210 0300a0e3
	str      r1, [r4]                 ; 02115214 001084e5
	bl       OverlayLoad              ; 02115218 fed5fdeb
	bl       #0x226adf8               ; 0211521C f55605eb
	pop      {r4, pc}                 ; 02115220 1080bde8
	; func pointer -> Sub_0211522C
	.word    0x0211522C          ; 02115224
	; func pointer -> Sub_0211573C
	.word    0x0211573C          ; 02115228


Sub_0211522C::
; General logic (not yet identified)
; arm at 0x0211522C, 0x510 bytes
; calls: TaskGetCurrent, ModeChange, Thunk_021151E4, Sub_021061D0, ScreenEffectStart, ScreenEffectIsIdle, CacheMpu_0211575C, Sub_02106358 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0211522C 70402de9
	mov      r5, #0x3e8               ; 02115230 fa5fa0e3
	mov      r4, #3                   ; 02115234 0340a0e3
	bl       TaskGetCurrent           ; 02115238 c08ffdeb
	mov      r6, r0                   ; 0211523C 0060a0e1
	ldr      r0, [r6, #0x1c]          ; 02115240 1c0096e5
	cmp      r0, #0xfa0               ; 02115244 fa0e50e3
	bgt      .loc_021152EC            ; 02115248 270000ca
	bge      .loc_021156C8            ; 0211524C 1d0100aa
	cmp      r0, #0x7d0               ; 02115250 7d0e50e3
	bgt      .loc_02115294            ; 02115254 0e0000ca
	bge      .loc_0211547C            ; 02115258 870000aa
	cmp      r0, #0x64                ; 0211525C 640050e3
	bgt      .loc_02115274            ; 02115260 030000ca
	bge      .loc_021153E8            ; 02115264 5f0000aa
	cmp      r0, #0                   ; 02115268 000050e3
	beq      .loc_021153AC            ; 0211526C 4e00000a
	pop      {r4, r5, r6, pc}         ; 02115270 7080bde8
.loc_02115274:
	cmp      r0, #0x3e8               ; 02115274 fa0f50e3
	bgt      .loc_02115284            ; 02115278 010000ca
	beq      .loc_02115404            ; 0211527C 6000000a
	pop      {r4, r5, r6, pc}         ; 02115280 7080bde8
.loc_02115284:
	ldr      r1, [pc, #0x488]         ; 02115284 88149fe5
	cmp      r0, r1                   ; 02115288 010050e1
	beq      .loc_02115418            ; 0211528C 6100000a
	pop      {r4, r5, r6, pc}         ; 02115290 7080bde8
.loc_02115294:
	ldr      r4, [pc, #0x47c]         ; 02115294 7c449fe5
	cmp      r0, r4                   ; 02115298 040050e1
	bgt      .loc_021152C8            ; 0211529C 090000ca
	bge      .loc_02115510            ; 021152A0 9a0000aa
	sub      r1, r4, #0xc8            ; 021152A4 c81044e2
	cmp      r0, r1                   ; 021152A8 010050e1
	bgt      .loc_021152B8            ; 021152AC 010000ca
	beq      .loc_0211549C            ; 021152B0 7900000a
	pop      {r4, r5, r6, pc}         ; 021152B4 7080bde8
.loc_021152B8:
	sub      r1, r4, #0x64            ; 021152B8 641044e2
	cmp      r0, r1                   ; 021152BC 010050e1
	beq      .loc_021154CC            ; 021152C0 8100000a
	pop      {r4, r5, r6, pc}         ; 021152C4 7080bde8
.loc_021152C8:
	add      r1, r4, #0x2bc           ; 021152C8 af1f84e2
	cmp      r0, r1                   ; 021152CC 010050e1
	bgt      .loc_021152DC            ; 021152D0 010000ca
	beq      .loc_02115524            ; 021152D4 9200000a
	pop      {r4, r5, r6, pc}         ; 021152D8 7080bde8
.loc_021152DC:
	add      r1, r4, #0x320           ; 021152DC 321e84e2
	cmp      r0, r1                   ; 021152E0 010050e1
	beq      .loc_02115538            ; 021152E4 9300000a
	pop      {r4, r5, r6, pc}         ; 021152E8 7080bde8
.loc_021152EC:
	ldr      r4, [pc, #0x428]         ; 021152EC 28449fe5
	cmp      r0, r4                   ; 021152F0 040050e1
	bgt      .loc_02115354            ; 021152F4 160000ca
	bge      .loc_021155F8            ; 021152F8 be0000aa
	sub      r1, r4, #0x384           ; 021152FC e11f44e2
	cmp      r0, r1                   ; 02115300 010050e1
	bgt      .loc_02115330            ; 02115304 090000ca
	bge      .loc_02115568            ; 02115308 960000aa
	ldr      r4, [pc, #0x40c]         ; 0211530C 0c449fe5
	cmp      r0, r4                   ; 02115310 040050e1
	bgt      .loc_02115320            ; 02115314 010000ca
	beq      .loc_021156E8            ; 02115318 f200000a
	pop      {r4, r5, r6, pc}         ; 0211531C 7080bde8
.loc_02115320:
	add      r1, r4, #0x384           ; 02115320 e11f84e2
	cmp      r0, r1                   ; 02115324 010050e1
	beq      .loc_02115548            ; 02115328 8600000a
	pop      {r4, r5, r6, pc}         ; 0211532C 7080bde8
.loc_02115330:
	sub      r1, r4, #0x320           ; 02115330 321e44e2
	cmp      r0, r1                   ; 02115334 010050e1
	bgt      .loc_02115344            ; 02115338 010000ca
	beq      .loc_0211559C            ; 0211533C 9600000a
	pop      {r4, r5, r6, pc}         ; 02115340 7080bde8
.loc_02115344:
	sub      r1, r4, #0x2bc           ; 02115344 af1f44e2
	cmp      r0, r1                   ; 02115348 010050e1
	beq      .loc_021155E4            ; 0211534C a400000a
	pop      {r4, r5, r6, pc}         ; 02115350 7080bde8
.loc_02115354:
	ldr      r4, [pc, #0x3c8]         ; 02115354 c8439fe5
	cmp      r0, r4                   ; 02115358 040050e1
	bgt      .loc_02115388            ; 0211535C 090000ca
	bge      .loc_02115638            ; 02115360 b40000aa
	sub      r1, r4, #0x3e8           ; 02115364 fa1f44e2
	cmp      r0, r1                   ; 02115368 010050e1
	bgt      .loc_02115378            ; 0211536C 010000ca
	beq      .loc_0211560C            ; 02115370 a500000a
	pop      {r4, r5, r6, pc}         ; 02115374 7080bde8
.loc_02115378:
	sub      r1, r4, #0x64            ; 02115378 641044e2
	cmp      r0, r1                   ; 0211537C 010050e1
	beq      .loc_0211561C            ; 02115380 a500000a
	pop      {r4, r5, r6, pc}         ; 02115384 7080bde8
.loc_02115388:
	add      r1, r4, #0x64            ; 02115388 641084e2
	cmp      r0, r1                   ; 0211538C 010050e1
	bgt      .loc_0211539C            ; 02115390 010000ca
	beq      .loc_0211566C            ; 02115394 b400000a
	pop      {r4, r5, r6, pc}         ; 02115398 7080bde8
.loc_0211539C:
	add      r1, r4, #0xc8            ; 0211539C c81084e2
	cmp      r0, r1                   ; 021153A0 010050e1
	beq      .loc_021156B4            ; 021153A4 c200000a
	pop      {r4, r5, r6, pc}         ; 021153A8 7080bde8
.loc_021153AC:
	mov      r0, #0xe                 ; 021153AC 0e00a0e3
	bl       ModeChange               ; 021153B0 d5b9fdeb
	bl       Thunk_021151E4           ; 021153B4 8affffeb
	; ptr 0x02146054
	ldr      r0, [pc, #0x368]         ; 021153B8 68039fe5
	mov      r1, r0                   ; 021153BC 0010a0e1
	bl       Sub_021061D0             ; 021153C0 82c3ffeb
	mov      r1, #0                   ; 021153C4 0010a0e3
	str      r0, [r6, #0x2c]          ; 021153C8 2c0086e5
	mov      r0, r4                   ; 021153CC 0400a0e1
	mov      r2, r1                   ; 021153D0 0120a0e1
	sub      r3, r1, #1               ; 021153D4 013041e2
	bl       ScreenEffectStart        ; 021153D8 0391fdeb
	mov      r0, #0x64                ; 021153DC 6400a0e3
	str      r0, [r6, #0x1c]          ; 021153E0 1c0086e5
	pop      {r4, r5, r6, pc}         ; 021153E4 7080bde8
.loc_021153E8:
	mov      r0, r4                   ; 021153E8 0400a0e1
	bl       ScreenEffectIsIdle       ; 021153EC 4b91fdeb
	cmp      r0, #0                   ; 021153F0 000050e3
	subne    r0, r4, #4               ; 021153F4 04004412
	strne    r0, [r6, #0x24]          ; 021153F8 24008615
	strne    r5, [r6, #0x1c]          ; 021153FC 1c508615
	pop      {r4, r5, r6, pc}         ; 02115400 7080bde8
.loc_02115404:
	add      r0, r6, #0x24            ; 02115404 240086e2
	bl       CacheMpu_0211575C        ; 02115408 d30000eb
	ldr      r0, [pc, #0x300]         ; 0211540C 00039fe5
	str      r0, [r6, #0x1c]          ; 02115410 1c0086e5
	pop      {r4, r5, r6, pc}         ; 02115414 7080bde8
.loc_02115418:
	ldr      r0, [r6, #0x24]          ; 02115418 240096e5
	cmn      r0, #1                   ; 0211541C 010070e3
	popeq    {r4, r5, r6, pc}         ; 02115420 7080bd08
	cmp      r0, #1                   ; 02115424 010050e3
	moveq    r0, #0x7d0               ; 02115428 7d0ea003
	streq    r0, [r6, #0x1c]          ; 0211542C 1c008605
	popeq    {r4, r5, r6, pc}         ; 02115430 7080bd08
	cmp      r0, #2                   ; 02115434 020050e3
	ldreq    r0, [pc, #0x2ec]         ; 02115438 ec029f05
	streq    r0, [r6, #0x1c]          ; 0211543C 1c008605
	popeq    {r4, r5, r6, pc}         ; 02115440 7080bd08
	cmp      r0, #3                   ; 02115444 030050e3
	ldreq    r0, [pc, #0x2e0]         ; 02115448 e0029f05
	streq    r0, [r6, #0x1c]          ; 0211544C 1c008605
	popeq    {r4, r5, r6, pc}         ; 02115450 7080bd08
	cmp      r0, #4                   ; 02115454 040050e3
	ldreq    r0, [pc, #0x2bc]         ; 02115458 bc029f05
	streq    r0, [r6, #0x1c]          ; 0211545C 1c008605
	popeq    {r4, r5, r6, pc}         ; 02115460 7080bd08
	cmp      r0, #5                   ; 02115464 050050e3
	ldreq    r0, [pc, #0x2c4]         ; 02115468 c4029f05
	streq    r0, [r6, #0x1c]          ; 0211546C 1c008605
	movne    r0, #0xfa0               ; 02115470 fa0ea013
	strne    r0, [r6, #0x1c]          ; 02115474 1c008615
	pop      {r4, r5, r6, pc}         ; 02115478 7080bde8
.loc_0211547C:
	mov      r1, #1                   ; 0211547C 0110a0e3
	mov      r2, r1                   ; 02115480 0120a0e1
	sub      r3, r1, #2               ; 02115484 023041e2
	mov      r0, r4                   ; 02115488 0400a0e1
	bl       ScreenEffectStart        ; 0211548C d690fdeb
	ldr      r0, [pc, #0x2a0]         ; 02115490 a0029fe5
	str      r0, [r6, #0x1c]          ; 02115494 1c0086e5
	pop      {r4, r5, r6, pc}         ; 02115498 7080bde8
.loc_0211549C:
	mov      r0, #3                   ; 0211549C 0300a0e3
	bl       ScreenEffectIsIdle       ; 021154A0 1e91fdeb
	cmp      r0, #0                   ; 021154A4 000050e3
	popeq    {r4, r5, r6, pc}         ; 021154A8 7080bd08
	ldr      r0, [r6, #0x2c]          ; 021154AC 2c0096e5
	bl       Sub_02106358             ; 021154B0 a8c3ffeb
	bl       Thunk_021151E8           ; 021154B4 4bffffeb
	bl       Display_02083B54         ; 021154B8 a5b9fdeb
	bl       #0x2265f7c               ; 021154BC ae4205eb
	sub      r0, r4, #0x64            ; 021154C0 640044e2
	str      r0, [r6, #0x1c]          ; 021154C4 1c0086e5
	pop      {r4, r5, r6, pc}         ; 021154C8 7080bde8
.loc_021154CC:
	bl       #0x2265fe4               ; 021154CC c44205eb
	cmp      r0, #0                   ; 021154D0 000050e3
	popeq    {r4, r5, r6, pc}         ; 021154D4 7080bd08
	mov      r0, #0xe                 ; 021154D8 0e00a0e3
	bl       ModeChange               ; 021154DC 8ab9fdeb
	bl       Thunk_021151E4           ; 021154E0 3fffffeb
	; ptr 0x02146054
	ldr      r0, [pc, #0x23c]         ; 021154E4 3c029fe5
	mov      r1, r0                   ; 021154E8 0010a0e1
	bl       Sub_021061D0             ; 021154EC 37c3ffeb
	mov      r2, #1                   ; 021154F0 0120a0e3
	str      r0, [r6, #0x2c]          ; 021154F4 2c0086e5
	mov      r0, #3                   ; 021154F8 0300a0e3
	mov      r1, #0                   ; 021154FC 0010a0e3
	sub      r3, r2, #2               ; 02115500 023042e2
	bl       ScreenEffectStart        ; 02115504 b890fdeb
	str      r4, [r6, #0x1c]          ; 02115508 1c4086e5
	pop      {r4, r5, r6, pc}         ; 0211550C 7080bde8
.loc_02115510:
	mov      r0, #3                   ; 02115510 0300a0e3
	bl       ScreenEffectIsIdle       ; 02115514 0191fdeb
	cmp      r0, #0                   ; 02115518 000050e3
	strne    r5, [r6, #0x1c]          ; 0211551C 1c508615
	pop      {r4, r5, r6, pc}         ; 02115520 7080bde8
.loc_02115524:
	add      r0, r6, #0x28            ; 02115524 280086e2
	bl       CacheMpu_0211643C        ; 02115528 c30300eb
	add      r0, r4, #0x320           ; 0211552C 320e84e2
	str      r0, [r6, #0x1c]          ; 02115530 1c0086e5
	pop      {r4, r5, r6, pc}         ; 02115534 7080bde8
.loc_02115538:
	ldr      r0, [r6, #0x28]          ; 02115538 280096e5
	cmp      r0, #0                   ; 0211553C 000050e3
	strne    r5, [r6, #0x1c]          ; 02115540 1c508615
	pop      {r4, r5, r6, pc}         ; 02115544 7080bde8
.loc_02115548:
	mov      r2, #0                   ; 02115548 0020a0e3
	sub      r3, r2, #1               ; 0211554C 013042e2
	mov      r0, #3                   ; 02115550 0300a0e3
	mov      r1, #1                   ; 02115554 0110a0e3
	bl       ScreenEffectStart        ; 02115558 a390fdeb
	add      r0, r4, #0x3e8           ; 0211555C fa0f84e2
	str      r0, [r6, #0x1c]          ; 02115560 1c0086e5
	pop      {r4, r5, r6, pc}         ; 02115564 7080bde8
.loc_02115568:
	mov      r0, #3                   ; 02115568 0300a0e3
	bl       ScreenEffectIsIdle       ; 0211556C eb90fdeb
	cmp      r0, #0                   ; 02115570 000050e3
	popeq    {r4, r5, r6, pc}         ; 02115574 7080bd08
	ldr      r0, [r6, #0x2c]          ; 02115578 2c0096e5
	bl       Sub_02106358             ; 0211557C 75c3ffeb
	bl       Thunk_021151E8           ; 02115580 18ffffeb
	bl       Display_02083B54         ; 02115584 72b9fdeb
	mov      r0, #1                   ; 02115588 0100a0e3
	bl       #0x226a54c               ; 0211558C ee5305eb
	sub      r0, r4, #0x320           ; 02115590 320e44e2
	str      r0, [r6, #0x1c]          ; 02115594 1c0086e5
	pop      {r4, r5, r6, pc}         ; 02115598 7080bde8
.loc_0211559C:
	bl       #0x226a5b0               ; 0211559C 035405eb
	cmp      r0, #0                   ; 021155A0 000050e3
	popeq    {r4, r5, r6, pc}         ; 021155A4 7080bd08
	mov      r0, #0xe                 ; 021155A8 0e00a0e3
	bl       ModeChange               ; 021155AC 56b9fdeb
	bl       Thunk_021151E4           ; 021155B0 0bffffeb
	; ptr 0x02146054
	ldr      r0, [pc, #0x16c]         ; 021155B4 6c019fe5
	mov      r1, r0                   ; 021155B8 0010a0e1
	bl       Sub_021061D0             ; 021155BC 03c3ffeb
	mov      r1, #0                   ; 021155C0 0010a0e3
	str      r0, [r6, #0x2c]          ; 021155C4 2c0086e5
	mov      r0, #3                   ; 021155C8 0300a0e3
	mov      r2, r1                   ; 021155CC 0120a0e1
	sub      r3, r1, #1               ; 021155D0 013041e2
	bl       ScreenEffectStart        ; 021155D4 8490fdeb
	sub      r0, r4, #0x2bc           ; 021155D8 af0f44e2
	str      r0, [r6, #0x1c]          ; 021155DC 1c0086e5
	pop      {r4, r5, r6, pc}         ; 021155E0 7080bde8
.loc_021155E4:
	mov      r0, #3                   ; 021155E4 0300a0e3
	bl       ScreenEffectIsIdle       ; 021155E8 cc90fdeb
	cmp      r0, #0                   ; 021155EC 000050e3
	strne    r5, [r6, #0x1c]          ; 021155F0 1c508615
	pop      {r4, r5, r6, pc}         ; 021155F4 7080bde8
.loc_021155F8:
	add      r0, r6, #0x28            ; 021155F8 280086e2
	bl       CacheMpu_02116B4C        ; 021155FC 520500eb
	add      r0, r4, #0x64            ; 02115600 640084e2
	str      r0, [r6, #0x1c]          ; 02115604 1c0086e5
	pop      {r4, r5, r6, pc}         ; 02115608 7080bde8
.loc_0211560C:
	ldr      r0, [r6, #0x28]          ; 0211560C 280096e5
	cmp      r0, #0                   ; 02115610 000050e3
	strne    r5, [r6, #0x1c]          ; 02115614 1c508615
	pop      {r4, r5, r6, pc}         ; 02115618 7080bde8
.loc_0211561C:
	mov      r2, #0                   ; 0211561C 0020a0e3
	sub      r3, r2, #1               ; 02115620 013042e2
	mov      r0, #3                   ; 02115624 0300a0e3
	mov      r1, #1                   ; 02115628 0110a0e3
	bl       ScreenEffectStart        ; 0211562C 6e90fdeb
	str      r4, [r6, #0x1c]          ; 02115630 1c4086e5
	pop      {r4, r5, r6, pc}         ; 02115634 7080bde8
.loc_02115638:
	mov      r0, #3                   ; 02115638 0300a0e3
	bl       ScreenEffectIsIdle       ; 0211563C b790fdeb
	cmp      r0, #0                   ; 02115640 000050e3
	popeq    {r4, r5, r6, pc}         ; 02115644 7080bd08
	ldr      r0, [r6, #0x2c]          ; 02115648 2c0096e5
	bl       Sub_02106358             ; 0211564C 41c3ffeb
	bl       Thunk_021151E8           ; 02115650 e4feffeb
	bl       Display_02083B54         ; 02115654 3eb9fdeb
	mov      r0, #2                   ; 02115658 0200a0e3
	bl       #0x226a54c               ; 0211565C ba5305eb
	add      r0, r4, #0x64            ; 02115660 640084e2
	str      r0, [r6, #0x1c]          ; 02115664 1c0086e5
	pop      {r4, r5, r6, pc}         ; 02115668 7080bde8
.loc_0211566C:
	bl       #0x226a5b0               ; 0211566C cf5305eb
	cmp      r0, #0                   ; 02115670 000050e3
	popeq    {r4, r5, r6, pc}         ; 02115674 7080bd08
	mov      r0, #0xe                 ; 02115678 0e00a0e3
	bl       ModeChange               ; 0211567C 22b9fdeb
	bl       Thunk_021151E4           ; 02115680 d7feffeb
	; ptr 0x02146054
	ldr      r0, [pc, #0x9c]          ; 02115684 9c009fe5
	mov      r1, r0                   ; 02115688 0010a0e1
	bl       Sub_021061D0             ; 0211568C cfc2ffeb
	mov      r1, #0                   ; 02115690 0010a0e3
	str      r0, [r6, #0x2c]          ; 02115694 2c0086e5
	mov      r0, #3                   ; 02115698 0300a0e3
	mov      r2, r1                   ; 0211569C 0120a0e1
	sub      r3, r1, #1               ; 021156A0 013041e2
	bl       ScreenEffectStart        ; 021156A4 5090fdeb
	add      r0, r4, #0xc8            ; 021156A8 c80084e2
	str      r0, [r6, #0x1c]          ; 021156AC 1c0086e5
	pop      {r4, r5, r6, pc}         ; 021156B0 7080bde8
.loc_021156B4:
	mov      r0, #3                   ; 021156B4 0300a0e3
	bl       ScreenEffectIsIdle       ; 021156B8 9890fdeb
	cmp      r0, #0                   ; 021156BC 000050e3
	strne    r5, [r6, #0x1c]          ; 021156C0 1c508615
	pop      {r4, r5, r6, pc}         ; 021156C4 7080bde8
.loc_021156C8:
	mov      r2, #0                   ; 021156C8 0020a0e3
	sub      r3, r2, #1               ; 021156CC 013042e2
	mov      r0, r4                   ; 021156D0 0400a0e1
	mov      r1, #1                   ; 021156D4 0110a0e3
	bl       ScreenEffectStart        ; 021156D8 4390fdeb
	ldr      r0, [pc, #0x3c]          ; 021156DC 3c009fe5
	str      r0, [r6, #0x1c]          ; 021156E0 1c0086e5
	pop      {r4, r5, r6, pc}         ; 021156E4 7080bde8
.loc_021156E8:
	mov      r0, #3                   ; 021156E8 0300a0e3
	bl       ScreenEffectIsIdle       ; 021156EC 8b90fdeb
	cmp      r0, #0                   ; 021156F0 000050e3
	popeq    {r4, r5, r6, pc}         ; 021156F4 7080bd08
	ldr      r0, [r6, #0x2c]          ; 021156F8 2c0096e5
	bl       Sub_02106358             ; 021156FC 15c3ffeb
	bl       Thunk_021151E8           ; 02115700 b8feffeb
	bl       Display_02083B54         ; 02115704 12b9fdeb
	mov      r0, r6                   ; 02115708 0600a0e1
	bl       TaskDelete               ; 0211570C 818efdeb
	pop      {r4, r5, r6, pc}         ; 02115710 7080bde8
	.word    0x0000044C          ; 02115714
	.word    0x000008FC          ; 02115718
	.word    0x00001770          ; 0211571C
	.word    0x00001004          ; 02115720
	.word    0x00001BBC          ; 02115724
	.word    0x02146054          ; 02115728
	.word    0x00000BB8          ; 0211572C
	.word    0x00001388          ; 02115730
	.word    0x00001B58          ; 02115734
	.word    0x00000834          ; 02115738


Sub_0211573C::
; General logic (not yet identified)
; arm at 0x0211573C, 0x20 bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0211573C 10402de9
	bl       TaskGetCurrent           ; 02115740 7e8efdeb
	mov      r4, r0                   ; 02115744 0040a0e1
	bl       #0x226ae44               ; 02115748 bd5505eb
	ldr      r0, [r4, #0x20]          ; 0211574C 200094e5
	mov      r1, #1                   ; 02115750 0110a0e3
	str      r1, [r0]                 ; 02115754 001080e5
	pop      {r4, pc}                 ; 02115758 1080bde8


CacheMpu_0211575C::
; General logic (not yet identified)
; arm at 0x0211575C, 0x130 bytes, class: cache_mpu
; calls: CacheMpu_02079040, Sub_020AD398, CacheMpu_021162CC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0211575C f0412de9
	mov      r7, r0                   ; 02115760 0070a0e1
	; func pointer
	ldr      r0, [pc, #0x114]         ; 02115764 14019fe5
	; func pointer
	ldr      r1, [pc, #0x114]         ; 02115768 14119fe5
	mov      r2, #0x200               ; 0211576C 022ca0e3
	mov      r8, #2                   ; 02115770 0280a0e3
	bl       CacheMpu_02079040        ; 02115774 318efdeb
	mov      r6, r0                   ; 02115778 0060a0e1
	mov      r5, #0                   ; 0211577C 0050a0e3
	str      r5, [r6, #0x2c]          ; 02115780 2c5086e5
	str      r5, [r6, #0x30]          ; 02115784 305086e5
	mov      r4, #1                   ; 02115788 0140a0e3
	str      r4, [r6, #0x34]          ; 0211578C 344086e5
	bl       Sub_020AD398             ; 02115790 005ffeeb
	str      r0, [r6, #0x28]          ; 02115794 280086e5
	ldr      r1, [r7]                 ; 02115798 001097e5
	sub      r0, r4, #2               ; 0211579C 020044e2
	cmp      r1, r0                   ; 021157A0 000051e1
	streq    r5, [r6, #0x2c]          ; 021157A4 2c508605
	streq    r5, [r6, #0x1c]          ; 021157A8 1c508605
	beq      .loc_0211585C            ; 021157AC 2a00000a
	cmp      r1, #1                   ; 021157B0 010051e3
	streq    r5, [r6, #0x2c]          ; 021157B4 2c508605
	moveq    r0, #0x7d0               ; 021157B8 7d0ea003
	streq    r0, [r6, #0x1c]          ; 021157BC 1c008605
	beq      .loc_0211585C            ; 021157C0 2500000a
	cmp      r1, #2                   ; 021157C4 020051e3
	streq    r8, [r6, #0x2c]          ; 021157C8 2c808605
	moveq    r0, #0x7d0               ; 021157CC 7d0ea003
	streq    r0, [r6, #0x1c]          ; 021157D0 1c008605
	beq      .loc_0211585C            ; 021157D4 2000000a
	cmp      r1, #3                   ; 021157D8 030051e3
	streq    r4, [r6, #0x2c]          ; 021157DC 2c408605
	streq    r5, [r6, #0x30]          ; 021157E0 30508605
	moveq    r0, #0xfa0               ; 021157E4 fa0ea003
	streq    r0, [r6, #0x1c]          ; 021157E8 1c008605
	beq      .loc_0211585C            ; 021157EC 1a00000a
	cmp      r1, #4                   ; 021157F0 040051e3
	bne      .loc_02115820            ; 021157F4 0900001a
	ldr      r0, [r6, #0x28]          ; 021157F8 280096e5
	bl       #0x22665ec               ; 021157FC 7a4305eb
	str      r4, [r6, #0x2c]          ; 02115800 2c4086e5
	cmp      r0, #0x10                ; 02115804 100050e3
	str      r8, [r6, #0x30]          ; 02115808 308086e5
	moveq    r0, #0xfa0               ; 0211580C fa0ea003
	streq    r0, [r6, #0x1c]          ; 02115810 1c008605
	ldrne    r0, [pc, #0x6c]          ; 02115814 6c009f15
	strne    r4, [r6, #0x34]          ; 02115818 34408615
	b        .loc_0211584C            ; 0211581C 0a0000ea
.loc_02115820:
	cmp      r1, #5                   ; 02115820 050051e3
	bne      .loc_02115854            ; 02115824 0a00001a
	ldr      r0, [r6, #0x28]          ; 02115828 280096e5
	bl       #0x22665ec               ; 0211582C 6e4305eb
	str      r4, [r6, #0x2c]          ; 02115830 2c4086e5
	cmp      r0, #0x10                ; 02115834 100050e3
	str      r8, [r6, #0x30]          ; 02115838 308086e5
	moveq    r0, #0xfa0               ; 0211583C fa0ea003
	streq    r0, [r6, #0x1c]          ; 02115840 1c008605
	ldrne    r0, [pc, #0x3c]          ; 02115844 3c009f15
	strne    r5, [r6, #0x34]          ; 02115848 34508615
.loc_0211584C:
	strne    r0, [r6, #0x1c]          ; 0211584C 1c008615
	b        .loc_0211585C            ; 02115850 010000ea
.loc_02115854:
	str      r5, [r6, #0x2c]          ; 02115854 2c5086e5
	str      r5, [r6, #0x1c]          ; 02115858 1c5086e5
.loc_0211585C:
	str      r7, [r6, #0x24]          ; 0211585C 247086e5
	mvn      r1, #0                   ; 02115860 0010e0e3
	str      r1, [r7]                 ; 02115864 001087e5
	str      r1, [r6, #0x20]          ; 02115868 201086e5
	str      r1, [r6, #0x94]          ; 0211586C 941086e5
	mov      r0, r6                   ; 02115870 0600a0e1
	str      r1, [r6, #0x98]          ; 02115874 981086e5
	bl       CacheMpu_021162CC        ; 02115878 930200eb
	pop      {r4, r5, r6, r7, r8, pc} ; 0211587C f081bde8
	; func pointer -> Sub_0211588C
	.word    0x0211588C          ; 02115880
	; func pointer -> Sub_021162AC
	.word    0x021162AC          ; 02115884
	.word    0x00001388          ; 02115888


Sub_0211588C::
; References strings: "%012lld"
; arm at 0x0211588C, 0xA20 bytes
; calls: TaskGetCurrent, CacheMpu_020076A4, Sub_02111110, Sub_02111140, Sub_021111B0, Sub_02111304, CanvasDrawText, CanvasUpload ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0211588C f04f2de9
	sub      sp, sp, #0x84            ; 02115890 84d04de2
	mov      r5, #1                   ; 02115894 0150a0e3
	mov      r6, #0xc                 ; 02115898 0c60a0e3
	mov      sb, #0x7d0               ; 0211589C 7d9ea0e3
	mov      fp, #0xfa0               ; 021158A0 fabea0e3
	mov      r7, #2                   ; 021158A4 0270a0e3
	mov      r8, #0                   ; 021158A8 0080a0e3
	bl       TaskGetCurrent           ; 021158AC 238efdeb
	mov      sl, r0                   ; 021158B0 00a0a0e1
	ldr      r1, [sl, #0x1c]          ; 021158B4 1c109ae5
	ldr      r4, [pc, #0x9c4]         ; 021158B8 c4499fe5
	cmp      r1, r4                   ; 021158BC 040051e1
	bgt      .loc_021159B8            ; 021158C0 3c0000ca
	bge      .loc_02115F5C            ; 021158C4 a40100aa
	ldr      r5, [pc, #0x9b8]         ; 021158C8 b8599fe5
	cmp      r1, r5                   ; 021158CC 050051e1
	bgt      .loc_02115940            ; 021158D0 1a0000ca
	bge      .loc_02115C88            ; 021158D4 eb0000aa
	ldr      r0, [pc, #0x9ac]         ; 021158D8 ac099fe5
	cmp      r1, r0                   ; 021158DC 000051e1
	bgt      .loc_02115910            ; 021158E0 0a0000ca
	bge      .loc_02115B14            ; 021158E4 8a0000aa
	cmp      r1, #0                   ; 021158E8 000051e3
	bgt      .loc_02115900            ; 021158EC 030000ca
	moveq    r0, #0x3e8               ; 021158F0 fa0fa003
	add      sp, sp, #0x84            ; 021158F4 84d08de2
	streq    r0, [sl, #0x1c]          ; 021158F8 1c008a05
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 021158FC f08fbde8
.loc_02115900:
	cmp      r1, #0x3e8               ; 02115900 fa0f51e3
	beq      .loc_02115AB4            ; 02115904 6a00000a
	add      sp, sp, #0x84            ; 02115908 84d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0211590C f08fbde8
.loc_02115910:
	cmp      r1, #0x7d0               ; 02115910 7d0e51e3
	mov      r4, #0xb                 ; 02115914 0b40a0e3
	bgt      .loc_0211592C            ; 02115918 030000ca
	cmp      r1, #0x7d0               ; 0211591C 7d0e51e3
	beq      .loc_02115B28            ; 02115920 8000000a
	add      sp, sp, #0x84            ; 02115924 84d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115928 f08fbde8
.loc_0211592C:
	add      r0, r0, #0x3e8           ; 0211592C fa0f80e2
	cmp      r1, r0                   ; 02115930 000051e1
	beq      .loc_02115BD4            ; 02115934 a600000a
	add      sp, sp, #0x84            ; 02115938 84d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0211593C f08fbde8
.loc_02115940:
	sub      r0, r4, #0xd2            ; 02115940 d20044e2
	cmp      r1, r0                   ; 02115944 000051e1
	bgt      .loc_02115980            ; 02115948 0c0000ca
	cmp      r1, r0                   ; 0211594C 000051e1
	mov      fp, #0xb                 ; 02115950 0bb0a0e3
	bge      .loc_02115E24            ; 02115954 320100aa
	add      r0, r5, #0x64            ; 02115958 640085e2
	cmp      r1, r0                   ; 0211595C 000051e1
	bgt      .loc_02115970            ; 02115960 020000ca
	beq      .loc_02115CC4            ; 02115964 d600000a
	add      sp, sp, #0x84            ; 02115968 84d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0211596C f08fbde8
.loc_02115970:
	cmp      r1, #0xfa0               ; 02115970 fa0e51e3
	beq      .loc_02115D94            ; 02115974 0601000a
	add      sp, sp, #0x84            ; 02115978 84d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0211597C f08fbde8
.loc_02115980:
	sub      r0, r4, #0x64            ; 02115980 640044e2
	cmp      r1, r0                   ; 02115984 000051e1
	bgt      .loc_021159A4            ; 02115988 050000ca
	bge      .loc_02115F10            ; 0211598C 5f0100aa
	add      r0, r5, #0x4b0           ; 02115990 4b0e85e2
	cmp      r1, r0                   ; 02115994 000051e1
	beq      .loc_02115EB0            ; 02115998 4401000a
	add      sp, sp, #0x84            ; 0211599C 84d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 021159A0 f08fbde8
.loc_021159A4:
	sub      r0, r4, #0xa             ; 021159A4 0a0044e2
	cmp      r1, r0                   ; 021159A8 000051e1
	beq      .loc_02115F24            ; 021159AC 5c01000a
	add      sp, sp, #0x84            ; 021159B0 84d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 021159B4 f08fbde8
.loc_021159B8:
	cmp      r1, #0x1f40              ; 021159B8 7d0d51e3
	bgt      .loc_02115A40            ; 021159BC 1f0000ca
	bge      .loc_02116060            ; 021159C0 a60100aa
	ldr      r4, [pc, #0x8c4]         ; 021159C4 c4489fe5
	cmp      r1, r4                   ; 021159C8 040051e1
	bgt      .loc_02115A0C            ; 021159CC 0e0000ca
	mov      sb, #0xa                 ; 021159D0 0a90a0e3
	cmp      r1, r4                   ; 021159D4 040051e1
	movge    fp, sb                   ; 021159D8 09b0a0a1
	bge      .loc_02115CD8            ; 021159DC bd0000aa
	sub      r0, r4, #0x3e8           ; 021159E0 fa0f44e2
	cmp      r1, r0                   ; 021159E4 000051e1
	bgt      .loc_021159F8            ; 021159E8 020000ca
	beq      .loc_02115F70            ; 021159EC 5f01000a
	add      sp, sp, #0x84            ; 021159F0 84d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 021159F4 f08fbde8
.loc_021159F8:
	sub      r0, r4, #0x384           ; 021159F8 e10f44e2
	cmp      r1, r0                   ; 021159FC 000051e1
	beq      .loc_02116000            ; 02115A00 7e01000a
	add      sp, sp, #0x84            ; 02115A04 84d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115A08 f08fbde8
.loc_02115A0C:
	add      r2, r4, #0x64            ; 02115A0C 642084e2
	cmp      r1, r2                   ; 02115A10 020051e1
	bgt      .loc_02115A2C            ; 02115A14 040000ca
	mov      r0, r2                   ; 02115A18 0200a0e1
	cmp      r1, r0                   ; 02115A1C 000051e1
	beq      .loc_02115D58            ; 02115A20 cc00000a
	add      sp, sp, #0x84            ; 02115A24 84d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115A28 f08fbde8
.loc_02115A2C:
	add      r2, r4, #0x3e8           ; 02115A2C fa2f84e2
	cmp      r1, r2                   ; 02115A30 020051e1
	beq      .loc_02115D88            ; 02115A34 d300000a
	add      sp, sp, #0x84            ; 02115A38 84d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115A3C f08fbde8
.loc_02115A40:
	ldr      r4, [pc, #0x84c]         ; 02115A40 4c489fe5
	cmp      r1, r4                   ; 02115A44 040051e1
	bgt      .loc_02115A7C            ; 02115A48 0b0000ca
	bge      .loc_02116148            ; 02115A4C bd0100aa
	sub      r0, r4, #0x64            ; 02115A50 640044e2
	cmp      r1, r0                   ; 02115A54 000051e1
	bgt      .loc_02115A68            ; 02115A58 020000ca
	beq      .loc_02116090            ; 02115A5C 8b01000a
	add      sp, sp, #0x84            ; 02115A60 84d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115A64 f08fbde8
.loc_02115A68:
	sub      r0, r4, #0x5a            ; 02115A68 5a0044e2
	cmp      r1, r0                   ; 02115A6C 000051e1
	beq      .loc_02116124            ; 02115A70 ab01000a
	add      sp, sp, #0x84            ; 02115A74 84d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115A78 f08fbde8
.loc_02115A7C:
	add      r2, r4, #0x320           ; 02115A7C 322e84e2
	cmp      r1, r2                   ; 02115A80 020051e1
	bgt      .loc_02115AA0            ; 02115A84 050000ca
	bge      .loc_02116248            ; 02115A88 ee0100aa
	add      r0, r4, #0xa             ; 02115A8C 0a0084e2
	cmp      r1, r0                   ; 02115A90 000051e1
	beq      .loc_02116200            ; 02115A94 d901000a
	add      sp, sp, #0x84            ; 02115A98 84d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115A9C f08fbde8
.loc_02115AA0:
	add      r2, r4, #0x384           ; 02115AA0 e12f84e2
	cmp      r1, r2                   ; 02115AA4 020051e1
	beq      .loc_02116264            ; 02115AA8 ed01000a
	add      sp, sp, #0x84            ; 02115AAC 84d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115AB0 f08fbde8
.loc_02115AB4:
	bl       #0x2266af4               ; 02115AB4 0e4405eb
	mov      r4, r0                   ; 02115AB8 0040a0e1
	cmp      r4, #4                   ; 02115ABC 040054e3
	bne      .loc_02115AC8            ; 02115AC0 0000001a
	bl       CacheMpu_020076A4        ; 02115AC4 f6c6fbeb
.loc_02115AC8:
	cmp      r4, #3                   ; 02115AC8 030054e3
	addne    sp, sp, #0x84            ; 02115ACC 84d08d12
	strne    sb, [sl, #0x1c]          ; 02115AD0 1c908a15
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115AD4 f08fbd18
	bl       Sub_02111110             ; 02115AD8 8cedffeb
	; ptr 0x02146060
	ldr      r0, [pc, #0x7b4]         ; 02115ADC b4079fe5
	bl       Sub_02111140             ; 02115AE0 96edffeb
	mov      r0, #0x69                ; 02115AE4 6900a0e3
	bl       #0x226ae7c               ; 02115AE8 e35405eb
	mov      r2, #1                   ; 02115AEC 0120a0e3
	str      r0, [sp]                 ; 02115AF0 00008de5
	mov      r0, #0                   ; 02115AF4 0000a0e3
	mov      r1, #2                   ; 02115AF8 0210a0e3
	add      r3, r2, #0x500           ; 02115AFC 053c82e2
	bl       Sub_021111B0             ; 02115B00 aaedffeb
	ldr      r0, [pc, #0x780]         ; 02115B04 80079fe5
	add      sp, sp, #0x84            ; 02115B08 84d08de2
	str      r0, [sl, #0x1c]          ; 02115B0C 1c008ae5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115B10 f08fbde8
.loc_02115B14:
	bl       Sub_02111304             ; 02115B14 faedffeb
	cmp      r0, #0                   ; 02115B18 000050e3
	add      sp, sp, #0x84            ; 02115B1C 84d08de2
	strne    sb, [sl, #0x1c]          ; 02115B20 1c908a15
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115B24 f08fbde8
.loc_02115B28:
	mov      r5, #0x25                ; 02115B28 2550a0e3
	mov      r0, r5                   ; 02115B2C 0500a0e1
	bl       #0x226ae7c               ; 02115B30 d15405eb
	sub      r5, r5, #0x26            ; 02115B34 265045e2
	str      r5, [sp]                 ; 02115B38 00508de5
	str      r0, [sp, #4]             ; 02115B3C 04008de5
	mov      r1, r8                   ; 02115B40 0810a0e1
	mov      r2, r8                   ; 02115B44 0820a0e1
	mov      r3, r8                   ; 02115B48 0830a0e1
	add      r0, sl, #0x44            ; 02115B4C 44008ae2
	bl       CanvasDrawText           ; 02115B50 c9cdfdeb
	add      r0, sl, #0x44            ; 02115B54 44008ae2
	bl       CanvasUpload             ; 02115B58 d1cdfdeb
	str      r5, [sp, #0x40]          ; 02115B5C 40508de5
	str      r8, [sp, #0x38]          ; 02115B60 38808de5
	str      r7, [sp, #0x3c]          ; 02115B64 3c708de5
	ldr      r1, [sl, #0x2c]          ; 02115B68 2c109ae5
	add      r0, sl, #0x2c            ; 02115B6C 2c008ae2
	str      r0, [sp, #0x5c]          ; 02115B70 5c008de5
	orr      r0, r8, #0x10000         ; 02115B74 010888e3
	mov      r3, #0xa                 ; 02115B78 0a30a0e3
	str      r0, [sp, #0x60]          ; 02115B7C 60008de5
	mov      r0, #3                   ; 02115B80 0300a0e3
	str      r1, [sp, #0x4c]          ; 02115B84 4c108de5
	str      r0, [sp, #0x50]          ; 02115B88 50008de5
	strb     r4, [sp, #0x45]          ; 02115B8C 4540cde5
	strb     r6, [sp, #0x46]          ; 02115B90 4660cde5
	strb     r3, [sp, #0x44]          ; 02115B94 4430cde5
	add      r0, sp, #0x38            ; 02115B98 38008de2
	mov      r1, r8                   ; 02115B9C 0810a0e1
	mov      r2, r8                   ; 02115BA0 0820a0e1
	bl       Sub_02098E78             ; 02115BA4 b30cfeeb
	ldr      r0, [sl, #0x94]          ; 02115BA8 94009ae5
	mov      r1, #0x20                ; 02115BAC 2010a0e3
	mov      r2, #0x81                ; 02115BB0 8120a0e3
	bl       ObjSetPosition           ; 02115BB4 aabcfdeb
	ldr      r0, [sl, #0x94]          ; 02115BB8 94009ae5
	mov      r1, r7                   ; 02115BBC 0710a0e1
	bl       ObjFlagsClear            ; 02115BC0 39bdfdeb
	rsb      r0, r6, #0x840           ; 02115BC4 210d66e2
	add      sp, sp, #0x84            ; 02115BC8 84d08de2
	str      r0, [sl, #0x1c]          ; 02115BCC 1c008ae5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115BD0 f08fbde8
.loc_02115BD4:
	bl       MsgWindowIsClosed        ; 02115BD4 e313feeb
	cmp      r0, #0                   ; 02115BD8 000050e3
	addeq    sp, sp, #0x84            ; 02115BDC 84d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115BE0 f08fbd08
	add      r0, sl, #0x44            ; 02115BE4 44008ae2
	bl       CanvasClear              ; 02115BE8 b8cdfdeb
	add      r0, sl, #0x44            ; 02115BEC 44008ae2
	bl       CanvasUpload             ; 02115BF0 abcdfdeb
	ldr      r0, [sl, #0x94]          ; 02115BF4 94009ae5
	mov      r1, r7                   ; 02115BF8 0710a0e1
	bl       ObjFlagsSet              ; 02115BFC 20bdfdeb
	ldr      r0, [sl, #0x2c]          ; 02115C00 2c009ae5
	cmp      r0, #0                   ; 02115C04 000050e3
	moveq    r0, #1                   ; 02115C08 0100a003
	streq    r0, [sl, #0x20]          ; 02115C0C 20008a05
	addeq    r0, r5, #0xfa0           ; 02115C10 fa0e8502
	addeq    sp, sp, #0x84            ; 02115C14 84d08d02
	streq    r0, [sl, #0x1c]          ; 02115C18 1c008a05
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115C1C f08fbd08
	cmp      r0, #3                   ; 02115C20 030050e3
	lsleq    r0, r5, #1               ; 02115C24 8500a001
	addeq    sp, sp, #0x84            ; 02115C28 84d08d02
	streq    r0, [sl, #0x1c]          ; 02115C2C 1c008a05
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115C30 f08fbd08
	ldr      r0, [sl, #0x28]          ; 02115C34 28009ae5
	bl       #0x22661ac               ; 02115C38 5b4105eb
	cmp      r0, #0                   ; 02115C3C 000050e3
	addeq    sp, sp, #0x84            ; 02115C40 84d08d02
	streq    r5, [sl, #0x1c]          ; 02115C44 1c508a05
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115C48 f08fbd08
	ldr      r0, [sl, #0x2c]          ; 02115C4C 2c009ae5
	cmp      r0, #2                   ; 02115C50 020050e3
	streq    r7, [sl, #0x20]          ; 02115C54 20708a05
	addeq    r0, r5, #0xfa0           ; 02115C58 fa0e8502
	addeq    sp, sp, #0x84            ; 02115C5C 84d08d02
	streq    r0, [sl, #0x1c]          ; 02115C60 1c008a05
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115C64 f08fbd08
	cmp      r0, #1                   ; 02115C68 010050e3
	streq    r8, [sl, #0x30]          ; 02115C6C 30808a05
	streq    fp, [sl, #0x1c]          ; 02115C70 1cb08a05
	strne    r8, [sl, #0x20]          ; 02115C74 20808a15
	addne    r0, r5, #0xfa0           ; 02115C78 fa0e8512
	add      sp, sp, #0x84            ; 02115C7C 84d08de2
	strne    r0, [sl, #0x1c]          ; 02115C80 1c008a15
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115C84 f08fbde8
.loc_02115C88:
	bl       Sub_02111110             ; 02115C88 20edffeb
	; ptr 0x02146060
	ldr      r0, [pc, #0x604]         ; 02115C8C 04069fe5
	bl       Sub_02111140             ; 02115C90 2aedffeb
	mov      r0, #0x26                ; 02115C94 2600a0e3
	bl       #0x226ae7c               ; 02115C98 775405eb
	str      r0, [sp]                 ; 02115C9C 00008de5
	mov      r0, r8                   ; 02115CA0 0800a0e1
	ldr      r3, [pc, #0x5f0]         ; 02115CA4 f0359fe5
	mov      r1, r7                   ; 02115CA8 0710a0e1
	mov      r2, r0                   ; 02115CAC 0020a0e1
	bl       Sub_021111B0             ; 02115CB0 3eedffeb
	add      r0, r5, #0x64            ; 02115CB4 640085e2
	add      sp, sp, #0x84            ; 02115CB8 84d08de2
	str      r0, [sl, #0x1c]          ; 02115CBC 1c008ae5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115CC0 f08fbde8
.loc_02115CC4:
	bl       Sub_02111304             ; 02115CC4 8eedffeb
	cmp      r0, #0                   ; 02115CC8 000050e3
	add      sp, sp, #0x84            ; 02115CCC 84d08de2
	strne    sb, [sl, #0x1c]          ; 02115CD0 1c908a15
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115CD4 f08fbde8
.loc_02115CD8:
	mov      r0, #0x27                ; 02115CD8 2700a0e3
	bl       #0x226ae7c               ; 02115CDC 665405eb
	mov      sb, r0                   ; 02115CE0 0090a0e1
	mov      r0, #0x28                ; 02115CE4 2800a0e3
	bl       #0x226ae7c               ; 02115CE8 635405eb
	str      r0, [sp, #8]             ; 02115CEC 08008de5
	mov      r0, #0x29                ; 02115CF0 2900a0e3
	bl       #0x226ae7c               ; 02115CF4 605405eb
	str      r0, [sp, #0xc]           ; 02115CF8 0c008de5
	sub      r0, r7, #3               ; 02115CFC 030047e2
	str      r0, [sp, #0x40]          ; 02115D00 40008de5
	add      r0, sl, #0x38            ; 02115D04 38008ae2
	mov      r1, #0xb                 ; 02115D08 0b10a0e3
	str      r0, [sp, #0x5c]          ; 02115D0C 5c008de5
	orr      r0, r5, #0x10000         ; 02115D10 010885e3
	strb     r1, [sp, #0x45]          ; 02115D14 4510cde5
	str      r0, [sp, #0x60]          ; 02115D18 60008de5
	mov      r1, sb                   ; 02115D1C 0910a0e1
	add      r0, sp, #0x38            ; 02115D20 38008de2
	add      r2, sp, #8               ; 02115D24 08208de2
	strb     fp, [sp, #0x44]          ; 02115D28 44b0cde5
	strb     r6, [sp, #0x46]          ; 02115D2C 4660cde5
	str      r8, [sp, #0x38]          ; 02115D30 38808de5
	str      r8, [sp, #0x64]          ; 02115D34 64808de5
	str      r7, [sp, #0x3c]          ; 02115D38 3c708de5
	str      r5, [sp, #0x4c]          ; 02115D3C 4c508de5
	str      r5, [sp, #0x50]          ; 02115D40 50508de5
	bl       MsgWindowOpen            ; 02115D44 5d0cfeeb
	add      r0, r4, #0x64            ; 02115D48 640084e2
	add      sp, sp, #0x84            ; 02115D4C 84d08de2
	str      r0, [sl, #0x1c]          ; 02115D50 1c008ae5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115D54 f08fbde8
.loc_02115D58:
	bl       MsgWindowIsClosed        ; 02115D58 8213feeb
	cmp      r0, #0                   ; 02115D5C 000050e3
	addeq    sp, sp, #0x84            ; 02115D60 84d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115D64 f08fbd08
	ldr      r0, [sl, #0x38]          ; 02115D68 38009ae5
	add      sp, sp, #0x84            ; 02115D6C 84d08de2
	cmp      r0, #0                   ; 02115D70 000050e3
	streq    r8, [sl, #0x20]          ; 02115D74 20808a05
	addeq    r0, r4, #0x3e8           ; 02115D78 fa0f8402
	streq    r0, [sl, #0x1c]          ; 02115D7C 1c008a05
	strne    sb, [sl, #0x1c]          ; 02115D80 1c908a15
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115D84 f08fbde8
.loc_02115D88:
	bl       TaskDelete               ; 02115D88 e28cfdeb
	add      sp, sp, #0x84            ; 02115D8C 84d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115D90 f08fbde8
.loc_02115D94:
	mov      r5, #0x2a                ; 02115D94 2a50a0e3
	mov      r0, r5                   ; 02115D98 0500a0e1
	bl       #0x226ae7c               ; 02115D9C 365405eb
	sub      r5, r5, #0x2b            ; 02115DA0 2b5045e2
	str      r5, [sp]                 ; 02115DA4 00508de5
	str      r0, [sp, #4]             ; 02115DA8 04008de5
	mov      r1, r8                   ; 02115DAC 0810a0e1
	mov      r2, r8                   ; 02115DB0 0820a0e1
	mov      r3, r8                   ; 02115DB4 0830a0e1
	add      r0, sl, #0x44            ; 02115DB8 44008ae2
	bl       CanvasDrawText           ; 02115DBC 2ecdfdeb
	add      r0, sl, #0x44            ; 02115DC0 44008ae2
	bl       CanvasUpload             ; 02115DC4 36cdfdeb
	str      r5, [sp, #0x40]          ; 02115DC8 40508de5
	str      r7, [sp, #0x3c]          ; 02115DCC 3c708de5
	str      r8, [sp, #0x38]          ; 02115DD0 38808de5
	ldr      r1, [sl, #0x30]          ; 02115DD4 30109ae5
	add      r0, sl, #0x30            ; 02115DD8 30008ae2
	str      r0, [sp, #0x5c]          ; 02115DDC 5c008de5
	orr      r0, r8, #0x10000         ; 02115DE0 010888e3
	str      r0, [sp, #0x60]          ; 02115DE4 60008de5
	mov      r0, #3                   ; 02115DE8 0300a0e3
	str      r1, [sp, #0x4c]          ; 02115DEC 4c108de5
	mov      r3, #0xa                 ; 02115DF0 0a30a0e3
	str      r0, [sp, #0x50]          ; 02115DF4 50008de5
	add      r0, sp, #0x38            ; 02115DF8 38008de2
	mov      r1, r8                   ; 02115DFC 0810a0e1
	mov      r2, r8                   ; 02115E00 0820a0e1
	strb     fp, [sp, #0x45]          ; 02115E04 45b0cde5
	strb     r6, [sp, #0x46]          ; 02115E08 4660cde5
	strb     r3, [sp, #0x44]          ; 02115E0C 4430cde5
	bl       Sub_02098E78             ; 02115E10 180cfeeb
	sub      r0, r4, #0xd2            ; 02115E14 d20044e2
	add      sp, sp, #0x84            ; 02115E18 84d08de2
	str      r0, [sl, #0x1c]          ; 02115E1C 1c008ae5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115E20 f08fbde8
.loc_02115E24:
	bl       MsgWindowIsClosed        ; 02115E24 4f13feeb
	cmp      r0, #0                   ; 02115E28 000050e3
	addeq    sp, sp, #0x84            ; 02115E2C 84d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115E30 f08fbd08
	add      r0, sl, #0x44            ; 02115E34 44008ae2
	bl       CanvasClear              ; 02115E38 24cdfdeb
	add      r0, sl, #0x44            ; 02115E3C 44008ae2
	bl       CanvasUpload             ; 02115E40 17cdfdeb
	ldr      r0, [sl, #0x30]          ; 02115E44 30009ae5
	cmp      r0, #0                   ; 02115E48 000050e3
	moveq    r0, #0x1f40              ; 02115E4C 7d0da003
	addeq    sp, sp, #0x84            ; 02115E50 84d08d02
	streq    r0, [sl, #0x1c]          ; 02115E54 1c008a05
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115E58 f08fbd08
	cmp      r0, #1                   ; 02115E5C 010050e3
	ldreq    r0, [pc, #0x438]         ; 02115E60 38049f05
	addeq    sp, sp, #0x84            ; 02115E64 84d08d02
	streq    r0, [sl, #0x1c]          ; 02115E68 1c008a05
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115E6C f08fbd08
	cmp      r0, #2                   ; 02115E70 020050e3
	bne      .loc_02115EA0            ; 02115E74 0900001a
	ldr      r0, [sl, #0x28]          ; 02115E78 28009ae5
	bl       #0x22665ec               ; 02115E7C da4105eb
	cmp      r0, #0x10                ; 02115E80 100050e3
	subeq    r0, r4, #0xa             ; 02115E84 0a004402
	streq    r0, [sl, #0x1c]          ; 02115E88 1c008a05
	strne    r8, [sl, #0x34]          ; 02115E8C 34808a15
	addne    r0, r5, #0x7d0           ; 02115E90 7d0e8512
	add      sp, sp, #0x84            ; 02115E94 84d08de2
	strne    r0, [sl, #0x1c]          ; 02115E98 1c008a15
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115E9C f08fbde8
.loc_02115EA0:
	add      r0, r5, #0x4b0           ; 02115EA0 4b0e85e2
	add      sp, sp, #0x84            ; 02115EA4 84d08de2
	str      r0, [sl, #0x1c]          ; 02115EA8 1c008ae5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115EAC f08fbde8
.loc_02115EB0:
	ldr      r0, [sl, #0x28]          ; 02115EB0 28009ae5
	bl       #0x226629c               ; 02115EB4 f84005eb
	cmp      r0, #0                   ; 02115EB8 000050e3
	addeq    sp, sp, #0x84            ; 02115EBC 84d08d02
	streq    sb, [sl, #0x1c]          ; 02115EC0 1c908a05
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115EC4 f08fbd08
	ldr      r0, [sl, #0x28]          ; 02115EC8 28009ae5
	bl       #0x22662dc               ; 02115ECC 024105eb
	mov      r2, r8                   ; 02115ED0 0820a0e1
	mov      r5, #6                   ; 02115ED4 0650a0e3
	mov      r3, #1                   ; 02115ED8 0130a0e3
	add      r1, sp, #0x2c            ; 02115EDC 2c108de2
	add      r0, sl, #0x3c            ; 02115EE0 3c008ae2
	str      r2, [sp, #0x2c]          ; 02115EE4 2c208de5
	str      r3, [sp, #0x30]          ; 02115EE8 30308de5
	strb     r5, [sp, #0x34]          ; 02115EEC 3450cde5
	strb     r2, [sp, #0x35]          ; 02115EF0 3520cde5
	strb     r2, [sp, #0x36]          ; 02115EF4 3620cde5
	strb     r2, [sp, #0x37]          ; 02115EF8 3720cde5
	bl       SaveScreenStart          ; 02115EFC 73ebffeb
	sub      r0, r4, #0x64            ; 02115F00 640044e2
	add      sp, sp, #0x84            ; 02115F04 84d08de2
	str      r0, [sl, #0x1c]          ; 02115F08 1c008ae5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115F0C f08fbde8
.loc_02115F10:
	ldr      r0, [sl, #0x3c]          ; 02115F10 3c009ae5
	add      sp, sp, #0x84            ; 02115F14 84d08de2
	cmp      r0, #0                   ; 02115F18 000050e3
	strne    sb, [sl, #0x1c]          ; 02115F1C 1c908a15
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115F20 f08fbde8
.loc_02115F24:
	bl       Sub_02111110             ; 02115F24 79ecffeb
	; ptr 0x02146060
	ldr      r0, [pc, #0x368]         ; 02115F28 68039fe5
	bl       Sub_02111140             ; 02115F2C 83ecffeb
	mov      r0, #0x48                ; 02115F30 4800a0e3
	bl       #0x226ae7c               ; 02115F34 d05305eb
	str      r0, [sp]                 ; 02115F38 00008de5
	mov      r0, r8                   ; 02115F3C 0800a0e1
	ldr      r3, [pc, #0x354]         ; 02115F40 54339fe5
	mov      r1, r7                   ; 02115F44 0710a0e1
	mov      r2, r0                   ; 02115F48 0020a0e1
	bl       Sub_021111B0             ; 02115F4C 97ecffeb
	add      sp, sp, #0x84            ; 02115F50 84d08de2
	str      r4, [sl, #0x1c]          ; 02115F54 1c408ae5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115F58 f08fbde8
.loc_02115F5C:
	bl       Sub_02111304             ; 02115F5C e8ecffeb
	cmp      r0, #0                   ; 02115F60 000050e3
	add      sp, sp, #0x84            ; 02115F64 84d08de2
	strne    fp, [sl, #0x1c]          ; 02115F68 1cb08a15
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115F6C f08fbde8
.loc_02115F70:
	mov      r5, #0x2b                ; 02115F70 2b50a0e3
	mov      r0, r5                   ; 02115F74 0500a0e1
	bl       #0x226ae7c               ; 02115F78 bf5305eb
	sub      r5, r5, #0x2c            ; 02115F7C 2c5045e2
	str      r5, [sp]                 ; 02115F80 00508de5
	str      r0, [sp, #4]             ; 02115F84 04008de5
	mov      r1, r8                   ; 02115F88 0810a0e1
	mov      r3, r8                   ; 02115F8C 0830a0e1
	add      r0, sl, #0x44            ; 02115F90 44008ae2
	mov      r2, #0x10                ; 02115F94 1020a0e3
	bl       CanvasDrawText           ; 02115F98 b7ccfdeb
	add      r0, sl, #0x44            ; 02115F9C 44008ae2
	bl       CanvasUpload             ; 02115FA0 bfccfdeb
	str      r5, [sp, #0x40]          ; 02115FA4 40508de5
	str      r8, [sp, #0x38]          ; 02115FA8 38808de5
	str      r7, [sp, #0x3c]          ; 02115FAC 3c708de5
	ldr      r1, [sl, #0x34]          ; 02115FB0 34109ae5
	add      r0, sl, #0x34            ; 02115FB4 34008ae2
	str      r0, [sp, #0x5c]          ; 02115FB8 5c008de5
	mov      r0, #0xb                 ; 02115FBC 0b00a0e3
	strb     r0, [sp, #0x45]          ; 02115FC0 4500cde5
	orr      r0, r8, #0x10000         ; 02115FC4 010888e3
	str      r1, [sp, #0x4c]          ; 02115FC8 4c108de5
	str      r0, [sp, #0x60]          ; 02115FCC 60008de5
	add      r0, sp, #0x38            ; 02115FD0 38008de2
	mov      r1, r8                   ; 02115FD4 0810a0e1
	mov      r2, r8                   ; 02115FD8 0820a0e1
	mov      r3, #9                   ; 02115FDC 0930a0e3
	strb     sb, [sp, #0x44]          ; 02115FE0 4490cde5
	strb     r6, [sp, #0x46]          ; 02115FE4 4660cde5
	str      r7, [sp, #0x50]          ; 02115FE8 50708de5
	bl       Sub_02098E78             ; 02115FEC a10bfeeb
	sub      r0, r4, #0x384           ; 02115FF0 e10f44e2
	add      sp, sp, #0x84            ; 02115FF4 84d08de2
	str      r0, [sl, #0x1c]          ; 02115FF8 1c008ae5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02115FFC f08fbde8
.loc_02116000:
	bl       MsgWindowIsClosed        ; 02116000 d812feeb
	cmp      r0, #0                   ; 02116004 000050e3
	addeq    sp, sp, #0x84            ; 02116008 84d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0211600C f08fbd08
	add      r0, sl, #0x44            ; 02116010 44008ae2
	bl       CanvasClear              ; 02116014 adccfdeb
	add      r0, sl, #0x44            ; 02116018 44008ae2
	bl       CanvasUpload             ; 0211601C a0ccfdeb
	ldr      r0, [sl, #0x34]          ; 02116020 34009ae5
	cmp      r0, #0                   ; 02116024 000050e3
	moveq    r0, #5                   ; 02116028 0500a003
	streq    r0, [sl, #0x20]          ; 0211602C 20008a05
	addeq    r0, r4, #0x3e8           ; 02116030 fa0f8402
	addeq    sp, sp, #0x84            ; 02116034 84d08d02
	streq    r0, [sl, #0x1c]          ; 02116038 1c008a05
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0211603C f08fbd08
	cmp      r0, #1                   ; 02116040 010050e3
	moveq    r0, #4                   ; 02116044 0400a003
	streq    r0, [sl, #0x20]          ; 02116048 20008a05
	addeq    r0, r4, #0x3e8           ; 0211604C fa0f8402
	streq    r0, [sl, #0x1c]          ; 02116050 1c008a05
	add      sp, sp, #0x84            ; 02116054 84d08de2
	strne    fp, [sl, #0x1c]          ; 02116058 1cb08a15
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0211605C f08fbde8
.loc_02116060:
	mov      r1, #0xad                ; 02116060 ad10a0e3
	bl       Sub_021163C4             ; 02116064 d60000eb
	ldr      r0, [sl, #0x28]          ; 02116068 28009ae5
	bl       #0x2266258               ; 0211606C 794005eb
	cmp      r1, r8                   ; 02116070 080051e1
	cmpeq    r0, r8                   ; 02116074 08005001
	ldreq    r0, [pc, #0x214]         ; 02116078 14029f05
	add      sp, sp, #0x84            ; 0211607C 84d08de2
	streq    r0, [sl, #0x1c]          ; 02116080 1c008a05
	ldrne    r0, [pc, #0x218]         ; 02116084 18029f15
	strne    r0, [sl, #0x1c]          ; 02116088 1c008a15
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0211608C f08fbde8
.loc_02116090:
	add      r6, sp, #0x10            ; 02116090 10608de2
	mov      r5, #0x1a                ; 02116094 1a50a0e3
	mov      r0, r8                   ; 02116098 0800a0e1
	mov      r1, r6                   ; 0211609C 0610a0e1
	mov      r2, r5                   ; 021160A0 0520a0e1
	bl       Memset_02007E90          ; 021160A4 79c7fbeb
	ldr      r0, [sl, #0x28]          ; 021160A8 28009ae5
	bl       #0x2266258               ; 021160AC 694005eb
	mov      r3, r0                   ; 021160B0 0030a0e1
	str      r1, [sp]                 ; 021160B4 00108de5
	; string "%012lld"
	ldr      r2, [pc, #0x1e8]         ; 021160B8 e8219fe5
	mov      r1, r5                   ; 021160BC 0510a0e1
	mov      r0, r6                   ; 021160C0 0600a0e1
	bl       Sub_020E9FC8             ; 021160C4 bf4fffeb
	mov      r1, r6                   ; 021160C8 0610a0e1
	mov      r0, r8                   ; 021160CC 0800a0e1
	bl       MsgNameSlotSet           ; 021160D0 193cfeeb
	mov      r0, #0x32                ; 021160D4 3200a0e3
	bl       #0x226ae7c               ; 021160D8 675305eb
	mov      r1, #0x3c                ; 021160DC 3c10a0e3
	bl       Sub_020EA074             ; 021160E0 e34fffeb
	mov      r5, r0                   ; 021160E4 0050a0e1
	bl       Sub_02111110             ; 021160E8 08ecffeb
	; ptr 0x02146060
	ldr      r0, [pc, #0x1a4]         ; 021160EC a4019fe5
	bl       Sub_02111140             ; 021160F0 12ecffeb
	mov      r0, r8                   ; 021160F4 0800a0e1
	mov      r2, r8                   ; 021160F8 0820a0e1
	mov      r1, r7                   ; 021160FC 0710a0e1
	lsr      r3, r4, #3               ; 02116100 a431a0e1
	str      r5, [sp]                 ; 02116104 00508de5
	bl       Sub_021111B0             ; 02116108 28ecffeb
	mov      r0, r5                   ; 0211610C 0500a0e1
	bl       Sub_020EA0D8             ; 02116110 f04fffeb
	sub      r0, r4, #0x5a            ; 02116114 5a0044e2
	add      sp, sp, #0x84            ; 02116118 84d08de2
	str      r0, [sl, #0x1c]          ; 0211611C 1c008ae5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02116120 f08fbde8
.loc_02116124:
	bl       Sub_02111304             ; 02116124 76ecffeb
	cmp      r0, #0                   ; 02116128 000050e3
	addeq    sp, sp, #0x84            ; 0211612C 84d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02116130 f08fbd08
	mov      r0, sl                   ; 02116134 0a00a0e1
	bl       Sub_02116418             ; 02116138 b60000eb
	add      sp, sp, #0x84            ; 0211613C 84d08de2
	str      fp, [sl, #0x1c]          ; 02116140 1cb08ae5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02116144 f08fbde8
.loc_02116148:
	mov      r0, #0x31                ; 02116148 3100a0e3
	bl       #0x226ae7c               ; 0211614C 4a5305eb
	mov      sb, r0                   ; 02116150 0090a0e1
	mov      r0, #0x75                ; 02116154 7500a0e3
	bl       #0x226ae7c               ; 02116158 475305eb
	str      r0, [sp, #8]             ; 0211615C 08008de5
	mov      r0, #0x76                ; 02116160 7600a0e3
	bl       #0x226ae7c               ; 02116164 445305eb
	str      r0, [sp, #0xc]           ; 02116168 0c008de5
	sub      r0, r7, #3               ; 0211616C 030047e2
	str      r0, [sp, #0x40]          ; 02116170 40008de5
	add      r0, sl, #0x38            ; 02116174 38008ae2
	str      r0, [sp, #0x5c]          ; 02116178 5c008de5
	mov      r0, #0x20                ; 0211617C 2000a0e3
	orr      r0, r0, #0x8000000       ; 02116180 020380e3
	mov      r1, #0xa                 ; 02116184 0a10a0e3
	orr      r0, r0, #0x10000         ; 02116188 010880e3
	strb     r1, [sp, #0x44]          ; 0211618C 4410cde5
	mov      r1, #0xb                 ; 02116190 0b10a0e3
	str      r0, [sp, #0x60]          ; 02116194 60008de5
	mov      r0, #5                   ; 02116198 0500a0e3
	strb     r1, [sp, #0x45]          ; 0211619C 4510cde5
	strh     r0, [sp, #0x7c]          ; 021161A0 bc07cde1
	strb     r6, [sp, #0x46]          ; 021161A4 4660cde5
	mov      r1, sb                   ; 021161A8 0910a0e1
	str      r8, [sp, #0x38]          ; 021161AC 38808de5
	str      r7, [sp, #0x3c]          ; 021161B0 3c708de5
	str      r5, [sp, #0x4c]          ; 021161B4 4c508de5
	str      r5, [sp, #0x50]          ; 021161B8 50508de5
	str      r8, [sp, #0x48]          ; 021161BC 48808de5
	str      r8, [sp, #0x64]          ; 021161C0 64808de5
	add      r0, sp, #0x38            ; 021161C4 38008de2
	add      r2, sp, #8               ; 021161C8 08208de2
	mov      r3, #4                   ; 021161CC 0430a0e3
	bl       Sub_02098E78             ; 021161D0 280bfeeb
	ldr      r0, [sl, #0x94]          ; 021161D4 94009ae5
	mov      r1, #0x10                ; 021161D8 1010a0e3
	mov      r2, #0x70                ; 021161DC 7020a0e3
	bl       ObjSetPosition           ; 021161E0 1fbbfdeb
	ldr      r0, [sl, #0x94]          ; 021161E4 94009ae5
	mov      r1, r7                   ; 021161E8 0710a0e1
	bl       ObjFlagsClear            ; 021161EC aebbfdeb
	add      r0, r4, #0xa             ; 021161F0 0a0084e2
	add      sp, sp, #0x84            ; 021161F4 84d08de2
	str      r0, [sl, #0x1c]          ; 021161F8 1c008ae5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 021161FC f08fbde8
.loc_02116200:
	bl       MsgWindowIsClosed        ; 02116200 5812feeb
	cmp      r0, #0                   ; 02116204 000050e3
	addeq    sp, sp, #0x84            ; 02116208 84d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0211620C f08fbd08
	ldr      r0, [sl, #0x94]          ; 02116210 94009ae5
	mov      r1, r7                   ; 02116214 0710a0e1
	bl       ObjFlagsSet              ; 02116218 99bbfdeb
	mov      r0, sl                   ; 0211621C 0a00a0e1
	bl       Sub_02116418             ; 02116220 7c0000eb
	ldr      r0, [sl, #0x38]          ; 02116224 38009ae5
	add      sp, sp, #0x84            ; 02116228 84d08de2
	cmp      r0, #0                   ; 0211622C 000050e3
	moveq    r0, #3                   ; 02116230 0300a003
	streq    r0, [sl, #0x20]          ; 02116234 20008a05
	subeq    r0, r4, #0x4b0           ; 02116238 4b0e4402
	streq    r0, [sl, #0x1c]          ; 0211623C 1c008a05
	strne    fp, [sl, #0x1c]          ; 02116240 1cb08a15
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02116244 f08fbde8
.loc_02116248:
	bl       Sub_0211638C             ; 02116248 4f0000eb
	add      r0, sl, #0x40            ; 0211624C 40008ae2
	bl       CacheMpu_021147E4        ; 02116250 63f9ffeb
	add      r0, r4, #0x384           ; 02116254 e10f84e2
	add      sp, sp, #0x84            ; 02116258 84d08de2
	str      r0, [sl, #0x1c]          ; 0211625C 1c008ae5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02116260 f08fbde8
.loc_02116264:
	ldr      r1, [sl, #0x40]          ; 02116264 40109ae5
	cmp      r1, #0                   ; 02116268 000051e3
	addeq    sp, sp, #0x84            ; 0211626C 84d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02116270 f08fbd08
	bl       CacheMpu_021162CC        ; 02116274 140000eb
	str      fp, [sl, #0x1c]          ; 02116278 1cb08ae5
	add      sp, sp, #0x84            ; 0211627C 84d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02116280 f08fbde8
	.word    0x000010D6          ; 02116284
	.word    0x00000BB8          ; 02116288
	.word    0x0000044C          ; 0211628C
	.word    0x00001770          ; 02116290
	.word    0x00002008          ; 02116294
	.word    0x02146060          ; 02116298
	.word    0x00000501          ; 0211629C
	.word    0x00002328          ; 021162A0
	.word    0x00001FA4          ; 021162A4
	; ptr to string "%012lld"
	.word    0x0215C0F4          ; 021162A8


Sub_021162AC::
; General logic (not yet identified)
; arm at 0x021162AC, 0x20 bytes
; calls: TaskGetCurrent, Sub_0211638C
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 021162AC 10402de9
	bl       TaskGetCurrent           ; 021162B0 a28bfdeb
	mov      r4, r0                   ; 021162B4 0040a0e1
	bl       Sub_0211638C             ; 021162B8 330000eb
	ldr      r1, [r4, #0x20]          ; 021162BC 201094e5
	ldr      r0, [r4, #0x24]          ; 021162C0 240094e5
	str      r1, [r0]                 ; 021162C4 001080e5
	pop      {r4, pc}                 ; 021162C8 1080bde8


CacheMpu_021162CC::
; General logic (not yet identified)
; arm at 0x021162CC, 0xC0 bytes, class: cache_mpu
; calls: ResourceRefAcquire, Thunk_02088E5C, ObjCreate, ObjFlagsSet
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 021162CC f0412de9
	sub      sp, sp, #0x58            ; 021162D0 58d04de2
	mov      r7, #6                   ; 021162D4 0670a0e3
	mov      r8, r0                   ; 021162D8 0080a0e1
	mov      r0, r7                   ; 021162DC 0700a0e1
	bl       ResourceRefAcquire       ; 021162E0 91cafdeb
	mov      r6, #0                   ; 021162E4 0060a0e3
	mov      r3, #1                   ; 021162E8 0130a0e3
	mov      r1, #0xd                 ; 021162EC 0d10a0e3
	mov      r0, #8                   ; 021162F0 0800a0e3
	mov      r5, #0x20                ; 021162F4 2050a0e3
	mov      r2, #0x10                ; 021162F8 1020a0e3
	mov      r4, #2                   ; 021162FC 0240a0e3
	str      r1, [sp, #0x38]          ; 02116300 38108de5
	strh     r0, [sp, #0x4a]          ; 02116304 ba04cde1
	add      r1, sp, #0x28            ; 02116308 28108de2
	add      r0, r8, #0x44            ; 0211630C 440088e2
	strh     r2, [sp, #0x4e]          ; 02116310 be24cde1
	str      r6, [sp, #0x28]          ; 02116314 28608de5
	str      r6, [sp, #0x2c]          ; 02116318 2c608de5
	str      r7, [sp, #0x30]          ; 0211631C 30708de5
	str      r7, [sp, #0x34]          ; 02116320 34708de5
	str      r3, [sp, #0x3c]          ; 02116324 3c308de5
	str      r6, [sp, #0x40]          ; 02116328 40608de5
	str      r3, [sp, #0x44]          ; 0211632C 44308de5
	strh     r5, [sp, #0x48]          ; 02116330 b854cde1
	strh     r6, [sp, #0x4c]          ; 02116334 bc64cde1
	strh     r4, [sp, #0x50]          ; 02116338 b045cde1
	bl       Thunk_02088E5C           ; 0211633C c6cafdeb
	mov      r0, #0x61                ; 02116340 6100a0e3
	mov      r1, #0x81                ; 02116344 8110a0e3
	str      r0, [sp, #4]             ; 02116348 04008de5
	str      r1, [sp, #0xc]           ; 0211634C 0c108de5
	str      r5, [sp, #8]             ; 02116350 08508de5
	add      r0, sp, #4               ; 02116354 04008de2
	strb     r6, [sp, #0x1d]          ; 02116358 1d60cde5
	strb     r6, [sp, #0x1c]          ; 0211635C 1c60cde5
	str      r0, [sp]                 ; 02116360 00008de5
	mov      r1, r6                   ; 02116364 0610a0e1
	mov      r3, r6                   ; 02116368 0630a0e1
	mov      r0, #0x13                ; 0211636C 1300a0e3
	mov      r2, #7                   ; 02116370 0720a0e3
	bl       ObjCreate                ; 02116374 8cb9fdeb
	mov      r1, r4                   ; 02116378 0410a0e1
	str      r0, [r8, #0x94]          ; 0211637C 940088e5
	bl       ObjFlagsSet              ; 02116380 3fbbfdeb
	add      sp, sp, #0x58            ; 02116384 58d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02116388 f081bde8


Sub_0211638C::
; General logic (not yet identified)
; arm at 0x0211638C, 0x38 bytes
; calls: Sub_02116418, ObjDestroy, GfxResourceFree, ResourceRefRelease
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0211638C 38402de9
	mov      r5, r0                   ; 02116390 0050a0e1
	bl       Sub_02116418             ; 02116394 1f0000eb
	ldr      r0, [r5, #0x94]          ; 02116398 940095e5
	mvn      r4, #0                   ; 0211639C 0040e0e3
	cmp      r0, r4                   ; 021163A0 040050e1
	beq      .loc_021163B0            ; 021163A4 0100000a
	bl       ObjDestroy               ; 021163A8 7dbafdeb
	str      r4, [r5, #0x94]          ; 021163AC 944085e5
.loc_021163B0:
	add      r0, r5, #0x44            ; 021163B0 440085e2
	bl       GfxResourceFree          ; 021163B4 97cbfdeb
	mov      r0, #6                   ; 021163B8 0600a0e3
	bl       ResourceRefRelease       ; 021163BC 78cafdeb
	pop      {r3, r4, r5, pc}         ; 021163C0 3880bde8


Sub_021163C4::
; General logic (not yet identified)
; arm at 0x021163C4, 0x54 bytes
; calls: Sub_02116418, ObjCreate
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 021163C4 38402de9
	sub      sp, sp, #0x28            ; 021163C8 28d04de2
	mov      r5, r0                   ; 021163CC 0050a0e1
	mov      r4, r1                   ; 021163D0 0140a0e1
	bl       Sub_02116418             ; 021163D4 0f0000eb
	mov      r2, #0                   ; 021163D8 0020a0e3
	mov      r1, #0x61                ; 021163DC 6110a0e3
	str      r1, [sp, #4]             ; 021163E0 04108de5
	add      ip, sp, #4               ; 021163E4 04c08de2
	mov      r0, r4                   ; 021163E8 0400a0e1
	mov      r3, r2                   ; 021163EC 0230a0e1
	str      r2, [sp, #8]             ; 021163F0 08208de5
	str      r2, [sp, #0xc]           ; 021163F4 0c208de5
	strb     r2, [sp, #0x1c]          ; 021163F8 1c20cde5
	strb     r2, [sp, #0x1d]          ; 021163FC 1d20cde5
	mov      r1, #1                   ; 02116400 0110a0e3
	str      ip, [sp]                 ; 02116404 00c08de5
	bl       ObjCreate                ; 02116408 67b9fdeb
	str      r0, [r5, #0x98]          ; 0211640C 980085e5
	add      sp, sp, #0x28            ; 02116410 28d08de2
	pop      {r3, r4, r5, pc}         ; 02116414 3880bde8


Sub_02116418::
; General logic (not yet identified)
; arm at 0x02116418, 0x24 bytes
; calls: ObjDestroy
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02116418 38402de9
	mov      r5, r0                   ; 0211641C 0050a0e1
	ldr      r0, [r5, #0x98]          ; 02116420 980095e5
	mvn      r4, #0                   ; 02116424 0040e0e3
	cmp      r0, r4                   ; 02116428 040050e1
	popeq    {r3, r4, r5, pc}         ; 0211642C 3880bd08
	bl       ObjDestroy               ; 02116430 5bbafdeb
	str      r4, [r5, #0x98]          ; 02116434 984085e5
	pop      {r3, r4, r5, pc}         ; 02116438 3880bde8


CacheMpu_0211643C::
; General logic (not yet identified)
; arm at 0x0211643C, 0x44 bytes, class: cache_mpu
; calls: CacheMpu_02079040, Sub_020AD398
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0211643C 38402de9
	mov      r5, r0                   ; 02116440 0050a0e1
	; func pointer
	ldr      r0, [pc, #0x2c]          ; 02116444 2c009fe5
	; func pointer
	ldr      r1, [pc, #0x2c]          ; 02116448 2c109fe5
	mov      r2, #0x200               ; 0211644C 022ca0e3
	bl       CacheMpu_02079040        ; 02116450 fa8afdeb
	mov      r4, r0                   ; 02116454 0040a0e1
	str      r5, [r4, #0x20]          ; 02116458 205084e5
	mov      r0, #0                   ; 0211645C 0000a0e3
	str      r0, [r4, #0x1c]          ; 02116460 1c0084e5
	str      r0, [r5]                 ; 02116464 000085e5
	str      r0, [r4, #0x4c]          ; 02116468 4c0084e5
	bl       Sub_020AD398             ; 0211646C c95bfeeb
	str      r0, [r4, #0x24]          ; 02116470 240084e5
	pop      {r3, r4, r5, pc}         ; 02116474 3880bde8
	; func pointer -> Sub_02116480
	.word    0x02116480          ; 02116478
	; func pointer -> Sub_02116984
	.word    0x02116984          ; 0211647C


Sub_02116480::
; Contains a loop
; arm at 0x02116480, 0x504 bytes
; calls: TaskGetCurrent, Sub_0211699C, MiCpuFill8, GetPlayerNamePtr, Sub_020E9B74, MsgNameSlotSet, MsgExpandEscapes, MsgWindowOpen ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02116480 f8402de9
	sub      sp, sp, #0x130           ; 02116484 13de4de2
	mov      r6, #0                   ; 02116488 0060a0e3
	bl       TaskGetCurrent           ; 0211648C 2b8bfdeb
	mov      r7, r0                   ; 02116490 0070a0e1
	ldr      r2, [r7, #0x1c]          ; 02116494 1c2097e5
	ldr      r5, [pc, #0x4cc]         ; 02116498 cc549fe5
	cmp      r2, r5                   ; 0211649C 050052e1
	bgt      .loc_02116504            ; 021164A0 170000ca
	bge      .loc_0211679C            ; 021164A4 bc0000aa
	ldr      r4, [pc, #0x4c0]         ; 021164A8 c0449fe5
	cmp      r2, r4                   ; 021164AC 040052e1
	bgt      .loc_021164DC            ; 021164B0 090000ca
	bge      .loc_02116660            ; 021164B4 690000aa
	cmp      r2, #0                   ; 021164B8 000052e3
	bgt      .loc_021164CC            ; 021164BC 020000ca
	beq      .loc_02116578            ; 021164C0 2c00000a
	add      sp, sp, #0x130           ; 021164C4 13de8de2
	pop      {r3, r4, r5, r6, r7, pc} ; 021164C8 f880bde8
.loc_021164CC:
	cmp      r2, #0x3e8               ; 021164CC fa0f52e3
	beq      .loc_021165B8            ; 021164D0 3800000a
	add      sp, sp, #0x130           ; 021164D4 13de8de2
	pop      {r3, r4, r5, r6, r7, pc} ; 021164D8 f880bde8
.loc_021164DC:
	cmp      r2, #0x7d0               ; 021164DC 7d0e52e3
	bgt      .loc_021164F0            ; 021164E0 020000ca
	beq      .loc_02116690            ; 021164E4 6900000a
	add      sp, sp, #0x130           ; 021164E8 13de8de2
	pop      {r3, r4, r5, r6, r7, pc} ; 021164EC f880bde8
.loc_021164F0:
	add      r0, r4, #0x3e8           ; 021164F0 fa0f84e2
	cmp      r2, r0                   ; 021164F4 000052e1
	beq      .loc_02116760            ; 021164F8 9800000a
	add      sp, sp, #0x130           ; 021164FC 13de8de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02116500 f880bde8
.loc_02116504:
	ldr      r4, [pc, #0x468]         ; 02116504 68449fe5
	cmp      r2, r4                   ; 02116508 040052e1
	bgt      .loc_0211653C            ; 0211650C 0a0000ca
	bge      .loc_02116898            ; 02116510 e00000aa
	sub      r0, r4, #0x3e8           ; 02116514 fa0f44e2
	cmp      r2, r0                   ; 02116518 000052e1
	bgt      .loc_0211652C            ; 0211651C 020000ca
	beq      .loc_021167D8            ; 02116520 ac00000a
	add      sp, sp, #0x130           ; 02116524 13de8de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02116528 f880bde8
.loc_0211652C:
	cmp      r2, #0xfa0               ; 0211652C fa0e52e3
	beq      .loc_021167F0            ; 02116530 ae00000a
	add      sp, sp, #0x130           ; 02116534 13de8de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02116538 f880bde8
.loc_0211653C:
	add      r1, r4, #0x3e8           ; 0211653C fa1f84e2
	cmp      r2, r1                   ; 02116540 010052e1
	bgt      .loc_02116568            ; 02116544 070000ca
	mov      r0, r1                   ; 02116548 0100a0e1
	cmp      r2, r0                   ; 0211654C 000052e1
	bge      .loc_02116940            ; 02116550 fa0000aa
	add      r0, r4, #0x384           ; 02116554 e10f84e2
	cmp      r2, r0                   ; 02116558 000052e1
	beq      .loc_021168FC            ; 0211655C e600000a
	add      sp, sp, #0x130           ; 02116560 13de8de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02116564 f880bde8
.loc_02116568:
	cmp      r2, r5, lsl #1           ; 02116568 850052e1
	beq      .loc_02116958            ; 0211656C f900000a
	add      sp, sp, #0x130           ; 02116570 13de8de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02116574 f880bde8
.loc_02116578:
	bl       Sub_0211699C             ; 02116578 070100eb
	mov      r4, #0x1c                ; 0211657C 1c40a0e3
	mov      r1, r6                   ; 02116580 0610a0e1
	mov      r2, r4                   ; 02116584 0420a0e1
	add      r0, r7, #0x30            ; 02116588 300087e2
	bl       MiCpuFill8               ; 0211658C 7dc6fbeb
	bl       GetPlayerNamePtr         ; 02116590 405dfeeb
	mov      r1, r0                   ; 02116594 0010a0e1
	mov      r3, r4                   ; 02116598 0430a0e1
	mov      r0, r6                   ; 0211659C 0600a0e1
	add      r2, r7, #0x30            ; 021165A0 302087e2
	bl       Sub_020E9B74             ; 021165A4 724dffeb
	mov      r0, #0x3e8               ; 021165A8 fa0fa0e3
	add      sp, sp, #0x130           ; 021165AC 13de8de2
	str      r0, [r7, #0x1c]          ; 021165B0 1c0087e5
	pop      {r3, r4, r5, r6, r7, pc} ; 021165B4 f880bde8
.loc_021165B8:
	mov      r0, r6                   ; 021165B8 0600a0e1
	add      r1, r7, #0x30            ; 021165BC 301087e2
	bl       MsgNameSlotSet           ; 021165C0 dd3afeeb
	mov      r0, #0x2c                ; 021165C4 2c00a0e3
	bl       #0x226ae7c               ; 021165C8 2b5205eb
	ldr      r1, [r7, #0x4c]          ; 021165CC 4c1097e5
	mov      r2, #0x3c                ; 021165D0 3c20a0e3
	bl       MsgExpandEscapes         ; 021165D4 d938feeb
	ldr      r5, [r7, #0x4c]          ; 021165D8 4c5097e5
	mov      r0, #0x2f                ; 021165DC 2f00a0e3
	bl       #0x226ae7c               ; 021165E0 255205eb
	str      r0, [sp, #0x60]          ; 021165E4 60008de5
	mov      r0, #0x30                ; 021165E8 3000a0e3
	bl       #0x226ae7c               ; 021165EC 225205eb
	str      r0, [sp, #0x64]          ; 021165F0 64008de5
	mov      r0, #2                   ; 021165F4 0200a0e3
	str      r0, [sp, #0xe8]          ; 021165F8 e8008de5
	sub      r0, r0, #3               ; 021165FC 030040e2
	str      r0, [sp, #0xec]          ; 02116600 ec008de5
	mov      r0, #0xa                 ; 02116604 0a00a0e3
	strb     r0, [sp, #0xf0]          ; 02116608 f000cde5
	mov      r0, #0xb                 ; 0211660C 0b00a0e3
	strb     r0, [sp, #0xf1]          ; 02116610 f100cde5
	mov      r0, #0xc                 ; 02116614 0c00a0e3
	strb     r0, [sp, #0xf2]          ; 02116618 f200cde5
	mov      r0, #1                   ; 0211661C 0100a0e3
	str      r0, [sp, #0xf8]          ; 02116620 f8008de5
	str      r0, [sp, #0xfc]          ; 02116624 fc008de5
	orr      r0, r0, #0x10000         ; 02116628 010880e3
	str      r0, [sp, #0x10c]         ; 0211662C 0c018de5
	add      r0, r7, #0x28            ; 02116630 280087e2
	str      r0, [sp, #0x108]         ; 02116634 08018de5
	mov      r1, r5                   ; 02116638 0510a0e1
	add      r0, sp, #0xe4            ; 0211663C e4008de2
	add      r2, sp, #0x60            ; 02116640 60208de2
	str      r6, [sp, #0xe4]          ; 02116644 e4608de5
	str      r6, [sp, #0xf4]          ; 02116648 f4608de5
	str      r6, [sp, #0x110]         ; 0211664C 10618de5
	bl       MsgWindowOpen            ; 02116650 1a0afeeb
	add      sp, sp, #0x130           ; 02116654 13de8de2
	str      r4, [r7, #0x1c]          ; 02116658 1c4087e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0211665C f880bde8
.loc_02116660:
	bl       MsgWindowIsClosed        ; 02116660 4011feeb
	cmp      r0, #0                   ; 02116664 000050e3
	addeq    sp, sp, #0x130           ; 02116668 13de8d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 0211666C f880bd08
	ldr      r0, [r7, #0x28]          ; 02116670 280097e5
	add      sp, sp, #0x130           ; 02116674 13de8de2
	cmp      r0, #1                   ; 02116678 010050e3
	lsleq    r0, r5, #1               ; 0211667C 8500a001
	streq    r0, [r7, #0x1c]          ; 02116680 1c008705
	movne    r0, #0x7d0               ; 02116684 7d0ea013
	strne    r0, [r7, #0x1c]          ; 02116688 1c008715
	pop      {r3, r4, r5, r6, r7, pc} ; 0211668C f880bde8
.loc_02116690:
	mov      r4, #0x97                ; 02116690 9740a0e3
	mov      r1, #7                   ; 02116694 0710a0e3
	mov      r5, #2                   ; 02116698 0250a0e3
	mov      r2, #5                   ; 0211669C 0520a0e3
	mov      r0, r4                   ; 021166A0 0400a0e1
	str      r6, [sp, #0x74]          ; 021166A4 74608de5
	str      r5, [sp, #0x78]          ; 021166A8 78508de5
	str      r6, [sp, #0x7c]          ; 021166AC 7c608de5
	str      r2, [sp, #0x80]          ; 021166B0 80208de5
	str      r1, [sp, #0x84]          ; 021166B4 84108de5
	str      r1, [sp, #0x88]          ; 021166B8 88108de5
	bl       EventFlagTest            ; 021166BC 865afeeb
	cmp      r0, #0                   ; 021166C0 000050e3
	beq      .loc_021166D0            ; 021166C4 0100000a
	add      r0, r5, #0x1b8           ; 021166C8 6e0f85e2
	b        .loc_021166D4            ; 021166CC 000000ea
.loc_021166D0:
	add      r0, r4, #0x124           ; 021166D0 490f84e2
.loc_021166D4:
	bl       MsgGetStringBank7        ; 021166D4 66bfffeb
	mov      r1, r0                   ; 021166D8 0010a0e1
	add      r2, sp, #0x8c            ; 021166DC 8c208de2
	mov      r0, r6                   ; 021166E0 0600a0e1
	mov      r3, #0x1c                ; 021166E4 1c30a0e3
	bl       Sub_020E9B74             ; 021166E8 214dffeb
	bl       GetPlayerNamePtr         ; 021166EC e95cfeeb
	mov      r4, #0x1c                ; 021166F0 1c40a0e3
	mov      r1, r0                   ; 021166F4 0010a0e1
	add      r2, sp, #0xa8            ; 021166F8 a8208de2
	mov      r0, r6                   ; 021166FC 0600a0e1
	mov      r3, r4                   ; 02116700 0430a0e1
	bl       Sub_020E9B74             ; 02116704 1a4dffeb
	add      r2, sp, #0xc4            ; 02116708 c4208de2
	mov      r0, r6                   ; 0211670C 0600a0e1
	mov      r3, r4                   ; 02116710 0430a0e1
	add      r1, r7, #0x30            ; 02116714 301087e2
	bl       Sub_020E9B74             ; 02116718 154dffeb
	add      r0, r7, #0x30            ; 0211671C 300087e2
	sub      ip, sp, #0x10            ; 02116720 10c04de2
	add      r6, sp, #0x74            ; 02116724 74608de2
	mov      r5, ip                   ; 02116728 0c50a0e1
	str      r0, [sp, #0xe0]          ; 0211672C e0008de5
	mov      r4, #7                   ; 02116730 0740a0e3
.loc_02116734:
	ldm      r6!, {r0, r1, r2, r3}    ; 02116734 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 02116738 0f00a5e8
	subs     r4, r4, #1               ; 0211673C 014054e2
	bne      .loc_02116734            ; 02116740 fbffff1a
	ldm      ip, {r0, r1, r2, r3}     ; 02116744 0f009ce8
	bl       Sub_020B6F9C             ; 02116748 1382feeb
	bl       Sub_020B6F64             ; 0211674C 0482feeb
	ldr      r0, [pc, #0x220]         ; 02116750 20029fe5
	add      sp, sp, #0x130           ; 02116754 13de8de2
	str      r0, [r7, #0x1c]          ; 02116758 1c0087e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0211675C f880bde8
.loc_02116760:
	bl       Sub_020B7084             ; 02116760 4782feeb
	cmp      r0, #0                   ; 02116764 000050e3
	addeq    sp, sp, #0x130           ; 02116768 13de8d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 0211676C f880bd08
	bl       GetPlayerNamePtr         ; 02116770 c85cfeeb
	mov      r1, r0                   ; 02116774 0010a0e1
	add      r0, r7, #0x30            ; 02116778 300087e2
	mov      r2, #0x10                ; 0211677C 1020a0e3
	bl       Strlen_0201AF04          ; 02116780 df11fceb
	cmp      r0, #0                   ; 02116784 000050e3
	streq    r5, [r7, #0x1c]          ; 02116788 1c508705
	movne    r0, #0xfa0               ; 0211678C fa0ea013
	add      sp, sp, #0x130           ; 02116790 13de8de2
	strne    r0, [r7, #0x1c]          ; 02116794 1c008715
	pop      {r3, r4, r5, r6, r7, pc} ; 02116798 f880bde8
.loc_0211679C:
	bl       Sub_02111110             ; 0211679C 5beaffeb
	; ptr 0x02146064
	ldr      r0, [pc, #0x1d4]         ; 021167A0 d4019fe5
	bl       Sub_02111140             ; 021167A4 65eaffeb
	mov      r0, #0x2e                ; 021167A8 2e00a0e3
	bl       #0x226ae7c               ; 021167AC b25105eb
	str      r0, [sp]                 ; 021167B0 00008de5
	mov      r0, r6                   ; 021167B4 0600a0e1
	ldr      r3, [pc, #0x1c0]         ; 021167B8 c0319fe5
	mov      r1, #2                   ; 021167BC 0210a0e3
	mov      r2, r0                   ; 021167C0 0020a0e1
	bl       Sub_021111B0             ; 021167C4 79eaffeb
	add      r0, r5, #0x64            ; 021167C8 640085e2
	add      sp, sp, #0x130           ; 021167CC 13de8de2
	str      r0, [r7, #0x1c]          ; 021167D0 1c0087e5
	pop      {r3, r4, r5, r6, r7, pc} ; 021167D4 f880bde8
.loc_021167D8:
	bl       Sub_02111304             ; 021167D8 c9eaffeb
	cmp      r0, #0                   ; 021167DC 000050e3
	lslne    r0, r5, #1               ; 021167E0 8500a011
	add      sp, sp, #0x130           ; 021167E4 13de8de2
	strne    r0, [r7, #0x1c]          ; 021167E8 1c008715
	pop      {r3, r4, r5, r6, r7, pc} ; 021167EC f880bde8
.loc_021167F0:
	mov      r0, r6                   ; 021167F0 0600a0e1
	add      r1, r7, #0x30            ; 021167F4 301087e2
	bl       MsgNameSlotSet           ; 021167F8 4f3afeeb
	mov      r0, #0x2d                ; 021167FC 2d00a0e3
	bl       #0x226ae7c               ; 02116800 9d5105eb
	ldr      r1, [r7, #0x4c]          ; 02116804 4c1097e5
	mov      r2, #0x3c                ; 02116808 3c20a0e3
	bl       MsgExpandEscapes         ; 0211680C 4b38feeb
	ldr      r5, [r7, #0x4c]          ; 02116810 4c5097e5
	mov      r0, #0x2f                ; 02116814 2f00a0e3
	bl       #0x226ae7c               ; 02116818 975105eb
	str      r0, [sp, #0x60]          ; 0211681C 60008de5
	mov      r0, #0x30                ; 02116820 3000a0e3
	bl       #0x226ae7c               ; 02116824 945105eb
	str      r0, [sp, #0x64]          ; 02116828 64008de5
	mov      r0, #2                   ; 0211682C 0200a0e3
	str      r0, [sp, #0xe8]          ; 02116830 e8008de5
	sub      r0, r0, #3               ; 02116834 030040e2
	str      r0, [sp, #0xec]          ; 02116838 ec008de5
	mov      r0, #0xa                 ; 0211683C 0a00a0e3
	strb     r0, [sp, #0xf0]          ; 02116840 f000cde5
	mov      r0, #0xb                 ; 02116844 0b00a0e3
	strb     r0, [sp, #0xf1]          ; 02116848 f100cde5
	mov      r0, #0xc                 ; 0211684C 0c00a0e3
	strb     r0, [sp, #0xf2]          ; 02116850 f200cde5
	mov      r0, #1                   ; 02116854 0100a0e3
	str      r0, [sp, #0xf8]          ; 02116858 f8008de5
	str      r0, [sp, #0xfc]          ; 0211685C fc008de5
	orr      r0, r0, #0x10000         ; 02116860 010880e3
	str      r0, [sp, #0x10c]         ; 02116864 0c018de5
	add      r0, r7, #0x28            ; 02116868 280087e2
	str      r0, [sp, #0x108]         ; 0211686C 08018de5
	mov      r1, r5                   ; 02116870 0510a0e1
	add      r0, sp, #0xe4            ; 02116874 e4008de2
	add      r2, sp, #0x60            ; 02116878 60208de2
	str      r6, [sp, #0xe4]          ; 0211687C e4608de5
	str      r6, [sp, #0xf4]          ; 02116880 f4608de5
	str      r6, [sp, #0x110]         ; 02116884 10618de5
	bl       MsgWindowOpen            ; 02116888 8c09feeb
	add      sp, sp, #0x130           ; 0211688C 13de8de2
	str      r4, [r7, #0x1c]          ; 02116890 1c4087e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02116894 f880bde8
.loc_02116898:
	bl       MsgWindowIsClosed        ; 02116898 b210feeb
	cmp      r0, #0                   ; 0211689C 000050e3
	addeq    sp, sp, #0x130           ; 021168A0 13de8d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 021168A4 f880bd08
	ldr      r0, [r7, #0x28]          ; 021168A8 280097e5
	cmp      r0, #1                   ; 021168AC 010050e3
	moveq    r0, #0x7d0               ; 021168B0 7d0ea003
	addeq    sp, sp, #0x130           ; 021168B4 13de8d02
	streq    r0, [r7, #0x1c]          ; 021168B8 1c008705
	popeq    {r3, r4, r5, r6, r7, pc} ; 021168BC f880bd08
	add      r0, r7, #0x30            ; 021168C0 300087e2
	bl       Sub_020ADA28             ; 021168C4 575cfeeb
	mov      r0, r6                   ; 021168C8 0600a0e1
	mov      r1, #0x20                ; 021168CC 2010a0e3
	str      r1, [sp]                 ; 021168D0 00108de5
	str      r1, [sp, #4]             ; 021168D4 04108de5
	mov      r2, r0                   ; 021168D8 0020a0e1
	mov      r3, r0                   ; 021168DC 0030a0e1
	mov      r1, #1                   ; 021168E0 0110a0e3
	str      r0, [sp, #8]             ; 021168E4 08008de5
	bl       GfxDrawClipped           ; 021168E8 019bfdeb
	add      r0, r4, #0x384           ; 021168EC e10f84e2
	add      sp, sp, #0x130           ; 021168F0 13de8de2
	str      r0, [r7, #0x1c]          ; 021168F4 1c0087e5
	pop      {r3, r4, r5, r6, r7, pc} ; 021168F8 f880bde8
.loc_021168FC:
	mov      r2, r6                   ; 021168FC 0620a0e1
	mov      r6, #1                   ; 02116900 0160a0e3
	mov      r5, #3                   ; 02116904 0350a0e3
	mov      r3, #6                   ; 02116908 0630a0e3
	add      r1, sp, #0x68            ; 0211690C 68108de2
	add      r0, r7, #0x2c            ; 02116910 2c0087e2
	str      r2, [sp, #0x68]          ; 02116914 68208de5
	str      r6, [sp, #0x6c]          ; 02116918 6c608de5
	strb     r5, [sp, #0x70]          ; 0211691C 7050cde5
	strb     r3, [sp, #0x71]          ; 02116920 7130cde5
	strb     r2, [sp, #0x72]          ; 02116924 7220cde5
	strb     r2, [sp, #0x73]          ; 02116928 7320cde5
	bl       SaveScreenStart          ; 0211692C e7e8ffeb
	add      r0, r4, #0x3e8           ; 02116930 fa0f84e2
	add      sp, sp, #0x130           ; 02116934 13de8de2
	str      r0, [r7, #0x1c]          ; 02116938 1c0087e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0211693C f880bde8
.loc_02116940:
	ldr      r0, [r7, #0x2c]          ; 02116940 2c0097e5
	add      sp, sp, #0x130           ; 02116944 13de8de2
	cmp      r0, #0                   ; 02116948 000050e3
	lslne    r0, r5, #1               ; 0211694C 8500a011
	strne    r0, [r7, #0x1c]          ; 02116950 1c008715
	pop      {r3, r4, r5, r6, r7, pc} ; 02116954 f880bde8
.loc_02116958:
	bl       Sub_021169D0             ; 02116958 1c0000eb
	mov      r0, r7                   ; 0211695C 0700a0e1
	bl       TaskDelete               ; 02116960 ec89fdeb
	add      sp, sp, #0x130           ; 02116964 13de8de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02116968 f880bde8
	.word    0x00000BB8          ; 0211696C
	.word    0x0000044C          ; 02116970
	.word    0x00001004          ; 02116974
	.word    0x00000834          ; 02116978
	.word    0x02146064          ; 0211697C
	.word    0x00000401          ; 02116980


Sub_02116984::
; General logic (not yet identified)
; arm at 0x02116984, 0x18 bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02116984 08402de9
	bl       TaskGetCurrent           ; 02116988 ec89fdeb
	ldr      r0, [r0, #0x20]          ; 0211698C 200090e5
	mov      r1, #1                   ; 02116990 0110a0e3
	str      r1, [r0]                 ; 02116994 001080e5
	pop      {r3, pc}                 ; 02116998 0880bde8


Sub_0211699C::
; General logic (not yet identified)
; arm at 0x0211699C, 0x34 bytes
; calls: HeapAlloc, AllocCountInc
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0211699C 38402de9
	ldr      r1, [pc, #0x24]          ; 021169A0 24109fe5
	mov      r5, r0                   ; 021169A4 0050a0e1
	ldr      r0, [r1]                 ; 021169A8 000091e5
	mov      r1, #0x78                ; 021169AC 7810a0e3
	mov      r2, #4                   ; 021169B0 0420a0e3
	bl       HeapAlloc                ; 021169B4 4447fceb
	movs     r4, r0                   ; 021169B8 0040b0e1
	beq      .loc_021169C4            ; 021169BC 0000000a
	bl       AllocCountInc            ; 021169C0 d48dfdeb
.loc_021169C4:
	str      r4, [r5, #0x4c]          ; 021169C4 4c4085e5
	pop      {r3, r4, r5, pc}         ; 021169C8 3880bde8
	.word    0x02173614          ; 021169CC


Sub_021169D0::
; General logic (not yet identified)
; arm at 0x021169D0, 0x2C bytes
; calls: AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 021169D0 10402de9
	ldr      r4, [r0, #0x4c]          ; 021169D4 4c4090e5
	cmp      r4, #0                   ; 021169D8 000054e3
	beq      .loc_021169E4            ; 021169DC 0000000a
	bl       AllocCountDec            ; 021169E0 d28dfdeb
.loc_021169E4:
	ldr      r0, [pc, #0xc]           ; 021169E4 0c009fe5
	mov      r1, r4                   ; 021169E8 0410a0e1
	ldr      r0, [r0]                 ; 021169EC 000090e5
	bl       HeapFree                 ; 021169F0 4147fceb
	pop      {r4, pc}                 ; 021169F4 1080bde8
	.word    0x02173614          ; 021169F8


Strlen_021169FC::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x021169FC, 0x48 bytes, class: strlen
; called from 1 known site(s)
	.arm
	cmp      r0, #0                   ; 021169FC 000050e3
	mvneq    r0, #0                   ; 02116A00 0000e003
	bxeq     lr                       ; 02116A04 1eff2f01
	; ptr 0x0214606C
	ldr      r2, [pc, #0x30]          ; 02116A08 30209fe5
	mov      r3, #0                   ; 02116A0C 0030a0e3
.loc_02116A10:
	lsl      r1, r3, #1               ; 02116A10 8310a0e1
	ldrh     r1, [r2, r1]             ; 02116A14 b11092e1
	cmp      r0, r1                   ; 02116A18 010050e1
	moveq    r0, r3                   ; 02116A1C 0300a001
	bxeq     lr                       ; 02116A20 1eff2f01
	add      r1, r3, #1               ; 02116A24 011083e2
	lsl      r1, r1, #0x18            ; 02116A28 011ca0e1
	asr      r3, r1, #0x18            ; 02116A2C 413ca0e1
	cmp      r3, #0xa                 ; 02116A30 0a0053e3
	blt      .loc_02116A10            ; 02116A34 f5ffffba
	mvn      r0, #0                   ; 02116A38 0000e0e3
	bx       lr                       ; 02116A3C 1eff2fe1
	.word    0x0214606C          ; 02116A40


Sub_02116A44::
; Uses multiply instructions
; Contains a loop
; arm at 0x02116A44, 0x90 bytes
; calls: Strlen_021169FC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 02116A44 f0402de9
	sub      sp, sp, #0xc             ; 02116A48 0cd04de2
	mov      r7, r0                   ; 02116A4C 0070a0e1
	mov      r6, #0                   ; 02116A50 0060a0e3
	add      r5, sp, #0               ; 02116A54 00508de2
	mvn      r4, #0                   ; 02116A58 0040e0e3
.loc_02116A5C:
	lsl      r0, r6, #1               ; 02116A5C 8600a0e1
	ldrh     r0, [r7, r0]             ; 02116A60 b00097e1
	bl       Strlen_021169FC          ; 02116A64 e4ffffeb
	strb     r0, [r5, r6]             ; 02116A68 0600c5e7
	ldrsb    r0, [r5, r6]             ; 02116A6C d60095e1
	cmp      r0, r4                   ; 02116A70 040050e1
	moveq    r0, #0                   ; 02116A74 0000a003
	addeq    sp, sp, #0xc             ; 02116A78 0cd08d02
	moveq    r1, r0                   ; 02116A7C 0010a001
	popeq    {r4, r5, r6, r7, pc}     ; 02116A80 f080bd08
	add      r6, r6, #1               ; 02116A84 016086e2
	cmp      r6, #0xc                 ; 02116A88 0c0056e3
	blt      .loc_02116A5C            ; 02116A8C f2ffffba
	mov      r0, #0                   ; 02116A90 0000a0e3
	mov      r1, r0                   ; 02116A94 0010a0e1
	mov      r6, r0                   ; 02116A98 0060a0e1
	add      r5, sp, #0               ; 02116A9C 00508de2
	mov      r3, r0                   ; 02116AA0 0030a0e1
	mov      r2, #0xa                 ; 02116AA4 0a20a0e3
.loc_02116AA8:
	umull    ip, r4, r0, r2           ; 02116AA8 90c284e0
	mla      r4, r0, r3, r4           ; 02116AAC 904324e0
	ldrsb    lr, [r5, r6]             ; 02116AB0 d6e095e1
	mla      r4, r1, r2, r4           ; 02116AB4 914224e0
	adds     r0, lr, ip               ; 02116AB8 0c009ee0
	add      r6, r6, #1               ; 02116ABC 016086e2
	adc      r1, r4, lr, asr #31      ; 02116AC0 ce1fa4e0
	cmp      r6, #0xc                 ; 02116AC4 0c0056e3
	blt      .loc_02116AA8            ; 02116AC8 f6ffffba
	add      sp, sp, #0xc             ; 02116ACC 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 02116AD0 f080bde8


Sub_02116AD4::
; General logic (not yet identified)
; arm at 0x02116AD4, 0x24 bytes
; calls: ObjDestroy
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02116AD4 38402de9
	mov      r5, r0                   ; 02116AD8 0050a0e1
	ldr      r0, [r5]                 ; 02116ADC 000095e5
	mvn      r4, #0                   ; 02116AE0 0040e0e3
	cmp      r0, r4                   ; 02116AE4 040050e1
	popeq    {r3, r4, r5, pc}         ; 02116AE8 3880bd08
	bl       ObjDestroy               ; 02116AEC acb8fdeb
	str      r4, [r5]                 ; 02116AF0 004085e5
	pop      {r3, r4, r5, pc}         ; 02116AF4 3880bde8


Sub_02116AF8::
; General logic (not yet identified)
; arm at 0x02116AF8, 0x54 bytes
; calls: Sub_02116AD4, ObjCreate
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02116AF8 38402de9
	sub      sp, sp, #0x28            ; 02116AFC 28d04de2
	mov      r5, r0                   ; 02116B00 0050a0e1
	mov      r4, r1                   ; 02116B04 0140a0e1
	bl       Sub_02116AD4             ; 02116B08 f1ffffeb
	mov      r2, #0                   ; 02116B0C 0020a0e3
	mov      r1, #0x61                ; 02116B10 6110a0e3
	str      r1, [sp, #4]             ; 02116B14 04108de5
	add      ip, sp, #4               ; 02116B18 04c08de2
	mov      r0, r4                   ; 02116B1C 0400a0e1
	mov      r3, r2                   ; 02116B20 0230a0e1
	str      r2, [sp, #8]             ; 02116B24 08208de5
	str      r2, [sp, #0xc]           ; 02116B28 0c208de5
	strb     r2, [sp, #0x1c]          ; 02116B2C 1c20cde5
	strb     r2, [sp, #0x1d]          ; 02116B30 1d20cde5
	mov      r1, #1                   ; 02116B34 0110a0e3
	str      ip, [sp]                 ; 02116B38 00c08de5
	bl       ObjCreate                ; 02116B3C 9ab7fdeb
	str      r0, [r5]                 ; 02116B40 000085e5
	add      sp, sp, #0x28            ; 02116B44 28d08de2
	pop      {r3, r4, r5, pc}         ; 02116B48 3880bde8


CacheMpu_02116B4C::
; General logic (not yet identified)
; arm at 0x02116B4C, 0x54 bytes, class: cache_mpu
; calls: CacheMpu_02079040, Sub_020AD398, Sub_02116AF8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02116B4C 70402de9
	mov      r6, r0                   ; 02116B50 0060a0e1
	; func pointer
	ldr      r0, [pc, #0x3c]          ; 02116B54 3c009fe5
	; func pointer
	ldr      r1, [pc, #0x3c]          ; 02116B58 3c109fe5
	mov      r2, #0x200               ; 02116B5C 022ca0e3
	bl       CacheMpu_02079040        ; 02116B60 3689fdeb
	mov      r5, r0                   ; 02116B64 0050a0e1
	str      r6, [r5, #0x20]          ; 02116B68 206085e5
	mov      r4, #0                   ; 02116B6C 0040a0e3
	str      r4, [r5, #0x1c]          ; 02116B70 1c4085e5
	str      r4, [r6]                 ; 02116B74 004086e5
	bl       Sub_020AD398             ; 02116B78 065afeeb
	str      r0, [r5, #0x24]          ; 02116B7C 240085e5
	sub      r2, r4, #1               ; 02116B80 012044e2
	add      r0, r5, #0x5c            ; 02116B84 5c0085e2
	mov      r1, #0xae                ; 02116B88 ae10a0e3
	str      r2, [r5, #0x5c]          ; 02116B8C 5c2085e5
	bl       Sub_02116AF8             ; 02116B90 d8ffffeb
	pop      {r4, r5, r6, pc}         ; 02116B94 7080bde8
	; func pointer -> Sub_02116BA0
	.word    0x02116BA0          ; 02116B98
	; func pointer -> Sub_021170C8
	.word    0x021170C8          ; 02116B9C


Sub_02116BA0::
; Contains a loop
; arm at 0x02116BA0, 0x528 bytes
; calls: TaskGetCurrent, Thunk_021170E8, MiCpuFill8, Sub_020E9B74, Sub_020AF3FC, PasswordScreenStart, PasswordScreenIsClosed, Thunk_020AF494 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02116BA0 f0412de9
	sub      sp, sp, #0xb8            ; 02116BA4 b8d04de2
	mov      r7, #1                   ; 02116BA8 0170a0e3
	mov      r6, #0                   ; 02116BAC 0060a0e3
	bl       TaskGetCurrent           ; 02116BB0 6289fdeb
	mov      r4, r0                   ; 02116BB4 0040a0e1
	ldr      r1, [r4, #0x1c]          ; 02116BB8 1c1094e5
	ldr      r5, [pc, #0x4ec]         ; 02116BBC ec549fe5
	cmp      r1, r5                   ; 02116BC0 050051e1
	bgt      .loc_02116C48            ; 02116BC4 1f0000ca
	bge      .loc_02116F84            ; 02116BC8 ed0000aa
	ldr      r2, [pc, #0x4e0]         ; 02116BCC e0249fe5
	cmp      r1, r2                   ; 02116BD0 020051e1
	bgt      .loc_02116C18            ; 02116BD4 0f0000ca
	bge      .loc_02116D6C            ; 02116BD8 630000aa
	cmp      r1, #0                   ; 02116BDC 000051e3
	bgt      .loc_02116C08            ; 02116BE0 080000ca
	adds     r2, r1, #5               ; 02116BE4 052091e2
	addpl    pc, pc, r2, lsl #2       ; 02116BE8 02f18f50
	b        .loc_021170A8            ; 02116BEC 2d0100ea
.loc_02116BF0:
	b        .loc_021170A8            ; 02116BF0 2c0100ea
.loc_02116BF4:
	b        .loc_021170A8            ; 02116BF4 2b0100ea
.loc_02116BF8:
	b        .loc_021170A8            ; 02116BF8 2a0100ea
.loc_02116BFC:
	b        .loc_021170A8            ; 02116BFC 290100ea
.loc_02116C00:
	b        .loc_021170A8            ; 02116C00 280100ea
.loc_02116C04:
	b        .loc_02116CC4            ; 02116C04 2e0000ea
.loc_02116C08:
	cmp      r1, #0x3e8               ; 02116C08 fa0f51e3
	beq      .loc_02116CE8            ; 02116C0C 3500000a
	add      sp, sp, #0xb8            ; 02116C10 b8d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02116C14 f081bde8
.loc_02116C18:
	cmp      r1, #0x7d0               ; 02116C18 7d0e51e3
	bgt      .loc_02116C34            ; 02116C1C 040000ca
	bge      .loc_02116EA0            ; 02116C20 9e0000aa
	cmp      r1, #0x4b0               ; 02116C24 4b0e51e3
	beq      .loc_02116E70            ; 02116C28 9000000a
	add      sp, sp, #0xb8            ; 02116C2C b8d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02116C30 f081bde8
.loc_02116C34:
	add      r0, r2, #0x3e8           ; 02116C34 fa0f82e2
	cmp      r1, r0                   ; 02116C38 000051e1
	beq      .loc_02116F54            ; 02116C3C c400000a
	add      sp, sp, #0xb8            ; 02116C40 b8d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02116C44 f081bde8
.loc_02116C48:
	ldr      r6, [pc, #0x468]         ; 02116C48 68649fe5
	cmp      r1, r6                   ; 02116C4C 060051e1
	bgt      .loc_02116C84            ; 02116C50 0b0000ca
	bge      .loc_02117030            ; 02116C54 f50000aa
	sub      r0, r6, #0x3e8           ; 02116C58 fa0f46e2
	cmp      r1, r0                   ; 02116C5C 000051e1
	bgt      .loc_02116C70            ; 02116C60 020000ca
	bge      .loc_02116FB8            ; 02116C64 d30000aa
	add      sp, sp, #0xb8            ; 02116C68 b8d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02116C6C f081bde8
.loc_02116C70:
	sub      r0, r6, #0x64            ; 02116C70 640046e2
	cmp      r1, r0                   ; 02116C74 000051e1
	beq      .loc_02116FD0            ; 02116C78 d400000a
	add      sp, sp, #0xb8            ; 02116C7C b8d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02116C80 f081bde8
.loc_02116C84:
	add      r2, r6, #0x3e8           ; 02116C84 fa2f86e2
	cmp      r1, r2                   ; 02116C88 020051e1
	bgt      .loc_02116CB0            ; 02116C8C 070000ca
	mov      r0, r2                   ; 02116C90 0200a0e1
	cmp      r1, r0                   ; 02116C94 000051e1
	bge      .loc_02117084            ; 02116C98 f90000aa
	add      r0, r6, #0x384           ; 02116C9C e10f86e2
	cmp      r1, r0                   ; 02116CA0 000051e1
	beq      .loc_02117048            ; 02116CA4 e700000a
	add      sp, sp, #0xb8            ; 02116CA8 b8d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02116CAC f081bde8
.loc_02116CB0:
	add      r2, r5, #0xfa0           ; 02116CB0 fa2e85e2
	cmp      r1, r2                   ; 02116CB4 020051e1
	beq      .loc_0211709C            ; 02116CB8 f700000a
	add      sp, sp, #0xb8            ; 02116CBC b8d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02116CC0 f081bde8
.loc_02116CC4:
	bl       Thunk_021170E8           ; 02116CC4 070100eb
	add      r0, r4, #0x30            ; 02116CC8 300084e2
	mov      r1, r6                   ; 02116CCC 0610a0e1
	mov      r2, #0x1c                ; 02116CD0 1c20a0e3
	bl       MiCpuFill8               ; 02116CD4 abc4fbeb
	mov      r0, #0x3e8               ; 02116CD8 fa0fa0e3
	add      sp, sp, #0xb8            ; 02116CDC b8d08de2
	str      r0, [r4, #0x1c]          ; 02116CE0 1c0084e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02116CE4 f081bde8
.loc_02116CE8:
	mov      r5, #0x1c                ; 02116CE8 1c50a0e3
	mov      r6, #7                   ; 02116CEC 0760a0e3
	mov      r0, #0                   ; 02116CF0 0000a0e3
	mov      r8, #2                   ; 02116CF4 0280a0e3
	add      r2, sp, #0x4c            ; 02116CF8 4c208de2
	mov      r3, r5                   ; 02116CFC 0530a0e1
	add      r1, r4, #0x30            ; 02116D00 301084e2
	str      r0, [sp, #0x38]          ; 02116D04 38008de5
	str      r8, [sp, #0x3c]          ; 02116D08 3c808de5
	str      r7, [sp, #0x40]          ; 02116D0C 40708de5
	str      r6, [sp, #0x44]          ; 02116D10 44608de5
	str      r6, [sp, #0x48]          ; 02116D14 48608de5
	bl       Sub_020E9B74             ; 02116D18 954bffeb
	add      r0, r4, #0x30            ; 02116D1C 300084e2
	sub      r8, sp, #0x10            ; 02116D20 10804de2
	add      r7, sp, #0x38            ; 02116D24 38708de2
	str      r0, [sp, #0x68]          ; 02116D28 68008de5
	ldm      r7!, {r0, r1, r2, r3}    ; 02116D2C 0f00b7e8
	mov      r6, r8                   ; 02116D30 0860a0e1
	stm      r6!, {r0, r1, r2, r3}    ; 02116D34 0f00a6e8
	ldm      r7!, {r0, r1, r2, r3}    ; 02116D38 0f00b7e8
	stm      r6!, {r0, r1, r2, r3}    ; 02116D3C 0f00a6e8
	ldm      r7!, {r0, r1, r2, r3}    ; 02116D40 0f00b7e8
	stm      r6!, {r0, r1, r2, r3}    ; 02116D44 0f00a6e8
	ldr      r0, [r7]                 ; 02116D48 000097e5
	str      r0, [r6]                 ; 02116D4C 000086e5
	ldm      r8, {r0, r1, r2, r3}     ; 02116D50 0f0098e8
	bl       Sub_020AF3FC             ; 02116D54 a861feeb
	bl       PasswordScreenStart      ; 02116D58 9961feeb
	add      r0, r5, #0x430           ; 02116D5C 430e85e2
	add      sp, sp, #0xb8            ; 02116D60 b8d08de2
	str      r0, [r4, #0x1c]          ; 02116D64 1c0084e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02116D68 f081bde8
.loc_02116D6C:
	bl       PasswordScreenIsClosed   ; 02116D6C c161feeb
	cmp      r0, #0                   ; 02116D70 000050e3
	addeq    sp, sp, #0xb8            ; 02116D74 b8d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 02116D78 f081bd08
	bl       Thunk_020AF494           ; 02116D7C c461feeb
	mov      r5, #0x18                ; 02116D80 1850a0e3
	mov      r2, r5                   ; 02116D84 0520a0e1
	add      r1, r4, #0x30            ; 02116D88 301084e2
	bl       Memcpy_02007EA8          ; 02116D8C 45c4fbeb
	ldrh     r0, [r4, #0x30]          ; 02116D90 b003d4e1
	cmp      r0, #0                   ; 02116D94 000050e3
	addeq    r0, r5, #0x1b40          ; 02116D98 6d0d8502
	addeq    sp, sp, #0xb8            ; 02116D9C b8d08d02
	streq    r0, [r4, #0x1c]          ; 02116DA0 1c008405
	popeq    {r4, r5, r6, r7, r8, pc} ; 02116DA4 f081bd08
	add      r0, r4, #0x30            ; 02116DA8 300084e2
	bl       Sub_02116A44             ; 02116DAC 24ffffeb
	mov      r8, r0                   ; 02116DB0 0080a0e1
	str      r8, [r4, #0x4c]          ; 02116DB4 4c8084e5
	str      r1, [r4, #0x50]          ; 02116DB8 501084e5
	str      r6, [r4, #0x54]          ; 02116DBC 546084e5
	mov      r2, r1                   ; 02116DC0 0120a0e1
	ldr      r0, [r4, #0x24]          ; 02116DC4 240094e5
	mov      r1, r8                   ; 02116DC8 0810a0e1
	sub      r5, r6, #1               ; 02116DCC 015046e2
	bl       #0x2266308               ; 02116DD0 4c3d05eb
	add      r0, r0, #5               ; 02116DD4 050080e2
	cmp      r0, #5                   ; 02116DD8 050050e3
	addls    pc, pc, r0, lsl #2       ; 02116DDC 00f18f90
	b        .loc_02116E20            ; 02116DE0 0e0000ea
.loc_02116DE4:
	b        .loc_02116E1C            ; 02116DE4 0c0000ea
.loc_02116DE8:
	b        .loc_02116E18            ; 02116DE8 0a0000ea
.loc_02116DEC:
	b        .loc_02116E0C            ; 02116DEC 060000ea
.loc_02116DF0:
	b        .loc_02116E04            ; 02116DF0 030000ea
.loc_02116DF4:
	b        .loc_02116DFC            ; 02116DF4 000000ea
.loc_02116DF8:
	b        .loc_02116E20            ; 02116DF8 080000ea
.loc_02116DFC:
	mov      r5, #0x45                ; 02116DFC 4550a0e3
	b        .loc_02116E20            ; 02116E00 060000ea
.loc_02116E04:
	mov      r5, #0x48                ; 02116E04 4850a0e3
	b        .loc_02116E20            ; 02116E08 040000ea
.loc_02116E0C:
	str      r7, [r4, #0x54]          ; 02116E0C 547084e5
	mov      r5, #0x44                ; 02116E10 4450a0e3
	b        .loc_02116E20            ; 02116E14 010000ea
.loc_02116E18:
	b        .loc_02116E0C            ; 02116E18 fbffffea
.loc_02116E1C:
	mov      r5, #0x43                ; 02116E1C 4350a0e3
.loc_02116E20:
	cmp      r5, #0                   ; 02116E20 000055e3
	ldrlt    r0, [pc, #0x284]         ; 02116E24 84029fb5
	addlt    sp, sp, #0xb8            ; 02116E28 b8d08db2
	strlt    r0, [r4, #0x1c]          ; 02116E2C 1c0084b5
	poplt    {r4, r5, r6, r7, r8, pc} ; 02116E30 f081bdb8
	bl       Sub_02111110             ; 02116E34 b5e8ffeb
	; ptr 0x02146068
	ldr      r0, [pc, #0x27c]         ; 02116E38 7c029fe5
	bl       Sub_02111140             ; 02116E3C bfe8ffeb
	mov      r0, r5                   ; 02116E40 0500a0e1
	bl       #0x226ae7c               ; 02116E44 0c5005eb
	str      r0, [sp]                 ; 02116E48 00008de5
	mov      r0, #0                   ; 02116E4C 0000a0e3
	ldr      r3, [pc, #0x268]         ; 02116E50 68329fe5
	mov      r1, #2                   ; 02116E54 0210a0e3
	mov      r2, r0                   ; 02116E58 0020a0e1
	bl       Sub_021111B0             ; 02116E5C d3e8ffeb
	mov      r0, #0x4b0               ; 02116E60 4b0ea0e3
	add      sp, sp, #0xb8            ; 02116E64 b8d08de2
	str      r0, [r4, #0x1c]          ; 02116E68 1c0084e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02116E6C f081bde8
.loc_02116E70:
	bl       Sub_02111304             ; 02116E70 23e9ffeb
	cmp      r0, #0                   ; 02116E74 000050e3
	addeq    sp, sp, #0xb8            ; 02116E78 b8d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 02116E7C f081bd08
	ldr      r0, [r4, #0x54]          ; 02116E80 540094e5
	add      sp, sp, #0xb8            ; 02116E84 b8d08de2
	cmp      r0, #0                   ; 02116E88 000050e3
	movne    r0, #0x7d0               ; 02116E8C 7d0ea013
	strne    r0, [r4, #0x1c]          ; 02116E90 1c008415
	addeq    r0, r5, #0xfa0           ; 02116E94 fa0e8502
	streq    r0, [r4, #0x1c]          ; 02116E98 1c008405
	pop      {r4, r5, r6, r7, r8, pc} ; 02116E9C f081bde8
.loc_02116EA0:
	mov      r0, #0x20                ; 02116EA0 2000a0e3
	str      r0, [sp]                 ; 02116EA4 00008de5
	str      r0, [sp, #4]             ; 02116EA8 04008de5
	mov      r0, r6                   ; 02116EAC 0600a0e1
	mov      r1, r6                   ; 02116EB0 0610a0e1
	mov      r2, r6                   ; 02116EB4 0620a0e1
	mov      r3, r6                   ; 02116EB8 0630a0e1
	str      r6, [sp, #8]             ; 02116EBC 08608de5
	bl       GfxDrawClipped           ; 02116EC0 8b99fdeb
	mov      r0, #0x49                ; 02116EC4 4900a0e3
	bl       #0x226ae7c               ; 02116EC8 eb4f05eb
	mov      r8, r0                   ; 02116ECC 0080a0e1
	mov      r0, #0x4a                ; 02116ED0 4a00a0e3
	bl       #0x226ae7c               ; 02116ED4 e84f05eb
	mov      r5, #0x4b                ; 02116ED8 4b50a0e3
	str      r0, [sp, #0x24]          ; 02116EDC 24008de5
	mov      r0, r5                   ; 02116EE0 0500a0e1
	bl       #0x226ae7c               ; 02116EE4 e44f05eb
	sub      r1, r5, #0x4c            ; 02116EE8 4c1045e2
	str      r0, [sp, #0x28]          ; 02116EEC 28008de5
	orr      r0, r7, #0x10000         ; 02116EF0 010887e3
	str      r0, [sp, #0x94]          ; 02116EF4 94008de5
	mov      r0, #0xa                 ; 02116EF8 0a00a0e3
	strb     r0, [sp, #0x78]          ; 02116EFC 7800cde5
	mov      r0, #0xb                 ; 02116F00 0b00a0e3
	strb     r0, [sp, #0x79]          ; 02116F04 7900cde5
	add      r0, r4, #0x28            ; 02116F08 280084e2
	str      r1, [sp, #0x74]          ; 02116F0C 74108de5
	mov      r5, #0xc                 ; 02116F10 0c50a0e3
	str      r0, [sp, #0x90]          ; 02116F14 90008de5
	mov      r1, r8                   ; 02116F18 0810a0e1
	add      r0, sp, #0x6c            ; 02116F1C 6c008de2
	add      r2, sp, #0x24            ; 02116F20 24208de2
	str      r6, [sp, #0x6c]          ; 02116F24 6c608de5
	str      r6, [sp, #0x70]          ; 02116F28 70608de5
	str      r6, [sp, #0x7c]          ; 02116F2C 7c608de5
	str      r6, [sp, #0x98]          ; 02116F30 98608de5
	str      r7, [sp, #0x80]          ; 02116F34 80708de5
	str      r7, [sp, #0x84]          ; 02116F38 84708de5
	strb     r5, [sp, #0x7a]          ; 02116F3C 7a50cde5
	bl       MsgWindowOpen            ; 02116F40 de07feeb
	rsb      r0, r5, #0x840           ; 02116F44 210d65e2
	add      sp, sp, #0xb8            ; 02116F48 b8d08de2
	str      r0, [r4, #0x1c]          ; 02116F4C 1c0084e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02116F50 f081bde8
.loc_02116F54:
	bl       MsgWindowIsClosed        ; 02116F54 030ffeeb
	cmp      r0, #0                   ; 02116F58 000050e3
	addeq    sp, sp, #0xb8            ; 02116F5C b8d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 02116F60 f081bd08
	ldr      r0, [r4, #0x28]          ; 02116F64 280094e5
	add      sp, sp, #0xb8            ; 02116F68 b8d08de2
	cmp      r0, #1                   ; 02116F6C 010050e3
	moveq    r0, #0x3e8               ; 02116F70 fa0fa003
	streq    r0, [r4, #0x1c]          ; 02116F74 1c008405
	addne    r0, r5, #0xfa0           ; 02116F78 fa0e8512
	strne    r0, [r4, #0x1c]          ; 02116F7C 1c008415
	pop      {r4, r5, r6, r7, r8, pc} ; 02116F80 f081bde8
.loc_02116F84:
	ldr      r0, [r4, #0x24]          ; 02116F84 240094e5
	ldr      r1, [r4, #0x4c]          ; 02116F88 4c1094e5
	ldr      r2, [r4, #0x50]          ; 02116F8C 502094e5
	add      r3, r4, #0x30            ; 02116F90 303084e2
	bl       #0x2266560               ; 02116F94 713d05eb
	str      r0, [r4, #0x58]          ; 02116F98 580084e5
	cmp      r0, #0                   ; 02116F9C 000050e3
	addge    r0, r5, #0x7d0           ; 02116FA0 7d0e85a2
	strge    r0, [r4, #0x1c]          ; 02116FA4 1c0084a5
	movlt    r0, #0xfa0               ; 02116FA8 fa0ea0b3
	add      sp, sp, #0xb8            ; 02116FAC b8d08de2
	strlt    r0, [r4, #0x1c]          ; 02116FB0 1c0084b5
	pop      {r4, r5, r6, r7, r8, pc} ; 02116FB4 f081bde8
.loc_02116FB8:
	bl       Sub_02111304             ; 02116FB8 d1e8ffeb
	cmp      r0, #0                   ; 02116FBC 000050e3
	addne    r0, r5, #0xfa0           ; 02116FC0 fa0e8512
	add      sp, sp, #0xb8            ; 02116FC4 b8d08de2
	strne    r0, [r4, #0x1c]          ; 02116FC8 1c008415
	pop      {r4, r5, r6, r7, r8, pc} ; 02116FCC f081bde8
.loc_02116FD0:
	ldr      r0, [r4, #0x24]          ; 02116FD0 240094e5
	bl       #0x226629c               ; 02116FD4 b03c05eb
	cmp      r0, #0                   ; 02116FD8 000050e3
	addeq    r0, r5, #0xfa0           ; 02116FDC fa0e8502
	addeq    sp, sp, #0xb8            ; 02116FE0 b8d08d02
	streq    r0, [r4, #0x1c]          ; 02116FE4 1c008405
	popeq    {r4, r5, r6, r7, r8, pc} ; 02116FE8 f081bd08
	ldr      r0, [r4, #0x24]          ; 02116FEC 240094e5
	bl       #0x22662dc               ; 02116FF0 b93c05eb
	mov      r2, #0                   ; 02116FF4 0020a0e3
	mov      r0, #6                   ; 02116FF8 0600a0e3
	mov      r3, #3                   ; 02116FFC 0330a0e3
	strb     r0, [sp, #0x35]          ; 02117000 3500cde5
	add      r1, sp, #0x2c            ; 02117004 2c108de2
	add      r0, r4, #0x2c            ; 02117008 2c0084e2
	str      r2, [sp, #0x2c]          ; 0211700C 2c208de5
	str      r7, [sp, #0x30]          ; 02117010 30708de5
	strb     r3, [sp, #0x34]          ; 02117014 3430cde5
	strb     r2, [sp, #0x36]          ; 02117018 3620cde5
	strb     r2, [sp, #0x37]          ; 0211701C 3720cde5
	bl       SaveScreenStart          ; 02117020 2ae7ffeb
	add      sp, sp, #0xb8            ; 02117024 b8d08de2
	str      r6, [r4, #0x1c]          ; 02117028 1c6084e5
	pop      {r4, r5, r6, r7, r8, pc} ; 0211702C f081bde8
.loc_02117030:
	ldr      r0, [r4, #0x2c]          ; 02117030 2c0094e5
	add      sp, sp, #0xb8            ; 02117034 b8d08de2
	cmp      r0, #0                   ; 02117038 000050e3
	addne    r0, r6, #0x384           ; 0211703C e10f8612
	strne    r0, [r4, #0x1c]          ; 02117040 1c008415
	pop      {r4, r5, r6, r7, r8, pc} ; 02117044 f081bde8
.loc_02117048:
	bl       Sub_02111110             ; 02117048 30e8ffeb
	; ptr 0x02146068
	ldr      r0, [pc, #0x68]          ; 0211704C 68009fe5
	bl       Sub_02111140             ; 02117050 3ae8ffeb
	mov      r0, #0x47                ; 02117054 4700a0e3
	bl       #0x226ae7c               ; 02117058 874f05eb
	str      r0, [sp]                 ; 0211705C 00008de5
	mov      r0, #0                   ; 02117060 0000a0e3
	ldr      r3, [pc, #0x58]          ; 02117064 58309fe5
	mov      r1, #2                   ; 02117068 0210a0e3
	mov      r2, r0                   ; 0211706C 0020a0e1
	bl       Sub_021111B0             ; 02117070 4ee8ffeb
	add      r0, r6, #0x3e8           ; 02117074 fa0f86e2
	add      sp, sp, #0xb8            ; 02117078 b8d08de2
	str      r0, [r4, #0x1c]          ; 0211707C 1c0084e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02117080 f081bde8
.loc_02117084:
	bl       Sub_02111304             ; 02117084 9ee8ffeb
	cmp      r0, #0                   ; 02117088 000050e3
	addne    r0, r5, #0xfa0           ; 0211708C fa0e8512
	add      sp, sp, #0xb8            ; 02117090 b8d08de2
	strne    r0, [r4, #0x1c]          ; 02117094 1c008415
	pop      {r4, r5, r6, r7, r8, pc} ; 02117098 f081bde8
.loc_0211709C:
	bl       Thunk_021170EC           ; 0211709C 120000eb
	mov      r0, r4                   ; 021170A0 0400a0e1
	bl       TaskDelete               ; 021170A4 1b88fdeb
.loc_021170A8:
	add      sp, sp, #0xb8            ; 021170A8 b8d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 021170AC f081bde8
	.word    0x00000BB8          ; 021170B0
	.word    0x0000044C          ; 021170B4
	.word    0x000013EC          ; 021170B8
	.word    0x02146068          ; 021170BC
	.word    0x00000501          ; 021170C0
	.word    0x00000401          ; 021170C4


Sub_021170C8::
; General logic (not yet identified)
; arm at 0x021170C8, 0x20 bytes
; calls: TaskGetCurrent, Sub_02116AD4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 021170C8 08402de9
	bl       TaskGetCurrent           ; 021170CC 1b88fdeb
	ldr      r1, [r0, #0x20]          ; 021170D0 201090e5
	mov      r2, #1                   ; 021170D4 0120a0e3
	add      r0, r0, #0x5c            ; 021170D8 5c0080e2
	str      r2, [r1]                 ; 021170DC 002081e5
	bl       Sub_02116AD4             ; 021170E0 7bfeffeb
	pop      {r3, pc}                 ; 021170E4 0880bde8


Thunk_021170E8::
; Thunk/veneer: forwards control to another routine
; arm at 0x021170E8, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 021170E8 1eff2fe1


Thunk_021170EC::
; Thunk/veneer: forwards control to another routine
; arm at 0x021170EC, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 021170EC 1eff2fe1


Sub_021170F0::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x021170F0, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02146084
	ldr      r2, [pc, #8]             ; 021170F0 08209fe5
	mov      r1, #0xa                 ; 021170F4 0a10a0e3
	mla      r0, r1, r0, r2           ; 021170F8 912020e0
	bx       lr                       ; 021170FC 1eff2fe1
	.word    0x02146084          ; 02117100


WfcCheckStart::
; General logic (not yet identified)
; arm at 0x02117104, 0x64 bytes, class: cache_mpu
; calls: OverlayLoad, CacheMpu_020076A4, Sub_020AD398, TaskCreate
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02117104 38402de9
	mov      r5, r0                   ; 02117108 0050a0e1
	mov      r0, #3                   ; 0211710C 0300a0e3
	bl       OverlayLoad              ; 02117110 40cefdeb
	bl       #0x2266af4               ; 02117114 763e05eb
	mov      r4, r0                   ; 02117118 0040a0e1
	cmp      r4, #4                   ; 0211711C 040054e3
	bne      .loc_02117128            ; 02117120 0000001a
	bl       CacheMpu_020076A4        ; 02117124 5ec1fbeb
.loc_02117128:
	cmp      r4, #3                   ; 02117128 030054e3
	beq      .loc_02117144            ; 0211712C 0400000a
	bl       Sub_020AD398             ; 02117130 9858feeb
	bl       #0x22661e8               ; 02117134 2b3c05eb
	mov      r0, #1                   ; 02117138 0100a0e3
	str      r0, [r5]                 ; 0211713C 000085e5
	pop      {r3, r4, r5, pc}         ; 02117140 3880bde8
.loc_02117144:
	; func pointer
	ldr      r0, [pc, #0x18]          ; 02117144 18009fe5
	mov      r1, #0x200               ; 02117148 021ca0e3
	bl       TaskCreate               ; 0211714C b687fdeb
	mov      r1, #0                   ; 02117150 0010a0e3
	str      r1, [r0, #0x1c]          ; 02117154 1c1080e5
	str      r5, [r0, #0x20]          ; 02117158 205080e5
	str      r1, [r5]                 ; 0211715C 001085e5
	pop      {r3, r4, r5, pc}         ; 02117160 3880bde8
	; func pointer -> WfcCheckUpdate
	.word    0x02117168          ; 02117164


WfcCheckUpdate::
; General logic (not yet identified)
; arm at 0x02117168, 0x144 bytes
; calls: TaskGetCurrent, Sub_0207EC24, ScreenEffectStart, Sub_02111110, Sub_02111140, Sub_021111B0, Sub_02111304, Sub_020AD398 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02117168 f8402de9
	bl       TaskGetCurrent           ; 0211716C f387fdeb
	mov      r4, r0                   ; 02117170 0040a0e1
	ldr      r1, [r4, #0x1c]          ; 02117174 1c1094e5
	cmp      r1, #0x7d0               ; 02117178 7d0e51e3
	bgt      .loc_021171A0            ; 0211717C 070000ca
	bge      .loc_02117234            ; 02117180 2b0000aa
	cmp      r1, #0                   ; 02117184 000051e3
	bgt      .loc_02117194            ; 02117188 010000ca
	beq      .loc_021171C4            ; 0211718C 0c00000a
	pop      {r3, r4, r5, r6, r7, pc} ; 02117190 f880bde8
.loc_02117194:
	cmp      r1, #0x3e8               ; 02117194 fa0f51e3
	beq      .loc_021171FC            ; 02117198 1700000a
	pop      {r3, r4, r5, r6, r7, pc} ; 0211719C f880bde8
.loc_021171A0:
	ldr      r5, [pc, #0xf8]          ; 021171A0 f8509fe5
	cmp      r1, r5                   ; 021171A4 050051e1
	bgt      .loc_021171B4            ; 021171A8 010000ca
	beq      .loc_02117248            ; 021171AC 2500000a
	pop      {r3, r4, r5, r6, r7, pc} ; 021171B0 f880bde8
.loc_021171B4:
	add      r0, r5, #0x64            ; 021171B4 640085e2
	cmp      r1, r0                   ; 021171B8 000051e1
	beq      .loc_02117280            ; 021171BC 2f00000a
	pop      {r3, r4, r5, r6, r7, pc} ; 021171C0 f880bde8
.loc_021171C4:
	mov      r6, #3                   ; 021171C4 0360a0e3
	mov      r5, #0                   ; 021171C8 0050a0e3
	mov      r0, r6                   ; 021171CC 0600a0e1
	mov      r1, r5                   ; 021171D0 0510a0e1
	bl       Sub_0207EC24             ; 021171D4 929efdeb
	mov      r0, r6                   ; 021171D8 0600a0e1
	mov      r1, r5                   ; 021171DC 0510a0e1
	mov      r2, r5                   ; 021171E0 0520a0e1
	mov      r3, r5                   ; 021171E4 0530a0e1
	bl       ScreenEffectStart        ; 021171E8 7f89fdeb
	bl       #0x226adf8               ; 021171EC 014f05eb
	mov      r0, #0x3e8               ; 021171F0 fa0fa0e3
	str      r0, [r4, #0x1c]          ; 021171F4 1c0084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 021171F8 f880bde8
.loc_021171FC:
	bl       Sub_02111110             ; 021171FC c3e7ffeb
	; ptr 0x021460D4
	ldr      r0, [pc, #0x9c]          ; 02117200 9c009fe5
	bl       Sub_02111140             ; 02117204 cde7ffeb
	mov      r0, #0x69                ; 02117208 6900a0e3
	bl       #0x226ae7c               ; 0211720C 1a4f05eb
	str      r0, [sp]                 ; 02117210 00008de5
	mov      r0, #0                   ; 02117214 0000a0e3
	ldr      r3, [pc, #0x88]          ; 02117218 88309fe5
	mov      r1, r0                   ; 0211721C 0010a0e1
	mov      r2, r0                   ; 02117220 0020a0e1
	bl       Sub_021111B0             ; 02117224 e1e7ffeb
	mov      r0, #0x7d0               ; 02117228 7d0ea0e3
	str      r0, [r4, #0x1c]          ; 0211722C 1c0084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02117230 f880bde8
.loc_02117234:
	bl       Sub_02111304             ; 02117234 32e8ffeb
	cmp      r0, #0                   ; 02117238 000050e3
	ldrne    r0, [pc, #0x5c]          ; 0211723C 5c009f15
	strne    r0, [r4, #0x1c]          ; 02117240 1c008415
	pop      {r3, r4, r5, r6, r7, pc} ; 02117244 f880bde8
.loc_02117248:
	bl       #0x226ae44               ; 02117248 fd4e05eb
	mov      r6, #0                   ; 0211724C 0060a0e3
	mov      r7, #3                   ; 02117250 0370a0e3
	mov      r0, r7                   ; 02117254 0700a0e1
	mov      r2, r6                   ; 02117258 0620a0e1
	mov      r3, r6                   ; 0211725C 0630a0e1
	mov      r1, #1                   ; 02117260 0110a0e3
	bl       ScreenEffectStart        ; 02117264 6089fdeb
	mov      r0, r7                   ; 02117268 0700a0e1
	mov      r1, r6                   ; 0211726C 0610a0e1
	bl       Sub_0207EC24             ; 02117270 6b9efdeb
	add      r0, r5, #0x64            ; 02117274 640085e2
	str      r0, [r4, #0x1c]          ; 02117278 1c0084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0211727C f880bde8
.loc_02117280:
	bl       Sub_020AD398             ; 02117280 4458feeb
	bl       #0x22661e8               ; 02117284 d73b05eb
	ldr      r1, [r4, #0x20]          ; 02117288 201094e5
	mov      r2, #1                   ; 0211728C 0120a0e3
	mov      r0, r4                   ; 02117290 0400a0e1
	str      r2, [r1]                 ; 02117294 002081e5
	bl       TaskDelete               ; 02117298 9e87fdeb
	pop      {r3, r4, r5, r6, r7, pc} ; 0211729C f880bde8
	.word    0x00002328          ; 021172A0
	.word    0x021460D4          ; 021172A4
	.word    0x00000501          ; 021172A8


Sub_021172AC::
; General logic (not yet identified)
; arm at 0x021172AC, 0x4 bytes
; called from 0 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 021172AC 0f002de9


Display_021172B0::
; Contains a loop
; arm at 0x021172B0, 0xA4 bytes, class: display
; calls: TaskCreate, Display_02117370
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 021172B0 38402de9
	; func pointer
	ldr      r0, [pc, #0x88]          ; 021172B4 88009fe5
	mov      r1, #0x200               ; 021172B8 021ca0e3
	bl       TaskCreate               ; 021172BC 5a87fdeb
	; func pointer
	ldr      r2, [pc, #0x80]          ; 021172C0 80209fe5
	ldr      r1, [pc, #0x80]          ; 021172C4 80109fe5
	str      r2, [r0, #0x10]          ; 021172C8 102080e5
	ldr      r0, [r0, #0x14]          ; 021172CC 140090e5
	ldr      ip, [pc, #0x78]          ; 021172D0 78c09fe5
	mov      r5, #0                   ; 021172D4 0050a0e3
	str      r0, [r1]                 ; 021172D8 000081e5
	add      r4, sp, #0x10            ; 021172DC 10408de2
.loc_021172E0:
	add      r2, r4, r5, lsl #2       ; 021172E0 052184e0
	add      r0, r5, #1               ; 021172E4 010085e2
	ldr      lr, [r2]                 ; 021172E8 00e092e5
	add      r3, ip, r5, lsl #2       ; 021172EC 05318ce0
	lsl      r0, r0, #0x10            ; 021172F0 0008a0e1
	asr      r5, r0, #0x10            ; 021172F4 4058a0e1
	ldr      r1, [r2, #8]             ; 021172F8 081092e5
	str      lr, [r3, #0x1c]          ; 021172FC 1ce083e5
	str      r1, [r3, #0x24]          ; 02117300 241083e5
	ldr      r0, [r2, #0x10]          ; 02117304 100092e5
	ldr      r1, [r2, #0x18]          ; 02117308 181092e5
	str      r0, [r3, #0x2c]          ; 0211730C 2c0083e5
	ldr      r0, [r2, #0x20]          ; 02117310 200092e5
	str      r1, [r3, #0x34]          ; 02117314 341083e5
	str      r0, [r3, #0x3c]          ; 02117318 3c0083e5
	cmp      r5, #2                   ; 0211731C 020055e3
	blt      .loc_021172E0            ; 02117320 eeffffba
	ldr      r2, [sp, #0x38]          ; 02117324 38209de5
	ldr      r1, [pc, #0x20]          ; 02117328 20109fe5
	mov      r0, #0                   ; 0211732C 0000a0e3
	str      r2, [r1, #0x44]          ; 02117330 442081e5
	bl       Display_02117370         ; 02117334 0d0000eb
	pop      {r3, r4, r5, lr}         ; 02117338 3840bde8
	add      sp, sp, #0x10            ; 0211733C 10d08de2
	bx       lr                       ; 02117340 1eff2fe1
	; func pointer -> Display_0211755C
	.word    0x0211755C          ; 02117344
	; func pointer -> Display_02117598
	.word    0x02117598          ; 02117348
	.word    0x0223BBAC          ; 0211734C
	.word    0x0223BBB0          ; 02117350


Display_02117354::
; Leaf function (calls nothing)
; arm at 0x02117354, 0x1C bytes, class: display
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02117354 10009fe5
	ldr      r0, [r0]                 ; 02117358 000090e5
	cmp      r0, #0                   ; 0211735C 000050e3
	moveq    r0, #1                   ; 02117360 0100a003
	movne    r0, #0                   ; 02117364 0000a013
	bx       lr                       ; 02117368 1eff2fe1
	.word    0x0223BBAC          ; 0211736C


Display_02117370::
; Contains a loop
; arm at 0x02117370, 0x1EC bytes, class: display
; calls: ModeChange, Thunk_0207B418, Sub_020BAAD0, Sub_020BAA78
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02117370 f04f2de9
	sub      sp, sp, #0xcc            ; 02117374 ccd04de2
	ldr      r4, [pc, #0x1b0]         ; 02117378 b0419fe5
	mov      r5, #0                   ; 0211737C 0050a0e3
	strh     r5, [r4, #0x18]          ; 02117380 b851c4e1
	cmp      r0, #1                   ; 02117384 010050e3
	bne      .loc_021173AC            ; 02117388 0700001a
	mov      r0, #9                   ; 0211738C 0900a0e3
	bl       ModeChange               ; 02117390 ddb1fdeb
	mov      r0, r5                   ; 02117394 0500a0e1
	mov      r2, r5                   ; 02117398 0520a0e1
	mov      r1, #0xf                 ; 0211739C 0f10a0e3
	bl       Thunk_0207B418           ; 021173A0 1c90fdeb
	mov      r0, #1                   ; 021173A4 0100a0e3
	strh     r0, [r4, #0x18]          ; 021173A8 b801c4e1
.loc_021173AC:
	ldr      r5, [pc, #0x17c]         ; 021173AC 7c519fe5
	mov      r0, #0                   ; 021173B0 0000a0e3
	strh     r0, [r5, #8]             ; 021173B4 b800c5e1
	strh     r0, [r5, #0xa]           ; 021173B8 ba00c5e1
	sub      r1, r0, #2               ; 021173BC 021040e2
	str      r1, [r5]                 ; 021173C0 001085e5
	str      r1, [r5, #4]             ; 021173C4 041085e5
	sub      r2, r0, #1               ; 021173C8 012040e2
	strh     r2, [r5, #0xc]           ; 021173CC bc20c5e1
	strh     r2, [r5, #0xe]           ; 021173D0 be20c5e1
	ldr      r1, [pc, #0x158]         ; 021173D4 58119fe5
	ldr      r3, [pc, #0x158]         ; 021173D8 58319fe5
	strh     r1, [r5, #0x10]          ; 021173DC b011c5e1
	strh     r1, [r5, #0x12]          ; 021173E0 b211c5e1
	strh     r0, [r5, #0x14]          ; 021173E4 b401c5e1
	strh     r0, [r5, #0x16]          ; 021173E8 b601c5e1
	ldr      lr, [r5, #0x1c]          ; 021173EC 1ce095e5
	ldr      ip, [r5, #0x24]          ; 021173F0 24c095e5
	ldr      sl, [r5, #0x2c]          ; 021173F4 2ca095e5
	ldr      sb, [r5, #0x34]          ; 021173F8 349095e5
	ldr      r8, [r5, #0x3c]          ; 021173FC 3c8095e5
	ldr      r7, [r5, #0x44]          ; 02117400 447095e5
	ldr      r2, [pc, #0x130]         ; 02117404 30219fe5
	ldr      r1, [pc, #0x130]         ; 02117408 30119fe5
	ldr      fp, [pc, #0x130]         ; 0211740C 30b19fe5
	mov      r6, #0x6e                ; 02117410 6e60a0e3
	str      lr, [sp, #0x60]          ; 02117414 60e08de5
	str      r5, [sp, #0x7c]          ; 02117418 7c508de5
	sub      r4, sp, #0xc             ; 0211741C 0c404de2
	str      ip, [sp, #0x64]          ; 02117420 64c08de5
	add      lr, sp, #0x60            ; 02117424 60e08de2
	mov      ip, r4                   ; 02117428 04c0a0e1
	str      sl, [sp, #0x68]          ; 0211742C 68a08de5
	str      sb, [sp, #0x6c]          ; 02117430 6c908de5
	str      r8, [sp, #0x70]          ; 02117434 70808de5
	str      r7, [sp, #0x9c]          ; 02117438 9c708de5
	str      r6, [sp, #0x74]          ; 0211743C 74608de5
	strh     r0, [sp, #0x78]          ; 02117440 b807cde1
	strh     r0, [sp, #0x7a]          ; 02117444 ba07cde1
	str      r3, [sp, #0x80]          ; 02117448 80308de5
	str      r2, [sp, #0x84]          ; 0211744C 84208de5
	str      r1, [sp, #0x88]          ; 02117450 88108de5
	str      fp, [sp, #0x8c]          ; 02117454 8cb08de5
	mov      r5, #6                   ; 02117458 0650a0e3
.loc_0211745C:
	ldm      lr!, {r0, r1, r2, r3}    ; 0211745C 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 02117460 0f00ace8
	subs     r5, r5, #1               ; 02117464 015055e2
	bne      .loc_0211745C            ; 02117468 fbffff1a
	mov      r5, #0                   ; 0211746C 0050a0e3
	ldm      lr, {r0, r1, r2}         ; 02117470 07009ee8
	stm      ip, {r0, r1, r2}         ; 02117474 07008ce8
	mov      r0, r5                   ; 02117478 0500a0e1
	ldm      r4, {r1, r2, r3}         ; 0211747C 0e0094e8
	bl       Sub_020BAAD0             ; 02117480 928dfeeb
	ldr      r0, [pc, #0xa4]          ; 02117484 a4009fe5
	ldr      r4, [pc, #0xb8]          ; 02117488 b8409fe5
	ldr      r8, [r0, #0x28]          ; 0211748C 288090e5
	ldr      sb, [r0, #0x30]          ; 02117490 309090e5
	ldr      fp, [r0, #0x20]          ; 02117494 20b090e5
	ldr      r7, [r0, #0x38]          ; 02117498 387090e5
	ldr      r6, [r0, #0x40]          ; 0211749C 406090e5
	ldr      sl, [r0, #0x44]          ; 021174A0 44a090e5
	ldr      r3, [pc, #0xa0]          ; 021174A4 a0309fe5
	ldr      r2, [pc, #0xa0]          ; 021174A8 a0209fe5
	ldr      r1, [pc, #0xa0]          ; 021174AC a0109fe5
	ldr      r0, [pc, #0xa0]          ; 021174B0 a0009fe5
	str      r8, [sp, #0x64]          ; 021174B4 64808de5
	str      sb, [sp, #0x68]          ; 021174B8 68908de5
	mov      sb, #0x6f                ; 021174BC 6f90a0e3
	str      r7, [sp, #0x6c]          ; 021174C0 6c708de5
	str      r4, [sp, #0x7c]          ; 021174C4 7c408de5
	sub      r8, sp, #0xc             ; 021174C8 0c804de2
	str      r6, [sp, #0x70]          ; 021174CC 70608de5
	str      fp, [sp, #0x60]          ; 021174D0 60b08de5
	add      r7, sp, #0x60            ; 021174D4 60708de2
	mov      r6, r8                   ; 021174D8 0860a0e1
	str      sl, [sp, #0x9c]          ; 021174DC 9ca08de5
	str      sb, [sp, #0x74]          ; 021174E0 74908de5
	strh     r5, [sp, #0x78]          ; 021174E4 b857cde1
	strh     r5, [sp, #0x7a]          ; 021174E8 ba57cde1
	str      r3, [sp, #0x80]          ; 021174EC 80308de5
	str      r2, [sp, #0x84]          ; 021174F0 84208de5
	str      r1, [sp, #0x88]          ; 021174F4 88108de5
	str      r0, [sp, #0x8c]          ; 021174F8 8c008de5
	mov      r4, #6                   ; 021174FC 0640a0e3
.loc_02117500:
	ldm      r7!, {r0, r1, r2, r3}    ; 02117500 0f00b7e8
	stm      r6!, {r0, r1, r2, r3}    ; 02117504 0f00a6e8
	subs     r4, r4, #1               ; 02117508 014054e2
	bne      .loc_02117500            ; 0211750C fbffff1a
	ldm      r7, {r0, r1, r2}         ; 02117510 070097e8
	stm      r6, {r0, r1, r2}         ; 02117514 070086e8
	mov      r0, #1                   ; 02117518 0100a0e3
	ldm      r8, {r1, r2, r3}         ; 0211751C 0e0098e8
	bl       Sub_020BAAD0             ; 02117520 6a8dfeeb
	bl       Sub_020BAA78             ; 02117524 538dfeeb
	add      sp, sp, #0xcc            ; 02117528 ccd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0211752C f08fbde8
	.word    0x0223BBB0          ; 02117530
	.word    0x00000848          ; 02117534
	.word    0x0223BBC0          ; 02117538
	.word    0x0223BBB8          ; 0211753C
	.word    0x0223BBBC          ; 02117540
	.word    0x0223BBC4          ; 02117544
	.word    0x0223BBB4          ; 02117548
	.word    0x0223BBC2          ; 0211754C
	.word    0x0223BBBA          ; 02117550
	.word    0x0223BBBE          ; 02117554
	.word    0x0223BBC6          ; 02117558


Display_0211755C::
; General logic (not yet identified)
; arm at 0x0211755C, 0x3C bytes, class: display
; calls: Sub_020BAAB4, TaskFindById, TaskDelete, TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0211755C 08402de9
	bl       Sub_020BAAB4             ; 02117560 538dfeeb
	cmp      r0, #1                   ; 02117564 010050e3
	popne    {r3, pc}                 ; 02117568 0880bd18
	ldr      r0, [pc, #0x20]          ; 0211756C 20009fe5
	ldr      r0, [r0]                 ; 02117570 000090e5
	cmp      r0, #0                   ; 02117574 000050e3
	beq      .loc_02117588            ; 02117578 0200000a
	bl       TaskFindById             ; 0211757C f686fdeb
	bl       TaskDelete               ; 02117580 e486fdeb
	pop      {r3, pc}                 ; 02117584 0880bde8
.loc_02117588:
	bl       TaskGetCurrent           ; 02117588 ec86fdeb
	bl       TaskDelete               ; 0211758C e186fdeb
	pop      {r3, pc}                 ; 02117590 0880bde8
	.word    0x0223BBAC          ; 02117594


Display_02117598::
; General logic (not yet identified)
; arm at 0x02117598, 0x34 bytes, class: display
; calls: Thunk_0207B41C, Display_02083B54
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02117598 08402de9
	ldr      r0, [pc, #0x20]          ; 0211759C 20009fe5
	ldrsh    r0, [r0, #0x18]          ; 021175A0 f801d0e1
	cmp      r0, #1                   ; 021175A4 010050e3
	bne      .loc_021175B4            ; 021175A8 0100001a
	bl       Thunk_0207B41C           ; 021175AC 9a8ffdeb
	bl       Display_02083B54         ; 021175B0 67b1fdeb
.loc_021175B4:
	ldr      r0, [pc, #0xc]           ; 021175B4 0c009fe5
	mov      r1, #0                   ; 021175B8 0010a0e3
	str      r1, [r0]                 ; 021175BC 001080e5
	pop      {r3, pc}                 ; 021175C0 0880bde8
	.word    0x0223BBB0          ; 021175C4
	.word    0x0223BBAC          ; 021175C8

