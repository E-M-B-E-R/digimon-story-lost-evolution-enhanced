; format/format_0227017C.s  0x0227017C-0x0227059C  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


NetStepMatch::
; References strings: "mat step=%d"
; arm at 0x0227017C, 0x130 bytes, class: format
; calls: NetSub_0227059C, Sub_02266FA8, NetSub_02272BC4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0227017C 38402de9
	bl       TaskGetCurrent           ; 02270180 ee23f8eb
	mov      r5, r0                   ; 02270184 0050a0e1
	mov      r4, #0x14                ; 02270188 1440a0e3
	ldr      r3, [r5, #0x20]          ; 0227018C 203095e5
	; string "mat step=%d"
	ldr      r2, [pc, #0x10c]         ; 02270190 0c219fe5
	mov      r1, r4                   ; 02270194 0410a0e1
	mov      r0, #0                   ; 02270198 0000a0e3
	bl       Thunk_0207B40C           ; 0227019C 9a2cf8eb
	ldr      r1, [r5, #0x20]          ; 022701A0 201095e5
	rsb      r0, r4, #0x460           ; 022701A4 460e64e2
	cmp      r1, r0                   ; 022701A8 000051e1
	bgt      .loc_022701D4            ; 022701AC 080000ca
	bge      .loc_02270218            ; 022701B0 180000aa
	cmp      r1, #0                   ; 022701B4 000051e3
	bgt      .loc_022701C8            ; 022701B8 020000ca
	moveq    r0, #0x3e8               ; 022701BC fa0fa003
	streq    r0, [r5, #0x20]          ; 022701C0 20008505
	pop      {r3, r4, r5, pc}         ; 022701C4 3880bde8
.loc_022701C8:
	cmp      r1, #0x3e8               ; 022701C8 fa0f51e3
	beq      .loc_02270200            ; 022701CC 0b00000a
	pop      {r3, r4, r5, pc}         ; 022701D0 3880bde8
.loc_022701D4:
	add      r0, r4, #0x820           ; 022701D4 820e84e2
	cmp      r1, r0                   ; 022701D8 000051e1
	bgt      .loc_022701F0            ; 022701DC 030000ca
	bge      .loc_02270258            ; 022701E0 1c0000aa
	cmp      r1, #0x7d0               ; 022701E4 7d0e51e3
	beq      .loc_02270240            ; 022701E8 1400000a
	pop      {r3, r4, r5, pc}         ; 022701EC 3880bde8
.loc_022701F0:
	ldr      r0, [pc, #0xb0]          ; 022701F0 b0009fe5
	cmp      r1, r0                   ; 022701F4 000051e1
	beq      .loc_0227028C            ; 022701F8 2300000a
	pop      {r3, r4, r5, pc}         ; 022701FC 3880bde8
.loc_02270200:
	add      r0, r5, #0x24            ; 02270200 240085e2
	mov      r1, #1                   ; 02270204 0110a0e3
	bl       NetSub_0227059C          ; 02270208 e30000eb
	rsb      r0, r4, #0x460           ; 0227020C 460e64e2
	str      r0, [r5, #0x20]          ; 02270210 200085e5
	pop      {r3, r4, r5, pc}         ; 02270214 3880bde8
.loc_02270218:
	ldr      r0, [r5, #0x24]          ; 02270218 240095e5
	cmp      r0, #0                   ; 0227021C 000050e3
	popeq    {r3, r4, r5, pc}         ; 02270220 3880bd08
	bl       Sub_02266FA8             ; 02270224 5fdbffeb
	cmp      r0, #0                   ; 02270228 000050e3
	ldrne    r0, [pc, #0x74]          ; 0227022C 74009f15
	strne    r0, [r5, #0x20]          ; 02270230 20008515
	moveq    r0, #0x7d0               ; 02270234 7d0ea003
	streq    r0, [r5, #0x20]          ; 02270238 20008505
	pop      {r3, r4, r5, pc}         ; 0227023C 3880bde8
.loc_02270240:
	ldr      r1, [r5, #0x28]          ; 02270240 281095e5
	add      r0, r5, #0x24            ; 02270244 240085e2
	bl       NetSub_02272BC4          ; 02270248 5d0a00eb
	add      r0, r4, #0x820           ; 0227024C 820e84e2
	str      r0, [r5, #0x20]          ; 02270250 200085e5
	pop      {r3, r4, r5, pc}         ; 02270254 3880bde8
.loc_02270258:
	ldr      r1, [r5, #0x24]          ; 02270258 241095e5
	sub      r0, r4, #0x15            ; 0227025C 150044e2
	cmp      r1, r0                   ; 02270260 000051e1
	popeq    {r3, r4, r5, pc}         ; 02270264 3880bd08
	bl       Sub_02266FA8             ; 02270268 4edbffeb
	cmp      r0, #0                   ; 0227026C 000050e3
	ldrne    r0, [pc, #0x30]          ; 02270270 30009f15
	strne    r0, [r5, #0x20]          ; 02270274 20008515
	popne    {r3, r4, r5, pc}         ; 02270278 3880bd18
	bl       Sub_020AF174             ; 0227027C bcfbf8eb
	ldr      r0, [pc, #0x20]          ; 02270280 20009fe5
	str      r0, [r5, #0x20]          ; 02270284 200085e5
	pop      {r3, r4, r5, pc}         ; 02270288 3880bde8
.loc_0227028C:
	ldr      r1, [r5, #0x1c]          ; 0227028C 1c1095e5
	mov      r2, #1                   ; 02270290 0120a0e3
	mov      r0, r5                   ; 02270294 0500a0e1
	str      r2, [r1]                 ; 02270298 002081e5
	bl       TaskDelete               ; 0227029C 9d23f8eb
	pop      {r3, r4, r5, pc}         ; 022702A0 3880bde8
	; ptr to string "mat step=%d"
	.word    0x02275960          ; 022702A4
	.word    0x00000BB8          ; 022702A8


Format_022702AC::
; Leaf function (calls nothing)
; arm at 0x022702AC, 0x30 bytes, class: format
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 022702AC 10402de9
	mov      r4, r0                   ; 022702B0 0040a0e1
	; func pointer
	ldr      r0, [pc, #0x1c]          ; 022702B4 1c009fe5
	mov      r1, #0x200               ; 022702B8 021ca0e3
	bl       TaskCreate               ; 022702BC 5a23f8eb
	str      r4, [r0, #0x1c]          ; 022702C0 1c4080e5
	mov      r1, #0                   ; 022702C4 0010a0e3
	str      r1, [r4]                 ; 022702C8 001084e5
	str      r1, [r0, #0x24]          ; 022702CC 241080e5
	mov      r0, #1                   ; 022702D0 0100a0e3
	pop      {r4, pc}                 ; 022702D4 1080bde8
	; func pointer -> NetStepExchange
	.word    0x022702DC          ; 022702D8


NetStepExchange::
; References strings: "exc step=%d"
; arm at 0x022702DC, 0x108 bytes, class: format
; calls: NetSub_0227059C, Sub_02266FA8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022702DC 38402de9
	bl       TaskGetCurrent           ; 022702E0 9623f8eb
	mov      r4, r0                   ; 022702E4 0040a0e1
	mov      r5, #0x14                ; 022702E8 1450a0e3
	ldr      r3, [r4, #0x24]          ; 022702EC 243094e5
	; string "exc step=%d"
	ldr      r2, [pc, #0xe4]          ; 022702F0 e4209fe5
	mov      r1, r5                   ; 022702F4 0510a0e1
	mov      r0, #0                   ; 022702F8 0000a0e3
	bl       Thunk_0207B40C           ; 022702FC 422cf8eb
	ldr      r1, [r4, #0x24]          ; 02270300 241094e5
	rsb      r0, r5, #0x460           ; 02270304 460e65e2
	cmp      r1, r0                   ; 02270308 000051e1
	bgt      .loc_02270334            ; 0227030C 080000ca
	bge      .loc_02270378            ; 02270310 180000aa
	cmp      r1, #0                   ; 02270314 000051e3
	bgt      .loc_02270328            ; 02270318 020000ca
	moveq    r0, #0x3e8               ; 0227031C fa0fa003
	streq    r0, [r4, #0x24]          ; 02270320 24008405
	pop      {r3, r4, r5, pc}         ; 02270324 3880bde8
.loc_02270328:
	cmp      r1, #0x3e8               ; 02270328 fa0f51e3
	beq      .loc_02270360            ; 0227032C 0b00000a
	pop      {r3, r4, r5, pc}         ; 02270330 3880bde8
.loc_02270334:
	add      r0, r5, #0x820           ; 02270334 820e85e2
	cmp      r1, r0                   ; 02270338 000051e1
	bgt      .loc_02270350            ; 0227033C 030000ca
	bge      .loc_022703B0            ; 02270340 1a0000aa
	cmp      r1, #0x7d0               ; 02270344 7d0e51e3
	beq      .loc_022703A0            ; 02270348 1400000a
	pop      {r3, r4, r5, pc}         ; 0227034C 3880bde8
.loc_02270350:
	ldr      r0, [pc, #0x88]          ; 02270350 88009fe5
	cmp      r1, r0                   ; 02270354 000051e1
	beq      .loc_022703C4            ; 02270358 1900000a
	pop      {r3, r4, r5, pc}         ; 0227035C 3880bde8
.loc_02270360:
	add      r0, r4, #0x20            ; 02270360 200084e2
	mov      r1, #2                   ; 02270364 0210a0e3
	bl       NetSub_0227059C          ; 02270368 8b0000eb
	rsb      r0, r5, #0x460           ; 0227036C 460e65e2
	str      r0, [r4, #0x24]          ; 02270370 240084e5
	pop      {r3, r4, r5, pc}         ; 02270374 3880bde8
.loc_02270378:
	ldr      r0, [r4, #0x20]          ; 02270378 200094e5
	cmp      r0, #0                   ; 0227037C 000050e3
	popeq    {r3, r4, r5, pc}         ; 02270380 3880bd08
	bl       Sub_02266FA8             ; 02270384 07dbffeb
	cmp      r0, #0                   ; 02270388 000050e3
	ldrne    r0, [pc, #0x4c]          ; 0227038C 4c009f15
	strne    r0, [r4, #0x24]          ; 02270390 24008415
	moveq    r0, #0x7d0               ; 02270394 7d0ea003
	streq    r0, [r4, #0x24]          ; 02270398 24008405
	pop      {r3, r4, r5, pc}         ; 0227039C 3880bde8
.loc_022703A0:
	bl       Sub_02100888             ; 022703A0 3841faeb
	add      r0, r5, #0x820           ; 022703A4 820e85e2
	str      r0, [r4, #0x24]          ; 022703A8 240084e5
	pop      {r3, r4, r5, pc}         ; 022703AC 3880bde8
.loc_022703B0:
	bl       Sub_021008D0             ; 022703B0 4641faeb
	cmp      r0, #0                   ; 022703B4 000050e3
	ldrne    r0, [pc, #0x20]          ; 022703B8 20009f15
	strne    r0, [r4, #0x24]          ; 022703BC 24008415
	pop      {r3, r4, r5, pc}         ; 022703C0 3880bde8
.loc_022703C4:
	ldr      r1, [r4, #0x1c]          ; 022703C4 1c1094e5
	mov      r2, #1                   ; 022703C8 0120a0e3
	mov      r0, r4                   ; 022703CC 0400a0e1
	str      r2, [r1]                 ; 022703D0 002081e5
	bl       TaskDelete               ; 022703D4 4f23f8eb
	pop      {r3, r4, r5, pc}         ; 022703D8 3880bde8
	; ptr to string "exc step=%d"
	.word    0x0227596C          ; 022703DC
	.word    0x00000BB8          ; 022703E0


Format_022703E4::
; Leaf function (calls nothing)
; arm at 0x022703E4, 0x50 bytes, class: format
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022703E4 38402de9
	mov      r5, r0                   ; 022703E8 0050a0e1
	mov      r4, r1                   ; 022703EC 0140a0e1
	; func pointer
	ldr      r0, [pc, #0x38]          ; 022703F0 38009fe5
	mov      r1, #0x200               ; 022703F4 021ca0e3
	bl       TaskCreate               ; 022703F8 0b23f8eb
	str      r5, [r0, #0x1c]          ; 022703FC 1c5080e5
	mov      r1, #0                   ; 02270400 0010a0e3
	str      r1, [r0, #0x24]          ; 02270404 241080e5
	mov      r1, #4                   ; 02270408 0410a0e3
	cmp      r4, #0                   ; 0227040C 000054e3
	str      r4, [r0, #0x20]          ; 02270410 204080e5
	moveq    r1, #3                   ; 02270414 0310a003
	str      r1, [r0, #0x28]          ; 02270418 281080e5
	ldr      r0, [r0, #0x1c]          ; 0227041C 1c0090e5
	mov      r1, #0                   ; 02270420 0010a0e3
	str      r1, [r0]                 ; 02270424 001080e5
	mov      r0, #1                   ; 02270428 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0227042C 3880bde8
	; func pointer -> NetStepTng
	.word    0x02270434          ; 02270430


NetStepTng::
; References strings: "tng step=%d"
; arm at 0x02270434, 0x168 bytes, class: format
; calls: NetSub_0227059C, Sub_02266FA8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02270434 38402de9
	bl       TaskGetCurrent           ; 02270438 4023f8eb
	mov      r4, r0                   ; 0227043C 0040a0e1
	mov      r5, #0x14                ; 02270440 1450a0e3
	ldr      r3, [r4, #0x24]          ; 02270444 243094e5
	; string "tng step=%d"
	ldr      r2, [pc, #0x144]         ; 02270448 44219fe5
	mov      r1, r5                   ; 0227044C 0510a0e1
	mov      r0, #0                   ; 02270450 0000a0e3
	bl       Thunk_0207B40C           ; 02270454 ec2bf8eb
	ldr      r1, [r4, #0x24]          ; 02270458 241094e5
	cmp      r1, #0x7d0               ; 0227045C 7d0e51e3
	bgt      .loc_02270494            ; 02270460 0b0000ca
	bge      .loc_02270528            ; 02270464 2f0000aa
	cmp      r1, #0x3e8               ; 02270468 fa0f51e3
	bgt      .loc_02270484            ; 0227046C 040000ca
	bge      .loc_022704D4            ; 02270470 170000aa
	cmp      r1, #0                   ; 02270474 000051e3
	moveq    r0, #0x3e8               ; 02270478 fa0fa003
	streq    r0, [r4, #0x24]          ; 0227047C 24008405
	pop      {r3, r4, r5, pc}         ; 02270480 3880bde8
.loc_02270484:
	rsb      r0, r5, #0x460           ; 02270484 460e65e2
	cmp      r1, r0                   ; 02270488 000051e1
	beq      .loc_022704EC            ; 0227048C 1600000a
	pop      {r3, r4, r5, pc}         ; 02270490 3880bde8
.loc_02270494:
	ldr      r5, [pc, #0xfc]          ; 02270494 fc509fe5
	cmp      r1, r5                   ; 02270498 050051e1
	bgt      .loc_022704B4            ; 0227049C 040000ca
	bge      .loc_0227054C            ; 022704A0 290000aa
	sub      r0, r5, #0x384           ; 022704A4 e10f45e2
	cmp      r1, r0                   ; 022704A8 000051e1
	beq      .loc_02270538            ; 022704AC 2100000a
	pop      {r3, r4, r5, pc}         ; 022704B0 3880bde8
.loc_022704B4:
	add      r0, r5, #0x64            ; 022704B4 640085e2
	cmp      r1, r0                   ; 022704B8 000051e1
	bgt      .loc_022704C8            ; 022704BC 010000ca
	beq      .loc_02270568            ; 022704C0 2800000a
	pop      {r3, r4, r5, pc}         ; 022704C4 3880bde8
.loc_022704C8:
	cmp      r1, #0xfa0               ; 022704C8 fa0e51e3
	beq      .loc_0227057C            ; 022704CC 2a00000a
	pop      {r3, r4, r5, pc}         ; 022704D0 3880bde8
.loc_022704D4:
	ldr      r1, [r4, #0x28]          ; 022704D4 281094e5
	add      r0, r4, #0x2c            ; 022704D8 2c0084e2
	bl       NetSub_0227059C          ; 022704DC 2e0000eb
	rsb      r0, r5, #0x460           ; 022704E0 460e65e2
	str      r0, [r4, #0x24]          ; 022704E4 240084e5
	pop      {r3, r4, r5, pc}         ; 022704E8 3880bde8
.loc_022704EC:
	ldr      r0, [r4, #0x2c]          ; 022704EC 2c0094e5
	cmp      r0, #0                   ; 022704F0 000050e3
	popeq    {r3, r4, r5, pc}         ; 022704F4 3880bd08
	bl       Sub_02266FA8             ; 022704F8 aadaffeb
	cmp      r0, #0                   ; 022704FC 000050e3
	movne    r0, #0xfa0               ; 02270500 fa0ea013
	strne    r0, [r4, #0x24]          ; 02270504 24008415
	popne    {r3, r4, r5, pc}         ; 02270508 3880bd18
	ldr      r0, [r4, #0x20]          ; 0227050C 200094e5
	cmp      r0, #0                   ; 02270510 000050e3
	ldrne    r0, [pc, #0x7c]          ; 02270514 7c009f15
	strne    r0, [r4, #0x24]          ; 02270518 24008415
	moveq    r0, #0x7d0               ; 0227051C 7d0ea003
	streq    r0, [r4, #0x24]          ; 02270520 24008405
	pop      {r3, r4, r5, pc}         ; 02270524 3880bde8
.loc_02270528:
	bl       Sub_021027B8             ; 02270528 a248faeb
	add      r0, r5, #0x820           ; 0227052C 820e85e2
	str      r0, [r4, #0x24]          ; 02270530 240084e5
	pop      {r3, r4, r5, pc}         ; 02270534 3880bde8
.loc_02270538:
	bl       Sub_02102800             ; 02270538 b048faeb
	cmp      r0, #0                   ; 0227053C 000050e3
	movne    r0, #0xfa0               ; 02270540 fa0ea013
	strne    r0, [r4, #0x24]          ; 02270544 24008415
	pop      {r3, r4, r5, pc}         ; 02270548 3880bde8
.loc_0227054C:
	ldr      r1, [r4, #0x20]          ; 0227054C 201094e5
	add      r0, r1, #0xf0            ; 02270550 f00081e2
	add      r2, r1, #0x78            ; 02270554 782081e2
	bl       Sub_02101820             ; 02270558 b044faeb
	add      r0, r5, #0x64            ; 0227055C 640085e2
	str      r0, [r4, #0x24]          ; 02270560 240084e5
	pop      {r3, r4, r5, pc}         ; 02270564 3880bde8
.loc_02270568:
	bl       Sub_0210188C             ; 02270568 c744faeb
	cmp      r0, #0                   ; 0227056C 000050e3
	movne    r0, #0xfa0               ; 02270570 fa0ea013
	strne    r0, [r4, #0x24]          ; 02270574 24008415
	pop      {r3, r4, r5, pc}         ; 02270578 3880bde8
.loc_0227057C:
	ldr      r1, [r4, #0x1c]          ; 0227057C 1c1094e5
	mov      r2, #1                   ; 02270580 0120a0e3
	mov      r0, r4                   ; 02270584 0400a0e1
	str      r2, [r1]                 ; 02270588 002081e5
	bl       TaskDelete               ; 0227058C e122f8eb
	pop      {r3, r4, r5, pc}         ; 02270590 3880bde8
	; ptr to string "tng step=%d"
	.word    0x02275978          ; 02270594
	.word    0x00000BB8          ; 02270598

