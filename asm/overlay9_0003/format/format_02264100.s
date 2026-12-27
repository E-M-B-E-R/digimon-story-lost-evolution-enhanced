; format/format_02264100.s  0x02264100-0x0226450C  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


Sub_02264100::
; Leaf function (calls nothing)
; arm at 0x02264100, 0x28 bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0                   ; 02264100 000050e3
	blt      .loc_02264118            ; 02264104 030000ba
	cmp      r0, #0x17                ; 02264108 170050e3
	; ptr 0x022751AC
	ldrlo    r1, [pc, #0xc]           ; 0226410C 0c109f35
	ldrlo    r0, [r1, r0, lsl #2]     ; 02264110 00019137
	bxlo     lr                       ; 02264114 1eff2f31
.loc_02264118:
	; ptr 0x02275274
	ldr      r0, [pc, #4]             ; 02264118 04009fe5
	bx       lr                       ; 0226411C 1eff2fe1
	.word    0x022751AC          ; 02264120
	.word    0x02275274          ; 02264124


WhSub_02264128::
; Leaf function (calls nothing)
; arm at 0x02264128, 0x1C bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0x1b                ; 02264128 1b0050e3
	; ptr 0x02275208
	ldrlo    r1, [pc, #8]             ; 0226412C 08109f35
	ldrlo    r0, [r1, r0, lsl #2]     ; 02264130 00019137
	; ptr 0x02275278
	ldrhs    r0, [pc, #4]             ; 02264134 04009f25
	bx       lr                       ; 02264138 1eff2fe1
	.word    0x02275208          ; 0226413C
	.word    0x02275278          ; 02264140


WhLogStateTransition::
; References strings: "%s -> "
; Leaf function (calls nothing)
; arm at 0x02264144, 0x80 bytes, class: format
; called from 41 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02264144 38402de9
	ldr      r1, [pc, #0x64]          ; 02264148 64109fe5
	mov      r5, r0                   ; 0226414C 0050a0e1
	ldr      r2, [r1, #0x24]          ; 02264150 242091e5
	ldr      r4, [r1, #0x4c]          ; 02264154 4c4091e5
	cmp      r2, #0                   ; 02264158 000052e3
	beq      .loc_02264170            ; 0226415C 0300000a
	; ptr 0x02274BA4
	ldr      r1, [pc, #0x50]          ; 02264160 50109fe5
	; string "%s -> "
	ldr      r0, [pc, #0x50]          ; 02264164 50009fe5
	ldr      r1, [r1, r4, lsl #2]     ; 02264168 041191e7
	blx      r2                       ; 0226416C 32ff2fe1
.loc_02264170:
	ldr      r0, [pc, #0x3c]          ; 02264170 3c009fe5
	str      r5, [r0, #0x4c]          ; 02264174 4c5080e5
	ldr      r2, [r0, #0x24]          ; 02264178 242090e5
	cmp      r2, #0                   ; 0226417C 000052e3
	beq      .loc_02264194            ; 02264180 0300000a
	; ptr 0x02274BA4
	ldr      r1, [pc, #0x2c]          ; 02264184 2c109fe5
	; ptr 0x02275284
	ldr      r0, [pc, #0x30]          ; 02264188 30009fe5
	ldr      r1, [r1, r5, lsl #2]     ; 0226418C 051191e7
	blx      r2                       ; 02264190 32ff2fe1
.loc_02264194:
	ldr      r0, [pc, #0x18]          ; 02264194 18009fe5
	ldr      r2, [r0, #0x2c]          ; 02264198 2c2090e5
	cmp      r2, #0                   ; 0226419C 000052e3
	popeq    {r3, r4, r5, pc}         ; 022641A0 3880bd08
	ldr      r0, [r0, #0x4c]          ; 022641A4 4c0090e5
	mov      r1, r4                   ; 022641A8 0410a0e1
	blx      r2                       ; 022641AC 32ff2fe1
	pop      {r3, r4, r5, pc}         ; 022641B0 3880bde8
	.word    0x022759C0          ; 022641B4
	.word    0x02274BA4          ; 022641B8
	; ptr to string "%s -> "
	.word    0x0227527C          ; 022641BC
	.word    0x02275284          ; 022641C0


Format_022641C4::
; Leaf function (calls nothing)
; arm at 0x022641C4, 0x1C bytes, class: format
; called from 41 known site(s)
	.arm
	ldr      r1, [pc, #0x10]          ; 022641C4 10109fe5
	ldr      r2, [r1, #0x4c]          ; 022641C8 4c2091e5
	sub      r2, r2, #9               ; 022641CC 092042e2
	cmp      r2, #1                   ; 022641D0 010052e3
	strhi    r0, [r1, #0x44]          ; 022641D4 44008185
	bx       lr                       ; 022641D8 1eff2fe1
	.word    0x022759C0          ; 022641DC


WhSub_022641E0::
; General logic (not yet identified)
; arm at 0x022641E0, 0x40 bytes, class: format
; calls: WhLogStateTransition, Format_022641C4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022641E0 08402de9
	mov      r0, #3                   ; 022641E4 0300a0e3
	bl       WhLogStateTransition     ; 022641E8 d5ffffeb
	; func pointer
	ldr      r0, [pc, #0x24]          ; 022641EC 24009fe5
	ldr      r1, [pc, #0x24]          ; 022641F0 24109fe5
	bl       Sub_0201268C             ; 022641F4 24b9f6eb
	cmp      r0, #2                   ; 022641F8 020050e3
	moveq    r0, #1                   ; 022641FC 0100a003
	popeq    {r3, pc}                 ; 02264200 0880bd08
	bl       Format_022641C4          ; 02264204 eeffffeb
	mov      r0, #9                   ; 02264208 0900a0e3
	bl       WhLogStateTransition     ; 0226420C ccffffeb
	mov      r0, #0                   ; 02264210 0000a0e3
	pop      {r3, pc}                 ; 02264214 0880bde8
	; func pointer -> Format_02264220
	.word    0x02264220          ; 02264218
	.word    0x02275A60          ; 0226421C


Format_02264220::
; General logic (not yet identified)
; arm at 0x02264220, 0x64 bytes, class: format
; calls: Format_022641C4, WhLogStateTransition, Format_02264284, Sub_02264320
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02264220 08402de9
	ldrh     r0, [r0, #2]             ; 02264224 b200d0e1
	cmp      r0, #0                   ; 02264228 000050e3
	beq      .loc_02264240            ; 0226422C 0300000a
	bl       Format_022641C4          ; 02264230 e3ffffeb
	mov      r0, #9                   ; 02264234 0900a0e3
	bl       WhLogStateTransition     ; 02264238 c1ffffeb
	pop      {r3, pc}                 ; 0226423C 0880bde8
.loc_02264240:
	ldr      r0, [pc, #0x38]          ; 02264240 38009fe5
	ldr      r0, [r0, #0x48]          ; 02264244 480090e5
	cmp      r0, #0                   ; 02264248 000050e3
	beq      .loc_02264268            ; 0226424C 0500000a
	bl       Format_02264284          ; 02264250 0b0000eb
	cmp      r0, #0                   ; 02264254 000050e3
	popne    {r3, pc}                 ; 02264258 0880bd18
	mov      r0, #9                   ; 0226425C 0900a0e3
	bl       WhLogStateTransition     ; 02264260 b7ffffeb
	pop      {r3, pc}                 ; 02264264 0880bde8
.loc_02264268:
	bl       Sub_02264320             ; 02264268 2c0000eb
	cmp      r0, #0                   ; 0226426C 000050e3
	popne    {r3, pc}                 ; 02264270 0880bd18
	mov      r0, #9                   ; 02264274 0900a0e3
	bl       WhLogStateTransition     ; 02264278 b1ffffeb
	pop      {r3, pc}                 ; 0226427C 0880bde8
	.word    0x022759C0          ; 02264280


Format_02264284::
; General logic (not yet identified)
; arm at 0x02264284, 0x64 bytes, class: format
; calls: WhLogStateTransition, Format_022641C4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02264284 10402de9
	mov      r0, #3                   ; 02264288 0300a0e3
	bl       WhLogStateTransition     ; 0226428C acffffeb
	ldr      r0, [pc, #0x40]          ; 02264290 40009fe5
	ldr      r4, [pc, #0x40]          ; 02264294 40409fe5
	ldr      r2, [r0, #0x48]          ; 02264298 482090e5
	ldr      r1, [pc, #0x3c]          ; 0226429C 3c109fe5
	mov      r0, r4                   ; 022642A0 0400a0e1
	blx      r2                       ; 022642A4 32ff2fe1
	mov      r1, r0                   ; 022642A8 0010a0e1
	; func pointer
	ldr      r0, [pc, #0x30]          ; 022642AC 30009fe5
	mov      r2, r4                   ; 022642B0 0420a0e1
	bl       CacheMpu_02013D60        ; 022642B4 a9bef6eb
	cmp      r0, #2                   ; 022642B8 020050e3
	moveq    r0, #1                   ; 022642BC 0100a003
	popeq    {r4, pc}                 ; 022642C0 1080bd08
	bl       Format_022641C4          ; 022642C4 beffffeb
	mov      r0, #9                   ; 022642C8 0900a0e3
	bl       WhLogStateTransition     ; 022642CC 9cffffeb
	mov      r0, #0                   ; 022642D0 0000a0e3
	pop      {r4, pc}                 ; 022642D4 1080bde8
	.word    0x022759C0          ; 022642D8
	.word    0x02275A20          ; 022642DC
	.word    0x02275A60          ; 022642E0
	; func pointer -> Format_022642E8
	.word    0x022642E8          ; 022642E4


Format_022642E8::
; General logic (not yet identified)
; arm at 0x022642E8, 0x38 bytes, class: format
; calls: Format_022641C4, WhLogStateTransition, Sub_02264320
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022642E8 08402de9
	ldrh     r0, [r0, #2]             ; 022642EC b200d0e1
	cmp      r0, #0                   ; 022642F0 000050e3
	beq      .loc_02264308            ; 022642F4 0300000a
	bl       Format_022641C4          ; 022642F8 b1ffffeb
	mov      r0, #9                   ; 022642FC 0900a0e3
	bl       WhLogStateTransition     ; 02264300 8fffffeb
	pop      {r3, pc}                 ; 02264304 0880bde8
.loc_02264308:
	bl       Sub_02264320             ; 02264308 040000eb
	cmp      r0, #0                   ; 0226430C 000050e3
	popne    {r3, pc}                 ; 02264310 0880bd18
	mov      r0, #9                   ; 02264314 0900a0e3
	bl       WhLogStateTransition     ; 02264318 89ffffeb
	pop      {r3, pc}                 ; 0226431C 0880bde8


Sub_02264320::
; General logic (not yet identified)
; arm at 0x02264320, 0x50 bytes
; calls: Format_022641C4
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02264320 10402de9
	ldr      r4, [pc, #0x3c]          ; 02264324 3c409fe5
	ldr      r0, [r4, #0x4c]          ; 02264328 4c0094e5
	sub      r0, r0, #4               ; 0226432C 040040e2
	cmp      r0, #2                   ; 02264330 020050e3
	movls    r0, #1                   ; 02264334 0100a093
	popls    {r4, pc}                 ; 02264338 1080bd98
	; func pointer
	ldr      r0, [pc, #0x28]          ; 0226433C 28009fe5
	bl       Thunk_02012820           ; 02264340 36b9f6eb
	cmp      r0, #2                   ; 02264344 020050e3
	moveq    r0, #0                   ; 02264348 0000a003
	strheq   r0, [r4]                 ; 0226434C b000c401
	moveq    r0, #1                   ; 02264350 0100a003
	strheq   r0, [r4, #0xa]           ; 02264354 ba00c401
	popeq    {r4, pc}                 ; 02264358 1080bd08
	bl       Format_022641C4          ; 0226435C 98ffffeb
	mov      r0, #0                   ; 02264360 0000a0e3
	pop      {r4, pc}                 ; 02264364 1080bde8
	.word    0x022759C0          ; 02264368
	; func pointer -> WHStateInStartParentIndicate
	.word    0x02264370          ; 0226436C


WHStateInStartParentIndicate::
; References strings: "StartParent - new child (aid 0x%x) conne" | "StartParent - child (aid 0x%x) disconnec" | "StartParent - child (aid 0x%x) disconnec"
; arm at 0x02264370, 0x19C bytes, class: filesys
; calls: Format_022641C4, WhLogStateTransition, WhSub_0226450C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02264370 70402de9
	mov      r4, r0                   ; 02264374 0040a0e1
	ldrh     r1, [r4, #0x10]          ; 02264378 b011d4e1
	ldrh     r0, [r4, #2]             ; 0226437C b200d4e1
	mov      r2, #1                   ; 02264380 0120a0e3
	lsl      r2, r2, r1               ; 02264384 1221a0e1
	cmp      r0, #0                   ; 02264388 000050e3
	lsl      r5, r2, #0x10            ; 0226438C 0258a0e1
	ldr      r6, [pc, #0x160]         ; 02264390 60619fe5
	beq      .loc_022643A8            ; 02264394 0300000a
	bl       Format_022641C4          ; 02264398 89ffffeb
	mov      r0, #9                   ; 0226439C 0900a0e3
	bl       WhLogStateTransition     ; 022643A0 67ffffeb
	pop      {r4, r5, r6, pc}         ; 022643A4 7080bde8
.loc_022643A8:
	ldrh     r3, [r4, #8]             ; 022643A8 b830d4e1
	cmp      r3, #7                   ; 022643AC 070053e3
	bgt      .loc_022643D8            ; 022643B0 080000ca
	bge      .loc_022643F4            ; 022643B4 0e0000aa
	cmp      r3, #2                   ; 022643B8 020053e3
	bgt      .loc_022644DC            ; 022643BC 460000ca
	cmp      r3, #0                   ; 022643C0 000053e3
	blt      .loc_022644DC            ; 022643C4 440000ba
	beq      .loc_022644C4            ; 022643C8 3d00000a
	cmp      r3, #2                   ; 022643CC 020053e3
	popeq    {r4, r5, r6, pc}         ; 022643D0 7080bd08
	b        .loc_022644DC            ; 022643D4 400000ea
.loc_022643D8:
	cmp      r3, #9                   ; 022643D8 090053e3
	bgt      .loc_022643E8            ; 022643DC 010000ca
	beq      .loc_0226446C            ; 022643E0 2100000a
	b        .loc_022644DC            ; 022643E4 3c0000ea
.loc_022643E8:
	cmp      r3, #0x1a                ; 022643E8 1a0053e3
	beq      .loc_022644AC            ; 022643EC 2e00000a
	b        .loc_022644DC            ; 022643F0 390000ea
.loc_022643F4:
	ldr      r2, [r6, #0x24]          ; 022643F4 242096e5
	cmp      r2, #0                   ; 022643F8 000052e3
	beq      .loc_02264408            ; 022643FC 0100000a
	; string "StartParent - new child (aid 0x%x) connected\n"
	ldr      r0, [pc, #0xf4]          ; 02264400 f4009fe5
	blx      r2                       ; 02264404 32ff2fe1
.loc_02264408:
	ldr      r1, [r6, #0x14]          ; 02264408 141096e5
	cmp      r1, #0                   ; 0226440C 000051e3
	beq      .loc_02264448            ; 02264410 0c00000a
	mov      r0, r4                   ; 02264414 0400a0e1
	blx      r1                       ; 02264418 31ff2fe1
	cmp      r0, #0                   ; 0226441C 000050e3
	bne      .loc_02264448            ; 02264420 0800001a
	ldrh     r1, [r4, #0x10]          ; 02264424 b011d4e1
	mov      r0, #0                   ; 02264428 0000a0e3
	bl       Sub_02012AD4             ; 0226442C a8b9f6eb
	cmp      r0, #2                   ; 02264430 020050e3
	popeq    {r4, r5, r6, pc}         ; 02264434 7080bd08
	bl       Format_022641C4          ; 02264438 61ffffeb
	mov      r0, #9                   ; 0226443C 0900a0e3
	bl       WhLogStateTransition     ; 02264440 3fffffeb
	pop      {r4, r5, r6, pc}         ; 02264444 7080bde8
.loc_02264448:
	ldrh     r0, [r6, #0xa]           ; 02264448 ba00d6e1
	orr      r0, r0, r5, lsr #16      ; 0226444C 250880e1
	strh     r0, [r6, #0xa]           ; 02264450 ba00c6e1
	ldr      r1, [r6, #0x3c]          ; 02264454 3c1096e5
	cmp      r1, #0                   ; 02264458 000051e3
	popeq    {r4, r5, r6, pc}         ; 0226445C 7080bd08
	mov      r0, r4                   ; 02264460 0400a0e1
	blx      r1                       ; 02264464 31ff2fe1
	pop      {r4, r5, r6, pc}         ; 02264468 7080bde8
.loc_0226446C:
	ldr      r2, [r6, #0x24]          ; 0226446C 242096e5
	cmp      r2, #0                   ; 02264470 000052e3
	beq      .loc_02264480            ; 02264474 0100000a
	; string "StartParent - child (aid 0x%x) disconnected\n"
	ldr      r0, [pc, #0x80]          ; 02264478 80009fe5
	blx      r2                       ; 0226447C 32ff2fe1
.loc_02264480:
	ldrh     r1, [r6, #0xa]           ; 02264480 ba10d6e1
	mvn      r0, r5, lsr #16          ; 02264484 2508e0e1
	lsl      r0, r0, #0x10            ; 02264488 0008a0e1
	and      r0, r1, r0, lsr #16      ; 0226448C 200801e0
	strh     r0, [r6, #0xa]           ; 02264490 ba00c6e1
	ldr      r1, [r6, #0x3c]          ; 02264494 3c1096e5
	cmp      r1, #0                   ; 02264498 000051e3
	popeq    {r4, r5, r6, pc}         ; 0226449C 7080bd08
	mov      r0, r4                   ; 022644A0 0400a0e1
	blx      r1                       ; 022644A4 31ff2fe1
	pop      {r4, r5, r6, pc}         ; 022644A8 7080bde8
.loc_022644AC:
	ldr      r2, [r6, #0x24]          ; 022644AC 242096e5
	cmp      r2, #0                   ; 022644B0 000052e3
	popeq    {r4, r5, r6, pc}         ; 022644B4 7080bd08
	; string "StartParent - child (aid 0x%x) disconnected from"
	ldr      r0, [pc, #0x44]          ; 022644B8 44009fe5
	blx      r2                       ; 022644BC 32ff2fe1
	pop      {r4, r5, r6, pc}         ; 022644C0 7080bde8
.loc_022644C4:
	bl       WhSub_0226450C           ; 022644C4 100000eb
	cmp      r0, #0                   ; 022644C8 000050e3
	popne    {r4, r5, r6, pc}         ; 022644CC 7080bd18
	mov      r0, #9                   ; 022644D0 0900a0e3
	bl       WhLogStateTransition     ; 022644D4 1affffeb
	pop      {r4, r5, r6, pc}         ; 022644D8 7080bde8
.loc_022644DC:
	ldr      r2, [r6, #0x24]          ; 022644DC 242096e5
	cmp      r2, #0                   ; 022644E0 000052e3
	popeq    {r4, r5, r6, pc}         ; 022644E4 7080bd08
	; string "unknown indicate, state = %d\n"
	ldr      r0, [pc, #0x18]          ; 022644E8 18009fe5
	mov      r1, r3                   ; 022644EC 0310a0e1
	blx      r2                       ; 022644F0 32ff2fe1
	pop      {r4, r5, r6, pc}         ; 022644F4 7080bde8
	.word    0x022759C0          ; 022644F8
	; ptr to string "StartParent - new child (aid 0x%x) connected\n"
	.word    0x02275288          ; 022644FC
	; ptr to string "StartParent - child (aid 0x%x) disconnected\n"
	.word    0x022752B8          ; 02264500
	; ptr to string "StartParent - child (aid 0x%x) disconnected from"
	.word    0x022752E8          ; 02264504
	; ptr to string "unknown indicate, state = %d\n"
	.word    0x02275324          ; 02264508

