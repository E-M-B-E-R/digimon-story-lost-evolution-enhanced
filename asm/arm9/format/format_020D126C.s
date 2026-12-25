; format/format_020D126C.s  0x020D126C-0x020D3048  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


Format_020D126C::
; General logic (not yet identified)
; arm at 0x020D126C, 0x74 bytes, class: format
; calls: ObjFlagsSet, Sub_020AC8E4, MsgGetStringBank7, Format_0210659C
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020D126C f0472de9
	sub      sp, sp, #8               ; 020D1270 08d04de2
	mov      r7, r0                   ; 020D1274 0070a0e1
	ldr      r0, [r7, #0x8c]          ; 020D1278 8c0097e5
	mov      r4, #2                   ; 020D127C 0240a0e3
	ldr      r0, [r0, #0x2c]          ; 020D1280 2c0090e5
	mov      r6, r1                   ; 020D1284 0160a0e1
	mov      r1, r4                   ; 020D1288 0410a0e1
	bl       ObjFlagsSet              ; 020D128C 7ccffeeb
	sub      r0, r4, #3               ; 020D1290 030044e2
	cmp      r6, r0                   ; 020D1294 000056e1
	addeq    sp, sp, #8               ; 020D1298 08d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020D129C f087bd08
	mov      r0, r6                   ; 020D12A0 0600a0e1
	bl       Sub_020AC8E4             ; 020D12A4 8e6dffeb
	mov      r5, r0                   ; 020D12A8 0050a0e1
	ldrsh    r0, [r5, #4]             ; 020D12AC f400d5e1
	bl       MsgGetStringBank7        ; 020D12B0 6fd400eb
	ldr      r2, [r7, #0x8c]          ; 020D12B4 8c2097e5
	mov      r4, r0                   ; 020D12B8 0040a0e1
	ldrsh    r1, [r5, #6]             ; 020D12BC f610d5e1
	ldr      r0, [r2, #0x18c]         ; 020D12C0 8c0192e5
	bl       Format_0210659C          ; 020D12C4 b4d400eb
	mov      r5, r0                   ; 020D12C8 0050a0e1
	cmp      r4, #0                   ; 020D12CC 000054e3
	cmpne    r5, #0                   ; 020D12D0 00005513
	addeq    sp, sp, #8               ; 020D12D4 08d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020D12D8 f087bd08
	mov      r8, #0                   ; 020D12DC 0080a0e3


Sub_020D12E0::
; General logic (not yet identified)
; arm at 0x020D12E0, 0x140 bytes
; calls: Sub_020892D0, Sub_020D12E0, Sub_0208927C, Sub_020892A4, Sub_020D1954, ObjDestroy, Thunk_020D5BC8, Thunk_020B805C ...
; called from 1 known site(s)
	.arm
	ldr      r0, [r7, #0x8c]          ; 020D12E0 8c0097e5
	ldr      r0, [r0, r8, lsl #2]     ; 020D12E4 080190e7
	bl       Sub_020892D0             ; 020D12E8 f8dffeeb
	add      r0, r8, #1               ; 020D12EC 010088e2
	lsl      r0, r0, #0x10            ; 020D12F0 0008a0e1
	asr      r8, r0, #0x10            ; 020D12F4 4088a0e1
	cmp      r8, #2                   ; 020D12F8 020058e3
	blt      Sub_020D12E0             ; 020D12FC f7ffffba
	ldr      r0, [r7, #0x8c]          ; 020D1300 8c0097e5
	mov      r8, #0                   ; 020D1304 0080a0e3
	ldr      sl, [r0]                 ; 020D1308 00a090e5
	mvn      sb, #0                   ; 020D130C 0090e0e3
	str      sb, [sp]                 ; 020D1310 00908de5
	mov      r0, sl                   ; 020D1314 0a00a0e1
	mov      r1, r8                   ; 020D1318 0810a0e1
	mov      r2, r8                   ; 020D131C 0820a0e1
	mov      r3, r8                   ; 020D1320 0830a0e1
	str      r4, [sp, #4]             ; 020D1324 04408de5
	bl       Sub_0208927C             ; 020D1328 d3dffeeb
	mov      r0, sl                   ; 020D132C 0a00a0e1
	bl       Sub_020892A4             ; 020D1330 dbdffeeb
	ldr      r0, [r7, #0x8c]          ; 020D1334 8c0097e5
	mov      r1, r8                   ; 020D1338 0810a0e1
	ldr      r4, [r0, #4]             ; 020D133C 044090e5
	mov      r2, r8                   ; 020D1340 0820a0e1
	str      sb, [sp]                 ; 020D1344 00908de5
	str      r5, [sp, #4]             ; 020D1348 04508de5
	mov      r3, r8                   ; 020D134C 0830a0e1
	mov      r0, r4                   ; 020D1350 0400a0e1
	bl       Sub_0208927C             ; 020D1354 c8dffeeb
	mov      r0, r4                   ; 020D1358 0400a0e1
	bl       Sub_020892A4             ; 020D135C d0dffeeb
	lsl      r0, r6, #0x10            ; 020D1360 0608a0e1
	asr      r0, r0, #0x10            ; 020D1364 4008a0e1
	bl       Sub_020D1954             ; 020D1368 790100eb
	cmp      r0, #0                   ; 020D136C 000050e3
	bne      .loc_020D13B4            ; 020D1370 0f00001a
	ldr      r0, [r7, #0x8c]          ; 020D1374 8c0097e5
	ldr      r0, [r0, #0x2c]          ; 020D1378 2c0090e5
	bl       ObjDestroy               ; 020D137C 88cefeeb
	mov      r0, #1                   ; 020D1380 0100a0e3
	bl       Thunk_020D5BC8           ; 020D1384 0f1200eb
	ldr      r1, [r7, #0x20]          ; 020D1388 201097e5
	ldr      r2, [r7, #0x2c]          ; 020D138C 2c2097e5
	lsl      r1, r1, #0x10            ; 020D1390 0118a0e1
	lsl      r2, r2, #0x10            ; 020D1394 0228a0e1
	asr      r1, r1, #0x10            ; 020D1398 4118a0e1
	asr      r2, r2, #0x10            ; 020D139C 4228a0e1
	bl       Thunk_020B805C           ; 020D13A0 2d9bffeb
	ldr      r1, [r7, #0x8c]          ; 020D13A4 8c1097e5
	add      sp, sp, #8               ; 020D13A8 08d08de2
	str      r0, [r1, #0x2c]          ; 020D13AC 2c0081e5
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020D13B0 f087bde8
.loc_020D13B4:
	mov      r0, #4                   ; 020D13B4 0400a0e3
	bl       Sub_020D5BD8             ; 020D13B8 061200eb
	mov      r5, r0                   ; 020D13BC 0050a0e1
	mov      r0, #5                   ; 020D13C0 0500a0e3
	bl       Sub_020D5BD8             ; 020D13C4 031200eb
	ldr      r1, [r7, #0x8c]          ; 020D13C8 8c1097e5
	mov      r4, r0                   ; 020D13CC 0040a0e1
	ldr      r0, [r1, #0x2c]          ; 020D13D0 2c0091e5
	bl       ObjDestroy               ; 020D13D4 72cefeeb
	mov      r0, #1                   ; 020D13D8 0100a0e3
	bl       Thunk_020D5BC8           ; 020D13DC f91100eb
	mov      r3, r5                   ; 020D13E0 0530a0e1
	ldr      r1, [r7, #0x20]          ; 020D13E4 201097e5
	ldr      r2, [r7, #0x2c]          ; 020D13E8 2c2097e5
	lsl      r1, r1, #0x10            ; 020D13EC 0118a0e1
	asr      r1, r1, #0x10            ; 020D13F0 4118a0e1
	lsl      r2, r2, #0x10            ; 020D13F4 0228a0e1
	asr      r2, r2, #0x10            ; 020D13F8 4228a0e1
	bl       Sub_020B806C             ; 020D13FC 1a9bffeb
	mov      r1, r4                   ; 020D1400 0410a0e1
	ldr      r2, [r7, #0x8c]          ; 020D1404 8c2097e5
	str      r0, [r2, #0x2c]          ; 020D1408 2c0082e5
	ldr      r0, [r7, #0x8c]          ; 020D140C 8c0097e5
	ldr      r0, [r0, #0x2c]          ; 020D1410 2c0090e5
	bl       Sub_02084F00             ; 020D1414 b9cefeeb
	add      sp, sp, #8               ; 020D1418 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020D141C f087bde8


Sub_020D1420::
; General logic (not yet identified)
; arm at 0x020D1420, 0x1FC bytes
; calls: Sub_020D5BB4, Sub_020C7E50, Sub_020D5BFC, Sub_020B802C, ResourceRefAcquire, Thunk_020D5BEC, Sub_020B8320, Sub_020892D0 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020D1420 f8402de9
	sub      sp, sp, #8               ; 020D1424 08d04de2
	mov      r6, #0                   ; 020D1428 0060a0e3
	mov      r7, r0                   ; 020D142C 0070a0e1
	mov      r0, r6                   ; 020D1430 0600a0e1
	bl       Sub_020D5BB4             ; 020D1434 de1100eb
	mov      r5, #1                   ; 020D1438 0150a0e3
	mov      r1, r0                   ; 020D143C 0010a0e1
	mov      r0, r7                   ; 020D1440 0700a0e1
	mov      r2, r5                   ; 020D1444 0520a0e1
	bl       Sub_020C7E50             ; 020D1448 80daffeb
	mov      r0, r5                   ; 020D144C 0500a0e1
	bl       Sub_020D5BFC             ; 020D1450 e91100eb
	sub      r4, r5, #2               ; 020D1454 024045e2
	str      r4, [sp]                 ; 020D1458 00408de5
	str      r4, [sp, #4]             ; 020D145C 04408de5
	ldr      r1, [r7, #0x20]          ; 020D1460 201097e5
	ldr      r2, [r7, #0x24]          ; 020D1464 242097e5
	lsl      r1, r1, #0x10            ; 020D1468 0118a0e1
	asr      r1, r1, #0x10            ; 020D146C 4118a0e1
	lsl      r2, r2, #0x10            ; 020D1470 0228a0e1
	asr      r2, r2, #0x10            ; 020D1474 4228a0e1
	ldr      r3, [r7, #0x28]          ; 020D1478 283097e5
	lsl      r3, r3, #0x10            ; 020D147C 0338a0e1
	asr      r3, r3, #0x10            ; 020D1480 4338a0e1
	bl       Sub_020B802C             ; 020D1484 e89affeb
	mov      r0, r6                   ; 020D1488 0600a0e1
	bl       ResourceRefAcquire       ; 020D148C 26defeeb
	mov      r0, #3                   ; 020D1490 0300a0e3
	bl       Thunk_020D5BEC           ; 020D1494 d41100eb
	mov      r1, r0                   ; 020D1498 0010a0e1
	ldr      r0, [r7, #0x28]          ; 020D149C 280097e5
	lsl      r0, r0, #0x10            ; 020D14A0 0008a0e1
	asr      r0, r0, #0x10            ; 020D14A4 4008a0e1
	str      r0, [sp]                 ; 020D14A8 00008de5
	ldr      r0, [r7, #0x8c]          ; 020D14AC 8c0097e5
	ldr      r2, [r7, #0x20]          ; 020D14B0 202097e5
	ldr      r0, [r0]                 ; 020D14B4 000090e5
	lsl      r2, r2, #0x10            ; 020D14B8 0228a0e1
	asr      r2, r2, #0x10            ; 020D14BC 4228a0e1
	ldr      r3, [r7, #0x24]          ; 020D14C0 243097e5
	sub      r3, r3, #1               ; 020D14C4 013043e2
	lsl      r3, r3, #0x10            ; 020D14C8 0338a0e1
	asr      r3, r3, #0x10            ; 020D14CC 4338a0e1
	bl       Sub_020B8320             ; 020D14D0 929bffeb
	ldr      r0, [r7, #0x8c]          ; 020D14D4 8c0097e5
	ldr      r0, [r0]                 ; 020D14D8 000090e5
	bl       Sub_020892D0             ; 020D14DC 7bdffeeb
	mov      r0, r7                   ; 020D14E0 0700a0e1
	mov      r1, r5                   ; 020D14E4 0510a0e1
	bl       UiMsgSlotLoad            ; 020D14E8 fbdaffeb
	mov      r2, r4                   ; 020D14EC 0420a0e1
	mov      r0, r7                   ; 020D14F0 0700a0e1
	mov      r1, #6                   ; 020D14F4 0610a0e3
	bl       Sub_020C7294             ; 020D14F8 65d7ffeb
	ldr      r2, [r7, #0x8c]          ; 020D14FC 8c2097e5
	mov      r1, r5                   ; 020D1500 0510a0e1
	add      r2, r2, #0x200           ; 020D1504 022c82e2
	strh     r0, [r2, #0x10]          ; 020D1508 b001c2e1
	mov      r0, r7                   ; 020D150C 0700a0e1
	mov      r2, #0x47                ; 020D1510 4720a0e3
	bl       UiMsgSlotGetString       ; 020D1514 0adbffeb
	ldr      r2, [r7, #0x8c]          ; 020D1518 8c2097e5
	mov      r1, #4                   ; 020D151C 0410a0e3
	add      r2, r2, #0x200           ; 020D1520 022c82e2
	ldrsh    r4, [r2, #0x10]          ; 020D1524 f041d2e1
	mov      r2, r6                   ; 020D1528 0620a0e1
	mov      r3, r6                   ; 020D152C 0630a0e1
	str      r4, [sp]                 ; 020D1530 00408de5
	str      r0, [sp, #4]             ; 020D1534 04008de5
	mov      r0, r7                   ; 020D1538 0700a0e1
	bl       Sub_020C67B0             ; 020D153C 9bd4ffeb
	ldr      r0, [r7, #0x8c]          ; 020D1540 8c0097e5
	add      r0, r0, #0x200           ; 020D1544 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D1548 f001d0e1
	cmp      r0, #0                   ; 020D154C 000050e3
	bne      .loc_020D155C            ; 020D1550 0100001a
	mov      r0, r5                   ; 020D1554 0500a0e1
	b        .loc_020D1560            ; 020D1558 000000ea
.loc_020D155C:
	mov      r0, r6                   ; 020D155C 0600a0e1
.loc_020D1560:
	bl       Thunk_020930A8           ; 020D1560 d006ffeb
	mov      r6, #0                   ; 020D1564 0060a0e3
	mov      r0, r7                   ; 020D1568 0700a0e1
	mov      r1, r6                   ; 020D156C 0610a0e1
	bl       UiObjSlotsResetOrFree    ; 020D1570 75d5ffeb
	mov      r5, #2                   ; 020D1574 0250a0e3
	mov      r0, r5                   ; 020D1578 0500a0e1
	bl       Thunk_020D5BC8           ; 020D157C 911100eb
	mov      r4, #1                   ; 020D1580 0140a0e3
	mov      r1, r0                   ; 020D1584 0010a0e1
	mov      r0, r7                   ; 020D1588 0700a0e1
	mov      r2, r4                   ; 020D158C 0420a0e1
	bl       Sub_020C6D20             ; 020D1590 e2d5ffeb
	mov      r0, r5                   ; 020D1594 0500a0e1
	bl       Sub_020D5BD8             ; 020D1598 8e1100eb
	mov      r2, r0                   ; 020D159C 0020a0e1
	mov      r0, r7                   ; 020D15A0 0700a0e1
	mov      r1, r4                   ; 020D15A4 0410a0e1
	bl       UiMsgSlotGetString       ; 020D15A8 e5daffeb
	sub      r4, r4, #2               ; 020D15AC 024044e2
	ldr      r2, [r7, #0x8c]          ; 020D15B0 8c2097e5
	mov      r1, r6                   ; 020D15B4 0610a0e1
	ldr      r5, [r2]                 ; 020D15B8 005092e5
	mov      r2, r6                   ; 020D15BC 0620a0e1
	str      r4, [sp]                 ; 020D15C0 00408de5
	str      r0, [sp, #4]             ; 020D15C4 04008de5
	mov      r0, r5                   ; 020D15C8 0500a0e1
	mov      r3, r6                   ; 020D15CC 0630a0e1
	bl       Sub_0208927C             ; 020D15D0 29dffeeb
	mov      r0, r5                   ; 020D15D4 0500a0e1
	bl       Sub_020892A4             ; 020D15D8 31dffeeb
	mov      r2, r6                   ; 020D15DC 0620a0e1
	mov      r3, r4                   ; 020D15E0 0430a0e1
	ldr      r0, [r7, #0x8c]          ; 020D15E4 8c0097e5
	mov      r1, #0xf                 ; 020D15E8 0f10a0e3
	add      r0, r0, #0x19c           ; 020D15EC 670f80e2
	bl       Sub_020B8A78             ; 020D15F0 209dffeb
	ldr      r1, [r7, #0x8c]          ; 020D15F4 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020D15F8 d40191e5
	orr      r0, r0, #1               ; 020D15FC 010080e3
	str      r0, [r1, #0x1d4]         ; 020D1600 d40181e5
	ldr      r1, [r7, #0x8c]          ; 020D1604 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020D1608 d40191e5
	orr      r0, r0, #2               ; 020D160C 020080e3
	str      r0, [r1, #0x1d4]         ; 020D1610 d40181e5
	add      sp, sp, #8               ; 020D1614 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020D1618 f880bde8


Sub_020D161C::
; General logic (not yet identified)
; arm at 0x020D161C, 0x1C bytes
; calls: TaskGetCurrent, KeyItemsListDraw, KeyItemsScreenUpdate
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020D161C 10402de9
	bl       TaskGetCurrent           ; 020D1620 c69efeeb
	mov      r4, r0                   ; 020D1624 0040a0e1
	bl       KeyItemsListDraw         ; 020D1628 4b0000eb
	mov      r0, r4                   ; 020D162C 0400a0e1
	bl       KeyItemsScreenUpdate     ; 020D1630 140000eb
	pop      {r4, pc}                 ; 020D1634 1080bde8


Sub_020D1638::
; General logic (not yet identified)
; arm at 0x020D1638, 0x50 bytes
; calls: TaskGetCurrent, Sub_020B8308, ResourceRefRelease, Thunk_02092F3C, UiObjSlotsResetOrFree, Sub_020C7EFC, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D1638 38402de9
	bl       TaskGetCurrent           ; 020D163C bf9efeeb
	mov      r5, r0                   ; 020D1640 0050a0e1
	ldr      r0, [r5, #0x8c]          ; 020D1644 8c0095e5
	ldr      r0, [r0]                 ; 020D1648 000090e5
	bl       Sub_020B8308             ; 020D164C 2d9bffeb
	mov      r0, #0                   ; 020D1650 0000a0e3
	bl       ResourceRefRelease       ; 020D1654 d2ddfeeb
	bl       Thunk_02092F3C           ; 020D1658 3706ffeb
	mov      r4, #1                   ; 020D165C 0140a0e3
	mov      r0, r5                   ; 020D1660 0500a0e1
	mov      r1, r4                   ; 020D1664 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020D1668 37d5ffeb
	mov      r0, r5                   ; 020D166C 0500a0e1
	mov      r1, r4                   ; 020D1670 0410a0e1
	bl       Sub_020C7EFC             ; 020D1674 20daffeb
	mov      r0, r5                   ; 020D1678 0500a0e1
	mov      r1, r4                   ; 020D167C 0410a0e1
	bl       UiMsgSlotFree            ; 020D1680 a9daffeb
	pop      {r3, r4, r5, pc}         ; 020D1684 3880bde8


KeyItemsScreenUpdate::
; Key Items screen per-frame handler: r6 = ctx, r7 = pressed keys; only B (bit
; 1, or touching Back) leaves the screen. The highlighted id is at
; [[ctx+0x8c]+0x218].
; arm at 0x020D1688, 0xD4 bytes
; calls: Thunk_0207A3C0, Thunk_020D5C10, Sub_020B8B0C, Sub_020C8314, Sub_0208C1D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020D1688 f8402de9
	mov      r6, r0                   ; 020D168C 0060a0e1
	ldr      r0, [r6, #0x8c]          ; 020D1690 8c0096e5
	mov      r4, #0                   ; 020D1694 0040a0e3
	ldr      r0, [r0, #0x1d4]         ; 020D1698 d40190e5
	tst      r0, #0x10000000          ; 020D169C 010210e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020D16A0 f880bd18
	bl       Thunk_0207A3C0           ; 020D16A4 45a3feeb
	mov      r7, r0                   ; 020D16A8 0070a0e1
	mov      r0, r4                   ; 020D16AC 0400a0e1
	bl       Thunk_020D5C10           ; 020D16B0 561100eb
	mov      r5, #1                   ; 020D16B4 0150a0e3
	mov      r1, r0                   ; 020D16B8 0010a0e1
	mov      r0, r4                   ; 020D16BC 0400a0e1
	mov      r2, r5                   ; 020D16C0 0520a0e1
	bl       Sub_020B8B0C             ; 020D16C4 109dffeb
	mov      r0, r4                   ; 020D16C8 0400a0e1
	bl       Thunk_020D5C10           ; 020D16CC 4f1100eb
	mov      r1, r0                   ; 020D16D0 0010a0e1
	mov      r0, r5                   ; 020D16D4 0500a0e1
	mov      r2, r5                   ; 020D16D8 0520a0e1
	bl       Sub_020B8B0C             ; 020D16DC 0a9dffeb
	tst      r7, #2                   ; 020D16E0 020017e3
	mov      r5, r0                   ; 020D16E4 0050a0e1
	bne      .loc_020D16F4            ; 020D16E8 0100001a
	cmp      r5, #0                   ; 020D16EC 000055e3
	bne      .loc_020D16F8            ; 020D16F0 0000001a
.loc_020D16F4:
	mov      r4, #1                   ; 020D16F4 0140a0e3
.loc_020D16F8:
	cmp      r4, #0                   ; 020D16F8 000054e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020D16FC f880bd08
	ldr      r1, [r6, #0x8c]          ; 020D1700 8c1096e5
	cmp      r4, #1                   ; 020D1704 010054e3
	ldr      r0, [r1, #0x1d4]         ; 020D1708 d40191e5
	orr      r0, r0, #2               ; 020D170C 020080e3
	str      r0, [r1, #0x1d4]         ; 020D1710 d40181e5
	popne    {r3, r4, r5, r6, r7, pc} ; 020D1714 f880bd18
	bl       Sub_020C8314             ; 020D1718 fddaffeb
	ldr      r0, [r6, #0x8c]          ; 020D171C 8c0096e5
	mov      r1, #0x17                ; 020D1720 1710a0e3
	str      r1, [r0, #0x1d8]         ; 020D1724 d81180e5
	ldr      r0, [r6, #0x8c]          ; 020D1728 8c0096e5
	add      r0, r0, #0x200           ; 020D172C 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D1730 f001d0e1
	cmp      r0, #0                   ; 020D1734 000050e3
	bne      .loc_020D1748            ; 020D1738 0200001a
	mov      r0, #2                   ; 020D173C 0200a0e3
	bl       Sub_0208C1D4             ; 020D1740 a3eafeeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020D1744 f880bde8
.loc_020D1748:
	cmp      r5, #0                   ; 020D1748 000055e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020D174C f880bd18
	mov      r0, #2                   ; 020D1750 0200a0e3
	bl       Sub_0208C1D4             ; 020D1754 9eeafeeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020D1758 f880bde8


KeyItemsListDraw::
; Uses multiply instructions
; Contains a loop
; arm at 0x020D175C, 0x120 bytes
; calls: Sub_020B8A98, Sub_0209310C, Sub_020936E4, Sub_020D187C, Sub_020AC8E4, MsgGetStringBank7, Sub_02093398, Sub_020D1954 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020D175C f84f2de9
	sub      sp, sp, #0x10            ; 020D1760 10d04de2
	mov      sl, r0                   ; 020D1764 00a0a0e1
	ldr      r1, [sl, #0x8c]          ; 020D1768 8c109ae5
	add      r0, r1, #0x200           ; 020D176C 020c81e2
	ldrsh    r0, [r0, #0x10]          ; 020D1770 f001d0e1
	cmp      r0, #0                   ; 020D1774 000050e3
	addle    sp, sp, #0x10            ; 020D1778 10d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D177C f88fbdd8
	add      r0, r1, #0x19c           ; 020D1780 670f81e2
	bl       Sub_020B8A98             ; 020D1784 c39cffeb
	ldr      r1, [sl, #0x8c]          ; 020D1788 8c109ae5
	add      r2, sp, #8               ; 020D178C 08208de2
	add      r0, r1, #0x100           ; 020D1790 010c81e2
	ldrsh    r0, [r0, #0xa2]          ; 020D1794 f20ad0e1
	cmp      r0, #1                   ; 020D1798 010050e3
	ldreq    r0, [r1, #0x1d4]         ; 020D179C d4019105
	orreq    r0, r0, #2               ; 020D17A0 02008003
	streq    r0, [r1, #0x1d4]         ; 020D17A4 d4018105
	add      r0, sp, #0xc             ; 020D17A8 0c008de2
	add      r1, sp, #0xa             ; 020D17AC 0a108de2
	bl       Sub_0209310C             ; 020D17B0 5506ffeb
	bl       Sub_020936E4             ; 020D17B4 ca07ffeb
	cmp      r0, #1                   ; 020D17B8 010050e3
	beq      .loc_020D17D0            ; 020D17BC 0300000a
	ldr      r0, [sl, #0x8c]          ; 020D17C0 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020D17C4 d40190e5
	tst      r0, #1                   ; 020D17C8 010010e3
	beq      .loc_020D18D0            ; 020D17CC 3f00000a
.loc_020D17D0:
	ldr      r2, [sl, #0x8c]          ; 020D17D0 8c209ae5
	ldrsh    r1, [sp, #0xc]           ; 020D17D4 fc10dde1
	add      r0, r2, #0x200           ; 020D17D8 020c82e2
	ldrsh    r0, [r0, #0x10]          ; 020D17DC f001d0e1
	ldr      sb, [r2, #0x1c4]         ; 020D17E0 c49192e5
	cmp      r1, #0                   ; 020D17E4 000051e3
	str      r0, [sp, #4]             ; 020D17E8 04008de5
	mov      r8, #0                   ; 020D17EC 0080a0e3
	ble      Sub_020D187C             ; 020D17F0 210000da
	mov      r4, #0x1c                ; 020D17F4 1c40a0e3
	mov      fp, #0x12                ; 020D17F8 12b0a0e3
	mov      r7, #0x20                ; 020D17FC 2070a0e3
	mov      r6, #0xb                 ; 020D1800 0b60a0e3
	mov      r5, r4                   ; 020D1804 0450a0e1
.loc_020D1808:
	ldrsh    r0, [sp, #0xa]           ; 020D1808 fa00dde1
	add      r0, r8, r0               ; 020D180C 000088e0
	mul      r1, r0, r4               ; 020D1810 900401e0
	ldrsh    r0, [sb, r1]             ; 020D1814 f10099e1
	bl       Sub_020AC8E4             ; 020D1818 316cffeb
	ldrsh    r0, [r0, #4]             ; 020D181C f400d0e1
	bl       MsgGetStringBank7        ; 020D1820 13d300eb
	mov      r1, #0                   ; 020D1824 0010a0e3
	str      r0, [sp]                 ; 020D1828 00008de5
	mov      r0, r8                   ; 020D182C 0800a0e1
	mov      r2, r7                   ; 020D1830 0720a0e1
	mov      r3, r1                   ; 020D1834 0130a0e1
	bl       Sub_02093398             ; 020D1838 d606ffeb
	ldrsh    r0, [sp, #0xa]           ; 020D183C fa00dde1
	add      r0, r8, r0               ; 020D1840 000088e0
	mul      r1, r0, r5               ; 020D1844 900501e0
	ldrsh    r0, [sb, r1]             ; 020D1848 f10099e1
	bl       Sub_020D1954             ; 020D184C 400000eb
	cmp      r0, #1                   ; 020D1850 010050e3
	mov      r1, r6                   ; 020D1854 0610a0e1
	moveq    r1, fp                   ; 020D1858 0b10a001
	mov      r0, r8                   ; 020D185C 0800a0e1
	bl       Thunk_0209320C           ; 020D1860 6906ffeb
	add      r0, r8, #1               ; 020D1864 010088e2
	lsl      r0, r0, #0x10            ; 020D1868 0008a0e1
	ldrsh    r1, [sp, #0xc]           ; 020D186C fc10dde1
	asr      r8, r0, #0x10            ; 020D1870 4088a0e1
	cmp      r1, r0, asr #16          ; 020D1874 400851e1
	bgt      .loc_020D1808            ; 020D1878 e2ffffca


Sub_020D187C::
; Uses multiply instructions
; arm at 0x020D187C, 0x90 bytes
; calls: Sub_02092F8C, Sub_020B8A78, Sub_020D190C
; called from 1 known site(s)
	.arm
	ldr      r0, [sp, #4]             ; 020D187C 04009de5
	bl       Sub_02092F8C             ; 020D1880 c105ffeb
	ldr      r3, [sl, #0x8c]          ; 020D1884 8c309ae5
	mov      r0, #0x1c                ; 020D1888 1c00a0e3
	ldr      r1, [r3, #0x1d4]         ; 020D188C d41193e5
	mov      r2, #0                   ; 020D1890 0020a0e3
	bic      r1, r1, #1               ; 020D1894 0110c1e3
	str      r1, [r3, #0x1d4]         ; 020D1898 d41183e5
	ldrsh    r5, [sp, #0xa]           ; 020D189C fa50dde1
	ldrsh    r4, [sp, #8]             ; 020D18A0 f840dde1
	ldr      r1, [sl, #0x8c]          ; 020D18A4 8c109ae5
	sub      r3, r2, #1               ; 020D18A8 013042e2
	add      r4, r5, r4               ; 020D18AC 044085e0
	mul      r0, r4, r0               ; 020D18B0 940000e0
	ldrsh    r4, [sb, r0]             ; 020D18B4 f04099e1
	add      r0, r1, #0x200           ; 020D18B8 020c81e2
	mov      r1, #0xf                 ; 020D18BC 0f10a0e3
	strh     r4, [r0, #0x18]          ; 020D18C0 b841c0e1
	ldr      r0, [sl, #0x8c]          ; 020D18C4 8c009ae5
	add      r0, r0, #0x19c           ; 020D18C8 670f80e2
	bl       Sub_020B8A78             ; 020D18CC 699cffeb
.loc_020D18D0:
	ldr      r1, [sl, #0x8c]          ; 020D18D0 8c109ae5
	ldr      r0, [r1, #0x1d4]         ; 020D18D4 d40191e5
	tst      r0, #2                   ; 020D18D8 020010e3
	addeq    sp, sp, #0x10            ; 020D18DC 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D18E0 f88fbd08
	add      r0, r1, #0x200           ; 020D18E4 020c81e2
	ldrsh    r1, [r0, #0x18]          ; 020D18E8 f811d0e1
	mov      r0, sl                   ; 020D18EC 0a00a0e1
	bl       Sub_020D190C             ; 020D18F0 050000eb
	ldr      r1, [sl, #0x8c]          ; 020D18F4 8c109ae5
	ldr      r0, [r1, #0x1d4]         ; 020D18F8 d40191e5
	bic      r0, r0, #2               ; 020D18FC 0200c0e3
	str      r0, [r1, #0x1d4]         ; 020D1900 d40181e5
	add      sp, sp, #0x10            ; 020D1904 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D1908 f88fbde8


Sub_020D190C::
; General logic (not yet identified)
; arm at 0x020D190C, 0x48 bytes
; calls: Sub_020BBA54
; called from 1 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 020D190C 00402de9
	sub      sp, sp, #0x14            ; 020D1910 14d04de2
	mov      r3, #2                   ; 020D1914 0230a0e3
	add      r2, sp, #4               ; 020D1918 04208de2
	sub      ip, sp, #0xc             ; 020D191C 0cc04de2
	mov      lr, r0                   ; 020D1920 00e0a0e1
	str      r3, [sp, #4]             ; 020D1924 04308de5
	strh     r1, [sp, #0xc]           ; 020D1928 bc10cde1
	ldm      r2, {r0, r1, r2, r3}     ; 020D192C 0f0092e8
	stm      ip, {r0, r1, r2, r3}     ; 020D1930 0f008ce8
	ldr      r0, [lr, #0x1c]          ; 020D1934 1c009ee5
	ldm      ip, {r1, r2, r3}         ; 020D1938 0e009ce8
	rsb      r0, r0, #1               ; 020D193C 010060e2
	lsl      r0, r0, #0x10            ; 020D1940 0008a0e1
	asr      r0, r0, #0x10            ; 020D1944 4008a0e1
	bl       Sub_020BBA54             ; 020D1948 41a8ffeb
	add      sp, sp, #0x14            ; 020D194C 14d08de2
	ldm      sp!, {pc}                ; 020D1950 0080bde8


Sub_020D1954::
; Leaf function (calls nothing)
; arm at 0x020D1954, 0x3C bytes
; called from 2 known site(s)
	.arm
	sub      r1, r0, #0x374           ; 020D1954 dd1f40e2
	cmp      r1, #7                   ; 020D1958 070051e3
	mov      r0, #0                   ; 020D195C 0000a0e3
	addls    pc, pc, r1, lsl #2       ; 020D1960 01f18f90
	bx       lr                       ; 020D1964 1eff2fe1
	.word    0xEA000006          ; 020D1968
	.word    0xEA000005          ; 020D196C
	.word    0xEA000004          ; 020D1970
	.word    0xEA000003          ; 020D1974
	.word    0xEA000002          ; 020D1978
	.word    0xEA000001          ; 020D197C
	.word    0xEA000000          ; 020D1980
	.word    0xEAFFFFFF          ; 020D1984
	.word    0xE3A00001          ; 020D1988
	.word    0xE12FFF1E          ; 020D198C


Sub_020D1990::
; General logic (not yet identified)
; arm at 0x020D1990, 0xD4 bytes
; calls: Sub_020D5C20, Sub_020C7E50, Sub_020D5C68, Sub_020B802C, ResourceRefAcquire
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020D1990 f0472de9
	sub      sp, sp, #8               ; 020D1994 08d04de2
	mov      r5, r0                   ; 020D1998 0050a0e1
	ldr      r0, [r5, #0x34]          ; 020D199C 340095e5
	ldr      r1, [r5, #0x8c]          ; 020D19A0 8c1095e5
	cmp      r0, #0x22                ; 020D19A4 220050e3
	cmpne    r0, #0x44                ; 020D19A8 44005013
	mov      r0, #0                   ; 020D19AC 0000a0e3
	str      r0, [r1, #0x1d4]         ; 020D19B0 d40181e5
	ldr      r1, [r5, #0x8c]          ; 020D19B4 8c1095e5
	mov      r6, #0                   ; 020D19B8 0060a0e3
	add      r1, r1, #0x200           ; 020D19BC 021c81e2
	strh     r0, [r1, #0x18]          ; 020D19C0 b801c1e1
	mov      r8, r6                   ; 020D19C4 0680a0e1
	ldr      r1, [r5, #0x34]          ; 020D19C8 341095e5
	moveq    r8, #1                   ; 020D19CC 0180a003
	cmp      r1, #0x44                ; 020D19D0 440051e3
	ldreq    r2, [r5, #0x8c]          ; 020D19D4 8c209505
	moveq    r0, #1                   ; 020D19D8 0100a003
	ldreq    r1, [r2, #0x1d4]         ; 020D19DC d4119205
	mov      sb, #1                   ; 020D19E0 0190a0e3
	orreq    r1, r1, #1               ; 020D19E4 01108103
	streq    r1, [r2, #0x1d4]         ; 020D19E8 d4118205
	bl       Sub_020D5C20             ; 020D19EC 8b1000eb
	mov      r4, #1                   ; 020D19F0 0140a0e3
	mov      r1, r0                   ; 020D19F4 0010a0e1
	mov      r0, r5                   ; 020D19F8 0500a0e1
	mov      r2, r4                   ; 020D19FC 0420a0e1
	bl       Sub_020C7E50             ; 020D1A00 12d9ffeb
	mov      r7, #0                   ; 020D1A04 0070a0e3
	mov      r0, r7                   ; 020D1A08 0700a0e1
	bl       Sub_020D5C68             ; 020D1A0C 951000eb
	sub      r1, r7, #1               ; 020D1A10 011047e2
	str      r1, [sp]                 ; 020D1A14 00108de5
	str      r1, [sp, #4]             ; 020D1A18 04108de5
	ldr      r1, [r5, #0x20]          ; 020D1A1C 201095e5
	ldr      r2, [r5, #0x24]          ; 020D1A20 242095e5
	ldr      r3, [r5, #0x28]          ; 020D1A24 283095e5
	lsl      r1, r1, #0x10            ; 020D1A28 0118a0e1
	lsl      r2, r2, #0x10            ; 020D1A2C 0228a0e1
	lsl      r3, r3, #0x10            ; 020D1A30 0338a0e1
	asr      r1, r1, #0x10            ; 020D1A34 4118a0e1
	asr      r2, r2, #0x10            ; 020D1A38 4228a0e1
	asr      r3, r3, #0x10            ; 020D1A3C 4338a0e1
	bl       Sub_020B802C             ; 020D1A40 7999ffeb
	mov      r0, r7                   ; 020D1A44 0700a0e1
	bl       ResourceRefAcquire       ; 020D1A48 b7dcfeeb
	mov      r0, #3                   ; 020D1A4C 0300a0e3
	bl       ResourceRefAcquire       ; 020D1A50 b5dcfeeb
	ldr      r0, [r5, #0x8c]          ; 020D1A54 8c0095e5
	ldr      r0, [r0, #0x1d4]         ; 020D1A58 d40190e5
	tst      r0, #1                   ; 020D1A5C 010010e3
	beq      Sub_020D1B1C             ; 020D1A60 2d00000a


Sub_020D1A64::
; General logic (not yet identified)
; arm at 0x020D1A64, 0xB8 bytes
; calls: Thunk_020D5C58, Sub_020B8320, Sub_020892D0, Sub_020D1A64
; called from 1 known site(s)
	.arm
	mov      r0, r4                   ; 020D1A64 0400a0e1
	bl       Thunk_020D5C58           ; 020D1A68 7a1000eb
	ldr      r2, [r5, #0x28]          ; 020D1A6C 282095e5
	mov      r1, r0                   ; 020D1A70 0010a0e1
	lsl      r0, r2, #0x10            ; 020D1A74 0208a0e1
	asr      r0, r0, #0x10            ; 020D1A78 4008a0e1
	str      r0, [sp]                 ; 020D1A7C 00008de5
	ldr      r0, [r5, #0x24]          ; 020D1A80 240095e5
	ldr      r7, [r5, #0x8c]          ; 020D1A84 8c7095e5
	ldr      r2, [r5, #0x20]          ; 020D1A88 202095e5
	sub      r0, r0, #1               ; 020D1A8C 010040e2
	lsl      r2, r2, #0x10            ; 020D1A90 0228a0e1
	lsl      r3, r0, #0x10            ; 020D1A94 0038a0e1
	ldr      r0, [r7, r4, lsl #2]     ; 020D1A98 040197e7
	asr      r2, r2, #0x10            ; 020D1A9C 4228a0e1
	asr      r3, r3, #0x10            ; 020D1AA0 4338a0e1
	bl       Sub_020B8320             ; 020D1AA4 1d9affeb
	ldr      r0, [r5, #0x8c]          ; 020D1AA8 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020D1AAC 040190e7
	bl       Sub_020892D0             ; 020D1AB0 06defeeb
	add      r0, r4, #1               ; 020D1AB4 010084e2
	lsl      r0, r0, #0x10            ; 020D1AB8 0008a0e1
	asr      r4, r0, #0x10            ; 020D1ABC 4048a0e1
	cmp      r4, #5                   ; 020D1AC0 050054e3
	blt      Sub_020D1A64             ; 020D1AC4 e6ffffba
	mov      r0, #5                   ; 020D1AC8 0500a0e3
	bl       Thunk_020D5C58           ; 020D1ACC 611000eb
	ldr      r2, [r5, #0x28]          ; 020D1AD0 282095e5
	mov      r1, r0                   ; 020D1AD4 0010a0e1
	lsl      r0, r2, #0x10            ; 020D1AD8 0208a0e1
	asr      r0, r0, #0x10            ; 020D1ADC 4008a0e1
	str      r0, [sp]                 ; 020D1AE0 00008de5
	ldr      r0, [r5, #0x24]          ; 020D1AE4 240095e5
	ldr      r4, [r5, #0x8c]          ; 020D1AE8 8c4095e5
	ldr      r2, [r5, #0x20]          ; 020D1AEC 202095e5
	sub      r0, r0, #1               ; 020D1AF0 010040e2
	lsl      r2, r2, #0x10            ; 020D1AF4 0228a0e1
	lsl      r3, r0, #0x10            ; 020D1AF8 0038a0e1
	ldr      r0, [r4]                 ; 020D1AFC 000094e5
	asr      r2, r2, #0x10            ; 020D1B00 4228a0e1
	asr      r3, r3, #0x10            ; 020D1B04 4338a0e1
	bl       Sub_020B8320             ; 020D1B08 049affeb
	ldr      r0, [r5, #0x8c]          ; 020D1B0C 8c0095e5
	ldr      r0, [r0]                 ; 020D1B10 000090e5
	bl       Sub_020892D0             ; 020D1B14 edddfeeb
	b        .loc_020D1B80            ; 020D1B18 180000ea


Sub_020D1B1C::
; General logic (not yet identified)
; arm at 0x020D1B1C, 0x114 bytes
; calls: Thunk_020D5C58, Sub_020B8320, Sub_020892D0, Sub_020D1B1C, Sub_020C83D8, MsgAllocSlot, MsgSetupPack4, UiObjSlotsResetOrFree ...
; called from 1 known site(s)
	.arm
	mov      r0, r7                   ; 020D1B1C 0700a0e1
	bl       Thunk_020D5C58           ; 020D1B20 4c1000eb
	ldr      r2, [r5, #0x28]          ; 020D1B24 282095e5
	mov      r1, r0                   ; 020D1B28 0010a0e1
	lsl      r0, r2, #0x10            ; 020D1B2C 0208a0e1
	asr      r0, r0, #0x10            ; 020D1B30 4008a0e1
	str      r0, [sp]                 ; 020D1B34 00008de5
	ldr      r0, [r5, #0x24]          ; 020D1B38 240095e5
	ldr      r4, [r5, #0x8c]          ; 020D1B3C 8c4095e5
	ldr      r2, [r5, #0x20]          ; 020D1B40 202095e5
	sub      r0, r0, #1               ; 020D1B44 010040e2
	lsl      r2, r2, #0x10            ; 020D1B48 0228a0e1
	lsl      r3, r0, #0x10            ; 020D1B4C 0038a0e1
	ldr      r0, [r4, r7, lsl #2]     ; 020D1B50 070194e7
	asr      r2, r2, #0x10            ; 020D1B54 4228a0e1
	asr      r3, r3, #0x10            ; 020D1B58 4338a0e1
	bl       Sub_020B8320             ; 020D1B5C ef99ffeb
	ldr      r0, [r5, #0x8c]          ; 020D1B60 8c0095e5
	ldr      r0, [r0, r7, lsl #2]     ; 020D1B64 070190e7
	bl       Sub_020892D0             ; 020D1B68 d8ddfeeb
	add      r0, r7, #1               ; 020D1B6C 010087e2
	lsl      r0, r0, #0x10            ; 020D1B70 0008a0e1
	asr      r7, r0, #0x10            ; 020D1B74 4078a0e1
	cmp      r7, #5                   ; 020D1B78 050057e3
	blt      Sub_020D1B1C             ; 020D1B7C e6ffffba
.loc_020D1B80:
	mov      r7, #3                   ; 020D1B80 0370a0e3
	mov      r0, r5                   ; 020D1B84 0500a0e1
	mov      r1, r7                   ; 020D1B88 0710a0e1
	mov      r2, #7                   ; 020D1B8C 0720a0e3
	bl       Sub_020C83D8             ; 020D1B90 10daffeb
	bl       MsgAllocSlot             ; 020D1B94 8b4fffeb
	ldr      r1, [r5, #0x8c]          ; 020D1B98 8c1095e5
	mov      r4, #0                   ; 020D1B9C 0040a0e3
	str      r0, [r1, #0x18c]         ; 020D1BA0 8c0181e5
	ldr      r0, [r5, #0x8c]          ; 020D1BA4 8c0095e5
	mov      r1, r4                   ; 020D1BA8 0410a0e1
	ldr      r0, [r0, #0x18c]         ; 020D1BAC 8c0190e5
	bl       MsgSetupPack4            ; 020D1BB0 67d200eb
	mov      r0, r5                   ; 020D1BB4 0500a0e1
	mov      r1, r4                   ; 020D1BB8 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020D1BBC e2d3ffeb
	mov      r0, r4                   ; 020D1BC0 0400a0e1
	bl       Thunk_020D5C34           ; 020D1BC4 1a1000eb
	mov      r1, r0                   ; 020D1BC8 0010a0e1
	mov      r2, r7                   ; 020D1BCC 0720a0e1
	mov      r0, r5                   ; 020D1BD0 0500a0e1
	bl       Sub_020C6D20             ; 020D1BD4 51d4ffeb
	mov      r0, r5                   ; 020D1BD8 0500a0e1
	mov      r1, sb                   ; 020D1BDC 0910a0e1
	bl       UiMsgSlotLoad            ; 020D1BE0 3dd9ffeb
	lsl      r0, r8, #1               ; 020D1BE4 8800a0e1
	bl       Sub_020D5C44             ; 020D1BE8 151000eb
	mov      r2, r0                   ; 020D1BEC 0020a0e1
	mov      r0, r5                   ; 020D1BF0 0500a0e1
	mov      r1, sb                   ; 020D1BF4 0910a0e1
	bl       UiMsgSlotGetString       ; 020D1BF8 51d9ffeb
	ldr      r1, [r5, #0x8c]          ; 020D1BFC 8c1095e5
	sub      r8, sb, #2               ; 020D1C00 028049e2
	ldr      r7, [r1, #8]             ; 020D1C04 087091e5
	mov      r1, r4                   ; 020D1C08 0410a0e1
	str      r8, [sp]                 ; 020D1C0C 00808de5
	str      r0, [sp, #4]             ; 020D1C10 04008de5
	mov      r0, r7                   ; 020D1C14 0700a0e1
	mov      r2, r4                   ; 020D1C18 0420a0e1
	mov      r3, r4                   ; 020D1C1C 0430a0e1
	bl       Sub_0208927C             ; 020D1C20 95ddfeeb
	mov      r0, r7                   ; 020D1C24 0700a0e1
	bl       Sub_020892A4             ; 020D1C28 9dddfeeb
	mov      r7, #0x16                ; 020D1C2C 1670a0e3


Sub_020D1C30::
; General logic (not yet identified)
; arm at 0x020D1C30, 0xF0 bytes
; calls: Sub_020D5C44, UiMsgSlotGetString, Sub_0208927C, Sub_020892A4, Sub_020D1C30, ObjDestroy, Thunk_020D5C34, Sub_020B806C ...
; called from 1 known site(s)
	.arm
	cmp      r4, #0                   ; 020D1C30 000054e3
	bne      .loc_020D1C50            ; 020D1C34 0500001a
	ldr      r0, [r5, #0x8c]          ; 020D1C38 8c0095e5
	ldr      r0, [r0, #0x1d4]         ; 020D1C3C d40190e5
	tst      r0, #1                   ; 020D1C40 010010e3
	beq      .loc_020D1C50            ; 020D1C44 0100000a
	mov      r0, r7                   ; 020D1C48 0700a0e1
	b        .loc_020D1C58            ; 020D1C4C 010000ea
.loc_020D1C50:
	add      r0, r4, #2               ; 020D1C50 020084e2
	lsl      r0, r0, #1               ; 020D1C54 8000a0e1
.loc_020D1C58:
	bl       Sub_020D5C44             ; 020D1C58 f90f00eb
	mov      r2, r0                   ; 020D1C5C 0020a0e1
	mov      r0, r5                   ; 020D1C60 0500a0e1
	mov      r1, sb                   ; 020D1C64 0910a0e1
	bl       UiMsgSlotGetString       ; 020D1C68 35d9ffeb
	ldr      r2, [r5, #0x8c]          ; 020D1C6C 8c2095e5
	mov      r1, r6                   ; 020D1C70 0610a0e1
	ldr      sl, [r2, #0xc]           ; 020D1C74 0ca092e5
	mov      r3, r6                   ; 020D1C78 0630a0e1
	str      r8, [sp]                 ; 020D1C7C 00808de5
	str      r0, [sp, #4]             ; 020D1C80 04008de5
	mov      r0, sl                   ; 020D1C84 0a00a0e1
	lsl      r2, r4, #4               ; 020D1C88 0422a0e1
	bl       Sub_0208927C             ; 020D1C8C 7addfeeb
	mov      r0, sl                   ; 020D1C90 0a00a0e1
	bl       Sub_020892A4             ; 020D1C94 82ddfeeb
	add      r0, r4, #1               ; 020D1C98 010084e2
	lsl      r0, r0, #0x10            ; 020D1C9C 0008a0e1
	asr      r4, r0, #0x10            ; 020D1CA0 4048a0e1
	cmp      r4, #2                   ; 020D1CA4 020054e3
	blt      Sub_020D1C30             ; 020D1CA8 e0ffffba
	ldr      r1, [r5, #0x8c]          ; 020D1CAC 8c1095e5
	ldr      r0, [r1, #0x1d4]         ; 020D1CB0 d40191e5
	tst      r0, #1                   ; 020D1CB4 010010e3
	beq      .loc_020D1D00            ; 020D1CB8 1000000a
	ldr      r0, [r1, #0x28]          ; 020D1CBC 280091e5
	bl       ObjDestroy               ; 020D1CC0 37ccfeeb
	mov      r0, #0x14                ; 020D1CC4 1400a0e3
	bl       Sub_020D5C44             ; 020D1CC8 dd0f00eb
	mov      r4, r0                   ; 020D1CCC 0040a0e1
	mov      r0, r6                   ; 020D1CD0 0600a0e1
	bl       Thunk_020D5C34           ; 020D1CD4 d60f00eb
	mov      r3, r4                   ; 020D1CD8 0430a0e1
	ldr      r1, [r5, #0x20]          ; 020D1CDC 201095e5
	ldr      r2, [r5, #0x2c]          ; 020D1CE0 2c2095e5
	lsl      r1, r1, #0x10            ; 020D1CE4 0118a0e1
	asr      r1, r1, #0x10            ; 020D1CE8 4118a0e1
	lsl      r2, r2, #0x10            ; 020D1CEC 0228a0e1
	asr      r2, r2, #0x10            ; 020D1CF0 4228a0e1
	bl       Sub_020B806C             ; 020D1CF4 dc98ffeb
	ldr      r1, [r5, #0x8c]          ; 020D1CF8 8c1095e5
	str      r0, [r1, #0x28]          ; 020D1CFC 280081e5
.loc_020D1D00:
	mov      r0, r5                   ; 020D1D00 0500a0e1
	mvn      r1, #0                   ; 020D1D04 0010e0e3
	bl       Sub_020D1DC8             ; 020D1D08 2e0000eb
	add      sp, sp, #8               ; 020D1D0C 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020D1D10 f087bde8
	.word    0xE59FC000          ; 020D1D14
	.word    0xE12FFF1C          ; 020D1D18
	; func pointer -> TaskGetCurrent
	.word    0x02079140          ; 020D1D1C


Sub_020D1D20::
; General logic (not yet identified)
; arm at 0x020D1D20, 0x10 bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020D1D20 70402de9
	bl       TaskGetCurrent           ; 020D1D24 059dfeeb
	mov      r4, r0                   ; 020D1D28 0040a0e1
	mov      r5, #0                   ; 020D1D2C 0050a0e3


Sub_020D1D30::
; General logic (not yet identified)
; arm at 0x020D1D30, 0x98 bytes
; calls: Sub_020B8308, Sub_020D1D30, ResourceRefRelease, MsgFreeSlot_021065F0, UiObjSlotsResetOrFree, Sub_020C7EFC, UiMsgSlotFree, Sub_0207FB50
; called from 1 known site(s)
	.arm
	ldr      r0, [r4, #0x8c]          ; 020D1D30 8c0094e5
	ldr      r0, [r0, r5, lsl #2]     ; 020D1D34 050190e7
	bl       Sub_020B8308             ; 020D1D38 7299ffeb
	add      r0, r5, #1               ; 020D1D3C 010085e2
	lsl      r0, r0, #0x10            ; 020D1D40 0008a0e1
	asr      r5, r0, #0x10            ; 020D1D44 4058a0e1
	cmp      r5, #5                   ; 020D1D48 050055e3
	blt      Sub_020D1D30             ; 020D1D4C f7ffffba
	mov      r6, #0                   ; 020D1D50 0060a0e3
	mov      r0, r6                   ; 020D1D54 0600a0e1
	bl       ResourceRefRelease       ; 020D1D58 11dcfeeb
	mov      r0, #3                   ; 020D1D5C 0300a0e3
	bl       ResourceRefRelease       ; 020D1D60 0fdcfeeb
	ldr      r0, [r4, #0x8c]          ; 020D1D64 8c0094e5
	ldr      r0, [r0, #0x18c]         ; 020D1D68 8c0190e5
	bl       MsgFreeSlot_021065F0     ; 020D1D6C 1fd200eb
	mov      r0, r4                   ; 020D1D70 0400a0e1
	mov      r5, #1                   ; 020D1D74 0150a0e3
	mov      r1, r5                   ; 020D1D78 0510a0e1
	bl       UiObjSlotsResetOrFree    ; 020D1D7C 72d3ffeb
	mov      r0, r4                   ; 020D1D80 0400a0e1
	mov      r1, r5                   ; 020D1D84 0510a0e1
	bl       Sub_020C7EFC             ; 020D1D88 5bd8ffeb
	mov      r1, r5                   ; 020D1D8C 0510a0e1
	mov      r0, r4                   ; 020D1D90 0400a0e1
	bl       UiMsgSlotFree            ; 020D1D94 e4d8ffeb
	ldr      r0, [r4, #0x20]          ; 020D1D98 200094e5
	ldr      r1, [r4, #0x24]          ; 020D1D9C 241094e5
	mov      r2, r6                   ; 020D1DA0 0620a0e1
	mov      r3, r6                   ; 020D1DA4 0630a0e1
	bl       Sub_0207FB50             ; 020D1DA8 68b7feeb
	ldr      r0, [r4, #0x20]          ; 020D1DAC 200094e5
	ldr      r1, [r4, #0x24]          ; 020D1DB0 241094e5
	mov      r2, r6                   ; 020D1DB4 0620a0e1
	sub      r1, r1, #1               ; 020D1DB8 011041e2
	mov      r3, r6                   ; 020D1DBC 0630a0e1
	bl       Sub_0207FB50             ; 020D1DC0 62b7feeb
	pop      {r4, r5, r6, pc}         ; 020D1DC4 7080bde8


Sub_020D1DC8::
; General logic (not yet identified)
; arm at 0x020D1DC8, 0x50 bytes
; calls: ObjFlagsSet
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020D1DC8 f84f2de9
	sub      sp, sp, #0x40            ; 020D1DCC 40d04de2
	mov      sl, r0                   ; 020D1DD0 00a0a0e1
	ldr      r0, [sl, #0x8c]          ; 020D1DD4 8c009ae5
	mov      r5, #0                   ; 020D1DD8 0050a0e3
	ldr      r0, [r0, #0x2c]          ; 020D1DDC 2c0090e5
	mov      r2, r5                   ; 020D1DE0 0520a0e1
	mov      r7, #2                   ; 020D1DE4 0270a0e3
	mov      sb, r1                   ; 020D1DE8 0190a0e1
	mov      r1, r7                   ; 020D1DEC 0710a0e1
	str      r2, [sp, #0xc]           ; 020D1DF0 0c208de5
	mvn      r6, #0                   ; 020D1DF4 0060e0e3
	mov      r4, #1                   ; 020D1DF8 0140a0e3
	bl       ObjFlagsSet              ; 020D1DFC a0ccfeeb
	ldr      r0, [sl, #0x8c]          ; 020D1E00 8c009ae5
	mov      r1, r7                   ; 020D1E04 0710a0e1
	ldr      r0, [r0, #0x30]          ; 020D1E08 300090e5
	bl       ObjFlagsSet              ; 020D1E0C 9cccfeeb
	ldr      r7, [sp, #0xc]           ; 020D1E10 0c709de5
	; ptr 0x0215AE54
	ldr      fp, [pc, #0x758]         ; 020D1E14 58b79fe5


Sub_020D1E18::
; General logic (not yet identified)
; arm at 0x020D1E18, 0x21C bytes
; calls: Sub_020892D0, Sub_0208927C, Sub_020892A4, Sub_020D1E18, Sub_020C7620, Sub_020AC8E4, Sub_020D5C44, MsgGetStringBank7 ...
; called from 1 known site(s)
	.arm
	cmp      r7, #2                   ; 020D1E18 020057e3
	beq      .loc_020D1E54            ; 020D1E1C 0c00000a
	ldr      r0, [sl, #0x8c]          ; 020D1E20 8c009ae5
	ldr      r0, [r0, r7, lsl #2]     ; 020D1E24 070190e7
	bl       Sub_020892D0             ; 020D1E28 28ddfeeb
	ldr      r0, [sl, #0x8c]          ; 020D1E2C 8c009ae5
	mov      r1, r5                   ; 020D1E30 0510a0e1
	ldr      r8, [r0, r7, lsl #2]     ; 020D1E34 078190e7
	mov      r2, r5                   ; 020D1E38 0520a0e1
	mov      r0, r8                   ; 020D1E3C 0800a0e1
	mov      r3, r5                   ; 020D1E40 0530a0e1
	stm      sp, {r6, fp}             ; 020D1E44 40088de8
	bl       Sub_0208927C             ; 020D1E48 0bddfeeb
	mov      r0, r8                   ; 020D1E4C 0800a0e1
	bl       Sub_020892A4             ; 020D1E50 13ddfeeb
.loc_020D1E54:
	add      r0, r7, #1               ; 020D1E54 010087e2
	lsl      r0, r0, #0x10            ; 020D1E58 0008a0e1
	asr      r7, r0, #0x10            ; 020D1E5C 4078a0e1
	cmp      r7, #5                   ; 020D1E60 050057e3
	blt      Sub_020D1E18             ; 020D1E64 ebffffba
	cmp      sb, r6                   ; 020D1E68 060059e1
	addeq    sp, sp, #0x40            ; 020D1E6C 40d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D1E70 f88fbd08
	ldr      r1, [sl, #0x34]          ; 020D1E74 34109ae5
	mov      r0, #5                   ; 020D1E78 0500a0e3
	cmp      r1, #0x22                ; 020D1E7C 220051e3
	cmpne    r1, #0x44                ; 020D1E80 44005113
	lsl      r1, sb, #0x10            ; 020D1E84 0918a0e1
	mov      fp, #0                   ; 020D1E88 00b0a0e3
	moveq    r0, #4                   ; 020D1E8C 0400a003
	asr      r1, r1, #0x10            ; 020D1E90 4118a0e1
	moveq    fp, #1                   ; 020D1E94 01b0a003
	bl       Sub_020C7620             ; 020D1E98 e0d5ffeb
	ldr      r1, [sl, #0x8c]          ; 020D1E9C 8c109ae5
	add      r1, r1, #0x200           ; 020D1EA0 021c81e2
	strh     r0, [r1, #0x18]          ; 020D1EA4 b801c1e1
	mov      r0, sb                   ; 020D1EA8 0900a0e1
	bl       Sub_020AC8E4             ; 020D1EAC 8c6affeb
	str      r0, [sp, #8]             ; 020D1EB0 08008de5
	cmp      fp, #0                   ; 020D1EB4 00005be3
	mov      r7, #0                   ; 020D1EB8 0070a0e3
	bne      .loc_020D1F1C            ; 020D1EBC 1600001a
	ldr      r0, [sl, #0x8c]          ; 020D1EC0 8c009ae5
	add      r0, r0, #0x200           ; 020D1EC4 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020D1EC8 f801d0e1
	tst      r0, #2                   ; 020D1ECC 020010e3
	beq      .loc_020D1F1C            ; 020D1ED0 1100000a
	mov      r8, #0xc                 ; 020D1ED4 0c80a0e3
	mov      r0, r8                   ; 020D1ED8 0800a0e1
	bl       Sub_020D5C44             ; 020D1EDC 580f00eb
	str      r0, [sp, #0x10]          ; 020D1EE0 10008de5
	bl       MsgGetStringBank7        ; 020D1EE4 62d100eb
	sub      r3, r8, #0xd             ; 020D1EE8 0d3048e2
	ldr      r2, [sl, #0x8c]          ; 020D1EEC 8c209ae5
	mov      r1, r7                   ; 020D1EF0 0710a0e1
	ldr      r8, [r2]                 ; 020D1EF4 008092e5
	mov      r2, r7                   ; 020D1EF8 0720a0e1
	str      r3, [sp]                 ; 020D1EFC 00308de5
	str      r0, [sp, #4]             ; 020D1F00 04008de5
	mov      r0, r8                   ; 020D1F04 0800a0e1
	mov      r3, r7                   ; 020D1F08 0730a0e1
	bl       Sub_0208927C             ; 020D1F0C dadcfeeb
	mov      r0, r8                   ; 020D1F10 0800a0e1
	bl       Sub_020892A4             ; 020D1F14 e2dcfeeb
	mov      r7, #1                   ; 020D1F18 0170a0e3
.loc_020D1F1C:
	cmp      r7, #0                   ; 020D1F1C 000057e3
	bne      .loc_020D1FB0            ; 020D1F20 2200001a
	ldr      r0, [sl, #0x8c]          ; 020D1F24 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020D1F28 d40190e5
	tst      r0, #1                   ; 020D1F2C 010010e3
	beq      .loc_020D1F78            ; 020D1F30 1000000a
	mov      r0, sb                   ; 020D1F34 0900a0e1
	bl       Sub_0210CCC8             ; 020D1F38 62eb00eb
	str      r0, [sp, #0x10]          ; 020D1F3C 10008de5
	bl       SpeciesGetInfo           ; 020D1F40 246affeb
	cmp      r0, #0                   ; 020D1F44 000050e3
	beq      .loc_020D1FB0            ; 020D1F48 1800000a
	ldr      r0, [r0, #4]             ; 020D1F4C 040090e5
	ldrsh    r0, [r0, #0xe]           ; 020D1F50 fe00d0e1
	bl       MsgGetStringBank7        ; 020D1F54 46d100eb
	ldr      r2, [sl, #0x8c]          ; 020D1F58 8c209ae5
	mov      r1, #0                   ; 020D1F5C 0010a0e3
	ldr      r7, [r2]                 ; 020D1F60 007092e5
	mov      r2, r1                   ; 020D1F64 0120a0e1
	str      r6, [sp]                 ; 020D1F68 00608de5
	str      r0, [sp, #4]             ; 020D1F6C 04008de5
	mov      r0, r7                   ; 020D1F70 0700a0e1
	b        .loc_020D1FA0            ; 020D1F74 090000ea
.loc_020D1F78:
	ldr      r0, [sp, #8]             ; 020D1F78 08009de5
	ldrsh    r0, [r0, #4]             ; 020D1F7C f400d0e1
	bl       MsgGetStringBank7        ; 020D1F80 3bd100eb
	ldr      r1, [sl, #0x8c]          ; 020D1F84 8c109ae5
	ldr      r7, [r1]                 ; 020D1F88 007091e5
	mov      r1, #0                   ; 020D1F8C 0010a0e3
	str      r6, [sp]                 ; 020D1F90 00608de5
	str      r0, [sp, #4]             ; 020D1F94 04008de5
	mov      r0, r7                   ; 020D1F98 0700a0e1
	mov      r2, r1                   ; 020D1F9C 0120a0e1
.loc_020D1FA0:
	mov      r3, r1                   ; 020D1FA0 0130a0e1
	bl       Sub_0208927C             ; 020D1FA4 b4dcfeeb
	mov      r0, r7                   ; 020D1FA8 0700a0e1
	bl       Sub_020892A4             ; 020D1FAC bcdcfeeb
.loc_020D1FB0:
	cmp      fp, #0                   ; 020D1FB0 00005be3
	mov      r3, #0                   ; 020D1FB4 0030a0e3
	bne      .loc_020D1FE8            ; 020D1FB8 0a00001a
	ldr      r2, [sl, #0x8c]          ; 020D1FBC 8c209ae5
	add      r0, r2, #0x200           ; 020D1FC0 020c82e2
	ldrsh    r0, [r0, #0x18]          ; 020D1FC4 f801d0e1
	tst      r0, #2                   ; 020D1FC8 020010e3
	beq      .loc_020D1FE8            ; 020D1FCC 0500000a
	str      r3, [sp]                 ; 020D1FD0 00308de5
	mov      r1, #0x10                ; 020D1FD4 1010a0e3
	ldr      r0, [r2, #4]             ; 020D1FD8 040092e5
	mov      r2, r1                   ; 020D1FDC 0120a0e1
	bl       Sub_020B8934             ; 020D1FE0 539affeb
	mov      r3, #1                   ; 020D1FE4 0130a0e3
.loc_020D1FE8:
	cmp      r3, #0                   ; 020D1FE8 000053e3
	bne      .loc_020D2030            ; 020D1FEC 0f00001a
	ldr      r0, [sp, #8]             ; 020D1FF0 08009de5
	ldr      r2, [sl, #0x8c]          ; 020D1FF4 8c209ae5
	ldrsh    r1, [r0, #6]             ; 020D1FF8 f610d0e1
	ldr      r0, [r2, #0x18c]         ; 020D1FFC 8c0192e5
	bl       Format_0210659C          ; 020D2000 65d100eb
	ldr      r2, [sl, #0x8c]          ; 020D2004 8c209ae5
	mov      r1, #0                   ; 020D2008 0010a0e3
	ldr      r7, [r2, #4]             ; 020D200C 047092e5
	mov      r2, r1                   ; 020D2010 0120a0e1
	str      r6, [sp]                 ; 020D2014 00608de5
	str      r0, [sp, #4]             ; 020D2018 04008de5
	mov      r0, r7                   ; 020D201C 0700a0e1
	mov      r3, r1                   ; 020D2020 0130a0e1
	bl       Sub_0208927C             ; 020D2024 94dcfeeb
	mov      r0, r7                   ; 020D2028 0700a0e1
	bl       Sub_020892A4             ; 020D202C 9cdcfeeb
.loc_020D2030:
	mov      r8, #0                   ; 020D2030 0080a0e3


Sub_020D2034::
; Contains a loop
; arm at 0x020D2034, 0x4C8 bytes
; calls: Sub_020D5C44, UiMsgSlotGetString, Sub_0208927C, Sub_020892A4, Sub_020D2034, ObjFlagsClear, Sub_0210CF30, Sub_020C6E30 ...
; called from 1 known site(s)
	.arm
	cmp      r8, #0                   ; 020D2034 000058e3
	bne      .loc_020D2054            ; 020D2038 0500001a
	ldr      r0, [sl, #0x8c]          ; 020D203C 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020D2040 d40190e5
	tst      r0, #1                   ; 020D2044 010010e3
	beq      .loc_020D2054            ; 020D2048 0100000a
	mov      r0, #0x16                ; 020D204C 1600a0e3
	b        .loc_020D205C            ; 020D2050 010000ea
.loc_020D2054:
	add      r0, r8, #2               ; 020D2054 020088e2
	lsl      r0, r0, #1               ; 020D2058 8000a0e1
.loc_020D205C:
	bl       Sub_020D5C44             ; 020D205C f80e00eb
	mov      r2, r0                   ; 020D2060 0020a0e1
	mov      r0, sl                   ; 020D2064 0a00a0e1
	mov      r1, r4                   ; 020D2068 0410a0e1
	bl       UiMsgSlotGetString       ; 020D206C 34d8ffeb
	ldr      r2, [sl, #0x8c]          ; 020D2070 8c209ae5
	mov      r1, r5                   ; 020D2074 0510a0e1
	ldr      r7, [r2, #0xc]           ; 020D2078 0c7092e5
	lsl      r2, r8, #4               ; 020D207C 0822a0e1
	str      r6, [sp]                 ; 020D2080 00608de5
	str      r0, [sp, #4]             ; 020D2084 04008de5
	mov      r0, r7                   ; 020D2088 0700a0e1
	mov      r3, r5                   ; 020D208C 0530a0e1
	bl       Sub_0208927C             ; 020D2090 79dcfeeb
	mov      r0, r7                   ; 020D2094 0700a0e1
	bl       Sub_020892A4             ; 020D2098 81dcfeeb
	add      r0, r8, #1               ; 020D209C 010088e2
	lsl      r0, r0, #0x10            ; 020D20A0 0008a0e1
	asr      r8, r0, #0x10            ; 020D20A4 4088a0e1
	cmp      r8, #2                   ; 020D20A8 020058e3
	blt      Sub_020D2034             ; 020D20AC e0ffffba
	ldr      r0, [sl, #0x8c]          ; 020D20B0 8c009ae5
	mov      r4, #2                   ; 020D20B4 0240a0e3
	ldr      r0, [r0, #0x2c]          ; 020D20B8 2c0090e5
	mov      r1, r4                   ; 020D20BC 0410a0e1
	mov      r6, #0                   ; 020D20C0 0060a0e3
	bl       ObjFlagsClear            ; 020D20C4 f8cbfeeb
	ldr      r0, [sl, #0x8c]          ; 020D20C8 8c009ae5
	mov      r1, r4                   ; 020D20CC 0410a0e1
	ldr      r0, [r0, #0x30]          ; 020D20D0 300090e5
	bl       ObjFlagsClear            ; 020D20D4 f4cbfeeb
	mov      r0, sb                   ; 020D20D8 0900a0e1
	bl       Sub_0210CF30             ; 020D20DC 93eb00eb
	sub      r1, r4, #3               ; 020D20E0 031044e2
	str      r0, [sp, #0x10]          ; 020D20E4 10008de5
	cmp      r0, r1                   ; 020D20E8 010050e1
	beq      .loc_020D2130            ; 020D20EC 0f00000a
	ldr      r2, [sl, #0x8c]          ; 020D20F0 8c209ae5
	add      r1, r2, #0x200           ; 020D20F4 021c82e2
	ldrsh    r1, [r1, #0x18]          ; 020D20F8 f811d1e1
	tst      r1, #2                   ; 020D20FC 020011e3
	beq      .loc_020D210C            ; 020D2100 0100000a
	ldr      r0, [r2, #0x2c]          ; 020D2104 2c0092e5
	b        .loc_020D2148            ; 020D2108 0e0000ea
.loc_020D210C:
	lsl      r1, r0, #0x10            ; 020D210C 0018a0e1
	add      r2, sp, #0x18            ; 020D2110 18208de2
	mov      r0, r5                   ; 020D2114 0500a0e1
	asr      r1, r1, #0x10            ; 020D2118 4118a0e1
	bl       Sub_020C6E30             ; 020D211C 43d3ffeb
	ldr      r0, [sl, #0x8c]          ; 020D2120 8c009ae5
	ldrsh    r1, [sp, #0x18]          ; 020D2124 f811dde1
	ldr      r0, [r0, #0x2c]          ; 020D2128 2c0090e5
	b        .loc_020D2154            ; 020D212C 080000ea
.loc_020D2130:
	ldr      r1, [sl, #0x8c]          ; 020D2130 8c109ae5
	add      r0, r1, #0x200           ; 020D2134 020c81e2
	ldrsh    r0, [r0, #0x18]          ; 020D2138 f801d0e1
	tst      r0, #2                   ; 020D213C 020010e3
	ldr      r0, [r1, #0x2c]          ; 020D2140 2c0091e5
	beq      .loc_020D2150            ; 020D2144 0100000a
.loc_020D2148:
	mov      r1, #0x24                ; 020D2148 2410a0e3
	b        .loc_020D2154            ; 020D214C 000000ea
.loc_020D2150:
	mov      r1, #9                   ; 020D2150 0910a0e3
.loc_020D2154:
	bl       Sub_02084F00             ; 020D2154 69cbfeeb
	ldr      r1, [sl, #0x8c]          ; 020D2158 8c109ae5
	mov      r4, #0x10                ; 020D215C 1040a0e3
	add      r0, r1, #0x200           ; 020D2160 020c81e2
	ldrsh    r0, [r0, #0x18]          ; 020D2164 f801d0e1
	mvn      r7, #0                   ; 020D2168 0070e0e3
	tst      r0, #2                   ; 020D216C 020010e3
	beq      .loc_020D2180            ; 020D2170 0200000a
	ldr      r0, [r1, #0x30]          ; 020D2174 300091e5
	mov      r1, #7                   ; 020D2178 0710a0e3
	b        .loc_020D21A0            ; 020D217C 070000ea
.loc_020D2180:
	ldr      r0, [sp, #8]             ; 020D2180 08009de5
	add      r2, sp, #0x18            ; 020D2184 18208de2
	ldrsb    r1, [r0, #2]             ; 020D2188 d210d0e1
	mov      r0, #7                   ; 020D218C 0700a0e3
	bl       Sub_020C6E30             ; 020D2190 26d3ffeb
	ldr      r0, [sl, #0x8c]          ; 020D2194 8c009ae5
	ldrh     r1, [sp, #0x30]          ; 020D2198 b013dde1
	ldr      r0, [r0, #0x30]          ; 020D219C 300090e5
.loc_020D21A0:
	bl       Sub_02084F00             ; 020D21A0 56cbfeeb
	mov      r0, #0x12                ; 020D21A4 1200a0e3
	bl       Sub_020D5C44             ; 020D21A8 a50e00eb
	mov      r2, r0                   ; 020D21AC 0020a0e1
	mov      r0, sl                   ; 020D21B0 0a00a0e1
	mov      r1, #1                   ; 020D21B4 0110a0e3
	bl       UiMsgSlotGetString       ; 020D21B8 e1d7ffeb
	mov      r5, r0                   ; 020D21BC 0050a0e1
	cmp      fp, #1                   ; 020D21C0 01005be3
	ldr      r0, [sl, #0x8c]          ; 020D21C4 8c009ae5
	bne      .loc_020D2298            ; 020D21C8 3200001a
	ldr      r0, [r0, #0x1d4]         ; 020D21CC d40190e5
	mov      r8, #0x10                ; 020D21D0 1080a0e3
	tst      r0, #1                   ; 020D21D4 010010e3
	mov      r0, sb                   ; 020D21D8 0900a0e1
	beq      .loc_020D2240            ; 020D21DC 1700000a
	bl       Sub_0210CCC8             ; 020D21E0 b8ea00eb
	str      r0, [sp, #0x10]          ; 020D21E4 10008de5
	bl       Sub_020AD690             ; 020D21E8 286dffeb
	str      r0, [sp, #0x14]          ; 020D21EC 14008de5
	mov      r0, #2                   ; 020D21F0 0200a0e3
	str      r0, [sp]                 ; 020D21F4 00008de5
	ldr      r0, [sp, #0x14]          ; 020D21F8 14009de5
	add      r4, sp, #0x32            ; 020D21FC 32408de2
	mov      r5, #3                   ; 020D2200 0350a0e3
	mov      r2, r5                   ; 020D2204 0520a0e1
	asr      r1, r0, #0x1f            ; 020D2208 c01fa0e1
	mov      r3, r4                   ; 020D220C 0430a0e1
	bl       Sub_020A51B8             ; 020D2210 e84bffeb
	mov      r1, #0                   ; 020D2214 0010a0e3
	ldr      r2, [sl, #0x8c]          ; 020D2218 8c209ae5
	sub      r0, r5, #4               ; 020D221C 040045e2
	ldr      r5, [r2, #0x10]          ; 020D2220 105092e5
	mov      r2, r1                   ; 020D2224 0120a0e1
	stm      sp, {r0, r4}             ; 020D2228 11008de8
	mov      r0, r5                   ; 020D222C 0500a0e1
	mov      r3, r1                   ; 020D2230 0130a0e1
.loc_020D2234:
	bl       Sub_0208927C             ; 020D2234 10dcfeeb
	mov      r0, r5                   ; 020D2238 0500a0e1
	b        .loc_020D2364            ; 020D223C 480000ea
.loc_020D2240:
	bl       Sub_020AD508             ; 020D2240 b06cffeb
	str      r0, [sp, #0x10]          ; 020D2244 10008de5
	str      r6, [sp]                 ; 020D2248 00608de5
	ldr      r1, [sp, #0x10]          ; 020D224C 10109de5
	mov      r0, r6                   ; 020D2250 0600a0e1
	asr      r2, r1, #0x1f            ; 020D2254 c12fa0e1
	mov      r3, #3                   ; 020D2258 0330a0e3
	bl       Sub_020A5168             ; 020D225C c14bffeb
	add      r4, sp, #0x32            ; 020D2260 32408de2
	mov      r0, r5                   ; 020D2264 0500a0e1
	mov      r2, r8                   ; 020D2268 0820a0e1
	mov      r1, r4                   ; 020D226C 0410a0e1
	bl       MsgExpandEscapes         ; 020D2270 b249ffeb
	ldr      r2, [sl, #0x8c]          ; 020D2274 8c209ae5
	sub      r0, r8, #0x11            ; 020D2278 110048e2
	ldr      r5, [r2, #0x10]          ; 020D227C 105092e5
	mov      r1, r6                   ; 020D2280 0610a0e1
	stm      sp, {r0, r4}             ; 020D2284 11008de8
	mov      r2, r6                   ; 020D2288 0620a0e1
	mov      r3, r6                   ; 020D228C 0630a0e1
	mov      r0, r5                   ; 020D2290 0500a0e1
	b        .loc_020D2234            ; 020D2294 e6ffffea
.loc_020D2298:
	add      r0, r0, #0x200           ; 020D2298 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020D229C f801d0e1
	tst      r0, #2                   ; 020D22A0 020010e3
	beq      .loc_020D22FC            ; 020D22A4 1400000a
	add      r8, sp, #0x32            ; 020D22A8 32808de2
	mov      r0, r8                   ; 020D22AC 0800a0e1
	mov      r1, r4                   ; 020D22B0 0410a0e1
	mov      r2, #3                   ; 020D22B4 0320a0e3
	bl       Sub_020B88CC             ; 020D22B8 8399ffeb
	mov      r0, r6                   ; 020D22BC 0600a0e1
	mov      r1, r8                   ; 020D22C0 0810a0e1
	bl       Sub_020A513C             ; 020D22C4 9c4bffeb
	mov      r0, r5                   ; 020D22C8 0500a0e1
	mov      r2, r4                   ; 020D22CC 0420a0e1
	mov      r1, r8                   ; 020D22D0 0810a0e1
	bl       MsgExpandEscapes         ; 020D22D4 9949ffeb
	ldr      r1, [sl, #0x8c]          ; 020D22D8 8c109ae5
	sub      r0, r6, #1               ; 020D22DC 010046e2
	ldr      r4, [r1, #0x10]          ; 020D22E0 104091e5
	mov      r1, r6                   ; 020D22E4 0610a0e1
	stm      sp, {r0, r8}             ; 020D22E8 01018de8
	mov      r0, r4                   ; 020D22EC 0400a0e1
	mov      r2, r6                   ; 020D22F0 0620a0e1
	mov      r3, r6                   ; 020D22F4 0630a0e1
	b        .loc_020D235C            ; 020D22F8 170000ea
.loc_020D22FC:
	mov      r0, sb                   ; 020D22FC 0900a0e1
	bl       Sub_0210CD64             ; 020D2300 97ea00eb
	str      r0, [sp, #0x10]          ; 020D2304 10008de5
	bl       Sub_020AD508             ; 020D2308 7e6cffeb
	str      r0, [sp, #0x14]          ; 020D230C 14008de5
	str      r6, [sp]                 ; 020D2310 00608de5
	ldr      r1, [sp, #0x14]          ; 020D2314 14109de5
	mov      r0, r6                   ; 020D2318 0600a0e1
	mov      r3, #3                   ; 020D231C 0330a0e3
	asr      r2, r1, #0x1f            ; 020D2320 c12fa0e1
	bl       Sub_020A5168             ; 020D2324 8f4bffeb
	mov      r0, r5                   ; 020D2328 0500a0e1
	add      r5, sp, #0x32            ; 020D232C 32508de2
	mov      r2, r4                   ; 020D2330 0420a0e1
	mov      r1, r5                   ; 020D2334 0510a0e1
	bl       MsgExpandEscapes         ; 020D2338 8049ffeb
	ldr      r2, [sl, #0x8c]          ; 020D233C 8c209ae5
	sub      r0, r4, #0x11            ; 020D2340 110044e2
	ldr      r4, [r2, #0x10]          ; 020D2344 104092e5
	mov      r1, r6                   ; 020D2348 0610a0e1
	stm      sp, {r0, r5}             ; 020D234C 21008de8
	mov      r2, r6                   ; 020D2350 0620a0e1
	mov      r3, r6                   ; 020D2354 0630a0e1
	mov      r0, r4                   ; 020D2358 0400a0e1
.loc_020D235C:
	bl       Sub_0208927C             ; 020D235C c6dbfeeb
	mov      r0, r4                   ; 020D2360 0400a0e1
.loc_020D2364:
	bl       Sub_020892A4             ; 020D2364 cedbfeeb
	mov      r0, sb                   ; 020D2368 0900a0e1
	bl       Sub_0210CE64             ; 020D236C bcea00eb
	str      r0, [sp, #0x10]          ; 020D2370 10008de5
	cmp      r0, r7                   ; 020D2374 070050e1
	beq      .loc_020D23F0            ; 020D2378 1c00000a
	ldr      r1, [sl, #0x8c]          ; 020D237C 8c109ae5
	add      r1, r1, #0x200           ; 020D2380 021c81e2
	ldrsh    r1, [r1, #0x18]          ; 020D2384 f811d1e1
	tst      r1, #2                   ; 020D2388 020011e3
	bne      .loc_020D2398            ; 020D238C 0100001a
	tst      r1, #4                   ; 020D2390 040011e3
	beq      .loc_020D23DC            ; 020D2394 1000000a
.loc_020D2398:
	mov      r4, #0xc                 ; 020D2398 0c40a0e3
	mov      r0, r4                   ; 020D239C 0400a0e1
	bl       Sub_020D5C44             ; 020D23A0 270e00eb
	str      r0, [sp, #0x10]          ; 020D23A4 10008de5
	bl       MsgGetStringBank7        ; 020D23A8 31d000eb
	ldr      r2, [sl, #0x8c]          ; 020D23AC 8c209ae5
	mov      r1, #0                   ; 020D23B0 0010a0e3
	ldr      r5, [r2, #0x10]          ; 020D23B4 105092e5
	sub      r2, r4, #0xd             ; 020D23B8 0d2044e2
	str      r2, [sp]                 ; 020D23BC 00208de5
	str      r0, [sp, #4]             ; 020D23C0 04008de5
	mov      r0, r5                   ; 020D23C4 0500a0e1
	mov      r3, r1                   ; 020D23C8 0130a0e1
	mov      r2, #0x10                ; 020D23CC 1020a0e3
	bl       Sub_0208927C             ; 020D23D0 a9dbfeeb
	mov      r0, r5                   ; 020D23D4 0500a0e1
	b        .loc_020D2428            ; 020D23D8 120000ea
.loc_020D23DC:
	bl       Sub_020CF544             ; 020D23DC 58f4ffeb
	cmp      r0, #0                   ; 020D23E0 000050e3
	beq      .loc_020D242C            ; 020D23E4 1000000a
	ldrsh    r0, [r0, #4]             ; 020D23E8 f400d0e1
	b        .loc_020D23FC            ; 020D23EC 020000ea
.loc_020D23F0:
	mov      r0, #0xc                 ; 020D23F0 0c00a0e3
	bl       Sub_020D5C44             ; 020D23F4 120e00eb
	str      r0, [sp, #0x10]          ; 020D23F8 10008de5
.loc_020D23FC:
	bl       MsgGetStringBank7        ; 020D23FC 1cd000eb
	ldr      r2, [sl, #0x8c]          ; 020D2400 8c209ae5
	mov      r1, #0                   ; 020D2404 0010a0e3
	ldr      r4, [r2, #0x10]          ; 020D2408 104092e5
	mov      r3, r1                   ; 020D240C 0130a0e1
	str      r7, [sp]                 ; 020D2410 00708de5
	str      r0, [sp, #4]             ; 020D2414 04008de5
	mov      r0, r4                   ; 020D2418 0400a0e1
	mov      r2, #0x10                ; 020D241C 1020a0e3
	bl       Sub_0208927C             ; 020D2420 95dbfeeb
	mov      r0, r4                   ; 020D2424 0400a0e1
.loc_020D2428:
	bl       Sub_020892A4             ; 020D2428 9ddbfeeb
.loc_020D242C:
	ldr      r0, [sl, #0x58]          ; 020D242C 58009ae5
	ldrsh    r4, [r0]                 ; 020D2430 f040d0e1
	cmp      r4, #0                   ; 020D2434 000054e3
	beq      .loc_020D24C0            ; 020D2438 2000000a
	sub      r0, r4, #2               ; 020D243C 020044e2
	lsl      r0, r0, #0x10            ; 020D2440 0008a0e1
	asr      r0, r0, #0x10            ; 020D2444 4008a0e1
	lsl      r0, r0, #0x10            ; 020D2448 0008a0e1
	lsr      r0, r0, #0x10            ; 020D244C 2008a0e1
	cmp      r0, #2                   ; 020D2450 020050e3
	bhi      .loc_020D24C0            ; 020D2454 1900008a
	ldr      r0, [sl, #0x8c]          ; 020D2458 8c009ae5
	ldr      r0, [r0, #0x28]          ; 020D245C 280090e5
	bl       ObjDestroy               ; 020D2460 4fcafeeb
	sub      r0, r4, #2               ; 020D2464 020044e2
	lsl      r0, r0, #0x10            ; 020D2468 0008a0e1
	asr      r0, r0, #0x10            ; 020D246C 4008a0e1
	cmp      r4, #4                   ; 020D2470 040054e3
	moveq    r0, #1                   ; 020D2474 0100a003
	add      r0, r0, #7               ; 020D2478 070080e2
	lsl      r0, r0, #1               ; 020D247C 8000a0e1
	bl       Sub_020D5C44             ; 020D2480 ef0d00eb
	mov      r4, r0                   ; 020D2484 0040a0e1
	mov      r0, #0                   ; 020D2488 0000a0e3
	bl       Thunk_020D5C34           ; 020D248C e80d00eb
	ldr      r1, [sl, #0x20]          ; 020D2490 20109ae5
	ldr      r2, [sl, #0x2c]          ; 020D2494 2c209ae5
	lsl      r1, r1, #0x10            ; 020D2498 0118a0e1
	lsl      r2, r2, #0x10            ; 020D249C 0228a0e1
	mov      r3, r4                   ; 020D24A0 0430a0e1
	asr      r1, r1, #0x10            ; 020D24A4 4118a0e1
	asr      r2, r2, #0x10            ; 020D24A8 4228a0e1
	bl       Sub_020B806C             ; 020D24AC ee96ffeb
	ldr      r2, [sl, #0x8c]          ; 020D24B0 8c209ae5
	mov      r1, #1                   ; 020D24B4 0110a0e3
	str      r1, [sp, #0xc]           ; 020D24B8 0c108de5
	str      r0, [r2, #0x28]          ; 020D24BC 280082e5
.loc_020D24C0:
	ldr      r0, [sl, #0x8c]          ; 020D24C0 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020D24C4 d40190e5
	tst      r0, #1                   ; 020D24C8 010010e3
	movne    r0, #1                   ; 020D24CC 0100a013
	strne    r0, [sp, #0xc]           ; 020D24D0 0c008d15
	ldr      r0, [sp, #0xc]           ; 020D24D4 0c009de5
	cmp      r0, #1                   ; 020D24D8 010050e3
	addne    sp, sp, #0x40            ; 020D24DC 40d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D24E0 f88fbd18
	mov      r6, #0                   ; 020D24E4 0060a0e3
	sub      r4, r6, #8               ; 020D24E8 084046e2
	ldr      r0, [sl, #0x20]          ; 020D24EC 20009ae5
	ldr      r1, [sl, #0x24]          ; 020D24F0 24109ae5
	mov      r2, r6                   ; 020D24F4 0620a0e1
	mov      r3, r4                   ; 020D24F8 0430a0e1


Sub_020D24FC::
; General logic (not yet identified)
; thumb at 0x020D24FC, 0x18 bytes
; called from 0 known site(s)
	.thumb
	push     {r0, r1, r4, r7, lr}     ; 020D24FC 93b5
	.hword   0xEBFE              ; 020D24FE
	.word    0xE59A1024          ; 020D2500
	.word    0xE59A0020          ; 020D2504
	.word    0xE1A02006          ; 020D2508
	.word    0xE1A03004          ; 020D250C
	.word    0xE2411001          ; 020D2510


Sub_020D2514::
; General logic (not yet identified)
; thumb at 0x020D2514, 0x68 bytes
; called from 0 known site(s)
	.thumb
	push     {r0, r2, r3, r7, lr}     ; 020D2514 8db5
	.hword   0xEBFE              ; 020D2516
	.word    0xE28D5010          ; 020D2518
	.word    0xE28D4014          ; 020D251C
	.word    0xE59A008C          ; 020D2520
	.word    0xE1A01005          ; 020D2524
	.word    0xE0800106          ; 020D2528
	.word    0xE590002C          ; 020D252C
	.word    0xE1A02004          ; 020D2530
	.word    0xEBFECA56          ; 020D2534
	.word    0xE59D0014          ; 020D2538
	.word    0xE59D1010          ; 020D253C
	.word    0xE2802008          ; 020D2540
	.word    0xE58D2014          ; 020D2544
	.word    0xE59A008C          ; 020D2548
	.word    0xE0800106          ; 020D254C
	.word    0xE590002C          ; 020D2550
	.word    0xEBFECA42          ; 020D2554
	.word    0xE2860001          ; 020D2558
	.word    0xE1A00800          ; 020D255C
	.word    0xE1A06840          ; 020D2560
	.word    0xE3560002          ; 020D2564
	.word    0xBAFFFFEC          ; 020D2568
	.word    0xE28DD040          ; 020D256C
	.word    0xE8BD8FF8          ; 020D2570
	.word    0x0215AE54          ; 020D2574
	.word    0xE92D000F          ; 020D2578


Sub_020D257C::
; General logic (not yet identified)
; arm at 0x020D257C, 0x2C bytes
; calls: Sub_020D1DC8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020D257C 08402de9
	ldr      r1, [sp, #0xc]           ; 020D2580 0c109de5
	cmp      r1, #3                   ; 020D2584 030051e3
	popne    {r3, lr}                 ; 020D2588 0840bd18
	addne    sp, sp, #0x10            ; 020D258C 10d08d12
	bxne     lr                       ; 020D2590 1eff2f11
	ldrsh    r1, [sp, #0x14]          ; 020D2594 f411dde1
	bl       Sub_020D1DC8             ; 020D2598 0afeffeb
	pop      {r3, lr}                 ; 020D259C 0840bde8
	add      sp, sp, #0x10            ; 020D25A0 10d08de2
	bx       lr                       ; 020D25A4 1eff2fe1


Sub_020D25A8::
; General logic (not yet identified)
; arm at 0x020D25A8, 0x154 bytes
; calls: Sub_020D5C20, Sub_020C7E50, Sub_020D5C68, Sub_020B802C, ResourceRefAcquire, Thunk_020D5C58, Sub_020B8320, Sub_020892D0 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020D25A8 f8412de9
	sub      sp, sp, #0xc             ; 020D25AC 0cd04de2
	mov      r7, r0                   ; 020D25B0 0070a0e1
	ldr      r0, [r7, #0x8c]          ; 020D25B4 8c0097e5
	mov      r6, #0                   ; 020D25B8 0060a0e3
	mvn      r1, #0                   ; 020D25BC 0010e0e3
	add      r0, r0, #0x200           ; 020D25C0 020c80e2
	strh     r1, [r0, #0x18]          ; 020D25C4 b811c0e1
	ldr      r0, [r7, #0x8c]          ; 020D25C8 8c0097e5
	mov      r5, r6                   ; 020D25CC 0650a0e1
	add      r0, r0, #0x200           ; 020D25D0 020c80e2
	strh     r6, [r0, #0x1a]          ; 020D25D4 ba61c0e1
	ldr      r0, [r7, #0x8c]          ; 020D25D8 8c0097e5
	mov      r4, #1                   ; 020D25DC 0140a0e3
	add      r0, r0, #0x200           ; 020D25E0 020c80e2
	strh     r1, [r0, #0x1c]          ; 020D25E4 bc11c0e1
	ldr      r0, [r7, #0x8c]          ; 020D25E8 8c0097e5
	add      r0, r0, #0x200           ; 020D25EC 020c80e2
	strh     r6, [r0, #0x1e]          ; 020D25F0 be61c0e1
	ldr      r0, [r7, #0x34]          ; 020D25F4 340097e5
	cmp      r0, #0x23                ; 020D25F8 230050e3
	mov      r0, r5                   ; 020D25FC 0500a0e1
	moveq    r6, r4                   ; 020D2600 0460a001
	bl       Sub_020D5C20             ; 020D2604 850d00eb
	mov      r1, r0                   ; 020D2608 0010a0e1
	mov      r0, r7                   ; 020D260C 0700a0e1
	mov      r2, r4                   ; 020D2610 0420a0e1
	bl       Sub_020C7E50             ; 020D2614 0dd6ffeb
	mov      r0, r4                   ; 020D2618 0400a0e1
	bl       Sub_020D5C68             ; 020D261C 910d00eb
	sub      r1, r4, #2               ; 020D2620 021044e2
	str      r1, [sp]                 ; 020D2624 00108de5
	str      r1, [sp, #4]             ; 020D2628 04108de5
	ldr      r1, [r7, #0x20]          ; 020D262C 201097e5
	ldr      r2, [r7, #0x24]          ; 020D2630 242097e5
	ldr      r3, [r7, #0x28]          ; 020D2634 283097e5
	lsl      r1, r1, #0x10            ; 020D2638 0118a0e1
	lsl      r2, r2, #0x10            ; 020D263C 0228a0e1
	lsl      r3, r3, #0x10            ; 020D2640 0338a0e1
	asr      r1, r1, #0x10            ; 020D2644 4118a0e1
	asr      r2, r2, #0x10            ; 020D2648 4228a0e1
	asr      r3, r3, #0x10            ; 020D264C 4338a0e1
	bl       Sub_020B802C             ; 020D2650 7596ffeb
	mov      r0, r5                   ; 020D2654 0500a0e1
	bl       ResourceRefAcquire       ; 020D2658 b3d9feeb
	mov      r0, #6                   ; 020D265C 0600a0e3
	bl       Thunk_020D5C58           ; 020D2660 7c0d00eb
	mov      r1, r0                   ; 020D2664 0010a0e1
	ldr      r0, [r7, #0x28]          ; 020D2668 280097e5
	lsl      r0, r0, #0x10            ; 020D266C 0008a0e1
	asr      r0, r0, #0x10            ; 020D2670 4008a0e1
	str      r0, [sp]                 ; 020D2674 00008de5
	ldr      r3, [r7, #0x24]          ; 020D2678 243097e5
	ldr      r0, [r7, #0x8c]          ; 020D267C 8c0097e5
	ldr      r2, [r7, #0x20]          ; 020D2680 202097e5
	sub      r3, r3, #1               ; 020D2684 013043e2
	lsl      r2, r2, #0x10            ; 020D2688 0228a0e1
	lsl      r3, r3, #0x10            ; 020D268C 0338a0e1
	ldr      r0, [r0]                 ; 020D2690 000090e5
	asr      r2, r2, #0x10            ; 020D2694 4228a0e1
	asr      r3, r3, #0x10            ; 020D2698 4338a0e1
	bl       Sub_020B8320             ; 020D269C 1f97ffeb
	ldr      r0, [r7, #0x8c]          ; 020D26A0 8c0097e5
	ldr      r0, [r0]                 ; 020D26A4 000090e5
	bl       Sub_020892D0             ; 020D26A8 08dbfeeb
	mov      r0, r7                   ; 020D26AC 0700a0e1
	mov      r1, r4                   ; 020D26B0 0410a0e1
	bl       UiMsgSlotLoad            ; 020D26B4 88d6ffeb
	mov      r1, #5                   ; 020D26B8 0510a0e3
	cmp      r6, #1                   ; 020D26BC 010056e3
	moveq    r1, #4                   ; 020D26C0 0410a003
	mov      r0, r7                   ; 020D26C4 0700a0e1
	mvn      r2, #0                   ; 020D26C8 0020e0e3
	bl       Sub_020C7294             ; 020D26CC f0d2ffeb
	ldr      r1, [r7, #0x8c]          ; 020D26D0 8c1097e5
	add      r1, r1, #0x200           ; 020D26D4 021c81e2
	strh     r0, [r1, #0x10]          ; 020D26D8 b001c1e1
	ldr      r0, [r7, #0x8c]          ; 020D26DC 8c0097e5
	add      r0, r0, #0x200           ; 020D26E0 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D26E4 f001d0e1
	cmp      r0, #1                   ; 020D26E8 010050e3
	ble      Sub_020D26FC             ; 020D26EC 020000da
	mov      r0, r7                   ; 020D26F0 0700a0e1
	mov      r1, #1                   ; 020D26F4 0110a0e3
	bl       Sub_020C79A0             ; 020D26F8 a8d4ffeb


Sub_020D26FC::
; General logic (not yet identified)
; arm at 0x020D26FC, 0x224 bytes
; calls: UiMsgSlotGetString, Sub_020C67B0, Thunk_020930A8, UiObjSlotsResetOrFree, Thunk_020D5C34, Sub_020C6D20, Sub_020D5C8C, Sub_020B8E74 ...
; called from 1 known site(s)
	.arm
	mov      r0, r7                   ; 020D26FC 0700a0e1
	mov      r1, r4                   ; 020D2700 0410a0e1
	mov      r2, #0x47                ; 020D2704 4720a0e3
	bl       UiMsgSlotGetString       ; 020D2708 8dd6ffeb
	ldr      r1, [r7, #0x8c]          ; 020D270C 8c1097e5
	mov      r2, r5                   ; 020D2710 0520a0e1
	add      r1, r1, #0x200           ; 020D2714 021c81e2
	ldrsh    r1, [r1, #0x10]          ; 020D2718 f011d1e1
	mov      r3, r4                   ; 020D271C 0430a0e1
	str      r1, [sp]                 ; 020D2720 00108de5
	str      r0, [sp, #4]             ; 020D2724 04008de5
	mov      r0, r7                   ; 020D2728 0700a0e1
	mov      r1, #4                   ; 020D272C 0410a0e3
	bl       Sub_020C67B0             ; 020D2730 1ed0ffeb
	ldr      r0, [r7, #0x8c]          ; 020D2734 8c0097e5
	add      r0, r0, #0x200           ; 020D2738 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D273C f001d0e1
	cmp      r0, #0                   ; 020D2740 000050e3
	bne      .loc_020D2750            ; 020D2744 0100001a
	mov      r0, r4                   ; 020D2748 0400a0e1
	b        .loc_020D2754            ; 020D274C 000000ea
.loc_020D2750:
	mov      r0, r5                   ; 020D2750 0500a0e1
.loc_020D2754:
	bl       Thunk_020930A8           ; 020D2754 5302ffeb
	mov      r0, r7                   ; 020D2758 0700a0e1
	mov      r1, r5                   ; 020D275C 0510a0e1
	bl       UiObjSlotsResetOrFree    ; 020D2760 f9d0ffeb
	mov      r8, #3                   ; 020D2764 0380a0e3
	mov      r0, r8                   ; 020D2768 0800a0e1
	bl       Thunk_020D5C34           ; 020D276C 300d00eb
	mov      r1, r0                   ; 020D2770 0010a0e1
	mov      r2, r8                   ; 020D2774 0820a0e1
	mov      r0, r7                   ; 020D2778 0700a0e1
	bl       Sub_020C6D20             ; 020D277C 67d1ffeb
	mov      r0, r5                   ; 020D2780 0500a0e1
	bl       Sub_020D5C8C             ; 020D2784 400d00eb
	ldr      r1, [r7, #0x20]          ; 020D2788 201097e5
	ldr      r2, [r7, #0x2c]          ; 020D278C 2c2097e5
	lsl      r1, r1, #0x10            ; 020D2790 0118a0e1
	lsl      r2, r2, #0x10            ; 020D2794 0228a0e1
	asr      r1, r1, #0x10            ; 020D2798 4118a0e1
	asr      r2, r2, #0x10            ; 020D279C 4228a0e1
	mov      r3, #5                   ; 020D27A0 0530a0e3
	bl       Sub_020B8E74             ; 020D27A4 b299ffeb
	ldr      r2, [r7, #0x8c]          ; 020D27A8 8c2097e5
	mov      r1, #1                   ; 020D27AC 0110a0e3
	str      r0, [r2, #0x124]         ; 020D27B0 240182e5
	mov      r0, r7                   ; 020D27B4 0700a0e1
	mov      r2, #0x37                ; 020D27B8 3720a0e3
	bl       UiMsgSlotGetString       ; 020D27BC 60d6ffeb
	mov      r1, r0                   ; 020D27C0 0010a0e1
	ldr      r0, [r7, #0x8c]          ; 020D27C4 8c0097e5
	cmp      r6, #0                   ; 020D27C8 000056e3
	ldr      r0, [r0, #0x124]         ; 020D27CC 240190e5
	bne      .loc_020D27DC            ; 020D27D0 0100001a
	bl       Thunk_020B8F30           ; 020D27D4 d599ffeb
	b        .loc_020D27E0            ; 020D27D8 000000ea
.loc_020D27DC:
	bl       Thunk_020B8F3C           ; 020D27DC d699ffeb
.loc_020D27E0:
	add      r0, r6, #4               ; 020D27E0 040086e2
	lsl      r0, r0, #1               ; 020D27E4 8000a0e1
	bl       Sub_020D5C44             ; 020D27E8 150d00eb
	strh     r0, [sp, #8]             ; 020D27EC b800cde1
	ldrsh    r2, [sp, #8]             ; 020D27F0 f820dde1
	mov      r0, r7                   ; 020D27F4 0700a0e1
	mov      r1, r4                   ; 020D27F8 0410a0e1
	bl       UiMsgSlotGetString       ; 020D27FC 50d6ffeb
	ldr      r2, [r7, #0x8c]          ; 020D2800 8c2097e5
	sub      r3, r4, #2               ; 020D2804 023044e2
	ldr      r4, [r2]                 ; 020D2808 004092e5
	mov      r1, #0                   ; 020D280C 0010a0e3
	str      r3, [sp]                 ; 020D2810 00308de5
	str      r0, [sp, #4]             ; 020D2814 04008de5
	mov      r2, r1                   ; 020D2818 0120a0e1
	mov      r0, r4                   ; 020D281C 0400a0e1
	mov      r3, r1                   ; 020D2820 0130a0e1
	bl       Sub_0208927C             ; 020D2824 94dafeeb
	mov      r0, r4                   ; 020D2828 0400a0e1
	bl       Sub_020892A4             ; 020D282C 9cdafeeb
	mov      r0, r7                   ; 020D2830 0700a0e1
	bl       Sub_020C879C             ; 020D2834 d8d7ffeb
	ldr      r1, [r7, #0x8c]          ; 020D2838 8c1097e5
	add      r0, r1, #0x200           ; 020D283C 020c81e2
	ldrsh    r0, [r0, #0x10]          ; 020D2840 f001d0e1
	cmp      r0, #0                   ; 020D2844 000050e3
	add      r0, r6, #1               ; 020D2848 010086e2
	add      r0, r1, r0, lsl #2       ; 020D284C 000181e0
	mov      r1, #2                   ; 020D2850 0210a0e3
	ldr      r0, [r0, #0x28]          ; 020D2854 280090e5
	bne      .loc_020D2864            ; 020D2858 0100001a
	bl       ObjFlagsSet              ; 020D285C 08cafeeb
	b        .loc_020D2868            ; 020D2860 000000ea
.loc_020D2864:
	bl       ObjFlagsClear            ; 020D2864 10cafeeb
.loc_020D2868:
	ldr      r0, [r7, #0x40]          ; 020D2868 400097e5
	ldrh     r0, [r0]                 ; 020D286C b000d0e1
	tst      r0, #0x200               ; 020D2870 020c10e3
	beq      .loc_020D28DC            ; 020D2874 1800000a
	ldr      r4, [r7, #0x50]          ; 020D2878 504097e5
	add      r0, sp, #0xa             ; 020D287C 0a008de2
	ldrsh    r2, [r4]                 ; 020D2880 f020d4e1
	add      r1, sp, #8               ; 020D2884 08108de2
	strh     r2, [sp, #8]             ; 020D2888 b820cde1
	ldrsh    r3, [r4, #2]             ; 020D288C f230d4e1
	ldrsh    r2, [r4]                 ; 020D2890 f020d4e1
	sub      r2, r3, r2               ; 020D2894 022043e0
	strh     r2, [sp, #0xa]           ; 020D2898 ba20cde1
	bl       Sub_0209316C             ; 020D289C 3202ffeb
	ldr      r1, [r7, #0x50]          ; 020D28A0 501097e5
	ldr      r0, [r7, #0x8c]          ; 020D28A4 8c0097e5
	ldrsh    r2, [r1]                 ; 020D28A8 f020d1e1
	add      r0, r0, #0x200           ; 020D28AC 020c80e2
	ldr      r1, [pc, #0x64]          ; 020D28B0 64109fe5
	strh     r2, [r0, #0x1a]          ; 020D28B4 ba21c0e1
	ldr      r2, [r7, #0x50]          ; 020D28B8 502097e5
	ldr      r0, [r7, #0x8c]          ; 020D28BC 8c0097e5
	ldrsh    r2, [r2, #2]             ; 020D28C0 f220d2e1
	add      r0, r0, #0x200           ; 020D28C4 020c80e2
	strh     r2, [r0, #0x1c]          ; 020D28C8 bc21c0e1
	ldr      r2, [r7, #0x40]          ; 020D28CC 402097e5
	ldrh     r0, [r2]                 ; 020D28D0 b000d2e1
	and      r0, r0, r1               ; 020D28D4 010000e0
	strh     r0, [r2]                 ; 020D28D8 b000c2e1
.loc_020D28DC:
	ldr      r0, [r7, #0x8c]          ; 020D28DC 8c0097e5
	mov      r2, #0                   ; 020D28E0 0020a0e3
	add      r0, r0, #0x19c           ; 020D28E4 670f80e2
	sub      r3, r2, #1               ; 020D28E8 013042e2
	mov      r1, #0xf                 ; 020D28EC 0f10a0e3
	bl       Sub_020B8A78             ; 020D28F0 6098ffeb
	ldr      r1, [r7, #0x8c]          ; 020D28F4 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020D28F8 d40191e5
	orr      r0, r0, #1               ; 020D28FC 010080e3
	str      r0, [r1, #0x1d4]         ; 020D2900 d40181e5
	ldr      r1, [r7, #0x8c]          ; 020D2904 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020D2908 d40191e5
	orr      r0, r0, #2               ; 020D290C 020080e3
	str      r0, [r1, #0x1d4]         ; 020D2910 d40181e5
	add      sp, sp, #0xc             ; 020D2914 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020D2918 f881bde8
	.word    0x0000FDFF          ; 020D291C


Sub_020D2920::
; General logic (not yet identified)
; arm at 0x020D2920, 0x54 bytes
; calls: TaskGetCurrent, Sub_020D29D0, Sub_020D2C9C, Sub_020D2E84
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D2920 38402de9
	bl       TaskGetCurrent           ; 020D2924 059afeeb
	mov      r5, r0                   ; 020D2928 0050a0e1
	ldr      r0, [r5, #0x34]          ; 020D292C 340095e5
	mov      r4, #1                   ; 020D2930 0140a0e3
	cmp      r0, #0x21                ; 020D2934 210050e3
	ldr      r0, [r5, #0x8c]          ; 020D2938 8c0095e5
	moveq    r4, #0                   ; 020D293C 0040a003
	ldr      r0, [r0, #0x1d4]         ; 020D2940 d40190e5
	tst      r0, #4                   ; 020D2944 040010e3
	popne    {r3, r4, r5, pc}         ; 020D2948 3880bd18
	mov      r0, r5                   ; 020D294C 0500a0e1
	mov      r1, r4                   ; 020D2950 0410a0e1
	bl       Sub_020D29D0             ; 020D2954 1d0000eb
	cmp      r4, #0                   ; 020D2958 000054e3
	mov      r0, r5                   ; 020D295C 0500a0e1
	bne      .loc_020D296C            ; 020D2960 0100001a
	bl       Sub_020D2C9C             ; 020D2964 cc0000eb
	pop      {r3, r4, r5, pc}         ; 020D2968 3880bde8
.loc_020D296C:
	bl       Sub_020D2E84             ; 020D296C 440100eb
	pop      {r3, r4, r5, pc}         ; 020D2970 3880bde8


Sub_020D2974::
; General logic (not yet identified)
; arm at 0x020D2974, 0x5C bytes
; calls: TaskGetCurrent, Sub_020B8308, ResourceRefRelease, Thunk_02092F3C, UiObjSlotsResetOrFree, Thunk_020B8F48, Sub_020C7EFC, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D2974 38402de9
	bl       TaskGetCurrent           ; 020D2978 f099feeb
	mov      r5, r0                   ; 020D297C 0050a0e1
	ldr      r0, [r5, #0x8c]          ; 020D2980 8c0095e5
	ldr      r0, [r0]                 ; 020D2984 000090e5
	bl       Sub_020B8308             ; 020D2988 5e96ffeb
	mov      r0, #0                   ; 020D298C 0000a0e3
	bl       ResourceRefRelease       ; 020D2990 03d9feeb
	bl       Thunk_02092F3C           ; 020D2994 6801ffeb
	mov      r4, #1                   ; 020D2998 0140a0e3
	mov      r0, r5                   ; 020D299C 0500a0e1
	mov      r1, r4                   ; 020D29A0 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020D29A4 68d0ffeb
	ldr      r0, [r5, #0x8c]          ; 020D29A8 8c0095e5
	ldr      r0, [r0, #0x124]         ; 020D29AC 240190e5
	bl       Thunk_020B8F48           ; 020D29B0 6499ffeb
	mov      r0, r5                   ; 020D29B4 0500a0e1
	mov      r1, r4                   ; 020D29B8 0410a0e1
	bl       Sub_020C7EFC             ; 020D29BC 4ed5ffeb
	mov      r0, r5                   ; 020D29C0 0500a0e1
	mov      r1, r4                   ; 020D29C4 0410a0e1
	bl       UiMsgSlotFree            ; 020D29C8 d7d5ffeb
	pop      {r3, r4, r5, pc}         ; 020D29CC 3880bde8


Sub_020D29D0::
; Uses multiply instructions
; Contains a loop
; arm at 0x020D29D0, 0x1DC bytes
; calls: Sub_020B8A98, Sub_0209310C, Sub_020936E4, Sub_020D2BAC, Sub_020AC8E4, MsgGetStringBank7, Sub_02093398, Sub_0210CF30 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020D29D0 f84f2de9
	sub      sp, sp, #0x28            ; 020D29D4 28d04de2
	mov      sl, r0                   ; 020D29D8 00a0a0e1
	ldr      r2, [sl, #0x8c]          ; 020D29DC 8c209ae5
	mov      sb, r1                   ; 020D29E0 0190a0e1
	add      r0, r2, #0x200           ; 020D29E4 020c82e2
	ldrsh    r0, [r0, #0x10]          ; 020D29E8 f001d0e1
	mov      r5, #0x1c                ; 020D29EC 1c50a0e3
	cmp      r0, #0                   ; 020D29F0 000050e3
	addle    sp, sp, #0x28            ; 020D29F4 28d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D29F8 f88fbdd8
	add      r0, r2, #0x19c           ; 020D29FC 670f82e2
	bl       Sub_020B8A98             ; 020D2A00 2498ffeb
	ldr      r1, [sl, #0x8c]          ; 020D2A04 8c109ae5
	add      r2, sp, #8               ; 020D2A08 08208de2
	add      r0, r1, #0x100           ; 020D2A0C 010c81e2
	ldrsh    r0, [r0, #0xa2]          ; 020D2A10 f20ad0e1
	cmp      r0, #1                   ; 020D2A14 010050e3
	ldreq    r0, [r1, #0x1d4]         ; 020D2A18 d4019105
	orreq    r0, r0, #2               ; 020D2A1C 02008003
	streq    r0, [r1, #0x1d4]         ; 020D2A20 d4018105
	add      r0, sp, #0xc             ; 020D2A24 0c008de2
	add      r1, sp, #0xa             ; 020D2A28 0a108de2
	bl       Sub_0209310C             ; 020D2A2C b601ffeb
	bl       Sub_020936E4             ; 020D2A30 2b03ffeb
	cmp      r0, #1                   ; 020D2A34 010050e3
	beq      .loc_020D2A50            ; 020D2A38 0400000a
	ldr      r0, [sl, #0x8c]          ; 020D2A3C 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020D2A40 d40190e5
	tst      r0, #1                   ; 020D2A44 010010e3
	addeq    sp, sp, #0x28            ; 020D2A48 28d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D2A4C f88fbd08
.loc_020D2A50:
	ldr      r2, [sl, #0x8c]          ; 020D2A50 8c209ae5
	ldrsh    r1, [sp, #0xc]           ; 020D2A54 fc10dde1
	add      r0, r2, #0x200           ; 020D2A58 020c82e2
	ldrsh    r0, [r0, #0x10]          ; 020D2A5C f001d0e1
	ldr      r6, [r2, #0x1c4]         ; 020D2A60 c46192e5
	cmp      r1, #0                   ; 020D2A64 000051e3
	str      r0, [sp, #4]             ; 020D2A68 04008de5
	mov      r7, #0                   ; 020D2A6C 0070a0e3
	ble      Sub_020D2BAC             ; 020D2A70 4d0000da
	mov      fp, r7                   ; 020D2A74 07b0a0e1
	mvn      r4, #0                   ; 020D2A78 0040e0e3
.loc_020D2A7C:
	ldrsh    r0, [sp, #0xa]           ; 020D2A7C fa00dde1
	add      r0, r7, r0               ; 020D2A80 000087e0
	mul      r1, r0, r5               ; 020D2A84 900501e0
	ldrsh    r0, [r6, r1]             ; 020D2A88 f10096e1
	bl       Sub_020AC8E4             ; 020D2A8C 9467ffeb
	ldrsh    r1, [sp, #0xa]           ; 020D2A90 fa10dde1
	add      r2, r7, r1               ; 020D2A94 012087e0
	mla      r1, r2, r5, r6           ; 020D2A98 926521e0
	ldrh     r1, [r1, #6]             ; 020D2A9C b610d1e1
	tst      r1, #2                   ; 020D2AA0 020011e3
	beq      .loc_020D2AB0            ; 020D2AA4 0100000a
	mov      r0, #1                   ; 020D2AA8 0100a0e3
	b        .loc_020D2AB4            ; 020D2AAC 000000ea
.loc_020D2AB0:
	ldrsh    r0, [r0, #4]             ; 020D2AB0 f400d0e1
.loc_020D2AB4:
	bl       MsgGetStringBank7        ; 020D2AB4 6ece00eb
	mov      r1, #0                   ; 020D2AB8 0010a0e3
	str      r0, [sp]                 ; 020D2ABC 00008de5
	mov      r0, r7                   ; 020D2AC0 0700a0e1
	mov      r2, #0x18                ; 020D2AC4 1820a0e3
	mov      r3, r1                   ; 020D2AC8 0130a0e1
	bl       Sub_02093398             ; 020D2ACC 3102ffeb
	ldrsh    r0, [sp, #0xa]           ; 020D2AD0 fa00dde1
	add      r0, r7, r0               ; 020D2AD4 000087e0
	mla      r1, r0, r5, r6           ; 020D2AD8 906521e0
	ldrh     r0, [r1, #6]             ; 020D2ADC b600d1e1
	tst      r0, #2                   ; 020D2AE0 020010e3
	beq      .loc_020D2AF4            ; 020D2AE4 0200000a
	mov      r0, r7                   ; 020D2AE8 0700a0e1
	mov      r1, #0x24                ; 020D2AEC 2410a0e3
	b        .loc_020D2B34            ; 020D2AF0 0f0000ea
.loc_020D2AF4:
	ldrsh    r0, [r1]                 ; 020D2AF4 f000d1e1
	bl       Sub_0210CF30             ; 020D2AF8 0ce900eb
	cmp      r0, r4                   ; 020D2AFC 040050e1
	beq      .loc_020D2B2C            ; 020D2B00 0900000a
	lsl      r0, r0, #0x10            ; 020D2B04 0008a0e1
	asr      r1, r0, #0x10            ; 020D2B08 4018a0e1
	mov      r0, #0                   ; 020D2B0C 0000a0e3
	add      r2, sp, #0xe             ; 020D2B10 0e208de2
	bl       Sub_020C6E30             ; 020D2B14 c5d0ffeb
	cmp      r0, r4                   ; 020D2B18 040050e1
	beq      .loc_020D2B38            ; 020D2B1C 0500000a
	mov      r0, r7                   ; 020D2B20 0700a0e1
	ldrsh    r1, [sp, #0xe]           ; 020D2B24 fe10dde1
	b        .loc_020D2B34            ; 020D2B28 010000ea
.loc_020D2B2C:
	mov      r0, r7                   ; 020D2B2C 0700a0e1
	mov      r1, #9                   ; 020D2B30 0910a0e3
.loc_020D2B34:
	bl       Thunk_0209320C           ; 020D2B34 b401ffeb
.loc_020D2B38:
	cmp      sb, #0                   ; 020D2B38 000059e3
	bne      .loc_020D2B94            ; 020D2B3C 1400001a
	ldr      r0, [sl, #0x8c]          ; 020D2B40 8c009ae5
	mov      r2, #0xa                 ; 020D2B44 0a20a0e3
	ldr      r3, [r0, #0x224]         ; 020D2B48 243290e5
	mov      r0, r2                   ; 020D2B4C 0200a0e1
	mla      r8, r7, r0, r3           ; 020D2B50 973028e0
	mov      r1, fp                   ; 020D2B54 0b10a0e1
	mov      r0, r8                   ; 020D2B58 0800a0e1
	bl       MiCpuFill8               ; 020D2B5C 09d5fceb
	ldrsh    r0, [sp, #0xa]           ; 020D2B60 fa00dde1
	mov      r1, r8                   ; 020D2B64 0810a0e1
	mov      r2, #1                   ; 020D2B68 0120a0e3
	add      r3, r7, r0               ; 020D2B6C 003087e0
	mla      r0, r3, r5, r6           ; 020D2B70 936520e0
	ldrsh    r0, [r0, #2]             ; 020D2B74 f200d0e1
	bl       Sub_02093534             ; 020D2B78 6d02ffeb
	mov      r0, r7                   ; 020D2B7C 0700a0e1
	mov      r1, #1                   ; 020D2B80 0110a0e3
	mov      r2, #0x80                ; 020D2B84 8020a0e3
	mov      r3, fp                   ; 020D2B88 0b30a0e1
	str      r8, [sp]                 ; 020D2B8C 00808de5
	bl       Sub_02093398             ; 020D2B90 0002ffeb
.loc_020D2B94:
	add      r0, r7, #1               ; 020D2B94 010087e2
	lsl      r0, r0, #0x10            ; 020D2B98 0008a0e1
	asr      r7, r0, #0x10            ; 020D2B9C 4078a0e1
	ldrsh    r1, [sp, #0xc]           ; 020D2BA0 fc10dde1
	cmp      r1, r0, asr #16          ; 020D2BA4 400851e1
	bgt      .loc_020D2A7C            ; 020D2BA8 b3ffffca


Sub_020D2BAC::
; Uses multiply instructions
; arm at 0x020D2BAC, 0xA4 bytes
; calls: Sub_02092F8C, Sub_020B8A78
; called from 1 known site(s)
	.arm
	ldr      r0, [sp, #4]             ; 020D2BAC 04009de5
	bl       Sub_02092F8C             ; 020D2BB0 f500ffeb
	ldrsh    r2, [sp, #0xa]           ; 020D2BB4 fa20dde1
	ldrsh    r1, [sp, #8]             ; 020D2BB8 f810dde1
	mov      r4, #0x1c                ; 020D2BBC 1c40a0e3
	ldr      r0, [sl, #0x8c]          ; 020D2BC0 8c009ae5
	add      r1, r2, r1               ; 020D2BC4 011082e0
	mul      r2, r1, r4               ; 020D2BC8 910402e0
	ldrsh    r1, [r6, r2]             ; 020D2BCC f21096e1
	add      r0, r0, #0x200           ; 020D2BD0 020c80e2
	mov      r2, #0                   ; 020D2BD4 0020a0e3
	strh     r1, [r0, #0x18]          ; 020D2BD8 b811c0e1
	ldr      r0, [sl, #0x8c]          ; 020D2BDC 8c009ae5
	ldrsh    r1, [sp, #8]             ; 020D2BE0 f810dde1
	add      r0, r0, #0x200           ; 020D2BE4 020c80e2
	sub      r3, r2, #1               ; 020D2BE8 013042e2
	strh     r1, [r0, #0x1a]          ; 020D2BEC ba11c0e1
	ldr      r0, [sl, #0x8c]          ; 020D2BF0 8c009ae5
	ldrsh    r7, [sp, #0xa]           ; 020D2BF4 fa70dde1
	ldrsh    r5, [sp, #8]             ; 020D2BF8 f850dde1
	add      r0, r0, #0x200           ; 020D2BFC 020c80e2
	mov      r1, #0xf                 ; 020D2C00 0f10a0e3
	add      r5, r7, r5               ; 020D2C04 055087e0
	strh     r5, [r0, #0x1c]          ; 020D2C08 bc51c0e1
	ldrsh    r7, [sp, #0xa]           ; 020D2C0C fa70dde1
	ldrsh    r5, [sp, #8]             ; 020D2C10 f850dde1
	ldr      r0, [sl, #0x8c]          ; 020D2C14 8c009ae5
	add      r5, r7, r5               ; 020D2C18 055087e0
	mla      r4, r5, r4, r6           ; 020D2C1C 956424e0
	ldrh     r4, [r4, #6]             ; 020D2C20 b640d4e1
	add      r0, r0, #0x200           ; 020D2C24 020c80e2
	strh     r4, [r0, #0x1e]          ; 020D2C28 be41c0e1
	ldr      r4, [sl, #0x8c]          ; 020D2C2C 8c409ae5
	ldr      r0, [r4, #0x1d4]         ; 020D2C30 d40194e5
	bic      r0, r0, #1               ; 020D2C34 0100c0e3
	str      r0, [r4, #0x1d4]         ; 020D2C38 d40184e5
	ldr      r0, [sl, #0x8c]          ; 020D2C3C 8c009ae5
	add      r0, r0, #0x19c           ; 020D2C40 670f80e2
	bl       Sub_020B8A78             ; 020D2C44 8b97ffeb
	add      sp, sp, #0x28            ; 020D2C48 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D2C4C f88fbde8


Sub_020D2C50::
; General logic (not yet identified)
; arm at 0x020D2C50, 0x4C bytes
; calls: Sub_020BBA54
; called from 2 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 020D2C50 00402de9
	sub      sp, sp, #0x14            ; 020D2C54 14d04de2
	mov      ip, #3                   ; 020D2C58 03c0a0e3
	str      ip, [sp, #4]             ; 020D2C5C 04c08de5
	add      r3, sp, #4               ; 020D2C60 04308de2
	sub      ip, sp, #0xc             ; 020D2C64 0cc04de2
	mov      lr, r0                   ; 020D2C68 00e0a0e1
	strh     r1, [sp, #0xc]           ; 020D2C6C bc10cde1
	strh     r2, [sp, #0xe]           ; 020D2C70 be20cde1
	ldm      r3, {r0, r1, r2, r3}     ; 020D2C74 0f0093e8
	stm      ip, {r0, r1, r2, r3}     ; 020D2C78 0f008ce8
	ldr      r0, [lr, #0x1c]          ; 020D2C7C 1c009ee5
	ldm      ip, {r1, r2, r3}         ; 020D2C80 0e009ce8
	rsb      r0, r0, #1               ; 020D2C84 010060e2
	lsl      r0, r0, #0x10            ; 020D2C88 0008a0e1
	asr      r0, r0, #0x10            ; 020D2C8C 4008a0e1
	bl       Sub_020BBA54             ; 020D2C90 6fa3ffeb
	add      sp, sp, #0x14            ; 020D2C94 14d08de2
	ldm      sp!, {pc}                ; 020D2C98 0080bde8


Sub_020D2C9C::
; General logic (not yet identified)
; arm at 0x020D2C9C, 0x1E8 bytes
; calls: Thunk_0207A3C0, Thunk_020D5C7C, Sub_020B8B0C, Sub_020C8314, Sub_020C7F3C, Sub_0208C1D4, Sub_020D2C50
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020D2C9C f8402de9
	mov      r6, r0                   ; 020D2CA0 0060a0e1
	ldr      r0, [r6, #0x8c]          ; 020D2CA4 8c0096e5
	mov      r4, #0                   ; 020D2CA8 0040a0e3
	ldr      r0, [r0, #0x1d4]         ; 020D2CAC d40190e5
	tst      r0, #0x10000000          ; 020D2CB0 010210e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020D2CB4 f880bd18
	bl       Thunk_0207A3C0           ; 020D2CB8 c09dfeeb
	mov      r7, r0                   ; 020D2CBC 0070a0e1
	mov      r0, r4                   ; 020D2CC0 0400a0e1
	bl       Thunk_020D5C7C           ; 020D2CC4 ec0b00eb
	mov      r5, #2                   ; 020D2CC8 0250a0e3
	mov      r1, r0                   ; 020D2CCC 0010a0e1
	mov      r0, r4                   ; 020D2CD0 0400a0e1
	mov      r2, r5                   ; 020D2CD4 0520a0e1
	bl       Sub_020B8B0C             ; 020D2CD8 8b97ffeb
	mov      r0, r4                   ; 020D2CDC 0400a0e1
	bl       Thunk_020D5C7C           ; 020D2CE0 e50b00eb
	mov      r2, r5                   ; 020D2CE4 0520a0e1
	mov      r1, r0                   ; 020D2CE8 0010a0e1
	mov      r0, #1                   ; 020D2CEC 0100a0e3
	bl       Sub_020B8B0C             ; 020D2CF0 8597ffeb
	mov      r5, r0                   ; 020D2CF4 0050a0e1
	tst      r7, #2                   ; 020D2CF8 020017e3
	bne      .loc_020D2D08            ; 020D2CFC 0100001a
	cmp      r5, #1                   ; 020D2D00 010055e3
	bne      .loc_020D2D0C            ; 020D2D04 0000001a
.loc_020D2D08:
	mov      r4, #1                   ; 020D2D08 0140a0e3
.loc_020D2D0C:
	tst      r7, #0x800               ; 020D2D0C 020b17e3
	bne      .loc_020D2D1C            ; 020D2D10 0100001a
	cmp      r5, #0                   ; 020D2D14 000055e3
	bne      .loc_020D2D30            ; 020D2D18 0400001a
.loc_020D2D1C:
	ldr      r0, [r6, #0x8c]          ; 020D2D1C 8c0096e5
	add      r0, r0, #0x200           ; 020D2D20 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D2D24 f001d0e1
	cmp      r0, #0                   ; 020D2D28 000050e3
	movgt    r4, #2                   ; 020D2D2C 0240a0c3
.loc_020D2D30:
	cmp      r4, #0                   ; 020D2D30 000054e3
	beq      .loc_020D2E40            ; 020D2D34 4100000a
	ldr      r1, [r6, #0x8c]          ; 020D2D38 8c1096e5
	cmp      r4, #1                   ; 020D2D3C 010054e3
	ldr      r0, [r1, #0x1d4]         ; 020D2D40 d40191e5
	orr      r0, r0, #2               ; 020D2D44 020080e3
	str      r0, [r1, #0x1d4]         ; 020D2D48 d40181e5
	ldr      r1, [r6, #0x8c]          ; 020D2D4C 8c1096e5
	ldr      r0, [r1, #0x1d4]         ; 020D2D50 d40191e5
	orr      r0, r0, #4               ; 020D2D54 040080e3
	str      r0, [r1, #0x1d4]         ; 020D2D58 d40181e5
	bne      .loc_020D2D98            ; 020D2D5C 0d00001a
	bl       Sub_020C8314             ; 020D2D60 6bd5ffeb
	ldr      r0, [r6, #0x8c]          ; 020D2D64 8c0096e5
	mov      r1, #0x17                ; 020D2D68 1710a0e3
	str      r1, [r0, #0x1d8]         ; 020D2D6C d81180e5
	ldr      r0, [r6, #0x8c]          ; 020D2D70 8c0096e5
	add      r0, r0, #0x200           ; 020D2D74 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D2D78 f001d0e1
	cmp      r0, #0                   ; 020D2D7C 000050e3
	bne      .loc_020D2D88            ; 020D2D80 0000001a
	b        .loc_020D2D90            ; 020D2D84 010000ea
.loc_020D2D88:
	cmp      r5, #1                   ; 020D2D88 010055e3
	bne      .loc_020D2E40            ; 020D2D8C 2b00001a
.loc_020D2D90:
	mov      r0, #2                   ; 020D2D90 0200a0e3
	b        .loc_020D2E3C            ; 020D2D94 280000ea
.loc_020D2D98:
	cmp      r4, #2                   ; 020D2D98 020054e3
	bne      .loc_020D2E40            ; 020D2D9C 2700001a
	bl       Sub_020C8314             ; 020D2DA0 5bd5ffeb
	ldr      r0, [r6, #0x8c]          ; 020D2DA4 8c0096e5
	ldr      r3, [r6, #0x4c]          ; 020D2DA8 4c3096e5
	add      r0, r0, #0x200           ; 020D2DAC 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020D2DB0 f801d0e1
	mov      r2, #0x3f                ; 020D2DB4 3f20a0e3
	mov      r1, #4                   ; 020D2DB8 0410a0e3
	strh     r0, [r3]                 ; 020D2DBC b000c3e1
	ldr      r0, [r6, #0x8c]          ; 020D2DC0 8c0096e5
	ldr      r3, [r6, #0x50]          ; 020D2DC4 503096e5
	add      r0, r0, #0x200           ; 020D2DC8 020c80e2
	ldrsh    r0, [r0, #0x1a]          ; 020D2DCC fa01d0e1
	strh     r0, [r3]                 ; 020D2DD0 b000c3e1
	ldr      r0, [r6, #0x8c]          ; 020D2DD4 8c0096e5
	ldr      r3, [r6, #0x50]          ; 020D2DD8 503096e5
	add      r0, r0, #0x200           ; 020D2DDC 020c80e2
	ldrsh    r0, [r0, #0x1c]          ; 020D2DE0 fc01d0e1
	strh     r0, [r3, #2]             ; 020D2DE4 b200c3e1
	ldr      r0, [r6, #0x8c]          ; 020D2DE8 8c0096e5
	ldr      r3, [r6, #0x58]          ; 020D2DEC 583096e5
	add      r0, r0, #0x200           ; 020D2DF0 020c80e2
	ldrsh    r0, [r0, #0x1e]          ; 020D2DF4 fe01d0e1
	strh     r0, [r3]                 ; 020D2DF8 b000c3e1
	ldr      r3, [r6, #0x40]          ; 020D2DFC 403096e5
	ldrh     r0, [r3]                 ; 020D2E00 b000d3e1
	orr      r0, r0, #0x80            ; 020D2E04 800080e3
	strh     r0, [r3]                 ; 020D2E08 b000c3e1
	ldr      r0, [r6, #0x8c]          ; 020D2E0C 8c0096e5
	str      r2, [r0, #0x1d8]         ; 020D2E10 d82180e5
	ldr      r0, [r6, #0x1c]          ; 020D2E14 1c0096e5
	lsl      r0, r0, #0x10            ; 020D2E18 0008a0e1
	asr      r0, r0, #0x10            ; 020D2E1C 4008a0e1
	bl       Sub_020C7F3C             ; 020D2E20 45d4ffeb
	ldr      r0, [r6, #0x1c]          ; 020D2E24 1c0096e5
	mov      r1, #5                   ; 020D2E28 0510a0e3
	lsl      r0, r0, #0x10            ; 020D2E2C 0008a0e1
	asr      r0, r0, #0x10            ; 020D2E30 4008a0e1
	bl       Sub_020C7F3C             ; 020D2E34 40d4ffeb
	mov      r0, #1                   ; 020D2E38 0100a0e3
.loc_020D2E3C:
	bl       Sub_0208C1D4             ; 020D2E3C e4e4feeb
.loc_020D2E40:
	ldr      r2, [r6, #0x8c]          ; 020D2E40 8c2096e5
	add      r0, r2, #0x200           ; 020D2E44 020c82e2
	ldrsh    r1, [r0, #0x10]          ; 020D2E48 f011d0e1
	cmp      r1, #0                   ; 020D2E4C 000051e3
	pople    {r3, r4, r5, r6, r7, pc} ; 020D2E50 f880bdd8
	ldr      r1, [r2, #0x1d4]         ; 020D2E54 d41192e5
	tst      r1, #2                   ; 020D2E58 020011e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020D2E5C f880bd08
	ldrsh    r1, [r0, #0x18]          ; 020D2E60 f811d0e1
	ldrsh    r2, [r0, #0x1e]          ; 020D2E64 fe21d0e1
	mov      r0, r6                   ; 020D2E68 0600a0e1
	bl       Sub_020D2C50             ; 020D2E6C 77ffffeb
	ldr      r1, [r6, #0x8c]          ; 020D2E70 8c1096e5
	ldr      r0, [r1, #0x1d4]         ; 020D2E74 d40191e5
	bic      r0, r0, #2               ; 020D2E78 0200c0e3
	str      r0, [r1, #0x1d4]         ; 020D2E7C d40181e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020D2E80 f880bde8


Sub_020D2E84::
; General logic (not yet identified)
; arm at 0x020D2E84, 0x1C4 bytes
; calls: Thunk_0207A3C0, Thunk_020D5C7C, Sub_020B8B0C, Sub_020C8314, Sub_020C7F3C, Sub_0208C1D4, Sub_020D2C50
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020D2E84 f8402de9
	mov      r6, r0                   ; 020D2E88 0060a0e1
	ldr      r0, [r6, #0x8c]          ; 020D2E8C 8c0096e5
	mov      r4, #0                   ; 020D2E90 0040a0e3
	ldr      r0, [r0, #0x1d4]         ; 020D2E94 d40190e5
	tst      r0, #0x10000000          ; 020D2E98 010210e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020D2E9C f880bd18
	bl       Thunk_0207A3C0           ; 020D2EA0 469dfeeb
	mov      r7, r0                   ; 020D2EA4 0070a0e1
	mov      r0, r4                   ; 020D2EA8 0400a0e1
	bl       Thunk_020D5C7C           ; 020D2EAC 720b00eb
	mov      r5, #2                   ; 020D2EB0 0250a0e3
	mov      r1, r0                   ; 020D2EB4 0010a0e1
	mov      r0, r4                   ; 020D2EB8 0400a0e1
	mov      r2, r5                   ; 020D2EBC 0520a0e1
	bl       Sub_020B8B0C             ; 020D2EC0 1197ffeb
	mov      r0, r4                   ; 020D2EC4 0400a0e1
	bl       Thunk_020D5C7C           ; 020D2EC8 6b0b00eb
	mov      r2, r5                   ; 020D2ECC 0520a0e1
	mov      r1, r0                   ; 020D2ED0 0010a0e1
	mov      r0, #1                   ; 020D2ED4 0100a0e3
	bl       Sub_020B8B0C             ; 020D2ED8 0b97ffeb
	mov      r5, r0                   ; 020D2EDC 0050a0e1
	tst      r7, #2                   ; 020D2EE0 020017e3
	bne      .loc_020D2EF0            ; 020D2EE4 0100001a
	cmp      r5, #1                   ; 020D2EE8 010055e3
	bne      .loc_020D2EF4            ; 020D2EEC 0000001a
.loc_020D2EF0:
	mov      r4, #1                   ; 020D2EF0 0140a0e3
.loc_020D2EF4:
	tst      r7, #0x800               ; 020D2EF4 020b17e3
	bne      .loc_020D2F04            ; 020D2EF8 0100001a
	cmp      r5, #0                   ; 020D2EFC 000055e3
	bne      .loc_020D2F18            ; 020D2F00 0400001a
.loc_020D2F04:
	ldr      r0, [r6, #0x8c]          ; 020D2F04 8c0096e5
	add      r0, r0, #0x200           ; 020D2F08 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D2F0C f001d0e1
	cmp      r0, #0                   ; 020D2F10 000050e3
	movgt    r4, #2                   ; 020D2F14 0240a0c3
.loc_020D2F18:
	cmp      r4, #0                   ; 020D2F18 000054e3
	beq      .loc_020D3004            ; 020D2F1C 3800000a
	ldr      r1, [r6, #0x8c]          ; 020D2F20 8c1096e5
	cmp      r4, #1                   ; 020D2F24 010054e3
	ldr      r0, [r1, #0x1d4]         ; 020D2F28 d40191e5
	orr      r0, r0, #2               ; 020D2F2C 020080e3
	str      r0, [r1, #0x1d4]         ; 020D2F30 d40181e5
	bne      .loc_020D2F70            ; 020D2F34 0d00001a
	bl       Sub_020C8314             ; 020D2F38 f5d4ffeb
	ldr      r0, [r6, #0x8c]          ; 020D2F3C 8c0096e5
	mov      r1, #0x17                ; 020D2F40 1710a0e3
	str      r1, [r0, #0x1d8]         ; 020D2F44 d81180e5
	ldr      r0, [r6, #0x8c]          ; 020D2F48 8c0096e5
	add      r0, r0, #0x200           ; 020D2F4C 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D2F50 f001d0e1
	cmp      r0, #0                   ; 020D2F54 000050e3
	bne      .loc_020D2F60            ; 020D2F58 0000001a
	b        .loc_020D2F68            ; 020D2F5C 010000ea
.loc_020D2F60:
	cmp      r5, #1                   ; 020D2F60 010055e3
	bne      .loc_020D3004            ; 020D2F64 2600001a
.loc_020D2F68:
	mov      r0, #2                   ; 020D2F68 0200a0e3
	b        .loc_020D3000            ; 020D2F6C 230000ea
.loc_020D2F70:
	cmp      r4, #2                   ; 020D2F70 020054e3
	bne      .loc_020D3004            ; 020D2F74 2200001a
	bl       Sub_020C8314             ; 020D2F78 e5d4ffeb
	ldr      r0, [r6, #0x8c]          ; 020D2F7C 8c0096e5
	ldr      r3, [r6, #0x4c]          ; 020D2F80 4c3096e5
	add      r0, r0, #0x200           ; 020D2F84 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020D2F88 f801d0e1
	mov      r2, #0x41                ; 020D2F8C 4120a0e3
	mov      r1, #4                   ; 020D2F90 0410a0e3
	strh     r0, [r3]                 ; 020D2F94 b000c3e1
	ldr      r0, [r6, #0x8c]          ; 020D2F98 8c0096e5
	ldr      r3, [r6, #0x50]          ; 020D2F9C 503096e5
	add      r0, r0, #0x200           ; 020D2FA0 020c80e2
	ldrsh    r0, [r0, #0x1a]          ; 020D2FA4 fa01d0e1
	strh     r0, [r3]                 ; 020D2FA8 b000c3e1
	ldr      r0, [r6, #0x8c]          ; 020D2FAC 8c0096e5
	ldr      r3, [r6, #0x50]          ; 020D2FB0 503096e5
	add      r0, r0, #0x200           ; 020D2FB4 020c80e2
	ldrsh    r0, [r0, #0x1c]          ; 020D2FB8 fc01d0e1
	strh     r0, [r3, #2]             ; 020D2FBC b200c3e1
	ldr      r3, [r6, #0x40]          ; 020D2FC0 403096e5
	ldrh     r0, [r3]                 ; 020D2FC4 b000d3e1
	orr      r0, r0, #0x80            ; 020D2FC8 800080e3
	strh     r0, [r3]                 ; 020D2FCC b000c3e1
	ldr      r0, [r6, #0x8c]          ; 020D2FD0 8c0096e5
	str      r2, [r0, #0x1d8]         ; 020D2FD4 d82180e5
	ldr      r0, [r6, #0x1c]          ; 020D2FD8 1c0096e5
	lsl      r0, r0, #0x10            ; 020D2FDC 0008a0e1
	asr      r0, r0, #0x10            ; 020D2FE0 4008a0e1
	bl       Sub_020C7F3C             ; 020D2FE4 d4d3ffeb
	ldr      r0, [r6, #0x1c]          ; 020D2FE8 1c0096e5
	mov      r1, #5                   ; 020D2FEC 0510a0e3
	lsl      r0, r0, #0x10            ; 020D2FF0 0008a0e1
	asr      r0, r0, #0x10            ; 020D2FF4 4008a0e1
	bl       Sub_020C7F3C             ; 020D2FF8 cfd3ffeb
	mov      r0, #1                   ; 020D2FFC 0100a0e3
.loc_020D3000:
	bl       Sub_0208C1D4             ; 020D3000 73e4feeb
.loc_020D3004:
	ldr      r2, [r6, #0x8c]          ; 020D3004 8c2096e5
	add      r0, r2, #0x200           ; 020D3008 020c82e2
	ldrsh    r1, [r0, #0x10]          ; 020D300C f011d0e1
	cmp      r1, #0                   ; 020D3010 000051e3
	pople    {r3, r4, r5, r6, r7, pc} ; 020D3014 f880bdd8
	ldr      r1, [r2, #0x1d4]         ; 020D3018 d41192e5
	tst      r1, #2                   ; 020D301C 020011e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020D3020 f880bd08
	ldrsh    r1, [r0, #0x18]          ; 020D3024 f811d0e1
	ldrsh    r2, [r0, #0x1e]          ; 020D3028 fe21d0e1
	mov      r0, r6                   ; 020D302C 0600a0e1
	bl       Sub_020D2C50             ; 020D3030 06ffffeb
	ldr      r1, [r6, #0x8c]          ; 020D3034 8c1096e5
	ldr      r0, [r1, #0x1d4]         ; 020D3038 d40191e5
	bic      r0, r0, #2               ; 020D303C 0200c0e3
	str      r0, [r1, #0x1d4]         ; 020D3040 d40181e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020D3044 f880bde8

