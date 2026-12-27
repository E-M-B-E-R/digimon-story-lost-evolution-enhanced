; cache_mpu/cache_mpu_02264E48.s  0x02264E48-0x022657DC  (cache_mpu)
; CP15 cache, protection unit and TCM control. Categories are heuristic.

	.text


CacheMpu_02264E48::
; General logic (not yet identified)
; arm at 0x02264E48, 0x38 bytes, class: cache_mpu
; calls: Ov4DecryptCodeBlocks
; called from 0 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 02264E48 00402de9
	add      r0, pc, #4               ; 02264E4C 04008fe2
	bl       Ov4DecryptCodeBlocks     ; 02264E50 230000eb
	ldm      sp!, {pc}                ; 02264E54 0080bde8
	.word    0x02266168          ; 02264E58
	.word    0x02267408          ; 02264E5C
	.word    0x022661E0          ; 02264E60
	.word    0x02267408          ; 02264E64
	.word    0x02266258          ; 02264E68
	.word    0x02267408          ; 02264E6C
	.word    0x022662D0          ; 02264E70
	.word    0x02267408          ; 02264E74
	.word    0x00000000          ; 02264E78
	.word    0x00000000          ; 02264E7C


CacheInvalidateRange::
; Uses CP15 (cache/MPU/TCM control)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02264E80, 0x28 bytes, class: cache_mpu
; called from 1 known site(s)
	.arm
	mov      ip, #0                   ; 02264E80 00c0a0e3
	add      r1, r1, r0               ; 02264E84 001081e0
	bic      r0, r0, #0x1f            ; 02264E88 1f00c0e3
.loc_02264E8C:
	; CP15 system control (cache/MPU/TCM)
	mcr      p15, #0, ip, c7, c10, #4 ; 02264E8C 9acf07ee
	; CP15 system control (cache/MPU/TCM)
	mcr      p15, #0, r0, c7, c14, #1 ; 02264E90 3e0f07ee
	; CP15 system control (cache/MPU/TCM)
	mcr      p15, #0, r0, c7, c5, #1  ; 02264E94 350f07ee
	add      r0, r0, #0x20            ; 02264E98 200080e2
	cmp      r0, r1                   ; 02264E9C 010050e1
	blt      .loc_02264E8C            ; 02264EA0 f9ffffba
	bx       lr                       ; 02264EA4 1eff2fe1


Ov4ClassifyBranchWord::
; Leaf function (calls nothing)
; arm at 0x02264EA8, 0x3C bytes, class: cache_mpu
; called from 1 known site(s)
	.arm
	lsr      r0, r0, #0x18            ; 02264EA8 200ca0e1
	and      r1, r0, #0xff            ; 02264EAC ff1000e2
	and      r0, r1, #0xe             ; 02264EB0 0e0001e2
	cmp      r0, #0xa                 ; 02264EB4 0a0050e3
	bne      .loc_02264EDC            ; 02264EB8 0700001a
	and      r0, r1, #0xf0            ; 02264EBC f00001e2
	cmp      r0, #0xf0                ; 02264EC0 f00050e3
	moveq    r0, #1                   ; 02264EC4 0100a003
	bxeq     lr                       ; 02264EC8 1eff2f01
	tst      r1, #1                   ; 02264ECC 010011e3
	movne    r0, #2                   ; 02264ED0 0200a013
	moveq    r0, #3                   ; 02264ED4 0300a003
	bx       lr                       ; 02264ED8 1eff2fe1
.loc_02264EDC:
	mov      r0, #0                   ; 02264EDC 0000a0e3
	bx       lr                       ; 02264EE0 1eff2fe1


Ov4DecryptCodeBlocks::
; Contains a loop
; arm at 0x02264EE4, 0x1FC bytes, class: cache_mpu
; calls: Ov4ClassifyBranchWord, CacheInvalidateRange
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02264EE4 f0472de9
	movs     sb, r0                   ; 02264EE8 0090b0e1
	ldrne    r1, [sb]                 ; 02264EEC 00109915
	cmpne    r1, #0                   ; 02264EF0 00005113
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02264EF4 f087bd08
	ldr      r7, [pc, #0xbc]          ; 02264EF8 bc709fe5
.loc_02264EFC:
	ldr      r0, [sb, #4]             ; 02264EFC 040099e5
	ldr      r6, [pc, #0xb8]          ; 02264F00 b8609fe5
	sub      r0, r0, r7               ; 02264F04 070040e0
	sub      r4, r0, #0x1500          ; 02264F08 154c40e2
	cmp      r1, #0                   ; 02264F0C 000051e3
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02264F10 f087bd08
	sub      r8, r1, #0x1500          ; 02264F14 158c41e2
	bic      r0, r4, #3               ; 02264F18 0300c4e3
	add      r5, r8, r0               ; 02264F1C 005088e0
	cmp      r8, r5                   ; 02264F20 050058e1
	bhs      .loc_02264F9C            ; 02264F24 1c00002a
	ldr      sl, [pc, #0x94]          ; 02264F28 94a09fe5
.loc_02264F2C:
	ldr      r0, [r8]                 ; 02264F2C 000098e5
	bl       Ov4ClassifyBranchWord    ; 02264F30 dcffffeb
	cmp      r0, #1                   ; 02264F34 010050e3
	beq      .loc_02264F4C            ; 02264F38 0300000a
	cmp      r0, #2                   ; 02264F3C 020050e3
	beq      .loc_02264F70            ; 02264F40 0a00000a
	cmp      r0, #3                   ; 02264F44 030050e3
	bne      .loc_02264F7C            ; 02264F48 0b00001a
.loc_02264F4C:
	ldr      r1, [r8]                 ; 02264F4C 001098e5
	bic      r0, r1, #0xff000000      ; 02264F50 ff04c1e3
	and      r1, r1, #0xff000000      ; 02264F54 ff1401e2
	add      r0, r0, sl               ; 02264F58 0a0080e0
	eor      r1, r1, #0x1000000       ; 02264F5C 011421e2
	bic      r0, r0, #0xff000000      ; 02264F60 ff04c0e3
	orr      r0, r1, r0               ; 02264F64 000081e1
	str      r0, [r8]                 ; 02264F68 000088e5
	b        .loc_02264F90            ; 02264F6C 070000ea
.loc_02264F70:
	ldr      r0, [r8]                 ; 02264F70 000098e5
	eor      r0, r0, #0x1000000       ; 02264F74 010420e2
	str      r0, [r8]                 ; 02264F78 000088e5
.loc_02264F7C:
	ldr      r0, [r8]                 ; 02264F7C 000098e5
	eor      r1, r0, r6               ; 02264F80 061020e0
	add      r0, r1, r6, lsl #1       ; 02264F84 860081e0
	str      r1, [r8]                 ; 02264F88 001088e5
	bic      r6, r0, #0xff000000      ; 02264F8C ff64c0e3
.loc_02264F90:
	add      r8, r8, #4               ; 02264F90 048088e2
	cmp      r8, r5                   ; 02264F94 050058e1
	blo      .loc_02264F2C            ; 02264F98 e3ffff3a
.loc_02264F9C:
	ldr      r0, [sb]                 ; 02264F9C 000099e5
	mov      r1, r4                   ; 02264FA0 0410a0e1
	sub      r0, r0, #0x1500          ; 02264FA4 150c40e2
	bl       CacheInvalidateRange     ; 02264FA8 b4ffffeb
	ldr      r1, [sb, #8]!            ; 02264FAC 0810b9e5
	cmp      r1, #0                   ; 02264FB0 000051e3
	bne      .loc_02264EFC            ; 02264FB4 d0ffff1a
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02264FB8 f087bde8
	.word    0x02265EA0          ; 02264FBC
	.word    0xF0556655          ; 02264FC0
	.word    0xFFFFFABE          ; 02264FC4
	.word    0x197826AD          ; 02264FC8
	.word    0xE295DDB2          ; 02264FCC
	.word    0xE562DB20          ; 02264FD0
	.word    0xE13B571D          ; 02264FD4
	.word    0xE255422C          ; 02264FD8
	.word    0xE06FB886          ; 02264FDC
	.word    0xE100510D          ; 02264FE0
	.word    0xE0A42221          ; 02264FE4
	.word    0xE1A52867          ; 02264FE8
	.word    0xE10A308E          ; 02264FEC
	.word    0xE1746170          ; 02264FF0
	.word    0xE04C26F2          ; 02264FF4
	.word    0xE0D0FDE0          ; 02264FF8
	.word    0xE1B393EA          ; 02264FFC
	.word    0xE1451BB8          ; 02265000
	.word    0xE191BB84          ; 02265004
	.word    0xE0862F09          ; 02265008
	.word    0xE04C1E15          ; 0226500C
	.word    0xE2B3C025          ; 02265010
	.word    0xE2BFD475          ; 02265014
	.word    0xE15288EB          ; 02265018
	.word    0xE12541D1          ; 0226501C
	.word    0xE52663AE          ; 02265020
	.word    0xE56EF758          ; 02265024
	.word    0xE5D96EB4          ; 02265028
	.word    0xE5BB3D8C          ; 0226502C
	.word    0xEA00089E          ; 02265030
	.word    0xE15BAB08          ; 02265034
	.word    0xE2D28A09          ; 02265038
	.word    0xEA0004D1          ; 0226503C
	.word    0xE2311458          ; 02265040
	.word    0xE2A0ECBF          ; 02265044
	.word    0xE855C996          ; 02265048
	.word    0x02265EA0          ; 0226504C
	.word    0x197826AD          ; 02265050
	.word    0xE295DDB2          ; 02265054
	.word    0xE562DB28          ; 02265058
	.word    0xE13B7724          ; 0226505C
	.word    0xE255325D          ; 02265060
	.word    0xE19028A4          ; 02265064
	.word    0xE047F14F          ; 02265068
	.word    0xE0C898BC          ; 0226506C
	.word    0xE1B26F58          ; 02265070
	.word    0xE164E291          ; 02265074
	.word    0xE06C9997          ; 02265078
	.word    0xE138E70D          ; 0226507C
	.word    0xE153FE7C          ; 02265080
	.word    0xE185D0DA          ; 02265084
	.word    0xE16A8226          ; 02265088
	.word    0xE07D9C4A          ; 0226508C
	.word    0xE0F11890          ; 02265090
	.word    0xE0F0412D          ; 02265094
	.word    0xE2960E75          ; 02265098
	.word    0xE56B70DD          ; 0226509C
	.word    0xE1D9BDB5          ; 022650A0
	.word    0xE5BEAF6B          ; 022650A4
	.word    0xE0D15ED6          ; 022650A8
	.word    0xE283FDAC          ; 022650AC
	.word    0xE10ADB59          ; 022650B0
	.word    0xE15626B4          ; 022650B4
	.word    0xE501BD63          ; 022650B8
	.word    0xE52B5ADE          ; 022650BC
	.word    0xEA000862          ; 022650C0
	.word    0xE17AE5B5          ; 022650C4
	.word    0xE213F770          ; 022650C8
	.word    0xEA0004AD          ; 022650CC
	.word    0xE07502DB          ; 022650D0
	.word    0xE2E6D5D2          ; 022650D4
	.word    0xE8DE5B6C          ; 022650D8
	.word    0x02265EA0          ; 022650DC


CacheMpu_022650E0::
; General logic (not yet identified)
; arm at 0x022650E0, 0x6FC bytes, class: cache_mpu
; calls: Ov4DecryptCodeBlocks
; called from 0 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 022650E0 00402de9
	add      r0, pc, #4               ; 022650E4 04008fe2
	bl       Ov4DecryptCodeBlocks     ; 022650E8 7dffffeb
	ldm      sp!, {pc}                ; 022650EC 0080bde8
	.word    0x02266550          ; 022650F0
	.word    0x0226742C          ; 022650F4
	.word    0x022664C8          ; 022650F8
	.word    0x02267424          ; 022650FC
	.word    0x00000000          ; 02265100
	.word    0x00000000          ; 02265104
	.word    0xE912B148          ; 02265108
	.word    0xE272CC49          ; 0226510C
	.word    0xE2B20A5E          ; 02265110
	.word    0xE19F6F32          ; 02265114
	.word    0xEAF68E19          ; 02265118
	.word    0xE5A0995D          ; 0226511C
	.word    0xE39F76FD          ; 02265120
	.word    0xE7EB7CB6          ; 02265124
	.word    0xE7ED21D5          ; 02265128
	.word    0xE21FD8CD          ; 0226512C
	.word    0xE16E2CC7          ; 02265130
	.word    0x1B3FD65E          ; 02265134
	.word    0xE2BA0997          ; 02265138
	.word    0xE36AB7F7          ; 0226513C
	.word    0xBBC0F5AB          ; 02265140
	.word    0xE2B2AC65          ; 02265144
	.word    0xEAF68E14          ; 02265148
	.word    0xE36A426F          ; 0226514C
	.word    0x05E23F96          ; 02265150
	.word    0x036F6735          ; 02265154
	.word    0x05E2ACE1          ; 02265158
	.word    0x036FDA41          ; 0226515C
	.word    0x01E2CFF6          ; 02265160
	.word    0x036F152B          ; 02265164
	.word    0x039F7926          ; 02265168
	.word    0x0B3F6DE4          ; 0226516C
	.word    0xE39FE440          ; 02265170
	.word    0xE2B24168          ; 02265174
	.word    0xE7EE90DC          ; 02265178
	.word    0xE36F01E4          ; 0226517C
	.word    0x139FD1C3          ; 02265180
	.word    0x1B3F5E3A          ; 02265184
	.word    0xE2BD33AE          ; 02265188
	.word    0xE36D032D          ; 0226518C
	.word    0xBBC026F0          ; 02265190
	.word    0xE39FF2D0          ; 02265194
	.word    0xE39F3FA7          ; 02265198
	.word    0xE03F2B41          ; 0226519C
	.word    0xE2B2FDE0          ; 022651A0
	.word    0xE882EF21          ; 022651A4
	.word    0x02265E70          ; 022651A8
	.word    0xE912B148          ; 022651AC
	.word    0xE272CC49          ; 022651B0
	.word    0xE2B20A5E          ; 022651B4
	.word    0xE19F6F32          ; 022651B8
	.word    0xEAF68DF0          ; 022651BC
	.word    0xE5A0995D          ; 022651C0
	.word    0xE39F76FD          ; 022651C4
	.word    0xE7EB7CB6          ; 022651C8
	.word    0xE7ED21D5          ; 022651CC
	.word    0xE21FD8CD          ; 022651D0
	.word    0xE16E2CC7          ; 022651D4
	.word    0x1B3FD65E          ; 022651D8
	.word    0xE2BA0997          ; 022651DC
	.word    0xE36AB7F7          ; 022651E0
	.word    0xBBC0F5AB          ; 022651E4
	.word    0xE2B2AC65          ; 022651E8
	.word    0xEAF68DEB          ; 022651EC
	.word    0xE36A426F          ; 022651F0
	.word    0x05E23F96          ; 022651F4
	.word    0x036F6735          ; 022651F8
	.word    0x05E2ACE1          ; 022651FC
	.word    0x036FDA41          ; 02265200
	.word    0x01E2CFF6          ; 02265204
	.word    0x036F152B          ; 02265208
	.word    0x039F5D4C          ; 0226520C
	.word    0x0B3F4EA0          ; 02265210
	.word    0xE39FDA08          ; 02265214
	.word    0xE2B2CAB8          ; 02265218
	.word    0xE7EE0C10          ; 0226521C
	.word    0xE36F7D15          ; 02265220
	.word    0x139F54AB          ; 02265224
	.word    0x1B3F0CB8          ; 02265228
	.word    0xE2BD2686          ; 0226522C
	.word    0xE36D6E1A          ; 02265230
	.word    0xBBC050AE          ; 02265234
	.word    0xE39FC9D3          ; 02265238
	.word    0xE39F980C          ; 0226523C
	.word    0xE03F5A96          ; 02265240
	.word    0xE2B2574B          ; 02265244
	.word    0xE882957D          ; 02265248
	.word    0x02265E70          ; 0226524C
	.word    0x197866A5          ; 02265250
	.word    0xE9FACD95          ; 02265254
	.word    0xE8619BB3          ; 02265258
	.word    0xE5E92716          ; 0226525C
	.word    0xE2044F1C          ; 02265260
	.word    0xE525CEE8          ; 02265264
	.word    0xE54F1D9C          ; 02265268
	.word    0xE5A09BA0          ; 0226526C
	.word    0xEA000496          ; 02265270
	.word    0xE1BEF824          ; 02265274
	.word    0xE9F030B8          ; 02265278
	.word    0xE85A618F          ; 0226527C
	.word    0xE836C3FF          ; 02265280
	.word    0xE1FB7832          ; 02265284
	.word    0xE9F40D48          ; 02265288
	.word    0xE17F5AC0          ; 0226528C
	.word    0xE5C165AC          ; 02265290
	.word    0xE5C4DB0C          ; 02265294
	.word    0xE5C81658          ; 02265298
	.word    0xEA0004AD          ; 0226529C
	.word    0xE5C22D08          ; 022652A0
	.word    0xE1895A3C          ; 022652A4
	.word    0xE84FB464          ; 022652A8
	.word    0xE53D88FC          ; 022652AC
	.word    0xE56B41F4          ; 022652B0
	.word    0xE176ACF6          ; 022652B4
	.word    0x02265EA1          ; 022652B8
	.word    0x02267440          ; 022652BC
	.word    0x0227618F          ; 022652C0
	.word    0x02266608          ; 022652C4
	.word    0x197866A5          ; 022652C8
	.word    0xE9FACD95          ; 022652CC
	.word    0xE8619BB3          ; 022652D0
	.word    0xE5E92716          ; 022652D4
	.word    0xE2044F1C          ; 022652D8
	.word    0xE525CEE8          ; 022652DC
	.word    0xE54F1D9C          ; 022652E0
	.word    0xE5A09BA0          ; 022652E4
	.word    0xEA000478          ; 022652E8
	.word    0xE1BEF824          ; 022652EC
	.word    0xE9F030B8          ; 022652F0
	.word    0xE85A618F          ; 022652F4
	.word    0xE836C3FF          ; 022652F8
	.word    0xE1FB7832          ; 022652FC
	.word    0xE9F40D48          ; 02265300
	.word    0xE17F5AC0          ; 02265304
	.word    0xE5C165AC          ; 02265308
	.word    0xE5C4DB0C          ; 0226530C
	.word    0xE5C81658          ; 02265310
	.word    0xEA00048F          ; 02265314
	.word    0xE5C22D08          ; 02265318
	.word    0xE1895A3C          ; 0226531C
	.word    0xE84FB464          ; 02265320
	.word    0xE53D88FC          ; 02265324
	.word    0xE56B41F4          ; 02265328
	.word    0xE176ACF6          ; 0226532C
	.word    0x02265EA1          ; 02265330
	.word    0x02267440          ; 02265334
	.word    0x0227618F          ; 02265338
	.word    0x022666AC          ; 0226533C
	.word    0xE9126EBB          ; 02265340
	.word    0xE272ACB4          ; 02265344
	.word    0xE5A09144          ; 02265348
	.word    0xE39F079E          ; 0226534C
	.word    0xE1EA46A8          ; 02265350
	.word    0xE1EA3FE6          ; 02265354
	.word    0xE2583B12          ; 02265358
	.word    0xE19FD2D9          ; 0226535C
	.word    0xE03B38C4          ; 02265360
	.word    0xE1FA222F          ; 02265364
	.word    0xE2B1D59C          ; 02265368
	.word    0xE5EC32A8          ; 0226536C
	.word    0xE39F247E          ; 02265370
	.word    0xE19F2A1E          ; 02265374
	.word    0xE32C87C4          ; 02265378
	.word    0xE27B2868          ; 0226537C
	.word    0x13BC4726          ; 02265380
	.word    0xE19F83B9          ; 02265384
	.word    0xE5AC340E          ; 02265388
	.word    0xE5A009BF          ; 0226538C
	.word    0xE3FBF0AF          ; 02265390
	.word    0xE03EA3CE          ; 02265394
	.word    0xE3BBF4C1          ; 02265398
	.word    0xE25C65C6          ; 0226539C
	.word    0xE5A13DB7          ; 022653A0
	.word    0xE32C0F92          ; 022653A4
	.word    0x1BC015A2          ; 022653A8
	.word    0xE39F9142          ; 022653AC
	.word    0xE5F130E2          ; 022653B0
	.word    0xE39F29A7          ; 022653B4
	.word    0xE2B27C4B          ; 022653B8
	.word    0xE2B706B8          ; 022653BC
	.word    0xE5EC9F50          ; 022653C0
	.word    0xE7F8F59C          ; 022653C4
	.word    0xE2B772FD          ; 022653C8
	.word    0xE36741B0          ; 022653CC
	.word    0xBBC04864          ; 022653D0
	.word    0xE16A2148          ; 022653D4
	.word    0xE0BE71CE          ; 022653D8
	.word    0xAB3F4982          ; 022653DC
	.word    0xE2B19E33          ; 022653E0
	.word    0xE39FBFF9          ; 022653E4
	.word    0xE39FC23D          ; 022653E8
	.word    0xE39FEE6C          ; 022653EC
	.word    0xE5FCFED9          ; 022653F0
	.word    0xE19F9F1A          ; 022653F4
	.word    0xE5FC6F20          ; 022653F8
	.word    0xE19FFCE3          ; 022653FC
	.word    0xE5FCBA58          ; 02265400
	.word    0xE19F2355          ; 02265404
	.word    0xE5FC4E15          ; 02265408
	.word    0xE5FCFC9B          ; 0226540C
	.word    0xE5FCDD85          ; 02265410
	.word    0xE5FC0A70          ; 02265414
	.word    0xE5FC449B          ; 02265418
	.word    0xE5B1545A          ; 0226541C
	.word    0xE5A14B38          ; 02265420
	.word    0xE327C2C2          ; 02265424
	.word    0x0B3FB99B          ; 02265428
	.word    0xE36A7C30          ; 0226542C
	.word    0xE5A84D16          ; 02265430
	.word    0xBB3FC2A7          ; 02265434
	.word    0xE16A3C74          ; 02265438
	.word    0xB7BFFC6F          ; 0226543C
	.word    0xE2BA891E          ; 02265440
	.word    0xE5A1FD5F          ; 02265444
	.word    0xE32719D4          ; 02265448
	.word    0x1BC09231          ; 0226544C
	.word    0xE16A21BA          ; 02265450
	.word    0xE2BEA24D          ; 02265454
	.word    0xBBC039EB          ; 02265458
	.word    0xE39FDE8B          ; 0226545C
	.word    0xE2B2857D          ; 02265460
	.word    0xE7ED2804          ; 02265464
	.word    0xE2BC3A68          ; 02265468
	.word    0xE2BC0FC5          ; 0226546C
	.word    0xE5FFB38F          ; 02265470
	.word    0xE36CD0A6          ; 02265474
	.word    0xBBC0927A          ; 02265478
	.word    0xE2B10C79          ; 0226547C
	.word    0xE1FFA1FE          ; 02265480
	.word    0xE2B2F9CC          ; 02265484
	.word    0xE882E98E          ; 02265488
	; HW: EXMEMCNT
	.word    0x04000204          ; 0226548C
	.word    0x000001FF          ; 02265490
	.word    0xE36EB6A8          ; 02265494
	.word    0xE27E6AC3          ; 02265498
	.word    0xE3DF8BB1          ; 0226549C
	.word    0x0B3FEF44          ; 022654A0
	.word    0xE5A04576          ; 022654A4
	.word    0xE4EFD9AE          ; 022654A8
	.word    0xE013D71A          ; 022654AC
	.word    0xE32C0B89          ; 022654B0
	.word    0x119F58C1          ; 022654B4
	.word    0x001DDEA9          ; 022654B8
	.word    0xE3237B99          ; 022654BC
	.word    0x119FAAFA          ; 022654C0
	.word    0x001DDFB8          ; 022654C4
	.word    0xE323E83B          ; 022654C8
	.word    0x119FFE2E          ; 022654CC
	.word    0x001D34F6          ; 022654D0
	.word    0xE3239C61          ; 022654D4
	.word    0x119F1ABC          ; 022654D8
	.word    0x001D4CDD          ; 022654DC
	.word    0xE3236DAF          ; 022654E0
	.word    0x119F1709          ; 022654E4
	.word    0x001D5FEE          ; 022654E8
	.word    0xE323C9A6          ; 022654EC
	.word    0x119F3B0E          ; 022654F0
	.word    0x001D5756          ; 022654F4
	.word    0xE3231BA9          ; 022654F8
	.word    0x119F27F5          ; 022654FC
	.word    0x001DAFCF          ; 02265500
	.word    0xE32361FA          ; 02265504
	.word    0x119FB4A8          ; 02265508
	.word    0x001D874E          ; 0226550C
	.word    0xE36EC374          ; 02265510
	.word    0xE27EC3F9          ; 02265514
	.word    0x1BC077F6          ; 02265518
	.word    0xE1DF80AC          ; 0226551C
	.word    0xE110FA99          ; 02265520
	.word    0xEDB88320          ; 02265524
	.word    0x197866A5          ; 02265528
	.word    0xE9FACD95          ; 0226552C
	.word    0xE8619BB3          ; 02265530
	.word    0xE5E92716          ; 02265534
	.word    0xE2044F1C          ; 02265538
	.word    0xE525CEE8          ; 0226553C
	.word    0xE54F1D9C          ; 02265540
	.word    0xE5A09BA0          ; 02265544
	.word    0xEA0003E0          ; 02265548
	.word    0xE1BEF824          ; 0226554C
	.word    0xE9F030B8          ; 02265550
	.word    0xE85A618F          ; 02265554
	.word    0xE836C3FF          ; 02265558
	.word    0xE1FB7832          ; 0226555C
	.word    0xE9F40D48          ; 02265560
	.word    0xE17F5AC0          ; 02265564
	.word    0xE5C165AC          ; 02265568
	.word    0xE5C4DB0C          ; 0226556C
	.word    0xE5C81658          ; 02265570
	.word    0xEA0003F7          ; 02265574
	.word    0xE5C22D08          ; 02265578
	.word    0xE1895A3C          ; 0226557C
	.word    0xE84FB464          ; 02265580
	.word    0xE53D88FC          ; 02265584
	.word    0xE56B41F4          ; 02265588
	.word    0xE176ACF6          ; 0226558C
	.word    0x02265EA1          ; 02265590
	.word    0x022674EC          ; 02265594
	.word    0x0227618F          ; 02265598
	.word    0x02266840          ; 0226559C
	.word    0x197866A5          ; 022655A0
	.word    0xE9FACD95          ; 022655A4
	.word    0xE8619BB3          ; 022655A8
	.word    0xE5E92716          ; 022655AC
	.word    0xE2044F1C          ; 022655B0
	.word    0xE525CEE8          ; 022655B4
	.word    0xE54F1D9C          ; 022655B8
	.word    0xE5A09BA0          ; 022655BC
	.word    0xEA0003C2          ; 022655C0
	.word    0xE1BEF824          ; 022655C4
	.word    0xE9F030B8          ; 022655C8
	.word    0xE85A618F          ; 022655CC
	.word    0xE836C3FF          ; 022655D0
	.word    0xE1FB7832          ; 022655D4
	.word    0xE9F40D48          ; 022655D8
	.word    0xE17F5AC0          ; 022655DC
	.word    0xE5C165AC          ; 022655E0
	.word    0xE5C4DB0C          ; 022655E4
	.word    0xE5C81658          ; 022655E8
	.word    0xEA0003D9          ; 022655EC
	.word    0xE5C22D08          ; 022655F0
	.word    0xE1895A3C          ; 022655F4
	.word    0xE84FB464          ; 022655F8
	.word    0xE53D88FC          ; 022655FC
	.word    0xE56B41F4          ; 02265600
	.word    0xE176ACF6          ; 02265604
	.word    0x02265EA1          ; 02265608
	.word    0x02267430          ; 0226560C
	.word    0x0227618F          ; 02265610
	.word    0x02266994          ; 02265614
	.word    0xE912F0DF          ; 02265618
	.word    0xE272D315          ; 0226561C
	.word    0xE39F00D0          ; 02265620
	.word    0xEAF68368          ; 02265624
	.word    0xE19FBB22          ; 02265628
	.word    0xE19FE35D          ; 0226562C
	.word    0xE19F5C27          ; 02265630
	.word    0xEAF6AEC2          ; 02265634
	.word    0xE39F8D7F          ; 02265638
	.word    0xE39F762C          ; 0226563C
	.word    0xE19F1980          ; 02265640
	.word    0xE2B2BE40          ; 02265644
	.word    0xE39FA892          ; 02265648
	.word    0xE2B2FD39          ; 0226564C
	.word    0xE19F7A46          ; 02265650
	.word    0xE19F300E          ; 02265654
	.word    0xE19FE4BF          ; 02265658
	.word    0xEA0004F3          ; 0226565C
	.word    0xE19F523B          ; 02265660
	.word    0xE19F3F9B          ; 02265664
	.word    0xEA00050E          ; 02265668
	.word    0xE36997E8          ; 0226566C
	.word    0xE7B7FE50          ; 02265670
	.word    0x019F2A0B          ; 02265674
	.word    0xE2B90879          ; 02265678
	.word    0x12BA3E82          ; 0226567C
	.word    0xE36919D2          ; 02265680
	.word    0xBBC02AF7          ; 02265684
	.word    0xE19FAD30          ; 02265688
	.word    0xEAF6AEC8          ; 0226568C
	.word    0xE19FF720          ; 02265690
	.word    0xEAF68362          ; 02265694
	.word    0xE5A25D9D          ; 02265698
	.word    0xE39F4CB2          ; 0226569C
	.word    0xE2B22EB4          ; 022656A0
	.word    0xE7AE74C9          ; 022656A4
	.word    0xE16DC39F          ; 022656A8
	.word    0x139F46FD          ; 022656AC
	.word    0x1B3F11A4          ; 022656B0
	.word    0xE2BC2174          ; 022656B4
	.word    0xE36CB859          ; 022656B8
	.word    0xBBC0B42F          ; 022656BC
	.word    0xE5A2E5CB          ; 022656C0
	.word    0xE16DB7C9          ; 022656C4
	.word    0x05A21E12          ; 022656C8
	.word    0x016DD790          ; 022656CC
	.word    0x039FE324          ; 022656D0
	.word    0x139FE6DC          ; 022656D4
	.word    0xE39F1E61          ; 022656D8
	.word    0xE2B2A00B          ; 022656DC
	.word    0xE7BFCC75          ; 022656E0
	.word    0xE2BD2540          ; 022656E4
	.word    0xE36D10C7          ; 022656E8
	.word    0xBBC08796          ; 022656EC
	.word    0xE39FC655          ; 022656F0
	.word    0xE03FEFAB          ; 022656F4
	.word    0xE2B287F3          ; 022656F8
	.word    0xE8827FB3          ; 022656FC
	.word    0xE912F0DF          ; 02265700
	.word    0xE272D315          ; 02265704
	.word    0xE39F00D0          ; 02265708
	.word    0xEAF6832E          ; 0226570C
	.word    0xE19FBB22          ; 02265710
	.word    0xE19FE35D          ; 02265714
	.word    0xE19F5C27          ; 02265718
	.word    0xEAF6AE88          ; 0226571C
	.word    0xE39F8D7F          ; 02265720
	.word    0xE39F762C          ; 02265724
	.word    0xE19F1980          ; 02265728
	.word    0xE2B2BE40          ; 0226572C
	.word    0xE39FA892          ; 02265730
	.word    0xE2B2FD39          ; 02265734
	.word    0xE19F7A46          ; 02265738
	.word    0xE19F300E          ; 0226573C
	.word    0xE19FE4BF          ; 02265740
	.word    0xEA0004B9          ; 02265744
	.word    0xE19F523B          ; 02265748
	.word    0xE19F3F9B          ; 0226574C
	.word    0xEA0004D4          ; 02265750
	.word    0xE36997E8          ; 02265754
	.word    0xE7B7FE50          ; 02265758
	.word    0x019F2A0B          ; 0226575C
	.word    0xE2B90879          ; 02265760
	.word    0x12BA3E82          ; 02265764
	.word    0xE36919D2          ; 02265768
	.word    0xBBC02AF7          ; 0226576C
	.word    0xE19FAD30          ; 02265770
	.word    0xEAF6AE8E          ; 02265774
	.word    0xE19FF720          ; 02265778
	.word    0xEAF68328          ; 0226577C
	.word    0xE5A25D9D          ; 02265780
	.word    0xE39F4CB2          ; 02265784
	.word    0xE2B22EB4          ; 02265788
	.word    0xE7AE74C9          ; 0226578C
	.word    0xE16DC39F          ; 02265790
	.word    0x139FE097          ; 02265794
	.word    0x1B3F3314          ; 02265798
	.word    0xE2BC7E82          ; 0226579C
	.word    0xE36C0069          ; 022657A0
	.word    0xBBC0FB9C          ; 022657A4
	.word    0xE5A2D464          ; 022657A8
	.word    0xE16DBA97          ; 022657AC
	.word    0x05A291EB          ; 022657B0
	.word    0x016DC2B8          ; 022657B4
	.word    0x039F8C14          ; 022657B8
	.word    0x139F80D6          ; 022657BC
	.word    0xE39F56AD          ; 022657C0
	.word    0xE2B24F8F          ; 022657C4
	.word    0xE7BF23F4          ; 022657C8
	.word    0xE2BD881C          ; 022657CC
	.word    0xE36D9AAC          ; 022657D0
	.word    0xBBC0FD6C          ; 022657D4
	.hword   0xEDEB              ; 022657D8
	.thumb
.loc_022657DA:
	b        #0x2265f1c               ; 022657DA 9fe3

